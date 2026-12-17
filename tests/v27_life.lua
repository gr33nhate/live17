-- tests/v27_life.lua: pages with a decision, seasons, villagers, family, heir, house improvements
-- LIFE17_BUNDLE=build/index-ru.lua checks the Russian-only build
_G.__TEST = true
local BUNDLE = os.getenv("LIFE17_BUNDLE") or "build/index-full.lua"
local WIDTHS = dofile("tools/font_widths.lua")
local function font(n, b) return { measure = function(_, s) local w = 0; for _, c in utf8.codes(tostring(s)) do w = w + (WIDTHS[b][c] or 600) end; return math.ceil(w * n / 1000) end } end
local disk = {}
_G.ctx = { storage = { read = function(_, k) return disk[k] end, write = function(_, k, v) disk[k] = v; return true end },
  fonts = { size = function(_, n) return font(n, 1) end, bold = function(_, n) return font(n, 2) end, small = font(20, 1) },
  device = { battery = function() return { percent = 90 } end }, invalidate = function() end }
dofile(BUNDLE); on_load(ctx)
local V = App.V; local W, Items, Scene, Fam, Home, Hero = V.World, V.Items, V.Scene, V.Family, V.Home, V.Hero
local LANGS = App.only and { App.only == 'ru' } or { true, false }
local texts, low = {}, 0
local g = setmetatable({ text = function(_, x, y, s)
  s = tostring(s)
  assert(utf8.len(s), "bad letters: " .. s); assert(not s:find("[\1-\31]"), "packed letters on screen: " .. s)
  assert(not s:find("[{}|<>]"), "unfilled text on " .. V.screen .. ": " .. s)
  texts[#texts + 1] = { y, s }
end }, { __index = function() return function() end end })
local function draw(err)
  texts = {}; if not err then V.err = nil end
  on_draw(ctx, g)
  for i = 1, V.hitCount do local a = V.hits[i]
    assert(a[2] + a[4] <= 802, V.screen .. ": button below the screen: " .. tostring(a[6]))
    for j = i + 1, V.hitCount do local b = V.hits[j]
      assert(a[1] + a[3] <= b[1] or b[1] + b[3] <= a[1] or a[2] + a[4] <= b[2] or b[2] + b[4] <= a[2], V.screen .. ": overlap " .. tostring(a[6]) .. " / " .. tostring(b[6])) end end
  assert(not V.failure, V.failure)
end
local function life(seed, origin, year)
  V.draft = tostring(seed); V.pending, V.nn, V.nd, V.start = 1, 2, 5, year or 1932; V.originPick = origin or 1; Hero.reroll(); App.mods.ui_shell.createLife()
  V.Story.pending = false; V.Story.s = nil; return V.person
end
local function rich(p) p.cash, p.energy, p.satiety, p.health, p.illness, p.stress, p.meds = 500, 100, 90, 90, 0, 20, 3 end

-- 1. every page, every answer, both languages, both genders of the hero and of the person on the page
local n, worst = 0, 0
for _, ru in ipairs(LANGS) do
  V.setRu(ru)
  local p = life(501, 1)
  for k, d in pairs(Scene.defs) do if k ~= "trip_offer" and k ~= "trip_end" and k ~= "hand_call" then
    for variant = 1, 4 do
      local f = variant % 2 == 0; p.sex = variant <= 2 and 1 or 2
      local count = 9
      for i = 1, count do
        rich(p)
        p.alive = true; V.EduLaw.prisonDays = 0; V.EduLaw.legalCase = nil
        Fam.p = { n = "Анна", f = f, cid = W.S(V.hero), by = 1905, role = "x", craft = 3, love = 50, st = 2, seen = 0 }
        Fam.kids = { { n = "Глеб", f = f, b = -4000, by = 1921, m = 3, d = 4, bond = 50, done = 11, edu = 1 } }
        Fam.kin = { { n = "Мама", f = true, by = 1880 } }
        Scene.q = {}
        local a = { n = "Анна", f = f, c = W.S(V.hero), k = 1, m = 7, i = 2, key = "1:1", p = "Сквер", s = "завод" }
        Scene.vil["1:1"] = { s = 1 }; V.Stake.s.l = {}
        assert(Scene.push(k, a), k)
        V.screen = "scene"; draw()
        for _, t in ipairs(texts) do worst = math.max(worst, t[1]) end
        local o = Scene.options(Scene.q[1])
        count = #o
        if i > count then break end
        assert(Scene.choose(i) ~= false, k .. " option " .. i .. ": " .. tostring(V.err))
        assert(Scene.q[1].r and #Scene.q[1].r > 3, k .. " says nothing")
        assert(not Scene.q[1].r:find("[{}|<>]"), Scene.q[1].r)
        draw(); Scene.close(); n = n + 1
        if i >= count then break end
      end
    end
  end end
end
V.setRu(true)
print("[1] answers checked: " .. n .. ", lowest text at " .. worst)

-- 2. every month has seasonal work; every job pays; once a day
do
  local p = life(7, 1)
  for m = 1, 12 do
    V.date(m); V.day = 10
    local list = Scene.workNow(); assert(#list >= 2 and #list <= 7, m .. ": " .. #list)
    V.screen = "season_work"; draw()
    for _, i in ipairs(list) do
      rich(p); V.hour, V.minute = 8, 0; V.elapsed = V.elapsed + 1; V.Jobs.current = nil
      local was = V.packT({ p.cash, p.rations, p.mood, p.stress })
      assert(Scene.doWork(i), V.err); assert(was ~= V.packT({ p.cash, p.rations, p.mood, p.stress }))
      rich(p); assert(Scene.doWork(i) == false); draw()
    end
  end
  V.screen = "go_walk"; draw()
end
print("[2] seasonal work in all twelve months")

-- 3. holidays come on their days, once each
do
  local p = life(8, 1); local seen = {}
  for _ = 1, 366 do
    rich(p); V.Week.passNight(); V.Events.pending = nil; V.Social.pendingReq = nil; p.alive = true
    while Scene.q[1] do local k = Scene.q[1].k; seen[k] = (seen[k] or 0) + 1; for i = 3, 1, -1 do if Scene.choose(i) then break end end; Scene.close() end
  end
  for _, k in ipairs({ "newyear", "thaw", "labour", "fires", "fair", "memory" }) do assert((seen[k] or 0) >= 1 and seen[k] <= 2, k .. " " .. tostring(seen[k])) end
end
print("[3] six holidays in a year")

-- 4. villagers: two parts each, different people of one town have different stories
do
  local p = life(9, 1); local cid = W.S(V.hero); local used, parts = {}, 0
  local ppl = V.Social.townPeople(cid)
  for _, x in ipairs(ppl) do assert(not used[Scene.vilOf(x)]); used[Scene.vilOf(x)] = true; V.Know.addContact(x.name, x.role, cid, 0).trust = 65 end
  for _ = 1, 80 do
    rich(p); V.elapsed = V.elapsed + 7
    for _, c in ipairs(V.Know.contacts) do c.trust = math.max(c.trust, 65) end
    App.mods.scenes.week_end(p, {})
    while Scene.q[1] do if Scene.q[1].k:find("^v%d") then parts = parts + 1 end; V.screen = "scene"; draw(); assert(Scene.choose(1)); Scene.close() end
  end
  assert(parts == 2 * #ppl, parts .. " parts for " .. #ppl .. " people")
end
print("[4] villagers' stories told to the end")

-- 5. a family from the first date to the heir
local function state() local out = {}; for _, k in ipairs(App.order) do local m = App.mods[k]; if m.extra then out[#out + 1] = k .. "=" .. V.packT(m.extra()) end; if m.pack and k ~= "world" then out[#out + 1] = k .. ":" .. tostring(m.pack()) end end; return out end
for round = 1, 12 do
  local p = life(900 + round, (round - 1) % #V.Story.ORIGINS + 1, round % 2 == 0 and 1932 or 1960); V.noEvents = round % 3 == 0
  if not W.S(V.hero) then V.hero = W.cityHex(p.home) end
  local cid = W.S(V.hero); Hero.age(p); rich(p); p.birthY = V.year - 26
  Items.ownedHome[cid] = { cond = 8, upkeep = 4, tenant = false, rentRate = 20 }; Items.syncHousing(); assert(p.housing == "own")
  local npc
  for _, x in ipairs(V.Social.townPeople(cid)) do if math.abs(x.age - 26) <= 20 and (x.fem == (p.sex == 1)) then npc = x end end
  if npc then
    V.Know.addContact(npc.name, npc.role, cid, 0).trust = 80
    V.Social.openTalk(npc); draw()
    for _ = 1, 30 do if Fam.p then break end; V.Know.addContact(npc.name, npc.role, cid, 0).trust = 80; npc.trust = 80; rich(p); V.hour = 8; V.Jobs.current = nil; Fam.court(npc) end
    assert(Fam.p and Scene.q[1].k == "love_first"); assert(Scene.choose(1)); Scene.close()
    V.screen = "family"; draw()
    Fam.p.love = 80; Fam.p.st = 2; Fam.want = true; Fam.p.by = V.year - 26 -- young enough to have children
    local born, wed = false, false
    for _ = 1, 4 * 365 do
      rich(p); p.alive = true; V.EduLaw.prisonDays = 0; V.EduLaw.legalCase = nil; Fam.p.seen = V.elapsed; Fam.p.love = math.max(Fam.p.love, 70); Fam.want = #Fam.kids < 2 and not Fam.due
      V.Week.passNight(); V.Events.pending = nil; V.Social.pendingReq = nil
      while Scene.q[1] do
        local k = Scene.q[1].k; born, wed = born or k == "born", wed or k == "wedding"
        V.screen = "scene"; draw(); rich(p); assert(Scene.choose(1), k .. tostring(V.err)); Scene.close()
      end
      if not Fam.p then break end
    end
    assert(wed and Fam.p.st == 3, "no wedding"); assert(born and #Fam.kids >= 1, "no child in four years, round " .. round)
    V.screen = "family"; draw(); Fam.sel = 1; V.screen = "kid"; draw(); Fam.kids[1].away = true; draw(); Fam.kids[1].away = nil
  end
  if #Fam.kids == 0 then Fam.kids[1] = { n = "Вера", f = true, b = V.elapsed - 9 * 365, by = V.year - 9, m = 5, d = 5, bond = 70, done = 9, edu = 2, craft = 4, lv = 20 } end
  -- saved and opened again without changes
  V.screen = "place"; local a = state(); assert(V.Store.saveSlot(3, true)); assert(V.Store.loadSlot(3)); local b = state()
  for i = 1, #a do assert(a[i] == b[i], "save differs:\n" .. a[i] .. "\n" .. tostring(b[i])) end
  p = V.person
  V.Jobs.current = nil
  local homes, year = 0, V.year; for _ in pairs(Items.ownedHome) do homes = homes + 1 end
  p.cash, p.alive, p.deathCause = 300, false, "age"; V.Week.die(); assert(V.screen == "bio_end"); draw()
  V.screen = "heir"; draw()
  local kid = Fam.kids[Fam.heirs()[1]].n
  assert(Fam.continueAs(Fam.heirs()[1]), V.err)
  p = V.person; assert(p.alive and p.name:find(kid, 1, true) and p.cash == 240 and Hero.age(p) >= 15 and Hero.age(p) <= 60, p.name .. " " .. Hero.age(p))
  local h2 = 0; for _ in pairs(Items.ownedHome) do h2 = h2 + 1 end; assert(h2 == homes and V.year >= year)
  assert(Fam.gen == 2 and #Fam.kids == 0 and W.S(V.hero))
  V.Story.pending = false
  for _, s in ipairs({ "place", "hero", "deals", "journal", "family", "housing", "story", "map", "fate" }) do V.screen = s; V.filter = 1; draw() end
  V.screen = "place"; a = state(); assert(V.Store.saveSlot(3, true)); assert(V.Store.loadSlot(3)); b = state()
  for i = 1, #a do assert(a[i] == b[i], "heir save differs:\n" .. a[i] .. "\n" .. tostring(b[i])) end
  for _ = 1, 60 do V.Week.passNight(); Scene.q = {}; V.Events.pending = nil; V.Social.pendingReq = nil; if not V.person.alive then break end end
end
V.noEvents = false
print("[5] twelve families: date, wedding, child, save, heir")

-- 6. the house: each improvement is built, saved and works; the wealth tax
do
  local p = life(31, 17); local cid = W.S(V.hero)
  Items.ownedHome[cid] = { cond = 8, upkeep = 4, tenant = false, rentRate = 20 }; Items.syncHousing()
  V.screen = "housing"; draw(); V.screen = "home_up"; draw()
  assert(Home.total(Items.ownedHome[cid]) == 3)
  for i = 1, #Home.UP do p.cash = 100; local c = p.cash; assert(Home.build(i), V.err); assert(p.cash == c - Home.UP[i][3]); assert(not Home.build(i)) end
  local h = Items.ownedHome[cid]; p.cash = 200; assert(Home.setRoom(h, 2, 1, "work"), V.err); assert(Home.setRoom(h, 1, 2, "rent"), V.err)
  draw(); rich(p); V.hour = 8; V.Jobs.current = nil; local c = p.cash; assert(Home.evening(), V.err); assert(p.cash > c)
  V.screen = "place"; assert(V.Store.saveSlot(2, true)); assert(V.Store.loadSlot(2)); assert(Items.ownedHome[cid].up.stove and Items.ownedHome[cid].up.garden and Home.count(Items.ownedHome[cid], "rent") == 1)
  p = V.person; p.cash = 1300; assert(Home.monthTax(p) == 15); p.cash = 200; assert(Home.monthTax(p) == 0)
  V.date(7); V.Store.swapActiveTown(cid).locker[1] = 0; local led = { earned = 0 }; App.mods.home.week_end(p, led); assert(led.earned > 0 and V.Store.swapActiveTown(cid).locker[1] == 2)
end
print("[6] house improvements and tax")

-- 7. new origins: the opening and each chapter fit the screen, in both languages
for _, ru in ipairs(LANGS) do V.setRu(ru)
  for o = 1, #V.Story.ORIGINS do
    for sex = 1, 2 do
      V.draft = tostring(40 + o); V.originPick = o; Hero.reroll(); V.candidate.sex = sex; App.mods.ui_shell.createLife()
      for _ = 1, 8 do
        V.screen = "story"; draw(); rich(V.person)
        local s = V.Story.s; assert(V.Story.choose(1), V.err); V.screen = "fate"; draw(); V.screen = "deals"; draw()
        if s.ended then break end
        s.ch = s.ch + 1; s.pend = true; V.Story.pending = true
      end
      assert(V.Story.s.ended)
    end
  end
end
V.setRu(true); V.page = 1; V.screen = "origin"; V.inGame = false; draw(); V.page = 3; draw()
if V.ru then for n, w in pairs({ ["Глеб"] = "Глеба", ["Вера"] = "Веры", ["Агата Линд"] = "Агаты", ["Илья"] = "Ильи", ["Матвей"] = "Матвея", ["Лев"] = "Льва", ["Мама"] = "Мамы", ["Софья"] = "Софьи" }) do assert(Scene.cases(n, n:find("а$") ~= nil) == w, n) end end
print("[7] " .. #V.Story.ORIGINS .. " origins drawn")
print("=== V2.7 LIFE CHECKS PASSED ===")
