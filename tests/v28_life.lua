-- tests/v28_life.lua: land, homes, vehicles, backstory, fate, prison, the mayor's office - played through, drawn and saved
_G.__TEST = true
local BUNDLE = os.getenv("LIFE17_BUNDLE") or "build/index-full.lua"
local WIDTHS = dofile("tools/font_widths.lua")
local function font(n, b) return { measure = function(_, s) local w = 0; for _, c in utf8.codes(tostring(s)) do w = w + (WIDTHS[b][c] or 600) end; return math.ceil(w * n / 1000) end } end
local disk = {}
_G.ctx = { storage = { read = function(_, k) return disk[k] end, write = function(_, k, v) disk[k] = v; return true end, remove = function(_, k) disk[k] = nil; return true end },
  fonts = { size = function(_, n) return font(n, 1) end, bold = function(_, n) return font(n, 2) end, small = font(20, 1) },
  device = { battery = function() return { percent = 90 } end }, invalidate = function() end }
dofile(BUNDLE); on_load(ctx)
local V = App.V; local W, Items, Scene, Town, Market, Past, Pr, M, Pol, E, Biz, T = V.World, V.Items, V.Scene, V.Town, V.Market, V.Past, V.Prison, V.Mayor, V.Politics, V.EduLaw, V.Biz, V.Transit
local cmds, texts, worst = 0, {}, 0
local g = setmetatable({ text = function(_, x, y, s) cmds = cmds + 1; s = tostring(s); assert(utf8.len(s), "bad letters " .. s); assert(not s:find("[{}|<>]"), V.screen .. ": " .. s); texts[#texts + 1] = { y, s, x } end }, { __index = function() return function() cmds = cmds + 1 end end })
local function draw()
  texts, cmds = {}, 0; V.err = nil
  on_draw(ctx, g)
  assert(not V.failure, V.failure)
  assert(cmds <= 980, V.screen .. " draws " .. cmds); worst = math.max(worst, cmds)
  for _, t in ipairs(texts) do assert(t[1] <= 786, V.screen .. ": text below the screen " .. t[2]); assert(not t[2]:find("nil"), V.screen .. ": " .. t[2]) end
  for i = 1, V.hitCount do local a = V.hits[i]; assert(a[2] + a[4] <= 802, V.screen .. " low button " .. tostring(a[6]))
    for j = i + 1, V.hitCount do local b = V.hits[j]
      assert(a[1] + a[3] <= b[1] or b[1] + b[3] <= a[1] or a[2] + a[4] <= b[2] or b[2] + b[4] <= a[2], V.screen .. "/" .. tostring(V.filter) .. ": overlap " .. tostring(a[6]) .. " / " .. tostring(b[6])) end
  end
end
local function press(txt)
  for _, t in ipairs(texts) do if t[2]:find(txt, 1, true) then
    for i = 1, V.hitCount do local h = V.hits[i]; if t[3] >= h[1] and t[3] <= h[1] + h[3] and t[1] >= h[2] and t[1] <= h[2] + h[4] then h[5](); return end end end end
  error("no button «" .. txt .. "» on " .. V.screen)
end
local function life(seed, origin, year, size)
  V.setRu(true); V.draft = tostring(seed); V.pending, V.nn, V.nd, V.start = size or 1, 3, 5, year or 1932; V.originPick = origin or 1; V.Hero.reroll(); App.mods.ui_shell.createLife()
  return V.person
end
local function fit(p) p.alive = true; p.energy, p.satiety, p.health, p.illness, p.stress = 100, 90, 90, 0, 20 end
local function tabs(s, n) for f = 1, n do V.screen = s; V.filter = f; V.page = 1; draw(); for pg = 2, V.pageMax or 1 do V.page = pg; draw() end end end
local function big() local b; for id, t in ipairs(W.Cities()) do if not t.ghost and (not b or t.pop > W.Cities()[b].pop) then b = id end end; return b end
local function go(cid) V.hero = W.cityHex(cid); V.sel, V.center = V.hero, V.hero; V.Transit.syncHere(); Items.syncHousing() end
local function roundtrip()
  V.screen = "place"; assert(V.Store.saveSlot(2, true)); local a = {}
  for _, n in ipairs(App.order) do local m = App.mods[n]; if m.extra then a[n] = V.packT(m.extra()) end end
  assert(V.Store.loadSlot(2))
  for n, s in pairs(a) do assert(V.packT(App.mods[n].extra()) == s, "save differs: " .. n .. "\n" .. s .. "\n" .. V.packT(App.mods[n].extra())) end
end

-- 1. Backstories: many years and sexes, all facts in order, veterans of both kinds, orphans
do
  local orphans, vets, lost, medals, count = 0, 0, 0, 0, 0
  for k = 1, 90 do
    local p = life(1000 + k * 37, 1, 1915 + k)
    count = count + 1
    local last = 0
    assert(#Past.before >= 1, "empty past")
    for _, e in ipairs(Past.before) do assert(e[1] >= last and e[1] >= p.birthY and e[1] <= V.year, "years out of order " .. e[1]); last = e[1] end
    if p.vet then vets = vets + 1; if p.vet.w == 0 then lost = lost + 1; assert(Past.hero(p) == 0) else assert(Past.hero(p) > 0) end; medals = medals + p.vet.m; assert(V.Hero.craftLevel(p, 24) >= 16) end
    local orphan = false
    for _, e in ipairs(Past.before) do if e[2]:find("етский дом") then orphan = true end end
    if orphan then orphans = orphans + 1; assert(p.noKin and #V.Family.kin == 0 and p.housing ~= "relatives") end
    if k % 15 == 0 then tabs("life", 3); V.filter = 4; V.screen = "hero"; draw(); roundtrip() end
    for _, e in ipairs(Past.world()) do assert(e.y <= e.e and e.e < V.base) end
  end
  print(string.format("[1] %d lives: %d orphans, %d veterans (%d lost their war, %d medals)", count, orphans, vets, lost, medals))
  assert(orphans > 0 and vets > 0 and lost > 0)
end

-- 2. The ruined town: the reason is told, people and services are gone, and it recovers
do
  for s = 1, 6 do
    local p = life(300 + s * 91, 3, 1930 + s * 10)
    local cid = W.S(V.hero); local t = W.Cities()[cid]
    assert(Past.ruinText(cid) and Past.ruinLevel(cid) == 100 and t.pop < t.basePop * 0.6)
    local ruins, plan = 0, Town.plan(cid); for i = 1, plan.n do if plan[i].t == "ruin" then ruins = ruins + 1 end end
    assert(ruins / plan.n > 0.3, "only " .. ruins .. " ruins of " .. plan.n)
    local open = 0; for _, g in pairs(t.services) do open = open + g.open end
    V.screen = "story"; draw(); V.screen = "place"; V.filter = 2; draw(); Town.show(cid); draw()
    roundtrip(); assert(Past.ruinLevel(cid) == 100)
    for _, m in ipairs(V.Story.mods) do m.left = 1 end
    App.emit("week_end", p, V.Week.newLedger(p))
    local open2 = 0; for _, g in pairs(t.services) do open2 = open2 + g.open end
    assert(Past.ruinLevel(cid) == 0 and (open2 > open or open2 <= 3), "does not recover " .. open .. " " .. open2)
  end
  print("[2] ruined towns OK")
end

-- 3. Homes: buy several, let the good one, live in a room, bunk beds, improve, sell
do
  local p = life(77, 1, 1955, 2); fit(p); V.noEvents = true; V.Story.pending = false; V.Story.s = nil
  local cid = big(); go(cid); p.cash = 200000
  for r = 1, 6 do
    local l = Market.homes(cid)
    for _, o in ipairs(l) do assert(Market.buyHome(cid, o)) end
    V.elapsed = V.elapsed + 28
  end
  local props = Items.props(cid); assert(#props >= 5, "homes " .. #props)
  assert(Items.startLease(cid, "dorm")); assert(p.housing == "rent")
  local h = props[1]; h.cond = 8; V.estate = h; V.screen = "estate"; draw(); press("Сдаю семье"); assert(h.tenant and p.housing == "rent", "let one, live in a dorm")
  V.estate = props[2]; V.estate.cond = 9; V.screen = "estate"; draw(); press("Сдаю по комнатам"); assert(V.screen == "confirm"); V.dialogAnswer(true)
  assert(props[2].tenant and props[2].mode == "rooms" and V.Home.ownRooms(props[2]) == 0 and Items.rentIncome(props[2], W.Cities()[cid]) > 0)
  for _, q in ipairs(props) do V.estate = q; V.screen = "estate"; draw(); V.screen = "home_up"; draw() end
  tabs("housing", 3); V.screen = "homes"; draw()
  local before = p.cash; App.emit("week_end", p, V.Week.newLedger(p)); print("    weekly cash from " .. #props .. " homes: " .. p.cash - before)
  V.estate = props[3]; V.screen = "estate"; draw(); press("Живу здесь"); assert(Items.ownedHome[cid] == props[3] and p.housing == "own" and not Items.lease)
  roundtrip(); props = Items.props(cid)
  Town.show(cid); draw(); local n = 0; for _, o in pairs(Town.own[cid]) do if o.k == "home" then n = n + 1 end end; assert(n == #props, n .. " plots for " .. #props .. " homes")
  local c = #props; while #Items.props(cid) > 0 do local q = Items.props(cid)[1]; Items.removeProp(cid, q); c = c - 1; assert(#Items.props(cid) == c) end
  print("[3] homes OK")
end

-- 4. Vehicles of every make, the market, driving, selling
do
  for _, y in ipairs({ 1912, 1932, 1958, 1984, 2004 }) do
    local p = life(500 + y, 1, y, 2); fit(p); V.Story.pending = false; V.Story.s = nil
    local cid = big(); go(cid); p.cash = 9000
    local l = Market.vehicles(cid); assert(#l > 0, "no offers in " .. y)
    V.screen = "cars"; draw(); if V.pageMax > 1 then V.page = 2; draw() end
    for _, o in ipairs(l) do assert(Market.buyVehicle(o)) end
    tabs("transit", 2); V.filter = 2; V.page = 1; draw(); assert(V.hitCount > 4)
    for _, v in ipairs(T.vehicles) do if v.kind == "car" then v.fuel = 0; v.cond = 5; assert(T.refuelOrRepair(v)); assert(v.fuel == T.tank(v)) end end
    roundtrip(); assert(T.vehicles[1].m)
    tabs("spots", 2); local n = #T.vehicles; assert(Market.sellVehicle(T.vehicles[1])); assert(#T.vehicles == n - 1)
  end
  print("[4] vehicles OK")
end

-- 5. A plant on its own land: buy the neighbour plot, clear it, build a workshop and a warehouse
do
  local p = life(909, 1, 1950, 2); fit(p); V.noEvents = true; V.Story.pending = false; V.Story.s = nil
  local cid = big(); go(cid); p.cash = 900000
  local function finish() for _ = 1, 40 do local w = false; for _, o in pairs(Town.own[cid]) do if o.st then o.w, o.mw, o.st = 1, nil, nil end; w = w or o.w end; if not w then return end; p.cash = 900000; Town.week(p) end; error("endless works") end
  assert(Biz.openNew(cid, 4, 4000)); local f = Biz.firms[#Biz.firms]; f.cash = 900000
  Town.showFirm(f); draw(); local at = Town.sel; assert(Town.own[cid][at].f == f.id)
  local built, want = 0, { "shop", "store", "rent", "home" }
  for i = 1, Town.plan(cid).n do
    local o = Town.plan(cid)[i]
    if built < 4 and Town.landPrice(cid, i) then
      Town.sel = i; local _, _, acts = Town.describe(cid, i, true); draw()
      assert(Town.buyLand(cid, i)); if Town.own[cid][i].b then assert(not Town.build(cid, i, "home")); assert(Town.clearLand(cid, i), V.err); assert(Town.own[cid][i].w); finish() end
      Town.sel = i; Town.d = math.ceil(i / 36); draw()
      if Town.build(cid, i, want[built + 1]) then built = built + 1 end
    end
  end
  assert(built == 4, "built " .. built)
  local lvl = f.level; roundtrip(); p = V.person; f = Biz.firms[1]
  for _ = 1, 8 do f.cash = 500000; App.emit("week_end", p, V.Week.newLedger(p)) end
  finish(); assert(f.level == 2 and Town.store(f) and #Items.props(cid) == 1, "workshop " .. f.level .. " store " .. tostring(Town.store(f)))
  for d = 1, Town.districts(W.Cities()[cid]) do Town.d = d; Town.sel = nil; V.screen = "town"; draw() end
  tabs("town_sum", 3); tabs("business", 2)
  for _, t in ipairs(W.Cities()) do Town.show(t.id); for d = 1, Town.districts(t) do Town.d = d; Town.sel = nil; draw() end end
  print("[5] plots, workshop, warehouse OK")
end

-- 6. Becoming mayor is a campaign; the office works; cuts and new hospitals change the town
do
  local p = life(4242, 1, 1960, 2); fit(p); V.noEvents = true; V.Story.pending = false; V.Story.s = nil
  local cid = big(); go(cid); p.cash = 3000
  Pol.addFame(cid, 30); assert(not M.nominate(cid), "a nobody must not run")
  V.screen = "politics"; draw()
  p.edu, p.weeksExp = 3, 40; Pol.fame[cid] = 50; assert(Items.startLease(cid, "room"))
  local weak = Pol.pollSupport(cid); assert(weak < 51, "too easy: " .. weak)
  Pol.fame[cid] = 100; p.stats[5] = 9; p.crafts[16] = 60; p.edu = 4
  local cash = p.cash; assert(M.nominate(cid)); assert(p.cash < cash and Pol.mayorCid == 0, "no instant victory")
  V.screen = "politics"; draw(); roundtrip(); assert(M.camp)
  M.camp.pts = 60
  V.noEvents = false
  for _ = 1, 30 do fit(p); V.Week.passNight(V.Week.newLedger(p)); V.Events.pending = nil; V.Social.pendingReq = nil; if Scene.q[1] then V.screen = "scene"; draw(); Scene.q = {} end end
  V.noEvents = true
  assert(Pol.mayorCid == cid, "lost with " .. Pol.pollSupport(cid) .. " " .. tostring(Pol.lastActionMsg))
  local fate = false; for _, e in ipairs(Past.life) do if e[3]:find("мэром") then fate = true end end; assert(fate, "fate does not know about the mayor")
  assert(Past.standing():find("Мэр"))
  V.screen = "politics"; draw(); assert(V.screen == "mayor_office"); tabs("mayor_office", 4)
  local t = W.Cities()[cid]
  local spend0 = M.spending(cid); local care0 = t.d.care
  for _ = 1, 4 do assert(M.change(cid, "care", -25)) end
  assert(M.spending(cid) < spend0 and t.d.care < care0, "cuts change nothing"); if t.services[3] then assert(t.services[3].open == 0) end
  assert(M.mood(cid) < 0)
  for _ = 1, 4 do assert(M.change(cid, "care", 25)) end; assert(M.spending(cid) == spend0 and t.d.care == care0, "care does not come back")
  -- a town without a hospital gets one
  t.services[3] = nil; V.Civic.refresh(); V.screen = "mayor_office"; V.filter = 1; draw()
  Pol.treasury[cid] = 900000000; assert(Town.autoBuild(cid, "3")); for _ = 1, 16 do Pol.approval[cid] = 70; Pol.treasury[cid] = 900000000; App.emit("week_end", p, V.Week.newLedger(p)) end
  assert(t.services[3] and t.services[3].open >= 1 and E.localClinicState(cid) == "open", "no new hospital")
  for _, m in ipairs(Town.MUN) do Pol.treasury[cid] = 900000000; assert(Town.autoBuild(cid, tostring(m[1])) or not Town.site(cid)) end
  tabs("mayor_office", 4); Town.show(cid); draw(); roundtrip(); assert(Pol.mayorCid == cid)
  -- repairs
  local done = 0; for k = 1, 23 do local s = t.services[k]; if s and s.open > 0 and Town.grade(cid, k, 1) < 9 then Pol.treasury[cid] = 900000000; local g0 = Town.grade(cid, k, 1); assert(Town.repair(cid, k, 1)); assert(Town.grade(cid, k, 1) > g0); done = done + 1 end end
  -- crime ends the career
  E.openCase(cid, "Налёт", 5000, 30, 3); assert(Pol.mayorCid == 0, "a criminal stays mayor"); assert(not M.nominate(cid))
  print("[6] election, budget, hospital, " .. done .. " repairs, dismissal OK")
end

-- 7. Prison is another life: no fairs, no friends with sofas, its own pages, parole, escape, consequences
do
  local p = life(8181, 1, 1965, 2); fit(p); V.Story.pending = false; V.Story.s = nil
  local cid = W.S(V.hero); p.cash = 10; V.noEvents = false
  Pol.ensureCityGov(cid); Pol.mayorCid = cid; Pol.termWeeksLeft = 40
  E.openCase(cid, "Кража", 4000, 15, 1)
  local hit = V.Odds.hit; V.Odds.hit = function() return false end -- no acquittal today
  p.probation = 1
  for _ = 1, 3 do fit(p); V.Week.passNight(V.Week.newLedger(p)) end
  V.Odds.hit = hit
  assert(V.jailed() and Pol.mayorCid == 0 and p.traits.record and Pr.terms == 1)
  E.prisonDays = 100; Pr.total = 100
  local pages = {}
  for _, act in ipairs({ "quiet", "work", "books", "gym", "gang", "dig" }) do
    Pr.act = act
    for _ = 1, 14 do
      p.alive = true; p.health = math.max(40, p.health); E.prisonDays = math.max(E.prisonDays, 60)
      V.Week.passNight(V.Week.newLedger(p), "dorm")
      assert(not V.Events.pending and not V.Social.pendingReq and not V.Story.pending, "the outside world came into the cell")
      if Scene.q[1] then local k = Scene.q[1].k; assert(k:find("^jail") or Scene.defs[k].must or k:find("^fate"), "a stranger's page in prison: " .. k); pages[k] = true; V.screen = "scene"; draw(); Scene.q = {} end
      V.screen = "place"; draw(); assert(V.screen == "prison")
    end
  end
  local n = 0; for _ in pairs(pages) do n = n + 1 end; assert(n >= 4, "pages in prison " .. n)
  roundtrip(); assert(V.jailed() and Pr.terms == 1)
  Pr.served, Pr.guard, Pr.asked = 90, 100, -99; p.stats[5] = 10; local tries = 0
  while E.prisonDays > 1 and tries < 60 do Pr.asked = -99; assert(Pr.parole()); tries = tries + 1 end
  assert(E.prisonDays == 1); V.Week.passNight(V.Week.newLedger(p), "dorm"); assert(not V.jailed())
  V.Week.passNight(V.Week.newLedger(p)); local free = false; for _, e in ipairs(Past.life) do if e[3]:find("свободе") then free = true end end; assert(free)
  E.openCase(cid, "Кража", 100, 20, 1); assert(E.legalCase.prisonDays == 25, "second term is not longer: " .. E.legalCase.prisonDays)
  print("[7] prison: " .. n .. " different pages OK")
end

-- 8. War in the hero's lifetime: draft, front, its end, and the veteran's standing
do
  local won, lost = 0, 0
  for s = 1, 14 do
    local p = life(60 + s, 1, 1938, 2); fit(p); V.Story.pending = false; V.Story.s = nil; p.vet = nil; V.noEvents = false
    local ev = V.Events.spawn("war", W.S(V.hero)); assert(ev.foe); V.screen = "world_event"; draw(); V.Events.pending = nil
    Past.serve(p, 60)
    if p.alive then
      assert(p.vet and p.vet.live); roundtrip(); p = V.person; assert(p.vet and p.vet.live)
      ev = V.Events.list[1]; ev.left = 1; V.noEvents = true; App.emit("week_end", p, V.Week.newLedger(p))
      assert(not p.vet.live and #Past.own == 1); if p.vet.w == 1 then won = won + 1; assert(Past.hero(p) > 0) else lost = lost + 1; assert(Past.hero(p) == 0) end
    end
  end
  print("[8] wars: won " .. won .. ", lost " .. lost); assert(won > 0 and lost > 0)
end
-- 9. Nerves and places, city and wilderness
do
  local p = life(31, 1, 1932); V.Story.pending = false; V.Story.s = nil; p.stress = 80; V.Week.tempo = "hard"; V.screen = "nerves"; draw(); tabs("spots", 2)
  for i = 1, V.totalHex do if not W.S(i) and W.W(i) == nil then V.hero = i; break end end
  V.screen = "nerves"; draw(); tabs("spots", 2); V.screen = "map"; draw()
  assert(not V.modernTown(0)); print("[9] nerves, places OK")
end
V.setRu(false)
do local p = life(5, 1, 1970, 2); V.setRu(false); V.Story.pending = false; V.Story.s = nil; local cid = big(); go(cid); p.cash = 5000
  tabs("life", 3); tabs("housing", 3); V.screen = "homes"; draw(); V.screen = "cars"; draw(); Pol.ensureCityGov(cid); Pol.mayorCid = cid; tabs("mayor_office", 4); Pol.mayorCid = 0; E.prisonDays = 20; V.screen = "prison"; draw() end
print("=== V2.8 LIFE CHECKS PASSED === worst screen " .. worst .. " commands")
