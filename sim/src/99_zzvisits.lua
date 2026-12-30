-- People take the first step, and the town remembers (0.45.0).
--  * An acquaintance comes with a reason that is true of him: he is grateful for something that happened (99_memory),
--    bears a grudge, is afraid, respects or trusts the hero, is old, young, out of work, a colleague, or writes from
--    another town. One page a year or so, each once in a life; the same person not twice in a year.
--  * A town keeps what the hero did there: st.tm = { { k = kind, t = town, d = day, x = detail, g = whose, u = times it
--    came back, s = softened } }, at most 40. Courage, generosity, kindness, honesty and their opposites come from the
--    marks of the answers (Self.mark), a sentence from the court, an office, a project and a business from the things
--    themselves. Two years later and on it comes back as a page, in that town only. It counts in the regard (42_self).
--  * It outlives the hero: st.tmo = { the names of those who lived }, st.tmn = the number of the one who lives now.
--  * h.tw = { [town] = { weeks lived, last week's day } }: a return after a year, ten years in one place.
-- Words: {i} first name, {j} and {u} the same in the genitive and the accusative, {n} full name, {y} the year, {w} what the hero did then, {c} the person's town, {d} the detail,
--   {o} the ancestor, {s} the sum, {he|she} by the person, <he|she> by the hero.
local S = Sim
local L, U, P, Town, Hero, Self, Scene, M = S.L, S.U, S.People, S.Town, S.Hero, S.Self, S.Scene, S.Memory
local clamp, min, max = S.clamp, math.min, math.max
local RATE = S.Story and S.Story.RATE or 40
local V = {}
S.Visits = V
local function T(v) return L(v[1], v[2]) end
local function hero() return S.st.hero end
local D = S.data({
  -- people who come of themselves
  { t = {'Корзина','The basket'}, x = {'{i} на пороге с корзиной яблок. «В {y} году вы {w}. Я тогда ничего не {сказал|сказала}. Вот, говорю».','{i} is at the door with a basket of apples. "In {y} you {w}. I said nothing then. So I am saying it now."'},
    o = { { {'Взять яблоки и позвать к столу','Take the apples and lay the table'}, rel = 9, food = 12, mood = 10, x = {'Яблоки были кислые. Вы съели все и похвалили каждое.','The apples were sour. You ate them all and praised each one.'} },
      { {'Сказать, что давно забыли','Say you had long forgotten'}, rel = 4, mood = 6, mark = 'modest', x = {'«А я нет», — сказал{|а} {i} и корзину оставил{|а}.','"I had not," said {i}, and left the basket.'} } } },
  { t = {'Тетрадь','The notebook'}, x = {'{i} кладёт на стол тетрадь. В ней одна запись: «{y} год, вы {w}». Графа «вернул{|а}» пустая. {Он|Она} просит помочь её заполнить.','{i} puts a notebook on the table. There is one entry: "{y}, you {w}." The column "repaid" is empty. {He|She} asks you to help fill it in.'},
    o = { { {'Вписать «чай, бессрочно»','Write "tea, for ever"'}, rel = 10, mood = 12, x = {'С тех пор по четвергам на столе две чашки.','Since then there are two cups on the table on Thursdays.'} },
      { {'«Верните кому-нибудь ещё»','"Repay it to somebody else"'}, rel = 5, fame = 4, mood = 10, mark = 'generous', x = {'Через месяц незнакомый человек сказал вам спасибо и не объяснил за что.','A month later a stranger thanked you and did not explain for what.'} },
      { {'Назвать сумму','Name a sum'}, g = { 8, 14 }, rel = -4, fl = { gr = -20 }, x = {'{i} отсчитал{|а} {s}, вписал{|а} и выдохнул{|а}. Тетрадь закрыта.','{i} counted out {s}, wrote it down and breathed out. The notebook is closed.'} } } },
  { t = {'Замолвили слово','A word put in'}, x = {'«Я о вас рассказал{|а} где надо», — говорит {i}. — «Как вы в {y} году {w}. Они записали. Теперь вас там ждут, хотя сами не знают зачем».','"I have told them about you," says {i}. "How in {y} you {w}. They wrote it down. Now they are expecting you, though they do not know what for."'},
    o = { { {'Поблагодарить','Say thank you'}, rec = true, rel = 5, mood = 8, x = {'У вас в кармане рекомендация. Почерк торжественный, три ошибки.','You have a recommendation in your pocket. The hand is solemn, with three mistakes.'} },
      { {'Попросить за кого-то другого','Ask on somebody else\'s behalf'}, rel = 6, fame = 5, mood = 9, mark = 'kind', x = {'Место досталось сыну вдовы. Он до сих пор здоровается с вами обеими руками.','The place went to a widow\'s son. He still shakes your hand with both of his.'} } } },
  { t = {'Крестины','The christening'}, x = {'В семье {j} родился ребёнок, и его назвали в вашу честь. «За {y} год», — поясняет {i}. Ребёнок смотрит на вас строго: с таким именем надо что-то делать.','A child has been born in {i}\'s family and named after you. "For {y}," {i} explains. The child looks at you sternly: something must be done with such a name.'},
    o = { { {'Подарить серебряную ложку · $6','Give a silver spoon · $6'}, pn = 6, rel = 12, mood = 16, x = {'Ложку сразу взяли в рот. Имя прижилось.','The spoon went straight into the mouth. The name has taken root.'} },
      { {'Подержать и вернуть','Hold the child and give it back'}, rel = 7, mood = 12, x = {'Вы держали тёзку минуту. Оба старались не дышать.','You held your namesake for a minute. Both of you tried not to breathe.'} } } },
  { t = {'Очередь','The queue'}, x = {'В лавке вас обсчитали и сказали, что так и было. Из очереди выходит {i}: «Этот человек в {y} году... Нет, не буду. Просто отдайте сдачу».','In the shop you were short-changed and told it was right. {i} steps out of the queue: "In {y} this person... No, I will not go into it. Just give back the change."'},
    o = { { {'Пойти вместе пить чай','Go for tea together'}, rel = 8, mood = 12, stress = -6, x = {'Сдачу потратили в тот же вечер, всю, на пирожные.','The change was spent that very evening, all of it, on cakes.'} },
      { {'Спросить, что было бы дальше','Ask what the rest would have been'}, rel = 6, mood = 10, x = {'{i} рассказал{|а} про {y} год до самого вашего дома. Вышло лучше, чем было.','{i} told the story of {y} all the way to your door. It came out better than it had been.'} } } },
  { t = {'Не садится','Will not sit down'}, x = {'{i} приш{ёл|ла} и не садится. «В {y} году вы {w}. Я ждал{|а}, что вы сами вспомните. Долго ждал{|а}».','{i} has come and will not sit down. "In {y} you {w}. I waited for you to remember it yourself. I waited a long time."'},
    o = { { {'Попросить прощения','Ask to be forgiven'}, try = { 5, 45 }, ok = { rel = 12, fl = { rs = -35 }, mood = 8, x = {'{i} сел{|а}. Говорили до темноты, про {y} год только первые пять минут.','{i} sat down. You talked till dark, and only the first five minutes were about {y}.'} }, no = { fl = { rs = -10 }, mood = -3, x = {'«Хорошо, что сказали», — ответил{|а} {i} и уш{ёл|ла}. Дверь закрыл{|а} тихо.','"It is good that you said it," {i} answered and left. The door was closed quietly.'} } },
      { {'Спросить, чем это исправить · $8','Ask how to make it good · $8'}, pn = 8, rel = 8, fl = { rs = -30 }, mood = 4, x = {'Оказалось, что исправить можно. Вы удивились оба.','It turned out that it could be mended. You were both surprised.'} },
      { {'Сказать, что поступили верно','Say you were right'}, fl = { rs = 6 }, rel = -6, mood = 1, x = {'«Так и думал{|а}», — сказал{|а} {i} и надел{|а} шапку.','"I thought so," said {i}, and put on a hat.'} } } },
  { t = {'Лавочка у ворот','The bench by the gate'}, x = {'{i} рассказывает соседям, как в {y} году вы {w}. Вы подошли как раз к своему выходу. Все смотрят: у вас роль без слов или со словами?','{i} is telling the neighbours how in {y} you {w}. You have arrived just in time for your entrance. Everybody looks: is yours a speaking part?'},
    o = { { {'Рассказать свою половину','Tell your half'}, try = { 5, 42 }, ok = { fame = 5, rel = 5, fl = { rs = -15 }, mood = 7, x = {'Половины сошлись, и история стала короче. Соседи расстроились.','The halves fitted and the story became shorter. The neighbours were disappointed.'} }, no = { fame = -4, mood = -4, x = {'Вас слушали вежливо. {i} хлопал{|а} в самых неподходящих местах.','They listened politely. {i} clapped in all the wrong places.'} } },
      { {'Дослушать и поправить одну дату','Hear it out and correct one date'}, rel = 4, fl = { rs = -12 }, mood = 3, x = {'«Точно, это был четверг», — признал{|а} {i}. Злиться дальше стало неудобно.','"True, it was a Thursday," {i} admitted. It became awkward to go on being angry.'} },
      { {'Пройти мимо','Walk past'}, fame = -3, x = {'За спиной начали сначала, с подробностями.','Behind your back they started again, with details.'} } } },
  { t = {'Письмо без подписи','The unsigned letter'}, x = {'Пришло письмо без подписи: «Помню {y} год». Почерк вы узнали. {i} так пишет букву «ж», будто давит жука.','An unsigned letter came: "I remember {y}." You knew the hand. {i} writes the letter k as if squashing a beetle.'},
    o = { { {'Ответить подробно, на трёх страницах','Reply in detail, on three pages'}, pn = 1, energy = -4, rel = 9, fl = { rs = -25 }, mood = 6, x = {'Второе письмо пришло уже с подписью и с просьбой прислать рецепт.','The second letter came signed, and asked for a recipe.'} },
      { {'Вернуть с исправленными ошибками','Send it back with the mistakes corrected'}, rel = -5, fl = { rs = 8 }, mood = 8, x = {'Третье письмо было без единой ошибки. Вот и польза.','The third letter had not a single mistake. Some good came of it.'} },
      { {'Сжечь','Burn it'}, stress = 2, x = {'Горело плохо. Бумага оказалась дорогая.','It burned badly. The paper turned out to be good.'} } } },
  { t = {'Одна партия','One game'}, x = {'{i} прин{ёс|есла} шашки. «Кто проиграет, первым просит прощения за {y} год. А то мы так и умрём, каждый со своей правдой».','{i} has brought a draughts board. "Whoever loses is the first to apologise for {y}. Or we shall both die, each being right."'},
    o = { { {'Играть всерьёз','Play in earnest'}, try = { 4, 42 }, ok = { rel = 12, fl = { rs = -35 }, mood = 12, x = {'Вы выиграли. {i} извинил{ся|ась} и потребовал{|а} реванш.','You won. {i} apologised and demanded a return match.'} }, no = { rel = 14, fl = { rs = -40 }, mood = 6, x = {'Вы проиграли и попросили прощения. Оказалось, это три слова.','You lost and asked to be forgiven. It turned out to be three words long.'} } },
      { {'Поддаться','Let {him|her} win'}, rel = 15, fl = { rs = -40 }, mood = 9, x = {'{i} заметил{|а} и ничего не сказал{|а}. Это и было прощение.','{i} noticed and said nothing. That was the forgiveness.'} },
      { {'Отказаться','Refuse'}, rel = -6, fl = { rs = 5 }, x = {'{i} сыграл{|а} сам{|а} с собой у вас под окном. И выиграл{|а}.','{i} played alone under your window. And won.'} } } },
  { t = {'Узкая улица','A narrow street'}, x = {'Обычно {i}, завидев вас, переходит на другую сторону. Сегодня вторую сторону перекопали. Идёт навстречу, держит шапку двумя руками.','Usually {i} crosses the street on seeing you. Today the other side is dug up. {He|She} is coming towards you, holding {his|her} hat in both hands.'},
    o = { { {'Поздороваться и спросить о здоровье','Say good day and ask after {his|her} health'}, rel = 8, fl = { fe = -20 }, mood = 6, x = {'{i} ответил{|а} на все вопросы, стоя смирно. На четвёртом улыбнул{ся|ась}.','{i} answered every question standing to attention. At the fourth there was a smile.'} },
      { {'Уступить дорогу','Step aside'}, fl = { fe = -15, rp = 8 }, mood = 5, x = {'Вы стояли в глине по щиколотку. Рассказывать об этом будут долго.','You stood ankle-deep in clay. It will be told for a long time.'} },
      { {'Кашлянуть','Cough'}, fl = { fe = 10 }, fame = -2, mood = 3, x = {'Шапку уронили. Поднимать не стали.','The hat was dropped. It was not picked up.'} } } },
  { t = {'Подношение','The offering'}, x = {'{i} прин{ёс|есла} гуся. Живого. «Просто так», — и пятится к двери. Гусь тоже вас немного боится.','{i} has brought a goose. A live one. "For no reason," and backs towards the door. The goose is a little afraid of you too.'},
    o = { { {'Вернуть гуся и проводить обоих','Give the goose back and see them both off'}, rel = 10, fl = { fe = -25 }, mood = 9, mark = 'kind', x = {'По дороге разговорились. Гусь шёл впереди.','You got talking on the way. The goose walked ahead.'} },
      { {'Оставить гуся жить','Keep the goose as a guest'}, mood = 10, fl = { fe = -5 }, x = {'Гусь сторожит дом и боится только {j}.','The goose guards the house and fears only {i}.'} },
      { {'Принять к ужину','Accept it for supper'}, food = 20, fl = { fe = 6 }, mark = 'greedy', x = {'Вкусно. Во вторник принесли утку.','Delicious. On Tuesday a duck arrived.'} } } },
  { t = {'Третейский суд','The arbitration'}, x = {'{i} прив{ёл|ела} двоих, у которых один забор и два мнения. «Скажите вы. Вас послушают оба, иначе они разберут его на доски».','{i} has brought two men with one fence and two opinions. "You tell them. They will both listen to you, or they will take it apart for planks."'},
    o = { { {'Выйти и промерить шагами','Go out and pace it off'}, energy = -6, fame = 5, rel = 5, mood = 7, mark = 'honest', x = {'Забор стоял верно. Криво стояли соседи.','The fence stood true. It was the neighbours who leaned.'} },
      { {'Присудить им общую калитку','Award them a shared gate'}, try = { 4, 50 }, ok = { fame = 7, rel = 6, mood = 10, x = {'Калитку красили вместе, и потом две недели вместе сохли.','They painted the gate together and then spent two weeks together drying.'} }, no = { fame = -2, mood = 2, x = {'Калитку навесили. С двумя замками.','The gate was hung. With two locks.'} } } } },
  { t = {'Чужая речь','Somebody\'s speech'}, x = {'{i} завтра выступает перед людьми и второй час репетирует перед вами. Пока звучит так, будто {он|она} признаётся в краже.','{i} is to speak in public tomorrow and has been rehearsing before you for the second hour. So far it sounds like a confession of theft.'},
    o = { { {'Вычеркнуть всё, кроме конца','Strike out everything but the ending'}, rel = 7, skill = 1, mood = 8, x = {'Речь длилась минуту. Хлопали две.','The speech lasted a minute. The applause lasted two.'} },
      { {'Сесть завтра в первый ряд','Sit in the front row tomorrow'}, rel = 9, energy = -5, mood = 7, x = {'Говорил{|а} только вам. Остальные решили, что вы важное лицо.','{He|She} spoke only to you. The others decided you were somebody important.'} } } },
  { t = {'Посмотреть, как вы работаете','To watch you work'}, x = {'{i} просит разрешения посидеть в углу и посмотреть, как вы делаете своё дело. Обещает не дышать и не спрашивать. Уже спросил{|а} дважды.','{i} asks leave to sit in the corner and watch you at your craft. Promises not to breathe or ask questions. Has asked two already.'},
    o = { { {'Показать всё, даже ошибки','Show everything, mistakes and all'}, rel = 7, energy = -8, skill = 2, mood = 7, fl = { rp = 8 }, x = {'Объясняя, вы сами поняли, зачем делаете это именно так.','While explaining, you understood yourself why you do it that way.'} },
      { {'Дать попробовать самому','Hand over the tools'}, rel = 10, mood = 9, energy = -4, x = {'Вышло плохо и очень похоже на вашу первую работу.','It came out badly, and very like your own first piece.'} } } },
  { t = {'Председатель','The chairman'}, x = {'Жильцы трёх домов выбирают старшего. {i} назвал{|а} ваше имя, и все сразу подняли руки, чтобы не подняли за них.','The tenants of three houses are choosing a head. {i} gave your name, and everyone raised a hand at once lest they be named themselves.'},
    o = { { {'Согласиться на год','Agree for a year'}, energy = -14, fame = 8, stress = 4, mood = 6, x = {'Починили крышу, две ссоры и насос.','One roof, two quarrels and a pump were mended.'} },
      { {'Предложить {u}','Propose {i} instead'}, rel = -3, mood = 8, fame = 2, x = {'Руки не опускали. {i} до сих пор припоминает вам это, с печатью в кармане.','Nobody lowered a hand. {i} still reminds you of it, with the seal in {his|her} pocket.'} } } },
  { t = {'Ключ','The key'}, x = {'{i} уезжает на неделю и оставляет вам ключ. Полить фикус, не смотреть в комод. Про комод вы бы и не подумали.','{i} is leaving for a week and gives you the key. Water the ficus, do not look into the chest of drawers. You would never have thought of the chest.'},
    o = { { {'Поливать и не смотреть','Water and not look'}, rel = 10, mood = 7, mark = 'honest', x = {'Фикус вырос. На комоде лежала записка: «Спасибо, что не открыли».','The ficus grew. On the chest lay a note: "Thank you for not opening it."'} },
      { {'Посмотреть','Look'}, luck = 45, ok = { mood = 8, x = {'В комоде был подарок вам, на день рождения. Теперь придётся удивляться.','In the chest was a present for you, for your birthday. Now you will have to look surprised.'} }, no = { rel = -14, fl = { tr = -20 }, mood = -4, x = {'В ящике лежала сложенная бумажка: «Эх». Почерк {j}.','In the drawer lay a folded piece of paper: "Oh dear." In {i}\'s hand.'} } } } },
  { t = {'Псевдоним','The pen name'}, x = {'{i} признаётся: стихи в газете, над которыми смеётся весь город, пишет {он|она}. Никто не знает. Вы вчера смеялись громче всех.','{i} confesses: the verses in the newspaper that the whole town laughs at are {his|hers}. Nobody knows. Yesterday you laughed loudest of all.'},
    o = { { {'Прочесть одно вслух, серьёзно','Read one aloud, seriously'}, rel = 11, mood = 8, x = {'Вслух оно оказалось хорошим. Вы оба молчали до конца чая.','Read aloud, it was good. You were both silent until the tea was finished.'} },
      { {'Предложить рифму получше','Offer a better rhyme'}, rel = 7, skill = 1, mood = 9, x = {'Напечатали. Город смеялся, но уже над вами двоими.','It was printed. The town laughed, but at the two of you now.'} } } },
  { t = {'Свидетель','The witness'}, x = {'{i} составил{|а} завещание и просит вас подписать как свидетеля. Имущества на полстраницы, зато пожеланий на четыре.','{i} has made a will and asks you to sign as a witness. The property takes half a page, the wishes four.'},
    o = { { {'Подписать и не читать','Sign without reading'}, rel = 9, mood = 5, x = {'«Вот поэтому вы», — сказал{|а} {i} и спрятал{|а} бумагу.','"That is why it is you," said {i}, and put the paper away.'} },
      { {'Прочесть и поспорить с пунктом шесть','Read it and dispute item six'}, rel = 7, mood = 10, x = {'Оркестр оставили, слона вычеркнули.','The band stayed, the elephant was struck out.'} } } },
  { t = {'Вдвоём молча','Silence for two'}, x = {'{i} приш{ёл|ла}, сел{|а} и молчит. Чай остыл. На третьей чашке ясно, что говорить и не собирались.','{i} came, sat down and says nothing. The tea is cold. By the third cup it is clear that no talk was intended.'},
    o = { { {'Молчать рядом','Be silent together'}, rel = 11, stress = -12, mood = 6, x = {'Уходя, {i} сказал{|а}: «Хорошо поговорили».','On leaving {i} said: "That was a good talk."'} },
      { {'Спросить, что случилось','Ask what has happened'}, try = { 5, 55 }, ok = { rel = 9, mood = 5, x = {'Случилось многое, но рассказанное вслух заняло четыре минуты.','A great deal had happened, but told aloud it took four minutes.'} }, no = { rel = 3, x = {'«Ничего». Вы налили четвёртую.','"Nothing." You poured the fourth cup.'} } } } },
  { t = {'Лестница','The ladder'}, x = {'{i} возвращает лестницу. Вы её не одалживали. {Он|Она} клянётся, что брал{|а} у вас, и очень благодарит.','{i} is returning a ladder. You never lent one. {He|She} swears it was yours and thanks you warmly.'},
    o = { { {'Принять лестницу','Accept the ladder'}, rel = 6, mood = 7, x = {'Через неделю пришёл хозяин. Вы вернули и ему, тоже с благодарностью.','A week later the owner came. You returned it to him, also with thanks.'} },
      { {'Искать хозяина вместе','Look for the owner together'}, rel = 9, energy = -7, mood = 9, fame = 2, mark = 'honest', x = {'Обошли девять домов. В каждом чего-нибудь не хватало, но не лестницы.','You went round nine houses. Each was missing something, but not a ladder.'} } } },
  { t = {'Котёнок','The kitten'}, x = {'{i} достаёт из-за пазухи котёнка. «Последний. Остальные устроены». Котёнок смотрит так, будто это он выбирает.','{i} takes a kitten from inside {his|her} coat. "The last one. The rest have places." The kitten looks as if it were the one choosing.'},
    o = { { {'Взять','Take it'}, rel = 8, mood = 16, stress = -8, pn = 1, x = {'Он спит на ваших бумагах и только на важных.','It sleeps on your papers, and only on the important ones.'} },
      { {'Устроить у соседей','Find it a home next door'}, rel = 5, mood = 7, fame = 1, x = {'Соседи отказывались до первого мурлыканья.','The neighbours refused until the first purr.'} } } },
  { t = {'Варенье','The jam'}, x = {'{i} прин{ёс|есла} банку варенья без этикетки. «Угадайте из чего». Вы попробовали. Угадать не удалось, забыть тоже.','{i} has brought a jar of jam without a label. "Guess what it is made of." You tried it. You could not guess, nor could you forget.'},
    o = { { {'Сказать, что чудесно','Say it is wonderful'}, rel = 7, stock = 1, mood = 3, x = {'Теперь у вас таких банок двенадцать.','You now have twelve such jars.'} },
      { {'Сказать правду','Tell the truth'}, rel = 3, fl = { tr = 10 }, mood = 6, mark = 'honest', x = {'«Наконец-то, — сказал{|а} {i}. — Это была проверка. И кабачок».','"At last," said {i}. "It was a test. And a marrow."'} } } },
  { t = {'Лишний билет','A spare ticket'}, x = {'У {j} лишний билет на сегодняшний вечер. Что покажут, неизвестно: угол с названием оторван.','{i} has a spare ticket for tonight. Nobody knows what for: the corner with the title is torn off.'},
    o = { { {'Идти','Go'}, rel = 9, energy = -6, mood = 13, x = {'Показывали лекцию о мхах. Вы хохотали так, что вас просили выйти, а потом вернуться.','It was a lecture on mosses. You laughed so much that you were asked to leave, and then to come back.'} },
      { {'Отдать билет тому, кто скучает','Give the ticket to someone lonely'}, rel = 3, mood = 6, mark = 'kind', x = {'Они пришли к вам вдвоём, рассказывать про мхи.','They came to you together, to tell you about mosses.'} } } },
  { t = {'Знакомство','An introduction'}, x = {'«Вам надо познакомиться, — говорит {i}. — Вы одинаково спорите». За {его|её} спиной стоит человек и уже не согласен.','"You two must meet," says {i}. "You argue in the same way." Behind {him|her} stands somebody who already disagrees.'},
    o = { { {'Пожать руку','Shake hands'}, rel = 5, mood = 8, pal = 42, x = {'Спорили до полуночи и разошлись при своих, очень довольные.','You argued until midnight and parted unconvinced and very pleased.'} },
      { {'Согласиться со всем сразу','Agree with everything at once'}, rel = 4, mood = 9, x = {'Человек растерялся и ушёл искать кого-нибудь получше.','The person was at a loss and left to find somebody better.'} } } },
  { t = {'Свежая газета','The morning paper'}, x = {'{i} врывается с газетой: «Вы это читали?» Вы читали. Теперь вам читают вслух, с выражением и с {его|её} поправками.','{i} bursts in with a newspaper: "Have you read this?" You have. Now it is being read to you aloud, with feeling and with {his|her} corrections.'},
    o = { { {'Спорить','Argue'}, try = { 4, 48 }, ok = { rel = 7, mood = 10, x = {'К обеду вы убедили {u}. К ужину {он|она} убедил{|а} вас в обратном.','By lunch you had convinced {i}. By supper {he|she} had convinced you of the opposite.'} }, no = { rel = 2, stress = 3, x = {'Газету порвали пополам. Каждый унёс ту половину, с которой согласен.','The paper was torn in two. Each took the half they agreed with.'} } },
      { {'Перейти к объявлениям','Turn to the small ads'}, rel = 6, mood = 9, x = {'Нашли: «Продам рояль, причина в подвале». Гадали весь вечер.','You found: "Piano for sale, reason in the cellar." You wondered about it all evening.'} } } },
  { t = {'Шляпа','The hat'}, x = {'{i} в новой шляпе. Стоит в дверях и ждёт. Шляпа тоже ждёт. В ней можно было бы сварить суп на четверых.','{i} has a new hat on. {He|She} stands in the doorway and waits. The hat waits too. One could cook soup for four in it.'},
    o = { { {'Похвалить','Praise it'}, rel = 7, mood = 4, x = {'{i} носит её третий год. Это и на вашей совести.','{i} is wearing it for the third year. It is on your conscience too.'} },
      { {'Примерить самому','Try it on yourself'}, rel = 8, mood = 11, x = {'На вас она оказалась ещё хуже, и {i} успокоил{ся|ась}.','It looked even worse on you, and {i} was reassured.'} } } },
  { t = {'Групповой снимок','The group photograph'}, x = {'Фотограф просит не шевелиться. {i} попросил{|а} вас встать рядом: «Чтобы потом было кого показывать». Вам щекочет нос.','The photographer asks you to keep still. {i} asked you to stand next to {him|her}: "So that there is someone to point at later." Your nose is tickling.'},
    o = { { {'Терпеть','Endure it'}, try = { 2, 50 }, ok = { rel = 7, mood = 8, x = {'На снимке все размыты, кроме вас. Вы похожи на памятник терпению.','Everyone in the picture is blurred except you. You look like a monument to patience.'} }, no = { rel = 9, mood = 12, x = {'Вы чихнули. Это лучший снимок в {его|её} жизни.','You sneezed. It is the best picture of {his|her} life.'} } },
      { {'Встать за фотографом','Stand behind the photographer'}, rel = 2, mood = 5, x = {'На снимке {i} смотрит в сторону и смеётся. Смотрит на вас.','In the picture {i} is looking aside and laughing. Looking at you.'} } } },
  { t = {'Слух про вас','A rumour about you'}, x = {'«Я по дружбе, — шепчет {i}. — О вас говорят, что вы тайно учитесь играть на трубе». Вы не учитесь. Но звучит заманчиво.','"I tell you as a friend," whispers {i}. "They say you are secretly learning the trumpet." You are not. But it sounds tempting.'},
    o = { { {'Опровергнуть','Deny it'}, rel = 4, mood = 3, x = {'Теперь говорят, что скрываете. Труба выросла до оркестра.','Now they say you are hiding it. The trumpet has grown into a band.'} },
      { {'Подтвердить','Confirm it'}, rel = 6, fame = 3, mood = 11, x = {'Соседи хвалят ваши успехи. Сказали, что стало гораздо тише.','The neighbours praise your progress. They say it has become much quieter.'} } } },
  { t = {'Арбуз','The watermelon'}, x = {'{i} катит по улице арбуз и просит помочь: нести тяжело, бросить жалко, один {он|она} его не осилит в обоих смыслах.','{i} is rolling a watermelon down the street and asks for help: too heavy to carry, a pity to leave, and more than one person can manage in either sense.'},
    o = { { {'Катить вместе','Roll it together'}, rel = 9, energy = -6, food = 15, mood = 10, x = {'Докатили. Косточки до сих пор находят во всей округе.','You got it home. Seeds are still being found all over the district.'} },
      { {'Съесть на месте','Eat it on the spot'}, rel = 8, food = 20, mood = 12, x = {'Сели на бордюр. Помогли ещё шестеро.','You sat down on the kerb. Six more people helped.'} } } },
  { t = {'Остановились часы','The clock has stopped'}, x = {'У {j} остановились часы, и {он|она} приш{ёл|ла} спросить время. Потом ещё раз, через час. Кажется, дело не в часах.','{i}\'s clock has stopped, and {he|she} came to ask the time. Then again, an hour later. It does not seem to be about the clock.'},
    o = { { {'Оставить на ужин','Ask {him|her} to stay for supper'}, rel = 10, mood = 8, stress = -4, x = {'Время за ужином не спрашивали.','Nobody asked the time at supper.'} },
      { {'Починить часы','Mend the clock'}, energy = -5, try = { 3, 48 }, ok = { rel = 7, skill = 1, mood = 6, x = {'Часы пошли. {i} приходит теперь ровно в шесть.','The clock is going. {i} now comes at six sharp.'} }, no = { rel = 5, mood = 5, x = {'Лишних деталей осталось три. Часы пошли назад, {i} довол{ен|ьна}: молодеет.','Three parts were left over. The clock runs backwards, and {i} is pleased to be getting younger.'} } } } },
  { t = {'Рано утром','Early in the morning'}, x = {'Шесть утра. {i} бросает в ваше окно камешки: «Там туман! Спускайтесь, пока не кончился!»','Six in the morning. {i} is throwing pebbles at your window: "There is a fog! Come down before it runs out!"'},
    o = { { {'Спуститься','Go down'}, rel = 11, energy = -5, mood = 14, stress = -8, x = {'Город исчез, остались вы двое и чей-то петух.','The town had vanished; there were the two of you and somebody\'s rooster.'} },
      { {'Помахать и лечь','Wave and go back to bed'}, rel = 2, energy = 6, mood = 3, x = {'Туман рассказали вам за обедом. Вышло коротко: «Белый».','The fog was described to you over lunch. Briefly: "White."'} } } },
  { t = {'До конечной','To the end of the line'}, x = {'{i} предлагает сесть в первый попавшийся поезд и сойти там, где понравится. «Вернёмся к ночи. Или нет».','{i} suggests taking the first train that comes and getting off wherever you like. "We shall be back by night. Or not."'},
    o = { { {'Поехать · $4','Go · $4'}, pn = 4, rel = 9, energy = -12, mood = 18, stress = -12, x = {'Сошли на станции, у которой не было названия. Вернулись к ночи. Почти.','You got off at a station with no name. You were back by night. Almost.'} },
      { {'Проводить до вокзала','See {him|her} to the station'}, rel = 3, mood = 6, x = {'{i} прислал{|а} открытку в тот же день. На ней был нарисован стул.','{i} sent a postcard the same day. It had a chair drawn on it.'} } } },
  { t = {'Без повода','For no reason'}, x = {'{i} прин{ёс|есла} подарок. Не праздник, не дата. «Увидел{|а} и подумал{|а}: ваше». Это медный чайник с вмятиной.','{i} has brought a present. Not a holiday, not a date. "I saw it and thought: it is yours." It is a copper kettle with a dent.'},
    o = { { {'Сразу поставить на огонь','Put it on the fire at once'}, rel = 8, mood = 14, x = {'Свистит он фальшиво. Вы бы ни за что его не поменяли.','It whistles out of tune. You would not change it for the world.'} },
      { {'Спросить про вмятину','Ask about the dent'}, rel = 9, mood = 12, x = {'История вмятины заняла вечер. Чайник слушал тоже.','The story of the dent took all evening. The kettle listened too.'} } } },
  { t = {'Сказано прямо','Said plainly'}, x = {'«Вы изменились, — говорит {i}. — Раньше вы опаздывали и смеялись. Теперь приходите вовремя». Чай остывает. Это сказано по дружбе, оттого и слышно.','"You have changed," says {i}. "You used to be late and laugh. Now you come on time." The tea is cooling. It was said in friendship, and so it was heard.'},
    o = { { {'Подумать об этом','Think about it'}, rel = 7, stress = -10, mood = 4, x = {'На следующую встречу вы опоздали на час. Вас ждали с цветами.','You were an hour late for the next meeting. They were waiting with flowers.'} },
      { {'Обидеться','Take offence'}, rel = -6, stress = 4, x = {'Обижались два дня. На третий пришли вовремя мириться.','You sulked for two days. On the third you came to make it up, on time.'} } } },
  { t = {'Костёр','The bonfire'}, x = {'{i} жжёт за городом старые бумаги и зовёт вас: «Одному скучно, а вдвоём уже праздник». Искры летят выше, чем вы помнили.','{i} is burning old papers outside the town and calls you: "Alone it is dull, with two it is a feast." The sparks fly higher than you remembered.'},
    o = { { {'Принести и свои бумаги','Bring papers of your own'}, rel = 9, stress = -16, mood = 9, x = {'Горели счета, черновики и одно письмо, которое вы так и не отправили.','Bills burned, and drafts, and one letter you had never sent.'} },
      { {'Печь картошку','Bake potatoes'}, rel = 9, food = 12, mood = 13, x = {'Картошка вышла чёрная снаружи и лучшая на свете внутри.','The potatoes were black outside and the best in the world inside.'} } } },
  { t = {'Пальто на продажу','A coat for sale'}, x = {'{i} без работы и предлагает вам купить пальто. То самое, в котором приш{ёл|ла}. К вечеру обещают холод.','{i} is out of work and offers to sell you a coat. The very one {he|she} came in. The evening promises to be cold.'},
    o = { { {'Дать денег, а пальто не брать · $8','Give the money, leave the coat · $8'}, pn = 8, rel = 12, mood = 9, mem = 'help', mark = 'generous', x = {'Пальто ушло обратно через площадь. Походка была уже другая.','The coat left with {i}, back across the square. The walk was different already.'} },
      { {'Пойти вместе спрашивать работу','Go round asking for work together'}, energy = -10, try = { 5, 45 }, ok = { rel = 14, work = true, mood = 12, mem = 'assisted', x = {'На шестой двери сказали: «Завтра в семь». Вы переглянулись, как заговорщики.','At the sixth door they said: "Tomorrow at seven." You exchanged looks like conspirators.'} }, no = { rel = 9, x = {'Одиннадцать дверей. Зато теперь {i} знает, куда не надо идти.','Eleven doors. But now {i} knows where not to go.'} } },
      { {'Сказать, что размер не ваш','Say it is not your size'}, rel = -7, mood = -3, x = {'{i} кивнул{|а} и застегнул{ся|ась} на все пуговицы.','{i} nodded and did up every button.'} } } },
  { t = {'Мастерская на кухне','A workshop in the kitchen'}, x = {'{i} без места, но не без дела: чинит на кухне зонты. Просит взять один под честное слово и рассказать, если понравится.','{i} has no post but is not idle: mends umbrellas in the kitchen. Asks you to take one on trust and spread the word if you like it.'},
    o = { { {'Взять и рассказать всем','Take it and tell everyone'}, rel = 11, work = true, mood = 8, fame = 2, mem = 'assisted', x = {'Через месяц у {j} была вывеска, потом настоящее место.','In a month {i} had a sign, and then a proper post.'} },
      { {'Заказать сразу три · $5','Order three at once · $5'}, pn = 5, rel = 9, mood = 7, x = {'Дождя не было до осени. Зонты стоят в углу, как трое гостей.','There was no rain till autumn. The umbrellas stand in the corner like three guests.'} } } },
  { t = {'Воспоминания','Memoirs'}, x = {'{i} пишет воспоминания и дошёл до вас. «Как вас описать? Высоким или честным?» Пишет чернилами, исправить будет нельзя.','{i} is writing memoirs and has got as far as you. "How shall I describe you? Tall or honest?" It is in ink; there will be no correcting.'},
    o = { { {'Честным','Honest'}, rel = 8, mood = 9, mark = 'modest', x = {'Написано: «Честный. Рост средний». Точнее о вас не писал никто.','It says: "Honest. Of middling height." Nobody has ever described you better.'} },
      { {'Высоким','Tall'}, rel = 6, mood = 12, x = {'Теперь вас узнают не все, зато с уважением.','Not everyone recognises you now, but those who do are respectful.'} } } },
  { t = {'Сад','The orchard'}, x = {'{i} сажает яблоню. «Яблоки будут лет через десять». Помолчал{|а}. «Подержите, я присыплю».','{i} is planting an apple tree. "There will be apples in ten years or so." A pause. "Hold it, I will fill in the earth."'},
    o = { { {'Держать ровно','Hold it straight'}, rel = 11, energy = -4, mood = 12, stress = -6, x = {'Яблоня принялась. {i} ходит к ней по вечерам и рассказывает новости.','The tree took. {i} goes to it in the evenings and tells it the news.'} },
      { {'Посадить рядом вторую · $2','Plant another beside it · $2'}, pn = 2, rel = 13, energy = -7, mood = 14, x = {'Вторую назвали вашим именем. Она растёт быстрее, и {i} сердится.','The second one was named after you. It grows faster, and {i} is cross.'} } } },
  { t = {'Чтение вслух','Reading aloud'}, x = {'Глаза у {j} устали раньше, чем {он|она}. Книга открыта на странице сто двенадцать, и очень хочется знать, кто убил садовника.','{i}\'s eyes have grown tired sooner than {he|she} has. The book lies open at page one hundred and twelve, and one badly wants to know who killed the gardener.'},
    o = { { {'Дочитать до конца','Read to the end'}, rel = 12, energy = -7, mood = 9, mark = 'kind', x = {'Садовник был жив. Обоим стало легче.','The gardener was alive. You were both relieved.'} },
      { {'Придумать конец самому','Make up the ending'}, rel = 9, mood = 12, x = {'У вас виноват почтальон. {i} знал{|а} и так, но вашу версию рассказывает всем.','In yours the postman did it. {i} knew better but tells everyone your version.'} } } },
  { t = {'Проводы стула','Farewell to a chair'}, x = {'{i} переезжает в комнату поменьше и раздаёт мебель. Вам досталось кресло, в котором {он|она} тридцать лет слушал{|а} дождь.','{i} is moving to a smaller room and giving furniture away. You are given the armchair in which {he|she} listened to the rain for thirty years.'},
    o = { { {'Взять и звать {u} сидеть в нём','Take it and ask {i} over to sit in it'}, rel = 12, mood = 11, stress = -6, x = {'По дождливым дням кресло занято. Вы садитесь рядом.','On rainy days the chair is taken. You sit beside it.'} },
      { {'Помочь с переездом','Help with the move'}, rel = 9, energy = -12, mood = 7, x = {'Кресло в новую комнату тоже влезло, если не закрывать дверь.','The chair fitted into the new room after all, if one does not shut the door.'} } } },
  { t = {'Как жить','How to live'}, x = {'{i} спрашивает, как жить. Прямо так, между хлебом и чаем. Ждёт ответа и держит карандаш.','{i} asks how one should live. Just like that, between the bread and the tea. {He|She} is waiting for the answer with a pencil.'},
    o = { { {'«Не спешите»','"Do not hurry"'}, rel = 7, mood = 7, x = {'Записал{|а}. Сразу же опоздал{|а} на поезд.','It was written down. The train was missed at once.'} },
      { {'«Не знаю»','"I do not know"'}, rel = 9, mood = 9, mark = 'honest', x = {'{i} закрыл{|а} тетрадь с облегчением: «Значит, и вы».','{i} closed the notebook with relief: "So you neither."'} },
      { {'«Носите шарф»','"Wear a scarf"'}, rel = 8, health = 1, mood = 8, x = {'Это единственный совет, который {i} выполняет до сих пор.','It is the only advice {i} still follows.'} } } },
  { t = {'Свидание','The date'}, x = {'У {j} сегодня свидание, а ботинки просят каши. Просит ваши, до полуночи. Размер почти ваш, если не думать об этом.','{i} has a date tonight, and the boots are gaping. Asks for yours until midnight. The size is nearly right if one does not think about it.'},
    o = { { {'Отдать лучшую пару','Give the best pair'}, rel = 11, mood = 11, x = {'Ботинки вернулись к утру, счастливые и без каблука.','The boots came back by morning, happy and missing a heel.'} },
      { {'Дать денег на новые · $4','Give money for new ones · $4'}, pn = 4, rel = 9, mood = 8, mem = 'help', mark = 'generous', x = {'Купил{|а} цветы. Ботинки, сказал{|а}, никто и не заметил.','{He|She} bought flowers. Nobody, it was said, noticed the boots.'} } } },
  { t = {'Чемодан','The suitcase'}, x = {'{i} уезжает искать счастья и приш{ёл|ла} проститься. Чемодан перевязан верёвкой, в глазах уже вокзал.','{i} is leaving to seek {his|her} fortune and has come to say goodbye. The suitcase is tied with string, and the station is already in {his|her} eyes.'},
    o = { { {'Дать адрес и обещать отвечать','Give your address and promise to reply'}, rel = 10, mood = 7, x = {'Первое письмо пришло раньше, чем вы вернулись с вокзала. Опустил{|а} на перроне.','The first letter arrived before you were back from the station. It had been posted on the platform.'} },
      { {'Отговорить','Talk {him|her} out of it'}, try = { 5, 35 }, ok = { rel = 6, mood = 4, x = {'Чемодан развязали. Верёвку {i} хранит на всякий случай.','The suitcase was untied. {i} keeps the string just in case.'} }, no = { rel = 3, mood = 6, x = {'«Вы бы сами поехали», — сказал{|а} {i}. Вы помогли донести.','"You would have gone yourself," said {i}. You helped carry the suitcase.'} } } } },
  { t = {'Письмо с дороги','A letter from afar'}, x = {'Пришло письмо из города {c}. {i} пишет, что там всё другое: хлеб, трамваи, тишина. «Не хватает только вас. И хлеба».','A letter has come from {c}. {i} writes that everything is different there: the bread, the trams, the silence. "Only you are missing. And the bread."'},
    o = { { {'Послать буханку · $1','Send a loaf · $1'}, pn = 1, rel = 11, mood = 10, x = {'Дошла через неделю, каменная. {i} держит её на полке, как портрет.','It arrived in a week, hard as stone. {i} keeps it on a shelf like a portrait.'} },
      { {'Ответить длинно','Write a long reply'}, rel = 9, energy = -3, mood = 7, x = {'Вы описали одну свою улицу. Вышло девять страниц.','You described only your own street. It came to nine pages.'} } } },
  { t = {'Посылка','The parcel'}, x = {'Из города {c} посылка от {j}: сапоги, луковица тюльпана и ложка. Письма нет. Вы полдня ищете в этом смысл.','A parcel from {i} in {c}: boots, a tulip bulb and a spoon. No letter. You spend half a day looking for the meaning.'},
    o = { { {'Посадить луковицу','Plant the bulb'}, rel = 7, mood = 13, x = {'Весной взошло. Жёлтый. Вот это, видимо, и было письмо.','It came up in spring. Yellow. That, evidently, was the letter.'} },
      { {'Послать в ответ шляпу и подкову','Send a hat and a horseshoe in reply'}, pn = 2, rel = 10, mood = 12, x = {'{i} ответил{|а}: «Соглас{ен|на} полностью».','{i} replied: "I agree entirely."'} } } },
  { t = {'Пустая открытка','The blank postcard'}, x = {'Открытка из города {c}. Ваш адрес, подпись «{i}» и ни слова между ними. Видно, что карандаш несколько раз касался бумаги.','A postcard from {c}. Your address, the signature "{i}", and not a word between. One can see that the pencil touched the paper several times.'},
    o = { { {'Написать: «Я понял»','Write back: "I understand"'}, pn = 1, rel = 12, mood = 8, stress = -4, x = {'Ответ пришёл сразу, шесть страниц.','The answer came at once, six pages of it.'} },
      { {'Послать такую же','Send one just like it'}, pn = 1, rel = 9, mood = 10, x = {'Переписка идёт третий год. Почтальон следит с волнением.','The correspondence is in its third year. The postman follows it anxiously.'} } } },
  { t = {'Возвращение','Coming back'}, x = {'{i} пишет из города {c}: «Хватит. Возвращаюсь. Встретьте меня, если помните, как я выгляжу».','{i} writes from {c}: "Enough. I am coming back. Meet me, if you remember what I look like."'},
    o = { { {'Встретить на вокзале','Meet {him|her} at the station'}, move = true, rel = 14, energy = -4, mood = 14, x = {'Узнали сразу, по походке. Чемодан был тот же, верёвка новая.','You knew the walk at once. The suitcase was the same, the string was new.'} },
      { {'Написать, что здесь тоже не рай','Write that it is no paradise here either'}, rel = 2, mood = 3, x = {'{i} остал{ся|ась}. В письмах стало больше точек.','{i} stayed there. The letters now have more full stops in them.'} } } },
  { t = {'Вырезка','The cutting'}, x = {'В конверте из города {c} вырезка из газеты: человек с вашей фамилией выиграл в лотерею. Рукой {j} приписано: «Не вы?»','In an envelope from {c} there is a newspaper cutting: somebody with your surname has won the lottery. In {i}\'s hand: "Not you?"'},
    o = { { {'Ответить: «Увы»','Reply: "Alas"'}, rel = 7, mood = 6, x = {'{i} прислал{|а} доллар, для утешения.','{i} sent a dollar by way of consolation.'} },
      { {'Ответить: «Пока нет»','Reply: "Not yet"'}, rel = 9, mood = 10, x = {'С тех пор вам каждый год присылают билет. Ни один не выиграл, но ждать приятно.','Since then you are sent a ticket every year. None has won, but the waiting is pleasant.'} } } },
  { t = {'Обед поровну','Lunch in halves'}, x = {'{i} разворачивает на работе обед и молча двигает половину к вам. Ваш сегодня съела собака, это знает уже весь цех, контора и собака.','At work {i} unwraps lunch and silently pushes half towards you. Yours was eaten by a dog today; everyone knows it, including the dog.'},
    o = { { {'Взять','Take it'}, rel = 9, food = 14, mood = 8, x = {'Назавтра вы принесли на двоих. Собака пришла тоже.','The next day you brought enough for two. The dog came as well.'} },
      { {'Предложить собаке суд','Propose to try the dog'}, rel = 8, mood = 12, x = {'Суд состоялся в перерыв. Собаку оправдали, прокурора покусали.','The trial was held at lunch. The dog was acquitted, the prosecutor bitten.'} } } },
  { t = {'Прикрыли','Covered for'}, x = {'Вы проспали. На вашем месте уже сидит {i}, в вашей фуражке, и отзывается на вашу фамилию.','You overslept. {i} is already sitting in your place, in your cap, answering to your surname.'},
    o = { { {'Тихо поменяться','Change places quietly'}, rel = 10, stress = -5, mood = 8, x = {'Начальник сказал, что сегодня вы работали лучше обычного.','The boss said you had worked better than usual today.'} },
      { {'Признаться начальнику','Own up to the boss'}, rel = 3, fame = 2, stress = 3, mark = 'honest', x = {'Простили обоих. Фуражку {i} отдавать не хотел{|а}.','You were both forgiven. {i} was unwilling to give back the cap.'} } } },
  { t = {'Тайный чай','The secret tea'}, x = {'{i} показывает вам место за котлом, где всегда тепло и куда никогда не заходит начальство. Там уже стоят два ящика. Один, выходит, ваш.','{i} shows you a spot behind the boiler where it is always warm and the bosses never go. Two crates stand there already. One of them, it seems, is yours.'},
    o = { { {'Сесть','Sit down'}, rel = 10, energy = 6, mood = 10, stress = -6, x = {'Через месяц за котлом нашёлся третий ящик. На нём сидел начальник.','A month later there was a third crate behind the boiler. The boss was sitting on it.'} },
      { {'Принести занавеску и чайник · $2','Bring a curtain and a kettle · $2'}, pn = 2, rel = 12, mood = 13, x = {'Теперь это лучшее место во всём городе. Туда записываются.','It is now the best place in town. There is a waiting list.'} } } },
  -- what a town remembers
  { t = {'Тот самый угол','That very corner'}, x = {'Мальчишки играют в {y} год. Один из них вы. Он не боится, у него на шее ваш шарф из мешковины. Второй изображает опасность и проигрывает нарочно.','Boys are playing at {y}. One of them is you. He is not afraid; around his neck is your scarf made of sacking. Another plays the danger and loses on purpose.'},
    o = { { {'Поправить, как было','Correct them on how it was'}, mood = 10, fame = 2, x = {'Как было, им не понравилось. Играют дальше по-своему, и правильно делают.','They did not like how it was. They went on playing it their way, and quite right too.'} },
      { {'Отдать свой настоящий шарф','Give them your real scarf'}, mood = 14, fame = 4, mark = 'kind', x = {'Теперь вами хотят быть все по очереди.','Now they all want to be you, in turn.'} } } },
  { t = {'Рассказ растёт','The tale has grown'}, x = {'Незнакомый человек в [1950:трактир|бар]е рассказывает, как вы в {y} году проявили храбрость. В его рассказе вас уже трое, а опасность размером с церковь.','A stranger in the [1950:tavern|bar] is telling how brave you were in {y}. In his version there are three of you, and the danger is the size of a church.'},
    o = { { {'Дослушать до конца','Hear it to the end'}, mood = 12, x = {'В конце вы погибли. Рассказчик снял шапку, вы тоже.','At the end you were killed. The storyteller took off his hat, and so did you.'} },
      { {'Сказать, что это были вы','Say that it was you'}, try = { 5, 45 }, ok = { fame = 6, mood = 10, x = {'Наливали до закрытия.','They stood you drinks until closing time.'} }, no = { mood = 7, x = {'«Не похожи», — сказал рассказчик. — «Тот был выше».','"You do not look like him," said the storyteller. "That one was taller."'} } } } },
  { t = {'Просят ещё раз','Once more, please'}, x = {'К вам прибежали: на крыше кошка, под крышей толпа. «Вы же тот, из {y} года!» Кошка сидит спокойно. Волнуется только толпа.','People came running: there is a cat on the roof and a crowd below. "You are the one from {y}!" The cat sits calmly. Only the crowd is worried.'},
    o = { { {'Лезть','Climb'}, energy = -12, try = { 2, 48 }, ok = { fame = 7, mood = 12, mark = 'brave', x = {'Сняли. Кошка пошла обратно другим путём.','You got it down. The cat went back up another way.'} }, no = { health = -5, fame = 3, mood = 5, x = {'Теперь снимали вас. Кошка помогала.','Now it was you who had to be got down. The cat helped.'} } },
      { {'Поставить внизу блюдце молока','Put a saucer of milk below'}, mood = 9, fame = 3, x = {'Кошка спустилась сама. Толпа разошлась разочарованная.','The cat came down by itself. The crowd left disappointed.'} } } },
  { t = {'Чашка у дверей','The cup by the door'}, x = {'В булочной стоит жестяная чашка с надписью «Как тогда». Туда кладут мелочь для тех, кому не хватает. Продавец говорит, что это пошло от вас, с {y} года.','In the bakery stands a tin cup marked "As then." People drop change in it for those who are short. The shopkeeper says that it began with you, in {y}.'},
    o = { { {'Положить и сегодня · $2','Put something in today too · $2'}, pn = 2, mood = 13, fame = 3, mark = 'generous', x = {'Чашка звякнула. Кто-то за спиной не стал брать хлеб в долг.','The cup clinked. Behind you somebody did not have to buy bread on credit.'} },
      { {'Сделать вид, что ни при чём','Pretend it had nothing to do with you'}, mood = 10, mark = 'modest', x = {'Продавец подмигнул и завернул вам лишнюю булку.','The shopkeeper winked and wrapped an extra bun for you.'} } } },
  { t = {'Список','The list'}, x = {'В городе составили список людей, к которым можно пойти, если совсем плохо. Вы в нём третьи. Первые двое, говорят, уже переехали.','The town has drawn up a list of people one can turn to when things are really bad. You are third. The first two, they say, have moved away.'},
    o = { { {'Остаться в списке · $5','Stay on the list · $5'}, pn = 5, fame = 8, mood = 9, mark = 'generous', x = {'Пришли двое. Второй пришёл вернуть.','Two people came. The second came to pay it back.'} },
      { {'Попросить дописать ещё фамилий','Ask for more names to be added'}, fame = 4, mood = 8, x = {'К вечеру список был на двух листах. Каждый думал, что он один такой.','By evening the list ran to two sheets. Everyone had thought they were the only one.'} } } },
  { t = {'Лавка с табличкой','The bench with a plate'}, x = {'На скамейке появилась табличка: «Здесь в {y} году поступили по-доброму». Имени нет. Прохожие спорят, кто это был. Вы сидите прямо на ней.','A plate has appeared on a bench: "Here in {y} somebody was kind." There is no name. Passers-by argue who it was. You are sitting right on it.'},
    o = { { {'Молчать и сидеть','Sit and say nothing'}, mood = 14, stress = -8, mark = 'modest', x = {'Решили, что это был доктор. Доктор тоже промолчал.','They decided it was the doctor. The doctor said nothing either.'} },
      { {'Назваться','Say who you are'}, fame = 6, mood = 8, x = {'Вас попросили подвинуться и дать посидеть.','They asked you to move over and let them sit.'} } } },
  { t = {'Сдача добром','Change in kind'}, x = {'У вас развязался мешок посреди площади, и картошка покатилась. Собирали всем рынком. «Это за {y} год», — сказала женщина, которую вы не помните.','Your sack came undone in the middle of the square and the potatoes rolled off. The whole market gathered them. "That is for {y}," said a woman you do not remember.'},
    o = { { {'Раздать картошку','Hand the potatoes out'}, mood = 12, fame = 5, mark = 'generous', x = {'Мешок домой вы несли пустой и очень лёгкий.','You carried the sack home empty and very light.'} },
      { {'Спросить, что было в {y} году','Ask what happened in {y}'}, mood = 10, x = {'Она рассказала. Для вас это была минута, для неё весь год.','She told you. For you it had been a minute, for her the whole year.'} } } },
  { t = {'Вас ставят в пример','Held up as an example'}, x = {'Мать на улице говорит ребёнку: «Вот будь как этот человек». Ребёнок оглядел вас с ног до головы и спросил, обязательно ли с такими ушами.','A mother in the street tells her child: "Be like this person." The child looks you over from head to foot and asks whether the ears are compulsory.'},
    o = { { {'Показать, как ими шевелить','Show how to wiggle them'}, mood = 15, fame = 2, x = {'Теперь ребёнок согласен.','Now the child agrees.'} },
      { {'Ответить: «Уши по желанию»','Answer: "The ears are optional"'}, mood = 11, fame = 2, x = {'Договорились начать с доброты.','It was agreed to begin with kindness.'} } } },
  { t = {'Мера','The measure'}, x = {'На базаре продавцы проверяют весы по вам. «Он в {y} году не взял чужого, — объясняют покупателю. — Значит, фунт тут честный». Вы стоите рядом с гирей.','In the market the sellers check their scales by you. "Took nothing that wasn\'t his own to take, in {y}," they tell a buyer. "So the pound here is honest." You are standing next to the weight.'},
    o = { { {'Проверить весы по-настоящему','Really check the scales'}, fame = 6, mood = 6, energy = -5, mark = 'honest', x = {'Трое закрылись на обед до четверга.','Three of them closed for lunch until Thursday.'} },
      { {'Постоять для солидности','Stand there for the look of it'}, mood = 10, stock = 1, x = {'Вам завернули сыра за работу гирей.','They wrapped up some cheese for your work as a weight.'} } } },
  { t = {'Чужие деньги','Other people\'s money'}, x = {'Два соседа поспорили на деньги и принесли их вам: держите, пока не выяснится. Выбрали вас из-за {y} года. Спорят о том, есть ли жизнь на Луне.','Two neighbours have made a bet and brought the money to you to hold until it is settled. They chose you because of {y}. The bet is whether there is life on the Moon.'},
    o = { { {'Держать, сколько понадобится','Hold it for as long as it takes'}, fame = 5, mood = 10, mark = 'honest', x = {'Конверт лежит. Соседи заходят его проведать и подружились.','The envelope is still there. The neighbours drop in to visit it and have become friends.'} },
      { {'Предложить пропить поровну','Suggest drinking it, half each'}, mood = 12, fame = 2, x = {'Луну в тот вечер было отлично видно. Жизни не заметили.','The Moon was perfectly clear that evening. No life was observed.'} } } },
  { t = {'Кошелёк ждёт','The purse is waiting'}, x = {'На мосту лежит кошелёк. Вокруг стоят люди и никого не подпускают. «Мы ждали вас. Помните {y} год? Вы знаете, что делать».','A purse lies on the bridge. People stand around it and let nobody near. "We were waiting for you. Remember {y}? You know what to do."'},
    o = { { {'Найти хозяина','Find the owner'}, energy = -8, fame = 7, mood = 9, mark = 'honest', x = {'Хозяин стоял третьим в круге и стеснялся сказать.','The owner was the third in the circle and had been too shy to say.'} },
      { {'Научить их самих','Teach them to do it'}, fame = 5, mood = 8, skill = 1, x = {'Нашли хозяина за час и очень собой гордились.','They found the owner within the hour and were very proud of themselves.'} } } },
  { t = {'Тише при вас','Quieter when you are near'}, x = {'Вы вошли, и разговор кончился. Кто-то допил стоя. {y} год здесь помнят не по газете, а по голосу.','You walked in, and the talk stopped. Somebody finished a drink standing. They remember {y} here, and not from the newspaper but from your voice.'},
    o = { { {'Сказать, что жалеете','Say that you regret it'}, try = { 5, 40 }, ok = { fame = 7, mood = 6, stress = -8, soft = true, x = {'Молчали долго. Потом старик подвинул вам стул ногой. Это было много.','There was a long silence. Then an old man pushed a chair towards you with his foot. That was a great deal.'} }, no = { mood = -5, x = {'«Запишем», — сказал кто-то. Разговор так и не начался.','"We shall make a note of it," someone said. The talk did not resume.'} } },
      { {'Сесть и заказать, как обычно','Sit down and order as usual'}, fame = -3, mood = -2, x = {'Подали быстро. Слишком быстро.','You were served quickly. Too quickly.'} } } },
  { t = {'Чей это ребёнок','Whose child is this'}, x = {'Девушка на рынке смотрит на вас в упор. «В {y} году вы так обошлись с моим отцом, что он до сих пор ходит другой дорогой». И ждёт.','A girl in the market is looking straight at you. "In {y} you treated my father so that he still walks by another road." And she waits.'},
    o = { { {'Пойти к отцу','Go and see the father'}, energy = -6, stress = 5, fame = 5, mood = 4, soft = true, mark = 'kind', x = {'Он долго не открывал. Потом показал вам ту дорогу. Она длиннее, но с видом на реку.','He was slow to open the door. Then he showed you that road. It is longer, but there is a view of the river.'} },
      { {'Дать ей денег · $10','Give her money · $10'}, pn = 10, mood = -4, x = {'Она купила отцу ботинки. Дорогу он не сменил.','She bought her father boots. He did not change his road.'} },
      { {'Отвернуться','Turn away'}, fame = -5, mark = 'cruel', x = {'Рынок отвернулся тоже, весь, вместе с весами.','The market turned away too, all of it, scales included.'} } } },
  { t = {'Прозвище','The nickname'}, x = {'Оказалось, у вас в этом городе есть прозвище. Из {y} года. Вам его сказали, извинившись. Оно короткое и, к сожалению, меткое.','It turns out that you have a nickname in this town. It dates from {y}. They told you, with apologies. It is short and, unfortunately, apt.'},
    o = { { {'Отзываться на него','Answer to it'}, mood = 7, fame = 4, soft = true, mark = 'brave', x = {'Через месяц оно звучало ласково, через год его забыли.','In a month it sounded affectionate, in a year it was forgotten.'} },
      { {'Требовать, чтобы перестали','Demand that they stop'}, mood = -4, fame = -2, x = {'Перестали. Теперь просто улыбаются.','They stopped. Now they just smile.'} } } },
  { t = {'Второй раз','The second time'}, x = {'Опять крик, опять улица пустая, и опять ближе всех вы. Как в {y} году. Даже фонарь тот же.','Again a cry, again an empty street, and again you are the nearest. As in {y}. Even the lamp is the same.'},
    o = { { {'Бежать туда','Run towards it'}, energy = -12, try = { 2, 50 }, ok = { fame = 9, mood = 16, soft = true, mark = 'brave', x = {'Человек тонул в канаве, глубиной по колено. Но он-то этого не знал. И вы не знали.','A man was drowning in a knee-deep ditch. But he did not know that. Nor did you.'} }, no = { health = -6, fame = 7, mood = 12, soft = true, mark = 'brave', x = {'Вам досталось тоже. Зато {y} год кончился.','You got your share too. But {y} is over at last.'} } },
      { {'Позвать на помощь громко','Call loudly for help'}, fame = 3, mood = 5, x = {'Прибежали восемь человек. Кто-то должен был крикнуть.','Eight people came running. Somebody had to shout.'} } } },
  { t = {'В долг не дают','No credit'}, x = {'Лавочник просит вас платить вперёд. За его спиной листок: «{y} год» и ваша фамилия, подчёркнутая дважды. Чернила обводили недавно.','The shopkeeper asks you to pay in advance. Behind him is a slip of paper: "{y}" and your surname, underlined twice. The ink has been gone over recently.'},
    o = { { {'Заплатить вперёд за месяц · $6','Pay a month in advance · $6'}, pn = 6, fame = 6, stock = 2, soft = true, mood = 5, x = {'Листок сняли. Гвоздь на всякий случай оставили.','The slip was taken down. The nail was left just in case.'} },
      { {'Пойти в другую лавку','Go to another shop'}, energy = -5, mood = -2, x = {'Там висел такой же листок, другим почерком.','There hung the same slip, in another hand.'} } } },
  { t = {'Проверка','The test'}, x = {'Вам дали сдачи на доллар больше и смотрят. Вся лавка смотрит. Кажется, это из-за {y} года, и кажется, на вас поставили.','You were given a dollar too much in change, and they are watching. The whole shop is watching. It seems to be about {y}, and it seems that bets have been laid.'},
    o = { { {'Вернуть','Give it back'}, fame = 6, mood = 9, soft = true, mark = 'honest', x = {'Кто-то в углу крякнул и достал кошелёк: проспорил.','Somebody in the corner grunted and took out a purse: a bet was lost.'} },
      { {'Оставить себе','Keep it'}, g = { 1, 1 }, fame = -5, mark = 'greedy', x = {'Кто-то в углу обрадовался. Недорого же вы ему обошлись.','Somebody in the corner was delighted. You came to him cheap.'} } } },
  { t = {'Участковый в отставке','The retired constable'}, x = {'Старик на скамейке кивает вам: «{y} год. Это я вас вёл». Он постарел. Наручники он носит теперь вместо брелока.','An old man on a bench nods to you: "{y}. I was the one who took you in." He has aged. He now wears the handcuffs as a keyring.'},
    o = { { {'Сесть рядом','Sit down beside him'}, mood = 9, stress = -8, soft = true, pal = 42, x = {'Он помнил про то дело больше вас и всё время переживал, хорошо ли вас кормили.','He remembered more of the case than you did, and had worried all along whether you had been fed well.'} },
      { {'Спросить, не тянет ли его обратно','Ask if he misses it'}, mood = 8, x = {'«Тянет, — сказал он. — А вас?» Помолчали оба.','"I do," he said. "Do you?" You were both silent.'} } } },
  { t = {'Пропала ложка','A missing spoon'}, x = {'В гостях пропала серебряная ложка. Никто ничего не сказал. Просто {y} год вошёл и сел за стол вместе с вами.','A silver spoon has gone missing at a party. Nobody said a word. {y} simply came in and sat down at the table with you.'},
    o = { { {'Вывернуть карманы первым','Be the first to turn out your pockets'}, fame = 5, mood = 5, soft = true, mark = 'honest', x = {'За вами вывернули все. Ложка была у хозяйки в причёске.','Everyone followed. The spoon was in the hostess\'s hair.'} },
      { {'Уйти','Leave'}, mood = -6, fame = -3, x = {'Ложку нашли через день. Извиняться пришли через год.','The spoon was found a day later. They came to apologise a year later.'} },
      { {'Искать вместе со всеми','Search with the rest'}, try = { 4, 45 }, ok = { fame = 7, mood = 10, soft = true, x = {'Нашли вы, в супнице. «Опыт», — сказал кто-то с уважением.','You found it, in the tureen. "Experience," said someone with respect.'} }, no = { mood = 1, x = {'Искали все, но смотрели в основном на вас.','Everyone searched, but they mostly looked at you.'} } } } },
  { t = {'Просят совета','They ask for advice'}, x = {'К вам пришла мать с сыном лет пятнадцати. «Скажите ему. Вы же знаете, как это бывает. С {y} года знаете».','A mother has come to you with a son of about fifteen. "You tell him. You know what it is like. You have known since {y}."'},
    o = { { {'Рассказать, как там пахнет','Tell him what it smells like there'}, fame = 6, mood = 6, soft = true, mark = 'kind', x = {'Не про решётки и не про охрану. Про запах. Он больше не ходит с теми ребятами.','Not the bars, not the guards. The smell. He no longer goes about with those boys.'} },
      { {'Взять его в помощники','Take him on as a helper'}, energy = -8, fame = 5, mood = 9, pal = 45, x = {'Он всё ронял первые две недели. Потом перестал.','He dropped everything for the first two weeks. Then he stopped.'} } } },
  { t = {'{d}','{d}'}, x = {'Вы проходите мимо и видите, что вашим делом пользуются. В {y} году вы за это заплатили. Кто-то вырезал на столбе: «Спасибо, неизвестный дурак».','You walk by and see your gift in use. You paid for it in {y}. Somebody has carved on the post: "Thank you, unknown fool."'},
    o = { { {'Дописать: «Пожалуйста»','Add: "You are welcome"'}, mood = 16, x = {'Через неделю ниже появилось: «Так это вы!»','A week later a line appeared below: "So it was you!"'} },
      { {'Подновить · $5','Have it repaired · $5'}, pn = 5, fame = 7, mood = 11, mark = 'generous', x = {'Столб покрасили. Надпись обошли кистью.','The post was painted. The brush went round the inscription.'} } } },
  { t = {'Экскурсия','The guided tour'}, x = {'Учитель показывает школьникам то, что построено на ваши деньги: «{d}». Год он называет верно, {y}, а вас называет «один купец». Вы стоите с краю.','A teacher is showing schoolchildren what was built with your money: "{d}". He gets the year right, {y}, and calls you "a certain merchant". You are standing at the edge.'},
    o = { { {'Спросить, каким он был, этот купец','Ask what he was like, this merchant'}, mood = 14, x = {'Толстым и щедрым. Вы втянули живот.','Fat and generous. You pulled in your stomach.'} },
      { {'Представиться','Introduce yourself'}, fame = 7, mood = 10, x = {'Задали сорок вопросов. Тридцать восемь про лошадей.','They asked forty questions. Thirty-eight were about horses.'} } } },
  { t = {'Кому нужнее','Who needs it more'}, x = {'Городской писарь принёс бумагу: «{d}», ваше дело {y} года, хотят назвать вашим именем. Или именем лошади, которая возила кирпич. Голоса разделились.','The town clerk has brought a paper: they want to name your work of {y}, "{d}", after you. Or after the horse that hauled the bricks. Votes are divided.'},
    o = { { {'Уступить лошади','Yield to the horse'}, fame = 6, mood = 15, mark = 'modest', x = {'Лошадь звали Герцогиня. Звучит лучше, чем вышло бы с вами.','The horse was called Duchess. It sounds better than you would have.'} },
      { {'Побороться за имя','Fight for your name'}, try = { 5, 45 }, ok = { fame = 11, mood = 10, x = {'Два голоса перевеса. Лошади достался памятный овёс.','Won by two votes. The horse received commemorative oats.'} }, no = { mood = 4, fame = 2, x = {'Победила лошадь. Вы поздравили её лично.','The horse won. You congratulated her in person.'} } } } },
  { t = {'Бывший мэр','The former mayor'}, x = {'Вы больше не мэр, но люди идут к вам по старой памяти. Сегодня трое: крыша, развод и вопрос, почему при вас снег был чище.','You are no longer mayor, but people still come to you out of habit. Three today: a roof, a divorce, and the question why the snow was cleaner in your time.'},
    o = { { {'Принять всех','See them all'}, energy = -10, fame = 7, mood = 9, x = {'Крышу перекрыли, развод отменили, про снег пообещали разобраться.','The roof was repaired, the divorce called off, the snow promised an inquiry.'} },
      { {'Послать к новому мэру с запиской','Send them to the new mayor with a note'}, mood = 7, fame = 2, x = {'Новый мэр ответил запиской: «Как вы это терпели?»','The new mayor replied with a note: "How did you stand it?"'} } } },
  { t = {'Портрет в ратуше','The portrait in the town hall'}, x = {'В ратуше висят портреты мэров. Ваш, {y} года, повешен криво. Сторож говорит, что поправляет каждое утро, а он опять. «Характер».','Portraits of the mayors hang in the town hall. Yours, of {y}, hangs crooked. The caretaker says he straightens it every morning, and it goes back. "Character."'},
    o = { { {'Оставить криво','Leave it crooked'}, mood = 12, x = {'Посетители запоминают только его.','It is the only one visitors remember.'} },
      { {'Поправить своей рукой','Straighten it with your own hand'}, mood = 8, fame = 2, x = {'Держался до вечера. Из уважения.','It stayed straight until evening. Out of respect.'} } } },
  { t = {'Старый указ','The old decree'}, x = {'Нашли ваш указ, который забыли отменить: по нему каждая собака в городе обязана иметь отчество. Три года его тайно исполняют.','They found a decree of yours that nobody had repealed: every dog in town must have a patronymic. For three years it has been secretly obeyed.'},
    o = { { {'Подтвердить','Confirm it'}, mood = 14, fame = 5, x = {'На прогулках стало гораздо вежливее.','Walks have become far more courteous.'} },
      { {'Признаться, что это была опечатка','Admit it was a misprint'}, mood = 9, mark = 'honest', x = {'Не поверили. Полкан Иванович обиделся.','They did not believe you. Rover Johnson took offence.'} } } },
  { t = {'Первый покупатель','The first customer'}, x = {'Старик в вашем заведении говорит всем, что был здесь первым покупателем, в {y} году. Таких первых вы сегодня насчитали четверых.','An old man at your place of business tells everyone he was its first customer, in {y}. You have counted four such firsts today.'},
    o = { { {'Всем четверым скидку · $3','A discount for all four · $3'}, pn = 3, fame = 6, mood = 11, x = {'Назавтра первых было одиннадцать.','The next day there were eleven firsts.'} },
      { {'Достать старую книгу и проверить','Take out the old ledger and check'}, mood = 10, x = {'Первой была девочка. Купила на копейку и попросила сдачи.','The first was a little girl. She spent a penny and asked for change.'} } } },
  { t = {'Вывеска','The sign'}, x = {'Ваша вывеска облезла, и горожане волнуются: по ней учат детей читать с {y} года. Просят не менять ни одной буквы.','Your sign is peeling and the townsfolk are worried: children have been learning to read from it since {y}. They ask you not to change a single letter.'},
    o = { { {'Перекрасить буква в букву · $4','Repaint it letter for letter · $4'}, pn = 4, fame = 7, mood = 9, x = {'Ошибку в слове тоже сохранили. Весь город пишет его так.','The spelling mistake was kept as well. The whole town spells it that way.'} },
      { {'Добавить букву, которой не хватало','Add the letter that was missing'}, fame = 3, mood = 11, x = {'Дети обрадовались: теперь известны все.','The children were glad: now all the letters are known.'} } } },
  { t = {'Знакомый вокзал','A familiar station'}, x = {'Вы снова в городе, где когда-то жили. Вокзал стал меньше. Или вы привезли с собой что-то большое.','You are back in a town where you once lived. The station has grown smaller. Or you have brought something large with you.'},
    o = { { {'Пройти старой дорогой','Take the old way'}, energy = -5, mood = 13, stress = -8, x = {'Ноги повернули сами. Там теперь другой забор, но собака та же порода.','Your feet turned by themselves. There is another fence now, but the dog is of the same breed.'} },
      { {'Взять извозчика, как приезжий · $1','Take a cab, like a visitor · $1'}, pn = 1, mood = 9, x = {'Вам рассказали про город много нового. Почти всё было про вас.','You were told much that was new about the town. Nearly all of it was about you.'} } } },
  { t = {'Вас не узнали','Not recognised'}, x = {'Булочник, у которого вы покупали хлеб каждое утро, смотрит сквозь вас. Потом кладёт на прилавок вашу булку, ту самую, и сам удивляется своей руке.','The baker from whom you bought bread every morning looks straight through you. Then he puts your bun on the counter, the very one, and is surprised at his own hand.'},
    o = { { {'Ждать, пока вспомнит','Wait until he remembers'}, mood = 14, x = {'Он вспомнил на пороге и бежал за вами два квартала.','He remembered when you were at the door and ran after you for two blocks.'} },
      { {'Назвать себя','Say your name'}, mood = 10, fame = 3, x = {'«Вы же уехали», — сказал он с упрёком и дал ещё одну.','"But you left," he said reproachfully, and gave you another.'} } } },
  { t = {'Старый адрес','The old address'}, x = {'На ваш прежний адрес всё ещё приходят письма. Новые жильцы складывали их в коробку. Верхнее отправлено вчера.','Letters still come to your former address. The new tenants kept them in a box. The top one was posted yesterday.'},
    o = { { {'Прочесть все за вечер','Read them all in an evening'}, mood = 11, energy = -4, stress = -4, x = {'Большая часть уже решилась сама. Вы ответили на три.','Most of it had settled itself. You answered three.'} },
      { {'Прочесть только верхнее','Read only the top one'}, mood = 12, x = {'«Когда же вы вернётесь?» Вы ответили лично.','"When are you coming back?" You replied in person.'} } } },
  { t = {'Дерево','The tree'}, x = {'Когда вы уезжали, это дерево было вам по плечо. Теперь под ним стоит стол, за столом сидят люди, и у них уже свои воспоминания.','When you left, this tree came up to your shoulder. Now there is a table under it, people sit at the table, and they have memories of their own.'},
    o = { { {'Попроситься за стол','Ask to join them'}, mood = 13, pal = 44, food = 8, x = {'Вам налили и спросили, местный ли вы. Вы задумались.','They poured you a glass and asked whether you were local. You had to think.'} },
      { {'Измерить дерево собой','Measure yourself against the tree'}, mood = 11, x = {'Вы ему теперь по второй ветке.','You now reach its second branch.'} } } },
  { t = {'Улица знает','The street knows'}, x = {'Утром вы вышли без шапки, и к обеду вам об этом сказали одиннадцать человек. Двенадцатый принёс шапку.','You went out without a hat this morning, and by noon eleven people had mentioned it. The twelfth brought a hat.'},
    o = { { {'Носить','Wear it'}, mood = 10, health = 2, x = {'Шапка оказалась мэра. Он тоже вышел без неё.','It turned out to be the mayor\'s. He had gone out without his too.'} },
      { {'Завтра выйти без зонта','Go out without an umbrella tomorrow'}, mood = 13, x = {'Вас встретили семь зонтов. Город вас держит крепко.','You were met by seven umbrellas. The town has a firm hold on you.'} } } },
  { t = {'Как пройти','The way to it'}, x = {'Приезжий спрашивает дорогу, и вы объясняете: «За бывшей аптекой, мимо того места, где стоял дуб». Он смотрит с ужасом. Ни аптеки, ни дуба нет давно.','A visitor asks the way, and you explain: "Behind what used to be the chemist\'s, past the place where the oak stood." He looks at you in horror. The chemist\'s and the oak are long gone.'},
    o = { { {'Проводить','Walk him there'}, energy = -5, mood = 11, fame = 2, x = {'По дороге вы показали ему ещё четыре места, которых нет.','On the way you showed him four more places that do not exist.'} },
      { {'Нарисовать план','Draw a map'}, mood = 10, skill = 1, x = {'Он заблудился, но очутился в вашем детстве и остался доволен.','He got lost, but ended up in your youth and was quite content.'} } } },
  { t = {'Ваше место','Your place'}, x = {'В [1950:трактир|бар]е на ваш стул сел чужой человек. Зал затих. Хозяин медленно положил полотенце. Человек ещё ничего не знает.','A stranger has sat down on your chair in the [1950:tavern|bar]. The room fell silent. The owner slowly put down his towel. The stranger does not know anything yet.'},
    o = { { {'Сесть рядом','Sit down next to him'}, mood = 12, pal = 42, x = {'Зал выдохнул. Стульев у вас теперь два.','The room breathed out. You now have two chairs.'} },
      { {'Стоять и ждать','Stand and wait'}, mood = 7, fame = 2, x = {'Он допил быстрее, чем собирался, и оставил чаевые стулу.','He finished sooner than he had meant to, and left a tip for the chair.'} } } },
  { t = {'Чья вы кровь','Whose blood'}, x = {'Старик на улице остановил вас и смотрит на ваш подбородок. «{o}. {y} год. Такой же упрямый». И рассказывает то, чего дома не рассказывали.','An old man stops you in the street and studies your chin. "{o}. {y}. The same stubbornness." And he tells you what was never told at home.'},
    o = { { {'Слушать до вечера','Listen until evening'}, mood = 14, fame = 3, x = {'Половина была неправдой. Вы не стали выяснять какая.','Half of it was untrue. You did not try to find out which.'} },
      { {'Попросить показать то место','Ask him to show you the place'}, mood = 12, energy = -5, x = {'Место обычное. Вы постояли там дольше, чем собирались.','It is an ordinary place. You stood there longer than you had meant to.'} } } },
  { t = {'Долг семье','A debt to the family'}, x = {'Женщина кладёт перед вами свёрток. «{o} в {y} году отказал{ся|ась} взять. Сказал{|а}, отдадите потом. Вот, потом».','A woman puts a bundle before you. "In {y} {o} would not take it. Said to give it back later. Well, this is later."'},
    o = { { {'Взять','Take it'}, g = { 10, 15 }, mood = 9, x = {'Внутри {s} и записка: «С процентами, но без вопросов».','Inside are {s} and a note: "With interest, but without questions."'} },
      { {'Отказаться так же','Refuse in the same way'}, mood = 15, fame = 6, mark = 'generous', x = {'«Одно лицо», — сказала женщина и унесла свёрток для ваших детей.','"The very image," said the woman, and took the bundle away for your children.'} } } },
  { t = {'Фамилия','The surname'}, x = {'Вы назвали фамилию в лавке, и вам отпустили без очереди. «{o} не родня?» Очередь тоже ждёт ответа и почему-то улыбается.','You gave your surname in the shop and were served at once. "Any relation to {o}?" The queue is waiting for the answer too, and for some reason smiling.'},
    o = { { {'«Родня»','"Yes"'}, mood = 12, stock = 1, x = {'Вам положили сверху. С фамилией теперь надо обращаться бережно.','They put in something extra. One must take good care of such a surname.'} },
      { {'«Однофамилец»','"No relation"'}, mood = 7, mark = 'modest', x = {'«Жаль», — сказали вам. — «А похожи».','"A pity," they said. "You look alike."'} } } },
  { t = {'Ступени','The steps'}, x = {'На ступенях у реки нацарапано имя: {o}, {y}. Буквы стёрлись, но кто-то их каждый год обводит. Кисточка лежит рядом, под камнем.','A name is scratched on the steps by the river: {o}, {y}. The letters are worn, but every year somebody goes over them. The brush lies nearby, under a stone.'},
    o = { { {'Обвести и в этом году','Go over them this year too'}, mood = 14, stress = -6, x = {'На следующее утро кисточка была вымыта. Не вами.','The next morning the brush had been washed. Not by you.'} },
      { {'Приписать своё ниже','Add your own below'}, mood = 12, x = {'Место под вашим именем осталось. Там хватит ещё на двоих.','There is room left under your name. Enough for two more.'} } } },
  { t = {'Старый счёт','An old score'}, x = {'«{o}, — повторяет человек вашу фамилию. — {y} год». И не подаёт руки. Вас тогда ещё и на свете, может быть, не было.','"{o}," the man repeats your name. "{y}." And does not offer his hand. You may not even have been born then.'},
    o = { { {'Извиниться за своих','Apologise for your family'}, fame = 6, mood = 5, soft = true, mark = 'honest', x = {'Он подумал и подал левую. Правую обещал через год.','He thought about it and gave you his left hand. He promised the right one in a year.'} },
      { {'«Я за это не отвечаю»','"I am not to blame for that"'}, mood = 3, x = {'«Правильно», — согласился он. — «Но я-то помню».','"True," he agreed. "But I do remember."'} } } },
  { t = {'Приметы','The likeness'}, x = {'Мать на рынке крепче взяла ребёнка за руку: вы похожи на человека, который в {y} году оставил здесь плохую память. {o}. Ребёнок вам машет.','A mother in the market takes a firmer hold of her child: you look like someone who left a bad memory here in {y}. {o}. The child is waving at you.'},
    o = { { {'Помахать в ответ','Wave back'}, mood = 9, fame = 3, soft = true, x = {'Мать тоже подняла руку. Наполовину.','The mother raised her hand too. Halfway.'} },
      { {'Помочь донести корзину','Help carry the basket'}, energy = -5, fame = 6, mood = 8, soft = true, mark = 'kind', x = {'До дома она молчала. У двери сказала: «Не похожи».','She said nothing all the way home. At the door she said: "You are not alike."'} } } },
})
-- the group of every page, in the order of the deck
local VG, WG, NV = 'gr gr gr gr gr rs rs rs rs fe fe rp rp rp rp tr tr tr tr any any any any any any any any any any any any near near near near nojob nojob old old old old young young young away away away away away same same same', 'brave brave brave generous generous kind kind kind honest honest honest cruel cruel coward coward mean mean crime crime crime work work work mayor mayor mayor biz biz ret ret ret ret long long long hg hg hg hg hb hb', 52
-- what the hero did, for {w}
local DID = S.data({
  help = {'помогли в трудную минуту', 'helped in a hard hour'}, loan = {'дали денег, когда никто не давал', 'gave money when nobody else would'},
  study = {'оплатили учёбу', 'paid for the schooling'}, taught = {'научили ремеслу', 'taught the trade'}, stood = {'заступились', 'stood up for me'},
  saved = {'спасли жизнь', 'saved a life'}, rescue = {'бросились спасать', 'ran to the rescue'}, kept = {'сдержали слово', 'kept your word'},
  assisted = {'выручили', 'helped me out'}, doctor = {'поставили на ноги', 'put me back on my feet'},
  refuse = {'отказали в помощи', 'refused to help'}, betray = {'предали', 'betrayed me'}, threat = {'угрожали', 'threatened me'},
  wronged = {'обидели', 'wronged me'}, broke = {'не сдержали слова', 'did not keep your word'},
})
local GOOD = ' help loan study taught stood saved rescue kept assisted doctor '
local BAD = ' refuse betray threat wronged broke '
-- the things a town remembers: weight in the regard, the line of the list
local KIND = S.data({
  brave = { 1, {'проявили храбрость', 'showed courage'}, {'проявил{|а} храбрость', 'showed courage'} }, generous = { 1, {'не пожалели денег для других', 'did not spare money for others'}, {'не пожалел{|а} денег для других', 'did not spare money for others'} },
  kind = { 1, {'поступили по-доброму', 'acted kindly'}, {'поступил{|а} по-доброму', 'acted kindly'} }, honest = { 1, {'поступили честно', 'acted honestly'}, {'поступил{|а} честно', 'acted honestly'} },
  cruel = { -1, {'обошлись с людьми жестоко', 'treated people cruelly'}, {'обош{ёлся|лась} с людьми жестоко', 'treated people cruelly'} }, coward = { -1, {'испугались в трудную минуту', 'took fright in a hard moment'}, {'испугал{ся|ась} в трудную минуту', 'took fright in a hard moment'} },
  mean = { -1, {'подвели тех, кто на вас рассчитывал', 'let down those who counted on you'}, {'подв{ёл|ела} тех, кто рассчитывал на помощь', 'let down those who counted on help'} }, crime = { -2, {'получили приговор', 'were sentenced'}, {'получил{|а} приговор', 'was sentenced'} },
  work = { 2, {'подарили городу: {1}', 'gave the town: {1}'}, {'подарил{|а} городу: {1}', 'gave the town: {1}'} }, mayor = { 1, {'были мэром', 'were mayor'}, {'был{|а} мэром', 'was mayor'} },
  biz = { 0, {'открыли своё дело: {1}', 'opened a business: {1}'}, {'открыл{|а} своё дело: {1}', 'opened a business: {1}'} },
})
-- the marks of the answers that a town can hear of
local MARK = { brave = 'brave', generous = 'generous', kind = 'kind', honest = 'honest', cruel = 'cruel', coward = 'coward', faithless = 'mean', greedy = 'mean' }

local function person(a) return a.uid and S.Secret.find(a) or nil end
local function detail(k, x) if k == 'work' then return S.Civic.projectName(x) end local i = S.K.by[x]; return i and S.T(S.K.list[i].name) or '' end
local function whose(g) local o = S.st.tmo and S.st.tmo[g]; return o and P.name(o) or '' end
local function say(v, a, sum)
  local function first(a) return P.first(T(P.pairs(a))) end
  local s = T(v)
  if s:find('{', 1, true) then
    local p = person(a) or a
    s = s:gsub('{([ijunywcdos])}', function(k)
      if k == 'i' then return first(p) elseif k == 'j' then return (P.cases(first(p), p.f)) elseif k == 'u' then return select(2, P.cases(first(p), p.f)) elseif k == 'n' then return P.name(p) elseif k == 'y' then return tostring(a.y or '')
      elseif k == 'w' then return T(DID:get(a.w)) elseif k == 'c' then return Town.name(S.st.towns[a.c or hero().town])
      elseif k == 'd' then return detail(a.dk, a.x) elseif k == 'o' then return whose(a.g) end
      return sum or ''
    end)
    s = s:gsub('{([^{}|]*)|([^{}|]*)}', p.f and '%2' or '%1')
  end
  return (s:gsub('<([^<>|]*)|([^<>|]*)>', hero().sex == 2 and '%2' or '%1'))
end

-- What an answer does, beside the common things (Self.apply): rel closeness; fl = feelings; mem = what the person will
-- remember; pn a price, g money given; rec a recommendation; pal a new acquaintance; work the person finds a post;
-- move the person comes to live here; soft the town forgets half of it; try/luck with ok and no
local function run(o, a)
  local h, t, p = hero(), Hero.town(), person(a)
  local f, path = o, { o }
  while f.try or f.luck do
    local ok
    if f.try then ok = S.Body.try(f.try[1], f.try[2]) else ok = S.rnd(100) <= f.luck + Hero.q(6) * 4 end
    f = ok and f.ok or f.no
    path[#path + 1] = f
  end
  local parts, words, sum = {}, {}, nil
  for _, q in ipairs(path) do
    if q.pn then S.pay('hero', { t.id, 'folk' }, q.pn * RATE, 'gift'); parts[#parts + 1] = '-' .. S.money(q.pn * RATE) end
    if q.g then
      local n = (q.g[1] + S.rnd(q.g[2])) * RATE
      S.pay(t.folk >= n and { t.id, 'folk' } or 'world', 'hero', n, 'gift')
      sum = S.money(n); parts[#parts + 1] = '+' .. sum
    end
    Self.apply(q, { parts = parts })
    if p then
      if q.rel then p.rel = clamp(p.rel + q.rel, 0, 100); p.last = S.st.day end
      if q.fl then local e = M.feel(p); for k, n in pairs(q.fl) do e[k] = clamp((e[k] or 0) + n, 0, 100) end end
      if q.mem then M.remember(p, q.mem) end
      if q.move then p.town = t.id; p.home, p.work = V.plot(t, p.s, true), V.plot(t, p.n, false) end
      if q.work and p.work == 0 then p.work = V.plot(S.st.towns[p.town], p.n * 7 + S.st.day, false) end
    end
    if q.rec then h.hasRec = true end
    if q.soft and a.e then for _, e in ipairs(S.st.tm or {}) do if e.d == a.e and e.t == t.id then e.s = true end end; Self.touch() end
    if q.x then words[#words + 1] = say(q.x, a, sum) end
    if q.pal then
      local n = M.meet(t)
      if n then n.rel = max(n.rel, q.pal); words[#words + 1] = P.name(n) .. L(' теперь в ваших знакомых.', ' is now among your contacts.') end
    end
  end
  if parts[1] then words[#words + 1] = Self.words(parts) end
  return table.concat(words, '\n')
end
-- a building of the town that stands: a home or a place of work
function V.plot(t, r, home)
  local l = {}
  for i = 1, #t.plots do local k = Town.isOpen(t, i) and Town.at(t, i); if k and (home and k.cap > 0 or not home and k.jobs > 0) then l[#l + 1] = i end end
  return l[1] and l[r % #l + 1] or 0
end
-- one scene shows every page: a.i is its place in the deck; the answers are made when the page is looked at
Scene.def('visit', setmetatable({ who = person, t = function(a) return S.cap(say(D:get(a.i).t, a)) end, x = function(a) return say(D:get(a.i).x, a) end },
  { __index = function(_, k)
    local q = k == 'o' and S.st.scenes
    local e = q and q[1]
    if not e or e.id ~= 'visit' then return end
    local out = {}
    for i, o in ipairs(D:get(e.a.i).o) do
      local pn = o.pn
      out[i] = { function(a) return say(D:get(a.i).o[i][1], a):gsub('%$(%d+)', function(n) return S.money(tonumber(n) * RATE) end) .. '' end,
        function(a) return run(D:get(a.i).o[i], a) end,
        can = pn and function() if hero().cash < pn * RATE then return S.F(L('Не хватает денег: нужно {1}.', 'Not enough money: {1} needed.'), S.money(pn * RATE)) end end or nil }
    end
    return out
  end }))

-- ---------------------------------------------------------------- who comes, and why
-- ---------------------------------------------------------------- the memory of a town
function V.note(k, town, x, day)
  local st, h = S.st, hero()
  local tm = st.tm or {}
  st.tm = tm
  st.tmn = st.tmn or 1
  day = day or st.day
  -- the same thing again within three years is the same story
  for _, e in ipairs(tm) do if e.k == k and e.t == town and e.g == st.tmn and e.x == x and (k == 'biz' or day - e.d < 3 * 336) then return end end
  if #tm >= 40 then
    local n = 1
    for i, e in ipairs(tm) do if (e.u or 0) > (tm[n].u or 0) then n = i end end
    table.remove(tm, n)
  end
  tm[#tm + 1] = { k = k, t = town, d = day, x = x, g = st.tmn }
  st.tmo = st.tmo or {}
  st.tmo[st.tmn] = { f = h.sex == 2, n = h.n or 1, s = h.s or 1, name = h.name and { h.name, h.name } or nil }
  Self.touch()
end
local deed0, project0 = S.Legacy.deed, S.Legacy.project
function S.Legacy.deed(h, k, n)
  deed0(h, k, n)
  if n > 0 and MARK[k] and h == S.st.hero and not h.jail and not h.army and not S.st.way then V.note(MARK[k], h.town) end
end
function S.Legacy.project(t, id, ...) project0(t, id, ...); V.note('work', t.id, id) end
-- what the town makes of the family: one step of the regard at most
function V.sum(town)
  local n = 0
  for _, e in ipairs(S.st.tm or {}) do
    if e.t == town then
      local w = KIND:get(e.k)[1] * 2
      if e.s and w < 0 then w = w // 2 end
      n = n + (e.g == S.st.tmn and w or w // 2)
    end
  end
  return n >= 8 and 1 or n <= -6 and -1 or 0
end
local parts0 = Self.regardParts
function Self.regardParts(town)
  local out = parts0(town)
  local st = S.st
  if town and st.tm and st.tm[1] then
    -- counted once for a town and a length of the list: the regard is asked for many times a day
    local z = V.z
    if not z or z[1] ~= st.tm or z[2] ~= #st.tm or z[3] ~= town.id or z[4] ~= st.day then z = { st.tm, #st.tm, town.id, st.day, V.sum(town.id) }; V.z = z end
    if z[5] ~= 0 then out[#out + 1] = { z[5], L('город помнит', 'the town remembers') } end
  end
  return out
end
-- the page of this week. The helpers live inside: a function of its own costs memory even while it lies on the card
function V.come(h)
  -- the memory that speaks: the weightiest of the good or of the bad ones
  local function memory(p, list)
    local best
    for _, m in ipairs(p.mem or {}) do if list:find(' ' .. m.k .. ' ', 1, true) and (not best or m.w > best.w) then best = m end end
    return best
  end
  local function reasons(p, h)
    local r = M.feel(p)
    if p.town ~= h.town then return p.rel >= 20 and { 'away' } or {} end
    local g, b = r.gr >= 20 and memory(p, GOOD), r.rs >= 20 and memory(p, BAD)
    if b and r.rs > r.gr then return { 'rs', 'rs', 'rs' }, b end
    local l = {}
    local function add(k, n) for _ = 1, n do l[#l + 1] = k end end
    if g then add('gr', 4) end
    if r.fe >= 20 then add('fe', 4) end
    if p.rel < 15 then return l, g end
    if r.rp >= 40 then add('rp', 2) end
    if r.tr >= 45 then add('tr', 2) end
    if p.work == 0 and p.age < 60 then add('nojob', 3) end
    if p.age >= 60 then add('old', 3) end
    if p.age <= 25 and Hero.age() >= p.age + 10 then add('young', 3) end
    if h.job and h.job.town == p.town and h.job.plot == p.work then add('same', 2) end
    if p.rel >= 55 then add('near', 2) end
    add('any', 2)
    return l, g
  end
  -- the pages of a group not seen in this life
  local function left(groups, k, seen, from)
    local l, i = {}, from
    for g in groups:gmatch('%a+') do i = i + 1; if g == k and not seen[i] and (i ~= 29 or S.month() > 6 and S.month() < 10) then l[#l + 1] = i end end -- 29: the watermelon
    return l
  end
  local function visit(h)
    local st = S.st
    local seen, can = h.vs or {}, {}
    for _, p in ipairs(h.pp) do
      if not (p.kin or p.mate or p.sibling or p.lt) and p.age >= 16 and st.day >= (p.vd or 0) and (st.day - (p.met or 0) >= 56) then
        local l, m = reasons(p, h)
        for _, k in ipairs(l) do can[#can + 1] = { p, k, m } end
      end
    end
    for _ = 1, 6 do
      local c = can[1] and can[S.rnd(#can)]
      if not c then return false end
      local p, l = c[1], left(VG, c[2], seen, 0)
      if l[1] then
        local i, m = l[S.rnd(#l)], (c[2] == 'gr' or c[2] == 'rs') and c[3] or nil
        if not Scene.push('visit', { i = i, uid = M.id(p), f = p.f and true or false, n = p.n or 1, s = p.s or 1, c = p.town, w = m and m.k, y = m and st.y0 + m.d // 336 }) then return false end
        h.vs = seen; seen[i] = 1
        p.vd = st.day + 336
        return true
      end
    end
    return false
  end
  local BADK = ' cruel coward mean crime '
  -- a page of the town, if it has something to say
  local function town(h)
    local st = S.st
    local seen, can = h.ws or {}, {}
    local function add(k, e, n) if left(WG, k, seen, NV)[1] then for _ = 1, n do can[#can + 1] = { k, e } end end end
    local w = h.tw[h.town]
    if h.tback == h.town then add('ret', nil, 6) end
    if w and w[1] >= 480 then add('long', nil, 1) end
    for _, e in ipairs(st.tm or {}) do
      if e.t == h.town and st.day - e.d >= 672 and (e.u or 0) < 2 then
        if e.g ~= st.tmn then add(BADK:find(' ' .. e.k .. ' ', 1, true) and 'hb' or 'hg', e, 2)
        elseif not (e.k == 'mayor' and h.mayor) and not (e.s and KIND:get(e.k)[1] < 0) then add(e.k, e, 2) end
      end
    end
    local c = can[1] and can[S.rnd(#can)]
    if not c then return false end
    local l, e = left(WG, c[1], seen, NV), c[2]
    local i = l[S.rnd(#l)]
    if not Scene.push('visit', { i = i, y = e and st.y0 + e.d // 336, e = e and e.d, g = e and e.g, f = e and st.tmo[e.g] and st.tmo[e.g].f or nil, x = e and e.x, dk = e and e.k }) then return false end
    h.ws = seen; seen[i] = 1
    if e then e.u = (e.u or 0) + 1 end
    if c[1] == 'ret' then h.tback = nil end
    return true
  end
  -- the two take turns; one that has nothing to say gives way to the other
  local a, b = visit, town
  if h.vt then a, b = town, visit end
  return a(h) or b(h)
end
S.on('week', function()
  -- what the week brings to the memory: where the hero lives, his office, a sentence, a business
  local function watch(h)
    local st = S.st
    h.tw = h.tw or {}
    local w = h.tw[h.town]
    if not w then w = { 0, st.day }; h.tw[h.town] = w end
    if w[1] >= 48 and st.day - w[2] >= 336 then h.tback = h.town end
    w[1], w[2] = w[1] + 1, st.day
    if h.tback and h.tback ~= h.town then h.tback = nil end
    if h.tmm and h.mayor ~= h.tmm then V.note('mayor', h.tmm) end
    h.tmm = h.mayor
    local tr = h.traits
    if tr and tr.recDay and h.tmc ~= tr.recDay then h.tmc = tr.recDay; V.note('crime', h.shame or h.town, nil, tr.recDay) end
    if st.day % 28 < 7 and S.Biz and S.Biz.of then
      local t = Hero.town()
      for i = 1, #t.plots do
        if Town.ownerOf(t.plots[i]) == 2 and S.Biz.of(t, i) and Town.isOpen(t, i) then V.note('biz', t.id, Town.at(t, i).id); break end
      end
    end
  end
  local st = S.st
  local h = st and st.hero
  if not h or h.dead or h.jail or h.army or st.way then return end
  watch(h)
  if st.day < (h.vn or h.day0 + 200) or Scene.waiting() > 0 then return end
  if V.come(h) then h.vt = not h.vt or nil; h.vn = st.day + (st.detail == 1 and 200 or st.detail == 3 and 90 or 130) + S.rnd(80)
  else h.vn = st.day + 28 end
end)
-- the next of the family: the deeds of the one before are an ancestor's now
S.on('begin', function() local st = S.st; if st.tm then st.tmn = (st.tmn or 1) + 1 end end)

U.screens.tmem = function()
  local st, t = S.st, Hero.town()
  local b = { { 'h', L('Что о вас помнят', 'What they remember') }, { 's', S.F(L('Город {1}. Поступки возвращаются через годы и остаются за семьёй.', '{1}. Deeds come back years later and stay with the family.'), Town.name(t)) } }
  for i = #(st.tm or {}), 1, -1 do
    local e = st.tm[i]
    if e.t == t.id then
      local me, o = e.g == st.tmn, st.tmo[e.g]
      local s = S.F(T(KIND:get(e.k)[me and 2 or 3]):gsub('{([^{}|]*)|([^{}|]*)}', o and o.f and '%2' or '%1') .. '', e.x and detail(e.k, e.x) or '')
      b[#b + 1] = { 't', (st.y0 + e.d // 336) .. ' · ' .. (e.g == st.tmn and L('вы ', 'you ') or whose(e.g) .. ': ') .. s .. (e.s and L(' · почти забыто', ' · nearly forgotten') or '') }
    end
  end
  local n = V.sum(t.id)
  b[#b + 1] = { 's', n > 0 and L('Здесь к вам относятся лучше из-за этого.', 'People here treat you better for it.') or n < 0 and L('Здесь к вам относятся хуже из-за этого.', 'People here treat you worse for it.')
    or L('На отношение к вам это пока не влияет.', 'So far it does not change how you are treated.') }
  return b
end
local city0 = U.screens.city
U.screens.city = function()
  local b = city0()
  for _, e in ipairs(S.st.tm or {}) do
    if e.t == hero().town then
      for i, r in ipairs(b) do if r[1] == 'b' then table.insert(b, i, { 'b', L('Что о вас помнят', 'What they remember'), U.link('tmem') }); return b end end
    end
  end
  return b
end
