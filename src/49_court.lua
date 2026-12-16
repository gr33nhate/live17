-- 49_court.lua: the court. A judge hears witnesses, finds the liar and chooses a sentence; a barrister answers the prosecutor before twelve jurors.
-- A juror's odd job and the hero's own speech in a case of their own use the same games
local V = App.V
local fl, min, max, round, clamp = App.math.fl, App.math.min, App.math.max, App.math.round, App.math.clamp
local L, H, Pen, Rules, O = V.L, V.Hands, V.Pen, V.Rules, V.Odds
local G, finish, act, dice = H.G, H.finish, H.act, V.Scene.dice
local Gigs, EduLaw = V.Gigs, V.EduLaw
local function T(v) return L(v[1], v[2]) end

-- who, a woman, age, gravity (1 a fine, 2 works, 3 prison is the usual sentence), the charge; four witnesses: who, words against, words for
local CASE = {
  { {'Фёдор Кряж','Fedor Kryazh'}, false, 52, 1, {'Увёл с площади памятник осла. Памятник бронзовый, весит как осёл.','Made off with the statue of a donkey from the square. It is bronze and weighs as much as a donkey.'}, {
    { {'Дворник','The sweeper'}, {'Видел ночью тачку, а в тачке уши.','I saw a barrow at night, and ears in the barrow.'}, {'Той ночью он чинил мне крышу до утра.','That night he mended my roof until morning.'} },
    { {'Скупщик металла','The scrap dealer'}, {'Приносил копыто. Спрашивал, беру ли остальное.','He brought a hoof and asked if I took the rest.'}, {'Бронзу мне принёс другой, в шляпе.','Another man brought me bronze, one in a hat.'} },
    { {'Соседка','A neighbour'}, {'В сарае стоит что-то под простынёй и блестит.','Something stands under a sheet in the shed, and it shines.'}, {'Под простынёй в сарае комод. Я сама накрывала.','Under the sheet in the shed is a chest. I covered it myself.'} },
    { {'Следы','The tracks'}, {'Колея от площади ведёт к его воротам.','The wheel marks lead from the square to his gate.'}, {'Колея кончается у чужих ворот, через улицу.','The wheel marks end at another gate, across the street.'} } } },
  { {'Клара Мюллер','Clara Muller'}, true, 44, 2, {'Продавала жителям билеты на конец света. Конец света не состоялся, деньги не вернула.','Sold tickets for the end of the world. The end did not take place and the money was not returned.'}, {
    { {'Покупатель','A buyer'}, {'Взял два билета в партер. Вот они.','I took two seats in the stalls. Here they are.'}, {'Билеты продавала женщина выше на голову.','The tickets were sold by a woman a head taller.'} },
    { {'Типография','The printer'}, {'Заказ на билеты подписан её рукой.','The order for the tickets is in her hand.'}, {'Заказывал мужчина, платил мелочью.','A man placed the order and paid in small change.'} },
    { {'Квитанции банка','Bank slips'}, {'Вклад внесён на другой день после продажи.','A deposit was made the day after the sale.'}, {'На её счёте весь год одни и те же два доллара.','Her account has held the same two dollars all year.'} },
    { {'Астроном','An astronomer'}, {'Она спрашивала у меня удобную дату.','She asked me for a convenient date.'}, {'Весь тот вечер она спорила со мной, что конца не будет.','All that evening she argued with me that there would be no end.'} } } },
  { {'Семён Дратва','Semyon Dratva'}, false, 29, 2, {'Угнал трамвай и развёз пассажиров по домам, до самого подъезда.','Stole a tram and took the passengers home, right to their doors.'}, {
    { {'Вагоновожатый','The driver'}, {'Узнаю его: он ещё поблагодарил за ключ.','I know him: he thanked me for the key.'}, {'У того была борода. Этот бреется с рождения.','That one had a beard. This one was born shaven.'} },
    { {'Пассажирка','A passenger'}, {'Довёз прямо до кухни. Лицо запомнила.','He took me right to the kitchen. I remember the face.'}, {'Вёз другой, он пел. Этот петь не умеет.','It was another, he sang. This one cannot sing.'} },
    { {'Фуражка','The cap'}, {'На угнанном трамвае нашли его фуражку.','His cap was found on the stolen tram.'}, {'Фуражка с трамвая ему на три размера велика.','The cap from the tram is three sizes too big for him.'} },
    { {'Буфетчица депо','The depot barmaid'}, {'Он весь вечер хвастался, что трамвай проще телеги.','All evening he boasted that a tram is easier than a cart.'}, {'До закрытия сидел у меня и плакал о коньках.','He sat with me until closing time and cried about skates.'} } } },
  { {'Вера Тихая','Vera Tikhaya'}, true, 61, 1, {'Подменила на выставке кота-чемпиона своим. Жюри заметило через неделю.','Swapped the champion cat at a show for her own. The jury noticed in a week.'}, {
    { {'Хозяйка чемпиона','The champion\'s owner'}, {'Мой кот отзывается на Цезаря. Этот отзывается на суп.','My cat answers to Caesar. This one answers to soup.'}, {'Кот, кажется, всё-таки мой. Он похудел от славы.','I think it is my cat after all. Fame has made him thin.'} },
    { {'Сторож выставки','The show\'s guard'}, {'Она вошла с одной корзиной, вышла с другой.','She came in with one basket and left with another.'}, {'Корзину я проверил. Там было вязание.','I checked the basket. There was knitting in it.'} },
    { {'Ветеринар','The vet'}, {'У кота на выставке нет шрама чемпиона.','The cat on show lacks the champion\'s scar.'}, {'Шрам на месте. Просто кота помыли.','The scar is there. The cat has been washed, that is all.'} },
    { {'Мальчик с леденцом','A boy with a sweet'}, {'Бабушка сказала коту: «Терпи, станешь великим».','Granny told the cat: "Bear it, you will be great."'}, {'Котов менял дядя в очках. Он дал мне леденец.','A man with glasses swapped the cats. He gave me a sweet.'} } } },
  { {'Антон Рубец','Anton Rubets'}, false, 38, 3, {'Поджог собственную лавку, чтобы получить страховку. Сгорела и соседняя.','Set fire to his own shop for the insurance. The next one burned down too.'}, {
    { {'Страховой агент','The insurer'}, {'Сумму он удвоил за три дня до пожара.','He doubled the sum three days before the fire.'}, {'Страховка кончилась в прошлом месяце, он забыл продлить.','The policy ran out last month, he forgot to renew it.'} },
    { {'Пожарный','A fireman'}, {'Загорелось в трёх углах сразу. Само так не умеет.','It caught in three corners at once. Fire cannot do that by itself.'}, {'Началось с проводки. Я показал бы, но она сгорела.','It began with the wiring. I would show you, but it burned.'} },
    { {'Сосед-лавочник','The next shopkeeper'}, {'Накануне он вынес из лавки любимое кресло.','The day before he carried his favourite chair out of the shop.'}, {'Он вытащил из огня мой сундук, а свой не успел.','He dragged my chest out of the fire and had no time for his own.'} },
    { {'Билет на поезд','A train ticket'}, {'Билет куплен заранее, в один конец.','The ticket was bought early, one way.'}, {'По билету он был в другом городе весь день.','By the ticket he was in another town all day.'} } } },
  { {'Ян Ветров','Jan Vetrov'}, false, 24, 3, {'Ограбил кассу цирка. Клоуны преследовали грабителя, но упали, по привычке.','Robbed the circus till. The clowns gave chase but fell over, by habit.'}, {
    { {'Кассирша','The cashier'}, {'Маска сползла. Это он, и нос тот же.','The mask slipped. It is he, and the nose is the same.'}, {'Грабитель был левша. Этот крестится правой.','The robber was left-handed. This one crosses himself with the right.'} },
    { {'Силач','The strongman'}, {'Я держал его за рукав. Рукав остался у меня, подходит.','I held him by the sleeve. The sleeve stayed with me, and it fits.'}, {'Рукав остался у меня. Ему он мал.','The sleeve stayed with me. It is too small for him.'} },
    { {'Хозяйка комнат','The landlady'}, {'Заплатил за полгода вперёд, весь мелочью.','He paid half a year ahead, all in coins.'}, {'Весь вечер он мыл у меня пол, я стояла рядом.','All evening he washed my floor, I stood by.'} },
    { {'Попугай факира','The fakir\'s parrot'}, {'Повторяет: «Тихо, Ян, тихо».','It keeps saying: "Quiet, Jan, quiet."'}, {'Повторяет: «Быстрее, Гриша».','It keeps saying: "Faster, Grisha."'} } } },
  { {'Ольга Зимина','Olga Zimina'}, true, 35, 2, {'Лечила горожан сахарной водой под видом эликсира. Горожане чувствовали себя прекрасно.','Treated townsfolk with sugar water under the name of elixir. The townsfolk felt splendid.'}, {
    { {'Аптекарь','The pharmacist'}, {'Сахар она брала у меня мешками.','She bought sugar from me by the sack.'}, {'Травы она брала у меня, дорогие и настоящие.','She bought herbs from me, dear and real.'} },
    { {'Больной','A patient'}, {'Выпил двадцать бутылок. Болеть перестал, зубов нет.','I drank twenty bottles. The illness is gone, and so are the teeth.'}, {'Мне она честно сказала: «Это сироп, идите к врачу».','She told me honestly: "This is syrup, go to a doctor."'} },
    { {'Этикетка','The label'}, {'На этикетке: «От всего. И от этого тоже».','The label says: "For everything. And for that too."'}, {'На этикетке мелко, но честно: «Сироп».','The label says in small but honest print: "Syrup".'} },
    { {'Помощница','Her assistant'}, {'Мы разливали под песни. Рецепт умещался на ногте.','We bottled it singing. The recipe fitted on a fingernail.'}, {'Эликсир варил её бывший партнёр, он и уехал с кассой.','Her former partner brewed the elixir, and he left with the till.'} } } },
  { {'Илья Громов','Ilya Gromov'}, false, 47, 1, {'Три года выдавал себя за городские часы: звонил в колокол, когда вздумается.','For three years posed as the town clock, ringing the bell whenever he liked.'}, {
    { {'Звонарь','The bell-ringer'}, {'Верёвка стёрта под его мозоль.','The rope is worn to his callus.'}, {'Мозоль у него от скрипки, колокол тут ни при чём.','His callus is from the violin, the bell has nothing to do with it.'} },
    { {'Опоздавший жених','A late bridegroom'}, {'Я видел его на башне. Он махнул и пробил пять. Было три.','I saw him on the tower. He waved and struck five. It was three.'}, {'На башне был человек с рыжей бородой.','There was a man with a ginger beard on the tower.'} },
    { {'Журнал башни','The tower book'}, {'Подпись его, время любое.','The signature is his, the time is any.'}, {'По журналу в те дни он лежал в больнице.','By the book he lay in hospital on those days.'} },
    { {'Часовщик','The watchmaker'}, {'Он приносил стрелки и просил «забыть».','He brought me the hands and asked me to "forget".'}, {'Часы сломались сами. Я докладывал, бумага у мэра.','The clock broke by itself. I reported it, the mayor has the paper.'} } } },
  { {'Гертруда Вольф','Gertrude Wolf'}, true, 58, 4, {'Отравила трёх мужей подряд. Все трое хвалили её грибной суп.','Poisoned three husbands in a row. All three had praised her mushroom soup.'}, {
    { {'Аптекарь','The pharmacist'}, {'Мышьяк она брала от мышей. Мышей у неё нет.','She bought arsenic for mice. She has no mice.'}, {'Мышьяк брала соседка. Я перепутал дома.','The neighbour bought the arsenic. I mixed up the houses.'} },
    { {'Кухарка','The cook'}, {'Сама суп не ела никогда. Говорила, бережёт фигуру.','She never ate the soup. She said she was keeping her figure.'}, {'Суп ели всем домом. Добавки просила и я.','The whole house ate the soup. I had seconds too.'} },
    { {'Страховые полисы','The insurance papers'}, {'Три полиса, один почерк, одна неделя.','Three policies, one hand, one week.'}, {'Полисы оформлял сын первого мужа, на себя.','The first husband\'s son took them out, for himself.'} },
    { {'Врач','The doctor'}, {'У всех троих одно и то же. И одна и та же тарелка.','All three had the same thing. And the same plate.'}, {'Старость, простуда и лестница. Я сам писал заключения.','Old age, a cold and a staircase. I wrote the papers myself.'} } } },
  { {'Роман Стригун','Roman Strigun'}, false, 33, 4, {'Ограбил банк и застрелил сторожа. Взял ровно на новую шляпу.','Robbed a bank and shot the watchman. He took just enough for a new hat.'}, {
    { {'Кассир','The cashier'}, {'Он снял шляпу, когда вошёл. Лицо я видел ясно.','He took his hat off when he came in. I saw the face clearly.'}, {'Грабитель был ниже прилавка. Этот выше двери.','The robber was lower than the counter. This one is taller than the door.'} },
    { {'Шляпник','The hatter'}, {'Платил новыми купюрами, номера подряд.','He paid in new notes, the numbers in a row.'}, {'Шляпу он заказал и оплатил за месяц.','He ordered and paid for the hat a month before.'} },
    { {'Револьвер','The revolver'}, {'Найден у него под половицей, одной пули нет.','Found under his floorboard, one round missing.'}, {'Ржавый насквозь. Из него не стреляли со времён деда.','Rusted through. Nobody has fired it since grandfather\'s day.'} },
    { {'Сестра','His sister'}, {'Он вернулся ночью и велел молчать. Я не умею.','He came back at night and told me to keep quiet. I cannot.'}, {'В тот вечер он нянчил моих троих. Спросите их.','That evening he was minding my three. Ask them.'} } } },
}
H.CASES = CASE
local SOFT = { {'Дома трое детей и бабушка с характером. Раньше к суду не привлекался никто в роду.','Three children at home and a granny with a temper. Nobody in the family has been in court before.'}, {'Ущерб уже возместили, даже с пирогом.','The damage has been paid for, and a pie was added.'}, {'Весь город подписал письмо с просьбой о снисхождении. Есть одна лапа.','The whole town signed a letter asking for mercy. One signature is a paw.'} }
local HARD = { {'Это уже третий раз. Прошлые два дела лежат здесь же, в папке потолще.','It is the third time. The other two files lie here, in a thicker folder.'}, {'Пострадавшая осталась без зимних дров и без веры в людей.','The victim was left without winter wood or faith in people.'}, {'На допросе смеялись. Протокол подтверждает: смеялись громко.','There was laughter at the questioning. The record confirms it was loud.'} }
local PLAIN = { {'Обычная жизнь, обычный долг в лавке, обычный кот.','An ordinary life, an ordinary debt at the shop, an ordinary cat.'} }
local FINE = { {'Отпустить с предупреждением','Let off with a warning'}, {'Штраф','A fine'}, {'Исправительные работы','Corrective labour'}, {'Тюрьма','Prison'}, {'Высшая мера','The highest measure'} }
local CALM = { {'Повторяет слово в слово и смотрит прямо.','Repeats it word for word and looks straight at you.'}, {'Обижается, но ни в чём не сбивается.','Takes offence but does not stumble.'}, {'Добавляет мелочь, и мелочь сходится.','Adds a detail, and the detail fits.'} }
local LOST = { {'Путает день, потом час, потом зал суда.','Mixes up the day, then the hour, then the courtroom.'}, {'Краснеет и просит воды. Третий стакан.','Blushes and asks for water. The third glass.'}, {'Вдруг вспоминает, что, собственно, стоял спиной.','Suddenly recalls having stood with his back turned.'} }
local PAPER = { {'Бумагу подделали: чернила ещё пахнут.','It is forged: the ink still smells.'}, {'Настоящее. Печать, дата, жирное пятно, всё на месте.','Genuine. The stamp, the date, the greasy spot, all in place.'} }
local THING = { ['9:3'] = 1, ['10:3'] = 1, ['1:4'] = 1, ['2:2'] = 1, ['2:3'] = 1, ['3:3'] = 1, ['5:4'] = 1, ['7:3'] = 1, ['8:3'] = 1 }

-- ---------------------------------------------------------------- the judge
G.judge = { name = {'Судебное заседание','In court'}, at = { 438, 64 } }
Rules.add('judge', G.judge.name,
  {'Решить, виновен ли человек, и назначить подходящее наказание.','Decide whether the person is guilty and choose a fitting sentence.'},
  {'Ходов меньше, чем хочется. Выслушать свидетеля стоит хода, нажать на него вопросами тоже. Среди четверых есть лжецы: если надавить, они собьются. Пятая бумага расскажет об обстоятельствах.','You have fewer moves than you would like. Hearing a witness takes a move, and so does pressing them. Some of the four are lying: pressed, they stumble. The fifth paper tells the circumstances.'},
  {'Закон советует обычное наказание. Смягчающие обстоятельства делают его на ступень легче, отягчающие на ступень строже. Ошибиться в вине хуже всего.','The law suggests the usual sentence. Mitigating circumstances make it one step lighter, aggravating ones one step harsher. A mistake about guilt is the worst.'})
function G.judge.new(c, lv)
  c.n = dice(#CASE); if H.lastCase == c.n then c.n = c.n % #CASE + 1 end; H.lastCase = c.n
  c.g = dice(100) <= 55 and 1 or 0
  c.lie, c.s = {}, {}
  local liars = lv == 1 and 1 or lv == 2 and dice(2) or 2
  while liars > 0 do local k = dice(4); if not c.lie[k] then c.lie[k] = 1; liars = liars - 1 end end
  for k = 1, 4 do c.lie[k] = c.lie[k] or 0; c.s[k] = 0 end; c.s[5] = 0
  c.cir = dice(5); c.cir = c.cir <= 2 and -1 or c.cir <= 4 and 1 or 0; c.ct = dice(3); c.left = 6; c.lv = lv; c.r = dice(3)
  -- one of the liars has a tell that a keen eye notices
  c.eye = dice(100) <= 20 + O.s(6) * 7 and 1 or 0
end
function G.judge.right(c) return clamp(1 + CASE[c.n][4] + c.cir, 1, CASE[c.n][4] == 4 and 5 or 4) end
-- what the highest measure is called in this country
function G.judge.top() local l = V.Code.law(V.World.C(V.hero)); return l.death and L('Смертная казнь', 'The death penalty') or l.life and L('Пожизненное заключение', 'Prison for life') or L('Самый долгий срок: ', 'The longest term: ') .. V.Code.span(l.top * 365) end
function G.judge.ask(c, k)
  if c.s[k] >= (k == 5 and 1 or 2) then return end
  if c.left <= 0 then V.err = L('Время вышло: пора решать.', 'Time is up: you must decide.'); return end
  c.s[k] = c.s[k] + 1; c.left = c.left - 1
end
function G.judge.rule(c, v) -- 0 not guilty, 1..5 the sentence, 9 back to the police
  if v == 9 then finish(1, L('Дело вернули следователю. Следователь вернул шляпу на вешалку и вздохнул.', 'The case went back to the detective. The detective hung his hat up again and sighed.')); return end
  local d = v > 0 and math.abs(v - G.judge.right(c)) or 0
  if c.g == 1 and v == 0 then finish(0, L('Отпустили виновного. Вечером он прислал вам цветы, и это хуже всего.', 'You let the guilty one go. In the evening flowers came from them, and that is the worst part.'))
  elseif c.g == 0 and v > 0 then finish(0, L('Осудили невиновного. Через неделю нашёлся настоящий, а письмо от семьи пришло раньше.', 'You convicted an innocent person. A week later the real one was found, but the letter from the family came first.'))
  elseif v == 0 then finish(3, L('Невиновен. Человек долго искал шапку, хотя она была у него в руках.', 'Not guilty. They looked for their hat a long time, though it was in their hands.'))
  else finish(d == 0 and 3 or d == 1 and 2 or 1, d == 0 and L('Виновен, и наказание по мерке. Зал молча встал, даже те, кто спал.', 'Guilty, and the sentence fits. The room rose in silence, even those who had slept.') or v > G.judge.right(c) and L('Виновен, но вы погорячились. В газете напишут «железная рука».', 'Guilty, but you were too hard. The paper will write "an iron hand".') or L('Виновен, но отделался легко. Подмигнул стенографистке.', 'Guilty, but got off lightly. There was a wink for the stenographer.')) end
end
local function accused(q, y, mood)
  V.box(8, y, 104, 118); V.Face.who(10, y + 2, 1, { name = T(q[1]), fem = q[2], age = q[3] }, mood)
  V.bold(122, y + 2, T(q[1]), 300, 21)
end
function G.judge.draw(c, y)
  local q = CASE[c.n]
  accused(q, 72, 2)
  V.wrapAt(T(q[5]), 122, 102, 346, 22, 4)
  if c.vote then
    V.wrap(L('Закон обычно советует: ', 'The law usually suggests: ') .. V.lower(T(FINE[1 + q[4]])) .. '. ' .. (c.s[5] > 0 and (c.cir < 0 and L('Обстоятельства смягчают.', 'The circumstances are mitigating.') or c.cir > 0 and L('Обстоятельства отягчают.', 'The circumstances are aggravating.') or L('Особых обстоятельств нет.', 'There are no special circumstances.')) or L('Обстоятельств вы не узнали.', 'You did not learn the circumstances.')), 200, 444, 24, 3)
    V.btn(8, 280, 464, 58, L('Невиновен', 'Not guilty'), act(function() G.judge.rule(c, 0) end))
    V.text(16, 348, L('Виновен:', 'Guilty:'), 448, 19)
    for k = 1, 5 do V.btn(8, 372 + (k - 1) * 46, 464, 42, k == 5 and G.judge.top() or T(FINE[k]), act(function() G.judge.rule(c, k) end)) end
    V.btn(8, 602, 228, 50, L('На доследование', 'Back to the police'), act(function() G.judge.rule(c, 9) end))
    V.btn(244, 602, 228, 50, L('Ещё подумать', 'Think again'), act(function() c.vote = nil end))
    return
  end
  local yy = 198
  for k = 1, 5 do
    local s, w = c.s[k], q[6][k]
    local paper = THING[c.n .. ':' .. k]
    V.card(8, yy, 464, 72, (s == 0 or s == 1 and k < 5) and act(function() G.judge.ask(c, k) end) or nil)
    if k == 5 then
      V.bold(18, yy + 6, L('Справка об обстоятельствах', 'A note on circumstances'), 330, 18)
      V.wrapAt(s == 0 and L('Прочитать · 1 ход', 'Read it · 1 move') or T((c.cir < 0 and SOFT or c.cir > 0 and HARD or PLAIN)[c.cir == 0 and 1 or c.ct]), 18, yy + 29, 444, 20, 2)
    else
      V.bold(18, yy + 6, T(w[1]), 300, 18)
      if s == 0 then V.wrapAt(paper and L('Изучить · 1 ход', 'Examine · 1 move') or L('Выслушать · 1 ход', 'Hear · 1 move'), 18, yy + 29, 444, 20, 2)
      elseif s == 1 then
        V.wrapAt(T(w[(c.g == 1) == (c.lie[k] == 0) and 2 or 3]), 18, yy + 29, 444, 20, 2)
        V.text(306, yy + 7, c.eye == 1 and c.lie[k] == 1 and not paper and L('отводит глаза · нажать', 'looks away · press') or paper and L('проверить · 1 ход', 'check · 1 move') or L('нажать · 1 ход', 'press · 1 move'), 156, 14, true)
      else
        V.text(306, yy + 7, (c.g == 1) == (c.lie[k] == 0) and L('говорит: виновен', 'says: guilty') or L('говорит: невиновен', 'says: not guilty'), 156, 14, true)
        V.wrapAt(paper and T(PAPER[c.lie[k] == 1 and 1 or 2]) or T((c.lie[k] == 1 and LOST or CALM)[(c.r + k) % 3 + 1]), 18, yy + 29, 444, 20, 2)
      end
    end
    yy = yy + 76
  end
  V.bold(16, 584, L('Ходов: ', 'Moves: ') .. c.left, 110, 20)
  V.text(126, 586, c.lv == 1 and L('лжёт кто-то один из четверых', 'one of the four is lying') or c.lv == 2 and L('лгут один или двое из четверых', 'one or two of the four are lying') or L('лгут двое из четверых', 'two of the four are lying'), 340, 17)
  V.btn(8, 612, 464, 52, L('Вынести приговор', 'Give the verdict'), act(function() c.vote = 1 end))
end

-- ---------------------------------------------------------------- the barrister: every claim of the prosecutor has its own good answer
-- 1 question the witness, 2 explain, 3 speak to the heart, 4 object
local CLAIM = {
  { 1, {'Свидетель видел всё из окна. Окно, правда, выходит на другую улицу.','The witness saw it all from the window. The window, true, looks onto another street.'} },
  { 1, {'Свидетельница узнала голос. Она слышит левым ухом, а стояла справа.','The witness knew the voice. She hears with the left ear and stood on the right.'} },
  { 1, {'Сторож клянётся, что не спал. Протокол составлен с его слов, после сна.','The watchman swears he was awake. The record was made from his words, after his sleep.'} },
  { 1, {'Сосед видел подсудимого ночью, при луне. Луны в ту ночь не обещали.','A neighbour saw the accused at night by the moon. No moon was due that night.'} },
  { 1, {'Извозчик запомнил лицо. Он запоминает всех, кто должен ему деньги.','The cabman remembered the face. He remembers everyone who owes him money.'} },
  { 2, {'На месте нашли перчатку с инициалами подсудимого.','A glove with the accused\'s initials was found on the spot.'} },
  { 2, {'Накануне подсудимый купил верёвку, мешок и фонарь.','The day before the accused bought a rope, a sack and a lantern.'} },
  { 2, {'После случившегося подсудимый три дня не выходил из дома.','After the event the accused did not leave home for three days.'} },
  { 2, {'В кармане лежал план здания, нарисованный от руки.','In the pocket there was a plan of the building, drawn by hand.'} },
  { 2, {'На допросе подсудимый дважды назвал разное время.','At the questioning the accused twice named a different hour.'} },
  { 3, {'Подсудимый признаёт: взял хлеб и одеяло. Закон один для всех.','The accused admits taking bread and a blanket. The law is one for all.'} },
  { 3, {'Да, подсудимый вернулся за собакой и потому попался. Это ничего не меняет.','Yes, the accused went back for the dog and so was caught. It changes nothing.'} },
  { 3, {'Семья подсудимого плачет в третьем ряду. Прошу не обращать внимания.','The family is crying in the third row. Please pay no attention.'} },
  { 3, {'Подсудимый просит простить. Обвинение прощать не уполномочено.','The accused asks for forgiveness. The prosecution is not authorised to forgive.'} },
  { 3, {'Подсудимому восемнадцать лет и два дня. Значит, взрослый.','The accused is eighteen years and two days old. An adult, then.'} },
  { 4, {'В школе подсудимый получил двойку за поведение.','At school the accused had a bad mark for conduct.'} },
  { 4, {'Дядя подсудимого играл в карты и, говорят, выигрывал.','The accused\'s uncle played cards and, they say, won.'} },
  { 4, {'Подсудимый не любит оперу. Делайте выводы.','The accused does not like the opera. Draw your conclusions.'} },
  { 4, {'Прошу взглянуть на эти усы. Честные люди таких не носят.','Look at that moustache. Honest people do not wear such a thing.'} },
  { 4, {'В этом городе слишком много преступлений, и кто-то должен ответить.','There is too much crime in this town, and somebody must answer for it.'} },
}
H.CLAIM = CLAIM
local SAY = { {'Допросить свидетеля','Question the witness'}, {'Объяснить по-простому','Explain it simply'}, {'Обратиться к сердцу','Speak to the heart'}, {'Протест: к делу не относится','Object: not relevant'} }
local OK = { {'Свидетель путается в улицах, окнах и собственном имени.','The witness gets lost in streets, windows and his own name.'}, {'Объяснение такое простое, что обвинитель записал его себе.','The explanation is so simple that the prosecutor wrote it down.'}, {'Третий присяжный достал платок, седьмой попросил у третьего.','The third juror took out a handkerchief, the seventh asked to borrow it.'}, {'Судья согласился. Обвинитель сел мимо стула.','The judge agreed. The prosecutor missed his chair.'} }
local NO = { {'Свидетель оказался твёрже вас. Зал это заметил.','The witness proved firmer than you. The room noticed.'}, {'Чем дольше вы объясняли, тем виновнее звучало.','The longer you explained, the guiltier it sounded.'}, {'Присяжные посмотрели на часы. Одновременно.','The jurors looked at the clock. All at once.'}, {'Протест отклонён. Судья попросил не шуметь.','Overruled. The judge asked you not to make a noise.'} }
local LIKE = { {'Присяжные сегодня дотошные: любят, когда ловят на слове.','The jurors are pedantic today: they like it when someone is caught out.'}, {'Присяжные сегодня ремесленники: любят ясное объяснение.','The jurors are craftsmen today: they like a clear explanation.'}, {'Присяжные сегодня мягкие: половина пришла с внуками.','The jurors are soft today: half of them came with grandchildren.'}, {'Присяжные сегодня торопятся: любят, когда отсекают лишнее.','The jurors are in a hurry today: they like it when the needless is cut away.'} }
G.plead = { name = {'Речь защиты','For the defence'}, at = { 438, 64 } }
Rules.add('plead', G.plead.name,
  {'Убедить хотя бы семь присяжных из двенадцати.','Win over at least seven of the twelve jurors.'},
  {'Обвинитель приведёт пять доводов. На каждый выберите ответ: слабого свидетеля допросите, подозрительную вещь объясните, на жестокое ответьте о человеке, на постороннее протестуйте. Верный ответ приводит двух присяжных, неверный уводит одного. Один раз можно посовещаться: два неверных ответа отпадут.','The prosecutor makes five points. Choose an answer to each: question a weak witness, explain a suspicious thing, answer cruelty with a word about the person, object to what is beside the point. A right answer brings two jurors, a wrong one loses one. Once you may confer: two wrong answers drop out.'},
  {'У присяжных свой вкус, он написан сверху: любимый ответ, если верен, приводит троих. Десять голосов и больше это блестящая победа.','The jurors have a taste, written above: the favourite answer, if right, brings three. Ten votes or more is a brilliant win.'})
function G.plead.new(c, lv)
  c.c, c.j, c.i, c.like, c.n = {}, 4 - lv, 1, dice(4), dice(#CASE)
  local used, kinds = {}, {}
  while #c.c < 5 do local k = dice(#CLAIM); local t = CLAIM[k][1]; if not used[k] and (kinds[t] or 0) < 2 then used[k] = 1; kinds[t] = (kinds[t] or 0) + 1; c.c[#c.c + 1] = k end end
end
function G.plead.reply(c, k)
  local right = CLAIM[c.c[c.i]][1] == k
  local n = right and (k == c.like and 3 or 2) or (dice(100) <= O.s(5) * 5 and 0 or -1)
  c.j = clamp(c.j + n, 0, 12); c.msg = T((right and OK or NO)[k]); c.i = c.i + 1; c.two = nil
  if c.i > 5 then
    local w = c.j
    finish(w >= 10 and 3 or w >= 7 and 2 or w >= 5 and 1 or 0, c.msg .. ' ' .. L('За вас присяжных: ', 'Jurors for you: ') .. w .. '. ' .. (w >= 7 and L('Не виновен! Зал шумит, судья ищет молоток.', 'Not guilty! The room roars, the judge looks for the hammer.') or w >= 5 and L('Виновен, но заслуживает снисхождения.', 'Guilty, but deserving mercy.') or L('Виновен. Вы долго собирали бумаги.', 'Guilty. You took a long time gathering your papers.')))
  end
end
function G.plead.confer(c)
  if c.ask then return end
  local t, list = CLAIM[c.c[c.i]][1], {}
  for k = 1, 4 do if k ~= t then list[#list + 1] = k end end
  table.remove(list, dice(3)); c.ask = 1; c.two = { list[1], list[2] }
end
function G.plead.draw(c, y)
  local q = CASE[c.n]
  accused(q, 72, c.j >= 7 and 1 or c.j >= 4 and 2 or 3)
  V.wrapAt(T(LIKE[c.like]), 122, 102, 346, 21, 4)
  -- twelve heads: black ones are for the defence
  Pen.show('jury' .. c.j, 8, 210, 471, 304, function()
    Pen.solid(8, 297, 463, 5)
    for k = 1, 12 do
      local x, z = 48 + (k - 1) % 6 * 76, k <= 6 and 263 or 232; if k > 6 then x = x + 20 end
      local for_ = k <= c.j
      if k <= 6 then Pen.box(x - 30, 283, 60, 14) end
      Pen.ball(x, z, 13, for_ and 1 or 2)
      Pen.shape({ x - 20, z + 34, x - 15, z + 17, x + 15, z + 17, x + 20, z + 34 }, for_ and 1 or 2)
    end
  end)
  V.text(16, 302, L('За вас: ', 'For you: ') .. c.j .. L(' из 12, нужно семь', ' of 12, seven are needed') .. L(' · довод ', ' · point ') .. min(5, c.i) .. L(' из 5', ' of 5'), 448, 18)
  local yy = 328
  if c.msg then yy = V.wrap(c.msg, yy, 444, 21, 2) + 6 end
  V.bold(16, yy, L('Обвинитель:', 'The prosecutor:'), 300, 18)
  V.wrap(T(CLAIM[c.c[min(5, c.i)]][2]), yy + 24, 444, 23, 3)
  for k = 1, 4 do
    local off = c.two and (c.two[1] == k or c.two[2] == k)
    local b = 470 + (k - 1) * 38
    if off then V.text(20, b + 7, T(SAY[k]) .. L(': не поможет', ': will not help'), 440, 17) else V.btn(8, b, 464, 35, T(SAY[k]), act(function() G.plead.reply(c, k) end)) end
  end
  if not c.ask then V.btn(8, 626, 464, 38, L('Посовещаться с подзащитным · один раз', 'Confer with your client · once'), act(function() G.plead.confer(c) end)) end
end

-- ---------------------------------------------------------------- who sits here, and the hero's own case
H.ROLE[18], H.ROLE[114], H.ROLE[115], H.ROLE[19] = 'plead', 'plead', 'judge', 'judge'
H.CALL.judge = {'Дело на сегодня: четыре свидетеля, и кто-то из них приврёт. Зал уже полон, буфет тоже.','Today\'s case: four witnesses, and somebody will lie. The courtroom is full, and so is the buffet.'}
H.CALL.plead = {'Присяжные уже сели, подзащитный держит вас за рукав. Обвинитель точит карандаш.','The jurors have sat down and your client holds you by the sleeve. The prosecutor sharpens his pencil.'}
H.THANKS.judge = {'На улице вам поклонились оба: и тот, кого вы осудили, и тот, кого нет. Говорят, вышло справедливо.','Both bowed to you in the street: the one you convicted and the one you did not. They say it was fair.'}
H.THANKS.plead = {'Ваш бывший подзащитный открыл лавку и назвал пирог вашим именем. Пирог с капустой.','Your former client opened a shop and named a pie after you. A cabbage pie.'}
Gigs.GAME.judge, Gigs.GAME.plead = {'суд','a trial'}, {'защита','a defence'}
Gigs.JOB[#Gigs.JOB + 1] = { 'jury', {'Присяжный на один день','Juror for a day'}, {'Одиннадцать человек уже согласны. Вы двенадцатый, и вас ждут к обеду.','Eleven people already agree. You are the twelfth, and they want their lunch.'}, 'judge', 180, 8, 0.7, 14 }
Gigs.NAMES.own_case = {'Ваше собственное дело','Your own case'}
function Gigs.ENDS.own_case(c, stars)
  local lc = EduLaw.legalCase; if not lc then return '' end
  lc.speech = ({ -6, 6, 16, 26 })[stars + 1]
  return stars == 0 and L('Судья записал «настаивает на своём» и подчеркнул.', 'The judge wrote "persists" and underlined it.') or L('Речь приобщили к делу. Она поможет в день суда.', 'The speech was added to the file. It will help on the day of the hearing.')
end
function EduLaw.defend()
  local lc = EduLaw.legalCase
  if not lc or lc.speech then return false end
  if V.person.energy < 20 then V.err = L('Нужно 20 бодрости.', 'You need 20 energy.'); return false end
  if not V.Week.spend(120) then return false end
  return App.tx(function() V.person.energy = V.person.energy - 10; return H.gig('plead', { id = 'own_case', lv = lc.prisonDays > 1500 and 3 or lc.prisonDays > 120 and 2 or 1, back = 'law', hard = 1 }) end)
end
App.reg('court', { reset = function() H.lastCase = nil end })
