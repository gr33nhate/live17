-- 73_axe.lua: a place is not for life. Plants close, owners have sons, machines arrive, and those who stopped learning are asked to leave
local V = App.V
local fl, min, max, round, clamp = App.math.fl, App.math.min, App.math.max, App.math.round, App.math.clamp
local L = V.L
local W, Civic, Scene, Hero, Know, Jobs, K, Odds, Law = V.World, V.Civic, V.Scene, V.Hero, V.Know, V.Jobs, V.Tale, V.Odds, V.EduLaw
local dice, page = Scene.dice, K.page
local function now() return V.elapsed or 0 end
-- s: st strikes for bad work, stu the day of the last study, shut { 'town:firm' = the day it may open }, rum a rumour { e, cid, w, save, j }
local A = { s = { st = 0, shut = {} } }; V.Axe = A
local NEED = { 10, 32, 52, 68 }
local function job() return Jobs.current end
local function key(j) return j.cid .. ':' .. j.employer end
local function studied() A.s.stu = now() end
local read = Odds.read
function Odds.read(n) studied(); return read(n) end
-- how good one is against what the post asks: above zero all is well
function A.fit(j)
  j = j or job(); if not j then return 99 end
  local p, tier = V.person, clamp(j.tier or 1, 1, 4)
  local idle = max(0, fl((now() - (A.s.stu or now())) / 365) - 2)
  local old = tier == 1 and 0 or min(30, idle * (tier + 2)) -- what one knew two years ago is no longer enough
  local n = Hero.craftLevel(p, j.craftId or 3) + (Hero.brainy(j.craftId) and Odds.s(4) or Odds.s(2)) - old
  n = n - ((p.stress or 0) >= 75 and 10 or 0) - (p.energy < 20 and 8 or 0) + (V.Week.tempo == 'hard' and 5 or 0) + (Odds.has and Odds.has('work') and 5 or 0)
  return n - NEED[tier], old
end
function A.line()
  local j = job(); if not j then return '' end
  local n, old = A.fit(j)
  if A.s.rum then return L('В курилке шепчут, что нас закроют.', 'In the smoking room they whisper that we will be closed.') end
  if n < 0 then return (old or 0) > 8 and L('Вами недовольны: знания устарели, пора учиться.', 'They are displeased: your knowledge is dated, go and study.') or L('Вами недовольны: не хватает умения. Замечаний: ', 'They are displeased: you lack skill. Warnings: ') .. (A.s.st or 0) .. '.' end
  if (old or 0) >= 8 then return L('Справляетесь, но молодые уже знают больше.', 'You cope, but the young ones already know more.') end
  return n >= 25 and L('На вас держится вся смена.', 'The whole shift rests on you.') or L('Начальство довольно, насколько умеет.', 'The bosses are pleased, as far as they can be.')
end
local list = Jobs.listVacancies
function Jobs.listVacancies(cid, cat, raw)
  local out, l = nil, list(cid, cat, raw)
  for i, v in ipairs(l) do
    if (A.s.shut[cid .. ':' .. v.employer] or 0) > now() then if not out then out = {}; for k = 1, i - 1 do out[k] = l[k] end end
    elseif out then out[#out + 1] = v end
  end
  return out or l
end
local function sev(j, w) return max(1, round(j.weeklyPay * (w or min(8, 1 + fl((j.weeksWorked or 0) / 26))))) end
local function lose(why) local j = job(); if not j then return end; V.log(L('Работа', 'Job'), why .. ' ' .. j.employer .. '.'); Jobs.quit(); A.s.st, A.s.rum = 0, nil end
A.lose = lose
local function repay(j, m) j.basePay = max(3, round((j.basePay or j.weeklyPay) * m)); j.weeklyPay = Jobs.effectivePay(V.person, j.basePay, j.craftId or 3) end
local function demote(j)
  j.tier = max(1, (j.tier or 1) - 1); repay(j, 0.72)
  local pre = L('помощник: ', 'assistant: '); if not (j.posTitle or ''):find(pre, 1, true) then j.posTitle = pre .. (j.posTitle or '') end
  V.person.jobTitle = j.posTitle .. ' · ' .. j.employer
end
local function craft() local j = job(); return j and Hero.craftLevel(V.person, j.craftId or 3) or 20 end

-- ================================================================ pages
page('ax_rum', {'Шёпот в курилке','A whisper in the smoking room'}, {'Говорят, «{s}» закрывают. Начальник ходит мимо фикуса и гладит его, будто прощается. Официально всё хорошо.','They say {s} is closing. The boss walks past the potted fig and strokes it as if saying goodbye. Officially all is well.'}, {
  { {'Собрать людей и спасать дело','Gather people and save the firm'}, function() if A.s.rum then A.s.rum.save = A.s.rum.save + (K.try(5, 20) and 35 or 5) end; K.fame(4); return {'До ночи спорили, чертили и пили чай. Фикус поставили в центр стола.','You argued, drew and drank tea until night. The fig stood in the middle of the table.'} end, { energy = -14, stress = 5 } },
  { {'Работать за троих','Work for three'}, function() if A.s.rum then A.s.rum.save = A.s.rum.save + 15 end; if job() then Hero.gainCraft(V.person, job().craftId or 3, 3) end; return {'Вы сделали месячный план за неделю. Хозяин впервые снял шляпу в помещении.','You did a month\'s work in a week. For the first time the owner took his hat off indoors.'} end, { energy = -28, stress = 8 } },
  { {'Тихо искать другое место','Quietly look for another place'}, function(p) p.hasRec = true; if A.s.rum then A.s.rum.sev = 1 end; return {'Вы выпросили рекомендацию, пока печать ещё не увезли. И узнали, где лежит ведомость на выходные деньги.','You begged a reference while the stamp was still there. And learned where the severance list is kept.'} end },
  { {'Вынести пишущую машинку','Carry off the typewriter'}, function(p) if K.try(3, 20) then return L('Машинка ушла под пальто. Выручка ', 'The typewriter left under your coat. It fetched ') .. K.gain(Civic.at(14)) .. '.' end; A.s.st = (A.s.st or 0) + 1; return {'Под пальто она звякнула на каждом шагу, а на лестнице сама отпечатала «ой». Замечание.','Under the coat it dinged at every step, and on the stairs it typed "oh" by itself. A warning.'} end } })
page('ax_saved', {'Фикус остаётся','The fig stays'}, {'Новый заказ, новый кредит и старый фикус. «{s}» не закрывают. Начальник плачет в бухгалтерский отчёт.','A new order, a new loan and the old fig. {s} is not closing. The boss weeps into the accounts.'}, {
  { {'Попросить прибавку','Ask for a raise'}, function() local j = job(); if j and K.try(5, 35) then repay(j, 1.12); return {'На радостях подписали не глядя. Жалованье выше на 12%.','In their joy they signed without looking. Your pay is 12% higher.'} end; return {'Начальник обнял вас вместо прибавки. Довольно крепко.','The boss hugged you instead. Rather tightly.'} end },
  { {'Полить фикус','Water the fig'}, {'Фикус расцвёл. Ботаники говорят, что это невозможно.','The fig blossomed. Botanists say that is impossible.'}, { mood = 16, stress = -14 } } })
page('ax_shut', {'Замок на воротах','A lock on the gate'}, {'Утром на воротах «{s}» висит замок и записка: «Всем спасибо». Шестьдесят человек читают её по очереди. Вам дали расчёт: {m}.','In the morning there is a lock on the gate of {s} and a note: "Thank you all." Sixty people take turns to read it. You were paid off: {m}.'}, {
  { {'Выкупить дело всем цехом','Buy it out with the workers'}, function(p, a)
    local n = K.part(0.4, 60, 25000)
    if not A.s.old then return {'Пока вы считали деньги, ворота купил чужой человек с тростью. Вы пожали ему руку и ушли.','While you were counting money, a stranger with a cane bought the gate. You shook his hand and left.'} end
    if not V.Stake.room() then V.err = L('Долей уже четыре: больше не уследить.', 'You have four shares already: you could not keep an eye on more.'); return false end
    if K.need(p, n) then return false end
    p.cash = p.cash - n; A.s.shut[key(A.s.old)] = nil
    if not job() then Jobs.current = A.s.old; repay(Jobs.current, 1.1); p.job, p.jobTitle = Jobs.current.roleId, (Jobs.current.posTitle or '') .. ' · ' .. Jobs.current.employer end
    V.Stake.found(a.s2, nil, n, 25, 40 + dice(35) + Odds.s(5) * 2, nil, 1); A.s.old = nil
    return L('Скинулись все, даже сторож. Замок распилили и поделили на память. Ваша доля четверть, вклад ', 'Everybody chipped in, even the watchman. The lock was sawn up for keepsakes. Your share is a quarter, you paid ') .. V.dollars(n) .. '.' end, { mood = 12 } },
  { {'Пойти к хозяину домой','Go to the owner\'s house'}, function(p, a) if K.try(5, 20) then return L('Хозяин открыл в халате и заплатил ещё. ', 'The owner opened in his dressing gown and paid more. ') .. K.gain(max(5, fl((a.v or 20) * 0.6))) .. '.' end; return {'Дверь открыл новый владелец дома. Старый уплыл на рассвете, с фикусом.','The door was opened by the new owner of the house. The old one had sailed at dawn, with the fig.'} end },
  { {'Обнять всех и уйти','Hug everybody and go'}, function() for _, c in ipairs(Know.contacts) do if c.cid == W.S(V.hero) then c.trust = min(100, (c.trust or 14) + 3) end end; return {'Записали адреса на обороте записки. Кто-то из этих шестидесяти вам ещё поможет.','You wrote addresses on the back of the note. One of those sixty will help you yet.'} end, { stress = 4 } } }, true)
page('ax_son', {'Сын владельца','The owner\'s son'}, {'Знакомьтесь: {n}. Закончил что-то за границей, пальто до пола. С понедельника сидит на вашем месте. Пока вместе с вами.','Meet {n}. Has finished something abroad, in a coat down to the floor. From Monday sits in your place. For now together with you.'}, {
  { {'Научить всему, что знаете','Teach all you know'}, function(p) local j = job(); if not j then return {'Учить уже некого и негде.','There is nobody and nowhere to teach.'} end
    if K.try(5, 30) then repay(j, 1.15); return {'{n} всё понял и попросил другое место: здесь, оказывается, работают. А вам прибавили 15%.','{n} understood everything and asked for another post: it turns out people work here. And you got 15% more.'} end
    demote(j); return {'{n} выучился и сел в кресло. Вы теперь помощник ученика.','{n} learned it all and took the chair. You are now assistant to your pupil.'} end },
  { {'Вызвать на состязание','Challenge him to a contest'}, function() local j = job(); if dice(100) <= clamp(25 + craft() * 0.6, 20, 90) then K.fame(6); return {'Он резал бумагу галстуком, вы работали. Отец увёл его за ухо в оперу, где он, кстати, прославился.','He cut paper with his tie while you worked. His father led him off by the ear to the opera, where, by the way, he became famous.'} end
    if j then demote(j) end; return {'Он и правда умел. Обиднее всего, что ещё и поблагодарил. Вас понизили.','He really could do it. Worst of all, he thanked you. You were demoted.'} end, { energy = -10 } },
  { {'Хлопнуть дверью','Slam the door'}, function(p) local j = job(); local n = j and sev(j, 3) or 5; p.hasRec = true; lose(L('Место досталось сыну владельца:', 'The post went to the owner\'s son:')); return L('Дверь отвалилась. Вам заплатили, чтобы вы не чинили: ', 'The door fell off. They paid you not to mend it: ') .. K.gain(n) .. '.' end, { mood = 6, stress = -8 } } })
page('ax_mach', {'Машина номер один','Machine number one'}, {'Привезли машину. Она делает вашу работу за час, не ест и не курит. На боку табличка: «Не кормить».','A machine has been delivered. It does your work in an hour, does not eat and does not smoke. A plate on its side says: "Do not feed."'}, {
  { {'Научиться ею управлять','Learn to run it'}, function() local j = job(); studied(); if K.try(4, 30) then if j then repay(j, 1.18); Hero.gainCraft(V.person, j.craftId or 3, 6) end; return {'Машина слушается только вас. Жалованье выше на 18%, хозяин боится вас уволить.','The machine obeys only you. Your pay is 18% higher, and the owner is afraid to dismiss you.'} end
    return {'Вы нажали красную кнопку. Теперь вы знаете, зачем она красная. Но место пока ваше.','You pressed the red button. Now you know why it is red. But the place is still yours.'} end, { energy = -18, stress = 6 } },
  { {'Ночью подсыпать песку','Pour in some sand at night'}, function() if K.try(3, 15) then return {'Машина чихнула и замолчала. Мастер три дня искал причину и нашёл пляж.','The machine sneezed and fell silent. The engineer looked for the cause for three days and found a beach.'} end
    lose(L('Уволен за порчу машины:', 'Dismissed for damaging the machine:')); K.case({'Порча машины','Damage to a machine'}, 60, 10); return {'Песок был с отпечатком вашего ботинка. Место и спокойствие потеряны.','The sand had your boot print in it. Both the job and your peace are gone.'} end, { stress = 10 } },
  { {'Пожать ей рычаг и уйти','Shake its lever and leave'}, function(p) local j = job(); local n = j and sev(j) or 5; p.hasRec = true; lose(L('Место заняла машина:', 'Replaced by a machine:')); return L('Машина пожала в ответ, пришлось ждать врача. Выходные деньги: ', 'It shook back, and a doctor had to be called. Severance: ') .. K.gain(n) .. '.' end } })
page('ax_weak', {'Красный карандаш','The red pencil'}, {'Начальник обвёл вашу работу красным. Потом обвёл вас. «Раньше так делали. Теперь так не делают». Замечание номер {s}.','The boss circled your work in red. Then he circled you. "That is how it used to be done. It is not done so now." Warning number {s}.'}, {
  { {'Сесть за учебники','Sit down to the books'}, function(p) local j = job(); studied(); Odds.read(4); if j then Hero.gainCraft(p, j.craftId or 3, 5) end; if K.try(4, 40) then A.s.st = max(0, A.s.st - 1); return {'Месяц при свече. На второй неделе книга начала отвечать. Замечание сняли.','A month by candlelight. In the second week the book began to answer. The warning was withdrawn.'} end; return {'Вы выучили всё. Правда, по учебнику, который тоже устарел. Но стало легче.','You learned it all. True, from a textbook that was dated too. But it is easier now.'} end, { energy = -20, stress = 5 } },
  { {'Попросить помощи у своих','Ask the others for help'}, function() if K.try(5, 30) then local j = job(); if j then Hero.gainCraft(V.person, j.craftId or 3, 3) end; A.s.st = max(0, A.s.st - 1); return {'Вам показали приём, о котором не пишут. С вас пирог. Замечание сняли.','They showed you a trick that is not in the books. You owe them a pie. The warning was withdrawn.'} end; return {'Показали, но на пальцах. Пальцев не хватило.','They showed you on their fingers. There were not enough fingers.'} end },
  { {'Свалить на инструмент','Blame the tools'}, function() if K.try(5, 5) then A.s.st = max(0, A.s.st - 1); return {'Инструмент уволили. Вам выдали новый.','The tool was dismissed. You were given a new one.'} end; A.s.st = A.s.st + 1; return {'Инструмент оказался его собственный, с детства. Ещё одно замечание.','The tool was his own, from childhood. One more warning.'} end } })
page('ax_out', {'Третье замечание','The third warning'}, {'Начальник долго протирает очки. Очков на нём нет. «Вы хороший человек», начинает он, и вы понимаете, чем это кончится.','The boss wipes his glasses for a long time. He wears no glasses. "You are a good person," he begins, and you know how it will end.'}, {
  { {'Попросить последний месяц','Ask for one last month'}, function() if dice(100) <= clamp(20 + Odds.s(5) * 5, 15, 70) then A.s.st = 1; return {'Вам дали месяц. И учебник, подписанный «верни».','You were given a month. And a textbook inscribed "return it".'} end; lose(L('Уволен: не справляется.', 'Dismissed: does not cope.')); return {'Он покачал головой так, что очки, будь они, упали бы. Вы уволены.','He shook his head so hard that glasses, had there been any, would have fallen. You are dismissed.'} end, { stress = 8 } },
  { {'Согласиться на место попроще','Take a humbler post'}, function() local j = job(); if j then demote(j) end; A.s.st = 0; return {'Работы меньше, денег тоже. Зато красный карандаш вам больше не страшен.','Less work, and less money. But the red pencil no longer scares you.'} end },
  { {'Уйти самому, с поднятой головой','Leave yourself, head held high'}, function(p) local j = job(); p.hasRec = true; local n = j and sev(j, 2) or 5; lose(L('Ушёл сам:', 'Left of own accord:')); return L('Вы ударились о косяк, но голову не опустили. Расчёт и рекомендация: ', 'You hit the lintel but kept your head high. Final pay and a reference: ') .. K.gain(n) .. '.' end } })
page('ax_poach', {'Записка в бутерброде','A note in a sandwich'}, {'В вашем бутерброде записка: «Мы видели, как вы работаете. Платим на четверть больше. Съешьте это». Подпись: {s}.','In your sandwich there is a note: "We have seen you work. We pay a quarter more. Eat this." Signed: {s}.'}, {
  { {'Перейти к ним','Go over to them'}, function(p, a) local j = job(); if not j then return {'Пока вы жевали, место заняли.','While you were chewing, the post was taken.'} end; j.employer = a.s2 or j.employer; repay(j, 1.25); j.weeksWorked, j.hireDay = 0, now(); p.jobTitle = (j.posTitle or '') .. ' · ' .. j.employer; A.s.st = 0; return {'Записку вы съели. Бутерброд тоже. Новое место, жалованье выше на четверть.','You ate the note. And the sandwich. A new place, a quarter more pay.'} end },
  { {'Показать записку начальнику','Show the note to the boss'}, function() local j = job(); if j and K.try(5, 35) then repay(j, 1.16); return {'Начальник побледнел, прибавил 16% и теперь сам делает вам бутерброды.','The boss went pale, added 16% and now makes your sandwiches himself.'} end; return {'Он прочёл и тоже им написал. Его взяли.','He read it and wrote to them too. They took him.'} end },
  { {'Остаться из верности','Stay out of loyalty'}, function(p) p.hasRec = true; return {'Верность записали в личное дело. Карандашом.','Loyalty was entered in your file. In pencil.'} end, { mood = 8 } } })
page('ax_old', {'Часы с гравировкой','An engraved watch'}, {'Коллеги дарят часы: «За долгую службу». Часы стоят. Начальник намекает, что пенсия {m} в неделю тоже неплохо.','Your colleagues give you a watch: "For long service". It does not run. The boss hints that a pension of {m} a week is not bad either.'}, {
  { {'На пенсию!','To retirement!'}, function(p, a) p.pension = (p.pension or 0) + (a.v or 5); p.pen1 = 1; lose(L('На пенсию с почётом:', 'Retired with honours:')); return {'Первое утро без будильника. Вы всё равно проснулись в шесть и остались лежать из принципа.','The first morning without an alarm. You still woke at six and stayed in bed on principle.'} end, { stress = -30, mood = 14 } },
  { {'Учить молодых три года','Teach the young for three years'}, function() A.s.old3 = now() + 1095; K.fame(5); return {'Вас зовут по отчеству и спрашивают, как было раньше. Вы привираете, но полезно.','They address you with respect and ask how it was before. You embellish, but usefully.'} end, { mood = 10 } },
  { {'Завести часы','Wind the watch'}, function(p, a) if K.try(2, 25) then A.s.old3 = now() + 1800; return {'Пошли! Начальник увидел в этом знак и на пять лет отстал.','It runs! The boss took it for a sign and left you alone for five years.'} end; A.s.old3 = now() + 400; return {'Часы зазвонили похоронным маршем. До следующего года вопрос закрыт.','The watch played a funeral march. The matter is closed until next year.'} end } })
page('ax_pens', {'Почтальон с деньгами','A postman with money'}, {'Государство вспомнило о вас: пенсия {m} в неделю. В графе «заслуги» стоит «дожил».','The state has remembered you: a pension of {m} a week. Under "merits" it says "still alive".'}, {
  { {'Расписаться и не спорить','Sign and do not argue'}, function(p, a) p.pension = (p.pension or 0) + (a.v or 4); p.pen1 = 1; return {'Почтальон приходит по вторникам и всегда остаётся на чай.','The postman comes on Tuesdays and always stays for tea.'} end, { mood = 12 } } }, true)

-- ================================================================ the week
local SHUT = { boom = 1, stable = 2, stagnant = 4, decline = 8 } -- in a thousand a week
local function office(j) for _, v in ipairs(list(j.cid, 3, true)) do if v.employer == j.employer then return true end end end
local function skip(j) return V.noEvents or (j.roleId or 1) >= 116 or (Law.prisonDays or 0) > 0 or V.Army and V.Army.f end
function A.rumour(j) A.s.rum = { e = j.employer, cid = j.cid, w = now() + 21 + dice(35), save = 35 }; return K.push('ax_rum', { s2 = j.employer }) end
local function verdict(j)
  local r = A.s.rum; A.s.rum = nil
  if j.employer ~= r.e or j.cid ~= r.cid then return end
  if dice(100) <= r.save then K.push('ax_saved', { s2 = j.employer }); return end
  local n = sev(j) * (r.sev and 2 or 1)
  A.s.shut[key(j)] = now() + 365 + dice(200); A.s.old = j
  V.person.cash = V.person.cash + n
  lose(L('Предприятие закрыто:', 'The firm has closed:'))
  if V.Week.acc then V.Week.acc.stopReason = L('Ваше место работы закрылось.', 'Your place of work has closed.') end
  K.push('ax_shut', { s2 = j.employer, v = n, m = V.dollars(n) })
end
local function week(p)
  local s = A.s; if not p.alive then return end
  if not s.stu then s.stu = now() end
  if Law.course then studied() end
  if (Law.lastSelfStudyDay or -1) > s.stu then s.stu = Law.lastSelfStudyDay end
  for k, d in pairs(s.shut) do if d <= now() then s.shut[k] = nil end end
  local j = job()
  if not j then
    s.rum = nil
    if p.age >= 65 and not p.pension and V.year >= 1890 and (p.weeksExp or 0) >= 400 and K.free(10) then local n = Civic.at(7 + fl(min(p.weeksExp, 2000) / 250)); K.push('ax_pens', { v = n, m = V.dollars(n) }) end
    return
  end
  if skip(j) then return end
  if V.Hands and V.Hands.three > (s.h3 or 0) then s.st = max(0, (s.st or 0) - 1) end -- a brilliant hard task wipes out a warning
  s.h3 = V.Hands and V.Hands.three or 0
  if s.rum then if now() >= s.rum.w and not Scene.q[1] then verdict(j) end; return end
  if not K.free(14) or (j.weeksWorked or 0) < 10 then return end
  if p.age >= 63 and now() >= (s.old3 or 0) and (p.weeksExp or 0) >= 200 then local n = max(2, round(j.weeklyPay * 0.45)); s.old3 = now() + 1095; K.push('ax_old', { v = n, m = V.dollars(n) }); return end
  local fit = A.fit(j)
  if fit < 0 and now() >= (s.nx or 0) then
    if dice(100) <= min(45, 8 - fit) then
      s.st = (s.st or 0) + 1; s.nx = now() + 40
      if s.st >= 3 then K.push('ax_out') else K.push('ax_weak', { s2 = tostring(s.st) }) end
    end
    return
  elseif fit >= 15 and (s.st or 0) > 0 and dice(12) == 1 then s.st = s.st - 1 end
  if now() < (s.next or 0) then return end
  local t = W.Cities()[j.cid]; local ec = t and Civic.econState(t).id or 'stable'
  if dice(1000) <= (SHUT[ec] or 2) * (office(j) and 0.3 or 1) then s.next = now() + 300; A.rumour(j); return end
  local r = dice(1000)
  if r <= 3 and (j.tier or 1) >= 2 and not office(j) then
    if K.push('ax_son', { n = (V.Foe.somebody(nil, false)), f = false }) then s.next = now() + 400 end
  elseif r <= 6 and V.year >= 1880 and (j.load or 1) >= 2 and (j.tier or 1) <= 2 then if K.push('ax_mach') then s.next = now() + 400 end
  elseif r <= 14 and fit >= 25 and (j.weeksWorked or 0) >= 30 then
    local e; for _, v in ipairs(Jobs.listVacancies(j.cid, nil, true)) do if v.employer ~= j.employer and v.craftId == j.craftId then e = v.employer end end
    if K.push('ax_poach', { s2 = e or L('Друзья прогресса', 'Friends of Progress') }) then s.next = now() + 300 end
  end
end
A.week = week
function A.heir() A.s = { st = 0, shut = A.s.shut, stu = now() } end
App.reg('axe', {
  reset = function() A.s = { st = 0, shut = {} } end, week_end = week,
  extra = function() return { s = A.s } end, setExtra = function(x) local s = x.s or {}; s.st, s.shut = s.st or 0, s.shut or {}; A.s = s end,
})
