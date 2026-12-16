-- 29_talk.lua: conversations. Topics, the temper and the mood of the person, questions with a choice of answers, presents
local V = App.V
local fl, min, max, round, clamp = App.math.fl, App.math.min, App.math.max, App.math.round, App.math.clamp
local L, roll = V.L, V.roll
local W, Civic, Know, Hero, Scene, Social = V.World, V.Civic, V.Know, V.Hero, V.Scene, V.Social
local Talk = { askDay = {}, seen = {}, known = {}, gift = {}, ask = nil, line = nil, said = nil, last = {} }
V.Talk = Talk
local dice = Scene.dice
local function T(v) return L(v[1], v[2]) end
local function first(n) return tostring(n or ''):match('^%S+') or '' end
local function now() return V.elapsed or 0 end

-- when a line may be said
local IS = {
  winter = function(x) return x.m == 12 or x.m <= 2 end, summer = function(x) return x.m >= 6 and x.m <= 8 end, autumn = function(x) return x.m >= 9 and x.m <= 11 end, spring = function(x) return x.m >= 3 and x.m <= 5 end,
  cold = function(x) return x.heat <= -8 end, hot = function(x) return x.heat >= 30 end, evening = function(x) return (V.hour or 8) >= 18 end, morning = function(x) return (V.hour or 8) < 11 end,
  job = function(x) return x.job end, idle = function(x) return not x.job end, boss = function(x) return V.Biz and V.Biz.firms and #V.Biz.firms > 0 end, mayor = function(x) return V.Politics and V.Politics.mayorCid == x.npc.cid end,
  ill = function(x) return (x.p.illness or 0) > 0 end, tired = function(x) return x.p.energy < 30 end, rich = function(x) return x.p.cash >= 800 end, poor = function(x) return x.p.cash < 12 end,
  family = function() return V.Family and V.Family.p end, kids = function() return V.Family and #V.Family.kids > 0 end, alone = function() return not (V.Family and V.Family.p) end,
  plant = function(x) return x.t.now > 0 end, small = function(x) return x.t.class == 1 end, large = function(x) return x.t.class >= 3 end, crisis = function(x) return x.eco < 0.95 end, boom = function(x) return x.eco > 1.05 end,
  old = function(x) return x.npc.age >= 50 end, young = function(x) return x.npc.age < 32 end, friend = function(x) return x.npc.trust >= 55 end, new = function(x) return x.npc.trust < 15 end, warm = function(x) return x.npc.trust >= 30 end,
  jail = function(x) return Hero.trait(x.p, 'record') end, elder = function(x) return Hero.age(x.p) >= 55 end, modern = function() return V.year >= 1990 end, past = function() return V.year < 1960 end, colleague = function(x) return x.npc.slot <= 2 and x.job end,
}
-- {h} hero, {o} another townsman, {w} another town, {m} mayor, {r} the craft of the person, {p} the product of the town; {он|она} the person, <он|она> the hero
local HELLO = {
  { {'«{h}? Наслышаны. В городе {c} новое лицо замечают раньше, чем новую лужу».', '"{h}? We have heard. In {c} a new face is noticed sooner than a new puddle."'}, 'new' },
  { {'«Вы по делу или так? Если так, то садитесь, стоя у нас только ругаются».', '"On business or just so? If just so, sit down. Standing we only quarrel."'}, 'new' },
  { {'Кивает, но руку подаёт не сразу: сначала вытирает.', 'Nods, but the handshake takes a while: the hand is wiped first.'}, 'new' },
  { {'«Не местный, по ботинкам видно. Наши давно бы промокли».', '"Not from here, the shoes tell. Ours would be soaked by now."'}, 'new' },
  { {'«А, {h}! Только что о вас говорили. Не волнуйтесь, хорошее».', '"Ah, {h}! We were just talking of you. Do not worry, good things."'}, 'warm' },
  { {'«{h}, заходи! Чайник как раз передумал остывать».', '"{h}, come in! The kettle has just changed its mind about cooling."'}, 'friend' },
  { {'Издали машет рукой и чуть не сбивает прохожему шляпу.', 'Waves from afar and nearly knocks off a hat.'}, 'friend' },
  { {'«Садись, {h}. Молчать тоже можно. С тобой и молчать не скучно».', '"Sit down, {h}. We can be silent too. Silence with you is never dull."'}, 'friend' },
  { {'«Опять ты! То есть я {рад|рада}. Просто так вырвалось».', '"You again! I mean, I am glad. It just slipped out."'}, 'warm' },
  { {'«Добрый день. Если, конечно, никто не докажет обратное».', '"Good day. Unless somebody proves otherwise."'} },
  { {'«Вовремя вы. Минутой раньше я {был|была} {занят|занята}, минутой позже буду».', '"You are just in time. A minute ago I was busy, and in a minute I will be."'} },
  { {'«Присаживайтесь. Этот стул почти не качается».', '"Have a seat. This chair hardly rocks."'} },
  { {'«Здравствуйте, здравствуйте. Как жизнь? Только коротко, у меня обед».', '"Hello, hello. How is life? Briefly, it is my lunch."'} },
  { {'«Закрывайте дверь, тепло убежит! Дрова нынче умнее нас: знают себе цену».', '"Shut the door, the warmth will escape! Firewood knows its worth these days."'}, 'cold' },
  { {'«Жарко. Тень на площади занята с шести утра».', '"Hot. The shade on the square has been taken since six."'}, 'hot' },
  { {'«Рано вы. Город ещё притворяется, что спит».', '"You are early. The town still pretends to sleep."'}, 'morning' },
  { {'«Вечер добрый. День был длинный, давайте его не продлевать делами».', '"Good evening. It was a long day, let us not stretch it with business."'}, 'evening' },
  { {'«Вы бледны. Ложитесь, лечитесь, и стул потом протру, не обижайтесь».', '"You are pale. Go to bed, and I will wipe the chair later, no offence."'}, 'ill' },
  { {'«На вас лица нет. Когда вы спали? Вчера не считается».', '"You look worn out. When did you sleep? Yesterday does not count."'}, 'tired' },
  { {'«Господин мэр пожаловал. Мне встать или так сойдёт?»', '"The mayor in person. Shall I stand up or will this do?"'}, 'mayor' },
  { {'«О, начальство! Ваши люди говорят, что вы ходите и всё считаете. Нас посчитали?»', '"Oh, the boss! Your people say you count everything. Have you counted us?"'}, 'boss' },
  { {'«Не вышло с работой? Выйдет. Город не без дырки, куда человека вставить».', '"No luck with work? It will come. Every town has a hole a person fits."'}, 'idle' },
  { {'«Смена кончилась, а мы всё ещё тут. Видимо, это и есть дружба».', '"The shift is over and we are still here. This must be friendship."'}, 'colleague' },
  { {'«Как малыши? Мои в этом возрасте съели мыло. Ничего, выросли чистыми».', '"How are the little ones? Mine ate soap at that age. They grew up clean."'}, 'kids' },
  { {'«Снег идёт третий день. Скоро пойдёт обратно».', '"It has been snowing for three days. Soon it will start going back."'}, 'winter' },
  { {'«Весна. Из-под снега вышли две лопаты и чья-то калоша».', '"Spring. Two shovels and a galosh came out from under the snow."'}, 'spring' },
}
-- what they answer on each topic; the third field is the temper (1 open, 2 master, 3 talker, 4 reserved, 5 soul of the party, 6 knows all)
local SAY = {
  work = {
    { {'«{r}: звучит просто, пока не попробуешь. Первый год я больше {портил|портила}, чем {делал|делала}».', '"{r}: it sounds simple until you try. The first year I spoiled more than I made."'} },
    { {'«Хороший инструмент стоит половины мастера. Вторую половину ищут всю жизнь».', '"A good tool is half the master. People look for the other half all their lives."'}, nil, 2 },
    { {'«Начальник сказал: "Сделай как для себя". Я {сделал|сделала}. Теперь он хочет как для людей».', '"The boss said: do it as for yourself. I did. Now he wants it as for people."'} },
    { {'«В деле главное не спешить. Спешит у нас только обед».', '"The main thing is not to hurry. Only lunch hurries here."'}, nil, 2 },
    { {'«Работа не волк, это верно. Волк хоть иногда отдыхает».', '"Work is not a wolf, true. A wolf rests sometimes."'} },
    { {'«Слышно, на завод ("{p}") берут людей. Идите с утра: к вечеру кадровик добреет, но уже не помнит зачем».', '"They say the plant ("{p}") is hiring. Go in the morning: by night the manager is kind but forgets why."'}, 'plant' },
    { {'«Рекомендация весит больше двух дипломов. Проверено: я {клал|клала} их на весы».', '"A recommendation weighs more than two diplomas. I put them on the scales."'}, 'idle' },
    { {'«Без работы тяжелее всего утром: все идут, а ты просто одет».', '"Without a job mornings are the worst: everybody goes somewhere and you are merely dressed."'}, 'idle' },
    { {'«Ты бригаду не гони. Уставший человек делает работу два раза: плохо и заново».', '"Do not drive the crew. A tired man does the job twice: badly and again."'}, 'boss' },
    { {'«Мастер наш опять ходит со счётами. Значит, к пятнице что-то урежут».', '"The foreman walks about with an abacus again. Something will be cut by Friday."'}, 'colleague' },
    { {'«В соседней смене поспорили, кто меньше устал. Победитель уснул стоя».', '"The other shift argued who was less tired. The winner fell asleep standing."'}, 'colleague' },
    { {'«В кризис держатся за место, как за поручень. Трясёт всех, падают стоящие на одной ноге».', '"In a slump you hold on to a job like a handrail. All are shaken, those on one leg fall."'}, 'crisis' },
    { {'«Сейчас заказов столько, что отказывать приятно. Жаль, это ненадолго».', '"There are so many orders that refusing is a pleasure. A pity it never lasts."'}, 'boom' },
    { {'«Учитесь, пока платят. Потом учиться дороже, а платят всё равно тому, кто умеет».', '"Learn while you are paid. Later learning costs more, and those who can are paid anyway."'}, 'old' },
    { {'«Я бы {ушёл|ушла} в город {w}, там платят больше. Но там и спрашивают больше».', '"I would go to {w}, they pay more. But they ask more as well."'}, 'young' },
    { {'«Тридцать лет в деле. Руки помнят всё, голова уже только главное: где очки».', '"Thirty years in the trade. The hands remember all, the head only the main thing: where the glasses are."'}, 'old' },
    { {'Показывает мозоль и рассказывает её биографию.', 'Shows a callus and tells its biography.'}, nil, 3 },
    { {'«Делаю. Получается. Что тут рассказывать».', '"I do it. It works. What is there to tell."'}, nil, 4 },
  },
  town = {
    { {'«Мэр {m} обещает мостить улицы. Улицы ждут уже вежливо, без надежды».', '"Mayor {m} promises to pave the streets. They are waiting politely, without hope."'} },
    { {'«{c} город небольшой: чихнёшь на рынке, на вокзале желают здоровья».', '"{c} is small: sneeze at the market and they bless you at the station."'}, 'small' },
    { {'«В большом городе все спешат. Я однажды {пошёл|пошла} медленно, меня приняли за памятник».', '"In a big city everybody hurries. I once walked slowly and was taken for a monument."'}, 'large' },
    { {'«Завод гудит в шесть. Петухи обиделись и перешли на семь».', '"The plant hoots at six. The roosters took offence and moved to seven."'}, 'plant' },
    { {'«У нас всё есть: школа, баня и спор, что важнее».', '"We have everything: a school, a bathhouse and an argument which matters more."'} },
    { {'«Лавка у площади обвешивает честно: всех одинаково».', '"The shop on the square gives short weight fairly: the same to everybody."'} },
    { {'«Раньше тут было болото. Теперь улица Болотная. Развитие налицо».', '"There used to be a bog here. Now it is Bog Street. Progress is plain."'}, 'old' },
    { {'«В ратуше новая дверь. Старая скрипела, и было слышно, кто выходит недовольный».', '"The town hall has a new door. The old one creaked and you could hear who left unhappy."'}, nil, 6 },
    { {'«Если хотите понять {c}, постойте утром в очереди за хлебом. Только не спорьте».', '"To understand {c}, stand in the morning bread queue. But do not argue."'} },
    { {'«Город {w}? Бывали там. Кормят хорошо, мостовая плохая, люди наоборот».', '"{w}? We have been there. Good food, bad pavement, and people the other way round."'} },
    { {'«В лавках каждый месяц другой привоз. Хорошее разбирают к десятому числу, остальное лежит с достоинством».', '"The shops get new goods every month. The good things go by the tenth, the rest lie with dignity."'} },
    { {'«Сейчас всё дорожает. Даже бесплатные советы стали длиннее».', '"Everything is getting dearer. Even free advice has grown longer."'}, 'crisis' },
    { {'«Город растёт. Вчера {заблудился|заблудилась} по дороге домой и {гордился|гордилась}».', '"The town is growing. Yesterday I got lost on my way home and felt proud."'}, 'boom' },
    { {'«Не в обиду господину мэру, но фонарь у моего дома светит только своим».', '"No offence to the mayor, but the lamp by my house shines for its own people only."'}, 'mayor' },
    { {'«Летом тут хорошо. Зимой тоже хорошо, но это надо уметь».', '"It is good here in summer. In winter too, but that takes skill."'}, 'summer' },
    { {'«По осени у нас две дороги: размытая и та, по которой все ездят в обход».', '"In autumn we have two roads: the washed-out one and the detour."'}, 'autumn' },
    { {'«Ничего город. Тихо». Это была длинная речь.', '"Not a bad town. Quiet." That was a long speech.'}, nil, 4 },
    { {'Рисует на салфетке план города, и половина домов на нём "вот тут жила моя тётка".', 'Draws a town plan on a napkin, and half the houses are "where my aunt lived".'}, nil, 3 },
  },
  gossip = {
    { {'«{o}, говорят, копит на что-то большое. Либо дом, либо побег».', '"They say {o} is saving for something big. A house or an escape."'} },
    { {'«{o} {вспоминал|вспоминала} вас вчера. С уважением. Я {удивился|удивилась} и {запомнил|запомнила}».', '"{o} mentioned you yesterday. With respect. I was surprised and remembered it."'}, 'warm' },
    { {'«У мэра {m} новая шляпа. На какие деньги, спрашивать неловко, поэтому спрашивают все».', '"Mayor {m} has a new hat. It is awkward to ask who paid, so everybody asks."'} },
    { {'«Аптекарь и булочник не разговаривают. С тех пор у одного сиропы горькие, а у другого булки сухие».', '"The chemist and the baker are not speaking. Since then the syrups are bitter and the buns dry."'} },
    { {'«{o} получает письма из города {w}. Толстые. Любовь или счета, вес одинаковый».', '"{o} gets letters from {w}. Thick ones. Love or bills, the weight is the same."'} },
    { {'«Сторож видел привидение. Оно попросило закурить. Теперь спорят, чьё это привидение».', '"The watchman saw a ghost. It asked for a light. Now they argue whose ghost it is."'} },
    { {'«Учительница музыки продала рояль. Соседи скинулись бы и раньше, если бы знали».', '"The music teacher sold her piano. The neighbours would have chipped in earlier had they known."'} },
    { {'«Я сплетен не люблю. Поэтому слушайте один раз и внимательно».', '"I do not like gossip. So listen once and carefully."'}, nil, 6 },
    { {'«Почтальон знает всё, но молчит. Я {знаю|знаю} меньше, зато делюсь».', '"The postman knows everything and is silent. I know less, but I share."'}, nil, 3 },
    { {'«Говорят, вы при деньгах. Я {сказал|сказала}, что вранье. Не благодарите».', '"They say you have money. I said it was a lie. You are welcome."'}, 'rich' },
    { {'«Про вас ходит слух, что сидели. Я ответ{ил|ила}: кто сидел, тот насиделся и ходит».', '"They say you have been inside. I said: whoever sat has sat enough and walks."'}, 'jail' },
    { {'«Скоро опять выборы. Кандидатов видно по чистым ботинкам и внезапной любви к детям».', '"Elections soon. You can tell candidates by clean shoes and a sudden love of children."'} },
    { {'«{o} {продал|продала} корову, а корова вернулась. Теперь это вопрос к юристам».', '"{o} sold a cow and the cow came back. Now it is for the lawyers."'}, 'small' },
    { {'«На заводе недостача: два ведра краски. Зато у директора теперь зелёный забор».', '"Two buckets of paint are missing at the plant. But the director has a green fence now."'}, 'plant' },
  },
  complain = {
    { {'«Понимаю. Мне бы ваши заботы. Нет, подождите, свои я хотя бы знаю».', '"I understand. I wish I had your troubles. No, wait, at least I know my own."'} },
    { {'Слушает, не перебивая. Под конец молча пододвигает вам сахар.', 'Listens without a word and at the end silently moves the sugar towards you.'}, nil, 4 },
    { {'«Это ничего. Вот в позапрошлом году было хуже, а мы и тогда обедали».', '"It is nothing. The year before last was worse, and we had dinner even then."'}, 'old' },
    { {'«Держитесь. Хуже понедельника ещё ничего не придумали, а их уже сколько пережито».', '"Hold on. Nothing worse than Monday has been invented, and look how many we have survived."'} },
    { {'«Знаете, что помогает? Выспаться и никому ничего не доказывать три дня».', '"Do you know what helps? Sleep, and prove nothing to anybody for three days."'}, 'tired' },
    { {'«Деньги придут. Они любят тех, кто без них не плачет при посторонних».', '"Money will come. It likes those who do not cry over it in public."'}, 'poor' },
    { {'«Вот теперь вы местный. Приезжие у нас хвалят, свои жалуются».', '"Now you are one of us. Visitors praise the place, locals complain."'} },
    { {'Вы жаловались двадцать минут. Потом двадцать минут жаловались вам. Ничья.', 'You complained for twenty minutes. Then you were complained to for twenty. A draw.'}, nil, 3 },
    { {'«Станет легче. Не сразу, а между делом, когда забудешь проверить».', '"It will get easier. Not at once, but by the way, when you forget to check."'} },
    { {'«Лечиться надо, а не рассказывать. Рассказывать будете, когда поправитесь».', '"You need treatment, not talk. Talk when you are well."'}, 'ill' },
  },
  praise = {
    { {'«Да ну вас», а сам{|а} поправляет воротник.', '"Oh, come on", and straightens the collar.'} },
    { {'«Правда? Повторите при моём начальнике».', '"Really? Say it again in front of my boss."'} },
    { {'«Спасибо. Мне такого не говорили с тех пор, как я {вырвал|вырвала} зуб без крика».', '"Thank you. Nobody has said such a thing since I had a tooth out without a sound."'} },
    { {'Краснеет, роняет ложку, поднимает, роняет снова.', 'Blushes, drops a spoon, picks it up and drops it again.'} },
    { {'«Вы это всем говорите или я сегодня первый{|}?» Но видно, что приятно.', '"Do you say it to everybody or am I the first today?" But the pleasure shows.'} },
    { {'«Руки как руки». Но показывает их уже с обеих сторон.', '"Hands like hands." But now shows them from both sides.'}, nil, 2 },
    { {'«Наконец-то человек с глазами!»', '"At last a person with eyes!"'}, nil, 5 },
    { {'«Я {запомню|запомню}. У меня таких слов штук шесть, на зиму хватает».', '"I will remember. I have about six such words, enough for the winter."'} },
  },
}
local BAD = {
  work = { {'«Давайте не о работе. Я от неё только что {отмылся|отмылась}».', '"Let us not talk of work. I have just washed it off."'}, {'Зевает так заразительно, что зеваете оба.', 'Yawns so well that you both yawn.'} },
  town = { {'«Город как город. Вы бы ещё про погоду спросили».', '"A town is a town. You might as well ask about the weather."'}, {'«Что тут обсуждать? Окно есть, смотрите».', '"What is there to discuss? There is a window, look."'} },
  gossip = { {'«Я о людях за спиной не говорю. И вам не советую: спина широкая».', '"I do not talk behind backs. Nor should you: the back is broad."'}, {'Смотрит так, что вы вспоминаете срочное дело.', 'Gives you such a look that you remember urgent business.'} },
  complain = { {'«Ой, не надо. Я сюда {пришёл|пришла} веселиться, а не на поминки по вашему настроению».', '"Oh, please. I came to have fun, not to a wake for your mood."'}, {'«Все так живут». Разговор закрылся, как лавка на обед.', '"Everybody lives like that." The talk closed like a shop for lunch.'} },
  praise = { {'«Что вам нужно?» Похвала сделала только хуже.', '"What do you want?" The praise only made it worse.'}, {'Прищуривается: «Вы вчера то же самое говорили лошади».', 'Narrows eyes: "You told the horse the same yesterday."'} },
  life = { {'«Рано вам такое знать. И поздно: мне пора».', '"It is too early for you to know. And too late: I must go."'}, {'«Родил{ся|ась}, работаю. Подробности для своих».', '"I was born, I work. The details are for friends."'} },
}
local JOKE = {
  {'Вы рассказали про мужика, который чинил часы и остался с лишним временем.', 'You told about a man who repaired a clock and had some time left over.'},
  {'Вы рассказали, как лошадь подала в суд на кучера и выиграла овёс.', 'You told how a horse sued the coachman and won the oats.'},
  {'Вы изобразили мэра, который открывает мост ножницами для ногтей.', 'You played the mayor opening a bridge with nail scissors.'},
  {'Вы рассказали про рыбака, у которого рыба росла быстрее, чем врали соседи.', 'You told of a fisherman whose fish grew faster than the neighbours could lie.'},
  {'Вы рассказали, как врач прописал больному покой, а покой оказался занят.', 'You told how a doctor prescribed rest, but rest was taken.'},
  {'Вы рассказали про булочника, который экономил на дырках в бубликах.', 'You told of a baker who saved on the holes in bagels.'},
  {'Вы рассказали, как два глухих договорились о цене и оба остались довольны.', 'You told how two deaf men agreed on a price and both were pleased.'},
  {'Вы рассказали про сторожа, который охранял склад так тихо, что его вынесли вместе со стулом.', 'You told of a watchman so quiet that he was carried out together with his chair.'},
  {'Вы рассказали, как новобранец отдал честь самовару. Самовар был старше по званию.', 'You told how a recruit saluted a samovar. The samovar outranked him.'},
  {'Вы рассказали про бухгалтера, который считал овец и к утру нашёл недостачу.', 'You told of an accountant who counted sheep and found a shortage by morning.'},
  {'Вы рассказали про портного, который сшил костюм на вырост, и клиент вырос не туда.', 'You told of a tailor who made a suit to grow into, and the client grew the other way.'},
  {'Вы рассказали, как поезд опоздал на сутки и пришёл точно по расписанию.', 'You told how a train was a day late and arrived exactly on time.'},
}
local LAUGH = {
  {'Смеётся до слёз и просит повторить для соседа.', 'Laughs to tears and asks you to repeat it for the neighbour.'}, {'Хохочет так, что на кухне падает крышка.', 'Laughs so hard that a lid falls in the kitchen.'},
  {'«Запишу! Где карандаш? Ну вот, забыл{|а}. Давай ещё раз».', '"I will write it down! Where is the pencil? There, forgot it. Once more."'}, {'Хмыкает. От такого человека это овация.', 'Grunts. From such a person it is an ovation.'}, {'Смеётся через минуту, зато всем телом.', 'Laughs a minute later, but with the whole body.'},
}
local SILENCE = {
  {'Тишина. Слышно, как у соседей кипит суп.', 'Silence. You can hear the neighbours\' soup boiling.'}, {'«А потом?» Потом не было. Это и был конец.', '"And then?" There was no then. That was the end.'},
  {'«Знаю. Мне это дед рассказывал. Он тоже не умел».', '"I know it. My grandfather told it. He could not either."'}, {'Вежливо улыбается половиной лица.', 'Smiles politely with half the face.'}, {'«У меня так дядя умер». Неловко вышло.', '"That is how my uncle died." Awkward.'},
}
-- five pages of a life, opened one by one as trust grows; which version, depends on the person
local LIFE = {
  { {'«{Родился|Родилась} я тут, за баней. Дальше двух дней пути не {бывал|бывала}, и ничего, кругозор есть: живу на горке».', '"I was born here, behind the bathhouse. Never been farther than two days away, but I have a wide view: I live on a hill."'},
    {'«Я из города {w}. {Приехал|Приехала} на неделю, лет десять назад».', '"I come from {w}. Came for a week, some ten years ago."'}, {'«Нас у матери было семеро. Меня звали третьим именем, пока не угадают».', '"There were seven of us. Mother called the names in turn until she hit mine."'},
    {'«Отец хотел, чтобы я {стал|стала} музыкантом. У соседей были другие планы».', '"Father wanted me to be a musician. The neighbours had other plans."'} },
  { {'«В молодости {держал|держала} голубей. Улетели все, кроме одного. Тот, видимо, тоже домосед».', '"I kept pigeons when young. All flew away but one. A homebody like me, it seems."'}, {'«{Собираю|Собираю} пуговицы. Не смейтесь: у меня есть адмиральская».', '"I collect buttons. Do not laugh: I have an admiral\'s."'},
    {'«По воскресеньям хожу на реку. Рыба меня знает и не тревожится».', '"On Sundays I go to the river. The fish know me and do not worry."'}, {'«{Пою|Пою} в хоре. В последнем ряду, по просьбе первого».', '"I sing in the choir. In the back row, at the request of the front."'} },
  { {'«Однажды {мог|могла} уехать за море. Билет в кармане, чемодан в руке. И пошёл дождь. До сих пор не знаю, {трус|трусиха} я или {умный|умная}».', '"Once I could have gone overseas. The ticket in my pocket, the case in my hand. And it rained. I still do not know if I was a coward or wise."'},
    {'«Был у меня друг, одолжил денег и пропал. Денег не жалко. Жалко, что он думает, будто жалко».', '"I had a friend who borrowed money and vanished. I do not mind the money. I mind that he thinks I do."'}, {'«Один год мы ели одну репу. С тех пор я {уважаю|уважаю} репу, но издали».', '"One year we ate nothing but turnips. I respect turnips since then, from a distance."'},
    {'«Я {горел|горела}, {тонул|тонула} и один раз {выступал|выступала} на собрании. Собрание страшнее».', '"I have been in a fire, in a flood and once spoke at a meeting. The meeting was worse."'} },
  { {'«Есть {человек|человек}, которому я до сих пор пишу письма. Не отправляю. Почерк стал хороший».', '"There is someone I still write letters to. I do not send them. My handwriting has improved."'}, {'«Брат не разговаривает со мной девять лет. Из-за лестницы. Лестница давно сгнила».', '"My brother has not spoken to me for nine years. Over a ladder. The ladder rotted long ago."'},
    {'«{Боюсь|Боюсь} я одного: что всё уже было, а я {проспал|проспала}».', '"I fear one thing: that it has all happened already and I slept through it."'}, {'«Врач сказал беречься. Я {берегусь|берегусь}: к нему больше не хожу».', '"The doctor told me to take care. I do: I do not go to him any more."'} },
  { {'«Хочу сад. Небольшой, чтобы яблоки падали и никто не считал».', '"I want a garden. A small one, where apples fall and nobody counts them."'}, {'«{Откладываю|Откладываю} на дом у воды. Накоплено на крыльцо. Посижу пока на крыльце».', '"I am saving for a house by the water. I have enough for the porch. I will sit on the porch for now."'},
    {'«Если что со мной случится, кота возьмёшь? Он, правда, уже спрашивал про тебя».', '"If anything happens to me, will you take the cat? He has already asked about you."'}, {'«Скажу как другу: я {счастлив|счастлива}. Только тихо, а то сглазят».', '"I tell you as a friend: I am happy. But quietly, or they will jinx it."'} },
}
local STEP = { 0, 18, 32, 46, 60 }
-- questions with a choice. Answer: text, trust, reply, effects, tempers who like it most, tempers who dislike it
local ASK = {
  { {'«Скажите честно: деньги или покой?»', '"Honestly: money or peace?"'}, {
    { {'Деньги. Покой я тогда куплю','Money. Then I will buy peace'}, 3, {'«Покой не продают. Зато сдают посуточно».', '"Peace is not sold. But it is let by the day."'}, nil, '56', '1' }, { {'Покой','Peace'}, 4, {'«И я так {думал|думала}. Потом протекла крыша».', '"So I thought. Then the roof leaked."'}, { stress = -4 }, '14' }, { {'А вы?','And you?'}, 4, {'«Я? Меня обычно не спрашивают». И рассказывает до вечера.', '"Me? Nobody usually asks." And talks till evening.'}, nil, '3' } } },
  { {'«{o} зовёт меня в долю: разводить уток. Соглашаться?»', '"{o} wants me as a partner: breeding ducks. Shall I agree?"'}, {
    { {'Соглашайтесь, утки не подведут','Agree, ducks never let you down'}, 4, {'Через неделю две утки живут в прихожей. Вам передают яйцо.', 'A week later two ducks live in the hall. You are given an egg.'}, { satiety = 4, mood = 3 }, '15' }, { {'Сначала посчитайте корм','Count the feed first'}, 5, {'Считает. Бледнеет. Благодарит.', 'Counts. Turns pale. Thanks you.'}, { craft = {11, 1} }, '24' }, { {'С партнёрами не связывайтесь','Never take partners'}, 1, {'«Грустно вы живёте. Но, может, и сытно».', '"You live sadly. But perhaps well fed."'}, nil, '4', '15' } } },
  { {'«Одолжите зонт? Верну, когда кончится дождь. Или когда кончится зонт».', '"Lend me an umbrella? I will return it when the rain is over. Or the umbrella."'}, {
    { {'Берите','Take it'}, 7, {'Зонт вернулся через три дня, суше, чем был.', 'The umbrella came back three days later, drier than before.'}, nil, '12' }, { {'Давайте провожу','Let me walk you home'}, 6, {'Промокли оба, зато договорили.', 'You both got soaked but finished the talk.'}, { energy = -4, mood = 5 }, '35' }, { {'Мне самому нужен','I need it myself'}, -2, {'«Справедливо». Уходит под дождь красиво и с укором.', '"Fair." Walks off into the rain beautifully and with reproach.'}, nil, '4' } } },
  { {'«Как по-вашему, {m} честный мэр?»', '"What do you think, is {m} an honest mayor?"'}, {
    { {'Честный, насколько бюджет позволяет','As honest as the budget allows'}, 5, {'Смеётся и оглядывается.', 'Laughs and looks around.'}, nil, '56' }, { {'Ворует, как все','Steals like everybody'}, 2, {'«Тише! Стены у нас тонкие, а уши толстые».', '"Hush! Our walls are thin and the ears are thick."'}, { stress = 2 }, '3', '4' }, { {'Я о политике не говорю','I do not discuss politics'}, 2, {'«Умно. Скучно, но умно».', '"Wise. Dull, but wise."'}, nil, '24' } } },
  { {'«У меня лишний билет в театр. Пьеса грустная, но буфет хороший».', '"I have a spare theatre ticket. A sad play, but a good buffet."'}, {
    { {'Иду!','I am coming!'}, 7, {'Плакали оба: вы над пьесой, {он|она} над ценами.', 'You both wept: you over the play, your friend over the prices.'}, { mood = 8, energy = -6, stress = -5 }, '15' }, { {'Я бы в буфет и сразу домой','I would go to the buffet and straight home'}, 5, {'Так и сделали. Финал знает буфетчица.', 'So you did. The barmaid knows the ending.'}, { satiety = 12, mood = 5 }, '35' }, { {'Не люблю театр','I do not like theatre'}, 0, {'«И он вас, видимо, тоже».', '"And it seems to feel the same."'} } } },
  { {'«Сын хочет бросить школу и пойти в цех. Что ему сказать?»', '"My son wants to leave school for the factory. What shall I tell him?"'}, {
    { {'Пусть доучится, цех никуда не денется','Let him finish, the factory will wait'}, 6, {'Через месяц сын решает задачи вслух, и весь дом знает дроби.', 'A month later the son solves problems aloud and the whole house knows fractions.'}, nil, '14' }, { {'Пусть попробует, руки умнее','Let him try, hands are wiser'}, 4, {'{Он|Она} задумывается: «Вот и отец мой так говорил. Правда, он ошибался».', 'Your friend ponders: "My father said so too. He was wrong, though."'}, nil, '2' }, { {'Не моё дело','None of my business'}, -3, {'«Верно. Я и спрашивал{|а} не про дело».', '"True. I was not asking about business."'} } } },
  { {'«Я тут стихи {написал|написала}. Четыре строки. Прочесть?»', '"I have written a poem. Four lines. Shall I read it?"'}, {
    { {'Читайте!','Do read it!'}, 6, {'Рифма была одна, но искренняя.', 'There was only one rhyme, but a sincere one.'}, { mood = 4 }, '1345' }, { {'Лучше дайте почитать, я глазами','Let me read it myself'}, 4, {'Почерк спас стихи: ничего не разобрать, но красиво.', 'The handwriting saved the poem: unreadable but pretty.'}, nil, '4' }, { {'Только не стихи','Anything but poems'}, -4, {'Листок складывается вчетверо и исчезает навсегда.', 'The sheet is folded in four and vanishes for ever.'}, nil, '2', '15' } } },
  { {'«Потерял{|а} кошелёк. Вы не находили? Коричневый, с дыркой».', '"I have lost my purse. Have you seen it? Brown, with a hole."'}, {
    { {'Помочь поискать','Help to look'}, 8, {'Кошелёк лежал в хлебнице. Почему, не обсуждается.', 'The purse was in the bread bin. Why is not discussed.'}, { energy = -6 }, '126' }, { {'Дать $2 на хлеб','Give $2 for bread'}, 8, {'Берёт, краснеет и записывает долг на стене.', 'Takes it, blushes and writes the debt on the wall.'}, { cash = -2 }, '1' }, { {'Не находил','No, I have not'}, 1, {'«С дыркой, говорю. Может, он сам ушёл».', '"With a hole, I say. Perhaps it left by itself."'} } } },
  { {'«Вот скажите, зачем вы всё это делаете? Встаёте, бежите, считаете».', '"Tell me, why do you do it all? Get up, run, count."'}, {
    { {'Хочу, чтобы что-то осталось','I want something to remain'}, 6, {'Долго молчит. «Хороший ответ. Я {украду|украду}».', 'A long silence. "A good answer. I will steal it."'}, { mood = 3 }, '124' }, { {'Привычка','A habit'}, 4, {'«Вот! И сердце так же».', '"There! The heart does the same."'}, nil, '26' }, { {'Сам иногда думаю','I wonder myself'}, 5, {'Дальше думаете вместе. Легче не стало, но стало веселее.', 'You go on wondering together. Not easier, but merrier.'}, { stress = -6 }, '35' } } },
  { {'«Поможете донести шкаф? Он маленький. На втором этаже станет большим».', '"Will you help me carry a wardrobe? It is small. On the second floor it will be big."'}, {
    { {'Несём','Let us carry it'}, 9, {'Шкаф донесли. Лестница пострадала морально.', 'The wardrobe arrived. The stairs suffered morally.'}, { energy = -14, mood = 3 }, '25' }, { {'Наймём грузчика за $3','Let us hire a porter for $3'}, 6, {'Грузчик поднял шкаф одной рукой и посмотрел на вас обоих.', 'The porter lifted it with one hand and looked at you both.'}, { cash = -3 }, '6' }, { {'Спина болит','My back aches'}, -2, {'«У шкафа тоже». Несёт один{|а}.', '"So does the wardrobe\'s." Carries it alone.'} } } },
  { {'«Правда, что вы ищете богатую невесту? Или жениха. Город спорит».', '"Is it true you are after a rich match? The town is arguing."'}, {
    { {'Ищу умную душу','I am looking for a wise heart'}, 5, {'Завтра об этом знает вся улица. Три души уже обиделись.', 'By tomorrow the street knows. Three hearts are already offended.'}, { mood = 2 }, '16' }, { {'Мне и так хорошо','I am fine as I am'}, 4, {'«Все так говорят. А потом покупают вторую чашку».', '"They all say so. And then buy a second cup."'}, nil, '4' }, { {'Это вы предлагаете?','Is that an offer?'}, 3, {'Кашляет, смеётся, снова кашляет.', 'Coughs, laughs, coughs again.'}, { mood = 5 }, '35', '4' } }, 'alone' },
  { {'«Вы ведь начальник. Почём нынче совесть?»', '"You are a boss. What is the price of a conscience now?"'}, {
    { {'Не продаю','Not for sale'}, 6, {'«Запомним». И правда запоминает.', '"We will remember." And indeed remembers.'}, nil, '124' }, { {'Спрос маленький, держу для себя','Low demand, I keep it for myself'}, 5, {'Смеётся, и пол-улицы теперь повторяет.', 'Laughs, and half the street repeats it.'}, { mood = 3 }, '356' }, { {'Вы о зарплатах? Поговорим','You mean wages? Let us talk'}, 7, {'Разговор вышел дельный. Вы узнали, где у людей жмёт.', 'It was a useful talk. You learned where it hurts.'}, { stress = 3 }, '26' } }, 'boss' },
  { {'«Если бы вы стали мэром, с чего бы начали?»', '"If you became mayor, what would you start with?"'}, {
    { {'С фонарей','With street lamps'}, 5, {'«Темно у нас, это вы верно. Голос мой есть».', '"It is dark here, right. You have my vote."'}, { fame = 1 }, '126' }, { {'С себя: поднял бы зарплату','With myself: a pay rise'}, 4, {'«Хоть кто-то честно!»', '"At last an honest one!"'}, { mood = 3 }, '35' }, { {'Не дай бог','God forbid'}, 3, {'«Вот такие и нужны. Жаль, никогда не соглашаются».', '"Those are the ones we need. A pity they never agree."'}, nil, '4' } } },
  { {'«Врачи велят бросить курить, жена велит бросить врачей. Кого слушать?»', '"Doctors say quit smoking, the wife says quit doctors. Whom shall I obey?"'}, {
    { {'Врачей','The doctors'}, 4, {'«Я {боялся|боялась}, что вы так скажете». Гасит папиросу.', '"I was afraid you would say that." Puts out the cigarette.'}, { craft = {12, 1} }, '2' }, { {'Жену: она ближе','The wife: she is closer'}, 5, {'«И громче», соглашается {он|она}.', '"And louder", your friend agrees.'}, nil, '135' }, { {'Обоих, по очереди','Both, in turn'}, 4, {'По чётным здоровье, по нечётным семья. Система.', 'Health on even days, family on odd ones. A system.'}, nil, '6' } } },
  { {'«Сыграем в шашки? На интерес. Интерес: полдоллара».', '"A game of draughts? For interest. The interest is half a dollar."'}, {
    { {'Играем всерьёз','Play to win'}, 3, {'Партия шла час. Обе стороны объявили себя победителями.', 'The game took an hour. Both sides declared victory.'}, { mood = 5, energy = -3 }, '246' }, { {'Поддаться','Let them win'}, 6, {'Победа так хороша, что вам наливают чаю.', 'The victory is so sweet that you are given tea.'}, { satiety = 5 }, '135' }, { {'Я в азартные не играю','I do not gamble'}, 1, {'«Шашки? Азартные?» Обижаются даже шашки.', '"Draughts? Gambling?" Even the draughts take offence.'} } } },
  { {'«Говорят, будет холодная зима. Вы дрова запасли?»', '"They say the winter will be cold. Have you stocked firewood?"'}, {
    { {'Запас, могу поделиться','I have, I can share'}, 8, {'Вечером у вас меньше дров и больше друзей.', 'By evening you have less wood and more friends.'}, { cash = -2 }, '12' }, { {'Авось не замёрзну','I hope I will not freeze'}, 2, {'«Авось греет хуже берёзы». Даёт два полена.', '"Hope burns worse than birch." Gives you two logs.'}, { mood = 3 }, '35' }, { {'Уеду к теплу','I will go where it is warm'}, 2, {'«Пришлите оттуда лимон».', '"Send us a lemon."'} } }, 'autumn' },
  { {'«Я {решил|решила} уволиться. Завтра. Или начать бегать. Что страшнее?»', '"I have decided to quit. Tomorrow. Or to take up running. Which is scarier?"'}, {
    { {'Не увольняйтесь без запаса','Do not quit without savings'}, 5, {'Считает запас. Запас смотрит в ответ. Решено бегать.', 'Counts the savings. The savings look back. Running it is.'}, nil, '24' }, { {'Увольняйтесь, жизнь одна','Quit, you live once'}, 4, {'Через неделю {он|она} на том же месте, но с гордым видом.', 'A week later at the same place, but with a proud look.'}, nil, '15' }, { {'Бегать вместе?','Shall we run together?'}, 7, {'Добежали до пекарни. Обратно шли.', 'You ran as far as the bakery. And walked back.'}, { energy = -8, health = 1, satiety = 6 }, '35' } } },
  { {'«Угадайте, сколько мне лет».', '"Guess how old I am."'}, {
    { {'Убавить десять','Take off ten years'}, 6, {'«Вы ужасный лжец. Заходите чаще».', '"You are a terrible liar. Come more often."'}, nil, '1356' }, { {'Сказать как есть','Say it as it is'}, 2, {'«Угадали». Температура в комнате падает на градус.', '"Right." The room gets a degree colder.'}, nil, '24' }, { {'Я в этом не разбираюсь','I am no judge'}, 3, {'«Умный ответ. Вы, значит, женаты».', '"A wise answer. So you are married."'} } } },
  { {'«Что бы вы спасли из горящего дома?»', '"What would you save from a burning house?"'}, {
    { {'Людей, потом документы','People, then papers'}, 5, {'«Правильно. Я бы {спас|спасла} варенье и всю жизнь {жалел|жалела}».', '"Right. I would save the jam and regret it all my life."'}, nil, '126' }, { {'Огонь','The fire'}, 5, {'Думает весь вечер. Прощается задумчиво.', 'Thinks all evening. Says goodbye thoughtfully.'}, { mood = 2 }, '45' }, { {'Деньги','Money'}, 2, {'«А вот и честный человек».', '"And here is an honest man."'}, nil, '6', '1' } } },
  { {'«Вы мне вчера приснились. Вы продавали мне моего же кота».', '"I dreamt of you. You were selling me my own cat."'}, {
    { {'И почём?','And for how much?'}, 5, {'«Дорого. Я {торговался|торговалась} до утра и не {выспался|выспалась}».', '"Dear. I bargained till morning and got no sleep."'}, { mood = 4 }, '356' }, { {'Простите','I am sorry'}, 4, {'«Ничего. Кот остался доволен».', '"Never mind. The cat was pleased."'}, nil, '14' }, { {'Сны к деньгам','Dreams mean money'}, 3, {'«К чьим?»', '"Whose?"'}, nil, '2' } } },
  { {'«Я слышал{|а}, вам нелегко. Возьмите пару долларов, отдадите когда-нибудь».', '"I hear it is hard for you. Take a couple of dollars, pay back some day."'}, {
    { {'Взять и поблагодарить','Take it with thanks'}, 2, {'«Только маме моей не говорите».', '"Just do not tell my mother."'}, { cash = 3, mood = 2 } }, { {'Отказаться','Refuse'}, 6, {'«Гордый. Тогда хоть поешьте». И ставит тарелку.', '"Proud. Then at least eat." And puts down a plate.'}, { satiety = 25 }, '24' }, { {'Отработаю','I will work it off'}, 7, {'Вы перекололи дрова. Доллары честные.', 'You chopped the wood. The dollars are honest.'}, { cash = 3, energy = -12 }, '2' } }, 'poor' },
  { {'«Дети спрашивают, откуда берутся деньги. Что вы своим говорите?»', '"Children ask where money comes from. What do you tell yours?"'}, {
    { {'Из работы','From work'}, 4, {'«Я тоже. Они не верят: папа работает, а денег нет».', '"So do I. They do not believe it: daddy works, but there is no money."'}, nil, '2' }, { {'Из терпения','From patience'}, 5, {'«{Запишу|Запишу}. Терпение у меня есть, процентов нет».', '"I will write it down. I have patience but no interest on it."'}, nil, '14' }, { {'От дедушки Мороза','From Father Christmas'}, 5, {'«А налоги от кого?»', '"And who are the taxes from?"'}, { mood = 4 }, '35' } }, 'kids' },
}

-- how each temper takes each topic: 0 badly, 1 so-so, 2 well, 3 loves it
local LIKE = {
  work = { 2, 3, 2, 2, 1, 2 }, town = { 2, 1, 3, 1, 2, 3 }, life = { 3, 2, 3, 0, 2, 2 }, joke = { 2, 1, 2, 1, 3, 2 }, gossip = { 1, 0, 3, 0, 2, 3 }, complain = { 3, 2, 2, 2, 0, 1 }, advice = { 2, 3, 2, 2, 1, 3 }, praise = { 2, 1, 2, 0, 3, 1 },
}
Talk.LIKE = LIKE
local TOPIC = { {'work', {'О работе','About work'}}, {'town', {'О городе','About the town'}}, {'life', {'Расспросить о жизни','Ask about their life'}}, {'joke', {'Пошутить','Tell a joke'}},
  {'gossip', {'Что говорят люди?','What do people say?'}}, {'complain', {'Пожаловаться','Complain'}}, {'advice', {'Спросить совета','Ask for advice'}}, {'praise', {'Сказать приятное','Pay a compliment'}} }
local MOOD = { {'в хорошем духе','in good spirits'}, {'как обычно','as usual'}, {'устаёт','weary'}, {'не в духе','out of sorts'} }

local function key(npc) return npc.cid .. ':' .. npc.name end
function Talk.temper(npc) return npc.tr or 1 end
function Talk.moodOf(npc) local r = roll(npc.cid * 31 + #npc.name * 7 + npc.slot, now() + 77, 10); return r <= 3 and 1 or r <= 7 and 2 or r <= 8 and 3 or 4 end
local function around(npc)
  local t = W.Cities()[npc.cid]
  local e = Civic.econState and Civic.econState(t)
  return { npc = npc, p = V.person, t = t, m = V.current(), heat = V.heat(V.hero), job = V.Jobs and V.Jobs.current, eco = e and e.mult or 1 }
end
local function near(t)
  local best, d = nil, 1e9
  local x, y = W.xy(t.cells[1])
  for i, o in ipairs(W.Cities()) do
    if o ~= t and not o.ghost and o.cells[1] then local a, b = W.xy(o.cells[1]); local q = math.abs(a - x) + math.abs(b - y) + roll(i, now() + 3, 4); if q < d then best, d = o, q end end
  end
  return best
end
function Talk.fill(v, npc)
  local s, t = T(v), W.Cities()[npc.cid]
  if s:find('{o}', 1, true) then
    local o
    for _, q in ipairs(Social.townPeople(npc.cid)) do if q.name ~= npc.name and (not o or dice(2) == 1) then o = q end end
    Talk.other = o and o.name
    s = s:gsub('{o} {([^{}|]*)|([^{}|]*)}', function(a, b) return '{o} ' .. (o and o.fem and b or a) end):gsub('{o}', (o and first(o.name) or L('Сосед','A neighbour')))
  end
  if s:find('{w}', 1, true) then local o = near(t); s = s:gsub('{w}', o and W.title(o) or L('Дальний','Faraway')) end
  s = s:gsub('{h}', first(V.person.name)):gsub('{m}', (Civic.mayor(t):gsub('%%', ''))):gsub('{r}', Hero.craftName(npc.craftId)):gsub('{p}', t.items and t.items[1] and W.product(t, 1) or '')
  return Scene.say({ s, s }, { f = npc.fem, c = npc.cid })
end
-- a line not heard lately, and one that fits the moment is taken first
local function pick(pool, npc, temper)
  local x, fit, any = around(npc), {}, {}
  for _, q in ipairs(pool) do
    local v = type(q[1]) == 'table' and q[1] or q
    local c = v ~= q and q[2]
    if not (c and not IS[c](x)) and not (v ~= q and q[3] and q[3] ~= temper) then
      local w = v[1] or v[2]
      local h = #w * 131 + (w:byte(8) or 0) * 7 + (w:byte(-9) or 0) + (w:byte(14) or 0)
      local old = false
      for _, s in ipairs(Talk.seen) do if s == h then old = true; break end end
      any[#any + 1] = { v, h }
      if not old then fit[#fit + 1] = { v, h }; if c or (v ~= q and q[3]) then fit[#fit + 1] = fit[#fit] end end
    end
  end
  local l = #fit > 0 and fit or any
  if #l == 0 then return '' end
  local g = l[dice(#l)]
  Talk.seen[#Talk.seen + 1] = g[2]
  if #Talk.seen > 60 then table.remove(Talk.seen, 1) end
  return Talk.fill(g[1], npc)
end
Talk.pick = pick

-- advice comes from what is really wrong with the hero and what the town really offers
function Talk.advice(npc)
  local p, x, t = V.person, around(npc), W.Cities()[npc.cid]
  local l = {}
  local function add(ru, en) l[#l + 1] = { ru, en } end
  if (p.illness or 0) > 0 then add('«Вы больны. Сначала врач или лекарство, потом геройство. В обратном порядке бывает один раз».', '"You are ill. First a doctor or medicine, then heroics. The other order works only once."') end
  if (p.stress or 0) > 60 then add('«Нервы у вас натянуты. Баня, прогулка, чай с травами. И ни одного подвига до субботы».', '"Your nerves are tight. A bath, a walk, herbal tea. And no feats till Saturday."') end
  if p.energy < 30 then add('«Ложитесь спать в десять. Открытие простое, а никто не пользуется».', '"Go to bed at ten. A simple discovery, and nobody uses it."') end
  if not x.job then add('«Загляните в "Дела", потом "Работа", и не гордитесь первым местом: с него уходят, а не начинают с него жизнь».', '"Look at Affairs, then Jobs, and do not be proud about the first place: people leave it, they do not start life there."') end
  if x.m >= 9 and V.Items and not V.Items.hasItem(17) and x.heat < 12 then add('«Купите тёплое пальто до морозов. В январе оно стоит столько же, но вы уже кашляете».', '"Buy a warm coat before the frosts. In January it costs the same, but you are already coughing."') end
  if p.housing == 'none' then add('«Снимите угол. Под звёздами красиво, но звёзды не запирают дверь».', '"Rent a room. It is pretty under the stars, but stars do not lock the door."') end
  if p.cash > 600 and not IS.boss(x) then add('«Деньги в кармане худеют. Положите в дело: ларёк небольшой, зато свой».', '"Money in a pocket grows thin. Put it into business: a stall is small but your own."') end
  if x.job and (p.tenure or 0) >= 0 and not p.hasRec then add('«Просите повышение после трёх месяцев и с рекомендацией. Без неё вас слушают вполуха».', '"Ask for promotion after three months and with a recommendation. Without it they listen with half an ear."') end
  if V.Goods then local g = V.Goods.tip(npc.cid); if g then add(g, g) end end
  local w = near(t)
  if w then
    local pay = round((Civic.meanWeeklyWage(w) or 20) * (Civic.econState(w).mult or 1))
    add('«В городе ' .. w.ru .. ' платят около $' .. pay .. ' в неделю. ' .. (w.now > 0 and 'Делают там: ' .. V.lower(W.product(w, 1)) .. '».' or 'Заводов нет, зато тихо».'), '"In ' .. w.en .. ' they pay about $' .. pay .. ' a week."')
    if roll(npc.slot, now(), 2) == 1 then Know.record(w.id, 'jobs', L('около $','about $') .. pay .. L(' в неделю',' a week'), npc.name, false) end
  end
  local q = l[(now() + npc.slot + #Talk.seen) % #l + 1]
  Talk.seen[#Talk.seen + 1] = -now()
  if #Talk.seen > 60 then table.remove(Talk.seen, 1) end
  return L(q[1], q[2])
end

function Talk.open(npc)
  npc.tr = npc.tr or 1
  Social.selectedNpc = npc
  Talk.ask, Talk.said, Talk.list = nil, nil, nil
  Talk.line = pick(HELLO, npc, npc.tr)
  V.err = nil; V.screen = 'talk_npc'
end
Social.openTalk = Talk.open
App.mods.social.openTalk = Talk.open

local function feel(p, mood, stress) p.mood = clamp((p.mood or 60) + mood, 0, 100); p.stress = clamp((p.stress or 0) + stress, 0, 100) end
local function lose(npc, n) local c = Know.addContact(npc.name, npc.role, npc.cid, 0); c.trust = clamp((c.trust or 14) - n, 0, 100) end
-- one exchange of half an hour. Returns the change of trust offered by the topic
function Talk.say(npc, topic)
  local p = V.person
  if p.energy < 4 then V.err = L('Вы слишком устали для разговоров.','You are too tired to talk.'); return false end
  if not V.Week.spend(30) then return false end
  p.energy = max(0, p.energy - 3)
  local tr, md = npc.tr, Talk.moodOf(npc)
  local like = LIKE[topic][tr]
  local k = key(npc)
  if Talk.last[k] == topic and like > 0 then like = like - 1 end -- the same record twice
  Talk.last[k] = topic
  if topic == 'complain' and md == 4 then like = 3 elseif md == 4 and like > 1 then like = like - 1 elseif md == 1 and like == 1 then like = 2 end
  local base = ({ [0] = -2, 4, 7, 10 })[like]
  Talk.said = nil
  if topic == 'joke' then
    local ok = dice(100) <= 30 + (p.stats[5] or 5) * 4 + like * 9 + (V.Goods and V.Goods.bonus('joke') or 0)
    Talk.said = pick(JOKE, npc)
    Talk.line = pick(ok and LAUGH or SILENCE, npc)
    base = ok and 6 + like * 2 or (md == 4 or like == 1) and -2 or 1
    feel(p, ok and 7 or -2, ok and -6 or 2)
  elseif topic == 'life' then
    local n = Talk.known[k] or 0
    if n < 5 and npc.trust >= STEP[n + 1] and (like > 0 or npc.trust >= 25) then
      local set = LIFE[n + 1]
      Talk.known[k] = n + 1
      Talk.line = Talk.fill(set[(roll(npc.cid * 7 + npc.slot, 40 + n, #set))], npc)
      base = 9
    elseif n >= 5 then Talk.line = L('Вы уже знаете эту жизнь почти наизусть. Слушать всё равно приятно.', 'You know this life almost by heart. It is still pleasant to listen.'); base = 4
    else Talk.line = pick(BAD.life, npc); base = n == 0 and 1 or 2 end
    feel(p, 3, -3)
  elseif topic == 'advice' then Talk.line = Talk.advice(npc); feel(p, 2, -2)
  elseif like == 0 then Talk.line = pick(BAD[topic], npc); feel(p, -1, 1)
  else
    local news = topic == 'gossip' and V.Events and V.Events.news
    if news and dice(4) == 1 then Talk.line = L('«Слыхали? ', '"Heard? ') .. news .. L('».', '"') else Talk.line = pick(SAY[topic], npc, tr) end
    if topic == 'complain' then feel(p, 2, -9) else feel(p, 4, -3) end
  end
  if base < 0 then lose(npc, -base)
  else
    local _, fresh = Social.bond(npc, round(base * (1 + (V.Goods and V.Goods.bonus('charm') or 0) / 100)))
    if not fresh then V.err = L('Сегодня вы уже сблизились: дальше просто приятный разговор.', 'You have already grown closer today: the rest is just a pleasant talk.') end
  end
  if topic == 'gossip' and like > 0 and Talk.other and dice(8) == 1 then
    for _, c in ipairs(Know.contacts) do if c.name == Talk.other and c.cid == npc.cid then c.trust = max(0, (c.trust or 14) - 3); Talk.said = L('Разговор дошёл до того, о ком говорили: ','Word reached the person you discussed: ') .. first(c.name) .. L(' -3 к доверию.',' -3 trust.') end end
  end
  Talk.other = nil
  -- now and then the other side asks
  if dice(5) <= 2 and Talk.askDay[k] ~= now() then Talk.askDay[k] = now(); Talk.question(npc) end
  return base
end
function Talk.question(npc, n)
  local x, l = around(npc), {}
  for i, q in ipairs(ASK) do
    if not q[3] or IS[q[3]](x) then local old; for _, s in ipairs(Talk.seen) do old = old or s == 100000 + i end; if not old then l[#l + 1] = i end end
  end
  if n == nil and #l == 0 then return end
  local i = n or l[dice(#l)]
  Talk.seen[#Talk.seen + 1] = 100000 + i
  if #Talk.seen > 60 then table.remove(Talk.seen, 1) end
  Talk.ask = i; Talk.askText = Talk.fill(ASK[i][1], npc)
end
Talk.questions = #ASK
function Talk.answer(npc, k)
  local q = ASK[Talk.ask or 0]; local a = q and q[2][k]
  if not a then return false end
  local p, fx = V.person, a[4]
  if fx and (fx.cash or 0) < 0 and p.cash < -fx.cash then V.err = L('Не хватает денег.', 'Not enough money.'); return false end
  return App.tx(function()
    local n, tr = a[2], tostring(npc.tr)
    if a[5] and a[5]:find(tr, 1, true) then n = n + 3 end
    if a[6] and a[6]:find(tr, 1, true) then n = n - 4 end
    local c = Know.addContact(npc.name, npc.role, npc.cid, 0)
    c.trust = clamp((c.trust or 14) + n, 0, 100)
    local tail = fx and Scene.fx(p, fx, { n = npc.name, f = npc.fem, c = npc.cid }) or ''
    Talk.said = nil
    Talk.line = Talk.fill(a[3], npc) .. ' ' .. L('Доверие ', 'Trust ') .. (n > 0 and '+' or '') .. n .. '. ' .. tail
    Talk.ask = nil
    return true
  end)
end

-- ---------------------------------------------------------------- the screen
local function learn(npc)
  local p = V.person
  if p.energy < 10 then V.err = L('Нужно хотя бы 10 бодрости.','You need at least 10 energy.'); return end
  if p.learnDay == V.elapsed then V.err = L('На сегодня уроков хватит.','Enough lessons for today.'); return end
  if not V.Week.spend(60) then return end
  p.learnDay = V.elapsed; p.energy = max(0, p.energy - 7)
  local lvl = Hero.gainCraft(p, npc.craftId, npc.trust >= 55 and 3 or 2)
  local j = V.Jobs and V.Jobs.current
  if j and j.craftId == npc.craftId then j.weeklyPay = V.Jobs.effectivePay(p, j.basePay, npc.craftId) end
  Social.bond(npc, 5)
  Talk.said = nil
  Talk.line = Hero.craftName(npc.craftId) .. ': ' .. (lvl or Hero.craftLevel(p, npc.craftId)) .. '/100. ' .. ({ L('«Руками запоминай, не головой».', '"Remember it with your hands, not your head."'), L('«Ещё раз. И ещё. Вот теперь почти не стыдно».', '"Again. And again. Now it is almost not a shame."'), L('«Кто тебя так учил? А, это я вчера».', '"Who taught you that? Oh, I did, yesterday."'), L('«Испортил? Хорошо. Это учебная порча, она полезная».', '"Spoiled it? Good. It is educational damage."') })[now() % 4 + 1]
end
local function lunch(npc)
  local p = V.person
  if p.cash < 4 then V.err = L('Нужно $4.','You need $4.'); return end
  if not V.Week.spend(60) then return end
  p.cash = p.cash - 4; p.satiety = clamp((p.satiety or 50) + 32, 0, 100); p.mood = clamp((p.mood or 60) + 7, 0, 100)
  local _, fresh = Social.bond(npc, 13)
  local rent = V.Items and V.Items.weeklyRoomRent(W.Cities()[npc.cid])
  if rent then Know.record(npc.cid, 'rent', '$' .. rent .. L('/нед','/wk'), npc.name, false) end
  Talk.said = nil
  Talk.line = not fresh and L('Ещё один обед. Приятно, но дружба за день не вырастает дважды.', 'Another lunch. Nice, but friendship does not grow twice a day.')
    or ({ L('Суп ели молча, о компоте спорили.', 'You ate the soup in silence and argued about the compote.'), L('Посидели за обедом и обсудили, как живёт город.', 'You shared lunch and talked about how the town lives.'), L('Котлеты оказались разного размера. Большую уступили вам.', 'The cutlets were of different sizes. You got the bigger one.'), L('«Вы платите? Тогда и пирог».', '"You pay? Then a pie as well."') })[now() % 3 + 1]
end
local function help(npc)
  local p = V.person
  if now() - (Social.helpedDay[npc.name] or -99) < 14 then V.err = L('Этот друг недавно вам помог. Подождите пару недель.','This friend helped you recently. Wait a couple of weeks.'); return end
  App.tx(function()
    Social.helpedDay[npc.name] = now(); p.hasRec = true
    if p.cash < 15 then p.cash = p.cash + 12 end
    V.log(L('Друзья','Friends'), npc.name .. L(': дана рекомендация.', ' gave a recommendation.'))
    Talk.said = nil; Talk.line = L('«Для друга не жалко. Замолвлю словечко». Рекомендация у вас.', '"Anything for a friend. I will put in a word for you." You have a recommendation.')
  end)
end
function Talk.give(npc, id)
  local G, p = V.Goods, V.person
  local k = key(npc)
  if now() - (Talk.gift[k] or -99) < 7 then V.err = L('Один подарок в неделю, иначе это уже подкуп.','One present a week, or it looks like a bribe.'); return false end
  local like, price = G.liking(id, npc.tr)
  return App.tx(function()
    if not G.take(id) then return false end
    Talk.gift[k] = now()
    local n = like == 0 and -2 or min(18, round((5 + price ^ 0.5 * 2) * (like == 2 and 1.4 or 0.8)))
    local c = Know.addContact(npc.name, npc.role, npc.cid, 0)
    c.trust = clamp((c.trust or 14) + n, 0, 100)
    Talk.list, Talk.said = nil, nil
    Talk.line = Talk.fill(like == 2 and {'«Это мне? Откуда вы {знали|знали}!» Подарок ставят на видное место и поворачивают к гостям.', '"For me? How did you know!" The present goes to the best place, facing the guests.'}
      or like == 1 and {'«Спасибо, не стоило». По глазам видно: стоило, но можно было и другое.', '"Thank you, you should not have." The eyes say: you should, but perhaps something else.'}
      or {'«А... спасибо». Подарок убирают в шкаф, где уже живут такие же.', '"Oh... thank you." The present goes into a cupboard where others like it live.'}, npc) .. ' ' .. L('Доверие ','Trust ') .. (n > 0 and '+' or '') .. n .. '.'
    if V.Family and V.Family.p and V.Family.p.n == npc.name and n > 0 then V.Family.p.love = clamp(V.Family.p.love + fl(n / 2), 0, 100) end
    return true
  end)
end

local function draw()
  local npc, p = Social.selectedNpc, V.person
  if not npc or not p then V.screen = 'place'; return end
  npc.trust = Social.findTrust(npc.cid, npc.name); npc.tr = npc.tr or 1
  local md = Talk.moodOf(npc)
  V.header(npc.name, npc.age .. L(' л. · ',' y · ') .. npc.role)
  V.card(8, 68, 116, 132)
  V.Face.who(11, 75, 1.1, npc, md == 1 and 1 or md == 4 and 2 or nil)
  V.bold(134, 72, Social.friendTier(npc.trust), 220, 20); V.text(360, 75, npc.trust .. '/100', 106, 17, true)
  V.box(134, 100, 332, 12); V.ink(136, 102, fl(328 * clamp(npc.trust, 0, 100) / 100), 8)
  V.text(134, 120, npc.trait, 332, 18); V.text(134, 145, L('Сегодня ','Today ') .. T(MOOD[md]), 332, 17)
  V.text(134, 170, npc.place .. L(' · узнали о жизни: ',' · known of their life: ') .. (Talk.known[key(npc)] or 0) .. '/5', 332, 16)
  local y = 210
  if Talk.said then y = V.wrap(Talk.said, y, 448, 22, 3) + 4 end
  if Talk.line then y = V.wrap(Talk.line, y, 448, 25, Talk.said and 4 or 6) + 4 end
  if Talk.ask then
    y = V.wrap(Talk.askText, max(y + 4, 300), 448, 26, 5) + 10
    for k, a in ipairs(ASK[Talk.ask][2]) do V.btn(8, y, 464, 58, T(a[1]), function() Talk.answer(npc, k) end); y = y + 64 end
    V.bottom(function() Talk.ask = nil end); return
  end
  if Talk.list then
    local l = V.Goods.gifts()
    V.bold(16, 366, L('Что подарить?','What to give?'), 448, 20)
    if #l == 0 then V.wrap(L('Дарить нечего. Конфеты, цветы, книги и безделушки продают в магазинах, в каждом городе свои.', 'Nothing to give. Sweets, flowers, books and trifles are sold in shops, each town has its own.'), 396, 448, 25) end
    for k = 1, min(8, #l) do local d = V.Items.def(l[k]); V.btn(8 + (k - 1) % 2 * 236, 396 + fl((k - 1) / 2) * 58, 228, 52, L(d[2], d[3]), function() Talk.give(npc, l[k]) end) end
    V.bottom(function() Talk.list = nil end); return
  end
  y = 366
  V.text(16, y - 2, L('Разговор, полчаса:','Talk, half an hour:'), 448, 16)
  for k, q in ipairs(TOPIC) do V.btn(8 + (k - 1) % 2 * 236, y + 19 + fl((k - 1) / 2) * 49, 228, 44, T(q[2]), function() Talk.say(npc, q[1]) end) end
  y = y + 219
  local acts = { { L('Учиться ремеслу','Learn the trade'), learn }, { L('Обед · $4, 1 ч','Lunch · $4, 1 h'), lunch } }
  if V.Goods then acts[#acts + 1] = { L('Подарить...','Give a present...'), function() Talk.list = true end } end
  if npc.trust >= 55 then acts[#acts + 1] = { L('Просить помощи','Ask for help'), help } end
  local F = V.Family
  if F and F.p and F.p.n == npc.name then acts[#acts + 1] = { L('Семья','Family'), V.go('family') }
  elseif F and F.canCourt(npc) then acts[#acts + 1] = { L('Свидание · 2 ч, $4','Date · 2 h, $4'), function() F.court(npc) end } end
  local w = #acts > 4 and 152 or 228
  local per = #acts > 4 and 3 or 2
  for k, a in ipairs(acts) do V.btn(8 + (k - 1) % per * (w + 4 + (per == 2 and 4 or 0)), y + fl((k - 1) / per) * 49, w, 44, a[1], function() a[2](npc) end) end
  V.bottom(function() V.open('place', 3) end)
end

-- several wordings for each request of a friend: 1 loan, 2 deposit, 3 repairs, 4 moving, 5 shift, 6 reputation
local REQ = {
  { {'«{h}, я не умею просить, поэтому скажу быстро: нужно ${a}. Дочь кашляет третью неделю, врач без денег только сочувствует. Верну через две недели».', '"{h}, I am bad at asking, so quickly: I need ${a}. My daughter has coughed for three weeks and the doctor without money only sympathises. I will repay in two weeks."'},
    {'Пришёл ночью, мнёт шапку. «Зубы. Все сразу. ${a}, и я снова человек. Отдам через две недели, не зубами».', 'Comes at night, crumpling a hat. "Teeth. All at once. ${a} and I am human again. I will pay back in two weeks, not in teeth."'},
    {'«Корова заболела, а она у нас кормилица и характер. На ветеринара нужно ${a}, через две недели рассчитаюсь».', '"The cow is ill, and she is our breadwinner. The vet wants ${a}, I will settle in two weeks."'} },
  { {'«Хозяин выставил чемодан на лестницу. Чемодан не жалуется, а я не хочу. Нужен залог ${a} на две недели».', '"The landlord put my case on the stairs. The case does not complain, but I would rather not. I need a ${a} deposit for two weeks."'},
    {'«Ломбард держит мои инструменты, без них я просто человек в фартуке. ${a}, и выкуплю. Поручишься?»', '"The pawnshop holds my tools, and without them I am just a man in an apron. ${a} and I redeem them. Will you vouch?"'} },
  { {'«Ночью съехала крыша. В прямом смысле: лежит в огороде. Один выходной, четыре руки и ${a} на гвозди».', '"The roof slid off last night. Literally: it is in the garden. One day off, four hands and ${a} for nails."'},
    {'«Печь развалилась, дети спят в шубах. Кирпич есть, глина есть, нужны руки и ${a} на трубу».', '"The stove fell apart, the children sleep in coats. There is brick and clay, I need hands and ${a} for the pipe."'} },
  { {'«Тёща переезжает. Вещей три воза, и каждый горшок "осторожно, это память". Нужны руки и ${a} на телегу».', '"My mother-in-law is moving. Three carts, and every pot is a memory. I need hands and ${a} for a cart."'},
    {'«Купил пианино. Дёшево, потому что четвёртый этаж. ${a} на ремни и водку грузчикам, и поможешь нести?»', '"I bought a piano. Cheap, because of the fourth floor. ${a} for straps and the porters, and will you help carry it?"'} },
  { {'«Завтра у сына экзамен, а у меня смена. Постоишь за меня? Терять тебе ${a}, мне сына».', '"My son has an exam tomorrow and I have a shift. Will you stand in? It costs you ${a}, me a son."'},
    {'«Меня позвали свидетелем на свадьбу, а мастер говорит: "Женитесь в воскресенье". Подмени, а? Это ${a} твоих».', '"I am to be a witness at a wedding, and the foreman says: marry on Sunday. Stand in for me? It is ${a} of yours."'} },
  {},
}
function Talk.request(req, desc)
  local l = REQ[req.tpl or 0]
  if not l or #l == 0 then return desc end
  local k = (#req.name + (Social.lastReqDay or 0)) % (#l + 1)
  if k == 0 then return desc end
  local s = T(l[k]):gsub('{h}', first(V.person.name)):gsub('{a}', tostring(req.amt))
  return Scene.say({ s, s }, {})
end
Talk.pools = { HELLO = HELLO, SAY = SAY, BAD = BAD, JOKE = JOKE, LAUGH = LAUGH, SILENCE = SILENCE, LIFE = LIFE, ASK = ASK, REQ = REQ }

local function reset() Talk.askDay = {}; Talk.seen, Talk.known, Talk.gift, Talk.last, Talk.ask, Talk.line, Talk.said, Talk.list = {}, {}, {}, {}, nil, nil, nil, nil end
App.reg('talk', {
  reset = reset,
  week_end = function() for k, d in pairs(Talk.gift) do if now() - d > 30 then Talk.gift[k] = nil end end; Talk.askDay = {} end,
  extra = function() return { s = Talk.seen, k = Talk.known, g = Talk.gift } end,
  setExtra = function(x) reset(); Talk.seen, Talk.known, Talk.gift = x.s or {}, x.k or {}, x.g or {} end,
  screens = { talk_npc = draw },
})
