-- 14_press.lua: the monthly newspaper (main news, jobs, politics, oddities with a small ad) and small random happenings for the diary
local V = App.V
local fl, min, max, round, clamp = App.math.fl, App.math.min, App.math.max, App.math.round, App.math.clamp
local L, roll = V.L, V.roll
local W, Civic, Know, Hero = V.World, V.Civic, V.Know, V.Hero

-- issues: { n = month number, a = { {rubric, kind, ...} }, ad = index, done = ad used }. Only numbers are kept, texts stay in the tables below
local Press = { issues = {}, view = nil, mon = 0, plan = nil, gap = 3, recent = {}, rng = 1 }
local KEEP = 6

-- A stream of its own: news must not shift the luck of jobs, health and crime
local function dice(n)
  Press.rng = (Press.rng * 16807 + 11) % 100003
  return 1 + fl(Press.rng / 7) % n
end
local function T(v) return v and L(v[1], v[2]) or '' end
local function monthNo(days) local _, m, y = V.future(days or 0); return y * 12 + m end
local MONTHS = { {'январь','January'},{'февраль','February'},{'март','March'},{'апрель','April'},{'май','May'},{'июнь','June'},{'июль','July'},{'август','August'},{'сентябрь','September'},{'октябрь','October'},{'ноябрь','November'},{'декабрь','December'} }
local function monthName(n) return T(MONTHS[(n - 1) % 12 + 1]) .. ' ' .. fl((n - 1) / 12) end

local PAPERS = { {'Утренний вестник','Morning Herald'}, {'Голос края','Voice of the Land'}, {'Свободное слово','Free Word'}, {'Новое время','New Times'}, {'Дорожный листок','Road Gazette'}, {'Правдивый сосед','Honest Neighbour'} }
local function paperName() return T(PAPERS[roll((W.C(V.hero) or 1) * 13, 5, #PAPERS)]) end

-- {title, text, from year, to year}. {a} {b} towns, {l} {k} countries, {m} mayor of {a}, {n} a number from 2 to 9
local WORLD = {
  { {'{l} и {k} спорят о границе','{l} and {k} argue over the border'}, {'Комиссия {n} дней меряет ручей шагами. У каждой стороны свой ручей и свои шаги.','A commission has been pacing out a stream for {n} days. Each side has its own stream and its own paces.'} },
  { {'Подписан договор о торговле','Trade treaty signed'}, {'{l} и {k} снизили пошлины на зерно и гвозди. Министры пожали руки и перепутали портфели.','{l} and {k} cut duties on grain and nails. The ministers shook hands and swapped briefcases by mistake.'} },
  { {'Мост у города {a} открыт','Bridge at {a} opened'}, {'Строили {n} лет, ленту резали дважды: в первый раз ножницы оказались тупыми.','It took {n} years to build. The ribbon was cut twice: the first scissors were blunt.'} },
  { {'Наводнение на юге','Floods in the south'}, {'{k}: вода ушла, но {n} деревень остались без мельниц. Собирают одежду и посуду.','{k}: the water is gone, but {n} villages have lost their mills. Clothes and dishes are being collected.'} },
  { {'Экспедиция вернулась','Expedition returns'}, {'Учёные из города {a} искали древний храм, а нашли {n} колодцев и одного отшельника.','Scholars from {a} sought an ancient temple and found {n} wells and a hermit.'} },
  { {'Перелёт через горы','Flight over the mountains'}, {'Лётчица поднялась в городе {a} и села в городе {b}. Говорит, сверху всё помещается в ладонь.','A pilot took off at {a} and landed at {b}. She says that from above it all fits in a palm.'}, 1910, 1960 },
  { {'Радио дошло до окраин','Radio reaches the outskirts'}, {'{l}: теперь погоду узнают сразу, а не через неделю. Старики не верят ни тому ни другому.','{l}: the weather is now known at once and not a week later. The old trust neither.'}, 1922, 1950 },
  { {'Телевизор в каждом клубе','A television in every club'}, {'{l}: на первый показ в городе {a} пришли со своими стульями, подушками и бабушками.','{l}: for the first show in {a} people brought chairs, pillows and grandmothers.'}, 1950, 1970 },
  { {'Спутник над головой','A satellite overhead'}, {'Яркую точку видели над городами {a} и {b}. Астроном просит больше не звонить ему ночью.','A bright dot was seen over {a} and {b}. The astronomer asks people to stop calling at night.'}, 1957, 1985 },
  { {'Машины считают быстрее людей','Machines count faster than people'}, {'В конторе города {a} поставили компьютер. Бухгалтер обогнал его, но только до обеда.','An office in {a} installed a computer. The accountant beat it, but only until lunch.'}, 1965, 1999 },
  { {'Мир в одной сети','The world in one network'}, {'{l} подключает школы к интернету. Первым письмом ученики попросили отменить уроки.','{l} connects schools to the internet. The first message from pupils asked to cancel lessons.'}, 1995, 2100 },
  { {'Урожай без рекордов','A harvest without records'}, {'{k} собирает хлеб. Говорят «нормально», а от крестьян это высшая похвала.','{k} brings in the grain. They call it "all right", which is high praise from a farmer.'} },
  { {'Найдено старое судно','Old ship found'}, {'У берега подняли лодку, которой {n} веков. На дне лежал замок без ключа.','A boat {n} centuries old was raised near the shore. A lock without a key lay in it.'} },
  { {'Беженцы идут через {a}','Refugees pass through {a}'}, {'{k}: на севере неспокойно. Жители открыли школу под ночлег и варят суп по очереди.','{k}: trouble in the north. Locals opened the school as a shelter and take turns cooking soup.'} },
  { {'Лекарство проверено','A medicine is proven'}, {'Врачи города {a} лечат кашель вдвое быстрее. Аптекари просят не скупать всё сразу.','Doctors in {a} cure coughs twice as fast. Chemists ask people not to buy it all at once.'} },
  { {'Пожар на складах','Warehouse fire'}, {'Город {b}: сгорело {n} амбаров с шерстью. Людей вывели, сторож вынес кота и кассу.','{b}: {n} wool barns burned down. Everyone got out, the watchman carried the cat and the cash box.'} },
  { {'Затмение','Eclipse'}, {'{l}: на {n} минуты стало темно. Петухи города {a} пропели дважды и обиделись.','{l}: dark for {n} minutes. The roosters of {a} crowed twice and took offence.'} },
  { {'Новая железная дорога','New railway'}, {'Инженеры тянут линию в сторону города {b}. Обещают за {n} лет, рабочие смеются.','Engineers are laying a line towards {b}. They promise {n} years, the workers laugh.'}, 1900, 1975 },
}
local STATE = {
  { {'Министр ушёл в отставку','Minister resigns'}, {'{l}: причиной назвали здоровье. Здоровый румянец министра видела вся площадь.','{l}: health was given as the reason. The whole square saw how rosy the minister looked.'} },
  { {'Парламент спорил до утра','Parliament argued till dawn'}, {'Обсуждали налог на окна. Приняли {n} поправок, а сам закон потеряли.','They debated a window tax, passed {n} amendments and lost the bill itself.'} },
  { {'Мэр города {a} обещает фонтан','Mayor of {a} promises a fountain'}, {'{m} обещает его {n}-й год подряд. Трубы уже привезли, воды пока нет.','{m} has promised it for {n} years. The pipes have arrived, the water has not.'} },
  { {'Проверка в ратуше','Town hall audited'}, {'Город {a}: в казне не хватает денег и {n} стульев. {m} говорит, что стулья найдутся.','{a}: money and {n} chairs are missing from the treasury. {m} says the chairs will turn up.'} },
  { {'Школы получат деньги','Money for schools'}, {'{l}: на учебники выделили втрое больше. Учителя просят ещё и мел.','{l}: three times more for textbooks. Teachers ask for firewood as well.'} },
  { {'Спор о хлебных ценах','Row over bread prices'}, {'Одни хотят твёрдую цену, другие свободную. Пекари города {a} хотят выспаться.','Some want a fixed price, some a free one. The bakers of {a} want some sleep.'} },
  { {'Выборы без неожиданностей','Elections without surprises'}, {'Город {b}: победил тот, кто чинил дорогу. Соперник обещал чинить её дольше.','{b}: the one who mended the road won. The rival had promised to mend it for longer.'} },
  { {'Женщины в совете','Women on the council'}, {'Город {a}: впервые {n} советниц. На первом же заседании нашли пропавший бюджет бани.','{a}: {n} women councillors for the first time. They found the missing bathhouse budget at once.'}, 1900, 1965 },
  { {'Новая форма полиции','New police uniform'}, {'{l}: пуговиц вдвое больше. Жулики города {b} довольны: стало слышно издалека.','{l}: twice as many buttons. Crooks in {b} are pleased: they hear them coming.'} },
  { {'Сокращают чиновников','Officials to be cut'}, {'Для этого создан комитет из {n} отделов. Отделы уже просят помощников.','A committee of {n} departments was set up for it. The departments already want assistants.'} },
  { {'Закон о тишине','The quiet law'}, {'Город {a}: после десяти вечера нельзя петь. Хор репетирует шёпотом.','{a}: no singing after ten at night. The choir rehearses in a whisper.'} },
  { {'Соседи обменялись послами','Ambassadors exchanged'}, {'{l} и {k} снова разговаривают. Послы уже сыграли {n} партий в шашки, счёт ничейный.','{l} and {k} are talking again. The ambassadors have played {n} games of draughts, all square.'} },
  { {'Бунт из-за бани','Bathhouse riot'}, {'Город {b}: цену подняли вдвое. Народ пришёл мыться в ратушу, цену вернули.','{b}: the price doubled. People came to wash in the town hall and the price came back down.'} },
  { {'Памятник без имени','Nameless monument'}, {'Город {a} поставил бронзового всадника. Чей он, решит комиссия через {n} месяцев.','{a} put up a bronze horseman. A commission will decide who he is in {n} months.'} },
}
local ODD = {
  { {'Козёл избран старостой','Goat elected elder'}, {'Деревня под городом {a}: козёл набрал больше голосов, чем оба соперника. Жалоб пока нет.','A village near {a}: the goat beat both rivals. No complaints so far.'} },
  { {'Часы на башне идут назад','Tower clock runs backwards'}, {'Город {a} помолодел на {n} часов. Мастер требует плату за каждый.','{a} is {n} hours younger. The clockmaker wants to be paid for each of them.'} },
  { {'Рыба с кольцом','Fish with a ring'}, {'Рыбак нашёл в щуке обручальное кольцо. Жена узнала своё, рыбаку предстоит разговор.','An angler found a wedding ring in a pike. His wife knew it as her own. A talk awaits him.'} },
  { {'Призрак оказался сторожем','Ghost was the watchman'}, {'Город {b}: белая фигура пугала прохожих {n} недель. Сторож мёрз и ходил в простыне.','{b}: a white figure scared people for {n} weeks. The watchman was cold and wore a sheet.'} },
  { {'Тыква больше телеги','Pumpkin bigger than a cart'}, {'Везли на ярмарку в город {a}, не довезли: в ней поселились ежи.','It was bound for the fair in {a} but never arrived: hedgehogs moved in.'} },
  { {'Дом передвинули ночью','House moved overnight'}, {'Город {b}: хозяин уснул на одной улице, проснулся на другой. Соседи молчат и улыбаются.','{b}: the owner fell asleep in one street and woke in another. Neighbours smile and say nothing.'} },
  { {'Попугай дал показания','Parrot testifies'}, {'Суд города {a} выслушал птицу. Она назвала вора, судью и {n} неприличных слов.','The court of {a} heard the bird. It named the thief, the judge and {n} rude words.'} },
  { {'Самая длинная свадьба','The longest wedding'}, {'Гуляли {n} дней. Жених из города {b} помнит только первый.','It lasted {n} days. The groom from {b} remembers only the first.'} },
  { {'Огни над полем','Lights over the field'}, {'Пастух видел {n} огней, которые стояли на месте. Трава там примята, овцы задумчивы.','A shepherd saw {n} lights standing still. The grass is flat there and the sheep are thoughtful.'} },
  { {'Письмо шло сорок лет','Letter took forty years'}, {'Город {a}: почтальон вручил признание в любви. Адресат просит передать ответ: «Да».','{a}: the postman delivered a love letter. The addressee asks to send the answer: "Yes".'} },
  { {'Украли крыльцо','Porch stolen'}, {'Город {b}: хозяин вышел утром за газетой и упал. Ищут крыльцо о трёх ступенях.','{b}: the owner stepped out for the paper and fell. Wanted: a porch with three steps.'} },
  { {'Кот получает жалованье','Cat on the payroll'}, {'Мельница города {a} записала кота в штат. За месяц {n} дюжин мышей и ни одного опоздания.','A mill in {a} hired a cat. {n} dozen mice in a month and never late.'} },
  { {'Спор о самом старом жителе','Who is the oldest?'}, {'Двое стариков города {b} прибавляют себе по году в неделю. Сейчас обоим за сто двадцать.','Two old men of {b} add a year each week. Both are now over a hundred and twenty.'} },
  { {'Дождь из лягушек','A rain of frogs'}, {'Шёл {n} минут. Профессор объяснил всё ветром, аптекарь собрал лягушек в банку.','It lasted {n} minutes. The professor blamed the wind, the chemist filled a jar.'} },
  { {'Съел сапог на спор','Ate a boot on a bet'}, {'Житель города {a} справился за {n} часов. Второй сапог отдаёт даром.','A man from {a} did it in {n} hours. He gives the other boot away.'} },
  { {'Говорящий колодец','The talking well'}, {'Колодец отвечал на вопросы {n} дней, пока из него не вынули мальчика с ведром.','The well answered questions for {n} days, until a boy with a bucket was taken out of it.'} },
  { {'Вор вернул кошелёк','Thief returns purse'}, {'В записке сказано: «Стыдно стало, там одни долги». Хозяин тронут.','The note said: "I felt ashamed, there are only debts in it." The owner is touched.'} },
  { {'Холодильник на балконе','Fridge on the balcony'}, {'Город {b}: голуби научились его открывать. Пропало {n} котлет.','{b}: the pigeons learned to open it. {n} cutlets are missing.'}, 1955, 2100 },
  { {'Гороскоп: месяц перемен','Horoscope: a month of change'}, {'Звёзды советуют не спорить с начальством, не брать в долг и доесть суп.','The stars say: do not argue with the boss, do not borrow, finish your soup.'} },
  { {'Гороскоп: ждите гостей','Horoscope: expect guests'}, {'Возможна дорога, возможны деньги. Если не придёт ни то ни другое, ложитесь раньше.','A journey is possible, so is money. If neither comes, go to bed early.'} },
}
local POOLS = { WORLD, {}, STATE, ODD }

-- Small ads: one per issue, can be answered once. {text, button, minutes, energy, effect}
local ADS = {
  { {'Нужны руки разгрузить фургон с мукой. Плата сразу.','Hands wanted to unload flour. Paid at once.'}, {'Помочь: 2 ч, 14 сил, $5','Help: 2 h, 14 energy, $5'}, 120, 14, { cash = 5 } },
  { {'Пропала рыжая собака. Отзывается на колбасу. Нашедшему награда.','Lost: a ginger dog. Answers to sausage. Reward.'}, {'Искать: 3 ч, 10 сил','Search: 3 h, 10 energy'}, 180, 10, { cash = 4, stress = -4 }, {'Собака сама вас нашла. Хозяйка плакала и совала деньги.','The dog found you. The owner wept and pressed money on you.'}, {'Собаку не нашли, зато обошли весь город.','No dog, but you walked the whole town.'} },
  { {'Учитель на пенсии ищет, кому рассказать про механику. Даром, с чаем.','A retired teacher seeks someone to tell about mechanics. Free, with tea.'}, {'Послушать: 2 ч, 6 сил','Listen: 2 h, 6 energy'}, 120, 6, { craft = { 6, 4 }, satiety = 4 } },
  { {'Отдам тёплую еду за мелкий ремонт. Старушка, первый этаж.','Hot food for firewood. Old lady, ground floor.'}, {'Нарубить: 2 ч, 12 сил','Chop: 2 h, 12 energy'}, 120, 12, { satiety = 25, trust = 2 } },
  { {'Любительский театр ищет дерево. Роль без слов.','Amateur theatre needs a tree. No lines.'}, {'Сыграть дерево: 3 ч, 8 сил','Play the tree: 3 h, 8 energy'}, 180, 8, { stress = -14, trust = 3 } },
  { {'Редакции нужен человек переписать список жильцов. Почерк важен.','The editors need a list of tenants copied. Handwriting matters.'}, {'Переписать: 3 ч, 8 сил, $4','Copy: 3 h, 8 energy, $4'}, 180, 8, { cash = 4, craft = { 15, 3 } } },
  { {'Продаю чудо-воду от всех болезней. Почти не мутная.','Miracle water against all ills. Hardly cloudy.'}, {'Купить за $2','Buy for $2'}, 30, 0, { cash = -2, health = 4 }, {'Вкус как у чая с гвоздём, но стало легче.','Tastes like tea with a nail, but you feel better.'}, {'Обычная вода. Продавца уже нет.','Plain water. The seller is gone.'} },
  { {'Ищу партнёра в шашки. Предыдущий сдался.','Draughts partner wanted. The last one gave up.'}, {'Сыграть: 2 ч, 3 силы','Play: 2 h, 3 energy'}, 120, 3, { stress = -10, trust = 2 } },
}

-- ============================================================================
-- EFFECTS, written by a table so that the text can always tell the player what changed
-- ============================================================================
local function friendHere(cid)
  local best
  for _, c in ipairs(Know.contacts) do if (not cid or c.cid == cid) and (not best or (c.trust or 0) > (best.trust or 0)) then best = c end end
  return best
end
local NAMES = { { 'health', 'здоровье', 'health' }, { 'energy', 'бодрость', 'energy' }, { 'satiety', 'сытость', 'food' }, { 'stress', 'нервы', 'stress' } }
local function applyFx(p, fx, cid)
  local out = {}
  local function add(s) out[#out + 1] = s end
  if not fx then return '' end
  if fx.cash then
    local d = max(-(p.cash or 0), fx.cash); p.cash = p.cash + d
    if d ~= 0 then add((d > 0 and '+$' or '-$') .. math.abs(d)) end
  end
  for _, n in ipairs(NAMES) do
    local k = n[1]
    if fx[k] then
      local was = p[k] or 0
      local top = k == 'health' and Hero.healthCap(p) or 100
      -- a small happening never kills: health and food stop above the danger line
      p[k] = fx[k] > 0 and max(was, min(top, was + fx[k])) or min(was, max((k == 'health' or k == 'satiety') and 15 or 0, was + fx[k]))
      local d = round(p[k] - was)
      if d ~= 0 then add(L(n[2], n[3]) .. (d > 0 and ' +' or ' ') .. d) end
    end
  end
  if fx.rations then p.rations = (p.rations or 0) + fx.rations; add(L('паёк +','ration +') .. fx.rations) end
  if fx.meds then p.meds = (p.meds or 0) + fx.meds; add(L('лекарство +','medicine +') .. fx.meds) end
  if fx.craft then Hero.gainCraft(p, fx.craft[1], fx.craft[2]); add(Hero.craftName(fx.craft[1]) .. ' +' .. fx.craft[2]) end
  if fx.trust then
    local c = friendHere(cid)
    if c then c.trust = clamp((c.trust or 0) + fx.trust, 0, 100); add(c.name .. L(': доверие ',': trust ') .. (fx.trust > 0 and '+' or '') .. fx.trust) end
  end
  return #out > 0 and ' (' .. table.concat(out, ', ') .. ')' or ''
end

-- ============================================================================
-- ISSUES
-- ============================================================================
-- The latest issue that has already reached this place: villages wait for the post
local function currentNo()
  local t = W.city(V.hero)
  return monthNo(t and (t.class >= 3 and 0 or t.class == 2 and -1 or -4) or -4)
end
local function issue(n) for _, it in ipairs(Press.issues) do if it.n == n then return it end end end

local function liveTown(salt, n, not1)
  local cs = W.Cities()
  for i = 0, 30 do
    local x = roll(salt + i * 7, n, #cs)
    if not cs[x].ghost and x ~= not1 then return x end
  end
  return W.S(V.hero) or 1
end

-- The pool is walked in order from a place that depends on the world, so nothing repeats until it is used up
local function pick(rub, n, count, out)
  local pool, ok = POOLS[rub], {}
  local y = fl((n - 1) / 12)
  for i, a in ipairs(pool) do if y >= (a[3] or 0) and y <= (a[4] or 9999) then ok[#ok + 1] = i end end
  for j = 1, count do
    local i = ok[(roll(rub * 91, 17, #ok) + n * 3 + j * 1) % #ok + 1]
    local a = liveTown(n * 11 + rub * 5 + j, 3)
    out[#out + 1] = { rub, 'T', i, a, liveTown(n * 13 + rub * 7 + j, 9, a), 1 + roll(n * 5 + j, rub, 8) }
  end
end

local function compose(n)
  local cid = W.S(V.hero) or 1
  local a = {}
  -- 1. what really happens in the world of the game
  local Ev = V.Events
  local cnt = 0
  if Ev then
    for _, ev in ipairs(Ev.list) do
      if cnt < 2 then a[#a + 1] = { 1, 'E', ev.k, ev.cid or 0, ev.co or 0, ev.left }; cnt = cnt + 1 end
    end
    local pl = Press.plan
    if pl and pl.day > (V.elapsed or 0) and cnt < 2 then a[#a + 1] = { 1, 'F', pl.k, pl.cid }; cnt = cnt + 1 end
  end
  pick(1, n, 3 - cnt, a)
  -- 2. politics: the town's own mayor, then the hero, then the capital
  local P = V.Politics
  local left = 3
  if P then
    if P.mayorCid > 0 then a[#a + 1] = { 3, 'H', 1, P.mayorCid, round(P.approval[P.mayorCid] or 55) }; left = left - 1
    elseif P.getFame(cid) >= 40 then a[#a + 1] = { 3, 'H', 2, cid, P.getFame(cid) }; left = left - 1
    else a[#a + 1] = { 3, 'M', cid, round(P.approval[cid] or (W.Cities()[cid].support) or 56) }; left = left - 1 end
  end
  pick(3, n, left, a)
  pick(4, n, 2, a)
  return a
end

-- Vacancies are looked up only for a paper that has been bought
local function addJobs(a, cid, day)
  local src = L('газета','newspaper')
  local leads = V.Jobs and V.Jobs.findRegionalLeads(cid, nil) or {}
  for i = 1, min(5, #leads) do
    local ld = leads[i]
    a[#a + 1] = { 2, 'J', ld.cid, ld.sample.title, ld.sample.weeklyPay, ld.count, ld.distKm }
    Know.record(ld.cid, 'jobs', ld.sample.title .. ' $' .. ld.sample.weeklyPay .. L('/нед','/wk'), src, true, day)
  end
  local hx, hy = W.xy(V.hero)
  local bad, bd
  for id, t in ipairs(W.Cities()) do
    if not t.ghost and Civic.econState(t).id == 'decline' then
      local x, y = W.xy(t.cells[1]); local d = math.abs(x - hx) + math.abs(y - hy)
      if not bd or d < bd then bad, bd = id, d end
    end
  end
  if bad then a[#a + 1] = { 2, 'D', bad } end
  local unis = V.EduLaw and V.EduLaw.findNearestSchools and V.EduLaw.findNearestSchools(1) or {}
  if unis[1] then Know.record(unis[1].cid, 'edu', L('Открыт университет ($','University open ($') .. unis[1].crs.fee .. ')', src, true, day) end
end

function Press.buy()
  local cid, t, p = W.S(V.hero), W.city(V.hero), V.person
  if not cid or not t or t.ghost then return false, L('Здесь нет киоска.','There is no stand here.') end
  local n = currentNo()
  if issue(n) then Press.view = n; return true end
  if p.cash < 1 then return false, L('Нужен $1.','You need $1.') end
  return App.tx(function()
    p.cash = p.cash - 1
    local it = { n = n, a = compose(n), ad = (roll(7, 3, #ADS) + n) % #ADS + 1, c = cid }
    addJobs(it.a, cid, V.elapsed or 0)
    Press.issues[#Press.issues + 1] = it
    table.sort(Press.issues, function(x, y) return x.n < y.n end)
    while #Press.issues > KEEP do table.remove(Press.issues, 1) end
    Press.view = n
    return true
  end)
end

-- One article as {title, text, town to travel to}
local function article(e)
  local cs = W.Cities()
  local function nm(id) return cs[id] and W.title(cs[id]) or '?' end
  local function land(id) return W.title(W.Countries()[id]) end
  local kind = e[2]
  if kind == 'T' then
    local it = POOLS[e[1]][e[3]]
    if not it then return '?', '' end
    local ta = cs[e[4]]
    local own = ta and ta.country or 1
    local other = cs[e[5]] and cs[e[5]].country or own
    if other == own and #W.Countries() > 1 then other = own % #W.Countries() + 1 end
    local rep = { a = nm(e[4]), b = nm(e[5]), m = ta and Civic.mayor(ta) or '?', n = tostring(e[6]), l = land(own), k = land(other) }
    local function fill(v) return (T(v):gsub('{(%a)}', rep)) end
    return fill(it[1]), fill(it[2])
  elseif kind == 'E' or kind == 'F' then
    local k = V.Events.KINDS[e[3]]
    if not k then return '?', '' end
    local where = (e[4] or 0) > 0 and nm(e[4]) or (e[5] or 0) > 0 and land(e[5]) or '?'
    if kind == 'E' then return T(k.t) .. ' · ' .. where, T(k.e) .. L(' Продлится недель: ',' Weeks to go: ') .. e[6] .. '.', (e[4] or 0) > 0 and e[4] or nil end
    return L('Ждут: ','Expected: ') .. T(k.t) .. ' · ' .. where, L('Наш человек на месте уверен: начнётся в ближайшие недели. ','Our man on the spot is sure it starts within weeks. ') .. T(k.e), e[4]
  elseif kind == 'J' then
    return nm(e[3]) .. ' · $' .. e[5] .. L('/нед','/wk'), e[4] .. L('. Всего вакансий: ','. Openings: ') .. e[6] .. L(', до города ~',', about ') .. e[7] .. L(' км.',' km away.'), e[3]
  elseif kind == 'D' then
    return nm(e[3]) .. L(' теряет работу',' is losing jobs'), L('Цеха стоят, жалованье урезали на четверть. За работой туда лучше не ехать.','Workshops are idle and pay is down by a quarter. Do not go there for work.')
  elseif kind == 'M' then
    local t = cs[e[3]]
    local s = e[4]
    return L('Мэр: ','Mayor: ') .. (t and Civic.mayor(t) or '?'), nm(e[3]) .. L(': довольны примерно ',': about ') .. clamp(round(s / 10), 1, 9) .. L(' из 10. ',' in 10 are satisfied. ')
      .. (s >= 60 and L('Сместить его будет трудно.','Hard to unseat.') or s >= 45 and L('На выборах возможен спор.','An election could go either way.') or L('Горожане ждут, кто бросит вызов.','People are waiting for a challenger.'))
  elseif kind == 'H' then
    local p = V.person
    if e[3] == 1 then
      return L('Что говорят о мэре','What they say of the mayor'), p.name .. ', ' .. nm(e[4]) .. L(': поддержка ',': support ') .. e[5] .. L(' из 100. ',' of 100. ') .. (e[5] >= 55 and L('Редакция осторожно хвалит.','The editors offer careful praise.') or L('Редакция печатает письма недовольных.','The editors print angry letters.'))
    end
    return L('Человек, о котором говорят','The person everyone talks about'), p.name .. L(' всё чаще на устах. ',' is on everyone\'s lips. ') .. nm(e[4]) .. L(': гадают, не пойдёт ли этот человек в мэры.',': will this be the next candidate for mayor?')
  end
  return '?', ''
end

-- ============================================================================
-- SMALL HAPPENINGS: about once a week something is written in the diary
-- ============================================================================
-- {needed tags, text, effects}. Tags come from the hero's life; {f} closest friend, {c} town, {w} workplace
local DAILY = {
  { 'town', {'На мостовой блеснула монета. Никто не обернулся.','A coin shone on the pavement. Nobody turned round.'}, { cash = 1 } },
  { 'town', {'Порвался карман, мелочь осталась где-то на улице.','A pocket tore and the change stayed somewhere in the street.'}, { cash = -2 } },
  { 'town', {'Соседка вынесла тарелку пирожков: испекла лишние.','A neighbour brought a plate of pies: she had baked too many.'}, { satiety = 14, stress = -3 } },
  { 'town', {'Всю ночь во дворе выли коты. Утром у всех одинаковые лица.','Cats howled all night. In the morning everyone had the same face.'}, { energy = -8 } },
  { 'town', {'Старик на лавке час рассказывал, как плавал юнгой. Не хотелось уходить.','An old man on a bench told of his days as a ship\'s boy. Hard to leave.'}, { stress = -8 } },
  { 'town', {'Приняли за другого и крепко обняли. Было неловко и приятно.','Mistaken for someone else and hugged hard. Awkward and nice.'}, { stress = -5 } },
  { 'town', {'В очереди обругали ни за что. Весь день придумывался ответ.','Scolded in a queue for nothing. The right reply took all day to find.'}, { stress = 7 } },
  { 'town', {'Подвернулась работа на час: перенести чужой шкаф.','An hour\'s work turned up: moving someone\'s wardrobe.'}, { cash = 3, energy = -7 } },
  { 'town', {'Бродячий пёс проводил до дверей и ушёл, будто выполнил задание.','A stray dog walked you to the door and left, as if on duty.'}, { stress = -6 } },
  { 'town', {'На рынке попробовали сыр, потом ещё сыр. Купить забыли.','Tasted the cheese at the market, then more cheese. Forgot to buy.'}, { satiety = 8 } },
  { 'town', {'Уличный музыкант сыграл ту самую песню. Пришлось дать монету.','A street musician played that very song. He earned a coin.'}, { cash = -1, stress = -10 } },
  { 'town', {'Несвежая котлета. Подробностей дневник не выдержит.','A bad cutlet. The diary would not survive the details.'}, { health = -4, satiety = -12 } },
  { 'town', {'Гадалка обещала дорогу и деньги. Деньги взяла сразу.','A fortune teller promised a journey and money. She took the money at once.'}, { cash = -1, stress = -3 } },
  { 'city', {'В толпе вытащили бумажник. Хорошо, что полупустой.','A wallet was lifted in the crowd. Luckily half empty.'}, { cash = -4, stress = 6 } },
  { 'city', {'Заблудились в переулках и нашли крошечный сад с фонтаном.','Got lost in the lanes and found a tiny garden with a fountain.'}, { stress = -9, energy = -4 } },
  { 'city', {'Раздавали пробный номер журнала и суп. Журнал так себе.','They gave out a trial magazine and soup. The magazine was so-so.'}, { satiety = 10 } },
  { 'small', {'Город {c}: корова заняла дорогу. Движение встало до вечера.','{c}: a cow took the road. Traffic stopped till evening.'}, { stress = -4 } },
  { 'small', {'Позвали копать картошку. Заплатили картошкой.','Asked to dig potatoes. Paid in potatoes.'}, { energy = -9, rations = 1 } },
  { 'small', {'Звёзд над крышами столько, что забыли лечь вовремя.','So many stars over the roofs that bedtime was forgotten.'}, { stress = -9, energy = -5 } },
  { 'job', {'{w}: начальник вдруг похвалил при всех. Уши горели до обеда.','{w}: sudden praise from the boss in front of everyone. Ears burned till lunch.'}, { stress = -8 } },
  { 'job', {'{w}: кто-то съел ваш обед и оставил записку «спасибо».','{w}: someone ate your lunch and left a note saying "thanks".'}, { satiety = -10, stress = 3 } },
  { 'job', {'{w}: помогли новенькому, он отдал долг пирогом.','{w}: you helped a newcomer, who repaid you with a pie.'}, { satiety = 9, energy = -3 } },
  { 'job', {'{w}: сломанный инструмент вычли из общей копилки.','{w}: a broken tool was paid for from the common box.'}, { cash = -2 } },
  { 'job', {'{w}: весь день смеялись над одной шуткой. Утром она уже не смешная.','{w}: laughed all day at one joke. By morning it was no longer funny.'}, { stress = -7 } },
  { 'street', {'Ночной сторож пустил погреться и налил чаю.','A night watchman let you in to warm up and poured some tea.'}, { health = 2, energy = 10 } },
  { 'street', {'Прохожий молча оставил рядом свёрток с хлебом.','A passer-by quietly left a parcel of bread.'}, { rations = 1 } },
  { 'street', {'Под утро прошёл ливень. Сухих вещей не осталось.','A downpour before dawn. Nothing is dry.'}, { health = -4, stress = 5 } },
  { 'home', {'Под половицей нашлась жестянка с монетами и чьим-то зубом.','A tin under the floorboard held coins and somebody\'s tooth.'}, { cash = 4 } },
  { 'home', {'Протекла крыша. Капало точно в кастрюлю, и это успокаивало.','The roof leaked straight into a pot. It was oddly calming.'}, { cash = -2, stress = -2 } },
  { 'home', {'Перестановка: кровать теперь у окна. Спится лучше.','Furniture moved: the bed is by the window now. Sleep is better.'}, { energy = 9 } },
  { 'friend', {'{f} заходит без повода. Просидели до темноты.','{f} drops in for no reason. You sat till dark.'}, { stress = -9, trust = 3 } },
  { 'friend', {'{f} и вы поспорили из-за ерунды. К вечеру оба правы.','You and {f} argued over nothing. By evening both were right.'}, { stress = 5, trust = -3 } },
  { 'friend', {'{f} приносит банку варенья: «Девать некуда».','{f} brings a jar of jam: "Nowhere to put it."'}, { satiety = 8, trust = 2 } },
  { 'friend ill', {'{f} узнаёт о болезни и оставляет у двери лекарство.','{f} hears you are ill and leaves medicine at the door.'}, { meds = 1 } },
  { 'firm', {'Первый покупатель за утро купил не глядя и ушёл, насвистывая.','The first customer bought without looking and left whistling.'}, { cash = 3, stress = -4 } },
  { 'firm', {'Кто-то написал на вывеске ещё одну букву. Смысл сильно изменился.','Someone added a letter to your sign. The meaning changed a lot.'}, { stress = 4 } },
  { 'mayor', {'Просители заняли крыльцо с рассвета. Один пришёл просто поздороваться.','Petitioners filled the porch from dawn. One came just to say hello.'}, { energy = -5, stress = 2 } },
  { 'poor', {'Булочник посмотрел на пустой кошелёк и завернул вчерашний хлеб.','The baker looked at the empty purse and wrapped up yesterday\'s bread.'}, { satiety = 15 } },
  { 'rich', {'Объявился дальний родственник. Очень дальний и очень в долгах.','A distant relative appeared. Very distant and deep in debt.'}, { cash = -6, stress = 3 } },
  { 'rich', {'Портной узнал в лицо и открыл дверь первым. Приятная мелочь.','The tailor knew your face and opened the door. A pleasant trifle.'}, { stress = -5 } },
  { 'winter old', {'Мороз нарисовал на стекле целый лес. Жалко было топить.','Frost drew a whole forest on the glass. A pity to light the stove.'}, { stress = -5 } },
  { 'winter town', {'Поскользнулись на углу. Прохожие оценили на восемь из десяти.','Slipped by the well. Passers-by gave it eight out of ten.'}, { health = -3 } },
  { 'spring town', {'Лёд пошёл, весь город стоял на берегу и молчал.','The ice broke and the whole town stood silent on the bank.'}, { stress = -8 } },
  { 'summer', {'Купались до темноты. Одежду унесла коза, потом вернула.','Swam till dark. A goat took the clothes and later returned them.'}, { stress = -10, energy = -4 } },
  { 'autumn', {'Набрали грибов. Все съедобные, проверено.','Gathered mushrooms. All edible, as tested.'}, { satiety = 12 } },
  { 'road', {'Попутчик делил хлеб и молчал. Лучший собеседник за год.','A fellow traveller shared bread and silence. The best talk of the year.'}, { satiety = 12, stress = -4 } },
  { 'road', {'Стёрли ногу до крови. Дальше шли по-утиному.','A foot rubbed raw. The rest was walked like a duck.'}, { health = -2, energy = -6 } },
  { 'road', {'У дороги стоял дуб с вырезанными именами. Добавили своё.','An oak by the road was carved with names. Yours is there now.'}, { stress = -6 } },
  { 'prison', {'Сосед по камере вылепил из хлеба шахматы. Проиграли ферзя мышам.','A cellmate made chessmen of bread. The queen was lost to the mice.'}, { stress = -6 } },
  { 'prison', {'На прогулке в небе пролетел самолёт. Его обсуждали до отбоя.','A plane crossed the sky at exercise time. It was discussed until lights out.'}, { stress = -4 } },
  { 'prison', {'В каше нашлась пуговица. Владельца искали всем блоком.','A button turned up in the porridge. The whole block looked for its owner.'}, { satiety = -5, stress = -2 } },
  { 'prison', {'Отключили воду. Мылись дождём, по очереди, у окна.','The water was cut off. Everyone washed with rain, in turn, at the window.'}, { health = -2 } },
  { 'prison', {'Сосед храпел так, что ему подарили угол подальше.','A cellmate snored so loudly he was given a far corner as a present.'}, { energy = -8 } },
  { 'prison', {'На стене нашлись зарубки прежнего жильца. Он сбился со счёта на сороковой.','The notches of a former tenant were on the wall. He lost count at forty.'}, { stress = 4 } },
  { 'prison', {'Повар пересолил суп и извинился. Такого здесь не помнят.','The cook oversalted the soup and apologised. Nobody here remembers such a thing.'}, { stress = -5 } },
  { 'prison', {'Воробей залетел в цех и отработал полсмены.','A sparrow flew into the workshop and did half a shift.'}, { stress = -7 } },
  { 'modern home', {'В доме отключили горячую воду. Чайник работал сверхурочно.','The hot water was cut off in the house. The kettle worked overtime.'}, { stress = 4 } },
  { 'modern home', {'Лифт застрял между третьим и четвёртым. Познакомились все пятеро.','The lift stuck between the third and fourth floors. All five got acquainted.'}, { stress = -2, energy = -4 } },
  { 'modern home', {'Холодильник всю ночь гудел что-то похожее на гимн.','The fridge hummed something like an anthem all night.'}, { energy = -5 } },
  { 'modern home', {'Соседи сверху купили пианино. Гаммы начались в семь.','The neighbours upstairs bought a piano. Scales began at seven.'}, { stress = 6 } },
  { 'modern home winter', {'Батареи грели так, что окно держали открытым в мороз.','The radiators were so hot that the window stayed open in the frost.'}, { stress = -4 } },
  { 'modern town', {'Автобус ушёл из-под носа. Следующий пришёл пустым и тёплым.','The bus left right under your nose. The next one came empty and warm.'}, { stress = -2 } },
  { 'modern city', {'В кино порвалась плёнка. Конец фильма зал досочинил вслух.','The film tore at the cinema. The audience made up the ending aloud.'}, { stress = -9 } },
  { 'modern city', {'Светофор мигал жёлтым весь день. Водители впервые здоровались.','The traffic light blinked yellow all day. Drivers greeted each other for once.'}, { stress = -3 } },
  { 'tv home', {'Весь подъезд смотрел матч у одного телевизора. Кричали дружно.','The whole block watched the match on one TV. They shouted in unison.'}, { stress = -8, energy = -3 } },
  { 'tv home', {'Мастер чинил телевизор и задержался на два фильма.','The repairman came for the TV and stayed for two films.'}, { cash = -2, stress = -6 } },
  { 'net town', {'Компьютер в конторе завис. Полчаса все разговаривали.','The office computer froze. For half an hour everyone talked.'}, { stress = -5 } },
  { 'net home', {'Пришло письмо от принца с просьбой о переводе. Отвечать не стали.','An e-mail came from a prince asking for a transfer. It went unanswered.'}, { stress = -3 } },
  { 'old home', {'Печь дымила, пока не прогнали голубя из трубы.','The stove smoked until a pigeon was chased out of the chimney.'}, { stress = 3 } },
  { 'old town', {'Лошадь молочника сама знала все адреса. Молочник спал.','The milkman\'s horse knew every address. The milkman slept.'}, { stress = -5 } },
  { 'prison', {'Пришло письмо без подписи: «Держись».','An unsigned letter came: "Hold on."'}, { stress = -9 } },
  { 'prison', {'За стеной всю ночь пели. Охрана подпевала.','They sang behind the wall all night. The guards joined in.'}, { energy = -4, stress = -4 } },
}

local function lifeTags(p)
  local cid, t = W.S(V.hero), W.city(V.hero)
  local s = {}
  if V.EduLaw and (V.EduLaw.prisonDays or 0) > 0 then return { prison = true }, cid end
  s[({ 'winter', 'spring', 'summer', 'autumn' })[fl(V.current() % 12 / 3) + 1]] = true
  if not t or t.ghost then s.road = true; return s, nil end
  s.town = true
  if V.modernTown(cid) then s.modern = true elseif t.class <= 2 and V.year < 1985 then s.old = true end
  if V.year >= 1958 and (s.modern or V.year >= 1975) then s.tv = true end
  if V.year >= 1996 then s.net = true end
  s[t.class >= 3 and 'city' or 'small'] = true
  local j = V.Jobs and V.Jobs.current
  if j and j.cid == cid and V.weekday() <= 5 then s.job = true end
  local I = V.Items
  if I and (I.lease and (I.lease.cid == nil or I.lease.cid == cid) or I.ownedHome[cid]) then s.home = true elseif not p.tent then s.street = true end
  local f = friendHere(cid)
  if f and (f.trust or 0) >= 35 then s.friend = true end
  if (p.illness or 0) > 0 then s.ill = true end
  if V.Biz and V.Biz.hasFirmIn and V.Biz.hasFirmIn(cid) then s.firm = true end
  if V.Politics and V.Politics.mayorCid == cid then s.mayor = true end
  if p.cash < 5 then s.poor = true elseif p.cash >= 400 then s.rich = true end
  return s, cid
end

function Press.happen(p, led, forced)
  local tags, cid = lifeTags(p)
  local i = forced
  if not i then
    local fit = {}
    for k, h in ipairs(DAILY) do
      local ok = not (h[3].cash and h[3].cash < 0 and p.cash < -h[3].cash)
      if (p.illness or 0) >= 2 and (h[3].energy or 0) < 0 then ok = false end -- in bed
      for w in h[1]:gmatch('%a+') do if not tags[w] then ok = false end end
      for _, r in ipairs(Press.recent) do if r == k then ok = false end end
      if ok then
        fit[#fit + 1] = k
        -- what belongs to this very life is twice as likely as what may happen to anyone
        if h[1] ~= 'town' then fit[#fit + 1] = k end
      end
    end
    if #fit == 0 then return end
    i = fit[dice(#fit)]
  end
  local h = DAILY[i]
  Press.recent[#Press.recent + 1] = i
  if #Press.recent > 16 then table.remove(Press.recent, 1) end
  local f = friendHere(cid)
  local j = V.Jobs and V.Jobs.current
  local t = W.Cities()[cid or 0]
  local text = T(h[2]):gsub('{(%a)}', { f = f and f.name or '?', c = t and W.title(t) or '?', w = j and j.employer or L('Работа','Work') })
  text = text .. applyFx(p, h[3], cid)
  V.log(L('Случай','Incident'), text)
  if led then led.diary = text end
  return text
end

local function dayStep(p, led)
  if not p.alive then return end
  local n = monthNo(0)
  if n ~= Press.mon then
    if Press.mon == 0 then Press.rng = ((V.seed or 1) * 31 + (p.birthY or 1900) * 7 + (p.startCid or 1)) % 99991 + 7 end
    Press.mon = n
    -- Every other month the paper knows of something before it happens
    if not Press.plan and not V.noEvents and dice(2) == 1 then
      local kinds = { 'fair', 'building', 'fair', 'flood', 'epidemic' }
      local c = dice(3) > 1 and W.S(V.hero) or liveTown(n, 21)
      if W.Cities()[c] and not W.Cities()[c].ghost then Press.plan = { k = kinds[dice(#kinds)], cid = c, day = (V.elapsed or 0) + 12 + dice(14) } end
    end
  end
  Press.gap = Press.gap - 1
  if Press.gap <= 0 and dice(4) == 1 then Press.gap = 3; Press.happen(p, led) end
end

local function weekEnd(p, led)
  local pl, Ev = Press.plan, V.Events
  if not pl or not Ev or not p.alive or (V.elapsed or 0) < pl.day or Ev.pending then return end
  Press.plan = nil
  if V.noEvents or W.Cities()[pl.cid].ghost then return end
  for _, ev in ipairs(Ev.list) do if ev.k == pl.k and ev.cid == pl.cid then return end end
  Ev.spawn(pl.k, pl.cid)
  if Ev.pending and led then led.stopReason = Ev.title(Ev.pending) .. '.' end
end

-- ============================================================================
-- SCREENS
-- ============================================================================
local function drawPress()
  local cid = W.S(V.hero)
  local n = currentNo()
  local it = issue(Press.view or n)
  local back = V.go(cid and 'place' or 'map')
  if not it then
    Press.view = nil
    V.header(paperName(), L('Выходит раз в месяц','Comes out once a month'))
    V.tabCount = nil
    V.bold(16, 166, monthName(n), 448, 26)
    local y = 210
    if cid then
      y = V.wrap(L('На первой полосе: ','On the front page: ') .. '«' .. article(compose(n)[1]) .. '».', y, 444, 26) + 10
      y = V.wrap(L('Внутри новости мира, работа в округе, политика и всякая всячина. Объявление внизу последней полосы иногда приносит деньги.','Inside: world news, jobs nearby, politics and oddities. The small ad on the last page sometimes pays.'), y, 444, 26) + 16
      V.btn(8, y, 464, 66, L('Купить номер за $1','Buy this issue for $1'), function()
        local ok, m = Press.buy(); V.err = not ok and m or nil; V.filter = 1
      end)
      y = y + 80
    else y = V.wrap(L('Вне города газет не продают.','No papers are sold out here.'), y, 444, 26) + 10 end
    if #Press.issues > 0 then
      V.btn(8, y, 464, 58, L('Перечитать прошлый номер','Reread the last issue'), function() Press.view = Press.issues[#Press.issues].n; V.filter = 1 end)
    end
    V.bottom(back)
    return
  end
  V.header(paperName(), monthName(it.n))
  V.tabs({ L('Мир','World'), L('Работа','Jobs'), L('Политика','Politics'), L('Всякое','Oddities') })
  local y = 214
  for _, e in ipairs(it.a) do
    if e[1] == V.filter then
      local tt, body, go = article(e)
      V.bold(16, y, tt, 448, 20)
      y = V.wrap(body, y + 28, go and go ~= cid and 310 or 444, 23, 4)
      if go and go ~= cid and W.Cities()[go] then
        V.btn(340, y - 48, 132, 46, L('Маршрут','Route'), function() V.sel = W.Cities()[go].cells[1]; V.screen = 'trip' end)
      end
      y = y + 8; V.line(14, y, 466, y); y = y + 10
    end
  end
  if V.filter == 4 then
    local ad = ADS[it.ad]
    V.bold(16, y, L('Объявление','Small ad'), 448, 18)
    y = V.wrap(T(ad[1]), y + 26, 444, 23) + 6
    if it.done then V.text(16, y, L('Вы уже откликнулись.','You have already answered.'), 448, 18)
    elseif it.n ~= n or not cid then V.text(16, y, L('Объявление устарело.','This ad is out of date.'), 448, 18)
    else
      V.btn(8, y, 464, 58, T(ad[2]), function()
        local p = V.person
        if p.energy < ad[4] + 5 then V.err = L('Не хватает сил.','Not enough energy.'); return end
        if (ad[5].cash or 0) < 0 and p.cash < -ad[5].cash then V.err = L('Не хватает денег.','Not enough money.'); return end
        App.tx(function()
          if not V.Week.spend(ad[3]) then return false end
          p.energy = p.energy - ad[4]; it.done = true
          local lucky = not ad[7] or dice(100) <= 60
          local fx = lucky and ad[5] or { cash = (ad[5].cash or 0) < 0 and ad[5].cash or nil }
          local s = (ad[6] and T(lucky and ad[6] or ad[7]) or L('Сделано.','Done.')) .. applyFx(p, fx, cid)
          V.log(L('Объявление','Small ad'), T(ad[1]) .. ' ' .. s)
          V.err = s
        end)
      end)
    end
  elseif V.filter == 2 and y < 230 then V.wrap(L('Сейчас никто не ищет людей.','Nobody is hiring now.'), y, 444, 26) end
  local at
  for i, x in ipairs(Press.issues) do if x == it then at = i end end
  if at > 1 then V.btn(8, 704, 228, 46, '‹ ' .. monthName(Press.issues[at - 1].n), function() Press.view = Press.issues[at - 1].n end) end
  if at < #Press.issues then V.btn(244, 704, 228, 46, monthName(Press.issues[at + 1].n) .. ' ›', function() Press.view = Press.issues[at + 1].n end)
  elseif it.n < n and cid then V.btn(244, 704, 228, 46, L('Свежий номер ›','New issue ›'), function() Press.view = n end) end
  V.bottom(back)
end

function Press.fresh() return W.S(V.hero) ~= nil and not issue(currentNo()) end
Press.monthName, Press.headline = monthName, function(it) return (article(it.a[1])) end
Press.DAILY, Press.POOLS, Press.ADS, Press.article, Press.current = DAILY, POOLS, ADS, article, currentNo
V.Press = Press

local function reset() Press.issues, Press.view, Press.mon, Press.plan, Press.gap, Press.recent = {}, nil, 0, nil, 3, {} end

Press.fx = applyFx
App.reg('press', {
  reset = reset,
  day_step = dayStep,
  week_end = weekEnd,
  extra = function() return { i = Press.issues, m = Press.mon, p = Press.plan, g = Press.gap, r = Press.recent, s = Press.rng } end,
  setExtra = function(x)
    reset()
    Press.issues, Press.mon, Press.plan, Press.gap, Press.recent = x.i or {}, x.m or 0, x.p, x.g or 3, x.r or {}
    Press.rng = x.s or Press.rng
    for i = #Press.issues, 1, -1 do local it = Press.issues[i]; if type(it) ~= 'table' or not it.a or not ADS[it.ad or 0] then table.remove(Press.issues, i) end end
  end,
  screens = { press = drawPress },
})
