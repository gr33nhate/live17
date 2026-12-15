-- 10_business.lua: Industrial Branches, Multi-Workshop Lines (1->3), Staff & Overstaffing Curve, Manager Candidates, Cashbox/Liquidation & Factory Emergencies
local V = App.V
local fl, min, max, round, clamp = App.math.fl, App.math.min, App.math.max, App.math.round, App.math.clamp
local L, esc, unesc = V.L, V.esc, V.unesc
local W, Civic = V.World, V.Civic

-- Formats: { id, ru, en, setupCost, slotsPerShop, unitsPerSlot, unitCost, sellPrice, rent, delivery, upkeep, startWorkers, illegal }
local FORMATS = {
  {1, 'Рыночный ларёк',        'Market stall',         120, 1, 50, 3,  6,  25, 12,  5, 0, false},
  {2, 'Магазин',               'Retail shop',          380, 2, 45, 4,  8,  45, 18,  8, 1, false},
  {3, 'Мастерская',            'Craft workshop',       340, 3, 30, 5, 11,  35, 14,  9, 2, false},
  {4, 'Фабрика',               'Factory',              950, 4, 48, 6, 14,  80, 28, 18, 3, false},
  {5, 'Промышленный завод',    'Industrial plant',    2200, 6, 70, 7, 17, 160, 55, 35, 5, false},
  {6, 'Подпольный тотализатор','Underground bookie',   160, 2, 35, 2,  7,  18,  0,  6, 1, true},
  {7, 'Ростовщическая касса',  'Shadow loan office',   260, 2, 45, 2,  8,  22,  0,  8, 1, true},
  {8, 'Подпольный цех',        'Bootleg workshop',     480, 3, 50, 3, 11,  35, 10, 12, 2, true},
}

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
  {1, 'Младший приказчик',    'Junior clerk',       28, 20, 1.08, 1.00, 2, 0.85}, -- exp 28, $20/wk, +8% raw cost, max 2 workshops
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
}

function Biz.branchDef(bid) return BRANCHES[bid or 1] or BRANCHES[1] end
function Biz.branchName(bid) local b = Biz.branchDef(bid); return L(b[2], b[3]) end
function Biz.rawName(bid) local b = Biz.branchDef(bid); return L(b[4], b[5]) end

function Biz.activeProductsLine(f)
  if f.illegal then return L('Теневой оборот','Shadow operations') end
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
  local d = FORMATS[f.fmt] or FORMATS[1]
  return max(1, d[5] * (f.level or 1))
end

function Biz.workerWeeklyWage(f)
  local t = W.Cities()[f.cid]
  return clamp(round((Civic.meanWeeklyWage(t) or 34) * 0.58), 14, 38)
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
  local d = FORMATS[f.fmt] or FORMATS[1]
  if f.illegal then return f.unitCost, f.delivery, L('Теневые каналы','Shadow channels') end
  if (f.supplyMode or 0) == 0 then return f.unitCost, f.delivery, L('Базовый опт','Standard wholesale') end
  local mgrMult = (f.mgrTier and MGR_TIERS[f.mgrTier]) and MGR_TIERS[f.mgrTier][6] or 1.0
  local sc = Biz.scanSupplyChain(f.cid, f.prof or 1)
  if f.supplyMode == 1 then
    if sc.localOk then
      return max(1, round(d[7] * 0.75 * mgrMult)), 0, L('Местное сырьё (-25%)','Local raw (-25%)')
    else
      return max(1, round(d[7] * 1.25 * mgrMult)), f.delivery, L('Перекупщики (+25%)','Middlemen (+25%)')
    end
  else
    if sc.neighborCid then
      local nc = W.Cities()[sc.neighborCid]
      local hasVeh = V.Transit and #V.Transit.vehicles > 0
      local deliv = hasVeh and max(2, round(sc.neighborDist * 0.6)) or max(5, round(sc.neighborDist * 1.3))
      return max(1, round(d[7] * 0.72 * mgrMult)), deliv, L('Завоз из г. ','From ') .. W.title(nc)
    else
      return max(1, round(d[7] * 1.18 * mgrMult)), f.delivery, L('Дальний опт','Distant supply')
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

-- Generate 3 named Manager Candidates for city `cid`
function Biz.listManagerCandidates(cid)
  local out = {}
  for tier = 1, 3 do
    local mt = MGR_TIERS[tier]
    local nm = Civic.mayor({ originId = cid * 19 + tier * 11 })
    out[tier] = {
      tier = tier, name = nm, role = L(mt[2], mt[3]),
      exp = mt[4], salary = mt[5], maxShops = mt[8],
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
    local nm = customName or (isIllegal and L(d[2], d[3]) or (L(d[2], d[3]) .. ' · ' .. Biz.branchName(bid)))
    local f = {
      id = id, cid = cid, fmt = fmtId, prof = bid,
      name = nm, cash = inject, stock = 0,
      unitCost = d[7], sellPrice = d[8],
      priceMode = 2, supplyMode = bestSupply,
      rent = d[9], delivery = d[10], upkeep = d[11],
      taxPct = isIllegal and 0 or clamp(round(cRate * 0.25), 3, 12),
      workers = branchOverride == nil and d[12] or max(1, d[12]),
      hasManager = false, mgrTier = 0, mgrName = '', mgrPay = 0,
      autoDiv = false, reserve = 120,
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
  local detectedBranch = (k == 13 and t.items and GOOD_TO_BRANCH[t.items[1]]) or Biz.chosenBranch or 1
  return App.tx(function()
    p.cash = p.cash - askPrice
    local id = Biz.nextId; Biz.nextId = Biz.nextId + 1
    local nm = k == 13 and (L('Завод «','Plant "') .. W.product(t, 1) .. '»') or select(2, Civic.shopProfile(t, u))
    local f = {
      id = id, cid = cid, fmt = fmtId, prof = detectedBranch, name = nm,
      cash = 80, stock = 20,
      unitCost = d[7], sellPrice = d[8], priceMode = 2, supplyMode = 1,
      rent = 0, delivery = d[10], upkeep = d[11], taxPct = 5,
      workers = d[12], hasManager = false, mgrTier = 0, mgrName = '', mgrPay = 0,
      autoDiv = false, reserve = 160,
      conserved = false, cond = max(3, condScore), level = 1, illegal = false,
      acqK = k, acqU = u, lastSales = 0, lastProfit = 0, lastEvent = '',
    }
    Biz.firms[#Biz.firms + 1] = f
    Biz.selIdx = #Biz.firms
    if V.log then V.log(L('Покупка завода','Acquisition'), L('Куплен «' .. nm .. '» (отрасль: ' .. Biz.branchName(detectedBranch) .. ').', 'Bought ' .. nm)) end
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
    f.level = (f.level or 1) + 1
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
  local cost = qty * uCost
  if f.cash < cost then return false, L('Нужно в кассе ','Firm cash needed: ') .. V.dollars(cost) end
  return App.tx(function()
    f.cash = f.cash - cost
    f.unitCost = uCost
    f.stock = (f.stock or 0) + qty
    return true
  end)
end

-- Trigger rare industrial emergencies (Lathe injury, Workshop fire, Worker strike!)
local function maybeTriggerEmergency(f, led)
  if Biz.pendingEvent or f.illegal or f.fmt < 3 or f.conserved then return false end
  local mgrSafety = (f.mgrTier and MGR_TIERS[f.mgrTier]) and MGR_TIERS[f.mgrTier][9] or 1.0
  local chance = round(14 * mgrSafety)
  if V.rollHero(100) > chance then return false end

  local kind = V.rollHero(3)
  local p = V.person
  if kind == 1 then
    Biz.pendingEvent = {
      firmId = f.id,
      title = L('ЧП в цеху · Травма у станка!', 'Factory Emergency · Machine Injury!'),
      desc = L('На предприятии «' .. f.name .. '» токарю намотало рукав на вал станка! Цех остановлен, рабочие ждут вашего решения:',
               'At "' .. f.name .. '", a machinist\'s sleeve caught in a lathe! The shop floor has stopped and awaits your decision:'),
      opts = {
        { L('Оплатить врача, пособие семье и кожухи (-$85)', 'Pay clinic, family aid & safety guards (-$85)'), function()
          App.tx(function()
            if f.cash >= 85 then f.cash = f.cash - 85 else local rem = 85 - max(0, f.cash); f.cash = 0; p.cash = max(0, p.cash - rem) end
            f.lastEvent = L('Оплачено лечение рабочего и защита станков', 'Paid medical care & safety guards')
            V.log(L('ЧП на заводе','Emergency'), f.name .. ': ' .. f.lastEvent)
            Biz.pendingEvent = nil
          end)
        end },
        { L('Списать на вину самого рабочего (-$15, риск суда!)', 'Blame the worker (-$15, inspection & court risk!)'), function()
          App.tx(function()
            f.cash = f.cash - 15; f.cond = max(1, f.cond - 1)
            f.lastEvent = L('Цех возмущён отказом помочь раненому!', 'Workers angry over injury handling!')
            if V.rollHero(100) <= 50 and V.EduLaw then
              local t = W.Cities()[f.cid]
              V.EduLaw.legalCase = { country = t.country, cid = f.cid, charge = L('Нарушение охраны труда','Workplace safety violation'), dueDay = (V.elapsed or 0) + 4, fine = 180, prisonDays = 14, hasLawyer = false }
            end
            V.log(L('Скандал','Scandal'), f.name .. ': жалоба в инспекцию после травмы токаря!')
            Biz.pendingEvent = nil
          end)
        end },
      }
    }
  elseif kind == 2 then
    Biz.pendingEvent = {
      firmId = f.id,
      title = L('ЧП · Возгорание в цеху!', 'Emergency · Workshop Fire!'),
      desc = L('На складе сырья «' .. f.name .. '» вспыхнула проводка! Огонь подбирается к станкам:',
               'Wiring caught fire near the raw material bay at "' .. f.name .. '"!'),
      opts = {
        { L('Вызвать бригаду и заменить щиток (-$70, спасти склад)', 'Pay fire & electrical crew (-$70, save stock)'), function()
          App.tx(function()
            f.cash = f.cash - 70
            f.lastEvent = L('Пожар быстро потушен, цех спасён (-$70)', 'Fire contained, stock saved (-$70)')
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
    Biz.pendingEvent = {
      firmId = f.id,
      title = L('Конфликт · Угроза стачки рабочих', 'Labor Dispute · Strike Threat'),
      desc = L('Сотрудники «' .. f.name .. '» требуют недельной надбавки $40 за тяжёлые смены, иначе остановят станки:',
               'Workers at "' .. f.name .. '" demand a $40 bonus this week or threaten a walkout:'),
      opts = {
        { L('Выплатить премию бригаде (-$40, сбыт +20%)', 'Pay crew bonus (-$40, output +20%)'), function()
          App.tx(function()
            f.cash = f.cash - 40; f.cash = f.cash + 30
            f.lastEvent = L('Премия выплачена — бригада перевыполнила план!', 'Bonus paid — crew boosted output!')
            Biz.pendingEvent = nil
          end)
        end },
        { L('Жёстко отказать (простой цеха на неделю!)', 'Refuse demands (1-week strike shutdown!)'), function()
          App.tx(function()
            f.cash = f.cash - f.rent - f.upkeep
            f.lastEvent = L('Цех простоял неделю из-за забастовки!', 'Shop stood idle due to strike!')
            V.log(L('Стачка','Strike'), f.name .. ': ' .. f.lastEvent)
            Biz.pendingEvent = nil
          end)
        end },
      }
    }
  end
  if led then led.stopReason = Biz.pendingEvent.title end
  return true
end

function Biz.stepFirmWeek(f, demandOverride, led)
  if not f or f.cond <= 0 then return 0 end
  local t = W.Cities()[f.cid]
  if not t or t.ghost or f.conserved then
    f.cond = max(0, f.cond - 1); f.lastSales = 0; f.lastProfit = 0
    return 0
  end
  local inPrison = V.EduLaw and (V.EduLaw.prisonDays or 0) > 0
  local heroAbroad = W.C(V.hero) ~= t.country
  if (inPrison or heroAbroad) and not f.hasManager then
    f.lastSales = 0; f.lastProfit = 0
    return 0
  end

  local d = FORMATS[f.fmt] or FORMATS[1]
  local optSlots = Biz.optimalStaff(f)
  local unitsPerSlot = d[6]
  local machineCap = optSlots * unitsPerSlot

  -- Labor output: scales with active workers UP TO `optSlots`! Excess workers produce 0 extra units while still drawing full wages!
  local ownerSlot = (not f.hasManager and W.S(V.hero) == f.cid and f.fmt <= 3) and 1 or 0
  local effectiveStaff = min(optSlots, (f.workers or 0) + ownerSlot)
  if demandOverride ~= nil and effectiveStaff == 0 then effectiveStaff = optSlots end
  local laborCap = effectiveStaff * unitsPerSlot

  -- Multi-workshop coordination penalty if 2+ workshops run without an adequate manager!
  local mgrCoord = 1.0
  if demandOverride == nil and (f.level or 1) >= 2 and not f.illegal then
    local maxHandled = (f.hasManager and f.mgrTier and MGR_TIERS[f.mgrTier]) and MGR_TIERS[f.mgrTier][8] or 1
    if (f.level or 1) > maxHandled then
      mgrCoord = 0.62 -- Unmanaged extra workshops lose coordination!
    end
  end

  local effUnitCost, effDelivery = f.unitCost, f.delivery
  if demandOverride == nil then
    effUnitCost, effDelivery = Biz.effectiveSupplyCosts(f)
    if f.illegal then
      local raidPct = Biz.raidRiskPct(f)
      if V.rollHero(100) <= raidPct then
        local seized = max(0, f.cash)
        f.cash = 0; f.stock = 0; f.cond = max(0, f.cond - 4); f.conserved = true
        f.lastSales = 0; f.lastProfit = -seized
        f.lastEvent = L('ОБЛАВА ПОЛИЦИИ! Изъято $' .. seized .. '!', 'POLICE RAID! Seized $' .. seized .. '!')
        V.log(L('Облава','Raid'), f.name .. ': ' .. f.lastEvent)
        if V.EduLaw then
          V.EduLaw.legalCase = { country = t.country, cid = f.cid, charge = L('Нелегальный промысел (' .. f.name .. ')','Illegal enterprise'), dueDay = (V.elapsed or 0) + 3, fine = 90 + (f.level or 1) * 30, prisonDays = 21, hasLawyer = false }
        end
        if led then led.stopReason = f.lastEvent end
        return f.lastProfit
      end
    end

    -- Manager automatically buys raw materials up to planned labor capacity!
    if f.hasManager and f.stock < laborCap and f.cash >= effUnitCost * 5 then
      local needQ = min(laborCap - f.stock, fl((f.cash * 0.72) / effUnitCost))
      if needQ > 0 then
        f.cash = f.cash - needQ * effUnitCost
        f.unitCost = effUnitCost
        f.stock = f.stock + needQ
      end
    end

    maybeTriggerEmergency(f, led)
  end

  local equipCap = fl(machineCap * (f.cond / 10.0))
  local pwrFactor = (f.fmt >= 4 and not f.illegal and (t.power or 70) < 40) and 0.5 or 1.0
  local maxOutput = fl(min(f.stock, min(equipCap, laborCap)) * pwrFactor * mgrCoord)

  -- Higher workshop lines (e.g. Radiators & Tools in addition to Pots) raise average product value!
  local lineValueBonus = demandOverride ~= nil and 0 or (((f.level or 1) - 1) * 2)
  local pm = f.priceMode or 2
  local sellP = demandOverride ~= nil and f.sellPrice or ((pm == 1 and max(effUnitCost + 1, d[8] - 1) or pm == 3 and (d[8] + 3) or d[8]) + lineValueBonus)
  local pmDemandMult = pm == 1 and 1.28 or pm == 3 and 0.74 or 1.0
  local mgrSalesMult = (f.hasManager and f.mgrTier and MGR_TIERS[f.mgrTier]) and MGR_TIERS[f.mgrTier][7] or 1.0

  local marketFactor = 1.0
  if demandOverride == nil then
    local localTax = (V.Politics and V.Politics.cityTax and V.Politics.cityTax[f.cid]) or 10
    local taxDrag = localTax > 14 and 0.82 or 1.0
    local mr = V.rollHero(100)
    marketFactor = (mr <= 20 and 0.50 or mr >= 82 and 1.25 or 1.0) * taxDrag
  end

  local baseDemand = demandOverride or fl(machineCap * marketFactor * pmDemandMult * mgrSalesMult)
  local sold = min(maxOutput, max(0, baseDemand))
  local cogs = sold * f.unitCost
  f.stock = f.stock - sold
  local revenue = sold * sellP

  -- Payroll (`workers * wage` — ALL hired workers get paid even if overstaffed or out of raw stock!) + Manager salary
  local wage = Biz.workerWeeklyWage(f)
  local laborCost = (f.workers or 0) * wage + (f.hasManager and (f.mgrPay or 30) or 0)
  local tax = f.illegal and 0 or round(revenue * (f.taxPct or 5) / 100.0)
  local delivery = sold > 0 and (demandOverride ~= nil and f.delivery or effDelivery) or 0
  local expenses = laborCost + f.rent + delivery + f.upkeep + tax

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
  if demandOverride == nil and f.autoDiv and f.cash > (f.reserve or 120) and V.person then
    divPaid = f.cash - (f.reserve or 120)
    f.cash = f.reserve or 120
    V.person.cash = V.person.cash + divPaid
  end
  if led then
    led.bizProfit = (led.bizProfit or 0) + f.lastProfit
    led.bizDivs = (led.bizDivs or 0) + divPaid
  end

  if demandOverride == nil and f.cash < -55 then
    f.cond = 0; f.stock = 0; f.conserved = true
    f.lastEvent = L('БАНКРОТСТВО! Дело «' .. f.name .. '» прогорело из-за убытков.', 'BANKRUPT! "' .. f.name .. '" failed.')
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

-- ============================================================================
-- UI SCREENS: Main Business Hub, Manager Candidates, Cashbox/Liquidation & Emergencies
-- ============================================================================
local function drawBizScreen()
  local cid = W.S(V.hero); local t = W.city(V.hero)
  V.header(L('Моё дело · Цеха, Штат и Сырьё', 'Enterprise · Workshops & Staff'))
  V.tabs({L('Управление','Manage'), L('Легальное','Open Legal'), L('Подпольное','Open Shadow')})

  if V.filter == 1 then
    if #Biz.firms == 0 then
      V.wrap(L('У вас пока нет предприятия. Откройте вкладку «Легальное» (выбор отрасли, цехов и поставок) или «Подпольное».',
               'No active enterprises. Switch to "Open Legal" or "Open Shadow".'), 220, 444, 22)
    else
      Biz.selIdx = clamp(Biz.selIdx, 1, #Biz.firms)
      local f = Biz.firms[Biz.selIdx]
      local uCost, _, supDesc = Biz.effectiveSupplyCosts(f)
      local optSlots = Biz.optimalStaff(f)
      local wage = Biz.workerWeeklyWage(f)
      local payroll = (f.workers or 0) * wage + (f.hasManager and (f.mgrPay or 0) or 0)

      V.card(8, 196, 464, 174)
      V.bold(16, 202, f.name .. ' (Цехов: ' .. min(3, f.level or 1) .. ')', 346, 17)
      if #Biz.firms > 1 then
        V.btn(362, 200, 100, 32, Biz.selIdx .. '/' .. #Biz.firms .. ' >', function() Biz.selIdx = (Biz.selIdx % #Biz.firms) + 1 end)
      end
      V.text(16, 226, L('Выпуск: ','Produces: ') .. Biz.activeProductsLine(f), 444, 15)
      V.text(16, 248, L('Сырьё: ','Raw input: ') .. Biz.rawName(f.prof) .. ' · ' .. supDesc .. ' ($' .. uCost .. ')', 444, 15)
      V.text(16, 270, L('Касса: ','Cash: ') .. V.dollars(f.cash) .. L(' · Склад сырья: ',' · Raw stock: ') .. f.stock .. L(' ед. · Итог: ',' u · Net: ') .. V.dollars(f.lastProfit) .. L('/нед','/wk'), 444, 15)
      local overWarn = (f.workers or 0) > optSlots and L(' [ПЕРЕБОР!]',' [EXCESS!]') or ''
      V.text(16, 292, L('Штат: ','Staff: ') .. (f.workers or 0) .. '/' .. optSlots .. L(' раб. · ФОТ -$',' · Payroll -$') .. payroll .. L('/нед','/wk') .. overWarn, 444, 15)
      local mgrTxt = f.hasManager and (f.mgrName .. ' ($' .. f.mgrPay .. L('/нед, авто-закуп)','/wk, auto-buy)')) or L('Нет (закупка вручную)','None (manual buy)')
      V.text(16, 314, L('Управл.: ','Manager: ') .. mgrTxt, 444, 15)
      V.text(16, 338, f.lastEvent ~= '' and f.lastEvent or (L('Износ станков: ','Equipment: ') .. f.cond .. '/10'), 444, 14)

      if f.cond > 0 then
        -- Row 1: Staff Hiring / Firing (-1 / +1 worker)
        V.btn(8, 378, 228, 48, L('Уволить раб. (-1)','Fire worker (-1)'), function()
          if (f.workers or 0) > 0 then App.tx(function() f.workers = f.workers - 1 end) end
        end)
        V.btn(244, 378, 228, 48, L('Нанять раб. (+1 · $' .. wage .. ')','Hire worker (+1 · $' .. wage .. ')'), function()
          App.tx(function() f.workers = (f.workers or 0) + 1 end)
        end)

        -- Row 2: Buy Raw Batch & Supply Source / Price
        V.btn(8, 432, 228, 48, L('Закупить 40 сырья','Buy 40 raw ($' .. (40 * uCost) .. ')'), function()
          local ok, m = Biz.buyBatch(f, 40); V.err = not ok and m or nil
        end)
        V.btn(244, 432, 228, 48, L('Поставки / Цены >','Supply / Price >'), function()
          App.tx(function()
            if not f.illegal then f.supplyMode = (f.supplyMode == 1) and 2 or 1 end
            f.priceMode = ((f.priceMode or 2) % 3) + 1
          end)
        end)

        -- Row 3: Open Next Workshop Line!
        local upCost = Biz.upgradeCost(f)
        local upLbl = (f.level or 1) < 3 and not f.illegal
          and (L('Цех №' .. ((f.level or 1) + 1) .. ': ','Shop #' .. ((f.level or 1) + 1) .. ': ') .. Biz.nextWorkshopProduct(f) .. ' (' .. V.dollars(upCost) .. ')')
          or (f.level or 1) < 5 and (L('Модернизация (','Upgrade (') .. V.dollars(upCost) .. ')')
          or L('Все 3 цеха открыты (Макс.)','All workshops open (Max)')
        V.btn(8, 486, 464, 48, upLbl, function()
          local ok, m = Biz.upgradeFirm(f); V.err = not ok and m or nil
        end)

        -- Row 4: Manager Selection Screen & Cashbox / Dividends / Sell Business Screen!
        V.btn(8, 540, 228, 52, L('Управляющий...','Manager...'), V.go('biz_mgr'))
        V.btn(244, 540, 228, 52, L('Касса / Продать >','Cash / Sell >'), V.go('biz_cash'))
      else
        V.btn(8, 420, 464, 58, L('Ликвидировать закрытый участок (+$' .. Biz.liquidationValue(f) .. ')','Liquidate closed lot'), function()
          Biz.closeAndSellFirm(Biz.selIdx)
        end)
      end
    end
  elseif V.filter == 2 then
    if not cid or not t or t.ghost then
      V.info(2, L('Открыть дело можно только в поселении.','Must be in an active settlement.'))
    else
      local bid = Biz.chosenBranch or 1
      local bDef = Biz.branchDef(bid)
      local sc = Biz.scanSupplyChain(cid, bid)
      V.btn(8, 198, 464, 50, L('Отрасль: ','Branch: ') .. Biz.branchName(bid) .. '  [Сменить >]', function()
        Biz.chosenBranch = (bid % #BRANCHES) + 1
      end)
      V.card(8, 254, 464, 74)
      V.text(16, 260, L('Сырьё: ','Raw: ') .. Biz.rawName(bid) .. ' -> ' .. (V.ru and bDef[6][1] or bDef[7][1]), 444, 15)
      local locLine = sc.localOk and (L('В городе есть: ','Here: ') .. sc.localGood .. ' (-25% $)')
                                  or (sc.neighborCid and (L('Возить сырьё из г. ','Import raw from ') .. W.title(W.Cities()[sc.neighborCid]) .. ' (' .. sc.neighborDist .. L(' ш.)',' st)')) or L('Сырьё привозное (+25%)','Imported raw (+25%)'))
      V.text(16, 286, locLine, 444, 15)

      for i = 1, 4 do
        local d = FORMATS[i]
        V.btn(8, 336 + (i - 1) * 56, 464, 50, L(d[2], d[3]) .. ' · ' .. V.dollars(d[4] + 80) .. L(' (вкл. $80 кассы)',' (w/ $80)'), function()
          local ok, m = Biz.openNew(cid, i, 80, nil, false, bid)
          if ok then V.filter = 1; V.err = nil else V.err = m end
        end)
      end
      if t.business and t.business[13] and t.business[13].count > 0 then
        local prodName = W.product(t, 1)
        V.btn(8, 562, 464, 48, L('Выкупить завод города: ','Buy town plant: ') .. prodName, function()
          local ok, m = Biz.acquireExisting(cid, 13, 1); if ok then V.filter = 1 else V.err = m end
        end)
      end
    end
  else
    if not cid or not t or t.ghost then
      V.info(2, L('Нужно находиться в поселении.','Must be in a settlement.'))
    else
      V.wrap(L('Подпольное дело не платит налогов и даёт быструю маржу, но каждую неделю грозит облавой полиции, конфискацией кассы и судом!',
               'Shadow enterprises pay 0% tax with high margins, but risk weekly police raids & arrest!'), 204, 444, 20)
      for idx, fmtId in ipairs({6, 7, 8}) do
        local d = FORMATS[fmtId]
        V.btn(8, 286 + (idx - 1) * 72, 464, 62, L(d[2], d[3]) .. ' · ' .. V.dollars(d[4] + 60) .. L(' (с кассой $60)',' (w/ $60)'), function()
          local ok, m = Biz.openNew(cid, fmtId, 60)
          if ok then
            if fmtId == 6 and V.Under then V.Under.bookie = { cid = cid, licensed = false, cash = 60, reserved = 0 } end
            V.filter = 1; V.err = nil
          else V.err = m end
        end)
      end
    end
  end
  V.bottom(V.go(cid and 'place' or 'hero'))
end

-- Screen: Choose Manager from 3 Candidates (Experience vs Weekly Salary + Auto-Restock!)
local function drawBizManagerScreen()
  local f = Biz.firms[Biz.selIdx]
  if not f then V.screen = 'business'; return end
  V.header(L('Подбор управляющего · ', 'Hire Manager · ') .. f.name)
  V.wrap(L('Управляющий сам закупает сырьё под штат рабочих и ведёт дела в ваше отсутствие. Чем выше опыт — тем дешевле закупки, выше координация 2–3 цехов и реже ЧП!',
           'A manager automatically buys raw materials and runs multiple workshops. Higher experience lowers costs and prevents accidents!'), 68, 444, 19)

  local cands = Biz.listManagerCandidates(f.cid)
  local perksRu = {
    'Авто-закуп сырья (+8% к цене), тянет до 2 цехов',
    'Точный закуп без наценок, до 3 цехов, -50% ЧП',
    'Оптовая скидка -15% на сырьё, +22% сбыт, минимум ЧП',
  }
  local perksEn = {
    'Auto-buys raw (+8% cost), handles up to 2 workshops',
    'Exact auto-buy, handles 3 workshops, -50% accidents',
    '-15% raw discount, +22% sales, -75% accidents',
  }
  for i = 1, 3 do
    local c = cands[i]
    local y = 166 + (i - 1) * 112
    local active = f.hasManager and f.mgrTier == c.tier
    V.card(8, y, 464, 102)
    V.bold(16, y + 8, c.name .. ' · ' .. c.role .. (active and L(' [НАНЯТ]',' [HIRED]') or ''), 320, 17)
    V.text(16, y + 34, L('Опыт: ','Exp: ') .. c.exp .. '/100  ·  ' .. L('Зарплата: $','Salary: $') .. c.salary .. L('/нед','/wk'), 320, 16)
    V.text(16, y + 60, (V.ru and perksRu or perksEn)[i], 444, 14)
    if not active then
      V.btn(336, y + 10, 126, 44, L('Нанять','Hire'), function() Biz.hireManager(f, c); V.screen = 'business' end)
    end
  end
  if f.hasManager then
    V.btn(8, 514, 464, 54, L('Уволить управляющего (управлять вручную)','Dismiss manager (run manually)'), function()
      Biz.hireManager(f, nil); V.screen = 'business'
    end)
  end
  V.bottom(V.go('business'))
end

-- Screen: Flexible Cashbox Transfers ($50 / $250 / $1000 / All Profit), Auto-Dividends & Sell/Close Business!
local function drawBizCashScreen()
  local f = Biz.firms[Biz.selIdx]; local p = V.person
  if not f or not p then V.screen = 'business'; return end
  V.header(L('Касса, Дивиденды и Продажа', 'Cashbox, Dividends & Sale'))
  V.card(8, 66, 464, 86)
  V.bold(16, 74, f.name, 444, 18)
  V.text(16, 102, L('В кассе дела: ','Firm cash: ') .. V.dollars(f.cash) .. '   ·   ' .. L('В кошельке: ','Your wallet: ') .. V.dollars(p.cash), 444, 17)
  V.text(16, 126, L('Неснижаемый резерв под сырьё и ФОТ: $','Working reserve: $') .. (f.reserve or 120), 444, 15)

  -- Deposit row
  V.bold(16, 164, L('Вложить из кошелька в кассу дела:', 'Invest from wallet into firm:'), 448, 17)
  V.btn(8, 190, 148, 50, '+$50', function() local ok, m = Biz.transferCash(f, 50); V.err = not ok and m or nil end)
  V.btn(166, 190, 148, 50, '+$250', function() local ok, m = Biz.transferCash(f, 250); V.err = not ok and m or nil end)
  V.btn(324, 190, 148, 50, '+$1 000', function() local ok, m = Biz.transferCash(f, 1000); V.err = not ok and m or nil end)

  -- Withdraw row
  V.bold(16, 254, L('Вывести из кассы себе в кошелёк:', 'Withdraw to personal wallet:'), 448, 17)
  V.btn(8, 280, 148, 50, L('Взять $50','Take $50'), function() local ok, m = Biz.transferCash(f, -50); V.err = not ok and m or nil end)
  V.btn(166, 280, 148, 50, L('Взять $250','Take $250'), function() local ok, m = Biz.transferCash(f, -250); V.err = not ok and m or nil end)
  V.btn(324, 280, 148, 50, L('Взять $1 000','Take $1k'), function() local ok, m = Biz.transferCash(f, -1000); V.err = not ok and m or nil end)

  local surplus = max(0, (f.cash or 0) - (f.reserve or 120))
  V.btn(8, 340, 464, 52, L('Снять сверх резерва (+$' .. surplus .. ')', 'Withdraw above reserve (+$' .. surplus .. ')'), function()
    if surplus > 0 then Biz.transferCash(f, -surplus) else V.err = L('Сверх резерва $' .. (f.reserve or 120) .. ' пока нет излишка','No surplus above reserve yet') end
  end)

  V.btn(8, 402, 464, 52, (f.autoDiv and '[ВКЛ] ' or '[ВЫКЛ] ') .. L('Авто-вывод прибыли за неделю', 'Auto-transfer weekly profit'), function()
    App.tx(function() f.autoDiv = not f.autoDiv end)
  end)

  -- Sell / Close Enterprise!
  local liq = Biz.liquidationValue(f)
  V.btn(8, 476, 464, 58, L('Продать и закрыть дело (+' .. V.dollars(liq) .. ')','Sell & close enterprise (+' .. V.dollars(liq) .. ')'), function()
    Biz.closeAndSellFirm(Biz.selIdx)
    V.screen = 'business'
  end)

  V.bottom(V.go('business'))
end

-- Screen: Interactive Industrial Emergency Modal!
local function drawBizEventScreen()
  local ev = Biz.pendingEvent
  if not ev then V.screen = 'business'; return end
  V.header(ev.title)
  local y = V.wrap(ev.desc, 80, 444, 23)
  for i, opt in ipairs(ev.opts) do
    V.btn(8, max(230, y + 22) + (i - 1) * 80, 464, 70, opt[1], function()
      opt[2]()
      if V.Week and V.Week.lastReport and not V.Week.lastReport.seen then V.screen = 'week_report'
      elseif V.Week and V.Week.remainingDays > 0 then V.Week.advanceTurn()
      else V.screen = 'business' end
    end)
  end
end

function Biz.pack()
  local out = {}
  for _, f in ipairs(Biz.firms) do
    out[#out + 1] = table.concat({
      f.id, f.cid, f.fmt, esc(f.name), f.cash, f.stock, f.unitCost, f.sellPrice,
      f.rent, f.delivery, f.upkeep, f.taxPct, f.workers, f.hasManager and 1 or 0,
      f.conserved and 1 or 0, f.cond, f.acqK, f.acqU, f.lastSales, f.lastProfit,
      f.level or 1, f.illegal and 1 or 0, f.prof or 1, f.priceMode or 2, f.supplyMode or 1,
      f.mgrTier or 0, esc(f.mgrName or ''), f.mgrPay or 0, f.autoDiv and 1 or 0, f.reserve or 120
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
        autoDiv = p[29] == '1', reserve = tonumber(p[30]) or 120, lastEvent = '',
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
    acts[#acts + 1] = { L('Моё дело (цеха, штат, продажа)', 'My enterprises (workshops & staff)'), function() V.filter = #Biz.firms > 0 and 1 or 2; V.err = nil; V.screen = 'business' end }
  end,
  deal_cards = function(cards)
    if #Biz.firms > 0 then
      local f = Biz.firms[1]
      cards[#cards + 1] = {
        f.name .. ': ' .. L('касса ','cash ') .. V.dollars(f.cash) .. ' (' .. (f.lastProfit >= 0 and '+' or '') .. V.dollars(f.lastProfit) .. L('/н)','/w)'),
        function() V.filter = 1; V.screen = 'business' end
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
