-- The hero's body and mind, carried over from the old game (src/25_body, 52_care, 57_habit, 62_temper, 04_hero_health,
-- the study and clinic parts of 09_edu_law) onto the rules of this world: crafts, illnesses that stay, injuries, sudden
-- pages where a minute decides, old age, "put yourself right", character that grows out of what was lived, habits that
-- settle familiar pages by themselves, courses of study and the page "where to get treated".
-- The content lies in the data section (S.data) and one function reads what an answer does: see run() and fx().
-- State: h.ail, h.inj, h.exam, h.bd (clocks), h.tm (character), h.crafts, h.course, h.bond; S.st.habit (kept for the heirs).
local S = Sim
local L, K, W, Town, Hero, A, U, Scene = S.L, S.K, S.W, S.Town, S.Hero, S.A, S.U, S.Scene
local scr, clamp, rnd, T, F = U.screens, S.clamp, S.rnd, S.T, S.F
local RATE = S.Story and S.Story.RATE or 40
local B = {}
S.Body = B
local function hero() return S.st.hero end

-- ================================================================ content
-- Pages: t title, x text, o answers { label, what it does, what is said, die = { chance, cause, the last line },
-- alt = { chance, another outcome, another line }, need = a place that must stand here, soft = pays what there is }
local PAGES = S.data({
  b_side = { t = {'Колет справа', 'A stitch in the side'}, x = {'Ночью проснулись: справа внизу живота будто гвоздь. К утру гвоздь стал больше.', 'You woke at night: low on the right it feels like a nail. By morning the nail is bigger.'}, o = {
    { soft = true, {'В больницу, сейчас же · $30', 'To hospital at once · $30'}, { cash = -30, who = 'gov', health = -6, mood = -6, energy = -40, cut = 'appendix' }, {'Аппендицит. Хирург показал его в банке и предложил забрать.', 'Appendicitis. The surgeon showed it in a jar and offered it to you.'}, soft = true,
      die = { 'side', 'side', {'До операции не хватило часа.', 'The operation was an hour too late.'} }, alt = { 'noclinic', false, {'Больницы рядом нет, резал фельдшер на кухонном столе. Повезло.', 'With no hospital near, a medic cut on a kitchen table. You were lucky.'} } },
    { {'Грелка и терпение', 'A hot-water bottle and patience'}, { health = -20, mood = -8 }, {'Отпустило. Врачи потом назвали это чудом и попросили больше так не делать.', 'It let go. Doctors later called it a miracle and asked you not to repeat it.'},
      die = { 20, 'side', {'Грелку на аппендицит не кладут. Это знают все, кто пробовал, кроме тех, кто пробовал.', 'A hot-water bottle is no cure for appendicitis. Everybody who tried it knows, except those who tried.'} } } } },
  b_heart = { t = {'Тяжесть в груди', 'A weight on the chest'}, x = {'На лестнице вдруг стало нечем дышать. Левая рука чужая, перила уходят вниз.', 'On the stairs there is suddenly no air. Your left arm is not yours, the rail is sinking.'}, o = {
    { soft = true, {'Сесть и звать на помощь · $20', 'Sit down and call for help · $20'}, { cash = -20, who = 'gov', health = -18, mood = -5, ail = 'heart' }, {'Откачали. Сердце теперь надо беречь и лечить.', 'They brought you round. The heart now needs care and treatment.'}, soft = true,
      die = { 'heart', 'heart', {'Помощь бежала по лестнице. Не добежала один этаж.', 'Help was running up the stairs. One floor short.'} } },
    { {'Дойти до квартиры', 'Walk on to your room'}, { health = -25, ail = 'heart' }, {'Дошли и легли. Утром всё было серым, но было.', 'You got there and lay down. In the morning everything was grey, but it was there.'},
      die = { 28, 'heart', {'Ключ нашли в замке, уже повёрнутый.', 'They found the key in the lock, already turned.'} } } } },
  b_gas = { t = {'Странный запах', 'A strange smell'}, x = {'В кухне пахнет то ли газом, то ли соседским супом. Темно, под рукой спички.', 'The kitchen smells of gas, or of the neighbour\'s soup. It is dark, the matches are at hand.'}, o = {
    { {'Посветить спичкой', 'Strike a match'}, { hurt = 'burn', mood = -8 }, {'Это был не совсем суп. Бровей пока нет.', 'It was not quite soup. No eyebrows for now.'}, die = { 'gas', 'fire', {'Это был не суп.', 'It was not the soup.'} } },
    { {'Открыть окно и выйти', 'Open the window and leave'}, { mood = -3, fame = 2 }, {'Оказалось, суп. Сосед обиделся, но лучше так.', 'It was soup. The neighbour took offence, but better so.'} } } },
  b_river = { t = {'Крик с реки', 'A cry from the river'}, x = {'Мальчишка провалился под лодочный мостик. Народ стоит и советует. Вода холодная.', 'A boy has fallen through the jetty. People stand about and advise. The water is cold.'}, o = {
    { {'Прыгнуть', 'Jump in'}, { fame = 15, mood = 14, energy = -25, health = -5 }, {'Мать мальчишки неделю носила вам пироги.', 'For a week the boy\'s mother brought you pies.'},
      die = { 'river', 'river', {'Мальчишку вы вытолкнули на мостки. Сами не выбрались. Его назовут потом вашим именем, вернее, его сына.', 'You pushed the boy onto the jetty but did not get out. Later his son was given your name.'} } },
    { {'Кинуть верёвку', 'Throw a rope'}, { fame = 5, mood = 5, energy = -8 }, {'Верёвка долетела с третьего раза. Хватило.', 'The rope reached him at the third throw. It was enough.'} },
    { {'Позвать взрослых', 'Call for grown-ups'}, { fame = -3, mood = -8 }, {'Вы и есть взрослый. Вытащил рыбак.', 'You are the grown-up. A fisherman pulled him out.'} } } },
  b_mush = { t = {'Белый, крепкий', 'White and firm'}, x = {'Сосед принёс корзину грибов. Один подозрительно красивый. «Я такие всю жизнь ем», сказал сосед, которому двадцать.', 'A neighbour brought a basket of mushrooms. One is suspiciously pretty. "I have eaten these all my life," says the neighbour, aged twenty.'}, o = {
    { {'Пожарить всё', 'Fry them all'}, { food = 30, mood = 8 }, {'С картошкой вышло замечательно. Почти со всей.', 'With potatoes it was splendid. Nearly all of it.'},
      die = { 5, 'food', {'Соседа откачали: ему красивый гриб не достался.', 'The neighbour was saved: the pretty one was not his.'} }, alt = { 33, { ill = 2, food = -20 } } },
    { {'Красивый выбросить', 'Throw the pretty one away'}, { food = 22, mood = 5 }, {'Сосед уважительно покрутил пальцем у виска.', 'The neighbour respectfully tapped his temple.'} } } },
  b_dog = { t = {'Чужая собака', 'A strange dog'}, x = {'Собака с пеной на морде укусила вас за ногу и ушла по делам. Рана маленькая.', 'A dog with foam on its muzzle bit your leg and went about its business. The wound is small.'}, o = {
    { soft = true, {'Уколы в живот · $15', 'The injections · $15'}, { cash = -15, who = 'gov', energy = -10, mood = -5 }, {'Сорок уколов. Собаку вы теперь узнаёте издалека и первым переходите улицу.', 'Forty injections. Now you spot that dog from afar and cross the road first.'} },
    { {'Промыть и забыть', 'Wash it and forget'}, { hurt = 'cut' }, {'Собака просто ела мыло. Бывает.', 'The dog had simply been eating soap. It happens.'},
      die = { 5, 'rabies', {'Через месяц вы испугались стакана воды. Было поздно.', 'A month later a glass of water frightened you. It was too late.'} } } } },
  b_roof = { t = {'Крыша течёт', 'The roof leaks'}, x = {'Капает ровно на подушку. Лестница есть, дождь ещё идёт, мастер придёт в четверг.', 'It drips right on the pillow. There is a ladder, the rain goes on, the roofer comes on Thursday.'}, o = {
    { {'Залезть самому', 'Climb up yourself'}, { mood = 10, energy = -15 }, {'Крыша больше не течёт.', 'The roof leaks no more.'}, alt = { 'slip', { hurt = 'leg' }, {'Крышу вы починили. Спускались быстрее, чем хотели.', 'You fixed the roof. You came down faster than you meant to.'} },
      die = { 'roof', 'fall', {'Крышу вы починили. Спуск вышел короче подъёма.', 'You fixed the roof. The way down was shorter than the way up.'} } },
    { {'Подставить таз', 'Put a basin under it'}, { mood = -3 }, {'К утру таз сыграл две симфонии.', 'By morning the basin had played two symphonies.'} } } },
  b_bone = { t = {'Рыбная кость', 'A fish bone'}, x = {'Обед, щука, и вдруг ни вдохнуть, ни сказать. Соседи по столу продолжают спорить о погоде.', 'Lunch, pike, and suddenly no breath and no words. The others go on arguing about the weather.'}, o = {
    { {'Стучать по столу', 'Bang on the table'}, { health = -5, mood = -6 }, {'Повар обнял вас сзади так, что кость улетела в графин.', 'The cook hugged you from behind so hard that the bone flew into the jug.'} },
    { {'Заесть хлебом', 'Swallow some bread'}, { health = -9, food = 5 }, {'Прошло. Щуку вы с тех пор не уважаете.', 'It went down. You have had no respect for pike since.'},
      die = { 3, 'bone', {'Хлеб кости не помог, вам тоже.', 'The bread helped neither the bone nor you.'} } } } },
  care_4 = { t = {'Нервы на пределе', 'Nerves at the limit'}, x = {'Чайник свистнул, и вы подпрыгнули. Ложка звенит о стакан сама. Пора что-то делать, пока не сделалось само.', 'The kettle whistled and you jumped. The spoon rattles in the glass by itself. Something must be done before it does itself.'}, o = {
    { {'В бар, к людям · $4', 'To the bar, among people · $4'}, { cash = -4, mood = 22, food = 8 }, {'Третий тост был за тишину. Его кричали.', 'The third toast was to silence. It was shouted.'}, need = 'drink' },
    { {'Баня и веник · $3', 'The bath house · $3'}, { cash = -3, mood = 18, energy = 4 }, {'Вы вышли красный, лёгкий и никому ничего не должный.', 'You came out red, light and owing nothing to anyone.'}, need = 'wash' },
    { {'Махнуть рукой', 'Shrug it off'}, { mood = -8 }, {'Вечером вы накричали на вешалку. Вешалка промолчала, соседи нет.', 'In the evening you shouted at the coat stand. It kept silent, the neighbours did not.'}, alt = { 67, {}, {'Само не прошло, но и хуже не стало.', 'It did not go away, but it did not get worse.'} } },
    { {'Показать все способы', 'Show every way'}, { open = 4 }, {'Вы достали листок и выписали, что помогает.', 'You took a sheet and wrote down what helps.'} } } },
  care_3 = { t = {'Живот напоминает о себе', 'The stomach speaks up'}, x = {'Вы поймали себя на том, что читаете меню в чужом окне. Вслух. С выражением.', 'You caught yourself reading the menu in somebody\'s window. Aloud. With feeling.'}, o = {
    { {'Столовая · $2', 'The canteen · $2'}, { cash = -2, food = 45, mood = 5 }, {'Щи, каша, компот. Жизнь вернулась на место.', 'Soup, porridge, stewed fruit. Life is back in its place.'}, need = 'meal' },
    { {'Зайти к знакомым «на минутку»', 'Drop in on friends "for a minute"'}, { food = 26, mood = -3 }, {'Минутка заняла три тарелки.', 'The minute took three plates.'} },
    { {'Затянуть ремень', 'Tighten the belt'}, { health = -3 }, {'В глазах потемнело прямо на лестнице. Посидели, отпустило.', 'It went dark before your eyes right on the stairs. You sat for a while and it passed.'}, alt = { 67, {}, {'Само не прошло, но и хуже не стало.', 'It did not go away, but it did not get worse.'} } },
    { {'Показать все способы', 'Show every way'}, { open = 3 }, {'Вы достали листок и выписали, что помогает.', 'You took a sheet and wrote down what helps.'} } } },
  care_2 = { t = {'Сил не осталось', 'No strength left'}, x = {'Вы сели завязать шнурок и поняли, что прошло двадцать минут. Шнурок не завязан.', 'You sat down to tie a shoelace and found that twenty minutes had passed. The lace is not tied.'}, o = {
    { {'Отпроситься и выспаться', 'Ask for leave and sleep'}, { energy = 34, mood = 6 }, {'Спали так, что соседи стучали проверить.', 'You slept so hard that the neighbours knocked to check.'} },
    { {'Кофе, ещё кофе · $1', 'Coffee, more coffee · $1'}, { cash = -1, energy = 14, mood = -8 }, {'Руки дрожат, зато быстро.', 'The hands shake, but quickly.'} },
    { {'Терпеть', 'Bear it'}, { health = -3 }, {'В глазах потемнело прямо на лестнице. Посидели, отпустило.', 'It went dark before your eyes right on the stairs. You sat for a while and it passed.'}, alt = { 67, {}, {'Само не прошло, но и хуже не стало.', 'It did not go away, but it did not get worse.'} } },
    { {'Показать все способы', 'Show every way'}, { open = 2 }, {'Вы достали листок и выписали, что помогает.', 'You took a sheet and wrote down what helps.'} } } },
  care_1 = { t = {'Здоровье сдаёт', 'Health is failing'}, x = {'На второй ступеньке вы остановились полюбоваться видом. Вида на лестнице нет.', 'On the second step you stopped to admire the view. There is no view on the stairs.'}, o = {
    { {'Доктор на дом · $8', 'A doctor at home · $8'}, { cash = -8, who = 'gov', health = 12 }, {'Доктор послушал, вздохнул и прописал то, что вы и так знали.', 'The doctor listened, sighed and prescribed what you knew already.'}, need = 'heal1' },
    { {'Два дня в постели с бульоном', 'Two days in bed with broth'}, { health = 7, energy = 12, mood = -3 }, {'Бульон принесла соседка. Он лечит и от одиночества.', 'A neighbour brought the broth. It cures loneliness too.'} },
    { {'Само пройдёт', 'It will pass'}, { health = -4 }, {'К вечеру стало хуже. Организм ведёт записи.', 'By evening it was worse. The body keeps a record.'}, alt = { 67, {}, {'Само не прошло, но и хуже не стало.', 'It did not go away, but it did not get worse.'} } },
    { {'Показать все способы', 'Show every way'}, { open = 1 }, {'Вы достали листок и выписали, что помогает.', 'You took a sheet and wrote down what helps.'} } } },
  -- how one notices a trait: the two answers are the same on every such page
  te_o = { o = {
    { {'Да, это я', 'Yes, that is me'}, { trait = 1, mood = 3 }, {'Так тому и быть. С собой не поспоришь, можно только поторговаться.', 'So be it. There is no arguing with oneself, only haggling.'} },
    { {'Бороться с собой', 'Fight it'}, { trait = 1, mood = -5 }, {'Вы боролись честно. Победил тот, кого вы знаете дольше.', 'You fought fairly. The one you have known longest won.'},
      alt = { 'wits', { shun = 1, mood = -5 }, {'Месяц вы следили за собой, как сыщик. Привычка обиделась и ушла.', 'For a month you watched yourself like a detective. The habit took offence and left.'} } } } },
  te_thrift = { t = {'Верёвочка', 'A bit of string'}, x = {'Вы нашли в комоде коробку с надписью «Верёвочки, ни на что не годные». Почерк ваш. Верёвочки рассортированы.', 'In the chest of drawers you found a box marked "Bits of string, no use for anything". The hand is yours. The bits are sorted.'} },
  te_brave = { t = {'Гроза', 'A thunderstorm'}, x = {'Молния ударила в дерево рядом. Все легли. Вы стояли и дожёвывали яблоко. Теперь на вас смотрят странно, яблоко тоже кончилось.', 'Lightning struck a tree close by. Everybody lay down. You stood there finishing an apple. Now people look at you oddly, and the apple is gone too.'} },
  te_kind = { t = {'Семь котов', 'Seven cats'}, x = {'Вы заметили, что кормите семь котов, двух соседей и почтальона. Почтальон приходит даже без писем.', 'You noticed that you are feeding seven cats, two neighbours and the postman. The postman comes even without letters.'} },
  te_hard = { t = {'Сухие глаза', 'Dry eyes'}, x = {'На похоронах плакали все, даже лошадь. Вы считали доски в заборе. Досок было сорок одна.', 'At the funeral everybody wept, even the horse. You counted the boards in the fence. There were forty-one.'} },
  te_jail = { t = {'Ложка в рукаве', 'A spoon up the sleeve'}, x = {'В ресторане официант нашёл у вас в рукаве ложку. Вы спрятали её сами, по привычке, ещё до супа.', 'In a restaurant the waiter found a spoon up your sleeve. You had hidden it yourself, out of habit, before the soup.'} },
  te_road = { t = {'Чемодан', 'The suitcase'}, x = {'Вы живёте здесь давно, а чемодан всё стоит собранный. Внутри носки, карта и сухарь для непредвиденного случая.', 'You have lived here a long time, and the suitcase is still packed. Socks, a map and a rusk, in case of the unforeseen.'} },
  te_wary = { t = {'Три замка', 'Three locks'}, x = {'Вы поставили третий замок и теперь сами попадаете домой с пятого раза. Вор ушёл бы раньше.', 'You fitted a third lock and now get into your own home at the fifth try. A burglar would have left by then.'} },
  te_merry = { t = {'Смех в очереди', 'Laughter in the queue'}, x = {'Вы рассмешили очередь в управе так, что начальник вышел посмотреть. Потом рассказали ему тоже. Бумагу подписали на полу.', 'You made the queue at the council laugh so hard that the head came out to look. Then you told it to him too. The paper was signed on the floor.'} },
  te_grump = { t = {'Раньше было лучше', 'It used to be better'}, x = {'Вы сказали «раньше снег был белее» и поняли, что говорите это снегу.', 'You said "snow used to be whiter" and realised that you were saying it to the snow.'} },
  te_hands = { t = {'Чужой утюг', 'Somebody\'s iron'}, x = {'В гостях вы починили хозяйский утюг, часы и сына: у него застревала пуговица. За стол сели в полночь.', 'While visiting you mended the host\'s iron, the clock and the son, who had a stuck button. Dinner began at midnight.'} },
  te_work = { t = {'Воскресенье', 'Sunday'}, x = {'В воскресенье вы пришли на работу. Было закрыто. Вы подмели снаружи.', 'You came to work on Sunday. It was closed. You swept the outside.'} },
  te_lone = { t = {'Вторая чашка', 'The second cup'}, x = {'Вы купили новую чашку и заметили, что вторая вам не нужна. Со шкафом вы уже на «ты».', 'You bought a new cup and noticed that you do not need a second one. You and the wardrobe are on first-name terms.'} },
  te_light = { t = {'Чужие часы', 'Somebody\'s watch'}, x = {'Вы пожали руку знакомому и пошли домой. Дома на столе тикали его часы. Вы этого не помните.', 'You shook hands with an acquaintance and went home. At home his watch was ticking on the table. You do not remember doing it.'} },
  te_ill = { t = {'Справочник', 'The medical guide'}, x = {'Вы прочли медицинский справочник и нашли у себя всё, кроме родов. Врач попросил книгу вернуть.', 'You read a medical guide and found you had everything but childbirth. The doctor asked for the book back.'} },
  te_star = { t = {'Автограф', 'An autograph'}, x = {'Вы подписали чек в лавке, и лавочник повесил его в рамку. Деньги просит отдельно.', 'You signed a bill in a shop, and the shopkeeper framed it. He wants the money separately.'} },
  te_risk = { t = {'Монета', 'A coin'}, x = {'Вы бросили монету, чтобы решить, бросать ли монету. Она упала на ребро, и вам это понравилось.', 'You tossed a coin to decide whether to toss a coin. It landed on its edge, and you liked that.'} },
  -- the character makes itself felt
  te_urge = { t = {'Карман раскрылся сам', 'The pocket opened by itself'}, x = {'Из лавки вы вышли с чужим серебряным свистком. Рука говорит, что это не она.', 'You left the shop with somebody\'s silver whistle. Your hand says it was not her.'}, o = {
    { {'Вернуть и свистнуть на прощание', 'Return it and whistle goodbye'}, { fame = 3, mood = 5 }, {'Лавочник растрогался и подарил вам свисток. Теперь он честно ваш.', 'The shopkeeper was touched and gave you the whistle. Now it is honestly yours.'} },
    { {'Продать', 'Sell it'}, { gain = { 12, 20 } }, {'Свисток ушёл за {g}.', 'The whistle went for {g}.'}, alt = { 25, { cash = -30, who = 'gov', fame = -3 }, {'Покупатель свистнул. Пришла полиция: свисток был её. Штраф $30.', 'The buyer blew it. The police came: it was theirs. A fine of $30.'} } } } },
  te_idle = { t = {'Тихая среда', 'A quiet Wednesday'}, x = {'Третий месяц ничего не происходит. Кровь стоит. На углу играют в напёрстки, и вы уже видели, где шарик.', 'Nothing has happened for three months. Your blood stands still. On the corner they play the shell game, and you have already seen where the pea is.'}, o = {
    { {'Поставить {m}', 'Bet {m}'}, { bet = 1, mood = 6 }, {'Шарика не было нигде. Это тоже по-своему красиво.', 'The pea was nowhere at all. That too is beautiful in its way.'}, alt = { 'luck', { bet = 3, mood = 6 }, {'Шарик был там. Игрок тоже удивился. Ваши {g}.', 'The pea was there. The man was surprised too. You take {g}.'} } },
    { {'Пройти мимо, сжав кулаки', 'Walk past with clenched fists'}, { mood = -6 }, {'Вы прошли. Трижды, туда и обратно.', 'You walked past. Three times, to and fro.'} } } },
})
-- Illnesses that stay: n name, s what it is like, d deaths of a thousand a week at the last stage, p the price in old
-- dollars, op an operation (a hospital, not a clinic), c what the treatment is called. Injuries: n, w weeks, g how grave.
local DATA = S.data({
  heart = { n = {'Больное сердце', 'A weak heart'}, s = {'одышка, давит в груди', 'short breath, a heavy chest'}, d = 12, p = 25, c = {'капли и режим', 'drops and rest'} },
  tb = { n = {'Туберкулёз', 'Tuberculosis'}, s = {'кашель, жар по вечерам', 'a cough, fever in the evenings'}, d = 20, p = 40, c = {'лечение лёгких', 'treatment of the lungs'} },
  ulcer = { n = {'Язва желудка', 'A stomach ulcer'}, s = {'боль натощак', 'pain on an empty stomach'}, d = 16, p = 45, op = true, c = {'операция', 'an operation'} },
  tumor = { n = {'Опухоль', 'A tumour'}, s = {'худеете без причины', 'losing weight for no reason'}, d = 40, p = 80, op = true, c = {'операция', 'an operation'} },
  sugar = { n = {'Диабет', 'Diabetes'}, s = {'жажда и слабость', 'thirst and weakness'}, d = 26, p = 22, c = {'уколы и диета', 'injections and a diet'} },
  back = { n = {'Больная спина', 'A bad back'}, s = {'утром не разогнуться', 'hard to straighten up in the morning'}, d = 0, p = 15, c = {'массаж и грязи', 'massage and mud baths'} },
  leg = { n = {'Сломанная нога', 'A broken leg'}, w = 7, g = 2 }, arm = { n = {'Сломанная рука', 'A broken arm'}, w = 6, g = 2 },
  head = { n = {'Сотрясение', 'Concussion'}, w = 2, g = 2 }, burn = { n = {'Ожог', 'A burn'}, w = 3, g = 1 },
  cut = { n = {'Глубокая рана', 'A deep wound'}, w = 3, g = 1 }, ribs = { n = {'Сломанные рёбра', 'Broken ribs'}, w = 4, g = 1 },
  stage = { {'начало', 'early'}, {'средняя', 'middle'}, {'тяжёлая', 'severe'} },
  -- lasting injuries: the name, the trait it leaves, the qualities it takes a point from
  maim = { arm = { {'Нет руки', 'A lost arm'}, 'arm', 1, 3 }, leg = { {'Нет ноги', 'A lost leg'}, 'lame', 3, 2 }, eye = { {'Нет глаза', 'A lost eye'}, 'eye', 6 }, lame = { {'Хромота', 'A limp'}, 'lame', 3 } },
  cause = { side = {'аппендицит', 'appendicitis'}, heart = {'сердце', 'the heart'}, fire = {'взрыв газа', 'a gas explosion'}, river = {'утонул, спасая ребёнка', 'drowned saving a child'},
    food = {'отравление грибами', 'mushroom poisoning'}, rabies = {'бешенство', 'rabies'}, fall = {'падение с крыши', 'a fall from the roof'}, bone = {'рыбная кость', 'a fish bone'},
    crash = {'авария в дороге', 'a crash on the road'}, luck = {'несчастный случай', 'an accident'}, tb = {'туберкулёз', 'tuberculosis'}, ulcer = {'язва желудка', 'a stomach ulcer'},
    tumor = {'опухоль', 'a tumour'}, sugar = {'диабет', 'diabetes'}, table = {'операция', 'an operation'} },
  luck = { {'Молния ударила в дерево. Под деревом были вы.', 'Lightning struck a tree. You were under it.'}, {'С крыши упал сосулькой кусок льда. Март.', 'A piece of ice fell off a roof. March.'},
    {'Утюг, халат, провод. Соседи потом проверили свои.', 'An iron, a gown, a wire. The neighbours checked theirs afterwards.'}, {'Печь закрыли слишком рано, угар пришёл во сне.', 'The stove was shut too early, the fumes came in your sleep.'} },
  names = { {'здоровье', 'health'}, {'силы', 'strength'}, {'сытость', 'food'}, {'настроение', 'spirits'}, {'имя в городе', 'your name in town'} },
  risk = { {'малый', 'small'}, {'заметный', 'noticeable'}, {'большой', 'great'}, {'очень большой', 'very great'}, age = {'возраст', 'age'}, work = {'опасная работа', 'dangerous work'},
    weak = {'слабое здоровье', 'poor health'}, ill = {'тяжёлая болезнь', 'a serious illness'}, hunger = {'голод', 'hunger'}, street = {'ночёвки на улице', 'nights in the open'}, chance = {'случай', 'chance'} },
  odds = { {'почти наверняка', 'almost certainly'}, {'скорее да, чем нет', 'more likely than not'}, {'как повезёт', 'a matter of luck'}, {'редко', 'seldom'}, {'нет', 'no'} },
  -- the gauge, when it is low, why it is so
  care = { { {'Здоровье', 'Health'}, {'Здоровье тратят болезни, голод, травмы и ночи на улице. Растёт оно медленно: сон, еда, врач.', 'Health is spent by illness, hunger, injuries and nights outdoors. It grows slowly: sleep, food, a doctor.'} },
    { {'Бодрость', 'Energy'}, {'Бодрость возвращает сон: дома полностью, у знакомых почти, на улице едва наполовину. Смена отнимает около половины.', 'Energy comes back with sleep: all of it at home, nearly all at a friend\'s, hardly half in the street. A shift takes about a half.'} },
    { {'Сытость', 'Food'}, {'Сытость тратится каждый день. Меньше 30: легче заболеть. Ноль это голод, и здоровье уходит.', 'Food is used up every day. Below 30 illness comes easier. Zero is hunger, and health goes.'} },
    { {'Нервы', 'Nerves'}, {'Нервы видны по настроению: чем оно ниже, тем хуже. Когда оно на дне, ремесло не растёт и уходит здоровье. Его съедают смены, грязь, голод и одиночество, возвращают люди, баня, прогулка и добрый ужин.', 'The nerves show in the spirits: the lower, the worse. At the bottom the craft stops growing and health goes. Shifts, dirt, hunger and loneliness eat them; people, a bath, a walk and a good dinner bring them back.'} } },
  course = { {'Вечерняя школа (аттестат)', 'Evening school (certificate)'}, {'Ремесленное училище / Колледж', 'Trade & technical college'}, {'Государственный Университет (ВУЗ)', 'State University degree'},
    {'Заочный техникум (по почте)', 'Correspondence college'}, {'Дистанционный ВУЗ (Интернет)', 'Online university'} },
  rank = { {'Ученик', 'Apprentice'}, {'Подмастерье', 'Journeyman'}, {'Мастер', 'Master'}, {'Знаток', 'Senior Master'}, {'Виртуоз', 'Grandmaster'} },
  craft = { {'Кожевник', 'Leatherworker'}, {'Ткач и портной', 'Weaver & Tailor'}, {'Слесарь-металлист', 'Metalworker'}, {'Столяр-плотник', 'Carpenter'}, {'Гончар-стекольщик', 'Potter & Glazier'},
    {'Механик-сборщик', 'Mechanic'}, {'Часовщик-ювелир', 'Watchmaker'}, {'Земледелец', 'Farmer'}, {'Торговец', 'Merchant'}, {'Городской мастер', 'Public Worker'},
    {'Учёт и финансы', 'Accounting & Finance'}, {'Лечебное дело', 'Medicine'}, {'Наука и школа', 'Teaching & Science'}, {'Право и закон', 'Law & Justice'}, {'Журналистика', 'Journalism'}, {'Госслужба и политика', 'Politics & Governance'},
    {'Электрик и связист', 'Electrician & Telecom'}, {'Сантехник', 'Plumber'}, {'Водитель', 'Driver'}, {'Повар и пекарь', 'Cook & Baker'}, {'Строитель', 'Builder'}, {'Программист', 'Programmer'}, {'Фото и кино', 'Photo & Film'},
    {'Военное дело', 'Soldiering'}, {'Музыка и сцена', 'Music and stage'}, {'Море и недра', 'Sea and earth'} },
})
-- The traits: n name, d what it gives, p points to chances (talk scare caught fight run sneak prey), w every week,
-- op the opposite one, need what must have been lived and how much of it
local KIND = S.data({
  thrift = { n = {'Бережливость', 'Thrift'}, d = {'еды хватает дольше, но щедрым вас не назовут: уговоры -3', 'food lasts longer, but nobody calls you generous: persuading -3'}, p = { talk = -3 }, need = { 'poor', 60 } },
  brave = { n = {'Бесстрашие', 'Fearlessness'}, d = {'драка +8, угрозы +5, бегство -5: вы бежите слишком поздно', 'fights +8, threats +5, flight -5: you always start running too late'}, p = { fight = 8, scare = 5, run = -5 }, need = { 'hurt', 4 } },
  kind = { n = {'Доброе сердце', 'A kind heart'}, d = {'уговоры +8, угрозы -8, нападают чаще', 'persuading +8, threats -8, you are attacked more often'}, p = { talk = 8, scare = -8, prey = 15 }, op = 'hard', need = { 'good', 8 } },
  hard = { n = {'Чёрствость', 'A hard heart'}, d = {'угрозы +8, уговоры -6, нервы крепче', 'threats +8, persuading -6, stronger nerves'}, p = { scare = 8, talk = -6 }, w = { mood = 2 }, op = 'kind', need = { 'bad', 8 } },
  jail = { n = {'Тюремная закалка', 'Prison temper'}, d = {'драка +6, угрозы +6, ловят реже, уговоры -5', 'fights +6, threats +6, caught less often, persuading -5'}, p = { fight = 6, scare = 6, caught = -4, talk = -5 }, need = { 'cell', 40 } },
  road = { n = {'Дорожная пыль', 'Dust of the road'}, d = {'бегство +6, уговоры +3, но на одном месте тоскливо', 'flight +6, persuading +3, but staying put is dreary'}, p = { run = 6, talk = 3 }, need = { 'towns', 10 } },
  wary = { n = {'Недоверие', 'Distrust'}, d = {'нападают и крадут реже, уговоры -5', 'attacked and robbed less often, persuading -5'}, p = { prey = -25, caught = -3, talk = -5 }, need = { 'robbed', 3 } },
  merry = { n = {'Весёлый нрав', 'A merry temper'}, d = {'уговоры +6, настроение растёт само, угрозы -5: вам не верят', 'persuading +6, the mood rises by itself, threats -5: nobody believes you'}, p = { talk = 6, scare = -5 }, w = { mood = 2 }, op = 'grump', need = { 'glad', 110 } },
  grump = { n = {'Ворчливость', 'Grumpiness'}, d = {'угрозы +5, уговоры -4, ворчание лечит нервы', 'threats +5, persuading -4, grumbling heals the nerves'}, p = { scare = 5, talk = -4 }, w = { mood = 2 }, op = 'merry', need = { 'sad', 60 } },
  hands = { n = {'Золотые руки', 'Golden hands'}, d = {'соседи несут чинить: немного денег каждую неделю, но и отдыха меньше', 'the neighbours bring things to mend: a little money every week, and a little less rest'}, p = {}, w = { energy = -2 }, need = { 'craft', 75 } },
  work = { n = {'Трудоголизм', 'Workaholism'}, d = {'добавка к жалованью за усердие, бодрость и настроение уходят', 'a bonus for zeal on top of the pay; energy and mood drain away'}, p = {}, w = { energy = -2, mood = -1 }, need = { 'toil', 130 } },
  lone = { n = {'Привычка к одиночеству', 'Used to being alone'}, d = {'скрытность +6, нервы крепче, уговоры -4', 'stealth +6, stronger nerves, persuading -4'}, p = { sneak = 6, talk = -4 }, w = { mood = 2 }, need = { 'alone', 170 } },
  light = { n = {'Лёгкая рука', 'Light fingers'}, d = {'скрытность +6, ловят реже, но вещи сами прыгают в карман', 'stealth +6, caught less often, but things jump into your pocket by themselves'}, p = { sneak = 6, caught = -5 }, need = { 'jobs', 10 } },
  ill = { n = {'Мнительность', 'Hypochondria'}, d = {'здоровье бережёте, нервы нет', 'you take care of your health, not of your nerves'}, p = {}, w = { health = 1, mood = -1 }, need = { 'sick', 14 } },
  star = { n = {'Привычка к славе', 'Used to fame'}, d = {'уговоры +7, скрытность -6: вас везде узнают', 'persuading +7, stealth -6: you are recognised everywhere'}, p = { talk = 7, sneak = -6, caught = 4 }, need = { 'fame', 50 } },
  risk = { n = {'Азарт', 'A taste for risk'}, d = {'драка +3, бегство +3, спокойная жизнь злит', 'fights +3, flight +3, a quiet life is annoying'}, p = { fight = 3, run = 3, prey = 8 }, need = { 'swing', 7 } },
})
local AILS = { 'heart', 'tb', 'ulcer', 'tumor', 'sugar', 'back' }
local TRAITS = { 'thrift', 'brave', 'kind', 'hard', 'jail', 'road', 'wary', 'merry', 'grump', 'hands', 'work', 'lone', 'light', 'ill', 'star', 'risk' }
-- the craft of every kind of building; anything else is the work of a town hand
local TRADES = ' farm=8 fishery=26 sawmill=4 mine=26 workshop=3 factory=6 plant=6 market=9 shop=9 store=9 tavern=20 cafe=20 restaurant=20 bank=11 club=25 cinema=23 theatre=25 library=13 school=13 college=13 university=13 clinic=12 hospital=12 pharmacy=12 townhall=16 post=17 police=14 court=14 paper=15 station=19 depot=19 port=26 '

-- ================================================================ small tools
local gained = 0
-- a text of the old game: its sums counted over into the money of this world, {m} the stake, {g} what was won
local function say(p, a)
  local s = T(p):gsub('%$(%d+)', function(n) return S.money(tonumber(n) * RATE) end)
  return (s:gsub('{(%a)}', function(k) return k == 'g' and S.money(gained) or k == 'm' and a and a.v and S.money(a.v) or nil end))
end
-- Money to the hero (n > 0: from the townsfolk unless told otherwise) or from him, never more than there is.
-- Answers the sum that moved, with its sign
local function pay(n, who, why)
  local h = hero()
  local t = S.st.towns[h.town]
  local acc = { t.id, who or (n > 0 and 'folk' or 'biz') }
  if n > 0 then
    n = math.max(0, math.min(n, t[acc[2]]))
    S.pay(acc, 'hero', n, why or 'luck')
  else
    n = -math.max(0, math.min(-n, h.cash))
    S.pay('hero', acc, -n, why or 'cure')
  end
  return n
end
-- the account of the house the hero works for
local function boss(h)
  local job = h.job
  local t = S.st.towns[job.town]
  local k = Town.at(t, job.plot)
  return { t.id, k and k.pub and 'gov' or 'biz' }, k, t
end
-- nil when a doctor sees people here today, otherwise why not
local function shut(tag)
  local t = Hero.town()
  if not Town.has(t, tag or 'heal1') then return L('Больницы здесь нет', 'No hospital here') end
  if S.Press and S.Press.active and S.Press.active('epidemic', t.id) and S.hash(S.st.seed, S.st.day, t.id, 77) % 100 < 45 then
    return L('Больница работает, но сегодня мест нет', 'Hospital open, but no beds today')
  end
end
local function tell(pair, ...) S.news(pair, 0, ...); B.stop = S.newsText(S.st.news[1]) end
-- an action of the common list (see 50_acts.lua)
local function act(id, cat, name, t)
  t.id, t.cat, t.name = id, cat, name
  t.mins, t.cost, t.tire, t.from, t.to = t.mins or 0, t.cost or 0, t.tire or 0, 0, t.to or S.DAY + 1
  A.list[#A.list + 1] = t
  A.by[id] = t
end
local function btn(id, x, label, after)
  local a = A.by[id]
  local cost = A.costOf(a, Hero.town(), 0)
  return { 'b', label or T(a.name), function()
    local ok = A.run(a, nil, x)
    if hero().dead then S.forget(); U.home('dead') elseif ok and after then after() end
  end, (a.mins > 0 and S.span(a.mins) or '') .. (cost > 0 and ' · ' .. S.money(cost) or ''), (A.can(a, nil, x)) }
end
local function link(label, name, arg) return { 'b', label, function() U.go(name, arg) end } end

-- ================================================================ death, illnesses that stay, injuries
setmetatable(Hero.CAUSE, { __index = function(_, k) return DATA:get('cause')[k] end })
-- the life ends here and now: the cause is named, the last line is kept for the last page (h.dead.note, a pair)
function B.kill(cause, note)
  local h = hero()
  h.health, h.hurt = 0, { [cause] = 100 }
  Hero.die()
  if h.dead then h.dead.note = note end
end
local function held(e) return (e.h or 0) > S.st.day end
function B.catch(k, seen)
  local h = hero()
  h.ail = h.ail or {}
  local e = h.ail[k] or { s = 1 }
  h.ail[k] = e
  if seen then e.v = true end
  local part = S.BodyParts.AIL[k]
  if part == 'heart' or part == 'back' or part == 'stomach' then S.BodyParts.set(h, part, 1) end
  if part == 'lungs' and S.BodyParts.get(h, 'lungs') == 0 then S.BodyParts.set(h, 'lungs', 1) end
  return e
end
-- what medicine can do in this year: of a hundred, cured, held for half a year, dead on the table
local function odds(k, s)
  local y = S.year()
  if k == 'heart' then return 0, y < 1950 and 65 or y < 1980 and 80 or 93, 0
  elseif k == 'tb' then if y < 1946 then return 34 - s * 6, 45, 0 end return 96 - s * 4, 4, 0
  elseif k == 'ulcer' then return y < 1945 and 80 or 93, 10, y < 1930 and 6 or y < 1945 and 3 or 1
  elseif k == 'tumor' then return clamp(50 + (y - 1930) // 2 - s * 14, 8, 85), 12, (y < 1945 and 6 or 2) + s
  elseif k == 'sugar' then return 0, y < 1923 and 35 or 95, 0 end
  return 10, 80, 0
end
local function price(k, s) return S.medCost(DATA:get(k).p * RATE * (7 + s * 3) // 10) end
-- An injury: leg, arm, head, burn, cut, ribs. why: a pair, what happened. Answers the line for the screen.
-- Other modules call S.Body.hurt(kind, why) for anything that breaks bones
function B.hurt(k, why, cause)
  local h, d = hero(), DATA:get(k)
  if h.inj and h.inj.w >= d.w then return '' end
  h.inj = { k = k, w = d.w, g = d.g }
  Hero.fx({ health = -math.min(8 * d.g, math.max(0, h.health - 8)), energy = -20 }, cause or 'work')
  S.news({ 'Травма: {1}. {2}', 'Injury: {1}. {2}' }, 0, d.n, why or '')
  return T(d.n) .. '. ' .. (why and T(why) or '')
end
-- A lasting injury: arm, leg, eye, lame, blind, deaf. The one way is S.Maim.give (89_army), which writes the body (41_body)
function B.maim(k, why)
  if not (S.Maim and S.Maim.give(k, false, why)) then return '' end
  return B.stop
end
-- a journey of so many minutes: now and then the road takes its toll. Answers what happened or nil
function B.road(mins)
  if rnd(1000000) > mins * (S.year() < 1960 and 26 or 20) // 10 then return end
  if rnd(100) <= 14 then
    return B.kill('crash', DATA:get('cause').crash) or ''
  end
  local why = { 'Авария по дороге.', 'An accident on the way.' }
  local s = B.hurt(({ 'ribs', 'head', 'leg', 'arm' })[rnd(4)], why, 'crash')
  if rnd(100) <= 7 then s = B.maim(({ 'leg', 'lame', 'eye', 'arm' })[rnd(4)], why) end
  return s
end
-- of a thousand a year: what old age alone takes; good health holds it back
local function ageRisk()
  local a = Hero.age()
  if a < 50 then return 0 end
  return ((a >= 60 and (a - 58) * (a - 58) // 4 or 0) + (a - 48) // 2) * (170 - hero().health * 10 // 13) // 100
end
-- the chance to die within a year, in words, and what it is made of, the greatest first
local function risk()
  local h, R, sum, why = hero(), DATA:get('risk'), 0, {}
  local function w(n, name) if n > 0 then sum = sum + n; why[#why + 1] = { n, name } end end
  w(ageRisk(), R.age)
  for _, k in ipairs(AILS) do
    local e = h.ail and h.ail[k]
    if e and (e.v or e.s >= 2) and not held(e) then
      local d = DATA:get(k)
      w(e.s == 3 and math.min(900, d.d * 40) or e.s == 2 and d.d * 9 or d.d * 5 // 2, d.n)
    end
  end
  if h.job then local _, k = boss(h); w(k and k.risk and h.job.tier <= 2 and k.risk * 4 or 0, R.work) end
  w(h.health < 40 and (40 - h.health) * 8 or 0, R.weak)
  w(h.ill and h.ill.sev == 2 and 240 or 0, R.ill)
  w(h.food < 20 and 150 or 0, R.hunger)
  w(h.home and 0 or 40, R.street)
  w(6, R.chance)
  table.sort(why, function(x, y) return x[1] > y[1] end)
  local s = ''
  for i = 1, math.min(4, #why) do s = s .. (i > 1 and ', ' or '') .. S.lower(T(why[i][2])) end
  sum=S.risk(sum)
  return T(R[sum < 10 and 1 or sum < 50 and 2 or sum < 150 and 3 or 4]), s
end

act('exam', 'care', {'Осмотр у врача','A check-up'}, { tag = 'heal1', mins = 120, cost = 8 * RATE, week = true, to = 720, test = function() return shut() end,
  run = function(h)
    local n = 0
    h.exam = S.st.day
    for _, e in pairs(h.ail or {}) do if not e.v then n = n + 1; e.v = true end end
    return n > 0 and L('Врач нахмурился и что-то записал. Нашли болезнь, о которой вы не знали.', 'The doctor frowned and wrote something down. An illness you did not know of was found.')
      or L('Врач послушал, постучал и сказал: «Годен». Нового не нашли.', 'The doctor listened, tapped and said "Fit". Nothing new was found.')
  end })
act('cast', 'care', {'Гипс и бинты','Plaster and bandages'}, { tag = 'heal1', mins = 120, cost = 12 * RATE, week = true, to = 720,
  test = function(h)
    if not h.inj then return L('Травмы нет.', 'You have no injury.') end
    if h.inj.c then return L('Травму уже лечат.', 'The injury is being treated.') end
    return shut()
  end,
  run = function(h)
    h.inj.c, h.inj.w = true, math.max(1, (h.inj.w * 6 + 9) // 10)
    return L('Наложили гипс и бинты. Заживёт быстрее и без осложнений.', 'Plaster and bandages. It will heal faster and cleanly.')
  end })
-- a village with no clinic sends for the doctor of the nearest town that has one: he comes by the day's road, and
-- the fare and his lost day are in the fee. He treats what a clinic treats; a grave illness he takes to hospital
local FETCH = 600
local function doctorFrom()
  local e = B.near('heal1')[1]
  if e and e[1] <= FETCH then return S.st.towns[e[2]], e[1] end
end
act('calldoc', 'care', {'Вызвать врача из города','Send for a town doctor'}, { mins = 180, week = true, to = 600,
  cost = function() local _, m = doctorFrom(); return 40 + (m or 0) // 6 end,
  test = function(h)
    if Town.has(Hero.town(), 'heal1') then return L('Врач есть здесь.', 'There is a doctor here.') end
    if not doctorFrom() then return L('Ближайший врач слишком далеко: до вечера не доедет.', 'The nearest doctor is too far: he would not come by evening.') end
    if h.ill and h.ill.sev == 2 then return L('Врач велит везти в больницу: на дому такое не лечат.', 'The doctor says hospital: this is not treated at home.') end
    if not h.ill and not (h.inj and not h.inj.c) and h.health >= Hero.top() - 10 then return L('Вы здоровы.', 'You are in good health.') end
  end,
  run = function(h)
    local from = doctorFrom()
    local out = {}
    if h.ill then h.ill = nil; Hero.fx({ health = 6 }); out[#out + 1] = L('болезнь отступила', 'the illness is gone')
    else Hero.fx({ health = 8 }); out[#out + 1] = L('назначил лечение', 'he prescribed a cure') end
    if h.inj and not h.inj.c then h.inj.c, h.inj.w = true, math.max(1, (h.inj.w * 6 + 9) // 10); out[#out + 1] = L('наложил гипс', 'he set a cast') end
    return S.F(L('Врач приехал из города {1} к обеду: {2}. Уехал последним автобусом.', 'The doctor came from {1} by noon: {2}. He left on the last bus.'), Town.name(from), table.concat(out, ', '))
  end })
-- no money: a free queue once a week. Slow and modest, but nobody has to die for the lack of a fee
act('queue', 'care', {'Бесплатная очередь','The free queue'}, { tag = 'heal1', mins = 300, week = true, to = 480,
  test = function(h)
    if S.st.day - (h.bd and h.bd.free or -9) < 7 then return L('Бесплатный приём — раз в неделю.', 'The free queue is once a week.') end
    if not h.ill and h.health >= Hero.top() - 10 then return L('Вы здоровы.', 'You are in good health.') end
    if h.ill and h.ill.sev == 2 and not Town.has(Hero.town(), 'heal2') then return L('Врач разводит руками: только больница.', 'The doctor shakes his head: only a hospital will do.') end
    return shut()
  end,
  run = function(h)
    B.clocks().free = S.st.day
    local ill = h.ill
    if ill then ill.sev, ill.len = 1, ill.days + (ill.sev == 2 and 6 or 4) end
    Hero.fx({ health = 5 })
    return L('Вас приняли бесплатно. Поправка пойдёт медленнее.', 'You were seen for free. Recovery will be slower.')
  end })
-- x: which illness. The hospital is paid inside: the price depends on the illness and its stage
act('cure', nil, {'Лечение','Treatment'}, { mins = 240, week = true, to = 720,
  test = function(h, t, i, k)
    local e = h.ail and h.ail[k]
    if not e then return L('Лечить нечего.', 'There is nothing to treat.') end
    if held(e) then return L('Лечение ещё действует.', 'The treatment still holds.') end
    local no = shut(DATA:get(k).op and 'heal2' or 'heal1')
    if no then return no end
    if h.cash < price(k, e.s) then return F(L('Не хватает денег: нужно {1}.', 'Not enough money: {1} needed.'), S.money(price(k, e.s))) end
  end,
  run = function(h, t, i, k)
    local e, d = h.ail[k], DATA:get(k)
    pay(-price(k, e.s), 'gov')
    local cure, hold, die = odds(k, e.s)
    if rnd(100) <= die then
      B.kill('table', { 'Операция шла три часа. Хирург сделал всё, что мог.', 'The operation took three hours. The surgeon did all he could.' })
      return ''
    end
    if d.op then h.energy = math.max(5, h.energy - 40) end
    local q, s = rnd(100)
    if q <= cure then
      h.ail[k] = nil; s = L(': вылечено.', ': cured.')
      if k == 'ulcer' or k == 'back' then S.BodyParts.set(h, S.BodyParts.AIL[k], 0, true) end
    elseif q <= cure + hold then e.h, e.s = S.st.day + 168, math.max(1, e.s - 1); s = L(': болезнь притихла. Через полгода лечение надо повторить.', ': it has gone quiet. Repeat the treatment in half a year.')
    else s = L(': не помогло. Можно попробовать ещё раз.', ': it did not help. You may try again.') end
    S.news({ '{1}{2}', '{1}{2}' }, 0, d.n, s)
    return T(d.n) .. s
  end })
act('nap', 'rest', {'Прилечь','Lie down'}, { mins = 120, once = true, fx = { energy = 12 }, done = {'Два часа как две минуты.','Two hours passed like two minutes.'} })
act('bedday', 'rest', {'День отдыха в постели','A day of rest in bed'}, { home = true, once = true,
  test = function() if S.st.min > 240 then return L('День уже начат: отдыхать надо с утра.', 'The day has begun: a day of rest starts in the morning.') end end,
  run = function() S.st.min = S.DAY - 120; Hero.fx({ health = 3, energy = 30, mood = 10 }); return L('Стало легче.', 'That helped.') end })
act('guest', 'food', {'Напроситься в гости','Invite yourself to dinner'}, { mins = 120,
  need = { regard = -2, why = {'Дверь открыли на цепочку: в таком виде в гости не зовут.', 'The door opened on the chain: nobody asks you in looking like that.'} },
  test = function(h)
    for _, p in ipairs(h.pp) do if p.town == h.town and (p.rel or 0) >= 30 then return end end
    return L('Здесь у вас нет знакомых, к кому можно зайти.', 'You know nobody here well enough to drop in.')
  end,
  run = function(h)
    local c = B.clocks()
    local late = S.st.day - (c.guest or -9) < 6
    c.guest = S.st.day
    if late then return L('Вас уже кормили на этой неделе. Дали сухарь и посмотрели на часы.', 'You were fed this week already. They gave you a rusk and looked at the clock.') end
    Hero.fx({ food = 25, mood = -3 })
    return L('Накормили. И рассказали про все свои болезни.', 'They fed you. And told you of all their ailments.')
  end })
do  -- the doctor of the common list also has days when there is no room
  local a = A.by.doctor
  local test = a.test
  a.test = function(h, ...) return test(h, ...) or shut() end
end

-- ================================================================ pages: one function reads what an answer does
local function num(c)
  if type(c) == 'number' then return c end
  local h, y, ok = hero(), S.year(), not shut()
  if c == 'side' then return ok and (y < 1945 and 3 or 1) or 12
  elseif c == 'heart' then return ok and (y < 1960 and 8 or 4) or 18
  elseif c == 'noclinic' then return ok and 0 or 100
  elseif c == 'river' then return math.max(2, 7 - Hero.q(2) - h.energy // 20)
  elseif c == 'roof' then return math.max(1, 3 - Hero.q(3) // 2)
  elseif c == 'gas' then return math.max(1, 4 - Hero.q(6) - Hero.q(4) // 2)   -- luck first, then wits
  elseif c == 'slip' then return (4 - Hero.q(3)) * 8 end
  return B.odds(c == 'wits' and 4 or 6, c == 'wits' and 12 or 8)
end
local function fx(f, a)
  local h = hero()
  -- the body, fame and an illness caught: the one applier of 42_self; the money of the danger is its own
  local parts = S.Self.apply(f, { as = { cash = '_', gain = '_', bet = '_', trait = '_', ill = '_' }, floor = 5, why = 'ill' })
  local c = f.cash and pay(S.px(f.cash * RATE), f.who) or f.bet and pay(-a.v, 'folk') or 0
  if f.gain then gained = pay((f.gain[1] + rnd(f.gain[2])) * RATE); c = gained end
  if f.bet == 3 then gained = pay(a.v * 3); c = c + gained end
  if c ~= 0 then parts[#parts + 1] = (c > 0 and '+' or '') .. S.money(c) end
  local out = #parts > 0 and '\n' .. S.Self.words(parts) or ''
  if f.hurt then out = out .. '\n' .. B.hurt(f.hurt, nil, 'ill') end
  if f.cut then S.BodyParts.set(h, f.cut, 1) end
  if f.ill then h.ill = { sev = f.ill, days = 0, len = 6 } end
  if f.trait then B.give(a.q) end
  if f.shun then B.temper().no[a.q] = true end
  return out
end
local function cannot(o, a)
  local f = o[2]
  if o.need and not Town.has(Hero.town(), o.need) then return L('В этом городе такого нет.', 'There is no such place in this town.') end
  local c = f.bet and a.v or f.cash and f.cash < 0 and not o.soft and S.px(-f.cash * RATE)
  if c and hero().cash < c then return F(L('Не хватает денег: нужно {1}.', 'Not enough money: {1} needed.'), S.money(c)) end
end
local function run(o, a)
  local die, alt, f, text = o.die, o.alt, o[2], o[3]
  if die and rnd(100) <= S.risk(num(die[1])) then B.kill(die[2], die[3]); return T(die[3]) end
  if alt and rnd(100) <= num(alt[1]) then f, text = alt[2] or f, alt[3] or text end
  if f.open then
    table.remove(S.st.scenes, 1)
    U.stack[#U.stack] = { 'care', f.open }
    S.note(T(text))
    return false
  end
  local tail = fx(f, a)
  return say(text, a) .. tail
end
local PAGE = { __index = function(d, k)
  local p = PAGES:get(d.id)
  if k == 't' then return p.t
  elseif k == 'x' then return function(a) return say(p.x, a) end
  elseif k == 'o' then
    local out = {}
    for i, o in ipairs(p.o or PAGES:get('te_o').o) do
      out[i] = { function(a) return say(o[1], a) end, function(a) return run(o, a) end, can = function(a) return cannot(o, a) end }
    end
    return out
  end
end }
for id in ('b_side b_heart b_gas b_river b_mush b_dog b_roof b_bone care_1 care_2 care_3 care_4 te_urge te_idle'):gmatch('%S+') do Scene.def(id, setmetatable({ id = id }, PAGE)) end
for _, k in ipairs(TRAITS) do Scene.def('te_' .. k, setmetatable({ id = 'te_' .. k }, PAGE)) end

-- ================================================================ character
function B.temper()
  local h = hero()
  h.tm = h.tm or { c = {}, have = {}, no = {} }
  return h.tm
end
-- something was lived: the character counts it. Other modules call S.Body.lived('robbed'), ('jobs') for a theft done
function B.lived(k, n) local c = B.temper().c; c[k] = (c[k] or 0) + (n or 1) end
function B.has(k) local h = S.st and S.st.hero; return h and h.tm and h.tm.have[k] end
function B.give(k)
  local have, d = B.temper().have, KIND:get(k)
  have[k] = S.year()
  if d.op then have[d.op] = nil end
  S.news({ 'Жизнь оставила черту: {1}.', 'Life left its mark: {1}.' }, 0, d.n)
end
-- what the character adds to a chance: talk, scare, caught, fight, run, sneak, prey
-- the traits of the character, then the trail of deeds (42_self): the honest are believed, the cruel feared,
-- the brave fight better, the cowardly run faster, the crooked creep quieter
local TRAIL = { talk = { 'honest', 4 }, scare = { 'kind', -5 }, fight = { 'brave', 4 }, run = { 'brave', -4 }, sneak = { 'honest', -4 } }
function B.points(what)
  local n = 0
  for k in pairs(B.temper().have) do n = n + (KIND:get(k).p[what] or 0) end
  local tr = TRAIL[what]
  if tr then n = n + S.clamp(S.Self.trail(tr[1]), -3, 3) * tr[2] // 2 end
  return n
end
-- the chance of a hundred that quality i carries the day; what: the kind of chance the character speaks to
function B.odds(i, base, what) return clamp(base + (Hero.q(i) + 5) * 6 + (what and B.points(what) or 0), 8, 93) end
function B.try(i, base, what) return rnd(100) <= B.odds(i, base, what) end
local function fame(h) return h.fame and h.fame[h.town] or 0 end
local function count(h)
  local s = B.temper()
  local w, cell, wealth, top, n = s.was, h.jail, h.cash + h.bank, 0, 0
  local function add(k, yes) if yes then B.lived(k) end end
  add('poor', wealth < 15 * RATE); add('cell', cell); add('glad', h.mood >= 78 and not cell); add('sad', h.mood < 35); add('sick', h.ill or h.inj)
  local alone = not cell
  for _, p in ipairs(h.pp) do if p.mate or not p.kin and (p.rel or 0) >= 55 then alone = false end end
  add('alone', alone); add('fame', fame(h) >= 50)
  if w then
    add('toil', h.job and h.shifts - w.s >= 6)
    add('hurt', h.health <= w.h - 14 and h.health < 70)
    add('swing', w.c >= 100 * RATE and (wealth > w.c * 8 // 5 or wealth < w.c // 2))
  end
  for _ in pairs(h.seen) do n = n + 1 end
  for _, v in pairs(h.crafts or {}) do if v > top then top = v end end
  s.c.towns, s.c.craft = n, top // 100
  s.was = { h = h.health, c = wealth, s = h.shifts }
end
-- a trait whose time has come, if the hero has room for one more
local function ripe(s)
  local n, l = 0, {}
  for _ in pairs(s.have) do n = n + 1 end
  if n >= 5 then return end
  for _, k in ipairs(TRAITS) do
    local d = KIND:get(k)
    local got = s.c[d.need[1]] or 0
    if not s.have[k] and not s.no[k] and got >= d.need[2] and not (d.op and s.have[d.op] and got * 10 < (s.c[KIND:get(d.op).need[1]] or 0) * 13) then l[#l + 1] = k end
  end
  return l[1] and l[rnd(#l)]
end
local function temperWeek(h)
  local s, day = B.temper(), S.st.day
  count(h)
  for _,k in ipairs(TRAITS) do local w = s.have[k] and KIND:get(k).w; if w then Hero.fx(w, 'gloom') end end
  if s.have.thrift and rnd(4) == 1 and h.stock < 20 then h.stock = h.stock + 1 end
  if not h.jail and not h.army then
    if s.have.hands then pay((2 + rnd(5)) * RATE, 'folk', 'wages') end
    if s.have.work and h.job and h.job.town == h.town then pay(Hero.pay(Hero.town(), h.job.tier, h.job.plot) * 6 // 100, boss(h)[2], 'wages') end
  end
  if s.have.road then
    if s.at == h.town then s.stay = (s.stay or 0) + 1; if s.stay > 45 then Hero.fx({ mood = -2 }) end else s.at, s.stay = h.town, 0 end
  end
  if Scene.waiting() > 0 or h.jail or h.army or rnd(3) > 1 then return end
  local k = day - (s.d or -999) >= 120 and ripe(s)
  if k then s.d = day; Scene.push('te_' .. k, { q = k })
  elseif s.have.light and not s.u1 and rnd(30) == 1 then s.u1 = true; Scene.push('te_urge', {})
  elseif s.have.risk and rnd(40) == 1 and h.cash >= 10 * RATE and day - (s.u2 or -999) > 900 then
    s.u2 = day
    Scene.push('te_idle', { v = clamp(h.cash // 10, 5 * RATE, 2000 * RATE) })
  end
end

-- ================================================================ habits
local function habits()
  local st = S.st
  st.habit = st.habit or { on = {}, seen = {}, no = {} }
  return st.habit
end
-- how many same answers make a habit of a page; nil for a page that always asks
local function routine(id)
  if id:find('^hd_') or id:find('^wev_') or id:find('^care_') or id == 'tk_req' then return 3 end
  if id:find('^[dq]_') or id:find('^r%d') or id:find('^house_') or id == 'v_quarrel' or id == 'v_peace' then return 2 end
end
local function key(id, a) return id == 'tk_req' and a and a.tpl and id .. ':' .. a.tpl or id end
local function val(v, a) if type(v) == 'function' then return v(a) end return T(v) end
local NOTE = {'Дальше это решается само, одной строкой в дневнике. Отменить: «Дела», «Привычки».','From now on this settles itself, in one line of the journal. To cancel: Affairs, Habits.'}
local function usable(e) return routine(e.id) and not (e.id:find('^care_') and e.i == 4) end
local scene0 = scr.scene
scr.scene = function()
  local b = scene0()
  local e = S.st.scenes and S.st.scenes[1]
  if not e or not Scene.defs[e.id] then return b end
  local H, k, n = habits(), key(e.id, e.a), 0
  if e.out then
    if e.i and usable(e) and not H.off and not H.on[k] then
      table.insert(b, #b, { 'b', L('Впредь решать так же, без вопроса', 'Always decide this way, do not ask'), function()
        H.no[k], H.seen[k], H.on[k] = nil, nil, { i = e.i, id = e.id, a = e.a }
        e.out = e.out .. '\n' .. T(NOTE)
      end })
    end
    return b
  end
  for j = 1, #b do
    local blk = b[j]
    local fn = blk[1] == 'b' and blk[3]
    if fn then
      n = n + 1
      local i = n
      blk[3] = function()
        local h = hero()
        local cash, name = h.cash, fame(h)
        e.i = i
        fn()
        if h.dead or S.st.scenes[1] == e and not e.out then e.i = nil; return end
        -- an answer that costs money and earns a name is kindness; the other way round is not
        local dc, df = h.cash - cash, fame(h) - name
        if df >= 3 and dc <= 0 then B.lived('good') elseif df <= -3 and dc >= 0 then B.lived('bad') end
        -- the same answer once more makes a habit
        if not usable(e) or H.off or H.no[k] or H.on[k] then return end
        local s = H.seen[k]
        if s and s[1] == i then s[2] = s[2] + 1 else s = { i, 1 }; H.seen[k] = s end
        if s[2] >= routine(e.id) then
          H.on[k], H.seen[k] = { i = i, id = e.id, a = e.a }, nil
          if e.out then e.out = e.out .. '\n' .. T(NOTE) end
        end
      end
    end
  end
  return b
end
-- a familiar page settles itself: nothing is put before the player, a line goes to the journal.
-- A dear answer (more than a quarter of the purse) and one that cannot be done today are left to the player
local push0 = Scene.push
function Scene.push(id, a)
  local st = S.st
  local H, d = st and st.habit, Scene.defs[id]
  local e = H and not H.off and d and st.hero and not st.hero.dead and not B.busy and H.on[key(id, a)]
  if e then
    a = a or {}
    local o = d.o and d.o[e.i]
    local label = o and val(o[1], a) or ''
    local whole, cents = label:match('%$(%d+)%.?(%d*)')
    local sum = whole and tonumber(whole) * 100 + (tonumber(cents) or 0) or 0
    if (o or not d.o) and not (o and o.can and o.can(a)) and sum * 4 <= st.hero.cash then
      B.busy = true
      local out = o and o[2] and o[2](a)
      B.busy = nil
      if out ~= false then
        S.news({ 'Как обычно. {1}: {2}.', 'As usual. {1}: {2}.' }, 0, type(d.t) == 'table' and d.t or { 'Знакомое дело', 'A familiar matter' },
          o and type(o[1]) == 'table' and o[1] or { 'как всегда', 'the usual way' })
        return true
      end
    end
  end
  return push0(id, a)
end
scr.habits = function()
  local H = habits()
  local b = { { 'h', L('Привычки', 'Habits') }, { 't', L('Это решается само, одной строкой в дневнике. Нажмите строку, чтобы вас снова спрашивали.', 'These settle themselves, in one line of the journal. Tap a line to be asked again.') } }
  local keys = {}
  for k in pairs(H.on) do keys[#keys + 1] = k end
  table.sort(keys)
  for _, k in ipairs(keys) do
    local e = H.on[k]
    local d = Scene.defs[e.id]
    local ok, title = pcall(val, d and d.t, e.a)
    local o = d and d.o and d.o[e.i]
    local ok2, label = pcall(val, o and o[1] or '', e.a)
    b[#b + 1] = { 'b', ok and title or e.id, function() H.on[k] = nil; H.no[k] = true end, nil }
    b[#b + 1] = { 's', ok2 and label or '' }
  end
  if #keys == 0 then b[#b + 1] = { 't', L('Пока пусто. Ответьте на знакомую страницу одинаково три раза, и она перестанет занимать экран.', 'Nothing yet. Answer a familiar page the same way three times and it will stop taking the screen.') } end
  b[#b + 1] = { 'gap', 8 }
  b[#b + 1] = { 'b', H.off and L('Привычки выключены: спрашивать обо всём', 'Habits are off: ask about everything') or L('Привычки включены', 'Habits are on'), function() H.off = not H.off or nil end }
  return b
end

-- ================================================================ crafts
local function craftOf(k) return tonumber(TRADES:match(' ' .. (k and k.id or '') .. '=(%d+)')) or 10 end
-- 0..100 in a craft, and its title
B.jobCraft = craftOf
function B.craft(id) local c = hero().crafts; return (c and c[id] or 0) // 100 end
function B.craftBonus(k, base)
  local id = craftOf(k)
  return base * B.craft(id) * ((id >= 11 and id <= 16 or id == 22) and 40 or 25) // 10000
end
local function rank(lv) return T(DATA:get('rank')[lv >= 90 and 5 or lv >= 70 and 4 or lv >= 45 and 3 or lv >= 20 and 2 or 1]) end
function B.gain(id, pts)
  local h = hero()
  h.crafts = h.crafts or {}
  h.crafts[id] = math.min(10000, (h.crafts[id] or 0) + pts)
end
do  -- a shift teaches the craft of the house, the craft adds to the pay; an accident breaks bones
  local a = A.by.shift
  local run0 = a.run
  a.run = function(h, t, i, x)
    local acc, k = boss(h)
    local job, harm = h.job, h.hurt.work or 0
    local text = run0(h, t, i, x)
    if h.dead or h.job ~= job then return text end
    local id = craftOf(k)
    local lv = B.craft(id)
    B.gain(id, math.max(10, 40 - lv // 3 + Hero.q(3) * 4) // (h.mood < 30 and 2 or 1))
    if (h.hurt.work or 0) > harm then
      if rnd(100) <= 1 then
        B.kill('work', { 'Станок не остановили вовремя. Смену отпустили домой.', 'The machine was not stopped in time. The shift was sent home.' })
        return text
      end
      local sum = math.min(Hero.pay(t, job.tier, job.plot), t[acc[2]])
      if sum > 0 then S.pay(acc, 'hero', sum, 'wages') end
      text = B.hurt(({ 'arm', 'cut', 'burn', 'leg', 'ribs' })[rnd(5)], nil, 'work') .. F(L('Случилось на смене. Цех собрал вам {1}.', 'It happened at work. The shop collected {1} for you.'), S.money(sum))
      if rnd(100) <= (job.tier == 1 and 7 or 4) then
        local kind = h.inj and h.inj.k
        text = B.maim(kind == 'burn' and 'eye' or kind == 'leg' and 'leg' or 'arm', { 'Станок остановили на секунду позже, чем надо.', 'The machine was stopped a second too late.' })
      end
    end
    return text
  end
  local go = A.by.go
  local go0 = go.run
  go.run = function(h, ...)
    local m = S.st.min
    local text = go0(h, ...)
    local bad = B.road(S.st.min - m)
    return bad and bad ~= '' and text .. ' ' .. bad or text
  end
end
scr.crafts = function()
  local h = hero()
  local b = { { 'h', L('Ремёсла', 'Crafts') }, { 's', L('Ремесло растёт на своей работе и прибавляет к жалованью: звание с 20, 45, 70 и 90.', 'A craft grows at its own work and adds to the pay: a title at 20, 45, 70 and 90.') } }
  local C = DATA:get('craft')
  for id = 1, #C do
    local lv = B.craft(id)
    if lv > 0 then
      b[#b + 1] = { 'bar', T(C[id]), lv }
      b[#b + 1] = { 's', rank(lv) }
    end
  end
  if #b == 2 then b[#b + 1] = { 't', L('Пока вы ничему не выучились. Ремесло приходит со сменами.', 'You have learnt no craft yet. A craft comes with the shifts.') } end
  return b
end

-- ================================================================ study
local NEED, FEE = { 8, 12, 18, 14, 20 }, { 18 * RATE, 42 * RATE, 95 * RATE, 46 * RATE, 85 * RATE }
-- the course of a level this town gives: 1..3 in a class, 4 a college by post, 5 a university over the wire; or nil
local function offer(t, lv)
  if Town.has(t, 'study' .. lv) then return lv end
  if lv == 2 and S.year() >= 1978 and Town.has(t, 'mail') then return 4 end
  if lv == 3 and S.year() >= 1998 and Town.has(t, 'mail') and Town.has(t, 'bank') then return 5 end
end
local function lesson(h)
  local c = h.course
  c.done = c.done + 1
  if c.done < c.need then return F(L('Занятие {1} из {2}.', 'Class {1} of {2}.'), c.done, c.need) end
  h.edu, h.learnt, h.course = c.lv, 0, nil
  h.stats[4] = math.min(10, h.stats[4] + 1)
  tell({ 'Диплом получен: {1}. Ум {2}.', 'Graduated: {1}. Wits {2}.' }, DATA:get('course')[c.kind], h.stats[4])
  return B.stop
end
-- x: true when the employer pays; the hero then owes him eight weeks of work
act('enrol', nil, {'Записаться на курс','Enrol'}, { mins = 60,
  test = function(h, t, i, x)
    local kind = h.edu < 3 and offer(t, h.edu + 1)
    if h.course or not kind then return L('Здесь этому не учат.', 'This is not taught here.') end
    if x then
      if not (h.job and h.job.town == t.id) then return L('Нужен работодатель', 'Employer required') end
      if t[boss(h)[2]] < FEE[kind] then return L('У работодателя сейчас нет на это денег.', 'Your employer has no money for it now.') end
    elseif h.cash < FEE[kind] then return F(L('Не хватает денег: нужно {1}.', 'Not enough money: {1} needed.'), S.money(FEE[kind])) end
  end,
  run = function(h, t, i, x)
    local kind = offer(t, h.edu + 1)
    S.pay(x and boss(h) or 'hero', { t.id, 'gov' }, FEE[kind], 'study')
    -- quick wits need fewer classes
    h.course = { lv = h.edu + 1, kind = kind, town = t.id, need = math.max(4, NEED[kind] - math.max(0, Hero.q(4))), done = 0, miss = 0 }
    if x then h.bond = { w = 8, fee = FEE[kind], town = t.id, plot = h.job.plot } end
    return L('Вы записаны. Занятия по вторникам, средам и четвергам вечером.', 'You are enrolled. Classes are on Tuesday, Wednesday and Thursday evenings.')
  end })
act('seminar', 'study', {'Практикум при университете','University seminar'}, { tag = 'study3', mins = 180, cost = 35 * RATE, tire = 16, once = true, week = true,
  test = function(h) if h.edu < 3 then return L('Практикум — для тех, кто с дипломом.', 'The seminar is for those with a degree.') end end,
  run = function() B.gain(13, 500); B.gain(14, 300); return L('Три часа науки. Голова гудит, но по-хорошему.', 'Three hours of science. The head hums, in a good way.') end })
-- the lessons of the common list become work on one's own: a class more, once a day, where the course is given
for lv = 1, 3 do
  local a = A.by['study' .. lv]
  a.name, a.mins, a.cost, a.tire, a.from, a.week = {'Заниматься самому','Study alone'}, 120, 0, 16, 0, nil
  a.test = function(h)
    local c = h.course
    if not c or c.lv ~= lv then return L('Сначала запишитесь на курс: «Дела», «Учёба».', 'Enrol first: Affairs, Study.') end
    if c.town ~= h.town then return L('Вы уехали из города учёбы.', 'You have left the town of your studies.') end
  end
  a.run = lesson
end
scr.study = function()
  local h, t, C = hero(), Hero.town(), DATA:get('course')
  local b = { { 'h', L('Учёба', 'Study') }, { 'r', L('Образование', 'Schooling'), S.cap(T(K.edu[h.edu + 1])) .. F(L(' ({1} из 4) · ум {2}', ' ({1} of 4) · wits {2}'), h.edu + 1, h.stats[4]) } }
  local c = h.course
  local function add(x) b[#b + 1] = x end
  if c then
    local q = S.st.towns[c.town]
    add({ 't', T(C[c.kind]) .. ' · ' .. Town.name(q) })
    add({ 'bar', L('Занятия', 'Lessons'), c.done * 100 // c.need, c.done .. '/' .. c.need })
    if c.town == t.id or c.kind > 3 then
      add({ 't', F(L('Пары идут по вторникам, средам и четвергам вечером, если вы в городе и есть 14 бодрости. Пропущено: {1}.', 'Classes run Tue, Wed and Thu evenings if you are in town with 14 energy. Missed: {1}.'), c.miss) })
      if c.kind <= 3 then add(btn('study' .. c.lv, nil, L('Заниматься самому · +1 занятие', 'Study alone · +1 lesson'))) end
    else
      add({ 't', F(L('Вы уехали из города учёбы: пары пропускаются. Пропущено: {1}.', 'You left the study town: classes are missed. Missed: {1}.'), c.miss) })
      local no = not offer(t, c.lv) and L('Здесь этому не учат.', 'This is not taught here.') or h.cash < 12 * RATE and F(L('Не хватает денег: нужно {1}.', 'Not enough money: {1} needed.'), S.money(12 * RATE)) or nil
      add({ 'b', L('Перевестись сюда', 'Transfer here'), function() pay(-12 * RATE, 'gov', 'study'); c.town, c.kind = t.id, offer(t, c.lv) end, S.money(12 * RATE), no })
      add(link(L('Путь обратно: ', 'Way back: ') .. Town.name(q), 'trip', c.town))
    end
    add(link(L('Бросить учёбу', 'Drop out'), 'ask', { L('Бросить учёбу?', 'Drop out?'), L('Пройденные занятия и плата за курс пропадут.', 'Finished lessons and the fee are lost.'), L('Бросить', 'Drop out'), function() h.course = nil end }))
    if h.bond then add({ 's', F(L('Курс оплатил работодатель: отработать ещё {1} нед., иначе вернуть часть платы.', 'Your employer paid: work {1} more weeks or return part of the fee.'), h.bond.w) }) end
    return b
  end
  if h.edu >= 3 then
    add({ 't', L('Высшее образование получено. Вам открыты места врачей, юристов, учёных и банкиров.', 'You have a degree. Doctors, lawyers, scientists and bankers are open to you.') })
    if Town.has(t, 'study3') then add(btn('seminar')) end
    return b
  end
  local lv = h.edu + 1
  local kind = offer(t, lv)
  if kind then
    add({ 't', T(C[kind]) })
    add({ 's', F(L('Занятий: {1}, вечером по вторникам, средам и четвергам. Можно совмещать с работой. После диплома ум +1.', 'Lessons: {1}, evenings on Tue, Wed and Thu. Fits with a job. The diploma adds +1 wits.'), NEED[kind]) })
    add(btn('enrol', nil, L('Записаться и оплатить', 'Enroll and pay') .. ' · ' .. S.money(FEE[kind])))
    if h.job then add(btn('enrol', true, L('Пусть платит работодатель · 8 недель стажа', 'Let the employer pay · 8 weeks bond'))) end
  else
    add({ 't', (lv == 3 and L('Университета', 'A university') or lv == 2 and L('Училища', 'A college') or L('Школы', 'A school')) .. L(' здесь нет.', ' is not available here.') })
  end
  if kind ~= lv then
    local near = B.near('study' .. lv)
    if near[1] then add({ 't', L('Ближайшие города, где учат:', 'Nearest towns that teach it:') }) end
    for _, e in ipairs(near) do add({ 'b', Town.name(S.st.towns[e[2]]) .. ' · ' .. S.span(e[1]), function() U.go('trip', e[2]) end, L('курс ', 'fee ') .. S.money(FEE[lv]) }) end
  end
  return b
end
-- up to four other towns where a thing can be done, the nearest first: { minutes of road, town }
function B.near(tag)
  local from, out = hero().town, {}
  local dist = W.reach(from)
  for id, q in ipairs(S.st.towns) do
    if id ~= from and dist[id] and Town.has(q, tag) then out[#out + 1] = { dist[id], id } end
  end
  table.sort(out, function(x, y) return x[1] < y[1] end)
  for i = #out, 5, -1 do out[i] = nil end
  return out
end
do
  local cat = scr.cat
  -- study and health have pages of their own; the list of acts would only repeat them
  scr.cat = function(c) if c == 'study' then return scr.study() elseif c == 'care' then return scr.body() end return cat(c) end
end

-- ================================================================ paying for care
-- A doctor never sends a sick person away for want of cash in hand: what is short is taken from the account (the
-- hospital takes a cheque), and what the account lacks goes on the hospital's bill (84_money), paid off week by week
local CARE = { doctor = true, ward = true, medicine = true, exam = true, cast = true, cure = true }
local function room()
  local h, M = hero(), S.Money
  return h.bank + (M and M.medical and math.max(0, M.billMax() - M.bill()) or 0)
end
function B.cover(cost)
  local h, M = hero(), S.Money
  local short = cost - h.cash
  if short <= 0 then return '' end
  local out = ''
  local b = math.min(short, h.bank)
  if b > 0 then S.pay('bank', 'hero', b, 'deposit'); short = short - b; out = F(L(' Со счёта списано {1}.', ' {1} was taken from the account.'), S.money(b)) end
  if short > 0 and M and M.medical then
    M.medical(short)
    out = out .. F(L(' В долг больнице: {1}, гасится частями каждую неделю.', ' On the hospital bill: {1}, paid off a little every week.'), S.money(short))
  end
  return out
end
do
  local can0, run0 = A.can, A.run
  -- the check sees the account and the bill as money in hand; nothing else about it changes
  A.can = function(a, i, x)
    if not CARE[a.id] then return can0(a, i, x) end
    local h = hero()
    local n = room()
    h.cash = h.cash + n
    local no, kind = can0(a, i, x)
    h.cash = h.cash - n
    return no, kind
  end
  A.run = function(a, i, x)
    if not CARE[a.id] or A.can(a, i, x) then return run0(a, i, x) end
    local h = hero()
    local cost
    if a.id == 'cure' then local e = h.ail and h.ail[x]; cost = e and price(x, e.s) or 0
    else cost = A.costOf(a, Hero.town(), A.place(a, i)) or 0 end
    local said = B.cover(cost)
    local ok, text, kind = run0(a, i, x)
    if ok and said ~= '' then text = (text or '') .. said; S.note(text) end
    return ok, text, kind
  end
end

-- ================================================================ screens of the body
-- the three pages of health are tabs of one: what hurts, where to be treated, how to put oneself right
local HT = { 'body', 'clinic', 'care' }
local function htabs(cur)
  return U.tabs({ L('Болезни', 'Ailments'), L('Лечиться', 'Doctors'), L('В порядок', 'Put right') }, cur == 'body' and 1 or cur == 'clinic' and 2 or 3,
    function(i) U.stack[#U.stack] = { HT[i] } end)
end
scr.clinic = function()
  local h, t = hero(), Hero.town()
  local ill = h.ill
  local b = { { 'h', L('Здоровье', 'Health') }, htabs('clinic'), { 'bar', L('Здоровье', 'Health'), h.health },
    { 't', (ill and (ill.sev == 2 and L('Тяжёлая болезнь', 'Severe illness') or L('Лёгкое недомогание', 'Mild illness') .. F(L(' · на поправку ещё {1} дн.', ' · recovering, {1} d'), math.max(1, ill.len - ill.days))) or L('Вы не больны', 'You are not ill')) },
    { 's', Town.name(t) .. ': ' .. (shut() or L('Приём открыт (врач дежурит)', 'Admissions open (doctor on duty)')) } }
  local function home() S.save(); U.home('hero') end
  -- the patient is told how a doctor is paid when the purse is thin
  local bill = S.Money and S.Money.bill and S.Money.bill() or 0
  b[#b + 1] = { 's', (bill > 0 and F(L('Долг больнице: {1}. ', 'Hospital bill: {1}. '), S.money(bill)) or '')
    .. L('Не хватит на руках: доплатят со счёта, остальное запишут в долг больнице.', 'Short of cash: the rest comes from the account, then goes on the hospital bill.') }
  if Town.has(t, 'heal1') then
    b[#b + 1] = btn('doctor', nil, L('К врачу', 'See a doctor'))
    b[#b + 1] = btn('queue')
    if h.inj and not h.inj.c then b[#b + 1] = btn('cast') end
  end
  if ill and Town.has(t, 'medicine') then b[#b + 1] = btn('medicine') end
  if Town.has(t, 'heal2') then b[#b + 1] = btn('ward', nil, nil, home) end
  local doc = not Town.has(t, 'heal1') and doctorFrom()
  if doc then b[#b + 1] = btn('calldoc', nil, F(L('Вызвать врача из города {1}', 'Send for the doctor of {1}'), Town.name(doc))) end
  b[#b + 1] = { 'gap', 8 }
  b[#b + 1] = { 't', Town.has(t, 'heal1') and L('Другие больницы рядом', 'Other hospitals nearby') or L('Съездить к врачу', 'Go to a doctor') }
  local near = B.near('heal1')
  local weak = ill and ill.sev == 2 or h.health <= 35
  for _, e in ipairs(near) do
    b[#b + 1] = { 'b', Town.name(S.st.towns[e[2]]) .. ' · ' .. S.span(e[1]), function() U.go('trip', e[2]) end, weak and L('пешком опасно', 'walking is risky') or L('Маршрут', 'Route') }
  end
  if not near[1] then b[#b + 1] = { 's', L('Других открытых больниц не известно.', 'No other open hospitals are known.') } end
  return b
end
scr.body = function()
  local h = hero()
  local word, why = risk()
  local b = { { 'h', L('Здоровье', 'Health') }, htabs('body'), { 's', F(L('{1} лет · предел здоровья {2}', 'Age {1} · the most health {2}'), Hero.age(), Hero.top()) }, { 'bar', L('Здоровье', 'Health'), h.health },
    { 't', L('Риск умереть за год: ', 'Risk to die within a year: ') .. word .. '.' }, { 's', L('Из чего складывается: ', 'It is made of: ') .. why .. '.' }, { 'gap', 6 } }
  local n = #b
  local function add(x) b[#b + 1] = x end
  if h.ill then add(link((h.ill.sev == 2 and L('Тяжёлая болезнь', 'Severe illness') or L('Лёгкое недомогание', 'Mild illness')) .. L(': врач или лекарство', ': a doctor or medicine'), 'clinic')) end
  local q = h.inj
  if q then
    add({ 't', T(DATA:get(q.k).n) .. F(L(' · заживёт через недель: {1}', ' · heals in weeks: {1}'), q.w) .. (q.c and L(' · лечат', ' · treated') or '') })
    if not q.c then add(btn('cast')) end
  end
  local S3 = DATA:get('stage')
  for _, k in ipairs(AILS) do
    local e = h.ail and h.ail[k]
    if e and (e.v or e.s >= 2) then
      local d = DATA:get(k)
      local name = T(d.n)
      add({ 't', name .. ' · ' .. T(S3[e.s]) })
      if held(e) then add({ 's', F(L('притихла, ещё дней: {1}', 'quiet, days left: {1}'), e.h - S.st.day) })
      else
        add({ 's', T(d.s) })
        local no = A.can(A.by.cure, nil, k)
        add({ 'b', L('Лечить', 'Treat'), function()
          local cure, hold, die = odds(k, e.s)
          local O = DATA:get('odds')
          local function w(v) return T(O[v >= 80 and 1 or v >= 50 and 2 or v >= 20 and 3 or v > 0 and 4 or 5]) end
          U.go('ask', { name, S.cap(T(d.c)) .. ', ' .. S.money(price(k, e.s)) .. L('. Вылечит совсем: ', '. Cures it: ') .. w(cure) .. L('; утихнет на полгода: ', '; quiet for half a year: ') .. w(math.min(100 - cure, hold))
            .. (die > 0 and L('. На столе умирают: ', '. Deaths on the table: ') .. (die >= 5 and L('бывает', 'it happens') or L('редко', 'seldom')) or '') .. '.' .. (h.cash < price(k, e.s) and L(' На руках не хватает: доплатят со счёта, остальное запишут в долг больнице.', ' Short of cash: the account pays the rest, then the hospital bill.') or ''), L('Лечиться', 'Treat it'),
            function() A.run(A.by.cure, nil, k); if h.dead then S.forget(); U.home('dead') end end })
        end, S.money(price(k, e.s)), no })
      end
    end
  end
  if #b == n then add({ 't', L('Вы ничего не чувствуете. Это хорошо, но некоторые болезни сначала молчат: раз в год стоит пройти осмотр.', 'You feel nothing. Good, but some illnesses are silent at first: have a check-up once a year.') }) end
  add({ 'gap', 6 })
  -- the body part by part (41_body): two columns, the part and its state; then what it closes
  local BP = S.BodyParts
  add({ 't', L('Тело', 'The body') })
  for _, l in ipairs(BP.lines(h)) do add({ 'r', l[1], l[2] }) end
  local shut = BP.closed(h)
  if shut ~= '' then add({ 's', L('Нельзя: ', 'Closed: ') .. shut .. '.' }) end
  if h.exam then add({ 's', F(L('Последний осмотр дней назад: {1}', 'Last check-up, days ago: {1}'), S.st.day - h.exam) }) end
  add(btn('exam'))
  return b
end
-- one page, four tabs: the gauge, why it is so and what helps right here
scr.care = function(k)
  local h, t = hero(), Hero.town()
  k = k or (h.health <= 50 and 1 or h.food <= 30 and 3 or h.energy <= 30 and 2 or 4)
  local C = DATA:get('care')
  local v = ({ h.health, h.energy, h.food, h.mood })[k]
  local g = U.tabs({ T(C[1][1]), T(C[2][1]), T(C[3][1]), T(C[4][1]) }, k, function(i) U.stack[#U.stack][2] = i end)
  local b = { { 'h', L('Здоровье', 'Health') }, htabs('care'), g, { 'bar', k == 4 and L('Настроение', 'Spirits') or T(C[k][1]), v }, { 's', T(C[k][2]) }, { 't', L('Что поможет сейчас:', 'What helps now:') } }
  local function add(id) local a = A.by[id]; if a and (not a.tag or Town.has(t, a.tag)) then b[#b + 1] = btn(id) end end
  local ids = ({ 'medicine stroll bedday', 'nap coffee bedday', 'snack meal dine guest buy_food', 'walk drink wash dine stroll bedday' })[k]
  for id in ids:gmatch('%S+') do add(id) end
  if k == 2 then b[#b + 1] = link(L('Лечь спать прямо сейчас', 'Go to bed right now'), 'home') end
  if k == 4 then b[#b + 1] = link(L('К людям: беседа', 'Talk to people'), 'people') end
  return b
end
scr.temper = function()
  local have = B.temper().have
  local b = { { 'h', L('Характер', 'Character') }, { 's', L('что сделала из вас жизнь', 'what life has made of you') } }
  for _, k in ipairs(TRAITS) do
    if have[k] then
      local d = KIND:get(k)
      b[#b + 1] = { 'r', T(d.n), tostring(have[k]) }
      b[#b + 1] = { 's', T(d.d) }
    end
  end
  table.insert(b, 3, { 't', #b > 2 and L('Черты приходят сами, из того, что вы прожили. Больше пяти в одном человеке не помещается.', 'Traits come by themselves, out of what you have lived. One person has room for five.')
    or L('Пока вы чистый лист. Годы бедности, дороги, тюрьма, доброта и чужие кошельки оставят след.', 'So far you are a blank sheet. Years of poverty, roads, prison, kindness and other people\'s purses will leave their mark.') })
  return b
end
-- all that is about oneself lies behind one door of Affairs; other modules add { pair, screen, shown() } to U.selfMore
U.selfMore = U.selfMore or {}
scr.self = function()
  local n = 0
  for _ in pairs(B.temper().have) do n = n + 1 end
  local b = { { 'h', L('О себе', 'About me') }, { 's', Hero.name() }, link(F(L('Характер: черт {1} из 5', 'Character: traits {1} of 5'), n), 'temper'), link(L('Здоровье', 'Health'), 'body'),
    link(L('Как себя привести в порядок', 'How to put yourself right'), 'care'), link(L('Ремёсла', 'Crafts'), 'crafts'), link(L('Привычки', 'Habits'), 'habits') }
  for _, e in ipairs(U.selfMore) do if not e[3] or e[3]() then b[#b + 1] = link(T(e[1]), e[2]) end end
  return b
end
table.insert(U.dealsMore, { {'О себе','About me'}, 'self' })
table.insert(U.dealsMore, { {'Самочувствие','How you feel'}, 'body' })

-- ================================================================ the days and the weeks
function B.clocks()
  local h = hero()
  h.bd = h.bd or { next = S.st.day + 200 + rnd(300), seen = {}, care = {} }
  return h.bd
end
-- An evening class before the night; after it, what the body has to say. The first trouble stops the run of days
local night0 = Hero.night
function Hero.night(where)
  local h, wd = hero(), S.weekday()
  local c, tired = h.course, h.energy
  if c and wd >= 2 and wd <= 4 and not h.jail and not h.army then
    if where ~= 'ward' and (c.kind > 3 or h.town == c.town and offer(Hero.town(), c.lv)) and h.energy >= 14 and not (h.ill and h.ill.sev == 2) then lesson(h)
    else c.miss = c.miss + 1 end
  end
  night0(where)
  if h.dead then return end
  local bd, day = B.clocks(), S.st.day
  -- an injury and an illness that has woken up take the strength of the new day
  if h.inj then h.energy = math.max(0, h.energy - 5 * h.inj.g) end
  for _, e in pairs(h.ail or {}) do if e.s >= 2 and not held(e) then h.energy = math.max(0, h.energy - (e.s == 3 and 10 or 4)) end end
  if S.winter() and rnd(100000) <= S.risk(30 * (tired < 30 and 16 or 10) // 10 * (Hero.age() > 60 and 5 or 2) // 2) then
    B.stop = B.hurt(rnd(2) == 1 and 'leg' or 'arm', { 'Гололёд, крыльцо, три ступеньки.', 'Ice, a porch, three steps.' }, 'cold')
  end
  if rnd(1000000) <= S.risk(2) then return B.kill('luck', DATA:get('luck')[rnd(4)]) end
  -- a gauge at the edge: the game speaks first
  if h.jail or h.army or Scene.waiting() > 0 or day - (bd.any or -99) < 4 then return end
  for _, k in ipairs{ 1, 4, 3, 2 } do
    local low = k == 1 and h.health <= 35 or k == 4 and h.mood <= 25 or k == 3 and h.food <= 25 and h.stock == 0 or k == 2 and tired <= 18
    if low and day - (bd.care[k] or -99) >= 12 and Scene.push('care_' .. k, {}) then
      bd.care[k], bd.any = day, day
      return
    end
  end
end
-- of ten thousand a year: the chance to catch an illness that stays
local function yearly(h, k)
  local a, low = Hero.age(), h.mood < 35
  if k == 'heart' then return (a < 40 and 10 or a < 55 and 90 or a < 70 and 280 or 500) * (200 - h.mood) // 100
  elseif k == 'tb' then return (S.year() < 1950 and 110 or 25) * (h.clean < 20 and 16 or 10) // 10 * (h.home and 1 or 3) * (S.BodyParts.get(h, 'lungs') + 1) * (h.food < 35 and 16 or 10) // 10
  elseif k == 'ulcer' then return 30 * (low and 5 or 2) // 2 * (h.food < 40 and 2 or 1)   -- about one in ten over a life, more for the hungry and the gloomy
  elseif k == 'tumor' then return a < 40 and 4 or a < 60 and 90 or 260
  elseif k == 'sugar' then return a < 40 and 12 or 110 end
  return (a >= 50 and 300 or 40) + (h.job and h.job.tier == 1 and 250 or 0)
end
S.on('week', function()
  local h, day = hero(), S.st.day
  if h.dead then return end
  local bd, q = B.clocks(), h.inj
  if q then
    local old = S.year() < 1943
    if not q.c and (q.k == 'cut' or q.k == 'burn') and not (h.ill and h.ill.sev == 2) and rnd(100) <= (old and 14 or 6) then
      h.ill = { sev = 2, days = 0, len = 6 }
      tell({ 'Рана воспалилась. Нужен врач.', 'The wound is infected. You need a doctor.' })
    elseif not q.c and q.k == 'cut' and h.ill and h.ill.sev == 2 and rnd(100) <= (old and 16 or 5) then
      B.maim(rnd(2) == 1 and 'arm' or 'leg', { 'Рану запустили. Хирург выбрал жизнь.', 'The wound was neglected. The surgeon chose life.' })
    end
    q.w = q.w - 1
    if q.w <= 0 then
      h.inj = nil
      local n = q.k == 'leg' and 2 or q.k == 'arm' and 3
      if not q.c and n and rnd(100) <= 30 then
        h.stats[n] = math.max(1, h.stats[n] - 1)
        tell({ '{1}: срослось криво. {2} -1.', '{1}: it healed badly. {2} -1.' }, DATA:get(q.k).n, Hero.STATS[n][1])
      else tell({ '{1}: зажило.', '{1}: healed.' }, DATA:get(q.k).n) end
    end
  end
  -- old age comes to everybody: every week after fifty, sooner to a worn body
  if rnd(48000) <= S.risk(ageRisk()) then
    local old = Hero.age() >= 65
    return B.kill(old and 'age' or 'heart', old and { 'Во сне, в своей постели. На столе остался недопитый чай.', 'In your sleep, in your own bed. A cup of tea was left unfinished.' }
      or { 'Сердце остановилось на ходу, посреди обычного дня.', 'The heart stopped in the middle of an ordinary day.' })
  end
  for _, k in ipairs(AILS) do
    local e = h.ail and h.ail[k]
    if not e then
      local risk=yearly(h,k)
      if h.pred==k and ((h.stress or 0)>=60 or h.food<30) then risk=risk+risk//2 end
      if rnd(480000) <= S.risk(risk) then B.catch(k) end
    elseif held(e) then    -- quiet for half a year
    elseif e.s == 3 then
      local d = DATA:get(k)
      Hero.fx({ health = -1 }, k)
      if rnd(1000) <= S.risk(d.d) then return B.kill(k, { 'Болезнь была дольше вас, но ненамного.', 'The illness outlived you, but not by much.' }) end
    elseif rnd(1000) <= (k == 'tumor' and 40 or 13) then
      local d = DATA:get(k)
      e.s, e.v = e.s + 1, true
      tell({ '{1}: {2}. {3}', '{1}: {2}. {3}' }, d.n, d.s, e.s == 3 and { 'Это уже опасно для жизни.', 'This is now dangerous.' } or { 'Стоит показаться врачу.', 'You should see a doctor.' })
    end
  end
  -- a page where a minute decides, a few times in a life
  if day >= bd.next and not h.jail and not h.army then
    local heart = h.ail and h.ail.heart
    local l = {}
    for id in ('b_side b_gas b_river b_mush b_dog b_roof b_bone'):gmatch('%S+') do
      local at = bd.seen[id]
      if id == 'b_side' and S.BodyParts.get(h, 'appendix') == 0 and rnd(80) == 1 or id ~= 'b_side' and (not at or day - at > 6720) then l[#l + 1] = id end
    end
    local id = heart and heart.s >= 2 and not held(heart) and rnd(3) == 1 and 'b_heart' or not heart and Hero.age() >= 48 and rnd(9) == 1 and 'b_heart' or l[1] and S.Self.choose(l)
    if not id then bd.next = day + 60 elseif Scene.push(id, {}) then bd.seen[id], bd.next = day, day + 900 + rnd(900) end   -- a few times in a life (about ten in fifty years), the same page once in twenty years
  end
  temperWeek(h)
  -- the employer who paid for the course is owed eight weeks of work
  local bond = h.bond
  if bond then
    local job, t = h.job, S.st.towns[bond.town]
    if job and job.town == bond.town and job.plot == bond.plot then
      bond.w = bond.w - 1
      if bond.w <= 0 then h.bond = nil end
    else
      h.bond = nil
      if Town.isOpen(t, bond.plot) then
        local sum = math.min(h.cash, bond.fee * bond.w // 8)
        S.pay('hero', { t.id, Town.at(t, bond.plot).pub and 'gov' or 'biz' }, sum, 'study')
        S.news({ 'Целевой договор расторгнут: вернули {1}.', 'Tuition bond broken: paid back {1}.' }, 0, S.money(sum))
      end
    end
  end
end)
-- the roll of old age is made every week here, so the one of the new year is taken back
local year0 = Hero.newYear
function Hero.newYear()
  local h = hero()
  local health, hurt = h.health, h.hurt
  year0()
  if h.health == 0 and health > 0 and h.hurt.age == 100 then h.health, h.hurt = health, hurt end
end
-- "live a week" stops at the first thing that asks for a decision
local D = S.Day
local one = D.one
function D.one() if not B.stop and Scene.waiting() == 0 then one() end end
