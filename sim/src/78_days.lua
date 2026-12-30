-- Ordinary days: things that happen with a choice to make. At work (by the kind of building the hero works in),
-- in the street, at home, on the road, on the six holidays of the year, and with the people the hero knows.
-- The pages and their words are those of the old game (src/26_days.lua, 50_chance.lua, 15_scenes.lua, 17_home.lua),
-- carried over as they were, in the old shape { label, what it changes, what came of it }, and kept in the data
-- section of the package: a page is read from the card when it is shown. The small adapters below
-- turn what they change into the things of this world. A dollar of the old game is forty cents here.
local S = Sim
local L, Hero, Town, K, Scene, P = S.L, S.Hero, S.Town, S.K, S.Scene, S.People
local clamp, max, min = S.clamp, math.max, math.min
local RATE = S.Story and S.Story.RATE or 40
local Days = {}
S.Days = Days
local function hero() return S.st.hero end
local function pct(n) return S.rnd(100) <= clamp(n, 5, 95) end

-- Words ---------------------------------------------------------------------------------------------------------
-- Russian forms of a first name: "у Глеба", "обнять Клару"
local cases = S.People.cases
-- {n} the person of the page, {g} {v} the name in two Russian cases, {c} the town, {he|she} by the person,
-- <he|she> by the hero, $N a sum of the old game
local function say(v, a)
  local s = type(v) == 'table' and S.T(v) or L(v)
  if not s:find('[{<$]') then return s end
  if s:find('{', 1, true) then
    local name = a and (a.n or a.name) and P.first(P.name(a)) or ''
    local gen, acc = cases(name, a and a.f)
    local t = S.st.towns[hero().town]
    s = s:gsub('{([ngvc])}', function(k) return k == 'n' and name or k == 'g' and gen or k == 'v' and acc or Town.name(t) end)
    local fem = a and a.f
    s = s:gsub('{([^{}|]*)|([^{}|]*)}', function(x, y) return fem and y or x end)
  end
  if s:find('<', 1, true) then
    local fem = hero().sex == 2
    s = s:gsub('<([^<>|]*)|([^<>|]*)>', function(x, y) return fem and y or x end)
  end
  return (s:gsub('%$(%d+)', function(n) return S.money(tonumber(n) * RATE) end))
end
-- the person a page is about, if the hero still knows him
local function person(a)
  if not (a.n or a.name) then return end
  for _, p in ipairs(hero().pp) do
    if a.name then if p.name and p.name[2] == a.name[2] then return p end
    elseif not p.name and p.n == a.n and p.s == a.s and p.f == a.f then return p end
  end
end

-- the person and the hero have fallen out
local function cold(a) local p = person(a); if p then p.vq = S.st.day end end

-- What a choice changes -------------------------------------------------------------------------------------------
-- old dollars to or from the hero; the people of the town are the other side, the rest of the country when they
-- have not got so much. Answers the cents that moved
-- who pays the hero's wages, a week of them, the town
local boss = Hero.boss
-- a share of a week's pay from the employer's till, as much as the till has
local function bonus(v)
  local acct, pay, t = boss()
  if not acct then return 0 end
  local n = min(max(2 * RATE, pay * v // 100), max(0, t[acct[2]]))
  if n > 0 then S.pay(acct, 'hero', n, 'bonus') end
  return n
end
local function fine(v)
  local acct, pay = boss()
  if not acct then return 0 end
  local n = min(hero().cash, max(2 * RATE, pay * v // 100))
  if n > 0 then S.pay('hero', acct, n, 'fine') end
  return n
end
local atWork = false   -- the page being answered is about the hero's work: what it takes of his health is the work's doing
-- fx: the table of an old page. Answers what it came to in words: "(+$3.60, mood +4) Skill +2."
local function fxs(fx, a)
  local h, st = hero(), S.st
  -- what is common goes through the one applier of 42_self; the rest is of the day's own pages
  local out = S.Self.apply(fx, { as = { satiety = 'food', tr = 'trust', raise = '_raise' }, why = atWork and 'work' or 'ill', who = fx.tr and person(a) or nil, meds = 1 })
  local tail = {}
  if fx.mins then st.min = min(S.DAY, st.min + fx.mins); out[#out + 1] = S.span(fx.mins) end
  if fx.bonus then
    local n = bonus(fx.bonus)
    if n > 0 then tail[#tail + 1] = L('Премия ', 'A bonus of ') .. S.money(n) .. '.' end
  end
  if fx.raise then
    -- pay goes by the post here, not by the person: a rise is paid out as a quarter of it at once
    local n = bonus(fx.raise * 12)
    if n > 0 then tail[#tail + 1] = L('Надбавка за три месяца: ', 'Three months of extra pay: ') .. S.money(n) .. '.' end
  end
  if fx.fine then
    local n = fine(fx.fine)
    if n > 0 then tail[#tail + 1] = L('Вычли ', 'Docked ') .. S.money(n) .. '.' end
  end
  local skl = fx.skl or fx.craft and fx.craft[2]
  if skl then
    local top = h.job and fx.skl and max(h.skill, K.tier[h.job.tier].top) or 100
    local n = min(top, h.skill + (skl + 1) // 2) - h.skill
    if n > 0 then h.skill = h.skill + n; tail[#tail + 1] = L('Умение +', 'Skill +') .. n .. '.' end
  end
  if fx.hurt then
    Hero.fx({ health = -min(10, max(0, h.health - 15)) }, 'work')
    if not h.ill then h.ill = { sev = 1, days = 0, len = 5 } end
    tail[#tail + 1] = L('Травма: несколько дней придётся лежать.', 'An injury: some days in bed.')
  end
  if fx.cold then cold(a) end
  if fx.miss and h.job then h.job.miss = h.job.miss + fx.miss; tail[#tail + 1] = L('Прогул записан.', 'The absence is on record.') end
  if fx.sack and h.job then
    Hero.lose({ 'Вы без работы. За отработанное заплатили.', 'You are out of work. The days worked were paid.' })
    tail[#tail + 1] = L('Вы без работы. За отработанное заплатили.', 'You are out of work. The days worked were paid.')
  end
  local s = S.Self.words(out)
  if #tail > 0 then s = s .. (s ~= '' and ' ' or '') .. table.concat(tail, ' ') end
  return s
end
-- what a page changed and what came of it, in one line
local function tell(fx, a, text)
  local s = fxs(fx, a)
  if not text then return s end
  return (text:gsub('^ ', '')) .. (s ~= '' and '\n' .. s or '')
end
-- a choice that costs old dollars: nil when the hero has them
local function short(n)
  n = n * RATE
  if hero().cash < n then return S.F(L('Не хватает денег: нужно {1}.', 'Not enough money: {1} needed.'), S.money(n)) end
end

-- The pages ---------------------------------------------------------------------------------------------------
-- An option is { label, what it changes, what came of it }. What it changes is a table of changes, or a throw:
-- { try = quality (0 the skill), [also = a second quality], if won, if lost, text if won, text if lost },
-- { luck = share of a hundred, the same four }, { pick = n, n of { changes, text } }, { special = n }: see SPECIAL
local PAGES = S.data({
  d_cow = { t = {'Корова ушла', 'The cow walked out'}, x = {'Калитку не закрыли, и Зорька ушла в сторону почты. Это не первая её попытка.', 'The gate was left open and Daisy has gone towards the post office. It is not her first attempt.'},
    o = { { {'Догнать и увести', 'Catch her and lead her back'}, { try = 3, { skl = 3, bonus = 10 }, { energy = -18, mood = -4 }, {'Зорька пошла за коркой хлеба, как за знаменем.', 'Daisy followed a crust of bread like a banner.'}, {'Три круга вокруг почты. Выиграла Зорька.', 'Three laps round the post office. Daisy won.'} } },
      { {'Признаться хозяину', 'Tell the owner'}, { stress = 5, fame = 1 }, {'Хозяин вздохнул и показал ключ от почты. Ему его давно выдали.', 'The owner sighed and showed his key to the post office. They gave it to him long ago.'} } } },
  d_hail = { t = {'Туча с краю', 'A cloud at the edge'}, x = {'Над полем встаёт синяя стена. Сено скошено и лежит. До дождя полчаса.', 'A blue wall rises over the field. The hay is cut and lying. Half an hour to the rain.'},
    o = { { {'Спасать сено до последнего', 'Save the hay to the last'}, { try = 2, { bonus = 35, energy = -25 }, { energy = -30, health = -4 }, {'Последний воз въехал под крышу вместе с первой каплей.', 'The last cart rolled under the roof together with the first drop.'}, {'Промокли все, включая сено.', 'Everybody got wet, including the hay.'} } },
      { {'Накрыть, что ближе, и бежать', 'Cover what is near and run'}, { energy = -8, skl = 1 }, {'Половину спасли. Другая теперь пахнет рекой.', 'Half was saved. The other half now smells of river.'} } } },
  d_change = { t = {'Лишняя сдача', 'Too much change'}, x = {'Вечером в кассе на $9 больше, чем должно быть. Кто-то сегодня пришёл домой и считает.', 'In the evening the till has $9 too much. Somebody has come home today and is counting.'},
    o = { { {'Повесить объявление', 'Put up a notice'}, { fame = 5, skl = 2, stress = -4 }, {'Пришли четверо. Настоящей оказалась старушка: она назвала номера купюр.', 'Four people came. The real one was an old lady: she knew the numbers of the notes.'} },
      { {'Оставить себе', 'Keep it'}, { cash = 9, mood = -5 }, {'На эти деньги вы купили зонт. В тот же день его забыли на лавке в парке.', 'You bought an umbrella. You left it on a park bench the same day.'} },
      { {'Отдать хозяину', 'Give it to the owner'}, { rec = 1, skl = 1 }, {'Хозяин пересчитал дважды и посмотрел на вас внимательнее.', 'The owner counted it twice and looked at you more closely.'} } } },
  d_queue = { t = {'Последняя пара', 'The last pair'}, x = {'На прилавке одна пара сапог, и двое держатся каждый за свой.', 'There is one pair of boots on the counter and two people hold one each.'},
    o = { { {'Помирить и продать второму галоши', 'Make peace and sell galoshes to the second'}, { try = 5, { bonus = 20, skl = 3 }, { stress = 8 }, {'Оба ушли довольные. Один в сапогах, другой в убеждении, что галоши лучше.', 'Both left happy: one in boots, the other sure that galoshes are better.'}, {'Теперь у каждого по сапогу и по слову о вас.', 'Now each has one boot and one word about you.'} } },
      { {'Бросить монету', 'Toss a coin'}, { skl = 1, mood = 4 }, {'Монета встала на ребро. Её потом показывали покупателям.', 'The coin landed on its edge. It was shown to customers for a week.'} } } },
  d_press = { t = {'Звук не тот', 'The wrong sound'}, x = {'Станок звучит иначе, чем вчера. Мастер говорит: «Работает, и ладно». План горит.', 'The machine does not sound like yesterday. The foreman says: "It runs, so be it." The plan is late.'},
    o = { { {'Остановить и проверить', 'Stop it and look'}, { try = 0, { raise = 4, skl = 3 }, { fine = 15, stress = 5 }, {'Трещина в валу. Ещё час, и вал вышел бы погулять по цеху.', 'A crack in the shaft. One more hour and it would have gone for a walk.'}, {'Ничего не нашли. В масле плавала пуговица мастера.', 'Nothing was found. The foreman\'s button was floating in the oil.'} } },
      { {'Работать дальше', 'Work on'}, { try = 6, { bonus = 20 }, { hurt = 'arm', stress = 8 }, {'Обошлось. Звук к вечеру стал прежним или вы привыкли.', 'It passed. By evening the sound was right again, or you got used to it.'}, {'Вал всё-таки вышел погулять.', 'The shaft did go for a walk.'} } } } },
  d_plan = { t = {'Ночь перед планом', 'The night before the deadline'}, x = {'До конца месяца сутки, до плана триста штук. Чайник уже стоит на станине.', 'A day to the end of the month, three hundred pieces to the plan. The kettle is already on the machine bed.'},
    o = { { {'Остаться до утра', 'Stay till morning'}, { bonus = 45, energy = -35, stress = 8, skl = 2 }, {'Триста первая деталь вышла в пять утра. Её подписали все.', 'The three hundred and first piece came at five. Everybody signed it.'} },
      { {'Уйти вовремя', 'Leave on time'}, { mood = 5, stress = 3 }, {'План сделали без вас и теперь здороваются чуть тише.', 'The plan was met without you, and now the greetings are a little quieter.'} } } },
  d_night = { t = {'Ночной вызов', 'A night call'}, x = {'В три часа ночи стучат: роды на хуторе, снег, лошадь одна, дорога тоже.', 'A knock at three in the morning: a birth on a farm, snow, one horse and one road.'},
    o = { { mark = 'brave', {'Ехать', 'Go'}, { try = 0, { fame = 10, skl = 4, energy = -25, mood = 12 }, { energy = -30, stress = 12, skl = 3 }, {'Девочка, три двести. Назвали вашим именем<, хотя оно и не совсем подходит|>.', 'A girl, seven pounds. They gave her your name, though it does not quite fit.'}, {'Было трудно, справились едва. Хозяйка сказала спасибо, вы ей не поверили.', 'It was hard and close. The mother said thank you, and you did not believe her.'} } },
      { {'Послать акушерку', 'Send the midwife'}, { stress = 4, fame = -2 }, {'Акушерка вернулась с мёдом и больше не смотрит вам в глаза.', 'The midwife came back with honey and no longer looks you in the eye.'} } } },
  d_hen = { t = {'Гонорар с перьями', 'A fee with feathers'}, x = {'Пациент здоров и беден. Вместо денег он ставит на стол живую курицу. Курица смотрит на вас с надеждой.', 'The patient is well and poor. Instead of money he puts a live hen on the desk. The hen looks at you with hope.'},
    o = { { {'Взять курицу', 'Take the hen'}, { mood = 10, satiety = 15 }, {'Она живёт у вас на кухне и каждое утро платит ещё раз.', 'She lives in your kitchen and pays again every morning.'} },
      { mark = 'kind', {'Отпустить с миром обоих', 'Let them both go'}, { fame = 6, stress = -5 }, {'На улице теперь кланяются. Курица тоже.', 'People bow to you in the street. So does the hen.'} } } },
  d_dunce = { t = {'Задняя парта', 'The back row'}, x = {'Худший ученик решил задачу, которую вы сами решали вечер. Решил неправильно, но красивее.', 'Your worst pupil has solved the problem that took you an evening. Solved it wrong, but more beautifully.'},
    o = { { mark = 'kind', {'Заниматься с ним после уроков', 'Teach him after classes'}, { skl = 4, energy = -14, fame = 3 }, {'Весной он принёс вам правильное решение и попросил тетрадь потолще.', 'In spring he brought the right solution and asked for a thicker notebook.'} },
      { {'Поставить тройку и задуматься', 'Give him a C and think'}, { stress = 3 }, {'Он привык к тройкам. Вы к этой так и не привыкли.', 'He was used to C grades. You never got used to this one.'} } } },
  d_mother = { t = {'Родительница', 'A parent'}, x = {'Мать отличницы требует исправить четвёрку. Она пришла с сумкой, в сумке что-то звенит.', 'The mother of a star pupil wants a B changed. She came with a bag, and something clinks in it.'},
    o = { { mark = 'honest', {'Устроить честную пересдачу', 'Offer a fair retake'}, { try = 5, { skl = 3, rec = 1 }, { stress = 10 }, {'Девочка сдала на пять. Оказалось, она просто терпеть не могла тот четверг.', 'The girl got an A. It turned out she had simply hated that Thursday.'}, {'Теперь вас вызывают к директору вместе с той сумкой.', 'Now you are called to the headmaster together with that bag.'} } },
      { mark = 'crook', {'Исправить и взять сумку', 'Change it and take the bag'}, { cash = 12, mood = -6 }, {'Там были банки с огурцами. Девочка перестала здороваться.', 'It was jars of pickles. The girl stopped saying hello.'} } } },
  d_case = { t = {'Неудобный свидетель', 'An awkward witness'}, x = {'Дело почти выиграно, но вы нашли письмо, которое всё меняет. Его видели только вы и ваш чай.', 'The case is nearly won, but you found a letter that changes everything. Only you and your tea have seen it.'},
    o = { { mark = 'honest', {'Отдать письмо суду', 'Hand the letter to the court'}, { fame = 8, skl = 3, stress = 8 }, {'Дело проиграли. На следующей неделе к вам пришли трое и спросили «того, честного».', 'The case was lost. Next week three people came asking for "the honest one".'} },
      { mark = 'crook', {'Пролить на него чай', 'Spill the tea on it'}, { bonus = 60, stress = 14, mood = -8 }, {'Выиграли. Чай с тех пор кажется вам горьким.', 'You won. Tea has tasted bitter ever since.'} } } },
  d_rumor = { t = {'Горячий материал', 'A hot story'}, x = {'Источник шепчет, что в муке песок. Номер уходит в печать через час, мельник обедает с редактором.', 'A source whispers there is sand in the flour. The issue goes to print in an hour; the miller is having lunch with the editor.'},
    o = { { mark = 'honest', {'Успеть проверить и напечатать', 'Check it in time and print'}, { try = 6, { fame = 12, raise = 5, skl = 4 }, { fame = -6, fine = 20 }, {'Песок был. Теперь на мельнице новый мельник и старый песок в банке под стеклом.', 'There was sand. The mill now has a new miller, and the sand sits in a jar.'}, {'Это был сахар. Мельник принёс вам кекс и адвоката.', 'It was sugar. The miller brought you a cake and a lawyer.'} } },
      { {'Отложить', 'Put it off'}, { stress = 4, skl = 1 }, {'Через неделю это напечатали конкуренты. С ошибкой в слове «песок».', 'A week later a rival printed it. With a mistake in the word "sand".'} } } },
  d_penny = { t = {'Не сходится', 'It does not add up'}, x = {'Баланс не сходится на одиннадцать центов. Завтра отчёт. Все сказали: «Да доложи свои».', 'The balance is off by eleven cents. The report is tomorrow. Everybody said: "Just put in your own."'},
    o = { { {'Искать всю ночь', 'Search all night'}, { try = 4, { raise = 5, skl = 4, energy = -20 }, { energy = -25, stress = 8, skl = 2 }, {'За одиннадцатью центами стояли четыреста долларов и заместитель директора.', 'Behind the eleven cents stood four hundred dollars and a deputy director.'}, {'К утру сходилось всё, кроме вас.', 'By morning everything added up except you.'} } },
      { mark = 'generous', {'Доложить свои', 'Put in your own'}, { cash = -1, stress = 2 }, {'Сошлось. Через месяц не сошлось снова, на те же одиннадцать.', 'It added up. A month later it did not again, by the same eleven.'} } } },
  d_rider = { t = {'Пассажир без билета', 'A rider without a ticket'}, x = {'Старик едет третий круг и смотрит в окно. Билет у него на один.', 'An old man is riding his third round, looking out of the window. His ticket is for one.'},
    o = { { mark = 'kind', {'Пусть едет', 'Let him ride'}, { mood = 8, stress = -6 }, {'На четвёртом круге он показал дом, где родился. Теперь там ваша остановка.', 'On the fourth round he pointed at the house where he was born. It is your stop now.'} },
      { {'Высадить по правилам', 'Put him off by the rules'}, { skl = 1, mood = -5 }, {'Он поблагодарил и пошёл пешком вдоль вашего маршрута.', 'He thanked you and walked along your route.'} } } },
  d_road = { t = {'Объезд', 'A detour'}, x = {'Мост закрыт, груз ждут к шести. Местный мальчик показывает брод и просит за это конфету.', 'The bridge is closed, the load is due by six. A local boy shows a ford and wants a sweet for it.'},
    o = { { {'Ехать вброд', 'Take the ford'}, { try = 3, { bonus = 35, skl = 3 }, { fine = 30, energy = -15 }, {'Воды по ступицу, груз сухой, мальчик сыт.', 'Water to the hubs, the load dry, the boy fed.'}, {'На середине мальчик крикнул, что брод для лошадей.', 'Halfway across the boy shouted that the ford was for horses.'} } },
      { {'Сорок вёрст в объезд', 'Thirty miles round'}, { energy = -12, skl = 1 }, {'Приехали в девять. Груз никуда не торопился, в отличие от хозяина.', 'You came at nine. The load was in no hurry, unlike its owner.'} } } },
  d_salt = { t = {'Соль', 'Salt'}, x = {'Банкет на сорок человек, и вы только что посолили суп второй раз. Первый раз солил ученик.', 'A banquet for forty, and you have just salted the soup for the second time. The apprentice did it first.'},
    o = { { {'Спасать суп', 'Save the soup'}, { try = 0, { skl = 5, bonus = 25 }, { fine = 20, stress = 6 }, {'Картошка, сметана, уверенный вид. Попросили рецепт.', 'Potatoes, cream, a confident look. They asked for the recipe.'}, {'Гости выпили всю воду и два графина компота. Суп остался.', 'The guests drank all the water and two jugs of juice. The soup stayed.'} } },
      { {'Назвать его морским', 'Call it seaman\'s soup'}, { try = 5, { fame = 5, mood = 10 }, { fame = -3, mood = -4 }, {'Моряк за третьим столом прослезился и попросил добавки.', 'A sailor at the third table wept and asked for more.'}, {'Моряк за третьим столом возразил.', 'A sailor at the third table objected.'} } } } },
  d_wire = { t = {'Заодно посмотрите', 'While you are here'}, x = {'Вы пришли на пять минут. Хозяйка открывает вторую дверь: там тоже не работает, и там, и вон там.', 'You came for five minutes. The lady opens a second door: that does not work either, nor that, nor that over there.'},
    o = { { mark = 'kind', {'Починить всё', 'Fix it all'}, { energy = -18, skl = 4, cash = 10, satiety = 15 }, {'К вечеру дом заработал, гудел и кормил вас пирогами.', 'By evening the house worked, hummed and fed you pies.'} },
      { {'Только по наряду', 'Only what is on the order'}, { skl = 1, stress = -2 }, {'Через неделю вызвали снова. Наряд был на девять пунктов, с вашей фамилией.', 'A week later they called again. The order had nine items and your name.'} } } },
  d_sweep = { t = {'Кольцо в листьях', 'A ring in the leaves'}, x = {'Под метлой звякнуло. Золотое, с буквами «Н. и П., навсегда».', 'Something clinked under the broom. Gold, with the letters "N. and P., forever".'},
    o = { { mark = 'honest', {'Искать Н. и П.', 'Look for N. and P.'}, { try = 6, { fame = 7, cash = 15, mood = 10 }, { energy = -8, mood = 2 }, {'Н. нашлась. П. тоже, но в другом доме. Кольцо взяла Н.', 'N. was found. So was P., but in another house. N. took the ring.'}, {'Весь район искал и перезнакомился. Кольцо пока у вас.', 'The whole district searched and got acquainted. The ring is still with you.'} } },
      { mark = 'greedy', {'Сдать в ломбард', 'Pawn it'}, { cash = 30, mood = -7 }, {'Приёмщик прочитал буквы вслух. Можно было и про себя.', 'The pawnbroker read the letters aloud. He could have done it silently.'} } } },
  d_strike = { t = {'Стачка', 'A strike'}, x = {'Люди вышли во двор и не возвращаются. Просят десять процентов и кипяток. Смотрят на вас.', 'People have walked out into the yard and will not go back. They want ten per cent and hot water. They look at you.'},
    o = { { mark = 'brave', {'Выйти и говорить от всех', 'Go out and speak for everybody'}, { try = 5, { raise = 10, fame = 8, stress = 8 }, { fine = 50, stress = 12, fame = 5 }, {'Дали восемь процентов, кипяток и чайник.', 'They gave eight per cent, hot water and a kettle.'}, {'Дали кипяток. Чаю к нему не дали.', 'They gave hot water. No tea with it.'} } },
      { {'Стоять со всеми молча', 'Stand with the rest in silence'}, { fine = 20, mood = 4 }, {'Неделя стояния. Подружились даже те, кто не разговаривал годами.', 'A week of standing. Even those who had not spoken for years made friends.'} },
      { {'Вернуться к работе', 'Go back to work'}, { bonus = 30, fame = -8, mood = -8 }, {'Цех был пустой и гулкий. В столовой вам потом долго наливали без гущи.', 'The shop was empty and echoing. For a long time your soup came without the thick part.'} } } },
  d_invent = { t = {'На обороте квитанции', 'On the back of a receipt'}, x = {'Ночью вы придумали, как делать вашу работу вдвое быстрее. Набросок уместился на квитанции за свет.', 'At night you thought of a way to do your job twice as fast. The sketch fitted on an electricity bill.'},
    o = { { {'Запатентовать · $25', 'Patent it · $25'}, { special = 1 }, need = 25 },
      { {'Отдать начальству', 'Give it to the management'}, { raise = 5, rec = 1 }, {'Внедрили под названием «метод директора». Директор прислал яблоки.', 'It was introduced as "the director\'s method". The director sent apples.'} },
      { {'Просто работать вдвое быстрее', 'Just work twice as fast'}, { energy = 15, stress = -10 }, {'Полдня вы теперь свободны и очень заняты лицом.', 'Half the day you are free and very busy with your face.'} } } },
  d_cat = { t = {'Кот на лестнице', 'A cat on the stairs'}, x = {'У двери сидит кот и смотрит так, будто это вы опоздали.', 'A cat sits by your door and looks as if it were you who is late.'},
    o = { { {'Впустить', 'Let him in'}, { mood = 12, stress = -8, cash = -2 }, {'Он обошёл комнату, выбрал вашу подушку и остался до весны.', 'He walked round the room, chose your pillow and stayed till spring.'} },
      { mark = 'kind', {'Накормить за дверью', 'Feed him outside'}, { mood = 4, cash = -1 }, {'Назавтра их было трое. Он привёл свидетелей.', 'The next day there were three. He had brought witnesses.'} },
      { {'Извиниться и пройти', 'Apologise and walk past'}, { stress = 1 }, {'Он принял извинения. Не сразу.', 'He accepted the apology. Not at once.'} } } },
  d_wallet = { t = {'Кошелёк на скамье', 'A wallet on a bench'}, x = {'В нём $24, фотография собаки и адрес. Вокруг никого, кроме голубя.', 'It holds $24, a photo of a dog and an address. Nobody around but a pigeon.'},
    o = { { mark = 'honest', {'Отнести по адресу', 'Take it to the address'}, { fame = 4, mood = 10, cash = 5 }, {'Открыла собака. За ней вышел хозяин и долго жал вам руку.', 'The dog opened the door. Then came the owner and shook your hand for a long time.'} },
      { mark = 'greedy', {'Взять деньги', 'Take the money'}, { cash = 24, mood = -8, stress = 5 }, {'Голубь всё видел.', 'The pigeon saw everything.'} } } },
  d_lot = { t = {'Лотерейный билет', 'A lottery ticket'}, x = {'На сдачу предлагают билет. «Последний, счастливый», говорит кассирша про каждый.', 'They offer a ticket for your change. "The last one, a lucky one," says the cashier about each of them.'},
    o = { { {'Взять · $2', 'Take it · $2'}, { special = 2 }, need = 2 },
      { {'Лучше пирожок', 'A pie instead'}, { satiety = 15, mood = 4 }, {'Пирожок выиграл сразу.', 'The pie won at once.'} } } },
  d_photo = { t = {'Фотограф на площади', 'The photographer in the square'}, x = {'Он накрывается тканью и просит не дышать. Карточка стоит $3, на ней все выходят умнее.', 'He hides under the cloth and asks you not to breathe. A card costs $3; everybody looks cleverer on it.'},
    o = { { {'Сняться', 'Have it taken'}, { cash = -3, mood = 12 }, {'Вы вышли удивлённ<ым|ой>. На обороте дата, чтобы потом удивиться ещё раз.', 'You look surprised. The date is on the back, so that you can be surprised again.'} },
      { {'Посмотреть, как снимаются другие', 'Watch the others'}, { mood = 5, stress = -3 }, {'Восемь человек не дышали двадцать секунд. Младший победил.', 'A family of eight held its breath for twenty seconds. The youngest won.'} } } },
  d_noise = { t = {'Сосед с трубой', 'The neighbour\'s trumpet'}, x = {'Сосед разучивает марш. Третью неделю, первые шесть нот. Завтра вам рано вставать.', 'The neighbour is learning a march. The third week, the first six notes. You get up early tomorrow.'},
    o = { { {'Постучать и поговорить', 'Knock and talk'}, { try = 5, { mood = 6, stress = -8 }, { stress = 8 }, {'Договорились: он играет, когда вы на работе. Теперь вы скучаете по седьмой ноте.', 'You agreed: he plays while you are at work. Now you miss the seventh note.'}, {'Он решил, что вам нравится, и позвал кума с барабаном.', 'He decided that you liked it and called a friend with a drum.'} } },
      { {'Стучать в ритм', 'Knock to the beat'}, { mood = 10, energy = -8 }, {'К полуночи играл весь дом. Марш получился.', 'By midnight the whole house was playing. The march came out well.'} } } },
  d_old = { t = {'Тяжёлая сумка', 'A heavy bag'}, x = {'Старушка несёт сумку больше себя. На вопрос «вам далеко?» отвечает: «Мне уже нет».', 'An old lady carries a bag bigger than herself. Asked whether she has far to go, she says: "Not any more."'},
    o = { { mark = 'kind', {'Донести', 'Carry it'}, { energy = -8, mood = 10, fame = 2, satiety = 12 }, {'Шестой этаж. В сумке были книги, дома ещё четыре тысячи и варенье.', 'The sixth floor. The bag held books; at home there were four thousand more, and jam.'} },
      { mark = 'coward', {'Пройти мимо', 'Walk past'}, { mood = -5 }, {'Сумку донёс мальчик. Вам он не кивнул.', 'A boy carried the bag. He did not nod to you.'} } } },
  d_class = { t = {'Встреча выпуска', 'The class reunion'}, x = {'Одноклассники собираются через много лет. На приглашении приписка: «Приходи, узнаем по ушам».', 'Old classmates are meeting after many years. A note on the invitation: "Come, we will know you by your ears."'},
    o = { { {'Пойти · $6', 'Go · $6'}, { pick = 3, { { cash = -6, stress = -12, mood = -2 }, {'Все стали начальниками. Вы сказали, что тоже.', 'Everybody has become a boss. You said so too.'} }, { { cash = -6, stress = -12, mood = 14, rec = 1 }, {'Двоечник Петров теперь директор и помнит, кто давал ему списывать.', 'Dull Peters is a director now and remembers who let him copy.'} }, { { cash = -6, stress = -12, mood = 14 }, {'До утра вспоминали учителя физики. Он тоже пришёл.', 'You talked about the physics teacher till morning. He came too.'} } }, need = 6 },
      { {'Написать, что заняты', 'Write that you are busy'}, { mood = -3, energy = 5 }, {'Прислали фотографию. На пустом стуле стоит табличка с вашим именем.', 'They sent a photograph. On the empty chair stands a card with your name.'} } } },
  q_circus = { t = {'Слон на углу','An elephant at the corner'}, x = {'Цирк приехал, а слон не хочет в фургон. Он перегородил улицу, и укротитель смотрит на вас как на специалиста.','The circus has come, and the elephant does not want to get in the van. It blocks the street, and the tamer looks at you as at an expert.'}, o = {
    { {'Предложить слону булку','Offer the elephant a bun'}, { try = 6, { mood = 16, fame = 4 }, { mood = 4, satiety = -5 }, {'Слон пошёл за вами, как за пекарней.','The elephant followed you as if you were a bakery.'}, {'Булку слон взял. И шляпу.','The elephant took the bun. And the hat.'} } },
    { {'Обойти дворами','Go round by the yards'}, { energy = -4, mood = 3 }, {'Во дворе вас обогнал жираф.','In the yard a giraffe overtook you.'} } } },
  q_petard = { t = {'Ракета не взлетела','The rocket did not fly'}, x = {'На празднике соседский мальчик поджёг ракету. Она зашипела и передумала. Все смотрят на вас: вы ближе.','At the fair a neighbour\'s boy lit a rocket. It hissed and changed its mind. Everybody looks at you: you are the nearest.'}, o = {
    { {'Подойти и посмотреть','Go up and look'}, { luck = 75, { fame = 3, mood = 6 }, { health = -7, mood = 4, stress = 5 }, {'Фитиль отсырел. Мальчик разочарован, его мать вас обняла.', 'The fuse was damp. The boy was disappointed, his mother hugged you.'}, {'Бахнуло. Брови отрастут.', 'A bang. The eyebrows will grow back.'} } },
    { {'Отвести всех подальше','Lead everyone away'}, { mood = 5, fame = 3 }, {'Бахнуло через минуту. Пострадала только тыква.','It went off in a minute. Only a pumpkin was hurt.'} } } },
  q_twin = { t = {'Вас приняли за другого','Mistaken for someone'}, x = {'Незнакомец обнимает вас и плачет: «Степан! Живой!» Вокруг уже собирается народ, кто-то побежал за вином.','A stranger hugs you and weeps: "Stepan! Alive!" A crowd is gathering and somebody has run for wine.'}, o = {
    { {'Побыть Степаном вечер','Be Stepan for the evening'}, { try = 5, { satiety = 35, mood = 14, stress = -10 }, { stress = 10, fame = -4 }, {'Степан, оказывается, хорошо пел. Теперь и вы.','Stepan, it turns out, sang well. Now so do you.'}, {'В разгар веселья вошёл Степан.','At the height of the party Stepan walked in.'} } },
    { {'Сказать правду','Tell the truth'}, { mood = 4, fame = 2 }, {'Обняли ещё раз, за честность. Вино всё равно выпили.','They hugged you again, for honesty. The wine was drunk all the same.'} } } },
  q_flat = { t = {'Чужое письмо','Somebody else\'s letter'}, x = {'В ваш ящик попало письмо не вам. Конверт открыт. Первая строка: «Если ты это читаешь, беги».','A letter not for you has come to your box. The envelope is open. The first line: "If you are reading this, run."'}, o = {
    { mark = 'honest', {'Отнести по адресу','Take it to the address'}, { energy = -5, mood = 8, fame = 2 }, {'Это был рецепт торта. «Беги» значило: за маслом.','It was a recipe for a cake. "Run" meant: for butter.'} },
    { {'Побежать','Run'}, { energy = -14, mood = 10, stress = -6 }, {'Куда, неизвестно, зато утро вышло свежее.','Nobody knows where to, but the morning was fresh.'} } } },
  q_bees = { t = {'Рой на балконе','A swarm on the balcony'}, x = {'На вашем подоконнике повис рой пчёл. Гудят деловито, похоже, смотрят жильё.','A swarm of bees hangs on your windowsill. They hum in a businesslike way, as if viewing the flat.'}, o = {
    { {'Снять в коробку самому','Take them into a box yourself'}, { try = 3, { cash = 8, mood = 12 }, { health = -7, stress = 8 }, {'Пасечник заплатил и поклонился вам. Пчёлам тоже.','The beekeeper paid and bowed to you. To the bees as well.'}, {'Договориться не вышло. Нос теперь больше, чем был.','No agreement was reached. The nose is bigger than before.'} } },
    { {'Закрыть окно и ждать','Shut the window and wait'}, { stress = 3 }, {'К вечеру улетели. Квартира их не устроила.','By evening they left. The flat did not suit them.'} } } },
  q_piano = { t = {'Рояль на лестнице','A piano on the stairs'}, x = {'Четверо несут рояль на пятый этаж. На третьем они поняли, что их трое.','Four men are carrying a piano to the fifth floor. On the third they found out there were three of them.'}, o = {
    { {'Подставить плечо','Lend a shoulder'}, { try = 1, { cash = 4, mood = 10, energy = -14 }, { health = -6, energy = -18 }, {'Занесли. Хозяйка сыграла одной рукой, другой платила.','You got it in. The owner played with one hand and paid with the other.'}, {'Рояль доехал до первого этажа сам. С музыкой.','The piano went down to the first floor by itself. With music.'} } },
    { {'Предложить пилу','Offer a saw'}, { mood = 7 }, {'Шутку оценил только рояль.','Only the piano liked the joke.'} } } },
  q_chess = { t = {'Шахматы в сквере','Chess in the square'}, x = {'Старик играет сам с собой и проигрывает. «Садитесь за белых, они меня замучили».','An old man is playing himself and losing. "Take white, they have worn me out."'}, o = {
    { {'Сыграть на деньги · $2','Play for money · $2'}, { try = 4, { cash = 2, mood = 10 }, { cash = -2, mood = 3 }, {'Мат на тридцатом ходу. Старик попросил записать.','Mate on the thirtieth move. The old man asked for it in writing.'}, {'Он подсказывал вам ходы и всё равно выиграл.','He told you the moves and still won.'} } },
    { {'Просто посмотреть','Just watch'}, { stress = -8, mood = 4 }, {'Чёрные начали уважать белых. Вечер вышел хороший.','Black began to respect white. It was a good evening.'} } } },
  q_ring = { t = {'Кольцо в хлебе','A ring in the bread'}, x = {'Вы откусили и чуть не сломали зуб: в булке золотое кольцо с надписью «Навсегда. Не есть».','You took a bite and nearly broke a tooth: there is a gold ring in the bun, engraved "For ever. Do not eat".'}, o = {
    { {'Вернуть пекарю','Give it back to the baker'}, { fame = 5, satiety = 20, mood = 8 }, {'Свадьба состоится. Вам дают хлеб даром, но вы всё равно его просвечиваете.','The wedding is on. You get free bread, but you still hold it to the light.'} },
    { {'Продать','Sell it'}, { cash = 16, mood = -6 }, {'Пекарь женился на другой. Говорят, к лучшему. Говорит это пекарь.','The baker married another. They say it is for the best. It is the baker who says so.'} } } },
  q_vote = { t = {'Спор у колонки','An argument at the pump'}, x = {'Двое спорят, чей петух кричит раньше. Вас зовут в судьи на четыре утра.','Two men argue whose cock crows first. They want you as a judge at four in the morning.'}, o = {
    { {'Прийти в четыре','Come at four'}, { energy = -12, mood = 10, fame = 4 }, {'Первым крикнул сосед, чтобы замолчали. Ничья.','The first to cry out was a neighbour, for silence. A draw.'} },
    { {'Решить сейчас, по голосу','Decide now, by the voice'}, { try = 5, { fame = 3, mood = 6 }, { fame = -2, mood = 4 }, {'Вы назвали обоих тенорами. Обиженных нет.','You called both of them tenors. Nobody was hurt.'}, {'Петухи вас запомнили.','The cocks will remember you.'} } } } },
  q_ladder = { t = {'Маляр и ведро','A painter and a bucket'}, x = {'Сверху крикнули «берегись». Когда сверху кричат «берегись», обычно уже поздно.','Somebody shouted "mind your head" from above. When they shout that, it is usually too late.'}, o = {
    { {'Прыгнуть в сторону','Jump aside'}, { try = 3, { mood = 8 }, { mood = -6, stress = 6 }, {'Ведро упало туда, где вы были. Теперь там стоит зелёный след сапог.','The bucket fell where you had been. There are green boot marks there now.'}, {'Прыгнули точно под ведро. Зелёный вам идёт.','You jumped exactly under the bucket. Green suits you.'} } },
    { {'Посмотреть вверх','Look up'}, { luck = 50, { mood = 6, cash = 3 }, { health = -5, stress = 4 }, {'Это была кисть. Маляр извинился и доплатил за испуг.','It was a brush. The painter apologised and paid for the fright.'}, {'Это было ведро.','It was the bucket.'} } } } },
  q_film = { t = {'Прохожий номер семь','Passer-by number seven'}, when = 1910, x = {'На площади снимают картину. Режиссёр кричит в рупор: «Вы! Да, вы! Идите как обычно, но лучше».','They are shooting a picture in the square. The director shouts through a horn: "You! Yes, you! Walk as usual, but better."'}, o = {
    { {'Пройти','Walk'}, { try = 5, { cash = 5, fame = 6, mood = 12 }, { cash = 2, mood = 5 }, {'Вас оставили в картине. Целых четыре секунды, и все ваши.','You stayed in the picture. Four whole seconds, and all yours.'}, {'Сняли восемнадцать раз. Оставили собаку.','Eighteen takes. They kept the dog.'} } },
    { {'Объяснить режиссёру жизнь','Explain life to the director'}, { mood = 8, energy = -4 }, {'Он записал всё и вычеркнул всё.','He wrote it all down and crossed it all out.'} } } },
  q_swap = { t = {'Чужой чемодан','The wrong suitcase'}, x = {'Чемодан ваш, а внутри три фрака, голубь и пила. Голубь спокоен, он тут давно.','The suitcase is yours, but inside are three tailcoats, a dove and a saw. The dove is calm, it has been here a while.'}, o = {
    { {'Найти фокусника','Find the conjuror'}, { mood = 12, energy = -6, fame = 2 }, {'Он распилил ваш чемодан и вернул целым. Внутри всё выглажено.','He sawed your suitcase in half and gave it back whole. Everything in it was ironed.'} },
    { {'Попробовать фокус самому','Try the trick yourself'}, { try = 3, { cash = 7, mood = 12 }, { mood = 4, stress = 4 }, {'Голубь исчез. Шляпа полна монет.','The dove vanished. The hat is full of coins.'}, {'Голубь исчез. Совсем.','The dove vanished. Altogether.'} } } } },
  q_frost = { t = {'Пальто на снеговике','A coat on a snowman'}, cold = 1, x = {'Кто-то надел на снеговика хорошее пальто с запиской: «Кому холодно, берите. Он привык».','Somebody has put a good coat on a snowman with a note: "Take it if you are cold. He is used to it."'}, o = {
    { {'Взять и оставить своё старое','Take it and leave your old one'}, { health = 3, mood = 10 }, {'Снеговик в вашем старом пальто стал похож на вас.','In your old coat the snowman looks like you.'} },
    { {'Повесить рядом шарф','Hang a scarf beside it'}, { mood = 12, fame = 3, cash = -1 }, {'К утру на снеговике висели сапоги, варежки и чайник.','By morning the snowman had boots, mittens and a kettle.'} } } },
  q_heat = { t = {'Фонтан открыт','The fountain is open'}, hot = 1, x = {'Жара такая, что судья разрешил себе сандалии. Дети купаются в фонтане, дети постарше завидуют.','It is so hot that the judge has allowed himself sandals. Children bathe in the fountain, older children envy them.'}, o = {
    { {'Залезть прямо в одежде','Get in with your clothes on'}, { stress = -16, mood = 14, fame = -1 }, {'Через минуту в фонтане стояла половина управы.','In a minute half the town hall stood in the fountain.'} },
    { {'Продавать лёд','Sell ice'}, { try = 2, { cash = 9, energy = -12 }, { energy = -14, cash = 1 }, {'Распродали всё, включая воду.','You sold everything, the water too.'}, {'Лёд растаял раньше спроса.','The ice melted before the demand.'} } } } },
  q_goat = { t = {'Коза в лавке','A goat in the shop'}, x = {'Коза зашла в канцелярскую лавку и ест бухгалтерские книги. Хозяин почему-то не мешает.','A goat walked into the stationer\'s and is eating the account books. For some reason the owner does not mind.'}, o = {
    { {'Вывести козу','Lead the goat out'}, { fame = 1, mood = 3 }, {'Хозяин расстроился. Завтра ревизия.','The owner was upset. There is an audit tomorrow.'} },
    { {'Подать ей ещё том','Hand her another volume'}, { cash = 6, mood = 8 }, {'Хозяин молча пожал вам руку. В руке были деньги.','The owner shook your hand in silence. There was money in the hand.'} } } },
  q_ghost = { t = {'Стук в стене','A knock in the wall'}, x = {'Третью ночь в стене стучат. Ровно в два. Вежливо, с паузами.','For three nights there has been a knock in the wall. At two exactly. Politely, with pauses.'}, o = {
    { {'Постучать в ответ','Knock back'}, { mood = 10, stress = -4 }, {'Оказался сосед-часовщик: проверял, спите ли вы. Теперь пьёте чай в два.','It was the watchmaker next door, checking whether you slept. Now you have tea at two.'} },
    { {'Вызвать попа, слесаря и кота','Call a priest, a plumber and a cat'}, { cash = -4, stress = -8 }, {'Помог кот.','The cat did it.'} } } },
  q_match = { t = {'Сваха','The matchmaker'}, x = {'Незнакомая дама осмотрела вас, зубы и обувь, записала в книжечку и сказала: «Годитесь. Четверг, шесть часов».','A lady you do not know looked you over, teeth and shoes, wrote in a little book and said: "You will do. Thursday, six."'}, o = {
    { {'Прийти в четверг','Come on Thursday'}, { luck = 55, { mood = 14, stress = -8, satiety = 20 }, { mood = 2, stress = 6 }, {'Вы пришлись не ко двору, зато к столу. Пирогов дали с собой.','You did not suit the family but you suited the table. They gave you pies to take home.'}, {'Ошиблись адресом. Два часа вас сватали к трубе.','It was the wrong address. For two hours they tried to marry you to a chimney.'} } },
    { {'Спросить, что записала','Ask what she wrote'}, { mood = 8 }, {'«Уши хорошие». Это всё.','"Good ears." That was all.'} } } },
  q_debtor = { t = {'Старый должник','An old debtor'}, x = {'Человек перебежал улицу, чтобы вернуть вам долг. Вы ему ничего не одалживали.','A man ran across the street to pay you a debt. You never lent him anything.'}, o = {
    { {'Взять','Take it'}, { cash = 11, mood = 2, stress = 4 }, {'Неделю вы ждали второго, который придёт за долгом.','For a week you expected another man who would come to collect.'} },
    { {'Отказаться','Refuse'}, { fame = 4, mood = 8, rec = 1 }, {'Он рассказал об этом всем. Теперь вам верят в долг.','He told everyone. Now people trust you with money.'} } } },
  q_lamp = { t = {'Фонарь погас','The lamp went out'}, x = {'Во всём квартале темно. Кто-то на ощупь ищет дверь, кто-то поёт, чтобы не было страшно. Поют неплохо.','The whole block is dark. Somebody feels for a door, somebody sings not to be afraid. Not a bad voice.'}, o = {
    { {'Подпевать','Join in'}, { mood = 14, stress = -12 }, {'Когда свет дали, никто не хотел расходиться.','When the light came back nobody wanted to leave.'} },
    { {'Починить самому','Mend it yourself'}, { try = 4, { fame = 7, mood = 8, craft = { 17, 3 } }, { health = -6, stress = 5 }, {'Квартал светится. Вам махали из окон.','The block is lit. People waved from the windows.'}, {'Светились недолго, и только вы.','Something did light up, briefly, and it was you.'} } } } },
  q_lost = { t = {'Потерянный мальчик','A lost boy'}, x = {'Мальчик лет пяти взял вас за руку и сказал: «Я вас нашёл. Теперь ведите».','A boy of about five took your hand and said: "I have found you. Now lead the way."'}, o = {
    { {'Искать его дом','Look for his home'}, { energy = -10, mood = 14, fame = 6 }, {'Дом нашёлся по запаху блинов. Блинов дали и вам.','You found the house by the smell of pancakes. You got some too.'} },
    { {'Отвести в участок','Take him to the police'}, { mood = 4, fame = 2 }, {'К вечеру он командовал всем участком.','By evening he commanded the whole station.'} } } },
  q_stamp = { t = {'Печать пропала','The stamp is gone'}, x = {'В управе исчезла печать. Без неё нельзя жениться, умереть и открыть баню. Очередь до угла.','The town hall stamp has vanished. Without it nobody can marry, die or open a bath house. The queue goes round the corner.'}, o = {
    { {'Вырезать из картошки','Cut one from a potato'}, { try = 0, { bonus = 25, skl = 3, mood = 8 }, { fine = 20, stress = 8 }, {'Орёл вышел толстым, но никто не заметил.','The eagle came out fat, but nobody noticed.'}, {'На третьей свадьбе печать проросла.','By the third wedding the stamp had sprouted.'} } },
    { {'Искать настоящую','Look for the real one'}, { try = 6, { raise = 4, skl = 3 }, { energy = -12, stress = 4 }, {'Ею кололи орехи в архиве.','They were cracking nuts with it in the archive.'}, {'Нашли три зонта, челюсть и заявление о её пропаже. Печати нет.','You found three umbrellas, a set of teeth and a report about losing it. No stamp.'} } } } },
  q_guard = { t = {'Шаги на складе','Steps in the warehouse'}, x = {'Ночь, смена, и кто-то ходит за ящиками. Ходит и вздыхает.','Night, your shift, and somebody walks behind the crates. Walks and sighs.'}, o = {
    { {'Пойти с фонарём','Go with a lantern'}, { try = 0, { bonus = 30, skl = 4 }, { health = -8, stress = 8, skl = 2 }, {'Вор заблудился и обрадовался вам как родному.','The thief was lost and was glad to see you like family.'}, {'Это был медведь из цирка. Он тоже не ожидал.','It was the circus bear. It did not expect you either.'} } },
    { {'Громко читать устав','Read the rule book aloud'}, { skl = 1, mood = 8 }, {'На третьей странице кто-то сдался.','On page three somebody surrendered.'} } } },
  q_string = { t = {'Лопнула струна','A string snapped'}, x = {'Середина концерта, тишина, и лопается струна. В зале кто-то сказал «ой» вместо вас.','The middle of a concert, silence, and a string snaps. Somebody in the hall said "oh" for you.'}, o = {
    { {'Играть на оставшихся','Play on those that are left'}, { try = 0, { fame = 10, skl = 5, mood = 14 }, { fame = -2, stress = 10, skl = 2 }, {'Написали, что это новая школа. Теперь у вас просят именно так.','They wrote it was a new school. Now people ask for it just like that.'}, {'Мелодия дошла до конца, но не вся и не одна.','The tune reached the end, but not all of it, and not alone.'} } },
    { {'Рассказать анекдот','Tell a joke'}, { try = 5, { fame = 5, mood = 10 }, { mood = -5, stress = 6 }, {'Смеялись так, что про музыку забыли.','They laughed so much that they forgot the music.'}, {'Засмеялся только гардеробщик. Через минуту.','Only the cloakroom man laughed. A minute later.'} } } } },
  q_find = { t = {'Что-то под лопатой','Something under the spade'}, x = {'Лопата звякнула. Под ногами сундук, и он не записан ни на кого.','The spade rang. There is a chest under your feet, and it belongs to nobody on paper.'}, o = {
    { {'Открыть вместе со всеми','Open it with everyone'}, { luck = 50, { bonus = 50, mood = 10 }, { mood = 12 }, {'Монеты. Разделили поровну, крик стоял до вечера.','Coins. You shared them equally, and the shouting lasted till evening.'}, {'Внутри ещё одна лопата и записка: «Копайте глубже».','Inside was another spade and a note: "Dig deeper."'} } },
    { {'Закопать и прийти ночью','Bury it and come back at night'}, { try = 6, { cash = 25, stress = 8 }, { health = -5, stress = 12 }, {'Пришли первым. Вторым пришёл начальник.','You came first. The boss came second.'}, {'Ночью там копали уже одиннадцать человек. Вежливо, в очередь.','At night eleven people were digging there already. Politely, in turn.'} } } } },
  q_defend = { t = {'Подзащитный признался','The client confessed'}, x = {'За минуту до заседания подзащитный шепчет: «Вообще-то это я». Судья уже входит.','A minute before the hearing your client whispers: "Actually, it was me." The judge is already coming in.'}, o = {
    { {'Попросить перерыв','Ask for a break'}, { try = 0, { skl = 4, raise = 3 }, { stress = 8, skl = 2 }, {'За перерыв он вернул украденное и получил полгода вместо пяти лет.','During the break he gave back what he stole and got half a year instead of five.'}, {'Судья в перерыве пообедал и подобрел. Но не к вам.','The judge had lunch and grew kinder. But not to you.'} } },
    { {'Сделать вид, что не расслышали','Pretend you did not hear'}, { bonus = 20, stress = 12 }, {'Выиграли. Он прислал вам ваш же портфель.','You won. He sent you your own briefcase.'} } } },
  hd_newyear = { t = {'Новый год', 'New Year'}, x = {'Город {c} не спал до рассвета. На площади ёлка в бумажных цепях, из каждого окна пахнет пирогом.', '{c} stayed up until dawn. There is a tree with paper chains in the square, and every window smells of pie.'},
    more = { {'Часы на ратуше пробили тринадцать раз. Никто не возразил.', 'The town hall clock struck thirteen. Nobody objected.'}, {'Снег лёг ровно к полуночи, будто его заказали.', 'The snow came exactly at midnight, as if ordered.'}, {'Дети загадали каникулы до весны. Взрослые тоже.', 'The children wished for a holiday until spring. So did the adults.'} },
    o = { { {'Накрыть стол и позвать соседей · $6', 'Set a table for the neighbours · $6'}, { cash = -6, satiety = 25, mood = 14, stress = -12, trust = 6 }, {'Стульев не хватило, сидели на ящиках. Разошлись к обеду.', 'There were not enough chairs, so people sat on crates. They left by noon.'} },
      { {'Встретить тихо и подвести итоги', 'Keep it quiet and look back'}, { stress = -14, mood = 5 }, {'Вы записали три вещи, которые удались. Вышло четыре.', 'You wrote down three things that went well. There were four.'} },
      { {'Наняться разносить подарки', 'Deliver presents for pay'}, { cash = 7, energy = -18, mood = 4 }, {'Двадцать шесть дверей, двадцать шесть рюмок компота.', 'Twenty-six doors and twenty-six glasses of fruit punch.'} } } },
  hd_thaw = { t = {'Проводы зимы', 'Farewell to winter'}, x = {'На пустыре жгут соломенную зиму. Блины горячие, снег мокрый, двое уже спорят, кто сильнее.', 'A straw winter is burning on the common. The pancakes are hot, the snow is wet and two men already argue who is stronger.'},
    more = { {'Чучело вышло похожим на мэра. Говорят, случайно.', 'The straw figure looks like the mayor. By chance, they say.'}, {'Лёд на реке треснул с пушечным звуком, и все закричали «ура».', 'The river ice cracked like a cannon and everyone cheered.'} },
    o = { { {'Влезть на столб за сапогами', 'Climb the pole for the boots'}, { try = 1, also = 5, { cash = 9, mood = 12, energy = -14, fame = 3 }, { health = -4, mood = 4, energy = -14 }, {' Сапоги ваши! Они велики, и вы их тут же продали.', ' The boots are yours! Too big, so you sold them at once.'}, {' До сапог не хватило ладони. Зато все видели.', ' You were a hand short of the boots. At least everyone saw.'} } },
      { {'Есть блины, пока дают', 'Eat pancakes while they last'}, { satiety = 40, mood = 8 }, {'На седьмом вы сбились со счёта.', 'You lost count after seven.'} },
      { {'Помириться с теми, с кем ссорились', 'Make peace with people'}, { trust = 10, stress = -8 }, {'В этот день просят прощения первыми. Вы успели.', 'On this day people hurry to apologise first. You were in time.'} } } },
  hd_labour = { t = {'День труда', 'Labour Day'}, x = {'Над улицей натянули полотно, оркестр репетирует один и тот же марш. Завод и мастерские закрыты: сегодня никто не работает, кроме пекаря.', 'A banner hangs across the street and the band practises the same march. Mills and workshops are shut: nobody works today but the baker.'},
    more = { {'Старый рабочий рассказывает, как они добились воскресенья. Раньше его не было.', 'An old worker tells how they won the free Sunday. There used to be none.'}, {'Знаменосец перепутал улицу, и колонна зашла в тупик. Там и пели.', 'The flag-bearer took a wrong turn and the march ended in a blind alley. They sang there.'} },
    o = { { {'Идти в первом ряду', 'March in the front row'}, { fame = 6, mood = 8, energy = -8 }, {'Вас снял фотограф. Вы моргнули.', 'A photographer took your picture. You blinked.'} },
      { {'Посадить с соседями деревья', 'Plant trees with the neighbours'}, { trust = 8, energy = -12, mood = 8, craft = {8, 2} }, {'Десять лип. Внукам будет тень.', 'Ten lime trees. There will be shade for the grandchildren.'} },
      { {'Проспать весь праздник', 'Sleep through it'}, { energy = 25, stress = -8 }, {'Лучшее, что можно сделать в честь труда.', 'The best tribute to labour there is.'} } } },
  hd_fires = { t = {'Ночь костров', 'Night of bonfires'}, x = {'Самая короткая ночь. За городом {c} зажгли костры, девушки и парни плетут венки, старики притворяются, что пришли за травами.', 'The shortest night. Bonfires burn outside {c}, the young weave garlands and the old pretend they came for herbs.'},
    more = { {'Говорят, кто найдёт цветок папоротника, разбогатеет. Находят обычно крапиву.', 'They say a fern flower brings riches. People mostly find nettles.'}, {'Над водой туман, и голоса с того берега кажутся вашими.', 'Mist lies on the water, and voices from the other bank sound like yours.'} },
    o = { { {'Прыгнуть через костёр', 'Jump over the fire'}, { mood = 16, stress = -10, trust = 5, energy = -6 }, {'Подошва задымилась, но вы летели красиво.', 'Your sole smoked a little, but the flight was beautiful.'} },
      { {'Собирать целебные травы', 'Gather healing herbs'}, { meds = 1, health = 3, energy = -8 }, {'Бабка в платке поправила: «Это не зверобой, это зверобоев сосед».', 'An old woman corrected you: "That is not St John\'s wort, that is its neighbour."'} },
      { {'Искать цветок папоротника', 'Look for the fern flower'}, { luck = 8, { cash = 25, mood = 10 }, { mood = 5, energy = -8 }, {' Под папоротником лежал кошелёк. Чей он, не знает никто.', ' There was a purse under the fern. Nobody knows whose.'}, {' Цветка нет. Зато вы видели, как встаёт солнце.', ' No flower. But you saw the sun come up.'} } } } },
  hd_fair = { t = {'Ярмарка урожая', 'Harvest fair'}, x = {'Площадь не узнать: возы, мёд, поросята, карусель на ослиной тяге. Торгуются даже те, кому ничего не нужно.', 'You would not know the square: carts, honey, piglets, a carousel pulled by a donkey. Even people who need nothing are haggling.'},
    more = { {'Тыкву-победительницу везли на двух тачках. Вторая была для гордости хозяина.', 'The winning pumpkin came in two wheelbarrows. The second carried its owner\'s pride.'}, {'Силач поднимает наковальню и просит не показывать его маме.', 'A strongman lifts an anvil and asks people not to tell his mother.'} },
    o = { { {'Запастись на зиму · $8', 'Stock up for winter · $8'}, { cash = -8, rations = 5, mood = 4 }, {'Мука, сало, сушёные яблоки. Продавец добавил горсть орехов.', 'Flour, bacon, dried apples. The seller added a handful of nuts.'} },
      { {'Встать за прилавок со своим ремеслом', 'Sell your own craft'}, { special = 3 } },
      { {'Поставить $5 на бег поросят', 'Bet $5 on the piglet race'}, { luck = 40, { cash = 8, mood = 8 }, { cash = -5, mood = 8 }, {' Ваш прибежал первым. Остальные остановились поесть.', ' Yours came first. The others stopped to eat.'}, {' Ваш добежал до корыта и счёл дело законченным.', ' Yours ran to the trough and considered the job done.'} }, need = 5 } } },
  hd_memory = { t = {'День памяти', 'Remembrance Day'}, x = {'В городе {c} не играет музыка. У камня с именами стоят люди и читают вслух, по очереди.', 'There is no music in {c} today. People stand by the stone with names and take turns reading them aloud.'},
    more = { {'Одно имя прочитали дважды: внук пришёл позже и не слышал.', 'One name was read twice: the grandson came late and had not heard.'}, {'Ветер задул все свечи, кроме одной. От неё зажгли остальные.', 'The wind put out all the candles but one. They lit the rest from it.'} },
    o = { { {'Прочесть имена вместе со всеми', 'Read names with the others'}, { trust = 6, stress = -6, fame = 3 }, {'Последнее имя совпало с вашим. Вы прочли его громче.', 'The last name was the same as yours. You read it louder.'} },
      { {'Вспомнить своих', 'Remember your own'}, { stress = -10, mood = 4 }, {'Вы долго стояли молча. Стало не легче, но ровнее.', 'You stood in silence for a long time. It did not get easier, but steadier.'} },
      { {'Отдать $5 вдовам', 'Give $5 to the widows'}, { cash = -5, fame = 8, mood = 8 }, {'Ящик для денег сколотил сам плотник, у которого никто не вернулся.', 'The box was made by a carpenter to whom nobody came back.'} } } },
  v_quarrel = { t = {'Ссора', 'A quarrel'}, x = {'{n} проходит мимо и не здоровается. Оказывается, кто-то передал {ему|ей} ваши слова. Слова были не ваши, но обида настоящая.', '{n} walks past without a greeting. Someone repeated your words to {him|her}. The words were not yours, but the hurt is real.'},
    more = { {'Дело, кажется, было в лопате, которую вы якобы не вернули.', 'It seems to be about a shovel you supposedly never returned.'}, {'Говорят, вы смеялись над {его|её} шляпой. Шляпа правда смешная.', 'They say you laughed at {his|her} hat. The hat is indeed funny.'}, {'Корень беды: чей-то день рождения, о котором вы забыли.', 'The root of it is a birthday that you forgot.'} },
    o = { { {'Объясниться сразу', 'Explain at once'}, { try = 5, { tr = 4, stress = 2 }, { tr = -12, stress = 5, cold = 1 }, {' Посмеялись и пожали руки.', ' You laughed and shook hands.'}, {' Вышло только хуже: слово за слово.', ' It only got worse, one word after another.'} } },
      { {'Ответить тем же', 'Pay back in kind'}, { tr = -20, stress = -3, mood = -4, cold = 1 }, {'Сказано было много и метко. Теперь тихо.', 'A lot was said, and said well. Now it is quiet.'} },
      { {'Дать остыть', 'Let it cool down'}, { tr = -7, cold = 1 }, {'Иногда время тоже друг, хоть и медлительный.', 'Sometimes time is a friend too, though a slow one.'} } } },
  v_peace = { t = {'Примирение', 'Making up'}, x = {'На лавке у вашей двери сидит {n} и ковыряет доску ногтем. «Глупо вышло, — говорит {он|она}. — Я {принёс|принесла} яблок».', '{n} sits on the bench by your door, picking at the wood. "That was silly," {he|she} says. "I brought apples."'},
    o = { { {'Сесть рядом и взять яблоко', 'Sit down and take an apple'}, { tr = 20, mood = 10, stress = -10, satiety = 5 }, {'Яблоки оказались кислыми. Съели все.', 'The apples were sour. You ate them all.'} },
      { {'Принять извинения, но помнить', 'Accept, but remember'}, { tr = 8, stress = -3 }, {'Мир худой, зато без заноз.', 'A thin peace, but without splinters.'} } } },
  house_leak = { t = {'Капает', 'Dripping'}, x = {'Ночью с потолка упала первая капля. К утру их уже хватает на кастрюлю, ведро и вашу любимую кружку.', 'The first drop fell from the ceiling at night. By morning there are enough for a basin, a bucket and your favourite mug.'},
    o = { { {'Нанять кровельщика · $14', 'Hire a roofer · $14'}, { cash = -14, cond = 1 }, {'Он нашёл в крыше гнездо и аккуратно обошёл его.', 'He found a nest in the roof and carefully worked around it.'} }, { {'Лезть самому', 'Climb up yourself'}, { try = 3, { energy = -20, craft = {4, 3} }, { energy = -20, health = -8, cond = -1 }, {' Сухо! Почти.', ' Dry! Almost.'}, {' Вы спустились быстрее, чем поднялись.', ' You came down faster than you went up.'} } }, { {'Подставить ещё одно ведро', 'Put another basin'}, { cond = -1, stress = 4 }, {'Ночью квартира играет на вёдрах. Мелодия однообразная.', 'At night the house plays the basins. The tune is dull.'} } } },
  house_mice = { t = {'Мыши', 'Mice'}, x = {'Кто-то прогрыз мешок с крупой и оставил записку из трёх точек. По ночам за стеной слышно, как они отмечают.', 'Someone chewed through the grain sack and left a note of three dots. At night you can hear them celebrating behind the wall.'},
    o = { { {'Завести кота', 'Get a cat'}, { mood = 8, stress = -4, cash = -2 }, {'Кот посмотрел на мышей, на вас и лёг спать. Но мыши ушли.', 'The cat looked at the mice, at you, and went to sleep. But the mice left.'} }, { {'Забить щели', 'Block the holes'}, { energy = -12, craft = {4, 1} }, {'Девятнадцать щелей. Двадцатую вы оставили из уважения.', 'Nineteen holes. You left the twentieth out of respect.'} } } },
  house_wall = { t = {'Что за обоями', 'Behind the wallpaper'}, x = {'Обои отошли, а под ними газеты полувековой давности, детский рисунок и заколоченная ниша.', 'The wallpaper came loose. Under it are newspapers half a century old, a child\'s drawing and a boarded-up niche.'},
    o = { { {'Вскрыть нишу', 'Open the niche'}, { pick = 3, { { cash = 18, mood = 8 }, {' Там стояла банка с монетами.', ' There was a jar of coins.'} }, { { mood = 10 }, {' Там лежал оловянный солдатик. Он дождался.', ' There was a tin soldier. He had waited long enough.'} }, { { cond = -1 }, {' Там была труба. Теперь она в комнате.', ' There was a pipe. Now it is in the room.'} } } }, { {'Сохранить рисунок и заклеить', 'Keep the drawing and paper over'}, { mood = 8, stress = -5 }, {'Рисунок повесили в рамку. На нём этот же дом, только с флагом.', 'You framed the drawing. It shows this very house, with a flag.'} } } },
  house_orchard = { t = {'Урожай', 'Harvest'}, x = {'Яблоня решила отыграться за все годы: ветки лежат на земле, соседи приносят вёдра и смотрят с надеждой.', 'The apple tree decided to make up for all the years: its branches lie on the ground, and neighbours come with buckets and hope.'},
    o = { { {'Раздать соседям', 'Give to the neighbours'}, { trust = 8, fame = 4, mood = 8 }, {'Месяц вас угощали вашими же яблоками в разных пирогах.', 'For a month you were treated to your own apples in various pies.'} }, { {'Отвезти на рынок', 'Take to the market'}, { cash = 11, energy = -14 }, {'Купили всё. Даже червивые, «для честности».', 'Everything was sold. Even the wormy ones, "for honesty".'} }, { {'Варить варенье', 'Make jam'}, { rations = 4, energy = -10 }, {'Двадцать банок. Крышек было девятнадцать.', 'Twenty jars. There were nineteen lids.'} } } },
  house_guests = { t = {'Просители', 'Visitors asking'}, x = {'С тех пор как у вас завелись деньги, в дверь стучат чаще. Сегодня трое: дальний родственник, изобретатель и дама из общества помощи.', 'Since you have money, there are more knocks on the door. Three today: a distant relative, an inventor and a lady from the aid society.'},
    o = { { {'Дать обществу $25', 'Give the society $25'}, { cash = -25, fame = 14, mood = 8 }, {'В приюте появились новые одеяла. И ваша фамилия, с ошибкой.', 'The shelter got new blankets. And your surname, misspelled.'} }, { {'Дать изобретателю $30', 'Give the inventor $30'}, { luck = 40, { cash = 45, mood = 4 }, { cash = -30, mood = 4 }, {' Машинка для чистки картошки пошла! Ваша доля уже здесь.', ' The potato peeler sells! Here is your share.'}, {' Аппарат взлетел. Это был аппарат для чистки картошки.', ' The machine took off. It was a potato peeler.'} }, need = 30 }, { {'Никого не принимать', 'See nobody'}, { fame = -4, stress = -2 }, {'За дверью долго спорили, кто из них виноват.', 'They argued outside for a long time about whose fault it was.'} } } },
  -- pages that come only to a hero in a certain state (the gate is a weight rule in 42_self: '!blind:0' and so on)
  s_blind = { t = {'Перекрёсток', 'The crossing'}, x = {'Вы стоите у края и слушаете улицу: копыта, колёса, чей-то смех. Кто-то трогает вас за локоть: «Позвольте, я переведу».', 'You stand at the kerb and listen to the street: hooves, wheels, somebody laughing. Someone touches your elbow: "Allow me to take you across."'},
    o = { { {'Опереться на руку', 'Take the arm'}, { mood = 6, trust = 3 }, {'Он довёл вас до двери и рассказал всю свою жизнь. Жизнь была длинная, дорога короткая.', 'He saw you to the door and told you his whole life. The life was long, the way was short.'} },
      { {'Поблагодарить и перейти самому', 'Thank him and cross alone'}, { stress = 2, mood = 6, fame = 1 }, {'Вы перешли. Сзади кто-то сказал: «Вот это да». Приятно.', 'You crossed. Behind you someone said: "Well I never." It was pleasant.'} } } },
  s_lame = { t = {'Лестница', 'The stairs'}, x = {'Контора на третьем этаже, перил нет. Сверху смотрит [1950:писарь|секретарь] и не знает, спуститься ему или сделать вид, что не видит.', 'The office is on the third floor and there is no rail. The clerk looks down and cannot decide whether to come down or pretend not to see.'},
    o = { { {'Подняться самому', 'Climb up yourself'}, { energy = -12, health = -2, mood = 5 }, {'Наверху [1950:писарь|секретарь] встал. Бумагу подписали без очереди.', 'At the top the clerk stood up. The paper was signed out of turn.'} },
      { {'Попросить его спуститься', 'Ask him to come down'}, { stress = 3, mins = 30 }, {'Он спустился с печатью и [1950:чернильницей|авторучкой]. На ступеньке получилось криво, но печать есть печать.', 'He came down with the stamp and the [1950:inkpot|fountain pen]. On the step it came out crooked, but a stamp is a stamp.'} } } },
  s_deaf = { t = {'Не расслышали', 'Not heard'}, x = {'В лавке вас о чём-то спросили, вы не ответили. Теперь на вас смотрят как на гордеца.', 'In the shop someone asked you something and you did not answer. Now they look at you as if you were proud.'},
    o = { { {'Объяснить, что плохо слышите', 'Explain that you hear badly'}, { fame = 2, mood = 2 }, {'Лавочник теперь говорит с вами громко и по слогам. Со всеми остальными тоже, на всякий случай.', 'The shopkeeper now speaks to you loudly and slowly. To everyone else too, just in case.'} },
      { {'Промолчать и уйти', 'Say nothing and leave'}, { stress = 5, fame = -1 }, {'Вечером в лавке решили, что вы зазнались.', 'In the evening the shop decided you had grown too grand.'} } } },
  s_rich = { t = {'Тень за спиной', 'A shadow behind'}, x = {'От самой конторы за вами идёт оборванный человек. Не просит, просто идёт. На углу он кашляет.', 'From the office a ragged man has been following you. He does not ask, he just walks. At the corner he coughs.'},
    o = { { {'Дать денег на обед · $2', 'Give money for a meal · $2'}, { cash = -2, fame = 2, mood = 4 }, {'Он снял шапку и ушёл. Назавтра у конторы стояли трое. Слух — тоже капитал.', 'He took off his cap and left. The next day three stood by the office. Word of mouth is capital too.'} },
      { {'Отказать и прибавить шагу', 'Refuse him and walk faster'}, { stress = 3 }, {'Он отстал у моста. Вы ещё долго слышали кашель.', 'He fell behind at the bridge. For a long time you could hear the cough.'} } } },
  s_ball = { t = {'Приглашение', 'An invitation'}, x = {'На плотной бумаге с вензелем: благотворительный бал в пользу сирот. Взнос немаленький, но там будут все.', 'On thick paper with a monogram: a charity ball for orphans. The fee is not small, but everyone will be there.'},
    o = { { {'Пойти и пожертвовать · $20', 'Go and donate · $20'}, { cash = -20, fame = 8, mood = 8, energy = -10 }, {'Вас записали в попечители и танцевали с вами три раза. Сироты получили новые башмаки.', 'They made you a trustee and danced with you three times. The orphans got new boots.'} },
      { {'Отослать вежливый отказ', 'Send a polite refusal'}, { fame = -1 }, {'В газете ваше имя не появилось. Появилось имя соседа.', 'Your name was not in the paper. Your neighbour\'s was.'} } } },
  s_bread = { t = {'Вчерашний хлеб', 'Yesterday\'s bread'}, x = {'Булочник закрывает лавку и протягивает вам вчерашнюю буханку. Смотрит в сторону, чтобы не было неловко.', 'The baker is closing up and holds out yesterday\'s loaf. He looks away so that it is not awkward.'},
    o = { { {'Взять и поблагодарить', 'Take it and thank him'}, { satiety = 25, mood = 2 }, {'Хлеб был почти мягкий. Булочник тоже.', 'The bread was nearly soft. So was the baker.'} },
      { {'Отказаться: обойдусь', 'Refuse: I can manage'}, { mood = 4, satiety = -5 }, {'Гордость греет, но плохо кормит.', 'Pride warms you but feeds you poorly.'} } } },
  s_shoes = { t = {'Подмётка', 'The sole'}, x = {'На полпути подмётка отстала и шлёпает по мостовой, как аплодисменты. Сапожник за углом, денег почти нет.', 'Halfway there the sole came loose and slaps the cobbles like applause. The cobbler is round the corner, money is short.'},
    o = { { {'Подвязать бечёвкой', 'Tie it with string'}, { skl = 1, stress = 3 }, {'Держится. Звук остался, но теперь тише.', 'It holds. The sound is still there, only quieter.'} },
      { {'К сапожнику · $3', 'To the cobbler · $3'}, { cash = -3, mood = 3 }, {'Сапожник поставил новую подмётку и сказал, что эти сапоги переживут вас обоих.', 'The cobbler put on a new sole and said these boots would outlive you both.'} } } },
  s_papers = { t = {'Ваши документы', 'Your papers'}, x = {'[1920:Городовой|Постовой] услышал ваш выговор и остановился: «Документы. Откуда прибыли?»', 'The constable heard your accent and stopped: "Papers. Where have you come from?"'},
    o = { { {'Показать спокойно', 'Show them calmly'}, { stress = 4, mins = 20 }, {'Он читал долго, шевеля губами. Вернул, козырнул и долго смотрел вслед.', 'He read for a long time, moving his lips. He gave them back, saluted and watched you go.'} },
      { {'Возмутиться: я здесь живу', 'Protest: I live here'}, { try = 4, { fame = 2, mood = 6 }, { stress = 10, mins = 120 }, {'Прохожие встали на вашу сторону. [1920:Городовой|Постовой] отступил.', 'Passers-by took your side. The constable backed down.'}, {'Два часа в участке. Отпустили, извиняться не стали.', 'Two hours at the station. They let you go and did not apologise.'} } } } },
  s_record = { t = {'Лавочник помнит', 'The shopkeeper remembers'}, x = {'Лавочник узнал вас и вышел из-за прилавка. Встал у полки с часами и не сводит глаз.', 'The shopkeeper knew you and came out from behind the counter. He stands by the shelf of watches and does not take his eyes off you.'},
    o = { { {'Честно расплатиться и пожелать доброго дня', 'Pay honestly and wish him a good day'}, { cash = -1, fame = 2, stress = 2 }, {'В следующий раз он остался за прилавком. Это много.', 'Next time he stayed behind the counter. That is a lot.'} },
      { {'Развернуться и уйти', 'Turn round and leave'}, { mood = -5 }, {'На улице вы поняли, что так и не купили соли.', 'In the street you realised you had still not bought the salt.'} } } },
  s_trusted = { t = {'Отдали на хранение', 'Left in your keeping'}, x = {'Соседка уезжает к сестре и приносит вам шкатулку: «Пусть у вас полежит. Вам я верю».', 'The neighbour is going to her sister and brings you a little box: "Let it stay with you. I trust you."'},
    o = { { {'Взять и запереть', 'Take it and lock it up'}, { fame = 3, trust = 6, mood = 3 }, {'Через месяц она забрала шкатулку и принесла пирог. О вас теперь говорят на всей улице.', 'A month later she took the box back and brought a pie. The whole street talks of you now.'} },
      { {'Отказаться: мало ли что', 'Refuse: you never know'}, { stress = -2 }, {'Шкатулку взял другой сосед. Соседка потом долго здоровалась сухо.', 'Another neighbour took the box. For a long time she greeted you dryly.'} } } },
  s_fence = { t = {'Тихое предложение', 'A quiet offer'}, x = {'В [1950:трактир|бар]е к вам подсел человек с узлом. «Слышал, вы человек понятливый. Тут вещички, без бумаг. Возьмёте за полцены?»', 'In the [1950:tavern|bar] a man with a bundle sat down by you. "I hear you are a sensible person. Some goods here, no papers. Take them for half price?"'},
    o = { { {'Взять узел', 'Take the bundle'}, { try = 3, { cash = 12, stress = 6, mark = 'crook' }, { stress = 12, fame = -6, mark = 'crook' }, {'Вещи разошлись за неделю. Вы стали понятливее.', 'The goods went within a week. You grew more sensible.'}, {'Хозяин узнал свои часы на вашей руке. Скандал вышел громкий.', 'The owner recognised his watch on your wrist. The row was loud.'} } },
      { {'Отказаться и пересесть', 'Refuse and change tables'}, { mark = 'honest', mood = 3 }, {'Человек с узлом нашёл другого понятливого.', 'The man with the bundle found someone else sensible.'} } } },
  s_seat = { t = {'Место в трамвае', 'A seat on the tram'}, x = {'Молодой человек вскакивает и уступает вам место. Вы не помните, когда это началось.', 'A young man jumps up and gives you his seat. You do not remember when this began.'},
    o = { { {'Сесть', 'Sit down'}, { energy = 6, mood = 2 }, {'Сидеть удобно. Обидно немного, но удобно.', 'Sitting is comfortable. A little hurtful, but comfortable.'} },
      { {'Отказаться: постою', 'Refuse: I will stand'}, { energy = -4, mood = 4 }, {'Вы простояли всю дорогу и вышли героем. Колени были против.', 'You stood the whole way and got off a hero. The knees disagreed.'} } } },
  s_vet = { t = {'Однополчанин', 'An old comrade'}, x = {'На рынке вас окликнули по фамилии, как на поверке. Худой человек в шинели без погон, левый рукав заколот булавкой.', 'At the market someone called your surname as at roll-call. A thin man in a greatcoat without straps, the left sleeve pinned up.'},
    o = { { {'Позвать в [1950:трактир|бар] · $3', 'Take him to the [1950:tavern|bar] · $3'}, { cash = -3, mood = 10, stress = -8, trust = 4 }, {'Вспомнили всех по именам. Тех, кто не вернулся, — стоя.', 'You remembered them all by name. Those who did not come back, standing.'} },
      { {'Обнять и спешить дальше', 'Embrace him and hurry on'}, { stress = 6 }, {'Вечером вы долго не могли уснуть: в ушах стояла та переправа.', 'In the evening you could not sleep for a long time: that river crossing was in your ears.'} } } },
  s_scar = { t = {'Девочка смотрит', 'A girl stares'}, x = {'В очереди девочка не сводит глаз с вашего шрама. Мать дёргает её за рукав и краснеет сама.', 'In a queue a girl cannot take her eyes off your scar. Her mother tugs her sleeve and blushes herself.'},
    o = { { {'Рассказать, откуда он', 'Tell her where it came from'}, { mood = 6, fame = 1 }, {'Скоро слушала вся очередь. История вышла длиннее и страшнее, чем было.', 'Soon the whole queue was listening. The story came out longer and more frightening than it was.'} },
      { {'Отвернуться к окну', 'Turn to the window'}, { mood = -4, stress = 3 }, {'Шрам ныл до вечера. Он всегда ноет, когда на него смотрят.', 'The scar ached till evening. It always aches when people look at it.'} } } },
  s_famous = { t = {'Автограф', 'An autograph'}, x = {'Юноша с блокнотом догоняет вас у почты: «Это же вы? Распишитесь, пожалуйста, для мамы. И для меня».', 'A youth with a notebook catches you up by the post office: "It is you, isn\'t it? Sign it, please, for my mother. And for me."'},
    o = { { {'Расписаться и поговорить', 'Sign and talk to him'}, { mood = 8, fame = 2, mins = 20 }, {'Он ушёл, прижимая блокнот к груди. Мама, говорят, повесила страницу в рамку.', 'He went away holding the notebook to his chest. His mother, they say, framed the page.'} },
      { {'Расписаться на ходу', 'Sign without stopping'}, { mood = 2 }, {'Подпись вышла кривая. Юноша всё равно был счастлив.', 'The signature came out crooked. The youth was happy all the same.'} } } },
  s_notor = { t = {'Шёпот за спиной', 'Whispers behind'}, x = {'В очереди при вашем появлении замолкают. Женщина с корзиной переходит в другой конец лавки.', 'In the queue they fall silent when you come in. A woman with a basket moves to the other end of the shop.'},
    o = { { {'Пропустить всех вперёд', 'Let everyone go first'}, { fame = 3, mins = 40, stress = 2 }, {'Через час лавочник сказал: «А вы, оказывается, человек». Это начало.', 'An hour later the shopkeeper said: "So you are a human being after all." It is a start.'} },
      { {'Встать первым: пусть шепчут', 'Go first: let them whisper'}, { stress = -2, fame = -2, mood = 3 }, {'Купили быстро. Вслед сказали такое, что лучше было не слышать.', 'You bought quickly. What they said after you was better not heard.'} } } },
  s_letters = { t = {'Письмо', 'A letter'}, x = {'Почтальон принёс письмо. Почерк красивый, строчки ровные, а прочесть вы не можете ни слова.', 'The postman brought a letter. Fine handwriting, even lines, and you cannot read a word of it.'},
    o = { { {'Попросить соседского мальчишку · $1', 'Ask the neighbour\'s boy · $1'}, { cash = -1, mood = 4 }, {'Мальчишка прочёл громко, с выражением, на весь двор. Теперь двор знает про тётю.', 'The boy read it loudly, with feeling, for the whole yard. Now the yard knows about your aunt.'} },
      { {'Сесть и разбирать по буквам', 'Sit and work it out letter by letter'}, { skl = 1, energy = -10, mins = 120 }, {'Два часа, и вы поняли первую строчку. «Дорогой». Дальше будет легче.', 'Two hours, and you understood the first line. "Dear." It will be easier from here.'} } } },
  s_lecture = { t = {'Просьба учителя', 'The teacher\'s request'}, x = {'Учитель вечерней школы просит: «Прочтите нашим рабочим одну лекцию. Хоть о чём. Им нужно видеть, что учёба к чему-то ведёт».', 'The night-school teacher asks: "Give our workers one lecture. About anything. They need to see that learning leads somewhere."'},
    o = { { {'Прочесть лекцию', 'Give the lecture'}, { energy = -15, fame = 5, mood = 6, mins = 120 }, {'Задали сорок вопросов. На три вы не знали ответа и честно сказали. Это понравилось больше всего.', 'They asked forty questions. You did not know three answers and said so honestly. That was liked best of all.'} },
      { {'Сослаться на дела', 'Plead business'}, { fame = -1 }, {'Учитель кивнул. Он слышит это часто.', 'The teacher nodded. He hears that often.'} } } },
  s_woman = { t = {'Без мужа не положено', 'Not without a husband'}, x = {'Конторщик в банке смотрит поверх очков: «Сударыня, бумаги такого рода у нас подписывает супруг. Или отец».', 'The bank clerk looks over his spectacles: "Madam, papers of this kind are signed by the husband here. Or the father."'},
    o = { { {'Потребовать управляющего', 'Demand the manager'}, { try = 5, { fame = 4, mood = 8 }, { stress = 8, mins = 60 }, {'Управляющий подписал сам и извинился. Конторщик с тех пор встаёт, когда вы входите.', 'The manager signed it himself and apologised. The clerk has stood up ever since when you come in.'}, {'Час ожидания, и тот же ответ, только вежливее.', 'An hour of waiting, and the same answer, only more politely.'} } },
      { {'Уйти и прийти с соседом', 'Leave and come back with a neighbour'}, { stress = 5, mood = -4, mins = 90 }, {'Сосед расписался, не читая. Бумагу приняли сразу.', 'The neighbour signed without reading. The paper was accepted at once.'} } } },
  s_young = { t = {'Молод ещё', 'Too young yet'}, x = {'На собрании жильцов вы подняли руку. Председатель усмехнулся: «Молодёжь потом. Сначала послушаем старших».', 'At the tenants\' meeting you raised your hand. The chairman smiled: "Young people later. First we hear the elders."'},
    o = { { {'Встать и сказать всё равно', 'Stand up and speak anyway'}, { try = 5, { fame = 4, mood = 6 }, { fame = -1, stress = 5 }, {'Вас выслушали. Двое старших потом пожали вам руку.', 'They heard you out. Two of the elders shook your hand afterwards.'}, {'Вас перебили на втором слове. Но запомнили.', 'They cut you off at the second word. But they remembered you.'} } },
      { {'Подождать своей очереди', 'Wait your turn'}, { stress = 3, mins = 60 }, {'Очередь не дошла: собрание закрыли. Зато вы многое узнали о соседях.', 'Your turn never came: the meeting was closed. But you learned a lot about the neighbours.'} } } },
  s_kids = { t = {'Ребёнок заболел', 'The child is ill'}, x = {'Ночью у ребёнка жар. Он горячий, как печка, и просит пить каждые пять минут.', 'At night the child has a fever. Hot as a stove, asking for water every five minutes.'},
    o = { { {'Сидеть до утра', 'Sit up till morning'}, { energy = -25, stress = 8, trust = 6 }, {'Под утро жар спал. Ребёнок уснул, держа вас за палец.', 'Towards morning the fever broke. The child fell asleep holding your finger.'} },
      { {'Бежать за врачом · $6', 'Run for the doctor · $6'}, { cash = -6, energy = -10, stress = 3 }, {'Врач сказал: «Ничего страшного, но хорошо, что позвали». Это стоило каждого цента.', 'The doctor said: "Nothing serious, but good that you called." It was worth every cent.'} } } },
  s_spouse = { t = {'Годовщина', 'The anniversary'}, x = {'Утром на столе записка: «Помнишь, какой сегодня день?» Вы помните. Почти.', 'In the morning a note on the table: "Do you remember what day it is?" You do remember. Almost.'},
    o = { { {'Цветы и ужин · $5', 'Flowers and dinner · $5'}, { cash = -5, mood = 10, stress = -6, trust = 5 }, {'Вспомнили, как познакомились. Каждый рассказал по-своему, оба были правы.', 'You remembered how you met. Each told it differently, both were right.'} },
      { {'Обнять и признаться, что забыли', 'Embrace and confess you forgot'}, { mood = -3, trust = -3 }, {'Простили. Но в следующем году записку повесят на дверь.', 'You were forgiven. But next year the note will be pinned to the door.'} } } },
  s_owed = { t = {'Стук в дверь', 'A knock at the door'}, x = {'Человек в котелке стоит на пороге и вежливо улыбается: «Я по поводу вашего долга. Просто напомнить».', 'A man in a bowler stands on the doorstep smiling politely: "About your debt. Just a reminder."'},
    o = { { {'Пообещать к сроку', 'Promise it on time'}, { stress = 6 }, {'Он записал обещание в книжечку. Книжечка была толстая.', 'He wrote the promise in a little book. The little book was thick.'} },
      { {'Не открывать', 'Do not open'}, { stress = 10, fame = -2 }, {'Он постучал ещё и громко сказал, к кому пришёл. Соседи слышали.', 'He knocked again and said loudly whom he had come for. The neighbours heard.'} } } },
  s_night = { t = {'Ночлежка', 'The doss-house'}, x = {'Мороз крепчает. Сторож ночлежки оглядывает очередь: «Пятеро ещё влезут. Ты, ты и ты».', 'The frost grows sharper. The doss-house keeper looks down the queue: "Five more will fit. You, you and you."'},
    o = { { {'Уступить место старику', 'Give your place to an old man'}, { mark = 'kind', health = -4, fame = 2 }, {'Ночь вы простояли у котельной. Старик утром отдал вам половину хлеба.', 'You spent the night by the boiler house. In the morning the old man gave you half his bread.'} },
      { {'Войти', 'Go in'}, { health = 3, energy = 10 }, {'Нары, кашель, чужие сапоги под головой. Но тепло.', 'Plank beds, coughing, someone\'s boots under your head. But warm.'} } } },
})
-- Ten small stories of the people of the town: title, the first part and its choices, the second part and its choices
local VIL = S.data({
  { {'Часы без стрелок', 'A clock without hands'},
    {'{n} разбирает на столе чужие часы. «Сын собирал. Ушёл в плавание, а часы не закончил. Мне бы одну шестерню».', '{n} has a stranger\'s clock in pieces on the table. "My son was building it. He went to sea and never finished. I need just one gear."'},
    { { {'Выточить шестерню вместе', 'Make the gear together'}, { energy = -14, craft = {7, 4}, tr = 12 }, {'К полуночи часы сказали «тик». До «так» ещё далеко.', 'By midnight the clock said "tick". "Tock" is still far off.'} }, { {'Купить готовую · $5', 'Buy one · $5'}, { cash = -5, tr = 9 }, {'Подошла с третьего удара.', 'It fitted at the third tap.'} } },
    {'Из плавания пришло письмо: сын жив и едет домой. {n} стоит посреди комнаты и не знает, куда поставить часы, чтобы их сразу было видно.', 'A letter came from the sea: the son is alive and coming home. {n} stands in the middle of the room, wondering where to put the clock so it is seen at once.'},
    { { {'Помочь встретить', 'Help to welcome him'}, { tr = 15, mood = 15, stress = -10 }, {'Он вошёл, услышал ход и сразу понял, чьи это руки.', 'He walked in, heard the ticking and knew at once whose hands had done it.'} }, { {'Не мешать семье', 'Leave the family alone'}, { tr = 8, rations = 2 }, {'Наутро у вашей двери стояла корзина.', 'In the morning there was a basket at your door.'} } } },
  { {'Билет до моря', 'A ticket to the sea'},
    {'«Я ни разу не {видел|видела} моря, — говорит {n}. — Коплю на билет одиннадцать лет. Каждый год находится крыша, которая течёт».', '"I have never seen the sea," says {n}. "I have been saving for a ticket for eleven years. Every year some roof leaks."'},
    { { {'Добавить $10 на билет', 'Add $10 for the ticket'}, { cash = -10, tr = 14, mood = 6 }, {'{n} пересчитывает деньги дважды и убирает их в сахарницу.', '{n} counts the money twice and puts it in the sugar bowl.'} }, { {'Рассказать, каким вы его представляете', 'Tell how you imagine it'}, { tr = 9, stress = -6 }, {'Проговорили до темноты. Море вышло с чайками и почему-то с яблонями.', 'You talked until dark. The sea came out with gulls and, for some reason, apple trees.'} } },
    {'{n} {вернулся|вернулась}. Загар, ракушка в кармане и странная тишина. «Оно большое, — говорит {он|она}. — А поговорить там не с кем».', '{n} is back, with a tan, a shell in the pocket and a strange silence. "It is big," {he|she} says. "But there is nobody to talk to."'},
    { { {'Взять ракушку на память', 'Take the shell'}, { tr = 12, mood = 12, stress = -12 }, {'Если приложить к уху, слышно, как {n} рассказывает.', 'Put it to your ear and you can hear {n} telling the story.'} }, { {'Записать рассказ для газеты', 'Write the story for the paper'}, { tr = 10, fame = 8, cash = 6 }, {'Напечатали на второй странице, с рисунком.', 'It was printed on page two, with a drawing.'} } } },
  { {'Письма брату', 'Letters to a brother'},
    {'{n} каждую неделю отправляет брату письмо и не получает ответа. Почтальон признался вам: адреса давно нет, дом снесли.', 'Every week {n} writes to a brother and never hears back. The postman told you that the address is gone: the house was pulled down.'},
    { { {'Сказать правду', 'Tell the truth'}, { tr = 8, stress = 4 }, {'{n} долго {молчал|молчала}. «Я {знал|знала}. Но писать-то надо».', '{n} was silent for a long time. "I knew. But one has to write."'} }, { {'Поискать брата через контору', 'Trace the brother through an office'}, { cash = -4, energy = -10, tr = 12 }, {'Три запроса, две печати, одна надежда.', 'Three requests, two stamps, one hope.'} } },
    {'Пришёл ответ. Не от брата: от его дочери. Она пишет, что отец хранил все письма и стыдился ответить, а теперь она едет познакомиться.', 'An answer came, not from the brother but from his daughter. Her father kept every letter and was ashamed to reply. Now she is coming to meet the family.'},
    { { {'Проводить {v} на станцию', 'Walk {n} to the station'}, { tr = 15, mood = 14 }, {'Они узнали друг друга по одинаковым носам.', 'They knew each other by their noses.'} }, { {'Подарить бумагу и чернила · $3', 'Give paper and ink · $3'}, { cash = -3, tr = 12, stress = -6 }, {'Теперь писать есть кому. Это меняет почерк.', 'Now there is someone to write to. It changes the handwriting.'} } } },
  { {'Гроза', 'Thunder'},
    {'Ударил гром, и {n} оказывается под столом. «Извините. Это с войны. Я и пироги пеку только в ясную погоду».', 'There was a clap of thunder and {n} is under the table. "Sorry. It is from the war. I only bake in clear weather."'},
    { { {'Сесть рядом под стол', 'Sit under the table too'}, { tr = 15, stress = -4 }, {'Под столом оказалось сухо и даже уютно. Говорили о погоде, но о хорошей.', 'It was dry and even cosy there. You talked about the weather, but only the good kind.'} }, { {'Завести громкую музыку', 'Play loud music'}, { tr = 9, mood = 8 }, {'Гром проиграл вальсу по очкам.', 'The thunder lost to a waltz on points.'} } },
    {'Ночью гроза, какой не было лет десять. Стук в дверь: {n}, {мокрый|мокрая} до нитки. «Там мост подмыло. Я {прошёл|прошла} весь город. Помогите людей вывести».', 'The worst storm in ten years. A knock: {n}, wet to the skin. "The bridge is going. I walked the whole town in this. Help me get people out."'},
    { { {'Бежать к мосту', 'Run to the bridge'}, { tr = 18, fame = 14, energy = -25, health = -3 }, {'Вывели семерых и козу. Гремело, а {n} даже не {обернулся|обернулась}.', 'You led out seven people and a goat. It thundered and {n} did not even look round.'} }, { {'Греть воду и принимать людей', 'Heat water and take people in'}, { tr = 13, fame = 8, energy = -12 }, {'К утру в доме спали девять человек, и всем хватило одеял.', 'By morning nine people slept in the house, and there were enough blankets.'} } } },
  { {'Картины в чулане', 'Paintings in the closet'},
    {'Вы искали веник, а нашли холсты: весь город {c}, дом за домом, и на каждом живые лица. «Никому не говорите, — просит {n}. — Засмеют».', 'You were looking for a broom and found canvases: all of {c}, house by house, with living faces. "Do not tell anyone," {n} asks. "They will laugh."'},
    { { {'Промолчать и попросить свой портрет', 'Keep quiet and ask for a portrait'}, { tr = 12, mood = 8 }, {'На портрете вы моложе и будто что-то решили.', 'In the portrait you are younger and seem to have decided something.'} }, { {'Принести хороших красок · $6', 'Bring good paints · $6'}, { cash = -6, tr = 14 }, {'{n} нюхает тюбик, как хлеб.', '{n} smells the tube as if it were bread.'} } },
    {'Город {c} празднует круглую дату, а показать нечего. Вы знаете, чьи холсты лежат в чулане.', '{c} has an anniversary and nothing to show. You know whose canvases are in the closet.'},
    { { {'Уговорить на выставку', 'Talk {him|her} into a show'}, { tr = 14, fame = 12, mood = 12 }, {'Люди находили на картинах себя и плакали. Смеялся только {n}, от счастья.', 'People found themselves in the paintings and cried. Only {n} laughed, out of joy.'} }, { {'Уважать обещание', 'Keep the promise'}, { tr = 18, stress = -6 }, {'Одна картина теперь висит у вас. На обороте: «Тому, кто умеет молчать».', 'One painting hangs at your place now. On the back: "To one who can keep silent."'} } } },
  { {'Груша на меже', 'The pear tree on the border'},
    {'{n} не разговаривает с соседом девять лет. Между дворами растёт груша, и никто не помнит, кто её посадил. Груши гниют.', '{n} has not spoken to the neighbour for nine years. A pear tree grows between the yards, and nobody remembers who planted it. The pears rot.'},
    { { {'Собрать груши и разделить поровну', 'Pick the pears and share them'}, { tr = 10, energy = -10, rations = 2 }, {'Оба взяли ведро молча. Но взяли.', 'Both took a bucket in silence. But they took it.'} }, { {'Поискать запись в архиве', 'Search the archive'}, { tr = 8, craft = {11, 2} }, {'Грушу посадили оба деда, вместе, после пожара.', 'Both grandfathers planted it, together, after a fire.'} } },
    {'Соседа увезли в больницу. {n} смотрит на тёмное окно. «Девять лет я {ждал|ждала}, пока он первый придёт. А если не придёт?»', 'The neighbour was taken to hospital. {n} looks at the dark window. "For nine years I waited for him to come first. What if he never does?"'},
    { { {'Пойти в больницу вместе', 'Go to the hospital together'}, { tr = 16, mood = 10, stress = -6 }, {'Говорили о груше. Договорились на варенье.', 'They talked about the pear tree and agreed on jam.'} }, { {'Отнести от {g} банку варенья', 'Carry a jar of jam from {n}'}, { tr = 11, energy = -6 }, {'Банка вернулась пустой, вымытой и с запиской: «Мало».', 'The jar came back empty and washed, with a note: "Not enough."'} } } },
  { {'Буквы', 'Letters'},
    {'{n} просит прочесть вывеску: «Очки {забыл|забыла}». Очков вы никогда у {него|неё} не видели. «Ладно, — тихо говорит {n}. — Не умею я. Стыдно».', '{n} asks you to read a sign: "I forgot my glasses." You have never seen any glasses. "All right," {n} says quietly. "I cannot read. I am ashamed."'},
    { { {'Учить по вечерам', 'Teach in the evenings'}, { tr = 15, energy = -10, craft = {11, 1} }, {'Первое слово вышло «хлеб». Второе вышло неприличное.', 'The first word was "bread". The second was a rude one.'} }, { {'Записать в вечернюю школу · $4', 'Pay for evening school · $4'}, { cash = -4, tr = 10 }, {'За партой {n} сидит между двумя внуками.', '{n} sits at a desk between two grandchildren.'} } },
    {'Под дверью лежит записка крупными печатными буквами: «СПАСИБА ЗА БУКВЫ. ПРИХАДИ НА ПИРОК. {n}». Три ошибки и ни одной кляксы.', 'There is a note under your door in large letters: "THANK YU FOR THE LETERS. COME FOR PYE. {n}." Three mistakes and not a single blot.'},
    { { {'Прийти на пирог', 'Come for the pie'}, { tr = 14, satiety = 40, mood = 14 }, {'Меню тоже было написано от руки: «Пирок».', 'The menu was handwritten too: "Pye".'} }, { {'Ответить письмом', 'Answer with a letter'}, { tr = 16, mood = 10 }, {'Письмо читали вслух всей улицей. Теперь вам пишут все.', 'The whole street heard it read aloud. Now everyone writes to you.'} } } },
  { {'Красные и чёрные', 'Red and black'},
    {'{n} {должен|должна} $20 за картами и ждёт гостей. «Я отыграюсь, честное слово. Мне бы до субботы».', '{n} owes $20 at cards and is expecting visitors. "I will win it back, honestly. I just need until Saturday."'},
    { { {'Заплатить $20 и забрать колоду', 'Pay the $20 and take the cards'}, { cash = -20, tr = 18 }, {'Колода горела синим пламенем: видимо, была краплёная.', 'The cards burned with a blue flame. They must have been marked.'} }, { {'Сидеть рядом, когда придут', 'Be there when they come'}, { tr = 12, stress = 8, health = -4 }, {'Вдвоём вас не испугались, но и не тронули всерьёз. Дали месяц.', 'They were not afraid of the two of you, but did no real harm. They gave a month.'} }, { {'Не вмешиваться', 'Stay out of it'}, { tr = -8 }, {'В воскресенье у {g} пропали часы и улыбка.', 'On Sunday {n} had no watch and no smile.'} } },
    {'{n} приносит конверт. «Восемь месяцев не {играл|играла}. Здесь долг и сверху. И ещё: я теперь веду счета в артели. Мне доверили кассу, представляете?»', '{n} brings an envelope. "Eight months without a game. Here is what I owe, and more. And I keep the books at the workshop now. They trust me with the till, can you believe it?"'},
    { { {'Взять деньги: это важно', 'Take the money: it matters'}, { cash = 28, tr = 10 }, {'{n} {ушёл|ушла} с прямой спиной.', '{n} left with a straight back.'} }, { {'Вернуть конверт', 'Give it back'}, { tr = 18, mood = 12, rec = 1 }, {'«Тогда я за вас поручусь. У меня теперь есть имя».', '"Then I will vouch for you. I have a name now."'} } } },
  { {'Пёс на станции', 'The dog at the station'},
    {'Каждый день в пять рыжий пёс приходит к поезду. Хозяин уехал и не вернулся. {n} кормит его и сердится: «Дурак. Как я».', 'Every day at five a ginger dog meets the train. Its owner left and never came back. {n} feeds it and grumbles: "Fool. Like me."'},
    { { {'Построить псу будку', 'Build a kennel'}, { energy = -14, tr = 12, craft = {4, 3} }, {'Будку пёс понюхал и лёг рядом. Внутри поселилась кошка.', 'The dog sniffed the kennel and lay down beside it. A cat moved in.'} }, { {'Спросить, кого ждёт {n}', 'Ask who {n} is waiting for'}, { tr = 14, stress = -4 }, {'История на три чашки чая. Конца у неё пока нет.', 'It is a story for three cups of tea. It has no ending yet.'} } },
    {'В пять часов с поезда сошёл человек с палочкой. Рыжий пёс не залаял, а закричал. За спиной у {g} вы видите, как дрожат плечи.', 'At five a man with a stick got off the train. The ginger dog did not bark, it screamed. You see {n}\'s shoulders shaking.'},
    { { {'Обнять {v}', 'Hug {n}'}, { tr = 16, mood = 16, stress = -10 }, {'«Значит, бывает», — сказал{|а}. И купил{|а} билет. В ту сторону, откуда ждали.', '"So it does happen," {he|she} said, and bought a ticket. To the place {he|she} had been waiting for.'} }, { {'Купить псу колбасы · $2', 'Buy the dog a sausage · $2'}, { cash = -2, tr = 12, mood = 14 }, {'Съел, не отходя от хозяина. На поезда больше не смотрит.', 'It ate without leaving its owner. It does not look at trains any more.'} } } },
  { {'Последний вальс', 'The last waltz'},
    {'{n} когда-то {играл|играла} в оркестре. Скрипка в ломбарде, срок выходит в пятницу. «Да и пальцы уже не те», — врёт {он|она}.', '{n} once played in an orchestra. The violin is at the pawnshop and the term ends on Friday. "My fingers are not what they were," {he|she} lies.'},
    { { {'Выкупить скрипку · $14', 'Buy the violin back · $14'}, { cash = -14, tr = 18, mood = 6 }, {'Первые ноты скрипели. Потом весь двор открыл окна.', 'The first notes squeaked. Then the whole yard opened its windows.'} }, { {'Собрать деньги по соседям', 'Collect from the neighbours'}, { energy = -14, tr = 13, trust = 3, fame = 4 }, {'Дали все. Больше всех дал тот, кто жаловался на шум.', 'Everyone gave. The one who used to complain about the noise gave most.'} } },
    {'{n} собирает оркестр: скрипка, гармонь, пила и ложки. Не хватает одного человека. {Он|Она} смотрит на вас.', '{n} is putting a band together: violin, accordion, saw and spoons. One person is missing. {He|She} looks at you.'},
    { { {'Взять ложки', 'Take the spoons'}, { tr = 15, mood = 18, stress = -14, fame = 6 }, {'Вальс получился на четыре с половиной четверти. Танцевали все.', 'The waltz came out in four and a half. Everyone danced.'} }, { {'Продавать билеты', 'Sell the tickets'}, { tr = 10, cash = 12, fame = 4 }, {'Зал полон, стульев не хватило, выручку поделили честно.', 'A full house, not enough chairs, and the takings shared fairly.'} } } },
})
-- On the road: four meetings on foot, three on wheels
local ROAD = S.data({
  { {'Посреди поля стоит дверь. Просто дверь в раме, без дома.','A door stands in the middle of the field. Just a door in its frame, no house.'}, { {'Войти','Go in'}, { mood = 10, stress = -8 }, {'С той стороны такое же поле, но настроение другое.','On the other side is the same field, but the mood is different.'} }, { {'Постучать','Knock'}, { mood = 6, mins = 5 }, {'Никто не открыл. Вежливость ничего не стоит.','Nobody opened. Politeness costs nothing.'} } },
  { {'Косари обедают под берёзой и машут вам ложкой.','Mowers are having lunch under a birch and wave a spoon at you.'}, { {'Сесть с ними','Join them'}, { mins = 40, satiety = 35, mood = 8 }, {'Квас, сало, огурец и новости за три года.','Kvass, bacon, a cucumber and three years of news.'} }, { {'Помочь косить','Help with the mowing'}, { mins = 90, energy = -14, cash = 4, mood = 5 }, {'Прошли два ряда. Заплатили и научили точить косу.','You did two rows. They paid you and taught you to whet a scythe.'} } },
  { {'Мальчишки строят запруду и требуют плату за проход: одну тайну.','Boys are building a dam and ask a toll: one secret.'}, { {'Рассказать тайну','Tell a secret'}, { mood = 10, stress = -10 }, {'Легче стало вам. Тайна уйдёт не дальше ручья.','You feel lighter. The secret will go no farther than the brook.'} }, { {'Перейти вброд','Wade across'}, { mins = 10, health = -1 }, {'Мокрые ноги, зато тайна при вас.','Wet feet, but the secret is still yours.'} } },
  { {'На столбе объявление: «Осторожно, дальше интересно».','A notice on a post: "Careful, it gets interesting further on."'}, { {'Пойти осторожно','Go carefully'}, { mins = 20, mood = 5 }, {'Было интересно: гнездо, радуга и чьи-то танцующие овцы.','It was interesting: a nest, a rainbow and somebody\'s dancing sheep.'} }, { {'Дописать «очень»','Add "very"'}, { mood = 8 }, {'Следующий путник остановился и поправил шляпу.','The next traveller stopped and straightened his hat.'} } },
  { {'На мосту встретились две [1940:телеги|машины]. Ни одна не уступает с утра. У них уже общий костёр.','Two [1940:carts|cars] met on the bridge. Neither has given way since morning. They already share a fire.'}, { {'Помирить','Make peace'}, { mins = 15, mood = 8 }, {'Бросили монету. Она упала в реку, и оба полезли доставать.','They tossed a coin. It fell into the river and both went in after it.'} }, { {'Искать брод','Look for a ford'}, { mins = 35 }, {'Брод был. Рядом с табличкой «брода нет».','There was a ford. By the sign "no ford".'} } },
  { {'Деревенская ярмарка прямо на дороге. Вас окружили баранки.','A village fair right on the road. You are surrounded by bread rings.'}, { {'Купить всего понемногу','Buy a bit of everything'}, { cash = -3, satiety = 30, mood = 10, mins = 25 }, {'Связку баранок вы надели на шею. Теперь это украшение.','You hung a string of bread rings round your neck. It is an ornament now.'} }, { {'Медленно ехать насквозь','Drive slowly through'}, { mins = 15 }, {'На выезде в кузове нашлись двое детей и петух. Вернули.','On the way out you found two children and a cock in the back. You returned them.'} } },
  { {'У дороги стоит печь. Просто печь, тёплая, и из неё пахнет.','An oven stands by the road. Just an oven, warm, with a smell coming from it.'}, { {'Заглянуть','Look inside'}, { satiety = 25, mood = 8, mins = 8 }, {'Пирог и записка «один кусок с человека». Вы поступили честно.','A pie and a note "one slice a person". You were honest.'} }, { {'Подбросить дров','Put some wood in'}, { mood = 10, mins = 5 }, {'Кто-то следующий поест горячего.','The next one will have it hot.'} } },
})
-- the few choices that are not a table of changes
local SPECIAL = {
  function(a)   -- a patent
    S.pay('hero', 'world', 25 * RATE, 'scene')
    if pct(42 + Hero.q(4) * 8) then
      S.pay('world', 'hero', 160 * RATE, 'scene')
      return say(L('Патент купил завод из соседней страны. $160, и ваша фамилия с ошибкой.', 'A plant abroad bought the patent. $160 and your name misspelt.'), a) .. '\n' .. fxs({ fame = 5 }, a)
    end
    return L('Оказалось, это придумали в 1871 году. Тоже на квитанции.', 'It turned out to have been invented in 1871. Also on a bill.')
  end,
  function()    -- a lottery ticket
    S.pay('hero', 'world', 2 * RATE, 'scene')
    local r = S.rnd(1000)
    local n = r <= 2 and 1000 or r <= 30 and 60 or r <= 180 and 5 or 0
    if n > 0 then S.pay('world', 'hero', n * RATE, 'scene') end
    return n == 0 and L('Не выиграл. Кассирша сказала, что так и знала.', 'Nothing. The cashier said she had known it.') or n >= 1000 and L('Тысяча долларов! Кассирша села.', 'A thousand dollars! The cashier sat down.') .. ' (+' .. S.money(n * RATE) .. ')' or L('Выигрыш ', 'You won ') .. S.money(n * RATE) .. '.'
  end,
  function(a)   -- a stall at the fair: the better the hands, the more is sold
    return tell({ cash = 3 + hero().skill // 5 + S.rnd(4), energy = -16, fame = 3 }, a, L('К вечеру прилавок опустел.', 'By evening the stall was empty.'))
  end,
}
-- what the second field of an option comes to
local function outcome(e, a)
  if e.special then return SPECIAL[e.special](a) end
  if e.pick then local c = e[S.rnd(e.pick)]; return tell(c[1], a, say(c[2], a)) end
  local c = Days.spec(e)
  if not c then return fxs(e, a) end
  -- one check for every chance (43_rpg): the result, its degree and the reasons
  local res, n, parts = S.Check.roll(c, (a.id or '?') .. (e.try or e.luck or 0))
  local ok = res >= 0
  local fx = ok and e[1] or e[2]
  if res ~= 1 then
    local c2 = {}
    for k, v in pairs(fx or {}) do c2[k] = v end
    fx = c2
    if res == 2 then fx.mood = (fx.mood or 0) + 6 elseif res == 0 then fx.energy = (fx.energy or 0) - 10; fx.mood = (fx.mood or 0) - 3
    else fx.health = (fx.health or 0) - 3 end
  end
  return tell(fx, a, say(ok and e[3] or e[4], a)) .. '\n' .. S.Check.say(res, n, parts)
end
-- the check of a choice: luck, the skill of the trade, one quality or two
function Days.spec(e)
  if e.luck then return { s = { 6 }, d = 50 - e.luck, dom = 'money' }
  elseif e.try == 0 then return { sk = 'job', d = -10, dom = 'work' }
  elseif e.also then return { s = { e.try, e.also }, d = -5, dom = e.try == 1 and 'phys' or e.try == 5 and 'social' or 'mind' }
  elseif e.try then return { s = { e.try }, d = -5, dom = e.try == 1 and 'phys' or e.try == 5 and 'social' or 'mind' } end
end
-- One page of this game shows them all: a.id says which. The page is read from the card when it is looked at.
-- Answers the page as { t =, x =, o =, more = }
local function pageOf(id)
  local c, n = id:byte(1), tonumber(id:match('%d+'))
  if c == 118 and n then   -- v3a, v3b
    local v = VIL:get(n)
    if not v then return end
    local b = id:sub(-1) == 'b'
    return { t = v[1], x = v[b and 4 or 2], o = v[b and 5 or 3] }
  elseif c == 114 and n then
    local e = ROAD:get(n)
    return e and { t = {'В дороге', 'On the road'}, x = e[1], o = { e[2], e[3] } }
  end
  return PAGES:get(id)
end
local function run(d, o, a)
  local fx = o[2]
  atWork = a.w or false
  local tail = fx and outcome(fx, a) or ''
  local said = o[3] and say(o[3], a) or ''
  local text = said .. (said ~= '' and tail ~= '' and '\n' or '') .. tail
  if text == '' then text = L('Так и сделали.', 'So it was done.') end
  -- the diary keeps the title and the choice in both languages; a choice with a sum in it or on a page about
  -- a person (a name, he or she: not the same in both languages) is left out
  if S.Body and S.Body.busy then return text end  -- automatic habits already log their outcome
  local t, label = d.t, o[1]
  if a.n or a.name or S.T(label):find('[{<$]') then S.news({ '{1}.', '{1}.' }, hero().town, { t[1], t[2] })
  else S.news({ '{1}: {2}.', '{1}: {2}.' }, hero().town, { t[1], t[2] }, { label[1], label[2] }) end
  return text
end
local function cur() local q = S.st.scenes; local e = q and q[1]; return e and e.a end
-- Fixed ids keep saved house scenes and automatic habits usable even without an active queue.
local function pageDef(fixed)
  return setmetatable({
    t = function(a) local d = pageOf(fixed or a.id); return d and S.T(d.t) or '' end,
    x = function(a)
      local d = pageOf(fixed or a.id)
      if not d then return '' end
      local s = say(d.x, a)
      local m = d.more
      if m then s = s .. '\n' .. say(m[(S.year() + #(fixed or a.id)) % #m + 1], a) end
      return s
    end,
    who = function(a) return person(a) end,
  }, { __index = function(_, k)
    -- the choices of the page that is being looked at
    if k ~= 'o' then return end
    local a = cur()
    local id = fixed or a and a.id
    local d = id and pageOf(id)
    if not d then return end
    local out = {}
    for i, o in ipairs(d.o) do
      local need = o.need or (o[2] and not o[2].try and not o[2].luck and (o[2].cash or 0) < 0 and -o[2].cash)
      local c = o[2] and Days.spec(o[2])
      out[i] = { mark = o.mark, function(x) local l = say(o[1], x); return c and l .. ' · ' .. S.Check.word((S.Check.odds(c))) or l end, function(x) return run(d, o, fixed and {id=fixed} or x) end, can = need and function() return short(need) end or nil }
    end
    return out
  end })
end
Scene.def('day',pageDef())
for id in ('house_mice house_wall house_leak house_guests house_orchard'):gmatch('%S+') do
  Scene.def(id,pageDef(id))
end

-- When -----------------------------------------------------------------------------------------------------------
-- What the old trades had is given to the buildings where such work is done; LO and HI are the posts it suits
local PLANT, SELL, COOK, HEAL, TEACH = { 'd_press', 'd_plan' }, { 'd_change', 'd_queue' }, { 'd_salt' }, { 'd_night', 'd_hen' }, { 'd_dunce', 'd_mother' }
local TRADE = {
  farm = { 'd_cow', 'd_hail' }, workshop = { 'd_press', 'd_plan', 'd_wire' }, factory = PLANT, plant = PLANT, sawmill = PLANT,
  mine = { 'd_press', 'q_find' }, market = SELL, shop = SELL, store = { 'd_change', 'd_queue', 'd_penny' },
  tavern = COOK, cafe = COOK, restaurant = COOK, bank = { 'd_penny' }, hospital = HEAL, clinic = HEAL,
  school = TEACH, college = TEACH, university = { 'd_dunce' }, court = { 'd_case', 'q_defend' }, paper = { 'd_rumor' },
  townhall = { 'q_stamp' }, depot = { 'd_rider', 'd_road' }, park = { 'd_sweep' }, port = { 'q_guard' }, station = { 'q_guard' },
  theatre = { 'q_string' }, club = { 'q_string' },
}
local LO = { d_night = 3, d_hen = 3, d_dunce = 3, d_mother = 3, d_penny = 2, d_wire = 2, d_rumor = 2, q_string = 2 }
local HI = { d_press = 3, d_plan = 3, d_change = 2, d_queue = 2, q_find = 1, q_guard = 1, d_cow = 2, d_hail = 2 }
local WORK = { 'd_strike', 'd_invent' }
local STREET = { 'd_cat', 'd_wallet', 'd_lot', 'd_photo', 'd_noise', 'd_old', 'd_class', 'q_circus', 'q_petard', 'q_twin', 'q_flat', 'q_bees',
  'q_piano', 'q_chess', 'q_ring', 'q_vote', 'q_ladder', 'q_film', 'q_swap', 'q_frost', 'q_heat', 'q_goat', 'q_ghost', 'q_match', 'q_debtor',
  'q_lamp', 'q_lost',
  -- by the state of the hero only (42_self AFF gates them)
  's_blind', 's_lame', 's_deaf', 's_rich', 's_ball', 's_bread', 's_shoes', 's_papers', 's_record', 's_trusted', 's_fence', 's_seat',
  's_vet', 's_scar', 's_famous', 's_notor', 's_letters', 's_lecture', 's_woman', 's_young', 's_kids', 's_spouse', 's_owed', 's_night' }
local HOLIDAYS = { { 1, 1, 'hd_newyear' }, { 3, 1, 'hd_thaw' }, { 5, 1, 'hd_labour' }, { 6, 24, 'hd_fires' }, { 9, 28, 'hd_fair' }, { 11, 8, 'hd_memory' } }
Days.TRADE, Days.STREET, Days.WORK, Days.HOLIDAYS = TRADE, STREET, WORK, HOLIDAYS
local NVIL = 10
Days.page = pageOf

-- the clocks of a life: n the next day of an ordinary page, v of a page of somebody the hero knows, h of the home,
-- r of the road, last the day of the last page of any kind, u the stories of people already told (bits)
local function clocks(st)
  st = st or S.st
  local d = st.days
  if not d then
    local day = st.day
    d = { n = day + 12, v = day + 20, h = day + 30, r = day + 3, last = day - 9, u = 0 }
    st.days = d
  end
  st.seen = st.seen or {}
  return d
end
-- some stories want frost, heat or a certain age; none comes back soon
local age = 1 -- S.gap for the day in hand
local function fits(id, gap, tier)
  local at = S.st.seen[id]
  if at and S.st.day - at <= gap * age then return false end
  if tier and (tier < (LO[id] or 1) or tier > (HI[id] or 4)) then return false end
  if id == 'q_frost' or id == 's_night' then return S.winter() end
  if id == 'q_heat' then local m = S.month(); return m >= 6 and m <= 8 end
  if id == 'd_night' then return S.winter() and S.year() < 1960 end
  if id == 'd_road' then return S.year() < 1960 end
  if id == 'd_hail' then local m = S.month(); return m >= 6 and m <= 8 end
  if id == 'd_class' then return S.Hero.age() >= 28 end
  if id == 's_seat' then return Town.pop(S.Hero.town()) >= 1500 end
  if id == 's_spouse' then
    for _, p in ipairs(hero().pp) do if (p.mate or 0) >= 2 and p.town == hero().town then return true end end
    return false
  end
  if id == 's_woman' then return S.year() < 1965 end
  if id == 's_kids' then
    for _, k in ipairs(S.st.fam and S.st.fam.kids or {}) do if not k.away and S.Family.age(k) <= 10 then return true end end
    return false
  end
  return id ~= 'q_film' or S.year() >= 1910
end
-- the pages that can come today, by weight: the hero's own work five times as often as the rest.
-- want nil: the sum of the weights; otherwise the page on which the sum reaches it and whether it is about work
local function walk(want)
  local h, st = hero(), S.st
  local job, sum = h.job, 0
  age = S.gap(1)
  if job and job.town == h.town and not st.way then
    local k = Town.at(st.towns[job.town], job.plot)
    local l = k and TRADE[k.id]
    if l then
      for _, id in ipairs(l) do
        if fits(id, 3360, job.tier) then sum = sum + 500; if want and sum >= want then return id, true end end
      end
    end
    if st.day - job.since >= 56 then
      for _, id in ipairs(WORK) do if fits(id, 5040) then sum = sum + 100; if want and sum >= want then return id, true end end end
    end
  end
  -- the street weighs every page by who the hero is (42_self): some come only to the blind, the rich, the stranger
  for _, id in ipairs(STREET) do if fits(id, 5040) then sum = sum + S.Self.weight(S.Self.AFF:get(id)); if want and sum >= want then return id end end end
  return not want and sum or nil
end
local function push(id, a, d)
  a.id = id
  if not Scene.push('day', a) then return false end
  S.st.seen[id] = S.st.day
  d.last = S.st.day
  return true
end
-- somebody the hero knows comes with something of his own: the first part of a story when they are close enough,
-- the second when they are friends; now and then a quarrel, and three weeks later peace
-- how old a person has to be for each of the ten stories: a son at sea, eleven years of saving, a war behind him
local GROWN = { 45, 30, 40, 30, 18, 35, 18, 18, 25, 25 }
local function people(d)
  local h, st = hero(), S.st
  local n = #h.pp
  if n == 0 then return end
  local dice
  for i = 1, n do
    local p = h.pp[(st.day + i) % n + 1]
    if p.town == h.town and not p.kin and not p.mate and p.age >= 18 then
      local id
      local s = p.vs or 0
      if p.vq then
        if st.day - p.vq >= 21 then id = 'v_peace' end
      elseif s == 0 and p.rel >= 30 then
        if not p.vi then
          local k = S.hash(st.seed, p.n or 1, p.s or 1, 707) % NVIL
          local any
          for j = 0, NVIL - 1 do
            local i = (k + j) % NVIL
            if p.age >= GROWN[i + 1] then
              any = any or i
              if d.u >> i & 1 == 0 then any = i; break end
            end
          end
          p.vi = (any or 4) + 1
        end
        id = 'v' .. p.vi .. 'a'
      elseif s == 1 and p.rel >= 60 then id = 'v' .. p.vi .. 'b'
      elseif s >= 1 and p.rel >= 45 then
        dice = dice or S.rnd(60)
        if dice == 1 then id, dice = 'v_quarrel', 2 end
      end
      if id and push(id, { f = p.f, n = p.n, s = p.s, name = p.name }, d) then
        if id == 'v_peace' then p.vq = nil
        elseif id ~= 'v_quarrel' then p.vs = s + 1; d.u = d.u | 1 << p.vi - 1 end
        d.v = st.day + (st.detail==1 and 56 or st.detail==3 and 14 or 28) + S.rnd(14)
        return true
      end
    end
  end
end
-- One set of events and one cooldown for a family home and a home of one's own.
local function atHome(d)
  local h, st = hero(), S.st
  local home, list = h.home, {}
  if home and home.town == h.town and (home.own or home.kin) then
    local t = st.towns[home.town]
    local k, p = Town.at(t, home.plot)
    if k and k.cap>0 and Town.isOpen(t,home.plot) then
      list[1], list[2] = 'house_mice', 'house_wall'
      if Town.condOf(p) <= 7 then list[#list + 1] = 'house_leak'; list[#list + 1] = 'house_leak' end
      local garden = k.garden
      if home.own and S.House then
        garden = S.House.has('garden')
        if Town.numOf(p)>0 and S.House.has('rent') then list[#list+1]='house_lodger' end
      end
      local m = S.month()
      if garden and (m == 8 or m == 9) then list[#list + 1] = 'house_orchard'; list[#list + 1] = 'house_orchard' end
    end
  end
  if h.cash >= 600 * RATE then list[#list + 1] = 'house_guests' end
  if #list == 0 or S.rnd(3) > 1 then return end
  local id = S.Self.choose(list)
  if id and id ~= d.hl and S.fresh(id, 4) and Scene.push(id, {}) then
    S.fresh(id, 0, true)
    d.hl, d.last = id, st.day
    d.h = st.day + 35 + S.rnd(30)
    return true
  end
end
S.on('night', function()
  local st = S.st
  local h = st and st.hero
  if not h or h.dead or h.health <= 0 then return end
  local d = clocks()
  local day = st.day
  -- a holiday comes on its morning whatever else goes on, but not to a cell or a barrack
  local m, dm = S.month(), day % 28 + 1
  for holiday, e in ipairs(HOLIDAYS) do
    if e[1] == m and e[2] == dm then
      if not (h.jail or h.army) and Scene.waiting()==0 and (S.year()+holiday)%2==0 and S.fresh(e[3],st.detail==3 and 3 or 5) and push(e[3], {}, d) then S.fresh(e[3],0,true) end
      return
    end
  end
  -- nothing comes to the gravely ill, to a cell or a barrack, on top of a page not yet read, or too soon after one
  if h.ill and h.ill.sev == 2 or h.health < 20 or h.jail or h.army or Scene.waiting() > 0 or day - d.last < 3 then return end
  if day - h.day0 < 12 then return end
  if day % 7 == 0 then
    if day >= d.v and people(d) then return end
    if day >= d.h and atHome(d) then return end
  end
  if day < d.n or h.inc and day-(h.inc.day or -10)<3 then return end
  local sum = walk()
  if sum > 0 then
    local id, work = walk(S.rnd(sum))
    if id then push(id, { w = work or nil }, d) end
  end
  d.n = day + (st.detail==1 and 46 or st.detail==3 and 10 or 32) + S.rnd(14)
end)
-- the road: a meeting on a journey on foot or by cart, told when the hero has arrived
local go = S.A and S.A.by.go
if go then
  local old = go.run
  go.run = function(h, t, i, x)
    local text = old(h, t, i, x)
    local mode = x and x.mode and x.mode.id
    if (mode == 'foot' or mode == 'cart') and not h.dead and not (h.jail or h.army) and Scene.waiting() == 0 then
      local d = clocks()
      local day = S.st.day
      if day >= d.r and day - d.last >= 2 and day - h.day0 >= 12 then
        local id = mode == 'foot' and S.rnd(4) or 4 + S.rnd(3)
        if id == d.rl then id = mode == 'foot' and id % 4 + 1 or 5 + (id - 4) % 3 end
        -- hay is cut in summer, and nobody dams a frozen brook
        local m = S.month()
        if id == 2 and (m < 6 or m > 8) then id = 4 elseif id == 3 and S.winter() then id = 1 end
        if push('r' .. id, {}, d) then d.rl = id end
        d.r = day + 28 + S.rnd(28)
      end
    end
    return text
  end
end
