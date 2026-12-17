-- 69_riddle.lua: mysteries of small towns. Five people, four things known about each, five traces; one of the two witnesses is mistaken.
-- The traces always point to one person only, and the player has to say the name aloud
local V = App.V
local fl, min, max, round, clamp = App.math.fl, App.math.min, App.math.max, App.math.round, App.math.clamp
local L = V.L
local W, Law, Scene, Pol, Hero, K, O = V.World, V.EduLaw, V.Scene, V.Politics, V.Hero, V.Tale, V.Odds
local dice, page = Scene.dice, K.page
local function T(v) return L(v[1], v[2]) end
local function now() return V.elapsed or 0 end
-- s: k the case, c town, by the last day, who = { { n, f, r role, a = { 0/1 x4 }, met, no } }, at = the four attributes, cl = { { at index, value, found } x5 }, g the guilty one, done cases, last, won
local M = { s = { done = {} } }; V.Riddle = M
local CASES = {
  { id = 'bell', t = {'Украли колокол','The bell is gone'}, x = {'Ночью с башни пропал колокол весом в полтонны. Никто ничего не слышал, и это особенно обидно.','In the night a bell weighing half a ton vanished from the tower. Nobody heard a thing, which is what hurts most.'},
    p = { {'Колокольня','The belfry'}, {'Верёвка','The rope'}, {'Следы во дворе','Tracks in the yard'}, {'Звонарь','The bell-ringer'}, {'Ночной булочник','The night baker'} },
    e = {'{n}: «Он будил меня сорок лет. Я хотел{|а} один раз выспаться». Колокол нашли в копне сена, он тоже спал.','{n}: "It woke me for forty years. I wanted to sleep in, once." The bell was found in a haystack, also asleep.'} },
  { id = 'statue', t = {'Пропал памятник','The statue has left'}, x = {'На площади пустой постамент и записка «Вышел. Буду к обеду». Обед был вчера.','On the square there is an empty pedestal and a note: "Out. Back by lunch." Lunch was yesterday.'},
    p = { {'Постамент','The pedestal'}, {'Записка','The note'}, {'Тележка в кустах','A cart in the bushes'}, {'Цветочница','The flower seller'}, {'Голубятник','The pigeon keeper'} },
    e = {'{n}: «Я его только помыть. Сто лет стоит грязный, а люди же смотрят». Памятник сидел в бане, чистый и розовый.','{n}: "I only meant to wash him. A hundred years in the dirt, and people looking." The statue was sitting in the bathhouse, clean and pink.'} },
  { id = 'pies', t = {'Ночной едок пирогов','The night pie-eater'}, x = {'Каждую ночь с подоконников исчезают пироги. Остаётся чистая тарелка и монета, всегда на цент меньше цены.','Every night pies vanish from the window sills. A clean plate is left, and a coin, always a cent short.'},
    p = { {'Подоконник','The sill'}, {'Чистая тарелка','The clean plate'}, {'Крошки до забора','Crumbs to the fence'}, {'Вдова Пирогова','The pie widow'}, {'Мальчик на дереве','The boy in the tree'} },
    e = {'{n}: «Дома меня посадили на капусту». Все заплакали и поставили на подоконник пирог. С капустой.','{n}: "At home they put me on cabbage." Everybody wept, and a pie was put on the sill. A cabbage one.'} },
  { id = 'mill', t = {'Привидение на мельнице','The ghost of the mill'}, x = {'По ночам на старой мельнице горит свет и кто-то поёт басом. Мельник двадцать лет как умер и пел тенором.','At night there is a light in the old mill and somebody sings bass. The miller has been dead for twenty years, and he was a tenor.'},
    p = { {'Жернова','The millstones'}, {'Свечной огарок','A candle end'}, {'Мука на полу','Flour on the floor'}, {'Сторож с плотины','The dam keeper'}, {'Рыбак','The angler'} },
    e = {'{n}: «Дома петь не дают». На следующей неделе весь город пришёл на мельницу с табуретками. Билетов не хватило.','{n}: "They will not let me sing at home." Next week the whole town came to the mill with stools. There were not enough tickets.'} },
  { id = 'post', t = {'Письма без марок','Letters with no stamps'}, x = {'Весь город получает письма без подписи: «Вы хороший человек». Люди в панике. Трое уже сознались в хорошем.','The whole town is getting unsigned letters: "You are a good person." People are in a panic. Three have already confessed to being good.'},
    p = { {'Почерк','The handwriting'}, {'Конверт','The envelope'}, {'Почтовый ящик','The letter box'}, {'Почтальон','The postman'}, {'Аптекарь','The chemist'} },
    e = {'{n}: «Мне никто не писал, вот я и начал{|а} сам{|а}». Назавтра почта принесла {v} мешок писем. Без марок.','{n}: "Nobody ever wrote to me, so I began myself." Next day the post brought {n} a sack of letters. With no stamps.'} },
  { id = 'goat', t = {'Козу выбрали в совет','A goat on the council'}, x = {'На выборах победила коза по имени Маргарита. Сто двенадцать голосов вписаны одной рукой. Коза уже просит кабинет.','The election was won by a goat called Margaret. A hundred and twelve votes are in one hand. The goat is already asking for an office.'},
    p = { {'Бюллетени','The ballots'}, {'Урна','The ballot box'}, {'Чернильница','The inkwell'}, {'Секретарь комиссии','The election clerk'}, {'Сама Маргарита','Margaret herself'} },
    e = {'{n}: «Она хотя бы не обещает». Совет посовещался и оставил козе голос, совещательный. Дороги починили через неделю.','{n}: "At least she makes no promises." The council conferred and left the goat a voice, an advisory one. The roads were mended within a week.'} },
}
-- what can be told of a person and what it leaves behind: about the person {1, 0}, a trace {1, 0}, a witness {1, 0}
local ATTR = {
  { {'левша','left-handed'}, {'правша','right-handed'}, {'Узел и царапины сделаны левой рукой.','The knot and the scratches were made by a left hand.'}, {'Узел затянут правой рукой, как у всех.','The knot was pulled tight by a right hand, like everybody\'s.'}, {'«Держал левой рукой, я видел!»','"The left hand it was, I saw it!"'}, {'«Правой махнули, точно».','"It was the right hand that waved, for sure."'} },
  { {'высокого роста','tall'}, {'маленького роста','short'}, {'Следы на высоте, куда без роста не достать.','Marks at a height no short person could reach.'}, {'Всё трогали низко, у самой земли.','Everything was touched low, close to the ground.'}, {'«Высоченная тень, до фонаря!»','"A huge shadow, up to the lamp!"'}, {'«Маленькая такая фигура, я думал, ребёнок».','"A tiny figure, I took it for a child."'} },
  { {'курит трубку','smokes a pipe'}, {'не курит','does not smoke'}, {'Пепел, тёплый и вишнёвый.','Ash, warm and smelling of cherry.'}, {'Ни пепла, ни запаха дыма, зато фантик от мятной конфеты.','No ash, no smell of smoke, but a mint wrapper.'}, {'«Дымом тянуло, вкусным».','"There was a smell of smoke, a nice one."'}, {'«Никакого дыма. У меня нос, знаете ли».','"No smoke at all. I have a nose, you know."'} },
  { {'хромает','walks with a limp'}, {'ходит ровно','walks evenly'}, {'Один след глубже другого.','One footprint is deeper than the other.'}, {'Следы ровные, будто по линейке.','The footprints are even, as if along a ruler.'}, {'«Шаги такие: тук, шарк. Тук, шарк».','"The steps went: tap, shuffle. Tap, shuffle."'}, {'«Шли легко, ровно, даже с припрыжкой».','"The walk was light and even, with a skip in it."'} },
  { {'в жёлтом шарфе','in a yellow scarf'}, {'в сером пальто','in a grey coat'}, {'На гвозде жёлтая нитка.','A yellow thread on a nail.'}, {'На гвозде серая нитка, от пальто.','A grey thread on a nail, from a coat.'}, {'«Шарф горел, как фонарь».','"The scarf was like a lantern."'}, {'«Серая фигура, сливалась с ночью».','"A grey figure, lost in the night."'} },
  { {'не выносит собак','cannot stand dogs'}, {'любит собак','loves dogs'}, {'Собаку заперли в сарае и положили ей кость издалека.','The dog was shut in the shed, with a bone thrown from afar.'}, {'Собака не лаяла, у неё почёсан живот.','The dog did not bark; its belly has been scratched.'}, {'«Обходили мою собаку за три двора».','"They went three yards round to avoid my dog."'}, {'«Моя собака виляла хвостом. Предательница».','"My dog was wagging its tail. The traitor."'} },
}
M.CASES, M.ATTR = CASES, ATTR
local ROLE = { {'аптека','the chemist\'s'}, {'школа','the school'}, {'баня','the bathhouse'}, {'похоронная контора','the undertaker\'s'}, {'оркестр','the band'}, {'налоговая','the tax office'}, {'цирк на пенсии','a retired circus act'}, {'ломбард','the pawnshop'}, {'хор','the choir'}, {'пасека','the beehives'} }
local CHAT = { {'«Спросите лучше соседей. Они такого про меня расскажут!»','"Better ask the neighbours. The things they will tell you about me!"'}, {'«В ту ночь я спал{|а}. Подушка подтвердит».','"I was asleep that night. The pillow will confirm it."'}, {'«Я? Никогда. А сколько за это дают?»','"Me? Never. And how much does one get for it?"'}, {'«Вы хорошо спрашиваете. Чаю?»','"You ask well. Tea?"'}, {'«Если найдёте, кто это, пожмите ему руку. То есть арестуйте».','"If you find out who it was, shake their hand. I mean, arrest them."'} }

page('rd_call', {'Просят помочь','They ask for help'}, {'{m}. Полиция завела дело и чихает над ним третий день. Вас спрашивают: «У вас же есть голова?»','{m}. The police have opened a file and have been sneezing over it for three days. They ask you: "You have a good head, do you not?"'}, {
  { {'Взяться','Take it on'}, function(_, a) M.open(a.k or 1, a.c); return {'Вам выдали лупу, право задавать вопросы и три недели. Загляните в «Дела».','They gave you a magnifying glass, the right to ask questions and three weeks. Look into "Affairs".'} end, { mood = 4 } },
  { {'Отказаться','Decline'}, function() M.s.last = now() + 700; return {'«Жаль», сказали вам и пошли спрашивать козу.','"A pity," they said, and went to ask a goat.'} end } })

-- may the traces point to this one? w = weights: the witness that lies is not known, so both of them cannot lie
function M.fits(i, known)
  local s = M.s; local q = s.who[i]; local lies = 0
  for k, c in ipairs(s.cl) do if not known or c[3] then if q.a[c[1]] ~= c[2] then if k <= 3 then return false end; lies = lies + 1 end end end
  return lies <= 1 and (known or lies == 1)
end
function M.open(k, c)
  local s = M.s; local l = { 1, 2, 3, 4, 5, 6 }
  for i = 6, 2, -1 do local j = dice(i); l[i], l[j] = l[j], l[i] end
  s.at = { l[1], l[2], l[3], l[4] }; s.k, s.c, s.by, s.say = k, c or W.S(V.hero) or 1, now() + 21, nil
  local names = {}
  for try = 1, 200 do
    s.who, s.cl, s.g = {}, {}, dice(5)
    for i = 1, 5 do s.who[i] = { a = { dice(2) - 1, dice(2) - 1, dice(2) - 1, dice(2) - 1 } } end
    local g = s.who[s.g].a
    -- three traces about different things; the fourth thing is told by the honest witness, the other one is wrong about something
    local o = { 1, 2, 3, 4 }; for i = 4, 2, -1 do local j = dice(i); o[i], o[j] = o[j], o[i] end
    for i = 1, 3 do s.cl[i] = { o[i], g[o[i]] } end
    local lie = dice(2); s.cl[3 + lie] = { o[dice(3)], 0 }; s.cl[3 + lie][2] = 1 - g[s.cl[3 + lie][1]]; s.cl[6 - lie] = { o[4], g[o[4]] }
    local n, half = 0, 0
    for i = 1, 5 do if M.fits(i) then n = n + 1 end; local same = true; for j = 1, 3 do if s.who[i].a[o[j]] ~= g[o[j]] then same = false end end; if same then half = half + 1 end end
    if n == 1 and (half == 2 or try > 120 and half <= 2) then break end
  end
  for i = 1, 5 do
    local n, f; for _ = 1, 20 do n, f = V.Foe.somebody(nil, dice(2) == 1); if not names[n:match('%S+$')] then break end end
    names[n:match('%S+$')] = 1; local q = s.who[i]; q.n, q.f, q.r, q.h = n, f and true or false, (k * 3 + i * 2 + dice(2)) % #ROLE + 1, dice(#CHAT)
  end
  M.sel = nil; V.filter = 1; V.log(L('Загадка', 'A mystery'), T(CASES[k].t) .. '.')
end
local function here() if (Law.prisonDays or 0) > 0 or W.S(V.hero) ~= M.s.c then V.err = L('Это в другом городе: ', 'That is in another town: ') .. W.title(W.Cities()[M.s.c or 1]) .. '.'; return false end; return true end
function M.talk(i) -- a person tells two things, then the other two
  local s = M.s; local q = s.k and s.who[i]; if not q or not here() or (q.met or 0) >= 2 or not V.Week.spend(30) then return false end
  return App.tx(function() q.met = (q.met or 0) + (O.s(5) >= 7 and 2 or 1); q.met = min(2, q.met); s.say = q.n .. ': ' .. Scene.say(CHAT[(q.h + q.met) % #CHAT + 1], q); return true end)
end
function M.look(i)
  local s = M.s; local c = s.k and s.cl[i]; if not c or c[3] or not here() or not V.Week.spend(45) then return false end
  return App.tx(function() c[3] = 1; s.say = nil; return true end)
end
function M.clue(i) local c = M.s.cl[i]; return T(ATTR[M.s.at[c[1]]][(i <= 3 and 3 or 5) + 1 - c[2]]) end
function M.trait(q, j) return T(ATTR[M.s.at[j]][2 - q.a[j]]) end
function M.accuse(i)
  local s, p = M.s, V.person; local q = s.k and s.who[i]; if not q or not here() then return false end
  return App.tx(function()
    local cs = CASES[s.k]; local won = i == s.g; s.done[cs.id] = won and 2 or 1; s.last = now()
    if won then
      local n = 20 + W.Cities()[s.c].class * 15 + dice(40); p.cash = p.cash + n; Pol.addFame(s.c, 12); O.xp(30); p.mood = min(100, (p.mood or 60) + 15); s.won = (s.won or 0) + 1
      s.fin = Scene.say(cs.e, q) .. L(' Вам заплатили ', ' They paid you ') .. V.dollars(n) .. '.'; V.Past.add(L('Загадка раскрыта: ', 'A mystery solved: ') .. T(cs.t) .. '.')
    else
      local g = s.who[s.g]; Pol.addFame(s.c, -8); p.stress = min(100, (p.stress or 0) + 10)
      s.fin = Scene.say({'{n} плачет и показывает алиби: всю ночь играл{|а} на тубе, весь дом слышал. ','{n} weeps and shows an alibi: playing the tuba all night, the whole house heard it. '}, q) .. L('Через неделю сознался настоящий виновник: ', 'A week later the real culprit confessed: ') .. g.n .. '. ' .. L('Вас теперь спрашивают, который час, и проверяют.', 'People now ask you the time, and then check it.')
    end
    s.ft, s.k = cs.t, nil; return true
  end)
end
local function week(p)
  local s = M.s; if not p.alive then return end
  if s.k and now() > s.by then s.done[CASES[s.k].id] = 1; s.last = now(); V.log(L('Загадка', 'A mystery'), L('Время вышло, след остыл: ', 'Time ran out, the trail is cold: ') .. V.lower(T(CASES[s.k].t)) .. '.'); s.k, s.fin = nil, nil; return end
  if s.k or now() < 90 or now() - (s.last or -999) < 300 or not K.free(24) or dice(14) > 1 then return end
  local l = {}; for i, c in ipairs(CASES) do if not s.done[c.id] then l[#l + 1] = i end end
  if l[1] then local k = l[dice(#l)]; s.last = now(); K.push('rd_call', { k = k, m = T(CASES[k].t) }) end
end
function M.heir() local s = M.s; if not s.k then s.done, s.fin = {}, nil end end -- other people, other mysteries
local function draw()
  local s = M.s
  if not s.k then
    if not s.fin then V.screen = 'deals'; return end
    V.header(L('Загадка', 'A mystery'), T(s.ft)); V.wrap(s.fin, 96, 444, 30); V.bottom(function() s.fin = nil; V.screen = 'deals' end); return
  end
  local cs = CASES[s.k]
  V.header(T(cs.t), W.title(W.Cities()[s.c]) .. L(' · дней осталось ', ' · days left ') .. max(0, s.by - now()))
  V.wrap(T(cs.x), 72, 448, 22, 4); V.tabs({ L('Люди', 'People'), L('Следы', 'Traces') })
  local y = 210
  if V.filter == 1 then
    for i, q in ipairs(s.who) do
      local met = q.met or 0; V.card(8, y, 464, 83); V.Face.who(12, y + 8, 0.62, { name = q.n, cid = s.c, fem = q.f })
      V.bold(88, y + 4, q.n, 270, 18); V.text(88, y + 26, T(ROLE[q.r]), 270, 15)
      local t = {}; for j = 1, met * 2 do t[#t + 1] = M.trait(q, j) end
      V.wrapAt(t[1] and table.concat(t, ', ') or L('пока ничего не известно', 'nothing is known yet'), 88, y + 44, 274, 18, 2)
      if met < 2 then V.btn(370, y + 3, 98, 38, L('Спросить', 'Ask'), function() M.talk(i) end) end
      V.btn(370, y + 42, 98, 38, q.no and L('Вернуть', 'Restore') or L('Отмести', 'Rule out'), function() q.no = not q.no or nil end)
      if q.no then V.line(88, y + 14, 360, y + 14); V.line(88, y + 15, 360, y + 15) else V.hit(8, y, 356, 83, function() V.confirm(q.n .. '?', L('Назвать имя вслух можно один раз. Ошибётесь, и вам это запомнят.', 'You may say the name aloud only once. If you are wrong, it will be remembered.'), function() M.accuse(i) end, L('Назвать', 'Say it')) end, q.n) end
      y = y + 86
    end
    if s.say then V.wrapAt(s.say, 14, y + 2, 452, 20, 2) else V.wrapAt(L('Разговор 30 минут, расскажут о двух приметах. Нажмите на человека, чтобы обвинить.', 'A talk takes 30 minutes and tells you two things. Tap a person to accuse.'), 14, y + 2, 452, 20, 2) end
  else
    for i = 1, 5 do
      local c = s.cl[i]; if c[3] then V.card(8, y, 464, 74) else V.btn(8, y, 464, 74, '', function() M.look(i) end) end
      V.bold(20, y + 7, T(cs.p[i]), 330, 19); V.wrapAt(c[3] and M.clue(i) or L('осмотреть · 45 минут', 'look into it · 45 minutes'), 20, y + 32, 440, 20, 2); if i > 3 then V.text(330, y + 8, L('свидетель', 'a witness'), 130, 16) end; y = y + 80
    end
    V.wrap(L('Следы не врут. Из двух свидетелей один ошибается, вот только который?', 'Traces do not lie. One of the two witnesses is mistaken, but which?'), y + 6, 444, 24)
  end
  V.bottom(V.go('deals'))
end
App.reg('riddle', {
  reset = function() M.s = { done = {} } end, week_end = week,
  extra = function() return { s = M.s } end, setExtra = function(x) local s = x.s or {}; s.done = s.done or {}; M.s = s end,
  deal_cards = function(cards) local s = M.s; if s.k then cards[#cards + 1] = { L('Загадка: ', 'A mystery: ') .. V.lower(T(CASES[s.k].t)), function() V.filter = 1; V.screen = 'riddle' end } end end,
  screens = { riddle = draw },
})
