-- 05_items_housing.lua: Dual-limit bag (kg/L), era-gated items, profiled shops, SD-paged town stocks & exact monthly rent
local V = App.V
local fl, min, max, round, clamp = App.math.fl, App.math.min, App.math.max, App.math.round, App.math.clamp
local L, esc, unesc = V.L, V.esc, V.unesc
local W, Civic, Know, Hero, Store = V.World, V.Civic, V.Know, V.Hero, V.Store

-- Item catalog: { id, ru, en, kg, L, price, minYear, shopProf, bagTier }
local ITEMS = {
  {1,  'Провизия (1 дн.)',   'Rations (1 day)',    0.5, 0.7,  2, 1850, 1},
  {2,  'Лекарство',          'Medicine',           0.1, 0.2,  5, 1850, 7},
  {3,  'Рабочая спецовка',   'Work clothes',       1.2, 2.5, 11, 1850, 3},
  {4,  'Деловой костюм',     'Formal suit',        1.4, 3.0, 28, 1850, 3},
  {5,  'Набор инструмента',  'Tool kit',           2.5, 3.0, 18, 1850, 4},
  {6,  'Учебник механики',   'Mechanics manual',   0.8, 1.0,  9, 1850, 5},
  {7,  'Палатка и спальник', 'Tent & bedroll',     2.8, 6.0, 24, 1850, 8},
  {8,  'Складная лодка',     'Folding boat',       6.5,12.0, 55, 1925, 8},
  {9,  'Запчасти к мотору',  'Engine parts',       3.2, 4.0, 22, 1910, 9},
  {10, 'Мобильный телефон',  'Mobile phone',       0.2, 0.3, 65, 2000, 6},
  {11, 'Наплечная сумка +8л','Shoulder bag +8L',   0.4, 0.0,  8, 1850, 3, 1},
  {12, 'Городской ранец +18л','City pack +18L',    0.8, 0.0, 16, 1910, 3, 2},
  {13, 'Походный рюкзак +40л','Hiking pack +40L',  1.6, 0.0, 34, 1920, 8, 3},
  {14, 'Экспедиционный +65л','Expedition +65L',    2.6, 0.0, 62, 1955, 8, 4},
}

local Items = {
  bag = {},        -- itemId -> qty carried on person
  lease = nil,     -- { cid, kind='room'|'dorm'|'apt', monthly, startDay, unpaidExact=0.0, deposit=0, prepaid=0 }
  ownedHome = {},  -- cid -> { cond=8, upkeep=12, tenant=false, rentIncome=0 }
  warnExitDest = nil,
}

function Items.catalog() return ITEMS end
function Items.def(id) return ITEMS[id] end

function Items.bagWeight()
  local w = 0
  for id, qty in pairs(Items.bag) do
    local d = ITEMS[id]
    if d and not d[9] and id ~= 1 and id ~= 2 and id ~= 7 then w = w + d[4] * qty end
  end
  return w
end

function Items.bagVolume()
  local v = 0
  for id, qty in pairs(Items.bag) do
    local d = ITEMS[id]
    if d and not d[9] and id ~= 1 and id ~= 2 and id ~= 7 then v = v + d[5] * qty end
  end
  return v
end

function Items.hasItem(id)
  local p = V.person
  if id == 1 then return (p and p.rations or 0) > 0 end
  if id == 2 then return (p and p.meds or 0) > 0 end
  if id == 7 then return p and p.tent == true end
  return (Items.bag[id] or 0) > 0
end

-- SD-Paged Active Town State (`stocks` per item + local `locker` of stored items!)
function Items.initTownState(cid)
  local t = W.Cities()[cid]
  local st = { cid = cid, dirty = false, stock = {}, locker = {}, cash = t and (80 + t.class * 90) or 100 }
  for _, d in ipairs(ITEMS) do
    if V.year >= d[7] then
      local avail = (t and t.ghost) and 0 or (t and t.class == 1 and d[8] > 4 and d[8] ~= 7) and 0 or (3 + (cid + d[1]) % 6)
      st.stock[d[1]] = avail
    end
  end
  return st
end

function Items.packTownState(st)
  local s1, s2 = {}, {}
  for k, v in pairs(st.stock or {}) do s1[#s1 + 1] = k .. ':' .. v end
  for k, v in pairs(st.locker or {}) do if v > 0 then s2[#s2 + 1] = k .. ':' .. v end end
  return (st.cash or 100) .. '|' .. table.concat(s1, ',') .. '|' .. table.concat(s2, ',')
end

function Items.unpackTownState(cid, raw)
  local st = Items.initTownState(cid)
  local cs, p1, p2 = (raw or ''):match('^(%d+)|([^|]*)|(.*)$')
  if not cs then return st end
  st.cash = tonumber(cs) or 100; st.stock = {}; st.locker = {}
  for tok in p1:gmatch('[^,]+') do local k, v = tok:match('^(%d+):(%d+)$'); if k then st.stock[tonumber(k)] = tonumber(v) end end
  for tok in p2:gmatch('[^,]+') do local k, v = tok:match('^(%d+):(%d+)$'); if k then st.locker[tonumber(k)] = tonumber(v) end end
  return st
end

function Items.localPrice(t, itemDef)
  local mult = 1.0
  -- Local production discount per TZ
  if t and t.now > 0 then
    for _, g in ipairs(t.items) do
      if (g == 9 and itemDef[8] == 3) or (g == 10 and itemDef[1] == 2) or (g == 26 and itemDef[1] == 5) then
        mult = 0.8
      end
    end
  end
  return max(1, round(itemDef[6] * mult))
end

function Items.buy(cid, itemId, toLocker)
  local p = V.person; local d = ITEMS[itemId]
  local t = W.Cities()[cid]
  if not p or not d or not t or t.ghost or V.year < d[7] then return false, L('Недоступно','Unavailable') end
  local st = Store.swapActiveTown(cid)
  if (st.stock[itemId] or 0) <= 0 then return false, L('Товар закончился','Out of stock') end
  local price = Items.localPrice(t, d)
  if p.cash < price then return false, L('Не хватает денег','Not enough money') end
  if not toLocker and not d[9] then
    if Hero.curWeight(p) + d[4] > Hero.maxWeight(p) then return false, L('Перегруз по весу (нужна доставка/склад)','Too heavy (send to storage)') end
    if Hero.curVolume(p) + d[5] > Hero.maxVolume(p) then return false, L('Не хватает места в сумке','Not enough bag volume') end
  end
  return App.tx(function()
    p.cash = p.cash - price
    st.stock[itemId] = st.stock[itemId] - 1
    st.cash = st.cash + price
    st.dirty = true
    if toLocker then
      st.locker[itemId] = (st.locker[itemId] or 0) + 1
    elseif d[9] then
      p.bagType = max(p.bagType or 0, d[9])
    elseif itemId == 1 then p.rations = (p.rations or 0) + 1
    elseif itemId == 2 then p.meds = (p.meds or 0) + 1
    elseif itemId == 7 then p.tent = true
    else Items.bag[itemId] = (Items.bag[itemId] or 0) + 1 end
    Know.record(cid, 'item_' .. itemId, '$' .. price, L('магазин','shop'), true)
    return true
  end)
end

function Items.sell(cid, itemId)
  local p = V.person; local d = ITEMS[itemId]; local t = W.Cities()[cid]
  if not p or not d or not t or t.ghost or not Items.hasItem(itemId) then return false end
  local st = Store.swapActiveTown(cid)
  local payout = max(1, fl(Items.localPrice(t, d) * 0.55))
  if (st.cash or 0) < payout then return false, L('В кассе лавки нет денег','Shop out of cash') end
  return App.tx(function()
    if itemId == 1 then p.rations = p.rations - 1
    elseif itemId == 2 then p.meds = p.meds - 1
    elseif itemId == 7 then p.tent = false
    else
      Items.bag[itemId] = Items.bag[itemId] - 1
      if Items.bag[itemId] <= 0 then Items.bag[itemId] = nil end
    end
    p.cash = p.cash + payout
    st.cash = st.cash - payout
    st.stock[itemId] = (st.stock[itemId] or 0) + 1
    st.dirty = true
    return true
  end)
end

-- ============================================================================
-- WEEKLY ROOM RENTAL & AUTOMATIC SETTLEMENT-EXIT TERMINATION (Unified $/week!)
-- ============================================================================
function Items.weeklyRoomRent(t)
  local mo = Civic.monthlyRoomRent(t)
  if not mo then return nil end
  return max(4, round(mo * 7 / 30))
end

function Items.startLease(cid, kind)
  local p = V.person; local t = W.Cities()[cid]
  if not p or not t or t.ghost then return false end
  local baseWk = Items.weeklyRoomRent(t)
  if not baseWk then return false end
  local weekly = kind == 'dorm' and max(3, round(baseWk * 0.65))
    or kind == 'apt' and round(baseWk * 1.65) or baseWk
  local dep = kind == 'dorm' and 0 or weekly
  if p.cash < dep then return false, L('Нужен залог за 1 нед.: ','1-week deposit needed: ') .. V.dollars(dep) end
  return App.tx(function()
    if Items.lease and Items.lease.cid ~= cid then Items.terminateLease() end
    p.cash = p.cash - dep
    Items.lease = {
      cid = cid, kind = kind or 'room', weekly = weekly, monthly = weekly * 4,
      startDay = V.elapsed or 0, unpaidExact = 0.0, deposit = dep, nightsLived = 0
    }
    p.housing = 'rent'; p.homeCid = cid
    Know.record(cid, 'rent', '$' .. weekly .. L('/нед','/wk'), L('договор аренды','lease'), true)
    return true
  end)
end

-- Accrue one night of weekly rent (`weekly / 7.0`), settling cleanly every 7 nights!
function Items.accrueRentNight()
  local ls = Items.lease
  if not ls then return 0 end
  local wk = ls.weekly or max(4, round((ls.monthly or 28) / 4))
  ls.weekly = wk
  ls.unpaidExact = (ls.unpaidExact or 0.0) + (wk / 7.0)
  ls.nightsLived = (ls.nightsLived or 0) + 1
  if ls.nightsLived % 7 == 0 then
    return Items.settleAccruedRent()
  end
  return 0
end

function Items.settleAccruedRent()
  local ls = Items.lease; local p = V.person
  if not ls or not p then return 0 end
  local due = round(ls.unpaidExact - 1e-9)
  if due <= 0 then return 0 end
  ls.unpaidExact = max(0.0, ls.unpaidExact - due)
  local paid = min(p.cash, due)
  p.cash = p.cash - paid
  local rem = due - paid
  if rem > 0 then
    -- Deduct from deposit first, remainder becomes housing debt
    local fromDep = min(ls.deposit or 0, rem)
    ls.deposit = (ls.deposit or 0) - fromDep
    rem = rem - fromDep
    if rem > 0 then p.rentDebt = (p.rentDebt or 0) + rem end
  end
  return due
end

-- TZ Rule: "Аренда прекращается в момент фактического выхода за границу поселения"
function Items.terminateLease()
  local ls = Items.lease; local p = V.person
  if not ls or not p then return 0 end
  local finalBill = round(ls.unpaidExact or 0)
  local net = (ls.deposit or 0) - finalBill
  if net >= 0 then
    p.cash = p.cash + net
  else
    local owe = -net
    local pay = min(p.cash, owe)
    p.cash = p.cash - pay
    if owe > pay then p.rentDebt = (p.rentDebt or 0) + (owe - pay) end
  end
  Items.lease = nil
  if p.housing == 'rent' then
    p.housing = (Items.ownedHome[W.S(V.hero) or 0] and 'own') or 'none'
    p.homeCid = 0
  end
  V.dirty = true
  return finalBill
end

function Items.onHexEnter(newHex)
  local newCid = W.S(newHex)
  if Items.lease and newCid ~= Items.lease.cid then
    -- Exited rented town border! Terminate lease exactly once.
    local bill = Items.terminateLease()
    if Store then
      Store.pushPagedEntry(V.logbook, 'logPages', 'lg',
        V.stamp(0) .. ' · ' .. L('Выезд из города: аренда закрыта, расчёт $', 'Town exit: lease closed, settled $') .. bill)
    end
  end
  -- Check if hero returned to relatives' or owned home
  local p = V.person
  if p and newCid then
    if Items.ownedHome[newCid] then p.housing = 'own'; p.homeCid = newCid
    elseif newCid == p.home and not Items.lease then p.housing = 'relatives'; p.homeCid = newCid end
  end
end

function Items.buyHome(cid)
  local p = V.person; local t = W.Cities()[cid]
  if not p or not t or t.ghost or Items.ownedHome[cid] then return false end
  local rent = Civic.monthlyRoomRent(t) or 40
  local price = rent * 36
  if p.cash < price then return false, L('Цена дома ','House price ') .. V.dollars(price) end
  return App.tx(function()
    if Items.lease and Items.lease.cid == cid then Items.terminateLease() end
    p.cash = p.cash - price
    Items.ownedHome[cid] = { cond = 8, upkeep = max(4, round(rent * 0.18)), tenant = false, rentRate = rent }
    p.housing = 'own'; p.homeCid = cid
    return true
  end)
end

-- UI Screens: Shop, Housing & Locker
local function drawShopScreen()
  local cid = W.S(V.hero); local t = W.city(V.hero); local p = V.person
  if not cid or not t then V.screen = 'place'; return end
  local st = Store.swapActiveTown(cid)
  V.header(L('Лавки и вещи · ', 'Shops · ') .. W.title(t) .. ' (' .. V.dollars(p.cash) .. ')')
  V.text(14, 64, L('Багаж: ','Bag: ') .. Hero.curWeight(p) .. '/' .. Hero.maxWeight(p) .. L(' кг · ',' kg · ') .. Hero.curVolume(p) .. '/' .. Hero.maxVolume(p) .. L(' л   |   Касса лавки: $',' L   |   Shop $') .. (st.cash or 0), 452, 17)
  local avail = {}
  for _, d in ipairs(ITEMS) do
    if V.year >= d[7] and ((st.stock[d[1]] or 0) > 0 or Items.hasItem(d[1])) then avail[#avail + 1] = d end
  end
  local pages = max(1, math.ceil(#avail / 6))
  V.page = clamp(V.page, 1, pages)
  for k = 1, 6 do
    local d = avail[(V.page - 1) * 6 + k]
    if d then
      local y = 92 + (k - 1) * 76
      local pr = Items.localPrice(t, d)
      local qty = st.stock[d[1]] or 0
      V.card(8, y, 464, 70)
      V.bold(16, y + 6, L(d[2], d[3]), 250, 19)
      V.text(16, y + 36, d[4] .. L('кг · ','kg · ') .. d[5] .. L('л · остаток ','L · left ') .. qty, 250, 17)
      if qty > 0 then
        V.btn(272, y + 10, 96, 50, L('Куп $','Buy $') .. pr, function()
          local ok, msg = Items.buy(cid, d[1], false)
          if not ok then V.err = msg else V.err = nil end
        end)
      end
      if Items.hasItem(d[1]) then
        V.btn(372, y + 10, 92, 50, L('Прод','Sell'), function() Items.sell(cid, d[1]) end)
      elseif qty > 0 then
        V.btn(372, y + 10, 92, 50, L('Склад','Store'), function() Items.buy(cid, d[1], true) end)
      end
    end
  end
  if V.page > 1 then V.btn(8, 556, 110, 52, '<', function() V.page = V.page - 1 end) end
  V.text(124, 570, V.page .. ' / ' .. pages, 232, 20, true)
  if V.page < pages then V.btn(362, 556, 110, 52, '>', function() V.page = V.page + 1 end) end
  V.bottom(V.go('place'))
end

local function drawHousingScreen()
  local cid = W.S(V.hero); local t = W.city(V.hero); local p = V.person
  if not cid or not t then V.screen = 'place'; return end
  local wkRent = Items.weeklyRoomRent(t) or 8
  local st = Store.swapActiveTown(cid)
  V.header(L('Жильё и хранение · ', 'Housing · ') .. W.title(t))
  local ls = Items.lease
  local own = Items.ownedHome[cid]
  if own then
    V.info(0, L('Собственный дом (износ ','Owned house (cond ') .. own.cond .. '/10)')
    V.info(1, L('Содержание: $','Upkeep: $') .. max(1, round(own.upkeep / 4)) .. L('/нед · Сдача: ','/wk · Tenant: ') .. (own.tenant and ('$' .. wkRent .. L('/нед','/wk')) or L('нет','no')))
    V.btn(8, 160, 464, 58, own.tenant and L('Расторгнуть сдачу (жить самому)','Move back in') or L('Сдать жильцам ($' .. wkRent .. '/нед)','Rent out ($' .. wkRent .. '/wk)'), function()
      App.tx(function() own.tenant = not own.tenant; p.housing = own.tenant and 'none' or 'own' end)
    end)
  elseif ls and ls.cid == cid then
    local wk = ls.weekly or wkRent
    V.info(0, L('Аренда: $','Lease: $') .. wk .. L('/нед · Накоплено за дни: $','/wk · Accrued: $') .. round(ls.unpaidExact))
    V.info(1, L('Залог: $','Deposit: $') .. ls.deposit .. L(' · Выезд из города закроет договор!',' · Leaving town ends lease!'))
    V.btn(8, 160, 228, 58, L('Оплатить сейчас','Pay accrued'), function() App.tx(Items.settleAccruedRent) end)
    V.btn(244, 160, 228, 58, L('Съехать','End lease'), function() App.tx(Items.terminateLease) end)
  else
    V.info(0, p.housing == 'relatives' and L('Сейчас: койка у родственников (бесплатно)','Current: staying with relatives (free)') or L('Сейчас: своего жилья здесь нет','Current: no housing here'))
    local dormWk = max(3, round(wkRent * 0.65))
    local aptWk = round(wkRent * 1.65)
    V.btn(8, 122, 464, 54, L('Койка в общежитии · $','Dorm bed · $') .. dormWk .. L('/нед (без залога)','/wk (no deposit)'), function()
      local ok, m = Items.startLease(cid, 'dorm'); if not ok then V.err = m else V.err = nil end
    end)
    V.btn(8, 182, 464, 54, L('Снять комнату · $','Rent room · $') .. wkRent .. L('/нед + залог $','/wk + dep $') .. wkRent, function()
      local ok, m = Items.startLease(cid, 'room'); if not ok then V.err = m else V.err = nil end
    end)
    V.btn(8, 242, 464, 54, L('Снять квартиру · $','Rent apartment · $') .. aptWk .. L('/нед + залог $','/wk + dep $') .. aptWk, function()
      local ok, m = Items.startLease(cid, 'apt'); if not ok then V.err = m else V.err = nil end
    end)
    V.btn(8, 302, 464, 52, L('Купить дом навсегда · ','Buy house · ') .. V.dollars(wkRent * 144), function()
      local ok, m = Items.buyHome(cid); if not ok then V.err = m else V.err = nil end
    end)
  end
  -- Local storage locker
  V.line(14, 364, 466, 364)
  V.bold(16, 372, L('Вещи на хранении в этом городе:', 'Stored items in this town:'), 448, 19)
  local r = 0
  for id, qty in pairs(st.locker or {}) do
    if qty > 0 and r < 3 then
      r = r + 1; local d = ITEMS[id]
      local y = 402 + (r - 1) * 56
      V.btn(8, y, 464, 50, L(d[2], d[3]) .. ' x' .. qty .. L('  [Забрать в сумку]','  [Take]'), function()
        if Hero.curWeight(p) + d[4] <= Hero.maxWeight(p) and Hero.curVolume(p) + d[5] <= Hero.maxVolume(p) then
          App.tx(function()
            st.locker[id] = qty - 1; st.dirty = true
            if id == 1 then p.rations = (p.rations or 0) + 1
            elseif id == 2 then p.meds = (p.meds or 0) + 1
            elseif id == 7 then p.tent = true
            else Items.bag[id] = (Items.bag[id] or 0) + 1 end
          end)
        else V.err = L('Не помещается в багаж','Bag full') end
      end)
    end
  end
  if r == 0 then V.text(18, 412, L('На местном складе пусто.', 'Nothing stored in this town.'), 444, 18) end
  V.bottom(V.go('place'))
end

function Items.pack()
  local b = {}
  for k, v in pairs(Items.bag) do if v > 0 then b[#b + 1] = k .. ':' .. v end end
  local ls = Items.lease
  local lstr = ls and table.concat({ls.cid, ls.kind, ls.weekly or 8, ls.startDay, string.format('%.4f', ls.unpaidExact or 0), ls.deposit or 0}, ':') or ''
  local oh = {}
  for cid, h in pairs(Items.ownedHome) do
    oh[#oh + 1] = table.concat({cid, h.cond, h.upkeep, h.tenant and 1 or 0, h.rentRate}, ':')
  end
  return table.concat(b, ',') .. '|' .. lstr .. '|' .. table.concat(oh, ',')
end

function Items.unpack(raw)
  Items.bag, Items.lease, Items.ownedHome = {}, nil, {}
  if not raw or raw == '' then return end
  local bpart, lpart, opart = raw:match('^([^|]*)|([^|]*)|(.*)$')
  for tok in (bpart or ''):gmatch('[^,]+') do local k, v = tok:match('^(%d+):(%d+)$'); if k then Items.bag[tonumber(k)] = tonumber(v) end end
  if lpart and lpart ~= '' then
    local cid, knd, wk, sd, unp, dep = lpart:match('^(%d+):([^:]+):(%d+):(%d+):([%d%.]+):(%d+)$')
    if cid then
      local wkn = tonumber(wk)
      Items.lease = { cid = tonumber(cid), kind = knd, weekly = wkn, monthly = wkn * 4, startDay = tonumber(sd), unpaidExact = tonumber(unp), deposit = tonumber(dep) }
    end
  end
  for tok in (opart or ''):gmatch('[^,]+') do
    local cid, cnd, upk, ten, rr = tok:match('^(%d+):(%d+):(%d+):(%d+):(%d+)$')
    if cid then Items.ownedHome[tonumber(cid)] = { cond = tonumber(cnd), upkeep = tonumber(upk), tenant = ten == '1', rentRate = tonumber(rr) } end
  end
end

V.Items = Items
App.reg('items_housing', {
  bagWeight = Items.bagWeight,
  bagVolume = Items.bagVolume,
  weeklyRoomRent = Items.weeklyRoomRent,
  initTownState = Items.initTownState,
  packTownState = Items.packTownState,
  unpackTownState = Items.unpackTownState,
  accrueRentNight = Items.accrueRentNight,
  settleAccruedRent = Items.settleAccruedRent,
  terminateLease = Items.terminateLease,
  onHexEnter = Items.onHexEnter,
  pack = Items.pack,
  unpack = Items.unpack,
  place_actions = function(t, acts)
    acts[#acts + 1] = { L('Магазины и вещи', 'Shops & gear'), function() V.page = 1; V.err = nil; V.screen = 'shop' end }
    acts[#acts + 1] = { L('Жильё, аренда и склад', 'Housing, rent & storage'), function() V.err = nil; V.screen = 'housing' end }
  end,
  deal_cards = function(cards)
    if Items.lease then
      local t = W.Cities()[Items.lease.cid]
      cards[#cards + 1] = {
        L('Аренда (', 'Lease (') .. (t and W.title(t) or '?') .. '): $' .. (Items.lease.weekly or 8) .. L('/нед · начислено $', '/wk · due $') .. round(Items.lease.unpaidExact),
        V.go('housing')
      }
    end
  end,
  screens = { shop = drawShopScreen, housing = drawHousingScreen },
})
