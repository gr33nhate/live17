-- 58_dream.lua: one big dream for a life. Four chapters with conditions taken from the game itself, a turning point after each,
-- and an ending that depends on how one got there: a triumph, a half of it, or a bitter lesson
local V = App.V
local fl, min, max, round, clamp = App.math.fl, App.math.min, App.math.max, App.math.round, App.math.clamp
local L = V.L
local W, Law, Scene, Pol, Hero, Know = V.World, V.EduLaw, V.Scene, V.Politics, V.Hero, V.Know
local dice = Scene.dice
local function T(v) return L(v[1], v[2]) end
local function now() return V.elapsed or 0 end
local D = { past = {} }; V.Dream = D
-- k which dream, ch chapter 1..4, pr progress 0..100, fund, q how well it goes 0..100, n f the person in it, home c towns,
-- since the day the chapter opened, rest the day it opens, did the day of the last effort, auto, st 1..3 the ending, left = given up
local function S() return D.s end
function D.on() local s = D.s; return s and not s.st and s or nil end

-- ---------------------------------------------------------------- conditions: label, have, need
local function best(p) local b = 0; for _, v in pairs(p.crafts or {}) do b = max(b, v) end; return b end
local function pals() local n = 0; for _, c in ipairs(Know.contacts) do if (c.trust or 0) >= 35 then n = n + 1 end end; return n end
function D.towns() local n = 0; for _, t in ipairs(W.Cities()) do if not t.ghost then n = n + 1 end end; return n end
local COND = {
  fund = function(s, n) return L('Отложено на мечту', 'Saved for the dream'), s.fund, n, true end,
  fame = function(s, n) return L('Известность в г. ', 'Fame in ') .. W.title(W.Cities()[s.home]), max(0, Pol.getFame(s.home)), n end,
  pals = function(_, n) return L('Знакомых с доверием от 35', 'Contacts with trust 35+'), pals(), n end,
  craft = function(_, n) return L('Лучшее ремесло', 'Your best craft'), best(V.person), n end,
  fight = function(_, n) return L('Навык боя', 'Fighting skill'), Hero.craftLevel(V.person, 24), n end,
  wins = function(_, n) return L('Побед на ринге', 'Wins in the ring'), V.Ring.get().w, n end,
  seen = function(_, n) return L('Поселений повидали', 'Settlements seen'), #Know.visitedCityIds(), min(n, max(2, fl(D.towns() * n / 18))) end,
  here = function(s) return L('Быть в городе ', 'Be in ') .. W.title(W.Cities()[s.c]), W.S(V.hero) == s.c and 1 or 0, 1 end,
  home = function(s) return L('Быть в городе ', 'Be in ') .. W.title(W.Cities()[s.home]), W.S(V.hero) == s.home and 1 or 0, 1 end,
  fit = function(_, n) return L('Здоровье', 'Health'), round(V.person.health), n end,
  days = function(s, n) return L('Прошло дней', 'Days gone by'), min(n, now() - s.since), n end,
}
-- ---------------------------------------------------------------- the dreams
-- w calm work, b bold work { label, stat }; ch = { title, text, conditions }
local DREAMS = {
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
}
D.LIST = DREAMS
local function def(s) s = s or S(); return s and DREAMS[s.k] end
function D.title(s) local d = def(s); return d and T(d.t) end
-- list of { label, have, need, money } and whether everything is there
function D.conds()
  local s, out, all = D.on(), {}, true
  if not s then return out, false end
  for _, c in ipairs(def(s).ch[s.ch][3]) do local l, a, b, m = COND[c[1]](s, c[2]); out[#out + 1] = { l, a, b, m }; if a < b then all = false end end
  return out, all
end

-- ---------------------------------------------------------------- turning points. An answer: label, { stat, base, ok q, no q, ok fx, no fx }, text ok, text no
local function fx(p, e, a)
  local s = S(); local out = ''
  if e.fund then s.fund = max(0, s.fund + e.fund); out = out .. (e.fund > 0 and '+' or '-') .. V.dollars(math.abs(e.fund)) .. L(' в копилке мечты. ', ' in the dream fund. ') end
  if e.cut then s.cut = e.cut end
  local r = {}; for k, v in pairs(e) do if k ~= 'fund' and k ~= 'cut' then r[k] = v end end
  return out .. Scene.fx(p, r, a)
end
local nextChapter
local function turn(key, t, x, opts)
  local o = {}
  for i, q in ipairs(opts) do
    local r = q[2]
    o[i] = { q[1], function(p, a)
      local s = S(); if not s then return '' end
      local ok = r[1] == 0 or dice(100) <= clamp(r[2] + (p.stats[r[1]] or 5) * 6, 8, 92)
      s.q = clamp(s.q + (ok and r[3] or r[4]), 0, 100)
      local said = Scene.say((ok or not q[4]) and q[3] or q[4], a)
      local e = ok and r[5] or r[6]
      return said .. (e and ' ' .. fx(p, e, a) or '') .. ' ' .. nextChapter()
    end }
  end
  Scene.add({ [key] = { must = true, t = t, x = x, o = o } })
end
turn('dr_th1', {'Гастролёры','Visiting players'}, {'В городе столичная труппа. Их режиссёр предлагает: ваши актёры идут к нему, а вам он платит отступное. {n} молчит и смотрит в пол.','A company from the capital is in town. Its director offers to take your actors and pay you off. {n} says nothing and looks at the floor.'}, {
  { {'Отказать и сыграть лучше них','Refuse and play better than they do'}, { 5, 25, 14, -8, { fame = 6, mood = 8 }, { stress = 8 } }, {'Зал ушёл к вам в антракте. Вместе с их суфлёром.','The audience moved to you at the interval, along with their prompter.'}, {'Зрителей было одиннадцать. Один спал, но аплодировал.','There were eleven people. One slept but applauded.'} },
  { {'Попросить взамен декорации','Ask for their scenery instead'}, { 4, 30, 8, -3, { fund = 40 }, {} }, {'Вам достались лес, дворец и полторы луны.','You got a forest, a palace and a moon and a half.'}, {'Достался занавес. С дырой, через которую смотрят только на вас.','You got a curtain, with a hole through which one sees only you.'} },
  { {'Отпустить, кто хочет','Let those go who wish to'}, { 0, 0, -6, 0, { fund = 90, mood = -6 } }, {'Ушли двое. {n} {остался|осталась} и больше об этом не {говорил|говорила}.','Two left. {n} stayed and never spoke of it again.'} } })
turn('dr_th2', {'Цензор','The censor'}, {'Чиновник прочёл пьесу и вычеркнул слово «свобода». Потом слово «суп». «На всякий случай».','An official read the play and crossed out the word "freedom". Then the word "soup". "To be on the safe side."'}, {
  { {'Играть, как написано','Play it as written'}, { 6, 20, 16, -12, { fame = 10 }, { fame = 4, fund = -60 } }, {'На слове «суп» встал весь зал.','At the word "soup" the whole house rose.'}, {'Театр закрыли на месяц и оштрафовали. Очередь за билетами выросла.','You were closed for a month and fined. The queue for tickets grew.'} },
  { {'Заменить слово паузой','Replace the word with a pause'}, { 4, 30, 10, 0, { mood = 8 }, {} }, {'Пауза вышла такой длинной, что её поняли все, кроме чиновника.','The pause was so long that everybody understood it except the official.'}, {'Зрители решили, что актёр забыл текст. Подсказывали хором.','The audience thought the actor had forgotten the line and prompted in chorus.'} },
  { {'Поставить комедию про козу','Put on a comedy about a goat'}, { 0, 0, -8, 0, { fund = 120 } }, {'Коза имела успех и требует отдельную гримёрку.','The goat was a success and wants a dressing room of its own.'} } })
turn('dr_th3', {'Подрядчик','The contractor'}, {'Подрядчик пропал вместе с балками для крыши. Осень, стены стоят под дождём. В кафе говорят, что строил он дачу прокурору.','The contractor vanished with the roof beams. It is autumn and the walls stand in the rain. They say in the cafe that he was building a summer house for the prosecutor.'}, {
  { {'Найти его и вернуть балки','Find him and bring the beams back'}, { 3, 25, 12, -8, { fund = 150 }, { health = -8, stress = 8 } }, {'Балки вернули ночью, с извинениями и верандой.','The beams came back at night, with apologies and a veranda.'}, {'Его сторожевая собака прочла ваши намерения первой.','His watchdog was the first to read your intentions.'} },
  { {'Позвать город на стройку','Call the town to build'}, { 5, 20, 18, -5, { fame = 10, mood = 10 }, { energy = -20 } }, {'Пришли двести человек. У каждого теперь есть свой кирпич, и он помнит какой.','Two hundred came. Each has a brick of his own now and remembers which.'}, {'Пришли девять. Зато с гармонью.','Nine came. They did bring an accordion.'} },
  { {'Накрыть брезентом и ждать весны','Cover it with canvas and wait for spring'}, { 0, 0, -5, 0, { stress = 5 } }, {'Весной в зале нашли грибы. Съедобные.','In spring there were mushrooms in the hall. Edible ones.'} } })
turn('dr_th4', {'За минуту до занавеса','A minute before the curtain'}, {'Полный зал. {n} сидит в гримёрке и говорит, что не выйдет: {он|она} {забыл|забыла} всё, включая алфавит.','A full house. {n} sits in the dressing room and will not go on: {he|she} has forgotten everything, the alphabet included.'}, {
  { {'Выйти на сцену вместо {g}','Go on yourself instead of {n}'}, { 5, 18, 20, -10, { fame = 10 }, { stress = 10 } }, {'Вы играли короля, козу и погоду. Погода удалась особенно.','You played the king, the goat and the weather. The weather was especially good.'}, {'Вы вышли, поклонились и забыли, что дальше. Поклонились ещё раз.','You went on, bowed and forgot what came next. You bowed again.'} },
  { {'Сесть рядом и вспомнить сарай','Sit down and talk about the barn'}, { 5, 35, 16, -4, { mood = 10 }, {} }, {'«Козу помнишь?» {Он|Она} {засмеялся|засмеялась} и {пошёл|пошла}.','"Remember the goat?" {He|She} laughed and went.'}, {'Занавес задержали на час. Буфет сделал годовую выручку.','The curtain was an hour late. The buffet took a year\'s money.'} },
  { {'Объявить замену спектакля','Announce another play'}, { 0, 0, -10, 0, {} }, {'Показали старую комедию. Смеялись, но ждали не этого.','You gave the old comedy. They laughed, but it was not what they had come for.'} } })
turn('dr_br1', {'Фотограф','The photographer'}, {'Фотограф стар и глух. Он помнит двоих детей на деревянной лошади и женщину, которая плакала. За вторую половину снимка просит рассказать, как всё было.','The photographer is old and deaf. He remembers two children on a wooden horse and a woman who cried. For the other half of the picture he asks you to tell him how it was.'}, {
  { {'Рассказать всё','Tell everything'}, { 0, 0, 12, 0, { stress = -8 } }, {'Он слушал глазами. На второй половине ваш брат держит вас за рукав.','He listened with his eyes. In the other half your brother is holding your sleeve.'} },
  { {'Искать снимок в архиве, пока он спит','Search his files while he sleeps'}, { 3, 25, 6, -10, {}, { mood = -8 } }, {'Нашли адрес приюта. Старик, кажется, не спал.','You found the orphanage\'s address. The old man, it seems, was not asleep.'}, {'Полка упала. Стеклянные лица лежали по всему полу.','The shelf fell. Glass faces lay all over the floor.'} } })
turn('dr_br2', {'Сторож','The watchman'}, {'Сторож приюта просит денег за память. Рядом стоит бывшая нянька и качает головой: не верьте.','The orphanage watchman wants money for his memory. A former nurse stands by and shakes her head: do not believe him.'}, {
  { {'Заплатить сторожу','Pay the watchman'}, { 6, 15, 8, -10, {}, { fund = -15 } }, {'Он привёл вас к журналу, спрятанному в печи. Печь не топили сорок лет.','He led you to a ledger hidden in a stove that had not been lit for forty years.'}, {'Город он назвал верно. Страну другую.','He named the right town in the wrong country.'} },
  { {'Пить чай с нянькой','Have tea with the nurse'}, { 5, 30, 14, 0, { mood = 6 }, {} }, {'Она сама пришивала ему пуговицу. И помнит фамилию семьи.','She sewed on his button herself. And she remembers the family\'s name.'}, {'Она рассказала про всех мальчиков. Про вашего меньше всех: он всё время молчал.','She told you about all the boys, and least about yours: he never spoke.'} } })
turn('dr_br3', {'Самозванец','The impostor'}, {'Пришёл человек со шрамом над бровью. Он плачет, обнимает вас и просит в долг. Шрам свежий.','A man with a scar over his eyebrow has come. He cries, embraces you and asks for a loan. The scar is fresh.'}, {
  { {'Спросить про деревянную лошадь','Ask about the wooden horse'}, { 4, 35, 14, -8, { mood = -4 }, { fund = -40 } }, {'«Какую лошадь?» Он ушёл, а на столе остался конверт: настоящий брат писал ему когда-то.','"What horse?" He left, and an envelope stayed on the table: the real brother once wrote to him.'}, {'Он угадал. Утром не было ни его, ни копилки.','He guessed. In the morning he was gone, and so was some of the money.'} },
  { {'Накормить и отпустить','Feed him and let him go'}, { 0, 0, 8, 0, { mood = 6, fund = -10 } }, {'Он доел и назвал улицу. «Он добрый. Он мне тоже супу дал».','He finished eating and named a street. "He is kind. He gave me soup too."'} } })
turn('dr_br4', {'Калитка','The gate'}, {'Дом, калитка, во дворе деревянная лошадь. Мужчина чинит ей ногу и не оборачивается. У вас обе половины фотографии.','A house, a gate, a wooden horse in the yard. A man is mending its leg and does not turn round. You have both halves of the photograph.'}, {
  { {'Позвать его детским именем','Call him by the childhood name'}, { 0, 0, 14, 0, { stress = -10 } }, {'Молоток остановился в воздухе.','The hammer stopped in mid-air.'} },
  { {'Молча положить фотографию на забор','Lay the photograph on the fence'}, { 6, 40, 18, 2, {}, {} }, {'Он приложил к ней свою. У него, оказывается, была третья часть: мама.','He put his own piece beside it. There was a third part, it turned out: your mother.'}, {'Ветер унёс одну половину. Ловили вместе, ещё не зная, что вместе.','The wind took one half. You chased it together, not yet knowing it was together.'} },
  { {'Постоять и уйти до завтра','Stand there and come back tomorrow'}, { 0, 0, -12, 0, { stress = 10 } }, {'Назавтра вы пришли. Он уже знал: соседи описали человека, который час стоял у калитки.','You came the next day. He knew already: the neighbours had described a person who stood at the gate for an hour.'} } })
turn('dr_ch1', {'Чужие перчатки','Somebody else\'s gloves'}, {'{n} достаёт из шкафа старые перчатки. «Мои. Бери. Только одно условие: никаких подвалов и никаких конвертов».','{n} takes an old pair of gloves from the cupboard. "Mine. Take them. One condition: no cellars and no envelopes."'}, {
  { {'Дать слово','Give your word'}, { 0, 0, 12, 0, { mood = 8 } }, {'Перчатки велики. {n} {сказал|сказала}: «Дорастёшь».','The gloves are too big. {n} said: "You will grow into them."'} },
  { {'Честно сказать, что нужны деньги','Say honestly that you need money'}, { 5, 25, 8, -6, { fund = 40 }, {} }, {'{n} {нашёл|нашла} вам честную работу: вышибалой в библиотеке.','{n} found you honest work: bouncer at a library.'}, {'{n} {убрал|убрала} перчатки. Вернул{|а} их через месяц.','{n} put the gloves away. They came back a month later.'} } })
turn('dr_ch2', {'Сломанная рука','A broken hand'}, {'За неделю до важного боя что-то хрустнуло. Врач говорит: два месяца. {n} говорит: решай сам<|а>.','A week before an important fight something cracked. The doctor says two months. {n} says: you decide.'}, {
  { {'Выйти и драться одной','Go out and fight with one hand'}, { 2, 5, 20, -14, { fame = 12, health = -10 }, { health = -20 } }, {'Левая оказалась не хуже. Она давно просила слова.','The left turned out no worse. It had long been asking for a turn.'}, {'До третьего раунда вы держались. Дальше помнит только судья.','You lasted until the third round. Only the referee remembers the rest.'} },
  { {'Лечиться, сколько сказали','Heal for as long as it takes'}, { 0, 0, 8, 0, { health = 10, stress = -4 } }, {'Два месяца вы били только словами и стали опаснее.','For two months you hit only with words and became more dangerous.'} } })
turn('dr_ch3', {'Человек в пальто','The man in the coat'}, {'«Один раз лечь, и будет тебе бой за пояс». На столе конверт толще, чем всё, что вы заработали кулаками. {n} стоит за дверью.','"Go down once, and you shall have your title fight." The envelope on the table is thicker than all your fists have earned. {n} stands behind the door.'}, {
  { {'Отодвинуть конверт','Push the envelope back'}, { 2, 35, 18, 4, { fame = 8, mood = 8 }, { health = -12 } }, {'Вам всё равно дали этот бой: публика потребовала.','You got the fight all the same: the public demanded it.'}, {'Ночью вас встретили трое. Утром вы тренировались.','Three men met you that night. In the morning you trained.'} },
  { {'Взять и лечь','Take it and go down'}, { 0, 0, -25, 0, { fund = 250, mood = -12 } }, {'{n} {видел|видела}. Ничего не {сказал|сказала}, только {забрал|забрала} свои перчатки.','{n} saw it and said nothing, only took the old gloves back.'} },
  { {'Взять и не лечь','Take it and stay on your feet'}, { 3, 10, 6, -18, { fund = 250 }, { health = -25, fund = -100 } }, {'Вы выиграли и уехали ночным поездом, в чужой шляпе.','You won and left by the night train in somebody else\'s hat.'}, {'Вас нашли раньше, чем поезд отошёл.','They found you before the train left.'} } })
turn('dr_ch4', {'Двенадцатый раунд','The twelfth round'}, {'Обоим нечем дышать. В углу {n} говорит одно слово, но зал ревёт, и вы его не слышите.','Neither of you can breathe. In the corner {n} says one word, but the hall roars and you do not hear it.'}, {
  { {'Идти вперёд до гонга','Go forward until the gong'}, { 2, 20, 22, -8, { health = -12 }, { health = -18 } }, {'Он упал первым. Вы помогли ему встать, и зал встал тоже.','He fell first. You helped him up, and the hall rose too.'}, {'Упали оба. Он встал на секунду раньше.','You both fell. He got up a second sooner.'} },
  { {'Ждать его ошибки','Wait for his mistake'}, { 4, 22, 20, -6, { health = -6 }, { health = -10 } }, {'Он опустил правую. Вы ждали этого с подвала.','He dropped his right. You had waited for that since the cellar.'}, {'Он не ошибся. Бывает и такое.','He made no mistake. That happens too.'} } })
turn('dr_ho1', {'Хозяин башенки','The owner of the turret'}, {'{n} сам{|а} открывает дверь вашим ключом: оказывается, подходит к чулану. «Там дедовы вещи. Заберите хоть их».','{n} opens a door with your own key: it fits the closet, as it turns out. "Your grandfather\'s things are in there. Take those at least."'}, {
  { {'Забрать и поблагодарить','Take them and say thank you'}, { 0, 0, 10, 0, { mood = 8 } }, {'В кармане дедова пальто лежала записка: «Расписка у часовщика».','In the pocket of his coat was a note: "The receipt is with the watchmaker."'} },
  { {'Осмотреть весь дом «случайно»','Look over the whole house "by accident"'}, { 3, 25, 12, -8, {}, { fame = -4 } }, {'На балке вырезано имя деда и год. Это пригодится в суде.','Grandfather\'s name and a year are carved in a beam. That will be useful in court.'}, {'Вас вывели через кухню. Пирог, впрочем, дали.','You were shown out through the kitchen. They did give you some pie.'} } })
turn('dr_ho2', {'Суд о башенке','The turret case'}, {'Расписка нашлась, но чернила выцвели. Судья держит её над лампой. Противная сторона предлагает мировую.','The receipt was found, but the ink has faded. The judge holds it over a lamp. The other side offers a settlement.'}, {
  { {'Стоять до конца','Go on to the end'}, { 4, 20, 18, -10, { fund = 150, fame = 6 }, { fund = -80 } }, {'Над лампой проступила подпись. И пятно от дедова чая.','The signature came up over the lamp, and a stain of grandfather\'s tea.'}, {'Бумага загорелась. Судья извинился от имени лампы.','The paper caught fire. The judge apologised on behalf of the lamp.'} },
  { {'Согласиться на мировую','Accept the settlement'}, { 0, 0, 4, 0, { fund = 60 } }, {'Вам дали право выкупить дом первым. Деду бы не понравилось, но он бы подписал.','You got the right to buy the house first. Grandfather would not have liked it, but he would have signed.'} } })
turn('dr_ho3', {'Другой покупатель','Another buyer'}, {'Гостиница предлагает за дом больше и хочет его снести. {n} мнётся: у {него|неё} внуки.','A hotel offers more for the house and wants to pull it down. {n} hesitates: there are grandchildren to think of.'}, {
  { {'Уговорить {v} не продавать на слом','Persuade {n} not to sell for demolition'}, { 5, 28, 16, -8, { mood = 8 }, { fund = -100 } }, {'{n} {провёл|провела} рукой по перилам и {вернул|вернула} гостинице задаток.','{n} ran a hand along the banister and sent the hotel its deposit back.'}, {'Пришлось доплатить. Перила того стоят.','You had to pay extra. The banister is worth it.'} },
  { {'Поднять шум в газете','Make a noise in the newspaper'}, { 6, 25, 12, -4, { fame = 10 }, { fame = 3 } }, {'«Башенка, которую помнит город». Гостиница нашла другое место.','"The turret the town remembers." The hotel found another place.'}, {'Статью поставили под рекламу той самой гостиницы.','The article ran under an advertisement for that very hotel.'} } })
turn('dr_ho4', {'Первая ночь','The first night'}, {'Печь дымит, крыша держится, голуби договорились о верхнем этаже. В стену вмурована жестянка. Дедова рука на крышке: «Тому, кто вернётся».','The stove smokes, the roof holds, the pigeons have negotiated the top floor. A tin is walled into the chimney. Grandfather\'s hand on the lid: "For the one who comes back."'}, {
  { {'Открыть при всей родне','Open it with the family'}, { 0, 0, 16, 0, { mood = 12, stress = -10 } }, {'Внутри пуговицы, карамель и чертёж башенки с подписью «на глаз».','Buttons, a caramel and a drawing of the turret signed "by eye".'} },
  { {'Замуровать обратно для следующих','Wall it up again for those to come'}, { 0, 0, 20, 0, { mood = 10 } }, {'Вы добавили свою записку. Что в ней, не скажете никому.','You added a note of your own. You will tell nobody what it says.'} } })
turn('dr_ex1', {'Условие проводника','The guide\'s terms'}, {'{n} {согласен|согласна} вести, но просит взять {его|её} племянника. Племянник боится высоты и поёт.','{n} agrees to lead but asks you to take a nephew. The nephew is afraid of heights and sings.'}, {
  { {'Взять племянника','Take the nephew'}, { 6, 35, 14, -4, { mood = 8 }, { stress = 6 } }, {'Он первым услышал лавину. Высоты боится, а слух отличный.','He was the first to hear the avalanche. Afraid of heights, but a fine ear.'}, {'Он спел всё, что знал, к третьему дню. Потом начал сочинять.','By the third day he had sung all he knew. Then he began to compose.'} },
  { {'Отказать','Refuse'}, { 0, 0, -4, 0, {} }, {'{n} {кивнул|кивнула}. В этот день {он|она} больше не {шутил|шутила}.','{n} nodded and made no more jokes that day.'} } })
turn('dr_ex2', {'Газета платит','The newspaper pays'}, {'Газета даст денег на поход, если вы назовёте гору в честь её владельца. Владелец весит сто сорок килограммов и никогда не был на улице зимой.','A newspaper will pay for the trip if you name the mountain after its owner, who weighs twenty-two stone and has never been outdoors in winter.'}, {
  { {'Отказаться','Refuse'}, { 0, 0, 12, 0, { mood = 6 } }, {'Тогда газета написала, что вы не дойдёте. Это помогло больше денег.','So the paper wrote that you would never get there. That helped more than money.'} },
  { {'Согласиться и взять деньги','Agree and take the money'}, { 0, 0, -14, 0, { fund = 400 } }, {'Он уже заказал карту и глобус.','He has already ordered a map and a globe.'} },
  { {'Пообещать ему ручей','Promise him a brook'}, { 5, 20, 8, -4, { fund = 180 }, {} }, {'Ручей его тронул. «Я в детстве пускал кораблики».','The brook touched him. "I used to sail paper boats."'}, {'Он хотел хотя бы реку.','He wanted a river at least.'} } })
turn('dr_ex3', {'Буря на седле','A storm on the saddle'}, {'Третий день палатку держат руками. Сухарей на неделю, до вершины день. {n} смотрит на небо и молчит, а это плохой знак.','For the third day you hold the tent up by hand. Rusks for a week, the summit a day away. {n} looks at the sky and says nothing, which is a bad sign.'}, {
  { {'Повернуть назад','Turn back'}, { 0, 0, 10, 0, { stress = -4 } }, {'Через час там, где стояла палатка, не было ничего, даже склона.','An hour later there was nothing where the tent had stood, not even the slope.'} },
  { {'Идти к вершине','Make for the summit'}, { 2, 0, 18, -20, { fame = 10, health = -15 }, { health = -30 } }, {'До вершины не дошли, но увидели дорогу. Её не видел никто.','You did not reach the top, but you saw the way. Nobody had seen it before.'}, {'Вас несли вниз двое. Один из них был племянник, и он не пел.','Two people carried you down. One of them was the nephew, and he did not sing.'} },
  { {'Закопаться в снег и ждать','Dig into the snow and wait'}, { 1, 22, 14, -8, { health = -5 }, { health = -15 } }, {'Буря ушла сама. Вы слышали, как она хлопнула дверью.','The storm left by itself. You heard it slam the door.'}, {'Сухари кончились. Вторую скрипку сожгли, никто не возразил.','The rusks ran out. The second violin was burned and nobody objected.'} } })
turn('dr_ex4', {'Последние метры','The last metres'}, {'Верёвка одна, воздуха мало. {n} останавливается в десяти шагах от вершины и пропускает вас вперёд.','One rope and little air. {n} stops ten steps from the summit and lets you go first.'}, {
  { {'Взойти вместе, за руку','Go up together, hand in hand'}, { 0, 0, 20, 0, { mood = 14 } }, {'На вершине было место ровно для двоих. И ворона.','There was room at the top for exactly two. And a crow.'} },
  { {'Выйти <первым|первой>','Go first'}, { 2, 40, 10, -6, { fame = 10 }, { health = -12 } }, {'Вы стояли выше всех. Было тихо и немного неловко.','You stood above everybody. It was quiet and slightly awkward.'}, {'Карниз обломился. {n} {удержал|удержала} верёвку и вас вместе с ней.','The cornice broke off. {n} held the rope, and you with it.'} } })
turn('dr_fo1', {'Козы','Goats'}, {'Ночью пришли козы. Съели двадцать семь саженцев и табличку «Здесь будет лес». Хозяйка коз разводит руками: животные.','Goats came in the night. They ate twenty-seven saplings and the sign "A forest will be here". Their owner shrugs: animals.'}, {
  { {'Поставить изгородь с хозяйкой вместе','Build a fence together with the owner'}, { 5, 35, 14, 0, { trust = 4 }, { energy = -12 } }, {'Она держала колья, козы давали советы.','She held the stakes and the goats gave advice.'}, {'Изгородь вышла красивая. Козы ходят её смотреть.','It was a handsome fence. The goats come to look at it.'} },
  { {'Сторожить по ночам','Keep watch at night'}, { 2, 30, 10, -4, { energy = -10 }, { energy = -20, stress = 5 } }, {'Козы вас уважают. Саженцы, кажется, тоже.','The goats respect you. So do the saplings, it seems.'}, {'На пятую ночь вы уснули. Проснулись без шнурков.','On the fifth night you fell asleep. You woke up without shoelaces.'} } })
turn('dr_fo2', {'Засуха','Drought'}, {'С мая ни капли. Река далеко, вёдер два. Лесник {n} считает листья и сбивается на слове «сухой».','Not a drop since May. The river is far and there are two buckets. The forester, {n}, counts leaves and stumbles over the word "dry".'}, {
  { {'Носить воду каждый день','Carry water every day'}, { 2, 28, 18, -2, { energy = -20 }, { energy = -25, health = -5 } }, {'Вы знаете каждое дерево по имени. Одно зовут как вас.','You know every tree by name. One is named after you.'}, {'Спасли треть. Именно эта треть потом и стала лесом.','A third was saved. It was that third that became the forest.'} },
  { {'Уговорить пожарных','Talk the firemen round'}, { 5, 22, 14, -6, { mood = 8 }, {} }, {'Пожарные полили лес и записали как учения.','The firemen watered the forest and wrote it down as a drill.'}, {'Они приехали, когда пошёл дождь.','They came when the rain started.'} } })
turn('dr_fo3', {'Топор','An axe'}, {'Холодная зима. Вы застали в лесу человека с топором и санками. На санках сидит девочка в двух платках.','A cold winter. You caught a man in the forest with an axe and a sledge. On the sledge sits a girl in two shawls.'}, {
  { {'Отдать ему сухостой и дров на неделю','Give him dead wood for a week'}, { 0, 0, 16, 0, { fame = 5, mood = 8 } }, {'Весной он пришёл с лопатой. Девочка несла саженец.','In spring he came with a spade. The girl carried a sapling.'} },
  { {'Прогнать','Drive him away'}, { 0, 0, -10, 0, { mood = -8 } }, {'Деревья целы. Следы от санок видны были до марта.','The trees are safe. The sledge tracks could be seen until March.'} },
  { {'Срубить ему одну сосну <самому|самой>','Fell one pine for him yourself'}, { 0, 0, 8, 0, { energy = -12, mood = 2 } }, {'Вы выбрали ту, что звали как вас.','You chose the one named after you.'} } })
turn('dr_fo4', {'Колышек','The peg'}, {'Здесь решили строить склад. На собрании сидит человек с планом, на плане ваш лес закрашен серым. Слово дают вам.','They have decided to build a warehouse here. At the meeting sits a man with a plan on which your forest is painted grey. You are given the floor.'}, {
  { {'Позвать всех в лес и говорить там','Invite everybody into the forest and speak there'}, { 5, 25, 22, -8, { fame = 12 }, {} }, {'Говорить не пришлось: был июнь.','There was no need to speak: it was June.'}, {'Половина заблудилась. Нашлись к вечеру, с грибами и сомнениями.','Half of them got lost. They were found by evening, with mushrooms and doubts.'} },
  { {'Показать бумаги и закон','Show papers and the law'}, { 4, 25, 16, -10, { fame = 5 }, {} }, {'По закону лес оказался лесом. До вас этого никто не проверял.','By law the forest turned out to be a forest. Nobody had checked before.'}, {'По бумагам леса нет. Дятел был против.','On paper there is no forest. The woodpecker disagreed.'} },
  { {'Отдать половину','Give up half'}, { 0, 0, -8, 0, {} }, {'Склад построили. Окна его выходят на деревья, и кладовщик по утрам молчит.','The warehouse was built. Its windows face the trees, and the storekeeper is silent in the mornings.'} } })
-- ---------------------------------------------------------------- endings: 3 a triumph, 2 a half, 1 a bitter one
local FIN = {
  th = { {'Театр прогорел за сезон. В здании теперь склад соли. Но сторож по вечерам читает монологи, и акустика хорошая.','The theatre went under in a season. The building is a salt store now. But the watchman recites monologues in the evenings, and the acoustics are good.'}, {'Театр играет по субботам. Зал полон наполовину, зато всегда одними и теми же людьми, и они знают все роли.','The theatre plays on Saturdays. The house is half full, always with the same people, and they know all the parts.'}, {'Занавес поднимали семь раз. На восьмой зрители поднялись на сцену сами. Театр назвали вашим именем, и вы не успели отказаться.','There were seven curtain calls. At the eighth the audience climbed onto the stage. The theatre took your name before you could refuse.'} },
  br = { {'Брат выслушал, отдал фотографию и закрыл калитку. Через год пришла открытка без слов, с деревянной лошадью.','Your brother listened, gave the photograph back and shut the gate. A year later a card came with no words, only a wooden horse.'}, {'Вы пишете друг другу раз в месяц. Учитесь быть роднёй медленно, как чужому языку.','You write to each other once a month. You are learning to be family slowly, like a foreign language.'}, {'Он сказал: «Опоздал<|а> на поезд», и вы оба засмеялись, а потом нет. Теперь на праздники за столом не хватает стульев.','He said, "You missed the train," and you both laughed, and then you did not. Now there are not enough chairs at holidays.'} },
  ch = { {'Пояс остался в ящике. Вы унесли с ринга сломанный нос и привычку вставать в шесть.','The belt stayed in its case. You took from the ring a broken nose and the habit of rising at six.'}, {'Судьи спорили час и дали ничью. Пояс вы держали в руках, он тяжелее, чем кажется.','The judges argued for an hour and called it a draw. You held the belt; it is heavier than it looks.'}, {'Пояс ваш. В той самой витрине теперь ваша фотография, и перед ней стоит мальчик.','The belt is yours. Your photograph is in that very window now, and a boy stands before it.'} },
  ho = { {'Башенка рухнула в первую же осень. Вы живёте в том, что осталось, и ключ ни к чему не подходит.','The turret came down in the first autumn. You live in what is left, and the key fits nothing.'}, {'Дом стоит. Зимой живёте в двух комнатах, летом во всех, и голуби платят музыкой.','The house stands. You live in two rooms in winter and in all of them in summer, and the pigeons pay in music.'}, {'В окне башенки горит лампа, и старики на улице здороваются с домом. Ключ снова подходит к двери: замок вы сделали под него.','A lamp burns in the turret window, and old people greet the house. The key fits the door again: you had the lock made for it.'} },
  ex = { {'Гору назвали. Не вами и не в вашу честь: вы не дошли, а следующий дошёл по вашим следам.','The mountain was named, not by you and not for you: you fell short, and the next one got there in your footsteps.'}, {'На карте появился ручей с вашим именем. Он маленький, зато впадает в настоящую реку.','A brook with your name appeared on the map. It is small, but it flows into a real river.'}, {'На новых картах гора носит ваше имя. В школе его пишут с ошибкой, и это и есть слава.','On the new maps the mountain bears your name. Schoolchildren misspell it, and that is what fame is.'} },
  fo = { {'Склад построили. Одно дерево осталось у ворот, и грузовики объезжают его, сами не зная почему.','The warehouse was built. One tree was left at the gate, and the lorries go round it without knowing why.'}, {'Лес маленький, его проходят за десять минут. Все проходят за час.','It is a small forest, ten minutes to walk through. Everybody takes an hour.'}, {'Лес внесли в карту. На опушке скамейка, на ней ничего не написано: все и так знают, чей он.','The forest was put on the map. There is a bench at its edge with no inscription: everybody knows whose it is.'} },
}
local ENDT = { {'Не так, как мечталось','Not as it was dreamed'}, {'Почти как мечталось','Almost as it was dreamed'}, {'Мечта сбылась','The dream came true'} }
for id, e in pairs(FIN) do for g = 1, 3 do
  Scene.add({ ['dr_' .. id .. '_' .. g] = { must = true, quiet = true, t = ENDT[g], x = e[g], o = g == 1 and {
    { {'Всё равно стоило попробовать','It was worth trying all the same'}, { stress = -10, mood = 4 }, {'Вы повторили это вслух, и стало похоже на правду.','You said it aloud, and it began to sound true.'} },
    { {'Больше ни о чём не мечтать','Dream of nothing more'}, { mood = -15, stress = -15 }, {'Ночью вам приснилось, что это не так.','That night you dreamed that it was not so.'} } } or {
    { {'Отпраздновать со всеми','Celebrate with everybody'}, { mood = 20, stress = -20, trust = 8, satiety = 20 }, {'Расходились под утро. Вы остались и долго смотрели.','They left towards morning. You stayed and looked for a long time.'} },
    { {'Побыть с этим <одному|одной>','Be alone with it'}, { mood = 14, stress = -30 }, {'Тихо. Вот, оказывается, как это звучит.','Quiet. So that is how it sounds.'} } } } })
end end

function D.another() if D.s and D.s.st and now() - (D.s.end_ or 0) >= 365 then D.past[#D.past + 1] = { D.s.k, D.s.st }; D.s = nil; return true end end
local function finale()
  local s, p = S(), V.person
  local g = s.q >= 75 and 3 or s.q >= 42 and 2 or 1
  s.st = g; s.end_ = now(); local id = def(s).id
  p.cash = p.cash + s.fund; s.fund = 0
  V.Past.add((g == 3 and L('Мечта сбылась: ', 'A dream came true: ') or g == 2 and L('Мечта почти сбылась: ', 'A dream almost came true: ') or L('Мечта не сбылась: ', 'A dream did not come true: ')) .. D.title() .. '.', true)
  if g > 1 then
    local w = g - 1
    if id == 'th' or id == 'ex' or id == 'fo' then Pol.addFame(s.home, 20 * w) end
    if id == 'ch' then Pol.addFame(s.home, 15 * w); if g == 3 then p.cash = p.cash + 600; V.Ring.get().ch[1] = true end end
    if id == 'br' then Know.addContact(s.n, L('ваш брат', 'your brother'), s.c, 45 * w) end
    if id == 'ho' then local I = V.Items; if not I.ownedHome[s.home] then I.ownedHome[s.home] = { cond = 6 + w * 2, upkeep = 5, tenant = false, rentRate = 25 } end; if I.syncHousing then I.syncHousing() end end
  end
  Scene.push('dr_' .. id .. '_' .. g, { n = s.n, f = s.f, c = s.home })
end
function nextChapter()
  local s = S()
  local paid = s.need or 0
  s.fund = max(0, s.fund - paid); s.need = nil
  if s.ch >= 4 then finale(); return L('Последняя глава закрыта.', 'The last chapter is closed.') end
  s.ch, s.pr, s.rest, s.since = s.ch + 1, 0, now() + (def(s).last and 200 + dice(250) or 450 + dice(600)), now()
  if def(s).id == 'br' then s.c = D.far(s.c) end
  return L('Глава закрыта. Следующая: «', 'The chapter is closed. Next: "') .. T(def(s).ch[s.ch][1]) .. L('».', '".')
end
-- another town for the next clue
function D.far(from)
  local list, t0 = {}, W.Cities()[from]
  for cid, t in ipairs(W.Cities()) do if cid ~= from and not t.ghost and t.country == t0.country then list[#list + 1] = cid end end
  return list[1] and list[dice(#list)] or from
end
function D.start(k)
  local home = W.S(V.hero) or V.person.home
  local n, f = V.Foe.somebody(nil, (k ~= 2) and dice(2) == 1); if k == 2 then n = n:match('^%S+') end
  D.s = { k = k, ch = 1, pr = 0, fund = 0, q = 50, n = n, f = f and true or false, home = home, c = home, since = now(), rest = 0, did = -99 }
  if k == 2 then D.s.c = D.far(home) end
  D.say = nil
  V.Past.add(L('Появилась мечта: ', 'A dream was born: ') .. D.title() .. '.', true)
  V.log(L('Мечта', 'The dream'), D.title() .. '.')
end
-- one effort in ten days: i = 1 calm, 2 bold
function D.work(i, quiet)
  local s, p = D.on(), V.person
  if not s or now() < s.rest or now() - s.did < 10 or s.pr >= 100 then return false end
  local e = i == 1 and 10 or 18
  if p.energy < e + 6 then if not quiet then V.err = L('Не хватает бодрости.', 'Not enough energy.') end; return false end
  if not quiet and not V.Week.spend(i == 1 and 120 or 180) then return false end
  return App.tx(function()
    s.did = now(); p.energy = p.energy - e
    local d = def(s)
    if i == 1 then s.pr = min(100, s.pr + 12); D.say = L('Дело движется: +12.', 'It moves on: +12.')
    elseif dice(100) <= D.odds() then s.pr = min(100, s.pr + 30); s.q = min(100, s.q + 1); D.say = L('Получилось! +30.', 'It worked! +30.')
    else s.pr = max(0, s.pr - 4); p.stress = min(100, (p.stress or 0) + 6); D.say = L('Не вышло: -4, нервы +6.', 'It did not work: -4, stress +6.') end
    return true
  end)
end
function D.odds() local d = def(); return clamp(28 + (V.person.stats[d.b[2]] or 5) * 6, 10, 90) end
function D.save(n)
  local s, p = D.on(), V.person
  n = min(n, p.cash); if not s or n <= 0 then return false end
  return App.tx(function() p.cash = p.cash - n; s.fund = s.fund + n; return true end)
end
function D.drop()
  local s, p = D.on(), V.person; if not s then return end
  App.tx(function() p.cash = p.cash + s.fund; s.fund = 0; p.mood = max(0, (p.mood or 60) - 10); V.Past.add(L('Мечта оставлена: ', 'A dream was given up: ') .. D.title() .. '.', true); D.s = nil; D.free = now() + 365; return true end)
  V.screen = 'deals'
end
Scene.add({
  dr_ask = { t = {'Чего вы хотите?','What do you want?'}, x = {'Вечер, крыша, город внизу зажигает окна. Старый сосед курит рядом и вдруг спрашивает: «А вообще? Не на завтра. На жизнь».','Evening, a roof, the town below lights its windows. An old neighbour smokes beside you and suddenly asks: "And in general? Not for tomorrow. For life."'},
    o = { { {'Выбрать мечту','Choose a dream'}, function() Scene.after = function() V.open('dream', 1) end; return L('Вы сказали вслух. Назад уже не взять.', 'You said it aloud. It cannot be taken back.') end }, { {'«Пока просто жить»','"Just to live, for now"'}, { stress = -5 }, {'«Тоже дело», сказал сосед. Мечту можно выбрать позже: «Дела», «Мечта».','"That is something too," said the neighbour. You can choose a dream later: Affairs, Dream.'} } } },
  dr_dust = { must = true, t = {'Мечта пылится','The dream gathers dust'}, x = {'Вы искали спички и нашли папку. «{m}». Пять лет вы её не открывали. Пауков это устраивало.','You were looking for matches and found a folder. "{m}". You have not opened it for five years. The spiders did not mind.'},
    o = { { {'Сдуть пыль и взяться снова','Blow off the dust and begin again'}, function(p) local s = D.on(); if s then s.pr = min(100, s.pr + 25); s.since = now(); s.q = max(0, s.q - 6) end; p.stress = min(100, (p.stress or 0) + 5); return L('Дело +25.', 'Progress +25.') end, {'Папка кашлянула вместе с вами.','The folder coughed along with you.'} },
      { {'Положить обратно','Put it back'}, function(p) local s = D.on(); if s then s.since = now(); s.q = max(0, s.q - 18) end; p.mood = max(0, (p.mood or 60) - 6); return '' end, {'Спички вы так и не нашли.','You never did find the matches.'} } } },
})
-- ---------------------------------------------------------------- time
local function week(p)
  local s = D.on()
  if not p.alive then return end
  if D.s and (D.s.st or 0) > 1 then p.stress = max(0, (p.stress or 0) - (D.s.st == 3 and 3 or 1)) end
  if (Law.prisonDays or 0) > 0 then return end
  if not s then
    if not D.s and not D.asked and not V.noEvents and Hero.age(p) >= 17 and now() >= 60 and not Scene.q[1] and W.S(V.hero) then D.asked = 1; Scene.push('dr_ask', {}) end
    return
  end
  if s.auto and p.energy >= 40 then D.work(1, true) end
  if Scene.q[1] or not W.S(V.hero) or V.Trip and V.Trip.away() or V.Army and V.Army.f then return end
  local last = def(s).last
  if last and Hero.age(p) > last then s.q = max(0, s.q - 40); s.ch = 4; V.log(L('Мечта', 'The dream'), L('Время ушло.', 'The time has passed.')); finale(); return end
  if now() - s.since > 1825 + (s.ch == 1 and 365 or 0) then Scene.push('dr_dust', { m = D.title() }); return end
  if s.pr >= 100 and now() >= s.rest then D.ripe() end
end
-- the work is done and everything is in place: the turning point comes
function D.ripe()
  local s = D.on(); if not s or s.pr < 100 then return false end
  local _, all = D.conds(); if not all then return false end
  local n = 0; for _, c in ipairs(def(s).ch[s.ch][3]) do if c[1] == 'fund' then n = c[2] end end
  s.need = n
  return Scene.push('dr_' .. def(s).id .. s.ch, { n = s.n, f = s.f, c = def(s).id == 'br' and s.c or s.home })
end
-- a child who takes over may finish the dream of a parent
function D.heir() if D.s and (D.s.st or D.s.k == 2) then D.s = nil; D.asked = nil end; D.past, D.free = {}, nil; if D.s then D.s.did = -99; D.s.since = now() end end
-- ---------------------------------------------------------------- the screen
local function pick()
  V.header(L('Большая мечта', 'The big dream'), L('одна за раз', 'one at a time'))
  local y = V.wrap(L('Четыре главы и настоящий конец: удача, половина удачи или горький урок. Выберите строку.', 'Four chapters and a real ending: a triumph, half of one or a bitter lesson. Tap a line.'), 74, 444, 22, 3) + 6
  if D.free and now() < D.free then V.wrap(L('Старая мечта ещё болит. Новую можно выбрать через дней: ', 'The old dream still aches. Days until a new one: ') .. D.free - now() .. '.', y, 444, 24); V.bottom(V.go('deals')); return end
  for k, d in ipairs(DREAMS) do
    local was; for _, q in ipairs(D.past) do if q[1] == k then was = true end end
    local late = was or d.last and Hero.age(V.person) > d.last - 8
    if late then V.card(8, y, 464, 88) else V.btn(8, y, 464, 88, '', function() V.confirm(T(d.t) .. '?', T(d.x) .. ' ' .. L('Всего понадобится около ', 'In all it takes about ') .. V.dollars(d.cost) .. '.', function() App.tx(function() D.start(k); return true end); V.screen = 'dream' end, L('Да, это моя мечта', 'Yes, this is my dream')) end) end
    V.bold(18, y + 6, T(d.t) .. (was and L(' · было', ' · lived') or late and L(' · уже не успеть', ' · too late') or ''), 330, 19); V.text(350, y + 7, L('около ', 'about ') .. V.dollars(d.cost), 114, 16)
    V.wrapAt(T(d.x), 18, y + 28, 446, 18, 3); y = y + 93
  end
  V.bottom(V.go('deals'))
end
local function draw()
  local s = D.s
  if not s then return pick() end
  local d = def(s)
  V.header(T(d.t), s.st and T(ENDT[s.st]) or L('глава ', 'chapter ') .. s.ch .. L(' из 4', ' of 4'))
  if s.st then V.wrap(Scene.say(FIN[d.id][s.st], { n = s.n, f = s.f }), 84, 444, 28)
    local left = 365 - (now() - (s.end_ or 0))
    if left > 0 then V.wrap(L('Новую мечту можно выбрать через дней: ', 'You can choose a new dream in days: ') .. left .. '.', 560, 444, 22) else V.btn(8, 596, 464, 54, L('Мечтать дальше', 'Dream on'), function() App.tx(D.another) end) end
    V.bottom(V.go('deals')); return end
  local c, a = d.ch[s.ch], { n = s.n, f = s.f, c = s.home }
  V.bold(16, 74, T(c[1]), 448, 22)
  local y = V.wrap(Scene.say(c[2], a), 104, 444, 23, 4) + 6
  if now() < s.rest then
    V.line(14, y, 466, y); V.wrap(L('Пока тихо: дело созревает. Глава откроется через дней: ', 'All quiet: things are ripening. The chapter opens in days: ') .. s.rest - now() .. L('. Откладывать деньги можно уже сейчас.', '. You can already put money aside.'), y + 10, 444, 23); y = y + 84
  else
    V.text(16, y, L('Сделано ', 'Done ') .. s.pr .. L(' из 100', ' of 100'), 200, 18); V.box(220, y + 3, 244, 15); V.ink(222, y + 5, fl(240 * s.pr / 100), 11); y = y + 28
  end
  for _, q in ipairs((D.conds())) do
    local ok = q[2] >= q[3]
    V.box(16, y + 4, 14, 14); if ok then V.ink(19, y + 7, 8, 8) end
    V.text(40, y, q[1], 290, 18); V.text(336, y, q[3] == 1 and (ok and L('есть', 'yes') or L('нет', 'no')) or (q[4] and V.dollars(q[2]) .. ' / ' .. V.dollars(q[3]) or V.num(fl(q[2])) .. ' / ' .. q[3]), 130, 18); y = y + 26
  end
  if D.say then y = V.wrap(D.say, y + 2, 444, 22, 2) end
  y = max(y + 4, 330)
  local ready = now() >= s.rest and s.pr < 100
  if ready then
    local left = 10 - (now() - s.did)
    if left > 0 then V.text(16, y + 8, L('Следующий шаг через дней: ', 'The next step in days: ') .. left, 440, 18); y = y + 38
    else
      V.btn(8, y, 464, 48, '', function() D.work(1) end); V.bold(18, y + 4, T(d.w), 440, 18); V.text(18, y + 25, L('2 часа, бодрость -10 · наверняка +12', '2 hours, energy -10 · for sure +12'), 440, 16); y = y + 53
      V.btn(8, y, 464, 48, '', function() D.work(2) end); V.bold(18, y + 4, T(d.b[1]), 440, 18); V.text(18, y + 25, L('3 часа, бодрость -18 · удача ', '3 hours, energy -18 · odds ') .. D.odds() .. L('%: +30, иначе -4', '%: +30, otherwise -4'), 440, 16); y = y + 53
    end
  elseif s.pr >= 100 and now() >= s.rest then
    local _, all = D.conds()
    if all then V.btn(8, y, 464, 56, L('Пора', 'It is time'), function() if D.ripe() then V.screen = 'scene' end end); y = y + 62 else y = V.wrap(L('Дело сделано. Осталось то, что не отмечено выше.', 'The work is done. What is left is unmarked above.'), y, 444, 22) + 6 end
  end
  V.text(16, y + 4, L('Отложить из кошелька:', 'Put aside from your wallet:'), 440, 17); y = y + 27
  for i, n in ipairs({ 10, 100, 1000 }) do V.btn(8 + (i - 1) * 156, y, 150, 44, V.dollars(n), function() if not D.save(n) then V.err = L('Кошелёк пуст.', 'Your wallet is empty.') end end) end
  y = y + 50
  V.btn(8, y, 464, 44, s.auto and L('Заниматься каждую неделю: да', 'Work on it every week: yes') or L('Заниматься каждую неделю: нет', 'Work on it every week: no'), function() App.tx(function() s.auto = not s.auto or nil; return true end) end); y = y + 50
  if y <= 610 then
    local away = d.id == 'br' and W.S(V.hero) ~= s.c
    if away then V.btn(8, y, 228, 44, L('Показать на карте', 'Show on the map'), function() V.sel = W.cityHex(s.c); V.center = V.sel; V.layerKey = nil; V.screen = 'map' end) end
    V.btn(away and 244 or 8, y, away and 228 or 464, 44, L('Оставить мечту', 'Give up the dream'), function() V.confirm(L('Оставить мечту?', 'Give up the dream?'), L('Отложенные деньги вернутся. Год новой мечты не будет.', 'The money comes back. No new dream for a year.'), D.drop, L('Оставить', 'Give up')) end)
  end
  V.bottom(function() D.say = nil; V.screen = 'deals' end)
end
App.reg('dream', {
  reset = function() D.s, D.asked, D.free, D.say, D.past = nil, nil, nil, nil, {} end, week_end = week,
  extra = function() return { s = D.s, a = D.asked, f = D.free, p = D.past } end,
  setExtra = function(x) D.s, D.asked, D.free, D.past, D.say = x.s, x.a, x.f, x.p or {}, nil end,
  deal_cards = function(cards) local s = D.s
    table.insert(cards, min(#cards + 1, 3), { s and L('Мечта: ', 'Dream: ') .. D.title() .. (s.st and '' or L(' · глава ', ' · chapter ') .. s.ch) or L('Большая мечта: выбрать', 'The big dream: choose'), function() D.say = nil; V.screen = 'dream' end }) end,
  screens = { dream = draw },
})
-- the last page of a life
local line = V.Story.epitaphLine
function V.Story.epitaphLine()
  local a, s = line(), D.s
  for _, q in ipairs(D.past) do a = (a and a .. ' ' or '') .. L('Мечта «', 'The dream "') .. T(DREAMS[q[1]].t) .. (q[2] == 3 and L('» сбылась.', '" came true.') or q[2] == 2 and L('» сбылась наполовину.', '" half came true.') or L('» не сбылась.', '" did not come true.')) end
  if not s then return a end
  local b = L('Мечта «', 'The dream "') .. D.title() .. (s.st == 3 and L('» сбылась.', '" came true.') or s.st == 2 and L('» сбылась наполовину.', '" half came true.') or s.st and L('» не сбылась.', '" did not come true.') or L('» осталась на главе ', '" stopped at chapter ') .. s.ch .. '.')
  return a and a .. ' ' .. b or b
end
