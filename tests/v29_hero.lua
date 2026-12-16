-- tests/v29_hero.lua: ready heroes, looks, actions of the side buttons, time from every screen, the guide, death
_G.__TEST = true
local disk = {}
local texts, count = {}, 0
local function f() return { draw = function(_, g, x, y, s) texts[#texts + 1] = tostring(s) end, measure = function(_, s) return #tostring(s) * 6 end, height = function() return 20 end } end
local g = setmetatable({}, { __index = function(_, k) return function(_, p) count = count + 1; if k == "polyline" then assert(#p <= 122 and #p % 2 == 0, "polyline " .. #p) end end end })
_G.ctx = { storage = { read = function(_, k) return disk[k] end, write = function(_, k, v) disk[k] = v; return true end },
  fonts = { size = f, bold = f, small = f() }, layers = { create = function() return { draw = function(_, fn) fn(g) end } end },
  device = { battery = function() return { percent = 90 } end }, invalidate = function() end }
local function boot() dofile(os.getenv("LIFE17_BUNDLE") or "build/index-full.lua"); on_load(ctx) end
boot()
local V = App.V
local function draw() texts = {}; count = 0; on_draw(ctx, g); assert(not table.concat(texts, " "):find("Ошибка экрана"), V.screen .. ": " .. table.concat(texts, " | ")); assert(count < 980, V.screen .. " " .. count) end

-- 1. looks: every value of every part is drawn, nothing is random between two redraws
for k, d in ipairs(V.Face.PARTS) do for v = 1, d[2] do
  local q = {}; for i = 1, #V.Face.PARTS do q[i] = i == k and v or 1 end
  for _, age in ipairs({ 20, 50, 80 }) do V.oy = 0; V.g = g; V.Face.draw(0, 0, 1.6, table.concat(q, "."), age); V.Face.draw(0, 0, 0.6, table.concat(q, "."), age) end
end end
for i = 1, 60 do V.Face.draw(0, 0, 1, V.Face.random(i % 2 + 1), 18 + i) end
assert(V.Face.of({ name = "Анна", sex = 2 }) == V.Face.of({ name = "Анна", sex = 2 }))
print("[1] faces OK")

-- 2. heroes: make, keep, limit, restart, edit, choose, live
V.Guide.newGame(); assert(V.screen == "pick"); draw()
for i = 1, 8 do V.Hero.reroll(); V.candidate.name = "Герой " .. i; V.screen = "creator"; draw(); V.screen = "face"; draw(); assert(V.Store.saveHeroTemplate(V.candidate, V.Face.of(V.candidate)), V.err); V.candidate = nil end
local look; do local h = V.Store.loadHeroTemplate(3); look = h.look; assert(look:find("%.")) end
V.screen = "pick"; V.Guide.hid = 3; draw()
boot(); V = App.V
assert(V.Store.loadHeroTemplate(3).look == look, "look lost"); V.screen = "pick"; V.Guide.hid = 3; draw()
V.candidate = V.Store.loadHeroTemplate(3); V.candidate.name = "Другой"; V.screen = "new"; draw()
V.draft = "4242"; V.pending, V.nn, V.nd, V.start, V.originPick = 1, 2, 5, 1932, 1
App.mods.ui_shell.startLife(); assert(not V.err, V.err)
local p = V.person; assert(p.alive and p.look == look and p.name == "Другой")
V.Story.pending = false; V.Story.s = nil; V.noEvents = true
print("[2] heroes OK")

-- 3. the side buttons
for i, a in ipairs(V.Guide.ACT) do
  V.keys = { up = i, down = 1, page = true }
  V.open("hero", 1); p.illness = 0; p.energy, p.satiety, p.health, p.stress, p.cash = 90, 60, 90, 10, 50
  V.Store.saveIndex(); draw()
  local before = V.elapsed
  local used = V.Guide.press("up"); assert(used == (a[1] ~= "page"), a[1]); draw()
  assert(p.alive, "one press killed: " .. a[1])
  for _ = 1, 40 do if V.Week.remainingDays > 0 then p.cash, p.satiety, p.energy, p.illness, p.health = 50, 80, 90, 0, 90; V.Week.advanceTurn() end end
  local went = V.elapsed - before; if os.getenv("DBG") then print(a[1], went, V.err, V.screen, p.deathCause, p.deathNote, p.health, p.energy, p.satiety, p.cash, p.housing, p.illness) end
  if a[1] == "day" or a[1] == "rest" then assert(went == 1, a[1] .. went) elseif a[1] == "week" then assert(went == 7, went) elseif a[1] == "month" then assert(went >= 28, went) else assert(went == 0, a[1]) end
  if a[1] == "eat" then assert(p.satiety > 60) end
  V.Week.remainingDays = 0; V.err = nil
end
V.keys = { up = 3, down = 2, page = false }; V.Store.saveIndex(); boot(); V = App.V; V.Store.loadIndex()
assert(V.keys.up == 3 and V.keys.down == 2 and V.keys.page == false, "keys are not saved")
print("[3] side buttons OK")

-- 4. time from any framed screen: the report closes back to it
V.Hero.reroll(); V.draft = "99"; V.pending, V.nn, V.nd, V.start, V.originPick = 1, 2, 5, 1950, 1; App.mods.ui_shell.createLife()
p = V.person; V.Story.pending = false; V.Story.s = nil; V.noEvents = true
for _, s in ipairs({ "housing", "jobs", "clinic", "menu", "help", "keys", "body", "goals", "shop" }) do
  V.screen, V.filter = s, 1; draw(); p.energy, p.satiety, p.health = 90, 90, 90
  local hit; for i = 1, V.hitCount do if V.hits[i][6] == "День" or V.hits[i][6] == "Day" then hit = V.hits[i] end end
  assert(hit, "no Day on " .. s); local e = V.elapsed; hit[5](1, 1); assert(V.elapsed == e + 1, s)
  if V.screen == "week_report" then draw(); V.back() end
  assert(V.screen == s, s .. " -> " .. V.screen)
end
for k = 1, 11 do V.Guide.topic = k; V.screen = "help"; draw() end; V.Guide.topic = nil
print("[4] time from everywhere OK")

-- 5. every way to fall ill can be seen and treated; death ends in the biography
for _, k in ipairs({ "heart", "tb", "ulcer", "tumor", "sugar", "back" }) do
  for s = 1, 3 do p.ail = { { k = k, s = s, v = 1 } }; V.screen = "body"; draw(); p.cash = 500; V.hour = 8; V.Body.treat(k); if not p.alive then p.alive, p.health = true, 80 end end
end
p.ail = nil; p.inj = nil; V.Body.hurt(p, "leg", "Лёд."); V.screen = "body"; draw(); assert(p.inj)
V.EduLaw.bioSaved = nil; local young = V.Body.risk(p); V.Body.die("age", "Во сне."); assert(not p.alive and V.screen == "bio_end", V.screen); draw()
assert(young < 20)
print("[5] illness and death OK")
print("v29 hero PASSED")
