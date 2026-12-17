-- 49_court.lua: the court. Witnesses, evidence and a lie hidden among them: a barrister catches the prosecution's witness, a judge finds which side lies.
-- A juror's odd job and the hero's own speech in a case of their own use the same games
local V = App.V
local fl, min, max, round, clamp = App.math.fl, App.math.min, App.math.max, App.math.round, App.math.clamp
local L, H, Pen, Rules, O = V.L, V.Hands, V.Pen, V.Rules, V.Odds
local G, finish, act, dice = H.G, H.finish, H.act, V.Scene.dice
local Gigs, EduLaw = V.Gigs, V.EduLaw
local function T(v) return L(v[1], v[2]) end

-- who, a woman, age, gravity (1 a fine, 2 works, 3 prison is the usual sentence), the charge, four pieces of evidence,
-- the witness for the prosecution and the one for the defence: name, four statements, which one may be a lie, the evidence that breaks it, and the honest version
-- A lie is told only by the side that is wrong: the prosecution's when the accused is innocent, the defence's when guilty
local CASE = {
  { {'Фёдор Кряж','Fedor Kryazh'}, false, 52, 1, {'Увёл с площади бронзового осла. Осёл весит как настоящий.','Made off with a bronze donkey from the square. It weighs as much as a real one.'},
    { { {'Тачка Кряжа','Kryazh\'s barrow'}, {'Колесо смазали вчера, на ободе бронзовая пыль.','The wheel was greased yesterday, there is bronze dust on the rim.'} }, { {'Лунный календарь','The moon calendar'}, {'В ту ночь новолуние: ни зги не видно.','A new moon that night: pitch dark.'} },
      { {'Шапка','A cap'}, {'Такие шапки продают на рынке сотнями.','Caps like this are sold by the hundred at the market.'} }, { {'Колея','Wheel tracks'}, {'Ведёт от площади к реке и обрывается.','Leads from the square to the river and stops.'} } },
    { {'Дворник','The sweeper'}, { {'Я подметал площадь около полуночи.','I was sweeping the square around midnight.'}, {'Осёл уехал на тачке, она скрипела.','The donkey left on a barrow, which creaked.'}, {'При полной луне я ясно видел лицо Кряжа.','By the full moon I clearly saw Kryazh\'s face.'}, {'Утром осла уже не было.','By morning the donkey was gone.'} }, 3, 2, {'Лица я не видел, только шапку, как у Кряжа.','I did not see a face, only a cap like Kryazh\'s.'} },
    { {'Жена Кряжа','Kryazh\'s wife'}, { {'Муж весь вечер чинил крышу.','My husband mended the roof all evening.'}, {'Тачку он не трогал: она сломана с весны.','He never touched the barrow: it has been broken since spring.'}, {'В десять мы пили чай с соседкой.','At ten we had tea with the neighbour.'}, {'Ночью он храпел, как всегда.','At night he snored as usual.'} }, 2, 1, {'Тачку брал сосед, вернул утром.','The neighbour borrowed the barrow and brought it back in the morning.'} } },
  { {'Клара Мюллер','Clara Muller'}, true, 44, 2, {'Продавала билеты на конец света. Конец не наступил, деньги не вернула.','Sold tickets to the end of the world. It did not come, and the money was not returned.'},
    { { {'Квитанция типографии','A printer\'s receipt'}, {'Афиши заказаны 3 мая, подпись Клары, в городе.','Posters ordered on 3 May, signed by Clara, in town.'} }, { {'Табличка киоска','The kiosk sign'}, {'«По средам закрыто».','"Closed on Wednesdays".'} },
      { {'Билет','A ticket'}, {'На обороте печать «Общество астрономов».','On the back, a stamp: "Society of Astronomers".'} }, { {'Афиша','The poster'}, {'«Конец света 12 мая. Вход $1».','"End of the world, 12 May. Entry $1".'} } },
    { {'Покупатель','A buyer'}, { {'Афишу я увидел у вокзала.','I saw the poster at the station.'}, {'Купил билет у неё лично, в среду, в киоске.','I bought the ticket from her in person, on Wednesday, at the kiosk.'}, {'Двенадцатого ждал до ночи. Ничего.','On the twelfth I waited till night. Nothing.'}, {'Деньги мне не вернули.','I did not get my money back.'} }, 2, 2, {'Купил билет в киоске, продавца не разглядел.','I bought the ticket at the kiosk; I did not see the seller.'} },
    { {'Сестра Клары','Clara\'s sister'}, { {'Клара добрая, кормит голубей.','Clara is kind, she feeds the pigeons.'}, {'Всю весну она жила у меня у моря и не уезжала.','All spring she lived with me by the sea and never left.'}, {'Об астрономах она не знает ничего.','She knows nothing about astronomers.'}, {'Денег у неё и сейчас нет.','She has no money even now.'} }, 2, 1, {'В город она ездила один раз, к зубному врачу.','She went to town once, to the dentist.'} } },
  { {'Роман Стригун','Roman Strigun'}, false, 33, 4, {'Ограбил банк и застрелил сторожа. Взял ровно на новую шляпу.','Robbed a bank and shot the watchman. Took just enough for a new hat.'},
    { { {'Револьвер Романа','Roman\'s revolver'}, {'Ржавый насквозь, не стрелял лет двадцать.','Rusted through, not fired in twenty years.'} }, { {'Часы банка','The bank clock'}, {'Остановлены пулей в 22:40.','Stopped by a bullet at 22:40.'} },
      { {'Расписание','The timetable'}, {'Последний поезд из Заречья приходит в 23:30.','The last train from Zarechye arrives at 23:30.'} }, { {'Шляпа','A hat'}, {'Размер 62, найдена у банка.','Size 62, found by the bank.'} } },
    { {'Кассир','The cashier'}, { {'Грабитель вошёл перед закрытием.','The robber came in before closing.'}, {'Он застрелил сторожа вот из этого ржавого револьвера.','He shot the watchman with this very rusty revolver.'}, {'Убегая, он потерял шляпу.','Running away, he lost his hat.'}, {'Голос у него был низкий.','His voice was low.'} }, 2, 1, {'Он стрелял из чего-то новенького, блестящего.','He fired something new and shiny.'} },
    { {'Сестра Романа','Roman\'s sister'}, { {'Роман ездил в Заречье к тётке.','Roman went to Zarechye to see our aunt.'}, {'Вернулся последним поездом в девять вечера.','He came back on the last train at nine in the evening.'}, {'Сразу лёг и не выходил.','Went straight to bed and did not go out.'}, {'Шляпы он не носит, ему не идёт.','He never wears hats, they do not suit him.'} }, 2, 3, {'Вернулся последним поездом, около полуночи, весь в саже.','He came back on the last train, near midnight, covered in soot.'} } },
  { {'Агата Вереск','Agatha Veresk'}, true, 61, 2, {'Подсыпала соль в варенье соперниц на ярмарке. Трое судей в больнице.','Put salt in her rivals\' jam at the fair. Three judges are in hospital.'},
    { { {'Протокол','The record'}, {'Банки опечатали в 11. Все печати целы.','The jars were sealed at 11. All seals are intact.'} }, { {'Снимок с ярмарки','A photograph of the fair'}, {'Агата в платке у столов. Снимок не цветной.','Agatha in a headscarf by the tables. Black and white.'} },
      { {'Лавочник','The grocer'}, {'В пятницу соль купила женщина в синем платке.','On Friday a woman in a blue scarf bought salt.'} }, { {'Рецепт победительницы','The winner\'s recipe'}, {'Малина, сахар и щепотка соли.','Raspberries, sugar and a pinch of salt.'} } },
    { {'Судья конкурса','The jam judge'}, { {'Мы пробовали по ложке из каждой банки.','We tasted a spoonful from every jar.'}, {'В три часа нам стало плохо.','At three o\'clock we felt ill.'}, {'В час дня я видел, как Агата вскрыла чужую банку.','At one o\'clock I saw Agatha open somebody else\'s jar.'}, {'Её банка была единственной сладкой.','Hers was the only sweet jar.'} }, 3, 1, {'Утром Агата крутилась у чужих банок, до печатей.','In the morning Agatha hung about other jars, before the seals.'} },
    { {'Подруга Агаты','Agatha\'s friend'}, { {'Агата варит варенье сорок лет.','Agatha has made jam for forty years.'}, {'Платков она не носит, у неё от шерсти чих.','She never wears scarves, wool makes her sneeze.'}, {'Соперниц она жалеет.','She feels sorry for her rivals.'}, {'Приз ей не нужен, нужна слава.','She does not need the prize, only the glory.'} }, 2, 2, {'Платков у неё пять, все синие, как у всех.','She has five scarves, all blue, like everybody\'s.'} } },
  { {'Тихон Грач','Tikhon Grach'}, false, 27, 1, {'Украл любимого гуся мэра. Гусь пропал во вторник.','Stole the mayor\'s favourite goose. It vanished on Tuesday.'},
    { { {'Перо','A feather'}, {'Серое, гусиное, из кармана Грача.','Grey, a goose feather, from Grach\'s pocket.'} }, { {'Ветеринар','The vet'}, {'Гусь мэра белый, без единого пятна.','The mayor\'s goose is white, without a spot.'} },
      { {'Мост','The bridge'}, {'Закрыт на ремонт с понедельника.','Closed for repairs since Monday.'} }, { {'Чек из трактира','A tavern bill'}, {'Грач, вторник: щи и пирог, 14:10.','Grach, Tuesday: soup and pie, 14:10.'} } },
    { {'Сторож мэра','The mayor\'s watchman'}, { {'Гусь гулял у пруда до обеда.','The goose walked by the pond until lunch.'}, {'Во вторник Грач нёс белого гуся через мост.','On Tuesday Grach carried a white goose over the bridge.'}, {'Гусь кричал «га», я узнал голос.','The goose cried "honk", I knew the voice.'}, {'Потом я пошёл к мэру.','Then I went to the mayor.'} }, 2, 3, {'Во вторник Грач крутился у пруда с мешком.','On Tuesday Grach was hanging about the pond with a sack.'} },
    { {'Трактирщик','The innkeeper'}, { {'Грач у меня постоянный.','Grach is my regular.'}, {'Во вторник сидел с утра до ночи и ничего не заказывал.','On Tuesday he sat from morning to night and ordered nothing.'}, {'Гуся я при нём не видел.','I saw no goose with him.'}, {'Мешок? Он всегда с мешком.','A sack? He always has a sack.'} }, 2, 4, {'Во вторник пришёл к обеду, съел щи и ушёл в три.','On Tuesday he came at lunch, had soup and left at three.'} } },
  { {'Нина Ласточкина','Nina Lastochkina'}, true, 38, 3, {'Подожгла шляпную лавку соперника. Сгорели сорок шляп.','Set fire to a rival\'s hat shop. Forty hats burned.'},
    { { {'Пожарные','The firemen'}, {'Огонь начался в подвале. Окон в подвале нет.','The fire started in the cellar. The cellar has no windows.'} }, { {'Ключ от подвала','The cellar key'}, {'Один, висит у хозяина на шее.','There is one, it hangs on the owner\'s neck.'} },
      { {'Сводка погоды','The weather report'}, {'Всю ночь лил дождь.','It rained all night.'} }, { {'Билет в синематограф','A cinema ticket'}, {'На 21:00, на имя Нины, надорван.','For 21:00, in Nina\'s name, torn.'} } },
    { {'Хозяин лавки','The shop owner'}, { {'Мы с Ниной давно в ссоре.','Nina and I have quarrelled for years.'}, {'Она бросила факел в окно подвала, я видел.','She threw a torch through the cellar window, I saw it.'}, {'Шляпы были лучшие в городе.','They were the best hats in town.'}, {'Ключ всегда при мне.','The key is always on me.'} }, 2, 1, {'Вечером я видел её у лавки, она улыбалась.','In the evening I saw her by the shop, smiling.'} },
    { {'Брат Нины','Nina\'s brother'}, { {'Нина мухи не обидит.','Nina would not hurt a fly.'}, {'Весь вечер мы гуляли под звёздами.','All evening we walked under the stars.'}, {'Шляпы она шьёт лучше всех.','She makes the best hats.'}, {'Хозяина она давно простила.','She forgave the owner long ago.'} }, 2, 3, {'Весь вечер она была в синематографе, вернулась мокрая.','All evening she was at the cinema and came back soaked.'} } },
}
for _, q in ipairs(CASE) do q[8] = table.remove(q, 6) end -- 6 the prosecution, 7 the defence, 8 the evidence
H.CASES = CASE
local FINE = { {'Отпустить с предупреждением','Let off with a warning'}, {'Штраф','A fine'}, {'Исправительные работы','Corrective labour'}, {'Тюрьма','Prison'}, {'Высшая мера','The highest measure'} }
local SOFT = { {'Дома трое детей и бабушка с характером. Раньше никто в роду не судился.','Three children at home and a granny with a temper. Nobody in the family has been in court before.'}, {'Ущерб уже возместили, даже с пирогом.','The damage has been paid for, and a pie was added.'}, {'Весь город просит о снисхождении. Одна подпись лапой.','The whole town asks for mercy. One signature is a paw.'} }
local HARD = { {'Это уже третий раз. Прошлые два дела в папке потолще.','It is the third time. The other two files are in a thicker folder.'}, {'Пострадавшая осталась без дров и без веры в людей.','The victim was left without firewood or faith in people.'}, {'На допросе смеялись. Громко, по протоколу.','There was laughter at the questioning. Loud, according to the record.'} }
local CALM = { {'Отвечает спокойно и смотрит прямо.','Answers calmly and looks straight at you.'}, {'Повторяет слово в слово.','Repeats it word for word.'}, {'Пожимает плечами: так и было.','Shrugs: that is how it was.'} }
local SWEAT = { {'Вытирает лоб и просит воды.','Wipes the forehead and asks for water.'}, {'Начинает рассказывать про погоду.','Starts talking about the weather.'}, {'Смотрит на обвиняемого, потом в пол.','Looks at the accused, then at the floor.'} }
local OBJ = { {'Протест принят: это к делу не относится. Судья хмурится.','Objection sustained: that is beside the point. The judge frowns.'}, {'Свидетель только пожал плечами. Присяжные зевают.','The witness only shrugged. The jurors yawn.'}, {'Улика хорошая, но не про это. Зал хихикает.','A good piece of evidence, but not about this. The room giggles.'} }
local function accused(q, y, mood)
  V.box(8, y, 104, 118); V.Face.who(10, y + 2, 1, { name = T(q[1]), fem = q[2], age = q[3] }, mood)
  V.bold(122, y + 2, T(q[1]), 300, 21)
end
-- the evidence on the table: the four of the case, and at higher levels two from other cases
local function deal(c, lv)
  c.ev = { { c.n, 1 }, { c.n, 2 }, { c.n, 3 }, { c.n, 4 } }
  if lv >= 2 then local o = c.n % #CASE + 1; c.ev[5], c.ev[6] = { o, dice(4) }, { o % #CASE + 1, dice(4) } end
  for i = #c.ev, 2, -1 do local j = dice(i); c.ev[i], c.ev[j] = c.ev[j], c.ev[i] end
end
local function newCase(c) c.n = dice(#CASE); if H.lastCase == c.n then c.n = c.n % #CASE + 1 end; H.lastCase = c.n end
-- the witness, side 6 the prosecution, 7 the defence
local function said(c, side, k) local w = CASE[c.n][side]; if k == w[3] and c.lies == side then return w[2][k] end; return k == w[3] and w[5] or w[2][k] end
-- do a statement and a piece of evidence contradict each other
local function breaks(c, side, k, e) local w, q = CASE[c.n][side], c.ev[e]; return c.lies == side and k == w[3] and q and q[1] == c.n and q[2] == w[4] end
local X = {}; H.X = X
function X.pick(c, k) c.at = c.at ~= k and k or nil end
function X.ev(c, e) c.e = c.e ~= e and e or nil end
-- pressing: a liar sweats more often, but nerves are nerves
function X.press(c)
  local side, k = c.side, c.at; if not k then return end
  c.pr = c.pr or {}; local id = side * 10 + k
  if c.pr[id] then return end
  if (c.left or 0) <= 0 then V.err = L('Больше давить нельзя: судья уже косится.', 'You cannot press any more: the judge is giving you looks.'); return end
  c.left = c.left - 1
  local lie = c.lies == side and k == CASE[c.n][side][3]
  c.pr[id] = dice(100) <= (lie and 75 or 25) and 2 or 1
end
local function pressed(c, side, k) local v = c.pr and c.pr[side * 10 + k]; return v and T((v == 2 and SWEAT or CALM)[(k + c.n) % 3 + 1]) end
-- present: true when the lie is caught
function X.show(c)
  if not c.at or not c.e then V.err = L('Выберите слова свидетеля и улику.', 'Choose the witness\'s words and a piece of evidence.'); return end
  if breaks(c, c.side, c.at, c.e) then c.won = c.side; c.msg = L('Попался! ', 'Caught! ') .. T(CASE[c.n][c.side][1]) .. L(' краснеет, бледнеет и сознаётся.', ' blushes, goes pale and confesses.'); return true end
  c.miss = (c.miss or 0) + 1; c.msg = T(OBJ[dice(#OBJ)]); c.at, c.e = nil, nil
end
local function board(c, side, y, top, show)
  local w = CASE[c.n][side]
  for k = 1, 4 do
    local yy = y + (k - 1) * 64
    V.card(8, yy, 464, 60, act(function() X.pick(c, k); c.side = side end))
    if c.at == k and c.side == side then V.ink(8, yy, 9, 60) end
    local p = pressed(c, side, k)
    V.wrapAt('«' .. T(said(c, side, k)) .. '»', 24, yy + 4, 438, 19, p and 1 or 2)
    if p then V.text(24, yy + 36, p, 438, 15, true) end
  end
  y = y + 260
  V.text(16, y, L('Улики: нажмите, чтобы прочитать', 'Evidence: tap to read'), 448, 16)
  for e = 1, #c.ev do
    local x, yy = 8 + (e - 1) % 2 * 234, y + 22 + fl((e - 1) / 2) * 44
    local q = CASE[c.ev[e][1]][8][c.ev[e][2]]
    V.card(x, yy, 230, 40, act(function() X.ev(c, e) end))
    if c.e == e then V.ink(x, yy, 7, 40) end
    V.text(x + 14, yy + 10, T(q[1]), 210, 17, true)
  end
  y = y + 22 + fl((#c.ev + 1) / 2) * 44
  if c.e then local q = CASE[c.ev[c.e][1]][8][c.ev[c.e][2]]; V.wrapAt(T(q[1]) .. ': ' .. T(q[2]), 16, y + 2, 444, 19, 2) end
  V.btn(8, top, 228, 48, L('Давить · ', 'Press · ') .. (c.left or 0), act(function() X.press(c) end))
  V.btn(244, top, 228, 48, L('Предъявить', 'Present'), act(function() show(c) end))
end
-- ---------------------------------------------------------------- the barrister: catch the witness of the prosecution on a lie
G.plead = { name = {'Речь защиты','For the defence'}, at = { 438, 64 } }
Rules.add('plead', G.plead.name,
  {'Ваш подзащитный невиновен, а свидетель обвинения где-то врёт. Поймайте его.','Your client is innocent, and the prosecution\'s witness is lying somewhere. Catch them.'},
  {'Выберите фразу свидетеля, затем улику, которая ей противоречит, и нажмите «Предъявить». Пример: свидетель видел лицо при луне, а улика говорит, что луны не было.','Choose one of the witness\'s statements, then the evidence that contradicts it, and press Present. For example, the witness saw a face by moonlight, but the evidence says there was no moon.'},
  {'Ошибка стоит доверия суда: после трёх (на трудном деле двух) вы проиграли. «Давить» подсказывает: лгущий чаще нервничает, но и честный иногда тоже. Чем меньше ошибок, тем больше звёзд.','A mistake costs the court\'s trust: after three (two in a hard case) you lose. Pressing hints: a liar is nervous more often, but an honest witness sometimes is too. The fewer mistakes, the more stars.'})
function G.plead.new(c, lv) newCase(c); c.lies, c.side, c.lv, c.left, c.max = 6, 6, lv, 2, lv == 3 and 2 or 3; deal(c, lv) end
local function pleadEnd(c)
  local m = c.miss or 0
  if c.won then finish(m == 0 and 3 or m == 1 and 2 or 1, c.msg .. ' ' .. L('Не виновен! Зал аплодирует, подзащитный ищет шапку.', 'Not guilty! The room applauds and your client looks for the hat.'))
  else finish(0, L('Суд больше вам не верит. Виновен. Правда была здесь: ', 'The court no longer believes you. Guilty. The truth was here: ') .. '«' .. T(said(c, 6, CASE[c.n][6][3])) .. '» ' .. L('против улики ', 'against the evidence ') .. '«' .. T(CASE[c.n][8][CASE[c.n][6][4]][1]) .. '».') end
end
function G.plead.show(c) X.show(c); if c.won or (c.miss or 0) >= c.max then pleadEnd(c) end end
function G.plead.draw(c)
  if not c.ev then G.plead.new(c, c.lv or 1) end -- a save made in the middle of the old game
  local q, w = CASE[c.n], CASE[c.n][6]
  V.bold(16, 72, T(q[1]) .. ': ' .. T(w[1]), 330, 19); V.text(340, 74, L('ошибок ', 'mistakes ') .. (c.miss or 0) .. '/' .. c.max, 126, 16, true)
  V.wrapAt(c.msg or T(q[5]), 16, 98, 448, 19, 2)
  board(c, 6, 142, 630, G.plead.show)
end
-- ---------------------------------------------------------------- the judge: one of two witnesses lies; whose lie it is decides the verdict
G.judge = { name = {'Судебное заседание','In court'}, at = { 438, 64 } }
Rules.add('judge', G.judge.name,
  {'Один из двух свидетелей лжёт. Найдите ложь, и станет ясно, виновен ли человек. Потом выберите наказание.','One of two witnesses is lying. Find the lie and it will be clear whether the person is guilty. Then choose the sentence.'},
  {'Вверху переключатель: свидетель обвинения и свидетель защиты. Выберите фразу, потом улику, которая ей противоречит, и нажмите «Предъявить». Солгал обвинитель: человек невиновен. Солгала защита: виновен. Три ошибки, и решать придётся вслепую.','At the top you switch between the witness for the prosecution and the one for the defence. Choose a statement, then the evidence that contradicts it, and press Present. The prosecution lied: innocent. The defence lied: guilty. After three mistakes you must decide blind.'},
  {'Закон советует обычное наказание. Смягчающие обстоятельства делают его на ступень легче, отягчающие на ступень строже, но не выше тюрьмы, если закон сам не советует высшую меру. Каждая неверно предъявленная улика стоит звезды.','The law suggests the usual sentence. Mitigating circumstances make it a step lighter, aggravating ones a step harsher, but no further than prison unless the law itself suggests the highest measure. Every wrong piece of evidence costs a star.'})
function G.judge.new(c, lv)
  newCase(c); c.g = dice(100) <= 55 and 1 or 0; c.lies = c.g == 1 and 7 or 6; c.side, c.lv, c.left, c.max = 6, lv, 2, 3; deal(c, lv)
  c.cir = dice(5); c.cir = c.cir <= 2 and -1 or c.cir <= 4 and 1 or 0; c.ct = dice(3)
end
function G.judge.right(c) return clamp(1 + CASE[c.n][4] + c.cir, 1, CASE[c.n][4] == 4 and 5 or 4) end
function G.judge.top() local l = V.Code.law(V.World.C(V.hero)); return l.death and L('Смертная казнь', 'The death penalty') or l.life and L('Пожизненное заключение', 'Prison for life') or L('Самый долгий срок: ', 'The longest term: ') .. V.Code.span(l.top * 365) end
function G.judge.show(c) if X.show(c) or (c.miss or 0) >= c.max then c.vote = 1 end end
function G.judge.rule(c, v) -- 0 not guilty, 1..5 the sentence
  local d = v > 0 and math.abs(v - G.judge.right(c)) or 0
  local tr = ' ' .. L('На самом деле ', 'In truth: ') .. (c.g == 1 and L('виновен', 'guilty') or L('невиновен', 'innocent')) .. L(', лгал ', ', the liar was ') .. V.lower(T(CASE[c.n][c.lies][1])) .. '.'
  if c.g == 1 and v == 0 then finish(0, L('Отпустили виновного. Вечером он прислал вам цветы, и это хуже всего.', 'You let the guilty one go. In the evening flowers came from them, which is the worst part.') .. tr)
  elseif c.g == 0 and v > 0 then finish(0, L('Осудили невиновного. Через неделю нашёлся настоящий.', 'You convicted an innocent person. A week later the real culprit was found.') .. tr)
  elseif v == 0 then finish(max(1, 3 - (c.miss or 0)), L('Невиновен. Человек долго искал шапку, хотя она была в руках.', 'Not guilty. They looked for their hat a long time, though it was in their hands.'))
  else finish(max(1, (d == 0 and 3 or d == 1 and 2 or 1) - (c.miss or 0)), d == 0 and L('Виновен, и наказание по мерке. Зал молча встал.', 'Guilty, and the sentence fits. The room rose in silence.') or (v > G.judge.right(c) and L('Виновен, но вы погорячились.', 'Guilty, but you were too harsh.') or L('Виновен, но отделался легко.', 'Guilty, but got off lightly.')) .. ' ' .. L('По мерке: ', 'The fitting sentence: ') .. V.lower(G.judge.right(c) == 5 and G.judge.top() or T(FINE[G.judge.right(c)])) .. '.') end
end
function G.judge.draw(c)
  if not c.ev then G.judge.new(c, c.lv or 1) end
  local q = CASE[c.n]
  if c.vote then
    accused(q, 72, 2)
    V.wrapAt(c.msg or T(q[5]), 122, 102, 346, 21, 4)
    V.wrap((c.won == 6 and L('Лгал свидетель обвинения. ', 'The prosecution\'s witness lied. ') or c.won == 7 and L('Лгал свидетель защиты. ', 'The defence\'s witness lied. ') or L('Лжеца вы не нашли. ', 'You did not find the liar. '))
      .. L('Закон советует: ', 'The law suggests: ') .. (1 + q[4] == 5 and V.lower(G.judge.top()) or V.lower(T(FINE[1 + q[4]]))) .. '. ' .. (c.cir < 0 and T(SOFT[c.ct]) or c.cir > 0 and T(HARD[c.ct]) or L('Особых обстоятельств нет.', 'There are no special circumstances.')), 196, 444, 22, 4)
    V.btn(8, 296, 464, 52, L('Невиновен', 'Not guilty'), act(function() G.judge.rule(c, 0) end))
    V.text(16, 356, L('Виновен:', 'Guilty:'), 448, 19)
    for k = 1, 5 do V.btn(8, 380 + (k - 1) * 48, 464, 44, k == 5 and G.judge.top() or T(FINE[k]), act(function() G.judge.rule(c, k) end)) end
    return
  end
  V.btn(8, 70, 228, 44, '', act(function() c.side, c.at = 6, nil end)); V.text(14, 82, T(q[6][1]), 216, 17, true)
  V.btn(244, 70, 228, 44, '', act(function() c.side, c.at = 7, nil end)); V.text(250, 82, T(q[7][1]), 216, 17, true)
  V.ink(c.side == 6 and 12 or 248, 108, 220, 4)
  V.wrapAt(c.msg or T(q[5]) .. L(' Ошибок ', ' Mistakes ') .. (c.miss or 0) .. '/3.', 16, 120, 448, 18, 1)
  board(c, c.side, 142, 630, G.judge.show)
end

-- ---------------------------------------------------------------- who sits here, and the hero's own case
H.ROLE[18], H.ROLE[114], H.ROLE[115], H.ROLE[19] = 'plead', 'plead', 'judge', 'judge'
H.CALL.judge = {'Дело на сегодня: два свидетеля, и один из них приврёт. Зал уже полон, буфет тоже.','Today\'s case: two witnesses, and one of them will lie. The courtroom is full, and so is the buffet.'}
H.CALL.plead = {'Подзащитный невиновен, но свидетель обвинения клянётся в обратном. Где-то он врёт.','Your client is innocent, but the prosecution\'s witness swears otherwise. Somewhere they are lying.'}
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
