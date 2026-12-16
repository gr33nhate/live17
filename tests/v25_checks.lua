-- tests/v25_checks.lua: what 2.5 added - origins, stories, events, saves, city scales, anti-exploit, side keys
_G.__TEST = true
local disk, texts = {}, {}
local mockG = setmetatable({ text = function(_, x, y, s) texts[#texts + 1] = tostring(s) end }, { __index = function() return function() return 10 end end })
local WIDTHS = dofile("tools/font_widths.lua")
local function font(n, b)
  return { measure = function(_, s) local w = 0; for _, c in utf8.codes(tostring(s)) do w = w + (WIDTHS[b][c] or 600) end; return math.ceil(w * n / 1000) end }
end
local cut = {}
_G.ctx = {
  storage = {
    read = function(_, k) return disk[k] end,
    write = function(_, k, v) disk[k] = v; return true end,
    remove = function(_, k) disk[k] = nil; return true end,
  },
  fonts = { size = function(_, n) return font(n, 1) end, bold = function(_, n) return font(n, 2) end, small = font(20, 1) },
  device = { battery = function() return { percent = 91 } end }, invalidate = function() end,
}
-- The reader has none of these: the game must not need them after loading
local real = { print = print, collectgarbage = collectgarbage, os = os }
dofile(os.getenv("LIFE17_BUNDLE") or "build/index-full.lua")
_G.collectgarbage, _G.io, _G.os, _G.print = nil, nil, nil, nil
local print = real.print
on_load(ctx)
local V = App.V
local W, Know, Hero, Items, Week, Story, Events, Store = V.World, V.Know, V.Hero, V.Items, V.Week, V.Story, V.Events, V.Store
local UI = App.mods.ui_shell

local function draw()
  texts = {}
  on_draw(ctx, mockG)
  for _, s in ipairs(texts) do assert(not s:find("Ошибка экрана") and not s:find("Screen error"), V.screen .. ": " .. table.concat(texts, " | ")) end
  for _, s in ipairs(texts) do if s:find("%.%.$") and not s:find("%.%.%.$") then cut[V.screen .. ": " .. s] = true end end
  for i = 1, V.hitCount do local h = V.hits[i]
    assert(h[1] >= 0 and h[2] >= 0 and h[1] + h[3] <= 480 and h[2] + h[4] <= 800, "hitbox outside on " .. V.screen .. " " .. h[2] .. "+" .. h[4]) end
  -- two different buttons must not overlap (touch would hit the wrong one)
  for i = 1, V.hitCount do for j = i + 1, V.hitCount do
    local a, b = V.hits[i], V.hits[j]
    local ox = math.min(a[1] + a[3], b[1] + b[3]) - math.max(a[1], b[1])
    local oy = math.min(a[2] + a[4], b[2] + b[4]) - math.max(a[2], b[2])
    if ox > 6 and oy > 6 and V.screen ~= 'map' and V.screen ~= 'world' then
      error(string.format("buttons overlap on %s tab %s: '%s' (y%d h%d) and '%s' (y%d h%d)", V.screen, V.filter, tostring(a[6]), a[2], a[4], tostring(b[6]), b[2], b[4]))
    end
  end end
end
local function life(origin, seed)
  V.home(); V.candidate = nil; V.originPick = origin; V.draft = tostring(seed); V.pending, V.nn, V.nd, V.start, V.mode = 1, 2, 5, 1932, 1
  Hero.reroll(); UI.createLife(); assert(not V.err, V.err)
  return V.person
end
local function sweep()
  for _, s in ipairs({"place","hero","deals","journal","jobs","edu_law","business","underworld","transit","roster"}) do
    for tab = 1, 5 do V.screen, V.filter, V.page = s, tab, 1; draw() end
  end
  for _, s in ipairs({"map","world","go_walk","shop","housing","clinic","politics","press","week_plan","fate","goals","season","layers","menu","settings","help","slots","inspect","trip","diagnostics"}) do V.screen, V.filter, V.page = s, 1, 1; draw() end
  for k = 1, 8 do V.UI.scaleIdx = k; V.UI.scaleCid = nil; V.screen = "city_item"; draw() end
end

-- 1. Every origin starts, draws all screens and survives a save/load round trip unchanged
local function state()
  local out = {}
  for _, n in ipairs(App.order) do local m = App.mods[n]
    if m.extra then out[#out + 1] = n .. "=" .. V.packT(m.extra()) end
    if m.pack and n ~= 'world' then out[#out + 1] = n .. ":" .. tostring(m.pack()) end
  end
  return out
end
local seenTown = {}
for o = 1, #Story.ORIGINS do
  local p = life(o, 1000 + o)
  assert(p.alive and p.cash >= 0 and W.S(V.hero), "origin " .. o)
  assert(Story.s and Story.s.pend and V.screen == "story", "story opens, origin " .. o)
  draw(); sweep()
  V.screen = "place"
  local before = state()
  assert(Store.saveSlot(3, true)); local h, d = V.hero, V.elapsed
  assert(Store.loadSlot(3), V.err); assert(V.hero == h and V.elapsed == d)
  local after = state()
  for i = 1, math.max(#before, #after) do assert(before[i] == after[i], "origin " .. o .. " save differs:\n" .. tostring(before[i]) .. "\n" .. tostring(after[i])) end
end
V.setRu(false); life(4, 4242); draw(); sweep(); V.setRu(true) -- the same screens in English
print("[1] " .. #Story.ORIGINS .. " origins: start, all screens, save/load OK")

-- 2. Every story can be walked to its end, with each answer
for o = 1, #Story.ORIGINS do
  for pick = 1, 3 do
    local p = life(o, 2000 + o); V.noEvents = true
    local n = 0
    while Story.s and not Story.s.ended and n < 12 do
      n = n + 1
      local c = Story.chapter()
      V.screen = "story"; draw()
      p.cash, p.energy = 500, 90
      assert(Story.choose(math.min(pick, #c.o)) ~= false, V.err); V.err = nil
      if Story.s.ended then break end
      local s = Story.s
      draw(); V.screen = "fate"; draw()
      -- make the aim true
      p.weeksExp = (p.weeksExp or 0) + 30; p.cash = 500; V.elapsed = V.elapsed + 200
      for _, l in ipairs(V.EduLaw.loans) do if l.kind == 'family' then l.principal = math.max(0, l.principal - 100); l.accruedInt = 0 end end
      if s.home and Items.ownedHome[s.home] then Items.ownedHome[s.home].cond = Items.ownedHome[s.home].cond >= 4 and 9 or 5 end
      if s.cid then V.hero = W.cityHex(s.cid); V.sel = V.hero; W.updateRoutes() end
      Items.lease = { cid = s.cid or p.home, kind = 'room', weekly = 5, unpaidExact = 0, nightsLived = 0 }
      V.Jobs.current = V.Jobs.current or { cid = s.cid or p.home, tier = 1, craftId = 3, weeklyPay = 10, basePay = 10, shiftsDone = 0, load = 1, employer = 'x', weeksWorked = 1, wd = 1 }
      assert(Story.check(), "chapter does not open: origin " .. o .. " " .. s.id .. " ch " .. s.ch)
    end
    assert(Story.s.ended, "story has no end: " .. Story.s.id)
    assert(Story.epitaphLine())
    V.noEvents = false
  end
end
print("[2] all stories reach the end with every answer OK")

-- 3. World events change the town, end by themselves, and survive a reload
do
  local p = life(1, 77); Story.s = nil; Story.pending = false; V.noEvents = true
  local cid = W.S(V.hero); local t = W.Cities()[cid]
  for kind, k in pairs(Events.KINDS) do
    local care, clean, mod = t.d.care, t.d.clean, t.econMod or 0
    local ev = Events.spawn(kind, cid)
    assert(Events.pending == ev, kind)
    if k.care then assert(t.d.care < care or care == 1) end
    if k.econ then assert((t.econMod or 0) ~= mod, kind) end
    for i = 1, #k.o do V.screen = "world_event"; p.cash = 100; p.energy = 90; draw() end
    V.hits[#k.o][5](); assert(not Events.pending, kind .. " not closed: " .. tostring(V.err))
    Store.saveSlot(2, true); assert(Store.loadSlot(2)); p = V.person; t = W.Cities()[cid]
    assert(#Events.list == 1 and Events.list[1].k == kind)
    for _ = 1, k.weeks do App.mods.story.week_end(p, {}) end
    t = W.Cities()[cid]
    assert(#Events.list == 0 and t.d.care == care and t.d.clean == clean, kind .. " left traces")
  end
  V.noEvents = false
end
print("[3] world events OK")

-- 4. City scales: eight rows, 1..10, for every town of three worlds
for _, seed in ipairs({5, 606, 70707}) do
  life(1, seed)
  local lo, hi = {}, {}
  for cid, t in ipairs(W.Cities()) do
    local rows = Know.cityScale(t)
    assert(t.ghost and #rows == 0 or #rows == 8)
    for i, r in ipairs(rows) do assert(r[3] >= 1 and r[3] <= 10 and r[3] == math.floor(r[3]) and #r[4] > 3 and #r[5] > 3 and #r[6] > 3, r[1]); lo[i] = math.min(lo[i] or 10, r[3]); hi[i] = math.max(hi[i] or 1, r[3]) end
  end
  local s = ''
  for i, r in ipairs(Know.cityScale(W.Cities()[W.S(V.hero)])) do s = s .. r[1] .. ' ' .. lo[i] .. '-' .. hi[i] .. '  ' end
  print("    seed " .. seed .. ": " .. s)
end
print("[4] city scales OK")

-- 5. A day has an end: walking venues cannot be repeated for free
do
  local p = life(1, 321); p.cash = 1000; p.energy = 100; V.noEvents = true; Story.s = nil; Story.pending = false
  local n = 0
  for _ = 1, 100 do V.screen = "go_walk"; draw(); V.err = nil; V.hits[8][5](); if V.err then break end; n = n + 1 end
  assert(n > 2 and n < 20, "park repeats per day: " .. n)
  local npc = V.Social.townPeople(W.S(V.hero))[1]
  V.hour = 8; V.Social.openTalk(npc)
  local t0
  for i = 1, 6 do V.screen = "talk_npc"; V.Talk.ask = nil; V.Talk.askDay = {}; draw(); V.Talk.askDay[npc.cid .. ":" .. npc.name] = V.elapsed; for j = 1, V.hitCount do if V.hits[j][6] and V.hits[j][6]:find("О городе") then V.hits[j][5](); break end end
    local c; for _, x in ipairs(Know.contacts) do if x.name == npc.name then c = x end end
    t0 = t0 or c.trust; assert(c.trust == t0, "trust farmed within a day") end
  V.noEvents = false
end
print("[5] no free farming within one day OK")

-- 6. A foot journey with nights uses the one calendar; keys walk pages and tabs; prison and death lock the screens
do
  local p = life(1, 99); Story.s = nil; Story.pending = false; V.noEvents = true
  p.energy = 100; p.rations = 8; p.tent = true
  local far, best = nil, 0
  for cid, t in ipairs(W.Cities()) do local c = W.routeCost(t.cells[1]); if c and c > best and c < 150 and not t.ghost then far, best = cid, c end end
  local e0 = V.elapsed
  V.sel = W.cityHex(far); V.screen = "trip"; draw(); V.UI.walkTo(V.sel)
  for _ = 1, 300 do if not V.Way.cur then break end; V.err = nil; draw(); if not V.Way.go(1) and V.Way.cur then V.Way.night() end end
  assert(not V.Way.cur and V.hero == V.sel, "never arrived")
  assert(V.elapsed > e0 or best < 60); assert(p.alive)
  App.handleKey("back")
  V.screen, V.filter, V.page = "hero", 1, 1; draw(); App.handleKey("down"); assert(V.filter == 2)
  V.EduLaw.prisonDays = 5; V.screen = "map"; draw(); assert(V.screen == "prison"); V.EduLaw.prisonDays = 0
  p.health = 0; p.alive = false; p.deathCause = "illness"; V.screen = "hero"; draw(); assert(V.screen == "bio_end"); draw()
  V.noEvents = false
end
print("[6] journey, keys, prison and death OK")

-- 7. A new life inherits nothing; deleting a save really deletes it
do
  life(3, 11); local a = life(1, 12); assert(#Story.mods == 0 and next(Items.ownedHome) == nil and #Know.contacts <= 1)
  Store.saveSlot(4, true); Store.deleteSlot(4); assert(not Store.loadSlot(4)); V.err = nil
end
print("[7] clean new life, delete save OK")

-- 8. A year of living by the plan from every origin: who makes it?
for o = 1, #Story.ORIGINS do
  local p = life(o, 3000 + o)
  local days, jobs = 0, 0
  for _ = 1, 420 do
    if not p.alive or V.elapsed >= 364 then break end
    V.err = nil
    if Story.pending then Story.choose(1); if Story.pending then Story.choose(math.min(2, #Story.chapter().o)) end; if Story.pending then Story.s.off = true; Story.pending = false end end
    if Events.pending then Events.pending = nil end
    if V.Social.pendingReq then V.Social.pendingReq = nil end
    if V.Biz.pendingEvent then V.Biz.pendingEvent.opts[1][2](); V.Biz.pendingEvent = nil end
    if V.EduLaw.prisonDays == 0 then
      local cid = W.S(V.hero)
      if not V.Jobs.current then
        for tab = 1, 3 do for _, v in ipairs(V.Jobs.listVacancies(cid, tab)) do if not V.Jobs.current then V.Jobs.apply(v) end end end
        if V.Jobs.current then jobs = jobs + 1 end
      end
      if not V.Jobs.current and p.energy > 30 then
        V.screen = "go_walk"; draw()
        for i = 1, V.hitCount do local h = V.hits[i]; if h[2] > 600 and not h[6] then h[5]() end end
      end
      if p.housing == 'none' then Items.startLease(cid, 'dorm') end
      if p.illness > 0 then if p.meds > 0 then V.UI.takeMeds() elseif p.cash >= 6 then p.cash = p.cash - 6; p.illness = p.illness - 1 end end
    end
    Week.advanceTurn(1)
    if V.Jobs.pendingEvent then V.Jobs.pendingEvent.opts[2][2](); V.Jobs.pendingEvent = nil; Week.passNight() end
    days = days + 1
  end
  local b = state(); assert(Store.saveSlot(5, true) and Store.loadSlot(5)); local a = state(); p = V.person
  for i = 1, math.max(#a, #b) do assert(a[i] == b[i], "after a year the save differs:\n" .. tostring(b[i]) .. "\n" .. tostring(a[i])) end
  sweep()
  print(string.format("    %-34s day %3d  %s  $%d  hp %d  en %d  jobs %d  story %s/%s", Story.originTitle(), V.elapsed, p.alive and "жив" or ("умер: " .. tostring(p.deathCause)), p.cash, p.health, p.energy, jobs, Story.s and Story.s.ch or '-', Story.s and (Story.s.ended and 'конец' or Story.s.off and 'отложена' or '…') or '-'))
end
print("[8] a year from every origin simulated")
local n = 0
for k in pairs(cut) do n = n + 1; if arg and arg[1] == "cut" then print("    cut  " .. k) end end
print("[9] texts cut with '..': " .. n)
print("=== V2.5 CHECKS PASSED ===")
