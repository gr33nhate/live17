-- Things and the bag, the shops, the hero's own vehicles and their repair (the old game's src/05_items_housing.lua,
-- src/30_goods.lua, src/19_market.lua and src/48_repair.lua, the texts carried over as they were).
-- The rules are the new ones: a thing is sold only where a building that sells it stands (food: a market, a farm, a
-- shop; medicine: a pharmacy or a doctor; the rest: a shop), the price follows the town, every payment goes through
-- S.pay to the owners or the residents of the town, and a shop buys only while its owners have the money.
-- What is kept: hero.things[id] = how many are carried (worn ones too), and S.st.gear = { w = weeks a thing has left,
-- off = things taken off on purpose, loc[town * 100 + id] = kept at home there, b = bought this month by town and
-- thing, used = second-hand things taken this month, bag = the kind of bag 0..4, mech = knowledge of machines,
-- cars = { { m = make, c = condition 1..10, t = the town it stands in, w = wear } }, car = the one in use,
-- cs = vehicle notices looked at (1) or bought (2) this fortnight }.
-- The catalogue lies in the data section; IDX keeps what is asked about every thing at once:
-- department, smallest town, how often seen, first year, last year, price in cents, weight in tenths of a kg, volume
-- in tenths of a litre, weeks of service, and letters: x old thing, n used at once, k kept, f only a present,
-- g can be given, H for the house, S southern, E from the sea, W of the warm months, Z of the south only, M made in
-- towns with works, h<digit> the pride of every tenth town, o<sign> where it is worn, b<digit> a bag.
local S = Sim
local L, K, W, Town, Hero, A, U, Scene = S.L, S.K, S.W, S.Town, S.Hero, S.A, S.U, S.Scene
local scr = U.screens
local min, max, clamp = math.min, math.max, S.clamp
local Th = {}
S.Things = Th
local IDX = {
'1 1 100 1850 9999 24 5 7 0 x', '5 2 100 1850 9999 30 1 2 0 x', '2 1 100 1850 9999 440 12 25 0 xo1', '2 2 100 1850 9999 1120 14 30 0 xo1',
'3 1 100 1850 9999 720 25 30 0 x', '4 2 100 1850 9999 360 8 10 0 x', '6 2 100 1850 9999 960 28 60 0 x', '6 3 100 1925 9999 2200 65 120 0 x',
'6 2 100 1910 9999 880 32 40 0 x', '3 3 100 2000 9999 2600 2 3 0 x', '6 1 100 1850 9999 320 4 0 0 xb1', '6 2 100 1910 9999 640 8 0 0 xb2',
'6 2 100 1920 9999 1360 16 0 0 xb3', '6 3 100 1955 9999 2480 26 0 0 xb4', '5 1 100 1850 9999 240 7 10 0 xo3', '5 3 100 1930 9999 1920 4 4 0 xo4',
'2 1 100 1850 9999 880 18 35 0 xo2', '1 1 95 0 9999 40 4 5 0 n', '1 1 55 0 9999 80 7 8 0 nE', '1 2 45 1870 9999 160 10 14 0 ngS',
'1 2 70 0 9999 120 2 3 0 ng', '1 1 70 0 9999 80 1 2 0 ng', '1 2 75 1860 9999 160 4 8 0 ng', '1 1 50 0 9999 160 9 7 0 ng',
'1 2 65 0 9999 200 12 10 0 ng', '1 1 70 0 9999 120 8 7 0 ng', '1 1 80 0 9999 120 2 3 0 ng', '2 1 70 0 9999 560 16 30 45 kMo5',
'2 1 60 0 9999 240 5 12 30 kMo6', '2 2 55 0 9999 360 3 40 40 kgMo7', '2 2 45 0 9999 320 1 2 50 kgMo8', '2 1 75 0 9999 160 6 15 50 k',
'2 1 55 0 9999 120 1 8 24 kZo7', '2 2 60 1860 9999 280 2 2 10 kg', '2 1 65 0 9999 200 3 4 35 k', '3 2 45 0 9999 640 18 80 200 kM',
'3 2 45 1898 1965 1360 70 200 250 kH', '3 1 55 1926 9999 1200 50 140 250 kHM', '3 2 60 1951 9999 3400 140 600 300 kH', '3 1 50 1870 9999 1520 90 250 260 kHM',
'3 1 55 0 9999 240 8 15 150 kgM', '3 2 40 1895 9999 1280 11 16 180 k', '3 1 65 1893 1975 320 20 50 120 kHM', '3 1 55 0 9999 160 30 100 120 kgH',
'3 1 40 0 9999 80 32 90 500 kg', '3 2 50 1905 9999 960 1 1 220 kgMo0', '3 1 65 0 9999 200 10 30 70 k', '4 1 70 0 9999 200 15 20 3 kgM',
'4 1 60 0 9999 120 3 3 12 kgM', '4 1 55 0 9999 280 6 8 12 kM', '4 1 55 0 9999 320 9 10 12 kM', '4 2 45 0 9999 480 14 15 14 kM',
'4 1 60 0 9999 200 7 9 14 kg', '4 2 45 1895 9999 360 8 10 12 kM', '4 1 65 1850 9999 120 3 4 0 n', '5 1 70 0 1962 160 3 3 0 n',
'5 1 70 1936 9999 240 1 1 6 k', '5 1 65 1840 9999 120 4 4 5 kE', '5 1 70 1860 9999 200 1 1 0 n', '5 2 45 1890 9999 240 1 1 0 n',
'5 1 80 1865 9999 160 3 6 0 nM', '6 1 80 0 9999 80 2 3 12 ko9', '6 1 60 1900 9999 240 4 4 60 kM', '6 1 60 1907 9999 280 8 13 80 kM',
'7 1 70 0 9999 80 3 20 1 fgW', '7 1 60 0 9999 160 5 12 0 ngM', '7 2 45 0 9999 280 3 6 150 fgM', '7 2 40 0 9999 1200 1 1 400 kgMoa',
'7 1 80 1860 9999 80 0 0 0 n', '7 1 100 0 9999 120 5 6 0 ngh0', '7 1 100 0 9999 80 2 3 200 fgh1', '7 1 100 0 9999 200 15 16 0 ngh2',
'7 1 100 0 9999 360 1 2 60 kgh3o8', '7 1 100 0 9999 320 6 10 300 fgh4', '7 1 100 0 9999 240 4 4 0 ngh5', '7 1 100 0 9999 400 5 12 80 kgh6o8',
'7 1 100 0 9999 280 2 2 200 kgh7', '7 1 100 0 9999 160 8 8 0 ngh8', '7 1 100 0 9999 480 11 10 300 kgh9', }
local GOODS = S.data({
  {{'Провизия (1 дн.)','Rations (1 day)'},{'Ужин в дороге или без денег','A supper on the road or when broke'}},
  {{'Лекарство','Medicine'},{'Снимает одну ступень болезни','Cures one stage of illness'}},
  {{'Рабочая спецовка','Work clothes'},{'Смена на ногах: -4 усталости','Physical shift: -4 fatigue'}},
  {{'Деловой костюм','Formal suit'},{'Приём на службу в контору: +6 баллов','Office job interview: +6 points'}},
  {{'Набор инструмента','Tool kit'},{'Ремесло растёт быстрее на +1 за смену','Trade skill: +1 more per shift'}},
  {{'Учебник механики','Mechanics manual'},{'Механика растёт на +1 за смену','Mechanics skill: +1 more per shift'}},
  {{'Палатка и спальник','Tent & bedroll'},{'Ночлег в пути, в дождь и холод','Shelter for the night on the road'}},
  {{'Складная лодка','Folding boat'},{'Открывает водные маршруты','Opens routes across water'}},
  {{'Запчасти к мотору','Engine parts'},{'Ремонт своей машины в дороге','Repairs your own vehicle'}},
  {{'Мобильный телефон','Mobile phone'},{'Звонок в больницу издалека','Call a hospital from afar'}},
  {{'Наплечная сумка +8л','Shoulder bag +8L'}},
  {{'Городской ранец +18л','City pack +18L'}},
  {{'Походный рюкзак +40л','Hiking pack +40L'}},
  {{'Экспедиционный +65л','Expedition +65L'}},
  {{'Трость','Walking cane'},{'Хромота: шаг легче','Limp: walking costs less'}},
  {{'Слуховой аппарат','Hearing aid'},{'Глухота: разговоры без штрафа','Deafness: normal conversations'}},
  {{'Тёплое пальто','Warm coat'},{'Зимой реже простужаетесь','Fewer winter colds'}},
  {{'Пирожки с рынка','Market pies'},{'Сытость +24. Изредка с сюрпризом','Food +24. Now and then with a surprise'},fx={food=24,mood=3},risk={9,{energy=-10,health=-5},{'Начинка была старше вас. Живот против.','The filling was older than you. The stomach objects.'}}},
  {{'Копчёная рыба','Smoked fish'},{'Сытость +38, потом жажда: бодрость -3','Food +38, then thirst: energy -3'},fx={food=38,mood=2,energy=-3}},
  {{'Апельсины','Oranges'},{'Здоровье +2, настроение +4. На севере дороги','Health +2, mood +4. Dear in the north'},fx={food=8,mood=4,health=2},like='136'},
  {{'Кофе в зёрнах','Coffee beans'},{'Бодрость +16, нервы +5','Energy +16, stress +5'},fx={stress=5,energy=16},like='2456'},
  {{'Травяной чай','Herbal tea'},{'Нервы -9, клонит в сон: бодрость -3','Stress -9, makes you sleepy: energy -3'},fx={stress=-9,energy=-3},like='14'},
  {{'Коробка конфет','Box of sweets'},{'Для подарка. Или самому: настроение +7','A present. Or for yourself: mood +7'},fx={food=8,mood=7},risk={12,{stress=4,health=-2},{'Зуб напомнил о себе.','A tooth made itself known.'}},like='1356'},
  {{'Мёд в горшочке','Pot of honey'},{'Здоровье +3, сытость +10. Хороший подарок','Health +3, food +10. A good present'},fx={food=10,health=3},like='1246'},
  {{'Бутылка вина','Bottle of wine'},{'Нервы -12, настроение +8, здоровье -2','Stress -12, mood +8, health -2'},fx={mood=8,stress=-12,energy=-6,health=-2},like='1356'},
  {{'Крепкая настойка','Strong bitters'},{'Нервы -20, здоровье -4. Утром стыдно','Stress -20, health -4. Shame in the morning'},fx={mood=6,stress=-20,energy=-14,health=-4},risk={18,{mood=-8,cash=-120},{'Наутро не нашлось шляпы и $3.','In the morning a hat and $3 were missing.'}},like='25'},
  {{'Табак и трубка','Tobacco and pipe'},{'Нервы -10, здоровье -3','Stress -10, health -3'},fx={stress=-10,health=-3},like='26'},
  {{'Крепкие сапоги','Sturdy boots'},{'Пешком легче на 15%. Первую неделю жмут','Walking 15% easier. They pinch at first'},start={stress=4,energy=-4}},
  {{'Тёплое бельё','Warm underwear'},{'Зимой реже болеете. Летом лежит без дела','Fewer winter colds. Idle in summer'}},
  {{'Модная шляпа','Fashionable hat'},{'Обаяние +10%. Её уносит ветром','Charm +10%. The wind takes it away'},lose={5,{'Ветер примерил вашу шляпу и ушёл в ней.','The wind tried on your hat and left in it.'}},like='56',charm=10},
  {{'Шёлковый платок','Silk scarf'},{'Обаяние +6%, желанный подарок','Charm +6%, a welcome present'},like='1356',charm=6},
  {{'Зонт','Umbrella'},{'Нервы -1 в неделю. Любит оставаться в гостях','Stress -1 a week. Likes to stay behind'},wk={stress=-1},lose={8,{'Зонт остался в чужой прихожей. Ему там лучше.','The umbrella stayed in somebody\'s hall. It is happier there.'}}},
  {{'Белая панама','White sun hat'},{'В жару бодрость +4 в неделю','In the heat energy +4 a week'},wk={energy=4},hot=true},
  {{'Духи или одеколон','Scent or cologne'},{'Обаяние +12%, 10 недель. Чихают не все','Charm +12%, 10 weeks. Not everybody sneezes'},like='1356',charm=12},
  {{'Бритвенный набор','Shaving set'},{'Собеседование +2. Иногда порезы','Job interviews +2. Cuts at times'},bad={8,{mood=-2,health=-1},{'Порезались, пока спешили выглядеть лучше.','You cut yourself hurrying to look better.'}},job=2},
  {{'Гитара','Guitar'},{'Настроение +3 в неделю, нужна музыканту. Соседи против','Mood +3 a week, good for a musician. The neighbours disagree'},wk={mood=3,stress=-2},bad={10,{stress=5},{'Соседи постучали в такт. Потом не в такт.','The neighbours knocked in time. Then out of time.'}},music=true},
  {{'Граммофон','Gramophone'},{'Дома: настроение +4, пластинки $0.5','At home: mood +4, records $0.5'},wk={mood=4,stress=-2,cash=-20}},
  {{'Радиоприёмник','Radio set'},{'Дома: настроение +3. Новости: нервы +1','At home: mood +3. The news: stress +1'},wk={mood=3,stress=1}},
  {{'Телевизор','Television'},{'Дома: настроение +5, бодрость -3','At home: mood +5, energy -3'},wk={mood=5,energy=-3}},
  {{'Швейная машинка','Sewing machine'},{'Дома: $2.5 в неделю, бодрость -4','At home: $2.5 a week, energy -4'},wk={energy=-4,cash=100},craft=12},
  {{'Шахматы','Chess set'},{'Нервы -2 в неделю. Проигрывать обидно','Stress -2 a week. Losing hurts'},wk={stress=-2},bad={10,{mood=-3},{'Мат в семь ходов от ребёнка соседа.','Mated in seven moves by the neighbour\'s child.'}},like='246'},
  {{'Фотоаппарат','Camera'},{'Снимки: настроение +2, $1 в неделю, плёнка','Photos: mood +2, $1 a week, film'},wk={mood=2,cash=40},lose={1,{'Фотоаппарат украли. Вор попал в кадр, но кадр был у вора.','The camera was stolen. The thief was in the picture, but he had the picture.'}},craft=5},
  {{'Примус','Paraffin stove'},{'Дома: еда дешевле на $1 в неделю. Бывает, вспыхнет','At home: $1 a week off food. It may flare'},wk={cash=40},bad={3,{stress=8,health=-7},{'Примус вспыхнул. Бровь отрастёт.','The stove flared up. The eyebrow will grow back.'}}},
  {{'Фикус в горшке','Potted fig'},{'Дома: настроение +1. Сохнет без вас','At home: mood +1. Dries up without you'},wk={mood=1},lose={2,{'Фикус сбросил листья. Говорят, из-за сквозняка. Или из-за вас.','The fig shed its leaves. A draught, they say. Or you.'}},like='14'},
  {{'Кот в корзинке','Cat in a basket'},{'Нервы -3, настроение +3. Ест на $0.7 в неделю','Stress -3, mood +3. Eats $0.7 a week'},wk={mood=3,stress=-3,cash=-28},bad={9,{mood=1,energy=-5},{'Кот в три часа ночи вспомнил о важном.','At three in the morning the cat remembered something important.'}},lose={1,{'Кот ушёл по делам. Когда вернётся, не сказал.','The cat left on business and did not say when he would be back.'}},like='14'},
  {{'Наручные часы','Wrist watch'},{'Собеседование +3, нервы -1. Любят воров','Interviews +3, stress -1. Thieves like them'},wk={stress=-1},lose={2,{'В толпе спросили, который час. Часов уже не было.','In the crowd somebody asked the time. The watch was gone.'},2},like='256',job=3},
  {{'Удочка','Fishing rod'},{'У воды: сытость +12 в неделю, нервы -2','By water: food +12 a week, stress -2'},wk={food=12,stress=-2},bad={12,{mood=-2},{'Поймали сапог. Левый. Прошлый тоже был левый.','You caught a boot. A left one. So was the last.'}},water=true},
  {{'Роман в трёх томах','Novel in three volumes'},{'Настроение +5 три недели, недосып','Mood +5 for three weeks, too little sleep'},wk={mood=5,stress=-3,energy=-4},like='134'},
  {{'Сборник анекдотов','Book of jokes'},{'Шутки удаются чаще: +20%. За 12 недель приедаются','Jokes work more often: +20%. Stale in 12 weeks'},like='35',joke=20},
  {{'Самоучитель счетовода','Accounting self-taught'},{'Учёт +1 в неделю, 12 недель. Бодрость -3','Accounting +1 a week, 12 weeks. Energy -3'},wk={energy=-3},craft=1},
  {{'Домашний лечебник','Home doctor'},{'Лечебное дело +1, 12 недель. Находите у себя всё','Medicine +1, 12 weeks. You find everything in yourself'},wk={stress=2},craft=1},
  {{'Свод законов','Code of laws'},{'Право +1 в неделю, 14 недель. Усыпляет','Law +1 a week, 14 weeks. Sends you to sleep'},wk={mood=-1,stress=-1},craft=1},
  {{'Поваренная книга','Cookery book'},{'Кухня +1, сытость +4 в неделю. Бывают опыты','Cooking +1, food +4 a week. Experiments happen'},wk={food=4},bad={10,{food=-5,health=-2},{'Суп по новому рецепту пришлось похоронить.','The soup from the new recipe had to be buried.'}},like='135',craft=1},
  {{'Учебник электрика','Electrician\'s manual'},{'Электрика +1 в неделю, 12 недель. Бьёт током','Electrics +1 a week, 12 weeks. Gives shocks'},wk={energy=-2},bad={8,{health=-3},{'Вы проверили главу о напряжении лично.','You checked the chapter on voltage in person.'}},craft=1},
  {{'Путеводитель','Guidebook'},{'Рассказывает о двух соседних городах','Tells about two towns nearby'},fx={mood=2},guide=true},
  {{'Микстура доктора Флока','Dr Flock\'s mixture'},{'Здоровье +8 или -6. Доктор сам не пробовал','Health +8 or -6. The doctor has not tried it'},fx={health=8},risk={45,{mood=-4,health=-14},{'Микстура оказалась краской. Хорошей, стойкой.','The mixture turned out to be paint. Good, lasting paint.'}}},
  {{'Витамины','Vitamins'},{'Здоровье +1 в неделю, 6 недель','Health +1 a week, 6 weeks'},wk={health=1}},
  {{'Рыбий жир','Cod-liver oil'},{'Здоровье +1, настроение -2, 5 недель','Health +1, mood -2, 5 weeks'},wk={mood=-2,health=1}},
  {{'Успокоительные капли','Calming drops'},{'Нервы -25, бодрость -12','Stress -25, energy -12'},fx={stress=-25,energy=-12}},
  {{'Порошок бодрости','Pep powder'},{'Бодрость +35, потом здоровье -5, нервы +10','Energy +35, then health -5, stress +10'},fx={stress=10,energy=35,health=-5}},
  {{'Бинты и йод','Bandages and iodine'},{'Здоровье +5. Щиплет: настроение -1','Health +5. Stings: mood -1'},fx={mood=-1,health=5}},
  {{'Рабочие перчатки','Work gloves'},{'Физический труд: нервы -2 в неделю, 12 недель','Manual work: stress -2 a week, 12 weeks'},wk={stress=-2,energy=2},hands=true},
  {{'Карманный фонарь','Pocket torch'},{'Ночью реже грабят','Fewer robberies at night'},safe=true},
  {{'Термос','Vacuum flask'},{'В мороз бодрость +5 в неделю. Бьётся','In frost energy +5 a week. It breaks'},wk={energy=5},lose={4,{'Термос звякнул изнутри. Это были его последние слова.','The flask tinkled inside. Those were its last words.'}},cold=true},
  {{'Букет цветов','Bunch of flowers'},{'Подарок. Через неделю завянет','A present. Withers in a week'},like='1356'},
  {{'Игрушка','Toy'},{'Дети дома: близость +6. Всем прочим тоже можно','Children at home: closeness +6. Others may like it too'},fx={mood=3},like='15',kids=6},
  {{'Фарфоровая чашка','Porcelain cup'},{'Подарок для своих. Хрупкая','A present for friends. Fragile'},lose={2,{'Чашка разбилась на счастье. Чьё, неясно.','The cup broke for good luck. Whose, is not clear.'}},like='146'},
  {{'Серебряная брошь','Silver brooch'},{'Дорогой подарок. Обаяние +8%. Заметна ворам','A dear present. Charm +8%. Thieves notice'},lose={2,{'Брошь расстегнулась. Или её расстегнули.','The brooch came undone. Or was undone.'},2},like='1356',charm=8},
  {{'Лотерейный билет','Lottery ticket'},{'Выигрывает каждый седьмой. Обычно сосед','One in seven wins. Usually a neighbour'},lottery=true},
  {{'Печатный пряник','Stamped gingerbread'},{'Местная гордость. В других городах дороже','Local pride. Dearer elsewhere'},fx={food=16,mood=6},like='135'},
  {{'Глиняная свистулька','Clay whistle'},{'Местная гордость. Соседи её не любят','Local pride. The neighbours hate it'},like='35'},
  {{'Круг сыра','Wheel of cheese'},{'Местная гордость. Сытость +45, запах','Local pride. Food +45, and the smell'},fx={food=45,mood=-1,health=1},like='126'},
  {{'Кружевной воротник','Lace collar'},{'Местная гордость. Обаяние +8%','Local pride. Charm +8%'},like='1456',charm=8},
  {{'Резная шкатулка','Carved box'},{'Местная гордость. Мастерам нравится','Local pride. Masters like it'},like='246'},
  {{'Горный бальзам','Mountain balm'},{'Местная гордость. Здоровье +4, нервы -8, хмель','Local pride. Health +4, stress -8, tipsy'},fx={stress=-8,energy=-5,health=4},like='256'},
  {{'Вязаная шаль','Knitted shawl'},{'Местная гордость. Зимой теплее, обаяние +4%','Local pride. Warm in winter, charm +4%'},like='14',charm=4,warmth=true},
  {{'Складной нож','Clasp knife'},{'Местная гордость. Собеседник уважает','Local pride. Commands respect'},like='25',safe=true},
  {{'Варенье из морошки','Cloudberry jam'},{'Местная гордость. Настроение +8, сытость +12','Local pride. Mood +8, food +12'},fx={food=12,mood=8},like='13456'},
  {{'Хрустальный шар','Crystal ball'},{'Местная гордость. Будущее видно плохо','Local pride. The future is hazy'},wk={mood=1},bad={6,{stress=4},{'В шаре показалось ваше лицо. Усталое.','Your face appeared in the ball. A tired one.'}},like='36'},
})
local CARS = S.data({
  { {'Велосипед «Стриж»','"Swift" bicycle'}, {'легко и без сена','light, needs no hay'}, k='cart', from=1890, to=2100, cost=880, per=4, tire=3, fare=0, brk=0, kg=10, l=15, w={12,10,46,10}, s={{12,0,22,-16,40,-16,28,0,12,0,22,-16,20,-20,26,-20,22,-16,28,0,40,-16,46,0,39,-22,45,-24}}, i={} },
  { {'Телега','Farm cart'}, {'возит много, едет медленно','carries a lot, moves slowly'}, k='cart', from=0, to=1960, cost=1520, per=7, tire=1, fare=1, brk=0, kg=60, l=90, w={14,9,46,9}, s={{4,-10,58,-10,62,-22,2,-22,4,-10,4,-16,60,-16},{60,-14,74,-12}}, i={} },
  { {'Рессорная бричка','Sprung chaise'}, {'быстрая, для поездок','quick, made for travel'}, k='cart', from=0, to=1945, cost=2640, per=4, tire=1, fare=1, brk=0, kg=40, l=60, w={14,9,46,9}, s={{4,-10,58,-10,62,-22,2,-22,4,-10,4,-16,60,-16},{4,-22,8,-36,30,-38,34,-30,14,-22},{60,-14,74,-12}}, i={} },
  { {'Крытый фургон','Covered wagon'}, {'почти дом на колёсах','almost a house on wheels'}, k='cart', from=0, to=1945, cost=3520, per=7, tire=1, fare=1, brk=0, kg=120, l=190, w={14,9,46,9}, s={{4,-10,58,-10,62,-22,2,-22,4,-10,4,-16,60,-16},{4,-22,6,-38,20,-43,44,-43,58,-38,60,-22,44,-22,44,-43,20,-43,20,-22},{60,-14,74,-12}}, i={} },
  { {'«Форвард-Т»','Forward T'}, {'простая и живучая','simple and tough'}, k='car', from=1910, to=1930, cost=10400, per=3, tire=1, fare=1, brk=14, kg=90, l=140, w={15,8,56,8}, s={{2,-4,2,-15,14,-18,20,-33,46,-33,48,-18,70,-14,72,-4,2,-4,2,-10,72,-10},{19,-18,23,-27,32,-27,32,-18,19,-18},{35,-18,35,-27,42,-27,46,-18,35,-18}}, i={} },
  { {'«Лань»','Fallow'}, {'семейная легковая','a family car'}, k='car', from=1928, to=1952, cost=13600, per=2, tire=1, fare=1, brk=18, kg=110, l=170, w={15,8,56,8}, s={{2,-4,2,-15,14,-18,20,-33,46,-33,48,-18,70,-14,72,-4,2,-4,2,-10,72,-10},{19,-18,23,-27,32,-27,32,-18,19,-18},{35,-18,35,-27,42,-27,46,-18,35,-18}}, i={} },
  { {'«Волан Люкс»','Volant Luxe'}, {'быстрая и дорогая','fast and expensive'}, k='car', from=1932, to=1960, cost=24800, per=2, tire=1, fare=1, brk=24, kg=120, l=190, w={15,8,56,8}, s={{2,-4,2,-15,14,-18,20,-33,46,-33,48,-18,70,-14,72,-4,2,-4,2,-10,72,-10},{19,-18,23,-27,32,-27,32,-18,19,-18},{35,-18,35,-27,42,-27,46,-18,35,-18}}, i={} },
  { {'Полуторка «Битюг»','Percheron lorry'}, {'грузовик для дела','a lorry for business'}, k='car', from=1924, to=1962, cost=19200, per=3, tire=1, fare=2, brk=9, kg=320, l=520, w={14,8,58,8}, s={{2,-5,2,-30,42,-30,42,-5,2,-5,2,-22,42,-22,42,-14,2,-14},{44,-5,44,-28,58,-28,63,-16,72,-14,72,-5,44,-5},{48,-17,48,-24,56,-24,59,-17,48,-17}}, i={} },
  { {'Мотоцикл «Кузнечик»','Grasshopper motorcycle'}, {'дёшево и с ветром','cheap and breezy'}, k='car', from=1920, to=2100, cost=5600, per=2, tire=1, fare=1, brk=12, kg=15, l=20, w={12,10,46,10}, s={{12,0,22,-16,40,-16,28,0,12,0,22,-16,20,-20,26,-20,22,-16,28,0,40,-16,46,0,39,-22,45,-24}}, i={24,-12,14,9,18,-22,18,4} },
  { {'«Заря»','Dawn'}, {'надёжная городская','a reliable town car'}, k='car', from=1954, to=1986, cost=16800, per=2, tire=1, fare=1, brk=15, kg=120, l=200, w={15,8,56,8}, s={{2,-4,2,-15,14,-18,20,-29,42,-29,52,-18,70,-14,72,-4,2,-4,2,-10,72,-10},{19,-18,23,-27,32,-27,32,-18,19,-18},{35,-18,35,-27,42,-27,46,-18,35,-18}}, i={} },
  { {'«Кабан 4×4»','Boar off-roader'}, {'не боится бездорожья','not afraid of bad roads'}, k='car', from=1947, to=2100, cost=22400, per=2, tire=1, fare=1, brk=4, kg=170, l=260, w={15,8,56,8}, s={{2,-4,2,-15,14,-18,20,-33,46,-33,48,-18,70,-14,72,-4,2,-4,2,-10,72,-10},{19,-18,23,-27,32,-27,32,-18,19,-18},{35,-18,35,-27,42,-27,46,-18,35,-18}}, i={} },
  { {'«Пони»','Pony'}, {'крошечная, но своя','tiny, but your own'}, k='car', from=1958, to=1992, cost=10000, per=2, tire=1, fare=1, brk=20, kg=70, l=110, w={15,8,56,8}, s={{2,-4,2,-15,14,-18,20,-29,42,-29,52,-18,70,-14,72,-4,2,-4,2,-10,72,-10},{19,-18,23,-27,32,-27,32,-18,19,-18},{35,-18,35,-27,42,-27,46,-18,35,-18}}, i={} },
  { {'«Меридиан»','Meridian'}, {'дальняя дорога в радость','made for long roads'}, k='car', from=1978, to=2100, cost=28800, per=1, tire=1, fare=1, brk=16, kg=140, l=230, w={15,8,56,8}, s={{2,-4,2,-15,14,-18,20,-29,42,-29,52,-18,70,-14,72,-4,2,-4,2,-10,72,-10},{19,-18,23,-27,32,-27,32,-18,19,-18},{35,-18,35,-27,42,-27,46,-18,35,-18}}, i={} },
  { {'Грузовик «Атлант»','Atlas truck'}, {'возит целый цех','carries a whole workshop'}, k='car', from=1960, to=2100, cost=36000, per=2, tire=1, fare=2, brk=8, kg=650, l=1100, w={14,8,58,8}, s={{2,-5,2,-30,42,-30,42,-5,2,-5,2,-22,42,-22,42,-14,2,-14},{44,-5,44,-28,58,-28,63,-16,72,-14,72,-5,44,-5},{48,-17,48,-24,56,-24,59,-17,48,-17}}, i={} },
  { {'Плоскодонка','Punt'}, {'для озёр и тихих берегов','for lakes and quiet shores'}, k='boat', from=0, to=2100, cost=1200, per=9, tire=3, fare=0, brk=0, kg=40, l=60, w={}, s={{2,-8,70,-8,60,4,12,4,2,-8,12,-4,66,-4},{-2,8,8,6,18,8,28,6,38,8,48,6,58,8,70,6}}, i={} },
  { {'Парусная лодка','Sailing boat'}, {'ходит под парусом','goes under sail'}, k='boat', from=0, to=2100, cost=2960, per=6, tire=1, fare=0, brk=0, kg=70, l=110, w={}, s={{2,-8,70,-8,60,4,12,4,2,-8,12,-4,66,-4},{34,-8,34,-44,60,-12,34,-12,34,-40,14,-12,34,-12},{-2,8,8,6,18,8,28,6,38,8,48,6,58,8,70,6}}, i={} },
  { {'Катер «Чайка»','Seagull launch'}, {'самый быстрый на воде','the fastest on water'}, k='boat', from=1918, to=2100, cost=11200, per=3, tire=1, fare=1, brk=0, kg=90, l=140, w={}, s={{2,-8,70,-8,60,4,12,4,2,-8,12,-4,66,-4},{24,-8,28,-20,46,-20,50,-8,37,-8,37,-20},{-2,8,8,6,18,8,28,6,38,8,48,6,58,8,70,6}}, i={} },
  { {'Карета с кучером','Carriage and coachman'}, {'на виду у всего города','in view of the whole town'}, k='cart', from=0, to=1925, cost=9600, per=3, tire=1, fare=3, brk=0, kg=30, l=50, w={14,10,46,10}, s={{4,-10,58,-10,62,-26,2,-26,4,-10},{4,-26,10,-40,54,-40,62,-26},{18,-24,18,-14,34,-14,34,-24,18,-24},{60,-14,76,-12},{62,-30,70,-34}}, i={} },
})
-- sellers of used vehicles 1..8, what broke 9..12 (a wheel, a wheel, the engine, the engine), a ticket that lost 13..15, bags 16..20
local LINES = S.data({
  {'вдова аптекаря','the pharmacist\'s widow'}, {'отставной капитан','a retired captain'}, {'гараж на выезде','a garage at the edge of town'}, {'учитель физики','a physics teacher'},
  {'наследники','the heirs'}, {'фермер с холмов','a hill farmer'}, {'бывший таксист','a former cabman'}, {'комиссионер','a dealer'},
  {'Хлопок, и машина захромала. Колесо спустило.','A bang, and the car began to limp. A flat tyre.'},
  {'Колесо тихо вышло из игры. На нём написано «вечное».','A wheel quietly left the game. It says "everlasting" on it.'},
  {'Мотор кашлянул и замолчал, будто вспомнил обиду.','The engine coughed and fell silent as if it remembered an insult.'},
  {'Под капотом вздохнуло, и стало слышно кузнечиков.','Something sighed under the bonnet, and one could hear the grasshoppers.'},
  {'Мимо. Зато бумага хорошая.','No luck. But the paper is good.'}, {'Не хватило одной цифры. Как и всем.','One digit short. As for everybody.'},
  {'Выиграл билет справа от вашего.','The ticket next to yours won.'},
  {'Карманы','Pockets'}, {'Сумка через плечо','Shoulder bag'}, {'Городской ранец','City pack'}, {'Походный рюкзак','Hiking pack'}, {'Экспедиционный рюкзак','Expedition pack'},
})
local DEP = { {'Еда','Food'}, {'Одежда','Clothes'}, {'Дом','Home'}, {'Книги','Books'}, {'Аптека','Chemist'}, {'Дорога','Road'}, {'Подарки','Presents'}, {'С рук','Used'} }
local ILL = {'Вы заболели. Лежите дома или сходите к врачу.', 'You have fallen ill. Stay in bed or see a doctor.'}   -- the words of 40_hero
local WARM = {'Тёплая одежда уберегла от простуды.', 'Warm clothes have kept a cold away.'}
local LIT = { [0] = 0, 8, 18, 40, 65 }
local N = #IDX
local dep = 1                       -- the department that is open in the shop

-- ---------------------------------------------------------------------------------------------------- what is kept
local function gear()
  local st = S.st
  local g = st.gear
  if not g then g = { w = {}, off = {}, loc = {}, b = {}, used = {}, cars = {}, cs = {}, bag = 0, mech = 0, mon = 0 }; st.gear = g end
  return g
end
local function bagOf() local h = S.st.hero; local b = h.things; if not b then b = {}; h.things = b end; return b end
local function line(i) return S.T(LINES:get(i)) end
local function ix(id)
  local d, c, s, y, z, p, kg, l, n, f = IDX[id]:match('(%d+) (%d+) (%d+) (%d+) (%d+) (%d+) (%d+) (%d+) (%d+) (%S+)')
  return tonumber(d), tonumber(c), tonumber(s), tonumber(y), tonumber(z), tonumber(p), tonumber(kg), tonumber(l), tonumber(n), f
end
local function flag(id, f) return IDX[id]:find(f, -9) ~= nil end
local function slotOf(id) return IDX[id] and IDX[id]:match('o(%w)') end
local function name(id) return S.T(GOODS:get(id)[1]) end
local function dec(n) return n % 10 == 0 and tostring(n // 10) or n // 10 .. '.' .. n % 10 end
local function own(id) local n = S.st.hero.things; n = n and n[id]; return type(n) == 'number' and n or 0 end
-- what is worn lies on the hero and not in the bag: one thing for every place on the body
local function worn(id)
  local b, g, s = bagOf(), gear(), slotOf(id)
  if not s or own(id) <= 0 or g.off[id] then return false end
  for k in pairs(b) do if k < id and own(k) > 0 and not g.off[k] and slotOf(k) == s then return false end end
  return true
end
local function load()
  local kg, l = 0, 0
  for id in pairs(bagOf()) do
    local n = own(id)
    if IDX[id] and n > 0 then
      local _, _, _, _, _, _, w, v = ix(id)
      if worn(id) then n = n - 1 end
      kg, l = kg + w * n, l + v * n
    end
  end
  return kg, l
end
local function carNow() local g, h = gear(), S.st.hero; local v = g.cars[g.car or 0]; if v and v.t == h.town then return v end end
local function room()
  local h, g = S.st.hero, gear()
  local kg = 80 + 20 * (h.stats and h.stats[1] or 4) - (h.body and S.BodyParts.works(h, 'legs') >= 1 and 40 or 0)
  local l = 40 + LIT[g.bag] * 10
  local v = carNow()
  if v then local c = CARS:get(v.m); kg, l = kg + c.kg * 10, l + c.l * 10 end
  return kg, l
end
-- nil when one more of the thing can be carried, otherwise why not
local function full(id)
  local s = slotOf(id)
  if s and own(id) == 0 then
    local free = true
    for k in pairs(bagOf()) do if worn(k) and slotOf(k) == s then free = false end end
    if free then return end
  end
  local _, _, _, _, _, _, w, v = ix(id)
  local kg, l = load()
  local mk, ml = room()
  if kg + w > mk then return L('Перегруз по весу (нужна доставка/склад)', 'Too heavy (send to storage)') end
  if l + v > ml then return L('Не хватает места в сумке', 'Not enough bag volume') end
end
local function give(id, weeks)
  local b, g = bagOf(), gear()
  local n = own(id)
  b[id] = n + 1
  if n == 0 then
    local _, _, _, _, _, _, _, _, life = ix(id)
    if life > 0 then g.w[id] = weeks or life end
    if id == 4 then S.st.hero.dress = 100 end
  end
end
local function take(id)
  local b, g = bagOf(), gear()
  local n = own(id)
  if n <= 0 then return false end
  local _, _, _, _, _, _, _, _, life = ix(id)
  b[id] = n > 1 and n - 1 or nil
  g.w[id] = n > 1 and life > 0 and life or nil
  if n == 1 then g.off[id] = nil end
  return true
end
local function homeHere(t) local home = S.st.hero.home; return home ~= nil and home.town == t.id end
local function note(pair, a) S.news(pair, 0, a) end

-- ---------------------------------------------------------------------------------------------------- the town's shelves
local F0
local function facts(t)
  local st = S.st
  if F0 and F0.t == t.id and F0.day == st.day and F0.seed == st.seed then return F0 end
  local pop = Town.pop(t)
  local _, y = W.xy(t.cells[1])
  local works = Town.count(t, 'factory') + Town.count(t, 'plant') + Town.count(t, 'workshop') > 0
  F0 = { t = t.id, day = st.day, seed = st.seed, cls = pop < 150 and 1 or pop < 1500 and 2 or 3, food = Town.has(t, 'food'), goods = Town.has(t, 'goods'),
    med = Town.has(t, 'medicine') or Town.has(t, 'heal1'), z = min(3, y * 3 // W.h + 1), sea = Town.count(t, 'fishery') + Town.count(t, 'port') > 0,
    made = works, mart = Town.count(t, 'market') > 0 or Town.has(t, 'ads'), pay = Town.wage(t, 100) }
  return F0
end
local function month() return S.year() * 12 + S.month() end
local function makes(t, id, F) return F.made and flag(id, 'M') and S.hash(t.id, id, 7) % 3 == 0 end
-- how many of a thing the town has for sale this month: half is the habit of the town, half is this month's delivery
local function stock(t, id, F, mon)
  local d, cls, seen, from, to, _, _, _, _, fl = ix(id)
  local y = S.year()
  if y < from or y > to then return 0 end
  if d == 1 then if not F.food then return 0 end elseif d == 5 then if not F.med then return 0 end elseif not F.goods then return 0 end
  if id < 18 then return F.cls >= cls and 3 + (t.id + id) % 6 or 0 end
  local here = fl:match('h(%d)')
  if here then return t.id % 10 == tonumber(here) and 4 or 0 end
  if makes(t, id, F) then return 6 + t.id % 4 end
  if F.cls < cls or F.cls == 1 and d == 4 then return 0 end
  local ch = seen - (F.cls == 1 and 22 or F.cls == 2 and 6 or 0)
  if fl:find('S', 1, true) then ch = ch + (F.z == 3 and 45 or F.z == 1 and -22 or 0) end
  if fl:find('Z', 1, true) and F.z ~= 3 then ch = ch - 40 end
  if fl:find('E', 1, true) then ch = ch + (F.sea and 45 or -35) end
  if fl:find('W', 1, true) then local m = S.month(); ch = ch + (m >= 4 and m <= 9 and 25 or -35) end
  if (S.hash(t.id * 97 + id * 13, 5) % 100 + S.hash(t.id * 89 + id * 7, mon) % 100) // 2 >= ch then return 0 end
  return 2 + S.hash(t.id + id, mon + 9) % 4 + (F.cls >= 3 and 2 or 0)
end
local function left(t, id)
  local F, g = facts(t), gear()
  local q = F.q
  if not q then
    q = {}
    local mon = month()
    for k = 1, N do q[k] = stock(t, k, F, mon) end
    F.q = q
  end
  return q[id] - (g.b[t.id * 100 + id] or 0)
end
-- made here: a third cheaper; a village: dearer; the pride of a town is cheap at home and dear elsewhere
local function price(t, id)
  local F = facts(t)
  local _, _, _, _, _, p, _, _, _, fl = ix(id)
  local m = 100
  if id >= 18 then
    local here = fl:match('h(%d)')
    if here then m = t.id % 10 == tonumber(here) and 80 or 145
    else
      local made = makes(t, id, F)
      m = made and 65 or 85 + S.hash(t.id * 53 + id, 8) % 31
      if F.cls == 1 and not made then m = m * 112 // 100 end
      if fl:find('S', 1, true) then m = m * (F.z == 3 and 60 or F.z == 1 and 160 or 100) // 100 end
    end
  end
  return max(1, S.px(p * m // 100 * F.pay // 100)), p
end
-- what the shop pays for a thing of the hero's
local function payout(t, id)
  local p = price(t, id)
  local _, _, _, _, _, _, _, _, life, fl = ix(id)
  if id < 18 then return max(1, p * 55 // 100) end
  if fl:find('h%d') then return max(1, p * 8 // 10) end
  if id == 68 then return p * 3 // 4 end
  local w = gear().w[id]
  return max(1, p * (life > 0 and w and clamp(w * 100 // life, 20, 100) or 100) // 200)
end
local function shut()
  local h = S.st.hero
  if h.jail or h.army or h.dead then return L('Недоступно', 'Unavailable') end
  if S.st.min >= 720 then return S.F(L('Сегодня уже закрыто (до {1}).', 'Closed for today (open till {1}).'), S.clock(720)) end
end
local function has(id)
  if id == 1 then return S.st.hero.stock >= 2 end
  local tier = IDX[id]:match('b(%d)')
  if tier then return gear().bag == tonumber(tier) end
  return own(id) > 0
end
local function buy(t, id, away)
  local h, g = S.st.hero, gear()
  local no = shut()
  if no then return no end
  if left(t, id) <= 0 then return L('Здесь такого не продают', 'Not sold here') end
  local p = price(t, id)
  if h.cash < p then return L('Не хватает денег', 'Not enough money') end
  local tier = IDX[id]:match('b(%d)')
  if tier then
    if tonumber(tier) <= g.bag then return L('Ваша сумка не хуже этой.', 'Your bag is already as good.') end
  elseif id == 1 then
    if h.stock > 18 then return L('Запас и так полон.', 'The larder is full as it is.') end
  elseif not away then
    if id == 7 and own(7) > 0 then return L('Палатка у вас уже есть.', 'You already have a tent.') end
    no = full(id)
    if no then return no end
  end
  local put = not away and slotOf(id) and own(id) == 0
  S.pay('hero', { t.id, 'biz' }, p, 'goods')
  g.b[t.id * 100 + id] = (g.b[t.id * 100 + id] or 0) + 1
  if tier then g.bag = tonumber(tier)
  elseif id == 1 then h.stock = h.stock + 2
  elseif away then g.loc[t.id * 100 + id] = (g.loc[t.id * 100 + id] or 0) + 1; return L('Куплено и отправлено на хранение («Жильё»).', 'Bought and put in storage (Housing).')
  else
    local first = own(id) == 0
    give(id)
    local e = GOODS:get(id)
    if first and e.start then Th.fx(e.start, t) end
    if put and worn(id) then return S.T(e[1]) .. L(': куплено и сразу надето, сумка свободна.', ': bought and put on at once, the bag stays free.') end
  end
end
local function sell(t, id)
  local h, g = S.st.hero, gear()
  local no = shut()
  if no then return no end
  if not has(id) or IDX[id]:find('b%d') then return L('Не берут.', 'Not bought here.') end
  local pay = payout(t, id)
  if t.biz < pay then return L('В кассе лавки нет денег', 'Shop out of cash') end
  if id == 1 then h.stock = h.stock - 2 else take(id) end
  S.pay({ t.id, 'biz' }, 'hero', pay, 'goods')
  g.b[t.id * 100 + id] = (g.b[t.id * 100 + id] or 0) - 1
end
-- second-hand: a third of the price, and now and then it falls apart at home
local function used(t)
  local g, out, F = gear(), {}, facts(t)
  if Town.count(t, 'market') == 0 then return out end
  local mon, y = month(), S.year()
  for k = 1, F.cls + 1 do
    local id = 18 + S.hash(t.id * 41 + k * 17, mon + 3) % (N - 17)
    for _ = 18, N do
      local _, _, _, from, to, p, _, _, life, fl = ix(id)
      if fl:sub(1, 1) == 'k' and life >= 30 and not fl:find('h%d') and p >= 200 and y >= from and y <= to + 25 then break end
      id = id >= N and 18 or id + 1
    end
    local dup = g.used[t.id * 100 + id]
    for _, o in ipairs(out) do dup = dup or o == id end
    if not dup then out[#out + 1] = id end
  end
  return out
end
local function usedPrice(t, id) local _, _, _, _, _, p = ix(id); return max(1, p * (30 + S.hash(id + t.id, month()) % 20) // 100) end
local function buyUsed(t, id)
  local h, g = S.st.hero, gear()
  local no = shut()
  if no then return no end
  local p = usedPrice(t, id)
  if h.cash < p then return L('Не хватает денег', 'Not enough money') end
  if own(id) > 0 then return L('Такая вещь у вас уже есть.', 'You already have one.') end
  local home = flag(id, 'H') and homeHere(t)
  if not home and full(id) then return L('Не помещается в багаж.', 'Does not fit in your bag.') end
  local dud = S.hash(id * 3 + t.id, month() + 1) % 100 < 22
  S.pay('hero', { t.id, 'folk' }, p, 'goods')
  g.used[t.id * 100 + id] = true
  if dud then return L('Дома вещь развалилась на части, причём на лишние. Продавца уже не найти.', 'At home it fell into parts, some of them spare. The seller is gone.') end
  if home then g.loc[t.id * 100 + id] = (g.loc[t.id * 100 + id] or 0) + 1; return L('Куплено и отправлено на хранение («Жильё»).', 'Bought and put in storage (Housing).') end
  local _, _, _, _, _, _, _, _, life = ix(id)
  give(id, max(4, life // 2))
  return L('Повезло: ещё послужит.', 'Lucky: it will serve a while.')
end

-- ---------------------------------------------------------------------------------------------------- what a thing does
-- fx: food, mood, stress, energy, health, cash (cents). There are no nerves in this world: calm is good spirits
function Th.fx(fx, t)
  local h = S.st.hero
  local mood = fx.mood or 0
  if fx.stress then
    if h.stress then h.stress = clamp(h.stress + fx.stress, 0, 100) else mood = (mood - fx.stress) * (fx.mood and 2 or 3) // 3 end
  end
  Hero.fx({ food = fx.food, mood = mood ~= 0 and mood or nil, energy = fx.energy, health = fx.health }, 'ill')
  local c = fx.cash
  if c and c < 0 then S.pay('hero', { t.id, 'biz' }, min(h.cash, -c), 'goods')
  elseif c and t.folk >= c then S.pay({ t.id, 'folk' }, 'hero', c, 'goods') end
end
-- use a thing up; answers what came of it
local function use(id)
  local h, t = S.st.hero, Hero.town()
  if own(id) <= 0 then return end
  local e = GOODS:get(id)
  local text = S.T(e[1]) .. '. '
  if id == 2 then
    if not h.ill then return L('Вы не больны.', 'You are not ill.') end
    if h.ill.sev == 2 then return L('Аптекарь говорит: здесь нужна больница.', 'The chemist says: this needs a hospital.') end
    h.ill.len = h.ill.len - 3
    take(id)
    return L('Лекарство ускорит выздоровление.', 'The medicine will speed your recovery.')
  end
  if not flag(id, 'n') then return end
  local fx = e.fx or {}
  if fx.food and h.food >= 96 and not fx.mood then return L('Вы сыты.', 'You are full.') end
  take(id)
  if e.lottery then
    local r = S.rnd(1000)
    local win = (r <= 2 and 250 or r <= 12 and 40 or r <= 50 and 10 or r <= 143 and 3 or 0) * 40
    if win == 0 then Hero.fx({ mood = -1 }); return text .. line(12 + S.rnd(3)) end
    S.pay('world', 'hero', win, 'lottery')
    Hero.fx({ mood = win >= 400 and 12 or 5 })
    return text .. S.money(win) .. L(' Номер совпал!', ' The number matched!')
  end
  Th.fx(fx, t)
  text = text .. S.T(e[2]) .. '.'
  if e.risk and S.rnd(100) <= e.risk[1] then Th.fx(e.risk[2], t); text = text .. ' ' .. S.T(e.risk[3]) end
  local kids = e.kids and S.st.fam and S.st.fam.kids
  if kids and kids[1] then
    for _, k in ipairs(kids) do if k.bond then k.bond = clamp(k.bond + e.kids, 0, 100) end end
    text = text .. L(' Дети в восторге.', ' The children are delighted.')
  end
  if e.guide then
    -- the two nearest towns the hero has not seen: what a week of work pays there and what a room costs
    local far, a, b = W.reach(h.town)
    for id, d in pairs(far) do
      if id ~= h.town and not h.seen[id] then
        if not a or d < far[a] then a, b = id, a elseif not b or d < far[b] then b = id end
      end
    end
    for k = 1, 2 do
      local c = S.st.towns[k == 1 and a or b or 0]
      if c then
        local s = S.F(L('{1}: работа около {2} в неделю, жильё {3}', '{1}: work about {2} a week, a room {3}'), Town.name(c), S.money(Hero.pay(c, 1)), S.money(Town.rent(c, K.list[K.by.house])))
        note({ 'Путеводитель. {1}/нед.', 'The guidebook. {1}/wk.' }, s)
        text = text .. (k == 1 and L(' Записано: ', ' Noted: ') or '; ') .. s
      end
    end
  end
  return text
end
-- put on (the other thing of the same place comes off) or take off
local function dress(id)
  local g, s = gear(), slotOf(id)
  if not s or own(id) <= 0 then return end
  if worn(id) then
    g.off[id] = true
    local kg, l = load()
    local mk, ml = room()
    if kg > mk or l > ml then g.off[id] = nil; return L('В сумке нет места для снятой вещи.', 'There is no room in the bag for it.') end
  else
    g.off[id] = nil
    for k in pairs(bagOf()) do if k ~= id and slotOf(k) == s then g.off[k] = true end end
    if id == 4 then S.st.hero.dress = 100 end
  end
end
function Th.has(id) return own(id) > 0 end
Th.worn, Th.give, Th.take, Th.name = worn, give, take, name
-- what the things carried add up to: 'charm', 'job', 'joke' in per cent; 'safe', 'warmth', 'music' count the things
function Th.bonus(kind)
  local n = 0
  for id in pairs(bagOf()) do
    if id >= 18 and own(id) > 0 then local v = GOODS:get(id)[kind]; n = n + (v == true and 1 or v or 0) end
  end
  return min(n, 30)
end
function Th.mech() return gear().mech end

-- ---------------------------------------------------------------------------------------------------- every week
S.on('week', function()
  local st = S.st
  local h = st.hero
  if not h or h.dead then return end
  local g, b, t = gear(), bagOf(), Hero.town()
  local mon = month()
  if g.mon ~= mon then g.mon, g.b, g.used = mon, {}, {} end
  if g.cb ~= st.day // 14 then g.cb, g.cs = st.day // 14, {} end
  local F, home = facts(t), homeHere(t)
  local sum = { mood = 0, stress = 0, health = 0, energy = 0, cash = 0, food = 0 }
  local craft, m = 0, S.month()
  local function work(id, carried)
    local e = GOODS:get(id)
    local on = not (e.hot and (m < 6 or m > 8)) and not (e.cold and not S.winter()) and not (e.hands and not (h.job and h.job.tier == 1))
      and not (e.water and not (F.sea or W.around(t, 'w') > 0)) and not (flag(id, 'H') and not home)
    if on then
      for k, v in pairs(e.wk or sum) do if e.wk then sum[k] = sum[k] + v end end
      if e.craft and (st.day // 7) % e.craft == 0 then craft = craft + 1 end
      if e.bad and S.rnd(100) <= e.bad[1] then Th.fx(e.bad[2], t); note(e.bad[3]) end
    end
    if not carried then return end
    local lose = e.lose
    if lose and S.rnd(100) <= lose[1] and not (lose[3] and F.cls < lose[3]) and not h.jail then take(id); note(lose[2]); return end
    local _, d, _, _, _, _, _, _, life = ix(id)
    local w = (g.w[id] or (life > 0 and life or 50)) - 1
    g.w[id] = w
    if w <= 0 then
      take(id)
      note(d == 4 and { '{1}: прочитано и отдано соседям.', '{1}: read and given to the neighbours.' } or id == 65 and { '{1}: завяло.', '{1}: withered.' }
        or d == 5 and { '{1}: закончилось.', '{1}: used up.' } or { '{1}: отслужило своё.', '{1}: has served its time.' }, { e[1][1], e[1][2] })
    end
  end
  local ids = {}
  for id in pairs(b) do if id >= 18 and own(id) > 0 and not flag(id, 'n') then ids[#ids + 1] = id end end
  table.sort(ids)
  for _, id in ipairs(ids) do work(id, true) end
  if home then
    ids = {}
    for key, n in pairs(g.loc) do if key // 100 == t.id and n > 0 and key % 100 >= 18 and flag(key % 100, 'H') and own(key % 100) == 0 then ids[#ids + 1] = key % 100 end end
    table.sort(ids)
    for _, id in ipairs(ids) do work(id) end
  end
  -- a house full of things helps, but not without end
  Th.fx({ mood = clamp(sum.mood, -5, 7), stress = clamp(sum.stress, -7, 5), health = sum.health > 0 and min(2, sum.health) or nil, energy = clamp(sum.energy, -8, 8),
    food = clamp(sum.food, 0, 14), cash = sum.cash ~= 0 and sum.cash or nil }, t)
  if craft > 0 and h.skill < 45 then h.skill = h.skill + min(2, craft) end
  if worn(4) then h.dress = 100 end
  -- machines age; a garage keeps them
  for _, v in ipairs(g.cars) do
    if not (h.home and h.home.town == v.t and S.House and S.House.has('garage')) then
      v.w = v.w + 1
      if v.w >= 20 then v.w = 0; v.c = max(1, v.c - 1) end
    end
  end
end)
-- a tent makes a night in the open bearable; warm clothes keep a winter cold away now and then
S.on('night', function(where)
  local st = S.st
  local h = st.hero
  if not h or h.dead then return end
  if where == 'street' and own(7) > 0 then Hero.fx({ health = S.winter() and 3 or 1, mood = 3, energy = 15 }) end
  local ill = h.ill
  if ill and ill.days == 0 and ill.sev == 1 and S.winter() and (worn(17) or own(29) > 0 or own(76) > 0) and S.rnd(100) <= 40 then
    h.ill = nil
    local n = st.news[1]
    if n and n[3] == ILL[1] then n[3], n[4] = WARM[1], WARM[2] end
  end
end)
-- work clothes save strength on a labourer's shift, tools teach the craft, the manual teaches machines
local shift0 = A.by.shift.run
A.by.shift.run = function(h, t, i, x)
  local out = shift0(h, t, i, x)
  local job = h.job
  if job and job.tier == 1 and worn(3) then h.energy = min(100, h.energy + 4) end
  if job and own(5) > 0 and h.shifts % 12 == 0 and h.skill < K.tier[job.tier].top then h.skill = h.skill + 1 end
  if own(6) > 0 and h.shifts % 3 == 0 then local g = gear(); if g.mech < 45 then g.mech = g.mech + 1 end end
  return out
end
-- a shaving set and a watch speak for the hero when he asks for a post
local apply0 = A.by.apply.run
A.by.apply.run = function(h, t, i, x)
  local out = apply0(h, t, i, x)
  if h.tried[x.plot * 10 + x.tier] and S.rnd(100) <= Th.bonus('job') * 3 then
    h.tried[x.plot * 10 + x.tier] = nil
    out = out .. ' ' .. L('Но вас запомнили: зайдите ещё раз.', 'But they have remembered you: call again.')
  end
  return out
end

-- ---------------------------------------------------------------------------------------------------- vehicles
local function fixCost(v) return max(160, CARS:get(v.m).cost * 45 // 1000 // ((homeHere(Hero.town()) and S.House and S.House.has('garage')) and 2 or 1)) end
local function value(v) return max(120, CARS:get(v.m).cost * (100 + 55 * v.c) // 1000) end
-- what the hero's vehicles would fetch, for the list of what he owns (42_self)
function Th.worth() local n, c = 0, 0; for _, v in ipairs(gear().cars) do n, c = n + value(v), c + 1 end return n, c end
local function sharp() return gear().mech >= 20 end
-- where a mini-game was played: the game itself when it is there, otherwise what the hero's hands are worth
local function game(id, args, done)
  if S.Games and S.Games[id] then return S.Games[id](args, done) end
  done(clamp(10 + gear().mech + Hero.q(3) * 8 + Hero.q(4) * 4 + S.rnd(50), 0, 100))
end
local function stars(score) return score < 30 and 0 or score < 55 and 1 or score < 80 and 2 or 3 end
local function pass(n) local st = S.st; st.min = min(S.DAY, st.min + n) end
-- what is on offer this fortnight. The seller names a condition, the real one may be worse
local offer
local function offers(t)
  local b, g = S.st.day // 14, gear()
  if not (offer and offer.t == t.id and offer.b == b and offer.seed == S.st.seed) then
    local F, y, can, seen = facts(t), S.year(), {}, {}
    offer = { t = t.id, b = b, seed = S.st.seed }
    for m = 1, CARS.n do
      local c = CARS:get(m)
      if y >= c.from and y <= c.to + 22 and (c.k ~= 'boat' or F.sea or W.around(t, 'w') > 0) then can[#can + 1] = m end
    end
    for k = 1, F.mart and #can > 0 and 3 + F.cls or 0 do
      local m = can[S.hash(t.id * 71 + k, b + 91) % #can + 1]
      if not seen[m] then
        seen[m] = true
        local c = CARS:get(m)
        local new = y <= c.to and S.hash(t.id * 73 + k, b + 92) % 3 == 0 and (c.k ~= 'car' or F.cls >= 2)
        local cond = new and 10 or 2 + S.hash(t.id * 79 + k, b + 93) % 8
        local said = new and 10 or min(9, cond + S.hash(t.id * 83 + k, b + 94) % 3)
        offer[#offer + 1] = { m = m, new = new, cond = cond, said = said, who = S.hash(t.id + k * 7, b + 96) % 8 + 1,
          price = max(160, c.cost * (new and 1000 or 160 + 65 * said) // 1000 * (y > c.to and 80 or 100) // 100 * (89 + S.hash(t.id * 89 + k, b + 95) % 27) // 100) }
      end
    end
  end
  local out = {}
  for _, o in ipairs(offer) do if g.cs[t.id * 100 + o.m] ~= 2 then out[#out + 1] = o end end
  return out
end
local function buyCar(t, o)
  local h, g = S.st.hero, gear()
  if h.cash < o.price then return S.F(L('Не хватает {1}.', 'You are short of {1}.'), S.money(o.price - h.cash)) end
  if #g.cars >= 4 then return L('Четыре машины — уже гараж, а не хозяйство. Продайте одну.', 'Four vehicles are a fleet, not a household. Sell one.') end
  S.pay('hero', { t.id, o.new and 'biz' or 'folk' }, o.price, 'vehicle')
  g.cs[t.id * 100 + o.m] = 2
  g.cars[#g.cars + 1] = { m = o.m, c = o.cond, t = t.id, w = 0 }
  g.car = #g.cars
  note({ 'Покупка: {1}.', 'Purchase: {1}.' }, S.T(CARS:get(o.m)[1]) .. ', ' .. S.money(o.price))
  if o.said > o.cond then return S.F(L('Дома выяснилось: состояние не {1}, а {2}/10.', 'It turned out the condition is not {1} but {2}/10.'), o.said, o.cond) end
end
local function sellCar(i)
  local g, t = gear(), Hero.town()
  local v = g.cars[i]
  if not v or v.t ~= t.id then return end
  local got = value(v)
  local who = t.biz >= got and 'biz' or t.folk >= got and 'folk'
  if not who then return L('Покупателя с деньгами в городе нет.', 'Nobody in town has the money to buy it.') end
  S.pay({ t.id, who }, 'hero', got, 'vehicle')
  table.remove(g.cars, i)
  g.car = g.cars[1] and 1 or nil
  return S.F(L('Продано за {1}.', 'Sold for {1}.'), S.money(got))
end
-- the workshop mends for money
local function service(v)
  local h, t = S.st.hero, Hero.town()
  local n = fixCost(v)
  if v.c >= 9 then return L('Чинить нечего.', 'Nothing to mend.') end
  if h.cash < n then return S.F(L('Нужно {1}.', 'You need {1}.'), S.money(n)) end
  S.pay('hero', { t.id, 'biz' }, n, 'repair')
  v.c = min(10, v.c + 4)
  return L('Починили. Счёт длиннее списка поломок.', 'Mended. The bill is longer than the list of faults.')
end
-- two hours under the machine with one's own hands
local function selfFix(v)
  local st, h, g = S.st, S.st.hero, gear()
  if v.c >= 9 then return L('Чинить нечего.', 'Nothing to mend.') end
  if g.fix == st.day then return L('Сегодня вы уже лежали под машиной.', 'You have lain under the car today already.') end
  if h.energy < 22 then return L('Нужно 22 бодрости.', 'You need 22 energy.') end
  if st.min + 120 > S.DAY then return L('Сегодня уже не успеть.', 'Too late for that today.') end
  g.fix = st.day
  pass(120)
  h.energy = h.energy - 12
  game(CARS:get(v.m).k == 'car' and S.rnd(3) > 1 and 'motor' or 'wheel', { id = 'fix_home', lv = g.mech }, function(score)
    local n = stars(score)
    v.c = clamp(v.c + ({ -1, 2, 4, 6 })[n + 1], 1, 10)
    g.mech = min(100, g.mech + n)
    S.note(n == 0 and L('Стало хуже. Теперь только автосервис.', 'It got worse. Now only the garage can help.')
      or S.F(L('Механика +{1}. Состояние: {2}/10.', 'Mechanics +{1}. Condition: {2}/10.'), n, v.c))
  end)
end
-- what the body says to this vehicle (41_body): a car wants eyes, two hands and a leg, a bicycle two legs; nil if fine
function Th.unable(c)
  if not c then local v = carNow(); c = v and CARS:get(v.m) end
  if not c then return end
  local BP, h = S.BodyParts, S.st.hero
  if c.k == 'car' then return BP.able(h, 'drive') end
  if c.k == 'cart' and c.kg <= 10 then return BP.able(h, 'cycle') end
  return BP.able(h, 'see')
end
-- The way of going that the hero's own vehicle gives on a road, or nil: a boat needs water at both ends
function Th.ride(road)
  local g, v = gear(), carNow()
  if not v then return end
  local c = CARS:get(v.m)
  if Th.unable(c) then return end
  if c.k == 'boat' and road then
    for k = 1, 2 do local q = S.st.towns[road[k]]; if Town.count(q, 'fishery') + Town.count(q, 'port') == 0 and W.around(q, 'w') == 0 then return end end
  end
  return { id = 'own', name = c[1], per = c.per, add = 10, fare = c.fare, tire = c.tire, own = g.car }
end
-- the vehicle as the road sees it (91_road: kind, cond 0..10, fuel, tank, name): a view of the same record, so wear
-- and fuel on the way land on the car that was bought
local VIEW = { cond = 'c', fuel = 'fuel', town = 't' }
function Th.vehicle()
  local v = carNow()
  if not v then return end
  local c = CARS:get(v.m)
  return setmetatable({}, {
    __index = function(_, k)
      if k == 'cond' then return v.c elseif k == 'town' then return v.t elseif k == 'kind' then return c.k elseif k == 'name' then return c[1]
      elseif k == 'tank' then return c.k == 'car' and 20 or nil elseif k == 'fuel' then return c.k == 'car' and (v.fuel or 20) or nil end
    end,
    __newindex = function(_, k, x) if VIEW[k] then v[VIEW[k]] = x end end })
end
-- one's own vehicle leaves by the road page (91_road), the same as from the trip page
local function rideBtn(b, road, to, label, at)
  local m = Th.ride(road)
  if not m then return end
  local mins, fare = W.leg(road, m)
  if S.Road and CARS:get(carNow().m).k ~= 'boat' then
    table.insert(b, at or #b + 1, { 'b', label .. S.T(m.name), function() S.Road.start('ride', to) end, S.span(mins) })
    return
  end
  -- a boat goes by water in one leg
  local a, x = A.by.go, { to = to, mode = m }
  table.insert(b, at or #b + 1, { 'b', label .. S.T(m.name), function()
    local ok = A.run(a, nil, x)
    if S.st.hero.dead then S.forget(); U.home('dead') elseif ok then
      local c = Hero.town().cells[1]
      if S.Map then S.Map.pin, S.Map.center = c, c end
      U.home('map')
    end
  end, S.span(mins) .. (fare > 0 and ' · ' .. S.money(fare) or ''), A.can(a, nil, x) })
end
-- the garage's price for the road page's repair in a town
function Th.fixCost() local v = carNow(); return v and fixCost(v) end
-- sturdy boots make walking easier; the vehicle goes where the hero goes and may break on the way
local go0 = A.by.go.run
A.by.go.run = function(h, t, i, x)
  local e0 = h.energy
  local out = go0(h, t, i, x)
  local m = x.mode
  if m.id == 'foot' and own(28) > 0 then h.energy = h.energy + (e0 - h.energy) * 15 // 100 end
  local v = m.own and gear().cars[m.own]
  if v then
    v.t, v.w = h.town, v.w + 1
    local c = CARS:get(v.m)
    local cart = c.brk == 0 and c.k == 'cart'
    if S.rnd(100) <= (cart and 12 - v.c or c.brk * (13 - v.c) // 10) then Scene.push('th_break', { s = S.rnd(cart and 2 or 4), p = fixCost(v) }) end
  end
  return out
end
-- a breakdown on the road: by one's own hands, for money, or waiting for a kind soul
Scene.def('th_break', {
  t = {'На обочине', 'By the roadside'},
  x = function(a) return line(8 + a.s) .. (a.tried and ' ' .. L('Сами не справились. Остаётся мастер.', 'You did not manage it yourself. The mechanic is left.') or '') end,
  o = {
    { function(a) return a.s <= 2 and L('Сменить колесо самому', 'Change the wheel yourself') or L('Искать поломку самому', 'Look for the fault yourself') end,
      function(a)
        local g = gear()
        game(a.s <= 2 and 'wheel' or 'motor', { id = 'fix_way', lv = g.mech }, function(score)
          local n = stars(score)
          local text
          if n == 0 and a.s > 2 and take(9) then n = 1; text = L('Выручили запчасти из сумки. ', 'The spare parts in your bag have saved the day. ') end
          local mins = ({ 40, 35, 25, 15 })[n + 1]
          pass(mins)
          Hero.fx({ energy = -5 })
          if n > 0 then
            g.mech = min(100, g.mech + n)
            text = (text or '') .. S.F(L('Механика +{1}. Ушло минут: {2}.', 'Mechanics +{1}. It took minutes: {2}.'), n, mins)
          else
            text = L('Нужен мастер, а он берёт деньгами.', 'A mechanic is needed, and he takes money.')
            Scene.push('th_break', { s = a.s, p = a.p, tried = true })
          end
          local e = S.st.scenes and S.st.scenes[1]
          if e and e.id == 'th_break' then e.out = text else S.note(text) end
        end)
        return false
      end, can = function(a) if a.tried then return L('Сами не справились. Остаётся мастер.', 'You did not manage it yourself. The mechanic is left.') end end },
    { function(a) return S.F(L('Вызвать мастера · 50 мин, {1}', 'Call a mechanic · 50 min, {1}'), S.money(a.p)) end,
      function(a)
        S.pay('hero', { S.st.hero.town, 'biz' }, a.p, 'repair')
        pass(50)
        return L('Мастер приехал, хмыкнул, стукнул один раз. Деньги взял за то, что знал куда.', 'The mechanic came, hummed and struck once. He took the money for knowing where.')
      end, can = function(a) if S.st.hero.cash < a.p then return S.F(L('Мастер просит {1}. Столько у вас нет.', 'The mechanic asks for {1}. You do not have that much.'), S.money(a.p)) end end },
    { {'Ждать попутной помощи · 2,5 ч', 'Wait for a kind soul · 2.5 h'},
      function()
        pass(150)
        return L('Через два с лишним часа мимо ехал человек с ключами. Денег не взял, взял слово, что поможете следующему.', 'Over two hours later a man with spanners drove by. He took no money, only your word that you will help the next one.')
      end } } })

-- ---------------------------------------------------------------------------------------------------- the screens
local function said(text) if text then S.note(text) end end
local function plate(y, h) U.round(8, y, 464, h, 10) end
local function right(y, s, n, heavy) local x = 464 - U.width(s, n); if heavy then U.bold(x, y, s, n) else U.text(x, y, s, n) end end
local function small(x, y, s, w) U.text(x, y, s, U.width(s, 16) > w and 14 or 16) end
-- a card of the shop: the name, the weight, what it is for, how many are left, and what can be done
local function shelfCard(t, id, y, closed)
  local e = GOODS:get(id)
  local pr, base = price(t, id)
  local _, _, _, _, _, _, kg, l, life, fl = ix(id)
  local qty, mine = left(t, id), has(id)
  local now, tier = fl:sub(1, 1) == 'n', fl:find('b%d')
  plate(y, 88)
  U.bold(16, y + 5, S.T(e[1]), 20)
  right(y + 7, dec(kg) .. L(' кг · ', ' kg · ') .. dec(l) .. L(' л', ' L') .. (id >= 18 and (pr * 5 <= base * 4 and L(' · дёшево', ' · cheap') or pr * 4 >= base * 5 and L(' · дорого', ' · dear')) or ''), 16)
  if e[2] then small(16, y + 30, S.T(e[2]), 446) end
  local w = mine and life > 0 and gear().w[id]
  U.text(16, y + 58, (qty > 0 and qty .. L(' шт.', ' left') or '') .. (w and L(' нед. ', ' wk ') .. w or mine and (worn(id) and L(' надето', ' worn') or L(' есть', ' owned')) or ''), 16)
  if mine and (now or id == 2) then U.btn(138, y + 44, 100, 40, L('Применить', 'Use'), function() said(use(id)) end)
  elseif qty > 0 and not tier and not now and id > 1 and not closed and homeHere(t) then U.btn(138, y + 44, 100, 40, L('На склад', 'Store it'), function() said(buy(t, id, true)) end) end
  if closed then return end
  if mine and not tier then U.btn(241, y + 44, 114, 40, L('Продать ', 'Sell ') .. S.money(payout(t, id)), function() said(sell(t, id)) end) end
  if qty > 0 then U.btn(358, y + 44, 112, 40, L('Купить ', 'Buy ') .. S.money(pr), function() said(buy(t, id)) end, true) end
end
local function usedCard(t, id, y, closed)
  local e = GOODS:get(id)
  plate(y, 88)
  U.bold(16, y + 5, S.T(e[1]), 20)
  right(y + 7, L('новая ', 'new ') .. S.money((price(t, id))), 16)
  small(16, y + 30, S.T(e[2]), 446)
  U.text(16, y + 58, L('подержанная, без гарантии', 'used, no promises'), 16)
  if not closed then U.btn(344, y + 44, 126, 40, L('Купить ', 'Buy ') .. S.money(usedPrice(t, id)), function() said(buyUsed(t, id)) end, true) end
end
scr.shop = function()
  local t = Hero.town()
  local F, g = facts(t), gear()
  local list, n = {}, { 0, 0, 0, 0, 0, 0, 0, 0 }
  for id = 1, N do
    if left(t, id) > 0 or has(id) then
      local d = IDX[id]:byte(1) - 48
      n[d] = n[d] + 1
      if d == dep then list[#list + 1] = id end
    end
  end
  local second = used(t)
  n[8] = #second
  if dep == 8 then list = second end
  local kg, l = load()
  local mk, ml = room()
  local closed = shut()
  local b = { { 'h', F.goods and L('Магазины', 'Shops') or L('У соседей', 'From the neighbours') },
    { 's', L('Багаж ', 'Bag ') .. dec(kg) .. '/' .. dec(mk) .. L(' кг, ', ' kg, ') .. dec(l) .. '/' .. dec(ml) .. L(' л · касса ', ' L · till ') .. S.money(t.biz) },
    { 'img', 94, function(_, _, y)
      for k = 1, 8 do U.btn(8 + (k - 1) % 4 * 117, y + (k - 1) // 4 * 45, 113, 41, S.T(DEP[k]) .. ' ' .. n[k], function() dep = k; U.page = 1 end, nil, k == dep) end
    end } }
  if closed then b[#b + 1] = { 's', closed } end
  if #list == 0 then
    b[#b + 1] = { 't', L('В этом месяце здесь пусто. Новый привоз первого числа, а в другом городе полки другие.', 'Nothing here this month. New goods come on the first, and another town has other shelves.') }
  end
  for _, id in ipairs(list) do
    b[#b + 1] = { 'img', 93, function(_, _, y) if dep == 8 then usedCard(t, id, y, closed) else shelfCard(t, id, y, closed) end end }
  end
  return b
end
-- the bag: what is worn comes first
scr.bag = function()
  local t = Hero.town()
  local g, things, F = gear(), bagOf(), facts(t)
  local kg, l = load()
  local mk, ml = room()
  local b = { { 'h', line(16 + g.bag) },
    { 'bar', L('Вес из ', 'Weight of ') .. dec(mk) .. L(' кг', ' kg'), kg * 100 // mk, dec(kg) },
    { 'bar', L('Объём из ', 'Volume of ') .. dec(ml) .. L(' л', ' l'), l * 100 // ml, dec(l) }, { 'gap', 6 } }
  local ids = {}
  for id in pairs(things) do if IDX[id] and own(id) > 0 then ids[#ids + 1] = id end end
  table.sort(ids, function(x, y) local p, q = worn(x), worn(y); if p ~= q then return p end; return x < y end)
  if #ids == 0 then b[#b + 1] = { 't', L('Пусто. Нужное продаётся в магазинах.', 'Empty. Useful things are sold in shops.') } end
  for _, id in ipairs(ids) do
    b[#b + 1] = { 'img', 72, function(_, _, y)
      local e, on, q = GOODS:get(id), worn(id), own(id)
      local w = g.w[id]
      local act = (flag(id, 'n') or id == 2) and L('Применить', 'Use') or slotOf(id) and (on and L('Снять', 'Take off') or L('Надеть', 'Put on'))
      plate(y, 66)
      U.bold(18, y + 6, (on and L('На вас: ', 'Worn: ') or '') .. S.T(e[1]) .. (q > 1 and ' x' .. q or ''), 20)
      local s = (w and L('недель: ', 'weeks: ') .. w .. (e[2] and ' · ' or '') or '') .. (e[2] and S.T(e[2]) or '')
      for k, row in ipairs(U.wrap(s, 14, act and 312 or 440)) do if k <= 2 then U.text(18, y + 14 + k * 16, row, 14) end end
      if act then U.btn(338, y + 9, 128, 48, act, function() if slotOf(id) then said(dress(id)) else said(use(id)) end end) end
    end }
  end
  b[#b + 1] = { 'gap', 6 }
  if F.food or F.goods then b[#b + 1] = { 'b', F.goods and L('Магазины', 'Shops') or L('У соседей', 'From the neighbours'), function() U.go('shop') end } end
  b[#b + 1] = { 'b', L('Хранение', 'Storage'), function() U.go('th_store') end, nil, not homeHere(t) and L('У вас здесь нет жилья.', 'You have no home here.') or nil }
  b[#b + 1] = { 'b', L('Транспорт', 'Transport'), function() U.go('garage') end }
  return b
end
-- what is kept at home in this town
scr.th_store = function()
  local t = Hero.town()
  local g, things = gear(), bagOf()
  local b = { { 'h', L('Хранение', 'Storage') } }
  if not homeHere(t) then b[#b + 1] = { 't', L('У вас здесь нет жилья.', 'You have no home here.') }; return b end
  local ids = {}
  for key, n in pairs(g.loc) do if key // 100 == t.id and n > 0 then ids[#ids + 1] = key % 100 end end
  table.sort(ids)
  for _, id in ipairs(ids) do
    local key = t.id * 100 + id
    b[#b + 1] = { 'b', L('Забрать: ', 'Take: ') .. name(id) .. ' x' .. g.loc[key], function()
      if id == 7 and own(7) > 0 then return said(L('Палатка у вас уже есть.', 'You already have a tent.')) end
      if full(id) then return said(L('Не помещается в багаж.', 'Does not fit in your bag.')) end
      g.loc[key] = g.loc[key] > 1 and g.loc[key] - 1 or nil
      give(id)
    end }
  end
  ids = {}
  for id in pairs(things) do if IDX[id] and own(id) > (worn(id) and 1 or 0) then ids[#ids + 1] = id end end
  table.sort(ids)
  if #ids > 0 then b[#b + 1] = { 'gap', 8 } end
  for _, id in ipairs(ids) do
    b[#b + 1] = { 'b', L('Оставить дома: ', 'Leave at home: ') .. name(id), function()
      local w = g.w[id]
      if take(id) then g.loc[t.id * 100 + id] = (g.loc[t.id * 100 + id] or 0) + 1; if own(id) == 0 then g.w[id] = nil elseif w then g.w[id] = w end end
    end }
  end
  if #b == 1 then b[#b + 1] = { 't', L('Пусто. Нужное продаётся в магазинах.', 'Empty. Useful things are sold in shops.') } end
  return b
end
-- "are you sure": { title, text, the word on the button, what to do }
-- side view of a vehicle, a few strokes of the pen
local function icon(gr, c, x, y)
  local w, i = c.w, c.i
  for k = 1, #w, 2 do
    local cx, r = x + w[k], w[k + 1]
    local q = r * 7 // 10
    gr:polyline({ cx - r, y, cx - q, y - q, cx, y - r, cx + q, y - q, cx + r, y, cx + q, y + q, cx, y + r, cx - q, y + q, cx - r, y })
    U.fill(cx - 1, y - 1, 3, 3)
  end
  for _, s in ipairs(c.s) do
    local p = {}
    for k = 1, #s, 2 do p[k], p[k + 1] = x + s[k], y + s[k + 1] end
    gr:polyline(p)
  end
  for k = 1, #i, 4 do U.fill(x + i[k], y + i[k + 1], i[k + 2], i[k + 3]) end
end
scr.cars = function()
  local t, h = Hero.town(), S.st.hero
  local g, list = gear(), offers(t)
  local b = { { 'h', L('Рынок транспорта', 'Vehicle market') }, { 's', L('объявления меняются раз в две недели', 'offers change every two weeks') } }
  if #list == 0 then b[#b + 1] = { 't', L('Сейчас никто ничего не продаёт. Загляните через пару недель.', 'Nobody is selling anything now. Come back in a couple of weeks.') } end
  for _, o in ipairs(list) do
    b[#b + 1] = { 'img', 138, function(gr, _, y)
      local c = CARS:get(o.m)
      local key = t.id * 100 + o.m
      local known = o.new or sharp() or g.cs[key] == 1
      plate(y, 132)
      icon(gr, c, 20, y + 56)
      U.bold(108, y + 8, S.T(c[1]), 20)
      right(y + 8, S.money(o.price), 20, true)
      U.text(108, y + 34, o.new and L('новая, 10/10', 'new, 10/10') or known and L('проверено: ', 'checked: ') .. o.cond .. '/10' or L('со слов хозяина ', 'the owner says ') .. o.said .. '/10', 17)
      small(108, y + 56, S.T(c[2]) .. (o.new and '' or ' · ' .. line(o.who)), 356)
      U.text(18, y + 80, L('груз +', 'cargo +') .. c.kg .. L(' кг', ' kg'), 16)
      U.text(18, y + 102, L('час пути: ', 'an hour: ') .. 60 // c.per .. L(' км по шоссе', ' km on a road'), 16)
      if not known then
        U.btn(236, y + 80, 112, 46, L('Осмотр ', 'Check ') .. S.money(120), function()
          if h.cash < 120 then return said(S.F(L('Нужно {1}.', 'You need {1}.'), S.money(120))) end
          S.pay('hero', { t.id, 'biz' }, 120, 'repair')
          g.cs[key] = 1
          said(o.cond < o.said and S.F(L('Механик покачал головой: на деле {1}/10.', 'The mechanic shook his head: really {1}/10.'), o.cond) or L('Механик кивнул: хозяин не врёт.', 'The mechanic nodded: the owner is honest.'))
        end)
      end
      U.btn(352, y + 80, 112, 46, L('Купить', 'Buy'), function()
        U.ask(table.unpack({ L('Купить: ', 'Buy: ') .. S.T(c[1]) .. '?',
          S.F(L('Цена {1}, состояние {2}/10{3}. У вас {4}.', 'Price {1}, condition {2}/10{3}. You have {4}.'), S.money(o.price), known and o.cond or o.said, known and '' or L(' со слов хозяина', ' by the owner\'s word'), S.money(h.cash)),
          L('Купить', 'Buy'), function() local no = buyCar(t, o); if g.cs[key] == 2 then U.go('garage') end; return no end }))
      end, true)
    end }
  end
  return b
end
-- the hero's own vehicles
scr.garage = function()
  local t, h = Hero.town(), S.st.hero
  local g, F = gear(), facts(t)
  local b = { { 'h', L('Транспорт', 'Transport') } }
  if g.mech > 0 then b[#b + 1] = { 'r', L('Механика', 'Mechanics'), g.mech } end
  local here
  for i, v in ipairs(g.cars) do
    local at = v.t == t.id
    here = here or at
    b[#b + 1] = { 'img', at and 168 or 70, function(_, _, y)
      local c = CARS:get(v.m)
      plate(y, at and 162 or 64)
      U.bold(16, y + 7, S.T(c[1]) .. (i == g.car and L(' · едете на ней', ' · in use') or ''), 20)
      U.text(16, y + 33, L('состояние ', 'condition ') .. v.c .. '/10' .. L(' · груз +', ' · cargo +') .. c.kg .. L(' кг', ' kg') .. (at and '' or ' · ' .. Town.name(S.st.towns[v.t])), 17)
      if not at then return end
      local x, yy = 14, y + 56
      local function btn(label, fn) U.btn(x, yy, 148, 46, label, fn); x = x + 152; if x > 400 then x, yy = 14, yy + 52 end end
      if v.c < 9 then
        if F.made then btn(L('Сервис ', 'Garage ') .. S.money(fixCost(v)), function() said(service(v)) end) end
        if c.k ~= 'boat' then btn(L('Самому · 2 ч', 'Yourself · 2 h'), function() said(selfFix(v)) end)
        elseif own(9) > 0 then btn(L('Из деталей', 'From parts'), function() take(9); v.c = min(10, v.c + 3) end) end
      end
      if i ~= g.car then btn(L('Ехать на ней', 'Use it'), function() g.car = i end) end
      btn(L('Продать ', 'Sell ') .. S.money(value(v)), function()
        U.ask(table.unpack({ L('Продать: ', 'Sell: ') .. S.T(c[1]) .. '?', S.F(L('Вы получите {1}.', 'You will get {1}.'), S.money(value(v))), L('Продать', 'Sell'), function() return sellCar(i) end }))
      end)
    end }
  end
  if not here then b[#b + 1] = { 't', L('Здесь вашего транспорта нет. Машина ждёт там, где вы её оставили.', 'None of your vehicles is here. They wait where you left them.') } end
  if here then
    for _, r in ipairs(W.roadsOf(t.id)) do
      local to = r[1] == t.id and r[2] or r[1]
      rideBtn(b, r, to, Town.name(S.st.towns[to]) .. ': ')
    end
  end
  b[#b + 1] = { 'b', L('Рынок транспорта', 'Vehicle market'), function() U.go('cars') end, nil, not F.mart and L('В этом городе такого нет.', 'There is no such place in this town.') or nil }
  return b
end

-- ---------------------------------------------------------------------------------------------------- the ways in
U.dealsMore[#U.dealsMore + 1] = { {'Вещи', 'Things'}, 'bag' }
U.dealsMore[#U.dealsMore + 1] = { {'Магазины', 'Shops'}, 'shop', function() local F = facts(Hero.town()); return F.food or F.goods end }
U.spotMore[#U.spotMore + 1] = function(b, t, i)
  local k = Town.at(t, i)
  if not k or not Town.isOpen(t, i) or t.id ~= S.st.hero.town then return end
  local tags = k.tags or ''
  local d = tags:find('goods', 1, true) and 2 or tags:find('food', 1, true) and 1 or (tags:find('medicine', 1, true) or tags:find('heal1', 1, true)) and 5
  if d then b[#b + 1] = { 'b', S.T(DEP[d]) .. L(': что продают', ': what is sold'), function() dep = d; U.go('shop') end } end
  if k.id == 'market' or k.id == 'paper' then b[#b + 1] = { 'b', L('Рынок транспорта', 'Vehicle market'), function() U.go('cars') end } end
  if k.id == 'workshop' and gear().cars[1] then b[#b + 1] = { 'b', L('Транспорт', 'Transport'), function() U.go('garage') end } end
end
-- a thing from the bag as a present: tempers differ in what they like
U.personMore[#U.personMore + 1] = function(b, p)
  local h = S.st.hero
  if not p.rel or p.town ~= h.town or h.things == nil then return end
  local n = 0
  for id in pairs(h.things) do
    if n < 4 and IDX[id] and own(id) > (worn(id) and 1 or 0) and flag(id, 'g') then
      n = n + 1
      b[#b + 1] = { 'b', L('Подарить: ', 'Give: ') .. name(id), function()
        local e = GOODS:get(id)
        local tr = p.tr or S.Talk and S.Talk.temper(p) or 1
        local _, _, _, _, _, cost = ix(id)
        local like = e.like and e.like:find(tostring(tr), 1, true) and 2 or (id + tr) % 5 == 0 and 0 or 1
        local d = like == 0 and -2 or (like == 2 and 10 or 5) + min(like * 3, cost // 80)
        take(id)
        p.giftDay = S.st.day
        p.rel = clamp(p.rel + d, 0, 100)
        if p.mate and p.love and d > 0 then p.love = clamp(p.love + d // 2, 0, 100) end
        said(S.F(L('{1}: подарок принят. Близость {2}.', '{1}: the present is taken. Closeness {2}.'), S.T(e[1]), (d > 0 and '+' or '') .. d))
      end, nil, S.st.day - (p.giftDay or -99) < 7 and L('Один подарок в неделю, иначе это уже подкуп.', 'One present a week, or it looks like a bribe.') or nil }
    end
  end
end
