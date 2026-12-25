-- The developer's log (61_log): an error reaches simlog.txt with its place in the code, the trail of screens is
-- there, a session that ended without leaving is told in the next one, and the menu shows it all.
--   SIM_PKG=sim/pkg lua5.4 sim/tests/log.lua
local files = {}
local fails = 0
local function check(ok, text) if not ok then fails = fails + 1; print('FAIL ' .. text) end end
dofile('sim/tests/strict.lua')
local function boot()
  local fake, canvas = dofile('sim/tests/fake.lua')({ timers = true, files = files, seed = 9 })
  files['simlang.txt'] = 'ru'
  _G.ctx = nil
  dofile(os.getenv('SIM_PKG') .. '/index.lua'); on_load(fake)
  for _ = 1, 200 do if fake.turn() <= 0 then break end end
  return Sim, fake, canvas
end

-- the first session: a life, a few screens, a screen that fails
local S, fake, canvas = boot()
S.st = nil; S.Create.reroll(); S.Create.p.age = 17
S.begin(1905, 2, S.Create.p, nil, '31', 1)
for _ = 1, 200 do if fake.turn() <= 0 then break end end
for _, nm in ipairs({ 'hero', 'map', 'menu' }) do S.U.go(nm); on_draw(fake, canvas)
  for _ = 1, 400 do if fake.turn() <= 0 then break end on_draw(fake, canvas) end -- the map is made by timers
end
S.U.screens.broken = function() local t = nil; return t.field end
S.U.go('broken')
for _ = 1, 5 do on_draw(fake, canvas) end
local f = files['simlog.txt'] or ''
check(f:find('ERROR draw', 1, true), 'the error of drawing is in the file at once')
check(f:find('%.lua:%d+'), 'the error has its place in the code')
check(select(2, f:gsub('ERROR draw', '')) == 1, 'the same error at every frame is written once')
check(f:find('> map', 1, true) and f:find('> menu', 1, true), 'the trail of screens is in the file')
check(f:find('NEW LIFE year 1905', 1, true), 'a new life is told')
check(f:find('peak %d+KB'), 'the peak of memory is in the head')
check(f:find('api 2.42 code reads %d+'), 'the host and the reads of code are in the head')
check(f:find('\nopen: x1 avg %d+ max %d+ms %d+KB'), 'the opening is timed')
S.save() -- writes the log
f = files['simlog.txt']
local cmds = tonumber(f:match('\ndraw hero: x%d+ avg %d+ max %d+ms (%d+)cmd'))
check(cmds and cmds > 50 and cmds <= 1024, 'a screen has its time and its commands: ' .. tostring(cmds))
check(f:find('\nsave: x'), 'saving is timed')
S.U.home('log')
local shown, timed = nil, nil
for page = 1, 12 do -- the page is long: every sheet of it is looked at
  S.U.page = page; canvas:clear(); on_draw(fake, canvas)
  for _, op in ipairs(canvas:ops()) do for _, v in ipairs(op) do if type(v) == 'string' then
    if v:find('ERROR', 1, true) then shown = shown or page end
    if v:find('draw hero: x', 1, true) then timed = timed or page end
  end end end
end
print('in the menu: the error on sheet ' .. tostring(shown) .. ', the times on sheet ' .. tostring(timed))
check(timed, 'the menu page shows the times')
check(shown, 'the menu page shows the error')

-- the reader closes the game without on_leave: the next session tells it
S, fake, canvas = boot()
f = files['simlog.txt'] or ''
check(f:find('== the session before', 1, true), 'the session before is kept')
check((f:match('== slowest before\n(.*)') or ''):find('draw hero: x', 1, true), 'the times of the session before are kept')
check(f:find('ENDED WITHOUT LEAVE', 1, true), 'a session that ended without leaving is told')
check(f:find('ERROR draw', 1, true), 'the error of the session before is still there')
-- this one leaves as it should: the one after it says nothing of a crash
on_leave()
S, fake, canvas = boot()
f = files['simlog.txt'] or ''
check(not f:find('ENDED WITHOUT LEAVE', 1, true), 'a session that left is not told as a crash')
check(select(2, f:gsub('\n== slowest', '')) == 2, 'the times do not pile up from session to session')
check(#f < 12000, 'the file stays small: ' .. #f .. ' bytes')
-- Preparation and world generation also run outside on_input.
S.U.heavy.start = function() error('test prepare') end
on_draw(fake, canvas)
S.U.heavy.start = nil
check(files['simlog.txt']:find('ERROR prepare', 1, true), 'screen preparation error is visible')
local a, b = files['sim.txt'], files['simb.txt']
check(a or b, 'previous life is saved')
S.W.make = function()
  S.st = {day = 0}
  return function() error('test generation') end
end
S.begin(1900, 2, nil, nil, '9', 1)
fake.turn()
check(files['simlog.txt']:find('ERROR generation', 1, true), 'timer error reaches the log')
check(not S.genTap and not S.st and S.U.stack[1][1] == 'start', 'failed generation returns to start')
on_leave()
check(a == files['sim.txt'] and b == files['simb.txt'] and S.load(), 'failed generation preserves the old save')
print(fails == 0 and 'log OK' or ('log: ' .. fails .. ' failures'))
if fails > 0 then print(f) os.exit(1) end
