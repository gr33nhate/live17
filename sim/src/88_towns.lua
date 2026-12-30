-- The life of towns: what is under the ground runs out, a town nobody lives in is left to the weeds, the police are
-- as good as the treasury that pays them, a town's tax drives people away or brings them in, epidemics, and bread
-- that is dear in winter and cheap after the harvest. Everything else follows from the rules of 30_town.lua: people
-- go where the work is, empty homes are boarded up from the edge of the town inwards, closed buildings fall apart.
-- S.st.tl[town id] = { m mine, w forest, f fish (years of work left; nil = not counted yet), sick weeks of an
--   epidemic, sk its kind, sy year of the last one, gone year the last resident left, warn year the end was told }
-- t.tax (6..18, 10 = usual) is kept in the town itself; the hero-mayor's tax is 86_civic's own (office.tax)
local S = Sim
local L, K, W, Town, Hero, A, U = S.L, S.K, S.W, S.Town, S.Hero, S.A, S.U
local clamp, min, max, hash = S.clamp, math.min, math.max, S.hash
local TL = {}
S.Towns = TL
Hero.CAUSE.ruin = {'обвал в развалинах','a fall in the ruins'}

local DECK = S.data({
  -- what runs out: the building, the stuff, how it is said in the paper when it ends and when the end is near
  res = {
    m = { 'mine', {'Угля хватит','Coal will last'}, {'{1}: последняя смена на шахте. Угля больше нет. Шахтёры молча сдали лампы.', '{1}: the last shift at the mine. The coal is gone. The miners handed in their lamps without a word.'},
      {'{1}: в шахте всё глубже и всё беднее. Говорят, угля осталось на пару лет.', '{1}: the mine goes deeper and gets poorer. They say there is coal for a couple of years.'} },
    w = { 'sawmill', {'Леса хватит','Timber will last'}, {'{1}: лесопилка встала. Вокруг одни пни до самого горизонта.', '{1}: the sawmill has stopped. Stumps all round, as far as the eye can see.'},
      {'{1}: лес вокруг вырубают быстрее, чем он растёт. Лесопилке осталось недолго.', '{1}: the forest is cut faster than it grows. The sawmill has not long left.'} },
    f = { 'fishery', {'Рыбы хватит','Fish will last'}, {'{1}: сети приходят пустыми. Рыбная артель распущена.', '{1}: the nets come back empty. The fishery has broken up.'},
      {'{1}: улов год от года меньше. Старики говорят, рыба ушла.', '{1}: the catch is smaller every year. The old men say the fish have gone.'} } },
  -- how much is left, in words
  left = { {'уже кончился','it has run out'}, {'на пару лет','for a couple of years'}, {'лет на пять','for about five years'}, {'лет на десять','for about ten years'}, {'надолго','for a long time'} },
  -- epidemics: name, how it is told, deaths of a thousand, the first and the last year it comes
  sick = {
    { {'Холера','Cholera'}, {'{1}: холера. Колодцы заколочены, воду возят бочками из-за реки.', '{1}: cholera. The wells are nailed shut; water comes in barrels from across the river.'}, 30, 0, 1925 },
    { {'Тиф','Typhus'}, {'{1}: тиф. Больницы полны, школы закрыты, на рынке пусто.', '{1}: typhus. The hospitals are full, the schools closed, the market empty.'}, 20, 0, 1950 },
    { {'Оспа','Smallpox'}, {'{1}: оспа. У дверей больных мелом ставят крест, врачи ходят по домам с иглой.', '{1}: smallpox. A chalk cross on the doors of the sick; doctors go from house to house with a needle.'}, 25, 0, 1940 },
    { {'Испанка','Spanish flu'}, {'{1}: испанка. Кашляют все, хоронят каждый день. Люди здороваются через платок.', '{1}: the Spanish flu. Everyone coughs, there are funerals every day. People greet each other through a handkerchief.'}, 35, 1918, 1920 },
    { {'Дифтерия','Diphtheria'}, {'{1}: дифтерия. Болеют дети. Матери не спят, врачи тоже.', '{1}: diphtheria. The children are ill. The mothers do not sleep, nor do the doctors.'}, 10, 0, 1960 },
    { {'Грипп','Influenza'}, {'{1}: большой грипп. Пол-города на больничном, трамваи ходят полупустые.', '{1}: a great flu. Half the town is off sick; the trams run half empty.'}, 4, 1930, 3000 } },
  -- what is said of a town nobody lives in any more, and of its quarters left behind
  -- who stays behind in a town nobody else wants: who, and what they tell the one who drops in
  folk = {
    { {'старик-сторож шахты','an old mine watchman'}, {'Сторож показывает связку ключей от дверей, которые никто больше не откроет. «Платят мне до сих пор. Забыли, видно, вычеркнуть. Я не напоминаю».', 'The watchman shows you a bunch of keys to doors nobody will open again. "They still pay me. Forgot to cross me off, I suppose. I don\'t remind them."'} },
    { {'чета стариков','an old couple'}, {'Старики усадили вас пить чай из самовара. «Дети звали в город. А куда мы от могилок? Да и яблоня наша ещё родит».', 'The old couple sat you down to tea from the samovar. "The children asked us to the city. But how can we leave the graves? And our apple tree still bears."'} },
    { {'вдова мастера','a foreman\'s widow'}, {'Вдова мастера помнит, где стояла каждая лавка и кто в ней торговал. Рассказывает так, будто улица за окном всё ещё шумит.', 'The foreman\'s widow remembers where every shop stood and who kept it. She tells it as if the street outside were still busy.'} },
    { {'нелюдимый охотник','a solitary hunter'}, {'Охотник долго смотрел на вас из-за забора, потом всё же открыл. «Тихо тут. Мне и надо, чтобы тихо». Дал вам вяленой дичи в дорогу.', 'The hunter watched you over the fence for a long time, then opened up after all. "It\'s quiet here. Quiet is what I want." He gave you some dried game for the road.'} },
    { {'бродяга, живущий в руинах [1950:трактир|бар]а','a tramp living in the ruined [1950:tavern|bar]'}, {'Бродяга обустроил в бывшем [1950:трактир|бар]е целое хозяйство: печка из бочки, кресло без ножки. «Аренды нет, соседи не шумят. Чем не жизнь?»', 'The tramp has made a whole household in the old [1950:tavern|bar]: a stove from a barrel, an armchair missing a leg. "No rent, quiet neighbours. What more do you want?"'} },
    { {'художник, ищущий тишины','a painter looking for quiet'}, {'Художник пишет пустые улицы уже третий год. «В живом городе всё мельтешит. А здесь дома наконец стоят смирно».', 'The painter has been painting the empty streets for three years. "In a living town everything fidgets. Here the houses finally keep still."'} } },
  -- what is found in an abandoned building: what it is, weight in an abandoned town, in a living one, the text ({1} the building, {2} a sum or a year)
  find = {
    { 'none', 30, 34, {'{1}: голые стены, битое стекло, на полу прошлогодние листья. Брать здесь нечего.', '{1}: bare walls, broken glass, last year\'s leaves on the floor. Nothing to take.'} },
    { 'none', 14, 22, {'{1}: всё вынесли до вас, даже дверные ручки. На стене углём: «Здесь были».', '{1}: everything was carried off before you, even the door handles. On the wall, in charcoal: "We were here".'} },
    { 'coin', 14, 6, {'{1}: под половицей жестяная банка с монетами, {2}. Кто-то копил и не вернулся.', '{1}: a tin of coins under a floorboard, {2}. Somebody saved and never came back.'} },
    { 'coin', 7, 3, {'{1}: в ящике конторского стола забытая касса: {2}.', '{1}: a forgotten cash box in an office desk: {2}.'} },
    { 'tins', 12, 6, {'{1}: в погребе ящик консервов. Вздулись не все банки: еды хватит на пару дней.', '{1}: a crate of tins in the cellar. Not all of them have swollen: food for a couple of days.'} },
    { 'letters', 12, 8, {'{1}: пачка писем {2} года, перевязанная лентой. Вы читали до темноты: про свадьбу, про урожай, про то, как все ждут железную дорогу.', '{1}: a bundle of letters from {2}, tied with a ribbon. You read till dark: of a wedding, a harvest, and how everyone waited for the railway.'} },
    { 'photo', 8, 7, {'{1}: на стене фотография: свадьба, все смеются. Вы оставили её висеть.', '{1}: a photograph on the wall: a wedding, everyone laughing. You left it hanging.'} },
    { 'hurt', 7, 6, {'{1}: прогнившая половица провалилась под ногой. Ссадины и подвёрнутая лодыжка.', '{1}: a rotten floorboard gave way underfoot. Scrapes and a twisted ankle.'} },
    { 'hurt', 4, 3, {'{1}: с потолка рухнула балка, чудом мимо. Пыль, кашель, разбитый локоть.', '{1}: a beam came down from the ceiling and missed you by a miracle. Dust, coughing, a cut elbow.'} },
    { 'tramp', 6, 9, {'{1}: в углу кто-то спит на тряпье. Проснулся, посмотрел на вас и отвернулся к стене.', '{1}: someone asleep on rags in the corner. He woke, looked at you and turned to the wall.'} } },
  caught = {
    {'Сторож управы застал вас в заброшенном здании. Штраф за проникновение: {1}.', 'The town hall\'s watchman caught you in the abandoned building. A fine for trespassing: {1}.'},
    {'Хозяин участка застал вас в своих развалинах. Пришлось заплатить {1}, чтобы он не звал полицию.', 'The owner of the plot caught you in his ruins. You paid {1} so that he would not call the police.'} },
  night = {
    {'Ночь в руинах: {1}. Крыша течёт, по углам шуршит, но ветра нет.', 'A night in the ruins: {1}. The roof leaks and something rustles in the corners, but there is no wind.'},
    {'Ночь в руинах: {1}. Зимой здесь почти как на улице, только без снега на одеяле.', 'A night in the ruins: {1}. In winter it is almost the street, only without snow on the blanket.'} },
  raze = {'{1}: развалины заброшенного города разобрали на кирпич. Где были улицы, теперь поле и бурьян.', '{1}: the ruins of the abandoned town were taken apart for bricks. Where the streets were there are fields and weeds now.'},
  revive = {'{1}: в заброшенный город приехали новые люди: {2}. Над крышами снова дым.', '{1}: new people have come to the abandoned town: {2}. There is smoke over the roofs again.'},
  gone = {'{1}: закрылась последняя лавка, уехали все, кто мог. Город заброшен: окна заколочены, на площади растёт трава.', '{1}: the last shop has closed and everyone who could has left. The town is abandoned: the windows are boarded up, grass grows on the square.'},
  back = {'{1}: в заброшенный город вернулись люди. Первым делом отпёрли [1950:трактир|бар].', '{1}: people have come back to the abandoned town. The first thing they unlocked was the [1950:tavern|bar].'},
  -- the pocket picked and the house broken into; {1} is the sum
  theft = {
    {'В толчее у рынка кто-то вытащил кошелёк: {1}. Полиции в городе почти не видно.', 'In the crush by the market somebody took your purse: {1}. There are hardly any police in town.'},
    {'Ночью в дом залезли воры: пропало {1}. Сосед всё слышал, но решил, что это кот.', 'Thieves got into the house at night: {1} gone. The neighbour heard it all and decided it was the cat.'},
    {'В тёмном переулке вас остановили двое и вежливо попросили {1}. Вы не стали спорить.', 'Two men stopped you in a dark lane and politely asked for {1}. You did not argue.'} },
})

local function rec(t)
  local st = S.st
  st.tl = st.tl or {}
  local r = st.tl[t.id]
  if not r then r = {}; st.tl[t.id] = r end
  return r
end
local function news(pair, t, ...)
  if S.Press and S.Press.note then S.Press.note('town', pair, t.id, ...) else S.news(pair, t.id, ...) end
end
local function scales(t) return S.Civic and S.Civic.scales and S.Civic.scales(t) end

-- ---------------------------------------------------------------- what is under the ground
-- years of work a place holds, counted once from the town and the world; one open works takes a year's worth a year
local function stock(t, key)
  local r = rec(t)
  if r[key] == nil then
    local h = hash(S.st.seed, t.id, key == 'm' and 1 or key == 'w' and 2 or 3, 8801)
    r[key] = key == 'm' and 12 + h % 50 or key == 'w' and 25 + h % 40 or 30 + h % 30
  end
  return r[key]
end
local KEY = { mine = 'm', sawmill = 'w', fishery = 'f' }
-- is the stuff for this kind of works gone in this town
function TL.dry(t, id) local key = KEY[id]; return key and stock(t, key) <= 0 end
-- how long it lasts, in words (nil for other works)
function TL.left(t, id)
  local key = KEY[id]
  if not key then return end
  local n, open = stock(t, key), max(1, Town.count(t, id))
  local y = n // open
  return S.T(DECK:get('left')[y <= 0 and 1 or y <= 3 and 2 or y <= 7 and 3 or y <= 14 and 4 or 5])
end
local build0 = Town.build
function Town.build(t, kind, ...)
  local k = K.list[kind]
  if k and KEY[k.id] and S.st and S.st.tl and TL.dry(t, k.id) then return end
  -- nobody builds in an abandoned town but the hero, and the settlers when they come (TL.allow)
  local owner = select(2, ...)
  if owner ~= 2 and not TL.allow and TL.gone(t) then return end
  return build0(t, kind, ...)
end
-- the hero lives here and has a page engine to hear of it
local function mine(t) local h = S.st.hero; return S.Echo and h and not h.dead and not h.jail and not h.army and h.town == t.id end
local function drain(t, r)
  local res = DECK:get('res')
  for _, key in ipairs{ 'm', 'w', 'f' } do
    local d = res[key]
    local id = d[1]
    local open = Town.count(t, id)
    local n = stock(t, key)
    -- the forest grows back and the fish come back when nobody takes them; coal does not
    if open == 0 then
      if key == 'w' and n < 60 and S.year() % 2 == 0 then r[key] = n + 1 elseif key == 'f' and n < 60 then r[key] = n + 1 end
    elseif n > 0 then
      n = max(0, n - open + (key == 'f' and 1 or 0))
      r[key] = n
      if n <= 0 then
        news(d[3], t, Town.pair(t))
        for i = 1, #t.plots do
          local kk, p = Town.at(t, i)
          if kk and kk.id == id and Town.stageOf(p) ~= 2 then Town.close(t, i, 'dry') end
        end
      elseif n // open <= 2 and r.warn ~= key then
        r.warn = key
        news(d[4], t, Town.pair(t))
        if mine(t) then S.Echo.push('tl_warn', {}) end
      end
    end
  end
end

-- ---------------------------------------------------------------- epidemics
local function sickYear(t, r)
  local y = S.year()
  if r.sick or y - (r.sy or -99) < 4 or Town.pop(t) < 30 then return end
  local sc = scales(t)
  local care, clean = sc and sc.care or 4, sc and sc.clean or 5
  -- of a thousand a year: old times are dirtier, a good hospital and clean streets help; 1918 is for everyone
  local base = y < 1900 and 60 or y < 1930 and 40 or y < 1950 and 22 or 8
  if y >= 1918 and y <= 1920 then base = 300 end
  local odds = base * clamp(22 - care - clean, 2, 20) // 12 * (S.Rules and S.Rules.pct(t, 'sick') or 100) // 100
  if hash(S.st.seed, t.id, y, 8802) % 1000 >= odds then return end
  local list, pick = DECK:get('sick'), {}
  for k, e in ipairs(list) do if y >= e[4] and y <= e[5] then pick[#pick + 1] = k end end
  if #pick == 0 then return end
  TL.outbreak(t, (y >= 1918 and y <= 1920) and 4 or pick[hash(S.st.seed, t.id, y, 8803) % #pick + 1])
end
-- an epidemic of kind k begins in a town: by itself, or brought along the road from another (from)
function TL.outbreak(t, k, from)
  local r, y = rec(t), S.year()
  local sc = scales(t)
  local care = sc and sc.care or 4
  local list = DECK:get('sick')
  local e = list[k]
  r.sick, r.sk, r.sy = 4 + hash(S.st.seed, t.id, y, 8804) % 7, k, y
  -- who does not live through it: fewer where the doctors are good
  local dead = Town.pop(t) * e[3] * (14 - care) // 10000
  if dead > 0 then Town.leave(t, dead); S.st.outside = max(0, S.st.outside - dead) end
  if from then news({ '{1}: {2} пришла по дороге из города {3}.', '{1}: {2} has come along the road from {3}.' }, t, Town.pair(t), e[1], Town.pair(from))
  else news(e[2], t, Town.pair(t)) end
  if mine(t) then S.Echo.push('tl_sick', {}) end
end
function TL.sick(t) local r = S.st.tl and S.st.tl[t.id]; return r and r.sick and r.sk or nil end
local function sickWeek(t, r, h)
  if not r.sick then return end
  r.sick = r.sick - 1
  if r.sick <= 0 then r.sick = nil; return end
  -- the hero in the town catches it now and then, the stronger the less
  if h and h.town == t.id and not h.ill and not h.dead and not h.jail and S.rnd(100) <= clamp(16 - h.health // 10, 3, 14) then
    h.ill = { sev = 2, days = 0, len = 10 }
    S.news({ 'Вы заболели: {1}. Нужен врач.', 'You have fallen ill: {1}. You need a doctor.' }, t.id, DECK:get('sick')[r.sk][1])
    if S.Body then S.Body.stop = S.T(DECK:get('sick')[r.sk][1]) end
  end
end

-- ---------------------------------------------------------------- tax and the people it drives
-- the tax of a town: the hero-mayor's own, else the town's mayor's
function TL.tax(t)
  local of = S.st.civ and S.st.civ.of
  if of and of.c == t.id and of.tax then return of.tax end
  return t.tax or 10
end
-- how willingly people come and stay, in per cent: a dear town loses them, a cheap one draws them
function Town.pull(t) return clamp(100 - (TL.tax(t) - 10) * 8, 40, 140) end
-- how late the police and the doctors are paid: a town whose trade is down has an empty purse (0 · 1 · 2)
function TL.lean(t)
  local e = S.Civic and S.Civic.econ and S.Civic.econ(t)
  return e == 4 and 2 or e == 3 and 1 or 0
end
local function taxYear(t)
  local of = S.st.civ and S.st.civ.of
  if of and of.c == t.id then return end
  -- the town's own mayor: hard times raise the tax, good times bring it back, and now and then a whim
  local tax, lean = t.tax or 10, TL.lean(t)
  local d = lean == 2 and 1 or lean == 0 and (tax > 10 and -1 or tax < 10 and 1) or 0
  if hash(S.st.seed, t.id, S.year(), 8805) % 4 == 0 then d = d + hash(S.st.seed, t.id, S.year(), 8806) % 3 - 1 end
  t.tax = clamp(tax + d, 6, 16)
  if t.tax > tax and mine(t) then S.Echo.push('tl_tax', {}) end
end

-- ---------------------------------------------------------------- the street: police cost money
local function crimeWeek(t, h)
  if not h or h.dead or h.jail or h.army or h.town ~= t.id or h.cash < 500 then return end
  local sc = scales(t)
  local safe = sc and sc.safe or 5
  -- of a thousand a week: a town with police is quiet, one without is not
  local odds = safe >= 8 and 2 or (9 - safe) * (9 - safe) * 2
  if h.traits and h.traits.wary then odds = odds // 2 end
  odds = odds * (S.Rules and S.Rules.pct(t, 'crime') or 100) // 100
  if S.rnd(1000) > odds then return end
  local list = DECK:get('theft')
  local k = h.home and h.home.town == t.id and S.rnd(3) or (S.rnd(2) == 1 and 1 or 3)
  local sum = min(h.cash, max(500, h.cash * (5 + S.rnd(15)) // 100))
  S.pay('hero', { t.id, 'folk' }, sum, 'theft')
  S.news(list[k], t.id, S.money(sum))
  if S.Body then S.Body.stop = S.F(S.T(list[k]), S.money(sum)); if S.Body.lived then S.Body.lived('robbed') end end
end

-- ---------------------------------------------------------------- a town left behind
-- the few who stay when the work is gone: 0..3 of them, by the town (fewer as they die)
local function keepOf(t, r) return max(0, hash(S.st.seed, t.id, 8810) % 4 - (r.died or 0)) end
local function idle(c) return c.prod + c.trade == 0 end
local function goneWeek(t, r)
  local c = Town.scan(t)
  if not r.gone and idle(c) and c.res <= 3 and #t.plots > 0 and (c.shut + c.ruins) > 0 then
    r.gone, r.razed = S.year(), nil
    -- who stays: the ones still living here, and the tramps in the ruins
    local a, b = hash(S.st.seed, t.id, 8811) % 6 + 1, hash(S.st.seed, t.id, 8812) % 6 + 1
    r.who = c.res > 0 and (a == b and tostring(a) or a .. ',' .. b) or (hash(S.st.seed, t.id, 8813) % 2 == 0 and '5' or nil)
    news(DECK:get('gone'), t, Town.pair(t))
    if mine(t) then S.Echo.push('tl_empty', {}) end
  elseif r.gone and not (idle(c) and c.res <= 3) then
    r.gone, r.who, r.razed = nil, nil, nil
    news(DECK:get('back'), t, Town.pair(t))
  end
end
function TL.gone(t) local r = S.st and S.st.tl and S.st.tl[t.id]; return r and r.gone end
-- the old ones do not follow the work: they stay till the end
local leave0 = Town.leave
function Town.leave(t, n)
  local r = S.st and S.st.tl and S.st.tl[t.id]
  local c = Town.scan(t)
  if r and not TL.forced and idle(c) then
    local can = c.res - keepOf(t, r)
    if can <= 0 then return end
    if n > can then n = can end
  end
  return leave0(t, n)
end
-- years go by in an abandoned town: the old ones die, it may be pulled down, or people may come back
local function goneYear(t, r)
  local y, c = S.year(), Town.scan(t)
  if c.res > 0 and hash(S.st.seed, t.id, y, 8814) % 7 == 0 then
    r.died = (r.died or 0) + 1
    TL.forced = true; Town.leave(t, 1); TL.forced = nil
    S.st.outside = max(0, S.st.outside - 1)
  end
  local years = y - r.gone
  local roll = hash(S.st.seed, t.id, y, 8815) % 100
  -- people come back where the land gives something again: grown forest, fish in the water, the railway
  local kind
  if W.around(t, 'f') > 0 and stock(t, 'w') >= 20 then kind = 'sawmill'
  elseif W.around(t, 'w') > 0 and stock(t, 'f') >= 20 then kind = 'fishery'
  elseif W.around(t, 'p') > 0 then kind = 'farm' else kind = 'workshop' end
  local odds = 2 + (kind ~= 'farm' and kind ~= 'workshop' and 4 or 0) + (Town.rail(t) and 3 or 0)
  if years >= 5 and roll < odds then
    TL.allow = true
    local i = Town.build(t, K.by[kind], true)
    for _ = 1, 2 do Town.build(t, K.by.hut, true) end
    TL.allow = nil
    if i then
      Town.settle(t, 8 + hash(S.st.seed, t.id, y, 8816) % 6)
      r.gone, r.who, r.razed = nil, nil, nil
      news(DECK:get('revive'), t, Town.pair(t), S.lower(S.T(K.list[K.by[kind]].name)))
    end
    return
  end
  -- or the land is wanted for something else, and the ruins go for bricks
  if years >= 20 and y >= 1920 and not r.razed and roll >= 95 then
    local h = S.st.hero
    for i = 1, #t.plots do
      local p = t.plots[i]
      if p > 0 and Town.stageOf(p) == 2 and Town.ownerOf(p) ~= 2 then t.plots[i] = 0 end
    end
    Town.touch(t)
    r.razed = y
    news(DECK:get('raze'), t, Town.pair(t))
  end
end

-- ---------------------------------------------------------------- the country's treasury
-- The country's capital; its treasury and tax are 97_state's (capital.state, TL.ntax)
local caps, capsOf = {}, nil
-- a new life or a loaded one lets the old world go at once (the cache would hold it till the first call)
local function dropCaps() caps, capsOf = {}, nil end
S.on('begin', dropCaps); S.on('clear', dropCaps)
function TL.capital(t)
  if capsOf ~= S.st then caps, capsOf = {}, S.st end
  local nat = t.nat or 1
  local c = caps[nat]
  if c == nil then
    c = false
    for _, x in ipairs(S.st.towns) do if x.cap and (x.nat or 1) == nat then c = x end end
    caps[nat] = c
  end
  return c or nil
end
-- the people of the country, counted once a year for the capital's ceiling
function TL.people(t)
  local r = rec(t)
  if not r.np or r.npy ~= S.year() then
    local n, nat = 0, t.nat or 1
    for _, x in ipairs(S.st.towns) do if (x.nat or 1) == nat then n = n + Town.pop(x) end end
    r.np, r.npy = n, S.year()
  end
  return r.np
end

-- ---------------------------------------------------------------- where the goods go
-- A town's works sell to the biggest town their roads reach; the road takes its share: a railway little, a long
-- cart track much, the spring mud more. A town with no road sells only what can be carried.
-- Answers the per cent of the price that comes home, the market town (nil: the town itself) and the road
function TL.market(t)
  local r = rec(t)
  local m = S.st.day // 28
  if r.mm == m then return r.mr, r.mk and S.st.towns[r.mk], r.mkm, r.mrl end
  local pop, best, bkm, brail = Town.pop(t), nil, 0, false
  for _, road in ipairs(W.roadsOf(t.id)) do
    local o = S.st.towns[road[1] == t.id and road[2] or road[1]]
    local op = Town.pop(o)
    if op > pop and (not best or op * 100 // (road[3] + 20) > Town.pop(best) * 100 // (bkm + 20)) then best, bkm, brail = o, road[3], road[4] == 1 end
  end
  local reach
  if not best then
    -- the biggest town around sells at home and further on by its own roads
    reach = #W.roadsOf(t.id) == 0 and 40 or (Town.rail(t) or t.cap) and 100 or 94
  elseif brail then reach = 96
  else
    reach = clamp(92 - bkm // 4 + (S.year() >= 1928 and 4 or 0), 50, 92)
    local mo = S.month()
    if mo == 3 or mo == 4 then reach = reach - 15 end -- the spring mud
  end
  r.mm, r.mr, r.mk, r.mkm, r.mrl = m, reach, best and best.id or nil, bkm, brail
  return reach, best, bkm, brail
end

-- ---------------------------------------------------------------- the treasury's own ledger
-- what came into and went out of the town's treasury, by reason; last week's is shown to the mayor
-- kept only for the town the hero is in and the one where the hero is the mayor, and not saved: a ledger for every
-- town would cost the reader some fifty kilobytes
local LG, LGst = {}, nil
S.on('begin', function() LG, LGst = {}, nil end); S.on('clear', function() LG, LGst = {}, nil end)
local function watched(id)
  local st = S.st
  if LGst ~= st then LG, LGst = {}, st end
  local h = st and st.hero
  local of = st and st.civ and st.civ.of
  return h and (h.town == id or of and of.c == id)
end
local pay0 = S.pay
function S.pay(from, to, sum, why)
  pay0(from, to, sum, why)
  if not S.st then return end
  for side = 1, 2 do
    local a = side == 1 and from or to
    if type(a) == 'table' and a[2] == 'gov' and watched(a[1]) then
      local r = LG[a[1]]
      if not r then r = {}; LG[a[1]] = r end
      do
        local lg = r.lg
        if not lg then lg = {}; r.lg = lg end
        local key = (side == 1 and '-' or '+') .. why
        local c = (lg[key .. '_c'] or 0) + sum
        lg[key] = (lg[key] or 0) + c // 100
        lg[key .. '_c'] = c % 100
      end
    end
  end
end
local week0 = Town.week
function Town.week(t, gen)
  if not gen then
    if watched(t.id) then local r = LG[t.id] or {}; LG[t.id] = r; r.lw, r.lg = r.lg, {} else LG[t.id] = nil end
  end
  return week0(t, gen)
end
-- the reasons, said as a clerk would
local WHY = S.data({ project = {'взнос на благоустройство','town improvement donation'}, tax = {'налоги жителей и предприятий','taxes of residents and businesses'}, wages = {'жалованье служащим','pay of the town\'s staff'},
  upkeep = {'содержание зданий','upkeep of buildings'}, state = {'в казну страны','to the country\'s treasury'}, subsidy = {'помощь казны страны','help from the country'},
  remit = {'излишек в казну страны','surplus to the country'}, services = {'службы сверх обычного','services above the usual'}, land = {'продажа земли','land sold'},
  fine = {'штрафы','fines'}, build = {'стройка','building'}, repair = {'ремонт','repairs'}, loan = {'долг','debt'}, rules = {'городские правила','town rules'}, event = {'События','Events'},
  bribe = {'взятка','a bribe'}, theft = {'кражи из казны','thefts from the treasury'},
  gift = {'пожертвования','donations'}, study = {'школы и курсы','schools and courses'}, care = {'больницы и приюты','hospitals and shelters'}, other = {'прочее','other'} })
local SAME = { grant = 'subsidy', works = 'build' }
function TL.ledger(b, t)
  watched(t.id)
  local r = LG[t.id]
  local lw = r and r.lw
  if not lw then b[#b + 1] = { 's', L('Ведомость казны будет через неделю.', 'The treasury\'s ledger comes in a week.') }; return end
  b[#b + 1] = { 'h', L('Казна за прошлую неделю', 'The treasury last week') }
  local inn, out = 0, 0
  for _, sign in ipairs{ '+', '-' } do
    for key, v in pairs(lw) do
      if key:sub(1, 1) == sign and not key:find('_c', 1, true) and v > 0 then
        local w = WHY:get(SAME[key:sub(2)] or key:sub(2)) or WHY:get('other')
        b[#b + 1] = { 'r', (sign == '+' and '+ ' or '- ') .. S.T(w), S.money(v * 100) }
        if sign == '+' then inn = inn + v else out = out + v end
      end
    end
  end
  b[#b + 1] = { 'r', L('Итог', 'Result'), (inn >= out and '+' or '-') .. S.money((inn >= out and inn - out or out - inn) * 100) }
end

S.on('week', function()
  local st = S.st
  if not st or not st.towns then return end
  local h = st.hero
  for _, t in ipairs(st.towns) do
    local r = rec(t)
    sickWeek(t, r, h)
    goneWeek(t, r)
  end
  local t = st.towns[h and h.town or 0]
  if t then crimeWeek(t, h) end
end)
S.on('year', function()
  local st = S.st
  if not st or not st.towns then return end
  for _, t in ipairs(st.towns) do
    local r = rec(t)
    drain(t, r)
    if r.gone then goneYear(t, r) end
    -- works that went on credit half the year have nowhere to sell: one of them shuts
    if (t.red or 0) >= 26 then
      local pick
      for i = #t.plots, 1, -1 do
        local k, p = Town.at(t, i)
        if not pick and k and k.cat == 'prod' and Town.stageOf(p) == 0 and Town.ownerOf(p) ~= 2 and not ((k.tags or ''):find('food', 1, true) and #Town.find(t, 'food') < 2) then pick = i end
      end
      if pick then
        local _, mk = TL.market(t)
        news({'{1}: закрылось — {2}. Товар не окупал дорогу до рынка{3}.', '{1}: closed: {2}. The goods did not pay for the road to market{3}.'}, t, Town.pair(t), Town.at(t, pick).name,
          mk and S.F(L(' ({1})', ' ({1})'), Town.name(mk)) or '')
        Town.close(t, pick, 'bust')
      end
    end
    t.red = 0
    sickYear(t, r)
    taxYear(t)
  end
end)

-- ---------------------------------------------------------------- bread by the season
-- winter makes it dear, the weeks after the harvest cheap; in a town with an epidemic everything costs more
local function season(t)
  local m = S.month()
  local pc = S.winter() and 125 or (m >= 8 and m <= 10) and 85 or 100
  local r = S.st.tl and S.st.tl[t.id]
  if r and r.sick then pc = pc + 20 end
  return pc
end
for _, id in ipairs{ 'buy_food', 'meal' } do
  local a = A.by[id]
  if a then
    local base = a.cost
    a.cost = function(t, i) local c = type(base) == 'function' and base(t, i) or base; return c * season(t or Hero.town()) // 100 end
  end
end

-- ---------------------------------------------------------------- into the ruins
-- a building one may go into: shut or fallen, not the hero's own
local function deserted(t, i)
  local p = t.plots[i]
  return p and p > 0 and Town.stageOf(p) == 2 and Town.ownerOf(p) ~= 2
end
-- in a living town every ruin is somebody's: the hall's or an owner's. Caught: a small fine on the spot
local function caught(t, i, night)
  if TL.gone(t) then return false end
  local h = S.st.hero
  local sc = scales(t)
  local safe = sc and sc.safe or 5
  if S.rnd(100) > clamp(safe * 5 + (night and -10 or 0), 4, 45) then return false end
  local fine = min(h.cash, 300 + safe * 120)
  local own = Town.ownerOf(t.plots[i])
  if fine > 0 then S.pay('hero', { t.id, own == 1 and 'gov' or 'biz' }, fine, 'fine') end
  return S.F(S.T(DECK:get('caught')[own == 1 and 1 or 2]), S.money(fine))
end
local function act(id, name, def)
  def.id, def.cat, def.name = id, 'ruin', name
  def.mins, def.cost, def.tire = def.mins or 0, 0, def.tire or 0
  def.from, def.to = def.from or 0, def.to or S.DAY + 1
  A.by[id] = def
  return def
end
local function where(t, i) return S.lower(S.T(Town.at(t, i).name)) end
act('ruin_look', {'Обшарить заброшенное здание','Search the abandoned building'}, { mins = 120, tire = 15, from = 60, to = 780,
  test = function(h, t, _, i)
    if not deserted(t, i) then return L('Здесь не заброшено.', 'This is not abandoned.') end
    if h.did['ruin' .. t.id .. ':' .. i] == S.st.day then return L('Сегодня вы здесь уже всё обошли.', 'You have been all over it today.') end
  end,
  run = function(h, t, _, i)
    h.did['ruin' .. t.id .. ':' .. i] = S.st.day
    local no = caught(t, i)
    if no then return no end
    local r = rec(t)
    local seen = (r.ex or ''):find(',' .. i .. ',', 1, true)
    if not seen then r.ex = (r.ex or ',') .. i .. ','; if #r.ex > 200 then r.ex = ',' .. i .. ',' end end
    local gone, ruin = TL.gone(t), Town.condOf(t.plots[i]) == 0
    local list, sum = DECK:get('find'), 0
    local w = {}
    for k, e in ipairs(list) do
      local n = gone and e[2] or e[3]
      if seen and (e[1] == 'coin' or e[1] == 'tins' or e[1] == 'letters') then n = 0 end
      if ruin and e[1] == 'hurt' then n = n * 2 end
      w[k] = n; sum = sum + n
    end
    local roll, k = S.rnd(sum), 1
    while roll > w[k] do roll = roll - w[k]; k = k + 1 end
    local e, arg = list[k], ''
    local what = e[1]
    if what == 'coin' then
      local n = (gone and 400 or 150) + S.rnd(gone and 1600 or 500)
      S.pay('world', 'hero', n, 'find'); arg = S.money(n)
    elseif what == 'tins' then h.stock = min(21, h.stock + 3)
    elseif what == 'letters' then Hero.fx({ mood = 5 }); arg = (r.gone or S.year()) - 5 - S.rnd(30)
    elseif what == 'photo' then Hero.fx({ mood = 2 })
    elseif what == 'hurt' then Hero.fx({ health = k == 8 and -8 or -14, mood = -3 }, 'ruin')
    elseif what == 'tramp' then Hero.fx({ mood = -1 }) end
    return S.F(S.T(e[4]), Town.at(t, i).name and S.T(Town.at(t, i).name) or '', arg)
  end })
act('ruin_sleep', {'Переночевать в развалинах','Spend the night in the ruins'}, {
  test = function(h, t, _, i) if not deserted(t, i) then return L('Здесь не заброшено.', 'This is not abandoned.') end end,
  run = function(h, t, _, i)
    local no = caught(t, i, true)
    if no then Hero.night('street'); return no .. ' ' .. L('Ночь пришлось провести на улице.', 'You had to spend the night in the street.') end
    local name = where(t, i)
    Hero.night('ruin')
    -- a roof, of a kind: better than the street, worse than a bed
    h.energy = min(h.energy, S.winter() and 55 or 75)
    Hero.fx({ mood = -3, health = S.winter() and -2 or 0 }, 'cold')
    return S.F(S.T(DECK:get('night')[S.winter() and 2 or 1]), name)
  end })
-- drop in on the last ones left
act('ruin_folk', {'Зайти к последним жителям','Call on the last residents'}, { mins = 90, from = 180, to = 780,
  test = function(h, t)
    local r = S.st.tl and S.st.tl[t.id]
    if not (r and r.gone and r.who) then return L('Здесь некого навестить.', 'There is no one to call on here.') end
    if (r.vis or -99) > S.st.day - 7 then return L('Вы были у них на этой неделе.', 'You called on them this week.') end
  end,
  run = function(h, t)
    local r = rec(t)
    r.vis = S.st.day
    local ids = {}
    for n in r.who:gmatch('%d+') do ids[#ids + 1] = tonumber(n) end
    local k = ids[S.st.day // 7 % #ids + 1]
    Hero.fx({ mood = 6 })
    if k == 4 or k == 2 then h.stock = min(21, h.stock + 1) end
    return S.T(DECK:get('folk')[k][2])
  end })
local function press(a, i, after)
  local no = A.can(a, nil, i)
  return { 'b', S.T(a.name), function()
    local ok = A.run(a, nil, i)
    if S.st.hero.dead then S.forget(); U.home('dead')
    elseif ok and a.id == 'ruin_sleep' then S.save(); U.home('hero') end
  end, nil, no }
end

-- ---------------------------------------------------------------- what is shown
local function lines(b, t)
  local r = S.st.tl and S.st.tl[t.id]
  if r and r.gone then
    b[#b + 1] = { 'note', S.F(L('Город заброшен с {1} года.', 'The town has stood abandoned since {1}.'), r.gone)
      .. (r.razed and L(' Развалины разобраны на кирпич.', ' The ruins have been taken apart for bricks.') or '') }
    if r.who then
      local names = {}
      for n in r.who:gmatch('%d+') do names[#names + 1] = S.T(DECK:get('folk')[tonumber(n)][1]) end
      b[#b + 1] = { 's', L('Здесь ещё живут: ', 'Still living here: ') .. table.concat(names, L(' и ', ' and ')) .. '.' }
      b[#b + 1] = press(A.by.ruin_folk)
    end
    b[#b + 1] = { 's', L('В пустых домах можно поискать, что осталось, и переночевать под крышей. Ловить здесь некому.', 'You may search the empty houses for what was left and sleep under a roof. There is no one here to catch you.') }
  end
  if r and r.sick then b[#b + 1] = { 'note', S.F(L('В городе {1}. Осторожнее: можно заразиться.', 'There is {1} in the town. Take care: it is catching.'), S.lower(S.T(DECK:get('sick')[r.sk][1]))) } end
  b[#b + 1] = { 'r', L('Городской налог', 'Local tax'), TL.tax(t) .. '%' }
  local cap = TL.capital(t)
  if cap and TL.ntax then b[#b + 1] = { 'r', L('Налог страны', 'Country tax'), TL.ntax(t) .. '%' } end
  if Town.scan(t).prod > 0 then
    local reach, mk, km, rail = TL.market(t)
    b[#b + 1] = { 's', not mk and (reach < 50 and L('Дорог нет: товар продают только тем, кто сам приедет.', 'There are no roads: goods are sold only to those who come for them.') or L('Товар продают здесь же и везут дальше по своим дорогам.', 'Goods are sold here and sent on along the town\'s own roads.'))
      or S.F(rail and L('Рынок для здешнего товара — {1}, {2} км по железной дороге: дорога почти ничего не съедает.', 'The market for the goods made here is {1}, {2} km by rail: the road takes almost nothing.')
        or reach >= 75 and L('Рынок для здешнего товара — {1}, {2} км по тракту: часть выручки уходит на дорогу.', 'The market for the goods made here is {1}, {2} km along the highway: part of the takings goes on the road.')
        or L('Рынок для здешнего товара — {1}, {2} км по плохой дороге: дорога съедает заметную часть выручки.', 'The market for the goods made here is {1}, {2} km along a poor road: it eats a good part of the takings.'), Town.name(mk), km) }
    if S.month() == 3 or S.month() == 4 then if mk and not rail and not (S.State and S.State.has(t, 'mud')) then b[#b + 1] = { 's', L('Распутица: возы вязнут, торговля встала наполовину.', 'The spring mud: carts get stuck, trade is half stopped.') } end end
  end
  local p = Town.pull(t)
  b[#b + 1] = { 's', p >= 110 and L('Налог мягкий: люди едут сюда охотно.', 'The tax is mild: people are glad to come.') or p <= 80 and L('Налог тяжёлый: люди и дела уезжают туда, где легче.', 'The tax is heavy: people and businesses leave for easier places.') or L('Налог обычный.', 'The tax is usual.') }
  if TL.lean(t) >= 1 then b[#b + 1] = { 's', TL.lean(t) == 2 and L('Казна пуста: полиции платят с опозданием, на улицах неспокойно.', 'The treasury is empty: the police are paid late and the streets are not safe.') or L('Казна тощая: полиции и врачам платят через раз.', 'The treasury is thin: the police and the doctors are paid now and then.') } end
  for _, id in ipairs{ 'mine', 'sawmill', 'fishery' } do
    if Town.count(t, id) > 0 or S.st.tl and S.st.tl[t.id] and S.st.tl[t.id][KEY[id]] and TL.dry(t, id) then
      local d = DECK:get('res')[KEY[id]]
      b[#b + 1] = { 'r', S.T(d[2]), TL.left(t, id) }
    end
  end
  local pc = season(t)
  if pc ~= 100 then b[#b + 1] = { 's', pc > 100 and L('Хлеб сейчас дорог.', 'Bread is dear now.') or L('После урожая хлеб дешевле.', 'Bread is cheaper after the harvest.') } end
end
local city0 = U.screens.city
U.screens.city = function()
  local b = city0()
  lines(b, Hero.town())
  TL.ledger(b, Hero.town())
  return b
end
U.spotMore[#U.spotMore + 1] = function(b, t, i)
  local k = Town.at(t, i)
  if deserted(t, i) then
    b[#b + 1] = { 's', TL.gone(t) and L('Город пуст: заходи кто хочет.', 'The town is empty: anyone may walk in.')
      or Town.ownerOf(t.plots[i]) == 1 and L('Здание городское. Застанут внутри — оштрафуют.', 'The building belongs to the town. Get caught inside and you are fined.')
      or L('У развалин есть хозяин. Застанет внутри — придётся платить.', 'The ruins have an owner. Get caught inside and you will have to pay.') }
    b[#b + 1] = press(A.by.ruin_look, i)
    b[#b + 1] = press(A.by.ruin_sleep, i)
  end
  local left = k and TL.left(t, k.id)
  if left then b[#b + 1] = { 'r', S.T(DECK:get('res')[KEY[k.id]][2]), left } end
end

-- ---------------------------------------------------------------- the chronicle of the years before the hero
-- made once for a world, fifty years back from its first year: wars between its countries, plagues, slumps, hungry
-- years; each line is 'year kind a b why' kept in st.past and told by the deck below; a tab of the journal shows it
local PAST = S.data({
  why = { {'за спорную границу','over a disputed border'}, {'за рудники','over the mines'}, {'за пролив и пошлины','over a strait and its duties'}, {'из-за выстрела на параде','after a shot at a parade'}, {'за хлебные земли','over the grain lands'} },
  w = {'Война: {1} против страны {2}, {3}. Длилась лет: {4}.', 'War: {1} against {2}, {3}. It lasted {4} years.'},
  s = {'{1} пришла в страну {2}. Хоронили каждый день, школы стояли закрытыми.', '{1} came to {2}. There were funerals every day and the schools stood shut.'},
  c = {'Банковский крах в стране {1}: банки закрылись на месяц, фабрики встали.', 'A bank crash in {1}: the banks shut for a month and the mills stopped.'},
  h = {'Неурожай в стране {1}. Хлеб по карточкам, в деревнях ели лебеду.', 'A failed harvest in {1}. Bread on ration cards; in the villages they ate goosefoot.'},
  f = {'Большой пожар: выгорел целый квартал в городе {1}.', 'The great fire: a whole quarter of {1} burned down.'},
  t = {'Летопись: годы до вас', 'Chronicle: the years before you'},
  n = {'То, что было до вашего рождения. Старики помнят это лучше, чем вчерашний день.', 'What happened before you were born. The old remember it better than yesterday.'},
})
local function nations()
  local n, seen = {}, {}
  for _, t in ipairs(S.st.towns) do local k = W.natOf(t); if not seen[k] then seen[k] = true; n[#n + 1] = k end end
  if #n < 2 then n[#n + 1] = n[1] % #W.NATIONS + 1 end
  return n
end
local function makePast()
  local st = S.st
  if not st or st.past then return end
  local seed, y0, nat, out = st.seed, st.y0, nations(), {}
  local y = y0 - 50
  while y < y0 - 1 do
    local r = hash(seed, y, 7101)
    local kind = ({ 'w', 's', 'c', 'h', 'f', 'w', 's' })[r % 7 + 1]
    local a, b = nat[r // 7 % #nat + 1], nat[r // 70 % #nat + 1]
    if a == b then b = nat[(r // 70 + 1) % #nat + 1] end
    local sick, why = DECK:get('sick'), r // 700 % 5 + 1
    if kind == 's' then
      -- a plague of its years from the towns' own list
      why = nil
      for k, e in ipairs(sick) do if e[4] <= y and y <= e[5] and (not why or r % 2 == 0) then why = k end end
      if not why then kind = 'h' end
    end
    if kind == 'f' then b = hash(seed, y, 7102) % #st.towns + 1 end
    out[#out + 1] = y .. ' ' .. kind .. ' ' .. a .. ' ' .. b .. ' ' .. (why or 1) .. ' ' .. (2 + r // 3500 % 4)
    y = y + 4 + r // 5 % 9
  end
  st.past = out
end
S.on('begin', makePast)
U.journalTabs = U.journalTabs or {}
U.journalTabs[#U.journalTabs + 1] = { {'Летопись', 'History'}, function(b)
  local st = S.st
  makePast()
  b[#b + 1] = { 'note', S.T(PAST:get('n')) }
  for i = #(st.past or {}), 1, -1 do
    local y, k, a, c, why, len = st.past[i]:match('(%d+) (%a) (%d+) (%d+) (%d+) (%d+)')
    a, c, why = tonumber(a), tonumber(c), tonumber(why)
    local s
    if k == 'w' then s = S.F(S.T(PAST:get('w')), W.natName(a), W.natName(c), S.T(PAST:get('why')[why]), len)
    elseif k == 's' then s = S.F(S.T(PAST:get('s')), S.T(DECK:get('sick')[why][1]), W.natName(a))
    elseif k == 'f' then s = S.F(S.T(PAST:get('f')), Town.name(st.towns[c] or st.towns[1]))
    else s = S.F(S.T(PAST:get(k)), W.natName(a)) end
    b[#b + 1] = { 's', y .. '. ' .. s }
  end
end }
