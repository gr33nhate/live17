-- What the player goes to next is made ready while the page is read (0.40.0): behind the menu the fonts and the code
-- the last session began with, behind the hero's page the map and the district; so the way to them is one frame.
-- Every piece is short, for a tap waits for it, and a reader with little memory does none of it.
--   SIM_PKG=sim/pkg lua5.4 sim/tests/ahead.lua
local pkg = (os.getenv('SIM_PKG') or 'sim/pkg') .. '/index.lua'
dofile('sim/tests/strict.lua')
local files = {}
local work, make = 0, coroutine.create
local function count() work = work + 100 end
coroutine.create = function(f) local co = make(f); debug.sethook(co, count, '', 100); return co end
local function steps(fn, ...)
  work = 0; debug.sethook(count, '', 100)
  local r = table.pack(xpcall(fn, debug.traceback, ...)); debug.sethook(); assert(r[1], r[2])
  return work // 1000, r[2]
end
local function boot()
  local c, g = dofile('sim/tests/fake.lua')({ seed = 9, timers = true, files = files })
  _G.ctx = nil; dofile(pkg); on_load(c)
  local most = 0
  local function rest()
    most = 0
    for n = 1, 120 do
      local w, left = steps(c.turn)
      if left == 0 then return n - 1, most end
      most = math.max(most, w)
    end
    error('the quiet work never ends')
  end
  return Sim, c, g, rest
end
local S, c, g, rest = boot()
S.Create.reroll(); S.Create.size = 3; S.begin(1928, 2, S.Create.p, nil, '23', 3)
for _ = 1, 400 do if c.turn() == 0 then break end end
S.U.home('hero'); on_draw(c, g); rest(); S.U.home('map'); S.U.prepare(); on_draw(c, g); on_leave()

S, c, g, rest = boot()
local function open(name) return (steps(function() S.U.home(name); S.U.prepare(); on_draw(c, g) end)) end
on_draw(c, g)
assert(#S.Log.ahead > 4, 'the files of the last session are not known')
local reads = S.coldReads
local n = rest()
assert(n > 4 and S.coldReads > reads + 4, 'nothing is read behind the menu')
reads = S.coldReads
S.load(); S.U.home('hero'); on_draw(c, g)
local late = S.coldReads - reads
local pieces, longest = rest()
local painted = c.painted
local map = open('map'); assert(c.painted == painted and not S.U.busy, 'the map was not ready')
rest()
local place = open('place'); assert(c.painted == painted and not S.U.busy, 'the district was not ready')
assert(not S.err, S.err)
print(('ahead: %d files behind the menu, %d after it; %d pieces behind the hero, the longest %dk; the map %dk, the district %dk'):format(#S.Log.ahead == 0 and reads or 0, late, pieces, longest, map, place))
assert(late <= 4 and longest <= 600 and map <= 150 and place <= 150, 'too much work in one call')
-- the way into the map before all of it is ready, and out of it again
c.turn(); S.Map.redo(); S.U.home('hero'); on_draw(c, g); c.turn(); c.turn(); open('map'); assert(not S.U.busy and not S.err, S.err); open('hero'); c.turn(); open('place'); assert(not S.U.busy and not S.err, S.err); rest()

-- another version, or little memory: nothing ahead
files['simlog.txt'] = files['simlog.txt']:gsub('LifeSim %S+', 'LifeSim 0.1.0')
S, c, g, rest = boot(); assert(#S.Log.ahead == 0, 'numbers of another build are used')
S.pool(2048); S.load(); S.U.home('hero'); on_draw(c, g); assert(rest() == 0 and (c.painted or 0) == 0, 'work ahead with little memory')
print('ahead OK')
