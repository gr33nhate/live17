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
  {15, 'Трость',             'Walking cane',       0.7, 1.0,  6, 1850, 7},
  {16, 'Слуховой аппарат',   'Hearing aid',        0.4, 0.4, 48, 1930, 7},
  {17, 'Тёплое пальто',      'Warm coat',          1.8, 3.5, 22, 1850, 3},
}

-- The smallest place that sells a thing: 1 a village, 2 a town, 3 a city. A village without a shop sells only food
local LEAST = { 1, 2, 1, 2, 1, 2, 2, 3, 2, 3, 1, 2, 2, 3, 1, 3, 1 }
local function sold(t, id)
  if not t or id > #LEAST then return true end -- the newer goods are ruled by Goods.stock
  if t.class == 1 and not V.Civic.has(t, 19) then return id == 1 end
  return (t.class or 1) >= (LEAST[id] or 1)
end

-- What a thing is for: shown in the shop and the bag, and used by the rules named here
local NOTES = {
  [1]  = {'Ужин в дороге или без денег', 'A supper on the road or when broke'},
  [2]  = {'Снимает одну ступень болезни', 'Cures one stage of illness'},
  [3]  = {'Смена на ногах: -4 усталости', 'Physical shift: -4 fatigue'},
  [4]  = {'Приём на службу в контору: +6 баллов', 'Office job interview: +6 points'},
  [5]  = {'Ремесло растёт быстрее на +1 за смену', 'Trade skill: +1 more per shift'},
  [6]  = {'Механика растёт на +1 за смену', 'Mechanics skill: +1 more per shift'},
  [7]  = {'Ночлег в пути, в дождь и холод', 'Shelter for the night on the road'},
  [8]  = {'Открывает водные маршруты', 'Opens routes across water'},
  [9]  = {'Ремонт своей машины в дороге', 'Repairs your own vehicle'},
  [10] = {'Звонок в больницу издалека', 'Call a hospital from afar'},
  [15] = {'Хромота: шаг легче', 'Limp: walking costs less'},
  [16] = {'Глухота: разговоры без штрафа', 'Deafness: normal conversations'},
  [17] = {'Зимой реже простужаетесь', 'Fewer winter colds'},
}

local Items = {
  bag = {},        -- itemId -> qty carried on person
  lease = nil,     -- { cid, kind='room'|'dorm'|'apt', monthly, startDay, unpaidExact=0.0, deposit=0, prepaid=0 }
  ownedHome = {},  -- cid -> { cond=8, upkeep=12, tenant=false, rentIncome=0 }
  warnExitDest = nil,
}
Items.sold = sold

-- What is worn lies on the hero and not in the bag: one thing for every place on the body
Items.SLOT = { [3] = 'suit', [4] = 'suit', [17] = 'coat', [15] = 'cane', [16] = 'ear' }
Items.on, Items.off = {}, {} -- place -> item; items the player has taken off on purpose
function Items.tidy()
  local S = Items.SLOT
  for k, id in pairs(Items.on) do if (Items.bag[id] or 0) <= 0 then Items.on[k] = nil end end
  for id in pairs(Items.off) do if (Items.bag[id] or 0) <= 0 then Items.off[id] = nil end end
  local free
  for id, q in pairs(Items.bag) do if q > 0 and S[id] and not Items.on[S[id]] and not Items.off[id] then free = free or {}; free[#free + 1] = id end end
  if free then table.sort(free); for _, id in ipairs(free) do if not Items.on[S[id]] then Items.on[S[id]] = id end end end
end
function Items.worn(id) local s = Items.SLOT[id]; return s ~= nil and Items.on[s] == id and (Items.bag[id] or 0) > 0 end
function Items.canWear(id) Items.tidy(); local s = Items.SLOT[id]; return s ~= nil and not Items.on[s] and (Items.bag[id] or 0) == 0 end
local function carried(id, q) return q - (Items.worn(id) and 1 or 0) end
-- put on (the old thing goes into the bag) or take off
function Items.dress(id)
  local s, p = Items.SLOT[id], V.person
  if not s or (Items.bag[id] or 0) <= 0 then return false end
  local was, off = Items.on[s], Items.off[id]
  return App.tx(function()
    if was == id then Items.on[s] = nil; for k in pairs(Items.bag) do if Items.SLOT[k] == s then Items.off[k] = 1 end end
    else Items.on[s] = id; Items.off[id] = nil; if was then Items.off[was] = 1 end end
    if Hero.curWeight(p) > Hero.maxWeight(p) or Hero.curVolume(p) > Hero.maxVolume(p) then
      Items.on[s], Items.off[id] = was, off; if was then Items.off[was] = nil end
      V.err = L('В сумке нет места для снятой вещи.', 'There is no room in the bag for it.'); return false
    end
    return true
  end)
end

function Items.catalog() return ITEMS end
function Items.def(id) return ITEMS[id] end
function Items.note(id) local n = NOTES[id]; return n and L(n[1], n[2]) or '' end

-- Work clothes save strength on physical shifts
function Items.shiftRelief(j) return j and (j.load or 1) >= 2 and Items.hasItem(3) and 4 or 0 end

function Items.bagWeight()
  local w = 0
  Items.tidy()
  for id, qty in pairs(Items.bag) do
    local d = ITEMS[id]
    if d and not d[9] and id ~= 1 and id ~= 2 and id ~= 7 then w = w + d[4] * carried(id, qty) end
  end
  return w
end

function Items.bagVolume()
  local v = 0
  Items.tidy()
  for id, qty in pairs(Items.bag) do
    local d = ITEMS[id]
    if d and not d[9] and id ~= 1 and id ~= 2 and id ~= 7 then v = v + d[5] * carried(id, qty) end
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
  if V.Events and V.Events.priceMult then mult = mult * V.Events.priceMult(t, itemDef[1]) end
  return max(1, round(itemDef[6] * mult))
end

function Items.buy(cid, itemId, toLocker)
  local p = V.person; local d = ITEMS[itemId]
  local t = W.Cities()[cid]
  if not p or not d or not t or t.ghost or V.year < d[7] then return false, L('Недоступно','Unavailable') end
  local st = Store.swapActiveTown(cid)
  if (st.stock[itemId] or 0) <= 0 or not sold(t, itemId) then return false, L('Здесь такого не продают','Not sold here') end
  local price = Items.localPrice(t, d)
  if p.cash < price then return false, L('Не хватает денег','Not enough money') end
  if d[9] and d[9] <= (p.bagType or 0) then return false, L('Ваша сумка не хуже этой.', 'Your bag is already as good.') end
  if itemId == 7 and p.tent and not toLocker then return false, L('Палатка у вас уже есть.', 'You already have a tent.') end
  if not toLocker and not d[9] and not Items.canWear(itemId) then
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
  local owe = p.rentDebt or 0
  if owe > 0 and p.cash >= owe then App.tx(function() p.cash = p.cash - owe; p.rentDebt = 0; V.lastMsg = L('Старый долг за жильё уплачен: ', 'The old housing debt is paid: ') .. V.dollars(owe); V.err = V.lastMsg; return true end) end
  if (p.rentDebt or 0) > 0 then return false, L('Сначала погасите долг за жильё: ','Pay your housing debt first: ') .. V.dollars(p.rentDebt) end
  local baseWk = Items.weeklyRoomRent(t)
  if not baseWk then return false end
  local weekly = kind == 'dorm' and max(3, round(baseWk * 0.65))
    or kind == 'apt' and round(baseWk * 1.65) or baseWk
  local dep = kind == 'dorm' and 0 or weekly
  if p.cash < dep then return false, L('Нужен залог за 1 нед.: ','1-week deposit needed: ') .. V.dollars(dep) end
  return App.tx(function()
    if Items.lease then Items.terminateLease() end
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
  local finalBill = math.ceil((ls.unpaidExact or 0) - 1e-6) -- part of a dollar is a dollar: no free nights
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
  Items.syncHousing()
  V.dirty = true
  return finalBill
end

function Items.onHexEnter(newHex)
  local newCid = W.S(newHex)
  if Items.lease and newCid ~= Items.lease.cid and not (V.Trip and V.Trip.cur) and not (V.Runs and V.Runs.cur) then
    -- Exited rented town border! Terminate lease exactly once.
    local bill = Items.terminateLease()
    if Store then
      Store.pushPagedEntry(V.logbook, 'logPages', 'lg',
        V.stamp(0) .. ' · ' .. L('Выезд из города: аренда закрыта, расчёт $', 'Town exit: lease closed, settled $') .. bill)
    end
  end
  Items.syncHousing()
end

-- Where the hero may sleep depends on the town they are in now, never on yesterday's town
function Items.syncHousing()
  local p = V.person
  if not p then return end
  local cid = W.S(V.hero)
  local own = cid and Items.ownedHome[cid]
  if V.Trip and V.Trip.hotel(cid) then p.housing, p.homeCid = 'hotel', 0
  elseif Items.lease and Items.lease.cid == cid then p.housing, p.homeCid = 'rent', cid
  elseif own and not own.tenant then p.housing, p.homeCid = 'own', cid
  elseif cid and cid == p.home and not p.noKin then p.housing, p.homeCid = 'relatives', cid
  else p.housing, p.homeCid = 'none', 0 end
end

-- One price for the screen, the purchase and the sale
function Items.homePrice(t)
  local wk = Items.weeklyRoomRent(t)
  if not wk then return nil end
  local ec = Civic.econState(t)
  return round(wk * 144 * (ec.id == 'boom' and 1.2 or ec.id == 'decline' and 0.7 or 1))
end

function Items.buyHome(cid)
  local p = V.person; local t = W.Cities()[cid]
  if not p or not t or t.ghost or Items.ownedHome[cid] then return false end
  local price = Items.homePrice(t)
  if not price then return false, L('Здесь дома не продают.', 'No houses for sale here.') end
  if p.cash < price then return false, L('Дом стоит ','The house costs ') .. V.dollars(price) end
  return App.tx(function()
    if Items.lease and Items.lease.cid == cid then Items.terminateLease() end
    p.cash = p.cash - price
    local rent = Civic.monthlyRoomRent(t) or 40
    Items.ownedHome[cid] = { cond = 8, upkeep = max(4, round(rent * 0.18)), tenant = false, rentRate = rent }
    Items.syncHousing()
    V.log(L('Дом','Home'), L('Куплен собственный дом в г. ' .. W.title(t) .. ' за ' .. V.dollars(price) .. '.', 'Bought a house in ' .. W.title(t) .. ' for ' .. V.dollars(price) .. '.'))
    return true
  end)
end

function Items.homeValue(cid, h)
  h = h or Items.ownedHome[cid]
  local t = W.Cities()[cid]
  return h and fl((Items.homePrice(t) or 200) * (h.f or 1) * (0.3 + 0.05 * h.cond)) or 0
end
function Items.repairCost(cid, h) h = h or Items.ownedHome[cid]; return max(4, fl((Items.homePrice(W.Cities()[cid]) or 300) * 0.025 * (h and h.f or 1))) end

-- ownedHome[town] is the first home there (one may live in it), flats holds every further one: { cid = town, ... }
Items.flats = {}
function Items.props(cid)
  local out = {}
  if Items.ownedHome[cid] then out[1] = Items.ownedHome[cid] end
  for _, h in ipairs(Items.flats) do if h.cid == cid then out[#out + 1] = h end end
  return out
end
function Items.allProps()
  local out = {}
  for cid, h in pairs(Items.ownedHome) do out[#out + 1] = { cid, h } end
  for _, h in ipairs(Items.flats) do out[#out + 1] = { h.cid, h } end
  return out
end
function Items.addProp(cid, h)
  if Items.ownedHome[cid] then h.cid = cid; Items.flats[#Items.flats + 1] = h else h.cid = nil; Items.ownedHome[cid] = h end
  Items.syncHousing()
  return h
end
function Items.removeProp(cid, h)
  if Items.ownedHome[cid] == h then
    Items.ownedHome[cid] = nil
    for k, f in ipairs(Items.flats) do if f.cid == cid then table.remove(Items.flats, k); f.cid = nil; Items.ownedHome[cid] = f; break end end
  else for k, f in ipairs(Items.flats) do if f == h then table.remove(Items.flats, k); break end end end
  Items.syncHousing()
end
-- Move into this one: it becomes the first home of the town
function Items.moveInto(cid, h)
  local was = Items.ownedHome[cid]
  if was ~= h then
    for k, f in ipairs(Items.flats) do if f == h then table.remove(Items.flats, k); break end end
    h.cid = nil; Items.ownedHome[cid] = h
    if was then was.cid = cid; Items.flats[#Items.flats + 1] = was end
  end
  h.tenant, h.mode = false, nil
  if Items.lease and Items.lease.cid == cid then Items.terminateLease() end
  Items.syncHousing()
end
-- Weekly rent of one property: size, condition, comfort, and whether it goes to a family or bed by bed
function Items.rentIncome(h, t, mode)
  mode = mode or h.mode
  if mode == 'rooms' or mode == 'beds' then return V.Home.roomIncome(h, t) end
  local up = h.up or {}
  local k = (h.f or 1) * (0.5 + 0.06 * h.cond) * (1 + (up.furn and 0.2 or 0) + (up.pipes and 0.12 or 0) + (up.power and 0.08 or 0) + (up.stove and 0.05 or 0))
  return max(1, fl((Items.weeklyRoomRent(t) or 6) * k + 0.5))
end

-- Weekly life of property: tenants pay, walls age, unpaid rent leads to eviction
function Items.week(p, led)
  for _, e in ipairs(Items.allProps()) do
    local cid, h = e[1], e[2]
    local t = W.Cities()[cid]
    p.cash = max(0, p.cash - max(1, round(h.upkeep / 4)))
    if h.tenant and t and not t.ghost and h.cond >= 3 then
      local inc = Items.rentIncome(h, t)
      p.cash = p.cash + inc
      if led then led.earned = led.earned + inc end
    end
    h.wear = (h.wear or 0) + (not h.tenant and 1 or (h.mode == 'beds' or h.mode == 'rooms') and (V.Home.count(h, 'dorm') > 0 and 4 or 3) or 2)
    if h.wear >= 14 then
      h.wear = 0; h.cond = max(1, h.cond - 1)
      if h.cond == 4 then V.log(L('Дом','Home'), L('Жильё просит ремонта: ', 'Needs repair: ') .. (V.Market and V.Market.homeName(h) or L('дом','house')) .. ', ' .. W.title(t) .. '.') end
      if h.cond == 2 and h.tenant then V.log(L('Дом','Home'), L('Жильцы съехали: жить там больше нельзя.', 'The tenants left: the place is no longer fit to live in.')) end
    end
  end
  local ls = Items.lease
  if ls and (p.rentDebt or 0) > 0 then
    if p.cash > 0 then
      local pay = min(p.cash, p.rentDebt); p.cash = p.cash - pay; p.rentDebt = p.rentDebt - pay
    end
    if p.rentDebt >= 2 * (ls.weekly or 8) then
      Items.terminateLease()
      V.log(L('Жильё','Housing'), L('Вас выселили за долги.', 'Evicted for unpaid rent.'))
      if led then led.stopReason = L('Вас выселили: долг за жильё больше двух недель.', 'Evicted: more than two weeks of unpaid rent.') end
    elseif led and p.rentDebt > 0 then
      led.stopReason = L('Хозяин требует долг за жильё: ', 'The landlord demands unpaid rent: ') .. V.dollars(p.rentDebt)
    end
  end
end

-- UI Screens: Shop, Housing & Locker
local function takeFromLocker(st, id)
  local p, d = V.person, ITEMS[id]
  if (id == 7 and p.tent) then V.err = L('Палатка у вас уже есть.', 'You already have a tent.'); return end
  if not Items.canWear(id) and (Hero.curWeight(p) + d[4] > Hero.maxWeight(p) or Hero.curVolume(p) + d[5] > Hero.maxVolume(p)) then
    V.err = L('Не помещается в багаж.', 'Does not fit in your bag.'); return
  end
  App.tx(function()
    st.locker[id] = (st.locker[id] or 1) - 1; st.dirty = true
    if st.locker[id] <= 0 then st.locker[id] = nil end
    if id == 1 then p.rations = (p.rations or 0) + 1
    elseif id == 2 then p.meds = (p.meds or 0) + 1
    elseif id == 7 then p.tent = true
    else Items.bag[id] = (Items.bag[id] or 0) + 1 end
  end)
end

local function drawShopScreen()
  local cid = W.S(V.hero); local t = W.city(V.hero); local p = V.person
  if not cid or not t then V.screen = 'place'; return end
  local st = Store.swapActiveTown(cid)
  V.header(L('Магазины', 'Shops'), L('Багаж ','Bag ') .. Hero.curWeight(p) .. '/' .. Hero.maxWeight(p) .. L(' кг, ',' kg, ') .. Hero.curVolume(p) .. '/' .. Hero.maxVolume(p) .. L(' л  ·  касса лавки $',' L  ·  shop cash $') .. (st.cash or 0))
  local avail = {}
  for _, d in ipairs(ITEMS) do
    if V.year >= d[7] and ((st.stock[d[1]] or 0) > 0 and Items.sold(t, d[1]) or Items.hasItem(d[1])) then avail[#avail + 1] = d end
  end
  if #avail == 0 then V.wrap(L('Полки пусты: товар сюда не довозят.', 'Empty shelves: nothing gets delivered here.'), 120, 444, 26) end
  local a, b = V.pager(630, #avail, 6)
  for k = a, b do
    local d = avail[k]
    local y = 72 + (k - a) * 92
    local pr = Items.localPrice(t, d)
    local qty = st.stock[d[1]] or 0
    local has = Items.hasItem(d[1])
    V.card(8, y, 464, 86)
    V.bold(16, y + 5, L(d[2], d[3]), 300, 19)
    V.text(318, y + 7, d[4] .. L(' кг · ',' kg · ') .. d[5] .. L(' л',' L'), 146, 16, true)
    V.text(16, y + 27, Items.note(d[1]), 440, 16)
    V.text(16, y + 56, qty .. L(' шт.',' left') .. (has and L(' · есть','  · owned') or ''), 124, 16)
    if has and not d[9] then
      V.btn(144, y + 44, 114, 40, L('Продать $','Sell $') .. max(1, fl(pr * 0.55)), function()
        local ok, msg = Items.sell(cid, d[1]); V.err = not ok and (msg or L('Не берут.', 'Not bought here.')) or nil
      end)
    end
    if qty > 0 then
      V.btn(260, y + 44, 98, 40, L('На склад','Store it'), function()
        local ok, msg = Items.buy(cid, d[1], true); V.err = ok and L('Куплено и отправлено на хранение («Жильё»).', 'Bought and put in storage (Housing).') or msg
      end)
      V.btn(360, y + 44, 110, 40, L('Купить $','Buy $') .. pr, function()
        local ok, msg = Items.buy(cid, d[1], false); V.err = not ok and msg or nil
      end)
    end
  end
  V.bottom(V.go('place'))
end

local function drawHousingScreen()
  local cid = W.S(V.hero); local t = W.city(V.hero); local p = V.person
  if not cid or not t then V.screen = 'place'; return end
  Items.syncHousing()
  local wkRent = Items.weeklyRoomRent(t) or 8
  local st = Store.swapActiveTown(cid)
  local _, shName, shGain = V.Week.shelterInfo(p)
  V.header(L('Жильё', 'Housing'), L('Сейчас: ','Now: ') .. shName .. '  ·  +' .. shGain .. L(' за ночь',' a night'))
  local props = Items.props(cid)
  V.tabs({ L('Где живу','Where I live'), L('Моё жильё','My property') .. (#props > 0 and ' · ' .. #props or ''), L('Хранение','Storage') })
  local ls = Items.lease
  local own = Items.ownedHome[cid]
  local y = 208
  if V.filter == 1 then
    if (p.rentDebt or 0) > 0 then
      V.btn(8, y, 464, 54, L('Погасить долг за жильё: $','Pay housing debt: $') .. p.rentDebt, function()
        if p.cash <= 0 then V.err = L('Денег нет.', 'No money.'); return end
        App.tx(function() local x = min(p.cash, p.rentDebt); p.cash = p.cash - x; p.rentDebt = p.rentDebt - x end)
      end)
      y = y + 62
    end
    if ls and ls.cid == cid then
      local wk = ls.weekly or wkRent
      V.card(8, y, 464, 62)
      V.bold(16, y + 6, (ls.kind == 'dorm' and L('Койка в общежитии','Dorm bed') or ls.kind == 'apt' and L('Съёмная квартира','Rented flat') or L('Комната','Room')) .. ' · $' .. wk .. L('/нед','/wk'), 444, 19)
      V.text(16, y + 34, L('Накоплено к оплате $','Due so far $') .. math.ceil(ls.unpaidExact - 1e-6) .. L('  ·  залог $','  ·  deposit $') .. (ls.deposit or 0), 444, 17)
      y = y + 70
      V.btn(8, y, 464, 54, L('Съехать (расчёт по дням)','Move out (settled by days)'), function()
        V.confirm(L('Съехать?', 'Move out?'), L('Договор закроется, залог зачтётся в счёт долга.', 'The lease ends and the deposit covers what is due.') .. ((own or cid == p.home and not p.noKin) and '' or L(' Ночевать здесь будет негде.', ' You will have no bed here.')), function() App.tx(Items.terminateLease) end, L('Съехать','Move out'))
      end)
      y = y + 66
      if own then V.wrap(L('Своё жильё в это время можно сдавать: вкладка «Моё жильё».', 'Meanwhile your own property can be let: see My property.'), y, 444, 23) end
    else
      if own and not own.tenant then
        V.card(8, y, 464, 62, function() V.estate = own; V.screen = 'estate' end)
        V.bold(16, y + 6, L('Живу у себя: ','At home: ') .. V.Market.homeName(own), 420, 19)
        V.text(16, y + 34, L('состояние ','condition ') .. own.cond .. L('/10 · нажмите, чтобы управлять','/10 · tap to manage'), 420, 17)
        V.bold(446, y + 18, '›', 22, 26)
        y = y + 70
      elseif p.housing == 'relatives' then y = V.wrap(L('Живёте у родных, бесплатно. Можно снять угол и отдельно.', 'You live with relatives, free. You may also rent.'), y, 444, 23) + 8
      elseif own then y = V.wrap(L('Своё жильё сдано. Снимите угол попроще или вернитесь к себе через «Моё жильё».', 'Your own place is let. Rent something simpler or move back in from My property.'), y, 444, 23) + 8 end
      local opts = {
        { 'dorm', L('Койка в общежитии','Dorm bed'), max(3, round(wkRent * 0.65)), 0, '+60' },
        { 'room', L('Комната','Room'), wkRent, wkRent, '+75' },
        { 'apt', L('Квартира','Apartment'), round(wkRent * 1.65), round(wkRent * 1.65), L('+75, спокойнее','+75, calmer') },
      }
      for _, o in ipairs(opts) do
        V.card(8, y, 464, 62)
        V.bold(16, y + 6, o[2] .. ' · $' .. o[3] .. L('/нед','/wk'), 320, 19)
        V.text(16, y + 34, L('бодрость ','energy ') .. o[5] .. (o[4] > 0 and L(' · залог $',' · deposit $') .. o[4] or L(' · без залога',' · no deposit')), 320, 16)
        V.btn(350, y + 6, 116, 50, L('Снять','Rent'), function()
          local ok, m = Items.startLease(cid, o[1]); V.err = not ok and m or nil
        end)
        y = y + 68
      end
    end
    if Items.homePrice(t) and App.screens.homes then V.btn(8, 700, 464, 60, L('Купить: квартиры и дома','Buy: flats and houses'), V.go('homes')) end
  elseif V.filter == 2 then
    if #props == 0 then V.wrap(L('В этом городе у вас ничего нет. Купите жильё: в нём можно жить или сдавать его семье, а то и по койкам.', 'You own nothing in this town. Buy a place to live in or to let, to a family or bed by bed.'), 212, 444, 26) end
    local a, b = V.pager(640, #props, 5)
    for k = a, b do
      local h = props[k]
      local yy = 208 + (k - a) * 84
      V.card(8, yy, 464, 78, function() V.estate = h; V.screen = 'estate' end)
      V.bold(18, yy + 8, V.Market.homeName(h), 300, 20)
      V.bold(322, yy + 8, L('сост. ','cond. ') .. h.cond .. '/10', 120, 18, true)
      V.text(18, yy + 42, h.tenant and h.cond >= 3 and (((h.mode == 'beds' or h.mode == 'rooms') and L('сдано по комнатам · +$','let by the room · +$') or L('сдано семье · +$','let to a family · +$')) .. Items.rentIncome(h, t) .. L('/нед','/wk')) or h == own and p.housing == 'own' and (L('здесь вы живёте','you live here') .. (V.Home.roomIncome(h, t) > 0 and L(' · жильцы +$',' · lodgers +$') .. V.Home.roomIncome(h, t) or '')) or V.Home.roomIncome(h, t) > 0 and L('комнаты сданы · +$','rooms let · +$') .. V.Home.roomIncome(h, t) or L('пустует, только расходы','empty, costs only'), 420, 18)
      V.bold(446, yy + 26, '›', 22, 26)
    end
    if Items.homePrice(t) and App.screens.homes then V.btn(8, 700, 464, 60, L('Купить ещё','Buy more'), V.go('homes')) end
  else
    V.bold(16, y, L('На хранении в этом городе', 'Stored in this town'), 448, 18)
    y = y + 30
    local ids = {}
    for id, qty in pairs(st.locker or {}) do if qty > 0 then ids[#ids + 1] = id end end
    table.sort(ids)
    if #ids == 0 then V.wrap(L('Пусто. Отправить вещь сюда можно в магазине.', 'Empty. Send things here from the shop.'), y, 448, 24) end
    local a, b = V.pager(716, #ids, 8)
    for k = a, b do
      local id = ids[k]; local d = ITEMS[id]
      V.btn(8, y + (k - a) * 58, 464, 52, L('Забрать: ','Take: ') .. L(d[2], d[3]) .. ' x' .. st.locker[id], function() takeFromLocker(st, id) end)
    end
  end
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
  Items.bag, Items.lease, Items.ownedHome, Items.flats = {}, nil, {}, {}
  Items.on, Items.off = {}, {}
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
  week_end = Items.week,
  extra = function()
    local wear = {}
    for cid, h in pairs(Items.ownedHome) do wear[cid] = h.wear or 0 end
    return { on = Items.on, off = next(Items.off) and (function() local o = {}; for id in pairs(Items.off) do o[#o + 1] = id end; return o end)() or nil, fl = Items.flats, wear = wear, nights = Items.lease and Items.lease.nightsLived or nil }
  end,
  setExtra = function(x)
    Items.flats = x.fl or {}
    Items.on, Items.off = x.on or {}, {}; for _, id in ipairs(x.off or {}) do Items.off[id] = 1 end
    for cid, w in pairs(x.wear or {}) do if Items.ownedHome[cid] then Items.ownedHome[cid].wear = w end end
    if Items.lease then Items.lease.nightsLived = x.nights or 0 end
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
