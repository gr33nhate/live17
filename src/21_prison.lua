-- 21_prison.lua: a sentence is a life of its own - regime, respect, the guards, letters, parole and escape
local V = App.V
local fl, min, max, round, clamp = App.math.fl, App.math.min, App.math.max, App.math.round, App.math.clamp
local L = V.L
local W, Know, Hero, Scene, EduLaw = V.World, V.Know, V.Hero, V.Scene, V.EduLaw
local dice = Scene.dice
local function T(v) return L(v[1], v[2]) end
local Pr = { act = 'quiet', resp = 15, guard = 50, dig = 0, total = 0, served = 0, terms = 0, asked = -99, next = 0 }
V.Prison = Pr
local function now() return V.elapsed or 0 end
function V.jailed() return (EduLaw.prisonDays or 0) > 0 end

local ACTS = {
  { 'quiet', {'Сидеть тихо','Keep quiet'}, {'нервы -4 в день, охрана довольна','stress -4 a day, the guards are pleased'} },
  { 'work', {'Работать в цехе','Work in the shop'}, {'$1 в день, охрана +, ремесло слесаря','$1 a day, guards +, metalwork'} },
  { 'books', {'Библиотека','The library'}, {'право и наука растут, нервы -3 в день','law and science grow, stress -3 a day'} },
  { 'gym', {'Двор и гири','The yard and weights'}, {'сила и умение драться, здоровье','strength and fighting, health'} },
  { 'gang', {'Держаться блатных','Stay with the gang'}, {'уважение +, охрана -, полезные знакомства','respect +, guards -, useful contacts'} },
  { 'dig', {'Готовить побег','Prepare an escape'}, {'лаз растёт, но могут поймать: срок +10%','the tunnel grows, but if caught: term +10%'} },
}

Scene.ext.resp = function(_, v) Pr.resp = clamp(Pr.resp + v, 0, 100); return L('Уважение ','Respect ') .. (v > 0 and '+' or '') .. v .. '.' end
Scene.ext.guard = function(_, v) Pr.guard = clamp(Pr.guard + v, 0, 100); return L('Охрана ','Guards ') .. (v > 0 and '+' or '') .. v .. '.' end
Scene.ext.days = function(_, v) if not V.jailed() then return end; EduLaw.prisonDays = max(1, EduLaw.prisonDays + v); return (v > 0 and L('Срок +','Term +') or L('Срок ','Term ')) .. v .. L(' дн.',' days.') end
local function fight(p, a, good, bad)
  local ok = dice(100) <= 30 + p.stats[1] * 4 + Hero.craftLevel(p, 24) / 2
  return Scene.fx(p, ok and good or bad, a) .. (ok and L(' Вы устояли.', ' You held your ground.') or L(' Вышло больно.', ' It went badly.'))
end

Scene.add({
  jail_first = { jail = true, t = {'Камера', 'The cell'}, x = {'Дверь закрылась так, будто навсегда. Шесть коек, пять пар глаз. Старший, с наколотым якорем, кивает на место у двери: «Новенький спит на сквозняке. Или есть что сказать?»', 'The door shut as if for good. Six bunks, five pairs of eyes. The eldest, with an anchor tattoo, nods at the place by the door: "The new one sleeps in the draught. Or have you something to say?"'},
    o = { { {'Лечь у двери', 'Take the place by the door'}, { guard = 4, health = -3, resp = 2 }, {'Неделю вы изучали сквозняк. Он приходил ровно в три.', 'For a week you studied the draught. It came at three sharp.'} }, { {'Рассказать историю', 'Tell a story'}, { resp = 10, mood = 6 }, {'Слушали до утра. Место дали у окна: за продолжение.', 'They listened till dawn. You got the place by the window, for the sequel.'} }, { {'«Есть: подвинься»', '"Yes: move over"'}, function(p, a) return fight(p, a, { resp = 18, health = -4, guard = -6 }, { resp = 4, health = -14, guard = -6 }) end } } },
  jail_bread = { jail = true, t = {'Пайка', 'The ration'}, x = {'Здоровяк из соседней камеры забрал ваш хлеб и смотрит, что будет. Весь стол тоже смотрит. Ложки замерли.', 'A big man from the next cell took your bread and waits to see what happens. The whole table waits too. Spoons have stopped.'},
    o = { { {'Вернуть силой', 'Take it back'}, function(p, a) return fight(p, a, { resp = 16, health = -5, guard = -8 }, { resp = -4, health = -16, guard = -8 }) end }, { {'Отдать и вторую половину', 'Give him the other half too'}, { satiety = -14, resp = 6 }, {'Он растерялся. Назавтра принёс сахар.', 'He was taken aback. The next day he brought sugar.'} }, { {'Позвать охрану', 'Call the guards'}, { guard = 10, resp = -16 }, {'Хлеб вернули. Разговоры за столом стихли надолго.', 'The bread was returned. The talk at the table stopped for a long time.'} } } },
  jail_letter = { jail = true, t = {'Письмо', 'A letter'}, x = {'Конверт вскрыт и заклеен криво. Почерк знакомый, две строки вымараны чернилами, зато остальное целиком ваше: дома дождь, сосед завёл гуся, вас ждут.', 'The envelope was opened and glued crookedly. The hand is familiar, two lines are blacked out, but the rest is all yours: it rains at home, the neighbour has a goose, they are waiting.'},
    o = { { {'Перечитать и ответить', 'Reread it and answer'}, { stress = -14, mood = 12 }, {'Ответ вы писали три вечера. Про гуся вышло лучше всего.', 'The answer took three evenings. The part about the goose came out best.'} }, { {'Читать вслух камере', 'Read it aloud to the cell'}, { resp = 8, stress = -8 }, {'За гуся переживали все. Имя ему выбирали голосованием.', 'Everyone worried about the goose. His name was put to a vote.'} } } },
  jail_shiv = { jail = true, t = {'Обыск', 'The search'}, x = {'Ночью перевернули всю камеру. Под вашим матрасом заточка. Вы видите её впервые, а человек с якорем почему-то смотрит в потолок.', 'At night they turned the whole cell over. Under your mattress is a shiv. You see it for the first time, and the man with the anchor is for some reason studying the ceiling.'},
    o = { { {'Взять на себя', 'Take the blame'}, { days = 7, resp = 22, guard = -14 }, {'Карцер, холод и кипяток дважды в день. Зато спина теперь прикрыта.', 'The punishment cell, cold, hot water twice a day. But your back is now covered.'} }, { {'«Не моё»', '"It is not mine"'}, { guard = -4, resp = 2, stress = 8 }, {'Не поверили, но и не доказали.', 'They did not believe you, but could not prove it.'} }, { {'Показать на соседа', 'Point at your neighbour'}, { guard = 14, resp = -26, health = -8 }, {'Вас перевели в другую камеру. Слух дошёл туда раньше.', 'You were moved to another cell. The rumour got there first.'} } } },
  jail_chess = { jail = true, t = {'Партия с начальником', 'A game with the governor'}, x = {'Начальник тюрьмы ищет, с кем сыграть в шахматы. Все отказались: выиграть опасно, проиграть обидно. Доска уже расставлена.', 'The prison governor wants a chess partner. Everyone refused: winning is dangerous, losing is a shame. The board is set.'},
    o = { { {'Играть честно', 'Play fair'}, function(p, a) local ok = dice(12) <= p.stats[4]; return Scene.fx(p, ok and { guard = 16, resp = 8 } or { guard = 8, mood = 4 }, a) .. (ok and L(' Мат на тридцатом ходу. Он молчал минуту, потом попросил реванш.', ' Mate in thirty. He was silent for a minute, then asked for a rematch.') or L(' Вы проиграли красиво. Он это оценил.', ' You lost beautifully. He appreciated it.')) end }, { {'Поддаться', 'Let him win'}, { guard = 10, mood = -4 }, {'Он заметил. Но ему было приятно.', 'He noticed. But he was pleased.'} }, { {'Отказаться', 'Refuse'}, { resp = 5 }, {'В камере одобрили. Доска до вечера стояла пустая.', 'The cell approved. The board stood empty until evening.'} } } },
  jail_card = { jail = true, t = {'Карты из хлеба', 'Cards made of bread'}, x = {'Колода вылеплена из мякиша и подкрашена свёклой. На кону сахар, носки и очередь в душ.', 'The pack is moulded from bread and coloured with beet. At stake are sugar, socks and a place in the shower queue.'},
    o = { { {'Сесть играть', 'Sit down to play'}, function(p, a) local ok = dice(2) == 1; return Scene.fx(p, ok and { resp = 8, satiety = 12 } or { satiety = -8, stress = 4 }, a) .. (ok and L(' Вы выиграли пиковую даму и съели её.', ' You won the queen of spades and ate her.') or L(' Носки ушли. Хорошие были носки.', ' The socks are gone. They were good socks.')) end }, { {'Судить игру', 'Be the judge'}, { resp = 6, stress = -4 }, {'Судья спит спокойнее всех.', 'The judge sleeps best of all.'} } } },
  jail_riot = { jail = true, t = {'Бунт', 'The riot'}, x = {'Из столовой летят миски. Кто-то поджёг матрас, кто-то открыл чужую дверь. Охрана отступила к воротам и строится.', 'Bowls are flying out of the canteen. Someone set fire to a mattress, someone opened a door. The guards fell back to the gate and are forming up.'},
    o = { { {'Увести раненого охранника', 'Pull a wounded guard out'}, { guard = 30, days = -10, resp = -8, health = -4 }, {'Он пожал вам руку через решётку. Бумаги пошли наверх.', 'He shook your hand through the bars. The papers went upstairs.'} }, { {'Запереться и ждать', 'Lock yourself in and wait'}, { stress = 8 }, {'К утру пахло гарью и кашей.', 'By morning it smelled of smoke and porridge.'} }, { {'Быть впереди', 'Be in front'}, { resp = 28, guard = -30, days = 14, health = -10 }, {'Вы продержались ночь. О ней будут рассказывать дольше.', 'You held out one night. It will be told about for longer.'} } } },
  jail_teach = { jail = true, t = {'Грамота', 'Letters'}, x = {'Старик с соседней койки сознался шёпотом: он не умеет читать. Сорок лет ему читали другие, и он подозревает, что врали.', 'The old man on the next bunk confessed in a whisper: he cannot read. For forty years others read to him, and he suspects they lied.'},
    o = { { {'Учить его по вечерам', 'Teach him in the evenings'}, { craft = {13, 6}, resp = 10, mood = 10 }, {'Первым он прочёл свой приговор. Сказал: «Складно написано».', 'The first thing he read was his own sentence. "Nicely put," he said.'} }, { {'Читать ему самому', 'Read to him yourself'}, { resp = 5, stress = -6 }, {'Вы читали честно. Даже скучные места.', 'You read honestly. Even the dull parts.'} } } },
  jail_deal = { jail = true, t = {'Предложение', 'An offer'}, x = {'Человек в хорошем пальто пришёл на свидание, хотя вы его не знаете. «Выйдете, отвезёте чемодан. Один раз. А пока вас здесь никто не тронет».', 'A man in a good coat came to visit, though you do not know him. "When you get out, you will carry a suitcase. Once. Until then nobody here will touch you."'},
    o = { { {'Согласиться', 'Agree'}, { cash = 18, resp = 20, guard = -8, stress = 6 }, {'Вам передали сигареты и чужую фамилию.', 'You were handed cigarettes and somebody else\'s surname.'} }, { {'Отказаться', 'Refuse'}, { stress = 4, mood = 4 }, {'Он не обиделся. Он записал.', 'He was not offended. He made a note.'} } } },
})
Scene.add({
  jail_back = { jail = true, t = {'Снова здесь', 'Here again'}, x = {'Старший с якорем даже не удивился. «Койку держали. Подушку, правда, проиграли». На стене всё ещё ваши зарубки.', 'The eldest with the anchor was not even surprised. "We kept your bunk. The pillow we lost at cards." Your notches are still on the wall.'},
    o = { { {'Обнять старших', 'Embrace the old hands'}, { resp = 12, mood = 4 }, {'Вам налили чаю, чёрного, как приговор.', 'They poured you tea as black as a sentence.'} }, { {'Отыграть подушку', 'Win the pillow back'}, function(p, a) local ok = V.Odds.hit((V.Odds.calc(35, { { k = 4, w = 4 }, { k = 6, w = 2 } }))); return Scene.fx(p, ok and { resp = 14, stress = -6 } or { resp = 2, satiety = -6 }, a) .. (ok and L(' Подушка вернулась, и с ней одеяло.', ' The pillow came back, and a blanket with it.') or L(' Теперь и одеяло не ваше.', ' Now the blanket is not yours either.')) end }, { {'Лечь лицом к стене', 'Lie facing the wall'}, { stress = -4, guard = 4 }, {'Зарубки пришлось продолжить.', 'The notches had to go on.'} } } },
  jail_rat = { jail = true, t = {'Крыса Матильда', 'Matilda the rat'}, x = {'Крыса приходит каждый вечер, садится у двери и слушает разговоры. Камера спорит: доносит или скучает.', 'A rat comes every evening, sits by the door and listens. The cell argues whether she informs or is just bored.'},
    o = { { {'Делиться коркой', 'Share a crust'}, { satiety = -5, mood = 12 }, {'На третий вечер она принесла пуговицу. От начальника.', 'On the third evening she brought a button. The governor\'s.'} }, { {'Учить её носить записки', 'Teach her to carry notes'}, function(p, a) local ok = V.Odds.hit((V.Odds.calc(25, { { k = 4, w = 5 } }))); return Scene.fx(p, ok and { resp = 16, mood = 6 } or { mood = 2 }, a) .. (ok and L(' Почта заработала. Берёт сыром.', ' The post is running. She charges cheese.') or L(' Записку она съела. Видимо, прочла.', ' She ate the note. Apparently after reading it.')) end } } },
  jail_tooth = { jail = true, t = {'Зуб', 'A tooth'}, x = {'У соседа раздуло щёку. Врач будет в четверг, а сегодня пятница. Есть нитка, дверь и шесть советчиков.', 'Your neighbour\'s cheek is swollen. The doctor comes on Thursday; today is Friday. There are a thread, a door and six advisers.'},
    o = { { {'Взяться самому', 'Do it yourself'}, { craft = {12, 4}, resp = 12, stress = 4 }, {'Зуб вылетел в коридор. Охрана подняла тревогу.', 'The tooth flew into the corridor. The guards raised the alarm.'} }, { {'Требовать врача', 'Demand a doctor'}, { guard = -6, resp = 8 }, {'Стучали всей камерой. Врач пришёл в тапках.', 'The whole cell banged. The doctor came in slippers.'} } } },
  jail_choir = { jail = true, t = {'Хор', 'The choir'}, x = {'Священник собирает хор к празднику. Теноров нет, есть два взломщика и один очень громкий мошенник.', 'The priest is gathering a choir. There are no tenors, only two burglars and one very loud swindler.'},
    o = { { {'Петь', 'Sing'}, { craft = {25, 4}, guard = 8, mood = 8 }, {'На высокой ноте треснуло стекло. Решётка, к сожалению, нет.', 'A pane cracked on the high note. The bars, sadly, did not.'} }, { {'Переворачивать ноты', 'Turn the pages'}, { guard = 5, stress = -4 }, {'Вы перевернули две сразу. Никто не заметил.', 'You turned two at once. Nobody noticed.'} } } },
  jail_wall = { jail = true, t = {'Стук в стене', 'Knocking in the wall'}, x = {'За стеной кто-то выстукивает азбуку. Три ночи подряд одно и то же слово.', 'Someone taps letters behind the wall. The same word for three nights.'},
    o = { { {'Разобрать слово', 'Work the word out'}, function(p, a) local ok = V.Odds.hit((V.Odds.calc(20, { { k = 4, w = 6 }, { k = 6, w = 3 } }))); if ok then Pr.dig = min(100, Pr.dig + 12) end; return ok and L('«Кирпич третий слева». Кирпич и правда шатается.', '"Third brick from the left." The brick is indeed loose.') or L('Выходит «каша». Возможно, он просто голоден.', 'It says "porridge". Perhaps he is simply hungry.') end }, { {'Постучать в ответ', 'Knock back'}, { mood = 10, stress = -4 }, {'Вы обменялись анекдотом. Смеялись оба, через метр кирпича.', 'You traded a joke. Both laughed, through a metre of brick.'} }, { {'Сказать охране', 'Tell the guards'}, { guard = 14, resp = -18 }, {'Стук прекратился. Тишина оказалась хуже.', 'The knocking stopped. The silence was worse.'} } } },
  jail_cook = { jail = true, t = {'Повар заболел', 'The cook is ill'}, x = {'Повар слёг, отведав своего. На кухне триста мисок, мешок крупы и половина лука.', 'The cook fell ill after tasting his own. In the kitchen: three hundred bowls, a sack of groats and half an onion.'},
    o = { { {'Встать к котлу', 'Take the cauldron'}, { craft = {20, 6}, resp = 12, satiety = 18, guard = 6 }, {'Добавки просили даже с вышки.', 'Even the watchtower asked for seconds.'} }, { {'Унести лук', 'Carry off the onion'}, { resp = 6, satiety = 6 }, {'Его делили ниткой, на восемь.', 'It was divided with a thread, into eight.'} } } },
  jail_tailor = { jail = true, t = {'Мундир начальника', 'The governor\'s uniform'}, x = {'Начальник растолстел, а смотр завтра. Он стоит в коридоре и держит брюки руками.', 'The governor has grown stout and the parade is tomorrow. He stands in the corridor holding his trousers.'},
    o = { { {'Расставить швы', 'Let out the seams'}, { craft = {2, 5}, guard = 16 }, {'На смотре он дышал. Впервые за год.', 'At the parade he breathed. For the first time in a year.'} }, { {'Зашить в подкладку жалобу', 'Sew a complaint into the lining'}, { resp = 18, guard = -6, mood = 10 }, {'Инспектор нашёл её, когда вешал мундир. Кашу стали солить.', 'The inspector found it while hanging the coat up. They began to salt the porridge.'} } } },
  jail_snow = { jail = true, t = {'Двор', 'The yard'}, x = {'На прогулке дали лопаты. Двор маленький, небо большое, охранник мёрзнет сильнее вас.', 'Shovels were handed out at exercise. The yard is small, the sky is large, and the guard is colder than you.'},
    o = { { {'Работать в охотку', 'Work with a will'}, { health = 4, guard = 6, stress = -8 }, {'Руки вспомнили, что они руки.', 'Your hands remembered they were hands.'} }, { {'Слепить начальника', 'Build the governor'}, { resp = 12, guard = -4, mood = 8 }, {'Вышел похож. Особенно живот. Он сам приходил смотреть.', 'A good likeness, the belly above all. He came to see it himself.'} } } },
  jail_judge = { jail = true, t = {'Сосед-судья', 'The judge next door'}, x = {'Новый сосед сам был судьёй. Говорит, что сажал за меньшее, и просит верхнюю койку.', 'The new neighbour used to be a judge. He says he jailed people for less, and asks for the upper bunk.'},
    o = { { {'Уступить за уроки права', 'Give it up for law lessons'}, { craft = {14, 8}, resp = -2 }, {'Он разбирал ваше дело два вечера и нашёл в нём три ошибки. Две ваши.', 'He went through your case for two evenings and found three mistakes. Two of them yours.'} }, { {'Устроить ему суд', 'Put him on trial'}, { resp = 14, mood = 8 }, {'Приговорили к мытью полов. Обжаловать он не стал.', 'He was sentenced to mop the floor. He did not appeal.'} } } },
  jail_boots = { jail = true, t = {'Сапоги', 'Boots'}, x = {'Человек уходит на волю и оставляет сапоги. Хорошие, почти без истории. Смотрят на них все.', 'A man is leaving and his boots stay. Good ones, with hardly any history. Everyone is looking at them.'},
    o = { { {'Бороться за них', 'Wrestle for them'}, function(p, a) return fight(p, a, { resp = 14, health = -3, mood = 8 }, { health = -9, resp = 4 }) end }, { {'Предложить жребий', 'Propose drawing lots'}, { resp = 8 }, {'Выиграл человек с деревянной ногой. Он взял один.', 'The man with the wooden leg won. He took one.'} } } },
  jail_doctor = { jail = true, t = {'Больничка', 'The sick ward'}, x = {'Доктор устал и добрый. «Жалобы есть?» Там чистые простыни и окно на реку.', 'The doctor is tired and kind. "Any complaints?" There are clean sheets there and a window on the river.'},
    o = { { {'Кашлять убедительно', 'Cough convincingly'}, function(p, a) local ok = V.Odds.hit((V.Odds.calc(30, { { k = 5, w = 5 } }))); return Scene.fx(p, ok and { health = 10, stress = -12 } or { guard = -5, stress = 3 }, a) .. (ok and L(' Неделя у реки. Пароходы гудели вам лично.', ' A week by the river. The steamers hooted for you personally.') or L(' «Кашель театральный, пятый ряд», записал доктор.', ' "A stage cough, fifth row," the doctor wrote.')) end }, { {'Помочь ему с больными', 'Help him with the sick'}, { craft = {12, 6}, guard = 10 }, {'Он научил вас бинтовать и молчать.', 'He taught you to bandage and to keep quiet.'} } } },
  jail_paint = { jail = true, t = {'Портрет', 'The portrait'}, x = {'Охранник просит нарисовать невесту по описанию. Описание: «красивая».', 'A guard asks you to draw his bride from a description. The description is: "beautiful".'},
    o = { { {'Нарисовать', 'Draw her'}, { guard = 12, mood = 6 }, {'Невеста сказала, что похожа. Свадьба не отменилась.', 'The bride said it was like her. The wedding was not called off.'} }, { {'Взять хлебом вперёд', 'Take payment in bread first'}, { satiety = 16, resp = 6 }, {'Рисовали вчетвером. Нос вышел коллективный.', 'Four of you drew it. The nose was a joint effort.'} } } },
  jail_bird = { jail = true, t = {'Птица в коридоре', 'A bird in the corridor'}, x = {'В корпус залетела галка и не может найти выход. Вся тюрьма болеет за неё молча.', 'A jackdaw flew into the block and cannot find the way out. The whole prison is silently on her side.'},
    o = { { {'Выпустить через окно прачечной', 'Let her out by the laundry window'}, { mood = 14, resp = 6 }, {'Улетела. В тот вечер никто не ругался.', 'She flew. Nobody swore that evening.'} }, { {'Запомнить, где окно', 'Remember where the window is'}, function(p, a) Pr.dig = min(100, Pr.dig + 10); return Scene.fx(p, { mood = 4 }, a) .. L(' Птица показала дорогу. Осталось стать тоньше.', ' The bird showed the way. All that remains is to be thinner.') end } } },
})
local WEEKLY = { 'jail_bread', 'jail_letter', 'jail_shiv', 'jail_chess', 'jail_card', 'jail_riot', 'jail_teach', 'jail_deal', 'jail_rat', 'jail_tooth', 'jail_choir', 'jail_wall', 'jail_cook', 'jail_tailor', 'jail_snow', 'jail_judge', 'jail_boots', 'jail_doctor', 'jail_paint', 'jail_bird' }

-- The day the sentence begins: office, post and good name are gone
-- Not every town keeps a prison: the capital does, and some of the big towns
function Pr.has(cid)
  local t = W.Cities()[cid]
  return t and not t.ghost and (W.Countries()[t.country].cap == cid or t.class >= 3 and V.roll(cid, 611, 3) == 1) or false
end
function Pr.town(cid)
  if not cid or Pr.has(cid) then return cid end
  local x, y = W.xy(W.cityHex(cid)); local best, bd
  for k, t in ipairs(W.Cities()) do if t.country == W.Cities()[cid].country and Pr.has(k) then local a, b = W.xy(W.cityHex(k)); local d = (a - x) ^ 2 + (b - y) ^ 2; if not bd or d < bd then best, bd = k, d end end end
  return best or cid
end
function Pr.enter(days)
  local cid = W.S(V.hero)
  local to = days > 7 and Pr.town(cid) or cid
  Pr.from = nil
  if to and to ~= cid then
    Pr.from = cid
    if V.Runs then V.Runs.cur = nil end; if V.Trip then V.Trip.cur = nil end
    V.hero = W.cityHex(to); V.sel, V.center = V.hero, V.hero
    V.Items.onHexEnter(V.hero); V.Transit.syncHere(); W.updateRoutes()
    Know.onArrive(to); if V.Store.swapActiveTown then V.Store.swapActiveTown(to) end
    V.log(L('Суд','Court'), L('В вашем городе тюрьмы нет. Этапом, в вагоне с решёткой, вас привезли в город ', 'Your town has no prison. A barred railway car took you to ') .. W.title(W.Cities()[to]) .. '.')
  end
  if days > 7 and V.Purse then V.Purse.seize() end
  Pr.act, Pr.resp, Pr.guard, Pr.dig, Pr.total, Pr.served = 'quiet', 15 + min(25, (V.Under and V.Under.rank or 0) * 10), 50, 0, days, 0
  Pr.terms, Pr.asked, Pr.next = Pr.terms + 1, -99, now() + 8 + dice(4)
  Scene.q = {}
  if V.Events then V.Events.pending = nil end
  if V.Social then V.Social.pendingReq = nil end
  local P = V.Politics
  if P then
    for cid, f in pairs(P.fame) do P.fame[cid] = f < 0 and f or fl(f * 0.45) end
    if V.Mayor then V.Mayor.fall(L('Приговор вступил в силу: вы больше не мэр.', 'The sentence is in force: you are no longer mayor.')) end
  end
  for _, c in ipairs(Know.contacts) do c.trust = max(5, fl((c.trust or 14) * 0.75)) end
  if Pr.terms <= 2 then Scene.push(Pr.terms == 2 and 'jail_back' or 'jail_first', {}) else Pr.next = now() + 3 end
end
function Pr.parole()
  local p = V.person
  local b = V.Code.board() - Pr.served
  if b > 0 then return false, Pr.kind == 'death' and L('Приговорённых к казни комиссия не слушает.', 'The board does not hear those sentenced to death.') or L('Просить можно через: ', 'You may ask in: ') .. V.Code.span(b) .. '.' end
  if now() - Pr.asked < 14 then return false, L('Комиссия собирается раз в две недели.', 'The board meets every two weeks.') end
  return App.tx(function()
    Pr.asked = now()
    local chance = clamp(Pr.guard - 10 + p.stats[5] * 2 + fl(Hero.craftLevel(p, 14) / 3) - Pr.terms * 8 - (Pr.kills or 0) * 12, 3, 92)
    if dice(100) <= chance then
      EduLaw.prisonDays = 1; Pr.kind, Pr.kill = nil, nil
      V.err = L('Комиссия согласилась: завтра вы свободны.', 'The board agreed: you are free tomorrow.')
    else V.err = L('Комиссия отказала. Помогают работа и хорошие отношения с охраной.', 'The board refused. Work and good terms with the guards help.') end
    return true
  end)
end
function Pr.late(n) return max(n, fl(min(Pr.total, 9000) / 10)) end -- an attempt costs a tenth of the term
function Pr.escape() return App.tx(function() Pr.e = V.Escape.new(); V.screen = 'escape'; return true end) end
function Pr.escaped(ok)
  local p = V.person
  return App.tx(function()
    Pr.e = nil
    if ok then
      local left = EduLaw.prisonDays
      EduLaw.prisonDays = 0
      local cid = W.S(V.hero) or 1
      local lc = EduLaw.openCase(cid, L('Побег','Escape'), 200, min(25 * 365, left) + 40 + min(365, fl(left / 4)), 10)
      lc.kills = Pr.kills; Pr.kind, Pr.kill, Pr.kills = nil, nil, nil
      if V.Past then V.Past.add(L('Побег из тюрьмы. Теперь вас ищут в этой стране.', 'Escaped from prison. This country is now looking for you.'), true) end
      V.err = L('Вы на воле. За десять дней лучше пересечь границу.', 'You are out. Better cross the border within ten days.')
      V.screen = W.S(V.hero) and 'place' or 'map'
    else
      Pr.dig = 20; Pr.guard = max(0, Pr.guard - 30)
      local add = Pr.late(25); EduLaw.prisonDays = EduLaw.prisonDays + add; Pr.total = Pr.total + add; p.health = max(8, p.health - 10)
      V.err = L('Поймали во дворе. Срок +', 'Caught in the yard. Term +') .. V.Code.span(add) .. '.'; V.screen = 'prison'
    end
    return true
  end)
end

local function day(p)
  if not V.jailed() then
    -- the gate opens in a strange town: a ticket home is given with the papers
    if Pr.from and Pr.total > 0 then local n = 8; p.cash = p.cash + n; V.err = L('Вы свободны. Вы в городе ', 'You are free. This is ') .. W.title(W.city(V.hero)) .. L(', на дорогу домой выдали $8.', '; you were given $8 for the way home.'); V.log(L('Тюрьма','Prison'), V.err); Pr.from = nil end
    return
  end
  Pr.served = Pr.served + 1
  local a = Pr.act
  local function stress(n) p.stress = clamp((p.stress or 0) + n, 0, 100) end
  if a == 'quiet' then stress(-4); if Pr.served % 3 == 0 then Pr.guard = min(100, Pr.guard + 1) end
  elseif a == 'work' then p.cash = p.cash + 1; stress(-1); Pr.guard = min(100, Pr.guard + 1); if Pr.served % 4 == 0 then Hero.gainCraft(p, 3, 1) end
  elseif a == 'books' then stress(-3); if Pr.served % 3 == 0 then Hero.gainCraft(p, Pr.served % 2 == 0 and 14 or 13, 1) end
  elseif a == 'gym' then stress(-2); Hero.heal(p, 1); if Pr.served % 4 == 0 then Hero.gainCraft(p, 24, 1) end; V.Odds.grow(1, 3)
  elseif a == 'gang' then
    Pr.resp = min(100, Pr.resp + 1); if Pr.served % 2 == 0 then Pr.guard = max(0, Pr.guard - 1) end
    if Pr.served % 5 == 0 then Hero.gainCraft(p, 24, 1) end
  elseif a == 'dig' then
    Pr.dig = min(100, Pr.dig + 4 + fl(p.stats[1] / 4)); stress(1)
    if dice(100) <= (Pr.guard < 35 and 5 or 3) then
      local add = Pr.late(20); EduLaw.prisonDays = EduLaw.prisonDays + add; Pr.total = Pr.total + add; Pr.dig, Pr.guard, Pr.act = 0, max(0, Pr.guard - 25), 'quiet'
      V.log(L('Тюрьма','Prison'), L('Лаз нашли. Срок +', 'The tunnel was found. Term +') .. V.Code.span(add) .. '.')
    end
  end
  -- the weak and unprotected have a harder time
  if Pr.resp < 12 and dice(12) == 1 then p.health = max(8, p.health - 6); stress(6); V.log(L('Тюрьма','Prison'), L('Ночью отобрали одеяло и посылку.', 'At night they took your blanket and parcel.')) end
  if now() >= Pr.next and EduLaw.prisonDays > 2 and not Scene.q[1] then
    -- every story is told once before any of them is told again
    Pr.told = Pr.told or {}
    local left = {}; for i, q in ipairs(WEEKLY) do if not Pr.told[i] then left[#left + 1] = i end end
    if #left == 0 then Pr.told = {}; for i = 1, #WEEKLY do left[i] = i end end
    local i = left[dice(#left)]; local k = WEEKLY[i]
    if Scene.push(k, {}) then Pr.told[i] = 1; Pr.last = k; Pr.next = now() + 7 + dice(6) + fl(min(Pr.total, 9000) / 60) end
  end
end

local function draw()
  local p = V.person
  if not V.jailed() then V.screen = W.S(V.hero) and 'place' or 'map'; return end
  if Pr.e then V.screen = 'escape'; return end
  local d = EduLaw.prisonDays
  V.header(L('Тюрьма города ', 'Prison of ') .. W.title(W.city(V.hero)), V.Code.left() .. (Pr.terms > 1 and L(' · срок номер ',' · sentence number ') .. Pr.terms or ''))
  V.bar(70, L('Здоровье','Health'), p.health, 100)
  V.bar(102, L('Нервы','Stress'), p.stress or 0, 100)
  V.bar(134, L('Уважение','Respect'), Pr.resp, 100)
  V.bar(166, L('Охрана','Guards'), Pr.guard, 100)
  V.bold(16, 202, L('Чем заняты дни','How the days are spent'), 448, 19)
  for i, a in ipairs(ACTS) do
    local y = 230 + (i - 1) * 60
    local on = Pr.act == a[1]
    V.card(8, y, 464, 55, function() App.tx(function() Pr.act = a[1] end) end)
    if on then V.box(11, y + 3, 458, 49); V.box(12, y + 4, 456, 47) end
    V.bold(20, y + 5, (on and '● ' or '') .. T(a[2]) .. (a[1] == 'dig' and Pr.dig > 0 and ' · ' .. Pr.dig .. '%' or ''), 440, 19)
    V.text(20, y + 30, T(a[3]), 440, 16)
  end
  V.btn(8, 598, 110, 56, L('День','Day'), function() V.Week.advanceTurn(1) end)
  V.btn(126, 598, 110, 56, L('Неделя','Week'), function() V.Week.advanceTurn(min(7, d)) end)
  V.btn(244, 598, 110, 56, L('Месяц','Month'), function() V.Week.advanceTurn(min(30, d)) end)
  V.btn(362, 598, 110, 56, d < 365 and L('До конца','To the end') or L('Год','Year'), function() V.Week.advanceTurn(min(365, d)) end)
  if Pr.dig >= 100 then V.btn(8, 660, 149, 56, L('Бежать!','Escape!'), function() V.confirm(L('Бежать сегодня ночью?', 'Escape tonight?'), L('Если поймают, срок вырастет на десятую часть. Если уйдёте, вас будут искать в этой стране.', 'If caught, the term grows by a tenth. If you get away, this country will look for you.'), Pr.escape, L('Бежать','Escape')) end)
  else V.btn(8, 660, 149, 56, L('Досрочно','Parole'), function() local ok, m = Pr.parole(); if not ok then V.err = m end end) end
  V.btn(165, 660, 150, 56, L('Прошения','Petitions'), V.go('plea'))
  V.btn(323, 660, 149, 56, L('Меню','Menu'), V.go('menu'))
  V.text(16, 728, L('На воле дела идут без вас. Судимость закроет мэрию','Life goes on outside. A record closes the town hall'), 448, 17)
  V.text(16, 750, L('и службу на три года.','and public service for three years.'), 448, 17)
end

local function reset() Pr.from, Pr.e = nil, nil; Pr.act, Pr.resp, Pr.guard, Pr.dig, Pr.total, Pr.served, Pr.terms, Pr.asked, Pr.next, Pr.last = 'quiet', 15, 50, 0, 0, 0, 0, -99, 0, nil end
App.reg('prison', {
  reset = reset, day_step = day,
  extra = function() return { a = Pr.act, r = Pr.resp, g = Pr.guard, d = Pr.dig, t = Pr.total, s = Pr.served, n = Pr.terms, k = Pr.asked, x = Pr.next, l = Pr.last, f = Pr.from, e = Pr.e } end,
  setExtra = function(x) reset(); Pr.from, Pr.e = x.f, x.e; Pr.act, Pr.resp, Pr.guard, Pr.dig, Pr.total, Pr.served, Pr.terms, Pr.asked, Pr.next, Pr.last = x.a or 'quiet', x.r or 15, x.g or 50, x.d or 0, x.t or 0, x.s or 0, x.n or 0, x.k or -99, x.x or 0, x.l end,
  screens = { prison = draw },
})
