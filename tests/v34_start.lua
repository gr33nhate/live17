-- tests/v34_start.lua: the world screen with scales, and the past that agrees with the chosen beginning
_G.__TEST = true
local disk, count, texts = {}, 0, {}
local function f() return { draw = function(_, g, x, y, s) texts[#texts + 1] = tostring(s) end, measure = function(_, s) return #tostring(s) * 6 end, height = function() return 20 end } end
local g = setmetatable({}, { __index = function(_, k) return function(_, p, _, s) count = count + 1; if k == "text" then texts[#texts + 1] = tostring(s) elseif k == "polyline" then assert(#p >= 4 and #p <= 122 and #p % 2 == 0, "polyline " .. #p) end end end })
_G.ctx = { storage = { read = function(_, k) return disk[k] end, write = function(_, k, v) disk[k] = v; return true end }, fonts = { size = f, bold = f, small = f() },
  layers = { create = function() return { draw = function(_, fn) fn(g) end } end }, device = { battery = function() return { percent = 90 } end }, invalidate = function() end }
dofile(os.getenv("LIFE17_BUNDLE") or "build/index-full.lua"); on_load(ctx)
local V = App.V
if App.only ~= "en" then V.setRu(true) end
local function draw() count, texts = 0, {}; on_draw(ctx, g); local all = table.concat(texts, " "); assert(not all:find("Ошибка экрана") and not all:find("Screen error"), all); assert(count < 980, V.screen .. " " .. count); return all end
local function tap(x, y) on_input(ctx, { type = "pointer", phase = "down", x = x, y = y }); on_input(ctx, { type = "pointer", phase = "up", x = x, y = y }); draw() end

-- 1. every scale reaches both ends and every step between, also when the finger slides past the edge
V.Hero.reroll(); V.screen = "new"; V.draft = ""; V.pending, V.nn, V.nd, V.start, V.mode = 1, 3, 5, 1932, 1; draw()
local function sweep(x1, x2, y, get, want)
  local seen, n = {}, 0
  for x = x1, x2, 2 do tap(x, y); local v = get(); if not seen[v] then seen[v] = true; n = n + 1 end end
  assert(n == want, "steps " .. n .. " of " .. want)
end
tap(80, 250); assert(V.start == App.cfg.minStartYear, V.start); tap(400, 250); assert(V.start == App.cfg.maxStartYear, V.start)
sweep(92, 388, 250, function() return V.start end, App.cfg.maxStartYear - App.cfg.minStartYear + 1)
tap(30, 250); tap(440, 250)
sweep(14, 466, 345, function() return V.pending end, 4); sweep(14, 220, 432, function() return V.nn end, 6); sweep(260, 466, 432, function() return V.nd end, 5)
for k, m in ipairs({ 2, 3, 4, 1 }) do tap(60 + (k - 1) * 117, 550); assert(V.mode == m) end
for s = 1, 4 do for n = 1, 6 do for _, d in ipairs({ 2, 3, 5, 7, 9 }) do V.pending, V.nn, V.nd = s, n, d; draw() end end end
tap(200, 640); assert(V.screen == "code"); for _, p in ipairs({ { 80, 330 }, { 240, 330 }, { 240, 600 }, { 400, 600 } }) do tap(p[1], p[2]) end; assert(V.draft == "12", V.draft)
tap(80, 600); assert(V.draft == ""); tap(240, 750); assert(V.screen == "new")
print("[1] scales OK")

-- 2. the past of every beginning
V.noEvents = true
local RICH, POOR = { lame = 1, face = 1, outcast = 1 }, { village = 1, debt = 1, artist = 1, farmer = 1, orphan = 1 }
local lives = 0
for o, org in ipairs(V.Story.ORIGINS) do for s = 1, 12 do
  V.candidate = nil; V.draft = tostring(5000 + o * 31 + s); V.pending, V.nn, V.nd, V.start, V.originPick = 1, 2 + s % 3, 5, ({ 1912, 1932, 1955, 1990 })[s % 4 + 1], o
  V.Hero.reroll(); V.candidate.age = 19 + s * 37 % 45; App.mods.ui_shell.createLife()
  local p, id = V.person, org.id; local B = V.Past.before; lives = lives + 1
  local all = {}; for _, e in ipairs(B) do all[#all + 1] = e[2] end; all = table.concat(all, " ")
  local function no(...) for _, w in ipairs({ ... }) do assert(not all:find(w, 1, true), id .. ": " .. w .. " in " .. all) end end
  no("{", "nil")
  if RICH[id] then assert(p.familyTier == 3 and p.edu >= 2, id); no("лебеду", "Goosefoot", "батрака", "a farm hand", "Школу пришлось", "Had to leave school", "любую работу", "Took any work", "на кухне столовой", "a canteen kitchen") end
  if id == "outcast" then assert(all:find("фабриканта", 1, true) or all:find("factory owner", 1, true)); assert(p.edu >= 3 and #V.Family.kin == 0) end
  if POOR[id] then assert(p.familyTier == 1, id) end
  if id == "debt" then for _, k in ipairs(V.Family.kin) do assert(k.f, "the dead father is at home") end end
  if id == "deaf" or id == "lame" or id == "lungs" then no("на фронт, ", "Went to the front") end
  for i = 2, #B do assert(B[i][1] >= B[i - 1][1], id .. " order"); assert(B[i][1] <= V.year, id .. " future") end
  local war, win = all:find("на фронт, ", 1, true), all:find("Победа.", 1, true); if win then assert(war and war < win, "victory before the war: " .. all) end
  assert(V.Store.saveSlot(1, true)); local n = #B; assert(V.Store.loadSlot(1)); assert(#V.Past.before == n)
end end
print("[2] the past agrees with the beginning, lives " .. lives)

-- the world screen names the map sizes with a multiplication sign: in 3.2.0 the packed letters broke it
for _, ru in ipairs({ true, false }) do
  V.setRu(ru)
  for size = 1, 4 do for mode = 1, 4 do
    V.Hero.reroll(); V.pending, V.mode, V.start, V.screen = size, mode, 1910 + size * mode * 5, "new"; local s = draw()
    assert(s:find("30 x 20", 1, true) and s:find("60 x 50", 1, true) and utf8.len(s), s)
  end end
end
print("[3] new world screen: readable text in every size")
print("v34 start PASSED")
