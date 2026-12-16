-- tests/v29_work.lua: a business made of workshops and departments, trips for work, fairs, people on the road
_G.__TEST = true
local BUNDLE = os.getenv("LIFE17_BUNDLE") or "build/index-full.lua"
local WIDTHS = dofile("tools/font_widths.lua")
local function font(n, b) return { measure = function(_, s) local w = 0; for _, c in utf8.codes(tostring(s)) do w = w + (WIDTHS[b][c] or 600) end; return math.ceil(w * n / 1000) end } end
local disk = {}
_G.ctx = { storage = { read = function(_, k) return disk[k] end, write = function(_, k, v) disk[k] = v; return true end, remove = function(_, k) disk[k] = nil; return true end },
  fonts = { size = function(_, n) return font(n, 1) end, bold = function(_, n) return font(n, 2) end, small = font(20, 1) },
  device = { battery = function() return { percent = 90 } end }, invalidate = function() end }
dofile(BUNDLE); on_load(ctx)
local V = App.V; local W, Items, Town, Market, Home, House = V.World, V.Items, V.Town, V.Market, V.Home, V.House
local cmds, worst, slow = 0, 0, 0
-- only plain ASCII, Russian letters and these four signs are known to be in the fonts of the reader
local GOOD = { [0xAB] = true, [0xBB] = true, [0x2014] = true, [0xB7] = true, [0xB0] = true }
local function letters(s) for _, c in utf8.codes(s) do assert(c >= 32 and c < 127 or c >= 0x410 and c <= 0x44F or c == 0x401 or c == 0x451 or GOOD[c], V.screen .. ": a square instead of U+" .. string.format("%04X", c) .. " in " .. s) end end
local g = setmetatable({ text = function(_, x, y, s) cmds = cmds + 1; letters(tostring(s)) end,
  polyline = function(_, p) cmds = cmds + 1; assert(#p >= 2 and #p <= 122 and #p % 2 == 0, "polyline of " .. #p) end }, { __index = function() return function() cmds = cmds + 1 end end })
local function draw()
  cmds = 0; local t = os.clock(); on_draw(ctx, g); slow = math.max(slow, os.clock() - t)
  assert(not V.failure, V.failure); assert(cmds <= 980, V.screen .. " draws " .. cmds); worst = math.max(worst, cmds)
  for i = 1, V.hitCount do local a = V.hits[i]; for j = i + 1, V.hitCount do local b = V.hits[j]
    if not (a[1] + a[3] <= b[1] or b[1] + b[3] <= a[1] or a[2] + a[4] <= b[2] or b[2] + b[4] <= a[2]) then error(V.screen .. ": overlap " .. tostring(a[6]) .. " / " .. tostring(b[6])) end end end
end
local function life(seed, year, size) V.setRu(true); V.draft = tostring(seed); V.pending, V.nn, V.nd, V.start = size or 1, 3, 5, year or 1932; V.originPick = 1; V.Hero.reroll(); App.mods.ui_shell.createLife(); V.Story.pending = false; V.Story.s = nil; return V.person end
local function big() local b; for id, t in ipairs(W.Cities()) do if not t.ghost and (not b or t.pop > W.Cities()[b].pop) then b = id end end; return b end

local Biz, Plant, Trip, Jobs, Scene, Works = V.Biz, V.Plant, V.Trip, V.Jobs, V.Scene, V.Works
local function town(p) local cid = big(); V.hero = W.cityHex(cid); V.Transit.syncHere(); Items.syncHousing(); p.cash = 5000000; return cid, W.Cities()[cid] end
local function save() V.screen = "place"; assert(V.Store.saveSlot(2, true)); assert(V.Store.loadSlot(2)); return V.person end
local function show(f) Plant.open(f); draw(); for a, r in ipairs(f.r) do for c in ipairs(r) do Plant.f, Plant.c, Plant.add = a, c, nil; draw(); for _, m in ipairs({ "room", "gear" }) do Plant.mode = m; V.screen = "plant_pick"; draw(); V.screen = "plant" end end end; Plant.add = #f.r + 1; draw(); Plant.add = 1; draw(); Plant.add = nil end
local function weeks(f, n) local s = 0; for _ = 1, n do f.cond, f.stock, f.cash, f.workers, f.idle = 10, 90000, 900000, Biz.optimalStaff(f), 0; Biz.pendingEvent = nil; Biz.stepFirmWeek(f); s = s + f.lastProfit end; return math.floor(s / n) end

-- 1. every kind of business: purposes, equipment, extensions, the save
for _, year in ipairs({ 1932, 1965 }) do
  local p = life(77, year, 2); local cid = town(p)
  for _, fmt in ipairs({ 1, 2, 3, 4, 5, 9 }) do for prof = 1, 5 do
    p.cash = 100000000; assert(Biz.openNew(cid, fmt, 900, nil, false, prof)); local f = Biz.firms[#Biz.firms]; Plant.rooms(f); show(f)
    f.cash = 90000000
    while Plant.total(f) < Plant.limit(f) do
      local a; for k = #f.r + 1, 1, -1 do if Plant.canAdd(f, k) and (#f.r < 3 or k <= #f.r) then a = k; break end end
      assert(a, "nowhere to grow"); local n = Plant.total(f); local j = Plant.job(f, a); Works.tender(j); draw()
      assert(Plant.begin(j, Works.offers(j)[3])); assert(not Plant.canAdd(f, 1)); show(f)
      for _ = 1, 60 do if f.b then App.mods.plant.week_end(p, {}) end end
      assert(not f.b and Plant.total(f) == n + 1, "extension not finished")
    end
    local list = Biz.retail(f) and { "bread", "meat", "fruit", "wear", "shoes", "ware", "toys", "beauty", "furn", "cafe", "show", "dock", "jewel" } or { "a", "b", "c", "store", "office", "canteen", "fix", "power", "lab", "dock" }
    local i = 0
    for a, r in ipairs(f.r) do for c, e in ipairs(r) do i = i % #list + 1
      if Plant.split(e) ~= list[i] then assert(Plant.setRoom(f, a, c, list[i]), V.err) end
      local k = Plant.split(f.r[a][c]); if Plant.works(k) then local g = (i + prof) % #Plant.gears(f) + 1; if year >= Plant.gears(f)[g][7] and g > 1 then assert(Plant.setGear(f, a, c, g), V.err) end end
    end end
    show(f); V.open("business", 1); draw()
    table.remove(Biz.firms)
  end end
end
print("[1] plants and shops OK")

-- 2. what the parts are worth, saves, workers as builders, a plant from an older save
do
  local p = life(78, 1960, 2); local cid, t = town(p)
  assert(Biz.openNew(cid, 4, 900, nil, false, 1)); local f = Biz.firms[1]; f.cash = 500000; f.hasManager, f.mgrTier = true, 3
  local function with(r) f.r = r; Plant.sync(f); V.hr = 5; return weeks(f, 40) end
  local base = with({ { "a1" } })
  print("    factory, profit a week: hand " .. base .. ", machines " .. with({ { "a2" } }) .. ", precise " .. with({ { "a3" } }) .. ", line " .. with({ { "a4" } }) .. ", three goods " .. with({ { "a1", "b1", "c1" } }) .. ", three alike " .. with({ { "a1", "a1", "a1" } }))
  assert(with({ { "a2" } }) > base and with({ { "a1", "b1", "c1" } }) > with({ { "a1", "a1", "a1" } }))
  local ten = with({ { "a1", "b1", "c1", "a1", "b1", "c1" }, { "a1", "b1", "c1", "a1" } }); f.mgrTier = 1; assert(with(f.r) < ten); f.mgrTier = 3
  f.r = { { "a2", "b1", "store" }, { "lab" } }; Plant.sync(f); f.workers = 40; f.cash = 900000
  local j = Plant.job(f, 1); assert(Plant.begin(j, { crew = 20 })); assert(Works.away(f) == 20); show(f)
  f.deal = { m = 1.25, w = 8 }
  p = save(); f = Biz.firms[1]; assert(f.r[1][1] == "a2" and f.r[2][1] == "lab" and f.b and f.b.cw.n == 20 and f.deal.w == 8 and f.level == 2)
  f.b.cw.n = 0; V.err = nil; Plant.open(f); draw(); f.b.cw.n = 20
  for _ = 1, 400 do if f.b then f.workers = 40; App.mods.plant.week_end(p, {}) end end; assert(f.r[1][4] == "empty")
  f.r, f.st, f.ext, f.level = nil, nil, nil, 3; Plant.rooms(f); assert(#f.r[1] == 3 and f.ext == 2 and f.level == 3); Town.settle(cid)
  assert(Biz.openNew(cid, 2, 900)); local s = Biz.firms[2]; s.hasManager, s.mgrTier = true, 2
  local function shop(r) s.r = r; Plant.sync(s); return weeks(s, 40) end
  print("    shop, profit a week: one counter " .. shop({ { "bread1" } }) .. ", four departments " .. shop({ { "bread1", "wear1", "ware1", "cafe1" } }) .. ", self-service " .. shop({ { "bread3", "wear3", "ware3", "cafe3" } }))
  assert(shop({ { "bread1", "wear1", "ware1", "cafe1" } }) > shop({ { "bread1", "bread1", "bread1", "bread1" } }))
end
print("[2] economy and saves OK")

-- 3. a trip: the offer, the road, the tasks, the hotel, the room at home, the way back
local seen = {}
for seed = 1, 16 do
  local p = life(100 + seed, 1955, 2); local cid, t = town(p); p.edu = 4; V.noEvents = false
  for c = 1, 24 do p.crafts[c] = 80 end
  local role = ({ 9, 11, 13, 17, 18, 20, 24, 70 })[seed % 8 + 1]
  Jobs.current = { cid = cid, roleId = role, craftId = Jobs.role(role)[10], posTitle = "x", tier = 3, employer = "y", basePay = 60, weeklyPay = 60, hireDay = -40, shiftsDone = 3, weeksWorked = 9, load = 1, leaveUntil = 0, idle = 0, raises = 0 }
  Items.startLease(cid, "room"); Trip.next = 0; Scene.q = {}
  for _ = 1, 20 do if not Scene.q[1] then Trip.next = 0; App.mods.trips.week_end(p, {}) end; if Scene.q[1] and Scene.q[1].k ~= "trip_offer" then Scene.q = {} end end
  if Scene.q[1] then
    local e = Scene.q[1]; V.screen = "scene"; draw(); local lease = Items.lease; assert(lease)
    assert(Scene.choose(seed % 2 + 1), V.err); assert(Trip.cur, "no trip"); assert(V.screen == "scene"); draw()
    assert(W.S(V.hero) == e.a.c and p.housing == "hotel" and Items.lease == lease, "room lost"); seen[Trip.cur.k] = true
    Scene.q = {}; V.open("place", 1); draw(); V.screen = "hero"; draw(); V.screen = "deals"; draw(); V.screen = "mission"; draw()
    if seed == 3 then p = save(); assert(Trip.cur and p.housing == "hotel"); V.screen = "mission"; draw() end
    local n = 0
    for i = 1, #Trip.ACT do V.screen = "mission"; local k = Trip.ACT[i][10]; if not k or k == Trip.cur.k then p.energy = 100; V.hour = 8; assert(Trip.act(i), V.err); n = n + 1; draw() end end
    assert(n >= 5)
    V.noEvents = true; local days = 0
    while V.elapsed < Trip.cur.e and days < 20 do V.Week.advanceTurn(1); days = days + 1; p.energy = 90; p.satiety = 90; p.illness = 0; p.health = 90; Jobs.pendingEvent = nil; V.Week.remainingDays = 0; V.Week.acc = nil; Scene.q = {}; if V.Social then V.Social.pendingReq = nil end; V.Story.pending = false end
    assert(Jobs.current, "fired on a trip"); V.noEvents = false; V.screen = "mission"; draw()
    assert(Trip.back(), V.err); assert(W.S(V.hero) == cid and not Trip.cur and Jobs.current and Items.lease == (seed == 3 and Items.lease or lease) and p.housing == "rent", "home again")
    assert(Scene.q[1].k == "trip_end" or Scene.q[2] and Scene.q[2].k == "trip_end"); V.screen = "scene"; draw(); assert(Scene.choose(1)); draw()
  end
end
local n = 0; for k in pairs(seen) do n = n + 1; io.write("    ", k) end; print(); assert(n >= 4)
print("[3] business trips OK")

-- 4. the owner's fair, never coming back, people on the road, small things at work
do
  local p = life(140, 1955, 2); local cid, t = town(p); V.noEvents = false
  assert(Biz.openNew(cid, 4, 900, nil, false, 1)); local f = Biz.firms[1]; Jobs.current = nil
  Trip.owner(f); assert(V.ask or V.screen, "asked"); draw()
  assert(Trip.go(Trip.place(cid, "fair"), "fair", 4, 0, f.id)); V.screen = "mission"; draw(); Trip.cur.p = 20; assert(Trip.back()); assert(f.deal and f.deal.m == 1.4); Scene.q = {}
  Jobs.current = { cid = cid, roleId = 9, craftId = 6, posTitle = "x", tier = 3, employer = "y", basePay = 60, weeklyPay = 60, hireDay = -40, shiftsDone = 3, weeksWorked = 9, load = 1, leaveUntil = 0, idle = 0, raises = 0 }
  Items.startLease(cid, "room"); assert(Trip.go(Trip.place(cid, "fair"), "fair", 4, 3)); V.elapsed = V.elapsed + 12; App.mods.trips.day_step(p, {}); assert(not Trip.cur and not Items.lease)
  for k, d in pairs(Scene.defs) do if k:match("^road_") or k:match("^job_") then
    for i = 1, #d.o do Scene.q = {}; p.cash = 500; V.jailed = nil; assert(Scene.push(k, { f = true, c = cid })); V.screen = "scene"; draw(); assert(Scene.choose(i), k .. " " .. tostring(V.err)); draw() end end end
  Scene.q = {}; Trip.road = 0; local met = 0; for _ = 1, 30 do Trip.road = 0; Scene.q = {}; Trip.met(8); if Scene.q[1] then met = met + 1 end end; assert(met > 5)
end
print("[4] fairs, the road, work OK")
collectgarbage()
print(string.format("=== V2.9 WORK CHECKS PASSED === worst screen %d commands, slowest %.0f ms", worst, slow * 1000))
