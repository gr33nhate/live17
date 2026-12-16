-- 26_days.lua: ordinary days: every trade has its own stories, and so has the street you live in
local V = App.V
local max, min, round, clamp = App.math.max, App.math.min, App.math.round, App.math.clamp
local L = V.L
local W, Hero, Scene = V.World, V.Hero, V.Scene
local dice = Scene.dice
local function now() return V.elapsed or 0 end
local D = { next = 12, seen = {} }
V.Days = D

-- A decision that depends on a quality of the hero (1 strength .. 6 perception) or on the trade (0)
local function try(n, good, bad, gt, bt)
  return function(p, a)
    local j = V.Jobs and V.Jobs.current
    local v = n == 0 and 3 + Hero.craftLevel(p, j and j.craftId or 3) / 12 or p.stats[n]
    local ok = dice(11) <= v + 1
    local t = ok and gt or bt
    return L(t[1], t[2]) .. ' ' .. Scene.fx(p, ok and good or bad, a)
  end
end
Scene.ext.skl = function(p, v) local j = V.Jobs and V.Jobs.current; if j then Hero.gainCraft(p, j.craftId or 3, v); return L('Навык +', 'Skill +') .. v .. '.' end end
Scene.ext.raise = function(p, v)
  local j = V.Jobs and V.Jobs.current
  if j then j.basePay = (j.basePay or j.weeklyPay) + max(1, round(j.weeklyPay * v / 100)); j.weeklyPay = V.Jobs.effectivePay(p, j.basePay, j.craftId or 3); return L('Жалованье теперь ', 'Pay is now ') .. V.dollars(j.weeklyPay) .. L(' в неделю.', ' a week.') end
end
Scene.ext.fine = function(p, v) local j = V.Jobs and V.Jobs.current; local n = min(p.cash, max(2, round((j and j.weeklyPay or 20) * v / 100))); p.cash = p.cash - n; return L('Вычли ', 'Docked ') .. V.dollars(n) .. '.' end
Scene.ext.bonus = function(p, v) local j = V.Jobs and V.Jobs.current; local n = max(2, round((j and j.weeklyPay or 20) * v / 100)); p.cash = p.cash + n; return L('Премия ', 'A bonus of ') .. V.dollars(n) .. '.' end
Scene.ext.sack = function() if V.Jobs.current then V.Jobs.quit(); return L('Вы без работы. За отработанное заплатили.', 'You are out of work. The days worked were paid.') end end

Scene.add({
  -- farm
  d_cow = { t = {'Корова ушла', 'The cow walked out'}, x = {'Калитку не закрыли, и Зорька ушла в сторону почты. Это не первая её попытка.', 'The gate was left open and Daisy has gone towards the post office. It is not her first attempt.'},
    o = { { {'Догнать и увести', 'Catch her and lead her back'}, try(3, { skl = 3, bonus = 10 }, { energy = -18, mood = -4 }, {'Зорька пошла за коркой хлеба, как за знаменем.', 'Daisy followed a crust of bread like a banner.'}, {'Три круга вокруг почты. Выиграла Зорька.', 'Three laps round the post office. Daisy won.'}) },
      { {'Признаться хозяину', 'Tell the owner'}, { stress = 5, fame = 1 }, {'Хозяин вздохнул и показал ключ от почты. Ему его давно выдали.', 'The owner sighed and showed his key to the post office. They gave it to him long ago.'} } } },
  d_hail = { t = {'Туча с краю', 'A cloud at the edge'}, x = {'Над полем встаёт синяя стена. Сено скошено и лежит. До дождя полчаса.', 'A blue wall rises over the field. The hay is cut and lying. Half an hour to the rain.'},
    o = { { {'Спасать сено до последнего', 'Save the hay to the last'}, try(2, { bonus = 35, energy = -25 }, { energy = -30, health = -4 }, {'Последний воз въехал под крышу вместе с первой каплей.', 'The last cart rolled under the roof together with the first drop.'}, {'Промокли все, включая сено.', 'Everybody got wet, including the hay.'}) },
      { {'Накрыть, что ближе, и бежать', 'Cover what is near and run'}, { energy = -8, skl = 1 }, {'Половину спасли. Другая теперь пахнет рекой.', 'Half was saved. The other half now smells of river.'} } } },
  -- trade
  d_change = { t = {'Лишняя сдача', 'Too much change'}, x = {'Вечером в кассе на $9 больше, чем должно быть. Кто-то сегодня пришёл домой и считает.', 'In the evening the till has $9 too much. Somebody has come home today and is counting.'},
    o = { { {'Повесить объявление', 'Put up a notice'}, { fame = 5, skl = 2, stress = -4 }, {'Пришли четверо. Настоящей оказалась старушка: она назвала номера купюр.', 'Four people came. The real one was an old lady: she knew the numbers of the notes.'} },
      { {'Оставить себе', 'Keep it'}, { cash = 9, mood = -5 }, {'На эти деньги вы купили зонт. В тот же день его забыли в автобусе.', 'You bought an umbrella. You left it on the bus the same day.'} },
      { {'Отдать хозяину', 'Give it to the owner'}, { rec = 1, skl = 1 }, {'Хозяин пересчитал дважды и посмотрел на вас внимательнее.', 'The owner counted it twice and looked at you more closely.'} } } },
  d_queue = { t = {'Последняя пара', 'The last pair'}, x = {'На прилавке одна пара сапог, и двое держатся каждый за свой.', 'There is one pair of boots on the counter and two people hold one each.'},
    o = { { {'Помирить и продать второму галоши', 'Make peace and sell galoshes to the second'}, try(5, { bonus = 20, skl = 3 }, { stress = 8 }, {'Оба ушли довольные. Один в сапогах, другой в убеждении, что галоши лучше.', 'Both left happy: one in boots, the other sure that galoshes are better.'}, {'Теперь у каждого по сапогу и по слову о вас.', 'Now each has one boot and one word about you.'}) },
      { {'Бросить монету', 'Toss a coin'}, { skl = 1, mood = 4 }, {'Монета встала на ребро. Её потом показывали покупателям.', 'The coin landed on its edge. It was shown to customers for a week.'} } } },
  -- workshops and plants
  d_press = { t = {'Звук не тот', 'The wrong sound'}, x = {'Станок звучит иначе, чем вчера. Мастер говорит: «Работает, и ладно». План горит.', 'The machine does not sound like yesterday. The foreman says: "It runs, so be it." The plan is late.'},
    o = { { {'Остановить и проверить', 'Stop it and look'}, try(0, { raise = 4, skl = 3 }, { fine = 15, stress = 5 }, {'Трещина в валу. Ещё час, и вал вышел бы погулять по цеху.', 'A crack in the shaft. One more hour and it would have gone for a walk.'}, {'Ничего не нашли. В масле плавала пуговица мастера.', 'Nothing was found. The foreman\'s button was floating in the oil.'}) },
      { {'Работать дальше', 'Work on'}, try(6, { bonus = 20 }, { hurt = 'arm', stress = 8 }, {'Обошлось. Звук к вечеру стал прежним или вы привыкли.', 'It passed. By evening the sound was right again, or you got used to it.'}, {'Вал всё-таки вышел погулять.', 'The shaft did go for a walk.'}) } } },
  d_plan = { t = {'Ночь перед планом', 'The night before the deadline'}, x = {'До конца месяца сутки, до плана триста штук. Чайник уже стоит на станине.', 'A day to the end of the month, three hundred pieces to the plan. The kettle is already on the machine bed.'},
    o = { { {'Остаться до утра', 'Stay till morning'}, { bonus = 45, energy = -35, stress = 8, skl = 2 }, {'Триста первая деталь вышла в пять утра. Её подписали все.', 'The three hundred and first piece came at five. Everybody signed it.'} },
      { {'Уйти вовремя', 'Leave on time'}, { mood = 5, stress = 3 }, {'План сделали без вас и теперь здороваются чуть тише.', 'The plan was met without you, and now the greetings are a little quieter.'} } } },
  -- medicine
  d_night = { t = {'Ночной вызов', 'A night call'}, x = {'В три часа ночи стучат: роды на хуторе, снег, лошадь одна, дорога тоже.', 'A knock at three in the morning: a birth on a farm, snow, one horse and one road.'},
    o = { { {'Ехать', 'Go'}, try(0, { fame = 10, skl = 4, energy = -25, mood = 12 }, { energy = -30, stress = 12, skl = 3 }, {'Девочка, три двести. Назвали вашим именем, хотя оно и не совсем подходит.', 'A girl, seven pounds. They gave her your name, though it does not quite fit.'}, {'Было трудно, справились едва. Хозяйка сказала спасибо, вы ей не поверили.', 'It was hard and close. The mother said thank you, and you did not believe her.'}) },
      { {'Послать акушерку', 'Send the midwife'}, { stress = 4, fame = -2 }, {'Акушерка вернулась с мёдом и больше не смотрит вам в глаза.', 'The midwife came back with honey and no longer looks you in the eye.'} } } },
  d_hen = { t = {'Гонорар с перьями', 'A fee with feathers'}, x = {'Пациент здоров и беден. Вместо денег он ставит на стол живую курицу. Курица смотрит на вас с надеждой.', 'The patient is well and poor. Instead of money he puts a live hen on the desk. The hen looks at you with hope.'},
    o = { { {'Взять курицу', 'Take the hen'}, { mood = 10, satiety = 15 }, {'Она живёт у вас на кухне и каждое утро платит ещё раз.', 'She lives in your kitchen and pays again every morning.'} },
      { {'Отпустить с миром обоих', 'Let them both go'}, { fame = 6, stress = -5 }, {'На улице теперь кланяются. Курица тоже.', 'People bow to you in the street. So does the hen.'} } } },
  -- school
  d_dunce = { t = {'Задняя парта', 'The back row'}, x = {'Худший ученик решил задачу, которую вы сами решали вечер. Решил неправильно, но красивее.', 'Your worst pupil has solved the problem that took you an evening. Solved it wrong, but more beautifully.'},
    o = { { {'Заниматься с ним после уроков', 'Teach him after classes'}, { skl = 4, energy = -14, fame = 3 }, {'Весной он принёс вам правильное решение и попросил тетрадь потолще.', 'In spring he brought the right solution and asked for a thicker notebook.'} },
      { {'Поставить тройку и задуматься', 'Give him a C and think'}, { stress = 3 }, {'Он привык к тройкам. Вы к этой так и не привыкли.', 'He was used to C grades. You never got used to this one.'} } } },
  d_mother = { t = {'Родительница', 'A parent'}, x = {'Мать отличницы требует исправить четвёрку. Она пришла с сумкой, в сумке что-то звенит.', 'The mother of a star pupil wants a B changed. She came with a bag, and something clinks in it.'},
    o = { { {'Устроить честную пересдачу', 'Offer a fair retake'}, try(5, { skl = 3, rec = 1 }, { stress = 10 }, {'Девочка сдала на пять. Оказалось, она просто терпеть не могла тот четверг.', 'The girl got an A. It turned out she had simply hated that Thursday.'}, {'Теперь вас вызывают к директору вместе с той сумкой.', 'Now you are called to the headmaster together with that bag.'}) },
      { {'Исправить и взять сумку', 'Change it and take the bag'}, { cash = 12, mood = -6 }, {'Там были банки с огурцами. Девочка перестала здороваться.', 'It was jars of pickles. The girl stopped saying hello.'} } } },
  -- law, press, accounts, office
  d_case = { t = {'Неудобный свидетель', 'An awkward witness'}, x = {'Дело почти выиграно, но вы нашли письмо, которое всё меняет. Его видели только вы и ваш чай.', 'The case is nearly won, but you found a letter that changes everything. Only you and your tea have seen it.'},
    o = { { {'Отдать письмо суду', 'Hand the letter to the court'}, { fame = 8, skl = 3, stress = 8 }, {'Дело проиграли. На следующей неделе к вам пришли трое и спросили «того, честного».', 'The case was lost. Next week three people came asking for "the honest one".'} },
      { {'Пролить на него чай', 'Spill the tea on it'}, { bonus = 60, stress = 14, mood = -8 }, {'Выиграли. Чай с тех пор кажется вам горьким.', 'You won. Tea has tasted bitter ever since.'} } } },
  d_rumor = { t = {'Горячий материал', 'A hot story'}, x = {'Источник шепчет, что в муке песок. Номер уходит в печать через час, мельник обедает с редактором.', 'A source whispers there is sand in the flour. The issue goes to print in an hour; the miller is having lunch with the editor.'},
    o = { { {'Успеть проверить и напечатать', 'Check it in time and print'}, try(6, { fame = 12, raise = 5, skl = 4 }, { fame = -6, fine = 20 }, {'Песок был. Теперь на мельнице новый мельник и старый песок в банке под стеклом.', 'There was sand. The mill now has a new miller, and the sand sits in a jar.'}, {'Это был сахар. Мельник принёс вам кекс и адвоката.', 'It was sugar. The miller brought you a cake and a lawyer.'}) },
      { {'Отложить', 'Put it off'}, { stress = 4, skl = 1 }, {'Через неделю это напечатали конкуренты. С ошибкой в слове «песок».', 'A week later a rival printed it. With a mistake in the word "sand".'} } } },
  d_penny = { t = {'Не сходится', 'It does not add up'}, x = {'Баланс не сходится на одиннадцать центов. Завтра отчёт. Все сказали: «Да доложи свои».', 'The balance is off by eleven cents. The report is tomorrow. Everybody said: "Just put in your own."'},
    o = { { {'Искать всю ночь', 'Search all night'}, try(4, { raise = 5, skl = 4, energy = -20 }, { energy = -25, stress = 8, skl = 2 }, {'За одиннадцатью центами стояли четыреста долларов и заместитель директора.', 'Behind the eleven cents stood four hundred dollars and a deputy director.'}, {'К утру сходилось всё, кроме вас.', 'By morning everything added up except you.'}) },
      { {'Доложить свои', 'Put in your own'}, { cash = -1, stress = 2 }, {'Сошлось. Через месяц не сошлось снова, на те же одиннадцать.', 'It added up. A month later it did not again, by the same eleven.'} } } },
  -- driving, kitchens, building, wires and pipes, computers, streets
  d_rider = { t = {'Пассажир без билета', 'A rider without a ticket'}, x = {'Старик едет третий круг и смотрит в окно. Билет у него на один.', 'An old man is riding his third round, looking out of the window. His ticket is for one.'},
    o = { { {'Пусть едет', 'Let him ride'}, { mood = 8, stress = -6 }, {'На четвёртом круге он показал дом, где родился. Теперь там ваша остановка.', 'On the fourth round he pointed at the house where he was born. It is your stop now.'} },
      { {'Высадить по правилам', 'Put him off by the rules'}, { skl = 1, mood = -5 }, {'Он поблагодарил и пошёл пешком вдоль вашего маршрута.', 'He thanked you and walked along your route.'} } } },
  d_road = { t = {'Объезд', 'A detour'}, x = {'Мост закрыт, груз ждут к шести. Местный мальчик показывает брод и просит за это конфету.', 'The bridge is closed, the load is due by six. A local boy shows a ford and wants a sweet for it.'},
    o = { { {'Ехать вброд', 'Take the ford'}, try(3, { bonus = 35, skl = 3 }, { fine = 30, energy = -15 }, {'Воды по ступицу, груз сухой, мальчик сыт.', 'Water to the hubs, the load dry, the boy fed.'}, {'На середине мальчик крикнул, что брод для лошадей.', 'Halfway across the boy shouted that the ford was for horses.'}) },
      { {'Сорок вёрст в объезд', 'Thirty miles round'}, { energy = -12, skl = 1 }, {'Приехали в девять. Груз никуда не торопился, в отличие от хозяина.', 'You came at nine. The load was in no hurry, unlike its owner.'} } } },
  d_salt = { t = {'Соль', 'Salt'}, x = {'Банкет на сорок человек, и вы только что посолили суп второй раз. Первый раз солил ученик.', 'A banquet for forty, and you have just salted the soup for the second time. The apprentice did it first.'},
    o = { { {'Спасать суп', 'Save the soup'}, try(0, { skl = 5, bonus = 25 }, { fine = 20, stress = 6 }, {'Картошка, сметана, уверенный вид. Попросили рецепт.', 'Potatoes, cream, a confident look. They asked for the recipe.'}, {'Гости выпили всю воду и два графина компота. Суп остался.', 'The guests drank all the water and two jugs of juice. The soup stayed.'}) },
      { {'Назвать его морским', 'Call it seaman\'s soup'}, try(5, { fame = 5, mood = 10 }, { fame = -3, mood = -4 }, {'Моряк за третьим столом прослезился и попросил добавки.', 'A sailor at the third table wept and asked for more.'}, {'Моряк за третьим столом возразил.', 'A sailor at the third table objected.'}) } } },
  d_wall = { t = {'Стена ушла', 'The wall has moved'}, x = {'Отвес показывает, что стена второго этажа смотрит на речку. Приёмка завтра.', 'The plumb line says the wall of the second floor is looking at the river. Inspection is tomorrow.'},
    o = { { {'Разобрать и сложить заново', 'Take it down and build again'}, { energy = -30, skl = 5, rec = 1 }, {'К утру стена стояла прямо, а вы нет.', 'By morning the wall stood straight and you did not.'} },
      { {'Подпереть шкафом', 'Prop a wardrobe against it'}, try(5, { bonus = 20 }, { fine = 35, fame = -4 }, {'Комиссия похвалила шкаф.', 'The committee praised the wardrobe.'}, {'Комиссия открыла шкаф.', 'The committee opened the wardrobe.'}) } } },
  d_wire = { t = {'Заодно посмотрите', 'While you are here'}, x = {'Вы пришли на пять минут. Хозяйка открывает вторую дверь: там тоже не работает, и там, и вон там.', 'You came for five minutes. The lady opens a second door: that does not work either, nor that, nor that over there.'},
    o = { { {'Починить всё', 'Fix it all'}, { energy = -18, skl = 4, cash = 10, satiety = 15 }, {'К вечеру дом заработал, гудел и кормил вас пирогами.', 'By evening the house worked, hummed and fed you pies.'} },
      { {'Только по наряду', 'Only what is on the order'}, { skl = 1, stress = -2 }, {'Через неделю вызвали снова. Наряд был на девять пунктов, с вашей фамилией.', 'A week later they called again. The order had nine items and your name.'} } } },
  d_bug = { t = {'Пятница, вечер', 'Friday evening'}, x = {'Программа стала считать зарплату в градусах. Никто ничего не менял, говорят все, кто что-то менял.', 'The program has begun to count wages in degrees. Nobody changed anything, say all those who did.'},
    o = { { {'Остаться и найти', 'Stay and find it'}, try(0, { raise = 6, skl = 5, energy = -20 }, { energy = -25, stress = 10, skl = 2 }, {'Одна запятая. Вы вставили её в рамку.', 'One comma. You had it framed.'}, {'К понедельнику зарплата считалась верно, а отпуск в рублях за килограмм.', 'By Monday wages were right, but holidays were counted per pound.'}) },
      { {'Вернуть вчерашнюю', 'Restore yesterday\'s version'}, { skl = 2, stress = 2 }, {'Помогло. Что это было, не узнает никто.', 'It helped. What it was nobody will ever know.'} } } },
  d_sweep = { t = {'Кольцо в листьях', 'A ring in the leaves'}, x = {'Под метлой звякнуло. Золотое, с буквами «Н. и П., навсегда».', 'Something clinked under the broom. Gold, with the letters "N. and P., forever".'},
    o = { { {'Искать Н. и П.', 'Look for N. and P.'}, try(6, { fame = 7, cash = 15, mood = 10 }, { energy = -8, mood = 2 }, {'Н. нашлась. П. тоже, но в другом доме. Кольцо взяла Н.', 'N. was found. So was P., but in another house. N. took the ring.'}, {'Весь район искал и перезнакомился. Кольцо пока у вас.', 'The whole district searched and got acquainted. The ring is still with you.'}) },
      { {'Сдать в ломбард', 'Pawn it'}, { cash = 30, mood = -7 }, {'Приёмщик прочитал буквы вслух. Можно было и про себя.', 'The pawnbroker read the letters aloud. He could have done it silently.'} } } },
  -- any work
  d_cut = { t = {'Сокращение', 'Layoffs'}, x = {'На доске список: одного человека из вашего отдела уволят. Имя впишут в пятницу карандашом.', 'A list on the board: one person in your department will go. The name will be written in on Friday, in pencil.'},
    o = { { {'Работать так, чтобы не вписали', 'Work so that it is not you'}, try(0, { energy = -15, skl = 3 }, { sack = 1, stress = 15 }, {'Вписали должность, на которой никого не было. Бухгалтерия довольна.', 'They wrote in a post that nobody held. The accounts are happy.'}, {'Вписали вас. Почерк красивый, нажим слабый.', 'They wrote you in. A fine hand, a light touch.'}) },
      { {'Пойти к начальнику поговорить', 'Go and talk to the boss'}, try(5, { raise = 3, stress = 4 }, { sack = 1, stress = 12 }, {'Он сам боялся этой пятницы. Список порвали вместе.', 'He feared that Friday himself. You tore up the list together.'}, {'«Как хорошо, что вы сами зашли», сказал он.', '"How good that you came by yourself," he said.'}) },
      { {'Уйти самому с отступными', 'Leave yourself, with a payoff'}, { bonus = 250, sack = 1 }, {'Вас проводили тортом. Оставшиеся смотрели на торт с завистью.', 'You were seen off with a cake. Those who stayed looked at it with envy.'} } } },
  d_strike = { t = {'Стачка', 'A strike'}, x = {'Люди вышли во двор и не возвращаются. Просят десять процентов и кипяток. Смотрят на вас.', 'People have walked out into the yard and will not go back. They want ten per cent and hot water. They look at you.'},
    o = { { {'Выйти и говорить от всех', 'Go out and speak for everybody'}, try(5, { raise = 10, fame = 8, stress = 8 }, { fine = 50, stress = 12, fame = 5 }, {'Дали восемь процентов, кипяток и чайник.', 'They gave eight per cent, hot water and a kettle.'}, {'Дали кипяток. Чаю к нему не дали.', 'They gave hot water. No tea with it.'}) },
      { {'Стоять со всеми молча', 'Stand with the rest in silence'}, { fine = 20, mood = 4 }, {'Неделя стояния. Подружились даже те, кто не разговаривал годами.', 'A week of standing. Even those who had not spoken for years made friends.'} },
      { {'Вернуться к работе', 'Go back to work'}, { bonus = 30, fame = -8, mood = -8 }, {'Цех был пустой и гулкий. В столовой вам потом долго наливали без гущи.', 'The shop was empty and echoing. For a long time your soup came without the thick part.'} } } },
  d_invent = { t = {'На обороте квитанции', 'On the back of a receipt'}, x = {'Ночью вы придумали, как делать вашу работу вдвое быстрее. Набросок уместился на квитанции за свет.', 'At night you thought of a way to do your job twice as fast. The sketch fitted on an electricity bill.'},
    o = { { {'Запатентовать · $25', 'Patent it · $25'}, function(p, a) if p.cash < 25 then V.err = L('Нужно $25.', 'You need $25.'); return false end; p.cash = p.cash - 25; if dice(12) <= p.stats[4] then p.cash = p.cash + 160; return L('Патент купил завод из соседней страны. $160, и ваша фамилия с ошибкой.', 'A plant abroad bought the patent. $160 and your name misspelt.') .. ' ' .. Scene.fx(p, { fame = 5 }, a) end; return L('Оказалось, это придумали в 1871 году. Тоже на квитанции.', 'It turned out to have been invented in 1871. Also on a bill.') end },
      { {'Отдать начальству', 'Give it to the management'}, { raise = 5, rec = 1 }, {'Внедрили под названием «метод директора». Директор прислал яблоки.', 'It was introduced as "the director\'s method". The director sent apples.'} },
      { {'Просто работать вдвое быстрее', 'Just work twice as fast'}, { energy = 15, stress = -10 }, {'Полдня вы теперь свободны и очень заняты лицом.', 'Half the day you are free and very busy with your face.'} } } },
  -- the street
  d_cat = { t = {'Кот на лестнице', 'A cat on the stairs'}, x = {'У двери сидит кот и смотрит так, будто это вы опоздали.', 'A cat sits by your door and looks as if it were you who is late.'},
    o = { { {'Впустить', 'Let him in'}, { mood = 12, stress = -8, cash = -2 }, {'Он обошёл комнату, выбрал вашу подушку и остался до весны.', 'He walked round the room, chose your pillow and stayed till spring.'} },
      { {'Накормить за дверью', 'Feed him outside'}, { mood = 4, cash = -1 }, {'Назавтра их было трое. Он привёл свидетелей.', 'The next day there were three. He had brought witnesses.'} },
      { {'Извиниться и пройти', 'Apologise and walk past'}, { stress = 1 }, {'Он принял извинения. Не сразу.', 'He accepted the apology. Not at once.'} } } },
  d_wallet = { t = {'Кошелёк на скамье', 'A wallet on a bench'}, x = {'В нём $24, фотография собаки и адрес. Вокруг никого, кроме голубя.', 'It holds $24, a photo of a dog and an address. Nobody around but a pigeon.'},
    o = { { {'Отнести по адресу', 'Take it to the address'}, { fame = 4, mood = 10, cash = 5 }, {'Открыла собака. За ней вышел хозяин и долго жал вам руку.', 'The dog opened the door. Then came the owner and shook your hand for a long time.'} },
      { {'Взять деньги', 'Take the money'}, { cash = 24, mood = -8, stress = 5 }, {'Голубь всё видел.', 'The pigeon saw everything.'} } } },
  d_lot = { t = {'Лотерейный билет', 'A lottery ticket'}, x = {'На сдачу предлагают билет. «Последний, счастливый», говорит кассирша про каждый.', 'They offer a ticket for your change. "The last one, a lucky one," says the cashier about each of them.'},
    o = { { {'Взять · $2', 'Take it · $2'}, function(p) p.cash = max(0, p.cash - 2); local r = dice(1000); local n = r <= 2 and 1000 or r <= 30 and 60 or r <= 180 and 5 or 0; p.cash = p.cash + n; return n == 0 and L('Не выиграл. Кассирша сказала, что так и знала.', 'Nothing. The cashier said she had known it.') or n >= 1000 and L('Тысяча долларов! Кассирша села.', 'A thousand dollars! The cashier sat down.') or L('Выигрыш ', 'You won ') .. V.dollars(n) .. '.' end },
      { {'Лучше пирожок', 'A pie instead'}, { satiety = 15, mood = 4 }, {'Пирожок выиграл сразу.', 'The pie won at once.'} } } },
  d_photo = { t = {'Фотограф на площади', 'The photographer in the square'}, x = {'Он накрывается тканью и просит не дышать. Карточка стоит $3, на ней все выходят умнее.', 'He hides under the cloth and asks you not to breathe. A card costs $3; everybody looks cleverer on it.'},
    o = { { {'Сняться', 'Have it taken'}, function(p, a) if V.Past then V.Past.add(L('Фотография на площади.', 'A photograph in the square.')) end; return Scene.fx(p, { cash = -3, mood = 12 }, a) end, {'Вы вышли удивлённым. На обороте дата, чтобы потом удивиться ещё раз.', 'You look surprised. The date is on the back, so that you can be surprised again.'} },
      { {'Посмотреть, как снимаются другие', 'Watch the others'}, { mood = 5, stress = -3 }, {'Восемь человек не дышали двадцать секунд. Младший победил.', 'A family of eight held its breath for twenty seconds. The youngest won.'} } } },
  d_noise = { t = {'Сосед с трубой', 'The neighbour\'s trumpet'}, x = {'Сосед разучивает марш. Третью неделю, первые шесть нот. Завтра вам рано вставать.', 'The neighbour is learning a march. The third week, the first six notes. You get up early tomorrow.'},
    o = { { {'Постучать и поговорить', 'Knock and talk'}, try(5, { mood = 6, stress = -8 }, { stress = 8 }, {'Договорились: он играет, когда вы на работе. Теперь вы скучаете по седьмой ноте.', 'You agreed: he plays while you are at work. Now you miss the seventh note.'}, {'Он решил, что вам нравится, и позвал кума с барабаном.', 'He decided that you liked it and called a friend with a drum.'}) },
      { {'Стучать в ритм', 'Knock to the beat'}, { mood = 10, energy = -8 }, {'К полуночи играл весь дом. Марш получился.', 'By midnight the whole house was playing. The march came out well.'} } } },
  d_old = { t = {'Тяжёлая сумка', 'A heavy bag'}, x = {'Старушка несёт сумку больше себя. На вопрос «вам далеко?» отвечает: «Мне уже нет».', 'An old lady carries a bag bigger than herself. Asked whether she has far to go, she says: "Not any more."'},
    o = { { {'Донести', 'Carry it'}, { energy = -8, mood = 10, fame = 2, satiety = 12 }, {'Шестой этаж. В сумке были книги, дома ещё четыре тысячи и варенье.', 'The sixth floor. The bag held books; at home there were four thousand more, and jam.'} },
      { {'Пройти мимо', 'Walk past'}, { mood = -5 }, {'Сумку донёс мальчик. Вам он не кивнул.', 'A boy carried the bag. He did not nod to you.'} } } },
  d_class = { t = {'Встреча выпуска', 'The class reunion'}, x = {'Одноклассники собираются через много лет. На приглашении приписка: «Приходи, узнаем по ушам».', 'Old classmates are meeting after many years. A note on the invitation: "Come, we will know you by your ears."'},
    o = { { {'Пойти · $6', 'Go · $6'}, function(p, a) local r = dice(3); return Scene.fx(p, { cash = -6, stress = -12, mood = r == 1 and -2 or 14, rec = r == 2 and 1 or nil }, a) .. ' ' .. (r == 1 and L('Все стали начальниками. Вы сказали, что тоже.', 'Everybody has become a boss. You said so too.') or r == 2 and L('Двоечник Петров теперь директор и помнит, кто давал ему списывать.', 'Dull Peters is a director now and remembers who let him copy.') or L('До утра вспоминали учителя физики. Он тоже пришёл.', 'You talked about the physics teacher till morning. He came too.')) end },
      { {'Написать, что заняты', 'Write that you are busy'}, { mood = -3, energy = 5 }, {'Прислали фотографию. На пустом стуле стоит табличка с вашим именем.', 'They sent a photograph. On the empty chair stands a card with your name.'} } } },
})
local TRADE = {
  [8] = { 'd_cow', 'd_hail' }, [9] = { 'd_change', 'd_queue' }, [12] = { 'd_night', 'd_hen' }, [13] = { 'd_dunce', 'd_mother' }, [14] = { 'd_case' }, [15] = { 'd_rumor' }, [11] = { 'd_penny' },
  [19] = { 'd_rider', 'd_road' }, [20] = { 'd_salt' }, [21] = { 'd_wall' }, [17] = { 'd_wire' }, [18] = { 'd_wire' }, [22] = { 'd_bug' }, [10] = { 'd_sweep' },
}
for c = 1, 7 do TRADE[c] = { 'd_press', 'd_plan' } end
local WORK = { 'd_cut', 'd_strike', 'd_invent' }
local STREET = { 'd_cat', 'd_wallet', 'd_lot', 'd_photo', 'd_noise', 'd_old', 'd_class' }
D.STREET, D.TRADE, D.try = STREET, TRADE, try
-- Work is lost not only by fault: the worse things are in the town, the more often
local function layoff(p, led)
  local j = V.Jobs and V.Jobs.current
  if not p.alive or V.noEvents or not j or (j.weeksWorked or 0) < 8 or V.Trip and V.Trip.away() or (V.EduLaw.prisonDays or 0) > 0 then return end
  local ec = V.Civic.econState(W.Cities()[j.cid])
  local share = ({ decline = 25, stagnant = 12, stable = 5, boom = 2 })[ec.id] or 5 -- promille a week
  if (j.tier or 1) >= 3 then share = share * 0.6 end
  if dice(10000) > share * 10 then return end
  local n = j.weeklyPay
  local s = L('Вас сократили: ', 'You were laid off: ') .. (j.employer or '') .. L('. Выдали недельный расчёт, ', '. You got a week of pay, ') .. V.dollars(n) .. '.'
  V.Jobs.quit(); p.cash = p.cash + n; p.stress = min(100, (p.stress or 0) + 10); D.off = { j.cid, now() + (({ decline = 42, stagnant = 28 })[ec.id] or 14) }
  s = s .. L(' Хорошие места в городе заняты, пока есть только простая работа.', ' Good posts in town are taken; for now there is only simple work.')
  V.log(L('Работа', 'Job'), s)
  if led and not led.stopReason then led.stopReason = s end
end
-- After a layoff the town has only simple work for some weeks; another town is open
function D.shut(cid) return D.off and D.off[1] == cid and now() < D.off[2] and D.off[2] - now() or nil end
local function week(p, led)
  layoff(p, led)
  local cid = W.S(V.hero)
  if not p.alive or now() < D.next or not cid or (V.EduLaw.prisonDays or 0) > 0 or Scene.q[1] or V.Trip and V.Trip.away() then return end
  local j = V.Jobs and V.Jobs.current
  local list = {}
  local function from(src, n, gap) for _, k in ipairs(src or {}) do if (not D.seen[k] or now() - D.seen[k] > gap) and (not D.fits or D.fits(k)) then for _ = 1, n do list[#list + 1] = k end end end end
  if j then from(TRADE[j.craftId or 3], 5, 400); if (j.weeksWorked or 0) >= 8 then from(WORK, 1, 900) end end
  from(STREET, 1, 900)
  local k = list[1] and list[dice(#list)]
  if k and Scene.push(k, { c = cid }) then D.seen[k] = now() end
  D.next = now() + 9 + dice(14)
end
App.reg('days', { reset = function() D.next, D.seen, D.off = 12, {}, nil end, week_end = week, extra = function() return { n = D.next, s = D.seen, o = D.off } end, setExtra = function(x) D.next, D.seen, D.off = x.n or 0, x.s or {}, x.o end })
