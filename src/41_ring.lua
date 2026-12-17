-- 41_ring.lua: boxing, wrestling and fights in a cellar. Every exchange is a guess at what the other will do; strength, agility and breath decide the rest
local V = App.V
local fl, min, max, round, clamp = App.math.fl, App.math.min, App.math.max, App.math.round, App.math.clamp
local L, roll = V.L, V.roll
local W, Hero, Scene, Week, O = V.World, V.Hero, V.Scene, V.Week, V.Odds
local dice = Scene.dice
local function T(v) return L(v[1], v[2]) end
local function now() return V.elapsed or 0 end
local M = {}
V.Ring = M
-- w, l wins and losses; r[kind] = rung reached; last = day of the last fight; f = the fight going on; ch[kind] champion
local S
local function blank() return { w = 0, l = 0, r = { 0, 0, 0 }, last = -9, ch = {}, won = 0 } end
S = blank()
function M.get() return S end

-- kind: name, what, the weight of strength/endurance/dexterity, least class of town, hurt, pay
local KIND = {
  { {'Бокс','Boxing'}, {'Перчатки, судья и гонг. Ценят быстрых.','Gloves, a referee and a gong. The quick do well.'}, { 0.9, 0.9, 1.2 }, 2, 0.7, 1 },
  { {'Борьба','Wrestling'}, {'Ковёр, захваты, честные правила. Ценят сильных.','A mat, holds and fair rules. The strong do well.'}, { 1.4, 1, 0.6 }, 1, 0.5, 0.8 },
  { {'Бои в подвале','Cellar fights'}, {'Без правил и без врача. Платят втрое, за дверью полиция.','No rules and no doctor. Triple pay, police behind the door.'}, { 1.1, 1, 0.9 }, 1, 1.3, 3 },
}
M.KIND = KIND
local FOE = {
  { {'Студент в очках','A student in glasses'}, {'очки снял, противника не видит','took off his glasses and cannot see you'} }, { {'Пекарь Савва','Savva the Baker'}, {'месит всё, что попадёт под руки','kneads whatever comes to hand'} }, { {'Почтальон Рысь','Lynx the Postman'}, {'за него болеют все собаки района','every dog of the district cheers for him'} },
  { {'Грузчик Тихон','Tikhon the Docker'}, {'молчит, потому что считает удары','silent, because he counts the blows'} }, { {'Мельник Жернов','Millstone the Miller'}, {'глух на оба уха, гонга не слышит','deaf in both ears, cannot hear the gong'} }, { {'Матрос Якорь','Anchor the Sailor'}, {'качается даже на суше','sways even on dry land'} },
  { {'Кузнец Громов','Gromov the Smith'}, {'здоровается так, что пальцы потом находят','shakes hands so that fingers are found later'} }, { {'Мясник Глыба','Boulder the Butcher'}, {'перед боем извиняется','apologises before the fight'} }, { {'Чемпион Железный Марк','Iron Mark the Champion'}, {'проиграл один раз, часам','lost once, to a clock'} },
}
local MOVE = { { {'Быстрый удар','Quick blow'}, {'Сильный удар','Heavy blow'}, {'Защита','Cover'}, {'Уклон','Dodge'} }, { {'Захват','Hold'}, {'Бросок','Throw'}, {'Упор','Stand firm'}, {'Выворот','Twist out'} } }
local TELL = { {'подался вперёд на носках','leans forward on his toes'}, {'отводит плечо далеко назад','draws his shoulder far back'}, {'поджал локти и втянул голову','tucks in his elbows and his head'}, {'покачивается и смотрит на ваши руки','sways and watches your hands'} }
local function names(f) return f.k == 2 and MOVE[2] or MOVE[1] end
function M.foe(kind) local n = min(9, S.r[kind] + 1); return n, FOE[n], 2 + n * 1.05 + (kind == 3 and 0.5 or 0) end
function M.prize(cid, kind) local n = M.foe(kind); local wage = V.Civic.meanWeeklyWage(W.Cities()[cid]) or 20; return max(3, round(wage / 5 * (0.8 + n * 0.45) * KIND[kind][6] * (0.8 + O.s(5) * 0.04))) end
function M.can(kind)
  local p, cid = V.person, W.S(V.hero); local t = cid and W.Cities()[cid]
  if not t or t.ghost then return false, L('Драться здесь не с кем.', 'There is nobody to fight here.') end
  if t.class < KIND[kind][4] then return false, L('Ринга в этом городе нет.', 'This town has no ring.') end
  if now() - S.last < 5 then return false, L('Синяки ещё не сошли. Дней до боя: ', 'The bruises are still there. Days to the next fight: ') .. 5 - (now() - S.last) .. '.' end
  if V.Maim and V.Maim.any(p) then return false, L('Врач у двери пожал вам плечо: на ринг нельзя.', 'The doctor at the door shook your shoulder: no ring for you.') end
  if p.inj then return false, L('С травмой не выпустят.', 'They will not let you in with an injury.') end
  if p.health < 45 then return false, L('Врач у двери качает головой: здоровья меньше 45.', 'The doctor at the door shakes his head: health below 45.') end
  if p.energy < 35 then return false, L('Нужно хотя бы 35 бодрости.', 'You need at least 35 energy.') end
  return true
end
function M.start(kind, stake)
  local ok, m = M.can(kind); local p, cid = V.person, W.S(V.hero)
  if not ok then V.err = m; return false end
  stake = stake or 0
  if p.cash < stake then V.err = L('Не хватает на ставку.', 'Not enough for the stake.'); return false end
  if not Week.spend(120) then return false end
  return App.tx(function()
    local n, who, lvl = M.foe(kind)
    local craft = Hero.craftLevel(p, 24)
    p.cash = p.cash - stake; p.energy = p.energy - 22; S.last = now()
    S.f = { k = kind, c = cid, n = n, lv = lvl, st = stake, pay = M.prize(cid, kind), rd = 1, ex = 1, hp = 60 + O.s(2) * 5 + O.s(1) * 2, br = 50 + O.s(2) * 6, ehp = round(60 + lvl * 7), ebr = round(50 + lvl * 6), pt = 0, ept = 0, cr = craft,
      say = T(who[1]) .. L(': ', ': ') .. T(who[2]) .. '.' }
    S.f.mh, S.f.mb, S.f.meh, S.f.meb = S.f.hp, S.f.br, S.f.ehp, S.f.ebr
    M.think(); V.screen = 'fight'; return true
  end)
end
-- what the other is going to do, and how he gives himself away
function M.think()
  local f = S.f
  local tired = f.ebr < 25
  f.m = tired and ({ 3, 3, 1, 4 })[dice(4)] or ({ 1, 1, 2, 2, 2, 3, 4, f.ehp < f.meh * 0.4 and 3 or 1 })[dice(8)]
  f.tl = dice(100) <= clamp(44 + O.s(6) * 5 + (O.has('eye') and 12 or 0) - f.n * 2, 60, 96) and f.m or dice(4)
end
-- how well a move meets another: part of the full damage for me and for him
local MEET = { -- me 1..4 against him 1..4: { mine, his }
  -- a circle, so no move wins alone: heavy breaks a guard and outweighs a jab, a dodge punishes heavy, a jab catches a dodger, a guard stops a jab
  { { 0.7, 0.7 }, { 0.5, 0.9 }, { 0.1, 0 }, { 0.8, 0.1 } },
  { { 0.9, 0.5 }, { 1.1, 1.1 }, { 0.7, 0 }, { 0.1, 0.8 } },
  { { 0, 0.1 }, { 0, 0.7 }, { 0, 0 }, { 0, 0 } },
  { { 0.1, 0.8 }, { 1, 0.1 }, { 0.1, 0 }, { 0, 0 } },
}
local COST = { 7, 13, -9, 5 }
function M.act(m)
  local f, p = S.f, V.person
  if not f or f.over then return false end
  return App.tx(function()
    local w = KIND[f.k][3]
    local k = MEET[m][f.m]
    local a, b = k[1], k[2]
    if m == 4 and O.has('duck') and f.m ~= 4 then b = b * 0.4; a = a + 0.15 end
    local mine = (O.s(1) * w[1] + O.s(3) * w[3] + O.s(2) * 0.3 * w[2]) * 0.95 + f.cr / 14 + 3
    local his = f.lv * 2.15 + 4
    if f.br < 15 then mine = mine * 0.6 end; if f.ebr < 15 then his = his * 0.6 end
    if O.has('fist') then mine = mine * 1.25 end
    a, b = round(a * mine * (80 + dice(40)) / 100), round(b * his * (80 + dice(40)) / 100 * (1 - (O.s(3) - 5) * 0.03))
    f.ehp, f.hp = max(0, f.ehp - a), max(0, f.hp - b); f.pt, f.ept = f.pt + a, f.ept + b
    f.br = clamp(f.br - COST[m], 0, f.mb); f.ebr = clamp(f.ebr - COST[f.m], 0, f.meb)
    local him = V.lower(T(names(f)[f.m]))
    f.say = L('Вы: ', 'You: ') .. V.lower(T(names(f)[m])) .. L('. Он: ', '. He: ') .. him .. '. ' .. (a > 0 and b > 0 and L('Досталось обоим: ему ', 'Both got it: he lost ') .. a .. L(', вам ', ', you ') .. b .. '.' or a > 0 and L('Попали! Ему -', 'A hit! He lost ') .. a .. '.' or b > 0 and L('Пропустили: -', 'You took ') .. b .. '.' or L('Публика требует вернуть деньги.', 'The public wants its money back.'))
    if f.ehp <= 0 then return M.over(true, true) elseif f.hp <= 0 then return M.over(false, true) end
    f.ex = f.ex + 1
    if f.ex > 5 then f.ex = 1; f.rd = f.rd + 1; f.br = min(f.mb, f.br + 18 + O.s(2) * 2); f.ebr = min(f.meb, f.ebr + 24); f.hp = min(f.mh, f.hp + O.s(2))
      if f.rd > 3 then return M.over(f.pt > f.ept, false) end
      f.say = f.say .. L(' Гонг. Раунд ', ' The gong. Round ') .. f.rd .. '.' end
    M.think(); return true
  end)
end
function M.yield() if not S.f or S.f.over then return false end; return App.tx(function() S.f.quit = S.f.rd == 1; return M.over(false, false) end) end
function M.over(win, ko)
  local f, p = S.f, V.person
  local s
  f.over, f.win = true, win
  V.Politics.addFame(f.c, f.k < 3 and (win and 3 or 1) or 0)
  if not f.quit then Hero.gainCraft(p, 24, win and 3 or 1); O.grow(f.k == 2 and 1 or 3, 8); O.grow(2, 6); O.xp(win and 8 + f.n * 4 or 5) end -- giving up in the first round teaches nothing
  local hurt = round((1 - f.hp / f.mh) * 26 * KIND[f.k][5] * (O.has('nine') and 0.7 or 1))
  p.health = max(6, p.health - hurt)
  if win then
    S.w = S.w + 1; S.r[f.k] = min(9, S.r[f.k] + 1); local n = f.pay + f.st * 2; p.cash = p.cash + n; S.won = S.won + n
    p.mood = min(100, (p.mood or 60) + 12)
    s = (ko and L('Он лежит и считает лампы. ', 'He lies there counting the lamps. ') or L('Судья поднял вашу руку. ', 'The referee raised your hand. ')) .. L('Ваших ', 'Yours: ') .. V.dollars(n) .. '.'
    if f.n == 9 and not S.ch[f.k] then S.ch[f.k] = true; if V.Past then V.Past.add((f.k == 3 and L('Первый в подвалах страны: ', 'First in the cellars of the land: ') or L('Чемпион страны: ', 'Champion of the country: ')) .. V.lower(T(KIND[f.k][1])) .. '.', true) end; s = s .. L(' Вы чемпион!', ' You are the champion!') end
  else
    S.l = S.l + 1; if S.r[f.k] > 0 and dice(2) == 1 then S.r[f.k] = S.r[f.k] - 1 end
    local n = f.k < 3 and not f.quit and round(f.pay * 0.3) or 0; p.cash = p.cash + n
    s = (ko and L('Потолок оказался ближе, чем вы думали. ', 'The ceiling was closer than you thought. ') or L('Судья поднял чужую руку. ', 'The referee raised the other hand. ')) .. (n > 0 and L('За смелость ', 'For courage ') .. V.dollars(n) .. '.' or '')
    if ko and dice(100) <= 20 + f.n * 3 + (f.k == 3 and 20 or 0) - (O.has('nine') and 15 or 0) and V.Body then local m = V.Body.hurt(p, ({ 'ribs', 'head', 'arm' })[dice(3)], L('Бой закончился раньше, чем удар.', 'The fight ended before the blow did.')); if m then s = s .. ' ' .. m end end
  end
  if hurt > 0 then s = s .. L(' Здоровье -', ' Health -') .. hurt .. '.' end
  if f.k == 3 then
    if V.Street then V.Street.name(win and 2 or 1) end
    if O.hit(fl(O.caught(f.c, 8) / 2)) then V.EduLaw.openCase(f.c, L('Незаконные бои', 'Illegal fights'), round(20 + f.pay), 8, 5); s = s .. L(' Облава! Всех переписали, будет суд.', ' A raid! Everyone was written down, there will be a trial.') end
  end
  V.log(T(KIND[f.k][1]), T(FOE[f.n][1]) .. ': ' .. (win and L('победа', 'a win') or L('поражение', 'a loss')) .. '.')
  f.say = s
  return true
end
-- a man with money on somebody else
Scene.add({ ring_fix = { t = {'Предложение перед боем','An offer before the fight'}, x = {'Человек пахнет сигарой и чужими деньгами. «В субботу ты ляжешь во втором раунде. Вот {n}. Если не ляжешь, ляжешь в воскресенье».','He smells of cigars and other people\'s money. "On Saturday you go down in the second round. Here is {n}. If you do not, you go down on Sunday."'}, o = {
  { {'Взять и лечь','Take it and go down'}, function(p, a) p.cash = p.cash + a.m; S.l = S.l + 1; S.last = now(); for k = 1, 3 do S.r[k] = max(0, S.r[k] - 1) end; V.Politics.addFame(W.S(V.hero), -6); p.mood = max(0, (p.mood or 60) - 12); return L('Вы упали красиво. Мальчишка на галёрке заплакал, он ставил на вас пятак.', 'You fell beautifully. A boy in the gallery cried; he had bet a nickel on you.') end },
  { {'Отказаться','Refuse'}, function(p) V.Politics.addFame(W.S(V.hero), 4); if O.hit(O.prey() / 3) then p.health = max(8, p.health - 16); return L('В воскресенье вас встретили втроём. Зато в субботу вы победили.', 'On Sunday three of them met you. But on Saturday you won.') end; return L('Он пожал плечами и поставил на вас.', 'He shrugged and put his money on you.') end },
  { {'Взять деньги и победить','Take the money and win'}, function(p, a) if O.hit((O.fight(38))) then p.cash = p.cash + a.m * 2; S.w = S.w + 1; S.last = now(); if V.Street then V.Street.get().vend = now() + 4 + dice(8) end; return L('Вы победили и взяли дважды. Ночью под окнами кто-то долго молчал.', 'You won and were paid twice. At night somebody was silent under your windows for a long time.') end; p.health = max(8, p.health - 18); S.l = S.l + 1; S.last = now(); return L('Вас побили честно, и это обиднее всего.', 'You were beaten fairly, which hurts the most.') end } } } })
local function week(p)
  if not p.alive or V.noEvents or Scene.q[1] or S.w < 3 or now() - S.last > 40 or not W.S(V.hero) then return end
  if dice(9) == 1 then local n = 15 + S.w * 4; Scene.push('ring_fix', { n = V.dollars(n), m = n }) end
end

-- ---------------------------------------------------------------- drawing
-- a fighter as a woodcut: the outline of round limbs is found row by row, black for the hero, white with shading for the other
local ARM = { { 10,2, 40,6, 70,-6, 2,12, 26,10 }, { 10,0, 44,-6, 84,-20, 0,12, 24,8 }, { 12,4, 34,16, 28,-18, 4,10, 38,-4 }, { 8,4, 26,20, 36,0, -6,12, 16,14 } } -- shoulder, elbow, fist; the other shoulder and fist
local drawn = {} -- rectangles of the figures seen in this fight: the same pose is not worked out twice
local function figure(x, y, d, pose, black, put)
  local V = { ink = function(a, b, w, h) put(a, b, w, h, 1) end, cut = function(a, b, w, h) put(a, b, w, h, 0) end }
  local e = pose == 4 and -16 or pose == 2 and 10 or pose == 3 and -4 or 0
  local A = ARM[pose]
  local function layer(list, top, bot, pad, how)
    local run = {} -- rows of nearly the same width are drawn as one bar: the reader allows about a thousand figures
    local function flush(q) if how == 1 then V.ink(q[1], y + q[3], q[2], q[4]) else V.cut(q[1], y + q[3], q[2], q[4]) end end
    -- every limb is a row of circles; each circle widens only the rows it covers
    local left, right = {}, {}
    for k = 1, #list do
      local q = list[k]; local a, b = {}, {}; left[k], right[k] = a, b
      for n = 0, 8 do
        local t = n / 8; local cy = q[2] + (q[5] - q[2]) * t; local rr = q[3] + (q[6] - q[3]) * t + pad; local cx = q[1] + (q[4] - q[1]) * t
        if rr > 0 then
          for r = max(top, top + 2 * fl((cy - rr - top) / 2)), min(bot, fl(cy + rr)), 2 do
            local h = r - cy; local w = rr * rr - h * h
            if w > 0 then w = w ^ 0.5; if not a[r] or cx - w < a[r] then a[r] = cx - w end; if not b[r] or cx + w > b[r] then b[r] = cx + w end end
          end
        end
      end
    end
    App.V.pause(12)
    for r = top, bot, 2 do
      local s = {}
      for k = 1, #list do local a = left[k][r]; if a then
        local n = #s + 1; while n > 1 and s[n - 1][1] > a do s[n] = s[n - 1]; n = n - 1 end
        s[n] = { a, right[k][r] }
      end end
      local n, i = 1, 0
      while n <= #s do
        local a, b = s[n][1], s[n][2]
        while s[n + 1] and s[n + 1][1] <= b do n = n + 1; b = max(b, s[n][2]) end
        n = n + 1
        local px, w = round(d > 0 and x + a or x - b), max(1, round(b - a))
        i = i + 1
        if how < 3 then
          local q = run[i]
          if q and q[3] + q[4] == r and math.abs(q[1] - px) <= 1 and math.abs(q[2] - w) <= 2 and q[4] < 8 then q[4] = q[4] + 2
          else if q then flush(q) end; run[i] = { px, w, r, 2 } end
        elseif r % 6 == 0 then local z = max(2, round(w * 0.42)); V.ink(d > 0 and px or px + w - z, y + r, z, 1) end
      end
    end
    for _, q in pairs(run) do flush(q) end
  end
  local legs = { { -6, 58, 13, -24, 98, 8 }, { -24, 96, 9, -32, 136, 5 }, { -32, 138, 5, -16, 140, 4 }, { 8, 58, 14, 26, 94, 9 }, { 26, 94, 9, 20, 136, 5 }, { 20, 138, 5, 38, 140, 4 },
    { 0, 56, 16, e * 0.5, 30, 15 }, { e * 0.5, 30, 15, e, 6, 18 }, { e - 8, 2, 9, e + 12, 2, 9 }, { e + 2, -6, 8, e * 1.2 + 6, -20, 7 }, { e * 1.3 + 7, -32, 15, e * 1.3 + 11, -22, 10 }, { e * 1.3 + 21, -27, 3, e * 1.3 + 24, -24, 3 } }
  local back = { { A[7] + e, A[8], 9, A[9] + e - 4, A[10], 7 }, { A[9] + e, A[10], 11, A[9] + e + 4, A[10], 11 } }
  local arm = { { A[1] + e, A[2], 10, A[3] + e, A[4], 7 }, { A[3] + e, A[4], 7, A[5], A[6], 6 }, { A[5], A[6], 12, A[5] + 5, A[6], 11 } }
  if black then
    layer(back, -20, 30, 2, 2); layer(back, -20, 30, 0, 1)
    layer(legs, -50, 144, 2, 2); layer(legs, -50, 144, 0, 1)
    layer(arm, -36, 32, 3, 2); layer(arm, -36, 32, 0, 1)
    -- the light falls from above: a few white cuts, as with a burin
    for k = 0, 5 do V.cut(x + (e * 0.6 - 14 + k) * d - (d < 0 and 10 or 0), y + 12 + k * 5, 10, 1) end
    V.cut(x - 16, y + 48, 32, 3); V.cut(x + 14 * d - 1, y + 54, 3, 18); for k = 0, 3 do V.cut(x + 17 * d - (d < 0 and 6 or 0), y + 74 + k * 5, 6, 1) end
    V.cut(x + round(e * 1.3 + 15) * d - 2, y - 32, 4, 2)
    for k = 0, 3 do V.cut(round(x + (A[5] + 2) * d) - 4, round(y + A[6] - 7 + k * 2), 7 - k, 1) end
  else
    layer(back, -20, 30, 2, 1); layer(back, -20, 30, 0, 2)
    layer(legs, -50, 144, 2, 1); layer(legs, -50, 144, 0, 2); layer(legs, -14, 138, -1, 3)
    V.ink(x - 15, y + 50, 30, 22)
    V.ink(x + round(e * 1.3 + 15) * d - 2, y - 33, 4, 3)
    local hx = x + round(e * 1.3 + 4) * d; for k = 0, 11 do local w = fl((225 - (14 - k * 2) ^ 2) ^ 0.5); local z = k < 4 and w * 2 - k * 2 or 12 - k; V.ink(d > 0 and hx + 2 - w or hx - 2 + w - z, y - 46 + k * 2, z, 2) end
    layer(arm, -36, 32, 2, 1); layer(arm, -36, 32, 0, 2); layer(arm, -36, 32, -1, 3)
  end
end
local function body(x, y, d, pose, black)
  local key = pose + (black and 10 or 0) + (d > 0 and 100 or 0)
  local p = drawn[key]
  if not p then
    p = {}; local n = 0
    figure(x, y, d, pose, black, function(a, b, w, h, c) p[n + 1], p[n + 2], p[n + 3], p[n + 4], p[n + 5] = a, b, w, h, c; n = n + 5 end)
    drawn[key] = p
  end
  if V.dry then return end
  for k = 1, #p, 5 do if p[k + 4] == 1 then V.ink(p[k], p[k + 1], p[k + 2], p[k + 3]) else V.cut(p[k], p[k + 1], p[k + 2], p[k + 3]) end end
end
local function fight()
  local f = S.f
  if not f then V.screen = 'ring'; return end
  if not f.over and V.Rules.gate('fight') then return end
  local who = FOE[f.n]
  V.header(T(KIND[f.k][1]), f.over and (f.win and L('победа', 'a win') or L('поражение', 'a loss')) or L('раунд ', 'round ') .. f.rd .. L(' из 3 · схватка ', ' of 3 · exchange ') .. f.ex .. L(' из 5', ' of 5'))
  V.bold(16, 66, V.person.name:match('^%S+'), 220, 18); V.bold(244, 66, T(who[1]), 224, 18)
  local function bar(x, y, v, m, dark) V.box(x, y, 220, 14); local n = round(216 * v / max(1, m)); if dark then V.ink(x + 2, y + 2, n, 10) else for q = 0, n - 2, 4 do V.ink(x + 2 + q, y + 2, 2, 10) end end end
  bar(16, 90, f.hp, f.mh, true); bar(244, 90, f.ehp, f.meh, true); bar(16, 108, f.br, f.mb); bar(244, 108, f.ebr, f.meb)
  V.text(16, 124, L('силы ', 'strength ') .. f.hp .. L(' · дыхание ', ' · breath ') .. f.br, 220, 15); V.text(244, 124, L('силы ', 'strength ') .. f.ehp .. L(' · дыхание ', ' · breath ') .. f.ebr, 224, 15)
  V.Pen.hall(f.k)
  body(162, 248, 1, f.pose or 3, true); body(318, 248, -1, f.over and 3 or f.tl, false)
  if V.dry then return end
  if f.over then
    V.wrap(f.say, 424, 444, 27, 6)
    V.btn(8, 610, 464, 70, L('Уйти из зала', 'Leave the hall'), function() App.tx(function() S.f = nil end); V.screen = 'ring' end); V.backFn = function() App.tx(function() S.f = nil end); V.screen = 'ring' end; return
  end
  local y = V.wrap(f.say, 418, 416, 22, 3); V.Rules.mark('fight', 440, 456)
  V.bold(16, 486, L('Соперник ', 'He ') .. T(TELL[f.tl]) .. '.', 448, 18)
  for k, n in ipairs(names(f)) do V.btn(8 + (k - 1) % 2 * 236, 514 + fl((k - 1) / 2) * 60, 228, 54, T(n), function() f.pose = k; M.act(k) end) end
  V.btn(8, 638, 464, 48, L('Сдаться', 'Give up'), M.yield)
  V.bottom(function() V.err = L('Из ринга выходят после гонга.', 'One leaves the ring after the gong.') end)
end
local function draw()
  if S.f then V.screen = 'fight'; return end
  if next(drawn) then drawn = {} end
  local cid = W.S(V.hero); local t = cid and W.Cities()[cid]
  if not t or t.ghost then V.screen = 'map'; return end
  V.header(L('Бои', 'Fights'), L('побед ', 'wins ') .. S.w .. L(' · поражений ', ' · losses ') .. S.l .. (S.won > 0 and L(' · взято ', ' · earned ') .. V.dollars(S.won) or ''))
  V.text(16, 68, L('Сила ', 'Strength ') .. O.s(1) .. L(' · выносливость ', ' · endurance ') .. O.s(2) .. L(' · ловкость ', ' · dexterity ') .. O.s(3) .. L(' · опыт ', ' · drill ') .. Hero.craftLevel(V.person, 24), 448, 17)
  local y = 94
  for k, q in ipairs(KIND) do
    local n, who, lv = M.foe(k); local ok, m = M.can(k)
    V.card(8, y, 464, 172); V.Face.who(14, y + 8, 0.72, { name = 'foe' .. n .. k, cid = 1, fem = false, age = 22 + n * 2, craftId = 3 })
    V.bold(104, y + 8, T(q[1]) .. (S.ch[k] and L(' · вы чемпион', ' · champion') or L(' · ступень ', ' · rung ') .. n .. L(' из 9', ' of 9')), 360, 19)
    V.wrapAt(T(q[2]), 104, y + 34, 356, 19, 2)
    V.text(104, y + 76, T(who[1]) .. L(', мощь ', ', power ') .. round(lv) .. L(' · приз ', ' · prize ') .. V.dollars(M.prize(cid, k)), 360, 16)
    if ok then
      V.btn(14, y + 106, 222, 58, L('Выйти', 'Step in'), function() M.start(k, 0) end)
      local st = max(2, fl(min(V.person.cash, M.prize(cid, k) * 2)))
      if V.person.cash >= 2 then V.btn(244, y + 106, 222, 58, L('Со ставкой ', 'With a stake ') .. V.dollars(st), function() M.start(k, st) end) end
    else V.wrapAt(m, 20, y + 112, 436, 22, 2) end
    y = y + 180
  end
  V.text(16, y + 4, L('Плечо назад значит сильный удар. Угадывайте.', 'Guess the move: a shoulder drawn back means a heavy blow.'), 448, 15)
  V.bottom(V.back)
end
App.reg('ring', {
  reset = function() S = blank() end, week_end = week,
  extra = function() return S end, setExtra = function(x) S = blank(); for k, v in pairs(x or {}) do S[k] = v end; for k = 1, 3 do S.r[k] = S.r[k] or 0 end end,
  deal_cards = function(cards) local cid = W.S(V.hero); if cid and not W.Cities()[cid].ghost then cards[#cards + 1] = { L('Бокс, борьба и бои в подвале', 'Boxing, wrestling, cellar fights'), V.go('ring') } end end,
  screens = { ring = draw, fight = fight },
})
