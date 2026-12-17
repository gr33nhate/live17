-- 66_opus.lua: a life's work. One thing made with one's own hands over years, in five steps. Careful work is slow and rushed work shows;
-- a critic tells the truth for money. What comes out is judged once and stays in the world after its maker
local V = App.V
local fl, min, max, round, clamp = App.math.fl, App.math.min, App.math.max, App.math.round, App.math.clamp
local L = V.L
local W, Law, Scene, Pol, Hero, K = V.World, V.EduLaw, V.Scene, V.Politics, V.Hero, V.Tale
local dice, page = Scene.dice, K.page
local function T(v) return L(v[1], v[2]) end
local function now() return V.elapsed or 0 end
-- s: k which work, st step 1..5, pr progress 0..100, q quality 0..100, did day of the last effort, auto, fin 1..3, inc royalties a week, left weeks of them, turn = the page after a step is due
local M = { s = {} }; V.Opus = M
local LIST = {
  { id = 'book', c = { 15, 13 }, t = {'Роман о дожде','A novel about rain'}, x = {'Книга, которую будут читать в поездах и класть под голову.','A book they will read on trains and put under their heads.'},
    s = { {'Первая фраза','The first sentence'}, {'Герой, который не слушается','A hero who will not obey'}, {'Середина, где все вязнут','The middle, where everybody gets stuck'}, {'Вычеркнуть лучшее','Cross out the best parts'}, {'Последняя точка','The last full stop'} } },
  { id = 'clock', c = { 7, 3 }, t = {'Часы с танцующим медведем','A clock with a dancing bear'}, x = {'Башенные часы. В полдень выходит медведь и танцует, в полночь только кланяется.','A tower clock. At noon a bear comes out and dances; at midnight he only bows.'},
    s = { {'Чертёж на скатерти','A drawing on the tablecloth'}, {'Семьсот шестерёнок','Seven hundred cogs'}, {'Медведь','The bear'}, {'Бой, от которого не вздрагивают','A chime that startles nobody'}, {'Поднять на башню','Up the tower'} } },
  { id = 'cure', c = { 12, 13 }, t = {'Лекарство от кашля в тумане','A cure for the fog cough'}, x = {'От него кашляет полстраны. Говорят, неизлечимо. Говорят те, кто не пробовал.','Half the country coughs with it. Incurable, they say. So say those who have not tried.'},
    s = { {'Сорок банок плесени','Forty jars of mould'}, {'Мышь выжила','The mouse survived'}, {'Мышь укусила профессора','The mouse bit the professor'}, {'Сто добровольцев','A hundred volunteers'}, {'Завод и первая партия','The factory and the first batch'} } },
  { id = 'bridge', c = { 21, 4 }, t = {'Мост, который поёт','The bridge that sings'}, x = {'Через реку, где три моста уже утонули. На ветру этот будет петь, если не ошибиться в тросах.','Over the river where three bridges have drowned. This one will sing in the wind, if the cables are right.'},
    s = { {'Спросить у реки','Ask the river'}, {'Опоры','The piers'}, {'Тросы','The cables'}, {'Прогнать через мост слона','March an elephant across'}, {'Первая нота','The first note'} } },
  { id = 'song', c = { 25, 23 }, t = {'Опера для одной кастрюли','An opera for one saucepan'}, x = {'Всё всерьёз: любовь, смерть, хор. Главную партию ведёт кастрюля.','All in earnest: love, death, a chorus. The saucepan has the leading part.'},
    s = { {'Мелодия с кухни','A tune from the kitchen'}, {'Найти ту самую кастрюлю','Find the right saucepan'}, {'Хор не смеётся','The chorus does not laugh'}, {'Репетиция без света','Rehearsal with no light'}, {'Премьера','Opening night'} } },
  { id = 'tree', c = { 8, 20 }, t = {'Яблоня, которая цветёт зимой','An apple tree that blooms in winter'}, x = {'Сорт, которого не бывает. Вы видели его во сне и помните вкус.','A variety that does not exist. You saw it in a dream and remember the taste.'},
    s = { {'Двести прививок','Two hundred grafts'}, {'Первая зима','The first winter'}, {'Козы','Goats'}, {'Один цветок','One blossom'}, {'Яблоко','An apple'} } },
}
M.LIST = LIST
local function def() return LIST[M.s.k or 0] end
local function skill(d) local p = V.person; return max(Hero.craftLevel(p, d.c[1]), fl(Hero.craftLevel(p, d.c[2]) * 0.8)) end
M.skill = skill
local NEED = 35
local function qual(n) M.s.q = clamp((M.s.q or 40) + n, 0, 100); return n > 0 and L(' Работа стала лучше.', ' The work is better for it.') or n < 0 and L(' Работа пострадала.', ' The work has suffered.') or '' end

page('op_doubt', {'Три часа ночи','Three in the morning'}, {'Вы проснулись и поняли, что «{m}» никуда не годится. Совсем. Даже кот ушёл из комнаты.','You woke up and understood that "{m}" is no good. None at all. Even the cat has left the room.'}, {
  { {'Переделать половину','Redo half of it'}, function() M.s.pr = -30; return L('Половину вы переделали. Другая половина испугалась и стала лучше сама.', 'You redid half of it. The other half took fright and improved by itself.') .. qual(14) end, { energy = -15, stress = 6 } },
  { {'Спать дальше','Go back to sleep'}, function() return dice(2) == 1 and L('Утром всё было прекрасно. В три часа ночи нельзя судить даже о супе.', 'In the morning it was splendid. At three at night one should not judge even soup.') .. qual(3) or L('Утром вы нашли в середине дыру. Кот сидел в ней.', 'In the morning you found a hole in the middle. The cat was sitting in it.') .. qual(-6) end, { stress = -8 } } })
page('op_fire', {'Мыши и вода','Mice and water'}, {'Прорвало трубу, и мыши спасались на том, чем вы заняты третий год. «{m}» плавает. Мыши смотрят виновато.','A pipe has burst, and the mice took refuge on what you have been busy with for years. "{m}" is afloat. The mice look guilty.'}, {
  { {'Сушить по листку, по винтику','Dry it sheet by sheet, screw by screw'}, function(p) p.energy = max(5, p.energy - 25); return L('Сушили неделю. Нашлась ошибка, которую без воды никто бы не увидел.', 'It took a week. It revealed a mistake that nobody would have seen without the water.') .. qual(8) end },
  { {'Нанять людей','Hire people'}, function(p, a) local n = a.v or 30; if K.need(p, n) then return false end; p.cash = p.cash - n; return L('Шестеро сушили, седьмой играл им на гармони. Ничего не пропало, кроме гармони.', 'Six dried, the seventh played them the accordion. Nothing was lost except the accordion.') .. qual(2) end },
  { {'Пусть останется как есть, с мышами','Leave it as it is, mice and all'}, function() return L('Назвали это свободой. Мыши с вами согласны.', 'You called it freedom. The mice agree.') .. qual(-10) end, { stress = -10, mood = 5 } } })
page('op_rival', {'Кто-то успел раньше','Somebody was faster'}, {'В газете пишут: {n} закончил{|а} почти то же самое. На фотографии улыбка и почти ваша идея, только из картона.','The paper says {n} has finished almost the same thing. In the photograph there is a smile, and nearly your idea, only made of cardboard.'}, {
  { {'Спешить, чтобы обогнать','Hurry to overtake'}, function() M.s.pr = 25; return L('Вы не спали девять дней. Обогнали, хотя потом долго искали, что именно.', 'You did not sleep for nine days. You overtook, though afterwards you looked long for what exactly.') .. qual(-9) end, { energy = -25, stress = 10 } },
  { {'Поехать и посмотреть','Go and have a look'}, function() return L('Картон. Но одну мысль вы унесли с собой, под шляпой.', 'Cardboard. But one idea you took away with you, under your hat.') .. qual(9) end, { stress = 4 } },
  { {'Поздравить','Send congratulations'}, function(_, a) V.Know.addContact(a.n or '?', L('тоже делает это','does the same thing'), W.S(V.hero) or 1, 40); return {'Вам ответили: «Ваше будет лучше. Я видел{|а} вас ночью у окна». Вы купили занавески.','The answer came: "Yours will be better. I saw you at the window at night." You bought curtains.'} end, { mood = 10 } } })
page('op_money', {'Человек с мешком','The man with a sack'}, {'Фабрикант даёт {s} и просит одну мелочь: чтобы «{m}» рекламировало его мыло. Совсем чуть-чуть. В самом конце. Крупно.','A manufacturer offers {s} and asks for a trifle: that "{m}" should advertise his soap. Just a little. At the very end. In large letters.'}, {
  { {'Взять деньги и мыло','Take the money and the soap'}, function(p, a) return L('Мыло пахнет сиренью. «Почти незаметно», сказал фабрикант и расплатился: ', 'The soap smells of lilac. "Hardly noticeable," said the manufacturer, and paid: ') .. K.gain(a.v or 200) .. '.' .. qual(-14) end },
  { {'Отказать','Refuse'}, function() return L('Он оставил кусок мыла на память. Вы помыли руки и сели работать.', 'He left a bar of soap to remember him by. You washed your hands and sat down to work.') .. qual(6) end, { mood = 8 } },
  { {'Спрятать мыло так, чтобы не нашли','Hide the soap where nobody finds it'}, function(p, a) if K.try(4, 18) then return L('Фабрикант искал мыло час и заплатил за то, что не нашёл: ', 'The manufacturer searched for an hour and paid for not finding it: ') .. K.gain(a.v or 200) .. '.' end; return L('Мыло нашёл критик. Писал пеной.', 'A critic found the soap. He wrote in foam.') .. qual(-8) end } })
-- the day it is shown
local RES = {
  book = { {'Книгу купили одиннадцать человек. Девять из них, чтобы подпереть шкаф. Двое прочли и приходят к вам по четвергам.','Eleven people bought it. Nine of them to prop up a wardrobe. Two read it, and come to see you on Thursdays.'}, {'Критик написал: «Промокаешь». Это была похвала.','A critic wrote: "One gets wet." It was praise.'}, {'В день выхода пошёл дождь, и никто не раскрыл зонта. В поездах проезжают свои станции.','On the day it came out it rained, and nobody opened an umbrella. On trains people miss their stops.'} },
  clock = { {'Медведь вышел в полдень и застрял. Танцуют теперь голуби, вокруг него.','The bear came out at noon and got stuck. Now the pigeons dance, around him.'}, {'Медведь танцует, хотя немного хромает. Город полюбил его именно за это.','The bear dances, with a slight limp. That is exactly why the town loves him.'}, {'Весь город стоял с открытым ртом. Медведь станцевал, поклонился и, клянутся дети, подмигнул.','The whole town stood gaping. The bear danced, bowed and, the children swear, winked.'} },
  cure = { {'Кашель остался, зато пропала икота. Вам пишут благодарные икавшие.','The cough stayed, but the hiccups are gone. Grateful hiccuppers write to you.'}, {'Помогает семи из десяти. Остальные трое говорят, что вкусно.','It helps seven out of ten. The other three say it tastes good.'}, {'Впервые за сто лет в тумане тихо. Люди выходят ночью послушать.','For the first time in a hundred years it is quiet in the fog. People go out at night to listen.'} },
  bridge = { {'Мост стоит и молчит. В сильный ветер немного ворчит.','The bridge stands and keeps silent. In a strong wind it grumbles a little.'}, {'Мост поёт одну ноту. Настройщик говорит, что это «ля», и ходит её слушать.','The bridge sings one note. The piano tuner says it is an A, and comes to listen.'}, {'Ветер подул, и мост запел. Извозчик остановил лошадь, снял шапку и надел её на лошадь.','The wind rose and the bridge began to sing. A cabman stopped his horse, took off his hat and put it on the horse.'} },
  song = { {'Публика смеялась в третьем акте, где смерть. Кастрюля держалась лучше всех.','The audience laughed in the third act, where the death is. The saucepan bore up best of all.'}, {'Хлопали стоя. Правда, сидеть было негде.','A standing ovation. There were no seats, to be sure.'}, {'После последнего удара молчали минуту. Потом весь зал пошёл домой и обнял свои кастрюли.','After the last stroke there was a minute of silence. Then the whole house went home and hugged their saucepans.'} },
  tree = { {'Яблоня цветёт, как все, в мае. Но вы с ней разговариваете, и она слушает.','The tree blooms in May, like any other. But you talk to it, and it listens.'}, {'В январе распустился один цветок. Его охраняли с фонарями.','In January a single blossom opened. They guarded it with lanterns.'}, {'Снег, луна и белое дерево, от которого пахнет летом. Люди шли к нему всю ночь.','Snow, the moon, and a white tree that smelled of summer. People walked to it all night.'} },
}
page('op_last', {'Готово','It is finished'}, {'Вы отошли на шаг, потом ещё на два. «{m}». Дальше от вас уже ничего не зависит. Руки не знают, куда себя деть.','You took a step back, then two more. "{m}". Nothing depends on you any more. Your hands do not know what to do with themselves.'}, {
  { {'Показать людям','Show it to people'}, function() return M.finish(0) end },
  { {'Показать и не подписать','Show it unsigned'}, function() return M.finish(1) end, { stress = -12 } } }, true)
function M.finish(shy)
  local s, d, p = M.s, def(), V.person; if not d then return '' end
  local q = s.q + dice(17) - 9
  s.fin = q >= 80 and 3 or q >= 48 and 2 or 1
  local big = ({ 4, 18, 40 })[s.fin]
  for c, t in ipairs(W.Cities()) do if not t.ghost and t.country == W.C(V.hero) then Pol.addFame(c, shy == 1 and fl(big / 4) or c == W.S(V.hero) and big or fl(big / 2)) end end
  s.inc = ({ 1, 10, 35 })[s.fin] + fl(skill(d) / 8) * s.fin; s.left = ({ 40, 250, 700 })[s.fin]
  p.mood = clamp((p.mood or 60) + ({ -8, 15, 35 })[s.fin], 0, 100); if V.Odds then V.Odds.xp(({ 20, 50, 90 })[s.fin]) end
  if V.Clan and s.fin >= 2 then V.Clan.s.m.opus = T(d.t) end
  V.Past.add((s.fin == 3 and L('Дело жизни удалось: ', 'A life\'s work, a triumph: ') or s.fin == 2 and L('Дело жизни закончено: ', 'A life\'s work completed: ') or L('Дело жизни вышло скромным: ', 'A life\'s work, a modest one: ')) .. T(d.t) .. '.', true)
  return T(RES[d.id][s.fin]) .. (shy == 1 and L(' Автора ищут до сих пор. Вы ищете вместе со всеми.', ' They are still looking for the author. You are looking along with everybody.') or '')
end

-- ---------------------------------------------------------------- work
local function ready() local s = M.s; return s.k and not s.fin and not s.turn and now() - (s.did or -99) >= 7 end
function M.start(i)
  local d = LIST[i]; if M.s.k and not M.s.fin then return false end
  if skill(d) < NEED then V.err = L('Сначала научитесь ремеслу. Нужно ', 'Learn the craft first. You need ') .. NEED .. L(' из 100, у вас ', ' of 100, you have ') .. skill(d) .. '.'; return false end
  return App.tx(function() local old = M.s; M.s = { k = i, st = 1, pr = 0, q = 38 + fl(skill(d) / 8), since = now(), inc = old.inc, left = old.left }; V.log(L('Дело жизни', 'A life\'s work'), T(d.t) .. '. ' .. T(d.s[1]) .. '.'); V.Past.add(L('Начато дело жизни: ', 'A life\'s work begun: ') .. T(d.t) .. '.'); return true end)
end
-- hands alone carry the work only as far as the craft goes; chances taken on the way may lift it higher
local function top(d) return 42 + fl(skill(d) * 0.45) end
local function step(n, q) -- progress and quality
  local s, d = M.s, def(); s.did = now(); s.pr = s.pr + n; if q < 0 or s.q < top(d) then qual(min(q, q < 0 and q or top(d) - s.q)) end
  Hero.gainCraft(V.person, d.c[1], 1)
  if s.pr >= 100 then s.pr = 100; s.turn = now() + 1 end
end
function M.work(how) -- 1 with care, 2 fast, 3 ask a critic
  local s, d, p = M.s, def(), V.person
  if not ready() or (Law.prisonDays or 0) > 0 then return false end
  if how == 3 then
    local n = M.fee(); if K.need(p, n) or not V.Week.spend(60) then return false end
    return App.tx(function() p.cash = p.cash - n; s.did = now(); local q = s.q; M.say = (q >= 70 and L('Знаток молчал пять минут и попросил воды. ', 'The expert was silent for five minutes and asked for water. ') or q >= 48 and L('Знаток сказал: «Живое». И показал, где болит. ', 'The expert said: "It lives." And showed where it hurts. ') or L('Знаток похвалил погоду. Потом честно сказал остальное. ', 'The expert praised the weather. Then honestly said the rest. ')) .. L('Вы исправили, что успели. Качество сейчас ', 'You mended what you could. The quality now is ') .. min(100, q + 4) .. '/100.'; qual(4); return true end)
  end
  if p.energy < 20 then V.err = L('Нужно хотя бы 20 бодрости.', 'You need at least 20 energy.'); return false end
  if not V.Week.spend(how == 1 and 180 or 120) then return false end
  return App.tx(function()
    p.energy = p.energy - (how == 1 and 12 or 14); local sk = skill(d)
    if how == 1 then local good = dice(100) <= 35 + fl(sk / 2) + V.Odds.s(6) * 2; step(5 + fl(sk / 34), good and 2 or 0); M.say = good and L('Сегодня всё ложилось само. Такие дни записывают.', 'Today everything fell into place by itself. One writes such days down.') or L('Медленно. Зато переделывать не придётся.', 'Slow. But there will be nothing to redo.')
    else local bad = dice(100) <= 62 - fl(sk / 3); step(10 + fl(sk / 25), bad and -2 or 0); M.say = bad and L('Быстро. В одном месте вы зажмурились.', 'Fast. At one point you closed your eyes.') or L('Быстро и почти не видно.', 'Fast, and it hardly shows.') end
    return true
  end)
end
function M.fee() return K.part(0.02, 6, 400) end
local TURN = { 'op_doubt', 'op_fire', 'op_rival', 'op_money' }
local function week(p, led)
  local s = M.s; if not p.alive then return end
  if (s.left or 0) > 0 then s.left = s.left - 1; p.cash = p.cash + (s.inc or 0) end
  local d = def(); if not d or s.fin then return end
  if s.auto and ready() and (Law.prisonDays or 0) == 0 and W.S(V.hero) and p.energy >= 45 then p.energy = p.energy - 10; step(4 + fl(skill(d) / 40), dice(3) == 1 and 1 or 0) end
  if s.turn and now() >= s.turn and (s.st == 5 and not Scene.q[1] and W.S(V.hero) and (Law.prisonDays or 0) == 0 or K.free(14)) then
    local v = s.st == 4 and K.part(0.5, 250, 20000) or K.part(0.05, 15, 1500); local n, f = V.Foe.somebody(nil, dice(2) == 1)
    local k = s.st == 5 and 'op_last' or TURN[s.st]
    if K.push(k, { n = n, f = f and true or false, m = T(d.t), v = v, s2 = V.dollars(v) }) then if s.st < 5 then s.st = s.st + 1; s.pr = 0; s.turn = nil; V.log(L('Дело жизни', 'A life\'s work'), T(d.s[s.st]) .. '.') end end
  end
end
function M.heir() local s = M.s; M.s = { inc = s.inc, left = s.left } end

local function pick()
  V.header(L('Дело жизни', 'A life\'s work'), L('одно, но своё', 'one, but your own'))
  local y = V.wrap(L('Пять шагов, несколько лет, свои руки. Нужно ремесло не ниже 35 из 100. Вещь останется, когда вас не будет.', 'Five steps, several years, your own hands. You need 35 of 100 in the craft. The thing will remain when you are gone.'), 76, 444, 22) + 8
  for i, d in ipairs(LIST) do
    local n = skill(d)
    if n >= NEED then V.btn(8, y, 464, 84, '', function() V.confirm(T(d.t) .. '?', T(d.x), function() M.start(i) end, L('Начать', 'Begin')) end) else V.card(8, y, 464, 84) end
    V.bold(18, y + 4, T(d.t), 444, 19); V.wrapAt(T(d.x), 18, y + 27, 444, 17, 2); V.text(18, y + 63, V.lower(Hero.craftName(d.c[1])) .. L(' или ', ' or ') .. V.lower(Hero.craftName(d.c[2])) .. ': ' .. n .. ' / ' .. NEED, 444, 15); y = y + 90
  end
  V.bottom(V.go('self'))
end
local function draw()
  local s, d = M.s, def(); if not d then return pick() end
  V.header(L('Дело жизни', 'A life\'s work'), T(d.t))
  local y = V.wrap(T(d.x), 80, 444, 25) + 8
  for i = 1, 5 do V.box(16, y + 4, 14, 14); if s.fin or i < s.st then V.ink(19, y + 7, 8, 8) end; if i == s.st and not s.fin then V.bold(40, y, T(d.s[i]), 420, 19) else V.text(40, y, T(d.s[i]), 420, 19) end; y = y + 28 end
  y = y + 6
  if s.fin then
    y = V.wrap(T(RES[d.id][s.fin]), y, 444, 26) + 10
    if (s.left or 0) > 0 then y = V.wrap(L('Приносит в неделю ', 'It brings a week ') .. V.dollars(s.inc) .. '.', y, 444, 24) + 8 end
    V.btn(8, 590, 464, 54, L('Начать новое дело', 'Begin another work'), function() M.s = { inc = s.inc, left = s.left } end)
    V.bottom(V.go('self')); return
  end
  V.text(16, y, L('Сделано', 'Done'), 180, 18); V.box(216, y + 4, 180, 14); V.ink(218, y + 6, fl(176 * clamp(s.pr, 0, 100) / 100), 10); V.text(404, y, max(0, s.pr) .. '%', 66, 18); y = y + 30
  if M.say then y = V.wrap(M.say, y, 444, 23, 4) + 8 end
  local left = 7 - (now() - (s.did or -99))
  if s.turn then y = V.wrap(L('Шаг закончен. На днях что-то случится.', 'The step is done. Something will happen within days.'), y, 444, 24) + 8
  elseif left > 0 then V.text(16, y, L('Следующий раз через дней: ', 'Next time in days: ') .. left, 448, 18); y = y + 32
  else
    for i, q in ipairs({ { {'Работать тщательно','Work with care'}, {'3 часа, бодрость -12 · медленно, но хорошо','3 hours, energy -12 · slow but good'} }, { {'Работать быстро','Work fast'}, {'2 часа, бодрость -14 · вдвое скорее, бывает халтура','2 hours, energy -14 · twice as fast, sometimes shoddy'} }, { {'Показать знатоку','Show it to an expert'} } }) do
      V.btn(8, y, 464, 50, '', function() M.work(i) end); V.bold(18, y + 5, T(q[1]), 444, 18); V.text(18, y + 27, q[2] and T(q[2]) or V.dollars(M.fee()) .. L(' · скажет правду и поможет', ' · tells the truth and helps'), 444, 16); y = y + 56
    end
  end
  V.btn(8, y, 464, 46, s.auto and L('Заниматься каждую неделю: да', 'Work on it every week: yes') or L('Заниматься каждую неделю: нет', 'Work on it every week: no'), function() App.tx(function() s.auto = not s.auto or nil; return true end) end)
  V.bottom(function() M.say = nil; V.screen = 'self' end)
end
K.menu(function() local s, d = M.s, def()
  return d and L('Дело жизни: ', 'A life\'s work: ') .. V.lower(T(d.t)) .. (s.fin and '' or ' · ' .. s.st .. '/5') or L('Дело жизни: выбрать', 'A life\'s work: choose'), function() M.say = nil; V.screen = 'opus' end end)
App.reg('opus', {
  reset = function() M.s, M.say = {}, nil end, week_end = week,
  extra = function() return { s = M.s } end, setExtra = function(x) M.s, M.say = x.s or {}, nil end,
  screens = { opus = draw },
})
