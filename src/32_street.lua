-- 32_street.lua: the dark side: robbers in bad towns, night visits to other people's houses, a gang, districts and the king of the streets
local V = App.V
local fl, min, max, round, clamp = App.math.fl, App.math.min, App.math.max, App.math.round, App.math.clamp
local L, roll = V.L, V.roll
local W, Know, Hero, Scene, Week, EduLaw, Civic = V.World, V.Know, V.Hero, V.Scene, V.Week, V.EduLaw, V.Civic
local dice = Scene.dice
local function T(v) return L(v[1], v[2]) end
local function now() return V.elapsed or 0 end

-- rep 0..100: the name in the streets; heat[country] 0..100: how hard the police look; gang { n, f, s, l }; turf[town] 0..100
local S
local function blank() return { rep = 0, heat = {}, gang = {}, turf = {}, dead = {}, kills = 0, jobs = 0, last = -9, cop = {} } end
S = blank()
local M = {}
V.Street = M
function M.get() return S end

local function land(cid) local t = W.Cities()[cid or 0]; return t and t.country or W.C(V.hero) end
local function heat(cid) return S.heat[land(cid)] or 0 end
M.heat = heat
local function warm(cid, n) local c = land(cid); S.heat[c] = clamp(heat(cid) + (S.cop[cid] and n > 0 and round(n / 2) or n), 0, 100) end
local function name(n) S.rep = clamp(S.rep + n, 0, 100); if n > 0 then V.Odds.xp(min(12, n * 2)) end end
M.name = name
local function nerve(p) return V.Odds.s(1) * 2 + V.Odds.s(2) + V.Odds.s(3) + (p.inj and -12 or 0) + fl(Hero.craftLevel(p, 24) / 4) + fl(S.rep / 8) end
local function armed() return V.Goods and V.Goods.has('safe') and 8 or 0 end
local function crew() local n = 0; for _, m in ipairs(S.gang) do n = n + m.s end; return n end
local function kings() local n = 0; for _, v in pairs(S.turf) do if v >= 100 then n = n + 1 end end; return n end
function M.title()
  local k = kings()
  return k >= 3 and L('король улиц', 'king of the streets') or k > 0 and L('хозяин города', 'boss of a town') or S.rep >= 50 and L('вас обходят стороной', 'people step aside') or S.rep >= 20 and L('имя на слуху', 'a known name') or S.rep > 0 and L('мелкая рыба', 'small fry') or L('чистые руки', 'clean hands')
end
-- The master of a town's streets until somebody moves him
function M.boss(cid)
  local t = W.Cities()[cid]
  local n = (S.dead[cid] or 0)
  local first = T(({ {'Сава','Sava'}, {'Фома','Foma'}, {'Аркадий','Arkady'}, {'Мирон','Miron'}, {'Лука','Luka'}, {'Клим','Klim'} })[roll(cid * 7, 731 + n, 6)])
  local nick = T(({ {'Портной','the Tailor'}, {'Косой','Crosseye'}, {'Бухгалтер','the Bookkeeper'}, {'Тихий','the Quiet'}, {'Мясник','the Butcher'}, {'Скрипач','the Fiddler'}, {'Гвоздь','the Nail'} })[roll(cid * 11, 733 + n, 7)])
  return first .. ' ' .. nick, 12 + t.class * 14 + (10 - (t.d and t.d.safe or 5)) * 3 + roll(cid, 735 + n, 15)
end
local function caught(cid, charge, fine, days, add)
  local c = V.Odds.caught(cid, 14 + (add or 0))
  if dice(100) > c then return false end
  EduLaw.openCase(cid, charge, fine, days, 3); V.Politics.addFame(cid, -5); return true
end
local function can(e, mins)
  local p = V.person
  if V.jailed and V.jailed() then return false end
  if p.energy < e + 8 then V.err = L('Нет сил на такое дело.', 'No strength for such a job.'); return false end
  if S.last == now() then V.err = L('На сегодня хватит. Жадных ловят первыми.', 'Enough for today. The greedy are caught first.'); return false end
  return Week.spend(mins)
end
local function take(p, n) p.cash = p.cash + n; S.got = (S.got or 0) + n end

-- ---------------------------------------------------------------- small jobs
local function loot(stars, n) return max(1, round(n * ({ 0, 0.7, 1, 1.5 })[stars + 1])) end
function M.pocket()
  local cid, p = W.S(V.hero), V.person
  if not can(8, 60) then return false end
  return App.tx(function()
    S.last = now(); S.jobs = S.jobs + 1; p.energy = p.energy - 8; warm(cid, 3)
    return V.Hands.gig('purse', { id = 'purse', c = cid, lv = min(3, W.Cities()[cid].class), dark = 1, back = 'street' })
  end)
end
function M.shoplift()
  local cid, p = W.S(V.hero), V.person
  if not can(10, 60) then return false end
  return App.tx(function()
    S.last = now(); S.jobs = S.jobs + 1; p.energy = p.energy - 10; warm(cid, 4)
    return V.Hands.gig('shelf', { id = 'shelf', c = cid, lv = 1, dark = 1, back = 'street' })
  end)
end
local function ends()
  local E, N = V.Gigs.ENDS, V.Gigs.NAMES
  N.purse, N.shelf, N.burgle, N.big = {'По карманам','Picking pockets'}, {'Кража в лавке','Shoplifting'}, {'Чёрный ход','The back door'}, {'Хранилище','The strongroom'}
  E.purse = function(c, stars, g)
    if stars > 0 then local n = loot(stars, 3 + dice(5) + W.Cities()[g.c].class * 4); take(V.person, n); name(1); return L('В кошельке ', 'The purse held ') .. V.dollars(n) .. L(' и чужая расчёска.', ' and a stranger\'s comb.') end
    if c.quit then return L('Зато совесть выспится.', 'At least your conscience will sleep.') end
    return caught(g.c, L('Карманная кража','Pickpocketing'), 12, 7, 22) and L('Вас отвели в участок, будет суд.', 'You were taken to the station, there will be a trial.') or L('Вы вырвались и два квартала не оборачивались.', 'You broke free and did not look back for two blocks.')
  end
  E.shelf = function(c, stars, g)
    if stars > 0 then
      local n = loot(stars, 5 + dice(5) + W.Cities()[g.c].class * 5); take(V.person, n); name(1); V.person.rations = (V.person.rations or 0) + 1
      return L('Вещи ушли за ', 'The things went for ') .. V.dollars(n) .. L(', и колбаса осталась себе.', ', and the sausage stayed with you.') .. (stars == 1 and caught(g.c, L('Кража в лавке','Shoplifting'), 16, 8, -6) and L(' Хозяин вспомнил ваше лицо. Будет суд.', ' The owner remembered your face. There will be a trial.') or '')
    end
    if c.quit then return L('Сдача с покупки оказалась верной.', 'The change was right.') end
    return caught(g.c, L('Кража в лавке','Shoplifting'), 16, 8, 24) and L('Участок через дорогу. Будет суд.', 'The station is across the road. There will be a trial.') or L('Вас выгнали метлой. Метла новая, из той же лавки.', 'You were chased out with a broom. A new one, from the same shop.')
  end
  E.burgle = function(c, stars, g)
    if stars > 0 then M.enter(g.k, g.c, stars, g.n); g.back = 'burgle'; return L('Дверь открылась. Дом спит.', 'The door opened. The house sleeps.') end
    if c.quit then return '' end
    return caught(g.c, L('Попытка взлома','Attempted burglary'), 25, 9, 4) and L('На скрип вышел сосед с фонарём. Будет суд.', 'A neighbour with a lantern heard the creak. There will be a trial.') or L('Собака за забором одобрительно промолчала.', 'The dog behind the fence kept a tactful silence.')
  end
  E.big = function(c, stars, g) return M.raid(g.k, g.p, stars, c) end
end
function M.mug()
  local cid, p = W.S(V.hero), V.person
  if not can(16, 90) then return false end
  S.last = now(); S.jobs = S.jobs + 1; p.energy = p.energy - 16
  local s = dice(5)
  S.mark = { k = s, n = 6 + dice(8) + W.Cities()[cid].class * 5 + (s == 2 and 14 or 0) }
  Scene.push('st_mug' .. s, { m = S.mark.n }); V.screen = 'scene'
  return true
end
local MARK = {
  { {'Клерк с портфелем. Прижимает его к груди, как ребёнка.','A clerk with a case. He holds it like a child.'}, 20, 'bowler' },
  { {'Господин в хорошем пальто, навеселе. Поёт и здоровается с фонарями.','A gentleman in a good coat, tipsy. He sings and greets the lamps.'}, 10, 'top' },
  { {'Грузчик после смены. Плечи не помещаются в переулок.','A docker after his shift. His shoulders do not fit the lane.'}, 45, 'cap' },
  { {'Старуха с узлом. Смотрит прямо на вас: «Ты чей будешь?»','An old woman with a bundle. She looks straight at you: "Whose boy are you?"'}, 15, 'scarf' },
  { {'Отставной военный, идёт в ногу сам с собой.','A retired soldier, marching in step with himself.'}, 60, 'helm' },
}
for k, m in ipairs(MARK) do
  Scene.add({ ['st_mug' .. k] = { must = true, t = {'Переулок','The lane'}, x = m[1], o = {
    { {'Преградить дорогу','Block the way'}, function() M.meet(k); return L('Вы вышли из тени.', 'You stepped out of the shadow.') end, {'',''} },
    k == 4 and { {'Донести ей узел до дома','Carry the bundle home for her'}, { mood = 14, honor = 2, satiety = 25 }, {'Дома она накормила вас и спрятала кошелёк при вас, не стесняясь.','She fed you at home and hid her purse before your eyes, without shame.'} } or { {'Пропустить','Let him pass'}, { stress = -2 }, {'Прохожий так и не узнал, какой сегодня был вечер.','He never learned what kind of evening it was.'} } } } })
end
-- face to face: the stranger shows what he is about to do, and one answer fits it. Fear to the brim: he gives the purse; anger to the brim: he hits
V.Rules.add('mug', {'Ограбление','A robbery'},
  {'Довести страх прохожего до края раньше, чем его злость.','Fill the stranger\'s fear before his anger.'},
  {'Смотрите, что он делает, и отвечайте на это. Руки дрожат: требуйте. Озирается: заслоните дорогу. Сжал кулаки: сбавьте тон. Лезет за пазуху: держите руку. Верный ответ удаётся не всегда, шанс зависит от вашей силы и имени.','Watch what he does and answer it. His hands shake: demand. He looks around: block the way. He clenches his fists: lower your tone. He reaches into his coat: hold the arm. The right answer does not always work: the odds depend on your strength and name.'},
  {'Злость через край: он бьёт, и кошелька можете лишиться вы. Вышли ходы: идёт патруль.','Anger boils over: he strikes, and it may be you who loses the purse. Out of moves: the patrol comes.'})
local CUE = {
  { {'У него дрожат руки.','His hands are shaking.'}, {'Он сглотнул и попятился.','He swallowed and stepped back.'} },
  { {'Он озирается: ищет, кого позвать.','He looks around for somebody to call.'}, {'Он косится на освещённую улицу.','He glances at the lit street.'} },
  { {'Он сжал кулаки.','He clenched his fists.'}, {'Он шагнул вам навстречу.','He took a step towards you.'} },
  { {'Он медленно лезет за пазуху.','He slowly reaches into his coat.'}, {'Его рука пропала в кармане.','His hand disappeared in a pocket.'} },
}
local ANSWER = { {'Требовать кошелёк','Demand the purse'}, {'Заслонить дорогу','Block the way'}, {'Сбавить тон','Lower your tone'}, {'Держать его руку','Hold his arm'} }
function M.meet(k)
  S.mark = S.mark or { k = k, n = 15 }; S.mark.k = k
  S.m = { k = k, n = S.mark.n, fear = 0, rage = MARK[k][2] // 4, left = 7, cue = dice(4), v = dice(2) }
  V.screen = 'mug'
end
-- the old woman is a woman in the words, too
local SHE = { {'ему','ей'}, {'У него','У неё'}, {'Его рука','Её рука'}, {'Держать его','Держать её'}, {'его часы','её часы'}, {'с ним%.','с ней.'}, {'Упал и больше не встал','Упала и больше не встала'}, {'не разозлился','не разозлилась'}, {'разозлился','разозлилась'}, {'бросился','бросилась'}, {'попятился','попятилась'}, {'оказался сильнее','оказалась сильнее'}, {' сам%.',' сама.'}, {'побежал на','побежала на'} }
for w in ('сглотнул сжал шагнул заговорил понял оттолкнул отдал принял разжал нашёл'):gmatch('%S+') do SHE[#SHE + 1] = { w .. '([ %.])', (w == 'нашёл' and 'нашла' or w .. 'а') .. '%1' } end
SHE[#SHE + 1] = { 'Он ', 'Она ' }; SHE[#SHE + 1] = { ' он ', ' она ' }
local function her(s) if V.ru and S.m and S.m.k == 4 then for _, p in ipairs(SHE) do s = s:gsub(p[1], p[2]) end elseif S.m and S.m.k == 4 then s = s:gsub('%f[%a]He%f[%A]', 'She'):gsub('%f[%a]he%f[%A]', 'she'):gsub('%f[%a]His%f[%A]', 'Her'):gsub('%f[%a]his%f[%A]', 'her'):gsub('%f[%a]him%f[%A]', 'her'):gsub('himself', 'herself') end; return s end
function M.mugOdds() local m = S.m; return clamp(62 + round(nerve(V.person) / 2) + armed() - MARK[m.k][2], 15, 92) end
local function mugEnd(m, win, text) text = her(text); m.over, m.win, m.say = true, win, text; V.log(L('Ночь','Night'), text); return true end
function M.answer(a) -- 1..4 the answers, 5 a knife
  local m, p, cid = S.m, V.person, W.S(V.hero) or 1
  if not m or m.over then return false end
  return App.tx(function()
    local tough = MARK[m.k][2]
    m.left = m.left - 1
    if a == 5 then m.knife = true; m.fear = m.fear + 45; m.rage = m.rage + 10 + tough * 4 // 5; m.say = tough >= 45 and L('Лезвие поймало свет фонаря. Он посмотрел на нож, как на вызов.', 'The blade caught the light of the lamp. He looked at it as at a challenge.') or L('Лезвие поймало свет фонаря.', 'The blade caught the light of the lamp.') -- a knife frightens the weak and angers the strong
    elseif a == m.cue then
      if dice(100) <= M.mugOdds() then m.fear = m.fear + 30; m.say = ({ L('Он заговорил тише.', 'He began to speak more quietly.'), L('Дороги нет, и он это понял.', 'There is no way out, and he knows it.'), L('Он разжал кулаки.', 'He opened his fists.'), L('В кармане был свисток. Теперь он у вас.', 'It was a whistle. Now you have it.') })[a]
      else m.fear = m.fear + 10; m.rage = m.rage + 10; m.say = L('Верно поняли, но вышло неуверенно.', 'You read him right, but it came out shaky.') end
    else m.rage = m.rage + 22 + tough // 5; m.say = ({ L('От крика он только разозлился.', 'Shouting only made him angry.'), L('Вы встали не там, и он вас оттолкнул.', 'You stood in the wrong place and he pushed you away.'), L('Он принял вежливость за слабость.', 'He took politeness for weakness.'), L('Вы схватили воздух.', 'You grabbed the air.') })[a] end
    m.fear, m.rage = min(100, m.fear), min(100, m.rage)
    local hard = m.knife and 2 or 1
    if m.rage >= 100 then
      warm(cid, 8 + hard * 6)
      if m.knife and dice(100) <= 22 then
        S.kills = S.kills + 1; name(8); take(p, m.n); warm(cid, 30); p.stress = clamp(p.stress + 35, 0, 100); p.mood = clamp((p.mood or 60) - 30, 0, 100); S.ghost = now() + 10 + dice(20)
        local c = caught(cid, L('Убийство', 'Murder'), 200, 90, 25)
        if V.Past then V.Past.add(L('Ночь, после которой вы перестали спать спокойно.', 'A night after which you no longer sleep well.'), true) end
        return mugEnd(m, true, L('Он бросился на нож. Упал и больше не встал. У вас ', 'He threw himself at the knife, fell and did not get up. You have ') .. V.dollars(m.n) .. L(' и его часы. Часы идут.', ' and his watch. It is still ticking.') .. (c and L(' Вас видели.', ' You were seen.') or ''))
      end
      name(-1)
      if dice(100) <= clamp(40 + tough - nerve(p) - armed(), 10, 90) then
        local lost = min(p.cash, round(p.cash * 0.15) + dice(6)); p.cash = p.cash - lost; p.health = max(6, p.health - 12 - fl(tough / 4)); p.stress = clamp(p.stress + 12, 0, 100)
        local c = caught(cid, L('Попытка грабежа', 'Attempted robbery'), 30, 7, 10)
        return mugEnd(m, false, L('Он оказался сильнее. Вы лежите в луже', 'He was the stronger one. You lie in a puddle') .. (lost > 0 and L(', а ваши ', ', and your ') .. V.dollars(lost) .. L(' уходят вместе с ним.', ' walk away with him.') or '.') .. (c and L(' Потом был участок.', ' Then came the police station.') or ''))
      end
      p.health = max(6, p.health - 5)
      return mugEnd(m, false, L('Он оттолкнул вас к стене и побежал на свет. Кошелёк убежал с ним.', 'He pushed you against the wall and ran for the light. The purse ran with him.') .. (caught(cid, L('Попытка грабежа', 'Attempted robbery'), 30, 7, 0) and L(' Через квартал он нашёл постового.', ' A block away he found a policeman.') or ''))
    elseif m.fear >= 100 then
      warm(cid, 8 + hard * 8); take(p, m.n); name(2 + hard); p.stress = clamp(p.stress + 6 + hard * 5, 0, 100)
      local c = caught(cid, L('Грабёж', 'Robbery'), 40 + m.n, 10 + hard * 9)
      return mugEnd(m, true, L('Он отдал кошелёк сам. Добыча ', 'He handed the purse over himself. You took ') .. V.dollars(m.n) .. '. ' .. (c and L('На углу стоял постовой.', 'A policeman stood at the corner.') or L('Шаги стихли.', 'The steps died away.')))
    elseif m.left <= 0 then
      warm(cid, 8); local run = dice(100) <= V.Odds.run(60)
      local c = not run and caught(cid, L('Попытка грабежа', 'Attempted robbery'), 30, 7, 40)
      return mugEnd(m, false, L('Из-за угла вышел патруль с фонарями. ', 'A patrol with lanterns turned the corner. ') .. (c and L('Убежать не вышло. Будет суд.', 'You did not get away. A trial follows.') or L('Вы ушли дворами, с пустыми руками.', 'You left through the yards, empty-handed.')))
    end
    m.cue, m.v = dice(4), dice(2)
    return true
  end)
end
-- a close view of the hands: 1 they shake, 2 a glance at the lit street, 3 fists, 4 a hand going into the coat; at the end a purse or a blow
local function palm(Pen, x, y, e) -- an open hand, e = -1 or 1: the side of the thumb
  Pen.lines(x - 15, y + 34, 30, 22, 3); Pen.box(x - 15, y + 34, 30, 22)
  Pen.path({ x - e * 9, y + 4, x - e * 2, y + 14, x - e * 3, y + 26 }); Pen.path({ x + e * 12, y + 6, x + e * 2, y + 10 })
  Pen.limb(x + e * 12, y + 16, 6, x + e * 26, y - 6, 5, 2)
  Pen.shape(Pen.soft({ x - 18, y - 4, x + 18, y - 4, x + 15, y + 36, x - 15, y + 36 }, 2), 2)
  for k = 0, 3 do local a = x - 13 + k * 9; Pen.limb(a, y + 2, 4.6, a + (k - 1.5) * 2.4, y - 28 - ({ 2, 7, 8, 1 })[e > 0 and k + 1 or 4 - k], 4, 2) end
end
local function fist(Pen, x, y, s)
  Pen.path({ x + 4 * s, y + 5 * s, x + 9 * s, y + 9 * s }); Pen.limb(x - 18 * s, y + 13 * s, 7 * s, x + 8 * s, y + 8 * s, 6 * s, 2)
  for k = 0, 3 do Pen.path({ x + (-19 + k * 12) * s, y - 2 * s, x + (-14 + k * 12) * s, y - 2 * s }); Pen.shape(Pen.soft({ x + (-25 + k * 12) * s, y - (20 + (k % 3 > 0 and 4 or 0)) * s, x + (-13 + k * 12) * s, y - (20 + (k % 3 > 0 and 4 or 0)) * s, x + (-13 + k * 12) * s, y + 8 * s, x + (-25 + k * 12) * s, y + 8 * s }), 2) end
  Pen.lines(x - 16 * s, y + 24 * s, 34 * s, 26 * s, 3); Pen.box(x - 17 * s, y + 24 * s, 35 * s, 26 * s)
  Pen.shape(Pen.soft({ x - 27 * s, y - 20 * s, x + 25 * s, y - 20 * s, x + 25 * s, y + 18 * s, x + 14 * s, y + 27 * s, x - 14 * s, y + 27 * s, x - 27 * s, y + 18 * s }, 2), 2)
end
function M.hands(Pen, c, over)
  if over and c == 1 then -- the purse on a palm
    Pen.ball(393, 262, 4); Pen.ball(401, 262, 4); Pen.solid(378, 268, 38, 4); Pen.shape(Pen.soft({ 380, 272, 414, 272, 426, 306, 368, 306 }, 2), 4)
    for k = 0, 3 do Pen.limb(352 + k * 4, 318 - k * 4, 6, 420 + k * 6, 316 - k * 5, 5, 2) end
    Pen.shape(Pen.soft({ 340, 312, 430, 310, 440, 322, 412, 342, 366, 344 }, 2), 3); Pen.lines(356, 344, 44, 22, 3); Pen.box(354, 344, 48, 22)
  elseif over then fist(Pen, 392, 300, 1.25); for k = 0, 9 do local a = k * 0.6283; Pen.path({ 396 + math.cos(a) * 50, 292 + math.sin(a) * 46, 396 + math.cos(a) * (60 + k % 2 * 8), 292 + math.sin(a) * (56 + k % 2 * 8) }) end
  elseif c == 1 then palm(Pen, 366, 296, 1); palm(Pen, 428, 302, -1)
    for e = 0, 1 do for k = 0, 2 do local a, b = 340 + e * 114, 276 + k * 16; Pen.path({ a, b, a + (e == 0 and -5 or 5), b + 4, a, b + 8 }) end end
  elseif c == 2 then -- the corner with a lamp and somebody under it
    Pen.man(428, 346, 58, { coat = 1, legs = 1, hat = 'helm', belt = true }); Pen.lamp(396, 350, 104)
    for k = 0, 8 do local a = k * 0.7; Pen.path({ 396 + math.cos(a) * 18, 254 + math.sin(a) * 16, 396 + math.cos(a) * 27, 254 + math.sin(a) * 24 }) end
    for r = 0, 8 do Pen.path({ 330, 236 + r * 15, 366, 246 + r * 12 }) end; for r = 0, 8 do Pen.path({ 336 + r % 2 * 14, 238 + r * 15, 336 + r % 2 * 14, 252 + r * 14 }) end; Pen.path({ 366, 232, 366, 352 })
    for r = 0, 2 do for k = 0, 4 do Pen.path({ 336 + k * 27 + r % 2 * 12, 354 + r * 6, 350 + k * 27 + r % 2 * 12, 354 + r * 6 }) end end
  elseif c == 3 then fist(Pen, 364, 292, 0.98); fist(Pen, 430, 298, 0.98)
  else -- the coat, its lapel, and a sleeve that ends behind it
    Pen.shape({ 398, 232, 424, 232, 440, 262, 424, 268, 432, 276, 404, 330, 392, 300 }, 2)
    for k = 0, 2 do Pen.path({ 386 + k * 5, 296 + k * 6, 396 + k * 3, 290 + k * 7 }) end
    Pen.limb(352, 352, 17, 398, 304, 13, 3); Pen.ball(404, 344, 4); Pen.ball(404, 360, 4)
    Pen.path({ 396, 232, 392, 366 }); Pen.lines(332, 234, 62, 132, 4); Pen.slope(396, 236, 66, 128, 7)
  end
end
local function drawMug()
  local m, Pen = S.m, V.Pen
  if not m then V.screen = 'street'; return end
  if V.Rules.gate('mug') then return end
  V.header(L('Переулок', 'The lane'), m.over and (m.win and L('вышло', 'it worked') or L('не вышло', 'it failed')) or L('ходов до патруля: ', 'moves until the patrol: ') .. m.left)
  local c = m.over and (m.win and 1 or 3) or m.cue
  Pen.show('lane', 8, 92, 471, 372, function()
    Pen.mark(Pen.oval(198, 264, 82, 108, 24)); Pen.mark({ 92, 376, 112, 342, 160, 328, 236, 328, 286, 342, 304, 376 }) -- clear air round the stranger
    Pen.lamp(62, 346, 214)
    -- brick walls running away, the moon, the cobbles
    Pen.shape({ 366, 104, 374, 116, 386, 118, 376, 128, 362, 126, 356, 114 }, 2, 2)
    for e = -1, 1, 2 do local x = 240 + e * 232
      for r = 0, 12 do local a, b = 92 + r * 20, 150 + r * 12; Pen.path({ x, a, x - e * 150, b }); for q = 0, 3 do local t = (q + (r % 2) * 0.5) / 4; if t < 1 then Pen.path({ x - e * 150 * t, a + (b - a) * t, x - e * 150 * t, a + 20 + (b + 12 - a - 20) * t }) end end end
      Pen.mark({ x, 92, x - e * 150, 150, x - e * 150, 300, x, 352 })
    end
    for k = 0, 2 do Pen.house(206 + k * 36, 300, 26 + k % 2 * 6, true) end
    for r = 0, 5 do local y = 306 + r * r * 2.6; for k = 0, 11 do local s = 20 + r * 9; local x = 240 + (k - 5.5 + r % 2 * 0.5) * s; Pen.path({ x - s * 0.4, y + 2, x - s * 0.2, y, x + s * 0.2, y, x + s * 0.4, y + 2 }) end end
  end)
  -- the stranger, close enough to see the eyes, and what his hands are doing
  V.rest()
  local o = V.oy; V.oy = 0
  V.Face.who(96, 160, 2.04, { name = 'stranger ' .. m.k .. m.n, fem = m.k == 4, age = ({ 34, 52, 41, 74, 61 })[m.k], craftId = ({ 11, 16, 21, 12, 14 })[m.k] }, (c == 3 or m.rage > m.fear + 25) and 2 or nil)
  V.rest()
  V.cut(0, 373, 480, 18); V.ink(8, 373, 464, 2)
  V.cut(324, 226, 146, 146); V.box(324, 226, 146, 146); V.box(327, 229, 140, 140)
  Pen.show('hands' .. c .. (m.over and 'x' or ''), 330, 232, 464, 366, function() V.pause(3); M.hands(Pen, c, m.over) end)
  V.oy = o
  if V.dry then return end
  if m.over then
    V.wrap(m.say, 372, 444, 28, 8)
    V.btn(8, 610, 464, 68, L('Уйти', 'Leave'), function() App.tx(function() S.m = nil; return true end); V.screen = 'street' end); return
  end
  V.bar(358, L('Страх','Fear'), m.fear, 100); V.bar(388, L('Злость','Anger'), m.rage, 100)
  local y = V.wrap(m.say and her(m.say) or '', 420, 404, 21, 2)
  V.bold(16, 464, her(T(CUE[m.cue][m.v])), 448, 21)
  for k, d in ipairs(ANSWER) do V.btn(8 + (k - 1) % 2 * 236, 498 + fl((k - 1) / 2) * 60, 228, 55, her(T(d)), function() M.answer(k) end) end
  V.btn(8, 620, 228, 54, m.knife and L('Нож уже в руке', 'The knife is out') or L('Достать нож', 'Draw a knife'), function() if m.knife then V.err = L('Второго ножа у вас нет.', 'You have no second knife.') else M.answer(5) end end)
  V.btn(244, 620, 228, 54, L('Отступить', 'Step back'), function() App.tx(function() S.m = nil; return true end); V.err = L('Вы извинились и спросили, который час.', 'You apologised and asked the time.'); V.screen = 'street' end)
  V.Rules.mark('mug', 440, 420)
end

-- ---------------------------------------------------------------- other people's houses: rooms in the dark, a creaking floor and a sleeping owner
-- what the burglary (47_night.lua) needs from here
M.kit = { can = can, take = take, warm = warm, caught = caught, name = name, nerve = nerve, armed = armed }

-- ---------------------------------------------------------------- the gang and the streets
local GN = { {'Шило','Awl'}, {'Борода','Beard'}, {'Студент','Student'}, {'Рыжая','Red Rose'}, {'Моряк','Sailor'}, {'Лиса','Vixen'}, {'Кирпич','Brick'}, {'Немой','Mute'}, {'Графиня','Countess'}, {'Пекарь','Baker'} }
function M.recruits(cid)
  local out, mo = {}, V.year * 12 + V.current()
  for k = 1, 3 do local i = roll(cid * 19 + k, mo, #GN); local n = T(GN[i]); local have
    for _, m in ipairs(S.gang) do if m.n == n then have = true end end; for _, m in ipairs(out) do if m.n == n then have = true end end
    if not have then out[#out + 1] = { n = n, f = i == 4 or i == 6 or i == 9, s = 8 + roll(cid + k * 5, mo + 1, 22), l = 60, c = cid } end end
  return out
end
function M.hire(m)
  local p = V.person; local cost = m.s * 2
  if #S.gang >= 5 then V.err = L('Пятеро уже много: за одним столом не помещаетесь.', 'Five is plenty: the table is full.'); return false end
  if S.rep < 5 then V.err = L('«А ты кто?» Сначала нужно имя. Его делают делами.', '"And who are you?" First make a name by deeds.'); return false end
  if p.cash < cost then V.err = L('Задаток: ', 'An advance: ') .. V.dollars(cost) .. '.'; return false end
  return App.tx(function() p.cash = p.cash - cost; S.gang[#S.gang + 1] = m; V.err = m.n .. L(' теперь с вами.', ' is with you now.'); return true end)
end
-- The bank, the cash van, the depot: three steps with a plan made beforehand
local BIG = { { {'Лавка ювелира','The jeweller'}, 1, 90, 25 }, { {'Почтовый вагон','The mail car'}, 2, 220, 45 }, { {'Банк','The bank'}, 3, 520, 70 } }
local PLAN = { { {'Ночью, через крышу','At night, by the roof'}, -10, 0.8 }, { {'Днём, в масках и быстро','By day, masked and fast'}, 12, 1.15 }, { {'В форме инкассаторов','Dressed as cash guards'}, 0, 1 } }
function M.big(k, plan)
  local cid, p = W.S(V.hero), V.person
  local b, q = BIG[k], PLAN[plan]
  if #S.gang < k then V.err = L('Нужны люди: ', 'People needed: ') .. k .. '.'; return false end
  if S.bigDay and now() - S.bigDay < 30 then V.err = L('После прошлого дела надо выждать дней: ', 'After the last job wait days: ') .. 30 - (now() - S.bigDay) .. '.'; return false end
  if not can(35, 240) then return false end
  return App.tx(function()
    S.last, S.bigDay = now(), now(); S.jobs = S.jobs + 1; p.energy = p.energy - 35; S.pick = nil
    return V.Hands.gig('safe', { id = 'big', c = cid, k = k, p = plan, lv = k, dark = 1, back = 'street' })
  end)
end
function M.raid(k, plan, stars, c) -- the safe is open or not; the rest is people and luck. c.bags: how much was taken, c.alarm: the bell rang
  local cid, p = W.S(V.hero) or 1, V.person
  local b, q = BIG[k], PLAN[plan]
  local bags = c and c.bags or 3
  return App.tx(function()
    if c and not c.alarm and bags == 0 then warm(cid, 6); return c.quit and L('Разошлись по одному, как пришли.', 'You left one by one, as you came.') or caught(cid, L('Попытка налёта', 'An attempted raid'), 60, 20, 10) and L('Сторож запомнил лица. Будет суд.', 'The watchman remembered your faces. A trial follows.') or L('Ушли через крышу, ни с чем.', 'You left by the roof with nothing.') end
    local ok = dice(100) <= clamp(58 + crew() - b[4] + nerve(p) / 2 - q[2] - fl(heat(cid) / 4) - (c and c.alarm and 34 or 0) + (V.Odds.s(4) - 5) * 3, 6, 94)
    warm(cid, 25 + k * 10)
    local s = T(b[1]) .. '. '
    if ok then
      local n = round(b[3] * q[3] * (0.35 + bags * 0.25) * (80 + dice(40)) / 100); local mine = round(n / (1 + #S.gang * 0.5)); take(p, mine); name(6 + k * 4)
      for _, m in ipairs(S.gang) do m.l = min(100, m.l + 10); m.s = min(60, m.s + 2) end
      s = s .. L('Чисто. Всего ', 'Clean. In all ') .. V.dollars(n) .. L(', ваша доля ', ', your share ') .. V.dollars(mine) .. '.'
    else
      p.health = max(5, p.health - 10 - dice(15)); local m = S.gang[dice(#S.gang)]
      s = s .. L('Сработал колокол. Отстреливались до угла. ', 'The bell rang. It was a fight to the corner. ')
      if m and dice(2) == 1 then for i, x in ipairs(S.gang) do if x == m then table.remove(S.gang, i); break end end; s = s .. m.n .. L(' не вернулся.', ' did not come back.') end
    end
    if caught(cid, L('Вооружённый налёт', 'Armed raid'), 150, 45, ok and 0 or 30) then s = s .. L(' Вас опознали, будет суд.', ' You were identified, a trial follows.') end
    V.log(L('Налёт','Raid'), s)
    return s
  end)
end
function M.fight(way) -- 1 push his people out, 2 talk, 3 kill the boss
  local cid, p = W.S(V.hero), V.person
  local boss, str = M.boss(cid)
  if #S.gang < 1 and way ~= 3 then V.err = L('Одному улицы не взять. Соберите людей.', 'Nobody takes the streets alone. Gather people.'); return false end
  if not can(28, 180) then return false end
  return App.tx(function()
    S.last = now(); p.energy = p.energy - 28
    local my = crew() + nerve(p) / 2 + armed() + (S.turf[cid] or 0) / 4
    local s
    if way == 2 then
      if dice(100) <= V.Odds.calc(34 + fl(S.rep / 3), { { k = 5, w = 5 }, { k = 4, w = 2 } }) then local n = 12 + dice(10); S.turf[cid] = min(90, (S.turf[cid] or 0) + n); s = boss .. L(' уступил вам рынок. Чай был крепкий, руки на виду.', ' gave up the market. The tea was strong and all hands were on the table.')
      else name(-2); s = boss .. L(' выслушал, посмеялся и вылил ваш чай в фикус.', ' listened, laughed and poured your tea into the ficus.') end
    elseif way == 1 then
      warm(cid, 12)
      if dice(100) <= clamp(50 + my - str, 8, 92) then local n = 18 + dice(14); S.turf[cid] = min(100, (S.turf[cid] or 0) + n); name(4); s = L('Две улицы за вами. Фонари там теперь зажигают по вашему слову.', 'Two streets are yours. The lamps there are lit at your word now.')
      else p.health = max(5, p.health - 10 - dice(12)); S.turf[cid] = max(0, (S.turf[cid] or 0) - 10); for _, m in ipairs(S.gang) do m.l = m.l - 8 end; s = L('Отступали дворами. ', 'You fell back through the yards. ') .. boss .. L(' даже не вышел из дома.', ' did not even leave his house.') end
    else
      warm(cid, 35)
      if dice(100) <= clamp(22 + my - str / 2, 5, 80) then
        S.kills = S.kills + 1; S.dead[cid] = (S.dead[cid] or 0) + 1; S.turf[cid] = min(100, (S.turf[cid] or 0) + 45); name(14); p.stress = clamp(p.stress + 30, 0, 100); S.ghost = now() + 8 + dice(20)
        s = boss .. L(' больше не хозяин этих улиц. На похоронах было много цветов, и все смотрели на вас.', ' no longer rules these streets. There were many flowers at the funeral and everyone watched you.')
        if V.Past then V.Past.add(W.title(W.Cities()[cid]) .. L(': старого хозяина улиц не стало.', ': the old street boss is gone.'), true) end
        if caught(cid, L('Убийство', 'Murder'), 200, 100, 15) then s = s .. L(' Полиция тоже смотрела.', ' So did the police.') end
      elseif dice(100) <= 22 then p.health, p.alive, p.deathCause = 0, false, 'violence'; p.deathNote = boss .. L(' ждал вас. Стул напротив был уже отодвинут.', ' was waiting. The chair opposite had been drawn back.'); EduLaw.checkDeathBio(); return true
      else p.health = max(4, p.health - 35); name(-3); S.vend = now() + 5 + dice(12); s = boss .. L(' выжил и запомнил. Вас тоже пришлось зашивать.', ' survived and remembers. You had to be stitched up too.') end
    end
    if (S.turf[cid] or 0) >= 100 and not S.crown then S.crown = true; if V.Past then V.Past.add(L('Улицы города ', 'The streets of ') .. W.title(W.Cities()[cid]) .. L(' теперь ваши.', ' are yours now.')) end end
    V.log(L('Улица','Street'), s); V.err = s
    return true
  end)
end
function M.bribe() V.Power.go({ k = 'chief', back = 'street' }) end
function M.income(cid) local t = W.Cities()[cid]; local v = S.turf[cid] or 0; return round(v / 100 * (6 + t.class * 11) * (v >= 100 and 1.4 or 1)) end

-- ---------------------------------------------------------------- what the street does to people
local function flee(p, a) if V.Odds.hit((V.Odds.run(62))) then return L('Вы бежали, пока не кончился город. Потом вернулись.', 'You ran until the town ended. Then you came back.') end; p.cash = max(0, p.cash - a.m); p.health = max(6, p.health - 12); return L('Догнали на втором углу. Отдали ', 'They caught you at the second corner. You lost ') .. V.dollars(a.m) .. '.' end
local function brawl(p, a)
  if dice(100) <= 22 + nerve(p) + armed() then name(2); local n = dice(9); p.cash = p.cash + n; return L('Двое лежат, третий извиняется. У них нашлось ', 'Two are down, the third apologises. They had ') .. V.dollars(n) .. '.' end
  if dice(100) <= 4 then V.Body.die('crime', L('Надо было отдать кошелёк. В нём было ', 'The wallet should have been given up. It held ') .. V.dollars(a.m) .. '.'); return '' end
  p.cash = max(0, p.cash - a.m); return V.Body.hurt(p, dice(2) == 1 and 'ribs' or 'head', L('Их было трое. Забрали ', 'There were three. They took ') .. V.dollars(a.m) .. '.') or L('Их было трое.', 'There were three.')
end
Scene.add({
  st_hit = { t = {'Переулок без фонарей','A lane without lamps'}, x = {'Трое отделились от стены. «Вечер добрый. Что в карманах?» Вопрос задан так, будто ответ им известен.','Three men left the wall. "Good evening. What have you in your pockets?" They ask as if they knew the answer.'}, o = {
    { {'Отдать кошелёк','Give them the wallet'}, function(p, a) p.cash = max(0, p.cash - a.m); p.stress = clamp(p.stress + 10, 0, 100); return L('Забрали ', 'They took ') .. V.dollars(a.m) .. L('. Один пожелал хорошего вечера и, кажется, искренне.', '. One wished you a good evening and seemed to mean it.') end },
    { {'Бежать','Run'}, flee }, { {'Драться','Fight'}, brawl },
    { {'Заговорить им зубы','Talk them out of it'}, function(p, a) if V.Odds.hit((V.Odds.talk(W.S(V.hero) or 1, 30))) then V.Odds.xp(5); return L('Через десять минут они жаловались вам на начальство. Один просил совета о женитьбе.', 'In ten minutes they were complaining to you about their boss. One asked for advice on marriage.') end; p.cash = max(0, p.cash - a.m); p.stress = clamp(p.stress + 6, 0, 100); return L('«Красиво говорит. Жалко, что богатый». Забрали ', '"Speaks well. A pity he is rich." They took ') .. V.dollars(a.m) .. '.' end },
    { {'Назвать своё имя','Say your name'}, function(p, a) if S.rep >= 20 then name(1); return L('Молчание. Потом вас проводили до дома и несли вашу сумку.', 'Silence. Then they walked you home and carried your bag.') end; p.cash = max(0, p.cash - a.m); return L('Имя им ничего не сказало. Кошелёк сказал больше: ', 'The name told them nothing. The wallet told more: ') .. V.dollars(a.m) .. '.' end } } },
  st_home = { t = {'Чужие следы','Strange footprints'}, x = {'Дверь открыта, ящики на полу. Вор доел ваш суп и вымыл тарелку.','The door is open, drawers on the floor. The thief finished your soup and washed the plate.'}, o = {
    { {'Заявить в полицию','Tell the police'}, function(p, a) p.cash = max(0, p.cash - a.m); if dice(4) == 1 then p.cash = p.cash + a.m; return L('Нашли за день: вор вернулся за рецептом супа.', 'Found in a day: the thief came back for the recipe.') end; return L('Унесли ', 'Stolen: ') .. V.dollars(a.m) .. L('. В участке записали и вздохнули.', '. The station wrote it down and sighed.') end },
    { {'Поставить хороший замок · $6','Fit a good lock · $6'}, function(p, a) p.cash = max(0, p.cash - a.m - 6); S.lock = now() + 360; return L('Унесли ', 'Stolen: ') .. V.dollars(a.m) .. L('. Новый замок год будет хранить то, что осталось.', '. The new lock will guard what is left for a year.') end },
    { {'Спросить на улице','Ask in the street'}, function(p, a) if S.rep >= 15 then return L('К вечеру всё лежало у двери, с запиской «обознались».', 'By evening it all lay at the door with a note: "wrong address".') end; p.cash = max(0, p.cash - a.m); return L('Улица пожала плечами.', 'The street shrugged.') end } } },
  st_ghost = { t = {'Не спится','No sleep'}, x = {'Третью ночь вы слышите, как идут чужие часы. Вы продали их неделю назад.','For the third night you hear a stranger\'s watch ticking. You sold it a week ago.'}, o = {
    { {'Отнести деньги семье','Take money to the family'}, function(p) local n = min(p.cash, 40); p.cash = p.cash - n; p.mood = clamp((p.mood or 60) + 12, 0, 100); p.stress = clamp(p.stress - 15, 0, 100); return L('Вы оставили ', 'You left ') .. V.dollars(n) .. L(' под дверью. Часы стали тише.', ' at the door. The ticking grew softer.') end },
    { {'Выпить и забыть','Drink and forget'}, { health = -6, mood = 4, cash = -4 }, {'Забыли всё, кроме этого.','You forgot all but that.'} },
    { {'Прийти с повинной','Give yourself up'}, function(p) EduLaw.openCase(W.S(V.hero) or 1, L('Явка с повинной', 'Confession'), 20, 40, 2); p.stress = clamp(p.stress - 40, 0, 100); return L('Следователь налил чаю. Вы впервые выспались, на стуле.', 'The detective poured tea. You slept at last, on a chair.') end } } },
  st_vend = { t = {'Ответный визит','A return visit'}, x = {'Ночью в окно влетел камень, обёрнутый в карту города. Ваш дом обведён.','At night a stone came through the window, wrapped in a map of the town. Your house is circled.'}, o = {
    { {'Ударить первым','Strike first'}, function(p) if dice(100) <= 35 + crew() then name(6); return L('К утру карту перерисовали.', 'By morning the map had been redrawn.') end; p.health = max(5, p.health - 22); return L('Там вас и ждали.', 'They were waiting for just that.') end },
    { {'Заплатить за мир · $40','Pay for peace · $40'}, { cash = -40, stress = -6 }, {'Вам прислали новое стекло. С вырезанной буквой.','They sent you a new pane. With a letter cut into it.'} },
    { {'Уехать на время','Leave for a while'}, { stress = 6 }, {'Чемодан под кроватью всегда был хорошей мыслью.','A suitcase under the bed was always a good idea.'} } } },
  st_kid = { t = {'Ученик','An apprentice'}, x = {'Мальчишка лет двенадцати просится в банду. Говорит, что уже украл трамвай. Трамвай вернули.','A boy of twelve wants to join the gang. He says he has stolen a tram. The tram was returned.'}, o = {
    { {'Отвести в школу за ухо','Lead him to school by the ear'}, { mood = 10, honor = 3 }, {'Учительница спросила, не учились ли вы тут. Учились.','The teacher asked if you had studied here. You had.'} },
    { {'Пусть носит записки','Let him carry notes'}, function() name(2); return L('Записки он читал и исправлял ошибки.', 'He read the notes and corrected the spelling.') end } } },
})

local function day(p)
  if not p.alive or V.noEvents or Scene.q[1] or V.jailed and V.jailed() then return end
  local cid, t = W.S(V.hero), W.city(V.hero)
  if S.ghost and now() >= S.ghost then S.ghost = nil; Scene.push('st_ghost', {}); return end
  if S.vend and now() >= S.vend then S.vend = nil; if cid then Scene.push('st_vend', {}) end; return end
  if not cid or t.ghost or not t.d or now() < (S.hit or 12) then return end
  local bad = 7 - t.d.safe
  if bad <= 0 then return end
  -- a thousand days: a dangerous town robs about once in four months, a decent one almost never
  if p.cash >= 4 and dice(1000) <= round(bad * 1.5 * ((S.turf[cid] or 0) >= 60 and 0.2 or 1) * (V.Goods and V.Goods.has('safe') and 0.6 or 1) * V.Odds.prey() / 100) then
    S.hit = now() + 25; Scene.push('st_hit', { m = min(120, max(3, round(p.cash * (15 + dice(20)) / 100))) })
  elseif (p.housing == 'own' or p.housing == 'rent') and p.cash >= 10 and now() > (S.lock or 0) and dice(1000) <= bad then
    S.hit = now() + 25; Scene.push('st_home', { m = min(90, max(3, round(p.cash * 0.2))) })
  end
end
local function week(p, led)
  for c, v in pairs(S.heat) do local n = v - (land(W.S(V.hero)) == c and 3 or 8); S.heat[c] = n > 0 and n or nil end
  if not p.alive then return end
  local sum = 0
  local jail = V.jailed and V.jailed()
  for cid, v in pairs(S.turf) do
    sum = sum + M.income(cid)
    if jail or #S.gang == 0 or W.S(V.hero) ~= cid then v = v - (#S.gang > 0 and now() % 14 < 7 and 0 or 1) elseif v >= 100 then v = 101 end
    S.turf[cid] = v > 0 and min(100, v) or nil
  end
  for cid in pairs(S.cop) do local c = V.Power.chiefFee(cid); if p.cash >= c then p.cash = p.cash - c else S.cop[cid] = nil end end
  local pay = 0; for _, m in ipairs(S.gang) do pay = pay + 3 + fl(m.s / 8) end
  -- while the boss is inside, the people live by their own trade and only slowly lose heart
  if jail then pay = 0; for _, m in ipairs(S.gang) do m.l = m.l - 1 end end
  S.inc = sum - pay
  if p.cash + sum >= pay then p.cash = p.cash + sum - pay else p.cash = 0; for _, m in ipairs(S.gang) do m.l = m.l - 20 end end
  for k = #S.gang, 1, -1 do local m = S.gang[k]; m.l = min(100, m.l + (S.inc > 0 and 1 or -2))
    if m.l <= 15 then table.remove(S.gang, k); local rat = dice(3) == 1; if rat then EduLaw.openCase(W.S(V.hero) or m.c, L('Донос бывшего подельника', 'A tip from a former partner'), 60, 30, 5) end
      V.log(L('Банда','Gang'), m.n .. (rat and L(' ушёл к следователю и рассказал всё.', ' went to the detective and told everything.') or L(' ушёл без прощания.', ' left without a word.'))) end end
  local cid = W.S(V.hero)
  if cid and not jail and not V.noEvents and heat(cid) >= 55 and dice(100) <= heat(cid) - 45 then
    EduLaw.openCase(cid, L('Разбой и вымогательство', 'Robbery and extortion'), 80, 25, 3); warm(cid, -30)
    local s = L('Облава. Подняли с постели, дали три дня до суда.', 'A raid. You were dragged out of bed and given three days until the trial.'); V.log(L('Полиция','Police'), s); if led then led.stopReason = s end
  elseif S.rep >= 10 and cid and dice(18) == 1 and not Scene.q[1] then Scene.push('st_kid', {}) end
end

-- ---------------------------------------------------------------- the screen
local function draw()
  local p, cid = V.person, W.S(V.hero)
  local t = cid and W.Cities()[cid]; if t and t.ghost then cid = nil end
  V.header(L('Улица', 'The street'), M.title() .. (S.kills > 0 and L(' · на совести ', ' · on your conscience ') .. S.kills or ''))
  V.bar(80, L('Имя на улице','Street name'), S.rep, 100); V.bar(108, L('Внимание полиции','Police attention'), heat(cid), 100)
  V.text(16, 134, L('Розыск у каждой страны свой, за границей тише.', 'Abroad you are wanted less: every country searches for itself.'), 448, 16)
  V.tabs({ L('Дела','Jobs'), L('Банда','Gang'), L('Районы','Districts') })
  if not cid then V.wrap(L('В лесу грабить некого. Белки бедны.', 'Nobody to rob in the woods. Squirrels are poor.'), 220, 444, 26); V.bottom(V.back); return end
  if V.filter == 1 then
    V.btn(8, 206, 152, 50, L('Карманы', 'Pockets'), M.pocket)
    V.btn(164, 206, 152, 50, L('Лавка', 'A shop'), M.shoplift)
    V.btn(320, 206, 152, 50, L('Переулок', 'A lane'), M.mug)
    local risk, why = V.Odds.caught(cid, 14)
    V.text(16, 259, L('Поймают: ', 'Caught: ') .. risk .. L(' из 100 · ', ' of 100 · ') .. V.Odds.why(why, 2), 448, 15)
    V.bold(16, 277, L('Залезть в чужой дом · 2,5 ч', 'Break into a house · 2.5 h'), 448, 17)
    for k, d in ipairs(M.DWELL) do V.btn(8 + (k - 1) % 2 * 236, 298 + fl((k - 1) / 2) * 60, 228, 54, T(d[1]), function() M.scout(k) end) end
    V.bold(16, 424, L('Большое дело с бандой', 'A big job with the gang'), 448, 18)
    if S.pick then
      for k, q in ipairs(PLAN) do V.btn(8, 450 + (k - 1) * 58, 464, 52, T(q[1]), function() M.big(S.pick, k) end) end
      V.btn(8, 626, 464, 52, L('Передумать', 'Change your mind'), function() S.pick = nil end)
    else
      for k, b in ipairs(BIG) do V.btn(8, 450 + (k - 1) * 58, 464, 52, T(b[1]) .. L(' · людей ', ' · people ') .. k .. L(' · до ', ' · up to ') .. V.dollars(round(b[3] * 1.4)), function() S.pick = k end) end
      V.text(16, 634, L('За убийство сидят до ста дней, а снится оно дольше.', 'Murder costs up to a hundred days, and the dreams last longer.'), 448, 16)
    end
  elseif V.filter == 2 then
    local y = 206
    for k, m in ipairs(S.gang) do
      V.card(8, y, 464, 58); V.Face.who(13, y + 2, 0.46, { name = m.n, cid = m.c or 1, fem = m.f, craftId = 1 }, m.l < 35 and 2 or nil)
      V.bold(72, y + 6, m.n, 200, 19); V.text(72, y + 32, L('сила ', 'strength ') .. m.s .. L(' · верность ', ' · loyalty ') .. m.l, 270, 17)
      V.btn(352, y + 7, 112, 44, L('Выгнать', 'Dismiss'), function() App.tx(function() table.remove(S.gang, k) end) end); y = y + 63
    end
    V.text(16, y + 2, L('Итог недели: ', 'A week gives: ') .. V.dollars(S.inc or 0) .. L(' после долей', ' after shares'), 448, 17); y = y + 28
    if #S.gang < 5 then
      for _, m in ipairs(M.recruits(cid)) do if y < 620 then
        V.card(8, y, 464, 58); V.Face.who(13, y + 2, 0.46, { name = m.n, cid = m.c, fem = m.f, craftId = 1 })
        V.bold(72, y + 6, m.n, 200, 19); V.text(72, y + 32, L('сила ', 'strength ') .. m.s .. L(' · ждёт в пивной', ' · waits in the pub'), 270, 17)
        V.btn(332, y + 7, 132, 44, L('Взять · ', 'Take · ') .. V.dollars(m.s * 2), function() M.hire(m) end); y = y + 63 end end
    end
  else
    local boss, str = M.boss(cid); local v = S.turf[cid] or 0
    V.bar(214, W.title(t), v, 100)
    local y = V.wrap(v >= 100 and L('Город ваш. Пока вы здесь и люди при деле, никто не спорит.', 'The town is yours. While you are here with your people nobody argues.') or L('Хозяин улиц: ', 'The street boss: ') .. boss .. L('. Его сила ', '. His strength ') .. str .. L(', ваша ', ', yours ') .. round(crew() + nerve(p) / 2 + armed()) .. '.', 246, 444, 25, 3) + 8
    if v < 100 then
      V.btn(8, y, 464, 56, L('Вытеснить его людей', 'Push his people out'), function() M.fight(1) end)
      V.btn(8, y + 62, 464, 56, L('Договориться о разделе', 'Agree on a division'), function() M.fight(2) end)
      V.btn(8, y + 124, 464, 56, L('Убрать хозяина...', 'Remove the boss...'), function() V.confirm(L('Пойти на убийство?', 'Go for a killing?'), L('Можно погибнуть самому. Полиция будет искать, а ночью придут сны.', 'You may die yourself. The police will search, and at night there will be dreams.'), function() M.fight(3) end, L('Идти', 'Go')) end)
    end
    y = y + (v < 100 and 190 or 6)
    V.btn(8, y, 464, 56, L('Начальник полиции: ', 'Police chief: ') .. (S.cop[cid] and L('на вашей стороне', 'on your side') or V.Power.knownChief(cid) == false and L('честный', 'honest') or L('поговорить', 'have a talk')), M.bribe)
    y = y + 70
    for c, q in pairs(S.turf) do if y < 650 then V.text(16, y, W.title(W.Cities()[c]) .. ': ' .. q .. L(' из 100 · сбор ', ' of 100 · income ') .. V.dollars(M.income(c)), 448, 18); y = y + 25 end end
    if y < 640 then V.wrap(L('Три города под вами, и вас назовут королём улиц.', 'Three towns, and they will call you king of the streets.'), y + 4, 444, 22) end
  end
  V.bottom(V.back)
end

App.reg('street', {
  wire = ends,
  reset = function() S = blank() end, day_step = day, week_end = week,
  extra = function() return S end,
  setExtra = function(x) S = blank(); for k, v in pairs(x) do S[k] = v end end,
  deal_cards = function(cards) cards[#cards + 1] = { L('Улица: ', 'The street: ') .. M.title(), function() if S.h then V.screen = 'burgle' else V.open('street', 1) end end } end,
  screens = { street = draw, mug = drawMug },
})
