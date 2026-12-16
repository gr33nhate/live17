-- tests/v36_slices.lua: the reader closes an app that works too long without a break. Counts VM instructions between two breaks
_G.__TEST = true
local disk, timers, ms = {}, {}, 0
local function f() return { draw = function() end, measure = function(_, s) return #tostring(s) * 6 end, height = function() return 20 end } end
local g = setmetatable({}, { __index = function() return function() end end })
_G.ctx = { storage = { read = function(_, k) return disk[k] end, write = function(_, k, v) disk[k] = v; return true end }, fonts = { size = f, bold = f, small = f() },
  layers = { create = function() return { draw = function(_, fn) fn(g) end } end }, device = { battery = function() return { percent = 90 } end }, invalidate = function() end,
  clock = { millis = function() return ms // 1 end }, after = function(_, _, fn) timers[#timers + 1] = fn; return true end }
dofile(os.getenv("LIFE17_BUNDLE") or "build/index-full.lua"); on_load(ctx)
local V = App.V
local resume, worst, where, total = coroutine.resume, 0, "", 0
local function slices(fn, loading)
  worst, where, total = 0, "", 0
  local n, last = 0, ""
  coroutine.resume = function(co, ...)
    n = 0
    debug.sethook(co, function() n = n + 1; ms = ms + 0.4; if n > worst and n % 20 == 0 then last = debug.traceback(co, "", 2):gsub("%s+", " "):sub(1, 420) end end, "", 1000)
    local phase = V.task and V.task.phase
    local a, b = resume(co, ...)
    debug.sethook(co)
    total = total + n
    if n > worst then worst, where = n, "stage " .. tostring(phase) .. " " .. last end
    return a, b
  end
  V.run(fn, loading)
  for _ = 1, 200000 do if #timers == 0 then break end; table.remove(timers, 1)() end
  coroutine.resume = resume
  assert(not V.task and not V.failure, V.failure)
  return worst
end
local LIMIT = tonumber(os.getenv("SLICE") or 450) -- thousands of instructions
for size = 1, 4 do
  V.draft = "74219"; V.pending, V.nn, V.nd, V.start, V.originPick = size, 6, 9, 1955, 1; V.Hero.reroll()
  local a = slices(function() return App.mods.ui_shell.createLife() end, true); local wa = where
  V.Story.pending = false; V.Story.s = nil; V.person.cash = 9000; V.noEvents = true
  -- a town with things to restore: a firm, a pulled-down building, years lived
  local cid = V.World.S(V.hero) or 1; V.Town.own[cid] = { [30] = { k = "lot", c = 9 } }; for c = 1, 9 do V.Works.gone[c] = { ["park:1"] = 5 } end
  V.Politics.acts[cid] = V.Politics.acts[cid] or {}; V.Past.ruin = { cid = cid, k = 1, n = 100, y = 1950 }
  V.screen = "place"; assert(V.Store.saveSlot(2, true))
  local b = slices(function() return V.Store.loadSlot(2) end, true)
  print(("size %d, towns %d: create %d, load %d thousand between breaks (all %d)"):format(size, #V.World.Cities(), a, b, total))
  if os.getenv("TRACE") then print("  create: " .. wa); print("  load: " .. where) end
  V.World.prepare(); local c = slices(function() V.screen = "map"; V.layerKey = nil; V.World.prepare() end, false); print("  map " .. c)
  assert(a <= LIMIT and b <= LIMIT, "too long without a break: " .. (b > a and where or wa))
end
print("[1] breaks OK")

-- the same for life itself: pictures are worked out before they are shown, weeks pass in steps, drawing stays short
local DRAW = 260
local function paint(name)
  local n = 0
  debug.sethook(function() n = n + 1 end, "", 1000); on_draw(ctx, g); debug.sethook()
  assert(n <= DRAW, name .. " takes " .. n .. " thousand to draw"); return n
end
local function tap(name, fn) -- as a touch does: the action, then the picture
  local a = slices(function() App.V.act(fn); App.V.ready(true); return true end, false); local w = where
  local n = paint(name)
  print(("  %-8s %5d in all, %d between breaks, drawing %d"):format(name, total, a, n))
  assert(a <= LIMIT, name .. " too long without a break: " .. a .. " " .. w)
end
for _, size in ipairs({ 1, 4 }) do
  V.draft = "74219"; V.pending, V.nn, V.nd, V.start, V.originPick = size, 6, 9, 1955, 1; V.Hero.reroll(); App.mods.ui_shell.createLife()
  local p = V.person; V.Story.pending = false; V.Story.s = nil; V.noEvents = true; p.cash = 9000000
  local W, best = V.World, 1; for c, t in ipairs(W.Cities()) do if not t.ghost and t.pop > W.Cities()[best].pop then best = c end end
  V.hero = W.cityHex(best); V.sel, V.center = V.hero, V.hero; V.Transit.syncHere(); V.Items.syncHousing()
  tap("map", function() V.screen = "map"; V.layerKey = nil end)
  tap("world", function() V.screen = "world"; V.layerKey = nil end)
  for d = 1, V.Town.districts(W.Cities()[best]) do tap("plan " .. d, function() V.Town.show(best, (d - 1) * 36 + 1) end) end
  local h = V.Market.homes(best)[1]; if h then assert(V.Market.buyHome(best, h) ~= false, V.err); tap("house", function() V.screen = "home_up" end) end
  assert(V.Biz.openNew(best, 5, 500, nil, true)); tap("plant", function() V.Plant.open(V.Biz.firms[#V.Biz.firms]) end)
  for k = 1, 3 do V.Ring.get().last = -99; p.energy, p.health, V.hour = 100, 95, 8; tap("ring", function() V.Ring.start(k, 0) end); assert(V.screen == "fight", V.err); tap("blow", function() V.Ring.act(2) end); V.Ring.get().f = nil end
  V.Jobs.current = { cid = best, roleId = 33, craftId = 19, posTitle = "x", tier = 2, employer = "y", basePay = 40, weeklyPay = 40, hireDay = -40, shiftsDone = 0, weeksWorked = 9, load = 2, lastShiftDay = -1 }
  p.energy, V.hour = 100, 8; local o = V.Runs.offers()
  if o[1] then tap("run", function() assert(V.Runs.start(o[1]), V.err) end); V.Runs.cur = nil end
  -- the games and the roads of 3.2.0
  V.Gigs.ENDS.test = function() return "x" end; V.Gigs.NAMES.test = { "Проверка", "Test" }
  for k in pairs(V.Rules.PAGE) do V.Rules.seen[k] = 1 end
  local keys = {}; for k in pairs(V.Hands.G) do keys[#keys + 1] = k end; table.sort(keys)
  for _, k in ipairs(keys) do V.Hands.cur = nil; tap(k, function() V.Hands.gig(k, { id = "test", c = best, lv = 3, back = "place" }); V.Hands.cur.seenHow = 1; V.screen = "hands" end) end
  V.Hands.cur = nil
  tap("robbery", function() V.Street.meet(2) end); V.Street.get().m = nil
  tap("burgle", function() V.Street.enter(1, best, 2); V.screen = "burgle" end); V.Street.get().h = nil
  V.EduLaw.prisonDays = 20; V.Prison.enter(20); tap("escape", function() V.Prison.escape(); V.screen = "escape" end); V.EduLaw.prisonDays = 0; V.Prison.e = nil
  V.screen = "place"; W.updateRoutes(); p.energy, V.hour = 100, 8
  local to, far; for c, t in ipairs(W.Cities()) do local n = W.routeSteps(t.cells[1]); if c ~= best and not t.ghost and n and n > 2 and (not far or n > far) then to, far = t.cells[1], n end end
  if to then tap("road", function() assert(V.Way.start("foot", to)) end); tap("step", function() V.Way.go(1) end); tap("onward", function() V.Way.onward() end); tap("night", function() V.Way.night() end); V.Way.cur = nil; V.Scene.q = {} end
  V.hero = W.cityHex(best); V.Transit.syncHere(); V.noEvents = true; V.canFilm = true
  for b, t in ipairs(W.Cities()) do if b ~= best and not t.ghost and not V.Way.film then for _, tk in ipairs(V.Transit.listTickets(best, b)) do if tk.mode == "rail" and tk.seats > 0 and not V.Way.film then V.hostFilm = true; tap("ticket", function() V.Transit.buyTicket(tk) end); if V.Way.film then tap("film", V.Way.tick) end end end end end
  V.Way.film = nil; V.canFilm = nil; V.hero = W.cityHex(best); V.Transit.syncHere(); V.person.alive = true; p = V.person
  local top, all, at = 0, 0, ""
  for w = 1, 60 do
    p.health, p.energy, p.satiety, p.cash = 100, 100, 100, 5000; V.Scene.q = {}; V.Events.pending = nil; V.Jobs.pendingEvent = nil; V.Biz.pendingEvent = nil; V.Social.pendingReq = nil; V.Week.remainingDays = 0
    V.screen = "place"; V.dirty = true
    local a = slices(function() V.Week.advanceTurn(7); return true end, false); if a > top then top, at = a, where end; all = all + total
  end
  print(("  weeks    %5d each, %d between breaks"):format(all // 60, top)); if os.getenv("TRACE") then print(at) end
  assert(top <= LIMIT, "a week too long without a break: " .. at)
end
print("[2] life in steps OK")
