-- 10_business.lua: Industrial Branches, Multi-Workshop Lines (1->3), Staff & Overstaffing Curve, Manager Candidates, Cashbox/Liquidation & Factory Emergencies
local V = App.V
local fl, min, max, round, clamp = App.math.fl, App.math.min, App.math.max, App.math.round, App.math.clamp
local L, esc, unesc = V.L, V.esc, V.unesc
local W, Civic = V.World, V.Civic

-- Formats: { id, ru, en, setupCost, slotsPerShop, unitsPerSlot, unitCost, sellPrice, rent, delivery, upkeep, startWorkers, illegal }
local FORMATS = {
  {1, 'Рыночный ларёк',        'Market stall',            180,   1, 50, 3,  5,   25,   12,    5,   0, false},
  {2, 'Магазин',               'Retail shop',            6500,   2, 45, 4, 7.5,   45,   18,    8,   1, false},
  {3, 'Мастерская',            'Craft workshop',         12000,   6, 30, 5, 10,   70,   28,   18,   4, false},
  {4, 'Фабрика',               'Factory',              200000,  40, 48, 6, 10,  800,  280,  180,  30, false},
  {5, 'Промышленный завод',    'Industrial plant',    2200000, 240, 70, 7, 11, 6400, 2200, 1400, 200, false},
  {6, 'Подпольный тотализатор','Underground bookie',      700,   2, 35, 2,  7,   18,    0,    6,   1, true},
  {7, 'Ростовщическая касса',  'Shadow loan office',     1500,   2, 45, 2,  8,   22,    0,    8,   1, true},
  {8, 'Подпольный цех',        'Bootleg workshop',       2900,   6, 50, 3,  8,   70,   20,   24,   4, true},
  {9, 'Универмаг',             'Department store',     400000,  20, 45, 4,  8, 1300,  400,  280,  60, false},
}
-- How many times bigger than a corner workshop the format is: accidents, tax steps and the till follow it
local SIZE = { 1, 1, 2, 10, 40, 1, 1, 2, 10 }
-- 5 Real Industrial Branches: Raw Input + 3 Progressive Workshop Product Lines (Цех №1 -> Цех №2 -> Цех №3)!
local BRANCHES = {
  {1, 'Металлообработка', 'Metalworks',
    'Чугун, прокат и медь', 'Cast iron, steel & copper',
    {'Кастрюли и посуда', 'Отопительные батареи', 'Инструмент и станки'},
    {'Cookware & pots',   'Heating radiators',    'Tools & machinery'},
    3, {[1]=true,[6]=true,[15]=true,[16]=true,[18]=true,[19]=true,[26]=true,[31]=true}},
  {2, 'Текстиль и кожа', 'Textiles & Leather',
    'Хлопок, шерсть и кожа', 'Cotton, wool & hides',
    {'Постельное бельё', 'Верхняя одежда', 'Кожаная обувь и сумки'},
    {'Bed linen & cloth','Outerwear & suits','Leather boots & bags'},
    1, {[8]=true,[9]=true,[10]=true,[28]=true,[29]=true,[30]=true}},
  {3, 'Дерево и мебель', 'Wood & Paper',
    'Круглый лес и доски', 'Timber & planks',
    {'Тара и доски', 'Домашняя мебель', 'Бумага и отделка'},
    {'Crates & lumber','Home furniture','Paper & joinery'},
    4, {[13]=true,[23]=true,[24]=true}},
  {4, 'Пищевой комбинат', 'Food Processing',
    'Зерно, рыба и мясо', 'Grain, fish & meat',
    {'Мука, хлеб и крупы', 'Консервы и колбасы', 'Кондитерская и напитки'},
    {'Bread & flour',      'Canned meat & fish', 'Confectionery & drinks'},
    8, {[17]=true,[22]=true,[25]=true}},
  {5, 'Электротехника и авто', 'Electrics & Auto',
    'Свинец, кабель и резина', 'Lead, cable & rubber',
    {'Аккумуляторы и батареи', 'Приборы и насосы', 'Автозапчасти и моторы'},
    {'Storage batteries',      'Pumps & appliances','Auto parts & engines'},
    6, {[2]=true,[4]=true,[7]=true,[11]=true,[12]=true,[14]=true,[20]=true,[21]=true,[27]=true,[32]=true,[33]=true}},
}

-- Exact mapping from all 33 world factory goods (`t.items[1]`) to Branch 1..5 (Battery plant -> Branch 5, NEVER threads!)
local GOOD_TO_BRANCH = {
  [1]=1,[2]=5,[3]=1,[4]=5,[5]=1,[6]=1,[7]=5,[8]=2,[9]=2,[10]=2,[11]=5,[12]=5,[13]=3,[14]=5,
  [15]=1,[16]=1,[17]=4,[18]=1,[19]=1,[20]=5,[21]=5,[22]=4,[23]=3,[24]=3,[25]=4,[26]=1,[27]=5,
  [28]=2,[29]=2,[30]=5,[31]=1,[32]=5,[33]=5,
}

-- 3 Manager Tiers (chosen from real candidates: Junior / Experienced / Executive Director)
local MGR_TIERS = {
  {1, 'Младший управляющий',    'Junior clerk',       28, 20, 1.08, 1.00, 2, 0.85}, -- exp 28, $20/wk, +8% raw cost, max 2 workshops
  {2, 'Начальник производства','Operations manager', 64, 44, 0.96, 1.08, 3, 0.50}, -- exp 64, $44/wk, -4% raw cost, 3 workshops, -50% accidents
  {3, 'Коммерческий директор','Executive director',  92, 76, 0.85, 1.22, 5, 0.25}, -- exp 92, $76/wk, -15% raw cost, +22% sales, -75% accidents
}

local PRICE_MODES_RU = {'Демпинг (сбыт+)','Рыночная цена','Премиум (маржа+)'}
local PRICE_MODES_EN = {'Discount (volume)','Market price','Premium (margin)'}

local Biz = {
  nextId = 1,
  firms = {},
  selIdx = 1,
  chosenBranch = 1,
  pendingEvent = nil, -- Industrial emergency requiring player decision! { firmId, title, desc, opts }
  FORMATS = FORMATS, SIZE = SIZE,
}
function Biz.size(f) return SIZE[f.fmt] or 1 end
-- money that goes into the till on the first day: raw stock for a week and a week of wages
function Biz.start(fmt)
  local d = FORMATS[fmt]
  local n = d[5] * d[6] * d[7] * (fmt == 9 and 4 or 1) + d[12] * 34 + 20
  local s = n >= 10000 and 1000 or n >= 1000 and 100 or 10
  return round(n / s) * s
end
function Biz.debtLimit(f) return f.illegal and 55 or max(55, round(Biz.start(f.fmt) * 0.4)) end
-- A stall, a shop and a department store sell; the rest make things
function Biz.retail(f) return f.fmt <= 2 or f.fmt == 9 end
local function built(f) return V.Plant and V.Plant.has(f) end

function Biz.branchDef(bid) return BRANCHES[bid or 1] or BRANCHES[1] end
function Biz.branchName(bid) local b = Biz.branchDef(bid); return L(b[2], b[3]) end
function Biz.rawName(bid) local b = Biz.branchDef(bid); return L(b[4], b[5]) end

function Biz.activeProductsLine(f)
  if f.illegal then return L('Теневой оборот','Shadow operations') end
  if built(f) then return V.Plant.line(f) end
  local b = Biz.branchDef(f.prof or 1)
  local list = V.ru and b[6] or b[7]
  local w = clamp(f.level or 1, 1, 3)
  local out = {}
  for i = 1, w do out[#out + 1] = list[i] end
  return table.concat(out, ' + ')
end

function Biz.nextWorkshopProduct(f)
  local b = Biz.branchDef(f.prof or 1)
  local list = V.ru and b[6] or b[7]
  local nxt = (f.level or 1) + 1
  return list[nxt] or L('Модернизация линии','Line modernization')
end

-- Optimal worker slots from open workshops (`slotsPerShop * workshops`)
function Biz.optimalStaff(f)
  if built(f) then return V.Plant.stats(f).slots end
  local d = FORMATS[f.fmt] or FORMATS[1]
  return max(1, d[5] * (f.level or 1))
end

function Biz.weekNeed(f)
  if built(f) then return fl(V.Plant.stats(f).cap) end
  return Biz.optimalStaff(f) * FORMATS[f.fmt][6]
end

function Biz.workerWeeklyWage(f)
  local t = W.Cities()[f.cid]
  return clamp(round((Civic.meanWeeklyWage(t) or 34) * 0.68), 14, 60)
end

-- Check if city `cid` produces raw/intermediate inputs for branch `bid`
function Biz.cityProducesBranch(cid, bid)
  local c = W.Cities()[cid]
  if not c or c.ghost then return false, nil end
  local b = Biz.branchDef(bid)
  if c.now > 0 and c.items then
    for k = 1, min(3, #c.items) do
      local g = c.items[k]
      if b[9][g] then return true, W.goods(g) end
    end
  end
  local h = c.cells[1]
  if bid == 1 and W.oreAt(h) then return true, L('Местная руда/металл','Local ore') end
  if bid == 2 and (W.B(h) == 3 or W.farmAt(h)) then return true, L('Местные шкуры и хлопок','Local hides & cotton') end
  if bid == 3 and W.B(h) == 1 then return true, L('Местная лесопилка','Local timber') end
  if bid == 4 and (W.farmAt(h) or W.B(h) == 2) then return true, L('Местные фермы','Local farms') end
  return false, nil
end

function Biz.scanSupplyChain(cid, bid)
  local localOk, localGood = Biz.cityProducesBranch(cid, bid)
  local bestNeighborCid, bestNeighborGood, bestDist = nil, nil, 999
  local cHome = W.Cities()[cid]
  if cHome then
    local x1, y1 = W.xy(cHome.cells[1])
    for ncid, nc in ipairs(W.Cities()) do
      if ncid ~= cid and not nc.ghost then
        local ok, gname = Biz.cityProducesBranch(ncid, bid)
        if ok then
          local x2, y2 = W.xy(nc.cells[1])
          local d = math.abs(x1 - x2) + math.abs(y1 - y2)
          if d < bestDist then bestDist, bestNeighborCid, bestNeighborGood = d, ncid, gname end
        end
      end
    end
  end
  return { localOk = localOk, localGood = localGood, neighborCid = bestNeighborCid, neighborGood = bestNeighborGood, neighborDist = bestDist }
end

function Biz.effectiveSupplyCosts(f)
  local a, b, c = Biz.supplyBase(f)
  if built(f) then a = max(1, round(a * V.Plant.stats(f).raw * 10) / 10) end
  return a, b, c
end
function Biz.supplyBase(f)
  local d = FORMATS[f.fmt] or FORMATS[1]
  if f.illegal then return f.unitCost, f.delivery, L('Теневые каналы','Shadow channels') end
  if (f.supplyMode or 0) == 0 then return f.unitCost, f.delivery, L('Базовый опт','Standard wholesale') end
  local mgrMult = (f.mgrTier and MGR_TIERS[f.mgrTier]) and MGR_TIERS[f.mgrTier][6] or 1.0
  local sc = Biz.scanSupplyChain(f.cid, f.prof or 1)
  if f.supplyMode == 1 then
    if sc.localOk then
      return max(1, round(d[7] * 0.75 * mgrMult * 10) / 10), 0, L('Местное сырьё (-25%)','Local raw (-25%)')
    else
      return max(1, round(d[7] * 1.12 * mgrMult * 10) / 10), f.delivery, L('Перекупщики (+12%)','Middlemen (+12%)')
    end
  else
    if sc.neighborCid then
      local nc = W.Cities()[sc.neighborCid]
      local hasVeh = V.Transit and #V.Transit.vehicles > 0
      local deliv = hasVeh and max(2, round(sc.neighborDist * 0.6 * SIZE[f.fmt])) or max(5, round(sc.neighborDist * 1.3 * SIZE[f.fmt]))
      return max(1, round(d[7] * 0.72 * mgrMult * 10) / 10), deliv, L('Завоз из г. ','From ') .. W.title(nc)
    else
      return max(1, round(d[7] * 1.08 * mgrMult * 10) / 10), f.delivery, L('Дальний опт','Distant supply')
    end
  end
end

function Biz.hasFirmIn(cid)
  for _, f in ipairs(Biz.firms) do if f.cid == cid and f.cond > 0 then return true end end
  return false
end

function Biz.raidRiskPct(f)
  if not f or not f.illegal or f.conserved or f.cond <= 0 then return 0 end
  return (V.Ward.raid(f))
end

-- Generate 3 named Manager Candidates for city `cid`
function Biz.listManagerCandidates(cid, f)
  local big = (f and Biz.size(f) or 1) ^ 0.6 -- who runs two hundred people is paid for it
  local out = {}
  for tier = 1, 3 do
    local mt = MGR_TIERS[tier]
    local nm = Civic.mayor({ originId = cid * 19 + tier * 11 })
    out[tier] = {
      tier = tier, name = nm, role = L(mt[2], mt[3]),
      exp = mt[4], salary = round(mt[5] * big), maxShops = mt[8],
    }
  end
  return out
end

function Biz.hireManager(f, cand)
  if not f then return false end
  return App.tx(function()
    if not cand then
      f.hasManager = false; f.mgrTier = 0; f.mgrName = ''; f.mgrPay = 0
    else
      f.hasManager = true; f.mgrTier = cand.tier; f.mgrName = cand.name; f.mgrPay = cand.salary
      V.log(L('Кадры','Staff'), L('В «' .. f.name .. '» нанят управляющий ' .. cand.name .. ' (опыт ' .. cand.exp .. ', $' .. cand.salary .. '/нед).', 'Hired manager ' .. cand.name))
    end
    return true
  end)
end

function Biz.openNew(cid, fmtId, initialCashbox, customName, forceLicensed, branchOverride)
  local p = V.person; local t = W.Cities()[cid]; local d = FORMATS[fmtId]
  if not p or not t or t.ghost or not d then return false, L('Недоступно','Unavailable') end
  local inject = initialCashbox or 0
  local totalNeed = d[4] + inject
  if p.cash < totalNeed then return false, L('Нужно ','Need ') .. V.dollars(totalNeed) end
  local cRate = W.Countries()[t.country].rate or 5
  local isIllegal = d[13] and not forceLicensed
  local bid = branchOverride or Biz.chosenBranch or 1
  return App.tx(function()
    p.cash = p.cash - totalNeed
    local id = Biz.nextId; Biz.nextId = Biz.nextId + 1
    local sc = Biz.scanSupplyChain(cid, bid)
    local bestSupply = branchOverride == nil and 0 or ((not sc.localOk and sc.neighborCid) and 2 or 1)
    local nm = customName or ((isIllegal or fmtId == 9 or fmtId <= 2) and L(d[2], d[3]) or (L(d[2], d[3]) .. ' · ' .. Biz.branchName(bid)))
    local f = {
      id = id, cid = cid, fmt = fmtId, prof = bid,
      name = nm, cash = inject, stock = 0,
      unitCost = d[7], sellPrice = d[8],
      priceMode = 2, supplyMode = bestSupply,
      rent = d[9], delivery = d[10], upkeep = d[11],
      taxPct = isIllegal and 0 or clamp(round(cRate * 0.25), 3, 12),
      workers = branchOverride == nil and d[12] or max(1, d[12]),
      hasManager = false, mgrTier = 0, mgrName = '', mgrPay = 0,
      autoDiv = false, reserve = Biz.start(fmtId),
      conserved = false, cond = 9, level = 1, illegal = isIllegal,
      acqK = 0, acqU = 0, lastSales = 0, lastProfit = 0, lastEvent = '',
    }
    Biz.firms[#Biz.firms + 1] = f
    Biz.selIdx = #Biz.firms
    if V.log then V.log(L('Дело','Business'), L('Открыто: ' .. nm .. ' в г. ' .. W.title(t) .. '.', 'Opened ' .. nm)) end
    return true, f
  end)
end

-- Acquire existing town shop (`k=19`) or factory (`k=13` -> auto-detect exact industrial branch of `t.items[1]`!)
function Biz.acquireExisting(cid, k, u, ask)
  local p = V.person; local t = W.Cities()[cid]
  if not p or not t or t.ghost or not t.business or not t.business[k] then return false, L('Объект недоступен','Unavailable') end
  for _, ef in ipairs(Biz.firms) do
    if ef.cid == cid and ef.acqK == k and ef.acqU == u then return false, L('Уже принадлежит вам','Already owned') end
  end
  local _, _, _, condScore, closed = Civic.company(t, k, u)
  local fmtId = k == 13 and 5 or 2
  local d = FORMATS[fmtId]
  local askPrice = ask or round(d[4] * (closed and 0.55 or 1.15) * max(2, condScore) / 8)
  if p.cash < askPrice then return false, L('Запрошенная цена: ','Asking price: ') .. V.dollars(askPrice) end
  local detectedBranch = (k == 13 and t.items and GOOD_TO_BRANCH[t.items[1]]) or Biz.chosenBranch or 1
  return App.tx(function()
    p.cash = p.cash - askPrice
    local id = Biz.nextId; Biz.nextId = Biz.nextId + 1
    local nm = k == 13 and (L('Завод «','Plant "') .. W.product(t, 1) .. '»') or select(2, Civic.shopProfile(t, u))
    local f = {
      id = id, cid = cid, fmt = fmtId, prof = detectedBranch, name = nm,
      cash = Biz.start(fmtId), stock = round(d[5] * d[6] * 0.3),
      unitCost = d[7], sellPrice = d[8], priceMode = 2, supplyMode = 1,
      rent = 0, delivery = d[10], upkeep = d[11], taxPct = 5,
      workers = d[12], hasManager = false, mgrTier = 0, mgrName = '', mgrPay = 0,
      autoDiv = false, reserve = Biz.start(fmtId),
      conserved = false, cond = max(3, condScore), level = 1, illegal = false,
      acqK = k, acqU = u, lastSales = 0, lastProfit = 0, lastEvent = '',
    }
    Biz.firms[#Biz.firms + 1] = f
    Biz.selIdx = #Biz.firms
    if V.Town then V.Town.touch(); V.Town.settle(cid) end
    if V.log then V.log(L('Покупка дела','Acquisition'), L('Куплен «' .. nm .. '» (отрасль: ' .. Biz.branchName(detectedBranch) .. ').', 'Bought ' .. nm)) end
    return true, f
  end)
end

-- Open new workshop line (Цех №2 -> Цех №3 -> модернизация до Ур.5)
function Biz.upgradeCost(f)
  local d = FORMATS[f.fmt] or FORMATS[1]
  return round(d[4] * 0.60 * (f.level or 1))
end

function Biz.upgradeFirm(f)
  local p = V.person
  if not f or f.cond <= 0 then return false, L('Предприятие закрыто','Enterprise closed') end
  if (f.level or 1) >= 5 then return false, L('Все цеха и линии уже открыты (Ур.5)!','Max level 5 reached!') end
  local cost = Biz.upgradeCost(f)
  if p.cash < cost then return false, L('Нужно в кошельке ','Upgrade costs ') .. V.dollars(cost) end
  local newProd = Biz.nextWorkshopProduct(f)
  return App.tx(function()
    p.cash = p.cash - cost
    if built(f) then V.Plant.grow(f) else f.level = (f.level or 1) + 1 end
    f.cond = min(10, (f.cond or 8) + 2)
    f.lastEvent = (f.level <= 3 and not f.illegal)
      and L('Открыт Цех №' .. f.level .. ': ' .. newProd .. '!', 'Opened Workshop #' .. f.level .. ': ' .. newProd .. '!')
      or L('Расширена мощность (Ур.' .. f.level .. ')!', 'Expanded capacity (Lv.' .. f.level .. ')!')
    if V.log then V.log(L('Расширение','Expansion'), f.name .. ' — ' .. f.lastEvent) end
    return true
  end)
end

-- Sell / Liquidate & Close Enterprise cleanly (returns cashbox + stock value + 55% equipment value to hero wallet!)
function Biz.liquidationValue(f)
  if not f then return 0 end
  local d = FORMATS[f.fmt] or FORMATS[1]
  local equipVal = round(d[4] * (1 + ((f.level or 1) - 1) * 0.4) * (max(0, f.cond) / 10.0) * 0.55)
  local stockVal = round((f.stock or 0) * (f.unitCost or 2) * 0.8)
  return max(0, (f.cash or 0) + stockVal + equipVal)
end

function Biz.closeAndSellFirm(idx)
  local f = Biz.firms[idx]; local p = V.person
  if not f or not p then return false end
  local payout = Biz.liquidationValue(f)
  return App.tx(function()
    p.cash = p.cash + payout
    if V.Under and V.Under.bookie and V.Under.bookie.cid == f.cid and f.fmt == 6 then
      V.Under.bookie = nil
    end
    if V.log then V.log(L('Продажа дела','Business Sold'), L('Закрыто и продано «' .. f.name .. '» (получено +$' .. payout .. ').', 'Sold ' .. f.name .. ' (+$' .. payout .. ').')) end
    table.remove(Biz.firms, idx)
    Biz.selIdx = clamp(Biz.selIdx, 1, max(1, #Biz.firms))
    return true, payout
  end)
end

function Biz.transferCash(f, deltaFromHero)
  local p = V.person
  if not f or not p or deltaFromHero == 0 then return false end
  if deltaFromHero > 0 and p.cash < deltaFromHero then return false, L('Не хватает денег в кошельке','Not enough personal cash') end
  if deltaFromHero < 0 and f.cash < (-deltaFromHero) then return false, L('В кассе дела меньше этой суммы','Not enough firm cash') end
  return App.tx(function()
    p.cash = p.cash - deltaFromHero
    f.cash = f.cash + deltaFromHero
    return true
  end)
end

function Biz.buyBatch(f, qty)
  if not f or f.cond <= 0 or qty <= 0 then return false end
  local uCost = (f.supplyMode or 0) == 0 and f.unitCost or select(1, Biz.effectiveSupplyCosts(f))
  local cost = round(qty * uCost)
  if f.cash < cost then return false, L('Нужно в кассе ','Firm cash needed: ') .. V.dollars(cost) end
  return App.tx(function()
    f.cash = f.cash - cost
    f.unitCost = uCost
    f.stock = (f.stock or 0) + qty
    return true
  end)
end

-- Emergency money: firm cash first, then the owner's wallet, the rest becomes the firm's debt
function Biz.payFrom(f, amt)
  local p = V.person
  local a = clamp(f.cash, 0, amt); f.cash = f.cash - a; amt = amt - a
  local b = clamp(p.cash, 0, amt); p.cash = p.cash - b; amt = amt - b
  f.cash = f.cash - amt
end

-- Trigger rare industrial emergencies (Lathe injury, Workshop fire, Worker strike!)
local buildEmergency
local function maybeTriggerEmergency(f, led)
  if V.jailed and V.jailed() then return false end
  if Biz.pendingEvent or f.illegal or Biz.retail(f) or f.conserved then return false end
  local mgrSafety = (f.mgrTier and MGR_TIERS[f.mgrTier]) and MGR_TIERS[f.mgrTier][9] or 1.0
  local chance = round(14 * mgrSafety * (built(f) and V.Plant.stats(f).calm or 1))
  if V.rollHero(100) > chance then return false end

  local kind = V.rollHero(3)
  Biz.pendingEvent = buildEmergency(f, kind)
  Biz.pendingEvent.kind = kind
  if led then led.stopReason = Biz.pendingEvent.title end
  return true
end

-- Built from the firm and the kind only, so a saved emergency can be restored after a reload
buildEmergency = function(f, kind)
  local z = Biz.size(f)
  local p = V.person
  if kind == 1 then
    return {
      firmId = f.id,
      title = L('ЧП в цеху · Травма у станка!', 'Factory Emergency · Machine Injury!'),
      desc = L('На предприятии «' .. f.name .. '» токарю намотало рукав на вал станка! Цех остановлен, рабочие ждут вашего решения:',
               'At "' .. f.name .. '", a machinist\'s sleeve caught in a lathe! The shop floor has stopped and awaits your decision:'),
      opts = {
        { L('Оплатить врача, пособие семье и кожухи (-$' .. 85 * z .. ')', 'Pay clinic, family aid & safety guards (-$' .. 85 * z .. ')'), function()
          App.tx(function()
            Biz.payFrom(f, 85 * z)
            f.lastEvent = L('Оплачено лечение рабочего и защита станков', 'Paid medical care & safety guards')
            V.log(L('ЧП на заводе','Emergency'), f.name .. ': ' .. f.lastEvent)
            Biz.pendingEvent = nil
          end)
        end },
        { L('Списать на вину самого рабочего (-$' .. 15 * z .. ', риск суда!)', 'Blame the worker (-$' .. 15 * z .. ', inspection & court risk!)'), function()
          App.tx(function()
            Biz.payFrom(f, 15 * z); f.cond = max(1, f.cond - 1)
            f.lastEvent = L('Цех возмущён отказом помочь раненому!', 'Workers angry over injury handling!')
            if V.rollHero(100) <= 50 and V.EduLaw then
              V.EduLaw.openCase(f.cid, L('Нарушение охраны труда','Workplace safety violation'), 180 * z, 14, 4)
            end
            V.log(L('Скандал','Scandal'), f.name .. L(': жалоба в инспекцию после травмы токаря!', ': a complaint to the inspectors after the injury!'))
            Biz.pendingEvent = nil
          end)
        end },
      }
    }
  elseif kind == 2 then
    return {
      firmId = f.id,
      title = L('ЧП · Возгорание в цеху!', 'Emergency · Workshop Fire!'),
      desc = L('На складе сырья «' .. f.name .. '» вспыхнула проводка! Огонь подбирается к станкам:',
               'Wiring caught fire near the raw material bay at "' .. f.name .. '"!'),
      opts = {
        { L('Вызвать бригаду и заменить щиток (-$' .. 70 * z .. ', спасти склад)', 'Pay fire & electrical crew (-$' .. 70 * z .. ', save stock)'), function()
          App.tx(function()
            Biz.payFrom(f, 70 * z)
            f.lastEvent = L('Пожар быстро потушен, цех спасён (-$' .. 70 * z .. ')', 'Fire contained, stock saved (-$' .. 70 * z .. ')')
            V.log(L('Пожар','Fire'), f.name .. ': ' .. f.lastEvent)
            Biz.pendingEvent = nil
          end)
        end },
        { L('Тушить самим ($0 · сгорит сырьё и пострадают станки)', 'Fight fire ourselves ($0 · lose stock & -3 cond)'), function()
          App.tx(function()
            f.stock = 0; f.cond = max(1, f.cond - 3)
            f.lastEvent = L('Сгорел склад сырья, станки обгорели (-3 сост.)!', 'Raw stock burned, machines damaged (-3)!')
            V.log(L('Пожар','Fire'), f.name .. ': ' .. f.lastEvent)
            Biz.pendingEvent = nil
          end)
        end },
      }
    }
  else
    return {
      firmId = f.id,
      title = L('Конфликт · Угроза стачки рабочих', 'Labor Dispute · Strike Threat'),
      desc = L('Сотрудники «' .. f.name .. '» требуют недельной надбавки $' .. 40 * z .. ' за тяжёлые смены, иначе остановят станки:',
               'Workers at "' .. f.name .. '" demand a $' .. 40 * z .. ' bonus this week or threaten a walkout:'),
      opts = {
        { L('Выплатить премию бригаде (-$' .. 40 * z .. ', сбыт +20%)', 'Pay crew bonus (-$' .. 40 * z .. ', output +20%)'), function()
          App.tx(function()
            Biz.payFrom(f, 40 * z); f.boost = 1
            f.lastEvent = L('Премия выплачена — бригада перевыполнила план!', 'Bonus paid — crew boosted output!')
            Biz.pendingEvent = nil
          end)
        end },
        { L('Жёстко отказать (простой цеха на неделю!)', 'Refuse demands (1-week strike shutdown!)'), function()
          App.tx(function()
            f.idle = 1
            f.lastEvent = L('Цех простоит неделю из-за забастовки!', 'The shop will stand idle for a week!')
            V.log(L('Стачка','Strike'), f.name .. ': ' .. f.lastEvent)
            Biz.pendingEvent = nil
          end)
        end },
      }
    }
  end
end

function Biz.bankrupt(f, led)
  f.cond = 0; f.stock = 0; f.conserved = true
  f.lastEvent = L('Дело «' .. f.name .. '» разорилось.', '"' .. f.name .. '" went bankrupt.')
  V.log(L('Банкротство','Bankrupt'), f.lastEvent)
  if led then led.stopReason = f.lastEvent end
end

function Biz.reopen(f) return 30 * Biz.size(f) end
function Biz.setConserved(f, on)
  local p = V.person
  if on then return App.tx(function() f.conserved = true; f.rest = 0; f.lastEvent = L('Дело заморожено: расходов нет.', 'Mothballed: no costs.'); return true end) end
  if f.cond < 2 then return false, L('Сначала ремонт: оборудование разбито.', 'Repair first: the equipment is wrecked.') end
  local c = Biz.reopen(f)
  if p.cash < c then return false, L('Нужно ', 'You need ') .. V.dollars(c) .. '.' end
  return App.tx(function() p.cash = p.cash - c; f.conserved = false; f.lastEvent = L('Дело снова открыто.', 'Open again.'); return true end)
end

function Biz.repairCost(f) return max(8, round((FORMATS[f.fmt] or FORMATS[1])[4] * 0.05)) end
function Biz.repair(f)
  local p, c = V.person, Biz.repairCost(f)
  if f.cond >= 10 then return false, L('Оборудование в порядке.', 'The equipment is fine.') end
  if p.cash + max(0, f.cash) < c then return false, L('Нужно ', 'You need ') .. V.dollars(c) end
  return App.tx(function() Biz.payFrom(f, c); f.cond = min(10, f.cond + 2); return true end)
end

function Biz.stepFirmWeek(f, demandOverride, led)
  if not f or f.cond <= 0 then return 0 end
  local t = W.Cities()[f.cid]
  if not t or t.ghost or f.conserved then
    -- A closed shop wears out slowly: one point a month
    f.rest = (f.rest or 0) + 1
    if f.rest % 4 == 0 or not t or t.ghost then f.cond = max(0, f.cond - 1) end
    f.lastSales = 0; f.lastProfit = 0
    return 0
  end
  local inPrison = V.EduLaw and (V.EduLaw.prisonDays or 0) > 0
  local heroAbroad = W.C(V.hero) ~= t.country
  if (inPrison or heroAbroad) and not f.hasManager then
    -- Nobody runs the place, but rent and wages are still due
    local due = f.rent + f.upkeep + (f.workers or 0) * Biz.workerWeeklyWage(f)
    f.cash = f.cash - due
    f.lastSales = 0; f.lastProfit = -due
    f.lastEvent = L('Некому вести дела: расходы -$', 'Nobody in charge: costs -$') .. due
    if led then led.bizProfit = (led.bizProfit or 0) - due end
    if f.cash < -Biz.debtLimit(f) then Biz.bankrupt(f, led) end
    return f.lastProfit
  end

  local d = FORMATS[f.fmt] or FORMATS[1]
  local optSlots = Biz.optimalStaff(f)
  local unitsPerSlot = d[6]
  local st = demandOverride == nil and built(f) and V.Plant.stats(f) or nil
  local machineCap = st and st.cap or optSlots * unitsPerSlot

  -- Labor output: scales with active workers UP TO `optSlots`! Excess workers produce 0 extra units while still drawing full wages!
  local ownerSlot = (not f.hasManager and W.S(V.hero) == f.cid and (f.fmt <= 3 or f.fmt == 9)) and 1 or 0
  local effectiveStaff = min(optSlots, (f.workers or 0) - (demandOverride == nil and V.Works and V.Works.away(f) or 0) + ownerSlot)
  if demandOverride ~= nil and effectiveStaff == 0 then effectiveStaff = optSlots end
  local laborCap = st and fl(machineCap * effectiveStaff / optSlots) or effectiveStaff * unitsPerSlot

  -- Multi-workshop coordination penalty if 2+ workshops run without an adequate manager!
  local mgrCoord = 1.0
  if st then
    local most = (f.hasManager and ({ 2, 3, 12 })[f.mgrTier] or 1) + st.order
    if st.teams > most then mgrCoord = 0.62 end
  elseif demandOverride == nil and (f.level or 1) >= 2 and not f.illegal then
    local maxHandled = (f.hasManager and f.mgrTier and MGR_TIERS[f.mgrTier]) and MGR_TIERS[f.mgrTier][8] or 1
    if (f.level or 1) > maxHandled then
      mgrCoord = 0.62 -- Unmanaged extra workshops lose coordination!
    end
  end

  local effUnitCost, effDelivery = f.unitCost, f.delivery
  if demandOverride == nil then
    effUnitCost, effDelivery = Biz.effectiveSupplyCosts(f)
    if st then effDelivery = fl(effDelivery * st.del) end
    if V.Town and V.Town.store(f) then effDelivery = fl(effDelivery / 2) end
    if f.illegal then
      local raidPct = Biz.raidRiskPct(f)
      if V.rollHero(100) <= raidPct then
        local seized = max(0, f.cash)
        f.cash = 0; f.stock = 0; f.cond = max(0, f.cond - 4); f.conserved = true
        f.lastSales = 0; f.lastProfit = -seized
        f.lastEvent = L('ОБЛАВА ПОЛИЦИИ! Изъято $' .. seized .. '!', 'POLICE RAID! Seized $' .. seized .. '!')
        V.log(L('Облава','Raid'), f.name .. ': ' .. f.lastEvent)
        if V.EduLaw then V.EduLaw.openCase(f.cid, L('Нелегальный промысел','Illegal enterprise'), 90 + (f.level or 1) * 30, 21, 3) end
        if led then led.stopReason = f.lastEvent end
        return f.lastProfit
      end
    end

    -- Manager automatically buys raw materials up to planned labor capacity!
    if f.hasManager and f.stock < laborCap and f.cash >= effUnitCost * 5 then
      local needQ = min(laborCap - f.stock, fl((f.cash * 0.72) / effUnitCost))
      if needQ > 0 then
        f.cash = f.cash - round(needQ * effUnitCost)
        f.unitCost = effUnitCost
        f.stock = f.stock + needQ
      end
    end

    -- an owner behind his own counter orders goods for a week, on the supplier's word if the till is empty
    if ownerSlot == 1 and V.person and f.stock < laborCap * 0.5 then
      local q = min(laborCap, fl(max(0, f.cash + 25) * 0.8 / max(1, effUnitCost)))
      if q > 0 then f.cash = f.cash - round(q * effUnitCost); f.unitCost = effUnitCost; f.stock = f.stock + q end
    end
    maybeTriggerEmergency(f, led)
  end

  local equipCap = fl(machineCap * (f.cond / 10.0))
  local pwrFactor = (f.fmt >= 4 and not f.illegal and not (st and st.power) and ((t.power or 70) < 40 or V.Works and V.Works.lacks(f.cid, 15))) and 0.5 or 1.0
  local maxOutput = fl(min(f.stock, min(equipCap, laborCap)) * pwrFactor * mgrCoord)
  local boost = 1.0
  if demandOverride == nil then
    if (f.idle or 0) > 0 then f.idle = f.idle - 1; maxOutput = 0 end
    if (f.boost or 0) > 0 then f.boost = f.boost - 1; boost = 1.2 end
    if V.Events and V.Events.bizMult then boost = boost * V.Events.bizMult(f) end
    if st then maxOutput = fl(min(maxOutput * st.work, f.stock)) end
    if f.illegal or Biz.retail(f) then boost = boost * V.Ward.trade(f) end -- the rich buy more
    if f.deal then boost = boost * f.deal.m; f.deal.w = f.deal.w - 1; if f.deal.w <= 0 then f.deal = nil end end -- orders brought from a trade fair
    f.wear = (f.wear or 0) + (st and st.wear or 1)
    if f.wear >= 13 then f.wear = 0; f.cond = max(1, f.cond - 1) end
  end

  -- Higher workshop lines (e.g. Radiators & Tools in addition to Pots) raise average product value!
  local lineValueBonus = demandOverride ~= nil and 0 or st and st.val or (((f.level or 1) - 1) * 2)
  local pm = f.priceMode or 2
  local sellP = demandOverride ~= nil and f.sellPrice or ((pm == 1 and max(effUnitCost + 0.5, d[8] * 0.9) or pm == 3 and d[8] * 1.2 or d[8]) + lineValueBonus)
  local pmDemandMult = pm == 1 and 1.28 or pm == 3 and 0.74 or 1.0
  local mgrSalesMult = (f.hasManager and f.mgrTier and MGR_TIERS[f.mgrTier]) and MGR_TIERS[f.mgrTier][7] or 1.0

  local marketFactor = 1.0
  if demandOverride == nil then
    local localTax = (V.Politics and V.Politics.cityTax and V.Politics.cityTax[f.cid]) or 10
    local taxDrag = localTax > 14 and 0.82 or 1.0
    local mr = V.rollHero(100)
    marketFactor = (mr <= 20 and 0.50 or mr >= 82 and 1.25 or 1.0) * taxDrag
  end

  -- the rival across the street takes a part of the buyers and holds the price down, or leaves them both to us
  if demandOverride == nil and V.Rival and not f.illegal then local a, b = V.Rival.mult(f); marketFactor, sellP = marketFactor * a, sellP * b end
  local baseDemand = demandOverride or fl((st and st.dem or machineCap) * marketFactor * pmDemandMult * mgrSalesMult * boost)
  local sold = min(maxOutput, max(0, baseDemand))
  local cogs = round(sold * f.unitCost)
  f.stock = f.stock - sold
  local revenue = round(sold * sellP)

  -- Payroll (`workers * wage` — ALL hired workers get paid even if overstaffed or out of raw stock!) + Manager salary
  local wage = Biz.workerWeeklyWage(f)
  local laborCost = (f.workers or 0) * wage + (f.hasManager and (f.mgrPay or 30) or 0)
  local tax = f.illegal and 0 or round(revenue * (f.taxPct or 5) / 100.0)
  local delivery = sold > 0 and (demandOverride ~= nil and f.delivery or effDelivery) or 0
  local expenses = laborCost + f.rent + delivery + f.upkeep + tax + (st and st.keep or 0)
  -- The bigger the profit, the bigger the share of the treasury
  f.lastTax = nil
  if demandOverride == nil and not f.illegal then
    local g, z = revenue - cogs - expenses, Biz.size(f)
    local n = round(max(0, g - 250 * z) * 0.25 + max(0, g - 1000 * z) * 0.2)
    if n > 0 then expenses = expenses + n; f.lastTax = n end
  end

  f.cash = f.cash + revenue - expenses
  f.lastSales = revenue
  f.lastProfit = revenue - cogs - expenses

  -- Status summary explaining bottlenecks (no raw stock / overstaffed / missing manager)!
  if demandOverride == nil then
    if sold == 0 and (f.workers or 0) > 0 then
      f.lastEvent = L('Простой: нет сырья на складе, а ЗП рабочим (-$' .. laborCost .. ') списана!', 'Idle: 0 raw stock, paid -$ ' .. laborCost .. ' wages!')
    elseif (f.workers or 0) > optSlots then
      f.lastEvent = L('Лишних рабочих: ' .. ((f.workers or 0) - optSlots) .. ' чел. (переплата ФОТ)!', 'Overstaffed by ' .. ((f.workers or 0) - optSlots) .. '!')
    elseif (f.level or 1) >= 2 and mgrCoord < 1.0 then
      f.lastEvent = L('Цехов ' .. f.level .. ', нужен опытный управляющий (потеря КПД)!', 'Need senior manager for ' .. f.level .. ' workshops!')
    else
      f.lastEvent = L('Продано ' .. sold .. ' ед. · ФОТ -$' .. laborCost, 'Sold ' .. sold .. ' u · Payroll -$' .. laborCost)
    end
  end

  -- Auto-dividend payout to hero wallet if enabled!
  local divPaid = 0
  if demandOverride == nil and f.autoDiv and f.cash > (f.reserve or Biz.start(f.fmt)) and V.person then
    divPaid = f.cash - (f.reserve or Biz.start(f.fmt))
    f.cash = f.reserve or Biz.start(f.fmt)
    V.person.cash = V.person.cash + divPaid
  end
  if led then
    led.bizProfit = (led.bizProfit or 0) + f.lastProfit
    led.bizDivs = (led.bizDivs or 0) + divPaid
  end

  if demandOverride == nil and f.cash < -Biz.debtLimit(f) then
    Biz.bankrupt(f, led)
  end
  return f.lastProfit
end

function Biz.equity(f)
  return (f.cash or 0) + (f.stock or 0) * (f.unitCost or 0)
end

function Biz.getOwnedOverride(cid, k, u)
  for _, f in ipairs(Biz.firms) do
    if f.cid == cid and f.acqK == k and f.acqU == u and f.cond > 0 then
      return { annualSales = (f.lastSales or 0) * 312, condition = f.cond }
    end
  end
  return nil
end

function Biz.getNewFirmsCityDelta(cid, countryRate)
  local extraSales, extraTax = 0, 0
  for _, f in ipairs(Biz.firms) do
    if f.cid == cid and f.acqK == 0 and not f.illegal and not f.conserved and f.cond > 0 then
      local ann = (f.lastSales or 0) * 312 -- the census counts the same way: Politics.YEAR
      extraSales = extraSales + ann
      extraTax = extraTax + fl(ann * (countryRate or 5) / 100)
    end
  end
  return extraSales, extraTax
end

-- ============================================================================
-- UI SCREENS: Main Business Hub, Manager Candidates, Cashbox/Liquidation & Emergencies
-- ============================================================================
local function tryDo(fn) return function() local ok, m = fn(); V.err = not ok and m or nil end end

local function drawBizScreen()
  local cid = W.S(V.hero); local t = W.city(V.hero); local p = V.person
  if cid and t and t.ghost then cid = nil end
  V.header(L('Своё дело', 'My business'), L('Кошелёк ','Wallet ') .. V.dollars(p.cash))
  V.tabs({L('Моё','Mine'), L('Открыть','Open new'), L('Подпольное','Shadow')})

  if V.filter == 1 then
    if #Biz.firms == 0 then
      V.wrap(L('Своего дела пока нет. Начать можно с ларька за $350: он кормит одного человека и не требует рабочих. Вкладка «Открыть».',
               'You own nothing yet. A market stall for $350 feeds one person and needs no workers. See "Open new".'), 216, 444, 26)
    else
      Biz.selIdx = clamp(Biz.selIdx, 1, #Biz.firms)
      local f = Biz.firms[Biz.selIdx]
      local uCost = Biz.effectiveSupplyCosts(f)
      local optSlots = Biz.optimalStaff(f)
      local wage = Biz.workerWeeklyWage(f)
      local payroll = (f.workers or 0) * wage + (f.hasManager and (f.mgrPay or 0) or 0)
      local ft = W.Cities()[f.cid]
      V.card(8, 206, 464, 152)
      V.bold(16, 212, f.name, #Biz.firms > 1 and 330 or 444, 20)
      if #Biz.firms > 1 then
        V.btn(358, 210, 106, 40, Biz.selIdx .. ' / ' .. #Biz.firms .. ' ›', function() Biz.selIdx = (Biz.selIdx % #Biz.firms) + 1 end)
      end
      V.text(16, 240, W.title(ft) .. ' · ' .. Biz.activeProductsLine(f), 336, 17)
      V.text(16, 264, L('Касса ','Cash ') .. V.dollars(f.cash) .. L(' · сырья ',' · raw ') .. f.stock .. L(' · за неделю ',' · last week ') .. V.dollars(f.lastProfit), 444, 18)
      V.text(16, 290, L('Рабочих ','Workers ') .. (f.workers or 0) .. L(' из ',' of ') .. optSlots .. (V.Works.away(f) > 0 and L(' (на стройке ',' (on site ') .. V.Works.away(f) .. ')' or '') .. L(' · жалованье ',' · wages ') .. V.dollars(payroll) .. L(' · станки ',' · gear ') .. f.cond .. '/10', 444, 18)
      V.wrap(f.conserved and f.cond > 0 and L('Дело закрыто и не работает.', 'Closed, not working.') or f.lastEvent ~= '' and f.lastEvent or L('Итоги появятся в понедельник.', 'Results come on Monday.'), 316, 444, 19, 2)
      if f.cond > 0 and f.conserved then
        V.btn(8, 368, 464, 60, L('Открыть снова · ','Reopen · ') .. V.dollars(Biz.reopen(f)), tryDo(function() return Biz.setConserved(f, false) end))
        V.btn(8, 436, 464, 60, L('Ремонт · ','Repair · ') .. V.dollars(Biz.repairCost(f)), tryDo(function() return Biz.repair(f) end))
        V.btn(8, 504, 464, 60, L('Касса и продажа','Cash and sale'), V.go('biz_cash'))
      elseif f.cond > 0 then
        local step = optSlots >= 100 and 20 or optSlots >= 20 and 5 or 1
        V.btn(8, 364, 228, 50, step > 1 and L('Уволить: ','Fire: ') .. step or L('Уволить рабочего','Fire a worker'), function()
          if (f.workers or 0) > 0 then App.tx(function() f.workers = max(0, f.workers - step) end) end
        end)
        V.btn(244, 364, 228, 50, (step > 1 and L('Нанять: ','Hire: ') .. step or L('Нанять','Hire')) .. ' · ' .. V.dollars(wage * step) .. L('/нед','/wk'), function()
          if (f.workers or 0) >= optSlots then V.err = L('Мест больше нет: лишний рабочий получал бы деньги зря.', 'No more places: an extra worker would be paid for nothing.'); return end
          App.tx(function() f.workers = min(optSlots, (f.workers or 0) + step) end)
        end)
        local lack = Biz.weekNeed(f) - (f.stock or 0)
        local q = lack > 0 and max(5, min(lack, fl(max(0, f.cash - 1) / uCost))) or 0
        V.btn(8, 419, 228, 50, q > 0 and L('Сырьё: ','Raw: ') .. q .. ' · ' .. V.dollars(round(q * uCost)) or L('Сырья хватит на неделю','Raw stock for a week'), tryDo(function() if q <= 0 then return true end; return Biz.buyBatch(f, q) end))
        V.btn(244, 419, 228, 50, f.illegal and L('Риск облавы ','Raid risk ') .. Biz.raidRiskPct(f) .. '% ›' or (f.supplyMode == 1 and L('Сырьё: местное','Raw: local') or f.supplyMode == 2 and L('Сырьё: привозное','Raw: imported') or L('Сырьё: опт','Raw: wholesale')) .. (f.illegal and '' or ' $' .. uCost), function()
          if f.illegal then V.Ward.risk(f) else App.tx(function() f.supplyMode = (f.supplyMode == 1) and 2 or 1 end) end
        end)
        V.btn(8, 474, 228, 50, (V.ru and PRICE_MODES_RU or PRICE_MODES_EN)[f.priceMode or 2], function()
          App.tx(function() f.priceMode = ((f.priceMode or 2) % 3) + 1 end)
        end)
        V.btn(244, 474, 228, 50, f.hasManager and f.mgrName or L('Нанять управляющего','Hire a manager'), V.go('biz_mgr'))
        V.btn(8, 529, 228, 50, L('Ремонт · ','Repair · ') .. V.dollars(Biz.repairCost(f)), tryDo(function() return Biz.repair(f) end))
        V.btn(244, 529, 228, 50, L('Касса и продажа','Cash and sale'), V.go('biz_cash'))
        if built(f) then
          V.btn(8, 584, 464, 50, Biz.retail(f) and L('Здание: отделы и прилавки','The building: departments and counters') or L('Здание: цеха и оборудование','The building: workshops and equipment'), function() V.Plant.open(f) end)
        elseif (f.level or 1) < 5 then
          local upCost = Biz.upgradeCost(f)
          local upLbl = ((f.level or 1) < 3 and not f.illegal and (L('Новый цех: ','New shop: ') .. Biz.nextWorkshopProduct(f)) or L('Расширить мощность','Expand capacity')) .. ' · ' .. V.dollars(upCost)
          V.btn(8, 584, 464, 50, upLbl, function()
            V.confirm(L('Расширить дело?', 'Expand?'), upLbl .. L('. Понадобятся рабочие и сырьё. Со второго цеха нужен управляющий.', '. It needs workers and raw stock. From the second shop on you need a manager.'), tryDo(function() return Biz.upgradeFirm(f) end), L('Расширить','Expand'))
          end)
        end
        V.btn(8, 639, 464, 50, f.illegal and L('Итог недели считают в понедельник', 'The week is counted on Monday') or V.Rival and V.Rival.button(f) or '', function() if not f.illegal and V.Rival then V.Rival.show() end end)
      else
        V.btn(8, 420, 464, 60, L('Продать остатки · ','Sell what is left · ') .. V.dollars(Biz.liquidationValue(f)), function() Biz.closeAndSellFirm(Biz.selIdx) end)
      end
    end
  elseif not cid then
    V.wrap(L('Открыть дело можно только в живом поселении.','You need to be in a living settlement.'), 216, 444, 26)
  elseif V.filter == 2 then
    local bid = Biz.chosenBranch or 1
    local bDef = Biz.branchDef(bid)
    local sc = Biz.scanSupplyChain(cid, bid)
    V.btn(8, 206, 464, 56, L('Отрасль: ','Branch: ') .. Biz.branchName(bid) .. '  ›', function() Biz.chosenBranch = (bid % #BRANCHES) + 1 end)
    local y = V.wrap(L('Сырьё: ','Raw: ') .. Biz.rawName(bid) .. '. ' .. (sc.localOk and (L('Есть в городе (','Found here (') .. sc.localGood .. L('), на четверть дешевле.','), a quarter cheaper.'))
      or sc.neighborCid and (L('Возить из г. ','Bring from ') .. W.title(W.Cities()[sc.neighborCid]) .. '.') or L('Только привозное, дороже.','Imported only, dearer.')), 270, 444, 23, 3) + 6
    for k, i in ipairs({ 1, 2, 3, 4, 9 }) do
      local d = FORMATS[i]
      local till = Biz.start(i)
      local cost = d[4] + till
      local small = (t.d and t.d.pop or 0) < d[5] * 18
      V.btn(8, y + (k - 1) * 60, 464, 54, L(d[2], d[3]) .. ' · ' .. V.money(cost) .. (small and L(' · город мал',' · town too small') or '') .. (V.Power.needs(i) and (V.Power.granted(cid, i, bid) and L(' · разрешено',' · permitted') or L(' · с разрешением',' · permit needed')) or d[12] > 0 and (L(' · рабочих ',' · workers ') .. d[12]) or L(' · без рабочих',' · no workers')), function()
        if small then V.err = L('Здесь не наберётся столько рабочих и покупателей. Нужен город покрупнее.', 'There are not enough workers and buyers here. You need a bigger town.'); return end
        if V.Power.needs(i) then V.Power.pick = { f = i }; V.screen = 'permit'; return end
        if p.cash < cost then Biz.credit(cost, L(d[2], d[3]), function() return Biz.openNew(cid, i, till, nil, false, bid) end); return end
        V.confirm(L('Открыть: ', 'Open: ') .. L(d[2], d[3]) .. '?', Biz.branchName(bid) .. ', ' .. W.title(t) .. '. ' .. L('Цена ', 'Price ') .. V.dollars(cost) .. L(', из них ', ', of which ') .. V.dollars(till) .. L(' лягут в кассу: на сырьё и первую получку.', ' goes into the till for raw stock and the first wages.'), function()
          local ok, m = Biz.openNew(cid, i, till, nil, false, bid)
          if ok then V.filter = 1 else V.err = m end
        end, L('Открыть','Open'))
      end)
    end
    y = y + 5 * 60
    if t.business and t.business[13] and t.business[13].count > 0 and y + 54 <= 686 then
      V.btn(8, y, 464, 54, L('Выкупить завод города: ','Buy the town plant: ') .. W.product(t, 1), function()
        local plan = V.Town.plan(cid); for i = 1, plan.n do local o = plan[i]; if o.t == 'obj' and o.k == 13 and o.u == 1 then V.Owner.go(cid, i); return end end
        V.err = L('Завод уже продан.', 'The plant is already sold.')
      end)
    end
  else
    local y = V.wrap(L('Налогов нет, прибыль быстрая. Но каждую неделю возможна облава: касса пропадёт, а вас будут судить. Риск зависит от района и от того, кому вы платите.',
             'No taxes and quick profit. But every week a raid may take the cash and put you on trial. The risk depends on the district and on whom you pay.'), 214, 444, 25) + 10
    for idx, fmtId in ipairs({6, 7, 8}) do
      local d = FORMATS[fmtId]
      V.btn(8, y + (idx - 1) * 70, 464, 62, L(d[2], d[3]) .. ' · ' .. V.dollars(d[4] + Biz.start(fmtId)), function()
        if fmtId == 6 and V.Under and V.Under.bookie then V.err = L('Контора у вас уже есть.', 'You already have an office.'); return end
        V.Ward.choose(fmtId)
      end)
    end
  end
  V.bottom(V.go(cid and 'place' or 'hero'))
end

-- Not enough money: the bank may lend three fifths of a big purchase, the business itself is the pledge
function Biz.credit(cost, name, buy)
  local p = V.person
  local own, loan, wk = V.EduLaw.finance(cost)
  if cost < 3000 or not own or p.cash < own then
    V.err = L('Не хватает ', 'You are short of ') .. V.dollars(cost - p.cash) .. '.' .. (cost >= 3000 and (own and L(' В кредит нужно своих ', ' On credit you need ') .. V.dollars(own) .. L('.', ' of your own.') or ' ' .. loan) or ''); return
  end
  V.confirm(L('Купить в кредит?', 'Buy on credit?'), name .. '. ' .. L('Своих ', 'Your own ') .. V.money(own) .. L(', банк даст ', ', the bank lends ') .. V.money(loan) .. L(' под 8% в год, платёж ', ' at 8% a year, payment ') .. V.dollars(wk) .. L(' в неделю. После четырёх просрочек банк продаст дело.', ' a week. After four missed payments the bank sells the business.'), function()
    App.tx(function()
      local ok, m = V.EduLaw.buyOnCredit(cost, buy)
      if ok then V.filter = 1; V.navFilter = true; V.screen = 'business' else V.err = m; return false end
      return true
    end)
  end, L('Взять','Take it'))
end

-- Screen: Choose Manager from 3 Candidates (Experience vs Weekly Salary + Auto-Restock!)
local function drawBizManagerScreen()
  local f = Biz.firms[Biz.selIdx]
  if not f then V.screen = 'business'; return end
  V.header(L('Управляющий', 'Manager'), f.name)
  local y = V.wrap(L('Сам закупает сырьё под число рабочих и ведёт дело, пока вас нет в городе.', 'Buys raw stock for the crew and runs the business while you are away.'), 74, 444, 24) + 8
  local perksRu = { 'сырьё на 8% дороже, до 2 цехов', 'сырьё на 4% дешевле, до 3 цехов или 9 отделов, аварий вдвое меньше', 'сырьё на 15% дешевле, продажи +22%, аварий вчетверо меньше' }
  local perksEn = { 'raw +8% dearer, up to 2 shops', 'raw -4%, up to 3 shops, half the accidents', 'raw -15%, sales +22%, a quarter of the accidents' }
  for i, c in ipairs(Biz.listManagerCandidates(f.cid, f)) do
    local active = f.hasManager and f.mgrTier == c.tier
    V.card(8, y, 464, 112)
    V.bold(16, y + 8, c.name, 320, 20)
    V.text(16, y + 36, c.role .. ' · $' .. c.salary .. L('/нед','/wk'), 320, 17)
    V.wrap((V.ru and perksRu or perksEn)[i], y + 62, 444, 20, 2)
    if active then V.text(340, y + 16, L('нанят','hired'), 120, 18, true)
    else V.btn(340, y + 8, 124, 46, L('Нанять','Hire'), function() Biz.hireManager(f, c); V.screen = 'business' end) end
    y = y + 120
  end
  if f.hasManager then
    V.btn(8, y + 4, 464, 58, L('Уволить управляющего','Dismiss the manager'), function() Biz.hireManager(f, nil); V.screen = 'business' end)
  end
  V.bottom(V.go('business'))
end

-- Screen: Flexible Cashbox Transfers ($50 / $250 / $1000 / All Profit), Auto-Dividends & Sell/Close Business!
local function drawBizCashScreen()
  local f = Biz.firms[Biz.selIdx]; local p = V.person
  if not f or not p then V.screen = 'business'; return end
  V.header(L('Касса дела', 'Firm cash'), f.name)
  V.bold(16, 74, L('В кассе ','Firm ') .. V.dollars(f.cash) .. L('   у вас ','   you ') .. V.dollars(p.cash), 448, 22)
  V.text(16, 112, L('Вложить в дело', 'Put into the firm'), 448, 18)
  V.text(16, 206, L('Забрать себе', 'Take for yourself'), 448, 18)
  local big = Biz.size(f) >= 40 and 100 or Biz.size(f) >= 10 and 20 or 1
  for i, a in ipairs({50 * big, 250 * big, 1000 * big}) do
    local x = 8 + (i - 1) * 158
    V.btn(x, 136, 148, 56, '+' .. V.Purse.short(a), tryDo(function() return Biz.transferCash(f, a) end))
    V.btn(x, 230, 148, 56, '-' .. V.Purse.short(a), tryDo(function() return Biz.transferCash(f, -a) end))
  end
  local surplus = max(0, (f.cash or 0) - (f.reserve or Biz.start(f.fmt)))
  V.btn(8, 296, 464, 58, L('Забрать всё сверх запаса · ','Take all above the reserve · ') .. V.dollars(surplus), function()
    if surplus > 0 then Biz.transferCash(f, -surplus) else V.err = L('Сверх запаса ничего нет.', 'Nothing above the reserve.') end
  end)
  V.btn(8, 362, 228, 58, L('Запас: ','Reserve: ') .. V.Purse.short(f.reserve or Biz.start(f.fmt)) .. '  ›', function()
    local r = f.reserve or Biz.start(f.fmt)
    local n = Biz.start(f.fmt)
    App.tx(function() f.reserve = r < n and n or r < n * 2 and n * 2 or r < n * 4 and n * 4 or r < n * 8 and n * 8 or round(n / 2) end)
  end)
  V.btn(244, 362, 228, 58, L('Вывод каждую неделю: ','Weekly payout: ') .. (f.autoDiv and L('да','on') or L('нет','off')), function()
    App.tx(function() f.autoDiv = not f.autoDiv end)
  end)
  if f.cond > 0 and not f.conserved then
    V.btn(8, 440, 464, 58, L('Заморозить дело (без расходов и прибыли)','Mothball (no costs, no profit)'), function() Biz.setConserved(f, true) end)
  end
  local liq = Biz.liquidationValue(f)
  V.btn(8, 506, 464, 62, L('Продать дело · ','Sell the business · ') .. V.dollars(liq), function()
    V.confirm(L('Продать дело?', 'Sell the business?'), f.name .. '. ' .. L('Вы получите ', 'You will get ') .. V.dollars(liq) .. L(' вместе с кассой. Вернуть нельзя.', ' including the cash. This cannot be undone.'), function()
      Biz.closeAndSellFirm(Biz.selIdx); V.screen = 'business'
    end, L('Продать','Sell'))
  end)
  V.bottom(V.go('business'))
end

-- Screen: Interactive Industrial Emergency Modal!
local function drawBizEventScreen()
  local ev = Biz.pendingEvent
  if not ev then V.screen = #Biz.firms > 0 and 'business' or 'place'; return end
  V.header(ev.title)
  local y = V.wrap(ev.desc, 80, 444, 26)
  for i, opt in ipairs(ev.opts) do
    V.btn(8, max(230, y + 22) + (i - 1) * 84, 464, 74, opt[1], function()
      opt[2]()
      if V.Week and V.Week.lastReport and not V.Week.lastReport.seen then V.screen = 'week_report'
      else V.screen = 'place' end
    end)
  end
end

-- Before 3.4 a plant had six workers and cost a thousand. The same firm goes on at its real size
function Biz.grow(f)
  local d, z = FORMATS[f.fmt] or FORMATS[1], Biz.size(f)
  f.unitCost, f.sellPrice, f.delivery, f.upkeep = d[7], d[8], d[10], d[11]
  if f.rent > 0 then f.rent = d[9] end
  f.workers, f.stock, f.cash, f.mgrPay = f.workers * z, f.stock * z, f.cash * z, round((f.mgrPay or 0) * z ^ 0.6)
  f.lastSales, f.lastProfit, f.reserve = f.lastSales * z, f.lastProfit * z, Biz.start(f.fmt)
end

function Biz.pack()
  local out = {}
  for _, f in ipairs(Biz.firms) do
    out[#out + 1] = table.concat({
      f.id, f.cid, f.fmt, esc(f.name), f.cash, f.stock, f.unitCost, f.sellPrice,
      f.rent, f.delivery, f.upkeep, f.taxPct, f.workers, f.hasManager and 1 or 0,
      f.conserved and 1 or 0, f.cond, f.acqK, f.acqU, f.lastSales, f.lastProfit,
      f.level or 1, f.illegal and 1 or 0, f.prof or 1, f.priceMode or 2, f.supplyMode or 1,
      f.mgrTier or 0, esc(f.mgrName or ''), f.mgrPay or 0, f.autoDiv and 1 or 0, f.reserve or Biz.start(f.fmt)
    }, ':')
  end
  return Biz.nextId .. '|' .. table.concat(out, ';')
end

function Biz.unpack(raw)
  Biz.firms, Biz.nextId, Biz.pendingEvent = {}, 1, nil
  if not raw or raw == '' then return end
  local nid, fp = raw:match('^(%d+)|(.*)$')
  Biz.nextId = tonumber(nid) or 1
  for tok in (fp or ''):gmatch('[^;]+') do
    local p = {}
    for x in (tok .. ':'):gmatch('([^:]*):') do p[#p + 1] = x end
    if #p >= 20 then
      Biz.firms[#Biz.firms + 1] = {
        id = tonumber(p[1]), cid = tonumber(p[2]), fmt = tonumber(p[3]), name = unesc(p[4]),
        cash = tonumber(p[5]), stock = tonumber(p[6]), unitCost = tonumber(p[7]), sellPrice = tonumber(p[8]),
        rent = tonumber(p[9]), delivery = tonumber(p[10]), upkeep = tonumber(p[11]), taxPct = tonumber(p[12]),
        workers = tonumber(p[13]), hasManager = p[14] == '1', conserved = p[15] == '1',
        cond = tonumber(p[16]), acqK = tonumber(p[17]), acqU = tonumber(p[18]),
        lastSales = tonumber(p[19]), lastProfit = tonumber(p[20]),
        level = tonumber(p[21]) or 1, illegal = p[22] == '1',
        prof = tonumber(p[23]) or 1, priceMode = tonumber(p[24]) or 2, supplyMode = tonumber(p[25]) or 1,
        mgrTier = tonumber(p[26]) or 0, mgrName = unesc(p[27] or ''), mgrPay = tonumber(p[28]) or 0,
        autoDiv = p[29] == '1', reserve = tonumber(p[30]), lastEvent = '',
      }
    end
  end
end

V.Biz = Biz
App.reg('business', {
  hasFirmIn = Biz.hasFirmIn,
  stepFirmWeek = Biz.stepFirmWeek,
  upgradeFirm = Biz.upgradeFirm,
  scanSupplyChain = Biz.scanSupplyChain,
  getOwnedOverride = Biz.getOwnedOverride,
  getNewFirmsCityDelta = Biz.getNewFirmsCityDelta,
  week_end = function(_, led)
    for _, f in ipairs(Biz.firms) do Biz.stepFirmWeek(f, nil, led) end
  end,
  extra = function()
    local f2 = {}
    for _, f in ipairs(Biz.firms) do f2[f.id] = { b = f.boost, i = f.idle, r = f.rest, w = f.wear, e = f.lastEvent, d = f.deal, a = f.age } end
    local ev = Biz.pendingEvent
    return { z = 1, f = f2, ek = ev and ev.kind, ef = ev and ev.firmId, sel = Biz.selIdx }
  end,
  setExtra = function(x)
    Biz.selIdx = x.sel or 1
    for _, f in ipairs(Biz.firms) do
      if not x.z then Biz.grow(f) end
      local a = x.f and x.f[f.id]
      if a then f.boost, f.idle, f.rest, f.wear, f.lastEvent, f.deal, f.age = a.b, a.i, a.r, a.w, a.e or '', a.d, a.a end
      if x.ek and f.id == x.ef then Biz.pendingEvent = buildEmergency(f, x.ek); Biz.pendingEvent.kind = x.ek end
    end
  end,
  pack = Biz.pack,
  unpack = Biz.unpack,
  deal_cards = function(cards)
    if #Biz.firms > 0 then
      local f = Biz.firms[1]
      cards[#cards + 1] = {
        f.name .. ': ' .. L('касса ','cash ') .. V.dollars(f.cash) .. ' (' .. (f.lastProfit >= 0 and '+' or '') .. V.dollars(f.lastProfit) .. L(' за нед.)',' a week)'),
        function() V.open('business', 1) end
      }
    end
  end,
  screens = {
    business = drawBizScreen,
    biz_mgr = drawBizManagerScreen,
    biz_cash = drawBizCashScreen,
    biz_event = drawBizEventScreen,
  },
})
