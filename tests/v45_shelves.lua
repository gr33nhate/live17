-- The build for the reader: pages of the story lie on shelves. Every page has to open from there and be the same
-- page as in the full bundle, and the game at rest has to stay within its memory.
-- Run: lua5.4 tests/v45_shelves.lua   (after build.py)
local MAX_REST, n = 4850, 0 -- KB on a 64-bit computer; the reader ran out of memory at about 5300
local function boot(path, lang)
  for k in pairs(package.loaded) do if k:match('^[cp]%d+$') then package.loaded[k] = nil end end
  App, L17, on_load = nil, nil, nil
  local timers, disk = {}, { ['lang.txt'] = lang }
  ctx = { storage = { read = function(_, k) return disk[k] end, write = function(_, k, v) disk[k] = v; return true end, remove = function(_, k) disk[k] = nil; return true end },
    fonts = setmetatable({}, { __index = function() return { draw = function() end, measure = function(_, s) return #tostring(s) * 8 end } end }),
    gc = { count = function() return collectgarbage('count') end, collect = function() collectgarbage() end },
    device = { battery = function() return { percent = 90 } end }, clock = { millis = function() return os.clock() * 1000 // 1 end },
    invalidate = function() end, package = dofile('tests/pkg.lua')('Life17'), after = function(_, _, fn) timers[#timers + 1] = fn; return true end }
  _G.__TEST = true
  assert(loadfile(path))(); on_load(ctx)
  while timers[1] do table.remove(timers, 1)() end
  assert(App and App.V, 'the game did not start')
  App.V.setRu(lang == 'ru')
  return App.V
end
package.path = './Life17/?.lua;' .. package.path
-- the shape of a page: texts and the plain numbers, functions by their place only
local function shape(V, v, deep)
  if type(v) == 'table' then
    if deep > 8 then return '..' end
    local a = {}
    -- a pair of texts in the bundle is one text in the package
    if v[1] == false and type(v[2]) == 'string' then return v[2] end -- the English build has no Russian text
    if type(v[1]) == 'string' and (v[2] == nil or type(v[2]) == 'string') and #v <= 2 then local extra = false; for k in pairs(v) do if type(k) ~= 'number' then extra = true end end; if not extra then return V.L(v[1], v[2]) end end -- in the package it is a mark of a line in the data section
    for k, x in pairs(v) do a[#a + 1] = tostring(k) .. '=' .. shape(V, x, deep + 1) end
    table.sort(a); return '{' .. table.concat(a, ',') .. '}'
  end
  if type(v) == 'string' then return V.L(v) end
  return type(v) == 'function' and 'fn' or tostring(v)
end
local FLAGS = { 'must', 'jail', 'quiet', 'group', 'big', 'year', 'cold', 'hot', 'when', 'thing' }
local function flags(d) local o = {}; for _, f in ipairs(FLAGS) do if d[f] then o[#o + 1] = f .. (d[f] == true and '' or d[f]) end end; return table.concat(o, ' ') end
for _, lang in ipairs({ 'ru', 'en' }) do
  local full, keys = {}, nil
  local V = boot('build/index-full.lua', lang)
  keys = V.Scene.names()
  for _, k in ipairs(keys) do full[k] = shape(V, V.Scene.defs[k], 0) end
  V = boot('Life17/index.lua', lang)
  local mine = V.Scene.names()
  assert(#mine == #keys, lang .. ': pages in the bundle ' .. #keys .. ', in the package ' .. #mine)
  collectgarbage(); collectgarbage()
  local rest = collectgarbage('count') // 1
  local bad = {}
  for _, k in ipairs(keys) do
    local d = V.Scene.defs[k]
    n = n + 1
    if not d then bad[#bad + 1] = k .. ': ' .. tostring(V.lost)
    elseif flags(V.Scene.mark(k)) ~= flags(d) then bad[#bad + 1] = k .. ': marks ' .. flags(V.Scene.mark(k)) .. ', the page has ' .. flags(d)
    elseif shape(V, d, 0) ~= full[k] then bad[#bad + 1] = k .. ': another page' end
  end
  assert(#bad == 0, lang .. ': ' .. #bad .. ' pages are wrong: ' .. table.concat(bad, '; '):sub(1, 900))
  assert(V.Scene.defs.no_such_page == nil)
  assert(rest < MAX_REST, lang .. ': at rest the game takes ' .. rest .. ' KB')
  print(lang, #keys .. ' pages', 'at rest ' .. rest .. ' KB')
end
print('v45 OK ' .. n)
