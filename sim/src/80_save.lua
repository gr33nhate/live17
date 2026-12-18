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

local FILE = 'sim.txt'
function S.save()
  if not (S.st and S.st.hero) or not (ctx and ctx.storage) then return end
  S.st.build = S.ver
  local ok = pcall(function() ctx.storage:write(FILE, 'S1' .. S.dump(S.st)) end)
  return ok
end
function S.saved()
  if not (ctx and ctx.storage) then return end
  local ok, s = pcall(function() return ctx.storage:read(FILE) end)
  return ok and type(s) == 'string' and s:sub(1, 3) == 'S1{' and s or nil
end
function S.load()
  local s = S.saved()
  if not s then return false end
  local ok, st = pcall(S.parse, s:sub(3))
  if not ok or type(st) ~= 'table' or not st.towns or not st.hero or st.v ~= 3 then return false end
  if st.build ~= S.ver then st.news = {} end -- the texts of the news are numbered anew in every build
  S.W.size(st.sz)
  S.st, S.W.own, S.W.graph, S.Town.cache = st, nil, nil, {}
  S.W.riv, S.W.nets = nil, nil
  if S.Map then S.Map.forget(); S.Map.center, S.Map.sel, S.Map.trace, S.Map.pin = nil, nil, nil, nil end
  if S.TownArt then S.TownArt.forget() end
  S.W.reach(-1)
  return true
end
function S.forget() if ctx and ctx.storage then pcall(function() ctx.storage:remove(FILE) end) end end
