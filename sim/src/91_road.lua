-- The road (src/08_transit.lua, src/45_way.lua): the ticket office, a lift, one's own way square by square with the
-- people of the road, the border between two countries, and the journey by ticket shown passing over the map.
-- The hero always belongs to a town: on the way he is between two towns of one road (S.st.way: the road, the
-- square on it, the direction) and comes to the next town through the act `go`, as every arrival does.
-- For other modules: S.Road.start('foot' | 'ride', town), S.Road.travel(town, minutes, strength, picture),
-- S.Road.wheels() (the vehicle the hero has here: S.Things.ride() or hero.ride = { kind = 'car' | 'cart' | 'boat',
-- cond = 0..10, fuel, tank, name = pair, mins = minutes a square, town }); S.Law.wanted(nat), S.Law.border(nat, town).
local S = Sim
local L, W, Town, Hero, A, U, M, hash, clamp = S.L, S.W, S.Town, S.Hero, S.A, S.U, S.Map, S.hash, S.clamp
local scr, min, max = U.screens, math.min, math.max
local RATE = S.Story and S.Story.RATE or 40
local R = {}
S.Road = R
local film, tab = nil, 1
Hero.CAUSE.road = {'дорога','the road'}
local function T(v) if type(v) == 'table' then return L(v[1], v[2]) end return L(v) end
local function sums(s) return (s:gsub('%$(%d+)', function(n) return S.money(tonumber(n) * RATE) end)) end
local function say(s) S.note(s); return false end
-- what is going on: the film of a journey made, or the way being made; nil when the hero is simply in a town
local function on()
  local st = S.st
  if film and film.st ~= st then film = nil end
  local h = st and st.hero
  if not h or h.dead then return end
  if st.way and (h.jail or h.army) then st.way = nil end
  return film or st.way
end
-- a mini-game, or what the hero's hands and luck make of it: done gets 0..100
local function game(id, args, done)
  local G = S.Games
  if G and G[id] then return G[id](args, done) end
  done(clamp(45 + Hero.q(3) * 9 + Hero.q(6) * 5 + S.rnd(40) - 20, 0, 100))
end
function R.wheels()
  local h = S.st.hero
  local v = S.Things and S.Things.vehicle and S.Things.vehicle() or h.ride
  if type(v) == 'table' and (v.town == nil or v.town == h.town) then return v end
end
local ride = R.wheels
local function vname(v) return v.name and T(v.name) or v.kind == 'car' and L('Автомобиль','Automobile') or v.kind == 'cart' and L('Повозка','Cart') or L('Лодка','Boat') end
local function wanted(nat) local Lw = S.Law; return Lw and Lw.wanted and Lw.wanted(nat) end

-- ---------------------------------------------------------------- what may happen on the road
-- effects: t minutes, e energy, h health, c dollars, s food, st nerves, m mood, r food in store, k condition of the vehicle, hurt an injury, rob a share of the purse
-- an option: { label, effects, text } or { label, effects, text, { quality, percent }, effects if it fails, text if it fails }
-- 1..10 on foot, 11..18 on wheels
local EV = S.data({
    { {'[1940:Телега догнала вас. Возница|Грузовик догнал вас. Водитель] двигается: «Садись, всё равно молчать скучно».','A [1940:cart|lorry] has caught up with you. The [1940:carter|driver] moves over: "Get in, it is dull to be silent alone."'}, { {'Сесть','Get in'}, { t = -20, e = 8, m = 5 }, {'Он молчал всю дорогу. Но не один.','He was silent all the way. But not alone.'} }, { {'Пройтись самому','Walk on'}, { m = 2 }, {'[1940:Телега скрылась|Грузовик скрылся] за поворотом. Через час вы [1940:её|его] обогнали.','The [1940:cart|lorry] went round the bend. An hour later you overtook it.'} } },
    { {'Мостик через ручей провалился. Осталась одна доска и чья-то надпись «держит».','The footbridge has fallen in. One plank is left and a note: "it holds".'}, { {'По доске','Across the plank'}, {}, {'Держит. Автор надписи знал, что писал.','It holds. Whoever wrote it knew.'}, { 3, 62 }, { h = -4, st = 5, t = 20 }, {'Держала. До вас. Вы сушитесь и думаете об авторе.','It did hold. Until you. You are drying and thinking of the author.'} }, { {'Искать брод','Look for a ford'}, { t = 40, e = -5 }, {'Брод нашла корова. Вы шли за ней.','A cow found the ford. You followed her.'} } },
    { {'Навстречу двое. Идут слишком дружно и смотрят на вашу сумку.','Two men come towards you. They walk too much in step and look at your bag.'}, { {'Идти прямо и смотреть в глаза','Walk straight and look them in the eye'}, { m = 6 }, {'Они вспомнили, что им в другую сторону.','They remembered they were going the other way.'}, { 5, 50 }, { rob = 30, st = 12 }, {'Глаза им понравились. Кошелёк больше.','They liked your eyes. They liked the purse better.'} }, { {'Бежать через поле','Run across the field'}, { e = -10, t = 15 }, {'Догонять по пахоте они не стали: сапоги новые.','They did not follow over ploughed land: their boots were new.'}, { 2, 68 }, { rob = 30, h = -5, e = -10 }, {'Догнали у второй борозды. Вернули шапку.','They caught you at the second furrow. They gave the hat back.'} } },
    { {'У дороги яблоня. Ничья, если не считать таблички «моя».','An apple tree by the road. Nobody\'s, apart from a sign "mine".'}, { {'Набрать в карманы','Fill your pockets'}, { s = 12, r = 1 }, {'Кислые. Зато много.','Sour. But plenty.'}, { 3, 70 }, { s = 6, h = -3, m = -3 }, {'Табличка не врала. У хозяина и собака есть.','The sign did not lie. The owner has a dog, too.'} }, { {'Пройти мимо','Pass by'}, { m = 3 }, {'Из-за дерева вас похвалили.','Somebody behind the tree praised you.'} } },
    { {'Туча легла на дорогу, и первая капля попала точно за воротник.','A cloud lay down on the road, and the first drop went right down your collar.'}, { {'Переждать под деревом','Wait under a tree'}, { t = 45, e = 4 }, {'Под деревом уже стояли заяц и почтальон. Подвинулись.','A hare and a postman were there already. They moved over.'} }, { {'Идти, не сахарный','Walk on, you are not sugar'}, { h = -4, st = 3 }, {'Не сахарный. Но размокли.','Not sugar. Yet you got soft.'} } },
    { {'Старушка несёт две корзины и делает вид, что ей легко.','An old woman carries two baskets and pretends they are light.'}, { {'Понести','Carry them'}, { t = 25, e = -6, s = 25, m = 8 }, {'В корзинах были кирпичи. Накормила пирогом, тоже увесистым.','There were bricks in the baskets. She gave you a pie, just as weighty.'} }, { {'Поздороваться','Say hello'}, {}, {'«Здоровья вам», сказала она с упрёком.','"Good health to you," she said with reproach.'} } },
    { {'Следы на дороге свежие и с когтями. Кусты впереди притихли.','Fresh tracks on the road, with claws. The bushes ahead went quiet.'}, { {'Громко петь','Sing loudly'}, { m = 5 }, {'Кусты ушли. Слух у них оказался хороший.','The bushes left. Their ear was good.'}, { 5, 64 }, { h = -10, st = 12, hurt = 1 }, {'Песня не понравилась. Отбились палкой.','The song was not liked. You fought it off with a stick.'} }, { {'Обойти полем','Go round by the field'}, { t = 35, e = -6 }, {'В поле было спокойно, и следов там было больше.','The field was calm, and had more tracks.'} } },
    { {'На камне сидит человек и чинит башмак. «Иду вокруг света, третий год до вашей области».','A man sits on a stone mending his shoe. "I am walking round the world, three years so far to this county."'}, { {'Поделиться едой','Share your food'}, { r = -1, m = 12, st = -8 }, {'Он отдал вам карту. На ней отмечены все колодцы и одна пекарня.','He gave you a map. It shows every well and one bakery.'} }, { {'Пожелать удачи','Wish him luck'}, { m = 3 }, {'Он записал пожелание. У него их целая тетрадь.','He wrote the wish down. He has a whole book of them.'} } },
    { {'В канаве лежит кошелёк. Красивый. Подозрительно сухой.','A purse lies in the ditch. A fine one. Suspiciously dry.'}, { {'Поднять','Pick it up'}, { c = 4, m = 4 }, {'Внутри деньги и записка «не трать на ерунду».','Money inside and a note: "do not waste it".'}, { 6, 60 }, { c = -3, st = 6 }, {'Верёвочка, смех в кустах. Заплатили мальчишкам за науку.','A string, laughter in the bushes. You paid the boys for the lesson.'} }, { {'Не трогать','Leave it'}, { m = 2 }, {'Кусты разочарованно вздохнули.','The bushes sighed, disappointed.'} } },
    { {'Развилка. Указатель повернули, и видно, что недавно.','A fork. The signpost has been turned, and not long ago.'}, { {'Идти по солнцу','Go by the sun'}, { m = 4 }, {'Солнце не подвело. Указатель вы поставили прямо.','The sun did not let you down. You set the sign straight.'}, { 4, 66 }, { t = 50, e = -8 }, {'Солнце зашло за тучу, а вы зашли в болото.','The sun went behind a cloud and you went into a bog.'} }, { {'Ждать прохожего','Wait for somebody'}, { t = 35, e = 3 }, {'Прохожий показал дорогу и спросил, кто повернул указатель.','A passer-by showed the way and asked who had turned the sign.'} } },
    { {'Гвоздь. Один на всю дорогу, и вы его нашли.','A nail. One on the whole road, and you found it.'}, { {'Остановиться и менять колесо','Stop and change the wheel'}, { t = 5, fix = 'wheel' }, {'Гвоздь вы оставили себе, чтобы не достался другим.','You kept the nail so nobody else would get it.'} }, { {'Доехать так','Go on as it is'}, { k = -2 }, {'Доехали. Колесо теперь с характером.','You got there. The wheel now has a character.'} } },
    { {'Стадо переходит дорогу. Пастух спит на последней корове.','A herd is crossing. The herdsman sleeps on the last cow.'}, { {'Ждать','Wait'}, { t = 25, m = 2 }, {'Прошло шестьдесят две. Одна вернулась посмотреть ещё раз.','Sixty-two went by. One came back for another look.'} }, { {'Протиснуться','Squeeze through'}, { t = 5 }, {'Прошли. Корова облизала стекло.','You got through. A cow licked the glass.'}, { 3, 58 }, { k = -1, t = 15, m = -3 }, {'Рога оставили автограф на крыле.','Horns left an autograph on the side.'} } },
    { {'У обочины голосует человек с виолончелью. Виолончель выше его.','A man with a cello thumbs a lift. The cello is taller than he is.'}, { {'Подвезти','Take him'}, { c = 2, m = 8, t = 8 }, {'Он играл всю дорогу. На ухабах выходило лучше.','He played all the way. It came out better on the bumps.'}, { 6, 78 }, { rob = 25, st = 10 }, {'В футляре было ружьё. И очень вежливая просьба.','There was a gun in the case. And a very polite request.'} }, { {'Мимо','Drive past'}, { m = -2 }, {'Виолончель проводила вас взглядом.','The cello watched you go.'} } },
    { {'Под капотом стук. Ровный, будто кто-то просится наружу.','A knocking under the seat. Even, as if somebody wants to get out.'}, { {'Остановиться и посмотреть','Stop and look'}, { t = 25, e = -4 }, {'Отвёртка прошлого хозяина. Искал, наверное.','The last owner\'s screwdriver. He must have looked for it.'} }, { {'Петь громче стука','Sing louder than the knock'}, { m = 3 }, {'На втором куплете стук сдался.','At the second verse the knock gave up.'}, { 6, 50 }, { k = -2, t = 20 }, {'На втором куплете отвалилось.','At the second verse it fell off.'} } },
    { {'Дорогу размыло. Мужики с лошадью уже ждут и даже не скрывают.','The road is washed out. Some men with a horse are waiting and do not even hide it.'}, { {'Заплатить и проехать · $2','Pay and pass · $2'}, { c = -2, t = 10 }, {'Вытянули. Лошадь получила долю.','They pulled you through. The horse got its share.'} }, { {'С разгона','At full speed'}, { m = 6 }, {'Пролетели. Мужики аплодировали, лошадь нет.','You flew over. The men clapped, the horse did not.'}, { 3, 48 }, { k = -2, c = -3, t = 40 }, {'Сели посередине. Цена выросла.','You stuck halfway. The price went up.'} } },
    { {'Из тумана выехал встречный. Он едет посередине и, кажется, читает.','Someone comes out of the mist. He drives in the middle and seems to be reading.'}, { {'Сигналить и держаться края','Sound the horn and keep to the side'}, { st = 3 }, {'Разошлись. Он помахал книгой.','You passed each other. He waved the book.'}, { 3, 74 }, { k = -2, h = -8, hurt = 1 }, {'Книга оказалась интереснее. Вы в кювете.','The book was more interesting. You are in the ditch.'} }, { {'Встать и переждать','Stop and let him by'}, { t = 10 }, {'Он остановился рядом и дочитал главу.','He stopped beside you and finished the chapter.'} } },
    { {'Мальчишки продают воду у колодца, который бесплатный.','Some boys sell water at a well that is free.'}, { {'Купить · $1','Buy · $1'}, { c = -1, m = 6, st = -4 }, {'К воде прилагался совет: за холмом яма. Не соврали.','Advice came with it: a pit beyond the hill. They did not lie.'} }, { {'Набрать самому','Draw it yourself'}, { t = 5 }, {'Ведро было тоже их. Договорились.','The bucket was theirs, too. You came to terms.'} } },
    { {'У моста стоит человек в фуражке и берёт сбор. Фуражка от другой формы.','A man in a cap takes a toll at the bridge. The cap belongs to another uniform.'}, { {'Заплатить · $2','Pay · $2'}, { c = -2 }, {'Он выписал квитанцию. На обороте чужая контрольная.','He wrote a receipt. On the back was somebody\'s school test.'} }, { {'Попросить документы','Ask for his papers'}, { m = 8 }, {'Документов не было. Мост открылся сам.','He had none. The bridge opened by itself.'}, { 5, 60 }, { c = -4, st = 5 }, {'Документы были. Со штрафом вышло дороже.','He had them. With the fine it cost more.'} } },
})
local PARCEL = { {'банка с чем-то живым','a jar with something alive'}, {'письмо с тремя печатями','a letter with three seals'}, {'торт, который нельзя наклонять','a cake that must not be tilted'}, {'очки для чьей-то бабушки','spectacles for somebody\'s granny'}, {'скрипка без футляра','a violin without a case'} }
local function apply(w, x)
  local st, h = S.st, S.st.hero
  local s = ''
  if x.t then st.min = clamp(st.min + x.t, 0, S.DAY - 1); w.road = w.road + x.t end
  -- the one applier of 42_self; the road's pages write their keys short
  S.Self.apply(x, { as = { e = 'energy', h = 'health', s = 'food', m = 'mood', st = 'stress', c = 'cash', r = 'stock', t = '_', k = '_' }, why = 'road', from = 'world', pay = 'road', floor = 3 })
  if x.rob then
    local n = min(h.cash, h.cash * x.rob // 100 + RATE)
    if n > 0 then S.pay('hero', { h.town, 'folk' }, n, 'road'); s = ' ' .. L('Потеряно ', 'Lost ') .. S.money(n) .. '.' end
  end
  local v = w.m == 'ride' and ride()
  if v and x.k then v.cond = max(0, v.cond + x.k) end
  if v and x.fix then st.min = min(S.DAY - 1, st.min + 25) end
  if x.hurt then Hero.fx({ health = -4 }, 'road'); s = s .. ' ' .. L('Случай в дороге.', 'An accident on the road.') end
  if h.health < 3 then h.health = 3 end
  return s
end
-- what the numbers were, in words one can count
local function tally(x)
  local s = {}
  local function w(v, name) if v and v ~= 0 then s[#s + 1] = S.T(name) .. ' ' .. (v > 0 and '+' or '') .. v end end
  w(x.t, {'минут', 'minutes'}); w(x.e, {'бодрость', 'energy'}); w(x.h, {'здоровье', 'health'}); w(x.s, {'сытость', 'food'})
  if x.c then s[#s + 1] = (x.c > 0 and '+' or '') .. S.money(x.c * RATE) end
  w(x.r, {'еда в запасе', 'food in store'}); w(x.k, {'состояние машины', 'vehicle'})
  return s[1] and ' (' .. table.concat(s, ', ') .. ')' or ''
end

-- ---------------------------------------------------------------- one's own way
local function leg(w) return S.st.roads[w.r] end
local function cell(w) return w.at or leg(w)[5][w.i] end -- w.at: a walk over the wild land (91_wild)
local function last(w) return w.d == 1 and #leg(w)[5] or 1 end
local function inTown(w) return W.owner(cell(w)) == S.st.hero.town end
local function left(w) return math.abs(last(w) - w.i) + w.rest end
-- the next road of the way: from the town the hero is in towards the goal
local function setLeg(w)
  local h = S.st.hero
  local path = W.route(h.town, w.to, 'foot')
  local r = path and path.legs[1]
  if not r then return false end
  for k, q in ipairs(S.st.roads) do if q == r then w.r = k end end
  w.d = r[1] == h.town and 1 or -1
  w.i = w.d == 1 and 1 or #r[5]
  local km = 0
  for _, q in ipairs(path.legs) do km = km + q[3] end
  w.rest = (km - r[3]) // W.KM
  return true
end
-- The hero comes to the next town of a road: through the act `go` with a way of going that costs nothing here
-- (the time, the fare and the strength were taken already), so that everything hung on an arrival still happens
local ZERO = { per = 0, add = 0, fare = 0, tire = 0 }
local function arrive(to, id)
  local h = S.st.hero
  ZERO.id = id
  for _, r in ipairs(W.roadsOf(h.town)) do
    if r[1] == to or r[2] == to then A.by.go.run(h, Hero.town(), nil, { to = to, mode = ZERO }); return end
  end
  h.town = to; h.seen[to] = true
end
local function lookAt()
  M.center, M.sel, M.big = Hero.town().cells[1], nil, false
  M.pin = M.center
end
-- The weather lies over the road in strips of three squares and can be seen ahead: 1 clear, rain, fog, snow, ice.
-- SLOW: time, ADD: risk, FAST: how much haste multiplies it (all in hundredths)
local WX = { {'ясно','clear'}, {'дождь','rain'}, {'туман','fog'}, {'снег','snow'}, {'гололёд','ice'} }
local SLOW, ADD, FAST = { 100, 110, 115, 130, 120 }, { 0, 4, 6, 8, 11 }, { 140, 230, 270, 290, 380 }
local function wx(w, i)
  local r = hash(S.st.seed, S.st.day, w.r, (i or w.i) // 3) % 10
  if r < 6 then return 1 end
  if S.winter() then return r < 8 and 4 or r == 8 and 5 or 3 end
  return r < 9 and 2 or 3
end
-- "rain for 2 squares, then clear"
local function ahead(w)
  local i, e = w.i + w.d, last(w)
  local k, n = wx(w, i), 0
  while (e - i) * w.d >= 0 and wx(w, i) == k do n = n + 1; i = i + w.d end
  return T(WX[k]) .. L(', клеток: ', ', squares: ') .. max(1, n) .. ((e - i) * w.d >= 0 and L(', потом ', ', then ') .. T(WX[wx(w, i)]) or L(', и до самого конца', ', to the very end'))
end
-- the next square: minutes, strength, the risk of a breakdown or a fall and the fuel, for a pace
-- (1 usual, 2 fast; a vehicle also has 3, slow)
local function plan(w, k)
  local nxt = leg(w)[5][w.i + w.d]
  local sky = wx(w, w.i + w.d)
  local c = W.raw(nxt)
  local hilly = c == 'h' or c == 'H' or c == 'm'
  local v = w.m == 'ride' and ride()
  if not v then
    local mins = (hilly and 100 or c == 'f' and 85 or 75) * SLOW[sky] // 100
    local e = Hero.tire(sky == 4 and 3 or 2, true)
    if k == 2 then return mins * 7 // 10, max(1, e * 3 // 2), 3 + (hilly and 4 or 0) + ADD[sky], 0 end
    return mins, e, sky == 5 and 3 or 0, 0
  end
  local car = v.kind == 'car'
  local mins = (v.mins or car and 12 or 30) * (k == 2 and 75 or k == 3 and 130 or 100) // 100 * SLOW[sky] // 100
  local risk = 2 + ADD[sky] // 2
  risk = (k == 2 and risk * (80 + FAST[sky]) // 100 or k == 3 and risk * 4 // 10 or risk) + (v.cond < 4 and 4 or 0)
  return mins, k == 2 and 2 or 1, risk, car and (k == 2 and 2 or 1) or 0
end
local function finish(w, why)
  local st, h = S.st, S.st.hero
  st.way = nil
  local j = w.job
  if j and h.town == j[5] then
    local late = w.road - j[2]
    local n = late <= 0 and j[1] or late <= 60 and j[1] // 2 or 0
    n = clamp(n, 0, max(0, st.towns[j[4]].folk))
    if n > 0 then S.pay({ j[4], 'folk' }, 'hero', n, 'parcel') end
    why = (why and why .. ' ' or '') .. (n == 0 and L('Посылка опоздала так, что её уже не ждали. Не заплатили.', 'The parcel was so late that nobody waited for it. No pay.')
      or late > 0 and L('Посылка опоздала. Заплатили половину: ', 'The parcel was late. They paid half: ') .. S.money(n) .. '.' or L('Посылка доехала в срок: ', 'The parcel came on time: ') .. S.money(n) .. '.')
  end
  lookAt()
  S.save()
  U.home('place')
  if why then S.note(why) end
end
-- taken at the border of a country that wants him: the law of that country decides the rest
local function seize(nat, town)
  local st, h = S.st, S.st.hero
  st.way, film = nil, nil
  if h.town ~= town then arrive(town, 'law') end
  lookAt()
  U.home('place')
  S.note(L('На границе вас узнали по описанию. Дальше вы поехали под конвоем.', 'At the border they knew you by the description. You went on under guard.'))
  local Lw = S.Law
  local f = Lw and (Lw.border or Lw.arrest)
  if f then f(nat, town)
  else
    local fine = min(h.cash, 50 * RATE)
    if fine > 0 then S.pay('hero', { town, 'gov' }, fine, 'fine') end
    Hero.fx({ mood = -20 })
    st.min = S.DAY - 1
    S.news({ 'Вас взяли на границе: {1}. Штраф {2} и день в участке.', 'You were taken at the border: {1}. A fine of {2} and a day at the station.' }, 0, W.natName(nat), S.money(fine))
  end
  S.save()
end
function R.start(m, to)
  local st, h = S.st, S.st.hero
  if on() or to == h.town then return false end
  if Hero.held(h) then return say(Hero.held(h)) end
  local v
  if m == 'ride' then
    v = ride()
    if not v or v.cond <= 0 then return say(L('Нет исправного транспорта рядом','No working vehicle here')) end
    if v.kind == 'boat' then return say(L('Лодка по дороге не ходит.', 'A boat does not go by road.')) end
    local no = S.Things and S.Things.unable and S.Things.unable()
    if no then return say(no) end
  end
  local w = { m = m, to = to, q = 0, sp = 1, road = 0 }
  if not setLeg(w) then return say(L('Маршрут недоступен','No route')) end
  st.way = w
  -- somebody asks to take a parcel along: there is a term, nights are not counted
  local n = left(w)
  if n >= 4 then w.ask = { n * 10 + S.rnd(2) * RATE, n * (v and (v.mins or v.kind == 'car' and 12 or 30) or 80) * 104 // 100 + 10, S.rnd(5), h.town, to } end
  U.home('way')
  return true
end
local function turnBack(w)
  w.d, w.to, w.rest, w.ask, w.ev = -w.d, S.st.hero.town, 0, nil, nil
  S.note(L('Вы повернули назад.', 'You have turned back.'))
end
function R.stop()
  local w = S.st.way
  if not w or w.ev then return end
  local v = w.m == 'ride' and ride()
  if inTown(w) then finish(w)
  elseif w.m == 'ride' and not (v and v.cond > 0 and (v.kind ~= 'car' or (v.fuel or 0) > 0)) then w.m = 'foot'; S.note(L('Дальше только пешком.', 'On foot from here.'))
  else turnBack(w) end
end
function R.go(k)
  local st, h, w = S.st, S.st.hero, S.st.way
  if not w or w.ev then return false end
  local v
  if w.m == 'ride' then
    v = ride()
    if not v or v.cond <= 0 then return say(L('Дальше не едет. Приехали, но не туда.', 'It goes no further. You have arrived, but not there.')) end
    if v.kind == 'car' and (v.fuel or 0) <= 0 then return say(L('Бак пуст. Машину можно оставить здесь и идти пешком, она подождёт.', 'The tank is empty. Leave the car here and walk on, it will wait.')) end
  end
  local nxt = leg(w)[5][w.i + w.d]
  local na, nb = W.nat(cell(w)), W.nat(nxt)
  if na ~= nb and na > 0 and nb > 0 and w.pass ~= nxt then w.ev = 'b'; return true end
  local mins, e, risk, fuel = plan(w, k)
  if st.min + mins > S.DAY then return say(L('Уже поздно. Нужен ночлег.', 'It is too late. You need a place for the night.')) end
  if h.energy - e < 5 then return say(L('Сил нет. Сделайте привал или заночуйте.', 'No strength left. Rest or stay for the night.')) end
  w.sp, w.ask = k, nil
  w.road = w.road + mins; st.min = st.min + mins
  h.energy = h.energy - e
  Hero.fx({ food = -(mins // 40) })
  w.i = w.i + w.d
  if v and fuel > 0 then v.fuel = max(0, (v.fuel or 0) - fuel) end
  local msg
  if risk > 0 and S.rnd(100) <= risk then
    if v then
      game('drive', { v = v, pace = k }, function(score)
        if score >= 50 then return end
        v.cond = max(0, v.cond - 2)
        S.note(v.cond == 0 and L('Дальше не едет. Приехали, но не туда.', 'It goes no further. You have arrived, but not there.')
          or v.kind == 'car' and L('Что-то хрустнуло и поехало отдельно.', 'Something crunched and went its own way.') or L('Ось скрипнула и просела.', 'The axle creaked and sagged.'))
      end)
    else Hero.fx({ health = -3 }, 'road'); if h.health < 3 then h.health = 3 end; msg = L('Спешка, камень, колено. Камень цел.', 'Haste, a stone, a knee. The stone is fine.') end
  end
  if w.i == last(w) then
    local r = leg(w)
    local town = w.d == 1 and r[2] or r[1]
    if town ~= h.town then arrive(town, v and v.kind or 'foot') end
    if v and v.town then v.town = h.town end
    if h.town == w.to or not setLeg(w) then finish(w, msg); return true end
    msg = (msg and msg .. ' ' or '') .. L('Вы вошли в город ', 'You have entered the town of ') .. Town.name(Hero.town()) .. '.'
  else
    -- somebody is met the sooner the longer nobody was
    w.q = w.q + 1
    if S.rnd(100) <= w.q * 9 + (st.min >= 840 and 8 or 0) then
      local n = v and 10 + S.rnd(8) or S.rnd(10)
      if n == w.last then n = v and 11 + (n - 10) % 8 or n % 10 + 1 end
      w.ev, w.last, w.q = n, n, 0
    end
  end
  if msg then S.note(msg) end
  return true
end
-- the way round a border post: how it looks to the hero, in words, and the chance behind the words
local function sneak(w)
  local c = W.raw(leg(w)[5][w.i + w.d])
  local n = clamp(50 + Hero.q(3) * 8 + Hero.q(6) * 5 + ((c == 'f' or c == 'H') and 12 or 0) - (S.winter() and 10 or 0), 10, 90)
  return n, n >= 65 and L('В обход: лес рядом, ноги лёгкие, должно получиться.', 'Round it: the wood is near, your feet are light, it should work.')
    or n >= 42 and L('В обход: как повезёт. Патрули ходят и там.', 'Round it: as luck will have it. Patrols walk there, too.')
    or L('В обход: место открытое, сноровки мало. Скорее всего заметят.', 'Round it: open ground and little skill. Most likely you will be seen.')
end
local function border(w, k)
  local st, h = S.st, S.st.hero
  local r = leg(w)
  local nxt = r[5][w.i + w.d]
  local nat, far = W.nat(nxt), w.d == 1 and r[2] or r[1]
  if k == 3 then return turnBack(w) end
  w.ev = nil
  if k == 1 then
    st.min = min(S.DAY - 1, st.min + 15)
    if wanted(nat) then return seize(nat, far) end
    w.pass = nxt
    return S.note(S.F(L('Застава. Бумаги посмотрели, вас тоже. «{1}. Проходите».', 'The post. They looked at the papers, and at you. "{1}. Pass on."'), W.natName(nat)))
  end
  st.min = min(S.DAY - 1, st.min + 100); w.road = w.road + 100
  Hero.fx({ energy = -8 })
  if S.rnd(100) <= sneak(w) then
    w.pass = nxt
    return S.note(L('Два часа канавами и кустами. Граница осталась за спиной и ничего не заметила.', 'Two hours of ditches and bushes. The border stayed behind and noticed nothing.'))
  end
  if wanted(nat) then return seize(nat, far) end
  local fine = min(h.cash, 5 * RATE)
  if fine > 0 then S.pay('hero', { far, 'gov' }, fine, 'fine') end
  w.pass = nxt
  S.note(S.F(L('Патруль вышел из тех же кустов. Бумаги оказались в порядке, а дорога нет: штраф {1}.', 'A patrol came out of the same bushes. The papers were in order, the path was not: a fine of {1}.'), S.money(fine)))
end
function R.answer(k)
  local w, h = S.st.way, S.st.hero
  if not w or not w.ev then return end
  if w.ev == 'b' then return border(w, k) end
  local o = EV:get(w.ev)[k + 1]
  local x = o[2]
  if (x.c or 0) < 0 and h.cash < -x.c * RATE then return say(L('Столько у вас нет.', 'You do not have that much.')) end
  if (x.r or 0) < 0 and h.stock < 1 then return say(L('Еды в запасе у вас нет.', 'You have no food in store.')) end
  local good = not o[4] or S.rnd(100) <= clamp(o[4][2] + Hero.q(o[4][1]) * 8, 8, 95)
  if not good then x = o[5] end
  w.ev = nil
  S.note(T(good and o[3] or o[6]) .. apply(w, x) .. tally(x))
end
function R.rest()
  local st, h, w = S.st, S.st.hero, S.st.way
  if not w or w.ev then return end
  if st.min >= 900 then return say(L('Поздно для привала, пора ночевать.', 'Too late for a rest, time to sleep.')) end
  if h.energy >= 96 and h.food > 60 then return say(L('Вы бодры и сыты.', 'You are fresh and fed.')) end
  local ate = h.food < 70 and h.stock > 0
  if ate then h.stock = h.stock - 1 end
  st.min = st.min + 60
  Hero.fx({ energy = 9, food = ate and 40 or 0, mood = 1 })
  S.note(ate and L('Костёр, паёк и час тишины.', 'A fire, a ration and an hour of quiet.') or L('Час на траве. Облако сверху было похоже на начальника.', 'An hour on the grass. A cloud looked like your boss.'))
end
function R.night()
  local st, h, w = S.st, S.st.hero, S.st.way
  if not w or w.ev then return end
  local v = w.m == 'ride' and ride()
  local s
  if inTown(w) and A.run(A.by.sleep_inn) then s = L('Ночь под крышей.', 'A night under a roof.')
  elseif v and v.kind == 'car' then Hero.night('friend'); s = L('Ночь на заднем сиденье. Вы теперь той же формы.', 'A night on the back seat. You now have its shape.')
  elseif h.things and h.things[7] then Hero.night('friend'); s = L('Ночь в палатке. Кто-то ходил вокруг и вздыхал.', 'A night in the tent. Somebody walked around it and sighed.')
  else Hero.night('street'); s = L('Ночь под небом. Звёзды хорошие, земля нет.', 'A night under the sky. The stars were good, the ground was not.') end
  if h.dead then S.forget(); U.home('dead'); return end
  w.q = min(w.q + 2, 6)
  if h.ill and h.ill.sev >= 2 then s = L('Вы слегли в дороге. Ищите врача в ближайшем городе.', 'You have fallen ill on the road. Find a doctor in the next town.') end
  S.save()
  S.note(s)
end
-- petrol and the garage in a town; on the road one mends with one's own parts
function R.service()
  local h, v, t = S.st.hero, ride(), Hero.town()
  if not v then return end
  local w = S.st.way
  local town = not w or inTown(w)
  local tank = v.tank or 20
  if v.kind == 'car' and (v.fuel or 0) < tank then
    if not town then return say(L('Бензин есть только в городах.', 'Petrol is sold only in towns.')) end
    if h.cash < 5 * RATE then return say(sums(L('Нужно $5 на топливо','Need $5 for fuel'))) end
    S.pay('hero', { t.id, 'biz' }, 5 * RATE, 'fuel'); v.fuel = tank
  elseif v.cond >= 9 then return say(L('Всё в порядке.', 'Everything is in order.'))
  elseif h.things and (h.things[9] or 0) > 0 then h.things[9] = h.things[9] > 1 and h.things[9] - 1 or nil; v.cond = min(10, v.cond + 4)
  elseif not town then return say(L('В дороге чинят своими запчастями, а их нет.', 'On the road you mend with your own parts, and you have none.'))
  else
    -- the garage's price, the same as on the vehicle's own page (81_things)
    local n = S.Things and S.Things.fixCost and S.Things.fixCost() or 14 * RATE
    if h.cash < n then return say(L('Нужны запчасти или ', 'Need parts or ') .. S.money(n)) end
    S.pay('hero', { t.id, 'biz' }, n, 'repair'); v.cond = min(10, v.cond + 4)
  end
  S.note(L('Готово, можно ехать.', 'Done, you can go.'))
end
-- on at the same pace until something needs a decision
function R.onward()
  local w = S.st.way
  if not w then return end
  for _ = 1, 40 do
    if not R.go(w.sp) or S.st.way ~= w or w.ev or S.said or inTown(w) or wx(w, w.i + w.d) ~= wx(w) then break end
  end
end

-- ---------------------------------------------------------------- tickets and lifts
-- how far every town is from here by road, or by rail only, and the last road of the way there; the roads of a
-- world never change, so it is counted once for a town
local RC = {}
S.on('begin', function() RC = {} end); S.on('clear', function() RC, film = {}, nil end) -- they remember the world
local function reach(rail)
  local st = S.st
  local from = st.hero.town
  local c = RC[rail and 2 or 1]
  if c and c.from == from and c.st == st then return c end
  c = { from = from, st = st, km = { [from] = 0 }, prev = {} }
  local km, done = c.km, {}
  while true do
    local at
    for id = 1, #st.towns do if km[id] and not done[id] and (not at or km[id] < km[at]) then at = id end end
    if not at then break end
    done[at] = true
    for _, r in ipairs(W.roadsOf(at)) do
      if not rail or r[4] == 1 then
        local nb = r[1] == at and r[2] or r[1]
        local d = km[at] + r[3]
        if not km[nb] or d < km[nb] then km[nb] = d; c.prev[nb] = r end
      end
    end
  end
  RC[rail and 2 or 1] = c
  return c
end
local function legsTo(c, to)
  local out, at = {}, to
  while at ~= c.from do local r = c.prev[at]; table.insert(out, 1, r); at = r[1] == at and r[2] or r[1] end
  return out
end
-- the kinds of ticket: the way of going, the building that sells it, the name, the picture of the film, a word
local TK = {
  { 'bus', 'depot', {'Междугородний рейс','Coach line'}, 'bus', {'Дешевле','Cheaper'} },
  { 'train', 'station', {'Пассажирский поезд','Passenger train'}, 'train', {'Быстрее по суше','Fastest overland'} },
  { 'ship', 'port', {'Пароход','Steamer'}, 'sea', {'По воде','By water'} },
  { 'air', nil, {'Авиарейс','Regional flight'}, 'plane', {'Быстрее всего','Fastest'} } }
-- a ticket of a kind to a town today: the fare, the minutes and the seats left (-1: rails but no passenger
-- station); nil when nothing of the kind goes there. A coach runs between bus stations, a train along the rails
-- between railway stations, a steamer between landing stages, a plane between big towns
local function ticket(k, to)
  local st = S.st
  local a, b = Hero.town(), st.towns[to]
  local km, mins, fare, seats
  if k == 1 then
    if S.year() < 1928 or not (Town.has(a, 'bus') and Town.has(b, 'bus')) then return end
    km = reach().km[to]
    if not km then return end
    mins, fare, seats = km * 2 + 20, km * 3, 6
  elseif k == 2 then
    km = reach(true).km[to]
    if not km then return end
    if not (Town.has(a, 'train') and Town.has(b, 'train')) then return 0, 0, -1 end
    mins, fare, seats = km + 30, km * 4, 8
  elseif k == 3 then
    if Town.count(a, 'port') == 0 or Town.count(b, 'port') == 0 then return end
    km = W.dist(a.cells[1], b.cells[1]) * W.KM
    mins, fare, seats = km * 3 + 40, km * 2, 6
  else
    km = W.dist(a.cells[1], b.cells[1]) * W.KM
    if S.year() < 1938 or km < 40 or Town.pop(a) < 1500 or Town.pop(b) < 1500 then return end
    mins, fare, seats = km // 4 + 45, max(18 * RATE, km * 8), 5
  end
  local n = hash(st.seed, st.day, a.id * 32 + to, k) % seats
  local free = k == 2 and S.Trade.pass(a.id,to)
  return free and 0 or S.Living.fare(S.px(max(3 * RATE, fare))), mins, k == 2 and n + 1 or n
end
R.ticket = ticket
-- who gets the fare: the owner of the building that sold the ticket
local function seller(t, kind)
  local want = kind and S.K.by[kind]
  for i = 1, #t.plots do
    local p = t.plots[i]
    if want and Town.kindOf(p) == want and Town.isOpen(t, i) then
      local o = Town.ownerOf(p)
      return o == 2 and 'hero' or { t.id, o == 1 and 'gov' or 'biz' }
    end
  end
  return { t.id, 'gov' }
end
-- The journey is made at once; the map then shows it square by square. legs: the roads it goes by, nil over
-- water or through the air. The border is where the papers are looked at
local function travel(to, mins, tire, id, pic, legs)
  local st, h = S.st, S.st.hero
  local from, m0 = h.town, st.min
  local nat, stop, n = W.natOf(Hero.town()), nil, 1
  if legs then
    for _, r in ipairs(legs) do
      local nb = r[1] == h.town and r[2] or r[1]
      local n2 = W.natOf(st.towns[nb])
      arrive(nb, id)
      n = n + #r[5] - 1
      if n2 ~= nat and wanted(n2) then stop = n2; break end
      nat = n2
    end
  else
    h.town = to; h.seen[to] = true
    n = W.dist(st.towns[from].cells[1], st.towns[to].cells[1]) + 1
    if W.natOf(st.towns[to]) ~= nat and wanted(W.natOf(st.towns[to])) then stop = W.natOf(st.towns[to]) end
  end
  h.energy = max(0, h.energy - tire)
  Hero.fx({ food = -(mins // 40) })
  if m0 + mins > S.DAY then
    Hero.night('inn')
    if h.dead then S.forget(); U.home('dead'); return end
    st.min = clamp(m0 + mins - S.DAY, 0, S.DAY - 60)
  else st.min = m0 + mins end
  if stop then return seize(stop, h.town) end
  lookAt()
  if n >= 3 then film = { st = st, m = pic, legs = legs, from = from, to = h.town, n = n, at = 1, step = (n + 13) // 14, t0 = m0, t1 = m0 + mins, nat = W.natOf(st.towns[from]) } end
  S.save()
  U.home('place')
  if h.prom then S.Secret.arrival() end
  S.note(S.F(L('Вы прибыли: {1}. Дорога заняла {2}.', 'You have arrived: {1}. The journey took {2}.'), Town.name(Hero.town()), S.span(mins)))
end
-- for other modules: a journey by road with its film (a business trip, a driver's run)
function R.travel(to, mins, tire, pic)
  if on() or not reach().km[to] or to == S.st.hero.town then return false end
  travel(to, mins, tire or 0, pic or 'bus', pic or 'bus', legsTo(reach(), to))
  return true
end
function R.buy(k, to)
  local st, h = S.st, S.st.hero
  if on() then return end
  if Hero.held(h) then return say(Hero.held(h)) end
  local fare, mins, seats = ticket(k, to)
  if not fare or seats <= 0 then return say(L('Мест на сегодня нет','Sold out for today')) end
  local night = st.min + mins > S.DAY
  if night and (k == 4 or mins > S.DAY) then return say(L('Сегодня уже не успеть. Выходите с утра.', 'Too late today. Set out in the morning.')) end
  if night then fare = fare + 4 * RATE end
  if h.cash < fare then return say(L('Не хватает денег на билет','Not enough cash for ticket')) end
  local tire = Hero.tire(clamp(mins // 60, 2, 16))
  if h.energy < tire then return say(L('Нет сил на такую дорогу.', 'No strength for such a journey.')) end
  -- a flight is now and then called off for the weather, and the money is given back
  if k == 4 and S.rnd(100) <= 10 then
    st.min = min(S.DAY - 1, st.min + 60)
    return say(L('Рейс отменён из-за погоды — деньги за билет возвращены полностью!', 'Flight cancelled due to weather — ticket refunded in full!'))
  end
  local acc = seller(Hero.town(), TK[k][2])
  if acc ~= 'hero' then S.pay('hero', acc, fare, 'fare') end
  travel(to, mins, tire, TK[k][1], TK[k][4], k <= 2 and legsTo(reach(k == 2), to) or nil)
end
-- A lift: one try an hour, the same answer however often one looks. Answers whether somebody stopped, what to
-- say, where he goes and how busy the road is
local function lift(to)
  local st, t = S.st, Hero.town()
  local roads = W.roadsOf(t.id)
  if #roads == 0 then return false, L('Здесь нет проезжей дороги для попуток.', 'No road traffic here for hitchhiking.') end
  if st.min >= 900 then return false, L('Ночью на трассе никого. Лучше найти ночлег.', 'Nobody drives at night. Find a place to sleep.') end
  local y = S.year()
  local chance = clamp((y < 1925 and 18 or y < 1950 and 34 or y < 1990 and 52 or 36) + min(3, #roads) * 10 + Hero.q(5) * 6, 5, 85)
  local r = hash(st.seed, st.day * 16 + st.min // 60, t.id, 911)
  if r % 100 >= chance then return false, L('За этот час никто не остановился (можно подождать следующий час).', 'No one stopped this hour (wait 1h to try again).'), nil, chance end
  -- the town picked on the map is the first wish, otherwise wherever the driver goes
  local path = to and to ~= t.id and W.route(t.id, to, 'foot')
  local road = path and path.legs[1] or roads[r // 100 % #roads + 1]
  local dest = road[1] == t.id and road[2] or road[1]
  return true, L('Остановился водитель, ему по пути: ', 'Driver offered a lift to ') .. Town.name(st.towns[dest]), road, chance
end
function R.lift(to)
  local st, h = S.st, S.st.hero
  if on() then return end
  if Hero.held(h) then return say(Hero.held(h)) end
  local ok, _, road = lift(to)
  if not ok then return end
  local mins = road[3] * (S.year() < 1925 and 6 or 2) + 10
  if st.min + mins > S.DAY then return say(L('Сегодня уже не успеть. Выходите с утра.', 'Too late today. Set out in the morning.')) end
  travel(road[1] == h.town and road[2] or road[1], mins, Hero.tire(max(1, road[3] // 10)), 'cart', 'lorry', { road })
end

-- ---------------------------------------------------------------- the film
local function filmCell(f, k)
  local st = S.st
  if f.legs then
    local at, n = f.from, k - 1
    for _, r in ipairs(f.legs) do
      local p = r[5]
      local fwd = r[1] == at
      if n <= #p - 1 then return fwd and p[1 + n] or p[#p - n] end
      n = n - (#p - 1); at = fwd and r[2] or r[1]
    end
    return st.towns[f.to].cells[1]
  end
  local x1, y1 = W.xy(st.towns[f.from].cells[1])
  local x2, y2 = W.xy(st.towns[f.to].cells[1])
  local d = f.n - 1
  return W.idx((x1 * (d - k + 1) + x2 * (k - 1) + d // 2) // d, (y1 * (d - k + 1) + y2 * (k - 1) + d // 2) // d)
end
local function land()
  film = nil
  lookAt()
  U.home('place')
  S.Story.tick(); S.Scene.tick()
end
-- The hero is in the new town from the moment he pays, and the film only shows the way there. What waits for him in that
-- town, a chapter of a story or a page, comes after the film: before it a meeting was shown first and then the road to it
local chapter, page = S.Story.tick, S.Scene.tick
function S.Story.tick() if not (on() and film) then return chapter() end end
function S.Scene.tick() if not (on() and film) then return page() end end
function R.tick()
  local f = film
  if not f then return end
  f.at = f.at + f.step
  if f.at >= f.n then land() end
end
-- The map of a film stands still: the reader renews the whole screen at every page, and what does not change does not
-- flicker. A short way is shown on the detailed map, a longer one on the map of the world; the map is made once.
local function still(f)
  if f.shot then return f.shot end
  local list, xy = {}, {}
  local x0, y0, x1, y1 = 999, 999, 0, 0
  for k = 1, f.n do
    list[k] = filmCell(f, k)
    local a, b = W.xy(list[k])
    x0, y0, x1, y1 = min(x0, a), min(y0, b), max(x1, a), max(y1, b)
  end
  local mid, big = W.idx((x0 + x1) // 2, (y0 + y1) // 2), false
  for _, c in ipairs(list) do
    local x, y = M.spot(c, false, mid)
    if x < 40 or x > 440 or y < 112 or y > 526 then big = true; break end
  end
  for k, c in ipairs(list) do xy[k * 2 - 1], xy[k * 2] = M.spot(c, big, mid) end
  f.xy, f.shot = xy, { big = big, center = mid, sel = S.st.towns[f.to].cells[1], from = list[1] }
  return f.shot
end
-- the map's own calls, made with the film's view
local function filmed(f, fn, ...)
  M.shot = still(f)
  local ok, err = pcall(fn, ...)
  M.shot = nil
  if not ok then error(err, 0) end
end
-- the picture of the map is long work: step by step, between two frames
U.heavy.way = function()
  local f = on() and film
  if not f then
    -- one's own way: on layers the map goes along with the hero; elsewhere it is lines (M.quick), made as it is drawn
    local w = S.st and S.st.way
    if not w or not M.layered() then return end
    M.big, M.center, M.pin = false, cell(w), cell(w)
    local step, how = M.next()
    if step then return step, L('Рисую карту…', 'Drawing the map…'), how end
    return
  end
  if not M.able() then return end
  local step, how
  filmed(f, function() step, how = M.next() end)
  if step then return function() filmed(f, step) end, L('Рисую карту…', 'Drawing the map…'), how end
end
-- the pages of the film turn by themselves where the reader has a clock for it
local function turn(f)
  if f.wait or f.hand then return end
  -- no black flash in the middle of the journey: the screen is cleaned after it
  if ctx and ctx.defer_full_refresh then pcall(function() ctx:defer_full_refresh(2500) end) end
  local ok, r, e = pcall(function() return ctx:after(450, function()
    f.wait = nil
    local top = U.stack[#U.stack]
    if film ~= f or not top or top[1] ~= 'way' then return end
    R.tick(); U.redraw()
  end) end)
  if ok and r ~= false and not e then f.wait = true else f.hand = true end
end

-- ---------------------------------------------------------------- the screens
-- strokes of the weather over the map
local function paint(g, k)
  local row = 0
  for y = 100, 410, k == 3 and 22 or 40 do
    row = row + 1
    for x = 14 + row * 23 % 46, 466, (k == 3 or k == 4) and 116 or 58 do
      if k == 2 then g:line(x, y, x - 6, y + 13)
      elseif k == 3 then g:line(x, y, min(474, x + 70), y)
      elseif k == 4 then g:line(x - 4, y, x + 4, y); g:line(x, y - 4, x, y + 4)
      else g:polyline({ x - 5, y + 3, x, y - 4, x + 5, y + 3, x - 5, y + 3 }) end
    end
  end
end
local function lines(out, s, most)
  for _, l in ipairs(U.wrap(s, 16, 448)) do if #out < most then out[#out + 1] = l end end
end
local SEE = { {'За окном идут столбы, и все в обратную сторону.','Poles walk past the window, all of them the other way.'}, {'Сосед раскладывает еду так, будто ехать неделю.','Your neighbour lays out food as if for a week.'}, {'На переезде кто-то машет всем сразу.','At a crossing somebody waves to everyone at once.'}, {'Дорога повернула, и солнце пересело на другую сторону.','The road turned and the sun changed seats.'},
  {'Внизу поля, похожие на одеяло, которое шили разные люди.','Below lie fields like a quilt sewn by different people.'}, {'Облако впереди обошли. Оно обиделось.','You went round a cloud. It took offence.'}, {'Стюардесса раздаёт леденцы и спокойствие.','The stewardess hands out sweets and calm.'},
  {'Берег отходит медленно, будто ему тоже жаль.','The shore moves off slowly, as if it were sorry, too.'}, {'Чайки проверяют билеты у всех, кто ест.','The gulls check the tickets of everyone who eats.'}, {'На палубе спорят, где север. Капитан не вмешивается.','On deck they argue where north is. The captain keeps out of it.'} }
-- the hero's way of going in a plate over the map, its foot at the point
local function plate(g, pic, x, y, top)
  x, top = clamp(x, 34, 446), min(top, max(22, y - 84))
  y = max(y, 84 + top) -- not over the head of the screen
  U.paper(x - 30, y - top, 60, top + 16); g:rect(x - 30, y - top, 60, top + 16); g:rect(x - 29, y - top + 1, 58, top + 14)
  M.pic(g, pic, x, y - 2)
end
-- a page of the film: only the plate, the way behind it and the words change
local function filmPage(g, f)
  local st = S.st
  local at = min(f.at, f.n)
  local c = filmCell(f, at)
  M.low = 556
  filmed(f, M.draw, g)
  M.low = nil
  local xy, big = f.xy, f.shot.big
  local x, y = xy[at * 2 - 1], xy[at * 2]
  for k = 1, at do
    local r = big and 2 or 4
    U.paper(xy[k * 2 - 1] - r - 1, xy[k * 2] - r - 1, r * 2 + 3, r * 2 + 3)
    U.fill(xy[k * 2 - 1] - r, xy[k * 2] - r, r * 2 + 1, r * 2 + 1)
  end
  if big then plate(g, f.m, x, y < 140 and y + 50 or y - 22, 22) else plate(g, f.m, x, y, W.owner(c) and 46 or 22) end
  U.paper(0, 556, 480, 149); U.fill(0, 556, 480, 3)
  local part = (at - 1) * 100 // (f.n - 1)
  local hr = (f.t0 + (f.t1 - f.t0) * part // 100) // 60 % 16 + 6
  local s = L('примерно ', 'about ') .. string.format('%02d:00', hr)
  U.bold(16, 563, Town.name(st.towns[f.from]) .. ' - ' .. Town.name(st.towns[f.to]), 18)
  U.text(464 - U.width(s, 16), 565, s, 16)
  g:rect(16, 590, 448, 14)
  if part > 0 then U.fill(19, 593, 442 * part // 100, 8) end
  local k = f.m == 'plane' and 5 or f.m == 'sea' and 8 or 1
  s = T(SEE[k + part * (k == 1 and 4 or 3) // 101])
  local nat = W.nat(c)
  if nat > 0 and nat ~= f.nat then s = S.F(L('Граница: {1}. Бумаги посмотрели и вернули.', 'The border: {1}. The papers were looked at and given back.'), W.natName(nat)) end
  local out = {}
  lines(out, s, 2)
  for n = 1, #out do U.text(16, 609 + (n - 1) * U.step(20, #out, 44), out[n], 16) end
  turn(f)
  if f.hand then U.btn(8, 654, 228, 44, L('Дальше', 'Further'), R.tick) end
  U.btn(f.hand and 244 or 8, 654, f.hand and 228 or 464, 44, L('Сразу прибыть', 'Arrive at once'), land)
end
local function picture(g)
  if film then return filmPage(g, film) end
  local st, h, w = S.st, S.st.hero, S.st.way
  local c = cell(w)
  M.big, M.center, M.pin = false, c, c
  M.quick, M.low = not M.layered(), 428
  local ok, err = pcall(M.draw, g)
  M.quick, M.low = false, nil
  if not ok then error(err, 0) end
  local v = w.m == 'ride' and ride()
  if v then
    local x, y = M.spot(c, false, c)
    y = min(y, 408) -- at the southern edge of the world the map cannot go up
    if v.model then S.Things.sign(g, v.model, x, W.owner(c) and st.towns[W.owner(c)].cells[1] == c and y - 2 or y + 6) else plate(g, v.kind == 'car' and 'call' or 'lorry', x, y, W.owner(c) and 46 or 22) end
  end
  if wx(w) > 1 then paint(g, wx(w)) end
  U.paper(0, 428, 480, 277); U.fill(0, 428, 480, 3)
  local car = v and v.kind == 'car'
  local n = left(w)
  local to, km = Town.name(st.towns[w.to]), n * W.KM .. L(' км', ' km')
  local s = L('осталось клеток ', 'squares left ') .. n .. ' · ' .. km
  local whole = (v and vname(v) .. ': ' or L('Пешком: ', 'On foot: ')) .. to
  if U.width(whole, 17) + U.width(s, 15) > 440 then s = n .. ' · ' .. km end -- the squares are told by their number
  U.bold(16, 434, U.pick(440 - U.width(s, 15), 17, whole, to), 17)
  U.text(464 - U.width(s, 15), 436, s, 15)
  U.text(16, 455, v and (car and L('Топливо', 'Fuel') .. ' ' .. (v.fuel or 0) .. '/' .. (v.tank or 20) .. ' · ' or '') .. L('Состояние', 'Condition') .. ' ' .. v.cond .. '/10'
    or L('Пайков: ', 'Rations: ') .. h.stock .. ' · ' .. (h.things and h.things[7] and L('Палатка с собой', 'You have a tent') or L('Палатки нет', 'No tent')), 15)
  g:line(14, 474, 466, 474)
  local out = {}
  if w.ev then
    local e = w.ev ~= 'b' and EV:get(w.ev)
    local opt = {}
    if e then
      s = T(e[1])
      for k = 1, 2 do opt[k] = { sums(T(e[k + 1][1])), k } end
    else
      local nat = W.nat(leg(w)[5][w.i + w.d])
      local _, words = sneak(w)
      s = S.F(L('Граница: {1}. У шлагбаума смотрят бумаги и лица.', 'The border: {1}. At the barrier they look at papers and faces.'), W.natName(nat))
        .. (wanted(nat) and ' ' .. L('Вас там ищут: на заставе возьмут.', 'You are wanted there: at the post they will take you.') or '') .. (v and '' or ' ' .. words)
      opt[1] = { L('Через заставу', 'Through the post'), 1 }
      if not v then opt[2] = { L('В обход, полем и лесом', 'Round it, by field and wood'), 2 } end
      opt[#opt + 1] = { L('Повернуть назад', 'Turn back'), 3 }
    end
    lines(out, s, #opt == 2 and 6 or 4)
    for k = 1, #out do U.text(16, 479 + (k - 1) * U.step(20, #out, 218 - #opt * 48), out[k], 16) end
    for k, o in ipairs(opt) do U.btn(8, 700 - (#opt - k + 1) * 48, 464, 42, o[1], function() R.answer(o[2]) end) end
    return
  end
  if S.said then lines(out, S.said, 4) end
  local nxt = leg(w)[5][w.i + w.d]
  if #out < 3 then
    lines(out, L('Погода: ', 'Weather: ') .. ahead(w) .. '.', 4)
    local a = {}
    local c2 = W.raw(nxt)
    if c2 == 'm' then a[#a + 1] = L('горы', 'hills') elseif c2 == 'h' or c2 == 'H' then a[#a + 1] = L('холмы', 'downs') end
    if c2 == 'f' or c2 == 'H' then a[#a + 1] = L('лес', 'forest') end
    if W.river(c, nxt) then a[#a + 1] = L('мост', 'a bridge') end
    a[#a + 1] = L('дорога', 'a road')
    if W.nat(nxt) ~= W.nat(c) and w.pass ~= nxt then a[#a + 1] = L('граница', 'the border') end
    if st.min >= 840 then a[#a + 1] = L('ночь', 'night') end
    if W.owner(nxt) then a[#a + 1] = Town.name(st.towns[W.owner(nxt)]) end
    lines(out, L('Впереди: ', 'Ahead: ') .. table.concat(a, ', ') .. '.', 4)
  end
  local j = w.job
  if j then
    local m = j[2] - w.road
    lines(out, m >= 0 and L('Посылка: успеть за ', 'Parcel: you have ') .. S.span(m) .. L(' пути', ' of road left') or L('Посылка опаздывает, минут: ', 'The parcel is late, minutes: ') .. -m, 4)
  elseif w.ask then lines(out, L('Просят отвезти: ', 'To take along: ') .. T(PARCEL[w.ask[3]]) .. '.', 4) end
  for k = 1, #out do U.text(16, 477 + (k - 1) * 18, out[k], 16) end
  -- the paces: what a square costs at each
  local order = v and { 3, 1, 2 } or { 1, 2 }
  local cw = v and 152 or 230
  for q, k in ipairs(order) do
    local x = 8 + (q - 1) * (cw + 4)
    local mins, e, risk = plan(w, k)
    U.round(x, 552, cw, 54); U.foot(x, 552, cw, 54)
    local name, word = k == 2 and L('Быстро', 'Fast') or k == 3 and L('Тихо', 'Slow') or v and L('Обычно', 'Steady') or L('Шагом', 'Walk'), risk == 0 and L('без риска', 'no risk') or risk <= 4 and L('риск невелик', 'a small risk') or risk <= 10 and L('рискованно', 'risky') or L('опасно', 'dangerous')
    if U.big() then -- the reader's own large letters: two lines have room, not three
      U.mid(x, cw, 553, U.pick(cw - 8, 17, name .. ' · ' .. S.span(mins), S.span(mins)), 17, true)
      U.mid(x, cw, 577, U.pick(cw - 8, 15, word .. L(', сил ', ', energy ') .. e, word), 15)
    else
      U.mid(x, cw, 554, name, 17, true)
      U.mid(x, cw, 573, S.span(mins) .. L(', сил ', ', energy ') .. e, 15)
      U.mid(x, cw, 589, word, 15)
    end
    U.hit(x, 552, cw, 54, function() R.go(k) end)
  end
  local B = { { L('Привал', 'Rest'), R.rest }, { L('Ночлег', 'Night'), R.night } }
  if v then B[3] = { car and (v.fuel or 0) < (v.tank or 20) and L('Бензин', 'Petrol') or L('Ремонт', 'Repair'), R.service } end
  B[#B + 1] = { v and L('Вперёд', 'Go on') or L('До события', 'Go on'), R.onward }
  local bw = (468 - #B * 4) // #B
  for k, b in ipairs(B) do U.btn(8 + (k - 1) * (bw + 4), 614, bw, 38, b[1], b[2]) end
  local dead = w.m == 'ride' and not (v and v.cond > 0 and (not car or (v.fuel or 0) > 0))
  local mw = w.ask and 206 or 416
  U.btn(8, 658, mw, 40, inTown(w) and L('Остаться: ', 'Stay in ') .. Town.name(Hero.town()) or dead and L('Бросить машину здесь и сойти', 'Leave the vehicle and get off') or L('Повернуть назад', 'Turn back'), R.stop)
  if w.ask then U.btn(218, 658, 206, 40, L('Взять посылку · ', 'Take the parcel · ') .. S.money(w.ask[1]), function() w.job, w.ask = w.ask, nil end) end
  U.btn(428, 658, 44, 40, '?', U.link('roadrules'))
end
scr.way = function()
  if on() then return { { 'img', 0, picture } } end
  return { { 'h', L('Дорога', 'The road') }, { 'b', L('Дальше', 'Go on'), function() U.home('place') end } }
end
scr.roadrules = function()
  return { { 'h', L('Дорога','The road') },
    { 't', L('Дойти или доехать до места. Каждый ход это одна клетка карты.','Get there on foot or in your vehicle. Every move is one square of the map.') },
    { 't', L('Выберите ход: пешком спокойно или быстро, за рулём тихо, обычно или быстро. Быстрее значит больше сил, топлива и риска. «Привал» возвращает силы за час, «Ночлег» переносит на утро. Погода видна вперёд: в снег и гололёд медленнее и опаснее. В городе по пути можно заправиться, починиться или остаться. «До события» (за рулём «Вперёд») идёт тем же ходом, пока не понадобится решение.','Choose a pace, calm or fast. Faster takes more strength, fuel and risk. "Rest" gives strength back in an hour, "Night" takes you to the morning. The weather is seen ahead: snow and ice are slower and more dangerous. In a town on the way you may refuel, mend or stay. "Go on" keeps the pace until a decision is needed.') },
    { 't', L('В дороге встречаются люди, звери и погода. Исход зависит от ваших качеств.','On the road you meet people, beasts and weather. How it ends depends on your traits.') },
    { 't', L('На границе двух стран смотрят бумаги. Того, кого в стране ищут, на заставе берут. В обход, полем и лесом, дольше и как повезёт.', 'At the border of two countries the papers are looked at. One who is wanted in a country is taken at the post. Round it, by field and wood, is longer and a matter of luck.') } }
end

-- The way to a town: on foot, in one's own vehicle, by ticket or by a lift
scr.trip = function(to)
  local st, h, t = S.st, S.st.hero, Hero.town()
  local goal = st.towns[to]
  local b = { { 'h', S.F(L('Путь: {1}', 'The way to {1}'), Town.name(goal)) } }
  if on() then b[2] = { 't', L('Вы уже в пути.', 'You are on your way already.') }; return b end
  if to == t.id then b[2] = { 't', L('Вы уже здесь.', 'You are here already.') }; return b end
  if Hero.held(h) then b[2] = { 't', Hero.held(h) }; return b end
  local path = W.route(t.id, to, 'foot')
  local via, km, at = {}, 0, t.id
  for _, r in ipairs(path and path.legs or {}) do
    at = r[1] == at and r[2] or r[1]
    km = km + r[3]
    if at ~= to then via[#via + 1] = Town.name(st.towns[at]) end
  end
  local nat = W.natOf(goal)
  b[#b + 1] = { 't', S.F(L('{1}, жителей {2}, {3}. Дорога {4} км.', '{1}, {2} people, {3}. {4} km by road.'), S.cap(Town.class(goal)), Town.pop(goal), W.natName(nat), km)
    .. (#via > 0 and ' ' .. S.F(L('Путь лежит через: {1}.', 'The way lies through: {1}.'), table.concat(via, ', ')) or '')
    .. (nat ~= W.natOf(t) and ' ' .. L('Это другая страна: на границе смотрят бумаги.', 'It is another country: papers are looked at on the border.') .. (wanted(nat) and ' ' .. L('Вас там ищут.', 'You are wanted there.') or '') or '') }
  b[#b + 1] = { 'b', L('Идти пешком', 'Go on foot'), function() R.start('foot', to) end, S.span(km * 15), not path and L('Туда нет дороги.', 'There is no road there.') or nil }
  local v = ride()
  if v then b[#b + 1] = { 'b', L('Ехать: ','Go by: ') .. vname(v), function() R.start('ride', to) end, nil, not path and L('Туда нет дороги.', 'There is no road there.') or nil } end
  b[#b + 1] = U.tabs({ L('Касса','Tickets'), L('Транспорт','Vehicles'), L('Автостоп','Hitchhike') }, tab, function(k) tab = k end)
  if tab == 1 then
    local any
    for k = 1, 4 do
      local fare, mins, seats = ticket(k, to)
      if fare then
        any = true
        if seats < 0 then b[#b + 1] = { 'b', L('Ж/д ветка (только товарные составы)','Rail spur (freight only, no tickets)'), nil, nil, L('Пассажирских билетов нет','No passenger service') }
        else
          local night = st.min + mins > S.DAY
          b[#b + 1] = { 'b', T(TK[k][3]) .. ' · ' .. (night and L('С ночлегом','With overnight') or T(TK[k][5])), function() R.buy(k, to) end, S.money(fare + (night and 4 * RATE or 0)), seats == 0 and L('на сегодня мест нет','sold out today') or nil }
          b[#b + 1] = { 's', L('в пути ','takes ') .. S.span(mins) .. (night and L(', с ночлегом',', overnight') or '') .. (seats > 0 and ' · ' .. L('свободных мест: ','seats left: ') .. seats or '') }
        end
      end
    end
    if not any then b[#b + 1] = { 't', L('Прямого сообщения нет: эти места не связаны дорогой или рельсами. Можно пересесть в другом городе.', 'No direct line: these places are not connected. Try changing in another town.') } end
    b[#b + 1] = { 's', L('Билеты продают там, где стоит вокзал, автостанция или пристань, и только до такого же места.', 'Tickets are sold where a railway station, a bus station or a landing stage stands, and only to a place that has one, too.') }
    b[#b + 1] = { 'b', L('Другие города','Other towns'), U.link('tickets') }
  elseif tab == 2 then
    if v then
      local car = v.kind == 'car'
      b[#b + 1] = { 't', vname(v) .. ': ' .. L('состояние ','condition ') .. v.cond .. '/10' .. (car and L(' · топливо ',' · fuel ') .. (v.fuel or 0) .. '/' .. (v.tank or 20) or '') }
      if car and (v.fuel or 0) < (v.tank or 20) then b[#b + 1] = { 'b', sums(L('Бензин $5','Fuel $5')), R.service }
      elseif v.cond < 9 then b[#b + 1] = { 'b', L('Сервис ', 'Garage ') .. S.money(S.Things and S.Things.fixCost and S.Things.fixCost() or 14 * RATE), R.service } end
    else b[#b + 1] = { 't', L('Здесь вашего транспорта нет. Машина ждёт там, где вы её оставили.', 'None of your vehicles is here. They wait where you left them.') } end
    if scr.cars then b[#b + 1] = { 'b', L('Рынок: машины, повозки, лодки','Market: cars, carts, boats'), U.link('cars') } end
  else
    local ok, msg, road, chance = lift(to)
    b[#b + 1] = { 't', msg }
    if chance then b[#b + 1] = { 's', chance >= 55 and L('Дорога здесь бойкая, и вид у вас располагающий.', 'The road is busy here, and you look like good company.') or chance >= 35 and L('Ездят здесь нечасто. Как повезёт.', 'Not many drive here. As luck will have it.') or L('Дорога пустая. Ждать можно долго.', 'The road is empty. The wait may be long.') } end
    if ok then b[#b + 1] = { 'b', L('Сесть в попутку: ','Take the ride to ') .. Town.name(st.towns[road[1] == t.id and road[2] or road[1]]), function() R.lift(to) end, S.span(road[3] * (S.year() < 1925 and 6 or 2) + 10) } end
    b[#b + 1] = { 'b', L('Ждать на обочине ещё час','Wait by the road for an hour'), function()
      if st.min + 60 >= S.DAY then return say(L('Ночью на трассе никого. Лучше найти ночлег.', 'Nobody drives at night. Find a place to sleep.')) end
      st.min = st.min + 60; h.energy = max(0, h.energy - 3)
    end }
  end
  return b
end
-- everything that leaves from here, the cheapest first
scr.tickets = function()
  local st, t = S.st, Hero.town()
  local b = { { 'h', L('Куда можно уехать отсюда:', 'Where you can go from here:') } }
  local rows = {}
  for id = 1, #st.towns do
    if id ~= t.id then
      local best, bk, bm
      for k = 1, 4 do
        local fare, mins, seats = ticket(k, id)
        if fare and seats >= 0 and (not best or fare < best) then best, bk, bm = fare, k, mins end
      end
      if best then rows[#rows + 1] = { id, best, bk, bm } end
    end
  end
  table.sort(rows, function(x, y) if x[2] ~= y[2] then return x[2] < y[2] end return x[1] < y[1] end)
  if #rows == 0 then b[2] = { 't', L('Отсюда ничего не ходит. Остаются попутки, свой транспорт и дорога пешком.', 'Nothing leaves from here. Try a lift, your own vehicle, or walk.') } end
  for _, r in ipairs(rows) do
    local q = st.towns[r[1]]
    b[#b + 1] = { 'b', Town.name(q), function()
      tab = 1
      U.back()
      local top = U.stack[#U.stack]
      if top[1] == 'trip' then top[2] = r[1] else U.go('trip', r[1]) end
    end, L('от ','from ') .. S.money(r[2]) }
    b[#b + 1] = { 's', T(TK[r[3]][3]) .. ' · ~' .. S.span(r[4]) .. ' · ' .. W.natName(W.natOf(q)) }
  end
  return b
end

-- ---------------------------------------------------------------- the journey holds the screen
-- while the hero is on the way the dock and the two buttons of time lead back to the road
local home = U.home
function U.home(name, arg)
  if on() and not U.bare[name or 'town'] then name, arg = 'way', nil end
  return home(name, arg)
end
local live = S.Day.live
function S.Day.live(n,resume)
  if film then if film.st == S.st then return land() end film = nil end
  if on() then return (S.st.way.at and S.Wild or R).night() end -- the two buttons of time lead to the night of the road or of the camp
  return live(n,resume)
end
R.apply, R.tally, R.arrive, R.lookAt, R.RATE, R.SKY, R.SLOW = apply, tally, arrive, lookAt, RATE, WX, SLOW -- for 91_wild
S.on('begin', function() film = nil; if S.st then S.st.way = nil end end)
