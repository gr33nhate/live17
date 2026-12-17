-- 61_friend.lua: a friend for life. Met young, grows old along with the hero, has a calling and luck of their own, helps out,
-- asks for help, takes offence, forgives, and one day is gone. A friend left alone for years stops being one
local V = App.V
local fl, min, max, round, clamp = App.math.fl, App.math.min, App.math.max, App.math.round, App.math.clamp
local L = V.L
local W, Law, Scene, Pol, Hero, Know = V.World, V.EduLaw, V.Scene, V.Politics, V.Hero, V.Know
local dice = Scene.dice
local function T(v) return L(v[1], v[2]) end
local function now() return V.elapsed or 0 end
-- e friend { n, f, by born, k calling, r 1..4 how far they got, cl closeness 0..100, c town, st nil|lost|dead, b day met, hist, used,
--   owe, od what the friend owes and when it is due, me, md the same of the hero, wed, did day of the last move }
local P = { next = 60 }; V.Pal = P
local NOBODY = { n = '?', f = false, by = 1900, k = 'sea', r = 1, cl = 0, b = 0, c = 1, hist = {}, used = {} }
local function S() return P.e or NOBODY end
local WAY = {
  doc = { {'санитар','orderly'}, {'фельдшер','medical assistant'}, {'врач','doctor'}, {'главный врач','head doctor'} },
  law = { {'переписчик бумаг','copying clerk'}, {'помощник адвоката','lawyer\'s assistant'}, {'адвокат','lawyer'}, {'знаменитый адвокат','famous lawyer'} },
  sea = { {'юнга','ship\'s hand'}, {'матрос','sailor'}, {'штурман','navigator'}, {'капитан','captain'} },
  stage = { {'суфлёр','prompter'}, {'актёр второго плана','small-part actor'}, {'актёр на афише','actor on the bill'}, {'звезда экрана','film star'} },
}
local KEYS = { 'doc', 'law', 'sea', 'stage' }
function P.title(e) e = e or S(); return T(WAY[e.k][e.r]) end
function P.age(e) return V.year - (e or S()).by end
function P.alive() return P.e and not P.e.st end
local function here() return W.S(V.hero) == S().c end
local function note(s) local h = S().hist; h[#h + 1] = { V.year, s }; if #h > 6 then table.remove(h, 1) end end
-- the closer two people are, the slower they grow closer still
local function near(n) local e = S(); e.cl = clamp(e.cl + (n > 0 and e.cl > 60 and max(1, round(n * (105 - e.cl) / 45)) or n), 0, 100); return n >= 8 and L(' Дружба крепче.', ' The friendship is stronger.') or n <= -8 and L(' Между вами холодок.', ' There is a chill between you.') or '' end
local function need(p, n) if p.cash < n then V.err = L('Не хватает денег: нужно ', 'Not enough money: ') .. V.dollars(n) .. '.'; return true end end
local function part(share, low, top) return max(low, min(round(V.person.cash * share), top or 20000)) end
local function try(i, base) return dice(100) <= clamp(base + ((V.person.stats or {})[i] or 5) * 6, 8, 93) end
local function calm(p, mood, stress) p.mood = clamp((p.mood or 60) + mood, 0, 100); p.stress = clamp((p.stress or 0) + (stress or 0), 0, 100) end
local function lend() local e = S(); return ({ 40, 120, 350, 900 })[e.r] end
P.lend = lend

function P.make(n, f, cl)
  local c = W.S(V.hero) or V.person.home
  P.e = { n = n, f = f and true or false, by = V.year - clamp(Hero.age(V.person) - 3 + dice(5), 16, 70), k = KEYS[dice(4)], r = 1, cl = cl, b = now(), c = c, hist = {}, used = {} }
  P.next = now() + 170 + dice(150); note(L('Познакомились', 'You met'))
  V.Past.add(L('Появился друг: ', 'A friend was made: ') .. n .. '.', true)
end
-- an answer: the label, what is said (or a function that says it, false = cannot), closeness, mood, stress
local function page(key, t, x, opts, must)
  local o = {}
  for i, q in ipairs(opts) do o[i] = { q[1], function(p, a)
    a.v = a.v or 20; local s = q[2]; if type(s) == 'function' then s = s(p, a) end
    if s == false then return false end
    if q[4] then calm(p, q[4], q[5]) end
    local tail = q[3] and near(q[3]) or ''
    return (type(s) == 'table' and Scene.say(s, a) or s) .. tail end } end
  Scene.add({ [key] = { must = must, t = t, x = x, o = o } })
end

-- ---------------------------------------------------------------- how it begins
local function met(cl, s) return function(_, a) P.make(a.n, a.f, cl); return Scene.say(s, a) .. ' ' .. L('Теперь у вас есть друг: «Дела», «Друг».', 'You have a friend now: Affairs, Friend.') end end
local function later(s) return function(_, a) P.next = now() + 200 + dice(200); return Scene.say(s, a) end end
page('pl_rain', {'Один навес на двоих','One awning for two'}, {'Ливень. Вы и ещё один человек бежите под один навес. Навес падает на обоих. {n} смеётся {первым|первой} и достаёт половину пирога, почти сухую.','A downpour. You and somebody else run under the same awning. It falls on both of you. {n} is the first to laugh and produces half a pie, almost dry.'}, {
  { {'Взять пирог и смеяться тоже','Take the pie and laugh too'}, met(45, {'Пирог был с рыбой и дождём. Вы проговорили до темноты, хотя дождь давно кончился.','It was a fish and rain pie. You talked until dark, though the rain had stopped long before.'}) },
  { {'Сперва починить навес','Mend the awning first'}, met(38, {'Чинили вдвоём. Навес упал ещё раз, уже на хозяина. Бежали тоже вдвоём.','You mended it together. It fell again, this time on the owner. You ran together too.'}) },
  { {'Поклониться и уйти под дождь','Bow and walk off into the rain'}, later({'{n} {доел|доела} пирог в одиночестве. Вы промокли, но с достоинством.','{n} finished the pie alone. You got soaked, but with dignity.'}) } })
page('pl_dog', {'Двое на заборе','Two on a fence'}, {'Одна и та же собака загнала вас на забор с двух сторон. Сидите третий час. {n} уже {рассказал|рассказала} всю свою жизнь и начинает вторую версию.','The same dog has driven you up a fence from both sides. It is the third hour. {n} has told you a whole life story and is starting on the second version.'}, {
  { {'Рассказать свою','Tell yours'}, met(44, {'Собака заслушалась и легла. Слезли под утро, друзьями. Собака проводила до угла.','The dog listened and lay down. You climbed down towards morning, as friends. The dog saw you to the corner.'}) },
  { {'Прыгнуть и схватить палку','Jump and go for a stick'}, met(50, {'Палка собаке понравилась, она принесла её обратно. {n} {хохотал|хохотала} так, что {упал|упала} с забора. Прямо в дружбу.','The dog liked the stick and brought it back. {n} laughed so hard that a fall from the fence followed. Straight into a friendship.'}) },
  { {'Молчать, пока собаке не надоест','Keep silent until the dog is bored'}, later({'Надоело всем троим. Разошлись, не попрощавшись.','All three of you got bored. You parted without a goodbye.'}) } })
page('pl_tick', {'Последний билет','The last ticket'}, {'В кассе цирка один билет, а рук к нему тянется две. {n} говорит, что {ждал|ждала} слона всю жизнь.','One ticket is left at the circus, and two hands reach for it. {n} says this elephant has been a lifelong dream.'}, {
  { {'Отдать билет','Give it up'}, met(48, {'После представления {n} {нашёл|нашла} вас у входа и {показал|показала} слона. Целиком, с трубой, посреди улицы.','After the show {n} found you at the gate and acted out the elephant. All of it, trunk included, in the middle of the street.'}) },
  { {'Пролезть под шатром вдвоём','Crawl under the tent together'}, met(52, {'Вылезли прямо на арену. Публика хлопала больше, чем слону. Вывели за уши, обоих сразу.','You came out right in the ring. The public clapped louder than for the elephant. You were led out by the ears, both at once.'}) },
  { {'Бросить монету и выиграть','Toss a coin and win'}, later({'Слон был так себе. Всё время казалось, что на него надо было смотреть вдвоём.','The elephant was nothing much. You kept feeling it should have been watched by two.'}) } })

-- ---------------------------------------------------------------- the friend asks
page('pl_money', {'Неловкий разговор','An awkward talk'}, {'{n} говорит о погоде двадцать минут, потом о ценах на гвозди. Потом просит {m}. Отдаст, как только всё наладится.','{n} talks about the weather for twenty minutes, then about the price of nails. Then asks for {m}. It will come back as soon as things look up.'}, {
  { {'Дать и не спрашивать','Give it and ask nothing'}, function(p, a) if need(p, a.v) then return false end; local e = S(); p.cash = p.cash - a.v; e.owe, e.od = (e.owe or 0) + a.v, now() + 250 + dice(400); return {'{n} {пересчитал|пересчитала} деньги, потом ваши пальцы, потом {обнял|обняла}. Про гвозди было правдой.','{n} counted the money, then your fingers, then hugged you. The part about the nails was true.'} end, 12 },
  { {'Дать половину, насовсем','Give half, for good'}, function(p, a) local n = max(1, round(a.v / 2)); if need(p, n) then return false end; p.cash = p.cash - n; return {'«Не в долг?» {n} долго {крутил|крутила} шапку. Иногда подарок взять труднее.','"Not a loan?" {n} turned the hat round and round. Sometimes a gift is harder to take.'} end, 7 },
  { {'Сказать, что сами без гроша','Say you are broke yourself'}, function(p) return p.cash < 30 and {'{n} {посмотрел|посмотрела} на ваши ботинки, {поверил|поверила} и {оставил|оставила} вам бутерброд.','{n} looked at your shoes, believed you and left you a sandwich.'} or {'{n} {кивнул|кивнула} и {посмотрел|посмотрела} на ваши новые часы. Часы громко тикали.','{n} nodded and looked at your new watch. It ticked loudly.'} end, -9 } })
page('pl_home', {'На одну неделю','Just for a week'}, {'{n} стоит на пороге с чемоданом, фикусом и котом. «На неделю. Кот на две».','{n} is on the doorstep with a suitcase, a rubber plant and a cat. "A week. The cat, two."'}, {
  { {'Пустить всех троих','Let all three in'}, {'Прошло два месяца. Вы говорите с фикусом, кот спит в вашей шляпе, {n} варит лучший суп в жизни. Уезжали со слезами, кот тоже.','Two months went by. You talk to the plant, the cat sleeps in your hat, and {n} makes the best soup of your life. There were tears at parting; the cat wept too.'}, 14, 8, 6 },
  { {'Пустить, но с расписанием','Let them in, with a timetable'}, {'Ванна по чётным, пение по нечётным. Кот расписания не признал. Неделя вышла ровно в неделю.','Baths on even days, singing on odd ones. The cat did not accept the timetable. The week took exactly a week.'}, 4, 2, 0 },
  { {'Взять только фикус','Take the plant only'}, {'Фикус растёт. {n} иногда приходит его навестить, с вами здоровается вторым делом.','The plant is growing. {n} comes to see it now and then, and greets you second.'}, -8, -2, 0 } })
page('pl_alibi', {'«Весь вечер у тебя»','"At your place all evening"'}, {'{n} шёпотом просит сказать полиции, что весь вечер {сидел|сидела} у вас. «Ничего страшного. Просто лошадь. Она сама зашла на второй этаж».','{n} asks in a whisper to tell the police the whole evening was spent at your place. "Nothing terrible. Just a horse. It walked up to the first floor by itself."'}, {
  { {'Подтвердить, с подробностями','Confirm it, with details'}, function(p) if try(4, 32) then return {'Вы рассказали, что играли в лото. Следователь спросил, кто выиграл. Вы оба сказали: «Лошадь». Он записал.','You said you had played bingo. The detective asked who won. You both said: "The horse." He wrote it down.'} end; Law.openCase(W.S(V.hero) or S().c, L('Ложные показания', 'False evidence'), part(0.02, 20, 3000), 8, 14); return {'Вы сказали «лото», {n} {сказал|сказала} «шахматы». Теперь у вас обоих повестки, на соседние часы.','You said "bingo", {n} said "chess". Now you both have summonses, one hour apart.'} end, 16 },
  { {'Уговорить сознаться вместе','Talk them into confessing together'}, function(p) calm(p, 4, -4); return {'Лошадь вернули, дверь починили. Хозяин лошади смеялся громче всех и прислал вам обоим подкову.','The horse went back, the door was mended. Its owner laughed loudest and sent you both a horseshoe.'} end, 5 },
  { {'Отказаться','Refuse'}, {'{n} {получил|получила} две недели и {выучил|выучила} там три песни. Ни одну вам не {спел|спела}.','{n} got two weeks and learned three songs there. None of them was sung to you.'}, -15 } })
page('pl_wed', {'Кольца у вас','You hold the rings'}, {'{n} {женится|выходит замуж}. Вы свидетель, кольца у вас. То есть были у вас. Священник уже кашляет.','{n} is getting married. You are the witness and you have the rings. That is, you had them. The priest is already coughing.'}, {
  { {'Снять два кольца с карниза','Take two rings off the curtain rail'}, {'Кольца велики, зато их видно с заднего ряда. Штора упала на тёщу в нужный момент. Носят до сих пор, на цепочках.','The rings were large, but could be seen from the back row. The curtain came down on the mother-in-law at the right moment. They still wear them, on chains.'}, 12, 10, -4 },
  { {'Тянуть время речью','Play for time with a speech'}, function(p) if try(5, 30) then return {'Вы говорили сорок минут. Плакали все, даже официанты. Кольца нашлись в торте, но их уже никто не ждал.','You spoke for forty minutes. Everybody wept, even the waiters. The rings turned up in the cake, but nobody was waiting for them any more.'} end; near(-6); return {'Вы говорили сорок минут и назвали не то имя. Дважды. Одно и то же.','You spoke for forty minutes and got the name wrong. Twice. The same one.'} end, 9, 4, 4 },
  { {'Честно сказать, что потеряли','Say honestly that they are lost'}, {'Искали всей свадьбой, нашли трёх пропавших в прошлом году ложек и одного дядю. Кольца купили новые.','The whole wedding searched. They found three spoons missing since last year, and an uncle. New rings were bought.'}, 2, 0, 6 } })
page('pl_show', {'Важный день','A big day'}, {'У {g} сегодня главный день в карьере. На лацкане пятно, руки дрожат. «Только не уходи. Сядь там, где я тебя увижу».','Today decides everything in the career of {n}. There is a stain on the lapel, and the hands shake. "Just do not leave. Sit where I can see you."'}, {
  { {'Сидеть и кивать','Sit there and nod'}, function(p, a) local e = S(); if try(5, 35) then if e.r < 4 then e.r = e.r + 1 end; a.m = P.title(e); return {'Вы кивали три часа. Шея не гнётся неделю, зато {n} теперь {m}.','You nodded for three hours. Your neck will not bend for a week, but {n} made it: {m} now.'} end; return {'Вы кивнули не вовремя, и {n} {решил|решила}, что пора уходить. Бывает. Ужинали молча, потом смеялись.','You nodded at the wrong moment and {n} took it as a sign to leave. It happens. Dinner was silent, and then it was funny.'} end, 10, 4, 0 },
  { {'Отдать свой пиджак','Give away your jacket'}, function(p, a) local e = S(); if dice(100) <= 60 and e.r < 4 then e.r = e.r + 1; a.m = P.title(e); return {'Пиджак оказался счастливым. {n} теперь {m}, пиджак обратно не просите.','The jacket proved lucky. {n} is now {m}; do not ask for the jacket back.'} end; return {'В кармане лежал ваш список покупок. {n} {зачитал|зачитала} его вслух, с выражением. Не помогло, но хлопали.','Your shopping list was in the pocket. {n} read it aloud, with feeling. It did not help, but there was applause.'} end, 8, 2, 0 },
  { {'Сослаться на дела','Plead business'}, {'Вам рассказали потом. Коротко.','You were told about it later. Briefly.'}, -11 } })
page('pl_drink', {'Третий день подряд','The third day running'}, {'{n} пьёт третий день и говорит со шкафом. Шкаф, по {его|её} словам, хотя бы не перебивает.','{n} has been drinking for three days and talks to the wardrobe. The wardrobe, they say, at least does not interrupt.'}, {
  { {'Сесть рядом со шкафом','Sit down beside the wardrobe'}, function(p) p.energy = max(5, p.energy - 20); return {'К утру шкаф молчал, а {n} {говорил|говорила} вам. Бутылку вылили в фикус. Фикус пережил всех.','By morning the wardrobe was silent and {n} was talking to you. The bottle went into the plant. The plant outlived everybody.'} end, 15, -3, 6 },
  { {'Вылить всё и спрятать ботинки','Pour it all out and hide the shoes'}, function() if dice(100) <= 60 then return {'{n} {кричал|кричала} два часа и {уснул|уснула}. Утром {сказал|сказала} спасибо. Ботинки не нашли до сих пор.','{n} shouted for two hours and fell asleep. In the morning there was a thank-you. The shoes are still missing.'} end; near(-9); local e = S(); e.r = max(1, e.r - 1); return {'{n} {ушёл|ушла} в ваших. Работу {потерял|потеряла} в тот же день, в ваших ботинках.','{n} left in yours. The job was lost the same day, in your shoes.'} end, 7, 0, 5 },
  { {'Это чужая жизнь','It is somebody else\'s life'}, function() local e = S(); e.r = max(1, e.r - 1); return {'Шкаф справился без вас, но хуже. {n} начинает с начала.','The wardrobe managed without you, though not so well. {n} has to start again.'} end, -12 } })
page('pl_love', {'Надо сказать','It has to be said'}, {'{n} не смотрит в глаза. «Я {влюблён|влюблена}. Давно. Ты знаешь, в кого: вы живёте вместе. Я ничего не {сделал|сделала}. Мне только надо было сказать».','{n} does not look you in the eye. "I am in love. Have been for years. You know with whom: you live together. I have done nothing. I only had to say it."'}, {
  { {'Налить чаю и помолчать','Pour some tea and say nothing'}, {'Молчали долго и правильно. {n} {уехал|уехала} на месяц и {вернулся|вернулась} с новой шляпой. Больше об этом не говорили.','It was a long silence and the right one. {n} went away for a month and came back with a new hat. It was never mentioned again.'}, 14, -6, 8 },
  { {'Рассказать дома','Tell them at home'}, function() local f = V.Family and V.Family.p; if f then f.love = clamp(f.love + 6, 0, 100) end; return {'Дома рассмеялись, потом задумались, потом обняли вас. Чашку {g} убрали в дальний шкаф.','At home there was a laugh, then a pause, then a hug for you. The cup of {n} was moved to the far cupboard.'} end, -8, 4, 2 },
  { {'Выставить за дверь','Show them the door'}, {'Дверь хлопнула. Через час под ней нашли шарф, который вы давали в прошлую зиму, выстиранный.','The door slammed. An hour later you found under it the scarf you had lent last winter, washed.'}, -35, -10, 10 } })
page('pl_blood', {'Нужна кровь','Blood is needed'}, {'{n} в больнице, под простынёй, {бледный|бледная} как простыня. Врач спрашивает, какая у вас группа крови, и уже держит иглу.','{n} lies in hospital under a sheet, as pale as the sheet. The doctor asks your blood group and is already holding the needle.'}, {
  { {'Закатать рукав','Roll up your sleeve'}, function(p) p.health = max(10, p.health - 8); p.energy = max(5, p.energy - 25); return {'Отдали столько, что вам самим дали печенье. {n} теперь не переносит кошек, как и вы. Говорят, совпадение.','You gave so much that they gave you a biscuit. Now {n} cannot stand cats, just like you. They call it a coincidence.'} end, 20, 6, 0 },
  { {'Оплатить лучшего врача · {m}','Pay for the best doctor · {m}'}, function(p, a) if need(p, a.v) then return false end; p.cash = p.cash - a.v; return {'Приехало светило. Посмотрело, сказало «хм» и вылечило. «Хм» стоил отдельно.','A luminary arrived. The luminary looked, said "hm" and cured it. The "hm" was charged separately.'} end, 13 },
  { {'Вы боитесь иголок','You are afraid of needles'}, function() local e = S(); if dice(100) <= 12 then P.gone(); return {'Крови не хватило. Вы сидели в коридоре и держали {его|её} шапку.','There was not enough blood. You sat in the corridor holding the hat.'} end; e.r = max(1, e.r - 1); return {'Кровь дал сторож. {n} теперь зовёт его братом.','The watchman gave his blood. {n} calls him a brother now.'} end, -14, -6, 6 } })
page('pl_bet', {'Верное дело','A sure thing'}, {'{n} {нашёл|нашла} верное дело: плавучий ресторан для рыбаков. Рыбаки едят, не выходя из лодок. Нужно {m}, прибыль пополам.','{n} has found a sure thing: a floating restaurant for fishermen. They eat without leaving their boats. It takes {m}, profits in half.'}, {
  { {'Войти в долю','Take a share'}, function(p, a) if need(p, a.v) then return false end; p.cash = p.cash - a.v; local r = dice(100); if r <= 30 then p.cash = p.cash + round(a.v * 3); return Scene.say({'Рыбаки приплыли из трёх стран. Продали всё богатому чудаку, ваша доля ','Fishermen came from three countries. It was sold to a rich eccentric; your share: '}, a) .. V.dollars(round(a.v * 3)) .. '.' elseif r <= 55 then p.cash = p.cash + a.v; return {'Вышли в ноль. Зато теперь у вас пожизненный столик на воде.','You broke even. But you have a table on the water for life.'} end; return {'Ресторан утонул в день открытия, медленно, с музыкой. Рыбаки говорят, клёв там теперь отличный.','The restaurant sank on its opening day, slowly, with music. The fishermen say the fishing there is excellent now.'} end, 8, 2, 0 },
  { {'Отговорить','Talk them out of it'}, function() if try(4, 30) then return {'Вы спросили, чем рыбаки будут платить. {n} {подумал|подумала} и {сказал|сказала}: «Рыбой». И сами всё поняли.','You asked what the fishermen would pay with. {n} thought and said: "Fish." And then understood everything.'} end; near(-9); return {'{n} {построил|построила} без вас. Прогорело, но виноваты теперь вы: «Надо было верить».','{n} built it without you. It failed, and now it is your fault: "You should have believed."'} end, 4 },
  { {'Посмеяться','Laugh at it'}, {'Смеялись долго. Одни.','You laughed for a long time. Alone.'}, -12 } })
page('pl_god', {'Крёстный слон','The godparent\'s elephant'}, {'{n} {принёс|принесла} вашему ребёнку подарок: барабан, трубу и живого гуся. «Чтобы в доме была жизнь».','{n} brought your child a present: a drum, a trumpet and a live goose. "So that there is some life in the house."'}, {
  { {'Оставить всё','Keep it all'}, function(p) local k = V.Family and V.Family.kids[1]; if k then k.bond = clamp((k.bond or 50) + 8, 0, 100) end; return {'Соседи съехали. Гусь научился барабанить. Ребёнок считает {v} лучшим человеком на земле.','The neighbours moved out. The goose learned to drum. The child thinks {n} the best person on earth.'} end, 11, 10, 6 },
  { {'Оставить гуся','Keep the goose'}, {'Гусь охраняет дом и щиплет кредиторов. Полезнее трубы.','The goose guards the house and nips the creditors. More useful than a trumpet.'}, 6, 5, 0 },
  { {'Вернуть с намёком','Return it with a hint'}, {'Теперь всё это живёт у {g}. По ночам барабан слышно и отсюда.','Now it all lives at the place of {n}. At night you can hear the drum even from here.'}, -8, 0, -2 } })
page('pl_fish', {'Рыбалка','Fishing'}, {'{n} зовёт на рыбалку. Удочка одна, червей двести, бутербродов восемь. Рыбы, говорят, там нет с прошлого века.','{n} invites you fishing. There is one rod, two hundred worms and eight sandwiches. They say there have been no fish there since last century.'}, {
  { {'Ехать и молчать над водой','Go and be silent by the water'}, {'Рыбы не было. За весь день сказали шесть слов, и все нужные. Черви разошлись по домам.','There were no fish. In the whole day you said six words, all of them necessary. The worms went home.'}, 9, 12, -18 },
  { {'Ехать и петь','Go and sing'}, function(p) if dice(3) == 1 then p.rations = (p.rations or 0) + 4; return {'На пение всплыл сом и смотрел с укором. Его угостили бутербродом, он остался на ужин. Еды на несколько дней.','A catfish came up at the singing and gave you a reproachful look. It was offered a sandwich and stayed for dinner. Food for several days.'} end; return {'Лодочник попросил петь дальше: комары улетели. Вторая строчка так и не вспомнилась.','The boatman asked you to go on: the mosquitoes had left. The second line never came back to you.'} end, 8, 12, -12 },
  { {'В другой раз','Some other time'}, {'Другой раз назначили на весну. Весной назначили на осень.','Another time was set for spring. In spring it was set for autumn.'}, -5 } })
page('pl_word', {'Неприятная правда','An unpleasant truth'}, {'{n} кладёт вилку. «Ты <изменился|изменилась>. Раньше ты <смеялся|смеялась> с нами, теперь над нами. Кто ещё тебе это скажет».','{n} puts down the fork. "You have changed. You used to laugh with us, now you laugh at us. I am the only one who will tell you."'}, {
  { {'Дослушать до конца','Hear it out'}, function(p) if V.Odds then V.Odds.xp(6) end; return {'Слушать было трудно. Потом стало легко, как после бани. Доели холодное, оно было вкусным.','It was hard to listen to. Then it became easy, as after a bath. You finished the food cold, and it was good.'} end, 12, -4, -8 },
  { {'Припомнить в ответ своё','Bring up something in return'}, {'Припомнили навес, собаку и тот суп. К полуночи ссорились уже о том, кто начал дружить первым.','You brought up the early days, and that soup. By midnight you were quarrelling about who had started the friendship.'}, 1, 0, 4 },
  { {'Встать и уйти','Get up and leave'}, {'Вы ушли красиво, но в чужом пальто. Менялись молча, через швейцара.','You made a fine exit, but in the wrong coat. They were exchanged in silence, through the doorman.'}, -16, -5, 6 } })

-- ---------------------------------------------------------------- the friend comes to help
page('pl_jail', {'Пирог с секретом','A pie with a secret'}, {'Свидание. {n} {принёс|принесла} пирог и всё время подмигивает. Охранник режет пирог. Внутри напильник, под ним записка: «Это напильник».','Visiting hour. {n} has brought a pie and keeps winking. The guard cuts the pie. Inside is a file, and under it a note: "This is a file."'}, {
  { {'Сказать, что это начинка','Say it is the filling'}, function(p) p.satiety = min(100, (p.satiety or 60) + 25); if try(5, 25) and (Law.prisonDays or 0) > 3 then Law.prisonDays = max(2, round(Law.prisonDays * 0.9)); return {'Охранник смеялся до слёз и показал записку начальнику. Вам сбавили срок за развлечение тюрьмы.','The guard laughed till he cried and showed the note to the governor. Your term was cut for entertaining the prison.'} end; return {'Напильник забрали, пирог оставили. Он был с капустой и немного с железом.','They took the file and left the pie. It was cabbage, with a little iron.'} end, 10, 18, -15 },
  { {'Просить передать письмо домой','Ask them to take a letter home'}, function() local f = V.Family and V.Family.p; if f then f.love = clamp(f.love + 8, 0, 100) end; return {'{n} {отнёс|отнесла} письмо и {добавил|добавила} от себя две страницы о том, как вы похудели.','{n} delivered the letter and added two pages on how thin you have become.'} end, 8, 10, -12 },
  { {'Не выйти: стыдно','Not come out: it is shameful'}, {'{n} {просидел|просидела} всё свидание один на один с пустым стулом. И {пришёл|пришла} через неделю опять.','{n} spent the whole visit facing an empty chair. And came again a week later.'}, 2, -6, 6 } }, true)
page('pl_poor', {'Конверт под дверью','An envelope under the door'}, {'Под дверью конверт, в нём {m} и записка печатными буквами: «Деньги нашлись. Неизвестный». Почерк {g} вы узнаете и с завязанными глазами.','Under the door is an envelope with {m} and a note in capitals: "FOUND THIS MONEY. A STRANGER." You would know the hand of {n} blindfolded.'}, {
  { {'Взять и ничего не говорить','Take it and say nothing'}, function(p, a) p.cash = p.cash + a.v; return {'При встрече вы оба очень громко говорили о погоде.','When you met, you both talked very loudly about the weather.'} end, 5, 10, -12 },
  { {'Взять и записать в долг','Take it and write it down as a debt'}, function(p, a) local e = S(); p.cash = p.cash + a.v; e.me, e.md = (e.me or 0) + a.v, now() + 540; return {'Вы записали сумму на стене. {n} {сказал|сказала}, что неизвестные в долг не дают, но {запомнил|запомнила}.','You wrote the sum on the wall. {n} said strangers do not lend, but remembered it.'} end, 10, 8, -10 },
  { {'Вернуть конверт под их дверь','Put it back under their door'}, {'Конверт ходил туда и обратно четыре раза. Потом его украл кто-то третий.','The envelope went to and fro four times. Then a third party stole it.'}, 3, 2, 4 } })
page('pl_ill', {'Бульон','Broth'}, {'Вы болеете. {n} {вошёл|вошла} без стука, с кастрюлей, градусником и книгой «Как правильно падать с лошади». Другой книги не нашлось.','You are ill. {n} came in without knocking, with a pot, a thermometer and a book called How to Fall Off a Horse Properly. There was no other book.'}, {
  { {'Пить бульон и слушать','Drink the broth and listen'}, function(p) p.health = min(100, p.health + (S().k == 'doc' and 22 or 12)); return {'К третьей главе спал жар. Падать с лошади вы теперь умеете безупречно.','By chapter three the fever was gone. You now know how to fall off a horse perfectly.'} end, 8, 10, -10 },
  { {'Прогнать, чтобы не {заразился|заразилась}','Send them away, for fear of catching it'}, function(p) p.health = min(100, p.health + 5); return {'Читали через дверь, громко. Весь дом теперь умеет падать с лошади.','The reading went on through the door, loudly. The whole house now knows how to fall off a horse.'} end, 5, 6, -4 },
  { {'Встать и пойти гулять вместе','Get up and go for a walk together'}, function(p) if dice(100) <= 45 then p.health = min(100, p.health + 14); return {'Воздух помог. Или бульон, который вы пили на ходу.','The air helped. Or the broth, which you drank on the way.'} end; p.health = max(8, p.health - 8); return {'Вернулись на руках, уже без кастрюли.','You were carried back, without the pot.'} end, 6, 6, 0 } })
page('pl_foe', {'Друг и враг','A friend and an enemy'}, {'Вас ждали в переулке от имени вашего врага. Но раньше вас туда {успел|успела} {n}, с зонтом наперевес.','Somebody was waiting for you in the alley on behalf of your enemy. But first to arrive was {n}, umbrella at the ready.'}, {
  { {'Встать рядом','Stand side by side'}, function(p) local f = V.Foe.e; if try(3, 35) then if f then f.h = max(0, f.h - 8); f.r = max(1, f.r - 1) end; return {'Двое и зонт. Переулок освободили быстро. Зонт похоронили с почестями.','Two people and an umbrella. The alley emptied fast. The umbrella was buried with honours.'} end; p.health = max(10, p.health - 10); return {'Вам досталось обоим. Синяки сравнивали до утра, у {g} лучше.','You both took a beating. You compared bruises until morning; {n} had the better ones.'} end, 13, 4, 6 },
  { {'Попросить сходить и поговорить с врагом','Ask them to go and talk to the enemy'}, function() local f = V.Foe.e; if f then f.h = max(0, f.h - 15) end; return {'Говорили час. {n} {вернулся|вернулась} с пирогом. От кого пирог, выяснять не стали. Вражда остыла.','They talked for an hour. {n} came back with a pie. You did not ask whose. The feud has cooled.'} end, 4, 2, -6 },
  { {'Убежать обоим','Both run'}, {'Бежали через три двора и одну свадьбу. На свадьбе остались.','You ran through three yards and a wedding. At the wedding you stayed.'}, 9, 8, 0 } })
page('pl_repay', {'Долг','The debt'}, {'{n} {пришёл|пришла} с тортом и кладёт на стол {m}. «Всё до цента. И торт за ожидание».','{n} has come with a cake and puts {m} on the table. "Every cent. And a cake for the wait."'}, {
  { {'Взять и съесть торт вместе','Take it and share the cake'}, function(p, a) p.cash = p.cash + a.v; return {'Торт был хуже долга, но ели до конца.','The cake was worse than the debt, but you finished it.'} end, 6, 6, -4 },
  { {'Взять половину','Take half'}, function(p, a) p.cash = p.cash + round(a.v / 2); return {'Вторую половину {n} {спрятал|спрятала} вам в карман. Вы её назад. Так гуляли до вечера.','{n} hid the other half in your pocket. You put it back. It went on like this until evening.'} end, 10, 6, 0 },
  { {'Сказать, что ничего не помните','Say you remember nothing'}, {'«Какой долг?» {n} {заплакал|заплакала} и {доел|доела} торт. Есть вещи дороже.','"What debt?" {n} wept and finished the cake. Some things cost more.'}, 18, 10, -6 } })
page('pl_late', {'Долг не несут','The debt is not coming'}, {'{n} третью неделю переходит на другую сторону улицы. Вы давали в долг {m}. На той стороне улицы как раз новая шляпная лавка.','For three weeks {n} has been crossing to the other side of the street. You lent {m}. On that side there happens to be a new hat shop.'}, {
  { {'Перейти улицу и обнять','Cross the street and hug them'}, {'{«Я всё потерял»|«Я всё потеряла»}. Про деньги больше не говорили. Шляпа, оказалось, была вам, на день рождения.','"I lost it all." Money was not mentioned again. The hat turned out to be for you, for your birthday.'}, 16, 4, -4 },
  { {'Потребовать деньги','Demand the money'}, function(p, a) local n = round(a.v * (dice(100) <= 55 and 0.7 or 0.2)); p.cash = p.cash + n; return Scene.say({'{n} {принёс|принесла} всё, что было: ','{n} brought everything there was: '}, a) .. V.dollars(n) .. L('. Считали оба, никто не садился.', '. You both counted it, and nobody sat down.') end, -18 },
  { {'Тоже ходить по другой стороне','Use the other side too'}, {'Теперь вы ходите по одной стороне, но не здороваетесь.','Now you walk on the same side but do not say hello.'}, -12, -3, 3 } })
page('pl_mine', {'Тетрадь в клетку','A squared notebook'}, {'{n} молчит и смотрит в тетрадь в клетку. Там ваше имя и {m}. «Я не прошу. Просто у меня тут клетки кончились».','{n} says nothing and looks into a squared notebook. Your name is there, and {m}. "I am not asking. I have just run out of squares."'}, {
  { {'Отдать всё','Pay it all'}, function(p, a) local e = S(); if need(p, a.v) then return false end; p.cash = p.cash - a.v; e.me, e.md = nil, nil; return {'Страницу вырвали и сделали из неё кораблик. Он даже поплыл.','The page was torn out and made into a paper boat. It even floated.'} end, 9, 4, -6 },
  { {'Просить ещё год','Ask for another year'}, function() S().md = now() + 365; return {'{n} {перевернул|перевернула} страницу. Клеток там оказалось много.','{n} turned the page. There turned out to be plenty of squares.'} end, -6 },
  { {'Сказать, что уже отдавали','Say you have already paid'}, function() local e = S(); e.me, e.md = nil, nil; return {'{n} {закрыл|закрыла} тетрадь. {«Значит, я ошибся»|«Значит, я ошиблась»}. Вы оба знаете, что нет.','{n} closed the notebook. "Then I am mistaken." You both know it is not so.'} end, -26, -4, 4 } })

-- ---------------------------------------------------------------- quarrel, reunion, old age, the end
page('pl_far', {'Открытка','A postcard'}, {'Пришла открытка: на картинке верблюд, на обороте три слова: «Ты ещё <живой|живая>?» Подпись {g} почти стёрлась. Вы не виделись очень давно.','A postcard has come: a camel on the front, three words on the back: "Still alive there?" The signature, {n}, is almost rubbed off. You have not met for a very long time.'}, {
  { {'Ответить сегодня же','Answer today'}, function() local e = S(); e.st = nil; e.cl = 40; e.did = nil; P.next = now() + 120; return {'Вы написали девять страниц и нарисовали верблюда. Верблюд вышел похожим на {v}. Дружба вернулась.','You wrote nine pages and drew a camel. It came out looking like {n}. The friendship is back.'} end, 6, 14, -10 },
  { {'Купить билет и приехать · {m}','Buy a ticket and go · {m}'}, function(p, a) local e = S(); if need(p, a.v) then return false end; p.cash = p.cash - a.v; e.st = nil; e.cl = 58; e.c = W.S(V.hero) or e.c; P.next = now() + 120; return {'Дверь открыли сразу, будто за ней стояли эти годы. {n} {поехал|поехала} обратно с вами: «Хватит уже писать».','The door opened at once, as if somebody had stood behind it all these years. {n} came back with you: "Enough writing."'} end, 8, 18, -14 },
  { {'Поставить верблюда на полку','Put the camel on the shelf'}, function() P.next = now() + 2000; return {'Верблюд стоит. Иногда кажется, что он ждёт.','The camel stands there. Sometimes it seems to be waiting.'} end, 0, -6, 2 } })
page('pl_bench', {'Скамейка','The bench'}, {'Вы и {n} сидите на скамейке. Мимо идут молодые и очень торопятся. «Как думаешь, мы правильно жили?»','You and {n} sit on a bench. Young people hurry past. "Do you think we lived the right way?"'}, {
  { {'«Нет. Но весело»','"No. But it was fun"'}, {'Смеялись так, что на вас оглянулась собака. Та самая порода.','You laughed so hard that a dog looked round. That very breed.'}, 8, 18, -20 },
  { {'Вспомнить, за что стыдно','Recall what you are ashamed of'}, {'Список вышел длинный. Половину вы простили друг другу, вторую половину никто не помнил.','The list was long. You forgave each other half of it, and nobody remembered the other half.'}, 10, 8, -25 },
  { {'Молча кормить голубей','Feed the pigeons in silence'}, {'Один голубь хромает, зовут Министр. Он приходит к вам обоим.','One pigeon limps; its name is Minister. It comes to see you both.'}, 6, 12, -18 } })
page('pl_last', {'Палата у окна','The room by the window'}, {'{n} лежит у окна, стали видны все косточки на руках. «Врачи врут плохо, ты врёшь лучше. Расскажи что-нибудь».','{n} lies by the window; every bone in the hands shows. "The doctors lie badly. You do it better. Tell me something."'}, {
  { {'Рассказать, как вы познакомились','Tell how you two met'}, function(p) P.gone(); if V.Odds then V.Odds.xp(12) end; return {'Вы рассказывали до рассвета и, конечно, приврали. {n} {поправил|поправила} вас дважды. Потом перестали поправлять.','You told it until dawn, and of course you embroidered. {n} corrected you twice. Then the corrections stopped.'} end, 10, -12, 6 },
  { {'Похитить друга из больницы на один день','Steal them from the hospital for a day'}, function(p) P.gone(); p.energy = max(5, p.energy - 30); return {'Река, удочка, восемь бутербродов. Рыбы не было. Вернулись вечером, и сестра не ругала. Ночью {n} {умер|умерла}, с песком в ботинках.','A river, one rod, eight sandwiches. There were no fish. You came back in the evening and the nurse did not scold. {n} died that night, with sand in the shoes.'} end, 14, -8, 0 },
  { {'Не поехать: не знаете, что сказать','Not go: you do not know what to say'}, function() P.gone(); return {'Вам передали конверт. В нём был верблюд на открытке и надпись: «Ничего. Мне бы тоже было нечего сказать».','You were handed an envelope with a camel on a postcard in it, and the words: "Never mind. I would not have known either."'} end, -10, -22, 20 } }, true)
page('pl_dead', {'Телеграмма','A telegram'}, {'{n}. Ночью, во сне. На похоронах просят сказать слово, и все смотрят на вас.','{n}. At night, asleep. At the funeral they ask somebody to say a few words, and everybody looks at you.'}, {
  { {'Сказать правду, смешную','Tell the truth, the funny one'}, {'Вы рассказали про лошадь на втором этаже. Сначала засмеялся один сосед, потом все. {n} {был бы доволен|была бы довольна}.','You told them about the horse on the first floor. First a neighbour laughed, then everybody. {n} would have been pleased.'}, 0, -10, -5 },
  { {'Молча положить шапку','Lay down the hat in silence'}, {'Ту самую. Никто не спросил, а вы бы и не объяснили.','That very hat. Nobody asked, and you could not have explained.'}, 0, -14, 4 },
  { {'Забрать кота','Take the cat home'}, function(p) p.stress = max(0, (p.stress or 0) - 10); return {'Кот очень старый и спит в вашей шляпе. По вечерам вы рассказываете ему, как прошёл день.','The cat is very old and sleeps in your hat. In the evenings you tell it about the day.'} end, 0, -6, 0 } }, true)
page('pl_son', {'Друг родителя','Your parent\'s friend'}, {'{n}, {седой|седая}, с тростью, долго смотрит на вас. «{m}, один в один. Мне велели отдать тебе это, когда станет трудно. Ждать я не умею».','{n}, grey and leaning on a stick, looks at you for a long time. "{m}, to the life. I was told to give you this when things got hard. I am no good at waiting."'}, {
  { {'Открыть конверт','Open the envelope'}, function(p, a) p.cash = p.cash + (a.v or 50); return Scene.say({'Внутри ','Inside: '}, a) .. V.dollars(a.v or 50) .. L(' и записка о том, как правильно падать с лошади.', ' and a note on how to fall off a horse properly.') end, nil, 10, -8 },
  { {'Попросить рассказать о родителе','Ask for stories about your parent'}, function(p) if V.Odds then V.Odds.xp(15) end; return {'Рассказывали до ночи. Половина историй была про забор и полицию. Дома об этом молчали.','It went on until night. Half the stories had a fence and the police in them. At home nobody had ever mentioned it.'} end, nil, 16, -14 },
  { {'Позвать жить рядом','Ask them to stay near'}, function(_, a) Know.addContact(a.n, L('друг вашего родителя', 'your parent\'s friend'), W.S(V.hero) or 1, 60); return {'{n} {поселился|поселилась} через улицу и теперь учит вас жить. С ошибками, но от души.','{n} settled across the street and now teaches you how to live. With mistakes, but from the heart.'} end, nil, 10, -6 } })

-- ---------------------------------------------------------------- time
local function push(k, v) local e = S(); return Scene.push(k, { n = e.n, f = e.f, c = e.c, v = v, m = v and V.dollars(v) or nil }) end
function P.gone()
  local e = P.e; if not e or e.st == 'dead' then return end
  e.st, e.end_ = 'dead', V.year; P.next = now() + 1100 + dice(700); note(L('Прощание', 'Farewell'))
  V.Past.add(L('Умер лучший друг: ', 'The best friend has died: ') .. e.n .. '.', true)
end
function P.options() -- what may come next; every page at most twice in a life
  local e, p, can = S(), V.person, {}
  local age = Hero.age(p)
  local function add(k, n, top) if k ~= e.last and (e.used[k] or 0) < (top or 2) then for _ = 1, n do can[#can + 1] = k end end end
  add('pl_fish', 2, 3); add('pl_home', 1, 1); add('pl_drink', e.r >= 2 and 2 or 1); add('pl_blood', 1, 1); add('pl_alibi', age < 50 and 2 or 1, 1)
  if not e.owe then add('pl_money', 3) end
  if e.r < 4 then add('pl_show', 3) end
  if not e.wed and age >= 22 and age < 50 then add('pl_wed', 3, 1) end
  if p.cash >= 60 then add('pl_bet', 2, 1) end
  if p.cash >= 2000 or age >= 35 then add('pl_word', 1, 3) end
  local fam = V.Family
  if fam and fam.p and fam.p.st >= 2 and now() - e.b > 1400 then add('pl_love', 1, 1) end
  if fam and fam.kids[1] and fam.kidAge(fam.kids[1]) < 12 then add('pl_god', 4, 1) end
  if V.Foe.alive() and V.Foe.e.h >= 30 then add('pl_foe', 3, 1) end
  if age >= 58 then add('pl_bench', 4) end
  return can
end
local SUM = { pl_money = { 0.12, 15 }, pl_bet = { 0.15, 40 }, pl_blood = { 0.06, 25 } }
local function week(p)
  if not p.alive or V.noEvents or Scene.q[1] or V.Trip and V.Trip.away() or V.Army and V.Army.f then return end
  local e = P.e
  if (Law.prisonDays or 0) > 0 then
    if P.alive() and e.cl >= 25 and (e.jail or -999) < now() - 300 and dice(3) == 1 then e.jail = now(); push('pl_jail'); note(L('Свидание в тюрьме', 'A prison visit')) end
    return
  end
  local cid = W.S(V.hero); if not cid then return end
  if P.left then local h = P.left; P.left = nil; Scene.push('pl_son', h); return end
  if not e or e.st == 'dead' then
    if now() >= P.next and Hero.age(p) >= 17 and Hero.age(p) < (e and 45 or 62) then
      local n, f = V.Foe.somebody(nil, dice(2) == 1)
      if Scene.push(({ 'pl_rain', 'pl_dog', 'pl_tick' })[dice(3)], { n = n, f = f, c = cid }) then P.next = now() + 200 end
    end
    return
  end
  if e.st == 'lost' then if now() >= P.next and (e.far or 0) < 3 then e.far = (e.far or 0) + 1; P.next = now() + 1500; push('pl_far', 20) end; return end
  -- help comes when it is needed, not when it is due
  if e.cl >= 35 and now() - (e.aid or -999) > 420 then
    if p.cash < 8 and not e.me then e.aid = now(); push('pl_poor', 10 + 10 * e.r); note(L('Помощь деньгами', 'Help with money')); return end
    if p.health < 35 and e.c == cid then e.aid = now(); push('pl_ill'); note(L('Бульон во время болезни', 'Broth in illness')); return end
  end
  if e.owe and now() >= (e.od or 0) then local n = e.owe; e.owe, e.od = nil, nil; push(dice(100) <= 45 + e.r * 8 + fl(e.cl / 5) and 'pl_repay' or 'pl_late', n); return end
  if e.me and now() >= (e.md or 0) then e.md = now() + 200; push('pl_mine', e.me); return end
  if now() < P.next or e.c ~= cid then return end
  e.told = (e.told or 0) + 1; P.next = now() + 200 + dice(240) + min(e.told, 18) * 24 -- the young meet with something every season
  local can = P.options(); if not can[1] then return end
  local k = can[dice(#can)]
  e.used[k] = (e.used[k] or 0) + 1; e.last = k; if k == 'pl_wed' then e.wed = V.year end
  local s = SUM[k]
  if push(k, s and part(s[1], s[2]) or nil) then note(T(Scene.defs[k].t)) end
end
local function year()
  local e, p = P.e, V.person
  if not e or e.st == 'dead' then return end
  local a = P.age(e)
  if a > 57 and dice(1000) <= (a - 56) * 11 then
    local was = e.st
    if not was and p.alive and W.S(V.hero) == e.c and e.cl >= 45 and not V.noEvents and (Law.prisonDays or 0) == 0 and push('pl_last') then return end
    P.gone(); if not was and p.alive then push('pl_dead') end
    return
  end
  if e.st then return end
  if e.r < 4 and dice(100) <= 16 then e.r = e.r + 1; note(L('Теперь ', 'Now ') .. P.title(e)); V.log(L('Друг', 'A friend'), e.n .. L(': теперь ', ': now ') .. P.title(e) .. '.')
  elseif e.r > 1 and dice(100) <= 7 then e.r = e.r - 1; note(L('Чёрная полоса', 'A bad patch')) end
  -- a friendship lives while somebody feeds it
  e.cl = max(0, e.cl - (now() - (e.did or e.b) > 300 and 9 or 4) - fl(e.cl / 12))
  if e.cl > 12 and e.cl < 28 then V.log(L('Друг', 'A friend'), e.n .. L(' пишет всё реже. Самое время объявиться.', ' writes less and less. High time to turn up.')) end
  if e.cl <= 12 then e.st = 'lost'; P.next = now() + 1000 + dice(1200); note(L('Разошлись', 'You drifted apart')); V.log(L('Друг', 'A friend'), e.n .. L(' больше не пишет. Никто не ссорился, просто так вышло.', ' does not write any more. Nobody quarrelled, it just happened.')); V.Past.add(L('Разошлись пути с другом: ', 'Drifted apart from a friend: ') .. e.n .. '.') end
end
function P.heir(name)
  local e = P.e
  P.left = P.alive() and e.cl >= 35 and { n = e.n, f = e.f, m = name, v = part(0.05, 60, 3000) } or nil
  P.e = nil; P.next = now() + 120 + dice(200)
end
-- a friend at the bar is worth a witness or two
local mercy = Law.mercy
function Law.mercy(lc)
  local n, why = mercy(lc); local e = P.e
  if P.alive() and e.k == 'law' and e.r >= 2 and e.cl >= 35 and (W.Cities()[e.c] or {}).country == lc.country then n = n + 4 + e.r * 3 end
  return n, why
end
local line = V.Story.epitaphLine
function V.Story.epitaphLine()
  local s, e = line(), P.e
  if not P.alive() or e.cl < 55 or V.person.alive then return s end
  return (s and s .. ' ' or '') .. L('Дольше всех у могилы стоял друг: ', 'The last to leave the grave was a friend: ') .. e.n .. '.'
end

-- ---------------------------------------------------------------- what one can do: name, in person?, price, the deed
local FAVOUR = {
  doc = { {'Попросить полечить','Ask to be treated'}, function(p, e) if p.health >= 90 then return nil, L('Вы здоровы, и вас выгнали из кабинета.', 'You are well, and were shown out of the surgery.') end; p.health = min(100, p.health + 8 + e.r * 5); if e.r >= 3 then V.Body.heal() end; return L('Слушали сердце, стучали по колену, ругали за всё сразу. Здоровья прибавилось.', 'Your heart was listened to, your knee was tapped, and you were scolded for everything at once. Your health is better.') end },
  law = { {'Попросить помочь с судом','Ask for help with a trial'}, function(p, e) local lc = Law.legalCase; if not lc or lc.helped then return nil, lc and L('По этому делу уже сделано всё, что можно.', 'All that can be done in this case has been done.') or L('Суда у вас нет, и слава богу.', 'You have no trial, thank heaven.') end; lc.helped = 1; local k = 0.9 - e.r * 0.1; lc.fine = round(lc.fine * k); lc.prisonDays = round(lc.prisonDays * k); return L('В деле нашли три ошибки и одну любовную записку прокурора. Срок и штраф стали меньше.', 'Three mistakes were found in the papers, and one love letter of the prosecutor\'s. The term and the fine are smaller.') end },
  sea = { {'Попросить привезти диковину на продажу','Ask for a curiosity to sell'}, function(p, e) local n = round(12 * e.r * e.r * (0.5 + dice(100) / 70)); p.cash = p.cash + n; return L('Привезли попугая, который ругается на трёх языках. Купил священник, выручка ', 'You got a parrot that swears in three languages. A priest bought it for ') .. V.dollars(n) .. '.' end },
  stage = { {'Попросить упомянуть вас со сцены','Ask to be mentioned from the stage'}, function(p, e) local c = W.S(V.hero) or e.c; if Pol.getFame(c) >= 75 then return nil, L('Вас и так знают, а зрители просят тишины.', 'You are known already, and the audience asks for quiet.') end; Pol.addFame(c, 2 + e.r * 2); return L('Гамлет поблагодарил вас перед смертью. Зал обернулся. Известность выросла.', 'Hamlet thanked you before dying. The house turned round. Your fame has grown.') end },
}
P.FAVOUR = FAVOUR
P.DO = {
  { {'Провести вечер вместе','Spend an evening together'}, true, nil, function(p, e) near(9); calm(p, 10, -12); local s = { {'Играли в шашки на щелчки. У вас красный лоб.','You played draughts for flicks on the forehead. Yours is red.'}, {'Чинили табурет. Теперь это два табурета, оба трёхногие.','You mended a stool. Now it is two stools, each with a leg too few.'}, {'Спорили, кто сильнее, кит или паровоз. Спросили прохожего, он остался до полуночи.','You argued which is stronger, a whale or a locomotive. You asked a passer-by, and he stayed until midnight.'}, {'Готовили по книге. Книга тоже пострадала.','You cooked by the book. The book suffered too.'} }; return T(s[dice(#s)]) end },
  { {'Написать письмо','Write a letter'}, false, nil, function(p, e) near(6); calm(p, 4, -6); return L('Вы писали про погоду, а получилось про жизнь. Ответ пришёл через неделю, с пятном от варенья.', 'You wrote about the weather and it came out about life. The answer came in a week, with a jam stain.') end },
  { {'Сделать подарок','Give a present'}, true, function() return part(0.02, 5, 2000) end, function(p, e, n) near(p.cash + n < 100 and 14 or 10); return L('Подарок оказался именно тем, о чём молчали пять лет. Его поставили на видное место и никому не дают трогать.', 'It was the very thing nobody had dared mention for five years. It stands in full view, and no one may touch it.') end },
  { {'Попросить в долг','Ask for a loan'}, false, nil, function(p, e) if e.me then return nil, L('Прошлый долг ещё в тетради.', 'The last debt is still in the notebook.') elseif e.owe then return nil, L('Друг сам вам должен.', 'Your friend already owes you.') elseif e.cl < 30 then return nil, L('Для такой просьбы вы слишком давно не виделись.', 'You are not close enough for such a request.') end
      local n = lend(); p.cash = p.cash + n; e.me, e.md = n, now() + 365; near(-3); return L('Дали сразу и отвернулись, чтобы вы не благодарили. На год, ', 'It was given at once, with the face turned away so that you would not say thanks. For a year: ') .. V.dollars(n) .. '.' end },
  { nil, false, nil, function(p, e) if e.cl < 40 then return nil, L('О таком просят близкого друга.', 'One asks this of a close friend.') elseif now() - (e.fav or -999) < 180 then return nil, L('Недавно уже просили. Дружба не лавка.', 'You asked not long ago. A friendship is not a shop.') end
      local s, why = FAVOUR[e.k][2](p, e); if not s then return nil, why end; e.fav = now(); near(-2); return s end },
  { {'Вернуть долг','Pay back the debt'}, false, function() return S().me or 0 end, function(p, e) e.me, e.md = nil, nil; near(8); return L('Вы вернули до срока. Вас осмотрели: не заболели ли.', 'You paid early. You were looked over in case you were ill.') end },
}
function P.name(i) return T(P.DO[i][1] or FAVOUR[S().k][1]) end
function P.ready() return P.alive() and now() - (S().did or -99) >= 14 end
function P.doit(i)
  local d, e, p = P.DO[i], P.e, V.person
  if not d or not P.ready() or i == 6 and not e.me then return false end
  if (Law.prisonDays or 0) > 0 then V.err = L('Отсюда можно только ждать свидания.', 'From here you can only wait for a visit.'); return false end
  if d[2] and not here() then V.err = L('Для этого надо приехать: ', 'You have to be there: ') .. W.title(W.Cities()[e.c]) .. '.'; return false end
  local n = d[3] and d[3]() or 0
  if need(p, n) then return false end
  return App.tx(function()
    local s, why = d[4](p, e, n)
    if not s then V.err = why; return false end
    if not V.Week.spend(120) then return false end
    p.cash = p.cash - n; e.did = now(); P.say = s
    V.log(L('Друг', 'A friend'), P.name(i) .. '. ' .. s); return true
  end)
end
local function mood(e) return e.st == 'dead' and L('светлая память', 'in loving memory') or e.st and L('потерялись', 'out of touch') or e.cl >= 80 and L('как родня', 'like family') or e.cl >= 55 and L('близкий друг', 'a close friend') or e.cl >= 30 and L('хороший друг', 'a good friend') or L('отдаляется', 'drifting away') end
local function draw()
  local e = P.e; if not e then V.screen = 'deals'; return end
  V.header(L('Друг', 'Friend'), mood(e))
  V.card(8, 68, 116, 124); V.Face.who(13, 74, 1.06, { name = e.n, cid = e.c, fem = e.f, age = (e.end_ or V.year) - e.by }, e.cl >= 70 and 1 or e.cl < 25 and 2 or nil)
  V.bold(136, 74, e.n, 330, 22)
  local job = P.title(e):gsub('^[%z\1-\127\194-\244][\128-\191]*', V.upper)
  V.wrapAt(job .. ', ' .. (e.end_ or V.year) - e.by .. L(' л.', ' y'), 136, 102, 330, 21, 1)
  V.text(136, 126, L('Живёт: ', 'Lives in ') .. W.title(W.Cities()[e.c]) .. (e.wed and L(' · семья с ', ' · married in ') .. e.wed or ''), 332, 17)
  V.text(136, 150, L('Дружба ', 'Friendship ') .. e.cl .. '/100', 190, 18); V.box(136, 174, 314, 12); V.ink(136, 174, fl(e.cl * 3.14), 12)
  local y = 204
  if P.say then y = V.wrap(P.say, y, 444, 23, 4) + 6
  else for k = #e.hist, max(1, #e.hist - 3), -1 do V.bold(16, y, tostring(e.hist[k][1]), 56, 17); V.text(78, y, e.hist[k][2], 384, 17); y = y + 23 end end
  y = max(y + 6, 306)
  local function back() P.say = nil; V.screen = 'deals' end
  if e.st then V.wrap(e.st == 'dead' and L('Друга нет. Истории остались, рассказывать их теперь вам.', 'Your friend is gone. The stories remain, and now you are the one to tell them.') or L('Вы давно не виделись. Может быть, ещё придёт открытка.', 'You have not met for a long time. Perhaps a postcard will come yet.'), y, 444, 25); V.bottom(back); return end
  if e.me or e.owe then V.text(16, y, e.me and L('Вы должны ', 'You owe ') .. V.dollars(e.me) or L('Вам должны ', 'You are owed ') .. V.dollars(e.owe), 448, 18); y = y + 26 end
  if not P.ready() then V.text(16, y, L('Увидитесь снова через дней: ', 'You will meet again in days: ') .. 14 - now() + e.did, 448, 18); V.bottom(back); return end
  for i, d in ipairs(P.DO) do if i < 6 or e.me then
    local s = d[2] and not here() and L('только при встрече', 'only in person') or i == 4 and L('даст ', 'can give ') .. V.dollars(lend()) .. L(' на год', ' for a year') or d[3] and V.dollars(d[3]()) or L('2 часа', '2 hours')
    if d[2] and not here() then V.card(8, y, 464, 50) else V.btn(8, y, 464, 50, '', function() P.doit(i) end) end
    V.bold(18, y + 5, P.name(i), 444, 18); V.text(18, y + 27, s, 444, 16); y = y + 55
  end end
  V.bottom(back)
end
App.reg('friend', {
  reset = function() P.e, P.next, P.left, P.say = nil, 20 + dice(70), nil, nil end,
  week_end = week, year_end = year,
  extra = function() return { e = P.e, n = P.next, l = P.left } end,
  setExtra = function(x) P.e, P.next, P.left, P.say = x.e, x.n or now() + 40, x.l, nil; if P.e then P.e.hist, P.e.used = P.e.hist or {}, P.e.used or {} end end,
  deal_cards = function(cards) local e = P.e; if e then table.insert(cards, min(#cards + 1, 3), { L('Друг: ', 'Friend: ') .. e.n .. ' · ' .. mood(e), function() P.say = nil; V.screen = 'friend' end }) end end,
  screens = { friend = draw },
})
