-- Situations where who the hero is decides (0.29.0), and the page of the character.
-- A situation comes only to the hero it fits (its gate, a rule of 42_self), more often to some (its weight). Each
-- way out is a check (43_rpg) of different qualities, or needs a trade; the page shows the chance in words, the
-- result tells what helped and what hindered. People met here remember the hero (99_memory): the child carried out
-- of the fire, the colleague the hero blamed, the stranger who saw him take a purse.
-- An option: { label, check or 0, fx of success, text, fx of failure, text, extra }. Fx go through Self.apply
-- (cash in old dollars). Extra: job = kind of the hero's post it needs, mark / bmark = a deed on success / failure,
-- who = 'child' | 'adult' met, mem / bmem = what that person remembers, rep / brep = { group, n, ... }, cnt = counter.
-- No habit answers these pages: they are never routine (82_body only automates the ids it knows).
local S = Sim
local L, U, Hero, Self, Check, Scene = S.L, S.U, S.Hero, S.Self, S.Check, S.Scene
local scr = U.screens
local RPG = {}
S.RPG = RPG
RPG.LIST = S.data({
  { 'fire', '', 'brave:200 strong:150 coward:60', {'Пожар','Fire'}, {'Горит дом на соседней улице. Пожарных ещё нет. Из окна второго этажа кричит ребёнок.','A house is burning on the next street. No firemen yet. A child is screaming at a window on the first floor.'}, {
    { {'Выломать дверь','Break down the door'}, { s = { 1, 2 }, d = 10, dom = 'danger', body = 'arms' }, { health = -8, fame = 12 }, {'Вы вынесли ребёнка на руках. Волосы потом отрастут.','You carried the child out. Your hair will grow back.'}, { health = -15, fame = 2 }, {'Дверь не поддалась. Соседи вытащили вас самого.','The door held. The neighbours had to drag you out.'}, { mark = 'brave', who = 'child', mem = 'saved', cnt = 'saved', rep = { 'workers', 6, 'press', 4 } } },
    { {'Залезть через окно','Climb in at the window'}, { s = { 3, 2 }, d = 15, dom = 'danger', body = 'legs' }, { health = -5, fame = 12 }, {'По водосточной трубе, через окно и обратно. Ребёнок цел.','Up the drainpipe, in at the window and back. The child is safe.'}, { health = -12 }, {'Труба оторвалась. Вы упали в палисадник.','The pipe came away. You fell into the front garden.'}, { mark = 'brave', who = 'child', mem = 'saved', cnt = 'saved', rep = { 'workers', 6 } } },
    { {'Организовать людей с вёдрами','Get people going with buckets'}, { s = { 5, 11 }, d = 5, dom = 'social' }, { fame = 8, energy = -15 }, {'Цепочка от колодца до крыльца. Огонь сбили, ребёнка вывели.','A chain from the well to the porch. The fire was beaten down and the child led out.'}, { energy = -10 }, {'Пока спорили, кто главный, приехали пожарные.','While they argued who was in charge, the firemen came.'}, { mark = 'brave', who = 'child', mem = 'rescue', rep = { 'workers', 4 } } },
    { {'Взять пожарный инвентарь','Use the fire gear'}, { sk = 'job', d = -30, dom = 'danger' }, { fame = 15, health = -3 }, {'Вы знаете, что делать. Ребёнок спасён, дом тоже.','You know what to do. The child is saved, and the house too.'}, { health = -8 }, {'Даже с инвентарём не успели.','Even with the gear you were too late.'}, { job = 'fire', mark = 'brave', who = 'child', mem = 'saved', cnt = 'saved', rep = { 'workers', 6, 'gov', 4 } } },
    { {'Уйти','Walk away'}, 0, { mood = -10 }, {'Вечером в газете напишут, чем кончилось. Вы читать не станете.','The evening paper will say how it ended. You will not read it.'}, false, false, { mark = 'coward' } } } },
  { 'river', '', 'brave:200 young:150 lame:40', {'На реке','At the river'}, {'Кто-то барахтается у моста. Течение сильное.','Someone is floundering by the bridge. The current is strong.'}, {
    { {'Прыгнуть в воду','Jump in'}, { s = { 1, 2 }, d = 15, dom = 'danger' }, { health = -6, fame = 10 }, {'Вытащили вдвоём с течением наперегонки.','You pulled them out, racing the current.'}, { health = -14 }, {'Течение утащило обоих. Вас выбросило на отмель.','The current took you both. It threw you up on a shoal.'}, { mark = 'brave', who = 'adult', mem = 'saved', cnt = 'saved', rep = { 'workers', 4 } } },
    { {'Бросить верёвку','Throw a rope'}, { s = { 3, 9 }, d = 5, dom = 'danger' }, { fame = 6 }, {'С третьего раза попали. Человек на берегу.','At the third throw it reached. The man is ashore.'}, { mood = -8 }, {'Верёвка не долетела.','The rope fell short.'}, { mark = 'brave', who = 'adult', mem = 'rescue' } },
    { {'Звать на помощь','Shout for help'}, 0, { mood = -3 }, {'Прибежали лодочники. Дальше справились они.','The boatmen came running. They did the rest.'}, false, false, { mark = 'careful' } } } },
  { 'brawl', '', 'brave:200 strong:200 woman:60 old:50', {'В переулке','In the alley'}, {'Трое парней прижали к стене прохожего и выворачивают ему карманы.','Three lads have a passer-by against the wall and are turning out his pockets.'}, {
    { {'Вступиться','Step in'}, { s = { 1, 8 }, sk = 'fight', d = 10, dom = 'phys' }, { health = -4, fame = 6 }, {'Двое убежали, третий извинился.','Two ran, the third apologised.'}, { health = -12 }, {'Побили обоих. Зато вместе.','They beat you both. Together, at least.'}, { mark = 'brave', who = 'adult', mem = 'stood', rep = { 'workers', 3, 'police', 2 } } },
    { {'Пристыдить словом','Shame them'}, { s = { 5, 11 }, sk = 'speech', d = 15, dom = 'social' }, { fame = 5 }, {'Парни отдали всё и ушли, бормоча.','The lads gave it all back and left, muttering.'}, { health = -6 }, {'Слов не поняли.','They did not understand words.'}, { mark = 'brave', who = 'adult', mem = 'stood' } },
    { {'Позвать полицию','Call the police'}, 0, {}, {'Пока бегали, парни ушли. Протокол составили.','By the time you ran back they were gone. A report was written.'}, false, false, { mark = 'careful', rep = { 'police', 2 } } },
    { {'Пройти мимо','Walk past'}, 0, { mood = -5 }, {'Вы прибавили шагу.','You walked faster.'}, false, false, { mark = 'coward' } } } },
  { 'purse', '', 'poor:200 honest:150 crook:150', {'Кошелёк','A purse'}, {'На тротуаре лежит толстый кошелёк. Внутри деньги и визитная карточка.','A fat purse lies on the pavement. Inside: money and a calling card.'}, {
    { {'Вернуть по адресу','Return it to the address'}, 0, { energy = -5, fame = 3 }, {'Хозяин долго жал руку и записал ваше имя.','The owner shook your hand a long time and wrote down your name.'}, false, false, { mark = 'honest', fem = false, who = 'adult', mem = 'help', rep = { 'biz', 3, 'police', 2 } } },
    { {'Оставить себе','Keep it'}, { s = { 3, 9 }, sk = 'sneak', d = 0, dom = 'crime' }, { cash = 12 }, {'Никто не видел. Кажется.','Nobody saw. It seems.'}, { cash = 12, fame = -4 }, {'Из окна напротив на вас смотрела женщина. Она вас запомнила.','A woman was watching from the window opposite. She will remember you.'}, { mark = 'crook', bmark = 'crook', bfem = true, bwho = 'adult', bmem = 'witness', brep = { 'police', -4 }, sec = 'theft', bsec = 'theft' } } } },
  { 'machine', 'worker', 'worker:200 te_risk:150', {'Станок','The machine'}, {'Станок заело, ремень вот-вот порвётся. Рядом стоит новичок.','The machine has jammed and the belt is about to snap. A new hand is standing next to it.'}, {
    { {'Остановить руками','Stop it by hand'}, { s = { 3, 8 }, sk = 'eng', d = 15, dom = 'work', body = 'arms' }, { fame = 5, skill = 2, cash = 4 }, {'Успели. Мастер записал вам премию.','In time. The foreman put you down for a bonus.'}, { health = -12, skill = 1 }, {'Ремень хлестнул по руке. Неделю в бинтах.','The belt lashed your arm. A week in bandages.'}, { mark = 'brave', who = 'adult', mem = 'saved', rep = { 'workers', 5 } } },
    { {'Оттолкнуть новичка и звать мастера','Pull the new hand away and call the foreman'}, { s = { 3 }, d = -20, dom = 'work' }, { mood = 3 }, {'Станок встал сам. Новичок цел и теперь ходит за вами хвостом.','The machine stopped by itself. The new hand is safe and follows you about.'}, { mood = -4 }, {'Пока бегали, ремень порвался. Обошлось.','While you ran the belt snapped. No harm done.'}, { mark = 'careful', fem = false, who = 'adult', mem = 'help' } } } },
  { 'blame', '!jobless', 'clerk:150 boss:150 te_risk:120', {'Чужая ошибка','Somebody else’s mistake'}, {'Начальство ищет виноватого в сорванном заказе. Коллега шепчет, что виноваты вы.','The management are looking for whoever spoilt an order. A colleague whispers that it was you.'}, {
    { {'Оправдаться','Clear yourself'}, { s = { 5, 4 }, sk = 'speech', d = 10, dom = 'social' }, { mood = 3 }, {'Вы показали бумаги. Вопросов больше нет.','You showed the papers. No more questions.'}, { mood = -8, fame = -3 }, {'Вам не поверили. Выговор.','They did not believe you. A reprimand.'}, { mark = 'honest' } },
    { {'Взять вину на себя','Take the blame'}, 0, { mood = -6, cash = -5 }, {'Вычли из жалованья. Коллега отводит глаза и благодарит.','Docked from your pay. The colleague looks away and thanks you.'}, false, false, { mark = 'loyal', fem = false, who = 'adult', mem = 'help', rep = { 'workers', 4 } } },
    { {'Свалить на коллегу','Pin it on the colleague'}, { s = { 5, 9 }, d = 5, dom = 'social' }, { mood = 2 }, {'Коллегу уволили. Он запомнил вас.','The colleague was sacked. He will remember you.'}, { mood = -6, fame = -4 }, {'Все поняли, кто врёт.','Everyone saw who was lying.'}, { mark = 'faithless', bmark = 'crook', fem = false, bfem = false, who = 'adult', mem = 'betray', bwho = 'adult', bmem = 'wronged', rep = { 'workers', -5 }, sec = 'betray', secw = 1 } } } },
  { 'strike', 'worker', 'worker:200 poor:150', {'Забастовка','The strike'}, {'Рабочие решили не выходить на смену, пока не поднимут плату. Ждут, что скажете вы.','The hands have decided not to work until pay goes up. They wait for your word.'}, {
    { {'Возглавить','Lead it'}, { s = { 5, 11 }, sk = 'lead', d = 15, dom = 'social' }, { fame = 8, raise = 5 }, {'Хозяин уступил. Прибавка всем.','The owner gave way. A rise for everyone.'}, { fame = 3, mood = -6 }, {'Хозяин не уступил, зачинщиков записали.','The owner held firm and the ringleaders were noted.'}, { mark = 'brave', rep = { 'workers', 15, 'biz', -10, 'gov', -3 }, brep = { 'workers', 8, 'biz', -12 } } },
    { {'Поддержать в стороне','Back it quietly'}, 0, { mood = 2 }, {'Вы не вышли на смену вместе со всеми.','You stayed out with everyone.'}, false, false, { mark = 'loyal', rep = { 'workers', 6, 'biz', -3 } } },
    { {'Выйти на работу','Go to work'}, 0, { cash = 3 }, {'Вам заплатили вдвое. Товарищи это запомнили.','You were paid double. Your mates remembered it.'}, false, false, { mark = 'faithless', rep = { 'workers', -15, 'biz', 8 } } } } },
  { 'bribe', 'clerk', 'clerk:200 boss:200 crook:200 honest:120', {'Конверт','The envelope'}, {'Посетитель кладёт на стол конверт: подписать бумагу без проверки.','A visitor puts an envelope on your desk: sign a paper without checking it.'}, {
    { {'Взять','Take it'}, { s = { 9, 8 }, sk = 'sneak', d = 10, dom = 'crime' }, { cash = 30 }, {'Тихо. Деньги в кармане, бумага подписана.','Quietly. The money in your pocket, the paper signed.'}, { cash = 30, fame = -8 }, {'Об этом узнали. Шёпот в коридорах.','It got out. Whispers in the corridors.'}, { mark = 'crook', rep = { 'crime', 4 }, brep = { 'police', -10, 'gov', -6 }, sec = 'bribe' } },
    { {'Отказать','Refuse'}, 0, { mood = 3 }, {'Посетитель забрал конверт и пошёл к соседнему столу.','The visitor took the envelope to the next desk.'}, false, false, { mark = 'honest', rep = { 'police', 3 } } },
    { {'Доложить начальству','Report it'}, { s = { 5, 7 }, sk = 'law', d = 10, dom = 'social' }, { fame = 5 }, {'Взяточника взяли. Вас поблагодарили.','The briber was arrested. You were thanked.'}, { mood = -6 }, {'Начальство замяло дело и косо на вас смотрит.','The management hushed it up and looks askance at you.'}, { mark = 'honest', bmark = 'brave', rep = { 'police', 8, 'gov', -4 }, brep = { 'gov', -8 } } } } },
  { 'night', 'poor', 'poor:250 destitute:200 crook:200 honest:50', {'Ночная работа','Night work'}, {'Человек в кепке предлагает ночью разгрузить [1935:телегу|грузовик]. Не спрашивать, что в ящиках. Платит хорошо.','A man in a cap offers night work unloading a [1935:cart|lorry]. No questions about the crates. Good pay.'}, {
    { {'Согласиться','Agree'}, { s = { 1, 9 }, sk = 'sneak', d = 5, dom = 'crime' }, { cash = 15, energy = -20 }, {'Ящики тяжёлые, деньги лёгкие. Никто не видел.','Heavy crates, easy money. Nobody saw.'}, { cash = 5, health = -6, fame = -5 }, {'Нагрянула полиция. Вы убежали, но вас узнали.','The police came. You ran, but you were recognised.'}, { mark = 'crook', rep = { 'crime', 6 }, brep = { 'police', -8, 'crime', 3 }, sec = 'illegal' } },
    { {'Отказаться','Refuse'}, 0, {}, {'Человек в кепке пожал плечами.','The man in the cap shrugged.'}, false, false, { mark = 'honest' } } } },
  { 'invest', 'wealthy', 'wealthy:200 rich:200 greedy:150 sharp:60', {'Выгодное дело','A sure thing'}, {'Любезный господин предлагает вложить деньги в рудник. Обещает удвоить за год. Бумаги красивые.','A charming gentleman offers a share in a mine. Double in a year, he promises. The papers are handsome.'}, {
    { {'Проверить бумаги','Check the papers'}, { s = { 4, 9 }, sk = 'money', d = 15, dom = 'money' }, { fame = 4 }, {'Рудника не существует. Вы отвели господина в участок.','The mine does not exist. You walked the gentleman to the police.'}, { cash = -30 }, {'Бумаги выглядели честно. Господин исчез вместе с деньгами.','The papers looked honest. The gentleman vanished with the money.'}, { mark = 'careful', rep = { 'police', 5, 'biz', 3 } } },
    { {'Вложить не глядя','Put money in without looking'}, { s = { 6 }, d = 40, dom = 'money' }, { cash = 40 }, {'Невероятно, но рудник был. Деньги пришли.','Unbelievably the mine was real. The money came.'}, { cash = -40 }, {'Господин исчез вместе с деньгами.','The gentleman vanished with the money.'}, { mark = 'reckless' } },
    { {'Отказать','Decline'}, 0, {}, {'Господин вежливо откланялся.','The gentleman bowed politely and left.'}, false, false, { mark = 'careful' } } } },
  { 'sick', '', 'kind:200 educated:150', {'Ночью стучат','A knock at night'}, {'Соседка: мужу плохо, задыхается. Врача в доме нет.','A neighbour: her husband is ill, he cannot breathe. There is no doctor in the house.'}, {
    { {'Помочь самому','Help yourself'}, { s = { 4, 3 }, sk = 'med', d = 20, dom = 'med' }, { energy = -10, fame = 5 }, {'Вы уложили его повыше и открыли окно. К утру отпустило.','You propped him up and opened the window. By morning it eased.'}, { energy = -10, mood = -8 }, {'Вы сделали что могли. Не хватило умения.','You did what you could. Your skill was not enough.'}, { mark = 'kind', fem = false, who = 'adult', mem = 'saved', cnt = 'saved', rep = { 'med', 4 }, brep = { 'med', 1 } } },
    { {'Бежать за врачом','Run for a doctor'}, { s = { 2 }, d = -15, dom = 'phys' }, { energy = -15 }, {'Врач успел. Соседи будут помнить.','The doctor came in time. The neighbours will remember.'}, { energy = -15, mood = -6 }, {'Врача не было дома. Пришлось ждать утра.','The doctor was out. You had to wait till morning.'}, { mark = 'kind', who = 'adult', mem = 'help' } },
    { {'Не открывать','Do not open'}, 0, { mood = -6 }, {'Стук прекратился.','The knocking stopped.'}, false, false, { mark = 'cruel' } } } },
  { 'thief', '', 'sharp:150 strong:150', {'Вор на рынке','A thief at the market'}, {'Мальчишка срезал кошелёк у торговки и ныряет в толпу.','A boy has cut a woman’s purse and is diving into the crowd.'}, {
    { {'Догнать','Chase him'}, { s = { 3, 2 }, d = 10, dom = 'phys', body = 'legs' }, { fame = 4, energy = -10 }, {'Догнали у забора. Кошелёк вернулся к торговке.','Caught at the fence. The purse went back to its owner.'}, { energy = -12 }, {'Мальчишка ушёл огородами.','The boy got away through the gardens.'}, { rep = { 'biz', 4, 'police', 3 } } },
    { {'Запомнить приметы','Note his looks'}, { s = { 9, 4 }, sk = 'probe', d = 5, dom = 'mind' }, { fame = 3 }, {'По вашему описанию его нашли к вечеру.','He was found by evening from your description.'}, {}, {'Приметы оказались у половины мальчишек города.','Half the boys of the town fitted the description.'}, { rep = { 'police', 5 } } },
    { {'Пусть бежит','Let him run'}, 0, {}, {'Торговка кричит. Вы смотрите в другую сторону.','The woman screams. You look the other way.'}, false, false, { mark = 'careful' } } } },
  { 'pupil', 'skill>=40', 'educated:150 kind:150', {'Ученик','A pupil'}, {'Соседский подросток просит научить его вашему делу. Говорит, что будет стараться.','A neighbour’s youngster asks you to teach him your trade. He says he will work hard.'}, {
    { {'Взять в ученики','Take him on'}, { s = { 4, 5 }, sk = 'teach', d = 0, dom = 'mind' }, { energy = -15, mood = 6 }, {'Месяц вечерами. Парень схватывает быстро.','A month of evenings. The lad picks it up fast.'}, { energy = -15, mood = -3 }, {'Учёба шла туго, но кое-что он запомнил.','The lessons went hard, but he took some of it in.'}, { mark = 'kind', fem = false, who = 'child', mem = 'taught', cnt = 'taught', rep = { 'intel', 3 } } },
    { {'Отказать','Say no'}, 0, {}, {'Подросток ушёл к другому мастеру.','The youngster went to another master.'}, false, false, {} } } },
  { 'comrade', 'veteran', 'veteran:300', {'Однополчанин','An old comrade'}, {'На вокзале вас окликает человек в шинели без погон. Вы служили вместе. Ему не на что уехать домой.','At the station a man in a greatcoat calls out to you. You served together. He has no money to get home.'}, {
    { {'Купить билет · $8','Buy his ticket · $8'}, 0, { cash = -8, mood = 6 }, {'Обнялись. Он записал ваш адрес.','You embraced. He wrote down your address.'}, false, false, { pay = 1, mark = 'loyal', fem = false, who = 'adult', mem = 'help', rep = { 'army', 6 } } },
    { {'Сделать вид, что не узнали','Pretend not to know him'}, 0, { mood = -6 }, {'Он узнал. Он запомнит.','He knew you. He will remember.'}, false, false, { mark = 'faithless', fem = false, who = 'adult', mem = 'wronged', rep = { 'army', -6 } } } } },
  { 'press', 'famous', 'famous:250 charming:150', {'Интервью','An interview'}, {'Репортёр городской газеты просит рассказать о себе. Блокнот уже раскрыт.','A reporter from the town paper asks you to talk about yourself. His notebook is already open.'}, {
    { {'Рассказать','Talk'}, { s = { 5, 4 }, sk = 'speech', d = 10, dom = 'social' }, { fame = 6 }, {'Вышло хорошо. Вырезку повесили в лавке на углу.','It came out well. The corner shop pinned up the cutting.'}, { fame = -5 }, {'Вас переврали. Город смеётся.','They twisted your words. The town is laughing.'}, { mark = 'vain', rep = { 'press', 8 }, brep = { 'press', -3 } } },
    { {'Отказаться','Decline'}, 0, {}, {'Репортёр написал про соседа.','The reporter wrote about your neighbour.'}, false, false, { mark = 'modest', rep = { 'press', -3 } } } } },
  { 'check', 'record', 'record:300 poor:150', {'Проверка','A check'}, {'Полицейский останавливает вас на улице: «Документы. Вы ведь у нас на учёте».','A policeman stops you in the street: "Papers. You are on our books, aren’t you?"'}, {
    { {'Спокойно объясниться','Explain calmly'}, { s = { 8, 5 }, sk = 'law', d = 5, dom = 'social', g = 'police' }, {}, {'Полицейский козырнул и пошёл дальше.','The policeman saluted and moved on.'}, { mood = -10 }, {'Ночь в участке «до выяснения».','A night in the cells "until it is cleared up".'}, { rep = { 'police', 2 }, brep = { 'police', -3 } } },
    { {'Сунуть монету','Slip him a coin'}, 0, { cash = -3 }, {'Полицейский ничего не видел.','The policeman saw nothing.'}, false, false, { pay = 1, mark = 'crook', rep = { 'crime', 2 } } } } },
  { 'loan', 'poor', 'poor:250 honest:150', {'Заём','A loan'}, {'Сосед видит, что вам туго: «Дам $15. Вернёте через два месяца — и разговора нет».','A neighbour sees you are hard up: "I will lend you $15. Pay it back in two months and that is that."'}, {
    { {'Взять и дать слово','Take it and give your word'}, 0, { cash = 15 }, {'Сосед записал срок карандашом на двери.','The neighbour pencilled the date on his door.'}, false, false, { fem = false, who = 'adult', mem = 'loan', prom = { 'money', 56, 15 } } },
    { {'Поблагодарить и отказаться','Thank him and refuse'}, 0, {}, {'«Как знаете. Предложение в силе».','"As you like. The offer stands."'}, false, false, { mark = 'modest' } } } },
  { 'wedding', '!homeless', 'married:150 charming:150 kind:150', {'Приглашение','An invitation'}, {'Старый приятель уезжает в другой город и зовёт на свадьбу через три месяца. «Приедешь? Без тебя не начну».','An old friend is moving to another town and asks you to his wedding in three months. "Will you come? I won\'t start without you."'}, {
    { {'Пообещать приехать','Promise to come'}, 0, { mood = 6 }, {'Он обнял вас и написал адрес на билете.','He hugged you and wrote the address on a ticket.'}, false, false, { fem = false, who = 'adult', mem = 'help', move = 1, prom = { 'visit', 84 } } },
    { {'Честно сказать, что не сможете','Say honestly you cannot'}, 0, { mood = -3 }, {'«Жаль. Пришли хоть открытку».','"A pity. Send a card at least."'}, false, false, { mark = 'honest', fem = false, who = 'adult', mem = 'help', move = 1 } } } },
})
-- the index by name is made when first wanted: the bank cannot be read while the code loads
local BY
local function ev(a)
  if not BY then BY = {}; for i = 1, RPG.LIST.n do BY[RPG.LIST:get(i)[1]] = i end end
  local i = a and BY[a.k]
  return i and RPG.LIST:get(i)
end
-- the post the hero holds: the kind of building
local function jobKind()
  local j = S.st.hero.job
  local k = j and S.Town.at(S.st.towns[j.town], j.plot)
  return k and k.id
end
local function grant(x, ok, person)
  if not x then return '' end
  local h, t = S.st.hero, Hero.town()
  -- the deed is the choice, whatever came of it; a failure may add its own
  local mk = ok and x.mark or x.bmark or x.mark
  if mk then Self.mark(mk) end
  -- a deed hidden with no witness is a secret too; a failure that everybody saw is no secret
  local sk = ok and x.sec and not x.secw and x.sec
  if not ok and x.sec and not x.bsec then sk = nil end
  if sk and S.Secret then S.Secret.add(sk, t.id) end
  local r = ok and x.rep or not ok and x.brep
  if r then for i = 1, #r, 2 do S.Rep.add(r[i], r[i + 1]) end end
  if ok and x.cnt then Check.cnt(x.cnt) end
  local who, mem = ok and x.who or not ok and x.bwho, ok and x.mem or not ok and x.bmem
  if who and mem and S.Memory then
    -- the words of a page may say whether it was a man or a woman
    local fem = x.fem; if not ok then fem = x.bfem end
    local p = person or S.Memory.meet(t, who == 'child' and 7 + S.rnd(8) or 18 + S.rnd(35), fem)
    if p then
      S.Memory.remember(p, mem)
      -- he leaves for another town of the country; a promise made to him; the secret he holds
      if x.move then for id, q in ipairs(S.st.towns) do if id ~= t.id and S.W.natOf(q) == S.W.natOf(t) then p.town, p.work, p.home = id, 0, 0; break end end end
      if ok and x.prom and S.Secret then S.Secret.promise(p, x.prom[1], x.prom[2], x.prom[3]) end
      if (ok and x.sec and x.secw or not ok and x.bsec) and S.Secret then S.Secret.add(ok and x.sec or x.bsec, t.id, p) end
      if not (mem == 'betray' or mem == 'wronged' or mem == 'witness') then p.rel = S.clamp(p.rel + 20, 0, 100) end
      return '\n' .. S.F(L('Вас запомнил{2} {1}.', '{1} will remember you.'), S.People.name(p), p.f and 'а' or '')
    end
  end
  return ''
end
-- the ways out of the page being looked at
local function options(a)
  local e = ev(a)
  if not e then return end
  local out = {}
  for i, o in ipairs(e[6]) do
    local c, x = o[2] ~= 0 and o[2] or nil, o[7] or {}
    local no
    if x.prom and #(S.st.hero.prom or {}) >= 6 then no = L('Сначала исполните другие обещания.', 'Keep your other promises first.') end
    if x.job and jobKind() ~= x.job then no = L('Нужна работа: пожарный.', 'You need to work as a fireman.') end
    local fee = x.pay and -o[3].cash * S.Story.RATE
    if fee and S.st.hero.cash < fee then no = S.F(L('Нужно {1}.', 'You need {1}.'), S.money(fee)) end
    out[i] = { function()
        local l = S.Story.sums(S.T(o[1]))
        return c and l .. ' · ' .. Check.word((Check.odds(c))) or l
      end,
      function(aa)
        local res, n, parts = 1, nil, nil
        if c then res, n, parts = Check.roll(c, 'rpg' .. a.k .. i) end
        local ok = res >= 0
        local fx, text = ok and o[3] or o[5] or o[3], ok and o[4] or o[6] or o[4]
        local f = {}
        for k, v in pairs(fx or {}) do f[k] = v end
        if res == 2 then f.fame = (f.fame or 0) + 3; f.mood = (f.mood or 0) + 5
        elseif res == 0 then f.health = (f.health or 0) - 4; f.energy = (f.energy or 0) - 8
        elseif res == -2 then f.health = (f.health or 0) - 6 end
        local person
        if ok and x.prom then
          if #(S.st.hero.prom or {}) >= 6 then return L('Слишком много обещаний.', 'Too many promises.') end
          person = S.Memory.meet(Hero.town(), 18 + S.rnd(35), x.fem)
          if not person then return L('Не удалось договориться. Вы ничего не обещали.', 'No agreement. You gave no promise.') end
        end
        local parts2 = Self.apply(f, { why = 'ill' })
        local s = S.Story.sums(S.T(text)) .. grant(x, ok, person)
        local w = Self.words(parts2)
        if w ~= '' then s = s .. '\n' .. w end
        if c then s = s .. '\n' .. Check.say(res, n, parts) end
        S.news({ '{1}.', '{1}.' }, S.st.hero.town, e[4])
        return s
      end, can = no and function() return no end or nil }
  end
  return out
end
Scene.def('rpg', setmetatable({
  t = function(a) local e = ev(a); return e and S.T(e[4]) or '' end,
  x = function(a) local e = ev(a); return e and S.Story.sums(S.T(e[5])) or '' end,
}, { __index = function(_, k)
  if k ~= 'o' then return end
  local q = S.st.scenes
  return options(q and q[1] and q[1].a)
end }))
-- the situations that fit this hero today, by weight; one every two or three months, never the same within eight years
function RPG.pick()
  local st = S.st
  st.rpg = st.rpg or { next = st.day + 20, seen = {} }
  local list, ws, sum, gap = {}, {}, 0, S.gap(2688)
  for i = 1, RPG.LIST.n do
    local e = RPG.LIST:get(i)
    local at = st.rpg.seen[e[1]]
    if not (at and st.day - at < gap) and Self.match(e[2]) then
      local w = Self.weight(e[3])
      if w > 0 then list[#list + 1] = e[1]; ws[#ws + 1] = w; sum = sum + w end
    end
  end
  if sum <= 0 then return end
  local r = S.rnd(sum)
  for i, w in ipairs(ws) do r = r - w; if r <= 0 then return list[i] end end
end
S.on('night', function()
  local st = S.st
  local h = st and st.hero
  if not h or h.dead or h.jail or h.army or h.health < 25 or Scene.waiting() > 0 then return end
  st.rpg = st.rpg or { next = st.day + 20, seen = {} }
  if st.day < st.rpg.next or st.day - h.day0 < 20 then return end
  st.rpg.next = st.day + 50 + S.rnd(50)
  local k = RPG.pick()
  if k and Scene.push('rpg', { k = k }) then st.rpg.seen[k] = st.day end
end)

-- ------------------------------------------------------------------ the page of the character
local LEAN = { {'honest',{'Честность','Honesty'},{'Лживость','Dishonesty'}}, {'kind',{'Доброта','Kindness'},{'Жестокость','Cruelty'}},
  {'brave',{'Смелость','Courage'},{'Трусость','Cowardice'}}, {'generous',{'Щедрость','Generosity'},{'Жадность','Greed'}},
  {'diligent',{'Трудолюбие','Diligence'},{'Лень','Idleness'}}, {'careful',{'Осторожность','Caution'},{'Безрассудство','Recklessness'}},
  {'loyal',{'Верность','Loyalty'},{'Ненадёжность','Unreliability'}}, {'modest',{'Скромность','Modesty'},{'Тщеславие','Vanity'}} }
local function q10(v) return (v + 4) * 10 end
scr.rpg = function()
  local h = S.st.hero
  local b = { { 'h', L('Персонаж', 'Character') }, { 's', L('Характеристики', 'Qualities') } }
  S.Mind.rows(b,h)
  b[#b+1]={'g',{L('Биография','Biography'),U.link('biography')},{L('Наставники','Mentors'),U.link('schoolmates')}}
  b[#b+1]={'b',L('Отдых и увлечения','Rest and hobbies'),U.link('leisure')}
  for i = 1, 6 do b[#b + 1] = { 'bar', S.T(Hero.STATS[i][1]), q10(Check.q(i)), Check.q(i) + 4 } end
  b[#b + 1] = { 's', L('Что выросло за жизнь', 'What life has grown') }
  for i = 7, 13 do b[#b + 1] = { 'bar', S.T(Check.SEC[i - 6]), q10(Check.q(i)), Check.q(i) + 4 } end
  b[#b + 1] = { 's', L('Черты характера', 'Character') }
  local any
  for _, l in ipairs(LEAN) do
    local v = Self.trail(l[1])
    if math.abs(v) >= 2 then
      any = true
      local name = S.T(v > 0 and l[2] or l[3])
      b[#b + 1] = { 'r', name, math.abs(v) >= 6 and L('черта', 'a trait') or L('склонность', 'a leaning') }
    end
  end
  if not any then b[#b + 1] = { 't', L('Характер ещё не сложился: всё решат поступки.', 'Your character has not formed yet: deeds will decide.') } end
  b[#b + 1] = { 'b', L('Особенности', 'Features'), U.link('perks') }
  b[#b + 1] = { 'b', L('Навыки', 'Skills'), U.link('skills') }
  b[#b + 1] = { 'b', L('Репутация в обществе', 'Standing in society'), U.link('rep') }
  b[#b + 1] = { 'b', L('Поступки', 'Deeds'), U.link('deeds') }
  return b
end
scr.perks = function()
  local h = S.st.hero
  local b = { { 'h', L('Особенности', 'Features') }, { 't', L('Особенности даёт прожитая жизнь. Дурные уходят, когда вы меняетесь.', 'Features come from the life you live. Bad ones go when you change.') } }
  local mine, rest = {}, {}
  for i = 1, S.Perks.LIST.n do
    local e = S.Perks.LIST:get(i)
    if h.perks and h.perks[e[1]] then mine[#mine + 1] = e else rest[#rest + 1] = e end
  end
  if #mine == 0 then b[#b + 1] = { 's', L('Пока ни одной.', 'None yet.') } end
  for _, e in ipairs(mine) do b[#b + 1] = { 'r', S.T(e[2]), e[7] and L('дурная', 'bad') or '' }; b[#b + 1] = { 's', S.T(e[4]) } end
  b[#b + 1] = { 's', L('Можно получить', 'Can be earned') }
  for _, e in ipairs(rest) do if not e[7] then b[#b + 1] = { 't', S.T(e[2]) .. ': ' .. S.T(e[3]) .. '.' } end end
  return b
end
scr.skills = function()
  local b = { { 'h', L('Навыки', 'Skills') }, { 't', L('Навыки растут на работе, в трудных делах, по книгам и у наставника. Одно и то же простое дело до мастерства не доведёт.', 'Skills grow at work, in hard deeds, from books and from a teacher. Doing the same easy thing will not make you a master.') } }
  local any
  for _, s in ipairs(Check.SK) do
    local v = Check.sk(s[1])
    if v > 0 then any = true; b[#b + 1] = { 'bar', S.T(s[2]), v }; b[#b + 1] = { 's', Check.level(v) } end
  end
  if not any then b[#b + 1] = { 's', L('Пока вы ничему особенному не научились.', 'You have not learnt anything in particular yet.') } end
  return b
end
scr.rep = function()
  local b = { { 'h', L('Репутация', 'Standing') }, { 't', L('Что о вас думают разные круги. Слух о поступке доходит не сразу.', 'What the circles of society think of you. Word of a deed takes time to arrive.') } }
  for _, g in ipairs(S.Rep.G) do
    b[#b + 1] = { 'r', S.T(S.Rep.NAME[g]), S.Rep.word(S.Rep.get(g)) }
    b[#b + 1] = { 's', S.T(S.Rep.GIVES[g]) }
  end
  return b
end
