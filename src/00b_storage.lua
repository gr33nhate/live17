-- 00b_storage.lua: Multi-file SD-card persistence & on-demand RAM Pager for XTOS Licorice 2.0
-- Uses ONLY standard Licorice API 2.0 `ctx.storage:read(key)` and `ctx.storage:write(key, val)`.
-- Separates:
--   1) Saved Worlds Library (`w_<wid>_meta.txt`, `w_<wid>_snap.txt`, `w_<wid>_hist.txt`)
--   2) Saved Heroes Roster (`h_<hid>.txt`, `bio_<sid>.txt`)
--   3) Progress Save Slots (Slot 0 = Autosave, Slots 1..5 = Manual saves, dual-buffered `s_<sid>_0/1.txt`)
--   4) On-Demand RAM Pager:
--      * Active Town Swap (`s_<sid>_t<cid>.txt`): only current town keeps shop stocks/warehouse/NPCs in RAM
--      * Paged Diary & Press (`s_<sid>_lg<p>.txt`, `s_<sid>_pr<p>.txt`): unlimited life history in <3 KB RAM
--      * Cold World History (`w_<wid>_hist.txt`): offloads `t.log` arrays from RAM until inspected
--      * Distant Knowledge Swap (`s_<sid>_k<cid>.txt`): offloads detailed notes of non-current cities

local V = App.V
local L, esc, unesc, hash = V.L, V.esc, V.unesc, V.hash
local fl, min, max, clamp = App.math.fl, App.math.min, App.math.max, App.math.clamp

local Store = {
  slot = 0,          -- The running game always lives in slot 0; slots 1..5 are copies made by hand
  worldId = 1,       -- Active world ID in library
  heroId = 1,        -- Active hero template ID in roster
  maxWorlds = 6,
  maxHeroes = 8,
  maxSlots = 6,      -- 0 (Autosave) + 1..5 (Manual slots)
  hotLogLimit = 14,  -- Max diary/press entries kept in RAM before flushing a page to SD
  pageSize = 20,     -- Entries per paged SD-card archive file
  index = nil,       -- Cached registry { lastSlot, nextWorldId, nextHeroId, worlds={}, heroes={}, slots={} }
  activeTownId = nil,
  activeTownData = nil,
  ioReads = 0,
  ioWrites = 0,
  lastSaveBytes = 0,
}

-- Safe low-level read/write with checksum verification
local function rawRead(fname)
  if not ctx or not ctx.storage or not ctx.storage.read then return nil end
  local ok, s = pcall(ctx.storage.read, ctx.storage, fname)
  if ok and type(s) == 'string' and #s > 0 then
    Store.ioReads = Store.ioReads + 1
    return s
  end
  return nil
end

local function rawWrite(fname, data)
  if not ctx or not ctx.storage or not ctx.storage.write then return false end
  if data == '' then -- delete
    Store.ioWrites = Store.ioWrites + 1
    if ctx.storage.remove then
      if pcall(ctx.storage.remove, ctx.storage, fname) then return true end
    end
    return (pcall(ctx.storage.write, ctx.storage, fname, ''))
  end
  local ok = pcall(function()
    ctx.storage:write(fname, data)
    Store.ioWrites = Store.ioWrites + 1
  end)
  if not ok then
    V.err = L('Не удалось записать на карту памяти', 'SD write failed')
    return false
  end
  local verify = rawRead(fname)
  if verify ~= data then
    V.err = L('Карта памяти: запись не прошла проверку', 'Storage verify failed')
    return false
  end
  return true
end

-- Checksummed envelope: "<payload>#<hash>"
local function packChecked(payload)
  return payload .. '#' .. hash(payload)
end

local function unpackChecked(raw)
  if not raw then return nil end
  local body, h = raw:match('^(.*)#(%d+)$')
  if not body or hash(body) ~= tonumber(h) then return nil end
  return body
end

-- Side files (town shelves, city notes, archives) carry the id of the life they belong to, so files
-- left by a previous game in the same slot are ignored. Files without a tag come from 2.0 saves.
local function writeSide(fname, payload)
  return rawWrite(fname, packChecked('g' .. (V.gid or 0) .. '\n' .. payload))
end
local function readSide(fname)
  local body = unpackChecked(rawRead(fname))
  if not body then return nil end
  local g, rest = body:match('^g(%d+)\n(.*)$')
  if not g then return (V.gid or 0) == 0 and body or nil end
  return tonumber(g) == (V.gid or 0) and rest or nil
end

-- Dual-buffer atomic file write (`<prefix>_0.txt` / `<prefix>_1.txt` with monotonic seq)
local function writeAtomic(prefix, seqNum, payload)
  local body = seqNum .. '|' .. payload
  local wrapped = packChecked(body)
  local fname = prefix .. '_' .. (seqNum % 2) .. '.txt'
  if rawWrite(fname, wrapped) then
    Store.lastSaveBytes = #wrapped
    return true
  end
  return false
end

local function readAtomic(prefix)
  local bestSeq, bestPayload = -1, nil
  for b = 0, 1 do
    local body = unpackChecked(rawRead(prefix .. '_' .. b .. '.txt'))
    if body then
      local sSeq, rest = body:match('^(%d+)|(.*)$')
      local n = tonumber(sSeq)
      if n and n > bestSeq then
        bestSeq = n
        bestPayload = rest
      end
    end
  end
  return bestPayload, bestSeq
end

local function coreNumbers(payload)
  local core = payload:match('^CORE=([^\n]+)') or payload:match('\nCORE=([^\n]+)')
  if not core then return nil end
  local v = {}
  for tok in core:gmatch('[^,]+') do v[#v + 1] = fl(tonumber(tok) or 0) end
  return #v >= 20 and v or nil
end

-- Short description of a save taken from the save itself
function Store.peek(payload)
  local v = coreNumbers(payload)
  if not v then return nil end
  local m = fl(v[3]) % 100
  local hero = payload:match('\nMOD:hero_health=([^,\n]*)')
  local cash = payload:match('\nMOD:hero_health=' .. ('[^,\n]*,'):rep(17) .. '(%-?%d+)')
  return { wid = v[24] or 1, hid = v[25] or 0, gid = v[28] or 0, placeName = '#' .. v[8],
    heroName = hero and unesc(hero) or '?', money = tonumber(cash) or 0, modeTag = 'sim',
    dateStr = string.format('%02d.%02d.%04d', v[16] or 1, m > 0 and m <= 12 and m or 1, v[15] or 0) }
end

-- Master Registry (`idx2_0.txt` / `idx2_1.txt`): tracks Worlds, Heroes, Save Slots, and Legacy 1.1 save
function Store.loadIndex()
  if Store.index then return Store.index end
  local idx = {
    seq = 0,
    lastSlot = 0,
    nextWid = 1,
    nextHid = 1,
    worlds = {}, -- wid -> { wid, seed, sizeId, profile, nations, density, chance, baseYear, label }
    heroes = {}, -- hid -> { hid, name, sex, age, stats={6}, originNote }
    slots = {},  -- sid -> { sid, seq, wid, hid, heroName, placeName, dateStr, money, modeTag }
    bios = {},   -- completed life summaries { sid, name, years, place, epitaph }
    nextGid = 1,
    hasLegacy11 = false,
    legacySeed = nil,
  }
  local payload, seq = readAtomic('idx2')
  if payload then
    idx.seq = seq
    for line in payload:gmatch('[^\n]+') do
      local kind, rest = line:match('^(%u):(.*)$')
      if kind == 'M' then
        local ls, nw, nh, more = rest:match('^(%d+),(%d+),(%d+)(.*)$')
        if ls then idx.lastSlot, idx.nextWid, idx.nextHid = tonumber(ls), tonumber(nw), tonumber(nh) end
        local ng, opt, keys = (more or ''):match('^,(%d+),(%d+)(.*)$')
        if ng then
          idx.nextGid = tonumber(ng)
          if not Store.optsLoaded then
            opt = tonumber(opt)
            local u, d, pg = keys:match('^,(%d+),(%d+),(%d+)$')
            if u then V.keys = { up = tonumber(u), down = tonumber(d), page = pg == '1' } end
            V.setRu(opt % 2 == 0); V.sideOff, V.mapLite = fl(opt / 2) % 2 == 1, fl(opt / 4) % 2 == 1
          end
        end
      elseif kind == 'W' then
        local wid, sd, sz, pr, na, de, ch, by, lbl = rest:match('^(%d+),(%d+),(%d+),(%d+),(%d+),(%d+),(%d+),(%d+),(.*)$')
        if wid then
          wid = tonumber(wid)
          idx.worlds[wid] = {
            wid = wid, seed = tonumber(sd), sizeId = tonumber(sz), profile = tonumber(pr),
            nations = tonumber(na), density = tonumber(de), chance = tonumber(ch),
            baseYear = tonumber(by), label = unesc(lbl)
          }
        end
      elseif kind == 'H' then
        local hid, nm, sx, ag, s1, s2, s3, s4, s5, s6, note =
          rest:match('^(%d+),([^,]*),(%d+),(%d+),(%d+),(%d+),(%d+),(%d+),(%d+),(%d+),(.*)$')
        if hid then
          hid = tonumber(hid)
          idx.heroes[hid] = {
            hid = hid, name = unesc(nm), sex = tonumber(sx), age = tonumber(ag),
            stats = { tonumber(s1), tonumber(s2), tonumber(s3), tonumber(s4), tonumber(s5), tonumber(s6) },
            note = unesc(note)
          }
        end
      elseif kind == 'S' then
        local sid, sq, wid, hid, nm, pl, dt, mn, md =
          rest:match('^(%d+),(%d+),(%d+),(%d+),([^,]*),([^,]*),([^,]*),([%-%d]+),(.*)$')
        if sid then
          sid = tonumber(sid)
          idx.slots[sid] = {
            sid = sid, seq = tonumber(sq), wid = tonumber(wid), hid = tonumber(hid),
            heroName = unesc(nm), placeName = unesc(pl), dateStr = unesc(dt),
            money = tonumber(mn) or 0, modeTag = unesc(md)
          }
        end
      elseif kind == 'B' then
        local sid, nm, yrs, ep = rest:match('^(%d+),([^,]*),([^,]*),(.*)$')
        if sid then
          idx.bios[#idx.bios + 1] = { sid = tonumber(sid), name = unesc(nm), years = unesc(yrs), epitaph = unesc(ep) }
        end
      end
    end
  end

  Store.optsLoaded = true
  -- Index lost or damaged: find the slots that are still readable on the card
  if not payload then
    for sid = 0, Store.maxSlots - 1 do
      local body, sq = readAtomic('s_' .. sid)
      local info = body and Store.peek(body)
      if info then
        info.sid, info.seq = sid, sq
        idx.slots[sid] = info
        idx.nextGid = max(idx.nextGid, info.gid + 1)
        idx.nextWid = max(idx.nextWid, info.wid + 1)
      end
    end
  end

  -- Non-destructively detect Legacy 1.1 / 0.10 saves (`world0.txt` / `world1.txt`)
  for n = 0, 1 do
    local s = rawRead('world' .. n .. '.txt')
    if s then
      local a, b = s:match('^(.*),(%d+)$')
      if a and hash(a) == tonumber(b) then
        local _, sd = a:match('^(%d+),(%d+)')
        if sd then
          idx.hasLegacy11 = true
          idx.legacySeed = tonumber(sd)
        end
      end
    end
  end

  Store.index = idx
  return idx
end

function Store.saveIndex()
  local idx = Store.loadIndex()
  idx.seq = (idx.seq or 0) + 1
  local lines = { string.format('M:%d,%d,%d,%d,%d', idx.lastSlot or 0, idx.nextWid or 1, idx.nextHid or 1, idx.nextGid or 1,
    (V.ru and 0 or 1) + (V.sideOff and 2 or 0) + (V.mapLite and 4 or 0)) .. (V.keys and string.format(',%d,%d,%d', V.keys.up, V.keys.down, V.keys.page and 1 or 0) or '') }
  for wid = 1, idx.nextWid do
    local w = idx.worlds[wid]
    if w then
      lines[#lines + 1] = string.format('W:%d,%d,%d,%d,%d,%d,%d,%d,%s',
        w.wid, w.seed, w.sizeId, w.profile, w.nations, w.density, w.chance, w.baseYear, esc(w.label or ''))
    end
  end
  for hid = 1, idx.nextHid do
    local h = idx.heroes[hid]
    if h then
      local st = h.stats or {5,5,5,5,5,5}
      lines[#lines + 1] = string.format('H:%d,%s,%d,%d,%d,%d,%d,%d,%d,%d,%s',
        h.hid, esc(h.name), h.sex or 1, h.age or 22,
        st[1] or 5, st[2] or 5, st[3] or 5, st[4] or 5, st[5] or 5, st[6] or 5, esc(h.note or ''))
    end
  end
  for sid = 0, Store.maxSlots - 1 do
    local s = idx.slots[sid]
    if s then
      lines[#lines + 1] = string.format('S:%d,%d,%d,%d,%s,%s,%s,%d,%s',
        s.sid, s.seq or 1, s.wid or 1, s.hid or 0,
        esc(s.heroName or ''), esc(s.placeName or ''), esc(s.dateStr or ''), s.money or 0, esc(s.modeTag or 'sim'))
    end
  end
  for i = max(1, #idx.bios - 15), #idx.bios do
    local b = idx.bios[i]
    if b then
      lines[#lines + 1] = string.format('B:%d,%s,%s,%s', b.sid or 0, esc(b.name), esc(b.years), esc(b.epitaph))
    end
  end
  return writeAtomic('idx2', idx.seq, table.concat(lines, '\n'))
end

-- ============================================================================
-- 1. SEPARATE HEROES ROSTER (`h_<hid>.txt` & `idx2`)
-- ============================================================================
function Store.saveHeroTemplate(p, note)
  local idx = Store.loadIndex()
  local hid = p.templateId
  if not hid or not idx.heroes[hid] then
    -- Never overwrite somebody silently: a full roster must be cleaned by hand
    local cnt = 0
    for _ in pairs(idx.heroes) do cnt = cnt + 1 end
    if cnt >= Store.maxHeroes then
      V.err = L('Картотека полна (8 героев). Удалите кого-нибудь в «Картотеке».', 'The roster is full (8). Delete a hero first.')
      return nil
    else
      hid = idx.nextHid
      idx.nextHid = hid + 1
    end
  end
  local st = p.stats or { p[1] or 5, p[2] or 5, p[3] or 5, p[4] or 5, p[5] or 5, p[6] or 5 }
  idx.heroes[hid] = {
    hid = hid,
    name = p.name or 'Hero',
    sex = p.sex or 1,
    age = p.age or 22,
    stats = { st[1], st[2], st[3], st[4], st[5], st[6] },
    note = note or '',
  }
  p.templateId = hid
  Store.heroId = hid
  -- Also store extended bio preferences if any
  local detail = table.concat({
    esc(p.name or ''), p.sex or 1, p.age or 22,
    st[1], st[2], st[3], st[4], st[5], st[6],
    p.portraitId or 1, esc(note or '')
  }, ',')
  rawWrite('h_' .. hid .. '.txt', packChecked(detail))
  Store.saveIndex()
  return hid
end

function Store.loadHeroTemplate(hid)
  local idx = Store.loadIndex()
  local h = idx.heroes[hid]
  if not h then return nil end
  local raw = unpackChecked(rawRead('h_' .. hid .. '.txt'))
  local portraitId = 1
  if raw then
    local parts = {}
    for tok in raw:gmatch('[^,]+') do parts[#parts + 1] = tok end
    portraitId = tonumber(parts[10]) or 1
  end
  return {
    templateId = hid,
    name = h.name,
    custom = true,
    sex = h.sex,
    age = h.age,
    look = h.note and h.note:find('%.') and h.note or nil,
    stats = { h.stats[1], h.stats[2], h.stats[3], h.stats[4], h.stats[5], h.stats[6] },
    h.stats[1], h.stats[2], h.stats[3], h.stats[4], h.stats[5], h.stats[6],
  }
end

function Store.deleteHeroTemplate(hid)
  local idx = Store.loadIndex()
  idx.heroes[hid] = nil
  rawWrite('h_' .. hid .. '.txt', '')
  Store.saveIndex()
end

-- ============================================================================
-- 2. SEPARATE WORLDS LIBRARY & COLD HISTORY OFFLOAD (`w_<wid>_*.txt`)
-- ============================================================================
function Store.registerWorld(label, widOverride)
  local idx = Store.loadIndex()
  local wid = widOverride
  if not wid then
    -- Check if identical world params already registered
    for k, w in pairs(idx.worlds) do
      if w.seed == V.seed and w.sizeId == V.sizeId and w.profile == V.profile
         and w.nations == V.nations and w.density == V.density
         and w.chance == V.chance and w.baseYear == V.base then
        Store.worldId = k
        return k
      end
    end
    wid = idx.nextWid
    idx.nextWid = wid + 1
    -- Keep the library short: drop the oldest worlds that no save slot refers to
    local used, cnt = {}, 0
    for _, s in pairs(idx.slots) do used[s.wid or 0] = true end
    for _ in pairs(idx.worlds) do cnt = cnt + 1 end
    for k = 1, wid - 1 do
      if cnt < Store.maxWorlds then break end
      if idx.worlds[k] and not used[k] then
        idx.worlds[k] = nil; cnt = cnt - 1
        rawWrite('w_' .. k .. '_hist.txt', '')
      end
    end
  end
  idx.worlds[wid] = {
    wid = wid,
    seed = V.seed,
    sizeId = V.sizeId,
    profile = V.profile,
    nations = V.nations,
    density = V.density,
    chance = V.chance,
    baseYear = V.base,
    label = label or ('#' .. V.seed),
  }
  Store.worldId = wid
  Store.saveIndex()
  return wid
end

-- Offload cold city historical logs (`t.log` 1749..base) to SD card and free RAM!
function Store.offloadWorldHistory(wid, cities)
  if not wid or not cities then return end
  local lines = {}
  for id = 1, #cities do
    local t = cities[id]
    if t.log and #t.log > 0 then
      local pts = {}
      for j = 1, #t.log do
        local e = t.log[j]
        pts[j] = e[1] .. ':' .. e[2] .. ':' .. e[3]
      end
      lines[#lines + 1] = id .. '=' .. table.concat(pts, ';')
      -- Free cold history table from Lua heap!
      t.log = nil
    end
  end
  if #lines > 0 then
    rawWrite('w_' .. wid .. '_hist.txt', packChecked(table.concat(lines, '\n')))
  end
end

-- Read a single city's cold history log back from SD card on demand (zero permanent RAM!)

-- ============================================================================
-- 3. ON-DEMAND RAM PAGER (ACTIVE TOWN SWAP + PAGED DIARY/PRESS + DISTANT KNOW)
-- ============================================================================
function Store.townFile(sid, cid)
  return string.format('s_%d_t%d.txt', sid or Store.slot or 0, cid)
end

function Store.flushActiveTown()
  local cid = Store.activeTownId
  local data = Store.activeTownData
  if not cid or not data or not data.dirty then return end
  local mod = App.mods.items_housing
  local payload = mod and mod.packTownState and mod.packTownState(data) or ''
  if payload ~= '' then
    writeSide(Store.townFile(Store.slot, cid), payload)
  end
  data.dirty = false
end

-- Swaps active town in RAM: flushes previous town to SD card, frees its tables, loads new town!
function Store.swapActiveTown(newCid)
  if Store.activeTownId == newCid and Store.activeTownData then
    return Store.activeTownData
  end
  if Store.activeTownId and Store.activeTownData then
    Store.flushActiveTown()
    Store.activeTownData = nil
  end
  Store.activeTownId = newCid
  if not newCid then return nil end
  local raw = readSide(Store.townFile(Store.slot, newCid))
  local mod = App.mods.items_housing
  if raw and mod and mod.unpackTownState then
    Store.activeTownData = mod.unpackTownState(newCid, raw)
  else
    Store.activeTownData = mod and mod.initTownState and mod.initTownState(newCid) or { cid = newCid, dirty = false }
  end
  return Store.activeTownData
end

-- Copy side files between the running game (slot 0) and a manual slot
function Store.copySlotSidecars(fromSid, toSid, visitedIds, logPages, pressPages)
  if fromSid == toSid then return end
  local function copy(a, b)
    local body = readSide(a)
    if body then writeSide(b, body) else
      local old = rawRead(b)
      if old then rawWrite(b, '') end
    end
  end
  for i = 1, #(visitedIds or {}) do
    local cid = visitedIds[i]
    V.pause(12)
    copy(Store.townFile(fromSid, cid), Store.townFile(toSid, cid))
    copy(string.format('s_%d_k%d.txt', fromSid, cid), string.format('s_%d_k%d.txt', toSid, cid))
  end
  for p = 1, (logPages or 0) do V.pause(12); copy(string.format('s_%d_lg%d.txt', fromSid, p), string.format('s_%d_lg%d.txt', toSid, p)) end
  for p = 1, (pressPages or 0) do V.pause(12); copy(string.format('s_%d_pr%d.txt', fromSid, p), string.format('s_%d_pr%d.txt', toSid, p)) end
end

-- Paged logbook / newspaper archiver: flushes oldest `pageSize` entries to SD when hot buffer exceeds limit
function Store.pushPagedEntry(buf, pageCounterKey, kindTag, entryStr)
  buf[#buf + 1] = entryStr
  local limit = Store.hotLogLimit + Store.pageSize
  if #buf >= limit then
    local pageNum = (V[pageCounterKey] or 0) + 1
    local batch = {}
    for i = 1, Store.pageSize do
      batch[i] = esc(buf[i])
    end
    local fname = string.format('s_%d_%s%d.txt', Store.slot or 0, kindTag, pageNum)
    if writeSide(fname, table.concat(batch, '\n')) then
      V[pageCounterKey] = pageNum
      local remain = #buf - Store.pageSize
      for i = 1, remain do buf[i] = buf[i + Store.pageSize] end
      for i = #buf, remain + 1, -1 do buf[i] = nil end
    end
  end
end

function Store.readArchivePage(kindTag, pageNum, sid)
  local fname = string.format('s_%d_%s%d.txt', sid or Store.slot or 0, kindTag, pageNum)
  local raw = readSide(fname)
  if not raw then return {} end
  local out = {}
  for line in raw:gmatch('[^\n]+') do out[#out + 1] = unesc(line) end
  return out
end

-- Distant city knowledge paging (`s_<sid>_k<cid>.txt`)
function Store.writeCityNotes(cid, serialized, sid)
  local fname = string.format('s_%d_k%d.txt', sid or Store.slot or 0, cid)
  return writeSide(fname, serialized)
end

function Store.readCityNotes(cid, sid)
  local fname = string.format('s_%d_k%d.txt', sid or Store.slot or 0, cid)
  return readSide(fname)
end

-- Small files that outlive any one life: who lived here before, which challenges were met
function Store.keep(name, t) return rawWrite(name .. '.txt', packChecked(V.packT(t))) end
function Store.kept(name) local b = unpackChecked(rawRead(name .. '.txt')); return b and V.unpackT(b) or {} end

-- Hall-of-fame completed biography (`bio_<id>.txt`)
function Store.saveCompletedBio(heroName, yearsStr, epitaph, fullText)
  local idx = Store.loadIndex()
  local bid = 1
  for _, b in ipairs(idx.bios) do bid = max(bid, (b.sid or 0) + 1) end
  while #idx.bios >= 16 do
    local old = table.remove(idx.bios, 1)
    rawWrite('bio_' .. (old.sid or 0) .. '.txt', '')
  end
  idx.bios[#idx.bios + 1] = { sid = bid, name = heroName, years = yearsStr, epitaph = epitaph }
  rawWrite('bio_' .. bid .. '.txt', packChecked(fullText))
  Store.saveIndex()
  return bid
end

function Store.readCompletedBio(bid)
  return unpackChecked(rawRead('bio_' .. bid .. '.txt'))
end

-- ============================================================================
-- 4. PROGRESS SAVE SLOTS (`s_<sid>_0.txt` / `s_<sid>_1.txt` + Legacy 1.1)
-- ============================================================================
-- The sequence number must continue from the newest file on the card, not from the index: an index
-- that was lost or rolled back would otherwise make an old save win over a new one.
local function nextSeq(sid)
  Store.seqs = Store.seqs or {}
  if not Store.seqs[sid] then
    local _, onDisk = readAtomic('s_' .. sid)
    local meta = Store.loadIndex().slots[sid]
    Store.seqs[sid] = max(onDisk or 0, meta and meta.seq or 0, 0)
  end
  return Store.seqs[sid] + 1
end

function Store.buildPayload()
  local ints = {
    V.seed, V.profile, V.encode(), V.sel, V.center,
    V.ru and 1 or 0, V.boat and 1 or 0, V.hero, V.sizeId,
    V.ocean and 2 or V.legacy and 0 or 1, V.nations, V.density, V.chance,
    V.base, V.year, V.day, V.hour or 8, V.minute or 0, V.elapsed,
    V.car and 2 or V.boat and 3 or 1,
    V.atlasMode and 1 or 0,
    V.txSeq or 0, V.hr or 19,
    Store.worldId or 1, Store.heroId or 0,
    V.logPages or 0, V.pressPages or 0,
    V.gid or 0, V.gv or 1,
  }
  for i = 1, #ints do ints[i] = string.format('%d', fl(ints[i])) end
  local sections = { 'CORE=' .. table.concat(ints, ',') }
  if App.mods.world and App.mods.world.packWorldDelta then
    local wd = App.mods.world.packWorldDelta()
    if wd and wd ~= '' then sections[#sections + 1] = 'WDELTA=' .. wd end
  end
  local hot = {}
  for i, e in ipairs(V.logbook or {}) do hot[i] = esc(e):gsub('\n', ' ') end
  if #hot > 0 then sections[#sections + 1] = 'LOG=' .. table.concat(hot, ';') end
  for i = 1, #App.order do
    local name = App.order[i]
    local m = App.mods[name]
    if m and m.pack then
      local s = m.pack()
      if s and s ~= '' then sections[#sections + 1] = 'MOD:' .. name .. '=' .. (tostring(s):gsub('\n', ' ')) end
    end
    if m and m.extra then
      local s = V.packT(m.extra())
      if s and s ~= '{}' then sections[#sections + 1] = 'EXT:' .. name .. '=' .. s end
    end
  end
  return table.concat(sections, '\n')
end

local function visitedIds()
  local k = App.mods.knowledge
  return k and k.visitedCityIds and k.visitedCityIds() or nil
end

function Store.saveSlot(targetSid, force)
  if not V.S or not V.person then return false end
  if not force and not V.dirty then return true end
  local sid = targetSid or 0
  Store.flushActiveTown()
  local seqNum = nextSeq(sid)
  if not writeAtomic('s_' .. sid, seqNum, Store.buildPayload()) then return false end
  Store.seqs[sid] = seqNum
  Store.copySlotSidecars(Store.slot or 0, sid, visitedIds(), V.logPages, V.pressPages)

  local idx = Store.loadIndex()
  local old = idx.slots[sid]
  local p = V.person
  local meta = {
    sid = sid, seq = seqNum, gid = V.gid or 0,
    wid = Store.worldId or 1, hid = Store.heroId or 0,
    heroName = p.name or L('Путник', 'Traveller'),
    placeName = App.mods.world and App.mods.world.shortPlace(V.hero) or ('#' .. V.hero),
    dateStr = V.stamp(0), money = fl(p.cash or 0), modeTag = V.atlasMode and 'atlas' or 'sim',
  }
  idx.slots[sid] = meta
  idx.lastSlot = 0
  -- The index only describes slots on the start screen, so rewrite it when the description changed
  if sid ~= 0 or not old or old.dateStr ~= meta.dateStr or old.placeName ~= meta.placeName or old.heroName ~= meta.heroName then
    Store.saveIndex()
  end
  if sid == 0 then V.dirty = false end
  return true
end

-- Validate everything first: a damaged slot must leave the running game untouched
function Store.loadSlot(sid)
  local payload = readAtomic('s_' .. sid)
  local v = payload and coreNumbers(payload)
  if not v or not payload:find('\nMOD:hero_health=', 1, true) then
    V.err = payload and L('Сохранение повреждено и не загружено.', 'This save is damaged and was not loaded.')
      or L('Сохранение не читается.', 'This save cannot be read.')
    return false
  end
  local modData, extData, wdelta, log = {}, {}, nil, nil
  for line in payload:gmatch('[^\n]+') do
    if line:sub(1, 7) == 'WDELTA=' then wdelta = line:sub(8)
    elseif line:sub(1, 4) == 'LOG=' then log = line:sub(5)
    else
      local mname, mval = line:match('^MOD:([%w_]+)=(.*)$')
      if mname then modData[mname] = mval end
      mname, mval = line:match('^EXT:([%w_]+)=(.*)$')
      if mname then extData[mname] = mval end
    end
  end

  App.coldHold(1)
  App.resetState()
  V.gid, V.gv = v[28] or 0, v[29] or 1
  Store.slot = sid
  Store.activeTownId, Store.activeTownData = nil, nil
  V.seed, V.profile = v[1], v[2]
  local savedSel, savedCenter, savedHero = v[4], v[5], v[8]
  V.setRu(v[6] == 1); V.boat = (v[7] == 1)
  V.sizeId = clamp(v[9] or 1, 1, 4)
  V.ocean, V.legacy = (v[10] == 2), (v[10] == 0)
  V.nations, V.density, V.chance = v[11] or 3, v[12] or 5, v[13] or 6
  V.pendingChance = V.chance
  V.nn, V.nd = V.nations, V.density
  V.base, V.year, V.day = v[14] or 1932, v[15] or 1932, v[16] or 1
  V.hour, V.minute, V.elapsed = v[17] or 8, v[18] or 0, v[19] or 0
  V.atlasMode = (v[21] == 1)
  V.txSeq = v[22] or 0
  V.lastTx = V.txSeq
  Store.worldId, Store.heroId = v[24] or 1, v[25] or 0
  V.logPages, V.pressPages = v[26] or 0, v[27] or 0
  V.civic, V.modern = true, true
  V.decode(v[3])
  V.logbook = {}
  for e in (log or ''):gmatch('[^;]+') do V.logbook[#V.logbook + 1] = unesc(e) end
  local keepLog = V.logbook

  if App.mods.world then
    App.mods.world.resize(V.sizeId)
    V.restoredDelta = wdelta
    App.mods.world.gen(savedHero, true)
    V.restoredDelta = nil
  end
  V.hero = savedHero
  V.quiet = true
  for i = 1, #App.order do
    V.pause(6)
    local m = App.mods[App.order[i]]
    if m and m.unpack then m.unpack(modData[App.order[i]]) end
    if m and m.setExtra then m.setExtra(V.unpackT(extData[App.order[i]])) end
  end
  if V.Scene then V.Scene.shut() end
  App.coldHold(-1)
  V.quiet = nil
  V.hr = v[23] or 19
  V.logbook = keepLog
  V.hero = savedHero or V.hero
  V.sel, V.center = savedSel or V.hero, savedCenter or V.hero
  if App.mods.civic then V.Civic.refresh() end
  if App.mods.world then
    App.mods.world.pickMode(v[20] or 1)
    App.mods.world.updateRoutes()
  end
  V.layerKey = nil
  V.pause(20)
  -- From here on the life runs in slot 0, so continuing never touches the manual copy
  Store.copySlotSidecars(sid, 0, visitedIds(), V.logPages, V.pressPages)
  Store.slot = 0
  local cur = V.S and V.S(V.hero)
  if cur and cur > 0 then Store.swapActiveTown(cur) end
  V.inGame, V.nav, V.savedDay, V.saveTaps = true, {}, V.elapsed, 0
  V.pause(40)
  if sid ~= 0 then Store.saveSlot(0, true) end
  V.dirty = false
  V.screen = cur and 'place' or 'map'
  V.open(V.screen)
  if V.person and not V.person.alive and App.screens.bio_end then V.screen = 'bio_end' end
  return true
end

function Store.deleteSlot(sid)
  local idx = Store.loadIndex()
  for b = 0, 1 do rawWrite('s_' .. sid .. '_' .. b .. '.txt', '') end
  idx.slots[sid] = nil
  if Store.seqs then Store.seqs[sid] = nil end
  if idx.lastSlot == sid then idx.lastSlot = 0 end
  return Store.saveIndex()
end

-- Give a new life its own id, so nothing left in the side files of slot 0 can leak into it
function Store.newGame()
  local idx = Store.loadIndex()
  V.gid = idx.nextGid or 1
  idx.nextGid = V.gid + 1
  Store.slot, Store.activeTownId, Store.activeTownData = 0, nil, nil
  Store.heroId = 0
end

-- Non-destructive Legacy 1.1 (`world0.txt` / `world1.txt`) reader & migrator (TZ Compatibility rules!)
function Store.readLegacy11()
  local bestSeq, bestA = 0, nil
  for n = 0, 1 do
    local s = rawRead('world' .. n .. '.txt')
    if s then
      local a, b = s:match('^(.*),(%d+)$')
      if a and hash(a) == tonumber(b) then
        local extra = a:match('(|.*)$')
        local numPart = a:match('^[%d,]+') or ''
        local v = {}
        for t in numPart:gmatch('%d+') do v[#v + 1] = tonumber(t) end
        if #v >= 8 and v[1] > bestSeq then
          bestSeq = v[1]
          bestA = { nums = v, extra = extra }
        end
      end
    end
  end
  return bestA
end

function Store.importLegacy11(asSimulator, targetSid)
  local leg = Store.readLegacy11()
  if not leg then return false end
  local v = leg.nums
  App.resetState()
  Store.newGame()
  V.gv, V.logPages, V.pressPages = 1, 0, 0
  local restored = nil
  local epoch = 2026
  if v[#v] == 10001 and #v >= 21 and v[#v - 1] >= 1850 and v[#v - 1] <= 2005 then
    table.remove(v); epoch = table.remove(v)
  end
  if #v >= 21 and v[#v] == 14014 and #v == 21 + 3 * v[#v - 1] then
    restored = {}
    for i = 1, v[#v - 1] do
      local j = 17 + 3 * i
      restored[i] = { v[j], v[j + 1], v[j + 2] }
    end
    for j = #v, 20, -1 do v[j] = nil end
  end
  local year, day, elapsed, mode = 2026, 1, 0, 1
  if #v >= 16 and v[#v] == 12012 then
    table.remove(v); mode = table.remove(v); elapsed = table.remove(v); day = table.remove(v); year = table.remove(v)
  end
  if not (#v == 8 or #v == 9 or #v == 10 or #v == 11 or #v == 13 or #v == 14) then return false end

  V.base = epoch
  V.civic = (#v == 14)
  V.chance = v[14] or 6
  V.pendingChance = V.chance
  V.modern = (#v >= 13)
  V.nations = v[12] or 6
  V.density = v[13] or 5
  V.nn = V.modern and V.nations or 3
  V.nd = V.density
  V.ocean = (v[11] == 2)
  V.legacy = ((v[11] or 0) == 0)
  local sz = v[10] or 1
  local savedHero = v[9]
  V.seed, V.profile = v[2], v[3]
  V.sel, V.center = v[5], v[6]
  V.setRu(v[7] == 1)
  V.boat = (v[8] == 1)
  V.decode(v[4])
  V.year, V.day, V.elapsed = year, day, elapsed
  V.atlasMode = not asSimulator

  if App.mods.world then
    App.mods.world.resize(sz)
    V.restored11 = restored
    App.mods.world.gen(savedHero, true)
    V.restored11 = nil
  end

  -- Migrate 1.1 hero & logbook per TZ Compatibility specification:
  -- * Keep name, age, coordinates, diary; carry Endurance/Navigation/Driving into skills
  -- * Do NOT grant car/boat ownership; switch to walking on land; if on water, move to nearest shore!
  -- * Do NOT convert previous map browsing into confirmed knowledge!
  if App.mods.hero_health and App.mods.hero_health.migrateFrom11 then
    App.mods.hero_health.migrateFrom11(leg.extra, asSimulator)
  end
  if asSimulator then
    V.car = false
    V.boat = false
    if App.mods.world then App.mods.world.ensureSafeShore() end
  else
    if App.mods.world then App.mods.world.pickMode(mode or (V.boat and 3 or 1)) end
  end

  Store.registerWorld('#' .. V.seed .. ' (1.1)')
  if App.mods.world then App.mods.world.updateRoutes() end
  V.inGame, V.dirty = true, true
  Store.saveSlot(0, true)
  V.screen = 'map'
  return true
end

V.Store = Store
App.reg('storage', Store)
