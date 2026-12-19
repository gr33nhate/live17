-- Consequences and times: the echo of deeds (src/56_echo.lua), the forks of fate and the letter to oneself
-- (src/65_fork.lua), the eras (src/70_era.lua). The pages and their words are those of the old game, kept in the
-- data section and read when shown; what an answer does is written as data and read by one function, run().
-- The echo: some answers on the pages of other modules are remembered (BACK below) and come back after years as a
-- page of their own, with the person grown up. A fork comes two or three times in a life and sends its regards
-- years later. The eras follow the calendar: food, goods, wages, the takings of the buildings that sell and the
-- character's chances change with the times; each era opens with a page and once brings a temptation.
-- A dollar of the old game is forty cents here; every cent moves through S.pay.
-- State: S.st.ech = { due = { { k, d day, y year, n, s, f, j needs a job, w waits } }, sown = { [key] = 1 }, nx next
--   seed, doc = { n, s, f } the doctor, dd his next call, vt the campaign already shaken, last day of a page,
--   fd day of the last fork, did = { [fork] = year }, w = { k, y, b } the letter, w0, wrote,
--   e era shown, ed its day, done = { [era] = 1 }, lend = { v, d, e } money put into a wonder }
local S = Sim
local L, U, Hero, Town, Scene, P = S.L, S.U, S.Hero, S.Town, S.Scene, S.People
local scr, clamp, min, max = U.screens, S.clamp, math.min, math.max
local RATE = S.Story and S.Story.RATE or 40
local function T(v) if type(v) == 'table' then return L(v[1], v[2]) end return v or '' end
local function hero() return S.st.hero end
local function rnd(n) return S.rnd(n) end

-- An option: [1] label; x the words, y more words after them ({s} the sum that moved); what it changes:
-- mood stress energy health fame (old points), g = { base, dice } old dollars to the hero, gv tenths of the page's
-- sum to the hero, gp = { per cent of the purse, least, most } to the hero, src the account that pays (folk by
-- default), p = { per cent, least[, most] } / pv / pn old dollars paid by the hero to `to` (folk by default), burn /
-- lose the page's sum lost, rec, heal, top, doc, pal (closeness of a new acquaintance), trust, raise (per cent of the
-- pay a week), case = { kind, fine, days }, grow / cut (per cent of the open case), clear, votes, susp, back, st =
-- { quality, change, ... }, skill, mark (a line of the life), ec / ey the page that comes back and in how many years
-- (ec2 one of two), quit, write, rew, put, hard. A throw: try = { quality, base } or luck = of a hundred or iff =
-- case|rec|camp|job, then ok or no is done as well.
local NAMES = ' ask put sd_share sd_key sd_exam ec_doctor ec_bank ec_pupil ec_drill ec_bridge ec_geranium ec_pot ec_driver ec_will ec_pigeon ec_film ec_school ec_boss ec_violin ec_books ec_union ec_method ec_bench ec_grid ec_dunce ec_born ec_honest ec_fair ec_judge ec_key ec_keybad ec_prof ec_noexam ec_theft ec_ledger fk_fire fk_fire1 fk_fire2 fk_sign fk_sign1 fk_sign2 fk_med fk_med1 fk_med2 fk_card fk_card1 fk_card2 fk_door fk_door1 fk_door2 le_write le_yes le_no er_steam er_jazz er_bust er_ration er_build er_space er_queue er_boom er_net ea_steam ea_jazz ea_bust ea_ration ea_build ea_space ea_queue ea_boom ea_net er_pay er_lost tl_shut tl_warn tl_sick tl_empty tl_tax ax_rum ax_son ax_mach ax_weak ax_poach ax_old ax_cut rn_1 rn_2 rn_3 rn_4 rn_5 rn_6 rn_7 lx_soup lx_glove lx_twin lx_tip he_call he_pick he_train1 he_train2 he_train3 he_casino1 he_casino2 he_casino3 he_museum1 he_museum2 he_museum3 he_mint1 he_mint2 he_mint3 he_run he_split he_loud he_cop he_back he_rage rd_bell1 rd_bell2 rd_bell3 rd_nose1 rd_nose2 rd_nose3 rd_pies1 rd_pies2 rd_pies3 rd_mill1 rd_mill2 rd_mill3 rd_letters1 rd_letters2 rd_letters3 rd_goat1 rd_goat2 rd_goat3 bg_1 bg_2 bg_3 bg_4 '
local D = S.data({
  { rich = {'«Не умри бедным»','"Do not die poor"'}, love = {'«Не останься в одиночестве»','"Do not end up alone"'}, road = {'«Увидь мир»','"See the world"'}, pure = {'«Останься человеком»','"Stay decent"'} },
  { {'Вам выдали расписку с виньеткой. Виньетка стоила дороже бумаги. Ждите вестей через полгода или год.','They gave you a receipt with a flourish. The flourish cost more than the paper. Expect news in half a year or a year.'}, {'Вы уже вложились в одно чудо. Второе подождёт.','You have already put money into one wonder. The second can wait.'} },
  { t = {'Грузовик на двоих', 'A lorry for two'}, x = {'Вы с {v} сложились и перепродали старый грузовик. Вышло вдвое больше, чем думали, но знаете об этом пока только вы. {n} ждёт у ворот и греет руки.', 'You and {n} pooled money and resold an old lorry. It brought twice what you expected, but only you know that yet. {n} waits at the gate warming {his|her} hands.'},
    o = { { {'Поделить всё поровну', 'Split it evenly'}, g = { 14, 8 }, x = {'{n} {пересчитал|пересчитала} дважды и {решил|решила}, что вы ошиблись. Потом {понял|поняла}, что нет.', '{n} counted twice, decided you had made a mistake, and then understood you had not.'}, y = {'Ваша половина: {s}.', 'Your half: {s}.'} },
      { {'Сказать, что едва вышли в ноль', 'Say you barely broke even'}, g = { 34, 12 }, x = {'{n} {пожал|пожала} плечами: «Бывает». Через неделю {он|она} {встретил|встретила} покупателя.', '{n} shrugged: "It happens." A week later {he|she} met the buyer.'}, y = {'Вы оставили себе {s}.', 'You kept {s}.'} } } },
  { t = {'На одну ночь', 'For one night'}, x = {'{n} стоит в дверях с чемоданом и оглядывается. «Подержите до завтра. Не открывайте. Если не приду, отдайте тому, кто спросит про голубя».', '{n} stands at the door with a suitcase and looks back. "Keep it until tomorrow. Do not open it. If I do not come, give it to whoever asks about the pigeon."'},
    o = { { {'Взять и не открывать', 'Take it and not open it'}, stress = 6, x = {'Про голубя спросили через девять дней. Чемодан унесли, даже не взвесив.', 'Nine days later somebody asked about the pigeon. They took it without even weighing it.'} },
      { {'Открыть ночью', 'Open it at night'}, g = { 30, 20 }, y = {'Внутри письма и деньги. Вы взяли {s}, а письма сожгли.', 'Letters and money inside. You took {s} and burned the letters.'} },
      { {'Закрыть дверь', 'Shut the door'}, mood = -4, x = {'Шаги спустились вниз. Потом ещё чьи-то.', 'The steps went down. Then somebody else\'s did.'} } } },
  { t = {'Билет в один конец', 'A one-way ticket'}, x = {'{n}, из соседнего двора, {поступил|поступила} в столичный университет и не может поехать: нет $14 на билет и пальто. {Он|Она} не просит, просто рассказывает, глядя на ваши ботинки.', '{n} from the next yard got into the university in the capital and cannot go: $14 short for a ticket and a coat. {He|She} does not ask, just tells you, looking at your shoes.'},
    o = { { {'Дать денег', 'Give the money'}, pn = 14, mood = 8, x = {'С вокзала пришла открытка: «Доеду. Верну».', 'A postcard came from the station: "I shall get there. I shall pay back."'} },
      { {'«Учиться можно и здесь»', '"One can study here too"'}, stress = 2, x = {'{Он|Она} {кивнул|кивнула} и {пошёл|пошла} искать место на складе.', '{He|She} nodded and went to look for a job at the warehouse.'} } } },
  { t = {'Мальчик с реки', 'The boy from the river'}, x = {'Врач читает вашу карту, снимает очки и долго смотрит. «{m} год. Лодочный мостик. Вы меня тогда вытащили». {n} теперь хирург, и руки у него не дрожат.', 'The doctor reads your card, takes off the glasses and looks at you for a long time. "{m}. The jetty. You pulled me out." {n} is a surgeon now, and his hands do not shake.'},
    o = { { {'Лечь к нему на осмотр', 'Let him examine you'}, heal = 35, doc = 1, pal = 80, y = {'Вылечили всё, что нашли. Лечат вас теперь бесплатно и без очереди: раз в год он вызывает сам.', 'Everything they found was cured. From now on he calls you in himself once a year, free of charge.'} },
      { {'Сказать, что это были не вы', 'Say it was not you'}, mood = 10, stress = -15, x = {'«У вас шрам на ладони, от верёвки», сказал он и всё равно выписал лекарства.', '"You have a rope scar on your palm," he said, and wrote out the medicine anyway.'} } } },
  { t = {'Голос с берега', 'A voice from the bank'}, x = {'Молодой человек за соседним столиком узнал ваш голос. «{m} год. Я тонул, а вы звали взрослых. Я тогда всё слышал». {n} не злится, ему просто интересно.', 'A young man at the next table knew your voice. "{m}. I was drowning and you were calling for grown-ups. I heard it all." {n} is not angry, just curious.'},
    o = { { {'«Я испугался<|ась>. Прости»', '"I was afraid. Forgive me"'}, mood = 6, stress = -14, x = {'«Я тоже», сказал он и подвинул вам хлеб.', '"So was I," he said and passed you the bread.'} }, { {'Доесть быстрее и уйти', 'Eat up and leave'}, stress = 10, mood = -8, x = {'Суп был горячий. Вы помните его до сих пор.', 'The soup was hot. You still remember it.'} } } },
  { t = {'Тот самый новенький', 'That very newcomer'}, x = {'Новый управляющий обходит цеха и останавливается у вашего места. {n}. В {m} году он записывал за вами каждое слово, включая «ой». Тетрадь до сих пор при нём.', 'The new manager walks the shops and stops at your place. {n}. In {m} he wrote down every word you said, including "oops". He still has the notebook.'},
    o = { { {'Попросить прибавки', 'Ask for a raise'}, raise = 30, x = {'Он подписал, не глядя на цифру. «Это вы меня научили: сначала считай, потом спорь».', 'He signed without looking at the sum. "You taught me that: count first, argue later."'} },
      { {'Попросить новые станки для всех', 'Ask for new machines for all'}, fame = 10, rec = 1, raise = 8, x = {'Станки пришли в мае. На одном табличка с вашей фамилией.', 'The machines came in May. One has a plate with your name.'} } } },
  { t = {'Квадратное сверло', 'The square drill'}, x = {'Новый управляющий вызвал вас одного. {n}. В {m} году вы послали его за квадратным сверлом. «Присаживайтесь. У меня для вас поручение на склад».', 'The new manager called in only you. {n}. In {m} you sent him for a square drill. "Sit down. I have an errand to the warehouse for you."'},
    o = { { {'Пойти и принести сверло', 'Go and bring the drill'}, try = { 4, 15 }, ok = { raise = 20, x = {'Вы выточили его сами, за ночь. Управляющий повесил сверло в рамку.', 'You made it yourself overnight. The manager had it framed.'} }, no = { energy = -20, x = {'Вы искали до вечера, весь склад смотрел. К ночи смеялись оба.', 'You searched till evening while the whole warehouse watched. By night you were both laughing.'} } },
      { {'Извиниться', 'Apologise'}, stress = -6, mood = 4, x = {'«Да ладно. Я потом десятерых за ним послал».', '"Never mind. I have since sent ten others for it."'} },
      { {'Обидеться', 'Take offence'}, raise = -12, x = {'Зря. Сверло он бы простил.', 'A pity. The drill he would have forgiven.'} } } },
  { t = {'Мост упал', 'The bridge fell'}, x = {'Мост, за который вам в {m} году забыли на столе конверт, лёг в реку. Под ним никого не было, кроме утки. {n} из газеты уже достал{|а} старую смету.', 'The bridge for which an envelope was left on your desk in {m} has lain down in the river. There was nobody under it but a duck. {n} of the newspaper has already dug out the old estimate.'},
    o = { { {'Построить новый на свои', 'Build a new one at your own cost'}, p = { 30, 120 }, to = 'gov', fame = 15, y = {'На открытии никто не спросил, почему вы.', 'At the opening nobody asked why you.'} },
      { {'Свалить всё на подрядчика', 'Blame the contractor'}, try = { 5, 10 }, ok = { x = {'Подрядчика увезли. Он кричал вашу фамилию, но поезд был громче.', 'The contractor was taken away. He shouted your name, but the train was louder.'} }, no = { case = { 'bribe', 300, 336 }, x = {'Подрядчик сохранил копию конверта.', 'The contractor had kept a copy of the envelope.'} } },
      { {'Признаться', 'Confess'}, fame = 6, stress = -20, case = { 'bribe', 150, 150 }, x = {'Зал не ожидал. Признание сократит срок.', 'The hall did not expect it. A confession shortens the term.'} } } },
  { t = {'Герань на окне', 'A geranium in the window'}, x = {'В кабинете прокурора на подоконнике герань. «Бабушкина, говорит {n}. {m} год, дом под снос. Она прожила после этого одну зиму».', 'There is a geranium on the prosecutor\'s window sill. "My grandmother\'s," says {n}. "{m}, a house to be pulled down. She lived one winter after that."'},
    o = { { {'Назвать улицу её именем', 'Name the street after her'}, p = { 5, 25 }, to = 'gov', fame = 6, x = {'По улице теперь ходят медленнее.', 'People walk that street more slowly now.'}, y = {'Таблички и скамейка: {s}.', 'Signs and a bench: {s}.'} },
      { {'«Был план, был порядок»', '"There was a plan, there were rules"'}, stress = 8, iff = 'case', ok = { grow = 150, x = {'Ваше дело взяли отсюда, из этого кабинета. Срок по нему вырастет в полтора раза.', 'Your case is handled in this very office. Its term grows by half.'} }, no = { case = { 'bribe_try', 120, 20 } } } } },
  { t = {'Горшок и ключ', 'A pot and a key'}, x = {'Старуха с геранью умерла и оставила завещание на тетрадном листе: «Тому, кто в {m} году не стал сносить меня вместе с домом». Принёс{|ла} его {n}, из нотариальной конторы.', 'The old woman with the geranium has died and left a will on a page from a school notebook: "To the one who in {m} did not pull me down with the house." It was brought by {n} from the notary\'s.'},
    o = { { {'Взять горшок и конверт', 'Take the pot and the envelope'}, g = { 120, 160 }, y = {'В конверте {s}: она копила на похороны, а похоронил её город.', 'The envelope held {s}: she had saved for her funeral, and the town paid for it.'} }, { {'Взять только горшок', 'Take only the pot'}, mood = 14, fame = 8, stress = -10, x = {'Деньги пошли на лавочки. Герань цветёт, когда хочет.', 'The money went on benches. The geranium flowers when it likes.'} } } },
  { t = {'Машинист', 'The engine driver'}, x = {'Поезд стоит лишнюю минуту. Из кабины машет машинист: «Пирожок! {m} год! Моя мама в вагоне-ресторане!» {n} водит скорые и ждёт вас на каждой станции десять лет.', 'The train stops a minute longer than it should. The driver waves from the cab: "The pie! {m}! My mother in the dining car!" {n} drives express trains and has looked for you at every station for ten years.'},
    o = { { {'Проехать с ним в кабине', 'Ride with him in the cab'}, mood = 18, stress = -20, pal = 60, y = {'Вы дали гудок. Два раза.', 'You sounded the whistle. Twice.'} }, { {'Попросить перевозить ваши посылки', 'Ask him to carry your parcels'}, g = { 60, 80 }, src = 'biz', y = {'Груз ходил полгода. Вышло {s}.', 'It went on for half a year and brought {s}.'} } } },
  { t = {'Собака и наследство', 'A dog and a legacy'}, x = {'{n} из нотариальной конторы читает вслух: «Человеку, который в {m} году вернул кошелёк и погладил собаку». Хозяин был богаче, чем выглядел.', '{n} from the notary\'s reads aloud: "To the person who in {m} brought back a purse and stroked the dog." The owner was richer than he looked.'},
    o = { { {'Принять наследство', 'Accept the legacy'}, g = { 200, 300 }, y = {'Вам досталось {s} и портрет собаки. Портрет висит ровно.', 'You were left {s} and a portrait of the dog. It hangs straight.'} }, { {'Отдать деньги приюту для собак', 'Give the money to a dogs\' home'}, fame = 16, mood = 12, x = {'Приют назвали вашим именем. Вы привыкли, что на него откликаются.', 'The home took your name. You have got used to dogs answering to it.'} } } },
  { t = {'Голубь всё видел', 'The pigeon saw it all'}, x = {'Вас познакомили с нужным человеком: {n}, выдаёт ссуды и подряды. На столе фотография собаки. Вы её уже видели, в {m} году, в чужом кошельке.', 'You are introduced to someone useful: {n}, who gives out loans and contracts. There is a photograph of a dog on the desk. You have seen it before, in {m}, in somebody else\'s purse.'},
    o = { { {'Вернуть $24 и проценты', 'Return the $24 with interest'}, p = { 2, 48 }, rec = 1, y = {'Смеялись долго. Вам дали рекомендацию «человеку с долгой совестью».', 'You laughed for a long time and got a reference: "a person with a slow conscience".'} }, { {'Похвалить собаку', 'Praise the dog'}, stress = 12, mood = -4, x = {'«Её звали Честность», сказали вам и посмотрели в окно. Там сидел голубь.', '"Her name was Honesty," you were told, with a look at the window. A pigeon sat there.'} } } },
  { t = {'Второй раунд', 'The second round'}, x = {'{n} держит коробку с плёнкой. {m} год, второй раунд, вы ложитесь раньше удара. «Хорошая съёмка. Купите на память или подарить газете?»', '{n} holds a tin of film. {m}, the second round, and you go down before the punch lands. "Good camera work. Will you buy it as a keepsake, or shall I give it to the papers?"'},
    o = { { {'Купить плёнку', 'Buy the film'}, p = { 10, 40 }, y = {'Плёнка горела красиво. Надеемся, она была одна.', 'The film burned beautifully. Let us hope it was the only one.'} }, { {'Показать её самому в кинотеатре', 'Show it in the cinema yourself'}, try = { 5, 20 }, ok = { fame = 10, x = {'Вы комментировали со сцены. Зал хохотал и простил.', 'You commented from the stage. The house roared and forgave you.'} }, no = { fame = -15, x = {'Зал молчал. Потом кто-то спросил, вернут ли деньги за ту ставку.', 'The house was silent. Then somebody asked about that old bet.'} } } } },
  { t = {'Украденный трамвай', 'The stolen tram'}, x = {'Новый начальник трамвайного парка открывает линию и зовёт вас на подножку. {n}. В {m} году он просился к вам в банду и получил школу, за ухо.', 'The new head of the tram depot opens a line and calls you up onto the step. {n}. In {m} he asked to join your gang and got school instead, by the ear.'},
    o = { { {'Прокатиться до конечной', 'Ride to the terminus'}, mood = 16, stress = -14, fame = 6, x = {'Он показал ухо: «Левое до сих пор длиннее».', 'He showed his ear: "The left one is still longer."'} }, { {'Попросить работу или заказ', 'Ask for work or an order'}, rec = 1, g = { 50, 70 }, src = 'gov', y = {'{s} задатка и рекомендация. Украл он тогда, кстати, шестой номер.', '{s} in advance and a reference. It was number six he stole, by the way.'} } } },
  { t = {'Мальчик с записками', 'The boy with the notes'}, x = {'К вам подъезжает чёрная машина. {n} носил ваши записки в {m} году, теперь записки носят ему. «Вы меня в дело взяли. Чего хотите?»', 'A black car pulls up. {n} carried your notes in {m}; now notes are carried to him. "You brought me into the business. What would you like?"'},
    o = { { {'Денег', 'Money'}, g = { 150, 200 }, src = 'biz', luck = 30, ok = { case = { 'illegal', 120, 120 }, x = {'Номера купюр были переписаны.', 'The numbers of the notes had been written down.'} }, no = { x = {'Считали молча и оба.', 'You both counted in silence.'} } },
      { {'Чтобы вышел из этого', 'For him to get out of it'}, try = { 5, 12 }, ok = { mood = 15, fame = 6, x = {'Через год он открыл пекарню. Хлеб хороший, расписки всё ещё шифром.', 'A year later he opened a bakery. The bread is good, the receipts are still in code.'} }, no = { x = {'Он засмеялся и закрыл окно. Весной его нашли у того самого трамвая.', 'He laughed and wound up the window. In spring he was found by that very tram.'} } } } },
  { t = {'Концерт для черепахи', 'Concerto for a tortoise'}, x = {'Афиша на весь забор: {n}, скрипка. Внизу мелко: «Посвящается человеку с вокзала, {m} год». В первом ряду для вас место, рядом на подушке черепаха.', 'A poster the length of the fence: {n}, violin. In small print: "Dedicated to the person at the station, {m}." A seat for you in the front row, and next to it, on a cushion, the tortoise.'},
    o = { { {'Пойти на концерт', 'Go to the concert'}, mood = 22, stress = -25, fame = 6, x = {'На медленной части черепаха проснулась. Говорят, впервые.', 'The tortoise woke up in the slow movement. For the first time, they say.'} }, { {'Перепродать место', 'Sell the seat'}, g = { 25, 15 }, x = {'Черепаха смотрела на чужого человека весь вечер.', 'The tortoise stared at the stranger all evening.'} } } },
  { t = {'Четыре тысячи книг', 'Four thousand books'}, x = {'К дому подъехали три телеги. Старушка с сумкой, {m} год: книги она завещала вам, банку варенья тоже. {n}, её {внук|внучка}, помогает заносить.', 'Three carts drew up at the house. The old lady with the bag, {m}: she left you her books, and a jar of jam. {n}, her {grandson|granddaughter}, helps carry them in.'},
    o = { { {'Читать', 'Read them'}, skill = 8, st = { 4, 1 }, stress = -10, y = {'К весне вы дочитали до буквы «К». Ум +1.', 'By spring you had reached the letter K. Wits +1.'} }, { {'Открыть во дворе библиотеку', 'Open a library in the yard'}, fame = 18, mood = 12, trust = 8, x = {'Дети читают на крыльце. Варенье выдают за прочитанное.', 'Children read on the porch. Jam is given out for finished books.'} } } },
  { t = {'Кто говорил от всех', 'The one who spoke for all'}, x = {'Помнят стачку {m} года и того, кто вышел во двор первым. {n} {пришёл|пришла} от заводов: «Нужен свой человек в управе. Подпишите, остальное мы сами».', 'They remember the strike of {m} and the one who went out into the yard first. {n} came from the plants: "We need our own person at the town hall. Sign here, and we shall do the rest."'},
    o = { { {'Выступить перед ними', 'Speak to them'}, fame = 22, iff = 'camp', ok = { votes = 12, x = {'Известность +22, голоса +12.', 'Fame +22, votes +12.'} }, no = { x = {'Известность +22. На выборах за вас встанут заводы.', 'Fame +22. The plants will stand for you at the polls.'} } },
      { {'Попросить за себя: место получше', 'Ask for a better post instead'}, rec = 1, raise = 15, x = {'Дали. Руку пожали короче, чем собирались.', 'They gave it, with a shorter handshake than planned.'} } } },
  { t = {'Метод директора', 'The director\'s method'}, x = {'«Методу директора» дали премию. В газете схема, в углу видно, что рисовали на квитанции за свет. Квитанция {m} года, ваша. {n} из комитета ищет автора.', 'The "director\'s method" has won a prize. The paper prints the drawing, and in the corner you can see it was made on an electricity bill of {m}. Your bill. {n} of the committee is looking for the author.'},
    o = { { {'Прийти со второй половиной квитанции', 'Come with the other half of the bill'}, try = { 4, 20 }, ok = { fame = 14, g = { 250, 350 }, src = 'biz', x = {'Половинки сошлись. Ваша доля {s}.', 'The halves matched. Your share is {s}.'} }, no = { x = {'Половинка потерялась. Директор снова прислал яблоки.', 'The half was lost. The director sent apples again.'} } },
      { {'Попросить директора поделиться тихо', 'Ask the director to share quietly'}, g = { 80, 60 }, src = 'biz', y = {'{s} и два ящика яблок.', '{s} and two crates of apples.'} } } },
  { t = {'Старик с газетой', 'The old man with the newspaper'}, x = {'Сквер, который вы в {m} году назвали пустырём, снова понадобился: {n} собирает подписи, чтобы его вернули. Первым стоит старик с газетой. Он всё ещё стоит.', 'The square you called waste land in {m} is wanted again: {n} collects signatures to bring it back. First in line stands the old man with the newspaper. He is still standing.'},
    o = { { {'Подписать и посадить первое дерево', 'Sign and plant the first tree'}, p = { 4, 20 }, to = 'gov', fame = 8, y = {'Под деревом поставили скамейку. Старик сел и наконец дочитал.', 'A bench was put under the tree. The old man sat down and finished his paper at last.'} }, { {'Пройти, подняв воротник', 'Walk by with your collar up'}, fame = -8, x = {'«Это он<|а> точку поставил<|а>», сказал старик. Память у него лучше карты.', '"That is who put the dot," said the old man. His memory is better than the map.'} } } },
  { t = {'Сосед с решёткой', 'The neighbour behind bars'}, x = {'У подъезда человек с узлом. {n}, ваш сосед по кабинету. Список, прокурор, {m} год. «Я не ругаться. Просто хотел посмотреть, как живёт честный человек».', 'A man with a bundle stands at your door. {n}, from the next desk. The list, the prosecutor, {m}. "I have not come to quarrel. I just wanted to see how an honest person lives."'},
    o = { { {'Позвать за стол', 'Ask him in to supper'}, stress = -8, pal = 45, x = {'Ел он медленно. Хлеб доел до крошки, по привычке.', 'He ate slowly, down to the last crumb, out of habit.'} }, { {'Не открывать', 'Keep the door shut'}, stress = 8, x = {'Узел стоял у двери до утра.', 'The bundle stood by the door until morning.'} } } },
  { t = {'Неправильно, но красиво', 'Wrong, but beautiful'}, x = {'Из столицы пришла толстая книга. На первой странице: «Учителю, который в {m} году не зачеркнул». Автор: {n}. Формулу его теперь учат все, и все ошибаются там же.', 'A thick book came from the capital. On the first page: "To the teacher who in {m} did not cross it out." The author is {n}. Everybody learns his formula now, and everybody goes wrong at the same place.'},
    o = { { {'Поехать на его лекцию', 'Go to his lecture'}, mood = 18, fame = 12, stress = -10, x = {'Он вызвал вас к доске. Вы решили. Неправильно, но красиво.', 'He called you to the board. You solved it. Wrong, but beautifully.'} }, { {'Попросить деньги на школу', 'Ask for money for the school'}, fame = 20, raise = 15, x = {'Школа получила крышу, вы получили прибавку.', 'The school got a roof and you got a raise.'} } } },
  { t = {'Имя по наследству', 'A name handed down'}, x = {'На пороге {n}: «Хутор, снег, одна лошадь. {m} год. Меня назвали в честь вас, только переделали. Можно я у вас поучусь?»', '{n} at the door: "The farm, the snow, one horse. {m}. I was named after you, with changes. May I learn from you?"'},
    o = { { {'Взять в ученики', 'Take {him|her} on'}, fame = 8, mood = 12, pal = 75, x = {'Через год {он|она} {поехал|поехала} на тот же хутор. Лошадь была уже другая.', 'A year later {he|she} rode out to the same farm. It was another horse by then.'} }, { {'Отправить в столицу учиться', 'Send {him|her} to the capital to study'}, p = { 4, 20 }, to = 'gov', fame = 14, x = {'Письма приходят каждый месяц, почерк уже врачебный.', 'A letter comes every month, already in a doctor\'s handwriting.'} } } },
  { t = {'Того, честного', 'The honest one'}, x = {'В {m} году вы проиграли дело, потому что отдали письмо суду. {n} {был|была} тогда на той стороне. Теперь {он|она} министр, и {ему|ей} нужен человек, который проигрывает честно.', 'In {m} you lost a case because you handed a letter to the court. {n} was on the other side. Now {he|she} is a minister and needs somebody who loses honestly.'},
    o = { { {'Согласиться на совет раз в год', 'Agree to give advice once a year'}, fame = 16, rec = 1, g = { 150, 150 }, src = 'gov', y = {'Первый гонорар {s}.', 'The first fee: {s}.'} }, { {'Отказаться, но выпить чаю', 'Refuse, but have tea'}, mood = 12, stress = -10, x = {'Чай был без пятен.', 'The tea left no stains.'} } } },
  { t = {'Половина грузовика', 'Half a lorry'}, x = {'Новый судья города {c} кланяется вам через улицу. {n}, {m} год, грузовик на двоих. «Я тогда впервые поверил{|а}, что делят поровну. Если что, вы знаете дверь».', 'The new judge of {c} bows to you across the street. {n}, {m}, a lorry for two. "That was the first time I believed people split things evenly. If anything happens, you know the door."'},
    o = { { {'Попросить стереть старую судимость', 'Ask to have an old record cleared'}, iff = 'case', ok = { cut = 40, x = {'Старой не нашли, зато нашли новое дело. Срок и штраф меньше больше чем вдвое.', 'No old one was found, but there was a fresh case. Term and fine are cut by more than half.'} },
        no = { iff = 'rec', ok = { clear = 1, x = {'Папку списали по ветхости. Судимости больше нет.', 'The folder was written off as worn out. You have no record any more.'} }, no = { rec = 1, x = {'Стирать оказалось нечего. Вам дали рекомендацию с гербом.', 'There was nothing to clear. You got a reference with a crest.'} } } },
      { {'Продать ещё один грузовик вместе', 'Sell another lorry together'}, g = { 120, 120 }, x = {'Считали по очереди и вслух.', 'You counted in turn and aloud.'}, y = {'Ваша половина {s}.', 'Your half is {s}.'} } } },
  { t = {'Всем встать', 'All rise'}, x = {'Вас вызвали в суд по пустяку. Входит судья. {n}. {m} год, грузовик, «едва вышли в ноль». Судья листает дело и не торопится. «А ведь я встретил{|а} того покупателя».', 'You were called to court over a trifle. The judge enters. {n}. {m}, a lorry, "barely broke even". The judge leafs through the file, in no hurry. "I did meet that buyer, you know."'},
    o = { { {'Вернуть долг с процентами', 'Pay the debt with interest'}, p = { 12, 60 }, x = {'Судья пересчитал{|а} и пожал{|а} плечами: «Бывает».', 'The judge counted it and shrugged: "It happens."'} },
      { {'Сказать при всех: «Я вас обманул<|а>»', 'Say aloud: "I cheated you"'}, fame = -4, stress = -15, try = { 5, 25 }, ok = { x = {'Тишина. Потом папка закрылась: «Столько лет мне хотелось услышать это вслух. Свободны».', 'Silence. Then the file was closed: "I have waited years to hear that aloud. You may go."'} }, no = { case = { 'theft', 120, 60 }, x = {'«Занесите в протокол».', '"Put it on record."'} } },
      { {'Не узнать', 'Not recognise the judge'}, case = { 'theft', 180, 180 }, x = {'Дело о пустяке вдруг стало толстым.', 'The trifling case suddenly grew thick.'} } } },
  { t = {'Про голубя', 'About the pigeon'}, x = {'«Вы помните голубя?» {n} из столицы, с орденом. Чемодан, {m} год. В нём были письма, из-за которых потом сменилось правительство. Вы не открыли. Об этом знают.', '"Do you remember the pigeon?" {n} from the capital, with a medal. The suitcase, {m}. It held letters over which the government later changed. You did not open it. That is known.'},
    o = { { {'Принять благодарность', 'Accept the thanks'}, fame = 12, rec = 1, g = { 200, 200 }, src = 'gov', y = {'Конверт: {s} и билет в первый ряд на любой парад.', 'An envelope: {s} and a front-row ticket to any parade.'} }, { {'Спросить, что было в письмах', 'Ask what was in the letters'}, stress = 4, mood = 12, x = {'Вам рассказали. Теперь вы тоже храните чемодан.', 'You were told. Now you too are keeping a suitcase.'} } } },
  { t = {'Пепел', 'Ashes'}, x = {'{n} садится напротив и кладёт на стол обгоревший уголок бумаги. «Чемодан, {m} год. Без этих писем человек просидел девять лет. Я не за деньгами. Я хочу, чтобы вы знали его имя».', '{n} sits down opposite and lays a burnt corner of paper on the table. "The suitcase, {m}. Without those letters a man spent nine years in prison. I have not come for money. I want you to know his name."'},
    o = { { {'Выслушать и спросить, чем помочь', 'Listen and ask how to help'}, p = { 12, 40 }, stress = -10, y = {'Он купил лодку. Рыбачит и ни с кем не говорит, кроме рыбы.', 'He bought a boat. He fishes and speaks to nobody but the fish.'} }, { {'«Не знаю никакого чемодана»', '"I know of no suitcase"'}, stress = 15, mood = -12, x = {'Уголок бумаги остался на столе.', 'The corner of paper stayed on the table.'} } } },
  { t = {'Долг за пальто', 'A coat repaid'}, x = {'Открытка из {m} года не соврала. {n} {вернулся|вернулась}: профессор, шляпа, чемодан книг. Первым делом {он|она} {пришёл|пришла} к вам. «Я {обещал|обещала} вернуть».', 'The postcard of {m} did not lie. {n} is back: a professor, a hat, a case of books. {He|She} came to you first of all. "I promised to pay back."'},
    o = { { {'Взять деньги', 'Take the money'}, g = { 180, 220 }, src = 'world', y = {'{s}. Посчитано с процентами, до копейки.', '{s}, with interest, to the penny.'} }, { {'«Верни кому-нибудь ещё»', '"Pay it back to somebody else"'}, fame = 14, mood = 16, x = {'Осенью в столицу уехали пятеро. В пальто.', 'Five went to the capital that autumn. In coats.'} } } },
  { t = {'Складская ведомость', 'A warehouse sheet'}, x = {'На складе вам выписывает накладную {n}. В {m} году не хватило на билет. На полях ведомости формулы, мелко и красиво. «Учиться можно и здесь», говорит {он|она} без улыбки.', '{n} fills in your invoice at the warehouse. In {m} there was no money for the ticket. The margins of the sheet are full of formulas, small and neat. "One can study here too," {he|she} says without a smile.'},
    o = { { {'Оплатить учёбу сейчас', 'Pay for the studies now'}, p = { 8, 40 }, to = 'gov', mood = 12, fame = 8, x = {'Самый взрослый студент курса. Пальто купил{|а} сам{|а}.', 'The oldest student of the year. {He|She} bought the coat {himself|herself}.'} }, { {'Взять накладную и уйти', 'Take the invoice and go'}, mood = -10, stress = 6, x = {'Дома вы заметили, что в накладной исправлена ошибка. В вашу пользу.', 'At home you saw that a mistake in the invoice had been corrected. In your favour.'} } } },
  { t = {'Старое дело', 'An old affair'}, x = {'Неделя до выборов, а {n} из газеты кладёт перед вами пожелтевший протокол. Старые ночные дела, ваше имя, чужой кошелёк. «Завтра в номер. Что скажете избирателям?»', 'The campaign is on, and {n} of the newspaper lays a yellowed police record before you. Old night affairs, your name, somebody else\'s purse. "It runs tomorrow. What will you tell the voters?"'},
    o = { { {'«Да, крал<|а>. Расскажу, почему перестал<|а>»', '"Yes, I stole. Let me tell you why I stopped"'}, try = { 5, 25 }, ok = { votes = 8, x = {'Площадь слушала без шапок. Голоса +8.', 'The square listened with hats off. Votes +8.'} }, no = { votes = -7, x = {'Запомнили только первое слово. Голоса -7.', 'They remembered only the first word. Votes -7.'} } },
      { {'Выкупить протокол', 'Buy the record'}, p = { 12, 50 }, y = {'В номер пошла статья о капусте.', 'An article about cabbage ran instead.'} },
      { {'«Это однофамилец»', '"A namesake"'}, try = { 6, 10 }, ok = { x = {'Поверили. Однофамилец, говорят, обиделся.', 'They believed it. The namesake is said to be hurt.'} }, no = { votes = -14, x = {'Под протоколом ваша подпись и рисунок трамвая. Голоса -14.', 'The record bears your signature and a drawing of a tram. Votes -14.'} } } } },
  { t = {'Вторая книга', 'The second ledger'}, x = {'В разгар выборов {n} из бухгалтерии приходит с мешком. В мешке вторая книга, та самая, где записано, сколько вы взяли из казны. «Я хранил{|а}. На всякий случай. Случай, кажется, пришёл».', 'In the heat of the campaign {n} from accounts comes with a sack. In it is the second ledger, the one that shows what you took from the town purse. "I kept it, just in case. The case seems to have come."'},
    o = { { {'Вернуть взятое в казну', 'Return what was taken'}, back = 1, votes = 4, y = {'Подарок городу от неизвестного. Все знали, от какого. Голоса +4.', 'A gift to the town from an unknown person. Everybody knew which. Votes +4.'} },
      { {'Купить молчание', 'Buy silence'}, p = { 15, 60 }, y = {'Мешок сожгли. Бухгалтерия уехала к морю.', 'The sack was burned. Accounts left for the seaside.'} },
      { {'Назвать это подделкой', 'Call it a forgery'}, luck = 45, ok = { x = {'Почерк признали неразборчивым. Почерк обиделся.', 'The handwriting was found illegible. The handwriting was hurt.'} }, no = { susp = 25, votes = -15, x = {'Книга пахла вашим одеколоном. Голоса -15, подозрений больше.', 'The ledger smelled of your cologne. Votes -15, and more suspicion.'} } } } },
  { t = {'Горит дом','A house on fire'}, x = {'Горит соседний дом. В окне кричит ребёнок. А под лестницей, вы это знаете точно, лежит ваша шкатулка: {m}, всё, что вы отложили. Успеть можно в одну дверь.','The house next door is on fire. A child is screaming at a window. And under the stairs, you know it for certain, lies your box: {m}, all you had put aside. There is time for one door.'},
    o = { { {'За ребёнком','For the child'}, burn = 1, health = -20, fame = 30, mood = 10, ec = 'fk_fire1', ey = 12, mark = {'Вынос ребёнка из огня. Деньги сгорели.', 'A child carried out of the fire. The money burned.'}, x = {'Вы вышли с ребёнком и без бровей. Шкатулка гудела в огне как чайник. {n}, так зовут ребёнка, спит у вас на руках. Город не забудет.','You came out with the child and without eyebrows. The box hummed in the fire like a kettle. {n} is asleep in your arms. The town will not forget.'} },
      { {'За шкатулкой','For the box'}, stress = 30, fame = -20, hard = 1, ec = 'fk_fire2', ey = 10, mark = {'Пожар у соседей: спасены свои деньги.', 'A fire next door: your own money was saved.'}, x = {'Деньги целы. Ребёнка вынес пожарный. Никто вам ничего не сказал, и это слышно до сих пор.','The money is safe. A fireman carried the child out. Nobody said anything to you, and you can still hear it.'} } } },
  { t = {'Курсант с цветком','A cadet with a flower'}, x = {'Молодой человек в новой форме пожарного держит горшок с цветком. «{n}. Вы меня однажды вынесли. Теперь и я выношу людей».','Somebody young in a new fireman\'s uniform is holding a flower pot. "{n}. You carried me out once. Now I carry people out too."'},
    o = { { {'Посадить пить чай','Sit them down to tea'}, pal = 90, mood = 25, stress = -15, fame = 6, x = {'Чай пили до ночи. Брови у вас так и выросли чуть разные, это заметили и оценили.','You drank tea until night. Your eyebrows grew back slightly different; this was noticed and admired.'} },
      { {'Спросить, сколько уже','Ask how many so far'}, mood = 28, stress = -15, x = {'«Одиннадцать. И кот». Вы сложили в уме: двенадцать, и кот. Самое выгодное вложение в вашей жизни.','"Eleven. And a cat." You added it up: twelve, and a cat. The best investment of your life.'} } } },
  { t = {'Окно','The window'}, x = {'На вашей улице открыли пожарную часть. {n}, тот самый ребёнок, режет ленту. Увидев вас, говорит громко: «А вы тогда тоже были там».','A fire station opens in your street. {n}, that very child, cuts the ribbon, sees you and says aloud: "You were there too, that day."'},
    o = { { {'Отдать на пожарную машину: {m}','Give money for a fire engine: {m}'}, pv = 1, to = 'gov', fame = 18, stress = -25, mood = 10, x = {'Машину назвали «Шкатулка». Вы не спрашивали, кто придумал.','They called the engine "The Box". You did not ask whose idea it was.'} },
      { {'Сказать: «Да. Был»','Say: "Yes. I was."'}, stress = -18, x = {'Вы сказали это вслух впервые. Лента упала, {n} {кивнул|кивнула}. Кажется, этого и ждали.','You said it aloud for the first time. The ribbon fell, and {n} nodded. It seems that was what everybody had been waiting for.'} } } },
  { t = {'Подпись','A signature'}, x = {'Бумага на столе: {n} якобы взял{|а} взятку. Подпишете, и {m} ваши, с местом получше. Не подпишете, и бумагу подпишет кто-нибудь другой. О вас тоже.','There is a paper on the table: {n} supposedly took a bribe. Sign it, and {m} is yours, with a better post. Do not sign, and somebody else will sign one. About you, too.'},
    o = { { {'Подписать','Sign'}, gv = 10, src = 'gov', stress = 20, ec = 'fk_sign1', ey = 9, mark = {'Подпись под доносом.', 'A signature under a denunciation.'}, x = {'Перо было хорошее, бумага плотная. Деньги пересчитывать вы не стали, а потом пересчитали.','The pen was good and the paper thick. You did not count the money, and then you did.'} },
      { {'Порвать','Tear it up'}, ec = 'fk_sign2', ey = 9, fame = 6, mood = 8, mark = {'Отказ подписать донос.', 'Refused to sign a denunciation.'}, iff = 'job', ok = { quit = 1, x = {'Вас уволили до обеда. Обед вам принесли сослуживцы, по одному, чтобы никто не видел.','You were fired before lunch. Your colleagues brought you lunch, one at a time, so that nobody would see.'} }, no = { x = {'Бумага рвалась долго и с удовольствием. Вас вычеркнули из списка приглашённых на балы.','The paper tore slowly and with pleasure. You were struck off the list for balls.'} } } } },
  { t = {'Сосед по купе','Sharing a compartment'}, x = {'В купе напротив сидит {n}. Узнал{|а} сразу. Достал{|а} варёное яйцо, разделил{|а} пополам и протягивает вам. Ехать семь часов.','Across the compartment sits {n}, and has recognised you at once. Out comes a boiled egg; it is cut in half, and one half is offered to you. The journey takes seven hours.'},
    o = { { {'Взять яйцо и всё рассказать','Take the egg and tell everything'}, stress = -30, mood = 6, x = {'«Я знаю. Я видел{|а} подпись. Красивая». Доехали молча, но не тяжело. На перроне вам помогли с чемоданом.','"I know. I saw the signature. A handsome one." You rode on in silence, but not a heavy one. On the platform they helped you with the suitcase.'} },
      { {'Выйти на ближайшей станции','Get off at the next stop'}, stress = 12, energy = -20, x = {'Это был полустанок с козой. Следующий поезд через сутки. Коза тоже всё знала.','It was a halt with a goat. The next train was in a day. The goat knew everything too.'} } } },
  { t = {'Белый конверт','A white envelope'}, x = {'{n} помнит, что вы не подписали. Теперь {он|она} в большом кабинете и прислал{|а} конверт: «Не взятка. Просто мне есть кому сказать спасибо».','{n} remembers that you did not sign. Now there is a big office and an envelope from it: "Not a bribe. It is just that I have somebody to thank."'},
    o = { { {'Принять','Accept'}, gp = { 30, 300, 9000 }, src = 'gov', mood = 18, x = {'Внутри {s} и клочок той самой бумаги, в рамке.', 'Inside: {s} and a scrap of that very paper, framed.'} },
      { {'Оставить только клочок','Keep only the scrap'}, fame = 12, mood = 22, stress = -12, x = {'Деньги вы вернули. Клочок висит над столом, на нём видно полбуквы вашей совести.','You returned the money. The scrap hangs above your desk; it shows half a letter of your conscience.'} } } },
  { t = {'Красная пилюля','A red pill'}, x = {'Доктор {n} ищет добровольца. Лекарство от всего, пока испытано на кролике. Кролик помолодел и ушёл. Платят {m}.','Doctor {n} wants a volunteer. A medicine for everything, so far tested on a rabbit. The rabbit grew younger and left. The pay is {m}.'},
    o = { { {'Проглотить','Swallow it'}, gv = 10, src = 'biz', luck = 60, ok = { st = { 2, 2, 6, 1 }, top = 1, ec = 'fk_med1', ey = 11, mark = {'Проглочена красная пилюля.', 'Swallowed a red pill.'}, x = {'Три дня вы видели музыку. Потом стали вставать в пять утра и гнуть кочергу. Сил прибавилось насовсем.','For three days you saw music. Then you began to get up at five and bend pokers. You are stronger for good.'} },
        no = { st = { 1, -1, 2, -1 }, health = -30, ec = 'fk_med2', ey = 8, mark = {'Опыт на себе: неудачный.', 'An experiment on yourself: a failure.'}, x = {'Кролик, оказалось, ушёл недалеко. Сил стало меньше, зато вы светитесь в темноте. Совсем чуть-чуть.','The rabbit, it turned out, had not gone far. You are weaker, but you glow in the dark. Only a little.'} } },
      { {'Спросить, где кролик','Ask where the rabbit is'}, ec = 'fk_med1', ey = 11, mood = 5, x = {'Доктор замолчал. Искали кролика вдвоём, до вечера. Нашли в капусте, он выглядел очень довольным и очень старым.','The doctor fell silent. You looked for the rabbit together until evening. It was in the cabbages, very pleased and very old.'} } } },
  { t = {'Нобелевский кролик','A prize rabbit'}, x = {'{n} получает большую премию за ту самую пилюлю. На сцену вышли трое: доктор, кролик и приглашение для вас.','{n} is getting a great prize for that very pill. Three came on stage: the doctor, the rabbit and an invitation for you.'},
    o = { { {'Поехать и погладить кролика','Go and stroke the rabbit'}, mood = 16, fame = 8, x = {'Кролик вас узнал. Вы сфотографировались втроём, вы один моргнули.','The rabbit knew you. The three of you were photographed; only you blinked.'} },
      { {'Попросить ещё одну пилюлю','Ask for another pill'}, health = 25, x = {'Теперь она синяя и на рецепт. Здоровья прибавилось, музыки уже не видно.','Now it is blue and on prescription. Your health improved; the music can no longer be seen.'} } } },
  { t = {'Вы светитесь','You glow'}, x = {'Научный журнал просит разрешения напечатать ваш портрет. Ночной. {n} обещает лечить бесплатно до конца жизни, чьей, не уточняет.','A scientific journal asks leave to print your portrait. The night one. {n} promises free treatment for life, without saying whose.'},
    o = { { {'Разрешить за {m}','Allow it for {m}'}, gv = 10, src = 'biz', fame = 8, x = {'Портрет висит в трёх университетах, выключать свет не нужно. Гонорар {s}.', 'The portrait hangs in three universities; no need to turn off the light. The fee: {s}.'} },
      { {'Лечиться','Take the treatment'}, st = { 2, 1 }, health = 20, x = {'Через год вы перестали светиться. Немного жаль: удобно было читать.','After a year you stopped glowing. A slight pity: it was handy for reading.'} } } },
  { t = {'Одна карта','One card'}, x = {'За столом {n}, на столе {m} ваших и втрое больше чужих. Все вышли, остались вы двое и одна закрытая карта. Можно встать прямо сейчас и забрать своё.','At the table sits {n}; on the table are {m} of yours and three times as much of others\'. Everybody has folded; you two are left, and one card face down. You may get up now and take back your own.'},
    o = { { {'Открыть карту','Turn the card'}, ec = 'fk_card1', ec2 = 'fk_card2', ey = 7, luck = 34, ok = { gv = 30, mark = {'Выигрыш на одной карте: {1}.', 'Won on a single card: {1}.'}, x = {'Дама. Та самая. Она смотрела так, будто ждала вас весь вечер. Выигрыш {s}.', 'A queen. The very one. She looked as if she had waited for you all evening. You win {s}.'} },
        no = { lose = 1, mark = {'Проигрыш на одной карте: {1}.', 'Lost on a single card: {1}.'}, x = {'Семёрка. Она ни в чём не виновата. Проигрыш {s}.', 'A seven. It was not to blame. You lose {s}.'} } },
      { {'Встать','Get up'}, ec = 'fk_card2', ey = 7, stress = -6, x = {'Вы встали. Карту никто не перевернул. Вы думаете о ней до сих пор, обычно в среду.','You got up. Nobody turned the card. You still think of it, usually on Wednesdays.'} } } },
  { t = {'Реванш','A return match'}, x = {'{n} нашёл{|а} вас через годы. Ни денег, ни шляпы, только та самая колода. «Не на деньги. На правду. Проигравший отвечает на один вопрос».','{n} has found you after all these years. No money, no hat, only that very deck. "Not for money. For the truth. The loser answers one question."'},
    o = { { {'Сыграть','Play'}, mood = 12, luck = 50, ok = { x = {'Вы выиграли и спросили, была ли та карта краплёной. «Все были. Я проиграл{|а} честно: смотрел{|а} не на карты, а на вас».','You won and asked whether that card had been marked. "They all were. I lost fairly: I was looking at you, not at the cards."'} }, no = { x = {'Вы проиграли. Вас спросили, счастливы ли вы. Вы тасовали колоду очень долго.','You lost. You were asked whether you were happy. You shuffled the deck for a very long time.'} } },
      { {'Накормить','Feed them'}, mood = 14, stress = -10, x = {'За супом выяснилось, что играть вы оба бросили в тот же вечер. Колоду сожгли в печи, дама горела последней.','Over soup it turned out that you had both given up cards that same night. You burned the deck in the stove; the queen went last.'} } } },
  { t = {'Та самая карта','That very card'}, x = {'Пришло письмо без слов. В конверте карта рубашкой вверх. Вы знаете, какая это карта и откуда.','A letter has come with no words in it. In the envelope is a card, face down. You know which card it is and where from.'},
    o = { { {'Перевернуть','Turn it over'}, mood = 14, stress = -8, x = {'На обратной стороне написано: «Не всё ли равно?» Вы смеялись минут десять. Потом повесили её на стену рубашкой наружу.','On the other side is written: "Does it matter?" You laughed for ten minutes or so. Then you hung it on the wall, face inwards.'} },
      { {'Сжечь, не глядя','Burn it unseen'}, stress = -18, x = {'Дым пошёл колечком. Среда прошла спокойно, впервые за годы.','The smoke went up in a ring. Wednesday passed quietly, for the first time in years.'} } } },
  { t = {'Две двери','Two doors'}, x = {'В один день пришли два письма. В одном зовут в экспедицию на край света, в другом учиться у великого мастера. Поезда уходят в один час с разных вокзалов.','Two letters came on one day. One calls you on an expedition to the edge of the world, the other to study under a great master. The trains leave at the same hour from different stations.'},
    o = { { {'На край света','To the edge of the world'}, st = { 2, 1, 1, 1, 4, -1 }, ec = 'fk_door1', ey = 10, mood = 14, energy = -20, mark = {'Экспедиция на край света.', 'An expedition to the edge of the world.'}, x = {'Край света оказался обрывом с чайкой. Чайка попросила хлеба. Вы вернулись крепче, выше и с обмороженным носом.','The edge of the world was a cliff with a gull. The gull asked for bread. You came back tougher, taller and with a frostbitten nose.'} },
      { {'К мастеру','To the master'}, st = { 4, 1, 5, 1, 1, -1 }, skill = 6, ec = 'fk_door2', ey = 10, mood = 8, mark = {'Ученичество у великого мастера.', 'An apprenticeship to a great master.'}, x = {'Мастер три месяца заставлял вас мести двор. На четвёртый вы поняли зачем, но объяснить не можете.','For three months the master had you sweep the yard. In the fourth you understood why, but cannot explain it.'} },
      { {'Остаться на вокзале','Stay at the station'}, ec = 'fk_door1', ey = 10, stress = 10, x = {'Вы купили пирожок и смотрели, как уходят оба поезда. Пирожок был с капустой. Вы помните каждый укус.','You bought a pie and watched both trains leave. It was a cabbage pie. You remember every bite.'} } } },
  { t = {'Второе письмо','The other letter'}, x = {'Вы нашли то, второе письмо. Мастер умер знаменитым. У него был один ученик, {n}, занявш{ий|ая} ваше место. На фотографии двор очень чистый.','You found the other letter. The master died famous. He had one pupil, {n}, who took your place. In the photograph the yard is very clean.'},
    o = { { {'Написать этому человеку','Write to that person'}, pal = 55, mood = 16, x = {'Ответ пришёл с первой почтой: «Всю жизнь завидую вам. Какая она, чайка?»','The answer came by return of post: "I have envied you all my life. What is the gull like?"'} },
      { {'Подмести свой двор','Sweep your own yard'}, stress = -20, x = {'На третий час вы что-то поняли. Наверное, то самое.','In the third hour you understood something. Probably that very thing.'} } } },
  { t = {'Открытка с чайкой','A postcard with a gull'}, x = {'Экспедиция тогда не вернулась, кроме одного человека. {n} {прислал|прислала} открытку: «Ваша койка была свободна всю дорогу. Мы клали на неё гитару».','The expedition never came back, all but one. {n} sent a postcard: "Your bunk was empty all the way. We kept the guitar on it."'},
    o = { { {'Купить гитару','Buy a guitar'}, pn = 6, mood = 14, x = {'Играете вы плохо, зато каждый вечер. Сосед уже выучил слова.','You play badly, but every evening. The neighbour has learned the words.'} },
      { {'Выпить за них молча','Drink to them in silence'}, stress = -12, mood = 4, x = {'Вы поставили лишний стакан. Утром он был пуст. Наверное, вы.','You put out an extra glass. In the morning it was empty. Probably you.'} } } },
  { t = {'Письмо самому себе','A letter to yourself'}, x = {'Чистый лист. Вы пишете человеку, который будет жить в вашем теле через двадцать лет. Хочется попросить о чём-то одном.','A blank sheet. You are writing to the person who will live in your body in twenty years. You want to ask for one thing.'},
    o = { { {'«Не умри бедным»','"Do not die poor"'}, write = 'rich', mood = 4 }, { {'«Не останься в одиночестве»','"Do not end up alone"'}, write = 'love', mood = 4 },
      { {'«Увидь мир»','"See the world"'}, write = 'road', mood = 4 }, { {'«Останься человеком»','"Stay decent"'}, write = 'pure', mood = 4 } },
    w = {'Конверт заклеен, адрес простой: вам же, через двадцать лет. Почтальон спросил, не проще ли подождать.','The envelope is sealed and the address is simple: yourself, in twenty years. The postman asked whether it would not be easier to wait.'} },
  { t = {'Письмо дошло','The letter arrived'}, x = {'Почтальон принёс письмо, такой же молодой, как тогда: это его сын. Внутри ваш почерк: {m}. Вы перечитали и не нашли, за что краснеть.','The postman brought a letter, as young as he was then: it is his son. Inside is your own hand: {m}. You read it twice and found nothing to blush for.'},
    o = { { {'Ответить: «Сделано»','Answer: "Done"'}, mood = 25, stress = -20, mark = {'Обещание самому себе сдержано.', 'A promise to oneself was kept.'}, x = {'Отправить ответ некуда. Вы положили его в старый карман, тот, с дыркой. Пусть провалится куда надо.','There is nowhere to send the answer. You put it in the old pocket, the one with a hole. Let it fall where it should.'} },
      { {'Угостить почтальона','Treat the postman'}, pn = 2, mood = 20, fame = 4, x = {'Он рассказал, что отец хранил это письмо в отдельном ящике и каждый год проверял, не торопится ли оно.','He said his father had kept the letter in a drawer of its own, and checked every year that it was not in a hurry.'} } } },
  { t = {'Письмо дошло','The letter arrived'}, x = {'Внутри ваш почерк, ещё круглый: {m}. Человек, который это писал, смотрит на вас из зеркала в прихожей и ждёт.','Inside is your hand, still round: {m}. The person who wrote it looks at you from the mirror in the hall and waits.'},
    o = { { {'Объясниться с зеркалом','Explain yourself to the mirror'}, stress = -14, mood = -4, x = {'Вы рассказали, как всё было. Зеркало выслушало, запотело и простило. Оно и само с трещиной.','You told it how everything had been. The mirror listened, misted over and forgave you. It has a crack of its own.'} },
      { {'Написать новое, ещё на двадцать','Write a new one, for twenty more'}, rew = 1, mood = 8, x = {'«Дай мне ещё немного времени», написали вы. Почерк вышел прежний, круглый.','"Give me a little more time," you wrote. The hand came out as before, round.'} } } },
  { t = {'Век пара','The age of steam'}, r = { {'Еда дешевле на 10%','Food is 10% cheaper'}, {'Полиция ходит пешком: ловят реже на 4','The police go on foot: caught less by 4'}, {'Кашляют все: нервы крепче, здоровье хуже не станет','Everybody coughs: nerves are strong'} },
    x = {'Мир гудит и пахнет углём. Всё изобретено, говорят газеты, осталось протереть стёкла. На вокзале дама спрашивает, не улетит ли от скорости шляпа.','The world hums and smells of coal. Everything has been invented, say the papers; it only remains to wipe the windows. At the station a lady asks whether the speed will blow off her hat.'},
    o = { { {'Надеть лучшее и выйти на улицу','Put on your best and go out'}, mood = 8, fame = 1, x = {'Шляпа улетела. Догнал её велосипедист и попросил вашей руки или хотя бы шляпы.','The hat did fly off. A cyclist caught it and asked for your hand, or at least for the hat.'} }, { {'Переждать дома, с чаем','Sit it out at home, with tea'}, stress = -10, x = {'Чай вскипел, свистнул и чуть не уехал.','The kettle boiled, whistled and almost drove away.'} } } },
  { t = {'Джаз и сухой закон','Jazz and the dry law'}, r = { {'Тайные дела приносят в полтора раза больше','Shadow firms bring in half as much again'}, {'Обычная торговля +8%','Ordinary trade +8%'}, {'Полиция злее: ловят чаще на 4','The police are fiercer: caught more by 4'} },
    x = {'Вино запретили, и все стали его пить. За дверью с надписью «Гробы» играет труба. Платья короче, ночи длиннее.','Wine has been banned, and everybody has started to drink it. Behind a door marked "Coffins" a trumpet is playing. Dresses are shorter, nights are longer.'},
    o = { { {'Надеть лучшее и выйти на улицу','Put on your best and go out'}, mood = 8, fame = 1, x = {'За гробами танцевали до утра. Полиция танцевала лучше всех.','Behind the coffins they danced until morning. The police danced best of all.'} }, { {'Переждать дома, с чаем','Sit it out at home, with tea'}, stress = -10, x = {'Чай подали в чашке из-под чая. По тем временам это было подозрительно.','The tea came in a teacup. In those days that was suspicious.'} } } },
  { t = {'Великий обвал','The great crash'}, r = { {'Торговля -12%, города беднеют','Trade -12%, towns grow poor'}, {'Вещи дешевле на 15%','Goods are 15% cheaper'}, {'На улицах грабят чаще','More robberies in the streets'} },
    x = {'Во вторник все были богаты. В среду биржевой маклер попросил у вас яблоко. У него было на чём сидеть: мешок акций.','On Tuesday everybody was rich. On Wednesday a stockbroker asked you for an apple. He had something to sit on: a sack of shares.'},
    o = { { {'Надеть лучшее и выйти на улицу','Put on your best and go out'}, mood = 8, fame = 1, x = {'Вы отдали маклеру яблоко. Он разделил его на доли и раздал проценты.','You gave the broker the apple. He cut it into shares and paid out the interest.'} }, { {'Переждать дома, с чаем','Sit it out at home, with tea'}, stress = -10, x = {'Вы заваривали вчерашнюю заварку. Завтра она станет позавчерашней, зато ваша.','You brewed yesterday\'s leaves again. Tomorrow they will be a day older, but they are yours.'} } } },
  { t = {'Карточки и затемнение','Ration cards and blackout'}, r = { {'Еда дороже на 30%, вещи на 15%','Food is 30% dearer, goods 15%'}, {'Темно: скрытность +6','It is dark: stealth +6'}, {'Чужим доверяют меньше: уговоры -3','Strangers are trusted less: persuading -3'} },
    x = {'Окна заклеены крестами, фонари не горят. Хлеб по карточкам, шутки тоже понемногу. Соседи, не говорившие десять лет, делят картошку.','Windows are crossed with tape, the lamps are out. Bread is rationed, and jokes are served in small portions too. Neighbours who have not spoken for ten years are sharing potatoes.'},
    o = { { {'Надеть лучшее и выйти на улицу','Put on your best and go out'}, mood = 8, fame = 1, x = {'В темноте все здороваются со всеми, на всякий случай. Так вы узнали весь город.','In the dark everybody greets everybody, just in case. That is how you met the whole town.'} }, { {'Переждать дома, с чаем','Sit it out at home, with tea'}, stress = -10, x = {'Чай был морковный. К нему дали настоящую тишину.','It was carrot tea. With it came real silence.'} } } },
  { t = {'Большая стройка','The great rebuilding'}, r = { {'Города растут, торговля +10%','Towns grow, trade +10%'}, {'Люди добрее: уговоры +4','People are kinder: persuading +4'}, {'Нападают реже','Fewer attacks'} },
    x = {'Всюду леса, раствор и свист. Каменщик кладёт кирпич и каждому даёт имя. «Это Зоя. Она будет держать окно».','Scaffolding, mortar and whistling everywhere. A bricklayer gives every brick a name. "This is Zoe. She will hold the window."'},
    o = { { {'Надеть лучшее и выйти на улицу','Put on your best and go out'}, mood = 8, fame = 1, x = {'Вам дали положить один кирпич. Вы назвали его в честь себя. Теперь вы держите водосточную трубу.','They let you lay one brick. You named it after yourself. Now you are holding up a drainpipe.'} }, { {'Переждать дома, с чаем','Sit it out at home, with tea'}, stress = -10, x = {'За окном строили так весело, что чай расплескался в такт.','They were building so merrily outside that the tea splashed in time.'} } } },
  { t = {'Все смотрят вверх','Everybody looks up'}, r = { {'Настроение растёт само','The mood rises by itself'}, {'Торговля +6%','Trade +6%'}, {'У полиции рации: ловят чаще на 3','The police have radios: caught more by 3'} },
    x = {'По радио пищит маленькая звезда, и вся улица стоит на крышах с биноклями. Дворник говорит, что убирать теперь придётся и там.','A little star beeps on the radio, and the whole street stands on the roofs with binoculars. The sweeper says somebody will have to clean up there, too.'},
    o = { { {'Надеть лучшее и выйти на улицу','Put on your best and go out'}, mood = 8, fame = 1, x = {'Вы загадали желание на спутник. Он исполняет их за полтора часа, по расписанию.','You made a wish on the satellite. It grants them every hour and a half, on schedule.'} }, { {'Переждать дома, с чаем','Sit it out at home, with tea'}, stress = -10, x = {'Чай в невесомости пока не подают. Вы попробовали. Скатерть в стирке.','Tea in weightlessness is not served yet. You tried. The tablecloth is in the wash.'} } } },
  { t = {'Время очередей','The time of queues'}, r = { {'Вещи дороже на 20%','Goods are 20% dearer'}, {'Торговля -6%, тайная +25%','Trade -6%, shadow trade +25%'}, {'Всё решает знакомство: уговоры +5','It is all about whom you know: persuading +5'} },
    x = {'Очередь тянется за угол. Спереди не знают, что дают, сзади не знают, что уже кончилось. В середине поженились двое.','The queue goes round the corner. In front they do not know what is being sold; behind they do not know it has run out. In the middle two people got married.'},
    o = { { {'Надеть лучшее и выйти на улицу','Put on your best and go out'}, mood = 8, fame = 1, x = {'Вы отстояли четыре часа и стали свидетелем на свадьбе. Давали, оказалось, крышки.','You queued for four hours and were a witness at the wedding. What they were selling, it turned out, was lids.'} }, { {'Переждать дома, с чаем','Sit it out at home, with tea'}, stress = -10, x = {'Чай был последний. Вы пили его медленно, как начальник.','It was the last of the tea. You drank it slowly, like a boss.'} } } },
  { t = {'Подплечники и деньги','Shoulder pads and money'}, r = { {'Торговля +15%','Trade +15%'}, {'Вещи дороже на 10%','Goods are 10% dearer'}, {'Угрозы +4: теперь так разговаривают','Threats +4: people talk like that now'} },
    x = {'Все говорят по телефону размером с утюг. Сосед купил пейджер и ждёт, когда он пискнет. Он не пищит. Сосед счастлив.','Everybody talks on a telephone the size of an iron. A neighbour has bought a pager and waits for it to beep. It does not. The neighbour is happy.'},
    o = { { {'Надеть лучшее и выйти на улицу','Put on your best and go out'}, mood = 8, fame = 1, x = {'Плечи прошли в дверь по одному. Вам предложили трижды купить и дважды продать.','Your shoulders went through the door one at a time. You were offered three things to buy and two to sell.'} }, { {'Переждать дома, с чаем','Sit it out at home, with tea'}, stress = -10, x = {'Чай теперь «бизнес-класса»: тот же, но чашка с ручкой.','The tea is now "business class": the same, but the cup has a handle.'} } } },
  { t = {'Мир в проводах','The wired world'}, r = { {'Камеры на столбах: ловят чаще на 7, скрытность -5','Cameras on poles: caught more by 7, stealth -5'}, {'Вещи дешевле на 10%','Goods are 10% cheaper'}, {'Нападают реже, скучают чаще','Fewer attacks, more boredom'} },
    x = {'Можно написать человеку на другом конце света. Вы написали: «Привет». Ответ пришёл через секунду: «Кто это?» Вы задумались.','You can write to somebody at the other end of the world. You wrote: "Hello." The answer came in a second: "Who is this?" It made you think.'},
    o = { { {'Надеть лучшее и выйти на улицу','Put on your best and go out'}, mood = 8, fame = 1, x = {'На улице никого. Все дома, пишут друг другу, какая хорошая погода.','There is nobody in the street. Everybody is at home, writing to each other about the fine weather.'} }, { {'Переждать дома, с чаем','Sit it out at home, with tea'}, stress = -10, x = {'Вы сфотографировали чай. Чай остыл, зато понравился шестерым.','You photographed the tea. It went cold, but six people liked it.'} } } },
  { t = {'Паровой человек','The steam man'}, x = {'Изобретатель построил парового человека. Он ходит, кланяется и варит кофе в груди. Не хватает {m}, чтобы научить его останавливаться.','An inventor has built a steam man. It walks, bows and makes coffee in its chest. He is {m} short of teaching it to stop.'},
    o = { { {'Вложить {m}','Put in {m}'}, put = 1 }, { {'Пройтись с ним под руку','Take a walk arm in arm with it'}, mood = 12, energy = -15, fame = 3, x = {'Вы дошли до соседнего города. Он не умел останавливаться, вы постеснялись сказать.','You walked to the next town. It could not stop, and you were too shy to say so.'} }, { {'Уступить дорогу','Make way'}, mood = 3, x = {'Паровой человек приподнял шляпу. Под ней был свисток.','The steam man raised his hat. There was a whistle under it.'} } } },
  { t = {'Гроб с музыкой','A coffin with music'}, x = {'Хозяин похоронной конторы шепчет: «Гробы двойные. Сверху подушка, снизу ром. Ваши {m}, мои похороны».','The undertaker whispers: "The coffins are double. A cushion above, rum below. Your {m}, my funerals."'},
    o = { { {'Вложить {m}','Put in {m}'}, put = 1 }, { {'Сыграть в оркестре на похоронах','Play in the funeral band'}, mood = 8, try = { 5, 25 }, ok = { fame = 4, g = { 20, 40 }, x = {'Покойник подпевал. Вам насыпали в футляр {s}.', 'The deceased sang along. They filled your case with {s}.'} }, no = { x = {'Вы начали с польки. Вдова смеялась, потом плакала, потом снова смеялась.','You began with a polka. The widow laughed, then cried, then laughed again.'} } }, { {'Донести','Report it'}, fame = -3, x = {'Начальник полиции поблагодарил и попросил не отвлекать: у него как раз похороны.','The police chief thanked you and asked not to be disturbed: he had a funeral to attend.'} } } },
  { t = {'Завод за пиджак','A factory for a jacket'}, x = {'Фабрикант продаёт завод за {m} и просит в придачу ваш пиджак. На заводе двести станков и ни одного заказа. Пиджак тёплый.','A factory owner is selling his works for {m}, with your jacket thrown in. There are two hundred machines and not a single order. The jacket is warm.'},
    o = { { {'Отдать {m} и пиджак','Give {m} and the jacket'}, put = 1 }, { {'Отдать только пиджак','Give only the jacket'}, fame = 5, mood = 8, x = {'Он надел его и заплакал. В кармане был ваш бутерброд.','He put it on and wept. Your sandwich was in the pocket.'} }, { {'Посоветовать устроиться сторожем','Suggest he become a watchman'}, mood = 3, x = {'Он и устроился, на свой завод. Говорит, впервые его кто-то сторожит.','So he did, at his own factory. He says it is the first time anybody has guarded it.'} } } },
  { t = {'Корова в подвале','A cow in the cellar'}, x = {'У соседей в подвале корова. Настоящая. Её зовут Тётя Лида, чтобы никто не догадался. Нужны {m} на сено и молчание.','The neighbours keep a cow in the cellar. A real one. They call her Aunt Lydia so that nobody guesses. They need {m} for hay, and silence.'},
    o = { { {'Вложить {m} в Тётю Лиду','Put {m} into Aunt Lydia'}, put = 1 }, { {'Носить молоко детям по ночам','Carry milk to the children at night'}, fame = 12, mood = 15, energy = -10, x = {'Патруль спросил, что булькает. «Радость», сказали вы. Пропустили.','The patrol asked what was gurgling. "Joy," you said. They let you through.'} }, { {'Ничего не слышать','Hear nothing'}, stress = -4, x = {'«Му», сказала Тётя Лида. «Простудилась», сказали соседи.','"Moo," said Aunt Lydia. "She has a cold," said the neighbours.'} } } },
  { t = {'Дом из ящиков','A house of crates'}, x = {'Инженер складывает дома из готовых ящиков: утром пусто, вечером дым из трубы. Просит {m} на первый подъёмный кран.','An engineer puts houses together out of ready crates: an empty lot in the morning, smoke from the chimney at night. He wants {m} for the first crane.'},
    o = { { {'Вложить {m}','Put in {m}'}, put = 1 }, { {'Поработать на кране самому','Work the crane yourself'}, skill = 8, mood = 10, energy = -12, x = {'Сверху всё выглядит поправимым. Один балкон вы поставили соседям на кухню, они довольны.','From above everything looks mendable. One balcony you set down in somebody\'s kitchen, and they are pleased.'} }, { {'Постоять и посмотреть','Stand and watch'}, mood = 5, x = {'Рядом стояли ещё сорок человек. Инженер кланялся.','Forty others stood beside you. The engineer took a bow.'} } } },
  { t = {'Участок на Луне','A plot on the Moon'}, x = {'Господин с глобусом продаёт участки на Луне. Вид на Землю, без соседей, воздух привозной. Ваш стоит {m}.','A gentleman with a globe sells plots on the Moon. A view of the Earth, no neighbours, air to be brought in. Yours costs {m}.'},
    o = { { {'Купить за {m}','Buy for {m}'}, put = 1 }, { {'Построить ракету с мальчишками','Build a rocket with the boys'}, mood = 14, try = { 4, 20 }, ok = { fame = 7, x = {'Ракета взлетела выше пожарной каланчи и вернулась с чьим-то бельём. Город аплодировал.','The rocket rose above the fire tower and came back with somebody\'s washing. The town applauded.'} }, no = { x = {'Ракета улетела вбок. Теперь у аптекаря есть второй вход.','The rocket went sideways. Now the chemist has a second entrance.'} } }, { {'Спросить про налог на участок','Ask about the land tax'}, mood = 4, x = {'Господин сложил глобус и ушёл очень быстро.','The gentleman folded his globe and left very quickly.'} } } },
  { t = {'Джинсы','Jeans'}, x = {'В подворотне предлагают тюк джинсов за {m}. На одних сзади написано «Мотороллер». Говорят, это и есть фирма.','In a gateway somebody offers a bale of jeans for {m}. One pair has "Motor scooter" written on the back. That, they say, is the brand.'},
    o = { { {'Взять тюк за {m}','Take the bale for {m}'}, put = 1 }, { {'Составить список очереди и вести его','Make a list of the queue and keep it'}, fame = 8, stress = 8, x = {'Через час вас звали по отчеству. Через два начальник склада пришёл записаться.','In an hour they were calling you sir or madam. In two the warehouse manager came to put his name down.'} }, { {'Сшить самому из чехла от дивана','Sew a pair from a sofa cover'}, skill = 6, mood = 12, x = {'Вышли отличные, в цветочек. Через месяц так ходил весь район.','They came out splendid, with little flowers. In a month the whole district wore them.'} } } },
  { t = {'Пирамида','The pyramid'}, x = {'Человек с белыми зубами рисует треугольник: вы наверху, под вами все остальные. Вход {m}. Он сам, кажется, нарисован.','A person with white teeth draws a triangle: you on top, everybody else below. Entry is {m}. He seems to be drawn himself.'},
    o = { { {'Войти за {m}','Enter for {m}'}, put = 1 }, { {'Перерисовать треугольник вверх ногами','Redraw the triangle upside down'}, mood = 8, try = { 4, 25 }, ok = { fame = 8, x = {'Зал замолчал, посчитал и пошёл за деньгами к выходу. Зубы погасли.','The hall fell silent, did the sum and went to the exit for its money. The teeth went dark.'} }, no = { x = {'Вам похлопали и приняли в совет директоров. Сбежали через кухню.','They applauded and put you on the board of directors. You escaped through the kitchen.'} } }, { {'Выпить бесплатный кофе и уйти','Drink the free coffee and leave'}, mood = 5, energy = 5, x = {'Это был единственный доход, который там кто-либо получил.','It was the only income anybody ever had there.'} } } },
  { t = {'Сайт про носки','A site about socks'}, x = {'Два студента хотят продавать носки по проводам. По одному. «Теряют же по одному!» Не хватает {m} и пары стульев.','Two students want to sell socks over the wires. One at a time. "People lose them one at a time!" They are short of {m} and a couple of chairs.'},
    o = { { {'Вложить {m}','Put in {m}'}, put = 1 }, { {'Отдать стулья','Give them the chairs'}, fame = 4, mood = 8, x = {'Стулья потом стояли в музее. Под стеклом, с табличкой и вашей жвачкой снизу.','The chairs later stood in a museum. Under glass, with a plate, and your chewing gum underneath.'} }, { {'Завести дневник в сети','Start a diary on the net'}, stress = -5, luck = 33, ok = { fame = 15, x = {'Вы написали, как искали тапок. Прочли сорок тысяч человек. Тапок нашёл читатель из Перу.','You wrote about looking for a slipper. Forty thousand people read it. A reader in Peru found the slipper.'} }, no = { x = {'Вас читает один человек. Он ставит лайк в три часа ночи. Вы беспокоитесь за него.','One person reads you. They leave a like at three in the morning. You worry about them.'} } } } },
  { t = {'Чудо окупилось','The wonder paid off'}, x = {'«{t}». Помните? Над вами смеялась вся улица. Теперь улица стоит под дверью, а в конверте {m}.','"{t}". Remember? The whole street laughed at you. Now the street is standing at your door, and in the envelope is {m}.'},
    o = { { {'Взять деньги молча','Take the money in silence'}, gv = 10, src = 'world', mood = 16, x = {'Молчание вышло очень громким.','It was a very loud silence.'} },
      { {'Угостить улицу','Treat the street'}, gv = 9, src = 'world', fame = 8, mood = 20, x = {'Десятую часть съели и выпили. Те, кто смеялся, пели громче всех.','A tenth was eaten and drunk. Those who had laughed sang the loudest.'} } } },
  { t = {'Чудо лопнуло','The wonder burst'}, x = {'«{t}». Помните? Вам прислали остатки: болт, извинение и групповую фотографию. На ней все ещё верят.','"{t}". Remember? They sent you the remains: a bolt, an apology and a group photograph. In it everybody still believes.'},
    o = { { {'Повесить фотографию на стену','Hang the photograph on the wall'}, mood = 4, x = {'Вы на ней тоже есть, с краю. И вы тоже верите. Хорошее было лицо.','You are in it too, at the edge. And you believe as well. It was a good face.'} },
      { {'Искать виноватых','Look for somebody to blame'}, stress = 8, try = { 4, 10 }, ok = { gv = 4, src = 'biz', x = {'Виноватый нашёлся в соседнем кафе. Вернул {s}.', 'The one to blame was in the café next door. He gave back {s}.'} }, no = { x = {'Виноватых сорок человек, и у всех ваша расписка с виньеткой.','Forty people are to blame, and all of them hold the same receipt with a flourish.'} } } } },
  -- the town's life reaches the hero: the work closed, a resource runs out, a plague, the town empties, a new tax
  { t = {'Ворота на замке','The gate is locked'}, x = {'Утром на воротах висел замок и бумага. Бумагу читали вслух, замок трогали руками, будто он что-то объяснит.','In the morning the gate had a lock and a paper on it. The paper was read aloud; the lock was touched, as if it would explain.'},
    o = { { {'Требовать расчёт до копейки','Demand every cent owed'}, try = { 5, 40 }, ok = { g = { 8, 10 }, src = 'biz', x = {'Хозяин отсчитал, не глядя в глаза. Кое-кто из ваших ушёл ни с чем.','The owner counted it out without looking at you. Some of the others left with nothing.'} }, no = { mood = -5, x = {'«Касса пуста, приходите в четверг». Четверг не наступил.','"The till is empty, come on Thursday." Thursday never came.'} } },
      { {'Попросить рекомендацию','Ask for a reference'}, rec = true, mood = -2, x = {'Бумагу подписали охотно: это единственное, что тут ещё бесплатно.','They signed the paper gladly: it was the only thing still free here.'} },
      { {'Проводить цех с бригадой','See the shop off with the crew'}, pn = 3, pal = 30, mood = 6, x = {'Пели до ночи. Мастер обещал позвать вас, если где-то откроется.','You sang till night. The foreman promised to call you if something opened.'} } } },
  { t = {'Последние годы','The last years'}, x = {'Говорят, того, ради чего стоит {c}, осталось года на два. Старики спорят, молодые уже считают, сколько стоит билет.','They say what {c} lives on will last two more years. The old men argue; the young already count the price of a ticket.'},
    o = { { {'Откладывать на переезд','Save up for the move'}, mood = -3, x = {'Копилка стоит на виду, чтобы стыдно было тратить.','The money box stands in plain view, so spending would be shameful.'} },
      { {'Выучиться другому делу','Learn another trade'}, pn = 6, energy = -12, skill = 4, x = {'Вечерами вы учились у старого мастера. Он брал недорого: ему тоже некуда ехать.','In the evenings you learnt from an old master. He charged little: he has nowhere to go either.'} },
      { {'Не верить слухам','Do not believe the rumours'}, mood = 3, x = {'Такое говорят каждые десять лет. Пока что.','They say that every ten years. So far.'} } } },
  { t = {'Мор','The sickness'}, x = {'В городе болезнь. Двери с мелом, пустые лавки, доктор ходит без шляпы, потому что некогда.','There is sickness in town. Chalk on the doors, empty shops, the doctor goes hatless because there is no time.'},
    o = { { {'Помогать в больнице','Help at the hospital'}, try = { 2, 55 }, ok = { fame = 6, mood = 4, energy = -15, x = {'Вас запомнили в каждом доме, где вы были.','Every house you came to remembered you.'} }, no = { fame = 6, health = -15, x = {'Вы заболели сами. Вас выхаживали те, кого выхаживали вы.','You fell ill yourself. The people you nursed nursed you.'} } },
      { {'Запереться и переждать','Lock the door and wait'}, mood = -6, energy = 8, x = {'Две недели вы читали одну книгу. Книгу вы теперь знаете лучше соседей.','For two weeks you read one book. You know it better than your neighbours now.'} },
      { {'Скупить лекарства впрок','Buy medicine ahead'}, pn = 8, health = 4, x = {'Аптекарь взял вдвое. Половину вы потом раздали.','The chemist charged double. Later you gave half of it away.'} } } },
  { t = {'Пустеющая улица','An emptying street'}, x = {'Соседи грузят телегу: комод, фикус, кошку в корзине. Через дом — то же самое. Улица смотрит на вас.','The neighbours load a cart: a chest, a fig plant, a cat in a basket. Two doors down, the same. The street looks at you.'},
    o = { { {'Купить их мебель за бесценок','Buy their furniture for nothing'}, pn = 4, mood = 3, x = {'Комод хороший. Фикус они забрали.','A good chest. They took the fig.'} },
      { {'Проводить до станции','See them to the station'}, pal = 25, energy = -6, x = {'На прощание оставили адрес. Сказали, там есть работа.','They left their address. They said there is work there.'} },
      { {'Остаться назло','Stay out of spite'}, fame = 3, mood = -2, x = {'Тех, кто остался, в городе теперь знают по имени.','The ones who stayed are known by name in town now.'} } } },
  { t = {'Новый налог','A new tax'}, x = {'Мэрия подняла налог. Объявление висит у булочной, и булочник смотрит на него, как на погоду.','The town hall raised the tax. The notice hangs by the bakery, and the baker looks at it like at the weather.'},
    o = { { {'Подписать жалобу','Sign the complaint'}, fame = 2, luck = 40, ok = { x = {'Жалоб набралось триста. Налог вернули через год.','Three hundred signed. The tax went back down a year later.'} }, no = { mood = -2, x = {'Жалобу приняли и подшили. Очень аккуратно.','The complaint was accepted and filed. Very neatly.'} } },
      { {'Платить молча','Pay and keep quiet'}, mood = -3, x = {'Налог платят все. Молча — почти все.','Everyone pays. Almost everyone quietly.'} },
      { {'Прятать часть дохода','Hide part of your income'}, luck = 60, ok = { g = { 4, 6 }, src = 'world', x = {'Никто не спросил.','Nobody asked.'} }, no = { case = { 'debt', 15, 0 }, x = {'Инспектор оказался внимательным.','The inspector was attentive.'} } } } },
  -- the axe at work
  { t = {'Слух о закрытии','Talk of closing'}, x = {'В курилке шепчут: хозяин ищет покупателя, а пока покупателя нет, закроют. Мастер молчит громче обычного.','In the smoking room they whisper: the owner wants a buyer, and without one they will close. The foreman is louder in his silence.'},
    o = { { {'Работать за двоих','Work for two'}, energy = -15, luck = 55, ok = { raise = 5, x = {'Цех отстояли. Вас заметили.','The shop was saved. You were noticed.'} }, no = { quit = {'Цех закрыли, несмотря ни на что.','The shop closed regardless.'}, g = { 6, 6 }, src = 'biz', x = {'Дали расчёт за две недели.','You got two weeks\' pay.'} } },
      { {'Искать место заранее','Look for a new place now'}, mood = -2, x = {'На бирже вас записали первым. Пока не позвали.','The exchange put you first on the list. No call yet.'} },
      { {'Не слушать курилку','Ignore the smoking room'}, mood = 2, x = {'В курилке говорят о закрытии каждую осень.','The smoking room talks of closing every autumn.'} } } },
  { t = {'Сын хозяина','The owner\'s son'}, x = {'Ваш новый начальник — сын хозяина, двадцать два года, новые ботинки. Он хочет, чтобы всё было «как в столице».','Your new chief is the owner\'s son, twenty-two, new boots. He wants everything "as in the capital".'},
    o = { { {'Учить его делу','Teach him the trade'}, try = { 5, 45 }, ok = { raise = 15, x = {'Через полгода он говорил вашими словами. И платил больше.','In half a year he spoke your words. And paid more.'} }, no = { raise = -10, x = {'Он решил, что вы метите на его место.','He decided you were after his chair.'} } },
      { {'Делать как велено','Do as you are told'}, mood = -4, x = {'Как в столице не вышло. Вышло как у него.','It did not turn out as in the capital. It turned out as with him.'} },
      { {'Уйти','Leave'}, quit = {'Вы ушли сами. Сын хозяина даже не понял почему.','You left of your own accord. The owner\'s son never understood why.'}, mood = 4, x = {'Дверь вы закрыли тихо.','You closed the door quietly.'} } } },
  { t = {'Новая машина','The new machine'}, x = {'Привезли машину, которая делает за час то, что вы — за день. При ней нужен один человек. Вас пятеро.','A machine came that does in an hour what you do in a day. It needs one man. There are five of you.'},
    o = { { {'Выучиться на ней работать','Learn to work it'}, try = { 4, 45 }, ok = { raise = 18, skill = 4, x = {'Этим одним стали вы.','You became that one man.'} }, no = { quit = {'При машине оставили другого.','Someone else was kept at the machine.'}, g = { 6, 6 }, src = 'biz', x = {'Дали расчёт и пожелали удачи.','You were paid off and wished luck.'} } },
      { {'Подсыпать песку в шестерни','Put sand in the gears'}, luck = 45, ok = { mood = 5, x = {'Машину увезли чинить. Надолго.','The machine went away for repair. For a long time.'} }, no = { case = { 'felony', 40, 30 }, quit = {'Вас уволили за порчу машины.','You were dismissed for wrecking the machine.'}, x = {'Песок нашли. И ваши следы.','They found the sand. And your footprints.'} } },
      { {'Уйти с пособием','Leave with a payoff'}, quit = {'Вы ушли, пока давали пособие.','You left while there was a payoff.'}, g = { 10, 8 }, src = 'biz', x = {'Пять недель жалованья за пять лет. Честно.','Five weeks\' wages for five years. Fair.'} } } },
  { t = {'Красный карандаш','The red pencil'}, x = {'Мастер обвёл ваш брак красным и повесил на доску. Сказал, что в следующий раз карандаш будет толще.','The foreman circled your botched work in red and pinned it up. He said next time the pencil would be thicker.'},
    o = { { {'Подтянуться','Pull yourself together'}, energy = -15, skill = 3, x = {'Месяц вы приходили первым. Доска опустела.','For a month you came in first. The board was cleared.'} },
      { {'Попросить снисхождения','Ask for leniency'}, try = { 5, 50 }, ok = { mood = 2, x = {'Мастер вздохнул и снял лист.','The foreman sighed and took it down.'} }, no = { raise = -10, x = {'Снисхождение у него платное. Из вашего жалованья.','His leniency is paid. Out of your wages.'} } },
      { {'Уйти, пока не выгнали','Go before you are thrown out'}, quit = {'Вы ушли сами.','You left of your own accord.'}, x = {'Карандаш остался без работы. Вы тоже.','The pencil was out of work. So were you.'} } } },
  { t = {'Записка в бутерброде','A note in the sandwich'}, x = {'В обеде записка: «Конкуренты платят на четверть больше. Спросите у сторожа». Сторож подмигивает.','A note in your lunch: "Our rivals pay a quarter more. Ask the watchman." The watchman winks.'},
    o = { { {'Перейти к ним','Go over to them'}, quit = {'Вы ушли к конкурентам.','You went over to the rivals.'}, g = { 15, 10 }, src = 'biz', x = {'Подъёмные выдали сразу. Место — с понедельника, ищите сами.','They paid a bonus at once. The place is yours from Monday; find it yourself.'} },
      { {'Показать записку хозяину','Show the note to the owner'}, try = { 5, 50 }, ok = { raise = 20, x = {'Хозяин прибавил, лишь бы вы остались.','The owner raised your pay to keep you.'} }, no = { mood = -4, x = {'«Так идите». Вы не пошли.','"Then go." You did not.'} } },
      { {'Съесть записку','Eat the note'}, mood = 2, x = {'С горчицей она была ничего.','With mustard it was not bad.'} } } },
  { t = {'Проводы на пенсию','A farewell to work'}, x = {'Вам вручают часы с гравировкой и намекают, что годы идут. Часы идут тоже.','They hand you a watch with an engraving and hint that the years go by. So does the watch.'},
    o = { { {'Уйти на пенсию','Retire'}, quit = {'Вас проводили на пенсию.','You were seen off into retirement.'}, pens = 4, mood = 6, mark = {'Ушли на пенсию с часами.','Retired with a watch.'}, x = {'Пенсия маленькая, но каждую неделю.','The pension is small, but it comes every week.'} },
      { {'Поработать ещё','Work on'}, energy = -6, x = {'Часы вы спрятали. Работаете дальше.','You hid the watch. You work on.'} } } },
  { t = {'Сокращение','Layoffs'}, x = {'На доске список: одного человека из вашего отдела уволят. Имя впишут в пятницу карандашом.','A list on the board: one person in your department will go. The name will be written in on Friday, in pencil.'},
    o = { { {'Работать так, чтобы не вписали','Work so that it is not you'}, energy = -15, try = { 2, 55 }, ok = { skill = 3, x = {'Вписали должность, на которой никого не было. Бухгалтерия довольна.','They wrote in a post that nobody held. The accounts are happy.'} }, no = { quit = {'Вас сократили.','You were laid off.'}, stress = 15, x = {'Вписали вас. Почерк красивый.','They wrote you in. Nice handwriting.'} } },
      { {'Пойти к начальнику поговорить','Go and talk to the boss'}, try = { 5, 50 }, ok = { raise = 3, x = {'Он сам боялся этой пятницы. Список порвали вместе.','He feared that Friday himself. You tore up the list together.'} }, no = { quit = {'Вас сократили.','You were laid off.'}, stress = 12, x = {'«Как хорошо, что вы сами зашли», — сказал он.','"How good of you to drop in," he said.'} } },
      { {'Уйти самому с отступными','Leave yourself, with a payoff'}, quit = {'Вы ушли с отступными.','You left with a payoff.'}, g = { 6, 4 }, src = 'biz', x = {'Вас проводили тортом. Оставшиеся смотрели на торт с завистью.','You were seen off with a cake. Those who stayed looked at it with envy.'} } } },
  -- what happens on a run
  { t = {'Голосует на обочине','Thumbing a ride'}, x = {'На обочине старуха с гусем голосует так, будто дорога — её.','An old woman with a goose by the road thumbs a lift as if the road were hers.'},
    o = { { {'Подвезти','Give her a ride'}, mood = 4, g = { 1, 2 }, src = 'world', x = {'Гусь всю дорогу смотрел на груз. Старуха — на вас.','The goose stared at the load all the way. The old woman, at you.'} },
      { {'Ехать мимо','Drive on'}, mood = -2, x = {'В зеркале она грозила вслед. Гусь — тоже.','In the mirror she shook her fist. So did the goose.'} } } },
  { t = {'Мост закрыт','The bridge is shut'}, x = {'Мост закрыт: чинят. Объезд по броду, брод по колено, и это колено высокого человека.','The bridge is shut for repair. The detour is a ford, knee deep, and that is a tall man\'s knee.'},
    o = { { {'Вброд','Through the ford'}, try = { 3, 60 }, ok = { mood = 4, x = {'Прошли. Рабочие на мосту аплодировали.','You made it. The workers on the bridge applauded.'} }, no = { energy = -15, health = -4, x = {'Застряли. Вытаскивали всем селом.','You got stuck. The whole village pulled you out.'} } },
      { {'Ждать, пока откроют','Wait till it opens'}, energy = -6, raise = -1, x = {'Ждали два часа. Опоздание записали в книжку.','You waited two hours. The lateness went into the book.'} } } },
  { t = {'Человек с жезлом','A man with a baton'}, x = {'Регулировщик на пустом перекрёстке машет жезлом и говорит, что груз надо досмотреть. За досмотр — {$3}.','A traffic man at an empty crossing waves his baton and says the load needs inspecting. For the inspection, {$3}.'},
    o = { { {'Заплатить','Pay'}, pn = 3, x = {'Досмотр занял секунду: он посмотрел на деньги.','The inspection took a second: he looked at the money.'} },
      { {'Спросить его фамилию','Ask for his name'}, try = { 5, 50 }, ok = { mood = 5, x = {'Фамилия у него вдруг пропала, и сам он тоже.','His name suddenly vanished, and so did he.'} }, no = { pn = 6, x = {'Фамилию он назвал. И новую цену.','He gave his name. And a new price.'} } } } },
  { t = {'Лиса на дороге','A fox on the road'}, x = {'Посреди дороги сидит лиса и не уходит. Смотрит, будто ждёт попутку.','A fox sits in the middle of the road and will not move. It looks as if it waits for a lift.'},
    o = { { {'Объехать по полю','Go round through the field'}, luck = 60, ok = { mood = 3, x = {'Поле оказалось ровным. Лиса проводила взглядом.','The field was smooth. The fox watched you go.'} }, no = { energy = -10, x = {'В поле была канава. Лиса знала.','There was a ditch in the field. The fox knew.'} } },
      { {'Подождать','Wait'}, mood = 2, energy = -3, x = {'Через пять минут лиса ушла. Видимо, вы ей не по пути.','In five minutes the fox left. You were not going her way.'} } } },
  { t = {'Шофёр в беде','A driver in trouble'}, x = {'На обочине встал чужой грузовик. Шофёр машет обеими руками и шапкой.','A strange lorry has stopped by the road. The driver waves both hands and his cap.'},
    o = { { {'Помочь с мотором','Help with the engine'}, try = { 3, 55 }, ok = { pal = 35, energy = -8, x = {'Завели. Он записал ваш адрес и обещал рыбы.','It started. He wrote down your address and promised fish.'} }, no = { energy = -12, x = {'Не завели. Зато испачкались вместе.','It would not start. But you got dirty together.'} } },
      { {'Пообещать прислать помощь','Promise to send help'}, mood = -1, x = {'Вы сказали на заправке. Наверное, кто-нибудь доехал.','You told them at the petrol stop. Someone probably went.'} } } },
  { t = {'Заяц в вагоне','A stowaway'}, x = {'В тамбуре прячется мальчишка без билета. Говорит, едет к отцу, а отец в другом городе и не знает.','A boy without a ticket hides in the vestibule. He says he is going to his father, who lives in another town and does not know.'},
    o = { { {'Не заметить','Do not notice'}, mood = 5, luck = 70, ok = { x = {'На станции его встретили. Отец знал.','At the station he was met. His father knew.'} }, no = { raise = -2, x = {'Контролёр заметил вас обоих. Штраф вычли у вас.','The inspector noticed you both. The fine came out of your pay.'} } },
      { {'Сдать начальнику поезда','Hand him to the guard'}, mood = -4, x = {'Мальчишку высадили на полустанке. Он не плакал. Вы — почти.','The boy was put off at a halt. He did not cry. You nearly did.'} } } },
  { t = {'Корова на путях','A cow on the line'}, x = {'На путях корова. Пастух машет, корова жуёт, машинист ругается на языке, которого нет в словарях.','A cow on the line. The herdsman waves, the cow chews, the driver swears in a language no dictionary knows.'},
    o = { { {'Сойти и увести корову','Get down and lead her off'}, try = { 1, 55 }, ok = { fame = 2, x = {'Корова пошла за вами, как за родным.','The cow followed you as if you were family.'} }, no = { energy = -10, mood = -2, x = {'Корова пошла. Но не туда и не с вами.','The cow went. But not that way and not with you.'} } },
      { {'Ждать пастуха','Wait for the herdsman'}, energy = -4, x = {'Пастух пришёл через двадцать минут, извинился и угостил молоком.','The herdsman came in twenty minutes, said sorry and gave you milk.'} } } },
  -- after a luxury
  { t = {'Чашка с лимоном','The bowl with lemon'}, x = {'Принесли чашку с тёплой водой и лимоном. Вы её выпили. Это было для рук. Весь зал вежливо смотрит.','They brought a bowl of warm water with lemon. You drank it. It was for the hands. The whole room is politely watching.'},
    o = { { {'Попросить добавки','Ask for more'}, mood = 8, try = { 5, 35 }, ok = { fame = 6, x = {'Через неделю её пили все. Это теперь манеры.','A week later everybody was drinking it. It is manners now.'} }, no = { x = {'Официант принёс вторую. С ложкой и сочувствием.','The waiter brought another. With a spoon and sympathy.'} } },
      { {'Вымыть руки в супе','Wash your hands in the soup'}, mood = 10, stress = -6, x = {'Равновесие восстановлено. Суп был холодный, к счастью.','Balance was restored. The soup was cold, luckily.'} } } },
  { t = {'Перчатка','The glove'}, x = {'На ваш стол падает перчатка. Молодой человек говорит, что вы сели на его честь. Вы приподнимаетесь: и правда, шляпа.','A glove falls onto your table. A young man says you are sitting on his honour. You get up: it is a hat indeed.'},
    o = { { {'Дуэль на десертных ложках','A duel with dessert spoons'}, mood = 10, try = { 3, 25 }, ok = { fame = 8, x = {'Крем был на стенах, на люстре и на нём. Газета дала счёт 7:2.','There was cream on the walls, on the chandelier and on him. The paper gave the score as 7:2.'} }, no = { x = {'Он оказался кондитером. Вас отстирывали втроём.','He turned out to be a confectioner. It took three people to clean you.'} } },
      { {'Купить ему новую шляпу','Buy him a new hat'}, pn = 6, pal = 46, x = {'Он заплакал: такой хорошей у него не было. Теперь вы друзья.','He wept: he had never had such a good one. Now you are friends.'} } } },
  { t = {'Вас уже обслужили','You have been served already'}, x = {'Гардеробщик удивлён: ваше пальто час назад забрал человек с вашим лицом. И оставил щедрые чаевые. От вашего имени.','The cloakroom man is surprised: an hour ago a man with your face collected your coat. And left a generous tip. In your name.'},
    o = { { {'Ждать двойника до закрытия','Wait for the double until closing'}, mood = 8, try = { 6, 25 }, ok = { skill = 3, x = {'Он пришёл за зонтом. Оказался актёром, который изображает вас в пьесе. Пьеса хвалебная.','He came back for the umbrella. He was an actor who plays you on stage. The play is flattering.'} }, no = { x = {'Не пришёл. Зато вернулось пальто, вычищенное и с билетом в театр в кармане.','He did not come. But the coat came back, cleaned and with a theatre ticket in the pocket.'} } },
      { {'Надеть его пальто','Put on his coat'}, g = { 2, 20 }, src = 'world', y = {'В кармане нашлись ключ, пуговица и {s}.','In the pocket there were a key, a button and {s}.'} } } },
  { t = {'Официант с идеей','A waiter with an idea'}, x = {'Официант наклоняется: он скопил половину суммы на своё кафе. Второй половины нет: {$20}. Суп он носит, как корону.','The waiter leans over: he has saved half of the money for a cafe of his own. The other half is missing: {$20}. He carries soup as if it were a crown.'},
    o = { { {'Войти в долю · {$20}','Go into it with him · {$20}'}, pn = 20, luck = 55, ok = { g = { 40, 30 }, src = 'world', y = {'Через год кафе открылось. Он принёс вашу долю с процентами: {s}.','A year later the cafe opened. He brought your share with interest: {s}.'} }, no = { g = { 8, 4 }, src = 'world', y = {'Кафе прогорело к зиме. Он вернул, сколько смог: {s}.','The cafe went under by winter. He paid back what he could: {s}.'} } },
      { {'Дать на чай и совет','Give a tip and some advice'}, pn = 3, mood = 4, x = {'Чаевые он взял, совет записал на манжете. Манжету потом постирали.','He took the tip and wrote the advice on his cuff. The cuff was later washed.'} } } },
  -- the heist of the century: an invitation, a target, three pages, a flight if the alarm went up, the split, what follows
  { t = {'Записка под дверью','A note under the door'}, x = {'«Есть работа. Не на одну ночь, а на всю жизнь. Вас рекомендовали». Записка пахнет порохом и корицей.','"There is a job. Not for one night but for a lifetime. You were recommended." The note smells of gunpowder and cinnamon.'},
    o = { { {'Прийти и послушать','Come and listen'}, stress = 4, nx = 'he_pick', x = {'На столе карта, четыре крестика и булочки.','On the table lies a map with four crosses, and buns.'} },
      { {'Сжечь записку','Burn the note'}, x = {'Пламя было зелёным. Корица чувствовалась ещё неделю.','The flame was green. The cinnamon lingered for another week.'} },
      { {'Отнести в полицию','Take it to the police'}, fame = 2, x = {'Сержант прочёл, покраснел и спросил, понравились ли вам булочки.','The sergeant read it, blushed and asked whether you had liked the buns.'} } } },
  { t = {'Четыре крестика','Four crosses'}, x = {'Почтовый поезд с жалованьем округи. Казино «Фортуна». Алмаз «Слеза коменданта». Монетный двор. Чем больше куш, тем меньше шансов. Снаряжение — за ваш счёт.','The mail train with the district\'s wages. The Fortuna casino. The Commandant\'s Tear diamond. The mint. The bigger the prize, the smaller the chance. The gear is on you.'},
    o = { { {'Почтовый поезд · {$400}','The mail train · {$400}'}, pn = 400, heist = 1, nx = '#' },
      { {'Казино · {$900}','The casino · {$900}'}, pn = 900, heist = 2, nx = '#' },
      { {'Алмаз · {$1500}','The diamond · {$1500}'}, pn = 1500, heist = 3, nx = '#' },
      { {'Монетный двор · {$3500}','The mint · {$3500}'}, pn = 3500, heist = 4, nx = '#' } } },
  { t = {'Станция, полночь','The station, midnight'}, x = {'Туман, один фонарь и дежурный с чайником. Поезд стоит здесь четыре минуты. Одна уже прошла.','Fog, one lamp and a station master with a kettle. The train stops here for four minutes. One has already gone.'},
    o = { { {'Пролезть под вагонами','Crawl under the cars'}, energy = -5, try = { 3, 46 }, ok = { won = true, nx = 'he_train2', x = {'Тихо, как кот по ковру.','Quiet as a cat on a carpet.'} }, no = { al = true, nx = 'he_train2', x = {'Что-то звякнуло. Где-то зажёгся свет.','Something clinked. A light went on somewhere.'} } },
      { {'Выйти в форме контролёров','Walk out dressed as inspectors'}, energy = -5, try = { 4, 46 }, ok = { won = true, nx = 'he_train2', x = {'Вам поверили. Даже вы сами.','They believed you. Even you did.'} }, no = { al = true, nx = 'he_train2', x = {'На вас посмотрели слишком долго. Кто-то пошёл звонить.','They looked at you too long. Someone went to telephone.'} } },
      { {'Запереть дежурного с чайником','Lock the station master in with his kettle'}, energy = -5, try = { 1, 46 }, ok = { won = true, nx = 'he_train2', x = {'Грубо, быстро, без свидетелей.','Rough, quick, no witnesses.'} }, no = { al = true, nx = 'he_train2', x = {'Грохот разбудил полквартала.','The crash woke half the street.'} } } } },
  { t = {'Вагон с сейфом','The safe car'}, x = {'Колёса стучат. За дверью домино: «Рыба!» Сейф привинчен к полу, а пол уже не очень привинчен к вагону.','The wheels clatter. Behind the door there are dominoes: "Blocked!" The safe is screwed to the floor, and the floor is no longer quite screwed to the car.'},
    o = { { {'Вскрыть сейф под стук колёс','Crack it to the beat of the wheels'}, energy = -5, try = { 3, 46 }, ok = { won = true, nx = 'he_train3', x = {'Тихо, как кот по ковру.','Quiet as a cat on a carpet.'} }, no = { al = true, nx = 'he_train3', x = {'Что-то звякнуло. Где-то зажёгся свет.','Something clinked. A light went on somewhere.'} } },
      { {'Сесть играть в домино','Join the dominoes'}, energy = -5, try = { 4, 46 }, ok = { won = true, nx = 'he_train3', x = {'Вам поверили. Даже вы сами.','They believed you. Even you did.'} }, no = { al = true, nx = 'he_train3', x = {'На вас посмотрели слишком долго. Кто-то пошёл звонить.','They looked at you too long. Someone went to telephone.'} } },
      { {'Вынести сейф вместе с полом','Take the safe, floor and all'}, energy = -5, try = { 1, 46 }, ok = { won = true, nx = 'he_train3', x = {'Грубо, быстро, без свидетелей.','Rough, quick, no witnesses.'} }, no = { al = true, nx = 'he_train3', x = {'Грохот разбудил полквартала.','The crash woke half the street.'} } } } },
  { t = {'Мост','The bridge'}, x = {'До моста две минуты. Внизу река и ваша лодка. Машинист уже высунулся и пересчитывает вагоны.','Two minutes to the bridge. Below are the river and your boat. The engine driver is leaning out, counting the cars.'},
    o = { { {'Спустить мешки на верёвке','Lower the sacks on a rope'}, energy = -5, try = { 3, 46 }, ok = { won = true, nx = '?', x = {'Тихо, как кот по ковру.','Quiet as a cat on a carpet.'} }, no = { al = true, nx = '?', x = {'Что-то звякнуло. Где-то зажёгся свет.','Something clinked. A light went on somewhere.'} } },
      { {'Крикнуть, что на путях корова','Shout that there is a cow on the line'}, energy = -5, try = { 4, 46 }, ok = { won = true, nx = '?', x = {'Вам поверили. Даже вы сами.','They believed you. Even you did.'} }, no = { al = true, nx = '?', x = {'На вас посмотрели слишком долго. Кто-то пошёл звонить.','They looked at you too long. Someone went to telephone.'} } },
      { {'Сорвать стоп-кран и прыгать','Pull the brake and jump'}, energy = -5, try = { 1, 46 }, ok = { won = true, nx = '?', x = {'Грубо, быстро, без свидетелей.','Rough, quick, no witnesses.'} }, no = { al = true, nx = '?', x = {'Грохот разбудил полквартала.','The crash woke half the street.'} } } } },
  { t = {'Зал «Фортуны»','The hall of the Fortuna'}, x = {'Шампанское, рулетка и люди с квадратными плечами. Один из них смотрит на ваши ботинки. Ботинки не из этого зала.','Champagne, roulette and people with square shoulders. One of them is looking at your shoes. The shoes do not belong in this hall.'},
    o = { { {'Уйти за занавес','Slip behind the curtain'}, energy = -5, try = { 3, 40 }, ok = { won = true, nx = 'he_casino2', x = {'Тихо, как кот по ковру.','Quiet as a cat on a carpet.'} }, no = { al = true, nx = 'he_casino2', x = {'Что-то звякнуло. Где-то зажёгся свет.','Something clinked. A light went on somewhere.'} } },
      { {'Проиграть пять раз подряд, весело','Lose five times in a row, cheerfully'}, energy = -5, try = { 4, 40 }, ok = { won = true, nx = 'he_casino2', x = {'Вам поверили. Даже вы сами.','They believed you. Even you did.'} }, no = { al = true, nx = 'he_casino2', x = {'На вас посмотрели слишком долго. Кто-то пошёл звонить.','They looked at you too long. Someone went to telephone.'} } },
      { {'Затеять драку у рояля','Start a fight by the piano'}, energy = -5, try = { 1, 40 }, ok = { won = true, nx = 'he_casino2', x = {'Грубо, быстро, без свидетелей.','Rough, quick, no witnesses.'} }, no = { al = true, nx = 'he_casino2', x = {'Грохот разбудил полквартала.','The crash woke half the street.'} } } } },
  { t = {'Подвал','The basement'}, x = {'Наверху поют. Здесь трое считают деньги и шевелят губами. Дверь толщиной с хлеб.','They are singing upstairs. Here three people count money, moving their lips. The door is as thick as a loaf.'},
    o = { { {'Открыть на высокой ноте','Open it on the high note'}, energy = -5, try = { 3, 40 }, ok = { won = true, nx = 'he_casino3', x = {'Тихо, как кот по ковру.','Quiet as a cat on a carpet.'} }, no = { al = true, nx = 'he_casino3', x = {'Что-то звякнуло. Где-то зажёгся свет.','Something clinked. A light went on somewhere.'} } },
      { {'Принести им ужин от хозяина','Bring them supper from the boss'}, energy = -5, try = { 4, 40 }, ok = { won = true, nx = 'he_casino3', x = {'Вам поверили. Даже вы сами.','They believed you. Even you did.'} }, no = { al = true, nx = 'he_casino3', x = {'На вас посмотрели слишком долго. Кто-то пошёл звонить.','They looked at you too long. Someone went to telephone.'} } },
      { {'Войти и попросить встать','Walk in and ask them to stand'}, energy = -5, try = { 1, 40 }, ok = { won = true, nx = 'he_casino3', x = {'Грубо, быстро, без свидетелей.','Rough, quick, no witnesses.'} }, no = { al = true, nx = 'he_casino3', x = {'Грохот разбудил полквартала.','The crash woke half the street.'} } } } },
  { t = {'Чёрный ход','The back door'}, x = {'Во дворе повар курит и смотрит на ваши мешки. «Картошка?» — спрашивает он. Картошка шелестит.','In the yard the cook is smoking and looking at your sacks. "Potatoes?" he asks. The potatoes rustle.'},
    o = { { {'Уйти через прачечную','Leave through the laundry'}, energy = -5, try = { 3, 40 }, ok = { won = true, nx = '?', x = {'Тихо, как кот по ковру.','Quiet as a cat on a carpet.'} }, no = { al = true, nx = '?', x = {'Что-то звякнуло. Где-то зажёгся свет.','Something clinked. A light went on somewhere.'} } },
      { {'Сказать: «Картошка. Новый сорт»','Say: "Potatoes. A new kind"'}, energy = -5, try = { 4, 40 }, ok = { won = true, nx = '?', x = {'Вам поверили. Даже вы сами.','They believed you. Even you did.'} }, no = { al = true, nx = '?', x = {'На вас посмотрели слишком долго. Кто-то пошёл звонить.','They looked at you too long. Someone went to telephone.'} } },
      { {'Посадить повара в мешок','Put the cook in a sack'}, energy = -5, try = { 1, 40 }, ok = { won = true, nx = '?', x = {'Грубо, быстро, без свидетелей.','Rough, quick, no witnesses.'} }, no = { al = true, nx = '?', x = {'Грохот разбудил полквартала.','The crash woke half the street.'} } } } },
  { t = {'Крыша музея','The museum roof'}, x = {'Луна, мокрое железо и стеклянный купол. Под ним шесть сторожей ходят кругами, как рыбы.','The moon, wet iron and a glass dome. Under it six watchmen go round in circles, like fish.'},
    o = { { {'Вырезать стекло','Cut the glass'}, energy = -5, try = { 3, 33 }, ok = { won = true, nx = 'he_museum2', x = {'Тихо, как кот по ковру.','Quiet as a cat on a carpet.'} }, no = { al = true, nx = 'he_museum2', x = {'Что-то звякнуло. Где-то зажёгся свет.','Something clinked. A light went on somewhere.'} } },
      { {'Войти днём и остаться под видом рыцаря','Come in by day and stay behind as a suit of armour'}, energy = -5, try = { 4, 33 }, ok = { won = true, nx = 'he_museum2', x = {'Вам поверили. Даже вы сами.','They believed you. Even you did.'} }, no = { al = true, nx = 'he_museum2', x = {'На вас посмотрели слишком долго. Кто-то пошёл звонить.','They looked at you too long. Someone went to telephone.'} } },
      { {'Спуститься всем сразу','Come down all at once'}, energy = -5, try = { 1, 33 }, ok = { won = true, nx = 'he_museum2', x = {'Грубо, быстро, без свидетелей.','Rough, quick, no witnesses.'} }, no = { al = true, nx = 'he_museum2', x = {'Грохот разбудил полквартала.','The crash woke half the street.'} } } } },
  { t = {'Зал алмаза','The diamond room'}, x = {'Камень светит сам. Вокруг него нитки с колокольчиками: такая теперь наука.','The stone shines by itself. Around it there are threads with little bells: such is science nowadays.'},
    o = { { {'Пройти между нитками','Step between the threads'}, energy = -5, try = { 3, 33 }, ok = { won = true, nx = 'he_museum3', x = {'Тихо, как кот по ковру.','Quiet as a cat on a carpet.'} }, no = { al = true, nx = 'he_museum3', x = {'Что-то звякнуло. Где-то зажёгся свет.','Something clinked. A light went on somewhere.'} } },
      { {'Подменить камень пробкой от графина','Swap it for a decanter stopper'}, energy = -5, try = { 4, 33 }, ok = { won = true, nx = 'he_museum3', x = {'Вам поверили. Даже вы сами.','They believed you. Even you did.'} }, no = { al = true, nx = 'he_museum3', x = {'На вас посмотрели слишком долго. Кто-то пошёл звонить.','They looked at you too long. Someone went to telephone.'} } },
      { {'Накрыть всё ковром и взять','Throw a carpet over it all and grab'}, energy = -5, try = { 1, 33 }, ok = { won = true, nx = 'he_museum3', x = {'Грубо, быстро, без свидетелей.','Rough, quick, no witnesses.'} }, no = { al = true, nx = 'he_museum3', x = {'Грохот разбудил полквартала.','The crash woke half the street.'} } } } },
  { t = {'Кот','The cat'}, x = {'На пути сидит кот. Штатный, с жетоном. Он открывает рот, чтобы сказать всё.','A cat sits in the way. On the staff, with a badge. He opens his mouth to tell everything.'},
    o = { { {'Не дышать','Do not breathe'}, energy = -5, try = { 3, 33 }, ok = { won = true, nx = '?', x = {'Тихо, как кот по ковру.','Quiet as a cat on a carpet.'} }, no = { al = true, nx = '?', x = {'Что-то звякнуло. Где-то зажёгся свет.','Something clinked. A light went on somewhere.'} } },
      { {'Договориться: селёдка сейчас, вторая потом','Make a deal: one herring now, another later'}, energy = -5, try = { 4, 33 }, ok = { won = true, nx = '?', x = {'Вам поверили. Даже вы сами.','They believed you. Even you did.'} }, no = { al = true, nx = '?', x = {'На вас посмотрели слишком долго. Кто-то пошёл звонить.','They looked at you too long. Someone went to telephone.'} } },
      { {'Взять кота с собой','Take the cat along'}, energy = -5, try = { 1, 33 }, ok = { won = true, nx = '?', x = {'Грубо, быстро, без свидетелей.','Rough, quick, no witnesses.'} }, no = { al = true, nx = '?', x = {'Грохот разбудил полквартала.','The crash woke half the street.'} } } } },
  { t = {'Проходная','The gatehouse'}, x = {'Всех взвешивают на входе и на выходе. Весовщик помнит каждого по граммам и поздравляет с похудением.','Everybody is weighed going in and coming out. The weigher knows them by the gram and congratulates them on losing weight.'},
    o = { { {'Через трубу прачечной','Through the laundry pipe'}, energy = -5, try = { 3, 22 }, ok = { won = true, nx = 'he_mint2', x = {'Тихо, как кот по ковру.','Quiet as a cat on a carpet.'} }, no = { al = true, nx = 'he_mint2', x = {'Что-то звякнуло. Где-то зажёгся свет.','Something clinked. A light went on somewhere.'} } },
      { {'Прийти с кирпичами в карманах','Come in with bricks in your pockets'}, energy = -5, try = { 4, 22 }, ok = { won = true, nx = 'he_mint2', x = {'Вам поверили. Даже вы сами.','They believed you. Even you did.'} }, no = { al = true, nx = 'he_mint2', x = {'На вас посмотрели слишком долго. Кто-то пошёл звонить.','They looked at you too long. Someone went to telephone.'} } },
      { {'Сломать весы и пройти в суматохе','Break the scales and go in the confusion'}, energy = -5, try = { 1, 22 }, ok = { won = true, nx = 'he_mint2', x = {'Грубо, быстро, без свидетелей.','Rough, quick, no witnesses.'} }, no = { al = true, nx = 'he_mint2', x = {'Грохот разбудил полквартала.','The crash woke half the street.'} } } } },
  { t = {'Печатный цех','The press room'}, x = {'Станки стучат, и каждый стук стоит больше вашей жизни. Мастер спит на тёплой пачке.','The presses thump, and every thump is worth more than your life. The foreman sleeps on a warm bundle.'},
    o = { { {'Брать из-под мастера по одной','Take them from under the foreman one by one'}, energy = -5, try = { 3, 22 }, ok = { won = true, nx = 'he_mint3', x = {'Тихо, как кот по ковру.','Quiet as a cat on a carpet.'} }, no = { al = true, nx = 'he_mint3', x = {'Что-то звякнуло. Где-то зажёгся свет.','Something clinked. A light went on somewhere.'} } },
      { {'Объявить обеденный перерыв','Announce a lunch break'}, energy = -5, try = { 4, 22 }, ok = { won = true, nx = 'he_mint3', x = {'Вам поверили. Даже вы сами.','They believed you. Even you did.'} }, no = { al = true, nx = 'he_mint3', x = {'На вас посмотрели слишком долго. Кто-то пошёл звонить.','They looked at you too long. Someone went to telephone.'} } },
      { {'Остановить станки ломом','Stop the presses with a crowbar'}, energy = -5, try = { 1, 22 }, ok = { won = true, nx = 'he_mint3', x = {'Грубо, быстро, без свидетелей.','Rough, quick, no witnesses.'} }, no = { al = true, nx = 'he_mint3', x = {'Грохот разбудил полквартала.','The crash woke half the street.'} } } } },
  { t = {'Стена','The wall'}, x = {'Четыре метра кирпича, наверху стекло. За стеной ваша машина, мотор кашляет. Собаки проснулись и вежливо ждут.','Four metres of brick with glass on top. Behind it your car is coughing. The dogs are awake and wait politely.'},
    o = { { {'По водосточной трубе','Up the drainpipe'}, energy = -5, try = { 3, 22 }, ok = { won = true, nx = '?', x = {'Тихо, как кот по ковру.','Quiet as a cat on a carpet.'} }, no = { al = true, nx = '?', x = {'Что-то звякнуло. Где-то зажёгся свет.','Something clinked. A light went on somewhere.'} } },
      { {'Погрузить мешки в их же фургон','Load the sacks into their own van'}, energy = -5, try = { 4, 22 }, ok = { won = true, nx = '?', x = {'Вам поверили. Даже вы сами.','They believed you. Even you did.'} }, no = { al = true, nx = '?', x = {'На вас посмотрели слишком долго. Кто-то пошёл звонить.','They looked at you too long. Someone went to telephone.'} } },
      { {'Сквозь стену, на грузовике','Through the wall, in a lorry'}, energy = -5, try = { 1, 22 }, ok = { won = true, nx = '?', x = {'Грубо, быстро, без свидетелей.','Rough, quick, no witnesses.'} }, no = { al = true, nx = '?', x = {'Грохот разбудил полквартала.','The crash woke half the street.'} } } } },
  { t = {'Сирены','Sirens'}, x = {'За спиной сирены, на крыльце люди в халатах. Мешки тяжёлые, ночь короткая.','Sirens behind you, people in dressing gowns on their doorsteps. The sacks are heavy and the night is short.'},
    o = { { {'Бросить половину и уходить','Drop half the sacks and go'}, energy = -15, luck = 44, ok = { keep = 50, nx = 'he_split', x = {'Половина мешков осталась на мостовой. Вы — нет.','Half the sacks stayed on the cobbles. You did not.'} }, no = { case = { 'robbery', 500, 120 }, x = {'Фонари со всех сторон. Следователь сказал: «Красиво», и попросил руки.','Lights on every side. The detective said "Beautiful", and asked for your hands.'} } },
      { {'Уходить со всем','Go with everything'}, energy = -20, stress = 8, luck = 26, ok = { nx = 'he_split', x = {'Вы бежали так, что обогнали собственную тень.','You ran so fast that you overtook your own shadow.'} }, no = { health = -12, case = { 'robbery', 500, 150 }, x = {'Мешок зацепился за забор, вы — за мешок. Будет суд.','The sack caught on a fence, and you on the sack. There will be a trial.'} } },
      { {'Отвлечь погоню на себя','Draw them off yourself'}, try = { 3, 30 }, ok = { keep = 80, fame = 3, nx = 'he_split', x = {'Вы водили их по крышам до рассвета и ушли в трубочисты.','You led them a dance over the roofs until dawn and left as a chimney sweep.'} }, no = { case = { 'robbery', 400, 100 }, x = {'Трубочистов в ту ночь проверяли всех.','That night every chimney sweep was checked.'} } } } },
  { t = {'Делёж','The split'}, x = {'Сарай, свеча, куча денег. Все молчат и смотрят на ваши руки. Команде обещали сорок из ста.','A barn, a candle, a heap of money. Everybody is silent, looking at your hands. The crew was promised forty of every hundred.'},
    o = { { {'Как обещали','As promised'}, loot = 60, mood = 15, ec = 'he_back', ec2 = 'he_loud', ey = 0, y = {'Считали до петухов. Обнялись, разошлись в четыре стороны. Ваша часть: {s}.','You counted until cockcrow, embraced and went four ways. Your part: {s}.'} },
      { {'Всем поровну','Equal parts for all'}, loot = 25, mood = 20, fame = 2, ec = 'he_back', ey = 0, y = {'Сначала не поверили. Потом кто-то заплакал в мешок. Ваша часть: {s}.','At first they did not believe it. Then somebody wept into a sack. Your part: {s}.'} },
      { {'Погасить свечу и уйти со всем','Blow out the candle, leave with it all'}, try = { 3, 45 }, ok = { loot = 100, ec = 'he_rage', ey = 0, y = {'Когда свечу зажгли снова, в сарае были трое и записка. Ваши все: {s}.','When the candle was lit again there were the others and a note. All yours: {s}.'} }, no = { loot = 10, health = -22, y = {'В темноте вы наступили на силача. Вам оставили зубы и {s}.','In the dark you stepped on somebody strong. They left you your teeth and {s}.'} } } } },
  { t = {'Красный автомобиль','The red car'}, x = {'{n} купил{|а} красный автомобиль, золотые зубы и оркестр. Оркестр едет следом и играет. Весь город спрашивает, откуда деньги.','{n} has bought a red car, gold teeth and a band. The band drives behind and plays. The whole town asks where the money is from.'},
    o = { { {'Уговорить уехать к морю','Persuade them to go to the seaside'}, stress = 6, try = { 5, 35 }, ok = { x = {'Уехали втроём: {n}, автомобиль и тромбон.','Three left: {n}, the car and the trombone.'} }, no = { case = { 'robbery', 300, 60 }, x = {'Уехать не успели. Золотые зубы заговорили первыми.','There was no time to leave. The gold teeth talked first.'} } },
      { {'Заплатить газете: «наследство от тёти»','Pay the paper: "an aunt left it"'}, pn = 150, x = {'Статья вышла с портретом тёти. Тётя получилась такая, что к ней на могилу носят цветы.','The article came out with the aunt\'s portrait. She came out so well that people bring flowers to her grave.'} } } },
  { t = {'Человек в плаще','The person in the raincoat'}, x = {'Следователь в мокром плаще садится за ваш столик и кладёт пуговицу. «С места одного ограбления. У вас как раз не хватает».','A detective sits down at your table and puts down a button. "From the scene of a robbery. You happen to be one short."'},
    o = { { {'Показать, что пуговицы на месте','Show your buttons are all there'}, try = { 4, 30 }, ok = { x = {'Вы пришили её ещё в ту ночь. Плащ вздохнул, допил ваш чай и ушёл.','You had sewn it on that very night. The raincoat sighed, drank up your tea and left.'} }, no = { case = { 'robbery', 400, 90 }, x = {'Нитка была зелёная. «Вот и я думаю: зелёная». Будет суд.','The thread was green. "That is what I thought: green." There will be a trial.'} } },
      { {'Предложить {$500}','Offer {$500}'}, pn = 500, luck = 62, ok = { x = {'Конверт исчез вместе с пуговицей. На прощание вам посоветовали портного.','The envelope vanished with the button. In parting you were recommended a tailor.'} }, no = { case = { 'bribe', 500, 100 }, x = {'Конверт приложили к делу. Пуговицу тоже.','The envelope was added to the file. So was the button.'} } },
      { {'Сказать: «Пойдёмте»','Say: "Let us go"'}, stress = -15, case = { 'confess', 200, 40 }, x = {'За то, что сами, попросили поменьше. Шли пешком и говорили о рыбалке.','For coming of your own accord they asked for less. You walked and talked about fishing.'} } } },
  { t = {'Свёрток на пороге','A parcel on the doorstep'}, x = {'На пороге свёрток и записка: «С тобой было честно. Мне хватило. Это лишнее». Подпись: {n}.','On the doorstep there is a parcel and a note: "You did not cheat us. I had enough. This is extra." Signed: {n}.'},
    o = { { {'Взять и выпить за здоровье','Take it and drink their health'}, g = { 200, 300 }, src = 'world', mood = 14, y = {'Пили с пустым стаканом напротив. В свёртке было {s}.','You drank facing an empty glass. The parcel held {s}.'} },
      { {'Отнести в детский дом','Take it to the orphanage'}, fame = 14, mood = 16, x = {'Дети получили велосипеды, все красные. Никто не спросил, от кого.','The children got bicycles, all red. Nobody asked who from.'} } } },
  { t = {'Они вас нашли','They have found you'}, x = {'{n} и остальные сидят у вас на кухне. Чайник уже вскипел. «Мы без обид. Мы за своим».','{n} and the others are sitting in your kitchen. The kettle has boiled. "No hard feelings. We came for what is ours."'},
    o = { { {'Отдать их часть','Give them their part'}, p = { 60, 0 }, stress = -10, y = {'Пересчитали, вымыли чашки и ушли. Минус {s}. Спать стало легче.','They counted it, washed the cups and left. Minus {s}. Sleep came easier.'} },
      { {'Сказать, что всё потрачено','Say it is all spent'}, stress = 10, try = { 5, 10 }, ok = { x = {'Вы показали дырявый носок. Его рассматривали долго и поверили носку.','You showed them a sock with a hole. They studied it a long time and believed the sock.'} }, no = { health = -35, p = { 70, 0 }, y = {'Деньги нашли в носке. Минус {s} и два ребра.','They found the money in the sock. Minus {s} and two ribs.'} } } } },
  -- riddles of a small town: a request, two steps of asking and looking, then whom to accuse
  { t = {'Колокол замолчал','The bell went silent'}, x = {'Из колокольни пропал язык колокола: пуд железа. Звонарь просит вас разобраться — полиция занята ярмаркой.','The tongue of the church bell is gone: forty pounds of iron. The ringer asks you to look into it: the police are busy with the fair.'},
    o = { { {'Осмотреть колокольню','Look over the belfry'}, energy = -6, try = { 4, 50 }, ok = { nx = 'rd_bell2', x = {'На ступенях след тележного колеса и капли свежей зелёной краски.','A cart wheel\'s track on the steps and drops of fresh green paint.'} }, no = { nx = 'rd_bell2', x = {'Толком ничего не узнали: все говорили разом и о другом.','You learnt nothing much: everybody talked at once, and of other things.'} } },
      { {'Расспросить звонаря','Question the ringer'}, energy = -6, try = { 5, 50 }, ok = { nx = 'rd_bell2', x = {'Звонарь вздыхает: ключ от колокольни есть только у него и у племянника, тот помогает по праздникам.','The ringer sighs: only he and his nephew have the key; the nephew helps out on holidays.'} }, no = { nx = 'rd_bell2', x = {'Толком ничего не узнали: все говорили разом и о другом.','You learnt nothing much: everybody talked at once, and of other things.'} } },
      { {'Отказаться','Say no'}, x = {'Дело так и осталось загадкой. Город подождёт кого-нибудь другого.','The matter stayed a riddle. The town will wait for somebody else.'} } } },
  { t = {'Колокол замолчал','The bell went silent'}, x = {'Первая ниточка есть. Куда дальше?','The first thread is in hand. Where next?'},
    o = { { {'Зайти в кузницу','Call at the smithy'}, energy = -6, try = { 4, 50 }, ok = { nx = 'rd_bell3', x = {'Кузнец смеётся: железа у него до потолка, а зелёной краски он в жизни не держал.','The smith laughs: he has iron to the ceiling, and he has never owned green paint.'} }, no = { nx = 'rd_bell3', x = {'Толком ничего не узнали: все говорили разом и о другом.','You learnt nothing much: everybody talked at once, and of other things.'} } },
      { {'Зайти в скупку','Call at the scrap dealer\'s'}, energy = -6, try = { 5, 45 }, ok = { nx = 'rd_bell3', x = {'Скупщик мнётся: пуд железа, крашенный зелёным, привёз молодой человек на тележке. Сказал, что от дяди.','The dealer squirms: forty pounds of iron painted green came on a cart with a young man. He said it was from his uncle.'} }, no = { nx = 'rd_bell3', x = {'Толком ничего не узнали: все говорили разом и о другом.','You learnt nothing much: everybody talked at once, and of other things.'} } } } },
  { t = {'Колокол замолчал','The bell went silent'}, x = {'Пора назвать виноватого. Ошибка будет стоить вам доброго имени.','Time to name the culprit. A mistake will cost you your good name.'},
    o = { { {'Кузнец','The smith'}, fame = -3, mood = -4, x = {'Обвинённый оскорбился, город посмеялся. Настоящий виноватый ходит рядом и здоровается.','The accused took offence, the town laughed. The real culprit walks about and says good morning.'} },
      { {'Племянник звонаря','The ringer\'s nephew'}, g = { 25, 30 }, src = 'gov', fame = 6, mood = 8, skill = 2, mark = {'Раскрыли загадку города.','Solved a riddle of the town.'}, y = {'Попали в точку. Виноватый сознался ещё на крыльце. Город наградил вас: {s}.','Spot on. The culprit confessed on the porch. The town rewarded you: {s}.'} },
      { {'Вдова из дома напротив','The widow across the road'}, fame = -3, mood = -4, x = {'Обвинённый оскорбился, город посмеялся. Настоящий виноватый ходит рядом и здоровается.','The accused took offence, the town laughed. The real culprit walks about and says good morning.'} } } },
  { t = {'Памятник без носа','A statue without a nose'}, x = {'У бронзового основателя города ночью отпилили нос. Мэр в ярости и просит найти виноватого до праздника.','In the night someone sawed the nose off the town founder\'s bronze statue. The mayor is furious and wants the culprit found before the holiday.'},
    o = { { {'Осмотреть памятник','Examine the statue'}, energy = -6, try = { 4, 50 }, ok = { nx = 'rd_nose2', x = {'Срез ровный, как по линейке. Такую пилу с мелким зубом держат только мастера по металлу.','The cut is as straight as a ruler. Only a metal craftsman keeps a saw with such fine teeth.'} }, no = { nx = 'rd_nose2', x = {'Толком ничего не узнали: все говорили разом и о другом.','You learnt nothing much: everybody talked at once, and of other things.'} } },
      { {'Поговорить со студентами','Talk to the students'}, energy = -6, try = { 5, 45 }, ok = { nx = 'rd_nose2', x = {'Студенты гордо признаются, что спорили на нос. Но пилили бы, говорят, напильником, и вышло бы криво.','The students proudly admit they bet on the nose. But they would have used a file, they say, and made a mess.'} }, no = { nx = 'rd_nose2', x = {'Толком ничего не узнали: все говорили разом и о другом.','You learnt nothing much: everybody talked at once, and of other things.'} } },
      { {'Отказаться','Say no'}, x = {'Дело так и осталось загадкой. Город подождёт кого-нибудь другого.','The matter stayed a riddle. The town will wait for somebody else.'} } } },
  { t = {'Памятник без носа','A statue without a nose'}, x = {'Первая ниточка есть. Куда дальше?','The first thread is in hand. Where next?'},
    o = { { {'Зайти в мэрию','Call at the town hall'}, energy = -6, try = { 4, 45 }, ok = { nx = 'rd_nose3', x = {'Секретарь показывает смету на новый нос. Её подал скульптор — за день до того, как нос пропал.','The secretary shows you an estimate for a new nose. The sculptor filed it the day before the nose went missing.'} }, no = { nx = 'rd_nose3', x = {'Толком ничего не узнали: все говорили разом и о другом.','You learnt nothing much: everybody talked at once, and of other things.'} } },
      { {'Зайти в аптеку','Call at the chemist\'s'}, energy = -6, try = { 6, 50 }, ok = { nx = 'rd_nose3', x = {'Аптекарь продал скульптору средство от бронзовой пыли. Вчера. Большую банку.','The chemist sold the sculptor something for bronze dust. Yesterday. A large jar.'} }, no = { nx = 'rd_nose3', x = {'Толком ничего не узнали: все говорили разом и о другом.','You learnt nothing much: everybody talked at once, and of other things.'} } } } },
  { t = {'Памятник без носа','A statue without a nose'}, x = {'Пора назвать виноватого. Ошибка будет стоить вам доброго имени.','Time to name the culprit. A mistake will cost you your good name.'},
    o = { { {'Студенты','The students'}, fame = -3, mood = -4, x = {'Обвинённый оскорбился, город посмеялся. Настоящий виноватый ходит рядом и здоровается.','The accused took offence, the town laughed. The real culprit walks about and says good morning.'} },
      { {'Аптекарь','The chemist'}, fame = -3, mood = -4, x = {'Обвинённый оскорбился, город посмеялся. Настоящий виноватый ходит рядом и здоровается.','The accused took offence, the town laughed. The real culprit walks about and says good morning.'} },
      { {'Скульптор','The sculptor'}, g = { 25, 30 }, src = 'gov', fame = 6, mood = 8, skill = 2, mark = {'Раскрыли загадку города.','Solved a riddle of the town.'}, y = {'Попали в точку. Виноватый сознался ещё на крыльце. Город наградил вас: {s}.','Spot on. The culprit confessed on the porch. The town rewarded you: {s}.'} } } },
  { t = {'Пироги пропадают','The pies go missing'}, x = {'У булочницы каждую ночь пропадают пироги с подоконника. Она подозревает всех и просит вас сторожить.','Every night pies vanish from the baker\'s windowsill. She suspects everyone and asks you to keep watch.'},
    o = { { {'Посыпать подоконник мукой','Dust the sill with flour'}, energy = -6, try = { 6, 55 }, ok = { nx = 'rd_pies2', x = {'Утром в муке большие следы сапог. Сапоги с подковками, как у ночных сторожей.','In the morning there are big boot prints in the flour. Boots with heel plates, like the night watchmen wear.'} }, no = { nx = 'rd_pies2', x = {'Толком ничего не узнали: все говорили разом и о другом.','You learnt nothing much: everybody talked at once, and of other things.'} } },
      { {'Расспросить мальчишек','Ask the boys'}, energy = -6, try = { 5, 50 }, ok = { nx = 'rd_pies2', x = {'Мальчишки клянутся, что сами хотели, но к окну по ночам ходит сторож. Они боятся его собаки.','The boys swear they wanted to, but the watchman goes to that window at night. They fear his dog.'} }, no = { nx = 'rd_pies2', x = {'Толком ничего не узнали: все говорили разом и о другом.','You learnt nothing much: everybody talked at once, and of other things.'} } },
      { {'Отказаться','Say no'}, x = {'Дело так и осталось загадкой. Город подождёт кого-нибудь другого.','The matter stayed a riddle. The town will wait for somebody else.'} } } },
  { t = {'Пироги пропадают','The pies go missing'}, x = {'Первая ниточка есть. Куда дальше?','The first thread is in hand. Where next?'},
    o = { { {'Заглянуть в будку сторожа','Look into the watchman\'s hut'}, energy = -6, try = { 3, 50 }, ok = { nx = 'rd_pies3', x = {'В будке крошки, а собачья миска полная: собака кормлена пирогами.','Crumbs in the hut, and the dog\'s bowl is full: the dog is fed on pies.'} }, no = { nx = 'rd_pies3', x = {'Толком ничего не узнали: все говорили разом и о другом.','You learnt nothing much: everybody talked at once, and of other things.'} } },
      { {'Поговорить с тёщей булочницы','Talk to the baker\'s mother-in-law'}, energy = -6, try = { 5, 45 }, ok = { nx = 'rd_pies3', x = {'Тёща пироги не любит: у неё изжога. Зато видела сторожа с узелком в три часа ночи.','The mother-in-law does not care for pies: heartburn. But she saw the watchman with a bundle at three in the morning.'} }, no = { nx = 'rd_pies3', x = {'Толком ничего не узнали: все говорили разом и о другом.','You learnt nothing much: everybody talked at once, and of other things.'} } } } },
  { t = {'Пироги пропадают','The pies go missing'}, x = {'Пора назвать виноватого. Ошибка будет стоить вам доброго имени.','Time to name the culprit. A mistake will cost you your good name.'},
    o = { { {'Ночной сторож','The night watchman'}, g = { 25, 30 }, src = 'gov', fame = 6, mood = 8, skill = 2, mark = {'Раскрыли загадку города.','Solved a riddle of the town.'}, y = {'Попали в точку. Виноватый сознался ещё на крыльце. Город наградил вас: {s}.','Spot on. The culprit confessed on the porch. The town rewarded you: {s}.'} },
      { {'Мальчишки','The boys'}, fame = -3, mood = -4, x = {'Обвинённый оскорбился, город посмеялся. Настоящий виноватый ходит рядом и здоровается.','The accused took offence, the town laughed. The real culprit walks about and says good morning.'} },
      { {'Тёща булочницы','The baker\'s mother-in-law'}, fame = -3, mood = -4, x = {'Обвинённый оскорбился, город посмеялся. Настоящий виноватый ходит рядом и здоровается.','The accused took offence, the town laughed. The real culprit walks about and says good morning.'} } } },
  { t = {'Привидение на мельнице','The ghost at the mill'}, x = {'На старой мельнице по ночам огни и вой. Покупатели разбежались, мельник просит помочь, пока его не прозвали колдуном.','At night there are lights and howling at the old mill. Buyers have fled; the miller asks for help before he is called a sorcerer.'},
    o = { { {'Сидеть ночью в засаде','Lie in wait at night'}, energy = -6, try = { 2, 45 }, ok = { nx = 'rd_mill2', x = {'В полночь к мельнице подошла лодка без фонаря. Привидение помогало грузить бочки.','At midnight a boat with no lantern came to the mill. The ghost helped load barrels.'} }, no = { nx = 'rd_mill2', x = {'Толком ничего не узнали: все говорили разом и о другом.','You learnt nothing much: everybody talked at once, and of other things.'} } },
      { {'Обыскать подвал днём','Search the cellar by day'}, energy = -6, try = { 4, 50 }, ok = { nx = 'rd_mill2', x = {'В подвале бочки с чужими клеймами и простыня с прорезями для глаз.','In the cellar there are barrels with foreign stamps, and a sheet with eyeholes.'} }, no = { nx = 'rd_mill2', x = {'Толком ничего не узнали: все говорили разом и о другом.','You learnt nothing much: everybody talked at once, and of other things.'} } },
      { {'Отказаться','Say no'}, x = {'Дело так и осталось загадкой. Город подождёт кого-нибудь другого.','The matter stayed a riddle. The town will wait for somebody else.'} } } },
  { t = {'Привидение на мельнице','The ghost at the mill'}, x = {'Первая ниточка есть. Куда дальше?','The first thread is in hand. Where next?'},
    o = { { {'Расспросить на пристани','Ask at the landing'}, energy = -6, try = { 5, 45 }, ok = { nx = 'rd_mill3', x = {'Лодочник говорит, что по ночам с той стороны реки ходит лодка. Пошлины с неё никто не брал.','The boatman says a boat comes over from the far bank at night. Nobody ever took duty from it.'} }, no = { nx = 'rd_mill3', x = {'Толком ничего не узнали: все говорили разом и о другом.','You learnt nothing much: everybody talked at once, and of other things.'} } },
      { {'Поговорить с учителем','Talk to the teacher'}, energy = -6, try = { 4, 50 }, ok = { nx = 'rd_mill3', x = {'Учитель смотрит в телескоп на звёзды и видел лодку. Звёзды, говорит, так не плавают.','The teacher watches the stars through a telescope and saw the boat. Stars, he says, do not float like that.'} }, no = { nx = 'rd_mill3', x = {'Толком ничего не узнали: все говорили разом и о другом.','You learnt nothing much: everybody talked at once, and of other things.'} } } } },
  { t = {'Привидение на мельнице','The ghost at the mill'}, x = {'Пора назвать виноватого. Ошибка будет стоить вам доброго имени.','Time to name the culprit. A mistake will cost you your good name.'},
    o = { { {'Мельник','The miller'}, fame = -3, mood = -4, x = {'Обвинённый оскорбился, город посмеялся. Настоящий виноватый ходит рядом и здоровается.','The accused took offence, the town laughed. The real culprit walks about and says good morning.'} },
      { {'Контрабандисты с того берега','Smugglers from the far bank'}, g = { 25, 30 }, src = 'gov', fame = 6, mood = 8, skill = 2, mark = {'Раскрыли загадку города.','Solved a riddle of the town.'}, y = {'Попали в точку. Виноватый сознался ещё на крыльце. Город наградил вас: {s}.','Spot on. The culprit confessed on the porch. The town rewarded you: {s}.'} },
      { {'Учитель с телескопом','The teacher with the telescope'}, fame = -3, mood = -4, x = {'Обвинённый оскорбился, город посмеялся. Настоящий виноватый ходит рядом и здоровается.','The accused took offence, the town laughed. The real culprit walks about and says good morning.'} } } },
  { t = {'Письма без подписи','Letters with no name'}, x = {'Жене мэра приходят злые письма без подписи. Мэр просит разобраться тихо, без полиции.','The mayor\'s wife gets spiteful unsigned letters. The mayor asks you to look into it quietly, without the police.'},
    o = { { {'Изучить письма','Study the letters'}, energy = -6, try = { 4, 50 }, ok = { nx = 'rd_letters2', x = {'Письма отпечатаны на машинке, у которой прыгает буква «о». Лента фиолетовая.','The letters are typed on a machine whose "o" jumps. The ribbon is purple.'} }, no = { nx = 'rd_letters2', x = {'Толком ничего не узнали: все говорили разом и о другом.','You learnt nothing much: everybody talked at once, and of other things.'} } },
      { {'Расспросить почтальона','Question the postman'}, energy = -6, try = { 5, 45 }, ok = { nx = 'rd_letters2', x = {'Почтальон говорит, что письма опускали в ящик у ратуши, всегда в обед.','The postman says the letters were dropped in the box by the town hall, always at lunchtime.'} }, no = { nx = 'rd_letters2', x = {'Толком ничего не узнали: все говорили разом и о другом.','You learnt nothing much: everybody talked at once, and of other things.'} } },
      { {'Отказаться','Say no'}, x = {'Дело так и осталось загадкой. Город подождёт кого-нибудь другого.','The matter stayed a riddle. The town will wait for somebody else.'} } } },
  { t = {'Письма без подписи','Letters with no name'}, x = {'Первая ниточка есть. Куда дальше?','The first thread is in hand. Where next?'},
    o = { { {'Зайти в редакцию','Call at the newspaper'}, energy = -6, try = { 5, 45 }, ok = { nx = 'rd_letters3', x = {'В редакции машинка с чёрной лентой, и буквы у неё не прыгают.','The paper\'s machine has a black ribbon, and its letters do not jump.'} }, no = { nx = 'rd_letters3', x = {'Толком ничего не узнали: все говорили разом и о другом.','You learnt nothing much: everybody talked at once, and of other things.'} } },
      { {'Заглянуть в приёмную мэра','Look into the mayor\'s office'}, energy = -6, try = { 3, 50 }, ok = { nx = 'rd_letters3', x = {'У секретаря машинка с фиолетовой лентой. Буква «о» подпрыгивает, как кузнечик.','The secretary\'s machine has a purple ribbon. The "o" hops like a grasshopper.'} }, no = { nx = 'rd_letters3', x = {'Толком ничего не узнали: все говорили разом и о другом.','You learnt nothing much: everybody talked at once, and of other things.'} } } } },
  { t = {'Письма без подписи','Letters with no name'}, x = {'Пора назвать виноватого. Ошибка будет стоить вам доброго имени.','Time to name the culprit. A mistake will cost you your good name.'},
    o = { { {'Почтальон','The postman'}, fame = -3, mood = -4, x = {'Обвинённый оскорбился, город посмеялся. Настоящий виноватый ходит рядом и здоровается.','The accused took offence, the town laughed. The real culprit walks about and says good morning.'} },
      { {'Секретарь мэра','The mayor\'s secretary'}, g = { 25, 30 }, src = 'gov', fame = 6, mood = 8, skill = 2, mark = {'Раскрыли загадку города.','Solved a riddle of the town.'}, y = {'Попали в точку. Виноватый сознался ещё на крыльце. Город наградил вас: {s}.','Spot on. The culprit confessed on the porch. The town rewarded you: {s}.'} },
      { {'Портниха','The dressmaker'}, fame = -3, mood = -4, x = {'Обвинённый оскорбился, город посмеялся. Настоящий виноватый ходит рядом и здоровается.','The accused took offence, the town laughed. The real culprit walks about and says good morning.'} } } },
  { t = {'Козёл в ратуше','A goat in the town hall'}, x = {'Ночью в ратушу заперли козла. Он съел налоговые книги за три года. Город гудит: кому это выгодно?','Someone locked a goat in the town hall overnight. It ate three years of tax books. The town buzzes: who gains?'},
    o = { { {'Найти хозяина козла','Find the goat\'s owner'}, energy = -6, try = { 5, 50 }, ok = { nx = 'rd_goat2', x = {'Козёл ничей: его взяли напрокат на ярмарке. В книге проката подпись с завитушкой.','The goat is nobody\'s: it was hired at the fair. The hire book has a signature with a flourish.'} }, no = { nx = 'rd_goat2', x = {'Толком ничего не узнали: все говорили разом и о другом.','You learnt nothing much: everybody talked at once, and of other things.'} } },
      { {'Расспросить фермера-должника','Question the farmer in debt'}, energy = -6, try = { 4, 45 }, ok = { nx = 'rd_goat2', x = {'Фермер в ту ночь был в трактире, свидетелей двадцать. Сам удивлён: его долг тоже съели.','The farmer spent that night at the tavern, twenty witnesses. He is surprised himself: his debt was eaten too.'} }, no = { nx = 'rd_goat2', x = {'Толком ничего не узнали: все говорили разом и о другом.','You learnt nothing much: everybody talked at once, and of other things.'} } },
      { {'Отказаться','Say no'}, x = {'Дело так и осталось загадкой. Город подождёт кого-нибудь другого.','The matter stayed a riddle. The town will wait for somebody else.'} } } },
  { t = {'Козёл в ратуше','A goat in the town hall'}, x = {'Первая ниточка есть. Куда дальше?','The first thread is in hand. Where next?'},
    o = { { {'Сравнить подписи в ратуше','Compare signatures at the town hall'}, energy = -6, try = { 4, 50 }, ok = { nx = 'rd_goat3', x = {'Завитушка такая же, как у писаря, который вёл эти книги. В книгах, говорят, была недостача.','The flourish matches the clerk who kept those books. They say the books were short.'} }, no = { nx = 'rd_goat3', x = {'Толком ничего не узнали: все говорили разом и о другом.','You learnt nothing much: everybody talked at once, and of other things.'} } },
      { {'Расспросить школьников','Ask the schoolboys'}, energy = -6, try = { 6, 50 }, ok = { nx = 'rd_goat3', x = {'Школьники хотели бы, но не догадались. Видели писаря с козлом на верёвке: он сказал, что это собака.','The boys wish they had, but did not think of it. They saw the clerk with a goat on a rope: he said it was a dog.'} }, no = { nx = 'rd_goat3', x = {'Толком ничего не узнали: все говорили разом и о другом.','You learnt nothing much: everybody talked at once, and of other things.'} } } } },
  { t = {'Козёл в ратуше','A goat in the town hall'}, x = {'Пора назвать виноватого. Ошибка будет стоить вам доброго имени.','Time to name the culprit. A mistake will cost you your good name.'},
    o = { { {'Фермер-должник','The farmer in debt'}, fame = -3, mood = -4, x = {'Обвинённый оскорбился, город посмеялся. Настоящий виноватый ходит рядом и здоровается.','The accused took offence, the town laughed. The real culprit walks about and says good morning.'} },
      { {'Школьники','The schoolboys'}, fame = -3, mood = -4, x = {'Обвинённый оскорбился, город посмеялся. Настоящий виноватый ходит рядом и здоровается.','The accused took offence, the town laughed. The real culprit walks about and says good morning.'} },
      { {'Писарь','The clerk'}, g = { 25, 30 }, src = 'gov', fame = 6, mood = 8, skill = 2, mark = {'Раскрыли загадку города.','Solved a riddle of the town.'}, y = {'Попали в точку. Виноватый сознался ещё на крыльце. Город наградил вас: {s}.','Spot on. The culprit confessed on the porch. The town rewarded you: {s}.'} } } },
  -- a night burglary: the door, the house waking, the find
  { t = {'Чужой дом','Somebody else\'s house'}, x = {'Ночь, переулок, дом с тёмными окнами. Хозяева, говорят, богаты и спят крепко. Собака, говорят, тоже.','Night, a lane, a house with dark windows. The owners, they say, are rich and sleep soundly. So, they say, does the dog.'},
    o = { { {'Вскрыть замок','Pick the lock'}, energy = -10, try = { 3, 45 }, ok = { nx = 'bg_2', x = {'Замок щёлкнул тише, чем ваше сердце.','The lock clicked more quietly than your heart.'} }, no = { case = { 'burglary', 60, 30 }, x = {'Отмычка сломалась в замке. Утром по ней вас и нашли.','The pick broke off in the lock. In the morning it led them to you.'} } },
      { {'Через окно кладовой','Through the pantry window'}, energy = -14, luck = 55, ok = { nx = 'bg_2', x = {'Окно было открыто. Пахло вареньем.','The window was open. It smelt of jam.'} }, no = { health = -6, x = {'Под окном была бочка с дождевой водой. Вы ушли мокрым и с пустыми руками.','Under the window was a rain barrel. You left wet and empty-handed.'} } },
      { {'Передумать','Think better of it'}, x = {'Дом остался спать. Вы тоже пошли спать.','The house went on sleeping. You went to sleep as well.'} } } },
  { t = {'В темноте','In the dark'}, x = {'Внутри часы, ковры и скрип. Наверху кто-то повернулся на другой бок. Внизу кто-то зарычал.','Inside: clocks, rugs and creaks. Upstairs someone turned over. Downstairs someone growled.'},
    o = { { {'Замереть','Stand still'}, try = { 6, 50 }, ok = { nx = 'bg_3', x = {'Рычание стихло. Наверху снова храпят.','The growling stopped. Upstairs the snoring went on.'} }, no = { nx = 'bg_4', x = {'Пёс оказался не согласен.','The dog did not agree.'} } },
      { {'Угостить собаку колбасой','Give the dog some sausage'}, pn = 1, luck = 70, ok = { nx = 'bg_3', x = {'Колбаса сработала лучше любой отмычки.','The sausage worked better than any pick.'} }, no = { nx = 'bg_4', x = {'Собака съела колбасу и залаяла. Видимо, просила ещё.','The dog ate the sausage and barked. Wanted more, it seems.'} } },
      { {'Уходить, пока не поздно','Leave while you can'}, x = {'Вы ушли так же тихо, как вошли. Ничего не взяли, ничего не потеряли.','You left as quietly as you came. Took nothing, lost nothing.'} } } },
  { t = {'Находка','The find'}, x = {'В комоде шкатулка, в буфете серебро, на стене картина в золочёной раме.','A jewel box in the chest, silver in the sideboard, a painting in a gilt frame on the wall.'},
    o = { { {'Шкатулку','The jewel box'}, g = { 15, 25 }, x = {'Шкатулка была тяжёлой. Вы её облегчили.','The box was heavy. You lightened it.'} },
      { {'Серебро','The silver'}, g = { 10, 15 }, luck = 70, ok = { x = {'Ложки звякнули только у вас в мешке.','The spoons only clinked inside your sack.'} }, no = { case = { 'burglary', 60, 30 }, x = {'Ложки звякнули на всю улицу. Утром за ними пришли.','The spoons clinked across the street. In the morning they came for them.'} } },
      { {'Картину','The painting'}, g = { 30, 40 }, try = { 4, 40 }, ok = { x = {'Скупщик сказал, что это копия. И заплатил как за подлинник.','The fence said it was a copy. And paid as for the real thing.'} }, no = { case = { 'keep', 80, 40 }, x = {'Картину узнали в скупке: она висела в газете с подписью «Украдена».','The fence knew the painting: it was in the paper under "Stolen".'} } } } },
  { t = {'Хозяин проснулся','The owner woke'}, x = {'На лестнице свеча и ночная рубашка. Под рубашкой — ружьё.','A candle and a nightshirt on the stairs. Under the nightshirt, a shotgun.'},
    o = { { {'Бежать','Run'}, try = { 2, 55 }, ok = { energy = -15, x = {'Через забор, через огород, через чей-то сон. Ушли.','Over the fence, through the garden, through somebody\'s dream. Away.'} }, no = { health = -10, case = { 'burglary', 60, 30 }, x = {'Забор оказался выше, чем казался. Будет суд.','The fence was higher than it looked. There will be a trial.'} } },
      { {'Спрятаться за шторой','Hide behind the curtain'}, luck = 40, ok = { nx = 'bg_3', x = {'Хозяин посветил, зевнул и ушёл спать. Штора спасла вас.','The owner held up the candle, yawned and went back to bed. The curtain saved you.'} }, no = { case = { 'burglary', 60, 30 }, x = {'Из-под шторы торчали ваши ботинки.','Your boots stuck out under the curtain.'} } },
      { {'Сказать, что вы из газовой службы','Say you are from the gas board'}, try = { 5, 25 }, ok = { mood = 6, x = {'Вас проводили до двери и поблагодарили за бдительность.','You were shown to the door and thanked for your vigilance.'} }, no = { case = { 'burglary', 60, 30 }, x = {'Газа в доме не было. Полиция приехала быстро.','The house had no gas. The police came quickly.'} } } } },
})
local function get(k) local i = NAMES:find(' ' .. k .. ' ', 1, true); return i and D:get(select(2, NAMES:sub(1, i):gsub('%S+', '')) + 1) end

-- The eras: id, first year, wages (per cent more or less), food and goods prices and the takings of the buildings
-- that sell (of a hundred), the wonder's odds of a hundred and what it multiplies (tenths), mood a week (+1, -1),
-- points to the character's chances
local ERAS = 'steam 1900 0 90 100 100 45 25 0 caught -4|jazz 1920 4 100 100 108 55 20 1 caught 4 talk 2|bust 1930 -8 100 85 88 35 40 0 prey 15 scare 2|ration 1939 -4 130 115 100 60 18 -1 sneak 6 talk -3|build 1946 7 100 100 110 70 16 0 talk 4 prey -10|space 1958 5 100 100 106 45 25 1 caught 3|queue 1973 -4 100 120 94 60 18 -1 talk 5|boom 1983 6 100 110 115 40 30 -1 scare 4|net 1996 3 100 90 100 30 50 0 caught 7 sneak -5 prey -15'
local function eraRow(want)
  local i = 0
  for r in ERAS:gmatch('[^|]+') do
    i = i + 1
    local e = { r:match('^(%a+) (%d+) (%S+) (%d+) (%d+) (%d+) (%d+) (%d+) (%S+) (.*)$') }
    if i == want or e[1] == want then for k = 2, 9 do e[k] = math.tointeger(tonumber(e[k])) end; e.i = i; return e end
  end
end
local cy, ce
local function era()
  local y = S.st and S.year() or 1900
  if y ~= cy then cy, ce = y, eraRow(1); for i = 2, 9 do local e = eraRow(i); if y >= e[2] then ce = e end end end
  return ce
end

-- What a page answers to: the answers that come back, by the page of another module and its option (the pages of
-- days, wk work and army pages are known by their own key); then after how many years (least * 1000 + most * 10)
-- and who: 1 a man, 2 a man and the hero must be at work
local BACK = ' b_river=doctor/doctor/bank wk:j2=pupil/drill m1=bridge m6=pot/pot/geranium wk:r3=driver/driver d_wallet=will/pigeon ring_fix=film st_kid=school/boss wk:r5=violin d_old=books d_strike=union d_invent=-/method g2=bench g4=grid d_dunce=dunce d_night=born d_case=honest sd_share=fair/judge sd_key=key/keybad sd_exam=prof/noexam '
local YRS = ' doctor13201 bank10181 pupil5112 drill5112 bridge4100 geranium8180 pot3090 driver14221 will6160 pigeon5140 film5121 school12201 boss8151 violin8181 books3100 union6140 method7150 bench5140 grid5101 dunce12221 born16240 honest6140 fair7160 judge7160 key5120 keybad5120 prof9170 noexam9170 '

local function Z()
  local st = S.st
  local z = st.ech or {}
  st.ech = z
  if not z.due then z.due, z.sown, z.did, z.done, z.nx, z.last = {}, {}, {}, z.done or {}, st.day + 80 + rnd(200), st.day - 30 end
  return z
end

-- Words: {n} the person, {v} his first name after «с», {m} the year, the sum or the promise, {s} the sum that moved,
-- {t} the wonder, {c} the town, {he|she} by the person, <he|she> by the hero, $N a sum of the old game
local function say(v, a, sum)
  local s = T(v):gsub('%$(%d+)', function(n) return S.money(tonumber(n) * RATE) end)
  if s:find('{', 1, true) then
    local name = a.n and P.name(a) or ''
    s = s:gsub('{([nvmstc])}', function(k)
      if k == 'n' then return name elseif k == 's' then return sum or '' elseif k == 'c' then return Town.name(Hero.town())
      elseif k == 'v' then   -- «с Иваном», «с Анной»
        local n = name:match('^%S+') or ''
        local x = n:match('^(.*)а$')
        if not S.ru then return n elseif x then return x .. ((x:find('ж$') or x:find('ш$') or x:find('ч$') or x:find('щ$') or x:find('ц$')) and 'ей' or 'ой') end
        x = n:match('^(.*)я$')
        if x then return x .. 'ей' end
        x = n:match('^(.*)й$') or n:match('^(.*)ь$')
        return x and x .. 'ем' or n .. 'ом'
      elseif k == 't' then return T(get('ea_' .. (a.e or 'net')).t)
      elseif a.q then return T(get('ask')[a.q]) end
      return tostring(a.m or '')
    end)
    s = s:gsub('{([^{}|]*)|([^{}|]*)}', a.f and '%2' or '%1')
  end
  return (s:gsub('<([^<>|]*)|([^<>|]*)>', hero().sex == 2 and '%2' or '%1'))
end

-- Money: a share of the purse (per cent, least and most in old dollars); what an answer costs the hero
local function part(p) return clamp(hero().cash // 100 * p[1], p[2] * RATE, (p[3] or 60000) * RATE) end
local function office() local c = S.st.civ; return c and c.of end
local function cost(o, a)
  local of = o.back and office()
  return o.p and part(o.p) or (o.pv or o.put and not Z().lend) and a.v or o.pn and o.pn * RATE or of and min(of.took, max(60 * RATE, hero().cash // 10 * 4))
end
local function case() return S.Law and S.Law.case(S.W.natOf(Hero.town())) end
local function anyone(man) local r = rnd(100000); return { n = r % 12 + 1, s = r // 12 % 16 + 1, f = not man and r // 192 % 2 == 1 } end

-- What an answer does
local function signed(v) return (v > 0 and '+' or '') .. v end
local function apply(f, a, r)
  local st, h, z = S.st, hero(), Z()
  local t = Hero.town()
  local c = f.g and (f.g[1] + rnd(f.g[2])) * RATE or (a.v or 0) * (f.gv or 0) // 10 + (f.gp and part(f.gp) or 0)
  if c > 0 then
    local k = f.src or 'folk'
    S.pay(k ~= 'world' and t[k] >= c and { t.id, k } or 'world', 'hero', c, 'echo'); r.m, r.s = r.m + c, S.money(c)
  end
  local of = office()
  c = min(h.cash, (f.burn or f.lose) and a.v or not f.put and cost(f, a) or 0)
  if c > 0 then
    S.pay('hero', f.back and { of.c, 'gov' } or f.burn and 'world' or { t.id, f.to or 'folk' }, c, 'echo'); r.m, r.s = r.m - c, S.money(c)
    if f.back then of.took, of.susp = of.took - c, max(0, of.susp - 25) end
  end
  if f.heal then h.ill = nil end
  -- the body, fame, skill, the qualities and the rest that is common: the one applier of 42_self
  local _, got = S.Self.apply(f, { as = { st = 'stats', mark = '_', cash = '_', case = '_', raise = '_', quit = '_', food = '_', stock = '_', cond = '_', trust = '_' }, why = 'ill' })
  for _, k in ipairs({ 'mood', 'health', 'energy' }) do r[k] = (r[k] or 0) + (got[k] or 0) end
  if f.fame then r.fame = (r.fame or 0) + f.fame end
  if f.raise and h.job then
    local n = Hero.pay(st.towns[h.job.town], h.job.tier, h.job.plot) * f.raise // 100
    h.job.plus = (h.job.plus or 0) + n
    r.t[#r.t + 1] = (n >= 0 and L('Прибавка к жалованью: ', 'A rise in pay: ') or L('Жалованье меньше на ', 'Your pay is cut by ')) .. S.money(n >= 0 and n or -n) .. L(' в неделю.', ' a week.')
  end
  if f.doc then z.doc, z.dd = { a.n, a.s, a.f }, st.day + 336 end
  -- an acquaintance: lives in a home and works in a building of the town that stand
  if f.pal and #h.pp < P.MAX() then
    if not a.n then local q = anyone(); a.n, a.s, a.f = q.n, q.s, q.f end
    local home, work = 0, 0
    for i = 1, #t.plots do
      local k, p = Town.at(t, i)
      if k and Town.isOpen(t, i) then if home == 0 and k.cap > 0 and Town.numOf(p) > 0 then home = i elseif work == 0 and k.jobs > 0 then work = i end end
    end
    h.pp[#h.pp + 1] = { f = a.f, n = a.n, s = a.s, age = 18 + rnd(30), town = t.id, rel = f.pal, met = st.day, last = st.day, lent = 0, home = home, work = work }
    r.t[#r.t + 1] = P.name(a) .. L(' теперь в ваших знакомых.', ' is now among your contacts.')
  end
  local lc = case()
  if f.case then S.Law.open(t.id, f.case[1], f.case[2] * RATE, f.case[3], 14); r.t[#r.t + 1] = L('Будет суд.', 'There will be a trial.') end
  if lc and f.cut then lc.days, lc.fine = max(3, lc.days * f.cut // 100), lc.fine * f.cut // 100 end
  if f.clear then h.traits.record = nil end
  if f.votes and st.civ and st.civ.camp then st.civ.camp.pts = st.civ.camp.pts + f.votes end
  if f.susp and of then of.susp = min(100, of.susp + f.susp) end
  if f.hard and not S.Body.has('hard') then S.Body.give('hard') end
  if f.ec then z.due[#z.due + 1] = { k = f.ec2 and rnd(2) == 1 and f.ec2 or f.ec, d = st.day + f.ey * 336 + rnd(650), n = a.n, s = a.s, f = a.f } end
  if f.quit and h.job then Hero.lose(type(f.quit) == 'table' and f.quit or { 'Вас уволили за отказ подписать бумагу.', 'You were dismissed for refusing to sign a paper.' }) end
  if f.pens then h.pens = max(h.pens or 0, f.pens * RATE); r.t[#r.t + 1] = L('Пенсия в неделю: ', 'A pension a week: ') .. S.money(h.pens) end
  if f.write or f.rew then
    z.w = { k = f.write or z.w0 and z.w0.k or 'pure', y = S.year() + 20 }
    if f.write then r.t[#r.t + 1] = T(get('le_write').w) end
  end
  if f.put then
    local fresh = not z.lend
    if fresh then
      S.pay('hero', { t.id, 'biz' }, a.v, 'echo'); r.m = r.m - a.v
      z.lend = { v = a.v, d = st.day + 185 + rnd(280), e = a.k:sub(4) }
    end
    r.t[#r.t + 1] = T(get('put')[fresh and 1 or 2])
  end
  if f.mark then S.Press.note('life', { f.mark[1], f.mark[2] }, 0, r.s or '') end
  -- a big job of several pages: z.he = { k target, won ways that went well, al alarms, keep per cent carried off }
  if f.heist then z.he = { k = f.heist, won = 0, al = 0, keep = 100 } end
  local he = z.he
  if he then
    if f.won then he.won = he.won + 1 end
    if f.al then he.al = he.al + 1 end
    if f.keep then he.keep = f.keep end
    if f.loot then
      local n = ({ 7000, 11000, 17000, 32000 })[he.k] * RATE * (40 + 20 * he.won) // 100 * he.keep // 100 * f.loot // 100
      S.pay('world', 'hero', n, 'loot'); r.m, r.s = r.m + n, S.money(n)
      z.he = nil
    end
    if f.case then z.he = nil end
  end
end
-- the page after this one: a name, or '?' for the end of a big job (the flight if somebody raised the alarm)
local function after(f) local he = Z().he; if f == '?' then return he and (he.al > 0 and 'he_run' or 'he_split') end; if f == '#' then return he and 'he_' .. ({ 'train', 'casino', 'museum', 'mint' })[he.k] .. '1' end; return f end
-- an answer: the branch is chosen first (a quality's throw, luck, or what is so), then everything on the way is done;
-- answers the words of what came of it
local function run(o, a)
  local h, path, f = hero(), { o }, o
  while f.try or f.luck or f.iff do
    local k, ok = f.iff
    if f.try then ok = S.Body.try(f.try[1], f.try[2])
    elseif f.luck then ok = rnd(100) <= f.luck + Hero.q(6) * 4
    elseif k == 'case' then ok = case()
    elseif k == 'rec' then ok = h.traits and h.traits.record
    elseif k == 'camp' then ok = S.st.civ and S.st.civ.camp
    else ok = h.job end
    f = ok and f.ok or f.no
    path[#path + 1] = f
  end
  local r = { m = 0, t = {} }
  local nx
  for _, q in ipairs(path) do apply(q, a, r); nx = q.nx and after(q.nx) or nx end
  if nx then local b = a.n and { n = a.n, s = a.s, f = a.f } or anyone(); b.k = nx; S.st.scenes[#S.st.scenes + 1] = { id = 'echo', a = b } end
  local out, sm = {}, {}
  for _, q in ipairs(path) do
    for _, x in ipairs{ q.x or '', q.y or '' } do
      if x ~= '' then out[#out + 1] = say(x, a, r.s); if T(x):find('{s}', 1, true) then r.m = 0 end end
    end
  end
  for _, s in ipairs(r.t) do out[#out + 1] = s end
  if r.m ~= 0 then sm[1] = (r.m > 0 and '+' or '-') .. S.money(r.m > 0 and r.m or -r.m) end
  for k, n in ('mood настроение health здоровье energy бодрость fame известность'):gmatch('(%a+) (%S+)') do
    if r[k] and r[k] ~= 0 then sm[#sm + 1] = (S.ru and n or k) .. ' ' .. signed(r[k]) end
  end
  if sm[1] then out[#out + 1] = '(' .. table.concat(sm, ', ') .. ')' end
  local d = get(a.k)
  S.news(a.n and { '{1}.', '{1}.' } or { '{1}: {2}.', '{1}: {2}.' }, 0, { d.t[1], d.t[2] }, { (o[1][1]:gsub('[{<$].*', '…')), (o[1][2]:gsub('[{<$].*', '…')) })
  return out[1] and table.concat(out, '\n') or L('Так и сделали.', 'So it was done.')
end

-- One page shows them all: a.k is its entry in the deck; the choices are made when the page is looked at
Scene.def('echo', setmetatable({ t = function(a) return say(get(a.k).t, a) end, x = function(a) return say(get(a.k).x, a) end }, { __index = function(_, k)
  local q = k == 'o' and S.st.scenes
  local d = q and q[1] and get(q[1].a.k or '')
  if not d then return end
  local out = {}
  for i = 1, #d.o do
    out[i] = { function(x) return say(get(x.k).o[i][1], x) end, function(x) return run(get(x.k).o[i], x) end, can = function(x)
      local n = cost(get(x.k).o[i], x)
      if n and hero().cash < n then return S.F(L('Не хватает денег: нужно {1}.', 'Not enough money: {1} needed.'), S.money(n)) end
    end }
  end
  return out
end }))
local function push(k, a)
  a.k = k
  if not Scene.push('echo', a) then return false end
  Z().last = S.st.day
  return true
end

-- Older builds interpreted the empty follow-up in d_invent as a Lua pattern.
-- Discard just that placeholder, even if the broken scene was already waiting on screen.
S.on('decode', function(st)
  local z = st.ech
  if z and z.sown then z.sown['ec_-'] = nil end
  local due = z and z.due or {}
  for i = #due, 1, -1 do if due[i].k == 'ec_-' then table.remove(due, i) end end
  local q = st.scenes or {}
  for i = #q, 1, -1 do
    if q[i].id == 'echo' and q[i].a.k == 'ec_-' then table.remove(q, i) end
  end
end)

-- The answers of other pages that are remembered: the pages of days by a.id, of work by wk: and a.id, of the army by a.k
local scene0 = scr.scene
scr.scene = function()
  local b = scene0()
  local q = S.st.scenes
  local e = q and q[1]
  if not e or e.out or not Scene.defs[e.id] then return b end
  local id, a = e.id, e.a
  local key = (id == 'day' or id == 'echo') and (a.id or a.k) or id:find('^wk%d') and 'wk:' .. tostring(a.id) or id:find('^army%d') and a.k or id
  local at = BACK:find(' ' .. tostring(key) .. '=', 1, true)
  local w = at and BACK:match('=(%S+)', at)
  local n = 0
  for j = 1, w and #b or 0 do
    local fn = b[j][1] == 'b' and b[j][3]
    if fn then
      n = n + 1
      local i = n
      b[j][3] = function()
        fn()
        if hero().dead or not (e.out or S.st.scenes[1] ~= e) then return end
        local c, z = 0, Z()
        for s in w:gmatch('[^/]+') do
          c = c + 1
          local y = s ~= '-' and tonumber(YRS:match(' ' .. s .. '(%d+)'))
          local k = 'ec_' .. s
          if c == i and y and not z.sown[k] and #z.due < 24 then
            local lo, hi, man = y // 1000, y // 10 % 100, y % 10
            local p = man == 0 and type(a.n) == 'number' and type(a.s) == 'number' and a or anyone(man > 0)
            for x = #z.due, 1, -1 do if z.due[x].k == k then table.remove(z.due, x) end end
            z.due[#z.due + 1] = { k = k, d = S.st.day + (lo + rnd(hi - lo + 1) - 1) * 336 + rnd(280), y = S.year(), n = p.n, s = p.s, f = p.f and true or false, j = man == 2 or nil }
          end
        end
      end
    end
  end
  return b
end

-- Time: once a week, one page at most; nothing comes to a cell, a barrack or on top of a page not yet read
S.on('week', function()
  local st = S.st
  local h = st and st.hero
  if not h or h.dead or h.jail or h.army or Scene.waiting() > 0 then return end
  local z, day, y, age = Z(), st.day, S.year(), Hero.age()
  local gap = day - z.last
  -- the times: the mood of the era, the wonder that ripened, the page of a new era, its temptation
  local e = era()
  if e[9] ~= 0 and rnd(2) == 1 then Hero.fx({ mood = e[9] }) end
  local l = z.lend
  if l and day >= l.d then
    local c = eraRow(l.e) or e
    local won = rnd(100) <= c[7]
    local v = won and l.v * c[8] // 10 or l.v
    if push(won and 'er_pay' or 'er_lost', { v = v, m = S.money(v), e = l.e }) then z.lend = nil end
    return
  end
  if z.e ~= e.i then
    if z.e or y <= e[2] + 2 or day - h.day0 >= 370 or rnd(6) == 1 then
      if gap >= 7 and push('er_' .. e[1], {}) then
        z.e, z.ed = e.i, day
        local t = get('er_' .. e[1]).t
        S.Press.note('event', { 'Новое время: {1}.', 'A new age: {1}.' }, 0, { t[1], t[2] })
      end
      return
    end
  elseif not z.done[e[1]] and not l and day - (z.ed or 0) > 220 and gap >= 28 and rnd(30) == 1 then
    local n = part({ 12, 15, 8000 })
    if push('ea_' .. e[1], { v = n, m = S.money(n) }) then z.done[e[1]] = 1 end
    return
  end
  -- the echo: an old affair before the elections, what comes back, the doctor's yearly call, a small story begun
  local cv = st.civ
  local cp = cv and cv.camp
  if cp and z.vt ~= cp.day and h.town == cp.c then
    z.vt = cp.day
    local can = {}
    if cv.of and cv.of.took > 0 then can[1] = 'ec_ledger' end
    if h.traits and h.traits.record or st.law and st.law.terms > 0 then can[#can + 1] = 'ec_theft' end
    if can[1] and push(can[rnd(#can)], anyone()) then return end
  end
  for i, x in ipairs(z.due) do
    if day >= x.d then
      if x.j and not h.job then x.d = day + 168; x.w = (x.w or 0) + 1; if x.w > 12 then table.remove(z.due, i) end; return end
      local a, fork = { n = x.n, s = x.s, f = x.f, m = x.y }, x.k:find('^fk')
      if fork then a.v = part({ 5, 60, 4000 }); a.m = S.money(a.v) end
      if push(x.k, a) then
        table.remove(z.due, i); z.sown[x.k] = 1
        local t = get(x.k).t
        if not fork then S.Press.note('life', { '{1}: вернулся {2} год.', '{1}: back came the year {2}.' }, 0, { t[1], t[2] }, x.y) end
      end
      return
    end
  end
  if z.doc and day >= (z.dd or 0) then
    z.dd = day + 336
    if h.health < 85 or h.ill then
      h.ill = nil; Hero.fx({ health = 20 })
      S.news({ '{1} {2} вызвал вас сам, осмотрел и вылечил. Бесплатно.', '{1} {2} called you in, examined and cured you. Free of charge.' }, 0, P.pairs({ n = z.doc[1], s = z.doc[2], f = z.doc[3] }))
    end
  end
  if day >= z.nx then
    z.nx = day + 240 + rnd(280)
    local can = {}
    for k, lo, hi in ('sd_share 20 45 sd_key 20 60 sd_exam 24 60'):gmatch('(%S+) (%d+) (%d+)') do if not z.sown[k] and age >= tonumber(lo) and age <= tonumber(hi) then can[#can + 1] = k end end
    local k = can[1] and can[rnd(#can)]
    if k and push(k, anyone()) then z.sown[k] = 1; return end
  end
  -- the letter to oneself and the forks of fate
  if gap < 24 then return end
  local w = z.w
  if not w and not z.wrote and age >= 16 and age <= 34 and day - h.day0 >= 56 and rnd(8) == 1 then
    if push('le_write', {}) then z.wrote = 1 end
    return
  end
  if w and y >= w.y then
    local ok, k = false, w.k
    if k == 'rich' then ok = h.cash + h.bank >= 3000 * RATE or h.home and h.home.own and h.cash >= 800 * RATE
    elseif k == 'love' then
      local f = st.ties and st.ties.f
      ok = st.fam and #st.fam.kids > 0 or f and not f.st and (f.cl or 0) >= 40
      for _, p in ipairs(h.pp) do ok = ok or p.mate end
    elseif k == 'road' then local n = 0; for _ in pairs(h.seen or {}) do n = n + 1 end; ok = n >= 8
    else ok = not (h.traits and h.traits.record or S.Body.has('hard') or st.law and st.law.terms > 0) end
    if push(ok and 'le_yes' or 'le_no', { q = k }) then z.w, z.w0 = nil, w end
    return
  end
  local n, l = 0, {}
  for _ in pairs(z.did) do n = n + 1 end
  if n < 3 and age >= 19 and age <= 62 and day - (z.fd or -9999) >= 2030 and day - h.day0 >= 370 and rnd(20) == 1 then
    for k in ('fk_fire fk_sign fk_med fk_card fk_door'):gmatch('%S+') do if not z.did[k] and (h.cash >= 60 * RATE or k ~= 'fk_fire' and k ~= 'fk_card') then l[#l + 1] = k end end
    local k = S.Self.choose(l)   -- the swindler picks his mark (42_self)
    local a = anyone()
    a.v = k == 'fk_fire' and max(40 * RATE, h.cash // 10 * 7) or k == 'fk_card' and max(30 * RATE, h.cash // 10 * 6) or part(k == 'fk_sign' and { 60, 200, 15000 } or { 15, 80, 3000 })
    a.m = S.money(a.v)
    if push(k, a) then z.did[k], z.fd = y, day end
  end
end)
-- an heir begins anew: the deeds and the letter were the parent's, the era already shown stays
S.on('begin', function() local z = S.st and S.st.ech; if z then S.st.ech = { e = z.e, ed = z.ed, done = z.done } end end)
S.End.left[#S.End.left + 1] = function()
  local z = S.st.ech
  return z and (z.lend and L('деньги в чуде ', 'money in a wonder, ') .. S.money(z.lend.v) or z.w and L('письмо самому себе в пути', 'a letter to yourself on its way')) or nil
end

-- The rules of the times: prices of food and clothes, wages, the takings of the buildings that sell, the chances
for id in ('buy_food meal dine clothes'):gmatch('%S+') do
  local x = S.A.by[id]
  local base = x and x.cost
  if base and (type(base) == 'function' or base > 0) then
    x.cost = function(t, i)
      local v = type(base) == 'function' and base(t, i) or base
      return S.st and v * era()[id == 'clothes' and 5 or 4] // 100 or v
    end
  end
end
local wage0, yield0, points0 = Town.wage, Town.yield, S.Body.points
function Town.wage(t, base) local v = wage0(t, base); return S.st and v * (100 + era()[3]) // 100 or v end
function Town.yield(t, i)
  local y = yield0(t, i)
  local b = S.st and era()[6] or 100
  if y > 0 and b ~= 100 and Town.at(t, i).cap == 0 then y = y * b // 100 end
  return y
end
function S.Body.points(what)
  local m = S.st and what and era()[10]:match(what .. ' (%-?%d+)')
  return points0(what) + (m and tonumber(m) or 0)
end

-- The screen of the times: the era and the year, what it is like, its three rules, the wonder, the line of eras
scr.era = function()
  local e = era()
  local d = get('er_' .. e[1])
  local b = { { 'h', T(d.t) .. ' · ' .. S.year() }, { 't', T(d.x) }, { 'gap', 6 }, { 's', L('Правила этого времени', 'The rules of this time') } }
  for _, r in ipairs(d.r) do b[#b + 1] = { 't', '— ' .. T(r) } end
  local l = S.st.ech and S.st.ech.lend
  if l then b[#b + 1] = { 'note', L('Вложено в чудо: ', 'Put into a wonder: ') .. S.money(l.v) .. L('. Вестей пока нет.', '. No news yet.') } end
  local now = {}
  for id in ('war epidemic crisis boom flood building fair harvest strike'):gmatch('%a+') do if S.Press.active(id, S.st.hero.town) then now[#now + 1] = S.lower(T(S.Press.KINDS:get(id).t)) end end
  if now[1] then b[#b + 1] = { 's', L('Сейчас: ', 'Now: ') .. table.concat(now, ', ') .. '.' } end
  b[#b + 1] = { 'img', 60, function(g, x, y)
    local i = 0
    for yr in ('|' .. ERAS):gmatch('|%a+ (%d+)') do
      i = i + 1
      local bx = x + 4 + (i - 1) * 49
      g:rect(bx, y + 8, 40, 22)
      for j = 4, i == e.i and 36 or 0, 4 do g:line(bx + j, y + 10, bx + j - 2, y + 28) end
      if i < e.i then g:line(bx + 4, y + 19, bx + 36, y + 19) end
      U.text(bx - 2, y + 36, yr, 14)
    end
  end }
  if e.i < 9 then b[#b + 1] = { 't', L('Говорят, скоро всё переменится. Так говорят всегда.', 'They say everything will soon change. They always say so.') } end
  return b
end
U.dealsMore[#U.dealsMore + 1] = { {'Время', 'The times'}, 'era' }
S.Echo = { era=era, push = push, get = get, state = Z }
-- the axe: what can happen to a job after ten weeks, rarely; and the pension
S.on('week', function()
  local st = S.st
  local h = st and st.hero
  if not h or h.dead then return end
  if h.pens then S.pay('world', 'hero', h.pens, 'pension') end
  local j, z = h.job, Z()
  if not j or h.jail or h.army or h.mayor or (j.wks or 0) < 10 or st.day - (z.ax or 0) < 150 or Scene.waiting() > 0 then return end
  local r, age = rnd(1000), Hero.age()
  local k = age >= 63 and not h.pens and r <= 60 and 'ax_old' or r <= 6 and 'ax_rum' or r <= 11 and j.tier >= 2 and 'ax_son'
    or r <= 16 and S.year() >= 1880 and j.tier <= 2 and 'ax_mach' or r <= 24 and h.skill >= 40 and 'ax_poach' or r <= 34 and h.skill < 12 * j.tier and 'ax_weak' or r <= 40 and 'ax_cut'
  if k and push(k, {}) then z.ax = st.day end
end)
-- the heist of the century is offered once in five years at most, sooner to those the street knows
S.on('week', function()
  local st = S.st
  local h = st and st.hero
  if not h or h.dead or h.jail or h.army or Scene.waiting() > 0 or Hero.age() < 20 or h.cash < 400 * RATE then return end
  local z = Z()
  if z.he or st.day - (z.hd or -2000) < 1680 or rnd(h.traits and h.traits.record and 12 or 160) > 1 then return end
  if push('he_call', anyone()) then z.hd = st.day end
end)
-- a riddle of the town: after the first three months, one in a year at most
S.on('week', function()
  local st = S.st
  local h = st and st.hero
  if not h or h.dead or h.jail or h.army or Scene.waiting() > 0 or st.day < 90 then return end
  local z = Z()
  if st.day - (z.rd or -999) < 336 or rnd(14) > 1 then return end
  if push('rd_' .. ({ 'bell', 'nose', 'pies', 'mill', 'letters', 'goat' })[rnd(6)] .. '1', anyone()) then z.rd = st.day end
end)
