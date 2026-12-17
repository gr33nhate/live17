-- 27_runs.lua: drivers, engine drivers and pilots really travel: a run from town to town over the map, leg by leg
local V = App.V
local fl, min, max, round, clamp, abs = App.math.fl, App.math.min, App.math.max, App.math.round, App.math.clamp, App.math.abs
local L = V.L
local W, Hero, Scene, Jobs, Transit = V.World, V.Hero, V.Scene, V.Jobs, V.Transit
local dice = Scene.dice
local function T(v) return L(v[1], v[2]) end
local function now() return V.elapsed or 0 end
local R = { cur = nil, km = 0, n = 0, best = 0 }
V.Runs = R

local MODE = { [32] = 'lorry', [33] = 'bus', [35] = 'train', [36] = 'train', [60] = 'plane' }
-- Doctors, electricians, reporters and policemen drive out to people in the villages
local CALL = { [12] = {'больной в селе, дороги размыло','a patient in a village, the roads are washed out'}, [15] = {'там видели такое, что телефон не верит','they saw something the telephone does not believe'}, [17] = {'село сидит без света','a village sits without light'}, [18] = {'село сидит без воды','a village sits without water'}, [24] = {'пропажа, и все показывают друг на друга','something is missing and all point at each other'}, [6] = {'трактор встал посреди поля','a tractor stopped in mid-field'}, [14] = {'два брата делят одну корову','two brothers divide one cow'} }
local NAME = { call = {'Инструмент цел','The tools are whole'}, lorry = {'Груз','Load'}, bus = {'Пассажиры довольны','Happy riders'}, train = {'Состав цел','The train is whole'}, plane = {'Пассажиры довольны','Happy riders'} }
local CARGO = { {'мука','flour'}, {'кирпич','bricks'}, {'посуда','crockery'}, {'яблоки','apples'}, {'рояль','a grand piano'}, {'стекло','glass'}, {'почта','mail'}, {'мебель','furniture'} }
local WX = { {'ясно','clear'}, {'дождь','rain'}, {'туман','fog'}, {'снег','snow'}, {'гололёд','ice'} }
-- The weather lies over the road in strips of a few squares and can be seen ahead. SLOW: time, ADD: risk, FAST: how much haste multiplies it
local Sky = { NAME = WX, SLOW = { 1, 1.1, 1.15, 1.3, 1.2 }, ADD = { 0, 4, 6, 8, 11 }, FAST = { 1.4, 2.3, 2.7, 2.9, 3.8 } }
V.Sky = Sky
function Sky.make(path)
  local out, left, w = {}, 0, 1
  for i = 1, #path do
    if left == 0 then
      local t, r, was = V.heat(path[i]), dice(10), w
      if r <= 4 then w = 1 elseif t <= -4 then w = r <= 8 and 4 or r == 9 and 5 or 3 elseif t <= 2 then w = r <= 7 and 5 or r <= 9 and 4 or 3 else w = r <= 8 and 2 or 3 end
      if w == was and w > 1 then w = 1 end
      left = (w == 1 and 2 or 1) + dice(3)
    end
    out[i] = w; left = left - 1
  end
  return out
end
-- "rain for 2 squares, then clear"
function Sky.ahead(sky, i)
  local w, n = sky[i] or 1, 0
  while sky[i + n] == w do n = n + 1 end
  local nxt = sky[i + n]
  return T(WX[w]) .. L(', клеток: ', ', squares: ') .. max(1, n) .. (nxt and L(', потом ', ', then ') .. T(WX[nxt]) or L(', и до самого конца', ', to the very end'))
end
-- strokes over the map, between two lines of real pixels
function Sky.paint(w, y0, y1)
  if w == 1 or V.dry then return end
  local k = 0
  for y = y0 + 14, y1 - 16, w == 3 and 22 or 40 do
    k = k + 1
    for x = 14 + k * 23 % 46, 466, w == 3 and 116 or 58 do
      if w == 2 then V.line(x, y, x - 6, y + 13)
      elseif w == 3 then V.line(x, y, min(474, x + 70), y)
      elseif w == 4 then V.line(x - 4, y, x + 4, y); V.line(x, y - 4, x, y + 4)
      else V.line(x - 5, y + 3, x, y - 4); V.line(x, y - 4, x + 5, y + 3); V.line(x + 5, y + 3, x - 5, y + 3) end
    end
  end
end
function R.mode() local j = Jobs.current; return j and (MODE[j.roleId] or CALL[j.craftId] and (j.tier or 1) >= 2 and 'call') end
function R.away() return R.cur ~= nil and R.cur.at ~= nil and W.S(V.hero) == R.cur.to end
function R.grade() return 1 + min(3, fl(R.n / 6)) end

-- ---------------------------------------------------------------- the way itself
local function ways(cid, m)
  local t, list = W.Cities()[cid], {}
  if m == 'plane' then
    local x1, y1 = W.xy(t.cells[1])
    for id, c in ipairs(W.Cities()) do if id ~= cid and not c.ghost and (c.air or c.class >= 3) then
      local x2, y2 = W.xy(c.cells[1]); local d = max(abs(x1 - x2), abs(y1 - y2)); local path = {}
      for k = 0, d do path[k + 1] = 1 + round(x1 + (x2 - x1) * k / d) + round(y1 + (y2 - y1) * k / d) * V.cols end
      if d >= 4 then list[#list + 1] = { id, d, path } end
    end end
  else
    local from, q, k, deep = {}, {}, 1, {}
    for _, c in ipairs(t.cells) do from[c] = 0; deep[c] = 0; q[#q + 1] = c end
    if t.stop and not from[t.stop] then from[t.stop] = 0; deep[t.stop] = 0; q[#q + 1] = t.stop end
    local seen = { [cid] = true }
    while k <= #q do
      local i = q[k]; k = k + 1
      local s = W.S(i)
      if s and not seen[s] and not W.Cities()[s].ghost and (m ~= 'train' or W.Cities()[s].station) then
        seen[s] = true
        local path, a = {}, i
        while a and a ~= 0 do table.insert(path, 1, a); a = from[a] end
        if #path >= 3 then list[#list + 1] = { s, #path - 1, path } end
      end
      if deep[i] < 60 then for d = 1, 6 do
        local j = W.near(i, d)
        if j and not from[j] and (m == 'train' and W.railed(i, j) or m ~= 'train' and W.road(i, j)) then from[j] = i; deep[j] = deep[i] + 1; q[#q + 1] = j end
      end end
    end
  end
  table.sort(list, function(a, b) if a[2] ~= b[2] then return a[2] < b[2] end; return a[1] < b[1] end)
  return list
end
R.ways = ways
local function pace(m) local late = V.year >= 1955; return m == 'plane' and 0.14 or m == 'train' and (late and 0.3 or 0.42) or late and 0.42 or 0.65 end
-- Three runs of the day: a near one, a middle one and a far one
function R.offers()
  local j, m = Jobs.current, R.mode()
  if not m then return {} end
  local key = j.cid .. ':' .. now() .. ':' .. m .. R.n
  if R.day and R.day.k == key then return R.day.l end
  local all, out = ways(j.cid, m), {}
  local far = m == 'call' and 9 or ({ 14, 22, 34, 99 })[R.grade()] * (m == 'plane' and 2 or 1)
  while #all > 2 and all[#all][2] > far do all[#all] = nil end
  for k = 1, min(3, #all) do
    local a, b = fl((k - 1) * #all / min(3, #all)) + 1, fl(k * #all / min(3, #all))
    local w = all[a + V.roll(j.cid * 7 + k, now() + R.n, b - a + 1) - 1]
    local h = max(1, round(w[2] * pace(m)))
    out[k] = { to = w[1], d = w[2], path = w[3], h = h, pay = max(3, round(j.weeklyPay * ((m == 'call' and 0.06 or 0.1) + h * 0.016))), g = V.roll(j.cid + k, now() + 5, #CARGO) }
  end
  R.day = { k = key, l = out }
  return out
end

-- What lies ahead on this leg
local function stretch(c)
  local a, b = c.path, c.n
  local from, to = fl((c.i - 1) * (#a - 1) / b) + 1, fl(c.i * (#a - 1) / b) + 1
  local s = { a = from, b = to, hill = 0, wood = 0, water = 0 }
  for k = from + 1, to do
    local h = a[k]
    if h <= V.totalHex and h >= 1 then
      if W.W(h) then s.water = s.water + 1 elseif W.T(h) == 3 then s.hill = s.hill + 1 elseif W.B(h) == 1 then s.wood = s.wood + 1 end
      if k > 1 and W.stream(a[k - 1], h) then s.river = true end
      local t = W.S(h); if t and k < #a and t ~= c.h and t ~= c.to and not W.Cities()[t].ghost then s.town = t end
    end
  end
  s.night = (c.clock % 24) >= 21 or c.clock % 24 < 5
  return s
end
local function weather(c)
  if c.q then c.sky = c.sky or Sky.make(c.path); c.wx = c.sky[c.i] or 1; return end
  local h = c.path[min(#c.path, fl((c.i - 0.5) * #c.path / c.n) + 1)]
  local r = dice(10)
  c.wx = r <= 5 and 1 or V.heat(h) <= 0 and 4 or r <= 8 and 2 or 3
  if c.m == 'plane' then c.wind = { dice(5) - 3, dice(5) - 3, dice(5) - 3 } end
end
-- the time allowed: the road at a steady pace in this very weather, and a little over for what may happen
local function term(c)
  if not c.q then return end
  c.sky = Sky.make(c.path)
  local base, sum = c.hrs * 60 / c.n, 0
  for i = 1, c.n do sum = sum + base * Sky.SLOW[c.sky[i]] end
  c.plan, c.t0, c.used = round(sum * 0.94 + 4), c.clock, 0
end
-- minutes to spare if the rest is driven at a steady pace; below zero means late
function R.spare(c)
  local base, sum = c.hrs * 60 / c.n, 0
  for i = c.i, c.over and 0 or c.n do sum = sum + base * Sky.SLOW[c.sky[i] or 1] end
  return round(c.plan - c.used - sum)
end
local function lose(c, t) c.late = c.late + t; c.used = c.used + t; c.clock = c.clock + t / 60 end
R.lose = lose
function R.start(o)
  local j, p = Jobs.current, V.person
  if R.cur then return false end
  if R.mode() == 'call' and now() < (R.rest or 0) then V.err = L('Новый вызов будет через дней: ', 'The next call comes in days: ') .. R.rest - now() .. '.'; return false end
  if W.S(V.hero) ~= j.cid then V.err = L('Рейс начинается в городе работы.', 'A run begins in the town of your job.'); return false end
  if p.energy < 45 then V.err = L('За руль уставшим не пускают: нужно 45 бодрости.', 'The tired are not let drive: you need 45 energy.'); return false end
  if (p.illness or 0) > 0 or p.inj then V.err = L('Врач не выпустил вас в рейс.', 'The doctor did not let you go.'); return false end
  if j.lastShiftDay == now() or (V.hour or 8) > 12 then V.err = L('Сегодня поздно. Рейсы уходят утром.', 'Too late today. Runs leave in the morning.'); return false end
  return App.tx(function()
    local c = { m = R.mode(), h = j.cid, to = o.to, path = o.path, d = o.d, hrs = o.h, pay = o.pay, g = o.g, n = #o.path - 1, i = 1, clock = V.hour, late = 0, load = 100, fuel = 100, z = 0, st = 60, used = 0 }
    -- on the ground every square is driven by itself; q says how much of a former leg one square is, so a run is neither harder nor longer than before
    local legs = c.m == 'call' and clamp(round(o.d / 2), 2, 4) or clamp(round(o.d / 3), 3, 6)
    if c.m == 'plane' then c.n = legs else c.q = min(1, legs / c.n) end
    if c.m == 'call' then R.rest = now() + 10; c.todo = 1 end
    if c.m == 'bus' then c.pax = 8 + dice(14) elseif c.m == 'plane' then c.pax = 4 + dice(V.year < 1950 and 8 or 40) end
    R.cur = c; j.lastShiftDay = now(); term(c); weather(c); V.screen = 'run'
    return true
  end)
end

-- ---------------------------------------------------------------- meetings on the way
-- effects: t minutes, l load, z tiredness, c money, f fame, m mood, r chance of a blow
local EV = {
  call = {
    { {'Мостик снесло. На том берегу стоит дед и показывает, где не утонуть.','The footbridge is gone. An old man on the far bank shows where not to drown.'}, { {'Ехать вброд, где он показал','Ford it where he points'}, { t = 10, l = -8, m = 5 }, {'Не утонули. Дед снял шапку: он был не уверен.','You did not drown. The old man took off his cap: he had not been sure.'} }, { {'В объезд','Go round'}, { t = 45, z = 5 }, {'Объезд нарисовал тот, кто по нему не ездил.','The detour was drawn by someone who never drove it.'} } },
    { {'У околицы вас ждёт всё село и гармонь. Кажется, вас с кем-то путают.','The whole village waits at the gate with an accordion. They seem to take you for someone else.'}, { {'Сказать речь','Make a speech'}, { t = 15, f = 4, m = 12 }, {'Хлопали. Настоящий инспектор приехал через час, и ему уже не играли.','They clapped. The real inspector came an hour later and got no music.'} }, { {'Признаться','Own up'}, { m = 3 }, {'Огорчились, но пирог дали.','They were sorry but gave you the pie.'} } },
    { {'На развилке два указателя, и оба в одну сторону, но с разными названиями.','Two signs at the fork, both point one way but name different villages.'}, { {'Туда, где столбы','Follow the poles'}, { t = 5 }, {'Столбы не врут, им незачем.','Poles do not lie, they have no reason to.'} }, { {'Спросить у пастуха','Ask the shepherd'}, { t = 15, m = 6 }, {'Пастух рассказал дорогу, погоду и первую любовь.','The shepherd told you the road, the weather and his first love.'} } },
    { {'Попутчица с корзиной просит подвезти. В корзине кто-то дышит.','A woman with a basket asks for a lift. Somebody is breathing in the basket.'}, { {'Подвезти','Give a lift'}, { c = 1, m = 8 }, {'Это был гусь. Он ехал на свадьбу и ещё не знал, в каком качестве.','It was a goose. It was going to a wedding and did not yet know as what.'} }, { {'Места нет','No room'}, { m = -3 }, {'Корзина посмотрела вслед.','The basket looked after you.'} } },
  },
  lorry = {
    { {'У обочины голосует человек с козой. Коза смотрит на ваш груз с интересом.','A man with a goat is thumbing a lift. The goat eyes your load with interest.'}, { {'Взять обоих','Take both'}, { c = 2, l = -6, m = 8 }, {'Заплатил молоком и двумя долларами. Коза попробовала накладную.','He paid in milk and two dollars. The goat tried the invoice.'} }, { {'Проехать','Drive on'}, {}, {'Коза ещё долго стояла в зеркале.','The goat stood in the mirror for a long time.'} } },
    { {'Тент хлопает: верёвка лопнула. До дождя ехать минут десять.','The canvas is flapping: a rope has snapped. Ten minutes to the rain.'}, { {'Перевязать груз','Tie the load again'}, { t = 25, z = 4 }, {'Узел вышел такой, что на складе его резали пилой.','The knot was such that they sawed it off at the store.'} }, { {'Успею','I will make it'}, { l = -18 }, {'Не успели. Верхний ряд теперь мытый.','You did not. The upper row is washed now.'} } },
    { {'Впереди поворот «Тёщин язык». Старый шофёр на стоянке советует идти понизу, через луг.','The hairpin bend is ahead. An old driver advises the low way, through the meadow.'}, { {'По лугу','Through the meadow'}, { t = -20, l = -8 }, {'Срезали. Луг хлопал дверцами.','A short cut. The meadow rattled the doors.'} }, { {'Через поворот, осторожно','The bend, carefully'}, { t = 15, z = 5 }, {'Прошли по сантиметру, под аплодисменты пастуха.','You took it inch by inch, and a shepherd clapped.'} } },
    { {'Заглох такой же грузовик. Хозяин лежит под ним и поёт.','A lorry like yours has stalled. Its owner lies under it and sings.'}, { {'Помочь','Help'}, { t = 35, z = 6, f = 4, m = 8, k = 1 }, {'Вдвоём завели. Песню вы теперь знаете тоже.','You got it going together. You know the song now too.'} }, { {'Посигналить и мимо','Honk and pass'}, { m = -4 }, {'Он помахал ключом. Доброжелательно или нет, неясно.','He waved a spanner. Kindly or not is unclear.'} } },
  },
  bus = {
    { {'К остановке бежит человек с тортом. Салон смотрит на часы.','A man with a cake is running to the stop. The riders look at the clock.'}, { {'Подождать','Wait'}, { t = 8, l = 8, m = 5 }, {'Добежал. Торт разделили на весь автобус.','He made it. The cake was shared by the whole bus.'} }, { {'Закрыть двери','Close the doors'}, { l = -6 }, {'Он доехал на следующем. Торт уже нет.','He took the next one. The cake did not.'} } },
    { {'Двое спорят из-за окна: одному дует, другому душно. Уже делят салон на партии.','Two riders quarrel over a window: one is cold, one is stuffy. Parties are forming.'}, { {'Пересадить одного вперёд','Move one to the front'}, { l = 8, z = 2 }, {'Теперь он объявляет остановки. Громче вас.','Now he calls the stops. Louder than you.'} }, { {'Сказать «еду, не мешайте»','"I am driving, do not disturb"'}, { l = -12 }, {'Окно открывали и закрывали до конечной.','The window went up and down to the terminus.'} } },
    { {'Женщине на заднем сиденье плохо: рожать в субботу, а началось сейчас.','A woman at the back is unwell: the baby was due on Saturday and has begun now.'}, { {'К ближайшей больнице, не по маршруту','Off the route, to the nearest hospital'}, { t = 35, f = 10, l = 12, m = 14 }, {'Успели. Мальчика назвали по номеру маршрута, но потом передумали.','You made it. They named the boy after the route number, then thought better.'} }, { {'Искать врача среди пассажиров','Ask for a doctor on board'}, { t = 12, l = 4, z = 6 }, {'Нашёлся ветеринар. Сказал, что принцип тот же.','There was a vet. He said the principle is the same.'} } },
    { {'Мальчик едет без билета и без взрослых. «Я к бабушке, она знает».','A boy rides with no ticket and no grown-ups. "To my granny, she knows."'}, { {'Довезти и проследить','Take him and see to it'}, { t = 10, f = 3, m = 8 }, {'Бабушка не знала. Зато накормила.','Granny did not know. But she fed you.'} }, { {'Сдать дежурному','Hand him to the stationmaster'}, { m = -3 }, {'Дежурный научил его играть в домино.','The stationmaster taught him dominoes.'} } },
  },
  train = {
    { {'На рельсах корова. Гудок её не убедил.','A cow on the rails. The whistle did not convince her.'}, { {'Тормозить','Brake'}, { t = 12, z = 3 }, {'Встали в двух метрах. Корова дочитала табличку и ушла.','You stopped two yards away. The cow finished reading the sign and left.'} }, { {'Ещё гудок и пар в стороны','Another whistle and steam'}, { l = -7, m = 3 }, {'Корова ушла, обидевшись. В вагоне-ресторане упал суп.','The cow left, offended. The soup fell in the dining car.'} } },
    { {'Семафор закрыт, а по часам путь свободен. Телефон в будке молчит.','The signal is at danger, but by the clock the line is clear. The telephone in the box is silent.'}, { {'Ждать','Wait'}, { t = 25 }, {'Через двадцать минут мимо прошёл встречный, которого не было в расписании.','Twenty minutes later a train that was not in the timetable went by.'} }, { {'Ползти на зрение','Creep on sight'}, { t = 8, r = 12, z = 8 }, {'Проехали. Стрелочник спал, подложив под щёку флажок.','You passed. The signalman slept with a flag under his cheek.'} } },
    { {'Букса греется: из-под третьего вагона дымок и запах яичницы.','A hot axle box: smoke under the third carriage and a smell of fried eggs.'}, { {'Остановиться и залить маслом','Stop and oil it'}, { t = 22, z = 4, k = 1 }, {'Яичница и правда была: у проводника. Но и букса тоже.','There really were eggs, the guard was frying them. But the box was hot too.'} }, { {'Дотянуть до станции','Make it to the station'}, { l = -20, r = 5 }, {'Дотянули на трёх колёсах и честном слове.','You made it on three wheels and a word of honour.'} } },
    { {'На переезде машет платком девушка: в этом поезде жених, он забыл кольцо.','A girl waves at the crossing: her groom is on the train and he forgot the ring.'}, { {'Притормозить','Slow down'}, { t = 6, m = 12, f = 3 }, {'Кольцо передали на ходу, на кочерге.','The ring was handed over on the move, on a poker.'} }, { {'Не положено','Against the rules'}, { m = -6 }, {'Жених сошёл на следующей и пошёл назад пешком.','The groom got off at the next stop and walked back.'} } },
  },
  plane = {
    { {'Левый мотор чихнул и задумался. Стрелка масла ползёт вниз.','The left engine sneezed and fell to thinking. The oil needle creeps down.'}, { {'Убавить газ и беречь','Throttle back and spare it'}, { t = 15, z = 6 }, {'Мотор дошёл на честном слове и вежливом обращении.','The engine got there on its honour and kind words.'} }, { {'Тянуть как есть','Keep going'}, { r = 10, fu = -8 }, {'Стрелка устала раньше мотора.','The needle tired before the engine.'} } },
    { {'Пассажир просит показать сверху его дом. «Вон тот, с красной крышей». Крыш сорок.','A passenger asks to see his house from above. "That one, with the red roof." There are forty.'}, { {'Сделать круг','Circle once'}, { t = 8, l = 10, fu = -6, m = 8 }, {'Жена махала скатертью. Не его, но приятно.','A wife waved a tablecloth. Not his wife, but nice.'} }, { {'Держать курс','Keep the course'}, { l = -3 }, {'Он махал всем крышам подряд.','He waved at every roof in turn.'} } },
    { {'Стая гусей на той же высоте и, кажется, с тем же расписанием.','A flock of geese at the same height and, it seems, on the same timetable.'}, { {'Уйти выше','Go above'}, { fu = -7, z = 3 }, {'Вожак кивнул. Или показалось.','The leader nodded. Or so it seemed.'} }, { {'Проскочить под ними','Slip under them'}, { r = 8, t = -4 }, {'Прошли. На стекле осталась одна рецензия.','You passed. One review was left on the windscreen.'} } },
    { {'Радист передаёт: порт назначения закрывает туман, через час сядут только птицы.','The radio says: fog is closing the airfield, in an hour only birds will land.'}, { {'Прибавить и успеть','Speed up to be in time'}, { t = -15, fu = -12, z = 5 }, {'Успели за десять минут до птиц.','Ten minutes ahead of the birds.'} }, { {'Идти по приборам','Fly on instruments'}, { z = 12, k = 2 }, {'Приборы спорили, вы решали большинством.','The instruments argued, you went by majority.'} } },
  },
}
R.EV = EV
R.EV = EV
local TROUBLE = {
  call = { {'Сели в грязь по оси. Вытащила лошадь по имени Министр.','You sank to the axles. A horse named Minister pulled you out.'}, {'Глушитель отвалился. Теперь о вас знают заранее.','The silencer fell off. Now they hear you coming.'}, {'Колесо спустило у кладбища. Насос одолжил сторож.','A flat tyre by the graveyard. The keeper lent a pump.'} },
  lorry = { {'Прокол. Запаска тоже грустная, но держит.','A puncture. The spare is sad too, but it holds.'}, {'Яма была глубже, чем лужа обещала.','The pit was deeper than the puddle promised.'}, {'Занесло, развернуло и поставило ровно. Груз с этим не согласен.','You skidded, spun and stopped straight. The load disagrees.'} },
  bus = { {'Колесо спустило. Пассажиры вышли давать советы.','A flat tyre. The riders got out to give advice.'}, {'Резкий тормоз. Авоська с яйцами проехала весь салон.','A sharp stop. A bag of eggs travelled the whole bus.'}, {'Радиатор закипел. Желающим раздали кипяток.','The radiator boiled. Hot water was offered to all.'} },
  train = { {'Колёса забуксовали. Посыпали песком, пошли.','The wheels slipped. You put down sand and went on.'}, {'Рвануло сцепку. Второй вагон теперь знает, что он второй.','The coupling jerked. The second carriage now knows it is second.'}, {'Ветка на путях. Пилили всей бригадой.','A branch on the line. The whole crew sawed it.'} },
  plane = { {'Воздушная яма. Чай поднялся, шляпы тоже.','An air pocket. The tea went up, and so did the hats.'}, {'Лёд на кромке. Машина стала тяжелее и молчаливее.','Ice on the edge of the wing. The plane grew heavy and silent.'}, {'Болтанка. Пассажиры сдружились.','Rough air. The passengers made friends.'} },
}
local function gain(c, fx)
  local p = V.person
  c.late = c.late + (fx.t or 0); c.load = clamp(c.load + (fx.l or 0), 0, 100); c.z = c.z + (fx.z or 0); c.fuel = clamp(c.fuel + (fx.fu or 0), 0, 100)
  c.used = c.used + max(0, fx.t or 0); c.clock = c.clock + (fx.t or 0) / 60
  p.cash = p.cash + (fx.c or 0); p.mood = clamp((p.mood or 60) + (fx.m or 0), 0, 100)
  if fx.f and V.Politics then V.Politics.addFame(c.h, fx.f) end
  if fx.k then Hero.gainCraft(p, Jobs.current and Jobs.current.craftId or 19, fx.k) end
  if fx.r and dice(100) <= fx.r then R.crash(c) end
end
function R.crash(c)
  local p = V.person
  c.load = max(0, c.load - 35); c.late = c.late + 50; c.used = c.used + 50
  if dice(100) <= (c.m == 'plane' and 12 or 5) then
    V.Body.die('crash', c.m == 'plane' and L('Последнее, что записал радист: «Вижу землю. Красивая».', 'The last thing the radio man wrote down: "I see the ground. It is beautiful."') or L('До города оставалось немного. Груз довезли другие.', 'It was not far to the town. Others delivered the load.'))
    R.cur = nil; return
  end
  c.msg = (c.msg or '') .. ' ' .. (V.Body.hurt(p, ({ 'ribs', 'arm', 'head', 'cut' })[dice(4)], L('Авария в рейсе.', 'An accident on the run.')) or '')
end
-- Risk of trouble on the leg, percent; k is the speed, or the height for a pilot
function R.risk(c, k)
  local s, j = stretch(c), Jobs.current
  local r
  if c.m == 'plane' then r = k == 1 and 3 + s.hill * 5 + (c.wx == 3 and 10 or 0) or k == 2 and (c.wx == 1 and 4 or c.wx == 4 and 20 or 12) or 4 + (c.wx == 2 and 5 or 0)
  else
    local rail = c.m == 'train' and 0.5 or 1
    r = 5 + s.hill * 4 + (s.river and 2 or 0) + (s.night and 5 or 0) + (Sky.ADD[c.wx] + (c.wx == 5 and (s.hill > 0 or s.river) and 8 or 0)) * rail
    r = r * ({ 0.35, 1, 1.4 + (Sky.FAST[c.wx] - 1.4) * rail })[k]
  end
  r = r * (1 + max(0, c.z - 40) / 50) * (1.15 - Hero.craftLevel(V.person, j and j.craftId or 19) / 160)
  return clamp(round(r * (c.q or 1)), 1, 85)
end
-- the town under the wheels, not counting the first and the last one
function R.here(c)
  if not c.q then return stretch(c).town end
  local h = c.path[c.i]; local t = h and h >= 1 and h <= V.totalHex and W.S(h)
  return t and t ~= c.h and t ~= c.to and not W.Cities()[t].ghost and t or nil
end
function R.minutes(c, k)
  local base = c.hrs * 60 / c.n
  if c.q then return base * ({ 1.3, 1, 0.74 })[k] * Sky.SLOW[c.wx or 1] * (c.m == 'train' and c.st < 15 and 1.4 or 1) end
  if c.m == 'plane' then return round(base * (1 - c.wind[k] * 0.1)) end
  return round(base * ({ 1.25, 1, 0.8 })[k] * (c.m == 'train' and c.st < 15 and 1.4 or 1))
end
function R.go(k)
  local c = R.cur
  if not c or c.ev or c.fin then return false end
  if c.broken then V.err = L('Сначала почините машину.', 'First mend the vehicle.'); return false end
  return App.tx(function()
    local s, p = stretch(c), V.person
    local q = c.q or 1; c.sp = k
    local m, risk = R.minutes(c, k), R.risk(c, k)
    c.msg = nil
    c.late = c.late + m - (c.q and c.hrs * 60 / c.n * 1.04 or round(c.hrs * 60 / c.n * 1.04)); c.used = c.used + m; c.clock = c.clock + m / 60
    c.z = c.z + (c.m == 'plane' and 5 or ({ 6, 7, 10 })[k] * q) + (s.night and 5 * q or 0)
    if c.m == 'plane' then c.fuel = c.fuel - round(86 / c.n * (1 - c.wind[k] * 0.1) * (k == 3 and 1.12 or 1))
    elseif c.m == 'train' and V.year < 1956 then
      c.st = c.st - ({ 10, 18, 30 })[k] * q - min(12, s.hill * 5 * q)
      if c.st <= 0 then c.st = 35; c.late = c.late + 30; c.used = c.used + 30; c.msg = L('Пар упал, состав встал. Полчаса поднимали давление.', 'The steam fell and the train stopped. It took half an hour to raise it.') end
    else c.fuel = c.fuel - (c.q and 92 / c.n * ({ 0.8, 0.95, 1.15 })[k] or round(80 / c.n * ({ 0.85, 1, 1.4 })[k])) end
    if c.fuel <= 0 then
      c.fuel = 25
      if c.m == 'plane' then c.late = c.late + 90; c.load = max(0, c.load - 40); c.used = c.used + 90; c.msg = L('Баки пусты. Сели на выгон, между двумя стогами. Бензин привезли на телеге.', 'The tanks are dry. You landed in a pasture between two haystacks. Petrol came by cart.')
      else c.late = c.late + 40; c.used = c.used + 40; c.msg = L('Бензин кончился. Сорок минут шли с канистрой до деревни и обратно.', 'Out of petrol. Forty minutes on foot with a can to a village and back.') end
    end
    if dice(100) <= risk then
      local pick = dice(3)
      if c.q and c.m ~= 'train' and V.Fix and c.i < c.n and dice(100) <= 55 then V.Fix.breakdown(c) else
      c.msg = (c.msg and c.msg .. ' ' or '') .. T(TROUBLE[c.m][pick])
      lose(c, 12 + dice(18)); c.load = max(0, c.load - 5 - dice(14))
      if dice(100) <= 7 then R.crash(c) end
      end
    end
    if not p.alive then return true end
    if c.m == 'bus' and s.town and not c.q then local n = dice(9) - 4; c.pax = clamp(c.pax + n, 2, 40) end
    if c.q and c.m == 'bus' and R.here(c) and c.stop ~= c.i and not (c.i > 1 and W.S(c.path[c.i + 1]) == W.S(c.path[c.i])) then
      c.load = max(0, c.load - 12); c.msg = (c.msg and c.msg .. ' ' or '') .. L('Остановку проехали. Трое хотели выйти и теперь рассказывают об этом вслух.', 'You passed the stop. Three wanted to get off and now tell everyone so.')
    end
    c.i = c.i + 1
    if c.i > c.n then
      c.i = c.n; c.over = 1
      if c.m == 'train' then c.fin = { w = dice(3), s = dice(3), wx = c.wx } elseif c.m == 'plane' then c.fin = { w = dice(4), g = 1 } else R.arrive() end
      return true
    end
    weather(c)
    local t = c.q and R.here(c)
    if t and t ~= c.seen then c.seen = t; c.msg = (c.msg and c.msg .. ' ' or '') .. L('Вы въехали в город ', 'You drove into ') .. W.title(W.Cities()[t]) .. (c.m == 'train' and '.' or L('. Здесь есть заправка.', '. There is a filling station here.')) end
    if not c.broken and dice(100) <= 55 * q then
      local all = #EV[c.m]; local e = dice(all); if e == c.last then e = e % all + 1 end
      c.ev = e; c.last = e
    end
    return true
  end)
end
-- a stop: rest on the road; in a town also passengers
function R.halt()
  local c = R.cur
  if not c or c.ev or c.fin then return false end
  local t = c.q and R.here(c)
  if c.z < 10 and not (t and c.m == 'bus' and c.stop ~= c.i) then V.err = L('Вы ещё не устали, и выходить здесь некому.', 'You are not tired yet, and nobody gets off here.'); return false end
  return App.tx(function()
    c.z = max(0, c.z - 22); gain(c, { t = t and c.m == 'bus' and 8 or 15 })
    c.msg = L('Постояли. Ноги вспомнили, зачем они.', 'You stood a while. Your legs remembered what they are for.')
    if t and c.m == 'bus' and c.stop ~= c.i then local out, new = dice(5), dice(6); c.stop = c.i; c.pax = clamp(c.pax - out + new, 2, 40); c.load = min(100, c.load + 6); c.msg = L('Остановка. Вышли: ', 'A stop. Got off: ') .. out .. L(', вошли: ', ', got on: ') .. new .. '.' end
    return true
  end)
end
function R.fill()
  local c = R.cur
  if not R.here(c) then V.err = L('Бензин есть только в городах. Доезжайте до ближайшего.', 'Petrol is sold only in towns. Drive on to the next one.'); return false end
  if c.fuel > 92 then V.err = L('Бак и так полон.', 'The tank is full.'); return false end
  if V.person.cash < 2 then V.err = L('Нужно $2.', 'You need $2.'); return false end
  return App.tx(function() V.person.cash = V.person.cash - 2; c.fuel = 100; gain(c, { t = 8 }); c.msg = L('Полный бак. Заправщик протёр стекло и спросил, как там, откуда вы.', 'A full tank. The man wiped the windscreen and asked how things are where you come from.'); return true end)
end
-- on and on at the last speed until something asks for a decision
function R.onward()
  local c = R.cur
  if not c or not c.q or c.ev or c.fin then return false end
  local wx = c.wx
  for _ = 1, 80 do
    if not R.go(c.sp or 2) then break end
    if R.cur ~= c or c.broken or c.at or c.ev or c.fin or c.over or c.msg or c.wx ~= wx or c.z >= 60 or c.fuel < 20 or c.m == 'train' and V.year < 1956 and c.st < 25 or R.here(c) then break end
    V.pause(1)
  end
  return true
end
function R.answer(k)
  local c = R.cur
  local e = c and c.ev and EV[c.m][c.ev]
  if not e then return false end
  return App.tx(function() c.ev = nil; c.msg = T(e[k + 1][3]); gain(c, e[k + 1][2]); return true end)
end
-- The end: the train is braked by its weight and the rails, the plane lands against the wind
function R.brake(k)
  local c = R.cur; local f = c.fin
  local need = clamp(4 - round((f.w + f.s + (f.wx > 1 and 2 or 0)) / 2.4), 1, 3) -- 1 the far mark
  return App.tx(function()
    c.fin = nil
    if k == need then c.load = min(100, c.load + 6); c.msg = L('Встали дверь в дверь. Дежурный отдал честь.', 'You stopped door to door. The stationmaster saluted.')
    elseif k < need then lose(c, 8); c.msg = L('Затормозили рано и ползли к перрону на глазах у оркестра.', 'You braked early and crept to the platform before the band.')
    else c.load = max(0, c.load - 22); c.msg = L('Проехали перрон на два вагона. Чемоданы пошли пешком.', 'You overshot the platform by two carriages. The suitcases went on foot.'); if k - need > 1 and dice(12) == 1 then R.crash(c) end end
    if V.person.alive then R.arrive() end
    return true
  end)
end
function R.land(k)
  local c = R.cur; local f = c.fin
  return App.tx(function()
    if k == 5 then
      if c.fuel < 12 then V.err = L('На второй круг не хватит бензина.', 'Not enough petrol for another circle.'); return false end
      c.fuel = c.fuel - 10; c.late = c.late + 8; f.w = dice(4); return true
    end
    c.fin = nil
    local off = (k - f.w) % 4
    if off == 0 then c.load = min(100, c.load + 8); c.msg = L('Сели против ветра, мягко, как в кресло. Пассажиры хлопали.', 'You landed into the wind, soft as into an armchair. The passengers clapped.')
    elseif off == 2 then c.load = max(0, c.load - 25); c.msg = L('Ветер толкал в спину. Полосы хватило, забора не хватило.', 'The wind pushed from behind. The strip was long enough, the fence was not.'); if dice(100) <= 5 then R.crash(c) end
    else c.load = max(0, c.load - 10); c.msg = L('Боковой ветер. Сели на одно колесо, потом на другое, потом посовещались и сели.', 'A cross wind. You landed on one wheel, then on the other, and then agreed.') end
    if V.person.alive then R.arrive() end
    return true
  end)
end
function R.arrive()
  local c, j, p = R.cur, Jobs.current, V.person
  local dest = c.back and c.h or c.to
  local hrs = max(1, round(c.used / 60))
  if c.q and c.plan then c.late = round(c.used - c.plan) end
  if j then j.leaveUntil = now() + fl(hrs / 12) + 6 end
  p.energy = max(8, p.energy - round(c.z * 0.7))
  c.at = 1; c.over = nil; c.used = 0; c.late = round(c.late); c.load = round(c.load)
  if c.q and c.m ~= 'train' then c.fuel = 100; if not c.back then c.msg = (c.msg and c.msg .. ' ' or '') .. L('На конечной залили полный бак.', 'They filled the tank at the terminus.') end end
  R.quiet = true
  local ok = Transit.ride(hrs, 'ride', W.Cities()[dest].cells[1])
  R.quiet = nil
  if not ok or not p.alive then R.cur = nil; return end
  R.km = R.km + c.d * 10
  if not c.back then
    c.z = 0; V.Items.syncHousing()
    V.screen = 'run'
    return
  end
  -- home again: pay for both ways
  local late, g = c.late + (c.out or 0), 3
  if late > 10 then g = g - 1 end; if late > 45 then g = g - 1 end; if late > 120 then g = g - 1 end; if c.load < 75 then g = g - 1 end; if c.load < 45 then g = g - 1 end
  if c.m == 'call' then g = c.stars and max(0, c.stars - (g < 2 and 1 or 0)) or 0 end
  g = max(0, g)
  local pay = round(c.pay * ({ 0.2, 0.6, 1, 1.35 })[g + 1])
  R.n = R.n + 1; R.best = max(R.best, c.d * 10)
  p.cash = p.cash + pay
  local s = ({ L('Рейс вышел боком.', 'The run went badly.'), L('Доехали, и ладно.', 'You got there, and that will do.'), L('Хороший рейс.', 'A good run.'), L('Рейс как по нотам.', 'A run like clockwork.') })[g + 1]
  s = s .. ' ' .. (late > 5 and L('Опоздание, минут: ', 'Minutes late: ') .. late or L('Вовремя', 'On time')) .. '. ' .. T(NAME[c.m]) .. ': ' .. c.load .. '%. ' .. L('Рейсовые ', 'Run money ') .. V.dollars(pay) .. '.'
  if j then
    j.leaveUntil = 0; j.shiftsDone = min(6, (j.shiftsDone or 0) + clamp(round(hrs * 2 / 8), 1, 4)); j.lastShiftDay = now()
    local up = 1 + g; Hero.gainCraft(p, j.craftId or 19, up); s = s .. ' ' .. Hero.craftName(j.craftId or 19) .. ' +' .. up .. '.'
  end
  if R.n % 6 == 0 and R.n <= 18 then s = s .. L(' Вам доверили рейсы подальше.', ' You are trusted with longer runs.') end
  V.log(L('Рейс', 'Run'), W.title(W.Cities()[c.to]) .. '. ' .. s)
  R.cur = nil; R.last = (c.msg and c.msg .. ' ' or '') .. s
  V.Items.syncHousing(); V.screen = 'run'
end
function R.home()
  local c, p = R.cur, V.person
  if not c or not c.at then return false end
  if p.energy < 30 then V.err = L('Сначала выспитесь: нужно 30 бодрости.', 'Sleep first: you need 30 energy.'); return false end
  if (V.hour or 8) > 16 then V.err = L('На ночь глядя не выпустят. Утром.', 'They will not let you out at night. In the morning.'); return false end
  return App.tx(function()
    local q = {}; for k = #c.path, 1, -1 do q[#q + 1] = c.path[k] end
    c.path, c.back, c.at, c.i, c.clock, c.fuel, c.z, c.st, c.msg, c.ev, c.seen, c.stop = q, 1, nil, 1, V.hour, 100, 0, 60, nil, nil, nil, nil
    c.out = c.q and max(0, c.late) or nil; term(c)
    if c.pax then c.pax = 5 + dice(16) end
    weather(c); V.screen = 'run'
    return true
  end)
end
-- Between the towns nothing but the cab exists
function R.locked() return R.cur ~= nil and not R.cur.at end

-- ---------------------------------------------------------------- the screen
-- The real map with the vehicle in the middle; the panel with the controls lies over its lower part
local function scene(c)
  local oy = V.oy; V.oy = 0
  local at = c.at and #c.path or min(#c.path, fl((c.i - (c.over and 0 or 1)) * (#c.path - 1) / c.n) + 1)
  local px = W.travel(c.path, at, c.m == 'plane')
  local x, y = px(c.path[at])
  if c.m == 'plane' then -- nothing is drawn in the air but the course
    local u, v = px(c.path[#c.path]); local d = max(1, ((u - x) ^ 2 + (v - y) ^ 2) ^ 0.5)
    for k = 34, min(d, 420), 22 do local a, b = x + (u - x) * k / d, y + (v - y) * k / d; local e, f = a + (u - x) * 12 / d, b + (v - y) * 12 / d
      if a > 2 and a < 478 and e > 2 and e < 478 and b > 90 and b < 425 then for q = -1, 1 do V.line(a, b + q, e, f + q) end end end
  end
  if c.wx and not c.at then Sky.paint(c.q and c.wx or c.wx, 86, 428) end
  V.cut(x - 30, y - 21, 60, 36); V.box(x - 30, y - 21, 60, 36); V.box(x - 29, y - 20, 58, 34); V.pic(c.m, x, y - 3)
  V.cut(0, 0, 480, 84); V.cut(0, 428, 480, 372); V.ink(0, 428, 480, 3)
  V.oy = oy
end
local function gauge(x, y, label, v)
  V.text(x, y, label, 150, 15); V.box(x + 136, y + 2, 84, 12); if v > 0 then V.ink(x + 138, y + 4, fl(80 * min(100, v) / 100), 8) end
end
local function clock(c) local h = fl(c.clock) % 24; local m = fl(c.clock * 60) % 60; return (h < 10 and '0' or '') .. h .. ':' .. (m < 10 and '0' or '') .. m end
local SPEED = { {'Тихо','Slow'}, {'Обычно','Steady'}, {'Быстро','Fast'} }
local HEIGHT = { {'Низко','Low'}, {'В облаках','In cloud'}, {'Над ними','Above'} }
local SIDE = { {'с севера','from the north'}, {'с востока','from the east'}, {'с юга','from the south'}, {'с запада','from the west'} }
local function draw()
  local c, j = R.cur, Jobs.current
  if not c then
    local m = R.mode()
    if not m then V.screen = 'jobs'; return end
    V.header(m == 'call' and L('Выезды к людям', 'Calls to the villages') or L('Рейсы', 'Runs'), L('выходят утром · рейсов ', 'leave in the morning · runs ') .. R.n .. L(', км ', ', km ') .. R.km)
    local y = 80
    if R.last then y = V.wrap(R.last, y, 444, 24, 7) + 12 end
    local list = R.offers()
    if #list == 0 then V.wrap(m == 'plane' and L('Других аэродромов пока нет.', 'There are no other airfields yet.') or L('Отсюда некуда ехать: ни один город не связан с этим.', 'Nowhere to go: no town is linked with this one.'), y, 444, 26) end
    for k, o in ipairs(list) do
      V.card(8, y, 464, 96, function() R.last = nil; R.start(o) end)
      V.bold(18, y + 8, W.title(W.Cities()[o.to]), 290, 22); V.bold(330, y + 8, V.dollars(o.pay), 110, 22)
      V.text(18, y + 40, o.d * 10 .. L(' км · в одну сторону часов ', ' km · hours one way ') .. o.h, 430, 18)
      V.text(18, y + 66, m == 'call' and T(CALL[j.craftId]) or m == 'lorry' and L('груз: ', 'load: ') .. T(CARGO[o.g]) or m == 'train' and L('пассажирский состав', 'a passenger train') or m == 'bus' and L('с остановками по дороге', 'with stops on the way') or L('пассажиры и почта', 'passengers and mail'), 430, 17)
      V.text(446, y + 34, '›', 20, 24)
      y = y + 104
    end
    if y < 560 then V.wrap(m == 'call' and L('Дорогу вы ведёте сами, на месте делаете своё дело руками. Вызов бывает раз в десять дней, от него зависит и плата, и слава.', 'You drive there yourself and do your work with your own hands. A call comes once in ten days; pay and fame depend on it.') or L('В рейсе вы ведёте сами: скорость, погода, люди на дороге. В чужом городе можно задержаться и погулять. За рейс платят сверх жалованья.', 'On a run you drive yourself: speed, weather, people on the way. You may stay and walk about the other town. Runs are paid on top of wages.'), y + 8, 444, 22, 4) end
    V.bottom(V.go('jobs'))
    return
  end
  if not c.at and not c.ev and not c.fin and V.Rules.gate('run') then return end
  local dest = c.back and c.h or c.to
  scene(c)
  V.header(W.title(W.Cities()[c.back and c.to or c.h]) .. ' - ' .. W.title(W.Cities()[dest]), c.at and L('прибыли', 'arrived') or clock(c) .. ' · ' .. T(WX[c.wx]) .. L(' · осталось км ', ' · km left ') .. c.d * 10 - fl(c.d * 10 * (c.i - 1) / c.n))
  if c.at then
    V.wrap((c.msg and c.msg .. ' ' or '') .. L('Вы в городе ', 'You are in ') .. W.title(W.Cities()[c.to]) .. (c.late > 5 and L(', опоздание минут: ', ', minutes late: ') .. c.late or L(', вовремя', ', on time')) .. '. ' .. L('Ночлег оплачен. Можно погулять, навестить знакомых и вернуться в течение пяти дней.', 'The night is paid for. Walk about, see friends and go back within five days.'), 422, 444, 20, 7)
    if c.todo and V.Hands then V.btn(8, 548, 464, 60, L('Взяться за дело', 'Get to work'), function() if V.person.energy < 15 then V.err = L('Сначала передохните: нужно 15 бодрости.', 'Rest first: you need 15 energy.') else App.tx(function() return V.Hands.start() end) end end) end
    V.btn(8, 616, 228, 62, L('Обратный рейс', 'The run home'), c.todo and function() V.confirm(L('Уехать, не взявшись за дело?', 'Leave without doing the work?'), L('Вас ждали. За такой выезд почти не заплатят.', 'They waited for you. Such a trip is hardly paid.'), R.home, L('Уехать', 'Leave')) end or R.home)
    V.btn(244, 616, 228, 62, L('Осмотреть город', 'Look round the town'), function() V.open('place', 1) end)
    V.bottom(function() V.open('place', 1) end)
    return
  end
  if c.q then
    local n, due = R.spare(c), c.t0 + c.plan / 60
    V.text(16, 418, L('Срок ', 'Due ') .. clock({ clock = due }) .. (due >= 24 and L(' завтра', ' tomorrow') or '') .. (n >= 0 and L(' · запас мин: ', ' · to spare: ') or L(' · не успеваете: ', ' · late by: ')) .. abs(n), 300, 17)
  else V.text(16, 418, c.late > 5 and L('Опаздываете, мин: ', 'Late, min: ') .. round(c.late) or c.late < -5 and L('Раньше на мин: ', 'Early, min: ') .. -round(c.late) or L('По расписанию', 'On schedule'), 220, 17) end
  if c.pax then V.text(c.q and 324 or 246, 418, L('В салоне: ', 'On board: ') .. c.pax, c.q and 142 or 220, 17) elseif c.m == 'lorry' then V.text(324, 418, T(CARGO[c.back and c.g % #CARGO + 1 or c.g]), 142, 17) end
  local steam = c.m == 'train' and V.year < 1956
  gauge(16, 440, c.m == 'lorry' and L('Груз цел', 'Load is whole') or c.m == 'train' and L('Порядок', 'Order') or L('Довольны', 'Content'), c.load)
  gauge(246, 440, steam and L('Пар', 'Steam') or L('Топливо', 'Fuel'), steam and c.st or c.fuel)
  gauge(16, 460, L('Усталость', 'Tiredness'), c.z)
  V.line(14, 482, 466, 482)
  local y = 488
  if c.msg and not c.fin then y = V.wrap(c.msg, y, 444, 19, 3) + 4 end
  if c.broken and V.Fix then return V.Fix.panel(c, y, 'run') end
  if c.ev then
    local e = EV[c.m][c.ev]
    y = V.wrap(T(e[1]), y, 444, 22, 4) + 8
    for k = 1, 2 do V.btn(8, 652 + (k - 1) * 62, 464, 58, T(e[k + 1][1]), function() R.answer(k) end) end
    return
  end
  if c.fin then
    local f = c.fin
    if c.m == 'train' then
      y = V.wrap(L('Впереди перрон. Состав ', 'The platform is ahead. The train is ') .. T(({ {'лёгкий','light'}, {'обычный','usual'}, {'тяжёлый','heavy'} })[f.w]) .. L(', ход ', ', the speed is ') .. T(({ {'малый','low'}, {'средний','middling'}, {'полный','full'} })[f.s]) .. L(', рельсы ', ', the rails are ') .. (f.wx > 1 and L('мокрые', 'wet') or L('сухие', 'dry')) .. L('. Чем больше вес и ход и чем мокрее, тем раньше тормозят.', '. The heavier, faster and wetter, the earlier one brakes.'), y, 444, 24, 5) + 10
      for k, n in ipairs({ {'У семафора, издалека','At the signal, far away'}, {'У водокачки','At the water tower'}, {'У самого перрона','At the very platform'} }) do V.btn(8, 594 + (k - 1) * 60, 464, 56, T(n), function() R.brake(k) end) end
    else
      y = V.wrap(L('Внизу полоса. Ветер дует ', 'The strip is below. The wind blows ') .. T(SIDE[f.w]) .. L('. Садятся против ветра. С какой стороны он дует, туда и нос.', '. One lands into the wind: point the nose where it comes from.'), y, 444, 24, 4) + 10
      y = 586
      for k, n in ipairs({ {'Носом на север','Nose to the north'}, {'На восток','To the east'}, {'На юг','To the south'}, {'На запад','To the west'} }) do V.btn(8 + (k - 1) % 2 * 236, y + fl((k - 1) / 2) * 62, 228, 56, T(n), function() R.land(k) end) end
      V.btn(8, y + 124, 464, 54, L('Второй круг · топливо -10', 'Circle again · fuel -10'), function() R.land(5) end)
    end
    return
  end
  local s = stretch(c)
  local a = {}
  if s.hill > 0 then a[#a + 1] = L('горы', 'hills') end
  if s.wood > 0 then a[#a + 1] = L('лес', 'forest') end
  if s.water > 0 then a[#a + 1] = L('вода', 'water') end
  if s.river and c.m ~= 'plane' then a[#a + 1] = L('мост', 'a bridge') end
  if s.night then a[#a + 1] = L('ночь', 'night') end
  if s.town and s.town ~= R.here(c) then a[#a + 1] = L('город ', 'the town of ') .. W.title(W.Cities()[s.town]) end
  if c.q then y = V.wrap(L('Погода: ', 'Weather: ') .. Sky.ahead(c.sky, c.i) .. '.', y, 410, 21, 2) end
  if y < 570 then y = V.wrap(L('Впереди: ', 'Ahead: ') .. (a[1] and table.concat(a, ', ') or L('ровная дорога', 'an even road')) .. '.', y, 410, 21, 1) + 4 end
  y = 606
  for k = 1, 3 do
    local x = 8 + (k - 1) * 156
    V.card(x, y, 152, 96, function() R.go(k) end)
    V.bold(x + 4, y + 8, T((c.m == 'plane' and HEIGHT or SPEED)[k]), 144, 20, true)
    V.text(x + 4, y + 38, c.m == 'plane' and (c.wind[k] > 0 and L('ветер в спину ', 'tail wind ') .. c.wind[k] or c.wind[k] < 0 and L('ветер в лоб ', 'head wind ') .. -c.wind[k] or L('штиль', 'calm')) or max(1, round(R.minutes(c, k))) .. L(' мин', ' min'), 144, 16, true)
    V.text(x + 4, y + 66, L('риск ', 'risk ') .. R.risk(c, k) .. '%', 144, 17, true)
  end
  y = y + 104
  local w = c.q and 152 or 228
  V.btn(8, y, w, 56, L('Остановка', 'Stop'), R.halt)
  if steam then V.btn(c.q and 164 or 244, y, w, 56, L('Уголь', 'Coal'), function() App.tx(function() c.st = c.st + 26; c.z = c.z + 4 * (c.q or 1); if c.st > 100 then c.st = 70; lose(c, 10); c.load = max(0, c.load - 6); c.msg = L('Сорвало клапан: пар ушёл в небо, пассажиры решили, что приехали.', 'The valve blew: the steam went into the sky and the riders thought they had arrived.') end; return true end) end)
  elseif c.m ~= 'plane' then V.btn(c.q and 164 or 244, y, w, 56, R.here(c) and L('Заправка · $2', 'Petrol · $2') or L('Заправка', 'Petrol'), R.fill) end
  if c.q then V.btn(320, y, 152, 56, L('До события', 'Drive on'), R.onward) end
  V.Rules.mark('run', 440, 566)
end

V.Rules.add('run', {'Рейс','A run'},
  {'Довести рейс до места целым и к сроку: грузовик, автобус, поезд или самолёт. Каждая клетка карты — ваш ход.','Bring the run to its place whole and by the hour set: a lorry, a bus, a train or a plane. Every square of the map is your move.'},
  {'На каждой клетке выберите ход. Погода видна вперёд: в ясную полосу нагоняйте, в гололёд и туман сбавляйте, там спешка кончается канавой. «Запас» показывает, успеете ли к сроку обычным ходом. «Остановка» снимает усталость, в городе есть заправка, автобус меняет пассажиров. Сломались: чините сами или платите мастеру.','Choose a speed on every square. The weather is seen ahead: make up time on clear stretches, slow down on ice and in fog, where haste ends in a ditch. "To spare" tells whether a steady pace is enough. "Stop" takes off tiredness, towns sell petrol, a bus changes its riders. If you break down, mend it or pay a mechanic.'},
  {'Плата зависит от срока и от того, в каком виде довезли. Опоздание на два часа съедает почти всё.','The pay depends on the hour and on the state of what you bring. Two hours late eats nearly all of it.'})

App.reg('runs', {
  reset = function() R.cur, R.km, R.n, R.best, R.last, R.day, R.rest = nil, 0, 0, 0, nil, nil, 0 end,
  extra = function() return { c = R.cur, km = R.km, n = R.n, b = R.best, r = R.rest } end,
  setExtra = function(x) R.cur, R.km, R.n, R.best, R.rest = x.c, x.km or 0, x.n or 0, x.b or 0, x.r or 0; local c = R.cur; if c and c.q and not c.plan then c.late = 0; c.sky = nil; term(c); c.i = 1 end end,
  day_step = function() local c = R.cur; if c and c.at and (not Jobs.current or Jobs.current.cid ~= c.h or Jobs.current.leaveUntil and now() > Jobs.current.leaveUntil) then R.cur = nil; V.Items.onHexEnter(V.hero) end end,
  deal_cards = function(cards)
    if R.cur then cards[#cards + 1] = { L('Рейс: вернуться в город ', 'A run: go back to ') .. W.title(W.Cities()[R.cur.h]), V.go('run') }
    elseif R.mode() and W.S(V.hero) == Jobs.current.cid then if R.mode() ~= 'call' then cards[#cards + 1] = { L('Выйти в рейс', 'Take a run'), V.go('run') } elseif now() >= (R.rest or 0) and #R.offers() > 0 then cards[#cards + 1] = { L('Вас ждут в селе', 'A village is waiting for you'), V.go('run') } end end
  end,
  screens = { run = draw },
})
