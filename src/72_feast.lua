-- 72_feast.lua: the table at home, from bread and tea to a cook of one's own, and the pleasures of people with money
local V = App.V
local fl, min, max, round, clamp = App.math.fl, App.math.min, App.math.max, App.math.round, App.math.clamp
local L = V.L
local W, Civic, Scene, Know, K = V.World, V.Civic, V.Scene, V.Know, V.Tale
local dice, page = Scene.dice, K.page
local function T(v) return L(v[1], v[2]) end
local function now() return V.elapsed or 0 end
local F = { s = { run = 0 } }; V.Feast = F
local PLAN = {
  [1] = { {'Хлеб и чай','Bread and tea'}, {'Дёшево. Через месяц начнёте терять здоровье.','Cheap. After a month your health begins to go.'} },
  [2] = { {'Скудно','Frugal'}, {'Каша, капуста, каша. Хватает, если не таскать мешки.','Porridge, cabbage, porridge. Enough if you carry no sacks.'} },
  [4] = { {'Сытно','Hearty'}, {'Суп, хлеб с маслом, по воскресеньям пирог.','Soup, bread and butter, a pie on Sundays.'} },
  [7] = { {'Обильно','Plentiful'}, {'Мясо каждый день и добавка. Настроение лучше.','Meat every day and a second helping. A better mood.'} },
  [15] = { {'Изысканно','Refined'}, {'Скатерть и три вилки. Нервы спокойнее, о вас говорят.','A tablecloth and three forks. Calmer nerves, and people talk.'} },
  [40] = { {'Свой повар','Your own cook'}, {'Повар кричит по-французски. Гости, слава, и в конце концов подагра.','The cook shouts in French. Guests, fame and, in the end, gout.'} },
}
-- what is on the table: by the class of the town, so that the same money tastes different
local DISH = {
  [1] = { {'Чай из кипрея и горбушка. Горбушку подарили.','Willow-herb tea and a crust. The crust was a present.'}, {'Чёрствая булка и чай, который помнит вчерашний.','A stale roll and tea that remembers yesterday.'}, {'Чай из автомата и вид на чужой ужин в окне.','Tea from a machine and a view of somebody else\'s dinner.'} },
  [2] = { {'Картошка со своей грядки. Грядка соседская.','Potatoes from your own patch. The patch is the neighbour\'s.'}, {'Каша, на втором этаже пахнет котлетами.','Porridge; upstairs it smells of cutlets.'}, {'Суп дня. Какого дня, не уточняют.','Soup of the day. They do not say which day.'} },
  [4] = { {'Яйца, молоко, пирог с капустой. Корову зовут Люся.','Eggs, milk, a cabbage pie. The cow is called Lucy.'}, {'Борщ, котлета, компот. Всё горячее.','Beetroot soup, a cutlet, stewed fruit. All of it hot.'}, {'Горячий обед из трёх блюд и салфетка.','A hot dinner of three courses and a napkin.'} },
  [7] = { {'Гусь, сметана, мёд. Деревня знает, что у вас гусь.','A goose, sour cream, honey. The village knows about the goose.'}, {'Жаркое, рыба по четвергам, варенье без счёта.','A roast, fish on Thursdays, jam without counting.'}, {'Мясо, сыр и фрукты не по сезону.','Meat, cheese and fruit out of season.'} },
  [15] = { {'Лучшая рыба из реки. Рыбак теперь здоровается первым.','The best fish in the river. The fisherman now greets you first.'}, {'Паштет, дичь и вино, у которого есть фамилия.','Pate, game and a wine that has a surname.'}, {'Устрицы. Вы делаете вид, что знаете, как их едят.','Oysters. You pretend to know how one eats them.'} },
  [40] = { {'Повар плачет: в деревне нет трюфелей. Принёс лисички, все счастливы.','The cook weeps: the village has no truffles. He found chanterelles and all are happy.'}, {'Десять блюд. Одиннадцатое повар обиделся и унёс.','Ten courses. The cook took offence and carried the eleventh away.'}, {'Омар, лёд из-за моря, оркестр на кухне.','A lobster, ice from overseas, an orchestra in the kitchen.'} },
}
function F.name(p) return T((PLAN[p] or PLAN[4])[1]) end
-- one gets used to everything, even to a cook: after two months the joy is half of what it was
function F.joy(plan) local n = plan >= 40 and 8 or plan >= 15 and 6 or 4; return F.s.run >= 9 and fl(n / 2) or n end

page('fd_bread', {'Ремень и дырки','The belt and the holes'}, {'На ремне кончились дырки. Врач в коридоре посмотрел и сказал: «Вам бы котлету. Как лекарство».','You have run out of holes in the belt. A doctor in the corridor looked at you and said: "You need a cutlet. As medicine."'}, {
  { {'Есть сытнее','Eat better'}, function() V.Week.foodPlan = max(4, V.Week.foodPlan); return {'Первая котлета вас не узнала. Вторая уже да. План еды теперь «Сытно».','The first cutlet did not recognise you. The second did. Your table is now "Hearty".'} end, { mood = 8 } },
  { {'Пробить новую дырку','Punch a new hole'}, { 'Гвоздём и книгой. Ремень держит, вы не очень.', 'With a nail and a book. The belt holds. You, not so much.' }, { health = -3 } } })
page('fd_queue', {'Очередь за добавкой','The queue for seconds'}, {'В столовой повариха наливает вам гуще, чем всем. Очередь это видит. Очередь молчит, но очень громко.','The canteen cook ladles you a thicker soup than everybody else. The queue sees it. The queue is silent, but very loudly.'}, {
  { {'Отдать тарелку соседу','Give the plate to the next man'}, function() Know.addContact(V.Foe.somebody(), L('сосед по столовой', 'from the canteen'), W.S(V.hero), 34); return {'Сосед съел и пожал руку. Теперь у вас есть знакомый и уважение очереди.','He ate it and shook your hand. Now you have an acquaintance and the respect of the queue.'} end, { mood = 8 } },
  { {'Съесть и подмигнуть','Eat it and wink'}, {'Повариха покраснела и уронила половник. Очередь вздохнула как один человек.','The cook blushed and dropped the ladle. The queue sighed as one.'}, { satiety = 15, mood = 6 } } })
page('fd_egg', {'Яйцо на вес золота','An egg worth its weight'}, {'На рынке спор: последний десяток яиц хотите вы и дама с зонтом. Торговец предлагает решить поединком.','A row at the market: both you and a lady with an umbrella want the last ten eggs. The seller suggests a duel.'}, {
  { {'На зонтах','With umbrellas'}, function() if K.try(3, 25) then return {'Вы победили и отдали ей половину. Она оказалась чемпионкой города и просила реванш.','You won and gave her half. She turned out to be the town champion and asked for a rematch.'} end; return {'Дама победила. Четыре яйца на вас всё-таки попали.','The lady won. Four of the eggs did end up on you.'} end, { mood = 6 } },
  { {'Уступить с поклоном','Yield with a bow'}, function() K.fame(2); return {'Она прислала омлет с кухаркой. С запиской: «Для проигравшего».','She sent an omelette with her maid. The note said: "For the loser".'} end, { satiety = 20 } } })
page('fd_cook', {'Повар уходит','The cook is leaving'}, {'Повар снял колпак: вы посолили его соус. Он готовил трём королям, и ни один не солил. Одного, правда, свергли.','The cook has taken off his hat: you salted his sauce. He cooked for three kings and none added salt. One, true, was overthrown.'}, {
  { {'Извиниться перед соусом','Apologise to the sauce'}, function() if K.try(5, 35) then return {'Соус простил. Повар тоже, но солонку спрятал.','The sauce forgave you. So did the cook, but he has hidden the salt.'} end; V.Week.foodPlan = 15; return {'Соус молчал. Повар ушёл к соседу, и от соседа теперь пахнет счастьем.','The sauce said nothing. The cook went to a neighbour, who now smells of happiness.'} end },
  { {'Повысить жалованье · {m}','Raise the wages · {m}'}, function(p, a) if K.need(p, (a.v or 20)) then return false end; p.cash = p.cash - (a.v or 20); return {'Колпак вернулся на место. Соль тоже разрешили, по праздникам.','The hat went back on. Salt is allowed too, on holidays.'} end },
  { {'Готовить самому','Cook yourself'}, function() V.Week.foodPlan = 4; K.gain(20); return {'Вы продали три вилки из пяти. Яичница вышла такой, что кот попросил рецепт.','You sold three of the five forks. The fried eggs were so good that the cat asked for the recipe.'} end, { mood = 8 } } })
page('fd_gout', {'Большой палец','The big toe'}, {'Ночью проснулся большой палец ноги и больше не уснул. Врач говорит: подагра, болезнь королей. Поздравляет.','At night your big toe woke up and would not go back to sleep. The doctor says it is gout, the disease of kings. He congratulates you.'}, {
  { {'Перейти на кашу','Go over to porridge'}, function() V.Week.foodPlan = 4; F.s.run = 0; return {'Через месяц палец забыл о вас. Вы о паштете пока нет.','In a month the toe forgot about you. You have not yet forgotten the pate.'} end, { health = 3, mood = -4 } },
  { {'Обвинить ботинок','Blame the boot'}, {'Ботинок выбросили. Палец остался при своём мнении.','The boot was thrown out. The toe kept its opinion.'}, { health = -6, stress = 5 } } })

-- ================================================================ the pleasures: title, what it gives, class of the town, years, price, minutes, what happens
local function feel(p, food, mood, st) p.satiety = clamp(p.satiety + food, 0, 100); p.mood = clamp((p.mood or 60) + mood, 0, 100); p.stress = clamp((p.stress or 0) - st, 0, 100) end
local RICH = { {'банкир','a banker'}, {'владелец завода','a factory owner'}, {'судовладелец','a shipowner'}, {'вдова издателя','a publisher\'s widow'}, {'министр в отставке','a retired minister'}, {'хозяин театра','a theatre owner'} }
-- a table next to yours: people with money know where money goes
local function meet(chance, trust)
  if dice(100) > chance then return '' end
  local f = dice(2) == 1; local n = V.Foe.somebody(nil, f); local r = dice(#RICH)
  if r == 4 then n = V.Foe.somebody(nil, true) end
  Know.addContact(n, T(RICH[r]), W.S(V.hero), trust)
  return ' ' .. L('Новое знакомство: ', 'A new acquaintance: ') .. n .. ', ' .. T(RICH[r]) .. '.'
end
local LUX = {
  { {'Трактир с белой скатертью','An inn with a tablecloth'}, {'сытость +65, немного известности','food +65, a little fame'}, 1, 0, 9999, 9, 90, function(p) feel(p, 65, 14, 14); if p.dineDay ~= now() then K.fame(2); p.dineDay = now() end; return L('Скатерть белая, кроме пятна в форме Италии. Вас запомнили.', 'The cloth is white but for a stain shaped like Italy. They remembered you.') end },
  { {'Дорогой ресторан','An expensive restaurant'}, {'еда, нервы, нужные знакомства','food, nerves, useful acquaintances'}, 3, 0, 9999, 60, 150, function(p)
    feel(p, 80, 22, 24); K.fame(4)
    return ({ L('Метрдотель назвал вас по имени. Вы ему не представлялись.', 'The head waiter called you by name. You had not introduced yourself.'), L('Счёт принесли в бархатной папке, чтобы падать было мягче.', 'The bill came in a velvet folder, so that you would fall softly.'), L('Порция помещалась на ногте. Ноготь был очень вкусный.', 'The portion would fit on a fingernail. A very tasty fingernail.') })[dice(3)] .. meet(45, 38) end },
  { {'Ложа в опере','A box at the opera'}, {'ум, нервы, высокое общество','intellect, nerves, high society'}, 3, 1600, 9999, 45, 200, function(p)
    feel(p, 0, 16, 20); V.Odds.read(2); K.fame(3)
    return ({ L('Герой умирал сорок минут. В третьем ряду успели вздремнуть и проснуться.', 'The hero took forty minutes to die. The third row managed to nap and wake up.'), L('Тенор взял ноту и не отдавал. Публика хлопала, чтобы отпустил.', 'The tenor took a note and would not give it back. They clapped to make him let go.') })[dice(2)] .. meet(40, 36) end },
  { {'День на скачках','A day at the races'}, {'ставка: можно выиграть вшестеро','a bet: you may win six times over'}, 2, 1700, 9999, 40, 240, function(p, n)
    feel(p, 10, 8, 8)
    if dice(100) <= 13 + V.Odds.s(6) then p.cash = p.cash + n * 6; return L('Ваша лошадь испугалась шляпы и прибежала первой. Выигрыш ', 'Your horse was frightened by a hat and came first. You won ') .. V.dollars(n * 6) .. '.' end
    return L('Ваша лошадь бежала красиво и думала о своём. Пришла, но потом.', 'Your horse ran beautifully, thinking of other things. It arrived, but later.') .. meet(25, 34) end },
  { {'Воды: три дня','Three days at a spa'}, {'нервы в ноль, здоровье +6','nerves to nothing, health +6'}, 2, 1750, 9999, 110, 0, function(p)
    for _ = 1, 3 do if p.alive then V.Week.restDay() end end
    if not p.alive then return '' end
    feel(p, 20, 20, 80); p.health = min(100, p.health + 6); p.energy = 100
    return L('Вода пахла яйцом, соседи генералом. Три дня никто ничего от вас не хотел.', 'The water smelt of eggs and the neighbours of generals. For three days nobody wanted anything from you.') .. meet(35, 40) end },
  { {'Портрет маслом','A portrait in oils'}, {'раз в пять лет, честь рода','once in five years, the family honour'}, 2, 1500, 9999, 300, 180, function(p)
    if (p.oilY or -9) > V.year - 5 then return nil, L('Краска на прошлом ещё не высохла.', 'The paint on the last one is still wet.') end
    p.oilY = V.year; feel(p, 0, 14, 4); V.Clan.honour(6); K.fame(5)
    return L('Художник убрал второй подбородок и добавил коня. Коня у вас нет, но вопросов никто не задаёт.', 'The painter removed the double chin and added a horse. You have no horse, but nobody asks.') end },
  { {'Полёт на воздушном шаре','A balloon flight'}, {'вид на всё, что нажито, и риск','a view of all you own, and a risk'}, 2, 1784, 9999, 150, 180, function(p)
    feel(p, 0, 26, 26); K.fame(8)
    if dice(100) <= 8 then p.health = max(1, p.health - 12); return L('Сели в пруд мэра. Мэр сидел там же, с удочкой. Здоровье -12, зато познакомились.', 'You landed in the mayor\'s pond. The mayor was there with a rod. Health -12, but you got acquainted.') end
    return L('Сверху город маленький, а долги и вовсе не видно.', 'From above the town is small, and debts cannot be seen at all.') end },
  { {'Бал у себя дома','A ball at your house'}, {'нужен свой дом · известность +15','needs a house of your own · fame +15'}, 1, 0, 9999, 500, 300, function(p)
    if p.housing ~= 'own' then return nil, L('Бал дают в собственном доме, а не в съёмной комнате.', 'A ball is given in a house of one\'s own, not in a rented room.') end
    if (p.ballD or -99) > now() - 60 then return nil, L('Паркет ещё не простил прошлый бал.', 'The parquet has not forgiven the last ball yet.') end
    p.ballD = now(); feel(p, 40, 24, 10); K.fame(15); V.Clan.honour(4)
    for _, c in ipairs(Know.contacts) do if c.cid == W.S(V.hero) then c.trust = min(100, (c.trust or 14) + 6) end end
    return L('Танцевали до утра. Пропали две ложки и один граф, граф нашёлся. Все знакомые в городе стали ближе.', 'They danced until morning. Two spoons and a count went missing; the count was found. Everyone you know in town is closer now.') .. meet(90, 48) end },
  { {'Фонтан с вашим именем','A fountain with your name'}, {'один на город · честь рода +25','one for a town · family honour +25'}, 2, 1600, 9999, 12000, 120, function(p)
    F.s.font = F.s.font or {}; local c = tostring(W.S(V.hero))
    if F.s.font[c] then return nil, L('Ваш фонтан здесь уже есть. Голуби довольны.', 'Your fountain is already here. The pigeons are pleased.') end
    F.s.font[c] = V.year; feel(p, 0, 30, 10); K.fame(40); V.Clan.honour(25)
    V.log(L('Город', 'The town'), L('Открыт фонтан имени ', 'A fountain was opened, named after ') .. p.name .. '.')
    return L('Оркестр, ленточка, речь. Вода пошла на третий раз и прямо в мэра.', 'A band, a ribbon, a speech. The water came at the third attempt, straight at the mayor.') end },
  { {'Круиз на две недели','A two-week cruise'}, {'крупная родня, крупная карта, крупный отдых','big company, big cards, a big rest'}, 3, 1850, 9999, 900, 0, function(p)
    for _ = 1, 14 do if p.alive then V.Week.restDay() end end
    if not p.alive then return '' end
    feel(p, 60, 40, 100); p.health = min(100, p.health + 10); p.energy = 100
    if V.Family.p and dice(2) == 1 then local q = V.Family.p; q.love = min(100, (q.love or 50) + 20) end
    return L('Айсберг видели, но издалека. Капитан разрешил подержать штурвал и пожалел.', 'An iceberg was seen, but from afar. The captain let you hold the wheel, and regretted it.') .. meet(80, 50) end },
}
F.LUX = LUX
function F.open() local t, out = W.city(V.hero), {}; if t then for i, q in ipairs(LUX) do if t.class >= q[3] and V.year >= q[4] and V.year <= q[5] then out[#out + 1] = i end end end; return out end
function F.go(i)
  local q, p = LUX[i], V.person; local n = Civic.at(q[6])
  if K.need(p, n) then return false end
  if V.Week.minutesLeft() < q[7] then return V.Week.spend(q[7]) end
  if q[7] == 0 and V.Jobs.current and V.Jobs.current.weeksWorked and (V.Jobs.current.leaveUntil or 0) < now() and i == 10 then V.Jobs.current.leaveUntil = now() + 15 end
  local ok = App.tx(function()
    local s, why = q[8](p, n); if not s then V.err = why; return false end
    p.cash = max(0, p.cash - n); F.msg = s; return true
  end)
  if ok == false then return false end
  if q[7] > 0 then V.Week.spend(q[7]) end
  if i ~= 1 and not Scene.q[1] and dice(100) <= 22 then local l = { 'lx_soup', 'lx_glove', 'lx_twin', 'lx_tip' }; Scene.push(l[dice(#l)], { c = W.S(V.hero), v = n, m = V.dollars(n) }) end
  return true
end
page('lx_soup', {'Чашка с лимоном','The bowl with lemon'}, {'Принесли чашку с тёплой водой и лимоном. Вы её выпили. Это было для рук. Весь зал вежливо смотрит.','They brought a bowl of warm water with lemon. You drank it. It was for the hands. The whole room is politely watching.'}, {
  { {'Попросить добавки','Ask for more'}, function() if K.try(5, 35) then K.fame(6); return {'Через неделю её пили все. Это теперь манеры.','A week later everybody was drinking it. It is manners now.'} end; return {'Официант принёс вторую. С ложкой и сочувствием.','The waiter brought another. With a spoon and sympathy.'} end, { mood = 8 } },
  { {'Вымыть руки в супе','Wash your hands in the soup'}, {'Равновесие восстановлено. Суп был холодный, к счастью.','Balance was restored. The soup was cold, luckily.'}, { mood = 10, stress = -6 } } })
page('lx_glove', {'Перчатка','The glove'}, {'На ваш стол падает перчатка. Молодой человек говорит, что вы сели на его честь. Вы приподнимаетесь: и правда, шляпа.','A glove falls onto your table. A young man says you are sitting on his honour. You get up: it is a hat indeed.'}, {
  { {'Дуэль на десертных ложках','A duel with dessert spoons'}, function() if K.try(3, 25) then K.fame(8); return {'Крем был на стенах, на люстре и на нём. Газета дала счёт 7:2.','There was cream on the walls, on the chandelier and on him. The paper gave the score as 7:2.'} end; return {'Он оказался кондитером. Вас отстирывали втроём.','He turned out to be a confectioner. It took three people to clean you.'} end, { mood = 10 } },
  { {'Купить ему новую шляпу','Buy him a new hat'}, function(p) local n = min(p.cash, Civic.at(15)); p.cash = p.cash - n; Know.addContact(V.Foe.somebody(), L('человек в шляпе', 'the man with the hat'), W.S(V.hero), 46); return {'Он заплакал: такой хорошей у него не было. Теперь вы друзья.','He wept: he had never had such a good one. Now you are friends.'} end } })
page('lx_twin', {'Вас уже обслужили','You have been served already'}, {'Гардеробщик удивлён: ваше пальто час назад забрал человек с вашим лицом. И оставил щедрые чаевые. От вашего имени.','The cloakroom man is surprised: an hour ago a man with your face collected your coat. And left a generous tip. In your name.'}, {
  { {'Ждать двойника до закрытия','Wait for the double until closing'}, function() if K.try(6, 25) then V.Odds.xp(15); return {'Он пришёл за зонтом. Оказался актёром, который изображает вас в пьесе. Пьеса хвалебная.','He came back for the umbrella. He was an actor who plays you on stage. The play is flattering.'} end; return {'Не пришёл. Зато вернулось пальто, вычищенное и с билетом в театр в кармане.','He did not come. But the coat came back, cleaned and with a theatre ticket in the pocket.'} end, { mood = 8 } },
  { {'Надеть его пальто','Put on his coat'}, function() local n = Civic.at(dice(60)); return L('В кармане нашлись ключ, пуговица и ', 'In the pocket there were a key, a button and ') .. K.gain(n) .. '.' end } })
page('lx_tip', {'Официант с идеей','A waiter with an idea'}, {'Официант наклоняется: он скопил половину суммы на своё кафе. Второй половины нет. Сумма {m}. Суп он носит, как корону.','The waiter leans over: he has saved half of the money for a cafe of his own. The other half is missing. It is {m}. He carries soup as if it were a crown.'}, {
  { {'Войти в долю','Go into it with him'}, function(p, a) if not V.Stake.room() then V.err = L('Долей уже четыре: больше не уследить.', 'You have four shares already: you could not keep an eye on more.'); return false end; if K.need(p, (a.v or 20)) then return false end; p.cash = p.cash - (a.v or 20); V.Stake.found(V.Foe.somebody(), false, (a.v or 20), 50, 45 + dice(50), nil, 2); return {'Он уронил поднос. Впервые за двадцать лет. Доля записана в «Делах».','He dropped the tray. For the first time in twenty years. The share is listed under Affairs.'} end },
  { {'Дать на чай и совет','Give a tip and some advice'}, function(p) local n = min(p.cash, Civic.at(3)); p.cash = p.cash - n; return {'Чаевые он взял, совет записал на манжете. Манжету потом постирали.','He took the tip and wrote the advice on his cuff. The cuff was later washed.'} end, { mood = 4 } } })

-- ================================================================ time and screens
local function week(p, led)
  if not p.alive then return end
  local s, plan = F.s, led and led.plan or V.Week.foodPlan
  s.run = plan >= 7 and (s.run or 0) + 1 or 0
  s.thin = plan == 1 and (s.thin or 0) + 1 or 0
  if s.thin > 4 and s.thin % 2 == 0 then p.health = max(1, p.health - 1) end
  if plan >= 15 and W.S(V.hero) then
    if dice(3) == 1 then K.fame(plan == 40 and 2 or 1) end
    if V.Family.p and V.Family.p.cid == W.S(V.hero) and dice(3) == 1 then V.Family.p.love = min(100, (V.Family.p.love or 50) + 1) end
  end
  if not K.free(20) or now() < (s.next or 0) then return end
  local k = s.thin >= 6 and 'fd_bread' or plan == 40 and s.run > 8 and dice(8) == 1 and 'fd_cook' or plan >= 15 and s.run > 50 and dice(8) == 1 and 'fd_gout' or plan <= 2 and dice(30) == 1 and 'fd_queue' or plan >= 2 and plan <= 7 and dice(50) == 1 and 'fd_egg'
  if k and K.push(k, { v = K.part(0.03, 20, 3000), m = V.dollars(K.part(0.03, 20, 3000)) }) then s.next = now() + 150 end
end
local function drawTable()
  local p, t = V.person, W.city(V.hero); local w = V.Week
  V.header(L('Стол', 'The table'), t and W.title(t) .. L(' · еда ', ' · food ') .. (Civic.here() < 0.95 and L('дешевле обычного', 'cheaper than usual') or Civic.here() > 1.15 and L('дороже обычного', 'dearer than usual') or L('по обычной цене', 'at the usual price')) or '')
  local cl = t and t.class or 1; local k = cl == 1 and 1 or cl <= 3 and 2 or 3
  for i, n in ipairs(w.PLANS) do
    local y = 72 + (i - 1) * 92
    V.card(8, y, 464, 86, function() w.foodPlan = n; V.dirty = true end)
    if w.foodPlan == n then V.ink(8, y, 8, 86) end
    V.bold(24, y + 6, T(PLAN[n][1]), 240, 20); V.text(270, y + 9, V.dollars(round(w.foodCost(n) * 7)) .. L(' в неделю', ' a week'), 190, 17, true)
    V.wrapAt(w.foodPlan == n and T(DISH[n][k]) or T(PLAN[n][2]), 24, y + 33, 436, 21, 2)
  end
  V.wrap(L('Если до получки не хватает, стол сам станет скромнее.', 'When money is short before payday, the table grows plainer by itself.'), 630, 444, 21, 2)
  V.bottom(V.go('week_plan'))
end
local function drawLuxe()
  local p, t = V.person, W.city(V.hero)
  if not t or t.ghost then V.screen = 'place'; return end
  V.header(L('Удовольствия', 'Pleasures'), W.title(t) .. ' · ' .. V.dollars(p.cash))
  local y = V.wrap(F.msg or L('Деньги умеют не только лежать. Чем больше город, тем больше соблазнов.', 'Money can do more than lie still. The bigger the town, the more temptation.'), 74, 444, 22, 4) + 8
  y = max(y, 130)
  local l = F.open(); local a, b = V.pager(644, #l, fl((632 - y) / 68))
  for k = a, b do
    local i = l[k]; local q = LUX[i]
    V.card(8, y, 464, 62, function() F.go(i) end)
    V.bold(18, y + 6, T(q[1]), 320, 20); V.bold(350, y + 6, V.dollars(Civic.at(q[6])), 110, 20)
    V.text(18, y + 34, T(q[2]), 440, 16); y = y + 68
  end
  V.bottom(V.go('go_walk'))
end
App.reg('feast', {
  reset = function() F.s = { run = 0 } end, week_end = week,
  extra = function() return { s = F.s } end, setExtra = function(x) F.s = x.s or { run = 0 }; F.s.run = F.s.run or 0; F.msg = nil end,
  screens = { table = drawTable, luxe = drawLuxe },
})
