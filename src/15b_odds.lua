-- 15b_odds.lua: what the six traits are for. Every risk is counted from this hero and this town, with the reasons told aloud;
-- traits grow by training up to a ceiling of one's own and sink with age, illness and idleness
local V = App.V
local fl, min, max, round, clamp, abs = App.math.fl, App.math.min, App.math.max, App.math.round, App.math.clamp, App.math.abs
local L = V.L
local W, Hero, Scene = V.World, V.Hero, V.Scene
local dice = Scene.dice
local function T(v) return L(v[1], v[2]) end
local function now() return V.elapsed or 0 end
local O = {}
V.Odds = O
-- w: whose life it is; x: experience, l: level, k: skills learned { id = true }, f: points to spend; b: traits at the start; p: progress to the next point; d: the day a trait was last used; t: the last training day; bk: books read
local S
local function blank() return { x = 0, l = 1, k = {}, f = 0, b = nil, p = { 0, 0, 0, 0, 0, 0 }, d = { 0, 0, 0, 0, 0, 0 }, t = -1, bk = 0 } end
S = blank()
function O.get() return S end
local function born() local p = V.person; if p and p.name then local w = (p.birthY or 0) * 400 + (p.m or 1) * 31 + (p.day or 1); if S.w and S.w ~= w then S = blank() end; S.w = w end; if not S.b and p and p.stats then S.b = {}; for k = 1, 6 do S.b[k] = p.stats[k] or 5 end end; return S.b or { 5, 5, 5, 5, 5, 5 } end

-- the trait as it works today: the tired, the hungry and the ill are weaker than on paper
function O.s(k)
  local p = V.person
  local n = p and p.stats and p.stats[k] or 5
  if not p then return n end
  if k ~= 5 and (p.energy or 50) < 20 then n = n - 1 end
  if k <= 3 and ((p.illness or 0) >= 2 or p.inj) then n = n - 2 elseif (p.illness or 0) == 1 and k <= 2 then n = n - 1 end
  if k <= 2 and (p.satiety or 50) < 15 then n = n - 1 end
  if (k == 4 or k == 6) and (p.stress or 0) >= 80 then n = n - 1 end
  return clamp(n, 1, 10)
end

-- ---------------------------------------------------------------- levels and skills: three for every trait
local PERK = {
  { 'fist', 1, 5, {'Тяжёлая рука','Heavy hand'}, {'удары в боях сильнее на четверть','blows in fights are a quarter stronger'} },
  { 'pack', 1, 6, {'Вьючный','Pack mule'}, {'можно унести ещё 10 кг, погрузка легче','you carry 10 kg more, loading is easier'} },
  { 'glare', 1, 7, {'Тяжёлый взгляд','Heavy stare'}, {'угрозы действуют чаще: +12','threats work more often: +12'} },
  { 'wind', 2, 5, {'Второе дыхание','Second wind'}, {'ночь возвращает на 8 бодрости больше','a night gives 8 more energy'} },
  { 'hard', 2, 6, {'Закалка','Hardened'}, {'болеете вдвое реже','you fall ill half as often'} },
  { 'nine', 2, 7, {'Девять жизней','Nine lives'}, {'здоровье растёт быстрее, раны легче','health returns faster, wounds are lighter'} },
  { 'soft', 3, 5, {'Мягкий шаг','Soft step'}, {'меньше шума в чужих домах и лавках: +12','less noise in houses and shops: +12'} },
  { 'pick', 3, 6, {'Отмычка','Lockpick'}, {'лишние две попытки с замком и карманом','two more tries at a lock or a pocket'} },
  { 'duck', 3, 7, {'Увёртливый','Slippery'}, {'уклон в бою удаётся чаще','dodging in a fight works more often'} },
  { 'trace', 4, 5, {'Без следов','No traces'}, {'шанс попасться меньше на 10','the chance to be caught is 10 lower'} },
  { 'learn', 4, 6, {'Быстрый ум','Quick mind'}, {'ремёсла растут в полтора раза быстрее','crafts grow half as fast again'} },
  { 'law', 4, 7, {'Знаток закона','Knows the law'}, {'суд чаще оправдывает и даёт меньше','the court acquits more often and gives less'} },
  { 'charm', 5, 5, {'Душа компании','Life of the party'}, {'уговоры действуют чаще: +10','persuading works more often: +10'} },
  { 'trade', 5, 6, {'Торговая жилка','A nose for trade'}, {'хозяева уступают ещё десятую часть','owners yield another tenth'} },
  { 'name', 5, 7, {'Громкое имя','A loud name'}, {'известность растёт в полтора раза быстрее','fame grows half as fast again'} },
  { 'eye', 6, 5, {'Глаз-алмаз','Sharp eye'}, {'подсказка в кражах и боях точнее','hints in thefts and fights are truer'} },
  { 'sense', 6, 6, {'Шестое чувство','Sixth sense'}, {'на вас нападают почти вдвое реже','you are attacked nearly half as often'} },
  { 'deft', 6, 7, {'Находчивость','Resourceful'}, {'подработки платят на четверть больше','odd jobs pay a quarter more'} },
}
O.PERK = PERK
function O.has(id) return S.k[id] == true end
function O.level() born(); return S.l, S.x, 40 + S.l * 30, S.f end
function O.xp(n)
  if not V.person or not V.person.alive then return end
  born(); S.x = S.x + max(0, round(n))
  while S.l < 18 and S.x >= 40 + S.l * 30 do
    S.x = S.x - (40 + S.l * 30); S.l = S.l + 1; S.f = S.f + 1
    local s = L('Уровень ', 'Level ') .. S.l .. L('! Можно выучить новое умение: «Дела», «Развитие».', '! You may learn a new skill: Affairs, Development.')
    V.log(L('Опыт','Experience'), s); O.said = s; S.up = 1
  end
end
function O.canLearn(q)
  if S.k[q[1]] then return false, L('Уже умеете.', 'Already learned.') end
  if (V.person.stats[q[2]] or 0) < q[3] then return false, L('Нужно: ', 'Needed: ') .. V.lower(Hero.statNames()[q[2]]) .. ' ' .. q[3] .. '.' end
  if S.f < 1 then return false, L('Нет очков умений. Их даёт новый уровень.', 'No skill points. A new level gives one.') end
  return true
end
function O.learn(q)
  local ok, m = O.canLearn(q); if not ok then V.err = m; return false end
  return App.tx(function() S.k[q[1]] = true; S.f = S.f - 1; S.up = nil; V.log(L('Опыт','Experience'), L('Новое умение: ', 'A new skill: ') .. T(q[4]) .. '.'); return true end)
end
-- who this person has become: the strongest trait and what was done most
local NICK = { {'Силач','The strong one'}, {'Двужильный','The tireless one'}, {'Ловкач','The nimble one'}, {'Голова','The brain'}, {'Душа общества','The charmer'}, {'Зоркий','The watchful one'} }
function O.nick()
  local p, top = V.person, 1
  for k = 2, 6 do if p.stats[k] > p.stats[top] then top = k end end
  local st = V.Street and V.Street.get() or {}; local R = V.Ring and V.Ring.get() or {}
  if (R.w or 0) >= 8 then return L('Боец', 'The fighter') elseif (st.rep or 0) >= 50 then return L('Гроза улиц', 'Terror of the streets') elseif (st.jobs or 0) >= 12 then return L('Тень', 'The shadow') end
  return T(NICK[top])
end

-- ---------------------------------------------------------------- chances
local NAMES = { {'сила','strength'}, {'выносливость','endurance'}, {'ловкость','dexterity'}, {'ум','wits'}, {'обаяние','charm'}, {'внимание','perception'} }
-- rows: { points, reason }; trait rows are { k, weight }: every point above or below five counts
local function calc(base, rows, lo, hi)
  local n, why = base, {}
  for _, r in ipairs(rows) do
    local v, name = r[1], r[2]
    if r.k then v, name = (O.s(r.k) - 5) * r.w, NAMES[r.k] end
    v = round(v); n = n + v
    if v ~= 0 then why[#why + 1] = { v, name, #why } end
  end
  table.sort(why, function(a, b) if abs(a[1]) == abs(b[1]) then return a[3] < b[3] end; return abs(a[1]) > abs(b[1]) end)
  return round(clamp(n, lo or 3, hi or 92)), why
end
O.calc = calc
function O.why(why, n)
  local t = {}
  for k = 1, min(n or 3, #why) do t[#t + 1] = T(why[k][2]) .. (why[k][1] > 0 and ' +' or ' -') .. abs(why[k][1]) end
  return table.concat(t, ', ')
end
local function fame(cid) return V.Politics and V.Politics.getFame(cid) or 0 end
O.fame = fame
function O.fameWord(cid)
  local n = fame(cid)
  return n >= 50 and L('вас здесь любят', 'you are loved here') or n >= 15 and L('о вас говорят хорошо', 'people speak well of you') or n > -15 and L('вас почти не знают', 'hardly anybody knows you') or n > -50 and L('о вас говорят дурное', 'people speak ill of you') or L('вас здесь боятся', 'you are feared here')
end
-- how likely this hero is caught in this town; base = how loud the deed is
function O.caught(cid, base)
  local p, t = V.person, W.Cities()[cid or 0]
  local st = V.Street and V.Street.get() or { cop = {}, heat = {}, rep = 0 }
  local hot = V.Street and V.Street.heat(cid) or 0
  local f = fame(cid)
  return calc(base, {
    { ((t and t.d and t.d.safe or 5) - 5) * 4, {'порядок в городе','order in the town'} },
    { hot / 4, {'вас ищут','you are wanted'} }, { st.cop[cid or 0] and -18 or 0, {'участок куплен','the station is bought'} },
    { f < 0 and -f / 6 or -f / 10, f < 0 and {'дурная слава','a bad name'} or {'добрая слава','a good name'} },
    { -Hero.craftLevel(p, 24) / 8, {'выучка','drill'} }, { -(st.jobs or 0) / 4 > -8 and -(st.jobs or 0) / 4 or -8, {'опыт','experience'} },
    { O.has('trace') and -10 or 0, {'без следов','no traces'} },
    { (Hero.trait(p, 'scar') and 5 or 0) + (Hero.trait(p, 'lame') and 4 or 0), {'приметная внешность','easy to describe'} },
    { k = 4, w = -3 }, { k = 6, w = -2 }, { k = 3, w = -2 },
  }, 2, 90)
end
-- talking people round
function O.talk(cid, base, trust)
  local p = V.person; local f = fame(cid)
  return calc(base, {
    { k = 5, w = 5 }, { k = 4, w = 1 }, { f / 4, f < 0 and {'дурная слава','a bad name'} or {'добрая слава','a good name'} },
    { O.has('charm') and 10 or 0, {'душа компании','life of the party'} },
    { (trust or 0) / 3, {'доверие','trust'} }, { V.Items and V.Items.hasItem(4) and 4 or 0, {'костюм','a suit'} },
    { Hero.trait(p, 'scar') and -4 or 0, {'шрам','the scar'} }, { Hero.trait(p, 'record') and -4 or 0, {'судимость','a record'} },
  }, 3, 95)
end
-- frightening: a bad name works for you, a good one against you
function O.scare(cid, base)
  local p = V.person; local f = fame(cid)
  return calc(base, {
    { k = 1, w = 4 }, { k = 5, w = 2 }, { -f / 3, f < 0 and {'дурная слава','a bad name'} or {'вас считают добрым','they think you are kind'} },
    { (V.Street and V.Street.get().rep or 0) / 3, {'имя на улице','a street name'} }, { Hero.craftLevel(p, 24) / 8, {'выучка','drill'} },
    { Hero.trait(p, 'scar') and 6 or 0, {'шрам','the scar'} }, { O.has('glare') and 12 or 0, {'тяжёлый взгляд','a heavy stare'} },
  }, 3, 95)
end
function O.fight(base, more)
  local p = V.person
  return calc(base, { { k = 1, w = 4 }, { k = 3, w = 3 }, { k = 2, w = 2 }, { Hero.craftLevel(p, 24) / 4, {'выучка','drill'} }, { p.inj and -15 or 0, {'травма','an injury'} }, more }, 4, 94)
end
function O.run(base) return calc(base, { { k = 3, w = 4 }, { k = 2, w = 4 }, { V.Maim and (V.Maim.has(V.person, 'blind') and -40 or V.Maim.has(V.person, 'leg') and -25) or 0, {'увечье','a lasting injury'} }, { Hero.trait(V.person, 'lame') and -20 or 0, {'хромота','a limp'} } }, 5, 95) end
function O.sneak(base) return calc(base, { { k = 3, w = 5 }, { k = 6, w = 3 }, { O.has('soft') and 12 or 0, {'мягкий шаг','a soft step'} }, { Hero.trait(V.person, 'lame') and -8 or 0, {'хромота','a limp'} } }, 5, 95) end
-- how often this hero is chosen as a victim, percent of the usual
function O.prey()
  local p = V.person
  return round(clamp(100 - (O.s(5) - 5) * 9 - (O.s(1) - 5) * 6 - (O.s(6) - 5) * 4 - Hero.craftLevel(p, 24) / 3 - (V.Street and V.Street.get().rep or 0) / 2 + (Hero.age(p) >= 60 and 20 or 0), 20, 190) * (O.has('sense') and 0.6 or 1))
end
function O.hit(n) return dice(100) <= n end

-- ---------------------------------------------------------------- growth and decline
local GROW = 3 -- nobody becomes another person: three points above what one was born with
function O.cap(k)
  local age = Hero.age(V.person)
  local n = min(10, born()[k] + GROW)
  if k <= 3 then n = n - max(0, fl((age - 42) / 8)) elseif k == 6 then n = n - max(0, fl((age - 55) / 10)) end
  return max(2, n)
end
local function tell(k, was, n) V.log(n > was and L('Развитие','Growth') or L('Годы','The years'), Hero.statNames()[k] .. ': ' .. was .. ' → ' .. n .. '.') end
-- pts of a hundred; returns true when the trait has grown
function O.grow(k, pts)
  local p = V.person
  if not p or not p.stats then return false end
  local was = p.stats[k]; S.d[k] = now()
  if was >= O.cap(k) then S.p[k] = min(S.p[k], 60); return false end
  S.p[k] = S.p[k] + max(1, round(pts))
  if S.p[k] >= 100 then S.p[k] = 0; p.stats[k] = was + 1; tell(k, was, was + 1); return true end
  return false
end
function O.sink(k, pts)
  local p = V.person
  local was = p.stats[k]
  S.p[k] = S.p[k] - pts
  if S.p[k] < 0 then
    if was > 2 then S.p[k] = 70; p.stats[k] = was - 1; tell(k, was, was - 1); return true end
    S.p[k] = 0
  end
  return false
end
-- what one session gives: the higher the trait and the older the body, the slower
function O.step(k)
  local p = V.person
  local age = Hero.age(p)
  local n = (12 - p.stats[k]) * 0.9
  if k <= 3 then n = n * (age < 30 and 1.2 or age < 45 and 1 or age < 60 and 0.65 or 0.4) end
  if (p.illness or 0) > 0 or p.inj then n = n * 0.4 end
  return max(1, round(n))
end
local DO = {
  { {'Гири и мешки','Weights and sacks'}, {'Гиря сдалась первой. Завтра она отомстит лестницей.','The weight gave in first. Tomorrow it will take revenge on the stairs.'}, 16 },
  { {'Бег вокруг города','A run round the town'}, {'Собаки бежали рядом до моста, дальше из уважения.','The dogs ran beside you to the bridge, and further out of respect.'}, 18 },
  { {'Турник и мячики','The bar and juggling'}, {'Три мячика в воздухе, четвёртый у кошки.','Three balls in the air, the fourth with the cat.'}, 14 },
  { {'Книги и задачи','Books and problems'}, {'Из пункта А вышел поезд. Теперь вы знаете, зачем.','A train left point A. Now you know why.'}, 8 },
  { {'Театральный кружок','The drama circle'}, {'Вы сыграли дверь. Скрипнули так, что зал обернулся.','You played a door. It creaked so well that the hall turned round.'}, 8 },
  { {'Наблюдать за птицами','Watching birds'}, {'Сорок минут вы следили за дроздом. Дрозд всё это время следил за вами.','For forty minutes you watched a thrush. All that time the thrush watched you.'}, 8 },
}
function O.train(k)
  local p = V.person
  if S.t == now() then V.err = L('На сегодня хватит: растут во сне.', 'Enough for today: one grows while asleep.'); return false end
  if p.inj and k <= 3 then V.err = L('Сначала вылечите травму.', 'Heal the injury first.'); return false end
  if p.energy < DO[k][3] + 10 then V.err = L('Нет сил. Выспитесь.', 'No strength. Get some sleep.'); return false end
  if p.stats[k] >= O.cap(k) then V.err = L('Это ваш предел. Дальше только поддерживать.', 'This is your ceiling. From here one only keeps in shape.'); S.d[k] = now() end
  if not V.Week.spend(60) then return false end
  return App.tx(function()
    S.t = now(); p.energy = p.energy - DO[k][3]
    local n = O.step(k)
    if k == 4 then S.bk = S.bk + 1 end
    if k <= 2 then p.satiety = max(0, p.satiety - 5) end
    O.xp(3); O.said = T(DO[k][2]) .. (O.grow(k, n) and ' ' .. Hero.statNames()[k] .. L(' растёт!', ' is up!') or '')
    return true
  end)
end
function O.read(n) S.bk = S.bk + (n or 1) end
-- does the hero know what things cost? A clever one does, a well-read one does, a merchant or a bookkeeper does. Returns the error of the guess in percent
function O.knows()
  local p = V.person
  local n = max(O.s(4) * 10 + (O.has('trade') and 15 or 0), O.s(4) * 6 + min(40, S.bk * 2), Hero.craftLevel(p, 9) * 2 + 30, Hero.craftLevel(p, 11) * 2 + 30)
  return n >= 70 and max(5, 45 - round((n - 70) * 0.8)) or nil
end
function O.guess(n, salt)
  local e = O.knows()
  if not e then return nil end
  local mid = n * (100 + (V.roll(salt or 1, 977, 2 * e + 1) - e - 1) / 2) / 100
  local r = mid >= 400 and 50 or mid >= 80 and 10 or mid >= 20 and 5 or 1
  return max(1, round(mid * (100 - e / 2) / 100 / r) * r), max(2, round(mid * (100 + e / 2) / 100 / r) * r)
end

-- Once a year: the body first, the eyes later
function O.birthday(p)
  local age = p.age or Hero.age(p); born()
  local function old(k, from, every)
    if age >= from and (age - from) % every == 0 then
      if now() - (S.d[k] or 0) < 60 and dice(2) == 1 then V.log(L('Годы','The years'), Hero.statNames()[k] .. L(': годы отступили перед упражнениями.', ': the years gave way to exercise.')); return end
      if p.stats[k] > 2 then local was = p.stats[k]; p.stats[k] = was - 1; tell(k, was, was - 1) end
    end
  end
  old(1, 46, 4); old(2, 48, 4); old(3, 50, 5); old(6, 58, 6); old(4, 74, 6)
end
local function week(p)
  if not p.alive or not p.stats then return end
  born()
  if (p.illness or 0) >= 2 then O.sink(1, 12); O.sink(2, 18) end
  for _, e in ipairs(p.ail or {}) do if (e.s or 1) >= 2 then O.sink(2, 6); O.sink(1, 4); break end end
  if p.satiety < 12 then O.sink(1, 8) end
  -- what was trained above the gift of nature fades when forgotten
  for k = 1, 6 do if p.stats[k] > born()[k] and now() - (S.d[k] or 0) > (k <= 3 and 70 or 180) then O.sink(k, k <= 3 and 5 or 2) end end
end

local USE = {
  {'груз, удар, угрозы, вас опасаются','loads, blows, threats'}, {'бодрость, бегство, долгие бои','energy, escape, long fights'}, {'замки, карманы, бокс, бесшумный шаг','locks, pockets, boxing, silence'},
  {'реже ловят, знаете цены, учёба','caught less, you know prices, study'}, {'вам реже отказывают и реже нападают','fewer refusals and attacks'}, {'подсказки в играх, меньше улик','hints in games, fewer traces'} }
local function drawTrain(y)
  local p = V.person
  local names = Hero.statNames()
  for k = 1, 6 do
    V.card(8, y, 464, 70)
    V.bold(18, y + 5, names[k] .. ' ' .. p.stats[k], 190, 19)
    V.text(206, y + 7, p.stats[k] >= O.cap(k) and L('предел', 'the ceiling') or L('предел ', 'ceiling ') .. O.cap(k), 90, 16)
    V.text(300, y + 7, T(DO[k][1]), 166, 15, true)
    V.box(18, y + 32, 270, 12); V.ink(20, y + 34, fl(266 * clamp(S.p[k], 0, 100) / 100), 8)
    V.text(18, y + 48, T(USE[k]), 272, 14)
    V.btn(300, y + 28, 166, 39, p.stats[k] >= O.cap(k) and L('Поддержать', 'Keep fit') or '+' .. O.step(k) .. '%', function() O.train(k) end)
    y = y + 72
  end
  V.wrap(O.said or L('Раз в день, 1 час. Тело слабеет от лет, болезней и голода.', 'Once a day, 1 hour. The body weakens with age, illness and hunger.'), y + 2, 444, 20, 2)
end
local function drawPerks(y)
  local p, names = V.person, Hero.statNames()
  local a, b = V.pager(610, #PERK, 6)
  for k = a, b do
    local q = PERK[k]; local on = S.k[q[1]]
    V.card(8, y, 464, 62, function() O.learn(q) end)
    if on then V.box(11, y + 3, 458, 56); V.box(12, y + 4, 456, 54) end
    V.bold(20, y + 7, (on and '● ' or '○ ') .. T(q[4]), 270, 20)
    V.text(296, y + 9, on and L('умеете', 'learned') or names[q[2]] .. ' ' .. p.stats[q[2]] .. '/' .. q[3], 168, 16)
    V.text(20, y + 35, T(q[5]), 440, 16)
    y = y + 66
  end
end
local function draw()
  local p = V.person; local l, x, need, free = O.level()
  V.header(L('Развитие', 'Development'), O.nick() .. L(' · уровень ', ' · level ') .. l .. L(' · опыт ', ' · experience ') .. x .. L(' из ', ' of ') .. need)
  V.box(16, 72, 448, 14); V.ink(18, 74, fl(444 * min(x, need) / need), 10)
  V.wrap(L('Опыт дают работа, сделки, игры и бои. Уровень открывает одно умение. Свободных: ', 'Work, deals, games and fights give experience. A level opens one skill. Free points: ') .. free .. '.', 94, 444, 21, 2)
  V.tabs({ L('Тренировки', 'Training'), free > 0 and L('Умения: ', 'Skills: ') .. '+' .. free or L('Умения', 'Skills') })
  if V.filter == 1 then drawTrain(208) else drawPerks(208) end
  V.bottom(V.back)
end

App.reg('odds', {
  reset = function() S = blank(); O.said = nil end, week_end = week,
  extra = function() return S end,
  setExtra = function(x) S = blank(); for k, v in pairs(x or {}) do S[k] = v end end,
  deal_cards = function(cards) cards[#cards + 1] = { L('Развитие: уровень ', 'Development: level ') .. O.level() .. (S.f > 0 and L(' · новое умение!', ' · a new skill!') or ''), function() O.said = nil; V.open('train', S.f > 0 and 2 or 1) end } end,
  screens = { train = draw },
})
