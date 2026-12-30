-- The end of a life and what stays after it: the last page and the evening sheet, the hall of finished lives and the
-- family through generations, life goals, challenges, the save slots and the card file, "How to play", the menu.
-- The words are those of the old game (src/63_clan.lua, 67_obit.lua, 75_goal.lua, 12b_guide.lua, the menu of
-- 12_ui_shell.lua); pages, goals, challenges and topics lie in the data section.
-- What outlives a life lies outside its save, in two small files: simkeep.txt (stars, what the slots hold, worlds)
-- and simhall.txt (finished lives, at most 24); the slots themselves are sim1.txt .. sim5.txt.
-- S.st.fin: m marks of this life { top, cell, fame, mayor, opus }, heads of the family, hon -100..100, will, relic,
--   used pages, due r2 fd wd (clocks), tr traces of past lives, dk dd dc dn ds (the challenge), al ad (goals and the
--   years they were reached), dirty, k0 (what the life came to: 1 mayor, 2 opus, 3 rich, 4 crook, 5 star, 6 poor,
--   7 plain).
-- For other modules: S.End.mark(key, value) (opus: a pair, the name of the work, makes the life a maker's);
--   S.End.left { fn() -> a thing left undone, in words, for the evening sheet }.
local S = Sim
local L, U, Hero, Town, W, Scene, P, T = S.L, S.U, S.Hero, S.Town, S.W, S.Scene, S.People, S.T
local scr = U.screens
local clamp, min, max = S.clamp, math.min, math.max
local RATE = 40
local function sums(s) return (s:gsub('%$(%d+)', function(n) return S.money(n * RATE) end)) end
local E = { left = {} }
S.End = E
local function hero() return S.st.hero end
local function go(name, arg) return function() U.go(name, arg) end end
local function note(pair, ...) if S.Press then S.Press.note('life', pair, 0, ...) else S.news(pair, 0, ...) end end
local function Z()
  local st = S.st
  local z = st.fin
  if not z then z = { m = {}, heads = {}, hon = 0, used = {}, al = {}, ad = {} }; st.fin = z end
  return z
end
local D = S.data({
  -- 1..20 "How to play": the first steps { name, advice }, then the paragraphs of each topic; 21 the names of the topics
  { { {'Найти, где спать', 'Find a place to sleep'}, {'Без крыши ночь даёт 24 бодрости, а смена отнимает 40. Комната или общежитие: «Место», «Жильё».', 'Without a roof a night gives 24 energy and a shift takes 40. A room or a dormitory: Place, Housing.'} }, { {'Найти работу', 'Find a job'}, {'«Место», «Работа». Берите любую подходящую: опыт и навык откроют следующую.', 'Place, Work. Take any that fits: experience and skill open the next one.'} }, { {'Дожить до получки', 'Live until payday'}, {'Нажмите «Неделя» вверху. Платят по понедельникам, еда и жильё спишутся сами.', 'Press Week at the bottom. You are paid on Mondays; food and rent are charged by themselves.'} }, { {'Отложить $50', 'Save $50'}, {'Это запас на болезнь. Врач стоит от $6, пропущенная неделя дороже.', 'A reserve for illness. A doctor costs from $6, a lost week costs more.'} }, { {'Выучиться или вырасти в ремесле', 'Study or grow in a trade'}, {'Вечерняя школа: «Место», «Учёба». Навык растёт и сам, на каждой смене.', 'Evening school: Place, Study. Skill also grows by itself with every shift.'} }, { {'Познакомиться с людьми', 'Meet people'}, {'«Место», «Люди». Друзья подскажут работу, помогут деньгами, проголосуют за вас.', 'Place, People. Friends find you work, help with money and vote for you.'} }, { {'Выбрать, ради чего жить', 'Choose what to live for'}, {'«Дела», «Цели жизни»: выберите три. За каждую достигнутую наследник родится сильнее.', 'Affairs, Life goals: choose three. For each one reached the heir is born stronger.'} } },
  { {'Верхняя строка: время, деньги, здоровье (Зд), бодрость (Бодр), сытость (Сыт), нервы (Нерв). Первые три чем больше, тем лучше. Нервы наоборот.', 'Top line: time, money, health (HP), energy (En), food (Fd), stress (St). The more the better, except stress.'}, {'Внизу пять вкладок. «Карта»: куда идти. «Место»: всё, что можно делать в городе. «Герой»: здоровье, умения, сумка. «Дела»: всё начатое. «Дневник»: что уже было.', 'Five tabs below. Map: where to go. Place: all you can do in town. Hero: health, skills, bag. Affairs: everything begun. Journal: what has happened.'}, {'Рядом две кнопки времени: «День» и «Неделя». Они есть почти на каждом экране.', 'Next to them are two buttons of time: Day and Week. They are on almost every screen.'}, {'Строка с угловой скобкой справа открывается. Стрелка слева вверху возвращает назад.', 'A row with a bracket on the right opens. The arrow at the top left goes back.'} },
  { {'Каждое дело занимает часы: прогулка, врач, учёба. Когда часы кончились, нажмите «День»: герой отработает смену, поест, поспит и проснётся завтра в восемь.', 'Everything takes hours: a walk, a doctor, study. When they run out, press Day: the hero works the shift, eats, sleeps and wakes at eight tomorrow.'}, {'«Неделя» проживает семь дней сразу. Если случится что-то важное, время само остановится и спросит вас.', 'Week lives seven days at once. If something important happens, time stops by itself and asks you.'}, {'Темп работы и еду на неделю выбирают в «Плане недели»: нажмите на строку справа от даты.', 'The pace of work and the food are set in the Week plan: tap the line to the right of the date.'}, {'Месяц целиком можно прожить через календарь: нажмите на дату.', 'A whole month can be lived from the calendar: tap the date.'} },
  { {'Бодрость возвращает только сон: под крышей 75, в общежитии 60, на улице 24. Смена отнимает от 32 до 56.', 'Only sleep restores energy: 75 under a roof, 60 in a dormitory, 24 outside. A shift takes 32 to 56.'}, {'Нажмите на любой показатель в верхней строке: откроется, что с ним делать. Нервы снимают бар, баня, парк, отдых. У самого края игра предложит сама.', 'Tap any figure in the top line to see what to do about it. The bar, the bath house, the park and rest calm the nerves. At the very edge the game offers by itself.'}, {'Умереть можно: от старости, болезни, травмы на работе, аварии, голода и глупости. Точный риск на год показан в «Герой», «Здоровье».', 'You can die: of age, illness, an injury at work, a crash, hunger or foolishness. The risk for a year is shown in Hero, Health.'}, {'Раз в год проходите осмотр: тяжёлые болезни сначала молчат. После смерти можно продолжить жизнь за своего ребёнка.', 'Have a check-up once a year: serious illnesses are silent at first. After death you may go on as your child.'} },
  { {'Есть простая работа, где нужны руки, и места с дипломом. Под каждой вакансией написано, чего вам не хватает.', 'There is simple work for hands and there are posts for a diploma. Each vacancy says what you lack.'}, {'В деревне платят меньше и жить дешевле, в столице наоборот. Заводы закрываются, а кто не учится, отстаёт: строка под должностью скажет, как вы на счету.', 'A village pays less and costs less, a capital the other way round. Plants close, and those who stop learning fall behind: the line under your post tells how you stand.'}, {'Жалованье растёт с навыком, через пару месяцев появится «Повышение». Где дела плохи, чаще сокращают.', 'Pay grows with skill; after a couple of months comes Promotion. A town in decline lays people off more often.'}, {'Раз в неделю на работе берут трудное дело и делают его руками: операция, диагноз, порошок, деталь, проводка, касса, отчёт. Три звезды дают деньги, навык и славу. О работе потом вспоминают, и не всегда добром.', 'Once a week you may take a hard task and do it by hand: an operation, a diagnosis, a powder, a part, wiring, the till, a report. Three stars give money, skill and fame. People remember the work later, not always kindly.'}, {'Водители, машинисты и лётчики ходят в рейсы по карте: выбирайте скорость, следите за усталостью и топливом. Врачи, мастера, репортёры и следователи выезжают в сёла.', 'Drivers, engine drivers and pilots make runs over the map: choose the speed, watch tiredness and fuel. Doctors, craftsmen, reporters and detectives drive out to villages.'}, {'Тяжёлая работа опаснее. Начальников шлют в командировки. В ратуше можно быть честным или брать: «Дела», «Служба».', 'Heavy work is more dangerous. Managers are sent on trips. At the Town Hall you may be honest or take money: Affairs, Service.'} },
  { {'Дом покупают готовым или строят на своём участке. Внутри вы сами решаете, где кухня, а где баня, и сдаёте лишние комнаты.', 'Buy a ready house or build on your own plot. Inside you decide where the kitchen and the bath are, and let spare rooms.'}, {'План города: «Место», «План». Нажмите на любое здание или участок, и внизу появится всё, что с ним можно сделать.', 'The town plan: Place, Plan. Tap any building or plot and everything you can do with it appears below.'}, {'Чужой магазин или завод можно выкупить и работать, а можно купить под снос и построить своё.', 'Another man\'s shop or plant can be bought and run, or bought to be pulled down for something of your own.'}, {'Строят подрядчики: дешёвые тянут и пропадают, дорогие приходят вовремя.', 'Contractors build: cheap ones are late and vanish, dear ones are on time.'} },
  { {'Начните с ларька за $350: он не требует рабочих. Раз в неделю заглядывайте: товар, касса, цена.', 'Begin with a stall for $350: it needs no workers. Look in once a week: stock, cash, price.'}, {'Мастерской и фабрике нужно разрешение города. В богатом центре дым не любят, в бедном городе рады рабочим местам. Помогают окраина и фильтры.', 'A workshop and a factory need a town permit. A rich centre hates smoke, a poor town is glad of jobs. The outskirts and filters help.'}, {'Здание делится на цеха или отделы. Каждому выбирают назначение и оборудование, рядом пристраивают новые.', 'The building consists of workshops or departments. Choose the purpose and equipment of each and add new ones.'}, {'Когда цехов больше двух, нужен управляющий. Он же работает, пока вы в отъезде. Не хватает денег на большое дело? Две пятых свои, остальное даст банк, но за просрочки он дело продаст.', 'With more than two workshops you need a manager. He also works while you are away. Short of money for a big one? Two fifths of your own, the rest from the bank, but for missed payments it sells the business.'} },
  { {'На карте нажмите на город и «Маршрут». Пешком идут по часам и бодрости, ночуют в палатке. Билеты и попутка быстрее.', 'Tap a town on the map, then Route. Walking takes hours and energy, nights are spent in a tent. Tickets and lifts are faster.'}, {'Клетка без города тоже цель: «В поход». Там рыбачат, собирают грибы и ягоды, ночуют у костра и находят избушки и пещеры.', 'A square with no town is a goal, too: Set off. Out there you fish, gather mushrooms and berries, sleep by a fire and find huts and caves.'}, {'Перед дальней дорогой возьмите два-три пайка и лекарство.', 'Before a long way take two or three rations and medicine.'}, {'Уехали надолго: комнату сдадут другим, работу потеряете. Отпуск берут во вкладке «Работа».', 'Away for long: the room goes to others and the job is lost. Leave is taken in Work.'} },
  { {'«Герой», «Развитие». Опыт дают работа, игры, сделки и бои. Каждый уровень открывает одно умение из восемнадцати.', 'Hero, Growth. Work, games, deals and fights give experience. Each level opens one skill of eighteen.'}, {'Характеристику поднимают тренировкой раз в день, но не больше чем на три от начальной. Сила и выносливость уходят с годами и болезнями.', 'A trait is raised by training once a day, by three at most. Strength and endurance go with age and illness.'}, {'Шансы считаются для вас: ум и ловкость спасают от полиции, обаяние от отказов и нападений, слава в городе бывает и дурной.', 'Chances are counted for you: wits and agility save you from the police, charm from refusals and attacks; fame in a town may be bad too.'}, {'«Дела»: доска подработок, бокс, борьба и бои в подвале. Чем лучше сыграете, тем больше заплатят.', 'Affairs: the board of odd jobs, boxing, wrestling and cellar fights. The better you play, the better the pay.'} },
  { {'«Дела», «Музыка». Сочиняйте, репетируйте и выступайте. Сначала играют во дворе за мелочь, поэтому первую работу не бросайте.', 'Affairs, Music. Write, rehearse and play. At first you play in a yard for coins, so keep your job.'}, {'Второй концерт в том же городе за месяц почти не даёт ни денег, ни славы. Пять городов за 70 дней считаются гастролями, и за них премия.', 'A second concert in the same town within a month gives little. Five towns in 70 days make a tour with a bonus.'} },
  { {'Акции покупают в больших городах, позже по телефону. Перед покупкой съездите к заводу: бывает, что есть только вывеска. Свой завод тоже можно вывести на биржу.', 'Shares are bought in big towns, later by telephone. Go and see the plant first: sometimes there is only a sign. Your own plant can be listed too.'}, {'Кафе, парикмахерская, гостиница, кино, газета, извоз и ферма. Раз в неделю выбирают, что предложить. Угадали вкус города, и люди идут.', 'A cafe, a barber, a hotel, a cinema, a paper, haulage and a farm. Choose each week what to offer. Guess the taste of the town and people come.'}, {'Вкус меняется каждый месяц. Его подскажет день, проведённый за стойкой.', 'The taste changes every month. A day behind the counter will tell you.'} },
  { {'Объявления и план города показывают одно и то же. Что не продаётся, продаёт или не продаёт хозяин: нажмите на здание, «К хозяину».', 'The notices and the plan show the same. The rest is up to the owner: tap a building, See the owner.'}, {'Хозяину вы сами называете сумму. Умный и начитанный герой видит примерную цену, остальные торгуются вслепую. Уговоры и страх делают человека сговорчивее.', 'You name the sum to the owner yourself. A clever, well-read hero sees a rough price, others bargain blindly. Words and fear make a person softer.'}, {'Пустая и городская земля принадлежит городу, о ней говорят с мэром. Вокзалы и ратуша не продаются. На место убитого через неделю приходит новый человек.', 'Empty and public land belongs to the town: talk to the mayor. Stations and the Town Hall are not for sale. A week after a killing a new person comes.'}, {'На своём участке стройте что угодно. Любое ваше здание делится на этажи и комнаты: ресторан внизу, офисы выше, жильё под крышей.', 'Build anything on your plot. Any building of yours has floors and rooms: a restaurant below, offices above, flats under the roof.'}, {'Журналист пишет о вас хорошее или плохое. Честного не купить: о взятке узнает весь город.', 'The journalist writes well or ill of you. An honest one cannot be bought: the whole town will read of the bribe.'} },
  { {'В опасном городе могут ограбить. Отдать кошелёк дешевле, чем лечить рёбра. Безопасность города видна в сведениях о нём.', 'In a dangerous town you may be robbed. Giving up the wallet is cheaper than mending ribs. Town info shows how safe it is.'}, {'Можно и самому: карманы, чужие дома, налёты, районы. Три города под вами делают вас королём улиц. Розыск в каждой стране свой.', 'You may do it yourself: pockets, houses, raids, districts. Three towns make you king of the streets. Each country searches for itself.'}, {'Тюрьмы стоят не везде. Осуждённого везут в ближайшую, и выходит он там же.', 'Prisons are few. You are taken to the nearest one and released there.'} },
  { {'О бедах пишет газета. Приедете сразу, увидите руины: там нужны руки, а цены и работа другие. Город отстраивают месяцами.', 'The paper writes of disasters. Come at once and you will see ruins: hands are needed, prices and jobs differ. Rebuilding takes months.'}, {'Великие стройки меняют карту: рельсы, шоссе, плотина, маяк, мачта, аэродром, монумент, заповедник, обсерватория. Их предлагает человек с именем, а строят деньгами и сменами.', 'Great works change the map: rails, a highway, a dam, a lighthouse, a mast, an airfield, a monument, a reserve, an observatory. A known person proposes them; money and shifts build them.'} },
  { {'Доверие растёт от встреч и помощи и тает, если о человеке забыть.', 'Trust grows with meetings and help and fades if a person is forgotten.'}, {'С близким можно съехаться и жениться. У детей свои черты: няня, частная школа, пансион, репетитор и университет их поднимают.', 'You may live with somebody close and marry. Children have figures of their own: a nanny, schools, a tutor and a university raise them.'}, {'После смерти продолжает любой ребёнок, супруг или дальняя родня. Друзья с доверием от 36 зовут вложиться в свои затеи.', 'After death any child, the spouse or a distant relation goes on. Friends with trust from 36 ask you to invest in their ventures.'} },
  { {'Чтобы стать мэром, нужны аттестат, известность и полгода стажа. Потом у вас бюджет, стройка и одобрение: ниже 22% снимают.', 'To become mayor you need a certificate, fame and half a year of work. Then you have the budget, building and approval: below 22% you are out.'}, {'Мэр может снести, перенести и построить почти всё. Люди запоминают, чего лишились.', 'A mayor can pull down, move and build almost anything. People remember what they lost.'}, {'Мэр и начальник полиции берут не всегда, а сумму называете вы: одному хватит обычного конверта, другому мало и пачки. Честный позовёт свидетелей. Сначала разузнайте.', 'The mayor and the police chief do not always take, and you name the sum: an envelope is enough for one, a pack is too little for another. An honest one calls witnesses. Ask around first.'} },
  { {'У каждой страны свой кодекс: «Дела», «Суд и закон», «Кодекс страны». Срок зависит от преступления, от суммы и от того, в который раз вы попались.', 'Every country has its own code: Affairs, Court and law, The code. The term depends on the crime, the sum and how often you were caught.'}, {'Срок короче, если нанять адвоката, самому подготовить речь, признать вину или вернуть деньги. После признания не оправдают.', 'A lawyer, your own speech, a confession or giving the money back make it shorter. After a confession nobody is acquitted.'}, {'За убийство могут дать пожизненное, а где есть смертная казнь, то и её. До казни месяца три: жалоба, прошение или побег.', 'Murder may bring prison for life or, where it exists, the death penalty. There are about three months before it: an appeal, a petition or an escape.'}, {'В тюрьме можно прожить сразу месяц или год. Досрочно выпускают после половины срока, после долгого позже.', 'In prison you can live a month or a year at once. Parole comes after half the term, later for a long one.'} },
  { {'Город живёт на долю с зарплат, с выручки предприятий и с земли. В «Бюджете» нажмите на строку: увидите, сколько там людей и кто сколько получает.', 'The town lives on a share of wages, of what firms sell and of land. In Budget tap a line to see how many people it pays and how much each gets.'}, {'Из казны можно взять любую сумму. Чем больше доля, тем скорее ревизия. С деньгами можно бежать за границу: домой тогда нельзя, и вас будут искать.', 'Any sum may be taken from the treasury. The bigger the part, the sooner the audit. You may flee abroad with the money: then there is no way home, and you will be looked for.'}, {'Пожертвовать городу может каждый, в ратуше. Город помнит всё, что вы дали: сначала табличка, потом почётный гражданин, потом улица.', 'Anybody may give to the town, at the Town Hall. The town remembers all you gave: first a plaque, then honorary citizen, then a street.'} },
  { {'У районов свои имена, достаток и порядок. Центр не всегда лучший: бывает, что пригород богаче. «План», «Списком» покажут все здания по районам.', 'Districts have names, wealth and order of their own. The centre is not always the best: a suburb may be richer. Plan, A list shows all buildings by district.'}, {'В богатом районе земля дороже, а магазины и подпольные дела продают больше.', 'In a rich district land costs more, and shops and illegal firms sell more.'}, {'Подпольный цех и приём ставок в бедном районе ловят реже. Риск виден при выборе места. Дело можно перевезти.', 'An illegal workshop or betting office is caught less often in a poor district. The risk is shown when you choose the place. A business can be moved.'}, {'Начальник полиции за еженедельный конверт делает облавы реже, мэр полгода прикрывает. Через четыре года придёт новый начальник.', 'For a weekly envelope the police chief makes raids rarer, the mayor covers you for half a year. After four years a new chief comes.'} },
  { {'Боковым кнопкам можно назначить своё: день, неделю, месяц, обед, вкладку. «Меню», «Боковые кнопки».', 'Side buttons can do what you like: day, week, month, a meal, a tab. Menu, Side buttons.'}, {'Игра сохраняется сама после каждого дня. Шесть ячеек нужны, чтобы держать несколько жизней.', 'The game saves itself after every day. Six slots keep several lives.'}, {'Героев создают один раз и хранят в «Новой жизни». Одним героем можно прожить разные жизни.', 'Heroes are made once and kept in New life. One hero can live many different lives.'} },
  {
    { {'С чего начать', 'Where to begin'}, {'шаги и что уже сделано', 'the steps and what is done'} },
    { {'Что на экране', 'What is on the screen'}, {'строка сверху, панель', 'the top line and the bar below'} },
    { {'Как идёт время', 'How time passes'}, {'день, неделя, смена, сон', 'day, week, shift, sleep'} },
    { {'Силы, болезни, смерть', 'Strength, illness, death'}, {'что убивает и что спасает', 'what kills and what saves'} },
    { {'Работа и учёба', 'Work and study'}, {'как растёт жалованье', 'how pay grows'} },
    { {'Дом и земля', 'House and land'}, {'комнаты, участки, снос', 'rooms, plots, demolition'} },
    { {'Своё дело', 'Your own business'}, {'ларёк, магазин, завод', 'a stall, a shop, a factory'} },
    { {'Дорога', 'The road'}, {'карта, билеты, палатка', 'the map, tickets, trips'} },
    { {'Развитие и игры', 'Growth and games'}, {'уровень, умения, бои', 'level, skills, fights, odd jobs'} },
    { {'Сцена и гастроли', 'Stage and tours'}, {'песни, группа, слава', 'songs, a band, fame'} },
    { {'Заведения и биржа', 'Trade and shares'}, {'кафе, сети, акции, валюта', 'cafes, chains, shares, currency'} },
    { {'Хозяева и здания', 'Owners and buildings'}, {'объявления, этажи, газета', 'notices, floors, the paper'} },
    { {'Улица и закон', 'The street and the law'}, {'грабители, банда, тюрьма', 'robbers, a gang, prison'} },
    { {'Беды и стройки', 'Disasters and great works'}, {'руины, дороги, плотины', 'ruins, roads, dams'} },
    { {'Люди и семья', 'People and family'}, {'друзья, любовь, дети', 'friends, love, children'} },
    { {'Город и мэр', 'The town and the mayor'}, {'выборы, казна, взятки', 'elections, treasury, bribes'} },
    { {'Суд и кодекс', 'The court and the code'}, {'сроки, помилование, казнь', 'terms, pardon, death'} },
    { {'Деньги города', 'The town\'s money'}, {'бюджет, побег, меценаты', 'budget, flight, patrons'} },
    { {'Районы города', 'Districts'}, {'богатые, бедные, облавы', 'rich, poor, raids'} },
    { {'Кнопки и сохранения', 'Buttons and saves'}, {'боковые кнопки, ячейки', 'side buttons, slots'} } },
  -- 22 challenges: the key, the name, what it asks, what is measured, the goal, the limit (days if negative, else age)
  {
    { 'zero', {'С нуля', 'From nothing'}, {'Отдать всё до копейки и за пять лет иметь $3000.', 'Give away every cent and have $3000 within five years.'}, 'money', 120000, -1680 },
    { 'pure', {'Чистые руки', 'Clean hands'}, {'Двадцать лет без суда, тюрьмы и ночных дел.', 'Twenty years with no trial, no prison and no night work.'}, 'days', 6720 },
    { 'home', {'Домосед', 'Stay-at-home'}, {'Пятнадцать лет не покидать город, где вы сейчас.', 'Fifteen years without leaving the town you are in now.'}, 'days', 5040 },
    { 'road', {'Перекати-поле', 'Tumbleweed'}, {'За десять лет побывать в двенадцати поселениях.', 'See twelve settlements within ten years.'}, 'seen', 12, -3360 },
    { 'kids', {'Большой стол', 'A big table'}, {'Вырастить четверых детей.', 'Raise four children.'}, 'kids', 4, 61 },
    { 'mayor', {'Молодой мэр', 'The young mayor'}, {'Стать мэром до тридцати шести лет.', 'Become mayor before you are thirty-six.'}, 'mayor', 1, 36 },
    { 'free', {'Вольная птица', 'Free as a bird'}, {'Двенадцать лет без начальника и жалованья.', 'Twelve years with no boss and no wages.'}, 'days', 4032 },
    { 'ace', {'Мастер на все сто', 'A hundred out of a hundred'}, {'Довести одно ремесло до ста.', 'Bring one craft to a hundred.'}, 'skill', 100, 71 },
    { 'rich', {'Четверть миллиона', 'A quarter of a million'}, {'Держать в кошельке $250000.', 'Have $250000 in your wallet.'}, 'cash', 10000000 },
    { 'old', {'Вековой дуб', 'The old oak'}, {'Дожить до восьмидесяти пяти.', 'Live to eighty-five.'}, 'age', 85 } },
  -- 23 life goals: the key, the name, what it asks, the quality the one who goes on gets, what is measured, the goal
  {
    { 'cap', {'Капитал', 'Capital'}, {'Держать в кошельке ', 'Hold in your wallet '}, 6, 'cash', 120000 },
    { 'home', {'Свой дом', 'A house of your own'}, {'Купить дом и жить в нём.', 'Buy a house and live in it.'}, 2, 'home', 1 },
    { 'uni', {'Диплом', 'A diploma'}, {'Окончить университет.', 'Graduate from a university.'}, 4, 'edu', 3 },
    { 'kids', {'Двое на ногах', 'Two on their feet'}, {'Вырастить двоих детей до восемнадцати.', 'Raise two children to eighteen.'}, 5, 'grown', 2 },
    { 'ace', {'Мастер', 'A master'}, {'Довести ремесло до шестидесяти.', 'Bring a craft to sixty.'}, 3, 'skill', 60 },
    { 'boss', {'Начальник', 'In charge'}, {'Стать руководителем или мэром.', 'Become an executive or a mayor.'}, 5, 'tier', 4 },
    { 'road', {'Дорога', 'The road'}, {'Побывать в десяти поселениях.', 'Visit ten settlements.'}, 2, 'seen', 10 },
    { 'fame', {'Имя', 'A name'}, {'Известность 50 хотя бы в одном городе.', 'Fame of 50 in at least one town.'}, 6, 'fame', 50 },
    { 'old', {'Долгий век', 'A long life'}, {'Дожить до семидесяти.', 'Live to seventy.'}, 1, 'age', 70 },
    { 'clean', {'Чистое имя', 'A clean name'}, {'Дожить до пятидесяти без тюрьмы.', 'Reach fifty without prison.'}, 4, 'age', 50 } },
  -- 24..30 the evening sheet by what the life came to (mayor, opus, rich, crook, star, poor, plain): two headlines, what
  -- somebody said, how such a one is called
  { {'Город снял шляпу', 'The town takes off its hat'}, {'Кабинет пуст, часы идут', 'The office is empty, the clock goes on'},
    {'«Ямы при нём были те же, но он хотя бы знал каждую», говорит дворник.', '"The potholes were the same, but each was known by name," says the street sweeper.'}, {'мэр', 'mayor'} },
  { {'Осталась вещь', 'The thing remains'}, {'Мастер вышел на минуту', 'The maker has stepped out for a minute'},
    {'«Я спросил, сколько осталось. Мне ответили: ещё чуть-чуть. Двадцать лет», говорит сосед.', '"I asked how much was left. A little more, I was told. Twenty years," says a neighbour.'}, {'мастер', 'maker'} },
  { {'Богатство осталось дома', 'The fortune stayed at home'}, {'Карманов там нет', 'There are no pockets there'},
    {'«Чаевые давали точно, до цента. Мы это уважали», говорит официант.', '"The tips were exact, to the cent. We respected that," says a waiter.'}, {'богач', 'rich person'} },
  { {'Весь город спит спокойно', 'The whole town sleeps soundly'}, {'Полиция прислала венок', 'The police sent a wreath'},
    {'«Мои часы вернулись по почте. С запиской, что они спешат», говорит судья.', '"My watch came back by post. With a note that it was fast," says the judge.'}, {'гроза округи', 'terror of the district'} },
  { {'Занавес', 'Curtain'}, {'Зал не расходится', 'The audience will not leave'},
    {'«Я был на всех выступлениях. Даже на тех, где просто покупали хлеб», говорит поклонник.', '"I was at every performance. Even the ones that were just buying bread," says an admirer.'}, {'любимец публики', 'darling of the public'} },
  { {'Ничего не осталось, кроме хороших слов', 'Nothing is left but kind words'}, {'Ушёл человек с дырявым карманом', 'Gone, with a hole in the pocket'},
    {'«Мне отдали последний пирожок. Я только потом понял, что последний», говорит мальчик.', '"I was given the last pie. Only later did I understand it was the last," says a boy.'}, {'человек без гроша', 'person without a cent'} },
  { {'Соседи заметили тишину', 'The neighbours noticed the silence'}, {'Чайник остыл', 'The kettle has gone cold'},
    {'«Каждое утро мы кивали друг другу. Сегодня я кивнул двери», говорит почтальон.', '"Every morning we nodded to each other. Today I nodded to the door," says the postman.'}, {'тихий человек', 'quiet person'} },
  -- 31..49 pages, in the order of PAGES below: t title, x text, o options. An option: l the words on it, x what came of it, and what it changes: mood,
  -- stress, fame, hon (the honour of the name), skill, health; m money: { 'g', dollars, a throw more } found,
  -- { 'v' } the sum of the page found, { 'p', per mille, low, top } a share of the purse gained, { 'l', ... } lost,
  -- { 'f', ... } spent if it is there; pay: the sum of the page is paid first; will, relic: what is
  -- chosen; st: the quality the relic adds a point to;
  -- try { quality, base } or luck (of a hundred) choose between ok and no, which change things in the same way.
  -- {n} the name, {m} a sum or a thing, {g} the money of the outcome, {he|she} by the one the page is about
  { t = {'Новая табличка','A new sign'}, x = {'На вашей улице меняют таблички. Теперь это улица имени: {n}. Мастер прибил её вверх ногами и говорит, что так заметнее.','They are changing the signs in your street. It is named after {n} now. The workman nailed the sign upside down and says it is easier to notice.'}, o = {
    { l = {'Рассказать, кто это был','Tell people who that was'}, mood = 8, try = { 5, 25 }, ok = { fame = 6, x = {'Вы знали больше, чем экскурсовод. Откуда, вы и сами не поняли. Вам хлопали.','You knew more than the guide. How, you could not say yourself. They clapped.'} }, no = { x = {'Вы перепутали годы, но с таким чувством, что их исправили на табличке.','You got the years wrong, but with such feeling that they corrected the sign.'} } },
    { l = {'Перевернуть табличку ночью','Turn the sign round at night'}, mood = 10, stress = -8, x = {'Под табличкой была старая надпись углём: «Я тут жил. Было весело». Вы прибили сверху, осторожно.','Under the sign there was an old line in charcoal: "I lived here. It was fun." You nailed the sign back over it, gently.'} } } },
  { t = {'Памятник без носа','A statue with no nose'}, x = {'На площади стоит памятник: {n}. Нос отбит, на голове голубь. Голубь сидит с таким видом, будто памятник поставили ему.','On the square stands a statue of {n}. The nose is gone, and there is a pigeon on the head. The pigeon looks as if the statue were his.'}, o = {
    { l = {'Вылепить новый нос','Model a new nose'}, fame = 5, mood = 6, x = {'Нос вышел ваш. Теперь памятник смотрит на вас с подозрением, и прохожие тоже.','It came out as your own nose. Now the statue looks at you with suspicion, and so do the passers-by.'} },
    { l = {'Поговорить с памятником','Have a talk with the statue'}, stress = -14, x = {'Вы пожаловались на жизнь. Голубь слушал внимательно и один раз кивнул.','You complained about life. The pigeon listened closely and nodded once.'} } } },
  { t = {'Параграф девятый','Paragraph nine'}, x = {'Соседский школьник учит урок: «{n}. Годы жизни: спросить у мамы. {Прославился|Прославилась} усами и честностью». Всё неправда, и вы это откуда-то знаете.','The boy next door is learning his lesson: "{n}. Years: ask Mum. Famous for a moustache and honesty." None of it is true, and somehow you know it.'}, o = {
    { l = {'Написать издателям','Write to the publishers'}, try = { 4, 22 }, ok = { fame = 4, m = { 'g', 25, 40 }, x = {'В новом издании усы убрали. Вам прислали гонорар {g}.', 'The new edition has no moustache. They sent you a fee: {g}.'} }, no = { x = {'Вам ответили, что усы утверждены министерством.','They replied that the moustache had been approved by the ministry.'} } },
    { l = {'Рассказать мальчику, как было','Tell the boy how it really was'}, mood = 12, x = {'Он получил двойку и лучшую историю в классе. Двойкой гордится.','He got the worst mark and the best story in the class. He is proud of the mark.'} } } },
  { t = {'Жестянка под полом','A tin under the floor'}, x = {'Под половицей нашлась жестянка. На крышке нацарапано: {n}. Внутри что-то звенит и пахнет мятой.','Under a floorboard there was a tin. {n}, says the scratched lid. Something jingles inside and smells of mint.'}, o = {
    { l = {'Открыть','Open it'}, mood = 8, m = { 'v' }, x = {'Деньги, леденец и записка: «Кто нашёл, тот и наследник. Леденец не есть». Ваши {g}.', 'Money, a sweet and a note: "Finders are heirs. Do not eat the sweet." You have {g}.'} },
    { l = {'Отнести в музей','Take it to the museum'}, fame = 9, x = {'Жестянка лежит под стеклом, рядом ваша фамилия мелким шрифтом. Леденец съел директор.','The tin lies under glass with your name beside it in small print. The director ate the sweet.'} },
    { l = {'Положить обратно и добавить своё','Put it back and add something'}, mood = 10, stress = -10, x = {'Вы добавили пуговицу и письмо тому, кто найдёт. Половица скрипнула довольно.','You added a button and a letter for whoever finds it. The floorboard creaked contentedly.'} } } },
  { t = {'Комната тринадцать','Room thirteen'}, x = {'В гостинице говорят, что в тринадцатом номере ходит {n}. Не пугает, а ищет тапок. Номер дешевле вдвое.','At the hotel they say {n} walks about in number thirteen. Not to frighten: looking for a slipper. The room is half price.'}, o = {
    { l = {'Переночевать','Spend the night'}, try = { 2, 35 }, ok = { x = {'В три часа скрипнуло. Вы молча протянули свой тапок. Больше там никто не ходит, а у вас один тапок и спокойная совесть.','At three something creaked. Without a word you held out your own slipper. Nobody walks there now, and you have one slipper and a clear conscience.'} }, no = { stress = 10, x = {'Вы вышли через окно, с одеялом. Этаж был первый, к счастью.','You left through the window, with the blanket. Luckily it was the ground floor.'} } },
    { l = {'Принести тапок и уйти','Leave a slipper and go'}, fame = 3, mood = 6, x = {'Утром тапка не было. Хозяин клянётся, что не он. Вам теперь всегда рады.','In the morning the slipper was gone. The landlord swears it was not him. You are always welcome there now.'} } } },
  { t = {'Долговая книга','The debt book'}, x = {'Старый трактирщик открыл книгу: {n}, не уплачено за суп, год стёрся. «Вы на это лицо похожи. С процентами {m}».','An old innkeeper opened his book: {n}, soup, never paid, the year rubbed off. "You have that face. With interest, {m}."'}, o = {
    { l = {'Заплатить за чужой суп','Pay for somebody else\'s soup'}, pay = true, fame = 6, mood = 8, x = {'Страницу вырвали и съели вдвоём, под суп. Суп и правда стоил того.','The page was torn out and eaten by the two of you, with soup. The soup was indeed worth it.'} },
    { l = {'Попросить показать рецепт','Ask to see the recipe'}, try = { 5, 20 }, ok = { skill = 4, x = {'Через час вы варили вместе. Долг забыли, соль тоже. Кулинарный навык вырос.','In an hour you were cooking together. The debt was forgotten, and so was the salt. Your cooking has improved.'} }, no = { x = {'«Рецепт стоил дороже супа», сказал трактирщик и захлопнул книгу вам на палец.','"The recipe cost more than the soup," said the innkeeper, and shut the book on your finger.'} } } } },
  { t = {'Старая женщина на скамейке','An old woman on a bench'}, x = {'Старуха взяла вас за рукав. «Ты глазами вылитый человек, которого я знала: {n}. Мы танцевали на крыше. Тебе говорили?»','An old woman took you by the sleeve. "You have the very eyes of somebody I knew: {n}. We danced on a roof. Did they tell you?"'}, o = {
    { l = {'Попросить рассказать','Ask her to tell you'}, mood = 10, stress = -10, x = {'Она рассказывала до фонарей. В этой истории была крыша, полиция и утка. Вы запомнили каждое слово.','She talked until the lamps were lit. The story had a roof, the police and a duck in it. You remembered every word.'} },
    { l = {'Пригласить на танец','Ask her to dance'}, mood = 18, fame = 3, x = {'Вы танцевали без музыки, у остановки. Водитель автобуса выключил мотор и подождал.','You danced without music, by the bus stop. The driver switched off the engine and waited.'} } } },
  { t = {'Песня о грозе округи','A song of the terror'}, x = {'В кабаке поют песню: {n} уходит по крышам с мешком, и луна держит лестницу. Двадцать куплетов. За столом плачут сыщики.','In the [1950:tavern|bar] they sing: {n} gets away over the roofs with a sack, and the moon holds the ladder. Twenty verses. At one table the detectives are weeping.'}, o = {
    { l = {'Спеть двадцать первый','Sing the twenty-first'}, mood = 8, try = { 5, 20 }, ok = { fame = 5, x = {'Вы сочинили его на ходу, с лошадью. Теперь все поют с лошадью.','You made it up on the spot, with a horse in it. Now everybody sings it with the horse.'} }, no = { x = {'Вы взяли слишком высоко. Луна уронила лестницу.','You pitched it too high. The moon dropped the ladder.'} } },
    { l = {'Спросить, где мешок','Ask where the sack is'}, luck = 33, ok = { m = { 'g', 80, 160 }, x = {'Один сыщик подмигнул и показал печную трубу. Внутри было {g}.', 'A detective winked and pointed at a chimney. Inside there was {g}.'} }, no = { x = {'Мешок искали вчетвером до утра. Нашли ещё одну песню.','Four of you looked for the sack until morning. You found another song.'} } } } },
  { t = {'Вещь, которая осталась','The thing that remained'}, x = {'Вы стоите перед работой, которую оставил человек по имени {n}: «{m}». Сторож говорит, что по ночам она чуть слышно вздыхает.','You stand before the work left by {n}: "{m}". The watchman says that at night it sighs, very quietly.'}, o = {
    { l = {'Смотреть, пока не закроют','Look until they close'}, mood = 14, skill = 4, x = {'Вас заперли внутри. Утром вы вышли другим человеком, с одной идеей и без завтрака.','They locked you in. In the morning you came out another person, with one idea and no breakfast.'} },
    { l = {'Найти ошибку','Find the mistake'}, stress = -8, try = { 6, 15 }, ok = { x = {'Вы нашли её: в углу, нарочно, крошечная рожица. Она подмигивает только тем, кто ищет.','You found it: a tiny face in the corner, put there on purpose. It winks only at those who look.'} }, no = { x = {'Ошибки нет. Сторож нашёл её в вас: вы стоите на его бутерброде.','There is no mistake. The watchman found one in you: you are standing on his sandwich.'} } } } },
  { t = {'Гадалка','A fortune teller'}, x = {'Гадалка смотрит на вашу ладонь и видит не вас. «Однажды здесь родится {n}. {m}. Вам просили передать: не занимайте лавочку у реки».','A fortune teller looks into your palm and sees somebody else. "One day {n} will be born here. {m}. You are asked to leave the bench by the river free."'}, o = {
    { l = {'Вырезать имя на лавочке','Carve the name on the bench'}, mood = 9, x = {'Вы вырезали имя и «занято». Через много лет кто-то сядет и очень удивится.','You carved the name and the word "taken". Many years from now somebody will sit down and be very surprised.'} },
    { l = {'Спросить про себя','Ask about yourself'}, stress = -5, mood = 4, x = {'«Вас будут вспоминать, когда моют посуду». Вы не поняли, но посуду с тех пор моете вдумчиво.','"They will remember you when they do the dishes." You did not understand, but since then you have washed up thoughtfully.'} } } },
  { t = {'Наказ','The last wish'}, x = {'Нотариус прочёл завещание и снял очки. В конце приписка: «Реши, за что тебя будут помнить. Только реши». Под ней подпись: {n}.','The notary read the will and took off his glasses. At the end there is a line: "Choose for yourself what they will remember you for. But choose." Signed: {n}.'}, o = {
    { l = {'Разбогатеть: {m} за десять лет','Grow rich: {m} in ten years'}, will = 'rich', x = {'Вы записали сумму на обоях. Обои переклеивать нельзя до срока.','You wrote the sum on the wallpaper. The wallpaper may not be changed until then.'} },
    { l = {'Прославить фамилию за десять лет','Make the name famous in ten years'}, will = 'fame', x = {'Вы репетировали подпись весь вечер. Особенно удался хвостик.','You practised your signature all evening. The flourish came out especially well.'} },
    { l = {'Десять лет жить честно','Ten years of honest life'}, will = 'pure', x = {'Нотариус пожал вам руку и на всякий случай пересчитал пальцы.','The notary shook your hand and counted his fingers, just in case.'} } } },
  { t = {'Ящик комода','The drawer'}, x = {'В нижнем ящике лежит то, что осталось от человека по имени {n}. Взять можно одно, остальное разойдётся по родне.','In the bottom drawer lies what {n} left behind. You may take one thing; the rest goes to the relatives.'}, o = {
    { l = {'Часы, которые спешат на семь минут','The watch that runs seven minutes fast'}, relic = 'watch', st = 5, x = {'Теперь вы всегда приходите раньше, и люди этому верят. Уговоры удаются чаще.','Now you always come early, and people trust that. Persuading works more often.'} },
    { l = {'Тяжёлый перстень','The heavy ring'}, relic = 'ring', st = 1, x = {'Перстень велик и стучит по столу сам. С вами перестали спорить: угрозы действуют сильнее.','The ring is too big and knocks on the table by itself. People no longer argue with you: threats work better.'} },
    { l = {'Стоптанные ботинки','The worn-down boots'}, relic = 'boots', st = 3, x = {'Они помнят все чёрные ходы. Ходят тихо, бегают быстро и иногда сворачивают сами.','They remember every back door. They walk quietly, run fast and sometimes turn off by themselves.'} } } },
  { t = {'Наказ исполнен','The wish is fulfilled'}, x = {'Вы пришли на кладбище и рассказали всё по порядку. Ветер перевернул страницу календаря у сторожа. {n} {был бы доволен|была бы довольна}.','You came to the cemetery and told it all in order. The wind turned a page of the watchman\'s calendar. {n} would have been pleased.'}, o = {
    { l = {'Поставить ограду получше','Put up a better fence'}, hon = 20, mood = 12, m = { 'f', 20, 10, 1500 }, x = {'Ограду узнают с дороги. Имя рода весит теперь больше.','The fence can be seen from the road. The family name weighs more now.'} },
    { l = {'Посидеть и помолчать','Sit there in silence'}, hon = 16, stress = -20, x = {'Молчали вдвоём. Так хорошо вы при жизни не разговаривали.','You were silent together. You never talked so well while both were alive.'} } } },
  { t = {'Срок вышел','Time is up'}, x = {'Десять лет прошли. Портрет, с которого смотрит {n}, висит чуть косо. Вы его поправляете, он опять косо.','Ten years have gone by. The portrait of {n} hangs a little crooked. You straighten it, and it is crooked again.'}, o = {
    { l = {'Попросить прощения вслух','Say sorry aloud'}, hon = -4, stress = -6, x = {'Портрет повисел и выпрямился. Может, подсохла верёвка.','The portrait hung there a while and straightened. Perhaps the string dried.'} },
    { l = {'Повернуть портрет к стене','Turn the portrait to the wall'}, hon = -12, mood = -6, x = {'На обороте оказалась надпись: «Со своим наказом мне тоже не повезло». Вы повернули обратно.','On the back was written: "I did not manage mine either." You turned it back again.'} } } },
  { t = {'Родственник с чемоданом','A relative with a suitcase'}, x = {'{n} говорит, что вы одной крови: общая прабабка, та самая, с попугаем. У вас никогда не было прабабки с попугаем. Попугай при этом настоящий.','{n} claims to be of your blood: the same great-grandmother, the one with the parrot. You never had one with a parrot. The parrot, though, is real.'}, o = {
    { l = {'Принять в семью','Take them in'}, mood = 5, luck = 55, ok = { hon = 4, x = {'Прабабка нашлась в церковной книге. Попугай знал вашу фамилию раньше вас.','The great-grandmother turned up in the parish book. The parrot had known your surname before you did.'} }, no = { m = { 'l', 80, 8, 3000 }, x = {'Утром не было ни родни, ни ложек. Остался попугай. Ушло {g}.', 'By morning the relative and the spoons were gone. The parrot stayed. It cost {g}.'} } },
    { l = {'Спросить попугая','Question the parrot'}, mood = 8, try = { 6, 20 }, ok = { hon = 3, x = {'Попугай сказал: «Не подписывай, дура». Гость побледнел и ушёл, попугай остался вам.','The parrot said: "Don\'t sign it, silly." The visitor turned pale and left. The parrot stayed with you.'} }, no = { x = {'Попугай потребовал адвоката.','The parrot demanded a lawyer.'} } } } },
  { t = {'Герцог или козокрад','A duke or a goat thief'}, x = {'Знаток родословных за {m} готов найти в вашем роду герцога. «Или козокрада. Обычно это один и тот же человек».','An expert in family trees will find you a duke for {m}. "Or a goat thief. It is usually the same person."'}, o = {
    { l = {'Заказать герцога','Order the duke'}, pay = true, luck = 60, ok = { hon = 8, x = {'Герцог нашёлся, с портретом и вашими ушами. Дом теперь здоровается с вами шляпой.','The duke was found, with a portrait and your ears. The street raises its hat to you now.'} }, no = { hon = -3, x = {'Нашёлся козокрад. Коза, зато, была из королевского стада.','It was the goat thief. The goat, however, came from the royal herd.'} } },
    { l = {'Заказать правду','Order the truth'}, pay = true, hon = 4, mood = 8, x = {'Сто лет простых людей: шли, пахали, чинили крыши, пели. Вы читали всю ночь, и ни разу не было скучно.','A hundred years of plain people: they walked, ploughed, mended roofs and sang. You read all night, and it was never dull.'} },
    { l = {'Отказаться','Decline'}, x = {'Знаток ушёл, но на визитке приписал: «Коза была хорошая».','The expert left, but wrote on the card: "It was a good goat."'} } } },
  { t = {'Семейный портрет','A family portrait'}, x = {'Фотограф просит не моргать восемь секунд. За это время собака обошла всех, дядя уснул, а из рамы на стене смотрит {n}.','The photographer asks you not to blink for eight seconds. In that time the dog has walked round everybody, an uncle has fallen asleep, and {n} looks on from a frame on the wall.'}, o = {
    { l = {'Снять ещё раз, всем серьёзно','Take it again, everybody serious'}, hon = 5, mood = 8, x = {'На втором снимке все серьёзны, кроме человека в раме. Раньше он не улыбался.','In the second picture everybody is serious except the person in the frame. There was no smile there before.'} },
    { l = {'Оставить этот, с собакой','Keep this one, with the dog'}, mood = 16, x = {'Через пятьдесят лет на нём узнают только собаку. Она вышла лучше всех.','In fifty years they will recognise only the dog. It came out best of all.'} } } },
  { t = {'Колбаса с вашей фамилией','A sausage with your name'}, x = {'Завод выпустил колбасу и назвал её вашей фамилией. Спрос огромный. Вас спрашивают на улице, свежий ли вы.','A factory has made a sausage and given it your surname. It sells splendidly. People in the street ask whether you are fresh.'}, o = {
    { l = {'Потребовать долю','Demand a share'}, try = { 4, 25 }, ok = { hon = -2, m = { 'p', 100, 150, 12000 }, x = {'Вам платят за имя и присылают обрезки. На счёт пришло {g}.', 'They pay for the name and send you the trimmings. You received {g}.'} }, no = { x = {'Суд решил, что колбаса носила фамилию раньше вас.','The court ruled that the sausage had held the name before you did.'} } },
    { l = {'Запретить','Forbid it'}, hon = 8, x = {'Колбасу переименовали в «Бывшую». Продаётся ещё лучше, но это уже не про вас.','The sausage was renamed "The Former". It sells even better, but that is no longer about you.'} } } },
  { t = {'Старая обида рода','An old family grudge'}, x = {'{n} требует ответа за то, что ваш предок в прошлом веке увёл у них мельника. Не мельницу. Мельника.','{n} demands satisfaction: last century your forebear stole their miller. Not the mill. The miller.'}, o = {
    { l = {'Вернуть мельника','Give the miller back'}, fame = 5, mood = 8, x = {'Нашли праправнука мельника. Он стоматолог, но согласился раз в год приходить и молоть кофе.','You found the miller\'s great-great-grandson. He is a dentist, but agreed to come once a year and grind coffee.'} },
    { l = {'Отстоять честь семьи','Defend the family honour'}, try = { 1, 30 }, ok = { hon = 7, x = {'Драка была короткой, по старинным правилам, в цилиндрах. Цилиндры пострадали больше.','The fight was brief, by the old rules, in top hats. The top hats suffered more.'} }, no = { health = -10, hon = 2, x = {'Вас побили, но очень вежливо. Семья гордится синяком.','You were beaten, but very politely. The family is proud of the bruise.'} } } } },
})

-- The shelf: what is kept outside a life -------------------------------------------------------------------------
-- the hall and the shelf are written in two files in turn (80_save): a write cut short leaves the one before
local function rd(name) return S.readFile(name) end
local keep
local function K()
  if not keep then
    keep = rd('simkeep.txt') or {}
    for _, key in ipairs({ 'stars', 'slots', 'worlds' }) do
      if type(keep[key]) ~= 'table' then keep[key] = {} end
    end
  end
  return keep
end
local function keepSave() return S.keepFile('simkeep.txt', S.dump(K())) end
local function hall() return rd('simhall.txt') or {} end
-- names are kept as pairs, so that the shelf reads right in either language
local function nameP(h)
  if h.name or not h.n then return h.name or { 'Вы', 'You' } end
  local a, b = P.pairs({ f = h.sex == 2, n = h.n, s = h.s })
  return { a[1] .. ' ' .. b[1], a[2] .. ' ' .. b[2] }
end
local function natP(t) return (S.st.nn or 1) > 1 and W.NATIONS[(W.natOf(t) + S.st.seed) % #W.NATIONS + 1] end
local function dateOf(s) return S.dmy(s.day, s.y0) end
local function meta()
  local st, h = S.st, hero()
  return { seed = st.seed, n = nameP(h), c = Town.pair(Hero.town()), cash = h.cash + h.bank, day = st.day, y0 = st.y0 }
end
function E.mark(k, v) Z().m[k] = v end
local function count(t) local n = 0; for _ in pairs(t) do n = n + 1 end return n end

-- Small tools of the hand-laid pictures ----------------------------------------------------------------------------
local function fit(s, size, w) return U.wrap(s, size, w)[1] or '' end
local function para(s, x, y, w, size, top)
  for i, l in ipairs(U.wrap(s, size, w)) do if i <= top then U.text(x, y, l, size); y = y + size + 4 end end
  return y
end
-- a star of ten points; a full one is drawn four times, each smaller: an engraving, not a blot
local STAR = { 0, -100, 25, -34, 95, -31, 40, 13, 59, 81, 0, 42, -59, 81, -40, 13, -95, -31, -25, -34, 0, -100 }
local function star(g, x, y, r, full)
  for f = full and 1 or 4, 4 do
    local p = {}
    for i = 1, 22 do p[i] = (i % 2 == 1 and x or y) + STAR[i] * r * f // 400 end
    g:polyline(p)
  end
end
-- "Are you sure?": q = { title, text, the word on the button, what to do, with what }
local function ask(title, text, label, fn, arg) return function() U.ask(title, text, label, fn, arg, true) end end
-- A plate of a list: a title, a line under it, a star (true or false) before them if asked, and a chevron if it opens
local function plate(title, line, fn, st)
  return { 'img', 62, function(g, x, y, w)
    U.round(x, y, w, 56)
    if fn then U.foot(x, y, w, 56); U.hit(x, y, w, 56, fn); U.chevron(x + w - 14, y + 28) end
    if st ~= nil then star(g, x + 22, y + 28, 13, st); x, w = x + 36, w - 36 end
    U.bold(x + 10, y + 5, fit(title, 18, w - 36), 18)
    U.text(x + 10, y + 30, fit(line, 15, w - 36), 15)
  end }
end
-- the screens of the menu and of a life that is over have no bars and no dock
for k in ('end_ask slots roster bio help obit '):gmatch('%S+') do U.bare[k] = true end

-- What a life came to ------------------------------------------------------------------------------------------------
local function fameTop(h) local b = 0; for _, v in pairs(h.fame or {}) do b = max(b, v) end return b end
local function kind()
  local h = hero()
  local m = Z().m
  return m.mayor and 1 or m.opus and 2 or (m.top or 0) >= 50000 * RATE and 3 or (m.cell or 0) >= 52 and 4
    or (m.fame or 0) >= 60 and 5 or h.cash + h.bank < 40 * RATE and not (h.home and h.home.own) and 6 or 7
end
local function score()
  local st, h, z = S.st, hero(), Z()
  local m = z.m
  local top, n = max(1, max(m.top or 0, h.cash + h.bank) // RATE), 0
  while top > 1 do top = top // 2; n = n + 1 end
  n = min(20, h.dead.age // 4) + min(15, n * 9 // 10) + min(12, max(m.fame or 0, fameTop(h)) // 8) + (m.opus and 10 or 0) + (m.mayor and 8 or 0)
    + min(9, (st.fam and #st.fam.kids or 0) * 3) + (z.ds == 2 and 6 or 0) + count(z.ad) * 2 - min(15, (m.cell or 0) // 26)
  top = 0
  for _, p in ipairs(h.pp) do
    if p.mate and p.mate >= 2 then n = n + 5 elseif not p.kin and p.rel >= 70 then top = 6 end
  end
  return clamp(n + top, 1, 100)
end
local function verdict(n)
  return n >= 85 and L('Жизнь, о которой пишут книги', 'A life they write books about') or n >= 65 and L('Большая жизнь', 'A great life')
    or n >= 45 and L('Хорошая жизнь', 'A good life') or n >= 25 and L('Обычная жизнь, а их ещё поискать', 'An ordinary life, and those are hard to find')
    or L('Короткий черновик', 'A short draft')
end
-- the cause, the place (and the country, if there are several) and the years
local function epi(cause, town, nat, age)
  return S.cap(T(Hero.CAUSE[cause] or Hero.CAUSE.ill)) .. ', ' .. T(town) .. (nat and ' (' .. T(nat) .. ')' or '') .. ', ' .. S.years(age)
end
-- the lines of the diary a life is remembered by: { year, рус, eng }, the oldest first
local function marks(top)
  local d, out = S.st.diary or {}, {}
  -- first what turned the life, then the last lines of the diary fill the page
  local best = S.Bio and S.Bio.miles(top) or {}
  top = top - #best
  for i = #d, 1, -1 do
    local e = d[i]
    if #out >= top then break end
    if e[2]=="life" and not e[4] then
    local ru, en, zh = S.Press.line(e, 'ru'), S.Press.line(e, 'en'), S.Press.line(e, 'zh')
    -- a language that could not be read keeps an empty line: it is left out there
    if #ru < 170 and not ru:find('^Новый год') and not en:find('^New year') then
      local r, own = { S.st.y0 + e[1] // 336, ru, en, z = zh ~= '' and zh or nil }, S.how[4]
      if own then r[own] = S.Press.line(e) end
      table.insert(out, 1, r)
    end
    end
  end
  for i = #out, 1, -1 do table.insert(best, out[i]) end
  table.sort(best, function(a, b) return a[1] < b[1] end)
  return best
end
-- The finished life goes to the hall. Called once, when the hero dies
local function bury()
  local st, h, z = S.st, hero(), Z()
  local d = h.dead
  if not d or d.rec then return end
  d.rec, z.k0, d.sc, d.came = true, kind(), score(), 1 + (st.fam and #st.fam.kids + #(st.fam.gk or {}) or 0) + max(0, h.fame and h.fame[d.town] or 0) * 4
  for _, p in ipairs(h.pp) do if p.rel >= 30 then d.came = d.came + 1 end end
  if z.dk and not z.ds then z.ds = 1 end
  local t, year, l = st.towns[d.town], st.y0 + d.day // 336, hall()
  l[#l + 1] = { n = nameP(h), f = h.sex == 2, b = year - d.age, d = year, a = d.age, k = z.k0, ca = d.cause, sc = d.sc, c = Town.pair(t),
    l = natP(t), w = z.m.opus, x = marks(3) }
  if #l > 24 then table.remove(l, 1) end
  S.keepFile('simhall.txt', S.dump(l))
end
local die0 = Hero.die
function Hero.die() die0(); pcall(bury) end

-- Challenges and goals: one measure of a life serves both ------------------------------------------------------------
-- days of the challenge, the town hall, cash, all the money, places seen, children, grown children, craft, schooling,
-- the post, fame, a house of one's own, age
local function measure(k, h, days)
  if k == 'days' then return days elseif k == 'mayor' then return h.mayor and 1 or 0 elseif k == 'cash' then return h.cash
  elseif k == 'money' then return h.cash + h.bank elseif k == 'seen' then return count(h.seen)
  elseif k == 'kids' or k == 'grown' then
    days = 0
    for _, c in ipairs(S.st.fam and S.st.fam.kids or {}) do if k == 'kids' or S.st.day - c.b >= 18 * 336 then days = days + 1 end end
    return days
  elseif k == 'skill' then return h.skill elseif k == 'edu' then return h.edu elseif k == 'tier' then return h.mayor and 4 or h.job and h.job.tier or 0
  elseif k == 'fame' then return fameTop(h) elseif k == 'home' then return h.home and h.home.own and 1 or 0 end
  return Hero.age()
end
local function dareOpen(z) local h = hero(); return not z.dk and not h.dead and S.st.day - h.day0 <= 90 and #z.heads == 0 end
-- a challenge: { key, name, text, what is measured, the goal, the limit: days (negative) or age } -> true won, false lost
local function dareNow(z, h)
  local d = D:get(22)[z.dk]
  local k, days, lim = d[1], S.st.day - z.dd, d[6] or 0
  if k == 'pure' and h.jail or k == 'home' and h.town ~= z.dc or k == 'free' and h.job then return false end
  if measure(d[4], h, days) >= (k == 'road' and z.dn or d[5]) then return true end
  if lim < 0 and days > -lim or lim > 0 and Hero.age() >= lim then return false end
end
local function dareTake(i)
  local st, h, z = S.st, hero(), Z()
  if not dareOpen(z) then return end
  z.dk, z.dd, z.dc, z.dn = i, st.day, h.town, min(12, max(3, #st.towns - 1))
  local d = D:get(22)[i]
  if i == 1 then
    -- every cent goes to the people of the town: nothing vanishes
    S.pay('hero', { h.town, 'folk' }, h.cash, 'gift'); S.pay('bank', { h.town, 'folk' }, h.bank, 'gift')
  end
  note({ 'Испытание: {1}. {2}', 'A challenge: {1}. {2}' }, d[2], { sums(d[3][1]), sums(d[3][2]) })
  S.save()
end
scr.dares = function()
  local z, st, list = Z(), K().stars, D:get(22)
  local open, s = dareOpen(z), list[z.dk]
  local b = { { 'h', L('Испытания', 'Challenges') }, { 's', L('звёзд ', 'stars ') .. count(st) .. L(' из ', ' of ') .. #list },
    { 't', s and (z.ds == 2 and L('Пройдено: ', 'Met: ') or z.ds == 1 and L('Сорвано: ', 'Lost: ') or L('Вы взялись: ', 'You have taken: ')) .. T(s[2]) .. '. ' .. sums(T(s[3]))
      or open and L('Одно на жизнь, взять можно в первые три месяца. Звёзды остаются навсегда.', 'One for a life, to be taken in the first three months. Stars stay for ever.')
      or L('Испытание берут в первые три месяца новой жизни.', 'A challenge is taken in the first three months of a new life.') } }
  for i, d in ipairs(list) do
    local name, what = T(d[2]), sums(T(d[3]))
    b[#b + 1] = plate(name, what, open and ask(name .. '?', what, L('Берусь', 'I take it'), dareTake, i), st[d[1]] and true or false)
  end
  return b
end
-- a goal: { key, name, text, the quality given, what is measured, the goal }
local function aimPair(a) local x = a[1] == 'cap' and S.money(a[6]) .. '.' or ''; return { a[3][1] .. x, a[3][2] .. x } end
local function gift(a) return '+1 ' .. S.lower(T(Hero.STATS[a[4]][1])) end
local function aimOf(id) for _, a in ipairs(D:get(23)) do if a[1] == id then return a end end end
-- how far a goal is, of a hundred
local function aimNow(a, z, h) return not (a[1] == 'clean' and z.dirty) and min(100, measure(a[5], h) * 100 // a[6]) or 0 end
local function aimTake(a)
  local z = Z()
  if #z.al >= 3 or hero().dead then return end
  if aimNow(a, z, hero()) >= 100 then S.note(L('Это уже сделано: возьмите цель потруднее.', 'That is done already: take a harder goal.')); return end
  z.al[#z.al + 1] = a[1]
  note({ 'Цель жизни: {1}. {2}', 'A life goal: {1}. {2}' }, a[2], aimPair(a))
  S.save()
end
scr.aims = function()
  local z, h = Z(), hero()
  local b, was = { { 'h', L('Цели жизни', 'Life goals') }, { 's', L('выбрано ', 'chosen ') .. #z.al .. L(' из 3', ' of 3') } }, {}
  for _, id in ipairs(z.al) do
    local a, d = aimOf(id), z.ad[id]
    was[id] = true
    b[#b + 1] = { 's', T(a[2]) .. ': ' .. T(aimPair(a)) .. ' ' .. gift(a) }
    local v = aimNow(a, z, h)
    b[#b + 1] = { 'bar', d and L('сделано в ', 'done in ') .. d or '', d and 100 or v, d and '' or a[1] == 'clean' and z.dirty and L('сидели', 'jailed') or v .. '%' }
  end
  if #z.al >= 3 or h.dead then
    b[#b + 1] = { 't', L('Цели не меняются. За каждую достигнутую тот, кто продолжит род, родится сильнее: +1 к свойству, и расти оно сможет выше.',
      'Goals do not change. For each one reached, whoever goes on is born stronger: +1 to a trait, and it can grow higher too.') }
    return b
  end
  b[#b + 1] = { 't', L('Выберите ещё ', 'Choose ') .. (3 - #z.al) .. L('. Сменить нельзя. Справа то, с чем родится наследник.', ' more. No changing later. On the right, what the heir is born with.') }
  for _, a in ipairs(D:get(23)) do
    if not was[a[1]] then
      local name, what = T(a[2]), T(aimPair(a))
      b[#b + 1] = plate(name .. ' · ' .. gift(a), what, ask(name .. '?', what .. L(' Цель нельзя будет сменить.', ' The goal cannot be changed.'), L('Взять', 'Take'), aimTake, a))
    end
  end
  return b
end

-- The evening sheet --------------------------------------------------------------------------------------------------
scr.obit = function()
  local st = S.st
  local h = st and st.hero
  local d = h and h.dead
  if not d then return {} end
  return { { 'img', 684, function(g, _, y)
    local z, Ti = Z(), S.Ties
    local o, t, year, n = D:get(23 + (z.k0 or 7)), st.towns[d.town], st.y0 + d.day // 336, d.sc or 1
    U.mid(0, 480, y, L('ВЕЧЕРНИЙ ЛИСТОК', 'THE EVENING SHEET'), 28, true)
    g:line(10, y + 36, 470, y + 36); g:line(10, y + 39, 470, y + 39); g:line(10, y + 65, 470, y + 65); g:line(10, y + 572, 470, y + 572)
    U.mid(0, 480, y + 43, Town.name(t) .. ' · ' .. year .. L(' · цена: одна слеза', ' · price: one tear'), 16)
    local s = T(o[(year + d.age) % 2 + 1])
    U.mid(0, 480, y + 74, s, U.width(s, 26) <= 440 and 26 or 20, true)
    local py = y + 114
    g:rect(14, py, 152, 166); g:rect(17, py + 3, 146, 160)
    S.Face.hero(g, 20, py + 5, 1.38)
    U.bold(180, py, fit(Hero.name(), 22, 284), 22)
    U.text(180, py + 30, (year - d.age) .. ' — ' .. year, 19)
    para(epi(d.cause, Town.pair(t), natP(t), d.age) .. '.', 180, py + 58, 284, 18, 3)
    U.text(180, py + 134, L('Проводить пришли: ', 'Came to say goodbye: ') .. (d.came or 1) .. L(' чел.', '.'), 18)
    py = para(T(o[3]), 16, py + 176, 448, 18, 3) + 4
    -- the last words of friends and foes: those of the ties, if that module is there, or of the closest friend
    local ok, a, b = pcall(Ti and Ti.words)
    if not (ok and type(a) == 'table') then
      for _, p in ipairs(h.pp) do if not p.kin and not p.mate and p.rel >= 60 and (not b or p.rel > b.rel) then b = p end end
      a = b and L('«Мы познакомились глупо и прожили хорошо», говорит друг, ', '"We met in a silly way and lived in a good one," says the friend, ') .. P.name(b) .. '.'
      b = nil
    end
    for _, q in ipairs(type(a) == 'table' and type(a[1]) == 'table' and a or { a, b }) do py = para(T(q), 16, py, 448, 18, 3) + 4 end
    for _, e in ipairs(marks(4)) do
      if py < y + 500 then U.bold(16, py, e[1] .. '', 16); py = para(S.how[4] and e[S.how[4]] or S.L(e[2], e[3]), 74, py, 390, 16, 2) + 3 end
    end
    -- what was left undone: a debt to a friend, and what other modules add
    local u, owe = {}, 0
    for _, p in ipairs(h.pp) do owe = owe + (p.lent or 0) end
    if owe > 0 then u[1] = L('долг другу ', 'a debt to a friend, ') .. S.money(owe) end
    for _, fn in ipairs(E.left) do u[#u + 1] = fn() end
    if u[1] and py < y + 520 then para(L('Осталось: ', 'Left undone: ') .. table.concat(u, ', ') .. '.', 16, py + 2, 448, 17, 2) end
    U.bold(16, y + 582, fit(verdict(n), 20, 350), 20); U.bold(376, y + 578, n .. '/100', 28)
    for i = 0, 4 do star(g, 34 + i * 40, y + 636, 15, n >= 10 + i * 18) end
    if z.dk then U.text(230, y + 626, fit(T(D:get(22)[z.dk][2]) .. (z.ds == 2 and L(': пройдено', ': met') or L(': нет', ': no')), 17, 236), 17) end
  end } }
end

-- The last page ------------------------------------------------------------------------------------------------------
local rtab = 2
local function library(tab) return function() rtab, U.page = tab, 1; if U.stack[#U.stack][1] ~= 'roster' then U.go('roster') end end end
local dead0 = scr.dead
scr.dead = function()
  local st = S.st
  local h = st and st.hero
  local old = dead0()
  local d = h and h.dead
  if not d then return old end
  local t, year = st.towns[d.town], st.y0 + d.day // 336
  local b = { { 'h', L('Жизнь окончена', 'The life is over') }, { 'h', Hero.name() },
    { 't', (year - d.age) .. ' — ' .. year .. '. ' .. epi(d.cause, Town.pair(t), natP(t), d.age) .. '.' },
    { 't', L('Осталось: ', 'Left behind: ') .. S.money(h.cash + h.bank) .. '.' }, { 'gap', 8 } }
  b[#b+1] = {'b',L('Здоровье и причины смерти','Health and causes of death'),go('mortality')}
  -- the buttons of the modules before (who goes on), all but their last: a new life is offered here
  for i = 1, #old - 1 do if old[i][1] == 'b' then b[#b + 1] = old[i] end end
  b[#b + 1] = { 'g', { L('Вечерняя газета', 'The evening paper'), go('obit') }, { L('Зал биографий', 'Hall of biographies'), library(2) },
    { L('Начать новую жизнь', 'Start a new life'), function() U.home('start'); U.go('creator') end }, { L('На главный экран', 'Main screen'), function() U.home('start') end } }
  return b
end

-- Those who lived before, and the family through generations -------------------------------------------------------
local function part(e) return clamp(hero().cash // 1000 * e[2], e[3] * RATE, e[4] * RATE) end
local function say(v, a, g)
  return (T(v):gsub('{([nmg])}', function(k)
    if k == 'n' then return T(a.n) elseif k == 'g' then return g or '' end
    return a.w and T(a.w) or a.sr and L('Нрав лёгкий, ноги длинные', 'A light temper and long legs') or S.money(a.v or 0)
  end):gsub('{([^{}|]*)|([^{}|]*)}', a.f and '%2' or '%1'))
end
-- what an option changes; answers the money that moved, in words
local function fx(e, a)
  local h, z, m = hero(), Z(), e.m
  -- the one applier of 42_self (here st is a quality and m the money of the page: both are this module's own)
  S.Self.apply(e, { as = { st = '_', m = '_', cash = '_' }, why = 'ill', floor = 12 })
  z.hon = clamp(z.hon + (e.hon or 0), -100, 100)
  z.relic = e.relic or z.relic
  -- the thing from the drawer: a point more to a quality, as the old game gave to persuading, threats and running
  if e.st then h.stats = h.stats or { 4, 4, 4, 4, 4, 4 }; h.stats[e.st] = h.stats[e.st] + 1 end
  if e.will then z.will = { k = e.will, n = e.will == 'rich' and a.v or 50, by = S.year() + 10 } end
  if not m then return end
  local k = m[1]
  local n = k == 'g' and (m[2] + S.rnd(m[3])) * RATE or k == 'v' and a.v or part(m)
  if k == 'f' and h.cash < n then return end
  if k == 'l' or k == 'f' then
    n = min(n, h.cash)
    S.pay('hero', { h.town, 'folk' }, n, 'legacy')
  else S.pay('world', 'hero', n, 'legacy') end
  return S.money(n)
end
local function choose(a, o)
  local h = hero()
  if o.pay then
    if h.cash < a.v then S.note(S.F(L('Не хватает денег: нужно {1}.', 'Not enough money: {1} needed.'), S.money(a.v))); return false end
    S.pay('hero', { h.town, 'biz' }, a.v, 'legacy')
  end
  local r = o.try and (S.rnd(100) <= clamp(o.try[2] + (h.stats and h.stats[o.try[1]] or 4) * 6, 8, 93) and o.ok or o.no)
    or o.luck and (S.rnd(100) <= o.luck and o.ok or o.no) or o
  local g = fx(o, a)
  if r ~= o then g = fx(r, a) or g end
  return say(r.x, a, g)
end
-- A page is read from the data section when it is shown; its options are made then and dropped with the screen.
-- All pages share one definition: the page shown is the first in the queue, a.i is its entry
local PAGES = 'wo_street wo_bust wo_book wo_chest wo_ghost wo_debt wo_old wo_thief wo_work wo_seer dy_will dy_relic dy_done dy_fail dy_cousin dy_tree dy_photo dy_sausage dy_rumble '
local PAGE = setmetatable({ t = function(a) return say(D:get(a.i).t, a) end, x = function(a) return say(D:get(a.i).x, a) end }, { __index = function(_, k)
  local a = k == 'o' and S.st.scenes[1].a
  local o = {}
  for i, q in ipairs(a and D:get(a.i).o or o) do o[i] = { function() return say(q.l, a) end, function() return choose(a, q) end } end
  return a and o
end })
for id in PAGES:gmatch('%S+') do Scene.def(id, PAGE) end
local function push(id, a)
  a.i = 31 + #PAGES:sub(1, PAGES:find(id, 1, true)):gsub('%S+', '')
  return Scene.push(id, a)
end
-- whose trace is found today: the pages each past life may leave, by what it came to
local TRACE = { 'wo_street wo_bust wo_book ', 'wo_street wo_work wo_book ', 'wo_bust wo_chest wo_book ', 'wo_thief wo_book ', 'wo_street wo_book ', 'wo_debt ', 'wo_debt ' }
local function clanWeek(z, h)
  local st = S.st
  local day, y, f = st.day, S.year(), z.heads[#z.heads]
  if h.jail and z.will then z.will.bad = true end
  if h.jail or h.army or Scene.waiting() > 0 then return end
  local a, w, id = f and { n = f.n, f = f.f }, z.will, nil
  if not f then
  elseif z.due and day >= z.due then
    local n = h.cash // RATE * 3
    local s = n >= 100000 and 10000 or n >= 10000 and 1000 or 100
    a.v = max(2000, min(1000000, (n + s // 2) // s * s)) * RATE
    if push('dy_will', a) then z.due = nil end
    return
  elseif z.r2 and day >= z.r2 then if push('dy_relic', a) then z.r2 = nil end return
  elseif w and (w.k == 'rich' and h.cash + h.bank >= w.n or w.k == 'fame' and (h.fame and h.fame[h.town] or 0) >= w.n or w.k == 'pure' and not w.bad and y >= w.by) then
    if push('dy_done', a) then z.will = nil; note({ 'Наказ семьи исполнен.', 'The family wish is fulfilled.' }) end
    return
  elseif w and (w.bad or y > w.by) then if push('dy_fail', a) then z.will = nil end return end
  if day - h.day0 < 150 or S.hash(st.seed, day, 93) % 6 > 0 then return end
  local out = {}
  if f and day - (z.fd or -999) > 500 then
    for k in ('dy_cousin dy_tree dy_photo dy_sausage dy_rumble'):gmatch('%S+') do if not z.used[k] then out[#out + 1] = k end end
  end
  if out[1] then
    id = out[S.rnd(#out)]
    a.v = part({ 0, 30, 12, 2500 })
    if id == 'dy_cousin' or id == 'dy_rumble' then
      local r = S.rnd(384)
      a.f, a.n = r % 2 == 0, nameP({ sex = r % 2 + 1, n = r % 12 + 1, s = r // 12 % 16 + 1 })
    end
    if push(id, a) then z.fd, z.used[id] = day, 1 end
    return
  end
  if day - (z.wd or -999) <= 420 then return end
  for i, e in ipairs(z.tr or {}) do
    if (z.used['t' .. i] or 0) < 2 then
      for k in (y < e.b and 'wo_seer' or y < e.d and '' or TRACE[e.k] .. (y - e.d < 55 and y - e.d >= 3 and 'wo_old ' or '') .. 'wo_ghost'):gmatch('%S+') do
        if not z.used[k] and (k ~= 'wo_work' or e.w) then out[#out + 1] = k; out[#out + 1] = i end
      end
    end
  end
  if not out[1] then return end
  local r = S.rnd(#out // 2) * 2
  id, r = out[r - 1], out[r]
  local e = z.tr[r]
  if push(id, { n = e.n, f = e.f, v = id == 'wo_chest' and (90 + S.rnd(200)) * RATE or part({ 0, 20, 6, 300 }), w = id == 'wo_work' and e.w or nil, sr = id == 'wo_seer' or nil }) then
    z.wd, z.used[id], z.used['t' .. r] = day, 1, (z.used['t' .. r] or 0) + 1
    note({ 'След прошлой жизни: {1}.', 'A trace of a past life: {1}.' }, e.n)
  end
end
S.on('week', function()
  local st = S.st
  local h = st and st.hero
  if not h or h.dead then return end
  local z = Z()
  local m = z.m
  m.top, m.fame, m.cell, m.mayor = max(m.top or 0, h.cash + h.bank), max(m.fame or 0, fameTop(h)), (m.cell or 0) + (h.jail and 1 or 0), m.mayor or h.mayor and true
  z.dirty = z.dirty or h.jail and true
  -- the challenge
  local r = z.dk and not z.ds and dareNow(z, h)
  if r or r == false and not z.ds then
    local d, s = D:get(22)[z.dk], K().stars
    z.ds = r and 2 or 1
    if r then
      s[d[1]] = (s[d[1]] or 0) + 1
      keepSave()
      S.Self.fame(h.town, 8)
      note({ 'Испытание пройдено: {1}.', 'A challenge met: {1}.' }, d[2])
    end
    S.note(r and L('Испытание пройдено: ', 'Challenge met: ') .. T(d[2]) .. L(': звезда ваша, навсегда.', ': the star is yours, for ever.')
      or L('Испытание сорвано', 'The challenge is lost') .. '. ' .. T(d[2]) .. L(': не вышло. Жизнь продолжается без зрителей.', ': it did not work out. Life goes on without an audience.'))
  end
  -- the goals
  for _, id in ipairs(z.al) do
    local a = not z.ad[id] and aimOf(id)
    if a and aimNow(a, z, h) >= 100 then
      z.ad[id] = S.year()
      note({ 'Цель жизни достигнута: {1}. Тот, кто продолжит, родится сильнее: {2} +1.', 'A life goal reached: {1}. Whoever goes on is born stronger: {2} +1.' }, a[2], Hero.STATS[a[4]][1])
    end
  end
  clanWeek(z, h)
end)
-- A life begins: a few of those who lived before will leave their traces in it; the world is filed
local heirNow
S.on('begin', function()
  local st = S.st
  local h = st and st.hero
  if not h then return end
  local z, l, k = Z(), hall(), K()
  z.tr = {}
  for j = 1, min(4, #l) do
    local e = l[S.hash(st.seed, st.day, j) % #l + 1]
    local dup = T(e.n) == T(nameP(h))
    for _, q in ipairs(z.tr) do dup = dup or q.n == e.n end
    if not dup then z.tr[#z.tr + 1] = { n = e.n, f = e.f, b = e.b, d = e.d, k = e.k, w = e.w } end
  end
  if heirNow then return end
  for i = #k.worlds, 1, -1 do if k.worlds[i].seed == st.seed or i < #k.worlds - 6 then table.remove(k.worlds, i) end end
  k.worlds[#k.worlds + 1] = { seed = st.seed, y0 = st.y0, nn = st.nn or 1, sz = st.sz, n = Town.pair(st.towns[1]) }
  keepSave()
end)
-- a world from the card file is made again from its own number
local make0 = W.make
function W.make(seed, year, nn)
  local w = E.world
  E.world = nil
  local same = w and w.y0 == year and w.nn == nn
  if same then W.size(w.sz) end
  return make0(same and w.seed or seed, year, nn)
end
-- The one who goes on inherits a name with its honour and what the goals of the last life earned
local WEIGHT = { 14, 16, 8, -18, 8, 0, 3 }
local Fam = S.Family
local on = Fam and Fam.continueAs
if on then function Fam.continueAs(i)
  local st = S.st
  local old = st.hero
  local d = old.dead
  heirNow = true
  local r = on(i)
  heirNow = nil
  if not (r and d) then return r end
  local z, h = Z(), hero()
  local year, k = st.y0 + d.day // 336, z.k0 or 7
  z.heads[#z.heads + 1] = { n = nameP(old), f = old.sex == 2, b = year - d.age, d = year, age = min(70, d.age), look = old.look, k = k, w = z.m.opus }
  if #z.heads > 8 then table.remove(z.heads, 1) end
  z.hon = clamp(z.hon + WEIGHT[k], -100, 100)
  S.Self.fame(h.town, z.hon // 4)
  -- the honour of the name speaks for the heir, or frightens
  h.stats = h.stats or { 4, 4, 4, 4, 4, 4 }
  if z.hon >= 50 or z.hon <= -50 then h.stats[z.hon > 0 and 5 or 1] = min(10, h.stats[z.hon > 0 and 5 or 1] + 1) end
  for _, id in ipairs(z.al) do
    local a = z.ad[id] and aimOf(id)
    if a then
      h.stats[a[4]] = min(10, h.stats[a[4]] + 1)
      note({ 'Цели прошлой жизни: {1} +1 ({2}).', 'Goals of the last life: {1} +1 ({2}).' }, Hero.STATS[a[4]][1], a[2])
    end
  end
  z.m, z.will, z.k0, z.al, z.ad, z.dirty, z.dk, z.ds, z.due, z.r2 = {}, nil, nil, {}, {}, nil, nil, nil, st.day + 5, st.day + 60
  S.save()
  return true
end end
scr.clan = function()
  local z = Z()
  local r, w, hon = z.relic, z.will, z.hon
  local b = { { 'h', L('Род: ', 'The house of ') .. P.last(Hero.name()) }, { 's', L('поколение ', 'generation ') .. #z.heads + 1 },
    { 'bar', L('Честь рода', 'Honour of the name'), (hon + 100) // 2, hon .. '' } }
  if r then
    b[4] = { 's', L('Из ящика комода: ', 'From the drawer: ') .. (r == 'watch' and L('часы, которые спешат', 'the watch that runs fast')
      or r == 'ring' and L('тяжёлый перстень', 'the heavy ring') or L('стоптанные ботинки', 'the worn-down boots')) }
  end
  if w then
    b[#b + 1] = { 't', (w.k == 'rich' and L('Наказ: накопить ', 'The wish: save up ') .. S.money(w.n) or w.k == 'fame' and L('Наказ: известность 50 в своём городе', 'The wish: fame 50 in your town')
      or L('Наказ: десять лет без суда и ночных дел', 'The wish: ten years with no trial and no night work')) .. L(', до ', ', by ') .. w.by .. L(' года', '') }
  end
  b[#b+1] = {'b',L('Наследие семьи','Family legacy'),go('legacy')}
  for i = #z.heads, 1, -1 do
    local q = z.heads[i]
    b[#b + 1] = { 'img', 120, function(g, x, y, wd)
      U.round(x, y, wd, 112)
      g:rect(x + 8, y + 6, 92, 100)
      S.Face.who(g, x + 10, y + 8, 0.8, q)
      U.bold(x + 114, y + 10, fit(T(q.n), 20, wd - 122), 20)
      U.text(x + 114, y + 38, fit(q.b .. ' — ' .. q.d .. ' · ' .. T(D:get(23 + q.k)[4]), 18, wd - 122), 18)
      if q.w then para('«' .. T(q.w) .. '»', x + 114, y + 64, wd - 124, 16, 2) end
    end }
  end
  return b
end

-- Save slots: the automatic one (0) is the life in play; five more are copies of it --------------------------------------
local function slotDo(a)
  local i, c, k = a[2], ctx.storage, K()
  local f = 'sim' .. i .. '.txt'
  local old = k.slots[i]
  local other = old and old.alt
  if a[1] == 1 then
    -- Keep the previous slot untouched until both the new data and its directory entry are verified.
    local alt = old and not other or nil
    if not (S.save() and S.writeFile(alt and f .. 'b' or f, S.saved())) then
      S.note(L('Не удалось записать на карту памяти', 'SD write failed')); return
    end
    local entry = meta()
    entry.alt = alt
    k.slots[i] = entry
    if not keepSave() then
      k.slots[i] = old
      S.note(L('Не удалось записать список ячеек.', 'Cannot write slot list.')); return
    end
    S.note(L('Записано в ячейку ', 'Saved to slot ') .. i .. '.')
    return
  elseif a[1] == 2 then
    if i == 0 then S.forget() else pcall(c.remove, c, f); pcall(c.remove, c, f .. 'b') end
    k.slots[i] = nil
  else
    local ok, s = pcall(c.read, c, other and f .. 'b' or f)
    if not (i > 0 and ok and S.restore(s) or i == 0 and S.load()) then
      S.note(L('Сохранение не читается.', 'This save cannot be read.'))
      return
    end
    k.slots[0] = meta()
    U.home(hero().dead and 'dead' or 'hero')
  end
  if not keepSave() then S.note(L('Не удалось записать список ячеек.', 'Cannot write slot list.')) end
end
local function now(a) return function() slotDo(a) end end
scr.slots = function()
  local sl = K().slots
  local h = S.st and S.st.hero
  local live = h and not h.dead
  local b = { { 'h', L('Сохранения', 'Saves') } }
  for i = 0, 5 do
    local s = i == 0 and live and meta() or sl[i]
    local what, g = s and T(s.n) .. ', ' .. dateOf(s), { 'g' }
    b[#b + 1] = { 's', (i == 0 and L('Авто', 'Auto') or L('Ячейка ', 'Slot ') .. i) .. ': ' .. (s and what .. ' · ' .. T(s.c) .. ' · ' .. S.money(s.cash) or L('пусто', 'empty')) }
    if s and not (i == 0 and live) then
      g[2] = { L('Открыть', 'Open'), ask(L('Открыть ячейку ', 'Open slot ') .. i .. '?', L('Текущая жизнь в автосохранении будет заменена этой. Если она нужна, сначала запишите её в свободную ячейку.',
        'The current autosaved life will be replaced. If you need it, save it to a free slot first.'), L('Открыть', 'Open'), slotDo, { 0, i }) }
    end
    if live and i > 0 then
      g[#g + 1] = { L('Записать', 'Save'), s and ask(L('Перезаписать ячейку ', 'Overwrite slot ') .. i .. '?', what .. L('. Эта запись исчезнет.', '. This save will be lost.'), L('Перезаписать', 'Overwrite'), slotDo, { 1, i })
        or now({ 1, i }) }
    end
    if s and (i > 0 or not live) then
      g[#g + 1] = { L('Удалить', 'Delete'), ask(L('Удалить сохранение?', 'Delete this save?'), what .. L('. Вернуть его будет нельзя.', '. It cannot be restored.'), L('Удалить', 'Delete'), slotDo, { 2, i }) }
    end
    if g[2] then b[#b + 1] = g end
  end
  return b
end
-- the automatic slot is described anew once a month of the game, and forgotten with the life
S.on('saved', function()
  local st = S.st
  local m = K().slots[0]
  if not m or m.day // 28 ~= st.day // 28 or m.y0 ~= st.y0 or m.seed ~= st.seed then
    keep.slots[0] = meta()
    keepSave()
  end
end)
S.on('forgot', function()
  K().slots[0] = nil
  keepSave()
end)

-- The card file: worlds and finished lives ---------------------------------------------------------------------------
local function lifeLine(e) return epi(e.ca, e.c, e.l, e.a) end
local function useWorld(e)
  local C = S.Create
  E.world, C.year, C.nations, C.code = e, e.y0, e.nn, ''
  U.home('start'); U.go('creator')
end
scr.roster = function()
  local list = rtab == 1 and K().worlds or hall()
  local b = { { 'h', L('Картотека', 'Library') }, U.tabs({ L('Миры', 'Worlds'), L('Биографии', 'Lives') }, rtab, function(k) library(k)() end) }
  if not list[1] then
    b[3] = { 't', rtab == 1 and L('Здесь появятся миры, в которых вы уже жили.', 'Worlds you have lived in appear here.') or L('Здесь останутся прожитые жизни.', 'Finished lives stay here.') }
  end
  for i = #list, 1, -1 do
    local e = list[i]
    local s = rtab == 1 and L('Стран: ', 'Countries: ') .. e.nn .. ' · #' .. e.seed or lifeLine(e)
    b[#b + 1] = rtab == 1 and plate(T(e.n) .. '  ·  ' .. e.y0, s, ask(T(e.n) .. '?', s, L('Выбрать', 'Use'), useWorld, e))
      or plate(T(e.n) .. ' (' .. e.b .. ' — ' .. e.d .. ')', s, go('bio', i))
  end
  return b
end
scr.bio = function(i)
  local e = hall()[i]
  if not e then return { { 'h', L('Подробности не сохранились.', 'No details are left.') } } end
  local b = { { 'h', L('Прожитая жизнь', 'A finished life') }, { 't', T(e.n) .. ' (' .. e.b .. ' — ' .. e.d .. '), ' .. T(D:get(23 + e.k)[4]) .. '. ' .. lifeLine(e) .. '.' },
    { 't', verdict(e.sc) .. ': ' .. e.sc .. '/100.' }, { 't', e.w and '«' .. T(e.w) .. '»' or '' } }
  for _, m in ipairs(e.x) do local s = S.how[4] and m[S.how[4]] or S.L(m[2], m[3]); if s ~= '' then b[#b + 1] = { 's', m[1] .. ' · ' .. s } end end
  return b
end

-- "How to play" --------------------------------------------------------------------------------------------------------
-- entry 1: the first steps { name, advice }; entries 2..20: the paragraphs of a topic; 21: the names of the topics
local function stepDone(k, h)
  local n = 0
  for _, p in ipairs(h.pp) do if p.mate then n = 9 elseif not p.kin then n = n + 1 end end
  return ({ h.home, h.job or h.mayor, h.shifts >= 6, h.cash + h.bank >= 50 * RATE, h.edu >= 2 or h.learnt > 0, n >= 2, n >= 9 or #Z().al >= 3 or h.home and h.home.own })[k]
end
local function topic(n) return function() U.stack[#U.stack][2] = n; U.page = 1 end end
scr.help = function(k)
  local list = D:get(21)
  if not k then
    return { { 'h', L('Как играть', 'How to play') }, { 'img', 560, function(_, x, y, w)
      local cw = (w - 8) // 2
      for i, d in ipairs(list) do
        local bx, by = x + (i - 1) % 2 * (cw + 8), y + (i - 1) // 2 * 56
        U.round(bx, by, cw, 50); U.foot(bx, by, cw, 50)
        U.bold(bx + 8, by + 3, fit(T(d[1]), 17, cw - 14), 17)
        U.text(bx + 8, by + 27, fit(T(d[2]), 14, cw - 14), 14)
        U.hit(bx, by, cw, 50, topic(i))
      end
    end } }
  end
  local b, h = { { 'h', T(list[k][1]) } }, S.st and S.st.hero
  local live, told = h and not h.dead, 0
  for i, s in ipairs(D:get(k)) do
    if k > 1 then b[#b + 1] = { 't', sums(T(s)) }; b[#b + 1] = { 'gap', 8 }
    else
      local done = live and stepDone(i, h)
      b[#b + 1] = { 'img', 30, function(g, x, y)
        g:rect(x, y + 2, 20, 20)
        if done then U.fill(x + 4, y + 6, 12, 12) end
        U.bold(x + 32, y, sums(T(s[1])), 20)
      end }
      if not done and told < 4 then b[#b + 1] = { 's', sums(T(s[2])) } end
      if not done then told = told + 1 end
    end
  end
  b[#b + 1] = { 'g', { L('Все темы', 'All topics'), topic(nil) }, { L('Дальше', 'Next'), topic(k % #list + 1) } }
  return b
end

-- The menu, with the language and the state of the program --------------------------------------------------------------
scr.menu = function()
  local st = S.st
  local live = st and st.hero and not st.hero.dead
  return { { 'h', L('Меню', 'Menu') },
    { 'b', L('Сохранения', 'Saves'), go('slots') },
    { 'b', L('Миры и прожитые жизни', 'Worlds and finished lives'), library(1) },
    { 'b', L('Как играть', 'How to play'), go('help') },
    { 'b', L('Язык: русский', 'Language: English'), go('lang') },
    { 'b', L('Журнал ошибок', 'Error log'), go('log') },
    { 'b', L('Новая жизнь', 'New life'), go('creator') },
    { 'b', L('Выйти в начало', 'Exit to the start screen'), function() if not live or S.save() then U.home('start') end end },
    { 'b', L('Выйти из игры', 'Leave the game'), function()
      if live and not S.save() then return end
      S.note(L('Всё записано. Если игра не закрылась, нажмите клавишу под экраном.', 'All saved. If the game is still open, press the pad under the screen.'))
      pcall(ctx.quit, ctx)
    end },
    { 's', 'Life17 ' .. S.ver .. (st and L(' · мир #', ' · world #') .. st.seed or '') .. ' · ' .. S.memKB() .. ' KB' } }
end
-- every language is called by its own name, so that whoever cannot read the screen finds the way out
scr.lang = function()
  local b = { { 'h', L('Язык', 'Language') } }
  for l in ('en es ru zh'):gmatch('%a+') do
    b[#b + 1] = { 'b', S.TONGUES[l][2], function() if l ~= S.lang then S.setLang(l) end; U.back() end, S.lang == l and L('выбран', 'chosen') or nil }
  end
  return b
end
local start0 = scr.start
scr.start = function()
  local b = start0()
  table.insert(b, { 'g', { L('Сохранения', 'Saves'), go('slots') }, { L('Картотека', 'Library'), library(2) },
    { L('Как играть', 'How to play'), go('help') }, { S.lang == 'en' and 'Language' or L('Язык', 'Language') .. ' · Language', go('lang') }, { L('Выход', 'Leave'), function() if S.st and S.st.hero and not S.st.hero.dead and not S.save() then return end; S.note(L('Всё записано. Если игра не закрылась, нажмите клавишу под экраном.', 'All saved. If the game is still open, press the pad under the screen.')); pcall(ctx.quit, ctx) end } })
  return b
end
local n = #U.dealsMore
U.dealsMore[n + 1] = { {'Цели жизни', 'Life goals'}, 'aims' }
U.dealsMore[n + 2] = { {'Испытания', 'Challenges'}, 'dares' }
U.dealsMore[n + 3] = { {'Род', 'The house'}, 'clan' }
