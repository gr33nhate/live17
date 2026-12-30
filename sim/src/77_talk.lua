-- People and talk. The person's page and the conversation are those of the old game (src/29_talk.lua, 03b_social.lua,
-- the requests of 61_friend.lua): the greeting, eight topics, six tempers and the mood of the day, five pages of a
-- life, jokes, questions asked back, lessons, presents, favours and friends who come to ask. The words are carried
-- over as they were; what they change is turned into the things of this world: closeness is `rel` of a person in
-- h.pp, a dollar of the old game is forty cents, nerves are the mood, a craft is the one `skill`.
-- One exchange is one act of time: the first of the day with a person is the `talk` act, the next ones `chat`.
-- All the words lie in the data section (S.data): a pool of lines or a page is read when it is needed.
local S = Sim
local L, K, W, Town, Hero, A, U, P, Scene = S.L, S.K, S.W, S.Town, S.Hero, S.A, S.U, S.People, S.Scene
local scr = U.screens
local clamp, max, min = S.clamp, math.max, math.min
local RATE = S.Story and S.Story.RATE or 40
local Tk = {}
S.Talk = Tk
local function T(v) return L(v[1], v[2]) end
local function sums(s) return (s:gsub('%$(%d+)', function(n) return S.money(tonumber(n) * RATE) end)) end
-- what is on the screen of the talk now: not kept in the save
local C = {}
-- what is kept: lines heard lately, who owes the hero, when somebody last came to ask
local function mem()
  local st = S.st
  if not st.talk then st.talk = { seen = {}, owed = {}, used = {}, reqDay = -40, reqTpl = 0, palNext = st.day + 90 } end
  return st.talk
end
-- The words. In a line: {h} hero, {o} another townsman, {w} another town, {m} mayor, {r} the work of the person,
-- {p} the works of the town; {он|она} the person, <он|она> the hero.
-- A pool: { line, when it may be said, the temper it belongs to }. ask: the question, then answers { label, closeness,
-- reply, effects, tempers who like it most, tempers who dislike it }. req: the request, full help, the compromise,
-- the diary line, other wordings. p_: a page of a close friend: title, text, three answers read by palDo below.
local D = S.data({
  hello = {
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
  },
  work = {
    { {'«{r}: звучит просто, пока не попробуешь. Первый год я больше {портил|портила}, чем {делал|делала}».', '"{r}: it sounds simple until you try. The first year I spoiled more than I made."'} },
    { {'«Хороший инструмент стоит половины мастера. Вторую половину ищут всю жизнь».', '"A good tool is half the master. People look for the other half all their lives."'}, false, 2 },
    { {'«Начальник сказал: "Сделай как для себя". Я {сделал|сделала}. Теперь он хочет как для людей».', '"The boss said: do it as for yourself. I did. Now he wants it as for people."'} },
    { {'«В деле главное не спешить. Спешит у нас только обед».', '"The main thing is not to hurry. Only lunch hurries here."'}, false, 2 },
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
    { {'Показывает мозоль и рассказывает её биографию.', 'Shows a callus and tells its biography.'}, false, 3 },
    { {'«Делаю. Получается. Что тут рассказывать».', '"I do it. It works. What is there to tell."'}, false, 4 },
  },
  town = {
    { {'«Мэр {m} обещает мостить улицы. Улицы ждут уже вежливо, без надежды».', '"Mayor {m} promises to pave the streets. They are waiting politely, without hope."'} },
    { {'«{c} город небольшой: чихнёшь на рынке, на вокзале желают здоровья».', '"{c} is small: sneeze at the market and they bless you at the station."'}, 'small' },
    { {'«В большом городе все спешат. Я однажды {пошёл|пошла} медленно, меня приняли за памятник».', '"In a big city everybody hurries. I once walked slowly and was taken for a monument."'}, 'large' },
    { {'«Завод гудит в шесть. Петухи обиделись и перешли на семь».', '"The plant hoots at six. The roosters took offence and moved to seven."'}, 'plant' },
    { {'«У нас всё есть: школа, баня и спор, что важнее».', '"We have everything: a school, a bathhouse and an argument which matters more."'} },
    { {'«Лавка у площади обвешивает честно: всех одинаково».', '"The shop on the square gives short weight fairly: the same to everybody."'} },
    { {'«Раньше тут было болото. Теперь улица Болотная. Развитие налицо».', '"There used to be a bog here. Now it is Bog Street. Progress is plain."'}, 'old' },
    { {'«В ратуше новая дверь. Старая скрипела, и было слышно, кто выходит недовольный».', '"The town hall has a new door. The old one creaked and you could hear who left unhappy."'}, false, 6 },
    { {'«Если хотите понять {c}, постойте утром в очереди за хлебом. Только не спорьте».', '"To understand {c}, stand in the morning bread queue. But do not argue."'} },
    { {'«Город {w}? Бывали там. Кормят хорошо, мостовая плохая, люди наоборот».', '"{w}? We have been there. Good food, bad pavement, and people the other way round."'} },
    { {'«В лавках каждый месяц другой привоз. Хорошее разбирают к десятому числу, остальное лежит с достоинством».', '"The shops get new goods every month. The good things go by the tenth, the rest lie with dignity."'} },
    { {'«Сейчас всё дорожает. Даже бесплатные советы стали длиннее».', '"Everything is getting dearer. Even free advice has grown longer."'}, 'crisis' },
    { {'«Город растёт. Вчера {заблудился|заблудилась} по дороге домой и {гордился|гордилась}».', '"The town is growing. Yesterday I got lost on my way home and felt proud."'}, 'boom' },
    { {'«Не в обиду господину мэру, но фонарь у моего дома светит только своим».', '"No offence to the mayor, but the lamp by my house shines for its own people only."'}, 'mayor' },
    { {'«Летом тут хорошо. Зимой тоже хорошо, но это надо уметь».', '"It is good here in summer. In winter too, but that takes skill."'}, 'summer' },
    { {'«По осени у нас две дороги: размытая и та, по которой все ездят в обход».', '"In autumn we have two roads: the washed-out one and the detour."'}, 'autumn' },
    { {'«Ничего город. Тихо». Это была длинная речь.', '"Not a bad town. Quiet." That was a long speech.'}, false, 4 },
    { {'Рисует на салфетке план города, и половина домов на нём "вот тут жила моя тётка".', 'Draws a town plan on a napkin, and half the houses are "where my aunt lived".'}, false, 3 },
  },
  gossip = {
    { {'«{o}, говорят, копит на что-то большое. Либо дом, либо побег».', '"They say {o} is saving for something big. A house or an escape."'} },
    { {'«{o} {вспоминал|вспоминала} вас вчера. С уважением. Я {удивился|удивилась} и {запомнил|запомнила}».', '"{o} mentioned you yesterday. With respect. I was surprised and remembered it."'}, 'warm' },
    { {'«У мэра {m} новая шляпа. На какие деньги, спрашивать неловко, поэтому спрашивают все».', '"Mayor {m} has a new hat. It is awkward to ask who paid, so everybody asks."'} },
    { {'«Аптекарь и булочник не разговаривают. С тех пор у одного сиропы горькие, а у другого булки сухие».', '"The chemist and the baker are not speaking. Since then the syrups are bitter and the buns dry."'} },
    { {'«{o} получает письма из города {w}. Толстые. Любовь или счета, вес одинаковый».', '"{o} gets letters from {w}. Thick ones. Love or bills, the weight is the same."'} },
    { {'«Сторож видел привидение. Оно попросило закурить. Теперь спорят, чьё это привидение».', '"The watchman saw a ghost. It asked for a light. Now they argue whose ghost it is."'} },
    { {'«Учительница музыки продала рояль. Соседи скинулись бы и раньше, если бы знали».', '"The music teacher sold her piano. The neighbours would have chipped in earlier had they known."'} },
    { {'«Я сплетен не люблю. Поэтому слушайте один раз и внимательно».', '"I do not like gossip. So listen once and carefully."'}, false, 6 },
    { {'«Почтальон знает всё, но молчит. Я {знаю|знаю} меньше, зато делюсь».', '"The postman knows everything and is silent. I know less, but I share."'}, false, 3 },
    { {'«Говорят, вы при деньгах. Я {сказал|сказала}, что вранье. Не благодарите».', '"They say you have money. I said it was a lie. You are welcome."'}, 'rich' },
    { {'«Про вас ходит слух, что сидели. Я ответ{ил|ила}: кто сидел, тот насиделся и ходит».', '"They say you have been inside. I said: whoever sat has sat enough and walks."'}, 'jail' },
    { {'«Скоро опять выборы. Кандидатов видно по чистым ботинкам и внезапной любви к детям».', '"Elections soon. You can tell candidates by clean shoes and a sudden love of children."'} },
    { {'«{o} {продал|продала} корову, а корова вернулась. Теперь это вопрос к юристам».', '"{o} sold a cow and the cow came back. Now it is for the lawyers."'}, 'small' },
    { {'«На заводе недостача: два ведра краски. Зато у директора теперь зелёный забор».', '"Two buckets of paint are missing at the plant. But the director has a green fence now."'}, 'plant' },
  },
  complain = {
    { {'«Понимаю. Мне бы ваши заботы. Нет, подождите, свои я хотя бы знаю».', '"I understand. I wish I had your troubles. No, wait, at least I know my own."'} },
    { {'Слушает, не перебивая. Под конец молча пододвигает вам сахар.', 'Listens without a word and at the end silently moves the sugar towards you.'}, false, 4 },
    { {'«Это ничего. Вот в позапрошлом году было хуже, а мы и тогда обедали».', '"It is nothing. The year before last was worse, and we had dinner even then."'}, 'old' },
    { {'«Держитесь. Хуже понедельника ещё ничего не придумали, а их уже сколько пережито».', '"Hold on. Nothing worse than Monday has been invented, and look how many we have survived."'} },
    { {'«Знаете, что помогает? Выспаться и никому ничего не доказывать три дня».', '"Do you know what helps? Sleep, and prove nothing to anybody for three days."'}, 'tired' },
    { {'«Деньги придут. Они любят тех, кто без них не плачет при посторонних».', '"Money will come. It likes those who do not cry over it in public."'}, 'poor' },
    { {'«Вот теперь вы местный. Приезжие у нас хвалят, свои жалуются».', '"Now you are one of us. Visitors praise the place, locals complain."'} },
    { {'Вы жаловались двадцать минут. Потом двадцать минут жаловались вам. Ничья.', 'You complained for twenty minutes. Then you were complained to for twenty. A draw.'}, false, 3 },
    { {'«Станет легче. Не сразу, а между делом, когда забудешь проверить».', '"It will get easier. Not at once, but by the way, when you forget to check."'} },
    { {'«Лечиться надо, а не рассказывать. Рассказывать будете, когда поправитесь».', '"You need treatment, not talk. Talk when you are well."'}, 'ill' },
  },
  praise = {
    { {'«Да ну вас», а сам{|а} поправляет воротник.', '"Oh, come on", and straightens the collar.'} },
    { {'«Правда? Повторите при моём начальнике».', '"Really? Say it again in front of my boss."'} },
    { {'«Спасибо. Мне такого не говорили с тех пор, как я {вырвал|вырвала} зуб без крика».', '"Thank you. Nobody has said such a thing since I had a tooth out without a sound."'} },
    { {'Краснеет, роняет ложку, поднимает, роняет снова.', 'Blushes, drops a spoon, picks it up and drops it again.'} },
    { {'«Вы это всем говорите или я сегодня первый{|}?» Но видно, что приятно.', '"Do you say it to everybody or am I the first today?" But the pleasure shows.'} },
    { {'«Руки как руки». Но показывает их уже с обеих сторон.', '"Hands like hands." But now shows them from both sides.'}, false, 2 },
    { {'«Наконец-то человек с глазами!»', '"At last a person with eyes!"'}, false, 5 },
    { {'«Я {запомню|запомню}. У меня таких слов штук шесть, на зиму хватает».', '"I will remember. I have about six such words, enough for the winter."'} },
  },
  bad = {
  work = { {'«Давайте не о работе. Я от неё только что {отмылся|отмылась}».', '"Let us not talk of work. I have just washed it off."'}, {'Зевает так заразительно, что зеваете оба.', 'Yawns so well that you both yawn.'} },
  town = { {'«Город как город. Вы бы ещё про погоду спросили».', '"A town is a town. You might as well ask about the weather."'}, {'«Что тут обсуждать? Окно есть, смотрите».', '"What is there to discuss? There is a window, look."'} },
  gossip = { {'«Я о людях за спиной не говорю. И вам не советую: спина широкая».', '"I do not talk behind backs. Nor should you: the back is broad."'}, {'Смотрит так, что вы вспоминаете срочное дело.', 'Gives you such a look that you remember urgent business.'} },
  complain = { {'«Ой, не надо. Я сюда {пришёл|пришла} веселиться, а не на поминки по вашему настроению».', '"Oh, please. I came to have fun, not to a wake for your mood."'}, {'«Все так живут». Разговор закрылся, как лавка на обед.', '"Everybody lives like that." The talk closed like a shop for lunch.'} },
  praise = { {'«Что вам нужно?» Похвала сделала только хуже.', '"What do you want?" The praise only made it worse.'}, {'Прищуривается: «Вы вчера то же самое говорили лошади».', 'Narrows eyes: "You told the horse the same yesterday."'} },
  life = { {'«Рано вам такое знать. И поздно: мне пора».', '"It is too early for you to know. And too late: I must go."'}, {'«Родил{ся|ась}, работаю. Подробности для своих».', '"I was born, I work. The details are for friends."'} },
  },
  joke = {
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
  },
  laugh = {
  {'Смеётся до слёз и просит повторить для соседа.', 'Laughs to tears and asks you to repeat it for the neighbour.'}, {'Хохочет так, что на кухне падает крышка.', 'Laughs so hard that a lid falls in the kitchen.'},
  {'«Запишу! Где карандаш? Ну вот, забыл{|а}. Давай ещё раз».', '"I will write it down! Where is the pencil? There, forgot it. Once more."'}, {'Хмыкает. От такого человека это овация.', 'Grunts. From such a person it is an ovation.'}, {'Смеётся через минуту, зато всем телом.', 'Laughs a minute later, but with the whole body.'},
  },
  silence = {
  {'Тишина. Слышно, как у соседей кипит суп.', 'Silence. You can hear the neighbours\' soup boiling.'}, {'«А потом?» Потом не было. Это и был конец.', '"And then?" There was no then. That was the end.'},
  {'«Знаю. Мне это дед рассказывал. Он тоже не умел».', '"I know it. My grandfather told it. He could not either."'}, {'Вежливо улыбается половиной лица.', 'Smiles politely with half the face.'}, {'«У меня так дядя умер». Неловко вышло.', '"That is how my uncle died." Awkward.'},
  },
  life1 = { {'«{Родился|Родилась} я тут, за баней. Дальше двух дней пути не {бывал|бывала}, и ничего, кругозор есть: живу на горке».', '"I was born here, behind the bathhouse. Never been farther than two days away, but I have a wide view: I live on a hill."'},
    {'«Я из города {w}. {Приехал|Приехала} на неделю, лет десять назад».', '"I come from {w}. Came for a week, some ten years ago."'}, {'«Нас у матери было семеро. Меня звали третьим именем, пока не угадают».', '"There were seven of us. Mother called the names in turn until she hit mine."'},
    {'«Отец хотел, чтобы я {стал|стала} музыкантом. У соседей были другие планы».', '"Father wanted me to be a musician. The neighbours had other plans."'} },
  life2 = { {'«В молодости {держал|держала} голубей. Улетели все, кроме одного. Тот, видимо, тоже домосед».', '"I kept pigeons when young. All flew away but one. A homebody like me, it seems."'}, {'«{Собираю|Собираю} пуговицы. Не смейтесь: у меня есть адмиральская».', '"I collect buttons. Do not laugh: I have an admiral\'s."'},
    {'«По воскресеньям хожу на реку. Рыба меня знает и не тревожится».', '"On Sundays I go to the river. The fish know me and do not worry."'}, {'«{Пою|Пою} в хоре. В последнем ряду, по просьбе первого».', '"I sing in the choir. In the back row, at the request of the front."'} },
  life3 = { {'«Однажды {мог|могла} уехать за море. Билет в кармане, чемодан в руке. И пошёл дождь. До сих пор не знаю, {трус|трусиха} я или {умный|умная}».', '"Once I could have gone overseas. The ticket in my pocket, the case in my hand. And it rained. I still do not know if I was a coward or wise."'},
    {'«Был у меня друг, одолжил денег и пропал. Денег не жалко. Жалко, что он думает, будто жалко».', '"I had a friend who borrowed money and vanished. I do not mind the money. I mind that he thinks I do."'}, {'«Один год мы ели одну репу. С тех пор я {уважаю|уважаю} репу, но издали».', '"One year we ate nothing but turnips. I respect turnips since then, from a distance."'},
    {'«Я {горел|горела}, {тонул|тонула} и один раз {выступал|выступала} на собрании. Собрание страшнее».', '"I have been in a fire, in a flood and once spoke at a meeting. The meeting was worse."'} },
  life4 = { {'«Есть {человек|человек}, которому я до сих пор пишу письма. Не отправляю. Почерк стал хороший».', '"There is someone I still write letters to. I do not send them. My handwriting has improved."'}, {'«Брат не разговаривает со мной девять лет. Из-за лестницы. Лестница давно сгнила».', '"My brother has not spoken to me for nine years. Over a ladder. The ladder rotted long ago."'},
    {'«{Боюсь|Боюсь} я одного: что всё уже было, а я {проспал|проспала}».', '"I fear one thing: that it has all happened already and I slept through it."'}, {'«Врач сказал беречься. Я {берегусь|берегусь}: к нему больше не хожу».', '"The doctor told me to take care. I do: I do not go to him any more."'} },
  life5 = { {'«Хочу сад. Небольшой, чтобы яблоки падали и никто не считал».', '"I want a garden. A small one, where apples fall and nobody counts them."'}, {'«{Откладываю|Откладываю} на дом у воды. Накоплено на крыльцо. Посижу пока на крыльце».', '"I am saving for a house by the water. I have enough for the porch. I will sit on the porch for now."'},
    {'«Если что со мной случится, кота возьмёшь? Он, правда, уже спрашивал про тебя».', '"If anything happens to me, will you take the cat? He has already asked about you."'}, {'«Скажу как другу: я {счастлив|счастлива}. Только тихо, а то сглазят».', '"I tell you as a friend: I am happy. But quietly, or they will jinx it."'} },
  ask1 = { {'«Скажите честно: деньги или покой?»', '"Honestly: money or peace?"'}, { { {'Деньги. Покой я тогда куплю','Money. Then I will buy peace'}, 3, {'«Покой не продают. Зато сдают посуточно».', '"Peace is not sold. But it is let by the day."'}, false, '56', '1' }, { {'Покой','Peace'}, 4, {'«И я так {думал|думала}. Потом протекла крыша».', '"So I thought. Then the roof leaked."'}, { stress = -4 }, '14' }, { {'А вы?','And you?'}, 4, {'«Я? Меня обычно не спрашивают». И рассказывает до вечера.', '"Me? Nobody usually asks." And talks till evening.'}, false, '3' } } },
  ask2 = { {'«{o} зовёт меня в долю: разводить уток. Соглашаться?»', '"{o} wants me as a partner: breeding ducks. Shall I agree?"'}, { { {'Соглашайтесь, утки не подведут','Agree, ducks never let you down'}, 4, {'Через неделю две утки живут в прихожей. Вам передают яйцо.', 'A week later two ducks live in the hall. You are given an egg.'}, { satiety = 4, mood = 3 }, '15' }, { {'Сначала посчитайте корм','Count the feed first'}, 5, {'Считает. Бледнеет. Благодарит.', 'Counts. Turns pale. Thanks you.'}, { craft = {11, 1} }, '24' }, { {'С партнёрами не связывайтесь','Never take partners'}, 1, {'«Грустно вы живёте. Но, может, и сытно».', '"You live sadly. But perhaps well fed."'}, false, '4', '15' } } },
  ask3 = { {'«Одолжите зонт? Верну, когда кончится дождь. Или когда кончится зонт».', '"Lend me an umbrella? I will return it when the rain is over. Or the umbrella."'}, { { {'Берите','Take it'}, 7, {'Зонт вернулся через три дня, суше, чем был.', 'The umbrella came back three days later, drier than before.'}, false, '12' }, { {'Давайте провожу','Let me walk you home'}, 6, {'Промокли оба, зато договорили.', 'You both got soaked but finished the talk.'}, { energy = -4, mood = 5 }, '35' }, { {'Мне самому нужен','I need it myself'}, -2, {'«Справедливо». Уходит под дождь красиво и с укором.', '"Fair." Walks off into the rain beautifully and with reproach.'}, false, '4' } } },
  ask4 = { {'«Как по-вашему, {m} честный мэр?»', '"What do you think, is {m} an honest mayor?"'}, { { {'Честный, насколько бюджет позволяет','As honest as the budget allows'}, 5, {'Смеётся и оглядывается.', 'Laughs and looks around.'}, false, '56' }, { {'Ворует, как все','Steals like everybody'}, 2, {'«Тише! Стены у нас тонкие, а уши толстые».', '"Hush! Our walls are thin and the ears are thick."'}, { stress = 2 }, '3', '4' }, { {'Я о политике не говорю','I do not discuss politics'}, 2, {'«Умно. Скучно, но умно».', '"Wise. Dull, but wise."'}, false, '24' } } },
  ask5 = { {'«У меня лишний билет в театр. Пьеса грустная, но буфет хороший».', '"I have a spare theatre ticket. A sad play, but a good buffet."'}, { { {'Иду!','I am coming!'}, 7, {'Плакали оба: вы над пьесой, {он|она} над ценами.', 'You both wept: you over the play, your friend over the prices.'}, { mood = 8, energy = -6, stress = -5 }, '15' }, { {'Я бы в буфет и сразу домой','I would go to the buffet and straight home'}, 5, {'Так и сделали. Финал знает буфетчица.', 'So you did. The barmaid knows the ending.'}, { satiety = 12, mood = 5 }, '35' }, { {'Не люблю театр','I do not like theatre'}, 0, {'«И он вас, видимо, тоже».', '"And it seems to feel the same."'} } } },
  ask6 = { {'«Сын хочет бросить школу и пойти в цех. Что ему сказать?»', '"My son wants to leave school for the factory. What shall I tell him?"'}, { { {'Пусть доучится, цех никуда не денется','Let him finish, the factory will wait'}, 6, {'Через месяц сын решает задачи вслух, и весь дом знает дроби.', 'A month later the son solves problems aloud and the whole house knows fractions.'}, false, '14' }, { {'Пусть попробует, руки умнее','Let him try, hands are wiser'}, 4, {'{Он|Она} задумывается: «Вот и отец мой так говорил. Правда, он ошибался».', 'Your friend ponders: "My father said so too. He was wrong, though."'}, false, '2' }, { {'Не моё дело','None of my business'}, -3, {'«Верно. Я и спрашивал{|а} не про дело».', '"True. I was not asking about business."'} } } },
  ask7 = { {'«Я тут стихи {написал|написала}. Четыре строки. Прочесть?»', '"I have written a poem. Four lines. Shall I read it?"'}, { { {'Читайте!','Do read it!'}, 6, {'Рифма была одна, но искренняя.', 'There was only one rhyme, but a sincere one.'}, { mood = 4 }, '1345' }, { {'Лучше дайте почитать, я глазами','Let me read it myself'}, 4, {'Почерк спас стихи: ничего не разобрать, но красиво.', 'The handwriting saved the poem: unreadable but pretty.'}, false, '4' }, { {'Только не стихи','Anything but poems'}, -4, {'Листок складывается вчетверо и исчезает навсегда.', 'The sheet is folded in four and vanishes for ever.'}, false, '2', '15' } } },
  ask8 = { {'«Потерял{|а} кошелёк. Вы не находили? Коричневый, с дыркой».', '"I have lost my purse. Have you seen it? Brown, with a hole."'}, { { {'Помочь поискать','Help to look'}, 8, {'Кошелёк лежал в хлебнице. Почему, не обсуждается.', 'The purse was in the bread bin. Why is not discussed.'}, { energy = -6 }, '126' }, { {'Дать $2 на хлеб','Give $2 for bread'}, 8, {'Берёт, краснеет и записывает долг на стене.', 'Takes it, blushes and writes the debt on the wall.'}, { cash = -2 }, '1' }, { {'Не находил','No, I have not'}, 1, {'«С дыркой, говорю. Может, он сам ушёл».', '"With a hole, I say. Perhaps it left by itself."'} } } },
  ask9 = { {'«Вот скажите, зачем вы всё это делаете? Встаёте, бежите, считаете».', '"Tell me, why do you do it all? Get up, run, count."'}, { { {'Хочу, чтобы что-то осталось','I want something to remain'}, 6, {'Долго молчит. «Хороший ответ. Я {украду|украду}».', 'A long silence. "A good answer. I will steal it."'}, { mood = 3 }, '124' }, { {'Привычка','A habit'}, 4, {'«Вот! И сердце так же».', '"There! The heart does the same."'}, false, '26' }, { {'Сам иногда думаю','I wonder myself'}, 5, {'Дальше думаете вместе. Легче не стало, но стало веселее.', 'You go on wondering together. Not easier, but merrier.'}, { stress = -6 }, '35' } } },
  ask10 = { {'«Поможете донести шкаф? Он маленький. На втором этаже станет большим».', '"Will you help me carry a wardrobe? It is small. On the second floor it will be big."'}, { { {'Несём','Let us carry it'}, 9, {'Шкаф донесли. Лестница пострадала морально.', 'The wardrobe arrived. The stairs suffered morally.'}, { energy = -14, mood = 3 }, '25' }, { {'Наймём грузчика за $3','Let us hire a porter for $3'}, 6, {'Грузчик поднял шкаф одной рукой и посмотрел на вас обоих.', 'The porter lifted it with one hand and looked at you both.'}, { cash = -3 }, '6' }, { {'Спина болит','My back aches'}, -2, {'«У шкафа тоже». Несёт один{|а}.', '"So does the wardrobe\'s." Carries it alone.'} } } },
  ask11 = { {'«Правда, что вы ищете богатую невесту? Или жениха. Город спорит».', '"Is it true you are after a rich match? The town is arguing."'}, { { {'Ищу умную душу','I am looking for a wise heart'}, 5, {'Завтра об этом знает вся улица. Три души уже обиделись.', 'By tomorrow the street knows. Three hearts are already offended.'}, { mood = 2 }, '16' }, { {'Мне и так хорошо','I am fine as I am'}, 4, {'«Все так говорят. А потом покупают вторую чашку».', '"They all say so. And then buy a second cup."'}, false, '4' }, { {'Это вы предлагаете?','Is that an offer?'}, 3, {'Кашляет, смеётся, снова кашляет.', 'Coughs, laughs, coughs again.'}, { mood = 5 }, '35', '4' } } },
  ask12 = { {'«Вы ведь начальник. Почём нынче совесть?»', '"You are a boss. What is the price of a conscience now?"'}, { { {'Не продаю','Not for sale'}, 6, {'«Запомним». И правда запоминает.', '"We will remember." And indeed remembers.'}, false, '124' }, { {'Спрос маленький, держу для себя','Low demand, I keep it for myself'}, 5, {'Смеётся, и пол-улицы теперь повторяет.', 'Laughs, and half the street repeats it.'}, { mood = 3 }, '356' }, { {'Вы о зарплатах? Поговорим','You mean wages? Let us talk'}, 7, {'Разговор вышел дельный. Вы узнали, где у людей жмёт.', 'It was a useful talk. You learned where it hurts.'}, { stress = 3 }, '26' } } },
  ask13 = { {'«Если бы вы стали мэром, с чего бы начали?»', '"If you became mayor, what would you start with?"'}, { { {'С фонарей','With street lamps'}, 5, {'«Темно у нас, это вы верно. Голос мой есть».', '"It is dark here, right. You have my vote."'}, { fame = 1 }, '126' }, { {'С себя: поднял бы зарплату','With myself: a pay rise'}, 4, {'«Хоть кто-то честно!»', '"At last an honest one!"'}, { mood = 3 }, '35' }, { {'Не дай бог','God forbid'}, 3, {'«Вот такие и нужны. Жаль, никогда не соглашаются».', '"Those are the ones we need. A pity they never agree."'}, false, '4' } } },
  ask14 = { {'«Врачи велят бросить курить, жена велит бросить врачей. Кого слушать?»', '"Doctors say quit smoking, the wife says quit doctors. Whom shall I obey?"'}, { { {'Врачей','The doctors'}, 4, {'«Я {боялся|боялась}, что вы так скажете». Гасит папиросу.', '"I was afraid you would say that." Puts out the cigarette.'}, { craft = {12, 1} }, '2' }, { {'Жену: она ближе','The wife: she is closer'}, 5, {'«И громче», соглашается {он|она}.', '"And louder", your friend agrees.'}, false, '135' }, { {'Обоих, по очереди','Both, in turn'}, 4, {'По чётным здоровье, по нечётным семья. Система.', 'Health on even days, family on odd ones. A system.'}, false, '6' } } },
  ask15 = { {'«Сыграем в шашки? На интерес. Интерес: полдоллара».', '"A game of draughts? For interest. The interest is half a dollar."'}, { { {'Играем всерьёз','Play to win'}, 3, {'Партия шла час. Обе стороны объявили себя победителями.', 'The game took an hour. Both sides declared victory.'}, { mood = 5, energy = -3 }, '246' }, { {'Поддаться','Let them win'}, 6, {'Победа так хороша, что вам наливают чаю.', 'The victory is so sweet that you are given tea.'}, { satiety = 5 }, '135' }, { {'Я в азартные не играю','I do not gamble'}, 1, {'«Шашки? Азартные?» Обижаются даже шашки.', '"Draughts? Gambling?" Even the draughts take offence.'} } } },
  ask16 = { {'«Говорят, будет холодная зима. Вы дрова запасли?»', '"They say the winter will be cold. Have you stocked firewood?"'}, { { {'Запас, могу поделиться','I have, I can share'}, 8, {'Вечером у вас меньше дров и больше друзей.', 'By evening you have less wood and more friends.'}, { cash = -2 }, '12' }, { {'Авось не замёрзну','I hope I will not freeze'}, 2, {'«Авось греет хуже берёзы». Даёт два полена.', '"Hope burns worse than birch." Gives you two logs.'}, { mood = 3 }, '35' }, { {'Уеду к теплу','I will go where it is warm'}, 2, {'«Пришлите оттуда лимон».', '"Send us a lemon."'} } } },
  ask17 = { {'«Я {решил|решила} уволиться. Завтра. Или начать бегать. Что страшнее?»', '"I have decided to quit. Tomorrow. Or to take up running. Which is scarier?"'}, { { {'Не увольняйтесь без запаса','Do not quit without savings'}, 5, {'Считает запас. Запас смотрит в ответ. Решено бегать.', 'Counts the savings. The savings look back. Running it is.'}, false, '24' }, { {'Увольняйтесь, жизнь одна','Quit, you live once'}, 4, {'Через неделю {он|она} на том же месте, но с гордым видом.', 'A week later at the same place, but with a proud look.'}, false, '15' }, { {'Бегать вместе?','Shall we run together?'}, 7, {'Добежали до пекарни. Обратно шли.', 'You ran as far as the bakery. And walked back.'}, { energy = -8, health = 1, satiety = 6 }, '35' } } },
  ask18 = { {'«Угадайте, сколько мне лет».', '"Guess how old I am."'}, { { {'Убавить десять','Take off ten years'}, 6, {'«Вы ужасный лжец. Заходите чаще».', '"You are a terrible liar. Come more often."'}, false, '1356' }, { {'Сказать как есть','Say it as it is'}, 2, {'«Угадали». Температура в комнате падает на градус.', '"Right." The room gets a degree colder.'}, false, '24' }, { {'Я в этом не разбираюсь','I am no judge'}, 3, {'«Умный ответ. Вы, значит, женаты».', '"A wise answer. So you are married."'} } } },
  ask19 = { {'«Что бы вы спасли из горящего дома?»', '"What would you save from a burning house?"'}, { { {'Людей, потом документы','People, then papers'}, 5, {'«Правильно. Я бы {спас|спасла} варенье и всю жизнь {жалел|жалела}».', '"Right. I would save the jam and regret it all my life."'}, false, '126' }, { {'Огонь','The fire'}, 5, {'Думает весь вечер. Прощается задумчиво.', 'Thinks all evening. Says goodbye thoughtfully.'}, { mood = 2 }, '45' }, { {'Деньги','Money'}, 2, {'«А вот и честный человек».', '"And here is an honest man."'}, false, '6', '1' } } },
  ask20 = { {'«Вы мне вчера приснились. Вы продавали мне моего же кота».', '"I dreamt of you. You were selling me my own cat."'}, { { {'И почём?','And for how much?'}, 5, {'«Дорого. Я {торговался|торговалась} до утра и не {выспался|выспалась}».', '"Dear. I bargained till morning and got no sleep."'}, { mood = 4 }, '356' }, { {'Простите','I am sorry'}, 4, {'«Ничего. Кот остался доволен».', '"Never mind. The cat was pleased."'}, false, '14' }, { {'Сны к деньгам','Dreams mean money'}, 3, {'«К чьим?»', '"Whose?"'}, false, '2' } } },
  ask21 = { {'«Я слышал{|а}, вам нелегко. Возьмите пару долларов, отдадите когда-нибудь».', '"I hear it is hard for you. Take a couple of dollars, pay back some day."'}, { { {'Взять и поблагодарить','Take it with thanks'}, 2, {'«Только маме моей не говорите».', '"Just do not tell my mother."'}, { cash = 3, mood = 2 } }, { {'Отказаться','Refuse'}, 6, {'«Гордый. Тогда хоть поешьте». И ставит тарелку.', '"Proud. Then at least eat." And puts down a plate.'}, { satiety = 25 }, '24' }, { {'Отработаю','I will work it off'}, 7, {'Вы перекололи дрова. Доллары честные.', 'You chopped the wood. The dollars are honest.'}, { cash = 3, energy = -12 }, '2' } } },
  ask22 = { {'«Дети спрашивают, откуда берутся деньги. Что вы своим говорите?»', '"Children ask where money comes from. What do you tell yours?"'}, { { {'Из работы','From work'}, 4, {'«Я тоже. Они не верят: папа работает, а денег нет».', '"So do I. They do not believe it: daddy works, but there is no money."'}, false, '2' }, { {'Из терпения','From patience'}, 5, {'«{Запишу|Запишу}. Терпение у меня есть, процентов нет».', '"I will write it down. I have patience but no interest on it."'}, false, '14' }, { {'От дедушки Мороза','From Father Christmas'}, 5, {'«А налоги от кого?»', '"And who are the taxes from?"'}, { mood = 4 }, '35' } } },
  req1 = { {'«В семье беда — нужны деньги на врача и лекарства ({a}). Через две недели постараюсь вернуть, хотя сейчас времена тяжёлые. Выручишь?»', '"Family medical emergency — I urgently need {a} for two weeks. Times are tight, can you lend it?"'}, {'Взаймы {a} (+14 дружбы, есть риск)', 'Lend {a} (+14 trust, delay risk)'}, {'Помочь подарком {b} (+4 дружбы)', 'Give {b} as a gift (+4 trust)'}, {'В долг на лечение: {3}. Просит {1} {2}.', 'Lent {3} for a doctor: {1} {2}.'}, { {'«{h}, я не умею просить, поэтому скажу быстро: нужно {a}. Дочь кашляет третью неделю, врач без денег только сочувствует. Верну через две недели».', '"{h}, I am bad at asking, so quickly: I need {a}. My daughter has coughed for three weeks and the doctor without money only sympathises. I will repay in two weeks."'}, {'Пришёл ночью, мнёт шапку. «Зубы. Все сразу. {a}, и я снова человек. Отдам через две недели, не зубами».', 'Comes at night, crumpling a hat. "Teeth. All at once. {a} and I am human again. I will pay back in two weeks, not in teeth."'}, {'«Корова заболела, а она у нас кормилица и характер. На ветеринара нужно {a}, через две недели рассчитаюсь».', '"The cow is ill, and she is our breadwinner. The vet wants {a}, I will settle in two weeks."'} } },
  req2 = { {'«Хозяин грозит выселить из комнаты за просрочку, не хватает {a} на залог в лавке! Поручишься деньгами на пару недель?»', '"Landlord threatens eviction — need a {a} guarantee deposit for two weeks!"'}, {'Внести залог {a} (настроение -5, +15 дружбы)', 'Post {a} deposit (mood -5, +15 trust)'}, {'Помочь мелкой суммой {b} (-2 дружбы)', 'Chip in {b} only (-2 trust)'}, {'Вы поручились деньгами ({3}): {1} {2}.', 'You backed {1} {2} with {3}.'}, { {'«Хозяин выставил чемодан на лестницу. Чемодан не жалуется, а я не хочу. Нужен залог {a} на две недели».', '"The landlord put my case on the stairs. The case does not complain, but I would rather not. I need a {a} deposit for two weeks."'}, {'«Ломбард держит мои инструменты, без них я просто человек в фартуке. {a}, и выкуплю. Поручишься?»', '"The pawnshop holds my tools, and without them I am just a man in an apron. {a} and I redeem them. Will you vouch?"'} } },
  req3 = { {'«Лопнула балка в мастерской и залило двор! Нужно весь выходной таскать брёвна и купить скобы ({a}). Спину сорвать легко, но одному край...»', '"Workshop beam cracked! Need heavy hauling all weekend plus {a} in hardware — exhausting work..."'}, {'Работать самому ({a}, -34 сил, настроение -9)', 'Haul yourself ({a}, -34 strength, mood -9)'}, {'Нанять ему рабочих ({b}, беречь силы)', 'Pay movers ({b}, save your strength)'}, {'Весь день на ремонте: {1} {2}. Потрачено {3}.', 'A day of heavy repair for {1} {2}. Spent: {3}.'}, { {'«Ночью съехала крыша. В прямом смысле: лежит в огороде. Один выходной, четыре руки и {a} на гвозди».', '"The roof slid off last night. Literally: it is in the garden. One day off, four hands and {a} for nails."'}, {'«Печь развалилась, дети спят в шубах. Кирпич есть, глина есть, нужны руки и {a} на трубу».', '"The stove fell apart, the children sleep in coats. There is brick and clay, I need hands and {a} for the pipe."'} } },
  req4 = { {'«Перевозим стариков на новую квартиру — нужна [1935:телега|машина] за {a} и полдня таскать узлы по лестницам. Выручишь?»', '"Moving elderly parents across town — need {a} for transport and heavy lifting on stairs."'}, {'Оплатить и помочь ({a}, -28 сил, настроение -7)', 'Pay and lift ({a}, -28 strength, mood -7)'}, {'Помочь 1 час (-16 сил, настроение -3, -3 дружбы)', 'Help for an hour (-16 strength, mood -3, -3 trust)'}, {'Тяжёлый переезд семьи: {1} {2}. Вы помогли.', 'You helped {1} {2} move house.'}, { {'«Тёща переезжает. Вещей три воза, и каждый горшок "осторожно, это память". Нужны руки и {a} на [1935:телегу|машину]».', '"My mother-in-law is moving. Three [1935:carts|lorries], and every pot is a memory. I need hands and {a} for a [1935:cart|lorry]."'}, {'«Купил пианино. Дёшево, потому что четвёртый этаж. {a} на ремни и водку грузчикам, и поможешь нести?»', '"I bought a piano. Cheap, because of the fourth floor. {a} for straps and the porters, and will you help carry it?"'} } },
  req5 = { {'«Начальник грозит увольнением, а мне нужно срочно уехать к родным! Прикроешь мою смену за счёт своего выходного/заработка (-{a})?»', '"Boss will fire me if I miss tomorrow — can you cover for me at the cost of your own shift pay (-{a})?"'}, {'Подменить смену ({a}, настроение -7, +15 дружбы)', 'Cover the shift ({a}, mood -7, +15 trust)'}, {'Попросить отгул у мастера (настроение -4, -4 дружбы)', 'Plead with the foreman (mood -4, -4 trust)'}, {'Чужая смена отработана: {1} {2}. Своя выработка потеряна.', 'You covered a shift for {1} {2} and lost your own pay.'}, { {'«Завтра у сына экзамен, а у меня смена. Постоишь за меня? Терять тебе {a}, мне сына».', '"My son has an exam tomorrow and I have a shift. Will you stand in? It costs you {a}, me a son."'}, {'«Меня позвали свидетелем на свадьбу, а мастер говорит: "Женитесь в воскресенье". Подмени, а? Это {a} твоих».', '"I am to be a witness at a wedding, and the foreman says: marry on Sunday. Stand in for me? It is {a} of yours."'} } },
  req6 = { {'«У тебя отличная репутация в городе! Поручишься за моего племянника перед начальством? Рискуешь своим добрым именем!»', '"You have a solid reputation! Will you stake your good name to vouch for my nephew?"'}, {'Дать рекомендацию (настроение -6, +14 дружбы)', 'Spend your recommendation (mood -6, +14 trust)'}, {'Дать {b} на оплату штрафа честно (+5 дружбы)', 'Give {b} toward the fine honestly (+5 trust)'}, {'Вы рискнули добрым именем ради просьбы: {1} {2}.', 'You risked your good name for {1} {2}.'}, {} },
  trait = { {'открытый человек','warm & open'}, {'бывалый мастер','seasoned veteran'}, {'любит поговорить','loves a good chat'}, {'сдержанный нрав','quiet & reserved'}, {'душа компании','life of the cafe'}, {'знает всех в округе','knows everyone around'} },
  lesson = { {'«Руками запоминай, не головой».', '"Remember it with your hands, not your head."'}, {'«Ещё раз. И ещё. Вот теперь почти не стыдно».', '"Again. And again. Now it is almost not a shame."'}, {'«Кто тебя так учил? А, это я вчера».', '"Who taught you that? Oh, I did, yesterday."'}, {'«Испортил? Хорошо. Это учебная порча, она полезная».', '"Spoiled it? Good. It is educational damage."'} },
  lunch = { {'Суп ели молча, о компоте спорили.', 'You ate the soup in silence and argued about the compote.'}, {'Посидели за обедом и обсудили, как живёт город.', 'You shared lunch and talked about how the town lives.'}, {'Котлеты оказались разного размера. Большую уступили вам.', 'The cutlets were of different sizes. You got the bigger one.'}, {'«Вы платите? Тогда и пирог».', '"You pay? Then a pie as well."'} },
  gave = { {'«А... спасибо». Подарок убирают в шкаф, где уже живут такие же.', '"Oh... thank you." The present goes into a cupboard where others like it live.'},
  {'«Спасибо, не стоило». По глазам видно: стоило, но можно было и другое.', '"Thank you, you should not have." The eyes say: you should, but perhaps something else.'},
  {'«Это мне? Откуда вы {знали|знали}!» Подарок ставят на видное место и поворачивают к гостям.', '"For me? How did you know!" The present goes to the best place, facing the guests.'} },
  gifts = { { {'Букет цветов','Bunch of flowers'}, 2, '1356', 11, 6 }, { {'Коробка конфет','Box of sweets'}, 4, '1356', 13, 7 }, { {'Мёд в горшочке','Pot of honey'}, 4, '1246', 13, 7 },
  { {'Бутылка вина','Bottle of wine'}, 5, '1356', 13, 8 }, { {'Роман в трёх томах','Novel in three volumes'}, 5, '134', 13, 8 }, { {'Фарфоровая чашка','Porcelain cup'}, 7, '146', 14, 8 },
  { {'Резная шкатулка','Carved box'}, 8, '246', 15, 9 }, { {'Шёлковый платок','Silk scarf'}, 8, '1356', 15, 9 } },
  topic = { {'work', {'О работе','About work'}}, {'town', {'О городе','About the town'}}, {'life', {'Расспросить о жизни','Ask about their life'}}, {'joke', {'Пошутить','Tell a joke'}},
  {'gossip', {'Что говорят люди?','What do people say?'}}, {'complain', {'Пожаловаться','Complain'}}, {'advice', {'Спросить совета','Ask for advice'}}, {'praise', {'Сказать приятное','Pay a compliment'}} },
  mood = { {'в хорошем духе','in good spirits'}, {'как обычно','as usual'}, {'устаёт','weary'}, {'не в духе','out of sorts'} },
  p_money = { {'Неловкий разговор','An awkward talk'}, {'{n} говорит о погоде двадцать минут, потом о ценах на гвозди. Потом просит {m}. Отдаст, как только всё наладится.','{n} talks about the weather for twenty minutes, then about the price of nails. Then asks for {m}. It will come back as soon as things look up.'}, {{'Дать и не спрашивать','Give it and ask nothing'}, pay='folk', why='loan', owe=true, x={'{n} {пересчитал|пересчитала} деньги, потом ваши пальцы, потом {обнял|обняла}. Про гвозди было правдой.','{n} counted the money, then your fingers, then hugged you. The part about the nails was true.'}, cl=12}, {{'Дать половину, насовсем','Give half, for good'}, pay='folk', why='gift', part=50, x={'«Не в долг?» {n} долго {крутил|крутила} шапку. Иногда подарок взять труднее.','"Not a loan?" {n} turned the hat round and round. Sometimes a gift is harder to take.'}, cl=7}, {{'Сказать, что сами без гроша','Say you are broke yourself'}, poor=30, x={'{n} {посмотрел|посмотрела} на ваши ботинки, {поверил|поверила} и {оставил|оставила} вам бутерброд.','{n} looked at your shoes, believed you and left you a sandwich.'}, y={'{n} {кивнул|кивнула} и {посмотрел|посмотрела} на ваши новые часы. Часы громко тикали.','{n} nodded and looked at your new watch. It ticked loudly.'}, cl=-9} },
  p_home = { {'На одну неделю','Just for a week'}, {'{n} стоит на пороге с чемоданом, фикусом и котом. «На неделю. Кот на две».','{n} is on the doorstep with a suitcase, a rubber plant and a cat. "A week. The cat, two."'}, {{'Пустить всех троих','Let all three in'},x={'Прошло два месяца. Вы говорите с фикусом, кот спит в вашей шляпе, {n} варит лучший суп в жизни. Уезжали со слезами, кот тоже.','Two months went by. You talk to the plant, the cat sleeps in your hat, and {n} makes the best soup of your life. There were tears at parting; the cat wept too.'},cl=14,mood=8,st=6}, {{'Пустить, но с расписанием','Let them in, with a timetable'},x={'Ванна по чётным, пение по нечётным. Кот расписания не признал. Неделя вышла ровно в неделю.','Baths on even days, singing on odd ones. The cat did not accept the timetable. The week took exactly a week.'},cl=4,mood=2,st=0}, {{'Взять только фикус','Take the plant only'},x={'Фикус растёт. {n} иногда приходит его навестить, с вами здоровается вторым делом.','The plant is growing. {n} comes to see it now and then, and greets you second.'},cl=-8,mood=-2,st=0} },
  p_alibi = { {'«Весь вечер у тебя»','"At your place all evening"'}, {'{n} шёпотом просит сказать полиции, что весь вечер {сидел|сидела} у вас. «Ничего страшного. Просто лошадь. Она сама зашла на второй этаж».','{n} asks in a whisper to tell the police the whole evening was spent at your place. "Nothing terrible. Just a horse. It walked up to the first floor by itself."'}, {{'Подтвердить, с подробностями','Confirm it, with details'}, try={4,32}, ok={'Вы рассказали, что играли в лото. Следователь спросил, кто выиграл. Вы оба сказали: «Лошадь». Он записал.','You said you had played bingo. The detective asked who won. You both said: "The horse." He wrote it down.'}, bad={'Вы сказали «лото», {n} {сказал|сказала} «шахматы». Теперь у вас обоих повестки, на соседние часы.','You said "bingo", {n} said "chess". Now you both have summonses, one hour apart.'}, fine=true, cl=16}, {{'Уговорить сознаться вместе','Talk them into confessing together'}, x={'Лошадь вернули, дверь починили. Хозяин лошади смеялся громче всех и прислал вам обоим подкову.','The horse went back, the door was mended. Its owner laughed loudest and sent you both a horseshoe.'}, cl=5, mood=4, st=-4}, {{'Отказаться','Refuse'}, x={'{n} {получил|получила} две недели и {выучил|выучила} там три песни. Ни одну вам не {спел|спела}.','{n} got two weeks and learned three songs there. None of them was sung to you.'}, cl=-15} },
  p_wed = { {'Кольца у вас','You hold the rings'}, {'{n} {женится|выходит замуж}. Вы свидетель, кольца у вас. То есть были у вас. Священник уже кашляет.','{n} is getting married. You are the witness and you have the rings. That is, you had them. The priest is already coughing.'}, {{'Снять два кольца с карниза','Take two rings off the curtain rail'},x={'Кольца велики, зато их видно с заднего ряда. Штора упала на тёщу в нужный момент. Носят до сих пор, на цепочках.','The rings were large, but could be seen from the back row. The curtain came down on the mother-in-law at the right moment. They still wear them, on chains.'},cl=12,mood=10,st=-4}, {{'Тянуть время речью','Play for time with a speech'},try={5,30},ok={'Вы говорили сорок минут. Плакали все, даже официанты. Кольца нашлись в торте, но их уже никто не ждал.','You spoke for forty minutes. Everybody wept, even the waiters. The rings turned up in the cake, but nobody was waiting for them any more.'},bad={'Вы говорили сорок минут и назвали не то имя. Дважды. Одно и то же.','You spoke for forty minutes and got the name wrong. Twice. The same one.'},badcl=-6,cl=9,mood=4,st=4}, {{'Честно сказать, что потеряли','Say honestly that they are lost'},x={'Искали всей свадьбой, нашли трёх пропавших в прошлом году ложек и одного дядю. Кольца купили новые.','The whole wedding searched. They found three spoons missing since last year, and an uncle. New rings were bought.'},cl=2,mood=0,st=6} },
  p_drink = { {'Третий день подряд','The third day running'}, {'{n} пьёт третий день и говорит со шкафом. Шкаф, по {его|её} словам, хотя бы не перебивает.','{n} has been drinking for three days and talks to the wardrobe. The wardrobe, they say, at least does not interrupt.'}, {{'Сесть рядом со шкафом','Sit down beside the wardrobe'},x={'К утру шкаф молчал, а {n} {говорил|говорила} вам. Бутылку вылили в фикус. Фикус пережил всех.','By morning the wardrobe was silent and {n} was talking to you. The bottle went into the plant. The plant outlived everybody.'},energy=-20,cl=15,mood=-3,st=6}, {{'Вылить всё и спрятать ботинки','Pour it all out and hide the shoes'},chance=60,ok={'{n} {кричал|кричала} два часа и {уснул|уснула}. Утром {сказал|сказала} спасибо. Ботинки не нашли до сих пор.','{n} shouted for two hours and fell asleep. In the morning there was a thank-you. The shoes are still missing.'},bad={'{n} {ушёл|ушла} в ваших. Работу {потерял|потеряла} в тот же день, в ваших ботинках.','{n} left in yours. The job was lost the same day, in your shoes.'},badcl=-9,jobless='bad',cl=7,mood=0,st=5}, {{'Это чужая жизнь','It is somebody else\'s life'},x={'Шкаф справился без вас, но хуже. {n} начинает с начала.','The wardrobe managed without you, though not so well. {n} has to start again.'},jobless='any',cl=-12} },
  p_blood = { {'Нужна кровь','Blood is needed'}, {'{n} в больнице, под простынёй, {бледный|бледная} как простыня. Врач спрашивает, какая у вас группа крови, и уже держит иглу.','{n} lies in hospital under a sheet, as pale as the sheet. The doctor asks your blood group and is already holding the needle.'}, {{'Закатать рукав','Roll up your sleeve'},x={'Отдали столько, что вам самим дали печенье. {n} теперь не переносит кошек, как и вы. Говорят, совпадение.','You gave so much that they gave you a biscuit. Now {n} cannot stand cats, just like you. They call it a coincidence.'},health=-8,energy=-25,cl=20,mood=6,st=0}, {{'Оплатить лучшего врача · {m}','Pay for the best doctor · {m}'},pay='biz',why='gift',x={'Приехало светило. Посмотрело, сказало «хм» и вылечило. «Хм» стоил отдельно.','A luminary arrived. The luminary looked, said "hm" and cured it. The "hm" was charged separately.'},cl=13}, {{'Вы боитесь иголок','You are afraid of needles'},chance=12,ok={'Крови не хватило. Вы сидели в коридоре и держали {его|её} шапку.','There was not enough blood. You sat in the corridor holding the hat.'},bad={'Кровь дал сторож. {n} теперь зовёт его братом.','The watchman gave his blood. {n} calls him a brother now.'},die=true,cl=-14,mood=-6,st=6} },
  p_bet = { {'Верное дело','A sure thing'}, {'{n} {нашёл|нашла} верное дело: плавучий ресторан для рыбаков. Рыбаки едят, не выходя из лодок. Нужно {m}, прибыль пополам.','{n} has found a sure thing: a floating restaurant for fishermen. They eat without leaving their boats. It takes {m}, profits in half.'}, {{'Войти в долю','Take a share'},bet=true,ok={'Рыбаки приплыли из трёх стран. Продали всё богатому чудаку, ваша доля {1}.','Fishermen came from three countries. It was sold to a rich eccentric; your share: {1}.'},even={'Вышли в ноль. Зато теперь у вас пожизненный столик на воде.','You broke even. But you have a table on the water for life.'},bad={'Ресторан утонул в день открытия, медленно, с музыкой. Рыбаки говорят, клёв там теперь отличный.','The restaurant sank on its opening day, slowly, with music. The fishermen say the fishing there is excellent now.'},cl=8,mood=2,st=0}, {{'Отговорить','Talk them out of it'},try={4,30},ok={'Вы спросили, чем рыбаки будут платить. {n} {подумал|подумала} и {сказал|сказала}: «Рыбой». И сами всё поняли.','You asked what the fishermen would pay with. {n} thought and said: "Fish." And then understood everything.'},bad={'{n} {построил|построила} без вас. Прогорело, но виноваты теперь вы: «Надо было верить».','{n} built it without you. It failed, and now it is your fault: "You should have believed."'},badcl=-9,cl=4}, {{'Посмеяться','Laugh at it'},x={'Смеялись долго. Одни.','You laughed for a long time. Alone.'},cl=-12} },
  p_fish = { {'Рыбалка','Fishing'}, {'{n} зовёт на рыбалку. Удочка одна, червей двести, бутербродов восемь. Рыбы, говорят, там нет с прошлого века.','{n} invites you fishing. There is one rod, two hundred worms and eight sandwiches. They say there have been no fish there since last century.'}, {{'Ехать и молчать над водой','Go and be silent by the water'},x={'Рыбы не было. За весь день сказали шесть слов, и все нужные. Черви разошлись по домам.','There were no fish. In the whole day you said six words, all of them necessary. The worms went home.'},cl=9,mood=12,st=-18}, {{'Ехать и петь','Go and sing'},chance=33,ok={'На пение всплыл сом и смотрел с укором. Его угостили бутербродом, он остался на ужин. Еды на несколько дней.','A catfish came up at the singing and gave you a reproachful look. It was offered a sandwich and stayed for dinner. Food for several days.'},bad={'Лодочник попросил петь дальше: комары улетели. Вторая строчка так и не вспомнилась.','The boatman asked you to go on: the mosquitoes had left. The second line never came back to you.'},stock=4,cl=8,mood=12,st=-12}, {{'В другой раз','Some other time'},x={'Другой раз назначили на весну. Весной назначили на осень.','Another time was set for spring. In spring it was set for autumn.'},cl=-5} },
  p_word = { {'Неприятная правда','An unpleasant truth'}, {'{n} кладёт вилку. «Ты <изменился|изменилась>. Раньше ты <смеялся|смеялась> с нами, теперь над нами. Кто ещё тебе это скажет».','{n} puts down the fork. "You have changed. You used to laugh with us, now you laugh at us. I am the only one who will tell you."'}, {{'Дослушать до конца','Hear it out'},x={'Слушать было трудно. Потом стало легко, как после бани. Доели холодное, оно было вкусным.','It was hard to listen to. Then it became easy, as after a bath. You finished the food cold, and it was good.'},cl=12,mood=-4,st=-8}, {{'Припомнить в ответ своё','Bring up something in return'},x={'Припомнили навес, собаку и тот суп. К полуночи ссорились уже о том, кто начал дружить первым.','You brought up the early days, and that soup. By midnight you were quarrelling about who had started the friendship.'},cl=1,mood=0,st=4}, {{'Встать и уйти','Get up and leave'},x={'Вы ушли красиво, но в чужом пальто. Менялись молча, через швейцара.','You made a fine exit, but in the wrong coat. They were exchanged in silence, through the doorman.'},cl=-16,mood=-5,st=6} },
  p_repay = { {'Долг','The debt'}, {'{n} {пришёл|пришла} с тортом и кладёт на стол {m}. «Всё до цента. И торт за ожидание».','{n} has come with a cake and puts {m} on the table. "Every cent. And a cake for the wait."'}, {{'Взять и съесть торт вместе','Take it and share the cake'},get=100,x={'Торт был хуже долга, но ели до конца.','The cake was worse than the debt, but you finished it.'},cl=6,mood=6,st=-4}, {{'Взять половину','Take half'},get=50,x={'Вторую половину {n} {спрятал|спрятала} вам в карман. Вы её назад. Так гуляли до вечера.','{n} hid the other half in your pocket. You put it back. It went on like this until evening.'},cl=10,mood=6,st=0}, {{'Сказать, что ничего не помните','Say you remember nothing'},x={'«Какой долг?» {n} {заплакал|заплакала} и {доел|доела} торт. Есть вещи дороже.','"What debt?" {n} wept and finished the cake. Some things cost more.'},cl=18,mood=10,st=-6} },
  p_late = { {'Долг не несут','The debt is not coming'}, {'{n} третью неделю переходит на другую сторону улицы. Вы давали в долг {m}. На той стороне улицы как раз новая шляпная лавка.','For three weeks {n} has been crossing to the other side of the street. You lent {m}. On that side there happens to be a new hat shop.'}, {{'Перейти улицу и обнять','Cross the street and hug them'},x={'{«Я всё потерял»|«Я всё потеряла»}. Про деньги больше не говорили. Шляпа, оказалось, была вам, на день рождения.','"I lost it all." Money was not mentioned again. The hat turned out to be for you, for your birthday.'},cl=16,mood=4,st=-4}, {{'Потребовать деньги','Demand the money'},late=true,x={'{n} {принёс|принесла} всё, что было: {1}. Считали оба, никто не садился.','{n} brought everything there was: {1}. You both counted it, and nobody sat down.'},cl=-18}, {{'Тоже ходить по другой стороне','Use the other side too'},x={'Теперь вы ходите по одной стороне, но не здороваетесь.','Now you walk on the same side but do not say hello.'},cl=-12,mood=-3,st=3} },
  -- what a person who is not close notices first in the hero (42_self tags), in the order of this list
  look = { { 'blind', {'{n} берёт вас за руку, чтобы вы знали, где {он|она}.', '{n} takes your hand so you know where {he|she} is.'} },
    { 'deaf', {'{n} говорит громче обычного и смотрит, понимаете ли вы.', '{n} speaks louder than usual and watches whether you follow.'} },
    { 'dirty', {'{n} старается встать с наветренной стороны.', '{n} tries to stand upwind of you.'} },
    { 'notorious', {'{n} держится настороже и не садится первым.', '{n} keeps on guard and does not sit down first.'} },
    { 'famous', {'«Так это вы! О вас столько говорят».', '"So it is you! People talk about you so much."'} },
    { 'wealthy', {'{n} заметно оживляется и сразу предлагает стул получше.', '{n} brightens visibly and offers the better chair at once.'} },
    { 'homeless', {'{n} косится на ваш узел и на всякий случай держит карман.', '{n} glances at your bundle and keeps a hand on {his|her} pocket just in case.'} },
    { 'record', {'{n} что-то слышал{|а} о вашем прошлом и не знает, как начать.', '{n} has heard something of your past and does not know how to begin.'} },
    { 'veteran', {'{n} кивает на вашу медаль: «Оттуда?»', '{n} nods at your medal: "From out there?"'} },
    { 'dressed', {'{n} оглядывает ваш костюм с уважением.', '{n} looks over your suit with respect.'} } },
})
local ASKC = { [11] = 'alone', [12] = 'boss', [16] = 'autumn', [21] = 'poor', [22] = 'kids' }
-- how each temper (1 open, 2 master, 3 talker, 4 reserved, 5 soul of the party, 6 knows all) takes each topic:
-- 0 badly, 1 so-so, 2 well, 3 loves it
local LIKE = { work = '232212', town = '213123', life = '323022', joke = '212132', gossip = '103023', complain = '322201', advice = '232213', praise = '212031' }
local STEP = { 0, 18, 32, 46, 60 }
-- the pools by number, for the list of lines heard lately; a cold reply is eight further
local ID = { work = 2, town = 3, gossip = 4, complain = 5, praise = 6, life = 7 }

-- ---------------------------------------------------------------- who the person is
function Tk.tier(rel, f)
  if f and S.ru then
    return rel >= 80 and L('Близкая подруга','Close friend') or rel >= 55 and L('Подруга','Friend') or rel >= 30 and L('Приятельница','Buddy')
      or rel >= 12 and L('Знакомая','Acquaintance') or L('Незнакомка','Stranger')
  end
  if rel >= 80 then return L('Близкий друг','Close friend')
  elseif rel >= 55 then return L('Друг','Friend')
  elseif rel >= 30 then return L('Приятель','Buddy')
  elseif rel >= 12 then return L('Знакомый','Acquaintance') end
  return L('Незнакомец','Stranger')
end
-- one of six tempers, the same for ever; the mood changes with the day
local function temper(p) return p.tr or S.hash(p.n or 1, p.s or 1, (p.f and 1 or 2) + (p.name and #p.name[1] or 0), 29) % 6 + 1 end
local function moodOf(p) local r = S.hash(S.st.seed, S.st.day, (p.n or 1) * 31 + (p.s or 1), 77) % 10 + 1; return r <= 3 and 1 or r <= 7 and 2 or r <= 8 and 3 or 4 end
Tk.temper, Tk.moodOf = temper, moodOf
local function firstName(p) local a = P.pairs(p); return P.first(T(a)) end
-- a person is named in a scene and in a debt by what does not change: sex, name, family
local function ref(p, a) a = a or {}; a.pf, a.pn, a.ps, a.nm = p.f and true or false, p.n or 1, p.s or 1, p.name and p.name[2] or nil; return a end
local function find(a)
  for _, q in ipairs(S.st.hero.pp) do
    if (q.f and true or false) == a.pf and (q.n or 1) == a.pn and (q.s or 1) == a.ps and (q.name and q.name[2] or nil) == a.nm then return q end
  end
end
local function pairsOf(a) return P.pairs(find(a) or { f = a.pf, n = a.pn, s = a.ps }) end
local function nameOf(a) local p = find(a); if p then return P.name(p) end; local x, y = pairsOf(a); return P.join(T(x), T(y)) end
local function here(p) if p.town ~= S.st.hero.town then return L('Этот человек в другом городе.', 'This person is in another town.') end end
local function works(t, list)
  for id in list:gmatch('%a+') do if Town.count(t, id) > 0 then return S.T(K.list[K.by[id]].name) end end
end

-- the moment: every "when" a line may ask for, as a yes or a no
local function around(p)
  local h, t = S.st.hero, S.st.towns[p.town]
  local w, _, j = Town.labour(t)
  local m, pop, age, rel, job, min0 = S.month(), Town.pop(t), p.age, p.rel, h.job, S.st.min
  local x = { h = h, t = t, m = m, winter = m == 12 or m <= 2, summer = m >= 6 and m <= 8, autumn = m >= 9 and m <= 11, spring = m >= 3 and m <= 5,
    hot = m == 7 or m == 8, evening = min0 >= 720, morning = min0 < 300, job = job and true, idle = not job, mayor = h.mayor == t.id,
    ill = h.ill and true, tired = h.energy < 30, rich = h.cash >= 800 * RATE, poor = h.cash < 12 * RATE,
    plant = works(t, 'plant factory mine') and true, small = pop < 150, large = pop >= 1500, crisis = w - j > w // 10, boom = j > w,
    old = age >= 50, young = age < 32, friend = rel >= 55, new = rel < 15, warm = rel >= 30, jail = h.traits and h.traits.record,
    elder = Hero.age() >= 55, modern = S.year() >= 1990, past = S.year() < 1960, colleague = job and job.town == p.town and job.plot == p.work }
  x.cold = x.winter
  -- the family module (79_family.lua) marks the hero's other half among the people and keeps the children in st.fam
  for _, q in ipairs(h.pp) do if q.mate then x.family = true end end
  x.alone = not x.family
  local f = S.st.fam
  x.kids = f and type(f.kids) == 'table' and #f.kids > 0
  for i = 1, #t.plots do
    local q = t.plots[i]
    if q & 63 > 0 and Town.ownerOf(q) == 2 and K.list[q & 63].jobs > 0 then x.boss = true; break end
  end
  return x
end
-- the mayor: the town hall names him when it stands in the code, otherwise a name that belongs to the town
local function mayor(t)
  local v = S.Civic and S.Civic.mayor and S.Civic.mayor(t)
  if type(v) == 'table' then v = (v.n or v.name) and P.name(v) or T(v) end
  if type(v) ~= 'string' or v == '' then v = P.name({ f = false, n = S.hash(S.st.seed, t.id, 5) % 12 + 1, s = S.hash(S.st.seed, t.id, 6) % 16 + 1 }) end
  return P.last(v)
end
local function fill(v, p)
  local s = type(v) == 'table' and sums(T(v)) or v
  local h, t = S.st.hero, S.st.towns[p.town]
  if s:find('{o}', 1, true) then
    local list = {}
    for _, q in ipairs(h.pp) do if q ~= p and q.town == p.town then list[#list + 1] = q end end
    local o = list[1] and list[S.hash(S.st.day, #s, p.n or 1) % #list + 1]
    C.other = o
    local name = o and firstName(o) or L('Сосед', 'A neighbour')
    s = s:gsub('{o} {([^{}|]*)|([^{}|]*)}', function(a, b) return '{o} ' .. (o and o.f and b or a) end):gsub('{o}', function() return name end)
  end
  s = s:gsub('{(%a)}', function(c)
    if c == 'h' then return P.first(Hero.name())
    elseif c == 'n' then return P.name(p)
    elseif c == 'c' then return Town.name(t)
    elseif c == 'm' then return mayor(t)
    elseif c == 'r' then return p.work > 0 and Town.isOpen(t, p.work) and S.T(Town.at(t, p.work).name) or L('Работа', 'Work')
    elseif c == 'p' then return works(t, 'plant factory mine') or ''
    elseif c == 'w' then
      local r = W.roadsOf(t.id)
      local q = r[1] and r[S.hash(S.st.day, p.s or 1, 3) % #r + 1]
      return q and Town.name(S.st.towns[q[1] == t.id and q[2] or q[1]]) or L('Дальний', 'Faraway')
    end
  end)
  return (s:gsub('{([^{}|]*)|([^{}|]*)}', p.f and '%2' or '%1'):gsub('<([^<>|]*)|([^<>|]*)>', h.sex == 2 and '%2' or '%1'))
end
Tk.fill = fill
-- A line of a pool that fits the moment and the temper. With `id` it is one not heard lately (and it is remembered);
-- without, it is the line of the day: the same until the day turns, so that looking at it costs nothing
local function pick(pool, id, p, x, tr)
  local seen = id and mem().seen
  local fit, any = {}, {}
  for i, q in ipairs(pool) do
    local whole = type(q[1]) == 'table'
    local c, only = whole and q[2], whole and q[3]
    if not (c and not x[c]) and not (only and only ~= tr) then
      local old = false
      if seen then for _, s in ipairs(seen) do if s == id * 100 + i then old = true; break end end end
      any[#any + 1] = i
      if not old then fit[#fit + 1] = i; if c or only then fit[#fit + 1] = i end end
    end
  end
  local l = #fit > 0 and fit or any
  if #l == 0 then return '' end
  local i = l[seen and S.rnd(#l) or S.hash(S.st.day, p.n or 1, p.s or 1, p.rel) % #l + 1]
  if seen then
    seen[#seen + 1] = id * 100 + i
    if #seen > 60 then table.remove(seen, 1) end
  end
  local q = pool[i]
  return fill(type(q[1]) == 'table' and q[1] or q, p)
end

-- advice comes from what is really wrong with the hero and what the towns really offer
local function advice(p, x)
  local h, t = x.h, x.t
  local l = {}
  if h.ill then l[#l + 1] = L('«Вы больны. Сначала врач или лекарство, потом геройство. В обратном порядке бывает один раз».', '"You are ill. First a doctor or medicine, then heroics. The other order works only once."') end
  if h.mood < 40 then l[#l + 1] = L('«Нервы у вас натянуты. Баня, прогулка, чай с травами. И ни одного подвига до субботы».', '"Your nerves are tight. A bath, a walk, herbal tea. And no feats till Saturday."') end
  if h.energy < 30 then l[#l + 1] = L('«Ложитесь спать в десять. Открытие простое, а никто не пользуется».', '"Go to bed at ten. A simple discovery, and nobody uses it."') end
  if not S.Hero.works(h) then l[#l + 1] = L('«Загляните в "Дела", потом "Работа", и не гордитесь первым местом: с него уходят, а не начинают с него жизнь».', '"Look at Affairs, then Jobs, and do not be proud about the first place: people leave it, they do not start life there."') end
  if x.m >= 9 and (h.dress or 0) == 0 then l[#l + 1] = L('«Купите тёплое пальто до морозов. В январе оно стоит столько же, но вы уже кашляете».', '"Buy a warm coat before the frosts. In January it costs the same, but you are already coughing."') end
  if not h.home then l[#l + 1] = L('«Снимите угол. Под звёздами красиво, но звёзды не запирают дверь».', '"Rent a room. It is pretty under the stars, but stars do not lock the door."') end
  if h.cash > 600 * RATE and not x.boss then l[#l + 1] = L('«Деньги в кармане худеют. Положите в дело: ларёк небольшой, зато свой».', '"Money in a pocket grows thin. Put it into business: a stall is small but your own."') end
  if h.job and not h.hasRec then l[#l + 1] = L('«Просите повышение после трёх месяцев и с рекомендацией. Без неё вас слушают вполуха».', '"Ask for promotion after three months and with a recommendation. Without it they listen with half an ear."') end
  -- what a neighbouring town pays: the one where hands are wanted most, or simply the next one along the road
  local far = Hero.rumour(t)
  if not far then local r = W.roadsOf(t.id)[1]; far = r and S.st.towns[r[1] == t.id and r[2] or r[1]] end
  if far then
    local pay, made = S.money(Hero.pay(far, 1)), works(far, 'plant factory mine sawmill workshop')
    l[#l + 1] = made and S.F(L('«В городе {1} платят около {2} в неделю. Работа там: {3}».', '"In {1} they pay about {2} a week. The work there: {3}."'), Town.name(far), pay, S.lower(made))
      or S.F(L('«В городе {1} платят около {2} в неделю. Заводов нет, зато тихо».', '"In {1} they pay about {2} a week. No works there, but it is quiet."'), Town.name(far), pay)
  end
  if #l == 0 then return L('«Станет легче. Не сразу, а между делом, когда забудешь проверить».', '"It will get easier. Not at once, but by the way, when you forget to check."') end
  return l[S.rnd(#l)]
end

-- ---------------------------------------------------------------- the conversation
local function teachTop(p) return 35 + (p.rel >= 55 and 10 or 0) + (temper(p) == 2 and 10 or 0) + (p.trade and 15 or 0) end   -- how far this person can take the hero's craft
local function giftOf() local g = D:get('gifts'); return g[C.gift or 1] or g[1] end
-- Three acts of this file share one test and one deed: `chat` is the second talk of a day and the ones after it
-- (pleasant, but nobody grows closer twice a day), `lesson` raises the craft, `present` is bought in a shop that stands
local function test(id)
  return function(h, t, i, p)
    if not p or not p.rel then return L('Не с кем говорить.', 'There is nobody to talk to.') end
    local no = here(p)
    if no then return no end
    if id == 'lesson' then
      if not p.trade and (p.work == 0 or not Town.isOpen(t, p.work)) then return L('Он сам без работы.', 'This person is out of work too.') end
      if p.rel < 12 then return L('Вы не так близко знакомы.', 'You do not know each other that well.') end
      if h.learnDay == S.st.day then return L('На сегодня уроков хватит.','Enough lessons for today.') end
      if h.skill >= teachTop(p) then return L('Большему этот человек вас не научит.', 'This person can teach you no more.') end
    elseif id == 'present' and S.st.day - (p.giftDay or -99) < 7 then return L('Один подарок в неделю, иначе это уже подкуп.','One present a week, or it looks like a bribe.') end
  end
end
local function run(id)
  return function(h, t, i, p)
    local day = S.st.day
    if id == 'lesson' then
      h.learnDay = day
      S.School.lesson(h,p)
      h.skill = min(teachTop(p), h.skill + (p.rel >= 55 and 2 or 1))
      if p.last ~= day then p.rel = clamp(p.rel + 5, 0, 100); p.last = day end
      return S.F(L('Умение: {1}. ', 'Skill: {1}. '), h.skill) .. fill(D:get('lesson')[day % 4 + 1], p)
    elseif id == 'present' then
      local g, tr = giftOf(), temper(p)
      local like = g[3]:find(tostring(tr), 1, true) and 2 or ((C.gift or 1) + tr) % 5 == 0 and 0 or 1
      local n = like == 0 and -2 or g[like == 2 and 4 or 5]
      p.giftDay = day
      p.rel = clamp(p.rel + n, 0, 100)
      if p.mate and p.love and n > 0 then p.love = clamp(p.love + n // 2, 0, 100) end
      return fill(D:get('gave')[like + 1], p) .. ' ' .. S.F(L('Близость {1}.', 'Closeness {1}.'), (n > 0 and '+' or '') .. n)
    end
    return S.F(L('Поговорили: {1}.', 'A talk with {1}.'), P.name(p))
  end
end
local function act(id, name, t)
  t.id, t.cat, t.name, t.test, t.run = id, 'people', name, test(id), run(id)
  t.mins, t.cost, t.tire, t.from, t.to = t.mins or 0, t.cost or 0, t.tire or 0, 0, S.DAY + 1
  A.list[#A.list + 1] = t; A.by[id] = t
end
act('chat', {'Поговорить ещё','Talk some more'}, { mins = 30, tire = 3 })
act('lesson', {'Учиться ремеслу','Learn the trade'}, { mins = 60, tire = 7 })
act('present', {'Подарить','Give a present'}, { tag = 'goods', mins = 30, cost = function() return giftOf()[2] * RATE end })

function Tk.open(p)
  C.p, C.ru, C.said, C.note, C.ask, C.mode, C.other = p, S.tongueNo, nil, nil, nil, nil, nil
  C.line = pick(D:get('hello'), nil, p, around(p))
  -- one who is not close yet sees first who is before them: the rags, the suit, the medal, the bad name
  if (p.rel or 0) < 40 and not p.kin then
    for _, l in ipairs(D:get('look')) do if S.Self.is(l[1]) then C.said = fill(l[2], p); break end end
  end
end
-- what an answer does, in the things of this world
local function effects(fx, p)
  local h, t = S.st.hero, S.st.towns[p.town]
  -- the one applier of 42_self; the friend of the talk is the one the trust goes to
  S.Self.apply(fx, { as = { satiety = 'food', craft = '_' }, why = 'tired', town = t, who = p, pay = 'gift' })
  if fx.craft and h.skill < 30 then h.skill = h.skill + 1 end
end
local function question(p, x)
  local seen, l = mem().seen, {}
  for i = 1, 22 do
    local c = ASKC[i]
    if not c or x[c] then
      local old = false
      for _, s in ipairs(seen) do old = old or s == 2000 + i end
      if not old then l[#l + 1] = i end
    end
  end
  if #l == 0 then return end
  local i = l[S.rnd(#l)]
  seen[#seen + 1] = 2000 + i
  if #seen > 60 then table.remove(seen, 1) end
  C.ask, C.askText = i, fill(D:get('ask' .. i)[1], p)
end
-- One exchange. The topic is taken well or badly by the temper and the mood of the day
function Tk.say(p, topic)
  local st = S.st
  local first = p.last ~= st.day
  local before = p.rel
  local ok, why = A.run(A.by[first and 'talk' or 'chat'], nil, p)
  S.said = nil
  C.said, C.note, C.ask, C.other = nil, nil, nil, nil
  if not ok then C.line = why; return false end
  local got = p.rel - before
  p.rel = before
  local tr, md = temper(p), moodOf(p)
  local like = LIKE[topic]:byte(tr) - 48
  if p.topic == topic and like > 0 then like = like - 1 end -- the same record twice
  p.topic = topic
  if topic == 'complain' and md == 4 then like = 3 elseif md == 4 and like > 1 then like = like - 1 elseif md == 1 and like == 1 then like = 2 end
  local base, mood = like == 0 and -2 or 1 + like * 3, 5
  local x = around(p)
  if topic == 'joke' then
    local fun = S.rnd(100) <= 50 + Hero.q(5) * 6 + like * 9
    C.said = pick(D:get('joke'), 7, p, x)
    C.line = pick(D:get(fun and 'laugh' or 'silence'), fun and 8 or 9, p, x)
    base = fun and 6 + like * 2 or (md == 4 or like == 1) and -2 or 1
    mood = fun and 10 or -3
  elseif topic == 'life' then
    local n = p.known or 0
    if n < 5 and before >= STEP[n + 1] and (like > 0 or before >= 25) then
      local set = D:get('life' .. n + 1)
      p.known = n + 1
      C.line = fill(set[S.hash(p.n or 1, p.s or 1, 40 + n) % #set + 1], p)
      base = 9
    elseif n >= 5 then C.line = L('Вы уже знаете эту жизнь почти наизусть. Слушать всё равно приятно.', 'You know this life almost by heart. It is still pleasant to listen.'); base = 4
    else C.line = pick(D:get('bad').life, 15, p, x); base = n == 0 and 1 or 2 end
    mood = 4
  elseif topic == 'advice' then C.line = advice(p, x); mood = 3
  elseif like == 0 then C.line = pick(D:get('bad')[topic], ID[topic] + 8, p, x); mood = -1
  else
    C.line = pick(D:get(topic), ID[topic], p, x, tr)
    if topic == 'complain' then mood = 6 end
  end
  -- the talk act has already lifted the mood by four and brought the two closer by its own measure
  Hero.fx({ mood = first and mood - 4 or mood > 0 and mood // 2 or mood })
  if base < 0 then p.rel = clamp(before + base, 0, 100)
  -- people warm sooner to one they look up to (42_self)
  elseif first then p.rel = clamp(before + max(1, (base + got - 4) * S.Self.lean() // 100), 0, 100)
  else C.note = L('Сегодня вы уже сблизились: дальше просто приятный разговор.', 'You have already grown closer today: the rest is just a pleasant talk.') end
  if topic == 'gossip' and like > 0 and C.other and S.rnd(8) == 1 then
    local o = C.other
    o.rel = max(0, o.rel - 3)
    C.said = S.F(L('Разговор дошёл до того, о ком говорили: {1} -3 к близости.', 'Word reached the person you discussed: {1} -3 closeness.'), firstName(o))
  end
  C.other = nil
  -- now and then the other side asks
  if S.rnd(5) <= 2 and p.askDay ~= st.day then p.askDay = st.day; question(p, x) end
  return true
end
function Tk.answer(p, k)
  local q = C.ask and D:get('ask' .. C.ask)
  local a = q and q[2][k]
  if not a then return false end
  local h, fx = S.st.hero, a[4]
  if fx and (fx.cash or 0) < 0 and h.cash < -fx.cash * RATE then C.note = L('Не хватает денег.', 'Not enough money.'); return false end
  local n, tr = a[2], tostring(temper(p))
  if a[5] and a[5]:find(tr, 1, true) then n = n + 3 end
  if a[6] and a[6]:find(tr, 1, true) then n = n - 4 end
  p.rel = clamp(p.rel + n, 0, 100)
  if fx then effects(fx, p) end
  C.said, C.note, C.ask = nil, nil, nil
  C.line = fill(a[3], p) .. ' ' .. S.F(L('Близость {1}.', 'Closeness {1}.'), (n > 0 and '+' or '') .. n)
  return true
end
-- a deed from the screen of the talk: its words stay on that screen
local function deed(id, p, lunch)
  local ok, text = A.run(A.by[id], nil, p)
  S.said = nil
  C.said, C.note, C.ask = nil, nil, nil
  if S.st.hero.dead then S.forget(); U.home('dead'); return end
  C.line = ok and lunch and T(D:get('lunch')[S.st.day % 4 + 1]) or text
  if ok and id == 'stay' then S.save(); S.said = text; U.home('hero') end
  return ok
end

-- ---------------------------------------------------------------- the screens
-- the card: the face (its look follows the mood of the day), the name, how close, the temper, the mood
local function card(p)
  return { 'img', 142, function(g, x, y)
    local md = moodOf(p)
    U.round(x - 8, y, 116, 132)
    if S.Face then S.Face.who(g, x - 5, y + 7, 1.1, p, md == 1 and 1 or md == 4 and 2 or nil) end
    local cx, cw = x + 118, 330
    local name = P.name(p)
    if U.width(name, 22) <= cw then U.bold(cx, y - 2, name, 22) else U.bold(cx, y, U.wrap(name, 18, cw)[1], 18) end
    U.text(cx, y + 28, Tk.tier(p.rel, p.f), 18)
    local n = p.rel .. '/100'
    U.text(cx + cw - U.width(n, 17), y + 29, n, 17)
    g:rect(cx, y + 54, cw, 12)
    if p.rel > 0 then U.fill(cx + 2, y + 56, (cw - 4) * clamp(p.rel, 0, 100) // 100, 8) end
    local who = (p.kin == 1 and L('Мать', 'Mother') or p.kin == 2 and L('Отец', 'Father') or T(D:get('trait')[temper(p)])) .. S.F(L(' · {1} л.', ' · {1} y'), p.age)
    U.text(cx, y + 72, U.wrap(who, 17, cw)[1], 17)
    U.text(cx, y + 95, L('Сегодня ','Today ') .. T(D:get('mood')[md]), 17)
    U.text(cx, y + 117, S.F(L('Узнали о жизни: {1}/5', 'Known of their life: {1}/5'), p.known or 0), 16)
  end }
end
local function terms(a)
  local out = {}
  local cost = A.costOf(a, Hero.town(), 0)
  if A.start(a) > S.st.min then out[#out + 1] = L('в ', 'at ') .. S.clock(A.start(a)) end
  if a.mins > 0 then out[#out + 1] = S.span(a.mins) end
  if cost > 0 then out[#out + 1] = S.money(cost) end
  return #out > 0 and table.concat(out, ' · ') or nil
end
local function gone(p)
  if type(p) == 'table' and p.rel then for _, q in ipairs(S.st.hero.pp) do if q == p then return end end end
  return { { 'h', L('Люди', 'People') }, { 't', L('Этого человека больше нет среди ваших знакомых.', 'This person is no longer among those you know.') }, { 'b', L('Назад', 'Back'), function() U.back() end } }
end
local function notNow(b) b[#b + 1] = { 'b', L('Не сейчас', 'Not now'), function() C.mode = nil end }; return b end

scr.people = function()
  local h, t = S.st.hero, Hero.town()
  local b = { { 'h', L('Люди', 'People') } }
  if #h.pp == 0 then b[#b + 1] = { 't', L('Вы пока никого не знаете. Знакомства заводят на работе, в [1950:трактир|бар]е, на танцах, в церкви.', 'You know nobody yet. People are met at work, in the [1950:tavern|bar], at dances, in church.') } end
  for _, p in ipairs(h.pp) do
    b[#b + 1] = { 'b', P.name(p), function() U.go('person', p) end, (p.town ~= t.id and Town.name(S.st.towns[p.town]) .. ' · ' or '') .. Tk.tier(p.rel, p.f) .. ' · ' .. p.rel }
  end
  local m = S.st.talk
  if m and #m.owed > 0 then
    b[#b + 1] = { 'gap', 6 }
    for _, o in ipairs(m.owed) do b[#b + 1] = { 'r', L('Вам должны', 'You are owed'), nameOf(o) .. ': ' .. S.money(o.full) } end
  end
  b[#b + 1] = { 's', L('Число справа — насколько вы близки, от 0 до 100.', 'The number on the right is how close you are, 0 to 100.') }
  return b
end
-- the person's page: who it is, where the person works and lives, and what can be done together
scr.person = function(p)
  local b = gone(p)
  if b then return b end
  b = { card(p) }
  if S.said then b[#b + 1] = { 'note', S.said } end
  b[#b + 1] = { 't', P.about(p) }
  S.Pulse.about(b,p)
  b[#b + 1] = { 'b', L('Поговорить', 'Have a talk'), function() Tk.open(p); U.go('talk', p) end, nil, here(p) }
  for id in ('treat stay repay letter'):gmatch('%a+') do
    local a = A.by[id]
    local no, kind = A.can(a, nil, p)
    if not no or kind ~= 'other' then
      b[#b + 1] = { 'b', S.T(a.name), function()
        local ok = A.run(a, nil, p)
        if S.st.hero.dead then S.forget(); U.home('dead') elseif ok and id == 'stay' then S.save(); U.home('hero') end
      end, terms(a), no }
    end
  end
  for _, fn in ipairs(U.personMore) do fn(b, p) end
  return b
end
scr.talk = function(p)
  local b = gone(p)
  if b then return b end
  if C.p ~= p or C.ru ~= S.tongueNo then Tk.open(p) end
  local h = S.st.hero
  b = { card(p) }
  if C.said then b[#b + 1] = { 's', C.said } end
  if C.line and C.line ~= '' then b[#b + 1] = { 't', C.line } end
  if C.note then b[#b + 1] = { 's', C.note } end
  if C.ask then
    b[#b + 1] = { 'gap', 6 }
    b[#b + 1] = { 't', C.askText }
    for k, a in ipairs(D:get('ask' .. C.ask)[2]) do b[#b + 1] = { 'b', sums(T(a[1])), function() Tk.answer(p, k) end } end
    b[#b + 1] = { 'b', L('Промолчать', 'Say nothing'), function() C.ask, C.note = nil, nil end }
    return b
  end
  if C.mode == 'gift' then
    b[#b + 1] = { 's', L('Что подарить?','What to give?') }
    if not Town.has(Hero.town(), 'goods') then
      b[#b + 1] = { 't', L('Дарить нечего. Конфеты, цветы, книги и безделушки продают в магазинах, в каждом городе свои.', 'Nothing to give. Sweets, flowers, books and trifles are sold in shops, each town has its own.') }
    else
      for k, g in ipairs(D:get('gifts')) do
        C.gift = k
        b[#b + 1] = { 'b', T(g[1]), function() C.gift = k; if deed('present', p) then C.mode = nil end end, S.money(g[2] * RATE), (A.can(A.by.present, nil, p)) }
      end
    end
    return notNow(b)
  end
  if C.mode == 'help' then
    b[#b + 1] = { 's', L('О чём попросить?', 'What to ask for?') }
    for id in ('tip stay borrow'):gmatch('%a+') do
      local a = A.by[id]
      b[#b + 1] = { 'b', S.T(a.name), function() deed(id, p) end, terms(a), (A.can(a, nil, p)) }
    end
    local no = S.st.day - (p.helpDay or -99) < 14 and L('Этот друг недавно вам помог. Подождите пару недель.','This friend helped you recently. Wait a couple of weeks.')
      or h.hasRec and L('Рекомендация у вас уже есть.', 'You have a recommendation already.') or nil
    b[#b + 1] = { 'b', L('Попросить рекомендацию', 'Ask for a recommendation'), function()
      p.helpDay = S.st.day; h.hasRec = true
      S.news({ '{1} {2}: дана рекомендация.', '{1} {2} gave a recommendation.' }, 0, P.pairs(p))
      C.said, C.note = nil, nil
      C.line = L('«Для друга не жалко. Замолвлю словечко». Рекомендация у вас.', '"Anything for a friend. I will put in a word for you." You have a recommendation.')
    end, nil, no }
    return notNow(b)
  end
  b[#b + 1] = { 's', S.F(L('Разговор, {1}:', 'Talk, {1}:'), S.span(A.by[p.last ~= S.st.day and 'talk' or 'chat'].mins)) }
  local g = { 'g' }
  for _, q in ipairs(D:get('topic')) do g[#g + 1] = { T(q[2]), function() Tk.say(p, q[1]) end } end
  b[#b + 1] = g
  local function mode(m) return function() C.mode, C.said, C.note = m, nil, nil end end
  g = { 'g', { L('Учиться ремеслу','Learn the trade'), function() deed('lesson', p) end },
    { L('Обед в [1950:трактир|бар]е', 'Lunch at the [1950:tavern|bar]'), function() deed('treat', p, true) end },
    { L('Подарить...','Give a present...'), mode('gift') } }
  if p.rel >= 55 then g[#g + 1] = { L('Просить помощи','Ask for help'), mode('help') } end
  b[#b + 1] = g
  return b
end

-- ---------------------------------------------------------------- friends who come to ask (03b_social.lua)
-- what full help does by the kind of the request (1 loan, 2 deposit, 3 repairs, 4 moving, 5 shift, 6 good name):
-- closeness, strength, mood; and what the compromise does to closeness
local FULL = { { 14, 0, 0 }, { 15, 0, -5 }, { 14, -34, -9 }, { 12, -28, -7 }, { 15, -24, -7 }, { 14, 0, -6 } }
local PART = { 4, -2, 8, -3, -4, 5 }
local function half(a) return a.tpl == 1 and max(4 * RATE, a.amt * 4 // 10) or a.tpl == 2 and 10 * RATE or a.tpl == 3 and a.amt + 8 * RATE or a.tpl == 6 and 14 * RATE or 0 end
local function reqText(v, a) return (T(v):gsub('{h}', function() return P.first(Hero.name()) end):gsub('{a}', function() return S.money(a.amt) end):gsub('{b}', function() return S.money(half(a)) end)) end
local function owe(p, a, back, kind, days)
  local m = mem()
  m.owed[#m.owed + 1] = ref(p, { amt = back, full = a.amt or back, due = S.st.day + days, town = p.town, k = kind })
end
-- the three answers to a request: 1 full help, 2 the compromise, 3 a refusal
local function reqDo(a, i)
  local p, h = find(a), S.st.hero
  if not p then return end
  local t, n = a.tpl, a.amt
  local x, y = P.pairs(p)
  if i == 3 then
    S.Memory.remember(p,'refuse')
    p.rel = max(0, p.rel - (t == 6 and 20 or 18))
    S.news({ 'Вы отказали в трудной просьбе: {1} {2}. Дружба упала.', 'You refused a hard request: {1} {2}. The friendship has suffered.' }, 0, x, y)
    return
  elseif i == 2 then
    if t == 4 then Hero.fx({ energy = -16, mood = -3 }) elseif t == 5 then Hero.fx({ mood = -4 }) else S.pay('hero', { p.town, 'folk' }, half(a), 'gift') end
    S.Memory.remember(p,'help')
    p.rel = clamp(p.rel + PART[t], 0, 100)
    return
  end
  local f = FULL[t]
  if t <= 2 then
    S.pay('hero', { p.town, 'folk' }, n, 'loan')
    -- most of it comes back in two weeks; a close friend always pays in full
    owe(p, a, t == 1 and ((p.rel >= 72 or S.rnd(100) <= 75) and n or n // 2) or S.rnd(100) <= 80 and n or n * 6 // 10, 1, 14)
  elseif t <= 4 then S.pay('hero', { p.town, 'biz' }, n, 'gift')
  elseif t == 5 then
    if h.job and h.job.due >= n then h.job.due = h.job.due - n else S.pay('hero', { p.town, 'biz' }, min(h.cash, n), 'gift') end
  else h.hasRec = nil end
  Hero.fx({ energy = f[2], mood = f[3], health = t == 3 and -4 or 0 }, 'tired')
  S.Memory.remember(p,t<=2 and 'loan' or 'help')
  S.Self.deed('kind')
  p.rel = clamp(p.rel + f[1], 0, 100)
  p.last = S.st.day
  local done = D:get('req' .. t)[4]
  S.news(done, 0, x, y, S.money(n))
  return S.F(T(done), T(x), T(y), S.money(n))
end
local function reqCan(a, i)
  local h, n, t = S.st.hero, a.amt, a.tpl
  if i == 1 then
    if not (t <= 2 and h.cash >= n or t == 3 and h.cash >= n and h.energy >= 30 and h.health > 25 or t == 4 and h.cash >= n and h.energy >= 26
      or t == 5 and h.energy >= 24 and (h.cash >= n or h.job and h.job.due >= n) or t == 6) then
      return L('Не хватает денег или сил для полной помощи — выберите компромисс или отказ!', 'Not enough money or strength — pick the compromise or refuse!') end
  elseif i == 2 and not (t == 4 and h.energy >= 18 or t == 5 or t ~= 4 and h.cash >= half(a)) then
    return L('Даже на частичную помощь сейчас нет средств — придётся отказать.', 'You cannot afford even partial help — you must refuse.')
  end
end

-- ---------------------------------------------------------------- a close friend asks (61_friend.lua)
local function palText(v, a)
  local s = sums(T(v))
  s = s:gsub('{n}', function() return nameOf(a) end):gsub('{m}', function() return S.money(a.v or 0) end)
  return (s:gsub('{([^{}|]*)|([^{}|]*)}', a.pf and '%2' or '%1'):gsub('<([^<>|]*)|([^<>|]*)>', S.st.hero.sex == 2 and '%2' or '%1'))
end
-- the closer two people are, the slower they grow closer still
local function nearer(p, n)
  p.rel = clamp(p.rel + (n > 0 and p.rel > 60 and max(1, n * (105 - p.rel) // 45) or n), 0, 100)
  if n > 0 then p.last = S.st.day end
  return n >= 8 and L(' Дружба крепче.', ' The friendship is stronger.') or n <= -8 and L(' Между вами холодок.', ' There is a chill between you.') or ''
end
-- money that comes back from the people of the town: no more than they have
local function receive(town, n)
  n = min(n, max(0, S.st.towns[town].folk))
  if n > 0 then S.pay({ town, 'folk' }, 'hero', n, 'loan') end
  return n
end
-- An answer on a friend's page is data: the label, then
--   x the words; or try = { quality, base } / chance = of a hundred, with ok and bad words; or poor = dollars, with x
--   for the hero who has less and y for the one who has more
--   pay = 'folk' | 'biz' with why, part (per cent of the sum), owe (the friend will owe it); bet (a stake: ok is a win
--   of three stakes, even the stake back, bad a loss); get = per cent of the debt that comes back; late (what can be had)
--   energy, health, stock (food, when it went well), jobless = 'bad' | 'any' (the friend loses the job), die (when the
--   chance came), fine (when it went badly), badcl (closeness when it went badly), cl, mood, st (closeness, mood, nerves)
local function palDo(a, i)
  local p, h = find(a), S.st.hero
  local page = D:get('p_' .. tostring(a.k))
  if not p or not page then return end
  local q, town = page[i + 2], p.town
  local v = (a.v or 0) * (q.part or 100) // 100
  if q.part and v < 1 then v = 1 end
  if (q.pay or q.bet) and h.cash < v then S.note(S.F(L('Не хватает денег: нужно {1}.', 'Not enough money: {1} needed.'), S.money(v))); return false end
  local s, good, n, tail = q.x, true, 0, ''
  if q.poor then s = h.cash < q.poor * RATE and q.x or q.y end
  if q.pay then
    S.pay('hero', { town, q.pay }, v, q.why)
    if q.owe then owe(p, { amt = v }, v, 2, 250 + S.rnd(400)) end
  end
  if q.try then good = S.rnd(100) <= clamp(q.try[2] + 30 + Hero.q(q.try[1]) * 8, 8, 93)   -- the old dice: base + quality * 6, the common quality was 5
  elseif q.chance then good = S.rnd(100) <= q.chance end
  if q.ok then s = good and q.ok or q.bad end
  if q.bet then
    S.pay('hero', { town, 'biz' }, v, 'gift')
    local r = S.rnd(100)
    n = r <= 30 and v * 3 or r <= 55 and v or 0
    if n > 0 then S.pay(S.st.towns[town].biz >= n and { town, 'biz' } or 'world', 'hero', n, 'gift') end
    s = r <= 30 and q.ok or r <= 55 and q.even or q.bad
  end
  if q.get then n = receive(town, a.v * q.get // 100) end
  if q.late then n = receive(town, a.v * (S.rnd(100) <= 55 and 7 or 2) // 10) end
  if q.fine and not good then
    local fine = min(h.cash, clamp(h.cash // 50, 20 * RATE, 3000 * RATE))
    if fine > 0 then S.pay('hero', { town, 'gov' }, fine, 'fine'); tail = ' ' .. S.F(L('Штраф за ложные показания: {1}.', 'The fine for false evidence: {1}.'), S.money(fine)) end
  end
  if q.energy or q.health then Hero.fx({ energy = q.energy, health = q.health and -min(-q.health, max(0, h.health - 10)) }, 'tired') end
  if q.stock and good then h.stock = h.stock + q.stock end
  if q.jobless == 'any' or q.jobless and not good then p.work = 0 end
  if q.badcl and not good then nearer(p, q.badcl) end
  local text = S.F(palText(s, a), S.money(n)) .. tail
  if q.die and good then
    S.news({ 'Умер ваш знакомый: {1} {2}.', 'Someone you knew has died: {1} {2}.' }, 0, P.pairs(p))
    local pp = h.pp
    for k = #pp, 1, -1 do if pp[k] == p then table.remove(pp, k) end end
  end
  if q.mood then Hero.fx({ mood = (2 * q.mood - (q.st or 0)) // 2 }) end
  return text .. (q.cl and nearer(p, q.cl) or '')
end
-- two scenes serve all of it: a request of somebody the hero knows, and a page of a close friend
local function three(label, can, go)
  local o = {}
  for i = 1, 3 do o[i] = { function(a) return label(a, i) end, function(a) return go(a, i) end, can = can and function(a) return can(a, i) end } end
  return o
end
Scene.def('tk_req', { t = {'Просьба друга', 'A friend asks'}, who = find,
  x = function(a)
    local p = find(a)
    if not p then return L('Тот, кто хотел вас о чём-то попросить, уехал, не дождавшись.', 'The one who meant to ask you for something has left without waiting.') end
    local r = D:get('req' .. a.tpl)
    return Tk.tier(p.rel, p.f) .. ', ' .. p.rel .. '/100. ' .. reqText(r[5][a.v or 0] or r[1], a)
  end,
  o = three(function(a, i)
    if i == 3 then return S.F(L('Отказать (-{1} дружбы)', 'Refuse (-{1} trust)'), a.tpl == 6 and 20 or 18) end
    return reqText(D:get('req' .. a.tpl)[i + 1], a)
  end, reqCan, reqDo) })
Scene.def('tk_pal', { who = find,
  t = function(a) local page = D:get('p_' .. tostring(a.k)); return page and T(page[1]) or '' end,
  x = function(a) local page = D:get('p_' .. tostring(a.k)); return page and palText(page[2], a) or '' end,
  o = three(function(a, i) local page = D:get('p_' .. tostring(a.k)); return page and palText(page[i + 2][1], a) or L('Дальше', 'Go on') end, nil, palDo) })

-- ---------------------------------------------------------------- time
-- what a close friend may come with next; every page at most twice in a life
local function palPage(p, m)
  local h, can = S.st.hero, {}
  local age = Hero.age()
  local function add(k, n, top) if k ~= m.palLast and (m.used[k] or 0) < (top or 2) then for _ = 1, n do can[#can + 1] = k end end end
  add('fish', 2, 3); add('drink', 1); add('blood', 1, 1); add('alibi', age < 50 and 2 or 1, 1)
  if h.home and h.home.town == h.town then add('home', 1, 1) end
  local owes = false
  for _, o in ipairs(m.owed) do if o.k == 2 and find(o) == p then owes = true end end
  if not owes then add('money', 3) end
  if not p.wed and age >= 22 and age < 50 then add('wed', 3, 1) end
  if h.cash >= 60 * RATE then add('bet', 2, 1) end
  if h.cash >= 2000 * RATE or age >= 35 then add('word', 1, 3) end
  return can[1] and S.Self.choose(can, 'pal')
end
local SUM = { money = 1215, bet = 1540, blood = 625 }   -- a share of the purse, per cent, and the least, old dollars
S.on('week', function()
  local st, h = S.st, S.st.hero
  if not h or h.dead or Hero.held(h) or Scene.waiting() > 0 then return end
  local m = mem()
  -- somebody the hero knows comes with a request: two or three times a year (what else they come with: 99_zzvisits)
  if st.day - m.reqDay >= (st.detail==1 and 160 or st.detail==3 and 56 or 98) and S.rnd(100) <= 22 then
    local c = {}
    for _, p in ipairs(h.pp) do
      if not p.kin and p.town == h.town and p.rel >= 32 and st.day - (p.reqDay or -99) >= 56 then c[#c + 1] = p end
    end
    if c[1] then
      local p = c[S.rnd(#c)]
      local pool = { 1, 2, 3, 4 }
      if h.job then pool[#pool + 1] = 5 end
      if h.hasRec then pool[#pool + 1] = 6 end
      local tpl = S.Self.choose(pool, 'req')
      if tpl == m.reqTpl then tpl = pool[1] == tpl and pool[2] or pool[1] end
      local amt = tpl == 1 and (24 + S.rnd(5) * 6) * RATE or tpl == 2 and 30 * RATE or tpl == 3 and 10 * RATE or tpl == 4 and 8 * RATE
        or tpl == 5 and max(40, Hero.pay(st.towns[h.job.town], h.job.tier, h.job.plot) // 6) or 16 * RATE
      -- the words not heard for years; when all of them have been, nobody comes this time
      local vs = {}
      for v = 0, #D:get('req' .. tpl)[5] do if S.fresh('rq' .. tpl .. v, 6) then vs[#vs + 1] = v end end
      local v = vs[1] and vs[S.rnd(#vs)]
      if not v then m.reqDay = st.day - 60; return end
      if Scene.push('tk_req', ref(p, { tpl = tpl, amt = amt, v = v })) then
        S.fresh('rq' .. tpl .. v, 0, true)
        m.reqDay, m.reqTpl, p.reqDay = st.day, tpl, st.day
        return
      end
    end
  end
  -- a close friend comes with something of his own: a few times a year at most
  if st.day >= m.palNext then
    local c = {}
    for _, p in ipairs(h.pp) do if not p.kin and not p.mate and p.town == h.town and p.rel >= 55 then c[#c + 1] = p end end
    if c[1] then
      local p = c[S.rnd(#c)]
      local k = palPage(p, m)
      local s = k and SUM[k]
      if k and Scene.push('tk_pal', ref(p, { k = k, v = s and max(s % 100 * RATE, min(h.cash // 100 * (s // 100), 20000 * RATE)) or nil })) then
        m.used[k] = (m.used[k] or 0) + 1; m.palLast = k
        if k == 'wed' then p.wed = S.year() end
        m.palNext = st.day + 120 + S.rnd(200)
      end
    end
  end
end)
S.on('night', function()
  local st, h = S.st, S.st.hero
  if not h or h.dead then return end
  -- the word "friend" is earned once
  for _, p in ipairs(h.pp) do
    if p.rel >= 55 and not p.fr then
      p.fr = true
      if not p.kin then S.news({ 'Новый друг: {1} {2}.', 'A new friend: {1} {2}.' }, 0, P.pairs(p)) end
    elseif p.fr and p.rel < 45 then p.fr = nil end
  end
  local m = st.talk
  if not m then return end
  for i = #m.owed, 1, -1 do
    local o = m.owed[i]
    if st.day >= o.due then
      local p = find(o)
      if not p then table.remove(m.owed, i)   -- the debtor is gone, and the debt with him
      elseif o.k == 2 then
        if Scene.push('tk_pal', ref(p, { k = S.rnd(100) <= 61 + p.rel // 5 and 'repay' or 'late', v = o.amt })) then table.remove(m.owed, i) end
      else
        local x, y = P.pairs(p)
        local n = receive(o.town, o.amt)
        if n < o.full then S.news({ '{1} {2}: удалось вернуть только {3} из {4}, с извинениями за трудные дела.', '{1} {2} could only repay {3} of {4}.' }, 0, x, y, S.money(n), S.money(o.full))
        else S.news({ '{1} {2}: весь долг возвращён, {3}, с благодарностью!', '{1} {2} repaid {3}!' }, 0, x, y, S.money(n)) end
        table.remove(m.owed, i)
      end
    end
  end
end)
