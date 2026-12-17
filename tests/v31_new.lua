-- 3.1: prisons, the musician, new trades, houses, the street, disasters, great works, facts: rules, screens, saves
_G.__TEST = true
local BUNDLE = os.getenv("LIFE17_BUNDLE") or "build/index-full.lua"
local texts, cmds = {}, 0
local WIDTHS = dofile("tools/font_widths.lua")
local function font(n, b) return { measure = function(_, s) local w = 0; for _, c in utf8.codes(tostring(s)) do w = w + (WIDTHS[b][c] or 600) end; return math.ceil(w * n / 1000) end } end
local G = setmetatable({}, { __index = function(_, k) return function(_, x, y, s)
  cmds = cmds + 1
  if k == "text" then
    s = tostring(s); texts[#texts + 1] = s
    assert(not s:find("[\1-\8\14-\31\127{}]") and not s:find("nil", 1, true) and not s:find("…", 1, true), "raw text: " .. s)
  elseif k == "polyline" then assert(type(x) == "table" and #x % 2 == 0 and #x <= 122, "bad line") end
end end })
local disk = {}
_G.ctx = { storage = { read = function(_, k) return disk[k] end, write = function(_, k, v) disk[k] = v; return true end, remove = function(_, k) disk[k] = nil; return true end },
  fonts = { size = function(_, n) return font(n, 1) end, bold = function(_, n) return font(n, 2) end, small = font(20, 1) },
  device = { battery = function() return { percent = 90 } end }, invalidate = function() end }
dofile(BUNDLE); on_load(ctx)
local V = App.V; local W, Scene = V.World, V.Scene
local function draw(max) texts, cmds = {}, 0; on_draw(ctx, G); assert(cmds <= (max or 980), V.screen .. " costs " .. cmds); return table.concat(texts, "\n") end
local function life(seed, year, size)
  V.draft = tostring(seed); V.pending, V.nn, V.nd, V.start, V.originPick = size or 2, 2, 7, year or 1934, 1
  V.Hero.reroll(); App.mods.ui_shell.createLife(); V.Story.s, V.Story.pending = nil, false; V.noEvents = true; Scene.q = {}; V.Events.pending = nil
  local p = V.person; p.cash, p.energy, p.health = 5000, 100, 100; return p
end
local function fresh() local p = V.person; p.energy, p.health, p.satiety, p.alive = 100, 100, 90, true; V.hour, V.minute = 8, 0; V.elapsed = V.elapsed + 1; V.err = nil; p.cash = math.max(p.cash, 500) end
local function save() V.screen = "place"; assert(V.Store.saveSlot(2, true)); assert(V.Store.loadSlot(2), "the save does not load"); end
local function go(c) V.hero = W.cityHex(c); V.sel, V.center = V.hero, V.hero; V.Items.onHexEnter(V.hero); V.Transit.syncHere(); W.updateRoutes() end

-- 1. prisons
for seed = 1, 6 do
  life(seed); local with, without = 0, nil
  for c, t in ipairs(W.Cities()) do if not t.ghost then if V.Prison.has(c) then with = with + 1 else without = without or c end end end
  assert(with >= 1 and without, "prisons everywhere or nowhere")
  for _, n in ipairs(W.Countries()) do if #n.ids > 0 then assert(V.Prison.has(n.cap), "a capital without a prison") end end
  go(without); V.Prison.enter(30); local at = W.S(V.hero)
  assert(at ~= without and V.Prison.has(at) and W.Cities()[at].country == W.Cities()[without].country, "wrong prison town")
end
print("[1] prisons OK")

-- 2. music: the road pays more than one town
local B = V.Band
local function tour(move)
  local p = life(11, 1950); p.crafts[25] = 70; B.start("Проба", 1); for i = 1, 4 do B.get().songs[i] = { t = "Песня " .. i, k = 1, q = 7, h = 0 } end
  for _, m in ipairs(B.people(W.S(V.hero))) do m.s = 50; B.hire(m) end
  local l = {}; for c, t in ipairs(W.Cities()) do if not t.ghost and t.class >= 2 then l[#l + 1] = c end end
  local sum = 0
  for n = 1, 30 do
    V.elapsed = V.elapsed + 6; fresh(); if move then go(l[n % #l + 1]) end
    local k = 1; for _, h in ipairs(B.halls(W.S(V.hero))) do if (B.get().pop[W.S(V.hero)] or 0) >= B.HALL[h][6] then k = h end end
    local was = p.cash
    if B.play(k) then draw(); for _ = 1, 5 do local g = B.get().gig; B.number(g.q[g.i] <= 8 and math.ceil(g.q[g.i] / 2) or 1); draw() end; assert(B.get().gig.done); sum = sum + p.cash - was end
    B.get().gig = nil
  end
  return sum, B.fame()
end
local a, fa = tour(false); local b, fb = tour(true)
print("    30 concerts in one town: $" .. a .. ", fame " .. fa .. "; on tour: $" .. b .. ", fame " .. fb)
assert(b > a * 1.3 and fb > fa * 1.5, "no reason to travel")
for t = 1, 4 do V.open("band", t); draw() end
save(); assert(B.get().name == "Проба" and #B.get().songs == 4); V.open("band", 2); draw()
life(12, 1934); V.open("band", 1); draw()
print("[2] music OK")

-- 3. trades: new ones are offered somewhere in their time
local found = {}
for _, y in ipairs({ 1900, 1928, 1955, 1980 }) do for seed = 1, 3 do life(40 + seed, y, 3); V.person.edu = 4; for k = 1, 26 do V.person.crafts[k] = 90 end
  for c, t in ipairs(W.Cities()) do if not t.ghost then for _, j in ipairs(V.Jobs.listVacancies and V.Jobs.listVacancies(c) or {}) do found[j.roleId or 0] = true end end end end end
local n, miss = 0, {}; for id = 72, 95 do if found[id] then n = n + 1 else miss[#miss + 1] = id end; assert(V.Jobs.role(id)[1] == id) end
print("    new trades seen: " .. n .. " of 24, missing " .. table.concat(miss, " "))

-- 4. houses: pays in a good month, dies without care, a chain helps
life(21, 1950); local S = V.Serv
local towns = {}; for c, t in ipairs(W.Cities()) do if not t.ghost and t.class >= 2 then towns[#towns + 1] = c end end
go(towns[1]); V.open("serv", 2); draw()
for k = 1, #S.KIND do fresh(); V.person.cash = 3000; assert(S.open(k), V.err); V.filter = 1; draw() end
for _, h in ipairs(S.list()) do
  local lo, hi = 1e9, -1e9; h.r = 80
  for o = 1, 4 do h.o = o; local x, y = S.week(h, true); lo, hi = math.min(lo, x - y), math.max(hi, x - y) end
  assert(hi > lo and hi > 0, "house " .. h.k .. " never pays: " .. hi); io.write("    ", S.KIND[h.k][2], ": ", lo, "..", hi, " a week;")
end
print(); fresh(); assert(S.stand(S.list()[1]), V.err); save(); assert(#S.list() == #S.KIND); V.open("serv", 1); draw()
print("[3] trades and houses OK")

-- 5. the street: small jobs, burglary to every end, the gang, the king
local st = V.Street
local p = life(31, 1934); local ends = {}
for n = 1, 240 do
  fresh(); V.EduLaw.legalCase = nil; V.EduLaw.prisonDays = 0
  if st.burgle(n % 2 + 1) then
    draw(); assert(V.screen == 'hands'); V.Hands.cur = nil; st.enter(n % 2 + 1, W.S(V.hero), 2); V.screen = 'burgle'; draw(); local h = st.get().h
    for _ = 1, 60 do if h.over then break end; draw()
      if h.met then st.awake(n % 3 + 1) elseif h.got > 0 and h.left < 12 then if h.at == h.b.door then st.out() else st.step(st.onward(h.at, h.b.door, h)) end
      elseif h.noise > h.wake * 0.5 then st.still() elseif not h.seen[h.at] then st.search(n % 4 == 0) else local near = st.near(h, h.at); st.step(near[n % #near + 1]) end end
    assert(h.over); ends[h.case and "caught" or "away"] = (ends[h.case and "caught" or "away"] or 0) + 1; draw(); st.get().h = nil
  end
end
print("    burglaries: away " .. (ends.away or 0) .. ", caught " .. (ends.caught or 0)); assert(ends.away and ends.caught)
local robbed = { won = 0, lost = 0 }
for _ = 1, 60 do fresh(); V.EduLaw.legalCase = nil; V.EduLaw.prisonDays = 0; V.Hands.cur = nil; st.pocket(); V.Hands.cur = nil; fresh(); st.mug(); if Scene.q[1] then V.screen = "scene"; draw(); Scene.choose(_ % 4 == 0 and 2 or 1); draw(); Scene.q = {} end
  for k = 1, 9 do local m = st.get().m; if not m or m.over then break end; draw(); st.answer(_ % 3 == 0 and k % 5 + 1 or m.cue) end
  local m = st.get().m; if m then assert(m.over); draw(); robbed[m.win and "won" or "lost"] = robbed[m.win and "won" or "lost"] + 1; st.get().m = nil end; p.alive = true end
print("    robberies: won " .. robbed.won .. ", lost " .. robbed.lost); assert(robbed.won > 4 and robbed.lost > 4)
V.EduLaw.prisonDays, V.EduLaw.legalCase = 0, nil; if V.Prison then V.Prison.kind, V.Prison.kill = nil, nil end p.cash = math.max(p.cash, 600) -- a knife now kills tough marks more often: start the gang free and with an advance in hand
st.get().rep = 60; for _ = 1, 3 do for _, m in ipairs(st.recruits(W.S(V.hero))) do V.elapsed = V.elapsed + 31; st.hire(m) end end
local gg = st.get().gang; assert(#gg >= 1, "nobody joins the gang"); while #gg < 3 do gg[#gg + 1] = { n = "Тихий" .. #gg, f = false, s = 40, l = 80, c = W.S(V.hero) } end -- who comes depends on the month
for t = 1, 3 do V.open("street", t); draw() end
local best = 0; for n = 1, 60 do fresh(); for _, m in ipairs(st.get().gang) do m.s, m.l = 50, 90 end; V.EduLaw.legalCase = nil; st.fight(n % 2 + 1); best = math.max(best, st.get().turf[W.S(V.hero)] or 0); p.alive = true end
assert(best >= 60, "the streets cannot be taken"); fresh(); st.bribe(); V.open("street", 3); draw()
for n = 1, 3 do V.elapsed = V.elapsed + 40; fresh(); V.Hands.cur = nil; st.big(n, n); V.Hands.cur = nil; st.raid(n, n, 2); p.alive = true end
save(); assert(st.get().rep > 0)
local hits = 0
for n = 1, 4 do local q = life(60 + n, 1934); V.noEvents = false
  for _ = 1, 700 do q.cash, q.alive, q.health = 200, true, 90; V.elapsed = V.elapsed + 1; W.city(V.hero).d.safe = 2; App.mods.street.day_step(q); if Scene.q[1] then hits = hits + 1; local k = Scene.q[1].k; assert(k == "st_hit" or k == "st_home"); Scene.q = {} end end end
print("    robbed in a bad town once in " .. math.floor(2800 / hits) .. " days"); assert(hits >= 8 and hits <= 45)
print("[4] the street OK")

-- 6. disasters: ruins that can be visited, saved and healed
local D = V.Doom
for k in pairs(D.KIND) do
  local q = life(71, 1934); local here = W.S(V.hero); local c; for x, t in ipairs(W.Cities()) do if not t.ghost and x ~= here then c = x end end
  local before = W.Cities()[c].pop; assert(D.strike(k, c)); assert(W.Cities()[c].pop < before and V.Past.ruinLevel(c) > 50 and V.Past.ruinText(c))
  V.elapsed = V.elapsed + 5; V.noEvents = false; V.Events.pending = nil; go(c); V.screen = "place"; draw(); draw(); assert(V.screen == "scene" and Scene.q[1].k == "dm_come", "nobody meets you in the ruins"); Scene.q = {}; V.noEvents = true
  V.screen = "map"; V.layerKey = nil; draw(1200); V.Town.show(c); draw(); save(); assert(V.Past.ruinLevel(c) > 50 and D.hits()[c].k == k, "the ruins are lost in the save")
  q = life(72, 1934); V.Biz.openNew(W.S(V.hero), 1, 50, nil, true, 1); V.noEvents = false; assert(D.strike(k, W.S(V.hero))); if V.person.alive then assert(V.Events.pending); V.screen = "world_event"; draw() end
end
local count = 0; local q = life(73, 1934, 3); V.noEvents = false
for _ = 1, 52 * 20 do V.elapsed = V.elapsed + 7; q.alive, q.health = true, 90; V.Events.pending = nil; Scene.q = {}; App.mods.great.week_end(q) end
for _ in pairs(D.hits()) do count = count + 1 end; print("    towns hit in 20 years: " .. count); assert(count >= 3 and count <= 24)
print("[5] disasters OK")

-- 7. great works: each kind can be built, shows on the map, gives its thing and comes back from a save
local done = {}
for seed = 1, 5 do
  local q = life(80 + seed, 1955, 3); local GW = V.Great
  for k in pairs(GW.WORK) do if not done[k] then for c, t in ipairs(W.Cities()) do if not t.ghost and not t.x and GW.fits(c, k) then
    local w = GW.start(c, k); V.center, V.sel, V.layerKey, V.screen = w.h, w.h, nil, "map"; draw(1200)
    fresh(); local sum = GW.total(c, k); assert(sum > 30000, k .. " is too cheap"); q.cash = sum + 9000; assert(not GW.give(w, 1) or not w.e); GW.give(w, sum); assert(w.e, k .. " is not finished"); V.layerKey = nil; V.screen = "map"; draw(1200); V.screen = "inspect"; draw()
    if k == "rail" then assert(t.station and t.railNet) elseif k == "air" then assert(t.air) end
    done[k] = true; GW.sel = 1; V.open("great", 1); draw(); GW.sel = nil; draw()
    save(); if k == "rail" then assert(W.Cities()[c].station and W.Cities()[c].railNet, "the railway is lost in the save") elseif k == "air" then assert(W.Cities()[c].air) end
    assert(GW.of(c, k).nm, "no name on the plaque"); q = V.person; break end end end end
end
local s = ""; for k in pairs(done) do s = s .. " " .. k end; print("    built:" .. s); V.open("great", 2); draw()
print("[6] great works OK")

-- 8. facts
life(91, 1934); local F = V.Facts; local uniq, u = {}, 0
for _ = 1, 120 do local x = F.take(); assert(#x > 10); if not uniq[x] then uniq[x] = true; u = u + 1 end end
assert(u >= 40, "facts repeat: " .. u); print("[7] facts OK, " .. u .. " different")
