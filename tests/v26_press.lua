-- tests/v26_press.lua: the monthly newspaper, small ads and diary incidents
_G.__TEST = true
local WIDTHS = dofile("tools/font_widths.lua")
local function font(n, b) return { measure = function(_, s) local w = 0; for _, c in utf8.codes(tostring(s)) do w = w + (WIDTHS[b][c] or 600) end; return math.ceil(w * n / 1000) end } end
local disk = {}
_G.ctx = { storage = { read = function(_, k) return disk[k] end, write = function(_, k, v) disk[k] = v; return true end },
  fonts = { size = function(_, n) return font(n, 1) end, bold = function(_, n) return font(n, 2) end, small = font(20, 1) },
  device = { battery = function() return { percent = 90 } end }, invalidate = function() end }
dofile(os.getenv("LIFE17_BUNDLE") or "build/index-full.lua"); on_load(ctx)
local V = App.V; local P = V.Press
local texts, low = {}, 0
local g = setmetatable({ text = function(_, x, y, s) texts[#texts + 1] = { y, tostring(s) } end }, { __index = function() return function() end end })
local function draw() texts = {}; V.err = nil; on_draw(ctx, g); assert(not V.err, V.screen .. ": " .. tostring(V.err)) end
local function life(seed, year)
  V.draft = tostring(seed); V.pending, V.nn, V.nd, V.start = 1, 2, 5, year; V.Hero.reroll(); App.mods.ui_shell.createLife()
  V.Story.pending = false; V.Story.s = nil; return V.person
end
local function clean(s, what) assert(not s:find("[{}?]") or s:find("%?$") or s:find("oldest%?"), what .. ": " .. s); return s end

-- 1. every article, in both languages and several eras, is filled in and fits
local n = 0
for _, ru in ipairs({ true, false }) do
  V.setRu(ru); life(4242, 1932)
  for rub, pool in pairs(P.POOLS) do
    for i = 1, #pool do for c = 1, 3 do local a, b = P.article({ rub, "T", i, c, c + 1, 5 }); clean(a, "title"); assert(not b:find("[{}]"), b); n = n + 1 end end
  end
end
V.setRu(true)
print("[1] articles filled: " .. n)

-- 2. two years of monthly issues: buy each, open every tab, nothing under the buttons
for _, year in ipairs({ 1910, 1932, 1962, 2000 }) do
  local p = life(77 + year, year); local seen, prev = {}, nil
  for m = 1, 24 do
    p.cash, p.energy, p.satiety, p.health, p.illness, p.stress = 500, 100, 90, 95, 0, 0
    local town = V.World.S(V.hero); assert(town)
    V.open("press", 1); P.view = nil; draw()
    if P.fresh() then
      local cash = p.cash; assert(P.buy()); assert(p.cash == cash - 1)
      assert(P.buy() and p.cash == cash - 1, "the same issue was sold twice")
    end
    local it = P.issues[#P.issues]
    for tab = 1, 4 do
      V.open("press", tab); draw()
      for _, t in ipairs(texts) do if t[1] < 700 then low = math.max(low, t[1]) end end
      for i = 1, V.hitCount do for j = i + 1, V.hitCount do local a, b = V.hits[i], V.hits[j]
        assert(a[1] + a[3] <= b[1] or b[1] + b[3] <= a[1] or a[2] + a[4] <= b[2] or b[2] + b[4] <= a[2], "overlap on tab " .. tab .. " " .. tostring(a[6]) .. " / " .. tostring(b[6])) end end
    end
    for _, e in ipairs(it.a) do if e[2] == "T" then local k = e[1] .. ":" .. e[3]; assert(seen[k] ~= it.n - 1, "repeated next month " .. k); seen[k] = it.n end end
    V.open("journal", 4); draw()
    for _ = 1, 31 do V.Week.passNight(); V.Events.pending = nil; if V.Social then V.Social.pendingReq = nil end; p.alive = true; V.EduLaw.prisonDays = 0 end
  end
  assert(#P.issues <= 6)
end
print("[2] 96 issues read, lowest text line at " .. low)

-- 3. incidents: each one works in both languages and fits three lines of the diary
local p = life(5, 1932)
for _, ru in ipairs({ true, false }) do V.setRu(ru)
  for i, h in ipairs(P.DAILY) do
    p.cash, p.health, p.energy, p.satiety, p.stress = 100, 60, 60, 60, 50
    V.Know.addContact("Вера Май", "x", V.World.S(V.hero), 40)
    local s = P.happen(p, nil, i); assert(not s:find("[{}]"), s)
    assert(font(18, 1).measure(nil, s) < 444 * 2.85, "too long: " .. s)
    for k in pairs(h[3]) do assert(s:find("%("), k .. " not shown: " .. s) end
  end
end
V.setRu(true)
V.open("journal", 1); draw()
-- they never kill
p.health, p.satiety, p.cash, p.energy = 3, 3, 0, 1
for i = 1, #P.DAILY do P.happen(p, nil, i) end
assert(p.health >= 3 and p.satiety >= 3 and p.cash >= 0 and p.energy >= 0)
print("[3] incidents: " .. #P.DAILY)

-- 4. how often, how varied, and what they are worth in a year
p = life(9, 1932); V.noEvents = true
local cnt, kinds, sum, last = 0, {}, 0, nil
local real = P.happen
for d = 1, 364 do
  p.health, p.satiety, p.energy, p.illness, p.cash = 90, 90, 90, 0, 100
  local r = #P.recent; local led = V.Week.newLedger(p); local before = P.recent[#P.recent]
  V.Week.passNight(led); if V.Social then V.Social.pendingReq = nil end
  if led.diary then cnt = cnt + 1; kinds[P.recent[#P.recent]] = true; assert(P.recent[#P.recent] ~= before) end
end
local k = 0; for _ in pairs(kinds) do k = k + 1 end
assert(cnt >= 35 and cnt <= 75 and k >= 15, cnt .. "/" .. k)
print("[4] a year of incidents: " .. cnt .. ", different: " .. k)

-- 5. a forecast in the paper comes true
V.noEvents = false
P.plan = { k = "fair", cid = V.World.S(V.hero), day = V.elapsed + 3 }; V.Events.list = {}; V.Events.next = V.elapsed + 400
P.issues = {}; p.cash = 20; assert(P.buy())
local found; for _, e in ipairs(P.issues[1].a) do if e[2] == "F" then found = P.article(e) end end
assert(found and found:find("Ярмарка"), tostring(found))
for _ = 1, 14 do V.Week.passNight() end
local came; for _, ev in ipairs(V.Events.list) do came = came or ev.k == "fair" end
assert(came or V.Events.pending, "the fair never came")
V.Events.pending = nil
print("[5] forecast came true: " .. found)

-- 6. ads pay once, and everything survives a save
for i = 1, #P.ADS do
  V.hour, V.minute = 8, 0; P.issues = {}; p.cash, p.energy, p.alive = 50, 100, true; assert(P.buy()); local it = P.issues[1]; it.ad = i
  V.open("press", 4); draw()
  local b; for h = 1, V.hitCount do if V.hits[h][3] == 464 and V.hits[h][2] < 700 then b = V.hits[h] end end
  b[5](); assert(it.done, "ad " .. i .. ": " .. tostring(V.err)); draw()
end
local a = V.packT(App.mods.press.extra())
assert(V.Store.saveSlot(2, true)); life(1, 1950); assert(#P.issues == 0)
assert(V.Store.loadSlot(2)); assert(V.packT(App.mods.press.extra()) == a, "press state lost on load")
print("[6] ads and save/load, state " .. #a .. " bytes")
print("=== V2.6 PRESS CHECKS PASSED ===")
