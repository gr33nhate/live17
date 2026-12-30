-- The town and its power: the summary of a town, its districts, the town hall, elections, the hero as mayor, bribes
-- disasters, great works, and towns that change by themselves. Carried over from the old game
-- (02_civic, 08b_politics, 22_mayor, 24_power, 42_wards, 33_great, 36_alive, the flight of 53_purse) onto the new
-- rules: the treasury is the town's real `gov` account, every sum goes through S.pay, a fugitive is out of reach
-- only across the border of his country. The pages of scenes lie in the data section; one function reads them.
local S = Sim
local L, U, Town, Hero, W, K, Scene, P = S.L, S.U, S.Town, S.Hero, S.W, S.K, S.Scene, S.People
local scr, clamp, min, max = U.screens, S.clamp, math.min, math.max
local RATE = S.Story and S.Story.RATE or 40
local C = {}
S.Civic = C
-- the seats of power are never sold
local POWER = { townhall = true, court = true, police = true }
Hero.CAUSE.doom = {'стихийное бедствие','a disaster'}

-- ---------------------------------------------------------------- content
-- An option: { label, what it does, the text after, what it does when it fails, the text then }.
-- What it does: cash (old dollars), treas/kick (town sums), appr, susp, votes, fame, mood, energy, health, food, work,
-- dirt, honor, pay; e/c: strength and money it asks for; q = { quality, base }: a throw; w: a condition; act: see ACT
local SC = S.data({
  debate = { t = {'Дебаты', 'The debate'}, x = {'Зал полон, в первом ряду вязальщицы. Соперник улыбается и говорит: «А что вы, собственно, сделали для города?» Зал поворачивается к вам.', 'The hall is full, knitters in the front row. Your rival smiles: "And what exactly have you done for the town?" The hall turns to you.'}, o = {
    { {'Назвать цифры', 'Quote the figures'}, { q = { 4, 42 }, votes = 8, mood = -2 }, {'Вязальщицы отложили спицы.', 'The knitters put down their needles.'}, { votes = -3, mood = -2 }, {'На третьей цифре кто-то зевнул.', 'At the third figure somebody yawned.'} },
    { {'Пошутить', 'Make a joke'}, { q = { 5, 42 }, votes = 9 }, {'Смеялся даже соперник. Потом пожалел.', 'Even your rival laughed. Then regretted it.'}, { votes = -4 }, {'Шутку поняли буквально.', 'The joke was taken literally.'} },
    { {'Припомнить ему старое', 'Dig up his past'}, { votes = 4, fame = -3, mood = -4 }, {'Он припомнил вам в ответ. Зал остался доволен обоими.', 'He dug up yours in reply. The hall was pleased with both.'} },
    { {'Рассказать о войне', 'Speak of the war'}, { w = 'novet', votes = 11 }, {'Зал встал.', 'The hall stood up.'}, { votes = -6 }, {'Спросили, где вы служили. Вышло неловко.', 'They asked where you served. It was awkward.'} } } },
  m1 = { t = {'Конверт', 'An envelope'}, x = {'Подрядчик хвалит вид из окна и забывает на столе конверт. В нём {$15} и смета на мост, в которой мост стоит как два.', 'A contractor praises the view and forgets an envelope on the desk. Inside are {$15} and an estimate for a bridge priced as two.'}, o = {
    { {'Взять', 'Take it'}, { kick = 15, susp = 28, treas = -70 }, {'Мост построят. Один. Наверное.', 'The bridge will be built. One. Probably.'} },
    { {'Вернуть при свидетелях', 'Return it before witnesses'}, { appr = 7, mood = -2 }, {'Подрядчик сказал, что это были фотографии. Свидетели записали.', 'The contractor said it was photographs. The witnesses wrote that down.'} },
    { {'Отдать в казну', 'Hand it to the treasury'}, { treas = 15, appr = 3, susp = 4 }, {'Бухгалтер долго искал, как это назвать. Назвал «прочее».', 'The accountant searched for a name for it. He chose "other".'} } } },
  m2 = { t = {'Белые халаты', 'White coats'}, x = {'Медсёстры пришли под окна без крика, с термосами. Это хуже, чем крик. Просят прибавку и новый автоклав.', 'The nurses came to your windows without shouting, with thermos flasks. That is worse than shouting. They want a raise and a new steriliser.'}, o = {
    { {'Дать {$60} из казны', 'Give {$60} from the treasury'}, { treas = -60, appr = 8 }, {'Вам оставили термос. Чай был отличный.', 'They left you a flask. The tea was excellent.'} },
    { {'Пообещать к весне', 'Promise by spring'}, { appr = -3, mood = -2 }, {'Они записали ваше обещание. С датой.', 'They wrote your promise down. With the date.'} },
    { {'Уволить зачинщиц', 'Dismiss the leaders'}, { appr = -12, treas = 15 }, {'Через неделю в больнице некому было делать уколы.', 'A week later there was nobody to give injections.'} } } },
  m3 = { t = {'Чёрный снег', 'Black snow'}, x = {'Бельё у Заречья сохнет серым. Завод даёт треть налогов и половину дыма. Директор уже сидит в приёмной и смотрит на часы.', 'Laundry dries grey in the riverside quarter. The plant gives a third of the taxes and half of the smoke. Its director is already in the waiting room, looking at his watch.'}, o = {
    { {'Заставить ставить фильтры', 'Make them fit filters'}, { appr = 9, treas = -30 }, {'Снег побелел. Директор тоже.', 'The snow turned white. So did the director.'} },
    { {'Взять с завода {$80} в казну', 'Take {$80} for the treasury'}, { treas = 80, appr = -5 }, {'Теперь это называется «экологический сбор».', 'It is now called an "ecology fee".'} },
    { {'Купить всем мыло', 'Buy everyone soap'}, { treas = -12, appr = -1, mood = 4 }, {'Мыло кончилось быстрее, чем дым.', 'The soap ran out sooner than the smoke.'} } } },
  m4 = { t = {'Собачий вопрос', 'The dog question'}, x = {'Стая заняла рынок. Половина города требует её убрать, другая половина кормит и дала всем имена.', 'A pack has taken over the market. Half the town demands its removal, the other half feeds it and has named every dog.'}, o = {
    { {'Построить приют · {$40} казны', 'Build a shelter · {$40}'}, { treas = -40, appr = 6 }, {'Директором назначили женщину, которая помнит всех по именам.', 'The woman who knows them all by name was made director.'} },
    { {'Раздать по дворам', 'Give them to households'}, { appr = 4, energy = -8 }, {'Одну вы взяли себе. Временно. Она так не считает.', 'You took one yourself. Temporarily. She disagrees.'} },
    { {'Ничего не делать', 'Do nothing'}, { appr = -4 }, {'Вожак стаи теперь встречает вас у мэрии как равного.', 'The leader of the pack now greets you at the hall as an equal.'} } } },
  m5 = { t = {'Журналист', 'The journalist'}, x = {'Молодой репортёр спрашивает, сколько стоил новый фонтан и почему он похож на вашего тестя. Карандаш наготове.', 'A young reporter asks how much the new fountain cost and why it looks like your father-in-law. The pencil is ready.'}, o = {
    { {'Показать все счета', 'Show him all the bills'}, { w = 'susp', appr = 8 }, {'Статья вышла скучной и честной. Вам поверили.', 'The article was dull and honest. People believed you.'}, { appr = -10, susp = 12 }, {'Он нашёл в них лишнее.', 'He found something extra in them.'} },
    { {'Выгнать', 'Throw him out'}, { appr = -6, mood = -2 }, {'Назавтра фонтан был на первой полосе.', 'The next day the fountain was on the front page.'} },
    { {'Предложить ему должность', 'Offer him a post'}, { susp = 8, treas = -15 }, {'Он согласился. И стал писать заметно хуже.', 'He accepted. And began to write noticeably worse.'} } } },
  m6 = { t = {'Дом на снос', 'A house to be pulled down'}, x = {'Под новую улицу надо снести дом, где живёт старуха с геранью. Проект подписан, рабочие уже точат ломы.', 'A house where an old woman lives with her geraniums must go for a new street. The plan is signed, the men are sharpening their crowbars.'}, o = {
    { {'Провести улицу в обход', 'Bend the street around it'}, { treas = -35, appr = 8 }, {'Улица вышла кривая и самая красивая в городе.', 'The street came out crooked and the prettiest in town.'} },
    { {'Переселить её лучше, чем было', 'Move her somewhere better'}, { treas = -20, appr = 4 }, {'Герань ехала на переднем сиденье.', 'The geraniums rode in the front seat.'} },
    { {'Сносить', 'Pull it down'}, { appr = -10, treas = 20 }, {'Улица прямая. По ней почему-то ходят быстро.', 'The street is straight. For some reason people walk it fast.'} } } },
  m7 = { t = {'Столичный гость', 'A guest from the capital'}, x = {'Министр заедет на час. Говорят, он решает, кому дать денег. Ещё говорят, он любит рыбалку и не любит речи.', 'A minister is dropping in for an hour. They say he decides who gets money. They also say he loves fishing and hates speeches.'}, o = {
    { {'Повезти на реку', 'Take him fishing'}, { treas = 90, energy = -10, mood = 8 }, {'Он поймал ботинок и был счастлив. Деньги пришли в пятницу.', 'He caught a boot and was happy. The money came on Friday.'} },
    { {'Показать больницу и ямы', 'Show him the hospital and the potholes'}, { treas = 50, appr = 6 }, {'Он честно упал в яму. Это помогло.', 'He honestly fell into a pothole. It helped.'} },
    { {'Парад и речи', 'A parade and speeches'}, { treas = -20, appr = 2 }, {'Он спал с открытыми глазами. Видно, что опыт.', 'He slept with his eyes open. A man of experience.'} } } },
  -- petitions to a mayor: the money is his to take, the town's eyes are on him
  m8 = { t = {'Ночная торговля', 'Trade at night'}, x = {'Хозяин [1950:трактир|бар]а просит разрешить торговлю до утра. Под меню лежит {$25}. Соседи [1950:трактир|бар]а спят плохо и пишут хорошо.', 'The [1950:tavern|bar] keeper asks to trade till morning. Under the menu lies {$25}. His neighbours sleep badly and write well.'},
    o = { { {'Взять и разрешить', 'Take it and allow'}, { kick = 25, susp = 18, appr = -2 }, {'[1950:Трактир|Бар] гудит до рассвета. Соседи купили беруши и бумагу.', 'The [1950:tavern|bar] roars till dawn. The neighbours bought earplugs and paper.'} },
    { {'Разрешить за сбор в казну', 'Allow it for a fee to the treasury'}, { treas = 10, appr = 1 }, {'Сбор заплатили, громкость убавили. Почти.', 'The fee was paid and the noise turned down. Nearly.'} },
    { {'Отказать', 'Refuse'}, { appr = 1 }, {'[1950:Трактир|Бар] закрывается в полночь. Хозяин тоже.', 'The [1950:tavern|bar] shuts at midnight. So does its keeper.'} } } },
  m9 = { t = {'Место у входа', 'A place by the gate'}, x = {'Купец хочет лучшее место на рынке, у самых ворот, и намекает на {$30}.', 'A merchant wants the best place at the market, right by the gate, and hints at {$30}.'},
    o = { { {'Отдать ему место', 'Give him the place'}, { kick = 30, susp = 20, appr = -3 }, {'Остальные торговцы стали здороваться с вами сквозь зубы.', 'The other traders greet you through their teeth now.'} },
    { {'Разыграть на торгах', 'Auction it'}, { treas = 25, appr = 3 }, {'Место ушло дороже, чем он предлагал. Купец купил его сам.', 'It went for more than he offered. He bought it himself.'} },
    { {'Оставить как есть', 'Leave it as it is'}, {}, {'Ворота остались воротами.', 'The gate stayed a gate.'} } } },
  m10 = { t = {'Брат подрядчика', 'The contractor\'s brother'}, x = {'Подряд на мостовую просит брат главного подрядчика. Смета круглая, как и конверт: {$60}.', 'The contractor\'s brother asks for the paving job. The estimate is round, and so is the envelope: {$60}.'},
    o = { { {'Взять конверт', 'Take the envelope'}, { kick = 60, susp = 30, treas = -40 }, {'Камни легли красиво. До первого дождя.', 'The stones look fine. Until the first rain.'} },
    { {'Открытые торги', 'Open bidding'}, { treas = -10, appr = 5 }, {'Победила артель из соседнего города. Брат подрядчика обиделся на всю семью.', 'A crew from the next town won. The brother is cross with the whole family.'} },
    { {'Отложить ремонт', 'Put the paving off'}, { appr = -2 }, {'Ямы на месте. К ним привыкли.', 'The potholes stay. People got used to them.'} } } },
  m11 = { t = {'Лавка вдовы', 'The widow\'s shop'}, x = {'Вдова просит снять налог с лавки на год. Её сын молча кладёт на стол {$20}.', 'A widow asks to let her shop off the tax for a year. Her son silently puts {$20} on the desk.'},
    o = { { {'Снять налог, деньги вернуть', 'Let her off, return the money'}, { treas = -8, appr = 5 }, {'Вдова плакала. Сын долго жал руку.', 'The widow wept. Her son shook your hand for a long time.'} },
    { {'Снять налог и взять', 'Let her off and keep it'}, { kick = 20, susp = 10, treas = -8 }, {'Лавка работает. Сын больше не здоровается.', 'The shop goes on. The son no longer says good morning.'} },
    { {'Закон один для всех', 'One law for all'}, { appr = -2 }, {'Лавку закрыли к осени.', 'The shop closed by autumn.'} } } },
  m12 = { t = {'Старая часовня', 'The old chapel'}, x = {'Застройщику мешает часовня на углу. Он готов отблагодарить: {$70}.', 'A developer finds the chapel on the corner in his way. He would show his thanks: {$70}.'},
    o = { { {'Подписать снос', 'Sign for it to go'}, { kick = 70, susp = 26, appr = -8 }, {'На углу теперь контора. Бабушки крестятся на неё по привычке.', 'An office stands on the corner now. The old women still cross themselves at it.'} },
    { {'Продать участок открыто', 'Sell the plot openly'}, { treas = 40, appr = -3 }, {'Деньги в казне, часовни нет. Спорят до сих пор.', 'The money is in the treasury and the chapel is gone. They still argue.'} },
    { {'Отказать', 'Refuse'}, { appr = 4 }, {'Часовня стоит. Застройщик строит в соседнем городе.', 'The chapel stands. The developer builds in the next town.'} } } },
  m13 = { t = {'Отсрочка заводу', 'Grace for the works'}, x = {'Завод просит отсрочку налога на полгода. Директор оставил портфель, в портфеле {$45}.', 'The works asks for half a year\'s grace on its tax. The director left his case behind; in it, {$45}.'},
    o = { { {'Взять портфель', 'Keep the case'}, { kick = 45, susp = 22, treas = -30 }, {'Завод дымит, казна худеет.', 'The works smokes, the treasury thins.'} },
    { {'Рассрочка по закону', 'Instalments by the law'}, { treas = -10, appr = 2 }, {'Платят понемногу, но платят.', 'They pay little by little, but they pay.'} },
    { {'Потребовать всё сразу', 'Demand it all now'}, { treas = 20, appr = -3 }, {'Заплатили. Уволили сорок человек.', 'They paid. Forty men were laid off.'} } } },
  m14 = { t = {'Сын банкира', 'The banker\'s son'}, x = {'Сын банкира спьяну въехал в витрину аптеки. Банкир звонит лично и называет сумму: {$50}.', 'The banker\'s son drove drunk into the chemist\'s window. The banker telephones himself and names a sum: {$50}.'},
    o = { { {'Замять', 'Hush it up'}, { kick = 50, susp = 25, appr = -4 }, {'Сын на свободе. Через месяц его взяли снова.', 'The son is free. A month later he was caught again.'} },
    { {'Пусть судят', 'Let the court decide'}, { appr = 6 }, {'Банкир перестал с вами здороваться. Город стал.', 'The banker stopped greeting you. The town started.'} },
    { {'Штраф в казну', 'A fine to the treasury'}, { treas = 15, appr = 2 }, {'Банкир заплатил и долго смотрел на вас.', 'The banker paid and looked at you for a long time.'} } } },
  m15 = { t = {'Пристройка без бумаг', 'An extension without papers'}, x = {'Сосед пристроил веранду без разрешения и просит не замечать. На веранде пахнет пирогом и {$12}.', 'A neighbour built a veranda without leave and asks you not to notice. It smells of pie and {$12}.'},
    o = { { {'Не заметить', 'Do not notice'}, { kick = 12, susp = 8 }, {'Веранда отличная. Вас зовут на чай.', 'A fine veranda. You are asked to tea.'} },
    { {'Штраф и узаконить', 'A fine, then make it legal'}, { treas = 6, appr = 1 }, {'Бумаги в порядке, пирог тоже.', 'The papers are in order, and so is the pie.'} },
    { {'Пусть ломает', 'Make him pull it down'}, { appr = -2 }, {'Веранду разобрали. Пирог не предложили.', 'The veranda came down. No pie was offered.'} } } },
  g1 = { t = {'Очередь в коридоре', 'A queue in the corridor'}, x = {'Хозяин лесопилки ждёт бумагу третью неделю. Сегодня он пришёл с тортом. Торт тяжёлый и шуршит.', 'A sawmill owner has waited three weeks for a paper. Today he brought a cake. The cake is heavy and rustles.'}, o = {
    { {'Взять торт', 'Take the cake'}, { cash = 45, dirt = 14, honor = -3 }, {'Бумага нашлась сразу. Крема в торте не было совсем.', 'The paper was found at once. There was no cream in the cake at all.'} },
    { {'Выдать бумагу без торта', 'Give him the paper, no cake'}, { fame = 3, honor = 2, energy = -5 }, {'Он растерялся и торт съел сам, прямо на лестнице.', 'He was so confused that he ate the cake himself, on the stairs.'} },
    { {'Пусть ждёт, как все', 'Let him wait like everybody'}, { honor = 1, mood = -1 }, {'Бумага вышла через неделю. Торт к тому времени подали другому отделу.', 'The paper came out in a week. By then the cake had gone to another department.'} } } },
  g2 = { t = {'Красная папка', 'The red folder'}, x = {'Застройщик просит считать сквер пустырём. На карте для этого хватит одной точки. В папке лежит $90.', 'A developer asks you to call a garden waste ground. One dot on the map will do. There are $90 in the folder.'}, o = {
    { {'Поставить точку', 'Put the dot'}, { cash = 90, dirt = 24, fame = -3, honor = -4 }, {'Весной скамейки увезли. Старик с газетой теперь стоит.', 'In spring the benches were taken away. The old man with the newspaper now stands.'} },
    { {'Вынести дело на собрание', 'Put it before a public meeting'}, { fame = 6, honor = 3, mood = -3 }, {'Пришли все, даже голуби. Сквер остался сквером.', 'Everybody came, even the pigeons. The garden stayed a garden.'} } } },
  g3 = { t = {'Племянник', 'The nephew'}, x = {'Начальник просит взять на работу племянника. Племянник умеет свистеть и больше ничего не скрывает.', 'Your superior asks you to hire his nephew. The nephew can whistle and hides nothing else.'}, o = {
    { {'Взять', 'Hire him'}, { dirt = 6, pay = 4, mood = -1 }, {'Он свистит в архиве. Акустика там, говорит, прекрасная.', 'He whistles in the archive. The acoustics are splendid, he says.'} },
    { {'Устроить честный экзамен', 'Hold a fair exam'}, { honor = 2, fame = 2, mood = -2 }, {'Победила девушка из Заречья. Племянник свистнул ей вслед, но с уважением.', 'A girl from Riverside won. The nephew whistled after her, but with respect.'} } } },
  g4 = { t = {'Чужой стол', 'Somebody else\'s desk'}, x = {'Вы искали скрепки и нашли у соседа по кабинету список: фамилии, суммы, даты. Ваша фамилия тоже есть, против неё стоит «пока не берёт».', 'Looking for paper clips you found a list in your colleague\'s desk: names, sums, dates. Yours is there too, marked "does not take yet".'}, o = {
    { {'Отнести список прокурору', 'Take it to the prosecutor'}, { act = 'folder', honor = 4, fame = 6, mood = -5 }, {'Сосед теперь сидит в другом кабинете. Там решётка.', 'Your colleague now sits in another room. It has bars.'} },
    { {'Попросить долю', 'Ask for a share'}, { cash = 70, dirt = 20, honor = -4 }, {'Против вашей фамилии исправили отметку. Почерк красивый.', 'The mark against your name was corrected. Lovely handwriting.'} },
    { {'Положить на место', 'Put it back'}, { mood = -3 }, {'Скрепки вы так и не нашли.', 'You never found the paper clips.'} } } },
  g5 = { t = {'Письмо без подписи', 'A letter without a signature'}, x = {'«Мы всё знаем про вашу кассу. $80 в дупло у пруда, иначе узнают остальные». Печатная машинка без буквы «ы».', '"We know all about your money. $80 in the hollow tree by the pond, or others will know too." The typewriter has no letter Y.'}, o = {
    { {'Положить деньги в дупло', 'Put the money in the tree'}, { c = 80, cash = -80, mood = -3 }, {'Через день в дупле лежала расписка. Порядочные люди.', 'The next day there was a receipt in the hollow. Decent people.'} },
    { {'Не платить', 'Do not pay'}, { dirt = 15, mood = -5 }, {'Письмо ушло выше. Там его пока читают.', 'The letter went higher. They are still reading it.'} },
    { {'Повиниться и вернуть часть', 'Confess and return some of it'}, { c = 120, cash = -120, dirt = -60, fame = -6, mood = 4, honor = -99 }, {'Вас отругали перед всеми и простили. Спать стало легче.', 'You were scolded before everybody and forgiven. Sleep came easier.'} } } },
  g6 = { t = {'Пирог на подоконнике', 'A pie on the windowsill'}, x = {'Кто-то оставил пирог с запиской: «Вы первый, кто не взял». Записку подписала вся улица.', 'Somebody left a pie with a note: "You are the first who did not take." The whole street signed it.'}, o = {
    { {'Разделить с отделом', 'Share it with the office'}, { mood = 16, fame = 4 }, {'Пирог с капустой. Отдел впервые за год замолчал.', 'Cabbage pie. The office fell silent for the first time in a year.'} },
    { {'Вернуть: подарки запрещены', 'Return it: gifts are forbidden'}, { honor = 3, fame = 2, mood = -4 }, {'Улица обиделась, потом зауважала ещё больше.', 'The street was offended, then respected you even more.'} } } },
  omen = { t = {'Собаки уходят','The dogs are leaving'}, x = {'Город {c}, раннее утро. Собаки молча уходят по дороге, за ними кошки. Птиц нет со вчерашнего дня. Старики смотрят и собирают узлы.','{c}, early morning. The dogs walk away down the road in silence, the cats behind them. No birds since yesterday. The old people watch and pack.'}, o = {
    { {'Спрятать деньги и вещи повыше','Put money and things in a safe place'}, { act = 'keep', mood = -3 }, {'Соседи смеялись. Один спросил, можно ли и его сервиз.', 'The neighbours laughed. One asked if his china could go there too.'} },
    { {'Уехать на неделю','Go away for a week'}, { mood = 1 }, {'Билеты есть на вокзале, тропа есть на карте. Решать быстро.','Tickets are at the station, the path is on the map. Be quick.'} },
    { {'Предупредить ратушу','Warn the town hall'}, { q = { 5, 50 }, act = 'warn', fame = 8 }, {'Вас выслушали и открыли подвалы. На всякий случай.', 'They listened and opened the cellars. Just in case.'}, {}, {'Секретарь записал: «Собаки. Принято к сведению».', 'The clerk wrote down: "Dogs. Noted."'} } } },
  come = { t = {'Город, которого нет','The town that is not there'}, x = {'Вы читали об этом, но в газете не было запаха. {c}: улица начинается, а домов у неё нет. У колодца очередь. «Вы помогать или смотреть?»','You had read about it, but the paper had no smell. {c}: a street begins and has no houses. A queue stands at the well. "Are you here to help or to look?"'}, o = {
    { {'Разбирать завалы · 25 сил','Clear the rubble · 25 energy'}, { e = 25, act = 'clear', fame = 10, mood = 10 }, {'К вечеру открылась целая улица. Под ней нашли вывеску «Открыто».', 'By evening a whole street was clear. Under it lay a sign: "Open".'} },
    { {'Отдать деньги на хлеб · $20','Give money for bread · $20'}, { c = 20, cash = -20, fame = 12, mood = 10 }, {'Хлеб раздали за час. Вам тоже дали кусок.','The bread was gone in an hour. You got a piece too.'} },
    { {'Искать, что осталось без хозяев','Look for things without owners'}, { act = 'loot', mood = -19 } },
    { {'Просто пройти по улицам','Only walk the streets'}, { mood = -8 }, {'На стене мелом: «Мы у тёти. Ключ там же».','Chalk on a wall: "We are at aunt\'s. The key is where it was."'} } } },
  doom = { o = {
    { {'Вытаскивать людей из завалов (30 сил)','Pull people out of the rubble (30 energy)'}, { e = 30, fame = 14, mood = 8 }, {'Вы вытащили из-под завалов нескольких человек. Один спросил, накрыт ли стол.', 'You pulled several people out of the rubble. One asked if the table was laid.'} },
    { {'Спасать своё добро','Save your own things'}, { act = 'keep', mood = -8 }, {'Вы вынесли чемодан, кота и чей-то самовар.', 'You carried out a suitcase, a cat and somebody\'s samovar.'} },
    { {'Уйти из города с беженцами','Leave with the refugees'}, { food = -15, mood = -11 }, {'Дорога полна телег. Выберите на карте, куда идти.', 'The road is full of carts. Choose on the map where to go.'} } } },
  gwo = { t = {'Открытие','The opening'}, x = {'Оркестр, ленточка, речь на сорок минут. {n}: готово. Ножницы не режут, ленту перегрызла коза.','A band, a ribbon, a speech of forty minutes. {n}: done. The scissors are blunt, so a goat bit through the ribbon.'}, o = {
    { {'Быть в первом ряду','Stand in the front row'}, { mood = 12, fame = 3 }, {'На общей фотографии вы рядом с козой. Козу узнают чаще.','In the photograph you stand next to the goat. The goat is recognised more often.'} },
    { {'Прийти ночью, когда никого','Come at night when nobody is there'}, { mood = 17 }, {'Сторож сказал: «Я тоже люблю, когда тихо».','The watchman said: "I like it quiet too."'} } } },
  gw1 = { t = {'Под фундаментом','Under the foundation'}, x = {'Ковш поднял сундучок. Внутри глиняная птица, ей тысяча лет, и она свистит.','The bucket lifted a small chest. Inside is a clay bird, a thousand years old, and it whistles.'}, o = {
    { {'Отдать в музей','Give it to the museum'}, { work = -3, fame = 8, mood = 10 }, {'Стройка встала на неделю. Птица свистит под стеклом, если попросить.', 'Work stopped for a week. The bird whistles under glass if asked.'} },
    { {'Продать антиквару','Sell it to a dealer'}, { cash = 35, honor = -3 }, {'Антиквар свистнул и ушёл быстрее обычного.','The dealer whistled and left faster than usual.'} },
    { {'Замуровать обратно, на счастье','Wall it in again, for luck'}, { work = 4 }, {'С того дня ни одной аварии. По ветреным ночам стена поёт.', 'Not one accident since. On windy nights the wall sings.'} } } },
  gw2 = { t = {'Срок горит','The deadline'}, x = {'Прораб шепчет: можно успеть к празднику, если не ждать, пока бетон схватится.','The foreman whispers: it can be ready for the holiday if nobody waits for the concrete to set.'}, o = {
    { {'Ждать, сколько надо','Wait as long as it takes'}, { work = 1 }, {'Бетон схватился. Прораб тоже, но потом остыл.', 'The concrete set. So did the foreman\'s face, but it softened later.'} },
    { {'Успеть к празднику','Be ready for the holiday'}, { q = { 6, 50 }, work = 10 }, {'Обошлось. Вы ещё долго обходили тот угол.', 'It held. You walked round that corner for a long time.'}, { work = -12, health = -10 }, {'Угол осел ночью. Хорошо, что ночью.', 'The corner sank at night. Luckily at night.'} } } },
  gw3 = { t = {'Обед на лесах','Lunch on the scaffold'}, x = {'Сорок человек сидят на балке и едят лук. Кто-то запел, и кран остановился послушать.','Forty people sit on a beam eating onions. Somebody began to sing and the crane stopped to listen.'}, o = {
    { {'Подпеть','Join in'}, { mood = 18, work = 2 }, {'После обеда работа шла в такт.', 'After lunch the work went to the beat.'} },
    { {'Рассказать про город внизу','Tell them about the town below'}, { fame = 4, mood = 6 }, {'Слушали и показывали пальцем: «А вон мой дом».','They listened and pointed: "There is my house."'} } } },
  green = { t = {'Колышки на траве','Pegs in the grass'}, x = {'{n}. По траве ходят люди с рулеткой. Вместо этого здесь встанет {m}. Старушка на скамейке спрашивает, дадут ли ей досидеть.','{n}. Men with a tape measure walk the grass. Instead there will be {m}. An old woman on the bench asks if she may finish sitting.'}, o = {
    { {'Собирать подписи','Collect signatures'}, { e = 16, q = { 5, 55 }, act = 'save', fame = 5, mood = 10 }, {'Подписался даже тот, с рулеткой. Колышки выдернули, скамейку покрасили.', 'Even the man with the tape signed. The pegs were pulled out, the bench was painted.'}, { act = 'raze' }, {'Подписи приняли, подшили и построили.', 'The signatures were accepted, filed and built over.'} },
    { {'Наняться на стройку','Sign on with the builders'}, { e = 20, act = 'raze', cash = 14 }, {'Два дня работы, $14. Старушке поставили стул у забора.', 'Two days of work, $14. The old woman got a chair by the fence.'} },
    { {'Пройти мимо','Walk past'}, { act = 'raze' }, {'Через неделю вы не смогли вспомнить, что тут росло.', 'In a week you could not recall what had grown there.'} } } },
  hunt = { t = {'Человек в сером плаще', 'The man in a grey coat'}, x = {'Он садится напротив и кладёт на стол вашу фотографию. «Город просит вернуть {m}. Я прошу меньше».', 'He sits down opposite and puts your photograph on the table. "The town wants {m} back. I want less."'}, o = {
    { {'Откупиться пятой частью', 'Buy him off with a fifth'}, { act = 'hpay' } },
    { {'Уйти через кухню', 'Leave through the kitchen'}, { energy = -15, q = { 3, 62 } }, {'Повар показал чёрный ход и попросил рецепт успеха. Через пару месяцев вас найдут снова.', 'The cook showed you the back door and asked for the recipe of success. In a couple of months they will find you again.'}, { act = 'hgive', mood = -12 }, {'У чёрного хода ждал второй. Забрали всё, что нашли.', 'A second one was waiting at the back door. They took all they found.'} },
    { {'Вернуть всё, что осталось', 'Give back all that is left'}, { act = 'hgive', mood = 10 }, {'Вы вернули, что было. Спать стало легче, жить дороже.', 'You gave back what there was. Sleep is easier, life is dearer.'} } } },
})
-- Disasters: name, what happened, weeks in ruins, people left of a hundred, the chance of a hundred to be hurt, where
local KIND = S.data({
  { {'Цунами','Tsunami'}, {'Сначала море ушло, и дети побежали собирать рыбу. Потом оно вернулось выше крыш. Нижнего города {c} больше нет.','First the sea went out and the children ran to gather fish. Then it came back higher than the roofs. The lower town of {c} is gone.'}, 150, 55, 45, 'w' },
  { {'Землетрясение','Earthquake'}, {'Сорок секунд. Сначала зазвенела посуда, потом замолчала. В городе {c} осталась стоять каждая третья стена.','Forty seconds. First the dishes rang, then they fell silent. In {c} one wall of three still stands.'}, 130, 62, 40, 'h' },
  { {'Извержение','An eruption'}, {'Гора, на которую водили экскурсии, проснулась. Над городом {c} третий день ночь, и с неба идёт серый снег.','The mountain the tourists climbed has woken. Over {c} it has been night for three days and grey snow falls.'}, 170, 50, 35, 'h' },
  { {'Ураган','Hurricane'}, {'Ветер снял крыши с города {c} и сложил их в соседнем поле, почти по порядку.','The wind took the roofs off {c} and put them down in the next field, almost in order.'}, 60, 85, 25, '' },
  { {'Великий пожар','The great fire'}, {'Загорелось на складе свечей. К утру города {c} стало вдвое меньше, а трубы печей стоят как лес.','It began in a candle store. By morning half of {c} was gone, and the chimneys stand like a forest.'}, 100, 75, 30, 'big' },
  { {'Прорыв плотины','A burst dam'}, {'Плотина выше города {c} не выдержала весны. Вода пришла ночью и забрала мосты, сады и первые этажи.','The dam above {c} did not survive the spring. The water came at night and took bridges, gardens and ground floors.'}, 110, 70, 35, 'w' },
  { {'Метеорит','A meteorite'}, {'В полдень над городом {c} стало два солнца. Одно упало на рыночную площадь. Профессора едут со всего мира.','At noon there were two suns over {c}. One fell on the market square. Professors are coming from all over the world.'}, 80, 80, 20, 'rare' },
})
-- Great works: name, points of work, what it gives, the first year, the land it needs, what it adds to the town's
-- economy, the scale it moves and by how much. sign: the engraving, lines then black parts
local WORK = S.data({
  rail = { {'Железная дорога','A railway'}, 90, {'поезда до самого города','trains to the very town'}, 1840, 'rail', 8 },
  road = { {'Большая дорога','A highway'}, 70, {'шоссе: ехать быстрее и дешевле','a highway: faster and cheaper travel'}, 1900, '', 6, 'road', 2 },
  dam = { {'Плотина с электростанцией','A dam with a power station'}, 110, {'работа и свет для всего края','work and light for the land'}, 1890, 'w', 14, 'clean', -1,
    sign = { { -24,-12, -14,10, 14,10, 24,-12 }, { -20,-12, 20,-12 }, { -12,-12, -9,9 }, { -4,-12, -3,9 }, { 4,-12, 3,9 }, { 12,-12, 9,9 }, { -18,15, -9,13, 0,16, 9,13, 18,15 }, { -12,20, -4,18, 4,20, 12,18 }, { -6,-12, -6,-22, 6,-22, 6,-12 } },
    solid = { { -24,-14,48,4 }, { -6,-22,12,8 }, { -18,-10,3,12 }, { 15,-10,3,12 } } },
  light = { {'Маяк','A lighthouse'}, 40, {'безопасный берег и торговля','a safe shore and trade'}, 0, 'w', 6, 'safe', 1,
    sign = { { -6,14, -4,-12, 4,-12, 6,14, -6,14 }, { -6,-12, 6,-12 }, { -4,-12, -4,-19, 0,-24, 4,-19, 4,-12 }, { -5,4, 5,4 }, { -5,-3, 5,-3 }, { 8,-16, 24,-22 }, { 8,-14, 26,-13 }, { -8,-16, -24,-22 }, { -8,-14, -26,-13 }, { -16,16, -8,13, 8,13, 16,16 } },
    solid = { { -5,-19,10,3 }, { -5,-3,10,7 }, { -3,-26,6,3 } } },
  mast = { {'Радиобашня','A radio tower'}, 60, {'слава разносится дальше','fame travels further'}, 1922, '', 4,
    sign = { { -12,16, 0,-28, 12,16 }, { -9,6, 9,6 }, { -6,-5, 6,-5 }, { -12,16, 9,6, -6,-5, 3,-15 }, { 12,16, -9,6, 6,-5, -3,-15 }, { 7,-30, 11,-25, 7,-20 }, { -7,-30, -11,-25, -7,-20 }, { 12,-34, 18,-25, 12,-16 }, { -12,-34, -18,-25, -12,-16 } },
    solid = { { -3,12,6,5 }, { -1,-31,3,6 } } },
  air = { {'Аэропорт','An airport'}, 100, {'самолёты в большой мир','planes to the wide world'}, 1925, 'big', 6 },
  stat = { {'Монумент','A monument'}, 35, {'гордость и приезжие с фотоаппаратами','pride and visitors with cameras'}, 0, '', 5,
    sign = { { -12,16, 12,16, 12,11, -12,11, -12,16 }, { -7,11, -7,-2, 7,-2, 7,11 }, { -3,-2, -4,-14, -1,-18, 3,-15, 3,-2 }, { 3,-14, 12,-24 }, { -4,-12, -9,-5 }, { -2,-18, -2,-23, 2,-23, 2,-18 } },
    solid = { { -12,12,24,4 }, { -3,-14,6,12 }, { -7,-1,3,12 } } },
  park = { {'Заповедник','A nature reserve'}, 45, {'чистый воздух и тишина','clean air and silence'}, 1880, 'f', 2, 'clean', 3,
    sign = { { -20,14, 20,14 }, { -14,14, -14,2 }, { -20,4, -14,-14, -8,4, -20,4 }, { 14,14, 14,4 }, { 8,6, 14,-10, 20,6, 8,6 }, { -4,14, -4,4, -8,0, -9,-5 }, { -4,4, 4,3, 5,14 }, { 4,3, 7,-2, 11,-3 }, { 7,-2, 5,-8 } },
    solid = { { -15,4,3,10 }, { 13,6,3,8 }, { -4,3,9,3 } } },
  star = { {'Обсерватория','An observatory'}, 55, {'учёные, школы и ясные ночи','scholars, schools and clear nights'}, 0, 'h', 4, 'care', 1,
    sign = { { -14,14, -14,0, 14,0, 14,14, -14,14 }, { -13,0, -11,-9, -5,-15, 5,-15, 11,-9, 13,0 }, { 2,-14, 12,-26, 16,-22, 7,-12 }, { -3,14, -3,6, 3,6, 3,14 }, { -20,-20, -20,-14 }, { -23,-17, -17,-17 }, { 22,-34, 22,-28 }, { 19,-31, 25,-31 } },
    solid = { { -14,3,5,11 }, { 9,3,5,11 }, { -13,-1,26,3 } } },
  bridge = { {'Мост через реку','A bridge over the river'}, 50, {'короткий путь на тот берег','a short way to the far bank'}, 1860, 'w', 5, 'road', 1 },
  canal = { {'Судоходный канал','A ship canal'}, 80, {'баржи с товаром до самого города','barges of goods to the very town'}, 1850, 'w', 9 },
  cathedral = { {'Собор','A cathedral'}, 70, {'праздники, паломники и колокольный звон','feasts, pilgrims and the bells'}, 0, '', 4, 'safe', 1 },
  opera = { {'Оперный театр','An opera house'}, 65, {'премьеры и гости из столицы','first nights and guests from the capital'}, 1880, 'big', 5 },
  zoo = { {'Зоопарк','A zoo'}, 40, {'слоны, жирафы и воскресные толпы','elephants, giraffes and Sunday crowds'}, 1870, 'big', 3 },
  metro = { {'Метро','An underground railway'}, 150, {'быстро через весь город','fast across the whole town'}, 1930, 'big', 10, 'road', 2 },
  tv = { {'Телебашня','A television tower'}, 70, {'весь край смотрит новости','the whole land watches the news'}, 1955, '', 5 },
  crane = { sign = { { -12,16, -12,-24, 18,-24 }, { -12,-16, -4,-24 }, { -18,-24, -12,-24 }, { 12,-24, 12,-10 }, { 8,-10, 16,-10, 16,-4, 8,-4, 8,-10 }, { -2,16, -2,4, 18,4, 18,16 }, { -2,10, 18,10 }, { 8,4, 8,16 }, { -20,16, 22,16 } },
    solid = { { -13,-24,3,40 }, { -18,-27,9,5 }, { 8,-10,9,7 }, { 8,5,10,5 } } },
})
-- Lists of names and lines that are read one at a time
local LIST = S.data({
  rich = { {'Риверсайд','Riverside'}, {'Липки','The Limes'}, {'Горка','The Hill'}, {'Сады','Gardens'}, {'Бельвю','Belleview'}, {'Дубки','The Oaks'} },
  poor = { {'Слобода','Old Row'}, {'Затон','Backwater'}, {'Выселки','Far End'}, {'Кирпичи','Brickyard'}, {'Пески','The Sands'}, {'Овраги','Gullies'} },
  fair = { {'Вишнёвый','Cherry Row'}, {'Посад','Newgate'}, {'Мельницы','The Mills'}, {'Северный','Northside'}, {'Южный','Southside'}, {'Ямская','Coachway'} },
  mon = { {'Памятник коту с вокзала','A monument to the station cat'}, {'Памятник неизвестному дворнику','A monument to the unknown street sweeper'}, {'Бронзовый всадник без коня','A bronze rider without a horse'}, {'Памятник первому трамваю','A monument to the first tram'},
    {'Девушка с зонтом','A girl with an umbrella'}, {'Памятник букве «Ё»','A monument to the letter Yo'}, {'Гранитный хлеб','The granite loaf'}, {'Памятник тем, кто ждёт','A monument to those who wait'} },
  econ = { { {'На подъёме','Booming'}, {'Процветание и подъём: цеха и конторы активно ищут людей (+18% к окладам).','Economic boom: plants and offices are actively hiring (+18% pay).'} },
    { {'Стабильно','Stable'}, {'Спокойная жизнь: работа в городе есть, расценки обычные.','Steady local economy with normal wages and openings.'} },
    { {'Застой','Stagnant'}, {'В экономике застой: свободных вакансий мало, оклады скромные (-12%).','Local stagnation: few open positions and modest pay (-12%).'} },
    { {'В упадке','In decline'}, {'Упадок и безработица: мест почти нет (-25% к оплате), жители ищут работу у соседей.','Economic decline: scarce jobs (-25% pay); locals look to neighboring towns.'} } },
  shift = { {'Вы положили сто двенадцать кирпичей и один вынули: под ним спал ёж.','You laid a hundred and twelve bricks and took one out: a hedgehog slept under it.'}, {'Прораб нарисовал солнце вместо подписи.','The foreman drew a sun instead of a signature.'}, {'С лесов видно соседний город. Он машет бельём.','From the scaffold you can see the next town. It waves its washing.'} },
  steal = { {'Никто не заметил. Кажется.', 'Nobody noticed. It seems.'}, {'Провели как «ремонт фонтана». Фонтана в городе нет.', 'Entered as "fountain repairs". The town has no fountain.'}, {'Чемодан еле закрылся. Учителям задержат зарплату, и они об этом спросят.', 'The suitcase barely shut. Teachers will be paid late and will ask why.'}, {'В сейфе осталась скрепка. Бухгалтер смотрит на неё и молчит. До ревизии считанные дни.', 'A paper clip is left in the safe. The accountant looks at it in silence. The audit is days away.'} },
  way = { { {'Ночной поезд, чужой паспорт','A night train, a false passport'}, {'Паспорт на имя человека с усами. Усы придётся отрастить.','The passport belongs to a man with a moustache. You will have to grow one.'}, {'Пограничник посмотрел на паспорт, на вас и спросил, где усы. Деньги забрали.', 'The guard looked at the passport, at you, and asked where the moustache was. The money is taken.'} },
    { {'Лодка контрабандистов','A smugglers\' boat'}, {'Надёжно, но возьмут шестую часть всего, что при вас.','Reliable, but they take a sixth of all you carry.'}, {'Лодка села на мель под прожектором. Деньги забрали.', 'The boat ran aground under a searchlight. The money is taken.'} },
    { {'Официальный визит','An official visit'}, {'Бесплатно и с оркестром. Если вас ещё ни в чём не подозревают.','Free and with a band. If nobody suspects you yet.'}, {'Оркестр играл, пока чемодан открывали. Деньги забрали.', 'The band played while the suitcase was opened. The money is taken.'} } },
  bribe = { {' смотрит на конверт, потом на вас: «Заберите. И дверь закройте с той стороны».', ' looks at the envelope, then at you: "Take it. And close the door from the outside."'},
    {' нажимает кнопку под столом. Входит милиционер. Деньги остались у вас, но суд через неделю.', ' presses a button under the desk. A policeman walks in. You keep the money, but the trial is in a week.'},
    {' встаёт: «Мы с вами тратим казённое время». Пару месяцев сюда лучше не ходить.', ' stands up: "We are wasting public time." Better stay away for a couple of months.'},
    {'«Это на чай? Я не пью чай». Сумма его обидела.', '"Is this for tea? I do not drink tea." The sum offended him.'},
    {'«Я плохо слышу. Говорите громче, намного громче».', '"I am hard of hearing. Speak louder, much louder."'},
    {'«Почти расслышал. Ещё чуть-чуть громче».', '"I almost heard you. Just a little louder."'},
    {' снимает трубку: «Здание признать аварийным. Да, сегодня». Участок ваш, дальше дело за подрядчиком.', ' picks up the phone: "Declare the building unsafe. Yes, today." The plot is yours, now call a contractor.'},
    {' ставит печать не глядя: «Экология в надёжных руках». Разрешение действует полгода.', ' stamps it without looking: "The environment is in good hands." The permit is valid for half a year.'} },
  stance = { { {'Честно','Honestly'}, {'Ни тортов, ни конвертов. Раз в три месяца прибавка и известность, мэру растёт одобрение, старые следы забываются.','No cakes and no envelopes. A rise and fame every three months, approval for a mayor, old traces are forgotten.'} },
    { {'Как получится','As it goes'}, {'Сами не просите, но решаете каждый раз по месту.','You do not ask, but decide every time anew.'} },
    { {'Беру','I take'}, {'Каждую неделю несут деньги, но растёт риск ревизии, суда и увольнения.','Money comes in every week, but so does the risk of audit, trial and dismissal.'} } },
  alive = { {'Старый дом отремонтировали. Жильцы ищут свои окна.', 'An old house was repaired. The tenants look for their windows.'}, {'Ещё один дом опустел. В окнах доски, на крыльце кошка.', 'One more house stands empty. Boards in the windows, a cat on the steps.'} },
  new = { {'многоквартирный дом','a block of flats'}, {'новый завод','a new plant'}, {'бизнес-центр','a business centre'} },
  why = { {'дым и грохот', 'smoke and noise'}, {'центр богатого города', 'the centre of a rich town'}, {'город небедный', 'the town is not poor'}, {'городу нужны деньги', 'the town needs money'}, {'людям нужна работа', 'people need jobs'},
    {'район богатый', 'a rich district'}, {'район бедный', 'a poor district'}, {'жители центра напишут жалобу', 'the centre will complain'}, {'вас здесь знают', 'you are known here'}, {'у вас судимость', 'you have a record'} },
})

-- ---------------------------------------------------------------- the state and small things
local function hero() return S.st.hero end
local function civ()
  local st = S.st
  local c = st.civ
  if not c then c = { t = {}, hits = {}, gw = {}, trail = {}, next = st.day + 90, st = 2, dirt = 0, honor = 0 }; st.civ = c end
  return c
end
C.civ = civ
local function rec(id) local c = civ(); local r = c.t[id]; if not r then r = {}; c.t[id] = r end; return r end
local function note(pair, town, ...) if S.Press then S.Press.note('town', pair, town, ...) else S.news(pair, town, ...) end end
-- fame goes through S.Self.fame (42_self): a good name grows as the town lets it
local function fame(id, n)
  if n and n ~= 0 then return S.Self.fame(id, n) end
  local h = hero()
  return h.fame and h.fame[id] or 0
end
local function cls(t) local p = Town.pop(t); return p < 150 and 1 or p < 600 and 2 or p < 2000 and 3 or p < 6000 and 4 or 5 end
-- a week of the town's taxes, and a town sum said the way people say it: a big town counts in big money
local function rev(t) return clamp((t.emp or 0) * 35, 2000, 2000000) end
local function big(t, n)
  local v, s = (n < 0 and -n or n) * rev(t) // 100, 1
  while v // s >= 100 do s = s * 10 end
  return (v + s // 2) // s * s * (n < 0 and -1 or 1)
end
local function gain(t, n, why) S.pay(t.biz >= n and { t.id, 'biz' } or 'world', 'hero', n, why or 'gift') end
local function lose(t, n, why, who) n = min(n, max(0, hero().cash)); S.pay('hero', { t.id, who or 'folk' }, n, why or 'gift'); return n end
local function odds(p)
  return p >= 80 and L('почти наверняка', 'almost certain') or p >= 60 and L('скорее да', 'likely') or p >= 40 and L('как повезёт', 'a toss-up')
    or p >= 20 and L('скорее нет', 'unlikely') or L('почти безнадёжно', 'next to hopeless')
end
-- a mini-game when one is there, otherwise the hero's own gifts: done gets 0..100
local function game(id, args, done)
  if S.Games and S.Games[id] then return S.Games[id](args, done) end
  done(clamp(35 + Hero.q(args and args.q or 5) * 10 + S.rnd(30), 0, 100))
end
local function crime(kind, id, sum, pair)
  if S.Law and S.Law.crime then return S.Law.crime(kind, id, sum) end
  local n = lose(S.st.towns[id], sum, 'fine', 'gov')
  Hero.fx({ mood = -20 })
  S.news({ 'Суд: {1}. Штраф {2}.', 'The court: {1}. A fine of {2}.' }, 0, pair, S.money(n))
end
local function spendNo(mins, en, cash)
  local h = hero()
  if S.st.min + mins > S.DAY then return L('Сегодня уже не успеть.', 'Too late for that today.') end
  if en and h.energy < en then return L('Нет сил.', 'No strength left.') end
  if cash and h.cash < cash then return S.F(L('Не хватает денег: нужно {1}.', 'Not enough money: {1} needed.'), S.money(cash)) end
end
local function spend(mins, en) S.st.min = S.st.min + mins; if en then hero().energy = hero().energy - en end end

-- ---------------------------------------------------------------- the mayor of a town, and how things are done
function C.mayor(t)
  local st = S.st
  local h = st.hero
  if h and h.mayor == t.id then return Hero.name(h) end
  local r = st.civ and st.civ.t[t.id]
  r = S.hash(st.seed, t.id + (r and r.e or 0) * 977, 77)
  local p = { f = false, n = r % 12 + 1, s = r // 12 % 16 + 1, age = 52 }
  return P.name(p), p
end
local function unseat(t) local r = rec(t.id); r.e = (r.e or 0) + 1; r.kv, r.no = nil, nil end
local function law(t) return S.hash(S.st.seed, W.natOf(t), 971) % 10 + 1 end   -- 1 anything goes, 10 strict
-- Decisions belong to the town, so moving away, an election or a new heir cannot undo them.
local PROJECTS = {
  well = { {'Колодец','Well'}, clean = 3, care = 1 },
  water = { {'Колодцы и вывоз мусора','Wells and refuse collection'}, clean = 4, econ = 6 },
  clinic = { {'Фельдшерский пункт','Medical post'}, care = 4, econ = 6, build = 'clinic' },
  patrol = { {'Ночной дозор','Night watch'}, safe = 4, econ = 6 },
  gift = { {'Помощь больнице','Medical fund'}, care = 3, build = 'clinic' },
  coop = { {'Артель','Cooperative'}, econ = 8, care = 1, build = 'workshop' },
}
function C.projectName(id) return S.T(PROJECTS[id][1]) end
function C.project(t, id, cost)
  local spec = PROJECTS[id]
  if not spec or t.projects and t.projects[id] then return L('Уже сделано.', 'Already completed.') end
  local before = C.scales(t)
  if spec.build and not (id == 'gift' and Town.has(t, 'heal1')) then
    -- Use public land or a ruin. A gift must never evict residents or replace the player's property.
    local at
    for i, p in ipairs(t.plots) do
      if p == 0 or Town.ownerOf(p) ~= 2 and Town.stageOf(p) == 2 and Town.condOf(p) == 0 then at = i; break end
    end
    if not at or not Town.build(t, K.by[spec.build], true, id == 'coop' and 0 or 1, at) then
      return L('В городе нет свободного места для стройки.', 'There is no vacant plot in town.')
    end
    t.plots[at] = Town.setCond(t.plots[at], 10)
    if S.TownArt then S.TownArt.forget() end
  end
  t.projects = t.projects or {}
  t.projects[id] = true
  Town.touch(t)
  S.Legacy.project(t,id,before,cost)
  S.news({ '{1}: сделано с вашей помощью — {2}.', '{1}: completed with your help — {2}.' }, 0, Town.pair(t), spec[1])
end
function C.localBonus(t, key)
  local n = 0
  for id in pairs(t.projects) do
    local spec = PROJECTS[id]
    if spec then n = n + (spec[key] or 0) end
  end
  -- The initial damage heals gradually over five years. Permanent projects add to recovery.
  local days = (t.projects.untilDay or 0) - S.st.day
  if days > 0 then n = n - (key == 'econ' and 40 or 3) * days // (5 * 336) end
  return n
end
-- the four scales of a town, 1..10, counted from what stands in it; what the hero's hall, a disaster or a great work adds
local function scales(t, preview)
  local c = Town.scan(t)
  local week = S.st.day // 7
  if not preview and c.cvw == week then return c.cv end
  local n, pop = c.n, max(c.res, 1)
  local function has(id) return (n[K.by[id]] or 0) + (preview and PROJECTS[preview].build == id and 1 or 0) end
  local function r(k) return S.hash(S.st.seed, t.id, k, 3020) % 3 end
  local w, e = Town.labour(t)
  local un = w > 0 and (w - e) * 10 // w or 0
  local d = { care = 1 + min(6, (has('clinic') * 3 + has('hospital') * 40) * 400 // pop) + min(1, has('pharmacy')) + min(1, has('hospital')) + r(1) // 2,
    clean = 6 + min(1, has('bath')) + min(1, has('park')) - min(3, c.prod * 5 // max(c.jobs, 1)) - (pop > 3000 and 1 or 0) + r(2) - 1,
    safe = 3 + min(4, has('police') * 8 * 500 // pop) + min(1, has('fire')) + (pop < 300 and 2 or 0) - un // 2 + r(3),
    road = 3 + (Town.rail(t) and 2 or 0) + min(1, has('depot')) + #t.cells // 2 + r(4) }
  -- police and doctors paid late when the town's trade is down (88_towns)
  local lean = S.Towns and S.Towns.lean(t) or 0
  d.safe, d.care = d.safe - lean, d.care - lean // 2
  if S.Rules then S.Rules.scales(t, d) end -- the town's rules (90_rules)
  local cv = S.st.civ
  if cv then
    local of = cv.of
    if of and of.c == t.id then
      for k, lvl in pairs(of.b) do if d[k] then d[k] = d[k] + (lvl - 100) // 34 end end
      for k, a in pairs(of.acts or {}) do if d[k] then d[k] = d[k] + a[1] end end
    end
    if cv.hits[t.id] then d.care, d.clean, d.safe = d.care - 4, d.clean - 4, d.safe - 3 end
    for _, g in ipairs(cv.gw) do if g.c == t.id and g.e and (g.q or 10) >= 4 then local wk = WORK:get(g.k); if wk[7] then d[wk[7]] = d[wk[7]] + wk[8] end end end
  end
  if t.projects then
    for _, k in ipairs({ 'care', 'clean', 'safe' }) do d[k] = d[k] + C.localBonus(t, k) end
  end
  for k,v in pairs(d) do
    local service = t.service and (t.service[k] or 0) > week and 1 or 0
    d[k] = clamp(v + service + (preview and PROJECTS[preview][k] or 0), 1, 10)
  end
  d.un = un
  if not preview then c.cv, c.cvw = d, week end
  return d
end
C.scales = scales
-- how the town's economy does: 1 a boom, 2 steady, 3 a standstill, 4 a decline
local function econ(t)
  local c = Town.scan(t)
  local week = S.st.day // 7
  if c.ecw == week then return c.ec end
  if S.Towns and S.Towns.gone(t) then c.ec, c.ecw = 4, week; return 4 end -- an abandoned town has no economy
  local w, e = Town.labour(t)
  local s = 44 + (w > 0 and e * 16 // w or 16) + (Town.rail(t) and 4 or 0) + (c.res >= 1500 and 4 or 0) + (S.st.seed + t.id * 37 + S.year() // 2 * 13) % 41 - 20
  local cv = S.st.civ
  if cv then
    if cv.hits and cv.hits[t.id] then s = s - 26 end
    for _, g in ipairs(cv.gw or {}) do if g.c == t.id and (g.q or 10) >= 4 then s = s + (g.e and WORK:get(g.k)[6] or 7) end end
  end
  if t.projects then s = s + C.localBonus(t, 'econ') end
  c.ec, c.ecw = s >= 66 and 1 or s >= 51 and 2 or s >= 39 and 3 or 4, week
  return c.ec
end
C.econ = econ
local wage0 = Town.wage
function Town.wage(t, base) local e = econ(t); return wage0(t, base) * (e == 1 and 118 or e == 3 and 88 or e == 4 and 75 or 100) // 100 end
-- does this mayor take: the country's order, the town's order and the man himself
local function takes(t)
  local lw, safe = law(t), scales(t).safe
  if lw >= 8 or safe >= 9 or hero().mayor == t.id then return false end
  local r = S.st.civ and S.st.civ.t[t.id]
  return S.hash(S.st.seed, t.id * 61 + (r and r.e or 0), 972) % 60 + (8 - lw) * 5 + (8 - safe) * 3 >= 44
end

-- ---------------------------------------------------------------- districts
local function wardRank(t, d)
  local n, s = t.wardBase or #t.cells, S.st.seed
  if n < 2 then return 0 end
  local r = S.hash(s, t.id, 981) % 100 < 45 and 1 or 2 + S.hash(s, t.id, 982) % (n - 1)
  local p = (r + S.hash(s, t.id, 983) % (n - 1)) % n + 1
  return d == r and 1 or d == p and -1 or 0
end
function C.ward(t, d)
  if d == 1 then return L('Центр', 'Centre') end
  local r = wardRank(t, d)
  return S.T(LIST:get(r > 0 and 'rich' or r < 0 and 'poor' or 'fair')[(S.hash(S.st.seed, t.id, 984) % 6 + d) % 6 + 1])
end
-- wealth, the state of the houses and order in a district, each 1..10
local function wardInfo(t, d)
  local sum, n, ruins, smoke, green, police, services = 0, 0, 0, 0, 0, 0, 0
  for i = (d - 1) * 36 + 1, min(#t.plots, d * 36) do
    local p = t.plots[i]
    local k = K.list[p & 63]
    if k then
      local cond = Town.condOf(p)
      if cond == 0 then ruins = ruins + 1 else sum, n = sum + cond, n + 1 end
      if cond>0 and Town.stageOf(p) == 0 then
        if K.retail(k) or k.id=='school' or k.id=='hospital' or k.id=='clinic' or k.id=='bank' or k.id=='post' then services=services+1 end
        if k.cat == 'prod' and k.jobs >= 8 then smoke = smoke + 1 elseif k.id == 'park' then green = 1 elseif k.id == 'police' then police = 1 end
      end
    end
  end
  local sc = scales(t)
  local wealth = clamp(3 + cls(t) + min(3, t.folk // max(Town.pop(t), 1) // 400) - sc.un // 3 + wardRank(t, d) * 3 + green - (smoke >= 3 and 1 or 0) - (ruins >= 8 and 2 or ruins >= 4 and 1 or 0), 1, 10)
  local clean=clamp(sc.clean+green*2-smoke-ruins//3,1,10)
  local safe=clamp(sc.safe+(wealth-5)//2+police,1,10)
  return {clean=clean,services=services,prestige=clamp((wealth+clean+safe+min(10,services*2))//4,1,10),
    wealth=wealth,cond=n>0 and sum//n or 1,safe=safe}
end
C.wardInfo = wardInfo
scr.wards = function()
  local t = Hero.town()
  local b = { { 'h', S.F(L('{1}: районы', '{1}: districts'), Town.name(t)) } }
  for d = 1, #t.cells do
    local m = wardInfo(t, d)
    b[#b+1]={'b',C.ward(t,d),function() U.openWard(d) end,L('На плане','Show on plan'),keep=6}
    b[#b + 1] = { 'bar', L('Достаток', 'Wealth'), m.wealth * 10, m.wealth }
    b[#b + 1] = { 'bar', L('Здания', 'Buildings'), m.cond * 10, m.cond }
    b[#b + 1] = { 'bar', L('Порядок', 'Order'), m.safe * 10, m.safe }
    b[#b+1]={'bar',L('Чистота','Cleanliness'),m.clean*10,m.clean}
    b[#b+1]={'bar',L('Престиж','Prestige'),m.prestige*10,m.prestige}
    b[#b+1]={'r',L('Мест услуг','Services'),tostring(m.services)}
    b[#b + 1] = { 'gap', 8 }
  end
  b[#b+1]={'s',L('Престиж района влияет на цену жилья и аренду. Нажмите название, чтобы открыть район.', 'Prestige affects property prices and rent. Tap a name to open the district.')}
  b[#b + 1] = { 'b', L('План города', 'Town plan'), function() U.home('place') end }
  return b
end

-- ---------------------------------------------------------------- scenes: one page reads them all
local function office() local c = S.st.civ; return c and c.of end
local function clerk()
  local j = hero().job
  local k = j and Town.at(S.st.towns[j.town], j.plot)
  return k and k.id == 'townhall' and j or nil
end
local function addDirt(v) local of, c = office(), civ(); if of then of.susp = clamp(of.susp + v, 0, 100) else c.dirt = clamp(c.dirt + v, 0, 100) end end
local function workOf(id) for _, g in ipairs(civ().gw) do if g.c == id and not g.e then return g end end end
local finish
local function push(g, n)   -- tenths of a point
  g.p = max(0, g.p + n)
  if g.p >= WORK:get(g.k)[2] * 10 and not g.e then finish(g) end
end
local function seize()
  local c = civ()
  local hu = c.hunt
  if not hu then return 0 end
  c.hunt = nil
  return lose(S.st.towns[hu[4]], hu[2], 'seized', 'gov')
end
local raze
local ACT = {
  keep = function() civ().keep = S.st.day end,
  warn = function() civ().warn = true end,
  clear = function(a) local q = civ().hits[a.c]; if q then q.left = max(1, q.left - 6) end end,
  loot = function(a, t)
    local n = min((6 + S.rnd(24)) * RATE, max(0, t.folk))
    S.pay({ t.id, 'folk' }, 'hero', n, 'loot')
    if S.rnd(4) == 1 then crime('loot', t.id, 60 * RATE, {'Мародёрство', 'Looting'}); return S.F(L('Нашли {1}. Потом вас нашёл патруль.', 'Found {1}. Then a patrol found you.'), S.money(n)) end
    return S.F(L('Нашли {1} в детской копилке.', 'Found {1} in a child\'s money box.'), S.money(n))
  end,
  folder = function(a, t)
    if takes(t) and S.rnd(2) == 1 then
      unseat(t); fame(t.id, 4)
      return L('Потянули за нитку и вытянули мэра. В городе новый мэр.', 'They pulled a thread and out came the mayor. The town has a new one.')
    end
  end,
  save = function(a, t) note({ 'Стройку отменили: жители отстояли зелень.', 'The works were cancelled: people saved the green.' }, t.id) end,
  raze = function(a, t) raze(t, a.i, a.k) end,
  hpay = function(a)
    local c = civ()
    local hu = c.hunt
    if not hu then return end
    local n = min(max(0, hero().cash), hu[2] // 5)
    S.pay('hero', 'world', n, 'bribe')
    if n >= hu[2] // 10 then c.hunt = nil; return S.money(n) .. L('. Фотографию он порвал. Обрывки забрал с собой.', '. He tore the photograph up. He took the scraps with him.') end
    hu[3] = S.st.day + 30
    return S.money(n) .. L('. Он пересчитал и поморщился: «Я ещё зайду».', '. He counted it and winced: "I will be back."')
  end,
  hgive = function() local n = seize(); return S.F(L('В казну вернулось {1}.', '{1} went back to the treasury.'), S.money(n)) end,
}
-- the page that waits first in the queue, and the town it is about
local function page() local q = S.st.scenes; local e = q and q[1]; return e and SC:get(e.id), e and e.a end
local function townOf(a) return S.st.towns[a and a.c or hero().town] end
local function say(v, a)
  local s = S.T(v)
  if not s:find('[{$]') then return s end
  local t = townOf(a)
  s = s:gsub('{?%$%d+}?', function(m) local n = tonumber(m:match('%d+')); return S.money(m:sub(1, 1) == '{' and big(t, n) or n * RATE) end)
  return (s:gsub('{(%a)}', function(k)
    if k == 'c' then return Town.name(t) end
    if k == 'm' then return a.s and S.money(a.s) or S.T(LIST:get('new')[a.k or 1]) end
    return a.w and S.T(WORK:get(a.w)[1]) or S.T(K.list[K.by.park].name)
  end))
end
-- do what an option says; answers the lines about what changed
local function apply(fx, a)
  local h, c, t = hero(), civ(), townOf(a)
  local of, out = c.of, {}
  local function line(pair, v) out[#out + 1] = S.T(pair) .. ' ' .. (type(v) == 'number' and (v > 0 and '+' or '') .. v or v) .. '.' end
  -- the body and fame: the one applier of 42_self; the treasury, the votes and the money of office are the hall's own
  S.Self.apply(fx, { as = { cash = '_', pay = '_' }, why = 'work', town = t })
  for k, v in pairs(fx) do
    if k == 'cash' then if v > 0 then gain(t, v * RATE) else lose(t, -v * RATE) end
    elseif k == 'treas' then
      v = big(t, v)
      if v > 0 then S.pay('world', { t.id, 'gov' }, v, 'grant') else v = -min(-v, max(0, t.gov)); S.pay({ t.id, 'gov' }, { t.id, 'folk' }, -v, 'works') end
      line({'Казна', 'Treasury'}, (v > 0 and '+' or '-') .. S.money(v > 0 and v or -v))
    elseif k == 'kick' then v = big(t, v); gain(t, v, 'bribe'); if of then of.took = of.took + v end
    elseif k == 'appr' then if of then of.appr = clamp(of.appr + v, 0, 100); line({'Одобрение', 'Approval'}, v) end
    elseif k == 'susp' or k == 'dirt' then addDirt(v); if v > 0 then out[#out + 1] = L('Об этом могут узнать.', 'People may find out.') end
    elseif k == 'votes' then if c.camp then c.camp.pts = c.camp.pts + v; line({'Голоса', 'Votes'}, v) end
    elseif k == 'honor' then c.honor = max(0, c.honor + v)
    elseif k == 'pay' then local j = clerk(); if j then j.plus = (j.plus or 0) + Hero.pay(t, j.tier, j.plot) * v // 100 end
    elseif k == 'work' then local g = workOf(t.id); if g then push(g, v * 10) end
    elseif k == 'e' then h.energy = max(0, h.energy - v)
    end
  end
  local s = fx.act and ACT[fx.act](a, t)
  if s then out[#out + 1] = s end
  return table.concat(out, ' ')
end
local function option(i)
  return { function(a) local d = page(); return say(d.o[i][1], a) end,
    function(a)
      local d = page()
      local o = d.o[i]
      local fx, text = o[2], o[3]
      local bad = fx.q and S.rnd(100) > clamp(fx.q[2] + Hero.q(fx.q[1]) * 8, 5, 95) or fx.w == 'susp' and (office() and office().susp or 0) > 20
        or fx.w == 'novet' and not (hero().vet or hero().army)
      if bad then local h = hero(); if fx.e then h.energy = max(0, h.energy - fx.e) end; fx, text = o[4], o[5] end
      local s = apply(fx, a)
      return (s .. ' ' .. (text and say(text, a) or '')):gsub('^ ', '')
    end,
    can = function(a)
      local d = page()
      local fx, h = d and d.o[i] and d.o[i][2], hero()
      if not fx then return end
      if fx.e and h.energy < fx.e + 4 then return L('Нет сил.', 'No strength left.') end
      if fx.c and h.cash < fx.c * RATE then return S.F(L('Не хватает денег: нужно {1}.', 'Not enough money: {1} needed.'), S.money(fx.c * RATE)) end
    end }
end
local OPTS = { option(1), option(2), option(3), option(4) }
local DEF = { t = function(a) local d = page(); return S.T(d.t or KIND:get(a.k)[1]) end,
  x = function(a) local d = page(); return say(d.x or KIND:get(a.k)[2], a) end,
  o = setmetatable({}, { __index = function(_, i) local d = page(); return d and d.o[i] and OPTS[i] or nil end }) }
for id in ('debate m1 m2 m3 m4 m5 m6 m7 m8 m9 m10 m11 m12 m13 m14 m15 g1 g2 g3 g4 g5 g6 omen come doom gwo gw1 gw2 gw3 green hunt'):gmatch('%S+') do Scene.def(id, DEF) end

-- ---------------------------------------------------------------- one page to name a sum, one to say "are you sure"
local pad = 0
local function padRows(b, limit) U.pad(b, limit // 100, function() return pad // 100 end, function(v) pad = v * 100 end) end
-- a = { title, text, label, fn }: fn answers the line to show, or nothing
local function sure(title, text, label, fn) U.ask(title, text, label, fn) end

-- ---------------------------------------------------------------- the hero's name in a town, and the vote
local function deposit(t) return (50 + cls(t) * 35) * RATE end
local function wantedIn(t) return S.Law and S.Law.wanted and S.Law.wanted(W.natOf(t)) or false end
local function checks(t)
  local h = hero()
  local need = (h.vet or h.army) and 35 or 45
  return {
    { L('аттестат школы', 'school certificate'), h.edu >= 1 },
    { S.F(L('известность {1} из {2}', 'fame {1} of {2}'), fame(t.id), need), fame(t.id) >= need },
    { L('полгода стажа', 'half a year of work'), h.shifts >= 156 },
    { L('живёте в этом городе', 'you live in this town'), h.home ~= nil and h.home.town == t.id },
    { L('нет судимости', 'no record'), not (h.traits and h.traits.record) },
    { L('нет дела в суде', 'no pending case'), not wantedIn(t) },
    { S.F(L('залог {1}', 'deposit {1}'), S.money(deposit(t))), h.cash >= deposit(t) } }
end
local function poll(t)
  local h, c = hero(), civ()
  local friends = 0
  for _, p in ipairs(h.pp) do if p.town == t.id and p.rel >= 50 and friends < 5 then friends = friends + 1 end end
  local score = clamp(fame(t.id) * 2 // 5 + h.edu * 5 + (Hero.q(5) + 5) * 2 + h.skill // 12 + friends * 3 - ((h.traits and h.traits.record) and 14 or 0)
    + (c.camp and c.camp.pts or 0), 5, 96)
  local r = c.t[t.id]
  return score * 100 // (score + 42 + S.hash(S.st.seed, t.id + (r and r.e or 0), 78) % 33)
end
local function fall(pair)
  local c, h = civ(), hero()
  c.camp = nil
  local of = c.of
  if not of then return end
  c.of, h.mayor, c.run = nil, nil, S.st.day
  unseat(S.st.towns[of.c])
  note(pair, 0)
  S.note(S.T(pair))
end
C.fall = fall
local function vote(c, cp)
  local h, t = hero(), S.st.towns[cp.c]
  c.camp, c.run = nil, S.st.day
  if h.town ~= cp.c then note({ 'Вас не было в городе в день выборов: вас не избрали.', 'You were not in town on election day and lost.' }, 0); return end
  c.camp = cp
  local share = clamp(poll(t) + S.rnd(11) - 6, 8, 94)
  c.camp = nil
  if share < 51 then
    fame(t.id, 5)
    note({ 'Выборы: набрано {1}% (нужно 51%). Укрепите известность!', 'The election: got {1}% (need 51%).' }, 0, share)
    return
  end
  if h.job then Hero.lose({ 'Вы оставили прежнюю работу: теперь вы мэр.', 'You have left your old job: you are the mayor now.' }) end
  unseat(t)
  h.mayor = t.id
  c.of = { c = t.id, left = 48, appr = clamp(share + 5, 45, 80), susp = 0, took = 0, terms = 0, next = S.st.day + 10, tax = 10, b = {}, away = 0, acc = 0, debt = 0 }
  note({ 'ПОБЕДА ({1}%)! Вы стали мэром: {2}.', 'ELECTED MAYOR ({1}%): {2}.' }, 0, share, Town.pair(t))
  S.Bio.mile('mayor', Town.pair(t))
end

-- ---------------------------------------------------------------- the town hall
scr.hall = function()
  local st, h, c = S.st, hero(), civ()
  local t = Hero.town()
  if h.mayor == t.id then return scr.office() end
  local b = { { 'h', L('Ратуша', 'Town Hall') .. ' · ' .. Town.name(t) } }
  if not Town.has(t, 'office') then
    local id = W.nearest(t.id, 'office')
    b[2] = { 't', L('Своей управы здесь нет: дела решают в ближайшем городе, где она стоит.', 'This place has no town hall of its own: its affairs are settled in the nearest town that has one.')
      .. (id and ' ' .. Town.name(st.towns[id]) .. '.' or '') }
    return b
  end
  local name, who = C.mayor(t)
  local f = fame(t.id)
  b[#b + 1] = { 'img', 100, function(g, x, y)
    S.Face.who(g, x, y, 0.8, who)
    U.bold(x + 100, y + 12, L('Мэр: ', 'Mayor: ') .. name, 20)
    U.text(x + 100, y + 44, L('Бюджет видят только', 'Only staff and the mayor'), 16); U.text(x + 100, y + 64, L('сотрудники ратуши и мэр.', 'see the budget.'), 16)
  end }
  b[#b + 1] = { 'bar', f < 0 and L('Дурная слава', 'A bad name') or L('Вас знают', 'Your fame'), f < 0 and -f or f }
  b[#b + 1] = { 'bar', L('Голоса за вас', 'Votes for you'), poll(t) }
  b[#b + 1] = { 'b', L('Выступить на площади', 'Speak in the square'), function()
    spend(120, 10); c.sp = st.day
    game('speech', { town = t.id, q = 5 }, function(score)
      if h.skill < 60 then h.skill = h.skill + 1 end
      S.note(S.F(L('Выступили на площади! Известность: {1}/100.', 'Spoke at the square! Fame: {1}/100.'), fame(t.id, 2 + score // 12)))
    end)
  end, L('2 ч, 10 сил', '2 h, 10 energy'), c.sp == st.day and L('Вы уже выступали сегодня — приходите завтра!', 'Already spoke today — try tomorrow!') or spendNo(120, 10) }
  local ads = (18 + cls(t) * 8) * RATE
  b[#b + 1] = { 'b', L('Листовки и газета', 'Leaflets and press'), function()
    c.ad = st.day; lose(t, ads, 'ads', 'biz')
    S.note(S.F(L('Предвыборные статьи в газете! Известность: {1}/100.', 'Published campaign ads! Fame: {1}/100.'), fame(t.id, 12)))
  end, S.money(ads), c.ad and st.day - c.ad < 3 and L('Листовки ещё висят — следующая партия через пару дней.', 'Leaflets are still up — next batch in a couple of days.') or spendNo(0, nil, ads) }
  local cp = c.camp
  if cp and cp.c == t.id then
    b[#b + 1] = { 't', S.F(L('Вы кандидат. До голосования дней: {1}. Выступайте, печатайте листовки, ждите дебатов.', 'You are a candidate. Days to the vote: {1}. Speak, print leaflets, wait for the debate.'), max(0, cp.day - st.day)) }
  else
    local list = checks(t)
    local no = cp and L('Вы уже кандидат в другом городе.', 'You are a candidate in another town already.') or h.mayor and L('Вы уже мэр.', 'You are already a mayor.')
      or c.run and st.day - c.run < 168 and S.F(L('Следующие выборы через {1} дн.', 'Next election in {1} days'), 168 - st.day + c.run)
    for _, k in ipairs(list) do if not no and not k[2] then no = L('Не выполнено условие: ', 'Condition not met: ') .. k[1] .. '.' end end
    b[#b + 1] = { 'b', L('Выдвинуться в мэры', 'Run for mayor'), function()
      sure(L('Выдвинуться в мэры?', 'Run for mayor?'), S.F(L('Кампания идёт 4 недели, в день выборов надо быть в городе. Сейчас за вас около {1}%, нужен 51%. При победе вы оставите нынешнюю работу.',
        'The campaign lasts 4 weeks and you must be in town on election day. Polls give you about {1}%, you need 51%. If you win, you leave your job.'), poll(t)), L('Выдвинуться', 'Run'), function()
        lose(t, deposit(t), 'deposit', 'gov')
        c.run, c.camp = st.day, { c = t.id, day = st.day + 28, pts = 0, deb = st.day + 12 }
        note({ 'Вы кандидат в мэры. Голосование через 4 недели, соперник — {1} {2}.', 'You are a candidate for mayor. The vote is in 4 weeks, your rival is {1} {2}.' }, 0, P.pairs(who))
      end)
    end, L('залог ', 'deposit ') .. S.money(deposit(t)), no or nil }
    b[#b + 1] = { 's', L('Что нужно кандидату', 'What a candidate needs') }
    for _, k in ipairs(list) do b[#b + 1] = { 's', (k[2] and '+ ' or '- ') .. k[1] } end
  end
  local g = { 'g', { L('Вакансии', 'Vacancies'), U.link('work') }, { L('Пожертвовать городу', 'Give to the town'), function() pad = 0; U.go('cvsum', 'gift') end }, { L('Великие стройки', 'Great works'), U.link('great') } }
  if clerk() then g[#g + 1] = { L('Как вы служите', 'How you serve'), U.link('stance') } end
  b[#b + 1] = g
  return b
end

-- ---------------------------------------------------------------- the mayor's office
-- key, name, per cent of the spending, what the voters feel for it, the buildings it pays for
local LINES = { { 'care', {'Больницы','Hospitals'}, 24, 3, 'clinic hospital' }, { 'edu', {'Школы и вузы','Schools'}, 20, 2, 'school college university' },
  { 'safe', {'Полиция, пожарные','Police and fire'}, 18, 2, 'police fire' }, { 'clean', {'Вода и уборка','Water and streets'}, 16, 2 },
  { 'road', {'Дороги','Roads'}, 10, 1 }, { 'social', {'Пособия и приюты','Benefits and shelters'}, 12, 3 },
  { 'keep', {'Содержание зданий','Upkeep of buildings'}, 8, 1, 'townhall post court club library stadium park station depot' } }
local function exists(t, ln)
  if not ln[5] then return true end
  for id in ln[5]:gmatch('%S+') do if Town.count(t, id) > 0 then return true end end
  return false
end
-- the hero-mayor's money for the upkeep of a kind of building, per cent of the usual; nil in other towns
function C.keep(t, k)
  local of = S.st.civ and S.st.civ.of
  if not (of and of.c == t.id) then return end
  for _, ln in ipairs(LINES) do
    if ln[5] and (' ' .. ln[5] .. ' '):find(' ' .. k.id .. ' ', 1, true) then return of.b[ln[1]] or 100, S.T(ln[2]) end
  end
end
local function lineCost(t, of, ln) return exists(t, ln) and rev(t) * 92 // 100 * ln[3] // 100 * (of.b[ln[1]] or 100) // 100 or 0 end
-- what the voters think of the budget, in tenths of a per cent a week
local function budgetMood(t, of)
  local n = 0
  for _, ln in ipairs(LINES) do
    if exists(t, ln) then n = n + ln[4] * ((of.b[ln[1]] or 100) - 100) // 10 elseif ln[1] == 'care' or ln[1] == 'edu' then n = n - 5 end
  end
  return n
end
local function salary(t) return S.wx(wage0(t, 1240)) end
C.salary = salary
-- every page of tabs keeps its own open tab: the town hall and the great works do not share one
local tab, tabKey, TABS = 1, 'office', { office = 1, great = 1 }
local function useTab(key) tabKey, tab = key, TABS[key] or 1 end
function C.tab(n, key) TABS[key or 'great'] = n end -- to open a page of tabs on the one asked for
local function tabs(names) return U.tabs(names, tab, function(k) tab = k; TABS[tabKey] = k end) end
local function scaleRows(b, t)
  local d = scales(t)
  b[#b + 1] = { 'bar', L('Медицина', 'Health care'), d.care * 10, d.care }
  b[#b + 1] = { 'bar', L('Чистота', 'Cleanliness'), d.clean * 10, d.clean }
  b[#b + 1] = { 'bar', L('Порядок', 'Safety'), d.safe * 10, d.safe }
  b[#b + 1] = { 'bar', L('Дороги', 'Roads'), d.road * 10, d.road }
end
-- the people of a town by age and means: counted from the homes, the work and the purse of the residents
local function census(b, t)
  local c, sc = Town.scan(t), scales(t)
  local pop = c.res
  local function r(k, n) return S.hash(S.st.seed, t.id, k, 3021) % n end
  local means = clamp(t.folk // max(pop, 1) // 15 - sc.un * 3, 0, 100)
  local poor = pop * clamp(52 - means * 9 // 20 + sc.un * 4, 4, 82) // 100
  local rich = min(pop - poor, pop * (15 + means * 3 // 2) // 1000)
  local kids, old = pop * (140 + r(1, 82) + means * 2 // 5) // 1000, pop * (105 + r(2, 85)) // 1000
  b[#b + 1] = { 'r', L('Дети и старики', 'Children and old'), kids .. ' / ' .. old }
  b[#b + 1] = { 'r', L('Бедные', 'Poor'), S.F(L('{1}, средние {2}, богатые {3}', '{1}, middling {2}, rich {3}'), poor, pop - poor - rich, rich) }
  b[#b + 1] = { 'r', L('За год', 'In a year'), S.F(L('родилось {1}, умерло {2}', 'born {1}, died {2}'), (pop - kids - old) * (8 + means // 10 + sc.care * 2 // 5) // 1000, pop * (4 + (10 - sc.care) * 4 // 5 + (10 - sc.clean) * 2 // 5) // 1000) }
  local was = S.st.civ and S.st.civ.pop and S.st.civ.pop[t.id]
  if was and was ~= pop then b[#b + 1] = { 'r', L('С начала года', 'Since New Year'), (pop > was and L('город вырос на ', 'the town has grown by ') or L('город опустел на ', 'the town has shrunk by ')) .. (pop > was and pop - was or was - pop) } end
end
local DECREE = { { 'care', {'Больницы: медицина','Hospitals: care'}, 220 }, { 'clean', {'Вода и уборка: чистота','Water and streets'}, 190 }, { 'safe', {'Патрули: безопасность','Patrols: safety'}, 190 } }
scr.office = function()
  useTab('office')
  local st, h, c = S.st, hero(), civ()
  local of = c.of
  local t = of and st.towns[of.c]
  if not of or h.town ~= of.c then return { { 'h', L('Мэрия', 'Town Hall') }, { 't', L('Кабинет мэра ждёт вас в вашем городе.', 'The mayor\'s office waits for you in your own town.') } } end
  local b = { { 'h', L('Мэрия: ', 'Town Hall: ') .. Town.name(t) }, { 's', S.F(L('казна {1} · одобрение {2}%', 'treasury {1} · approval {2}%'), S.money(t.gov), of.appr) },
    tabs({ L('Бюджет', 'Budget'), L('Стройка', 'Works'), L('Дела', 'Affairs'), L('Город', 'The town') }) }
  if tab == 1 then
    local sum = 0
    for _, ln in ipairs(LINES) do
      local lvl, cost = of.b[ln[1]] or 100, lineCost(t, of, ln)
      sum = sum + cost
      if exists(t, ln) then
        -- a scale from nothing to half as much again, in steps of five; every cut costs approval
        b[#b + 1] = { 'slide', S.T(ln[2]) .. ' · ' .. S.money(cost), lvl // 5 + 1, 31, function(v)
          v = (v - 1) * 5
          if v == lvl then return end
          of.b[ln[1]] = v
          if v < lvl then of.appr = max(0, of.appr - ((lvl - v) * 2 + 24) // 25) end
          Town.touch(t)
        end, lvl .. '%', '0%', '150%' }
      else b[#b + 1] = { 'r', S.T(ln[2]), L('в городе нет, люди ездят к соседям', 'none in town, people travel') } end
    end
    -- the town tax: 4 to 20 per cent, changed once a day
    b[#b + 1] = { 'slide', L('Налог', 'Tax'), of.tax - 3, 17, function(v)
      v = v + 3
      if v == of.tax then return end
      if of.tday == st.day then S.note(L('Налог меняют не чаще раза в день.', 'Taxes change at most once a day.')); return end
      local d = v - of.tax
      of.tax, of.tday = v, st.day
      of.appr = clamp(of.appr - (d > 0 and d * 2 or d), 0, 100)
      S.note(S.F(L('Городской налог изменён: {1}% (одобрение {2}%).', 'Local tax set to {1}% (approval {2}%).'), v, of.appr))
    end, of.tax .. '%', '4%', '20%' }
    if S.Towns and S.Towns.ntax then b[#b + 1] = { 's', S.F(L('Сверх городского берут налог страны — {1}%. Его назначает страна, не мэр.', 'On top of the town tax, the country takes {1}%. The country sets it, not the mayor.'), S.Towns.ntax(t)) } end
    local taxes = S.Towns and S.Towns.taxes and S.Towns.taxes(t, of.tax) or rev(t) * of.tax // 10
    b[#b + 1] = { 's', S.F(L('по плану: сборы {1} · расходы {2} · итог {3} в неделю', 'planned: taxes {1} · spending {2} · result {3} a week'), S.money(taxes), S.money(sum), S.money(taxes - sum)) }
    if S.Towns then S.Towns.ledger(b, t) end
    local md = budgetMood(t, of)
    b[#b + 1] = { 's', S.F(L('Настроение от бюджета: {1} десятых процента в неделю. Урежете деньги, и служб станет меньше.', 'Mood from the budget: {1} tenths of a per cent a week. Cut the money and there will be less service.'), md) }
  elseif tab == 2 then
    for kind, k in ipairs(K.list) do
      if k.pub and k.from <= S.year() and k.pop <= Town.pop(t) * 2 and k.need == nil then
        local have, cost = Town.count(t, k.id), Town.cost(t, k)
        -- the plan, the walls and the crew are chosen on the building pages, as for any building (99_build)
        b[#b + 1] = { 'b', S.T(k.name), function() U.go('project', { t = t.id, kinds = { k.id }, who = 'gov' }) end, (have > 0 and L('есть: ', 'have: ') .. have .. ' · ' or '') .. S.money(cost), t.gov < cost and L('В казне города не хватает средств.', 'The town treasury lacks the funds.') or nil }
      end
    end
    -- land for the town: a private ruin or a shut building, bought as it stands; what stands there stays
    local free, sale = 0, {}
    for i, p in ipairs(t.plots) do
      if p & 63 == 0 then free = free + 1
      elseif Town.ownerOf(p) == 0 and Town.stageOf(p) ~= 1 and (Town.condOf(p) == 0 or Town.stageOf(p) == 2) and not (S.Hall and S.Hall.razing(t, i)) then sale[#sale + 1] = i end
    end
    b[#b + 1] = { 'h', L('Земля для города', 'Land for the town') }
    b[#b + 1] = { 's', S.F(L('Пустых участков: {1}. Можно выкупить развалины и закрытые здания: они останутся как есть, снести или починить их можно потом.', 'Empty plots: {1}. Ruins and shut buildings can be bought: they stay as they are, to be pulled down or mended later.'), free) }
    for _, i in ipairs(sale) do
      local k, p = Town.at(t, i)
      local sum = Town.price(t, i)
      b[#b + 1] = { 'b', S.T(k.name) .. (Town.condOf(p) == 0 and L(' · развалины', ' · ruin') or L(' · закрыто', ' · shut')), function()
        U.ask(L('Выкупить для города?', 'Buy it for the town?'), S.T(k.name) .. ' · ' .. S.money(sum) .. L(' из казны.', ' from the treasury.'), L('Выкупить', 'Buy'), function()
          if t.gov < sum then return L('В казне не хватает денег.', 'The treasury is short of money.') end
          S.pay({ t.id, 'gov' }, { t.id, 'folk' }, sum, 'land')
          t.plots[i] = t.plots[i] & ~(3 << 16) | 1 << 16
          Town.touch(t)
          return L('Участок теперь городской. Здание на нём осталось как было.', 'The plot is the town\'s now. What stands on it stays as it was.')
        end)
      end, S.money(sum), t.gov < sum and L('В казне не хватает денег.', 'The treasury is short of money.') or nil }
    end
    b[#b + 1] = { 's', L('Распоряжения мэра: деньги из казны на полгода работ.', 'The mayor\'s orders: treasury money for half a year of works.') }
    for _, d in ipairs(DECREE) do
      local cost = big(t, d[3])
      local a = of.acts and of.acts[d[1]]
      b[#b + 1] = { 'b', S.T(d[2]), function()
        of.acts = of.acts or {}
        of.acts[d[1]] = { min(4, (a and a[1] or 0) + 2), 24 }
        S.pay({ t.id, 'gov' }, { t.id, 'folk' }, cost, 'works')
        of.appr = clamp(of.appr + (d[1] == 'safe' and -2 or 4), 0, 100)
        Town.touch(t)
        S.note(S.T(d[2]) .. ' ' .. scales(t)[d[1]] .. '/10 · -' .. S.money(cost) .. L(' казны', ' treasury'))
      end, S.money(cost), t.gov < cost and L('В казне города не хватает средств.', 'The town treasury lacks the funds.') or a and a[2] > 22 and L('Работы уже идут. Новое распоряжение — через две недели.', 'Work is under way. Next order in two weeks.') or nil }
    end
    b[#b + 1] = { 'g', { L('План города', 'Town plan'), function() U.home('place') end }, { L('Все здания', 'All buildings'), U.link('city') } }
  elseif tab == 3 then
    b[#b + 1] = { 'bar', L('Одобрение', 'Approval'), of.appr }
    b[#b + 1] = { 's', S.F(L('До выборов недель: {1} · жалованье {2} в нед. · срок {3} из 3', 'Weeks to the election: {1} · salary {2} a week · term {3} of 3'), of.left, S.money(salary(t)), of.terms + 1) }
    b[#b + 1] = { 'b', L('Принять горожан', 'Receive citizens'), function()
      spend(180); of.meet = st.day; of.appr = min(100, of.appr + 4); Hero.fx({ mood = -2 })
      S.note(L('Сорок человек, тридцать восемь просьб и одна благодарность.', 'Forty people, thirty-eight requests and one thank-you.'))
    end, L('3 ч · одобрение +4', '3 h · approval +4'), of.meet and st.day - of.meet < 7 and L('Приёмный день раз в неделю.', 'Reception is once a week.') or spendNo(180) }
    b[#b + 1] = { 'b', L('Просить денег у столицы', 'Ask the capital for money'), function()
      spend(120); of.grant = st.day
      if S.rnd(100) > 45 + Hero.q(5) * 6 then S.note(L('Столица ответила: «Держитесь».', 'The capital replied: "Hold on."')); return end
      local n = big(t, 120 + cls(t) * 110)
      S.pay('world', { t.id, 'gov' }, n, 'grant')
      S.note(S.F(L('Столица дала {1}.', 'The capital gave {1}.'), S.money(n)))
    end, L('2 ч', '2 h'), of.grant and st.day - of.grant < 84 and S.F(L('Просить можно раз в три месяца. Ещё {1} дн.', 'Once in three months. Wait {1} days.'), 84 - st.day + of.grant) or spendNo(120) }
    b[#b + 1] = { 'b', of.debt > 0 and L('Городской заём: осталось ', 'Town loan: left ') .. S.money(of.debt) or L('Взять городской заём ', 'Take a town loan of ') .. S.money(big(t, 600)), function()
      of.debt, of.dw = big(t, 690), big(t, 24)
      S.pay('world', { t.id, 'gov' }, big(t, 600), 'loan')
      S.note(S.F(L('Казна пополнена. Возврат по {1} в неделю, с процентами.', 'The treasury is refilled. Repay {1} a week, with interest.'), S.money(of.dw)))
    end, nil, of.debt > 0 and S.F(L('Гасится по {1} в неделю.', 'Repaid at {1} a week.'), S.money(of.dw or 0)) or nil }
    b[#b + 1] = { 'g', { L('Взять из казны себе', 'Take from the treasury'), function() pad = 0; U.go('cvsum', 'steal') end }, { L('Бежать за границу', 'Flee abroad'), U.link('flee') },
      { L('Пожертвовать городу', 'Give to the town'), function() pad = 0; U.go('cvsum', 'gift') end }, { L('Как вы служите', 'How you serve'), U.link('stance') },
      { L('Уйти в отставку', 'Resign'), function() sure(L('Уйти с поста мэра?', 'Resign as mayor?'), L('Следующие выборы не раньше чем через полгода.', 'No election for half a year.'), L('Уйти', 'Resign'), function() fall({ 'Вы ушли в отставку.', 'You resigned.' }); U.home('hero') end) end },
      { L('Великие стройки', 'Great works'), U.link('great') } }
    b[#b + 1] = { 's', L('Одобрение ниже 22%: совет снимет вас. Две недели вне города тоже стоят голосов.', 'Below 22% approval the council removes you. Two weeks out of town cost votes too.') }
  else
    scaleRows(b, t)
    local w, e = Town.labour(t)
    b[#b + 1] = { 'r', L('Жителей', 'People'), tostring(Town.pop(t)) }
    b[#b + 1] = { 'r', L('Ищут работу', 'Looking for work'), tostring(w - e) }
    b[#b + 1] = { 'r', L('Предприятий', 'Firms'), tostring(Town.scan(t).shops) }
    census(b, t)
    b[#b + 1] = { 'g', { L('План города', 'Town plan'), function() U.home('place') end }, { L('Полная сводка', 'All figures'), U.link('city') } }
  end
  return b
end

-- ---------------------------------------------------------------- the treasury in one's own pocket, and the border
local function steal(t, of, n)
  local part = n * 100 // max(1, t.gov)
  S.pay({ t.id, 'gov' }, 'hero', n, 'theft')
  of.took = of.took + n
  of.susp = min(100, of.susp + clamp(6 + part * 3 // 2, 7, 100))
  Hero.fx({ mood = -2 - part // 14 })
  if part >= 30 then of.appr = max(0, of.appr - part // 5) end
  note({ 'Казна: взято себе {1}.', 'The treasury: taken for yourself: {1}.' }, 0, S.money(n))
  return S.T(LIST:get('steal')[part >= 80 and 4 or part >= 30 and 3 or part >= 5 and 2 or 1])
end
local giftTo
scr.cvsum = function(m)
  local st, h, c = S.st, hero(), civ()
  local t = Hero.town()
  local of = c.of
  local b
  if m == 'steal' then
    if not of or of.c ~= t.id then return { { 'h', L('Взять из казны', 'Take from the treasury') }, { 't', L('Вы не мэр этого города.', 'You are not the mayor of this town.') } } end
    local treas = max(0, t.gov)
    b = { { 'h', L('Взять из казны', 'Take from the treasury') }, { 's', L('в казне ', 'in the treasury ') .. S.money(treas) },
      { 't', of.took > 0 and S.F(L('Вы уже взяли {1}. Сколько ещё?', 'You have already taken {1}. How much more?'), S.money(of.took)) or L('Сколько? Чем больше доля казны, тем быстрее её хватятся.', 'How much? The bigger the part of the treasury, the sooner it is missed.') } }
    padRows(b, treas)
    local part = pad * 100 // max(1, treas)
    b[#b + 1] = { 's', pad < 1 and ' ' or part >= 50 and L('Заметят почти сразу. Есть куда бежать?', 'Noticed almost at once. Have you a place to flee?') or part >= 15 and L('Заметят скоро', 'It will be noticed soon') or part >= 3 and L('Могут заметить', 'It may be noticed') or L('Потеряется в бумагах', 'It will be lost in the papers') }
    b[#b + 1] = { 'b', L('Взять ', 'Take ') .. S.money(pad), function()
      local n = pad
      sure(L('Взять ', 'Take ') .. S.money(n) .. '?', L('Деньги ваши, пока не пришла ревизия. Потом суд, а украденное заберут. За границей своей страны закон вас не достанет, но домой дороги не будет.', 'The money is yours until the audit. Then a trial, and what was stolen is taken back. Beyond the border of your country the law cannot reach you, but there will be no way home.'),
        L('Взять', 'Take'), function() pad = 0; return steal(t, of, min(n, max(0, t.gov))) end)
    end, nil, pad < 1 and L('Наберите сумму.', 'Enter the sum.') or nil }
  else
    local g = m == 'great' and giftTo
    b = { { 'h', g and S.T(WORK:get(g.k)[1]) or L('Пожертвовать городу', 'A gift to the town') }, { 's', L('у вас ', 'you have ') .. S.money(h.cash) },
      { 't', g and L('Ваши деньги ускорят стройку, а имя запишут в книгу дарителей.', 'Your money speeds the work up and your name goes into the book of donors.') or L('Хоть сто, хоть десять тысяч: сумму называете вы.', 'A hundred or ten thousand: you name the sum.') } }
    padRows(b, max(0, h.cash))
    b[#b + 1] = { 'b', L('Пожертвовать ', 'Give ') .. S.money(pad), function()
      local n = pad
      pad = 0
      if g then
        S.pay('hero', { g.c, 'biz' }, n, 'works')
        g.me = g.me + n // (40 * RATE)
        push(g, n * 10 // big(st.towns[g.c], 100))
        S.note(L('Деньги ушли в бетон. Вас записали в книгу дарителей.', 'The money went into concrete. You are in the book of donors.'))
      else
        S.pay('hero', { t.id, 'gov' }, n, 'gift')
        local r = rec(t.id)
        r.g = min(1000000000, (r.g or 0) + n)
        fame(t.id, clamp(n * 12 // rev(t), 1, 20))
        if of and of.c == t.id then of.appr = min(100, of.appr + clamp(n * 4 // rev(t), 0, 6)) end
        S.note(n * 2 >= rev(t) and L('Город помнит: ваше имя теперь на табличке.', 'The town remembers: your name is on a plaque now.') or L('На такой город это мелочь, но спасибо скажут.', 'A trifle for such a town, but they will say thanks.'))
      end
      U.back()
    end, nil, pad < 1 and L('Наберите сумму.', 'Enter the sum.') or nil }
  end
  return b
end
-- the nearest towns of other countries, one in each, three at most
local function havens(t)
  local best = {}
  for id, q in ipairs(S.st.towns) do
    if q.nat ~= t.nat then
      local d = W.dist(t.cells[1], q.cells[1])
      local o = best[q.nat or 1]
      if not o or d < o[2] then best[q.nat or 1] = { id, d } end
    end
  end
  local out = {}
  for _, o in pairs(best) do out[#out + 1] = o end
  table.sort(out, function(a, b) return a[2] < b[2] or a[2] == b[2] and a[1] < b[1] end)
  for k = 4, #out do out[k] = nil end
  return out
end
local fleeTo, fleeWay = 1, 1
local function fleeOdds(of, k) return clamp(({ 66, 84, 78 })[k] + (Hero.q(3) + Hero.q(6)) * 3 - of.susp * ({ 35, 20, 75 })[k] // 100, 5, 95) end
local function fare(t, k) return k == 1 and salary(t) * 3 or k == 2 and max(50 * RATE, hero().cash // 6) or 0 end
local function flee(t, of, to, k)
  local h, c = hero(), civ()
  local took = of.took
  local q = S.st.towns[to]
  spend(min(240, S.DAY - S.st.min))
  S.pay('hero', 'world', min(h.cash, fare(t, k)), 'fare')
  Hero.fx({ mood = -8 })
  local ok = S.rnd(100) <= fleeOdds(of, k)
  if ok then
    fall({ 'Мэр уехал и не вернулся. На столе остались ключи и недопитый чай.', 'The mayor left and did not return. Keys and half a cup of tea remain on the desk.' })
    fame(t.id, -60)
    if h.home and not h.home.own then h.home = nil end
    h.town, h.seen[to] = to, true
    if took > 0 then c.hunt = { W.natOf(t), took, S.st.day + 25 + S.rnd(40), t.id } end
    if S.Map then S.Map.center, S.Map.sel = nil, nil end
  else
    c.hunt = { W.natOf(t), took, 0, t.id }
    seize()
    fall({ 'Мэра сняли с границы вместе с чемоданом.', 'The mayor was taken off at the border together with the suitcase.' })
    fame(t.id, -40)
  end
  crime(took > 0 and 'embezzle' or 'flight', t.id, ok and took or 0, took > 0 and {'Казнокрадство', 'Embezzlement'} or {'Бегство с поста', 'Desertion of office'})
  U.home('place')
  if not ok then return S.T(LIST:get('way')[k][3]) end
  return S.F(L('Граница позади. {1}, {2}: новый город, старый чемодан. Закон прежней страны сюда не дотянется, но домой теперь нельзя: там суд.',
    'The border is behind you. {1}, {2}: a new town, an old suitcase. The law of the old country does not reach here, but you cannot go home now: a court is waiting.'), Town.name(q), W.natName(W.natOf(q)))
end
scr.flee = function()
  local h, of = hero(), office()
  local t = Hero.town()
  local b = { { 'h', L('Бежать за границу', 'Flee abroad') } }
  if not of or of.c ~= t.id then b[2] = { 't', L('Бежать надо из своего города.', 'You must flee from your own town.') }; return b end
  b[2] = { 's', S.F(L('при вас {1} · из казны {2}', 'you carry {1} · from the treasury {2}'), S.money(h.cash), S.money(of.took)) }
  local list = havens(t)
  if #list == 0 then b[3] = { 't', L('Других стран в этом мире не осталось. Бежать некуда.', 'No other countries are left in this world. There is nowhere to flee.') }; return b end
  if fleeTo > #list then fleeTo = 1 end
  b[#b + 1] = { 't', L('Куда', 'Where to') }
  local g = { 'g' }
  for k, o in ipairs(list) do local q = S.st.towns[o[1]]; g[#g + 1] = { Town.name(q) .. ', ' .. W.natName(W.natOf(q)), function() fleeTo = k end, fleeTo == k } end
  b[#b + 1] = g
  b[#b + 1] = { 't', L('Как', 'How') }
  local ways = LIST:get('way')
  for k = 1, 3 do
    local f = fare(t, k)
    b[#b + 1] = { 'b', (fleeWay == k and '[x] ' or '[  ] ') .. S.T(ways[k][1]), function() fleeWay = k end, f > 0 and S.money(f) or L('бесплатно', 'free') }
    b[#b + 1] = { 's', S.T(ways[k][2]) .. ' ' .. L('Удача: ', 'Luck: ') .. odds(fleeOdds(of, k)) .. '.' }
  end
  local to, k = list[fleeTo][1], fleeWay
  b[#b + 1] = { 'b', L('Бежать', 'Flee'), function()
    sure(L('Бежать?', 'Flee?'), Town.name(S.st.towns[to]) .. '. ' .. S.F(L('Удача: {1}. Домой вернуться будет нельзя: там суд. Если поймают, деньги заберут.', 'Luck: {1}. You will not be able to come home: a court waits there. If you are caught, the money is taken.'), odds(fleeOdds(of, k))),
      L('Бежать', 'Flee'), function() return flee(t, of, to, k) end)
  end, nil, h.cash < fare(t, k) and S.F(L('Не хватает денег: нужно {1}.', 'Not enough money: {1} needed.'), S.money(fare(t, k))) or nil }
  return b
end

-- ---------------------------------------------------------------- in office: honest or not
scr.stance = function()
  local c, t = civ(), Hero.town()
  local of, j = c.of, clerk()
  local b = { { 'h', L('Как вы служите', 'How you serve') } }
  if not of and not j then b[2] = { 't', L('Вы не служите в управе.', 'You do not serve at a town hall.') }; return b end
  local list = LIST:get('stance')
  local inc = of and (20 + cls(t) * 15) * RATE or (4 + cls(t) * 3 + (j and j.tier or 1) * 4) * RATE
  for k = 1, 3 do
    b[#b + 1] = { 'b', (c.st == k and '[x] ' or '[  ] ') .. S.T(list[k][1]), function() c.st = k end, k == 3 and '+' .. S.money(inc) .. L(' в нед.', ' a week') or nil }
    b[#b + 1] = { 's', S.T(list[k][2]) }
  end
  b[#b + 1] = { 'bar', L('Следы', 'Traces'), of and of.susp or c.dirt }
  local lw = law(t)
  b[#b + 1] = { 's', (c.st == 1 and j and S.F(L('До прибавки недель: {1}. ', 'Weeks to the rise: {1}. '), max(1, 12 - c.honor)) or '')
    .. L('Порядок в стране: ', 'Order in the country: ') .. (lw <= 3 and L('слабый', 'weak') or lw <= 7 and L('так себе', 'so-so') or L('строгий', 'strict')) .. L('. Чем он строже, тем быстрее находят следы.', '. The stricter it is, the sooner traces are found.') }
  return b
end
local function service(c, h)
  local of, j = c.of, clerk()
  if not of and not j then c.dirt, c.honor = max(0, c.dirt - 1), 0; return end
  local t = S.st.towns[of and of.c or j.town]
  if c.st == 3 then
    local n = of and (20 + cls(t) * 15) * RATE or (4 + cls(t) * 3 + j.tier * 4) * RATE
    n = min(n, max(0, t.biz))
    S.pay({ t.id, 'biz' }, 'hero', n, 'bribe')
    c.honor = 0
    if of then of.susp, of.took = min(100, of.susp + 3), of.took + n else c.dirt = min(100, c.dirt + 3) end
  elseif c.st == 1 then
    c.honor = c.honor + 1
    if of then of.susp = max(0, of.susp - 1); if c.honor % 2 == 0 then of.appr = min(100, of.appr + 1) end
    else
      c.dirt = max(0, c.dirt - 2)
      if c.honor >= 12 then
        c.honor = 0
        j.plus = (j.plus or 0) + Hero.pay(t, j.tier, j.plot) * 6 // 100
        fame(t.id, 4)
        note({ 'Служба: за честную службу прибавили жалованье.', 'Service: a rise for honest service.' }, 0)
      end
    end
  else c.dirt = max(0, c.dirt - 1) end
  if j and c.dirt > 8 and S.rnd(1000) <= c.dirt * (11 + law(t) * 2) // 10 then
    local sum = (60 + c.dirt * 2) * RATE
    c.dirt = 0
    Hero.lose({ 'Проверка нашла следы взяток: вы уволены, назначен суд.', 'An inspection found traces of bribes: you are dismissed and face a trial.' })
    crime('corrupt', t.id, sum, {'Взятки', 'Corruption'})
    return
  end
  if S.st.day >= (c.gnext or 0) and h.town == t.id then
    local d = of and of.susp or c.dirt
    local k = d >= 22 and S.rnd(2) == 1 and 'g5' or c.st == 1 and S.rnd(4) == 1 and 'g6' or 'g' .. S.rnd(4)
    if k ~= c.glast and S.fresh(k, 3) and Scene.push(k, { c = t.id }) then S.fresh(k, 0, true); c.glast = k end
    c.gnext = S.st.day + 18 + S.rnd(16)
  end
end

-- ---------------------------------------------------------------- the mayor's week
local function mayorWeek(c, of, h)
  local st = S.st
  local t = st.towns[of.c]
  local gov, folk = { t.id, 'gov' }, { t.id, 'folk' }
  for k, a in pairs(of.acts or {}) do a[2] = a[2] - 1; if a[2] <= 0 then of.acts[k] = nil; Town.touch(t) end end
  -- the budget is real money: more service is more pay to the residents, a cut stays in the treasury; so does the tax
  local d = 0 -- the tax itself is taken in 30_town money() at the mayor's rate
  for _, ln in ipairs(LINES) do d = d - (lineCost(t, of, ln) - lineCost(t, { b = {} }, ln)) end
  if d > 0 then S.pay(folk, gov, min(d, max(0, t.folk)), 'tax') elseif d < 0 then S.pay(gov, folk, min(-d, max(0, t.gov)), 'services') end
  if of.debt > 0 then
    local n = min(of.dw, of.debt, max(0, t.gov))
    S.pay(gov, 'world', n, 'loan'); of.debt = of.debt - (n > 0 and n or of.dw)
    if of.debt < 0 then of.debt = 0 end
  end
  local a = of.tax >= 16 and -5 or of.tax >= 13 and -2 or of.tax <= 6 and 2 or 0
  of.acc = of.acc + budgetMood(t, of)
  a = a + of.acc // 10; of.acc = of.acc % 10
  if of.appr > 65 then a = a - 1 end   -- people get used to good things
  if h.town ~= of.c then of.away = of.away + 1; if of.away >= 2 then a = a - 4 end else of.away = 0 end
  of.susp = max(0, of.susp - 1)
  if of.susp > 8 and S.rnd(100) <= of.susp // 3 + min(10, of.took * 20 // rev(t)) then
    local took = of.took
    if h.town == of.c or W.natOf(Hero.town()) == W.natOf(t) then
      c.hunt = { W.natOf(t), took, 0, t.id }
      if not S.Law then seize() end
    elseif took > 0 then c.hunt = { W.natOf(t), took, st.day + 25 + S.rnd(40), t.id } end
    fall({ 'Ревизия нашла следы взяток. Назначен суд.', 'Auditors found traces of bribes. A trial is set.' })
    crime(took > 0 and 'embezzle' or 'corrupt', t.id, took, took > 0 and {'Казнокрадство', 'Embezzlement'} or {'Взятки', 'Corruption'})
    return
  end
  if st.day >= of.next and h.town == of.c then
    -- every page of the office once, then all of them again
    local used = c.ms or 0
    if used == 32767 then used = 0 end
    local i = S.rnd(15)
    while used >> (i - 1) & 1 == 1 do i = i % 15 + 1 end
    if Scene.push('m' .. i, { c = of.c }) then c.ms, of.next = used | 1 << (i - 1), st.day + (st.detail == 3 and 14 or 28) + S.rnd(21) end
  end
  if t.gov < rev(t) // 4 then
    a = a - 6
    note({ 'Мэрия: казна пуста ({1}): службам не платят, чистота и рейтинг падают.', 'Town Hall: empty treasury ({1}): services go unpaid, cleanliness and approval drop.' }, 0, S.money(t.gov))
  else
    local ev = S.rnd(100)
    if ev <= 8 then a = a - 4; note({ 'Мэрия: прорвало коллектор: улицы в грязи, одобрение -4%.', 'Town Hall: a sewer main burst: muddy streets, approval -4%.' }, 0)
    elseif ev >= 92 then
      local n = big(t, 130)
      S.pay('world', gov, n, 'fair'); a = a + 3
      note({ 'Мэрия: ярмарка принесла казне {1}, одобрение +3%.', 'Town Hall: the fair brought the treasury {1}, approval +3%.' }, 0, S.money(n))
    end
  end
  of.appr = clamp(of.appr + a, 0, 100)
  if of.appr < 22 then fall({ 'Совет выразил недоверие: вы больше не мэр.', 'The council voted no confidence: you are no longer mayor.' }); return end
  S.pay(gov, 'hero', min(salary(t), max(0, t.gov)), 'wages')
  of.left = of.left - 1
  if of.left > 0 then return end
  local share = clamp(of.appr * 82 // 100 + 8 - of.susp // 4 + S.rnd(9) - 5, 5, 92)
  of.terms = of.terms + 1
  if of.terms >= 3 then fall({ 'Три срока позади: по закону больше нельзя. Город благодарит вас.', 'Three terms are the legal limit. The town thanks you.' })
  elseif share >= 51 then of.left = 48; note({ 'Выборы: вас переизбрали, {1}%.', 'The election: re-elected with {1}%.' }, 0, share)
  else fall({ 'Срок окончен, выборы проиграны.', 'The term is over and the election lost.' }) end
end
-- a mayor of another town who takes: one day he empties the treasury and crosses the border, where his country's
-- law cannot reach him. The money goes with him: it is spent among the people of the town he fled to
local function npcFlight(c, h)
  local st = S.st
  local t = st.towns[S.rnd(3) == 1 and h.town or S.rnd(#st.towns)]
  if h.mayor == t.id or not Town.has(t, 'office') or t.gov < rev(t) * 2 or not takes(t) then return end
  local to = havens(t)[1]
  if not to then return end
  local q = st.towns[to[1]]
  local _, who = C.mayor(t)
  local a, b = P.pairs(who)
  local n = t.gov // 3 + S.rnd(max(1, t.gov // 3))
  S.pay({ t.id, 'gov' }, { q.id, 'folk' }, n, 'theft')
  unseat(t)
  local _, new = C.mayor(t)
  local x, y = P.pairs(new)
  c.fled = { n = who.n, s = who.s, c = t.id, to = q.id, sum = n, day = st.day }
  note({ '{1}: мэр {2} {3} взял из казны {4} и уехал за границу, в {5}. Закон своей страны его там не достанет. Новый мэр: {6} {7}.',
    '{1}: mayor {2} {3} took {4} from the treasury and left for {5}, across the border. The law of his country cannot reach him there. The new mayor: {6} {7}.' }, 0, Town.pair(t), a, b, S.money(n), Town.pair(q), x, y)
end

-- ---------------------------------------------------------------- disasters
local function fitsLand(t, w)
  if w == 'big' then return Town.pop(t) >= 600 end
  if w == 'rare' then return S.hash(S.st.seed, t.id, 771) % 4 == 0 end
  if w == 'rail' then return not Town.rail(t) end
  return w == '' or W.around(t, w) > 0
end
local function strike(c, h, e)
  local st = S.st
  local t = st.towns[e.c]
  local d = KIND:get(e.k)
  local here = h.town == t.id and not h.jail
  local pop = Town.pop(t)
  c.hits[t.id] = { k = e.k, y = S.year(), n = pop, left = d[3] }
  Town.leave(t, pop * (100 - d[4]) // 100)
  -- the buildings: one in four is shut, some of those are ruins; the rest are the worse for it
  local hurt = false
  for i = 1, #t.plots do
    local p = t.plots[i]
    local k = K.list[p & 63]
    if k and Town.stageOf(p) == 0 then
      local r = S.hash(st.seed, st.day, t.id * 1000 + i, 772) % 100
      local mine = Town.ownerOf(p) == 2 or h.home and h.home.town == t.id and h.home.plot == i or h.job and h.job.town == t.id and h.job.plot == i
      if mine then hurt = Town.ownerOf(p) == 2 or hurt; t.plots[i] = Town.setCond(p, max(1, Town.condOf(p) - 3 - r % 4))
      elseif r < 25 and k.id ~= 'townhall' and (Town.scan(t).n[p & 63] or 0) > 1 then
        Town.close(t, i, 'doom')
        if r < 9 then t.plots[i] = Town.setCond(t.plots[i], 0) end
      else t.plots[i] = Town.setCond(p, max(1, Town.condOf(p) - 1 - r % 3)) end
    end
  end
  Town.touch(t)
  note({ '{1}: {2}. Город в руинах на много месяцев: половина учреждений закрыта, нужны руки, а цены и люди злые.', '{1}: {2}. The town lies in ruins for many months: half of the offices are closed, hands are needed, prices and people are angry.' }, 0, d[1], Town.pair(t))
  if hurt then note({ 'Потери: {1}. Ваше здание повреждено.', 'Losses: {1}. Your building is damaged.' }, 0, Town.pair(t)) end
  if not here then return end
  if c.warn then c.warn = nil; fame(t.id, 15) end
  if not (c.keep and st.day - c.keep < 15) then
    local n = min(h.cash // 5, 150 * RATE)
    if n > 0 then S.pay('hero', { t.id, 'folk' }, n, 'lost'); note({ 'Потери: под завалом осталось {1}.', 'Losses: left under the rubble: {1}.' }, 0, S.money(n)) end
  end
  if S.rnd(100) <= d[5] then Hero.fx({ health = -min(h.health - 4, 14 + S.rnd(16)) }, 'doom') end
  if S.rnd(100) <= 2 then h.health = 0; h.hurt = { doom = 100 }; return end
  Scene.push('doom', { c = t.id, k = e.k })
end
local function doom(c, h)
  local st = S.st
  for id, q in pairs(c.hits) do q.left = q.left - 1; if q.left <= 0 then c.hits[id] = nil; Town.touch(st.towns[id]) end end
  local q = c.hits[h.town]
  if q and not q.met and q.left > 20 and q.day ~= st.day and not h.jail and not h.army then q.met = true; Scene.push('come', { c = h.town }) end
  if c.plan or st.day < 140 or S.rnd(64) > 1 then return end
  local id = S.rnd(7) == 1 and h.town or S.rnd(#st.towns)
  local t = st.towns[id]
  if c.hits[id] or Town.pop(t) < 40 then return end
  local k = S.rnd(KIND.n)
  if not fitsLand(t, KIND:get(k)[6]) then return end
  c.plan = { k = k, c = id, d = st.day + 7 + S.rnd(7) }
  if id == h.town and S.rnd(3) > 1 and not h.jail and not h.army then Scene.push('omen', { c = id }) end
end
-- the ruins of a town in words: "Tsunami, 1931", and what happened
function C.ruin(t)
  local q = S.st.civ and S.st.civ.hits[t.id]
  if not q then return end
  local d = KIND:get(q.k)
  return S.T(d[1]) .. ', ' .. q.y, say(d[2], { c = t.id }) .. S.F(L(' До беды здесь жили {1} чел.', ' Before that {1} people lived here.'), q.n)
end

-- ---------------------------------------------------------------- great works
local ORDER = 'rail road dam light mast air stat park star bridge canal cathedral opera zoo metro tv'
local function fits(t, k)
  local w = WORK:get(k)
  if S.year() < w[4] or not fitsLand(t, w[5]) then return false end
  for _, g in ipairs(civ().gw) do if g.c == t.id and (g.k == k or not g.e) then return false end end
  if k == 'rail' then for _, r in ipairs(W.roadsOf(t.id)) do if Town.rail(S.st.towns[r[1] == t.id and r[2] or r[1]]) then return true end end return false end
  return true
end
local function start(t, k)
  local c = civ()
  local g = { k = k, c = t.id, p = 0, y = S.year(), me = 0 }
  c.gw[#c.gw + 1] = g
  note({ 'Великая стройка: {1}, {2}. Работы начались.', 'Great works: {1}, {2}. The work has begun.' }, 0, WORK:get(k)[1], Town.pair(t))
  return g
end
finish = function(g)
  local st, h = S.st, hero()
  local t = st.towns[g.c]
  local w = WORK:get(g.k)
  g.e = S.year()
  if g.k == 'rail' then
    -- the rails are real: the road to the nearest neighbour on the railway becomes a railway, and a station follows
    for _, r in ipairs(W.roadsOf(t.id)) do
      if r[4] ~= 1 and Town.rail(st.towns[r[1] == t.id and r[2] or r[1]]) then r[4] = 1; break end
    end
    W.nets = nil; W.reach(-1)
    if S.Map and S.Map.forget then S.Map.forget() end
  end
  Town.touch(t)
  if g.me >= 25 then
    g.nm = true
    fame(t.id, 25); Hero.fx({ mood = 20 })
    note({ 'Достроено: {1}, {2}. На плите ваше имя.', 'Completed: {1}, {2}. Your name is on the plaque.' }, 0, w[1], Town.pair(t))
  end
  note({ 'Великая стройка: {1}, {2}: открыто. Теперь здесь {3}.', 'Great works: {1}, {2}: open. Now there is {3}.' }, 0, w[1], Town.pair(t), w[3])
  if h.town == t.id and not h.jail and not h.army then Scene.push('gwo', { c = t.id, w = g.k }) end
end
-- a finished work wants keeping: about a thirtieth of its price a year, from the country, or the town when the country
-- cannot. Unpaid, it loses a step every six weeks and below 4/10 it gives nothing; paid again, it is mended a step a month
local function keepOf(g) return WORK:get(g.k)[2] * big(S.st.towns[g.c], 100) // 1500 end
C.keepWork = keepOf
local function keepUp(c)
  local st = S.st
  local wk = st.day // 7
  for _, g in ipairs(c.gw) do
    if g.e then
      local t = st.towns[g.c]
      local fee, acc = keepOf(g), S.Towns.stateAcc and S.Towns.stateAcc(t)
      local paid = acc and st.towns[acc[1]].state >= fee and acc or t.gov >= fee and { t.id, 'gov' }
      g.q = g.q or 10
      if paid then
        S.pay(paid, { t.id, 'folk' }, fee, 'upkeep')
        if g.q < 10 and wk % 4 == 0 then g.q = g.q + 1 end
      elseif wk % 6 == 0 and g.q > 0 then
        g.q = g.q - 1
        if g.q == 3 then note({ 'Великая стройка в упадке: {1}, {2}. Денег на содержание нет, и толку от неё больше никакого.', 'A great work has fallen into decay: {1}, {2}. There is no money to keep it and it is no use any more.' }, 0, WORK:get(g.k)[1], Town.pair(t)) end
      end
    end
  end
end
local function works(c, h)
  local st = S.st
  keepUp(c)
  for _, g in ipairs(c.gw) do
    if not g.e then
      local t = st.towns[g.c]
      -- the country builds; the town gives a twentieth of its treasury a week while the work goes on
      -- the country pays for the work out of its treasury (97_state); the town adds only when the country cannot
      local acc = S.Towns.stateAcc and S.Towns.stateAcc(t)
      local part = big(t, 100) // 20
      if acc and S.st.towns[acc[1]].state >= part then S.pay(acc, 'world', part, 'works')
      elseif t.gov > 0 then S.pay({ t.id, 'gov' }, 'world', t.gov // 20, 'works') end
      push(g, (5 + cls(t) * 2) * (c.hits[g.c] and 3 or 10) // 10)
    end
  end
  if st.day < c.next then return end
  c.next = st.day + 420 + S.rnd(420)
  local open = 0
  for _, g in ipairs(c.gw) do if not g.e then open = open + 1 end end
  if open >= 3 or #c.gw >= 24 then return end
  for _ = 1, 6 do
    local t = st.towns[S.rnd(5) <= 2 and h.town or S.rnd(#st.towns)]
    local n, k = S.rnd(16), nil
    for id in ORDER:gmatch('%S+') do n = n - 1; if n == 0 then k = id end end
    if fits(t, k) then start(t, k); return end
  end
end
local function sign(g, k, x, y)
  local w = WORK:get(k)
  for _, q in ipairs(w.sign) do
    local p = {}
    for i = 1, #q, 2 do p[i], p[i + 1] = x + q[i], y + q[i + 1] end
    g:polyline(p)
  end
  for _, q in ipairs(w.solid) do U.fill(x + q[1], y + q[2], q[3], q[4]) end
end
local SCALE = { care = {'медицина','health care'}, clean = {'чистота','cleanliness'}, safe = {'порядок','safety'}, road = {'дороги','roads'} }
-- what a finished work changes, told plainly: the town's trade, one of its scales, the railway
local function gives(k)
  local w = WORK:get(k)
  local s = S.T(w[3]) .. '. ' .. S.F(L('Хозяйство города пойдёт лучше, заработки в нём вырастут ({1} к хозяйству).', 'The town\'s trade will do better and its wages will rise ({1} to the economy).'), '+' .. w[6])
  if w[7] then s = s .. ' ' .. S.F(L('Город: {1} {2} из 10.', 'The town: {1} {2} of 10.'), S.T(SCALE[w[7]]), (w[8] > 0 and '+' or '') .. w[8]) end
  if k == 'rail' then s = s .. ' ' .. L('Дорога к соседнему городу на железной дороге станет рельсами: поезд, вокзал, дешёвый путь.', 'The road to the next town on the railway becomes rails: a train, a station, cheap travel.') end
  return s
end
local gsel
scr.great = function()
  useTab('great')
  local st, h, c = S.st, hero(), civ()
  local t = Hero.town()
  local b = { { 'h', L('Великие стройки', 'Great works') }, { 's', L('то, что остаётся на карте', 'what stays on the map') },
    { 'img', 66, function(g, x, y, w)
      local k = 0
      for id in ('dam light crane mast star stat park'):gmatch('%S+') do sign(g, id, x + 34 + k * 64, y + 36); k = k + 1 end
      U.fill(x, y + 60, w, 2)
    end } }
  local g = gsel and c.gw[gsel]
  if g then
    local w = WORK:get(g.k)
    local gt = st.towns[g.c]
    b[#b + 1] = { 't', S.T(w[1]) .. (g.nm and ' «' .. Hero.name() .. '»' or '') .. ' · ' .. Town.name(gt) .. (g.e and L(' · открыто в ', ' · opened in ') .. g.e or L(' · начато в ', ' · begun in ') .. g.y) }
    b[#b + 1] = { 'bar', L('Готово', 'Ready'), g.e and 100 or min(99, g.p * 10 // w[2]) }
    b[#b + 1] = { 't', L('Когда достроят: ', 'When it is done: ') .. gives(g.k) }
    b[#b + 1] = { 'r', L('Вся стройка стоит', 'The whole work costs'), S.money(w[2] * big(gt, 100)) }
    if g.e then
      b[#b + 1] = { 'r', L('Содержание', 'Upkeep'), S.money(keepOf(g)) .. L(' в нед.', ' a week') }
      b[#b + 1] = { 'bar', L('Состояние', 'Condition'), (g.q or 10) * 10, g.q or 10 }
      if (g.q or 10) < 4 then b[#b + 1] = { 's', L('В упадке: пока не починят, толку от неё нет.', 'Decayed: no use until it is mended.') } end
    end
    b[#b + 1] = { 'r', L('Ваших смен и вкладов', 'Your shifts and gifts'), g.me .. L(' из 25', ' of 25') }
    b[#b + 1] = { 's', g.me >= 25 and L('Ваше имя выбьют на плите: известность в городе и гордость на всю жизнь.', 'Your name will be cut on the plaque: fame in the town and pride for life.')
      or S.F(L('Каждая смена и каждые {1} пожертвований считаются за одно. Наберётся 25, и ваше имя выбьют на плите: известность в городе и гордость на всю жизнь.', 'Every shift and every {1} given count as one. At 25 your name is cut on the plaque: fame in the town and pride for life.'), S.money(40 * RATE)) }
    if not g.e then
      local pay = (6 + cls(gt)) * RATE
      b[#b + 1] = { 'b', L('Отработать смену', 'Work a shift'), function()
        spend(300, 26); g.day = st.day; g.me = g.me + 1
        S.pay({ gt.id, 'gov' }, 'hero', min(pay, max(0, gt.gov)), 'wages')
        if h.skill < 40 then h.skill = h.skill + 1 end
        S.note(S.F(L('Смена на стройке: +{1}. ', 'A shift on the site: +{1}. '), S.money(pay)) .. S.T(LIST:get('shift')[S.rnd(3)]))
        push(g, 15)
        if not g.e and S.rnd(5) == 1 then Scene.push('gw' .. S.rnd(3), { c = g.c, w = g.k }) end
      end, L('5 ч', '5 h'), h.town ~= g.c and L('Стройка в другом городе: ', 'The site is in another town: ') .. Town.name(gt) .. '.' or g.day == st.day and L('Смена уже отработана.', 'You have worked your shift.') or spendNo(300, 30) }
      b[#b + 1] = { 'b', L('Дать денег на стройку', 'Give money to the works'), function() pad, giftTo = 0, g; U.go('cvsum', 'great') end }
    end
    b[#b + 1] = { 'b', L('Все стройки', 'All the works'), function() gsel = nil end }
    return b
  end
  -- the works the country and the town pay for out of their treasuries (97_state) are the third tab of the same page
  b[#b + 1] = tabs({ L('Идут и стоят', 'Built and building'), L('Предложить', 'Propose'), L('Страна и город', 'Country and town') })
  if tab > 3 then tab = 1 end
  if tab == 3 then
    local w = scr.works and scr.works() or {}
    for k = 2, #w do b[#b + 1] = w[k] end
    return b
  end
  if tab == 1 then
    b[#b + 1] = { 's', L('Великая стройка строится раз и навсегда: дорога, плотина, маяк, обсерватория. Платят город и страна, работа идёт год-три. Готовая стройка навсегда делает город богаче, а иная ещё чище, здоровее или спокойнее. Вы можете помочь сменой (платят из казны города, растёт умение) или деньгами: стройка пойдёт быстрее, а самым усердным выбивают имя на плите.', 'A great work is built once and for good: a highway, a dam, a lighthouse, an observatory. The town and the country pay, and the work takes one to three years. A finished work makes the town richer for good, and some also make it cleaner, healthier or safer. You can help with a shift (paid from the town treasury, and your skill grows) or with money: the work goes faster, and the most devoted get their name cut on the plaque.') }
    if #c.gw == 0 then b[#b + 1] = { 't', L('Пока никто ничего великого не строит. Раз в год-два за такое берётся страна, а можно предложить самому.', 'Nobody is building anything great yet. Once in a year or two the country starts, or you may propose it yourself.') } end
    for k = #c.gw, 1, -1 do
      local q = c.gw[k]
      local w = WORK:get(q.k)
      b[#b + 1] = { 'b', S.T(w[1]) .. ' · ' .. Town.name(st.towns[q.c]), function() gsel = k end, q.e and L('с ', 'since ') .. q.e or min(99, q.p * 10 // w[2]) .. '%' }
    end
  else
    local cost = 600 * RATE
    b[#b + 1] = { 't', Town.name(t) .. S.F(L('. Чертежи и хлопоты оплачиваете вы: {1}. Саму стройку оплачивают город и страна год-три. Быстрее, если помогать.', '. You pay for the drawings and the papers: {1}. The town and the country pay for the work itself, one to three years. Faster if you help.'), S.money(cost)) }
    local no = workOf(t.id) and L('Город уже строит. Две великие стройки сразу он не потянет.', 'The town is already building. It cannot carry two great works at once.')
      or h.mayor ~= t.id and fame(t.id) < 25 and L('Вас выслушают, когда будут знать: нужна известность 25.', 'They will listen when they know you: fame 25 is needed.') or spendNo(0, nil, cost)
    for k in ORDER:gmatch('%S+') do
      if fits(t, k) then
        local w = WORK:get(k)
        b[#b + 1] = { 'b', S.T(w[1]), function()
          sure(S.T(w[1]) .. '?', S.F(L('Городу это даст: {1} Вся стройка стоит {2}. С вас за чертежи {3}.', 'The town gets: {1} The whole work costs {2}. You pay for the drawings {3}.'), gives(k), S.money(w[2] * big(t, 100)), S.money(cost)), L('Предложить', 'Propose'), function()
            lose(t, cost, 'plans', 'biz')
            local q = start(t, k)
            q.me = 15; push(q, 120); fame(t.id, 8)
            gsel = #c.gw
            return L('Чертёж приняли. Первый колышек забили вы.', 'The plan is accepted. You drove in the first peg.')
          end)
        end, nil, no or nil }
      end
    end
  end
  return b
end

-- ---------------------------------------------------------------- towns change by themselves
-- the green place goes, something tall comes
raze = function(t, i, key)
  local p = t.plots[i]
  if not p or p & 63 ~= K.by.park then return end
  local kind = key == 2 and K.by.workshop or K.by.rows
  t.plots[i] = 0
  Town.touch(t)
  Town.build(t, kind, false, nil, i)
  S.pay({ t.id, 'biz' }, 'world', min(Town.cost(t, K.list[kind]), max(0, t.biz)), 'build')
  note({ '{1}: снесли парк. На этом месте будет {2}.', '{1}: the park was pulled down. In its place comes {2}.' }, t.id, Town.pair(t), LIST:get('new')[key])
end
local function alive(c, h)
  local st = S.st
  local t = st.towns[S.rnd(3) == 1 and h.town or S.rnd(#st.towns)]
  local good = econ(t) <= 2 and S.rnd(3) > 1
  local r, pl = rec(t.id), S.rnd(#t.plots)
  local p = t.plots[pl]
  local k = K.list[p & 63]
  local what = S.rnd(4)
  if what == 1 then
    -- a monument goes up in good times and is taken apart for stone in bad ones
    if good and not r.mon and Town.pop(t) >= 300 and t.gov > big(t, 60) then
      r.mon = S.rnd(8)
      S.pay({ t.id, 'gov' }, 'world', big(t, 60), 'build')
      note({ '{1}: будет открыт памятник: {2}.', '{1}: soon to open: {2}.' }, t.id, Town.pair(t), LIST:get('mon')[r.mon])
    elseif not good and r.mon and S.rnd(4) == 1 then
      note({ '{1}: разобрали на камень: {2}.', '{1}: taken apart for stone: {2}.' }, t.id, Town.pair(t), LIST:get('mon')[r.mon])
      r.mon = nil
    end
  elseif what == 2 and k and k.cap > 0 and Town.stageOf(p) == 0 and Town.ownerOf(p) == 0 then
    -- an old house is mended by those who live in it, or wears out a step
    local cond, step = Town.condOf(p), Town.fix(t, pl)
    if good and cond <= 6 and t.folk >= step * 6 then
      S.pay({ t.id, 'folk' }, 'world', step * 3, 'repair')
      t.plots[pl] = Town.setCond(p, cond + 3); Town.touch(t)
      note({ '{1}: {2}', '{1}: {2}' }, t.id, Town.pair(t), LIST:get('alive')[1])
    elseif not good and cond >= 4 then
      t.plots[pl] = Town.setCond(p, cond - 2); Town.touch(t)
      if Town.numOf(p) == 0 and not (h.home and h.home.town == t.id and h.home.plot == pl) then
        Town.close(t, pl, 'empty')
        note({ '{1}: {2}', '{1}: {2}' }, t.id, Town.pair(t), LIST:get('alive')[2])
      end
    end
  elseif what == 3 and good and t.id == h.town and Town.pop(t) >= 600 and Scene.waiting() == 0 then
    local parks = Town.find(t, 'walk')
    local k = S.rnd(cls(t) >= 3 and 2 or 1)
    if #parks > 1 and not h.jail and not h.army and S.fresh('gr' .. k, 8) and Scene.push('green', { c = t.id, i = parks[#parks], k = k }) then S.fresh('gr' .. k, 0, true) end
  end
end

-- ---------------------------------------------------------------- the calendar
S.on('night', function()
  local c = S.st.civ
  local h = hero()
  if not c or h.dead then return end
  local day, cp = S.st.day, c.camp
  if cp then
    if day >= cp.deb and not cp.done and h.town == cp.c and not h.jail then cp.done = true; Scene.push('debate', { c = cp.c }) end
    if day >= cp.day then vote(c, cp) end
  end
  local e = c.plan
  if e and day >= e.d then c.plan = nil; strike(c, h, e) end
end)
S.on('week', function()
  local h = hero()
  if h.dead then return end
  local c = civ()
  local st = S.st
  if c.of then mayorWeek(c, c.of, h) end
  service(c, h)
  -- old bribes may come to light: the mayor is out and the hero is tried
  for k = #c.trail, 1, -1 do
    local b = c.trail[k]
    b.w = b.w - 1
    if S.rnd(1200) <= b.r * 10 then
      table.remove(c.trail, k)
      local t = st.towns[b.c]
      unseat(t)
      note({ 'Скандал: мэра сняли за взятки, {1}. Взятка всплыла: вас ждёт суд.', 'Scandal: the mayor was dismissed for bribery, {1}. The bribe came to light: you face a trial.' }, 0, Town.pair(t))
      crime('bribe', b.c, b.s, {'Дача взятки', 'Bribery'})
    elseif b.w <= 0 then table.remove(c.trail, k) end
  end
  doom(c, h)
  works(c, h)
  alive(c, h)
  if S.rnd(50) == 1 then npcFlight(c, h) end
  -- the town the hero robbed wants its money back: abroad it sends a man, at home it simply takes it
  local hu = c.hunt
  if hu and hu[2] > 0 and not h.jail then
    local nat = W.natOf(Hero.town())
    if nat ~= hu[1] then
      if st.day >= hu[3] and Scene.push('hunt', { c = h.town, s = hu[2] }) then hu[3] = st.day + 45 end
    elseif not S.Law then
      local n = seize()
      note({ 'Суд: вы вернулись в страну, где вас ищут. Украденное вернули в казну: {1}.', 'The court: you came back to the country that wants you. What was stolen went back to the treasury: {1}.' }, 0, S.money(n))
    end
  end
end)
S.on('year', function()
  local c = civ()
  c.pop = {}
  for id, t in ipairs(S.st.towns) do c.pop[id] = Town.pop(t) end
end)
-- an heir is another person: the office, the campaign and the papers do not pass on
S.on('begin', function()
  local c = S.st and S.st.civ
  if not c then return end
  if c.of then unseat(S.st.towns[c.of.c]) end
  c.of, c.camp, c.app, c.hunt, c.trail, c.dirt, c.honor = nil, nil, nil, nil, {}, 0, 0
end)

-- ---------------------------------------------------------------- the ways in
local city0 = scr.city
scr.city = function()
  local b = city0()
  local t = Hero.town()
  local c = S.st.civ
  local add = { { 'r', L('Мэр', 'Mayor'), (C.mayor(t)) } }
  local e = LIST:get('econ')[econ(t)]
  add[#add + 1] = { 'r', L('Экономика', 'Economy'), S.T(e[1]) }
  add[#add + 1] = { 's', S.T(e[2]) }
  scaleRows(add, t)
  if t.projects then
    if (t.projects.untilDay or 0) > S.st.day then add[#add + 1] = { 's', L('Город восстанавливается после бедствия.', 'The town is recovering from a disaster.') } end
    for id, spec in pairs(PROJECTS) do
      if t.projects[id] then add[#add + 1] = { 'r', L('С вашей помощью', 'With your help'), S.T(spec[1]) } end
    end
  end
  census(add, t)
  local r = c and c.t[t.id]
  if r and r.mon then add[#add + 1] = { 'r', L('Памятник', 'Monument'), S.T(LIST:get('mon')[r.mon]) } end
  local a, x = C.ruin(t)
  if a then add[#add + 1] = { 'note', a .. '. ' .. x } end
  add[#add + 1] = { 'g', { L('Ратуша', 'Town Hall'), U.link('hall') }, { L('Районы', 'Districts'), U.link('wards') }, { L('Великие стройки', 'Great works'), U.link('great') } }
  for k, v in ipairs(add) do table.insert(b, 6 + k, v) end
  return b
end
U.dealsMore[#U.dealsMore + 1] = { {'Ратуша', 'Town Hall'}, 'hall', function() local h = S.st.hero; return h.mayor == h.town or Town.has(Hero.town(), 'office') end }
U.dealsMore[#U.dealsMore + 1] = { {'Великие стройки', 'Great works'}, 'great' }
U.spotMore[#U.spotMore + 1] = function(b, t, i)
  local k, p = Town.at(t, i)
  if not k then return end
  if k.id == 'townhall' and Town.isOpen(t, i) then b[#b + 1] = { 'b', L('Ратуша', 'Town Hall'), U.link('hall') } end
  -- a building of the town left shut is sold with its land like any empty plot, no talk with the mayor (70_screens)
  -- a working one only through the mayor's hands: part to the treasury, part to his pocket
  if Town.ownerOf(p) == 1 and Town.isOpen(t, i) and hero().mayor ~= t.id and Town.has(t, 'office') and not POWER[k.id] then
    b[#b + 1] = { 'b', L('Выкупить через мэра', 'Buy it through the mayor'), function() U.go('tbuy', i) end }
  end
end
-- the mayor's appetite, the same for his whole term: 1 takes, 2 careful (only from people he knows), 3 honest
local function greed(t) local r = rec(t.id); local g = S.hash(S.st.seed, t.id * 59 + (r.e or 0), 974) % 100; return g < 45 and 1 or g < 80 and 2 or 3 end
scr.tbuy = function(i)
  local t, c, h = Hero.town(), civ(), hero()
  local k, p = Town.at(t, i or 0)
  if not k or Town.ownerOf(p) ~= 1 then return { { 'h', L('Здание', 'The building') }, { 't', L('Сделки больше нет.', 'There is no deal any more.') } } end
  local worth = Town.price(t, i)
  local open, kick = worth * 70 // 100, worth * 30 // 100
  local g = greed(t)
  local b = { { 'h', S.F(L('Выкупить: {1}', 'Buy: {1}'), S.T(k.name)) },
    { 't', L('Городское здание продают только через мэрию. Бумага пойдёт как «продажа ненужного имущества», а разница — мэру лично.', 'The town sells its buildings only through the town hall. The paper will say "sale of surplus property"; the rest goes to the mayor himself.') },
    { 'r', L('В казну', 'To the treasury'), S.money(open) }, { 'r', L('Мэру в руки', 'Into the mayor\'s hand'), S.money(kick) },
    { 's', ({ L('О мэре говорят: берёт и не стесняется.', 'They say the mayor takes, and is not shy about it.'),
      L('О мэре говорят: осторожен, берёт только у тех, кого знает.', 'They say the mayor is careful: he takes only from those he knows.'),
      L('О мэре говорят: честный. С такими предложениями к нему не ходят.', 'They say the mayor is honest. Nobody goes to him with such offers.') })[g] } }
  local wk = S.st.day // 7
  c.tb = c.tb or {}
  local off = c.tb[t.id] == wk and L('На этой неделе вы уже ходили.', 'You have been this week.') or h.cash < worth and S.F(L('Нужно {1}.', 'You need {1}.'), S.money(worth)) or nil
  b[#b + 1] = { 'b', L('Предложить мэру', 'Make the offer'), function()
    c.tb[t.id] = wk
    if g == 3 or g == 2 and fame(t.id) < 20 then
      if g == 3 then
        fame(t.id, -6)
        if law(t) >= 6 then crime('bribe', t.id, kick, {'Дача взятки', 'Bribery'}); S.note(L('Мэр вызвал полицию. Будет суд.', 'The mayor called the police. There will be a trial.')); return end
        S.note(L('Мэр выставил вас за дверь и рассказал об этом всему городу.', 'The mayor showed you the door and told the whole town.')); return
      end
      S.note(L('Мэр сделал вид, что не понял. Вас здесь мало знают.', 'The mayor pretended not to understand. You are little known here.')); return
    end
    S.pay('hero', { t.id, 'gov' }, open, 'sale'); S.pay('hero', 'world', kick, 'bribe')
    t.plots[i] = p & ~(3 << 16) | 2 << 16
    Town.touch(t)
    note({ 'Мэрия продала {1}: «ненужное имущество».', 'The town hall sold {1}: "surplus property".' }, t.id, k.name)
    S.note(S.F(L('Сделка закрыта. Здание ваше: {1}. Доход — с того, что здесь зарабатывают.', 'The deal is done. The building is yours: {1}. It brings in what is earned here.'), S.T(k.name)))
    U.back()
  end, nil, off }
  return b
end
