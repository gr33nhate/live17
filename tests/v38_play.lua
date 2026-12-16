-- tests/v38_play.lua: the games and journeys of 3.2.0 - each can be won with care and lost without it, is drawn within the limits and survives a save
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
for k, r in pairs(V.Rules.PAGE) do assert(#r == 4, k) end
for k in pairs(H.G) do assert(V.Rules.PAGE[k], "no rules for " .. k) end

-- 1. the puzzles that were drawn anew
life(5, 1955)
local T = {}
function T.tune(c, good) for _ = 1, 400 do if c.stars then return end; c.look = nil; local i = #c.put + 1; local k = c.q[i]; if not good and math.random(3) == 1 then k = k % 5 + 1 end; for h = 1, V.hitCount do if tostring(V.hits[h][6]):find(V.ru and "клавиша " .. k or "key " .. k, 1, true) then V.hits[h][5](); break end end; draw() end end
function T.lock(c, good) for _ = 1, 60 do if c.stars then return end; local d = c.a[c.on] - c.s[c.on]; H.G.lock.push(c, good and (d <= 2 and 1 or 3) or math.random(3)); draw() end end
function T.safe(c, good)
  local can = {}; for k = 1, 16 do can[k] = true end; local i = c.i
  for _ = 1, 60 do if c.stars then return end
    if c.open then if c.bags >= (good and 3 or 6) then for h = 1, V.hitCount do if tostring(V.hits[h][6]):find(V.ru and "Хватит" or "Enough", 1, true) then V.hits[h][5]() end end else for h = 1, V.hitCount do if tostring(V.hits[h][6]):find(V.ru and "Взять" or "Take", 1, true) then V.hits[h][5](); break end end end
    else
      if c.i ~= i then i = c.i; for k = 1, 16 do can[k] = true end end
      local pick, best
      for k = 1, 16 do if not c.t[k] and (can[k] or not good) then
        local n = { 0, 0, 0, 0, 0 }; for q = 1, 16 do if can[q] then local d = H.G.safe.away(k, q); local z = d == 0 and 5 or d == 1 and 3 or d <= 3 and 2 or d <= 5 and 1 or 4; n[z] = n[z] + 1 end end
        local m = good and math.max(n[1], n[2], n[3], n[4]) or math.random(99); if not best or m < best then pick, best = k, m end end end
      H.G.safe.listen(c, pick)
      local z = c.t[pick]; if z then for q = 1, 16 do local d = H.G.safe.away(pick, q); local y = d == 0 and 5 or d == 1 and 3 or d <= 3 and 2 or d <= 5 and 1 or 4; if y ~= z then can[q] = false end end end
    end
    draw() end
end
function T.quiz(c, good)
  for _ = 1, 20 do if c.stars then return end
    local a, b, best
    for x = 1, 5 do for y = x + 1, 6 do c.at[x], c.at[y] = c.at[y], c.at[x]; local n = H.G.quiz.content(c.at, c.w)
      -- look one move further
      for u = 1, 5 do for v = u + 1, 6 do c.at[u], c.at[v] = c.at[v], c.at[u]; n = math.max(n, H.G.quiz.content(c.at, c.w) - 0.5); c.at[u], c.at[v] = c.at[v], c.at[u] end end
      c.at[x], c.at[y] = c.at[y], c.at[x]; n = n + math.random() * 0.1; if not good then n = math.random() end; if not best or n > best then a, b, best = x, y, n end end end
    H.G.quiz.swap(c, a); draw(); H.G.quiz.swap(c, b); draw() end
end
function T.load(c, good)
  for _ = 1, 9 do if c.stars then return end
    -- the fullest cart that still lets the rest go: try every set
    local yard = {}; for k = 1, #c.w do if c.on[k] == 0 then yard[#yard + 1] = k end end
    local cap = c.cap
    local function ways(list, n) local tot = 0; for _, k in ipairs(list) do tot = tot + c.w[k] end; if tot <= cap then return list end; if n <= 1 then return nil end
      for m = 1, 2 ^ #list - 1 do local s, a, b = 0, {}, {}; for q, k in ipairs(list) do if m >> (q - 1) & 1 == 1 then s = s + c.w[k]; a[#a + 1] = k else b[#b + 1] = k end end; if s <= cap and s >= cap - 9 and ways(b, n - 1) then return a end end end
    local set = good and assert(ways(yard, c.trips - c.trip + 1), "cannot be carried") or yard
    for _, k in ipairs(set) do draw(); for h = 1, V.hitCount do if V.hits[h][6] == "crate " .. k then V.hits[h][5](); break end end end
    if good and c.on[set[1]] == 1 then draw(); for h = 1, V.hitCount do if V.hits[h][6] == "off " .. set[1] then V.hits[h][5](); break end end; assert(c.on[set[1]] == 0, "a crate does not come off"); draw(); for h = 1, V.hitCount do if V.hits[h][6] == "crate " .. set[1] then V.hits[h][5](); break end end end
    draw(); for h = 1, V.hitCount do if tostring(V.hits[h][6]):find(V.ru and "Отправить" or "Send", 1, true) then V.hits[h][5](); break end end; draw() end
end
for _, k in ipairs({ "tune", "lock", "safe", "quiz", "load" }) do
  local sum, n, spread = { 0, 0 }, { 0, 0 }, {}
  for lv = 1, 3 do for q = 1, 24 do
    math.randomseed(q * 7 + lv); fit(); H.cur = nil; V.Gigs.ENDS.test = function() return "x" end; V.Gigs.NAMES.test = { "Проверка", "Test" }
    H.gig(k, { id = "test", c = W.S(V.hero) or 1, lv = lv, back = "place" }); local c = H.cur; draw(); c.seenHow = 1; draw()
    if q == 1 then save(); V.screen = "hands"; c = assert(H.cur); draw() end
    local i = q % 3 == 0 and 2 or 1; T[k](c, i == 1); assert(c.stars, k .. " has no end"); V.screen = "hands"; draw(); sum[i], n[i] = sum[i] + c.stars, n[i] + 1; spread[c.stars] = true
  end end
  print(("    %-5s with care %.2f, carelessly %.2f"):format(k, sum[1] / n[1], sum[2] / n[2])); assert(sum[1] / n[1] >= 1.5 and sum[1] / n[1] > sum[2] / n[2] + 0.4, k)
end
print("[1] new puzzles OK")

-- 2. the yard of the prison: every yard has a way out, a blind run mostly fails
local won, lost = 0, 0
for q = 1, 40 do
  math.randomseed(q); fit(); V.hero = W.cityHex(1); V.EduLaw.prisonDays = 20; V.Prison.enter(20); assert(V.Prison.escape()); V.screen = "escape"
  if q == 1 then rules("escape"); save(); V.screen = "map"; draw(); assert(V.screen == "escape", V.screen) end
  V.Rules.seen.escape = 1
  local e = V.Prison.e; local E = V.Escape
  for _ = 1, 60 do if e.over then break end; draw()
    if q % 2 == 0 then
      local best; for d = 1, 6 do local x, y = e.x + ({ 1, -1, 0, 0, 0, 0 })[d], e.y + ({ 0, 0, 1, -1, 0, 0 })[d]; local climb = d == 6
        if x >= 1 and x <= 7 and y >= 1 and y <= 7 and (not climb or x == e.gx and y == 1) and not E.seen(e, x, y, e.t + 1) then
          local u = climb and (e.up or 0) + 1 or nil; local n = u == 2 and 0 or E.solve({ x = x, y = y, t = e.t + 1, up = u, gx = e.gx, o = e.o, row = e.row, gr = e.gr, box = e.box }); if n and (not best or n < best[1]) then best = { n, x, y, climb } end end end
      assert(best, "no way out, yard " .. q); E.go(best[2], best[3], best[4])
    elseif e.x == e.gx and e.y == 1 then E.go(e.x, e.y, true) elseif e.y > 1 then E.go(e.x, e.y - 1) else E.go(e.x + (e.gx > e.x and 1 or -1), 1) end
  end
  draw(); if q % 2 == 0 then assert(e.win, "a careful prisoner was caught"); won = won + 1 elseif not e.win then lost = lost + 1 end
  V.Prison.escaped(e.win); V.EduLaw.prisonDays = 0; V.EduLaw.legalCase = nil; V.Prison.e = nil; fit()
end
print("[2] escapes: with a plan " .. won .. " of 20, at a run caught " .. lost .. " of 20"); assert(lost >= 9)

-- 3. a concert: listening to the hall pays
life(21, 1955); local B = V.Band; B.start("Проба", 1)
for k = 1, 4 do B.get().songs[k] = { t = "А" .. k, k = k % 3 + 1, q = 5, h = 0 } end
local got = { 0, 0 }
for q = 1, 40 do fit(); V.elapsed = V.elapsed + 30; B.get().last = {}; B.get().pop[W.S(V.hero)] = 60; math.randomseed(q); assert(B.play(1), V.err); if q == 1 then rules("gig") end; V.Rules.seen.gig = 1
  for _ = 1, 5 do V.screen = "gig"; draw(); local g = B.get().gig; local a, best; for k = 1, 5 do if not (k == 5 and g.big) then local h, air = B.effect(k); local n = q % 2 == 0 and h + math.min(0, air) * 0.15 or math.random(); if not best or n > best then a, best = k, n end end end; B.number(a) end
  local g = B.get().gig; assert(g.done); V.screen = "gig"; draw(); got[q % 2 + 1] = got[q % 2 + 1] + g.gr / 20; B.get().gig = nil end
print(("[3] concerts: with an ear %.2f, at random %.2f"):format(got[1], got[2])); assert(got[1] > got[2] + 0.15 and got[1] > 0.6)

-- 4. on foot and by car: every square is a move, people are met, the hero arrives; the save keeps the road
local met, trips, nights = 0, 0, 0
for q = 1, 24 do
  local p = life(30 + q % 4, 1955, 3); fit(); V.noEvents = false; math.randomseed(q); W.updateRoutes()
  local car = q % 2 == 0; if car then V.Transit.vehicles = { { id = 1, kind = "car", m = 6, hex = V.hero, cond = 9, fuel = 20 } }; V.Transit.activeVid = 1; V.Transit.syncHere(); W.updateRoutes() end
  local to, far; for c, t in ipairs(W.Cities()) do local s = W.routeSteps(t.cells[1]); if not t.ghost and s and s >= 4 and s <= 18 and (not far or s > far) then to, far = t.cells[1], s end end
  if to then
    trips = trips + 1; p.rations = 6; assert(car and V.Transit.driveTo(to) or V.UI.walkTo(to)); if q == 1 then rules("way") end; V.Rules.seen.way = 1
    for n = 1, 200 do local c = V.Way.cur; if not c then break end
      fit(); p = V.person; V.hour = math.min(V.hour, 20); V.screen = "way"; draw(); assert(V.screen == "way")
      if n == 3 then save(); V.noEvents = false; V.screen = "place"; draw(); assert(V.screen == "way", "the road is lost in the save"); c = V.Way.cur end
      local at, was = V.hero, c.i
      if c.broken then assert(c.v); if n % 2 == 0 then V.Fix.hire(c, 'way') else V.Fix.wait(c, 'way') end; V.noEvents = false
      elseif c.ev then met = met + 1; V.Way.answer(n % 2 + 1); V.person.alive = true
      elseif n % 9 == 0 then V.Way.night(); nights = nights + 1; Scene.q = {}; V.Events.pending = nil; V.Social.pendingReq = nil; V.Story.pending = false
      elseif n % 7 == 0 then V.person.energy = 50; V.Way.rest() elseif n % 5 == 0 then V.Way.onward()
      else if car then local v = V.Transit.vehicles[1]; v.fuel, v.cond = 20, 9 end; V.Way.go(n % 2 + 1); if V.Way.cur then assert(c.i == was + 1 and V.hero == c.path[c.i], "not one square") end end
    end
    assert(not V.Way.cur and V.hero == to, "did not arrive"); if car then assert(V.Transit.vehicles[1].hex == to) end; draw()
  end
end
print("[4] " .. trips .. " journeys, " .. met .. " meetings, " .. nights .. " nights"); assert(trips > 12 and met >= trips)

-- 5. a ticket: the map turns its pages by itself, a train by one square, a plane by two
V.canFilm = true; ctx.after = function(_, _, fn) timers[#timers + 1] = fn; return true end
local seen = {}
for seed = 1, 6 do life(50 + seed, 1955, 3); V.noEvents = seed % 2 == 0
  for a, t in ipairs(W.Cities()) do if not t.ghost then for b, u in ipairs(W.Cities()) do if a ~= b and not u.ghost then for _, tk in ipairs(V.Transit.listTickets(a, b)) do if tk.seats > 0 and (seen[tk.mode] or 0) < 4 then
    fit(); V.hero = W.cityHex(a); V.screen = "transit"; Scene.q = {}; V.Trip.road = -99; timers = {}
    local ok = V.Transit.buyTicket(tk); local f = V.Way.film
    if ok and f and V.person.alive then seen[tk.mode] = (seen[tk.mode] or 0) + 1; assert(f.step == (tk.mode == "air" and 2 or 1) * math.max(1, math.ceil(#f.path / 40 / (tk.mode == "air" and 2 or 1))), "step " .. f.step)
      local stop; for _ = 1, 120 do draw(); if V.screen == "scene" then stop = true; Scene.q = {}; V.screen = "place"; draw() end; if not V.Way.film then break end; local fn = table.remove(timers, 1); assert(fn, "the picture stands still"); fn(); for _ = 1, 50 do if V.task then V.step() end end end
      assert(not V.Way.film and W.S(V.hero) == b, "never came"); draw(); assert(V.screen ~= "way") end
  end end end end end end
end
local s = ""; for k, n in pairs(seen) do s = s .. " " .. k .. " " .. n end; print("[5] films:" .. s); assert(seen.rail and seen.air and seen.bus)
print("v38 play PASSED, worst screen " .. top)
