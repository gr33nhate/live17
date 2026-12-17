-- 15_scenes.lua: pages with a decision (used by family, home and villagers), holidays, seasonal work, villagers with a story
local V = App.V
local fl, min, max, round, clamp = App.math.fl, App.math.min, App.math.max, App.math.round, App.math.clamp
local L = V.L
local W, Know, Hero = V.World, V.Know, V.Hero

local Scene = { q = {}, defs = {}, ext = {}, rng = 1, done = {}, vil = {}, vnext = 20, workDay = -1 }
V.Scene = Scene

-- A stream of its own: new pages must not shift the luck of jobs, health and crime
function Scene.dice(n)
  Scene.rng = (Scene.rng * 16807 + 13) % 100019
  return 1 + fl(Scene.rng / 7) % n
end
local dice = Scene.dice
local function T(v) return v and L(v[1], v[2]) or '' end

-- Russian forms of a first name: "у Глеба", "обнять Клару". Surnames are left out of these forms
local ODD = { ['Лев'] = 'Льва', ['Пётр'] = 'Петра', ['Павел'] = 'Павла', ['Отец'] = 'Отца' }
function Scene.cases(name, fem)
  local n = name:match('^%S+') or name
  if not V.ru or ODD[n] then return ODD[n] or n, ODD[n] or n end
  local s = n:match('^(.*)а$')
  if s then
    local hard = not (s:match('г$') or s:match('к$') or s:match('х$') or s:match('ж$') or s:match('ш$') or s:match('ч$') or s:match('щ$'))
    return s .. (hard and 'ы' or 'и'), s .. 'у'
  end
  s = n:match('^(.*)я$')
  if s then return s .. 'и', s .. 'ю' end
  if fem then return n, n end
  s = n:match('^(.*)й$') or n:match('^(.*)ь$')
  if s then return s .. 'я', s .. 'я' end
  return n .. 'а', n .. 'а'
end

-- {n} name, {g} {v} its genitive and accusative, {c} town, {m} number, {он|она} by the person on the page, <он|она> by the hero
function Scene.say(v, a)
  a = a or {}
  local t = W.Cities()[a.c or W.S(V.hero) or 0]
  local gen, acc = Scene.cases(tostring(a.n or ''), a.f)
  local function raw(x) x = tostring(x or ''):gsub('%%', '%%%%'); return x end -- "+12%" in a sum is text, not a pattern
  local s = T(v):gsub('{n}', raw(a.n)):gsub('{g}', raw(gen)):gsub('{v}', raw(acc)):gsub('{c}', t and raw(W.title(t)) or '?'):gsub('{m}', raw(a.m)):gsub('{s}', raw(a.s2)):gsub('{%$(%d+)}', function(n) return V.dollars(V.Politics.big(a.c or W.S(V.hero) or 1, tonumber(n))) end) -- {$60}: a sum on the scale of the town
  for _, k in ipairs({ 'Отец', 'Мама', 'Отца', 'Маму', 'Мамы' }) do s = s:gsub('([%a\128-\255,] )' .. k .. '%f[^%w\128-\255]', function(b) return b .. V.lower(k) end) end
  s = s:gsub('{([^{}|]*)|([^{}|]*)}', a.f and '%2' or '%1')
  return (s:gsub('<([^<>|]*)|([^<>|]*)>', V.person and V.person.sex == 2 and '%2' or '%1'))
end

-- Pages take a fifth of the memory and are read one at a time. In the build for the reader they lie on shelves, in code files of
-- their own (see shelves() in build.py): Scene.later says where a page is, and it is taken from there when somebody asks for it
local where, hold, marks, book, bookId, into = {}, {}, {}, nil, nil, nil
function Scene.add(defs) local to = into or Scene.defs; for k, d in pairs(defs) do to[k] = d end end
function Scene.later(keys, id, ups) hold[id] = ups; for k, m in keys:gmatch('([^%s:]+)(%S*)') do where[k] = id; if m ~= '' then marks[k] = m end end end
-- The plain marks of a page (must, jail, year...) without opening its shelf: who only chooses a page needs no more
function Scene.mark(k)
  local m = where[k] and (marks[k] or '')
  if not m or m == ':?' then return Scene.defs[k] end
  local t = {}
  for n, v in m:gmatch(':(%w+)=?([%d%-]*)') do t[n] = v == '' or tonumber(v) end
  return t
end
-- The open shelf knows the state of its modules as it was: after a new life or a loaded one it is taken anew
function Scene.shut() book, bookId = nil, nil end
setmetatable(Scene.defs, { __index = function(_, k)
  local id = where[k]
  if not id or not App.shelf then return end
  if bookId ~= id then
    book, bookId = nil, nil
    if V.tidy then V.tidy(true) end
    local ok, shelf = App.shelf(fl(id / 100))
    App.reads = (App.reads or 0) + 1
    if not ok or type(shelf) ~= 'table' then V.lost = tostring(shelf); return end
    local old = into
    into = {}
    local fine, e = pcall(shelf[id % 100], hold[id]())
    if fine then book, bookId = into, id else V.lost = tostring(e) end
    into = old
    if not fine then return end
  end
  return book[k]
end })
function Scene.names() local l = {}; for k in pairs(Scene.defs) do l[#l + 1] = k end; for k in pairs(where) do l[#l + 1] = k end; table.sort(l); return l end
function Scene.push(k, a)
  local d = Scene.mark(k)
  if not d or (V.noEvents and not d.must) then return false end -- births and losses happen even with events switched off
  if V.jailed and V.jailed() and not d.jail and not d.must then return false end -- fairs do not come to a cell
  for _, e in ipairs(Scene.q) do if e.k == k then return false end end
  Scene.q[#Scene.q + 1] = { k = k, a = a or {} }
  V.dirty = true
  return true
end

-- Effects: the table of the diary incidents plus keys registered by other modules (love, bond, tr, upkeep...)
function Scene.fx(p, fx, a)
  local out = V.Press and V.Press.fx(p, fx, W.S(V.hero)) or ''
  for k, fn in pairs(Scene.ext) do
    if fx[k] then local s = fn(p, fx[k], a); if s then out = out .. ' ' .. s end end
  end
  return out
end
-- Trust of the person on the page
Scene.ext.tr = function(_, v, a)
  for _, c in ipairs(Know.contacts) do
    if c.name == a.n then
      c.trust = clamp((c.trust or 14) + v, 0, 100)
      return c.name .. L(': доверие ', ': trust ') .. (v > 0 and '+' or '') .. v .. '.'
    end
  end
end
Scene.ext.fame = function(_, v) local c = W.S(V.hero); if c and V.Politics then V.Politics.addFame(c, v); return L('Известность ','Fame ') .. (v > 0 and '+' or '') .. v .. '.' end end
Scene.ext.rec = function(p) p.hasRec = true; return L('Есть рекомендация.','You have a recommendation.') end

function Scene.options(e)
  local d = Scene.defs[e.k]
  return type(d.o) == 'function' and d.o(V.person, e.a) or d.o
end

function Scene.choose(i)
  local e, p = Scene.q[1], V.person
  if not e or e.r then return false end
  local o = Scene.options(e)[i]
  if not o then return false end
  local fx = o[2]
  if type(fx) == 'table' and (fx.cash or 0) < 0 and p.cash < -fx.cash then
    V.err = L('Не хватает денег: нужно ', 'Not enough money: ') .. V.dollars(-fx.cash); return false
  end
  return App.tx(function()
    local tail = ''
    if type(fx) == 'function' then
      local r = fx(p, e.a)
      if r == false then return false end
      tail = type(r) == 'string' and r or ''
    elseif fx then tail = Scene.fx(p, fx, e.a) end
    local d = Scene.defs[e.k]
    local said = o[3] and Scene.say(o[3], e.a) or ''
    if V.Odds then V.Odds.xp(1) end
    e.r = said .. (said ~= '' and tail ~= '' and '\n' or '') .. tail
    if e.r == '' then e.r = L('Так и сделали.', 'So it was done.') end
    if not d.quiet then V.log(Scene.say(d.t, e.a), Scene.say(o[1], e.a) .. (said ~= '' and '. ' .. said or '.')) end
    return true
  end)
end

function Scene.close()
  App.tx(function() table.remove(Scene.q, 1) end)
  if Scene.q[1] then V.screen = 'scene'; return end
  local r = V.Week and V.Week.lastReport
  V.screen = r and not r.seen and 'week_report' or (W.S(V.hero) and 'place' or 'map')
  local fn = Scene.after; Scene.after = nil; if fn then fn() end
end

local function drawScene()
  local e = Scene.q[1]
  if not e or not Scene.defs[e.k] then Scene.q = {}; V.screen = W.S(V.hero) and 'place' or 'map'; return end
  local d = Scene.defs[e.k]
  V.header(Scene.say(d.t, e.a))
  -- whoever the page is about looks at you
  local who = e.a.n and e.a.n ~= '' and not d.thing and type(e.a.n) == 'string' and e.a.f ~= nil
  local kid = who and e.a.k and V.Family and V.Family.kids[e.a.k]
  local function face(mood)
    V.card(8, 68, 116, 124)
    if type(kid) == 'table' and kid.n == e.a.n then V.Face.draw(13, 74, 1.06, V.Face.kid(kid), V.Family.kidAge(kid), mood) else V.Face.who(13, 74, 1.06, { name = e.a.n, cid = e.a.c, fem = e.a.f and true or false }, mood) end
  end
  if e.r then
    local y = who and max(204, V.wrapAt(e.r, 136, 76, 332, 27)) + 24 or V.wrap(e.r, 100, 444, 30) + 24
    if who then face(1) end
    V.btn(8, max(y, 300), 464, 70, L('Дальше','Go on'), Scene.close)
    if V.Habit then V.Habit.button(e, max(y, 300) + 84) end
    return
  end
  local y = who and max(200, V.wrapAt(Scene.say(d.x, e.a), 136, 76, 332, 27)) or V.wrap(Scene.say(d.x, e.a), 92, 444, 29)
  if who then face() end
  if d.more then local m = d.more[(V.year + #e.k) % #d.more + 1]; y = V.wrap(Scene.say(m, e.a), y + 8, 444, 27) end
  y = y + 20
  for i, o in ipairs(Scene.options(e)) do
    V.btn(8, y, 464, 66, Scene.say(o[1], e.a), function() Scene.choose(i) end)
    y = y + 75
  end
end

-- ============================================================================
-- HOLIDAYS: month, day, page. The page opens on the morning of the day, in any town
-- ============================================================================
local HOLIDAYS = { {1, 1, 'newyear', {'Новый год','New Year'}}, {3, 1, 'thaw', {'Проводы зимы','Farewell to winter'}}, {5, 1, 'labour', {'День труда','Labour Day'}},
  {6, 24, 'fires', {'Ночь костров','Night of bonfires'}}, {9, 28, 'fair', {'Ярмарка урожая','Harvest fair'}}, {11, 8, 'memory', {'День памяти','Remembrance Day'}} }
Scene.add({
  newyear = { t = {'Новый год', 'New Year'}, x = {'Город {c} не спал до рассвета. На площади ёлка в бумажных цепях, из каждого окна пахнет пирогом.', '{c} stayed up until dawn. There is a tree with paper chains in the square, and every window smells of pie.'},
    more = { {'Часы на ратуше пробили тринадцать раз. Никто не возразил.', 'The town hall clock struck thirteen. Nobody objected.'}, {'Снег лёг ровно к полуночи, будто его заказали.', 'The snow came exactly at midnight, as if ordered.'}, {'Дети загадали каникулы до весны. Взрослые тоже.', 'The children wished for a holiday until spring. So did the adults.'} },
    o = { { {'Накрыть стол и позвать соседей · $6', 'Set a table for the neighbours · $6'}, { cash = -6, satiety = 25, mood = 14, stress = -12, trust = 6 }, {'Стульев не хватило, сидели на ящиках. Разошлись к обеду.', 'There were not enough chairs, so people sat on crates. They left by noon.'} },
      { {'Встретить тихо и подвести итоги', 'Keep it quiet and look back'}, { stress = -14, mood = 5 }, {'Вы записали три вещи, которые удались. Вышло четыре.', 'You wrote down three things that went well. There were four.'} },
      { {'Наняться разносить подарки', 'Deliver presents for pay'}, { cash = 7, energy = -18, mood = 4 }, {'Двадцать шесть дверей, двадцать шесть рюмок компота.', 'Twenty-six doors and twenty-six glasses of fruit punch.'} } } },
  thaw = { t = {'Проводы зимы', 'Farewell to winter'}, x = {'На пустыре жгут соломенную зиму. Блины горячие, снег мокрый, двое уже спорят, кто сильнее.', 'A straw winter is burning on the common. The pancakes are hot, the snow is wet and two men already argue who is stronger.'},
    more = { {'Чучело вышло похожим на мэра. Говорят, случайно.', 'The straw figure looks like the mayor. By chance, they say.'}, {'Лёд на реке треснул с пушечным звуком, и все закричали «ура».', 'The river ice cracked like a cannon and everyone cheered.'} },
    o = { { {'Влезть на столб за сапогами', 'Climb the pole for the boots'}, function(p, a)
          local ok = dice(10) <= (p.stats[1] + p.stats[5] + 1) / 2
          return Scene.fx(p, ok and { cash = 9, mood = 12, energy = -14, fame = 3 } or { health = -4, mood = 4, energy = -14 }, a) .. (ok and L(' Сапоги ваши! Они велики, и вы их тут же продали.', ' The boots are yours! Too big, so you sold them at once.') or L(' До сапог не хватило ладони. Зато все видели.', ' You were a hand short of the boots. At least everyone saw.')) end },
      { {'Есть блины, пока дают', 'Eat pancakes while they last'}, { satiety = 40, mood = 8 }, {'На седьмом вы сбились со счёта.', 'You lost count after seven.'} },
      { {'Помириться с теми, с кем ссорились', 'Make peace with people'}, { trust = 10, stress = -8 }, {'В этот день просят прощения первыми. Вы успели.', 'On this day people hurry to apologise first. You were in time.'} } } },
  labour = { t = {'День труда', 'Labour Day'}, x = {'Над улицей натянули полотно, оркестр репетирует один и тот же марш. Завод и мастерские закрыты: сегодня никто не работает, кроме пекаря.', 'A banner hangs across the street and the band practises the same march. Mills and workshops are shut: nobody works today but the baker.'},
    more = { {'Старый рабочий рассказывает, как они добились воскресенья. Раньше его не было.', 'An old worker tells how they won the free Sunday. There used to be none.'}, {'Знаменосец перепутал улицу, и колонна зашла в тупик. Там и пели.', 'The flag-bearer took a wrong turn and the march ended in a blind alley. They sang there.'} },
    o = { { {'Идти в первом ряду', 'March in the front row'}, { fame = 6, mood = 8, energy = -8 }, {'Вас снял фотограф. Вы моргнули.', 'A photographer took your picture. You blinked.'} },
      { {'Посадить с соседями деревья', 'Plant trees with the neighbours'}, { trust = 8, energy = -12, mood = 8, craft = {8, 2} }, {'Десять лип. Внукам будет тень.', 'Ten lime trees. There will be shade for the grandchildren.'} },
      { {'Проспать весь праздник', 'Sleep through it'}, { energy = 25, stress = -8 }, {'Лучшее, что можно сделать в честь труда.', 'The best tribute to labour there is.'} } } },
  fires = { t = {'Ночь костров', 'Night of bonfires'}, x = {'Самая короткая ночь. За городом {c} зажгли костры, девушки и парни плетут венки, старики притворяются, что пришли за травами.', 'The shortest night. Bonfires burn outside {c}, the young weave garlands and the old pretend they came for herbs.'},
    more = { {'Говорят, кто найдёт цветок папоротника, разбогатеет. Находят обычно крапиву.', 'They say a fern flower brings riches. People mostly find nettles.'}, {'Над водой туман, и голоса с того берега кажутся вашими.', 'Mist lies on the water, and voices from the other bank sound like yours.'} },
    o = { { {'Прыгнуть через костёр', 'Jump over the fire'}, { mood = 16, stress = -10, trust = 5, energy = -6 }, {'Подошва задымилась, но вы летели красиво.', 'Your sole smoked a little, but the flight was beautiful.'} },
      { {'Собирать целебные травы', 'Gather healing herbs'}, { meds = 1, health = 3, energy = -8 }, {'Бабка в платке поправила: «Это не зверобой, это зверобоев сосед».', 'An old woman corrected you: "That is not St John\'s wort, that is its neighbour."'} },
      { {'Искать цветок папоротника', 'Look for the fern flower'}, function(p, a)
          local lucky = dice(12) == 1
          return Scene.fx(p, lucky and { cash = 25, mood = 10 } or { mood = 5, energy = -8 }, a) .. (lucky and L(' Под папоротником лежал кошелёк. Чей он, не знает никто.', ' There was a purse under the fern. Nobody knows whose.') or L(' Цветка нет. Зато вы видели, как встаёт солнце.', ' No flower. But you saw the sun come up.')) end } } },
  fair = { t = {'Ярмарка урожая', 'Harvest fair'}, x = {'Площадь не узнать: возы, мёд, поросята, карусель на ослиной тяге. Торгуются даже те, кому ничего не нужно.', 'You would not know the square: carts, honey, piglets, a carousel pulled by a donkey. Even people who need nothing are haggling.'},
    more = { {'Тыкву-победительницу везли на двух тачках. Вторая была для гордости хозяина.', 'The winning pumpkin came in two wheelbarrows. The second carried its owner\'s pride.'}, {'Силач поднимает наковальню и просит не показывать его маме.', 'A strongman lifts an anvil and asks people not to tell his mother.'} },
    o = { { {'Запастись на зиму · $8', 'Stock up for winter · $8'}, { cash = -8, rations = 5, mood = 4 }, {'Мука, сало, сушёные яблоки. Продавец добавил горсть орехов.', 'Flour, bacon, dried apples. The seller added a handful of nuts.'} },
      { {'Встать за прилавок со своим ремеслом', 'Sell your own craft'}, function(p, a)
          local top = 0
          for _, v in pairs(p.crafts or {}) do top = max(top, v) end
          local n = 3 + fl(top / 5) + dice(4)
          return Scene.fx(p, { cash = n, energy = -16, fame = 3 }, a) .. L(' К вечеру прилавок опустел.', ' By evening the stall was empty.') end },
      { {'Поставить $5 на бег поросят', 'Bet $5 on the piglet race'}, function(p, a)
          if p.cash < 5 then V.err = L('Нужно $5.', 'You need $5.'); return false end
          local win = dice(5) <= 2
          return Scene.fx(p, { cash = win and 8 or -5, mood = 8 }, a) .. (win and L(' Ваш прибежал первым. Остальные остановились поесть.', ' Yours came first. The others stopped to eat.') or L(' Ваш добежал до корыта и счёл дело законченным.', ' Yours ran to the trough and considered the job done.')) end } } },
  memory = { t = {'День памяти', 'Remembrance Day'}, x = {'В городе {c} не играет музыка. У камня с именами стоят люди и читают вслух, по очереди.', 'There is no music in {c} today. People stand by the stone with names and take turns reading them aloud.'},
    more = { {'Одно имя прочитали дважды: внук пришёл позже и не слышал.', 'One name was read twice: the grandson came late and had not heard.'}, {'Ветер задул все свечи, кроме одной. От неё зажгли остальные.', 'The wind put out all the candles but one. They lit the rest from it.'} },
    o = { { {'Прочесть имена вместе со всеми', 'Read names with the others'}, { trust = 6, stress = -6, fame = 3 }, {'Последнее имя совпало с вашим. Вы прочли его громче.', 'The last name was the same as yours. You read it louder.'} },
      { {'Вспомнить своих', 'Remember your own'}, { stress = -10, mood = 4 }, {'Вы долго стояли молча. Стало не легче, но ровнее.', 'You stood in silence for a long time. It did not get easier, but steadier.'} },
      { {'Отдать $5 вдовам', 'Give $5 to the widows'}, { cash = -5, fame = 8, mood = 8 }, {'Ящик для денег сколотил сам плотник, у которого никто не вернулся.', 'The box was made by a carpenter to whom nobody came back.'} } } },
})

function Scene.nextHoliday()
  local m, d = V.current(), V.day
  for _, h in ipairs(HOLIDAYS) do if h[1] > m or (h[1] == m and h[2] > d) then return T(h[4]) .. ', ' .. string.format('%02d.%02d', h[2], h[1]) end end
  return T(HOLIDAYS[1][4]) .. ', 01.01'
end

-- ============================================================================
-- SEASONAL WORK: first and last month, name, hours, energy, effects, what happened
-- ============================================================================
local WORK = {
  { 3, 5, {'Весенний сев','Spring sowing'}, 5, 26, { cash = 4, satiety = 10, craft = {8, 2} }, {'Земля холодная и пахнет железом. К вечеру спина знает каждую борозду.','The soil is cold and smells of iron. By evening your back knows every furrow.'} },
  { 4, 4, {'Сплав леса по высокой воде','Log driving on high water'}, 6, 34, { cash = 9, stress = 5 }, {'Брёвна идут стеной. Вы держались за багор и за песню бригадира.','The logs come like a wall. You held on to your pole and to the foreman\'s song.'}, 12 },
  { 3, 4, {'Берёзовый сок и вербы на продажу','Birch sap and willow to sell'}, 3, 12, { cash = 2, satiety = 12, mood = 4 }, {'Сок сладкий, покупатели сонные, солнце уже греет.','The sap is sweet, the buyers are sleepy and the sun is warm already.'} },
  { 5, 8, {'Рыбалка','Fishing'}, 4, 8, 'fish' },
  { 6, 7, {'Сенокос','Haymaking'}, 6, 32, { cash = 5, rations = 1, mood = 3, craft = {8, 2} }, {'Встали до росы. Обедали под стогом, молоко из крынки по кругу.','You started before the dew dried. Lunch was under a haystack, with one jug of milk for all.'} },
  { 6, 8, {'Ягоды в дальнем лесу','Berries in the far wood'}, 4, 14, { rations = 2, mood = 5, satiety = 10 }, {'Полный туесок и синий рот. Медведь оставил вам половину поляны.','A full basket and a blue mouth. The bear left you half of the clearing.'} },
  { 6, 9, {'Чинить крыши до дождей','Mend roofs before the rains'}, 5, 28, { cash = 7, craft = {4, 2} }, {'Сверху город маленький и очень понятный.','From above the town is small and makes perfect sense.'}, 8 },
  { 8, 10, {'Уборка картошки','Potato harvest'}, 5, 28, { cash = 3, rations = 3 }, {'Платят частью урожая. Честная валюта: её можно съесть.','You are paid partly in potatoes. An honest currency: you can eat it.'} },
  { 8, 10, {'Грибы','Mushrooms'}, 3, 10, { rations = 1, mood = 6, stress = -8 }, {'Тишина, мох, корзина. Одного гриба вы не узнали и оставили его лесу.','Silence, moss, a basket. There was one you did not recognise, so it stayed in the wood.'} },
  { 9, 11, {'Подмастерье на мельнице','Helping at the mill'}, 5, 24, { cash = 5, satiety = 8, craft = {9, 2} }, {'Мельник глухой от жерновов и оттого кричит добрые слова.','The miller is deaf from the stones and so he shouts kind words.'} },
  { 12, 2, {'Заготовка льда на реке','Cutting river ice'}, 5, 32, { cash = 8, health = -1 }, {'Глыбы прозрачные, внутри видно травинку. Летом на них будут беречь масло.','The blocks are clear, with a blade of grass inside. In summer they will keep the butter cold.'}, 8 },
  { 11, 2, {'Дрова и уголь по дворам','Wood and coal round the yards'}, 4, 26, { cash = 5, trust = 2 }, {'В каждом дворе наливают чаю. На девятом дворе вы взмолились.','Every yard offers tea. At the ninth you begged for mercy.'} },
  { 12, 3, {'Подлёдный лов','Ice fishing'}, 4, 14, 'fish' },
  { 11, 3, {'Шить и чинить при лампе','Sewing and mending by lamplight'}, 3, 10, { cash = 3, craft = {2, 2} }, {'За окном метель, игла ходит сама. Хозяйка читает вслух роман с конца.','There is a blizzard outside and the needle moves by itself. The landlady reads a novel aloud from the end.'} },
  { 12, 2, {'Чистить снег у ратуши','Clear snow at the town hall'}, 3, 18, { cash = 3, fame = 1 }, {'К концу первой дорожки её начало снова заносить.','By the end of the first path it was snowing over again.'} },
}
Scene.WORK = WORK
function Scene.workNow(m)
  local out = {}
  m = m or V.current()
  local cid = V.World.S(V.hero)
  local modern = cid and V.modernTown(cid)
  for i, w in ipairs(WORK) do
    if modern and (w[3][2] == 'Cutting river ice' or w[3][2] == 'Wood and coal round the yards') then -- fridges and radiators
    elseif (w[1] <= w[2] and m >= w[1] and m <= w[2]) or (w[1] > w[2] and (m >= w[1] or m <= w[2])) then out[#out + 1] = i end
  end
  return out
end

-- most of it is a small game now; the catch and the pay follow the stars
local PLAY = { 'field', 'load', nil, 'seek', 'field', 'seek', 'lathe', 'load', 'seek', 'load', 'load', 'load', 'seek', nil, 'field' }
function Scene.playWork(i)
  local w, p, k = WORK[i], V.person, PLAY[i]
  if not k or not V.Gigs then return Scene.doWork(i) end
  if Scene.workDay == V.elapsed or p.energy < w[5] + 5 then return Scene.doWork(i) end
  if V.Hands.cur and not V.Hands.cur.stars then V.screen = 'hands'; return false end
  if not V.Week.spend(w[4] * 60) then return false end
  return App.tx(function()
    Scene.workDay = V.elapsed
    V.Gigs.NAMES.season, V.Gigs.ENDS.season = w[3], function(c, stars, g) Scene.doWork(g.w, stars); return Scene.workMsg end
    return V.Hands.gig(k, { id = 'season', w = i, lv = 1 + i % 2, back = 'season_work' })
  end)
end
function Scene.doWork(i, stars)
  local w, p = WORK[i], V.person
  if not stars and Scene.workDay == V.elapsed then V.err = L('На сегодня сезонной работы хватит.', 'Enough seasonal work for today.'); return false end
  if not stars and p.energy < w[5] + 5 then V.err = L('Не хватает бодрости. Выспитесь.','Not enough energy. Get some sleep.'); return false end
  if not stars and not V.Week.spend(w[4] * 60) then return false end
  return App.tx(function()
    Scene.workDay = V.elapsed
    p.energy = max(0, p.energy - w[5])
    local fx, text = w[6], w[7]
    if fx == 'fish' then
      local n = stars or dice(4) - 1
      fx = { rations = n > 0 and n or nil, stress = -10, mood = n > 0 and 5 or 2 }
      text = ({ [0] = {'Клевало у всех, кроме вас. Зато подумали о жизни.', 'They were biting for everyone but you. At least you thought about life.'}, {'Один окунь, но с характером.', 'One perch, but with character.'},
        {'Хватит на уху и на похвастаться.', 'Enough for soup and for boasting.'}, {'Сеть вытянули вдвоём со стариком, и старик перестал вас учить.', 'You and an old man hauled in the net, and he stopped teaching you.'} })[n]
    end
    if stars and stars ~= 1 and fx.cash then local q = {}; for a, b in pairs(fx) do q[a] = b end; q.cash = max(1, round(fx.cash * ({ 0.5, 1, 1.3, 1.7 })[stars + 1])); fx = q end
    local s = T(text) .. ' ' .. Scene.fx(p, fx, {})
    if w[8] and dice(100) <= w[8] then s = s .. L(' Не обошлось без ушиба: ', ' You got hurt: ') .. Scene.fx(p, { health = -7 }, {}) end
    p.satiety = max(0, p.satiety - w[4] * 2)
    Scene.workMsg = s
    return true
  end)
end

local SEASONS = { {'Весна','Spring'}, {'Лето','Summer'}, {'Осень','Autumn'}, {'Зима','Winter'} }
local function drawWork()
  if not W.S(V.hero) then V.screen = 'map'; return end
  local left = V.Week.minutesLeft()
  V.header(L('Сезонная работа', 'Seasonal work'), T(SEASONS[V.season] or SEASONS[1]) .. L(' · свободно ',' · free ') .. max(0, fl(left / 60)) .. L(' ч',' h'))
  local y = V.wrap(Scene.workMsg or L('Раз в день можно наняться на то, что бывает только сейчас.', 'Once a day you can take work that exists only now.'), 78, 444, 25, 6) + 12
  for _, i in ipairs(Scene.workNow()) do
    local w = WORK[i]
    V.card(8, y, 464, 62, function() Scene.playWork(i) end)
    V.bold(18, y + 7, T(w[3]), 440, 20)
    local pay = type(w[6]) == 'table' and ((w[6].cash and ' · $' .. w[6].cash or '') .. (w[6].rations and L(' · паёк +',' · rations +') .. w[6].rations or '')) or L(' · улов',' · a catch')
    V.text(18, y + 34, w[4] .. L(' ч · бодрость -',' h · energy -') .. w[5] .. pay .. (w[8] and L(' · опасно',' · risky') or ''), 440, 17)
    y = y + 69
  end
  V.text(16, y + 6, L('Ближайший праздник: ', 'Next holiday: ') .. Scene.nextHoliday(), 448, 18)
  V.bottom(V.go(V.Gigs and 'gigs' or 'go_walk'))
end

-- ============================================================================
-- VILLAGERS: ten small stories. The first part comes with trust 30, the second with trust 60
-- ============================================================================
local VIL = {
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
    { { {'Собрать груши и разделить поровну', 'Pick the pears and share them'}, { tr = 10, energy = -10, rations = 2, trust = 4 }, {'Оба взяли ведро молча. Но взяли.', 'Both took a bucket in silence. But they took it.'} }, { {'Поискать запись в архиве', 'Search the archive'}, { tr = 8, craft = {11, 2} }, {'Грушу посадили оба деда, вместе, после пожара.', 'Both grandfathers planted it, together, after a fire.'} } },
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
}
Scene.VIL = VIL
local function vilOf(npc) return (V.seed % 97 + npc.cid * 5 + npc.slot) % #VIL + 1 end
Scene.vilOf = vilOf
for i, v in ipairs(VIL) do
  Scene.defs['v' .. i .. 'a'] = { t = v[1], x = v[2], o = v[3] }
  Scene.defs['v' .. i .. 'b'] = { t = v[1], x = v[4], o = v[5] }
end
Scene.add({
  quarrel = { t = {'Ссора', 'A quarrel'}, x = {'{n} проходит мимо и не здоровается. Оказывается, кто-то передал {ему|ей} ваши слова. Слова были не ваши, но обида настоящая.', '{n} walks past without a greeting. Someone repeated your words to {him|her}. The words were not yours, but the hurt is real.'},
    more = { {'Дело, кажется, было в лопате, которую вы якобы не вернули.', 'It seems to be about a shovel you supposedly never returned.'}, {'Говорят, вы смеялись над {его|её} шляпой. Шляпа правда смешная.', 'They say you laughed at {his|her} hat. The hat is indeed funny.'}, {'Корень беды: чей-то день рождения, о котором вы забыли.', 'The root of it is a birthday that you forgot.'} },
    o = { { {'Объясниться сразу', 'Explain at once'}, function(p, a) local ok = dice(10) <= 4 + fl((p.stats[5] or 5) / 2); if not ok then Scene.cold(a) end; return Scene.fx(p, ok and { tr = 4, stress = 2 } or { tr = -12, stress = 5 }, a) .. (ok and L(' Посмеялись и пожали руки.', ' You laughed and shook hands.') or L(' Вышло только хуже: слово за слово.', ' It only got worse, one word after another.')) end },
      { {'Ответить тем же', 'Pay back in kind'}, function(p, a) Scene.cold(a); return Scene.fx(p, { tr = -20, stress = -3, mood = -4 }, a) end, {'Сказано было много и метко. Теперь тихо.', 'A lot was said, and said well. Now it is quiet.'} },
      { {'Дать остыть', 'Let it cool down'}, function(p, a) Scene.cold(a); return Scene.fx(p, { tr = -7 }, a) end, {'Иногда время тоже друг, хоть и медлительный.', 'Sometimes time is a friend too, though a slow one.'} } } },
  peace = { t = {'Примирение', 'Making up'}, x = {'На лавке у вашей двери сидит {n} и ковыряет доску ногтем. «Глупо вышло, — говорит {он|она}. — Я {принёс|принесла} яблок».', '{n} sits on the bench by your door, picking at the wood. "That was silly," {he|she} says. "I brought apples."'},
    o = { { {'Сесть рядом и взять яблоко', 'Sit down and take an apple'}, { tr = 20, mood = 10, stress = -10, satiety = 5 }, {'Яблоки оказались кислыми. Съели все.', 'The apples were sour. You ate them all.'} },
      { {'Принять извинения, но помнить', 'Accept, but remember'}, { tr = 8, stress = -3 }, {'Мир худой, зато без заноз.', 'A thin peace, but without splinters.'} } } },
})
function Scene.cold(a) local s = a.key and Scene.vil[a.key]; if s then s.q = V.elapsed or 0 end end

-- Each Monday the people of the town may come with something of their own
local function villagers()
  local cid, now = W.S(V.hero), V.elapsed or 0
  if not cid or not V.Social or now < Scene.vnext or V.noEvents then return end
  local ppl = V.Social.townPeople(cid)
  if #ppl == 0 then return end
  local from = dice(#ppl)
  for i = 1, #ppl do
    local npc = ppl[(from + i) % #ppl + 1]
    local key = cid .. ':' .. npc.slot
    local s = Scene.vil[key] or { s = 0 }
    local a = { n = npc.name, f = npc.fem, c = cid, key = key }
    local page
    if s.q then page = now - s.q >= 21 and 'peace' or nil; if page then s.q = nil end
    elseif s.s == 0 and npc.trust >= 30 then page = 'v' .. vilOf(npc) .. 'a'; s.s = 1
    elseif s.s == 1 and npc.trust >= 60 then page = 'v' .. vilOf(npc) .. 'b'; s.s = 2
    elseif s.s >= 1 and npc.trust >= 45 and dice(60) == 1 then page = 'quarrel' end
    if page and Scene.push(page, a) then Scene.vil[key] = s; Scene.vnext = now + 14 + dice(14); return end
  end
end

local function reset()
  Scene.q, Scene.done, Scene.vil, Scene.vnext, Scene.workDay, Scene.workMsg = {}, {}, {}, 20, -1, nil
  Scene.rng = 1 + (V.seed or 1) % 99991
end

App.reg('scenes', {
  reset = reset,
  day_step = function(p)
    Scene.workMsg = nil
    if not W.S(V.hero) or (V.EduLaw and V.EduLaw.prisonDays or 0) > 0 then return end
    local d, m = V.future(1)
    for _, h in ipairs(HOLIDAYS) do if h[1] == m and h[2] == d then Scene.push(h[3], { c = W.S(V.hero) }) end end
  end,
  week_end = function(p) if p.alive and (V.EduLaw and V.EduLaw.prisonDays or 0) <= 0 then villagers() end end,
  extra = function() return { q = Scene.q, v = Scene.vil, n = Scene.vnext, w = Scene.workDay, r = Scene.rng } end,
  setExtra = function(x)
    reset()
    Scene.q, Scene.vil, Scene.vnext, Scene.workDay, Scene.rng = x.q or {}, x.v or {}, x.n or (V.elapsed or 0) + 7, x.w or -1, x.r or Scene.rng
    for i = #Scene.q, 1, -1 do local e = Scene.q[i]; if type(e) ~= 'table' or not Scene.mark(e.k or '') then table.remove(Scene.q, i) elseif not e.a then e.a = {} end end
  end,
  screens = { scene = drawScene, season_work = drawWork },
})
