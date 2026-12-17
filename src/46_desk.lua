-- 46_desk.lua: papers with something wrong in them (a document, a delivery note against the store, a forged stamp), the chemist's scales,
-- and the field seen from above
local V = App.V
local fl, min, max, round, clamp, abs = App.math.fl, App.math.min, App.math.max, App.math.round, App.math.clamp, App.math.abs
local L, H, Pen, Iso, Rules = V.L, V.Hands, V.Pen, V.Iso, V.Rules
local G, finish, act, dice = H.G, H.finish, H.act, V.Scene.dice
local function T(v) return L(v[1], v[2]) end

-- ---------------------------------------------------------------- 1. the mistake
-- { title, six lines, { number of a line, the same line gone wrong } ... }
local DOC = {
  { {'Акт о пожаре в бане','Report on a fire in the bath-house'}, { {'Загорелось в четверг, в девять вечера.','It caught fire on Thursday at nine in the evening.'}, {'Баня стояла у реки, воды хватало.','The bath-house stood by the river, there was water enough.'}, {'Тушили всю ночь, до рассвета.','It was fought all night, until dawn.'}, {'Сгорели полки, веники и крыша.','The benches, the brooms and the roof burned.'}, {'Печь кирпичная, уцелела.','The stove is of brick and survived.'}, {'Никто не пострадал: мылись накануне.','Nobody was hurt: they had washed the day before.'} },
    { 3, {'Потушили тем же вечером, к шести.','It was out the same evening, by six.'} }, { 4, {'Сгорели полки, веники и колодец с водой.','The benches, the brooms and the well of water burned.'} }, { 5, {'Печь деревянная, топилась каждый день.','The stove is of wood and was lit every day.'} } },
  { {'Юбиляр, заметка для газеты','A jubilee, a note for the paper'}, { {'Родился в 1890 году в семье мельника.','Born in 1890, a miller\'s child.'}, {'В семь лет пошёл в школу.','Went to school at seven.'}, {'В 1908 уехал учиться, ему было восемнадцать.','Left to study in 1908, aged eighteen.'}, {'В 1914 женился на учительнице.','Married a teacher in 1914.'}, {'В 1920 у них родилась дочь.','Their daughter was born in 1920.'}, {'В 1930 отметил сорокалетие.','Turned forty in 1930.'} },
    { 2, {'В семь лет окончил университет.','Took a university degree at seven.'} }, { 5, {'В 1920 их дочь вышла замуж.','Their daughter got married in 1920.'} }, { 6, {'В 1930 отметил столетие.','Turned a hundred in 1930.'} } },
  { {'Накладная на рыбу','Delivery note for fish'}, { {'Рыба свежая, поймана утром.','The fish is fresh, caught this morning.'}, {'Везли на льду, лёд не растаял.','Carried on ice, the ice did not melt.'}, {'Бочек двенадцать, все целы.','Twelve barrels, all sound.'}, {'Сверху щуки, снизу караси.','Pike on top, carp below.'}, {'Принял кладовщик Фомин, трезвый.','Received by Fomin the storekeeper, sober.'}, {'Запах приличный.','The smell is decent.'} },
    { 1, {'Рыба свежая, поймана прошлым летом.','The fish is fresh, caught last summer.'} }, { 2, {'Везли на льду, лёд кипел.','Carried on ice, the ice was boiling.'} }, { 3, {'Бочек двенадцать, целы все тринадцать.','Twelve barrels, all thirteen sound.'} } },
  { {'Протокол собрания о заборе','Minutes of the meeting about the fence'}, { {'Открыли в полдень, пришли девять человек.','Opened at noon, nine people came.'}, {'За новый забор: семь.','For the new fence: seven.'}, {'Против: двое, они живут у забора.','Against: two, they live by the fence.'}, {'Воздержавшихся нет.','Nobody abstained.'}, {'Красить решили в зелёный.','It was decided to paint it green.'}, {'Закрыли в час дня, все живы.','Closed at one in the afternoon, all alive.'} },
    { 2, {'За новый забор: пятнадцать.','For the new fence: fifteen.'} }, { 4, {'Воздержались все девять.','All nine abstained.'} }, { 6, {'Закрыли в тот же день, в десять утра.','Closed the same day, at ten in the morning.'} } },
  { {'Паспорт лошади','A horse\'s papers'}, { {'Кобыла, пять лет.','A mare, five years old.'}, {'Масть вороная, без пятен.','Black, without a spot.'}, {'Ног четыре, все подкованы.','Four legs, all shod.'}, {'В прошлом году принесла жеребёнка.','Had a foal last year.'}, {'Боится гусей и музыки.','Afraid of geese and music.'}, {'Возит молоко, дорогу знает сама.','Carries milk and knows the way herself.'} },
    { 2, {'Масть вороная, вся белая.','Black, white all over.'} }, { 3, {'Ног четыре, подкованы все шесть.','Four legs, all six shod.'} }, { 4, {'Двадцать лет назад возила почту.','Carried the mail twenty years ago.'} } },
  { {'Расписание парохода','Timetable of a steamer'}, { {'Отход в восемь утра.','Leaves at eight in the morning.'}, {'Первая стоянка в десять, полчаса.','First stop at ten, half an hour.'}, {'Вторая в полдень, обед.','Second at noon, dinner.'}, {'Третья в три часа дня.','Third at three in the afternoon.'}, {'Конечная в шесть вечера.','Last stop at six in the evening.'}, {'Ночью пароход спит у причала.','At night the steamer sleeps at the pier.'} },
    { 2, {'Первая стоянка в семь утра, полчаса.','First stop at seven in the morning, half an hour.'} }, { 4, {'Третья в одиннадцать утра.','Third at eleven in the morning.'} }, { 6, {'Ночью пароход стоит в лесу.','At night the steamer stands in a forest.'} } },
  { {'Рецепт щей для столовой','Cabbage soup for the canteen'}, { {'Нарезать капусту и лук.','Cut up cabbage and onion.'}, {'Залить водой, поставить на огонь.','Cover with water and put on the fire.'}, {'Когда закипит, посолить.','Add salt when it boils.'}, {'Варить час на малом огне.','Cook for an hour on a low fire.'}, {'Снять и дать постоять.','Take it off and let it stand.'}, {'Подать горячими, со сметаной.','Serve hot, with sour cream.'} },
    { 2, {'Залить водой, печь не топить.','Cover with water, do not light the stove.'} }, { 3, {'Когда замёрзнет, посолить.','Add salt when it freezes.'} }, { 6, {'Подать за час до варки.','Serve an hour before cooking.'} } },
  { {'Отчёт ночного сторожа','Report of the night watchman'}, { {'Заступил в десять вечера.','Came on at ten in the evening.'}, {'В полночь слышал сову, записал.','Heard an owl at midnight, wrote it down.'}, {'В два обошёл склад, замки целы.','Walked round the store at two, the locks are whole.'}, {'В четыре пил чай, один.','Drank tea at four, alone.'}, {'В шесть рассвело.','It grew light at six.'}, {'В семь утра сдал смену.','Went off at seven in the morning.'} },
    { 3, {'В два обошёл склад, не вставая со стула.','Walked round the store at two without leaving the chair.'} }, { 4, {'В четыре пил чай, один, втроём.','Drank tea at four, alone, the three of us.'} }, { 5, {'В три часа ночи село солнце.','The sun set at three in the night.'} } },
  { {'Завещание','A last will'}, { {'Я, Матвей Ильич, в здравом уме.','I, Matthew Ellis, of sound mind.'}, {'Дом оставляю старшей дочери.','I leave the house to my elder daughter.'}, {'Сад младшей: она его сажала.','The garden to the younger: she planted it.'}, {'Часы внуку, они ещё идут.','The watch to my grandson, it still goes.'}, {'Собаку никому: она решит сама.','The dog to nobody: she will decide herself.'}, {'Подписал при двух свидетелях.','Signed before two witnesses.'} },
    { 1, {'Я, покойный Матвей Ильич, пишу сам.','I, the late Matthew Ellis, write this myself.'} }, { 3, {'Сад младшей: её у меня нет и не было.','The garden to the younger: I never had one.'} }, { 6, {'Подписал при двух свидетелях, в одиночестве.','Signed before two witnesses, all alone.'} } },
  { {'Заявка на изобретение','An application for a patent'}, { {'Велосипед для двоих.','A bicycle for two.'}, {'Колёс два, сёдел тоже два.','Two wheels, and two saddles.'}, {'Передний рулит, задний крутит.','The front one steers, the back one pedals.'}, {'Тормоз один, но хороший.','One brake, but a good one.'}, {'Проверен на горке с соседом.','Tested on a hill with a neighbour.'}, {'Сосед здоров и просит ещё.','The neighbour is well and asks for more.'} },
    { 2, {'Колёс два, одно из них третье.','Two wheels, one of them the third.'} }, { 4, {'Тормоза нет, работает отлично.','No brake, it works perfectly.'} }, { 5, {'Ещё не построен, ездит второй год.','Not built yet, on the road for two years.'} } },
}
H.DOC = DOC
local GOODS = { {'Бочонки','Kegs'}, {'Ящики','Crates'}, {'Мешки','Sacks'}, {'Бутыли','Bottles'}, {'Часы','Clocks'}, {'Шляпы','Hats'} }
G.ledger = { name = {'Найти ошибку','Find the mistake'}, at = { 440, 67 } }
Rules.add('ledger', G.ledger.name,
  {'Найти, что не так, на каждом из трёх столов.','Find what is wrong at each of three desks.'},
  {'Документ: одна строка спорит с остальными или со здравым смыслом. Склад: сосчитайте вещи на полках, в накладной одна строка врёт. Марки: пять одинаковых и одна подделка. Нажмите на то, что не так.','A document: one line argues with the rest or with common sense. A store: count the things on the shelves, one line of the note lies. Stamps: five are alike and one is forged. Tap what is wrong.'},
  {'Один промах простят, второй нет.','One miss is forgiven, the second is not.'})
local function sheet(c)
  local k = c.kind[c.i]
  c.tip = nil
  if k == 1 then
    local d; repeat d = dice(#DOC) until d ~= c.last; c.last = d
    local w = 2 + dice(#DOC[d] - 2); c.doc, c.wr, c.bad = d, w, DOC[d][w][1]
  elseif k == 2 then
    c.num, c.put = {}, {}
    local pool = {}
    for q = 1, 6 do local n = 1 + dice(c.lv == 1 and 3 or 4); c.num[q] = n; for _ = 1, n do pool[#pool + 1] = q end end
    while #pool > 24 do for i = #pool, 1, -1 do local q = pool[i]; if c.num[q] > 1 then c.num[q] = c.num[q] - 1; table.remove(pool, i); break end end end -- every kind keeps one copy
    if c.lv == 1 then c.put = pool else while #pool > 0 do c.put[#c.put + 1] = table.remove(pool, dice(#pool)) end end
    c.bad = dice(6); c.off = c.num[c.bad] <= 1 and 1 or dice(2) == 1 and 1 or -1
  else c.pic, c.dif, c.bad = dice(2), dice(5), dice(6) end
end
function G.ledger.new(c, lv)
  local a = { 1, 2, 3 }; c.kind = {}
  for k = 1, 3 do c.kind[k] = table.remove(a, dice(#a)) end
  c.lv, c.i, c.miss, c.z = lv, 1, 0, c.z; sheet(c)
end
local function answer(c, k)
  return act(function()
    if k == c.bad then
      c.i = c.i + 1
      if c.i > 3 then c.i = 3; finish(c.miss == 0 and 3 or 2, L('Все ошибки найдены. Одна была такая старая, что её хотели оставить.', 'All the mistakes are found. One was so old that they wanted to keep it.')) else V.err = L('Нашли. Следующий стол.', 'Found. On to the next desk.'); sheet(c) end
    else c.miss = c.miss + 1; V.err = L('Здесь всё верно.', 'Nothing is wrong here.'); if c.miss >= 2 then finish(c.i > 1 and 1 or 0, L('Вы исправили верное. Теперь ошибок две.', 'You corrected what was right. Now there are two mistakes.')) end end
  end)
end
-- one thing on a shelf, about 38 wide
local function good(k, x, g)
  if k == 1 then Pen.path({ x - 13, g - 9, x + 13, g - 9 }); Pen.path({ x - 13, g - 25, x + 13, g - 25 }); Pen.shape({ x - 10, g, x - 14, g - 10, x - 14, g - 24, x - 10, g - 34, x + 10, g - 34, x + 14, g - 24, x + 14, g - 10, x + 10, g }, 3)
  elseif k == 2 then Pen.path({ x - 15, g - 15, x + 15, g - 15 }); Pen.path({ x - 15, g - 2, x + 15, g - 28 }); Pen.box(x - 16, g - 30, 32, 30)
  elseif k == 3 then Pen.shape({ x - 5, g - 27, x - 9, g - 35, x, g - 31, x + 9, g - 35, x + 5, g - 27 }, 2); Pen.path({ x - 6, g - 26, x + 6, g - 26 }); Pen.shape({ x - 15, g, x - 16, g - 14, x - 5, g - 27, x + 5, g - 27, x + 16, g - 14, x + 15, g }, 4, 1)
  elseif k == 4 then Pen.solid(x - 3, g - 39, 6, 5); Pen.box(x - 6, g - 17, 12, 10); Pen.shape({ x - 10, g, x - 11, g - 20, x - 4, g - 27, x - 4, g - 35, x + 4, g - 35, x + 4, g - 27, x + 11, g - 20, x + 10, g }, 3)
  elseif k == 5 then Pen.path({ x, g - 18, x, g - 26, x, g - 18, x + 6, g - 16 }); Pen.ball(x, g - 18, 12, 2); Pen.ball(x - 8, g - 33, 4); Pen.ball(x + 8, g - 33, 4); Pen.ball(x, g - 18, 15, 3); Pen.shape({ x - 12, g, x - 8, g - 7, x + 8, g - 7, x + 12, g }, 1)
  else Pen.solid(x - 10, g - 12, 20, 4); Pen.shape({ x - 10, g - 4, x - 9, g - 25, x + 9, g - 25, x + 10, g - 4 }, 3); Pen.ball(x, g - 4, 18, 2, 4) end
end
-- a stamp: bad = which detail differs (nil: the true one)
local function stamp(x, y, w, h, pic, bad)
  local g = y + h - 22; local m = x + w / 2
  if pic == 1 then -- a steamer
    local X = m - 4
    if bad ~= 1 then Pen.path({ X - 50, g - 26, X - 50, g - 52, X - 34, g - 46, X - 50, g - 41 }) else Pen.path({ X - 50, g - 26, X - 50, g - 52 }) end
    for k = 0, bad == 2 and 2 or 3 do Pen.ball(X - 30 + k * 18, g - 10, 4, 2) end
    Pen.shape({ X - 60, g - 22, X + 58, g - 22, X + 46, g, X - 46, g }, 4)
    Pen.solid(X - 4, g - 56, 14, 5); if bad == 3 then Pen.solid(X + 18, g - 52, 12, 5); Pen.box(X + 18, g - 52, 12, 18) end
    Pen.box(X - 4, g - 56, 14, 22)
    Pen.lines(X - 30, g - 34, 62, 12, 4); Pen.box(X - 32, g - 34, 66, 12)
    local s = bad == 4 and -1 or 1
    for k = 0, 2 do Pen.ball(X + 4 + s * (8 + k * 16), g - 64 - k * 4, 6 + k * 2, 2, 5 + k) end
    for k = 0, bad == 5 and 1 or 2 do local p = {}; for q = 0, 14 do p[#p + 1] = x + 14 + q * (w - 28) / 14; p[#p + 1] = g + 4 + k * 5 + (q % 2) * 3 end; Pen.path(p) end
  else -- a house on a hill under the sun
    local X = m + 10
    if bad ~= 1 then Pen.box(X + 12, g - 60, 8, 16) end
    Pen.shape({ X - 34, g - 38, X, g - 62, X + 34, g - 38 }, 4)
    for k = 0, bad == 2 and 1 or 2 do Pen.solid(X - 22 + k * 17, g - 30, 9, 12) end
    Pen.box(X - 28, g - 38, 56, 34)
    Pen.path({ m - 60, g - 4, m - 60, g - 18 }); if bad == 3 then Pen.shape({ m - 74, g - 16, m - 60, g - 48, m - 46, g - 16 }, 3) else Pen.ball(m - 60, g - 30, 15, 3) end
    Pen.shape(Pen.soft({ x + 8, y + h - 12, x + 30, g - 6, m, g - 10, x + w - 30, g - 4, x + w - 8, y + h - 12 }), 2)
    local a, b = x + w - 36, y + 30
    Pen.ball(a, b, 8, 2); for k = 0, bad == 4 and 6 or 7 do local e = k * math.pi / 4; Pen.path({ a + math.cos(e) * 12, b + math.sin(e) * 12, a + math.cos(e) * 19, b + math.sin(e) * 19 }) end
    for k = 0, bad == 5 and 0 or 1 do local u, v = x + 30 + k * 26, y + 26 + k * 10; Pen.path({ u - 8, v - 4, u - 4, v - 7, u, v, u + 4, v - 7, u + 8, v - 4 }) end
  end
  Pen.path({ x + 7, y + 7, x + w - 7, y + 7, x + w - 7, y + h - 7, x + 7, y + h - 7, x + 7, y + 7 })
  local p = {}; local function bite(x1, y1, x2, y2, n) for k = 0, n - 1 do for q = 0, 1 do local t = (k + q / 2) / n; local o = q == 0 and 0 or 3; p[#p + 1] = x1 + (x2 - x1) * t + (y1 == y2 and 0 or (x1 > m and -o or o)); p[#p + 1] = y1 + (y2 - y1) * t + (x1 == x2 and 0 or (y1 > y + h / 2 and -o or o)) end end end
  bite(x, y, x + w, y, 18); bite(x + w, y, x + w, y + h, 11); Pen.path(p); local e = { p[#p - 1], p[#p] }; p = {}
  bite(x + w, y + h, x, y + h, 18); bite(x, y + h, x, y, 11); p[#p + 1] = x; p[#p + 1] = y; Pen.path(p)
end
function G.ledger.draw(c, y)
  local k = c.kind[c.i]
  V.text(16, y - 4, L('Стол ', 'Desk ') .. c.i .. L(' из 3 · промахов ', ' of 3 · misses ') .. c.miss .. L(' из 2', ' of 2'), 410, 19)
  local o = V.oy
  if k == 1 then
    local d = DOC[c.doc]; V.oy = 0
    Pen.show('desk', 8, 122, 471, 640, function() -- a sheet with a turned corner, a clip and a stamp
      Pen.shape({ 36, 118, 36, 142, 44, 146, 50, 140, 50, 124 }, 2)
      Pen.shape({ 440, 126, 440, 158, 468, 158 }, 4); Pen.shape({ 12, 126, 440, 126, 468, 158, 468, 636, 12, 636 }, 2)
    end)
    V.bold(60, 134, T(d[1]), 370, 23); V.line(28, 172, 452, 172)
    for q = 1, 6 do local yy = 176 + (q - 1) * 75
      V.text(26, yy + 12, q .. '.', 30, 20); V.wrapAt(T(q == c.bad and d[c.wr][2] or d[2][q]), 60, yy + 12, 392, 26, 2)
      if q < 6 then V.line(28, yy + 74, 452, yy + 74) end
      V.hit(12, yy, 456, 74, answer(c, q), 'line')
    end
  elseif k == 2 then
    V.text(16, y + 18, L('Сверьте полки с накладной.', 'Check the shelves against the note.'), 410, 18)
    V.oy = 0
    local key = 'store'; for _, v in ipairs(c.put) do key = key .. v end
    Pen.show(key, 8, 134, 471, 400, function()
      for r = 0, 2 do local g = 208 + r * 84
        for q = 1, 8 do local v = c.put[r * 8 + q]; if v then good(v, 54 + (q - 1) * 53, g) end end
        Pen.lines(20, g, 440, 7, 3); Pen.box(20, g, 440, 7)
      end
      for e = 0, 1 do Pen.box(12 + e * 446, 140, 10, 256) end
      Pen.slope(22, 142, 436, 250, 34)
    end)
    for q = 1, 6 do local x, z = 8 + (q - 1) % 2 * 236, 412 + fl((q - 1) / 2) * 76
      V.box(x, z, 228, 70); V.text(x + 12, z + 24, T(GOODS[q]), 130, 21); V.bold(x + 150, z + 18, tostring(c.num[q] + (q == c.bad and c.off or 0)), 66, 30, true)
      V.hit(x, z, 228, 70, answer(c, q), 'line')
    end
  else
    V.text(16, y + 18, L('Пять настоящих и одна подделка. Какая?', 'Five are real and one is forged. Which?'), 410, 18)
    V.oy = 0
    Pen.show('stamps' .. c.pic .. c.dif .. c.bad, 4, 136, 475, 620, function() for q = 1, 6 do stamp(12 + (q - 1) % 2 * 232, 142 + fl((q - 1) / 2) * 160, 222, 146, c.pic, q == c.bad and c.dif or nil) end end)
    for q = 1, 6 do V.hit(12 + (q - 1) % 2 * 232, 142 + fl((q - 1) / 2) * 160, 222, 146, answer(c, q), 'line') end
  end
  V.oy = o
end

-- ---------------------------------------------------------------- 2. the chemist's scales: a box of weights on either side
G.scale.at = { 440, 67 }
Rules.add('scale', G.scale.name, {'Отмерить нужный вес порошка, три раза.','Weigh out the right amount of powder, three times.'},
  {'Порошок лежит на левой чаше. Внизу две коробки гирь: из левой гиря ложится к порошку и помогает ему, из правой встаёт напротив. Нажмите на гирю ещё раз, и она вернётся в коробку.','The powder lies on the left pan. Below are two boxes of weights: from the left one a weight goes beside the powder and adds to it, from the right one it goes opposite. Tap a weight again to put it back.'},
  {'Весы замерли ровно: всыпайте. Чем дальше от рецепта, тем хуже лекарство.','The scales stand level: pour. The further from the prescription, the worse the medicine.'})
local WW, WH = { 22, 27, 33, 40 }, { 24, 31, 39, 48 }
local function weight(x, g, k, s)
  local w, h = WW[k] * s / 2, WH[k] * s; local n = w * 0.4
  Pen.box(x - w * 0.62, g - h * 0.5, w * 1.24, h * 0.36) -- the plate with the number
  Pen.shape({ x - w, g, x - w, g - h * 0.58, x - n, g - h * 0.68, x - n * 0.7, g - h * 0.8, x + n * 0.7, g - h * 0.8, x + n, g - h * 0.68, x + w, g - h * 0.58, x + w, g }, 1)
  Pen.ball(x, g - h * 0.9, n, 1, h * 0.12)
end
function G.scale.draw(c, y)
  if not c.l then c.l, c.r = {}, {}; for k = 1, #c.w do c.l[k], c.r[k] = c.at and c.at[k] == -1 or false, c.at and c.at[k] == 1 or false end; c.at = nil end
  local need, sum = c.need[c.i], 0
  for k, w in ipairs(c.w) do sum = sum + (c.r[k] and w or 0) - (c.l[k] and w or 0) end
  V.bold(16, y - 6, L('Порошок ', 'Powder ') .. c.i .. L(' из 3: ', ' of 3: ') .. T(H.DRUG[c.drug[c.i]]) .. ', ' .. need .. L(' г', ' g'), 410, 22)
  local d = sum - need; local tilt = d == 0 and 0 or clamp(d * 2, -24, 24); if d ~= 0 and abs(tilt) < 6 then tilt = d > 0 and 6 or -6 end
  local o = V.oy; V.oy = 0
  local key, spots = 'scale' .. tilt .. ':' .. need, {}
  local function pan(s) return s < 0 and 112 or 368, 298 + s * tilt end
  for s = -1, 1, 2 do
    local x, g = pan(s); local set = s < 0 and c.l or c.r; local at = x - (s < 0 and 26 or 74)
    for k = 1, #c.w do if set[k] then key = key .. (s < 0 and 'l' or 'r') .. k; spots[#spots + 1] = { at + WW[k] / 2, g, k }; at = at + WW[k] + 3 end end
  end
  Pen.show(key, 8, 122, 471, 432, function()
    for _, t in ipairs(spots) do weight(t[1], t[2], t[3], 1) end
    do local x, g = pan(-1); local h = 14 + min(need, 40) * 0.5; for q = 0, 6 do Pen.path({ x - 72 + q * 6, g - 3 - q % 3 * 3, x - 71 + q * 6, g - 3 - q % 3 * 3 }) end; Pen.shape(Pen.soft({ x - 80, g, x - 62, g - h * 0.7, x - 54, g - h, x - 46, g - h * 0.8, x - 30, g }), 2) end
    for s = -1, 1, 2 do local x, g = pan(s)
      Pen.shape({ x - 88, g, x + 88, g, x + 88, g + 4, x - 88, g + 4 }, 2)
      Pen.shape(Pen.soft({ x - 84, g + 4, x + 84, g + 4, x + 50, g + 24, x - 50, g + 24 }), 3)
      Pen.ball(x, g + 25, 5)
    end
    -- the needle and its arc
    Pen.path({ 240, 168, 240 - tilt * 1.1, 246 }); Pen.ball(240, 168, 9, 2); Pen.ball(240, 168, 14, 3)
    for q = -4, 4 do local e = q * 0.1; Pen.path({ 240 + math.sin(e) * 82, 168 + math.cos(e) * 82, 240 + math.sin(e) * (q == 0 and 98 or 91), 168 + math.cos(e) * (q == 0 and 98 or 91) }) end
    -- the beam with its hooks, then the chains
    for s = -1, 1, 2 do local x, g = pan(s); local by = 168 + s * tilt
      Pen.ball(x, by, 6, 2)
      Pen.shape({ 240, 160, 240 + s * 60, 160 + s * tilt * 0.45, x, by - 4, x, by + 4, 240 + s * 60, 174 + s * tilt * 0.45, 240, 178 }, 3)
      for q = -1, 1 do local ex = x + q * 80; local n = 10; for e = 0, n - 1, 2 do Pen.path({ x + (ex - x) * e / n, by + 6 + (g - by - 6) * e / n, x + (ex - x) * (e + 1.2) / n, by + 6 + (g - by - 6) * (e + 1.2) / n }) end end
    end
    -- the pillar and the box it stands on
    Pen.ball(240, 148, 7); Pen.shape({ 234, 160, 246, 160, 249, 372, 231, 372 }, 3); Pen.box(224, 366, 32, 8); Pen.box(216, 374, 48, 8)
    Pen.ball(240, 402, 4); Pen.box(196, 390, 88, 24); Pen.lines(168, 382, 144, 40, 4); Pen.box(166, 382, 148, 40)
    -- a mortar on one side, bottles on the other
    Pen.limb(66, 352, 4, 88, 388, 6, 2); Pen.shape({ 42, 378, 98, 378, 90, 414, 98, 422, 42, 422, 50, 414 }, 3)
    for q = 0, 2 do local x = 366 + q * 34; Pen.solid(x - 5, 360 + q % 2 * 8, 10, 6); Pen.box(x - 9, 392, 18, 14); Pen.shape({ x - 13, 422, x - 13, 382 + q % 2 * 6, x - 5, 374 + q % 2 * 6, x - 5, 366 + q % 2 * 8, x + 5, 366 + q % 2 * 8, x + 5, 374 + q % 2 * 6, x + 13, 382 + q % 2 * 6, x + 13, 422 }, q == 1 and 4 or 3) end
    Pen.lines(8, 422, 463, 8, 3); Pen.path({ 8, 422, 471, 422 })
  end)
  for _, t in ipairs(spots) do local k = t[3]; V.bold(t[1] - 20, t[2] - WH[k] * 0.32 - 8, tostring(c.w[k]), 40, k == 1 and 12 or 14, true) end
  V.text(8, 436, d == 0 and L('Весы замерли ровно.', 'The scales stand level.') or d < 0 and L('Левая чаша тяжелее.', 'The left pan is heavier.') or L('Правая чаша тяжелее.', 'The right pan is heavier.'), 464, 19, true)
  local n = #c.w; local cw = fl(224 / n)
  Pen.show('weights' .. n, 8, 486, 471, 560, function() for s = 0, 1 do for k = 1, n do weight(8 + s * 236 + (k - 0.5) * cw, 552, k, 1.15) end end end)
  for s = 0, 1 do local set = s == 0 and c.l or c.r; local x0 = 8 + s * 236
    V.text(x0, 462, s == 0 and L('К порошку', 'Beside the powder') or L('Напротив', 'Opposite'), 228, 17, true)
    for k, w in ipairs(c.w) do local x = x0 + (k - 1) * cw + 2
      if set[k] then V.cut(x, 486, cw - 4, 70); V.text(x, 512, L('на чаше', 'on pan'), cw - 4, 13, true) end
      V.box(x, 484, cw - 4, 108); V.bold(x, 562, w .. L(' г', ' g'), cw - 4, 19, true)
      V.hit(x, 484, cw - 4, 108, act(function() set[k] = not set[k] end), (s == 0 and 'left ' or 'right ') .. k)
    end
  end
  V.btn(8, 604, 464, 62, L('Всыпать в ступку', 'Pour it into the mortar'), act(function()
    c.miss = c.miss + abs(d); c.i = c.i + 1; for k = 1, n do c.l[k], c.r[k] = false, false end
    if c.i > 3 then
      c.i = 3
      if c.miss == 0 then finish(3, L('Порошок вышел белый, ровный и горький ровно настолько, насколько написано.', 'The powder came out white, even and exactly as bitter as prescribed.'))
      elseif c.miss <= 2 then finish(2, L('Чуть-чуть не по рецепту. Больной выздоровел чуть-чуть позже.', 'A touch off the recipe. The patient got well a touch later.'))
      elseif c.miss <= 7 then finish(1, L('Пришлось назвать это «укрепляющим».', 'You had to call it "a tonic".'))
      else finish(0, L('Порошок вспыхнул в ступке. Бровей нет, зато больной не успел его выпить.', 'The powder flared up in the mortar. No eyebrows, but the patient had no time to drink it.')) end
    end
  end))
  V.oy = o
end

-- ---------------------------------------------------------------- 3. in one pass: a field or a block of houses seen from above
Rules.add('field', G.field.name,
  {'Пройти все свободные клетки, ни на одну не ступив дважды.','Cover every free square without stepping on any of them twice.'},
  {'Ромбами показано, куда можно шагнуть. Кончить надо на клетке с флажком: на неё ступают последним шагом. Деревья, пруд и дома обходят, они бывают и посреди поля. Нажатие на предыдущую клетку возвращает на шаг.','Diamonds show where you may step. You must finish on the square with the flag: it takes the last step only. Trees, ponds and houses are passed by, and some stand in the middle. Tapping the previous square takes a step back.'},
  {'Прошли всё и встали на флажок: готово. До двух шагов назад блестяще. Зашли в тупик: вернитесь или оставьте так.','Everything covered, ending on the flag: done. Up to two steps back is brilliant. At a dead end go back, or leave it at that.'})
local HX, HY = 46, 32
function G.field.draw(c, y)
  local farm = V.Jobs.current and V.Jobs.current.craftId == 8 or c.gig ~= nil
  V.text(16, y - 4, L('Пройдено ', 'Covered ') .. #c.p .. L(' из ', ' of ') .. c.all .. L(' · шагов назад ', ' · steps back ') .. c.back, 410, 18)
  local X0, Y0 = 240 + (c.h - c.w) * fl(HX / 2), 176
  local step = {}; for k, i in ipairs(c.p) do step[i] = k end
  local here = c.p[#c.p]
  local key = (farm and 'f' or 's') .. c.w .. c.h .. c.best[1] .. c.best[#c.best] .. ':' .. table.concat(c.p, '.')
  local function xy(i) return (i - 1) % c.w, fl((i - 1) / c.w) end
  Pen.show(key, 4, 116, 475, 520, function()
    local all = {}; for i = 1, c.w * c.h do all[i] = i end
    table.sort(all, function(a, b) local u, v = xy(a); local s, t = xy(b); if u + v ~= s + t then return u + v > s + t end; return a > b end)
    for _, i in ipairs(all) do
      local u, v = xy(i); local x, g = Iso.P(u + 0.5, v + 0.5, 0); local r = (u * 7 + v * 13 + c.best[1]) % 11
      if i == here then Pen.man(x, g + 8, 56, { coat = 1, hat = farm and 'bowler' or 'cap', legs = 2 })
      elseif i == c.best[#c.best] then Pen.solid(x - 2, g - 46, 4, 46); Pen.shape({ x + 2, g - 46, x + 30, g - 38, x + 2, g - 30, x + 2, g - 46 }, 3); Pen.solid(x + 2, g - 44, 20, 10) -- the end of the way: a flag
      elseif c.free[i] == 1 and not step[i] then
        if farm then for a = 1, 0, -1 do for b = 1, 0, -1 do local s, t = Iso.P(u + 0.3 + a * 0.4, v + 0.3 + b * 0.4, 0); Pen.wheat(s, t + 4) end end -- four sheaves: the squares stay readable
        else Pen.path({ x - 4, g - 23, x + 4, g - 23 }); Pen.shape({ x - 8, g - 14, x - 8, g - 27, x - 4, g - 31, x + 4, g - 31, x + 8, g - 27, x + 8, g - 14 }, 3); Pen.solid(x - 1, g - 14, 3, 14) end
      elseif c.free[i] == 0 then
        if not farm and r % 4 ~= 3 then
          local z = 24 + r % 3 * 9
          if r % 2 == 0 then Iso.gable(u + 0.14, v + 0.14, u + 0.86, v + 0.86, z, 18, r % 4 == 0 and 'v' or 'u') else Iso.hip(u + 0.14, v + 0.14, u + 0.86, v + 0.86, z, 16) end
          Iso.walls(u + 0.14, v + 0.14, u + 0.86, v + 0.86, 0, z, { nl = 3, nr = 0, fl = z > 30 and 2 or 1, w = 3, dark = 3 })
        elseif r % 3 == 0 then
          for q = 0, 2 do local s, t = Iso.P(u + 0.2 + q * 0.1, v + 0.86 - q * 0.04, 0); Pen.path({ s - 2, t, s - 3, t - 10, s, t, s + 2, t - 12 }) end
          Pen.water(x, g, HX * 0.62, HY * 0.6)
        else for _, q in ipairs({ { 0.66, 0.66, 40 }, { 0.75, 0.28, 34 }, { 0.28, 0.72, 36 }, { 0.3, 0.3, 42 } }) do Iso.tree(u + q[1], v + q[2], q[3] + r % 3 * 3, (r + q[3]) % 4 ~= 0) end end
      end
    end
    -- what stays behind: furrows that turn with the way, or a trodden pavement
    for k, i in ipairs(c.p) do
      local u, v = xy(i); u, v = u + 0.5, v + 0.5
      local a, b = c.p[k - 1], c.p[k + 1]; local du, dv, eu, ev
      if a then local s, t = xy(a); du, dv = u - 0.5 - s, v - 0.5 - t end
      if b then local s, t = xy(b); eu, ev = s - u + 0.5, t - v + 0.5 end
      if not du then du, dv = eu or 1, ev or 0 end; if not eu then eu, ev = du, dv end
      for q = -2, 2 do if farm or abs(q) == 2 then
        local t = q * (farm and 0.18 or 0.12); local n1, m1, n2, m2 = -dv * t, du * t, -ev * t, eu * t
        local turn = du ~= eu or dv ~= ev
        Iso.line({ u + n1 - du * (a and 0.5 or 0.1), v + m1 - dv * (a and 0.5 or 0.1), 0, u + n1 + (turn and n2 or 0), v + m1 + (turn and m2 or 0), 0, u + n2 + eu * (b and 0.5 or 0.1), v + m2 + ev * (b and 0.5 or 0.1), 0 })
      end end
      if not farm then Iso.line({ u - 0.08, v, 0, u + 0.08, v, 0 }) end
    end
    for k = 0, c.w do for q = 0, c.h * 3 - 1 do Iso.line({ k, q / 3 + 0.08, 0, k, q / 3 + 0.25, 0 }) end end
    for k = 0, c.h do for q = 0, c.w * 3 - 1 do Iso.line({ q / 3 + 0.08, k, 0, q / 3 + 0.25, k, 0 }) end end
    Iso.line({ 0, c.h, 0, 0, 0, 0, c.w, 0, 0 })
    Iso.walls(0, 0, c.w, c.h, -14, 0, { dark = 3 })
  end, { HX, HY, X0, Y0 })
  local o = V.oy; V.oy = 0
  local function go(i) return act(function() H.pass(c, i, step, farm) end) end
  -- the whole board takes a tap and finds the square by its slanting sides; the small ones name the squares
  V.hit(X0 - c.h * HX, Y0, (c.w + c.h) * HX, (c.w + c.h) * HY, function(x, z)
    if not x then return end
    local p, q = (x - X0) / HX, (z - Y0) / HY; local a, b = fl((p + q) / 2), fl((q - p) / 2)
    if a >= 0 and a < c.w and b >= 0 and b < c.h and c.free[1 + a + b * c.w] == 1 then go(1 + a + b * c.w)() end
  end, 'board')
  for i = 1, c.w * c.h do if c.free[i] == 1 then
    local u, v = xy(i); local x, z = X0 + (u - v) * HX, Y0 + (u + v + 1) * HY
    V.hit(x - fl(HX / 2), z - HY / 2, HX, HY, go(i), 'cell')
    local a, b = xy(here); if not step[i] and abs(a - u) + abs(b - v) == 1 then for q = 0, 2 do V.g:polyline({ x - 34 + q, z, x, z - 24 + q, x + 34 - q, z, x, z + 24 - q, x - 34 + q, z }) end; V.g:polyline({ x - 24, z, x, z - 17, x + 24, z, x, z + 17, x - 24, z }) end
  end end
  V.oy = o
  V.btn(8, 560, 464, 60, L('Оставить так', 'Leave it at that'), act(function() finish(c.all - #c.p <= 2 and 1 or 0, L('Осталось клеток: ', 'Squares left: ') .. c.all - #c.p .. '. ' .. L('Завтра скажут, что это задумано.', 'Tomorrow they will say it was meant so.')) end))
end

-- ---------------------------------------------------------------- 4. loading: everything in the yard must go in so many trips
G.load.at = { 440, 67 }
Rules.add('load', G.load.name, {'Увезти все ящики за указанное число рейсов.','Take all the crates away in the given number of trips.'},
  {'Нажмите на ящик, и он встанет на прицеп. Нажмите на него на прицепе, и он вернётся во двор. Больше предела прицеп не берёт, поэтому подбирайте ящики так, чтобы в каждом рейсе почти не оставалось места.','Tap a crate and it goes onto the trailer. Tap it on the trailer and it comes back to the yard. The trailer takes no more than its limit, so choose the crates to leave hardly any room on each trip.'},
  {'Уложились в рейсы: блестяще. Понадобился лишний рейс: две звезды, а в простой погрузке одна. Что осталось после него, увезут другие.','All gone in time: splendid. One trip more: two stars, one in an easy load. What is left after that somebody else will take.'})
function G.load.new(c, lv)
  c.trips, c.trip, c.w, c.on, c.lv = lv == 1 and 2 or 3, 1, {}, {}, lv
  c.cap = 70 + dice(6) * 5; local slack = ({ 4, 2, 1 })[lv] or 2
  local all = {}
  for _ = 1, c.trips do
    local n = 2 + dice(2); local left = c.cap - dice(slack) + 1
    for k = n, 2, -1 do local a = max(8, min(left - 8 * (k - 1), round(left / k * (60 + dice(80)) / 100))); all[#all + 1] = a; left = left - a end
    all[#all + 1] = left
  end
  while #all > 0 do c.w[#c.w + 1] = table.remove(all, dice(#all)); c.on[#c.w] = 0 end -- 0 in the yard, 1 on the cart, 2 gone
end
local function crate(x, g, s)
  local m = s / 2; local e = max(4, round(s * 0.12))
  Pen.box(x - s * 0.3, g - s * 0.66, s * 0.6, s * 0.32)
  Pen.path({ x - m + e, g - e, x + m - e, g - s + e }); Pen.path({ x - m + e + 5, g - e, x + m - e, g - s + e + 5 })
  for k = 1, 3 do Pen.path({ x - m + e + (s - 2 * e) * k / 4, g - e, x - m + e + (s - 2 * e) * k / 4, g - s + e }) end
  Pen.path({ x - m + e, g - e, x + m - e, g - e, x + m - e, g - s + e, x - m + e, g - s + e, x - m + e, g - e })
  Pen.box(x - m, g - s, s, s)
end
local function wheel(x, y, r)
  Pen.ball(x, y, 5); for k = 0, 5 do local a = k * math.pi / 3; Pen.ball(x + math.cos(a) * 11, y + math.sin(a) * 11, 2) end
  Pen.ball(x, y, r * 0.5, 2); Pen.ball(x, y, r * 0.6, 2); Pen.ball(x, y, r, 1)
end
function G.load.draw(c, y)
  local extra = fl(max(0, V.Odds.s(1) - 5) / 2) + (V.Odds.has('pack') and 2 or 0); local cap = c.cap + extra
  local sum, left, spot = 0, 0, {}
  for k = 1, #c.w do if c.on[k] == 1 then sum = sum + c.w[k] elseif c.on[k] == 0 then left = left + 1 end end
  V.bold(16, y - 6, c.trip > c.trips and L('Лишний рейс', 'One trip more') or L('Рейс ', 'Trip ') .. c.trip .. L(' из ', ' of ') .. c.trips, 190, 22)
  V.bold(200, y - 6, sum .. L(' из ', ' of ') .. cap .. L(' кг', ' kg'), 220, 22)
  V.text(16, y + 20, (left > 0 and L('Во дворе ящиков: ', 'Crates in the yard: ') .. left or L('Двор пуст, отправляйте.', 'The yard is empty, send it off.')) .. (extra > 0 and L(' · вы сильны, предел выше на ', ' · you are strong, limit up by ') .. extra or ''), 410, 17)
  local o = V.oy; V.oy = 0
  local function size(w) return 34 + fl(w * 0.72) end
  -- on the cart: one row, then a second one on top
  local x, row, base = 74, 0, {}
  local key = 'load'
  for k = 1, #c.w do key = key .. c.on[k] .. c.w[k]; if c.on[k] == 1 then local s = size(c.w[k])
    if row == 0 and x + s > 410 then row, x = 1, 74 end
    local g = 290
    if row == 1 then for _, b in ipairs(base) do if b[1] < x + s and b[1] + b[2] > x then g = min(g, 290 - b[2]) end end else base[#base + 1] = { x, s } end
    spot[#spot + 1] = { x + s / 2, g, s, k }; x = x + s + 3
  elseif c.on[k] == 0 then spot[#spot + 1] = { 8 + ((k - 1) % 6 + 0.5) * 77, 476 + fl((k - 1) / 6) * 88, size(c.w[k]), k } end end
  Pen.show(key, 4, 128, 475, 572, function()
    table.sort(spot, function(a, b) if a[2] ~= b[2] then return a[2] < b[2] end; return a[4] < b[4] end)
    for _, t in ipairs(spot) do crate(t[1], t[2], t[3]) end
    -- a lorry trailer: two pairs of tyres under a mudguard, boards, lamps, the drawbar and its little wheel
    wheel(196, 341, 34); wheel(276, 341, 34)
    Pen.shape({ 152, 326, 162, 306, 310, 306, 320, 326, 312, 326, 304, 313, 168, 313, 160, 326 }, 1)
    for q = 0, 1 do Pen.box(62 + q * 354, 240, 8, 50) end
    Pen.solid(68, 298, 12, 8); Pen.box(84, 297, 22, 11)
    Pen.solid(58, 290, 372, 4); for k = 1, 5 do Pen.path({ 60 + k * 61, 294, 60 + k * 61, 316 }) end; Pen.box(60, 294, 368, 22)
    Pen.ball(466, 312, 6, 1); Pen.shape({ 428, 300, 464, 308, 464, 316, 428, 314 }, 1)
    Pen.ball(446, 367, 8, 1); Pen.solid(443, 314, 6, 48); Pen.solid(74, 316, 6, 59); Pen.solid(66, 372, 22, 4)
    -- the store behind: a gate, planks, a lamp and a roof; the cobbles of the yard
    Pen.lamp(34, 374, 150)
    Pen.path({ 180, 376, 180, 190, 300, 190, 300, 376 }); for k = 0, 5 do Pen.lines(184, 194 + k * 30, 112, 27, 9) end; Pen.mark({ 180, 376, 180, 190, 300, 190, 300, 376 })
    for k = 0, 18 do Pen.path({ 6 + k * 26, 166, 6 + k * 26, 376 }) end
    Pen.lines(4, 134, 471, 30, 5); Pen.box(4, 164, 471, 6)
    Pen.path({ 4, 376, 475, 376 })
    for r = 0, 6 do for k = 0, 11 do local a, b = 14 + k * 40 + r % 2 * 20, 392 + r * 27; Pen.path({ a - 9, b + 2, a - 4, b, a + 5, b, a + 9, b + 2 }) end end
  end)
  for _, t in ipairs(spot) do local k, s = t[4], t[3]
    V.bold(t[1] - s / 2, t[2] - s * 0.5 - (s > 50 and 10 or 8), tostring(c.w[k]), s, s > 50 and 18 or 14, true)
    local w = c.on[k] == 1 and s or 76; local h = c.on[k] == 1 and s or 86
    V.hit(t[1] - w / 2, t[2] - h, w, h, act(function()
      if c.on[k] == 1 then c.on[k] = 0 elseif sum + c.w[k] > cap then V.err = L('Ось предупреждающе скрипнула: будет ', 'The axle creaked a warning: that makes ') .. sum + c.w[k] .. L(' кг.', ' kg.') else c.on[k] = 1 end
    end), (c.on[k] == 1 and 'off ' or 'crate ') .. k)
  end
  V.oy = o
  V.btn(8, 562, 464, 62, L('Отправить прицеп', 'Send the trailer off'), act(function()
    if sum == 0 then V.err = L('Воздух шофёр возить отказался.', 'The driver refused to carry air.'); return end
    for k = 1, #c.w do if c.on[k] == 1 then c.on[k] = 2 end end
    c.trip = c.trip + 1
    if left == 0 then finish(c.trip - 1 <= c.trips and 3 or (c.lv or 1) >= 2 and 2 or 1, -- with many crates an exact split is hard by eye
      c.trip - 1 <= c.trips and L('Двор пуст, хоть танцуй. Хозяин пересчитал ящики дважды и молча пожал руку.', 'The yard is empty, one could dance in it. The owner counted twice and silently shook your hand.') or L('Увезли всё, но шофёр запомнил лишний рейс.', 'All gone, but the driver will remember the extra trip.'))
    elseif c.trip > c.trips + 1 then finish(left <= 2 and 1 or 0, L('Осталось ящиков: ', 'Crates left: ') .. left .. L('. На них уже сидит сторож и ужинает.', '. The watchman is sitting on them, having supper.'))
    elseif c.trip > c.trips then V.err = L('Рейсы кончились. Уговорили шофёра ещё на один.', 'No trips left. You talked the driver into one more.') end
  end))
end

-- ---------------------------------------------------------------- 5. a patient: a talk across the desk
G.dx.at = { 440, 67 }
Rules.add('dx', G.dx.name, {'Выслушать больного и назвать болезнь.','Hear the patient out and name the illness.'},
  {'Больной жалуется, вы спрашиваете или осматриваете. Каждый ответ даёт один признак, и он попадает в запись. Вопросов мало. Справочник говорит, какие признаки у какой болезни. Когда поймёте, нажмите «Поставить диагноз».','The patient complains, you ask or examine. Every answer gives one sign, and it goes into your notes. The questions are few. The handbook tells which signs belong to which illness. When you know, tap "Give a diagnosis".'},
  {'Диагноз ставят один раз. Чем меньше понадобилось вопросов, тем выше мастерство.','A diagnosis is given once. The fewer the questions, the greater the skill.'})
local ASK = { {'Дышите глубже','Breathe deeply'}, {'Измерим жар','Let us take your temperature'}, {'Где болит живот?','Where does the belly hurt?'}, {'Возьмём кровь','A drop of blood, please'}, {'Скажите «а»','Say "ah"'}, {'Что вы ели?','What did you eat?'} }
local SAY = {
  { {'Дышу. Раньше за это денег не брали.','I am breathing. It used to be free.'}, {'Слышите, свистит? Это не я, это внутри.','Hear the whistle? It is not me, it is inside.'}, {'Оно у меня с детства не в такт стучит.','It has been out of step since I was a child.'} },
  { {'Холодный какой. Я его, кажется, согрел.','How cold. I think I have warmed it up.'}, {'Щекотно. И что, много?','It tickles. Well, is that a lot?'}, {'Градусник уже просится наружу.','The thermometer is asking to be let out.'} },
  { {'Нигде. Щекотно только.','Nowhere. It only tickles.'}, {'Ай! Вот тут, справа, как гвоздь.','Ow! Here, on the right, like a nail.'}, {'Под ложечкой, будто уголёк лежит.','In the pit of the stomach, like an ember.'} },
  { {'А обратно перельёте?','Will you pour it back?'}, {'Мутная какая-то. Это к дождю?','It looks cloudy. Does that mean rain?'}, {'Бледная, вся в меня.','Pale, it takes after me.'} },
  { {'А-а-а. Могу и громче.','A-a-ah. I can do it louder.'}, {'А-а... ай. Глотать больно.','A-ah... ow. It hurts to swallow.'}, {'А... Там будто мелом писали.','Ah... As if somebody wrote there with chalk.'} },
  { {'Как все: щи, каша и упрёки.','Same as all: soup, porridge and reproaches.'}, {'Вчера грибы. Красивые, в крапинку.','Mushrooms yesterday. Pretty ones, with spots.'}, {'Одни сухари. Больше ничего не хочется.','Only rusks. I fancy nothing else.'} },
}
local NOTE = {
  { {'грудь чистая','chest clear'}, {'хрипы в груди','rattling chest'}, {'шум в сердце','a heart murmur'} }, { {'жара нет','no fever'}, {'небольшой жар','a slight fever'}, {'сильный жар','a high fever'} }, { {'живот мягкий','belly soft'}, {'больно справа','sore on the right'}, {'больно под ложечкой','sore in the pit'} },
  { {'кровь в норме','blood normal'}, {'воспаление','inflammation'}, {'мало железа','low iron'} }, { {'горло обычное','throat normal'}, {'горло красное','throat red'}, {'белый налёт','a white coating'} }, { {'ест как все','eats as usual'}, {'ел грибы','ate mushrooms'}, {'ест одни сухари','eats only rusks'} },
}
-- what the patient begins with: it only points to a side
local PLAINT = {
  { {'Доктор, меня третий день то в печь, то в прорубь.','Doctor, for three days I am now in an oven, now in an ice hole.'}, {'Чихаю, кашляю, соседи считают вслух.','I sneeze and cough, the neighbours count aloud.'} },
  { {'Живот, доктор. Там будто мебель двигают.','My belly, doctor. As if they moved furniture in there.'}, {'Ночь не спал, сидел и слушал живот.','I did not sleep, I sat and listened to my belly.'} },
  { {'Сил нет. На второй этаж поднимаюсь в два приёма.','No strength. I climb to the first floor in two goes.'}, {'Ничего не болит, но как-то везде.','Nothing hurts, but somehow everywhere.'} },
}
local SIDE = { 1, 1, 1, 2, 2, 3, 2, 3, 3, 1 }
function G.dx.draw(c, y)
  local ill = H.ILL[c.ill]; c.who = c.who or dice(900)
  local done = {}; for _, s in ipairs(c.seen) do done[s] = true end
  local rest = c.max - #c.seen
  V.text(16, y - 4, rest > 0 and L('Можно спросить ещё: ', 'Questions left: ') .. rest or L('Вопросы кончились, пора решать.', 'No more questions, time to decide.'), 410, 19)
  local o = V.oy; V.oy = 0
  Pen.show('office', 8, 116, 471, 322, function()
    Pen.mark(Pen.oval(113, 226, 76, 94, 24)); Pen.mark({ 18, 326, 36, 300, 80, 288, 146, 288, 190, 300, 206, 326 })
    Pen.shape({ 206, 168, 190, 184, 206, 186 }, 2); Pen.shape(Pen.soft({ 204, 124, 464, 124, 464, 232, 204, 232 }, 2), 2)
    -- the desk with papers, a lamp and bottles
    for k = 0, 2 do good(4, 336 + k * 27, 300) end
    Pen.path({ 226, 296, 262, 288 }); for k = 0, 2 do Pen.path({ 232, 292 + k * 3, 270, 284 + k * 3 }) end; Pen.shape({ 214, 300, 226, 278, 288, 278, 282, 300 }, 2)
    Pen.solid(298, 290, 14, 10); Pen.path({ 306, 290, 318, 264 })
    Pen.lines(200, 302, 271, 5, 2); Pen.box(198, 300, 276, 8); Pen.slope(206, 308, 264, 14, 8)
    -- a chart for the eyes and a cabinet behind the patient
    for r = 0, 4 do for k = 0, r do local a = 11 - r * 1.6; Pen.solid(440 - (r * (a + 4)) / 2 + k * (a + 4) - a / 2, 242 + r * 10, a, max(3, a * 0.7)) end end; Pen.box(410, 236, 58, 62)
    Pen.path({ 8, 320, 200, 320 }); Pen.path({ 18, 320, 18, 124, 190, 124, 190, 320 }); Pen.path({ 104, 124, 104, 320 })
    for r = 0, 2 do local g = 178 + r * 62; for k = 0, 4 do good(k % 3 == 1 and 5 or 4, 36 + k * 33, g) end; Pen.box(18, g, 172, 4) end
  end)
  V.rest()
  V.Face.who(22, 136, 1.82, { name = 'patient ' .. c.who, fem = c.who % 2 == 0, age = 22 + c.who % 52, craftId = 11 + c.who % 9 }, 2)
  V.cut(0, 322, 480, 26); V.ink(8, 322, 464, 2)
  local last = c.seen[#c.seen]
  local line = c.name and L('Ну что там, доктор? Говорите прямо, я сижу.', 'Well, doctor? Tell me straight, I am sitting down.') or last and T(SAY[last][ill[last + 1]]) or T(PLAINT[SIDE[c.ill]][c.who % 2 + 1])
  if last and not c.name then V.text(220, 132, T(ASK[last]), 232, 15); V.wrapAt(line, 220, 154, 238, 24, 3) else V.wrapAt(line, 220, 140, 238, 25, 4) end
  local s = ''; for _, k in ipairs(c.seen) do s = s .. (s ~= '' and ', ' or '') .. T(NOTE[k][ill[k + 1]]) end
  V.oy = o
  V.wrap(L('Запись: ', 'Notes: ') .. (s == '' and L('пока пусто', 'nothing yet') or s) .. '.', 312, 444, 22, 2)
  local top = 362
  if not c.name then
    for k, e in ipairs(ASK) do local x, yy = 8 + (k - 1) % 2 * 236, top + fl((k - 1) / 2) * 60
      if done[k] then V.box(x + 6, yy + 4, 216, 46); V.text(x + 6, yy + 18, L('уже спросили', 'asked'), 216, 16, true)
      else V.btn(x, yy, 228, 54, T(e), act(function() if rest > 0 then c.seen[#c.seen + 1] = k else V.err = L('Пора решать.', 'Time to decide.') end end)) end
    end
    V.btn(8, 548, 300, 66, L('Поставить диагноз', 'Give a diagnosis'), act(function() c.name = 1 end))
  else
    for k, i in ipairs(c.o) do local x, yy = 8 + (k - 1) % 2 * 236, top + fl((k - 1) / 2) * 60
      V.btn(x, yy, k == 5 and 464 or 228, 54, T(H.ILL[i][1]), act(function()
        if i == c.ill then finish(#c.seen <= 2 and 3 or #c.seen == 3 and 2 or 1, L('Верно. Через неделю больной пришёл здоровым и принёс банку варенья.', 'Right. A week later the patient came back well with a jar of jam.'))
        else finish(0, L('Лечили не то. Это было: ', 'You treated the wrong thing. It was: ') .. V.lower(T(H.ILL[c.ill][1])) .. L('. Больной вернулся через три дня, серый и вежливый.', '. The patient came back in three days, grey and polite.')) end
      end))
    end
    V.btn(8, 548, 300, 66, L('Спросить ещё', 'Ask some more'), act(function() c.name = nil end))
  end
  V.btn(314, 548, 158, 66, L('Справочник', 'Handbook'), act(function() c.book = 1 end))
end
