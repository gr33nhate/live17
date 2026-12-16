-- tests/lives.lua: ordinary lives played by a simple player: a room, a job, promotions, evening study, doctors, small decisions.
-- Prints how long people live, what they die of, what they earn and how often something happens
_G.__TEST = true
local disk = {}
_G.ctx = { storage = { read = function(_, k) return disk[k] end, write = function(_, k, v) disk[k] = v; return true end }, device = { battery = function() return { percent = 90 } end }, invalidate = function() end }
dofile(os.getenv("LIFE17_BUNDLE") or "build/index-full.lua"); on_load(ctx)
local V = App.V; local W, Items, Week, Jobs, Edu, Hero, Scene, Body, Know = V.World, V.Items, V.Week, V.Jobs, V.EduLaw, V.Hero, V.Scene, V.Body, V.Know
local N, YEARS = tonumber(arg and arg[1]) or 24, tonumber(arg and arg[2]) or 12
local log = os.getenv("LOG")
local function rnd(n) return math.random(n) end
math.randomseed(5)
local causes, sum = {}, { y = 0, dead = 0, cash = 0, jobs = 0, scenes = 0, weeks = 0, idle = 0, fired = 0, quiet = 0, pay0 = 0, pay1 = 0, ail = 0 }
local kinds, broke = {}, 0
local function rest() V.hour, V.minute = 8, 0 end
local function answer(care)
  local n = 0
  for _ = 1, 40 do
    if V.Jobs.pendingEvent then local o = Jobs.pendingEvent.opts; n = n + 1; kinds.shift = (kinds.shift or 0) + 1; Week.resolveShiftChoice(o[rnd(#o)][2])
    elseif V.Biz.pendingEvent then V.Biz.pendingEvent.opts[1][2]()
    elseif V.Social.pendingReq then n = n + 1; kinds.friend = (kinds.friend or 0) + 1; V.screen = "friend_req"; on_draw(ctx, setmetatable({}, { __index = function() return function() return 10 end end })); V.hits[V.hitCount][5](0, 0); V.Social.pendingReq = nil
    elseif Scene.q[1] then local e = Scene.q[1]; n = n + 1; kinds[e.k] = (kinds[e.k] or 0) + 1
      local o = #Scene.options(e); local s = care and ({ b_gas = 2, b_mush = 2, b_roof = 2, b_river = 2, b_side = 1, b_heart = 1, b_dog = 1, b_bone = 1 })[e.k] or rnd(o)
      for k = 0, o - 1 do if e.r or Scene.choose((s + k - 1) % o + 1) then break end end
      if V.person.alive then Scene.close() else return n end
    elseif V.Events.pending then n = n + 1; kinds.world = (kinds.world or 0) + 1; V.Events.pending = nil
    elseif V.Story.pending then V.Story.pending = false
    else break end
    V.err = nil
  end
  return n
end
for i = 1, N do
  local year = ({ 1925, 1936, 1955, 1975, 1995 })[i % 5 + 1]
  V.setRu(true); V.draft = tostring(1000 + i); V.pending, V.nn, V.nd, V.start = 1, 2, 5, year; V.originPick = i % #V.Story.ORIGINS + 1
  Hero.reroll(); V.candidate.age = ({ 19, 28, 41, 55, 67 })[(i * 3) % 5 + 1]
  App.mods.ui_shell.createLife(); local p = V.person
  local care = i % 3 ~= 0
  local quiet, start, pay0 = 0, Hero.age(p), nil
  local w = 0
  if V.Story.s then V.Story.s.off = true; V.Story.s.pend = false end; V.Story.pending = false
  while p.alive and w < YEARS * 52 do
    w = w + 1
    local cid = W.S(V.hero)
    local n = answer(care)
    if not p.alive then break end
    cid = W.S(V.hero)
    if cid and not W.Cities()[cid].ghost and V.EduLaw.prisonDays == 0 and not (V.Trip and V.Trip.cur) then
      if p.housing == "none" or p.housing == "relatives" and w > 20 then if p.cash > 12 and not Items.startLease(cid, p.cash > 60 and "room" or "dorm") then Items.startLease(cid, "dorm") end end
      if not Jobs.current or w % 13 == 0 then
        local best, bp
        for _, v in ipairs(Jobs.listVacancies(cid, 1, true)) do local ok = Jobs.evaluate(p, v); local pay = v.pay or v.weeklyPay or v.basePay or 0; if ok and (not best or pay > bp) then best, bp = v, pay end end
        for c = 2, 3 do for _, v in ipairs(Jobs.listVacancies(cid, c, true)) do local ok = Jobs.evaluate(p, v); local pay = v.pay or v.weeklyPay or v.basePay or 0; if ok and (not best or pay > bp) then best, bp = v, pay end end end
        if best and (not Jobs.current or bp > Jobs.current.weeklyPay * 1.1) then if Jobs.current then Jobs.quit() end; rest(); if Jobs.apply(best) then sum.jobs = sum.jobs + 1; pay0 = pay0 or Jobs.current.weeklyPay end end
        local pr = Jobs.current and Jobs.findPromotion(); if pr then Jobs.apply(pr) end
      end
      if V.Days.off ~= LASTOFF then LASTOFF = V.Days.off; if LASTOFF then sum.fired = sum.fired + 1 end end
      if not Jobs.current then sum.idle = sum.idle + 1 end
      rest()
      if (p.illness or 0) > 0 then if not Edu.visitClinic(cid) then Edu.charityVisit(cid) end end
      if care then rest(); if p.inj and not p.inj.c then Body.heal() end; for _, e in ipairs(p.ail or {}) do if e.v and p.alive then rest(); Body.treat(e.k) end end; if w % 52 == 0 then rest(); Body.exam() end end
      if not p.alive then break end
      if not Edu.course and w % 26 == 5 and p.cash > 80 then local c = Edu.availableCourse(cid); if c then Edu.enroll(c, false) end end
    end
    V.Week.tempo = "normal"; V.err = nil
    if p.cash < 5 then broke = broke + 1 end
    Week.remainingDays = 0; Week.acc = nil
    Week.advanceTurn(7)
    for _ = 1, 12 do n = n + answer(care); if p.alive and Week.remainingDays > 0 then Week.advanceTurn() else break end end
    sum.scenes = sum.scenes + n; if n == 0 then sum.quiet = sum.quiet + 1 end
  end
  do local key = (care and 'careful ' or 'careless ') .. (start < 40 and 'under 40' or start < 60 and '40-59' or '60+'); BY = BY or {}; local b = BY[key] or { 0, 0 }; BY[key] = b; b[1] = b[1] + w / 52; if not p.alive then b[2] = b[2] + 1 end end
  sum.weeks = sum.weeks + w; sum.y = sum.y + w / 52; sum.ail = sum.ail + #(p.ail or {})
  if not p.alive then sum.dead = sum.dead + 1; local c = p.deathCause or "?"; causes[c] = (causes[c] or 0) + 1 end
  sum.cash = sum.cash + p.cash; sum.pay0 = sum.pay0 + (pay0 or 0); sum.pay1 = sum.pay1 + (Jobs.current and Jobs.current.weeklyPay or 0)
  if log then print(i, year, "age " .. start .. "->" .. Hero.age(p), p.alive and "alive" or Edu.epitaph(), "$" .. p.cash, "edu " .. p.edu, Jobs.current and Jobs.current.posTitle .. " $" .. Jobs.current.weeklyPay or "-", "kids " .. #(V.Family.kids or {})) end
end
print(string.format("lives %d, years %.0f, died %d (%.1f%% a year), weeks without a job %.0f%%, penniless %.0f%%", N, sum.y, sum.dead, sum.dead / sum.y * 100, sum.idle / sum.weeks * 100, broke / sum.weeks * 100))
print(string.format("pay %.0f -> %.0f, cash at the end %.0f, jobs per life %.1f, something happens in %.0f%% of weeks (%.2f pages a week)", sum.pay0 / N, sum.pay1 / N, sum.cash / N, sum.jobs / N, 100 - sum.quiet / sum.weeks * 100, sum.scenes / sum.weeks))
local c = {}; for k, v in pairs(causes) do c[#c + 1] = k .. " " .. v end; table.sort(c); print("died of: " .. table.concat(c, ", "))
c = {}; for k, v in pairs(kinds) do c[#c + 1] = { v, k } end; table.sort(c, function(a, b) return a[1] > b[1] end); local s = ""; for k = 1, math.min(22, #c) do s = s .. c[k][2] .. " " .. c[k][1] .. ", " end; print(#c .. " kinds of pages: " .. s)

for k, b in pairs(BY) do print(string.format('  started %s: %.1f%% a year (%d of %.0f years)', k, b[2] / b[1] * 100, b[2], b[1])) end
print(string.format("laid off once in %.1f years", sum.y / math.max(1, sum.fired)))
