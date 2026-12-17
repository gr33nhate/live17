-- tests/v42_lives.lua: whole lives from the first day to death, each with a character of its own. One life per run: N=1..20
-- Without N all twenty are lived, about a minute and a half. N=3 one of them, SEED=1000 other worlds, TRACE=1 prints every year
_G.__TEST = true
local N = tonumber(os.getenv("N"))
if not N then -- no number: all twenty, each in a process of its own
  local bad = 0; for n = 1, 20 do if not os.execute("N=" .. n .. " lua5.4 tests/v42_lives.lua") then bad = bad + 1 end end
  assert(bad == 0, bad .. " lives with errors"); print("20 lives OK"); os.exit(0)
end
local SEED = tonumber(os.getenv("SEED") or 0)
local WIDTHS = dofile("tools/font_widths.lua")
local function font(n, b) return { measure = function(_, s) local w = 0; for _, c in utf8.codes(tostring(s)) do w = w + (WIDTHS[b][c] or 600) end; return math.ceil(w * n / 1000) end } end
local disk = {}
_G.ctx = { storage = { read = function(_, k) return disk[k] end, write = function(_, k, v) disk[k] = v; return true end, remove = function(_, k) disk[k] = nil; return true end },
  fonts = { size = function(_, n) return font(n, 1) end, bold = function(_, n) return font(n, 2) end, small = font(20, 1) },
  device = { battery = function() return { percent = 90 } end }, clock = { millis = function() return 777 * N end }, invalidate = function() end }
dofile(os.getenv("LIFE17_BUNDLE") or "build/index-full.lua"); on_load(ctx)
local V = App.V; local W, Jobs, Items, Week, Law, Biz, Pol, Scene, Fam, Hero, Body = V.World, V.Jobs, V.Items, V.Week, V.EduLaw, V.Biz, V.Politics, V.Scene, V.Family, V.Hero, V.Body
math.randomseed(N * 7919 + SEED)
local R = math.random
-- name, year, map size, origin, what they live for, curiosity (random buttons a week)
local WHO = {
  { "рабочий", 1910, 1, 1, "work" }, { "служащий с дипломом", 1932, 2, 1, "study" }, { "делец", 1950, 2, 1, "biz" }, { "вор", 1928, 2, 1, "thief" }, { "мэр честный", 1960, 2, 1, "mayor" },
  { "мэр-казнокрад", 1975, 3, 1, "grab" }, { "солдат", 1935, 2, 1, "army" }, { "боксёр", 1946, 1, 1, "ring" }, { "семьянин", 1955, 1, 1, "family" }, { "бездомный без работы", 1930, 1, 1, "none" },
  { "бандит", 1990, 2, 1, "gang" }, { "фабрикант в кредит", 1965, 3, 1, "credit" }, { "из тюрьмы", 1948, 1, 2, "work" }, { "из руин", 1920, 1, 3, "work" }, { "любопытный", 1938, 2, 1, "work", 6 },
  { "любопытный 2", 1985, 2, 1, "study", 8 }, { "любопытный богач", 2000, 2, 1, "biz", 8 }, { "врач", 2005, 3, 1, "study" }, { "убийца", 1915, 2, 1, "killer" }, { "путешественник", 1970, 4, 1, "road" },
}
local w = WHO[N]
local bugs, seen, texts, cmds, kinds = {}, {}, {}, 0, {}
local function bug(s) s = tostring(s):gsub("%f[%d]%d%d%d%f[%D]", "#"); if not seen[s] then seen[s] = 1; bugs[#bugs + 1] = (V.year or 0) .. " " .. tostring(V.screen) .. ": " .. s:sub(1, 420) end end
local g = setmetatable({ text = function(_, x, y, s) cmds = cmds + 1; texts[#texts + 1] = tostring(s) end }, { __index = function(_, k) return function() cmds = cmds + 1; kinds[k] = (kinds[k] or 0) + 1 end end })
local function settle() local k = 0; while V.task and k < 5000 do V.step(true); k = k + 1 end; if V.failure then bug("FAILURE " .. tostring(V.failure)); V.failure = nil end end
local function checkErr() if V.err and tostring(V.err):find("%.lua:%d+:") or V.err and tostring(V.err):find("attempt to") then bug("ERR " .. tostring(V.err)) end end
local function draw()
  checkErr(); texts, cmds, kinds = {}, 0, {}; on_draw(ctx, g); settle()
  local s = table.concat(texts, "\n")
  if s:find("Ошибка экрана") or s:find("Screen error") then bug(s) end
  if s:find("%f[%w]nil%f[%W]") or s:find("%f[%w]nan%f[%W]") or s:find("[{}]") or s:find("%f[%w]inf%f[%W]") or s:find("%d%.%d%d%d%d%d") then for _, t in ipairs(texts) do if t:find("%f[%w]nil%f[%W]") or t:find("%f[%w]nan%f[%W]") or t:find("[{}]") or t:find("%f[%w]inf%f[%W]") or t:find("%d%.%d%d%d%d%d") then bug("TEXT " .. t) end end end
  if cmds > 1020 then local o = {}; for k, n in pairs(kinds) do o[#o + 1] = k .. " " .. n end; bug("draws too much: " .. cmds // 100 .. "xx " .. table.concat(o, ", ") .. " filter " .. tostring(V.filter) .. " zoom " .. tostring(V.zoom) .. " layer " .. tostring(V.layer)) end
  return s
end
local function press(i) local h = V.hits[i]; if h and h[5] then local ok, e = xpcall(h[5], debug.traceback, h[1] + h[3] // 2, h[2] + h[4] // 2); if not ok then bug("PRESS " .. tostring(h[6]) .. " " .. e) end; settle(); checkErr() end end
local function call(f, ...) if not f then bug("no function"); return end; local r = { xpcall(f, debug.traceback, ...) }; if not r[1] then bug("CALL " .. r[2]); return end; settle(); checkErr(); return table.unpack(r, 2) end
local p, stat, how = nil, { jobs = 0, scenes = 0, jail = 0, terms = 0 }, {}
local function cid() return W.S(V.hero) end
local function count(k) how[k] = (how[k] or 0) + 1 end
local function play(win) -- an open mini-game ends at once; stars are a throw of a die
  local H = V.Hands; if H.cur and not H.cur.stars then call(App.tx, function() H.finish(win or R(0, 3), "..."); return true end); V.screen = "hands"; draw(); if H.cur and H.cur.gig then call(V.Gigs.leave, H.cur.gig) end; H.cur = H.cur and H.cur.stars and nil or H.cur; count("игр") end
end
-- answer everything that stops the clock, by pressing real buttons
local function answer()
  for _ = 1, 60 do
    if not p.alive then return end
    if V.Hands.cur and not V.Hands.cur.stars then play() end
    local s = V.Jobs.pendingEvent and "shift_event" or Biz.pendingEvent and "biz_event" or V.Social.pendingReq and "friend_req" or Scene.q[1] and "scene" or V.Events.pending and "world_event" or V.Story.pending and "story" or V.Army.f and "front" or nil
    if not s then return end
    V.screen = s; draw(); V.err = nil; stat.scenes = stat.scenes + 1
    local l = {}; for i = 1, V.hitCount do if V.hits[i][2] > 84 and V.hits[i][2] < 706 then l[#l + 1] = i end end
    if #l == 0 then for i = 1, V.hitCount do l[#l + 1] = i end end
    if #l == 0 then bug("no buttons on " .. s); Scene.q = {}; V.Story.pending = false; return end
    local was = Scene.q[1] and Scene.q[1].k or s; local b = l[R(#l)]; local safe = ({ b_side = 1, b_heart = 1, b_gas = 2, b_river = 2, b_mush = 2, b_dog = p.cash >= 15 and 1 or nil, b_roof = 2, b_bone = 1 })[was]; if safe and R(10) > 1 then b = l[safe] or b end; local lb = ""; for _, t in ipairs(texts) do lb = t end; press(b); if not p.alive then how["СМЕРТЬ:" .. tostring(was) .. "#" .. b] = 1 end; if V.dlg then V.dialogAnswer(true); settle() end
    if V.Ring.get().f and not V.Ring.get().f.over then call(V.Ring.yield) end
    if V.Runs.cur then V.Runs.cur = nil end
  end
  bug("stuck on " .. tostring(V.screen) .. " " .. tostring(Scene.q[1] and Scene.q[1].k)); Scene.q = {}; V.Jobs.pendingEvent, Biz.pendingEvent, V.Social.pendingReq, V.Events.pending = nil, nil, nil, nil
end
local function big() local b; for id, t in ipairs(W.Cities()) do if not t.ghost and (not b or t.pop > W.Cities()[b].pop) then b = id end end; return b end
local function go(c) V.hero = W.cityHex(c); V.sel, V.center = V.hero, V.hero; V.Transit.syncHere(); Items.syncHousing() end
local function care()
  if (p.illness or 0) > 0 then if (p.meds or 0) > 0 and V.UI then call(V.UI.takeMeds) elseif not call(Law.visitClinic, cid()) then call(Law.charityVisit, cid()) end end
  if p.inj and not p.inj.c then call(Body.heal) end
  for _, e in ipairs(p.ail or {}) do if (e.v or e.s >= 2) and p.alive then call(Body.treat, e.k) end end
  if p.cash > 60 and V.elapsed - (p.exam or -999) > 365 then call(Body.exam) end
  if not Items.lease and not Items.ownedHome[cid() or 0] and cid() and not V.Trip.cur then local wk = Jobs.current and Jobs.current.weeklyPay or 0; if p.cash < 20 or wk < 35 or not call(Items.startLease, cid(), "room") then call(Items.startLease, cid(), "dorm") end end
  Week.foodPlan = p.cash < 40 and 2 or p.cash > 400 and 7 or 4
  if p.cash > (Items.homePrice(W.Cities()[cid() or 1]) or 1e9) * 1.5 and not Items.ownedHome[cid() or 0] and V.Market then local h = V.Market.homes(cid())[1]; if h and p.cash > (h.price or h.ask or 1e9) * 1.3 and call(V.Market.buyHome, cid(), h) then count("дом") end end
  if p.cash > 40 and not Items.hasItem(17) then call(Items.buy, cid(), 17) end
  if (p.stress or 0) > 70 or p.energy < 30 then call(Week.restDay) end
end
local function job(cat)
  if Jobs.current then
    if V.elapsed % 91 < 7 then local q = Jobs.findPromotion(); if q and call(Jobs.apply, q) then count("повышение") end end
    return
  end
  for _, v in ipairs(Jobs.listVacancies(cid(), cat or 1, true)) do if call(Jobs.apply, v) and Jobs.current then stat.jobs = stat.jobs + 1; V.err = nil; return end end
  local o = V.Gigs.offers(cid()); if o[1] then call(V.Gigs.take, o[R(math.min(3, #o))][1]); play() end
end
local function study() if not Law.course and (p.edu or 1) < 4 then local c = Law.availableCourse(cid()); if c and p.cash > c.fee * 1.5 and call(Law.enroll, c, false) then count("курс") end end end
local function firm(fmt) if #Biz.firms < 3 then
  local cost = Biz.FORMATS[fmt][4] + Biz.start(fmt)
  if p.cash > cost * 1.2 and call(Biz.openNew, cid(), fmt, Biz.start(fmt), nil, false, 1) then count("дело") end end
  for _, f in ipairs(Biz.firms) do
    if f.workers < Biz.optimalStaff(f) then f.workers = Biz.optimalStaff(f) end
    if not f.hasManager and f.fmt >= 2 then call(Biz.hireManager, f, Biz.listManagerCandidates(f.cid, f)[2]) end
    if f.cash > Biz.start(f.fmt) * 2 then call(Biz.transferCash, f, -math.floor(f.cash - Biz.start(f.fmt) * 1.5)) elseif f.cash < Biz.start(f.fmt) * 0.4 and p.cash > Biz.start(f.fmt) then call(Biz.transferCash, f, math.floor(Biz.start(f.fmt) * 0.5)) end
    if not f.hasManager then call(Biz.buyBatch, f, math.max(1, Biz.weekNeed(f) - f.stock)) end
    if f.cond < 5 then call(Biz.repair, f) end
  end
end
local function grow() local best = 1; for _, k in ipairs({ 2, 3, 9, 4, 5 }) do if p.cash > (Biz.FORMATS[k][4] + Biz.start(k)) * 1.2 then best = k end end; firm(best) end
local DO = {
  work = function() job(1) end,
  study = function() study(); job((p.edu or 1) >= 3 and 2 or 1) end,
  biz = function() job(1); grow() end,
  credit = function() job(1); grow(); if #Biz.firms < 3 and #Law.loans == 0 then for _, k in ipairs({ 4, 3, 2 }) do local c = Biz.FORMATS[k][4] + Biz.start(k); local own = c >= 3000 and Law.finance(c); if own and p.cash > own * 1.1 then if call(Law.buyOnCredit, c, function() return Biz.openNew(cid(), k, Biz.start(k), nil, false, 1) end) then count("кредит") end; break end end end end,
  thief = function() job(1); if not Law.legalCase then local k = R(3); if k == 1 then call(V.Street.pocket) elseif k == 2 then call(V.Street.shoplift) else call(V.Street.burgle, 1, 1) end; play(); local h = V.Street.get().h; if h and not h.over then V.screen = "burgle"; draw(); for _ = 1, 4 do if h.over or h.met then break end; call(V.Street.search, true); draw() end; if h.met then call(V.Street.awake, 1) end; if not h.over then call(V.Street.out) end; h.over = true; count("дом вскрыт") end end end,
  gang = function() job(1); if not Law.legalCase then call(V.Street.mug); for _ = 1, 3 do if V.screen == "mug" then draw(); call(V.Street.answer, R(4)) end end; if V.Street.get().m then V.Street.get().m = nil end; if not V.Under.org then call(V.Under.joinOrganization, cid()) end; if V.elapsed % 28 < 7 and V.Street.get().turf then call(V.Street.fight, R(2)) end; play() end end,
  killer = function() job(1); if V.elapsed > 700 and not Law.legalCase and V.elapsed % 182 < 7 then call(Law.openCase, cid(), "Убийство", 200, 60, 5); Law.legalCase.kills = R(1, 3); count("убийство") end end,
  mayor = function() study(); if Pol.mayorCid == 0 then job(1); if (p.edu or 1) >= 2 and not Law.legalCase then call(Pol.giveSpeech, cid()); if p.cash > 100 then call(Pol.runCampaignAds, cid()) end; if Pol.getFame(cid()) >= 45 and call(Pol.runForMayor, cid()) then count("мэр") end end
    else if V.elapsed % 60 < 7 then call(Pol.mayorDecree, Pol.mayorCid, R(1, 4)) end; if p.cash > 5000 then call(V.Purse.give, Pol.mayorCid, ({ "care", "edu", "clean", "poor", "town" })[R(5)], math.floor(p.cash * 0.2)) end end end,
  army = function() if not Jobs.current then local ok; for _, v in ipairs(Jobs.listVacancies(cid(), nil, true)) do if v.roleId == 116 and call(Jobs.apply, v) then ok = true; count("в армию"); break end end; if not ok then job(1) end end; if V.elapsed % 200 < 7 and R(3) == 1 and not V.Army.war() then call(V.Events.spawn, "war", cid()) end end,
  ring = function() job(1); if (p.health or 0) > 60 then local k = R(3); if call(V.Ring.start, k, 0) then count("бой"); for _ = 1, 20 do local f = V.Ring.get().f; if not f or f.over then break end; draw(); call(V.Ring.act, ({ 2, 4, 1, 3 })[f.tl] or R(4)) end; V.Ring.get().f = nil end end end,
  none = function() local o = V.Gigs.offers(cid()); if o[1] then call(V.Gigs.take, o[R(#o)][1]); play() end end,
  road = function() if V.elapsed % 120 < 7 then local l = {}; for id, t in ipairs(W.Cities()) do if not t.ghost and id ~= cid() then l[#l + 1] = id end end; local to = l[R(#l)]; if cid() then local tk = call(V.Transit.listTickets, cid(), to); if tk and tk[1] and call(V.Transit.buyTicket, tk[1]) then count("поездка") end; for _ = 1, 40 do if not V.Way or not V.Way.film then break end; call(V.Way.tick) end end; if not cid() then go(to) end end; job(1) end,
}
DO.grab = function()
  DO.mayor(); local c = Pol.mayorCid
  if c > 0 and V.elapsed % 91 < 7 then local _, t = Pol.ensureCityGov(c); call(V.Purse.steal, c, math.floor(t * ({ 0.02, 0.1, 0.6 })[R(3)])); count("кража казны"); if V.Mayor.took > 500000 then local hv = V.Purse.havens(c); if hv[1] then go(c); V.hour = 8; call(V.Purse.flee, c, R(3), hv[1]); count("побег") end end end
end
DO.family = function() job(1); if cid() then local l = V.Social.townPeople(cid()); local q = l[1 + (V.elapsed // 7) % math.max(1, #l)]; if q then V.Know.addContact(q.name, q.role, cid(), 25).trust = 70; q.trust = 70; if not Fam.p and Fam.canCourt(q) and (q.f and true or false) ~= (p.sex == 2) then call(Fam.court, q) end end; if Fam.p then Fam.p.love = math.min(100, Fam.p.love + 3); if Fam.p.st == 1 and Fam.p.love >= 60 and Fam.p.cid == cid() and p.housing ~= 'none' and not (Items.lease and Items.lease.kind == 'dorm') then Fam.p.st = 2; count('вместе') end; if Fam.together() and #Fam.kids < 3 then Fam.want = true end end end end
local function roundtrip() -- what is written must come back the same
  V.screen = "place"; if not call(V.Store.saveSlot, 2, true) then bug("not saved " .. tostring(V.err)); return end
  local a = {}; for _, n in ipairs(App.order) do local m = App.mods[n]; if m.extra then a[n] = V.packT(m.extra()) end end
  local cash, hp = p.cash, p.health
  if not call(V.Store.loadSlot, 2) then bug("not loaded " .. tostring(V.err)); return end
  p = V.person; if math.abs(p.cash - cash) > 1 then bug("cash after load " .. cash .. " -> " .. p.cash) end
  for n, s in pairs(a) do local t = V.packT(App.mods[n].extra()); if t ~= s then bug("save differs: " .. n) end end
end
local SKIP = { front = 1, hands = 1, confirm = 1, start = 1, new = 1, pick = 1, creator = 1, letter = 1, face = 1, origin = 1, code = 1, slots = 1, roster = 1, import11 = 1, bio_end = 1, heir = 1, menu = 1, run = 1, way = 1, burgle = 1, fight = 1, mug = 1, escape = 1, keys = 1, diagnostics = 1, bio = 1 }
local LIST = {}; for k in pairs(App.screens) do if not SKIP[k] then LIST[#LIST + 1] = k end end; table.sort(LIST)
local function look(all) for _, s in ipairs(LIST) do if all or R(12) == 1 then for f = 1, all and 3 or 1 do V.screen, V.filter, V.page, V.err = s, f, 1, nil; draw() end end end end
local function poke(n) V.screen, V.filter, V.page = LIST[R(#LIST)], R(3), 1
  for _ = 1, n do draw(); local s = V.screen; if V.hitCount == 0 then break end; V.err = nil; press(R(V.hitCount)); if not V.inGame or not V.person.alive then break end; if V.dlg and R(2) == 1 then V.dialogAnswer(R(3) > 1); settle() end; play(); if SKIP[V.screen] then V.screen = "place"; V.dlg = nil end end
  V.Runs.cur = nil; if V.Way then V.Way.cur = nil; V.Way.film = nil end; if V.Ring.get().f then V.Ring.get().f = nil end; if not cid() then go(big()) end; p = V.person
end

V.setRu(N % 5 ~= 0); V.draft = tostring(1000 + N * 131 + SEED); V.pending, V.nn, V.nd, V.start, V.originPick, V.mode = w[3], 2 + N % 3, 5, w[2], w[4], 1 + N % 4
Hero.reroll(); V.candidate.age = 18 + N % 8; call(App.mods.ui_shell.createLife); p = V.person
if w[5] ~= "none" and cid() ~= big() and w[4] == 1 then go(big()) end
local base = cid() or big()
local startY, start, rich, years, weeks, jail0 = V.year, p.age, p.cash, {}, 0, nil
local born = p.birthY
while p.alive and weeks < 52 * 85 do
  weeks = weeks + 1; local y0 = V.year; V.err = nil
  answer(); if not p.alive then break end
  local inside = (Law.prisonDays or 0) > 0
  if inside then stat.jail = stat.jail + 7; if not jail0 then jail0 = true; stat.terms = stat.terms + 1 end
    if V.Prison.kill and R(20) == 1 then call(V.Code.appeal, p.cash > 5000) elseif weeks % 26 == 0 then call(V.Code.beg) end
  else jail0 = nil
    if V.Trip.cur then if V.elapsed >= V.Trip.cur.e then V.hour = 8; call(V.Trip.back); count("командировка") end
    elseif cid() ~= base and not (w[5] == "road" or V.Runs.cur) then if not cid() or R(2) == 1 or p.cash > 20 then if V.hero ~= W.cityHex(base) then go(base) end else base = cid() end end
    if not cid() then go(base) end
    V.hour, V.minute = 8, 0; care(); if p.alive then V.hour = 8; DO[w[5]]() end; answer()
    if w[6] and p.alive then poke(w[6]) end
  end
  if p.alive then answer() end
  if p.alive then local e0 = V.elapsed; V.screen = "place"; V.hour = 8; V.Week.remainingDays = 0; V.Week.acc = nil
    for _ = 1, 20 do call(Week.advanceTurn, math.max(1, 7 - (V.elapsed - e0))); p = V.person; if p.alive then answer() end; if not p.alive or V.elapsed - e0 >= 7 then break end end
    if p.alive and V.elapsed == e0 then bug("time stands still on " .. tostring(V.screen)) ; V.Army.f = nil; Week.passNight() end
  end
  if os.getenv("WEEK") and weeks > tonumber(os.getenv("FROM") or 0) then local l = Week.lastReport or {}; io.stderr:write(string.format("w%d $%d en %d sat %d hp %d stress %d ill %d debt %d %s%s%s plan %s job %s %s | %s\n", weeks, p.cash, p.energy, p.satiety, p.health, p.stress or 0, p.illness or 0, p.rentDebt or 0, Items.lease and "room" or "", p.inj and " inj:" .. p.inj.k or "", p.ail and #p.ail > 0 and " ail:" .. p.ail[1].k .. p.ail[1].s or "", tostring(Week.foodPlan), Jobs.current and Jobs.current.posTitle or "-", Jobs.current and Jobs.current.weeklyPay or "", tostring(l.stopReason or ""))) end
  if p.cash ~= p.cash or p.cash < 0 then bug("cash " .. tostring(p.cash)) end
  if p.cash > rich then rich = p.cash end
  if p.alive and V.year ~= y0 then
    years[#years + 1] = string.format("%d:%d", V.year, p.cash); if os.getenv("TRACE") then io.stderr:write("noEv " .. tostring(V.noEvents) .. " risk " .. string.format("%.1f ", Body.ageRisk(p))); io.stderr:write(string.format("%d age %d cash %d hp %d stress %d job %s firms %d fame %d\n", V.year, Hero.age(p), p.cash, p.health, p.stress or 0, Jobs.current and Jobs.current.posTitle or "-", #Biz.firms, Pol.getFame(cid()))) end
    look((V.year - startY) % 10 == 1); if (V.year - startY) % 3 == 0 then roundtrip() end
  end
end
p = V.person
if not p.alive then V.screen = "bio_end"; local s = draw(); if not s:find("%S") then bug("empty end") end end
local ev = {}; for k, n in pairs(how) do ev[#ev + 1] = k .. " " .. n end; table.sort(ev)
local av = {}; for i = 1, #years, math.max(1, #years // 6) do av[#av + 1] = years[i] end
print(string.format("%2d %s | %d-%d, age %d | %s | cash %d, max %d | jobs %d, pages %d, prison %d times %.1f y | kids %d, homes %d, firms %d, edu %d | %s | %s",
  N, w[1], startY, V.year, Hero.age(p), p.alive and "ALIVE" or Law.epitaph(), p.cash, rich, stat.jobs, stat.scenes, stat.terms, stat.jail / 365, #Fam.kids, #Items.allProps(), #Biz.firms, p.edu or 1, table.concat(ev, ", "), table.concat(av, " ")))
-- what these lives have found once: a sum with "%" broke the page after a business trip; with world events off nobody grew old
local said = Scene.say(Scene.defs.trip_end.x, { c = base, m = "+12% {n} %1" }); if not said:find("+12%", 1, true) then bug("percent lost: " .. said) end
p.alive, p.birthY, V.noEvents, p.ail, p.inj = true, V.year - 100, true, nil, nil
for _ = 1, 5000 do if not p.alive then break end; App.mods.body.week_end(p, {}) end; if p.alive then bug("nobody dies of old age") end
for _, b in ipairs(bugs) do print("   ! " .. b) end
if #bugs > 0 then os.exit(1) end
