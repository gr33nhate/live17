-- tests/v41_law.lua: real prices of business, loans on a pledge, the criminal code, the trial, appeal, pardon, life and death
_G.__TEST = true
local BUNDLE = os.getenv("LIFE17_BUNDLE") or "build/index-full.lua"
local texts, cmds, timers = {}, 0, {}
local WIDTHS = dofile("tools/font_widths.lua")
local function font(n, b) return { measure = function(_, s) local w = 0; for _, c in utf8.codes(tostring(s)) do w = w + (WIDTHS[b][c] or 600) end; return math.ceil(w * n / 1000) end } end
local G = setmetatable({}, { __index = function(_, k) return function(_, x, y, s)
  cmds = cmds + 1
  if k == "text" then s = tostring(s); texts[#texts + 1] = s; assert(not s:find("nil", 1, true) and not s:find("[\1-\8\14-\31\127{}]") and not s:find("%d%.%d%d%d%d%d"), "raw text: " .. s)
  elseif k == "polyline" then assert(type(x) == "table" and #x % 2 == 0 and #x >= 4 and #x <= 122, "bad line") end
end end })
local disk = {}
_G.ctx = { storage = { read = function(_, k) return disk[k] end, write = function(_, k, v) disk[k] = v; return true end, remove = function(_, k) disk[k] = nil; return true end },
  fonts = { size = function(_, n) return font(n, 1) end, bold = function(_, n) return font(n, 2) end, small = font(20, 1) },
  device = { battery = function() return { percent = 90 } end }, invalidate = function() end }
dofile(BUNDLE); on_load(ctx)
local V = App.V; local W, H, Scene = V.World, V.Hands, V.Scene
local top = 0
local function draw()
  texts, cmds = {}, 0; on_draw(ctx, G); local s = table.concat(texts, "\n")
  assert(not s:find("Ошибка экрана") and not s:find("Screen error"), s); assert(cmds <= 980, V.screen .. " " .. (H.cur and H.cur.k or "") .. " costs " .. cmds); top = math.max(top, cmds)
  for i = 1, V.hitCount do local h = V.hits[i]; assert(h[2] + h[4] <= 800 and h[1] >= 0 and h[1] + h[3] <= 481, V.screen .. " off the edge: " .. tostring(h[6])) end
  return s
end
local function life(seed, year, size)
  V.draft = tostring(seed); V.pending, V.nn, V.nd, V.start, V.originPick = size or 2, 2, 7, year or 1934, 1
  V.Hero.reroll(); App.mods.ui_shell.createLife(); V.Story.s, V.Story.pending = nil, false; V.noEvents = true; Scene.q = {}; V.Events.pending = nil
  V.person.cash = 800; return V.person
end
local function fit() local p = V.person; p.energy, p.health, p.satiety, p.stress, p.illness, p.inj, p.alive = 100, 100, 100, 0, 0, nil, true; V.hour, V.minute, V.err = 8, 0, nil; p.cash = math.max(p.cash, 300) end
local function save() assert(V.Store.saveSlot(2, true)); assert(V.Store.loadSlot(2)); V.noEvents = true end
local function rules(k) V.Rules.seen[k] = nil; draw(); assert(V.Rules.PAGE[k]); V.Rules.seen[k] = 1; V.Rules.over = k; draw(); V.Rules.over = nil end

local Biz, Law, C, Pr = V.Biz, V.EduLaw, V.Code, V.Prison
local function big() local c; for i, t in ipairs(W.Cities()) do if not t.ghost and (not c or t.d.pop > W.Cities()[c].d.pop) then c = i end end; return c end
local function go(c) V.hero = W.cityHex(c); V.Transit.syncHere(); V.Items.syncHousing() end
local function day() V.elapsed = V.elapsed + 1; App.mods.edu_law.day_step(V.person, {}); if V.person.alive then App.mods.prison.day_step(V.person) end end

-- 1. sums
for n, s in pairs({ [0] = "$0", [5596] = "$5 596", [50500] = "$50.5k", [5500000] = "$5.5M", [999999] = "$999.9k", [1250000000] = "$1.2B", [-50500] = "-$50.5k", [10000] = "$10k" }) do assert(V.money(n) == s, n .. " is " .. V.money(n)) end
print("[1] short sums OK")

-- 2. a worker does not save a plant in a season, yet a business pays for itself in years, not weeks or centuries
do
  local p = life(5, 1955, 3); local c = big(); go(c); local t = W.Cities()[c]; local wage = V.Civic.meanWeeklyWage(t)
  local realS, realC = W.S, W.C; W.S = function() return c end; W.C = function() return t.country end
  for _, q in ipairs({ { 1, 0, 2, 26 }, { 2, 0, 60, 2000 }, { 3, 0, 100, 2000 }, { 4, 2, 1500, 4000 }, { 5, 2, 15000, 40000 }, { 9, 2, 5000, 20000 } }) do
    local d = Biz.FORMATS[q[1]]; assert(d[4] / wage >= q[3] and d[4] / wage <= q[4], d[3] .. " costs " .. d[4] / wage .. " weeks of pay")
    local sum = 0
    for run = 1, 6 do
      Biz.firms = {}; p.cash = 1e8; p.traits = {}
      local ok, f = Biz.openNew(c, q[1], Biz.start(q[1]) * 3, nil, false, 1); assert(ok, f)
      if q[2] > 0 then Biz.hireManager(f, Biz.listManagerCandidates(c, f)[q[2]]) end
      f.workers = math.max(0, Biz.optimalStaff(f) - (q[2] == 0 and 1 or 0)); f.supplyMode = 1
      for _ = 1, 52 do V.elapsed = V.elapsed + 7; local u = Biz.effectiveSupplyCosts(f); local n = math.min(Biz.weekNeed(f) - f.stock, math.floor(math.max(0, f.cash) / u)); if q[2] == 0 and n > 0 then Biz.buyBatch(f, n) end; sum = sum + Biz.stepFirmWeek(f); Biz.pendingEvent = nil end
      assert(f.cash == math.floor(f.cash), "cents in the till")
    end
    local pay = sum / 312; print(("    %-18s $%d, a week %.0f, pays back in %.0f weeks"):format(d[3], d[4], pay, d[4] / pay))
    assert(pay > 0 and d[4] / pay < 320 and (q[1] == 1 or d[4] / pay > 24), d[3] .. " payback")
    assert(Biz.liquidationValue(Biz.firms[1]) - Biz.firms[1].cash < d[4], "sold dearer than bought")
  end
  W.S, W.C = realS, realC
  -- on credit: two fifths of one's own, and the bank takes the pledge
  Biz.firms = {}; Law.loans = {}; local cost = Biz.FORMATS[4][4] + Biz.start(4); p.cash = math.ceil(cost * 0.4); p.traits = {}
  V.open("business", 2); draw(); Biz.credit(cost, "x", function() return Biz.openNew(c, 4, Biz.start(4), nil, false, 1) end); draw()
  assert(Law.buyOnCredit(cost, function() return Biz.openNew(c, 4, Biz.start(4), nil, false, 1) end)); assert(p.cash == 0 and #Biz.firms == 1 and #Law.loans == 1)
  V.open("bank", 1); draw(); save(); p = V.person; assert(Law.loans[1].kind == "biz" and not Law.finance(5000))
  for _ = 1, 60 do p.cash = 0; V.EduLaw.legalCase = nil; day(); p.health = 90 end; assert(#V.Biz.firms == 0, "the bank forgot the pledge")
  p.traits.record = true; Law.loans = {}; assert(not Law.finance(5000)); p.traits = {}
  for k = 1, 9 do p.cash = 1e8; Biz.firms = {}; local ok = Biz.openNew(c, k, Biz.start(k), nil, false, 1); assert(ok); V.open("business", 1); draw(); V.screen = "biz_cash"; draw(); V.screen = "biz_mgr"; draw() end
end
print("[2] business prices and loans OK")

-- 3. the code: the sentence follows the crime and the sum; every country has its own
do
  local p = life(6, 1950, 3); local c = big(); go(c); local co = W.Cities()[c].country
  local a, b, d = C.term(c, 300), C.term(c, 20000), C.term(c, 2000000); assert(a < b and b < d and a >= 45 and d > 20 * 365, a .. " " .. b .. " " .. d)
  local dead, alive, life_ = 0, 0, 0
  for y = 1900, 2010, 10 do V.year = y; for k = 1, 40 do local l = C.law(k); if l.death then dead = dead + 1 else alive = alive + 1 end; if l.life then life_ = life_ + 1 end end end
  V.year = 1900; local n0 = 0; for k = 1, 60 do n0 = n0 + (C.law(k).death and 1 or 0) end; V.year = 2005; local n1 = 0; for k = 1, 60 do n1 = n1 + (C.law(k).death and 1 or 0) end
  assert(n0 > 45 and n1 < 35 and n1 > 3, n0 .. " then " .. n1); V.year = 1950
  local st = { acquit = 0, fine = 0, term = 0, life = 0, death = 0, cond = 0 }; local real = C.law
  for h = 1, 3 do for death = 0, 1 do
    C.law = function() return { harsh = h, death = death == 1, life = h > 1, top = 25, k = ({ 0.7, 1, 1.4 })[h], board = 18 } end
    for _, q in ipairs({ { "Кража", 14 }, { "Грабёж", 20 }, { "Убийство", 60 }, { "Казнокрадство", 4000, 1 } }) do for r = 1, 25 do
      Law.prisonDays, Law.legalCase, Pr.terms, Pr.kind, Pr.kill, p.probation, p.traits = 0, nil, 0, nil, nil, nil, {}; Scene.q = {}; go(c); p.cash = 300; p.alive = true
      V.setRu(r % 2 == 1); local name = V.ru and q[1] or ({ ["Кража"] = "Theft", ["Грабёж"] = "Robbery", ["Убийство"] = "Murder", ["Казнокрадство"] = "Embezzlement" })[q[1]]
      local lc = Law.openCase(c, name, 100, q[2], 3); lc.grand = q[3]; lc.hasLawyer = r % 3 == 0; if r % 4 == 0 then lc.plea = "guilty" end
      if r <= 2 then V.screen = "law"; V.page = 3; V.open("law", 1); draw(); V.screen = "law_code"; draw(); assert(V.screen == "law_code") end
      local lo, hi, top = C.range(lc); assert(lo <= hi and hi <= 25 * 365)
      C.verdict(p, {})
      if Pr.kind == "death" then st.death = st.death + 1; assert(death == 1 and top == "death", "death without a law"); assert(Pr.kill > V.elapsed + 60)
      elseif Pr.kind == "life" then st.life = st.life + 1; assert(h > 1)
      elseif Law.prisonDays > 0 then st.term = st.term + 1; assert(Law.prisonDays <= 25 * 365); if q[1] == "Убийство" then assert(Law.prisonDays > 4 * 365, "murder for " .. Law.prisonDays) end
      elseif p.probation then st.cond = st.cond + 1 else st.fine = st.fine + 1 end
      if Law.prisonDays > 0 and r <= 3 then V.screen = "scene"; draw(); Scene.q = {}; V.screen = "prison"; draw(); V.screen = "plea"; draw(); assert(V.screen == "plea") end
    end end
  end end
  C.law = real; V.setRu(true)
  for k, n in pairs(st) do print("    " .. k .. " " .. n) end
  assert(st.death > 10 and st.life > 10 and st.term > 100 and st.fine > 5)
end
print("[3] the code and the verdicts OK")

-- 4. after the sentence: appeal, petition, amnesty, years that pass, the gallows
do
  local p = life(7, 1950, 3); local c = big(); go(c)
  local function sit(d, kind) Scene.q = {}; p.alive = true; p.health = 100; C.jail(p, d, kind, { charge = "Убийство", kills = 1, country = W.Cities()[c].country }); Scene.q = {} end
  local won, n = 0, 0
  for _ = 1, 60 do sit(99999, "death"); p.cash = 1e7; assert(C.appeal(true)); n = n + 1; if Pr.kind ~= "death" then won = won + 1; assert(not Pr.kill) end; assert(not C.appeal()) end
  assert(won > 12 and won < 58, "appeals " .. won)
  local freed = 0; for _ = 1, 200 do sit(3000); Pr.beg = nil; assert(C.beg()); assert(not C.beg()); if Law.prisonDays <= 1500 then freed = freed + 1 end end; assert(freed > 2 and freed < 120, freed)
  sit(1000); assert(not Pr.parole()); Pr.served = 600; assert(Pr.parole())
  sit(99999, "life"); local t0 = V.elapsed; for _ = 1, 800 do day(); Scene.q = {}; V.err = nil; p.health = 100; if Pr.kind ~= "life" then break end end; assert(Pr.kind ~= "life" or Law.prisonDays == 99999 or Law.prisonDays == 99998, "life ran out: " .. Law.prisonDays)
  sit(99999, "death"); save(); p = V.person; assert(Pr.kind == "death" and Pr.kill, "the gallows were forgotten by the save")
  local gone, spared = 0, 0
  for k = 1, 12 do sit(99999, "death"); Law.bioSaved = false; for _ = 1, 170 do day(); p.health = p.alive and 100 or 0; Scene.q = {}; if not p.alive or Pr.kind ~= "death" then break end end
    if not p.alive then gone = gone + 1; assert(p.deathCause == "verdict" and V.screen == "bio_end"); local s = draw(); assert(s:find("Казн"), "no word about the verdict") else spared = spared + 1 end end
  print("    executed " .. gone .. ", spared at dawn " .. spared); assert(gone >= 8)
  -- escape from the row: the old crime goes along
  p.alive = true; p.health = 100; sit(99999, "death"); Pr.escaped(true); assert(Law.prisonDays == 0 and Law.legalCase.kills == 1 and not Pr.kind and Law.legalCase.prisonDays > 9000)
  -- abroad a case grows old, murder never does
  local here = W.Cities()[c].country; local other; for i, t in ipairs(W.Cities()) do if not t.ghost and t.country ~= here then other = i end end
  if other then go(other); for _, kills in ipairs({ 0, 1 }) do Law.legalCase = nil; local lc = Law.openCase(c, "Кража", 50, 100, 3); if kills == 1 then lc.kills = 1 end
    V.elapsed = V.elapsed + 40; Law.hearing(p, {}); assert(lc.absent); V.elapsed = V.elapsed + 6000; Law.hearing(p, {}); assert((Law.legalCase == nil) == (kills == 0)) end end
end
print("[4] appeals, pardons, life and death OK")

-- 5. the day in court is a scene with a choice, and an old save grows up
do
  local p = life(8, 1950, 3); local c = big(); go(c); V.noEvents = false; Law.legalCase = nil; p.traits = {}; Pr.terms = 0
  local lc = Law.openCase(c, "Грабёж", 50, 20, 1); Scene.q = {}; V.elapsed = V.elapsed + 2; Law.hearing(p, {}); assert(Scene.q[1] and Scene.q[1].k == "law_day" and Law.legalCase); V.screen = "scene"; draw()
  local a = C.range(lc); assert(Scene.choose(2)); draw(); assert(C.range(lc) < a and Law.mercy(lc) == 0); Scene.q = {}; Law.hearing(p, {}); assert(not Law.legalCase)
  Law.prisonDays = 0; Pr.kind = nil; V.noEvents = true; go(c); p.cash = 1e7; Biz.firms = {}; assert(Biz.openNew(c, 5, 900, nil, false, 1)); local f = Biz.firms[1]
  f.workers, f.cash, f.stock, f.rent, f.reserve = 5, 1000, 50, 160, 120; local x = App.mods.business.extra(); x.z = nil; App.mods.business.setExtra(x)
  assert(f.workers == 200 and f.cash == 40000 and f.stock == 2000 and f.rent == 6400, "an old plant stayed a toy"); save(); assert(V.Biz.firms[1].workers == 200)
  local H = V.Hands; for n = 1, #H.CASES do local q = H.CASES[n]; assert(#q[6] == 5 and #q[6][2] == 4 and #q[7][2] == 4 and #q[8] == 4, n) end; assert(#H.CASES == 6)
end
print("[5] the court day and old saves OK")

-- 6. clothes are worn, not carried
do
  local p = life(9, 1950, 3); local c = big(); go(c); local I = V.Items; p.bagType = 0; I.bag, I.on, I.off = {}, {}, {}
  local w0, v0 = V.Hero.curWeight(p), V.Hero.curVolume(p); local st = V.Store.swapActiveTown(c); local hat, pan, boots, watch
  for id, s in pairs(I.SLOT) do st.stock[id] = 5; local n = V.L(I.def(id)[2], I.def(id)[3]); if n == "Модная шляпа" then hat = id elseif n == "Белая панама" then pan = id elseif n == "Крепкие сапоги" then boots = id elseif n == "Наручные часы" then watch = id end end
  assert(hat and pan and boots and watch); p.cash = 1000; for _, id in ipairs({ 17, boots, watch, hat, 4 }) do V.err = nil; assert(I.buy(c, id), id); assert(V.err and I.worn(id), "not put on " .. id) end
  assert(V.Hero.curWeight(p) == w0 and V.Hero.curVolume(p) == v0, "a coat in the bag"); assert(I.hasItem(17) and V.Goods.bonus("charm") > 0)
  p.bagType = 3; I.bag[pan] = 1; I.tidy(); assert(I.worn(hat) and not I.worn(pan)); assert(V.Hero.curVolume(p) > v0); assert(I.dress(hat) ~= false and not I.worn(hat)); I.bag[pan] = 1; p.bagType = 3
  assert(I.dress(pan)); assert(I.worn(pan) and not I.worn(hat)); save(); p = V.person; assert(I.worn(pan) and not I.worn(hat) and I.worn(17)); V.open("hero", 3); local s = draw(); assert(s:find("На вас", 1, true))
  V.screen = "shop"; for k = 1, 8 do V.Goods.d = k; draw() end
  assert(I.sell(c, 17)); I.tidy(); assert(not I.worn(17) and not I.hasItem(17)); V.setRu(false); V.open("hero", 3); draw(); V.setRu(true)
end
print("[6] clothes OK")
