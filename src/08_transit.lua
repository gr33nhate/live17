-- 08_transit.lua: Hex-bound vehicles, folding vs regular boats, ticket office, hitchhiking, newspapers & mayor reception
local V = App.V
local fl, min, max, round, clamp = App.math.fl, App.math.min, App.math.max, App.math.round, App.math.clamp
local L, esc, unesc, roll = V.L, V.esc, V.unesc, V.roll
local W, Civic, Know, Hero, Store = V.World, V.Civic, V.Know, V.Hero, V.Store

local Transit = {
  vehicles = {}, -- list of { id, kind='cart'|'car'|'boat', hex, cond=8, fuel=20 }
  activeVid = 0, -- vehicle ID currently used by hero (only valid while v.hex == V.hero)
  hitchKey = nil,
  hitchRes = nil,
}
V.press = V.press or {}

local function roadClassAt(hex)
  local best = 0
  for d = 1, 6 do
    local nb = W.near(hex, d)
    local r = nb and W.road(hex, nb)
    if r then
      local cls = type(r) == 'table' and (r.cls or 1) or 1
      if cls > best then best = cls end
    end
  end
  return best
end

local function isShoreOrWater(hex)
  if W.W(hex) ~= nil then return true end
  for d = 1, 6 do
    local nb = W.near(hex, d)
    if nb and W.W(nb) ~= nil then return true end
  end
  return false
end

-- Refresh boat / vehicle flags based on current hex & folding boat in bag
function Transit.syncHere()
  local hasFoldBoat = V.Items and V.Items.hasItem(8) or false
  local hasHexBoat = false
  local activeCar = false
  if Transit.activeVid > 0 then
    local v = Transit.getVehicle(Transit.activeVid)
    if not v or v.hex ~= V.hero then Transit.activeVid = 0 end
  end
  for _, v in ipairs(Transit.vehicles) do
    if v.hex == V.hero then
      if Transit.activeVid == 0 and v.cond > 0 then Transit.activeVid = v.id end
      if v.kind == 'boat' and v.cond > 0 then hasHexBoat = true end
      if v.id == Transit.activeVid and v.cond > 0 then
        if v.kind == 'car' and (v.fuel or 0) > 0 then activeCar = true end
      end
    end
  end
  V.boat = hasFoldBoat or hasHexBoat
  V.car = activeCar
end

function Transit.getVehicle(vid)
  for _, v in ipairs(Transit.vehicles) do if v.id == vid then return v end end
  return nil
end

function Transit.vehiclesAt(hex)
  local out = {}
  for _, v in ipairs(Transit.vehicles) do if v.hex == hex then out[#out + 1] = v end end
  return out
end

function Transit.cargoBonus()
  local v = Transit.getVehicle(Transit.activeVid)
  if not v or v.hex ~= V.hero or v.cond <= 0 then return 0, 0 end
  if v.kind == 'car' then return 120, 180 end
  if v.kind == 'cart' then return 60, 90 end
  if v.kind == 'boat' then return 50, 80 end
  return 0, 0
end

function Transit.buyVehicle(kind, used)
  local cid = W.S(V.hero); local t = W.city(V.hero); local p = V.person
  if not cid or not t or t.ghost or not p then return false, L('Недоступно','Unavailable') end
  if kind == 'car' then
    if not used and V.year < 1930 then return false, L('Автосалоны открываются с 1930 г.','Auto dealerships open in 1930') end
    if used and V.year < 1922 then return false, L('Подержанных машин ещё нет','No used cars in this era yet') end
    if not used and t.class < 2 then return false, L('Нужен город крупнее','Need a larger town') end
  end
  local price = kind == 'cart' and 38 or kind == 'boat' and 46 or (used and 145 or 320)
  if p.cash < price then return false, L('Нужно ','Need ') .. V.dollars(price) end
  return App.tx(function()
    p.cash = p.cash - price
    local vid = #Transit.vehicles + 1
    Transit.vehicles[vid] = {
      id = vid, kind = kind, hex = V.hero,
      cond = used and 5 or 9, fuel = kind == 'car' and (used and 8 or 20) or 0,
    }
    Transit.activeVid = vid
    Transit.syncHere()
    return true
  end)
end

function Transit.refuelOrRepair(v)
  local p = V.person
  if not v or not p then return false end
  if v.kind == 'car' and (v.fuel or 0) < 20 then
    if p.cash < 5 then return false, L('Нужно $5 на топливо','Need $5 for fuel') end
    return App.tx(function() p.cash = p.cash - 5; v.fuel = 20; Transit.syncHere(); return true end)
  end
  if v.cond < 9 then
    local hasParts = V.Items and V.Items.hasItem(9)
    local cost = hasParts and 0 or 14
    if p.cash < cost then return false, L('Нужно $14 или запчасти','Need $14 or engine parts') end
    return App.tx(function()
      if hasParts then V.Items.bag[9] = V.Items.bag[9] - 1; if V.Items.bag[9] <= 0 then V.Items.bag[9] = nil end
      else p.cash = p.cash - cost end
      v.cond = min(10, v.cond + 4)
      Transit.syncHere()
      return true
    end)
  end
  return false
end

-- Drive/ride active vehicle along current route to `V.sel` (moves vehicle hex-by-hex with hero!)
function Transit.driveTo(destHex)
  local p = V.person; local v = Transit.getVehicle(Transit.activeVid)
  if not p or not v or v.hex ~= V.hero or v.cond <= 0 then return false, L('Нет исправного транспорта рядом','No working vehicle here') end
  local stp = W.routeSteps(destHex)
  if not stp or destHex == V.hero then return false, L('Маршрут недоступен','No route') end
  return App.tx(function()
    local path, cur = {}, destHex
    while cur and cur ~= V.hero do path[#path + 1] = cur; cur = W.routeParent(cur) end
    for idx = #path, 1, -1 do
      local nxt = path[idx]
      if v.kind == 'car' then
        if (v.fuel or 0) <= 0 then V.err = L('Закончилось топливо в пути!','Out of fuel en route!'); break end
        v.fuel = v.fuel - 1
        if roadClassAt(nxt) == 0 and V.rollHero(100) <= 18 then
          v.cond = max(0, v.cond - 2)
          if v.cond == 0 then V.err = L('Поломка машины на бездорожье!','Car broke down off-road!'); break end
        end
      elseif v.kind == 'boat' and not isShoreOrWater(nxt) then
        break -- Regular boat stays at water/shoreline!
      end
      local stepE = max(1, fl(Hero.stepEnergy(p, 4) * (v.kind == 'car' and 0.35 or 0.6)))
      p.energy = max(0, p.energy - stepE)
      V.hour = min(23, (V.hour or 8) + (v.kind == 'car' and 1 or 2))
      V.hero = nxt; v.hex = nxt
      if V.Items then V.Items.onHexEnter(nxt) end
      if p.energy < App.cfg.energyStop then break end
    end
    V.sel, V.center = V.hero, V.hero
    Transit.syncHere()
    W.updateRoutes()
    local cid = W.S(V.hero)
    if cid then Know.onArrive(cid); if Store then Store.swapActiveTown(cid) end; V.screen = 'place' else V.screen = 'map' end
    return true
  end)
end

-- ============================================================================
-- TICKET OFFICE ("Касса: от двери до двери", Passenger vs Freight check, Refund on Cancel)
-- ============================================================================
function Transit.listTickets(fromCid, toCid)
  local c1, c2 = W.Cities()[fromCid], W.Cities()[toCid]
  if not c1 or not c2 or c1.ghost or c2.ghost or fromCid == toCid then return {} end
  local x1, y1 = W.xy(c1.cells[1]); local x2, y2 = W.xy(c2.cells[1])
  local dist = max(1, math.abs(x1 - x2) + math.abs(y1 - y2))
  local out = {}

  -- 1. Intercity Bus / Coach ("Дешевле" / "С ночлегом") if road exists on both ends
  if c1.road and c2.road and dist <= 45 then
    local seats = roll(fromCid * 13 + toCid, (V.elapsed or 0) + 101, 6) - 1
    local hrs = max(2, round(dist * (V.year >= 1955 and 0.45 or 0.75)))
    local overnight = hrs > 10
    local fare = max(3, round(dist * 0.45)) + (overnight and 4 or 0)
    out[#out + 1] = {
      mode = 'bus', tag = overnight and L('С ночлегом','With overnight') or L('Дешевле','Cheaper'),
      title = L('Междугородний рейс','Coach line'), fare = fare, hours = hrs,
      overnight = overnight, seats = seats, toCid = toCid
    }
  end

  -- 2. Passenger Train (distinguish freight-only industrial town vs passenger station!)
  if c1.rail and c2.rail then
    local freightOnly = (c1.class == 1 and c1.now > 0 and not c1.services[11])
    if freightOnly then
      out[#out + 1] = {
        mode = 'freight', tag = L('Грузовая ветка','Freight spur'),
        title = L('Ж/д ветка (только товарные составы)','Rail spur (freight only, no tickets)'),
        fare = 0, hours = 0, seats = -1, toCid = toCid
      }
    else
      local seats = roll(fromCid * 19 + toCid, (V.elapsed or 0) + 202, 8)
      local hrs = max(1, round(dist * (V.year >= 1955 and 0.28 or 0.40)))
      local fare = max(5, round(dist * 0.70))
      out[#out + 1] = {
        mode = 'rail', tag = L('Быстрее по суше','Fastest overland'),
        title = L('Пассажирский поезд','Passenger train'), fare = fare, hours = hrs,
        overnight = hrs > 12, seats = seats, toCid = toCid
      }
    end
  end

  -- 3. Regional Air (>= 1938, class >= 3 or airport service)
  if V.year >= 1938 and c1.class >= 3 and c2.class >= 3 and dist >= 10 then
    local seats = roll(fromCid * 29 + toCid, (V.elapsed or 0) + 303, 5) - 1
    local fare = max(18, round(dist * 1.65))
    out[#out + 1] = {
      mode = 'air', tag = L('Быстрее всего','Fastest'),
      title = L('Авиарейс','Regional flight'), fare = fare, hours = max(1, round(dist * 0.12)),
      overnight = false, seats = seats, toCid = toCid
    }
  end
  return out
end

function Transit.buyTicket(tk)
  local p = V.person
  if not tk or tk.seats <= 0 then return false, L('Мест на сегодня нет','Sold out for today') end
  if p.cash < tk.fare then return false, L('Не хватает денег на билет','Not enough cash for ticket') end
  return App.tx(function()
    p.cash = p.cash - tk.fare
    -- Rare weather/technical carrier cancellation -> automatic full refund per TZ!
    local cancelRoll = roll(tk.toCid * 41, (V.elapsed or 0) + (V.hour or 8), 100)
    if tk.mode == 'air' and cancelRoll <= 10 then
      p.cash = p.cash + tk.fare -- Full refund!
      V.hour = min(23, (V.hour or 8) + 1)
      return false, L('Рейс отменён из-за погоды — деньги за билет возвращены полностью!',
                       'Flight cancelled due to weather — ticket refunded in full!')
    end
    local destCity = W.Cities()[tk.toCid]
    local destHex = destCity.cells[1]
    if tk.overnight or (V.hour or 8) + tk.hours >= 24 then
      local nd, nm, ny = V.future(1); local py = V.year
      V.day = nd; V.date(nm); V.year = ny; V.elapsed = (V.elapsed or 0) + 1
      if V.year > py then App.emit('year_end', V.year) end
      V.hour = (8 + tk.hours) % 24
      p.energy = clamp(p.energy + (tk.overnight and 40 or -8), 10, 100)
    else
      V.hour = min(23, (V.hour or 8) + tk.hours)
      p.energy = max(10, p.energy - max(2, tk.hours))
    end
    V.hero = destHex; V.sel = destHex; V.center = destHex
    if V.Items then V.Items.onHexEnter(destHex) end
    Transit.syncHere()
    W.updateRoutes()
    Know.onArrive(tk.toCid)
    if Store then Store.swapActiveTown(tk.toCid) end
    V.screen = 'place'
    return true
  end)
end

-- ============================================================================
-- HITCHHIKING ("Автостоп" — strictly 1 roll per hour; reopening screen never rerolls!)
-- ============================================================================
function Transit.checkHitchhike()
  local roadCls = roadClassAt(V.hero)
  if roadCls <= 0 and not W.city(V.hero) then
    return false, L('Здесь нет проезжей дороги для попуток.', 'No road traffic here for hitchhiking.')
  end
  local key = table.concat({V.hero, V.elapsed or 0, V.hour or 8}, ':')
  if Transit.hitchKey == key then
    return Transit.hitchRes.ok, Transit.hitchRes.msg, Transit.hitchRes.destHex
  end
  local p = V.person
  local eraBase = V.year < 1925 and 18 or V.year < 1950 and 34 or V.year < 1990 and 52 or 36
  local roadBonus = roadCls * 10
  local chaBonus = ((p.stats and p.stats[5] or 5) - 5) * 4
  local bagPen = Hero.curVolume(p) > 35 and -18 or 0
  local chance = clamp(eraBase + roadBonus + chaBonus + bagPen, 5, 85)
  local r = roll(V.hero * 17 + (V.hour or 8) * 7, (V.elapsed or 0) + 911, 100)
  local ok = r <= chance
  local destHex = nil
  if ok then
    -- Pick a town or road hex 3..8 steps away
    for cid, c in ipairs(W.Cities()) do
      if not c.ghost and cid ~= W.S(V.hero) then
        local stp = W.routeSteps(c.cells[1])
        if stp and stp >= 2 and stp <= 10 then destHex = c.cells[1]; break end
      end
    end
    if not destHex then ok = false end
  end
  local msg = ok and (L('Остановился водитель до ', 'Driver offered a lift to ') .. W.shortPlace(destHex))
    or L('За этот час никто не остановился (можно подождать следующий час).', 'No one stopped this hour (wait 1h to try again).')
  Transit.hitchKey = key
  Transit.hitchRes = { ok = ok, msg = msg, destHex = destHex }
  return ok, msg, destHex
end

-- ============================================================================
-- NEWSPAPERS (Observation Date + Rural Delivery Delay) & MAYOR RECEPTION (3 Paths)
-- ============================================================================
function Transit.buyNewspaper()
  local cid = W.S(V.hero); local t = W.city(V.hero); local p = V.person
  if not cid or not t or t.ghost or p.cash < 1 then return false, L('Нужен $1','Need $1') end
  return App.tx(function()
    p.cash = p.cash - 1
    local delay = t.class >= 3 and 0 or t.class == 2 and 1 or 3
    local obsDay = max(0, (V.elapsed or 0) - delay)
    local leads = (V.Jobs and V.Jobs.findRegionalLeads) and V.Jobs.findRegionalLeads(cid, nil) or {}
    local unis = (V.EduLaw and V.EduLaw.findNearestSchools) and V.EduLaw.findNearestSchools(4) or {}
    local headline
    if #leads > 0 then
      local ld = leads[((V.elapsed or 0) % min(3, #leads)) + 1]
      headline = W.title(ld.city) .. ' [' .. ld.econTag .. ']: ' .. ld.sample.title .. ' $' .. ld.sample.weeklyPay .. L('/нед (~','/wk (~') .. ld.distKm .. L(' км)',' km)')
      Know.record(ld.cid, 'jobs', ld.sample.title .. ' $' .. ld.sample.weeklyPay .. L('/нед','/wk'), L('газета','newspaper'), true, obsDay)
      if unis[1] then
        Know.record(unis[1].cid, 'edu', L('Открыт Университет ($','University open ($') .. unis[1].crs.fee .. ')', L('газета','newspaper'), true, obsDay)
      end
    else
      local cities = W.Cities()
      local pick = ((cid + (V.elapsed or 0)) % #cities) + 1
      local tc = cities[pick]
      local wkRent = (V.Items and V.Items.weeklyRoomRent and V.Items.weeklyRoomRent(tc)) or 8
      headline = W.title(tc) .. L(': комнаты от $', ': rooms from $') .. wkRent .. L('/нед','/wk')
      Know.record(pick, 'rent', '$' .. wkRent .. L('/нед','/wk'), L('газета','newspaper'), true, obsDay)
    end
    local entry = V.stamp(0) .. L(' [газета] ',' [press] ') .. headline
    if Store then Store.pushPagedEntry(V.press, 'pressPages', 'pr', entry) else V.press[#V.press + 1] = entry end
    return true, entry
  end)
end

-- Check 3 TZ paths to gain an audience with the Mayor:
-- 1) Collective petition (2+ contacts in this town), 2) Respected recommendation, 3) Own business in town
function Transit.mayorAccess(cid)
  local p = V.person
  local localContacts, highTrust = 0, false
  for _, c in ipairs(Know.contacts) do
    if c.cid == cid then
      localContacts = localContacts + 1
      if (c.trust or 0) >= 65 then highTrust = true end
    end
  end
  local hasOwnFirm = V.Biz and V.Biz.hasFirmIn and V.Biz.hasFirmIn(cid) or false
  if hasOwnFirm then return true, L('Как владелец местного дела', 'As a local business owner') end
  if p.hasRec or highTrust then return true, L('По рекомендации уважаемого лица', 'By respected recommendation') end
  if localContacts >= 2 then return true, L('С коллективным обращением жителей', 'With a collective residents petition') end
  return false, L('Нужно коллективное обращение (2+ знакомых), рекомендация или своё дело в городе.',
                  'Requires a collective petition (2+ local contacts), a recommendation, or a local business.')
end

-- UI Screens: Transit/Tickets/Vehicles, Newspaper Stand, and Mayor Reception
local function drawTransitScreen()
  local p = V.person; local cid = W.S(V.hero); local t = W.city(V.hero)
  Transit.syncHere()
  V.header(L('Транспорт и касса · ', 'Transit & Tickets · ') .. W.shortPlace(V.hero))
  V.tabs({L('Касса','Tickets'), L('Свой транспорт','Vehicles'), L('Автостоп','Hitchhike')})

  if V.filter == 1 then
    local destCid = W.S(V.sel)
    if not cid then
      V.info(2, L('Кассы есть только в поселениях.', 'Ticket offices are only in settlements.'))
    elseif not destCid or destCid == cid then
      V.info(1, L('Выберите другой город на карте, чтобы посмотреть билеты до него.', 'Select a destination town on the Map first to compare tickets.'))
      -- Quick pick nearest neighbor city
      for id, c in ipairs(W.Cities()) do
        if id ~= cid and not c.ghost then
          V.btn(8, 250, 464, 60, L('Показать рейсы в г. ','Show routes to ') .. W.title(c), function() V.sel = c.cells[1] end)
          break
        end
      end
    else
      V.bold(16, 208, L('Направление: ','To: ') .. W.title(W.Cities()[destCid]), 448, 20)
      local list = Transit.listTickets(cid, destCid)
      if #list == 0 then
        V.text(16, 250, L('Прямого сообщения с выбранным городом нет.', 'No direct carrier service to selected town.'), 448, 19)
      end
      for i, tk in ipairs(list) do
        local y = 242 + (i - 1) * 92
        V.card(8, y, 464, 84)
        V.bold(16, y + 8, tk.title .. ' · [' .. tk.tag .. ']', 316, 18)
        if tk.seats < 0 then
          V.text(16, y + 40, L('Пассажирских билетов нет','No passenger service'), 316, 17)
        else
          V.text(16, y + 40, '$' .. tk.fare .. ' · ~' .. tk.hours .. L(' ч · мест: ',' h · seats: ') .. tk.seats, 316, 17)
          V.btn(334, y + 14, 128, 54, L('Купить','Book'), function()
            local destHex = W.Cities()[tk.toCid].cells[1]
            local runBuy = function()
              local ok, msg = Transit.buyTicket(tk)
              V.err = not ok and msg or nil
            end
            if V.Jobs and V.Jobs.guardLeaveTown then V.Jobs.guardLeaveTown(destHex, runBuy) else runBuy() end
          end)
        end
      end
    end
  elseif V.filter == 2 then
    local here = Transit.vehiclesAt(V.hero)
    local y = 208
    for i = 1, min(2, #here) do
      local v = here[i]
      local nm = v.kind == 'car' and L('Автомобиль','Automobile') or v.kind == 'cart' and L('Повозка','Cart') or L('Лодка','Boat')
      V.card(8, y, 464, 82)
      V.bold(16, y + 8, nm .. (v.id == Transit.activeVid and L(' [выбран]',' [active]') or '') .. ' · ' .. v.cond .. '/10', 290, 19)
      V.text(16, y + 38, v.kind == 'car' and (L('Топливо: ','Fuel: ') .. v.fuel .. '/20') or L('Стоит на этом гексе','Parked at this hex'), 290, 17)
      V.btn(306, y + 14, 156, 52, L('Обслужить','Service'), function()
        Transit.activeVid = v.id; local ok, m = Transit.refuelOrRepair(v); V.err = not ok and m or nil
      end)
      y = y + 90
    end
    if cid and t and not t.ghost then
      V.btn(8, 404, 228, 56, L('Повозка ($38)','Buy Cart ($38)'), function() local ok, m = Transit.buyVehicle('cart', false); V.err = not ok and m or nil end)
      V.btn(244, 404, 228, 56, L('Лодка ($46)','Buy Boat ($46)'), function() local ok, m = Transit.buyVehicle('boat', false); V.err = not ok and m or nil end)
      V.btn(8, 468, 228, 56, L('Б/у авто ($145)','Used Car ($145)'), function() local ok, m = Transit.buyVehicle('car', true); V.err = not ok and m or nil end)
      V.btn(244, 468, 228, 56, L('Автосалон ($320)','New Car ($320)'), function() local ok, m = Transit.buyVehicle('car', false); V.err = not ok and m or nil end)
    else
      V.text(16, 420, L('Покупка транспорта доступна в поселениях. Оставленный транспорт ждёт вас на том гексе, где вы его оставили.',
                       'Vehicles are sold in towns and remain parked on the exact hex where left.'), 448, 18)
    end
  else
    local ok, msg, destHex = Transit.checkHitchhike()
    V.wrap(msg, 220, 444, 25)
    if ok and destHex then
      V.btn(8, 340, 464, 64, L('Сесть в попутку до ','Take ride to ') .. W.shortPlace(destHex), function()
        App.tx(function()
          V.hour = min(23, (V.hour or 8) + 2)
          V.hero = destHex; V.sel = destHex; V.center = destHex
          if V.Items then V.Items.onHexEnter(destHex) end
          Transit.syncHere(); W.updateRoutes()
          local ncid = W.S(destHex)
          if ncid then Know.onArrive(ncid); if Store then Store.swapActiveTown(ncid) end; V.screen = 'place' else V.screen = 'map' end
        end)
      end)
    end
    V.btn(8, 420, 464, 62, L('Ждать на обочине ещё 1 час','Wait by the road 1 hour'), function()
      App.tx(function()
        V.hour = (V.hour or 8) + 1
        if V.hour >= 24 then
          local nd, nm, ny = V.future(1); V.day = nd; V.date(nm); V.year = ny; V.elapsed = (V.elapsed or 0) + 1; V.hour = 8
        end
        p.energy = max(0, p.energy - 3)
      end)
    end)
  end
  V.bottom(V.go(cid and 'place' or 'map'))
end

local function drawPressScreen()
  V.header(L('Газетный киоск и пресса', 'Newspaper Stand & Press'))
  V.btn(8, 72, 464, 60, L('Купить свежий выпуск газеты ($1)', 'Buy latest newspaper ($1)'), function()
    local ok, m = Transit.buyNewspaper()
    if not ok then V.err = m else V.err = nil end
  end)
  if #V.press == 0 then
    V.text(16, 166, L('Выпусков газет пока нет. В газетах печатают сводки о соседних городах с задержкой доставки.',
                     'No issues read yet. Newspapers report regional jobs & closures with delivery delay.'), 448, 19)
  else
    for i = #V.press, max(1, #V.press - 5), -1 do
      local idx = #V.press - i + 1
      V.wrap(V.press[i], 150 + (idx - 1) * 78, 448, 22)
      V.line(14, 218 + (idx - 1) * 78, 466, 218 + (idx - 1) * 78)
    end
  end
  V.bottom(V.go('place'))
end

local function drawMayorScreen()
  local cid = W.S(V.hero); local t = W.city(V.hero)
  if not cid or not t then V.screen = 'place'; return end
  V.header(L('Приёмная мэра · ', 'Mayor Office · ') .. Civic.mayor(t))
  local ok, reason = Transit.mayorAccess(cid)
  V.wrap(reason, 84, 444, 24)
  if ok then
    V.btn(8, 210, 464, 64, L('Добиться субсидии на чистоту и воду', 'Petition for sanitation & clean water'), function()
      App.tx(function()
        t.d.clean = clamp(t.d.clean + 1, 0, 10)
        Know.record(cid, 'mayor_act', L('Одобрена уборка улиц','Sanitation grant approved'), Civic.mayor(t), true)
        V.err = L('Мэр подписал распоряжение об уборке!', 'Mayor signed sanitation order!')
      end)
    end)
    if t.services[3] and t.services[3].open == 0 then
      V.btn(8, 286, 464, 64, L('Потребовать открыть местную больницу', 'Petition to reopen local clinic'), function()
        App.tx(function()
          t.services[3].open = 1; t.d.care = clamp(t.d.care + 2, 0, 10)
          Know.record(cid, 'clinic', L('Больница вновь открыта','Clinic reopened'), Civic.mayor(t), true)
        end)
      end)
    end
  end
  V.bottom(V.go('place'))
end

-- Hook into `drawTrip` so player can drive active hex vehicle directly from Trip screen!
function Transit.tripOptions(yStart)
  Transit.syncHere()
  local v = Transit.getVehicle(Transit.activeVid)
  if v and v.hex == V.hero and v.cond > 0 then
    local nm = v.kind == 'car' and L('Поехать на автомобиле','Drive automobile')
      or v.kind == 'cart' and L('Ехать на повозке','Ride cart') or L('Плыть на лодке','Sail boat')
    V.btn(8, min(484, yStart + 8), 464, 62, nm, function()
      local runDrive = function()
        local ok, m = Transit.driveTo(V.sel)
        if not ok then V.err = m end
      end
      if V.Jobs and V.Jobs.guardLeaveTown then V.Jobs.guardLeaveTown(V.sel, runDrive) else runDrive() end
    end)
  end
end

function Transit.pack()
  local vs = {}
  for _, v in ipairs(Transit.vehicles) do
    vs[#vs + 1] = table.concat({v.id, v.kind, v.hex, v.cond, v.fuel or 0}, ':')
  end
  local pr = {}
  for i = max(1, #V.press - 8), #V.press do pr[#pr + 1] = esc(V.press[i]) end
  return Transit.activeVid .. '|' .. table.concat(vs, ',') .. '|' .. table.concat(pr, '\t')
end

function Transit.unpack(raw)
  Transit.vehicles, Transit.activeVid, V.press = {}, 0, {}
  if not raw or raw == '' then return end
  local av, vp, pp = raw:match('^(%d+)|([^|]*)|(.*)$')
  Transit.activeVid = tonumber(av) or 0
  for tok in (vp or ''):gmatch('[^,]+') do
    local id, knd, hx, cnd, flv = tok:match('^(%d+):([^:]+):(%d+):(%d+):(%d+)$')
    if id then
      Transit.vehicles[#Transit.vehicles + 1] = { id = tonumber(id), kind = knd, hex = tonumber(hx), cond = tonumber(cnd), fuel = tonumber(flv) }
    end
  end
  for tok in (pp or ''):gmatch('[^\t]+') do V.press[#V.press + 1] = unesc(tok) end
  Transit.syncHere()
end

V.Transit = Transit
App.reg('transit', {
  syncHere = Transit.syncHere,
  cargoBonus = Transit.cargoBonus,
  tripOptions = Transit.tripOptions,
  pack = Transit.pack,
  unpack = Transit.unpack,
  place_actions = function(t, acts)
    acts[#acts + 1] = { L('Вокзал, транспорт и автостоп', 'Station, vehicles & hitchhiking'), function() V.filter = 1; V.err = nil; V.screen = 'transit' end }
    acts[#acts + 1] = { L('Газетный киоск ($1)', 'Newspaper stand ($1)'), function() V.err = nil; V.screen = 'press' end }
  end,
  screens = {
    transit = drawTransitScreen,
    press = drawPressScreen,
    mayor = drawMayorScreen,
  },
})
