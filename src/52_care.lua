-- 52_care.lua: what to do when health, energy, food or nerves run low. One page with four tabs, every remedy works right there;
-- and when something comes to the edge, the game itself offers ways out, ignoring it among them
local V = App.V
local fl, min, max, round, clamp = App.math.fl, App.math.min, App.math.max, App.math.round, App.math.clamp
local L, Scene = V.L, V.Scene
local W, Hero, dice = V.World, V.Hero, Scene.dice
local function now() return V.elapsed or 0 end
local C = { last = {} }
V.Care = C
local NAME = { {'Здоровье','Health'}, {'Бодрость','Energy'}, {'Сытость','Food'}, {'Нервы','Nerves'} }
local function T(v) return L(v[1], v[2]) end
local function value(p, k) return round(k == 1 and p.health or k == 2 and p.energy or k == 3 and p.satiety or p.stress or 0) end
local function bad(p, k) local v = value(p, k); if k == 4 then return v >= 70 end; return v <= ({ 35, 18, 25 })[k] end

-- one remedy: label, minutes, money, what it does; the last is done on top of the numbers
local function act(label, mins, cash, fx, extra)
  return { label, function()
    local p = V.person
    if p.cash < cash then V.err = L('Нужно ', 'You need ') .. V.dollars(cash) .. '.'; return end
    if not V.Week.spend(mins) then return end
    App.tx(function()
      p.cash = p.cash - cash
      p.stress = clamp((p.stress or 0) - (fx.n or 0), 0, 100); p.satiety = clamp(p.satiety + (fx.s or 0), 0, 100)
      p.energy = clamp(p.energy + (fx.e or 0), 0, 100); p.mood = clamp((p.mood or 60) + (fx.m or 0), 0, 100)
      if fx.h then Hero.heal(p, fx.h) end
      if extra then extra(p) end
      V.err = V.err or L('Стало легче.', 'That helped.')
    end)
  end }
end
local function go(label, s, tab) return { label, function() V.open(s, tab or 1) end } end
local function rest(label) return { label, function() App.tx(function() V.Week.restDay() end) end } end
local function remedies(k)
  local p, cid = V.person, W.S(V.hero)
  local t = cid and W.Cities()[cid]; if t and t.ghost then cid, t = nil, nil end
  local out = {}
  local function add(x) if x and #out < 7 then out[#out + 1] = x end end
  local slow = V.Week.tempo == 'hard' and { L('Сбавить темп работы', 'Slow down at work'), function() App.tx(function() V.Week.tempo = 'normal'; V.weekTempo = 'normal' end); V.err = L('Теперь работаете в обычном темпе.', 'You now work at a normal pace.') end }
  local job = V.Jobs.current
  if k == 4 then
    add(slow)
    if t then
      add(act(L('Парк · 1 ч · нервы -10', 'Park · 1 h · nerves -10'), 60, 0, { n = 10, m = 6, s = -2 }))
      add(act(L('Бар · 1 ч 30 мин, ', 'Bar · 1 h 30 min, ') .. V.dollars(V.Civic.at(4)) .. L(' · нервы -18', ' · nerves -18'), 90, V.Civic.at(4), { n = 18, m = 10, s = 12 }))
      add(act(L('Баня · 2 ч, ', 'Bath house · 2 h, ') .. V.dollars(V.Civic.at(3)) .. L(' · нервы -15, бодрость +5', ' · nerves -15, energy +5'), 120, V.Civic.at(3), { n = 15, m = 8, e = 5, s = -6 }))
      if t.class >= 2 then add(act(L('Ресторан · 1 ч 30 мин, ', 'Restaurant · 1 h 30 min, ') .. V.dollars(V.Civic.at(9)) .. L(' · нервы -14', ' · nerves -14'), 90, V.Civic.at(9), { n = 14, m = 14, s = 65 })) end
      add(go(L('К людям: беседа · нервы -3', 'Talk to people · nerves -3'), 'place', 3))
    else add(act(L('Посидеть у огня · 1 ч · нервы -7', 'Sit by the fire · 1 h · nerves -7'), 60, 0, { n = 7, m = 4 })) end
    add(rest(L('День отдыха · нервы -12', 'A day of rest · nerves -12')))
  elseif k == 3 then
    if (p.rations or 0) > 0 then add({ L('Съесть паёк · есть ', 'Eat a ration · you have ') .. p.rations, function() V.UI.eatRation() end }) end
    if t then
      add(act(L('Столовая · 45 мин, ', 'Canteen · 45 min, ') .. V.dollars(V.Civic.at(2)) .. L(' · сытость +42', ' · food +42'), 45, V.Civic.at(2), { s = 42, m = 5 }))
      if t.class >= 2 then add(act(L('Ресторан · 1 ч 30 мин, ', 'Restaurant · 1 h 30 min, ') .. V.dollars(V.Civic.at(9)) .. L(' · сытость +65', ' · food +65'), 90, V.Civic.at(9), { s = 65, m = 14, n = 14 })) end
      add(act(L('Напроситься в гости · 2 ч · сытость +25', 'Invite yourself to dinner · 2 h · food +25'), 120, 0, { s = 25, n = -3 }, function() if C.guest and now() - C.guest < 6 then V.person.satiety = max(0, V.person.satiety - 25); V.err = L('Вас уже кормили на этой неделе. Дали сухарь и посмотрели на часы.', 'You were fed this week already. They gave you a rusk and looked at the clock.') else V.err = L('Накормили. И рассказали про все свои болезни.', 'They fed you. And told you of all their ailments.') end; C.guest = now() end))
      add(go(L('Купить еды в дорогу', 'Buy food for the road'), 'shop'))
    end
    add(go(L('Есть больше каждый день: план еды', 'Eat more every day: the food plan'), 'week_plan'))
  elseif k == 2 then
    add(slow)
    if p.napDay ~= now() then add({ L('Прилечь · 2 ч · бодрость +', 'Lie down · 2 h · energy +') .. (App.cfg.napEnergy or 12), function() if not V.Week.spend(120) then return end; App.tx(function() p.napDay = now(); p.energy = clamp(p.energy + (App.cfg.napEnergy or 12), 0, 100) end); V.err = L('Два часа как две минуты.', 'Two hours passed like two minutes.') end }) end
    if t and C.cup ~= now() then add(act(L('Крепкий кофе · 15 мин, $1 · бодрость +8, нервы +4', 'Strong coffee · 15 min, $1 · energy +8, nerves +4'), 15, 1, { e = 8, n = -4 }, function() C.cup = now() end)) end
    add({ L('Лечь спать прямо сейчас', 'Go to bed right now'), function() V.Week.advanceTurn(1) end })
    add(rest(L('День отдыха без смены', 'A day of rest, no shift')))
    if cid and p.housing ~= 'own' then add(go(L('Жильё получше: сон глубже', 'Better housing: deeper sleep'), 'housing')) end
  else
    if (p.meds or 0) > 0 and (p.illness or 0) > 0 then add({ L('Принять лекарство · есть ', 'Take medicine · you have ') .. p.meds, function() V.UI.takeMeds() end }) end
    add(go(L('Что болит и как лечить', 'What hurts and how to treat it'), 'body'))
    if t then add(go(L('К врачу', 'See a doctor'), 'clinic')) end
    if t and C.walk ~= now() then add(act(L('Прогулка на воздухе · 1 ч · здоровье +2', 'A walk in the air · 1 h · health +2'), 60, 0, { h = 2, n = 4 }, function() C.walk = now() end)) end
    add(rest(L('День в постели', 'A day in bed')))
    add(go(L('Питаться лучше: план еды', 'Eat better: the food plan'), 'week_plan'))
  end
  return out
end
local function why(p, k)
  local _, sh, gain = V.Week.shelterInfo(p)
  if k == 4 then
    local n = (p.housing == 'own' or p.housing == 'relatives') and 8 or p.housing == 'rent' and 5 or 2
    return L('Чем больше, тем хуже. После 70 ремесло растёт вдвое медленнее и легче заболеть. Ночь сама снимает ', 'The higher, the worse. Above 70 crafts grow half as fast and illness comes easier. A night takes off ') .. n .. L(', нагружают тяжёлый темп, долги, ссоры и риск.', '; a hard pace, debts, quarrels and danger add to it.') .. (p.traits and p.traits.shell and L(' Контузия добавляет 2 в день.', ' Shell shock adds 2 a day.') or '')
  elseif k == 3 then return L('Сытость тратится каждый день. Меньше 35: сон хуже и здоровье уходит. Ноль это голод.', 'Food is used up every day. Below 35 you sleep badly and lose health. Zero is hunger.')
  elseif k == 2 then return L('Бодрость возвращает сон. Сейчас вы ночуете так: ', 'Energy comes back with sleep. You sleep like this now: ') .. V.lower(tostring(sh)) .. (type(gain) == 'number' and ', +' .. gain or '') .. L('. Смена отнимает от 32 до 56.', '. A shift takes 32 to 56.') end
  return L('Здоровье тратят болезни, голод, травмы и ночи на улице. Растёт оно медленно: сон, еда, врач.', 'Health is spent by illness, hunger, injuries and nights outdoors. It grows slowly: sleep, food, a doctor.')
end
local function draw()
  local p = V.person
  local k = clamp(V.filter or 4, 1, 4)
  V.header(L('Как себя привести в порядок', 'How to put yourself right'), T(NAME[k]) .. ': ' .. value(p, k) .. L(' из 100', ' of 100'))
  V.tabs({ T(NAME[1]), T(NAME[2]), T(NAME[3]), T(NAME[4]) })
  V.box(8, 206, 464, 18); V.ink(10, 208, fl(460 * clamp(value(p, k), 0, 100) / 100), 14)
  local y = V.wrap(why(p, k), 232, 444, 22, 4) + 8
  V.bold(16, y, L('Что поможет сейчас:', 'What helps now:'), 448, 19); y = y + 27
  for _, r in ipairs(remedies(k)) do if y + 48 <= 700 then V.btn(8, y, 464, 48, r[1], r[2]); y = y + 53 end end
  V.bottom(V.go('hero'))
end
-- the same page under its old name
local function old() V.screen = 'care'; V.filter = 4; draw() end

-- ---------------------------------------------------------------- the game speaks first
local function all(k) return { {'Показать все способы','Show every way'}, function() V.Scene.after = function() V.open('care', k) end; return L('Вы достали листок и выписали, что помогает.', 'You took a sheet and wrote down what helps.') end } end
local function drop(k) return function(p) if dice(3) > 1 then return L('Само не прошло, но и хуже не стало.', 'It did not go away, but it did not get worse.') end
  if k == 4 then p.mood = clamp((p.mood or 60) - 8, 0, 100); p.stress = min(100, p.stress + 6); return L('Вечером вы накричали на вешалку. Вешалка промолчала, соседи нет.', 'In the evening you shouted at the coat stand. It kept silent, the neighbours did not.') end
  if k == 1 then p.health = max(8, p.health - 4); return L('К вечеру стало хуже. Организм ведёт записи.', 'By evening it was worse. The body keeps a record.') end
  p.health = max(8, p.health - 3); return L('В глазах потемнело прямо на лестнице. Посидели, отпустило.', 'It went dark before your eyes right on the stairs. You sat for a while and it passed.') end end
Scene.add({
  care_4 = { t = {'Нервы на пределе','Nerves at the limit'}, x = {'Чайник свистнул, и вы подпрыгнули. Ложка звенит о стакан сама. Пора что-то делать, пока не сделалось само.','The kettle whistled and you jumped. The spoon rattles in the glass by itself. Something must be done before it does itself.'}, o = {
    { {'В бар, к людям · $4','To the bar, among people · $4'}, { cash = -4, stress = -20, mood = 10, satiety = 8 }, {'Третий тост был за тишину. Его кричали.','The third toast was to silence. It was shouted.'} },
    { {'Баня и веник · $3','The bath house · $3'}, { cash = -3, stress = -18, energy = 4 }, {'Вы вышли красный, лёгкий и никому ничего не должный.','You came out red, light and owing nothing to anyone.'} },
    { {'Махнуть рукой','Shrug it off'}, drop(4) }, all(4) } },
  care_3 = { t = {'Живот напоминает о себе','The stomach speaks up'}, x = {'Вы поймали себя на том, что читаете меню в чужом окне. Вслух. С выражением.','You caught yourself reading the menu in somebody\'s window. Aloud. With feeling.'}, o = {
    { {'Столовая · $2','The canteen · $2'}, { cash = -2, satiety = 45, mood = 5 }, {'Щи, каша, компот. Жизнь вернулась на место.','Soup, porridge, stewed fruit. Life is back in its place.'} },
    { {'Зайти к знакомым «на минутку»','Drop in on friends "for a minute"'}, { satiety = 26, stress = 3 }, {'Минутка заняла три тарелки.','The minute took three plates.'} },
    { {'Затянуть ремень','Tighten the belt'}, drop(3) }, all(3) } },
  care_2 = { t = {'Сил не осталось','No strength left'}, x = {'Вы сели завязать шнурок и поняли, что прошло двадцать минут. Шнурок не завязан.','You sat down to tie a shoelace and found that twenty minutes had passed. The lace is not tied.'}, o = {
    { {'Отпроситься и выспаться','Ask for leave and sleep'}, { energy = 34, stress = -6, trust = -2 }, {'Спали так, что соседи стучали проверить.','You slept so hard that the neighbours knocked to check.'} },
    { {'Кофе, ещё кофе · $1','Coffee, more coffee · $1'}, { cash = -1, energy = 14, stress = 8 }, {'Руки дрожат, зато быстро.','The hands shake, but quickly.'} },
    { {'Терпеть','Bear it'}, drop(2) }, all(2) } },
  care_1 = { t = {'Здоровье сдаёт','Health is failing'}, x = {'На второй ступеньке вы остановились полюбоваться видом. Вида на лестнице нет.','On the second step you stopped to admire the view. There is no view on the stairs.'}, o = {
    { {'Доктор на дом · $8','A doctor at home · $8'}, { cash = -8, health = 12 }, {'Доктор послушал, вздохнул и прописал то, что вы и так знали.','The doctor listened, sighed and prescribed what you knew already.'} },
    { {'Два дня в постели с бульоном','Two days in bed with broth'}, { health = 7, energy = 12, mood = -3, trust = -2 }, {'Бульон принесла соседка. Он лечит и от одиночества.','A neighbour brought the broth. It cures loneliness too.'} },
    { {'Само пройдёт','It will pass'}, drop(1) }, all(1) } },
})
local function day(p, led)
  if not p.alive or V.noEvents or V.Army and V.Army.f or not W.S(V.hero) or V.EduLaw.prisonDays > 0 or Scene.q[1] or V.Way and V.Way.cur then return end
  local t = W.city(V.hero); if not t or t.ghost then return end
  for _, k in ipairs({ 1, 4, 3, 2 }) do
    if bad(p, k) and now() - (C.last[k] or -99) >= 12 and now() - (C.any or -99) >= 4 then
      C.last[k], C.any = now(), now(); Scene.push('care_' .. k, {})
      if led and not led.stopReason then led.stopReason = T(NAME[k]) .. ': ' .. value(p, k) .. '.' end
      return
    end
  end
end
C.remedies = remedies
App.reg('care', { reset = function() C.last, C.any, C.guest, C.cup, C.walk = {}, nil, nil, nil, nil end, day_step = day,
  extra = function() return { l = C.last, a = C.any, g = C.guest } end, setExtra = function(x) C.last, C.any, C.guest = x.l or {}, x.a, x.g end,
  screens = { care = draw, nerves = old } })
