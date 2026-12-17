-- 51_army.lua: service from private to general. In peace it is a job like any other; in war the hero goes to the front:
-- a soldier crosses the field, a commander moves battalions over the map. Wounds last: a lost arm, leg, eye or sight, at the front and at home
local V = App.V
local fl, min, max, round, clamp, abs = App.math.fl, App.math.min, App.math.max, App.math.round, App.math.clamp, App.math.abs
local L, H, Pen, Rules, O, Scene = V.L, V.Hands, V.Pen, V.Rules, V.Odds, V.Scene
local G, finish, act, dice = H.G, H.finish, H.act, Scene.dice
local W, Hero, Gigs, Past, EduLaw = V.World, V.Hero, V.Gigs, V.Past, V.EduLaw
local function T(v) return L(v[1], v[2]) end
local function now() return V.elapsed or 0 end
local A, M = {}, {}
V.Army, V.Maim = A, M

-- ================================================================ lasting injuries: p.traits[k] = 1, or 2 with an aid that helps
local KIND = {
  arm = { {'Нет руки','A lost arm'}, {'Сила и ловкость меньше на 2. Тяжёлая работа и руль закрыты, пока нет протеза.','Strength and agility are lower by 2. Heavy work and the wheel are closed until there is an artificial arm.'}, { { 1, 2 }, { 3, 2 } } },
  leg = { {'Нет ноги','A lost leg'}, {'Ловкость и выносливость меньше. Шаг вдвое тяжелее, с протезом легче.','Agility and stamina are lower. Every step is twice as hard, easier with an artificial leg.'}, { { 3, 2 }, { 2, 1 } } },
  eye = { {'Нет глаза','A lost eye'}, {'Восприятие меньше на 2. Водителем и в строй не возьмут.','Perception is lower by 2. No driving for a living and no ranks.'}, { { 6, 2 } } },
  blind = { {'Слепота','Blindness'}, {'Восприятие меньше на 4. Работа только та, где слушают и говорят: школа, радио, телефон, музыка, управа. Самому за руль нельзя.','Perception is lower by 4. Only work where one listens and speaks: school, radio, telephone, music, the town hall. No driving.'}, { { 6, 4 } } },
}
M.KIND = KIND
for k, d in pairs(KIND) do V.Story.TRAITS[k] = { d[1], d[2] } end
function M.has(p, k) local t = p and p.traits; return t and t[k] or nil end
function M.any(p) for k in pairs(KIND) do if M.has(p, k) then return true end end return false end
-- why: what happened. Returns the text
function M.give(p, k, why, war)
  local t = p.traits
  if k == 'eye' and t.eye then k = 'blind' end
  if k == 'deaf' or k == 'shell' or k == 'lame' then t[k] = t[k] or true
  else
    if t[k] then return nil end
    t[k] = 1
    for _, q in ipairs(KIND[k][3]) do p.stats[q[1]] = max(1, p.stats[q[1]] - q[2]) end
  end
  p.health = max(8, p.health - 15); p.mood = clamp((p.mood or 60) - 25, 0, 100); p.stress = clamp((p.stress or 0) + 25, 0, 100)
  if war then p.pension = max(p.pension or 0, round((V.Civic.meanWeeklyWage(W.Cities()[W.S(V.hero) or p.startCid or 1]) or 20) * 0.35)) end
  local s = (why and why .. ' ' or '') .. T(V.Story.TRAITS[k][1]) .. L(': это навсегда.', ': this is for life.')
  Past.add(s, true); V.log(L('Увечье', 'Lasting injury'), s)
  local j = V.Jobs.current
  if j and not A.f then local bad = M.unfit(p, j.roleId, j.craftId, j.load); if bad then V.Jobs.quit(); s = s .. ' ' .. L('С работой пришлось проститься.', 'The job had to go.') end end
  if not A.f then Scene.push('maimed', { n = s }) end
  return s
end
-- what the hero can no longer do for a living
local BLIND_ROLE = { [91] = 1, [112] = 1, [94] = 1, [72] = 1, [73] = 1, [92] = nil }
function M.unfit(p, role, craft, load)
  local arm, leg, eye, blind = M.has(p, 'arm'), M.has(p, 'leg'), M.has(p, 'eye'), M.has(p, 'blind')
  if blind and not (BLIND_ROLE[role] or craft == 25 or craft == 13 or craft == 16 or craft == 15) then return L('нужны глаза', 'it needs eyesight') end
  if eye and (craft == 19 or role == 60) then return L('с одним глазом за руль не сажают', 'nobody with one eye is put at the wheel') end
  if arm and (role == 14 or role == 15 or role == 72 or role == 50) then return L('нужны обе руки', 'it needs both hands') end
  if arm == 1 and ((load or 1) >= 2 or craft == 19 or role == 60) then return L('без протеза с этим не справиться', 'it cannot be done without an artificial arm') end
  if leg == 1 and (load or 1) >= 2 then return L('без протеза весь день на ногах не простоять', 'nobody can stand all day without an artificial leg') end
  if (arm or leg) and (load or 1) >= 3 then return L('слишком тяжело', 'too heavy') end
  if (arm or leg or eye or blind) and role and role >= 116 and role <= 118 then return L('в строй не берут', 'not taken into the ranks') end
end
function M.noWheel(p) return M.has(p, 'blind') and L('Вы не видите дороги. Есть билеты, попутчики и друзья.', 'You cannot see the road. There are tickets, lifts and friends.') or M.has(p, 'arm') == 1 and L('Одной рукой руль не удержать. Нужен протез.', 'One hand cannot hold the wheel. You need an artificial arm.') or nil end
function M.step(p) return (M.has(p, 'leg') == 2 and 1.3 or M.has(p, 'leg') and 2 or 1) * (M.has(p, 'blind') and 1.4 or 1) end
function M.price() return max(12, round((V.Civic.meanWeeklyWage(W.Cities()[W.S(V.hero) or 1]) or 20) * 1.6)) end
function M.aid(k)
  local p, n = V.person, M.price()
  local free = p.vet and true
  if not free and p.cash < n then V.err = L('Нужно ', 'You need ') .. V.dollars(n) .. '.'; return false end
  if not V.Week.spend(180) then return false end
  return App.tx(function()
    if not free then p.cash = p.cash - n end
    p.traits[k] = 2; for _, q in ipairs(KIND[k][3]) do p.stats[q[1]] = min(10, p.stats[q[1]] + 1) end
    V.Body.msg = k == 'arm' and L('Протез скрипит и здоровается за руку первым. Привыкнете за неделю.', 'The artificial arm creaks and is the first to shake hands. You will get used to it in a week.') or L('Протез стучит по мостовой громче сапога. Зато вы идёте сами.', 'The artificial leg knocks louder than a boot. But you walk by yourself.')
    return true
  end)
end
function M.sight() -- an operation for a clouded eye
  local p, n = V.person, M.price() * 2
  if p.cash < n then V.err = L('Нужно ', 'You need ') .. V.dollars(n) .. '.'; return false end
  if not V.Week.spend(300) then return false end
  return App.tx(function()
    p.cash = p.cash - n
    if dice(100) <= (V.year >= 1970 and 93 or 75) then p.traits.blind, p.cat = nil, nil; p.stats[6] = min(10, p.stats[6] + 3); V.Body.msg = L('Повязку сняли. Первое, что вы увидели, чьи-то очки и улыбка над ними.', 'The bandage came off. The first thing you saw was a pair of glasses and a smile above them.'); Past.add(L('Зрение вернулось.', 'Sight came back.'), true)
    else V.Body.msg = L('Не помогло. Врач долго мыл руки и молчал.', 'It did not help. The doctor washed his hands for a long time in silence.') end
    return true
  end)
end
-- rows for the hospital page; returns the new y
function M.rows(p, y)
  for _, k in ipairs({ 'arm', 'leg' }) do if M.has(p, k) == 1 then
    V.btn(8, y, 464, 52, (k == 'arm' and L('Протез руки · ', 'An artificial arm · ') or L('Протез ноги · ', 'An artificial leg · ')) .. (p.vet and L('ветерану бесплатно', 'free for a veteran') or V.dollars(M.price())), function() M.aid(k) end); y = y + 58
  end end
  if M.has(p, 'blind') and p.cat and V.year >= 1950 then V.btn(8, y, 464, 52, L('Операция на глазах · ', 'Eye surgery · ') .. V.dollars(M.price() * 2), M.sight); y = y + 58 end
  return y
end
Scene.add({ maimed = { big = true, must = true, t = {'Другая жизнь','Another life'}, x = {'{n} Первую неделю все говорят шёпотом, как будто вы спите. Потом надоедает и им, и вам.','{n} For the first week everybody whispers as if you were asleep. Then both they and you grow tired of it.'}, o = {
  { {'Учиться всему заново','Learn everything again'}, { mood = 8, stress = -8, energy = -12 }, {'На третий день вы завязали шнурок. На десятый чужой.','On the third day you tied your shoelace. On the tenth, somebody else\'s.'} },
  { {'Найти таких же и поговорить','Find others like you and talk'}, { mood = 14, stress = -14 }, {'Их оказалось целое кафе. Шутят так, что здоровые краснеют.','There was a whole café of them. Their jokes make the healthy blush.'} },
  { {'Закрыть шторы','Draw the curtains'}, { mood = -8, stress = 6 }, {'Через неделю шторы открыла соседка. Без стука, с супом.','A week later a neighbour opened the curtains. Without knocking, with soup.'} } } },
  pension_first = { t = {'Пенсия','A pension'}, x = {'Пришла бумага с тремя печатями: вам назначена пенсия по увечью. В графе «причина» кто-то вывел красивым почерком: «Родина».','A paper with three stamps has come: you have a disability pension. In the box "cause" somebody wrote in a fine hand: "The country".'}, o = { { {'Расписаться','Sign for it'}, { mood = 5 }, {'Деньги будут приходить каждую неделю.','The money will come every week.'} } } } })
local function week(p)
  if not p.alive then return end
  if p.pension then p.cash = p.cash + p.pension; if not p.pen1 then p.pen1 = 1; Scene.push('pension_first') end end
  if V.noEvents then return end
  if Hero.age(p) >= 60 and not p.traits.blind and V.Body.lot(0.045) then
    p.cat = 1; M.give(p, 'blind', L('Мир мутнел год за годом, как старое зеркало, и однажды утром погас.', 'The world clouded year after year like an old mirror, and one morning it went out.'))
  end
  A.week(p)
end

-- ================================================================ the soldier: cross the field, alive
local CW, CH, X0, Y0, NX, NY = 64, 44, 16, 96, 7, 8
G.soldier = { name = {'Поле боя','The battlefield'}, at = { 440, 480 } }
Rules.add('soldier', G.soldier.name,
  {'Дойти до вражеской траншеи наверху. Лучше живым и не в одиночку.','Reach the enemy trench at the top. Preferably alive and not alone.'},
  {'Ход: шаг на соседнюю клетку, хоть наискосок. Штриховка: куда пулемёт бьёт в этом ходу. Круг: куда упадёт снаряд. В воронке пули не достают, лёжа (нажать на свою клетку) попасть труднее. Пулемёт бьёт два хода и ход меняет ленту: тогда под ним написано «лента», это время для броска. Нажмите на пулемёт: вблизи граната заставит его замолчать совсем. Нажмите на раненого рядом, чтобы перевязать.','A move is a step to a neighbouring square, diagonals too. Hatching: where a gun fires this move. A circle: where a shell falls. Bullets do not reach into a crater; lying down (tap your own square) is harder to hit. A gun fires for two moves and spends one changing its belt: then it says "belt", time for a dash. Tap a gun: close up a grenade silences it for good. Tap a wounded man beside you to bandage him.'},
  {'Три раны: вас выносят с поля. С двумя ранами траншея взята, но звезда одна. С темнотой атака кончается; кто не вышел из своего окопа, звезды не получит.','Three wounds and you are carried off the field. With two wounds the trench is taken but earns one star. The attack ends at dusk; staying in your own trench earns no star.'})
local function ix(x, y) return x + (y - 1) * NX end
local function nest(c, x, y) for k, g in ipairs(c.ne) do if g[1] == x and y == 1 and g[2] == 1 then return k end end end
local function mate(c, x, y) for k, f in ipairs(c.fr) do if f[1] == x and f[2] == y then return k end end end
function G.soldier.aim(c)
  c.aim, c.sh = {}, {}
  for k, g in ipairs(c.ne) do
    if g[2] == 1 then
      if g[3] > 0 then g[3] = g[3] - 1
      else
        -- the gunner picks whom to fire at: the first one hunts the hero, the others fire at whoever is nearer
        local tx, ty = c.x, c.y
        if dice(5) <= (k == 1 and 2 or 4) and #c.fr > 0 then local f = c.fr[dice(#c.fr)]; if f[3] == 1 then tx, ty = f[1], f[2] end end
        if dice(2) == 1 then for y = 2, NY do c.aim[ix(tx, y)] = k end; if c.lv > 1 then local s = tx + (dice(2) == 1 and 1 or -1); if s >= 1 and s <= NX then for y = 2, NY do c.aim[ix(s, y)] = k end end end
        else local r = clamp(ty - dice(2) + 1, 2, NY); for x = max(1, tx - 2), min(NX, tx + 2) do c.aim[ix(x, r)] = k end end
        -- two bursts, then a new belt: one move of silence that can be waited for (and two wounds cap the result at one star)
        g[4] = (g[4] or 0) + 1; if g[4] >= 2 then g[4], g[3] = 0, 1 end
      end
    end
  end
  for _ = 1, c.lv do if dice(3) > 1 then local x, y = clamp(c.x + dice(5) - 3, 1, NX), clamp(c.y + dice(4) - 3, 2, NY - 1); c.sh[#c.sh + 1] = ix(x, y) end end
end
function G.soldier.new(c, lv)
  c.lv, c.m, c.ne, c.fr, c.gr, c.t, c.hit, c.sv, c.low = lv, {}, {}, {}, 2, 21 - lv, 0, 0, nil
  for y = 1, NY do for x = 1, NX do c.m[ix(x, y)] = y > 1 and y < NY and (dice(100) <= 24 and 1 or dice(100) <= 13 and 2 or 0) or 0 end end
  c.x, c.y = 4, NY
  local free = { 1, 2, 3, 4, 5, 6, 7 }
  for _ = 1, min(lv + 1, 3) do local k = dice(#free); c.ne[#c.ne + 1] = { table.remove(free, k), 1, 0 } end
  for k = 1, 3 do c.fr[k] = { ({ 2, 3, 6 })[k], NY, 1 } end
  G.soldier.aim(c)
end
local function wound(c, why)
  c.hit = c.hit + 1
  c.msg = why
  if c.hit >= 3 then finish(0, L('Дальше вы помните только небо и чьи-то руки под мышками.', 'After that you remember only the sky and somebody\'s hands under your arms.')); return true end
end
local HITS = { {'Обожгло плечо. Терпеть можно, воевать тоже.','Something burned your shoulder. Bearable, and you can still fight.'}, {'Ударило в бок. Фляга приняла половину на себя.','A blow in the side. The flask took half of it.'} }
local function tick(c)
  if c.stars then return end
  local i = ix(c.x, c.y)
  local lying = c.low
  -- shells first, then bullets
  for _, s in ipairs(c.sh) do
    if s == i and not c.stars then if dice(100) <= (c.m[i] == 1 and 55 or lying and 60 or 85) then if wound(c, L('Снаряд лёг рядом. Земля встала дыбом и села на вас.', 'A shell fell close. The earth reared up and sat on you.')) then return end end end
    for _, f in ipairs(c.fr) do if f[3] == 1 and ix(f[1], f[2]) == s and dice(100) <= 65 then f[3] = 0 end end
    if s > NX and s <= NX * (NY - 1) then c.m[s] = 1 end
  end
  if c.aim[i] and c.m[i] ~= 1 and c.y < NY then
    if dice(100) <= clamp((lying and 32 or 78) - (O.s(3) - 5) * 4, 10, 92) then if wound(c, T(HITS[min(2, c.hit + 1)])) then return end else c.msg = c.msg or L('Пули прошли рядом, с большим интересом.', 'The bullets passed close by, with great interest.') end
  end
  for _, f in ipairs(c.fr) do if f[3] == 1 and f[2] > 1 then
    local a = ix(f[1], f[2])
    if c.aim[a] and c.m[a] ~= 1 and f[2] < NY and dice(100) <= 45 then f[3] = 0
    else
      local up = f[2] - 1
      if up == 1 and nest(c, f[1], 1) then -- waits under the gun
      elseif not mate(c, f[1], up) and not (f[1] == c.x and up == c.y) and dice(10) <= (c.m[a] == 1 and 5 or 8) and c.m[ix(f[1], up)] ~= 2 then f[2] = up
      elseif c.m[ix(f[1], up)] == 2 and dice(2) == 1 then c.m[ix(f[1], up)] = 0 end
    end
  end end
  c.low = nil; c.t = c.t - 1
  if c.y == 1 then
    local up = 0; for _, f in ipairs(c.fr) do if f[3] == 1 then up = up + 1 end end
    local n = (c.hit == 0 and 2 or c.hit == 1 and 1 or 0) + (up >= 2 and 1 or 0) + (c.sv > 0 and 1 or 0)
    finish(c.hit >= 2 and 1 or n >= 3 and 3 or n >= 1 and 2 or 1, L('Траншея взята. В ней нашлись чай, ещё тёплый, и письмо на чужом языке. На ногах товарищей: ', 'The trench is taken. There was tea in it, still warm, and a letter in a foreign language. Comrades on their feet: ') .. up .. L(' из 3.', ' of 3.')); return
  end
  if c.t <= 0 then finish(c.y >= NY - 1 and 0 or 1, L('Стемнело. Обе стороны вернулись туда, откуда начали, и обе назвали это успехом.', 'It grew dark. Both sides went back to where they had begun, and both called it a success.')); return end
  G.soldier.aim(c)
end
function G.soldier.tap(c, x, y)
  c.msg = nil
  local g = nest(c, x, y)
  if g then
    local q = c.ne[g]
    if max(abs(x - c.x), abs(y - c.y)) <= 2 and c.gr > 0 then c.gr = c.gr - 1
      if dice(100) <= 70 + O.s(3) * 3 then q[2] = 0; for i, k in pairs(c.aim) do if k == g then c.aim[i] = nil end end; c.msg = L('Граната легла точно. Пулемёт замолчал навсегда.', 'The grenade fell true. The gun fell silent for good.') else c.msg = L('Граната перелетела. Слышно, как там удивились.', 'The grenade went over. One could hear their surprise.') end
    elseif dice(100) <= 42 + O.s(6) * 5 then q[3] = 1; for i, k in pairs(c.aim) do if k == g then c.aim[i] = nil end end; c.msg = L('Пулемётчик пригнулся. Ход тишины.', 'The gunner ducked. A move of silence.')
    else c.msg = L('Мимо. Пулемётчик помахал.', 'Missed. The gunner waved.') end
    return tick(c)
  end
  local f = mate(c, x, y)
  if max(abs(x - c.x), abs(y - c.y)) > 1 then V.err = L('Только на соседнюю клетку.', 'Only to a neighbouring square.'); return end
  if f then
    if c.fr[f][3] == 0 then c.fr[f][3] = 1; c.sv = c.sv + 1; c.msg = L('Перевязали. Он сказал, что должен вам пиво.', 'Bandaged. He said he owed you a beer.'); return tick(c) end
    V.err = L('Там свой.', 'One of yours is there.'); return
  end
  if x == c.x and y == c.y then c.low = 1; return tick(c) end
  if c.m[ix(x, y)] == 2 then c.m[ix(x, y)] = 0; c.msg = L('Проволока звякнула и разошлась.', 'The wire rang and parted.'); return tick(c) end
  c.x, c.y = x, y; tick(c)
end
local function helmet(x, y, dark, down)
  if down then V.ink(x - 13, y + 8, 26, 4); V.box(x - 18, y + 4, 9, 8); V.line(x - 4, y - 8, x + 4, y - 8); V.line(x, y - 12, x, y - 4); return end
  local p = { x - 12, y - 2, x - 10, y - 10, x - 4, y - 15, x + 4, y - 15, x + 10, y - 10, x + 12, y - 2, x - 12, y - 2 }
  V.cut(x - 12, y - 15, 24, 32)
  if dark then V.ink(x - 10, y - 10, 21, 8); V.ink(x - 5, y - 14, 11, 4); V.ink(x - 9, y + 7, 19, 9) else V.box(x - 9, y + 7, 19, 9) end
  V.g:polyline(p); V.box(x - 6, y - 2, 13, 9)
end
function G.soldier.draw(c, y)
  local o = V.oy; V.oy = 0
  V.box(X0 - 2, Y0 - 2, CW * NX + 4, CH * NY + 4); V.box(X0 - 3, Y0 - 3, CW * NX + 6, CH * NY + 6)
  -- the trenches
  for k, yy in ipairs({ Y0 + CH - 7, Y0 + CH * (NY - 1) + 4 }) do
    local p = {}; for q = 0, 14 do p[#p + 1] = X0 + q * 32; p[#p + 1] = yy + (q % 2) * 4 end; V.g:polyline(p); for e = 1, #p, 2 do p[e + 1] = p[e + 1] + 3 end; V.g:polyline(p)
  end
  for yy = 1, NY do for x = 1, NX do
    local i = ix(x, yy); local u, v = X0 + (x - 0.5) * CW, Y0 + fl((yy - 0.5) * CH)
    if c.aim[i] and yy < NY then for q = 0, 5 do V.line(u - 30 + q * 10, v + 20, u - 20 + q * 10, v - 20) end end
    if c.m[i] == 1 then local p, r = {}, {}; for q = 0, 10 do local a = q * 0.6283; p[#p + 1] = round(u + math.cos(a) * 25); p[#p + 1] = round(v + 3 + math.sin(a) * 14); r[#r + 1] = round(u + math.cos(a) * 17); r[#r + 1] = round(v + 5 + math.sin(a) * 8) end; V.cut(u - 17, v - 6, 34, 18); V.g:polyline(p); V.g:polyline(r)
    elseif c.m[i] == 2 then for q = -1, 1 do V.line(u + q * 18 - 8, v - 8, u + q * 18 + 8, v + 8); V.line(u + q * 18 + 8, v - 8, u + q * 18 - 8, v + 8) end; V.line(u - 28, v, u + 28, v) end
  end end
  for _, s in ipairs(c.sh) do local x, yy = (s - 1) % NX + 1, fl((s - 1) / NX) + 1; local u, v = X0 + (x - 0.5) * CW, Y0 + fl((yy - 0.5) * CH); for r = 17, 18 do local p = {}; for q = 0, 12 do p[#p + 1] = round(u + math.cos(q * 0.5236) * r); p[#p + 1] = round(v + math.sin(q * 0.5236) * r) end; V.g:polyline(p) end; V.ink(u - 2, v - 21, 4, 8); V.ink(u - 2, v + 14, 4, 8); V.ink(u - 22, v - 2, 8, 4); V.ink(u + 14, v - 2, 8, 4) end
  for _, g in ipairs(c.ne) do local u, v = X0 + (g[1] - 0.5) * CW, Y0 + CH / 2
    if g[2] == 1 then V.ink(u - 20, v - 8, 40, 14); V.cut(u - 12, v - 3, 24, 4); V.ink(u - 3, v + 4, 6, 12); if g[3] > 0 then V.cut(u - 18, v - 6, 36, 3); V.cut(u - 26, v + 9, 52, 16); V.text(u - 26, v + 9, L('лента', 'belt'), 52, 14, true) end else V.line(u - 18, v - 8, u + 18, v + 8); V.line(u + 18, v - 8, u - 18, v + 8) end
  end
  for _, f in ipairs(c.fr) do helmet(X0 + (f[1] - 0.5) * CW, Y0 + fl((f[2] - 0.5) * CH), false, f[3] == 0) end
  helmet(X0 + (c.x - 0.5) * CW, Y0 + fl((c.y - 0.5) * CH), true)
  for yy = 1, NY do for x = 1, NX do V.hit(X0 + (x - 1) * CW, Y0 + (yy - 1) * CH, CW, CH, act(function() G.soldier.tap(c, x, yy) end), x .. ':' .. yy) end end
  V.oy = o
  V.bold(16, 446, L('Раны: ', 'Wounds: ') .. c.hit .. L(' из 3', ' of 3'), 170, 18); V.text(186, 447, L('до темноты ', 'until dusk ') .. c.t .. L(' · гранат ', ' · grenades ') .. c.gr, 240, 17)
  V.wrap(c.msg or L('Вы в чёрной каске. Штриховка: сюда сейчас будут стрелять. Круг: сюда упадёт снаряд.', 'You wear the black helmet. Hatching: fire is coming here now. A circle: a shell will fall here.'), 474, 410, 23, 3)
  V.btn(8, 552, 228, 56, L('Залечь', 'Lie down'), act(function() c.msg = nil; c.low = 1; tick(c) end))
  V.btn(244, 552, 228, 56, L('Отползти назад', 'Crawl back'), act(function() finish(0, L('Вы вернулись в свою траншею. Никто ничего не сказал, и это было слышно.', 'You went back to your own trench. Nobody said anything, and one could hear it.')) end))
end

-- ================================================================ the commander: five sectors of the front
local LAND = { { {'поле','field'}, 0 }, { {'лес','wood'}, 1 }, { {'холм','hill'}, 2 }, { {'река','river'}, 1 }, { {'город','town'}, 2 } }
G.command = { name = {'Карта штаба','The staff map'}, at = { 440, 64 } }
Rules.add('command', G.command.name,
  {'Прорвать фронт хотя бы в одном месте или отодвинуть его к концу шестого дня.','Break the front in one place, or push it back by the end of the sixth day.'},
  {'Враг наверху, вы внизу. Выберите участок: под картой штаб считает шансы атаки и обороны. Силы врага без разведки известны вилкой, например 2-4; разведка на одну ночь даёт точное число и стрелку там, где враг ударит. Приказов три в день. Артиллерия выбивает батальон и даёт атаке +1. Холм и город дают обороне два, лес и река один, окопы ещё один. Бейте там, где успех выше, держите там, где ударят.','The enemy is at the top, you are at the bottom. Choose a sector: under the map the staff counts the odds of attack and defence. Without scouts the enemy is known as a fork, like 2-4; scouting for one night gives the exact number and an arrow where they will strike. Three orders a day. Artillery knocks out a battalion and adds 1 to an attack. A hill or a town gives defence two, a wood or a river one, trenches one more. Strike where success is high, hold where they will strike.'},
  {'Ночью приказы исполняются. Сравниваются силы и немного удачи. Три шага вперёд на одном участке это прорыв и победа, три шага назад разгром. За каждым батальоном тысяча человек.','At night the orders are carried out. Strengths are compared, with a little luck. Three steps forward in one sector is a breakthrough and victory, three steps back a rout. Behind every battalion stand a thousand people.'})
function G.command.plan(c)
  -- the enemy strikes where it is stronger, or where you are weak
  local best, top
  for k, s in ipairs(c.s) do s.hit = nil; local n = s.e - s.u - (s.p > 0 and -1 or 0) - LAND[s.t][2] * 0.5 + dice(3); if s.e >= 2 and (not top or n > top) then best, top = k, n end end
  if best and (top >= 1 or dice(3) > 1) then c.s[best].hit = 1 end
  if c.lv == 3 and dice(2) == 1 then local k = dice(5); if c.s[k].e >= 3 then c.s[k].hit = 1 end end
  -- without scouts the staff knows the enemy only roughly: a fork of three numbers with the truth inside
  for _, q in ipairs(c.s) do q.lo = max(0, q.e - dice(3) + 1) end
end
-- the odds the staff can count: both sides roll 0..2 on top of their strength; an unknown enemy is any number of the fork
local function odds(c, s, attack)
  local lead = max(0, round((O.s(4) - 5) / 3)); local land = LAND[s.t][2]
  local lo, hi = s.e, s.e; if not s.see then lo = s.lo or s.e; hi = lo + 2 end
  local ok, all = 0, 0
  for e = lo, hi do for a = 0, 2 do for d = 0, 2 do all = all + 1
    if attack then if e == 0 or s.u + a + (s.fire and 1 or 0) + lead > e + (s.hit and 0 or land) + d then ok = ok + 1 end
    elseif s.u > 0 and e + a <= s.u + land + (s.dig and 1 or 0) + d + lead then ok = ok + 1 end
  end end end
  return round(ok * 100 / all), lo, hi
end
G.command.odds = odds
function G.command.new(c, lv)
  c.lv, c.s, c.r, c.o, c.d, c.gun, c.lost, c.sel, c.log = lv, {}, 4, 3, 1, 3, 0, 3, {}
  for k = 1, 5 do c.s[k] = { u = 2, e = 2 + (dice(3) == 1 and 1 or 0) - (dice(4) == 1 and 1 or 0), p = 0, t = dice(5) } end
  for _ = 1, lv do local s = c.s[dice(5)]; s.e = s.e + 1 end
  c.er = 1 + lv
  G.command.plan(c)
end
local ORD = {
  add = function(c, s) if c.r < 1 then return L('Резерв пуст.', 'The reserve is empty.') end; if s.u >= 6 then return L('Больше здесь не поместится.', 'No room for more here.') end; c.r = c.r - 1; s.u = s.u + 1 end,
  back = function(c, s) if s.u < 1 then return L('Здесь никого нет.', 'Nobody is here.') end; c.r = c.r + 1; s.u = s.u - 1; s.atk = nil end,
  see = function(c, s) if s.see then return L('Здесь уже смотрели.', 'This has been scouted.') end; s.see = 1 end,
  gun = function(c, s) if c.gun < 1 then return L('Снаряды кончились.', 'The shells have run out.') end; c.gun = c.gun - 1; s.e = max(0, s.e - 1); s.fire = 1; s.see = 1 end,
  dig = function(c, s) if s.dig then return L('Здесь уже окопались.', 'Trenches are dug here.') end; if s.u < 1 then return L('Здесь никого нет.', 'Nobody is here.') end; s.dig = 1; s.atk = nil end,
  atk = function(c, s) if s.atk then return L('Приказ уже отдан.', 'The order is given.') end; if s.u < 1 then return L('Здесь никого нет.', 'Nobody is here.') end; s.atk = 1 end,
}
function G.command.order(c, o)
  if c.o < 1 then V.err = L('На сегодня приказов больше нет: дайте войскам ночь.', 'No more orders today: let the night come.'); return end
  local bad = ORD[o](c, c.s[c.sel]); if bad then V.err = bad; return end
  c.o = c.o - 1
end
function G.command.night(c)
  local log = {}
  local function name(k) return L('Участок ', 'Sector ') .. k .. ': ' end
  local lead = round((O.s(4) - 5) / 3) -- a clear head is worth a little
  for k, s in ipairs(c.s) do
    local land = LAND[s.t][2]
    if s.atk then
      local a, d = s.u + dice(3) - 1 + (s.fire and 1 or 0) + max(0, lead), s.e + (s.hit and 0 or land) + dice(3) - 1
      if s.e == 0 or a > d then s.p = s.p + 1; s.e = max(0, s.e - 1); if s.e > 0 and dice(3) == 1 then s.u = s.u - 1; c.lost = c.lost + 1 end; s.dig = nil; log[#log + 1] = name(k) .. L('продвинулись.', 'moved forward.')
      else local n = d - a >= 3 and 2 or 1; n = min(n, s.u); s.u = s.u - n; c.lost = c.lost + n; if a == d then s.e = max(0, s.e - 1) end; log[#log + 1] = name(k) .. L('атака захлебнулась.', 'the attack failed.') end
    elseif s.hit then
      local a, d = s.e + dice(3) - 1, s.u > 0 and s.u + land + (s.dig and 1 or 0) + dice(3) - 1 + max(0, lead) or 0
      if s.u == 0 then s.p = s.p - 2; log[#log + 1] = name(k) .. L('враг прошёл по пустому месту.', 'the enemy walked through an empty place.')
      elseif a > d then s.p = s.p - 1; s.u = s.u - 1; c.lost = c.lost + 1; s.dig = nil; log[#log + 1] = name(k) .. L('отошли.', 'fell back.')
      else s.e = max(0, s.e - 1); log[#log + 1] = name(k) .. L('удар отбит.', 'the blow was beaten off.') end
    end
    s.atk, s.fire, s.see = nil, nil, nil -- what scouts saw is true for one night
  end
  -- the enemy moves its own reserve
  if c.er > 0 and dice(3) > 1 then c.er = c.er - 1; local low = 1; for k, s in ipairs(c.s) do if s.e < c.s[low].e then low = k end end; c.s[low].e = c.s[low].e + 1; if c.s[low].see then c.s[low].see = nil end end
  local sum, win, lose = 0, nil, nil
  for _, s in ipairs(c.s) do sum = sum + s.p; if s.p >= 3 then win = 1 elseif s.p <= -3 then lose = 1 end end
  local cost = L(' Не вернулись батальонов: ', ' Battalions that did not return: ') .. c.lost .. '.'
  c.log = log; c.d = c.d + 1; c.o = 3; c.sum = sum
  if lose then finish(0, L('Фронт прорван. Штаб уезжал на телегах, карту забыли на столе.', 'The front is broken. The staff left on carts, and the map was forgotten on the table.') .. cost)
  elseif win then finish(c.lost <= 3 and 3 or 2, L('Прорыв! Враг отходит, бросая кухни. Кухни горячие.', 'A breakthrough! The enemy retreats leaving its kitchens. They are still hot.') .. cost)
  elseif c.d > 6 then finish(sum >= 3 and 3 or sum >= 1 and 2 or sum >= -1 and 1 or 0, (sum >= 1 and L('Линия сдвинулась вперёд. На карте это толщина карандаша.', 'The line moved forward. On the map it is the width of a pencil.') or sum >= -1 and L('Всё осталось почти там же. Кроме людей.', 'Everything stayed almost where it was. Except the people.') or L('Линия отошла. Вам прислали сухую телеграмму.', 'The line went back. A dry telegram came for you.')) .. cost)
  else G.command.plan(c) end
end
local SW, MX, MID, STEP = 91, 12, 250, 26
local function landPic(t, x, y)
  if t == 2 then for k = 0, 4 do local a, b = x + ({ -28, -10, 8, 26, -1 })[k + 1], y + ({ 0, -5, 2, -3, 9 })[k + 1]; Pen.shape({ a - 8, b + 8, a, b - 10, a + 8, b + 8 }, 3) end
  elseif t == 3 then for k = 0, 2 do Pen.path({ x - 34 + k * 8, y + 10 - k * 8, x - 14 + k * 4, y - 2 - k * 6, x + 14 - k * 4, y - 2 - k * 6, x + 34 - k * 8, y + 10 - k * 8 }) end
  elseif t == 4 then for e = -1, 1, 2 do Pen.path({ x - 45, y + e * 5, x - 22, y - 5 + e * 5, x, y + 3 + e * 5, x + 22, y - 5 + e * 5, x + 45, y + e * 5 }) end
  elseif t == 5 then Pen.house(x - 18, y + 10, 18, 14); Pen.house(x + 14, y + 10, 22, 16) end
end
local function landSafe(t, x, y) local ok = pcall(landPic, t, x, y); if not ok and t == 5 then for k = 0, 1 do local a = x - 24 + k * 28; Pen.shape({ a, y + 10, a, y - 4, a + 10, y - 12, a + 20, y - 4, a + 20, y + 10 }, 3); Pen.solid(a + 7, y + 2, 6, 8) end end end
local function flag(x, y, s, dark)
  V.cut(x - 20, y - 13, 40, 26); V.box(x - 20, y - 13, 40, 26); V.box(x - 19, y - 12, 38, 24)
  if dark then V.ink(x - 17, y - 10, 10, 20) else V.line(x - 18, y - 11, x - 8, y + 11); V.line(x - 8, y - 11, x - 18, y + 11); V.line(x - 7, y - 11, x - 7, y + 11) end
  if #s > 2 then V.bold(x - 7, y - 9, s, 28, 15, true) else V.bold(x - 6, y - 11, s, 24, 18, true) end
end
function G.command.draw(c, y)
  local key = ''; for _, s in ipairs(c.s) do key = key .. s.t .. ':' .. s.p .. ',' end
  V.text(16, 70, L('День ', 'Day ') .. c.d .. L(' из 6 · приказов ', ' of 6 · orders ') .. c.o .. L(' · резерв ', ' · reserve ') .. c.r .. L(' · залпов ', ' · salvoes ') .. c.gun, 420, 17)
  Pen.show('staff' .. key, 8, 112, 471, 392, function()
    local p, q = {}, {}
    for k, s in ipairs(c.s) do local x, z = MX + (k - 1) * SW, MID - s.p * STEP; p[#p + 1] = x; p[#p + 1] = z; p[#p + 1] = x + SW; p[#p + 1] = z
      for e = 0, 7 do Pen.path({ x + 4 + e * 11, z - 2, x + 10 + e * 11, z - 10 }) end -- teeth towards the enemy
      landSafe(s.t, x + SW / 2, z - 34); landSafe(s.t, x + SW / 2, z + 72)
    end
    for e = 0, 2 do local z = {}; for i = 1, #p, 2 do z[i], z[i + 1] = p[i], p[i + 1] + e end; Pen.path(z) end
    for k = 1, 4 do for e = 0, 13 do Pen.path({ MX + k * SW, 116 + e * 20, MX + k * SW, 124 + e * 20 }) end end
    Pen.box(MX - 3, 113, SW * 5 + 6, 278); Pen.box(MX - 1, 115, SW * 5 + 2, 274)
  end)
  local o = V.oy; V.oy = 0
  for k, s in ipairs(c.s) do
    local x, z = MX + (k - 1) * SW + SW / 2, MID - s.p * STEP
    flag(x, clamp(z - 66, 130, 360), (s.see) and tostring(s.e) or s.lo and (s.lo .. '-' .. s.lo + 2) or '?', false)
    flag(x, clamp(z + 34, 130, 374), tostring(s.u), true)
    if s.dig then for e = 0, 4 do V.box(x - 34 + e * 14, z + 8, 13, 7) end end
    if s.atk then for e = -2, 2 do V.line(x + 32 + e, z + 30, x + 32 + e, z - 14) end; for e = 0, 9 do V.line(x + 32 - e, z - 14 + e, x + 32 + e, z - 14 + e) end end
    if s.hit and s.see then for e = -1, 1 do V.line(x - 32 + e, z - 46, x - 32 + e, z + 4) end; for e = 0, 9 do V.line(x - 32 - e, z + 4 - e, x - 32 + e, z + 4 - e) end end
    if c.sel == k then for e = 1, 3 do V.box(MX + (k - 1) * SW + e, 115 + e, SW - e * 2, 274 - e * 2) end end
    V.hit(MX + (k - 1) * SW, 114, SW, 276, act(function() c.sel = k end), 'sector ' .. k)
  end
  V.oy = o
  local s = c.s[c.sel]; local t = LAND[s.t]
  local yy = 372
  V.bold(16, yy, L('Участок ', 'Sector ') .. c.sel .. ': ' .. T(t[1]) .. (t[2] > 0 and L(', обороне +', ', defence +') .. t[2] or ''), 250, 18)
  V.text(266, yy + 1, s.see and (s.hit and L('враг готовит удар!', 'the enemy will strike!') or L('враг стоит', 'the enemy is still')) or L('что у врага, неизвестно', 'the enemy is unknown'), 200, 16)
  local pa, lo, hi = odds(c, s, true); local pd = odds(c, s, false)
  local en = lo == hi and tostring(lo) or lo .. '-' .. hi
  V.text(16, yy + 26, L('Атака: ', 'Attack: ') .. s.u .. (s.fire and '+1' or '') .. L(' против ', ' against ') .. en .. (s.hit and '' or (LAND[s.t][2] > 0 and ('+' .. LAND[s.t][2]) or '')) .. L(', успех ≈ ', ', success ≈ ') .. pa .. '%', 448, 17)
  V.text(16, yy + 48, L('Если ударят: ', 'If they strike: ') .. s.u .. (LAND[s.t][2] + (s.dig and 1 or 0) > 0 and ('+' .. LAND[s.t][2] + (s.dig and 1 or 0)) or '') .. L(' против ', ' against ') .. en .. L(', удержим ≈ ', ', we hold ≈ ') .. pd .. '%', 448, 17)
  V.wrap(#c.log > 0 and table.concat(c.log, ' ') or L('Ваши флажки чёрные, внизу. Выберите участок и отдайте приказ.', 'Your flags are black, at the bottom. Choose a sector and give an order.'), yy + 74, 444, 20, 2)
  local B = { { 'add', L('Подкрепить','Reinforce') }, { 'back', L('В резерв','To reserve') }, { 'see', L('Разведка','Scout') }, { 'gun', L('Артиллерия','Artillery') }, { 'dig', L('Окопаться','Dig in') }, { 'atk', L('Атаковать','Attack') } }
  for k, b in ipairs(B) do V.btn(8 + (k - 1) % 3 * 156, 492 + fl((k - 1) / 3) * 52, 152, 46, b[2], act(function() G.command.order(c, b[1]) end)) end
  V.btn(8, 598, 464, 56, L('Ночь: исполнить приказы', 'Night: carry out the orders'), act(function() G.command.night(c) end))
end

-- ================================================================ the service
local RANK = { [116] = {'рядовой','private'}, [117] = {'сержант','sergeant'}, [118] = {'лейтенант','lieutenant'}, [119] = {'полковник','colonel'}, [120] = {'генерал','general'} }
function A.war() local cid = W.S(V.hero); for _, ev in ipairs(V.Events.list) do if ev.k == 'war' and (ev.co == nil or ev.co == W.C(V.hero) or ev.cid == cid) then return ev end end end
function A.inArmy() local j = V.Jobs.current; return j and j.roleId >= 116 and j.roleId <= 120 and j.roleId or nil end
function A.locked() return A.f ~= nil end
local PART = {
  { {'Первая неделя: учат копать. Копать оказалось главным военным ремеслом.','The first week: they teach you to dig. Digging turned out to be the chief military craft.'}, {'Кухня отстала, зато оркестр догнал. Маршируете под марш и голод.','The kitchen fell behind, but the band caught up. You march to music and hunger.'}, {'В штабе новая карта. Старую отдали повару, на ней остались пятна снабжения.','There is a new map at headquarters. The old one went to the cook, with stains marking the supplies.'} },
  { {'Дождь третью неделю. Сапоги живут своей жизнью и ходят отдельно.','Rain for the third week. The boots lead a life of their own and walk by themselves.'}, {'Ночью с той стороны пели. Мелодия знакомая, слова чужие.','At night they sang on the other side. A known tune, foreign words.'}, {'Пришла почта. Кому-то прислали носки, и вся рота их обсуждает.','The mail came. Somebody was sent socks, and the whole company discusses them.'} },
  { {'Говорят, это последнее наступление. В прошлый раз тоже говорили.','They say this is the last offensive. They said so last time too.'}, {'Весна, и над ничьей землёй поёт жаворонок. Обе стороны слушают.','It is spring and a lark sings over no man\'s land. Both sides listen.'}, {'Кто-то посадил на бруствере лук. Он взошёл раньше приказа.','Somebody planted onions on the parapet. They came up before the order did.'} },
}
-- begins the service; returns the text for the scene
function A.start(p)
  if (V.Politics and V.Politics.mayorCid or 0) > 0 then V.err = L('Мэра не призывают.', 'A mayor is not called up.'); return false end
  local own = A.inArmy()
  local bad = not own and M.unfit(p, 116, 24, 3) or (M.has(p, 'blind') or p.traits.lame) and L('в строй не берут', 'not taken into the ranks')
  if bad then return L('Комиссия посмотрела и вздохнула: ', 'The medical board looked and sighed: ') .. bad .. L('. Вас отпустили домой.', '. You were sent home.') end
  if A.f then return '' end
  local job, purse = nil, p.cash
  if not own and V.Jobs.current then job = V.Jobs.current; V.Jobs.quit(); job.shiftsDone, job.owed = 0, 0; p.cash = purse end
  A.f = { r = own or p.mil or (p.edu or 1) >= 4 and 118 or 116, n = 1, sum = 0, got = {}, job = job, debt = p.rentDebt, cid = W.S(V.hero), q = dice(3), was = own }
  V.screen = 'front'
  return L('Вам выдали сапоги, ложку и номер. Сапоги малы.', 'You were given boots, a spoon and a number. The boots are small.')
end
-- nights at the front: the army feeds, the landlord waits
local function nights(p, days)
  local f = A.f
  local ev = V.noEvents; V.noEvents = true
  local led, j, cash = V.Week.newLedger(p), V.Jobs.current, p.cash
  if f.was then V.Jobs.current = nil end
  for _ = 1, days do
    p.satiety = max(p.satiety, 60); p.energy = max(p.energy, 60); p.illness = 0; p.health = max(p.health, 45)
    led.stopReason = nil; p.cash, p.rentDebt = max(p.cash, cash), f.debt
    if V.Week.passNight(led, 'dorm') == 'dead' then break end
  end
  if f.was then V.Jobs.current = j end
  V.noEvents = ev
end
function A.fighting() local c = H.cur; return c and not c.stars and c.gig and c.gig.id == 'front' end
function A.battle()
  local f, p = A.f, V.person
  if not f or f.over then return false end
  if A.fighting() then V.screen = 'hands'; return true end
  return App.tx(function()
    nights(p, 19)
    if not p.alive then A.f = nil; V.screen = 'bio_end'; return true end
    p.energy, p.satiety = 90, 80
    if H.cur and not H.cur.stars then H.cur = nil end
    local old = Hero.craftLevel(p, 24)
    return H.gig(f.r >= 119 and 'command' or 'soldier', { id = 'front', lv = clamp(f.n - (old >= 45 and 1 or 0), 1, 3), back = 'front', hard = 1 })
  end)
end
local function die(p, why) p.alive = false; p.health = 0; p.deathCause = 'violence'; p.deathNote = why; A.f = nil; EduLaw.checkDeathBio() end
local MED = { {'медаль «За храбрость»','a medal for bravery'}, {'медаль за спасение товарища','a medal for saving a comrade'}, {'орден, тяжёлый и на булавке','an order, heavy and on a pin'} }
Gigs.NAMES.front = {'На фронте','At the front'}
function Gigs.ENDS.front(c, stars)
  local f, p = A.f, V.person
  if not f then return '' end
  local out = {}
  f.sum = f.sum + stars; f.n = f.n + 1; f.q = dice(3)
  p.stress = clamp((p.stress or 0) + 8, 0, 100); Hero.gainCraft(p, 24, 5 + stars * 2)
  if c.k == 'soldier' then
    p.health = max(12, p.health - c.hit * 14)
    if c.hit >= 3 and dice(100) <= (V.year < 1943 and 14 or 9) then die(p, L('Не вернулся с поля боя.', 'Did not come back from the battlefield.')); return L('Врачи сделали что могли.', 'The doctors did what they could.') end
    local bad = c.hit >= 3 and 55 or c.hit == 2 and 14 or c.hit == 1 and 3 or 0
    if dice(100) <= bad then
      local k = ({ 'arm', 'leg', 'eye', 'lame', 'shell', 'deaf', 'arm', 'leg', 'eye', 'blind' })[dice(10)]
      local s = M.give(p, k, L('Ранение на фронте.', 'Wounded at the front.'), true); if s then out[#out + 1] = s; f.home = 1 end
    elseif c.hit >= 3 then out[#out + 1] = L('Месяц госпиталя, и снова целы.', 'A month in hospital, and you are whole again.'); V.Body.hurt(p, dice(2) == 1 and 'cut' or 'ribs', '') end
    if c.sv and c.sv > 0 and stars > 0 then f.med = max(f.med or 0, 2) end
    if c.hit >= 3 and not f.home and dice(2) == 1 then f.home = 1 end
  elseif stars == 0 and dice(100) <= 5 then die(p, L('Снаряд попал в штаб.', 'A shell hit the headquarters.')); return L('Снаряд попал в штаб.', 'A shell hit the headquarters.') end
  if stars == 3 then f.med = max(f.med or 0, f.r >= 119 and 3 or 1) end
  if stars >= 2 and f.r ~= 118 and f.r ~= 120 and dice(100) <= (stars == 3 and 75 or 35) then f.r = f.r + 1; out[#out + 1] = L('Вас повысили: ', 'You are promoted: ') .. T(RANK[f.r]) .. '.' elseif stars == 3 and f.r == 118 and (p.edu or 1) >= 3 and dice(3) == 1 then f.r = 119; out[#out + 1] = L('Вам дали полк: вы полковник.', 'You were given a regiment: you are a colonel.') end
  if f.n > 3 or f.home then f.over = 1 end
  local ev = A.war(); if ev then ev.tilt = clamp((ev.tilt or 0) + (stars - 1.5) * (f.r >= 119 and 6 or 1.5), -25, 25) end
  return table.concat(out, ' ')
end
function A.home()
  local f, p = A.f, V.person; if not f then return false end
  return App.tx(function()
    p.mil = max(p.mil or 0, f.r); p.cash = p.cash + 30 + (f.r - 115) * 15; p.rentDebt = f.debt
    p.vet = { y = V.year, w = p.vet and not A.war() and p.vet.w or 1, m = f.med and 1 or p.vet and p.vet.m or 0, live = A.war() and 1 or nil }
    if f.med then Hero.gainCraft(p, 24, 4); if f.cid then V.Politics.addFame(f.cid, f.med * 5) end end
    local s = L('Фронт позади. Чин: ', 'The front is behind you. Rank: ') .. T(RANK[f.r]) .. (f.med and L(', награда: ', ', award: ') .. T(MED[f.med]) or '') .. '.'
    Past.add(s, true); V.log(L('Армия', 'The army'), s)
    if f.job and W.S(V.hero) == f.job.cid and not V.Jobs.current and not M.unfit(p, f.job.roleId, f.job.craftId, f.job.load) then V.Jobs.current = f.job; p.job, p.jobTitle = f.job.roleId, f.job.posTitle .. ' · ' .. (f.job.employer or ''); V.err = L('Место на работе сохранили.', 'Your post was kept for you.')
    elseif f.was and V.Jobs.current then
      if M.unfit(p, f.was, 24, V.Jobs.current.load) then V.Jobs.quit(); V.err = L('Вас проводили со службы с почётом и пенсией.', 'You were seen off from the service with honours and a pension.')
      elseif f.r > f.was then A.promote(f.r) end
    end
    local ev = A.war(); if ev then ev.served = 1 end
    A.f = nil; V.screen = W.S(V.hero) and 'place' or 'map'
    local bad; for _, k in ipairs({ 'blind', 'leg', 'arm', 'eye' }) do if not bad and M.has(p, k) and not p.seen1 then bad = k end end
    if bad and p.pension then p.seen1 = 1; Scene.push('maimed', { n = T(KIND[bad][1]) .. '.' }) end
    return true
  end)
end
function A.promote(r)
  local j = V.Jobs.current; local q = V.Jobs.role(r); if not j or not q then return end
  local was = V.Jobs.role(j.roleId); local k = q[6] / was[6]
  j.roleId, j.posTitle, j.tier, j.load = r, L(q[4], q[5]), q[3], q[8]; j.basePay = round((j.basePay or j.weeklyPay) * k); j.weeklyPay = round(j.weeklyPay * k)
  V.person.job, V.person.jobTitle = r, j.posTitle .. ' · ' .. (j.employer or '')
end
function A.desert()
  local f, p = A.f, V.person; if not f or f.over then return false end
  return App.tx(function()
    local cid = f.cid or p.startCid or 1
    if f.was and V.Jobs.current then V.Jobs.quit() end
    A.f = nil; V.screen = W.S(V.hero) and 'place' or 'map'
    Past.add(L('Ушёл с фронта без разрешения.', 'Left the front without leave.'), true); p.mil = nil
    if O.hit((O.sneak(48))) then V.err = L('Три ночи лесом и чужими сараями. Вас не нашли, но на площадь лучше не ходить.', 'Three nights through woods and other people\'s barns. They did not find you, but better keep off the square.'); V.Politics.addFame(cid, -10)
    else V.err = L('Патруль встретил вас у второго сарая.', 'A patrol met you at the second barn.'); EduLaw.openCase(cid, L('Дезертирство', 'Desertion'), 60, 40, 2) end
    return true
  end)
end
local function drawFront()
  local f, p = A.f, V.person
  if not f then V.screen = W.S(V.hero) and 'place' or 'map'; return end
  V.header(L('Фронт', 'The front'), L('чин: ', 'rank: ') .. T(RANK[f.r]) .. L(' · боёв позади ', ' · battles behind ') .. f.n - 1 .. L(' из 3', ' of 3'))
  Pen.show('front' .. min(3, f.n), 8, 88, 471, 330, function()
    -- a dugout, a parapet of sandbags, wire, far smoke
    Pen.man(150, 300, 92, { coat = 1, hat = 'cap', arms = { 14, 44, -14, 44 } }); Pen.man(208, 300, 88, { coat = 4, hat = 'cap', face = -1, arms = { 20, 56, -16, 40 } })
    for r = 0, 2 do for k = 0, 6 do Pen.shape(Pen.oval(276 + k * 30 + r % 2 * 14, 292 - r * 17, 17, 9, 12), r == 1 and 3 or 2) end end
    for k = 0, 3 do local x = 262 + k * 64; Pen.path({ x, 246, x + 20, 206 }); Pen.path({ x + 20, 246, x, 206 }); Pen.path({ x - 8, 232, x + 60, 222 }); Pen.path({ x - 8, 218, x + 60, 234 }) end
    Pen.solid(62, 224, 8, 76); Pen.box(40, 252, 52, 48); Pen.shape({ 20, 252, 66, 218, 112, 252 }, 3)
    for k = 0, 2 do local x = 330 + k * 46; for q = 0, 3 do Pen.ball(x + q * 5, 170 - q * 15 - k * 6, 7 + q * 3, q % 2 == 0 and 2 or 4, 6 + q * 2) end end
    Pen.path({ 8, 196, 90, 182, 180, 190, 280, 178, 380, 188, 471, 180 })
    Pen.path({ 120, 120, 128, 112, 136, 118, 144, 112, 152, 120 }); Pen.path({ 176, 138, 182, 132, 188, 137, 194, 132, 200, 138 })
    for e = 0, 2 do Pen.path({ 8, 301 + e, 471, 301 + e }) end; Pen.lines(8, 304, 463, 22, 5)
  end)
  local y = 322
  if f.over then
    y = V.wrap(f.home and L('Для вас война кончилась: носилки, поезд, белые простыни.', 'The war is over for you: a stretcher, a train, white sheets.') or L('Ваш срок вышел. На вокзале играет оркестр, и никто не знает, в каком темпе.', 'Your term is over. A band plays at the station, and nobody knows how fast.'), y, 444, 26, 4) + 8
    if f.med then y = V.wrap(L('С вами домой едет ', 'Going home with you: ') .. T(MED[f.med]) .. '.', y, 444, 26, 2) + 6 end
    V.btn(8, 600, 464, 70, L('Домой', 'Home'), A.home)
    return
  end
  y = V.wrap(T(PART[f.n][f.q]), y, 444, 26, 4) + 8
  V.wrap(f.r >= 119 and L('Впереди сражение. Войсками командуете вы.', 'A battle lies ahead. You command the troops.') or L('Через три недели атака. Ваше дело дойти до той траншеи.', 'The attack is in three weeks. Your part is to reach that trench.'), y, 444, 24, 2)
  V.text(16, 520, L('Здоровье ', 'Health ') .. p.health .. L(' · выучка ', ' · drill ') .. Hero.craftLevel(p, 24), 448, 18)
  V.btn(8, 552, 464, 70, A.fighting() and L('Вернуться в бой', 'Back to the battle') or L('В бой', 'Into battle'), A.battle)
  if A.fighting() then return end
  V.btn(8, 632, 464, 54, L('Уйти ночью через лес', 'Slip away through the wood at night'), function() V.confirm(L('Дезертировать?', 'Desert?'), L('Если поймают, будет суд, а в строгой стране в войну за это казнят. Если не поймают, помнить будете сами.', 'If you are caught there will be a trial, and a strict country hangs deserters in war. If not, you will remember it yourself.'), A.desert, L('Уйти', 'Leave')) end)
end
Scene.add({ army_call = { big = true, t = {'Часть поднята по тревоге','The unit is called out'}, x = {'Война. Ваша часть уходит сегодня. На плацу непривычно тихо, даже старшина говорит обычным голосом.','It is war. Your unit leaves today. The parade ground is unusually quiet, and even the sergeant major speaks in an ordinary voice.'}, o = {
  { {'Идти вместе со всеми','Go with the others'}, function(p) return A.start(p) end },
  { {'Подать в отставку','Resign'}, function(p) V.Jobs.quit(); V.Politics.addFame(W.S(V.hero) or p.startCid, -8); p.mil = nil; return L('Рапорт приняли молча. Чернила одолжили свои.', 'Your paper was taken in silence. They lent you the ink.') end } } } })
function A.week(p)
  local ev = A.war()
  if ev and A.inArmy() and not A.f and not ev.served and not Scene.q[1] and W.S(V.hero) then ev.served = 1; Scene.push('army_call', {}) end
end
H.ROLE[116], H.ROLE[117], H.ROLE[118], H.ROLE[119], H.ROLE[120] = 'seek', 'seek', 'truth', 'truth', 'truth'
H.CALL.soldier, H.CALL.command = {'Ракета взлетела: пора.','The flare is up: it is time.'}, {'Карта разложена, карандаши остры.','The map is spread, the pencils are sharp.'}
H.THANKS.soldier, H.THANKS.command = {'Однополчанин нашёл вас через три города. Принёс ту самую фляжку.','A comrade found you three towns away. He brought that very flask.'}, {'Солдат отдал вам честь на рынке, с капустой под мышкой.','A soldier saluted you in the market with a cabbage under his arm.'}
Gigs.GAME.soldier, Gigs.GAME.command = {'бой','a battle'}, {'командование','command'}
App.reg('army', {
  reset = function() A.f = nil end, week_end = week,
  extra = function() return { f = A.f } end, setExtra = function(x) A.f = x.f end,
  screens = { front = drawFront },
})
