-- Runs probe/index.lua against a small fake host: every page is drawn, every button is pressed,
-- the app is "killed" in the middle of a test and reopened. Run: lua5.4 tests/probe_host.lua
package.path = './probe/?.lua;' .. package.path
local files, drawn, clock = {}, 0, 0
local function count() drawn = drawn + 1 end
local g = {
  clear = function() drawn = 0 end, rect = count, line = count, polyline = count,
  -- the probe prints its own failure at y 700
  text = function(_, x, y, s) count(); if y == 700 and tostring(s):find('^ERR ') then error(s, 0) end; assert(not tostring(s):find('^probe/index'), s) end,
  circle = count, polygon = count, image = count,
  -- round_rect, arc, pattern_rect, fill_pattern, text_box, layer, measure_text, size are left out on
  -- purpose: the probe must show an error for a call the host does not have, not fall over
}
local function host()
  return {
    api = { major = 2, minor = 9 },
    fonts = { small = { measure = function() return 50 end }, medium = { measure = function() return 60 end }, large = { measure = function() return 70 end },
              size = function() return { measure = function() return 40 end } end },
    after = function(_, ms, fn) fn() end,
    package = { exists = function() return true end, size = function() return 100 end, open_text = function() return {} end,
                read = function(_, n) local f = io.open('probe/data/' .. n, 'rb'); if not f then return nil end; local d = f:read('a'); f:close(); return d end },
    json = { decode = function() return { 1, 2, b = 'x' } end },
    gc = { count = function() return collectgarbage('count') * 1024 end, collect = function() collectgarbage() end },
    clock = { millis = function() clock = clock + 7; return clock end },
    storage = {
      read = function(_, n) return files[n] end,
      write = function(_, n, s) files[n] = s; return true end, remove = function(_, n) files[n] = nil; return true end,
      list = function() local t = {}; for k in pairs(files) do t[#t + 1] = k end; return t end,
      usage = function() return { max_bytes = 134217728, max_files = 512 } end,
    },
    layers = { create = function() return { draw = function(_, fn) fn(g) end } end },
    budget = { extend = function() return true end },
    invalidate = function() end,
  }
end

local function start()
  on_load, on_draw, on_input, on_leave = nil, nil, nil, nil
  dofile('probe/index.lua')
  local c = host()
  on_load(c)
  return c
end
local function tap(c, x, y) assert(on_input(c, { type = 'pointer', phase = 'up', x = x, y = y }) == true) end
local function screen(c) on_draw(c, g); assert(drawn < 1024, 'too many draw commands: ' .. drawn) end

local c = start()
screen(c)
local pages = 0
-- every page, every button on it
repeat
  pages = pages + 1
  for _, p in ipairs({ { 100, 490 }, { 350, 490 }, { 100, 560 }, { 350, 560 }, { 100, 640 } }) do tap(c, p[1], p[2]); screen(c) end
  tap(c, 350, 760); screen(c)
until pages == 12
assert(files['probe.txt'] and files['probe.txt']:find('gc:count'), 'no report written')
assert(files['probe.txt']:find('draw_08_polygon fill color0 = ok'), 'drawing results missing')
assert(files['probe.txt']:find('draw_01_pattern%(%) = ERR'), 'a missing call must be reported as an error')
assert(files['probe.txt']:find('file ran 1 times'), 'require test missing')
assert(files['probe.txt']:find('chain_4x500k = %d+ ms, steps left 0'), 'timer chain missing')
assert(files['probe.txt']:find('mem_top = %d+'), 'memory result missing')
assert(files['probe.txt']:find('tab_top = %d+'), 'table result missing')
assert(files['probe.txt']:find('loop_1000000 = %d+ ms'), 'loop result missing')
assert(on_input(c, { type = 'key', key = 'back' }) == false, 'Back must go to the firmware')
assert(on_input(c, { type = 'key', key = 'down', phase = 'down', time_ms = 10 }) == true)

-- the firmware closes the app in the middle of a memory test, a loop and a drawing call
files['state.txt'] = files['state.txt'] .. '\nmemlive=1\nmem=2750\ntablive=1\ntab=15000\nlooplive=loop_8000000\ndrawlive=13'
c = start()
screen(c)
assert(files['state.txt']:find('mem_killed=2750'), 'memory kill not remembered')
assert(files['state.txt']:find('tab_killed=15000'), 'table kill not remembered')
assert(files['state.txt']:find('loop_killed=loop_8000000'), 'loop kill not remembered')
assert(files['state.txt']:find('kill_13=1'), 'drawing kill not remembered')
assert(not files['state.txt']:find('memlive'), 'stale marker left')
assert(files['probe.txt']:find('draw_31_req returns nil x2 = ok: true, true, runs 1'), 'require test missing')
assert(files['probe.txt']:find('draw_35_bytecode file = ok: true, bytecode works 42'), 'bytecode test missing')
assert(files['probe.txt']:find('draw_38_data read memory = ok: len 4'), 'data test missing')
assert(not files['probe.txt']:find('draw_[34]%d_[^\n]*index.lua[^\n]*attempt'), 'a code test is broken: ' .. (files['probe.txt']:match('draw_[34]%d_[^\n]*index.lua[^\n]*attempt[^\n]*') or ''))
print('probe ok: ' .. pages .. ' page turns, report ' .. #files['probe.txt'] .. ' bytes')
