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
local fl, min, max = App.math.fl, App.math.min, App.math.max

local Store = {
  slot = 1,          -- Active progress save slot (0 = auto, 1..5 = user slots)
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
  local ok = pcall(function()
    ctx.storage:write(fname, data)
    Store.ioWrites = Store.ioWrites + 1
  end)
  if not ok then
    V.err = L('Ошибка записи на карту', 'SD write failed')
    return false
  end
  local verify = rawRead(fname)
  if verify ~= data then
    V.err = L('Ошибка проверки файла', 'Storage verify failed')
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
    hasLegacy11 = false,
    legacySeed = nil,
  }
  local payload, seq = readAtomic('idx2')
  if payload then
    idx.seq = seq
    for line in payload:gmatch('[^\n]+') do
      local kind, rest = line:match('^(%u):(.*)$')
      if kind == 'M' then
        local ls, nw, nh = rest:match('^(%d+),(%d+),(%d+)$')
        if ls then idx.lastSlot, idx.nextWid, idx.nextHid = tonumber(ls), tonumber(nw), tonumber(nh) end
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
  local lines = { string.format('M:%d,%d,%d', idx.lastSlot or 0, idx.nextWid or 1, idx.nextHid or 1) }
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
    -- Count active heroes; reuse oldest if above cap
    local cnt = 0
    for _ in pairs(idx.heroes) do cnt = cnt + 1 end
    if cnt >= Store.maxHeroes then
      for k = 1, idx.nextHid do
        if idx.heroes[k] then hid = k; break end
      end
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
    portraitId = portraitId,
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
function Store.readCityHistory(wid, cityId)
  if not wid or not cityId then return {} end
  local raw = unpackChecked(rawRead('w_' .. wid .. '_hist.txt'))
  if not raw then return {} end
  local prefix = tostring(cityId) .. '='
  for line in raw:gmatch('[^\n]+') do
    if line:sub(1, #prefix) == prefix then
      local body = line:sub(#prefix + 1)
      local out = {}
      for item in body:gmatch('[^;]+') do
        local y, pop, lbl = item:match('^(%d+):(%d+):(.*)$')
        if y then out[#out + 1] = { tonumber(y), tonumber(pop), lbl } end
      end
      return out
    end
  end
  return {}
end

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
    rawWrite(Store.townFile(Store.slot, cid), packChecked(payload))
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
  local raw = unpackChecked(rawRead(Store.townFile(Store.slot, newCid)))
  local mod = App.mods.items_housing
  if raw and mod and mod.unpackTownState then
    Store.activeTownData = mod.unpackTownState(newCid, raw)
  else
    Store.activeTownData = mod and mod.initTownState and mod.initTownState(newCid) or { cid = newCid, dirty = false }
  end
  return Store.activeTownData
end

-- Copy per-town swap files when saving from slot A to a different slot B (e.g. Autosave -> Manual Slot 2)
function Store.copySlotSidecars(fromSid, toSid, visitedIds, logPages, pressPages)
  if fromSid == toSid then return end
  if visitedIds then
    for i = 1, #visitedIds do
      local cid = visitedIds[i]
      local tRaw = rawRead(Store.townFile(fromSid, cid))
      if tRaw then rawWrite(Store.townFile(toSid, cid), tRaw) end
      local kRaw = rawRead(string.format('s_%d_k%d.txt', fromSid, cid))
      if kRaw then rawWrite(string.format('s_%d_k%d.txt', toSid, cid), kRaw) end
    end
  end
  for p = 1, (logPages or 0) do
    local lRaw = rawRead(string.format('s_%d_lg%d.txt', fromSid, p))
    if lRaw then rawWrite(string.format('s_%d_lg%d.txt', toSid, p), lRaw) end
  end
  for p = 1, (pressPages or 0) do
    local pRaw = rawRead(string.format('s_%d_pr%d.txt', fromSid, p))
    if pRaw then rawWrite(string.format('s_%d_pr%d.txt', toSid, p), pRaw) end
  end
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
    if rawWrite(fname, packChecked(table.concat(batch, '\n'))) then
      V[pageCounterKey] = pageNum
      local remain = #buf - Store.pageSize
      for i = 1, remain do buf[i] = buf[i + Store.pageSize] end
      for i = #buf, remain + 1, -1 do buf[i] = nil end
    end
  end
end

function Store.readArchivePage(kindTag, pageNum, sid)
  local fname = string.format('s_%d_%s%d.txt', sid or Store.slot or 0, kindTag, pageNum)
  local raw = unpackChecked(rawRead(fname))
  if not raw then return {} end
  local out = {}
  for line in raw:gmatch('[^\n]+') do out[#out + 1] = unesc(line) end
  return out
end

-- Distant city knowledge paging (`s_<sid>_k<cid>.txt`)
function Store.writeCityNotes(cid, serialized, sid)
  local fname = string.format('s_%d_k%d.txt', sid or Store.slot or 0, cid)
  return rawWrite(fname, packChecked(serialized))
end

function Store.readCityNotes(cid, sid)
  local fname = string.format('s_%d_k%d.txt', sid or Store.slot or 0, cid)
  return unpackChecked(rawRead(fname))
end

-- Hall-of-fame completed biography (`bio_<id>.txt`)
function Store.saveCompletedBio(heroName, yearsStr, epitaph, fullText)
  local idx = Store.loadIndex()
  local bid = #idx.bios + 1
  idx.bios[bid] = { sid = bid, name = heroName, years = yearsStr, epitaph = epitaph }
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
function Store.saveSlot(targetSid, force)
  if not V.S then return false end
  if not force and not V.dirty then return true end
  local prevSid = Store.slot or 0
  local sid = targetSid ~= nil and targetSid or prevSid

  -- Flush active town sidecar first
  Store.flushActiveTown()

  local idx = Store.loadIndex()
  local slotMeta = idx.slots[sid] or { sid = sid, seq = 0 }
  slotMeta.seq = (slotMeta.seq or 0) + 1

  -- Header core state
  local hdr = table.concat({
    V.seed, V.profile, V.encode(), V.sel, V.center,
    V.ru and 1 or 0, V.boat and 1 or 0, V.hero, V.sizeId,
    V.ocean and 2 or 1, V.nations, V.density, V.chance,
    V.base, V.year, V.day, V.hour or 8, V.minute or 0, V.elapsed,
    V.car and 2 or V.boat and 3 or 1,
    V.atlasMode and 1 or 0,
    V.txSeq or 0, V.hr or 19,
    Store.worldId or 1, Store.heroId or 0,
    V.logPages or 0, V.pressPages or 0,
  }, ',')

  local sections = { 'CORE=' .. hdr }

  -- Save demographic deltas & road upgrades if years advanced
  if App.mods.world and App.mods.world.packWorldDelta then
    local wd = App.mods.world.packWorldDelta()
    if wd and wd ~= '' then sections[#sections + 1] = 'WDELTA=' .. wd end
  end

  -- Let every enabled module pack its own isolated state slice!
  for i = 1, #App.order do
    local name = App.order[i]
    local m = App.mods[name]
    if m and m.pack then
      local s = m.pack()
      if s and s ~= '' then
        sections[#sections + 1] = 'MOD:' .. name .. '=' .. s
      end
    end
  end

  local payload = table.concat(sections, '\n')
  if not writeAtomic('s_' .. sid, slotMeta.seq, payload) then
    return false
  end

  -- Copy sidecar files if saving into a different manual slot
  if prevSid ~= sid then
    local visited = App.mods.knowledge and App.mods.knowledge.visitedCityIds and App.mods.knowledge.visitedCityIds() or nil
    Store.copySlotSidecars(prevSid, sid, visited, V.logPages, V.pressPages)
  end

  Store.slot = sid
  local heroObj = V.person
  slotMeta.wid = Store.worldId or 1
  slotMeta.hid = Store.heroId or 0
  slotMeta.heroName = heroObj and heroObj.name or L('Путник', 'Traveller')
  slotMeta.placeName = App.mods.world and App.mods.world.shortPlace(V.hero) or ('#' .. V.hero)
  slotMeta.dateStr = V.stamp(0)
  slotMeta.money = heroObj and heroObj.cash or 0
  slotMeta.modeTag = V.atlasMode and 'atlas' or 'sim'
  idx.slots[sid] = slotMeta
  idx.lastSlot = sid
  Store.saveIndex()

  -- Also keep legacy `world0/1.txt` updated ONLY when in pure 1.1 Atlas mode if desired;
  -- in Simulator mode we leave original 1.1 `world0.txt`/`world1.txt` untouched as TZ requires!
  V.dirty = false
  return true
end

function Store.loadSlot(sid)
  local payload, seq = readAtomic('s_' .. sid)
  if not payload then return false end
  Store.slot = sid
  Store.activeTownId = nil
  Store.activeTownData = nil

  local coreLine
  local modData = {}
  local wdelta
  for line in payload:gmatch('[^\n]+') do
    if line:sub(1, 5) == 'CORE=' then
      coreLine = line:sub(6)
    elseif line:sub(1, 7) == 'WDELTA=' then
      wdelta = line:sub(8)
    else
      local mname, mval = line:match('^MOD:([%w_]+)=(.*)$')
      if mname then modData[mname] = mval end
    end
  end
  if not coreLine then return false end

  local v = {}
  for tok in coreLine:gmatch('[%-%d]+') do v[#v + 1] = tonumber(tok) end
  if #v < 20 then return false end

  V.seq = seq
  V.seed, V.profile = v[1], v[2]
  local enc, savedSel, savedCenter = v[3], v[4], v[5]
  V.ru, V.boat = (v[6] == 1), (v[7] == 1)
  local savedHero = v[8]
  V.sizeId = v[9] or 1
  V.ocean = (v[10] == 2)
  V.legacy = (v[10] == 0)
  V.nations, V.density, V.chance = v[11] or 3, v[12] or 5, v[13] or 6
  V.pendingChance = V.chance
  V.nn, V.nd = V.nations, V.density
  V.base, V.year, V.day = v[14] or 1932, v[15] or 1932, v[16] or 1
  V.hour, V.minute, V.elapsed = v[17] or 8, v[18] or 0, v[19] or 0
  local moveMode = v[20] or 1
  V.atlasMode = (v[21] == 1)
  V.txSeq = v[22] or 0
  V.lastTx = V.txSeq
  V.hr = v[23] or 19
  Store.worldId = v[24] or 1
  Store.heroId = v[25] or 0
  V.logPages = v[26] or 0
  V.pressPages = v[27] or 0
  V.civic = true
  V.modern = true

  V.decode(enc)
  if App.mods.world then
    App.mods.world.resize(V.sizeId)
    V.restoredDelta = wdelta
    App.mods.world.gen(savedHero, true)
    V.restoredDelta = nil
  end

  -- Unpack each enabled module's state slice
  for i = 1, #App.order do
    local name = App.order[i]
    local m = App.mods[name]
    if m and m.unpack then
      m.unpack(modData[name])
    end
  end

  V.hero = savedHero or V.hero
  V.sel, V.center = savedSel or V.hero, savedCenter or V.hero
  if App.mods.world then
    App.mods.world.pickMode(moveMode)
    App.mods.world.updateRoutes()
  end

  -- Load active town sidecar if hero is in a settlement
  local curCityId = V.S and V.S(V.hero) or 0
  if curCityId > 0 then Store.swapActiveTown(curCityId) end

  local idx = Store.loadIndex()
  idx.lastSlot = sid
  Store.saveIndex()
  V.dirty = false
  V.screen = 'map'
  return true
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
  V.ru = (v[7] == 1)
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
  Store.slot = targetSid or 1
  if App.mods.world then App.mods.world.updateRoutes() end
  V.dirty = true
  Store.saveSlot(Store.slot, true)
  V.screen = 'map'
  return true
end

V.Store = Store
App.reg('storage', Store)
