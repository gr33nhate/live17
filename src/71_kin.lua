-- 71_kin.lua: children as people. What they are born with, who brings them up and what it costs, their own grown-up lives,
-- and who goes on when a life is over: a child of any age, a husband or a wife, or a relation nobody had heard of
local V = App.V
local fl, min, max, round, clamp = App.math.fl, App.math.min, App.math.max, App.math.round, App.math.clamp
local L = V.L
local W, Civic, Scene, Hero, Know, Items, K, Fam = V.World, V.Civic, V.Scene, V.Hero, V.Know, V.Items, V.Tale, V.Family
local dice, page = Scene.dice, K.page
local function T(v) return L(v[1], v[2]) end
local function now() return V.elapsed or 0 end
-- s: nan the nanny { n, f, d }, bad weeks without money, last page, share what brothers and sisters wait for
-- a child also has: st six figures, ch character, up how much was added to each figure, sch 2 private 3 boarding, tut a tutor,
--   uni { k 1 state 2 dear, y the year it ends }, r 1..4 how far they got, cash, sp { n, f, by }, gk their children
local N = { s = {} }; V.Kin = N
local function hash(s) local h = 7; for i = 1, #s do h = (h * 31 + s:byte(i)) % 100003 end; return h end
local CH = { 'brave', 'kind', 'merry', 'lone', 'risk', 'work' } -- the same words as in V.Temper: it stays with them for life
local CHS = { brave = {'ничего не боится','fears nothing'}, kind = {'жалеет всех, даже гусей','pities everyone, geese included'}, merry = {'смешит даже учителя','makes even the teacher laugh'}, lone = {'лучше всех играет в тишине','plays best in silence'}, risk = {'спорит на всё, включая обед','bets on everything, lunch included'}, work = {'не встанет, пока не доделает','will not get up until it is done'} }
-- the figures of a husband or a wife: the same every time one asks
function N.mate(q)
  local h, out = hash(q.n), {}
  for j = 1, 6 do out[j] = 3 + fl(h / (j * 13 + 5)) % 6 end
  return out
end
function N.fit(k)
  if not k.st then
    local a, b = V.person.stats or {}, Fam.p and N.mate(Fam.p)
    local h = hash(k.n) + fl(k.b or 0) % 997
    k.st = {}
    for j = 1, 6 do k.st[j] = clamp(round(((a[j] or 5) + (b and b[j] or 3 + fl(h / (j * 7 + 2)) % 5)) / 4 + 2) + fl(h / (j * 5 + 3)) % 4 - 1, 2, 8) end
    k.ch = CH[h % 6 + 1]
  end
  k.up = k.up or { 0, 0, 0, 0, 0, 0 }
  return k
end
-- schooling can add three points to each figure and no more
function N.lift(k, j) N.fit(k); if k.st[j] < 9 and (k.up[j] or 0) < 3 then k.st[j], k.up[j] = k.st[j] + 1, (k.up[j] or 0) + 1; return true end end
function N.trait(k) N.fit(k); return T(CHS[k.ch]) end
local RANK = { {'подручный','helper'}, {'мастер','skilled hand'}, {'начальник','chief'}, {'большой человек','person of weight'} }
function N.job(k) N.fit(k); return Hero.craftName(k.craft or ({ 4, 2, 5, 11, 9, 14 })[N.best(k)]) .. ', ' .. T(RANK[k.r or 1]) end
function N.best(k) local b = 1; for j = 2, 6 do if k.st[j] > k.st[b] then b = j end end; return b end
local function cost(n) return max(1, round(n * Civic.here())) end
N.cost1 = cost
N.PRICE = { nan = 9, priv = 14, board = 24, tut = 8, uni = 180, dear = 1900, gift = 6000 }
local function little() for _, k in ipairs(Fam.kids) do if not k.away and Fam.kidAge(k) < 12 then return true end end end
-- what upbringing costs a week, on top of food and shoes
function N.cost()
  local c, P = 0, N.PRICE
  if N.s.nan then c = c + cost(P.nan) end
  for _, k in ipairs(Fam.kids) do c = c + (k.sch == 2 and cost(P.priv) or k.sch == 3 and cost(P.board) or 0) + (k.tut and cost(P.tut) or 0) end
  return c
end
local base = Fam.weekCost
function Fam.weekCost() local c = base(); return (c > 0 and max(1, round(c * Civic.here())) or 0) + N.cost() end

-- ================================================================ the moves
local function say(k, s) V.err = k.n .. ': ' .. s end
function N.hire()
  if N.s.nan then App.tx(function() N.s.nan = nil end); V.err = L('Няня ушла, забрав зонтик. Дети притихли, но ненадолго.', 'The nanny left with her umbrella. The children went quiet, but not for long.'); return true end
  if not little() then V.err = L('Няню зовут к детям до двенадцати лет.', 'A nanny is for children under twelve.'); return false end
  if K.need(V.person, cost(N.PRICE.nan) * 2) then return false end
  local n = V.Foe.somebody(nil, true)
  App.tx(function() N.s.nan = { n = n, d = now() } end)
  V.err = n .. L(' пришла с зонтиком и сразу всех построила. Даже вас.', ' came with an umbrella and at once lined everybody up. You too.'); return true
end
function N.school(k, s)
  local a = Fam.kidAge(k)
  if a < 7 or a > 17 then say(k, a < 7 and L('в школу берут с семи лет.', 'school starts at seven.') or L('школьные годы прошли.', 'the school years are over.')); return false end
  if k.away then say(k, L('живёт уже отдельно.', 'already lives apart.')); return false end
  local price = s == 2 and cost(N.PRICE.priv) or s == 3 and cost(N.PRICE.board) or 0
  if price > 0 and K.need(V.person, price * 4) then return false end
  App.tx(function() k.sch = s > 1 and s or nil; k.edu = max(k.edu or 1, 2) end)
  say(k, s == 3 and L('уехал чемодан, в нём ребёнок и варенье. Домой по праздникам.', 'a suitcase has left, with a child and some jam. Home on holidays.') or s == 2 and L('форма с гербом, герб с гусем. За гуся доплата.', 'a uniform with a crest, the crest has a goose. The goose is extra.') or L('обычная школа, зато до неё бегом пять минут.', 'the common school, but it is a five-minute run.'))
  return true
end
function N.tutor(k)
  local a = Fam.kidAge(k)
  if not k.tut and (a < 6 or a > 18 or k.away) then say(k, L('репетитор нужен с шести до восемнадцати.', 'a tutor is for ages six to eighteen.')); return false end
  if not k.tut and K.need(V.person, cost(N.PRICE.tut) * 2) then return false end
  App.tx(function() k.tut = not k.tut and 1 or nil end)
  say(k, k.tut and L('репетитор строг и ест печенье.', 'the tutor is strict and eats the biscuits.') or L('репетитор уволен, печенье цело.', 'the tutor is gone, the biscuits are safe.')); return true
end
function N.canUni(k) local a = Fam.kidAge(k); return a >= 17 and a <= 27 and (k.edu or 1) >= 2 and (k.edu or 1) < 4 and not k.uni end
-- 1 the state university asks for brains, 2 the dear one for brains and money, 3 the same without brains: money is enough
function N.study(k, how)
  N.fit(k)
  if not N.canUni(k) then say(k, L('сейчас поступать рано или поздно.', 'it is too early or too late to enter.')); return false end
  local n = cost(how == 1 and N.PRICE.uni or how == 2 and N.PRICE.dear or N.PRICE.gift)
  if how < 3 and k.st[4] < (how == 1 and 5 or 6) then say(k, how == 1 and L('не прошёл конкурс: нужен ум от 5. Помогут репетитор и дорогой университет.', 'did not pass: intellect 5 is needed. A tutor or a dear university may help.') or L('приняли бы с умом от 6. Или с новым корпусом для университета.', 'they would take intellect 6. Or a new building for the university.')); return false end
  if K.need(V.person, n) then return false end
  App.tx(function() V.person.cash = V.person.cash - n; k.uni = { k = how == 1 and 1 or 2, y = V.year + 5 }; k.away, k.sch, k.tut = true, nil, nil; k.bond = min(100, k.bond + 6); V.log(L('Семья', 'Family'), k.n .. (how == 1 and L(': поступление в университет.', ': accepted by the university.') or L(': учёба среди детей министров.', ': studies among the children of ministers.'))) end)
  say(k, how == 3 and L('приняли без экзамена. Новый корпус назовут вашей фамилией, с ошибкой.', 'accepted with no exam. The new building will bear your name, misspelt.') or L('пять лет учёбы, и письма с просьбой о варенье.', 'five years of study, and letters asking for jam.'))
  return true
end
function N.give(k)
  local p = V.person; local n = K.part(0.1, 10, 50000)
  if (k.gift or -99) > now() - 60 then say(k, L('деньги уже были недавно. Избалуете.', 'there was money not long ago. You will spoil them.')); return false end
  if K.need(p, n) then return false end
  App.tx(function() p.cash = p.cash - n; k.cash = (k.cash or 0) + n; k.gift = now(); k.bond = min(100, k.bond + 7) end)
  say(k, L('перевод получен, ', 'the money has arrived, ') .. V.dollars(n) .. L('. Эти деньги останутся в семье.', '. It stays in the family.')); return true
end

-- ================================================================ pages
local function kid(a) return Fam.kids[a.k or 0] or { n = a.n or '?', bond = 50, st = { 5, 5, 5, 5, 5, 5 } } end
local function near(a, n) local k = kid(a); k.bond = clamp((k.bond or 50) + n, 0, 100) end
local function pay(p, n) if K.need(p, n) then return false end; p.cash = p.cash - n; return true end
page('kn_nan', {'Няня учит считать','The nanny teaches counting'}, {'Дома тихо. На ковре {g} карты, спички и три пуговицы от вашего пальто. Няня говорит, что это арифметика.','The house is quiet. On the rug there are cards, matches and three buttons off your coat. The nanny says it is arithmetic. {n} is winning.'}, {
  { {'Сесть четвёртым','Make it four'}, function(p, a) near(a, 7); N.lift(kid(a), 6); return {'Вы проиграли пуговицы, часы и право на кресло. Зато {n} теперь считает быстрее вас.','You lost the buttons, your watch and the right to the armchair. But {n} now counts faster than you do.'} end, { mood = 8 } },
  { {'Попросить настоящую арифметику','Ask for proper arithmetic'}, function(p, a) N.lift(kid(a), 4); return {'Няня вздохнула и достала учебник. Под обложкой учебника были карты, но потом и учебник.','The nanny sighed and took out a textbook. Inside the cover there were cards, but later a textbook too.'} end } })
page('kn_spoon', {'Семь ложек','Seven spoons'}, {'Было двенадцать серебряных ложек, стало семь. Няня смотрит в потолок. {n} смотрит на няню.','There were twelve silver spoons and now there are seven. The nanny looks at the ceiling. {n} looks at the nanny.'}, {
  { {'Обыскать нянин сундук','Search the nanny\'s trunk'}, function(p, a) N.s.nan = nil; return {'В сундуке пять рисунков {g} и ни одной ложки. Ложки нашлись в песочнице, а няня уже ушла. С гордо поднятым зонтиком.','In the trunk were five drawings by {n} and no spoons. The spoons turned up in the sandpit, but the nanny had left. With her umbrella held high.'} end, { stress = 6 } },
  { {'Спросить ребёнка','Ask the child'}, function(p, a) near(a, 6); return {'{n} {закопал|закопала} их в саду: там вырастет ложечное дерево. Полили вместе.','{n} had buried them in the garden to grow a spoon tree. You watered it together.'} end, { mood = 10 } } })
page('kn_snob', {'Приглашён граф','The count is coming'}, {'{n} просит вас не приходить на школьный праздник. Там будут родители с гербами, а у вас «слишком честные ботинки».','{n} asks you not to come to the school party. There will be parents with crests, and your boots are "too honest".'}, {
  { {'Прийти в этих ботинках','Come in those very boots'}, function(p, a) if K.try(5, 30) then near(a, 10); N.lift(kid(a), 2); return {'Граф спросил, кто шил. Ботинки обсуждали весь вечер. {n} {держал|держала} вас под руку.','The count asked who had made them. The boots were the talk of the evening. {n} held your arm all night.'} end; near(a, -8); return {'Вы поскользнулись и увезли с собой скатерть. С графом, который за неё держался.','You slipped and took the tablecloth with you. And the count, who was holding on to it.'} end },
  { {'Купить новые · {m}','Buy new ones · {m}'}, function(p, a) if not pay(p, a.v or 30) then return false end; near(a, 3); N.lift(kid(a), 5); return {'Ботинки жали, но сияли. {n} {понял|поняла}, как делаются знакомства, и это немного грустно.','The boots pinched but shone. {n} learned how acquaintances are made, which is a little sad.'} end },
  { {'Остаться дома','Stay at home'}, function(p, a) near(a, -6); return {'Вечером {n} {принёс|принесла} вам пирожное в кармане. Помятое, но своё.','In the evening {n} brought you a cake in a pocket. Squashed, but from the heart.'} end, { mood = -6 } } })
page('kn_night', {'Окно второго этажа','A first-floor window'}, {'Телеграмма из пансиона: {n} {пропал|пропала} ночью вместе с простынёй. Утром звонят в дверь. На пороге простыня, в простыне {n}: «Я {соскучился|соскучилась}».','A telegram from the boarding school: {n} vanished in the night with a bedsheet. In the morning the doorbell rings. On the step is the sheet, and in it {n}: "I missed you."'}, {
  { {'Оставить дома насовсем','Keep them home for good'}, function(p, a) local k = kid(a); k.sch = nil; near(a, 18); return {'Директор прислал счёт за простыню и вздох облегчения.','The headmaster sent a bill for the sheet and a sigh of relief.'} end, { mood = 12 } },
  { {'Накормить и отвезти обратно','Feed them and take them back'}, function(p, a) near(a, -5); N.lift(kid(a), 2); return {'Ехали молча. На перроне {n} {сказал|сказала}: «Простыню оставь себе». Вы оставили.','You travelled in silence. On the platform {n} said: "Keep the sheet." You did.'} end, { stress = 6 } } })
page('kn_gift', {'Дарование','A gift'}, {'Учитель бежит за вами три квартала. У {g} талант. Он не знает, к чему, но стены трясутся.','A teacher has run after you for three blocks. {n} has a talent. He does not know what for, but the walls shake.'}, {
  { {'Оплатить занятия · {m}','Pay for lessons · {m}'}, function(p, a) if not pay(p, a.v or 20) then return false end; local k = N.fit(kid(a)); local j = N.best(k); N.lift(k, j); N.lift(k, j); return {'Через полгода стены устояли, а талант окреп. Соседи теперь просят билеты.','In half a year the walls held and the talent grew. The neighbours now ask for tickets.'} end },
  { {'Учить самому, по вечерам','Teach them yourself, evenings'}, function(p, a) local k = N.fit(kid(a)); N.lift(k, N.best(k)); near(a, 6); return {'Вы выучили больше, чем {n}. Но вместе, и это было главное.','You learned more than {n} did. But together, and that was the point.'} end, { energy = -16 } },
  { {'Пусть просто растёт','Let them simply grow'}, function(p, a) near(a, 3); return {'Талант обиделся и ушёл в свист. Зато какой свист.','The talent took offence and went into whistling. But what whistling.'} end } })
page('kn_fight', {'Синяк','A black eye'}, {'У {g} синяк, а у сына начальника полиции два. «Он сказал, что ты никто. Я {сказал|сказала}, что у тебя хотя бы есть я».','{n} has a black eye, and the son of the police chief has two. "He said you are nobody. I said that at least you have me."'}, {
  { {'Молча приложить ложку','Press a cold spoon to it'}, function(p, a) near(a, 12); N.lift(kid(a), 1); return {'Ложка нагрелась, вы нет. Потом долго сидели рядом.','The spoon grew warm, you stayed cool. Then you sat side by side for a long time.'} end, { mood = 10 } },
  { {'Отвести извиняться','Take them to apologise'}, function(p, a) near(a, -6); N.lift(kid(a), 5); K.fame(3); return {'{n} {извинился|извинилась} так вежливо, что начальник полиции встал.','{n} apologised so politely that the police chief stood up.'} end } })
page('kn_talk', {'«А мы богатые?»','"Are we rich?"'}, {'{n} спрашивает за ужином: «А мы богатые или бедные?» Все перестали жевать. Вилка упала сама.','{n} asks at dinner: "Are we rich or poor?" Everybody stopped chewing. A fork fell by itself.'}, {
  { {'Показать расходную книгу','Show the account book'}, function(p, a) N.lift(kid(a), 4); near(a, 4); return {'{n} {читал|читала} её два вечера и {нашёл|нашла} ошибку. В вашу пользу, к сожалению, уже прошлогоднюю.','{n} read it for two evenings and found a mistake. In your favour, but sadly last year\'s.'} end },
  { {'«Мы весёлые»','"We are merry"'}, function(p, a) near(a, 8); return {'Ответ приняли. Теперь {n} так и пишет в анкетах.','The answer was accepted. {n} now writes it on forms.'} end, { mood = 8 } } })
-- grown up
page('kn_wed', {'Две семьи за одним столом','Two families at one table'}, {'{n} {женится|выходит замуж}. Имя: {s}. Новая родня уже спорит с вашей, кто платит за гуся.','{n} is getting married, to {s}. The new relations are already arguing with yours about who pays for the goose.'}, {
  { {'Оплатить всё · {m}','Pay for everything · {m}'}, function(p, a) if not pay(p, a.v or 40) then return false end; near(a, 14); V.Clan.honour(3); return {'Гусь сбежал во время тоста, и это стало семейной легендой. Гуляли два дня.','The goose escaped during the toast and became a family legend. They danced for two days.'} end, { mood = 16 } },
  { {'Подарить то, что в доме есть','Give something from the house'}, function(p, a) near(a, 7); return {'Вы подарили часы, которые спешат. Теперь молодые везде первые.','You gave them the clock that runs fast. Now the couple is first everywhere.'} end, { mood = 10 } },
  { {'«Я против»','"I object"'}, function(p, a) near(a, -25); V.Clan.honour(-2); return {'В зале стало тихо. Свадьбу сыграли, вас посадили за детский стол.','The hall fell silent. The wedding went on, and you were put at the children\'s table.'} end, { stress = 8 } } })
page('kn_grand', {'Вас повысили','You have been promoted'}, {'{n} держит свёрток. Свёрток держит вас за палец. Имя: {s}. Теперь вы на одно поколение важнее.','{n} is holding a bundle. The bundle is holding your finger. The name is {s}. You are now one generation more important.'}, {
  { {'Открыть счёт на имя внука · {m}','Open an account for the child · {m}'}, function(p, a) if not pay(p, a.v or 30) then return false end; local k = kid(a); k.cash = (k.cash or 0) + fl((a.v or 30) * 1.5); near(a, 10); return {'Через двадцать лет там будет состояние. Или на один велосипед, смотря по эпохе.','In twenty years it will be a fortune. Or one bicycle, depending on the times.'} end, { mood = 14 } },
  { {'Спеть колыбельную','Sing a lullaby'}, function(p, a) near(a, 8); return {'Уснули все, кроме свёртка. Он дослушал и попросил ещё.','Everybody fell asleep except the bundle. It heard you out and asked for more.'} end, { mood = 18, stress = -10 } } })
page('kn_loan', {'Звонок среди ужина','A call during dinner'}, {'{n} говорит, что всё хорошо. Потом ещё раз, что всё хорошо. Потом называет сумму: {m}.','{n} says everything is fine. Then says again that everything is fine. Then names a sum: {m}.'}, {
  { {'Дать и не спрашивать','Give it and ask nothing'}, function(p, a) if not pay(p, a.v or 40) then return false end; near(a, 12); local k = kid(a); if dice(100) <= 55 then k.cash = (k.cash or 0) + fl((a.v or 40) * 0.5); k.r = min(4, (k.r or 1) + 1); return {'Через год {n} {прислал|прислала} открытку с новым адресом. Адрес в хорошем районе.','A year later {n} sent a card with a new address. It is in a good district.'} end; return {'Деньги ушли в дирижабль друга. Дирижабль тоже ушёл, по ветру.','The money went into a friend\'s airship. The airship went too, with the wind.'} end },
  { {'Приехать и разобраться вместе','Come and sort it out together'}, function(p, a) near(a, 9); if K.try(4, 30) then return {'Вы нашли третью бутылку чернил в списке расходов и двух лишних друзей. Хватило своих.','In the list of expenses you found a third bottle of ink and two unnecessary friends. Their own money was enough.'} end; local n = min(p.cash, fl((a.v or 40) / 2)); p.cash = p.cash - n; return L('Разобрались, но часть долга пришлось закрыть вам: ', 'It was sorted out, but you had to cover a part of the debt: ') .. V.dollars(n) .. '.' end, { energy = -14 } },
  { {'«Ты уже взрослый человек»','"You are a grown person"'}, function(p, a) near(a, -14); local k = kid(a); if dice(2) == 1 then N.lift(k, 2); return {'{n} {выкарабкался|выкарабкалась}. И теперь рассказывает всем, что без вашей помощи.','{n} climbed out of it. And now tells everybody it was without your help.'} end; k.r = max(1, (k.r or 1) - 1); return {'Трубку повесили тихо. Это хуже, чем громко.','The receiver was put down quietly. That is worse than loudly.'} end } })
page('kn_firm', {'Семейное дело','A family business'}, {'{n} кладёт на стол чертёж, смету и любимую чашку: так серьёзно ещё не было. «Нужно {m}. Половина дела твоя».','{n} puts a plan, an estimate and a favourite cup on the table: it has never been this serious. "I need {m}. Half of it will be yours."'}, {
  { {'Вложить деньги','Put the money in'}, function(p, a) if not pay(p, a.v or 100) then return false end; local k = N.fit(kid(a)); near(a, 10); V.Stake.found(a.n, a.f, a.v or 100, 50, 25 + k.st[4] * 6 + k.st[2] * 2 + dice(20), true); return {'Вывеску рисовали всей семьёй. Половина букв смотрит влево, зато от души. Доля в «Делах», «Доли».','The whole family painted the sign. Half of the letters face left, but it is heartfelt. Your share is under Affairs, Shares.'} end },
  { {'Найти в смете ошибку','Find the mistake in the estimate'}, function(p, a) if K.try(4, 25) then near(a, 6); N.lift(kid(a), 4); return {'Забыли посчитать крышу. Дело отложили, вам сказали спасибо, дождю тоже.','They had forgotten the roof. The plan was put off, and both you and the rain were thanked.'} end; near(a, -5); return {'Вы нашли ошибку, но это была дата. {n} {ушёл|ушла} с чашкой.','You found a mistake, but it was the date. {n} left with the cup.'} end },
  { {'Отказать','Refuse'}, function(p, a) near(a, -10); return {'Чашку забрали. Чертёж остался, он красивый.','The cup was taken away. The plan stayed; it is beautiful.'} end } })
page('kn_proud', {'Чужой разговор в трамвае','Overheard on the tram'}, {'Двое в трамвае хвалят кого-то: умный человек, и руки золотые. Вы слушали три остановки, пока не поняли: это про {v}.','Two people on the tram are praising somebody: clever, with golden hands. It took you three stops to realise they mean {n}.'}, {
  { {'«Это мой ребёнок!»','"That is my child!"'}, function(p, a) near(a, 5); K.fame(3); return {'Вам уступили место, окно и половину пирога.','They gave you a seat, the window and half a pie.'} end, { mood = 20 } },
  { {'Промолчать и проехать свою','Say nothing and miss your stop'}, {'Доехали до конечной. Впервые не жалко.','You rode to the terminus. For once you did not mind.'}, { mood = 16, stress = -12 } } })
-- after the change
page('kn_share', {'Делёж','The division'}, {'Поминки ещё не кончились, а {n} уже меряет шагами гостиную. «Родитель был общий. Я хочу свою часть: {m}».','The wake is not over yet, but {n} is already pacing out the sitting room. "We had the same parent. I want my part: {m}."'}, {
  { {'Отдать честную долю','Give a fair share'}, function(p, a) if not pay(p, min(p.cash, a.v or 50)) then return false end; V.Clan.honour(10); Know.addContact(a.n, L('родня', 'family'), W.S(V.hero) or 1, 70); return {'Обнялись. Шкаф решили не пилить, хотя пила уже была принесена.','You embraced. It was decided not to saw the wardrobe in half, though the saw had been brought.'} end, { mood = 10 } },
  { {'Отдать фикус и треть','Give the plant and a third'}, function(p, a) if not pay(p, min(p.cash, fl((a.v or 50) / 3))) then return false end; if K.try(5, 20) then V.Clan.honour(2); return {'Фикус оказался любимым. Про остальное больше не вспоминали.','The plant turned out to be the favourite. The rest was never mentioned again.'} end; V.Clan.honour(-4); return {'Фикус вернули по почте. Без открытки.','The plant came back by post. There was no card.'} end },
  { {'«По бумагам всё моё»','"On paper it is all mine"'}, function(p, a) V.Clan.honour(-12); if dice(100) <= 40 then local n = min(p.cash, fl((a.v or 50) * 1.2)); p.cash = p.cash - n; return L('Бумаги проверил суд. С издержками вышло дороже честной доли: ', 'A court looked at the papers. With costs it came to more than a fair share: ') .. V.dollars(n) .. '.' end; return {'Бумаги и правда были в порядке. {n} {перешёл|перешла} на другую сторону улицы, навсегда.','The papers were in order indeed. {n} crossed to the other side of the street, for good.'} end, { stress = 10 } } }, true)
page('kn_widow', {'Две чашки','Two cups'}, {'Утром вы по привычке поставили две чашки. Дом, дети, счета и чужие недоделанные дела теперь на вас.','In the morning you put out two cups by habit. The house, the children, the bills and somebody else\'s unfinished business are yours now.'}, {
  { {'Выпить обе','Drink both'}, {'Чай был крепкий. Потом вы встали и пошли чинить крышу, потому что кто-то должен.','The tea was strong. Then you got up and went to mend the roof, because somebody had to.'}, { stress = -10, energy = 10 } },
  { {'Убрать вторую в буфет','Put the second one away'}, {'Она стоит за стеклом, ручкой к вам. Жизнь пошла дальше, немного боком.','It stands behind the glass, its handle towards you. Life went on, a little sideways.'}, { mood = 6 } } }, true)
page('kn_far', {'Наследник с вокзала','The heir from the station'}, {'Нотариус искал вас два года. Вы родня человеку, о котором не слышали: {s}. В руках у вас ключ, под ногами кот, и кот прилагается.','A notary spent two years looking for you. You are related to a person you never heard of: {s}. There is a key in your hand and a cat at your feet, and the cat comes with it.'}, {
  { {'Почесать кота','Scratch the cat'}, {'Кот принял вас в семью. Нотариус вычеркнул строчку «возражения».','The cat accepted you into the family. The notary crossed out the line "objections".'}, { mood = 14 } },
  { {'Спросить, каким был тот человек','Ask what that person was like'}, function() if V.Odds then V.Odds.xp(12) end; return {'Нотариус снял очки. Рассказ вышел длиннее завещания и лучше.','The notary took off his glasses. The story was longer than the will, and better.'} end } }, true)

-- ================================================================ time
local function push(k, i, o)
  local q = Fam.kids[i]; local a = { n = q.n, f = q.f and true or false, k = i }
  for x, v in pairs(o or {}) do a[x] = v end
  if a.v then a.m = V.dollars(a.v) end
  if K.push(k, a) then N.s.last = k; return true end
end
local SAVE = { 70, 200, 620, 2200 } -- what a grown child puts aside in a year, by rank
local function year(k, i)
  N.fit(k); local a = Fam.kidAge(k)
  if k.uni and V.year >= k.uni.y then k.edu, k.dear = 4, k.uni.k == 2 or nil; k.uni = nil; k.r = max(k.r or 1, k.dear and 2 or 1); V.log(L('Семья', 'Family'), k.n .. L(': диплом получен.', ': a degree.')) end
  if a >= 6 and a <= 18 and not (k.away and not k.sch) then
    local d = function(n, j) if dice(100) <= n then N.lift(k, j) end end
    if k.sch == 2 then d(48, 4); d(40, 5) elseif k.sch == 3 then d(45, 4); d(45, 2); k.bond = max(0, k.bond - 4) elseif (k.edu or 1) >= 2 then d(22, 4) end
    if k.tut then if k.craft and dice(2) == 1 then k.lv = min(60, (k.lv or 5) + 6) else d(60, 4) end end
    if k.bond >= 70 then d(18, dice(6)) end
  end
  if a >= 18 and k.away and not k.uni then
    k.r = k.r or 1
    local top = min(4, (k.edu or 1) + 1)
    if k.r < top and dice(100) <= 5 + k.st[4] + k.st[2] + (k.dear and 8 or 0) + (k.ch == 'work' and 5 or 0) then k.r = k.r + 1; V.log(L('Семья', 'Family'), k.n .. ': ' .. N.job(k) .. '.')
    elseif k.r > 1 and dice(100) <= 5 then k.r = k.r - 1 end
    k.cash = min(2000000, round((k.cash or 0) * 1.03 + SAVE[k.r] * (k.dear and 1.5 or 1)))
    if not k.sp and a >= 20 and a <= 50 and dice(100) <= 16 then local n, f = V.Foe.somebody(nil, not k.f); k.sp = { n = n, f = f, by = V.year - a + dice(7) - 4 }; N.s.due = { 'kn_wed', i, n } end
    if k.sp and #(k.gk or {}) < 4 and a >= 21 and (k.f and a or V.year - k.sp.by) <= 43 and dice(100) <= 22 then
      local f = dice(2) == 1; local n = Fam.freeName(f, dice(8)); k.gk = k.gk or {}; k.gk[#k.gk + 1] = { n = n, f = f, b = now(), by = V.year, m = V.current(), d = min(28, V.day) }; N.s.due = { 'kn_grand', i, n }
    end
  end
end
local function week(p)
  if not p.alive then return end
  local s = N.s
  if s.nan and not little() then s.nan = nil; V.log(L('Семья', 'Family'), L('Няня посмотрела на детей, сказала «готово» и ушла.', 'The nanny looked at the children, said "done" and left.')) end
  for _, k in ipairs(Fam.kids) do
    if k.sch and (Fam.kidAge(k) > 17 or k.away) then k.sch = nil end
    if k.tut and (Fam.kidAge(k) > 18 or k.away) then k.tut = nil end
    if s.nan and not k.away and k.bond < 45 then k.bond = k.bond + 1 end
  end
  -- nobody teaches on credit for long
  if N.cost() > 0 and p.cash < 1 then s.bad = (s.bad or 0) + 1 else s.bad = nil end
  if (s.bad or 0) >= 3 then s.bad, s.nan = nil, nil; for _, k in ipairs(Fam.kids) do k.sch, k.tut = nil, nil end; V.log(L('Семья', 'Family'), L('Денег на няню и школу нет. Детей вернули домой вместе со счетами.', 'There is no money for the nanny and the school. The children came home together with the bills.')) end
  if s.share then local q = s.share; if K.push('kn_share', { n = q.n, f = q.f and true or false, v = max(5, fl(p.cash / q.d)), m = V.dollars(max(5, fl(p.cash / q.d))) }) then s.share = nil end; return end
  if s.hello then local q = s.hello; if K.push(q[1], { s2 = q[2] }) then s.hello = nil end; return end
  if #Fam.kids == 0 or not K.free(18) then return end
  if s.due then local q = s.due; s.due = nil; if Fam.kids[q[2]] then local v = q[1] == 'kn_wed' and K.part(0.08, 25, 20000) or K.part(0.04, 15, 10000); push(q[1], q[2], { s2 = q[3], v = v }) end; return end
  if now() < (s.next or 0) or dice(3) > 1 then return end
  local can = {}
  local function add(k, i, o) if k ~= s.last then can[#can + 1] = { k, i, o } end end
  for i, k in ipairs(Fam.kids) do
    N.fit(k); local a = Fam.kidAge(k)
    if s.nan and a >= 3 and a < 12 and not k.away then add('kn_nan', i); if a < 9 then add('kn_spoon', i) end end
    if k.sch == 2 then add('kn_snob', i, { v = cost(26) }) elseif k.sch == 3 then add('kn_night', i) end
    if a >= 8 and a <= 16 and not k.away then add('kn_gift', i, { v = cost(20) }); add('kn_fight', i); add('kn_talk', i) end
    if a >= 20 and k.away and not k.uni then
      if p.cash >= 60 then add('kn_loan', i, { v = K.part(0.12, 20, 30000) }) end
      if a >= 23 and p.cash >= 200 and V.Stake.room() and not k.firm then add('kn_firm', i, { v = K.part(0.3, 100, 60000) }) end
      if (k.r or 1) >= 3 then add('kn_proud', i) end
    end
  end
  local e = can[1] and can[dice(#can)]
  if e and push(e[1], e[2], e[3]) then s.next = now() + 70 + dice(90); if e[1] == 'kn_firm' then Fam.kids[e[2]].firm = 1 end end
end

-- ================================================================ who goes on
-- children by age first, then the one who shared the house; a person with nobody leaves everything to a stranger of the same blood
function Fam.next()
  local out = Fam.heirs()
  local q = Fam.p; if q and q.st >= 2 and V.year - q.by < 82 then out[#out + 1] = 'sp' end
  if #out == 0 then out[1] = 'far' end
  return out
end
local function distant(old)
  local h = hash(old.name) + V.year; local f = h % 2 == 0
  return { n = Fam.freeName(f, h % 8 + 1), f = f, age = 18 + h % 12, st = N.mate({ n = old.name .. h }), craft = h % 20 + 1 }
end
N.distant = distant
function Fam.continueAs(i)
  local old = V.person
  local k, q = Fam.kids[i], Fam.p
  if not old or old.alive or not (k or i == 'sp' and q or i == 'far') then return false end
  return App.tx(function()
    local years, p = 0, nil
    local at = old.homeCid and old.homeCid > 0 and old.homeCid or old.home
    if k then
      N.fit(k)
      local skip = max(0, 16 * 365 + 4 - (now() - k.b)); years = fl(skip / 365)
      if skip > 0 then
        local y0 = V.year
        local d, m, y = V.future(skip)
        V.day = d; V.date(m); V.year = y; V.elapsed = now() + skip
        for yy = y0 + 1, y do App.emit('year_end', yy) end
      end
    end
    local far = i == 'far' and distant(old)
    local age = k and Fam.kidAge(k) or far and far.age or V.year - q.by
    local sur = Fam.surname
    local st, fem = {}, k and k.f or far and far.f or not k and not far and q.f
    local from = k and k.st or far and far.st or N.mate(q)
    for j = 1, 6 do st[j] = clamp(from[j], 2, 9) end
    local crafts, work = {}, k and (k.away and max(0, age - 18) or 0) or max(0, age - 20)
    local c = k and (k.craft or work > 0 and ({ 4, 2, 5, 11, 9, 14 })[N.best(k)]) or far and far.craft or i == 'sp' and (q.craft or 8)
    if c then crafts[c] = clamp((k and k.lv or 14) + work * 3, 5, 80) end
    local share = k and 0.8 or far and 0.5 or 0.9
    local cash = max(6, fl(old.cash * share)) + (k and k.cash or 0)
    p = {
      name = (k and k.n or far and far.n or q.n:match('^%S+')) .. ' ' .. sur(old.name, fem), sex = fem and 2 or 1, age = age, m = k and k.m or 7, day = k and k.d or 1, birthY = k and k.by or V.year - age,
      stats = st, home = at, startCid = W.S(V.hero) or old.home, familyTier = old.cash >= 400 and 3 or old.cash >= 80 and 2 or 1,
      edu = k and ((k.uni and 3) or k.edu or 1) or st[4] >= 7 and 3 or 2, cash = cash, chronic = 0, housing = 'none', homeCid = 0, health = clamp(96 - max(0, age - 35), 55, 96), energy = 85, satiety = 75,
      mood = 50, stress = 20, happy = 60, illness = 0, sleepDebt = 0, rations = 2, meds = 0, bagType = max(1, old.bagType or 1), tent = old.tent,
      skills = { work = 10 + min(40, work * 3), nav = 10, drive = 0, count = st[4] * 4 }, crafts = crafts, travel = 0, alive = true,
      weeksExp = work * 40, hasRec = not k or k.bond >= 60 or work > 3, rentDebt = 0, traits = {}, noKin = true, look = k and V.Face.kid(k) or nil,
    }
    -- The estate stays: houses, firms, things. Debts, the job, court cases and office die with the one who is gone
    local homes, flats, bag, dead = Items.ownedHome, Items.flats, Items.bag, V.Under and V.Under.deadNpcs
    for _, n in ipairs({ 'edu_law', 'politics', 'underworld', 'jobs_career', 'items_housing', 'time_week' }) do
      local m = App.mods[n]
      if m then
        if m.reset then m.reset() elseif m.unpack then m.unpack(nil) end
        if m.setExtra then m.setExtra({}) end
        V.Scene.shut(); App.coldDrop()
      end
    end
    Items.ownedHome, Items.flats, Items.bag = homes, flats, bag
    if dead then V.Under.deadNpcs = dead end
    local keep = i == 'sp' and 0.8 or 0.5
    for _, o in ipairs(Know.contacts) do o.trust = max(12, fl((o.trust or 14) * keep)) end
    local s = { next = now() + 60 }
    local kin, kids, mate, kn = {}, {}, nil, Fam.kids
    if i == 'sp' then
      kids = kn; for _, o in ipairs(kids) do N.fit(o); V.Face.kid(o) end
      s.nan = N.s.nan; s.hello = { 'kn_widow' }
    elseif k then
      if q and V.year - q.by < 80 then kin[1] = { n = q.n, f = q.f, by = q.by }; p.noKin = false; at = q.cid; p.home = at end
      local first
      for j, o in ipairs(kn) do
        if j ~= i then
          local name = o.n .. ' ' .. sur(old.name, o.f)
          local c2 = Know.addContact(name, o.f and L('сестра','sister') or L('брат','brother'), at, 0); c2.trust = clamp(40 + fl(o.bond / 3), 40, 80)
          if Fam.kidAge(o) >= 16 and not first then first = { n = name, f = o.f } end
        end
      end
      if first and cash >= 100 then first.d = #kn; s.share = first end
      if k.sp and V.year - k.sp.by < 85 then mate = { n = k.sp.n, f = k.sp.f, by = k.sp.by, cid = at, love = 70, st = 3, seen = now(), craft = dice(20) } end
      for _, o in ipairs(k.gk or {}) do kids[#kids + 1] = { n = o.n, f = o.f, b = o.b, by = o.by, m = o.m, d = o.d, bond = 60, edu = fl((now() - o.b) / 365) >= 7 and 2 or 1, done = fl((now() - o.b) / 365) } end
    else s.hello = { 'kn_far', old.name } end
    local gen = Fam.gen + (i == 'sp' and 0 or 1)
    Fam.p, Fam.kids, Fam.kin, Fam.due, Fam.want, Fam.gap, Fam.gen = mate, kids, kin, nil, false, now() + 30, gen
    N.s = s
    Scene.q = {}
    V.person = p
    -- life goes on where the family lived
    if W.Cities()[at] and not W.Cities()[at].ghost then V.hero = W.cityHex(at) end
    p.start = V.hero; p.startCid = W.S(V.hero) or at
    V.sel, V.center = V.hero, V.hero
    V.hour, V.minute, V.layerKey = 8, 0, nil
    W.updateRoutes()
    Items.syncHousing()
    local who = i == 'sp' and L('Супруг: ', 'Spouse: ') or far and L('Дальняя родня: ', 'A distant relation: ') or L('Родитель: ', 'Parent: ')
    if V.Past then
      V.Past.before = { { p.birthY, who .. old.name .. (k and L('. Детство прошло в этом же доме.', '. Childhood was spent in this very house.') or '.') }, { V.year, L('Наследство: ', 'Inheritance: ') .. V.dollars(p.cash) .. L(', жильё и дела семьи.', ', the homes and businesses of the family.') } }
      V.Past.life, V.Past.seen, V.Past.freed = {}, {}, nil
      V.Past.add(L('Дальше без человека по имени ', 'Life goes on without ') .. old.name .. '.', true)
    end
    if V.Politics and V.Politics.addFame then V.Politics.addFame(p.startCid, 6 + (k and k.dear and 6 or 0)) end
    V.log(L('Новая глава','A new chapter'), p.name .. L(', ', ', ') .. age .. L(' л. Жизнь продолжается.', ' y. Life goes on.') .. (years > 0 and L(' Прошло лет: ', ' Years passed: ') .. years .. '.' or ''))
    if V.Dream then V.Dream.heir() end
    if V.Mogul then V.Mogul.heir() end
    if V.Pal then V.Pal.heir(old.name) end
    if V.Clan then V.Clan.heir(old) end
    for _, n in ipairs({ 'Goal', 'Temper', 'Secret', 'Fork', 'Opus', 'Dare', 'Heist', 'Axe', 'Stake' }) do if V[n] and V[n].heir then V[n].heir(old) end end
    if k then V.Temper.give(k.ch) end
    if work > 0 and p.startCid then V.Jobs.begin(p, p.startCid, 75) end
    if V.Story then V.Story.goal, V.Story.goalDone = 0, false; if not V.noStory then V.Story.start('legacy', p.startCid) end end
    V.nav, V.err = {}, nil
    V.screen = V.Story and V.Story.pending and 'story' or 'place'
    return true
  end)
end

-- ================================================================ screens
local EDU = { {'учится дома','taught at home'}, {'ходит в школу','goes to school'}, {'училище','college'}, {'университет','university'} }
local GROWN = { {'без школы','no school'}, {'школа','school'}, {'училище','college'}, {'университет','university'} }
function N.learning(k)
  if k.uni then return k.uni.k == 2 and L('дорогой университет, до ', 'a dear university, until ') .. k.uni.y or L('университет, до ', 'university, until ') .. k.uni.y end
  if k.sch then return k.sch == 2 and L('частная школа', 'a private school') or L('пансион', 'a boarding school') end
  return T((k.away or Fam.kidAge(k) >= 18) and GROWN[k.edu or 1] or EDU[k.edu or 1])
end
local function stats(k, y)
  local names = Hero.statNames()
  for j = 1, 6 do
    local x, yy = 16 + (j - 1) % 2 * 232, y + fl((j - 1) / 2) * 26
    V.text(x, yy, names[j], 136, 16); V.box(x + 138, yy + 5, 62, 10); V.ink(x + 140, yy + 7, fl(58 * k.st[j] / 10), 6); V.bold(x + 206, yy, tostring(k.st[j]), 20, 16)
  end
  return y + 84
end
local function home() local p = V.person; return p.housing ~= 'none' and p.homeCid == W.S(V.hero) end
local function drawKid()
  local p, k = V.person, Fam.kids[Fam.sel]
  if not k then V.screen = 'family'; return end
  N.fit(k)
  local a = Fam.kidAge(k)
  V.header(k.n .. ', ' .. a, (k.f and L('родилась ','born ') or L('родился ','born ')) .. string.format('%02d.%02d.%d', k.d or 1, k.m or 1, k.by))
  V.card(8, 68, 116, 128); V.Face.draw(12, 74, 1.08, V.Face.kid(k), a, k.bond >= 60 and 1 or k.bond < 25 and 2 or nil)
  V.text(136, 72, L('Близость ','Closeness ') .. k.bond .. '/100', 330, 18); V.box(136, 96, 330, 12); V.ink(138, 98, fl(326 * clamp(k.bond, 0, 100) / 100), 8)
  local s = k.away and a >= 18 and not k.uni and N.job(k) .. '. ' or ''
  s = s .. (a < 7 and L('Пока всё учение: ложка, лестница, слова.','For now the lessons are a spoon, stairs and words.') or L('Учёба: ','Education: ') .. N.learning(k) .. '.')
    .. (k.craft and s == '' and ' ' .. L('Тянет к делу: ','Drawn to a trade: ') .. Hero.craftName(k.craft) .. '.' or '')
    .. (k.sp and ' ' .. L('Семья: ', 'Family: ') .. k.sp.n .. (k.gk and L(', детей ', ', children ') .. #k.gk or '') .. '.' or '')
  V.wrapAt(s, 136, 116, 330, 21, 4)
  V.text(16, 204, L('Характер: ', 'Character: ') .. N.trait(k), 448, 17)
  local y = stats(k, 230)
  if k.away then
    V.btn(8, y, 464, 56, L('Написать письмо · 30 мин','Write a letter · 30 min'), function()
      if (k.day or -9) > now() - 7 then V.err = L('Письмо уже в пути.','A letter is already on its way.'); return end
      if not V.Week.spend(30) then return end
      App.tx(function() k.day = now(); k.bond = clamp(k.bond + 4, 0, 100) end)
      V.err = L('Близость +4.','Closeness +4.')
    end); y = y + 64
    if a >= 18 then
      V.btn(8, y, 464, 56, L('Послать денег · ', 'Send money · ') .. V.dollars(K.part(0.1, 10, 50000)), function() N.give(k) end); y = y + 64
      V.text(16, y, L('Своих сбережений ', 'Savings of their own ') .. V.money(k.cash or 0), 448, 18); y = y + 30
    end
  elseif k.sch ~= 3 then
    local function with(mins, en, fn)
      return function()
        if not home() then V.err = L('Дети дома, а вы в дороге.','The children are at home and you are away.'); return end
        if k.day == now() then V.err = L('На сегодня хватит: спать пора.','Enough for today: bedtime.'); return end
        if p.energy < en + 5 then V.err = L('Не хватает бодрости.','Not enough energy.'); return end
        if not V.Week.spend(mins) then return end
        App.tx(function() k.day = now(); p.energy = p.energy - en; fn() end)
      end
    end
    V.btn(8, y, 464, 56, a < 10 and L('Играть · 1 ч','Play · 1 h') or L('Погулять и поговорить · 1 ч','Walk and talk · 1 h'), with(60, 4, function()
      k.bond = clamp(k.bond + 4, 0, 100); p.stress = max(0, (p.stress or 0) - 8); p.mood = clamp((p.mood or 60) + 6, 0, 100)
      local j = dice(6); local up = dice(14) == 1 and N.lift(k, j)
      V.err = L('Близость +4, нервы -8.','Closeness +4, stress -8.') .. (up and ' ' .. Hero.statNames()[j] .. ' +1.' or '') end)); y = y + 64
    if a >= 8 then
      V.btn(8, y, 464, 56, L('Учить своему ремеслу · 2 ч','Teach your craft · 2 h'), with(120, 10, function()
        local top, lv = 8, 0
        for c, v in pairs(p.crafts or {}) do if v > lv then top, lv = c, v end end
        if k.craft ~= top then k.craft, k.lv = top, 0 end
        k.lv = min(max(5, fl(lv * 0.7)), (k.lv or 0) + 1); k.bond = clamp(k.bond + 2, 0, 100)
        V.err = Hero.craftName(top) .. ': ' .. k.lv .. '/100'
      end)); y = y + 64
    end
  end
  if not k.away or N.canUni(k) then V.btn(8, y, 464, 56, L('Воспитание и учёба  ›','Upbringing and study  ›'), V.go('upbring')); y = y + 64 end
  V.wrap(L('Если ваша жизнь закончится, можно продолжить за этого человека.','If your life ends, you can go on as this person.'), y + 4, 444, 22, 2)
  V.bottom(V.go('family'))
end
local function pick(x, y, w, on, a, b, fn) V.btn(x, y, w, 66, '', fn); V.text(x + 6, y + 10, a, w - 12, 18, true); V.text(x + 6, y + 36, b, w - 12, 16, true); if on then V.box(x + 4, y + 4, w - 8, 58); V.box(x + 5, y + 5, w - 10, 56) end end
local function drawRaise()
  local k = Fam.kids[Fam.sel]; if not k then V.screen = 'family'; return end
  N.fit(k); local P, a, wk = N.PRICE, Fam.kidAge(k), L(' в нед.', ' a week')
  V.header(L('Воспитание: ', 'Upbringing: ') .. k.n, L('на детей уходит ', 'the children cost ') .. V.dollars(Fam.weekCost()) .. wk)
  local y = 76
  V.bold(16, y, L('Няня для всех малышей', 'A nanny for all the little ones'), 448, 18)
  pick(8, y + 26, 464, N.s.nan, N.s.nan and N.s.nan.n .. L(' · отпустить', ' · let her go') or L('Нанять няню', 'Hire a nanny'), V.dollars(cost(P.nan)) .. wk .. L(' · близость не падает, супруг работает', ' · closeness holds, the spouse can work'), N.hire)
  y = y + 106
  V.bold(16, y, L('Школа с 7 до 17 лет', 'School, ages 7 to 17'), 448, 18)
  pick(8, y + 26, 150, not k.sch and (k.edu or 1) >= 2, L('Обычная', 'Common'), L('бесплатно', 'free'), function() N.school(k, 1) end)
  pick(165, y + 26, 150, k.sch == 2, L('Частная', 'Private'), V.dollars(cost(P.priv)) .. wk, function() N.school(k, 2) end)
  pick(322, y + 26, 150, k.sch == 3, L('Пансион', 'Boarding'), V.dollars(cost(P.board)) .. wk, function() N.school(k, 3) end)
  y = V.wrap(L('Частная: ум и обаяние. Пансион: ум и стойкость, но без вас близость тает.', 'Private: intellect and charm. Boarding: intellect and endurance, but closeness melts without you.'), y + 98, 444, 21, 2) + 12
  V.bold(16, y, L('Репетитор с 6 до 18 лет', 'A tutor, ages 6 to 18'), 448, 18)
  pick(8, y + 26, 464, k.tut, k.tut and L('Отказать репетитору', 'Dismiss the tutor') or L('Нанять репетитора', 'Hire a tutor'), V.dollars(cost(P.tut)) .. wk .. L(' · ум или ремесло', ' · intellect or the trade'), function() N.tutor(k) end)
  y = y + 106
  V.bold(16, y, L('Университет с 17 лет, пять лет', 'University from 17, five years'), 448, 18)
  if N.canUni(k) then
    pick(8, y + 26, 150, false, L('Обычный', 'State'), V.dollars(cost(P.uni)), function() N.study(k, 1) end)
    pick(165, y + 26, 150, false, L('Дорогой', 'Dear'), V.dollars(cost(P.dear)), function() N.study(k, 2) end)
    pick(322, y + 26, 150, false, L('Без экзамена', 'No exam'), V.dollars(cost(P.gift)), function() N.study(k, 3) end)
    V.wrap(L('Обычный: ум от 5. Дорогой: ум от 6, зато карьера быстрее. Без экзамена: корпус в подарок.', 'State: intellect 5. Dear: intellect 6, but a faster career. No exam: a building as a gift.'), y + 98, 444, 21, 2)
  else V.wrap(k.uni and L('Уже учится, до ', 'Already studying, until ') .. k.uni.y .. '.' or (k.edu or 1) >= 4 and L('Диплом на стене, немного криво.', 'The degree is on the wall, a little crooked.') or a < 17 and L('Ещё рано. Сейчас важнее школа и ум.', 'Too early. School and intellect matter now.') or L('Нужна хотя бы школа и возраст до 27 лет.', 'At least a school is needed, and an age under 27.'), y + 30, 444, 23, 2) end
  V.bottom(V.go('kid'))
end
local function drawHeir()
  local p = V.person
  if not p or p.alive then V.screen = 'place'; return end
  V.header(L('Кто продолжит', 'Who goes on'))
  local y = V.wrap(L('Дом, дела, вещи и большая часть денег останутся семье. Долги и должность уйдут. За ребёнка до 16 лет пройдут годы.',
    'The house, the firms, the things and most of the money stay in the family. Debts and office go. For a child under 16 years will pass.'), 88, 444, 23) + 10
  local l, names = Fam.next(), Hero.statNames()
  local a, b = V.pager(640, #l, 4)
  for n = a, b do
    local i = l[n]; local k, q = Fam.kids[i], Fam.p
    local far = i == 'far' and distant(p)
    local st = k and N.fit(k).st or far and far.st or N.mate(q)
    local age = k and Fam.kidAge(k) or far and far.age or V.year - q.by
    V.card(8, y, 464, 108, function() Fam.continueAs(i) end)
    V.bold(20, y + 7, (k and k.n or far and far.n or q.n) .. ', ' .. age, 290, 21)
    V.text(314, y + 10, k and (k.f and L('дочь', 'daughter') or L('сын', 'son')) or far and L('дальняя родня', 'distant kin') or q.f and L('жена', 'wife') or L('муж', 'husband'), 130, 17)
    V.text(20, y + 35, k and ((age >= 18 and k.away and not k.uni) and N.job(k) or N.learning(k) .. (k.craft and ' · ' .. Hero.craftName(k.craft) or '')) or far and L('приедет на вокзал с одним чемоданом', 'will arrive with a single suitcase') or L('дом, дети и память', 'the house, the children, the memory'), 410, 17)
    local o = { 1, 2, 3, 4, 5, 6 }; table.sort(o, function(x, z) if st[x] == st[z] then return x < z end return st[x] > st[z] end)
    V.text(20, y + 58, names[o[1]] .. ' ' .. st[o[1]] .. ' · ' .. names[o[2]] .. ' ' .. st[o[2]] .. ' · ' .. L('слабее всего ', 'weakest ') .. V.lower(names[o[6]]) .. ' ' .. st[o[6]], 420, 16)
    V.text(20, y + 81, k and N.trait(k) .. ((k.cash or 0) > 0 and L(' · своих денег ', ' · own money ') .. V.money(k.cash) or '') or far and L('получит половину денег', 'gets half of the money') or L('дети останутся с вами', 'the children stay with you'), 420, 16)
    V.bold(446, y + 36, '›', 22, 28)
    y = y + 116
  end
  V.btn(8, 706, 464, 58, L('Назад','Back'), V.go('bio_end'))
end
-- The family tree, on the hero's own page: the house before you, you and your partner, the children and their children
local function cell(x, y, w, h, a, b, fn)
  if fn then V.card(x, y, w, h, fn) else V.box(x, y, w, h) end
  V.bold(x + 5, y + 3, a, w - 10, 17); if b then V.text(x + 5, y + 24, b, w - 10, 15) end
end
function N.tree(y)
  local p, q = V.person, Fam.p
  local heads = V.Clan and V.Clan.s.heads or {}
  local mid = 118
  local up = {}
  for i = max(1, #heads - 2), #heads do local h = heads[i]; up[#up + 1] = { h.n, h.b .. '-' .. h.d } end
  if not up[1] then for _, o in ipairs(Fam.kin) do up[#up + 1] = { o.n, V.years(V.year - o.by) } end end -- the first generation: the parents
  if up[1] then
    local n = #up; local w = fl(464 / n)
    V.text(14, y, heads[1] and L('Род · поколение ', 'The house · generation ') .. Fam.gen or L('Родители', 'Parents'), 448, 16); y = y + 22
    for i, h in ipairs(up) do
      local x = 8 + (i - 1) * w
      cell(x, y, w - 18, 46, h[1], h[2])
      if i < n then V.line(x + w - 18, y + 23, x + w, y + 23) end
    end
    mid = 8 + (n - 1) * w + fl((w - 18) / 2)
    V.line(mid, y + 46, mid, y + 58); y = y + 58
  end
  -- you and your partner, joined by a double line
  V.line(mid, y, 118, y); V.line(118, y, 118, y + 4); y = y + 4
  cell(8, y, 220, 48, p.name, V.years(Hero.age(p)) .. L(' · вы', ' · you'), function() V.screen = 'family' end)
  if q then
    cell(252, y, 220, 48, q.n, V.years(V.year - q.by) .. ' · ' .. (q.f and L('жена', 'wife') or L('муж', 'husband')), function() V.screen = 'family' end)
    V.line(228, y + 21, 252, y + 21); V.line(228, y + 27, 252, y + 27)
  else V.text(256, y + 14, L('пары нет', 'no partner'), 210, 17) end
  y = y + 48
  local kids = Fam.kids
  if #kids == 0 then
    return V.wrap(q and L('Детей пока нет. В «Семье» есть кнопка «Хотим ребёнка». Или приют, если город большой.', 'No children yet. Family has a Want a child button. Or the orphanage, in a big town.')
      or L('Древо растёт от свадьбы: с тем, кто вам близок, можно съехаться и пожениться.', 'The tree grows from a wedding: you may move in and marry somebody close.'), y + 14, 444, 21)
  end
  -- the children hang from one line under the couple
  local n = min(5, #kids); local w = fl(464 / n)
  local from = q and 240 or 118
  V.line(from, y, from, y + 12); V.line(8 + fl(w / 2) - 4, y + 12, 8 + (n - 1) * w + fl(w / 2) - 4, y + 12)
  y = y + 12
  for i = 1, n do
    local k, x = kids[i], 8 + (i - 1) * w
    local cx = x + fl(w / 2) - 4
    V.line(cx, y, cx, y + 8)
    local age = Fam.kidAge(k)
    cell(x, y + 8, w - 8, 66, k.n, V.years(age) .. (k.sp and ' · ' .. k.sp.n or ''), function() Fam.sel = i; V.screen = 'kid' end)
    V.text(x + 5, y + 50, age >= 18 and N.job(k) or N.learning(k), w - 10, 14)
    -- grandchildren under their parent
    local g = k.gk or {}
    if g[1] then
      V.line(cx, y + 74, cx, y + 84)
      for j = 1, min(3, #g) do
        local o = g[j]
        V.text(x + 4, y + 84 + (j - 1) * 21, o.n .. ', ' .. max(0, V.year - o.by), w - 8, 15)
      end
      if #g > 3 then V.text(x + 4, y + 147, L('и ещё ', 'and ') .. (#g - 3), w - 8, 15) end
    end
  end
  if #kids > 5 then V.text(14, y + 170, L('Ещё детей: ', 'More children: ') .. (#kids - 5) .. L(', все в «Семье».', ', all under Family.'), 448, 16) end
  return y + 190
end

-- A grown child who knows the law stands up for a parent in court: as good as a hired lawyer, a famous one if the child got far
function N.lawyer()
  for _, k in ipairs(Fam.kids) do
    if Fam.kidAge(k) >= 22 and (k.craft == 14 or (k.uni or (k.edu or 1) >= 4) and N.fit(k).st[4] >= 7) then return k end
  end
end
function N.defend(lc, k)
  if (k.bond or 50) < 30 then V.err = k.n .. L(': «Ты и сам справишься. Ты всегда справлялся».', ': "You will manage. You always did."'); k.bond = min(100, (k.bond or 50) + 3); return end
  App.tx(function() lc.hasLawyer, lc.kin = true, k.n; lc.star = (k.r or 1) >= 3 and 1 or nil; k.bond = min(100, (k.bond or 50) + 8) end)
end

App.reg('kin', {
  reset = function() N.s = {} end, week_end = week,
  year_end = function() for i, k in ipairs(Fam.kids) do year(k, i) end end,
  extra = function() return { s = N.s } end, setExtra = function(x) N.s = x.s or {} end,
  screens = { kid = drawKid, upbring = drawRaise, heir = drawHeir },
})
