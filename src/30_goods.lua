-- 30_goods.lua: what the shops sell in each town, what the things do and what is wrong with them
local V = App.V
local fl, min, max, round, clamp = App.math.fl, App.math.min, App.math.max, App.math.round, App.math.clamp
local L, roll = V.L, V.roll
local W, Civic, Know, Hero, Scene, Items, Store = V.World, V.Civic, V.Know, V.Hero, V.Scene, V.Items, V.Store
local Goods = { w = {}, sold = {}, line = nil }
V.Goods = Goods
local dice = Scene.dice
local function T(v) return L(v[1], v[2]) end
local function now() return V.elapsed or 0 end
local function month() return V.year * 12 + V.current() end
local CAT = Items.catalog()
local FIRST = #CAT + 1

-- k: 'now' used up at once, 'keep' works every week for `n` weeks, 'gift' is only for giving; `home`: works from storage in the town you live in.
-- made: which plants of the town make it (cheaper there). like: 1 open, 2 master, 3 talker, 4 reserved, 5 soul of the party, 6 knows all
-- Row: name, kg, litres, price, first year, department, smallest town, how often seen (percent), what it does in words, rules, last year
local NEW = {
  -- food and drink
  { {'Пирожки с рынка','Market pies'}, 0.4, 0.5, 1, 0, 1, 1, 95, {'Сытость +24. Изредка с сюрпризом','Food +24. Now and then with a surprise'}, { k = 'now', fx = { satiety = 24, mood = 3 }, risk = { 9, { health = -5, energy = -10 }, {'Начинка была старше вас. Живот против.','The filling was older than you. The stomach objects.'} } } },
  { {'Копчёная рыба','Smoked fish'}, 0.7, 0.8, 2, 0, 1, 1, 55, {'Сытость +38, потом жажда: бодрость -3','Food +38, then thirst: energy -3'}, { k = 'now', sea = true, fx = { satiety = 38, energy = -3, mood = 2 } } },
  { {'Апельсины','Oranges'}, 1.0, 1.4, 4, 1870, 1, 2, 45, {'Здоровье +2, настроение +4. На севере дороги','Health +2, mood +4. Dear in the north'}, { k = 'now', south = true, g = 1, like = '136', fx = { health = 2, mood = 4, satiety = 8 } } },
  { {'Кофе в зёрнах','Coffee beans'}, 0.2, 0.3, 3, 0, 1, 2, 70, {'Бодрость +16, нервы +5','Energy +16, stress +5'}, { k = 'now', g = 1, like = '2456', fx = { energy = 16, stress = 5 } } },
  { {'Травяной чай','Herbal tea'}, 0.1, 0.2, 2, 0, 1, 1, 70, {'Нервы -9, клонит в сон: бодрость -3','Stress -9, makes you sleepy: energy -3'}, { k = 'now', g = 1, like = '14', fx = { stress = -9, energy = -3 } } },
  { {'Коробка конфет','Box of sweets'}, 0.4, 0.8, 4, 1860, 1, 2, 75, {'Для подарка. Или самому: настроение +7','A present. Or for yourself: mood +7'}, { k = 'now', g = 1, like = '1356', fx = { mood = 7, satiety = 8 }, risk = { 12, { health = -2, stress = 4 }, {'Зуб напомнил о себе.','A tooth made itself known.'} } } },
  { {'Мёд в горшочке','Pot of honey'}, 0.9, 0.7, 4, 0, 1, 1, 50, {'Здоровье +3, сытость +10. Хороший подарок','Health +3, food +10. A good present'}, { k = 'now', g = 1, like = '1246', fx = { health = 3, satiety = 10 } } },
  { {'Бутылка вина','Bottle of wine'}, 1.2, 1.0, 5, 0, 1, 2, 65, {'Нервы -12, настроение +8, здоровье -2','Stress -12, mood +8, health -2'}, { k = 'now', g = 1, like = '1356', fx = { stress = -12, mood = 8, health = -2, energy = -6 } } },
  { {'Крепкая настойка','Strong bitters'}, 0.8, 0.7, 3, 0, 1, 1, 70, {'Нервы -20, здоровье -4. Утром стыдно','Stress -20, health -4. Shame in the morning'}, { k = 'now', g = 1, like = '25', fx = { stress = -20, mood = 6, health = -4, energy = -14 }, risk = { 18, { cash = -3, fame = 0, mood = -8 }, {'Наутро не нашлось шляпы и $3.','In the morning a hat and $3 were missing.'} } } },
  { {'Табак и трубка','Tobacco and pipe'}, 0.2, 0.3, 3, 0, 1, 1, 80, {'Нервы -10, здоровье -3','Stress -10, health -3'}, { k = 'now', g = 1, like = '26', fx = { stress = -10, health = -3 } } },
  -- clothes
  { {'Крепкие сапоги','Sturdy boots'}, 1.6, 3.0, 14, 0, 2, 1, 70, {'Пешком легче на 15%. Первую неделю жмут','Walking 15% easier. They pinch at first'}, { k = 'keep', on = 'feet', n = 45, start = { stress = 4, energy = -4 }, made = {11} } },
  { {'Тёплое бельё','Warm underwear'}, 0.5, 1.2, 6, 0, 2, 1, 60, {'Зимой реже болеете. Летом лежит без дела','Fewer winter colds. Idle in summer'}, { k = 'keep', on = 'under', n = 30, made = {8, 9, 28, 29} } },
  { {'Модная шляпа','Fashionable hat'}, 0.3, 4.0, 9, 0, 2, 2, 55, {'Обаяние +10%. Её уносит ветром','Charm +10%. The wind takes it away'}, { k = 'keep', on = 'head', n = 40, g = 1, like = '56', charm = 10, lose = { 5, {'Ветер примерил вашу шляпу и ушёл в ней.','The wind tried on your hat and left in it.'} }, made = {9} } },
  { {'Шёлковый платок','Silk scarf'}, 0.1, 0.2, 8, 0, 2, 2, 45, {'Обаяние +6%, желанный подарок','Charm +6%, a welcome present'}, { k = 'keep', on = 'neck', n = 50, g = 1, like = '1356', charm = 6, made = {28, 9} } },
  { {'Зонт','Umbrella'}, 0.6, 1.5, 4, 0, 2, 1, 75, {'Нервы -1 в неделю. Любит оставаться в гостях','Stress -1 a week. Likes to stay behind'}, { k = 'keep', n = 50, wk = { stress = -1 }, lose = { 8, {'Зонт остался в чужой прихожей. Ему там лучше.','The umbrella stayed in somebody\'s hall. It is happier there.'} } } },
  { {'Белая панама','White sun hat'}, 0.1, 0.8, 3, 0, 2, 1, 55, {'В жару бодрость +4 в неделю','In the heat energy +4 a week'}, { k = 'keep', on = 'head', n = 24, hot = true, wk = { energy = 4 }, zone = 3 } },
  { {'Духи или одеколон','Scent or cologne'}, 0.2, 0.2, 7, 1860, 2, 2, 60, {'Обаяние +12%, 10 недель. Чихают не все','Charm +12%, 10 weeks. Not everybody sneezes'}, { k = 'keep', n = 10, g = 1, like = '1356', charm = 12 } },
  { {'Бритвенный набор','Shaving set'}, 0.3, 0.4, 5, 0, 2, 1, 65, {'Собеседование +2. Иногда порезы','Job interviews +2. Cuts at times'}, { k = 'keep', n = 35, job = 2, bad = { 8, { health = -1, mood = -2 }, {'Порезались, пока спешили выглядеть лучше.','You cut yourself hurrying to look better.'} } } },
  -- home and leisure
  { {'Гитара','Guitar'}, 1.8, 8.0, 16, 0, 3, 2, 45, {'Настроение +3 в неделю, нужна музыканту. Соседи против','Mood +3 a week, good for a musician. The neighbours disagree'}, { k = 'keep', music = true, n = 200, wk = { mood = 3, stress = -2 }, bad = { 10, { stress = 5 }, {'Соседи постучали в такт. Потом не в такт.','The neighbours knocked in time. Then out of time.'} }, made = {24} } },
  { {'Граммофон','Gramophone'}, 7.0, 20.0, 34, 1898, 3, 2, 45, {'Дома: настроение +4, пластинки $0.5','At home: mood +4, records $0.5'}, { k = 'keep', n = 250, home = true, wk = { mood = 4, stress = -2, cash = -0.5 } }, 1965 },
  { {'Радиоприёмник','Radio set'}, 5.0, 14.0, 30, 1926, 3, 1, 55, {'Дома: настроение +3. Новости: нервы +1','At home: mood +3. The news: stress +1'}, { k = 'keep', n = 250, home = true, wk = { mood = 3, stress = 1 }, made = {7, 2} } },
  { {'Телевизор','Television'}, 14.0, 60.0, 85, 1951, 3, 2, 60, {'Дома: настроение +5, бодрость -3','At home: mood +5, energy -3'}, { k = 'keep', n = 300, home = true, wk = { mood = 5, energy = -3 } } },
  { {'Швейная машинка','Sewing machine'}, 9.0, 25.0, 38, 1870, 3, 1, 50, {'Дома: $2.5 в неделю, бодрость -4','At home: $2.5 a week, energy -4'}, { k = 'keep', n = 260, home = true, wk = { cash = 2.5, energy = -4 }, craft = { 2, 12 }, made = {8, 28} } },
  { {'Шахматы','Chess set'}, 0.8, 1.5, 6, 0, 3, 1, 55, {'Нервы -2 в неделю. Проигрывать обидно','Stress -2 a week. Losing hurts'}, { k = 'keep', n = 150, g = 1, like = '246', wk = { stress = -2 }, bad = { 10, { mood = -3 }, {'Мат в семь ходов от ребёнка соседа.','Mated in seven moves by the neighbour\'s child.'} }, made = {24} } },
  { {'Фотоаппарат','Camera'}, 1.1, 1.6, 32, 1895, 3, 2, 40, {'Снимки: настроение +2, $1 в неделю, плёнка','Photos: mood +2, $1 a week, film'}, { k = 'keep', n = 180, wk = { mood = 2, cash = 1 }, craft = { 23, 5 }, lose = { 1, {'Фотоаппарат украли. Вор попал в кадр, но кадр был у вора.','The camera was stolen. The thief was in the picture, but he had the picture.'} } } },
  { {'Примус','Paraffin stove'}, 2.0, 5.0, 8, 1893, 3, 1, 65, {'Дома: еда дешевле на $1 в неделю. Бывает, вспыхнет','At home: $1 a week off food. It may flare'}, { k = 'keep', n = 120, home = true, wk = { cash = 1 }, bad = { 3, { health = -7, stress = 8 }, {'Примус вспыхнул. Бровь отрастёт.','The stove flared up. The eyebrow will grow back.'} }, made = {16, 15} }, 1975 },
  { {'Фикус в горшке','Potted fig'}, 3.0, 10.0, 4, 0, 3, 1, 55, {'Дома: настроение +1. Сохнет без вас','At home: mood +1. Dries up without you'}, { k = 'keep', n = 120, home = true, g = 1, like = '14', wk = { mood = 1 }, lose = { 2, {'Фикус сбросил листья. Говорят, из-за сквозняка. Или из-за вас.','The fig shed its leaves. A draught, they say. Or you.'} } } },
  { {'Кот в корзинке','Cat in a basket'}, 3.2, 9.0, 2, 0, 3, 1, 40, {'Нервы -3, настроение +3. Ест на $0.7 в неделю','Stress -3, mood +3. Eats $0.7 a week'}, { k = 'keep', n = 500, g = 1, like = '14', wk = { stress = -3, mood = 3, cash = -0.7 }, bad = { 9, { energy = -5, mood = 1 }, {'Кот в три часа ночи вспомнил о важном.','At three in the morning the cat remembered something important.'} }, lose = { 1, {'Кот ушёл по делам. Когда вернётся, не сказал.','The cat left on business and did not say when he would be back.'} } } },
  { {'Наручные часы','Wrist watch'}, 0.1, 0.1, 24, 1905, 3, 2, 50, {'Собеседование +3, нервы -1. Любят воров','Interviews +3, stress -1. Thieves like them'}, { k = 'keep', on = 'wrist', n = 220, g = 1, like = '256', job = 3, wk = { stress = -1 }, lose = { 2, {'В толпе спросили, который час. Часов уже не было.','In the crowd somebody asked the time. The watch was gone.'}, city = 2 }, made = {14} } },
  { {'Удочка','Fishing rod'}, 1.0, 3.0, 5, 0, 3, 1, 65, {'У воды: сытость +12 в неделю, нервы -2','By water: food +12 a week, stress -2'}, { k = 'keep', n = 70, water = true, wk = { satiety = 12, stress = -2 }, bad = { 12, { mood = -2 }, {'Поймали сапог. Левый. Прошлый тоже был левый.','You caught a boot. A left one. So was the last.'} } } },
  -- books
  { {'Роман в трёх томах','Novel in three volumes'}, 1.5, 2.0, 5, 0, 4, 1, 70, {'Настроение +5 три недели, недосып','Mood +5 for three weeks, too little sleep'}, { k = 'keep', n = 3, g = 1, like = '134', wk = { mood = 5, stress = -3, energy = -4 }, made = {23} } },
  { {'Сборник анекдотов','Book of jokes'}, 0.3, 0.3, 3, 0, 4, 1, 60, {'Шутки удаются чаще: +20%. За 12 недель приедаются','Jokes work more often: +20%. Stale in 12 weeks'}, { k = 'keep', n = 12, g = 1, like = '35', joke = 20, made = {23} } },
  { {'Самоучитель счетовода','Accounting self-taught'}, 0.6, 0.8, 7, 0, 4, 1, 55, {'Учёт +1 в неделю, 12 недель. Бодрость -3','Accounting +1 a week, 12 weeks. Energy -3'}, { k = 'keep', n = 12, wk = { energy = -3 }, craft = { 11, 1 }, made = {23} } },
  { {'Домашний лечебник','Home doctor'}, 0.9, 1.0, 8, 0, 4, 1, 55, {'Лечебное дело +1, 12 недель. Находите у себя всё','Medicine +1, 12 weeks. You find everything in yourself'}, { k = 'keep', n = 12, wk = { stress = 2 }, craft = { 12, 1 }, made = {23} } },
  { {'Свод законов','Code of laws'}, 1.4, 1.5, 12, 0, 4, 2, 45, {'Право +1 в неделю, 14 недель. Усыпляет','Law +1 a week, 14 weeks. Sends you to sleep'}, { k = 'keep', n = 14, wk = { mood = -1, stress = -1 }, craft = { 14, 1 }, made = {23} } },
  { {'Поваренная книга','Cookery book'}, 0.7, 0.9, 5, 0, 4, 1, 60, {'Кухня +1, сытость +4 в неделю. Бывают опыты','Cooking +1, food +4 a week. Experiments happen'}, { k = 'keep', n = 14, g = 1, like = '135', wk = { satiety = 4 }, craft = { 20, 1 }, bad = { 10, { health = -2, satiety = -5 }, {'Суп по новому рецепту пришлось похоронить.','The soup from the new recipe had to be buried.'} } } },
  { {'Учебник электрика','Electrician\'s manual'}, 0.8, 1.0, 9, 1895, 4, 2, 45, {'Электрика +1 в неделю, 12 недель. Бьёт током','Electrics +1 a week, 12 weeks. Gives shocks'}, { k = 'keep', n = 12, craft = { 17, 1 }, wk = { energy = -2 }, bad = { 8, { health = -3 }, {'Вы проверили главу о напряжении лично.','You checked the chapter on voltage in person.'} }, made = {23} } },
  { {'Путеводитель','Guidebook'}, 0.3, 0.4, 3, 1850, 4, 1, 65, {'Рассказывает о двух соседних городах','Tells about two towns nearby'}, { k = 'now', fx = { mood = 2 }, guide = true } },
  -- pharmacy
  { {'Микстура доктора Флока','Dr Flock\'s mixture'}, 0.3, 0.3, 4, 0, 5, 1, 70, {'Здоровье +8 или -6. Доктор сам не пробовал','Health +8 or -6. The doctor has not tried it'}, { k = 'now', fx = { health = 8 }, risk = { 45, { health = -14, mood = -4 }, {'Микстура оказалась краской. Хорошей, стойкой.','The mixture turned out to be paint. Good, lasting paint.'} } }, 1962 },
  { {'Витамины','Vitamins'}, 0.1, 0.1, 6, 1936, 5, 1, 70, {'Здоровье +1 в неделю, 6 недель','Health +1 a week, 6 weeks'}, { k = 'keep', n = 6, wk = { health = 1 } } },
  { {'Рыбий жир','Cod-liver oil'}, 0.4, 0.4, 3, 1840, 5, 1, 65, {'Здоровье +1, настроение -2, 5 недель','Health +1, mood -2, 5 weeks'}, { k = 'keep', n = 5, wk = { health = 1, mood = -2 }, sea = true } },
  { {'Успокоительные капли','Calming drops'}, 0.1, 0.1, 5, 1860, 5, 1, 70, {'Нервы -25, бодрость -12','Stress -25, energy -12'}, { k = 'now', fx = { stress = -25, energy = -12 } } },
  { {'Порошок бодрости','Pep powder'}, 0.1, 0.1, 6, 1890, 5, 2, 45, {'Бодрость +35, потом здоровье -5, нервы +10','Energy +35, then health -5, stress +10'}, { k = 'now', fx = { energy = 35, health = -5, stress = 10 } } },
  { {'Бинты и йод','Bandages and iodine'}, 0.3, 0.6, 4, 1865, 5, 1, 80, {'Здоровье +5. Щиплет: настроение -1','Health +5. Stings: mood -1'}, { k = 'now', fx = { health = 5, mood = -1 }, made = {10} } },
  -- road and work
  { {'Рабочие перчатки','Work gloves'}, 0.2, 0.3, 2, 0, 6, 1, 80, {'Физический труд: нервы -2 в неделю, 12 недель','Manual work: stress -2 a week, 12 weeks'}, { k = 'keep', on = 'hands', n = 12, hands = true, wk = { stress = -2, energy = 2 } } },
  { {'Карманный фонарь','Pocket torch'}, 0.4, 0.4, 6, 1900, 6, 1, 60, {'Ночью реже грабят','Fewer robberies at night'}, { k = 'keep', n = 60, safe = true, made = {7} } },
  { {'Термос','Vacuum flask'}, 0.8, 1.3, 7, 1907, 6, 1, 60, {'В мороз бодрость +5 в неделю. Бьётся','In frost energy +5 a week. It breaks'}, { k = 'keep', n = 80, cold = true, wk = { energy = 5 }, lose = { 4, {'Термос звякнул изнутри. Это были его последние слова.','The flask tinkled inside. Those were its last words.'} }, made = {22, 16} } },
  -- presents
  { {'Букет цветов','Bunch of flowers'}, 0.3, 2.0, 2, 0, 7, 1, 70, {'Подарок. Через неделю завянет','A present. Withers in a week'}, { k = 'gift', n = 1, g = 1, like = '1356', warm = true } },
  { {'Игрушка','Toy'}, 0.5, 1.2, 4, 0, 7, 1, 60, {'Дети дома: близость +6. Всем прочим тоже можно','Children at home: closeness +6. Others may like it too'}, { k = 'now', g = 1, like = '15', kids = 6, fx = { mood = 3 }, made = {13, 24} } },
  { {'Фарфоровая чашка','Porcelain cup'}, 0.3, 0.6, 7, 0, 7, 2, 45, {'Подарок для своих. Хрупкая','A present for friends. Fragile'}, { k = 'gift', n = 150, g = 1, like = '146', lose = { 2, {'Чашка разбилась на счастье. Чьё, неясно.','The cup broke for good luck. Whose, is not clear.'} }, made = {17, 25, 16} } },
  { {'Серебряная брошь','Silver brooch'}, 0.1, 0.1, 30, 0, 7, 2, 40, {'Дорогой подарок. Обаяние +8%. Заметна ворам','A dear present. Charm +8%. Thieves notice'}, { k = 'keep', on = 'pin', n = 400, g = 1, like = '1356', charm = 8, keepPrice = true, lose = { 2, {'Брошь расстегнулась. Или её расстегнули.','The brooch came undone. Or was undone.'}, city = 2 }, made = {5} } },
  { {'Лотерейный билет','Lottery ticket'}, 0.0, 0.0, 2, 1860, 7, 1, 80, {'Выигрывает каждый седьмой. Обычно сосед','One in seven wins. Usually a neighbour'}, { k = 'now', lottery = true, fx = {} } },
  -- what only one kind of town makes: cid % 10 decides
  { {'Печатный пряник','Stamped gingerbread'}, 0.5, 0.6, 3, 0, 7, 1, 100, {'Местная гордость. В других городах дороже','Local pride. Dearer elsewhere'}, { k = 'now', g = 1, like = '135', here = 0, fx = { satiety = 16, mood = 6 } } },
  { {'Глиняная свистулька','Clay whistle'}, 0.2, 0.3, 2, 0, 7, 1, 100, {'Местная гордость. Соседи её не любят','Local pride. The neighbours hate it'}, { k = 'gift', n = 200, g = 1, like = '35', here = 1 } },
  { {'Круг сыра','Wheel of cheese'}, 1.5, 1.6, 5, 0, 7, 1, 100, {'Местная гордость. Сытость +45, запах','Local pride. Food +45, and the smell'}, { k = 'now', g = 1, like = '126', here = 2, fx = { satiety = 45, mood = -1, health = 1 } } },
  { {'Кружевной воротник','Lace collar'}, 0.1, 0.2, 9, 0, 7, 1, 100, {'Местная гордость. Обаяние +8%','Local pride. Charm +8%'}, { k = 'keep', on = 'neck', n = 60, g = 1, like = '1456', charm = 8, here = 3 } },
  { {'Резная шкатулка','Carved box'}, 0.6, 1.0, 8, 0, 7, 1, 100, {'Местная гордость. Мастерам нравится','Local pride. Masters like it'}, { k = 'gift', n = 300, g = 1, like = '246', here = 4 } },
  { {'Горный бальзам','Mountain balm'}, 0.4, 0.4, 6, 0, 7, 1, 100, {'Местная гордость. Здоровье +4, нервы -8, хмель','Local pride. Health +4, stress -8, tipsy'}, { k = 'now', g = 1, like = '256', here = 5, fx = { health = 4, stress = -8, energy = -5 } } },
  { {'Вязаная шаль','Knitted shawl'}, 0.5, 1.2, 10, 0, 7, 1, 100, {'Местная гордость. Зимой теплее, обаяние +4%','Local pride. Warm in winter, charm +4%'}, { k = 'keep', on = 'neck', n = 80, g = 1, like = '14', charm = 4, warmth = true, here = 6 } },
  { {'Складной нож','Clasp knife'}, 0.2, 0.2, 7, 0, 7, 1, 100, {'Местная гордость. Собеседник уважает','Local pride. Commands respect'}, { k = 'keep', n = 200, g = 1, like = '25', safe = true, here = 7 } },
  { {'Варенье из морошки','Cloudberry jam'}, 0.8, 0.8, 4, 0, 7, 1, 100, {'Местная гордость. Настроение +8, сытость +12','Local pride. Mood +8, food +12'}, { k = 'now', g = 1, like = '13456', here = 8, fx = { mood = 8, satiety = 12 } } },
  { {'Хрустальный шар','Crystal ball'}, 1.1, 1.0, 12, 0, 7, 1, 100, {'Местная гордость. Будущее видно плохо','Local pride. The future is hazy'}, { k = 'keep', n = 300, g = 1, like = '36', here = 9, wk = { mood = 1 }, bad = { 6, { stress = 4 }, {'В шаре показалось ваше лицо. Усталое.','Your face appeared in the ball. A tired one.'} } } },
}
local G, NOTE = {}, {}
for _, n in ipairs(NEW) do
  local id = #CAT + 1
  CAT[id] = { id, n[1][1], n[1][2], n[2], n[3], n[4], n[5], n[6] == 1 and 1 or n[6] == 5 and 7 or 3, nil, n[11] }
  n[10].dep, n[10].class, n[10].seen = n[6], n[7], n[8]
  G[id] = n[10]; NOTE[id] = n[9]; Items.SLOT[id] = n[10].on
end
Goods.G, Goods.first = G, FIRST
-- departments of the old things
local OLD = { 1, 5, 2, 2, 3, 4, 6, 6, 6, 3, 6, 6, 6, 6, 5, 5, 2 }
local COUNT = #NEW
NEW = nil
local DEP = { {'Еда','Food'}, {'Одежда','Clothes'}, {'Дом','Home'}, {'Книги','Books'}, {'Аптека','Chemist'}, {'Дорога','Road'}, {'Подарки','Presents'}, {'С рук','Used'} }
function Goods.dep(id) return G[id] and G[id].dep or OLD[id] end

local note = Items.note
function Items.note(id) return NOTE[id] and T(NOTE[id]) or note(id) end

local function makes(t, g)
  if g.made and t.now > 0 then for _, q in ipairs(t.items) do for _, m in ipairs(g.made) do if q == m then return true end end end end
end
local function wet(t)
  local hex = t.cells[1]
  for d = 1, 6 do local j = W.near and W.near(hex, d) or nil; if j and W.W(j) ~= nil then return true, W.W(j) == 0 end; if j and W.stream and W.stream(hex, j) then return true end end
end
Goods.wet = wet
-- what is on the shelf this month. The same town has the same habits, and every month brings something else
function Goods.stock(cid, d, mon)
  local t, g = W.Cities()[cid], G[d[1]]
  if not t or t.ghost or V.year < d[7] or (d[10] and V.year > d[10]) then return 0 end
  if g.here then return cid % 10 == g.here and 4 or 0 end
  if makes(t, g) then return 6 + cid % 4 end
  if t.class < g.class then return 0 end
  -- a village: without a shop only food from the neighbours; a village store has no books, and medicine only where there is a doctor
  if t.class == 1 then
    if g.dep == 4 or g.dep == 5 and not Civic.has(t, 3) then return 0 end
    if not Civic.has(t, 19) and g.dep ~= 1 then return 0 end
  end
  local z = W.Z(t.cells[1])
  local ch = g.seen - (t.class == 1 and 22 or t.class == 2 and 6 or 0)
  if g.south then ch = ch + (z == 3 and 45 or z == 1 and -22 or 0) end
  if g.zone and z ~= g.zone then ch = ch - 40 end
  if g.sea then local w, s = wet(t); ch = ch + (s and 45 or w and 10 or -35) end
  if g.warm then local m = mon % 12; ch = ch + ((m >= 4 and m <= 9) and 25 or -35) end
  -- half is the habit of the town, half is this month's delivery
  if (roll(cid * 97 + d[1] * 13, 5, 100) + roll(cid * 89 + d[1] * 7, mon, 100)) / 2 > ch then return 0 end
  return 1 + roll(cid + d[1], mon + 9, 4) + (t.class >= 3 and 2 or 0)
end
local init, unpack = Items.initTownState, Items.unpackTownState
function Goods.restock(st)
  local mon = month()
  if st.stock[0] == mon then return st end
  local fresh = init(st.cid)
  for _, d in ipairs(CAT) do
    local id = d[1]
    if G[id] then st.stock[id] = Goods.stock(st.cid, d, mon) else st.stock[id] = max(st.stock[id] or 0, fresh.stock[id] or 0) end
  end
  st.cash = max(st.cash or 0, fresh.cash); st.stock[0] = mon; st.dirty = true
  return st
end
function Items.initTownState(cid) local st = init(cid); st.stock[0] = nil; Goods.restock(st); st.dirty = false; return st end
App.mods.items_housing.initTownState = Items.initTownState

local price = Items.localPrice
function Items.localPrice(t, d)
  local g = G[d[1]]
  if not g or not t then return price(t, d) end
  local m = 1
  if g.here then m = t.id and t.id % 10 == g.here and 0.8 or 1.45
  else
    m = makes(t, g) and 0.65 or 1 + (roll((t.id or 1) * 53 + d[1], 8, 31) - 16) / 100
    if t.class == 1 and not makes(t, g) then m = m * 1.12 end
    if g.south then m = m * (W.Z(t.cells[1]) == 3 and 0.6 or W.Z(t.cells[1]) == 1 and 1.6 or 1) end
  end
  if V.Events and V.Events.priceMult then m = m * V.Events.priceMult(t, d[1]) end
  return max(1, round(d[6] * m))
end
-- what the shop pays for a thing of yours
function Goods.payout(t, id)
  local d, g = CAT[id], G[id]
  local p = Items.localPrice(t, d)
  if not g then return max(1, fl(p * 0.55)) end
  if g.here then return max(1, fl(p * 0.8)) end
  local left = g.n and Goods.w[id] and clamp(Goods.w[id] / g.n, 0.2, 1) or 1
  return max(1, fl(p * (g.keepPrice and 0.75 or 0.5) * (g.keepPrice and 1 or left)))
end
function Items.sell(cid, id)
  local p, d, t = V.person, CAT[id], W.Cities()[cid]
  if not p or not d or not t or t.ghost or not Items.hasItem(id) then return false end
  local st = Store.swapActiveTown(cid)
  local pay = Goods.payout(t, id)
  if (st.cash or 0) < pay then return false, L('В кассе лавки нет денег','Shop out of cash') end
  return App.tx(function()
    if id == 1 then p.rations = p.rations - 1 elseif id == 2 then p.meds = p.meds - 1 elseif id == 7 then p.tent = false
    else Goods.take(id) end
    p.cash = p.cash + pay; st.cash = st.cash - pay; st.stock[id] = (st.stock[id] or 0) + 1; st.dirty = true
    return true
  end)
end
local buy = Items.buy
function Items.buy(cid, id, away)
  local put = not away and Items.canWear(id)
  local ok, msg = buy(cid, id, away)
  if ok and put then Items.tidy(); V.err = L(CAT[id][2], CAT[id][3]) .. L(': куплено и сразу надето, сумка свободна.', ': bought and put on at once, the bag stays free.') end
  local g = G[id]
  if ok and g and not away and g.n and (Items.bag[id] or 0) == 1 then
    Goods.w[id] = g.n
    if g.start then Scene.fx(V.person, g.start, {}) end
  end
  return ok, msg
end
function Goods.take(id)
  local n = Items.bag[id] or 0
  if n <= 0 then return false end
  Items.bag[id] = n > 1 and n - 1 or nil
  Goods.w[id] = n > 1 and G[id] and G[id].n or nil
  return true
end

-- ---------------------------------------------------------------- using
function Goods.use(id)
  local p, g, d = V.person, G[id], CAT[id]
  if not g or g.k ~= 'now' or (Items.bag[id] or 0) <= 0 then return false end
  if g.fx.satiety and p.satiety >= 96 and not g.fx.mood then V.err = L('Вы сыты.', 'You are full.'); return false end
  return App.tx(function()
    Goods.take(id)
    local t = ''
    if g.lottery then
      local r = dice(1000)
      local win = r <= 2 and 250 or r <= 12 and 40 or r <= 50 and 10 or r <= 143 and 3 or 0
      t = win > 0 and Scene.fx(p, { cash = win, mood = win >= 10 and 12 or 5 }, {}) .. L(' Номер совпал!', ' The number matched!') or Scene.fx(p, { mood = -1 }, {}) .. ' ' .. ({ L('Мимо. Зато бумага хорошая.', 'No luck. But the paper is good.'), L('Не хватило одной цифры. Как и всем.', 'One digit short. As for everybody.'), L('Выиграл билет справа от вашего.', 'The ticket next to yours won.') })[dice(3)]
    else
      t = Scene.fx(p, g.fx, {})
      if g.risk and dice(100) <= g.risk[1] then t = t .. ' ' .. Scene.fx(p, g.risk[2], {}) .. ' ' .. T(g.risk[3]) end
      if g.kids and V.Family then local n = 0; for _, k in ipairs(V.Family.atHome()) do k.bond = clamp(k.bond + g.kids, 0, 100); n = n + 1 end; if n > 0 then t = t .. L(' Дети в восторге.', ' The children are delighted.') end end
      if g.guide then
        local l, x, y = {}, W.xy(V.hero)
        for i, c in ipairs(W.Cities()) do if not c.ghost and c.cells[1] and c.cells[1] ~= V.hero and not Know.visited[i] then local a, b = W.xy(c.cells[1]); l[#l + 1] = { math.abs(a - x) + math.abs(b - y), i } end end
        table.sort(l, function(a, b) return a[1] == b[1] and a[2] < b[2] or a[1] < b[1] end)
        for k = 1, min(2, #l) do
          local c = W.Cities()[l[k][2]]
          Know.record(l[k][2], 'jobs', L('около $','about $') .. round((Civic.meanWeeklyWage(c) or 20) * (Civic.econState(c).mult or 1)) .. L(' в неделю',' a week'), L('путеводитель','guidebook'), false)
          Know.record(l[k][2], 'rent', '$' .. Items.weeklyRoomRent(c) .. L('/нед','/wk'), L('путеводитель','guidebook'), false)
          t = t .. (k == 1 and L(' Записано: ', ' Noted: ') or ', ') .. W.title(c)
        end
        if #l > 0 then t = t .. '.' end
      end
    end
    Goods.line = L(d[2], d[3]) .. '. ' .. t
    V.err = Goods.line
    return true
  end)
end
-- is the thing at work now: in the bag, or kept at home if it is a thing for the house
local function works(id, lock)
  if (Items.bag[id] or 0) > 0 then return 'bag' end
  if G[id].home and lock and (lock[id] or 0) > 0 then return 'home' end
end
local function locker()
  local c, p = W.S(V.hero), V.person
  if not c or p.housing == 'none' or p.homeCid ~= c then return nil end
  local st = Store.activeTownId == c and Store.activeTownData or Store.swapActiveTown(c)
  return st and st.locker
end
function Goods.bonus(kind)
  local n = 0
  for id, q in pairs(Items.bag) do if q > 0 and G[id] then n = n + (G[id][kind] or 0) end end
  return min(n, 30)
end
function Goods.has(kind) for id, q in pairs(Items.bag) do if q > 0 and G[id] and G[id][kind] then return true end end return false end
function Goods.liking(id, tr)
  local g = G[id]
  return g.like and g.like:find(tostring(tr), 1, true) and 2 or (id + tr) % 5 == 0 and 0 or 1, CAT[id][6]
end
function Goods.gifts() local l = {}; for id, q in pairs(Items.bag) do if q > 0 and G[id] and G[id].g then l[#l + 1] = id end end; table.sort(l, function(a, b) return CAT[a][6] == CAT[b][6] and a < b or CAT[a][6] > CAT[b][6] end); return l end
function Goods.tip(cid)
  local t = W.Cities()[cid]
  for _, d in ipairs(CAT) do
    local g = G[d[1]]
    if g and g.here == cid % 10 then return L('«Берите наше, местное: ' .. V.lower(d[2]) .. '. В других городах отдадут почти вдвое дороже».', '"Take our own: ' .. V.lower(d[3]) .. '. Elsewhere it goes for nearly twice as much."') end
  end
end

-- ---------------------------------------------------------------- every week
local HOOK = {}
function Goods.week(p, led)
  local lock, sum, craft = locker(), { mood = 0, stress = 0, health = 0, energy = 0, cash = 0, satiety = 0 }, {}
  local t = W.city(V.hero)
  local heat, m = V.heat(V.hero), V.current()
  local j = V.Jobs and V.Jobs.current
  for id = FIRST, #CAT do
    local g = G[id]
    local at = g.k ~= 'now' and works(id, lock)
    if at then
      local on = not (g.hot and heat < 24) and not (g.cold and heat > 0) and not (g.hands and not (j and (j.load or 1) >= 2)) and not (g.water and not (t and wet(t))) and not (g.home and not lock)
      if on then
        for k, v in pairs(g.wk or {}) do sum[k] = sum[k] + v end
        if g.craft and (g.craft[2] <= 2 or now() % (g.craft[2] * 7) < 7) then craft[#craft + 1] = g.craft[1] end
        if g.bad and dice(100) <= g.bad[1] then Scene.fx(p, g.bad[2], {}); V.log(L('Вещи','Things'), T(g.bad[3])) end
      end
      if at == 'bag' then
        local gone = g.lose and dice(100) <= g.lose[1] and not (g.lose.city and (not t or t.class < g.lose.city)) and not (V.jailed and V.jailed())
        if gone then Goods.take(id); V.log(L('Вещи','Things'), T(g.lose[2])); if led then led.note = T(g.lose[2]) end
        else
          Goods.w[id] = (Goods.w[id] or g.n or 50) - 1
          if Goods.w[id] <= 0 then
            Goods.take(id)
            V.log(L('Вещи','Things'), L(CAT[id][2], CAT[id][3]) .. (g.dep == 4 and L(': прочитано и отдано соседям.', ': read and given to the neighbours.') or id and g.warm and L(': завяло.', ': withered.') or g.dep == 5 and L(': закончилось.', ': used up.') or L(': отслужило своё.', ': has served its time.')))
          end
        end
      end
    end
  end
  -- a house full of things helps, but not without end
  p.mood = clamp((p.mood or 60) + clamp(sum.mood, -5, 7), 0, 100); p.stress = clamp((p.stress or 0) + clamp(sum.stress, -7, 5), 0, 100)
  if sum.health > 0 then Hero.heal(p, min(2, sum.health)) end
  p.energy = clamp(p.energy + clamp(sum.energy, -8, 8), 0, 100); p.satiety = clamp((p.satiety or 50) + clamp(sum.satiety, 0, 14), 0, 100)
  local c = sum.cash + (Goods.cents or 0)
  local whole = c >= 0 and fl(c) or -fl(-c)
  Goods.cents = c - whole; p.cash = max(0, p.cash + whole)
  for k = 1, min(2, #craft) do if Hero.craftLevel(p, craft[k]) < 45 then Hero.gainCraft(p, craft[k], 1) end end
  local mon = month()
  for k in pairs(Goods.sold) do if tonumber(k:match('^%d+:(%d+)')) ~= mon then Goods.sold[k] = nil end end
end
local step, risk = Hero.stepEnergy, Hero.illnessRisk
function Hero.stepEnergy(p, c) local e = step(p, c); if (Items.bag[FIRST + 10] or 0) > 0 then e = math.ceil(e * 0.85) end; return e end
function Hero.illnessRisk(p, kind)
  local r, why = risk(p, kind)
  local m = V.current()
  if (m == 12 or m <= 2) and ((Items.bag[FIRST + 11] or 0) > 0 or Goods.has('warmth')) then r = max(1, r - 2) end
  return r, why
end

-- ---------------------------------------------------------------- second-hand
function Goods.used(cid)
  local l, t, mon = {}, W.Cities()[cid], month()
  if not t or t.ghost then return l end
  for k = 1, t.class + 1 do
    local id = FIRST - 1 + roll(cid * 41 + k * 17, mon + 3, COUNT)
    for _ = 1, COUNT do local g, d = G[id], CAT[id]; if g.k == 'keep' and g.n >= 30 and not g.here and d[6] >= 5 and V.year >= d[7] and not (d[10] and V.year > d[10] + 25) then break end; id = id >= #CAT and FIRST or id + 1 end
    local key = cid .. ':' .. mon .. ':' .. id
    if not Goods.sold[key] then Goods.sold[key] = nil; local dup; for _, o in ipairs(l) do dup = dup or o.id == id end; if not dup then l[#l + 1] = { id = id, key = key, pr = max(1, round(CAT[id][6] * (0.3 + roll(id + cid, mon, 20) / 100))), dud = roll(id * 3 + cid, mon + 1, 100) <= 22 } end end
  end
  return l
end
function Goods.buyUsed(cid, u)
  local p, d, g = V.person, CAT[u.id], G[u.id]
  if p.cash < u.pr then return false, L('Не хватает денег','Not enough money') end
  if (Items.bag[u.id] or 0) > 0 then return false, L('Такая вещь у вас уже есть.', 'You already have one.') end
  if not g.home and not Items.canWear(u.id) and (Hero.curWeight(p) + d[4] > Hero.maxWeight(p) or Hero.curVolume(p) + d[5] > Hero.maxVolume(p)) then return false, L('Не помещается в багаж.', 'Does not fit in your bag.') end
  return App.tx(function()
    p.cash = p.cash - u.pr; Goods.sold[u.key] = 1
    if g.home then local st = Store.swapActiveTown(cid); st.locker[u.id] = (st.locker[u.id] or 0) + (u.dud and 0 or 1); st.dirty = true
    elseif not u.dud then Items.bag[u.id] = 1; Goods.w[u.id] = max(4, fl(g.n / 2)) end
    V.err = u.dud and L('Дома вещь развалилась на части, причём на лишние. Продавца уже не найти.', 'At home it fell into parts, some of them spare. The seller is gone.') or g.home and L('Куплено и отправлено на хранение («Жильё»).', 'Bought and put in storage (Housing).') or L('Повезло: ещё послужит.', 'Lucky: it will serve a while.')
    return true
  end)
end

-- ---------------------------------------------------------------- the shop
local function shop()
  local cid, t, p = W.S(V.hero), W.city(V.hero), V.person
  if not cid or not t then V.screen = 'place'; return end
  local st = Goods.restock(Store.swapActiveTown(cid))
  local noShop = t.class == 1 and not Civic.has(t, 19)
  V.header(noShop and L('У соседей', 'From the neighbours') or L('Магазины', 'Shops'), L('Багаж ','Bag ') .. Hero.curWeight(p) .. '/' .. Hero.maxWeight(p) .. L(' кг, ',' kg, ') .. Hero.curVolume(p) .. '/' .. Hero.maxVolume(p) .. L(' л · касса $',' L · till $') .. (st.cash or 0))
  local by = { {}, {}, {}, {}, {}, {}, {}, {} }
  for _, d in ipairs(CAT) do
    if V.year >= d[7] and ((st.stock[d[1]] or 0) > 0 and Items.sold(t, d[1]) or Items.hasItem(d[1])) then local l = by[Goods.dep(d[1])]; l[#l + 1] = d end
  end
  local second = Goods.used(cid)
  by[8] = second
  Goods.d = Goods.d or 1
  for k = 1, 8 do
    local x, y = 8 + (k - 1) % 4 * 117, 68 + fl((k - 1) / 4) * 45
    V.btn(x, y, 113, 41, T(DEP[k]) .. ' ' .. #by[k], function() Goods.d = k; V.page = 1 end)
    if k == Goods.d then V.ink(x + 5, y + 35, 103, 4) end
  end
  local list = by[Goods.d]
  if #list == 0 then
    V.wrap(t.ghost and L('Полки пусты: товар сюда не довозят.', 'Empty shelves: nothing gets delivered here.') or L('В этом месяце здесь пусто. Новый привоз первого числа, а в другом городе полки другие.', 'Nothing here this month. New goods come on the first, and another town has other shelves.'), 190, 444, 26)
  end
  local a, b = V.pager(634, #list, 5)
  for k = a, b do
    local y = 162 + (k - a) * 93
    V.card(8, y, 464, 88)
    if Goods.d == 8 then
      local u = list[k]; local d = CAT[u.id]
      V.bold(16, y + 5, L(d[2], d[3]), 300, 19); V.text(318, y + 7, L('новая $', 'new $') .. Items.localPrice(t, d), 146, 16, true)
      V.text(16, y + 28, Items.note(u.id), 446, 16)
      V.text(16, y + 58, L('подержанная, без гарантии', 'used, no promises'), 320, 16)
      V.btn(344, y + 46, 126, 40, L('Купить $', 'Buy $') .. u.pr, function() local ok, m = Goods.buyUsed(cid, u); if not ok then V.err = m end end)
    else
      local d = list[k]; local id = d[1]
      local pr, qty, has, g = Items.localPrice(t, d), st.stock[id] or 0, Items.hasItem(id), G[id]
      local tag = g and (pr <= d[6] * 0.8 and L(' · дёшево', ' · cheap') or pr >= d[6] * 1.25 and L(' · дорого', ' · dear')) or ''
      V.bold(16, y + 5, L(d[2], d[3]), 270, 19)
      V.text(288, y + 7, d[4] .. L(' кг · ',' kg · ') .. d[5] .. L(' л',' L') .. tag, 178, 16, true)
      V.text(16, y + 28, Items.note(id), 446, 16)
      local left = has and g and g.n and Goods.w[id]
      V.text(16, y + 58, (qty > 0 and qty .. L(' шт.',' left') or '') .. (left and L(' нед. ', ' wk ') .. left or has and (Items.worn(id) and L(' надето',' worn') or L(' есть',' owned')) or ''), 120, 16)
      local now1 = g and g.k == 'now'
      if has and now1 then V.btn(138, y + 46, 100, 40, L('Применить','Use'), function() Goods.use(id) end)
      elseif qty > 0 and not d[9] and not now1 then
        V.btn(138, y + 46, 100, 40, L('На склад','Store it'), function()
          local ok, msg = Items.buy(cid, id, true); V.err = ok and L('Куплено и отправлено на хранение («Жильё»).', 'Bought and put in storage (Housing).') or msg
        end)
      end
      if has and not d[9] then V.btn(241, y + 46, 114, 40, L('Продать $','Sell $') .. Goods.payout(t, id), function() local ok, msg = Items.sell(cid, id); V.err = not ok and (msg or L('Не берут.', 'Not bought here.')) or nil end) end
      if qty > 0 then V.btn(358, y + 46, 112, 40, L('Купить $','Buy $') .. pr, function() local ok, msg = Items.buy(cid, id, false); if not ok then V.err = msg end end) end
    end
  end
  V.bottom(V.go('place'))
end

local function reset() Goods.w, Goods.sold, Goods.cents, Goods.d, Goods.line = {}, {}, 0, 1, nil end
App.reg('goods', {
  reset = reset, week_end = Goods.week,
  extra = function() local s = {}; for k in pairs(Goods.sold) do s[#s + 1] = k end; return { w = Goods.w, s = s, c = round((Goods.cents or 0) * 100) } end,
  setExtra = function(x) reset(); Goods.w = x.w or {}; for _, k in ipairs(x.s or {}) do Goods.sold[k] = 1 end; Goods.cents = (x.c or 0) / 100 end,
  screens = { shop = shop },
})
