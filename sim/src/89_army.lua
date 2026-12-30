-- The army, war and lasting injuries; fights in the ring; music and the band (the old game: src/51_army.lua,
-- 41_ring.lua, 31_band.lua). The words are the old ones; what they come to is tied to this world: a war is between
-- two countries that exist, the army is paid by the capital's treasury, a prize by the owner of the hall or by the
-- public of the town, a concert is played in a building that stands.
-- The mini-games (ids 'soldier', 'command', 'drill', 'fight', 'gig') go through game(): S.Games[id](args, done)
-- when somebody has made them, otherwise the score is counted from the hero's qualities.
-- State: S.st.mil (service, front, injuries, the ring), S.st.band; h.army is true while the hero serves.
local S = Sim
local L, U, Hero, Town, W, Scene = S.L, S.U, S.Hero, S.Town, S.W, S.Scene
local T, F, clamp, max, min, rnd = S.T, S.F, S.clamp, math.max, math.min, S.rnd
local RATE = S.Story and S.Story.RATE or 40
local scr = U.screens
local function hero() return S.st.hero end
local function pct(n) return rnd(100) <= n end
local q = Hero.q

local D = S.data({
  rank = { {'рядовой','private'}, {'сержант','sergeant'}, {'лейтенант','lieutenant'}, {'полковник','colonel'}, {'генерал','general'} },
  part = { {'Первая неделя: учат копать. Копать оказалось главным военным ремеслом.','The first week: they teach you to dig. Digging turned out to be the chief military craft.'}, {'Кухня отстала, зато оркестр догнал. Маршируете под марш и голод.','The kitchen fell behind, but the band caught up. You march to music and hunger.'}, {'В штабе новая карта. Старую отдали повару, на ней остались пятна снабжения.','There is a new map at headquarters. The old one went to the cook, with stains marking the supplies.'},
    {'Дождь третью неделю. Сапоги живут своей жизнью и ходят отдельно.','Rain for the third week. The boots lead a life of their own and walk by themselves.'}, {'Ночью с той стороны пели. Мелодия знакомая, слова чужие.','At night they sang on the other side. A known tune, foreign words.'}, {'Пришла почта. Кому-то прислали носки, и вся рота их обсуждает.','The mail came. Somebody was sent socks, and the whole company discusses them.'},
    {'Говорят, это последнее наступление. В прошлый раз тоже говорили.','They say this is the last offensive. They said so last time too.'}, {'Весна, и над ничьей землёй поёт жаворонок. Обе стороны слушают.','It is spring and a lark sings over no man\'s land. Both sides listen.'}, {'Кто-то посадил на бруствере лук. Он взошёл раньше приказа.','Somebody planted onions on the parapet. They came up before the order did.'} },
  med = { {'медаль «За храбрость»','a medal for bravery'}, {'медаль за спасение товарища','a medal for saving a comrade'}, {'орден, тяжёлый и на булавке','an order, heavy and on a pin'} },
  ends = { {'Дальше вы помните только небо и чьи-то руки под мышками.','After that you remember only the sky and somebody\'s hands under your arms.'}, {'Стемнело. Обе стороны вернулись туда, откуда начали, и обе назвали это успехом.','It grew dark. Both sides went back to where they had begun, and both called it a success.'}, {'Траншея взята. В ней нашлись чай, ещё тёплый, и письмо на чужом языке.','The trench is taken. There was tea in it, still warm, and a letter in a foreign language.'}, {'Траншея взята. В ней нашлись чай, ещё тёплый, и письмо на чужом языке.','The trench is taken. There was tea in it, still warm, and a letter in a foreign language.'},
    {'Фронт прорван. Штаб уезжал на [1940:телегах|грузовиках], карту забыли на столе.','The front is broken. The staff left [1940:on carts|in lorries], and the map was forgotten on the table.'}, {'Всё осталось почти там же. Кроме людей.','Everything stayed almost where it was. Except the people.'}, {'Линия сдвинулась вперёд. На карте это толщина карандаша.','The line moved forward. On the map it is the width of a pencil.'}, {'Прорыв! Враг отходит, бросая кухни. Кухни горячие.','A breakthrough! The enemy retreats leaving its kitchens. They are still hot.'} },
  maim = { arm = { {'Нет руки','A lost arm'}, {'Сила и ловкость меньше на 2. Тяжёлая работа и руль закрыты, пока нет протеза.','Strength and agility are lower by 2. Heavy work and the wheel are closed until there is an artificial arm.'}, { 1, 2, 3, 2 } },
    leg = { {'Нет ноги','A lost leg'}, {'Ловкость и выносливость меньше. Шаг вдвое тяжелее, с протезом легче.','Agility and stamina are lower. Every step is twice as hard, easier with an artificial leg.'}, { 3, 2, 2, 1 } },
    eye = { {'Нет глаза','A lost eye'}, {'Удача меньше на 2. Водителем и в строй не возьмут.','Luck is lower by 2. No driving for a living and no ranks.'}, { 6, 2 } },
    blind = { {'Слепота','Blindness'}, {'Удача меньше на 3. Работа только та, где слушают и говорят: школа, радио, телефон, музыка, управа. Самому за руль нельзя.','Luck is lower by 3. Only work where one listens and speaks: school, radio, telephone, music, the town hall. No driving.'}, { 6, 3 } } },
  kind = { { {'Бокс','Boxing'}, {'Перчатки, судья и гонг. Ценят быстрых.','Gloves, a referee and a gong. The quick do well.'} }, { {'Борьба','Wrestling'}, {'Ковёр, захваты, честные правила. Ценят сильных.','A mat, holds and fair rules. The strong do well.'} }, { {'Бои в подвале','Cellar fights'}, {'Без правил и без врача. Платят втрое, за дверью полиция.','No rules and no doctor. Triple pay, police behind the door.'} } },
  foe = { { {'Студент в очках','A student in glasses'}, {'очки снял, противника не видит','took off his glasses and cannot see you'} }, { {'Пекарь Савва','Savva the Baker'}, {'месит всё, что попадёт под руки','kneads whatever comes to hand'} }, { {'Почтальон Рысь','Lynx the Postman'}, {'за него болеют все собаки района','every dog of the district cheers for him'} },
    { {'Грузчик Тихон','Tikhon the Docker'}, {'молчит, потому что считает удары','silent, because he counts the blows'} }, { {'Мельник Жернов','Millstone the Miller'}, {'глух на оба уха, гонга не слышит','deaf in both ears, cannot hear the gong'} }, { {'Матрос Якорь','Anchor the Sailor'}, {'качается даже на суше','sways even on dry land'} },
    { {'Кузнец Громов','Gromov the Smith'}, {'здоровается так, что пальцы потом находят','shakes hands so that fingers are found later'} }, { {'Мясник Глыба','Boulder the Butcher'}, {'перед боем извиняется','apologises before the fight'} }, { {'Чемпион Железный Марк','Iron Mark the Champion'}, {'проиграл один раз, часам','lost once, to a clock'} } },
  style = { { {'Народные песни','Folk songs'}, 0, 2100 }, { {'Вальсы и романсы','Waltzes and romances'}, 0, 1950 }, { {'Духовой оркестр','Brass band'}, 1850, 2100 }, { {'Джаз','Jazz'}, 1917, 2100 }, { {'Танго','Tango'}, 1905, 2100 }, { {'Рок-н-ролл','Rock and roll'}, 1955, 2100 }, { {'Авторская песня','Songs with a guitar'}, 1955, 2100 }, { {'Электронная музыка','Electronic music'}, 1980, 2100 } },
  inst = { {'скрипка','violin'}, {'барабаны','drums'}, {'бас','bass'}, {'труба','trumpet'}, {'аккордеон','accordion'}, {'рояль','piano'}, {'голос','voice'} },
  songk = { {'быстрая','fast'}, {'медленная','slow'}, {'шуточная','funny'} },
  names = { {'Три чемодана','Three Suitcases'}, {'Поздний трамвай','The Late Tram'}, {'Северный ветер','North Wind'}, {'Медный чайник','The Copper Kettle'}, {'Соседи снизу','The Downstairs Neighbours'}, {'Лунные столяры','Moon Carpenters'}, {'Второе дыхание','Second Wind'}, {'Запасной выход','Emergency Exit'}, {'Рыжий кот','The Ginger Cat'}, {'Полный вагон','A Full Carriage'} },
  ta = { {'Последний','The last'}, {'Мокрый','The wet'}, {'Соседский','The neighbour\'s'}, {'Ночной','The night'}, {'Бумажный','The paper'}, {'Старый','The old'}, {'Влюблённый','The loving'}, {'Чужой','Another\'s'}, {'Синий','The blue'}, {'Пьяный','The tipsy'} },
  tb = { {'трамвай','tram'}, {'зонт','umbrella'}, {'перрон','platform'}, {'снег','snow'}, {'почтальон','postman'}, {'вальс','waltz'}, {'маяк','lighthouse'}, {'чемодан','suitcase'}, {'фонарь','lantern'}, {'дождь','rain'}, {'адрес','address'}, {'барабан','drum'} },
  hall = { { {'На улице, у фонтана','In the street, by the fountain'}, 40, 0, 30, '', 0, 2, 'folk' }, { {'Кафе','A cafe'}, 70, 3, 90, 'coffee drink', 0, 2, 'biz' }, { {'Клуб','A club'}, 220, 18, 75, 'dance', 18, 3, 'gov' },
    { {'Театр','The theatre'}, 700, 80, 50, 'show', 40, 4, 'biz' }, { {'Стадион','The stadium'}, 4000, 350, 25, 'sport', 70, 6, 'gov' } },
  good = { {'Пол ходит ходуном. Буфетчица танцует с огнетушителем.','The floor heaves. The barmaid dances with a fire extinguisher.'}, {'На последней ноте никто не хлопает: боятся спугнуть.','Nobody claps at the last note: they fear to scare it off.'}, {'Часы забыты. Потолок тоже.','The watch is forgotten. So is the ceiling.'}, {'Хохот, потом тишина, потом они ваши.','Laughter, then silence, then they are yours.'}, {'Поют все. Вы просто держите микрофон.','Everyone sings. You merely hold on.'} },
  bad = { {'Быстрая вышла быстрее зала.','The fast one was faster than the hall.'}, {'Медленно. Слишком. Кто-то зевнул в тональности.','Slow. Too slow. Somebody yawned in key.'}, {'Соло понравилось тому, кто его играл.','The solo pleased the one who played it.'}, {'Шутка дошла до пятого ряда и там осталась.','The joke reached the fifth row and stayed there.'}, {'Главную песню истратили не вовремя.','The big song was spent at the wrong time.'} },
  maimed = { t = {'Другая жизнь','Another life'}, x = {'{n} Первую неделю все говорят шёпотом, как будто вы спите. Потом надоедает и им, и вам.','{n} For the first week everybody whispers as if you were asleep. Then both they and you grow tired of it.'}, o = {
    { {'Учиться всему заново','Learn everything again'}, { mood = 8, stress = -8, energy = -12 }, {'На третий день вы завязали шнурок. На десятый чужой.','On the third day you tied your shoelace. On the tenth, somebody else\'s.'} },
    { {'Найти таких же и поговорить','Find others like you and talk'}, { mood = 14, stress = -14 }, {'Их оказалось целое кафе. Шутят так, что здоровые краснеют.','There was a whole cafe of them. Their jokes make the healthy blush.'} },
    { {'Закрыть шторы','Draw the curtains'}, { mood = -8, stress = 6 }, {'Через неделю шторы открыла соседка. Без стука, с супом.','A week later a neighbour opened the curtains. Without knocking, with soup.'} } } },
  pension_first = { t = {'Пенсия','A pension'}, x = {'Пришла бумага с тремя печатями: вам назначена пенсия по увечью. В графе «причина» кто-то вывел красивым почерком: «Родина».','A paper with three stamps has come: you have a disability pension. In the box "cause" somebody wrote in a fine hand: "The country".'}, o = { { {'Расписаться','Sign for it'}, { mood = 5 }, {'Деньги будут приходить каждую неделю.','The money will come every week.'} } } },
  army_call = { t = {'Часть поднята по тревоге','The unit is called out'}, x = {'Война. Ваша часть уходит сегодня. На плацу непривычно тихо, даже старшина говорит обычным голосом.','It is war. Your unit leaves today. The parade ground is unusually quiet, and even the sergeant major speaks in an ordinary voice.'}, o = {
    { {'Идти вместе со всеми','Go with the others'}, sp = 'go' },
    { {'Подать в отставку','Resign'}, { fame = -8 }, {'Рапорт приняли молча. Чернила одолжили свои.','Your paper was taken in silence. They lent you the ink.'}, sp = 'quit' } } },
  draft = { t = {'Повестка','The call-up papers'}, x = {'Почтальон вручил её под роспись и почему-то извинился. Явиться с ложкой, кружкой и сменой белья. Война идёт, и страна вспомнила вас по имени.','The postman handed it over against a signature and for some reason apologised. Report with a spoon, a mug and a change of linen. The war goes on, and the country has remembered you by name.'}, o = {
    { {'Явиться на сборный пункт','Report to the recruiting office'}, sp = 'go' },
    { {'Спрятаться у знакомых','Hide with friends'}, { fame = -6, mood = -6 }, {'Три недели на чужом чердаке. Повестку вернули с пометкой «адресат выбыл». На площадь лучше не ходить.','Three weeks in somebody\'s attic. The papers went back marked "gone away". Better keep off the square.'}, sp = 'hide', alt = {'Патруль пришёл на третий день: кто-то из соседей умеет считать тарелки.','A patrol came on the third day: one of the neighbours can count plates.'} },
    { {'Бежать за границу','Flee abroad'}, false, {'Бумаги ходят по канцеляриям дней десять. Если к тому времени вы будете по ту сторону границы, закон этой страны вас не достанет. Если нет, придёт патруль.','The papers take about ten days to go round the offices. If by then you are on the other side of the border, the law of this country will not reach you. If not, a patrol will come.'}, sp = 'run' } } },
  patrol = { t = {'Патруль','A patrol'}, x = {'Двое с повязками и третий с бумагой. В бумаге ваше имя, написанное без ошибок.','Two men with armbands and a third with a paper. The paper has your name on it, spelt without a mistake.'}, o = { { {'Идти с ними','Go with them'}, sp = 'go' } } },
  ring_fix = { t = {'Предложение перед боем','An offer before the fight'}, x = {'Человек пахнет сигарой и чужими деньгами. «В субботу ты ляжешь во втором раунде. Вот {n}. Если не ляжешь, ляжешь в воскресенье».','He smells of cigars and other people\'s money. "On Saturday you go down in the second round. Here is {n}. If you do not, you go down on Sunday."'}, o = {
    { {'Взять и лечь','Take it and go down'}, { fame = -6, mood = -12 }, {'Вы упали красиво. Мальчишка на галёрке заплакал, он ставил на вас пятак.','You fell beautifully. A boy in the gallery cried; he had bet a nickel on you.'}, mark = 'crook', sp = 'fixtake' },
    { {'Отказаться','Refuse'}, { fame = 4 }, {'Он пожал плечами и поставил на вас.','He shrugged and put his money on you.'}, mark = 'honest', sp = 'fixno', fx2 = { fame = 4, health = -16 }, alt = {'В воскресенье вас встретили втроём. Зато в субботу вы победили.','On Sunday three of them met you. But on Saturday you won.'} },
    { {'Взять деньги и победить','Take the money and win'}, false, {'Вы победили и взяли дважды. Ночью под окнами кто-то долго молчал.','You won and were paid twice. At night somebody was silent under your windows for a long time.'}, mark = 'crook', sp = 'fixwin', fx2 = { health = -18 }, alt = {'Вас побили честно, и это обиднее всего.','You were beaten fairly, which hurts the most.'} } } },
  bd_fight = { t = {'Спор о названии','A quarrel about the name'}, x = {'{n} считает, что на афише фамилии надо писать по алфавиту. {Его|Её} фамилия, разумеется, на нужную букву.','{n} thinks the names on the poster should go by the alphabet. {His|Her} name, naturally, starts with the right letter.'}, o = {
    { {'Писать по алфавиту','By the alphabet then'}, { band = 10, mood = -3 }, {'Афиша стала длиннее, а группа дружнее.','The poster got longer and the group got closer.'} },
    { {'Писать только название','Only the group\'s name'}, { band = -8, pop = 2 }, {'Обиделись все поровну. Это тоже единство.','Everyone was equally hurt. That is unity too.'} } } },
  bd_fan = { t = {'Поклонник','An admirer'}, x = {'Он ходит за вами третий город подряд, знает все слова и поправляет, если вы ошибаетесь.','He has followed you through three towns, knows every word and corrects you when you slip.'}, o = {
    { {'Взять носить инструменты','Let him carry the instruments'}, { pop = 3, energy = 8 }, {'Он носит бережно и рассказывает о вас всем вокзалам.','He carries them with care and tells every station about you.'} },
    { {'Подписать карточку','Sign a photograph'}, { pop = 1, mood = 8 }, {'Он попросил написать: «Слова на второй строке верны».','He asked you to write: "The words of line two are correct."'} } } },
  bd_crit = { t = {'Критик','The critic'}, x = {'В газете пишут: «Музыканты смело обошлись без таланта». Подпись неразборчива.','The paper says: "The musicians bravely did without talent." The signature cannot be read.'}, o = {
    { {'Напечатать это на афише','Print it on the poster'}, { pop = 4, mood = 10 }, {'Народ пошёл проверить лично.','People came to check in person.'} },
    { {'Репетировать назло','Rehearse out of spite'}, { energy = -18, stress = 5, muz = 4 }, {'Критик пришёл снова и забыл карандаш.','The critic came again and forgot his pencil.'} } } },
  bd_lost = { t = {'Чемодан без ручки','The lost case'}, x = {'Инструмент уехал в багажном вагоне не туда. В ответ пришла телеграмма: «Играет хорошо, вернём завтра».','An instrument went off in the wrong luggage van. A telegram came: "Plays well, will return tomorrow."'}, o = {
    { {'Играть на чём есть','Play what is at hand'}, { pop = 3, energy = -12 }, {'Кастрюля звучала честно. Просили повторить с кастрюлей.','The saucepan sounded honest. They asked for an encore with the saucepan.'} },
    { {'Взять напрокат · $9','Hire another · $9'}, { cash = -9, stress = -3 }, {'На прокатном кто-то выцарапал: «Не унывай».','Somebody had scratched on it: "Cheer up."'} } } },
  bd_radio = { t = {'Радио зовёт','The radio calls'}, x = {'Дают шесть минут в прямом эфире, между прогнозом погоды и ценами на зерно.','They give you six minutes live, between the weather and the price of grain.'}, o = {
    { {'Сыграть новое','Play something new'}, { pop = 9, mood = 10 }, {'Вас слышали в каждой кухне.','You were heard in every kitchen.'}, sp = 'radio', fx2 = { pop = 1, stress = 6 }, alt = {'Зерно понравилось больше.','The grain was liked better.'} },
    { {'Сыграть проверенное','Play the sure thing'}, { pop = 5 }, {'Диктор забыл объявить цены и никто не заметил.','The speaker forgot the prices and nobody noticed.'} } } },
  bd_twin = { t = {'Двойники','The doubles'}, x = {'В соседнем городе выступает группа с вашим названием. Фальшивят, говорят, но с душой.','In the next town a group performs under your name. Out of tune, they say, but with soul.'}, o = {
    { {'Приехать и выйти вместе с ними','Come and join them on stage'}, { pop = 7, energy = -15, mood = 12 }, {'Публика выбирала настоящих и ошиблась. Зато весело.','The public guessed who was real and got it wrong. But it was fun.'} },
    { {'Подать в суд · $12','Go to court · $12'}, { cash = -12, pop = 2 }, {'Судья попросил спеть. Вы выиграли по слуху.','The judge asked for a song. You won by ear.'} } } },
  bd_offer = { t = {'Переманивают','Poached'}, x = {'{n}: предложение от знаменитого оркестра. Жалованье, фрак и собственный крючок для шляпы.','{n} has an offer from a famous orchestra: a salary, tails and a personal hat peg.'}, o = {
    { {'Доплатить $30 и повесить крючок','Pay $30 and put up a peg'}, { cash = -30, band = 14 }, {'Крючок решил всё.','It was the peg that settled it.'} },
    { {'Отпустить с оркестром','Let the bird fly'}, false, {'На прощание сыграли вдвоём. Потом место у сцены опустело.','You played a farewell duet. Then a place on the stage stood empty.'}, sp = 'letgo' } } },
  bd_yard = { t = {'Песня во дворе','A song in the yard'}, x = {'Дети поют вашу песню. Слова у них другие, про козу, и надо признать: складнее.','Children are singing your song. Their words are different, about a goat, and it must be said: better.'}, o = {
    { {'Взять куплет про козу','Take the goat verse'}, { pop = 4, mood = 10 }, {'Авторам выдали мороженое. На следующий день их было двадцать.','The authors were paid in ice cream. The next day there were twenty of them.'} },
    { {'Спеть им как надо','Sing it the right way'}, { mood = 6, pop = 1 }, {'Выслушали. «С козой лучше».','They heard you out. "The goat is better."'} } } },
})

-- Small things shared by the three parts -------------------------------------------------------------------------
local function my()
  local st = S.st
  local m = st.mil
  if not m then m = { dr = 0, rw = 0, rl = 0, rr = { 0, 0, 0 }, rlast = -9, rch = {}, rwon = 0 }; st.mil = m end
  return m
end
-- the service record while the hero is at the front: the screens are closed to him then
local function front()
  local st = S.st
  local m = st and st.mil
  local f = m and m.f
  return f and f.war and st.hero and not st.hero.dead and f or nil
end
-- fame goes through S.Self.fame (42_self): a good name grows as the town lets it
local function fame(id, n) S.Self.fame(id, n) end
local function tell(pair, ...) if S.Press then S.Press.note('life', pair, 0, ...) else S.news(pair, 0, ...) end end
-- money to the hero from an account, as much of the sum as the account has; money from the hero, as much as he has
local function give(acct, sum, why)
  if acct ~= 'world' then sum = min(sum, max(0, S.st.towns[acct[1]][acct[2]])) end
  if sum > 0 then S.pay(acct, 'hero', sum, why) end
  return sum
end
local function take(acct, sum, why)
  sum = min(sum, max(0, hero().cash))
  if sum > 0 then S.pay('hero', acct, sum, why) end
  return sum
end
-- the treasury of a country stands in its capital
local function gov(nat)
  nat = nat or W.natOf(Hero.town())
  for id, t in ipairs(S.st.towns) do if t.cap and (t.nat or 1) == nat then return { id, 'gov' } end end
  return { 1, 'gov' }
end
local function crime(kind) if S.Law then S.Law.crime(kind, hero().town, 0); return true end end
-- why a thing cannot be begun now; then the time and the strength it takes
local function cant(mins, energy)
  if S.st.min + mins > S.DAY then return L('Сегодня уже не успеть.', 'Too late for that today.') end
  if energy and hero().energy < energy + 5 then return L('Нет сил. Сначала отдохните.', 'No strength left. Rest first.') end
end
local function use(mins, energy)
  S.st.min = S.st.min + mins
  if energy then Hero.fx({ energy = -energy }) end
end
-- A mini-game: the one somebody has made, or the score 0..100 the hero's qualities give (a.base is the middle)
local function game(id, a, done)
  local G = S.Games and S.Games[id]
  if G then return G(a, done) end
  done(clamp(a.base + rnd(41) - 21, 0, 100))
end
-- how a thing is likely to end, in words
local function odds(base)
  return base >= 66 and L('дело верное', 'a sure thing') or base >= 52 and L('скорее получится', 'likely to go well') or base >= 40 and L('как повезёт', 'a matter of luck') or L('едва ли', 'hardly')
end
local function oval(g, x, y, a, b)
  local c = a * 2 // 3
  g:polyline({ x - a, y, x - c, y - b, x + c, y - b, x + a, y, x + c, y + b, x - c, y + b, x - a, y })
end

-- The band's name among people (needed by what a page changes) ---------------------------------------------------
local function addPop(b, id, n)   -- in tenths of a point, 0..1000
  local v = clamp((b.pop[id] or 0) + n, 0, 1000)
  b.pop[id] = v > 0 and v or nil
end
local function moods(b, n) for _, m in ipairs(b.m) do m.h = clamp(m.h + n, 0, 100) end end

-- What a page changes: the table of the old game. cash is in old dollars; nerves and mood are one thing here
local function fx(t)
  local h = hero()
  local id = h.town
  -- the body and fame: the one applier of 42_self; the money and the band are this module's own
  S.Self.apply(t, { as = { cash = '_', pop = '_', band = '_', muz = '_' } })
  if t.cash then
    if t.cash > 0 then give({ id, 'folk' }, t.cash * RATE, 'scene') else take({ id, 'biz' }, -t.cash * RATE, 'scene') end
  end
  local b = S.st.band
  if b then
    if t.pop then for k in pairs(b.pop) do addPop(b, k, t.pop * 10) end; addPop(b, id, t.pop * 10) end
    if t.band then moods(b, t.band); b.tie = clamp(b.tie + t.band // 2, 0, 100) end
    if t.muz then b.sk = min(100, b.sk + t.muz) end
  end
end

-- Lasting injuries: the body of 41_body is the one record. A kind of injury is a part and a level
-- (arm: arms 2, leg: legs 2, eye: one eye more, blind, lame: legs 1, deaf: ears 2); shell shock is a trait
local Maim = {}
S.Maim = Maim
local BP = S.BodyParts
local KIND = { arm = { 'arms', 2 }, leg = { 'legs', 2 }, lame = { 'legs', 1 }, blind = { 'eyes', 3 }, deaf = { 'ears', 2 } }
-- the old question "is there such an injury": 1 without an aid, 2 with one
-- the name of a lasting injury, as the body names it (or the trait's own name)
local function trPair(k)
  local m = KIND[k] or k == 'eye' and { 'eyes', 2 }
  if m then return BP.PARTS_WORD(m[1], m[2]) end
  local d = D:get('maim')[k]
  return d and d[1] or S.Story and S.Story.TRAITS[k] and S.Story.TRAITS[k][1] or { k, k }
end
local function has(k)
  local h = hero()
  if k == 'eye' then return BP.get(h, 'eyes') == 2 and 1 or nil end
  local m = KIND[k]
  if not m then local t = h.traits; return t and t[k] or nil end
  if BP.get(h, m[1]) ~= m[2] then return nil end
  return h.aid and h.aid[m[1]] and 2 or 1
end
Maim.has = has
function Maim.any() return BP.marked(hero()) end
-- what the hero can no longer do for a living: nil or the reason
function Maim.unfit(tier)
  local h = hero()
  if tier < 3 then local no = BP.able(h, 'see'); if no then return no end end
  if tier == 1 then local no = BP.able(h, 'heavy'); if no then return no end end
end
local push
-- k: arm, leg, eye, blind, lame, shell, deaf. Answers the kind that came of it, or nil when nothing new
function Maim.give(k, war, why)
  local h, m = hero(), my()
  local t = h.traits
  if not t then t = {}; h.traits = t end
  local done
  if k == 'eye' then
    local e = BP.get(h, 'eyes')
    if e >= 3 then return end
    done = BP.set(h, 'eyes', e >= 2 and 3 or 2)
    if e >= 2 then k = 'blind' end
  elseif KIND[k] then done = BP.set(h, KIND[k][1], KIND[k][2])
  elseif not t[k] then t[k] = true; done = true end
  if not done then return end
  Hero.fx({ health = -min(15, max(0, h.health - 8)), mood = -25 }, war and 'war' or 'ill')
  if war then m.pen = max(m.pen or 0, Town.wage(Hero.town(), 420) * 35 // 100) end
  local part = KIND[k] and KIND[k][1] or k == 'eye' and 'eyes'
  if part then tell({ '{1}: {2}. {3}Это навсегда.', '{1}: {2}. {3}This is for life.' }, BP.name(part), BP.word(h, part), why and (T(why) .. ' ') or '')
  else tell({ '{1}: это навсегда.', '{1}: this is for life.' }, S.Story and S.Story.TRAITS[k] and S.Story.TRAITS[k][1] or { k, k }) end
  if h.job and Hero.unfit(h.job.tier, S.st.towns[h.job.town], h.job.plot) then Hero.lose({ 'С работой пришлось проститься.', 'The job had to go.' }) end
  if war and not front() then push('maimed', { tr = k }) end
  return k
end
-- a hurt that heals: the body's own module knows how, otherwise it is health alone
local function hurt(kind, n)
  if S.Body and S.Body.hurt then return S.Body.hurt(kind) end
  Hero.fx({ health = -min(n, max(0, hero().health - 6)) }, 'war')
end
local oldUnfit = Hero.unfit
function Hero.unfit(tier, t, plot) return Maim.unfit(tier) or oldUnfit(tier, t, plot) end
Hero.CAUSE.war = {'война','war'}
-- the hospital: an artificial arm or leg (the country pays for a veteran), an operation for a clouded eye
local function aid(t, k)
  local h, m = hero(), my()
  local price = Town.wage(t, 420) * (k == 'blind' and 16 or 8) // 5
  local free = k ~= 'blind' and m.vet
  local label = (k == 'arm' and L('Протез руки · ', 'An artificial arm · ') or k == 'leg' and L('Протез ноги · ', 'An artificial leg · ') or L('Операция на глазах · ', 'Eye surgery · '))
    .. (free and L('ветерану бесплатно', 'free for a veteran') or S.money(price))
  local no = cant(k == 'blind' and 300 or 180) or not free and h.cash < price and F(L('Нужно {1}.', 'You need {1}.'), S.money(price))
  return { 'b', label, function()
    use(k == 'blind' and 300 or 180)
    if free then local a = gov(); price = min(price, max(0, S.st.towns[a[1]].gov)); if a[1] ~= t.id then S.pay(a, { t.id, 'gov' }, price, 'care') end
    else S.pay('hero', { t.id, 'gov' }, price, 'care') end
    if k == 'blind' then
      if pct(S.year() >= 1970 and 93 or 75) then
        m.cat = nil
        BP.set(h, 'eyes', 1, true)
        tell({ 'Зрение вернулось.', 'Sight came back.' })
        S.note(L('Повязку сняли. Первое, что вы увидели, чьи-то очки и улыбка над ними.', 'The bandage came off. The first thing you saw was a pair of glasses and a smile above them.'))
      else S.note(L('Не помогло. Врач долго мыл руки и молчал.', 'It did not help. The doctor washed his hands for a long time in silence.')) end
      return
    end
    BP.give(h, KIND[k][1])   -- the body gives back all the lost arm or leg took
    S.note(k == 'arm' and L('Протез скрипит и здоровается за руку первым. Привыкнете за неделю.', 'The artificial arm creaks and is the first to shake hands. You will get used to it in a week.')
      or L('Протез стучит по мостовой громче сапога. Зато вы идёте сами.', 'The artificial leg knocks louder than a boot. But you walk by yourself.'))
  end, nil, no or nil }
end

-- The army -------------------------------------------------------------------------------------------------------
local PAY = { 420, 560, 900, 1400, 1900 }   -- a week by the rank, in cents of 1900
local function rank(r) return D:get('rank')[r] end
-- The war that goes on, as this module remembers it: the two countries (b is 0 when the enemy is beyond the map),
-- which way it leans, what the hero did about his papers
local function war()
  local st, m = S.st, my()
  local ev = S.Press and S.Press.active('war', st.hero.town)
  if not ev then return end
  local w = m.w
  if not w or w.at ~= ev.at or w.d0 ~= ev.left + st.day // 7 then
    local nn = st.nn or 1
    local a = W.natOf(st.towns[ev.at] or Hero.town())
    w = { at = ev.at, d0 = ev.left + st.day // 7, a = a, b = nn > 1 and (a + S.hash(st.seed, ev.at, st.day, 89) % (nn - 1)) % nn + 1 or 0, tilt = 0 }
    m.w = w
  end
  return w
end
-- is the country at war: the record or nil
local function atWar(nat)
  local w = war()
  return w and (w.b == 0 or w.a == nat or w.b == nat) and w or nil
end
-- Begins the service. Answers what was said at the door
local function enlist(toWar)
  local h, m = hero(), my()
  local w = toWar and war()
  if w then w.called = true end
  if m.f then
    if toWar and not m.f.war then m.f.war, m.f.n, m.f.sum, m.f.q, m.f.at, m.f.pro = true, 1, 0, rnd(3), S.st.day + 21, true end
    return L('Вам выдали сапоги, ложку и номер. Сапоги малы.', 'You were given boots, a spoon and a number. The boots are small.')
  end
  if h.mayor then return L('Мэра не призывают.', 'A mayor is not called up.') end
  if h.jail then return L('Из-за решётки не призывают.', 'Nobody is called up from behind bars.') end
  local age = Hero.age()
  if age < 18 then if w then w.called = nil end; return L('Вам нет восемнадцати. «Подрастите», сказал [1950:писарь|дежурный] и вернул бумагу.', 'You are not eighteen yet. "Grow up first," said the clerk and gave the paper back.') end
  if age > 50 then return h.sex == 2 and L('Вам сказали: «Спасибо, мать. Без вас».', 'They said: "Thank you, but no."') or L('Вам сказали: «Спасибо, отец. Без вас».', 'They said: "Thank you, but no."') end
  if BP.able(h, 'army') then
    return L('Комиссия посмотрела и вздохнула: ', 'The medical board looked and sighed: ') .. L('в строй не берут', 'not taken into the ranks') .. L('. Вас отпустили домой.', '. You were sent home.')
  end
  local j = h.job
  if j then
    Hero.settle(j)
    j.wn=0
    h.job=nil
  end
  m.f = { r = m.mil or h.edu >= 3 and 3 or 1, n = 1, sum = 0, q = rnd(3), at = S.st.day + 21, job = toWar and j or nil, nat = W.natOf(Hero.town()), town = h.town, war = toWar or nil }
  h.army = true
  tell(toWar and { 'Вы ушли на фронт.', 'You have gone to the front.' } or { 'Вы поступили на военную службу.', 'You have joined the army.' })
  if toWar then U.home('front') end
  return L('Вам выдали сапоги, ложку и номер. Сапоги малы.', 'You were given boots, a spoon and a number. The boots are small.')
end
local function leave() my().f = nil; hero().army = nil end
local function die()
  local h = hero()
  h.health, h.hurt = 0, { war = 100 }
  Hero.die()
  S.forget(); U.home('dead')
end
-- What a battle came to: the old game's stars (0..3) and wounds are read from the score
local function fought(score)
  local h, m = hero(), my()
  local f = m.f
  if not f then return end
  local cmd = f.r >= 4
  local stars = score >= 78 and 3 or score >= 52 and 2 or score >= 28 and 1 or 0
  local hit = cmd and 0 or stars == 0 and 3 or stars == 1 and rnd(2) or stars == 2 and rnd(2) - 1 or 0
  local out = { T(D:get('ends')[(cmd and 5 or 1) + stars]) }
  f.sum, f.n, f.q, f.at = f.sum + stars, f.n + 1, rnd(3), S.st.day + 21
  m.dr = min(100, m.dr + 5 + stars * 2)
  Hero.fx({ mood = -8 })
  if not cmd then
    Hero.fx({ health = -min(hit * 14, max(0, h.health - 12)) }, 'war')
    if hit >= 3 and pct(S.year() < 1943 and 14 or 9) then
      tell({ 'Не вернулся с поля боя.', 'Did not come back from the battlefield.' })
      return die()
    end
    if pct(hit >= 3 and 55 or hit == 2 and 14 or hit == 1 and 3 or 0) then
      local k = Maim.give(({ 'arm', 'leg', 'eye', 'lame', 'shell', 'deaf', 'arm', 'leg', 'eye', 'blind' })[rnd(10)], true)
      if k then out[#out + 1] = L('Ранение на фронте.', 'Wounded at the front.') .. ' ' .. T(trPair(k)) .. L(': это навсегда.', ': this is for life.'); f.home = true end
    elseif hit >= 3 then
      out[#out + 1] = L('Месяц госпиталя, и снова целы.', 'A month in hospital, and you are whole again.')
      hurt(rnd(2) == 1 and 'cut' or 'ribs', 0)
    end
    if stars > 0 and hit < 2 and pct(20) then f.med = max(f.med or 0, 2) end
    if hit >= 3 and not f.home and rnd(2) == 1 then f.home = true end
  elseif stars == 0 and pct(5) then
    tell({ 'Снаряд попал в штаб.', 'A shell hit the headquarters.' })
    return die()
  end
  if stars == 3 then f.med = max(f.med or 0, cmd and 3 or 1) end
  if stars >= 2 and f.r ~= 3 and f.r ~= 5 and pct(stars == 3 and 75 or 35) then
    f.r = f.r + 1
    out[#out + 1] = L('Вас повысили: ', 'You are promoted: ') .. T(rank(f.r)) .. '.'
  elseif stars == 3 and f.r == 3 and h.edu >= 2 and rnd(3) == 1 then
    f.r = 4
    out[#out + 1] = L('Вам дали полк: вы полковник.', 'You were given a regiment: you are a colonel.')
  end
  if f.n > 3 or f.home then f.over = true end
  -- the war itself leans the way the battles went, most of all when the hero commands
  local w = m.w
  if w then w.tilt = clamp(w.tilt + (stars * 2 - 3) * (cmd and 6 or 2) * (f.nat == w.a and 1 or -1), -60, 60) end
  S.save()
  S.note(table.concat(out, ' '))
end
local function battle()
  local m = my()
  local f = m.f
  local cmd = f.r >= 4
  local lv = clamp(f.n - (m.dr >= 45 and 1 or 0), 1, 3)
  game(cmd and 'command' or 'soldier', { id = 'front', lv = lv, hard = true,
    base = 56 + (cmd and q(4) * 8 or q(3) * 5 + q(6) * 4 + q(2) * 2) + m.dr // 5 - lv * 6 }, fought)
end
local function home()
  local h, m = hero(), my()
  local f = m.f
  m.mil = max(m.mil or 0, f.r)
  give(gov(f.nat), (30 + f.r * 15) * RATE, 'army')
  m.vet = { y = S.year(), m = f.med or m.vet and m.vet.m or 0 }
  if f.med then
    m.dr = min(100, m.dr + 4)
    fame(h.town, f.med * 5)
    tell({ 'Фронт позади. Чин: {1}, награда: {2}.', 'The front is behind you. Rank: {1}, award: {2}.' }, rank(f.r), D:get('med')[f.med])
  else tell({ 'Фронт позади. Чин: {1}.', 'The front is behind you. Rank: {1}.' }, rank(f.r)) end
  local j = f.job
  local t = j and S.st.towns[j.town]
  local note
  if f.pro and not f.home and not Maim.any() then
    f.war, f.over, f.med = nil, nil, nil
    note = L('Часть вернулась в казармы, и вы с ней.', 'The unit is back in its barracks, and you with it.')
  else
    leave()
    if f.pro then note = L('Вас проводили со службы с почётом и пенсией.', 'You were seen off from the service with honours and a pension.') end
    if j and j.town == h.town and Town.isOpen(t, j.plot) and not Hero.unfit(j.tier, t, j.plot) then
      j.miss = 0; h.job = j
      note = L('Место на работе сохранили.', 'Your post was kept for you.')
    end
  end
  if m.w then m.w.called = true end
  if m.pen and not m.seen1 then
    for _, k in ipairs{ 'blind', 'leg', 'arm', 'eye' } do if has(k) then m.seen1 = true; push('maimed', { tr = k }); break end end
  end
  S.save()
  U.home('hero')
  if note then S.note(note) end
end
local function desert()
  local h, m = hero(), my()
  local war = m.f.war
  leave()
  m.mil = nil
  tell({ 'Ушёл с фронта без разрешения.', 'Left the front without leave.' })
  U.home('hero')
  if not war then
    fame(h.town, -4)
    return S.note(L('Рапорт приняли молча. Чернила одолжили свои.', 'Your paper was taken in silence. They lent you the ink.'))
  end
  if pct(48 + q(3) * 6 + q(6) * 4) then
    fame(h.town, -10)
    S.note(L('Три ночи лесом и чужими сараями. Вас не нашли, но на площадь лучше не ходить.', 'Three nights through woods and other people\'s barns. They did not find you, but better keep off the square.'))
  else
    if not crime('desert') then fame(h.town, -20); h.traits = h.traits or {}; h.traits.record = true end
    S.note(L('Патруль встретил вас у второго сарая.', 'A patrol met you at the second barn.'))
  end
end
local function drilled(score)
  local m = my()
  local f = m.f
  m.dr = min(100, m.dr + 1 + score // 34)
  local s = score >= 70 and L('Старшина посмотрел на вас и ничего не сказал. Выше похвалы у него нет.', 'The sergeant major looked at you and said nothing. He has no higher praise.')
    or score >= 35 and L('Строевая, стрельбище, полоса. К вечеру сапоги стали как раз.', 'Drill, the range, the obstacle course. By evening the boots fitted.')
    or L('На полосе вы застряли под проволокой. Рота ждала и давала советы.', 'On the course you got stuck under the wire. The company waited and gave advice.')
  if f and score >= 60 and f.r < 3 and m.dr >= f.r * 30 and pct(15) then
    f.r = f.r + 1
    s = s .. ' ' .. L('Вас повысили: ', 'You are promoted: ') .. T(rank(f.r)) .. '.'
  end
  S.note(s .. ' ' .. L('Выучка ', 'Drill ') .. m.dr .. '.')
end
-- the picture of the front: a dugout, a parapet of sandbags, wire, far smoke
local function trench(g, x, y, w, h)
  local z = y + h - 28
  g:polyline({ x, y + 62, x + 82, y + 48, x + 172, y + 56, x + 272, y + 44, x + 372, y + 54, x + w, y + 46 })
  for k = 0, 2 do for e = 0, 3 do oval(g, x + 316 + k * 44 + e * 5, y + 38 - e * 9 - k * 3, 5 + e * 2, 4 + e) end end
  g:polyline({ x + 112, y + 22, x + 120, y + 14, x + 128, y + 20, x + 136, y + 14, x + 144, y + 22 })
  for k = 0, 3 do
    local a = x + 246 + k * 52
    g:line(a, z - 52, a + 20, z - 92); g:line(a + 20, z - 52, a, z - 92); g:line(a - 8, z - 66, a + 52, z - 76); g:line(a - 8, z - 80, a + 52, z - 64)
  end
  for r = 0, 2 do for k = 0, 6 do oval(g, x + 240 + k * 30 + r % 2 * 14, z - 9 - r * 17, 15, 8) end end
  g:polyline({ x + 10, z - 48, x + 56, z - 84, x + 102, z - 48 }); g:rect(x + 30, z - 48, 52, 48); U.fill(x + 52, z - 78, 8, 78)
  for k = 0, 1 do   -- two helmets behind the bags
    local a, b = x + 136 + k * 52, z - 22 - k * 4
    g:polyline({ a - 14, b, a - 12, b - 10, a - 5, b - 16, a + 5, b - 16, a + 12, b - 10, a + 14, b, a - 14, b })
    g:rect(a - 7, b, 15, 10); g:polyline({ a - 16, z, a - 14, b + 14, a - 7, b + 10, a + 8, b + 10, a + 15, b + 14, a + 17, z })
  end
  for e = 0, 2 do g:line(x, z + e, x + w, z + e) end
  for k = 1, 22 do g:line(x + k * 20, z + 5, x + k * 20 - 12, z + 26) end
end
scr.front = function(ask)
  local h, m = hero(), my()
  local f = m.f
  if not f then return { { 'h', L('Служба', 'The service') }, { 't', L('Вы не на службе.', 'You are not in the service.') } } end
  if ask then
    return { { 'h', f.war and L('Дезертировать?', 'Desert?') or L('Подать в отставку?', 'Resign?') },
      { 't', f.war and L('Если поймают, будет суд, а в строгой стране в войну за это казнят. Если не поймают, помнить будете сами.', 'If you are caught there will be a trial, and a strict country hangs deserters in war. If not, you will remember it yourself.')
        or L('Чин останется за вами, жалованье нет.', 'You keep the rank but not the pay.') },
      { 'b', f.war and L('Уйти', 'Leave') or L('Подать рапорт', 'Hand in the paper'), desert }, { 'b', L('Остаться', 'Stay'), function() U.back() end } }
  end
  local b = { { 'h', f.war and L('Фронт', 'The front') or L('Служба', 'The service') },
    { 's', L('чин: ', 'rank: ') .. T(rank(f.r)) .. (f.war and L(' · боёв позади ', ' · battles behind ') .. f.n - 1 .. L(' из 3', ' of 3') or L(' · жалованье ', ' · pay ') .. S.money(Town.wage(Hero.town(), PAY[f.r])) .. L(' в нед.', ' a week')) },
    { 'img', 190, trench } }
  if not f.war then
    b[#b + 1] = { 't', L('Казарма, плац, караул. В мирное время армия занята тем, что готовится.', 'Barracks, the parade ground, guard duty. In peace an army is busy getting ready.') }
    b[#b + 1] = { 's', L('Здоровье ', 'Health ') .. h.health .. L(' · выучка ', ' · drill ') .. m.dr }
    b[#b + 1] = { 'b', L('Учения · 3 ч', 'Drill · 3 h'), function()
      use(180, 20); h.did.drill = S.st.day
      game('drill', { base = 45 + q(1) * 5 + q(2) * 5 + m.dr // 4 }, drilled)
    end, nil, h.did.drill == S.st.day and L('Сегодня уже было.', 'Done already today.') or h.town ~= f.town and L('Ваша часть стоит в другом городе.', 'Your unit is quartered in another town.') or cant(180, 20) or nil }
    b[#b + 1] = { 'b', L('Подать в отставку', 'Resign'), function() U.go('front', true) end }
    return b
  end
  if f.over then
    b[#b + 1] = { 't', f.home and L('Для вас война кончилась: носилки, поезд, белые простыни.', 'The war is over for you: a stretcher, a train, white sheets.')
      or L('Ваш срок вышел. На вокзале играет оркестр, и никто не знает, в каком темпе.', 'Your term is over. A band plays at the station, and nobody knows how fast.') }
    if f.med then b[#b + 1] = { 't', L('С вами домой едет ', 'Going home with you: ') .. T(D:get('med')[f.med]) .. '.' } end
    b[#b + 1] = { 'b', L('Домой', 'Home'), home }
    return b
  end
  local left = f.at - S.st.day
  b[#b + 1] = { 't', T(D:get('part')[(f.n - 1) * 3 + f.q]) }
  b[#b + 1] = { 't', f.r >= 4 and L('Впереди сражение. Войсками командуете вы.', 'A battle lies ahead. You command the troops.') or L('Через три недели атака. Ваше дело дойти до той траншеи.', 'The attack is in three weeks. Your part is to reach that trench.') }
  b[#b + 1] = { 's', L('Здоровье ', 'Health ') .. h.health .. L(' · выучка ', ' · drill ') .. m.dr }
  b[#b + 1] = { 'b', L('В бой', 'Into battle'), battle, nil, left > 0 and F(L('До атаки дней: {1}. Время идёт кнопками «День» и «Неделя» наверху.', 'Days to the attack: {1}. Time moves by the buttons "Day" and "Week" at the top.'), left) or nil }
  b[#b + 1] = { 'b', L('Уйти ночью через лес', 'Slip away through the wood at night'), function() U.go('front', true) end }
  return b
end
-- at the front the hero is nowhere else: every way leads to the front's page, and the days pass there
local oldGo = U.go
function U.go(name, arg)
  if front() and name ~= 'front' and name ~= 'scene' and name ~= 'menu' and not U.bare[name] then
    local top = U.stack[#U.stack]
    if top and top[1] == 'front' then return end
    name, arg = 'front', nil
  end
  return oldGo(name, arg)
end
local oldLive = S.Day.live
function S.Day.live(n,resume)
  local f = front()
  if not f then
    oldLive(n,resume)
    if front() then U.home('front') end
    return
  end
  local st, h = S.st, S.st.hero
  local d0 = st.day
  for _ = 1, n do
    if st.day >= f.at or f.over or h.dead then break end
    h.food, h.ill = 100, nil                      -- the army feeds and mends
    if h.health < 45 then h.health = 45 end
    Hero.night('ward')
  end
  if h.dead then S.forget(); U.home('dead'); return end
  S.save()
  S.note(F(L('Прошло дней: {1}.', 'Days passed: {1}.'), st.day - d0))
end

-- The ring -------------------------------------------------------------------------------------------------------
-- kind: where it is held (tags of buildings), how it hurts and pays (of a hundred), the weight of strength, stamina
-- and dexterity
local RK = { { 'sport dance', 70, 100, 5, 5, 7 }, { 'sport dance drink', 50, 80, 8, 5, 3 }, { 'drink', 130, 300, 6, 5, 5 } }
-- the building a kind of fight is held in here: its tag or nil
local function hallOf(t, k)
  for tag in RK[k][1]:gmatch('%S+') do if Town.has(t, tag) then return tag end end
end
local function prize(t, k, n)
  return max(3 * RATE, Town.wage(t, 420) // 5 * (80 + n * 45) // 100 * RK[k][3] // 100 * (100 + q(5) * 4) // 100)
end
local function ringBase(k, n)
  local r = RK[k]
  return 58 + q(1) * r[4] + q(2) * r[5] // 2 + q(3) * r[6] + my().dr // 5 - n * 7 - (k == 3 and 3 or 0)
end
local function ringCant(t, k)
  local h, m = hero(), my()
  if not hallOf(t, k) then return L('Ринга в этом городе нет.', 'This town has no ring.') end
  local d = 5 - (S.st.day - m.rlast)
  if d > 0 then return L('Синяки ещё не сошли. Дней до боя: ', 'The bruises are still there. Days to the next fight: ') .. d .. '.' end
  if BP.able(hero(), 'fight') then return L('Врач у двери пожал вам плечо: на ринг нельзя.', 'The doctor at the door shook your shoulder: no ring for you.') end
  if h.ill then return L('С травмой не выпустят.', 'They will not let you in with an injury.') end
  if h.health < 45 then return L('Врач у двери качает головой: здоровья меньше 45.', 'The doctor at the door shakes his head: health below 45.') end
  if h.energy < 35 then return L('Нужно хотя бы 35 бодрости.', 'You need at least 35 energy.') end
  return cant(120)
end
local function fight(t, k, stake)
  local h, m = hero(), my()
  local n = min(9, m.rr[k] + 1)
  local pay, tag = prize(t, k, n), hallOf(t, k)
  game('fight', { kind = k, n = n, lv = 2 + n, base = ringBase(k, n) }, function(score)
    local win, ko = score >= 50, score >= 82 or score < 18
    local folk = { t.id, 'folk' }
    local s
    use(120, 22); m.rlast = S.st.day
    if k < 3 then fame(t.id, win and 3 or 1) end
    m.dr = min(100, m.dr + (win and 3 or 1))
    local lost = min((100 - score) * 26 // 100 * RK[k][2] // 100, max(0, h.health - 6))
    Hero.fx({ health = -lost }, 'work')
    if win then
      m.rw = m.rw + 1; m.rr[k] = min(9, m.rr[k] + 1)
      local got = give(k == 3 and folk or { t.id, tag == 'drink' and 'biz' or 'gov' }, pay, 'prize') + give(folk, stake, 'bet')
      m.rwon = m.rwon + got
      Hero.fx({ mood = 12 })
      s = (ko and L('Он лежит и считает лампы. ', 'He lies there counting the lamps. ') or L('Судья поднял вашу руку. ', 'The referee raised your hand. ')) .. L('Ваших ', 'Yours: ') .. S.money(got) .. '.'
      if n == 9 and not m.rch[k] then
        m.rch[k] = true
        tell(k == 3 and { 'Первый в подвалах страны.', 'First in the cellars of the land.' } or { 'Чемпион страны: {1}.', 'Champion of the country: {1}.' }, D:get('kind')[k][1])
        s = s .. L(' Вы чемпион!', ' You are the champion!')
      end
    else
      m.rl = m.rl + 1
      if m.rr[k] > 0 and rnd(2) == 1 then m.rr[k] = m.rr[k] - 1 end
      take(folk, stake, 'bet')
      local got = k < 3 and give({ t.id, tag == 'drink' and 'biz' or 'gov' }, pay * 3 // 10, 'prize') or 0
      s = (ko and L('Потолок оказался ближе, чем вы думали. ', 'The ceiling was closer than you thought. ') or L('Судья поднял чужую руку. ', 'The referee raised the other hand. ')) .. (got > 0 and L('За смелость ', 'For courage ') .. S.money(got) .. '.' or '')
      if ko and pct(20 + n * 3 + (k == 3 and 20 or 0)) then
        hurt(({ 'ribs', 'head', 'arm' })[rnd(3)], 8)
        s = s .. ' ' .. L('Бой закончился раньше, чем удар.', 'The fight ended before the blow did.')
      end
    end
    if lost > 0 then s = s .. L(' Здоровье -', ' Health -') .. lost .. '.' end
    if k == 3 and pct(10 - q(6) * 2) then
      if not crime('fights') then take({ t.id, 'gov' }, 20 * RATE, 'fine') end
      s = s .. L(' Облава! Всех переписали, будет суд.', ' A raid! Everyone was written down, there will be a trial.')
    end
    tell({ '{1}, {2}: {3}.', '{1}, {2}: {3}.' }, D:get('kind')[k][1], D:get('foe')[n][1], win and {'победа','a win'} or {'поражение','a loss'})
    S.save()
    S.note(s)
  end)
end
local foes = {}
scr.ring = function()
  local h, m, t = hero(), my(), Hero.town()
  local b = { { 'h', L('Бои', 'Fights') },
    { 's', L('побед ', 'wins ') .. m.rw .. L(' · поражений ', ' · losses ') .. m.rl .. (m.rwon > 0 and L(' · взято ', ' · earned ') .. S.money(m.rwon) or '') .. L(' · выучка ', ' · drill ') .. m.dr } }
  for k = 1, 3 do
    local n = min(9, m.rr[k] + 1)
    local kd, foe, pay = D:get('kind')[k], D:get('foe')[n], prize(t, k, n)
    local who = foes[n]
    if not who then
      who = { look = S.Face.random(1, n * 977 + 524), age = 22 + n * 2 }; foes[n] = who
      if n == 1 then local q = 0; who.look = who.look:gsub('%d+', function() q = q + 1; if q == 10 then return '2' end end) end -- the student wears glasses
    end
    b[#b + 1] = { 'img', 96, function(g, x, y)
      S.Face.who(g, x, y, 0.72, who)
      U.bold(x + 88, y + 2, T(kd[1]) .. (m.rch[k] and L(' · вы чемпион', ' · champion') or L(' · ступень ', ' · rung ') .. n .. L(' из 9', ' of 9')), 20)
      for i, line in ipairs(U.wrap(T(kd[2]), 16, 356)) do if i < 3 then U.text(x + 88, y + 28 + (i - 1) * U.step(20, 2, 42), line, 16) end end
      U.text(x + 88, y + 70, U.pick(370, 16, T(foe[1]) .. L(', мощь ', ', power ') .. 2 + n .. L(' · приз ', ' · prize ') .. S.money(pay), T(foe[1]) .. ', ' .. 2 + n .. ' · ' .. S.money(pay)), 16)
    end }
    local no = ringCant(t, k)
    if no then b[#b + 1] = { 's', no }
    else
      b[#b + 1] = { 's', S.cap(T(foe[2])) .. '. ' .. L('Ваши шансы: ', 'Your chances: ') .. odds(ringBase(k, n)) .. '.' }
      local row = { 'g', { L('Выйти', 'Step in'), function() fight(t, k, 0) end } }
      local stake = min(h.cash, pay * 2)
      if stake >= 2 * RATE then row[3] = { L('Со ставкой ', 'With a stake ') .. S.money(stake), function() fight(t, k, stake) end } end
      b[#b + 1] = row
    end
  end
  b[#b + 1] = { 's', L('Бой занимает два часа. Проигравший теряет ставку, победитель берёт столько же у публики.', 'A fight takes two hours. The loser loses the stake, the winner takes as much from the public.') }
  return b
end

-- Music and the band ---------------------------------------------------------------------------------------------
-- S.st.band: nm, st the name and the style; sk mastery 0..100; m the players { f, n, s (a name as people have),
-- i instrument, sk, h spirits }; songs { a, b (the two words of the title), k, q, h }; recs { a, b, q, w };
-- pop[town] in tenths; last[town], tour[town] days; tie harmony; n concerts played; f the fame of the whole map
local tab, pick, ask = 1, nil, nil
local function band() return S.st.band end
local function level(b)   -- 0..10
  local s, n = b.sk * 50, 0
  for _, m in ipairs(b.m) do n = n + m.sk end
  if #b.m > 0 then s = s + n * 30 // #b.m + b.tie * 20 else s = s + b.sk * 15 end
  return clamp(s // 1000, 0, 10)
end
local function count(b)
  local a, all = 0, 0
  for id, t in ipairs(S.st.towns) do
    local p = Town.pop(t)
    local w = p < 150 and 1 or p < 1500 and 2 or 3
    a, all = a + (b.pop[id] or 0) * w, all + w
  end
  b.f = all > 0 and a // (all * 10) or 0
  return b.f
end
local function rankOf(f)
  return f >= 60 and L('легенда','a legend') or f >= 35 and L('звёзды','stars') or f >= 15 and L('вас знают в крае','known in the region') or f >= 4 and L('местные любимцы','local favourites') or L('вас пока не знают','nobody knows you yet')
end
local function title(s)
  local a, b = T(D:get('ta')[s.a]), T(D:get('tb')[s.b])
  return S.zh and '《' .. a .. b .. '》' or '«' .. a .. ' ' .. b .. '»'
end
local function best(b)
  local top
  for _, s in ipairs(b.songs) do if not top or s.q * 10 + s.h > top.q * 10 + top.h then top = s end end
  return top
end
-- where a hall of the kind stands in the town: the plot, 0 for the street, nil when there is none
local function hallAt(t, hl)
  if hl[5] == '' then return 0 end
  for tag in hl[5]:gmatch('%S+') do if Town.has(t, tag) then return Town.find(t, tag)[1] end end
end
local function crowd(b, t, k, hl)
  local p = b.pop[t.id] or 0
  local n = k == 1 and hl[2] // 2 or hl[2] * clamp(300 + p * 8 // 10 - (k - 2) * 70, 60, 1000) // 1000
  if b.last[t.id] and S.st.day - b.last[t.id] < 28 then n = n * 45 // 100 end
  return max(3, min(n, Town.pop(t) // 4))
end
local function playCant(b, t, k, hl)
  local h = hero()
  if #b.songs < 2 then return L('Нужны хотя бы две свои песни.', 'You need at least two songs of your own.') end
  if b.last[t.id] and S.st.day - b.last[t.id] < 3 then return L('Афиши ещё не высохли. Дайте городу пару дней или езжайте в другой.', 'The posters are still wet. Give the town a couple of days or go to another.') end
  if (b.pop[t.id] or 0) < hl[6] * 10 then return L('Сюда зовут тех, кого в городе знают: нужно ', 'This hall wants a name people know: you need ') .. hl[6] .. L(', у вас ', ', you have ') .. (b.pop[t.id] or 0) // 10 .. '.' end
  if h.cash < hl[3] * RATE then return L('Аренда стоит ', 'The rent is ') .. S.money(hl[3] * RATE) .. '.' end
  if S.st.min > 780 then return L('Поздно: публика уже спит.', 'Too late: the public is asleep.') end
  return cant(180, 26)
end
local function play(b, t, k)
  local h = hero()
  local hl = D:get('hall')[k]
  local n, lv = crowd(b, t, k, hl), level(b)
  local top = best(b)
  game('gig', { hall = k, crowd = n, level = lv, base = 34 + lv * 5 + q(5) * 3 + (top and top.q or 0) }, function(score)
    local day, id = S.st.day, t.id
    local old = b.last[id] and day - b.last[id] < 28
    take({ id, hl[8] }, hl[3] * RATE, 'rent')
    -- a warm hall buys drinks and comes back: the pay follows the evening. The players take their shares
    local got = n * hl[4] * RATE // 100 * (k == 1 and score * 16 // 10 or 40 + score * 8 // 10) // 100
    local mine = give({ id, 'folk' }, got * 10 // (10 + #b.m * 2), 'concert')
    local up = score * (6 + k * 4) // 10 * (old and 3 or 10) // 10 * (1600 - (b.pop[id] or 0)) // 1600 - (score < 30 and 40 or 0)
    use(180, 26)
    Hero.fx({ mood = score * 22 // 100 - 10 })
    addPop(b, id, up)
    if up > 0 then   -- fame walks to the neighbours by itself
      for _, r in ipairs(W.roadsOf(id)) do addPop(b, r[1] == id and r[2] or r[1], up * 3 // 10) end
    end
    b.last[id], b.n, b.best = day, b.n + 1, max(b.best, n)
    moods(b, score > 50 and 6 or -4)
    b.sk = min(100, b.sk + 2)
    for _, s in ipairs(b.songs) do s.h = min(100, s.h + s.q * score // 100 * hl[7] // 2) end
    if up > 20 then fame(id, up // 30) end
    local s = (score > 75 and L('Не отпускали час','They would not let you go') or score > 50 and L('Хороший вечер','A good night') or score > 30 and L('Обошлось','It went off') or L('Провал','A flop')) .. '. '
      .. T(D:get(score > 50 and 'good' or 'bad')[rnd(5)]) .. ' ' .. L('Публики ', 'Public: ') .. n .. L('. Ваша доля ', '. Your share is ') .. S.money(mine) .. L('. Известность в городе ', '. Fame in town ') .. (up >= 0 and '+' or '') .. up // 10 .. L(', теперь ', ', now ') .. (b.pop[id] or 0) // 10 .. '.'
    b.tour[id] = day
    local towns = 0
    for c, d in pairs(b.tour) do if day - d > 70 then b.tour[c] = nil else towns = towns + 1 end end
    if towns >= 5 then
      b.tour = {}
      local bonus = give('world', (20 + count(b) * 4) * RATE, 'concert')
      for c in pairs(b.pop) do addPop(b, c, 50) end
      tell({ 'Гастроли: пять городов за одну поездку.', 'A tour: five towns in one go.' })
      s = s .. ' ' .. L('Пять городов за одну поездку: гастроли удались. Премия ', 'Five towns in one go: the tour is a success. A bonus of ') .. S.money(bonus) .. L(', о вас говорят везде.', ', people talk of you everywhere.')
    end
    count(b)
    tell({ 'Концерт: {1}, публики {2}, {3}.', 'A concert: {1}, public {2}, {3}.' }, hl[1], n, '+' .. S.money(mine))
    S.save()
    S.note(s)
  end)
end
local function rehearse(b)
  use(120, 14); b.reh = S.st.day
  b.sk = min(100, b.sk + (b.sk < 50 and 2 or 1))
  b.tie = clamp(b.tie + 5 + rnd(4), 0, 100); moods(b, 1)
  for _, m in ipairs(b.m) do if rnd(3) == 1 then m.sk = min(100, m.sk + 1) end end
  S.note(#b.m == 0 and L('Вы играли два часа. Кошка осталась до конца.', 'You played for two hours. The cat stayed to the end.') or L('Сыгранность ', 'Harmony ') .. b.tie .. '.')
end
local function compose(b, k)
  local h = hero()
  use(180, 18); b.wr = S.st.day
  -- strong feelings make strong songs: both grief and joy help, an even mind does not
  local s = { a = rnd(10), b = rnd(12), k = k, h = 0,
    q = clamp(3 + b.sk // 16 + (q(4) + q(6)) // 2 + math.abs(h.mood - 55) // 15 + rnd(4) - 3, 1, 10) }
  if #b.songs >= 8 then
    local w = 1
    for i, o in ipairs(b.songs) do if o.q < b.songs[w].q then w = i end end
    table.remove(b.songs, w)
  end
  b.songs[#b.songs + 1] = s
  b.sk = min(100, b.sk + 1)
  S.note(title(s) .. ': ' .. (s.q >= 9 and L('все замолчали, а потом попросили ещё раз.', 'everyone fell silent, then asked to hear it again.') or s.q >= 6 and L('хорошая песня.', 'a good song.') or s.q >= 4 and L('петь можно.', 'it can be sung.') or L('её поймёт только мама.', 'only mother will understand it.')))
end
local function recordCant(b, t)
  if S.year() < 1900 then return L('Пластинок ещё не придумали. Зато песни поют на улицах.', 'Records are not invented yet. But songs are sung in the streets.') end
  if #b.songs < 4 then return L('Для пластинки нужны четыре песни.', 'A record needs four songs.') end
  local d = 120 - (S.st.day - (b.rd or -200))
  if d > 0 then return L('Прошлая пластинка ещё не остыла. Дней до новой: ', 'The last record is still warm. Days to the next: ') .. d .. '.' end
  if hero().cash < 60 * RATE then return F(L('Студия стоит {1}.', 'The studio costs {1}.'), S.money(60 * RATE)) end
  if Town.pop(t) < 1500 then return L('Студии есть только в городах.', 'Only towns have a studio.') end
end
local function record(b, t)
  local s, sum = best(b), 0
  S.pay('hero', { t.id, 'biz' }, 60 * RATE, 'record'); b.rd = S.st.day
  for _, x in ipairs(b.songs) do sum = sum + x.q end
  b.recs[#b.recs + 1] = { a = s.a, b = s.b, q = sum * 5 // #b.songs + level(b) * 5, w = 40 }
  if #b.recs > 4 then table.remove(b.recs, 1) end
  tell({ 'Вышла пластинка.', 'A record is out.' })
  S.note(L('Пластинка ', 'The record ') .. title(s) .. L(' вышла. Доход идёт каждую неделю, пока её помнят.', ' is out. It pays every week while people remember it.'))
end
-- three people who are ready to play, the same all month
local function people(b, t)
  local out, mo = {}, S.st.day // 28
  for k = 1, 3 do
    local r = S.hash(S.st.seed, t.id * 71 + k * 13, mo, 31)
    local m = { f = r % 2 == 1, n = r // 2 % 12 + 1, s = r // 24 % 16 + 1, i = r // 400 % 7 + 1, sk = 15 + r // 2800 % 60, h = 70, age = 20 + r // 170000 % 30 }
    local have
    for _, o in ipairs(b.m) do if o.n == m.n and o.s == m.s and o.f == m.f then have = true end end
    if not have then out[#out + 1] = m end
  end
  return out
end
local function part(b, k) table.remove(b.m, k); b.tie = max(5, b.tie - 10) end
-- the hall seen from the door: curtains, boards, the players, the backs of heads
local function stage(g, x, y, w, h)
  local b = band()
  local mid = x + w // 2
  g:rect(x, y, w, h); U.fill(x, y, w, 4)
  for e = -1, 1, 2 do
    local c = mid + e * (w // 2)
    g:polyline({ c, y + 4, c - e * 92, y + 4, c - e * 84, y + 44, c - e * 60, y + 82, c - e * 34, y + 96, c - e * 50, y + 126, c, y + 126 })
    for k = 1, 6 do g:polyline({ c - e * k * 13, y + 16, c - e * k * 10, y + 50, c - e * k * 5, y + 94 }) end
  end
  for k = 0, 7 do
    local a = x + k * w // 8
    g:polyline({ a, y + 4, a + 7, y + 16, a + w // 16, y + 23, a + w // 8 - 7, y + 16, a + w // 8, y + 4 })
  end
  g:line(x + 76, y + 110, x + w - 76, y + 110)
  for k = 0, 10 do g:line(x + 86 + k * 28, y + 110, x + 44 + k * 36, y + 126) end
  g:rect(x + 26, y + 126, w - 52, 12)
  local n = 1 + (b and #b.m or 0)
  for k = 1, n do
    local px = mid + (2 * k - n - 1) * 34 - 27
    if k == (n + 1) // 2 then S.Face.hero(g, px, y + 44, 0.54) else S.Face.who(g, px, y + 44, 0.54, b.m[k > (n + 1) // 2 and k - 1 or k]) end
  end
  for k = 0, 12 do
    local a = x + 20 + k * 34
    oval(g, a, y + h - 16, 9, 8); g:polyline({ a - 14, y + h, a - 12, y + h - 5, a + 12, y + h - 5, a + 14, y + h })
  end
end
local function styleOk(i) local s = D:get('style')[i]; return S.year() >= s[2] and S.year() <= s[3] end
scr.band = function()
  local h, b, t = hero(), band(), Hero.town()
  local day = S.st.day
  if not b then
    pick = pick or { n = 1, s = 1 }
    return { { 'h', L('Музыка', 'Music') }, { 's', L('своё имя на афише', 'your name on the poster') }, { 'img', 176, stage },
      { 't', L('Песни, репетиции, концерты. В одном городе быстро надоедаешь, поэтому музыканты живут в дороге: чем больше городов, тем громче имя. Работу бросать не обязательно.', 'Songs, rehearsals, concerts. One town tires of you soon, so musicians live on the road: more towns, a bigger name. You need not leave your job.') },
      { 'b', L('Название: ', 'Name: ') .. T(D:get('names')[pick.n]), function() pick.n = pick.n % 10 + 1 end },
      { 'b', L('Играть: ', 'Play: ') .. S.lower(T(D:get('style')[pick.s][1])), function() repeat pick.s = pick.s % 8 + 1 until styleOk(pick.s) end },
      { 'b', L('Выйти к публике', 'Face the public'), function()
        S.st.band = { nm = pick.n, st = pick.s, sk = 8, m = {}, songs = {}, recs = {}, pop = {}, last = {}, tour = {}, tie = 20, n = 0, next = day + 20, reh = -1, best = 0, f = 0 }
        tell({ 'Первое выступление: «{1}».', 'On stage for the first time: {1}.' }, D:get('names')[pick.n])
        pick = nil
      end } }
  end
  local here = b.pop[t.id] or 0
  local out = { { 'h', '«' .. T(D:get('names')[b.nm]) .. '»' }, { 's', rankOf(b.f) .. L(' · концертов ', ' · concerts ') .. b.n },
    { 's', T(D:get('style')[b.st][1]) .. L(' · мастерство ', ' · mastery ') .. b.sk .. (#b.m > 0 and L(' · сыгранность ', ' · harmony ') .. b.tie or '') },
    { 'bar', L('Известность', 'Fame'), b.f },
    { 's', (b.roy or 0) > 0 and L('Пластинки приносят ', 'Records bring ') .. S.money(b.roy) .. L(' в неделю', ' a week') or L('Гастроли: пять разных городов за 70 дней', 'A tour: five different towns in 70 days') } }
  out[#out + 1] = U.tabs({ L('Концерт','Concert'), L('Дорога','The road'), L('Песни','Songs'), L('Группа','Group') }, tab, function(k) tab, ask = k, nil end)
  local function add(x) out[#out + 1] = x end
  if tab == 1 then
    add({ 'img', 176, stage })
    add({ 't', L('В этом городе вас знают на ', 'In this town you are known at ') .. here // 10 .. L(' из 100. ', ' of 100. ') .. (b.last[t.id] and day - b.last[t.id] < 28 and L('Вы здесь недавно играли: придут немногие.', 'You have just played here: few will come.') or L('Вас здесь давно не слышали.', 'You have not been heard here for a while.')) })
    for k = 1, 5 do
      local hl = D:get('hall')[k]
      if hallAt(t, hl) then
        local no = playCant(b, t, k, hl)
        add({ 'b', T(hl[1]), function() play(b, t, k) end, L('придут ', 'public ') .. crowd(b, t, k, hl) .. (hl[3] > 0 and L(' · аренда ', ' · rent ') .. S.money(hl[3] * RATE) or ''), no or nil })
      end
    end
    add({ 'b', L('Репетиция · 2 ч', 'Rehearsal · 2 h'), function() rehearse(b) end, nil, b.reh == day and L('На сегодня хватит: соседи уже стучат.', 'Enough for today: the neighbours are knocking.') or cant(120, 14) or nil })
  elseif tab == 2 then
    local roads = W.roadsOf(t.id)
    if #roads == 0 then add({ 't', L('Отсюда билетов нет. По карте можно дойти пешком или доехать на попутке.', 'No tickets from here. You can walk by the map or catch a lift.') }) end
    for n, r in ipairs(roads) do
      if n <= 8 then
        local id = r[1] == t.id and r[2] or r[1]
        local fresh = not b.last[id] or day - b.last[id] >= 28
        add({ 'b', Town.name(S.st.towns[id]), function() U.go('trip', id) end, L('знают на ', 'fame ') .. (b.pop[id] or 0) // 10 .. (fresh and '' or L(' · недавно играли', ' · played lately')) })
      end
    end
  elseif tab == 3 then
    if #b.songs == 0 then add({ 't', L('Песен пока нет. Лучше всего пишется в сильной радости и в сильной печали.', 'No songs yet. They come best in great joy and in great sorrow.') })
    else
      add({ 'img', #b.songs * 30, function(g, x, y)
        local kinds = D:get('songk')
        for k, s in ipairs(b.songs) do
          local yy = y + (k - 1) * 30
          U.text(x, yy + 2, title(s) .. ', ' .. T(kinds[s.k]), 16)
          for i = 1, 10 do if i <= s.q then U.fill(x + 316 + i * 13, yy + 4, 9, 12) else g:rect(x + 316 + i * 13, yy + 4, 9, 12) end end
        end
      end })
    end
    local wait = b.wr and 6 - (day - b.wr) or 0
    local no = wait > 0 and L('Слова не идут. Новая песня придёт через дней: ', 'No words come. A new song in days: ') .. wait .. '.' or cant(180, 18)
    if no then add({ 's', no })
    else
      local row = { 'g' }
      for k = 1, 3 do row[k + 1] = { L('Новая ', 'New ') .. T(D:get('songk')[k]), function() compose(b, k) end } end
      add(row)
    end
    add({ 'b', F(L('Записать пластинку · {1}', 'Make a record · {1}'), S.money(60 * RATE)), function() record(b, t) end, nil, recordCant(b, t) })
    add({ 's', L('Песня занимает 3 часа. Больше восьми не держат в голове.', 'A song takes 3 hours. Nobody keeps more than eight in mind.') })
  else
    local inst = D:get('inst')
    local function row(m, label, fn)
      add({ 'img', 64, function(g, x, y)
        S.Face.who(g, x, y, 0.5, m)
        U.bold(x + 66, y + 6, S.People.name(m), 20)
        U.text(x + 66, y + 32, T(inst[m.i]) .. ' ' .. m.sk .. L(' из 100', ' of 100') .. (fn and '' or L(' · настрой ', ' · spirits ') .. m.h), 16)
      end })
      add({ 'b', label, fn })
    end
    for k, m in ipairs(b.m) do
      add({ 'img', 64, function(g, x, y)
        S.Face.who(g, x, y, 0.5, m)
        U.bold(x + 66, y + 6, S.People.name(m), 20)
        U.text(x + 66, y + 32, T(inst[m.i]) .. ' ' .. m.sk .. L(' · настрой ', ' · spirits ') .. m.h, 16)
        U.btn(x + 336, y + 8, 112, 44, L('Проститься', 'Part'), function()
          U.ask(L('Проститься?', 'Part ways?'), S.People.name(m) .. L(' уйдёт из труппы. Остальные расстроятся.', ' leaves the band. The rest will be upset.'), L('Проститься', 'Part'), function() part(b, k); moods(b, -6) end)
        end)
      end })
    end
    if #b.m < 4 then
      local l = people(b, t)
      add({ 's', #l > 0 and L('Готовы играть в этом городе:', 'Ready to play in this town:') or L('Больше музыкантов здесь нет до следующего месяца.', 'No more musicians here until next month.') })
      for _, m in ipairs(l) do
        add({ 'img', 64, function(g, x, y)
          S.Face.who(g, x, y, 0.5, m)
          U.bold(x + 66, y + 6, S.People.name(m), 20)
          U.text(x + 66, y + 32, U.pick(262, 16, T(inst[m.i]) .. L(', играет на ', ', plays at ') .. m.sk .. L(' из 100', ' of 100'), T(inst[m.i]) .. ', ' .. m.sk .. '/100'), 16)
          U.btn(x + 336, y + 8, 112, 44, L('Позвать', 'Invite'), function()
            if m.sk > 35 + b.f and m.sk > b.sk + 25 then return S.note(L('«С вами? Когда-нибудь. Когда о вас услышат».', '"With you? Some day. When people have heard of you."')) end
            b.m[#b.m + 1] = m; b.tie = max(5, b.tie - 12)
            S.note(S.People.name(m) .. L(' теперь с вами.', ' is with you now.'))
          end)
        end })
      end
    else add({ 's', L('Вас уже пятеро. Шестой не влезет на афишу.', 'There are five of you. A sixth will not fit on the poster.') }) end
  end
  return out
end

-- Pages with choices: all of them are data; one page of the screen shows any ---------------------------------------
local BD = { 'bd_fight:g', 'bd_fan', 'bd_crit', 'bd_lost', 'bd_radio:r', 'bd_twin:b', 'bd_offer:gb', 'bd_yard' }
local function page(a) return D:get(a.k or 'draft') end
-- {n}: the person, the injury or the sum the page is about; {he|she} by the person; $N a sum of the old game
local function say(v, a)
  local s = T(v)
  if s:find('[{$]') then
    local who = a.m
    local n = who and S.People.name(who) or a.tr and S.cap(T(trPair(a.tr))) .. L(': это навсегда.', ': this is for life.') or a.c and S.money(a.c) or ''
    s = s:gsub('{n}', n):gsub('{([^{}|]*)|([^{}|]*)}', function(x, y) return who and who.f and y or x end)
    s = s:gsub('%$(%d+)', function(d) return S.money(tonumber(d) * RATE) end)
  end
  return s
end
-- what an answer does besides its table: true or nil for the first ending, false for the other, a text for its own
local SP = {
  go = function() return enlist(true) end,
  quit = function() leave(); my().mil = nil end,
  hide = function()
    local w = my().w
    if w then w.called = true end
    if pct(45 + q(6) * 8 + q(3) * 4) then return end
    crime('dodge')
    return T(D:get('draft').o[2].alt) .. ' ' .. enlist(true)
  end,
  run = function() local w = war(); if w then w.called, w.run, w.side = true, S.st.day + 10, W.natOf(Hero.town()) end end,
  fixtake = function(a)
    local m = my()
    give({ hero().town, 'folk' }, a.c, 'bet')
    m.rl, m.rlast = m.rl + 1, S.st.day
    for k = 1, 3 do m.rr[k] = max(0, m.rr[k] - 1) end
  end,
  fixno = function() return not pct(33 - q(6) * 5) end,
  fixwin = function(a)
    local m = my()
    m.rlast = S.st.day
    if pct(38 + q(1) * 6 + q(3) * 4) then give({ hero().town, 'folk' }, a.c * 2, 'bet'); m.rw = m.rw + 1; return end
    m.rl = m.rl + 1
    return false
  end,
  radio = function() local b = band(); return b ~= nil and rnd(10) <= level(b) + 2 end,
  letgo = function(a)
    local b = band()
    for k, m in ipairs(b and b.m or {}) do if m.n == a.m.n and m.s == a.m.s and m.f == a.m.f then part(b, k); break end end
  end,
}
local function answer(a, i)
  local o = page(a).o[i]
  S.Self.deed(o.mark)
  local r = o.sp and SP[o.sp](a)
  if type(r) == 'string' then return r end
  if r == false then
    if o.fx2 then fx(o.fx2) end
    return say(o.alt, a)
  end
  if o[2] then fx(o[2]) end
  return o[3] and say(o[3], a) or nil
end
local function option(i)
  return { function(a) return say(page(a).o[i][1], a) end, function(a) return answer(a, i) end, can = function(a)
    local o = page(a).o[i]
    if o[2] and o[2].cash and hero().cash < -o[2].cash * RATE then return L('Не хватает денег.', 'Not enough money.') end
    if o.sp == 'run' and (S.st.nn or 1) < 2 then return L('Бежать некуда: кругом одна страна.', 'Nowhere to flee: there is one country all around.') end
  end }
end
local OPT = { option(1), option(2), option(3) }
local function def(id, n)
  Scene.def(id, { t = function(a) return T(page(a).t) end, x = function(a) return say(page(a).x, a) end, o = { table.unpack(OPT, 1, n) } })
end
def('draft', 3); def('army1', 1); def('army2', 2); def('army3', 3)
push = function(k, a)
  a = a or {}
  a.k = k
  return Scene.push('army' .. #D:get(k).o, a)
end

-- The week -------------------------------------------------------------------------------------------------------
local function weekBand(h, b)
  local day = S.st.day
  for c, v in pairs(b.pop) do
    local n = v > 50 and v * 985 // 1000 or v - 2
    b.pop[c] = n > 5 and n or nil
  end
  local f, sum = count(b), 0
  for k = #b.recs, 1, -1 do
    local r = b.recs[k]
    sum = sum + r.q * (20 + f * 9) * r.w // 400 * RATE // 100   -- the country buys the records
    r.w = r.w - 1
    if r.w <= 0 then table.remove(b.recs, k) end
  end
  b.roy = sum
  if sum > 0 then give('world', sum, 'record') end
  for _, s in ipairs(b.songs) do s.h = max(0, s.h - 1) end
  if #b.m > 0 then
    local idle = 999
    for _, d in pairs(b.last) do idle = min(idle, day - d) end
    if idle > 35 then moods(b, -4) end
    for k = #b.m, 1, -1 do
      if b.m[k].h <= 10 then
        tell({ '{1} {2}: без концертов скучно. Больше не в группе.', '{1} {2} was bored without concerts and has left the group.' }, S.People.pairs(b.m[k]))
        part(b, k)
      end
    end
  end
  if b.n > 0 and day >= b.next and not h.army and not h.jail and Scene.waiting() == 0 then
    b.next = day + 21 + rnd(21)
    local e = BD[rnd(#BD)]
    local k, flags = e:match('^([%w_]+):?(%a*)$')
    if k ~= b.sc and (#b.m > 0 or not flags:find('g')) and (f >= 8 or not flags:find('b')) and (S.year() >= 1924 or flags ~= 'r') then
      b.sc = k
      local m = b.m[1] and b.m[rnd(#b.m)]
      push(k, flags:find('g') and { m = { f = m.f, n = m.n, s = m.s } } or {})
    end
  end
end
S.on('week', function()
  local st = S.st
  local h = st.hero
  if not h or h.dead then return end
  local m = my()
  local day = st.day
  local nat = W.natOf(Hero.town())
  if m.pen then
    give(gov(), m.pen, 'pension')
    if not m.pen1 then m.pen1 = true; push('pension_first') end
  end
  if Hero.age() >= 65 and not has('blind') and rnd(4000) == 1 then
    m.cat = true
    S.news({ 'Мир мутнел год за годом, как старое зеркало, и однажды утром погас.', 'The world clouded year after year like an old mirror, and one morning it went out.' }, 0)
    Maim.give('blind')
  end
  local f = m.f
  if f then
    give(gov(f.nat), Town.wage(st.towns[f.town] or Hero.town(), PAY[f.r]), 'army')
    if not f.war and h.town ~= f.town and W.natOf(Hero.town()) ~= f.nat then
      leave()
      S.news({ 'Вас отчислили со службы за самовольную отлучку.', 'You have been struck off the service for absence without leave.' }, 0)
    end
  end
  -- the war: the papers, those who ran from them, and how it ends
  local w = atWar(f and f.nat or nat)
  if w then
    if f then
      if not f.war and not f.call and Scene.waiting() == 0 then f.call = true; push('army_call') end
    elseif w.run then
      if day >= w.run then
        w.run = nil
        if nat ~= w.side then
          w.gone = true
          S.news({ 'Повестка осталась по ту сторону границы. Здесь она только бумага.', 'The papers stayed on the other side of the border. Here they are only paper.' }, 0)
        else crime('dodge'); push('patrol') end
      end
    elseif w.gone then
      if nat == w.side and rnd(3) == 1 then w.gone = nil; crime('dodge'); push('patrol') end
    -- the call-up comes to men of eighteen to forty; women may still volunteer from the recruiting office
    elseif not w.called and h.sex ~= 2 and not h.jail and not h.mayor and Hero.age() >= 18 and Hero.age() <= 40 and Scene.waiting() == 0 and rnd(8) == 1 then
      Scene.push('draft', {})
    end
  elseif m.w and not war() then
    -- peace: the side the war leaned to takes a twentieth of the other's treasury
    w, m.w = m.w, nil
    local tilt = w.tilt + S.hash(st.seed, w.at, w.d0, 7) % 41 - 20
    local win, lose = tilt >= 0 and w.a or w.b, tilt >= 0 and w.b or w.a
    if w.b > 0 then
      local a, b = gov(lose), gov(win)
      local sum = max(0, st.towns[a[1]].gov) // 20
      if sum > 0 and a[1] ~= b[1] then S.pay(a, b, sum, 'war') end
      tell({ 'Война окончена. Верх взяла страна {1}.', 'The war is over. {1} has the upper hand.' }, W.NATIONS[(win + st.seed) % #W.NATIONS + 1])
    end
    if f and f.war then f.over = true end
  end
  if m.rw >= 3 and day - m.rlast <= 40 and not h.army and not h.jail and Scene.waiting() == 0 and rnd(9) == 1 then
    local sum = min((15 + m.rw * 4) * RATE, max(0, Hero.town().folk // 4))
    if sum > 0 then push('ring_fix', { c = sum }) end
  end
  local b = st.band
  if b then weekBand(h, b) end
end)
S.on('begin', function() S.st.mil, S.st.band = nil, nil; tab, pick, ask = 1, nil, nil end)

-- Where it all is reached from -------------------------------------------------------------------------------------
U.dealsMore[#U.dealsMore + 1] = { {'Служба','The service'}, 'front', function() return S.st.mil and S.st.mil.f ~= nil end }
U.dealsMore[#U.dealsMore + 1] = { {'Бои','Fights'}, 'ring' }
U.dealsMore[#U.dealsMore + 1] = { {'Музыка','Music'}, 'band' }
U.spotMore[#U.spotMore + 1] = function(b, t, i)
  if not Town.isOpen(t, i) then return end
  local tags = ' ' .. (Town.at(t, i).tags or '') .. ' '
  local h = hero()
  if tags:find(' heal1 ', 1, true) or tags:find(' heal2 ', 1, true) then BP.aids(b, t) end
  if tags:find(' heal2 ', 1, true) then
    for _, k in ipairs{ 'arm', 'leg' } do if has(k) == 1 then b[#b + 1] = aid(t, k) end end
  end
  if tags:find(' sport ', 1, true) or tags:find(' dance ', 1, true) or tags:find(' drink ', 1, true) then
    b[#b + 1] = { 'b', L('Бокс, борьба и бои в подвале', 'Boxing, wrestling, cellar fights'), U.link('ring') }
  end
  if tags:find(' dance ', 1, true) or tags:find(' show ', 1, true) or tags:find(' drink ', 1, true) or tags:find(' coffee ', 1, true) or tags:find(' sport ', 1, true) then
    local bd = band()
    b[#b + 1] = { 'b', bd and '«' .. T(D:get('names')[bd.nm]) .. '»: ' .. rankOf(bd.f) or L('Музыка: собрать группу и ездить с концертами', 'Music: form a group and tour'), function() tab = 1; U.go('band') end }
  end
  -- the recruiting office is in the capital's town hall
  if t.cap and tags:find(' office ', 1, true) and not h.army then
    local w = atWar(W.natOf(t))
    b[#b + 1] = { 'b', w and L('Призывной пункт: уйти добровольцем', 'The recruiting office: volunteer') or L('Призывной пункт: поступить на службу', 'The recruiting office: join the army'), function()
      S.note(enlist(w and true or false))
    end, w and '' or S.money(Town.wage(t, PAY[my().mil or 1])) .. L(' в нед.', ' a week') }
  end
end
S.Army = { front = front, war = atWar }
