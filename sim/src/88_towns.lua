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
  gone = {'{1}: уехал последний житель. Город заброшен: окна заколочены, на площади растёт трава.', '{1}: the last resident has left. The town is abandoned: the windows are boarded up, grass grows on the square.'},
  back = {'{1}: в заброшенный город вернулись люди. Первым делом отпёрли трактир.', '{1}: people have come back to the abandoned town. The first thing they unlocked was the tavern.'},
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
  return build0(t, kind, ...)
end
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
  local odds = base * clamp(22 - care - clean, 2, 20) // 12
  if hash(S.st.seed, t.id, y, 8802) % 1000 >= odds then return end
  local list, pick = DECK:get('sick'), {}
  for k, e in ipairs(list) do if y >= e[4] and y <= e[5] then pick[#pick + 1] = k end end
  if #pick == 0 then return end
  local k = (y >= 1918 and y <= 1920) and 4 or pick[hash(S.st.seed, t.id, y, 8803) % #pick + 1]
  local e = list[k]
  r.sick, r.sk, r.sy = 4 + hash(S.st.seed, t.id, y, 8804) % 7, k, y
  -- who does not live through it: fewer where the doctors are good
  local dead = Town.pop(t) * e[3] * (14 - care) // 10000
  if dead > 0 then Town.leave(t, dead); S.st.outside = max(0, S.st.outside - dead) end
  news(e[2], t, Town.pair(t))
end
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
end
local function taxWeek(t)
  local of = S.st.civ and S.st.civ.of
  if of and of.c == t.id then return end -- the hero's own hall pays its own way (86_civic)
  local d = (t.emp or 0) * 31 * ((t.tax or 10) - 10) // 10
  if d > 0 then S.pay({ t.id, 'folk' }, { t.id, 'gov' }, min(d, max(0, t.folk)), 'tax')
  elseif d < 0 then S.pay({ t.id, 'gov' }, { t.id, 'folk' }, min(-d, max(0, t.gov)), 'tax') end
end

-- ---------------------------------------------------------------- the street: police cost money
local function crimeWeek(t, h)
  if not h or h.dead or h.jail or h.army or h.town ~= t.id or h.cash < 500 then return end
  local sc = scales(t)
  local safe = sc and sc.safe or 5
  -- of a thousand a week: a town with police is quiet, one without is not
  local odds = safe >= 8 and 2 or (9 - safe) * (9 - safe) * 2
  if h.traits and h.traits.wary then odds = odds // 2 end
  if S.rnd(1000) > odds then return end
  local list = DECK:get('theft')
  local k = h.home and h.home.town == t.id and S.rnd(3) or (S.rnd(2) == 1 and 1 or 3)
  local sum = min(h.cash, max(500, h.cash * (5 + S.rnd(15)) // 100))
  S.pay('hero', { t.id, 'folk' }, sum, 'theft')
  S.news(list[k], t.id, S.money(sum))
  if S.Body then S.Body.stop = S.F(S.T(list[k]), S.money(sum)); if S.Body.lived then S.Body.lived('robbed') end end
end

-- ---------------------------------------------------------------- a town left behind
local function goneWeek(t, r)
  local pop = Town.pop(t)
  if pop == 0 and not r.gone and #t.plots > 0 then
    r.gone = S.year()
    news(DECK:get('gone'), t, Town.pair(t))
  elseif pop > 0 and r.gone then
    r.gone = nil
    news(DECK:get('back'), t, Town.pair(t))
  end
end
function TL.gone(t) local r = S.st.tl and S.st.tl[t.id]; return r and r.gone end

S.on('week', function()
  local st = S.st
  if not st or not st.towns then return end
  local h = st.hero
  for _, t in ipairs(st.towns) do
    local r = rec(t)
    taxWeek(t)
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

-- ---------------------------------------------------------------- what is shown
local function lines(b, t)
  local r = S.st.tl and S.st.tl[t.id]
  if r and r.gone then b[#b + 1] = { 'note', S.F(L('Город заброшен с {1} года.', 'The town has stood abandoned since {1}.'), r.gone) } end
  if r and r.sick then b[#b + 1] = { 'note', S.F(L('В городе {1}. Осторожнее: можно заразиться.', 'There is {1} in the town. Take care: it is catching.'), S.lower(S.T(DECK:get('sick')[r.sk][1]))) } end
  b[#b + 1] = { 'r', L('Городской налог', 'Local tax'), TL.tax(t) .. '%' }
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
  return b
end
U.spotMore[#U.spotMore + 1] = function(b, t, i)
  local k = Town.at(t, i)
  local left = k and TL.left(t, k.id)
  if left then b[#b + 1] = { 'r', S.T(DECK:get('res')[KEY[k.id]][2]), left } end
end
