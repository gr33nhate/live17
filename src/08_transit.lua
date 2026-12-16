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

local function roadClassAt(hex)
  local best = 0
  for d = 1, 6 do
    local nb = W.near(hex, d)
    local r = nb and W.road(hex, nb)
    if r then
      local rec = type(r) == 'number' and W.Roads()[r] or type(r) == 'table' and r or nil
      local cls = rec and (tonumber(rec[3]) or 1) or 1
      if cls > best then best = cls end
    end
  end
  return best
end

-- The journey itself: time, nights and food go through the week engine; nil if the hero died on the way
local function ride(hours, shelter, destHex)
  local ok, led = V.Week.travel(hours, shelter)
  if not ok then return false end
  V.hero, V.sel, V.center = destHex, destHex, destHex
  if V.Items then V.Items.onHexEnter(destHex) end
  Transit.syncHere()
  W.updateRoutes()
  local cid = W.S(destHex)
  if cid then Know.onArrive(cid); if Store then Store.swapActiveTown(cid) end; V.screen = 'place' else V.screen = 'map' end
  if led and led.stopReason then V.err = led.stopReason end
  if V.Trip then V.Trip.met(hours) end
  if V.Body and not (V.Runs and V.Runs.quiet) then V.Body.road(hours) end
  return true
end
Transit.ride = ride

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
  if Transit.spec and v.m then local s = Transit.spec(v); return s[11], s[12] end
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
    local vid = 1
    for _, v in ipairs(Transit.vehicles) do vid = max(vid, v.id + 1) end
    Transit.vehicles[#Transit.vehicles + 1] = {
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
  local tank = Transit.tank and Transit.tank(v) or 20
  if v.kind == 'car' and (v.fuel or 0) < tank then
    if p.cash < 5 then return false, L('Нужно $5 на топливо','Need $5 for fuel') end
    return App.tx(function() p.cash = p.cash - 5; v.fuel = tank; Transit.syncHere(); return true end)
  end
  if v.cond < 9 then
    local hasParts = V.Items and V.Items.hasItem(9)
    local cost = hasParts and 0 or Transit.fixCost and Transit.fixCost(v) or 14
    if p.cash < cost then return false, L('Нужны запчасти или $','Need parts or $') .. cost end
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
    local hours, at, stop = 0, V.hero, nil
    for idx = #path, 1, -1 do
      local nxt = path[idx]
      local cls = roadClassAt(nxt)
      if v.kind == 'car' then
        if (v.fuel or 0) <= 0 then stop = L('Закончилось топливо в пути!','Out of fuel en route!'); break end
        v.fuel = v.fuel - 1
        if cls == 0 and V.rollHero(100) <= (Transit.spec and Transit.spec(v)[9] or 18) then
          v.cond = max(0, v.cond - 2)
          if v.cond == 0 then stop = L('Машина сломалась на бездорожье!','The car broke down off-road!'); break end
        end
      elseif v.kind == 'boat' and not isShoreOrWater(nxt) then
        stop = L('Дальше только пешком: лодка остаётся у воды.', 'On foot from here: the boat stays by the water.'); break
      end
      p.energy = max(0, p.energy - max(1, fl(Hero.stepEnergy(p, 4) * (v.kind == 'car' and 0.35 or 0.6))))
      hours = hours + (Transit.hexHours and Transit.hexHours(v, cls >= 2) or v.kind == 'car' and (cls >= 2 and 0.6 or 1) or 2)
      at = nxt
      if p.energy < App.cfg.energyStop then stop = L('Силы кончились, пришлось остановиться.', 'Too tired to go on.'); break end
    end
    if at == V.hero then return false, stop or L('Сдвинуться не удалось.', 'Could not move.') end
    v.hex = at
    hours = max(1, math.ceil(hours))
    if not ride(hours, v.kind == 'car' and 'ride' or 'tent', at) then return true end
    if stop then V.err = stop end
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
  if c1.roadNet and c1.roadNet == c2.roadNet and dist <= 45 then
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
  if c1.railNet and c1.railNet == c2.railNet then
    local freightOnly = not c1.station or not c2.station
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
      V.Week.travel(1)
      return false, L('Рейс отменён из-за погоды — деньги за билет возвращены полностью!',
                       'Flight cancelled due to weather — ticket refunded in full!')
    end
    local destCity = W.Cities()[tk.toCid]
    p.energy = max(0, p.energy - min(16, max(2, tk.hours)))
    ride(tk.hours, 'ride', destCity.cells[1])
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
  if (V.hour or 8) >= 21 then return false, L('Ночью на трассе никого. Лучше найти ночлег.', 'Nobody drives at night. Find a place to sleep.') end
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
    local here, opts = W.city(V.hero), {}
    for cid, c in ipairs(W.Cities()) do
      if not c.ghost and cid ~= W.S(V.hero) and (not here or here.roadNet == c.roadNet) then
        local stp = W.routeSteps(c.cells[1])
        if stp and stp >= 2 and stp <= 10 then opts[#opts + 1] = c.cells[1] end
      end
    end
    -- The town picked on the map is the first wish, otherwise a random one
    for _, h in ipairs(opts) do if h == V.sel then destHex = h end end
    destHex = destHex or opts[roll(V.hero * 23, (V.elapsed or 0) * 24 + (V.hour or 8), max(1, #opts))]
    if not destHex then ok = false end
  end
  local msg = ok and (L('Остановился водитель до ', 'Driver offered a lift to ') .. W.shortPlace(destHex))
    or L('За этот час никто не остановился (можно подождать следующий час).', 'No one stopped this hour (wait 1h to try again).')
  Transit.hitchKey = key
  Transit.hitchRes = { ok = ok, msg = msg, destHex = destHex }
  return ok, msg, destHex
end

-- Check 3 TZ paths to gain an audience with the Mayor:
-- 1) Collective petition (2+ contacts in this town), 2) Respected recommendation, 3) Own business in town

-- UI Screens: Transit/Tickets/Vehicles, Newspaper Stand, and Mayor Reception
local function guard(destHex, fn)
  if V.Jobs and V.Jobs.guardLeaveTown then V.Jobs.guardLeaveTown(destHex, fn) else fn() end
end

local function drawTransitScreen()
  local p = V.person; local cid = W.S(V.hero); local t = W.city(V.hero)
  Transit.syncHere()
  V.header(L('Дорога', 'Travel'), W.shortPlace(V.hero))
  V.tabs({L('Касса','Tickets'), L('Транспорт','Vehicles'), L('Автостоп','Hitchhike')})

  if V.filter == 1 then
    local destCid = W.S(V.sel)
    if not cid then
      V.wrap(L('Кассы есть только в поселениях.', 'Ticket offices are only in settlements.'), 216, 444, 26)
    elseif not destCid or destCid == cid then
      -- No town chosen on the map: list everything that leaves from here
      V.bold(16, 210, L('Куда можно уехать отсюда:', 'Where you can go from here:'), 448, 19)
      local rows = {}
      for id, c in ipairs(W.Cities()) do
        if id ~= cid and not c.ghost then
          local best
          for _, tk in ipairs(Transit.listTickets(cid, id)) do if tk.seats >= 0 and (not best or tk.fare < best.fare) then best = tk end end
          if best then rows[#rows + 1] = { c, best } end
        end
      end
      table.sort(rows, function(x, y) return x[2].fare < y[2].fare end)
      if #rows == 0 then V.wrap(L('Отсюда ничего не ходит. Остаются попутки, свой транспорт и дорога пешком.', 'Nothing leaves from here. Try a lift, your own vehicle, or walk.'), 248, 444, 26) end
      local a, b = V.pager(716, #rows, 7)
      for k = a, b do
        local c, tk = rows[k][1], rows[k][2]
        local y = 242 + (k - a) * 67
        V.card(8, y, 464, 62, function() V.sel = c.cells[1]; V.page = 1 end)
        V.bold(16, y + 7, W.title(c), 330, 20)
        V.text(16, y + 35, tk.title .. ' · ~' .. tk.hours .. L(' ч',' h') .. ' · ' .. W.title(W.Countries()[c.country]), 340, 16)
        V.bold(366, y + 18, L('от $','from $') .. tk.fare, 96, 20, true)
      end
    else
      V.bold(16, 212, L('До г. ','To ') .. W.title(W.Cities()[destCid]), 290, 21)
      V.btn(320, 206, 152, 42, L('Другие города','Other towns'), function() V.sel = V.hero end)
      local list = Transit.listTickets(cid, destCid)
      if #list == 0 then
        V.wrap(L('Прямого сообщения нет: эти места не связаны дорогой или рельсами. Можно пересесть в другом городе.', 'No direct line: these places are not connected. Try changing in another town.'), 262, 444, 26)
      end
      for i, tk in ipairs(list) do
        local y = 258 + (i - 1) * 96
        V.card(8, y, 464, 88)
        V.bold(16, y + 8, tk.title, 316, 20)
        if tk.seats < 0 then
          V.text(16, y + 42, L('Пассажирских билетов нет','No passenger service'), 316, 18)
        else
          V.text(16, y + 36, '$' .. tk.fare .. ' · ' .. L('в пути ','takes ') .. tk.hours .. L(' ч',' h') .. (tk.overnight and L(', с ночлегом',', overnight') or ''), 316, 18)
          V.text(16, y + 60, tk.seats > 0 and (L('свободных мест: ','seats left: ') .. tk.seats) or L('на сегодня мест нет','sold out today'), 316, 17)
          if tk.seats > 0 then
            V.btn(334, y + 16, 128, 56, L('Купить','Buy'), function()
              guard(W.Cities()[tk.toCid].cells[1], function()
                local ok, msg = Transit.buyTicket(tk)
                if not ok then V.err = msg end
              end)
            end)
          end
        end
      end
    end
  elseif V.filter == 2 then
    local here = Transit.vehiclesAt(V.hero)
    local y = 208
    local a, b = V.pager(716, #here, 3)
    for i = a, b do
      local v = here[i]
      local tank = Transit.tank(v)
      V.card(8, y, 464, 108)
      V.bold(16, y + 7, Transit.name(v) .. (v.id == Transit.activeVid and L(' · едете на ней',' · in use') or ''), 448, 20)
      V.text(16, y + 33, L('состояние ','condition ') .. v.cond .. '/10' .. (v.kind == 'car' and (L(' · топливо ',' · fuel ') .. v.fuel .. '/' .. tank) or '') .. L(' · груз +',' · cargo +') .. Transit.spec(v)[11] .. L(' кг',' kg'), 448, 17)
      local x = 12
      local function small(label, fn) V.btn(x, y + 56, 150, 46, label, fn); x = x + 152 end
      if v.kind == 'car' and v.fuel < tank or v.cond < 9 then
        small(v.kind == 'car' and v.fuel < tank and L('Бензин $5','Fuel $5') or V.Items and V.Items.hasItem(9) and L('Чинить: детали','Repair: parts') or L('Ремонт $','Repair $') .. Transit.fixCost(v), function()
          Transit.activeVid = v.id; local ok, m = Transit.refuelOrRepair(v); V.err = not ok and m or nil
        end)
      end
      if v.id ~= Transit.activeVid then small(L('Ехать на ней','Use it'), function() App.tx(function() Transit.activeVid = v.id; Transit.syncHere(); W.updateRoutes() end) end) end
      if cid then
        small(L('Продать $','Sell $') .. Transit.value(v), function()
          V.confirm(L('Продать: ', 'Sell: ') .. Transit.name(v) .. '?', L('Вы получите ', 'You will get ') .. V.dollars(Transit.value(v)) .. '.', function() V.Market.sellVehicle(v) end, L('Продать','Sell'))
        end)
      end
      y = y + 114
    end
    if #here == 0 then y = V.wrap(L('Здесь вашего транспорта нет. Машина ждёт там, где вы её оставили.', 'None of your vehicles is here. They wait where you left them.'), 212, 444, 24) + 8 end
    if cid and t and not t.ghost then
      V.btn(8, 574, 464, 62, L('Рынок: машины, повозки, лодки','Market: cars, carts, boats'), V.go('cars'))
    end
    if #Transit.vehicles > #here then V.btn(8, 644, 464, 62, L('Где остальное: мои места','Where the rest is: my places'), V.go('spots')) end
  else
    local ok, msg, destHex = Transit.checkHitchhike()
    local y = V.wrap(msg, 216, 444, 26)
    if ok and destHex then
      V.btn(8, y + 16, 464, 64, L('Сесть в попутку до ','Take the ride to ') .. W.shortPlace(destHex), function()
        guard(destHex, function()
          App.tx(function()
            Hero.gainCraft(p, 8, 0)
            ride(min(12, max(2, (W.routeSteps(destHex) or 3))), 'ride', destHex)
          end)
        end)
      end)
      y = y + 80
    end
    V.btn(8, y + 16, 464, 64, L('Ждать на обочине ещё час','Wait by the road for an hour'), function()
      if V.Week.spend(60) then p.energy = max(0, p.energy - 3) end
    end)
  end
  V.bottom(V.go(cid and 'place' or 'map'))
end

-- Hook into `drawTrip` so player can drive active hex vehicle directly from Trip screen!
function Transit.tripOptions(yStart)
  Transit.syncHere()
  local v = Transit.getVehicle(Transit.activeVid)
  if v and v.hex == V.hero and v.cond > 0 then
    local nm = L('Ехать: ','Go by: ') .. Transit.name(v)
    V.btn(8, min(600, yStart + 8), 464, 62, nm, function()
      local runDrive = function()
        local ok, m = Transit.driveTo(V.sel)
        if not ok then V.err = m end
      end
      if V.Jobs and V.Jobs.guardLeaveTown then V.Jobs.guardLeaveTown(V.sel, runDrive) else runDrive() end
    end)
    return true
  end
end

function Transit.pack()
  local vs = {}
  for _, v in ipairs(Transit.vehicles) do
    vs[#vs + 1] = table.concat({v.id, v.kind, v.hex, v.cond, v.fuel or 0}, ':')
  end
  return Transit.activeVid .. '|' .. table.concat(vs, ',') .. '|'
end

function Transit.unpack(raw)
  Transit.vehicles, Transit.activeVid = {}, 0
  if not raw or raw == '' then return end
  local av, vp = raw:match('^(%d+)|([^|]*)|(.*)$')
  Transit.activeVid = tonumber(av) or 0
  for tok in (vp or ''):gmatch('[^,]+') do
    local id, knd, hx, cnd, flv = tok:match('^(%d+):([^:]+):(%d+):(%d+):(%d+)$')
    if id then
      Transit.vehicles[#Transit.vehicles + 1] = { id = tonumber(id), kind = knd, hex = tonumber(hx), cond = tonumber(cnd), fuel = tonumber(flv) }
    end
  end
  Transit.syncHere()
end

V.Transit = Transit
App.reg('transit', {
  syncHere = Transit.syncHere,
  cargoBonus = Transit.cargoBonus,
  tripOptions = Transit.tripOptions,
  pack = Transit.pack,
  unpack = Transit.unpack,
  screens = {
    transit = drawTransitScreen,
  },
})
