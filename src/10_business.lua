-- 10_business.lua: Unified Official & Underground Enterprises ("Моё дело"), Upgrades/Investments, Bankruptcy & Raid Risks
local V = App.V
local fl, min, max, round, clamp = App.math.fl, App.math.min, App.math.max, App.math.round, App.math.clamp
local L, esc, unesc = V.L, V.esc, V.unesc
local W, Civic = V.World, V.Civic

-- Formats: { id, ru, en, setupCost, baseCap, unitCost, sellPrice, rent, delivery, upkeep, workers, illegal }
local FORMATS = {
  {1, 'Рыночный ларёк',      'Market stall',         120,  50, 3,  6,  25, 12,  5, 0, false},
  {2, 'Магазин',             'Retail shop',          380, 120, 4,  8,  45, 18,  8, 1, false},
  {3, 'Мастерская ремесла',  'Craft workshop',       340,  80, 5, 11,  35, 14,  9, 1, false},
  {4, 'Мини-фабрика',        'Mini-factory',         950, 220, 6, 14,  80, 28, 18, 3, false},
  {5, 'Готовый завод',       'Industrial plant',    2200, 500, 7, 16, 160, 55, 35, 6, false},
  -- Underground / High-Risk Enterprises (no tax, high margin, real police raid & arrest risk!)
  {6, 'Подпольный тотализатор','Underground bookie', 160,  70, 2,  7,  18,  0,  6, 1, true},
  {7, 'Ростовщическая касса', 'Shadow loan office',  260,  90, 2,  8,  22,  0,  8, 1, true},
  {8, 'Подпольный цех',      'Bootleg workshop',     480, 150, 3, 11,  35, 10, 12, 2, true},
}

local Biz = {
  nextId = 1,
  firms = {}, -- { id, cid, fmt, name, cash, stock, unitCost, sellPrice, rent, delivery, upkeep, taxPct, workers, hasManager, conserved, cond, level, illegal, acqK, acqU, lastSales, lastProfit, lastEvent }
  selIdx = 1,
}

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

function Biz.openNew(cid, fmtId, initialCashbox, customName, forceLicensed)
  local p = V.person; local t = W.Cities()[cid]; local d = FORMATS[fmtId]
  if not p or not t or t.ghost or not d then return false, L('Недоступно','Unavailable') end
  local inject = initialCashbox or 0
  local totalNeed = d[4] + inject
  if p.cash < totalNeed then return false, L('Нужно ','Need ') .. V.dollars(totalNeed) end
  local cRate = W.Countries()[t.country].rate or 5
  local isIllegal = d[12] and not forceLicensed
  return App.tx(function()
    p.cash = p.cash - totalNeed
    local id = Biz.nextId; Biz.nextId = Biz.nextId + 1
    local f = {
      id = id, cid = cid, fmt = fmtId,
      name = customName or (L(d[2], d[3]) .. ' #' .. id),
      cash = inject, stock = 0,
      unitCost = d[6], sellPrice = d[7],
      rent = d[8], delivery = d[9], upkeep = d[10],
      taxPct = isIllegal and 0 or clamp(round(cRate * 0.25), 3, 12),
      workers = d[11], hasManager = false, conserved = false,
      cond = 9, level = 1, illegal = isIllegal,
      acqK = 0, acqU = 0, lastSales = 0, lastProfit = 0, lastEvent = '',
    }
    Biz.firms[#Biz.firms + 1] = f
    Biz.selIdx = #Biz.firms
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
      id = id, cid = cid, fmt = fmtId, name = nm,
      cash = 40, stock = 0,
      unitCost = d[6], sellPrice = d[7],
      rent = 0, delivery = d[9], upkeep = d[10], taxPct = 5,
      workers = d[11], hasManager = false, conserved = false,
      cond = max(3, condScore), level = 1, illegal = false,
      acqK = k, acqU = u, lastSales = 0, lastProfit = 0, lastEvent = '',
    }
    Biz.firms[#Biz.firms + 1] = f
    Biz.selIdx = #Biz.firms
    return true, f
  end)
end

-- Invest to expand capacity, improve equipment & lower raid/bankruptcy risk (Levels 1 -> 5!)
function Biz.upgradeCost(f)
  local d = FORMATS[f.fmt] or FORMATS[1]
  return round(d[4] * 0.55 * (f.level or 1))
end

function Biz.upgradeFirm(f)
  local p = V.person
  if not f or f.cond <= 0 then return false, L('Предприятие закрыто','Enterprise closed') end
  if (f.level or 1) >= 5 then return false, L('Достигнут максимальный 5 уровень развития!','Max level 5 reached!') end
  local cost = Biz.upgradeCost(f)
  if p.cash < cost then return false, L('Для расширения нужно в кошельке ','Upgrade costs ') .. V.dollars(cost) end
  return App.tx(function()
    p.cash = p.cash - cost
    f.level = (f.level or 1) + 1
    f.cond = min(10, (f.cond or 8) + 2)
    f.lastEvent = f.illegal
      and L('Усилена сеть и прикрытие (Ур. ' .. f.level .. ')', 'Expanded network & cover (Lv.' .. f.level .. ')')
      or L('Куплено новое оборудование (Ур. ' .. f.level .. ')', 'Upgraded equipment & capacity (Lv.' .. f.level .. ')')
    return true
  end)
end

function Biz.transferCash(f, deltaFromHero)
  local p = V.person
  if not f or not p then return false end
  if deltaFromHero > 0 and p.cash < deltaFromHero then return false, L('Не хватает личных денег','Not enough personal cash') end
  if deltaFromHero < 0 and f.cash < (-deltaFromHero) then return false, L('Не хватает денег в кассе дела','Not enough firm cash') end
  return App.tx(function()
    p.cash = p.cash - deltaFromHero
    f.cash = f.cash + deltaFromHero
    return true
  end)
end

function Biz.buyBatch(f, qty)
  if not f or f.cond <= 0 or qty <= 0 then return false end
  local cost = qty * f.unitCost
  if f.cash < cost then return false, L('Пополните кассу дела на ','Firm cash needed: ') .. V.dollars(cost) end
  return App.tx(function()
    f.cash = f.cash - cost
    f.stock = (f.stock or 0) + qty
    return true
  end)
end

-- Weekly calculation: exact deterministic benchmark when `demandOverride` is given;
-- in live play includes market slumps & bankruptcy risk (official) + police raid & arrest risk (illegal)!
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

  if demandOverride == nil then
    -- 1. Illegal Enterprise Police Raid Check!
    if f.illegal then
      local raidPct = Biz.raidRiskPct(f)
      if V.rollHero(100) <= raidPct then
        local seized = max(0, f.cash)
        f.cash = 0; f.stock = 0; f.cond = max(0, f.cond - 4); f.conserved = true
        f.lastSales = 0; f.lastProfit = -seized
        f.lastEvent = L('ОБЛАВА ПОЛИЦИИ! Изъято $' .. seized .. ', точка прикрыта!', 'POLICE RAID! Seized $' .. seized .. '!')
        if V.EduLaw then
          V.EduLaw.legalCase = {
            country = t.country, cid = f.cid,
            charge = L('Организация подпольного промысла (' .. f.name .. ')', 'Illegal enterprise (' .. f.name .. ')'),
            dueDay = (V.elapsed or 0) + 3, fine = 90 + (f.level or 1) * 30, prisonDays = 21, hasLawyer = false,
          }
        end
        if led then led.stopReason = f.lastEvent end
        return f.lastProfit
      end
    end

    -- Auto-restock working capital
    if f.stock < fl(cap * 0.4) and f.cash >= f.unitCost * 10 then
      local autoQ = min(cap - f.stock, fl((f.cash * 0.65) / f.unitCost))
      if autoQ > 0 then f.cash = f.cash - autoQ * f.unitCost; f.stock = f.stock + autoQ end
    end
  end

  local equipCap = fl(cap * (f.cond / 10.0) * 1.2)
  local pwrFactor = (f.fmt >= 4 and not f.illegal and (t.power or 70) < 40) and 0.5 or 1.0
  local laborCap = (f.workers > 0 or f.hasManager or W.S(V.hero) == f.cid or demandOverride ~= nil) and cap or fl(cap * 0.4)
  local maxOutput = fl(min(f.stock, min(equipCap, laborCap)) * pwrFactor)

  -- Market swing in live mode: slumps can make an under-capitalized official shop lose money & go bankrupt!
  local marketFactor = 1.0
  local extraShock = 0
  if demandOverride == nil then
    local mr = V.rollHero(100)
    if mr <= 22 then
      marketFactor = 0.42 -- Severe demand slump / competitor price war!
      f.lastEvent = L('Спад спроса и демпинг конкурентов!', 'Demand slump & price war!')
    elseif mr <= 40 then
      marketFactor = 0.72
      extraShock = round(f.upkeep * 1.5) -- Equipment repair / inspection bill!
      f.cond = max(1, f.cond - 1)
      f.lastEvent = L('Внеплановый ремонт и проверка (-$' .. extraShock .. ')', 'Unexpected repair bill (-$' .. extraShock .. ')')
    elseif mr >= 82 then
      marketFactor = 1.25
      f.lastEvent = L('Удачная неделя: высокий спрос!', 'Strong local demand this week!')
    else
      f.lastEvent = L('Штатная работа недели', 'Normal operating week')
    end
  end

  local baseDemand = demandOverride or fl(cap * marketFactor * clamp(1.15 - (f.sellPrice - d[7]) * 0.12, 0.2, 1.25))
  local sold = min(maxOutput, max(0, baseDemand))
  local cogs = sold * f.unitCost
  f.stock = f.stock - sold
  local revenue = sold * f.sellPrice

  local wagePerWorker = max(10, round((Civic.meanWeeklyWage(t) or 24) * 0.75))
  local laborCost = (f.workers or 0) * wagePerWorker + (f.hasManager and round(wagePerWorker * 1.3) or 0)
  local tax = f.illegal and 0 or round(revenue * (f.taxPct or 5) / 100.0)
  local delivery = sold > 0 and f.delivery or 0
  local expenses = laborCost + f.rent + delivery + f.upkeep + tax + extraShock

  f.cash = f.cash + revenue - expenses
  f.lastSales = revenue
  f.lastProfit = revenue - cogs - expenses

  -- Official Business Bankruptcy check!
  if demandOverride == nil and f.cash < -45 then
    f.cond = 0; f.stock = 0; f.conserved = true
    f.lastEvent = L('БАНКРОТСТВО! Дело «' .. f.name .. '» прогорело из-за кассового разрыва и убытков.',
                    'BANKRUPT! "' .. f.name .. '" failed due to losses and cash shortfall.')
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

-- UI Screen: Unified Official & Underground Business Management + Upgrades
local function drawBizScreen()
  local cid = W.S(V.hero); local t = W.city(V.hero)
  V.header(L('Моё дело (Легальное и Подпольное)', 'My Enterprises (Legal & Shadow)'))
  V.tabs({L('Управление','Manage'), L('Легальное','Open Legal'), L('Подпольное','Open Shadow')})

  if V.filter == 1 then
    if #Biz.firms == 0 then
      V.wrap(L('У вас пока нет открытого дела. Выберите вкладку «Легальное» (риск прогореть на рынке) или «Подпольное» (высокий доход, но риск облавы и суда).',
               'No enterprises yet. Open a Legal business (market bankruptcy risk) or Shadow operation (high profit, police raid risk).'), 220, 444, 22)
    else
      Biz.selIdx = clamp(Biz.selIdx, 1, #Biz.firms)
      local f = Biz.firms[Biz.selIdx]
      local ft = W.Cities()[f.cid]
      local tag = f.cond <= 0 and L(' [ПРОГОРЕЛО]',' [BANKRUPT]') or f.illegal and L(' [ПОДПОЛЬНОЕ]',' [SHADOW]') or L(' [ЛЕГАЛЬНОЕ]',' [LEGAL]')
      V.card(8, 200, 464, 158)
      V.bold(16, 206, f.name .. ' · Ур.' .. (f.level or 1) .. tag, 340, 17)
      if #Biz.firms > 1 then
        V.btn(358, 206, 104, 34, Biz.selIdx .. '/' .. #Biz.firms .. ' >', function() Biz.selIdx = (Biz.selIdx % #Biz.firms) + 1 end)
      end
      V.text(16, 232, (ft and W.title(ft) or '?') .. ' · ' .. L('Касса: ','Cash: ') .. V.dollars(f.cash) .. L(' · Запас: ',' · Stock: ') .. f.stock .. L(' ед.',' u'), 444, 17)
      local riskStr = f.illegal and (L('Риск облавы: ','Raid risk: ') .. Biz.raidRiskPct(f) .. '%/нед') or (L('Износ: ','Cond: ') .. f.cond .. '/10 (при -$45 банкрот)')
      V.text(16, 258, L('Прибыль нед.: ','Wk profit: ') .. V.dollars(f.lastProfit) .. '  ·  ' .. riskStr, 444, 16)
      V.text(16, 284, (f.lastEvent and f.lastEvent ~= '') and f.lastEvent or (L('Капитал: ','Equity: ') .. V.dollars(Biz.equity(f))), 444, 15)
      V.text(16, 310, L('Управляющий: ','Manager: ') .. (f.hasManager and L('нанят','hired') or L('нет','none')) .. L(' · Цена: $',' · Price: $') .. f.sellPrice, 444, 15)

      if f.cond > 0 then
        local upCost = Biz.upgradeCost(f)
        V.btn(8, 368, 464, 54, (f.level or 1) < 5 and (L('Расширить дело (инвестиция ','Expand & Upgrade (') .. V.dollars(upCost) .. ' -> Ур.' .. ((f.level or 1) + 1) .. ')') or L('Максимальный 5 уровень расширений','Max Level 5 reached'), function()
          local ok, m = Biz.upgradeFirm(f); V.err = not ok and m or nil
        end)
        V.btn(8, 430, 228, 54, L('Внести $50 в кассу','Deposit $50'), function() local ok, m = Biz.transferCash(f, 50); V.err = not ok and m or nil end)
        V.btn(244, 430, 228, 54, L('Забрать $50 себе','Withdraw $50'), function() local ok, m = Biz.transferCash(f, -50); V.err = not ok and m or nil end)
        V.btn(8, 492, 228, 54, L('Закупить 25 ед.','Buy 25 stock'), function() local ok, m = Biz.buyBatch(f, 25); V.err = not ok and m or nil end)
        V.btn(244, 492, 228, 54, f.hasManager and L('Уволить управл.','Fire manager') or L('Нанять управл.','Hire manager'), function()
          App.tx(function() f.hasManager = not f.hasManager end)
        end)
        V.btn(8, 554, 228, 50, L('Цена продажи +$1','Price +$1'), function()
          App.tx(function() f.sellPrice = f.sellPrice >= f.unitCost * 4 and (f.unitCost + 1) or (f.sellPrice + 1) end)
        end)
        V.btn(244, 554, 228, 50, f.conserved and L('Открыть снова','Reopen') or L('Заморозить','Pause'), function()
          App.tx(function() f.conserved = not f.conserved end)
        end)
      end
    end
  elseif V.filter == 2 then
    if not cid or not t or t.ghost then
      V.info(2, L('Открыть дело можно только в живом поселении.','Must be in an active settlement.'))
    else
      for i = 1, 4 do
        local d = FORMATS[i]
        V.btn(8, 204 + (i - 1) * 66, 464, 58, L(d[2], d[3]) .. ' · ' .. V.dollars(d[4] + 60) .. L(' (с оборотной кассой)',' (w/ $60 cash)'), function()
          local ok, m = Biz.openNew(cid, i, 60)
          if ok then V.filter = 1; V.err = nil else V.err = m end
        end)
      end
      if t.business and t.business[19] and t.business[19].count > 0 then
        V.btn(8, 472, 464, 56, L('Выкупить городской магазин','Buy existing town shop'), function()
          local ok, m = Biz.acquireExisting(cid, 19, 1); if ok then V.filter = 1 else V.err = m end
        end)
      end
      if t.business and t.business[13] and t.business[13].count > 0 then
        V.btn(8, 536, 464, 56, L('Выкупить городской завод №1','Buy town plant #1'), function()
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
      f.level or 1, f.illegal and 1 or 0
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
        level = tonumber(p[21]) or 1, illegal = p[22] == '1', lastEvent = '',
      }
    end
  end
end

V.Biz = Biz
App.reg('business', {
  hasFirmIn = Biz.hasFirmIn,
  stepFirmWeek = Biz.stepFirmWeek,
  upgradeFirm = Biz.upgradeFirm,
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
