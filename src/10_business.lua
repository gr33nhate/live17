-- 10_business.lua: Product Specialization, Local vs Neighboring City Supply Chains, Process Controls & Legal/Shadow Risks
local V = App.V
local fl, min, max, round, clamp = App.math.fl, App.math.min, App.math.max, App.math.round, App.math.clamp
local L, esc, unesc = V.L, V.esc, V.unesc
local W, Civic = V.World, V.Civic

-- Formats: { id, ru, en, setupCost, baseCap, unitCost, sellPrice, rent, delivery, upkeep, workers, illegal }
local FORMATS = {
  {1, 'Рыночный ларёк',       'Market stall',         120,  50, 3,  6,  25, 12,  5, 0, false},
  {2, 'Магазин',              'Retail shop',          380, 120, 4,  8,  45, 18,  8, 1, false},
  {3, 'Мастерская ремесла',   'Craft workshop',       340,  80, 5, 11,  35, 14,  9, 1, false},
  {4, 'Мини-фабрика',         'Mini-factory',         950, 220, 6, 14,  80, 28, 18, 3, false},
  {5, 'Готовый завод',        'Industrial plant',    2200, 500, 7, 16, 160, 55, 35, 6, false},
  {6, 'Подпольный тотализатор','Underground bookie',  160,  70, 2,  7,  18,  0,  6, 1, true},
  {7, 'Ростовщическая касса', 'Shadow loan office',   260,  90, 2,  8,  22,  0,  8, 1, true},
  {8, 'Подпольный цех',       'Bootleg workshop',     480, 150, 3, 11,  35, 10, 12, 2, true},
}

-- 5 Concrete Product Specializations tied to real World Goods & Hero Craft Skills!
-- { id, ru, en, craftId, matchingGoodsSet }
local PROFILES = {
  {1, 'Продукты и зерно',     'Food & groceries',    8, {[16]=true,[29]=true}},
  {2, 'Одежда, ткань и кожа', 'Apparel & leather',   1, {[8]=true,[9]=true,[10]=true,[11]=true,[28]=true,[29]=true,[30]=true}},
  {3, 'Инструмент и мебель',  'Tools & furniture',   3, {[1]=true,[6]=true,[15]=true,[23]=true,[24]=true,[26]=true}},
  {4, 'Аптека и посуда',      'Pharmacy & glassware',5, {[10]=true,[16]=true,[17]=true,[22]=true,[25]=true}},
  {5, 'Техника и автотовары', 'Auto & electronics',  6, {[2]=true,[4]=true,[7]=true,[12]=true,[14]=true,[20]=true,[21]=true,[27]=true}},
}

local PRICE_MODES_RU = {'Демпинг (оборот+)','Рыночная цена','Премиум (маржа+)'}
local PRICE_MODES_EN = {'Discount (fast)','Market price','Premium (high margin)'}

local Biz = {
  nextId = 1,
  firms = {},
  selIdx = 1,
  chosenProf = 2, -- Default selected profile when opening a new shop/workshop
}

function Biz.profileName(pid)
  local pr = PROFILES[pid or 1] or PROFILES[1]
  return L(pr[2], pr[3])
end

-- Check if city `c` produces goods matching profile `pid` (factories, farms, coast, forests!)
function Biz.cityProducesProfile(cid, pid)
  local c = W.Cities()[cid]
  if not c or c.ghost then return false, nil end
  local pr = PROFILES[pid or 1] or PROFILES[1]
  if c.now > 0 and c.items then
    for k = 1, min(3, #c.items) do
      local g = c.items[k]
      if pr[5][g] then return true, W.goods(g) end
    end
  end
  local h = c.cells[1]
  if pid == 1 and (W.farmAt(h) or W.B(h) == 2) then return true, L('Местное зерно/урожай','Local harvest') end
  if pid == 2 and W.B(h) == 3 then return true, L('Местная кожа и шерсть','Local hides & wool') end
  if pid == 3 and (W.B(h) == 1 or W.oreAt(h)) then return true, L('Местный лес и металл','Local timber & ore') end
  return false, nil
end

-- Scan current city + neighboring cities on the map for real supply chains!
function Biz.scanSupplyChain(cid, pid)
  local localOk, localGood = Biz.cityProducesProfile(cid, pid)
  local bestNeighborCid, bestNeighborGood, bestDist = nil, nil, 999
  local cHome = W.Cities()[cid]
  if cHome then
    local x1, y1 = W.xy(cHome.cells[1])
    for ncid, nc in ipairs(W.Cities()) do
      if ncid ~= cid and not nc.ghost then
        local ok, gname = Biz.cityProducesProfile(ncid, pid)
        if ok then
          local x2, y2 = W.xy(nc.cells[1])
          local d = math.abs(x1 - x2) + math.abs(y1 - y2)
          if d < bestDist then
            bestDist, bestNeighborCid, bestNeighborGood = d, ncid, gname
          end
        end
      end
    end
  end
  return {
    localOk = localOk, localGood = localGood,
    neighborCid = bestNeighborCid, neighborGood = bestNeighborGood, neighborDist = bestDist,
  }
end

-- Effective unit purchase cost & delivery cost depending on chosen supply source!
-- supplyMode: 1 = Local market/factory, 2 = Import from neighbor producer city
function Biz.effectiveSupplyCosts(f)
  local d = FORMATS[f.fmt] or FORMATS[1]
  if f.illegal then return f.unitCost, f.delivery, L('Теневые каналы','Shadow channels') end
  if (f.supplyMode or 0) == 0 then return f.unitCost, f.delivery, L('Базовый опт','Standard wholesale') end
  local sc = Biz.scanSupplyChain(f.cid, f.prof or 1)
  if f.supplyMode == 1 then
    if sc.localOk then
      return max(1, round(d[6] * 0.75)), 0, L('Свой город: ','Local: ') .. (sc.localGood or '') .. ' (-25% $)'
    else
      return round(d[6] * 1.25), f.delivery, L('Перекупщики (в городе не производят, +25% $)','Local middlemen (+25% cost)')
    end
  else
    if sc.neighborCid then
      local nc = W.Cities()[sc.neighborCid]
      local hasOwnTransport = V.Transit and #V.Transit.vehicles > 0
      local deliv = hasOwnTransport and max(2, round(sc.neighborDist * 0.6)) or max(5, round(sc.neighborDist * 1.4))
      return max(1, round(d[6] * 0.72)), deliv, L('Возим из г. ','From ') .. W.title(nc) .. ' (' .. (sc.neighborGood or '') .. ')'
    else
      return round(d[6] * 1.20), f.delivery, L('Дальний опт','Distant wholesale')
    end
  end
end

function Biz.hasFirmIn(cid)
  for _, f in ipairs(Biz.firms) do if f.cid == cid and f.cond > 0 then return true end end
  return false
end

function Biz.raidRiskPct(f)
  if not f or not f.illegal or f.conserved or f.cond <= 0 then return 0 end
  local t = W.Cities()[f.cid]
  local safe = (t and t.d and t.d.safe) or 5
  return clamp(safe * 5 + 8 - (f.level or 1) * 4, 5, 48)
end

function Biz.openNew(cid, fmtId, initialCashbox, customName, forceLicensed, profOverride)
  local p = V.person; local t = W.Cities()[cid]; local d = FORMATS[fmtId]
  if not p or not t or t.ghost or not d then return false, L('Недоступно','Unavailable') end
  local inject = initialCashbox or 0
  local totalNeed = d[4] + inject
  if p.cash < totalNeed then return false, L('Нужно ','Need ') .. V.dollars(totalNeed) end
  local cRate = W.Countries()[t.country].rate or 5
  local isIllegal = d[12] and not forceLicensed
  local pid = profOverride or Biz.chosenProf or 1
  return App.tx(function()
    p.cash = p.cash - totalNeed
    local id = Biz.nextId; Biz.nextId = Biz.nextId + 1
    local sc = Biz.scanSupplyChain(cid, pid)
    local bestSupply = profOverride == nil and 0 or ((not sc.localOk and sc.neighborCid) and 2 or 1)
    local nm = customName or (isIllegal and L(d[2], d[3]) or (L(d[2], d[3]) .. ' «' .. Biz.profileName(pid) .. '»'))
    local f = {
      id = id, cid = cid, fmt = fmtId, prof = pid,
      name = nm, cash = inject, stock = 0,
      unitCost = d[6], sellPrice = d[7],
      priceMode = 2, -- 1=Discount, 2=Market, 3=Premium
      supplyMode = bestSupply,
      rent = d[8], delivery = d[9], upkeep = d[10],
      taxPct = isIllegal and 0 or clamp(round(cRate * 0.25), 3, 12),
      workers = d[11], hasManager = false, conserved = false,
      cond = 9, level = 1, illegal = isIllegal,
      acqK = 0, acqU = 0, lastSales = 0, lastProfit = 0, lastEvent = '',
    }
    Biz.firms[#Biz.firms + 1] = f
    Biz.selIdx = #Biz.firms
    V.log(L('Дело','Business'), L('Открыто дело: ' .. nm .. ' в г. ' .. W.title(t) .. '.', 'Opened ' .. nm .. '.'))
    return true, f
  end)
end

function Biz.acquireExisting(cid, k, u)
  local p = V.person; local t = W.Cities()[cid]
  if not p or not t or t.ghost or not t.business or not t.business[k] then return false, L('Объект недоступен','Unavailable') end
  for _, ef in ipairs(Biz.firms) do
    if ef.cid == cid and ef.acqK == k and ef.acqU == u then return false, L('Уже принадлежит вам','Already owned') end
  end
  local _, _, _, condScore, closed = Civic.company(t, k, u)
  local fmtId = k == 13 and 5 or 2
  local d = FORMATS[fmtId]
  local askPrice = round(d[4] * (closed and 0.55 or 1.15) * max(2, condScore) / 8)
  if p.cash < askPrice then return false, L('Запрошенная цена: ','Asking price: ') .. V.dollars(askPrice) end
  return App.tx(function()
    p.cash = p.cash - askPrice
    local id = Biz.nextId; Biz.nextId = Biz.nextId + 1
    local nm = k == 13 and (W.product(t, 1) .. ' №' .. u) or select(2, Civic.shopProfile(t, u))
    local f = {
      id = id, cid = cid, fmt = fmtId, prof = Biz.chosenProf or 3, name = nm,
      cash = 40, stock = 0,
      unitCost = d[6], sellPrice = d[7], priceMode = 2, supplyMode = 1,
      rent = 0, delivery = d[9], upkeep = d[10], taxPct = 5,
      workers = d[11], hasManager = false, conserved = false,
      cond = max(3, condScore), level = 1, illegal = false,
      acqK = k, acqU = u, lastSales = 0, lastProfit = 0, lastEvent = '',
    }
    Biz.firms[#Biz.firms + 1] = f
    Biz.selIdx = #Biz.firms
    V.log(L('Сделка','Acquisition'), L('Выкуплен объект «' .. nm .. '» за $' .. askPrice .. '!', 'Acquired ' .. nm .. '!'))
    return true, f
  end)
end

function Biz.upgradeCost(f)
  local d = FORMATS[f.fmt] or FORMATS[1]
  return round(d[4] * 0.55 * (f.level or 1))
end

function Biz.upgradeFirm(f)
  local p = V.person
  if not f or f.cond <= 0 then return false, L('Предприятие закрыто','Enterprise closed') end
  if (f.level or 1) >= 5 then return false, L('Достигнут 5 уровень развития!','Max level 5 reached!') end
  local cost = Biz.upgradeCost(f)
  if p.cash < cost then return false, L('Нужно в кошельке ','Upgrade costs ') .. V.dollars(cost) end
  return App.tx(function()
    p.cash = p.cash - cost
    f.level = (f.level or 1) + 1
    f.cond = min(10, (f.cond or 8) + 2)
    f.lastEvent = f.illegal
      and L('Расширена агентура и «крыша» (Ур.' .. f.level .. ')', 'Expanded cover (Lv.' .. f.level .. ')')
      or L('Модернизированы цех и витрины (Ур.' .. f.level .. ')', 'Upgraded facility (Lv.' .. f.level .. ')')
    V.log(L('Инвестиции','Upgrade'), f.name .. ': ' .. f.lastEvent)
    return true
  end)
end

function Biz.transferCash(f, deltaFromHero)
  local p = V.person
  if not f or not p then return false end
  if deltaFromHero > 0 and p.cash < deltaFromHero then return false, L('Не хватает личных денег','Not enough personal cash') end
  if deltaFromHero < 0 and f.cash < (-deltaFromHero) then return false, L('Не хватает денег в кассе','Not enough firm cash') end
  return App.tx(function()
    p.cash = p.cash - deltaFromHero
    f.cash = f.cash + deltaFromHero
    return true
  end)
end

function Biz.buyBatch(f, qty, exactUnitCost)
  if not f or f.cond <= 0 or qty <= 0 then return false end
  local uCost = exactUnitCost and f.unitCost or select(1, Biz.effectiveSupplyCosts(f))
  local cost = qty * uCost
  if f.cash < cost then return false, L('Пополните кассу дела на ','Firm cash needed: ') .. V.dollars(cost) end
  return App.tx(function()
    f.cash = f.cash - cost
    f.unitCost = uCost
    f.stock = (f.stock or 0) + qty
    return true
  end)
end

function Biz.stepFirmWeek(f, demandOverride, led)
  if not f or f.cond <= 0 then return 0 end
  local t = W.Cities()[f.cid]
  if not t or t.ghost or f.conserved then
    f.cond = max(0, f.cond - 1)
    f.lastSales = 0; f.lastProfit = 0
    return 0
  end
  local inPrison = V.EduLaw and (V.EduLaw.prisonDays or 0) > 0
  local heroAbroad = W.C(V.hero) ~= t.country
  if (inPrison or heroAbroad) and not f.hasManager then
    f.lastSales = 0; f.lastProfit = 0
    return 0
  end

  local d = FORMATS[f.fmt] or FORMATS[1]
  local lvlMult = 1.0 + ((f.level or 1) - 1) * 0.28
  local cap = round(d[5] * lvlMult)

  local effUnitCost, effDelivery = f.unitCost, f.delivery
  if demandOverride == nil then
    effUnitCost, effDelivery = Biz.effectiveSupplyCosts(f)
    if f.illegal then
      local raidPct = Biz.raidRiskPct(f)
      if V.rollHero(100) <= raidPct then
        local seized = max(0, f.cash)
        f.cash = 0; f.stock = 0; f.cond = max(0, f.cond - 4); f.conserved = true
        f.lastSales = 0; f.lastProfit = -seized
        f.lastEvent = L('ОБЛАВА ПОЛИЦИИ! Изъято $' .. seized .. ', точка закрыта!', 'POLICE RAID! Seized $' .. seized .. '!')
        V.log(L('Облава','Raid'), f.name .. ': ' .. f.lastEvent)
        if V.EduLaw then
          V.EduLaw.legalCase = {
            country = t.country, cid = f.cid,
            charge = L('Нелегальный промысел (' .. f.name .. ')', 'Illegal enterprise (' .. f.name .. ')'),
            dueDay = (V.elapsed or 0) + 3, fine = 90 + (f.level or 1) * 30, prisonDays = 21, hasLawyer = false,
          }
        end
        if led then led.stopReason = f.lastEvent end
        return f.lastProfit
      end
    end

    -- Auto-restock via selected supply channel!
    if f.stock < fl(cap * 0.45) and f.cash >= effUnitCost * 10 then
      local autoQ = min(cap - f.stock, fl((f.cash * 0.65) / effUnitCost))
      if autoQ > 0 then
        f.cash = f.cash - autoQ * effUnitCost
        f.unitCost = effUnitCost
        f.stock = f.stock + autoQ
      end
    end
  end

  -- Owner craft skill bonus reduces waste & boosts demand!
  local prDef = PROFILES[f.prof or 1] or PROFILES[1]
  local craftSkill = (V.Hero and V.person) and V.Hero.craftLevel(V.person, prDef[4]) or 0
  local skillDemandBoost = 1.0 + craftSkill * 0.003

  local equipCap = fl(cap * (f.cond / 10.0) * 1.2)
  local pwrFactor = (f.fmt >= 4 and not f.illegal and (t.power or 70) < 40) and 0.5 or 1.0
  local laborCap = (f.workers > 0 or f.hasManager or W.S(V.hero) == f.cid or demandOverride ~= nil) and cap or fl(cap * 0.4)
  local maxOutput = fl(min(f.stock, min(equipCap, laborCap)) * pwrFactor)

  -- Price strategy effect (`priceMode`: 1=Discount, 2=Market, 3=Premium)
  local pm = f.priceMode or 2
  local sellP = demandOverride ~= nil and f.sellPrice or (pm == 1 and max(effUnitCost + 1, d[7] - 1) or pm == 3 and (d[7] + 3) or d[7])
  local pmDemandMult = pm == 1 and 1.30 or pm == 3 and 0.72 or 1.0

  local marketFactor = 1.0
  local extraShock = 0
  if demandOverride == nil then
    -- High local mayor taxes (>14%) dampen retail demand!
    local localTax = (V.Politics and V.Politics.cityTax and V.Politics.cityTax[f.cid]) or 10
    local taxDrag = localTax > 14 and 0.82 or 1.0
    local mr = V.rollHero(100)
    if mr <= 20 then
      marketFactor = 0.45 * taxDrag
      f.lastEvent = L('Спад покупателей на этой неделе!', 'Customer slump this week!')
    elseif mr <= 36 then
      marketFactor = 0.75 * taxDrag
      extraShock = round(f.upkeep * 1.5)
      f.cond = max(1, f.cond - 1)
      f.lastEvent = L('Поломка инвентаря (-$' .. extraShock .. ')', 'Equipment repair (-$' .. extraShock .. ')')
    elseif mr >= 82 then
      marketFactor = 1.28 * taxDrag
      f.lastEvent = L('Отличный спрос — полки пустеют!', 'Brisk sales — strong demand!')
    else
      marketFactor = 1.0 * taxDrag
      f.lastEvent = L('Ровная торговая неделя', 'Steady operating week')
    end
  end

  local baseDemand = demandOverride or fl(cap * marketFactor * pmDemandMult * skillDemandBoost)
  local sold = min(maxOutput, max(0, baseDemand))
  local cogs = sold * f.unitCost
  f.stock = f.stock - sold
  local revenue = sold * sellP

  local wagePerWorker = max(10, round((Civic.meanWeeklyWage(t) or 24) * 0.75))
  local laborCost = (f.workers or 0) * wagePerWorker + (f.hasManager and round(wagePerWorker * 1.3) or 0)
  local tax = f.illegal and 0 or round(revenue * (f.taxPct or 5) / 100.0)
  local delivery = sold > 0 and (demandOverride ~= nil and f.delivery or effDelivery) or 0
  local expenses = laborCost + f.rent + delivery + f.upkeep + tax + extraShock

  f.cash = f.cash + revenue - expenses
  f.lastSales = revenue
  f.lastProfit = revenue - cogs - expenses

  if demandOverride == nil and f.cash < -45 then
    f.cond = 0; f.stock = 0; f.conserved = true
    f.lastEvent = L('БАНКРОТСТВО! Дело «' .. f.name .. '» закрыто за долги.', 'BANKRUPT! "' .. f.name .. '" closed due to debt.')
    V.log(L('Банкротство','Bankrupt'), f.lastEvent)
    if led then led.stopReason = f.lastEvent end
  end
  return f.lastProfit
end

function Biz.equity(f)
  return (f.cash or 0) + (f.stock or 0) * (f.unitCost or 0)
end

function Biz.getOwnedOverride(cid, k, u)
  for _, f in ipairs(Biz.firms) do
    if f.cid == cid and f.acqK == k and f.acqU == u and f.cond > 0 then
      return { annualSales = (f.lastSales or 0) * 52, condition = f.cond }
    end
  end
  return nil
end

function Biz.getNewFirmsCityDelta(cid, countryRate)
  local extraSales, extraTax = 0, 0
  for _, f in ipairs(Biz.firms) do
    if f.cid == cid and f.acqK == 0 and not f.illegal and not f.conserved and f.cond > 0 then
      local ann = (f.lastSales or 0) * 52
      extraSales = extraSales + ann
      extraTax = extraTax + fl(ann * (countryRate or 5) / 100)
    end
  end
  return extraSales, extraTax
end

-- UI Screen: Clear Product Profile, Supply Chain from Map, Pricing Strategy & Upgrades!
local function drawBizScreen()
  local cid = W.S(V.hero); local t = W.city(V.hero)
  V.header(L('Моё дело · Продукт и Поставки', 'My Enterprise · Goods & Supply'))
  V.tabs({L('Управление','Manage'), L('Легальное','Open Legal'), L('Подпольное','Open Shadow')})

  if V.filter == 1 then
    if #Biz.firms == 0 then
      V.wrap(L('У вас пока нет открытого дела. Во вкладке «Легальное» выберите, ЧЕМ торговать и ОТКУДА возить товар (из своего города или от соседей на карте).',
               'No enterprises yet. Open "Legal" to pick your product line and local/regional supply chain.'), 220, 444, 22)
    else
      Biz.selIdx = clamp(Biz.selIdx, 1, #Biz.firms)
      local f = Biz.firms[Biz.selIdx]
      local ft = W.Cities()[f.cid]
      local uCost, delCost, supDesc = Biz.effectiveSupplyCosts(f)
      local pmLbl = (V.ru and PRICE_MODES_RU or PRICE_MODES_EN)[f.priceMode or 2]

      V.card(8, 198, 464, 166)
      V.bold(16, 204, f.name .. ' · Ур.' .. (f.level or 1), 344, 17)
      if #Biz.firms > 1 then
        V.btn(360, 202, 102, 32, Biz.selIdx .. '/' .. #Biz.firms .. ' >', function() Biz.selIdx = (Biz.selIdx % #Biz.firms) + 1 end)
      end
      V.text(16, 228, L('Касса: ','Cash: ') .. V.dollars(f.cash) .. L(' · Склад: ',' · Stock: ') .. f.stock .. L(' ед. (закуп $',' u (buy $') .. uCost .. ')', 444, 16)
      V.text(16, 252, L('Поставки: ','Supply: ') .. supDesc, 444, 15)
      local riskStr = f.illegal and (L('Риск облавы: ','Raid: ') .. Biz.raidRiskPct(f) .. '%/нед') or (L('Подвоз $','Deliv $') .. delCost .. L(' · Сост. ',' · Cond ') .. f.cond .. '/10')
      V.text(16, 276, L('Прибыль нед.: ','Wk profit: ') .. V.dollars(f.lastProfit) .. '  ·  ' .. riskStr, 444, 15)
      V.text(16, 300, L('Цены: ','Pricing: ') .. pmLbl, 444, 15)
      V.text(16, 324, (f.lastEvent and f.lastEvent ~= '') and f.lastEvent or (L('Управляющий: ','Manager: ') .. (f.hasManager and L('да','yes') or L('нет','no'))), 444, 15)

      if f.cond > 0 then
        -- Supply source & Pricing strategy controls!
        if not f.illegal then
          V.btn(8, 372, 228, 50, (f.supplyMode or 1) == 1 and L('Снабж.: Местное >','Supply: Local >') or L('Снабж.: Из соседей >','Supply: Neighbor >'), function()
            App.tx(function() f.supplyMode = (f.supplyMode == 1) and 2 or 1 end)
          end)
        else
          V.btn(8, 372, 228, 50, f.conserved and L('Открыть точку','Reopen') or L('Залечь на дно','Lay low'), function()
            App.tx(function() f.conserved = not f.conserved end)
          end)
        end
        V.btn(244, 372, 228, 50, L('Стратегия цены >','Price strategy >'), function()
          App.tx(function() f.priceMode = ((f.priceMode or 2) % 3) + 1 end)
        end)

        local upCost = Biz.upgradeCost(f)
        V.btn(8, 428, 464, 50, (f.level or 1) < 5 and (L('Расширить дело (','Upgrade (') .. V.dollars(upCost) .. ' -> Ур.' .. ((f.level or 1) + 1) .. ')') or L('Макс. 5 уровень развития','Max Level 5'), function()
          local ok, m = Biz.upgradeFirm(f); V.err = not ok and m or nil
        end)
        V.btn(8, 484, 228, 50, L('Внести $50 в кассу','Deposit $50'), function() local ok, m = Biz.transferCash(f, 50); V.err = not ok and m or nil end)
        V.btn(244, 484, 228, 50, L('Забрать $50 себе','Withdraw $50'), function() local ok, m = Biz.transferCash(f, -50); V.err = not ok and m or nil end)
        V.btn(8, 540, 228, 50, L('Закупить 25 ед.','Buy 25 units'), function() local ok, m = Biz.buyBatch(f, 25); V.err = not ok and m or nil end)
        V.btn(244, 540, 228, 50, f.hasManager and L('Уволить управл.','Fire manager') or L('Нанять управл.','Hire manager'), function()
          App.tx(function() f.hasManager = not f.hasManager end)
        end)
      end
    end
  elseif V.filter == 2 then
    if not cid or not t or t.ghost then
      V.info(2, L('Открыть дело можно только в поселении.','Must be in an active settlement.'))
    else
      -- Show what this city & neighbors actually produce for the chosen specialization!
      local pid = Biz.chosenProf or 1
      local sc = Biz.scanSupplyChain(cid, pid)
      V.btn(8, 198, 464, 52, L('Товар: ','Goods: ') .. Biz.profileName(pid) .. '  [>]', function()
        Biz.chosenProf = (pid % #PROFILES) + 1
      end)
      V.card(8, 256, 464, 72)
      local locLine = sc.localOk and (L('В городе есть: ','Local: ') .. sc.localGood .. L(' (закуп -25%!)',' (-25%!)'))
                                  or L('В городе НЕ делают (перекупщики +25%).','Not made here (+25% middlemen).')
      local nbLine = sc.neighborCid and (L('Можно возить из г. ','Can import from ') .. W.title(W.Cities()[sc.neighborCid]) .. ' (' .. sc.neighborGood .. ', ' .. sc.neighborDist .. L(' ш.)',' st)'))
                                     or L('Поблизости заводов этого профиля нет.','No nearby producer towns.')
      V.text(16, 264, locLine, 444, 15)
      V.text(16, 292, nbLine, 444, 15)

      for i = 1, 4 do
        local d = FORMATS[i]
        V.btn(8, 336 + (i - 1) * 56, 464, 50, L(d[2], d[3]) .. ' · ' .. V.dollars(d[4] + 60) .. L(' (вкл. $60 кассы)',' (w/ $60)'), function()
          local ok, m = Biz.openNew(cid, i, 60, nil, false, pid)
          if ok then V.filter = 1; V.err = nil else V.err = m end
        end)
      end
      if t.business and t.business[13] and t.business[13].count > 0 then
        V.btn(8, 562, 464, 48, L('Выкупить городской завод: ','Buy town plant: ') .. W.product(t, 1), function()
          local ok, m = Biz.acquireExisting(cid, 13, 1); if ok then V.filter = 1 else V.err = m end
        end)
      end
    end
  else
    if not cid or not t or t.ghost then
      V.info(2, L('Нужно находиться в поселении.','Must be in a settlement.'))
    else
      V.wrap(L('Подпольное дело не платит налогов и приносит высокую маржу, но каждую неделю есть риск полицейской облавы, конфискации и суда!',
               'Shadow enterprises pay 0% tax with high margins, but face weekly police raid, seizure & arrest risk!'), 204, 444, 20)
      for idx, fmtId in ipairs({6, 7, 8}) do
        local d = FORMATS[fmtId]
        V.btn(8, 286 + (idx - 1) * 72, 464, 62, L(d[2], d[3]) .. ' · ' .. V.dollars(d[4] + 50) .. L(' (с кассой $50)',' (w/ $50)'), function()
          local ok, m = Biz.openNew(cid, fmtId, 50)
          if ok then
            if fmtId == 6 and V.Under then V.Under.bookie = { cid = cid, licensed = false, cash = 50, reserved = 0 } end
            V.filter = 1; V.err = nil
          else V.err = m end
        end)
      end
    end
  end
  V.bottom(V.go(cid and 'place' or 'hero'))
end

function Biz.pack()
  local out = {}
  for _, f in ipairs(Biz.firms) do
    out[#out + 1] = table.concat({
      f.id, f.cid, f.fmt, esc(f.name), f.cash, f.stock, f.unitCost, f.sellPrice,
      f.rent, f.delivery, f.upkeep, f.taxPct, f.workers, f.hasManager and 1 or 0,
      f.conserved and 1 or 0, f.cond, f.acqK, f.acqU, f.lastSales, f.lastProfit,
      f.level or 1, f.illegal and 1 or 0, f.prof or 1, f.priceMode or 2, f.supplyMode or 1
    }, ':')
  end
  return Biz.nextId .. '|' .. table.concat(out, ';')
end

function Biz.unpack(raw)
  Biz.firms, Biz.nextId = {}, 1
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
        lastEvent = '',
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
  pack = Biz.pack,
  unpack = Biz.unpack,
  place_actions = function(t, acts)
    acts[#acts + 1] = { L('Моё дело (легальное и подпольное)', 'My enterprises (legal & shadow)'), function() V.filter = #Biz.firms > 0 and 1 or 2; V.err = nil; V.screen = 'business' end }
  end,
  deal_cards = function(cards)
    if #Biz.firms > 0 then
      local f = Biz.firms[1]
      cards[#cards + 1] = {
        f.name .. ' (Ур.' .. (f.level or 1) .. '): ' .. V.dollars(f.cash),
        function() V.filter = 1; V.screen = 'business' end
      }
    end
  end,
  screens = { business = drawBizScreen },
})
