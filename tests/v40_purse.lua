-- tests/v40_purse.lua: 3.3.1 - the town budget adds up, any sum from the treasury, flight abroad, gifts, the price of land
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

local P, Pol, M, Town, Law = V.Purse, V.Politics, V.Mayor, V.Town, V.EduLaw
local function town() for c, t in ipairs(W.Cities()) do if not t.ghost and (t.class or 1) >= 2 then V.hero = W.cityHex(c); V.sel, V.center = V.hero, V.hero; V.Items.onHexEnter(V.hero); V.Transit.syncHere(); return c, t end end end
local function rule(seed, year) local p = life(seed, year, 3); fit(); local c, t = town(); Pol.ensureCityGov(c); Pol.mayorCid, Pol.termWeeksLeft, Pol.approval[c] = c, 40, 70; p.homeCid = c; return p, c, t end
local function tap(label) draw(); for k = V.hitCount, 1, -1 do if V.hits[k][6] == label then V.hits[k][5](); return true end end; error("no button " .. label) end

-- 1. the budget follows from wages: the sums agree with each other in every town and year
do
  local lo, hi = 9, 0
  for _, y in ipairs({ 1850, 1912, 1955, 2004 }) do for s = 1, 3 do
    life(s, y, 3)
    for c, t in ipairs(W.Cities()) do if not t.ghost then
      local f = Pol.flow(c); local rev, spend, net = Pol.cityBudgetNumbers(c)
      assert(rev > 300 and rev == rev and rev < 2 ^ 31)
      local part = rev / f.pay; lo, hi = math.min(lo, part), math.max(hi, part); assert(t.pop < 1500 or part > 0.06 and part < 0.14, "town takes " .. part)
      assert(net > -rev * 0.25, "a town goes broke by itself")
      for _, ln in ipairs(M.LINES) do local sum, all = M.cost(c, ln), 0; for k in ipairs(P.STAFF[ln[1]]) do local n, pay, x = P.staff(c, ln[1], k); all = all + x; if n and n > 5 then assert(math.abs(n * pay - x) <= pay, "people times wage") ; assert(pay <= f.wage * 2.3) end end; assert(math.abs(all - sum) <= 4, ln[1]) end
      local i = Town.site(c); if i then local h = V.Works.usual(c, V.Works.plan(c, i, "build", "3", "city")); assert(h > rev * 1.5 and h < rev * 12, "hospital " .. h .. " against " .. rev) end
    end end
  end end
  print(("[1] budget: towns take %.1f%% to %.1f%% of wages"):format(lo * 100, hi * 100))
end

-- 2. land: the nearer the Town Hall, the dearer; the edge stays within reach
do
  life(4, 1955, 3); local c = town(); local best, far = 0, 1e9
  for i = 1, Town.plan(c).n do local n = Town.land(c, i); assert(n > 10); best = math.max(best, n); far = math.min(far, n) end
  assert(best > far * 10 and far < 300, best .. " and " .. far); print(("[2] land: %.0f at the hall, %.0f at the edge"):format(best, far))
end

-- 3. any sum: typed on the pad, taken, found by auditors, taken back by the court
do
  local p, c = rule(5, 1955); local _, tr = Pol.ensureCityGov(c); assert(tr > 20000, tr)
  P.go("steal"); for _, q in ipairs({ "1", "2", "00" }) do tap(q) end; assert(P.sum == 1200); V.lang = V.lang
  for _ = 1, 8 do tap("9") end; assert(P.sum == tr, "more than the treasury holds"); P.sum = 1200; draw()
  local cash = p.cash; assert(P.steal(c, 1200)); assert(p.cash == cash + 1200 and Pol.treasury[c] == tr - 1200 and M.susp < 20); draw()
  assert(not P.steal(c, tr)); assert(P.steal(c, Pol.treasury[c])); assert(Pol.treasury[c] == 0 and M.took == tr and M.susp == 100); draw()
  save(); p = V.person; assert(M.took == tr and Pol.treasury[c] == 0)
  local n = 0; while not Law.legalCase and n < 60 do n = n + 1; Pol.approval[c], Pol.treasury[c] = 70, 1000; V.elapsed = V.elapsed + 7; M.week(p, c, {}) end
  assert(Law.legalCase, "nobody noticed an empty safe"); local had = p.cash; Law.prisonDays = 60; V.Prison.enter(60); assert(p.cash < had - tr * 0.9, "the court left the money"); Law.prisonDays = 0; Law.legalCase = nil
  local quiet, loud = P.noise(1e5, 1e3), P.noise(1e5, 5e4); assert(quiet < 15 and loud > 60)
  -- small thefts every week do not last for ever
  local long = 0; for s = 1, 12 do p, c = rule(20 + s, 1955); local w = 0; while Pol.mayorCid == c and not Law.legalCase and w < 200 do w = w + 1; V.elapsed = V.elapsed + 7; Pol.approval[c], Pol.treasury[c] = 70, 200000; P.steal(c, 3000); M.week(p, c, {}) end; long = long + w end
  assert(long / 12 < 40, "theft is safe: " .. long / 12); print(("[3] theft: whole safe found in %d w, a little every week lasts %.0f w"):format(n, long / 12))
end

-- 4. flight
do
  local got, lost = 0, 0
  for s = 1, 24 do
    local p, c = rule(30 + s % 4, 1955); Pol.treasury[c] = 80000; P.steal(c, 60000); if s % 2 == 0 then M.susp = 10 end
    local h = P.havens(c); if #h > 0 then
      P.go("flee"); draw(); for k = 1, 3 do P.way = k; draw() end
      local k = s % 3 + 1; assert(P.flee(c, k, h[1]), V.err); assert(Pol.mayorCid == 0)
      if W.S(V.hero) == h[1] then got = got + 1; assert(p.cash > 49000 and Law.legalCase and Law.legalCase.country == W.Cities()[c].country); draw()
        V.noEvents = false; V.elapsed = V.elapsed + 70; V.Events.pending = nil; App.mods.purse.week_end(p); assert(Scene.q[1] and Scene.q[1].k == "p_hunt"); V.screen = "scene"; draw(); assert(Scene.choose(s % 3 + 1)); draw(); Scene.q = {}; V.noEvents = true; save()
      else lost = lost + 1; assert(p.cash < 20000 and Law.legalCase); V.screen = "place"; draw() end
    end
  end
  assert(got > 3 and lost > 1, got .. " / " .. lost); print("[4] flight: away " .. got .. ", caught " .. lost)
end

-- 5. gifts: a hundred or ten thousand; ten small ones are worth one big one; no office needed
do
  local p, c = rule(6, 1955); Pol.mayorCid = 0; p.cash = 200000; Pol.fame[c] = 0
  V.screen = "politics"; draw(); P.go("gift"); for k = 1, 5 do V.filter = k; P.sum = 500; draw() end
  V.filter = 1; local tr = Pol.treasury[c]; tap("1"); tap("00"); P.sum = 100; assert(P.give(c, "town", 100)); assert(Pol.treasury[c] == tr + 100); local a = Pol.getFame(c); assert(a >= 1 and a <= 8, a)
  for _, k in ipairs({ "care", "edu", "clean", "poor" }) do assert(P.give(c, k, 10000), V.err); draw() end
  assert(Pol.getFame(c) > a + 10 and P.rank(c)); local care = Pol.acts[c].care; assert(care and care[1] >= 1 and care[2] >= 1)
  save(); p = V.person; assert(P.given(c) == 40100, P.given(c)); draw()
  Pol.fame[c] = 0; S0 = P.given(c); for _ = 1, 50 do P.give(c, "town", 20) end; assert(Pol.getFame(c) <= 52); assert(not P.give(c, "town", 1e9) and not P.give(c, "town", 0))
  print("[5] gifts OK, fame of $100: " .. a)
end

-- 6. screens of the budget, the loan, the scenes; a treasury from an old save grows to the new scale once
do
  local p, c, t = rule(7, 1955)
  V.screen = "mayor_office"; for f = 1, 4 do V.filter = f; draw() end
  for _, ln in ipairs(M.LINES) do P.go("line", ln[1]); draw() end; P.go("flow"); draw(); V.Town.cid = c; V.open("town_sum", 3); draw()
  for k in pairs(Scene.defs) do if k:match("^m_") then for i = 1, 3 do if Scene.defs[k].o[i] then Scene.q = {}; V.noEvents = false; Scene.push(k, { c = c }); V.screen = "scene"; draw(); Scene.choose(i); draw(); V.noEvents = true end end end end; Scene.q = {}
  for k in pairs(V.Great.WORK) do if V.Great.fits(c, k) then local w = V.Great.start(c, k); P.go("great", w); draw(); p.cash = 5000; P.sum = 5000; assert(V.Great.give(w, 5000)); break end end
  local raw = Pol.pack(); local old = raw:gsub("|2$", ""); local n = Pol.treasury[c]
  Pol.unpack(raw); Pol.ensureCityGov(c); assert(Pol.treasury[c] == n)
  old = old:gsub(c .. ":" .. n .. "([,|])", c .. ":900%1"); Pol.unpack(old); local _, tr = Pol.ensureCityGov(c); assert(tr > 20000 and tr < Pol.base(c) * 12, tr); Pol.unpack(Pol.pack()); local _, t2 = Pol.ensureCityGov(c); assert(t2 == tr, "scaled twice")
  print("[6] screens, old treasury $900 -> $" .. tr)
end
-- 7. every help page ends above its buttons
do
  life(3, 1955, 2); local w = V.wrap; local low = 0; V.wrap = function(...) local y = w(...); low = y; return y end
  V.screen = "help"; V.Guide.topic = nil; draw(); local n = 0
  for k = 2, 40 do V.Guide.topic = k; low = 0; if not pcall(draw) or low == 0 then break end; n = k; assert(low <= 626, "help page " .. k .. " runs to " .. low); if V.Guide.topic ~= k then break end end
  V.wrap, V.Guide.topic = w, nil; assert(n >= 19, n); print("[7] help pages fit: " .. n)
end
print("v40 OK, most commands on a screen: " .. top)
