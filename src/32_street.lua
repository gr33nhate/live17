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
  N.purse, N.shelf, N.burgle, N.big = {'По карманам','Picking pockets'}, {'Кража в лавке','Shoplifting'}, {'Чёрный ход','The back door'}, {'Замок хранилища','The strongroom lock'}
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
    if stars > 0 then M.enter(g.k, g.c, stars); g.back = 'burgle'; return L('Дверь открылась. Дом спит.', 'The door opened. The house sleeps.') end
    if c.quit then return '' end
    return caught(g.c, L('Попытка взлома','Attempted burglary'), 25, 9, 4) and L('На скрип вышел сосед с фонарём. Будет суд.', 'A neighbour with a lantern heard the creak. There will be a trial.') or L('Собака за забором одобрительно промолчала.', 'The dog behind the fence kept a tactful silence.')
  end
  E.big = function(c, stars, g) return M.raid(g.k, g.p, stars) end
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
-- how a robbery ends: hard = how far one is ready to go (0 words, 1 fists, 2 a knife)
local function rob(hard)
  return function(p)
    local cid = W.S(V.hero) or 1
    local n = S.mark and S.mark.n or 8
    local r = dice(100)
    local tough = ({ 20, 5, 45, 10, 60 })[S.mark and S.mark.k or 1]
    warm(cid, 8 + hard * 8)
    if hard == 2 and r <= 12 + fl(tough / 4) then
      S.kills = S.kills + 1; name(8); take(p, n); warm(cid, 30); p.stress = clamp(p.stress + 35, 0, 100); p.mood = clamp((p.mood or 60) - 30, 0, 100); S.ghost = now() + 10 + dice(20)
      local c = caught(cid, L('Убийство', 'Murder'), 200, 90, 25)
      if V.Past then V.Past.add(L('Ночь, после которой вы перестали спать спокойно.', 'A night after which you no longer sleep well.'), true) end
      return L('Человек упал и больше не встал. У вас ', 'The man fell and did not get up. You have ') .. V.dollars(n) .. L(' и его часы. Часы идут.', ' and his watch. It is still ticking.') .. (c and L(' Вас видели.', ' You were seen.') or '')
    elseif r <= 48 + nerve(p) + hard * 14 + armed() - tough then
      take(p, n); name(2 + hard); p.stress = clamp(p.stress + 6 + hard * 5, 0, 100)
      local c = caught(cid, L('Грабёж', 'Robbery'), 40 + n, 10 + hard * 9)
      return L('Добыча ', 'You took ') .. V.dollars(n) .. '. ' .. (c and L('На углу стоял постовой.', 'A policeman stood at the corner.') or L('Шаги стихли.', 'The steps died away.'))
    end
    p.health = max(6, p.health - 6 - fl(tough / 5)); name(-1)
    local c = caught(cid, L('Попытка грабежа', 'Attempted robbery'), 30, 7, 12)
    return L('Не на того напали. Вам разбили губу и самолюбие.', 'The wrong man. He broke your lip and your pride.') .. (c and L(' Потом был участок.', ' Then came the police station.') or '')
  end
end
local MARK = {
  { {'Клерк с портфелем. Прижимает его к груди, как ребёнка.','A clerk with a case. He holds it like a child.'} },
  { {'Господин в хорошем пальто, навеселе. Поёт и здоровается с фонарями.','A gentleman in a good coat, tipsy. He sings and greets the lamps.'} },
  { {'Грузчик после смены. Плечи не помещаются в переулок.','A docker after his shift. His shoulders do not fit the lane.'} },
  { {'Старуха с узлом. Смотрит прямо на вас: «Ты чей будешь?»','An old woman with a bundle. She looks straight at you: "Whose boy are you?"'} },
  { {'Отставной военный, идёт в ногу сам с собой.','A retired soldier, marching in step with himself.'} },
}
for k, m in ipairs(MARK) do
  Scene.add({ ['st_mug' .. k] = { t = {'Переулок','The lane'}, x = m[1], o = {
    { {'Попросить по-хорошему','Ask nicely'}, rob(0) }, { {'Прижать к стене','Push against the wall'}, rob(1) }, { {'Достать нож','Draw a knife'}, rob(2) },
    k == 4 and { {'Донести ей узел до дома','Carry the bundle home for her'}, { mood = 14, honor = 2, satiety = 25 }, {'Дома она накормила вас и спрятала кошелёк при вас, не стесняясь.','She fed you at home and hid her purse before your eyes, without shame.'} } or { {'Пропустить','Let him pass'}, { stress = -2 }, {'Прохожий так и не узнал, какой сегодня был вечер.','He never learned what kind of evening it was.'} } } } })
end

-- ---------------------------------------------------------------- other people's houses: rooms in the dark, a creaking floor and a sleeping owner
local ROOM = { {'Прихожая','Hall'}, {'Кухня','Kitchen'}, {'Гостиная','Parlour'}, {'Спальня','Bedroom'}, {'Кабинет','Study'}, {'Чердак','Attic'} }
local LOOT = {
  { {'зонт и мелочь в кармане пальто','an umbrella and change in a coat'}, 3 }, { {'серебряные ложки, одна гнутая','silver spoons, one bent'}, 8 }, { {'каминные часы','a mantel clock'}, 12 },
  { {'шкатулка с кольцами','a box of rings'}, 24 }, { {'конверт под стопкой счетов','an envelope under the bills'}, 30 }, { {'коробка старых писем, на дне монеты','a box of old letters, coins beneath'}, 9 },
}
local DWELL = { {'домик на окраине','a cottage on the outskirts'}, {'квартира над лавкой','a flat above a shop'}, {'дом доктора','the doctor\'s house'}, {'особняк фабриканта','the factory owner\'s mansion'} }
function M.burgle(k)
  local cid, p = W.S(V.hero), V.person
  if k > W.Cities()[cid].class + 1 then V.err = L('Таких домов здесь нет.', 'There are no such houses here.'); return false end
  if not can(20, 150) then return false end
  return App.tx(function()
    S.last = now(); S.jobs = S.jobs + 1; p.energy = p.energy - 20
    return V.Hands.gig('lock', { id = 'burgle', c = cid, k = k, lv = k >= 3 and 2 or 1, dark = 1, back = 'street' })
  end)
end
-- inside; a clean lock lets the house sleep deeper
function M.enter(k, cid, stars)
  return App.tx(function()
    S.h = { k = k, c = cid, noise = 0, wake = 40 + dice(45) - k * 5 + (stars or 1) * 6, got = 0, seen = {}, dog = k >= 3 and dice(2) == 1 and dice(5) + 1 or nil, note = L('Окно поддалось. Дом спит. Слышно часы и чьё-то дыхание.', 'The window gave way. The house sleeps. A clock ticks and somebody breathes.') }
    V.screen = 'burgle'; return true
  end)
end
local function leaveHouse(h, why)
  local p = V.person
  h.over = true; warm(h.c, why and 14 or 7); take(p, h.got)
  if h.got > 0 then name(why and 1 or 3) end
  h.case = caught(h.c, L('Кража со взломом', 'Burglary'), 40 + h.got, 12 + h.k * 4, why and 35 or -12)
  V.log(L('Ночь','Night'), L('Чужой дом. Унесено на ', 'A stranger\'s house. Taken: ') .. V.dollars(h.got) .. '.')
end
function M.search(i)
  local h, p = S.h, V.person
  if not h or h.over or h.seen[i] or h.up then return end
  App.tx(function()
    h.seen[i] = true
    local quiet = V.Odds.s(3) * 1.5 + Hero.craftLevel(p, 24) / 10 + (V.Odds.has('soft') and 4 or 0)
    h.noise = h.noise + max(3, ({ 5, 12, 12, 20, 14, 17 })[i] + dice(9) - round(quiet))
    local v = round(LOOT[i][2] * (0.5 + h.k * 0.55) * (40 + dice(80)) / 100)
    if h.dog == i then h.noise = h.noise + 18; h.note = L('В темноте открылись два глаза. Собака. Она пока думает.', 'Two eyes opened in the dark. A dog. It is still thinking.')
    elseif dice(5) == 1 then h.note = L('Здесь пусто, только половица вздохнула.', 'Nothing here, only a floorboard sighed.')
    else h.got = h.got + v; h.note = L('Нашли: ', 'Found: ') .. T(LOOT[i][1]) .. ', ' .. V.dollars(v) .. '.' end
    if h.noise >= h.wake then h.up = true; h.note = h.note .. L(' Наверху скрипнула кровать. Зажёгся свет.', ' A bed creaked upstairs. A light came on.') end
    return true
  end)
end
function M.awake(a) -- 1 run, 2 hide, 3 fight
  local h, p = S.h, V.person
  App.tx(function()
    local r = dice(100)
    if a == 1 then
      if r <= V.Odds.run(68) then h.note = L('Забор, огород, чужое бельё на плечах. Ушли.', 'A fence, a garden, somebody\'s washing on your shoulders. Away.'); leaveHouse(h, dice(2) == 1)
      else h.got = fl(h.got / 2); p.health = max(5, p.health - 12); h.note = L('Прыгнули с окна неудачно, половина добычи осталась в клумбе.', 'A bad jump from the window, half of the loot stayed in the flower bed.'); leaveHouse(h, true) end
    elseif a == 2 then
      if r <= V.Odds.sneak(52) then h.up, h.noise = nil, max(10, h.noise - 25); h.note = L('Хозяин постоял с лампой в двух шагах от вас, зевнул и ушёл.', 'The owner stood two steps away with a lamp, yawned and left.')
      else h.note = L('Из-за шторы торчали ваши сапоги. Хозяин вежливо попросил их выйти.', 'Your boots showed under the curtain. The owner politely asked them to come out.'); h.got = 0; leaveHouse(h, true) end
    else
      warm(h.c, 15)
      if r <= 8 + h.k * 2 then
        S.kills = S.kills + 1; S.ghost = now() + 10 + dice(20); name(6); p.stress = clamp(p.stress + 35, 0, 100); p.mood = clamp((p.mood or 60) - 30, 0, 100); warm(h.c, 25)
        h.note = L('Лампа упала и погасла. Хозяин лежал тихо. В детской заплакали.', 'The lamp fell and went out. The owner lay still. A child began to cry.'); leaveHouse(h, true)
        EduLaw.openCase(h.c, L('Убийство', 'Murder'), 150, 60, 5); h.case = true
      elseif r <= 50 + nerve(p) + armed() then h.note = L('Короткая возня в темноте. Вы сильнее, дверь ближе.', 'A short struggle in the dark. You are stronger, the door is nearer.'); leaveHouse(h, true)
      else p.health = max(5, p.health - 20); h.got = 0; h.note = L('У хозяина оказалось ружьё и спокойные руки. Солью, но метко.', 'The owner had a gun and steady hands. Only salt, but well aimed.'); leaveHouse(h, true) end
    end
    return true
  end)
end
local function drawHouse()
  local h = S.h
  if not h then V.screen = 'street'; return end
  V.header(L('Чужой дом', 'A stranger\'s house'), T(DWELL[h.k]))
  -- a cut through the house: the roof, two floors, beds and lamps; a searched room is lit
  V.line(20, 150, 240, 78); V.line(240, 78, 460, 150); V.line(20, 151, 240, 79); V.line(240, 79, 460, 151); V.ink(372, 86, 22, 42)
  local R = { { 34, 262, 130, 100 }, { 164, 262, 140, 100 }, { 304, 262, 142, 100 }, { 34, 152, 200, 110 }, { 234, 152, 212, 110 }, { 150, 100, 180, 52 } }
  for i, r in ipairs(R) do
    local x, y, w, q = r[1], r[2], r[3], r[4]
    if i < 6 then V.box(x, y, w, q); V.box(x + 1, y + 1, w - 2, q - 2) end
    if not h.seen[i] then for k = 1, fl((w + q) / 13) do local a = k * 13; local x1, y1 = min(a, w), max(0, a - w); local x2, y2 = max(0, a - q), min(a, q); if i < 6 then V.line(x + x1, y + y1, x + x2, y + y2) end end end
    V.cut(x + w / 2 - 56, y + q / 2 - 15, 112, 30); V.text(x + w / 2 - 56, y + q / 2 - 11, T(ROOM[i]), 112, 18, true)
    if h.seen[i] and i < 6 then V.ink(x + w / 2 - 1, y + 3, 2, 10); V.ink(x + w / 2 - 9, y + 13, 18, 4) end
    if not h.over and not h.up then V.hit(x, y, w, q, function() M.search(i) end, T(ROOM[i])) end
  end
  V.ink(20, 362, 440, 4)
  V.bar(378, L('Шум','Noise'), min(100, h.noise), 100)
  V.bold(16, 406, L('В мешке: ', 'In the bag: ') .. V.dollars(h.got), 448, 20)
  local y = V.wrap(h.note, 436, 444, 25, 4) + 8
  if h.over then
    V.wrap(h.case and L('Вас узнали. Через три дня суд.', 'You were recognised. Court in three days.') or L('Утром в газете напишут «неизвестные». Это вы.', 'In the morning the paper will say "persons unknown". That is you.'), y, 444, 25)
    V.btn(8, 610, 464, 68, L('Уйти в ночь', 'Into the night'), function() App.tx(function() S.h = nil end); V.screen = 'street' end)
  elseif h.up then
    for k, d in ipairs({ {'Бежать','Run'}, {'Спрятаться','Hide'}, {'Драться','Fight'} }) do V.btn(8, 548 + (k - 1) * 46, 464, 43, T(d), function() M.awake(k) end) end
  else
    V.text(16, 580, L('Нажмите на комнату, чтобы обыскать её.', 'Tap a room to search it.'), 448, 18)
    V.btn(8, 610, 464, 68, L('Хватит, уходим', 'Enough, we leave'), function() App.tx(function() leaveHouse(h); h.note = L('Окно закрыто за собой. Воспитание.', 'You closed the window behind you. Good manners.') return true end) end)
  end
end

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
    return V.Hands.gig('lock', { id = 'big', c = cid, k = k, p = plan, lv = 2, dark = 1, back = 'street' })
  end)
end
function M.raid(k, plan, stars) -- the lock was step two; the rest is people and luck
  local cid, p = W.S(V.hero) or 1, V.person
  local b, q = BIG[k], PLAN[plan]
  return App.tx(function()
    local ok = dice(100) <= clamp(34 + crew() - b[4] + nerve(p) / 2 - q[2] - fl(heat(cid) / 4) + (stars - 1) * 14 + (V.Odds.s(4) - 5) * 3, 6, 90)
    warm(cid, 25 + k * 10)
    local s = T(b[1]) .. '. '
    if ok then
      local n = round(b[3] * q[3] * (70 + dice(60)) / 100); local mine = round(n / (1 + #S.gang * 0.5)); take(p, mine); name(6 + k * 4)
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
function M.bribe()
  local cid, p = W.S(V.hero), V.person; local c = 30 + W.Cities()[cid].class * 25
  if S.cop[cid] then App.tx(function() S.cop[cid] = nil end); return true end
  if p.cash < c then V.err = L('Начальник участка ценит себя в ', 'The police chief values himself at ') .. V.dollars(c) .. '.'; return false end
  return App.tx(function() p.cash = p.cash - c; S.cop[cid] = true; warm(cid, -20); V.err = L('Конверт исчез в столе. Участок теперь плохо видит.', 'The envelope vanished in the desk. The station now sees poorly.'); return true end)
end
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
  for cid in pairs(S.cop) do local c = 4 + W.Cities()[cid].class * 4; if p.cash >= c then p.cash = p.cash - c else S.cop[cid] = nil end end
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
    for k, d in ipairs(DWELL) do local s = T(d); V.btn(8 + (k - 1) % 2 * 236, 298 + fl((k - 1) / 2) * 60, 228, 54, (V.ru and (s:gsub('^д', 'Д'):gsub('^к', 'К'):gsub('^о', 'О')) or s), function() M.burgle(k) end) end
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
    V.btn(8, y, 464, 56, S.cop[cid] and L('Перестать платить участку', 'Stop paying the station') or L('Купить начальника участка · ', 'Buy the police chief · ') .. V.dollars(30 + t.class * 25), M.bribe)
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
  screens = { street = draw, burgle = drawHouse },
})
