-- 04_hero_health.lua: 6-attribute Hero (1910..2005), 4-step Childhood Bio, Organism, Sleep & Illness
local V = App.V
local fl, min, max, round, clamp = App.math.fl, App.math.min, App.math.max, App.math.round, App.math.clamp
local L, Ltbl, esc, unesc = V.L, V.Ltbl, V.esc, V.unesc
local W = V.World

local FIRST_M_RU = {'Марк','Артур','Павел','Илья','Лев','Максим','Ян','Артём','Фёдор','Олег'}
local FIRST_M_EN = {'Mark','Arthur','Paul','Ilya','Lev','Max','Jan','Artem','Fedor','Oleg'}
local FIRST_F_RU = {'Нина','Елена','Анна','Мария','Лада','Вера','Алиса','Ольга','Софья','Клара'}
local FIRST_F_EN = {'Nina','Elena','Anna','Maria','Lada','Vera','Alice','Olga','Sofia','Clara'}
local LAST_RU = {'Линд','Майер','Рудин','Северин','Коваль','Берг','Ветров','Белов'}
local LAST_EN = {'Lind','Meyer','Rudin','Severin','Koval','Berg','Vetrov','Belov'}
local STAT_RU = {'Сила','Выносливость','Ловкость','Интеллект','Харизма','Внимательность'}
local STAT_EN = {'Strength','Endurance','Dexterity','Intellect','Charisma','Perception'}
local ILL_RU = {'Нет','Лёгкое недомогание','Тяжёлая болезнь','Критическое состояние'}
local ILL_EN = {'Healthy','Mild illness','Severe illness','Critical condition'}

local Hero = {}

function Hero.statNames() return V.ru and STAT_RU or STAT_EN end
function Hero.illName(lv) return Ltbl(ILL_RU, ILL_EN, (lv or 0) + 1) end

function Hero.rollName(p)
  local fn = p.sex == 1 and (V.ru and FIRST_M_RU or FIRST_M_EN) or (V.ru and FIRST_F_RU or FIRST_F_EN)
  local ln = V.ru and LAST_RU or LAST_EN
  local k = V.rollHero(#ln)
  p.name = fn[V.rollHero(#fn)] .. ' ' .. ln[k] .. (V.ru and p.sex == 2 and (k == 3 or k == 4 or k >= 7) and 'а' or '')
end

-- Editor: age 18..65; six stats 1..10, at the start 24 points in all and 7 at most: an all-round hero is merely average,
-- a strong side costs a weak one, and practice adds up to three to each (V.Odds.cap)
Hero.POINTS, Hero.TOP = 24, 7
function Hero.reroll()
  V.hr = 1 + ((V.hr or 19) + fl(V.now()) % 99991 + V.seq * 17 + V.start * 103) % 100001
  local p = {
    sex = V.rollHero(2),
    age = 17 + min(V.rollHero(40), V.rollHero(40)),
    stats = {2, 2, 2, 2, 2, 2},
    custom = false,
  }
  Hero.rollName(p)
  for _ = 1, Hero.POINTS - 12 do
    local k = V.rollHero(6)
    while p.stats[k] >= Hero.TOP do k = k % 6 + 1 end
    p.stats[k] = p.stats[k] + 1
  end
  p.look = V.Face and V.Face.random(p.sex) or nil
  V.candidate = p
  return p
end

function Hero.freePoints(p)
  local s = p.stats
  return Hero.POINTS - (s[1] + s[2] + s[3] + s[4] + s[5] + s[6])
end

function Hero.birthYear(p)
  return V.base - p.age - (((p.m or 7) > 7 or ((p.m or 7) == 7 and (p.day or 1) > 1)) and 1 or 0)
end

function Hero.age(p)
  if not p then return 22 end
  local by = p.birthY or Hero.birthYear(p)
  local curM = V.current()
  return V.year - by - ((curM < (p.m or 7) or (curM == (p.m or 7) and V.day < (p.day or 1))) and 1 or 0)
end

-- 4-step Pre-Game Biography per TZ ("Биография до первого дня")
function Hero.spawn(cand)
  local Cities = W.Cities()
  local live = {}
  for id, t in ipairs(Cities) do
    if not t.ghost and t.pop > 0 and (not t.roadNet or t.roadNet == W.mainNet) then live[#live + 1] = id end
  end
  local p = cand or V.person or Hero.reroll()
  p.stats = p.stats or {4, 4, 4, 4, 4, 4}
  p.m = p.m or V.rollHero(12)
  p.day = p.day or V.rollHero(28)
  p.birthY = Hero.birthYear(p)

  -- 1. Birth settlement existing in birthY
  local homeId = live[V.rollHero(#live)]
  for _ = 1, 12 do
    local tryId = live[V.rollHero(#live)]
    if (Cities[tryId].founded or 1500) <= p.birthY then homeId = tryId; break end
  end
  p.home = homeId
  local startId = V.rollHero(3) == 1 and live[V.rollHero(#live)] or homeId
  -- The chosen origin may ask for a particular town and then rewrites parts of the biography
  local Story = App.mods.story
  if Story and Story.pickTown then
    local want, native = Story.pickTown(live)
    if want then startId = want; if native then homeId = want; p.home = want end end
  end
  p.startCid = startId
  p.start = Cities[startId].cells[1]
  V.hero, V.sel, V.center = p.start, p.start, p.start

  -- 2. Family background & 3. Real school check
  local homeTown = Cities[homeId]
  local famRoll = V.rollHero(100)
  p.familyTier = famRoll <= 20 and 3 or famRoll <= 68 and 2 or 1 -- 1=poor, 2=modest, 3=well-off
  local hasSchool = homeTown.services and homeTown.services[1] and homeTown.services[1].open > 0
  p.edu = 1 -- 1=literate, 2=school_cert, 3=trade_college, 4=university
  if hasSchool and (p.familyTier >= 2 or V.rollHero(100) <= 55) then
    p.edu = 2
    if p.age >= 21 and p.familyTier == 3 and homeTown.services[2] and homeTown.services[2].open > 0 and p.stats[4] >= 6 then
      p.edu = 4
    elseif p.age >= 20 and p.stats[3] >= 6 and V.rollHero(2) == 1 then
      p.edu = 3
    end
  end

  -- 4. Starting money, chronic trait, housing & organism
  p.cash = p.familyTier == 3 and (85 + V.rollHero(60)) or p.familyTier == 2 and (28 + V.rollHero(30)) or (8 + V.rollHero(14))
  p.chronic = V.rollHero(4) == 1 and 1 or 0 -- 1=dust sensitivity (barn/mine trigger)
  p.housing = startId == homeId and 'relatives' or 'none' -- relatives | rent | own | none
  p.homeCid = startId == homeId and homeId or 0

  -- Organism 0..100
  p.health = 92
  p.energy = 90
  p.satiety = 85
  p.mood = 72
  p.stress = 10
  p.happy = 72
  p.illness = 0       -- 0=none, 1=mild, 2=severe, 3=critical
  p.sleepDebt = 0
  p.rations = 2       -- days of food in pocket
  p.meds = p.chronic > 0 and 1 or 0
  p.bagType = 1       -- 0=none(4L), 1=shoulder(8L), 2=city(18L), 3=hike(40L), 4=expedition(65L)
  p.skills = { work = p.edu >= 3 and 20 or 5, nav = 5, drive = 0, count = p.stats[4] * 4 }
  p.crafts = p.crafts or {} -- Specialized craft levels (1..10 -> 0..100): Leatherworker, Tailor, Metalworker, etc.
  p.travel = 0
  p.alive = true
  p.weeksExp, p.hasRec, p.rentDebt, p.traits = 0, false, 0, {}

  V.person = p
  V.logbook = {}
  if V.log then
    V.log('', L(p.name .. ' начинает самостоятельную жизнь в г. ' .. W.title(Cities[startId]) .. '.',
                                p.name .. ' begins adult life in ' .. W.title(Cities[startId]) .. '.'))
  end
  if V.Know then V.Know.onArrive(startId) end
  if V.Store then V.Store.swapActiveTown(startId) end
  if Story and Story.begin then Story.begin(p, startId) end
  if V.Family then V.Family.begin(p) end
  return p
end

-- Max carry weight & volume per TZ ("Два предела багажа": 4L base + bag; kg = 6 + 2 * Strength)
local BAG_LITERS = {[0]=0, 8, 18, 40, 65}
local BAG_MASS = {[0]=0.0, 0.4, 0.8, 1.6, 2.6}
function Hero.maxVolume(p)
  local _, bv = 0, 0
  if App.mods.transit and App.mods.transit.cargoBonus then _, bv = App.mods.transit.cargoBonus() end
  return App.cfg.baseBagLiters + (BAG_LITERS[p.bagType or 0] or 0) + (bv or 0)
end
function Hero.trait(p, name) return p and p.traits and p.traits[name] end
function Hero.maxWeight(p)
  local bw = (Hero.trait(p, 'lame') and -4 or 0) + (V.Odds and V.Odds.has('pack') and 10 or 0)
  if App.mods.transit and App.mods.transit.cargoBonus then bw = bw + (App.mods.transit.cargoBonus() or 0) end
  return App.cfg.baseCarryKg + App.cfg.strCarryMult * (p.stats and p.stats[1] or 5) + (bw or 0)
end
function Hero.curWeight(p)
  local base = BAG_MASS[p.bagType or 0] + (p.rations or 0) * 0.5 + (p.meds or 0) * 0.1 + (p.tent and 2.8 or 0)
  if App.mods.items_housing and App.mods.items_housing.bagWeight then
    base = base + App.mods.items_housing.bagWeight()
  end
  return round(base * 10) / 10
end
function Hero.curVolume(p)
  local base = (p.rations or 0) * 0.7 + (p.meds or 0) * 0.2 + (p.tent and 6.0 or 0)
  if App.mods.items_housing and App.mods.items_housing.bagVolume then
    base = base + App.mods.items_housing.bagVolume()
  end
  return round(base * 10) / 10
end

-- Walking step energy per TZ ("Настройки первого прототипа" + illness multiplier)
function Hero.stepEnergy(p, hexCost)
  local endu = p.stats and p.stats[2] or 5
  local loadRatio = clamp(Hero.curWeight(p) / max(1, Hero.maxWeight(p)), 0, 1.5)
  local mult = (1.25 - 0.05 * endu) * (1 + 0.4 * loadRatio)
  if Hero.trait(p, 'lame') then mult = mult * (App.mods.items_housing and V.Items.hasItem(15) and 1.2 or 1.5) end
  if V.Maim then mult = mult * V.Maim.step(p) end
  local baseE = math.ceil(hexCost * mult)
  if (p.illness or 0) == 1 then return math.ceil(baseE * 1.25)
  elseif (p.illness or 0) >= 2 then return baseE * 2 end
  return baseE
end

-- The ceiling for health sinks slowly after 50, so a life has a natural end
function Hero.healthCap(p)
  local age = Hero.age(p)
  local cap = 100 - max(0, age - 50) - max(0, age - 70)
  if Hero.trait(p, 'lungs') then cap = cap - 10 end
  return clamp(cap, 25, 100)
end

function Hero.heal(p, n)
  if p.health < Hero.healthCap(p) then p.health = min(Hero.healthCap(p), p.health + n) end
end

-- Chance to fall ill tonight, in tenths of a percent; also used to explain the risk to the player
function Hero.illnessRisk(p, shelterKind)
  local r, why = 2, {}
  local function add(n, ru, en) r = r + n; why[#why + 1] = L(ru, en) end
  local t = W.city(V.hero)
  local m = V.current()
  if m == 12 or m <= 2 then
    if V.Items and V.Items.hasItem(17) then r = r + 0 else add(2, 'зима без тёплой одежды', 'winter without a coat') end
  end
  if t and t.d and t.d.clean <= 3 then add(3, 'грязный город', 'dirty town') end
  if p.satiety < 30 then add(6, 'недоедание', 'hunger') end
  if p.energy < 20 then add(4, 'усталость', 'exhaustion') end
  if (p.stress or 0) > 70 then add(3, 'нервы', 'stress') end
  if Hero.age(p) > 55 then add(2, 'возраст', 'age') end
  if Hero.trait(p, 'lungs') then add(4, 'слабые лёгкие', 'weak lungs') end
  if shelterKind == 'open' then add(V.heat(V.hero) <= 5 and 22 or 10, 'ночь под открытым небом', 'sleeping rough') end
  if V.Events and V.Events.illnessRisk then
    local e = V.Events.illnessRisk(W.S(V.hero))
    if e > 0 then add(e, 'эпидемия', 'epidemic') end
  end
  if V.Odds and V.Odds.has('hard') then r = round(r / 2) end
  return r, why
end

-- Night rest: 75 home/hotel, 60 dorm, 48 tent/coach, 24 open air
function Hero.sleepNight(p, shelterKind, fed)
  local rec = shelterKind == 'home' and App.cfg.sleepHome
    or shelterKind == 'dorm' and App.cfg.sleepDorm
    or (shelterKind == 'tent' or shelterKind == 'ride') and App.cfg.sleepTent
    or App.cfg.sleepOpen
  if V.Odds then rec = rec + (V.Odds.has('wind') and 8 or 0); if V.Odds.has('nine') and p.illness == 0 then Hero.heal(p, 1) end end
  local roof = shelterKind ~= 'open'
  if V.heat(V.hero) <= 0 and not roof then
    rec = fl(rec * 0.5); p.health = max(0, p.health - 6)
  end
  if p.satiety < 25 then rec = fl(rec * 0.65); p.health = max(0, p.health - 3) end
  p.energy = clamp(p.energy + rec, 0, 100)
  -- Nerves rest by a share, so a calm life is calm and a hard one is never at zero
  p.stress = max(0, round((p.stress or 0) * (shelterKind == 'home' and 0.86 or roof and 0.9 or 0.97) - 0.4))
  if p.satiety == 0 then p.health = max(0, p.health - 5) end

  if p.illness == 0 then
    if roof and p.satiety >= 35 then Hero.heal(p, 1) end
    if V.rollHero(1000) <= Hero.illnessRisk(p, shelterKind) then
      p.illness = 1
      V.log(L('Здоровье','Health'), L('Вы простудились и чувствуете слабость.', 'You caught a chill and feel weak.'))
    end
  elseif p.illness == 1 then
    local cure = shelterKind == 'home' and 40 or roof and 25 or 5
    local r = V.rollHero(100)
    if r <= cure then p.illness = 0
    elseif r > (roof and (p.satiety < 30 and 92 or 98) or 80) then p.illness = 2 end
  elseif p.meds > 0 then
    p.meds = p.meds - 1; p.illness = p.illness - 1
  elseif roof and p.satiety >= 35 and V.rollHero(100) <= 12 then
    p.illness = p.illness - 1 -- the body fights on its own, slowly
  else
    p.health = max(0, p.health - (p.illness == 3 and 10 or 4))
  end
  p.happy = clamp(round((p.happy or 70) * 0.85 + (p.mood or 60) * 0.15), 0, 100)
  local m = (p.mood or 60) - ((p.stress or 0) > 60 and 1 or 0)
  p.mood = clamp(m > 60 and m - max(1, fl((m - 60) * 0.1)) or m < 50 and m + 1 or m, 0, 100)
  if p.health <= 0 then p.alive = false; p.deathCause = p.deathCause or (p.satiety == 0 and 'hunger' or p.illness > 0 and 'illness' or 'exhaustion') end
end

-- Once a year, on the birthday
function Hero.birthday(p)
  p.age = Hero.age(p)
  if p.stats and V.Odds then V.Odds.birthday(p) end
  p.health = min(p.health, Hero.healthCap(p))
end

function Hero.migrateFrom11(extra, asSim)
  local nick, nums, book = (extra or ''):match('^|([^|]+)|([%d,]+)|(.*)$')
  local a = {}
  for v in (nums or ''):gmatch('%d+') do a[#a + 1] = tonumber(v) end
  local p = Hero.reroll()
  if nick and #a == 10 then
    p.name, p.sex, p.age = nick, a[1], a[2]
    p.stats = {5, clamp(a[3], 1, 10), 5, 5, 5, clamp(a[4], 1, 10)}
    p.m, p.day, p.home, p.start, p.travel = a[6], a[7], a[8], a[9], a[10]
    p.skills = { work = 10, nav = a[4] * 8, drive = a[5] * 8, count = 20 }
  end
  V.person = Hero.spawn(p)
  if nick and #a == 10 then V.hero = a[9]; V.sel = a[9]; V.center = a[9] end
  V.logbook = {}
  for d in (book or ''):gmatch('[^;]+') do V.logbook[#V.logbook + 1] = d end
end

function Hero.bioLines(p)
  local Cities, Countries = W.Cities(), W.Countries()
  local ht = Cities[p.home or 1] or Cities[1]
  local st = Cities[p.startCid or 1] or ht
  local eduTxt = ({
    L('Базовая грамотность', 'Basic literacy (left school early)'),
    L('Школьный аттестат', 'Secondary school certificate'),
    L('Ремесленное училище', 'Trade school graduate'),
    L('Диплом университета', 'University degree'),
  })[p.edu or 1]
  local famTxt = ({
    L('Семья жила бедно, рано начался подённый труд.', 'The family was poor; day labor began early.'),
    L('Обычная рабочая семья, без долгов и излишеств.', 'A modest working family without debts or luxuries.'),
    L('Обеспеченная семья со сбережениями на старт.', 'A well-off family able to fund a solid start.'),
  })[p.familyTier or 2]
  local moveTxt = p.startCid ~= p.home
    and L('Переезд перед началом пути в г. ', 'Moved before starting out to ') .. W.title(st) .. '.'
    or p.outcast and L('Семья живёт здесь же, но дверь закрыта.', 'The family lives here too, but the door is shut.')
    or p.noKin and L('Родных рядом не осталось.', 'No family is left here.')
    or L('Родные живут здесь же.', 'The family lives here too.')
  local chrTxt = (p.chronic or 0) > 0
    and L('Особенности: пыль в цехах и амбарах вызывает приступы кашля.', 'Trait: dust in barns and workshops triggers coughing fits.')
    or L('Хронических недугов не замечено.', 'No known chronic conditions.')
  return {
    string.format('%02d.%02d.%04d  ·  %s (%s)', p.day or 1, p.m or 7, p.birthY or 1910, W.title(ht), W.title(Countries[ht.country])),
    famTxt,
    L('Образование: ', 'Education: ') .. eduTxt,
    moveTxt,
    chrTxt,
  }
end

-- ============================================================================
-- SPECIALIZED CRAFT PROFESSIONS (Leatherworker, Tailor, Metalworker... -> Wage Bonus!)
-- ============================================================================
local CRAFTS_RU = {
  'Кожевник', 'Ткач и портной', 'Слесарь-металлист', 'Столяр-плотник', 'Гончар-стекольщик',
  'Механик-сборщик', 'Часовщик-ювелир', 'Земледелец', 'Торговец', 'Городской мастер',
  'Учёт и финансы', 'Лечебное дело', 'Наука и школа', 'Право и закон', 'Журналистика', 'Госслужба и политика',
  'Электрик и связист', 'Сантехник', 'Водитель', 'Повар и пекарь', 'Строитель', 'Программист', 'Фото и кино', 'Военное дело', 'Музыка и сцена', 'Море и недра'
}
local CRAFTS_EN = {
  'Leatherworker', 'Weaver & Tailor', 'Metalworker', 'Carpenter', 'Potter & Glazier',
  'Mechanic', 'Watchmaker', 'Farmer', 'Merchant', 'Public Worker',
  'Accounting & Finance', 'Medicine', 'Teaching & Science', 'Law & Justice', 'Journalism', 'Politics & Governance',
  'Electrician & Telecom', 'Plumber', 'Driver', 'Cook & Baker', 'Builder', 'Programmer', 'Photo & Film', 'Soldiering', 'Music and stage', 'Sea and earth'
}

function Hero.craftName(cid) return (V.ru and CRAFTS_RU or CRAFTS_EN)[cid or 3] or CRAFTS_RU[3] end
-- Desk professions: paid for learning, met by people
function Hero.brainy(c) return c ~= nil and (c >= 11 and c <= 16 or c == 22) end
function Hero.craftCount() return #CRAFTS_RU end
function Hero.craftLevel(p, cid) return (p and p.crafts and p.crafts[cid]) or 0 end
function Hero.craftWageBonusPct(p, cid)
  local lvl = Hero.craftLevel(p, cid)
  -- Manual crafts cap at +25%, intellectual and political ones at +40%
  local mult = Hero.brainy(cid) and 0.40 or 0.25
  return fl(lvl * mult)
end

function Hero.craftRankTitle(lvl)
  if lvl >= 90 then return L('Виртуоз','Grandmaster')
  elseif lvl >= 70 then return L('Знаток','Senior Master')
  elseif lvl >= 45 then return L('Мастер','Master')
  elseif lvl >= 20 then return L('Подмастерье','Journeyman')
  else return L('Ученик','Apprentice') end
end

function Hero.gainCraft(p, cid, pts)
  if not p or not cid or cid < 1 or cid > #CRAFTS_RU then return 0 end
  p.crafts = p.crafts or {}
  local cur = p.crafts[cid] or 0
  pts = pts or 1; if pts > 0 and V.Odds and V.Odds.has('learn') then pts = pts + fl(pts / 2) + (pts % 2 == 1 and (V.elapsed or 0) % 2 or 0) end
  local nxt = clamp(cur + pts, 0, 100)
  p.crafts[cid] = nxt
  p.skills.work = max(p.skills.work or 5, nxt)
  return nxt
end

function Hero.pack()
  local p = V.person
  if not p then return '' end
  local s = p.stats or {5,5,5,5,5,5}
  for _, k in ipairs({'cash', 'health', 'energy', 'satiety', 'mood', 'stress', 'happy'}) do p[k] = round(p[k] or 0) end
  local cr = {}
  for k, v in pairs(p.crafts or {}) do if v > 0 then cr[#cr + 1] = k .. ':' .. v end end
  table.sort(cr)
  return table.concat({
    esc(p.name or ''), p.sex or 1, p.age or 22, p.m or 7, p.day or 1, p.birthY or 1910,
    s[1], s[2], s[3], s[4], s[5], s[6],
    p.home or 1, p.startCid or 1, p.start or 1, p.familyTier or 2, p.edu or 1,
    p.cash or 0, p.chronic or 0, esc(p.housing or 'none'), p.homeCid or 0,
    p.health or 90, p.energy or 90, p.satiety or 80, p.mood or 70, p.stress or 0, p.happy or 70,
    p.illness or 0, p.rations or 0, p.meds or 0, p.bagType or 1, p.tent and 1 or 0, p.alive and 1 or 0,
    esc(table.concat(cr, ';'))
  }, ',')
end

function Hero.unpack(raw)
  if not raw or raw == '' then Hero.spawn(); return end
  local t = {}
  for tok in (raw .. ','):gmatch('([^,]*),') do t[#t + 1] = tok end
  if #t < 30 then Hero.spawn(); return end
  local crafts = {}
  if t[34] and t[34] ~= '' then
    for pair in unesc(t[34]):gmatch('[^;]+') do
      local k, v = pair:match('^(%d+):(%d+)$')
      if k then crafts[tonumber(k)] = tonumber(v) end
    end
  end
  V.person = {
    name = unesc(t[1]), sex = tonumber(t[2]) or 1, age = tonumber(t[3]) or 22,
    m = tonumber(t[4]) or 7, day = tonumber(t[5]) or 1, birthY = tonumber(t[6]) or 1910,
    stats = { tonumber(t[7]), tonumber(t[8]), tonumber(t[9]), tonumber(t[10]), tonumber(t[11]), tonumber(t[12]) },
    home = tonumber(t[13]) or 1, startCid = tonumber(t[14]) or 1, start = tonumber(t[15]) or 1,
    familyTier = tonumber(t[16]) or 2, edu = tonumber(t[17]) or 1,
    cash = tonumber(t[18]) or 0, chronic = tonumber(t[19]) or 0,
    housing = unesc(t[20]), homeCid = tonumber(t[21]) or 0,
    health = tonumber(t[22]) or 90, energy = tonumber(t[23]) or 90, satiety = tonumber(t[24]) or 80,
    mood = tonumber(t[25]) or 70, stress = tonumber(t[26]) or 0, happy = tonumber(t[27]) or 70,
    illness = tonumber(t[28]) or 0, rations = tonumber(t[29]) or 0, meds = tonumber(t[30]) or 0,
    bagType = tonumber(t[31]) or 1, tent = tonumber(t[32]) == 1, alive = tonumber(t[33]) ~= 0,
    skills = { work = 10, nav = 10, drive = 0, count = 20 },
    crafts = crafts, weeksExp = 0, hasRec = false, rentDebt = 0, traits = {},
  }
end

-- Everything the old fixed format does not know goes through the extra section
local BASE = {}
for k in ('name sex age m day birthY stats home startCid start familyTier edu cash chronic housing homeCid health energy satiety mood stress happy illness rations meds bagType tent alive crafts job jobTitle'):gmatch('%S+') do BASE[k] = true end
function Hero.extra()
  local out = {}
  for k, v in pairs(V.person or {}) do if not BASE[k] and type(k) == 'string' then out[k] = v end end
  return out
end
function Hero.setExtra(t)
  if not V.person then return end
  for k, v in pairs(t) do V.person[k] = v end
  V.person.traits = V.person.traits or {}
end

V.Hero = Hero
App.reg('hero_health', Hero)
