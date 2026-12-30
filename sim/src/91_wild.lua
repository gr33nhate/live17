-- Wild places: from a town on foot to any hex of the map, off the roads as well, a camp there and what the land gives.
-- It is one more kind of way (S.st.way with m = 'wild'), so everything that waits for a hero on the road waits here too:
-- { m, at = the hex the hero is on, to = the goal, road = minutes gone, q = squares since the last meeting, n = nights,
--   did = { act = day }, ev = the page that waits for an answer }.
-- The hero still belongs to the town he left until he walks into another one. What was found stays with the world:
-- S.st.wild = { ev = { page = day }, found = { hex = day } }.
local S = Sim
local L, W, Town, Hero, U, M, R, hash = S.L, S.W, S.Town, S.Hero, S.U, S.Map, S.Road, S.hash
local C, scr = S.Check, U.screens
local V = {}
S.Wild = V
local function T(p) return S.T(p) end
local function say(s) S.note(s); return false end
local function here() local w = S.st and S.st.way; return w and w.m == 'wild' and w or nil end
local function book() local st = S.st; st.wild = st.wild or { ev = {}, found = {} }; return st.wild end
V.here = here

-- ---------------------------------------------------------------- the land
local COST = { p = 75, a = 75, f = 90, h = 105, H = 115, m = 150 }
local LAND = { p = {'Луг','Meadow'}, a = {'Поле','Field'}, f = {'Лес','Forest'}, h = {'Холмы','Hills'}, H = {'Лесистые холмы','Wooded hills'}, m = {'Горы','Mountains'} }
local function wx(i)
  local x, y = W.xy(i)
  local r = hash(S.st.seed, S.st.day, x // 4 + 40, y // 4) % 10
  if r < 6 then return 1 end
  if S.winter() then return r < 8 and 4 or r == 8 and 5 or 3 end
  return r < 9 and 2 or 3
end
-- minutes from a hex to the next one: the land, a ford where a river has no bridge, a road where there is one
local function cost(a, b)
  local c = COST[W.raw(b)]
  local na, nb = W.nat(a), W.nat(b)
  if not c or na ~= nb and na > 0 and nb > 0 then return end
  if W.net().road[W.ekey(a, b)] then return 75 end
  return c + (W.river(a, b) and 45 or 0)
end
local function water(i)
  for d = 1, 6 do
    local j = W.side(i, d)
    if j and (W.land(j) == 'w' or W.river(i, j)) then return true end
  end
end
-- the quickest way over the land: the hexes in order and the minutes. Every cost is a multiple of five, so the hexes wait
-- in rows by their minutes and nothing is sorted
local function find(from, to)
  if from == to then return {}, 0 end
  if not COST[W.raw(to)] then return end
  local best, back, rows, top = { [from] = 0 }, {}, { [0] = { from } }, 0
  local k = 0
  while k <= top do
    local row = rows[k]
    if row then
      for _, i in ipairs(row) do
        if best[i] == k then
          if i == to then
            local out, j = {}, to
            while j ~= from do table.insert(out, 1, j); j = back[j] end
            return out, k * 5
          end
          for d = 1, 6 do
            local j = W.side(i, d)
            local c = j and cost(i, j)
            if c then
              local n = k + c // 5
              if not best[j] or n < best[j] then
                best[j], back[j] = n, i
                rows[n] = rows[n] or {}
                rows[n][#rows[n] + 1] = j
                if n > top then top = n end
              end
            end
          end
        end
      end
      rows[k] = nil
    end
    k = k + 1
  end
end

-- the last way asked for: a page is drawn more often than the goal changes
local memo = {}
S.on('clear', function() memo = {} end)
function V.path(from, to)
  if memo.from ~= from or memo.to ~= to or memo.st ~= S.st then
    local p, n = find(from, to)
    memo = { from = from, to = to, st = S.st, path = p, mins = n }
  end
  return memo.path, memo.mins
end

-- ---------------------------------------------------------------- places worth finding
-- { land, title, what is seen the first time, what it gives once, a roof for the night }
local SPOT = S.data({
  { 'fH', {'Избушка лесника','The forester\'s hut'}, {'Дверь не заперта. На столе соль, спички и записка: «Дрова за собой верните».','The door is not locked. On the table are salt, matches and a note: "Put back the firewood you burn."'}, { mood = 8, stock = 2 }, 1 },
  { 'fH', {'Дуб с дуплом','The hollow oak'}, {'В дупло помещаются трое, если дружат. Внутри вырезаны имена, самое старое почти заросло.','Three can stand inside if they are friends. Names are cut into the wood, and the oldest has nearly grown over.'}, { mood = 12, stress = -6 } },
  { 'fH', {'Затерянный пруд','The lost pond'}, {'Пруда нет ни на одной карте. Цапля посмотрела на вас как на картографа.','The pond is on no map. A heron looked at you as one looks at a surveyor.'}, { mood = 10, clean = 20 } },
  { 'pa', {'Старая мельница','The old mill'}, {'Крылья не крутятся с того года, который никто не помнит. Жернов тёплый от солнца.','The sails have not turned since a year nobody remembers. The millstone is warm with sun.'}, { mood = 8, skill = 1 }, 1 },
  { 'pa', {'Каменные бабы','The stone women'}, {'Пять камней стоят кругом и смотрят внутрь. Встать в середину почему-то неловко.','Five stones stand in a ring and look inward. It feels awkward to stand in the middle.'}, { mood = 6, stress = -10 } },
  { 'pa', {'Сухой колодец','The dry well'}, {'На дне блестело. Вы спустились: горсть монет и чьё-то загаданное желание.','Something shone at the bottom. You climbed down: a handful of coins and somebody\'s wish.'}, { cash = 6, mood = 4 } },
  { 'hHm', {'Пещера','The cave'}, {'Внутри сухо и гулко. На стене углём нарисован бык. Бык хороший.','It is dry inside, and it echoes. A bull is drawn on the wall in charcoal. It is a good bull.'}, { mood = 12 }, 1 },
  { 'hHm', {'Горячий родник','The warm spring'}, {'Вода тёплая даже в мороз. Лягушки знали об этом месте и никому не сказали.','The water is warm even in frost. The frogs knew of this place and told nobody.'}, { health = 8, clean = 30, stress = -6 } },
  { 'hm', {'Заброшенная штольня','The abandoned mine'}, {'Вагонетка стоит так, будто за ней вот-вот вернутся. В ней каска и годный инструмент.','A trolley stands as if somebody were about to come back for it. In it are a helmet and good tools.'}, { cash = 8, skill = 1 }, 1 },
  { 'hm', {'Камень с видом','The lookout stone'}, {'Отсюда видно три города сразу, и ни один не кажется важным.','Three towns can be seen from here at once, and none of them looks important.'}, { mood = 14, stress = -10 } },
})
-- which one stands on a hex, or nil: about one hex in nine
function V.spot(i)
  local c = W.raw(i)
  if not COST[c] or W.owner(i) or hash(S.st.seed, i, 911) % 9 > 0 then return end
  local n, list = SPOT.n, {}
  for k = 1, n do if SPOT:get(k)[1]:find(c, 1, true) then list[#list + 1] = k end end
  return list[hash(S.st.seed, i, 912) % #list + 1]
end
function V.found(i) local b = S.st.wild; return b and b.found[i] and V.spot(i) or nil end
function V.spotName(k) return T(SPOT:get(k)[2]) end
local function roof(i) local k = V.found(i); return k and SPOT:get(k)[5] and k end

-- the texts of a kind go round in turn, so none comes twice in a row
local function turn(key, n)
  local b = book()
  b.tx = b.tx or {}
  b.tx[key] = (b.tx[key] or S.rnd(n)) % n + 1
  return b.tx[key]
end
-- a place not found yet within two squares, and the side it lies on
local SIDE = { {'на востоке','in the east'}, {'на юго-востоке','in the south-east'}, {'на юго-западе','in the south-west'}, {'на западе','in the west'}, {'на северо-западе','in the north-west'}, {'на северо-востоке','in the north-east'} }
local function hint(i)
  for d = 1, 6 do
    local j = W.side(i, d)
    for e = 0, 6 do
      local q = j and (e == 0 and j or W.side(j, e))
      if q and q ~= i and V.spot(q) and not book().found[q] and V.path(i, q) then return q, d end
    end
  end
end

-- ---------------------------------------------------------------- what can be done where the hero stands
-- { id, label, minutes, strength, check, gain, gain if it does not work out, { texts if it does }, { texts if not }, one great success }
local ACT = S.data({
  { 'fish', {'Рыбалка · 2 ч','Fishing · 2 h'}, 120, 6, { s = { 6, 3 }, sk = 'surv', d = -5 }, { stock = 4, mood = 5 }, { mood = 3, stress = -4 },
    { {'Три плотвы и один окунь с характером. Уху сварили тут же, остальное в запас.','Three roach and one perch with a temper. The soup was made on the spot, the rest is put by.'}, {'Клевало так, будто рыба тоже скучала.','They bit as if the fish had been bored too.'}, {'Щука утащила поплавок, но вернулась за добавкой.','A pike made off with the float, but came back for more.'} },
    { {'Рыба приходила смотреть на вас и рассказывала другим.','The fish came to look at you and told the others.'}, {'Поймали сапог. Левый. Правый, видимо, умнее.','You caught a boot. The left one. The right one must be cleverer.'} } },
  { 'mush', {'Грибы · 1,5 ч','Mushrooms · 1.5 h'}, 90, 7, { s = { 3, 4 }, sk = 'surv', d = -5 }, { stock = 3, mood = 6 }, { mood = 2 },
    { {'Белые стояли семьёй, старший в шляпе набекрень.','The ceps stood as a family, the eldest with his hat askew.'}, {'Лисички нашлись там, где вы собирались сесть.','The chanterelles turned up just where you meant to sit down.'}, {'Полная сумка подберёзовиков и одна очень спокойная улитка.','A full bag of mushrooms and one very calm snail.'} },
    { {'Все грибы оказались листьями. Листья были хорошие.','All the mushrooms turned out to be leaves. They were good leaves.'}, {'Перед вами тут прошла чья-то бабушка. После бабушек не остаётся ничего.','Somebody\'s grandmother had been here before you. Grandmothers leave nothing behind.'} } },
  { 'berry', {'Ягоды · 1 ч','Berries · 1 h'}, 60, 4, false, { food = 18, stock = 1, mood = 5 }, false,
    { {'Одну в сумку, две в рот. К вечеру язык был синий и честный.','One for the bag, two for the mouth. By evening your tongue was blue and honest.'}, {'Земляника росла вдоль поваленной сосны, как по линейке.','Wild strawberries grew along a fallen pine as if ruled with a line.'}, {'Ежевика отдала ягоды и оставила себе кусок рукава.','The brambles gave up their berries and kept a piece of your sleeve.'} } },
  { 'herb', {'Травы · 1,5 ч','Herbs · 1.5 h'}, 90, 5, { s = { 4, 3 }, sk = 'surv' }, { health = 6, meds = 1, mood = 3 }, { mood = 2, stress = -3 },
    { {'Зверобой, ромашка и мята. Пахнет аптекой, в которой никто не болеет.','St John\'s wort, camomile and mint. It smells of a chemist\'s where nobody is ill.'}, {'Отвар вышел горький и убедительный.','The brew came out bitter and convincing.'} },
    { {'Собрали охапку. Знающий человек сказал бы, что это сено.','You gathered an armful. Somebody who knows would call it hay.'}, {'Одна трава была крапива. Вы узнали её на ощупь.','One of the herbs was a nettle. You knew it by touch.'} } },
  { 'track', {'Следы · 1,5 ч','Tracks · 1.5 h'}, 90, 9, { s = { 3, 2 }, sk = 'surv', d = 4 }, { mood = 12, skill = 1 }, { mood = 3 },
    { {'Лиса стояла на опушке, рыжая на белом, и никуда не спешила. Вы тоже.','The fox stood at the edge of the wood, red on white, in no hurry. Neither were you.'}, {'Следы привели к лосю. Лось сделал вид, что вы незнакомы.','The tracks led to an elk. The elk pretended not to know you.'} },
    { {'Через час вы поняли, что идёте по собственным следам. Походка у вас ничего.','After an hour you saw that you were following your own tracks. You have a decent walk.'}, {'Заяц запутал следы и, кажется, сам забыл, где вход.','The hare tangled its trail and seems to have forgotten the way in itself.'} } },
  { 'swim', {'Купание · 45 м','Swim · 45 m'}, 45, 4, false, { clean = 40, mood = 9, stress = -5 }, false,
    { {'Вода холодная ровно до той секунды, пока не нырнёшь.','The water is cold right up to the second you dive.'}, {'Стрекоза села вам на голову и осталась до берега.','A dragonfly settled on your head and stayed until the shore.'} } },
  { 'view', {'Наверх · 1 ч','Climb · 1 h'}, 60, 7, false, { mood = 10, stress = -8 }, false,
    { {'Сверху всё ваше прошлое умещается между двумя холмами.','From up here all your past fits between two hills.'}, {'Облако прошло ниже вас. Вы его не толкали.','A cloud went by below you. You did not push it.'} } },
  { 'hay', {'Сенокос · 3 ч','Haying · 3 h'}, 180, 16, false, { cash = 2, stock = 1, mood = 3 }, false,
    { {'Стог вышел кривой, но стоит. Хозяин сказал то же самое о своём доме.','The haystack came out crooked, but it stands. The farmer said the same of his house.'}, {'Заплатили монетами, хлебом и советом жениться. Совет вы не просили.','They paid in coins, bread and advice to marry. You had not asked for the advice.'} } },
  { 'look', {'Обход · 1 ч','Explore · 1 h'}, 60, 6, false, { mood = 3 }, false,
    { {'Вы обошли всё кругом. Трава, ветер и один уверенный жук.','You walked all round. Grass, wind and one confident beetle.'}, {'Ничего особенного, но теперь вы знаете это точно.','Nothing special, but now you know it for certain.'}, {'Нашли чужое кострище. Кто-то тоже ничего здесь не искал.','You found an old fireplace. Somebody else had not been looking for anything here either.'}, {'Тропинка кончилась у муравейника. Дальше только для своих.','The path ended at an anthill. Beyond it, members only.'} } },
  { 'sit', {'Костёр · 1 ч','Fire · 1 h'}, 60, 0, false, { mood = 6, stress = -8 }, false,
    { {'Огонь рассказывал длинно и ни разу не повторился.','The fire told a long story and never once repeated itself.'}, {'Вы молчали час. Оказалось, вы хороший собеседник.','You were silent for an hour. It turns out you are good company.'}, {'Чай пах дымом, дым пах чаем.','The tea smelled of smoke, and the smoke of tea.'}, {'Полено треснуло на самом интересном месте.','A log cracked at the most interesting moment.'}, {'Искры поднимались и пробовали остаться звёздами.','Sparks rose and tried to stay on as stars.'} } },
})
local function can(id, i)
  local c, m = W.raw(i), S.month()
  if id == 'fish' then return water(i)
  elseif id == 'mush' then return (c == 'f' or c == 'H') and m >= 7 and m <= 10
  elseif id == 'berry' then return c ~= 'a' and c ~= 'm' and m >= 6 and m <= 8
  elseif id == 'herb' then return (c == 'p' or c == 'h') and m >= 5 and m <= 9
  elseif id == 'track' then return S.winter() and c ~= 'a'
  elseif id == 'swim' then return water(i) and m >= 6 and m <= 8
  elseif id == 'view' then return c == 'h' or c == 'H' or c == 'm'
  elseif id == 'hay' then return c == 'a' and m >= 6 and m <= 9 end
  return true
end
-- the first three that suit the place, the season and the day
function V.acts(w)
  local out = {}
  if W.owner(w.at) then return out end
  for k = 1, ACT.n do
    local e = ACT:get(k)
    if #out < 3 and can(e[1], w.at) then out[#out + 1] = k end
  end
  return out
end
function V.act(k)
  local w, st = here(), S.st
  if not w or w.ev then return false end
  local h, e = st.hero, ACT:get(k)
  if W.owner(w.at) or not can(e[1], w.at) then return false end
  if w.did[e[1]] == st.day then return say(L('Сегодня хватит. Завтра место отдохнёт.', 'Enough for today. The place will have rested by tomorrow.')) end
  if st.min + e[3] > S.DAY then return say(L('Уже поздно. Пора ночевать.', 'It is too late. Time to sleep.')) end
  if h.energy - e[4] < 5 then return say(L('Сил нет. Сделайте привал или заночуйте.', 'No strength left. Rest or stay for the night.')) end
  w.did[e[1]] = st.day
  st.min = st.min + e[3]
  Hero.fx({ energy = -e[4], food = -(e[3] // 40) })
  local r, odds, parts = 1, nil, nil
  if e[5] then
    local c = {}
    for a, b in pairs(e[5]) do c[a] = b end
    r, odds, parts = C.roll(c, 'wild' .. e[1])
  else C.learn('surv', 1) end
  local gain, texts = r >= 0 and e[6] or e[7], r >= 0 and e[8] or e[9]
  local fx = {}
  for a, b in pairs(gain) do fx[a] = r == 2 and a == 'stock' and b * 3 // 2 or b end
  local s = T(texts[turn(e[1] .. (r >= 0 and '' or '0'), #texts)])
  local q, side
  if e[1] == 'look' then q, side = hint(w.at) end
  if q then w.to = q; s = S.F(L('Что-то темнеет {1}. На карте отмечено, куда идти.', 'Something dark shows {1}. The map marks where to go.'), T(SIDE[side])) end
  if r == -2 and e[1] == 'mush' then
    fx = { health = -8, mood = -4 }
    s = L('Один гриб оказался не тем, за кого себя выдавал. Вы долго вели с ним переговоры.', 'One mushroom was not what it claimed to be. You spent a long while negotiating with it.')
  end
  local got = S.Self.words(S.Self.apply(fx, { unit = S.px(40), why = 'road', from = 'folk' }))
  S.note(s .. (got ~= '' and ' ' .. got or ''))
  return true
end

-- ---------------------------------------------------------------- what happens out there
-- { where, text, option, option }: the letters of the land, w by the water, * anywhere, n at night, s without snow, i in winter.
-- An option is as on the road: { label, effects, text } or { label, effects, text, { quality, percent }, effects, text }
local EV = S.data({
  { '*', {'Навстречу идёт человек с дверью на спине. «Дом сгорел, дверь осталась. Ищу, к чему приставить».','A man is coming towards you with a door on his back. "The house burned down, the door is left. I am looking for something to put it on."'},
    { {'Помочь донести','Help carry it'}, { t = 40, e = -8, m = 9 }, {'Донесли до холма. Он поставил дверь, вошёл и поблагодарил с той стороны.','You carried it to the hill. He stood the door up, went in and thanked you from the other side.'} },
    { {'Постучать','Knock on it'}, { m = 7, st = -4 }, {'«Открыто», сказал он. Посмеялись и разошлись.','"It is open," he said. You laughed and parted.'} } },
  { 'fH', {'Тропа раздвоилась, и обе половины уверены, что главная она.','The path has split in two, and each half is sure that it is the main one.'},
    { {'По той, где мох','Take the mossy one'}, { m = 6, r = 1 }, {'Мох привёл к кусту орехов. Белка возражала.','The moss led to a hazel bush. A squirrel objected.'}, { 3, 55 }, { t = 60, e = -8 }, {'Час вы ходили кругом и здоровались с одним и тем же пнём.','For an hour you walked in a circle and greeted the same stump.'} },
    { {'По протоптанной','Take the trodden one'}, { t = 10 }, {'Её протоптали коровы, и привела она к корове.','Cows had trodden it, and it led to a cow.'} } },
  { 'fHhm', {'Медведь. Он ест малину и пока вас не считает.','A bear. It is eating raspberries and does not count you yet.'},
    { {'Отступать спиной','Back away'}, { t = 30, st = 6 }, {'Полчаса задом наперёд. Мир с этой стороны тоже ничего.','Half an hour backwards. The world is not bad from this side either.'} },
    { {'Стоять и петь','Stand and sing'}, { m = 14 }, {'Медведь дослушал куплет и ушёл первым.','The bear heard out the verse and left first.'}, { 5, 45 }, { h = -10, st = 12, e = -10 }, {'Песня ему не понравилась. Вы бежали быстрее, чем пели.','It did not like the song. You ran faster than you had sung.'} } },
  { 'pa', {'На лугу стоит рояль. Рядом трактор без трактористов и записка: «Не играть, просохнет».','A piano stands in the meadow. Beside it are an empty cart and a note: "Do not play, it is drying."'},
    { {'Сыграть одну ноту','Play one note'}, { m = 10 }, {'Нота ушла далеко и вернулась с коровой.','The note went a long way and came back with a cow.'} },
    { {'Накрыть курткой от росы','Cover it with your coat'}, { m = 5, s = 12 }, {'Вернулись хозяева и накормили вас прямо на крышке.','The owners came back and fed you on the lid.'} } },
  { 'pah', {'Пастух потерял счёт овцам и просит посчитать. «Я всё время засыпаю».','A shepherd has lost count of his sheep and asks you to count them. "I keep falling asleep."'},
    { {'Посчитать','Count them'}, { t = 30, m = 5, r = 2 }, {'Сорок семь. Он дал сыру и не поверил.','Forty-seven. He gave you some cheese and did not believe it.'}, { 4, 60 }, { t = 90, e = 6 }, {'На двадцатой вы уснули оба. Овцы дежурили.','At twenty you both fell asleep. The sheep kept watch.'} },
    { {'Сказать «все на месте»','Say "all here"'}, { m = 2 }, {'Пастух успокоился. Овцы переглянулись.','The shepherd was relieved. The sheep exchanged glances.'} } },
  { 'w', {'У воды привязана лодка, а в лодке спит собака и ключ на верёвочке.','A boat is tied by the water, and in it are a sleeping dog and a key on a string.'},
    { {'Подождать хозяина','Wait for the owner'}, { t = 45, m = 6, s = 15 }, {'Хозяин оказался рыбаком и поделился ухой. Ключ был от собаки.','The owner was a fisherman and shared his soup. The key belonged to the dog.'} },
    { {'Погладить собаку','Stroke the dog'}, { m = 8, st = -5 }, {'Собака не проснулась, но хвост ответил.','The dog did not wake, but the tail replied.'} } },
  { 'ws', {'На берегу бутылка с письмом. Чернила расплылись, осталось «приезжай» и «сыр».','A bottle with a letter lies on the shore. The ink has run, and only "come" and "cheese" are left.'},
    { {'Написать ответ и бросить обратно','Write an answer and throw it back'}, { m = 11 }, {'Вы написали: «Еду». Теперь где-то ждут.','You wrote: "On my way." Now somebody is waiting somewhere.'} },
    { {'Сдать бутылку','Keep the bottle'}, { c = 1 }, {'Бутылка в хозяйстве ценнее романтики.','A bottle is worth more in the house than romance.'} } },
  { 'hHm', {'На камне сидит орёл и смотрит на вашу сумку. Не на вас.','An eagle sits on a rock and looks at your bag. Not at you.'},
    { {'Отдать паёк','Give up a ration'}, { r = -1, m = 12 }, {'Орёл взял вежливо, двумя пальцами.','The eagle took it politely, with two fingers.'} },
    { {'Переглядеть','Outstare it'}, { m = 8 }, {'Он моргнул. Свидетелей не было, но вы знаете.','It blinked. There were no witnesses, but you know.'}, { 2, 40 }, { m = -2, t = 20 }, {'Вы моргнули первыми, оба глаза сразу.','You blinked first, with both eyes at once.'} } },
  { 'i', {'Снег идёт сплошной стеной. Впереди что-то темнеет: сарай или медведь.','The snow falls like a wall. Something dark is ahead: a barn or a bear.'},
    { {'Идти к тёмному','Go towards it'}, { t = 60, e = 8, m = 5 }, {'Сарай. Внутри сено и три таких же путника с картами.','A barn. Inside are hay and three travellers like you, with a pack of cards.'}, { 6, 65 }, { h = -5, e = -8 }, {'Это был куст. Куст тоже замёрз.','It was a bush. The bush was frozen too.'} },
    { {'Окопаться и ждать','Dig in and wait'}, { t = 120, e = -3, st = 4 }, {'Под снегом тихо и почти тепло. Метель прошла над вами на цыпочках.','Under the snow it is quiet and almost warm. The storm went over you on tiptoe.'} } },
  { 'i', {'На поляне следы танцев: много, кругами, и ни одного следа ухода.','In a clearing there are tracks of dancing: many, in rings, and none that lead away.'},
    { {'Протанцевать круг','Dance a round'}, { m = 10, e = -5 }, {'Стало жарко. Теперь следов на одного больше.','It made you hot. Now there is one more set of tracks.'} },
    { {'Обойти стороной','Go round'}, { t = 25, st = 2 }, {'Вы оглянулись дважды. Поляна не оглянулась.','You looked back twice. The clearing did not.'} } },
  { 's', {'Гроза идёт прямо на вас и сверкает, как человек, которому есть что сказать.','A storm is coming straight at you, flashing like someone who has something to say.'},
    { {'Лечь в ложбину','Lie down in a hollow'}, { t = 50, st = 4, m = 3 }, {'Молния ударила в дерево, под которым вы не стали стоять.','The lightning struck the tree you had chosen not to stand under.'} },
    { {'Бежать до леса','Run for the wood'}, { t = 20, e = -12, m = 6 }, {'Успели. Под ёлкой уже сидели две куропатки и подвинулись.','You made it. Two partridges were already under the fir and moved over.'}, { 1, 50 }, { h = -6, e = -12, st = 5 }, {'Дождь бегает быстрее. Он и в ботинках был первым.','Rain runs faster. It got into your boots first, too.'} } },
  { 's', {'Воздушный шар сел на куст. Воздухоплаватель спрашивает, какая это страна.','A balloon has come down on a bush. The balloonist asks what country this is.'},
    { {'Помочь взлететь','Help it take off'}, { e = -10, m = 14 }, {'Он улетел и сбросил вам вместо балласта банку сардин.','He flew off and dropped you a tin of sardines instead of ballast.'} },
    { {'Назвать другую','Name another one'}, { m = 5, st = 2 }, {'Он расстроился, но записал. Где-то теперь есть карта с вашей шуткой.','He was upset, but wrote it down. Somewhere there is now a map with your joke on it.'} } },
  { 'fHs', {'Рой пчёл решил, что ваша шляпа подходит им под квартиру.','A swarm of bees has decided that your hat would do for a flat.'},
    { {'Отдать шляпу','Give up the hat'}, { m = 4, r = 1 }, {'Пчёлы заселились. На прощание с ветки капнул мёд, прямо в сумку.','The bees moved in. As a farewell some honey dripped from the branch right into your bag.'} },
    { {'Объяснить, что занято','Explain that it is taken'}, { m = 6 }, {'Рой посовещался и улетел к липе.','The swarm held a meeting and flew off to a lime tree.'}, { 5, 50 }, { h = -5, st = 6 }, {'Пчёлы не дослушали. Нос теперь ваш, но больше.','The bees did not hear you out. The nose is still yours, but larger.'} } },
  { '*', {'На пне лежит чужой обед в чистой тряпке. Вокруг никого.','Somebody\'s dinner lies on a stump in a clean cloth. There is nobody around.'},
    { {'Съесть и оставить монету','Eat it and leave a coin'}, { c = -1, s = 30, m = 5 }, {'Пирог был с яйцом. Монета легла точно в пятно от него.','It was an egg pie. The coin fitted the stain exactly.'} },
    { {'Не трогать и посидеть рядом','Leave it and sit nearby'}, { t = 30, m = 9 }, {'Пришла девочка, пересчитала пироги и дала вам один за честность.','A girl came, counted the pies and gave you one for honesty.'} } },
  { 'n', {'Ночью кто-то ходит вокруг стоянки, вздыхает и трогает котелок.','At night somebody walks round the camp, sighs and touches the pot.'},
    { {'Выглянуть','Look out'}, { m = 8 }, {'Лошадь. Без седла, без хозяина, с хорошими манерами. К утру ушла.','A horse. No saddle, no master, good manners. By morning it was gone.'} },
    { {'Притвориться спящим','Pretend to be asleep'}, { st = 5, r = 1 }, {'Утром у костра лежала репа. Чистая.','In the morning a turnip lay by the fire. A clean one.'} } },
  { 'n', {'Далеко в темноте горит второй костёр. Он то ближе, то дальше.','Far off in the dark another fire is burning. It is nearer one moment and farther the next.'},
    { {'Помахать огнём','Wave a burning branch'}, { m = 9, st = -4 }, {'Оттуда помахали тоже. Больше ничего не случилось, и это было хорошо.','They waved back. Nothing else happened, and that was good.'} },
    { {'Пойти туда','Go there'}, { e = -15, m = 13, s = 20 }, {'Там сидел старик и ждал вас с картошкой. Он махал всем.','An old man sat there waiting for you with baked potatoes. He waves at everybody.'}, { 6, 50 }, { e = -20, h = -3 }, {'Утром оказалось, что вы шли к звезде.','In the morning it turned out that you had been walking towards a star.'} } },
  { 'n', {'Полил дождь, и под боком образовалось небольшое, но уверенное озеро.','It began to pour, and a small but confident lake formed at your side.'},
    { {'Копать канавку','Dig a ditch'}, { e = -10, m = 4 }, {'Озеро ушло к корням. Вы уснули инженером.','The lake went off to the roots. You fell asleep an engineer.'} },
    { {'Лежать на сухой половине','Lie on the dry half'}, { h = -4, st = 3 }, {'Сухая половина к утру тоже передумала.','By morning the dry half had changed its mind too.'} } },
  { 'n', {'Сова села на колышек и спросила. Потом ещё раз спросила.','An owl sat on a peg and asked. Then it asked again.'},
    { {'Ответить честно','Answer honestly'}, { st = -12, m = 6 }, {'Вы говорили до полуночи. Сова выслушала и никому не передала.','You talked until midnight. The owl heard you out and passed it on to nobody.'} },
    { {'Спросить самому','Ask it something'}, { m = 8 }, {'Сова задумалась. До утра было тихо.','The owl fell to thinking. It was quiet until morning.'} } },
  { 'n', {'Звёзды падают одна за другой. Вы насчитали девять, желаний у вас три.','Stars are falling one after another. You have counted nine, and you have three wishes.'},
    { {'Загадать за других','Wish for other people'}, { m = 13 }, {'Почтальону достались новые сапоги. Он ещё не знает.','The postman gets new boots. He does not know it yet.'} },
    { {'Загадать одно трижды','Wish one thing three times'}, { m = 7, st = -6 }, {'Чтобы наверняка.','To make sure.'} } },
  { 'n', {'Ёж забрался в сумку и считает, что так и было.','A hedgehog has climbed into your bag and believes it has always been so.'},
    { {'Уступить ему сумку до утра','Let it have the bag till morning'}, { r = -1, m = 11 }, {'Он оставил вам яблоко. Ваше.','It left you an apple. Your own.'} },
    { {'Вынести на шляпе','Carry it out on your hat'}, { m = 5 }, {'Он вернулся через минуту, с другим ежом.','It was back in a minute, with another hedgehog.'} } },
})
local function fits(e, i, night)
  local winter, c = S.winter(), W.raw(i)
  local rule = e[1]
  if (rule:find('n', 1, true) ~= nil) ~= night or rule:find('i', 1, true) and not winter or rule:find('s', 1, true) and winter then return false end
  local land = rule:gsub('[nis]', '')
  if land == '' or land == '*' then return true end
  return land:find(c, 1, true) ~= nil or land:find('w', 1, true) ~= nil and water(i)
end
-- a page nobody has seen for two years, or none
function V.pick(i, night)
  local b, list = book(), {}
  for k = 1, EV.n do
    local at = b.ev[k]
    if not (at and S.st.day - at < 672) and fits(EV:get(k), i, night) then list[#list + 1] = k end
  end
  return #list > 0 and list[S.rnd(#list)] or nil
end
local function meet(w, night)
  local k = V.pick(w.at, night)
  if not k then return end
  w.ev, w.q = k, 0
  book().ev[k] = S.st.day
end
function V.answer(k)
  local w, h = here(), S.st.hero
  if not w or not w.ev then return end
  local o = EV:get(w.ev)[k + 2]
  local x = o[2]
  if (x.c or 0) < 0 and h.cash < -x.c * R.RATE then return say(L('Столько у вас нет.', 'You do not have that much.')) end
  if (x.r or 0) < 0 and h.stock < 1 then return say(L('Еды в запасе у вас нет.', 'You have no food in store.')) end
  local good = not o[4] or S.rnd(100) <= S.clamp(o[4][2] + Hero.q(o[4][1]) * 8, 8, 95)
  if not good then x = o[5] end
  w.ev = nil
  S.note(T(good and o[3] or o[6]) .. R.apply(w, x) .. R.tally(x))
end

-- ---------------------------------------------------------------- going
-- the hex of the hero's own town nearest to a hex, and how many squares lie between, as the crow flies
local function near(i)
  local best, n
  for _, c in ipairs(Hero.town().cells) do local d = W.dist(i, c); if not n or d < n then best, n = c, d end end
  return best, n
end
function V.far(i) local _, n = near(i); return n end
function V.start(to)
  local st, h = S.st, S.st.hero
  if st.way or h.dead or h.jail or h.army then return false end
  if h.ill and h.ill.sev >= 2 then return say(L('Вы тяжело больны. Сначала к врачу.', 'You are gravely ill. See a doctor first.')) end
  local from = near(to)
  if not V.path(from, to) then return say(L('Туда пешком не дойти.', 'There is no way there on foot.')) end
  st.way = { m = 'wild', at = from, to = to, road = 0, q = 0, n = 0, did = {} }
  U.home('way')
  return true
end
function V.aim(i)
  local w = here()
  if not w or w.ev then return end
  if i == w.at then w.to = i; S.said = nil; return end
  if not V.path(w.at, i) then return say(W.nat(i) ~= W.nat(w.at) and L('Там другая страна. Границу переходят по дороге.', 'That is another country. The border is crossed by road.') or L('Туда пешком не дойти.', 'There is no way there on foot.')) end
  w.to = i; S.said = nil
end
-- the way back to the hero's own town
function V.back()
  local w = here()
  if not w or w.ev then return end
  w.to = near(w.at)
  V.walk()
end
local function finish(w, msg)
  local st = S.st
  st.way = nil
  if w.n > 0 then S.Press.note('life', { 'Вы вернулись из похода. Ночей в глуши: {1}.', 'You came back from the wild. Nights spent there: {1}.' }, 0, w.n) end
  R.lookAt()
  S.save()
  U.home('place')
  if msg then S.note(msg) end
end
-- one hex on. Answers true when the walk may go on
local function step(w, path)
  local st, h, nxt = S.st, S.st.hero, path[1]
  local c = W.raw(nxt)
  local mins = cost(w.at, nxt) * R.SLOW[wx(nxt)] // 100
  local e = Hero.tire((c == 'h' or c == 'H' or c == 'm' or wx(nxt) == 4) and 4 or 3, true)
  if st.min + mins > S.DAY then return say(L('Уже поздно. Пора ставить лагерь.', 'It is too late. Time to make camp.')) end
  if h.energy - e < 5 then return say(L('Сил нет. Сделайте привал или заночуйте.', 'No strength left. Rest or stay for the night.')) end
  local ford = W.river(w.at, nxt) and not W.net().road[W.ekey(w.at, nxt)]
  w.at, w.road, st.min, h.energy = nxt, w.road + mins, st.min + mins, h.energy - e
  Hero.fx({ food = -(mins // 40), clean = ford and 8 or -1 })
  table.remove(path, 1)
  local id = W.owner(nxt)
  if id and (id ~= h.town or #path == 0) then
    if id ~= h.town then R.arrive(id, 'foot') end
    finish(w)
    return false
  end
  local k = not id and V.spot(nxt)
  if k and not book().found[nxt] then
    book().found[nxt] = st.day
    local s = SPOT:get(k)
    S.Press.note('life', { 'Вы нашли место: {1}.', 'You found a place: {1}.' }, 0, V.spotName(k))
    w.to = nxt
    S.note(T(s[2]) .. '. ' .. T(s[3]) .. ' ' .. S.Self.words(S.Self.apply(s[4], { unit = S.px(40), why = 'road', from = 'world' })))
    return false
  end
  w.q = w.q + 1
  if not id and #path > 0 and S.rnd(100) <= w.q * 10 then meet(w, false); if w.ev then return false end end
  if ford then S.note(L('Реку перешли вброд. Ботинки перешли отдельно.', 'You forded the river. The boots crossed separately.')) end
  return #path > 0
end
-- on to the goal until something needs a decision
function V.walk()
  local w = here()
  if not w or w.ev then return end
  local path = table.move(V.path(w.at, w.to) or {}, 1, 99, 1, {})
  if #path == 0 then return end
  S.said = nil
  for _ = 1, 40 do if not step(w, path) then break end end
end
function V.stay() local w = here(); if w and W.owner(w.at) then finish(w) end end
function V.rest()
  local w = here()
  if w and w.did.rest == S.st.day then return say(L('Второй привал сил не прибавит. Пора ночевать.', 'A second rest will not help. Time to sleep.')) end
  local was = S.st.min
  R.rest()
  if w and S.st.min > was then w.did.rest = S.st.day end
end
local NIGHT = { {'Ночь в палатке. Утро пахнет дымом и мокрой травой.','A night in the tent. The morning smells of smoke and wet grass.'},
  {'Ночь в палатке. Ветер репетировал до рассвета.','A night in the tent. The wind rehearsed until dawn.'},
  {'Ночь в палатке. Под спальником нашлась шишка, всего одна, но главная.','A night in the tent. There was a pine cone under the bedroll, only one, but the chief one.'},
  {'Ночь в палатке. Птицы начали раньше, чем договаривались.','A night in the tent. The birds began earlier than agreed.'} }
function V.night()
  local w, st = here(), S.st
  if not w then return end
  if w.ev then return say(L('Сначала примите решение.', 'Decide first.')) end
  if W.owner(w.at) then return V.stay() end
  local h, k = st.hero, roof(w.at)
  local tent = h.things and h.things[7]
  Hero.night((k or tent) and 'friend' or 'street')
  if h.dead then S.forget(); U.home('dead'); return end
  w.n = w.n + 1
  C.learn('surv', 1)
  if h.ill and h.ill.sev >= 2 then S.note(L('Вы слегли в глуши. Идите к людям, пока есть силы.', 'You have fallen ill in the wild. Go to people while you can.'))
  else
    if S.rnd(100) <= 45 then meet(w, true) end
    S.note(k and S.F(L('Ночь под крышей: {1}.', 'A night under a roof: {1}.'), V.spotName(k)) or tent and T(NIGHT[turn('night', #NIGHT)])
      or L('Ночь под небом. Звёзды хорошие, земля нет.', 'A night under the sky. The stars were good, the ground was not.'))
  end
  S.save()
end

-- ---------------------------------------------------------------- the screens
local function lines(out, s, most) for _, l in ipairs(U.wrap(s, 16, 448)) do if #out < most then out[#out + 1] = l end end end
function V.name(i)
  local id = W.owner(i)
  if id then return Town.name(S.st.towns[id]) end
  local k = V.found(i)
  return k and V.spotName(k) or T(LAND[W.raw(i)] or LAND.p)
end
local function picture(g)
  local st, h, w = S.st, S.st.hero, here()
  M.big, M.center, M.pin, M.sel = false, w.at, w.at, w.to ~= w.at and w.to or nil
  M.quick, M.low = not M.layered(), 428
  local ok, err = pcall(M.draw, g)
  M.quick, M.low = false, nil
  if not ok then error(err, 0) end
  if not w.ev then U.hit(0, 82, 480, 344, function(x, y) local i = M.hexAt(x, y); if i then V.aim(i) end end) end
  U.paper(0, 428, 480, 277); U.fill(0, 428, 480, 3)
  local town = W.owner(w.at)
  local tent = h.things and h.things[7]
  U.bold(16, 434, U.pick(448, 18, V.name(w.at) .. ' · ' .. T(R.SKY[wx(w.at)])), 18)
  U.text(16, 456, U.pick(448, 15, L('Еды: ', 'Food: ') .. h.stock .. ' · ' .. (tent and L('палатка с собой', 'you have a tent') or L('палатки нет', 'no tent')) .. ' · ' .. L('до города ', 'to town ') .. S.F(L('{1} км', '{1} km'), V.far(w.at) * W.KM),
    L('Еды: ', 'Food: ') .. h.stock .. ' · ' .. (tent and L('палатка с собой', 'you have a tent') or L('палатки нет', 'no tent'))), 15)
  g:line(14, 476, 466, 476)
  local out = {}
  if w.ev then
    local e = EV:get(w.ev)
    if S.said then lines(out, S.said, 2) end
    lines(out, T(e[2]), 6)
    for k = 1, #out do U.text(16, 481 + (k - 1) * U.step(20, #out, 120), out[k], 16) end
    for k = 1, 2 do U.btn(8, 700 - (3 - k) * 48, 464, 42, T(e[k + 2][1]), function() V.answer(k) end) end
    return
  end
  if S.said then lines(out, S.said, 4)
  else
    lines(out, town and L('Коснитесь клетки на карте, куда хотите дойти. Можно без дорог: в поле, в лес, к воде.', 'Tap a square of the map to go to. No road is needed: a field, a wood, the water.')
      or L('Здесь можно встать лагерем. Другая клетка на карте сменит цель.', 'You can camp here. Another square of the map changes the goal.'), 3)
    if not tent and not roof(w.at) then lines(out, L('Без палатки ночь отнимет здоровье.', 'Without a tent a night costs health.'), 4) end
  end
  for k = 1, #out do U.text(16, 481 + (k - 1) * 18, out[k], 16) end
  local path, mins = V.path(w.at, w.to)
  local go = path and #path > 0
  U.btn(8, 556, 304, 46, go and U.pick(290, 16, S.F(L('Идти: {1} · {2}', 'Go: {1} · {2}'), V.name(w.to), S.span(mins)), L('Идти · ', 'Go · ') .. S.span(mins)) or L('Выберите цель на карте', 'Choose a goal on the map'), go and V.walk or function() end, go)
  U.btn(316, 556, 156, 46, town and L('Остаться', 'Stay') or L('В город', 'To town'), town and V.stay or V.back)
  if town then return end
  local B = {}
  for _, k in ipairs(V.acts(w)) do B[#B + 1] = { T(ACT:get(k)[2]), function() V.act(k) end } end
  while #B < 3 do B[#B + 1] = false end
  B[4], B[5] = { L('Привал · 1 ч', 'Rest · 1 h'), V.rest }, { L('Ночлег', 'Night'), V.night }
  B[6] = { L('Находки', 'Places found'), U.link('wild') }
  for k, b in ipairs(B) do if b then U.btn(8 + (k - 1) % 3 * 156, 606 + (k - 1) // 3 * 49, 152, 45, b[1], b[2]) end end
end
local way = scr.way
scr.way = function(...)
  if here() then return { { 'img', 0, picture } } end
  return way(...)
end
-- what was found in this world, by this hero and by those before him
scr.wild = function()
  local b = { { 'h', L('Дикие места', 'Wild places') } }
  local rows, st = {}, S.st
  for i, day in pairs(st.wild and st.wild.found or {}) do rows[#rows + 1] = { day, i } end
  table.sort(rows, function(x, y) if x[1] ~= y[1] then return x[1] < y[1] end return x[2] < y[2] end)
  if #rows == 0 then b[2] = { 't', L('Пока ничего не найдено. Избушки, пещеры и старые мельницы стоят в стороне от дорог.', 'Nothing has been found yet. Huts, caves and old mills stand away from the roads.') } end
  for _, r in ipairs(rows) do
    local k = V.spot(r[2])
    if k then
      local s = SPOT:get(k)
      b[#b + 1] = { 's', T(s[2]) .. ' · ' .. S.st.y0 + r[1] // 336 .. (s[5] and ' · ' .. L('можно ночевать', 'a roof for the night') or '') }
    end
  end
  b[#b + 1] = { 'gap', 8 }
  b[#b + 1] = { 't', L('На карте коснитесь любой клетки суши и нажмите «В поход». Идти можно без дорог, но лес и горы медленнее. Рыба ловится у воды круглый год, ягоды с июня по август, грибы с июля по октябрь.',
    'Tap any land square on the map and press "Set off". You can walk without roads, but woods and mountains are slower. Fish bite by the water all year, berries from June to August, mushrooms from July to October.') }
  b[#b + 1] = { 't', L('Пока вас нет, смены пропадают. С палаткой ночь проходит спокойно, без неё страдает здоровье.', 'While you are away, shifts are missed. A night in a tent is quiet, without one your health suffers.') }
  return b
end
