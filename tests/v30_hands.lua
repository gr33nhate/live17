-- tests/v30_hands.lua: every hand task is drawn, can be won and can be lost, and survives saving
_G.__TEST = true
local disk, texts, count = {}, {}, 0
local function f() return { draw = function(_, g, x, y, s) texts[#texts + 1] = tostring(s) end, measure = function(_, s) return #tostring(s) * 6 end, height = function() return 20 end } end
local g = setmetatable({}, { __index = function(_, k) return function(_, p) count = count + 1; if k == "polyline" then assert(#p <= 122 and #p >= 4 and #p % 2 == 0, "polyline " .. #p) end end end })
_G.ctx = { storage = { read = function(_, k) return disk[k] end, write = function(_, k, v) disk[k] = v; return true end }, fonts = { size = f, bold = f, small = f() },
  layers = { create = function() return { draw = function(_, fn) fn(g) end } end }, device = { battery = function() return { percent = 90 } end }, invalidate = function() end }
dofile(os.getenv("LIFE17_BUNDLE") or "build/index-full.lua"); on_load(ctx)
local V = App.V; local W, H, Jobs = V.World, V.Hands, V.Jobs
local top = 0
local function draw() texts = {}; count = 0; on_draw(ctx, g); assert(not table.concat(texts, " "):find("Ошибка экрана"), V.screen .. ": " .. table.concat(texts, " | ")); assert(count < 980, V.screen .. " " .. count); top = math.max(top, count)
  for i = 1, V.hitCount do local h = V.hits[i]; assert(h[2] + h[4] <= 800, V.screen .. " below the edge"); for k = i + 1, V.hitCount do local b = V.hits[k]
    if h[6] ~= "vessel" and b[6] ~= "vessel" and h[6] ~= "board" and b[6] ~= "board" then assert(math.min(h[1] + h[3], b[1] + b[3]) - math.max(h[1], b[1]) <= 6 or math.min(h[2] + h[4], b[2] + b[4]) - math.max(h[2], b[2]) <= 6, (H.cur and H.cur.k or "") .. " overlap " .. tostring(h[6]) .. " / " .. tostring(b[6])) end end end end
-- press a button by its label, or the n-th hit with this label
local function press(label, n) draw(); n = n or 1
  for i = 1, V.hitCount do local h = V.hits[i]; if tostring(h[6] or "") == label or (h[6] and tostring(h[6]):find(label, 1, true) == 1) then n = n - 1; if n == 0 then on_touch(ctx, { type = "tap", kind = "tap", x = h[1] + h[3] / 2, y = h[2] + h[4] / 2 }) return true end end end
  error("no button " .. label .. " on " .. V.screen .. ": " .. table.concat(texts, " | ")) end
local hitAt = function(x, y) draw(); for i = V.hitCount, 1, -1 do local h = V.hits[i]; if x >= h[1] and x < h[1] + h[3] and y >= h[2] and y < h[2] + h[4] then h[5](); return true end end error("nothing at " .. x .. "," .. y) end
local function fire(label, n) draw(); n = n or 1; for i = 1, V.hitCount do local h = V.hits[i]; if h[6] and tostring(h[6]):find(label, 1, true) == 1 then n = n - 1; if n == 0 then h[5](); return true end end end error("no " .. label .. ": " .. table.concat(texts, " | ")) end
V.draft = "77"; V.pending, V.nn, V.nd, V.start, V.originPick = 2, 2, 7, 1934, 1; V.Hero.reroll(); App.mods.ui_shell.createLife(); V.Story.pending = false; V.Story.s = nil; V.noEvents = true
local p = V.person; local cid = W.S(V.hero)
local function job(role, craft) Jobs.current = { cid = cid, roleId = role, craftId = craft, posTitle = "Работник", tier = 2, employer = "y", basePay = 40, weeklyPay = 40, hireDay = -40, shiftsDone = 0, weeksWorked = 9, load = 2, lastShiftDay = -1 } end
local S = {}
local function row(y0, i) return y0 + i end
S.cut = function(c, good)
  for _ = 1, 90 do if c.stars then return end
    local worst, held; for k = 1, 7 do if c.v[k] == 1 and (not worst or c.s[k] > c.s[worst]) then worst = k elseif c.v[k] == 2 then held = k end end
    local free = H.G.cut.clamps(c) > 0
    if good and c.blood < 60 and c.drip > 0 then fire(V.ru and "Капельница" or "Drip")
    elseif good and c.sleep <= 1 and c.ether > 0 then fire(V.ru and "Эфир" or "Ether")
    elseif (good or c.st >= 3) and (worst or held and c.st >= 3) then fire("vessel " .. (worst and free and worst or held or worst))
    else fire(tostring(c.st + 1)) end end end
S.dx = function(c, good)
  for k = 1, good and c.max or 1 do fire(({ V.ru and "Дышите" or "Breathe", V.ru and "Измерим" or "Let us", V.ru and "Где" or "Where", V.ru and "Возьмём" or "A drop", V.ru and "Скажите" or "Say", V.ru and "Что" or "What" })[k]) end; assert(#c.seen == (good and c.max or 1), "exams " .. #c.seen)
  fire(V.ru and "Справочник" or "Handbook"); draw(); fire(V.ru and "К больному" or "Back"); fire(V.ru and "Поставить" or "Give a")
  for _, i in ipairs(c.o) do if (i == c.ill) == good then draw(); local seen = 0; for h = 1, V.hitCount do local b = V.hits[h]; if b[4] == 54 and (b[3] == 228 or b[3] == 464) then seen = seen + 1; if seen == _ then b[5](); return end end end end end end
S.scale = function(c, good) for _ = 1, 3 do if good then
    local need, n = c.need[c.i], #c.w; local at
    for code = 0, 3 ^ n - 1 do local s, q, t = 0, code, {}; for k = 1, n do t[k] = q % 3 - 1; q = q // 3; s = s + t[k] * c.w[k] end; if s == need then at = t; break end end
    assert(at, "cannot be weighed " .. need); for k = 1, n do if at[k] ~= 0 then fire((at[k] < 0 and "left " or "right ") .. k) end end end
  fire(V.ru and "Всыпать" or "Pour") end end
S.pipes = function(c, good) for _ = 1, 400 do if c.stars then return end
    local done = false
    -- brute force along a depth-first walk over the orientations
    local function solve(i, from, seen)
      if seen[i] then return end; seen[i] = true
      for n = 0, 3 do local m = c.m[i]; for _ = 1, n do m = ((m << 1) & 15) | (m >> 3) end
        if m & (1 << (from - 1)) ~= 0 then for d = 1, 4 do if d ~= from and m & (1 << (d - 1)) ~= 0 then
          if i == c.w * c.h and d == 2 then return { { i, n } } end
          local x, y = (i - 1) % c.w + ({ 0, 1, 0, -1 })[d], (i - 1) // c.w + ({ -1, 0, 1, 0 })[d]
          if x >= 0 and x < c.w and y >= 0 and y < c.h then local r = solve(1 + x + y * c.w, (d + 1) % 4 + 1, seen); if r then r[#r + 1] = { i, n }; return r end end
        end end end end
      seen[i] = nil end
    local r = assert(solve(1, 4, {}), "no way through"); if not good then for _ = 1, 4 do fire("piece", 1) ; if c.stars then return end end; good = true
    else for _, q in ipairs(r) do for _ = 1, q[2] do if c.stars then return end; fire("piece", q[1]) end end end end end
S.lathe = function(c, good) for _ = 1, 12 do if c.stars then return end; draw(); local k = good and (c.over > 12 and 1 or c.over > 5 and 2 or 3) or 1
    local n = 0; for h = 1, V.hitCount do local b = V.hits[h]; if b[4] == 92 then n = n + 1; if n == k then b[5](); break end end end end end
S.till = function(c, good) local COIN = { 1, 5, 10, 25, 50, 100, 200 }; local NM = { "1 ", "5 ", "10 ", "25 ", "50 ", "$1", "$2" }; if not V.ru then NM = { "1c", "5c", "10c", "25c", "50c", "$1", "$2" } end
  for _ = 1, 3 do local need = c.q[c.i][2] - c.q[c.i][1]; if good then for i = 7, 1, -1 do while need >= COIN[i] do fire(NM[i]); need = need - COIN[i] end end else fire("$2") end; fire(V.ru and "Отдать" or "Give") end end
S.ledger = function(c, good) for _ = 1, 3 do if c.stars then return end; fire("line", good and c.bad or c.bad % 6 + 1) end end
S.order = function(c, good) draw(); fire(V.ru and "Запомнил" or "Got it"); for k = 1, #c.s do draw(); local want = good and c.s[k] or 1; local n = 0; for h = 1, V.hitCount do local b = V.hits[h]; if b[4] == 84 then n = n + 1; if n == want then b[5](); break end end end end end
S.truth = function(c, good) for _ = 1, 2 do if c.stars then return end; draw(); local want = good and c.who or c.who % 4 + 1; local n = 0; for h = 1, V.hitCount do local b = V.hits[h]; if b[3] == 464 and b[4] == 92 then n = n + 1; if n == want then b[5](); break end end end end end
S.field = function(c, good) if good then for k = 2, #c.best do local n, want = 0, c.best[k]; for i = 1, want do n = n + c.free[i] end; fire("cell", n) end else fire(V.ru and "Оставить" or "Leave") end end
local stars = {}
for _, t in ipairs({ { "cut", 14, 12 }, { "dx", 13, 12 }, { "scale", 56, 12 }, { "pipes", 40, 18 }, { "lathe", 1, 3 }, { "lathe", 1, 4 }, { "lathe", 1, 2 }, { "lathe", 1, 1 }, { "till", 1, 9 }, { "ledger", 1, 11 }, { "order", 1, 20 }, { "order", 1, 23 }, { "truth", 1, 24 }, { "field", 1, 8 }, { "field", 1, 10 } }) do
  for lv = 1, 3 do for n = 1, 12 do
    job(t[2], t[3]); p.energy, p.alive = 90, true; p.crafts[t[3]] = ({ 5, 45, 90 })[lv]
    H.cur = nil; H.last = -99; V.screen = "jobs"; draw(); assert(H.start(t[1])); local c = H.cur
    fire(V.ru and "Начать" or "Begin")
    if n == 1 then draw(); assert(V.Store.saveSlot(1, true)); assert(V.Store.loadSlot(1)); p = V.person; V.noEvents = true; V.screen = "hands"; draw(); c = H.cur; assert(c and c.k == t[1]) end
    S[t[1]](c, n % 3 ~= 0); assert(c.stars, t[1] .. " did not end"); draw(); stars[t[1]] = stars[t[1]] or { {}, {} }; local q = stars[t[1]][n % 3 ~= 0 and 1 or 2]; q[#q + 1] = c.stars
    fire(V.ru and "Дальше" or "Go on"); assert(V.screen == "jobs" and not H.cur)
  end end
end
for k, s in pairs(stars) do local a, b = 0, 0; for _, v in ipairs(s[1]) do a = a + v end; for _, v in ipairs(s[2]) do b = b + v end; a, b = a / #s[1], b / #s[2]; print(string.format("    %-7s with care %.2f, carelessly %.2f", k, a, b)); assert(a > b + 0.4 and a >= 1.6, k .. " does not reward skill") end
-- every illness can be told from every other, and one suspect list never hides twins
for a = 1, #H.ILL do for b = a + 1, #H.ILL do local same = true; for k = 2, 7 do if H.ILL[a][k] ~= H.ILL[b][k] then same = false end end; assert(not same, "twins " .. a .. " " .. b) end end
-- the call comes by itself
V.noEvents = false; job(1, 3); H.next = 0; H.last = -99; H.cur = nil; V.Scene.q = {}
for _ = 1, 10 do V.Scene.q = {}; H.next = 0; H.last = -99; Jobs.current.weeksWorked = 5; App.mods.hands.week_end(p); if V.Scene.q[1] then break end end
assert(V.Scene.q[1] and V.Scene.q[1].k == "hand_call"); V.screen = "scene"; draw(); V.Scene.choose(1); assert(V.screen == "hands", V.screen); draw()
-- losing the job drops the task
Jobs.current = nil; App.mods.hands.week_end(p); V.screen = "hands"; draw()
print("v30 hands PASSED, worst screen " .. top)
