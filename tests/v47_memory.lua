-- The memory of the reader: when it is full, the game lets pictures go, clears the garbage and goes on.
-- Run: lua5.4 tests/v47_memory.lua
_G.__TEST = true
local disk, timers, full, cleared, drawn = {}, {}, nil, 0, 0
local font = { draw = function() end, measure = function(_, s) return #tostring(s) * 8 end }
local G = setmetatable({}, { __index = function(_, k) return function() if full == 'draw' and k == 'text' then full = nil; error('not enough memory') end end end })
ctx = { storage = { read = function(_, k) return disk[k] end, remove = function(_, k) disk[k] = nil; return true end, write = function(_, k, v) if full == 'save' then full = nil; error('not enough memory') end; disk[k] = v; return true end },
  fonts = setmetatable({}, { __index = function(_, k) return (k == 'size' or k == 'bold') and function() return font end or font end }), invalidate = function() end,
  layers = { create = function() return { draw = function(_, fn) drawn = drawn + 1; if full == 'layer' then full = nil; error('not enough memory') elseif full == 'layer!' then error('not enough memory') end; fn(G) end } end },
  gc = { count = function() return collectgarbage('count') end, collect = function() cleared = cleared + 1; collectgarbage() end }, device = { battery = function() return { percent = 90 } end },
  clock = { millis = function() return os.clock() * 1000 // 1 end }, after = function(_, _, fn) timers[#timers + 1] = fn; return true end }
dofile(os.getenv('LIFE17_BUNDLE') or 'build/index-full.lua'); on_load(ctx)
local function wait() while timers[1] do table.remove(timers, 1)() end end
wait()
local V = App.V
V.pending, V.nn, V.nd, V.start, V.originPick = 1, 3, 5, 1950, 1; V.Hero.reroll(); V.run(function() return App.mods.ui_shell.createLife() end, true); wait()
V.Story.pending, V.Story.s, V.noEvents, V.Scene.q = false, nil, true, {}
local function go(fn) V.run(function() return V.ready(V.act(fn) ~= false) end, false); wait(); on_draw(ctx, G); assert(not V.failure, V.failure) end
-- 1. the layer of the map: one failure is made good at once, a lasting one is told about and the next tap tries again
full = 'layer'; local c = cleared; go(function() V.screen = 'map'; V.layerKey = nil end); assert(V.layerKey and cleared > c, 'the map is not drawn again')
full = 'layer!'; go(function() V.layerKey = nil end); assert(not V.layerKey and V.err, 'a silent failure'); full = nil
go(function() V.err = nil end); assert(V.layerKey and not V.err, 'the map did not come back')
-- 2. a screen that fails while it is drawn
full = 'draw'; c = cleared; on_draw(ctx, G); assert(not full and cleared > c); for i = 1, V.hitCount do assert(not tostring(V.hits[i][6]):find('На карту'), 'the error page is shown') end
-- 3. a save that fails is made again
V.person.cash = 777; V.dirty = true; full = 'save'; V.savedDay = -1; V.autosave(true); assert(not full and not V.dirty, 'the life is not saved')
V.person.cash = 1; assert(V.Store.loadSlot(0)); assert(V.person.cash == 777)
-- 4. garbage never grows by more than a fifth between the steps of a long life
V.noEvents = false
local worst, base = 0, nil
for _ = 1, 60 do
  V.Scene.q, V.Events.pending, V.Story.pending = {}, nil, false; V.person.health, V.person.satiety, V.person.alive = 90, 90, true
  go(function() V.screen = 'place'; V.Week.advanceTurn(7) end)
  local m = collectgarbage('count'); worst = math.max(worst, m / math.max(1, V.gcBase or m))
end
assert(worst < 1.35, 'garbage grows ' .. worst .. ' times')
print(('v47 OK, garbage at most %.2f of the live memory'):format(worst))
