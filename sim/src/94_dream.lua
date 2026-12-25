-- The hero's inner life (the old game: src/58_dream.lua, 66_opus.lua, 64_secret.lua). The dream of a life: four
-- chapters with conditions taken from this world, a turning page after each and an ending of three kinds. The work of
-- a life: five steps over years, judged once, with royalties after. A secret from the past: three clues come by
-- themselves over the years, then the last page. The words are the old ones and lie in the data section;
-- what an answer does is data read by one function, fx(). A dollar of the old game is forty cents here.
-- Money: what is put aside for the dream waits in the world's account and comes back from it; what a chapter costs
-- goes to the builders of the home town; prizes and finds come from the people of the town, then from the country;
-- the royalties of a finished work come from the country.
-- State: S.st.dr = { d0 the hero's day0, past { {dream, ending} }, free (day), ask,
--   d dream { k, ch 1..4, pr 0..100, fund cents, q 0..100, p person {f n s age}, home, c town of the clue, since, rest,
--     did, auto, st 1..3 the ending, e the day it ended, need cents },
--   o work { k, st 1..5, pr, q, did, auto, turn day, fin 1..3, inc cents a week, left weeks },
--   z secret { k, n clues 0..4, q understood, p person, nx next day, fin 1..3, none, w the day it may begin } }
local S = Sim
local L, U, Hero, Town, P, Scene, W, rnd = S.L, S.U, S.Hero, S.Town, S.People, S.Scene, S.W, S.rnd
local clamp, min, max, T = S.clamp, math.min, math.max, S.T
local function hero() return S.st.hero end
local function day() return S.st.day end

-- The deck, by number: 1-6 the dreams { id, t, x, cost, last, w calm work, b { bold work, quality }, ch { { title, text,
-- conditions } } }; 7-30 the turning pages (2 + dream * 4 + chapter), answers { label, { quality, base, q ok, q no,
-- fx ok, fx no }, text ok, text no }; 31-36 the endings of each dream; 37 their titles; 38 39 the answers to a bitter
-- and to a good ending; 40 the question in youth; 41 the dust; 42 the words of the conditions and of chances;
-- 43-48 the works { c crafts, cn their names, t, x, s steps, r results }; 49-53 their pages (48 + step);
-- 54-57 the secrets { t, x, s }; 58 empty (the old search by hand is not ported); 59-74 their pages (54 + secret * 4 + n:
-- three clues, then the last); 75 the first names of people
-- (men, then women) in two Russian cases, "вместо Ивана", "уговорить Ивана"; 76 lines for the papers. Answers of the other pages: { label, c = { quality or 0, base, needs understanding },
-- y what it does, n what it does when the chance fails }
local D = S.data({
  { id = 'th', t = {'Свой театр','A theatre of my own'}, x = {'Двести мест, красный занавес и город, который перестал скучать. Нужны деньги, люди и имя.','Two hundred seats, a red curtain and a town that is no longer bored. It takes money, people and a name.'}, cost = 2500,
    w = {'Репетировать с труппой','Rehearse with the company'}, b = { {'Сыграть прямо на площади','Play right in the square'}, 5 }, ch = {
    { {'Сарай с занавесом','A barn with a curtain'}, {'Труппа репетирует в сарае. {n} играет короля, козу и погоду.','The company rehearses in a barn. {n} plays the king, the goat and the weather.'}, { {'pals', 3}, {'fund', 80} } },
    { {'Разрешение','Permission'}, {'Управа спрашивает, зачем городу театр, если есть баня. Нужно, чтобы вас знали.','The town hall asks why a town needs a theatre when it has a bath house. People must know you.'}, { {'fame', 25}, {'fund', 220} } },
    { {'Стены','Walls'}, {'Фундамент залит. Теперь каждая неделя ест кирпич и деньги.','The foundation is laid. Now every week eats bricks and money.'}, { {'fund', 1600} } },
    { {'Премьера','Opening night'}, {'Зал готов, билеты напечатаны. {n} третий день не может запомнить имя собственного героя.','The hall is ready, the tickets are printed. For three days {n} has failed to remember the name of the hero {he|she} plays.'}, { {'fund', 600}, {'home', 1} } } } },
  { id = 'br', t = {'Найти брата','Find my brother'}, x = {'Вас разлучили на вокзале, когда вам было семь. У вас половина фотографии и имя. Нужны дороги и терпение.','You were parted at a station when you were seven. You have half a photograph and a name. It takes travel and patience.'}, cost = 190,
    w = {'Писать в архивы и приюты','Write to archives and orphanages'}, b = { {'Расспрашивать на вокзалах','Ask around at stations'}, 5 }, ch = {
    { {'Половина фотографии','Half a photograph'}, {'На обороте штамп фотографа. Город прочитать можно, год нельзя. Брата зовут {n}.','There is a photographer\'s stamp on the back. The town can be read, the year cannot. Your brother\'s name is {n}.'}, { {'here', 1} } },
    { {'Приютская книга','The orphanage book'}, {'В приютской книге вырвана страница. Сторож помнит, куда увезли мальчиков.','A page is torn out of the orphanage book. The watchman remembers where the boys were taken.'}, { {'fund', 40}, {'here', 1} } },
    { {'Чужая фамилия','Another surname'}, {'Брата усыновили и переименовали. Ищете теперь не имя, а шрам над бровью.','Your brother was adopted and renamed. You are now looking not for a name but for a scar over an eyebrow.'}, { {'pals', 4}, {'fund', 60} } },
    { {'Последний адрес','The last address'}, {'Есть улица и дом. Вы третью неделю не решаетесь купить билет.','You have a street and a house. For three weeks you have not dared to buy the ticket.'}, { {'fund', 90}, {'here', 1} } } } },
  { id = 'ch', t = {'Стать чемпионом','Become champion'}, x = {'Пояс, который вы видели в витрине в детстве. Тело ждать не будет: после сорока двух поздно.','The belt you saw in a window as a child. The body will not wait: after forty-two it is too late.'}, cost = 330, last = 42,
    w = {'Бегать по утрам и бить мешок','Run in the mornings and hit the bag'}, b = { {'Спарринг с тем, кто сильнее','Spar with someone stronger'}, 2 }, ch = {
    { {'Подвал с грушей','A cellar with a bag'}, {'Тренера зовут {n}. {Он|Она} {посмотрел|посмотрела} на ваши руки и {вздохнул|вздохнула}.','The coach is called {n}. {He|She} looked at your hands and sighed.'}, { {'fight', 25}, {'fund', 20} } },
    { {'Первые победы','First wins'}, {'Имя пишут на афишах снизу, мелко. Надо, чтобы писали сверху.','Your name is at the bottom of the posters, in small print. It should be at the top.'}, { {'wins', 5}, {'fight', 40} } },
    { {'Большой зал','The big hall'}, {'За вами приехал человек в дорогом пальто. Соперники теперь настоящие.','A man in an expensive coat has come for you. The opponents are real now.'}, { {'wins', 14}, {'fund', 110} } },
    { {'Пояс','The belt'}, {'Бой назначен. Двенадцать раундов, полный зал и пояс в стеклянном ящике.','The fight is set. Twelve rounds, a full house and the belt in a glass case.'}, { {'fight', 60}, {'fit', 70}, {'fund', 200} } } } },
  { id = 'ho', t = {'Вернуть дом деда','Win back grandfather\'s house'}, x = {'Дом с башенкой отняли за долг, которого не было. Нужны бумаги, деньги и упрямство.','The house with a turret was taken for a debt that never existed. It takes papers, money and stubbornness.'}, cost = 1350,
    w = {'Рыться в старых бумагах','Dig through old papers'}, b = { {'Прийти к хозяину и спросить прямо','Go to the owner and ask outright'}, 5 }, ch = {
    { {'Ключ без двери','A key without a door'}, {'У вас дедов ключ. Замок сменили, хозяина зовут {n}.','You have your grandfather\'s key. The lock was changed; the owner is called {n}.'}, { {'fund', 50}, {'home', 1} } },
    { {'Расписка','The receipt'}, {'Долг был уплачен. Это помнят двое, и оба не любят судов.','The debt was paid. Two people remember it, and neither likes courts.'}, { {'pals', 4}, {'fund', 150} } },
    { {'Выкуп','The buyout'}, {'{n} {согласен|согласна} продать. Цену {назвал|назвала} такую, будто башенка золотая.','{n} agrees to sell, at a price as if the turret were gold.'}, { {'fund', 900} } },
    { {'Крыша и печь','Roof and stove'}, {'Дом ваш и протекает. Голуби уходить отказались.','The house is yours, and it leaks. The pigeons refuse to leave.'}, { {'fund', 250}, {'home', 1} } } } },
  { id = 'ex', t = {'Имя на карте','A name on the map'}, x = {'На карте есть белое пятно. Там гора, до которой никто не дошёл. Нужны ноги, здоровье и снаряжение.','There is a blank spot on the map. A mountain stands there that nobody has reached. It takes legs, health and equipment.'}, cost = 1250,
    w = {'Изучать карты и ходить в горы','Study maps and walk in the hills'}, b = { {'Зимний переход налегке','A winter march travelling light'}, 2 }, ch = {
    { {'Белое пятно','A blank spot'}, {'Проводника зовут {n}. {Он|Она} там был{|а} и говорит об этом неохотно.','The guide is called {n}. {He|She} has been there and speaks of it unwillingly.'}, { {'seen', 5}, {'fund', 60} } },
    { {'Снаряжение','Equipment'}, {'Палатки, верёвки, сухари и две скрипки. Вторую скрипку никто не признаёт.','Tents, ropes, rusks and two violins. Nobody admits to the second violin.'}, { {'fund', 390}, {'fit', 60} } },
    { {'Первая попытка','The first attempt'}, {'Вас остановит погода, это знают все. Надо увидеть, где именно.','The weather will stop you, everybody knows that. The point is to see where.'}, { {'seen', 12}, {'craft', 35} } },
    { {'Вершина','The summit'}, {'Осталось шестьсот метров, которых нет ни на одной карте.','Six hundred metres are left that are on no map.'}, { {'fund', 800}, {'fit', 75} } } } },
  { id = 'fo', t = {'Посадить лес','Plant a forest'}, x = {'За городом пустырь, где сорок лет ничего не растёт. Денег почти не нужно, нужны годы.','Outside the town lies a waste where nothing has grown for forty years. It takes hardly any money, but it takes years.'}, cost = 90,
    w = {'Сажать и поливать','Plant and water'}, b = { {'Звать на посадку весь город','Call the whole town to plant'}, 5 }, ch = {
    { {'Сто саженцев','A hundred saplings'}, {'Лесник {n} дал{|а} саженцы и совет: «Не разговаривайте с ними при козах».','The forester, {n}, gave you saplings and advice: "Do not talk to them in front of goats."'}, { {'fund', 10}, {'home', 1} } },
    { {'Первая зима','The first winter'}, {'Половина замёрзла. Вторая половина делает вид, что замёрзла.','Half of them froze. The other half pretend to have frozen.'}, { {'days', 300}, {'fund', 30} } },
    { {'Выше человека','Taller than a man'}, {'Прилетел первый дятел. Осмотрел работу, постучал, остался.','The first woodpecker came. It inspected the work, knocked and stayed.'}, { {'days', 900}, {'pals', 3} } },
    { {'Тень','Shade'}, {'По лесу ходят люди и говорят «наш». На опушке вбит колышек с номером участка.','People walk in the forest and call it "ours". At the edge stands a peg with a plot number.'}, { {'fame', 15}, {'days', 900}, {'fund', 50} } } } },
  { t = {'Гастролёры','Visiting players'}, x = {'В городе столичная труппа. Их режиссёр предлагает: ваши актёры идут к нему, а вам он платит отступное. {n} молчит и смотрит в пол.','A company from the capital is in town. Its director offers to take your actors and pay you off. {n} says nothing and looks at the floor.'}, o = {
  { {'Отказать и сыграть лучше них','Refuse and play better than they do'}, { 5, 25, 14, -8, { fame = 6, mood = 8 }, { stress = 8 } }, {'Зал ушёл к вам в антракте. Вместе с их суфлёром.','The audience moved to you at the interval, along with their prompter.'}, {'Зрителей было одиннадцать. Один спал, но аплодировал.','There were eleven people. One slept but applauded.'} },
  { {'Попросить взамен декорации','Ask for their scenery instead'}, { 4, 30, 8, -3, { fund = 40 }, {} }, {'Вам достались лес, дворец и полторы луны.','You got a forest, a palace and a moon and a half.'}, {'Достался занавес. С дырой, через которую смотрят только на вас.','You got a curtain, with a hole through which one sees only you.'} },
  { {'Отпустить, кто хочет','Let those go who wish to'}, { 0, 0, -6, 0, { fund = 90, mood = -6 } }, {'Ушли двое. {n} {остался|осталась} и больше об этом не {говорил|говорила}.','Two left. {n} stayed and never spoke of it again.'} } } },
  { t = {'Цензор','The censor'}, x = {'Чиновник прочёл пьесу и вычеркнул слово «свобода». Потом слово «суп». «На всякий случай».','An official read the play and crossed out the word "freedom". Then the word "soup". "To be on the safe side."'}, o = {
  { {'Играть, как написано','Play it as written'}, { 6, 20, 16, -12, { fame = 10 }, { fame = 4, fund = -60 } }, {'На слове «суп» встал весь зал.','At the word "soup" the whole house rose.'}, {'Театр закрыли на месяц и оштрафовали. Очередь за билетами выросла.','You were closed for a month and fined. The queue for tickets grew.'} },
  { {'Заменить слово паузой','Replace the word with a pause'}, { 4, 30, 10, 0, { mood = 8 }, {} }, {'Пауза вышла такой длинной, что её поняли все, кроме чиновника.','The pause was so long that everybody understood it except the official.'}, {'Зрители решили, что актёр забыл текст. Подсказывали хором.','The audience thought the actor had forgotten the line and prompted in chorus.'} },
  { {'Поставить комедию про козу','Put on a comedy about a goat'}, { 0, 0, -8, 0, { fund = 120 } }, {'Коза имела успех и требует отдельную гримёрку.','The goat was a success and wants a dressing room of its own.'} } } },
  { t = {'Подрядчик','The contractor'}, x = {'Подрядчик пропал вместе с балками для крыши. Осень, стены стоят под дождём. В кафе говорят, что строил он дачу прокурору.','The contractor vanished with the roof beams. It is autumn and the walls stand in the rain. They say in the cafe that he was building a summer house for the prosecutor.'}, o = {
  { {'Найти его и вернуть балки','Find him and bring the beams back'}, { 3, 25, 12, -8, { fund = 150 }, { health = -8, stress = 8 } }, {'Балки вернули ночью, с извинениями и верандой.','The beams came back at night, with apologies and a veranda.'}, {'Его сторожевая собака прочла ваши намерения первой.','His watchdog was the first to read your intentions.'} },
  { {'Позвать город на стройку','Call the town to build'}, { 5, 20, 18, -5, { fame = 10, mood = 10 }, { energy = -20 } }, {'Пришли двести человек. У каждого теперь есть свой кирпич, и он помнит какой.','Two hundred came. Each has a brick of his own now and remembers which.'}, {'Пришли девять. Зато с гармонью.','Nine came. They did bring an accordion.'} },
  { {'Накрыть брезентом и ждать весны','Cover it with canvas and wait for spring'}, { 0, 0, -5, 0, { stress = 5 } }, {'Весной в зале нашли грибы. Съедобные.','In spring there were mushrooms in the hall. Edible ones.'} } } },
  { t = {'За минуту до занавеса','A minute before the curtain'}, x = {'Полный зал. {n} сидит в гримёрке и говорит, что не выйдет: {он|она} {забыл|забыла} всё, включая алфавит.','A full house. {n} sits in the dressing room and will not go on: {he|she} has forgotten everything, the alphabet included.'}, o = {
  { {'Выйти на сцену вместо {g}','Go on yourself instead of {n}'}, { 5, 18, 20, -10, { fame = 10 }, { stress = 10 } }, {'Вы играли короля, козу и погоду. Погода удалась особенно.','You played the king, the goat and the weather. The weather was especially good.'}, {'Вы вышли, поклонились и забыли, что дальше. Поклонились ещё раз.','You went on, bowed and forgot what came next. You bowed again.'} },
  { {'Сесть рядом и вспомнить сарай','Sit down and talk about the barn'}, { 5, 35, 16, -4, { mood = 10 }, {} }, {'«Козу помнишь?» {Он|Она} {засмеялся|засмеялась} и {пошёл|пошла}.','"Remember the goat?" {He|She} laughed and went.'}, {'Занавес задержали на час. Буфет сделал годовую выручку.','The curtain was an hour late. The buffet took a year\'s money.'} },
  { {'Объявить замену спектакля','Announce another play'}, { 0, 0, -10, 0, {} }, {'Показали старую комедию. Смеялись, но ждали не этого.','You gave the old comedy. They laughed, but it was not what they had come for.'} } } },
  { t = {'Фотограф','The photographer'}, x = {'Фотограф стар и глух. Он помнит двоих детей на деревянной лошади и женщину, которая плакала. За вторую половину снимка просит рассказать, как всё было.','The photographer is old and deaf. He remembers two children on a wooden horse and a woman who cried. For the other half of the picture he asks you to tell him how it was.'}, o = {
  { {'Рассказать всё','Tell everything'}, { 0, 0, 12, 0, { stress = -8 } }, {'Он слушал глазами. На второй половине ваш брат держит вас за рукав.','He listened with his eyes. In the other half your brother is holding your sleeve.'} },
  { {'Искать снимок в архиве, пока он спит','Search his files while he sleeps'}, { 3, 25, 6, -10, {}, { mood = -8 } }, {'Нашли адрес приюта. Старик, кажется, не спал.','You found the orphanage\'s address. The old man, it seems, was not asleep.'}, {'Полка упала. Стеклянные лица лежали по всему полу.','The shelf fell. Glass faces lay all over the floor.'} } } },
  { t = {'Сторож','The watchman'}, x = {'Сторож приюта просит денег за память. Рядом стоит бывшая нянька и качает головой: не верьте.','The orphanage watchman wants money for his memory. A former nurse stands by and shakes her head: do not believe him.'}, o = {
  { {'Заплатить сторожу','Pay the watchman'}, { 6, 15, 8, -10, {}, { fund = -15 } }, {'Он привёл вас к журналу, спрятанному в печи. Печь не топили сорок лет.','He led you to a ledger hidden in a stove that had not been lit for forty years.'}, {'Город он назвал верно. Страну другую.','He named the right town in the wrong country.'} },
  { {'Пить чай с нянькой','Have tea with the nurse'}, { 5, 30, 14, 0, { mood = 6 }, {} }, {'Она сама пришивала ему пуговицу. И помнит фамилию семьи.','She sewed on his button herself. And she remembers the family\'s name.'}, {'Она рассказала про всех мальчиков. Про вашего меньше всех: он всё время молчал.','She told you about all the boys, and least about yours: he never spoke.'} } } },
  { t = {'Самозванец','The impostor'}, x = {'Пришёл человек со шрамом над бровью. Он плачет, обнимает вас и просит в долг. Шрам свежий.','A man with a scar over his eyebrow has come. He cries, embraces you and asks for a loan. The scar is fresh.'}, o = {
  { {'Спросить про деревянную лошадь','Ask about the wooden horse'}, { 4, 35, 14, -8, { mood = -4 }, { fund = -40 } }, {'«Какую лошадь?» Он ушёл, а на столе остался конверт: настоящий брат писал ему когда-то.','"What horse?" He left, and an envelope stayed on the table: the real brother once wrote to him.'}, {'Он угадал. Утром не было ни его, ни копилки.','He guessed. In the morning he was gone, and so was some of the money.'} },
  { {'Накормить и отпустить','Feed him and let him go'}, { 0, 0, 8, 0, { mood = 6, fund = -10 } }, {'Он доел и назвал улицу. «Он добрый. Он мне тоже супу дал».','He finished eating and named a street. "He is kind. He gave me soup too."'} } } },
  { t = {'Калитка','The gate'}, x = {'Дом, калитка, во дворе деревянная лошадь. Мужчина чинит ей ногу и не оборачивается. У вас обе половины фотографии.','A house, a gate, a wooden horse in the yard. A man is mending its leg and does not turn round. You have both halves of the photograph.'}, o = {
  { {'Позвать его детским именем','Call him by the childhood name'}, { 0, 0, 14, 0, { stress = -10 } }, {'Молоток остановился в воздухе.','The hammer stopped in mid-air.'} },
  { {'Молча положить фотографию на забор','Lay the photograph on the fence'}, { 6, 40, 18, 2, {}, {} }, {'Он приложил к ней свою. У него, оказывается, была третья часть: мама.','He put his own piece beside it. There was a third part, it turned out: your mother.'}, {'Ветер унёс одну половину. Ловили вместе, ещё не зная, что вместе.','The wind took one half. You chased it together, not yet knowing it was together.'} },
  { {'Постоять и уйти до завтра','Stand there and come back tomorrow'}, { 0, 0, -12, 0, { stress = 10 } }, {'Назавтра вы пришли. Он уже знал: соседи описали человека, который час стоял у калитки.','You came the next day. He knew already: the neighbours had described a person who stood at the gate for an hour.'} } } },
  { t = {'Чужие перчатки','Somebody else\'s gloves'}, x = {'{n} достаёт из шкафа старые перчатки. «Мои. Бери. Только одно условие: никаких подвалов и никаких конвертов».','{n} takes an old pair of gloves from the cupboard. "Mine. Take them. One condition: no cellars and no envelopes."'}, o = {
  { {'Дать слово','Give your word'}, { 0, 0, 12, 0, { mood = 8 } }, {'Перчатки велики. {n} {сказал|сказала}: «Дорастёшь».','The gloves are too big. {n} said: "You will grow into them."'} },
  { {'Честно сказать, что нужны деньги','Say honestly that you need money'}, { 5, 25, 8, -6, { fund = 40 }, {} }, {'{n} {нашёл|нашла} вам честную работу: вышибалой в библиотеке.','{n} found you honest work: bouncer at a library.'}, {'{n} {убрал|убрала} перчатки. Вернул{|а} их через месяц.','{n} put the gloves away. They came back a month later.'} } } },
  { t = {'Сломанная рука','A broken hand'}, x = {'За неделю до важного боя что-то хрустнуло. Врач говорит: два месяца. {n} говорит: решай сам<|а>.','A week before an important fight something cracked. The doctor says two months. {n} says: you decide.'}, o = {
  { {'Выйти и драться одной','Go out and fight with one hand'}, { 2, 5, 20, -14, { fame = 12, health = -10 }, { health = -20 } }, {'Левая оказалась не хуже. Она давно просила слова.','The left turned out no worse. It had long been asking for a turn.'}, {'До третьего раунда вы держались. Дальше помнит только судья.','You lasted until the third round. Only the referee remembers the rest.'} },
  { {'Лечиться, сколько сказали','Heal for as long as it takes'}, { 0, 0, 8, 0, { health = 10, stress = -4 } }, {'Два месяца вы били только словами и стали опаснее.','For two months you hit only with words and became more dangerous.'} } } },
  { t = {'Человек в пальто','The man in the coat'}, x = {'«Один раз лечь, и будет тебе бой за пояс». На столе конверт толще, чем всё, что вы заработали кулаками. {n} стоит за дверью.','"Go down once, and you shall have your title fight." The envelope on the table is thicker than all your fists have earned. {n} stands behind the door.'}, o = {
  { {'Отодвинуть конверт','Push the envelope back'}, { 2, 35, 18, 4, { fame = 8, mood = 8 }, { health = -12 } }, {'Вам всё равно дали этот бой: публика потребовала.','You got the fight all the same: the public demanded it.'}, {'Ночью вас встретили трое. Утром вы тренировались.','Three men met you that night. In the morning you trained.'} },
  { {'Взять и лечь','Take it and go down'}, { 0, 0, -25, 0, { fund = 250, mood = -12 } }, {'{n} {видел|видела}. Ничего не {сказал|сказала}, только {забрал|забрала} свои перчатки.','{n} saw it and said nothing, only took the old gloves back.'} },
  { {'Взять и не лечь','Take it and stay on your feet'}, { 3, 10, 6, -18, { fund = 250 }, { health = -25, fund = -100 } }, {'Вы выиграли и уехали ночным поездом, в чужой шляпе.','You won and left by the night train in somebody else\'s hat.'}, {'Вас нашли раньше, чем поезд отошёл.','They found you before the train left.'} } } },
  { t = {'Двенадцатый раунд','The twelfth round'}, x = {'Обоим нечем дышать. В углу {n} говорит одно слово, но зал ревёт, и вы его не слышите.','Neither of you can breathe. In the corner {n} says one word, but the hall roars and you do not hear it.'}, o = {
  { {'Идти вперёд до гонга','Go forward until the gong'}, { 2, 20, 22, -8, { health = -12 }, { health = -18 } }, {'Он упал первым. Вы помогли ему встать, и зал встал тоже.','He fell first. You helped him up, and the hall rose too.'}, {'Упали оба. Он встал на секунду раньше.','You both fell. He got up a second sooner.'} },
  { {'Ждать его ошибки','Wait for his mistake'}, { 4, 22, 20, -6, { health = -6 }, { health = -10 } }, {'Он опустил правую. Вы ждали этого с подвала.','He dropped his right. You had waited for that since the cellar.'}, {'Он не ошибся. Бывает и такое.','He made no mistake. That happens too.'} } } },
  { t = {'Хозяин башенки','The owner of the turret'}, x = {'{n} сам{|а} открывает дверь вашим ключом: оказывается, подходит к чулану. «Там дедовы вещи. Заберите хоть их».','{n} opens a door with your own key: it fits the closet, as it turns out. "Your grandfather\'s things are in there. Take those at least."'}, o = {
  { {'Забрать и поблагодарить','Take them and say thank you'}, { 0, 0, 10, 0, { mood = 8 } }, {'В кармане дедова пальто лежала записка: «Расписка у часовщика».','In the pocket of his coat was a note: "The receipt is with the watchmaker."'} },
  { {'Осмотреть весь дом «случайно»','Look over the whole house "by accident"'}, { 3, 25, 12, -8, {}, { fame = -4 } }, {'На балке вырезано имя деда и год. Это пригодится в суде.','Grandfather\'s name and a year are carved in a beam. That will be useful in court.'}, {'Вас вывели через кухню. Пирог, впрочем, дали.','You were shown out through the kitchen. They did give you some pie.'} } } },
  { t = {'Суд о башенке','The turret case'}, x = {'Расписка нашлась, но чернила выцвели. Судья держит её над лампой. Противная сторона предлагает мировую.','The receipt was found, but the ink has faded. The judge holds it over a lamp. The other side offers a settlement.'}, o = {
  { {'Стоять до конца','Go on to the end'}, { 4, 20, 18, -10, { fund = 150, fame = 6 }, { fund = -80 } }, {'Над лампой проступила подпись. И пятно от дедова чая.','The signature came up over the lamp, and a stain of grandfather\'s tea.'}, {'Бумага загорелась. Судья извинился от имени лампы.','The paper caught fire. The judge apologised on behalf of the lamp.'} },
  { {'Согласиться на мировую','Accept the settlement'}, { 0, 0, 4, 0, { fund = 60 } }, {'Вам дали право выкупить дом первым. Деду бы не понравилось, но он бы подписал.','You got the right to buy the house first. Grandfather would not have liked it, but he would have signed.'} } } },
  { t = {'Другой покупатель','Another buyer'}, x = {'Гостиница предлагает за дом больше и хочет его снести. {n} мнётся: у {него|неё} внуки.','A hotel offers more for the house and wants to pull it down. {n} hesitates: there are grandchildren to think of.'}, o = {
  { {'Уговорить {v} не продавать на слом','Persuade {n} not to sell for demolition'}, { 5, 28, 16, -8, { mood = 8 }, { fund = -100 } }, {'{n} {провёл|провела} рукой по перилам и {вернул|вернула} гостинице задаток.','{n} ran a hand along the banister and sent the hotel its deposit back.'}, {'Пришлось доплатить. Перила того стоят.','You had to pay extra. The banister is worth it.'} },
  { {'Поднять шум в газете','Make a noise in the newspaper'}, { 6, 25, 12, -4, { fame = 10 }, { fame = 3 } }, {'«Башенка, которую помнит город». Гостиница нашла другое место.','"The turret the town remembers." The hotel found another place.'}, {'Статью поставили под рекламу той самой гостиницы.','The article ran under an advertisement for that very hotel.'} } } },
  { t = {'Первая ночь','The first night'}, x = {'Печь дымит, крыша держится, голуби договорились о верхнем этаже. В стену вмурована жестянка. Дедова рука на крышке: «Тому, кто вернётся».','The stove smokes, the roof holds, the pigeons have negotiated the top floor. A tin is walled into the chimney. Grandfather\'s hand on the lid: "For the one who comes back."'}, o = {
  { {'Открыть при всей родне','Open it with the family'}, { 0, 0, 16, 0, { mood = 12, stress = -10 } }, {'Внутри пуговицы, карамель и чертёж башенки с подписью «на глаз».','Buttons, a caramel and a drawing of the turret signed "by eye".'} },
  { {'Замуровать обратно для следующих','Wall it up again for those to come'}, { 0, 0, 20, 0, { mood = 10 } }, {'Вы добавили свою записку. Что в ней, не скажете никому.','You added a note of your own. You will tell nobody what it says.'} } } },
  { t = {'Условие проводника','The guide\'s terms'}, x = {'{n} {согласен|согласна} вести, но просит взять {его|её} племянника. Племянник боится высоты и поёт.','{n} agrees to lead but asks you to take a nephew. The nephew is afraid of heights and sings.'}, o = {
  { {'Взять племянника','Take the nephew'}, { 6, 35, 14, -4, { mood = 8 }, { stress = 6 } }, {'Он первым услышал лавину. Высоты боится, а слух отличный.','He was the first to hear the avalanche. Afraid of heights, but a fine ear.'}, {'Он спел всё, что знал, к третьему дню. Потом начал сочинять.','By the third day he had sung all he knew. Then he began to compose.'} },
  { {'Отказать','Refuse'}, { 0, 0, -4, 0, {} }, {'{n} {кивнул|кивнула}. В этот день {он|она} больше не {шутил|шутила}.','{n} nodded and made no more jokes that day.'} } } },
  { t = {'Газета платит','The newspaper pays'}, x = {'Газета даст денег на поход, если вы назовёте гору в честь её владельца. Владелец весит сто сорок килограммов и никогда не был на улице зимой.','A newspaper will pay for the trip if you name the mountain after its owner, who weighs twenty-two stone and has never been outdoors in winter.'}, o = {
  { {'Отказаться','Refuse'}, { 0, 0, 12, 0, { mood = 6 } }, {'Тогда газета написала, что вы не дойдёте. Это помогло больше денег.','So the paper wrote that you would never get there. That helped more than money.'} },
  { {'Согласиться и взять деньги','Agree and take the money'}, { 0, 0, -14, 0, { fund = 400 } }, {'Он уже заказал карту и глобус.','He has already ordered a map and a globe.'} },
  { {'Пообещать ему ручей','Promise him a brook'}, { 5, 20, 8, -4, { fund = 180 }, {} }, {'Ручей его тронул. «Я в детстве пускал кораблики».','The brook touched him. "I used to sail paper boats."'}, {'Он хотел хотя бы реку.','He wanted a river at least.'} } } },
  { t = {'Буря на седле','A storm on the saddle'}, x = {'Третий день палатку держат руками. Сухарей на неделю, до вершины день. {n} смотрит на небо и молчит, а это плохой знак.','For the third day you hold the tent up by hand. Rusks for a week, the summit a day away. {n} looks at the sky and says nothing, which is a bad sign.'}, o = {
  { {'Повернуть назад','Turn back'}, { 0, 0, 10, 0, { stress = -4 } }, {'Через час там, где стояла палатка, не было ничего, даже склона.','An hour later there was nothing where the tent had stood, not even the slope.'} },
  { {'Идти к вершине','Make for the summit'}, { 2, 0, 18, -20, { fame = 10, health = -15 }, { health = -30 } }, {'До вершины не дошли, но увидели дорогу. Её не видел никто.','You did not reach the top, but you saw the way. Nobody had seen it before.'}, {'Вас несли вниз двое. Один из них был племянник, и он не пел.','Two people carried you down. One of them was the nephew, and he did not sing.'} },
  { {'Закопаться в снег и ждать','Dig into the snow and wait'}, { 1, 22, 14, -8, { health = -5 }, { health = -15 } }, {'Буря ушла сама. Вы слышали, как она хлопнула дверью.','The storm left by itself. You heard it slam the door.'}, {'Сухари кончились. Вторую скрипку сожгли, никто не возразил.','The rusks ran out. The second violin was burned and nobody objected.'} } } },
  { t = {'Последние метры','The last metres'}, x = {'Верёвка одна, воздуха мало. {n} останавливается в десяти шагах от вершины и пропускает вас вперёд.','One rope and little air. {n} stops ten steps from the summit and lets you go first.'}, o = {
  { {'Взойти вместе, за руку','Go up together, hand in hand'}, { 0, 0, 20, 0, { mood = 14 } }, {'На вершине было место ровно для двоих. И ворона.','There was room at the top for exactly two. And a crow.'} },
  { {'Выйти <первым|первой>','Go first'}, { 2, 40, 10, -6, { fame = 10 }, { health = -12 } }, {'Вы стояли выше всех. Было тихо и немного неловко.','You stood above everybody. It was quiet and slightly awkward.'}, {'Карниз обломился. {n} {удержал|удержала} верёвку и вас вместе с ней.','The cornice broke off. {n} held the rope, and you with it.'} } } },
  { t = {'Козы','Goats'}, x = {'Ночью пришли козы. Съели двадцать семь саженцев и табличку «Здесь будет лес». Хозяйка коз разводит руками: животные.','Goats came in the night. They ate twenty-seven saplings and the sign "A forest will be here". Their owner shrugs: animals.'}, o = {
  { {'Поставить изгородь с хозяйкой вместе','Build a fence together with the owner'}, { 5, 35, 14, 0, { trust = 4 }, { energy = -12 } }, {'Она держала колья, козы давали советы.','She held the stakes and the goats gave advice.'}, {'Изгородь вышла красивая. Козы ходят её смотреть.','It was a handsome fence. The goats come to look at it.'} },
  { {'Сторожить по ночам','Keep watch at night'}, { 2, 30, 10, -4, { energy = -10 }, { energy = -20, stress = 5 } }, {'Козы вас уважают. Саженцы, кажется, тоже.','The goats respect you. So do the saplings, it seems.'}, {'На пятую ночь вы уснули. Проснулись без шнурков.','On the fifth night you fell asleep. You woke up without shoelaces.'} } } },
  { t = {'Засуха','Drought'}, x = {'С мая ни капли. Река далеко, вёдер два. Лесник {n} считает листья и сбивается на слове «сухой».','Not a drop since May. The river is far and there are two buckets. The forester, {n}, counts leaves and stumbles over the word "dry".'}, o = {
  { {'Носить воду каждый день','Carry water every day'}, { 2, 28, 18, -2, { energy = -20 }, { energy = -25, health = -5 } }, {'Вы знаете каждое дерево по имени. Одно зовут как вас.','You know every tree by name. One is named after you.'}, {'Спасли треть. Именно эта треть потом и стала лесом.','A third was saved. It was that third that became the forest.'} },
  { {'Уговорить пожарных','Talk the firemen round'}, { 5, 22, 14, -6, { mood = 8 }, {} }, {'Пожарные полили лес и записали как учения.','The firemen watered the forest and wrote it down as a drill.'}, {'Они приехали, когда пошёл дождь.','They came when the rain started.'} } } },
  { t = {'Топор','An axe'}, x = {'Холодная зима. Вы застали в лесу человека с топором и санками. На санках сидит девочка в двух платках.','A cold winter. You caught a man in the forest with an axe and a sledge. On the sledge sits a girl in two shawls.'}, o = {
  { {'Отдать ему сухостой и дров на неделю','Give him dead wood for a week'}, { 0, 0, 16, 0, { fame = 5, mood = 8 } }, {'Весной он пришёл с лопатой. Девочка несла саженец.','In spring he came with a spade. The girl carried a sapling.'} },
  { {'Прогнать','Drive him away'}, { 0, 0, -10, 0, { mood = -8 } }, {'Деревья целы. Следы от санок видны были до марта.','The trees are safe. The sledge tracks could be seen until March.'} },
  { {'Срубить ему одну сосну <самому|самой>','Fell one pine for him yourself'}, { 0, 0, 8, 0, { energy = -12, mood = 2 } }, {'Вы выбрали ту, что звали как вас.','You chose the one named after you.'} } } },
  { t = {'Колышек','The peg'}, x = {'Здесь решили строить склад. На собрании сидит человек с планом, на плане ваш лес закрашен серым. Слово дают вам.','They have decided to build a warehouse here. At the meeting sits a man with a plan on which your forest is painted grey. You are given the floor.'}, o = {
  { {'Позвать всех в лес и говорить там','Invite everybody into the forest and speak there'}, { 5, 25, 22, -8, { fame = 12 }, {} }, {'Говорить не пришлось: был июнь.','There was no need to speak: it was June.'}, {'Половина заблудилась. Нашлись к вечеру, с грибами и сомнениями.','Half of them got lost. They were found by evening, with mushrooms and doubts.'} },
  { {'Показать бумаги и закон','Show papers and the law'}, { 4, 25, 16, -10, { fame = 5 }, {} }, {'По закону лес оказался лесом. До вас этого никто не проверял.','By law the forest turned out to be a forest. Nobody had checked before.'}, {'По бумагам леса нет. Дятел был против.','On paper there is no forest. The woodpecker disagreed.'} },
  { {'Отдать половину','Give up half'}, { 0, 0, -8, 0, {} }, {'Склад построили. Окна его выходят на деревья, и кладовщик по утрам молчит.','The warehouse was built. Its windows face the trees, and the storekeeper is silent in the mornings.'} } } },
  { {'Театр прогорел за сезон. В здании теперь склад соли. Но сторож по вечерам читает монологи, и акустика хорошая.','The theatre went under in a season. The building is a salt store now. But the watchman recites monologues in the evenings, and the acoustics are good.'}, {'Театр играет по субботам. Зал полон наполовину, зато всегда одними и теми же людьми, и они знают все роли.','The theatre plays on Saturdays. The house is half full, always with the same people, and they know all the parts.'}, {'Занавес поднимали семь раз. На восьмой зрители поднялись на сцену сами. Театр назвали вашим именем, и вы не успели отказаться.','There were seven curtain calls. At the eighth the audience climbed onto the stage. The theatre took your name before you could refuse.'} },
  { {'Брат выслушал, отдал фотографию и закрыл калитку. Через год пришла открытка без слов, с деревянной лошадью.','Your brother listened, gave the photograph back and shut the gate. A year later a card came with no words, only a wooden horse.'}, {'Вы пишете друг другу раз в месяц. Учитесь быть роднёй медленно, как чужому языку.','You write to each other once a month. You are learning to be family slowly, like a foreign language.'}, {'Он сказал: «Опоздал<|а> на поезд», и вы оба засмеялись, а потом нет. Теперь на праздники за столом не хватает стульев.','He said, "You missed the train," and you both laughed, and then you did not. Now there are not enough chairs at holidays.'} },
  { {'Пояс остался в ящике. Вы унесли с ринга сломанный нос и привычку вставать в шесть.','The belt stayed in its case. You took from the ring a broken nose and the habit of rising at six.'}, {'Судьи спорили час и дали ничью. Пояс вы держали в руках, он тяжелее, чем кажется.','The judges argued for an hour and called it a draw. You held the belt; it is heavier than it looks.'}, {'Пояс ваш. В той самой витрине теперь ваша фотография, и перед ней стоит мальчик.','The belt is yours. Your photograph is in that very window now, and a boy stands before it.'} },
  { {'Башенка рухнула в первую же осень. Вы живёте в том, что осталось, и ключ ни к чему не подходит.','The turret came down in the first autumn. You live in what is left, and the key fits nothing.'}, {'Дом стоит. Зимой живёте в двух комнатах, летом во всех, и голуби платят музыкой.','The house stands. You live in two rooms in winter and in all of them in summer, and the pigeons pay in music.'}, {'В окне башенки горит лампа, и старики на улице здороваются с домом. Ключ снова подходит к двери: замок вы сделали под него.','A lamp burns in the turret window, and old people greet the house. The key fits the door again: you had the lock made for it.'} },
  { {'Гору назвали. Не вами и не в вашу честь: вы не дошли, а следующий дошёл по вашим следам.','The mountain was named, not by you and not for you: you fell short, and the next one got there in your footsteps.'}, {'На карте появился ручей с вашим именем. Он маленький, зато впадает в настоящую реку.','A brook with your name appeared on the map. It is small, but it flows into a real river.'}, {'На новых картах гора носит ваше имя. В школе его пишут с ошибкой, и это и есть слава.','On the new maps the mountain bears your name. Schoolchildren misspell it, and that is what fame is.'} },
  { {'Склад построили. Одно дерево осталось у ворот, и [1915:подводы|грузовики] объезжают его, сами не зная почему.','The warehouse was built. One tree was left at the gate, and the [1915:carts|lorries] go round it without knowing why.'}, {'Лес маленький, его проходят за десять минут. Все проходят за час.','It is a small forest, ten minutes to walk through. Everybody takes an hour.'}, {'Лес внесли в карту. На опушке скамейка, на ней ничего не написано: все и так знают, чей он.','The forest was put on the map. There is a bench at its edge with no inscription: everybody knows whose it is.'} },

  { t = { {'Не так, как мечталось','Not as it was dreamed'}, {'Почти как мечталось','Almost as it was dreamed'}, {'Мечта сбылась','The dream came true'} } },
  { o = { { {'Всё равно стоило попробовать','It was worth trying all the same'}, y = { stress = -10, mood = 4, x = {'Вы повторили это вслух, и стало похоже на правду.','You said it aloud, and it began to sound true.'} } },
    { {'Больше ни о чём не мечтать','Dream of nothing more'}, y = { mood = -15, stress = -15, x = {'Ночью вам приснилось, что это не так.','That night you dreamed that it was not so.'} } } } },
  { o = { { {'Отпраздновать со всеми','Celebrate with everybody'}, y = { mood = 20, stress = -20, trust = 8, satiety = 20, x = {'Расходились под утро. Вы остались и долго смотрели.','They left towards morning. You stayed and looked for a long time.'} } },
    { {'Побыть с этим <одному|одной>','Be alone with it'}, y = { mood = 14, stress = -30, x = {'Тихо. Вот, оказывается, как это звучит.','Quiet. So that is how it sounds.'} } } } },
  { t = {'Чего вы хотите?','What do you want?'}, x = {'Вечер, крыша, город внизу зажигает окна. Старый сосед курит рядом и вдруг спрашивает: «А вообще? Не на завтра. На жизнь».','Evening, a roof, the town below lights its windows. An old neighbour smokes beside you and suddenly asks: "And in general? Not for tomorrow. For life."'},
    o = { { {'Выбрать мечту','Choose a dream'}, y = { ask = 1, x = {'Вы сказали вслух. Назад уже не взять.','You said it aloud. It cannot be taken back.'} } },
      { {'«Пока просто жить»','"Just to live, for now"'}, y = { mood = 5, x = {'«Тоже дело», сказал сосед. Мечту можно выбрать позже: «Дела», «Мечта».','"That is something too," said the neighbour. You can choose a dream later: Affairs, Dream.'} } } } },
  { t = {'Мечта пылится','The dream gathers dust'}, x = {'Вы искали спички и нашли папку. «{m}». Пять лет вы её не открывали. Пауков это устраивало.','You were looking for matches and found a folder. "{m}". You have not opened it for five years. The spiders did not mind.'},
    o = { { {'Сдуть пыль и взяться снова','Blow off the dust and begin again'}, y = { dust = 25, q = -6, stress = 5, x = {'Папка кашлянула вместе с вами. Дело +25.','The folder coughed along with you. Progress +25.'} } },
      { {'Положить обратно','Put it back'}, y = { dust = 0, q = -18, mood = -6, x = {'Спички вы так и не нашли.','You never did find the matches.'} } } } },
  { fund = {'Отложено на мечту','Saved for the dream'}, fame = {'Известность в г. ','Fame in '}, pals = {'Знакомых, доверие 35+','Friends, trust 35+'}, craft = {'Лучшее ремесло','Your best craft'},
    fight = {'Навык боя','Fighting skill'}, wins = {'Побед на ринге','Wins in the ring'}, seen = {'Поселений повидали','Settlements seen'}, here = {'Быть в городе ','Be in '}, home = {'Быть в городе ','Be in '},
    fit = {'Здоровье','Health'}, days = {'Прошло дней','Days gone by'},
    odds = { {'почти наверняка','almost certain'}, {'скорее да','likely'}, {'как повезёт','a toss-up'}, {'вряд ли','unlikely'}, {'почти без шансов','next to no chance'} } },

  { id = 'book', c = { 15, 13 }, cn = { {'журналистика','journalism'}, {'наука и школа','teaching and science'} }, t = {'Роман о дожде','A novel about rain'}, x = {'Книга, которую будут читать в поездах и класть под голову.','A book they will read on trains and put under their heads.'},
    s = { {'Первая фраза','The first sentence'}, {'Герой, который не слушается','A hero who will not obey'}, {'Середина, где все вязнут','The middle, where everybody gets stuck'}, {'Вычеркнуть лучшее','Cross out the best parts'}, {'Последняя точка','The last full stop'} },
    r = { {'Книгу купили одиннадцать человек. Девять из них, чтобы подпереть шкаф. Двое прочли и приходят к вам по четвергам.','Eleven people bought it. Nine of them to prop up a wardrobe. Two read it, and come to see you on Thursdays.'}, {'Критик написал: «Промокаешь». Это была похвала.','A critic wrote: "One gets wet." It was praise.'}, {'В день выхода пошёл дождь, и никто не раскрыл зонта. В поездах проезжают свои станции.','On the day it came out it rained, and nobody opened an umbrella. On trains people miss their stops.'} } },
  { id = 'clock', c = { 7, 3 }, cn = { {'часовщик-ювелир','watchmaker'}, {'слесарь-металлист','metalworker'} }, t = {'Часы с танцующим медведем','A clock with a dancing bear'}, x = {'Башенные часы. В полдень выходит медведь и танцует, в полночь только кланяется.','A tower clock. At noon a bear comes out and dances; at midnight he only bows.'},
    s = { {'Чертёж на скатерти','A drawing on the tablecloth'}, {'Семьсот шестерёнок','Seven hundred cogs'}, {'Медведь','The bear'}, {'Бой, от которого не вздрагивают','A chime that startles nobody'}, {'Поднять на башню','Up the tower'} },
    r = { {'Медведь вышел в полдень и застрял. Танцуют теперь голуби, вокруг него.','The bear came out at noon and got stuck. Now the pigeons dance, around him.'}, {'Медведь танцует, хотя немного хромает. Город полюбил его именно за это.','The bear dances, with a slight limp. That is exactly why the town loves him.'}, {'Весь город стоял с открытым ртом. Медведь станцевал, поклонился и, клянутся дети, подмигнул.','The whole town stood gaping. The bear danced, bowed and, the children swear, winked.'} } },
  { id = 'cure', c = { 12, 13 }, cn = { {'лечебное дело','medicine'}, {'наука и школа','teaching and science'} }, t = {'Лекарство от кашля в тумане','A cure for the fog cough'}, x = {'От него кашляет полстраны. Говорят, неизлечимо. Говорят те, кто не пробовал.','Half the country coughs with it. Incurable, they say. So say those who have not tried.'},
    s = { {'Сорок банок плесени','Forty jars of mould'}, {'Мышь выжила','The mouse survived'}, {'Мышь укусила профессора','The mouse bit the professor'}, {'Сто добровольцев','A hundred volunteers'}, {'Завод и первая партия','The factory and the first batch'} },
    r = { {'Кашель остался, зато пропала икота. Вам пишут благодарные икавшие.','The cough stayed, but the hiccups are gone. Grateful hiccuppers write to you.'}, {'Помогает семи из десяти. Остальные трое говорят, что вкусно.','It helps seven out of ten. The other three say it tastes good.'}, {'Впервые за сто лет в тумане тихо. Люди выходят ночью послушать.','For the first time in a hundred years it is quiet in the fog. People go out at night to listen.'} } },
  { id = 'bridge', c = { 21, 4 }, cn = { {'строитель','builder'}, {'столяр-плотник','carpenter'} }, t = {'Мост, который поёт','The bridge that sings'}, x = {'Через реку, где три моста уже утонули. На ветру этот будет петь, если не ошибиться в тросах.','Over the river where three bridges have drowned. This one will sing in the wind, if the cables are right.'},
    s = { {'Спросить у реки','Ask the river'}, {'Опоры','The piers'}, {'Тросы','The cables'}, {'Прогнать через мост слона','March an elephant across'}, {'Первая нота','The first note'} },
    r = { {'Мост стоит и молчит. В сильный ветер немного ворчит.','The bridge stands and keeps silent. In a strong wind it grumbles a little.'}, {'Мост поёт одну ноту. Настройщик говорит, что это «ля», и ходит её слушать.','The bridge sings one note. The piano tuner says it is an A, and comes to listen.'}, {'Ветер подул, и мост запел. [1935:Извозчик остановил лошадь, снял шапку и надел её на лошадь.|Таксист остановил машину, снял кепку и надел её на фару.]','The wind rose and the bridge began to sing. [1935:A cabman stopped his horse, took off his hat and put it on the horse.|A taxi driver stopped his car, took off his cap and hung it on the headlamp.]'} } },
  { id = 'song', c = { 25, 23 }, cn = { {'музыка и сцена','music and stage'}, {'фото и кино','photo and film'} }, t = {'Опера для одной кастрюли','An opera for one saucepan'}, x = {'Всё всерьёз: любовь, смерть, хор. Главную партию ведёт кастрюля.','All in earnest: love, death, a chorus. The saucepan has the leading part.'},
    s = { {'Мелодия с кухни','A tune from the kitchen'}, {'Найти ту самую кастрюлю','Find the right saucepan'}, {'Хор не смеётся','The chorus does not laugh'}, {'Репетиция без света','Rehearsal with no light'}, {'Премьера','Opening night'} },
    r = { {'Публика смеялась в третьем акте, где смерть. Кастрюля держалась лучше всех.','The audience laughed in the third act, where the death is. The saucepan bore up best of all.'}, {'Хлопали стоя. Правда, сидеть было негде.','A standing ovation. There were no seats, to be sure.'}, {'После последнего удара молчали минуту. Потом весь зал пошёл домой и обнял свои кастрюли.','After the last stroke there was a minute of silence. Then the whole house went home and hugged their saucepans.'} } },
  { id = 'tree', c = { 8, 20 }, cn = { {'земледелец','farmer'}, {'повар и пекарь','cook and baker'} }, t = {'Яблоня, которая цветёт зимой','An apple tree that blooms in winter'}, x = {'Сорт, которого не бывает. Вы видели его во сне и помните вкус.','A variety that does not exist. You saw it in a dream and remember the taste.'},
    s = { {'Двести прививок','Two hundred grafts'}, {'Первая зима','The first winter'}, {'Козы','Goats'}, {'Один цветок','One blossom'}, {'Яблоко','An apple'} },
    r = { {'Яблоня цветёт, как все, в мае. Но вы с ней разговариваете, и она слушает.','The tree blooms in May, like any other. But you talk to it, and it listens.'}, {'В январе распустился один цветок. Его охраняли с фонарями.','In January a single blossom opened. They guarded it with lanterns.'}, {'Снег, луна и белое дерево, от которого пахнет летом. Люди шли к нему всю ночь.','Snow, the moon, and a white tree that smelled of summer. People walked to it all night.'} } },

  { t = {'Три часа ночи','Three in the morning'}, x = {'Вы проснулись и поняли, что «{m}» никуда не годится. Совсем. Даже кот ушёл из комнаты.','You woke up and understood that "{m}" is no good. None at all. Even the cat has left the room.'}, o = {
    { {'Переделать половину','Redo half of it'}, y = { pr = -30, q = 14, energy = -15, stress = 6, x = {'Половину вы переделали. Другая половина испугалась и стала лучше сама.','You redid half of it. The other half took fright and improved by itself.'} } },
    { {'Спать дальше','Go back to sleep'}, c = { 0, 50 }, y = { q = 3, stress = -8, x = {'Утром всё было прекрасно. В три часа ночи нельзя судить даже о супе.','In the morning it was splendid. At three at night one should not judge even soup.'} }, n = { q = -6, stress = -8, x = {'Утром вы нашли в середине дыру. Кот сидел в ней.','In the morning you found a hole in the middle. The cat was sitting in it.'} } } } },
  { t = {'Мыши и вода','Mice and water'}, x = {'Прорвало трубу, и мыши спасались на том, чем вы заняты третий год. «{m}» плавает. Мыши смотрят виновато.','A pipe has burst, and the mice took refuge on what you have been busy with for years. "{m}" is afloat. The mice look guilty.'}, o = {
    { {'Сушить по листку, по винтику','Dry it sheet by sheet, screw by screw'}, y = { energy = -25, q = 8, x = {'Сушили неделю. Нашлась ошибка, которую без воды никто бы не увидел.','It took a week. It revealed a mistake that nobody would have seen without the water.'} } },
    { {'Нанять людей · {s}','Hire people · {s}'}, y = { cost = 1, q = 2, x = {'Шестеро сушили, седьмой играл им на гармони. Ничего не пропало, кроме гармони.','Six dried, the seventh played them the accordion. Nothing was lost except the accordion.'} } },
    { {'Пусть останется как есть, с мышами','Leave it as it is, mice and all'}, y = { q = -10, stress = -10, mood = 5, x = {'Назвали это свободой. Мыши с вами согласны.','You called it freedom. The mice agree.'} } } } },
  { t = {'Кто-то успел раньше','Somebody was faster'}, x = {'В газете пишут: {n} закончил{|а} почти то же самое. На фотографии улыбка и почти ваша идея, только из картона.','The paper says {n} has finished almost the same thing. In the photograph there is a smile, and nearly your idea, only made of cardboard.'}, o = {
    { {'Спешить, чтобы обогнать','Hurry to overtake'}, y = { pr = 25, q = -9, energy = -25, stress = 10, x = {'Вы не спали девять дней. Обогнали, хотя потом долго искали, что именно.','You did not sleep for nine days. You overtook, though afterwards you looked long for what exactly.'} } },
    { {'Поехать и посмотреть','Go and have a look'}, y = { q = 9, stress = 4, x = {'Картон. Но одну мысль вы унесли с собой, под шляпой.','Cardboard. But one idea you took away with you, under your hat.'} } },
    { {'Поздравить','Send congratulations'}, y = { mood = 10, kin = {'тоже делает это','does the same thing'}, rel = 40, x = {'Вам ответили: «Ваше будет лучше. Я видел{|а} вас ночью у окна». Вы купили занавески.','The answer came: "Yours will be better. I saw you at the window at night." You bought curtains.'} } } } },
  { t = {'Человек с мешком','The man with a sack'}, x = {'Фабрикант даёт {s} и просит одну мелочь: чтобы «{m}» рекламировало его мыло. Совсем чуть-чуть. В самом конце. Крупно.','A manufacturer offers {s} and asks for a trifle: that "{m}" should advertise his soap. Just a little. At the very end. In large letters.'}, o = {
    { {'Взять деньги и мыло','Take the money and the soap'}, y = { gain = 1, q = -14, x = {'Мыло пахнет сиренью. «Почти незаметно», сказал фабрикант и расплатился: {s}.','The soap smells of lilac. "Hardly noticeable," said the manufacturer, and paid: {s}.'} } },
    { {'Отказать','Refuse'}, y = { q = 6, mood = 8, x = {'Он оставил кусок мыла на память. Вы помыли руки и сели работать.','He left a bar of soap to remember him by. You washed your hands and sat down to work.'} } },
    { {'Спрятать мыло так, чтобы не нашли','Hide the soap where nobody finds it'}, c = { 4, 18 }, y = { gain = 1, x = {'Фабрикант искал мыло час и заплатил за то, что не нашёл: {s}.','The manufacturer searched for an hour and paid for not finding it: {s}.'} }, n = { q = -8, x = {'Мыло нашёл критик. Писал пеной.','A critic found the soap. He wrote in foam.'} } } } },
  { t = {'Готово','It is finished'}, x = {'Вы отошли на шаг, потом ещё на два. «{m}». Дальше от вас уже ничего не зависит. Руки не знают, куда себя деть.','You took a step back, then two more. "{m}". Nothing depends on you any more. Your hands do not know what to do with themselves.'}, o = {
    { {'Показать людям','Show it to people'}, y = { finish = 1 } },
    { {'Показать и не подписать','Show it unsigned'}, y = { finish = 2, stress = -12 } } } },

  { t = {'Половина медальона','Half a locket'}, x = {'На шее с детства половина медальона. Мать говорит, что купила на ярмарке, и каждый раз роняет чашку.','Since childhood you have worn half a locket. Mother says she bought it at a fair, and drops a cup every time.'}, s = {'Спрашивать у ювелиров','Ask the jewellers'} },
  { t = {'Чужое имя','Somebody else\'s name'}, x = {'В вашей метрике подчищена одна буква. Чернила другие, печать съехала. [1960:Писарь|Регистратор], говорят, в тот день очень торопился.','One letter in your birth certificate has been scraped out. The ink is different, the stamp has slipped. The clerk, they say, was in a great hurry that day.'}, s = {'Рыться в архиве','Dig in the archive'} },
  { t = {'Кто-то с вашим лицом','Somebody with your face'}, x = {'В соседнем городе с вами поздоровались, вернули вам долг и назвали чужим именем. Вы там никогда не были.','In a nearby town people greeted you, paid you back a debt and called you by another name. You had never been there.'}, s = {'Расспрашивать приезжих','Question the travellers'} },
  { t = {'Неизвестный благодетель','An unknown benefactor'}, x = {'Каждую осень вам приходит перевод без имени. На бланке всегда одно слово: «Живите». Почерк дрожит сильнее с каждым годом.','Every autumn a money order comes without a name. The form always says one word: "Live." The hand shakes more each year.'}, s = {'Следить за почтой','Watch the post office'} },
  {},
  { t = {'Ювелир щурится','The jeweller squints'}, x = {'Ювелир долго смотрит на ваш медальон, потом на вас, потом запирает дверь. «Вторую половину мне приносили чинить. Хозяйка плакала и заплатила вдвое».','The jeweller looks at your locket, then at you, then locks the door. "The other half was brought to me for repair. The lady wept and paid double."'}, o = {
    { {'Спросить имя','Ask her name'}, c = { 5, 25 }, y = { q = 30, x = {'Он написал имя на чеке и съел чек. Но вы успели прочесть.','He wrote the name on a bill and ate the bill. But you had time to read it.'} }, n = { q = 10, x = {'Он написал имя на чеке и съел чек. Вы запомнили только запах чернил.','He wrote the name on a bill and ate the bill. You remember only the smell of ink.'} } },
    { {'Оставить свой адрес','Leave your address'}, y = { q = 16, stress = -4, x = {'Адрес он положил в самый красивый ящик. «Такие вещи не торопят».','He put the address in his finest drawer. "One does not hurry such things."'} } } } },
  { t = {'Дом с башенкой','The house with a turret'}, x = {'Вас привели в большой дом. На стене портрет ребёнка с целым медальоном. [1955:Служанка|Домработница] уронила поднос и сказала: «Глаза нашлись».','You were brought to a big house. On the wall is a portrait of a child with a whole locket. The maid dropped the tray and said: "The eyes are found."'}, o = {
    { {'Расспросить [1955:служанку|домработницу] на кухне','Question the maid in the kitchen'}, y = { q = 32, mood = 6, x = {'За пирогом всё просто: была нянька, был пожар, был не тот поезд. Плакали оба, пирог пересолили.','Over a pie everything is simple: there was a nurse, a fire and the wrong train. You both cried, and the pie got too salty.'} } },
    { {'Уйти, пока не позвали хозяев','Leave before the owners are called'}, y = { q = 12, stress = 4, x = {'Вы ушли через сад. У калитки вас догнала собака и легла на ваши ботинки. Собаки не забывают.','You left through the garden. At the gate the dog caught up with you and lay down on your shoes. Dogs do not forget.'} } } } },
  { t = {'Чай с хозяйкой','Tea with the lady'}, x = {'Хозяйка дома говорит о погоде сорок минут. Её рука всё время лежит на второй половине медальона. Чашка стучит.','The lady of the house talks about the weather for forty minutes. Her hand never leaves the other half of the locket. The cup rattles.'}, o = {
    { {'Положить свою половину на стол','Put your half on the table'}, y = { q = 30, mood = 10, x = {'Половины сошлись с тихим щелчком. Погода кончилась.','The halves met with a quiet click. That was the end of the weather.'} } },
    { {'Тоже говорить о погоде','Talk about the weather too'}, y = { q = 16, x = {'Вы узнали всё об облаках. Провожая, она поправила вам воротник, как поправляют только своим.','You learned all about clouds. Seeing you out, she straightened your collar, as one does only for one\'s own.'} } } } },
  { t = {'Две половины','Two halves'}, x = {'Завещание, церковная книга и одна старая нянька сходятся в одном: вы потерянный ребёнок этого дома. Осталось решить, хотите ли вы найтись.','A will, a parish book and one old nurse agree: you are the lost child of this house. It remains to decide whether you wish to be found.'}, o = {
    { {'Найтись','Be found'}, c = { 0, 100, 1 }, y = { fin = 3, mood = 25, kin = {'родная мать','your mother by blood'}, rel = 80, gain = { 4000, 40 }, x = {'Вас обняли так, что хрустнул медальон. Наследство, дом с башенкой вы делить не стали, но вам выдали {s}.','You were hugged so hard that the locket cracked. You did not ask for the house with the turret, but were given {s}.'} },
      n = { fin = 1, x = {'Племянник хозяйки нанял трёх адвокатов, и бумаг не хватило. Медальон признали похожим. Хозяйка всё равно прислала вам варенье.','The lady\'s nephew hired three lawyers, and your papers were not enough. The locket was ruled "similar". She sent you jam all the same.'} } },
    { {'Остаться, кем были','Stay who you were'}, y = { fin = 2, stress = -30, mood = 15, x = {'Вы вернулись домой. Мать, которая вас вырастила, спросила, где вы были. «На ярмарке», сказали вы. Чашка осталась цела.','You went home. The mother who had raised you asked where you had been. "At a fair," you said. The cup stayed whole.'} } } } },
  { t = {'Буква «в»','The letter'}, x = {'Архивариус показал вам книгу рождений. В ваш день записаны двое, и оба вычеркнуты. Потом один вписан снова, другой рукой.','The archivist showed you the register of births. On your day two were entered, and both crossed out. Then one was written in again, in another hand.'}, o = {
    { {'Переписать обе строки','Copy both lines'}, c = { 6, 25 }, y = { q = 30, x = {'Вы заметили то, чего не заметил архив: отчества поменяны местами.','You saw what the archive had missed: the fathers\' names are swapped.'} }, n = { q = 12, x = {'Переписали. Одна строка оказалась рецептом щей.','You copied them. One of the lines proved to be a soup recipe.'} } },
    { {'Угостить архивариуса','Treat the archivist'}, y = { q = 22, health = -2, x = {'После третьей рюмки архив заговорил. [1960:Писаря|Регистратора] звали к начальству в ту самую ночь, и вышел он оттуда с новыми сапогами.','After the third glass the archive began to talk. The clerk was called to his superior that very night, and came out in new boots.'} } } } },
  { t = {'Новые сапоги','The new boots'}, x = {'Старый [1960:писарь|регистратор] жив. Он в тех самых сапогах. «Я поменял вам отцов. За сапоги. Второй ребёнок думает, что он вы».','The old clerk is alive. He is wearing those very boots. "I swapped your fathers. For the boots. The other child thinks he is you."'}, o = {
    { {'Записать и дать подписать','Write it down and have him sign'}, y = { q = 32, x = {'Он подписал с облегчением и снял сапоги. Ушёл босиком, молодым шагом.','He signed with relief and took off the boots. He left barefoot, with a young step.'} } },
    { {'Закричать на него','Shout at him'}, y = { q = 16, stress = -10, x = {'Он кивал. Никто не кричал на него сорок лет, а он всё ждал.','He nodded. Nobody had shouted at him for forty years, and he had been waiting.'} } } } },
  { t = {'Тот, кто думает, что он вы','The one who thinks he is you'}, x = {'{n} живёт вашу жизнь: богатый дом, скучные гости и портрет вашего деда в столовой. Портрет смотрит мимо хозяина, на вас.','{n} is living your life: a rich house, dull guests and your grandfather\'s portrait in the dining room. The portrait looks past the owner, at you.'}, o = {
    { {'Представиться и рассказать','Introduce yourself and tell'}, y = { q = 26, mood = 6, x = {'Слушали молча. Потом спросили: «А там, у вас, весело было?» Вы подумали и сказали, что да.','You were heard in silence. Then came the question: "And was it fun, over there, at yours?" You thought and said yes.'} } },
    { {'Уйти и подумать','Go away and think'}, y = { q = 14, x = {'Дед на портрете проводил вас глазами до двери.','Grandfather in the portrait followed you with his eyes to the door.'} } } } },
  { t = {'Чьё имя','Whose name'}, x = {'Суд готов исправить букву. Тогда вы станете другим человеком с хорошей фамилией, а {n} в тот же день станет никем.','The court is ready to correct the letter. You would become another person with a good surname, and {n} would become nobody on the same day.'}, o = {
    { {'Исправить букву','Correct the letter'}, c = { 0, 100, 1 }, y = { fin = 3, fame = 12, gain = { 3500, 35 }, x = {'Судья стукнул молотком. Вам вернули имя и часть дома, деньгами {s}. Из окна смотрел человек без имени.','The judge struck his hammer. You got back the name and a part of the house, in money {s}. A person with no name was looking out of the window.'} },
      n = { fin = 1, x = {'Без показаний [1960:писаря|регистратора] суд развёл руками. Буква осталась, сапоги тоже.','Without the clerk\'s word the court spread its hands. The letter stayed, and so did the boots.'} } },
    { {'Оставить всё как есть','Leave it as it is'}, y = { fin = 2, mood = 18, stress = -10, kin = {'живёт вашу жизнь','is living your life'}, rel = 70, x = {'Вы пожали друг другу руки. Раз в год вы теперь меняетесь: неделю вы там, неделю здесь. Гости стали веселее.','You shook hands. Once a year you now change places for a week. The guests have become livelier.'} } } } },
  { t = {'Вы уже обедали','You have had your lunch'}, x = {'В [1950:трактир|бар]е вам отказали: вы только что пообедали и ушли, не заплатив. Хозяин узнал вас по родинке. Родинка у вас правда есть.','The [1950:inn|bar] refuses to serve you: you have just had lunch and left without paying. The [1950:landlord|owner] knew you by the mole. You do have that mole.'}, o = {
    { {'Заплатить и спросить, куда вы пошли','Pay and ask which way you went'}, y = { cost = 2, q = 28, x = {'«К вокзалу. И шляпа у вас была лучше». Вы побежали за собой.','"To the station. And you had a better hat." You ran after yourself.'} } },
    { {'Доказывать, что вы не вы','Prove that you are not you'}, y = { q = 12, stress = 5, x = {'Доказывали час. Под конец засомневались сами.','It took an hour. Towards the end you began to doubt it yourself.'} } } } },
  { t = {'Афиша','A poster'}, x = {'На афише ваше лицо и чужое имя: «{n}, человек, который исчезает». Выступление было вчера.','On the poster is your face and another name: "{n}, the one who vanishes". The show was yesterday.'}, o = {
    { {'Поговорить с хозяином [1935:балагана|цирка]','Talk to the showman'}, c = { 5, 25 }, y = { q = 32, x = {'«Подкидыш, как и все хорошие артисты. Нашли в корзине, у второй ручки был привязан пустой бант». Пустой бант вы помните: он у вас.','"A foundling, like all good artists. Found in a basket; an empty ribbon was tied to the second handle." You remember that ribbon: you have it.'} }, n = { q = 14, x = {'Он предложил вам контракт. Сказал, что два исчезающих выгоднее.','He offered you a contract. Two vanishing people pay better, he said.'} } },
    { {'Снять афишу на память','Take the poster as a keepsake'}, y = { q = 14, mood = 6, x = {'Афиша висит у вас дома. Гости хвалят усы, которых у вас нет.','The poster hangs in your home. Guests praise the moustache you do not have.'} } } } },
  { t = {'Письмо самому себе','A letter to yourself'}, x = {'Пришло письмо вашим почерком, но не от вас: «Я знаю, что ты есть. Мне всю жизнь кто-то занимал половину кровати. Не ищи меня, я приду».','A letter has come in your own hand, but not from you: "I know that you exist. All my life somebody has been taking up half of my bed. Do not look for me. I will come."'}, o = {
    { {'Ответить до востребования','Answer, to be called for'}, y = { q = 28, mood = 8, x = {'Вы написали три слова. Почтальон спросил, зачем писать себе.','You wrote three words. The postman asked why one would write to oneself.'} } },
    { {'Ждать','Wait'}, y = { q = 16, x = {'Вы теперь спите на одной половине кровати. На всякий случай.','You now sleep on one half of the bed. Just in case.'} } } } },
  { t = {'Вторая половина кровати','The other half of the bed'}, x = {'{n} стоит на пороге. Вы одновременно сказали «здравствуй» и одновременно замолчали. В кармане у гостя железнодорожный билет и чужие часы: за ним идут.','{n} is at the door. You both said "hello" at the same moment and fell silent at the same moment. The guest has a railway ticket and somebody\'s watch: people are coming after it.'}, o = {
    { {'Спрятать и сказать, что это были вы','Hide them and say it was you'}, c = { 4, 30, 1 }, y = { fin = 3, mood = 20, kin = {'ваша вторая половина','your other half'}, rel = 95, x = {'Вы вышли к полиции дважды, из двух дверей. Сержант сел на ступеньку и попросил воды. Теперь вас двое, и это лучшее, что с вами было.','You came out to the police twice, from two doors. The sergeant sat down on the step and asked for water. There are two of you now, and nothing better has ever happened to you.'} },
      n = { fin = 2, mood = 20, case = { 'resist', 80, 10 }, kin = {'ваша вторая половина','your other half'}, rel = 90, x = {'Не вышло: арестовали обоих, для верности. В камере вы проговорили всю ночь и сошлись во всём, кроме супа.','It did not work: both were arrested, to be on the safe side. You talked all night in the cell and agreed on everything but soup.'} } },
    { {'Дать денег на дорогу','Give money for the road'}, y = { fin = 2, part = 1, mood = 6, stress = -6, x = {'Вы постояли на перроне с обеих сторон стекла. Одинаково подышали на него и нарисовали одно и то же.','You stood on the platform on both sides of the glass. You breathed on it in the same way and drew the same thing.'} } },
    { {'Закрыть дверь','Close the door'}, y = { fin = 1, mood = -20, stress = 15, x = {'За дверью постояли и ушли вашей походкой. Кровать с тех пор широкая.','Somebody stood behind the door and left with your walk. The bed has been wide ever since.'} } } } },
  { t = {'Осенний перевод','The autumn order'}, x = {'Пришёл очередной перевод: {m}. [1935:Почтмейстер|Начальник почты] клянётся, что не знает, от кого, и потеет. На бланке пятно, пахнет машинным маслом.','Another money order: {m}. The postmaster swears he does not know the sender, and sweats. There is a stain on the form; it smells of machine oil.'}, o = {
    { {'Взять и понюхать ещё раз','Take it and smell it again'}, c = { 6, 25 }, y = { gain = 1, q = 30, x = {'Не машинное. Это масло для протезов.','Not machine oil. It is the oil they use for artificial limbs.'} }, n = { gain = 1, q = 12, x = {'Вы нюхали деньги на глазах у очереди. Очередь тоже понюхала.','You smelled the money before the whole queue. The queue smelled it too.'} } },
    { {'Отослать обратно с вопросом','Send it back with a question'}, y = { q = 24, x = {'Вернулось через неделю: деньги, и к слову «Живите» приписано «пожалуйста».','It came back in a week: the money, and after "Live" somebody had added "please".'} } } } },
  { t = {'Человек на перроне','The man on the platform'}, x = {'Вы проследили за почтой. Старик на деревянной ноге опустил конверт, увидел вас и снял шапку. Поезд тронулся, он не успел ни сесть, ни убежать.','You watched the post. An old man with a wooden leg dropped in an envelope, saw you and took off his hat. The train moved; he had no time either to board it or to run.'}, o = {
    { {'Подойти и поздороваться','Go up and say hello'}, y = { q = 30, mood = 4, x = {'«Я {n}, друг твоего отца», сказал он. И сел на ваш чемодан.','"I am {n}, a friend of your father\'s," he said. And sat down on your suitcase.'} } },
    { {'Сделать вид, что не узнали','Pretend not to recognise him'}, y = { q = 14, stress = 4, x = {'Он постоял и ушёл, стуча. Стук вы слышали потом всю ночь.','He stood for a while and left, knocking. You heard the knocking all night.'} } } } },
  { t = {'Фотография взвода','A photograph of a platoon'}, x = {'Старик прислал фотографию. Двенадцать солдат, один обведён: ваш отец. Другой зачёркнут: это он сам. На обороте дата того дня, о котором дома не говорят.','The old man sent a photograph. Twelve soldiers, one circled: your father. Another crossed out: himself. On the back is the date nobody mentions at home.'}, o = {
    { {'Найти других с фотографии','Find the others in the picture'}, c = { 4, 25 }, y = { q = 34, x = {'Нашёлся один. «Твой отец нёс его на себе два дня. Вернулся один из двоих, и это был не твой отец».','One was found. "Your father carried him for two days. One of the two came back, and it was not your father."'} }, n = { q = 14, x = {'Адреса старые, люди тоже. Нашли только полкового повара, он помнит одну кашу.','The addresses are old, and so are the people. You found only the cook, and he remembers nothing but the porridge.'} } },
    { {'Поставить фотографию на стол','Put it on the table'}, y = { q = 18, mood = 6, stress = -6, x = {'Отец на ней моложе вас. Вы извинились перед ним за это.','Your father in it is younger than you. You apologised to him for that.'} } } } },
  { t = {'Последний перевод','The last order'}, x = {'В этот раз пришёл не бланк, а сам старик. «Я живу его жизнь. Он остался вместо меня. Я хотел отдать, да всё не хватало». На столе лежит {m}.','This time it was not a form that came, but the old man. "I am living his life. He stayed there instead of me. I wanted to pay it back, and it was never enough." On the table lies {m}.'}, o = {
    { {'Обнять и вернуть деньги','Hug him and give the money back'}, y = { fin = 3, mood = 25, stress = -20, kin = {'друг отца','your father\'s friend'}, rel = 95, x = {'Он плакал в вашу куртку и стучал ногой. Теперь он приходит по воскресеньям и чинит то, что не сломано.','He wept into your jacket and knocked with his leg. Now he comes on Sundays and mends what is not broken.'} } },
    { {'Взять и попросить рассказать об отце','Take it and ask him about your father'}, c = { 0, 100, 1 }, y = { fin = 3, gain = 1, mood = 15, kin = {'друг отца','your father\'s friend'}, rel = 80, x = {'Рассказ занял три вечера. Отец, оказалось, тоже не умел варить кашу. Деньги ваши: {s}.','The story took three evenings. Your father, it turned out, could not cook porridge either. The money is yours: {s}.'} },
      n = { fin = 2, gain = 1, mood = 15, kin = {'друг отца','your father\'s friend'}, rel = 80, x = {'Рассказ занял три вечера. Отец, оказалось, тоже не умел варить кашу. Деньги ваши: {s}.','The story took three evenings. Your father, it turned out, could not cook porridge either. The money is yours: {s}.'} } },
    { {'Попросить уйти','Ask him to leave'}, y = { fin = 1, mood = -15, stress = 10, x = {'Он кивнул, будто ждал этого все годы. Осенью перевода не было.','He nodded as if he had expected it all these years. In autumn no money came.'} } } } },
  { { 'Ивана', 'Петра', 'Фёдора', 'Степана', 'Григория', 'Захара', 'Николая', 'Матвея', 'Осипа', 'Саввы', 'Тимофея', 'Якова', 'Анны', 'Марии', 'Веры', 'Ольги', 'Дарьи', 'Зои', 'Нины', 'Татьяны', 'Глафиры', 'Ксении', 'Раисы', 'Софьи' }, { 'Ивана', 'Петра', 'Фёдора', 'Степана', 'Григория', 'Захара', 'Николая', 'Матвея', 'Осипа', 'Савву', 'Тимофея', 'Якова', 'Анну', 'Марию', 'Веру', 'Ольгу', 'Дарью', 'Зою', 'Нину', 'Татьяну', 'Глафиру', 'Ксению', 'Раису', 'Софью' } },
  { {'Дело жизни удалось: {1}.','A life\'s work, a triumph: {1}.'}, {'Дело жизни закончено: {1}.','A life\'s work completed: {1}.'}, {'Дело жизни вышло скромным: {1}.','A life\'s work, a modest one: {1}.'}, {'Появилась мечта: {1}.','A dream was born: {1}.'}, {'Мечта оставлена: {1}.','A dream was given up: {1}.'}, {'Начато дело жизни: {1}.','A life\'s work begun: {1}.'}, {'Мечта сбылась: {1}.','A dream came true: {1}.'}, {'Мечта почти сбылась: {1}.','A dream almost came true: {1}.'}, {'Мечта не сбылась: {1}.','A dream did not come true: {1}.'}, {'ваш брат','your brother'}, {'Тайна: {1}.','A secret: {1}.'} },
})

local function Z()
  local st = S.st
  local z = st.dr
  if not z then z = { d0 = st.hero.day0, past = {}, o = {}, z = { w = st.day + 40 + rnd(120) } }; st.dr = z end
  return z
end
-- a line of the papers (the deck, 76) about t
local function note(i, t) local p = D:get(76)[i]; S.Press.note('life', { p[1], p[2] }, 0, { t[1], t[2] }) end

-- ---------------------------------------------------------------- words
-- {n} the name, {g} {v} the first name in two Russian cases (the deck, 75), {m} what the page is
-- about, {s} the sum, {a|b} by the person, <a|b> by the hero
local function say(v, a, s)
  local str = T(v)
  if str:find('{', 1, true) then
    local i, c, m = (a.f and 12 or 0) + (a.n or 1), D:get(75), a.m
    m = type(m) == 'number' and S.money(m) or T(m) or ''
    str = str:gsub('{(%a)}', { n = a.n and P.name(a) or '', g = c[1][i], v = c[2][i], m = m, s = S.money(s or a.v or 0) }):gsub('{([^{}|]*)|([^{}|]*)}', a.f and '%2' or '%1')
  end
  return (str:gsub('<([^<>|]*)|([^<>|]*)>', hero().sex == 2 and '%2' or '%1'))
end
local function try(i, base) return rnd(100) <= (i > 0 and clamp(base + (Hero.q(i) + 5) * 6, 8, 92) or base) end
-- a share of the purse in old dollars: at least lo, at most top
local function part(pct, lo, top) return max(lo * 40, min(hero().cash // 100 * pct, top * 40)) end
-- older: by so many years at least (a mother, an old soldier); 0 is one born on the same day
local function person(f, older) return { f = f, n = rnd(12), s = rnd(16), age = max(18, Hero.age() + (older and older + (older > 0 and rnd(10) or 0) or rnd(21) - 9)) } end
-- the person of a page becomes somebody the hero knows (lbl: who that is), living and working in buildings that stand
local function befriend(a, tid, rel, lbl)
  local t = S.st.towns[tid]
  local p = { f = a.f, n = a.n, s = a.s, age = a.age or 30, town = tid, rel = rel, met = day(), last = day(), lent = 0, home = 0, work = 0, dr = { lbl[1], lbl[2] } }
  local n, m = 0, 0
  for i = 1, #t.plots do
    if Town.isOpen(t, i) then
      local k = Town.at(t, i)
      if k.cap > 0 then n = n + 1; if rnd(n) == 1 then p.home = i end end
      if k.jobs > 0 then m = m + 1; if rnd(m) == 1 then p.work = i end end
    end
  end
  if P.add(p,true) then return P.name(p) end
end
local function skill(w) return max(S.Body.craft(w.c[1]), S.Body.craft(w.c[2]) * 8 // 10) end
local function odds(d) return clamp(28 + (Hero.q(D:get(d.k).b[2]) + 5) * 6, 10, 90) end

-- ---------------------------------------------------------------- what an answer does
local push, act
-- e: what it does (data, see the deck); a: the page's arguments; kind 1 the work, 2 the secret, else the dream
local function fx(e, a, kind)
  if not e then return '' end
  local h, z, out = hero(), Z(), {}
  local d, o, x = z.d, z.o, z.z
  local s = e.gain == 1 and (a.v or 0) or e.gain and (e.gain[1] + rnd(e.gain[2]) * 100) * 40 or 0
  local c = e.cost and min(h.cash, e.cost > 1 and e.cost * 40 or a.v or 0) or e.part and min(h.cash, part(10, 5, 3000)) or 0
  if c > 0 then S.pay('hero', e.part and 'world' or { h.town, 'folk' }, c, 'dream') end
  -- money to the hero from the people of the town while they have it, from the rest of the country after that
  if s > 0 then S.pay(S.st.towns[h.town].folk < s and 'world' or { h.town, 'folk' }, 'hero', s, 'dream') end
  -- the body, fame and a case go through the one applier of 42_self; the money of the dream is its own
  S.Self.apply(e, { as = { satiety = 'food', gain = '_', cost = '_', part = '_', q = '_', cash = '_', fund = '_' }, floor = 8 })
  out[1] = e.x and say(e.x, a, s)
  c = e.fund and d and e.fund * 40
  if c then
    if c < 0 then c = -min(d.fund, -c); if c < 0 then S.pay('world', { d.home, 'folk' }, -c, 'dream') end end
    d.fund = d.fund + c
    if c ~= 0 then out[#out + 1] = (c > 0 and '+' or '-') .. S.money(math.abs(c)) .. L(' в копилке мечты.', ' in the dream fund.') end
  end
  c = e.fame
  if c then out[#out + 1] = L('Известность ', 'Fame ') .. (c > 0 and '+' or '') .. c .. '.' end
  c = e.q
  if c and kind == 1 then
    o.q = clamp(o.q + c, 0, 100)
    out[#out + 1] = c > 0 and L('Работа стала лучше.', 'The work is better for it.') or c < 0 and L('Работа пострадала.', 'The work has suffered.') or nil
  elseif c and kind == 2 then
    x.q = clamp(x.q + c, 0, 100)
    if c > 0 then out[#out + 1] = L('Стало яснее.', 'It is clearer now.') end
  elseif c and d then d.q = clamp(d.q + c, 0, 100) end
  if e.dust and d then d.pr, d.since = min(100, d.pr + e.dust), day() end
  o.pr, x.fin = e.pr or o.pr, e.fin or x.fin
  if e.kin then
    local name=befriend(a,h.town,e.rel,e.kin)
    if name then out[#out + 1] = S.F(L('{1} теперь в ваших знакомых.', '{1} is now among your contacts.'),name) end
  end
  c = e.finish
  if c then
    -- the day it is shown: judged once; the name goes round the country, the royalties come for years (2: unsigned)
    local w = D:get(42 + o.k)
    local q = o.q + rnd(17) - 9
    local f = q >= 80 and 3 or q >= 48 and 2 or 1
    local big, nat = ({ 4, 18, 40 })[f], W.natOf(Hero.town())
    o.fin, o.turn = f, nil
    for _, t in ipairs(S.st.towns) do
      if W.natOf(t) == nat then S.Self.fame(t.id, c == 2 and big // 4 or t.id == h.town and big or big // 2) end
    end
    o.inc, o.left = (({ 1, 10, 35 })[f] + skill(w) // 8 * f) * 40, ({ 40, 250, 700 })[f]
    Hero.fx({ mood = ({ -8, 15, 35 })[f] })
    if f >= 2 then S.End.mark('opus', { w.t[1], w.t[2] }); S.Bio.mile('opus', { w.t[1], w.t[2] }) end
    note(4 - f, w.t)
    out[#out + 1] = T(w.r[f]) .. (c == 2 and L(' Автора ищут до сих пор. Вы ищете вместе со всеми.', ' They are still looking for the author. You are looking along with everybody.') or '')
  end
  return table.concat(out, ' ')
end

-- ---------------------------------------------------------------- the pages
-- Every page of this file is one of two scenes ('dr2', 'dr3': by the number of answers); a.key is its number in the
-- deck, a.g a.id the ending of a dream
local O = {}
for i = 1, 3 do
  O[i] = { function(a) return say(D:get(a.key).o[i][1], a) end, function(a)
    local o, z = D:get(a.key).o[i], Z()
    local r, d = o[2], z.d
    if r then
      -- a turning page of the dream: the answer moves how well it goes, then the next chapter opens
      if not d or d.st then return '' end
      local ok = r[1] == 0 or try(r[1], r[2])
      d.q = clamp(d.q + (ok and r[3] or r[4]), 0, 100)
      r = fx(ok and r[5] or r[6], a)
      return say((ok or not o[4]) and o[3] or o[4], a) .. (r ~= '' and ' ' .. r or '') .. ' ' .. act(12)
    end
    r = o.c
    r = fx((not r or try(r[1], r[2]) and (not r[3] or z.z.q >= 55)) and o.y or o.n or o.y, a, a.key >= 59 and 2 or a.key >= 49 and 1)
    if not o.y.ask then return r end
    -- the question in youth: the list of dreams opens at once
    table.remove(S.st.scenes, 1)
    U.back(); U.go('dream')
    S.note(r)
    return false
  end }
end
-- pages of a secret on which somebody else speaks: the jeweller, the maid, the archivist, the clerk, the innkeeper, the post
local OTHER = { [59] = 1, [60] = 1, [63] = 1, [64] = 1, [67] = 1, [69] = 1, [71] = 1 }
local DEF = { o = O, who = function(a) return a.n and not OTHER[a.key] and a end,
  t = function(a) return T(a.g and D:get(37).t[a.g] or D:get(a.key).t) end, x = function(a) return say(a.g and D:get(30 + a.id)[a.g] or D:get(a.key).x, a) end }
Scene.def('dr3', DEF)
Scene.def('dr2', setmetatable({ o = { O[1], O[2] } }, { __index = DEF }))
function push(key, a) a.key = key; return Scene.push('dr' .. #D:get(key).o, a) end

-- ---------------------------------------------------------------- the dream
-- the conditions of the chapter: { label, have, need, money } and whether everything is there
local function conds(d)
  local out, all, h, cl = {}, true, hero(), D:get(42)
  for _, c in ipairs(D:get(d.k).ch[d.ch][3]) do
    local k, n, v, town = c[1], c[2], 0, nil
    if k == 'fund' then v, n = d.fund, n * 40
    elseif k == 'fame' then town = d.home; v = max(0, h.fame and h.fame[town] or 0)
    elseif k == 'pals' then for _, p in ipairs(h.pp) do if not p.kin and (p.rel or 0) >= 35 then v = v + 1 end end
    elseif k == 'craft' then for _, q in pairs(h.crafts or {}) do v = max(v, q // 100) end
    elseif k == 'fight' then v = S.Body.craft(24)
    elseif k == 'wins' then v = S.st.mil and S.st.mil.rw or 0
    elseif k == 'seen' then
      for _ in pairs(h.seen) do v = v + 1 end
      n = min(n, max(2, #S.st.towns * n // 18))
    elseif k == 'fit' then v = h.health
    elseif k == 'days' then v = min(n, day() - d.since)
    else town = k == 'here' and d.c or d.home; v = h.town == town and not S.st.way and 1 or 0 end
    out[#out + 1] = { T(cl[k]) .. (town and Town.name(S.st.towns[town]) or ''), v, n, k == 'fund' }
    if v < n then all = false end
  end
  return out, all
end
-- What the hero does, by number; x y what it is about; answers the words, if any:
-- 1 a dream is chosen (x), 2 given up, 3 money put aside (x cents), 4 an effort (x: 1 calm, 2 bold; y: by itself),
-- 5 the turning page if it is time (x: show it), 6 dream again, 7 another work, 8 every week or not (x),
-- 9 a work begun (x), 11 the work (x: 1 with care, 2 fast, 3 an expert),
-- 12 the next chapter, 13 the end of the dream, 14 go to the screen x with y, 15 the brother's next town,
-- 16 a step of the work
function act(op, x, y)
  local z, h, now, st = Z(), hero(), day(), S.st
  local d, o, s = z.d, z.o, z.z
  -- in prison, in the army, on the road nothing is done; a day has sixteen hours
  local mins = not y and (op == 4 and x * 60 + 60 or op == 11 and 240 - x * 60)
  if mins and (h.jail or h.army or st.way) then return L('Это делается в городе.', 'This is done in a town.') end
  if mins and st.min + mins > S.DAY then return L('Сегодня уже не успеть.', 'Too late for that today.') end
  if d and d.st then d = nil end
  local w = d and D:get(d.k)
  if op == 1 then
    if z.d then return end
    z.d = { k = x, ch = 1, pr = 0, fund = 0, q = 50, p = person(x ~= 2 and rnd(2) == 1), home = h.town, c = h.town, since = now, rest = 0, did = -99 }
    if x == 2 then act(15) end
    note(4, D:get(x).t)
  elseif op == 2 and d then
    if d.fund > 0 then S.pay('world', 'hero', d.fund, 'dream') end
    Hero.fx({ mood = -10 })
    note(5, w.t)
    z.d, z.free = nil, now + 336
  elseif op == 3 and d then
    x = min(x, h.cash)
    if x <= 0 then return L('Кошелёк пуст.', 'Your wallet is empty.') end
    S.pay('hero', 'world', x, 'dream')
    d.fund = d.fund + x
  elseif op == 4 and d and now >= d.rest and now - d.did >= 10 and d.pr < 100 then
    -- one effort in ten days
    local e = x * 8 + 2
    if h.energy < e + 6 then return L('Не хватает бодрости.', 'Not enough energy.') end
    st.min, d.did = st.min + (mins or 0), now
    Hero.fx({ energy = -e })
    if x == 1 then d.pr = min(100, d.pr + 12); return L('Дело движется: +12.', 'It moves on: +12.') end
    if rnd(100) <= odds(d) then d.pr = min(100, d.pr + 30); d.q = min(100, d.q + 1); return L('Получилось! +30.', 'It worked! +30.') end
    d.pr = max(0, d.pr - 4)
    Hero.fx({ mood = -6 })
    return L('Не вышло: -4, настроение -6.', 'It did not work: -4, mood -6.')
  elseif op == 5 and d and d.pr >= 100 and now >= d.rest and Scene.waiting() == 0 and select(2, conds(d)) then
    -- the work is done and everything is in place: the turning page comes
    local p = d.p
    d.need = 0
    for _, c in ipairs(w.ch[d.ch][3]) do if c[1] == 'fund' then d.need = c[2] * 40 end end
    if push(2 + d.k * 4 + d.ch, { f = p.f, n = p.n, s = p.s, age = p.age, c = d.k == 2 and d.c or d.home }) and x then U.go('scene') end
  elseif op == 14 then U.go(x, y)
  elseif op == 15 then
    -- the brother's trail goes on to another town of the country (not an abandoned one)
    local list, nat = {}, W.natOf(st.towns[d.c])
    for _, t in ipairs(st.towns) do if t.id ~= d.c and W.natOf(t) == nat and not (st.tl and st.tl[t.id] or {}).gone then list[#list + 1] = t.id end end
    if list[1] then d.c = list[rnd(#list)] end
  elseif op == 16 then
    -- a step of the work (x progress, y quality): hands alone carry it only as far as the craft goes; chances taken
    -- on the way may lift it higher
    w = D:get(42 + o.k)
    local top = 42 + skill(w) * 45 // 100
    o.did, o.pr = now, o.pr + x
    if y < 0 or o.q < top then o.q = clamp(o.q + (y < 0 and y or min(y, top - o.q)), 0, 100) end
    S.Body.gain(w.c[1], 60)
    if o.pr >= 100 then o.pr, o.turn = 100, now + 1 end
  elseif op == 6 then z.past[#z.past + 1] = { z.d.k, z.d.st }; z.d = nil
  elseif op == 7 then z.o = { inc = o.inc, left = o.left }
  elseif op == 8 then x.auto = not x.auto or nil
  elseif op == 9 then
    w = D:get(42 + x)
    if o.k and not o.fin or skill(w) < 35 then return end
    z.o = { k = x, st = 1, pr = 0, q = 38 + skill(w) // 8, inc = o.inc, left = o.left }
    note(6, w.t)
  elseif op == 11 and o.k and not o.fin and not o.turn and now - (o.did or -99) >= 7 then
    w = D:get(42 + o.k)
    local n, q = part(2, 6, 400), o.q
    if x == 3 and h.cash < n then return S.F(L('Не хватает денег: нужно {1}.', 'Not enough money: {1} needed.'), S.money(n)) end
    if x < 3 and h.energy < 20 then return L('Нужно хотя бы 20 бодрости.', 'You need at least 20 energy.') end
    st.min = st.min + mins
    if x == 3 then
      S.pay('hero', { h.town, 'folk' }, n, 'dream')
      o.did, o.q = now, min(100, q + 4)
      return (q >= 70 and L('Знаток молчал пять минут и попросил воды. ', 'The expert was silent for five minutes and asked for water. ')
        or q >= 48 and L('Знаток сказал: «Живое». И показал, где болит. ', 'The expert said: "It lives." And showed where it hurts. ')
        or L('Знаток похвалил погоду. Потом честно сказал остальное. ', 'The expert praised the weather. Then honestly said the rest. '))
        .. L('Вы исправили, что успели. Качество сейчас ', 'You mended what you could. The quality now is ') .. o.q .. '/100.'
    end
    Hero.fx({ energy = x == 1 and -12 or -14 })
    n = skill(w)
    if x == 1 then
      q = rnd(100) <= 35 + n // 2 + (Hero.q(6) + 5) * 2
      act(16, 5 + n // 34, q and 2 or 0)
      return q and L('Сегодня всё ложилось само. Такие дни записывают.', 'Today everything fell into place by itself. One writes such days down.') or L('Медленно. Зато переделывать не придётся.', 'Slow. But there will be nothing to redo.')
    end
    q = rnd(100) <= 62 - n // 3
    act(16, 10 + n // 25, q and -2 or 0)
    return q and L('Быстро. В одном месте вы зажмурились.', 'Fast. At one point you closed your eyes.') or L('Быстро и почти не видно.', 'Fast, and it hardly shows.')
  elseif op == 12 and d then
    -- what the chapter cost goes to the builders of the home town
    local paid = min(d.need or 0, d.fund)
    if paid > 0 then S.pay('world', { d.home, 'biz' }, paid, 'dream') end
    d.fund, d.need = d.fund - paid, nil
    if d.ch >= 4 then act(13); return L('Последняя глава закрыта.', 'The last chapter is closed.') end
    d.ch, d.pr, d.rest, d.since = d.ch + 1, 0, now + (w.last and 200 + rnd(250) or 450 + rnd(600)), now
    if d.k == 2 then act(15) end
    return L('Глава закрыта. Следующая: «', 'The chapter is closed. Next: "') .. T(w.ch[d.ch][1]) .. L('».', '".')
  elseif op == 13 and d then
    local g, k, f, p = d.q >= 75 and 3 or d.q >= 42 and 2 or 1, d.k, h.fame or {}, d.p
    local t = S.st.towns[d.home]
    d.st, d.e, h.fame = g, now, f
    if d.fund > 0 then S.pay('world', 'hero', d.fund, 'dream'); d.fund = 0 end
    note(10 - g, w.t)
    if g > 1 then
      if k ~= 2 and k ~= 4 then f[t.id] = (f[t.id] or 0) + (k == 3 and 15 or 20) * (g - 1) end
      if k == 3 and g == 3 then fx({ gain = 1 }, { v = 24000 }) end
      if k == 2 then befriend(p, d.c, 45 * (g - 1), D:get(76)[10]) end
      if k == 4 and not (h.home and h.home.own and h.home.town == t.id) then
        -- grandfather's house: a small house of the town that nobody owns becomes the hero's
        for i = 1, #t.plots do
          local kd, q = Town.at(t, i)
          if kd and kd.cap > 0 and kd.cap <= 8 and Town.isOpen(t, i) and Town.ownerOf(q) == 0 then
            S.st.outside = S.st.outside + Town.numOf(q)
            t.plots[i] = Town.setCond((q & ~(255 << 8)) | 2 << 16, 8)
            Town.touch(t)
            h.home = { town = t.id, plot = i, own = true }
            break
          end
        end
      end
    end
    push(g == 1 and 38 or 39, { f = p.f, n = p.n, s = p.s, age = p.age, g = g, id = k })
  end
end

-- ---------------------------------------------------------------- time
S.on('week', function()
  local st = S.st
  local h = st and st.hero
  if not h or h.dead then return end
  local z, now = Z(), st.day
  local d, o, x = z.d, z.o, z.z
  -- the royalties of a finished work come wherever the hero is
  if (o.left or 0) > 0 then o.left = o.left - 1; S.pay('world', 'hero', o.inc, 'royalty') end
  if h.jail or h.army or st.way then return end
  if d and (d.st or 0) > 1 then Hero.fx({ mood = d.st == 3 and 3 or 1 }) end
  if d and d.st then d = nil end
  local free = Scene.waiting() == 0
  if not d then
    if free and not z.d and not z.ask and Hero.age() >= 17 and now - h.day0 >= 60 then z.ask = true; push(40, {}) end
  else
    local w = D:get(d.k)
    if d.auto and h.energy >= 40 then act(4, 1, true) end
    if w.last and Hero.age() > w.last then d.q, d.ch = max(0, d.q - 40), 4; act(13)
    elseif now - d.since > 1680 + (d.ch == 1 and 336 or 0) then if free then push(41, { m = w.t }) end
    else act(5) end
  end
  -- the work: a week of its own when asked, and the page that comes after a step
  if o.k and not o.fin then
    local w = D:get(42 + o.k)
    if o.auto and not o.turn and now - (o.did or -99) >= 7 and h.energy >= 45 then Hero.fx({ energy = -10 }); act(16, 4 + skill(w) // 40, rnd(3) == 1 and 1 or 0) end
    if o.turn and now >= o.turn and Scene.waiting() == 0 then
      local a, p = { m = w.t, v = o.st == 4 and part(50, 250, 20000) or part(5, 15, 1500) }, person(rnd(2) == 1)
      if o.st == 3 then a.f, a.n, a.s, a.age = p.f, p.n, p.s, p.age end
      if push(48 + o.st, a) then
        if o.st < 5 then o.st, o.pr, o.turn = o.st + 1, 0, nil else o.turn = now + 200 end
      end
    end
  end
  -- the secret: it begins one day, then the clues come by themselves; the last page again if it was lost on the way
  if x.none or x.fin or Scene.waiting() > 0 then return end
  if not x.k then
    if now >= (x.w or 0) then
      -- the locket needs a mother who can drop a cup, the benefactor a father nobody knew
      local k, ma = rnd(4), false
      for _, q in ipairs(h.pp) do if q.kin == 1 then ma = true end end
      if k == 1 and not ma or k == 4 and not h.noKin then k = h.noKin and 4 or 1 + rnd(2) end
      x.k, x.n, x.q, x.p, x.nx = k, 0, 0, person(k == 1 or k == 3 and h.sex == 2, (k == 1 or k == 4) and 20 or 0), now + 250 + rnd(300)
      note(11, D:get(53 + k).t)
    end
    return
  end
  if x.n == 4 then x.n = 3 end
  if now >= x.nx then
    local v, p = x.k == 4 and (x.n >= 3 and 900 + rnd(12) * 100 or 10 + rnd(20)) * 40 or nil, x.p
    if push(55 + x.k * 4 + min(x.n, 3), { f = p.f, n = p.n, s = p.s, age = p.age, v = v, m = v }) then x.n, x.nx = x.n + 1, now + 420 + rnd(500) end
  end
end)
-- an heir takes over: the dream of a parent may be carried on, the royalties go on, the rest begins anew
S.on('begin', function()
  local st = S.st
  local z, h = st and st.dr, st and st.hero
  if not z or not h or z.d0 == h.day0 then return end
  local d = z.d
  if d and (d.st or d.k == 2) then z.d, z.ask = nil, nil end
  if z.d then z.d.did, z.d.since = -99, st.day end
  z.d0, z.past, z.free = h.day0, {}, nil
  z.o = { inc = z.o.inc, left = z.o.left }
  z.z = { none = rnd(2) == 1 or nil, w = st.day + 500 }
end)
-- what the last page names as left undone
if S.End then table.insert(S.End.left, function()
  local z = S.st.dr
  if not z then return end
  local u, d, o, x = {}, z.d, z.o, z.z
  if d and not d.st then u[1] = S.F(L('мечта «{1}»', 'the dream "{1}"'), T(D:get(d.k).t)) end
  if o.k and not o.fin then u[#u + 1] = S.F(L('дело жизни «{1}»', 'the life\'s work "{1}"'), T(D:get(42 + o.k).t)) end
  if x.k and not x.fin then u[#u + 1] = S.F(L('тайна «{1}»', 'the secret "{1}"'), T(D:get(53 + x.k).t)) end
  return u[1] and table.concat(u, ', ') or nil
end) end

-- ---------------------------------------------------------------- the screens
-- a button that does act(op, x, y) and shows what came of it once
local function cb(op, x, y) return function() local r = act(op, x, y); if type(r) == 'string' and r ~= '' then S.note(r) end end end
-- a box, ticked or not (two pen strokes), and a line of text after it
local function box(g, x, y, on, s, bold)
  U.round(x, y + 4, 16, 16, 3)
  if on then for k = 0, 1 do g:polyline({ x + 3, y + 12 + k, x + 7, y + 16 + k, x + 13, y + 7 + k }) end end
  ;(bold and U.bold or U.text)(x + 26, y, s, 19)
end
-- "are you sure": the title, the text, yes (act op a, then back) and back
-- the one page of "sure?" (U.ask), drawn in place
local function sure(t, x, yes, op, a) return U.screens.ask({ t, x, yes, function() act(op, a) end }) end
U.screens.dream = function(arg)
  local z, now = Z(), day()
  local d = z.d
  if arg == 0 then return sure(L('Оставить мечту?', 'Give up the dream?'), L('Отложенные деньги вернутся. Год новой мечты не будет.', 'The money comes back. No new dream for a year.'), L('Оставить', 'Give up'), 2) end
  if arg then
    local w = D:get(arg)
    return sure(T(w.t) .. '?', T(w.x) .. L(' Всего понадобится около ', ' In all it takes about ') .. S.money(w.cost * 40) .. '.', L('Да, это моя мечта', 'Yes, this is my dream'), 1, arg)
  end
  if not d then
    local b = { { 'h', L('Большая мечта', 'The big dream') }, { 's', L('одна за раз', 'one at a time') },
      { 't', L('Четыре главы и настоящий конец: удача, половина удачи или горький урок. Выберите строку.', 'Four chapters and a real ending: a triumph, half of one or a bitter lesson. Tap a line.') } }
    if (z.free or 0) > now then b[4] = { 't', L('Старая мечта ещё болит. Новую можно выбрать через дней: ', 'The old dream still aches. Days until a new one: ') .. z.free - now .. '.' }; return b end
    for k = 1, 6 do
      local w, was = D:get(k), nil
      for _, q in ipairs(z.past) do was = was or q[1] == k end
      b[#b + 1] = { 'b', T(w.t), cb(14, 'dream', k), L('около ', 'about ') .. S.money(w.cost * 40),
        was and L('было', 'lived') or w.last and Hero.age() > w.last - 8 and L('уже не успеть', 'too late') or nil }
      b[#b + 1] = { 's', T(w.x) }
    end
    return b
  end
  local w = D:get(d.k)
  if d.st then
    local left = 336 - now + d.e
    return { { 'h', T(w.t) }, { 's', T(D:get(37).t[d.st]) }, { 't', say(D:get(30 + d.k)[d.st], d.p) },
      left > 0 and { 't', L('Новую мечту можно выбрать через дней: ', 'You can choose a new dream in days: ') .. left .. '.' } or { 'b', L('Мечтать дальше', 'Dream on'), cb(6) } }
  end
  local c, cs, all = w.ch[d.ch], conds(d)
  local wait = 10 - now + d.did
  local b = { { 'h', T(w.t) }, { 's', L('глава ', 'chapter ') .. d.ch .. L(' из 4', ' of 4') }, { 'h', T(c[1]) }, { 't', say(c[2], d.p) },
    now < d.rest and { 'note', L('Пока тихо: дело созревает. Глава откроется через дней: ', 'All quiet: things are ripening. The chapter opens in days: ') .. d.rest - now .. L('. Откладывать деньги можно уже сейчас.', '. You can already put money aside.') }
      or { 'bar', L('Сделано', 'Done'), d.pr },
    { 'img', #cs * 26 + 4, function(g, x, y)
      for i, q in ipairs(cs) do
        local yy = y + (i - 1) * 26
        box(g, x, yy, q[2] >= q[3], q[1])
        U.text(x + 296, yy, q[3] == 1 and (q[2] >= 1 and L('есть', 'yes') or L('нет', 'no')) or q[4] and S.money(q[2]) .. ' / ' .. S.money(q[3]) or q[2] .. ' / ' .. q[3], 18)
      end
    end } }
  if now < d.rest then
  elseif d.pr >= 100 then b[7] = all and { 'b', L('Пора', 'It is time'), cb(5, 1) } or { 't', L('Дело сделано. Осталось то, что не отмечено выше.', 'The work is done. What is left is unmarked above.') }
  elseif wait > 0 then b[7] = { 's', L('Следующий шаг через дней: ', 'The next step in days: ') .. wait }
  else
    b[7] = { 'b', T(w.w), cb(4, 1) }
    b[8] = { 's', L('2 часа, бодрость -10 · наверняка +12', '2 hours, energy -10 · for sure +12') }
    b[9] = { 'b', T(w.b[1]), cb(4, 2) }
    b[10] = { 's', L('3 часа, бодрость -18 · ', '3 hours, energy -18 · ') .. T(D:get(42).odds[(100 - odds(d)) // 20 + 1]) .. L(': +30, иначе -4', ': +30, otherwise -4') }
  end
  b[#b + 1] = { 's', L('Отложить из кошелька:', 'Put aside from your wallet:') }
  b[#b + 1] = { 'g', { S.money(400), cb(3, 400) }, { S.money(4000), cb(3, 4000) }, { S.money(40000), cb(3, 40000) } }
  b[#b + 1] = { 'b', d.auto and L('Заниматься каждую неделю: да', 'Work on it every week: yes') or L('Заниматься каждую неделю: нет', 'Work on it every week: no'), cb(8, d) }
  if d.k == 2 and hero().town ~= d.c then b[#b + 1] = { 'b', L('Показать на карте', 'Show on the map'), cb(14, 'trip', d.c) } end
  b[#b + 1] = { 'b', L('Оставить мечту', 'Give up the dream'), cb(14, 'dream', 0) }
  return b
end
U.screens.opus = function(arg)
  local o = Z().o
  if arg then local w = D:get(42 + arg); return sure(T(w.t) .. '?', T(w.x), L('Начать', 'Begin'), 9, arg) end
  local b = { { 'h', L('Дело жизни', 'A life\'s work') } }
  if not o.k then
    b[2] = { 's', L('одно, но своё', 'one, but your own') }
    b[3] = { 't', L('Пять шагов, несколько лет, свои руки. Нужно ремесло не ниже 35 из 100. Вещь останется, когда вас не будет.', 'Five steps, several years, your own hands. You need 35 of 100 in the craft. The thing will remain when you are gone.') }
    for i = 1, 6 do
      local w = D:get(42 + i)
      local n = skill(w)
      local cn = T(w.cn[1]) .. L(' или ', ' or ') .. T(w.cn[2]) .. ': ' .. n .. ' / 35'
      b[#b + 1] = { 'b', T(w.t), cb(14, 'opus', i), nil, n < 35 and cn or nil }
      b[#b + 1] = { 's', T(w.x) .. (n < 35 and '' or ' (' .. cn .. ')') }
    end
    return b
  end
  local w = D:get(42 + o.k)
  local st, fin, wait = o.st, o.fin, 7 - day() + (o.did or -99)
  b[2], b[3] = { 's', T(w.t) }, { 't', T(w.x) }
  b[4] = { 'img', 144, function(g, x, y) for i = 1, 5 do box(g, x, y + (i - 1) * 28, fin or i < st, T(w.s[i]), i == st and not fin) end end }
  if fin then
    b[5] = { 't', T(w.r[fin]) .. ((o.left or 0) > 0 and L(' Приносит в неделю ', ' It brings a week ') .. S.money(o.inc) .. '.' or '') }
    b[6] = { 'b', L('Начать новое дело', 'Begin another work'), cb(7) }
    return b
  end
  b[5] = { 'bar', L('Сделано', 'Done'), max(0, o.pr) }
  if o.turn then b[6] = { 't', L('Шаг закончен. На днях что-то случится.', 'The step is done. Something will happen within days.') }
  elseif wait > 0 then b[6] = { 's', L('Следующий раз через дней: ', 'Next time in days: ') .. wait }
  else
    b[6] = { 'b', L('Работать тщательно', 'Work with care'), cb(11, 1) }
    b[7] = { 's', L('3 часа, бодрость -12 · медленно, но хорошо', '3 hours, energy -12 · slow but good') }
    b[8] = { 'b', L('Работать быстро', 'Work fast'), cb(11, 2) }
    b[9] = { 's', L('2 часа, бодрость -14 · вдвое скорее, бывает халтура', '2 hours, energy -14 · twice as fast, sometimes shoddy') }
    b[10] = { 'b', L('Показать знатоку', 'Show it to an expert'), cb(11, 3), S.money(part(2, 6, 400)) }
    b[11] = { 's', L('скажет правду и поможет', 'tells the truth and helps') }
  end
  b[#b + 1] = { 'b', o.auto and L('Заниматься каждую неделю: да', 'Work on it every week: yes') or L('Заниматься каждую неделю: нет', 'Work on it every week: no'), cb(8, o) }
  return b
end
local more = U.dealsMore
more[#more + 1] = { {'Мечта', 'Dream'}, 'dream' }
more[#more + 1] = { {'Дело жизни', 'Life\'s work'}, 'opus' }
U.personMore[#U.personMore + 1] = function(b, p) if p.dr then b[#b + 1] = { 's', S.cap(T(p.dr)) } end end
