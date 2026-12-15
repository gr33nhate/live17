-- 10_business.lua: Own Business ("От ларька до завода"), Separate Cashbox, 4-Step Weekly Calc & Non-Double-Counted City Hooks
local V = App.V
local fl, min, max, round, clamp = App.math.fl, App.math.min, App.math.max, App.math.round, App.math.clamp
local L, esc, unesc = V.L, V.esc, V.unesc
local W, Civic, Know = V.World, V.Civic, V.Know

-- Formats: 1=Stall, 2=Shop, 3=Workshop, 4=MiniFactory, 5=Plant
local FORMATS = {
  {1, 'Рыночный ларёк', 'Market stall',   120,  50,  3,  6, 25, 12,  5, 0},
  {2, 'Магазин',        'Retail shop',    380, 120,  4,  8, 45, 18,  8, 1},
  {3, 'Мастерская',     'Workshop',       340,  80,  5, 11, 35, 14,  9, 1},
  {4, 'Мини-фабрика',   'Mini-factory',   950, 220,  6, 14, 80, 28, 18, 3},
  {5, 'Готовый завод',  'Industrial plant',2200,500,  7, 16,160, 55, 35, 6},
}

local Biz = {
  nextId = 1,
  firms = {}, -- list of { id, cid, fmt, name, cash, stock, unitCost, sellPrice, rent, delivery, upkeep, taxPct, workers, hasManager, conserved, cond, acqK, acqU, lastSales, lastProfit }
  selIdx = 1,
}

function Biz.hasFirmIn(cid)
  for _, f in ipairs(Biz.firms) do if f.cid == cid and f.cond > 0 then return true end end
  return false
end

function Biz.openNew(cid, fmtId, initialCashbox)
  local p = V.person; local t = W.Cities()[cid]; local d = FORMATS[fmtId]
  if not p or not t or t.ghost or not d then return false, L('Недоступно','Unavailable') end
  local inject = initialCashbox or 0
  local totalNeed = d[4] + inject
  if p.cash < totalNeed then return false, L('Нужно ','Need ') .. V.dollars(totalNeed) end
  local cRate = W.Countries()[t.country].rate or 5
  return App.tx(function()
    p.cash = p.cash - totalNeed
    local id = Biz.nextId; Biz.nextId = Biz.nextId + 1
    local f = {
      id = id, cid = cid, fmt = fmtId,
      name = L(d[2], d[3]) .. ' #' .. id,
      cash = inject, stock = 0,
      unitCost = d[6], sellPrice = d[7],
      rent = d[8], delivery = d[9], upkeep = d[10],
      taxPct = clamp(round(cRate * 0.25), 3, 12),
      workers = d[11], hasManager = false, conserved = false,
      cond = 9, acqK = 0, acqU = 0,
      lastSales = 0, lastProfit = 0, ownerWorked = true,
    }
    Biz.firms[#Biz.firms + 1] = f
    Biz.selIdx = #Biz.firms
    return true, f
  end)
end

-- Acquire an existing city shop (`k=19, u=1`) or plant (`k=13, u=1`) without creating a duplicate entity!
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
      cash = 0, stock = 0,
      unitCost = d[6], sellPrice = d[7],
      rent = 0, delivery = d[9], upkeep = d[10], taxPct = 5,
      workers = d[11], hasManager = false, conserved = false,
      cond = max(2, condScore), acqK = k, acqU = u,
      lastSales = 0, lastProfit = 0, ownerWorked = false,
    }
    Biz.firms[#Biz.firms + 1] = f
    Biz.selIdx = #Biz.firms
    return true, f
  end)
end

function Biz.transferCash(f, deltaFromHero)
  local p = V.person
  if not f or not p then return false end
  if deltaFromHero > 0 and p.cash < deltaFromHero then return false, L('Не хватает личных денег','Not enough personal cash') end
  if deltaFromHero < 0 and f.cash < (-deltaFromHero) then return false, L('Не хватает денег в кассе фирмы','Not enough firm cash') end
  return App.tx(function()
    p.cash = p.cash - deltaFromHero
    f.cash = f.cash + deltaFromHero
    return true
  end)
end

function Biz.buyBatch(f, qty)
  if not f or f.cond <= 0 or qty <= 0 then return false end
  local cost = qty * f.unitCost
  if f.cash < cost then return false, L('Нужно в кассе фирмы ','Firm cash needed: ') .. V.dollars(cost) end
  return App.tx(function()
    f.cash = f.cash - cost
    f.stock = (f.stock or 0) + qty
    return true
  end)
end

-- 4-Step TZ Weekly Enterprise Calculation (Bottleneck -> Sales -> Unsold Stock -> Expenses & Taxes)
function Biz.stepFirmWeek(f, demandOverride)
  if not f or f.cond <= 0 then return 0 end
  local t = W.Cities()[f.cid]
  if not t or t.ghost or f.conserved then
    f.cond = max(0, f.cond - 1)
    f.lastSales = 0; f.lastProfit = 0
    return 0
  end
  -- Remote country or prison check: requires hired manager!
  local inPrison = V.EduLaw and (V.EduLaw.prisonDays or 0) > 0
  local heroAbroad = W.C(V.hero) ~= t.country
  if (inPrison or heroAbroad) and not f.hasManager then
    -- Without manager, firm stands idle & wears down
    f.lastSales = 0; f.lastProfit = 0
    return 0
  end

  local d = FORMATS[f.fmt] or FORMATS[1]
  -- Auto-restock if manager is running or cashbox has working capital and stock is empty
  if f.stock == 0 and f.cash >= f.unitCost * 20 then
    local autoQ = min(d[5], fl((f.cash * 0.6) / f.unitCost))
    if autoQ > 0 then f.cash = f.cash - autoQ * f.unitCost; f.stock = f.stock + autoQ end
  end

  -- Step 1 & 2: Bottleneck of stock/raw, equipment condition, labor, and city power
  local equipCap = fl(d[5] * (f.cond / 10.0) * 1.2)
  local pwrFactor = (f.fmt >= 4 and (t.power or 70) < 40) and 0.5 or 1.0
  local laborCap = (f.workers > 0 or f.hasManager or W.S(V.hero) == f.cid) and d[5] or fl(d[5] * 0.4)
  local maxOutput = fl(min(f.stock, min(equipCap, laborCap)) * pwrFactor)

  -- Step 3: Local demand capped by price elasticity & town size
  local baseDemand = demandOverride or fl(d[5] * clamp(1.25 - (f.sellPrice - d[7]) * 0.12, 0.2, 1.2))
  local sold = min(maxOutput, max(0, baseDemand))
  local cogs = sold * f.unitCost
  f.stock = f.stock - sold -- Unsold units remain on the shelf!
  local revenue = sold * f.sellPrice

  -- Step 4: Pay labor, rent, delivery, upkeep, turnover tax; compute profit & equity separately!
  local wagePerWorker = max(10, round((Civic.meanWeeklyWage(t) or 24) * 0.75))
  local laborCost = (f.workers or 0) * wagePerWorker + (f.hasManager and round(wagePerWorker * 1.3) or 0)
  local tax = round(revenue * (f.taxPct or 5) / 100.0)
  local delivery = sold > 0 and f.delivery or 0
  local expenses = laborCost + f.rent + delivery + f.upkeep + tax

  f.cash = f.cash + revenue - expenses
  f.lastSales = revenue
  f.lastProfit = revenue - cogs - expenses
  if f.cash < -100 then
    -- Bankruptcy closes firm without ending hero's life ("Первое банкротство не завершает жизнь персонажа")
    f.conserved = true
  end
  return f.lastProfit
end

function Biz.equity(f)
  return (f.cash or 0) + (f.stock or 0) * (f.unitCost or 0)
end

-- Non-double-counting hooks into `02_civic.lua`!
function Biz.getOwnedOverride(cid, k, u)
  for _, f in ipairs(Biz.firms) do
    if f.cid == cid and f.acqK == k and f.acqU == u then
      return { annualSales = (f.lastSales or 0) * 52, condition = f.cond }
    end
  end
  return nil
end

function Biz.getNewFirmsCityDelta(cid, countryRate)
  local extraSales, extraTax = 0, 0
  for _, f in ipairs(Biz.firms) do
    if f.cid == cid and f.acqK == 0 and not f.conserved and f.cond > 0 then
      local ann = (f.lastSales or 0) * 52
      extraSales = extraSales + ann
      extraTax = extraTax + fl(ann * (countryRate or 5) / 100)
    end
  end
  return extraSales, extraTax
end

-- UI Screen: Business Overview, Opening/Acquiring, and Firm Cashbox/Stock Controls
local function drawBizScreen()
  local p = V.person; local cid = W.S(V.hero); local t = W.city(V.hero)
  V.header(L('Своё дело · От ларька до завода', 'Business · Stall to Plant'))
  V.tabs({L('Мои фирмы','My firms'), L('Открыть / Купить','Open / Buy')})

  if V.filter == 1 then
    if #Biz.firms == 0 then
      V.text(16, 230, L('У вас пока нет собственного дела. Перейдите во вкладку «Открыть / Купить».',
                       'You do not own a business yet. Switch to "Open / Buy".'), 448, 19)
    else
      Biz.selIdx = clamp(Biz.selIdx, 1, #Biz.firms)
      local f = Biz.firms[Biz.selIdx]
      local ft = W.Cities()[f.cid]
      V.card(8, 206, 464, 152)
      V.bold(16, 214, f.name .. ' · ' .. (ft and W.title(ft) or '?') .. ' (' .. f.cond .. '/10)', 444, 19)
      V.text(16, 244, L('Касса фирмы: ','Firm cash: ') .. V.dollars(f.cash) .. L(' · Товар: ',' · Stock: ') .. f.stock .. L(' ед. ($',' u ($') .. (f.stock * f.unitCost) .. ')', 444, 18)
      V.text(16, 272, L('Цена: $','Price: $') .. f.sellPrice .. L(' · Прибыль нед.: ',' · Wk profit: ') .. V.dollars(f.lastProfit), 444, 18)
      V.text(16, 300, L('Управляющий: ','Manager: ') .. (f.hasManager and L('да','yes') or L('нет','no')) .. L(' · Стоимость: ',' · Equity: ') .. V.dollars(Biz.equity(f)), 444, 18)
      if #Biz.firms > 1 then
        V.btn(350, 318, 110, 34, L('След. >','Next >'), function() Biz.selIdx = (Biz.selIdx % #Biz.firms) + 1 end)
      end
      V.btn(8, 370, 228, 56, L('Внести $50 в кассу','Deposit $50'), function() local ok, m = Biz.transferCash(f, 50); V.err = not ok and m or nil end)
      V.btn(244, 370, 228, 56, L('Изъять $50 себе','Withdraw $50'), function() local ok, m = Biz.transferCash(f, -50); V.err = not ok and m or nil end)
      V.btn(8, 434, 228, 56, L('Закупить 25 ед.','Buy 25 stock'), function() local ok, m = Biz.buyBatch(f, 25); V.err = not ok and m or nil end)
      V.btn(244, 434, 228, 56, f.hasManager and L('Уволить управл.','Fire manager') or L('Нанять управл.','Hire manager'), function()
        App.tx(function() f.hasManager = not f.hasManager end)
      end)
      V.btn(8, 498, 228, 56, L('Цена: -1 / +1 $','Price +$1'), function()
        App.tx(function() f.sellPrice = f.sellPrice >= f.unitCost * 3 and (f.unitCost + 1) or (f.sellPrice + 1) end)
      end)
      V.btn(244, 498, 228, 56, f.conserved and L('Расконсервировать','Reopen firm') or L('Консервация','Conserve'), function()
        App.tx(function() f.conserved = not f.conserved end)
      end)
    end
  else
    if not cid or not t or t.ghost then
      V.info(2, L('Открыть или купить предприятие можно только в поселении.','Must be in a settlement to open or acquire a business.'))
    else
      for i = 1, 4 do
        local d = FORMATS[i]
        local y = 208 + (i - 1) * 68
        V.btn(8, y, 464, 60, L('Открыть: ','Open: ') .. L(d[2], d[3]) .. ' (' .. V.dollars(d[4]) .. ')', function()
          local ok, m = Biz.openNew(cid, i, 0)
          if ok then V.filter = 1; V.err = nil else V.err = m end
        end)
      end
      if t.business and t.business[19] and t.business[19].count > 0 then
        V.btn(8, 484, 464, 58, L('Купить действующий магазин города','Acquire existing town shop'), function()
          local ok, m = Biz.acquireExisting(cid, 19, 1)
          if ok then V.filter = 1; V.err = nil else V.err = m end
        end)
      end
      if t.business and t.business[13] and t.business[13].count > 0 then
        V.btn(8, 550, 464, 58, L('Выкупить городской завод №1','Acquire town plant #1'), function()
          local ok, m = Biz.acquireExisting(cid, 13, 1)
          if ok then V.filter = 1; V.err = nil else V.err = m end
        end)
      end
    end
  end
  V.bottom(V.go(cid and 'place' or 'deals'))
end

function Biz.pack()
  local out = {}
  for _, f in ipairs(Biz.firms) do
    out[#out + 1] = table.concat({
      f.id, f.cid, f.fmt, esc(f.name), f.cash, f.stock, f.unitCost, f.sellPrice,
      f.rent, f.delivery, f.upkeep, f.taxPct, f.workers, f.hasManager and 1 or 0,
      f.conserved and 1 or 0, f.cond, f.acqK, f.acqU, f.lastSales, f.lastProfit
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
      }
    end
  end
end

V.Biz = Biz
App.reg('business', {
  hasFirmIn = Biz.hasFirmIn,
  stepFirmWeek = Biz.stepFirmWeek,
  getOwnedOverride = Biz.getOwnedOverride,
  getNewFirmsCityDelta = Biz.getNewFirmsCityDelta,
  week_end = function()
    for _, f in ipairs(Biz.firms) do Biz.stepFirmWeek(f) end
  end,
  pack = Biz.pack,
  unpack = Biz.unpack,
  place_actions = function(t, acts)
    acts[#acts + 1] = { L('Предпринимательство и заводы', 'Business & enterprises'), function() V.filter = #Biz.firms > 0 and 1 or 2; V.err = nil; V.screen = 'business' end }
  end,
  deal_cards = function(cards)
    if #Biz.firms > 0 then
      local f = Biz.firms[1]
      cards[#cards + 1] = {
        f.name .. ': ' .. L('касса ','cash ') .. V.dollars(f.cash) .. L(' · скл. ',' · stk ') .. f.stock,
        function() V.filter = 1; V.screen = 'business' end
      }
    end
  end,
  screens = { business = drawBizScreen },
})
