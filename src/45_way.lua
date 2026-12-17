-- 45_way.lua: from town to town one square at a time. On foot and in one's own vehicle every square is a decision and the road has its people;
-- a train, a plane, a coach or a lift goes by itself, and the map is shown passing by
local V = App.V
local fl, min, max, round, clamp, abs = App.math.fl, App.math.min, App.math.max, App.math.round, App.math.clamp, App.math.abs
local L = V.L
local W, Hero, Scene, Transit, O, Rules, Week = V.World, V.Hero, V.Scene, V.Transit, V.Odds, V.Rules, V.Week
local dice, Sky = Scene.dice, V.Sky
local function T(v) return L(v[1], v[2]) end
local Y = { cur = nil, film = nil }
V.Way = Y

-- ---------------------------------------------------------------- what may happen on the road
-- effects: t minutes, e energy, h health, c dollars, s food, st nerves, m mood, r rations, f fuel, k condition of the vehicle, hurt an injury, rob a share of the purse
-- an option: { label, effects, text } or { label, effects, text, { trait, percent }, effects if it fails, text if it fails }
local EV = {
  foot = {
    { {'Телега догнала вас. Возница двигается: «Садись, всё равно молчать скучно».','A cart has caught up with you. The carter moves over: "Get in, it is dull to be silent alone."'}, { {'Сесть','Get in'}, { t = -20, e = 8, m = 5 }, {'Он молчал всю дорогу. Но не один.','He was silent all the way. But not alone.'} }, { {'Пройтись самому','Walk on'}, { m = 2 }, {'Телега скрылась за поворотом. Через час вы её обогнали.','The cart went round the bend. An hour later you overtook it.'} } },
    { {'Мостик через ручей провалился. Осталась одна доска и чья-то надпись «держит».','The footbridge has fallen in. One plank is left and a note: "it holds".'}, { {'По доске','Across the plank'}, {}, {'Держит. Автор надписи знал, что писал.','It holds. Whoever wrote it knew.'}, { 3, 62 }, { h = -4, st = 5, t = 20 }, {'Держала. До вас. Вы сушитесь и думаете об авторе.','It did hold. Until you. You are drying and thinking of the author.'} }, { {'Искать брод','Look for a ford'}, { t = 40, e = -5 }, {'Брод нашла корова. Вы шли за ней.','A cow found the ford. You followed her.'} } },
    { {'Навстречу двое. Идут слишком дружно и смотрят на вашу сумку.','Two men come towards you. They walk too much in step and look at your bag.'}, { {'Идти прямо и смотреть в глаза','Walk straight and look them in the eye'}, { m = 6 }, {'Они вспомнили, что им в другую сторону.','They remembered they were going the other way.'}, { 5, 50 }, { rob = 30, st = 12 }, {'Глаза им понравились. Кошелёк больше.','They liked your eyes. They liked the purse better.'} }, { {'Бежать через поле','Run across the field'}, { e = -10, t = 15 }, {'Догонять по пахоте они не стали: сапоги новые.','They did not follow over ploughed land: their boots were new.'}, { 2, 68 }, { rob = 30, h = -5, e = -10 }, {'Догнали у второй борозды. Вернули шапку.','They caught you at the second furrow. They gave the hat back.'} } },
    { {'У дороги яблоня. Ничья, если не считать таблички «моя».','An apple tree by the road. Nobody\'s, apart from a sign "mine".'}, { {'Набрать в карманы','Fill your pockets'}, { s = 12, r = 1 }, {'Кислые. Зато много.','Sour. But plenty.'}, { 3, 70 }, { s = 6, h = -3, m = -3 }, {'Табличка не врала. У хозяина и собака есть.','The sign did not lie. The owner has a dog, too.'} }, { {'Пройти мимо','Pass by'}, { m = 3 }, {'Из-за дерева вас похвалили.','Somebody behind the tree praised you.'} } },
    { {'Туча легла на дорогу, и первая капля попала точно за воротник.','A cloud lay down on the road, and the first drop went right down your collar.'}, { {'Переждать под деревом','Wait under a tree'}, { t = 45, e = 4 }, {'Под деревом уже стояли заяц и почтальон. Подвинулись.','A hare and a postman were there already. They moved over.'} }, { {'Идти, не сахарный','Walk on, you are not sugar'}, { h = -4, st = 3 }, {'Не сахарный. Но размокли.','Not sugar. Yet you got soft.'} } },
    { {'Старушка несёт две корзины и делает вид, что ей легко.','An old woman carries two baskets and pretends they are light.'}, { {'Понести','Carry them'}, { t = 25, e = -6, s = 25, m = 8 }, {'В корзинах были кирпичи. Накормила пирогом, тоже увесистым.','There were bricks in the baskets. She gave you a pie, just as weighty.'} }, { {'Поздороваться','Say hello'}, {}, {'«Здоровья вам», сказала она с упрёком.','"Good health to you," she said with reproach.'} } },
    { {'Следы на дороге свежие и с когтями. Кусты впереди притихли.','Fresh tracks on the road, with claws. The bushes ahead went quiet.'}, { {'Громко петь','Sing loudly'}, { m = 5 }, {'Кусты ушли. Слух у них оказался хороший.','The bushes left. Their ear was good.'}, { 5, 64 }, { h = -10, st = 12, hurt = 1 }, {'Песня не понравилась. Отбились палкой.','The song was not liked. You fought it off with a stick.'} }, { {'Обойти полем','Go round by the field'}, { t = 35, e = -6 }, {'В поле было спокойно, и следов там было больше.','The field was calm, and had more tracks.'} } },
    { {'На камне сидит человек и чинит башмак. «Иду вокруг света, третий год до вашей области».','A man sits on a stone mending his shoe. "I am walking round the world, three years so far to this county."'}, { {'Поделиться едой','Share your food'}, { r = -1, m = 12, st = -8 }, {'Он отдал вам карту. На ней отмечены все колодцы и одна пекарня.','He gave you a map. It shows every well and one bakery.'} }, { {'Пожелать удачи','Wish him luck'}, { m = 3 }, {'Он записал пожелание. У него их целая тетрадь.','He wrote the wish down. He has a whole book of them.'} } },
    { {'В канаве лежит кошелёк. Красивый. Подозрительно сухой.','A purse lies in the ditch. A fine one. Suspiciously dry.'}, { {'Поднять','Pick it up'}, { c = 4, m = 4 }, {'Внутри четыре доллара и записка «не трать на ерунду».','Four dollars inside and a note: "do not waste it".'}, { 6, 60 }, { c = -3, st = 6 }, {'Верёвочка, смех в кустах. Заплатили мальчишкам за науку.','A string, laughter in the bushes. You paid the boys for the lesson.'} }, { {'Не трогать','Leave it'}, { m = 2 }, {'Кусты разочарованно вздохнули.','The bushes sighed, disappointed.'} } },
    { {'Развилка. Указатель повернули, и видно, что недавно.','A fork. The signpost has been turned, and not long ago.'}, { {'Идти по солнцу','Go by the sun'}, { m = 4 }, {'Солнце не подвело. Указатель вы поставили прямо.','The sun did not let you down. You set the sign straight.'}, { 4, 66 }, { t = 50, e = -8 }, {'Солнце зашло за тучу, а вы зашли в болото.','The sun went behind a cloud and you went into a bog.'} }, { {'Ждать прохожего','Wait for somebody'}, { t = 35, e = 3 }, {'Прохожий показал дорогу и спросил, кто повернул указатель.','A passer-by showed the way and asked who had turned the sign.'} } },
  },
  wheels = {
    { {'Гвоздь. Один на всю дорогу, и вы его нашли.','A nail. One on the whole road, and you found it.'}, { {'Остановиться и менять колесо','Stop and change the wheel'}, { t = 5, fix = 'wheel' }, {'Гвоздь вы оставили себе, чтобы не достался другим.','You kept the nail so nobody else would get it.'} }, { {'Доехать так','Go on as it is'}, { k = -2 }, {'Доехали. Колесо теперь с характером.','You got there. The wheel now has a character.'} } },
    { {'Стадо переходит дорогу. Пастух спит на последней корове.','A herd is crossing. The herdsman sleeps on the last cow.'}, { {'Ждать','Wait'}, { t = 25, m = 2 }, {'Прошло шестьдесят две. Одна вернулась посмотреть ещё раз.','Sixty-two went by. One came back for another look.'} }, { {'Протиснуться','Squeeze through'}, { t = 5 }, {'Прошли. Корова облизала стекло.','You got through. A cow licked the glass.'}, { 3, 58 }, { k = -1, t = 15, m = -3 }, {'Рога оставили автограф на крыле.','Horns left an autograph on the side.'} } },
    { {'У обочины голосует человек с виолончелью. Виолончель выше его.','A man with a cello thumbs a lift. The cello is taller than he is.'}, { {'Подвезти','Take him'}, { c = 2, m = 8, t = 8 }, {'Он играл всю дорогу. На ухабах выходило лучше.','He played all the way. It came out better on the bumps.'}, { 6, 78 }, { rob = 25, st = 10 }, {'В футляре было ружьё. И очень вежливая просьба.','There was a gun in the case. And a very polite request.'} }, { {'Мимо','Drive past'}, { m = -2 }, {'Виолончель проводила вас взглядом.','The cello watched you go.'} } },
    { {'Под капотом стук. Ровный, будто кто-то просится наружу.','A knocking under the seat. Even, as if somebody wants to get out.'}, { {'Остановиться и посмотреть','Stop and look'}, { t = 25, e = -4 }, {'Отвёртка прошлого хозяина. Искал, наверное.','The last owner\'s screwdriver. He must have looked for it.'} }, { {'Петь громче стука','Sing louder than the knock'}, { m = 3 }, {'На втором куплете стук сдался.','At the second verse the knock gave up.'}, { 6, 50 }, { k = -2, t = 20 }, {'На втором куплете отвалилось.','At the second verse it fell off.'} } },
    { {'Дорогу размыло. Мужики с лошадью уже ждут и даже не скрывают.','The road is washed out. Some men with a horse are waiting and do not even hide it.'}, { {'Заплатить и проехать · $2','Pay and pass · $2'}, { c = -2, t = 10 }, {'Вытянули. Лошадь получила долю.','They pulled you through. The horse got its share.'} }, { {'С разгона','At full speed'}, { m = 6 }, {'Пролетели. Мужики аплодировали, лошадь нет.','You flew over. The men clapped, the horse did not.'}, { 3, 48 }, { k = -2, c = -3, t = 40 }, {'Сели посередине. Цена выросла.','You stuck halfway. The price went up.'} } },
    { {'Из тумана выехал встречный. Он едет посередине и, кажется, читает.','Someone comes out of the mist. He drives in the middle and seems to be reading.'}, { {'Сигналить и держаться края','Sound the horn and keep to the side'}, { st = 3 }, {'Разошлись. Он помахал книгой.','You passed each other. He waved the book.'}, { 3, 74 }, { k = -2, h = -8, hurt = 1 }, {'Книга оказалась интереснее. Вы в кювете.','The book was more interesting. You are in the ditch.'} }, { {'Встать и переждать','Stop and let him by'}, { t = 10 }, {'Он остановился рядом и дочитал главу.','He stopped beside you and finished the chapter.'} } },
    { {'Мальчишки продают воду у колодца, который бесплатный.','Some boys sell water at a well that is free.'}, { {'Купить · $1','Buy · $1'}, { c = -1, m = 6, st = -4 }, {'К воде прилагался совет: за холмом яма. Не соврали.','Advice came with it: a pit beyond the hill. They did not lie.'} }, { {'Набрать самому','Draw it yourself'}, { t = 5 }, {'Ведро было тоже их. Договорились.','The bucket was theirs, too. You came to terms.'} } },
    { {'У моста стоит человек в фуражке и берёт сбор. Фуражка от другой формы.','A man in a cap takes a toll at the bridge. The cap belongs to another uniform.'}, { {'Заплатить · $2','Pay · $2'}, { c = -2 }, {'Он выписал квитанцию. На обороте чужая контрольная.','He wrote a receipt. On the back was somebody\'s school test.'} }, { {'Попросить документы','Ask for his papers'}, { m = 8 }, {'Документов не было. Мост открылся сам.','He had none. The bridge opened by itself.'}, { 5, 60 }, { c = -4, st = 5 }, {'Документы были. Со штрафом вышло дороже.','He had them. With the fine it cost more.'} } },
  },
}
Y.EV = EV
Y.EV = EV
local function apply(c, x)
  local p = V.person
  local v = c.v and Transit.getVehicle(c.v)
  if x.t then
    c.road = (c.road or 0) + x.t
    local m = (V.hour or 8) * 60 + (V.minute or 0) + x.t; m = clamp(m, 0, 23 * 60 + 59); V.hour, V.minute = fl(m / 60), fl(m % 60)
  end
  p.energy = clamp(p.energy + (x.e or 0), 0, 100); p.health = clamp(p.health + (x.h or 0), 3, 100); p.satiety = clamp(p.satiety + (x.s or 0), 0, 100)
  p.stress = clamp((p.stress or 0) + (x.st or 0), 0, 100); p.mood = clamp((p.mood or 60) + (x.m or 0), 0, 100)
  p.cash = max(0, p.cash + (x.c or 0)); p.rations = max(0, (p.rations or 0) + (x.r or 0))
  local s = ''
  if x.rob then local n = min(p.cash, fl(p.cash * x.rob / 100) + 1); p.cash = p.cash - n; if n > 0 then s = ' ' .. L('Потеряно ', 'Lost ') .. V.dollars(n) .. '.' end end
  if v and x.k then v.cond = max(0, v.cond + x.k) end
  if x.hurt and V.Body then s = s .. ' ' .. (V.Body.hurt(p, ({ 'ribs', 'leg', 'arm', 'cut' })[dice(4)], L('Случай в дороге.', 'An accident on the road.')) or '') end
  return s
end
-- what the numbers were, in words one can count
local function tally(x, c)
  local s = {}
  local function w(v, ru, en) if v and v ~= 0 then s[#s + 1] = L(ru, en) .. ' ' .. (v > 0 and '+' or '') .. v end end
  w(x.t, 'минут', 'minutes'); w(x.e, 'бодрость', 'energy'); w(x.h, 'здоровье', 'health'); w(x.s, 'сытость', 'food'); w(x.c, '$', '$'); w(x.r, 'пайки', 'rations'); w(x.k, 'состояние машины', 'vehicle')
  return s[1] and ' (' .. table.concat(s, ', ') .. ')' or ''
end

-- ---------------------------------------------------------------- one's own way
function Y.locked() return Y.cur ~= nil end
function Y.start(m, dest)
  local p = V.person
  if not p or Y.cur or dest == V.hero then return false end
  local v = m == 'ride' and Transit.getVehicle(Transit.activeVid) or nil
  if m == 'ride' and (not v or v.hex ~= V.hero or v.cond <= 0) then return false, L('Нет исправного транспорта рядом','No working vehicle here') end
  if v and V.Maim and V.Maim.noWheel(p) then return false, V.Maim.noWheel(p) end
  if not W.routeSteps(dest) then return false, L('Маршрут недоступен','No route') end
  return App.tx(function()
    local path, cur = {}, dest
    while cur and cur ~= V.hero do table.insert(path, 1, cur); cur = W.routeParent(cur) end
    table.insert(path, 1, V.hero)
    local c = { m = m, v = v and v.id or nil, path = path, i = 1, to = dest, q = 0, sp = 1, road = 0, sky = Sky.make(path) }
    Y.cur = c
    -- somebody asks to take a parcel along: there is a term, nights are not counted
    local a, b = W.S(V.hero), W.S(dest)
    if v and v.kind ~= 'boat' and a and b and a ~= b and not W.Cities()[b].ghost and #path >= 4 then
      local sum = 0; for k = 1, #path - 1 do c.i = k; sum = sum + (V.hero and Y.plan(c, 1)) end; c.i = 1
      c.ask = { pay = max(2, round((V.Civic.meanWeeklyWage(W.Cities()[a]) or 20) * 0.012 * #path) + dice(2)), t = round(sum * 1.04 + 10), k = dice(5) }
    end
    V.screen = 'way'; return true
  end)
end
local function wx(c, i) if not c.sky then c.sky = Sky.make(c.path) end; return c.sky[i or c.i + 1] or 1 end
local function vehicle(c) return c.v and Transit.getVehicle(c.v) or nil end
-- the next square: minutes, energy and the risk of a breakdown or a fall, for a pace (1 usual, 2 fast; a vehicle also has 3, slow)
function Y.plan(c, k)
  local p, nxt = V.person, c.path[c.i + 1]
  if c.m == 'foot' then
    local cost = V.cost(V.hero, nxt, V.boat) or 8
    local w = wx(c)
    local e, mins = Hero.stepEnergy(p, cost), max(10, cost * 12) * Sky.SLOW[w]
    if w == 4 then e = max(1, round(e * 1.25)) end
    if k == 2 then return round(mins * 0.7), max(1, round(e * 1.5)), 3 + (W.T(nxt) == 3 and 4 or 0) + Sky.ADD[w] end
    return round(mins), e, w == 5 and 3 or 0
  end
  local v = vehicle(c); local good = Transit.roadClass(nxt)
  local hrs = Transit.hexHours(v, good >= 2)
  local e = max(1, fl(Hero.stepEnergy(p, 4) * (v.kind == 'car' and 0.35 or 0.6)))
  local risk = v.kind == 'car' and (good == 0 and Transit.spec(v)[9] or 2) or v.kind == 'cart' and 2 or 1
  local w = wx(c); risk = risk + Sky.ADD[w] * 0.5
  return round(hrs * 60 * ({ 1, 0.75, 1.3 })[k] * Sky.SLOW[w]), k == 2 and e + 1 or e, round(risk * ({ 1, 0.8 + Sky.FAST[w], 0.4 })[k] + (v.cond < 4 and 4 or 0)), v.kind == 'car' and (k == 2 and 2 or 1) or 0
end
function Y.town(c) local s = W.S(V.hero); local t = s and W.Cities()[s]; return t and not t.ghost and s or nil end
local PARCEL = { {'банка с чем-то живым','a jar with something alive'}, {'письмо с тремя печатями','a letter with three seals'}, {'торт, который нельзя наклонять','a cake that must not be tilted'}, {'очки для чьей-то бабушки','spectacles for somebody\'s granny'}, {'скрипка без футляра','a violin without a case'} }
local function finish(c, why)
  Y.cur = nil
  if c.job and V.hero == c.to then
    local late = round(c.road - c.job.t); local n = late <= 0 and c.job.pay or late <= 60 and fl(c.job.pay / 2) or 0
    V.person.cash = V.person.cash + n
    local s = n == 0 and L('Посылка опоздала так, что её уже не ждали. Не заплатили.', 'The parcel was so late that nobody waited for it. No pay.') or late > 0 and L('Посылка опоздала. Заплатили половину: ', 'The parcel was late. They paid half: ') .. V.dollars(n) .. '.' or L('Посылка доехала в срок: ', 'The parcel came on time: ') .. V.dollars(n) .. '.'
    why = (why and why .. ' ' or '') .. s; V.log(L('Посылка', 'A parcel'), T(PARCEL[c.job.k]) .. '. ' .. s)
  end
  V.sel, V.center = V.hero, V.hero
  Transit.syncHere(); W.updateRoutes()
  local s = W.S(V.hero)
  if s then V.Know.onArrive(s); V.Store.swapActiveTown(s); V.screen = 'place' else V.screen = 'map' end
  if V.Story then V.Story.check() end
  if why then V.err = why end
  if V.Story and V.Story.pending then V.screen = 'story' end
end
function Y.stop() local c = Y.cur; if not c then return false end; return App.tx(function() finish(c, c.msg); return true end) end
local function dead(p) if not p.alive and (p.deathCause == nil or p.deathCause == 'exhaustion') then p.deathCause = 'road' end; if not p.alive then Y.cur = nil end; return not p.alive end
function Y.limit(c) return (c.m == 'ride' and vehicle(c) and vehicle(c).kind == 'car' and 24 or 22) * 60 end
function Y.go(k)
  local c, p = Y.cur, V.person
  if not c or c.ev then return false end
  if c.broken then V.err = L('Сначала почините машину.', 'First mend the vehicle.'); return false end
  local v = vehicle(c); local nxt = c.path[c.i + 1]
  if c.m == 'ride' then
    if not v or v.cond <= 0 then return Y.stop() end
    if v.kind == 'car' and (v.fuel or 0) <= 0 then V.err = L('Бак пуст. Машину можно оставить здесь и идти пешком, она подождёт.', 'The tank is empty. Leave the car here and walk on, it will wait.'); return false end
    if v.kind == 'boat' and not Transit.shore(nxt) then return App.tx(function() finish(c, L('Дальше только пешком: лодка остаётся у воды.', 'On foot from here: the boat stays by the water.')); return true end) end
  end
  local mins, e, risk, fuel = Y.plan(c, k)
  local clock = (V.hour or 8) * 60 + (V.minute or 0)
  if clock + mins > Y.limit(c) then V.err = L('Уже поздно. Нужен ночлег.', 'It is too late. You need a place for the night.'); return false end
  if p.energy - e < App.cfg.energyStop then V.err = L('Сил нет. Сделайте привал или заночуйте.', 'No strength left. Rest or stay for the night.'); return false end
  return App.tx(function()
    c.msg, c.sp, c.ask = nil, k, nil; c.road = (c.road or 0) + mins
    clock = clock + mins; V.hour, V.minute = fl(clock / 60), fl(clock % 60)
    p.energy = max(0, p.energy - e)
    V.hero = nxt; c.i = c.i + 1
    if v then v.hex = nxt; if v.kind == 'car' then v.fuel = max(0, v.fuel - fuel) end end
    V.Items.onHexEnter(nxt); if v then Transit.activeVid = v.id end; Transit.syncHere()
    if risk > 0 and dice(100) <= risk then
      if v and v.kind == 'car' and v.cond > 2 and V.Fix and c.i < #c.path and dice(100) <= 60 then V.Fix.breakdown(c)
      elseif v then v.cond = max(0, v.cond - 2); c.msg = v.kind == 'car' and L('Что-то хрустнуло и поехало отдельно.', 'Something crunched and went its own way.') or L('Ось скрипнула и просела.', 'The axle creaked and sagged.')
        if v.cond == 0 then c.msg = L('Дальше не едет. Приехали, но не туда.', 'It goes no further. You have arrived, but not there.') elseif k == 2 and dice(100) <= 12 then c.msg = c.msg .. apply(c, { h = -6, hurt = 1 }) end
      else p.health = max(3, p.health - 3); c.msg = L('Спешка, камень, колено. Камень цел.', 'Haste, a stone, a knee. The stone is fine.') end
    end
    if c.i >= #c.path then finish(c, c.msg); return true end
    local s = Y.town(c)
    if s and s ~= c.seen then c.seen = s; c.msg = (c.msg and c.msg .. ' ' or '') .. L('Вы вошли в город ', 'You have entered the town of ') .. W.title(W.Cities()[s]) .. '.' end
    -- somebody is met the sooner the longer nobody was
    c.q = c.q + 1
    local night = clock >= 20 * 60 and 8 or 0
    if not V.noEvents and not c.broken and not s and dice(100) <= c.q * 9 + night then
      local l = EV[c.m == 'foot' and 'foot' or 'wheels']; local n = dice(#l); if n == c.last then n = n % #l + 1 end
      c.ev, c.last, c.q = n, n, 0
    end
    return true
  end)
end
function Y.answer(k)
  local c = Y.cur; local e = c and c.ev and EV[c.m == 'foot' and 'foot' or 'wheels'][c.ev]
  if not e then return false end
  local o = e[k + 1]
  if (o[2].c or 0) < 0 and V.person.cash < -o[2].c then V.err = L('Столько у вас нет.', 'You do not have that much.'); return false end
  if (o[2].r or 0) < 0 and (V.person.rations or 0) < 1 then V.err = L('Пайков у вас нет.', 'You have no rations.'); return false end
  return App.tx(function()
    local good = not o[4] or dice(100) <= clamp(o[4][2] + (O.s(o[4][1]) - 5) * 6, 8, 95)
    local x = good and o[2] or o[5]
    c.ev = nil; c.msg = T(good and o[3] or o[6]) .. apply(c, x) .. tally(x, c)
    if x.fix and V.Fix and c.m == 'ride' and vehicle(c) and vehicle(c).kind == 'car' then V.Fix.breakdown(c, x.fix) end
    dead(V.person); return true
  end)
end
function Y.rest()
  local c, p = Y.cur, V.person
  if not c or c.ev then return false end
  if (V.hour or 8) >= 21 then V.err = L('Поздно для привала, пора ночевать.', 'Too late for a rest, time to sleep.'); return false end
  if p.energy >= 96 and p.satiety > 60 then V.err = L('Вы бодры и сыты.', 'You are fresh and fed.'); return false end
  return App.tx(function()
    local ate = p.satiety < 70 and (p.rations or 0) > 0
    if ate then p.rations = p.rations - 1 end
    apply(c, { t = 60, e = 9, s = ate and 40 or 0, st = -3 })
    c.msg = ate and L('Костёр, паёк и час тишины.', 'A fire, a ration and an hour of quiet.') or L('Час на траве. Облако сверху было похоже на начальника.', 'An hour on the grass. A cloud looked like your boss.'); return true
  end)
end
local function shelter(c)
  if Y.town(c) then return nil, V.Trip and '' or '' end
  if c.m == 'ride' and vehicle(c) and vehicle(c).kind == 'car' then return 'ride' end
  return V.person.tent and 'tent' or 'open'
end
function Y.night()
  local c, p = Y.cur, V.person
  if not c or c.ev then return false end
  return App.tx(function()
    local led = Week.newLedger(p)
    if (p.rations or 0) > 0 and p.satiety < 60 then p.rations = p.rations - 1; p.satiety = clamp(p.satiety + 40, 0, 100) end
    local bed = shelter(c)
    V.pause(4)
    Week.passNight(led, bed)
    if dead(p) then V.screen = 'bio_end'; return true end
    V.hour, V.minute = 8, 0
    c.q = min(c.q + 2, 6)
    c.msg = bed == 'open' and L('Ночь под небом. Звёзды хорошие, земля нет.', 'A night under the sky. The stars were good, the ground was not.') or bed == 'tent' and L('Ночь в палатке. Кто-то ходил вокруг и вздыхал.', 'A night in the tent. Somebody walked around it and sighed.') or bed == 'ride' and L('Ночь на заднем сиденье. Вы теперь той же формы.', 'A night on the back seat. You now have its shape.') or L('Ночь под крышей.', 'A night under a roof.')
    if (p.illness or 0) >= 2 then c.msg = L('Вы слегли в дороге. Ищите врача в ближайшем городе.', 'You have fallen ill on the road. Find a doctor in the next town.') end
    if (V.Biz and V.Biz.pendingEvent) or (V.Social and V.Social.pendingReq) or V.Scene.q[1] or (V.Events and V.Events.pending) or (V.Story and V.Story.pending) then Week.afterTurn(led, false) end
    return true
  end)
end
function Y.fuel()
  local c = Y.cur; local v = c and vehicle(c)
  if not v then return false end
  if v.kind == 'car' and v.fuel < Transit.tank(v) then
    if not Y.town(c) then V.err = L('Бензин есть только в городах.', 'Petrol is sold only in towns.'); return false end
  elseif v.cond >= 9 then V.err = L('Всё в порядке.', 'Everything is in order.'); return false
  elseif not Y.town(c) and not V.Items.hasItem(9) then V.err = L('В дороге чинят своими запчастями, а их нет.', 'On the road you mend with your own parts, and you have none.'); return false end
  local ok, m = Transit.refuelOrRepair(v); if not ok then V.err = m else c.msg = L('Готово, можно ехать.', 'Done, you can go.') end
  return ok
end
-- on at the same pace until something needs a decision
function Y.onward()
  local c = Y.cur
  if not c then return false end
  local seen = c.seen
  for _ = 1, 90 do
    if not Y.go(c.sp or 1) then break end
    if Y.cur ~= c or c.broken or c.ev or c.msg or c.seen ~= seen or wx(c) ~= wx(c, c.i) then break end
    V.pause(3)
  end
  return true
end

-- ---------------------------------------------------------------- a ticket: the journey is made at once, the map then shows it square by square
local function railway(a, b)
  local q, prev, k = {}, {}, 1
  local goal = {}; for _, c in ipairs(W.Cities()[b].cells) do goal[c] = true end; if W.Cities()[b].stop then goal[W.Cities()[b].stop] = true end
  for _, c in ipairs(W.Cities()[a].cells) do q[#q + 1] = c; prev[c] = 0 end
  local st = W.Cities()[a].stop; if st and not prev[st] then q[#q + 1] = st; prev[st] = 0 end
  while q[k] do
    local i = q[k]; k = k + 1
    if goal[i] then local out = {}; while i ~= 0 do table.insert(out, 1, i); i = prev[i] end; return out end
    for d = 1, 6 do local j = W.near(i, d); if j and not prev[j] and W.railed(i, j) then prev[j] = i; q[#q + 1] = j end end
  end
end
local function sky(a, b)
  local x1, y1 = W.xy(a); local x2, y2 = W.xy(b); local d = max(abs(x1 - x2), abs(y1 - y2)); local p = {}
  for k = 0, d do p[k + 1] = 1 + round(x1 + (x2 - x1) * k / d) + round(y1 + (y2 - y1) * k / d) * V.cols end
  return p
end
local PICS = { rail = 'train', air = 'plane', bus = 'bus', lift = 'lorry' }
-- from and to are hexes; mode as on the ticket. Nothing is shown where there is no clock to turn the pages
function Y.roll(mode, from, to, t0)
  Y.film = nil
  if not V.canFilm or not V.person.alive or from == to then return end
  local a, b = W.S(from), W.S(to); local path
  if mode == 'rail' or mode == nil then path = a and b and railway(a, b) end
  if not path and mode ~= 'air' then local t = b or -1; path = W.roadPath(from, function(i) return i == to or W.S(i) == t end); if path and mode == nil then mode = 'bus' end end
  if mode == 'air' or not path then path = sky(from, to); if mode ~= 'air' then mode = mode or 'bus' end end
  if #path < 3 then return end
  local f = { m = mode or 'rail', path = path, at = 1, step = mode == 'air' and 2 or 1, from = a, to = b, err = V.err, t0 = t0, t1 = V.elapsed * 24 + (V.hour or 8), n = 0 }
  if #path > 40 * f.step then f.step = math.ceil(#path / 40) end
  f.ev = V.screen == 'scene' and V.Scene.q[1] ~= nil
  Y.film = f; V.err = nil
end
function Y.tick()
  local f = Y.film
  if not f then return false end
  f.wait = nil
  local half = fl(#f.path / 2)
  if f.ev and f.at + f.step > half then f.ev = nil; f.at = max(1, half); V.screen = 'scene'; return true end -- a fellow traveller: the train waits
  f.at = f.at + f.step
  if f.at >= #f.path then return Y.land() end
  return true
end
function Y.land()
  local f = Y.film; if not f then return false end
  Y.film = nil; V.err = f.err
  local s = f.back or (W.S(V.hero) and 'place' or 'map')
  V.screen = f.ev and 'scene' or s ~= 'way' and s or W.S(V.hero) and 'place' or 'map'
  return true
end
-- which screen must be shown instead of the wanted one
function Y.force(s)
  local f = Y.film
  if f then
    if s == 'way' then return nil end
    if s == 'scene' and not f.ev and V.Scene.q[1] then return nil end
    if s ~= 'scene' then f.back = s end
    return 'way'
  end
  if Y.cur and s ~= 'way' and not (s == 'hands' and Y.cur.broken) then return 'way' end
end
local function turn(f)
  if f.wait then return end
  f.wait = true
  local ok, r = pcall(function() return ctx:after(f.m == 'air' and 500 or 420, function()
    if Y.film ~= f or not f.wait or V.task then f.wait = nil; return end
    V.run(function() return V.ready(V.act(Y.tick)) end, false)
  end) end)
  f.hand = not ok or r == false
end

-- ---------------------------------------------------------------- the screen
local function view(path, at, plane, pic, to, w0)
  local oy = V.oy; V.oy = 0
  local px = W.travel(path, at, plane); local x, y = px(path[at])
  if plane then local u, v = px(to or path[#path]); local d = max(1, ((u - x) ^ 2 + (v - y) ^ 2) ^ 0.5)
    for k = 34, min(d, 420), 22 do local a, b = x + (u - x) * k / d, y + (v - y) * k / d; local e, f = a + (u - x) * 12 / d, b + (v - y) * 12 / d; if a > 2 and a < 478 and e > 2 and e < 478 and b > 90 and b < 425 then for q = -1, 1 do V.line(a, b + q, e, f + q) end end end end
  if w0 then Sky.paint(w0, 86, 428) end
  local tall = pic == 'hero'
  local w, h = tall and 23 or 30, tall and 27 or 18
  V.cut(x - w, y - h - 2, w * 2, h * 2); V.box(x - w, y - h - 2, w * 2, h * 2); V.box(x - w + 1, y - h - 1, w * 2 - 2, h * 2 - 2); V.pic(pic, x, y - 2)
  V.cut(0, 0, 480, 84); V.cut(0, 428, 480, 372); V.ink(0, 428, 480, 3)
  V.oy = oy
end
local function gauge(x, y, label, v, m)
  V.text(x, y, label, 130, 15); V.box(x + 120, y + 2, 98, 12); local n = fl(94 * clamp(v, 0, m) / m); if n > 0 then V.ink(x + 122, y + 4, n, 8) end
end
Rules.add('way', {'Дорога','The road'},
  {'Дойти или доехать до места. Каждый ход это одна клетка карты.','Get there on foot or in your vehicle. Every move is one square of the map.'},
  {'Выберите ход: пешком спокойно или быстро, за рулём тихо, обычно или быстро. Быстрее значит больше сил, топлива и риска. «Привал» возвращает силы за час, «Ночлег» переносит на утро. Погода видна вперёд: в снег и гололёд медленнее и опаснее. В городе по пути можно заправиться, починиться или остаться. «До события» (за рулём «Вперёд») идёт тем же ходом, пока не понадобится решение.','Choose a pace, calm or fast. Faster takes more strength, fuel and risk. "Rest" gives strength back in an hour, "Night" takes you to the morning. The weather is seen ahead: snow and ice are slower and more dangerous. In a town on the way you may refuel, mend or stay. "Go on" keeps the pace until a decision is needed.'},
  {'В дороге встречаются люди, звери и погода. Исход зависит от ваших качеств.','On the road you meet people, beasts and weather. How it ends depends on your traits.'})
local function drawFilm(f)
  local plane = f.m == 'air'
  local at = min(f.at, #f.path)
  view(f.path, at, plane, PICS[f.m] or 'bus')
  local part = (at - 1) / max(1, #f.path - 1)
  local h = fl(f.t0 + (f.t1 - f.t0) * part) % 24
  V.header((f.from and W.title(W.Cities()[f.from]) or L('Дорога', 'The road')) .. ' - ' .. (f.to and W.title(W.Cities()[f.to]) or ''), L('в пути, примерно ', 'on the way, about ') .. (h < 10 and '0' or '') .. h .. ':00')
  V.box(16, 440, 448, 18); V.ink(19, 443, fl(442 * part), 12)
  local SEE = plane and { {'Внизу поля, похожие на одеяло, которое шили разные люди.','Below lie fields like a quilt sewn by different people.'}, {'Облако впереди обошли. Оно обиделось.','You went round a cloud. It took offence.'}, {'Стюардесса раздаёт леденцы и спокойствие.','The stewardess hands out sweets and calm.'} }
    or { {'За окном идут столбы, и все в обратную сторону.','Poles walk past the window, all of them the other way.'}, {'Сосед раскладывает еду так, будто ехать неделю.','Your neighbour lays out food as if for a week.'}, {'На переезде кто-то машет всем сразу.','At a crossing somebody waves to everyone at once.'}, {'Дорога повернула, и солнце пересело на другую сторону.','The road turned and the sun changed seats.'} }
  V.wrap(T(SEE[fl(part * #SEE * 0.999) + 1]), 474, 444, 26, 3)
  if f.hand then V.btn(8, 600, 464, 70, L('Дальше', 'Further'), Y.tick) end
  V.btn(8, 680, 464, 66, L('Сразу прибыть', 'Arrive at once'), Y.land)
  if not V.dry and not V.hostFilm and not f.hand then turn(f) elseif V.hostFilm then f.wait = true end
end
local function draw()
  if Y.film then return drawFilm(Y.film) end
  local c, p = Y.cur, V.person
  if not c then V.screen = W.S(V.hero) and 'place' or 'map'; return end
  if not c.ev and Rules.gate('way') then return end
  local v = vehicle(c)
  if c.m == 'ride' and not v then c.m, c.v = 'foot', nil end
  view(c.path, c.i, false, c.m == 'foot' and 'hero' or v.kind == 'car' and 'call' or 'lorry', nil, wx(c))
  V.header((c.m == 'foot' and L('Пешком: ', 'On foot: ') or Transit.name(v) .. ': ') .. W.shortPlace(c.to), L('осталось клеток ', 'squares left ') .. #c.path - c.i .. ' · ' .. (#c.path - c.i) * 10 .. L(' км', ' km'))
  gauge(16, 418, L('Бодрость', 'Energy'), p.energy, 100); gauge(246, 418, L('Сытость', 'Food'), p.satiety, 100)
  if v and v.kind == 'car' then gauge(16, 440, L('Топливо', 'Fuel'), v.fuel, Transit.tank(v)) else V.text(16, 440, L('Пайков: ', 'Rations: ') .. (p.rations or 0), 220, 15) end
  if v then gauge(246, 440, L('Состояние', 'Condition'), v.cond, 10) else V.text(246, 440, p.tent and L('Палатка с собой', 'You have a tent') or L('Палатки нет', 'No tent'), 220, 15) end
  V.line(14, 462, 466, 462)
  local y = 468
  if c.ev then
    local e = EV[c.m == 'foot' and 'foot' or 'wheels'][c.ev]
    V.wrap(T(e[1]), y, 444, 26, 5)
    for k = 1, 2 do V.btn(8, 630 + (k - 1) * 66, 464, 60, T(e[k + 1][1]), function() Y.answer(k) end) end
    return
  end
  Rules.mark('way', 440, 470)
  if c.msg then y = V.wrap(c.msg, y, 414, 20, 3) + 2 end
  if c.broken and V.Fix then return V.Fix.panel(c, y, 'way') end
  if c.job then local n = round(c.job.t - (c.road or 0)); V.text(16, y, n >= 0 and L('Посылка: успеть за ', 'Parcel: you have ') .. (n >= 60 and fl(n / 60) .. L(' ч ', ' h ') or '') .. n % 60 .. L(' мин пути', ' min left') or L('Посылка опаздывает, минут: ', 'The parcel is late, minutes: ') .. -n, 414, 18); y = y + 22 end
  local nxt = c.path[c.i + 1]
  local a = {}
  if W.W(nxt) then a[#a + 1] = L('вода', 'water') elseif W.T(nxt) == 3 then a[#a + 1] = L('горы', 'hills') end
  if W.B(nxt) == 1 then a[#a + 1] = L('лес', 'forest') end
  if Transit.roadClass(nxt) > 0 then a[#a + 1] = L('дорога', 'a road') else a[#a + 1] = L('бездорожье', 'no road') end
  local s = W.S(nxt); if s and not W.Cities()[s].ghost then a[#a + 1] = W.title(W.Cities()[s]) end
  if y < 534 then V.text(16, y, L('Погода: ', 'Weather: ') .. Sky.ahead(c.sky, c.i + 1) .. '.', 414, 18); y = y + 22 end
  if y < 534 then V.text(16, y, L('Впереди: ', 'Ahead: ') .. table.concat(a, ', ') .. '.', 414, 18) end
  local N = c.m == 'foot' and { {'Шагом','Walk'}, {'Быстро','Fast'} } or { {'Обычно','Steady'}, {'Быстро','Fast'}, {'Тихо','Slow'} }
  local order = c.m == 'foot' and { 1, 2 } or { 3, 1, 2 }
  local w = #order == 2 and 230 or 152
  for n, k in ipairs(order) do
    local x = 8 + (n - 1) * (w + 4); local mins, e, risk = Y.plan(c, k)
    V.card(x, 556, w, 78, function() Y.go(k) end)
    V.bold(x + 4, 561, T(N[k]), w - 8, 20, true)
    V.text(x + 4, 587, (mins >= 60 and fl(mins / 60) .. L(' ч ', ' h ') or '') .. (mins % 60 > 0 and mins % 60 .. L(' мин', ' min') or '') .. L(', сил ', ', energy ') .. e, w - 8, 15, true)
    V.text(x + 4, 608, risk > 0 and L('риск ', 'risk ') .. risk .. '%' or L('без риска', 'no risk'), w - 8, 15, true)
  end
  local ww = v and 113 or 152; local B = { { L('Привал', 'Rest'), Y.rest }, { L('Ночлег', 'Night'), Y.night } }
  if v then B[3] = { v.kind == 'car' and v.fuel < Transit.tank(v) and L('Бензин', 'Petrol') or L('Ремонт', 'Repair'), Y.fuel } end
  B[#B + 1] = { v and L('Вперёд', 'Go on') or L('До события', 'Go on'), Y.onward }
  for k, b in ipairs(B) do V.btn(8 + (k - 1) * (ww + 4), 640, ww, 52, b[1], b[2]) end
  local t = Y.town(c)
  if c.ask then
    if y < 534 then V.text(16, y, L('Просят отвезти: ', 'To take along: ') .. T(PARCEL[c.ask.k]) .. '.', 448, 17) end
    V.btn(244, 698, 228, 50, L('Взять посылку · ', 'Take the parcel · ') .. V.dollars(c.ask.pay), function() App.tx(function() c.job, c.ask = c.ask, nil; return true end) end)
  end
  V.btn(8, 698, c.ask and 232 or 464, 50, t and L('Остаться: ', 'Stay in ') .. W.title(W.Cities()[t]) or c.m == 'ride' and L('Бросить машину здесь и сойти', 'Leave the vehicle and get off') or L('Свернуть с пути', 'Leave the way'), Y.stop)
end

Y.wx, Y.apply = wx, apply
App.reg('way', {
  reset = function() Y.cur, Y.film = nil, nil end,
  extra = function() return { c = Y.cur } end,
  setExtra = function(x) Y.cur, Y.film = x.c, nil end,
  screens = { way = draw },
})
