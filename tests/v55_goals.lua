-- v55: 4.2.0. Life goals and what they leave to the heir, the family tree, a smaller start, a child who defends you in court, a friend turned enemy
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

for _, ru in ipairs({ true, false }) do
  V.setRu(ru)
  -- a smaller start: 24 points, nobody born above 7
  for s = 1, 40 do
    V.seq = s; local c = V.Hero.reroll(); local t = 0
    for i = 1, 6 do t = t + c.stats[i]; ok(c.stats[i] >= 2 and c.stats[i] <= 7, 'born stat ' .. c.stats[i]) end
    ok(t == 24 and V.Hero.freePoints(c) == 0, 'start sum ' .. t)
  end
  V.candidate = V.Hero.reroll(); V.screen = 'creator'; draw()
  -- goals: three, unchangeable, and each reached one makes the heir stronger
  life(21, 1930); family(); p.cash = 0
  for _, k in ipairs(F.kids) do k.done = k.done or F.kidAge(k) end
  V.screen = 'aims'; draw(); crash('goals empty')
  local G = V.Goal
  ok(G.chosen() == 0, 'goals at birth')
  local cap, uni, old = 1, 4, 10
  ok(G.take(cap) and G.take(uni) and G.take(old), 'take goals ' .. tostring(V.err)); V.err = nil
  ok(not G.take(2), 'a fourth goal'); V.err = nil
  ok(G.chosen() == 3, 'three goals'); V.screen = 'aims'; draw(); crash('goals')
  V.screen = 'deals'; draw(); crash('deals')
  p.cash = 9000000; p.edu = 4
  App.emit('week_end', p, {})
  ok(G.done('cap') and G.done('uni') and not G.done('old'), 'goals reached ' .. tostring(G.done('cap')) .. ' ' .. tostring(G.done('uni')))
  ok(type(V.err) == 'string' and V.err:find('+1', 1, true), 'goal news ' .. tostring(V.err)); V.err = nil
  V.screen = 'aims'; draw(); crash('goals done')
  -- the heir is born stronger: chance (6) and mind (4)
  local k = F.kids[2]; V.Kin.fit(k); local before = { table.unpack(k.st) }
  for i = 1, 6 do before[i] = math.max(2, math.min(9, before[i])) end
  p.health = 0; V.Body.die('heart'); V.EduLaw.checkDeathBio(); crash('death'); V.screen = 'heir'; draw()
  ok(F.continueAs(2), 'heir ' .. tostring(V.err)); crash('heir'); p = V.person
  ok(p.stats[6] == math.min(10, before[6] + 1) and p.stats[4] == math.min(10, before[4] + 1) and p.stats[1] == before[1], 'gift ' .. table.concat(p.stats, ',') .. ' from ' .. table.concat(before, ','))
  ok(G.chosen() == 0, 'goals start anew for the heir')
  ok(V.Odds.cap(4) >= p.stats[4], 'the gift is under the cap')
  -- the tree with ancestors, the couple, children and grandchildren
  F.kids = { { n = 'Ada', f = true, b = V.elapsed - 30 * 365, by = V.year - 30, m = 1, d = 1, bond = 60, edu = 4, uni = { k = 1, y = V.year - 8 }, away = true, r = 3, craft = 14,
    done = 30, sp = { n = 'Leo Mart', f = false, by = V.year - 32 }, gk = { { n = 'Tim', f = false, by = V.year - 4, b = V.elapsed - 1500 } } } }
  F.p = { n = 'Ola Kern', f = true, by = V.year - 50, cid = W.S(V.hero), love = 70, st = 3, seen = V.elapsed }
  V.screen = 'hero'; V.filter = 4; draw(); crash('tree')
  local tapped
  for i = 1, V.hitCount do local h = V.hits[i]; if h[2] > 330 and h[2] < 470 and h[1] < 470 then tapped = h end end
  ok(tapped, 'no child cell in the tree'); if tapped then tapped[5](tapped[1] + 2, tapped[2] + 2); ok(V.screen == 'kid', 'the cell opens ' .. V.screen) end
  -- the daughter knows the law and defends a parent for free
  ok(V.Kin.lawyer() == F.kids[1], 'a lawyer child')
  local lc = { charge = 'x', dueDay = V.elapsed + 10, fine = 10 }
  V.Kin.defend(lc, F.kids[1]); ok(lc.hasLawyer and lc.kin == 'Ada' and lc.star == 1, 'the child defends')
  F.kids[1].bond = 10; local lc2 = { charge = 'x', dueDay = V.elapsed + 10, fine = 10 }; V.Kin.defend(lc2, F.kids[1]); ok(not lc2.hasLawyer, 'a cold child still defends'); V.err = nil
  -- a friend taken to court after a ruin may become an enemy for life
  local made = 0; V.noEvents = false
  for t = 1, 30 do
    V.Foe.e = nil; S.q = {}; V.Tale.last = -99; local pushed = S.push('ve_bust', { n = 'Bo Ray', f = false, v = 100, s2 = 'Cafe', c = W.S(V.hero) }); ok(pushed, 'push bust ' .. tostring(V.screen) .. ' ' .. tostring(p.alive)); if not pushed then break end; V.screen = 'scene'
    local e = S.q[1]; local oo = S.options(e)
    local i; for j, o in ipairs(oo) do local t = S.say(o[1], e.a); if t:find('суд') or t:find('court') then i = j end end
    ok(i, 'no court option'); if not i then break end
    S.choose(i); crash('bust'); if V.Foe.alive() and V.Foe.e.why == 'bust' then made = made + 1 end; S.q = {}
  end
  ok(made >= 3 and made <= 20, 'friend turned enemy ' .. made .. ' of 30')
  V.screen = 'foe'; draw(); crash('foe screen')
end
print('v55: checks ' .. n .. ', failures ' .. bad)
os.exit(bad == 0 and 0 or 1)
