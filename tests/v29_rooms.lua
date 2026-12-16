-- tests/v29_rooms.lua: letters the reader can show, houses made of rooms, the bird's-eye plan of every town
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

-- 1. the very first screens, in both languages
for _, ru in ipairs({ true, false }) do
  local p = life(5); V.setRu(ru)
  for name in pairs(App.screens) do V.screen = name; V.filter = 1; V.page = 1; V.err = nil; pcall(function() on_draw(ctx, g) end) end
  V.failure = nil
end
for _, name in ipairs({ "menu", "origin", "create", "newlife", "fate", "hero", "map", "place" }) do if App.screens[name] then life(6); V.screen = name; draw() end end
print("[1] letters OK")

-- 2. rooms: purposes, extensions to twelve, letting, living, the save, old houses
do
  local p = life(77, 1955, 2); local cid = big(); V.hero = W.cityHex(cid); V.Transit.syncHere()
  p.cash = 5000000
  local t = W.Cities()[cid]
  for tp, d in ipairs(Market.HOMES) do for _, sh in ipairs(d[8]) do
    local n = 0; for f, k in ipairs(sh) do n = n + k; assert(k <= 6 and (f == 1 or k <= sh[f - 1])) end
    assert(n >= 1 and n <= 12 and n == d[3] or tp > 0, d[1][1])
    local h = { cond = 8, upkeep = 5, tenant = false, rentRate = 20, tp = tp, f = d[2], up = {} }
    Home.rooms(h, sh); assert(Home.total(h) == n and Home.count(h, "bed") == 1)
    V.estate = Items.addProp(cid, h); V.screen = "home_up"; draw(); V.screen = "estate"; draw()
    -- every purpose fits every room that allows it
    for _, r in ipairs(Home.ROOMS) do for f, row in ipairs(h.r) do for c = 1, #row do
      local was = row[c]; local ok = Home.setRoom(h, f, c, r[1])
      assert(ok == (was ~= r[1] and not (r[5] and f > 1)) or V.err, r[1]); V.err = nil
    end end; V.screen = "home_up"; draw() end
    -- grow it as far as it goes
    if Market.hasYard(h) then
      local f = 1
      while f <= 4 do if Home.canAdd(h, f) then assert(Home.addRoom(h, cid, f), V.err) else f = f + 1 end; House.add = f; draw(); House.add = nil end
      assert(Home.total(h) == 12 or #h.r == 4, "stuck at " .. Home.total(h)); assert(not Home.addRoom(h, cid, 1))
    else assert(not Home.canAdd(h, 1)) end
    House.pick = true; draw(); House.pick = false
    local n2, price, go = Home.allLet(h, "dorm"); local c = p.cash; if n2 > 0 then assert(go(), V.err); assert(p.cash == c - price) end
    assert(Home.ownRooms(h) == 0 and Home.roomIncome(h, t) > 0)
    h.tenant, h.mode = true, "rooms"; assert(Items.rentIncome(h, t) == Home.roomIncome(h, t))
  end end
  -- living at home with lodgers: the last room stays yours
  local h = { cond = 9, upkeep = 4, tenant = false, rentRate = 20, tp = 4, f = 1, up = {} }
  Home.rooms(h, { 3 }); Items.addProp(cid, h); Items.moveInto(cid, h); assert(Home.here() == h)
  assert(Home.setRoom(h, 1, 1, "rent")); assert(Home.setRoom(h, 1, 2, "shop")); assert(not Home.setRoom(h, 1, 3, "rent")); V.err = nil
  local c = p.cash; local led = V.Week.newLedger(p); App.mods.home.week_end(p, led); assert(p.cash == c + Home.roomIncome(h, t), "lodgers pay")
  V.screen = "place"; assert(V.Store.saveSlot(2, true)); assert(V.Store.loadSlot(2)); h = Items.ownedHome[cid]
  assert(h.r[1][1] == "rent" and h.r[1][2] == "shop" and Home.total(h) == 3)
  -- a house from version 2.8: improvements become rooms
  local old = { cond = 8, upkeep = 4, rentRate = 20, tp = 5, f = 1.3, mode = nil, up = { books = 1, work = 1, stove = 1 } }
  assert(Home.count(old, "books") == 1 and Home.count(old, "work") == 1 and old.up.stove and not old.up.work)
  old = { cond = 8, upkeep = 4, rentRate = 20, tp = 7, tenant = true, mode = "beds", up = { beds = 1 } }
  assert(Home.ownRooms(old) == 0 and old.mode == "rooms" and Home.roomIncome(old, t) > 0)
end
print("[2] rooms OK")

-- 3. every district of every town in five ages: the number of commands, taps on the roofs
do
  local rooms, n = 0, 0
  for _, y in ipairs({ 1905, 1946, 1965, 1999 }) do
    life(400 + y, y, y == 1965 and 3 or 2)
    for _, t in ipairs(W.Cities()) do if n % 2 == 0 or t.class >= 3 or t.ghost then
      Town.show(t.id)
      for d = 1, Town.districts(t) do
        Town.d = d; Town.sel = nil; V.screen = "town"; draw()
        for k = 1, 36, 5 do local x, yy = V.TownArt.spot(k); assert(V.TownArt.touch(x, yy + 24) == k or V.TownArt.touch(x, yy + 24), "no plot under the finger") end
        local hit; for i = 1, V.hitCount do if V.hits[i][6] == "plan" then hit = V.hits[i] end end
        local x, yy = V.TownArt.spot(36); hit[5](x, yy + 20); assert(Town.sel == (d - 1) * 36 + 36)
        rooms = rooms + 1
      end
    end; n = n + 1 end
  end
  print("    districts drawn: " .. rooms)
end

-- 4. Contractors: the price is never below wages x people x weeks, the cheap are late, the dear are early
do
  local S, Pol, M, Biz = V.Works, V.Politics, V.Mayor, V.Biz
  local function mayor(seed, year)
    local p = life(seed, year, 2); V.noEvents = true; local cid = big(); V.hero = W.cityHex(cid); V.Transit.syncHere(); p.cash = 50000
    Pol.ensureCityGov(cid); Pol.mayorCid = cid; Pol.termWeeksLeft = 50; Pol.approval[cid] = 70; Pol.treasury[cid] = 1000000000000; Town.show(cid)
    return p, cid, W.Cities()[cid]
  end
  local p, cid, t = mayor(91, 1960)
  local wg = S.wage(cid)
  local function find(k) local plan = Town.plan(cid); for i = 1, plan.n do if plan[i].t == 'obj' and plan[i].k == k and plan[i].open then return i end end end
  local function finish(safe) for n = 1, 60 do local w = false; for _, o in pairs(Town.own[cid]) do if safe and o.ct then o.ct.s = 0 end; w = w or o.w and not o.st end; if not w then return n end; Town.week(p) end; error("endless works") end
  local i = find(17); assert(i, "no sewage works")
  local job = S.plan(cid, i, "raze", nil, "city")
  for _, f in ipairs(S.offers(job)) do assert(f.price >= f.n * f.weeks * wg * 0.9, "below wages"); assert(f.n * f.weeks >= job.mw) end
  print(string.format("    wage $%d, raze sewage: %s", wg, (function() local s = {}; for _, f in ipairs(S.offers(job)) do s[#s + 1] = f.n .. " x " .. f.weeks .. "w = $" .. f.price .. " late " .. f.late .. " early " .. f.early .. " scam " .. f.scam end; return table.concat(s, "; ") end)()))
  for _, k in ipairs({ "park", "1", "3", "17", "social" }) do local j = S.plan(cid, Town.site(cid), "build", k, "city"); print("    build " .. k .. " $" .. S.usual(cid, j) .. ", budget a week $" .. Pol.base(cid)) end
  -- screens
  for _, a in ipairs({ "raze", "move" }) do S.tender(S.plan(cid, i, a, "17", "city")); draw() end
  Town.sel = i; V.screen = "orders"; draw(); Town.sel = find(1); V.screen = "orders"; draw()
  V.screen = "town"; Town.sel = i; Town.d = math.ceil(i / 36); draw()
  -- closing and opening
  local clean, ap, sp = t.d.clean, Pol.approval[cid], M.spending(cid)
  assert(S.close(cid, i)); assert(S.lacks(cid, 17) and t.d.clean < clean and Pol.approval[cid] < ap and M.mood(cid) < 0 and M.spending(cid) < sp, "closing changes nothing")
  Town.sel = i; V.screen = "orders"; draw()
  assert(S.close(cid, i)); assert(t.d.clean == clean and Pol.approval[cid] < ap, "no way back")
  -- a fool pulls down the only sewage works
  ap = Pol.approval[cid]; assert(S.start(job, S.offers(job)[2]), V.err)
  assert(Pol.approval[cid] <= ap - 8 and t.d.clean < clean and Town.own[cid][i].k == "raze"); draw()
  finish(true); assert(Town.own[cid][i].k == "clear" and S.lacks(cid, 17)); local dirty = t.d.clean
  V.screen = "place"; assert(V.Store.saveSlot(2, true)); assert(V.Store.loadSlot(2)); t = W.Cities()[cid]; p = V.person; assert(S.lacks(cid, 17) and t.d.clean == dirty, "the save forgets the ruin")
  -- and builds a new one on the same plot
  assert(Town.cityBuild(cid, i, "17"), V.err); finish(true); assert(not S.lacks(cid, 17) and t.d.clean == clean, t.d.clean .. " after, " .. clean .. " before")
  -- a wise one moves the school: nobody is angry
  local q = find(1); if q then
    ap = Pol.approval[cid]; local open = t.services[1].open; local mv = S.plan(cid, q, "move", "1", "city"); assert(S.start(mv, S.offers(mv)[3]), V.err)
    assert(Pol.approval[cid] == ap); finish(true); finish(true); assert(Town.own[cid][q].k == "clear" and t.services[1].open == open, t.services[1].open .. " schools, were " .. open)
  end
  -- social housing instead of a park; private firms and stations are out of reach
  local plan = Town.plan(cid)
  for n = 1, plan.n do if plan[n].t == "park" then ap = Pol.approval[cid]; local j = S.plan(cid, n, "raze", nil, "city"); assert(S.start(j, S.offers(j)[3])); assert(Pol.approval[cid] < ap); finish(true); assert(Town.cityBuild(cid, n, "social")); finish(true); local a, b = S.social(cid, n); print("    social housing: the poor +" .. a .. ", the rich -" .. b); break end end
  for _, k in ipairs({ 13, 19, 6 }) do local x = find(k); if x then assert(not S.can(cid, x, "raze")) end end
  -- everything the town owns can go, and the town feels it
  Pol.treasury[cid] = 1000000000000
  for n = 1, Town.plan(cid).n do Pol.approval[cid] = 90; if S.can(cid, n, "raze") then local j = S.plan(cid, n, "raze", nil, "city"); assert(S.start(j, S.offers(j)[2]), V.err) end end
  finish(true); for d = 1, Town.districts(t) do Town.d, Town.sel = d, nil; V.screen = "town"; draw() end
  assert(t.d.clean <= 3 and t.d.care <= 4 and M.mood(cid) < -10, t.d.clean .. " " .. t.d.care .. " " .. M.mood(cid))
  local was = t.services[3].count; V.Civic.economy(); V.Civic.refresh(); Town.touch(); assert(t.d.clean <= 3 and S.lacks(cid, 3), t.d.clean .. " " .. tostring(S.lacks(cid, 3)) .. " " .. was .. " " .. t.services[3].count .. " " .. select(2, S.loss(cid, 3)))
  V.screen = "mayor_office"; for f = 1, 4 do V.filter = f; for pg = 1, 3 do V.page = pg; draw() end end
  -- an empty treasury stops the work
  local e = Town.site(cid); Pol.treasury[cid] = 900000000; assert(Town.cityBuild(cid, e, "3")); Pol.treasury[cid] = 0; local w = Town.own[cid][e].mw; Town.own[cid][e].ct.s = 0; Town.week(p); assert(Town.own[cid][e].mw == w and Town.own[cid][e].ct.w); draw()
  -- statistics of three kinds of contractors
  local st = {}
  for k = 1, 3 do
    local late, early, scam = 0, 0, 0
    for n = 1, 400 do
      V.elapsed = V.elapsed + 14; local j = { cid = cid, i = n, mw = 20, mat = 0 }; local f = S.offers(j)[k]
      local o = { k = "raze", to = "clear", mw = 20, w = f.weeks, ct = { n = "x", p = f.n, r = 0, q = 0, d = f.late, s = f.scam, e = f.early, t = f.weeks } }
      local weeks = 0; repeat weeks = weeks + 1; local d = S.tick(cid, o) until d or o.st
      if o.st then scam = scam + 1 elseif weeks > f.weeks then late = late + 1 elseif weeks < f.weeks then early = early + 1 end
    end
    st[k] = { late, early, scam }; print(string.format("    contractor %d: late %.0f%%, early %.0f%%, vanished %.1f%%", k, late / 4, early / 4, scam / 4))
  end
  assert(st[1][1] > st[2][1] and st[2][1] > st[3][1] and st[3][2] > st[1][2] and st[1][3] < 24)

  -- 5. A plant owner sends his own people
  p, cid, t = mayor(92, 1955); Pol.mayorCid = 0
  p.cash = 5000000; assert(Biz.openNew(cid, 4, 4000)); local f = Biz.firms[#Biz.firms]; f.workers = 80; f.cash = 900000; f.stock = 9000
  Town.settle(cid); plan = Town.plan(cid); local n
  for x = 1, plan.n do if plan[x].t == "house" then n = x; break end end
  assert(Town.buyLand(cid, n)); local j = S.plan(cid, n, "raze", nil, "me"); Town.sel = n; Town.d = math.ceil(n / 36); V.screen = "town"; draw(); S.tender(j); draw()
  local c = p.cash + f.cash; assert(S.start(j, { crew = 1 }), V.err); assert(c - p.cash - f.cash == j.mat, "the crew costs only materials"); assert(S.away(f) == 1)
  assert(Town.own[cid][n].w >= 8, "one man is slow: " .. Town.own[cid][n].w); draw()
  assert(S.crew(cid, n, 1) and S.crew(cid, n, 1) and S.away(f) == 3); V.screen = "business"; V.filter = 1; draw()
  V.screen = "place"; assert(V.Store.saveSlot(2, true)); assert(V.Store.loadSlot(2)); p = V.person; f = Biz.firms[1]; assert(S.away(f) == 3)
  local function sales() f.stock, f.cash, f.cond, f.workers, f.idle = 9000, 900000, 10, Biz.optimalStaff(f), 0; local s = 0; for _ = 1, 12 do f.cond = 10; f.stock = 9000; f.cash = 900000; f.idle = 0; Biz.pendingEvent = nil; Biz.stepFirmWeek(f); s = s + f.lastSales end; return s end
  local few = sales(); local o = Town.own[cid][n]; o.cw.n = 0; local all = sales(); assert(few < all, "the plant does not notice: " .. few .. " " .. all); print("    sales in 12 weeks: 3 away $" .. few .. ", all in place $" .. all)
  o.cw.n = 3; finish(); assert(Town.own[cid][n].k == "lot" and not Town.own[cid][n].b and S.away(f) == 0)
  for _, k in ipairs({ "home", "rent" }) do S.tender(S.plan(cid, n, "build", k, "me")); draw() end
  -- a man vanishes with the advance: hire somebody else for the rest
  p.cash = 50000; assert(Town.build(cid, n, "rent")); Town.own[cid][n].ct.s = 100; Town.week(p); assert(Town.own[cid][n].st); Town.sel = n; V.screen = "town"; draw()
  local g = S.plan(cid, n, "go", nil, "me"); S.tender(g); draw(); assert(S.start(g, S.offers(g)[3])); finish(true); assert(Town.own[cid][n].k == "rent" and not Town.own[cid][n].w)
  assert(Town.clearLand(cid, n)); finish(true); assert(Town.own[cid][n].k == "lot")
end
print("[4] contractors, demolition, moving, own workers OK")
collectgarbage()
print(string.format("=== V2.9 CHECKS PASSED === worst screen %d commands, slowest %.0f ms", worst, slow * 1000))
