-- The hero's own business, carried over from the old game (src/10_business, 59_rival, 35_serv, 74_stake, 60_mogul)
-- onto the new rules. A business is always a real plot the hero owns (bought on the plan or built here): the town's
-- owners' till pays its income on Mondays (Town.yield, 30_town), and this module only says how well the place is
-- run: the manager, prices, workshops, equipment, rooms, what a house for people offers, the rival across the street.
-- Above it stand the big stakes: a bank and a newspaper (owned buildings with a vault and a voice). Shares in
-- friends' firms come as pages. Every sum goes through S.pay; no money lives in here. The railway of the old game is
-- left out for memory; its pages stay in the data (27-32) for a later port.
-- S.st.biz = { f = { [town * 1000 + plot] = business }, sk = { shares }, nx = next page day }
local S = Sim
local L, K, W, Town, Hero, U, P, Scene, A = S.L, S.K, S.W, S.Town, S.Hero, S.U, S.People, S.Scene, S.A
local scr, clamp, T, F, money, hash, pay = U.screens, S.clamp, S.T, S.F, S.money, S.hash, S.pay
local min, max = math.min, math.max
local B = {}
S.Biz = B

-- A step of an outcome is plain data, read by apply() below:
--   s text · pay / get: per cent of the base (of = c the price of the building, a the sum of the page; otherwise
--   four weeks of the place's income) · cash: old dollars · sh st k the rival's share, strength and kindness · nm the good name · tr the bank's trust · try { quality, base } or
--   pc per cent or on a condition, then ok / bad
local D = S.data({
  -- the rival ------------------------------------------------------------------------------------------------
  -- 1 rv_new
  { t = {'Напротив','Across the street'}, x = {'Напротив вашего дела сняли леса. Вывеска вдвое больше вашей, хозяина зовут {n}. В витрине то же, что у вас, и кот.','The scaffolding opposite your business is down. The sign is twice the size of yours; the owner is called {n}. The window shows the same as yours, plus a cat.'}, o = {
    { {'Зайти и познакомиться','Go in and say hello'}, { k = 1, s = {'{n} {угостил|угостила} чаем и {спросил|спросила} о ценах. Вы ответили про погоду. Расстались почти друзьями.', '{n} gave you tea and asked about prices. You answered about the weather. You parted almost friends.'} } },
    { {'Переписать все цены','Copy down all the prices'}, { try = { 4, 25 }, ok = { sh = 6, s = {'Цены у вас в кармане. Кот видел и промолчал.', 'You have the prices in your pocket. The cat saw it and said nothing.'} }, bad = { sh = -3, s = {'{n} {поймал|поймала} вас с карандашом и {продиктовал|продиктовала} цены, все неверные.', '{n} caught you with the pencil and dictated the prices, all of them wrong.'} } } },
    { {'Заказать вывеску побольше','Order a bigger sign'}, { pay = 15, sh = 8, s = {'Теперь ваша больше. Солнце в его окна больше не заглядывает. -{s}.', 'Yours is bigger now. The sun no longer looks into the windows opposite. -{s}.'} } } } },
  -- 2 rv_price
  { t = {'Цены вниз','Prices go down'}, x = {'{n} {повесил|повесила} плакат «Дешевле, чем напротив». Напротив это вы. К обеду ваш зал пуст.','{n} has put up a poster: "Cheaper than across the street". Across the street is you. By noon your place is empty.'}, o = {
    { {'Сбить цену ещё ниже','Go lower still'}, { mode = 'war', w = 8, mine = true, st = -6, s = {'Началась война цен на восемь недель. Вы продаёте почти даром, но и {он|она} тоже.', 'A price war has begun, eight weeks of it. You sell almost for nothing, and so does {n}.'} } },
    { {'Держать цену и мыть полы','Keep the price and scrub the floor'}, { on = 7, ok = { sh = -3, s = {'У вас чисто и не скрипит. Половина ушедших вернулась и извинилась.', 'Your place is clean and nothing squeaks. Half of those who left came back and apologised.'} }, bad = { sh = -14, s = {'Полы вы вымыли, а под ними дыры. Покупатель не слепой.', 'You washed the floors, and under them there were holes. Buyers are not blind.'} } } },
    { {'Повесить рядом: «Зато у нас не тухлое»','Hang beside it: "Ours is fresh, though"'}, { try = { 5, 12 }, ok = { fame = 3, sh = 8, s = {'Город смеётся неделю. {n} {снял|сняла} плакат ночью, лично.', 'The town laughs for a week. {n} took the poster down at night, in person.'} }, bad = { fame = -3, sh = -10, s = {'Город понял так, что тухлое бывает. И стал нюхать у вас.', 'The town concluded that stale goods do happen, and began sniffing at yours.'} } } } } },
  -- 3 rv_poach
  { t = {'Мастера сманивают','Your foreman is being tempted'}, x = {'Лучший ваш работник мнёт шапку. {n} {предложил|предложила} ему двойное жалованье и стул со спинкой.','Your best worker is crumpling his cap. {n} has offered him double pay and a chair with a back.'}, o = {
    { {'Заплатить столько же и купить стул','Match it and buy the chair'}, { pay = 25, s = {'Стул дубовый. Он на нём не сидит, но всем показывает. Вы потратили {s}.', 'An oak chair. He never sits on it but shows it to everybody. You spent {s}.'} } },
    { {'Напомнить, как вы начинали вместе','Recall how you started together'}, { try = { 5, 20 }, ok = { sh = 4, s = {'Он остался и назавтра привёл брата.', 'He stayed, and the next day brought his brother.'} }, bad = { bonus = { -12, 12 }, sh = -8, s = {'Он всплакнул и ушёл. Секрет вашей краски ушёл с ним.', 'He shed a tear and left. The secret of your paint left with him.'} } } },
    { {'Отпустить и подослать с ним слух','Let him go, with a rumour in his pocket'}, { try = { 4, 15 }, ok = { st = -10, sh = 5, s = {'Он рассказал, что у вас переходят на картон. {n} срочно {закупил|закупила} картон. Вагон.', 'He told them you were going over to cardboard. {n} urgently bought cardboard. A wagon of it.'} }, bad = { sh = -9, s = {'Слух он забыл по дороге, а рецепт вспомнил.', 'He forgot the rumour on the way but remembered the recipe.'} } } } } },
  -- 4 rv_pact
  { t = {'Чай вдвоём','Tea for two'}, x = {'{n} зовёт в задний зал и закрывает ставни. «Мы душим друг друга. Давайте держать одну цену, повыше. Никто не узнает, кроме кота».','{n} invites you to the back room and closes the shutters. "We are choking each other. Let us keep one price, a higher one. Nobody will know but the cat."'}, o = {
    { {'По рукам','Shake on it'}, { mode = 'pact', w = 48, s = {'Цены выросли у обоих в один день. Закон называет это сговором, а вы называете это чаем.', 'Both prices rose on the same day. The law calls it collusion; you call it tea.'} } },
    { {'Отказаться','Refuse'}, { fame = 2, s = {'«Зря», {сказал|сказала} {n} и {допил|допила} ваш чай тоже.', '"A pity," said {n}, and drank your tea as well.'} } },
    { {'Согласиться и обмануть','Agree and cheat'}, { try = { 4, 20 }, ok = { st = -8, sh = 14, s = {'{n} {поднял|подняла} цену, а вы нет. Неделю к вам стояла очередь.', '{n} raised the price and you did not. For a week there was a queue at your door.'} }, bad = { st = 5, sh = -4, s = {'Обманули оба. В один день, в одинаковых плакатах.', 'You both cheated, on the same day, with the same posters.'} } } } } },
  -- 5 rv_order
  { t = {'Большой заказ','A big order'}, x = {'Городу нужна партия на весь год. Бумаги подали двое: вы и {n}. Конверты вскроют завтра, секретарь сегодня в буфете.','The town wants a supply for the whole year. Two have applied: you and {n}. The envelopes are opened tomorrow; the secretary is in the buffet today.'}, o = {
    { {'Назвать честную цену','Name an honest price'}, { on = 'sh', ok = { deal = 26, sh = 6, s = {'Выиграли! Полгода продажи выше.', 'You won! Sales are higher for half a year.'} }, bad = { st = 6, sh = -5, s = {'{n} {дал|дала} на копейку меньше. Ровно на копейку.', '{n} bid one cent less. Exactly one cent.'} } } },
    { {'Угостить секретаря','Treat the secretary'}, { pay = 20, pc = 72, ok = { deal = 26, s = {'Заказ ваш. Секретарь впервые поел дважды в день. Вы потратили {s}.', 'The order is yours. The secretary has eaten twice in a day for the first time. You spent {s}.'} }, bad = { law = 40, s = {'Секретарь поел и написал, кто платил. Будет суд.', 'The secretary ate and wrote down who had paid. There will be a trial.'} } } },
    { {'Отдать заказ без боя','Leave the order to the other'}, { k = 1, st = 8, s = {'{n} {прислал|прислала} записку «Спасибо» и бублик.', '{n} sent a note saying "Thank you" and a bagel.'} } } } },
  -- 6 rv_dirt
  { t = {'Проверка по письму','An inspection, by letter'}, x = {'Пришли два инспектора с письмом без подписи. Почерк вы узнали: та же рука пишет ценники напротив.','Two inspectors came with an unsigned letter. You know the hand: it writes the price tags across the street.'}, o = {
    { {'Показать всё как есть','Show everything as it is'}, { on = 6, ok = { fame = 3, sh = 6, s = {'Нашли один гвоздь не по уставу. Зато теперь у вас бумага с печатью, и она в витрине.', 'They found one nail against regulations. But now you have a paper with a seal, and it is in the window.'} }, bad = { pay = 30, sh = -8, s = {'Нашли много. Штраф {s}.', 'They found plenty. The fine is {s}.'} } } },
    { {'Написать такое же письмо','Write a letter just like it'}, { try = { 4, 22 }, ok = { st = -14, s = {'Инспекторы перешли улицу и пробыли там до вечера. Вышли сытые и строгие.', 'The inspectors crossed the street and stayed till evening. They came out fed and stern.'} }, bad = { fame = -4, sh = -4, s = {'Вы забыли сменить почерк. Теперь над двумя письмами смеются оба инспектора.', 'You forgot to disguise your hand. Now both inspectors laugh at both letters.'} } } },
    { {'Пойти и спросить прямо','Go over and ask outright'}, { on = 't1', ok = { k = 1, s = {'«Я», {сказал|сказала} {n}. «Стыдно. Год плохой». Больше писем не было.', '"It was me," said {n}. "I am ashamed. A bad year." There were no more letters.'} }, bad = { sh = -2, s = {'«Докажите», {сказал|сказала} {n} и {поправил|поправила} ценник.', '"Prove it," said {n}, and straightened a price tag.'} } } } } },
  -- 7 rv_buy
  { t = {'Предложение','An offer'}, x = {'{n} кладёт на стол чек: {m}. «За всё. С вывеской и котом. Вы устали, это видно».','{n} lays a cheque on your table: {m}. "For everything, sign and all. You are tired, one can see it."'}, o = {
    { {'Продать и уйти красиво','Sell and leave in style'}, { sell = true, s = {'Вы получили {s}. Вывеску сняли через час, и стена под ней оказалась другого цвета.', 'You got {s}. The sign came down in an hour; the wall beneath was another colour.'} } },
    { {'Порвать чек','Tear up the cheque'}, { st = -2, sh = 5, s = {'{n} {собрал|собрала} обрывки: чековая бумага нынче дорогая. Ваши люди видели всё и разнесли по городу.', '{n} gathered the scraps: cheque paper is dear these days. Your people saw it all and told the town.'} } },
    { {'Оставить чек как закладку','Keep the cheque as a bookmark'}, { s = {'Книга попалась интересная. Про торговлю.', 'It turned out to be a good book. About trade.'} } } } },
  -- 8 rv_fire
  { t = {'Огонь напротив','Fire across the street'}, x = {'Ночью у соперника загорелся склад. {n} таскает вёдра {один|одна}. Ваш насос стоит у вашей стены, сухой и новый.','At night your rival\'s store caught fire. {n} is carrying buckets alone. Your pump stands by your wall, dry and new.'}, o = {
    { {'Бежать с насосом','Run with the pump'}, { energy = -20, k = 3, st = -5, fame = 8, s = {'Склад отстояли. {n} долго {молчал|молчала}, потом {подарил|подарила} вам кота.', 'You saved the store. {n} was silent for a long time and then gave you the cat.'} } },
    { {'Беречь свою стену','Guard your own wall'}, { st = -22, sh = 10, s = {'Ваша стена цела. Половина товара напротив сгорела, и покупатели пошли к вам, глядя в сторону.', 'Your wall is safe. Half the goods opposite burned, and buyers came to you, looking away.'} } },
    { {'Продать {ему|ей} воду','Sell water'}, { get = 20, st = -15, k = -6, fame = -15, s = {'Касса +{s}. В городе это запомнят дольше, чем пожар.', 'The till +{s}. The town will remember it longer than the fire.'} } } } },
  -- 9 rv_fall
  { t = {'Ключи на столе','Keys on the table'}, x = {'{n} {пришёл|пришла} без шляпы и {положил|положила} ключи. «Банк забирает в пятницу. Лучше вы, чем банк».','{n} came without a hat and put down the keys. "The bank takes it on Friday. Better you than the bank."'}, o = {
    { {'Взять к себе управляющим','Take {n} on as a manager'}, { gone = 150, mgr = 2, fame = 6, s = {'Теперь {n} ведёт ваше дело и знает все ваши слабые места. {Он|Она} же их и {нашёл|нашла}.', 'Now {n} runs your business and knows all its weak spots, having found them in the first place.'} } },
    { {'Выкупить станки за гроши','Buy the fittings for a song'}, { pay = 50, cond = 10, gone = 130, s = {'Ваше дело стало как новое за {s}. На одной полке нацарапано имя, вы не стали стирать.', 'Your place is as good as new for {s}. A name is scratched on one shelf; you did not rub it out.'} } },
    { {'Дать в долг до весны','Lend until spring'}, { pay = 80, owe = true, k = 4, stto = 35, fame = 10, s = {'Вы дали {s}. Улица решила, что вы святой или не умеете считать.', 'You lent {s}. The street decided you were either a saint or bad at sums.'} } } } },
  -- 10 rv_back
  { t = {'Долг весной','The debt in spring'}, x = {'Срок прошёл. {n} стоит на пороге вашего дела.','The time is up. {n} stands in your doorway.'}, o = {
    { {'Открыть дверь','Open the door'}, { on = 'back', ok = { back = true, s = {'{n} {отсчитал|отсчитала} {s}, с процентом, и ещё пирог. Касса пополнилась.', '{n} counted out {s}, interest included, and a pie on top. The till is fuller.'} }, bad = { back = false, sh = -6, s = {'«Денег нет, но у меня новая вывеска! Видели?» Видели. На ваши.', '"No money, but I have a new sign! Seen it?" You have. It was bought with yours.'} } } } } },
  -- what the owner can do to the rival once in two weeks
  -- 11 moves
  {
    { {'Реклама по всему городу','Advertise all over town'}, { pay = 20, bonus = { 10, 10 }, sh = 7, s = {'На каждом столбе ваше имя. Столбы довольны.', 'Your name is on every post. The posts are pleased.'} } },
    { {'Война цен на 8 недель','A price war, 8 weeks'}, { mode = 'war', w = 8, mine = true, s = {'Вы уронили цены. Прибыли почти не будет, но и {n} теряет каждый день.', 'You dropped your prices. There will be hardly any profit, but {n} bleeds every day too.'} } },
    { {'Переманить мастера','Poach the foreman'}, { pay = 30, try = { 5, 20 }, ok = { st = -13, bonus = { 8, 16 }, sh = 6, s = {'Мастер перешёл улицу со своим молотком. {n} {смотрел|смотрела} из окна.', 'The foreman crossed the street with his hammer. {n} watched from the window.'} }, bad = { s = {'Мастер взял задаток и купил на него велосипед. Ездит мимо вас на работу, туда.', 'The foreman took the advance and bought a bicycle. He rides past you to work, over there.'} } } },
    { {'Пустить слух','Start a rumour'}, { try = { 4, 16 }, ok = { st = -8, k = -1, sh = 8, s = {'К вечеру город знал, что напротив в муке мыши. К утру мыши носили {его|её} фамилию.', 'By evening the town knew there were mice in the flour opposite. By morning the mice had {n}\'s surname.'} }, bad = { fame = -5, k = -1, sh = -7, s = {'Слух обошёл город и вернулся с вашим именем. Мыши теперь у вас.', 'The rumour went round the town and came back with your name on it. The mice are yours now.'} } } },
    { {'Предложить одну цену на двоих','Offer one price for both'}, { try = { 5, 18, 0, true }, ok = { mode = 'pact', w = 48, s = {'{n} {закрыл|закрыла} ставни и {пожал|пожала} вам руку. Год вы берёте дороже. Если узнают, будет суд.', '{n} closed the shutters and shook your hand. For a year you charge more. If it comes out, there will be a trial.'} }, bad = { sh = -2, s = {'«Я подумаю», {сказал|сказала} {n} и {подумал|подумала} вслух, при покупателях.', '"I will think about it," said {n}, and thought aloud, in front of the customers.'} } } },
  },
  -- 12 bid
  { {'«Вам? Лучше сожгу», {сказал|сказала} {n} и {достал|достала} спички. Спички отсырели.', '"To you? I would rather burn it," said {n} and took out the matches. The matches were damp.'},
    {'{n} {поставил|поставила} подпись и {унёс|унесла} кота. Улица ваша: года на три, пока не придёт кто-то новый.', '{n} signed and took the cat. The street is yours, for three years or so, until somebody new arrives.'},
    {'{n} долго смотрит на цифру. «Ещё немного, и я начну собирать вещи».', '{n} looks at the figure for a long time. "A little more and I shall start packing."'},
    {'«Это за витрину? Витрина продаётся отдельно».', '"Is that for the window? The window is sold separately."'},
    {'{n} смеётся так, что приходит кот посмотреть.', '{n} laughs so hard that the cat comes to see.'} },
  -- accidents at a works -------------------------------------------------------------------------------------
  -- 13 em1
  { t = {'ЧП в цеху · Травма у станка!', 'Factory Emergency · Machine Injury!'}, x = {'На предприятии «{b}» токарю намотало рукав на вал станка! Цех остановлен, рабочие ждут вашего решения:', 'At "{b}", a machinist\'s sleeve caught in a lathe! The shop floor has stopped and awaits your decision:'}, o = {
    { {'Оплатить врача, пособие семье и кожухи (-{c})', 'Pay clinic, family aid & safety guards (-{c})'}, { pay = 34, s = {'Оплачено лечение рабочего и защита станков', 'Paid medical care & safety guards'} } },
    { {'Списать на вину самого рабочего (-{c}, риск суда!)', 'Blame the worker (-{c}, inspection & court risk!)'}, { pay = 6, cond = -1, s = {'Цех возмущён отказом помочь раненому!', 'Workers angry over injury handling!'}, pc = 50, ok = { law = 70, s = {'Жалоба в инспекцию после травмы токаря!', 'A complaint to the inspectors after the injury!'} }, bad = {} } } } },
  -- 14 em2
  { t = {'ЧП · Возгорание в цеху!', 'Emergency · Workshop Fire!'}, x = {'На складе сырья «{b}» вспыхнула проводка! Огонь подбирается к станкам:', 'Wiring caught fire near the raw material bay at "{b}"!'}, o = {
    { {'Вызвать бригаду и заменить щиток (-{c}, спасти склад)', 'Pay fire & electrical crew (-{c}, save stock)'}, { pay = 28, s = {'Пожар быстро потушен, цех спасён (-{s})', 'Fire contained, stock saved (-{s})'} } },
    { {'Тушить самим ($0 · сгорит сырьё и пострадают станки)', 'Fight fire ourselves ($0 · lose stock & -3 cond)'}, { cond = -3, idle = 1, s = {'Сгорел склад сырья, станки обгорели (-3 сост.)!', 'Raw stock burned, machines damaged (-3)!'} } } } },
  -- 15 em3
  { t = {'Конфликт · Угроза стачки рабочих', 'Labor Dispute · Strike Threat'}, x = {'Сотрудники «{b}» требуют недельной надбавки {c} за тяжёлые смены, иначе остановят станки:', 'Workers at "{b}" demand a {c} bonus this week or threaten a walkout:'}, o = {
    { {'Выплатить премию бригаде (-{c}, сбыт +20%)', 'Pay crew bonus (-{c}, output +20%)'}, { pay = 16, boost = 2, s = {'Премия выплачена — бригада перевыполнила план!', 'Bonus paid — crew boosted output!'} } },
    { {'Жёстко отказать (простой цеха на неделю!)', 'Refuse demands (1-week strike shutdown!)'}, { idle = 1, s = {'Цех простоит неделю из-за забастовки!', 'The shop will stand idle for a week!'} } } } },
  -- houses for people -----------------------------------------------------------------------------------------
  -- 16 sv_rat
  { t = {'Гость с хвостом','A guest with a tail'}, x = {'Посреди зала сидит мышь и моет лапы. Публика делает вид, что это ваша идея.','A mouse sits in the middle of the room washing its paws. The public pretends it was your idea.'}, o = {
    { {'Дать ей имя и место','Give it a name and a place'}, { nm = 6, mood = 8, s = {'Её зовут Клара. На неё приходят смотреть.','Her name is Clara. People come to see her.'} } }, { {'Позвать кота · $3','Send for a cat · $3'}, { cash = -3, nm = 3, s = {'Кот сел рядом с мышью. Теперь их двое.','The cat sat down by the mouse. Now there are two of them.'} } } } },
  -- 17 sv_debt
  { t = {'В долг','On credit'}, x = {'Старый учитель третий месяц платит «завтра». Он записывает всё в тетрадь и ни разу не ошибся.','An old teacher has paid "tomorrow" for three months. He writes it all down and has never been wrong.'}, o = {
    { {'Порвать счёт','Tear up the bill'}, { nm = 8, cash = -6, fame = 1, s = {'Наутро весь его бывший класс пришёл к вам. Выпуск тридцатилетней давности.','Next morning his whole old class came to you. The class of thirty years ago.'} } }, { {'Попросить заплатить','Ask him to pay'}, { cash = 6, nm = -5, s = {'Заплатил монетами, столбиком, без сдачи.','He paid in coins, in a neat pile, exactly.'} } } } },
  -- 18 sv_insp
  { t = {'Проверка','An inspection'}, x = {'Инспектор провёл пальцем по полке, посмотрел на палец, потом на вас. Палец чистый. Инспектор расстроен.','The inspector ran a finger along the shelf, looked at the finger, then at you. The finger is clean. The inspector is upset.'}, o = {
    { {'Угостить за счёт заведения','Treat the inspector on the house'}, { nm = 2, s = {'В акте появилось слово «образцовое».','The word "exemplary" appeared in the report.'} } }, { {'Ждать до конца','Wait till the end'}, { mood = -3, nm = 5, s = {'Нашли одну неверную запятую в вывеске. Исправили при свидетелях.','One wrong comma was found on the sign. It was corrected before witnesses.'} } } } },
  -- 19 sv_star
  { t = {'Знаменитость','A celebrity'}, x = {'Зашла известная певица, села в углу и попросила никого не пускать. У дверей уже сорок человек.','A famous singer came in, sat in the corner and asked to let nobody in. Forty people stand at the door.'}, o = {
    { {'Закрыть двери','Close the doors'}, { nm = 10, mood = 6, s = {'Она расписалась на стене. Стену теперь не моют.','She signed the wall. The wall is no longer washed.'} } }, { {'Пустить всех по доллару','Let them in for a dollar each'}, { cash = 40, nm = -10, s = {'Она ушла через кухню и спела об этом песню.','She left through the kitchen and sang a song about it.'} } } } },
  -- 20 sv_flood
  { t = {'Труба','The pipe'}, x = {'Прорвало трубу. Вода по щиколотку, посетители подняли ноги и продолжают.','A pipe burst. Water to the ankles, the guests lifted their feet and carry on.'}, o = {
    { {'Вызвать мастера · $12','Call a plumber · $12'}, { cash = -12, nm = 3, s = {'Мастер починил и остался до закрытия.','The plumber fixed it and stayed till closing.'} } }, { {'Чинить самому','Fix it yourself'}, { energy = -18, skill = 1, nm = -2, s = {'Течь нашлась. Потом нашлась вторая.','The leak was found. Then a second one.'} } } } },
  -- 21 sv_rival
  { t = {'Конкурент','A rival'}, x = {'Напротив открылось точно такое же заведение. Даже занавески те же. Хозяин машет вам рукой.','Exactly the same house opened across the street. Even the curtains match. The owner waves to you.'}, o = {
    { {'Помахать в ответ и стать лучше','Wave back and be better'}, { energy = -12, nm = 7, s = {'Через месяц он пришёл к вам посетителем и остался доволен.','In a month he came to you as a guest and liked it.'} } }, { {'Сбить цену','Cut the price'}, { cash = -15, nm = 3, s = {'Он тоже. Город месяц жил прекрасно.','So did he. The town had a splendid month.'} } } } },
  -- 22 sv_wed
  { t = {'Свадьба','A wedding'}, x = {'Просят принять свадьбу на сто человек. Завтра. Невеста уже выбрала, где плакать.','They ask you to host a wedding for a hundred. Tomorrow. The bride has chosen where to cry.'}, o = {
    { {'Взяться','Take it on'}, { cash = 32, energy = -25, nm = 6, s = {'Плакали все, включая повара. Хвалили лук.','Everybody cried, the cook too. The onions were praised.'} } }, { {'Отказать с поздравлением','Decline with good wishes'}, { nm = -1, mood = 1, s = {'Открытку повесили на видное место.','They hung your card where all could see it.'} } } } },
  -- the bank ----------------------------------------------------------------------------------------------------
  -- 23 mg_run
  { t = {'Очередь до угла','A queue round the corner'}, x = {'Кто-то сказал, что сейф пуст. К открытию у дверей стоит весь город со стульями. Требуют {m}, сегодня.','Somebody said the vault was empty. By opening time the whole town is at the door, with chairs. They want {m}, today.'}, o = {
    { {'Платить всем, до копейки','Pay everyone to the last cent'}, { run = 100 } },
    { {'Выставить в окне мешки с золотом','Put sacks of gold in the window'}, { try = { 5, 18 }, ok = { depd = -6, tr = 8, s = {'Сверху лежало золото, ниже песок. Кот уснул на мешке, и это убедило всех. Очередь разошлась.', 'There was gold on top and sand below. The cat fell asleep on a sack, and that convinced everybody. The queue broke up.'} }, bad = { tr = -12, run = 135, s = {'Мешок лопнул. Песок оказался с пляжа.', 'A sack burst. The sand was from the beach.'} } } },
    { {'Закрыть двери «на учёт мышей»','Close "to count the mice"'}, { depd = -20, tr = -24, s = {'Три дня банк считал мышей. Деньги уцелели, память о мышах тоже.', 'For three days the bank counted mice. The money survived, and so did the memory of the mice.'}, pc = 35, ok = { law = 60 }, bad = {} } } } },
  -- 24 mg_clerk
  { t = {'Аккуратный кассир','A tidy cashier'}, x = {'{n} двадцать лет не {опоздал|опоздала} ни разу. Вчера {купил|купила} яхту.','{n} has not been late once in twenty years. Yesterday {n} bought a yacht.'}, o = {
    { {'Проверить книги ночью','Go through the books at night'}, { try = { 4, 25 }, ok = { capd = 2, s = {'На странице 211 нашли яхту. Половину вернули, вторая половина уже плавает. Касса +{s}.', 'You found the yacht on page 211. Half came back; the other half is already sailing. The till +{s}.'} }, bad = { capd = -4, s = {'Книги безупречны. Утром не стало ни книг, ни кассира. Касса -{s}.', 'The books were perfect. By morning both the books and the cashier were gone. The till -{s}.'} } } },
    { {'Попросить покатать','Ask for a ride'}, { mood = 8, try = { 5, 20 }, ok = { s = {'В море {n} {признался|призналась}: яхта тёщина. Вы выпили за тёщу.', 'Out at sea {n} confessed: the yacht was an aunt\'s. You drank to the aunt.'} }, bad = { capd = -3, s = {'Каталась вся касса, вы этого не знали. Недостача {s}.', 'The whole till was aboard, and you did not know. Short by {s}.'} } } },
    { {'Сменить замки и кассира','Change the locks and the cashier'}, { capd = -1, s = {'{n} {плакал|плакала} и {показывал|показывала} лотерейный билет. Настоящий. Зато замки хорошие. Ушло {s}.', '{n} wept and showed a lottery ticket. A real one. The locks are good, though. It cost {s}.'} } } } },
  -- 25 mg_min
  { t = {'Министр просит','The minister asks'}, x = {'Министр {n} просит взаймы {m}. Без бумаг, между порядочными людьми. Смотрит при этом на люстру.','Minister {n} asks for a loan of {m}. No papers, as between decent people. The eyes are on the chandelier.'}, o = {
    { {'Дать','Lend it'}, { capa = -100, pc = 45, ok = { capa = 125, tr = 6, s = {'Вернули день в день, с четвертью сверху. Люстру тоже попросили. Капитал вырос.', 'It came back on the day, with a quarter on top. They asked for the chandelier too. The capital has grown.'} }, bad = { s = {'Через месяц {n} уже посол на далёком острове. Письма оттуда идут год и все с видами. Денег нет.', 'A month later {n} is ambassador on a distant island. Letters take a year and all are picture cards. The money is gone.'} } } },
    { {'Попросить расписку','Ask for a receipt'}, { try = { 4, 22 }, ok = { capa = 10, s = {'Расписку дали. Под расписку вернули, и даже с процентом.', 'The receipt was given. With it the money came back, and even with interest.'} }, bad = { tr = -7, s = {'Министр обиделся. К вам прислали ревизию из двух человек и чайника.', 'The minister took offence. You were sent an audit: two men and a teapot.'} } } },
    { {'Сослаться на правила','Cite the rules'}, { tr = 3, s = {'Правила пришлось написать за ночь. Получились хорошие, теперь по ним живёт весь банк.', 'You had to write the rules overnight. They came out well; the whole bank lives by them now.'} } } } },
  -- 26 mg_widow
  { t = {'Дом за долг','A house for a debt'}, x = {'По кредиту не платят полгода. В залоге дом, в доме {n}, пятеро детей и рояль. Юрист точит карандаш.','A loan has not been paid for half a year. The pledge is a house; in it live {n}, five children and a grand piano. The lawyer is sharpening a pencil.'}, o = {
    { {'Забрать дом','Take the house'}, { capd = 3, fame = -10, tr = -3, s = {'Банк богаче на {s}. Рояль не прошёл в дверь и остался играть на улице.', 'The bank is richer by {s}. The piano would not go through the door and stayed playing in the street.'} } },
    { {'Дать ещё год','Give another year'}, { pc = 60, ok = { fame = 6, s = {'{n} {вернул|вернула} всё за восемь месяцев: рояль стал давать уроки. Город одобряет.', '{n} paid it all in eight months: the piano began to give lessons. The town approves.'} }, bad = { capd = -2, s = {'Год прошёл. Теперь там семеро детей и два рояля. Долг списали.', 'The year went by. Now there are seven children and two pianos. The debt was written off.'} } } },
    { {'Нанять семью играть в зале банка','Hire the family to play in the bank hall'}, { capd = -1, fame = 4, tr = 5, s = {'Очередь теперь слушает вальсы и забывает, зачем пришла. Обошлось в {s}.', 'The queue listens to waltzes now and forgets why it came. It cost {s}.'} } } } },
  -- the railway -------------------------------------------------------------------------------------------------
  -- 27 mg_open
  { t = {'Первый поезд','The first train'}, x = {'Линия {m} открыта. Оркестр готов, машинист в белом, министр держит ножницы наоборот.','The line {m} is open. The band is ready, the driver is in white, the minister holds the scissors backwards.'}, o = {
    { {'Ехать в кабине и дёргать гудок','Ride in the cab and pull the whistle'}, { mood = 25, s = {'Вы гудели всю дорогу. Три деревни решили, что пожар, и встретили вас с вёдрами.', 'You whistled all the way. Three villages thought it was a fire and met you with buckets.'} } },
    { {'Бесплатный день для всех','A free day for everybody'}, { pay = 30, of = 'f', ex = 12, fame = 8, s = {'Приехали даже те, кому некуда. Двенадцать недель поезда полны: людям понравилось.', 'Even those with nowhere to go came along. For twelve weeks the trains are full: people liked it.'} } },
    { {'Сразу продавать билеты','Sell tickets at once'}, { get = 80, of = 'f', s = {'Министр тоже купил билет. Он не нашёл, кому пожаловаться. Касса дня {s}.', 'The minister bought a ticket too. There was nobody to complain to. The day brought {s}.'} } } } },
  -- 28 mg_hill
  { t = {'Гора не уходит','The mountain stays put'}, x = {'На чертеже было поле. На месте стоит гора. Инженер {n} предлагает считать её опечаткой.','The drawing showed a field. On the spot stands a mountain. The engineer, {n}, suggests calling it a misprint.'}, o = {
    { {'Пробить тоннель','Drive a tunnel'}, { pay = 8, of = 'r', pw = -2, s = {'Встретились посередине, промахнулись на ладонь. Отметили с обеих сторон. Ушло {s}.', 'They met in the middle, a hand\'s breadth off. Both sides celebrated. It took {s}.'} } },
    { {'Обойти','Go round it'}, { pw = 4, s = {'Дорога стала длиннее и красивее. Художники уже сидят на насыпи и мешают.', 'The line is longer and prettier now. Painters already sit on the bank and get in the way.'} } },
    { {'Взорвать сразу побольше','Blow up plenty at once'}, { try = { 4, 20 }, ok = { pw = -4, s = {'Горы нет. Есть два холмика и очень удивлённый козёл. Работы ушли вперёд.', 'The mountain is gone. There are two hillocks and a very surprised goat. The work has moved ahead.'} }, bad = { pay = 6, of = 'r', stop = 4, fame = -6, s = {'Гора переехала на рельсы. Месяц её возят назад. Потеряно {s}.', 'The mountain moved onto the rails. It takes a month to cart it back. Lost: {s}.'} } } } } },
  -- 29 mg_gran
  { t = {'Дом на линии','A house on the line'}, x = {'Посреди насыпи стоит домик. {n} сидит на крыльце с ружьём и вязанием. Рельсы упёрлись в грядку.','A cottage stands in the middle of the embankment. {n} sits on the porch with a gun and some knitting. The rails have stopped at the onion bed.'}, o = {
    { {'Предложить хорошие деньги','Offer good money'}, { pay = 3, of = 'r', s = {'{n} {взял|взяла} деньги и {связал|связала} вам носки. Носки с паровозом. Ушло {s}.', '{n} took the money and knitted you socks with an engine on them. It cost {s}.'} } },
    { {'Пустить рельсы вокруг','Run the rails around it'}, { pw = 2, fame = 7, s = {'Теперь поезда здесь замедляются, а {n} продаёт в окна пирожки. Город вас полюбил.', 'Now the trains slow down here, and {n} sells pies through the windows. The town has taken to you.'} } },
    { {'Снести по бумаге из управы','Pull it down with a paper from the council'}, { fame = -14, pw = -1, on = 'paper', ok = { s = {'Дом снесли за час. Ваша газета об этом промолчала, чужая нет.', 'The house was down in an hour. Your paper kept quiet about it; the others did not.'} }, bad = { s = {'Дом снесли за час. Фотография с вязанием обошла всю страну.', 'The house was down in an hour. The photograph with the knitting went round the country.'} } } } } },
  -- 30 mg_strike
  { t = {'Кочегары сели','The stokers sat down'}, x = {'Кочегары сели на рельсы и поют. Просят прибавку, горячий обед и чтобы {n} из конторы {перестал|перестала} свистеть.','The stokers sat down on the rails and sing. They want a rise, a hot lunch, and {n} from the office to stop whistling.'}, o = {
    { {'Согласиться на всё','Agree to everything'}, { pay = 200, of = 'f', q = 1, s = {'Обед горячий, песни тише. {n} теперь свистит дома. Ушло {s}.', 'Lunch is hot, the songs are quieter. {n} whistles at home now. It cost {s}.'} } },
    { {'Сесть рядом и петь','Sit down and sing along'}, { try = { 5, 18 }, ok = { fame = 5, s = {'На третьем куплете сторговались на обеде и гармони. Поезд ушёл с опозданием в одну песню.', 'By the third verse you had settled on lunch and an accordion. The train left one song late.'} }, bad = { stop = 2, s = {'Вы не знали слов, и все обиделись. Поезда стоят две недели.', 'You did not know the words and everybody took offence. The trains stand for two weeks.'} } } },
    { {'Нанять других','Hire others'}, { q = -2, fame = -8, s = {'Новые кочегары дешевле. Один из них кладёт в топку сапоги. Дорога стала хуже.', 'The new stokers are cheaper. One of them feeds boots into the furnace. The line is in worse shape.'} } } } },
  -- 31 mg_snow
  { t = {'Поезд в снегу','A train in the snow'}, x = {'Поезд встал в заносе между станциями. Внутри двести человек, один гусь и {n} с контрабасом.','The train is stuck in a drift between stations. Inside are two hundred people, one goose, and {n} with a double bass.'}, o = {
    { {'Ехать с лопатами самому','Go yourself, with shovels'}, { energy = -30, fame = 9, s = {'Откопали к утру. Внутри шли танцы, {n} не {заметил|заметила} конца пути. Гуся никто не съел, это в газетах отдельно.', 'You dug them out by morning. There was dancing inside, and {n} did not notice the journey was over. Nobody had eaten the goose; the papers made a point of it.'} } },
    { {'Вызвать армию','Call the army'}, { pay = 120, of = 'f', s = {'Армия откопала поезд и ещё один, прошлогодний. Счёт {s}.', 'The army dug out your train and another one, from last year. The bill: {s}.'} } },
    { {'Ждать солнца','Wait for the sun'}, { stop = 2, fame = -9, s = {'Солнце вышло на девятый день. Пассажиры тоже, и сразу к адвокату.', 'The sun came out on the ninth day. So did the passengers, and went straight to a lawyer.'} } } } },
  -- 32 mg_crash
  { t = {'Крушение','The crash'}, x = {'Ночью на линии {m} лопнул старый рельс. Вагоны в овраге. Есть раненые. Движение стоит.','At night an old rail broke on the line {m}. The carriages are in the ravine. People are hurt. The trains have stopped.'}, o = {
    { {'Оплатить всё: врачей, семьи, рельсы','Pay for it all: doctors, families, rails'}, { pay = 9, of = 'r', q = 9, fame = 2, mood = -8, s = {'Вы обошли все палаты. Никто не кричал, и это было хуже всего. Путь переложили. Ушло {s}.', 'You went round every ward. Nobody shouted, and that was the worst of it. The track was relaid. It cost {s}.'} } },
    { {'Свалить на стрелочника','Blame the pointsman'}, { q = 2, try = { 4, 15 }, ok = { mood = -12, s = {'Суд поверил. Стрелочник каждый год присылает вам открытку, без текста.', 'The court believed it. Every year the pointsman sends you a postcard with nothing written on it.'} }, bad = { law = 90, fame = -20, s = {'Стрелочник три года писал вам про этот рельс. Все письма он переписывал для себя.', 'For three years the pointsman had been writing to you about that rail. He kept copies of every letter.'} } } },
    { {'Купить тишину','Buy silence'}, { pay = 5, of = 'r', pc = 55, ok = { s = {'Никто ничего не видел. Старый рельс остался на месте. Ушло {s}.', 'Nobody saw anything. The old rail stayed where it was. It cost {s}.'} }, bad = { law = 120, s = {'Тишину продали вам и ещё одному покупателю. Он редактор.', 'The silence was sold to you and to one more buyer. He is an editor.'} } } } } },
  -- the newspaper -----------------------------------------------------------------------------------------------
  -- 33 mg_suit
  { t = {'Повестка в редакцию','A writ for the editor'}, x = {'{n} требует {m} за статью. Говорит, что никогда не {ел|ела} чужую герань.','{n} wants {m} for an article and swears never to have eaten anybody\'s geraniums.'}, o = {
    { {'Идти в суд','Go to court'}, { on = 'court', ok = { nm = 6, s = {'Герань принесли в зал. На ней нашли следы зубов. Вы выиграли.', 'The geranium was brought into court. Tooth marks were found on it. You won.'} }, bad = { pay = 100, of = 'a', nm = -7, s = {'Герань оказалась тряпичной. Вы заплатили {s}.', 'The geranium turned out to be made of cloth. You paid {s}.'} } } },
    { {'Извиниться мелким шрифтом','Apologise in small print'}, { pay = 30, of = 'a', nm = -3, s = {'Извинение напечатали между погодой и шахматами. Его нашли и вырезали. Мировая обошлась в {s}.', 'The apology ran between the weather and the chess. It was found and cut out. The settlement cost {s}.'} } },
    { {'Напечатать опровержение с портретом герани','Print a denial with a portrait of the geranium'}, { try = { 5, 15 }, ok = { nm = 4, s = {'Герань полюбили больше депутатов. {n} {забрал|забрала} иск и {попросил|попросила} отросток. Тираж вырос.', 'The geranium became more popular than the deputies. {n} dropped the suit and asked for a cutting. Circulation is up.'} }, bad = { pay = 130, of = 'a', s = {'Судья не любит цветов. Вы заплатили {s}.', 'The judge does not like flowers. You paid {s}.'} } } } } },
  -- 34 mg_dirt
  { t = {'Папка без подписи','A folder with no name'}, x = {'Под дверью редакции лежала папка: мэр продал городу его же собственный фонтан. Дважды.','A folder was left under the editor\'s door: the mayor sold the town its own fountain. Twice.'}, o = {
    { {'Печатать','Print it'}, { fame = 10, nm = 11, s = {'Мэр ушёл по болезни. Фонтан бьёт, теперь бесплатно.', 'The mayor left for his health. The fountain plays, now free of charge.'} } },
    { {'Показать папку мэру','Show the folder to the mayor'}, { pc = 62, ok = { get = 60, nm = -6, s = {'Мэр прочёл, вздохнул и подписался на газету. Сразу на {s}.', 'The mayor read it, sighed and took out a subscription. At once for {s}.'} }, bad = { law = 40, nm = -12, s = {'За шторой у мэра стоял следователь. Он как раз зашёл насчёт фонтана.', 'An investigator stood behind the mayor\'s curtain. He had just dropped in about the fountain.'} } } },
    { {'Сжечь и забыть','Burn it and forget'}, { mood = -3, s = {'Папка горела плохо. Через неделю такую же напечатали другие.', 'The folder burned badly. A week later somebody else printed the same one.'} } } } },
  -- 35 mg_cens
  { t = {'Красный карандаш','The red pencil'}, x = {'Из столицы прислали цензора. {n} вычёркивает слово «пока». Говорит, что оно намекает.','The capital has sent a censor. {n} crosses out the word "yet", because it hints at something.'}, o = {
    { {'Выйти с белыми пятнами','Come out with blank spaces'}, { nm = 9, s = {'Белые места читали внимательнее всего. Некоторые нашли там стихи.', 'The blanks were read most closely of all. Some people found poems in them.'} } },
    { {'Подружиться за обедом','Make friends over lunch'}, { pay = 10, try = { 5, 25 }, ok = { s = {'{n} тайно пишет роман. Вы печатаете его по главам, и «пока» там на каждой странице. Обеды стоили {s}.', '{n} is secretly writing a novel. You print it by chapters, and there is a "yet" on every page. The lunches cost {s}.'} }, bad = { nm = -5, s = {'Обед съеден, карандаш заточен. Теперь вычёркивают и «ещё». Ушло {s}.', 'Lunch was eaten, the pencil sharpened. Now "still" is crossed out as well. It cost {s}.'} } } },
    { {'Печатать как велят','Print as told'}, { tone = 3, nm = -9, s = {'Газета стала гладкой и тёплой. В неё хорошо заворачивать. Тон теперь «как велят».', 'The paper has become smooth and warm. It is good for wrapping. Its tone is now "as told".'} } } } },
  -- 36 mg_star
  { t = {'Лучшее перо','The best pen'}, x = {'{n} пишет фельетоны, ради которых покупают газету. Сегодня {пришёл|пришла} в новом пальто и молчит. Пальто подарили конкуренты.','{n} writes the columns people buy the paper for. Today {n} came in a new coat and says nothing. The coat is a gift from the competition.'}, o = {
    { {'Купить пальто получше','Buy a better coat'}, { pay = 40, nm = 6, s = {'Пальто с воротником. {n} {написал|написала} о нём фельетон, лучший за год. Ушло {s}.', 'A coat with a collar. {n} wrote a column about it, the best of the year. It cost {s}.'} } },
    { {'Отпустить с миром','Let them go in peace'}, { nm = -6, s = {'{n} {написал|написала} про вас доброе, уже там. Часть читателей ушла следом.', '{n} wrote something kind about you, over there. Some of the readers followed.'} } },
    { {'Писать фельетоны самому','Write the columns yourself'}, { try = { 5, 8 }, ok = { nm = 5, mood = 12, s = {'Первый вышел смешным. Вас просят не останавливаться, даже наборщики.', 'The first one was funny. You are asked to go on, even by the typesetters.'} }, bad = { nm = -6, s = {'Смеялись только вы. Наборщик переставил буквы, стало лучше, но поздно.', 'Only you laughed. The typesetter moved some letters about and it improved, but too late.'} } } } } },
  -- what a newspaper can do once in two weeks: the last number of try is the part of the paper's credit that helps
  -- 37 camp
  {
    { {'Расследование','An investigation'}, { try = { 4, 28 }, ok = { nm = 9, fame = 6, s = {'Нашли мост, который построили дважды, и оба раза на бумаге. Номер читали вслух.', 'You found a bridge built twice, both times on paper. The issue was read aloud.'} }, bad = { suit = true, s = {'Мост оказался на месте. Подрядчик пришёл с линейкой и адвокатом.', 'The bridge turned out to be there. The contractor came with a ruler and a lawyer.'} } } },
    { {'Сенсация из ничего','A sensation out of nothing'}, { try = { 5, 45 }, ok = { nm = -8, boost = 3, s = {'«Рыба предсказала погоду». Раскупили к девяти утра. Рыбу просят дать интервью.', '"Fish foretells weather." Sold out by nine. The fish is asked for an interview.'} }, bad = { nm = -13, s = {'Рыба ошиблась, и весь город вышел без зонтов.', 'The fish was wrong and the whole town went out without umbrellas.'} } } },
    { {'Портрет хозяина на первой полосе','The owner\'s portrait on page one'}, { try = { 5, 20, 60 }, ok = { fame = 12, nm = -4, s = {'Вас узнают на улице. Портрет удачный: художник его не с вас рисовал. Известность выросла.', 'You are recognised in the street. It is a good portrait: the artist did not draw it from you. Your fame has grown.'} }, bad = { nm = -7, fame = -4, s = {'К вечеру всем портретам пририсовали усы, даже тем, где усы были.', 'By evening every portrait had a moustache drawn on, even those that already had one.'} } } },
    { {'Утопить соперника','Sink the rival'}, { need = 'rival', try = { 4, 25, 40 }, ok = { st = -18, sh = 9, nm = -5, s = {'Статья называлась «Кто моет пол у соперника: {n}». Никто. Покупатели перешли улицу.', 'The article was called "Who scrubs the floor at {n}\'s". Nobody. The buyers crossed the street.'} }, bad = { nm = -9, suit = true, s = {'Пол оказался чистым. Вас пригласили проверить и подали в суд.', 'The floor was clean. You were invited to check it, and then sued.'} } } },
    { {'Успокоить вкладчиков банка','Calm the bank\'s depositors'}, { need = 'bank', try = { 5, 15, 80 }, ok = { btr = 12, nm = -3, s = {'«Сейф осмотрен: полон, сух, без мышей». Деньги понесли назад. Доверие к банку +12.', '"Vault inspected: full, dry, free of mice." People brought their money back. Trust in the bank +12.'} }, bad = { btr = -8, s = {'Город задумался, почему газета вдруг пишет про мышей. Доверие к банку -8.', 'The town wondered why the paper should write about mice at all. Trust in the bank -8.'} } } },
  },
  -- what a house for people may offer: every month the town wants one of the four
  -- 38 of_cafe
  { {'Пироги и чай','Pies and tea'}, {'Обеды для рабочих','Workers\' lunches'}, {'Кофе и пирожные','Coffee and cakes'}, {'Рыбный день','A fish day'} },
  -- 39 of_bath
  { {'Короткая стрижка','Short cuts'}, {'Завивка','Curls'}, {'Бритьё и новости','A shave and the news'}, {'По картинке из журнала','As in the magazine'} },
  -- 40 of_inn
  { {'Дёшево и чисто','Cheap and clean'}, {'Семейные комнаты','Family rooms'}, {'Номера с видом','Rooms with a view'}, {'Для командировочных','For business guests'} },
  -- 41 of_cinema
  { {'Комедия','A comedy'}, {'Драма со слезами','A tearful drama'}, {'Про шпионов','Spies'}, {'Сказка для детей','A fairy tale'} },
  -- 42 of_paper
  { {'Городские новости','Town news'}, {'Роман с продолжением','A serial novel'}, {'Цены и объявления','Prices and notices'}, {'Фельетоны','Satire'} },
  -- 43 of_farm
  { {'Картофель и лук','Potatoes and onions'}, {'Молоко и сыр','Milk and cheese'}, {'Яблоки и мёд','Apples and honey'}, {'Цветы','Flowers'} },
  -- 44 of_restaurant
  { {'Морское меню','Sea menu'}, {'Старая кухня','Old cooking'}, {'Музыка и танцы','Music and dancing'}, {'Обеды для деловых людей','Business lunches'} },
  -- 45 of_market
  { {'Чёрный хлеб','Black bread'}, {'Булки и плюшки','Buns'}, {'Торты на заказ','Cakes to order'}, {'Пирог с мясом','Meat pie'} },
  -- 46 of_shop
  { {'Хлеб, соль, спички','Bread, salt, matches'}, {'Одежда и обувь','Clothes and shoes'}, {'Всё для дома','Everything for the home'}, {'Подарки и сладости','Gifts and sweets'} },
  -- 47 of_tavern
  { {'Пиво и раки','Beer and crayfish'}, {'Гармонь по пятницам','An accordion on Fridays'}, {'Бильярд','Billiards'}, {'Футбол по радио','Football on the radio'} },
  -- the rooms of a business: letter, name, what it is for, share of the price of the building, who may have it
  -- (1 a works, 2 a shop, 3 both), how many count, the smallest town, the first year
  -- 48 rooms
  {
    { 's', {'Склад','Storeroom'}, {'закупка дешевле','cheaper supplies'}, 10, 3, 2 }, { 'o', {'Контора','Office'}, {'порядок в делах: можно вести больше цехов и отделов','keeps order: more workshops and departments can be run'}, 12, 3, 2 },
    { 'n', {'Столовая','Canteen'}, {'работа спорится, аварий и стачек меньше','work goes well, fewer accidents and strikes'}, 10, 3, 1 }, { 'x', {'Ремонтная','Repair shop'}, {'здание изнашивается вдвое медленнее','the building wears out half as fast'}, 12, 1, 1 },
    { 'p', {'Силовая','Engine house'}, {'свой ток','own power'}, 16, 1, 1 }, { 'l', {'Конструкторы','Drawing office'}, {'изделия дороже','goods sell for more'}, 18, 1, 2 },
    { 'd', {'Отгрузка','Loading bay'}, {'покупателей больше','more buyers'}, 12, 3, 1 }, { 'w', {'Витрина','Show window'}, {'покупателей больше','more buyers'}, 10, 2, 2 },
    { 'B', {'Хлеб и бакалея','Bread and grocery'}, false, 10, 2, 1 }, { 'C', {'Мясо и рыба','Meat and fish'}, false, 14, 2, 1 }, { 'D', {'Овощи и фрукты','Fruit and greens'}, false, 8, 2, 1 },
    { 'E', {'Одежда','Clothes'}, false, 16, 2, 1 }, { 'F', {'Обувь и сумки','Shoes and bags'}, false, 16, 2, 1 }, { 'G', {'Посуда, хозтовары','Household goods'}, false, 12, 2, 1 },
    { 'H', {'Игрушки и книги','Toys and books'}, false, 12, 2, 1, 1500 }, { 'I', {'Духи и галантерея','Perfume and haberdashery'}, false, 16, 2, 1, 1500 }, { 'J', {'Мебель','Furniture'}, false, 22, 2, 1, 1500 },
    { 'K', {'Радио и техника','Radio and appliances'}, false, 28, 2, 1, 1500, 1925 }, { 'L', {'Часы и золото','Watches and gold'}, false, 34, 2, 1, 3000 }, { 'M', {'Буфет','Cafe'}, false, 14, 2, 1 },
  },
  -- the five trades of a works: name, raw stuff, three goods, the kinds of building that give the raw stuff, the four kinds of equipment
  -- 49 branch
  {
    { {'Металлообработка', 'Metalworks'}, {'Чугун, прокат и медь', 'Cast iron, steel & copper'}, { {'Кастрюли и посуда','Cookware & pots'}, {'Отопительные батареи','Heating radiators'}, {'Инструмент и станки','Tools & machinery'} }, 'mine',
      { {'Горн и наковальня','Forge and anvil'}, {'Токарные станки','Lathes'}, {'Точные станки','Precision machines'}, {'Линия штамповки','Stamping line'} } },
    { {'Текстиль и кожа', 'Textiles & Leather'}, {'Хлопок, шерсть и кожа', 'Cotton, wool & hides'}, { {'Постельное бельё','Bed linen & cloth'}, {'Верхняя одежда','Outerwear & suits'}, {'Кожаная обувь и сумки','Leather boots & bags'} }, 'farm',
      { {'Ручные станки','Hand looms'}, {'Механические станки','Power looms'}, {'Узорные станки','Jacquard looms'}, {'Ткацкий конвейер','Automatic line'} } },
    { {'Дерево и мебель', 'Wood & Paper'}, {'Круглый лес и доски', 'Timber & planks'}, { {'Тара и доски','Crates & lumber'}, {'Домашняя мебель','Home furniture'}, {'Бумага и отделка','Paper & joinery'} }, 'sawmill',
      { {'Верстаки и пилы','Benches and saws'}, {'Пилорама','Frame saw'}, {'Столярные станки','Joinery machines'}, {'Линия раскроя','Cutting line'} } },
    { {'Пищевой комбинат', 'Food Processing'}, {'Зерно, рыба и мясо', 'Grain, fish & meat'}, { {'Мука, хлеб и крупы','Bread & flour'}, {'Консервы и колбасы','Canned meat & fish'}, {'Кондитерская и напитки','Confectionery & drinks'} }, 'fishery',
      { {'Печи и чаны','Ovens and vats'}, {'Паровые котлы','Steam boilers'}, {'Медные чаны','Copper vats'}, {'Линия розлива','Bottling line'} } },
    { {'Электротехника и авто', 'Electrics & Auto'}, {'Свинец, кабель и резина', 'Lead, cable & rubber'}, { {'Аккумуляторы и батареи','Storage batteries'}, {'Приборы и насосы','Pumps & appliances'}, {'Автозапчасти и моторы','Auto parts & engines'} }, 'factory',
      { {'Столы сборки','Assembly tables'}, {'Намоточные станки','Winding machines'}, {'Стенды точной сборки','Precision benches'}, {'Сборочный конвейер','Assembly line'} } },
    { false, false, false, false, { {'Прилавок','Counter'}, {'Витрины и касса','Glass cases and a till'}, {'Самообслуживание','Self-service'} } },
  },
  -- 50 crew
  {
    { { 'Артель «Рассвет»', 'The Dawn crew' }, { 'Братья Кузины', 'Kuzin brothers' }, { 'Артель «Авось»', 'Good Luck & Co' }, { 'Бригада дяди Паши', 'Uncle Pasha\'s crew' }, { 'Двое с ломом и ещё один', 'Two with a crowbar and one more' } },
    { { 'Контора Линдберга', 'Lindberg Builders' }, { 'Товарищество «Уровень»', 'Plumb Line Ltd' }, { 'Строитель Гордеев', 'Gordeyev Builders' }, { 'Контора «Кирпич»', 'Brick Office' }, { 'Мастера Вебера', 'Weber\'s men' } },
    { { 'Трест «Монолит»', 'Monolith Trust' }, { 'Компания «Колосс»', 'Colossus Company' }, { 'Дом Ван Дейка', 'House of Van Dyck' }, { 'Общество «Прогресс»', 'Progress Society' }, { 'Инженерное бюро Орлова', 'Orlov Engineers' } },
  },
  -- names of the three managers, of the three ways to price, to lend, to print and to charge for a ticket, of a rival's temper
  -- 51 names
  {
    { {'Младший управляющий','Junior clerk'}, {'Начальник производства','Operations manager'}, {'Коммерческий директор','Executive director'} },
    { {'Демпинг (сбыт+)','Discount (volume)'}, {'Рыночная цена','Market price'}, {'Премиум (маржа+)','Premium (margin)'} },
    { {'осторожно','with care'}, {'как все','like everybody'}, {'жадно','greedily'} },
    { {'честно','honest'}, {'крикливо','loud'}, {'как велят','as told'} },
    { {'дёшево','cheap'}, {'обычно','usual'}, {'дорого','dear'} },
    { {'держит слово','keeps a promise'}, {'хитрый ум','a sly mind'}, {'любит деньги','loves money'}, {'лезет в драку','looks for a fight'} },
    { {'ведёт одно дело без потерь, порядка немного','runs one line without losses, not much order'}, {'ведёт три цеха или отдела, аварий вдвое меньше','runs three workshops or departments, half the accidents'}, {'ведёт большое дело, сбыт заметно выше, аварий почти нет','runs a big business, sales are clearly higher, hardly any accidents'} },
  },
  -- a share in a friend's business (src/74_stake.lua): {w} the idea, {h} what the papers showed, {m} the sum
  -- 52 ve_ask
  { t = {'Верное дело','A sure thing'}, x = {'{n} {пришёл|пришла} в галстуке. Это плохой знак или очень хороший. «{w}! Нужно {m}. Половина дела твоя».','{n} has come in a tie. It is a bad sign or a very good one. "{w}! I need {m}. Half of it will be yours."'}, o = {
    { {'Вложить всё, что просят','Put in all they ask'}, { buy = 100, yes = true } },
    { {'Половину: четверть дела','Half of it, for a quarter'}, { buy = 50, yes = true } },
    { {'Почитать бумаги ночью','Read the papers overnight'}, { read = true, energy = -8, s = {'Вы взяли папку домой. В папке цифры, чертежи и засушенный цветок. Утром скажете ответ.','You took the folder home. In it are figures, drawings and a pressed flower. You will answer in the morning.'} } },
    { {'«Прости, не сейчас»','"Sorry, not now"'}, { rel = -4, s = {'Галстук сняли и спрятали в карман. Из кармана он смотрел на вас с укором.','The tie was taken off and put in a pocket. From there it looked at you with reproach.'} } } } },
  -- 53 ve_ask2
  { t = {'Утро после бумаг','The morning after the papers'}, x = {'{h} {n} ждёт у двери с пирогом. Просит {m}.','{h} {n} is waiting at the door with a pie and asks for {m}.'}, o = {
    { {'Вложить всё','Put in all of it'}, { buy = 100, qa = 5, yes = true } },
    { {'Половину','Half of it'}, { buy = 50, qa = 5, yes = true } },
    { {'Отказать, но съесть пирог','Refuse, but eat the pie'}, { food = 20, s = {'Пирог был с грибами. Отказ от этого стал мягче.','It was a mushroom pie. It made the refusal softer.'} } } } },
  -- 54 ve_bust
  { t = {'Всё, что осталось','All that is left'}, x = {'Дела «{w}» больше нет. {n} молча ставит на стол коробку: печать, вывеска и чашка. Ваших денег в коробке нет.','{w} is no more. {n} silently puts a box on the table: a stamp, a sign and a cup. Your money is not in the box.'}, o = {
    { {'Налить чаю в эту чашку','Pour tea into the cup'}, { rel = 20, mood = -4, skill = 1, s = {'Чашка целая. Дружба тоже. Вы поняли, где была ошибка, и это дороже денег. Почти.','The cup is whole. So is the friendship. You saw where the mistake was, and that is worth more than money. Nearly.'} } },
    { {'Подать в суд','Go to court'}, { rel = -100, mood = -8, try = { 4, 15 }, ok = { get = 35, of = 'a', s = {'Вернули часть: {s}. И потеряли друга.','You got a part back: {s}. And lost a friend.'} }, bad = { s = {'Суд присудил вам вывеску. Она висит в кухне.','The court awarded you the sign. It hangs in the kitchen.'} } } } } },
  -- 55 ve_big
  { t = {'Очередь до угла','A queue to the corner'}, x = {'«{w}» вдруг нужно всем. Очередь до угла, {n} не спит третий день и смеётся. Ваша доля теперь стоит {m}.','Suddenly everybody wants {w}. The queue reaches the corner, {n} has not slept for three days and keeps laughing. Your share is now worth {m}.'}, o = {
    { {'Продать долю на пике','Sell at the peak'}, { sellq = 110, mood = 20, s = {'Покупатель торговался шёпотом. На руках {s}.','The buyer bargained in a whisper. In hand: {s}.'} } },
    { {'Открыть ещё три таких же','Open three more'}, { try = { 4, 25 }, ok = { qv = 125, qq = 6, s = {'Все три пошли. В четвёртом городе вас встречали с оркестром.','All three took off. In the fourth town you were met by a band.'} }, bad = { qv = 80, qq = -12, s = {'Одно открыли напротив другого. Они разорили друг друга, но очень вежливо.','One was opened opposite the other. They ruined each other, but very politely.'} } } },
    { {'Ничего не менять','Change nothing'}, { mood = 16, s = {'Вы постояли в очереди сами. Приятно, когда выгоняют за то, что не там стоите.','You stood in the queue yourself. It is pleasant to be told off for standing in the wrong place.'} } } } },
  -- 56 ve_more
  { t = {'Нужно ещё чуть-чуть','Just a little more'}, x = {'{n} говорит «чуть-чуть», а пальцами показывает много. В дело «{w}» нужен новый станок: {m}.','{n} says "just a little" while the fingers show a lot. {w} needs a new machine: {m}.'}, o = {
    { {'Добавить денег','Add the money'}, { addm = true, s = {'Станок назвали вашим именем. Он гудит, но дружелюбно.','The machine was named after you. It hums, but in a friendly way.'} } },
    { {'Приехать и обойтись старым','Come and make the old one do'}, { energy = -15, try = { 3, 25 }, ok = { qq = 5, s = {'Вы починили его молотком и словом. Словом больше.','You mended it with a hammer and a word. Mostly the word.'} }, bad = { qq = -3, s = {'Теперь у них два станка, и оба не работают.','Now they have two machines, and neither works.'} } } },
    { {'Отказать','Refuse'}, { qq = -6, s = {'Станок не купили. Старый работает и жалуется.','The machine was not bought. The old one works and complains.'} } } } },
  -- 57 ve_off
  { t = {'Пустой кабинет','An empty office'}, x = {'{n} не отвечает второй день. В кабинете «{w}» открыто окно, на столе недоеденная груша и билет на пароход. Порванный.','{n} has not answered for two days. At {w} the office window is open, and on the desk are a half-eaten pear and a steamer ticket. Torn up.'}, o = {
    { {'Поехать в порт','Go to the port'}, { energy = -12, try = { 6, 25 }, ok = { qq = 6, s = {'{n} {сидел|сидела} на чемодане и не {смог|смогла} уплыть. Вернулись вместе, кассу пересчитали вслух.','{n} was sitting on a suitcase, unable to sail away. You came back together and counted the till aloud.'} }, bad = { qv = 50, s = {'Пароход уже гудел. Половина кассы помахала вам платком.','The steamer was already hooting. Half of the till waved you a handkerchief.'} } } },
    { {'Взять дело в свои руки','Take the firm into your own hands'}, { qv = 75, pct = 100, mood = -8, s = {'Вы доели грушу и сели за стол. Теперь всё дело ваше, вместе с дырой в кассе.','You finished the pear and sat down at the desk. Now the whole firm is yours, hole in the till included.'}, try = { 4, 25 }, ok = { qq = 12 }, bad = { qq = -10 } } } } },
  -- 58 ve_buy
  { t = {'Человек с портфелем','A man with a briefcase'}, x = {'Человек с портфелем хочет купить вашу долю в деле «{w}» за {m}. Он не моргает. Вообще.','A man with a briefcase wants to buy your share in {w} for {m}. He does not blink. At all.'}, o = {
    { {'Продать','Sell'}, { sellq = 100, mood = 12, s = {'Он моргнул, когда отдавал. На руках {s}.','He blinked as he paid. In hand: {s}.'} } },
    { {'Торговаться, не моргая','Bargain without blinking'}, { try = { 5, 20 }, ok = { sellq = 130, s = {'Он сдался на девятой минуте. На руках {s}.','He gave in at the ninth minute. In hand: {s}.'} }, bad = { s = {'У вас потекли слёзы. Он ушёл и даже не оглянулся.','Your eyes watered. He left without looking back.'} } } },
    { {'Не продавать','Do not sell'}, { mood = 5, s = {'«Мы ещё встретимся», сказал он и застрял в двери с портфелем.','"We shall meet again," he said, and got stuck in the door with the briefcase.'} } } } },
  -- 59 what
  { { {'Предприятие рабочих','A workers\' company'}, 0, 9999 }, { {'Кафе с роялем','A cafe with a piano'}, 1700, 9999 }, { {'Фабрика пуговиц','A button factory'}, 1800, 9999 }, { {'Разведение страусов','An ostrich farm'}, 1850, 1960 },
    { {'Мельница на ручье','A mill on a stream'}, 0, 1930 }, { {'Караван с перцем','A pepper caravan'}, 0, 1800 }, { {'Кинотеатр в конюшне','A cinema in a stable'}, 1900, 1990 }, { {'Мастерская велосипедов','A bicycle workshop'}, 1880, 9999 },
    { {'Летающая почта','The flying post'}, 1912, 1960 }, { {'Завод радиоприёмников','A radio works'}, 1922, 1985 }, { {'Варенье из одуванчиков','Dandelion jam'}, 0, 9999 }, { {'Лифты для домов','Lifts for houses'}, 1870, 9999 },
    { {'Электронные машины','Computing machines'}, 1955, 9999 }, { {'Магазин в сети','A shop on the net'}, 1996, 9999 }, { {'Гостиница на маяке','A hotel in a lighthouse'}, 1780, 9999 }, { {'Мыло с запахом дождя','Rain-scented soap'}, 1750, 9999 } },
  -- 60 yes
  { {'Пожали руки, потом ещё раз, потом обнялись. Договор написали на салфетке, салфетку застраховали.','You shook hands, then again, then embraced. The contract was written on a napkin and the napkin was insured.'}, {'Половину денег {n} {уронил|уронила} от волнения прямо на стол. Собрали вместе. Доля в «Делах».','{n} dropped half of the money on the table from excitement. You picked it up together. The share is under Affairs.'} },
  -- 61 hint
  { {'Вы всё проверили: цифры сходятся, и это пугает. Дело выглядит отлично.','You checked it all: the figures add up, which is frightening. It looks excellent.'}, {'Дело как дело: половина мечты, половина арифметики.','A business like any other: half dream, half arithmetic.'}, {'В смете дважды посчитан сторож и ни разу налоги. Пахнет бедой.','The estimate counts the watchman twice and the taxes never. It smells of trouble.'}, {'Вы уснули на третьей странице. Цветок красивый.','You fell asleep on page three. The flower is pretty.'} },
  -- lines of the diary about the rival: {n} and the forms are filled before the line is written
  -- 62 nw
  { {'{b}: война цен кончилась. Оба выдохнули и посчитали убытки.','{b}: the price war is over. Both sides breathed out and counted their losses.'},
    {'{b}: о сговоре узнали. Кот молчал, заговорил бухгалтер.','{b}: the pact came out. The cat kept quiet; the bookkeeper did not.'},
    {'{b}: {n} тайком {сбросил|сбросила} цену. Вот и весь сговор.','{b}: {n} quietly cut the price. So much for the pact.'},
    {'{b}: срок уговора вышел, цены снова у каждого свои.','{b}: the agreement has run out; each sets his own prices again.'} },
  -- what the bank pays out to a queue, and how it fails
  -- 63 bank
  { {'Очередь получила свои {s}. Последние уходили, пересчитывая. Доверие к банку растёт.','The queue got its {s}. The last ones left counting. Trust in the bank grows.'},
    {'Ваш банк лопнул: своих денег не осталось, чужие кончились тоже.','Your bank has failed: its own money ran out, and so did the other people\'s.'} },
})

-- ------------------------------------------------------------------------------------------------ the records
local function st()
  local s = S.st.biz
  if not s then s = { f = {}, sk = {}, nx = 0, id = 1 }; S.st.biz = s end
  return s
end
local function hero() return S.st.hero end
local function today() return S.st.day end
local function townOf(key) return S.st.towns[key // 1000], key % 1000 end
-- an owned plot that is a business (homes let rooms and live in 75_house)
local function mine(t, i)
  local p = t and t.plots[i]
  local k = p and p >> 16 & 3 == 2 and K.list[p & 63]
  if k and k.cap == 0 then return k end
end
local function at(key)
  local t, i = townOf(key)
  local k = mine(t, i)
  return t, i, k, k and st().f[key]
end
local function is(k, list) return list:find(' ' .. k.id .. ' ', 1, true) end
local MAKE, OF = ' workshop factory plant ', {}
-- houses for people and the page of what each offers (the newspaper has its own voice)
for n, id in ipairs{ 'cafe', 'bath', 'inn', 'cinema', 0, 'farm', 'restaurant', 'market', 'shop', 'tavern' } do OF[id] = 37 + n end
local RAW = { 'mine', 'farm', 'sawmill', 'fishery', 'factory' }
-- fame goes through S.Self.fame (42_self): a good name grows as the town lets it
local function fame(id, n) S.Self.fame(id, n) end
local function branchFor(t)
  for b = 1, 5 do if Town.count(t, RAW[b]) > 0 then return b end end
  return hash(S.st.seed, t.id, 85) % 5 + 1
end
local function rec(key)
  local s = st()
  local f = s.f[key]
  if f then return f end
  local t, i = townOf(key)
  local k = mine(t, i)
  if not k then return end
  f = { k = t.plots[i] & 63, m = 0, pm = 2, lv = 1, g = 1, rm = '', o = 1, r = 40, ag = 0 }
  if is(k, MAKE) then f.b = B.br or branchFor(t) end
  if k.id == 'bank' then f.bl, f.tr, f.dp = 2, 50, 0 end
  if k.id == 'paper' then f.tn, f.r, f.cc = 1, 50, Town.pop(t) // 8 + 50 end
  s.f[key] = f
  return f
end
-- a person drawn from the seed: the same question gets the same face
local function person(key, salt)
  local r = hash(S.st.seed, key, salt, 85)
  return { f = r % 5 < 2, n = r // 5 % 12 + 1, s = r // 60 % 16 + 1, age = 30 + r // 960 % 41 }
end
local odds = S.moneyOdds
local function late(mins)
  if S.st.min + mins > S.DAY then S.note(L('Сегодня уже не успеть.', 'Too late for that today.')); return true end
end
local function short(n)
  if hero().cash < n then S.note(L('Не хватает денег: нужно ', 'Not enough money: ') .. money(n) .. '.'); return true end
end
-- money from a town's account to the hero: no more than the account holds
local function give(acc, n)
  local have = S.st.towns[acc[1]][acc[2]]
  n = min(n, max(0, have))
  if n > 0 then pay(acc, 'hero', n, 'biz') end
  return n
end
-- money from the hero: must = all of it or nothing; otherwise what there is
local function paid(n, acc, must)
  if must and short(n) then return end
  n = min(n, max(0, hero().cash))
  if n > 0 then pay('hero', acc, n, 'biz') end
  return n
end
local function keys()
  local out = {}
  for key in pairs(st().f) do out[#out + 1] = key end
  table.sort(out)
  return out
end
local function title(key)
  local t, i = townOf(key)
  local f = st().f[key]
  return T(Town.at(t, i).name) .. (f and f.b and ' · ' .. T(D:get(49)[f.b][1]) or '')
end
local function find(l, id) for n, x in ipairs(l) do if x.id == id then return x, n end end end
local function firstWith(field) for _, key in ipairs(keys()) do if st().f[key][field] then return st().f[key], key end end end
local function hereOnly(t) if hero().town ~= t.id then S.note(L('Вы не в этом городе.', 'You are not in this town.')) else return true end end
local function cb(fn, a, b) return function() fn(a, b) end end
local function sure(head, text, yes, fn, a, b) return function() U.ask(head, text, yes, cb(fn, a, b)) end end

-- ------------------------------------------------------------------------------------------------ the money
local function month() return S.year() * 12 + S.month() end
-- what the town wants of a house for people this month: 0..3
local function taste(t, k, o) return (hash(t.id * 13 + k * 7, month(), 861) % 4 + o * (t.id % 2 == 0 and 1 or 3)) % 4 end
-- how many workshops the one in charge can keep in order
local function most(f) return (f.m == 3 and 5 or f.m + 1) + select(2, f.rm:gsub('o', '')) end
local ROOM = { s = 4, p = 5, l = 8, d = 5, w = 5 }
local function vaultPct(f) return f.bl == 1 and 50 or f.bl == 2 and 26 or 12 end
-- how well the place is run, per cent of a plain week: a hundred is an owner who is there and nothing else
function B.pct(t, i, f, k)
  local h, v, r = hero(), 100, f.rv
  local function x(n) v = v * n // 100 end
  if f.m == 0 and (h.town ~= t.id or h.jail or h.army) then v = 40 end
  x(100-min(12,max(0,Town.count(t,k.id)-1)*2)+(f.family and 5 or 0))
  x(f.m == 2 and 108 or f.m == 3 and 122 or 100)
  if (f.inspected or 0) > S.st.day then x(108) end
  x(100 + (f.lv - 1) * 35)
  if k.cat == 'prod' and f.lv > most(f) then x(62) end
  local add = (f.g - 1) * 15
  for c in f.rm:gmatch('.') do add = add + (ROOM[c] or c:find('%u') and 6 or 0) end
  x(100 + add)
  x(f.pm == 1 and 92 or f.pm == 3 and 110 or 100)
  x(60 + Town.condOf(t.plots[i]) * 4)
  if r then if r.m == 'gone' then x(106) else x(60 + r.sh * 4 // 5); x(r.m == 'war' and 88 or r.m == 'pact' and 110 or 100) end end
  if OF[k.id] then
    local fit = taste(t, f.k, f.o)
    x((fit == 0 and 60 or fit == 1 and 90 or fit == 2 and 115 or 140) - min(5, f.sm or 0) * 7)
  end
  if OF[k.id] or f.tn then x(70 + f.r * 3 // 5) end
  if f.bl then x(f.bl == 1 and 80 or f.bl == 3 and 125 or 100); x(70 + f.tr * 3 // 5) end
  if f.tn then x(f.tn == 2 and 110 or f.tn == 1 and 97 or 100) end
  if f.b then
    x(Town.count(t, RAW[f.b]) > 0 and 106 or 94)
  end
  if f.bo then x(120) end
  if f.dl then x(130) end
  if f.id then v = 0 end
  local luck = hash(S.st.seed, today() // 7, t.id * 1000 + i, 77) % 100
  x(luck < 15 and 75 or luck >= 85 and 120 or 100)
  return clamp(v, 0, 300)
end
local yield0 = Town.yield
function Town.yield(t, i)
  local y = yield0(t, i)
  local s = S.st.biz
  local f = y > 0 and s and s.f[t.id * 1000 + i]
  local k = f and mine(t, i)
  return k and y * B.pct(t, i, f, k) // 100 or y
end
-- four plain weeks of the place: the measure of what its troubles cost
local function base(t, i) return max(100, yield0(t, i) * 4) end
local function mpay(t, i, tier) return max(5, yield0(t, i) * tier // 20) end

-- ------------------------------------------------------------------------------------------------ the pages
-- One scene shows every page of the module: a.k the page, a.b the business, a.p the salt of the person,
-- a.fr a friend, a.v the sum of the page, a.i a share, a.x the friend's idea
local function who(a) return a.fr or a.p and person(a.b or 0, a.p) end
local function fill(s, a, sum)
  local q = who(a)
  s = S.Story.sums(s:gsub('{([^{}|]*)|([^{}|]*)}', q and q.f and '%2' or '%1'))
  return (s:gsub('{(%a)}', function(c)
    if c == 'n' then return q and P.name(q) or '' end
    if c == 'm' then return money(a.v or 0) end
    if c == 'b' then return a.b and title(a.b) or '' end
    if c == 'w' then return a.x and T(D:get(59)[a.x][1]) or '' end
    if c == 'h' then return a.h and T(D:get(61)[a.h]) or '' end
    return money(c == 's' and sum or c == 'c' and a.c or 0)
  end))
end
local function ctx(a)
  local c = {}
  if a.b then
    local t, i, k, f = at(a.b)
    c.t, c.i, c.f = t, i, f
    c.r = f and f.rv
    if a.rb then c.r = st().f[a.rb] and st().f[a.rb].rv end
  end
  if a.i then c.q = find(st().sk, a.i); c.t = c.q and S.st.towns[c.q.town] end
  c.t = c.t or Hero.town()
  return c
end
local function baseOf(of, a, c)
  return of == 'a' and (a.v or 0) or of == 'c' and c.i and Town.price(c.t, c.i)
    or c.i and base(c.t, c.i) or 100
end
local function chance(x, c)
  local q, r = Hero.q(x[1]), c.r
  local n = (x[3] or 0) > 0 and c.f and x[2] + c.f.r * x[3] // 100 + q * 4 or x[2] + 30 + q * 8
  if x[4] and r then n = n - 5 + (r.k or 0) * 8 + (r.t == 3 and 18 or r.t == 4 and -20 or 0) end
  return clamp(n, 8, 92)
end
local function cond(on, c)
  local r, f, n = c.r, c.f, S.rnd(100)
  if type(on) == 'number' then return c.i and Town.condOf(c.t.plots[c.i]) >= on end
  if on == 'sh' then return n <= clamp((r and r.sh or 50) + Hero.q(4) * 3 + 5, 10, 90) end
  if on == 't1' then return r and r.t == 1 or n <= chance({ 5, 10 }, c) end
  if on == 'back' then return not r or r.t ~= 2 or S.rnd(3) == 1 end
  if on == 'paper' then return firstWith('tn') ~= nil end
  return n <= clamp(33 + (f and f.r or 50) // 2 + Hero.q(4) * 3, 10, 90)
end
local LAW = { [5] = 'bribe', [34] = 'extortion', [32] = 'bribe' }
local push
-- a bank that cannot pay its queue is lost
local function payout(c, n, out)
  local f, t = c.f, c.t
  local lack = n - f.dp * vaultPct(f) // 100
  if lack > 0 and not paid(lack, { t.id, 'folk' }, true) then
    paid(hero().cash, { t.id, 'folk' })
    fame(t.id, -35)
    t.plots[c.i] = t.plots[c.i] & ~(3 << 16)
    Town.touch(t)
    st().f[t.id * 1000 + c.i] = nil
    out[#out + 1] = T(D:get(63)[2])
    return
  end
  f.dp, f.tr = max(0, f.dp - n), min(95, f.tr + 14)
  out[#out + 1] = fill(T(D:get(63)[1]), {}, n)
end
local function friend(fr)
  for _, p in ipairs(hero().pp) do if fr and p.n == fr.n and p.s == fr.s and p.f == fr.f then return p end end
end
-- one step of an outcome; deep: a step inside ok/bad takes what money there is
local function apply(x, a, c, out, deep)
  local h, f, r, q, day = hero(), c.f, c.r, c.q, today()
  local acc, s = { c.t.id, 'biz' }, st()
  -- the money first: a choice that cannot be paid is not taken
  local n = x.pay or x.get
  if n then
    n = n * baseOf(x.of, a, c) // 100
    if x.pay then n = paid(n, acc, not deep); if not n then return end else n = give(acc, n) end
    c.sum = n
  end
  n = x.capa and x.capa * (a.v or 0) // 100 or x.capd and c.i and x.capd * Town.price(c.t, c.i) // 100
  if n then
    local g = { c.t.id, x.capa and 'gov' or 'folk' }
    if n < 0 then n = paid(-n, g, not deep); if not n then return end else n = give(x.capa and g or acc, n) end
    c.sum = n
  end
  if x.cash then if x.cash > 0 then give(acc, x.cash * 40) elseif not paid(-x.cash * 40, acc, not deep) then return end end
  if x.buy or x.addm then
    n = (a.v or 0) * (x.buy or 100) // 100
    if x.buy and #s.sk >= 4 then S.note(L('Долей уже четыре: больше не уследить.', 'You have four shares already: you could not keep an eye on more.')); return end
    if not paid(n, acc, true) then return end
    if x.buy then
      s.sk[#s.sk + 1] = { id = s.id, fr = a.fr, x = a.x, p = n, v = n, pc = x.buy == 100 and 50 or 25, q = clamp((a.q or 50) + (x.qa or 0), 5, 95), t = day + 168, dv = 0, d = day, town = c.t.id }
      s.id = s.id + 1
    elseif q then q.p, q.v, q.q = q.p + n, q.v + n * 19 // 20, min(80, q.q + 5) end
  end
  if x.sellq and q then c.sum = give(acc, (a.v or 0) * x.sellq // 100); table.remove(s.sk, select(2, find(s.sk, q.id))); q = nil end
  if q then
    q.v = q.v * (x.qv or 100) // 100
    q.q = clamp(q.q + (x.qq or 0), 5, 95)
    q.pc = x.pct or q.pc
  end
  if x.read then s.ask = { fr = a.fr, v = a.v, x = a.x, q = a.q, h = S.rnd(100) <= chance({ 4, 25 }, c) and ((a.q or 50) >= 62 and 1 or (a.q or 50) >= 38 and 2 or 3) or 4, d = day + 1 } end
  local p = friend(a.fr)
  if p and (x.rel or x.buy) then p.rel = clamp(p.rel + (x.rel or 10), 0, 100) end
  if r then
    r.sh = clamp(r.sh + (x.sh or 0), 5, 95)
    r.s = clamp(x.stto or r.s + (x.st or 0), 5, 95)
    r.k = (r.k or 0) + (x.k or 0)
    if x.mode then r.m, r.u, r.mine = x.mode, day + x.w * 7, x.mine end
    if x.bonus then r.b, r.bw = x.bonus[1], x.bonus[2] end
    if x.owe then r.owe, r.due = (c.sum or 0) * 6 // 5, day + 180 end
    if x.back then c.sum = give(acc, r.owe or 0) end
    if x.back ~= nil then r.owe, r.due = nil, nil end
    if x.gone then r.m, r.u, r.sh, r.owe = 'gone', day + x.gone * 7, 80, nil end
  end
  if f then
    if x.mgr then f.m, f.mp = max(f.m, x.mgr), r and r.p end
    f.dl, f.bo, f.id = x.deal or f.dl, x.boost or f.bo, x.idle or f.id
    f.r = clamp(f.r + (x.nm or 0), 3, 100)
    if f.tr then f.tr = clamp(f.tr + (x.tr or 0), 2, 95) end
    if f.dp then f.dp = f.dp * (100 + (x.depd or 0)) // 100 end
    f.tn = x.tone or f.tn
  end
  if x.cond and c.i then p = c.t.plots[c.i]; c.t.plots[c.i] = Town.setCond(p, clamp(Town.condOf(p) + x.cond, 1, 10)); Town.touch(c.t) end
  if x.btr then local b = firstWith('bl'); if b then b.tr = clamp(b.tr + x.btr, 2, 95) end end
  -- the body, fame and the craft: the one applier of 42_self; the rest is the business's own
  S.Self.apply({ fame = x.fame, mood = x.mood, energy = x.energy, food = x.food, skill = x.skill }, { town = c.t })
  if x.law and S.Law then S.Law.open(c.t.id, LAW[a.k] or 'illegal', max(400, baseOf(nil, a, c) * x.law // 100), nil, 3) end
  if x.sell and c.i then
    c.sum = give(acc, a.v or 0)
    c.t.plots[c.i] = c.t.plots[c.i] & ~(3 << 16); Town.touch(c.t)
    s.f[a.b] = nil
  end
  if x.yes then out[#out + 1] = fill(T(D:get(60)[S.rnd(2)]), a) end
  if x.s then out[#out + 1] = fill(T(x.s), a, c.sum) end
  if x.run and f then payout(c, (a.v or 0) * x.run // 100, out) end
  if x.suit then push(33, { b = a.b, p = S.rnd(900), v = baseOf(nil, a, c) * 3 }, true) end
  local ok
  if x.try then ok = S.rnd(100) <= chance(x.try, c) elseif x.pc then ok = S.rnd(100) <= x.pc elseif x.on then ok = cond(x.on, c) end
  local y = ok ~= nil and (ok and x.ok or x.bad)
  return not y or apply(y, a, c, out, true)
end
B.apply = apply
local function choose(a, n)
  local c = ctx(a)
  if a.b and not c.f or a.i and not c.q or a.k <= 10 and not c.r then
    return L('Дело уже не ваше. Вы послушали и пошли обедать.', 'It is no longer your business. You listened and went to lunch.') end
  local out = {}
  return apply(D:get(a.k).o[n][2], a, c, out) and table.concat(out, ' ')
end
-- an answer that can end in court says so on its face: the player is told the risk in words, never hidden
local function lawful(x) return type(x) ~= 'table' or not x.law and lawful(x.ok) and lawful(x.bad) end
local function label(a, n)
  local o = D:get(a.k).o[n]
  if o[2].pay then a.c = o[2].pay * baseOf(o[2].of, a, ctx(a)) // 100 end
  local s = fill(T(o[1]), a)
  if not lawful(o[2]) and not s:find(L('суд', 'court'), 1, true) then s = s .. L(' (риск суда)', ' (risk of court)') end
  return s
end
local OPT = {}
for n = 1, 4 do OPT[n] = { function(a) return label(a, n) end, function(a) return choose(a, n) end } end
Scene.def('bz', { t = function(a) return T(D:get(a.k).t) end, x = function(a) return fill(T(D:get(a.k).x), a) end, who = who,
  o = setmetatable({}, { __index = function(_, n)
    local e = S.st.scenes and S.st.scenes[1]
    return e and e.id == 'bz' and D:get(e.a.k).o[n] and OPT[n] or nil
  end }) })
-- urgent: comes whatever came lately
push = function(k, a, urgent)
  local s = st()
  -- the everyday ones (12..21) are told once and return after years
  local calm = k > 11 and k < 22
  local h = S.st.hero
  if not urgent and (h.jail or h.army or today() < s.nx or Scene.waiting() > 0 or calm and not S.fresh('bz' .. k, 4)) then return end
  a.k = k
  if Scene.push('bz', a) then
    if calm then S.fresh('bz' .. k, 0, true) end
    s.nx = today() + 21; return true
  end
end

-- ------------------------------------------------------------------------------------------------ the rival
local function word(r) return r.s >= 75 and L('богат и спокоен', 'rich and calm') or r.s >= 50 and L('стоит крепко', 'stands firm') or r.s >= 28 and L('считает каждую монету', 'counts every coin') or L('едва держится', 'barely holds on') end
local function pull(f, r, t, i)
  local a = 44 + (54 - r.s) * 3 // 5 + (Town.condOf(t.plots[i]) - 8) * 3 + (f.m == 0 and 4 or f.m == 1 and 0 or f.m == 2 and 5 or 10)
    + (f.pm == 1 and 14 or f.pm == 3 and -14 or 0) + (r.bw and r.b or 0) + select(2, f.rm:gsub('[dw]', '')) * 5
  if r.m == 'war' then a = a + (r.mine and 20 or -14) end
  return clamp(a, 5, 95)
end
-- which page may come now
local function ready(r)
  local l = {}
  if r.owe and today() >= r.due then return 10 end
  if r.s <= 12 then return 9 end
  if r.m ~= 'war' then l[1] = 2; if r.t == 4 then l[2] = 2 end end
  l[#l + 1] = 3; l[#l + 1] = 5
  if (r.k or 0) < 2 and r.t ~= 1 then l[#l + 1] = 6 end
  if not r.m and r.t ~= 4 then l[#l + 1] = 4 end
  if r.s >= 60 and r.sh < 45 then l[#l + 1] = 7 end
  if S.rnd(4) == 1 then l[#l + 1] = 8 end
  for n = #l, 1, -1 do if l[n] == r.last then table.remove(l, n) end end
  return l[S.rnd(#l)]
end
local function say(n, key, r)
  local s, q = D:get(62)[n], person(key, r.p)
  local function one(v) return (v:gsub('{([^{}|]*)|([^{}|]*)}', q.f and '%2' or '%1'):gsub('{b}', '{1}'):gsub('{n}', '{2} {3}')) end
  S.news({ one(s[1]), one(s[2]) }, 0, Town.pair((townOf(key))), P.pairs(q))
end
local function rivalWeek(key, f, t, i)
  local r, day = f.rv, today()
  if not r or r.m == 'gone' and day >= r.u then
    if f.ag < 8 then return end
    local gen = r and (r.old or 0) + 1 or 0
    r = { p = 500 + gen * 7 + S.rnd(400), t = S.rnd(4), s = clamp(26 + S.rnd(30) + gen * 8, 20, 85), sh = 50, l = day, d = -99, old = gen }
    f.rv = r
    return push(1, { b = key, p = r.p }, true)
  end
  if r.m == 'gone' then return end
  if r.bw then r.bw = r.bw > 1 and r.bw - 1 or nil end
  r.sh = clamp(r.sh + clamp((pull(f, r, t, i) - r.sh) * 12 // 100, -4, 4) + S.rnd(5) - 3, 5, 95)
  if f.ag % 2 == 0 then r.s = clamp(r.s + (50 - r.sh) // 40 + (r.m == 'war' and -2 or 0) + (r.s < 45 and 1 or r.s > 78 and -1 or 0), 5, 95) end
  local n
  if r.m == 'war' and day >= r.u then n = 1 end
  if r.m == 'pact' then
    if S.rnd(1000) <= 11 then
      n, r.sh = 2, clamp(r.sh - 4, 5, 95)
      if S.Law then S.Law.open(t.id, 'illegal', base(t, i) * 9 // 10, nil, 3) end
    elseif r.t == 2 and S.rnd(100) <= 2 then n, r.sh = 3, clamp(r.sh - 12, 5, 95)
    elseif day >= r.u then n = 4 end
  end
  if n then r.m, r.mine = nil, nil; say(n, key, r) end
  if day - (r.l or 0) > (r.s <= 12 and 14 or 84) and S.rnd(5) == 1 then
    local k = ready(r)
    if k and push(k, { b = key, p = r.p, v = k == 7 and Town.price(t, i) * (80 + r.s // 2) // 100 or r.owe }) then r.l, r.last = day, k end
  end
end

-- ------------------------------------------------------------------------------------------------ the weeks
local function bizWeek(key, f, t, i, k)
  local h, day, s = hero(), today(), st()
  f.ag = f.ag + 1
  f.w = Town.yield(t, i)
  for _, n in ipairs{ 'bo', 'dl', 'id' } do if f[n] then f[n] = f[n] > 1 and f[n] - 1 or nil end end
  if Town.stageOf(t.plots[i]) ~= 0 then return end
  if f.m > 0 then
    local n = mpay(t, i, f.m)
    if h.cash >= n then pay('hero', { t.id, 'folk' }, n, 'wages')
    else f.m, f.mp = 0, nil; S.news({ '{1}: управляющий ушёл, ему нечем платить.', '{1}: the manager has left; there was nothing to pay him with.' }, 0, Town.pair(t)) end
  end
  if OF[k.id] then
    local fit = taste(t, f.k, f.o)
    f.sm = f.was == f.o and min(5, (f.sm or 0) + 1) or 0; f.was = f.o
    f.r = clamp(f.r + (fit == 0 and -2 or fit - 1), 5, (h.town == t.id or f.m > 0) and 100 or max(45, f.r - 2))
    if h.town == t.id and S.rnd(4) == 1 then push(15 + S.rnd(7), { b = key }) end
  end
  local cap, pg = Town.price(t, i)
  if f.bl then
    local to = min(cap * (60 + f.tr * 85 // 100) // 100, max(0, t.folk) * 2)
    f.dp = max(0, f.dp + (to - f.dp) * (to > f.dp and 6 or 14) // 100)
    if f.ag % 4 == 0 then f.tr = clamp(f.tr + 1 + (2 - f.bl) + (60 - f.tr) // 16, 2, 95) end
    if f.dp > cap // 2 and S.rnd(10000) <= (f.bl == 1 and 2 or f.bl == 2 and 6 or 7) * (f.tr < 35 and 60 or 20) then push(23, { b = key, v = f.dp * (30 + S.rnd(30)) // 100 }, true) end
    pg = 23
  end
  if f.tn then
    local to = (Town.pop(t) * 2 // 5 + 100) * (f.tn == 1 and 25 + f.r * 9 // 10 or f.tn == 2 and 45 + f.r * 3 // 4 or 40 + f.r // 2) // 100
    f.cc = max(50, f.cc + (to - f.cc) // 12)
    local goal = f.tn == 1 and 82 or f.tn == 2 and 22 or 34
    if f.ag % 2 == 0 then f.r = f.r + (goal > f.r and 1 or goal < f.r and -1 or 0) end
    if f.ag % 8 == 0 then fame(t.id, f.r >= 60 and 2 or f.r < 25 and -1 or 1) end
    if S.rnd(1000) <= (f.tn == 2 and 14 or f.tn == 1 and 4 or 2) then push(33, { b = key, p = S.rnd(900), v = base(t, i) * 3 }) end
    pg = 33
  end
  if k.cat == 'prod' and S.rnd(10000) <= (f.m == 0 and 300 or f.m == 1 and 255 or f.m == 2 and 150 or 75) * (f.rm:find('n', 1, true) and 7 or 10) // 10 then push(12 + S.rnd(3), { b = key }) end
  if k.id ~= 'bank' and k.id ~= 'paper' then rivalWeek(key, f, t, i) end
  if pg and day - (s.mg or -99) >= 70 and S.rnd(5) == 1 and push(pg + S.rnd(3), { b = key, p = S.rnd(900), v = cap * 12 // 100 }) then s.mg = day end
end
local function shareWeek(s, h, day)
  local away = h.jail or h.army -- the pages wait till the hero is free
  for n, q in ipairs(s.sk) do
    if day >= q.t then
      q.t = q.t + 168
      local w, r = D:get(59)[q.x][1], S.rnd(100) + (q.q - 50) * 12 // 100
      if S.rnd(1000) <= clamp(28 - (q.q - 50) * 7 // 10, 8, 60) and not away then -- it does not end behind his back
        table.remove(s.sk, n)
        S.news({ '{1}: закрыто, вложено {2}.', '{1}: closed, invested {2}.' }, 0, w, money(q.p))
        return push(54, { fr = q.fr, x = q.x, v = q.p }, true)
      end
      if r <= 38 then q.v = max(1, q.v * 93 // 100); return end
      local d = give({ q.town, 'biz' }, q.v * (r <= 85 and 4 or 6) // 100)
      q.dv = q.dv + d
      if d > 0 then S.news({ '{1}: ваша доля прибыли {2}.', '{1}: your part of the profit {2}.' }, 0, w, money(d)) end
      q.v = min(50000000, q.v * (r <= 85 and 103 or r <= 97 and 120 or 180) // 100)
      return r > 97 and not away and push(55, { fr = q.fr, x = q.x, i = q.id, v = q.v }, true)
    end
  end
  local a = s.ask
  if away then return end
  if a and day >= a.d then s.ask = nil; a.k = nil; return push(53, a, true) end
  if day < (s.snx or 90) or S.rnd(3) > 1 then return end
  local q, k, v = s.sk[S.rnd(max(1, #s.sk))]
  if q and S.rnd(2) == 1 then
    if day - q.d < 100 then return end
    k = 55 + S.rnd(3)
    q = push(k, { fr = q.fr, x = q.x, i = q.id, v = k == 56 and max(200, q.v * 3 // 10) or q.v * (105 + S.rnd(35)) // 100 })
  elseif #s.sk < 4 and h.cash >= 2400 and not S.Hero.held(h) then
    local l = {}
    for _, p in ipairs(h.pp) do if (p.rel or 0) >= 36 and not p.dead and p.n ~= s.lastn then l[#l + 1] = p end end
    local p, w = l[1] and l[S.rnd(#l)], 11
    if not p then return end
    for _ = 1, 40 do
      local x = S.rnd(16)
      local it = D:get(59)[x]
      if x > 1 and S.year() >= it[2] and S.year() <= it[3] then w = x; break end
    end
    q = push(52, { fr = { f = p.f, n = p.n, s = p.s, name = p.name }, x = w, v = clamp(h.cash // 5, 1200, 1600000), q = 22 + S.rnd(52) + p.rel // 10 })
    if q then s.lastn = p.n end
  end
  if q then s.snx = day + 100 + S.rnd(90) end
end
-- the records follow what the hero owns: every town on Monday, the town the hero is in when a screen opens
local function sync(only)
  local s = st()
  for _, t in ipairs(only and { only } or S.st.towns) do
    for i, p in ipairs(t.plots) do
      local key = t.id * 1000 + i
      if s.f[key] and (s.f[key].k ~= p & 63 or not mine(t, i)) then s.f[key] = nil end
      if mine(t, i) then rec(key) end
    end
  end
end
S.on('week', function()
  local h, s = S.st.hero, st()
  if not h or h.dead then return end
  sync()
  for _, key in ipairs(keys()) do
    local t, i, k, f = at(key)
    if f and Town.stageOf(t.plots[i]) ~= 1 then bizWeek(key, f, t, i, k) end
  end
  shareWeek(s, h, today())
end)

-- ------------------------------------------------------------------------------------------------ the deeds
-- build a business on free land of this town; it opens when the builders are gone
local function build(t, kind)
  local k = K.list[kind]
  local land, cost = Town.land(t), Town.cost(t, k)
  if short(cost + land) then return end
  local i = Town.build(t, kind, false, 2)
  if not i then return S.note(L('В городе нет свободной земли.', 'There is no free land in the town.')) end
  pay('hero', { t.id, 'gov' }, land, 'land'); pay('hero', { t.id, 'biz' }, cost, 'build')
  rec(t.id * 1000 + i)
  S.Legacy.site(t,i,k)
  S.note(F(L('Участок ваш. Строят: {1}. Дело откроется через {2} нед.', 'The plot is yours. Builders: {1}. The business opens in {2} weeks.'),
    T(D:get(50)[cost < 30000 and 1 or cost < 150000 and 2 or 3][hash(t.id, i, 86) % 5 + 1]), K.weeks(k)))
end
B.build = build -- the emulator's test buttons open a business with it
-- a building put up by the plan and crew of 99_build: the business record of the new plot
function B.start(t, i) rec(t.id * 1000 + i) end
local function plan(t, kind, at) return function() U.go('project', { t = t.id, at = at, kinds = { K.list[kind].id }, who = 'hero', biz = true }) end end
local function why(t, k)
  local n = k.need
  return Town.pop(t) < k.pop and L('Здесь слишком мало людей. Нужен город побольше.', 'Too few people here. A bigger town is needed.')
    or (n == 'rail' and not Town.rail(t) or n == 'water' and W.around(t, 'w') == 0 or n == 'forest' and W.around(t, 'f') == 0 or n == 'hills' and W.around(t, 'h') == 0)
      and L('Здесь для этого нет подходящей земли.', 'The land here is not right for it.')
    or S.Towns and S.Towns.dry(t, k.id) and L('Здесь всё выработано: брать больше нечего.', 'Everything here is worked out: there is nothing left to take.') or nil
end
-- what: 'lv' a workshop more, 'g' better equipment, a number: a room from the list
local function grow(key, what)
  local t, i, k, f = at(key)
  if not f or not hereOnly(t) then return end
  local rm = type(what) == 'number' and D:get(48)[what]
  if not paid(rm and S.px(K.cost(k)) * rm[4] // 100 or S.px(K.cost(k)) * (what == 'lv' and 30 or 15) // 100 * f[what], { t.id, 'biz' }, true) then return end
  if rm then f.rm = f.rm .. rm[1] else f[what] = f[what] + 1 end
  local p = t.plots[i]; t.plots[i] = Town.setCond(p, min(10, Town.condOf(p) + 1)); Town.touch(t)
  S.note(L('Готово. Новое работает с понедельника.', 'Done. The new part works from Monday.'))
  return true
end
-- ---------------------------------------------------------------- the rooms of a business on the building's plan
-- The rooms of a business are cells of its building, drawn and added like a house's (75_house): a + on the picture
-- adds a cell, and its purpose is picked from the list below. A room of the list stands in a cell under a code of
-- its own (CH, by its place in the list), a workshop more under 'Y'; f.rm keeps what they do, as before.
local CH = '0123456789!#&/:;<=>@_{|}~,'
-- what each looks like: the house engine's drawing of a room of the same sort
local LOOK = { s = 'F', o = 'f', n = 'k', x = 'w', p = 'B', l = 'f', d = 'F', w = 's', M = 'A' }
local BYCH = {}
for n = 1, #CH do BYCH[CH:sub(n, n)] = n end
function B.of(t, i) local key = t.id * 1000 + i; return mine(t, i) and st().f[key] and key end
function B.alias(c) local n = BYCH[c]; local rm = n and D:get(48)[n]; return rm and (LOOK[rm[1]] or 's') end
function B.room(c) local n = BYCH[c]; local rm = n and D:get(48)[n]; return rm and { T(rm[2]), rm[3] and S.cap(T(rm[3])) .. '.' or L('Отдел магазина.', 'A department of the shop.') } end
-- what the fittings of a cell cost in a building of this kind
function B.fitting(c, k) local n = BYCH[c]; local rm = n and D:get(48)[n]; return rm and S.px(K.cost(k)) * rm[4] // 100 or 0 end
-- the cells a business has already, for a plan drawn the first time
function B.cells(t, i)
  local key = B.of(t, i)
  if not key then return '' end
  local f, out = st().f[key], {}
  for c in f.rm:gmatch('.') do for n, rm in ipairs(D:get(48)) do if rm[1] == c then out[#out + 1] = CH:sub(n, n); break end end end
  return string.rep(mine(t, i).cat == 'prod' and 'Y' or 'A', (f.lv or 1) - 1) .. table.concat(out)
end
-- what an empty cell may become: { code, name, sub, fn }; nil when it is not a business of the hero's
function B.rooms(t, i)
  local key = B.of(t, i)
  if not key then return end
  local _, _, k, f = at(key)
  local works, cost, out = k.cat == 'prod', S.px(K.cost(k)), {}
  if f.lv < (works and 3 or 4) then out[1] = { works and 'Y' or 'A', works and L('Ещё цех', 'A workshop more') or L('Ещё зал', 'A hall more'), money(cost * 3 // 10 * f.lv), function() return grow(key, 'lv') end } end
  for n, rm in ipairs(D:get(48)) do
    local have = select(2, f.rm:gsub(rm[1], ''))
    if (rm[5] == 3 or rm[5] == (works and 1 or 2)) and Town.pop(t) >= (rm[7] or 0) and S.year() >= (rm[8] or 0) and have < rm[6] and #f.rm < 2 + k.jobs // 10 then
      out[#out + 1] = { CH:sub(n, n), T(rm[2]), money(cost * rm[4] // 100), function() return grow(key, n) end }
    end
  end
  return out
end
local function shut(key, on)
  local t, i, k = at(key)
  if not k or not hereOnly(t) then return end
  local p = t.plots[i]
  if not on and (Town.condOf(p) < 2 and not S.note(L('Сначала ремонт: оборудование разбито.', 'Repair first: the equipment is wrecked.')) or not paid(S.px(K.cost(k)) // 20, { t.id, 'biz' }, true)) then return end
  t.plots[i] = p & ~(255 << 8 | 3 << 6) | (on and 2 << 6 or 0)
  Town.touch(t)
  S.note(on and L('Дело заморожено: расходов нет.', 'Mothballed: no costs.') or L('Дело снова открыто.', 'Open again.'))
end
local function stand(key)
  local t, _, k, f = at(key)
  local h = hero()
  if not f or not hereOnly(t) or late(120) then return end
  if f.sd == today() or h.energy < 20 then return S.note(L('Сегодня уже нет сил улыбаться.', 'No strength left to smile today.')) end
  S.st.min = S.st.min + 120
  f.sd = today(); h.energy = h.energy - 12; f.r = min(100, f.r + 3)
  local b = 1
  for o = 2, 4 do if taste(t, f.k, o) > taste(t, f.k, b) then b = o end end
  f.hm, f.ho = month(), b
  S.note(L('Поговорили с людьми. В этом месяце все хотят одного: ', 'You talked to people. This month they all want one thing: ') .. S.lower(T(D:get(OF[k.id])[b])) .. '.')
end
-- the owner's move against the rival, or a newspaper's campaign: once in two weeks
local function deed(key, n, camp)
  local t, i, _, f = at(key)
  local rk = key
  if camp then rk = select(2, firstWith('rv')) end
  local r = rk and st().f[rk].rv
  if not f or late(camp and 120 or 90) or not camp and (not r or not hereOnly(t)) then return end
  local x, out = D:get(camp and 37 or 11)[n], {}
  if not apply(x[2], { b = key, rb = rk, p = r and r.p }, { t = t, i = i, f = f, r = r }, out) then return end
  S.st.min = S.st.min + (camp and 120 or 90)
  if camp then f.cd = today() else r.d = today() end
  S.note(T(x[1]) .. '. ' .. table.concat(out, ' '))
end
-- what it takes to buy the rival out is never shown: the hero names a sum
local function bid(key, n)
  local t, i, _, f = at(key)
  local r = f and f.rv
  if not r or not hereOnly(t) or short(n) or late(60) then return end
  S.st.min = S.st.min + 60
  r.d = today()
  local q, a, said = n * 100 // max(1, base(t, i) * (25 + r.s) // 10 * (r.t == 2 and 125 or r.t == 3 and 95 or r.t == 4 and 120 or 100) // 100 * max(70, 100 - 6 * (r.k or 0)) // 100), { b = key, p = r.p }, D:get(12)
  if q >= 100 then
    pay('hero', { t.id, 'biz' }, n, 'biz')
    r.m, r.u, r.sh, r.owe = 'gone', today() + (130 + S.rnd(80)) * 7, 80, nil
    fame(t.id, 4)
    return S.note(fill(T(said[2]), a))
  end
  if q < 40 then r.k = (r.k or 0) - 1 end
  S.note(fill(T(r.t == 4 and said[1] or q >= 75 and said[3] or q >= 40 and said[4] or said[5]), a))
end
-- sell a share: the buyer pays from the business till of its town
local function sellOff(list, id)
  local x, n = find(list, id)
  if not x then return end
  S.note(L('Продано: ', 'Sold: ') .. money(give({ x.town, 'biz' }, x.v * 85 // 100)) .. '.')
  table.remove(list, n)
end
local function sellBiz(key)
  local t, i = townOf(key)
  local ok, no = A.run(A.by.sell, nil, i)
  if not ok then return S.note(no) end
  st().f[key] = nil
  U.back()
end

-- ------------------------------------------------------------------------------------------------ the screens
local function grid(b, list, f, key, add)
  local g = { 'g' }
  for n, p in ipairs(list) do local v = n + (add or 0); g[n + 1] = { T(p), function() f[key] = v end, f[key] == v } end
  b[#b + 1] = g
end
local function gone() return { { 'h', L('Своё дело', 'My business') }, { 't', L('Это уже не ваше.', 'It is not yours any more.') } } end
local function bigRow(b, field, name, text, id)
  local f, key = firstWith(field)
  if key then return b, key, f end
  local t = Hero.town()
  local k = K.list[K.by[id]]
  local cost = Town.cost(t, k) + Town.land(t)
  b[#b + 1] = { 's', text }
  b[#b + 1] = { 'b', name, plan(t, K.by[id]), money(cost), why(t, k) }
end
scr.biz = function()
  local s = st()
  sync(Hero.town())
  local b, w = { { 'h', L('Своё дело', 'My business') } }, 0
  local ks = keys()
  if not ks[1] then b[2] = { 't', L('Своего дела пока нет. Его можно построить на свободной земле или купить готовое здание на плане города. Доход приходит по понедельникам из кассы владельцев города.', 'You own no business yet. You can build one on free land or buy a standing building on the town plan. The income comes on Mondays from the till of the town\'s owners.') } end
  -- the businesses themselves are rows of the one list of property (75_house), each with its own "Business" button
  if ks[1] then
    local sum = 0
    for _, key in ipairs(ks) do local t, i = townOf(key); sum = sum + Town.yield(t, i) end
    b[#b + 1] = { 'b', L('Мои дела: ', 'My businesses: ') .. #ks, cb(U.go, 'estates'), money(sum) .. L('/нед', '/wk') }
  end
  for _, q in ipairs(s.sk) do w = w + q.v end
  b[#b + 1] = { 'b', L('Открыть новое дело', 'Open a new business'), cb(U.go, 'biz_open') }
  b[#b + 1] = { 'b', L('Доли в чужих делах', 'Shares in other firms'), cb(U.go, 'biz_stake'), w > 0 and money(w) or nil }
  b[#b + 1] = { 'b', L('Большие ставки: банк и газета', 'Big stakes: a bank and a newspaper'), cb(U.go, 'biz_big') }
  return b
end
scr.biz_one = function(key)
  local t, i, k, f = at(key)
  if not f then return gone() end
  local p, names = t.plots[i], D:get(51)
  local stage, of = Town.stageOf(p), OF[k.id] and D:get(OF[k.id])
  local made, cost = of and T(of[f.o]) or '', S.px(K.cost(k))
  if f.b then made = T(D:get(49)[f.b][3][min(3, f.lv)]) end
  local b = { { 'h', title(key) }, { 's', Town.name(t) .. (made ~= '' and ' · ' .. made or '') } }
  if stage == 1 then b[3] = { 't', L('Здание строится. Дело откроется, когда уйдут строители.', 'The building is going up. The business opens when the builders leave.') }; return b end
  b[#b + 1] = { 'r', L('Доход', 'Income'), money(Town.yield(t, i))  .. L('/нед', '/wk') }
  b[#b + 1] = { 'r', L('Прошлая неделя', 'Last week'), money(f.w or 0) }
  b[#b+1]={'s',L('Конкуренция -','Competition -')..min(12,max(0,Town.count(t,k.id)-1)*2)..'%'..(f.family and L(' · семейное дело +5%',' · family firm +5%') or '')}
  b[#b + 1] = { 'r', L('Состояние', 'Condition'), Town.condOf(p) .. '/10' }
  if stage == 2 then
    b[#b + 1] = { 'b', L('Открыть снова', 'Reopen'), cb(shut, key, false), money(cost // 20) }
  else
    b[#b + 1] = { 's', f.m > 0 and P.name(f.mp and person(key, f.mp) or person(key, 300 + f.m)) .. ', ' .. money(mpay(t, i, f.m)) .. L(' в неделю: ', ' a week: ') .. T(names[7][f.m]) .. '.'
      or L('Управляющего нет. Он закупает сырьё и ведёт дело, пока вас нет в городе.', 'No manager. A manager buys raw stock and runs the business while you are away.') }
    grid(b, { { 'Без управляющего', 'No manager' }, names[1][1], names[1][2], names[1][3] }, f, 'm', -1)
    if not (f.bl or f.tn) then b[#b + 1] = { 's', L('Цены:', 'Prices:') }; grid(b, names[2], f, 'pm') end
    if of then
      b[#b + 1] = { 'bar', L('Доброе имя', 'Good name'), f.r }
      b[#b + 1] = { 's', L('Каждый месяц город хочет своего. Спрашивайте. Что предложить людям:', 'Every month the town wants something else. Ask. What to offer people:') }
      for o = 1, 4 do b[#b + 1] = { 'b', (f.o == o and '[x]  ' or '[  ]  ') .. T(of[o]) .. (f.hm == month() and f.ho == o and L(' · этого хотят', ' · wanted now') or ''), function() f.o = o end } end
      b[#b + 1] = { 'b', L('Побыть с людьми · 2 ч', 'Spend time with people · 2 h'), cb(stand, key) }
    end
    if f.lv < (k.cat == 'prod' and 3 or 4) then
      local x = f.b and L('Новый цех: ', 'New shop: ') .. T(D:get(49)[f.b][3][f.lv + 1]) or L('Расширить', 'Expand')
      -- a workshop more is a cell more on the plan of the building (75_house), like any other room
      b[#b + 1] = { 'b', x, function() local t0, i0 = townOf(key); U.go('house', { t = t0.id, i = i0 }) end, money(cost * 3 // 10 * f.lv) }
      b[#b + 1] = { 's', L('Со второго цеха нужен управляющий. Цех пристраивается на плане здания: знак +.', 'From the second shop on you need a manager. A shop is added on the plan of the building: the + sign.') }
    end
    b[#b + 1] = { 'b', L('Здание: оборудование и помещения', 'The building: equipment and rooms'), cb(U.go, 'biz_gear', key) }
    local r = f.rv
    if k.id ~= 'bank' and k.id ~= 'paper' then b[#b + 1] = { 'b', r and r.m ~= 'gone' and L('Соперник напротив: ваша доля ', 'The rival across the street: your share ') .. r.sh .. '%' or L('Соперников пока нет', 'No rivals yet'), cb(U.go, 'biz_rival', key) } end
    if f.bl then
      b[#b + 1] = { 'bar', L('Доверие', 'Trust'), f.tr }
      b[#b + 1] = { 'r', L('Вклады людей', 'People\'s deposits'), money(f.dp) }
      b[#b + 1] = { 'r', L('Лежит в сейфе', 'In the vault'), money(f.dp * vaultPct(f) // 100) }
      b[#b + 1] = { 's', L('Как давать в долг. Чем жаднее раздаёте в долг, тем больше прибыль и тем меньше остаётся в сейфе.', 'How to lend. The more greedily you lend, the bigger the profit and the less is left in the vault.') }
      grid(b, names[3], f, 'bl')
    end
    if f.tn then
      b[#b + 1] = { 'r', L('Тираж', 'Circulation'), tostring(f.cc) }
      b[#b + 1] = { 'bar', L('Доверие', 'Credit'), f.r }
      grid(b, names[4], f, 'tn')
      local left = 14 - (today() - (f.cd or -99))
      if left > 0 then b[#b + 1] = { 's', L('Следующая кампания через дней: ', 'The next campaign in days: ') .. left }
      else
        for n, x in ipairs(D:get(37)) do
          local need = x[2].need
          b[#b + 1] = { 'b', T(x[1]) .. '\n' .. L('2 часа · ', '2 hours · ') .. odds(chance(x[2].try, { f = f })), function() deed(key, n, true) end, nil,
            need == 'rival' and not firstWith('rv') and L('Нет соперников в бизнесе.', 'No business rivals.') or need == 'bank' and not firstWith('bl') and L('Нет своего банка.', 'No bank of your own.') or nil }
        end
      end
    end
    b[#b + 1] = { 'b', L('Заморозить дело (без расходов и прибыли)', 'Mothball (no costs, no profit)'), cb(shut, key, true) }
  end
  local sale = Town.price(t, i) * 4 // 5
  b[#b + 1] = { 'b', L('Продать дело', 'Sell the business'), sure(L('Продать дело?', 'Sell the business?'), title(key) .. '. ' .. L('Вы получите ', 'You will get ') .. money(sale) .. L('. Вернуть нельзя.', '. This cannot be undone.'), L('Продать', 'Sell'), sellBiz, key),
    money(sale), hero().town ~= t.id and L('Продать можно только на месте.', 'It can only be sold on the spot.') or nil }
  return b
end
scr.biz_rival = function(key)
  local t, i, _, f = at(key)
  local r = f and f.rv
  local b = { { 'h', L('Соперник', 'The rival') } }
  if not r or r.m == 'gone' then
    b[2] = { 't', r and L('Улица ваша. Цены можно держать выше, но пустое место долго не пустует.', 'The street is yours. Prices may stay higher, but an empty place does not stay empty for long.') or L('Пока вы здесь одни. Надолго ли?', 'You are alone here for now. For how long?') }
    return b
  end
  local q, c, bs = person(key, r.p), { t = t, i = i, f = f, r = r }, base(t, i)
  local l1, l2 = T(D:get(51)[6][r.t]) .. ', ' .. word(r), r.m == 'war' and L('Идёт война цен', 'A price war is on') or r.m == 'pact' and L('Тайный уговор о цене', 'A secret price agreement') or L('Торгует как обычно', 'Trading as usual')
  b[2] = { 'img', 100, function(g, x, y) S.Face.who(g, x, y, 0.85, q); U.bold(x + 104, y + 4, P.name(q), 20); U.text(x + 104, y + 34, l1, 17); U.text(x + 104, y + 60, l2, 17) end }
  b[3] = { 'bar', L('Ваша доля', 'Your share'), r.sh, r.sh .. '%' }
  b[4] = { 's', L('Долю тянут состояние дела, цена, управляющий и сила соперника.', 'The share follows the state of the place, the price, the manager and the rival\'s strength.') }
  local left = 14 - (today() - r.d)
  if left > 0 then b[5] = { 's', L('Следующий ход через дней: ', 'Your next move in days: ') .. left }; return b end
  for n, x in ipairs(D:get(11)) do
    local s = x[2]
    b[#b + 1] = { 'b', T(x[1]) .. '\n' .. (s.pay and money(s.pay * bs // 100) or L('без денег', 'no money')) .. ' · ' .. (s.try and odds(chance(s.try, c)) or L('наверняка', 'for sure')) .. L(' · 1,5 часа', ' · 1.5 hours'), cb(deed, key, n), nil,
      (n == 2 and r.m == 'war' or n == 5 and r.m) and L('Сейчас это невозможно.', 'Not possible now.') or nil }
  end
  b[#b + 1] = { 's', L('Выкупить дело соперника. Сколько предложить?', 'Buy the rival out. How much to offer?') }
  local g = { 'g' }
  for n = 1, 4 do g[n + 1] = { money(bs * (n * 15 + 5) // 10), cb(bid, key, bs * (n * 15 + 5) // 10) } end
  b[#b + 1] = g
  return b
end
scr.biz_gear = function(key)
  local t, _, k, f = at(key)
  if not f then return gone() end
  local works, cost = k.cat == 'prod', S.px(K.cost(k))
  local gear, cap = D:get(49)[works and (f.b or 1) or 6][5], 2 + k.jobs // 10
  local b = { { 'h', L('Здание: оборудование и помещения', 'The building: equipment and rooms') }, { 'r', L('Оборудование', 'Equipment'), T(gear[f.g]) } }
  if gear[f.g + 1] then b[3] = { 'b', L('Купить: ', 'Buy: ') .. T(gear[f.g + 1]), cb(grow, key, 'g'), money(cost * 15 // 100 * f.g) } end
  b[#b + 1] = { 's', L('Помещений ', 'Rooms ') .. #f.rm .. L(' из ', ' of ') .. cap .. (works and f.lv > most(f) and L('. Одному не уследить: теряется треть выручки.', '. Too much for one pair of eyes: a third of the takings is lost.') or '') }
  for n, rm in ipairs(D:get(48)) do
    local have = select(2, f.rm:gsub(rm[1], ''))
    if have > 0 then b[#b + 1] = { 's', T(rm[2]) .. (rm[3] and ': ' .. T(rm[3]) or '') .. (have > 1 and ' x' .. have or '') } end
  end
  -- rooms and workshops are added on the plan of the building, the same way as a house grows (75_house)
  local _, i = townOf(key)
  b[#b + 1] = { 'b', L('План здания: пристроить помещение', 'The plan: add a room'), function() U.go('house', { t = t.id, i = i }) end }
  return b
end
local function cycle() B.br = B.br % 5 + 1 end
scr.biz_open = function(a)
  local t = Hero.town()
  B.br = B.br or branchFor(t)
  local br = D:get(49)[B.br]
  local b = { { 'h', L('Открыть дело', 'Open a business') }, { 't', L('Дело строят на свободной земле этого города: участок платят городу, стройку строителям. Готовое здание можно купить на плане города.', 'A business is built on free land of this town: the plot is paid to the town, the building to the builders. A standing building can be bought on the town plan.') },
    { 'b', L('Отрасль: ', 'Branch: ') .. T(br[1]), cycle },
    { 's', L('Сырьё: ', 'Raw: ') .. T(br[2]) .. '. ' .. (Town.count(t, RAW[B.br]) > 0 and L('Есть в городе, дешевле.', 'Found here, cheaper.') or L('Только привозное, дороже.', 'Imported only, dearer.')) .. L(' Отрасль нужна мастерской, фабрике и комбинату.', ' The branch is for a workshop, a factory and a works.') } }
  for kind, k in ipairs(K.list) do
    if k.cap == 0 and not k.pub and (k.cat ~= 'civic' or k.id == 'paper') and k.id ~= 'church' and k.id ~= 'offices' and (k.from or 0) <= S.year() then
      local cost = Town.cost(t, k) + Town.land(t)
      -- the plan, the crew and the money are chosen on the building pages (99_build), a loan there too
      b[#b + 1] = { 'b', T(k.name), plan(t, kind, a and a.at), money(a and a.at and Town.cost(t, k) or cost), why(t, k) }
    end
  end
  return b
end
scr.biz_big = function()
  local s = st()
  sync(Hero.town())
  local b = { { 'h', L('Большие ставки', 'Big stakes') }, { 't', L('Здесь можно стать первым человеком страны или остаться в одном ботинке.', 'Here one may become the first person in the land, or be left with one shoe.') } }
  local _, key, f = bigRow(b, 'bl', L('Открыть банк', 'Open a bank'), L('Люди несут деньги, вы даёте их в долг дороже. Пока вам верят, это лучшее дело на свете. Когда перестают, в один день приходят все.', 'People bring money and you lend it out at a higher price. While they trust you there is no better business. When they stop, they all come on the same day.'), 'bank')
  if key then b[#b + 1] = { 'b', L('Банк', 'The bank') .. ' · ' .. Town.name((townOf(key))), cb(U.go, 'biz_one', key), money(f.dp) } end
  _, key, f = bigRow(b, 'tn', L('Основать газету', 'Found a newspaper'), L('Большая газета на всю страну. Денег приносит немного, зато делает мэров, топит соперников и защищает ваш банк. И за каждое слово можно попасть в суд.', 'A great newspaper for the whole country. It brings little money, but it makes mayors, sinks rivals and shields your bank. And any word may land you in court.'), 'paper')
  if key then b[#b + 1] = { 'b', L('Газета', 'The newspaper') .. ' · ' .. Town.name((townOf(key))), cb(U.go, 'biz_one', key), L('тираж ', 'circulation ') .. f.cc } end
  return b
end
scr.biz_stake = function()
  local s = st()
  local b = { { 'h', L('Доли в чужих делах', 'Shares in other firms') } }
  if not s.sk[1] then b[2] = { 't', L('Пока ни одной. Друзья и знакомые с доверием от 36 сами придут с идеями, если у вас есть хоть немного денег. Чем лучше вы их знаете, тем честнее идеи.', 'None yet. Friends and acquaintances with trust from 36 will come with ideas if you have at least a little money. The better you know them, the more honest the ideas.') } end
  for _, q in ipairs(s.sk) do
    b[#b + 1] = { 't', T(D:get(59)[q.x][1]) .. ' · ' .. q.pc .. '%' }
    b[#b + 1] = { 's', (q.fr and P.name(q.fr) .. ' · ' or '') .. L('вложено ', 'paid ') .. money(q.p) .. L(' · стоит ', ' · worth ') .. money(q.v) .. L(' · прибыли ', ' · profit ') .. money(q.dv) }
    b[#b + 1] = { 'b', L('Продать долю', 'Sell the share'), sure(L('Продать долю?', 'Sell the share?'), L('Срочно покупают со скидкой. Выгодное предложение иногда приходит само.', 'A quick sale comes with a discount. A good offer sometimes comes by itself.'), L('Продать', 'Sell'), sellOff, s.sk, q.id), money(q.v * 85 // 100) }
  end
  return b
end

-- ------------------------------------------------------------------------------------------------ the doors
U.dealsMore[#U.dealsMore + 1] = { { 'Своё дело', 'My business' }, 'biz' }
U.spotMore[#U.spotMore + 1] = function(b, t, i)
  if mine(t, i) and Town.stageOf(t.plots[i]) ~= 1 and rec(t.id * 1000 + i) then
    b[#b + 1] = { 'b', L('Вести своё дело', 'Run the business'), cb(U.go, 'biz_one', t.id * 1000 + i) }
  end
end
