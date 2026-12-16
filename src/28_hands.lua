-- 28_hands.lua: the work itself, done by hand. Ten small puzzles without haste: an operation, a diagnosis, scales,
-- pipes and wires, a lathe, change, a ledger, an order, testimonies and a field. Each trade has its own
local V = App.V
local fl, min, max, round, clamp, abs = App.math.fl, App.math.min, App.math.max, App.math.round, App.math.clamp, App.math.abs
local L = V.L
local W, Hero, Scene, Jobs = V.World, V.Hero, V.Scene, V.Jobs
local dice = Scene.dice
local function T(v) return L(v[1], v[2]) end
local function now() return V.elapsed or 0 end
local H = { cur = nil, next = 10, last = -9, n = 0, three = 0, log = {} }
V.Hands = H

local BY = { 'lathe', 'lathe', 'lathe', 'lathe', 'lathe', 'lathe', 'lathe', 'field', 'till', 'field', 'ledger', 'dx', 'ledger', 'truth', 'truth', 'ledger', 'pipes', 'pipes', 'lathe', 'order', 'lathe', 'pipes', 'order', 'truth', 'tune', 'seek' }
local ROLE = { [96] = 'till', [98] = 'till', [99] = 'quiz', [100] = 'quiz', [106] = 'order', [112] = 'quiz', [16] = 'quiz', [80] = 'quiz', [81] = 'quiz', [84] = 'order', [87] = 'quiz', [92] = 'seek', [61] = 'seek', [62] = 'seek', [63] = 'seek', [82] = 'dx', [86] = 'tune', [90] = 'ledger', [77] = 'quiz', [14] = 'cut', [15] = 'cut', [13] = 'dx', [54] = 'scale', [55] = 'scale', [56] = 'scale', [42] = 'pipes', [64] = 'pipes', [50] = 'order', [34] = 'pipes', [53] = 'truth', [65] = 'order', [57] = 'ledger' }
function H.kind(j) return j and (ROLE[j.roleId] or BY[j.craftId or 3]) end
-- A doctor does all three
function H.pick(j)
  local k = H.kind(j)
  if k == 'cut' then return ({ 'cut', 'dx', 'cut', 'scale' })[dice(4)] elseif k == 'dx' then return dice(2) == 1 and 'dx' or 'scale' elseif k == 'scale' and j.roleId == 55 then return dice(2) == 1 and 'dx' or 'scale' end
  return k
end
local function level() local j = Jobs.current; local n = Hero.craftLevel(V.person, j and j.craftId or 3); return n < 30 and 1 or n < 60 and 2 or 3 end
local G = {}
H.G = G

-- how it ended: 0 failed .. 3 brilliant
local function finish(stars, text)
  local c, p, j = H.cur, V.person, Jobs.current
  c.stars, c.text = stars, text
  V.Odds.xp(2 + stars * 3)
  if c.gig then c.gain = V.Gigs.done(c, stars); return end
  local run = V.Runs and V.Runs.cur
  if run and run.at and run.todo then run.todo, run.stars = nil, stars end
  if #H.log < 4 and (stars == 3 and dice(2) == 1 or stars == 0 and dice(3) == 1) then H.log[#H.log + 1] = { k = c.k, s = stars, d = now() + 15 + dice(40) } end
  local s = ''
  H.n = H.n + 1; if stars == 3 then H.three = H.three + 1 end
  if j then
    local pay = stars > 0 and max(1, round(j.weeklyPay * ({ 0.04, 0.09, 0.16 })[stars])) or 0
    if pay > 0 then p.cash = p.cash + pay; s = L('Доплата ', 'Extra pay ') .. V.dollars(pay) .. '. ' end
    local up = ({ 1, 1, 2, 4 })[stars + 1]; Hero.gainCraft(p, j.craftId or 3, up); s = s .. Hero.craftName(j.craftId or 3) .. ' +' .. up .. '. '
    if stars == 0 then p.stress = min(100, (p.stress or 0) + 8); s = s .. L('Нервы +8. ', 'Stress +8. ') end
    if stars == 3 then
      p.mood = min(100, (p.mood or 60) + 8)
      if V.Politics then V.Politics.addFame(j.cid, 2) end
      s = s .. L('О вас говорят. ', 'People talk of you. ')
      if H.three % 5 == 0 then p.hasRec = true; s = s .. L('Начальник написал вам рекомендацию. ', 'The boss wrote you a reference. ') end
    end
  end
  c.gain = s
  V.log(L('Работа', 'Work'), T(G[c.k].name) .. ': ' .. ({ L('не вышло', 'a failure'), L('сойдёт', 'it will do'), L('хорошо', 'well done'), L('блестяще', 'brilliant') })[stars + 1] .. '.')
end
-- a solid shape row by row: f(row) gives its half-width
local function solid(x, y, r, f) for k = -r, r, 2 do local w = fl(f(k)); if w > 0 then V.ink(x - w, y + k, w * 2 + 1, 2) end end end
local function act(fn) return function() App.tx(function() fn(H.cur); return true end) end end
H.finish, H.act = finish, act

-- ---------------------------------------------------------------- 1. the operation
G.cut = { name = {'Операция','An operation'}, how = {'Идите вглубь слой за слоем. Открытые сосуды (чёрные) кровоточат: нажмите на сосуд, чтобы зажать. Дошли до цели, зажали всё и зашивайте.','Go down layer by layer. Open vessels (black) bleed: tap one to clamp it. Reach the goal, clamp everything and sew up.'} }
local CASE = { {'Аппендицит','Appendicitis'}, {'Осколок у ребра','A splinter by the rib'}, {'Язва','An ulcer'}, {'Камень в пузыре','A bladder stone'}, {'Грыжа','A hernia'} }
local LAYER = { {'кожа','skin'}, {'жир','fat'}, {'мышца','muscle'}, {'плёнка','membrane'}, {'цель','the goal'} }
local SPOT = { { 110, 60 }, { 190, 40 }, { 280, 52 }, { 350, 84 }, { 96, 128 }, { 352, 148 }, { 130, 186 }, { 225, 200 }, { 310, 190 } }
function G.cut.new(c, lv)
  c.case, c.kg, c.blood, c.deep, c.v, c.drip, c.step, c.lost = dice(#CASE), 45 + dice(10) * 5, 100, 0, {}, 2, 1, 0
  for k = 1, #SPOT do c.v[k] = 0 end
  c.lv = lv
end
local function bleed(c)
  local n = 0
  for k = 1, #SPOT do if c.v[k] == 1 then n = n + 1 end end
  c.blood = c.blood - n * 5 - (c.awake and 2 or 0); c.lost = c.lost + n * 5
  if c.blood <= 25 then
    c.blood = max(0, c.blood)
    if dice(10) <= 4 then if V.Politics then V.Politics.addFame(W.S(V.hero) or 1, -3) end; finish(0, L('Сердце остановилось. Вы долго сидели в коридоре рядом с пальто больного.', 'The heart stopped. For a long time you sat in the corridor beside the patient\'s coat.'))
    else finish(0, L('Пришлось закрыть рану и звать старшего. Больной выжил, вы тоже, но не сразу.', 'You had to close the wound and call the senior. The patient lived; so did you, but not at once.')) end
    return true
  end
end
local function open(c, n)
  for _ = 1, n do
    local free = {}; for k = 1, #SPOT do if c.v[k] == 0 then free[#free + 1] = k end end
    if #free > 0 then c.v[free[dice(#free)]] = 1 end
  end
end
function G.cut.draw(c, y)
  if c.step == 1 then
    y = V.wrap(T(CASE[c.case]) .. L('. Больной весит ', '. The patient weighs ') .. c.kg .. L(' кг. Наркоза нужно 1 каплю на каждые 5 кг. Мало: проснётся. Много: сердце.', ' kg. One drop of ether for every 5 kg. Too little: they wake. Too much: the heart.'), y, 444, 25) + 14
    local right = c.kg // 5
    c.opt = c.opt or (function() local o = { right, right + 2 + dice(2), right - 2 - dice(2) }; local a = dice(3); o[1], o[a] = o[a], o[1]; return o end)()
    for k, n in ipairs(c.opt) do V.btn(8, y + (k - 1) * 72, 464, 64, n .. L(' капель', ' drops'), act(function() c.step = 2; if n < right then c.awake = 1; c.msg = L('Больной шевелится и спрашивает, долго ли ещё.', 'The patient stirs and asks how much longer.') elseif n > right then c.blood = 80; c.msg = L('Пульс просел. Сёстры смотрят на вас.', 'The pulse has sunk. The nurses look at you.') else c.msg = L('Спит ровно.', 'Sleeping evenly.') end end)) end
    return
  end
  V.text(16, y, L('Силы больного', 'Patient\'s strength'), 180, 17); V.box(200, y + 2, 206, 14); V.ink(203, y + 5, 2 * c.blood, 8); V.text(414, y, c.blood, 50, 17)
  y = y + 26
  local o = V.oy
  local cy = y + 180
  local function at(a, w, h) return round(240 + math.cos(a) * w * (1 + 0.05 * math.sin(a * 3))), round(cy + math.sin(a) * h * (1 + 0.04 * math.cos(a * 5))) end
  local function ring(w, h, n) for q = 0, n - 1 do local p = {}; for k = 0, 36 do local x, z = at(k / 36 * 6.2832, w - q, h - q); p[#p + 1] = x; p[#p + 1] = z + o end; V.g:polyline(p) end end
  -- the sheet with its folds, then every opened layer with its own hatching
  V.box(8, y, 464, 360)
  for k = 0, 35 do local e = k / 36 * 6.2832; local x, z = at(e, 206, 152); local u, v = at(e + 0.05, 226 + k % 3 * 9, 168 + k % 3 * 5); if u > 12 and u < 468 and v > y + 3 and v < y + 357 then V.line(x, z, u, v) end end
  ring(204, 150, 3)
  for k = 1, c.deep do
    local w, h = 204 - k * 27, 150 - k * 20
    local n = ({ 40, 26, 48, 20, 0 })[k]
    for q = 0, n - 1 do local e = q / n * 6.2832; local x, z = at(e, w + 3, h + 3); local u, v = at(e + (k == 3 and 0.12 or 0), w + (k == 2 and 10 or 17), h + (k == 2 and 8 or 13)); V.line(x, z, u, v) end
    ring(w, h, k == c.deep and 3 or 1)
  end
  if c.deep >= 5 then solid(240, cy, 22, function(k) return (484 - k * k) ^ 0.5 * 1.7 + k % 5 end); V.cut(222, cy - 9, 16, 3); V.cut(218, cy - 5, 8, 3) end
  for k, s in ipairs(SPOT) do if c.v[k] > 0 then
    local x, z = s[1] + 10, y + 26 + fl(s[2] * 1.3)
    for q = 0, 2 do V.g:polyline({ x - 34, z - 12 + q + o, x - 20, z - 8 + q + o, x - 8, z + q + o, x + 8, z + 1 + q + o, x + 20, z + 8 + q + o, x + 34, z + 6 + q + o }) end
    if c.v[k] == 1 then
      solid(x, z, 13, function(r) return (170 - r * r) ^ 0.5 end)
      V.cut(x - 6, z - 7, 4, 4); V.ink(x - 3, z + 17, 7, 8); V.ink(x - 1, z + 14, 3, 4); V.ink(x + 9, z + 20, 4, 5)
      V.hit(x - 34, z - 28, 68, 56, act(function() c.v[k] = 2; c.msg = L('Зажим на месте.', 'The clamp is on.'); if dice(100) > 92 + c.lv * 2 then c.v[k] = 1; c.msg = L('Зажим соскочил.', 'The clamp slipped.') end; bleed(c) end), 'vessel')
    else
      for q = 0, 2 do V.line(x - 12 + q, z - 26, x + 5 + q, z + 12); V.line(x + 12 + q, z - 26, x - 5 + q, z + 12) end
      for e = -1, 1, 2 do local p = {}; for r = 0, 8 do p[#p + 1] = round(x + e * 15 + math.cos(r * 0.7854) * 7); p[#p + 1] = round(z - 32 + math.sin(r * 0.7854) * 7 + o) end; V.g:polyline(p) end
    end
  end end
  y = y + 370
  V.wrap((c.msg and c.msg .. ' ' or '') .. (c.deep < 5 and L('Дальше: ', 'Next: ') .. T(LAYER[c.deep + 1]) or L('Цель найдена и убрана', 'The goal is found and removed')) .. '.', y, 444, 22, 2)
  y = y + 50
  if c.deep < 5 then V.btn(8, y, 228, 62, L('Глубже', 'Deeper'), act(function() c.deep = c.deep + 1; c.msg = nil; open(c, c.deep == 5 and 2 or dice(2) + (c.lv == 1 and 0 or dice(3) == 1 and 1 or 0)); bleed(c) end))
  else V.btn(8, y, 228, 62, L('Зашивать', 'Sew up'), act(function()
      local left = 0; for k = 1, #SPOT do if c.v[k] == 1 then left = left + 1 end end
      if left > 0 then finish(1, L('Зашили, а внутри ещё сочится. Ночью пришлось открывать снова. Больной выкарабкался и обиделся.', 'You sewed up while it still seeped inside. It had to be opened again at night. The patient pulled through and took offence.'))
      else finish(c.blood >= 70 and 3 or c.blood >= 48 and 2 or 1, L('Последний стежок. Больной проснулся и попросил щей. Щи пока нельзя.', 'The last stitch. The patient woke and asked for soup. No soup yet.')) end
    end)) end
  V.btn(244, y, 228, 62, L('Капельница · ', 'Drip · ') .. c.drip, act(function() if c.drip > 0 then c.drip = c.drip - 1; c.blood = min(100, c.blood + 22); c.msg = L('Щёки порозовели.', 'The cheeks grew pink.'); bleed(c) end end))
end

-- ---------------------------------------------------------------- 2. the diagnosis
local EXAM = { {'Послушать грудь','Listen to the chest'}, {'Градусник','Thermometer'}, {'Прощупать живот','Feel the belly'}, {'Анализ крови','Blood test'}, {'Посмотреть горло','Look at the throat'}, {'Расспросить о еде','Ask about food'} }
local SIGN = {
  { {'чисто','clear'}, {'хрипы','rattling'}, {'шум в сердце','a murmur in the heart'} }, { {'36,6','98.6'}, {'37,5','99.5'}, {'39,4','103'} }, { {'мягкий','soft'}, {'больно справа','sore on the right'}, {'больно под ложечкой','sore in the pit'} },
  { {'в норме','normal'}, {'воспаление','inflammation'}, {'мало железа','low iron'} }, { {'обычное','as usual'}, {'красное','red'}, {'белый налёт','a white coating'} }, { {'ест как все','eats as everybody'}, {'грибы вчера','mushrooms yesterday'}, {'одни сухари','nothing but rusks'} },
}
local ILL = {
  { {'Простуда','A cold'}, 1, 2, 1, 1, 2, 1 }, { {'Воспаление лёгких','Pneumonia'}, 2, 3, 1, 2, 1, 1 }, { {'Ангина','Tonsillitis'}, 1, 3, 1, 2, 3, 1 }, { {'Аппендицит','Appendicitis'}, 1, 2, 2, 2, 1, 1 }, { {'Отравление','Poisoning'}, 1, 2, 3, 1, 1, 2 },
  { {'Малокровие','Anaemia'}, 3, 1, 1, 3, 1, 3 }, { {'Язва желудка','A stomach ulcer'}, 1, 1, 3, 3, 1, 3 }, { {'Больное сердце','A weak heart'}, 3, 1, 1, 1, 1, 1 }, { {'Переутомление','Overwork'}, 1, 1, 1, 1, 1, 1 }, { {'Бронхит','Bronchitis'}, 2, 2, 1, 2, 2, 1 },
}
H.ILL = ILL
local TALE = { {'«Доктор, слабость, и всё немило»','"Doctor, I am weak and nothing pleases me"'}, {'«Третий день сам не свой»','"The third day I am not myself"'}, {'«Жена сказала, иди, я и пошёл»','"My wife told me to come, so I came"'}, {'«Ничего не болит, но как-то везде»','"Nothing hurts, but somehow everywhere"'} }
G.dx = { name = {'Приём больного','Seeing a patient'}, how = {'Осмотров можно сделать только несколько. По находкам исключайте болезни из списка и назовите одну. Чем меньше осмотров, тем выше мастерство.','You may do only a few examinations. Use the findings to rule out illnesses and name one. The fewer, the better.'} }
function G.dx.new(c, lv)
  c.ill, c.seen, c.max, c.tale = dice(#ILL), {}, lv == 1 and 4 or 3, dice(#TALE)
  local o, used = { c.ill }, { [c.ill] = true }
  while #o < 5 do local k = dice(#ILL); if not used[k] then used[k] = true; o[#o + 1] = k end end
  table.sort(o); c.o = o
end
function G.dx.draw(c, y)
  y = V.wrap(T(TALE[c.tale]) .. L('. Осмотров осталось: ', '. Examinations left: ') .. c.max - #c.seen .. '.', y, 444, 24, 2) + 8
  for k, e in ipairs(EXAM) do
    local x, yy = 8 + (k - 1) % 2 * 236, y + fl((k - 1) / 2) * 62
    local done; for _, s in ipairs(c.seen) do if s == k then done = true end end
    V.btn(x, yy, 228, 56, '', not done and act(function() if #c.seen < c.max then c.seen[#c.seen + 1] = k else V.err = L('Пора решать.', 'Time to decide.') end end) or function() end)
    V.text(x + 6, yy + (done and 6 or 18), T(e), 216, 17, true); if done then V.bold(x + 6, yy + 29, T(SIGN[k][ILL[c.ill][k + 1]]), 216, 18, true) end
  end
  y = y + 194
  V.bold(16, y, L('Ваш диагноз', 'Your diagnosis'), 300, 19); V.btn(330, y - 8, 142, 38, L('Справочник', 'Handbook'), act(function() c.book = 1 end)); y = y + 36
  for k, i in ipairs(c.o) do
    local x, yy = 8 + (k - 1) % 2 * 236, y + fl((k - 1) / 2) * 60
    V.btn(x, yy, k == 5 and 464 or 228, 54, '', act(function()
      if i == c.ill then finish(#c.seen <= 2 and 3 or #c.seen == 3 and 2 or 1, L('Верно. Через неделю больной пришёл здоровым и принёс банку варенья.', 'Right. A week later the patient came back well with a jar of jam.'))
      else finish(0, L('Лечили не то. Это было: ', 'You treated the wrong thing. It was: ') .. V.lower(T(ILL[c.ill][1])) .. L('. Больной вернулся через три дня, серый и вежливый.', '. The patient came back in three days, grey and polite.')) end
    end))
    V.text(x + 6, yy + 16, T(ILL[i][1]), (k == 5 and 464 or 228) - 12, 19, true)
  end
end
local function book(c)
  local y = 72
  for _, i in ipairs(c.o) do
    local s = ''
    for k = 1, 6 do local n = ILL[i][k + 1]; if n > 1 then s = s .. (s ~= '' and ', ' or '') .. T(SIGN[k][n]) end end
    V.bold(16, y, T(ILL[i][1]), 448, 20)
    y = V.wrap(s == '' and L('всё остальное в норме', 'everything else is normal') or s, y + 26, 444, 21, 3) + 12
  end
  V.btn(8, 622, 464, 60, L('К больному', 'Back to the patient'), act(function() c.book = nil end))
end

-- ---------------------------------------------------------------- 3. the scales
local DRUG = { {'соды','soda'}, {'аспирина','aspirin'}, {'хинина','quinine'}, {'мяты','mint'}, {'серы','sulphur'}, {'цинка','zinc'} }
G.scale = { name = {'Лекарство по рецепту','A medicine by prescription'}, how = {'Отмерьте порошок гирями. Гирю можно поставить направо, к гирям, или налево, к порошку: тогда она вычитается. Нажмите на гирю, чтобы переложить.','Weigh the powder out. A weight may go to the right pan or to the left one beside the powder: then it is subtracted. Tap a weight to move it.'} }
function G.scale.new(c, lv)
  c.w = lv == 1 and { 1, 3, 9 } or { 1, 3, 9, 27 }
  c.need, c.drug, c.i, c.at, c.miss = {}, {}, 1, {}, 0
  for k = 1, 3 do c.need[k] = 1 + dice(lv == 1 and 12 or 39); c.drug[k] = (dice(2) + (k - 1) * 2 - 1) % #DRUG + 1 end
  for k = 1, #c.w do c.at[k] = 0 end
end
function G.scale.draw(c, y)
  local need, sum = c.need[c.i], 0
  for k, w in ipairs(c.w) do sum = sum + w * c.at[k] end
  V.bold(16, y, L('Порошок ', 'Powder ') .. c.i .. L(' из 3: ', ' of 3: ') .. T(DRUG[c.drug[c.i]]) .. ' ' .. need .. L(' г', ' g'), 448, 22)
  y = y + 40
  local tilt = clamp((sum - need) * 3, -34, 34)
  local o = V.oy
  V.ink(237, y + 14, 6, 150); V.ink(190, y + 164, 100, 6); V.ink(230, y + 6, 20, 10)
  for q = 0, 2 do V.g:line(90, y + 24 - tilt + q + o, 390, y + 24 + tilt + q + o) end
  for s = -1, 1, 2 do
    local x, py = 240 + s * 150, y + 24 + s * tilt
    V.line(x, py, x - 48, py + 78); V.line(x, py, x + 48, py + 78)
    V.g:polyline({ x - 56, py + 78 + o, x - 40, py + 92 + o, x + 40, py + 92 + o, x + 56, py + 78 + o, x - 56, py + 78 + o })
    local bx = x - 40
    if s < 0 then V.g:polyline({ x - 22, py + 77 + o, x - 8, py + 58 + o, x + 4, py + 54 + o, x + 22, py + 77 + o }); bx = x + 22 end
    for k, w in ipairs(c.w) do if c.at[k] == s then local h = 12 + k * 5; V.ink(bx, py + 77 - h, 18, h); V.cut(bx + 5, py + 80 - h, 8, 2); bx = bx + (s < 0 and -20 or 21); if s < 0 and bx > x - 22 then bx = x - 40 end end end
  end
  V.text(16, y + 178, sum == need and L('Весы замерли ровно.', 'The scales stand level.') or sum < need and L('Порошок тяжелее.', 'The powder is heavier.') or L('Гири тяжелее.', 'The weights are heavier.'), 448, 20, true)
  y = y + 212
  local n = #c.w
  for k, w in ipairs(c.w) do
    local x = 8 + (k - 1) * fl(468 / n)
    V.btn(x, y, fl(468 / n) - 6, 76, '', act(function() c.at[k] = c.at[k] == 0 and 1 or c.at[k] == 1 and -1 or 0 end))
    V.bold(x, y + 10, w .. L(' г', ' g'), fl(468 / n) - 6, 24, true); V.text(x, y + 44, c.at[k] == 0 and L('в коробке', 'in the box') or c.at[k] == 1 and L('справа', 'right') or L('слева', 'left'), fl(468 / n) - 6, 16, true)
  end
  V.btn(8, y + 92, 464, 64, L('Всыпать в ступку', 'Pour it into the mortar'), act(function()
    if sum ~= need then c.miss = c.miss + abs(sum - need) end
    c.i = c.i + 1; for k = 1, n do c.at[k] = 0 end
    if c.i > 3 then
      c.i = 3
      if c.miss == 0 then finish(3, L('Порошок вышел белый, ровный и горький ровно настолько, насколько написано.', 'The powder came out white, even and exactly as bitter as prescribed.'))
      elseif c.miss <= 2 then finish(2, L('Чуть-чуть не по рецепту. Больной выздоровел чуть-чуть позже.', 'A touch off the recipe. The patient got well a touch later.'))
      elseif c.miss <= 7 then finish(1, L('Пришлось назвать это «укрепляющим».', 'You had to call it "a tonic".'))
      else finish(0, L('Порошок вспыхнул в ступке. Бровей нет, зато больной не успел его выпить.', 'The powder flared up in the mortar. No eyebrows, but the patient had no time to drink it.')) end
    end
  end))
end

-- ---------------------------------------------------------------- 4. pipes and wires
G.pipes = { name = {'Сеть','The network'}, how = {'Поворачивайте куски касанием, пока линия не свяжет вход слева вверху с выходом справа внизу. Чем меньше поворотов, тем лучше.','Turn the pieces by tapping until the line joins the entry at the upper left with the exit at the lower right. The fewer turns, the better.'} }
local DX, DY = { 0, 1, 0, -1 }, { -1, 0, 1, 0 }
local function spin(m, n) for _ = 1, n do m = ((m << 1) & 15) | (m >> 3) end; return m end
function G.pipes.new(c, lv)
  c.w, c.h = lv == 1 and 4 or 5, lv == 3 and 5 or 4
  local w, h = c.w, c.h
  local best
  for _ = 1, 60 do -- a random walk from corner to corner
    local at, used, path = 1, { [1] = true }, { 1 }
    while at ~= w * h do
      local o = {}
      for d = 1, 4 do local x, y = (at - 1) % w + DX[d], fl((at - 1) / w) + DY[d]; if x >= 0 and x < w and y >= 0 and y < h and not used[1 + x + y * w] then o[#o + 1] = 1 + x + y * w end end
      if #o == 0 then break end
      at = o[dice(#o)]; used[at] = true; path[#path + 1] = at
    end
    if at == w * h and (not best or abs(#path - (w + h + 1)) < abs(#best - (w + h + 1))) then best = path end
  end
  best = best or (function() local q = {}; for x = 1, w do q[x] = x end; for y = 2, h do q[#q + 1] = y * w end; return q end)()
  local m = {}
  for i = 1, w * h do m[i] = ({ 5, 3, 3, 7, 5 })[dice(5)] end
  local function dir(a, b) local e = b - a; return e == 1 and 2 or e == -1 and 4 or e == w and 3 or 1 end
  for k, i in ipairs(best) do
    local a = k == 1 and 4 or dir(i, best[k - 1]); local b = k == #best and 2 or dir(i, best[k + 1])
    m[i] = (1 << (a - 1)) | (1 << (b - 1))
  end
  local need = 0
  for i = 1, w * h do local n = dice(4) - 1; local was = m[i]; m[i] = spin(was, n) end
  for _, i in ipairs(best) do for n = 0, 3 do local a = m[i]; local k = _; local p1 = k == 1 and 4 or dir(i, best[k - 1]); local p2 = k == #best and 2 or dir(i, best[k + 1]); if spin(a, n) == (1 << (p1 - 1)) | (1 << (p2 - 1)) then need = need + n; break end end end
  c.m, c.need, c.n = m, need, 0
end
function G.pipes.lit(c)
  local w, h, lit, q, k = c.w, c.h, {}, {}, 1
  if c.m[1] & 8 ~= 0 then q[1] = 1; lit[1] = true end
  while k <= #q do
    local i = q[k]; k = k + 1
    for d = 1, 4 do if c.m[i] & (1 << (d - 1)) ~= 0 then
      local x, y = (i - 1) % w + DX[d], fl((i - 1) / w) + DY[d]; local j = 1 + x + y * w
      if x >= 0 and x < w and y >= 0 and y < h and not lit[j] and c.m[j] & (1 << ((d + 1) % 4)) ~= 0 then lit[j] = true; q[#q + 1] = j end
    end end
  end
  return lit, lit[w * h] and c.m[w * h] & 2 ~= 0
end
function G.pipes.draw(c, y)
  local lit = G.pipes.lit(c)
  local s = fl(min(420 / c.w, 440 / c.h)); local x0 = fl(240 - s * c.w / 2)
  V.text(16, y, L('Поворотов: ', 'Turns: ') .. c.n .. L(' · мастер уложится в ', ' · a master needs ') .. c.need, 448, 18); y = y + 32
  V.ink(x0 - 16, y + s / 2 - 5, 16, 11); V.ink(x0 + s * c.w, y + s * (c.h - 0.5) - 5, 16, 11)
  for i = 1, c.w * c.h do
    local x, yy = x0 + (i - 1) % c.w * s, y + fl((i - 1) / c.w) * s
    V.box(x, yy, s, s)
    local cx, cy, t = x + s / 2, yy + s / 2, 7
    for d = 1, 4 do if c.m[i] & (1 << (d - 1)) ~= 0 then
      local bx, by = d == 4 and x or d == 2 and cx or cx - t, d == 1 and yy or d == 3 and cy or cy - t
      local bw, bh = d % 2 == 0 and s / 2 or t * 2, d % 2 == 1 and s / 2 or t * 2
      V.ink(bx, by, bw, bh); if not lit[i] then if d % 2 == 0 then V.cut(bx, by + 3, bw, bh - 6) else V.cut(bx + 3, by, bw - 6, bh) end end
    end end
    if lit[i] then V.ink(cx - 10, cy - 10, 20, 20) else V.ink(cx - 10, cy - 10, 20, 20); V.cut(cx - 7, cy - 7, 14, 14) end
    V.hit(x, yy, s, s, act(function()
      c.m[i] = spin(c.m[i], 1); c.n = c.n + 1
      local _, ok = G.pipes.lit(c)
      if ok then finish(c.n <= c.need + 3 and 3 or c.n <= c.need * 2 + 4 and 2 or 1, L('Пошло! Где-то в доме ахнули и сказали спасибо стене.', 'It runs! Somewhere in the house they gasped and thanked the wall.')) end
    end), 'piece')
  end
end

-- ---------------------------------------------------------------- 5. the lathe, the plane, the scissors
G.lathe = { name = {'Точная деталь','An exact part'}, how = {'Снимите лишнее до нужного размера. Грубый инструмент берёт много и неровно, тонкий мало и точно. Лишнего обратно не приставишь, а инструмент тупится.','Take off what is over, down to size. The coarse tool takes much and unevenly, the fine one little and exactly. Nothing can be put back, and tools grow blunt.'} }
local TOOL = { { {'Шпатель','Scraper'}, {'Резак','Cutter'}, {'Шкурка','Sandpaper'} }, { {'Большие ножницы','Big shears'}, {'Ножницы','Scissors'}, {'Лезвие','A blade'} }, { {'Обдирочный резец','Roughing tool'}, {'Чистовой резец','Finishing tool'}, {'Шлифовка','Grinding'} }, { {'Топор','Axe'}, {'Рубанок','Plane'}, {'Шкурка','Sandpaper'} } }
local SET = { 1, 2, 3, 4, 3, 3, 3, [19] = 3, [21] = 4 }
function G.lathe.new(c, lv) c.over, c.size, c.n, c.max, c.a = 26 + dice(22), 40 + dice(50), 0, 9 - lv, level() end
function G.lathe.draw(c, y)
  local j = Jobs.current; local t = TOOL[SET[j and j.craftId or 3] or 3]
  V.bold(16, y, L('Нужно ', 'Wanted ') .. c.size .. L(' мм, сейчас ', ' mm, now ') .. c.size + c.over, 448, 22)
  V.text(16, y + 30, L('Проходов осталось: ', 'Passes left: ') .. c.max - c.n, 448, 18); y = y + 66
  local o, w = V.oy, 40 + c.over * 1.7
  V.ink(20, y + 20, 34, 170); V.cut(26, y + 30, 8, 150); V.ink(54, y + 78, 14, 54)
  V.box(68, y + 105 - w, 300, w * 2); V.box(69, y + 106 - w, 298, w * 2 - 2)
  for k = 0, 7 do V.line(80 + k * 36, y + 105 - w, 72 + k * 36, y + 105 + w) end
  for k = 0, 18 do V.ink(68 + k * 16, y + 64, 9, 2); V.ink(68 + k * 16, y + 145, 9, 2) end
  V.g:polyline({ 368, y + 105 - fl(w) + o, 386, y + 85 - fl(w) + o, 440, y + 85 - fl(w) + o, 440, y + 105 - fl(w) + o, 368, y + 105 - fl(w) + o })
  V.text(372, y + 52, L('до', 'to'), 60, 16)
  y = y + 226
  if c.msg then V.text(16, y, c.msg, 448, 19, true) end
  y = y + 34
  local sp = ({ 3, 2, 1 })[c.a]
  local R3 = { { 9, 3 + sp }, { 4, sp - 1 > 0 and sp - 1 or 1 }, { 1, 0 } }
  for k = 1, 3 do
    local x = 8 + (k - 1) * 156
    V.btn(x, y, 152, 92, '', act(function()
      local a, b = R3[k][1], R3[k][2]; local cut = max(1, a - b + dice(b * 2 + 1) - 1)
      c.over = c.over - cut; c.n = c.n + 1; c.msg = L('Снято ', 'Taken off ') .. cut .. L(' мм', ' mm')
      if c.over < 0 then
        if c.over == -1 then finish(1, L('На миллиметр тоньше. Деталь взяли, но с лицом.', 'A millimetre too thin. They took the part, but made a face.')) else finish(0, L('Запороли. Деталь повесили на стену как пример.', 'Spoilt. The part was hung on the wall as an example.')) end
      elseif c.over == 0 then finish(3, L('Размер в размер. Мастер приложил мерку, снял очки и пожал руку станку.', 'Size for size. The foreman tried the gauge, took off his glasses and shook hands with the machine.'))
      elseif c.n >= c.max then finish(c.over <= 2 and 2 or c.over <= 6 and 1 or 0, L('Инструмент сел. Осталось лишних миллиметров: ', 'The tool is blunt. Millimetres over: ') .. c.over .. '.') end
    end))
    V.text(x + 4, y + 12, T(t[k]), 144, 16, true); V.bold(x + 4, y + 50, R3[k][2] == 0 and '1' or max(1, R3[k][1] - R3[k][2]) .. '-' .. R3[k][1] + R3[k][2], 144, 22, true)
  end
  V.btn(8, y + 106, 464, 58, L('Сдать как есть', 'Hand it in as it is'), act(function() finish(c.over <= 1 and 3 or c.over <= 3 and 2 or c.over <= 8 and 1 or 0, L('Сдали. Лишних миллиметров: ', 'Handed in. Millimetres over: ') .. c.over .. '.') end))
end

-- ---------------------------------------------------------------- 6. the change
local COIN = { 1, 5, 10, 25, 50, 100, 200 }
local BUYER = { {'Дама с собачкой','A lady with a lapdog'}, {'Мальчик с запиской','A boy with a note'}, {'Моряк','A sailor'}, {'Старик, считает вслух','An old man who counts aloud'}, {'Учительница','A schoolmistress'} }
G.till = { name = {'Очередь у кассы','The queue at the till'}, how = {'Дайте сдачу точно и по возможности меньшим числом монет. Очередь из трёх человек.','Give exact change, with as few coins as you can. Three people are waiting.'} }
local function fewest(n) local k = 0; for i = #COIN, 1, -1 do k = k + n // COIN[i]; n = n % COIN[i] end; return k end
local function money(n) return '$' .. n // 100 .. '.' .. (n % 100 < 10 and '0' or '') .. n % 100 end
function G.till.new(c, lv) c.i, c.q, c.put, c.bad, c.more = 1, {}, {}, 0, 0; for k = 1, 3 do local price = lv == 1 and dice(38) * 5 or dice(380); c.q[k] = { price, price <= 100 and (dice(2) == 1 and 100 or 200) or price <= 200 and 200 or 500, dice(#BUYER) } end end
function G.till.draw(c, y)
  local q = c.q[c.i]; local sum, n = 0, #c.put
  for _, k in ipairs(c.put) do sum = sum + COIN[k] end
  y = V.wrap(T(BUYER[q[3]]) .. '. ' .. L('Покупка ', 'The bill is ') .. money(q[1]) .. L(', дали ', ', given ') .. money(q[2]) .. '.', y, 444, 26, 2) + 10
  V.card(8, y, 464, 96); V.bold(20, y + 10, L('На прилавке: ', 'On the counter: ') .. money(sum), 440, 22)
  for k, i in ipairs(c.put) do if k <= 14 then local x = 34 + (k - 1) * 31; local z = y + 66; local o = V.oy; local r = 9 + i; local p = {}; for a = 0, 10 do p[#p + 1] = round(x + math.cos(a * 0.6283) * r); p[#p + 1] = round(z + math.sin(a * 0.6283) * r + o) end; V.g:polyline(p) end end
  y = y + 110
  for k = 1, #COIN do local x = 8 + (k - 1) % 4 * 117; V.btn(x, y + fl((k - 1) / 4) * 78, 112, 70, k < 6 and COIN[k] .. L(' ц', 'c') or '$' .. COIN[k] // 100, act(function() if #c.put < 14 then c.put[#c.put + 1] = k end end)) end
  V.btn(359, y + 78, 112, 70, L('Убрать', 'Take back'), act(function() c.put[#c.put] = nil end))
  V.btn(8, y + 166, 464, 66, L('Отдать сдачу', 'Give the change'), act(function()
    local need = q[2] - q[1]
    if sum ~= need then c.bad = c.bad + 1; c.note = L('Прошлый покупатель: ошибка, надо было ', 'Last buyer: wrong, it should be ') .. money(need) .. '.' else c.more = c.more + n - fewest(need); c.note = L('Прошлый покупатель доволен.', 'The last buyer is content.') end
    c.put = {}; c.i = c.i + 1
    if c.i > 3 then c.i = 3; finish(c.bad == 0 and (c.more <= 1 and 3 or 2) or c.bad == 1 and 1 or 0, c.bad == 0 and L('Очередь растаяла. Собачка даже поклонилась.', 'The queue melted away. Even the lapdog bowed.') or L('Считали вместе, громко, всем магазином.', 'You counted it together, aloud, with the whole shop.')) end
  end))
  if c.note then V.text(16, y + 246, c.note, 448, 17, true) end
end

-- ---------------------------------------------------------------- 7. the ledger and the copybook
G.ledger = { name = {'Найти ошибку','Find the mistake'}, how = {'В одной строке ошибка. Найдите её и нажмите. Три листа, промахнуться можно один раз.','One line is wrong. Find it and tap it. Three sheets, one miss is allowed.'} }
local function sheet(c, lv)
  c.r = {}
  local bad = dice(6)
  for k = 1, 6 do
    local op = lv == 1 and dice(2) or dice(3)
    local a, b = op == 3 and 2 + dice(lv == 3 and 17 or 8) or 10 + dice(lv == 1 and 60 or 400), op == 3 and 2 + dice(8) or 5 + dice(lv == 1 and 40 or 300)
    if op == 2 and b > a then a, b = b, a end
    local s = op == 1 and a + b or op == 2 and a - b or a * b
    if k == bad then s = s + ({ 10, -10, 1, -1, 2 })[dice(5)] * (s > 10 and 1 or 0) + (s <= 10 and 1 or 0) end
    c.r[k] = { a, op, b, s }
  end
  c.bad = bad
end
function G.ledger.new(c, lv) c.lv, c.i, c.miss = lv, 1, 0; sheet(c, lv) end
function G.ledger.draw(c, y)
  V.text(16, y, L('Лист ', 'Sheet ') .. c.i .. L(' из 3 · промахов ', ' of 3 · misses ') .. c.miss, 448, 19); y = y + 34
  V.box(8, y, 464, 420); V.line(70, y, 70, y + 420)
  for k, r in ipairs(c.r) do
    local yy = y + (k - 1) * 70
    if k > 1 then V.line(8, yy, 472, yy) end
    V.text(26, yy + 22, k, 40, 20); V.bold(90, yy + 18, r[1] .. ' ' .. ({ '+', '-', 'x' })[r[2]] .. ' ' .. r[3] .. ' = ' .. r[4], 370, 26)
    V.hit(8, yy, 464, 70, act(function()
      if k == c.bad then
        c.i = c.i + 1
        if c.i > 3 then c.i = 3; finish(c.miss == 0 and 3 or 2, L('Все ошибки найдены. Одна была такая старая, что её хотели оставить.', 'All the mistakes are found. One was so old that they wanted to keep it.')) else sheet(c, c.lv) end
      else c.miss = c.miss + 1; V.err = L('Здесь всё верно.', 'This one is right.'); if c.miss >= 2 then finish(c.i > 1 and 1 or 0, L('Вы исправили верное. Теперь ошибок две.', 'You corrected what was right. Now there are two mistakes.')) end end
    end), 'line')
  end
end

-- ---------------------------------------------------------------- 8. keep the order in mind
local MENU = { {'Борщ','Borscht'}, {'Котлета','Cutlet'}, {'Блины','Pancakes'}, {'Уха','Fish soup'}, {'Гуляш','Goulash'}, {'Каша','Porridge'}, {'Пирог','Pie'}, {'Чай','Tea'}, {'Кисель','Jelly'} }
local REEL = { {'Титры','Titles'}, {'Погоня','The chase'}, {'Поцелуй','The kiss'}, {'Дуэль','The duel'}, {'Свадьба','The wedding'}, {'Поезд','The train'}, {'Буря','The storm'}, {'Слёзы','Tears'}, {'Конец','The end'} }
G.order = { name = {'Всё по порядку','Everything in order'}, how = {'Запомните порядок, потом повторите его по памяти.','Remember the order, then repeat it by heart.'} }
function G.order.new(c, lv) c.s, c.put = {}, {}; local used = {}; while #c.s < 3 + lv do local k = dice(9); if not used[k] then used[k] = true; c.s[#c.s + 1] = k end end end
function G.order.draw(c, y)
  local j = Jobs.current; local M = not c.gig and j and j.craftId == 23 and REEL or MENU
  if not c.go then
    y = V.wrap(M == REEL and L('Плёнка порвалась. Склейте куски так:', 'The film tore. Join the pieces like this:') or L('Официант выпалил на одном дыхании:', 'The waiter said it in one breath:'), y, 444, 26) + 12
    for k, i in ipairs(c.s) do V.bold(60, y + (k - 1) * 46, k .. '. ' .. T(M[i]), 380, 26) end
    V.btn(8, 600, 464, 70, L('Запомнил<|а>', 'Got it'):gsub('<(.-)|(.-)>', V.person.sex == 2 and '%2' or '%1') .. '', act(function() c.go = 1 end)); return
  end
  V.text(16, y, L('Что было под номером ', 'What was number ') .. #c.put + 1 .. '?', 448, 21); y = y + 36
  for k = 1, #c.s do V.box(8 + (k - 1) * 77, y, 72, 40); if c.put[k] then V.text(10 + (k - 1) * 77, y + 12, T(M[c.put[k]]), 68, 14, true) end end
  y = y + 60
  for i = 1, 9 do V.btn(8 + (i - 1) % 3 * 156, y + fl((i - 1) / 3) * 92, 152, 84, T(M[i]), act(function()
    c.put[#c.put + 1] = i
    if #c.put == #c.s then
      local ok = 0; for k = 1, #c.s do if c.s[k] == c.put[k] then ok = ok + 1 end end
      local lost = #c.s - ok
      finish(lost == 0 and 3 or lost <= 2 and 1 or 0, lost == 0 and L('Слово в слово. Кто-то за третьим столом заплакал от удовольствия.', 'Word for word. Somebody at the third table wept with pleasure.') or M == REEL and L('Свадьба оказалась раньше знакомства. Зал решил, что это искусство.', 'The wedding came before they met. The hall decided it was art.') or L('Моряку принесли кисель. Он съел и попросил объяснений.', 'The sailor was brought jelly. He ate it and asked for an explanation.'))
    end
  end)) end
end

-- ---------------------------------------------------------------- 9. who is lying
local WHO = { {'Повар','The cook'}, {'Сторож','The watchman'}, {'Шофёр','The driver'}, {'Швея','The seamstress'} }
G.truth = { name = {'Показания','Testimonies'}, how = {'Виноват один. Сколько человек сказали правду, известно. Найдите виноватого.','One is guilty. It is known how many told the truth. Find the guilty one.'} }
local function truths(c, who) local n = 0; for k = 1, 4 do local s = c.s[k]; local v; if s[1] == 1 then v = who == s[2] elseif s[1] == 2 then v = who ~= s[2] else v = who == s[2] or who == s[3] end; if v then n = n + 1 end end; return n end
H.truths = truths
function G.truth.new(c, lv)
  for _ = 1, 400 do
    c.s = {}
    for k = 1, 4 do local t = dice(lv == 1 and 2 or 3); local a = dice(4); local b = a % 4 + 1; if t == 2 and dice(2) == 1 then a = k end; c.s[k] = { t, a, b } end
    c.n = dice(2) == 1 and 1 or lv == 1 and 3 or dice(3)
    local hit, who = 0, 0
    for g = 1, 4 do if truths(c, g) == c.n then hit = hit + 1; who = g end end
    if hit == 1 then c.who = who; break end
  end
  if not c.who then c.s = { { 1, 2, 3 }, { 2, 2, 3 }, { 2, 3, 4 }, { 1, 1, 2 } }; c.n = 2; c.who = 1; for g = 1, 4 do if truths(c, g) == 2 then c.who = g end end end
  c.lives = 2; c.loot = dice(4)
end
local LOOT = { {'самовар','the samovar'}, {'касса клуба','the club\'s cash box'}, {'породистый петух','a pedigree cock'}, {'печать управы','the Town Hall seal'} }
function G.truth.draw(c, y)
  y = V.wrap(L('Пропал предмет: ', 'Missing: ') .. T(LOOT[c.loot]) .. L('. Правду сказали: ', '. Told the truth: ') .. c.n .. L(' из 4.', ' of 4.'), y, 444, 26, 3) + 14
  for k = 1, 4 do
    local s = c.s[k]
    V.card(8, y, 464, 92, act(function()
      if k == c.who then finish(c.lives == 2 and 3 or 2, L('Всё сошлось. Виноватый вздохнул и спросил, где вы были раньше.', 'It all fits. The guilty one sighed and asked where you had been before.'))
      else c.lives = c.lives - 1; if c.lives == 0 then finish(0, L('Невиновный обиделся навсегда, а виноватый принёс вам цветы.', 'The innocent one took offence for ever, and the guilty one brought you flowers.')) else V.err = L('Не сходится. Остался один ответ.', 'It does not fit. One answer is left.') end end
    end))
    V.bold(20, y + 12, T(WHO[k]), 430, 20)
    local a, b = T(WHO[s[2]]), T(WHO[s[3]])
    V.text(20, y + 48, s[1] == 1 and L('«Виноват: ', '"Guilty: ') .. V.lower(a) .. L('»', '"') or s[1] == 2 and (s[2] == k and L('«Это не я»', '"It was not me"') or L('«Точно не виноват: ', '"Certainly not: ') .. V.lower(a) .. L('»', '"')) or L('«Или ', '"Either ') .. V.lower(a) .. L(', или ', ' or ') .. V.lower(b) .. L('»', '"'), 440, 19)
    y = y + 100
  end
  V.text(16, y + 4, L('Нажмите на того, кто виноват.', 'Tap the guilty one.'), 448, 18, true)
end

-- ---------------------------------------------------------------- 10. the field and the street
G.field = { name = {'Одним проходом','In one pass'}, how = {'Пройдите все клетки, ни на одну не ступив дважды. Нажимайте соседнюю клетку. Нажатие на предыдущую возвращает на шаг.','Cover every square without stepping on any twice. Tap a neighbouring square. Tapping the last one takes a step back.'} }
function G.field.new(c, lv)
  local w, h = 5, lv == 1 and 4 or 5
  local best
  for _ = 1, 80 do
    local at = dice(w * h); local used, path = { [at] = true }, { at }
    while true do
      local o, few = {}, 9
      for d = 1, 4 do
        local x, y = (at - 1) % w + DX[d], fl((at - 1) / w) + DY[d]; local j = 1 + x + y * w
        if x >= 0 and x < w and y >= 0 and y < h and not used[j] then
          local n = 0; for e = 1, 4 do local a, b = x + DX[e], y + DY[e]; if a >= 0 and a < w and b >= 0 and b < h and not used[1 + a + b * w] then n = n + 1 end end
          if n < few then few, o = n, { j } elseif n == few then o[#o + 1] = j end
        end
      end
      if #o == 0 then break end
      at = o[dice(#o)]; used[at] = true; path[#path + 1] = at
    end
    if #path >= w * h - 5 and #path <= w * h - 1 and (not best or #path < #best) then best = path elseif not best and #path == w * h then c.full = path end
  end
  best = best or c.full or { 1, 2, 3, 4, 5, 10, 9, 8, 7, 6 }; c.full = nil
  c.w, c.h, c.p, c.all, c.back = w, h, { best[1] }, #best, 0
  c.free = {}; for i = 1, w * h do c.free[i] = 0 end; for _, i in ipairs(best) do c.free[i] = 1 end
  c.best = best
end
function G.field.draw(c, y)
  local s = 84; local x0 = 30; local farm = Jobs.current and Jobs.current.craftId == 8
  V.text(16, y, L('Пройдено ', 'Covered ') .. #c.p .. L(' из ', ' of ') .. c.all .. L(' · шагов назад ', ' · steps back ') .. c.back, 448, 18); y = y + 30
  local step = {}; for k, i in ipairs(c.p) do step[i] = k end
  local o = V.oy
  for i = 1, c.w * c.h do
    local x, yy = x0 + (i - 1) % c.w * s, y + fl((i - 1) / c.w) * s
    if c.free[i] == 0 then
      if farm then V.g:polyline({ x + 14, yy + 64 + o, x + 30, yy + 34 + o, x + 48, yy + 26 + o, x + 70, yy + 64 + o, x + 14, yy + 64 + o }); V.line(x + 48, yy + 26, x + 44, yy + 62) else V.box(x + 16, yy + 22, 52, 46); V.g:polyline({ x + 10, yy + 24 + o, x + 42, yy + 6 + o, x + 74, yy + 24 + o }); V.ink(x + 36, yy + 46, 12, 22) end
    else
      V.box(x, yy, s, s)
      if step[i] then for k = 1, 6 do V.ink(x + 6, yy + k * 12 - 2, s - 12, 2) end elseif farm then for k = 0, 5 do local a, b = x + 14 + k % 3 * 24, yy + 24 + fl(k / 3) * 32; V.line(a, b, a, b + 14); V.line(a, b + 4, a - 5, b - 2); V.line(a, b + 4, a + 5, b - 2) end
      else for k = 0, 4 do V.line(x + 14 + k * 13, yy + 30 + k * 17 % 29, x + 22 + k * 13, yy + 34 + k * 17 % 29) end end
      V.hit(x, yy, s, s, act(function()
        local last = c.p[#c.p]
        if #c.p > 1 and (i == c.p[#c.p - 1] or i == last) then c.p[#c.p] = nil; c.back = c.back + 1; return end
        if step[i] then return end
        local dx, dy = abs((i - 1) % c.w - (last - 1) % c.w), abs(fl((i - 1) / c.w) - fl((last - 1) / c.w))
        if dx + dy ~= 1 then V.err = L('Только на соседнюю клетку.', 'Only to the next square.'); return end
        c.p[#c.p + 1] = i
        if #c.p == c.all then finish(c.back <= 1 and 3 or c.back <= 8 and 2 or 1, farm and L('Поле лежит ровно, как причёсанное. Грачи пришли проверить и одобрили.', 'The field lies as if combed. The rooks came to check and approved.') or L('Квартал обойдён, и ни одной собаки дважды.', 'The block is done, and no dog was met twice.')) end
      end), 'cell')
    end
  end
  local at = c.p[#c.p]; local x, yy = x0 + (at - 1) % c.w * s, y + fl((at - 1) / c.w) * s
  V.cut(x + 24, yy + 16, 36, 54); V.box(x + 24, yy + 16, 36, 54); W.drawMan(x + 42, yy + 30, V.ink, 2)
  V.btn(8, y + c.h * s + 14, 464, 54, L('Оставить так', 'Leave it at that'), act(function() finish(c.all - #c.p <= 2 and 1 or 0, L('Осталось клеток: ', 'Squares left: ') .. c.all - #c.p .. '. ' .. L('Завтра скажут, что это задумано.', 'Tomorrow they will say it was meant so.')) end))
end

-- ---------------------------------------------------------------- taking a job and the screen around it
-- ---------------------------------------------------------------- 11. a melody by ear
G.tune = { name = {'Мелодия','A melody'}, how = {'Посмотрите на ноты и запомните их высоту. Потом ноты закроются, и мелодию надо сыграть на пяти клавишах. Три фразы.','Look at the notes and remember how high they stand. Then they are hidden and you play them on five keys. Three phrases.'} }
local function phrase(n) local q, k = {}, dice(5); for i = 1, n do q[i] = k; local s = dice(3) == 1 and 2 or 1; k = k + (dice(2) == 1 and s or -s); if k < 1 then k = 1 + s elseif k > 5 then k = 5 - s end end; return q end
function G.tune.new(c, lv) c.n, c.i, c.bad, c.put, c.look = 3 + lv, 1, 0, {}, 1; c.q = phrase(c.n) end
function G.tune.draw(c, y)
  V.text(16, y, L('Фраза ', 'Phrase ') .. c.i .. L(' из 3 · ошибок ', ' of 3 · mistakes ') .. c.bad, 448, 18)
  V.card(8, y + 28, 464, 190)
  for k = 0, 4 do V.ink(22, y + 70 + k * 24, 436, 1) end
  local l = c.look and c.q or c.put
  for k, v in ipairs(l) do
    local x, ny = 20 + (k - 0.5) * 436 / #c.q, y + 70 + (5 - v) * 24
    for q = -7, 7 do local w = round((1 - (q / 8) ^ 2) ^ 0.5 * 10); V.ink(x - w + fl(-q / 3), ny + q, w * 2, 1) end
    V.ink(x + 9, ny - 42, 2, 42); if k % 3 == 0 then V.line(x + 10, ny - 42, x + 20, ny - 28); V.line(x + 10, ny - 41, x + 20, ny - 27) end
  end
  if c.look then
    V.wrap(L('Запомните, куда идёт мелодия: вверх, вниз, через ступень.', 'Remember where the tune goes: up, down, over a step.'), y + 236, 444, 27)
    V.btn(8, y + 330, 464, 74, L('Запомнил, играю', 'I have it, I play'), act(function() c.look = nil end)); return
  end
  V.text(16, y + 228, c.note or L('Играйте: слева низкие ноты, справа высокие.', 'Play: low notes on the left, high on the right.'), 448, 18)
  for k = 1, 5 do local x = 8 + (k - 1) * 93
    V.box(x, y + 260, 90, 190); V.box(x + 1, y + 261, 88, 188); if k > 1 then V.ink(x - 24, y + 260, 45, 104) end
    V.hit(x, y + 260, 90, 190, act(function()
      local n = #c.put + 1
      if c.q[n] == k then c.put[n] = k; c.note = nil else c.bad = c.bad + 1; c.note = L('Фальшь! Нужна нота ', 'Off key! The note should be ') .. (c.q[n] > k and L('выше.', 'higher.') or L('ниже.', 'lower.')) end
      if #c.put == #c.q then
        if c.i == 3 then finish(c.bad == 0 and 3 or c.bad <= 2 and 2 or c.bad <= 5 and 1 or 0, c.bad <= 2 and L('Последняя нота ещё висит под потолком, а в дверях уже стоят слушатели.', 'The last note still hangs under the ceiling and listeners stand in the doorway.') or L('Мелодия узнала себя не сразу. Но узнала.', 'The melody did not know itself at once. But it did.'))
        else c.i, c.put, c.look, c.q = c.i + 1, {}, 1, phrase(c.n) end
      end
    end), L('клавиша ', 'key ') .. k)
  end
end

-- ---------------------------------------------------------------- 12. questions about this very world
G.quiz = { name = {'Любопытные люди','Curious people'}, how = {'Вас спрашивают о городах и вещах этого мира. Ответы есть на карте. Три вопроса.','You are asked about the towns and things of this world. The map knows the answers. Three questions.'} }
local function ask()
  local l, t, o = {}, W.Cities(), {}
  for k, c in ipairs(t) do if not c.ghost then l[#l + 1] = k end end
  local function pickTown(ok) for _ = 1, 60 do local k = l[dice(#l)]; local used; for _, x in ipairs(o) do if x == k then used = true end end; if not used and (not ok or ok(t[k])) then return k end end end
  local kind = dice(4)
  if kind == 1 then
    for k = 1, 3 do o[k] = pickTown() end
    if #o == 3 then local b = 1; for k = 2, 3 do if t[o[k]].pop > t[o[b]].pop then b = k end end; return { L('Какой из этих городов больше?', 'Which of these towns is the largest?'), W.title(t[o[1]]), W.title(t[o[2]]), W.title(t[o[3]]), r = b } end
  elseif kind == 2 then
    local n = W.country(V.hero); local all = W.Countries(); n = dice(2) == 1 and n or all[dice(V.nations)]
    o[1] = n.cap; o[2], o[3] = pickTown(), pickTown()
    if o[2] and o[3] then local s = dice(3); local names = { W.title(t[o[2]]), W.title(t[o[3]]) }; table.insert(names, s, W.title(t[o[1]])); return { L('Столица страны ', 'What is the capital of ') .. W.title(n) .. '?', names[1], names[2], names[3], r = s } end
  elseif kind == 3 then
    local a = pickTown(function(c) return c.now > 0 and c.items[1] end)
    if a then local g = t[a].items[1]; o[1] = a; o[2] = pickTown(function(c) for _, x in ipairs(c.items) do if x == g then return false end end return true end); o[3] = pickTown(function(c) for _, x in ipairs(c.items) do if x == g then return false end end return true end)
      if o[2] and o[3] then local s = dice(3); local names = { W.title(t[o[2]]), W.title(t[o[3]]) }; table.insert(names, s, W.title(t[a])); return { L('Где делают: ', 'Where do they make: ') .. V.lower(W.goods(g)) .. '?', names[1], names[2], names[3], r = s } end end
  end
  local x, y = W.xy(V.hero); local function far(k) local a, b = W.xy(W.cityHex(k)); return (a - x) ^ 2 + (b - y) ^ 2 end
  o = {}; for k = 1, 3 do o[k] = pickTown(function(c) return c.cells[1] ~= V.hero end) end
  if #o < 3 then return { L('Сколько дней в високосном году?', 'How many days are in a leap year?'), '365', '366', '367', r = 2 } end
  local b = 1; for k = 2, 3 do if far(o[k]) < far(o[b]) then b = k end end
  return { L('Какой город ближе всего отсюда?', 'Which town is nearest to this place?'), W.title(t[o[1]]), W.title(t[o[2]]), W.title(t[o[3]]), r = b }
end
function G.quiz.new(c) c.i, c.ok, c.q = 1, 0, ask() end
function G.quiz.draw(c, y)
  local WHO2 = { {'Дама с путеводителем','A lady with a guidebook'}, {'Мальчик, который всё записывает','A boy who writes everything down'}, {'Старик с тростью, он знает ответ','An old man with a stick, he knows the answer'} }
  y = V.wrap(T(WHO2[c.i]) .. ':', y, 444, 26) + 4
  y = V.wrap('«' .. c.q[1] .. '»', y, 444, 30) + 14
  for k = 1, 3 do V.btn(8, y + (k - 1) * 78, 464, 68, c.q[k + 1], act(function()
    if k == c.q.r then c.ok = c.ok + 1; c.note = L('Верно.', 'Right.') else c.note = L('Нет: ', 'No: ') .. c.q[c.q.r + 1] .. '.' end
    c.i = c.i + 1
    if c.i > 3 then c.i = 3; finish(c.ok, c.ok == 3 and L('Вас попросили повторить всё помедленнее: записывают.', 'They asked you to say it all again, slower: they are taking notes.') or c.ok > 0 and L('Старик с тростью поправил, но кивнул.', 'The old man corrected you, but nodded.') or L('Экскурсию закончил старик с тростью.', 'The old man with the stick finished the tour.')) else c.q = ask() end
  end)) end
  V.text(16, y + 246, (c.note or '') .. L(' Верных: ', ' Right: ') .. c.ok, 448, 19)
end

-- ---------------------------------------------------------------- 13. the search: every try says how far it is
G.seek = { name = {'Поиск','The search'}, how = {'Где-то на участке лежит то, за чем вас послали. Каждая проба показывает, сколько шагов до цели: вверх, вниз и вбок, не наискосок.','What you were sent for lies somewhere on the plot. Every try shows how many steps it is to the goal: up, down and sideways, never across.'} }
function G.seek.new(c, lv) c.w = 5 + (lv > 1 and 1 or 0); c.x, c.y, c.t, c.left, c.n = dice(c.w), dice(c.w), {}, 6 - fl(lv / 3), 0 end
function G.seek.draw(c, y)
  local s = fl(440 / c.w); local x0 = 240 - fl(s * c.w / 2)
  V.text(16, y, L('Проб осталось: ', 'Tries left: ') .. c.left, 448, 20)
  for b = 1, c.w do for a = 1, c.w do
    local x, yy = x0 + (a - 1) * s, y + 30 + (b - 1) * s; local k = a * 10 + b; local v = c.t[k]
    V.box(x + 2, yy + 2, s - 4, s - 4)
    if v then V.bold(x, yy + fl(s / 2) - 14, tostring(v), s, 26, true)
    else local r = (a * 7 + b * 13) % 4; V.line(x + 14 + r * 4, yy + s - 18, x + 18 + r * 4, yy + s - 28); V.line(x + 22 + r * 4, yy + s - 18, x + 20 + r * 4, yy + s - 26); if r == 1 then V.line(x + s - 26, yy + 18, x + s - 14, yy + 18) end end
    if not v then V.hit(x, yy, s, s, act(function()
      local d = abs(a - c.x) + abs(b - c.y); c.t[k] = d; c.n = c.n + 1; c.left = c.left - 1
      if d == 0 then finish(c.n <= 3 and 3 or c.left >= 1 and 2 or 1, L('Вот оно. Лежало и молчало, как всегда.', 'Here it is. It lay and kept silent, as always.')) elseif c.left <= 0 then finish(0, L('Вечер. Искать надо было там, где вы обедали.', 'Evening. It was where you had your lunch.')) end
    end), a .. ':' .. b) end
  end end
end

-- ---------------------------------------------------------------- the desk
-- the same puzzles for odd jobs and dark deeds: g = { id, lv, back, ... }; the result goes to Gigs
function H.gig(k, g)
  if H.cur and not H.cur.stars then V.err = L('Сначала закончите начатое.', 'First finish what you began.'); V.screen = 'hands'; return false end
  local c = { k = k, gig = g, day = now() }
  H.cur = c; G[k].new(c, g.lv or 1); V.screen = 'hands'
  return true
end
function H.start(k)
  local j = Jobs.current
  k = k or H.pick(j)
  if not k or H.cur and not H.cur.stars then return false end
  local c = { k = k }
  H.cur = c; G[k].new(c, level()); H.last = now(); H.next = now() + 14 + dice(14)
  V.screen = 'hands'
  return true
end
function H.ready() local j = Jobs.current; return j and H.kind(j) and W.S(V.hero) == j.cid and now() - H.last >= 7 end
function H.take()
  if H.cur and not H.cur.stars then V.screen = 'hands'; return true end
  if not H.ready() then V.err = L('Трудное дело дают раз в неделю. Следующее через дней: ', 'A hard task is given once a week. The next one in days: ') .. max(1, 7 - (now() - H.last)) .. '.'; return false end
  if V.person.energy < 20 then V.err = L('Руки не слушаются: нужно 20 бодрости.', 'Your hands do not obey: you need 20 energy.'); return false end
  return App.tx(function() V.person.energy = V.person.energy - 8; return H.start() end)
end
local function draw()
  local c = H.cur
  if not c then V.screen = W.S(V.hero) and 'place' or 'map'; return end
  local g = G[c.k]
  V.header(T(g.name), c.gig and V.Gigs.title(c) or Jobs.current and Jobs.current.posTitle or nil)
  if c.stars then
    local o = V.oy
    for k = 1, 3 do
      local x, y, p = 150 + (k - 1) * 90, 130, {}
      for a = 0, 10 do local r = a % 2 == 0 and 34 or 14; p[#p + 1] = round(x + math.sin(a * 0.62832) * r); p[#p + 1] = round(y - math.cos(a * 0.62832) * r + o) end
      V.g:polyline(p); if k <= c.stars then
        for q = -33, 29, 2 do -- rows of the star between its crossings
          local xs = {}
          for e = 1, #p - 2, 2 do local a1, b1, a2, b2 = p[e], p[e + 1] - o - y, p[e + 2], p[e + 3] - o - y; if (b1 <= q) ~= (b2 <= q) then xs[#xs + 1] = a1 + (a2 - a1) * (q - b1) / (b2 - b1) end end
          table.sort(xs); for e = 1, #xs - 1, 2 do V.ink(xs[e], y + q - 1, xs[e + 1] - xs[e], 2) end
        end
      end
    end
    local y = V.wrap(c.text, 196, 444, 28, 6) + 12
    V.wrap(c.gain, y, 444, 24, 4)
    V.btn(8, 560, 464, 70, L('Дальше', 'Go on'), function() local gig = c.gig; H.cur = nil; if gig then V.Gigs.leave(gig) elseif V.Runs and V.Runs.cur and V.Runs.cur.at then V.screen = 'run' elseif H.back == 'week' then H.back = nil; Scene.close() else V.screen = 'jobs' end end)
    return
  end
  if not c.seenHow then
    V.wrap(T(g.how), 96, 444, 28)
    V.btn(8, 540, 464, 70, L('Начать', 'Begin'), act(function() c.seenHow = 1 end))
    if c.gig and not c.gig.dark then V.btn(8, 618, 464, 56, L('Сделать как все, без игры', 'Do it like everybody, no game'), act(function() finish(1, L('Сделали без блеска, но сделали. Спина подтверждает.', 'Done without shine, but done. Your back confirms it.')) end)) end
    return
  end
  if c.book then return book(c) end
  g.draw(c, 72)
end
H.drawing = draw

Scene.add({ hand_call = { t = {'Трудное дело','A hard task'}, x = {'{n}','{n}'},
  o = { { {'Взяться самому','Do it yourself'}, function(_, a) H.start(a.k); H.back = 'week'; return L('Вы засучили рукава.', 'You rolled up your sleeves.') end, {'',''} },
    { {'Уступить другому','Leave it to another'}, { stress = -3 }, {'Другой справился. Теперь рассказывает об этом за обедом, каждый раз с новыми подробностями.','Somebody else managed. Now he tells it at lunch, each time with new details.'} } } } })
local CALL = { tune = {'Через час играть, а ноты доставили только что. Мокрые.','You play in an hour and the notes have just come. Wet.'}, quiz = {'Группа приезжих смотрит на вас и поднимает руки.','A party of visitors looks at you and raises its hands.'}, seek = {'Участок большой, день короткий. Искать надо с умом.','The plot is large and the day is short. Search with wit.'},
  cut = {'Привезли больного. Хирург один, и это вы.','A patient was brought in. There is one surgeon, and it is you.'}, dx = {'Больной сидит в коридоре второй час, и никто не понимает, что с ним.','A patient has sat in the corridor for two hours and nobody can tell what is wrong.'}, scale = {'Рецепт сложный, аптекарь в отпуске, больной ждёт.','The prescription is tricky, the chemist is on leave, the patient waits.'},
  pipes = {'Где-то разрыв, полдома без света и воды. Схема есть, но на ней стоял чайник.','There is a break somewhere, half the house is cut off. There is a plan, but a kettle stood on it.'}, lathe = {'Нужна одна деталь, но точная. Заготовка тоже одна.','One part is needed, but an exact one. There is also one blank.'}, till = {'Кассир заболел, а очередь нет.','The cashier is ill, the queue is not.'},
  ledger = {'На столе три листа, и в каждом что-то не так. Отдать надо до вечера.','Three sheets on the desk, and something is wrong in each. They are due by evening.'}, order = {'Час пик, все говорят сразу, записать некогда.','Rush hour, everybody talks at once, no time to write.'}, truth = {'Четверо говорят разное, и все смотрят честными глазами.','Four people say four things, and all have honest eyes.'}, field = {'Надо обойти всё до темноты и не делать лишних шагов.','Everything must be covered before dark without a wasted step.'} }
-- What was done comes back: thanks or a complaint, weeks later
local THANKS = { tune = {'Под вашим окном насвистывают ту мелодию. Почти верно.','That melody is whistled under your window. Almost right.'}, quiz = {'Из чужого города пришла открытка: «Проверили. Всё, как вы сказали».','A postcard came from another town: "We checked. All as you said."'}, seek = {'Вашу находку поставили под стекло. Ваша фамилия там мельче, чем инвентарный номер.','Your find stands under glass. Your name is smaller than the inventory number.'},
  cut = {'Человек с тростью стоит под окном. Вы его зашивали. Он принёс рыбу и шрам, показать.','A man with a stick stands under the window. You sewed him up. He brought a fish and the scar, to show.'}, dx = {'Бывший больной узнал вас на улице и при всех задышал глубоко и чисто.','A former patient met you in the street and breathed deep and clear for all to see.'}, scale = {'Старушка, которой помог ваш порошок, теперь лечит им соседку, кота и ревматизм.','The old lady your powder helped now treats her neighbour, the cat and rheumatism with it.'},
  pipes = {'Жильцы дома, где вы починили сеть, назвали вашим именем кран. Он не капает.','The tenants of the house you repaired named a tap after you. It does not drip.'}, lathe = {'Вашу вещь привезли обратно. Не сломалась: просят вторую такую же, для сына.','Your piece was brought back. Not broken: they want another just like it, for the son.'}, till = {'Дама с собачкой нашла вас, чтобы сказать: сошлось до цента, и она пересчитала дважды.','The lady with the lapdog found you to say it was right to the cent, and she counted twice.'},
  ledger = {'Ревизия искала ошибку три дня и не нашла. Ревизор обиделся и пожал вам руку.','The audit looked for a mistake for three days and found none. The auditor was hurt and shook your hand.'}, order = {'Гости до сих пор пересказывают тот вечер. С каждым разом вы в нём выше ростом.','The guests still retell that evening. Each time you grow taller in it.'}, truth = {'Тот, кого вы оправдали, прислал открытку. «Гуляю. Спасибо».','The one you cleared sent a postcard. "Out walking. Thank you."'}, field = {'На вашу работу приехали смотреть из соседнего района. Стояли молча, потом попросили вас показать ещё раз.','People came from the next district to see your work. They stood in silence, then asked to see it again.'} }
Scene.add({ hand_thanks = { t = {'Вас вспомнили','You are remembered'}, x = {'{n}','{n}'}, o = {
    { {'Посидеть вместе','Sit together'}, { mood = 12, stress = -10, fame = 2 }, {'Чай остыл дважды.','The tea went cold twice.'} },
    { {'Попросить замолвить слово начальству','Ask to put in a good word'}, { trust = 4, rec = 1 }, {'Слово замолвили. Длинное, на двух листах.','They put in a word. A long one, on two sheets.'} } } },
  hand_claim = { t = {'Жалоба','A complaint'}, x = {'Начальник кладёт на стол письмо. В нём про вашу работу, с подробностями и кляксой.','The boss lays a letter on the desk. It is about your work, with details and a blot.'}, o = {
    { {'Переделать за свой счёт','Redo it at your own cost'}, { cash = -8, energy = -15, trust = 3, skl = 2 }, {'Переделали. Вторую жалобу тот же человек написал на погоду.','You redid it. The same person wrote the next complaint about the weather.'} },
    { {'Объяснить, что так бывает','Explain that such things happen'}, { stress = 8, fine = 10 }, {'Начальник согласился, что бывает, и удержал за это.','The boss agreed that it happens and docked you for it.'} } } } })
local function week(p)
  for k = #H.log, 1, -1 do local e = H.log[k]
    if now() >= e.d and p.alive and not V.noEvents and not Scene.q[1] and (e.s == 3 or Jobs.current) then table.remove(H.log, k); Scene.push(e.s == 3 and 'hand_thanks' or 'hand_claim', { n = T(THANKS[e.k]) }); break end
  end
  local j = Jobs.current
  if not (H.cur and H.cur.gig) and (not j or H.cur and now() - H.last > 13) then H.cur = nil end -- a task left for two weeks is done by others
  if not p.alive or V.noEvents or not j or now() < H.next or Scene.q[1] or not H.ready() or (j.weeksWorked or 0) < 1 or (p.illness or 0) > 1 or V.Trip and V.Trip.away() or H.cur then return end
  local k = H.pick(j)
  if k and Scene.push('hand_call', { k = k, n = T(CALL[k]) }) then H.next = now() + 28 + dice(21) end
end
App.reg('hands', {
  reset = function() H.cur, H.next, H.last, H.n, H.three, H.back, H.log = nil, 10, -9, 0, 0, nil, {} end, week_end = week,
  extra = function() return { c = H.cur, n = H.next, l = H.last, k = H.n, t = H.three, g = H.log } end,
  setExtra = function(x) H.cur, H.next, H.last, H.n, H.three, H.log = x.c, x.n or now() + 5, x.l or -9, x.k or 0, x.t or 0, x.g or {} end,
  deal_cards = function(cards) if H.cur and not H.cur.stars then cards[#cards + 1] = { L('Закончить: ', 'Finish: ') .. T(G[H.cur.k].name), V.go('hands') } elseif H.ready() then cards[#cards + 1] = { L('Взять трудное дело на работе', 'Take a hard task at work'), H.take } end end,
  screens = { hands = draw },
})
