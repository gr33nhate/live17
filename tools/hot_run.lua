-- Lives in which nobody opens rare screens: the names of the functions called go to the output (see hot_profile.py)
local seen, on = {}, true
function HOT(n) if on then seen[n] = true end end
_G.__TEST = true
local disk, timers = {}, {}
local font = { draw = function() end, measure = function(_, s) return #tostring(s) * 8 end }
local G = setmetatable({}, { __index = function() return function() end end })
ctx = { storage = { read = function(_, k) return disk[k] end, write = function(_, k, v) disk[k] = v; return true end, remove = function(_, k) disk[k] = nil; return true end },
  fonts = { size = function() return font end, bold = function() return font end, small = font }, layers = { create = function() return { draw = function(_, fn) fn(G) end } end },
  gc = { count = function() return collectgarbage('count') end, collect = function() end }, device = { battery = function() return { percent = 90 } end }, invalidate = function() end,
  clock = { millis = function() return 0 end }, after = function(_, _, fn) timers[#timers + 1] = fn; return true end }
dofile('build/profile.lua'); on_load(ctx)
local V = App.V
local function wait() while timers[1] do table.remove(timers, 1)() end end
local function go(fn) V.run(function() return V.ready(V.act(fn) ~= false) end, false); wait(); on_draw(ctx, G); if V.failure then error(V.failure) end end
wait(); on_draw(ctx, G)
for seed = 1, 4 do
  V.draft = tostring(seed); V.pending, V.nn, V.nd, V.start, V.originPick = seed, 3, 5, 1900 + seed * 20, 1; V.Hero.reroll()
  V.run(function() return App.mods.ui_shell.createLife() end, true); wait()
  V.Story.pending, V.Story.s = false, nil
  for week = 1, 80 do
    local p = V.person; p.alive, p.health, p.satiety, p.energy, p.cash = true, 90, 90, 90, 5000
    go(function() V.screen = 'place'; V.layerKey = nil end); go(function() V.Week.advanceTurn(7) end)
    for k = 1, 6 do -- pages of the week are answered as a player would
      if not V.Scene.q[1] then break end
      V.screen = 'scene'; on_draw(ctx, G); V.Scene.choose(week % 2 + 1); V.Scene.choose(1); on_draw(ctx, G); if V.Scene.q[1] and V.Scene.q[1].r then V.Scene.close() else V.Scene.q = {} end
    end
    V.Events.pending = nil; V.Story.pending, V.Story.s = false, nil
    if week % 10 == 0 then go(function() V.screen = 'map'; V.layerKey = nil end); go(function() V.screen = 'world'; V.layerKey = nil end) end
  end
  V.screen = 'place'; assert(V.Store.saveSlot(2, true)); V.run(function() return V.Store.loadSlot(2) end, true); wait(); on_draw(ctx, G)
end
for n in pairs(seen) do print(n) end
