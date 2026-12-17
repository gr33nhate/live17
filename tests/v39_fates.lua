-- tests/v39_fates.lua: 3.3.0 - repairs, the court, the army, lasting injuries, remedies, deadlines on the road, new events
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


local abs, max, min, rnd = math.abs, math.max, math.min, math.random
local function run(k, id, lv, bot, good) fit(); H.cur = nil; assert(H.gig(k, { id = id, c = 1, lv = lv, back = "gigs", hard = 1 })); local c = H.cur; c.seenHow = 1; draw()
  for _ = 1, 400 do if c.stars then break end; bot(c, good); if rnd(6) == 1 and not c.stars then draw() end end
  if not good then c.stars = c.stars or 0 end; assert(c.stars, k .. " never ends"); H.cur = nil; return c end

-- 1. every new game pays for care
local B = {}
-- the circuit: lay the wires as they were laid when the puzzle was made; or tap at random
function B.wire(c, good)
  if good then for k, p in ipairs(c.sol) do if not H.G.wire.joined(c, k) then for q = 1, #p do H.G.wire.tap(c, p[q]); if c.stars then return end end end end
  else H.G.wire.tap(c, rnd(c.w * c.h)) end
end
local function clear(n, last, left) -- is there a way across without mistakes
  if left == 0 then return 0 end
  for k = 1, 5 do if n[k] > 0 and (not last or (k - last) % 5 == 2 or (k - last) % 5 == 3) then n[k] = n[k] - 1; local r = clear(n, k, left - 1); n[k] = n[k] + 1; if r then return k end end end
end
function B.wheel(c, good)
  local W1 = H.G.wheel
  if c.st == 1 then return W1.prop(c, good and c.where or rnd(3)) elseif c.st == 3 then return W1.lift(c) end
  if not good then return W1.nut(c, rnd(5)) end
  local left = 0; for q = 1, 5 do left = left + c.n[q] end
  local k = clear(c.n, c.last, left); assert(k, "no way round the wheel"); W1.nut(c, k)
end
function B.motor(c, good)
  local M = H.G.motor
  if #c.f == 0 and (good or rnd(3) == 1) then return M.start(c) end
  if good then for r = 1, 2 do
      if not M.flows(c, r, 5) or not c.s[r * 10 + 5] then
        if not c.s[r * 10 + 5] then return M.look(c, r, 5) end
        local lo, hi = 0, 5; for q = 1, 5 do local v = c.s[r * 10 + q]; if v == 1 then lo = max(lo, q) elseif v == 2 then hi = min(hi, q) end end
        if hi - lo <= 1 then c.pr, c.pk = r, hi; return M.swap(c) end
        return M.look(c, r, (lo + hi) // 2) end end
    return M.start(c) end
  c.pr, c.pk = rnd(2), rnd(5); M.swap(c)
end
-- the judge and the barrister: a careful player compares every statement with every piece of evidence, a careless one guesses
local function solve(c, sides)
  local Cs = H.CASES[c.n]
  for _, side in ipairs(sides) do for k = 1, 4 do for e = 1, #c.ev do
    local q = c.ev[e]
    if c.lies == side and k == Cs[side][3] and q[1] == c.n and q[2] == Cs[side][4] then return side, k, e end end end end
end
function B.judge(c, good)
  local J = H.G.judge
  if c.vote then return J.rule(c, good and (c.won == 7 and J.right(c) or c.won == 6 and 0 or rnd(2) - 1) or rnd(6) - 1) end
  local side, k, e = solve(c, { 6, 7 })
  if not good or rnd(5) == 1 then side, k, e = 5 + rnd(2), rnd(4), rnd(#c.ev) end
  c.side, c.at, c.e = side, k, e; draw(); J.show(c)
end
function B.plead(c, good)
  local side, k, e = solve(c, { 6 })
  if not good or rnd(5) == 1 then k, e = rnd(4), rnd(#c.ev) end
  c.at, c.e = k, e; draw(); H.G.plead.show(c)
end
-- the soldier: goes up from hole to hole, never into the fire; or just straight on
local function at(x, y) return x + (y - 1) * 7 end
function B.soldier(c, good)
  local S = H.G.soldier
  if not good then local dx = rnd(3) - 2; return S.tap(c, min(7, max(1, c.x + dx)), max(1, c.y - 1)) end
  local function bad(x, y) local i = at(x, y); local v = c.aim[i] and c.m[i] ~= 1 and y < 8 and 5 or 0; for _, s in ipairs(c.sh) do if s == i then v = v + (c.m[i] == 1 and 4 or 7) end end; return v end
  for k, g in ipairs(c.ne) do if g[2] == 1 and c.gr > 0 and max(abs(g[1] - c.x), abs(c.y - 1)) <= 2 then return S.tap(c, g[1], 1) end end
  local bx, by, best
  for dy = -1, 1 do for dx = -1, 1 do local x, y = c.x + dx, c.y + dy
    if x >= 1 and x <= 7 and y >= 1 and y <= 8 then local i, free = at(x, y), true
      for _, f in ipairs(c.fr) do if f[1] == x and f[2] == y then free = false end end
      for _, g in ipairs(c.ne) do if y == 1 and g[2] == 1 and g[1] == x then free = false end end
      if free then local here = c.m[i] == 2 and bad(c.x, c.y) or bad(x, y); local v = -here * 2 - dy * 3 + (c.m[i] == 1 and 1.5 or 0) - (c.m[i] == 2 and 3 or 0) + rnd() * 0.5; if not best or v > best then best, bx, by = v, x, y end end end end end
  S.tap(c, bx, by)
end
function B.command(c, good)
  local C = H.G.command
  if not good then for _ = 1, 3 do c.sel = rnd(5); C.order(c, ({ "add", "back", "see", "gun", "dig", "atk" })[rnd(6)]) end; return C.night(c) end
  -- one place to strike, the threatened ones are dug in
  local k, top = 1, -99; for q, s in ipairs(c.s) do local n = s.u - (s.see and s.e or 2.3) + s.p * 2 - (s.hit and 1 or 0) - ({ 0, 1, 2, 1, 2 })[s.t] * 0.7; if n > top then k, top = q, n end end
  c.sel = k; local s = c.s[k]
  if c.d % 2 == 1 and c.gun > 0 then C.order(c, "gun") end; if c.r > 0 and s.u < 5 then C.order(c, "add") end
  if s.u > (s.see and s.e or 3) then C.order(c, "atk") else C.order(c, c.r > 0 and "add" or "dig") end
  for q, z in ipairs(c.s) do if z.hit and q ~= k and c.o > 0 then c.sel = q; C.order(c, z.u < 2 and c.r > 0 and "add" or "dig") end end
  V.err = nil; C.night(c)
end
life(5, 1955)
local ROWS = {}
for _, k in ipairs({ "wire", "wheel", "motor", "judge", "plead", "soldier", "command" }) do for lv = 1, 3 do
  local s = { 0, 0 }; local won = { 0, 0 }; local n = 60
  for g = 1, 2 do for _ = 1, n do local c = run(k, "cart", lv, B[k], g == 1); s[g] = s[g] + c.stars / n; if c.stars >= 2 then won[g] = won[g] + 100 / n end end end
  ROWS[#ROWS + 1] = ("%s %d: careful %.2f (won %d%%), careless %.2f (%d%%)"):format(k, lv, s[1], won[1] // 1, s[2], won[2] // 1)
  ROWS[k .. lv] = { s[1], s[2], won[1], won[2] }
end end
print("[1] " .. table.concat(ROWS, "\n    "))
for _, k in ipairs({ "wire", "wheel", "motor", "judge", "plead", "soldier", "command" }) do for lv = 1, 3 do local r = ROWS[k .. lv]; assert(r[1] > r[2] + 0.4, k .. lv .. " does not pay for care"); assert(r[3] >= 30, k .. lv .. " cannot be won") end end

-- 2. the bank: a bag is a move
do local bags, noise = {}, 0
  for q = 1, 120 do fit(); H.cur = nil; H.gig("safe", { id = "big", c = 1, k = 1, p = 1, lv = 2, back = "street" }); local c = H.cur; c.seenHow = 1; c.open = 1; c.left = q % 9 + 1; draw()
    local left = c.left; while not c.stars do H.G.safe.take(c) end; assert(c.bags == min(6, left), c.bags .. " of " .. left); bags[c.bags] = 1; H.cur = nil end
  print("[2] the bank: one bag, one move"); end

-- 3. the army: three battles to the end, saves in between, wounds, deserters, the way home
local fate = { home = 0, dead = 0, maimed = 0, rank = {} }
for q = 1, 90 do
  local p = life(20 + q % 5, q % 2 == 0 and 1941 or 1916, 2); fit(); p.edu = q % 3 == 0 and 4 or 2; if q % 4 == 0 then p.mil = 119 end
  V.Events.list[#V.Events.list + 1] = { k = "war", co = W.C(V.hero), til = 9999, left = 400 }; assert(V.Army.war())
  p.traits = {}; local said = V.Army.start(p); assert(V.Army.f, tostring(said) .. tostring(V.err)); V.screen = "place"; draw(); assert(V.screen == "front", "left the front")
  for b = 1, 4 do local f = V.Army.f; if not f or f.over then break end
    V.screen = "front"; draw(); assert(V.Army.battle()); if not V.person.alive then break end
    H.cur.seenHow = 1; draw(); assert(V.screen == "hands")
    if b == 1 and q % 6 == 0 then save(); p = V.person; V.screen = "front"; draw(); assert(V.Army.battle() and V.screen == "hands" and H.cur and not H.cur.stars, "the battle is lost in the save") end
    local c = H.cur; c.seenHow = 1; for _ = 1, 200 do if c.stars then break end; B[c.k](c, q % 3 > 0) end; assert(c.stars); if not V.person.alive then break end; draw(); V.Gigs.leave(c.gig); H.cur = nil end
  p = V.person
  if not p.alive then fate.dead = fate.dead + 1 else
    assert(V.Army.f and V.Army.f.over, "the war never ends"); V.screen = "front"; draw(); fate.rank[V.Army.f.r] = (fate.rank[V.Army.f.r] or 0) + 1; assert(V.Army.home() and not V.Army.f and p.vet); fate.home = fate.home + 1
    if V.Maim.any(p) then fate.maimed = fate.maimed + 1; V.screen = "body"; V.filter = 1; draw(); V.screen = "hero"; draw(); save(); assert(V.Maim.any(V.person), "healed by the save") end
    Scene.q = {}; V.screen = "place"; draw() end
end
do local a = {}; for r, n in pairs(fate.rank) do a[#a + 1] = r .. ":" .. n end; print(("[3] 90 campaigns: home %d, killed %d, maimed %d, ranks %s"):format(fate.home, fate.dead, fate.maimed, table.concat(a, " "))) end
assert(fate.home > 55 and fate.dead > 0 and fate.maimed > 4)
do local p = life(8, 1941); V.Events.list[#V.Events.list + 1] = { k = "war", co = W.C(V.hero), til = 9999, left = 400 }; V.Army.start(p); assert(V.Army.desert() and not V.Army.f) end

-- 4. lasting injuries: each kind is drawn, closes some doors, and an aid opens them again
for _, k in ipairs({ "arm", "leg", "eye", "blind" }) do local p = life(9, 1955); fit(); local a = p.stats[1] + p.stats[2] + p.stats[3] + p.stats[6]; assert(V.Maim.give(p, k, "x")); assert(p.stats[1] + p.stats[2] + p.stats[3] + p.stats[6] < a); assert(not V.Maim.give(p, k, "x") or k == "eye")
  assert(V.Maim.unfit(p, 116, 24, 3)); if k ~= "leg" then assert(V.Maim.noWheel(p) or k == "eye") end
  assert(Scene.q[1] and Scene.q[1].k == "maimed"); V.screen = "scene"; draw(); Scene.q = {}; V.screen = "body"; V.filter = 1; draw(); for t = 1, 4 do V.open("hero", t); draw() end
  if k == "arm" or k == "leg" then fit(); assert(V.Maim.aid(k), V.err); assert(p.traits[k] == 2) end
  save(); assert(V.Maim.has(V.person, k)) end
print("[4] injuries OK")

-- 5. what helps: every remedy works, and at the edge the game speaks first
do local p = life(12, 1955); local n = 0
  for k = 1, 4 do V.open("care", k); draw(); local list = V.Care.remedies(k); assert(#list >= 3)
    for i = 1, #list do fit(); p.energy, p.satiety, p.stress, p.health = 40, 30, 80, 50; p.rations = 2; V.elapsed = V.elapsed + 7; V.noEvents = true; V.open("care", k); list = V.Care.remedies(k); local r = list[i]; if r then local a, b, c2, d = p.energy, p.satiety, p.stress, p.health; r[2](); draw(); n = n + 1
      if V.screen == "care" and not tostring(r[1]):find(V.ru and "темп" or "down at", 1, true) then assert(p.energy ~= a or p.satiety ~= b or p.stress ~= c2 or p.health ~= d, "does nothing: " .. r[1]) end end; Scene.q = {}; V.EduLaw.prisonDays = 0 end end
  for k = 1, 4 do fit(); V.noEvents = false; Scene.q = {}; V.elapsed = V.elapsed + 40; if k == 1 then p.health = 25 elseif k == 2 then p.energy = 10 elseif k == 3 then p.satiety = 12 else p.stress = 85 end
    App.mods.care.day_step(p); assert(Scene.q[1] and Scene.q[1].k == "care_" .. k, "silent about " .. k)
    V.screen = "scene"; draw(); App.mods.care.day_step(p); assert(#Scene.q == 1)
    for o = 1, 4 do Scene.q = { { k = "care_" .. k, a = {} } }; p.cash = 100; assert(Scene.choose(o)); V.screen = "scene"; draw(); Scene.close() end; assert(V.screen == "care" and V.filter == k, "no page after the offer"); draw() end
  V.noEvents = true; print("[5] remedies tried: " .. n) end

-- 6. new happenings: every page, every answer, in both moods of luck
do local n, odd = 0, 0; local p = life(13, 1955); local cid = W.S(V.hero)
  V.Jobs.current = { cid = cid, roleId = 1, craftId = 24, posTitle = "x", tier = 2, employer = "y", basePay = 40, weeklyPay = 40, hireDay = 0, shiftsDone = 0, weeksWorked = 9, load = 2, lastShiftDay = -1 }
  for k, d in pairs(Scene.defs) do if k:sub(1, 2) == "q_" then for o = 1, #d.o do for _ = 1, 6 do fit(); p.traits.eye, p.traits.blind = nil, nil; Scene.q = { { k = k, a = { c = cid } } }; V.screen = "scene"; draw(); assert(Scene.choose(o), k); draw(); n = n + 1; Scene.q = {}; if not V.Jobs.current then V.Jobs.current = { cid = cid, roleId = 1, craftId = 24, posTitle = "x", tier = 2, employer = "y", basePay = 40, weeklyPay = 40, hireDay = 0, shiftsDone = 0, weeksWorked = 9, load = 2, lastShiftDay = -1 } end end end end end
  local D, met, seen = V.Days, 0, {}; V.noEvents = false; V.Habit.off = true
  for _ = 1, 52 do V.elapsed = V.elapsed + 7; fit(); Scene.q = {}; App.mods.days.week_end(p, {}); if Scene.q[1] then met = met + 1; seen[Scene.q[1].k] = 1 end end
  local kinds = 0; for _ in pairs(seen) do kinds = kinds + 1 end; Scene.q = {}; V.noEvents = true
  print("[6] answers read: " .. n .. "; stories in a year: " .. met .. ", different " .. kinds); assert(met >= 15 and kinds >= 12) end

-- 7. a run has a deadline: the weather asks for care, dawdling costs money
do local R, Jobs = V.Runs, V.Jobs; local sum = {}
  for mode = 1, 4 do local late, cash, n, hurt = 0, 0, 0, 0
    for q = 1, 60 do local p = life(40 + q % 8, 1955, 2); math.randomseed(q * 7); local best
      for cid, t in ipairs(W.Cities()) do if not t.ghost then Jobs.current = { cid = cid, roleId = 32, craftId = 19, posTitle = "x", tier = 2, employer = "y", basePay = 40, weeklyPay = 40, hireDay = -40, shiftsDone = 0, weeksWorked = 9, load = 2, lastShiftDay = -1 }; if #R.ways(cid, R.mode()) > 0 then best = cid; break end end end
      if best then V.hero = W.cityHex(best); V.Transit.syncHere(); V.date(q % 12 + 1); fit(); R.day = nil; V.Rules.seen.run = 1; V.screen = "run"; draw(); local o = R.offers(); local before = p.cash; assert(R.start(o[q % #o + 1]), V.err); local c = R.cur
        for _ = 1, 120 do if not R.cur or R.cur.at or not p.alive then break end; V.err = nil; c = R.cur; if rnd(5) == 1 then V.screen = "run"; draw() end
          if c.broken then V.Fix.hire(c, "run") elseif c.ev then R.answer(2) elseif c.fuel < 25 and R.here(c) then R.fill() elseif c.z >= 60 and R.halt() then else
            local slow = V.Sky.SLOW and c.sky and c.sky[c.i] and c.sky[c.i] > 1 and R.spare(c) > -20; R.go(mode < 4 and mode or slow and (c.sky[c.i] >= 3 and 1 or 2) or R.spare(c) > 25 and 2 or 3) end end
        n = n + 1; if c.late > 10 then late = late + 1 end; cash = cash + c.load; if p.inj then hurt = hurt + 1 end; R.cur = nil end end
    sum[mode] = { late * 100 // n, cash // n, hurt * 100 // n } end
  local N = { "slow", "steady", "fast", "by the weather" }; for m = 1, 4 do print(("[7] %s: late %d%%, cargo %d, hurt %d%%"):format(N[m], sum[m][1], sum[m][2], sum[m][3])) end
  assert(sum[1][1] > sum[3][1] + 20, "time does not matter"); assert(sum[2][1] > sum[4][1], "one speed for all weathers is the best"); assert(sum[3][2] < sum[4][2], "haste costs nothing") end
print("v39 fates PASSED, worst screen " .. top)
