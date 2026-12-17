-- v53: 4.1.0. Children as people and who goes on, prices by town, the table and the pleasures, dismissals, shares in other firms
local disk = {}
_G.__TEST = true
local W8 = dofile('tools/font_widths.lua')
local function font(n, b) return { measure = function(_, s) local w = 0; for _, c in utf8.codes(tostring(s)) do w = w + (W8[b][c] or 600) end; return math.ceil(w * n / 1000) end } end
_G.ctx = { storage = { read = function(_, k) return disk[k] end, write = function(_, k, v) disk[k] = v return true end, remove = function(_, k) disk[k] = nil return true end },
  fonts = { size = function(_, n) return font(n, 1) end, bold = function(_, n) return font(n, 2) end, small = font(20, 1) }, device = { battery = function() return { percent = 90 } end }, invalidate = function() end }
dofile(os.getenv('LIFE17_BUNDLE') or 'build/index-full.lua'); on_load(ctx)
local V = App.V; local W, S, F = V.World, V.Scene, V.Family
local bad, n, cmds, low, broken = 0, 0, 0, 0, nil
local g = setmetatable({ text = function(_, x, y, s) cmds = cmds + 1; s = tostring(s); if type(y) == 'number' and y > low then low = y end
  if s:find('Screen error') or s:find('Ошибка экрана') or s:find('nil', 1, true) or s:find('[{}]') then broken = (broken or '') .. s end end }, { __index = function() return function() cmds = cmds + 1 end end })
local function ok(c, s) n = n + 1; if not c then bad = bad + 1; if bad < 40 then print('FAIL ' .. tostring(s)) end end end
local function draw() cmds, low, broken = 0, 0, nil; on_draw(ctx, g); ok(not broken and cmds <= 980 and low <= 790, 'screen ' .. tostring(V.screen) .. ' ' .. cmds .. ' low ' .. low .. ' ' .. tostring(broken)) end
local p
local function life(seed, year)
  V.draft = tostring(seed); V.pending, V.nn, V.nd, V.start, V.originPick = 2, 2, 6, year or 1925, 1
  V.Hero.reroll(); App.mods.ui_shell.createLife(); V.Scene.q, V.Events.pending, V.Story.s, V.Story.pending, V.noEvents = {}, nil, nil, false, true; p = V.person; p.cash = 5000
end
local function clean(s, w) ok(type(s) == 'string' and not s:find('[{}<>|]') and not s:find('nil'), w .. ' leftover ' .. tostring(s)) end
local function crash(w) ok(not tostring(V.err):find('attempt') and not tostring(V.err):find('%.lua'), w .. ' crashed: ' .. tostring(V.err)); V.err = nil end
local function family()
  F.p = { n = 'Anna Belle', f = true, by = V.year - 30, cid = W.S(V.hero), love = 70, st = 3, seen = V.elapsed }
  F.kids = { { n = 'Ivo', f = false, b = V.elapsed - 9 * 365, by = V.year - 9, m = 3, d = 4, bond = 55, edu = 2 }, { n = 'Mila', f = true, b = V.elapsed - 26 * 365, by = V.year - 26, m = 5, d = 6, bond = 70, edu = 3, away = true, r = 2, cash = 300 } }
end
local function job() local c = W.S(V.hero); for _, v in ipairs(V.Jobs.listVacancies(c, nil, true)) do if (v.tier or 1) <= 2 then V.Jobs.current = nil; local okk = V.Jobs.apply(v); if okk then V.Jobs.current.weeksWorked = 40; return true end end end end
local PRE = { kn = 15, fd = 5, lx = 4, ax = 10, ve = 7 }
local SCR = { 'kid', 'upbring', 'table', 'luxe', 'stakes', 'jobs', 'week_plan', 'family', 'deals', 'go_walk' }
for _, ru in ipairs({ true, false }) do
  V.setRu(ru)
  local keys, cnt = {}, {}; for _, k in ipairs(S.names()) do local a = k:match('^(%a%a)_'); if PRE[a] then keys[#keys + 1] = k; cnt[a] = (cnt[a] or 0) + 1 end end
  for a, c in pairs(PRE) do ok(cnt[a] == c, a .. ' pages ' .. tostring(cnt[a])) end
  for _, k in ipairs(keys) do for i = 1, 4 do for pass = 1, 8 do
    life(pass % 10 + 1); V.noEvents = false; family(); F.sel = 1; job()
    for s = 1, 6 do p.stats[s] = (pass - 1) % 10 + 1 end; if pass == 7 then p.cash = 0 end
    V.Stake.s = { l = {} }; V.Stake.found('Bo Ray', false, 400, 50, pass * 10, nil, 3)
    if k == 'ax_shut' then V.Axe.s.old = V.Jobs.current end
    local n, f = V.Foe.somebody(nil, pass % 2 == 0)
    S.q = {}; ok(S.push(k, { n = n, f = f and true or false, c = W.S(V.hero), v = 50, m = '$50', s2 = 'thing', k = pass % 2 + 1, i = 1 }), 'push ' .. k); V.screen = 'scene'; V.err = nil
    local e = S.q[1]; local oo = S.options(e); if i > #oo then break end; draw(); clean(S.say(S.defs[k].x, e.a), k); clean(S.say(S.defs[k].t, e.a), k); for _, o in ipairs(oo) do clean(S.say(o[1], e.a), k .. ' label') end
    local done = S.choose(i); if done then crash(k .. i); clean(e.r, k .. i); V.screen = 'scene'; draw() else ok(V.err, k .. i .. ' silent refusal'); crash(k .. i) end
    ok(p.cash >= 0 and p.cash == p.cash // 1, k .. i .. ' cash ' .. tostring(p.cash)); for _, x in ipairs({ 'mood', 'stress', 'energy', 'health' }) do ok(p[x] >= 0 and p[x] <= 100, k .. i .. x .. p[x]) end; S.q = {}
    if pass < 3 then for _, s in ipairs(SCR) do V.screen = s; draw(); crash(s) end end
  end end end
end
V.setRu(true)
-- prices: a village is cheap and pays little, a capital is dear and pays more
do
  life(4, 1930); local Cv, food, rent, pay = V.Civic, {}, {}, {}
  for c, t in ipairs(W.Cities()) do if not t.ghost and t.d then
    local k = t.class; V.hero = W.cityHex(c)
    food[k] = food[k] or {}; food[k][#food[k] + 1] = V.Week.foodCost(4)
    rent[k] = rent[k] or {}; rent[k][#rent[k] + 1] = V.Items.weeklyRoomRent(t)
    local s, m = 0, 0; for _, v in ipairs(V.Jobs.listVacancies(c, nil, true)) do s = s + v.basePay; m = m + 1 end
    if m > 0 then pay[k] = pay[k] or {}; pay[k][#pay[k] + 1] = s / m end
  end end
  local function mean(l) local s = 0; for _, v in ipairs(l or {}) do s = s + v end; return l and #l > 0 and s / #l or nil end
  local lo, hi
  for k = 1, 5 do if food[k] then print(('class %d: food $%.1f/day, room $%.1f/wk, pay $%.1f/wk'):format(k, mean(food[k]), mean(rent[k]), mean(pay[k]) or 0)); lo = lo or k; hi = k end end
  ok(mean(food[lo]) < mean(food[hi]) * 0.75, 'food is no cheaper in a village'); ok(mean(rent[lo]) < mean(rent[hi]) * 0.7, 'rent'); ok((mean(pay[lo]) or 0) < (mean(pay[hi]) or 1), 'pay')
end
-- upbringing: nanny, schools, tutor, university, and what it costs
do
  life(2, 1920); family(); F.sel = 1; local K = V.Kin; local k = F.kids[1]; p.cash = 9000
  local c0 = F.weekCost(); V.hour = 8; ok(K.hire(), V.err); ok(K.school(k, 2), V.err); ok(K.tutor(k), V.err); ok(F.weekCost() > c0, 'the nanny is free')
  V.screen = 'kid'; draw(); V.screen = 'upbring'; draw(); ok(K.school(k, 3), V.err); V.screen = 'kid'; draw()
  local st = 0; for j = 1, 6 do st = st + K.fit(k).st[j] end
  for y = 1, 9 do V.year = V.year + 1; V.elapsed = V.elapsed + 365; App.emit('year_end', V.year); for w = 1, 3 do App.mods.kin.week_end(p) end end
  local st2 = 0; for j = 1, 6 do st2 = st2 + k.st[j] end; ok(st2 > st, 'school did not help'); ok(not k.sch, 'still at school at 18')
  ok(K.canUni(k), 'no university at 18'); k.st[4] = 7; ok(K.study(k, 2), V.err); ok(k.uni, 'not enrolled')
  for y = 1, 6 do V.year = V.year + 1; V.elapsed = V.elapsed + 365; App.emit('year_end', V.year) end; ok(k.edu == 4 and k.dear, 'no degree')
  for y = 1, 12 do V.year = V.year + 1; V.elapsed = V.elapsed + 365; App.emit('year_end', V.year) end
  print('grown child: ' .. K.job(k) .. ', savings ' .. tostring(k.cash) .. ', spouse ' .. tostring(k.sp and k.sp.n) .. ', children ' .. #(k.gk or {}))
  ok((k.cash or 0) > 1000, 'a grown child saves nothing'); V.screen = 'kid'; draw()
  F.p, F.kids = nil, {}; p.cash = 0; for w = 1, 4 do App.mods.kin.week_end(p) end; crash('poor')
end
-- who goes on: a child, a grown child, the spouse, a distant relation
for kind = 1, 4 do
  life(kind + 10, 1915); family(); job(); local old = p.name
  if kind == 3 then F.kids = {} elseif kind == 4 then F.kids = {}; F.p = nil end
  p.health = 0; V.Body.die('heart'); V.EduLaw.checkDeathBio(); crash('death'); V.screen = 'heir'; draw()
  local l = F.next(); local pick = kind == 1 and l[1] or kind == 2 and l[2] or l[#l]
  ok(kind ~= 3 or pick == 'sp', 'no spouse in the list'); ok(kind ~= 4 or pick == 'far', 'no distant relative')
  ok(F.continueAs(pick), 'continue ' .. kind .. ' ' .. tostring(V.err)); crash('heir ' .. kind); p = V.person
  ok(p.alive and p.name ~= old and p.cash > 0, 'heir ' .. kind .. ' ' .. p.name)
  print('heir ' .. kind .. ': ' .. p.name .. ', ' .. p.age .. ' y, $' .. p.cash .. ', job ' .. tostring(V.Jobs.current and V.Jobs.current.employer) .. ', spouse ' .. tostring(F.p and F.p.n) .. ', kids ' .. #F.kids)
  if kind == 3 then ok(#F.kids == 0 and p.sex == 2, 'the widow') end
  for _, s in ipairs({ 'place', 'family', 'deals', 'self' }) do V.screen = s; draw() end
  for w = 1, 6 do V.elapsed = V.elapsed + 7; V.Tale.last = -99; S.q = {}; App.emit('week_end', p, {}); if S.q[1] then S.choose(1); crash('after heir') end end
end
-- dismissals: a closing firm stays shut, stale knowledge is noticed
do
  life(5, 1950); V.noEvents = false; ok(job(), 'no job'); local A, j = V.Axe, V.Jobs.current; local e = j.employer
  A.rumour(j); A.s.rum.w = V.elapsed; A.s.rum.save = 0; S.q = {}; App.mods.axe.week_end(p); ok(not V.Jobs.current, 'still employed after the closure')
  ok(S.q[1] and S.q[1].k == 'ax_shut', 'no closure page'); local found; for _, v in ipairs(V.Jobs.listVacancies(j.cid, nil, true)) do if v.employer == e then found = 1 end end; ok(not found, 'a closed firm is hiring')
  ok(S.choose(1), V.err); crash('buy out'); ok(V.Jobs.current and #V.Stake.s.l > 0, 'the buy-out kept no job')
  j = V.Jobs.current; j.tier = 3; local f1 = A.fit(j); A.s.stu = V.elapsed - 365 * 8; local f2 = A.fit(j); ok(f2 < f1 - 10, 'old knowledge costs nothing')
  V.screen = 'jobs'; draw()
  local fired = 0
  for seed = 1, 30 do life(seed, 1950); V.noEvents = false; if job() then local jj = V.Jobs.current; jj.tier = 4; p.crafts[jj.craftId or 3] = 5; A.s.stu = V.elapsed - 3000
    for w = 1, 120 do V.elapsed = V.elapsed + 7; V.Tale.last = -99; S.q = {}; App.mods.axe.week_end(p); if S.q[1] then S.choose(3); crash('weak') end; if not V.Jobs.current or (V.Jobs.current.tier or 1) < 4 then fired = fired + 1; break end end end end
  print('the unskilled lost the post in ' .. fired .. ' of 30 lives'); ok(fired >= 12, 'nobody is fired')
end
-- shares: on average they grow, and some go bust
do
  life(6); local St = V.Stake; local sum, bust, rich = 0, 0, 0
  for k = 1, 2000 do local q = { v = 1000, q = 20 + k % 60, t = 0, dv = 0 }; local mult = 0
    for h = 1, 6 do local r = St.step(q); if r == 'bust' then bust = bust + 1; q.v = 0; break end end; sum = sum + q.v + q.dv; if q.v + q.dv > 4000 then rich = rich + 1 end end
  print(('shares: 3 years, mean %.2f of the money, bust %d%%, x4 %d%%'):format(sum / 2000000, bust // 20, rich // 20)); ok(sum / 2000000 > 1.05 and sum / 2000000 < 1.6, 'shares do not pay'); ok(bust > 100, 'no risk')
  p.cash = 50000; for q = 1, 3 do V.Know.addContact('Pal Friend ' .. q, 'friend', W.S(V.hero), 60) end; V.noEvents = false
  local asked = 0; for w = 1, 200 do V.elapsed = V.elapsed + 7; V.Tale.last = -99; S.q = {}; App.mods.stake.week_end(p); if S.q[1] then asked = asked + 1; S.choose(1); crash('share ' .. S.q[1].k) end end
  ok(asked >= 3, 'nobody asks to invest ' .. asked); St.s.l = {}; St.found('Al', false, 100, 50, 60); V.screen = 'stakes'; draw(); ok(St.sell(1), 'cannot sell')
end
-- the table and the pleasures in every town class
do
  for seed = 1, 4 do life(seed, 1960); p.cash = 90000; p.housing = 'own'
    for c, t in ipairs(W.Cities()) do if not t.ghost and t.class == seed + 1 then V.hero = W.cityHex(c); V.Transit.syncHere(); break end end
    V.Week.foodPlan = 40; local c0 = p.cash; V.UI.live(7); ok(p.cash < c0, 'the cook is free') -- before a cruise takes the hero to sea
    for _, i in ipairs(V.Feast.open()) do V.hour, V.minute = 8, 0; p.energy = 90; S.q = {}; V.Feast.go(i); crash('luxe ' .. i); V.screen = 'luxe'; draw(); if S.q[1] then V.screen = 'scene'; draw(); S.choose(1); crash('lx') end end
    for _, pl in ipairs(V.Week.PLANS) do V.Week.foodPlan = pl; V.screen = 'table'; draw(); V.screen = 'week_plan'; draw() end
  end
end
-- everything comes back after a save
do
  life(8); family(); job(); V.Kin.fit(F.kids[2]); V.Kin.s.nan = { n = 'Nan' }; V.Stake.found('Al', false, 100, 50, 60); V.Axe.s.st = 2; V.Feast.s.run = 5; V.Week.foodPlan = 15
  V.screen = 'place'; assert(V.Store.saveSlot(2, true)); for _, m in ipairs({ 'kin', 'stake', 'axe', 'feast' }) do App.mods[m].reset() end; assert(V.Store.loadSlot(2))
  print('load', V.Kin.s.nan and V.Kin.s.nan.n, #V.Stake.s.l, V.Axe.s.st, V.Feast.s.run, V.Week.foodPlan, F.kids[2] and F.kids[2].st); ok(V.Kin.s.nan and V.Kin.s.nan.n == 'Nan' and #V.Stake.s.l == 1 and V.Axe.s.st == 2 and V.Feast.s.run == 5 and V.Week.foodPlan == 15 and F.kids[2].st, 'lost on load')
end
print('v53: checks ' .. n .. ', failures ' .. bad); os.exit(bad == 0 and 0 or 1)
