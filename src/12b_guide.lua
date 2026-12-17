-- 12b_guide.lua: "How to play" by topics, the list of first steps, choosing a ready hero, actions of the side buttons
local V = App.V
local fl, min, max, clamp = App.math.fl, App.math.min, App.math.max, App.math.clamp
local L = V.L
local W, Hero, Store = V.World, V.Hero, V.Store
local function T(v) return L(v[1], v[2]) end
local G = { topic = nil }
V.Guide = G

-- ---------------------------------------------------------------- first steps: what is done and what is next
local STEPS = {
  { {'Найти, где спать','Find a place to sleep'}, {'Без крыши ночь даёт 24 бодрости, а смена отнимает 40. Комната или общежитие: «Место», «Жильё».','Without a roof a night gives 24 energy and a shift takes 40. A room or a dormitory: Place, Housing.'}, function(p) return p.housing ~= 'none' end, 'housing' },
  { {'Найти работу','Find a job'}, {'«Место», «Работа». Берите любую подходящую: опыт и навык откроют следующую.','Place, Work. Take any that fits: experience and skill open the next one.'}, function() return V.Jobs.current ~= nil or V.Biz and #V.Biz.firms > 0 or V.Politics.mayorCid > 0 end, 'jobs' },
  { {'Дожить до получки','Live until payday'}, {'Нажмите «Неделя» вверху. Платят по понедельникам, еда и жильё спишутся сами.','Press Week at the bottom. You are paid on Mondays; food and rent are charged by themselves.'}, function(p) return (p.weeksExp or 0) >= 1 end, nil },
  { {'Отложить $50','Save $50'}, {'Это запас на болезнь. Врач стоит от $6, пропущенная неделя дороже.','A reserve for illness. A doctor costs from $6, a lost week costs more.'}, function(p) return p.cash >= 50 end, nil },
  { {'Выучиться или вырасти в ремесле','Study or grow in a trade'}, {'Вечерняя школа: «Место», «Учёба». Навык растёт и сам, на каждой смене.','Evening school: Place, Study. Skill also grows by itself with every shift.'}, function(p) return (p.edu or 1) >= 2 or V.EduLaw.course ~= nil end, 'edu_law' },
  { {'Познакомиться с людьми','Meet people'}, {'«Место», «Люди». Друзья подскажут работу, помогут деньгами, проголосуют за вас.','Place, People. Friends find you work, help with money and vote for you.'}, function() return #V.Know.contacts >= 2 end, 'place' },
  { {'Выбрать, ради чего жить','Choose what to live for'}, {'«Дела», «Цели жизни»: выберите три. За каждую достигнутую наследник родится сильнее.','Affairs, Life goals: choose three. For each one reached the heir is born stronger.'}, function(p) return V.Goal and V.Goal.chosen() >= 3 or p.housing == 'own' or V.Biz and #V.Biz.firms > 0 or V.Family and V.Family.p ~= nil or V.Politics.mayorCid > 0 end, 'goals' },
}
function G.nextStep() for k, s in ipairs(STEPS) do if not s[3](V.person) then return k, s end end end

local TOPICS = {
  { {'С чего начать','Where to begin'}, {'шаги и что уже сделано','the steps and what is done'} },
  { {'Что на экране','What is on the screen'}, {'строка сверху, панель','the top line and the bar below'}, {
    {'Верхняя строка: время, деньги, здоровье (Зд), бодрость (Бодр), сытость (Сыт), нервы (Нерв). Первые три чем больше, тем лучше. Нервы наоборот.','Top line: time, money, health (HP), energy (En), food (Fd), stress (St). The more the better, except stress.'},
    {'Внизу пять вкладок. «Карта»: куда идти. «Место»: всё, что можно делать в городе. «Герой»: здоровье, умения, сумка. «Дела»: всё начатое. «Дневник»: что уже было.','Five tabs below. Map: where to go. Place: all you can do in town. Hero: health, skills, bag. Affairs: everything begun. Journal: what has happened.'},
    {'Рядом две кнопки времени: «День» и «Неделя». Они есть почти на каждом экране.','Next to them are two buttons of time: Day and Week. They are on almost every screen.'},
    {'Строка с угловой скобкой справа открывается. Стрелка слева вверху возвращает назад.','A row with a bracket on the right opens. The arrow at the top left goes back.'} } },
  { {'Как идёт время','How time passes'}, {'день, неделя, смена, сон','day, week, shift, sleep'}, {
    {'Каждое дело занимает часы: прогулка, врач, учёба. Когда часы кончились, нажмите «День»: герой отработает смену, поест, поспит и проснётся завтра в восемь.','Everything takes hours: a walk, a doctor, study. When they run out, press Day: the hero works the shift, eats, sleeps and wakes at eight tomorrow.'},
    {'«Неделя» проживает семь дней сразу. Если случится что-то важное, время само остановится и спросит вас.','Week lives seven days at once. If something important happens, time stops by itself and asks you.'},
    {'Темп работы и еду на неделю выбирают в «Плане недели»: нажмите на строку справа от даты.','The pace of work and the food are set in the Week plan: tap the line to the right of the date.'},
    {'Месяц целиком можно прожить через календарь: нажмите на дату.','A whole month can be lived from the calendar: tap the date.'} } },
  { {'Силы, болезни, смерть','Strength, illness, death'}, {'что убивает и что спасает','what kills and what saves'}, {
    {'Бодрость возвращает только сон: под крышей 75, в общежитии 60, на улице 24. Смена отнимает от 32 до 56.','Only sleep restores energy: 75 under a roof, 60 in a dormitory, 24 outside. A shift takes 32 to 56.'},
    {'Нажмите на любой показатель в верхней строке: откроется, что с ним делать. Нервы снимают бар, баня, парк, отдых. У самого края игра предложит сама.','Tap any figure in the top line to see what to do about it. The bar, the bath house, the park and rest calm the nerves. At the very edge the game offers by itself.'},
    {'Умереть можно: от старости, болезни, травмы на работе, аварии, голода и глупости. Точный риск на год показан в «Герой», «Здоровье».','You can die: of age, illness, an injury at work, a crash, hunger or foolishness. The risk for a year is shown in Hero, Health.'},
    {'Раз в год проходите осмотр: тяжёлые болезни сначала молчат. После смерти можно продолжить жизнь за своего ребёнка.','Have a check-up once a year: serious illnesses are silent at first. After death you may go on as your child.'} } },
  { {'Работа и учёба','Work and study'}, {'как растёт жалованье','how pay grows'}, {
    {'Есть простая работа, где нужны руки, и места с дипломом. Под каждой вакансией написано, чего вам не хватает.','There is simple work for hands and there are posts for a diploma. Each vacancy says what you lack.'},
    {'В деревне платят меньше и жить дешевле, в столице наоборот. Заводы закрываются, а кто не учится, отстаёт: строка под должностью скажет, как вы на счету.','A village pays less and costs less, a capital the other way round. Plants close, and those who stop learning fall behind: the line under your post tells how you stand.'},
    {'Жалованье растёт с навыком, через пару месяцев появится «Повышение». Где дела плохи, чаще сокращают.','Pay grows with skill; after a couple of months comes Promotion. A town in decline lays people off more often.'},
    {'Раз в неделю на работе берут трудное дело и делают его руками: операция, диагноз, порошок, деталь, проводка, касса, отчёт. Три звезды дают деньги, навык и славу. О работе потом вспоминают, и не всегда добром.','Once a week you may take a hard task and do it by hand: an operation, a diagnosis, a powder, a part, wiring, the till, a report. Three stars give money, skill and fame. People remember the work later, not always kindly.'},
    {'Водители, машинисты и лётчики ходят в рейсы по карте: выбирайте скорость, следите за усталостью и топливом. Врачи, мастера, репортёры и следователи выезжают в сёла.','Drivers, engine drivers and pilots make runs over the map: choose the speed, watch tiredness and fuel. Doctors, craftsmen, reporters and detectives drive out to villages.'},
    {'Тяжёлая работа опаснее. Начальников шлют в командировки. В ратуше можно быть честным или брать: «Дела», «Служба».','Heavy work is more dangerous. Managers are sent on trips. At the Town Hall you may be honest or take money: Affairs, Service.'} } },
  { {'Дом и земля','House and land'}, {'комнаты, участки, снос','rooms, plots, demolition'}, {
    {'Дом покупают готовым или строят на своём участке. Внутри вы сами решаете, где кухня, а где баня, и сдаёте лишние комнаты.','Buy a ready house or build on your own plot. Inside you decide where the kitchen and the bath are, and let spare rooms.'},
    {'План города: «Место», «План». Нажмите на любое здание или участок, и внизу появится всё, что с ним можно сделать.','The town plan: Place, Plan. Tap any building or plot and everything you can do with it appears below.'},
    {'Чужой магазин или завод можно выкупить и работать, а можно купить под снос и построить своё.','Another man\'s shop or plant can be bought and run, or bought to be pulled down for something of your own.'},
    {'Строят подрядчики: дешёвые тянут и пропадают, дорогие приходят вовремя.','Contractors build: cheap ones are late and vanish, dear ones are on time.'} } },
  { {'Своё дело','Your own business'}, {'ларёк, магазин, завод','a stall, a shop, a factory'}, {
    {'Начните с ларька за $350: он не требует рабочих. Раз в неделю заглядывайте: товар, касса, цена.','Begin with a stall for $350: it needs no workers. Look in once a week: stock, cash, price.'},
    {'Мастерской и фабрике нужно разрешение города. В богатом центре дым не любят, в бедном городе рады рабочим местам. Помогают окраина и фильтры.','A workshop and a factory need a town permit. A rich centre hates smoke, a poor town is glad of jobs. The outskirts and filters help.'},
    {'Здание делится на цеха или отделы. Каждому выбирают назначение и оборудование, рядом пристраивают новые.','The building consists of workshops or departments. Choose the purpose and equipment of each and add new ones.'},
    {'Когда цехов больше двух, нужен управляющий. Он же работает, пока вы в отъезде. Не хватает денег на большое дело? Две пятых свои, остальное даст банк, но за просрочки он дело продаст.','With more than two workshops you need a manager. He also works while you are away. Short of money for a big one? Two fifths of your own, the rest from the bank, but for missed payments it sells the business.'} } },
  { {'Дорога','The road'}, {'карта, билеты, палатка','the map, tickets, trips'}, {
    {'На карте нажмите на город и «Маршрут». Пешком идут по часам и бодрости, ночуют в палатке. Билеты и попутка быстрее.','Tap a town on the map, then Route. Walking takes hours and energy, nights are spent in a tent. Tickets and lifts are faster.'},
    {'Перед дальней дорогой возьмите два-три пайка и лекарство.','Before a long way take two or three rations and medicine.'},
    {'Уехали надолго: комнату сдадут другим, работу потеряете. Отпуск берут во вкладке «Работа».','Away for long: the room goes to others and the job is lost. Leave is taken in Work.'} } },
  { {'Развитие и игры','Growth and games'}, {'уровень, умения, бои','level, skills, fights, odd jobs'}, {
    {'«Герой», «Развитие». Опыт дают работа, игры, сделки и бои. Каждый уровень открывает одно умение из восемнадцати.','Hero, Growth. Work, games, deals and fights give experience. Each level opens one skill of eighteen.'},
    {'Характеристику поднимают тренировкой раз в день, но не больше чем на три от начальной. Сила и выносливость уходят с годами и болезнями.','A trait is raised by training once a day, by three at most. Strength and endurance go with age and illness.'},
    {'Шансы считаются для вас: ум и ловкость спасают от полиции, обаяние от отказов и нападений, слава в городе бывает и дурной.','Chances are counted for you: wits and agility save you from the police, charm from refusals and attacks; fame in a town may be bad too.'},
    {'«Дела»: доска подработок, бокс, борьба и бои в подвале. Чем лучше сыграете, тем больше заплатят.','Affairs: the board of odd jobs, boxing, wrestling and cellar fights. The better you play, the better the pay.'} } },
  { {'Сцена и гастроли','Stage and tours'}, {'песни, группа, слава','songs, a band, fame'}, {
    {'«Дела», «Музыка». Сочиняйте, репетируйте и выступайте. Сначала играют во дворе за мелочь, поэтому первую работу не бросайте.','Affairs, Music. Write, rehearse and play. At first you play in a yard for coins, so keep your job.'},
    {'Второй концерт в том же городе за месяц почти не даёт ни денег, ни славы. Пять городов за 70 дней считаются гастролями, и за них премия.','A second concert in the same town within a month gives little. Five towns in 70 days make a tour with a bonus.'} } },
  { {'Заведения и биржа','Trade and shares'}, {'кафе, сети, акции, валюта','cafés, chains, shares, currency'}, {
    {'Акции покупают в больших городах, позже по телефону. Перед покупкой съездите к заводу: бывает, что есть только вывеска. Свой завод тоже можно вывести на биржу.','Shares are bought in big towns, later by telephone. Go and see the plant first: sometimes there is only a sign. Your own plant can be listed too.'},
    {'Кафе, парикмахерская, гостиница, кино, газета, извоз и ферма. Раз в неделю выбирают, что предложить. Угадали вкус города, и люди идут.','A café, a barber, a hotel, a cinema, a paper, haulage and a farm. Choose each week what to offer. Guess the taste of the town and people come.'},
    {'Вкус меняется каждый месяц. Его подскажет день, проведённый за стойкой.','The taste changes every month. A day behind the counter will tell you.'} } },
  { {'Хозяева и здания','Owners and buildings'}, {'объявления, этажи, газета','notices, floors, the paper'}, {
    {'Объявления и план города показывают одно и то же. Что не продаётся, продаёт или не продаёт хозяин: нажмите на здание, «К хозяину».','The notices and the plan show the same. The rest is up to the owner: tap a building, See the owner.'},
    {'Хозяину вы сами называете сумму. Умный и начитанный герой видит примерную цену, остальные торгуются вслепую. Уговоры и страх делают человека сговорчивее.','You name the sum to the owner yourself. A clever, well-read hero sees a rough price, others bargain blindly. Words and fear make a person softer.'},
    {'Пустая и городская земля принадлежит городу, о ней говорят с мэром. Вокзалы и ратуша не продаются. На место убитого через неделю приходит новый человек.','Empty and public land belongs to the town: talk to the mayor. Stations and the Town Hall are not for sale. A week after a killing a new person comes.'},
    {'На своём участке стройте что угодно. Любое ваше здание делится на этажи и комнаты: ресторан внизу, офисы выше, жильё под крышей.','Build anything on your plot. Any building of yours has floors and rooms: a restaurant below, offices above, flats under the roof.'},
    {'Журналист пишет о вас хорошее или плохое. Честного не купить: о взятке узнает весь город.','The journalist writes well or ill of you. An honest one cannot be bought: the whole town will read of the bribe.'} } },
  { {'Улица и закон','The street and the law'}, {'грабители, банда, тюрьма','robbers, a gang, prison'}, {
    {'В опасном городе могут ограбить. Отдать кошелёк дешевле, чем лечить рёбра. Безопасность города видна в сведениях о нём.','In a dangerous town you may be robbed. Giving up the wallet is cheaper than mending ribs. Town info shows how safe it is.'},
    {'Можно и самому: карманы, чужие дома, налёты, районы. Три города под вами делают вас королём улиц. Розыск в каждой стране свой.','You may do it yourself: pockets, houses, raids, districts. Three towns make you king of the streets. Each country searches for itself.'},
    {'Тюрьмы стоят не везде. Осуждённого везут в ближайшую, и выходит он там же.','Prisons are few. You are taken to the nearest one and released there.'} } },
  { {'Беды и стройки','Disasters and great works'}, {'руины, дороги, плотины','ruins, roads, dams'}, {
    {'О бедах пишет газета. Приедете сразу, увидите руины: там нужны руки, а цены и работа другие. Город отстраивают месяцами.','The paper writes of disasters. Come at once and you will see ruins: hands are needed, prices and jobs differ. Rebuilding takes months.'},
    {'Великие стройки меняют карту: рельсы, шоссе, плотина, маяк, мачта, аэродром, монумент, заповедник, обсерватория. Их предлагает человек с именем, а строят деньгами и сменами.','Great works change the map: rails, a highway, a dam, a lighthouse, a mast, an airfield, a monument, a reserve, an observatory. A known person proposes them; money and shifts build them.'} } },
  { {'Люди и семья','People and family'}, {'друзья, любовь, дети','friends, love, children'}, {
    {'Доверие растёт от встреч и помощи и тает, если о человеке забыть.','Trust grows with meetings and help and fades if a person is forgotten.'},
    {'С близким можно съехаться и жениться. У детей свои черты: няня, частная школа, пансион, репетитор и университет их поднимают.','You may live with somebody close and marry. Children have figures of their own: a nanny, schools, a tutor and a university raise them.'},
    {'После смерти продолжает любой ребёнок, супруг или дальняя родня. Друзья с доверием от 36 зовут вложиться в свои затеи.','After death any child, the spouse or a distant relation goes on. Friends with trust from 36 ask you to invest in their ventures.'} } },
  { {'Город и мэр','The town and the mayor'}, {'выборы, казна, взятки','elections, treasury, bribes'}, {
    {'Чтобы стать мэром, нужны аттестат, известность и полгода стажа. Потом у вас бюджет, стройка и одобрение: ниже 22% снимают.','To become mayor you need a certificate, fame and half a year of work. Then you have the budget, building and approval: below 22% you are out.'},
    {'Мэр может снести, перенести и построить почти всё. Люди запоминают, чего лишились.','A mayor can pull down, move and build almost anything. People remember what they lost.'},
    {'Мэр и начальник полиции берут не всегда, а сумму называете вы: одному хватит обычного конверта, другому мало и пачки. Честный позовёт свидетелей. Сначала разузнайте.','The mayor and the police chief do not always take, and you name the sum: an envelope is enough for one, a pack is too little for another. An honest one calls witnesses. Ask around first.'} } },
  { {'Суд и кодекс','The court and the code'}, {'сроки, помилование, казнь','terms, pardon, death'}, {
    {'У каждой страны свой кодекс: «Дела», «Суд и закон», «Кодекс страны». Срок зависит от преступления, от суммы и от того, в который раз вы попались.','Every country has its own code: Affairs, Court and law, The code. The term depends on the crime, the sum and how often you were caught.'},
    {'Срок короче, если нанять адвоката, самому подготовить речь, признать вину или вернуть деньги. После признания не оправдают.','A lawyer, your own speech, a confession or giving the money back make it shorter. After a confession nobody is acquitted.'},
    {'За убийство могут дать пожизненное, а где есть смертная казнь, то и её. До казни месяца три: жалоба, прошение или побег.','Murder may bring prison for life or, where it exists, the death penalty. There are about three months before it: an appeal, a petition or an escape.'},
    {'В тюрьме можно прожить сразу месяц или год. Досрочно выпускают после половины срока, после долгого позже.','In prison you can live a month or a year at once. Parole comes after half the term, later for a long one.'} } },
  { {'Деньги города','The town\'s money'}, {'бюджет, побег, меценаты','budget, flight, patrons'}, {
    {'Город живёт на долю с зарплат, с выручки предприятий и с земли. В «Бюджете» нажмите на строку: увидите, сколько там людей и кто сколько получает.','The town lives on a share of wages, of what firms sell and of land. In Budget tap a line to see how many people it pays and how much each gets.'},
    {'Из казны можно взять любую сумму. Чем больше доля, тем скорее ревизия. С деньгами можно бежать за границу: домой тогда нельзя, и вас будут искать.','Any sum may be taken from the treasury. The bigger the part, the sooner the audit. You may flee abroad with the money: then there is no way home, and you will be looked for.'},
    {'Пожертвовать городу может каждый, в ратуше. Город помнит всё, что вы дали: сначала табличка, потом почётный гражданин, потом улица.','Anybody may give to the town, at the Town Hall. The town remembers all you gave: first a plaque, then honorary citizen, then a street.'} } },
  { {'Районы города','Districts'}, {'богатые, бедные, облавы','rich, poor, raids'}, {
    {'У районов свои имена, достаток и порядок. Центр не всегда лучший: бывает, что пригород богаче. «План», «Списком» покажут все здания по районам.','Districts have names, wealth and order of their own. The centre is not always the best: a suburb may be richer. Plan, A list shows all buildings by district.'},
    {'В богатом районе земля дороже, а магазины и подпольные дела продают больше.','In a rich district land costs more, and shops and illegal firms sell more.'},
    {'Подпольный цех и приём ставок в бедном районе ловят реже. Риск виден при выборе места. Дело можно перевезти.','An illegal workshop or betting office is caught less often in a poor district. The risk is shown when you choose the place. A business can be moved.'},
    {'Начальник полиции за еженедельный конверт делает облавы реже, мэр полгода прикрывает. Через четыре года придёт новый начальник.','For a weekly envelope the police chief makes raids rarer, the mayor covers you for half a year. After four years a new chief comes.'} } },
  { {'Кнопки и сохранения','Buttons and saves'}, {'боковые кнопки, ячейки','side buttons, slots'}, {
    {'Боковым кнопкам можно назначить своё: день, неделю, месяц, обед, вкладку. «Меню», «Боковые кнопки».','Side buttons can do what you like: day, week, month, a meal, a tab. Menu, Side buttons.'},
    {'Игра сохраняется сама после каждого дня. Шесть ячеек нужны, чтобы держать несколько жизней.','The game saves itself after every day. Six slots keep several lives.'},
    {'Героев создают один раз и хранят в «Новой жизни». Одним героем можно прожить разные жизни.','Heroes are made once and kept in New life. One hero can live many different lives.'} } },
}

local function drawHelp()
  local t = G.topic and TOPICS[G.topic]
  if not t then
    V.header(L('Как играть', 'How to play'))
    local n = #TOPICS
    local h = min(68, fl(618 / fl((n + 1) / 2)))
    for k, d in ipairs(TOPICS) do
      local x, y = 8 + (k - 1) % 2 * 234, 72 + fl((k - 1) / 2) * h
      V.card(x, y, k == n and n % 2 == 1 and 464 or 230, h - 4, function() G.topic = k end)
      V.bold(x + 12, y + 7, T(d[1]), k == n and 440 or 210, 19); V.text(x + 12, y + h - 33, T(d[2]), k == n and 440 or 210, 16)
    end
    V.bottom(V.go(V.playing() and 'menu' or 'start'))
    return
  end
  V.header(T(t[1]))
  local y = 80
  if t[3] then for _, s in ipairs(t[3]) do local tight = #t[3] >= 5; y = V.wrap(T(s), y, 444, tight and 22 or 26) + (tight and 12 or 16) end
  else
    local live = V.playing() and V.person.alive
    local now = live and G.nextStep()
    local told = 0
    for k, s in ipairs(STEPS) do
      local done = live and s[3](V.person)
      V.box(14, y + 2, 20, 20); if done then V.ink(18, y + 6, 12, 12) end
      V.bold(46, y, T(s[1]), 420, 20)
      if not done and told < 4 then told = told + 1; y = V.wrapAt(T(s[2]), 46, y + 27, 418, 22, 3) + 8 else y = y + 36 end
      if k == now and s[4] and App.screens[s[4]] then V.btn(46, y, 240, 42, L('Перейти','Go there'), function() G.topic = nil; if s[4] == 'place' then V.open('place', 3) else V.open(s[4], 1) end end); y = y + 50 end
    end
  end
  V.btn(8, V.frameOn and 626 or 650, 228, 56, L('Все темы','All topics'), function() G.topic = nil end)
  V.btn(244, V.frameOn and 626 or 650, 228, 56, L('Дальше','Next'), function() G.topic = G.topic % #TOPICS + 1 end)
  V.bottom(V.go(V.playing() and 'menu' or 'start'))
end

-- ---------------------------------------------------------------- ready heroes
function G.newGame() V.draft = ''; V.candidate = nil; V.originPick = 1; G.hid = nil; V.screen = 'pick' end
local function drawPick()
  local idx = Store.loadIndex()
  V.header(L('Кем будем жить?', 'Who will you be?'))
  local list = {}
  for hid = 1, idx.nextHid do list[#list + 1] = idx.heroes[hid] end
  if #list == 0 then V.wrap(L('Здесь живут ваши герои. Создайте первого: имя, лицо, способности. Он сохранится, и начинать им можно сколько угодно жизней.', 'Your heroes live here. Make the first one: name, face, abilities. The hero is kept and can begin as many lives as you like.'), 90, 444, 28) end
  local sel
  V.Face.coarse = #list > 5 -- many faces at once: thicker lines of ink, fewer commands
  for k, h in ipairs(list) do
    if k > 8 then break end
    local x, y = 8 + (k - 1) % 2 * 234, 68 + fl((k - 1) / 2) * 116
    if G.hid == h.hid then sel = h end
    V.card(x, y, 230, 110, function() G.hid = h.hid end)
    if G.hid == h.hid then V.box(x + 3, y + 3, 224, 104); V.box(x + 4, y + 4, 222, 102) end
    V.Face.draw(x + 8, y + 18, 0.76, h.note and h.note:find('%.') and h.note or V.Face.of(h), h.age)
    local first, last = h.name:match('^(%S+)%s*(.*)$')
    V.bold(x + 92, y + 14, first or h.name, 132, 19); V.text(x + 92, y + 38, last or '', 132, 18)
    V.text(x + 92, y + 64, V.years(h.age), 132, 17)
    local best, n = 1, 0; for q = 1, 6 do if h.stats[q] > n then best, n = q, h.stats[q] end end
    V.text(x + 92, y + 85, Hero.statNames()[best] .. ' ' .. n, 134, 15)
  end
  V.Face.coarse = nil
  local function load() V.candidate = Store.loadHeroTemplate(sel.hid); return V.candidate end
  if sel then
    V.btn(8, 540, 464, 66, L('Играть: ', 'Play: ') .. sel.name, function() load(); V.screen = 'new' end)
    V.btn(8, 612, 228, 52, L('Изменить','Edit'), function() load(); V.screen = 'creator' end)
    V.btn(244, 612, 228, 52, L('Убрать','Remove'), function()
      V.confirm(L('Убрать героя?','Remove the hero?'), sel.name .. L(' исчезнет из списка. Начатые жизни останутся.', ' will leave the list. Lives already started are kept.'), function() Store.deleteHeroTemplate(sel.hid); G.hid = nil end, L('Убрать','Remove'))
    end)
  elseif #list > 0 then V.text(16, 560, L('Нажмите на героя.', 'Tap a hero.'), 448, 20, true) end
  V.btn(8, 670, 228, 50, L('Создать героя','Make a hero'), function()
    if #list >= Store.maxHeroes then V.err = L('Мест больше нет: уберите кого-нибудь.', 'No room left: remove somebody.'); return end
    Hero.reroll(); V.screen = 'creator'
  end)
  V.btn(244, 670, 228, 50, L('Первый встречный','Somebody at random'), function() Hero.reroll(); V.screen = 'new' end)
  V.btn(8, 728, 464, 62, L('Назад','Back'), V.go(V.playing() and 'menu' or 'start'))
end

-- ---------------------------------------------------------------- side buttons
local function skip(n) return function() V.UI.live(n) end end
local ACT = {
  { 'page', {'Листать страницы','Turn pages'} },
  { 'day', {'Прожить день','Live a day'}, skip(1) }, { 'week', {'Прожить неделю','Live a week'}, skip(7) }, { 'month', {'Прожить месяц','Live a month'}, skip(30) },
  { 'rest', {'День отдыха без смены','A day off without a shift'}, function() if V.Week.pendingAny() then return skip(1)() end; local led; App.tx(function() V.Week.restDay() end); V.err = L('Выходной: вы выспались.', 'A day off: you slept well.') end },
  { 'eat', {'Пообедать','Eat lunch'}, function()
    local p = V.person
    if W.S(V.hero) and p.cash >= V.Civic.at(2) then if p.satiety >= 92 then V.err = L('Вы сыты.', 'You are full.') elseif V.Week.spend(45) then App.tx(function() p.cash = p.cash - V.Civic.at(2); p.satiety = min(100, p.satiety + 42) end); V.err = L('Пообедали. Сытость ', 'You ate. Food ') .. p.satiety .. '.' end
    elseif (p.rations or 0) > 0 then V.UI.eatRation() else V.err = L('Нет ни столовой, ни пайка.', 'No canteen and no ration here.') end
  end },
  { 'back', {'Назад','Back'}, function() V.back() end },
  { 'save', {'Сохранить игру','Save the game'}, function() if Store.saveSlot(0, true) then V.err = L('Сохранено.', 'Saved.') end end },
  { 'map', {'Карта','Map'}, function() V.open('map', 1) end }, { 'place', {'Место','Place'}, function() V.open('place', 1) end }, { 'hero', {'Герой','Hero'}, function() V.open('hero', 1) end },
  { 'deals', {'Дела','Affairs'}, function() V.open('deals', 1) end }, { 'body', {'Здоровье и риск','Health and risk'}, function() V.screen = 'body' end },
  { 'plan', {'План города','The town plan'}, function() local c = W.S(V.hero); if c then V.Town.show(c) else V.err = L('Вы не в городе.', 'You are not in a town.') end end },
  { 'none', {'Ничего','Nothing'}, function() end },
}
V.keys = { up = 1, down = 1, page = true }
G.ACT = ACT
-- Returns true if the press was an assigned action. Pages come first when that is switched on
function G.press(k)
  local a = ACT[V.keys[k] or 1]
  if not a or a[1] == 'page' or not V.playing() then return false end
  if V.keys.page and (V.pageMax or 1) > 1 then return false end
  a[3]()
  return true
end
local function drawKeys()
  V.header(L('Боковые кнопки', 'Side buttons'), L('выберите кнопку, потом действие', 'choose a button, then an action'))
  G.key = G.key or 'up'
  for i, k in ipairs({ 'up', 'down' }) do
    local x = 8 + (i - 1) * 236
    V.btn(x, 74, 228, 70, '', function() G.key = k end)
    V.bold(x + 8, 82, k == 'up' and L('Верхняя','Upper') or L('Нижняя','Lower'), 212, 19, true)
    V.text(x + 8, 110, T(ACT[V.keys[k]][2]), 212, 16, true)
    if G.key == k then V.ink(x + 8, 134, 212, 5) end
  end
  local half = math.ceil(#ACT / 2)
  for i, a in ipairs(ACT) do
    local x, y = 8 + (i > half and 236 or 0), 154 + (i - 1) % half * 52
    V.btn(x, y, 228, 46, '', function() V.keys[G.key] = i; V.sideOff = false; Store.saveIndex() end)
    V.text(x + 8, y + 14, (V.keys[G.key] == i and '● ' or '') .. T(a[2]), 212, 16, true)
  end
  V.btn(8, 580, 464, 50, (V.keys.page and '● ' or '○ ') .. L('Сначала листать, если есть страницы','Turn pages first, if there are any'), function() V.keys.page = not V.keys.page; Store.saveIndex() end)
  V.wrap(L('В вопросах нижняя значит «да», верхняя «нет».', 'In questions the lower one is yes, the upper one no.'), 642, 444, 21, 1)
  V.bottom(V.go('menu'))
end

App.reg('guide', { screens = { help = drawHelp, pick = drawPick, keys = drawKeys } })
