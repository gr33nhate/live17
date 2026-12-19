-- Two people who go through the whole life with the hero: the enemy for life (src/55_foe.lua) and the friend for life
-- (src/61_friend.lua). Both are people of h.pp (marked p.lt = 'e' | 'f'), made the way 55_people makes them, living
-- and working in buildings that stand; they grow old, climb or fall in their callings, help or hurt, make peace or
-- drift away, and die. The pages and their words are those of the old game, kept in the data section; what an answer
-- does is written as data and read by one function, apply(). A dollar of the old game is forty cents here.
-- The pages of a close friend that 77_talk already serves to every close friend (money, home, alibi, wedding, drink,
-- blood, bet, fishing, word, repay) are left to it; this file has the rest.
-- State: S.st.ties = { d0 the hero's day0, e enemy, f friend, en fn the days of the next meeting, ea the next visit of
--   a reconciled enemy, eh the enemy's heir { path, day, surname }, fl the friend's farewell for the heir, deal
--   { town, per cent, until } a change of the sales of the hero's business, pf pn the hero's name for the heir }
--   e = { f, n, s, by, p path, r 1..4, h feud, d dirt, why, b, nx, hist, used, last, did, away, quiet, fin, kin, weak,
--         news, top, voted, st nil|peace|kin|dead|shot }
--   f = { f, n, s, by, k calling, r 1..4, b, nx, hist, used, last, did, told, aid, jail, far, fav, me, md, wed, cl, st nil|lost|dead }
-- For the end of a life: S.Ties.words() -> up to two pairs { 'рус', 'eng' } (the friend's and the enemy's words) or nil.
local S = Sim
local L, U, Town, Hero, K, P, Scene, W = S.L, S.U, S.Town, S.Hero, S.K, S.People, S.Scene, S.W
local scr, clamp, min, max = U.screens, S.clamp, math.min, math.max
local RATE = S.Story and S.Story.RATE or 40
local Ties = {}
S.Ties = Ties
local function T(v) if type(v) == 'table' then return L(v[1], v[2]) end return v end
local function rnd(n) return S.rnd(n) end
local function hero() return S.st.hero end
local function day() return S.st.day end

-- An answer: [1] the label; x the words (xs: one of several); q = { base, quality, weight, quality, weight, feud divisor,
-- dirt divisor, per rank } or ch = of a hundred, w = a condition, dn = the dirt needed: when they fail, `no` is done instead.
-- The sum {s}: n old dollars, b = { per cent of the purse, at least }, wk = per cent of a week's pay, else the page's v
-- (k per cent of it). get/lose/pay = the account it comes from or goes to: folk biz gov world boss pal (the friend's town).
-- mood st en hp food fame skill rec quit cut deal burn case hurt votes appr susp kid mate jail: the hero's world;
-- hate dirt rank: the enemy; cl up: the friend; make = { feud, why, calling, or another } pal met later (days) wait act:
-- what follows.
local D = S.data({
  { law = { {'постовой','constable'}, {'следователь','detective'}, {'начальник полиции','chief of police'}, {'судья','judge'} },
    trade = { {'приказчик','shop assistant'}, {'хозяин лавки','shopkeeper'}, {'хозяин трёх магазинов','owner of three stores'}, {'владелец фабрик','owner of factories'} },
    power = { {'писарь в управе','town hall clerk'}, {'начальник отдела в управе','head of a town hall department'}, {'заместитель мэра','deputy mayor'}, {'депутат в столице','deputy in the capital'} },
    street = { {'карманник','pickpocket'}, {'вышибала','bouncer'}, {'вожак банды','gang leader'}, {'ночной хозяин города','night master of the town'} },
    doc = { {'санитар','orderly'}, {'фельдшер','medical assistant'}, {'врач','doctor'}, {'главный врач','head doctor'} },
    bar = { {'переписчик бумаг','copying clerk'}, {'помощник адвоката','lawyer\'s assistant'}, {'адвокат','lawyer'}, {'знаменитый адвокат','famous lawyer'} },
    sea = { {'юнга','ship\'s hand'}, {'матрос','sailor'}, {'штурман','navigator'}, {'капитан','captain'} },
    stage = { {'суфлёр','prompter'}, {'актёр второго плана','small-part actor'}, {'актёр на афише','actor on the bill'}, {'звезда экрана','film star'} } },
  { post = {'Вам досталось место, которого {он|она} {ждал|ждала} годами.','You got the post {he|she} had waited years for.'},
    till = {'Вы видели, как {он|она} берёт деньги из чужой кассы, и не промолчали.','You saw {him|her} take money from a till and did not keep silent.'},
    share = {'Вы потребовали долю от украденного. Это {он|она} {запомнил|запомнила}.','You demanded a share of the stolen money. {He|She} remembered that.'},
    cards = {'Вы забрали за карточным столом всё, что у {него|неё} было.','You took everything {he|she} had at a card table.'},
    truth = {'Ваши показания отправили {его|её} за решётку.','Your evidence sent {him|her} behind bars.'},
    lie = {'Вы солгали в суде, и за смерть брата никто не ответил.','You lied in court, and nobody answered for the brother\'s death.'},
    shop = {'Ваше дело разорило {его|её} лавку.','Your business ruined {his|her} shop.'},
    love = {'Вы вместе с тем человеком, которого {он|она} {любил|любила}.','You are with the person {he|she} loved.'},
    blood = {'Вражда досталась по наследству.','The feud was inherited.'} },

  { t = {'Место одно','One post'}, x = {'Начальник ставит вас старшим на большой заказ. {n} {ждал|ждала} этого шесть лет. {Он|Она} жмёт вам руку и слишком долго не отпускает.','The boss puts you in charge of a big order. {n} has waited six years for this. {He|She} shakes your hand and holds it too long.'},
    o = { { {'Место моё, я его заслужил<|а>','The post is mine, I earned it'}, wk = 100, get = 'boss', fame = 2, x = {'Премия {s}.','A bonus of {s}.'}, make = { 60, 'post', 'power', 'trade' } },
      { {'Сказать, что без {g} не справлюсь','Say you cannot do it without {n}'}, q = { 30, 5, 6 }, mood = 6, x = {'Заказ сделали вдвоём. Премию поделили пополам.','You did the order together and split the bonus.'}, pal = 1,
        no = { x = {'Вас назначили всё равно, а фразу передали с издёвкой.','You were appointed anyway, and your words were passed on with a sneer.'}, make = { 45, 'post', 'power' } } },
      { {'Уступить место','Give up the post'}, mood = -8, x = {'Дома вы долго объясняли, почему так правильно.','At home it took you long to explain why this was right.'}, pal = 1 } } },
  { t = {'Чужая касса','Somebody else\'s till'}, x = {'Вы зашли в лавку не вовремя. {n} перекладывает деньги из кассы в сапог. {Он|Она} поднимает глаза и ждёт, что вы сделаете.','You walked into the shop at the wrong moment. {n} is moving money from the till into a boot. {He|She} looks up and waits to see what you will do.'},
    o = { { {'Рассказать хозяину','Tell the owner'}, n = 10, get = 'biz', fame = 3, x = {'Хозяин дал $10 и всем рассказал, кто помог.','The owner gave you $10 and told everybody who had helped.'}, make = { 65, 'till', 'street' } },
      { {'Потребовать половину','Demand half of it'}, b = { 5, 20 }, get = 'biz', x = {'Вам отсчитали {s}.','You were handed {s}.'}, make = { 50, 'share', 'trade' } },
      { {'Сделать вид, что не видели','Pretend you saw nothing'}, st = 5, wait = 200, x = {'Вы купили спички и вышли. Через месяц лавка закрылась.','You bought matches and left. A month later the shop closed.'} } } },
  { t = {'Последняя ставка','The last stake'}, x = {'Ночь, прокуренная комната. {n} {проиграл|проиграла} вам всё и ставит на стол кольцо матери. У вас на руках верная карта.','Night, a smoky room. {n} has lost everything to you and puts a mother\'s ring on the table. You hold the winning card.'},
    o = { { {'Открыть карту','Show the card'}, b = { 6, 25 }, get = 'folk', x = {'Кольцо ушло за {s}.','The ring went for {s}.'}, make = { 65, 'cards', 'street', 'law' } },
      { {'Сбросить карту и отдать кольцо','Fold and give the ring back'}, mood = 8, x = {'{n} {надел|надела} кольцо и больше не {играл|играла}. С вами, по крайней мере.','{n} put the ring on and never played again. Not with you, at least.'}, pal = 1 } } },
  { t = {'Вы всё видели','You saw it all'}, x = {'Грузовик задавил человека, за рулём был племянник богача. Вы единственный свидетель. У дверей суда вас ждут двое: сын богача с конвертом и {n}, {брат|сестра} погибшего.','A lorry killed a man, and a rich man\'s nephew was driving. You are the only witness. Two people wait at the court door: the rich man\'s son with an envelope and {n}, the dead man\'s {brother|sister}.'},
    o = { { {'Сказать правду','Tell the truth'}, fame = 5, act = 'nephew', x = {'Племянника посадили. Его зовут {n}, и он запомнил вас.','The nephew was jailed. His name is {n}, and he remembered you.'}, make = { 65, 'truth', 'street' } },
      { {'Взять конверт и ничего не вспомнить','Take the envelope and remember nothing'}, b = { 15, 40 }, get = 'biz', st = 12, x = {'В конверте {s}.','The envelope held {s}.'}, make = { 75, 'lie', 'law' } },
      { {'Не прийти в суд','Stay away from court'}, mood = -10, x = {'Дело закрыли. {n} {стоял|стояла} у вашего дома до вечера.','The case was dropped. {n} stood outside your house until evening.'}, make = { 45, 'lie', 'law' } } } },
  { t = {'Через дорогу','Across the street'}, x = {'У {g} через дорогу была лавка. Теперь покупатели ходят к вам, а {он|она} стоит на пороге и считает их.','{n} had a shop across the street. The customers come to you now, and {he|she} stands in the doorway counting them.'},
    o = { { {'Сбросить цены и добить','Cut prices and finish it'}, deal = { 125, 12 }, x = {'Двенадцать недель продажи выше на четверть.','Sales are a quarter higher for twelve weeks.'}, make = { 65, 'shop', 'trade' } },
      { {'Договориться, кто чем торгует','Agree on who sells what'}, q = { 35, 5, 6 }, x = {'Чай пили долго.','It was a long tea.'}, pal = 1, no = { x = {'Чай пили долго.','It was a long tea.'}, make = { 40, 'shop', 'trade' } } },
      { {'Предложить {ему|ей} место у себя','Offer {him|her} a job'}, q = { 10, 5, 6 }, pal = 1, no = { x = {'«У вас? За прилавком?» Больше с вами не здоровались.','"For you? Behind a counter?" You were never greeted again.'}, make = { 55, 'shop', 'trade' } } } } },
  { t = {'Письмо под дверью','A letter under the door'}, x = {'Письмо не вам, а тому, с кем вы живёте. {n} пишет, что ждёт уже три года и будет ждать ещё. Почерк хороший, ошибок нет.','The letter is not for you but for the one you live with. {n} writes that {he|she} has waited three years and will wait longer. Good handwriting, no mistakes.'},
    o = { { {'Прочесть его вслух при гостях','Read it aloud to your guests'}, mood = 4, x = {'Смеялись все, кроме одного человека за столом.','Everybody laughed except one person at the table.'}, make = { 75, 'love', 'power' } },
      { {'Вернуть письмо и поговорить','Return the letter and talk'}, q = { 25, 5, 6 }, x = {'Разговор вышел честный.','It was an honest talk.'}, pal = 1, no = { make = { 45, 'love', 'law', 'power' } } },
      { {'Сжечь и промолчать','Burn it and say nothing'}, st = 8, x = {'Ответа не было, и {он|она} {решил|решила}, что знает почему.','No answer came, and {he|she} decided {he|she} knew why.'}, make = { 35, 'love', 'law' } } } },

  { t = {'Знакомая фамилия','A familiar name'}, x = {'В газете портрет: {n}. Новая должность: {m}. Вы узнали бы это лицо и без подписи.','A portrait in the paper: {n}. The new post: {m}. You would have known the face without the caption.'},
    o = { { {'Послать поздравление','Send congratulations'}, q = { 25, 5, 6 }, hate = -10, x = {'Открытку рассматривали на свет.','The card was held up to the light.'}, no = { hate = 4, x = {'Открытку рассматривали на свет.','The card was held up to the light.'} } },
      { {'Вырезать и повесить на стену','Cut it out and pin it to the wall'}, dirt = 8, x = {'Врага надо знать в лицо. Компромат +8.','Know your enemy. Dirt +8.'} },
      { {'Завернуть в газету рыбу','Wrap fish in it'}, mood = 6, x = {'Рыба смотрела с укором.','The fish looked reproachful.'} } } },
  { t = {'О вас говорят','They talk about you'}, x = {'В лавке замолчали, когда вы вошли. Слух пустил человек с хорошей памятью: {n}. Говорят, вы живёте на чужие деньги и бьёте собак.','The shop went quiet when you came in. The rumour comes from someone with a good memory: {n}. They say you live on other people\'s money and beat dogs.'},
    o = { { {'Ответить при всех','Answer in public'}, q = { 20, 5, 6 }, fame = 6, hate = 4, x = {'Вы спросили, какую именно собаку. Смеялась вся площадь.','You asked which dog exactly. The whole square laughed.'},
        no = { fame = -6, st = 8, x = {'Чем дольше вы объясняли, тем меньше верили.','The longer you explained, the less they believed.'} } },
      { {'Не замечать','Take no notice'}, fame = -4, st = 3, x = {'Через месяц говорили уже о другом. Но не все.','In a month they talked of something else. Not all of them.'} },
      { {'Пустить слух погаже','Spread a nastier one'}, q = { 30, 6, 6 }, dirt = 10, hate = 10, x = {'Теперь обсуждают {его|её}.','Now they discuss the other one.'},
        no = { fame = -8, hate = 8, x = {'Узнали, откуда ветер.','They found out where it came from.'} } } } },
  { t = {'Анонимное письмо','An anonymous letter'}, x = {'Начальник кладёт перед вами письмо без подписи: вы опаздываете, пьёте и выносите гвозди. Почерк вы узнали, {n} всегда {писал|писала} «т» с тремя палочками.','The boss lays an unsigned letter before you: you come late, drink and carry off nails. You know the hand: {n}.'},
    o = { { {'Показать табель и мастерскую','Show the time sheet and the workshop'}, q = { 25, 4, 6 }, rec = 1, x = {'Гвозди пересчитали: лишних даже больше. Вам дали рекомендацию.','The nails were counted: there were even some extra. You got a recommendation.'},
        no = { cut = 8, x = {'Осадок остался: жалованье урезали на 8%.','The doubt stayed: your pay was cut by 8%.'} } },
      { {'Сказать, кто это написал и почему','Say who wrote it and why'}, q = { 30, 5, 6 }, hate = 3, x = {'Начальник вздохнул: у него самого есть такой человек.','The boss sighed: he has such a person too.'},
        no = { st = 10, x = {'«Разбирайтесь дома», сказал начальник.','"Settle it at home," said the boss.'} } },
      { {'Уйти, хлопнув дверью','Walk out and slam the door'}, quit = 1, mood = 5, hate = -6, x = {'Дверь была тяжёлая, хлопок вышел отличный.','It was a heavy door and it slammed beautifully.'} } } },
  { t = {'Обыск','A search'}, x = {'Шесть утра. На пороге трое в форме и {n} с бумагой. «Ищем краденое. Сапоги можете не снимать, мы тоже не будем».','Six in the morning. Three men in uniform at the door, and {n} with a paper. "We are looking for stolen goods. Keep your boots on, we shall."'},
    o = { { {'Открыть всё самому','Open everything yourself'}, w = 'dirty', ch = 55, case = { 'keep', 80, 60, 10 }, x = {'Нашли то, о чём вы сами забыли. Будет суд.','They found something you had forgotten yourself. There will be a trial.'},
        no = { mood = -4, hate = -4, x = {'Перевернули всё, нашли носок, потерянный три года назад.','They turned everything over and found a sock lost three years ago.'} } },
      { {'Позвать адвоката','Call a lawyer'}, b = { 4, 20 }, pay = 'folk', dirt = 12, x = {'Адвокат нашёл в бумаге две ошибки и взял {s}. Ошибки пригодятся: компромат +12.','The lawyer found two mistakes in the paper and took {s}. The mistakes will be useful: dirt +12.'} },
      { {'Уйти через окно','Leave by the window'}, q = { 25, 1, 6 }, en = -15, x = {'Вы вернулись к обеду. Вещи сложили аккуратнее, чем было.','You came back by lunch. Your things were tidier than before.'},
        no = { case = { 'resist', 30, 10, 7 }, x = {'Под окном стоял четвёртый. Будет суд.','A fourth one stood under the window. There will be a trial.'} } } } },
  { t = {'Мелкий шрифт','The small print'}, x = {'Вы перешли улицу, и {n} {насчитал|насчитала} в этом три нарушения. Квитанция уже выписана, на {m}. {Он|Она} готовил{ся|ась}.','You crossed the street, and {n} counted three offences in it. The ticket is already written, for {m}. {He|She} came prepared.'},
    o = { { {'Заплатить и поблагодарить','Pay and say thank you'}, lose = 'gov', hate = -5, x = {'Потеряно {s}.','You lost {s}.'} },
      { {'Судиться из-за перехода','Go to court over the crossing'}, q = { 15, 4, 6 }, fame = 5, hate = 6, x = {'Судья смеялся до слёз и отменил всё. Улицу теперь зовут вашим именем, пока в шутку.','The judge laughed to tears and cancelled it all. The crossing is now jokingly named after you.'},
        no = { k = 200, lose = 'gov', x = {'Потеряно {s}. Вдвое, с издержками.','You lost {s}. Double, with costs.'} } } } },
  { t = {'Дешевле на копейку','A penny cheaper'}, x = {'Напротив вашего дела новая вывеска: {n}. Всё то же самое, но дешевле. Торгует себе в убыток и улыбается вам через стекло.','A new sign opposite your business: {n}. The same goods, only cheaper. {He|She} sells at a loss and smiles at you through the glass.'},
    o = { { {'Торговать ещё дешевле','Sell cheaper still'}, b = { 5, 20 }, w = 'afford', lose = 'folk', rank = -1, hate = 12, x = {'Это стоило {s} из кассы. Напротив не выдержали и закрылись.','It cost {s} from the till. They gave up first and closed.'},
        no = { x = {'Касса пуста, а напротив всё ещё улыбаются.','Your till is empty and they are still smiling opposite.'} } },
      { {'Держать цену и качество','Keep your price and quality'}, w = 'sound', deal = { 92, 14 }, x = {'Ушли не все: продажи меньше на 8%, недель: 14.','Not all left: sales down 8% for 14 weeks.'},
        no = { deal = { 75, 14 }, x = {'Дело запущено, покупатели ушли: продажи меньше на четверть, недель: 14.','The place is run-down and customers left: sales down a quarter for 14 weeks.'} } },
      { {'Прийти и поделить улицу','Go over and divide the street'}, q = { 15, 5, 6 }, deal = { 112, 20 }, hate = -18, x = {'Цены подняли оба. Покупатели вздохнули, продажи выше на 12%.','You both raised prices. Customers sighed; sales are up 12%.'},
        no = { deal = { 80, 12 }, hate = 5, x = {'Вас вывели под руки при покупателях. Продажи меньше на пятую часть.','You were led out in front of the customers. Sales are down a fifth.'} } } } },
  { t = {'Пустой верстак','An empty bench'}, x = {'Лучший мастер положил на стол фартук: {n} платит вдвое. Он извиняется и смотрит в пол.','Your best hand laid the apron on the table: {n} pays double. He apologises and looks at the floor.'},
    o = { { {'Заплатить больше · {m}','Pay more · {m}'}, pay = 'folk', x = {'Мастер надел фартук. Остальные вдруг тоже захотели поговорить.','He put the apron on again. The others suddenly wanted a talk too.'} },
      { {'Отпустить и пожать руку','Let him go and shake hands'}, deal = { 85, 8 }, dirt = 15, x = {'Восемь недель дело идёт хуже. Зато мастер рассказывает, что видит там: компромат +15.','Eight weeks of poor trade. But he tells you what he sees there: dirt +15.'} } } },
  { t = {'Новый хозяин','The new owner'}, x = {'Вашу контору купили. Новый хозяин идёт вдоль столов и здоровается с каждым за руку. До вас очередь не дошла: это {n}.','Your firm has been bought. The new owner walks along the desks shaking hands with everybody. Not with you: it is {n}.'},
    o = { { {'Работать так, чтобы не придрались','Work so that no fault can be found'}, en = -20, st = 12, skill = 4, hate = -8, x = {'Придраться не вышло. Ремесло выросло, нервы тоже.','No fault was found. Your skill grew, and so did your nerves.'} },
      { {'Сказать всё при всех и уйти','Say it all aloud and leave'}, quit = 1, fame = 4, mood = 10, x = {'Контора аплодировала стоя. Потом села работать, а вы ушли искать место.','The office gave you a standing ovation, then sat down to work while you left to look for a job.'} },
      { {'Попросить забыть старое','Ask to forget the past'}, q = { 15, 5, 6 }, hate = -22, x = {'Долгая пауза. «Садитесь работать».','A long pause. "Sit down and work."'},
        no = { cut = 15, x = {'«Я забуду. Бухгалтерия тоже». Жалованье меньше на 15%.','"I shall forget. So will the cashier." Your pay is down 15%.'} } } } },
  { t = {'Не хватает справки','One paper short'}, x = {'В управе ваши бумаги лежат на столе, за которым сидит {n}. Не хватает одной справки. Её выдают в соседнем окне, а окно закрыто с войны.','At the town hall your papers lie on the desk of {n}. One certificate is missing. It is issued at the next window, which has been shut since the war.'},
    o = { { {'Заплатить «сбор» · {m}','Pay the "duty" · {m}'}, pay = 'folk', dirt = 16, x = {'Квитанцию не дали. Зато вы запомнили день и час: компромат +16.','No receipt. But you remember the day and the hour: dirt +16.'} },
      { {'Сидеть в коридоре, пока не примут','Sit in the corridor until they see you'}, q = { 35, 2, 6 }, en = -18, st = 8, x = {'На третий день вас приняли, лишь бы вы ушли. Уборщица болела за вас.','On the third day they saw you just to be rid of you. The cleaner was on your side.'},
        no = { en = -18, st = 8, b = { 3, 8 }, lose = 'gov', x = {'Через неделю вам вернули бумаги с пятном от чая. Потеряно {s}.','A week later you got the papers back with a tea stain. You lost {s}.'} } },
      { {'Написать жалобу в столицу','Complain to the capital'}, q = { 10, 4, 6 }, rank = -1, hate = 14, x = {'Приехала проверка. Окно открыли, а стол врага теперь пониже.','An inspection came. The window opened, and your enemy now has a lower desk.'},
        no = { hate = 6, x = {'Жалобу переслали тому, на кого вы жаловались.','The complaint was forwarded to the person you complained about.'} } } } },
  { t = {'Соперник на выборах','A rival at the polls'}, x = {'На столбе рядом с вашим портретом портрет {g}. {n} тоже идёт в мэры и рассказывает городу всё, что помнит о вас. Помнит {он|она} много.','Next to your portrait on the post hangs that of {n}, who runs for mayor too and tells the town all {he|she} remembers about you. {He|She} remembers a lot.'},
    o = { { {'Признать всё и рассказать самому','Admit it all and tell it yourself'}, q = { 28, 5, 6 }, votes = 9, x = {'Честность удивила площадь. Голоса +9.','Honesty surprised the square. Votes +9.'},
        no = { votes = -5, x = {'Площадь слушала слишком внимательно. Голоса -5.','The square listened too carefully. Votes -5.'} } },
      { {'Показать людям бумаги на {v}','Show people the papers on {n}'}, dn = 30, dirt = -30, rank = -1, votes = 14, hate = 15, x = {'Компромат пригодился. Голоса +14.','The dirt came in useful. Votes +14.'},
        no = { votes = -6, x = {'Показывать оказалось нечего, и это заметили. Голоса -6.','There was nothing to show, and people noticed. Votes -6.'} } },
      { {'Говорить только о городе','Speak only of the town'}, votes = 3, en = -8, x = {'Скучно, зато по делу.','Dull, but to the point.'} } } },
  { t = {'Ревизор по призванию','A born auditor'}, x = {'В вашей приёмной {n} с портфелем и мандатом. «Я так, посмотреть. Покажите, где лежат книги за прошлый год».','{n} sits in your reception with a briefcase and a warrant. "Just having a look. Show me last year\'s books."'},
    o = { { {'Показать всё до последней скрепки','Show everything to the last paper clip'}, w = 'took', susp = 22, x = {'Одна страница склеена. Её аккуратно подержали над паром. Подозрений больше.','One page was glued. It was held over steam with care. Suspicion grows.'},
        no = { appr = 6, hate = -6, x = {'Скрепки сошлись. Город узнал, что мэр чист: одобрение +6.','The clips added up. The town learned that its mayor is clean: approval +6.'} } },
      { {'Угостить обедом и показать парк','Offer lunch and a walk in the park'}, q = { 25, 5, 6 }, hate = -4, x = {'Парк понравился. Книги подождут.','The park was a success. The books can wait.'},
        no = { susp = 10, x = {'Обед записали в протокол, с ценой супа.','The lunch went into the report, with the price of the soup.'} } } } },
  { t = {'Фонарь не горит','The lamp is out'}, x = {'Переулок, два силуэта и голос, который вы узнали бы из тысячи. {n}: «Давно не виделись. Кошелёк потом, сначала поговорим».','A lane, two shapes and a voice you would know among a thousand. {n}: "Long time no see. The purse can wait; let us talk first."'},
    o = { { {'Драться','Fight'}, q = { 18, 1, 4, 2, 4, 0, 0, 6 }, hp = -6, hate = 6, x = {'Второй убежал сразу. Первый ушёл сам, хромая и запоминая.','The second ran at once. The first left limping and remembering.'},
        no = { hurt = { 'any', {'Ночной разговор.','A talk at night.'} }, b = { 12, 10 }, lose = 'folk', x = {'Говорили недолго. Потеряно {s}.','The talk was short. You lost {s}.'} } },
      { {'Бежать','Run'}, q = { 28, 1, 6 }, en = -20, x = {'Вы бежали так, что обогнали трамвай.','You ran so fast you overtook a tram.'},
        no = { hp = -12, b = { 10, 8 }, lose = 'folk', x = {'Догнали у моста. Потеряно {s}.','They caught you at the bridge. You lost {s}.'} } },
      { {'Отдать кошелёк и выслушать','Hand over the purse and listen'}, b = { 15, 10 }, lose = 'folk', hate = -12, x = {'Слушать пришлось долго. Кое в чём {он|она} {прав|права}. Потеряно {s}.','You listened for a long time. About some things {he|she} is right. You lost {s}.'} } } },
  { t = {'Запах керосина','A smell of paraffin'}, x = {'Ночью горело ваше добро. Соседи передавали вёдра и не смотрели вам в глаза. На углу видели {v}.','Your property burned at night. The neighbours passed buckets and avoided your eyes. {n} was seen at the corner.'},
    o = { { {'Искать доказательства','Look for evidence'}, q = { 12, 4, 6 }, burn = 1, en = -15, dirt = 40, x = {'Канистра, а на ней отпечаток большого пальца. Компромат +40.','A can with a thumbprint on it. Dirt +40.'},
        no = { burn = 1, en = -15, x = {'Всё ценное смыли пожарные.','The firemen washed away everything of value.'} } },
      { {'Ответить тем же','Answer in kind'}, q = { 18, 3, 6 }, burn = 1, rank = -1, hate = 22, x = {'Вторая ночь была светлее первой. Враг потерял больше вас.','The second night was brighter than the first. Your enemy lost more than you.'},
        no = { burn = 1, case = { 'arson', 150, 400, 7 }, hate = 10, x = {'Вас ждали с фонарями. Будет суд.','They were waiting with lanterns. There will be a trial.'} } },
      { {'Чинить молча','Repair it in silence'}, burn = 1, fame = 5, x = {'Город смотрел, как вы таскаете доски. Помогать пришли девять человек.','The town watched you carry the planks. Nine people came to help.'} } } },
  { t = {'На скамейке','On a bench'}, x = {'Дождь, скамейка у вокзала. {n} сидит без шляпы и без всего, что нажил{|а}. {Его|Её} обобрали свои же. {Он|Она} вас {увидел|увидела} и не {отвернулся|отвернулась}.','Rain, a bench by the station. {n} sits without a hat and without everything {he|she} had made. {His|Her} own people robbed {him|her}. {He|She} saw you and did not turn away.'},
    o = { { {'Сесть рядом и помочь · {m}','Sit down and help · {m}'}, pay = 'folk', mood = 8, hate = -45, x = {'Долго молчали. Потом {он|она} {спросил|спросила}: «Зачем?» Вы и сами не знали.','You were silent for a long time. Then {he|she} asked: "Why?" You did not know yourself.'} },
      { {'Пройти мимо','Walk past'}, hate = -6, x = {'Зонт вы всё-таки оставили на соседней скамейке.','Still, you left your umbrella on the next bench.'} },
      { {'Рассказать об этом всему городу','Tell the whole town'}, rank = -1, fame = -3, hate = 25, x = {'Смеялись охотно. Кто-то смотрел на вас иначе, чем раньше.','They laughed willingly. Somebody looked at you differently than before.'} } } },
  { t = {'Две рюмки','Two glasses'}, x = {'{n} стоит на пороге с бутылкой и без свиты. «Столько лет. Я уже не помню, с чего началось. Вы помните?»','{n} stands at your door with a bottle and no escort. "So many years. I cannot recall how it began. Can you?"'},
    o = { { {'«Не помню. Заходите»','"No. Come in"'}, act = 'peace' },
      { {'«Помню всё» и закрыть дверь','"I remember everything" and shut the door'}, hate = 40, x = {'Бутылку оставили на ступеньке. Она простояла до весны.','The bottle was left on the step. It stood there until spring.'} } } },
  { t = {'Дети всё решили','The children have decided'}, x = {'{m} сияет и держит за руку чужого взрослого ребёнка. Фамилию вы узнали раньше, чем её назвали. {n} сидит напротив и тоже не {рад|рада}.','{m} is beaming and holds somebody\'s grown child by the hand. You knew the surname before it was spoken. {n} sits opposite and is not happy either.'},
    o = { { {'Благословить обоих','Bless them both'}, kid = 25, x = {'На свадьбе вас посадили рядом. К третьему тосту говорили о внуках.','You were seated together at the wedding. By the third toast you spoke of grandchildren.'}, act = 'kin' },
      { {'«Только не с ними»','"Anyone but them"'}, kid = -35, st = 12, hate = 18, x = {'Дверью хлопнули так, что упала фотография.','The door slammed so hard that a photograph fell.'} } } },
  { t = {'Старый враг заходит на чай','An old enemy drops in for tea'}, x = {'{n} сидит на вашей кухне и ругает погоду. Потом ставит чашку: «Вам ведь что-то нужно. Говорите, пока я в духе».','{n} sits in your kitchen and scolds the weather. Then the cup is put down: "You need something. Speak while I am in the mood."'},
    o = { { {'Попросить помощи в деле','Ask for help'}, act = 'ally', t1 = {'Две страницы из вашего дела потерялись. Срок и штраф вдвое меньше.','Two pages of your case were lost. Term and fine are halved.'},
        t2 = {'Вам прислали покупателей: двенадцать недель продажи выше на треть.','Customers were sent your way: sales up by a third for twelve weeks.'},
        t3 = {'Одно слово в нужном кабинете. Известность +14, есть рекомендация.','One word in the right office. Fame +14 and a recommendation.'}, t4 = {'На столе остался конверт: {s}.','An envelope was left on the table: {s}.'} },
      { {'Ничего не нужно, пейте чай','Nothing, drink your tea'}, mood = 12, st = -12, x = {'Вспоминали, как ненавидели друг друга. Хорошее было время.','You recalled how you hated each other. Those were good times.'} } } },
  { t = {'Последний счёт','The last score'}, x = {'Столько лет. Мост, туман, и {n} {пришёл один|пришла одна}, как и вы. «Давайте закончим. Одному из нас пора отдохнуть».','So many years. A bridge, fog, and {n} has come alone, as you have. "Let us finish this. One of us should have a rest."'},
    o = { { {'Бросить оружие в воду','Throw your weapon into the water'}, q = { 35, 5, 6 }, x = {'Второй всплеск раздался через минуту.','A second splash came a minute later.'}, act = 'peace',
        no = { hurt = { 'ribs', {'Мост в тумане.','A bridge in the fog.'} }, hate = -20, x = {'Второго всплеска не было. Вас нашли утром рыбаки.','There was no second splash. Fishermen found you in the morning.'} } },
      { {'Стрелять','Shoot'}, act = 'shoot', t1 = {'Стало очень тихо. Рыбак на берегу всё видел. Будет суд.','It became very quiet. A fisherman on the bank saw it all. There will be a trial.'},
        t2 = {'Стало очень тихо. Туман никому ничего не сказал.','It became very quiet. The fog told nobody anything.'}, t3 = {'Мост в тумане. Выстрел был один, и не ваш.','A bridge in the fog. There was one shot, and it was not yours.'},
        t4 = {'Оба промахнулись мимо главного. Вражда кончилась там же, на мосту.','Both missed what mattered. The feud ended there, on the bridge.'}, t5 = {'Выстрел на мосту.','A shot on the bridge.'} },
      { {'Выйти на свет: у вас всё записано','Step into the light: you have it all in writing'}, dn = 50, act = 'jail4', x = {'Папка была толстая. Суд дал четыре года.','It was a thick folder. The court gave four years.'},
        no = { hate = 8, x = {'Папка была тонкая. Над ней посмеялись.','It was a thin folder. It was laughed at.'} } } } },
  { t = {'Некролог','An obituary'}, x = {'{n}. Чёрная рамка, хорошая фотография, {m}. Вы прочли дважды и поняли, что не знаете, чему радоваться.','{n}. A black border, a good photograph, {m}. You read it twice and found you did not know what to be glad about.'},
    o = { { {'Прийти на похороны','Go to the funeral'}, fame = 5, st = -15, x = {'Вдова и дети смотрели на вас. Потом подвинулись на скамье.','The family looked at you. Then they made room on the bench.'} },
      { {'Послать венок без подписи','Send a wreath with no name'}, mood = -4, st = -8, x = {'Все поняли, от кого он.','Everybody knew who it was from.'} },
      { {'Открыть бутылку','Open a bottle'}, mood = -6, act = 'heir', x = {'Пилось плохо. Под окнами остановился молодой человек с той же фамилией, постоял и ушёл.','It did not go down well. A young person with the same surname stopped under your window, stood there and left.'} } } },

  { { {'Позвать на разговор','Invite to a talk'}, q = { 38, 5, 5, 0, 0, 2 }, hate = -16, x = {'Говорили до закрытия. Ни разу не крикнули.','You talked until closing time. Nobody shouted.'},
      no = { hate = 5, x = {'Первые десять минут шло хорошо.','The first ten minutes went well.'} } },
    { {'Собирать компромат','Dig for dirt'}, cost = 1, q = { 40, 4, 5 }, dirt = 18, dr = 14, x = {'Нашёлся человек с памятью и счётной книгой. Компромат +{k}.','A person with a memory and an account book was found. Dirt +{k}.'},
      no = { dirt = 4, x = {'Одни сплетни. Компромат +{k}.','Nothing but gossip. Dirt +{k}.'} } },
    { {'Отдать компромат в газету','Give the dirt to the papers'}, need = 40, dirt = -40, rank = -1, fame = 4, hate = 14, x = {'Весь город читал вслух. Враг потерял должность.','The whole town read it aloud. Your enemy lost the post.'} },
    { {'Показать компромат и потребовать тишины','Show the dirt and demand quiet'}, need = 40, q = { 50, 0, 0, 0, 0, 0, 3 }, act = 'quiet', x = {'Два года вас не тронут.','You will be left alone for two years.'},
      no = { dirt = -20, hate = 10, x = {'Папку вырвали из рук.','The folder was torn from your hands.'} } },
    { {'Передать папку прокурору','Take the folder to the prosecutor'}, need = 80, q = { 30, 0, 0, 0, 0, 0, 2 }, act = 'jail3', hate = 20, x = {'Три года тюрьмы. Выйдет злее.','Three years in prison, to come out angrier.'},
      no = { dirt = -100, hate = 15, x = {'Папка потерялась между двумя столами.','The folder was lost between two desks.'} } },
    { {'Нанять хулиганов','Hire some thugs'}, cost = 1, q = { 22, 3, 6, 0, 0, 0, 0, 4 }, rank = -1, hate = 20, x = {'Витрины, зубы и репутация. Чинить будут долго.','Windows, teeth and reputation. Repairs will take long.'},
      no = { case = { 'threats', 80, 60, 7 }, hate = 12, x = {'Хулиганы назвали вашу фамилию раньше, чем их спросили. Будет суд.','The thugs gave your name before they were asked. There will be a trial.'} } } },

  { t = {'Один навес на двоих','One awning for two'}, x = {'Ливень. Вы и ещё один человек бежите под один навес. Навес падает на обоих. {n} смеётся {первым|первой} и достаёт половину пирога, почти сухую.','A downpour. You and somebody else run under the same awning. It falls on both of you. {n} is the first to laugh and produces half a pie, almost dry.'},
    o = { { {'Взять пирог и смеяться тоже','Take the pie and laugh too'}, met = 45, x = {'Пирог был с рыбой и дождём. Вы проговорили до темноты, хотя дождь давно кончился.','It was a fish and rain pie. You talked until dark, though the rain had stopped long before.'} },
      { {'Сперва починить навес','Mend the awning first'}, met = 38, x = {'Чинили вдвоём. Навес упал ещё раз, уже на хозяина. Бежали тоже вдвоём.','You mended it together. It fell again, this time on the owner. You ran together too.'} },
      { {'Поклониться и уйти под дождь','Bow and walk off into the rain'}, later = 200, x = {'{n} {доел|доела} пирог в одиночестве. Вы промокли, но с достоинством.','{n} finished the pie alone. You got soaked, but with dignity.'} } } },
  { t = {'Двое на заборе','Two on a fence'}, x = {'Одна и та же собака загнала вас на забор с двух сторон. Сидите третий час. {n} уже {рассказал|рассказала} всю свою жизнь и начинает вторую версию.','The same dog has driven you up a fence from both sides. It is the third hour. {n} has told you a whole life story and is starting on the second version.'},
    o = { { {'Рассказать свою','Tell yours'}, met = 44, x = {'Собака заслушалась и легла. Слезли под утро, друзьями. Собака проводила до угла.','The dog listened and lay down. You climbed down towards morning, as friends. The dog saw you to the corner.'} },
      { {'Прыгнуть и схватить палку','Jump and go for a stick'}, met = 50, x = {'Палка собаке понравилась, она принесла её обратно. {n} {хохотал|хохотала} так, что {упал|упала} с забора. Прямо в дружбу.','The dog liked the stick and brought it back. {n} laughed so hard that a fall from the fence followed. Straight into a friendship.'} },
      { {'Молчать, пока собаке не надоест','Keep silent until the dog is bored'}, later = 200, x = {'Надоело всем троим. Разошлись, не попрощавшись.','All three of you got bored. You parted without a goodbye.'} } } },
  { t = {'Последний билет','The last ticket'}, x = {'В кассе цирка один билет, а рук к нему тянется две. {n} говорит, что {ждал|ждала} слона всю жизнь.','One ticket is left at the circus, and two hands reach for it. {n} says this elephant has been a lifelong dream.'},
    o = { { {'Отдать билет','Give it up'}, met = 48, x = {'После представления {n} {нашёл|нашла} вас у входа и {показал|показала} слона. Целиком, с трубой, посреди улицы.','After the show {n} found you at the gate and acted out the elephant. All of it, trunk included, in the middle of the street.'} },
      { {'Пролезть под шатром вдвоём','Crawl under the tent together'}, met = 52, x = {'Вылезли прямо на арену. Публика хлопала больше, чем слону. Вывели за уши, обоих сразу.','You came out right in the ring. The public clapped louder than for the elephant. You were led out by the ears, both at once.'} },
      { {'Бросить монету и выиграть','Toss a coin and win'}, later = 200, x = {'Слон был так себе. Всё время казалось, что на него надо было смотреть вдвоём.','The elephant was nothing much. You kept feeling it should have been watched by two.'} } } },
  { t = {'Важный день','A big day'}, x = {'У {g} сегодня главный день в карьере. На лацкане пятно, руки дрожат. «Только не уходи. Сядь там, где я тебя увижу».','Today decides everything in the career of {n}. There is a stain on the lapel, and the hands shake. "Just do not leave. Sit where I can see you."'},
    o = { { {'Сидеть и кивать','Sit there and nod'}, q = { 35, 5, 6 }, up = 1, cl = 10, mood = 4, x = {'Вы кивали три часа. Шея не гнётся неделю, зато {n} теперь {m}.','You nodded for three hours. Your neck will not bend for a week, but {n} made it: {m} now.'},
        no = { cl = 10, mood = 4, x = {'Вы кивнули не вовремя, и {n} {решил|решила}, что пора уходить. Бывает. Ужинали молча, потом смеялись.','You nodded at the wrong moment and {n} took it as a sign to leave. It happens. Dinner was silent, and then it was funny.'} } },
      { {'Отдать свой пиджак','Give away your jacket'}, ch = 60, up = 1, cl = 8, mood = 2, x = {'Пиджак оказался счастливым. {n} теперь {m}, пиджак обратно не просите.','The jacket proved lucky. {n} is now {m}; do not ask for the jacket back.'},
        no = { cl = 8, mood = 2, x = {'В кармане лежал ваш список покупок. {n} {зачитал|зачитала} его вслух, с выражением. Не помогло, но хлопали.','Your shopping list was in the pocket. {n} read it aloud, with feeling. It did not help, but there was applause.'} } },
      { {'Сослаться на дела','Plead business'}, cl = -11, x = {'Вам рассказали потом. Коротко.','You were told about it later. Briefly.'} } } },
  { t = {'Надо сказать','It has to be said'}, x = {'{n} не смотрит в глаза. «Я {влюблён|влюблена}. Давно. Ты знаешь, в кого: вы живёте вместе. Я ничего не {сделал|сделала}. Мне только надо было сказать».','{n} does not look you in the eye. "I am in love. Have been for years. You know with whom: you live together. I have done nothing. I only had to say it."'},
    o = { { {'Налить чаю и помолчать','Pour some tea and say nothing'}, cl = 14, mood = -6, st = 8, x = {'Молчали долго и правильно. {n} {уехал|уехала} на месяц и {вернулся|вернулась} с новой шляпой. Больше об этом не говорили.','It was a long silence and the right one. {n} went away for a month and came back with a new hat. It was never mentioned again.'} },
      { {'Рассказать дома','Tell them at home'}, mate = 6, cl = -8, mood = 4, st = 2, x = {'Дома рассмеялись, потом задумались, потом обняли вас. Чашку {g} убрали в дальний шкаф.','At home there was a laugh, then a pause, then a hug for you. The cup of {n} was moved to the far cupboard.'} },
      { {'Выставить за дверь','Show them the door'}, cl = -35, mood = -10, st = 10, x = {'Дверь хлопнула. Через час под ней нашли шарф, который вы давали в прошлую зиму, выстиранный.','The door slammed. An hour later you found under it the scarf you had lent last winter, washed.'} } } },
  { t = {'Крёстный слон','The godparent\'s elephant'}, x = {'{n} {принёс|принесла} вашему ребёнку подарок: барабан, трубу и живого гуся. «Чтобы в доме была жизнь».','{n} brought your child a present: a drum, a trumpet and a live goose. "So that there is some life in the house."'},
    o = { { {'Оставить всё','Keep it all'}, kid = 8, cl = 11, mood = 10, st = 6, x = {'Соседи съехали. Гусь научился барабанить. Ребёнок считает {v} лучшим человеком на земле.','The neighbours moved out. The goose learned to drum. The child thinks {n} the best person on earth.'} },
      { {'Оставить гуся','Keep the goose'}, cl = 6, mood = 5, x = {'Гусь охраняет дом и щиплет кредиторов. Полезнее трубы.','The goose guards the house and nips the creditors. More useful than a trumpet.'} },
      { {'Вернуть с намёком','Return it with a hint'}, cl = -8, st = -2, x = {'Теперь всё это живёт у {g}. По ночам барабан слышно и отсюда.','Now it all lives at the place of {n}. At night you can hear the drum even from here.'} } } },
  { t = {'Пирог с секретом','A pie with a secret'}, x = {'Свидание. {n} {принёс|принесла} пирог и всё время подмигивает. Охранник режет пирог. Внутри напильник, под ним записка: «Это напильник».','Visiting hour. {n} has brought a pie and keeps winking. The guard cuts the pie. Inside is a file, and under it a note: "This is a file."'},
    o = { { {'Сказать, что это начинка','Say it is the filling'}, q = { 25, 5, 6 }, jail = 10, food = 25, cl = 10, mood = 18, st = -15, x = {'Охранник смеялся до слёз и показал записку начальнику. Вам сбавили срок за развлечение тюрьмы.','The guard laughed till he cried and showed the note to the governor. Your term was cut for entertaining the prison.'},
        no = { food = 25, cl = 10, mood = 18, st = -15, x = {'Напильник забрали, пирог оставили. Он был с капустой и немного с железом.','They took the file and left the pie. It was cabbage, with a little iron.'} } },
      { {'Просить передать письмо домой','Ask them to take a letter home'}, mate = 8, cl = 8, mood = 10, st = -12, x = {'{n} {отнёс|отнесла} письмо и {добавил|добавила} от себя две страницы о том, как вы похудели.','{n} delivered the letter and added two pages on how thin you have become.'} },
      { {'Не выйти: стыдно','Not come out: it is shameful'}, cl = 2, mood = -6, st = 6, x = {'{n} {просидел|просидела} всё свидание один на один с пустым стулом. И {пришёл|пришла} через неделю опять.','{n} spent the whole visit facing an empty chair. And came again a week later.'} } } },
  { t = {'Конверт под дверью','An envelope under the door'}, x = {'Под дверью конверт, в нём {m} и записка печатными буквами: «Деньги нашлись. Неизвестный». Почерк {g} вы узнаете и с завязанными глазами.','Under the door is an envelope with {m} and a note in capitals: "FOUND THIS MONEY. A STRANGER." You would know the hand of {n} blindfolded.'},
    o = { { {'Взять и ничего не говорить','Take it and say nothing'}, get = 'pal', cl = 5, mood = 10, st = -12, x = {'При встрече вы оба очень громко говорили о погоде.','When you met, you both talked very loudly about the weather.'} },
      { {'Взять и записать в долг','Take it and write it down as a debt'}, get = 'pal', act = 'me', cl = 10, mood = 8, st = -10, x = {'Вы записали сумму на стене. {n} {сказал|сказала}, что неизвестные в долг не дают, но {запомнил|запомнила}.','You wrote the sum on the wall. {n} said strangers do not lend, but remembered it.'} },
      { {'Вернуть конверт под их дверь','Put it back under their door'}, cl = 3, mood = 2, st = 4, x = {'Конверт ходил туда и обратно четыре раза. Потом его украл кто-то третий.','The envelope went to and fro four times. Then a third party stole it.'} } } },
  { t = {'Бульон','Broth'}, x = {'Вы болеете. {n} {вошёл|вошла} без стука, с кастрюлей, градусником и книгой «Как правильно падать с лошади». Другой книги не нашлось.','You are ill. {n} came in without knocking, with a pot, a thermometer and a book called How to Fall Off a Horse Properly. There was no other book.'},
    o = { { {'Пить бульон и слушать','Drink the broth and listen'}, hp = 16, cl = 8, mood = 10, st = -10, x = {'К третьей главе спал жар. Падать с лошади вы теперь умеете безупречно.','By chapter three the fever was gone. You now know how to fall off a horse perfectly.'} },
      { {'Прогнать, чтобы не {заразился|заразилась}','Send them away, for fear of catching it'}, hp = 5, cl = 5, mood = 6, st = -4, x = {'Читали через дверь, громко. Весь дом теперь умеет падать с лошади.','The reading went on through the door, loudly. The whole house now knows how to fall off a horse.'} },
      { {'Встать и пойти гулять вместе','Get up and go for a walk together'}, ch = 45, hp = 14, cl = 6, mood = 6, x = {'Воздух помог. Или бульон, который вы пили на ходу.','The air helped. Or the broth, which you drank on the way.'},
        no = { hp = -8, cl = 6, mood = 6, x = {'Вернулись на руках, уже без кастрюли.','You were carried back, without the pot.'} } } } },
  { t = {'Друг и враг','A friend and an enemy'}, x = {'Вас ждали в переулке от имени вашего врага. Но раньше вас туда {успел|успела} {n}, с зонтом наперевес.','Somebody was waiting for you in the alley on behalf of your enemy. But first to arrive was {n}, umbrella at the ready.'},
    o = { { {'Встать рядом','Stand side by side'}, q = { 35, 3, 6 }, hate = -8, rank = -1, cl = 13, mood = 4, st = 6, x = {'Двое и зонт. Переулок освободили быстро. Зонт похоронили с почестями.','Two people and an umbrella. The alley emptied fast. The umbrella was buried with honours.'},
        no = { hp = -10, cl = 13, mood = 4, st = 6, x = {'Вам досталось обоим. Синяки сравнивали до утра, у {g} лучше.','You both took a beating. You compared bruises until morning; {n} had the better ones.'} } },
      { {'Попросить сходить и поговорить с врагом','Ask them to go and talk to the enemy'}, hate = -15, cl = 4, mood = 2, st = -6, x = {'Говорили час. {n} {вернулся|вернулась} с пирогом. От кого пирог, выяснять не стали. Вражда остыла.','They talked for an hour. {n} came back with a pie. You did not ask whose. The feud has cooled.'} },
      { {'Убежать обоим','Both run'}, cl = 9, mood = 8, x = {'Бежали через три двора и одну свадьбу. На свадьбе остались.','You ran through three yards and a wedding. At the wedding you stayed.'} } } },
  { t = {'Тетрадь в клетку','A squared notebook'}, x = {'{n} молчит и смотрит в тетрадь в клетку. Там ваше имя и {m}. «Я не прошу. Просто у меня тут клетки кончились».','{n} says nothing and looks into a squared notebook. Your name is there, and {m}. "I am not asking. I have just run out of squares."'},
    o = { { {'Отдать всё','Pay it all'}, pay = 'pal', act = 'paid', cl = 9, mood = 4, st = -6, x = {'Страницу вырвали и сделали из неё кораблик. Он даже поплыл.','The page was torn out and made into a paper boat. It even floated.'} },
      { {'Просить ещё год','Ask for another year'}, act = 'year', cl = -6, x = {'{n} {перевернул|перевернула} страницу. Клеток там оказалось много.','{n} turned the page. There turned out to be plenty of squares.'} },
      { {'Сказать, что уже отдавали','Say you have already paid'}, act = 'paid', cl = -26, mood = -4, st = 4, x = {'{n} {закрыл|закрыла} тетрадь. {«Значит, я ошибся»|«Значит, я ошиблась»}. Вы оба знаете, что нет.','{n} closed the notebook. "Then I am mistaken." You both know it is not so.'} } } },
  { t = {'Открытка','A postcard'}, x = {'Пришла открытка: на картинке верблюд, на обороте три слова: «Ты ещё <живой|живая>?» Подпись {g} почти стёрлась. Вы не виделись очень давно.','A postcard has come: a camel on the front, three words on the back: "Still alive there?" The signature, {n}, is almost rubbed off. You have not met for a very long time.'},
    o = { { {'Ответить сегодня же','Answer today'}, act = 'back', cl = 6, mood = 14, st = -10, x = {'Вы написали девять страниц и нарисовали верблюда. Верблюд вышел похожим на {v}. Дружба вернулась.','You wrote nine pages and drew a camel. It came out looking like {n}. The friendship is back.'} },
      { {'Купить билет и приехать · {m}','Buy a ticket and go · {m}'}, pay = 'biz', act = 'come', cl = 8, mood = 18, st = -14, x = {'Дверь открыли сразу, будто за ней стояли эти годы. {n} {поехал|поехала} обратно с вами: «Хватит уже писать».','The door opened at once, as if somebody had stood behind it all these years. {n} came back with you: "Enough writing."'} },
      { {'Поставить верблюда на полку','Put the camel on the shelf'}, later = 2000, mood = -6, st = 2, x = {'Верблюд стоит. Иногда кажется, что он ждёт.','The camel stands there. Sometimes it seems to be waiting.'} } } },
  { t = {'Скамейка','The bench'}, x = {'Вы и {n} сидите на скамейке. Мимо идут молодые и очень торопятся. «Как думаешь, мы правильно жили?»','You and {n} sit on a bench. Young people hurry past. "Do you think we lived the right way?"'},
    o = { { {'«Нет. Но весело»','"No. But it was fun"'}, cl = 8, mood = 18, st = -20, x = {'Смеялись так, что на вас оглянулась собака. Та самая порода.','You laughed so hard that a dog looked round. That very breed.'} },
      { {'Вспомнить, за что стыдно','Recall what you are ashamed of'}, cl = 10, mood = 8, st = -25, x = {'Список вышел длинный. Половину вы простили друг другу, вторую половину никто не помнил.','The list was long. You forgave each other half of it, and nobody remembered the other half.'} },
      { {'Молча кормить голубей','Feed the pigeons in silence'}, cl = 6, mood = 12, st = -18, x = {'Один голубь хромает, зовут Министр. Он приходит к вам обоим.','One pigeon limps; its name is Minister. It comes to see you both.'} } } },
  { t = {'Палата у окна','The room by the window'}, x = {'{n} лежит у окна, стали видны все косточки на руках. «Врачи врут плохо, ты врёшь лучше. Расскажи что-нибудь».','{n} lies by the window; every bone in the hands shows. "The doctors lie badly. You do it better. Tell me something."'},
    o = { { {'Рассказать, как вы познакомились','Tell how you two met'}, act = 'gone', mood = -12, st = 6, x = {'Вы рассказывали до рассвета и, конечно, приврали. {n} {поправил|поправила} вас дважды. Потом перестали поправлять.','You told it until dawn, and of course you embroidered. {n} corrected you twice. Then the corrections stopped.'} },
      { {'Похитить друга из больницы на один день','Steal them from the hospital for a day'}, act = 'gone', en = -30, mood = -8, x = {'Река, удочка, восемь бутербродов. Рыбы не было. Вернулись вечером, и сестра не ругала. Ночью {n} {умер|умерла}, с песком в ботинках.','A river, one rod, eight sandwiches. There were no fish. You came back in the evening and the nurse did not scold. {n} died that night, with sand in the shoes.'} },
      { {'Не поехать: не знаете, что сказать','Not go: you do not know what to say'}, act = 'gone', mood = -22, st = 20, x = {'Вам передали конверт. В нём был верблюд на открытке и надпись: «Ничего. Мне бы тоже было нечего сказать».','You were handed an envelope with a camel on a postcard in it, and the words: "Never mind. I would not have known either."'} } } },
  { t = {'Телеграмма','A telegram'}, x = {'{n}. Ночью, во сне. На похоронах просят сказать слово, и все смотрят на вас.','{n}. At night, asleep. At the funeral they ask somebody to say a few words, and everybody looks at you.'},
    o = { { {'Сказать правду, смешную','Tell the truth, the funny one'}, mood = -10, st = -5, x = {'Вы рассказали про лошадь на втором этаже. Сначала засмеялся один сосед, потом все. {n} {был бы доволен|была бы довольна}.','You told them about the horse on the first floor. First a neighbour laughed, then everybody. {n} would have been pleased.'} },
      { {'Молча положить шапку','Lay down the hat in silence'}, mood = -14, st = 4, x = {'Ту самую. Никто не спросил, а вы бы и не объяснили.','That very hat. Nobody asked, and you could not have explained.'} },
      { {'Забрать кота','Take the cat home'}, st = -10, mood = -6, x = {'Кот очень старый и спит в вашей шляпе. По вечерам вы рассказываете ему, как прошёл день.','The cat is very old and sleeps in your hat. In the evenings you tell it about the day.'} } } },
  { t = {'Друг родителя','Your parent\'s friend'}, x = {'{n}, {седой|седая}, с тростью, долго смотрит на вас. «{m}, один в один. Мне велели отдать тебе это, когда станет трудно. Ждать я не умею».','{n}, grey and leaning on a stick, looks at you for a long time. "{m}, to the life. I was told to give you this when things got hard. I am no good at waiting."'},
    o = { { {'Открыть конверт','Open the envelope'}, get = 'pal', mood = 10, st = -8, x = {'Внутри {s} и записка о том, как правильно падать с лошади.','Inside: {s} and a note on how to fall off a horse properly.'} },
      { {'Попросить рассказать о родителе','Ask for stories about your parent'}, mood = 16, st = -14, x = {'Рассказывали до ночи. Половина историй была про забор и полицию. Дома об этом молчали.','It went on until night. Half the stories had a fence and the police in them. At home nobody had ever mentioned it.'} },
      { {'Позвать жить рядом','Ask them to stay near'}, act = 'near', mood = 10, st = -6, x = {'{n} {поселился|поселилась} через улицу и теперь учит вас жить. С ошибками, но от души.','{n} settled across the street and now teaches you how to live. With mistakes, but from the heart.'} } } },

  { { {'Провести вечер вместе','Spend an evening together'}, here = 1, cl = 9, mood = 10, st = -12, xs = { {'Играли в шашки на щелчки. У вас красный лоб.','You played draughts for flicks on the forehead. Yours is red.'},
      {'Чинили табурет. Теперь это два табурета, оба трёхногие.','You mended a stool. Now it is two stools, each with a leg too few.'}, {'Спорили, кто сильнее, кит или паровоз. Спросили прохожего, он остался до полуночи.','You argued which is stronger, a whale or a locomotive. You asked a passer-by, and he stayed until midnight.'},
      {'Готовили по книге. Книга тоже пострадала.','You cooked by the book. The book suffered too.'} } },
    { {'Написать письмо','Write a letter'}, cl = 6, mood = 4, st = -6, x = {'Вы писали про погоду, а получилось про жизнь. Ответ пришёл через неделю, с пятном от варенья.','You wrote about the weather and it came out about life. The answer came in a week, with a jam stain.'} },
    { {'Сделать подарок','Give a present'}, here = 1, b = { 2, 5 }, pay = 'biz', cl = 12, x = {'Подарок оказался именно тем, о чём молчали пять лет. Его поставили на видное место и никому не дают трогать.','It was the very thing nobody had dared mention for five years. It stands in full view, and no one may touch it.'} },
    { {'Попросить в долг','Ask for a loan'}, act = 'loan', cl = -3, x = {'Дали сразу и отвернулись, чтобы вы не благодарили. На год, {s}.','It was given at once, with the face turned away so that you would not say thanks. For a year: {s}.'} },
    { false, act = 'fav', cl = -2 },
    { {'Вернуть долг','Pay back the debt'}, pay = 'pal', act = 'paid', cl = 8, x = {'Вы вернули до срока. Вас осмотрели: не заболели ли.','You paid early. You were looked over in case you were ill.'} } },
  { doc = { {'Попросить полечить','Ask to be treated'}, {'Слушали сердце, стучали по колену, ругали за всё сразу. Здоровья прибавилось.','Your heart was listened to, your knee was tapped, and you were scolded for everything at once. Your health is better.'}, {'Вы здоровы, и вас выгнали из кабинета.','You are well, and were shown out of the surgery.'} },
    bar = { {'Попросить помочь с судом','Ask for help with a trial'}, {'В деле нашли три ошибки и одну любовную записку прокурора. Срок и штраф стали меньше.','Three mistakes were found in the papers, and one love letter of the prosecutor\'s. The term and the fine are smaller.'}, {'Суда у вас нет, и слава богу.','You have no trial, thank heaven.'}, {'По этому делу уже сделано всё, что можно.','All that can be done in this case has been done.'} },
    sea = { {'Попросить привезти диковину на продажу','Ask for a curiosity to sell'}, {'Привезли попугая, который ругается на трёх языках. Купил священник, выручка {s}.','You got a parrot that swears in three languages. A priest bought it for {s}.'} },
    stage = { {'Попросить упомянуть вас со сцены','Ask to be mentioned from the stage'}, {'Гамлет поблагодарил вас перед смертью. Зал обернулся. Известность выросла.','Hamlet thanked you before dying. The house turned round. Your fame has grown.'}, {'Вас и так знают, а зрители просят тишины.','You are known already, and the audience asks for quiet.'} } },
  { mood = { {'в могиле','in the grave'}, {'остался на мосту','stayed on the bridge'}, {'теперь родня','a relative now'}, {'теперь друг','a friend now'}, {'в тюрьме','in prison'},
      {'притих','lying low'}, {'ненавидит','hates you'}, {'не простил','has not forgiven'}, {'косится','looks askance'}, {'почти остыл','has almost cooled'},
      {'светлая память','in loving memory'}, {'потерялись','out of touch'}, {'как родня','like family'}, {'близкий друг','a close friend'}, {'хороший друг','a good friend'}, {'отдаляется','drifting away'} },
    odds = { {'наверняка','for sure'}, {'почти наверняка','almost certain'}, {'скорее да','likely'}, {'как повезёт','a toss-up'}, {'вряд ли','unlikely'}, {'почти без шансов','next to no chance'} } },
  { law = ' police court ', trade = ' shop market store factory ', power = ' townhall post ', street = ' tavern inn market ',
    doc = ' clinic hospital pharmacy ', bar = ' court townhall ', sea = ' port fishery station ', stage = ' theatre cinema club ' },
})
-- The deck: 1 callings, 2 causes of a feud, 3-27 the enemy's pages (fo_post till cards court shop love news rumor boss
-- search fine price master owner permit vote audit night burn down peace kin ally end dead), 28 the hero's moves against
-- the enemy, 29-44 the friend's pages (pl_rain dog tick show love god jail poor ill foe mine far bench last dead son),
-- 45 deeds with the friend, 46 favours by calling, 47 words of the two pages, 48 where a calling works
-- the scenes and the number of their answers
-- ---------------------------------------------------------------- state and people
local function ties()
  local st = S.st
  local t = st.ties
  if not t then t = { d0 = st.hero.day0, en = st.day + 90 + rnd(160), fn = st.day + 20 + rnd(70) }; st.ties = t end
  return t
end
local function tied(k) for _, p in ipairs(hero().pp) do if p.lt == k then return p end end end
local function alive(x) return x and not x.st and x end
local function ageOf(x) return S.year() - x.by end
local function title(x) return D:get(1)[x.p or x.k][x.r] end
local function tell(pair, p, x) local a, b = P.pairs(p); S.Press.note('life', pair, 0, a, b, x) end
local function note(x, pair) local hs = x.hist; hs[#hs + 1] = { S.year(), pair[1], pair[2] }; if #hs > 6 then table.remove(hs, 1) end end
-- a plot of a town by its kinds (' a b '), 'home' or 'work', chosen at random among those that stand
local function spot(t, want)
  local r, n, pick = rnd(100000), 0, 0
  for i = 1, #t.plots do
    if Town.isOpen(t, i) then
      local k, p = Town.at(t, i)
      if want == 'home' and k.cap > 0 and Town.numOf(p) > 0 or want == 'work' and k.jobs > 0 or want:find(' ' .. k.id .. ' ', 1, true) then
        n = n + 1
        if S.hash(r, n) % n == 0 then pick = i end
      end
    end
  end
  return pick
end
local function job(p, call) local w = spot(S.st.towns[p.town], D:get(48)[call] or 'work'); if w > 0 then p.work = w end end
-- a person of this town, made of a page's arguments (f, n, s, age)
local function mk(a, rel, lt, call)
  local t = Hero.town()
  local p = { f = a.f, n = a.n, s = a.s, age = a.age or 30, town = t.id, rel = rel, met = day(), last = day(), lent = 0, home = spot(t, 'home'), work = spot(t, 'work'), lt = lt }
  job(p, call)
  return P.add(p,true)
end
local function drop(p) local pp = hero().pp; for i = #pp, 1, -1 do if pp[i] == p then table.remove(pp, i) end end end
-- the hero's business in this town: a building of his that is not a home
local function biz()
  local t = Hero.town()
  for i = 1, #t.plots do
    local p = t.plots[i]
    if p >> 16 & 3 == 2 and p & 63 > 0 and K.list[p & 63].cap == 0 then return i, K.list[p & 63] end
  end
end
local function ownHome() local h = hero(); return h.home and h.home.own and h.home.town == h.town and h.home.plot end
local function boss()
  local j = hero().job
  if not j then return end
  local t = S.st.towns[j.town]
  return { t.id, Town.at(t, j.plot).pub and 'gov' or 'biz' }, Hero.pay(t, j.tier, j.plot)
end
local function bite(pct, low) return max(low, min(hero().cash // RATE * pct // 100, 50000)) * RATE end

-- ---------------------------------------------------------------- words
-- Russian forms of a first name: "у Глеба", "обнять Клару"
local function cases(n, fem)
  if not S.ru then return n, n end
  local s = n:match('^(.*)а$')
  -- after г к х ж ш ч щ the ending is и (letters are two bytes, and a first byte never stands second)
  if s then return s .. (('гкхжшчщ'):find(s:sub(-2), 1, true) and 'и' or 'ы'), s .. 'у' end
  s = n:match('^(.*)я$')
  if s then return s .. 'и', s .. 'ю' end
  if n == 'Пётр' then return 'Петра', 'Петра' end
  if fem then return n, n end
  s = n:match('^(.*)й$') or n:match('^(.*)ь$')
  if s then return s .. 'я', s .. 'я' end
  return n .. 'а', n .. 'а'
end
-- {n} the name, {g} {v} the first name in two Russian cases, {m} what the page is about, {s} the sum, {k} a number,
-- {he|she} by the person, <he|she> by the hero, $N a sum of the old game
local function say(v, a, s, k)
  local str = T(v)
  if str:find('{', 1, true) then
    local name = P.name(a)
    local g, acc = cases(name:match('^%S+'), a.f)
    local m = a.m
    m = type(m) == 'number' and S.money(m) or T(m) or ''
    str = str:gsub('{(%a)}', { n = name, g = g, v = acc, m = m, s = S.money(s or 0), k = tostring(k or 0) }):gsub('{([^{}|]*)|([^{}|]*)}', a.f and '%2' or '%1')
  end
  return S.Story.sums((str:gsub('<([^<>|]*)|([^<>|]*)>', hero().sex == 2 and '%2' or '%1')))
end
local function odds(q, e)
  local n = q[1] + ((q[2] or 0) > 0 and (Hero.q(q[2]) + 5) * q[3] or 0) + ((q[4] or 0) > 0 and (Hero.q(q[4]) + 5) * q[5] or 0)
  if e then n = n - ((q[6] or 0) > 0 and e.h // q[6] or 0) + ((q[7] or 0) > 0 and e.d // q[7] or 0) - (q[8] or 0) * e.r end
  return clamp(n, 5, 92)
end

-- ---------------------------------------------------------------- what an answer does
local function acct(name, a)
  local h = hero()
  return name == 'world' and 'world' or name == 'boss' and boss() or { name == 'pal' and a.c or h.town, name == 'pal' and 'folk' or name == 'boss' and 'biz' or name }
end
-- money to the hero, from the people of a town while they have it, from the rest of the country after that
local function give(acc, n)
  if acc ~= 'world' and S.st.towns[acc[1]][acc[2]] < n then if acc[2] == 'folk' then acc = 'world' else n = max(0, S.st.towns[acc[1]][acc[2]]) end end
  if n > 0 then S.pay(acc, 'hero', n, 'tie') end
  return n
end
local function sumOf(o, a)
  if o.n then return o.n * RATE end
  if o.b then return bite(o.b[1], o.b[2]) end
  if o.wk then local _, pay = boss(); return (pay or 400) * o.wk // 100 end
  return (a.v or 0) * (o.k or 100) // 100
end
local function short(n) return S.F(L('Не хватает денег: нужно {1}.', 'Not enough money: {1} needed.'), S.money(n)) end
-- fame goes through S.Self.fame (42_self): a good name grows as the town lets it
local function fame(n) S.Self.fame(hero().town, n) end
local function hate(e, n) e.h = clamp(e.h + n, 0, 100); return n < 0 and L('Вражда остывает.', 'The feud is cooling.') or L('Вражда крепнет.', 'The feud grows.') end
-- the closer two people are, the slower they grow closer still
local function near(p, n)
  p.rel = clamp(p.rel + (n > 0 and p.rel > 60 and max(1, n * (105 - p.rel) // 45) or n), 0, 100)
  if n > 0 then p.last = day() end
  return n >= 8 and L('Дружба крепче.', 'The friendship is stronger.') or n <= -8 and L('Между вами холодок.', 'There is a chill between you.') or nil
end
local bind, peace, endE, endF
-- o: an answer (data); a: the page's arguments; fo: the feud is spoken of. Answers the words, or false
local function apply(o, a, fo)
  local h, t, st = hero(), ties(), S.st
  local e, f, m, c, w = alive(t.e), t.f, st.mon, st.civ, o.w
  local s = sumOf(o, a)
  if o.pay and h.cash < s then S.note(short(s)); return false end
  local x = (not o.q or rnd(100) <= odds(o.q, e)) and (not o.ch or rnd(100) <= o.ch) and (not o.dn or e and e.d >= o.dn)
    and (not w or w == 'dirty' and (h.traits and h.traits.record and rnd(3) == 1 or st.law and st.law.cs[1])
      or w == 'sound' and biz() and Town.condOf(Hero.town().plots[biz()]) >= 7
      or w == 'took' and (m and (m.took or 0) > 0 or c and c.of and (c.of.took or 0) > 0) or w == 'afford' and h.cash >= s) and o or o.no or {}
  if x ~= o then s = sumOf(x, a) end
  local out, k, p, j = {}, nil, a.lt and tied(a.lt), h.job
  local function add(v) if v then out[#out + 1] = v end end
  if x.act then
    local r, why = Ties.act(x.act, x, a, s, e, f, p)
    if r == false then S.note(why); return false end
    if math.type(r) == 'integer' then s = r else add(r) end
  end
  if x.pay then S.pay('hero', acct(x.pay, a), s, 'tie') end
  if x.lose then s = min(s, h.cash); if s > 0 then S.pay('hero', acct(x.lose, a), s, 'tie') end end
  if x.get then s = give(acct(x.get, a), s) end
  -- what is common goes through the one applier of 42_self (the money of a tie is paid above, by its own accounts)
  S.Self.apply(x, { as = { hp = 'health', st = 'stress', en = 'energy', cash = '_', case = '_', raise = '_', cond = '_', trust = '_', stats = '_' }, floor = 8 })
  if x.cut and j then local _, pay = boss(); j.plus = (j.plus or 0) - pay * x.cut // 100 end
  if x.deal and biz() then t.deal = { h.town, x.deal[1], day() + x.deal[2] * 7 } end
  local i = x.burn and (biz() or ownHome())
  if i then local tw = Hero.town(); tw.plots[i] = Town.setCond(tw.plots[i], max(1, Town.condOf(tw.plots[i]) - 3)); Town.touch(tw) end
  i = x.case
  if i then S.Law.open(h.town, i[1], i[2] * RATE, i[3], i[4]) end
  i = x.hurt
  if i then S.Body.hurt(i[1] == 'any' and ({ 'ribs', 'arm', 'head' })[rnd(3)] or i[1], i[2]) end
  if x.votes and c and c.camp then c.camp.pts = c.camp.pts + x.votes end
  c = c and c.of
  if c then c.appr = clamp(c.appr + (x.appr or 0), 0, 100) end
  c = m and (m.took or 0) > 0 and m or c
  if x.susp and c then c.susp = min(100, (c.susp or 0) + x.susp) end
  i = x.kid and st.fam and st.fam.kids[a.k or 1]
  if i then i.bond = clamp((i.bond or 50) + x.kid, 0, 100) end
  for _, q in ipairs(x.mate and h.pp or {}) do if q.mate then q.love = clamp((q.love or 50) + x.mate, 0, 100) end end
  if x.jail and h.jail then h.jail.left = max(2, h.jail.left * (100 - x.jail) // 100) end
  if e and x.dirt then k = x.dirt + (x.dr and rnd(x.dr) or 0); e.d = clamp(e.d + k, 0, 100) end
  if e and x.rank then e.r = clamp(e.r + x.rank, 1, 4) end
  if x.up and f and f.r < 4 then f.r = f.r + 1; a.m = title(f); note(f, a.m) end
  if x.later then t.fn = day() + x.later + rnd(200) end
  if x.wait then t.en = day() + x.wait + rnd(150) end
  -- the words: what was said, then what came of it
  local v = x.xs and x.xs[rnd(#x.xs)] or x.x
  if v then table.insert(out, 1, say(v, a, s, k)) end
  add(x.make and bind('e', a, x.make))
  add(x.met and bind('f', a, x.met))
  if x.pal then
    t.en = day() + 300 + rnd(200)
    local q=mk(a,35)
    if q then add(S.F(L('{1} теперь в ваших знакомых.', '{1} is now among your contacts.'),P.name(q))) end
  end
  v = x.hate and e and hate(e, x.hate)
  add(fo and v)
  add(x.cl and p and a.lt == 'f' and near(p, x.cl))
  return out[1] and table.concat(out, ' ') or L('Так и сделали.', 'So it was done.')
end

-- ---------------------------------------------------------------- the beginnings and the ends
local function argsOf(x, p) return { f = x.f, n = x.n, s = x.s, age = ageOf(x), c = p and p.town or hero().town, lt = x.p and 'e' or 'f' } end
-- the person of a page becomes the enemy (k 'e'; m: { feud, why, a calling, or another }) or the friend (k 'f'; m: closeness)
function bind(k, a, m, rank)
  local t, old, foe, d = ties(), tied(k), k == 'e', day()
  if old then old.lt = nil end
  local age = foe and a.lt == 'f' and clamp(Hero.age() - 4 + rnd(9), 17, 60) or a.age
  local call = foe and m[2 + rnd(#m - 2)] or ({ 'doc', 'bar', 'sea', 'stage' })[rnd(4)]
  local x = { f = a.f, n = a.n, s = a.s, by = S.year() - age, r = rank or 1, b = d, hist = {}, used = {} }
  t[k] = x
  if foe then x.p, x.h, x.d, x.why, x.nx = call, m[1], 0, m[2], d + 150 + rnd(120)
  else x.k, t.fn = call, d + 170 + rnd(150); note(x, {'Познакомились', 'You met'}) end
  local p = mk({ f = a.f, n = a.n, s = a.s, age = age }, foe and 15 or m, k, call)
  a.lt, a.c = k, p.town
  tell(foe and {'Нажит враг: {1} {2}.', 'An enemy made: {1} {2}.'} or {'Появился друг: {1} {2}.', 'A friend was made: {1} {2}.'}, p)
  return foe and L('У вас появился враг. Он растёт вместе с вами: «Дела», «Враг».', 'You have made an enemy who will grow along with you: Affairs, Enemy.')
    or L('Теперь у вас есть друг: «Дела», «Друг».', 'You have a friend now: Affairs, Friend.')
end
function peace(kin, p)
  local t = ties()
  local e = t.e
  e.h = 0; endE(kin and 'kin' or 'peace'); t.ea = day() + 200
  Hero.fx({ mood = 20 })
  if p then
    p.rel, p.last = max(p.rel, 50), day()
    tell(kin and {'Враг стал роднёй: {1} {2}.', 'An enemy became a relative: {1} {2}.'} or {'Помирились после долгой вражды: {1} {2}.', 'Reconciled after a long feud: {1} {2}.'}, p)
  end
  return L('Вражда кончилась. Теперь у вас есть должник и собеседник.', 'The feud is over. Now you have someone who owes you and someone to talk to.')
end
function endE(st)
  local t = ties()
  t.e.st, t.en = st, day() + 1500 + rnd(1200)
  if st == 'dead' or st == 'shot' then t.e.over = S.year(); local p = tied('e'); if p then drop(p) end end
end
function endF()
  local t = ties()
  local f, p = t.f, tied('f')
  f.st, f.over, t.fn = 'dead', S.year(), day() + 1100 + rnd(700)
  note(f, {'Прощание', 'Farewell'})
  if p then tell({'Умер лучший друг: {1} {2}.', 'The best friend has died: {1} {2}.'}, p); drop(p) end
end
-- the deeds an answer may name; answers words, a sum (the {s} of the page), or false and why not
function Ties.act(act, x, a, s, e, f, p)
  local h, t = hero(), ties()
  local d, cs = day(), S.st.law and S.st.law.cs[1]
  if act == 'nephew' then a.f, a.n, a.s, a.age, a.lt = false, rnd(12), a.s % 16 + 1, clamp(Hero.age() - 2 + rnd(6), 18, 50), nil
  elseif act == 'peace' or act == 'kin' then return e and peace(act == 'kin', p) or nil
  elseif act == 'ally' then
    local x0 = t.e
    if x0.p == 'law' and cs then cs.days, cs.fine = max(3, cs.days // 2), cs.fine // 2; return T(x.t1) end
    if x0.p == 'trade' and biz() then t.deal = { h.town, 130, d + 84 }; return T(x.t2) end
    if x0.p == 'power' then fame(14); h.hasRec = true; return T(x.t3) end
    return say(x.t4, a, give(acct('folk', a), (15 * x0.r + rnd(20)) * RATE))
  elseif act == 'shoot' and e then
    if rnd(100) <= clamp(odds({ 30, 3, 3, 6, 3 }), 20, 80) then
      if p then tell({'Мост в тумане. Обратно вернулся один человек: вы. {1} {2}.', 'A bridge in the fog. Only one came back: you. {1} {2}.'}, p) end
      endE('shot')
      if rnd(100) <= 45 then S.Law.open(h.town, 'murder', 300 * RATE, 90, 14); return T(x.t1) end
      return T(x.t2)
    end
    if rnd(100) <= 35 then S.Body.kill('luck', x.t3); return L('Выстрел был один.', 'There was one shot.') end
    S.Body.hurt('ribs', x.t5)
    return T(x.t4) .. ' ' .. hate(e, -60)
  elseif (act == 'jail4' or act == 'jail3') and e then
    local four = act == 'jail4'
    e.d, e.r, e.away = 0, four and 1 or max(1, e.r - 2), d + (four and 1344 or 1008)
    if p then tell(four and {'Старый враг сел на четыре года: {1} {2}.', 'The old enemy got four years: {1} {2}.'} or {'Враг осуждён на три года: {1} {2}.', 'The enemy got three years: {1} {2}.'}, p); p.work = 0 end
  elseif act == 'quiet' and e then e.quiet = d + 672
  elseif act == 'heir' then t.eh = { t.e.p, d + 500 + rnd(900), t.e.s }
  elseif act == 'me' then f.me, f.md = (f.me or 0) + s, d + 540
  elseif act == 'paid' then f.me, f.md = nil, nil
  elseif act == 'year' then f.md = d + 336
  elseif act == 'back' or act == 'come' then
    f.st, f.did, t.fn = nil, nil, d + 120
    if p then
      p.rel = act == 'come' and 58 or 40
      if act == 'come' then p.town, p.home = h.town, spot(Hero.town(), 'home'); job(p, f.k) end
    end
  elseif act == 'gone' then endF()
  elseif act == 'near' then mk(a, 60)
  elseif act == 'loan' then
    if f.me then return false, L('Прошлый долг ещё в тетради.', 'The last debt is still in the notebook.') end
    if p.rel < 30 then return false, L('Для такой просьбы вы слишком давно не виделись.', 'You are not close enough for such a request.') end
    local n = give(acct('pal', a), ({ 40, 120, 350, 900 })[f.r] * RATE)
    f.me, f.md = n, d + 336
    return n
  elseif act == 'fav' then
    if p.rel < 40 then return false, L('О таком просят близкого друга.', 'One asks this of a close friend.') end
    if d - (f.fav or -999) < 180 then return false, L('Недавно уже просили. Дружба не лавка.', 'You asked not long ago. A friendship is not a shop.') end
    local fv, r, k = D:get(46)[f.k], f.r, f.k
    local fm = h.fame and h.fame[h.town] or 0
    local no = k == 'doc' and h.health >= 90 and 3 or k == 'bar' and (not cs and 3 or cs.helped and 4) or k == 'stage' and fm >= 75 and 3
    if no then return false, T(fv[no]) end
    f.fav = d
    if k == 'doc' then Hero.fx({ health = 8 + r * 5 }); if r >= 3 then h.inj = nil end
    elseif k == 'bar' then cs.helped, cs.fine, cs.days = 1, cs.fine * (9 - r) // 10, max(1, cs.days * (9 - r) // 10)
    elseif k == 'sea' then return say(fv[2], a, give(acct('folk', a), 12 * r * r * (50 + rnd(100) * 10 // 7) // 100 * RATE))
    else fame(2 + r * 2) end
    return T(fv[2])
  end
end

-- ---------------------------------------------------------------- the pages
local function page(a) return D:get(a.key) end
-- a page of the deck: its title, its text, the person, two or three answers
local o, fo = {}, nil
for i = 1, 3 do
  o[i] = { function(a)
      -- an answer that can end in court (a case on failure, the shot on the bridge) says so in words
      local q = page(a).o[i]
      local s = say(q[1], a)
      if (q.act == 'shoot' or q.case or type(q.no) == 'table' and q.no.case) and not s:find(L('суд', 'court'), 1, true) then s = s .. L(' (риск суда)', ' (risk of court)') end
      return s
    end,
    function(a) fo = a.key < 28; local r = apply(page(a).o[i], a, fo); local x = r and ties()[fo and 'e' or 'f']; if x and x.hist then x.last = a.key end; return r end,
    can = function(a) local q = page(a).o[i]; local s = q.pay and sumOf(q, a); if s and hero().cash < s then return short(s) end end }
end
local def = { t = function(a) return T(page(a).t) end, x = function(a) return say(page(a).x, a) end, o = o,
  who = function(a) local p = a.lt and tied(a.lt); return p and p.n == a.n and p.s == a.s and p or a end }
Scene.def('tie3', def)
Scene.def('tie2', setmetatable({ o = { o[1], o[2] } }, { __index = def }))
-- a page of the deck by its number (see above) into the queue; a: f n s age c, lt m v k when known
local function push(key, a) a.key = key; return Scene.push('tie' .. #D:get(key).o, a) end
Ties.push = push

-- ---------------------------------------------------------------- time
-- puts a page n times into the draw, unless it came last or top times already
local function add(can, x, id, n, top) if id ~= x.last and (x.used[id] or 0) < top then for _ = 1, n do can[#can + 1] = id end end end
-- what the enemy may do next; nobody plays the same trick more than three times
local function optionsE(e, h)
  local can, i, k = {}, biz()
  add(can, e, 10, 1, 3)
  if h.mayor then add(can, e, 19, 3, 3) elseif h.job then add(can, e, 11, 1, 3) end
  local home = i or ownHome()
  if e.p == 'law' then add(can, e, 13, 2, 3); if e.r >= 2 then add(can, e, 12, 3, 3) end
  elseif e.p == 'trade' then if i then if k.cat == 'trade' then add(can, e, 14, 3, 3) end; add(can, e, 15, 2, 3) elseif h.job and not h.mayor and e.r >= 3 then add(can, e, 16, 3, 3) end
  elseif e.p == 'power' then if home then add(can, e, 17, 3, 3) end
  else add(can, e, 20, 3, 3); if home and e.h >= 55 then add(can, e, 21, 2, 3) end end
  return can
end
local function weekE(t, h)
  local e, p, d = t.e, tied('e'), day()
  if t.eh and d >= t.eh[2] and not alive(e) then
    local x = t.eh
    local a = { f = false, n = rnd(12), s = x[3], age = 26, c = h.town }
    t.eh = nil
    bind('e', a, { 45, 'blood', x[1] }, 2)
    a.m = title(t.e)
    return push(9, a)
  end
  if not alive(e) then
    if e and e.st ~= 'dead' and e.st ~= 'shot' and p and d >= (t.ea or 0) and rnd(4) == 1 then t.ea = d + 700 + rnd(500); return push(25, argsOf(e, p)) end
    local age = Hero.age()
    if d < t.en or age < 18 or age >= 68 then return end
    -- a first clash, fitting the life the hero leads
    local can = { 4, 5, 6 }
    if h.job and (h.job.wn or 0) >= 6 then can[4], can[5] = 3, 3 end
    if biz() then can[#can + 1] = 7; can[#can + 1] = 7 end
    for _, q in ipairs(h.pp) do if q.mate then can[#can + 1] = 8 end end
    if push(S.Self.choose(can, 'clash'), { f = rnd(3) == 1, n = rnd(12), s = rnd(16), age = clamp(age - 4 + rnd(9), 17, 60), c = h.town }) then t.en = d + 260 + rnd(200) end
    return
  end
  -- lost among too many acquaintances: the enemy does not forget
  if not p then p = mk(e, 15, 'e', e.p); p.age = ageOf(e) end
  if (e.away or 0) > d or (e.quiet or 0) > d then return end
  local a = argsOf(e, p)
  local cp = S.st.civ and S.st.civ.camp
  if cp and cp.c == h.town and e.p == 'power' and e.voted ~= cp.day then e.voted = cp.day; return push(18, a) end
  if e.news then e.news = nil; a.m = title(e); return push(9, a) end
  if d < e.nx or W.natOf(S.st.towns[p.town]) ~= W.natOf(Hero.town()) then return end
  e.nx = d + 280 + rnd(220) - e.h
  local fam = S.st.fam
  for i, kd in ipairs(fam and not e.kin and fam.kids or {}) do
    if S.Family.kidAge(kd) >= 19 and not kd.away and rnd(3) == 1 then e.kin = 1; a.m, a.k = (P.pairs({ f = kd.f, n = kd.n, s = 1 })), i; return push(24, a) end
  end
  if e.h <= 18 then return push(23, a) end
  if e.r == 4 and e.h >= 60 and d - e.b >= 4000 and not e.fin then e.fin = 1; e.used = {}; return push(26, a) end
  if e.weak then e.weak = nil; a.v = bite(8, 12); a.m = a.v; return push(22, a) end
  local can = optionsE(e, h)
  if not can[1] then e.used = {}; e.nx = d + 700 + rnd(400); return push(e.h >= 50 and 26 or 23, a) end
  local k = S.Self.choose(can, 'en')   -- what the enemy does follows what the hero is open to (42_self)
  e.used[k] = (e.used[k] or 0) + 1
  note(e, D:get(k).t)
  a.v = (k == 13 or k == 17) and bite(3, 8) or k == 15 and bite(5, 20) or nil
  a.m = a.v
  return push(k, a)
end
local function weekF(t, h)
  local f, p, d = t.f, tied('f'), day()
  if t.fl then local a = t.fl; t.fl = nil; return push(44, a) end
  if f and not f.st and not p then endF() end
  if not f or f.st == 'dead' then
    local age = Hero.age()
    if d >= t.fn and age >= 17 and age < (f and 45 or 62) and push(({ 29, 30, 31 })[rnd(3)], { f = rnd(2) == 1, n = rnd(12), s = rnd(16), age = clamp(age - 3 + rnd(5), 16, 70), c = h.town }) then t.fn = d + 200 end
    return
  end
  if not p then return end
  f.cl = p.rel
  local a, key = argsOf(f, p), nil
  if f.st then
    if d >= t.fn and (f.far or 0) < 3 then f.far, t.fn, a.v, a.m = (f.far or 0) + 1, d + 1500, 20 * RATE, 20 * RATE; return push(40, a) end
    return
  end
  -- help comes when it is needed, not when it is due
  if p.rel >= 35 and d - (f.aid or -999) > 420 then
    if h.cash < 8 * RATE and not f.me then key = 36; a.v = (10 + 10 * f.r) * RATE; a.m = a.v
    elseif h.health < 35 and p.town == h.town then key = 37 end
    if key then f.aid = d; note(f, D:get(key).t); return push(key, a) end
  end
  if f.me and d >= (f.md or 0) then f.md, a.v, a.m = d + 200, f.me, f.me; return push(39, a) end
  if d < t.fn or p.town ~= h.town then return end
  f.told = (f.told or 0) + 1
  t.fn = d + 200 + rnd(240) + min(f.told, 18) * 24
  -- what the friend comes with; every page at most twice in a life
  local can = {}
  if f.r < 4 then add(can, f, 32, 3, 2) end
  for _, q in ipairs(h.pp) do if (q.mate or 0) >= 2 and d - f.b > 1400 then add(can, f, 33, 1, 1) end end
  for i, kd in ipairs(S.st.fam and S.st.fam.kids or {}) do if S.Family.kidAge(kd) < 12 then add(can, f, 34, 4, 1); a.k = a.k or i end end
  if alive(t.e) and t.e.h >= 30 then add(can, f, 38, 3, 1) end
  if Hero.age() >= 58 then add(can, f, 41, 4, 2) end
  key = can[1] and can[rnd(#can)]
  if key and push(key, a) then f.used[key] = (f.used[key] or 0) + 1; note(f, D:get(key).t) end
end
S.on('week', function()
  local st = S.st
  local h = st and st.hero
  if not h or h.dead or h.army or st.way or Scene.waiting() > 0 then return end
  local t = ties()
  t.pf, t.pn, t.pm = h.sex == 2, h.n, h.name
  local f, p = alive(t.f), tied('f')
  if not h.jail then if not weekE(t, h) then weekF(t, h) end
  elseif f and p and p.rel >= 25 and (f.jail or -999) < st.day - 300 and rnd(3) == 1 then f.jail = st.day; note(f, D:get(35).t); push(35, argsOf(f, p)) end
end)
-- the years: both grow old, climb or fall, and die
S.on('year', function()
  local st = S.st
  local h, t = st.hero, st.ties
  if not h or h.dead or not t then return end
  for _, k in ipairs{ 'e', 'f' } do
    local x, p = t[k], tied(k)
    if x and x.st ~= 'dead' and x.st ~= 'shot' then
      local a, foe = ageOf(x), k == 'e'
      if p then p.age = a end
      local args = argsOf(x, p)
      -- the yearly count of 55_people may have taken the person already
      if not p and (foe or not x.st) or a > 57 and rnd(1000) <= (a - 56) * (foe and 13 or 11) then
        if foe then
          local feud = not x.st
          if p then tell({'Умер старый враг: {1} {2}.', 'The old enemy has died: {1} {2}.'}, p) end
          endE('dead')
          if feud then args.m = title(x); push(27, args) end
        elseif not x.st and p and p.town == h.town and p.rel >= 45 and not h.jail and push(42, args) then
        else
          local was = x.st
          endF()
          if not was then push(43, args) end
        end
      elseif not x.st and (x.away or 0) <= st.day then
        if x.r < 4 and rnd(100) <= (foe and 30 or 16) then
          x.r = x.r + 1
          if foe and x.r > (x.top or 1) then x.top, x.news = x.r, 1 end
          note(x, title(x))
          if p then job(p, x.p or x.k); tell({'{1} {2}: теперь {3}.', '{1} {2}: now {3}.'}, p, title(x)) end
        elseif x.r > 1 and rnd(100) <= (foe and 12 or 7) then x.r = x.r - 1; if foe then x.weak = 1 else note(x, {'Чёрная полоса', 'A bad patch'}) end end
        if foe then x.h = max(0, x.h - 1)
        elseif p then
          -- a friendship lives while somebody feeds it
          if p.rel > 12 and p.rel < 28 then tell({'{1} {2} пишет всё реже. Самое время объявиться.', '{1} {2} writes less and less. High time to turn up.'}, p) end
          if p.rel <= 12 then
            x.st, t.fn = 'lost', st.day + 1000 + rnd(1200)
            note(x, {'Разошлись', 'You drifted apart'})
            tell({'{1} {2} больше не пишет. Никто не ссорился, просто так вышло.', '{1} {2} does not write any more. Nobody quarrelled, it just happened.'}, p)
          end
        end
      end
    end
  end
end)
-- an heir takes over: a close friend of the parent comes one day with an envelope; the rest begins anew
S.on('begin', function()
  local st = S.st
  local t, h = st and st.ties, st and st.hero
  if not t or not h or t.d0 == h.day0 then return end
  local f, fp, ep = alive(t.f), tied('f'), tied('e')
  if fp then fp.lt = nil end
  if ep then ep.lt = nil end
  if f and (f.cl or 0) >= 35 then t.fl = { f = f.f, n = f.n, s = f.s, age = ageOf(f), c = h.town, m = t.pm and t.pm:match('^%S+') or (P.pairs({ f = t.pf, n = t.pn or 1, s = 1 })), v = bite(5, 60) } end
  t.d0, t.f, t.e, t.eh, t.fn, t.en = h.day0, nil, nil, nil, st.day + 120 + rnd(200), st.day + 200 + rnd(300)
end)

-- ---------------------------------------------------------------- the world remembers them
-- a business: the enemy, or an old enemy turned friend, moves its sales for some weeks
local yield0 = Town.yield
function Town.yield(t, i)
  local y = yield0(t, i)
  local st = S.st
  local d = st and st.ties and st.ties.deal
  if d and y > 0 and d[1] == t.id and st.day < d[3] and t.plots[i] >> 16 & 3 == 2 and K.list[t.plots[i] & 63].cap == 0 then y = y * d[2] // 100 end
  return y
end
-- a judge who remembers you, a friend at the bar: a case is heard more harshly or more kindly, once
local open0 = S.Law.open
function S.Law.open(...)
  local lc = open0(...)
  local t = S.st.ties
  local e, f = t and alive(t.e), t and alive(t.f)
  local ep, fp = e and tied('e'), f and tied('f')
  local n = (ep and e.p == 'law' and e.r >= 3 and 125 or 100) * (fp and f.k == 'bar' and f.r >= 2 and fp.rel >= 35 and 96 - f.r * 3 or 100) // 100
  if n ~= 100 and not lc.tie then
    lc.tie, lc.days, lc.fine = 1, lc.days * n // 100, lc.fine * n // 100
    tell(n > 100 and {'Дело попало к судье, который вас помнит: {1} {2}.', 'The case went to a judge who remembers you: {1} {2}.'} or {'Друг-адвокат взялся за ваше дело: {1} {2}.', 'A lawyer friend took up your case: {1} {2}.'}, n > 100 and ep or fp)
  end
  return lc
end

-- ---------------------------------------------------------------- the two pages
local function mood(x, p)
  local c, d = p and p.rel or 0, day()
  local h = x.h or 0
  return T(D:get(47).mood[x.p and (x.st == 'dead' and 1 or x.st == 'shot' and 2 or x.st == 'kin' and 3 or x.st and 4 or (x.away or 0) > d and 5 or (x.quiet or 0) > d and 6
    or h >= 75 and 7 or h >= 45 and 8 or h >= 20 and 9 or 10) or x.st == 'dead' and 11 or x.st and 12 or c >= 80 and 13 or c >= 55 and 14 or c >= 30 and 15 or 16])
end
-- a deed of the hero's: two hours, a sum, then the words of what came of it
local function deed(k, i, a, cost)
  local h, st = hero(), S.st
  local x = st.ties[k]
  local o = D:get(k == 'e' and 28 or 45)[i]
  if cost > 0 then S.pay('hero', { h.town, 'folk' }, cost, 'tie') end
  local r = apply(o, a, k == 'e')
  if not r then return end
  st.min, x.did = st.min + 120, st.day
  S.note(r)
  S.Press.note('life', k == 'e' and {'Враг: {1}.', 'Enemy: {1}.'} or {'Друг: {1}.', 'Friend: {1}.'}, 0, o[1] or D:get(46)[x.k][1])
  if h.dead then S.forget(); U.home('dead') end
end
-- the enemy ('e') or the friend ('f'): the face, the calling and the age, the mood, the last lines of the story, the deeds
local function page2(k)
  local foe, t, h, d = k == 'e', S.st.ties, hero(), day()
  local x = t and t[k]
  local b = { { 'h', foe and L('Враг', 'Enemy') or L('Друг', 'Friend') } }
  if not x then b[2] = { 't', foe and L('Врагов у вас пока нет.', 'You have no enemy yet.') or L('Друга у вас пока нет.', 'You have no friend yet.') }; return b end
  local p = tied(k)
  local q, a, c = p or argsOf(x), argsOf(x, p), nil
  b[2] = { 'img', 104, function(g, bx, by)
    S.Face.who(g, bx, by, 0.85, q)
    U.bold(bx + 104, by + 6, P.name(q), 20)
    U.text(bx + 104, by + 34, S.cap(T(title(x))) .. ', ' .. (x.over or S.year()) - x.by .. L(' л.', ' y'), 17)
    U.text(bx + 104, by + 58, mood(x, p), 16)
  end }
  if foe then
    if not x.st then b[3] = { 'bar', L('Вражда', 'Feud'), x.h }; b[4] = { 'bar', L('Компромат', 'Dirt'), x.d } end
    b[#b + 1] = { 't', say(D:get(2)[x.why], a) }
  elseif p then
    c = Town.name(S.st.towns[p.town])
    b[3] = { 's', L('Живёт: ', 'Lives in ') .. c .. (p.wed and L(' · семья с ', ' · married in ') .. p.wed or '') }
    b[4] = { 'bar', L('Дружба', 'Friendship'), p.rel }
  end
  for n = #x.hist, max(1, #x.hist - 2), -1 do local r = x.hist[n]; b[#b + 1] = { 's', r[1] .. '  ' .. L(r[2], r[3]) } end
  if x.st or not p then
    if not foe then b[#b + 1] = { 't', x.st == 'dead' and L('Друга нет. Истории остались, рассказывать их теперь вам.', 'Your friend is gone. The stories remain, and now you are the one to tell them.')
      or L('Вы давно не виделись. Может быть, ещё придёт открытка.', 'You have not met for a long time. Perhaps a postcard will come yet.') } end
    return b
  end
  if (x.away or 0) > d then b[#b + 1] = { 't', S.F(L('Враг за решёткой. Вернётся в {1} году или чуть позже.', 'Your enemy is behind bars and will be back in {1} or a bit later.'), S.year() + (x.away - d) // 336) }; return b end
  b[#b + 1] = { 's', foe and L('Ваш ход, один раз в четыре недели:', 'Your move, once in four weeks:') or x.me and L('Вы должны ', 'You owe ') .. S.money(x.me) or '' }
  local wait = (foe and 28 or 14) - d + (x.did or -99)
  local no = wait > 0 and S.F(L('Следующая встреча через дней: {1}.', 'The next meeting in days: {1}.'), wait)
    or h.jail and L('Отсюда можно только ждать свидания.', 'From here you can only wait for a visit.') or (h.army or S.st.way) and L('Это делается в городе.', 'This is done in a town.')
    or S.st.min + 120 > S.DAY and L('Сегодня уже не успеть.', 'Too late for that today.') or nil
  a.v = x.me
  for i, o in ipairs(D:get(foe and 28 or 45)) do
    if foe or i < 6 or x.me then
      local cost = foe and (o.cost and bite(2, 12) * x.r or 0) or sumOf(o, a)
      local n = o.q and odds(o.q, x) or 100
      local away = o.here and p.town ~= h.town and S.F(L('Для этого надо приехать: {1}.', 'You have to be there: {1}.'), c)
      b[#b + 1] = { 'b', T(o[1] or D:get(46)[x.k][1]), function() deed(k, i, a, foe and cost or 0) end,
        foe and (cost > 0 and S.money(cost) .. ' · ' or '') .. T(D:get(47).odds[n >= 100 and 1 or n >= 70 and 2 or n >= 50 and 3 or n >= 30 and 4 or n >= 15 and 5 or 6])
        or away and L('только при встрече', 'only in person') or i == 4 and L('даст ', 'can give ') .. S.money(({ 40, 120, 350, 900 })[x.r] * RATE) .. L(' на год', ' for a year')
        or o.pay and S.money(cost) or L('2 часа', '2 hours'),
        foe and x.d < (o.need or 0) and S.F(L('Нужно компромата: {1}.', 'Dirt needed: {1}.'), o.need) or away or no or (foe or o.pay) and cost > h.cash and short(cost) or nil }
    end
  end
  return b
end
scr.foe = function() return page2('e') end
scr.friend = function() return page2('f') end
U.dealsMore[#U.dealsMore + 1] = { {'Друг', 'Friend'}, 'friend', function() return S.st.ties and S.st.ties.f end }
U.dealsMore[#U.dealsMore + 1] = { {'Враг', 'Enemy'}, 'foe', function() return S.st.ties and S.st.ties.e end }
U.personMore[#U.personMore + 1] = function(b, p)
  local t = S.st.ties
  local x = p.lt and t and t[p.lt]
  if not x then return end
  b[#b + 1] = { 's', S.cap(T(title(x))) .. ' · ' .. mood(x, p) }
  b[#b + 1] = { 'b', p.lt == 'e' and L('Враг на всю жизнь', 'Enemy for life') or L('Друг на всю жизнь', 'Friend for life'), function() U.go(p.lt == 'e' and 'foe' or 'friend') end }
end

-- ---------------------------------------------------------------- for the last page of a life
-- the friend's and the enemy's words about the hero, both languages filled in: up to two pairs, or nil
function Ties.words()
  local st = S.st
  local t = st and st.ties
  if not t then return nil end
  local list, ru, f, e, fp, ep = {}, S.ru, alive(t.f), t.e, tied('f'), tied('e')
  local w = { f and fp and fp.rel >= 55 and {'Дольше всех у могилы стоял друг: {n}.', 'The last to leave the grave was a friend: {n}.'},
    e and ep and (e.st and {'{n} нёс гроб первым и сказал: «Столько лет мы ненавидели друг друга. Лучшие годы».', '{n} carried the coffin first and said: "So many years of hating each other. The best years."'}
      or {'{n} {пришёл|пришла} на похороны без шляпы и {сказал|сказала}: «Хороший был враг. Других таких не осталось».', '{n} came to the funeral hatless and said: "A good enemy. There are none like that left."'}) }
  for i = 1, 2 do
    if w[i] then
      local pair = {}
      -- one language only: reading the other would load its whole bank of texts
      pair[1] = say(w[i], i == 1 and fp or ep); pair[2] = pair[1]
      list[#list + 1] = pair
    end
  end
  return list[1] and list or nil
end
