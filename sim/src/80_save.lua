-- The life is kept as one text: tables, numbers, strings and yes/no, nothing else. The reader has no load(),
-- so the text is read back by hand.
-- To keep it short: @abc is a pair {ru, en} that stands in the text bank under abc (00_base; the numbers of the bank never
-- change, sim/texts.txt), = is the same string as the one before it, #4n:... is a list of n whole numbers of four signs each.
local S = Sim
local L = S.L
-- The format of a life. When what is kept in it changes its meaning, raise the number and add the step that turns a life of
-- the format before into this one: S.STEPS[1] = function(st) ... end makes 2 of 1. The steps run one after another, so a
-- life of any released version opens. Nothing else in the game looks at how old a save is.
S.FORMAT, S.STEPS = 1, {}
local SIGNS = '0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz+-'
local signOf = {} -- the byte of a sign -> its value
for i = 1, 64 do signOf[SIGNS:byte(i)] = i - 1 end
local escape = { ['\\'] = '\\\\', ['"'] = '\\"', ['\n'] = '\\n' }
local function keyOrder(a,b) return tostring(a) < tostring(b) end
-- a list of n whole numbers as signs of one width; the pieces go to out
local function pack(v, n, wide, out)
  local buf, m = {}, 0
  out[#out + 1] = '#' .. wide .. n .. ':'
  for i = 1, n do
    local x = v[i]
    for k = wide - 1, 0, -1 do m = m + 1; buf[m] = SIGNS:byte((x >> 6 * k & 63) + 1) end
    if m >= 64 or i == n then out[#out + 1] = string.char(table.unpack(buf, 1, m)); m = 0 end
  end
end
-- Bound the scratch array even for long diaries. The output is byte-for-byte the same.
local function put(v, out, chunks)
  if #out >= 192 then
    S.room()
    chunks[#chunks+1] = table.concat(out)
    for i=#out,1,-1 do out[i]=nil end
  end
  local tv = type(v)
  if tv == 'number' then out[#out + 1] = string.format('%d', v)
  elseif tv == 'boolean' then out[#out + 1] = v and 'T' or 'F'
  elseif tv == 'string' then out[#out + 1] = '"' .. v:gsub('[\\"\n]', escape) .. '"'
  elseif tv == 'table' then
    local n, top = 0, 0 -- top: the largest number of the list, or none if something else stands in it
    while true do
      local x = v[n + 1]
      if x == nil then break end
      n = n + 1
      top = top and math.type(x) == 'integer' and x >= 0 and x < 16777216 and (x > top and x or top)
    end
    local keys
    for k in pairs(v) do if not (math.type(k) == 'integer' and k >= 1 and k <= n) then keys = keys or {}; keys[#keys + 1] = k end end
    if not keys then
      if n == 2 and v[1] == v[2] and type(v[1]) == 'string' and v[1]:find('^\11...$') then out[#out + 1] = '@' .. v[1]:sub(2); return end
      if n >= 6 and top then return pack(v, n, top < 4096 and 2 or 4, out) end
    end
    out[#out + 1] = '{'
    for i = 1, n do
      if i > 1 and v[i] == v[i - 1] and type(v[i]) == 'string' then out[#out + 1] = '=' else put(v[i], out, chunks) end
      out[#out + 1] = ','
    end
    if keys then
      table.sort(keys, keyOrder)
      for _, k in ipairs(keys) do
        if type(k) == 'string' then assert(k:match('^[%a_][%w_:]*$'), 'invalid save key: ' .. k)
        else assert(math.type(k) == 'integer', 'invalid save index') end
        out[#out + 1] = type(k) == 'number' and '[' .. k .. ']=' or k .. '='
        put(v[k], out, chunks); out[#out + 1] = ','
      end
    end
    out[#out + 1] = '}'
  else error('cannot be saved: ' .. tv) end
end
function S.dump(v)
  S.room()
  local out, chunks = {}, {}
  put(v, out, chunks)
  S.room()
  local tail = table.concat(out)
  if #chunks == 0 then return tail end
  chunks[#chunks+1] = tail
  out = nil
  S.room()
  return table.concat(chunks)
end

local function get(s, i)
  local c = s:sub(i, i)
  if c == '{' then
    local t, n = {}, 0
    i = i + 1
    while true do
      c = s:sub(i, i)
      if c == '}' then return t, i + 1 end
      local key
      if c == '[' then
        local j = s:find(']', i, true)
        assert(s:sub(j + 1, j + 1) == '='); key = assert(math.tointeger(s:sub(i + 1, j - 1))); i = j + 2
      else
        local a, b = s:find('^[%a_][%w_:]*=', i)
        if a then key = s:sub(a, b - 1); i = b + 1
        end
      end
      local v
      if not key and c == '=' then v, i = t[n], i + 1 else v, i = get(s, i) end
      if key then t[key] = v else n = n + 1; t[n] = v end
      if s:byte(i) ~= 44 then error('missing comma') end
      i = i + 1
    end
  elseif c == '"' then
    local j = i + 1
    while true do
      local q = s:find('["\\]', j)
      if s:sub(q, q) == '"' then
        local body = s:sub(i + 1, q - 1)
        if body:find('\\', 1, true) then body = body:gsub('\\(.)', function(e) return e == 'n' and '\n' or e end) end
        return body, q + 1
      end
      j = q + 2
    end
  elseif c == '@' then
    local mark = '\11' .. s:sub(i + 1, i + 3)
    return { mark, mark }, i + 4
  elseif c == '#' then
    local wide, count, at = s:match('^([24])(%d+):()', i + 1)
    wide, count = tonumber(wide), tonumber(count)
    local t, stop = {}, at + wide * count
    assert(stop <= #s + 1, 'a list is cut short')
    local n = 0
    while at < stop do
      if wide == 2 then
        local a, b = s:byte(at, at + 1)
        n = n + 1; t[n] = signOf[a] << 6 | signOf[b]
      else
        local a, b, d, e = s:byte(at, at + 3)
        n = n + 1; t[n] = signOf[a] << 18 | signOf[b] << 12 | signOf[d] << 6 | signOf[e]
      end
      at = at + wide
    end
    return t, stop
  elseif c == 'T' then return true, i + 1
  elseif c == 'F' then return false, i + 1
  else
    local a, b = s:find('^-?%d+', i)
    return assert(math.tointeger(s:sub(a, b))), b + 1
  end
end
function S.parse(s, from, to)
  local t, i = get(s, from or 1)
  assert(i == (to or #s) + 1, 'trailing save data')
  return t
end

-- The last known good copy is never the target of the next write.
local FILE, FILE2, HEAD = 'sim.txt', 'simb.txt', 'simhead.txt'
local seq, active, header
local function read(name)
  S.room() -- a copy that did not fit would look like a copy that is not there
  local ok, s, err = pcall(ctx.storage.read, ctx.storage, name)
  if not ok and S.short(s) or ok and s == nil and err == 'out_of_memory' then
    S.relief()
    ok, s = pcall(ctx.storage.read, ctx.storage, name)
  end
  if ok and type(s) == 'string' then return s end
end
function S.writeFile(name, data)
  if not data then return false end
  local card = ctx.storage
  local ok, result, err = pcall(card.write, card, name, data)
  if not ok or result == false or result == nil and err then return false end
  -- Is it there, and whole? The size tells, without a second copy of the text in memory; damage within is found by the
  -- checksum at the next opening, and then the copy before it is taken
  if card.size then
    local good, n = pcall(card.size, card, name)
    if good and n then return n == #data end
  end
  return read(name) == data
end
-- A short checksum for accidental corruption, using the same low bits on both Lua builds.
-- from, to: the part of the text, so that a long save is not copied for it
local function checksum(s, n, from, to)
  local v, i = n, from or 1
  to = to or #s
  while i + 15 <= to do
    local a, b, c, d = string.unpack('<i4i4i4i4', s, i)
    v = ((((v * 33 + a) * 33 + b) * 33 + c) * 33 + d) & 0xffffffff
    i = i + 16
  end
  for j = i, to do v = (v * 33 + s:byte(j)) & 0xffffffff end
  return (v ~ (v >> 16)) & 0x7fffffff
end
local function number(s)
  if type(s) ~= 'string' or s:sub(1, 3) ~= 'S2{' then return end
  local n = tonumber(s:match('\n#(%d+)$'))
  if n and math.type(n) == 'integer' and n < 2147483647 then return n end
end
local function copies()
  local a, b = read(FILE), read(FILE2)
  local x, y = number(a) or -1, number(b) or -1
  seq = math.max(seq or 0, x, y)
  if y > x then return b, FILE2, a, FILE end
  return a, FILE, b, FILE2
end
-- the last sign of the life in a whole file, or nothing
local function whole(s)
  local n = number(s)
  local endAt, sum = (n and s or ''):match('()\n!(%d+)\n#%d+$')
  if endAt and checksum(s, n, 3, endAt - 1) == tonumber(sum) then return endAt - 1 end
end
local NEWER = 'a save of a newer version'
local function decode(s)
  local last = whole(s)
  if not last then return end
  local st = S.parse(s, 3, last)
  if type(st) ~= 'table' or type(st.v) ~= 'number' then return end
  if st.v > S.FORMAT then error(NEWER, 0) end
  while st.v < S.FORMAT do S.STEPS[st.v](st); st.v = st.v + 1 end
  local h = st.hero
  if type(h) ~= 'table' or type(st.towns) ~= 'table' or not st.towns[h.town]
    or type(st.roads) ~= 'table' or type(st.day) ~= 'number' or type(st.y0) ~= 'number'
    or type(h.pp) ~= 'table' or type(h.cash) ~= 'number' or type(st.land) ~= 'string' then return end
  if not S.W.sizeOf(st.sz or 3) or type(st.seed) ~= 'number' or type(st.rng) ~= 'number'
    or type(st.min) ~= 'number' or type(st.world) ~= 'number' or type(h.did) ~= 'table'
    or type(h.age0) ~= 'number' or type(h.day0) ~= 'number'
    or type(h.health) ~= 'number' or type(h.bank) ~= 'number' then return end
  for id, t in ipairs(st.towns) do
    if t.id ~= id or type(t.cells) ~= 'table' or type(t.plots) ~= 'table' then return end
  end
  for _, road in ipairs(st.roads) do
    if not st.towns[road[1]] or not st.towns[road[2]] then return end
  end
  for _, entry in ipairs(st.diary or {}) do if type(entry) ~= 'table' then return end end
  return st, last
end
-- A save is a whole world beside the one in play. Short of memory is not the same as a broken file
-- leave: the life in play may go to make room, if the card has it as it is now
local kept
local function moment() return S.st and S.st.day * 1440 + S.st.min end
local function tryDecode(s, leave)
  local ok, st, body = pcall(decode, s)
  if not ok and S.short(st) then
    S.relief()
    ok, st, body = pcall(decode, s)
  end
  if not ok and S.short(st) and leave and S.st and not S.saveError and kept == moment() then
    S.st, S.W.own, S.W.graph, S.W.riv, S.W.nets, S.Town.cache, S.U.hits = nil, nil, nil, nil, nil, {}, {}
    S.fire('drop') -- what else holds the old world
    S.relief()
    ok, st, body = pcall(decode, s)
    if not ok then S.U.home('start') end
  end
  return ok, st, body
end
function S.saved()
  if not (ctx and ctx.storage) then return end
  if active then return read(active) end
  local a = copies()
  if number(a) then return a end
end
-- Store name indices, not two rendered translations. Never open the other language bank to save.
local function updateHead()
  local h = S.st.hero
  header = { v = S.FORMAT, name = h.name, n = h.n, s = h.s, sex = h.sex, age = S.Hero.age(), year = S.year() }
  local data = S.dump(header)
  if read(HEAD) ~= data and not S.writeFile(HEAD, data) then
    pcall(ctx.storage.remove, ctx.storage, HEAD)
    if S.Log then S.Log.err('save', 'header write failed') end
  end
end
function S.saveTitle()
  if not (ctx and ctx.storage) then return end
  if header == nil then
    local s = read(HEAD)
    local ok, h = pcall(S.parse, s or '')
    if ok and type(h) == 'table' and h.v and type(h.age) == 'number' and type(h.year) == 'number' then header = h
    else header = S.saved() and '' or false end
  end
  if not header then return end
  if type(header) == 'table' then
    local ok, name = pcall(S.Hero.name, header)
    return ok and type(name) == 'string' and name .. ', ' .. header.age .. ' · ' .. header.year or ''
  end
  return header
end
-- Verify the old slot before a new world and its serialized copy compete for space.
function S.prepareSave()
  if active or not (ctx and ctx.storage) then return end
  local a, f, b, g = copies()
  if number(a) then active = whole(a) and f or g
  elseif b then active = g end
end
-- a whole file: the life, its checksum and the number of the copy
function S.sealed(body, n) return 'S2' .. body .. '\n!' .. checksum(body, n) .. '\n#' .. n end
local function commit(body)
  S.prepareSave()
  local dest = active == FILE2 and FILE or FILE2
  local n = seq + 1
  if not S.writeFile(dest, S.sealed(body, n)) then return false end
  seq, active = n, dest
  return true
end
local function save()
  S.st.build = S.ver
  local body = S.dump(S.st)
  S.collect()
  return commit(body)
end
local function failed(err)
  S.saveError = true
  S.note(L('Не удалось сохранить игру. Проверьте свободное место и повторите.', 'Save failed. Check free space and try again.'))
  if S.Log then S.Log.err('save', err or 'write failed') end
  return false
end
function S.save()
  if not (S.st and S.st.hero) or S.st.hero.dead or not (ctx and ctx.storage) then return false end
  local t0 = S.Log and S.Log.clock()
  local ok, result = pcall(S.fire, 'beforeSave')
  if ok then ok, result = pcall(save) end
  -- the text of a long life is put together, written and read back: that takes room
  if not ok and S.short(result) or ok and not result and S.POOL < 2500 then S.relief(); ok, result = pcall(save) end
  if not ok or not result then return failed(result) end
  S.saveError, kept = nil, moment()
  updateHead()
  S.fire('saved')
  if S.Log then S.Log.took('save', t0); S.Log.keep() end
  return true
end
-- Hall and library also alternate. Leave the newest readable entry alone on failure.
function S.readFile(name)
  if not (ctx and ctx.storage) then return end
  local best, bn, source
  for _, f in ipairs({ name, name .. 'b' }) do
    local s = read(f)
    local endAt, k = (s and s:sub(1, 2) == 'S2' and s or ''):match('()\n#(%d+)$')
    if endAt then
      k = tonumber(k)
      local good, t = pcall(S.parse, s, 3, endAt - 1)
      if good and type(t) == 'table' and (not bn or k > bn) then best, bn, source = t, k, f end
    end
  end
  return best, bn, source
end
function S.keepFile(name, body)
  if not (ctx and ctx.storage) then return false end
  local _, n, f = S.readFile(name)
  local ok = S.writeFile(f == name .. 'b' and name or name .. 'b', 'S2' .. body .. '\n#' .. ((n or 0) + 1))
  if not ok and S.Log then S.Log.err('save', name .. ' write failed') end
  return ok
end
local function install(st)
  S.fire('load', st)
  S.W.size(st.sz)
  S.st, S.W.own, S.W.graph, S.Town.cache = st, nil, nil, {}
  S.W.riv, S.W.nets = nil, nil
  if S.Map then S.Map.forget(); S.Map.center, S.Map.sel, S.Map.trace, S.Map.pin = nil, nil, nil, nil end
  if S.TownArt then S.TownArt.forget() end
  S.W.reach(-1)
  S.saveError, S.recovered = nil, nil
  return true
end
function S.restore(s)
  if not (ctx and ctx.storage) then return false end
  local ok, st, last = tryDecode(s, true)
  if not ok or not st then return false end
  if not commit(s:sub(3, last)) then return failed() end
  install(st)
  updateHead()
  return true
end
function S.load()
  if not (ctx and ctx.storage) then return false end
  local t0 = S.Log and S.Log.clock()
  local a, f, b, g = copies()
  b = b and true -- read again if it is needed: two texts and a world are too much at once
  for i = 1, 2 do
    if a == true then a = read(f) end
    if a then
      local ok, st = tryDecode(a, true)
      if not ok and S.short(st) then -- the older copy would not fit either, and it is not the one to go back to
        -- written here and not in the bank: there may be no room to read it
        S.noRoom = S.zh and '内存不足，打不开存档。请退出游戏，再重新打开。' or S.L('Не хватило памяти, чтобы открыть сохранение. Закройте игру и откройте снова.', 'Not enough memory to open the save. Close the game and open it again.')
        if S.Log then S.Log.err('load', st) end
        return false
      end
      if not ok and st == NEWER then
        S.noRoom = L('Эту жизнь сохранила более новая версия игры. Обновите игру, чтобы открыть её.', 'This life was saved by a newer version of the game. Update the game to open it.')
        if S.Log then S.Log.err('load', st) end
        return false
      end
      if ok and st then
        active = f
        install(st)
        updateHead()
        if S.Log then S.Log.took('load', t0) end
        if i == 2 then
          S.recovered = L('Загружена резервная копия.', 'Loaded the backup save.')
          S.note(S.recovered)
        end
        return true
      end
      if S.Log then S.Log.err('load', 'invalid ' .. f) end
    end
    a, f = b, g
  end
  return false
end
function S.forget()
  if ctx and ctx.storage then
    for _, name in ipairs({ FILE, FILE2, HEAD }) do pcall(ctx.storage.remove, ctx.storage, name) end
  end
  seq, active, header = nil, nil, false
  S.fire('forgot')
end
