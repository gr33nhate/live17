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

-- 1-bit scanline portraits (male/female)
local PORT_M = {0x003f00,0x01ffe0,0x03fbb0,0x07de78,0x0ffdfc,0x0fff78,0x0ff808,0x1ff004,0x1fe07c,0x1ce020,0x1a60c8,0x18e004,0x0be002,0x0fc03e,0x07c038,0x0741fc,0x07e008,0x067ff8,0x0e3cf8,0x193ff8,0x3c0ff0,0x7e83c0,0xffc7e0,0xffe3f0,0xfdf3f8,0xfef9fc,0xfffffe}
local PORT_F = {0x003f00,0x01ffc0,0x03ff70,0x07fdf8,0x0fdffc,0x1fff78,0x3ffb08,0x7ff004,0x7fe07c,0x7fe020,0x7de0c8,0x73e004,0x77e002,0x7fc01e,0x37c008,0x6fc038,0x6fc008,0x6fe008,0x5fc078,0x6fc3c0,0x77c200,0x3bc600,0x3de700,0x1f3f80,0x3ff9c0,0x7ffce0,0xfffe70}

local Hero = {}

function Hero.statNames() return V.ru and STAT_RU or STAT_EN end
function Hero.illName(lv) return Ltbl(ILL_RU, ILL_EN, (lv or 0) + 1) end

function Hero.portrait(x, y, sex, scale)
  scale = scale or 4
  local rows = sex == 2 and PORT_F or PORT_M
  for j = 1, #rows do
    local b = rows[j]; local st
    for i = 0, 24 do
      if i < 24 and fl(b / 2 ^ (23 - i)) % 2 == 1 then st = st or i
      elseif st then V.ink(x + st * scale, y + (j - 1) * scale, (i - st) * scale, scale); st = nil end
    end
  end
end

function Hero.rollName(p)
  local fn = p.sex == 1 and (V.ru and FIRST_M_RU or FIRST_M_EN) or (V.ru and FIRST_F_RU or FIRST_F_EN)
  local ln = V.ru and LAST_RU or LAST_EN
  local k = V.rollHero(#ln)
  p.name = fn[V.rollHero(#fn)] .. ' ' .. ln[k] .. (V.ru and p.sex == 2 and (k == 3 or k == 4 or k >= 7) and 'а' or '')
end

-- TZ Editor: Age 18..65; 6 stats scale 1..10, start at 3 each + 15 free points (sum = 33, max 9 before game start!)
function Hero.reroll()
  V.hr = 1 + ((V.hr or 19) + V.now() % 99991 + V.seq * 17 + V.start * 103) % 100001
  local p = {
    sex = V.rollHero(2),
    age = 17 + V.rollHero(48),
    stats = {3, 3, 3, 3, 3, 3},
    custom = false,
  }
  Hero.rollName(p)
  for _ = 1, 15 do
    local k = V.rollHero(6)
    while p.stats[k] >= 9 do k = k % 6 + 1 end
    p.stats[k] = p.stats[k] + 1
  end
  V.candidate = p
  return p
end

function Hero.freePoints(p)
  local s = p.stats
  return 33 - (s[1] + s[2] + s[3] + s[4] + s[5] + s[6])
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
  for id, t in ipairs(Cities) do if not t.ghost and t.pop > 0 then live[#live + 1] = id end end
  local p = cand or V.person or Hero.reroll()
  p.stats = p.stats or {5, 5, 5, 6, 6, 6}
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

  V.person = p
  V.logbook = {}
  if V.log then
    V.log(L('Старт','Start'), L(p.name .. ' начинает самостоятельную жизнь в г. ' .. W.title(Cities[startId]) .. ' ($' .. p.cash .. ').',
                                p.name .. ' begins adult life in ' .. W.title(Cities[startId]) .. ' ($' .. p.cash .. ').'))
  end
  if V.Know then V.Know.onArrive(startId) end
  if V.Store then V.Store.swapActiveTown(startId) end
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
function Hero.maxWeight(p)
  local bw = 0
  if App.mods.transit and App.mods.transit.cargoBonus then bw = App.mods.transit.cargoBonus() end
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
  local baseE = math.ceil(hexCost * mult)
  if (p.illness or 0) == 1 then return math.ceil(baseE * 1.25)
  elseif (p.illness or 0) >= 2 then return baseE * 2 end
  return baseE
end

-- Sleep & overnight recovery per TZ ("Сон и восстановление": 75 home/hotel, 60 dorm, 48 tent, 24 open)
function Hero.sleepNight(p, shelterKind, skipFood)
  local rec = shelterKind == 'home' and App.cfg.sleepHome
    or shelterKind == 'dorm' and App.cfg.sleepDorm
    or shelterKind == 'tent' and App.cfg.sleepTent
    or App.cfg.sleepOpen
  if V.heat(V.hero) <= 0 and shelterKind == 'open' then
    rec = fl(rec * 0.5); p.health = max(0, p.health - 6)
  end
  if p.satiety < 25 then rec = fl(rec * 0.65); p.health = max(0, p.health - 3) end
  p.energy = clamp(p.energy + rec, 0, 100)
  p.stress = max(0, (p.stress or 0) - (shelterKind == 'home' and 8 or 4))
  -- Daily food consumption (unless handled by weekly food plan)
  if not skipFood then
    if (p.rations or 0) > 0 then
      p.rations = p.rations - 1; p.satiety = clamp(p.satiety + 35, 0, 100)
    elseif W.S(V.hero) and p.cash >= 2 then
      p.cash = p.cash - 2; p.satiety = clamp(p.satiety + 30, 0, 100)
    else
      p.satiety = max(0, p.satiety - 28)
      if p.satiety == 0 then p.health = max(0, p.health - 5) end
    end
  end
  -- Mild illness recovery or progression
  if p.illness == 1 then
    if shelterKind == 'home' and V.rollHero(100) <= 45 then p.illness = 0
    elseif shelterKind == 'open' and V.rollHero(100) <= 30 then p.illness = 2 end
  elseif p.illness >= 2 and p.meds > 0 then
    p.meds = p.meds - 1; p.illness = p.illness - 1
  elseif p.illness >= 2 then
    p.health = max(0, p.health - (p.illness == 3 and 14 or 6))
  end
  p.happy = clamp(round(p.happy * 0.85 + p.mood * 0.15), 0, 100)
  if p.health <= 0 then p.alive = false end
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
    L('Базовая грамотность (школу пришлось оставить рано)', 'Basic literacy (left school early)'),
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
    or L('Живёт в родном поселении у родных.', 'Living with relatives in hometown.')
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
  'Учёт и финансы', 'Лечебное дело', 'Наука и школа', 'Право и закон', 'Журналистика', 'Госслужба и политика'
}
local CRAFTS_EN = {
  'Leatherworker', 'Weaver & Tailor', 'Metalworker', 'Carpenter', 'Potter & Glazier',
  'Mechanic', 'Watchmaker', 'Farmer', 'Merchant', 'Public Worker',
  'Accounting & Finance', 'Medicine', 'Teaching & Science', 'Law & Justice', 'Journalism', 'Politics & Governance'
}

function Hero.craftName(cid) return (V.ru and CRAFTS_RU or CRAFTS_EN)[cid or 3] or CRAFTS_RU[3] end
function Hero.craftCount() return #CRAFTS_RU end
function Hero.craftLevel(p, cid) return (p and p.crafts and p.crafts[cid]) or 0 end
function Hero.craftWageBonusPct(p, cid)
  local lvl = Hero.craftLevel(p, cid)
  -- Manual crafts cap at +45%; Intellectual & political professions scale up to +80%!
  local mult = (cid and cid >= 11) and 0.80 or 0.45
  return fl(lvl * mult)
end

function Hero.craftRankTitle(lvl)
  if lvl >= 90 then return L('Виртуоз','Grandmaster')
  elseif lvl >= 70 then return L('Старший мастер','Senior Master')
  elseif lvl >= 45 then return L('Мастер','Master')
  elseif lvl >= 20 then return L('Подмастерье','Journeyman')
  else return L('Ученик','Apprentice') end
end

function Hero.gainCraft(p, cid, pts)
  if not p or not cid or cid < 1 or cid > #CRAFTS_RU then return 0 end
  p.crafts = p.crafts or {}
  local cur = p.crafts[cid] or 0
  local nxt = clamp(cur + (pts or 1), 0, 100)
  p.crafts[cid] = nxt
  p.skills.work = max(p.skills.work or 5, nxt)
  return nxt
end

function Hero.pack()
  local p = V.person
  if not p then return '' end
  local s = p.stats or {5,5,5,5,5,5}
  local cr = {}
  for k, v in pairs(p.crafts or {}) do if v > 0 then cr[#cr + 1] = k .. ':' .. v end end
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
    crafts = crafts,
  }
end

V.Hero = Hero
App.reg('hero_health', Hero)
