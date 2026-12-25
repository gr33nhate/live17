-- The life is kept as one text: tables, numbers, strings and yes/no, nothing else. The reader has no load(),
-- so the text is read back by hand.
local S = Sim
local escape = { ['\\'] = '\\\\', ['"'] = '\\"', ['\n'] = '\\n' }
local function keyOrder(a,b) return tostring(a) < tostring(b) end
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
    out[#out + 1] = '{'
    local n = 0
    while v[n + 1] ~= nil do n = n + 1 end
    for i = 1, n do put(v[i], out, chunks); out[#out + 1] = ',' end
    local keys
    for k in pairs(v) do if not (math.type(k) == 'integer' and k >= 1 and k <= n) then keys = keys or {}; keys[#keys + 1] = k end end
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
        elseif c == 'e' and s:sub(i, i + 4) == 'ec_-=' then
          key, i = 'ec_-', i + 5 -- legacy invention placeholder removed by 95_echo on load
        end
      end
      local v
      v, i = get(s, i)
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
  local ok, result, err = pcall(ctx.storage.write, ctx.storage, name, data)
  -- Some hosts return nothing on success. In every case check what actually got stored.
  return ok and result ~= false and not (result == nil and err) and read(name) == data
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
  if type(s) ~= 'string' or s:sub(1, 3) ~= 'S1{' then return end
  if s:sub(-1) == '}' then return 0 end -- before alternating saves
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
local function decode(s)
  local n = number(s)
  if not n then return end
  local endAt, sum = s:match('()\n!(%d+)\n#%d+$')
  local last = (endAt or s:find('\n#%d+$') or #s + 1) - 1
  if sum and checksum(s, n, 3, last) ~= tonumber(sum) then return end
  local st = S.parse(s, 3, last)
  local h = type(st) == 'table' and st.hero
  if type(h) ~= 'table' or st.v ~= 3 or type(st.towns) ~= 'table' or not st.towns[h.town]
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
  S.fire('decode', st) -- migrate the candidate while it can still be rejected safely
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
  header = { name = h.name, n = h.n, s = h.s, sex = h.sex, age = S.Hero.age(), year = S.year() }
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
    if ok and type(h) == 'table' and type(h.age) == 'number' and type(h.year) == 'number' then header = h
    elseif s and s:sub(1, 1) ~= '{' then header = s
    else header = S.saved() and '' or false end
  end
  if not header then return end
  if type(header) == 'table' then
    local ok, name = pcall(S.Hero.name, header)
    return ok and type(name) == 'string' and name .. ', ' .. header.age .. ' · ' .. header.year or ''
  end
  local ru, en = header:match('^([^\n]*)\n?(.*)$')
  return not S.ru and en ~= '' and en or ru
end
-- Verify the old slot before a new world and its serialized copy compete for space.
function S.prepareSave()
  if active or not (ctx and ctx.storage) then return end
  local a, f, b, g = copies()
  if number(a) then
    b = nil
    local ok, st = tryDecode(a)
    if not ok and S.short(st) then
      -- no room for a second world: the checksum tells whether the file is whole
      local endAt, sum = a:match('()\n!(%d+)\n#%d+$')
      ok = sum and checksum(a, number(a), 3, endAt - 1) == tonumber(sum)
      if not ok then error(st, 0) end
    end
    active = ok and st and f or g
  elseif b then active = g end
end
local function commit(body)
  S.prepareSave()
  local dest = active == FILE2 and FILE or FILE2
  local n = seq + 1
  local data = 'S1' .. body .. '\n!' .. checksum(body, n) .. '\n#' .. n
  if not S.writeFile(dest, data) then return false end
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
  S.note(S.L('Не удалось сохранить игру. Проверьте свободное место и повторите.', 'Save failed. Check free space and try again.'))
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
    if s then
      local k = tonumber(s:match('\n#(%d+)$')) or 0
      local good, t = pcall(S.parse, (s:gsub('\n#%d+$', '')))
      if good and type(t) == 'table' and (not bn or k > bn) then best, bn, source = t, k, f end
    end
  end
  return best, bn, source
end
function S.keepFile(name, body)
  if not (ctx and ctx.storage) then return false end
  local _, n, f = S.readFile(name)
  local ok = S.writeFile(f == name .. 'b' and name or name .. 'b', body .. '\n#' .. ((n or 0) + 1))
  if not ok and S.Log then S.Log.err('save', name .. ' write failed') end
  return ok
end
local function install(st)
  S.fire('load', st)
  if st.build ~= S.ver then st.news = {} end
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
        S.noRoom = S.L('Не хватило памяти, чтобы открыть сохранение. Закройте игру и откройте снова.', 'Not enough memory to open the save. Close the game and open it again.')
        if S.Log then S.Log.err('load', st) end
        return false
      end
      if ok and st then
        active = f
        install(st)
        updateHead()
        if S.Log then S.Log.took('load', t0) end
        if i == 2 then
          S.recovered = S.L('Загружена резервная копия.', 'Loaded the backup save.')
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
