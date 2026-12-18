-- The life is kept as one text: tables, numbers, strings and yes/no, nothing else. The reader has no load(),
-- so the text is read back by hand.
local S = Sim
local function put(v, out)
  local tv = type(v)
  if tv == 'number' then out[#out + 1] = string.format('%d', v)
  elseif tv == 'boolean' then out[#out + 1] = v and 'T' or 'F'
  elseif tv == 'string' then out[#out + 1] = '"' .. v:gsub('[\\"\n]', { ['\\'] = '\\\\', ['"'] = '\\"', ['\n'] = '\\n' }) .. '"'
  elseif tv == 'table' then
    out[#out + 1] = '{'
    local n = 0
    while v[n + 1] ~= nil do n = n + 1 end
    for i = 1, n do put(v[i], out); out[#out + 1] = ',' end
    local keys = {}
    for k in pairs(v) do if not (math.type(k) == 'integer' and k >= 1 and k <= n) then keys[#keys + 1] = k end end
    table.sort(keys, function(a, b) return tostring(a) < tostring(b) end)
    for _, k in ipairs(keys) do
      out[#out + 1] = type(k) == 'number' and '[' .. k .. ']=' or k .. '='
      put(v[k], out); out[#out + 1] = ','
    end
    out[#out + 1] = '}'
  else error('cannot be saved: ' .. tv) end
end
function S.dump(v) local out = {}; put(v, out); return table.concat(out) end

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
        key = tonumber(s:sub(i + 1, j - 1)); i = j + 2
      else
        local a, b = s:find('^[%a_][%w_]*=', i)
        if a then key = s:sub(a, b - 1); i = b + 1 end
      end
      local v
      v, i = get(s, i)
      if key then t[key] = v else n = n + 1; t[n] = v end
      i = i + 1 -- the comma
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
    return math.tointeger(tonumber(s:sub(a, b))), b + 1
  end
end
function S.parse(s) return (get(s, 1)) end

-- Two files, written in turn: if the reader dies while one is being written (no memory, no power), the other one
-- is the life of a moment before. Each ends with its number: a file cut short has no end and is not read.
local FILE, FILE2 = 'sim.txt', 'simb.txt'
local seq
local function check(s)
  if type(s) ~= 'string' or s:sub(1, 3) ~= 'S1{' then return end
  local n = s:match('\n#(%d+)$')
  if n then return math.tointeger(tonumber(n)) end
  return s:sub(-1) == '}' and 0 or nil   -- a save of the older builds, without its number
end
local function readOne(name)
  local ok, s = pcall(function() return ctx.storage:read(name) end)
  if ok and check(s) then return s, check(s) end
end
-- the newer of the two whole files
function S.saved()
  if not (ctx and ctx.storage) then return end
  local a, na = readOne(FILE)
  local b, nb = readOne(FILE2)
  if b and (not a or nb > na) then a, na = b, nb end
  if a then seq = math.max(seq or 0, na) end
  return a
end
function S.save()
  if not (S.st and S.st.hero) or not (ctx and ctx.storage) then return end
  S.st.build = S.ver
  if not seq then S.saved(); seq = seq or 0 end
  local body = S.dump(S.st)
  S.collect()
  local n = seq + 1
  local ok = pcall(function() assert(ctx.storage:write(n % 2 == 1 and FILE2 or FILE, 'S1' .. body .. '\n#' .. n) ~= false) end)
  if ok then seq = n end
  -- who lives in the save, for the start screen: a short line, so that the whole life is not read for a name
  local h = S.st.hero
  -- in both languages, a line each: names are spelt by the language of the screen
  pcall(function()
    local ru, out = S.ru, {}
    for k, v in ipairs({ true, false }) do S.ru = v; out[k] = S.Hero.name(h) .. ', ' .. S.Hero.age() .. ' · ' .. S.year() end
    S.ru = ru
    ctx.storage:write('simhead.txt', table.concat(out, '\n'))
  end)
  if S.Log then S.Log.keep() end
  return ok
end
-- Any other file kept outside a life (the hall, the shelf): the same two files in turn, the newer whole one is read.
-- name 'simhall.txt' is kept as 'simhall.txt' and 'simhall.txtb'; a file of the older builds is read as it is
function S.keepFile(name, body)
  if not (ctx and ctx.storage) then return false end
  local n = 0
  for _, f in ipairs({ name, name .. 'b' }) do
    local ok, s = pcall(function() return ctx.storage:read(f) end)
    local k = ok and type(s) == 'string' and tonumber(s:match('\n#(%d+)$'))
    if k and k > n then n = k end
  end
  n = n + 1
  return pcall(function() assert(ctx.storage:write(n % 2 == 1 and name .. 'b' or name, body .. '\n#' .. n) ~= false) end)
end
function S.readFile(name)
  if not (ctx and ctx.storage) then return end
  local best, bn
  for _, f in ipairs({ name, name .. 'b' }) do
    local ok, s = pcall(function() return ctx.storage:read(f) end)
    if ok and type(s) == 'string' then
      local k = tonumber(s:match('\n#(%d+)$'))
      local body = k and s:gsub('\n#%d+$', '') or s
      local good, t = pcall(S.parse, body)
      if good and type(t) == 'table' and (not bn or (k or 0) > bn) then best, bn = t, k or 0 end
    end
  end
  return best
end
-- a copy from a slot becomes the life in play: it is written as the newest
function S.restore(s)
  if not (ctx and ctx.storage) or not check(s) then return false end
  local body = s:gsub('\n#%d+$', '')
  seq = (seq or 0) + 2
  local ok = pcall(function() assert(ctx.storage:write(seq % 2 == 1 and FILE2 or FILE, body .. '\n#' .. seq) ~= false) end)
  return ok and S.load()
end
function S.load()
  local s = S.saved()
  if not s then return false end
  local ok, st = pcall(S.parse, (s:sub(3):gsub('\n#%d+$', '')))
  if not ok or type(st) ~= 'table' or not st.towns or not st.hero or st.v ~= 3 then return false end
  S.fire('load', st)   -- before the news go: a module may still need them
  if st.build ~= S.ver then st.news = {} end -- the texts of the news are numbered anew in every build
  S.W.size(st.sz)
  S.st, S.W.own, S.W.graph, S.Town.cache = st, nil, nil, {}
  S.W.riv, S.W.nets = nil, nil
  if S.Map then S.Map.forget(); S.Map.center, S.Map.sel, S.Map.trace, S.Map.pin = nil, nil, nil, nil end
  if S.TownArt then S.TownArt.forget() end
  S.W.reach(-1)
  return true
end
function S.forget()
  if ctx and ctx.storage then pcall(function() ctx.storage:remove(FILE) end); pcall(function() ctx.storage:remove(FILE2) end) end
  seq = nil
end
