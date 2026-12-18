-- tests/device.lua: the package as the reader runs it. No test mode, timers, no io/os/print, parts through require().
-- LANG17=ru|en, SEED, TAPS, NOPACKAGE=1 (require() remembers files for good), NOTIMER=1 (only taps move things on)
-- READER=1: as measured on the reader in December 2026, no `load` and no `package` (the same as NOPACKAGE=1 NOLOAD=1)
local io, os, print, collectgarbage, open = io, os, print, collectgarbage, io.open
local want, seed, taps = os.getenv('LANG17') or 'ru', tonumber(os.getenv('SEED') or 1), tonumber(os.getenv('TAPS') or 2500)
local DIR = os.getenv('APPDIR') or 'Life17'
local load, package0 = load, package
local timers, clock, disk, texts, cmds, peak, dirty = {}, 0, {}, {}, 0, 0, false
disk['lang.txt'] = want
local function mem() local m = collectgarbage('count'); if m > peak then peak = m end; return m end
local cached = {}
local function readPart(n)
  if cached[n] ~= nil then return cached[n] end
  local f = assert(open(DIR .. '/' .. n:gsub('%.', '/') .. '.lua', 'rb'), 'module not found: ' .. n)
  local src = f:read('a'); f:close()
  local fn = assert(load(src, '=' .. n, 't')); mem()
  local r = fn(n); if r == nil then r = true end
  cached[n] = r; return r
end
local os_getenv = os.getenv
-- the data section of the package, as ctx.package gives it on the reader (measured in December 2026)
local function dataFile(n) local f = open(DIR .. '/data/' .. n, 'rb'); if not f then return nil end; local d = f:read('a'); f:close(); return d end
local package17 = { read = function(_, n) return dataFile(n) end, exists = function(_, n) return dataFile(n) ~= nil end,
  open_text = function(_, n)
    local d, at = dataFile(n), 0
    if not d or os_getenv('BANK') == 'whole' then return nil end
    return { seek = function(_, o) at = o end, close = function() end, tell = function() return at end,
      read_line = function() local e = d:find('\n', at + 1, true); if not e then return nil end; local s = d:sub(at + 1, os_getenv('BANK') == 'cut' and math.min(e, at + 60) or e); at = e; return s end }
  end }
for _, n in ipairs { 'io', 'os', 'print', 'collectgarbage', 'debug', 'dofile', 'loadfile', 'arg' } do _G[n] = nil end
require = readPart
local asReader = os.getenv('READER')
package = not (os.getenv('NOPACKAGE') or asReader) and { loaded = cached } or nil
if os.getenv('NOLOAD') or asReader then _G.load = nil end
local function font(sz) return { measure = function(_, s) return math.ceil(#tostring(s):gsub('[\128-\191]', '') * sz * 0.5) end } end
local g = setmetatable({}, { __index = function(_, k)
  return function(_, a, b, s)
    cmds = cmds + 1
    if k == 'clear' then cmds = 0; texts = {} end
    if k == 'text' then assert(type(s) == 'string' or type(s) == 'number', 'text is ' .. type(s)); texts[#texts + 1] = tostring(s) end
    if k == 'polyline' then assert(#a <= 122 and #a % 2 == 0, 'polyline ' .. #a) end
  end end })
ctx = {
  storage = { read = function(_, k) return disk[k] end, write = function(_, k, v) disk[k] = v; return true end, remove = function(_, k) disk[k] = nil; return true end, exists = function(_, k) return disk[k] ~= nil end },
  clock = { millis = function() clock = clock + 1; return clock end },
  fonts = { size = function(_, n) return font(n) end, bold = function(_, n) return font(n) end, small = font(20) },
  layers = { create = function() return { draw = function(_, fn) fn(g) end } end },
  device = { battery = function() return { percent = 80 } end },
  gc = { count = function() return mem() end, collect = function() collectgarbage() end },
  invalidate = function() dirty = true end,
  package = package17,
}
if not os.getenv('NOTIMER') then ctx.after = function(_, ms, fn) timers[#timers + 1] = fn; return true end end
-- a name nobody defined is an error here, as a call of it would be on the reader
local game -- the App table: the loader shows it as L17 while the parts run
setmetatable(_G, { __newindex = function(t, k, v) if k == 'L17' and v then game = v end; rawset(t, k, v) end, __index = function(_, k) if k == '__TEST' or k == 'L17' or k == 'package' or k == 'load' or k == 'App' or tostring(k):match('^on_') then return nil end; error('unknown global ' .. tostring(k), 2) end })
readPart('index'); cached.index = nil
local App = setmetatable({}, { __index = function(_, k) return game[k] end })
local C = ctx
local function draw() dirty = false; on_draw(C, g); return table.concat(texts, ' ') end
local function tap(x, y) on_input(C, { type = 'pointer', phase = 'down', x = x, y = y }); on_input(C, { type = 'pointer', phase = 'up', x = x, y = y, down_x = x, down_y = y }) end
local function settle()
  draw()
  for n = 1, 4000 do
    if #timers > 0 then table.remove(timers, 1)()
    elseif not ctx.after and (texts[2] or ''):find('%.%.%.') and not (texts[2] or ''):find('%d') then tap(5, 5)
    else break end
    if dirty then draw() end
  end
  return draw()
end
on_load(C); draw()
local s = settle()
App.V.setRu(want == 'ru'); s = settle()
assert(not s:find('Could not') and not s:find('Не удалось'), s)
assert(s:find(want == 'en' and 'New life' or 'Новая жизнь'), 'no start screen: ' .. s)
collectgarbage(); collectgarbage()
local idle, loadPeak = collectgarbage('count'), peak
math.randomseed(seed)
local bad = { 'Ошибка экрана', 'Ошибка выполнения', 'Screen error', 'Runtime error', 'attempt to', 'nil value' }
local foreign, last, live = {}, {}, 0
for n = 1, taps do
  local x, y = math.random(5, 475), math.random(n % 3 == 0 and 560 or 45, 795)
  last[#last + 1] = x .. ',' .. y; if #last > 8 then table.remove(last, 1) end
  if n % 23 == 0 then on_input(C, { type = 'key', key = ({ 'up', 'down', 'back' })[math.random(3)], phase = 'down' }) else tap(x, y) end
  s = settle()
  if (App.V.ru and 'ru' or 'en') ~= want then App.V.setRu(want == 'ru'); s = settle() end -- the player found the language button
  for _, t in ipairs(texts) do if t:find('\11', 1, true) then error('a mark of a text on the screen, tap ' .. n .. ': ' .. t, 0) end end
  for _, w in ipairs(bad) do if s:find(w, 1, true) then error('tap ' .. n .. ' (' .. table.concat(last, ' ') .. '): ' .. s:sub(1, 600), 0) end end
  if s:find('%f[%w]nil%f[%W]') or s:find('%f[%w]false%f[%W]') then error('raw value, tap ' .. n .. ': ' .. s:sub(1, 900), 0) end
  if cmds >= 1024 then error(cmds .. ' commands: ' .. s:sub(1, 200), 0) end
  if want == 'en' then for _, t in ipairs(texts) do if t:find('[\208\209]') then foreign[t] = true end end end
  if n % 500 == 0 then local b = collectgarbage('count'); collectgarbage(); collectgarbage(); local v = collectgarbage('count'); live = math.max(live, v); if os.getenv('TRACE') then print(n, 'held ' .. b // 1, 'live ' .. v // 1) end end
end
on_leave()
collectgarbage(); collectgarbage(); local both = collectgarbage('count')
local list = {}; for t in pairs(foreign) do list[#list + 1] = t end; table.sort(list)
print(string.format('device %s seed %d OK: load peak %.0f KB, at rest %.0f KB, play peak %.0f KB, live %.0f KB, both languages %.0f KB, %s%s', want, seed, loadPeak, idle, peak, live, both, _VERSION, #list > 0 and ('; Russian: ' .. #list) or ''))
for k = 1, math.min(#list, tonumber(os.getenv('SHOW') or 0)) do print('  ' .. list[k]) end
