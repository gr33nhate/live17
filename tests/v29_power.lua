-- tests/v29_power.lua: permits, bribes, buying a building to pull it down, honest or not in office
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

local Biz, Plant, Jobs, Scene, Works, P, Pol = V.Biz, V.Plant, V.Jobs, V.Scene, V.Works, V.Power, V.Politics
local function town(p) local cid = big(); V.hero = W.cityHex(cid); V.Transit.syncHere(); Items.syncHousing(); p.cash = 9000000; return cid, W.Cities()[cid] end
local function save() V.screen = "place"; assert(V.Store.saveSlot(2, true)); assert(V.Store.loadSlot(2)); return V.person end
local function find(cid, fn) local pl = Town.plan(cid); for i = 1, pl.n do if fn(pl[i]) then return i end end end
local function at(cid, id) for i, o in pairs(Town.own[cid] or {}) do if o.f == id and o.k == "firm" then return i end end end
local function rested() V.hour, V.minute = 8, 0; V.Week.acc = nil; V.person.energy = 100 end
local function finish(cid, i) for _ = 1, 90 do local o = Town.own[cid][i]; if not (o and o.w) then return end; if o.st then Works.start(Works.plan(cid, i, "go", nil, "me"), Works.offers(Works.plan(cid, i, "go", nil, "me"))[3]) end; Town.week(V.person, {}) end; error("not finished") end

-- 1. a bought business stays where it stood; buying a building to pull it down; closing one's own
do
  local p = life(77, 1955, 2); local cid, t = town(p)
  local n = 0
  for _, k in ipairs({ 19, 13 }) do
    local i = find(cid, function(o) return o.t == "obj" and o.k == k and o.open end)
    if i then local u = Town.plan(cid)[i].u; assert(Biz.acquireExisting(cid, k, u)); local f = Biz.firms[#Biz.firms]; assert(at(cid, f.id) == i, "the business moved from " .. i .. " to " .. tostring(at(cid, f.id))); n = n + 1
      Town.show(cid, i); draw()
      -- an older save: it had moved to a random plot
      local j = find(cid, function(o) return o.t == "free" or o.t == "field" end); Town.own[cid][j] = Town.own[cid][i]; Town.own[cid][i] = nil; f.at = nil; Town.touch(); Town.settle(cid); assert(at(cid, f.id) == i, "not returned home")
      p = save(); Town.settle(cid); assert(at(cid, Biz.firms[#Biz.firms].id) == i)
      assert(P.shut(cid, i)); Town.show(cid, i); draw(); assert(Town.own[cid][i].b == "bld"); assert(Town.clearLand(cid, i)); draw(); finish(cid, i); assert(Town.own[cid][i].k == "lot" and not Town.own[cid][i].b, "not cleared"); Town.show(cid, i); draw()
      assert(not find(cid, function(o) return o.t == "obj" and o.k == k and o.u == u end), "the closed one came back")
    end
  end
  assert(n > 0)
  local i = find(cid, function(o) return o.t == "obj" and P.forSale(o) end); Town.show(cid, i); draw(); local c = p.cash; assert(P.buy(cid, i), V.err); assert(V.person.cash < c); Town.show(cid, i); draw()
  p = save(); Town.show(cid, i); draw(); assert(Town.clearLand(cid, i)); draw(); finish(cid, i); draw()
end
print("[1] bought buildings OK")

-- 2. permits: a rich centre says no, a poor outskirts says yes
do
  local p = life(80, 1955, 3); local rich, poor
  for id, t in ipairs(W.Cities()) do if not t.ghost then if t.class >= 4 then rich = id elseif t.class == 1 then poor = id end end end
  rich = rich or big(); local n = Town.districts(W.Cities()[rich])
  print("    metal factory: rich centre " .. P.chance(rich, 4, 1, 1) .. "%, rich outskirts " .. P.chance(rich, 4, 1, n) .. "%, with filters " .. P.chance(rich, 4, 1, n, true) .. "%, village " .. P.chance(poor, 4, 1, 1) .. "%; bakery workshop in the centre " .. P.chance(rich, 3, 4, 1) .. "%")
  assert(P.chance(rich, 4, 1, 1) < 15 and P.chance(poor, 4, 1, 1) > 45 and P.chance(rich, 4, 1, n) > P.chance(rich, 4, 1, 1) and P.chance(rich, 3, 4, 1) > P.chance(rich, 4, 1, 1))
  V.hero = W.cityHex(rich); V.Transit.syncHere(); p.cash = 9000000
  assert(not P.open(rich, 4, 1)); Biz.chosenBranch = 1; V.open("business", 2); draw(); P.pick = { f = 4 }; V.screen = "permit"; draw(); rested(); assert(P.file(rich, 4, 1, n, true), V.err); draw(); V.screen = "deals"; draw(); p = save(); assert(P.app)
  for _ = 1, 20 do V.elapsed = V.elapsed + 1; App.mods.power.day_step(V.person, {}) end; assert(not P.app); V.screen = "permit"; P.pick = { f = 4 }; draw()
  P.perm[P.key(rich, 4, 1)] = { t = V.elapsed + 100, d = n, k = true }; draw(); p = save(); P.pick = { f = 4 }; V.screen = "permit"; draw(); assert(P.open(rich, 4, 1), V.err); assert(math.ceil(at(rich, Biz.firms[1].id) / 36) == n, "wrong district"); assert(not P.granted(rich, 4, 1)); V.screen = "business"; draw()
end
print("[2] permits OK")

-- 3. bribes: honest and corrupt mayors, getting caught, hushing up a case
do
  local yes, no, all = nil, nil, 0
  local p = life(81, 1955, 3); local count = 0
  for id, t in ipairs(W.Cities()) do if not t.ghost then all = all + 1; if P.takes(id) then count = count + 1; yes = yes or t.class >= 2 and id else no = no or t.class >= 2 and id end end end
  print("    mayors who take: " .. count .. " of " .. all)
  for _, cid in ipairs({ yes or false, no or false }) do if cid then
    V.hero = W.cityHex(cid); V.Transit.syncHere(); p.cash = 9000
    local i = find(cid, function(o) return o.t == "obj" and o.k <= 4 end) or find(cid, function(o) return o.t == "park" or o.t == "church" end)
    Town.show(cid, i); draw(); P.go({ k = "plot", i = i }); draw(); rested(); assert(P.ask(cid), V.err); draw(); assert(P.known(cid) == (cid == yes)); rested(); local c = p.cash
    assert(P.offer(cid, P.deal, P.need(cid, P.deal) * 2), V.err); draw(); assert((Town.own[cid] and Town.own[cid][i] ~= nil) == (cid == yes)); assert((p.cash < c) == (cid == yes))
    if cid == yes then assert(#P.trail == 1); local e = P.epoch(cid); for _ = 1, 200 do P.trail[1] = P.trail[1] or { c = cid, s = 50, r = 45, w = 12 }; App.mods.power.week_end(p, {}); if V.EduLaw.legalCase then break end end; assert(V.EduLaw.legalCase and P.epoch(cid) == e + 1, "never caught")
      if P.takes(cid) then V.screen = "deals"; draw(); P.go({ k = "case" }); draw(); rested(); p.cash = 9000; p.cash = 99999; assert(P.offer(cid, P.deal, P.need(cid, P.deal)), V.err); assert(not V.EduLaw.legalCase); draw() end
      V.EduLaw.legalCase = nil
    else assert(not P.offer(cid, { k = "plot", i = i }, 100)) end
  end end
end
print("[3] bribes OK")

-- 4. in office: three ways to serve, every page
do
  local p = life(82, 1955, 2); local cid = town(p); V.noEvents = false
  Jobs.current = { cid = cid, roleId = 22, craftId = 16, posTitle = "x", tier = 2, employer = "y", basePay = 60, weeklyPay = 60, hireDay = -40, shiftsDone = 3, weeksWorked = 9, load = 1, leaveUntil = 0, idle = 0, raises = 0 }
  for _, st in ipairs({ "honest", "mid", "take" }) do P.st = st; V.screen = "stance"; draw() end; V.screen = "deals"; draw()
  P.st = "honest"; for _ = 1, 13 do App.mods.power.week_end(p, {}) end; assert(Jobs.current.weeklyPay > 60, "no rise")
  for k, d in pairs(Scene.defs) do if k:match("^g_") then for i = 1, #d.o do Scene.q = {}; p.cash = 500; V.jailed = nil; assert(Scene.push(k, { c = cid })); V.screen = "scene"; draw(); assert(Scene.choose(i), V.err); draw() end end end
  Scene.q = {}; P.st = "take"; P.dirt = 0; local c, w = p.cash, 0; while Jobs.current and w < 400 do w = w + 1; V.elapsed = V.elapsed + 7; Scene.q = {}; App.mods.power.week_end(p, {}) end; print("    a clerk who takes lasts weeks: " .. w .. ", got " .. V.dollars(p.cash - c)); assert(w < 400 and V.EduLaw.legalCase); V.EduLaw.legalCase = nil
  Pol.ensureCityGov(cid); Pol.mayorCid, Pol.termWeeksLeft, Pol.approval[cid], Pol.treasury[cid] = cid, 40, 70, 900000000
  local i = find(cid, function(o) return o.t == "obj" and P.forSale(o) end); P.st = "honest"; assert(not Works.can(cid, i, "raze")); P.st = "take"; assert(Works.can(cid, i, "raze")); Town.show(cid, i); draw(); V.screen = "orders"; draw(); local s = V.Mayor.susp; assert(Works.start(Works.plan(cid, i, "raze", nil, "city"), Works.offers(Works.plan(cid, i, "raze", nil, "city"))[2]), V.err); assert(V.Mayor.susp > s)
  V.screen = "stance"; draw(); Biz.chosenBranch = 1; P.pick = { f = 4 }; V.screen = "permit"; draw(); local a = Pol.approval[cid]; assert(P.sign(cid, 4, 1, 1)); assert(Pol.approval[cid] < a); draw()
end
print("[4] in office OK")
print(string.format("=== V2.9 POWER CHECKS PASSED === worst screen %d commands, slowest %.0f ms", worst, slow * 1000))
