-- 35_serv.lua: houses for people: a cafe, a barber's, a hotel, a cinema, a newspaper, haulage, a farm.
-- What they sell is an evening, so every week the owner picks what to offer and learns what the town likes
local V = App.V
local fl, min, max, round, clamp = App.math.fl, App.math.min, App.math.max, App.math.round, App.math.clamp
local L, roll = V.L, V.roll
local W, Hero, Scene, Week = V.World, V.Hero, V.Scene, V.Week
local dice = Scene.dice
local function T(v) return L(v[1], v[2]) end
local function now() return V.elapsed or 0 end
-- name, price, income of a good week, smallest town, first year, what may be offered, the hero's trade that helps
local KIND = {
  { {'Кафе','A café'}, 160, 26, 1, 0, { {'Пироги и чай','Pies and tea'}, {'Обеды для рабочих','Workers\' lunches'}, {'Кофе и пирожные','Coffee and cakes'}, {'Рыбный день','A fish day'} }, 9 },
  { {'Парикмахерская','A barber\'s shop'}, 90, 15, 1, 0, { {'Короткая стрижка','Short cuts'}, {'Завивка','Curls'}, {'Бритьё и новости','A shave and the news'}, {'По картинке из журнала','As in the magazine'} }, 2 },
  { {'Гостиница','A hotel'}, 700, 92, 2, 0, { {'Дёшево и чисто','Cheap and clean'}, {'Семейные комнаты','Family rooms'}, {'Номера с видом','Rooms with a view'}, {'Для командировочных','For business guests'} }, 9 },
  { {'Кинотеатр','A cinema'}, 900, 120, 2, 1908, { {'Комедия','A comedy'}, {'Драма со слезами','A tearful drama'}, {'Про шпионов','Spies'}, {'Сказка для детей','A fairy tale'} }, 23 },
  { {'Своя газета','Your own newspaper'}, 520, 70, 2, 0, { {'Городские новости','Town news'}, {'Роман с продолжением','A serial novel'}, {'Цены и объявления','Prices and notices'}, {'Фельетоны','Satire'} }, 15 },
  { {'Перевозки','Haulage'}, 600, 80, 1, 0, { {'Мебель и переезды','Furniture and moving'}, {'Молоко по утрам','Morning milk'}, {'Лес и кирпич','Timber and brick'}, {'Почта и посылки','Mail and parcels'} }, 19 },
  { {'Ферма','A farm'}, 350, 48, 1, 0, { {'Картофель и лук','Potatoes and onions'}, {'Молоко и сыр','Milk and cheese'}, {'Яблоки и мёд','Apples and honey'}, {'Цветы','Flowers'} }, 8 },
  { {'Ресторан','A restaurant'}, 1100, 142, 3, 0, { {'Морское меню','Sea menu'}, {'Старая кухня','Old cooking'}, {'Музыка и танцы','Music and dancing'}, {'Обеды для деловых людей','Business lunches'} }, 20 },
  { {'Пекарня','A bakery'}, 140, 23, 1, 0, { {'Чёрный хлеб','Black bread'}, {'Булки и плюшки','Buns'}, {'Торты на заказ','Cakes to order'}, {'Пирог с мясом','Meat pie'} }, 20 },
  { {'Кофейня','A coffee house'}, 240, 37, 2, 0, { {'Крепкий и быстро','Strong and fast'}, {'С молоком и газетой','With milk and a paper'}, {'Кофе и шахматы','Coffee and chess'}, {'Горячий шоколад','Hot chocolate'} }, 20 },
  { {'Магазин','A shop'}, 320, 45, 1, 0, { {'Хлеб, соль, спички','Bread, salt, matches'}, {'Одежда и обувь','Clothes and shoes'}, {'Всё для дома','Everything for the home'}, {'Подарки и сладости','Gifts and sweets'} }, 9 },
  { {'Бизнес-центр','A business centre'}, 1900, 225, 3, 1925, { {'Адвокаты и нотариусы','Lawyers and notaries'}, {'Страховые общества','Insurance societies'}, {'Инженеры и чертёжники','Engineers and draughtsmen'}, {'Мелкие фирмы, по комнате','Small firms, a room each'} }, 11 },
  { {'Бар','A bar'}, 220, 33, 1, 0, { {'Пиво и раки','Beer and crayfish'}, {'Гармонь по пятницам','An accordion on Fridays'}, {'Бильярд','Billiards'}, {'Футбол по радио','Football on the radio'} }, 9 },
}
local S = { l = {} }
local M = {}
V.Serv = M
M.KIND = KIND
function M.list() return S.l end
-- is there a house of this kind in the town: it then shows up where people go out
function M.has(cid, k) for _, h in ipairs(S.l) do if h.c == cid and h.k == k then return true end end end
-- 0..3: how well an offer suits the town this month
local function taste(h, o) return (roll(h.c * 13 + h.k * 7, 861 + V.year * 12 + V.current(), 4) + o * (h.c % 2 == 0 and 1 or 3)) % 4 end
local function others(h) local n = 0; for _, x in ipairs(S.l) do if x ~= h and x.k == h.k and x.c ~= h.c then n = n + 1 end end; return n end
function M.cost(h) return round(KIND[h.k][2] * 0.6 * h.v) end
-- takings and costs of one week
function M.week(h, sure)
  local d, t = KIND[h.k], W.Cities()[h.c]
  local live = min(1.5, 0.55 + t.class * 0.17 + ((t.d and t.d.care or 5) - 5) * 0.03)
  local mode = V.Civic.econState(t).id
  if mode == 'decline' then live = live * 0.7 end
  if V.Past and V.Past.ruinLevel(h.c) > 20 then live = live * 0.45 end
  local like = ({ 0.6, 0.9, 1.15, 1.4 })[taste(h, h.o) + 1] * (1 - min(5, h.same or 0) * 0.07)
  local season = h.k == 7 and ({ 0.5, 0.5, 0.6, 0.8, 1, 1.1, 1.2, 1.5, 1.6, 1.2, 0.8, 0.5 })[V.current()] or 1
  local got = d[3] * 0.85 * (0.75 + h.v * 0.25) * live * like * season * (0.4 + h.r / 100) * (1 + min(4, others(h)) * 0.12) * (1 + Hero.craftLevel(V.person, d[7]) / 400)
  if not sure then got = got * (80 + dice(40)) / 100 end
  local out = d[3] * 0.7 * (0.8 + h.v * 0.2) + (h.m and 6 + d[3] * 0.1 or 0)
  if V.Block.has(h.c) then out = out * 0.85 end -- no rent within one's own walls
  return round(got), round(out)
end
-- far = a town where the chain opens by letter, with a manager from the first day
function M.open(k, far)
  local p, cid = V.person, far or W.S(V.hero); local d = KIND[k]; local t = W.Cities()[cid]
  if t.class < d[4] then V.err = L('Здесь слишком мало людей. Нужен город побольше.', 'Too few people here. A bigger town is needed.'); return false end
  for _, h in ipairs(S.l) do if h.c == cid and h.k == k then V.err = L('Такое у вас здесь уже есть.', 'You already have one here.'); return false end end
  if #S.l >= 30 then V.err = L('Тридцать заведений уже империя.', 'Thirty houses are an empire already.'); return false end
  if p.cash < d[2] then V.err = L('Не хватает ', 'You are short of ') .. V.dollars(d[2] - p.cash) .. '.'; return false end
  return App.tx(function()
    p.cash = p.cash - d[2]; S.l[#S.l + 1] = { k = k, c = cid, v = 1, r = 40, o = 1, same = 0, y = V.year, m = far and true or nil }
    V.log(L('Своё дело','Business'), T(d[1]) .. ', ' .. W.title(t) .. L(': двери открыты.', ': the doors are open.')); if V.Past then V.Past.add(T(d[1]) .. L(': своё дело в городе ', ': your own business in ') .. W.title(t) .. '.') end
    S.i = #S.l; return true
  end)
end
function M.stand(h) -- an evening behind one's own counter
  local p = V.person
  if W.S(V.hero) ~= h.c then V.err = L('Заведение в городе ', 'The house is in ') .. W.title(W.Cities()[h.c]) .. '.'; return false end
  if h.day == now() then V.err = L('Сегодня вы здесь уже были.', 'You have been here today.'); return false end
  if p.energy < 20 then V.err = L('Нет сил улыбаться.', 'No strength to smile.'); return false end
  if not Week.spend(120) then return false end
  return App.tx(function()
    h.day = now(); p.energy = p.energy - 12; h.r = min(100, h.r + 3)
    local b = 1; for o = 2, 4 do if taste(h, o) > taste(h, b) then b = o end end
    h.hint = { m = V.year * 12 + V.current(), o = b }
    V.err = L('Поговорили с людьми. В этом месяце все хотят одного: ', 'You talked to people. This month they all want one thing: ') .. V.lower(T(KIND[h.k][6][b])) .. '.'
    return true
  end)
end
local function cur() return S.l[S.who or 1] end
local function rep(n) local h = cur(); if h then h.r = clamp(h.r + n, 5, 100) end end
Scene.ext.hrep = function(_, v) rep(v); return L('Доброе имя заведения ', 'The good name of the house ') .. (v > 0 and '+' or '') .. v .. '.' end
Scene.add({
  sv_rat = { t = {'Гость с хвостом','A guest with a tail'}, x = {'Посреди зала сидит мышь и моет лапы. Публика делает вид, что это ваша идея.','A mouse sits in the middle of the room washing its paws. The public pretends it was your idea.'}, o = {
    { {'Дать ей имя и место','Give it a name and a place'}, { hrep = 6, mood = 8 }, {'Её зовут Клара. На неё приходят смотреть.','Her name is Clara. People come to see her.'} }, { {'Позвать кота · $3','Send for a cat · $3'}, { cash = -3, hrep = 3 }, {'Кот сел рядом с мышью. Теперь их двое.','The cat sat down by the mouse. Now there are two of them.'} } } },
  sv_debt = { t = {'В долг','On credit'}, x = {'Старый учитель третий месяц платит «завтра». Он записывает всё в тетрадь и ни разу не ошибся.','An old teacher has paid "tomorrow" for three months. He writes it all down and has never been wrong.'}, o = {
    { {'Порвать счёт','Tear up the bill'}, { hrep = 8, cash = -6, honor = 1 }, {'Наутро весь его бывший класс пришёл к вам. Класс 1890 года.','Next morning his whole old class came to you. The class of thirty years ago.'} }, { {'Попросить заплатить','Ask him to pay'}, { cash = 6, hrep = -5 }, {'Заплатил монетами, столбиком, без сдачи.','He paid in coins, in a neat pile, exactly.'} } } },
  sv_insp = { t = {'Проверка','An inspection'}, x = {'Инспектор провёл пальцем по полке, посмотрел на палец, потом на вас. Палец чистый. Инспектор расстроен.','The inspector ran a finger along the shelf, looked at the finger, then at you. The finger is clean. The inspector is upset.'}, o = {
    { {'Угостить за счёт заведения','Treat the inspector on the house'}, { hrep = 2, dirt = 2 }, {'В акте появилось слово «образцовое».','The word "exemplary" appeared in the report.'} }, { {'Ждать до конца','Wait till the end'}, { stress = 6, hrep = 5 }, {'Нашли одну неверную запятую в вывеске. Исправили при свидетелях.','One wrong comma was found on the sign. It was corrected before witnesses.'} } } },
  sv_star = { t = {'Знаменитость','A celebrity'}, x = {'Зашла известная певица, села в углу и попросила никого не пускать. У дверей уже сорок человек.','A famous singer came in, sat in the corner and asked to let nobody in. Forty people stand at the door.'}, o = {
    { {'Закрыть двери','Close the doors'}, { hrep = 10, mood = 6 }, {'Она расписалась на стене. Стену теперь не моют.','She signed the wall. The wall is no longer washed.'} }, { {'Пустить всех по доллару','Let them in for a dollar each'}, { cash = 40, hrep = -10 }, {'Она ушла через кухню и спела об этом песню.','She left through the kitchen and sang a song about it.'} } } },
  sv_flood = { t = {'Труба','The pipe'}, x = {'Прорвало трубу. Вода по щиколотку, посетители подняли ноги и продолжают.','A pipe burst. Water to the ankles, the guests lifted their feet and carry on.'}, o = {
    { {'Вызвать мастера · $12','Call a plumber · $12'}, { cash = -12, hrep = 3 }, {'Мастер починил и остался до закрытия.','The plumber fixed it and stayed till closing.'} }, { {'Чинить самому','Fix it yourself'}, { energy = -18, skl = 1, hrep = -2 }, {'Течь нашлась. Потом нашлась вторая.','The leak was found. Then a second one.'} } } },
  sv_rival = { t = {'Конкурент','A rival'}, x = {'Напротив открылось точно такое же заведение. Даже занавески те же. Хозяин машет вам рукой.','Exactly the same house opened across the street. Even the curtains match. The owner waves to you.'}, o = {
    { {'Помахать в ответ и стать лучше','Wave back and be better'}, { energy = -12, hrep = 7 }, {'Через месяц он пришёл к вам посетителем и остался доволен.','In a month he came to you as a guest and liked it.'} }, { {'Сбить цену','Cut the price'}, { cash = -15, hrep = 3 }, {'Он тоже. Город месяц жил прекрасно.','So did he. The town had a splendid month.'} } } },
  sv_wed = { t = {'Свадьба','A wedding'}, x = {'Просят принять свадьбу на сто человек. Завтра. Невеста уже выбрала, где плакать.','They ask you to host a wedding for a hundred. Tomorrow. The bride has chosen where to cry.'}, o = {
    { {'Взяться','Take it on'}, { cash = 32, energy = -25, hrep = 6 }, {'Плакали все, включая повара. Хвалили лук.','Everybody cried, the cook too. The onions were praised.'} }, { {'Отказать с поздравлением','Decline with good wishes'}, { hrep = -1, stress = -2 }, {'Открытку повесили на видное место.','They hung your card where all could see it.'} } } },
})
local KEYS = { 'sv_rat', 'sv_debt', 'sv_insp', 'sv_star', 'sv_flood', 'sv_rival', 'sv_wed' }
local function week(p, led)
  if not p.alive then return end
  local sum = 0
  for k = #S.l, 1, -1 do local h = S.l[k]
    local a, b = M.week(h); h.last = a - b; sum = sum + a - b
    h.same = (h.was == h.o) and min(5, (h.same or 0) + 0.5) or 0; h.was = h.o
    local fit = taste(h, h.o)
    h.r = clamp(h.r + ({ -2, 0, 1, 2 })[fit + 1], 5, (W.S(V.hero) == h.c or h.m) and 100 or max(45, h.r - 2))
    if h.m and h.r < 80 and dice(3) == 1 then local best = 1; for o = 2, 4 do if taste(h, o) > taste(h, best) then best = o end end; if dice(3) > 1 then h.o = best end end
  end
  if sum > 250 then sum = sum - round((sum - 250) * 0.35) end -- a chain pays a chain's tax
  S.sum = sum
  if sum >= 0 then p.cash = p.cash + sum; if led and sum > 0 then led.earned = (led.earned or 0) + sum end
  else
    local need = -sum
    if p.cash >= need then p.cash = p.cash - need
    else p.cash = 0; local w = 1; for k, h in ipairs(S.l) do if (h.last or 0) < (S.l[w].last or 0) then w = k end end
      local h = table.remove(S.l, w); local s = T(KIND[h.k][1]) .. ', ' .. W.title(W.Cities()[h.c]) .. L(': нечем платить, заведение закрылось.', ': nothing to pay with, the house has closed.'); V.log(L('Своё дело','Business'), s); if led then led.stopReason = s end end
  end
  if V.noEvents or Scene.q[1] or now() < (S.next or 0) then return end
  for k, h in ipairs(S.l) do if h.c == W.S(V.hero) and dice(4) == 1 then S.who = k; S.next = now() + 28; Scene.push(KEYS[dice(#KEYS)], { c = h.c }); return end end
end

-- the chain: every town of this country where the same house is still missing
local function drawFar()
  local p, net = V.person, S.net
  V.header(T(KIND[net][1]) .. L(': сеть', ': the chain'), L('филиалы по всей стране', 'branches all over the country'))
  V.btn(8, 76, 464, 50, L('Другое заведение сети', 'Another kind of house'), function() local n = {}; for _, x in ipairs(S.l) do n[x.k] = (n[x.k] or 0) + 1 end; for j = 1, #KIND do local k = (net + j - 1) % #KIND + 1; if (n[k] or 0) >= 2 then S.net = k; V.page = 1; return end end end)
  V.text(16, 136, L('Там сразу работает старший. Своих людей знает он.', 'A manager runs it from the first day.'), 448, 17)
  local list, land = {}, W.C(V.hero)
  for c, t in ipairs(W.Cities()) do if not t.ghost and t.country == land and t.class >= KIND[net][4] then local have; for _, x in ipairs(S.l) do if x.c == c and x.k == net then have = true end end; if not have then list[#list + 1] = c end end end
  local a, b = V.pager(628, #list, 7)
  if #list == 0 then V.wrap(L('В этой стране вы уже везде. Осталась заграница.', 'You are everywhere in this country. Abroad is left.'), 180, 444, 26) end
  for q = a, b do local c = list[q]; local t = W.Cities()[c]; local y = 166 + (q - a) * 64
    V.btn(8, y, 464, 58, W.title(t) .. ' · ' .. V.Civic.econState(t).tag .. ' · ' .. V.dollars(KIND[net][2]), function() V.confirm(L('Открыть филиал?', 'Open a branch?'), T(KIND[net][1]) .. ', ' .. W.title(t) .. '. ' .. V.dollars(KIND[net][2]) .. '.', function() M.open(net, c); S.i = nil end, L('Открыть', 'Open')) end) end
  V.bottom(function() S.far = nil end)
end
local function draw()
  if S.far and S.net then return drawFar() end
  local p, cid = V.person, W.S(V.hero); local t = cid and W.Cities()[cid]
  if t and t.ghost then cid = nil end
  V.header(L('Заведения', 'Houses for people'), L('рестораны, магазины, кино, офисы', 'restaurants, shops, cinemas, offices'))
  V.bold(16, 84, L('Итог недели: ', 'A week gives: ') .. V.dollars(S.sum or 0), 448, 20)
  V.text(16, 114, L('Каждый месяц город хочет своего. Спрашивайте.', 'Every month the town wants something else. Ask.'), 448, 18)
  V.tabs({ L('Мои','Mine'), L('Открыть','Open') })
  local h = S.i and S.l[S.i]
  if V.filter == 1 and h then
    local d = KIND[h.k]; local a, b = M.week(h, true)
    V.bold(16, 210, T(d[1]) .. ', ' .. W.title(W.Cities()[h.c]), 448, 21)
    V.bar(240, L('Доброе имя','Good name'), h.r, 100)
    V.text(16, 268, L('Ждём за неделю ', 'Expected this week ') .. V.dollars(a) .. L(', расходы ', ', costs ') .. V.dollars(b) .. (h.last and L(', прошлая ', ', last ') .. V.dollars(h.last) or ''), 448, 17)
    V.bold(16, 298, L('Что предложить людям:', 'What to offer people:'), 448, 18)
    for o = 1, 4 do local hint = h.hint and h.hint.m == V.year * 12 + V.current() and h.hint.o == o
      V.btn(8, 324 + (o - 1) * 52, 464, 47, (h.o == o and '● ' or '○ ') .. T(d[6][o]) .. (hint and L(' · этого хотят', ' · wanted now') or ''), function() App.tx(function() h.o = o; return true end) end) end
    V.btn(8, 536, 464, 50, L('Побыть с людьми · 2 ч', 'Spend time with people · 2 h'), function() M.stand(h) end)
    V.btn(8, 591, 228, 46, h.v >= 4 and L('Больше некуда', 'No room to grow') or L('Расширить · ', 'Expand · ') .. V.dollars(M.cost(h)), function()
      if h.v >= 4 then return end; if p.cash < M.cost(h) then V.err = L('Не хватает денег.', 'Not enough money.'); return end
      App.tx(function() p.cash = p.cash - M.cost(h); h.v = h.v + 1; return true end) end)
    V.btn(244, 591, 228, 46, h.m and L('Уволить старшего', 'Dismiss the manager') or L('Нанять старшего', 'Hire a manager'), function() App.tx(function() h.m = not h.m or nil; return true end) end)
    local sale = round(KIND[h.k][2] * (0.35 + h.v * 0.2) * (0.5 + h.r / 150))
    V.btn(8, 641, 464, 42, L('Продать · ', 'Sell · ') .. V.dollars(sale), function() V.confirm(L('Продать заведение?', 'Sell the house?'), T(d[1]) .. '. ' .. L('Дают ', 'They offer ') .. V.dollars(sale) .. '.', function() App.tx(function() p.cash = p.cash + sale; table.remove(S.l, S.i); S.i = nil; return true end) end, L('Продать', 'Sell')) end)
    V.bottom(function() S.i = nil end); return
  end
  if V.filter == 1 then
    if #S.l == 0 then V.wrap(L('Здесь зарабатывают на хорошем вечере. Каждый месяц город хочет своего: угадайте или спросите людей. Одинаковые заведения в разных городах помогают друг другу, и появляется сеть.', 'Here one earns by a good evening. Every month a town wants something else: guess, or ask people. The same houses in different towns help each other and make a chain.'), 220, 444, 26) end
    local n = {}; for _, x in ipairs(S.l) do n[x.k] = (n[x.k] or 0) + 1; if n[x.k] == 2 then S.net = S.net and n[S.net] and n[S.net] >= 2 and S.net or x.k end end
    local a, b = V.pager(628, #S.l, 6)
    if next(n) and S.net and (n[S.net] or 0) >= 2 then V.btn(8, 562, 464, 54, L('Сеть: открыть в другом городе', 'Chain: open in another town'), function() S.far = true; V.page = 1 end) end
    for k = a, b do local x = S.l[k]; local y = 208 + (k - a) * 58
      V.card(8, y, 464, 53, function() S.i = k end)
      V.bold(20, y + 5, T(KIND[x.k][1]) .. ', ' .. W.title(W.Cities()[x.c]), 440, 18); V.text(20, y + 29, L('имя ', 'name ') .. x.r .. L(' · неделя ', ' · week ') .. V.dollars(x.last or 0) .. (others(x) > 0 and L(' · сеть', ' · chain') or ''), 440, 16) end
  elseif not cid then V.wrap(L('Открывать надо там, где есть люди.', 'Open where there are people.'), 220, 444, 26)
  else
    local y, list = 208, {}
    for k, d in ipairs(KIND) do if V.year >= d[5] then list[#list + 1] = k end end
    local a, b = V.pager(628, #list, 6)
    for q = a, b do local k = list[q]; local d = KIND[k]; do
      V.btn(8, y, 464, 56, T(d[1]) .. ' · ' .. V.dollars(d[2]) .. (t.class < d[4] and L(' · нужен город больше', ' · needs a bigger town') or L(' · до ', ' · up to ') .. V.dollars(d[3]) .. L('/нед', '/wk')), function()
        if t.class < d[4] then M.open(k); return end
        V.confirm(L('Открыть: ', 'Open: ') .. T(d[1]) .. '?', W.title(t) .. '. ' .. L('Цена ', 'Price ') .. V.dollars(d[2]) .. L('. Без хозяина и старшего доброе имя тает.', '. Without the owner or a manager the good name melts.'), function() if M.open(k) then V.filter = 1 end end, L('Открыть', 'Open'))
      end); y = y + 62 end end
  end
  V.bottom(V.back)
end
App.reg('serv', {
  reset = function() S = { l = {} } end, week_end = week,
  extra = function() return S end, setExtra = function(x) S = x or {}; S.l = S.l or {} end,
  deal_cards = function(cards) cards[#cards + 1] = { #S.l > 0 and L('Заведения: ', 'Houses: ') .. #S.l .. L(' · неделя ', ' · week ') .. V.dollars(S.sum or 0) or L('Открыть ресторан, магазин, пекарню, кино', 'Open a café, a hotel, a cinema, a farm'), function() S.i, S.far = nil, nil; V.open('serv', #S.l > 0 and 1 or 2) end } end,
  screens = { serv = draw },
})
