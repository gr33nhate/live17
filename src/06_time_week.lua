-- 06_time_week.lua: Dual Time Scale ("До утра" / "Прожить неделю"), Interruptible Week Cursor & Weekly Report
local V = App.V
local fl, min, max, round, clamp = App.math.fl, App.math.min, App.math.max, App.math.round, App.math.clamp
local L = V.L
local W, Hero, Store = V.World, V.Hero, V.Store

local Week = {
  tempo = 'normal',   -- 'normal' | 'mentor' | 'hard'
  foodPlan = 4,       -- Daily food budget $2 (frugal) | $4 (normal) | $7 (hearty)
  remainingDays = 0,  -- Remaining unlived days if a week was paused mid-way!
  acc = nil,          -- Current week ledger { startCash, earned, foodSpent, rentAccrued, transitSpent, daysWorked, note }
  lastReport = nil,
}
V.weekTempo = 'normal'

function Week.shelterInfo(p)
  local cid = W.S(V.hero)
  local Items = V.Items
  if V.EduLaw and (V.EduLaw.prisonDays or 0) > 0 then
    return 'dorm', L('Камера','Prison cell'), App.cfg.sleepDorm
  end
  if Items and Items.syncHousing then Items.syncHousing() end
  if p.housing == 'hotel' then return 'home', L('Гостиница','Hotel'), App.cfg.sleepHome end
  if cid and (p.housing == 'relatives' or p.housing == 'rent' or p.housing == 'own') then
    if p.housing == 'rent' and Items and Items.lease and Items.lease.kind == 'dorm' then
      return 'dorm', L('Общежитие','Dormitory'), App.cfg.sleepDorm
    end
    local nm = p.housing == 'own' and L('Свой дом','Own home')
      or p.housing == 'relatives' and L('У родных','Relatives')
      or L('Съёмная комната','Rented room')
    return 'home', nm, App.cfg.sleepHome
  elseif p.tent then
    return 'tent', L('Палатка','Tent'), App.cfg.sleepTent
  end
  return 'open', L('улица, крыши нет','outdoors, no roof'), App.cfg.sleepOpen
end

function Week.shiftEnergyCost()
  local j = V.Jobs and V.Jobs.current
  if not j then return 0 end
  local ePerHour = (j.load == 1 and 3 or j.load == 2 and 5 or 7) + (Week.tempo == 'hard' and 2 or 0)
  return ePerHour * 8 + (Hero.trait(V.person, 'lame') and j.load >= 2 and 6 or 0) - (V.Items and V.Items.shiftRelief and V.Items.shiftRelief(j) or 0)
end

local function freshLedger(p)
  local j = V.Jobs and V.Jobs.current
  local cid = j and j.craftId or nil
  return {
    startCash = p.cash, earned = 0, bizProfit = 0, bizDivs = 0,
    foodSpent = 0, rentAccrued = 0, transitSpent = 0,
    daysWorked = 0, daysLived = 0, stopReason = nil, stopCode = nil, seen = false,
    startHealth = p.health, startEnergy = p.energy,
    startSatiety = p.satiety, startStress = p.stress or 0,
    craftId = cid, startCraft = cid and Hero.craftLevel(p, cid) or 0,
  }
end

-- ============================================================================
-- FREE TIME INSIDE A DAY: every city activity costs minutes and the day is finite
-- ============================================================================
-- Until 23:00 on a free day; on a workday eight hours belong to the shift
function Week.dayLimit()
  local J = V.Jobs and V.Jobs.current
  local busy = J and V.weekday() <= 5 and J.lastShiftDay ~= V.elapsed and (V.elapsed or 0) >= (J.leaveUntil or 0)
  return busy and 15 * 60 or 23 * 60, busy
end

function Week.minutesLeft()
  return Week.dayLimit() - ((V.hour or 8) * 60 + (V.minute or 0))
end

-- Spend minutes today, or refuse with an explanation
function Week.spend(mins)
  if Week.minutesLeft() < mins then
    local _, busy = Week.dayLimit()
    V.err = busy and L('Сегодня ещё смена: свободное время кончилось. Нажмите «День» вверху.', 'You still have a shift today: no free time left. Press "Day".')
      or L('День закончился — пора спать. Нажмите «День» вверху.', 'The day is over. Press "Day" to sleep.')
    return false
  end
  local m = (V.hour or 8) * 60 + (V.minute or 0) + mins
  V.hour, V.minute = fl(m / 60), m % 60
  V.dirty = true
  return true
end

-- What a day of food costs the body: daily burn by workload against the chosen plan
local FOOD_GAIN = { [1] = 26, [2] = 31, [4] = 42, [7] = 56, [15] = 60, [40] = 64 }
Week.PLANS = { 1, 2, 4, 7, 15, 40 }
-- a day at this table in this town, with the dear harvest on top
function Week.foodCost(plan) return plan * V.Civic.here() + (V.Events and V.Events.foodExtra() or 0) end
function Week.dailyBurn(led)
  local load = led and led.loadToday or 1
  return (load == 3 and 34 or load == 2 and 31 or 28) + (load > 0 and Week.tempo == 'hard' and led and led.loadToday and 2 or 0)
end

local function dinner(p, led)
  local burn = Week.dailyBurn(led)
  led.loadToday = nil
  local gain = 0
  local Jobs_ = V.Jobs and V.Jobs.current
  local prison = V.EduLaw and (V.EduLaw.prisonDays or 0) > 0
  if prison then gain = 29
  elseif W.S(V.hero) and p.cash >= 2 then
    local plan = Week.foodPlan
    -- Short of money: eat plainly so that it lasts until Monday's pay
    local toPay = (8 - V.weekday()) % 7 + 1
    if plan > 2 then
      local i = 6; while Week.PLANS[i] > 2 and (Week.PLANS[i] > plan or p.cash < Week.foodCost(Week.PLANS[i]) * toPay) do i = i - 1 end
      plan = Week.PLANS[i]
    end
    led.plan = plan
    -- cents are carried over to the next day
    local due = Week.foodCost(plan) + (p.fc or 0)
    local cost = min(p.cash, fl(due)); p.fc = min(1, due - fl(due))
    p.cash = p.cash - cost
    led.foodSpent = led.foodSpent + cost
    gain = FOOD_GAIN[plan] or 31
    if plan >= 7 then local k = V.Feast and V.Feast.joy(plan) or 4; p.mood = clamp((p.mood or 60) + k, 0, 100); p.stress = max(0, (p.stress or 0) - fl(k / 2)) end
  elseif (p.rations or 0) > 0 then
    p.rations = p.rations - 1; gain = 40
  elseif Jobs_ and W.S(V.hero) and (Jobs_.owed or 0) + 2 <= Jobs_.weeklyPay * (Jobs_.shiftsDone or 0) / 5 then
    -- The canteen feeds a worker on account: the dinners come off Monday's pay
    Jobs_.owed = (Jobs_.owed or 0) + 2; gain = 31
    led.note = L('Обедали в долг: вычтут из получки.', 'Meals on account: they come off your pay.')
  elseif W.S(V.hero) and p.satiety < 45 then
    -- The charity kitchen keeps a person alive, but not cheerful
    gain = 26; p.mood = clamp((p.mood or 60) - 4, 0, 100); p.stress = min(100, (p.stress or 0) + 2)
    led.note = (W.city(V.hero) or {}).class == 1 and L('Накормили соседи: пирог, совет и ещё один совет.', 'The neighbours fed you: a pie, some advice and more advice.') or L('Ели в благотворительной столовой: суп жидкий, зато с молитвой.', 'You ate at the charity kitchen: thin soup, but with a prayer.')
  end
  if not Jobs_ and not prison and W.S(V.hero) and p.cash < 20 and (V.elapsed or 0) >= (p.poorDay or 0) then
    p.poorDay = (V.elapsed or 0) + 14
    led.stopReason = L('Деньги на исходе, а работы нет. Загляните: «Место», «Работа». Простая найдётся всегда, а на площади есть сезонная.', 'Money is running out and there is no job. Look into Place, Jobs: simple work is always there, and seasonal work too.')
  end
  p.satiety = clamp(p.satiety - burn + gain, 0, 100)
  if gain == 0 and p.satiety < 30 then
    led.stopCode = 'hunger'
    led.stopReason = L('Есть нечего: нет ни денег, ни припасов.', 'Nothing to eat: no money and no rations.')
  end
end

-- ============================================================================
-- THE ONLY WAY PAST MIDNIGHT. Turns, travel, tickets, camping and prison all come here, so wages,
-- rent, weekly and yearly events can never be skipped.
-- ============================================================================
function Week.passNight(led, shelter)
  local p = V.person
  if not p or not p.alive then return 'dead' end
  led = led or Week.acc or freshLedger(p)
  local Items, Jobs = V.Items, V.Jobs

  App.emit('day_step', p, led)
  -- nobody starves beside a full till of one's own
  if p.cash < 4 and V.Biz then for _, f in ipairs(V.Biz.firms) do if f.cash >= 15 then f.cash = f.cash - 10; p.cash = p.cash + 10; break end end end
  dinner(p, led)

  if Items and Items.lease then
    local nightly = (Items.lease.weekly or 8) / 7.0
    Items.accrueRentNight()
    led.rentAccrued = led.rentAccrued + nightly
  end

  -- A person with money in the pocket does not freeze on a bench: the doss house is a dollar or two
  local bed = shelter or (Week.shelterInfo(p))
  local town = bed == 'open' and W.city(V.hero)
  if town and not town.ghost and p.cash >= 2 then
    local fee = town.class >= 3 and p.cash >= 3 and 3 or 2
    p.cash = p.cash - fee; led.rentAccrued = led.rentAccrued + fee; bed = 'dorm'
    led.note = led.note or L('Ночевали в ночлежке. Снимите жильё: «Место», «Жильё».', 'Nights at the doss house. Rent a room: Place, Housing.')
  end
  local was = p.health
  Hero.sleepNight(p, bed)
  if p.alive and p.health < 35 and was > p.health and not led.stopReason and (V.elapsed or 0) >= (p.weakDay or 0) then
    p.weakDay = (V.elapsed or 0) + 7
    led.stopCode = 'ill'; led.stopReason = L('Здоровье на исходе: ', 'Health is running out: ') .. round(p.health) .. L('. Нужны врач, еда и крыша.', '. You need a doctor, food and a roof.')
  end

  local nd, nm, ny = V.future(1)
  local oldY = V.year
  V.day = nd; V.date(nm); V.year = ny; V.elapsed = (V.elapsed or 0) + 1
  V.hour, V.minute = 8, 0
  led.daysLived = led.daysLived + 1

  if p.alive and V.current() == (p.m or 7) and V.day == (p.day or 1) then Hero.birthday(p) end
  if V.year > oldY then App.emit('year_end', V.year) end

  -- The week closes on Monday morning by the calendar, whatever the hire date was
  if p.alive and V.weekday() == 1 then
    if Jobs and Jobs.current then led.earned = led.earned + Jobs.closePayWeek(led) end
    App.emit('week_end', p, led)
  end

  if not p.alive then Week.die(led); return 'dead' end
  if led.stopReason then return 'paused' end
  return 'ok'
end
Week.finishDayEvening = Week.passNight

function Week.die(led)
  led = led or {}
  led.stopReason = L('Жизнь героя оборвалась.', 'The hero passed away.')
  Week.remainingDays, Week.acc = 0, nil
  if V.EduLaw and V.EduLaw.checkDeathBio then V.EduLaw.checkDeathBio() end
  if App.screens.bio_end then V.screen = 'bio_end' end
end

-- Hours on the road. Nights on the way go through passNight; returns false if the hero did not make it
function Week.travel(hours, shelter, led)
  local p = V.person
  led = led or freshLedger(p)
  hours = max(1, round(hours))
  local night = shelter == 'ride' and 24 or 22
  while (V.hour or 8) + hours >= night do
    hours = hours - (night - (V.hour or 8))
    if Week.passNight(led, shelter) == 'dead' then return false, led end
    if shelter == 'ride' then hours = hours - 8 end
    if hours <= 0 then hours = 0; break end
  end
  V.hour = min(22, (V.hour or 8) + max(0, hours))
  return p.alive, led
end

-- A whole day without work: proper food, sleep and a calmer head
function Week.restDay()
  local p = V.person
  local led = freshLedger(p)
  p.stress = max(0, (p.stress or 0) - 12)
  p.mood = clamp((p.mood or 50) + 6, 0, 100)
  local J = V.Jobs and V.Jobs.current
  if J and V.weekday() <= 5 then J.lastShiftDay = V.elapsed end
  return Week.passNight(led)
end

-- Simulate exactly ONE calendar day (Morning -> Shift -> Evening -> Night)
function Week.stepOneDay(led)
  local p = V.person
  if not p or not p.alive then return 'dead' end
  led = led or freshLedger(p)

  App.emit('morning', p, led)

  if V.EduLaw and (V.EduLaw.prisonDays or 0) > 0 then return Week.passNight(led, 'dorm') end

  -- Seriously ill: the day is spent in bed. The calendar never stops, so the player can always act
  if (p.illness or 0) >= 2 then
    led.stopCode = 'ill'
    led.sickDays = (led.sickDays or 0) + 1
    local st = Week.passNight(led)
    if st ~= 'dead' and (p.illness or 0) >= 2 then
      led.stopReason = L('Вы тяжело больны и лежите. Нужен врач или лекарство.', 'You are seriously ill and stay in bed. See a doctor or take medicine.')
      return 'paused'
    end
    return st
  end

  local wd = V.weekday()
  local Jobs = V.Jobs
  if Jobs and Jobs.current and wd <= 5 and Jobs.current.lastShiftDay ~= V.elapsed then
    V.hour, V.minute = 8, 0
    local t = W.Cities()[Jobs.current.cid]
    if t and #t.cells > 2 and p.cash >= 1 and W.S(V.hero) == Jobs.current.cid then
      p.cash = p.cash - 1; led.transitSpent = led.transitSpent + 1
    end
    led.loadToday = Jobs.current.load
    local worked, status = Jobs.workShift(Week.tempo)
    led.daysWorked = led.daysWorked + (worked or 0)
    if (worked or 0) == 0 then led.loadToday = nil end
    if status == 'event' and Jobs.pendingEvent then
      return 'event'
    elseif type(status) == 'string' then
      led.stopCode = (p.illness or 0) > 0 and 'ill' or 'exhausted'
      led.stopReason = status
      p.stress = max(0, (p.stress or 0) - 8)
      return Week.passNight(led)
    end
  elseif V.Trip and V.Trip.away() and V.Trip.cur.f then V.Trip.shift()
  elseif wd >= 6 then
    p.stress = max(0, (p.stress or 0) - 12)
    p.mood = clamp((p.mood or 50) + 6, 0, 100)
  end

  return Week.passNight(led)
end

-- Where to go after time stopped: decisions first, then the report
local function afterTurn(led, showReport)
  Week.lastReport = led; Week.acc = nil; V.busySub = nil
  local p = V.person
  if not p.alive then V.screen = App.screens.bio_end and 'bio_end' or 'week_report'
  elseif V.Biz and V.Biz.pendingEvent then V.screen = 'biz_event'
  elseif V.Social and V.Social.pendingReq then V.screen = 'friend_req'
  elseif V.Scene and V.Scene.q[1] then V.screen = 'scene'
  elseif V.Events and V.Events.pending then V.screen = 'world_event'
  elseif V.Story and V.Story.pending then V.screen = 'story'
  elseif showReport then V.screen = 'week_report'
  else
    local function d(now, was) local x = round(now - (was or now)); return (x >= 0 and '+' or '') .. x end
    V.err = led.diary or V.weekdays()[V.weekday()] .. ' ' .. V.stamp(0):sub(1, 5) .. ': ' .. L('деньги ','cash ') .. d(p.cash, led.startCash)
      .. L(' · бодрость ',' · energy ') .. d(p.energy, led.startEnergy) .. L(' · сытость ',' · food ') .. d(p.satiety, led.startSatiety)
      .. (led.daysWorked > 0 and L(' · смена отработана',' · shift done') or '')
    if V.screen == 'shift_event' or V.screen == 'week_report' then V.screen = W.S(V.hero) and 'place' or 'map' end
  end
end

Week.afterTurn, Week.newLedger = afterTurn, freshLedger

function Week.resolveShiftChoice(choiceFn)
  App.tx(function()
    if choiceFn then choiceFn() end
    local led = Week.acc or freshLedger(V.person)
    Week.acc = led
    local res = Week.passNight(led)
    if res == 'paused' or res == 'dead' then afterTurn(led, true); return end
    if Week.remainingDays > 0 then Week.advanceTurn() else afterTurn(led, led.daysLived > 1) end
  end)
end

-- Live `forcedDays` (1 / 7 / 30), or the days left after a pause
function Week.advanceTurn(forcedDays)
  local p = V.person
  if not p then return end
  if not p.alive then Week.die(); return end
  if V.Jobs and V.Jobs.pendingEvent then V.screen = 'shift_event'; return end
  if V.Biz and V.Biz.pendingEvent then V.screen = 'biz_event'; return end
  if V.Social and V.Social.pendingReq then V.screen = 'friend_req'; return end
  if V.Scene and V.Scene.q[1] then V.screen = 'scene'; return end

  App.tx(function()
    local hasJob = (V.Jobs and V.Jobs.current ~= nil) or (V.Politics and V.Politics.mayorCid > 0) or (V.Biz and #V.Biz.firms > 0)
    local targetDays = forcedDays or (Week.remainingDays > 0 and Week.remainingDays) or (hasJob and 7 or 1)
    local led = Week.acc or freshLedger(p)
    Week.acc = led
    V.weekTempo = Week.tempo
    V.cancel = nil

    for d = 1, targetDays do
      V.busySub = L('день ','day ') .. d .. L(' из ',' of ') .. targetDays
      V.pause(6)
      local res = Week.stepOneDay(led)
      if res == 'event' then
        if targetDays >= 20 and V.Jobs and V.Jobs.pendingEvent then
          V.Jobs.pendingEvent.opts[3][2]() -- fast-forward: politely decline and go home on time
          res = Week.passNight(led)
        else
          Week.remainingDays = targetDays - d
          V.screen = 'shift_event'
          return
        end
      end
      local pend = (V.Biz and V.Biz.pendingEvent) or (V.Social and V.Social.pendingReq)
        or (V.Scene and V.Scene.q[1]) or (V.Events and V.Events.pending) or (V.Story and V.Story.pending)
      if res == 'paused' or res == 'dead' or pend then
        Week.remainingDays = p.alive and max(0, targetDays - d) or 0
        afterTurn(led, true)
        return
      end
      if V.cancel then
        V.cancel = nil
        Week.remainingDays = 0
        if d < targetDays then led.note = L('Остановлено вами.', 'Stopped by you.') end
        afterTurn(led, true)
        return
      end
    end
    Week.remainingDays = 0
    afterTurn(led, targetDays > 1 or led.daysLived > 1)
  end)
end

function Week.pendingAny() return V.Jobs.pendingEvent or V.Biz and V.Biz.pendingEvent or V.Social and V.Social.pendingReq or V.Scene and V.Scene.q[1] or V.EduLaw and (V.EduLaw.prisonDays or 0) > 0 end

-- UI: Shift Choice Modal, My Week Planner, and One-Page Weekly Report
local function drawShiftEvent()
  local ev = V.Jobs and V.Jobs.pendingEvent
  if not ev then V.screen = 'place'; return end
  V.header(ev.title)
  local y = V.wrap(ev.desc, 82, 442, 26)
  for i, opt in ipairs(ev.opts) do
    V.btn(8, max(250, y + 20) + (i - 1) * 76, 464, 68, opt[1], function()
      Week.resolveShiftChoice(opt[2])
    end)
  end
end

-- Diagnose current organism / exhaustion bottleneck & return clear explanation + 1-tap action!
function Week.diagnose(p, r)
  local shKind, shName, shGain = Week.shelterInfo(p)
  local shiftCost = Week.shiftEnergyCost()
  local cid = W.S(V.hero)

  -- 1. Illness (Mild or Severe)
  if (p.illness or 0) >= 1 or (r and r.stopCode == 'ill') then
    local hasMed = (p.meds or 0) > 0
    return {
      title = L('НУЖНО ЛЕЧЕНИЕ: ', 'TREATMENT NEEDED: ') .. Hero.illName(p.illness),
      body = L('Болезнь отнимает здоровье и силы. Сама она проходит плохо: нужен врач или лекарство.',
               'Illness drains health and doubles fatigue. Food or bars will not cure it — visit a hospital doctor or take medicine!'),
      btn = hasMed and L('Принять лекарство', 'Take medicine')
        or L('К врачу', 'See a doctor'),
      act = function()
        if hasMed then
          App.tx(function() p.meds = p.meds - 1; p.illness = max(0, (p.illness or 1) - 1); Hero.heal(p, 8) end)
        else
          V.screen = 'clinic'
        end
      end
    }
  end

  -- 2. Exhaustion / Low Energy caused by NO HOUSING (sleeping on the street +24 vs shift -40..-56!)
  if shKind == 'open' and (shiftCost > shGain or p.energy < 50 or (r and r.stopCode == 'exhausted')) then
    return {
      title = L('ПРИЧИНА ИСТОЩЕНИЯ: НЕТ ЖИЛЬЯ!', 'EXHAUSTION CAUSE: SLEEPING OUTDOORS!'),
      body = L('Вы спите на улице: за ночь возвращается только 24 бодрости, а смена отнимает ' .. max(32, shiftCost) .. '. Нужна крыша.',
               'Food restores satiety, but ENERGY comes from sleep! Sleeping outdoors gives only +24 energy vs ' .. max(32, shiftCost) .. ' needed per shift. Rent a room or dorm!'),
      btn = cid and L('Найти жильё', 'Find a room') or L('Открыть карту', 'Open the map'),
      act = V.go(cid and 'housing' or 'map'),
    }
  end

  -- 3. Exhaustion caused by heavy/overtime workload or temporary low stamina
  if (r and r.stopCode == 'exhausted') or p.energy < 40 or (shiftCost > 0 and shiftCost > shGain) then
    local isHard = (Week.tempo == 'hard')
    return {
      title = isHard and L('ИСТОЩЕНИЕ: СЛИШКОМ ТЯЖЁЛЫЙ ТЕМП!', 'EXHAUSTED: OVERTIME OVERLOAD!')
        or L('ФИЗИЧЕСКАЯ УСТАЛОСТЬ (МАЛО БОДРОСТИ)', 'LOW ENERGY — REST NEEDED'),
      body = isHard
        and L('Сверхурочная смена отнимает ' .. shiftCost .. ' бодрости, а сон возвращает ' .. shGain .. '. Так долго не протянуть.',
              'Overtime burns ' .. shiftCost .. ' energy/day while sleep restores +' .. shGain .. '. Switch to Normal tempo and rest!')
        or L('Бодрость на исходе: ' .. p.energy .. ' из 100. Поможет только сон, лучше всего день без смены.',
              'Energy is low (' .. p.energy .. '/100). Sleep under a roof without working to restore full stamina.'),
      btn = isHard and L('Сбавить темп и выспаться', 'Slow down and sleep')
        or L('День отдыха', 'A day of rest'),
      act = function()
        App.tx(function()
          Week.tempo = 'normal'; V.weekTempo = 'normal'
          Week.restDay()
        end)
      end
    }
  end

  -- 4. Hunger / Starvation (`satiety < 38`)
  if p.satiety < 38 then
    return {
      title = L('НЕДОЕДАНИЕ РЕЖЕТ СИЛЫ И ЗДОРОВЬЕ!', 'HUNGER IS DRAINING YOUR STRENGTH!'),
      body = L('Сытость ' .. p.satiety .. ' из 100. Голодный плохо спит и теряет здоровье.',
               'Satiety dropped to ' .. p.satiety .. '/100! Hunger cuts sleep recovery by 35% and hurts health. Eat at a cafe or raise your food budget!'),
      btn = (cid and p.cash >= V.Civic.at(2)) and L('Пообедать в столовой · 45 мин, ', 'Eat at the canteen · 45 min, ') .. V.dollars(V.Civic.at(2))
        or L('Изменить план еды', 'Change the food plan'),
      act = function()
        if cid and p.cash >= V.Civic.at(2) then
          if Week.spend(45) then App.tx(function() p.cash = p.cash - V.Civic.at(2); p.satiety = clamp(p.satiety + 42, 0, 100); p.mood = clamp((p.mood or 60) + 5, 0, 100) end) end
        else
          Week.foodPlan = max(4, Week.foodPlan); V.screen = 'week_plan'
        end
      end
    }
  end

  -- 5. High Stress / Burnout (`stress >= 58`)
  if (p.stress or 0) >= 58 then
    return {
      title = L('ВЫСОКОЕ НАПРЯЖЕНИЕ / ВЫГОРАНИЕ (' .. (p.stress or 0) .. '/100)', 'HIGH STRESS / BURNOUT (' .. (p.stress or 0) .. '/100)'),
      body = L('Нервы на пределе: после 70 навыки растут вдвое медленнее. Помогут парк, бар или выходные.',
               'High stress halves skill growth at 70+! Unwind at the town park, a bar or a restaurant.'),
      btn = L('Как успокоить нервы', 'How to calm down'),
      act = V.go('nerves'),
    }
  end

  -- 6. All vitals healthy!
  return {
    title = L('САМОЧУВСТВИЕ В НОРМЕ — МОЖНО ДЕЙСТВОВАТЬ', 'ALL VITALS HEALTHY & BALANCED'),
    body = L('Ночлег (' .. shName .. ', +' .. shGain .. ' сил) и еда покрывают нагрузку. Памятка: Бодрость = сон в жилье · Сытость = еда · Стресс = парк/бар · Болезнь = врач.',
             'Sleep (' .. shName .. ', +' .. shGain .. ' en) and food cover your workload. Energy=sleep, Food=cafe, Stress=park/bar, Illness=clinic.'),
    btn = nil,
    act = nil,
  }
end

-- Expected change of energy over a working day with the current bed, pace and food
function Week.balance(p)
  local _, name, gain = Week.shelterInfo(p)
  local cost = Week.shiftEnergyCost()
  if p.satiety < 25 then gain = fl(gain * 0.65) end
  return gain - cost, name, gain, cost
end

local function drawWeekPlan()
  local p = V.person
  V.header(L('План недели', 'Week plan'))
  local j = V.Jobs and V.Jobs.current
  local wkEarn = (j and j.weeklyPay or 0) + (V.Politics and V.Politics.mayorSalary and V.Politics.mayorSalary() or 0)
  local wkRent = (V.Items and V.Items.lease and V.Items.lease.weekly) or 0
  local wkFood = round(Week.foodCost(Week.foodPlan) * 7)
  local debt = 0
  for _, l in ipairs(V.EduLaw and V.EduLaw.loans or {}) do if l.principal > 0 then debt = debt + l.weeklyPay end end
  local net = wkEarn - wkRent - wkFood - debt
  V.bold(16, 76, L('За неделю: ','A week: ') .. (net >= 0 and '+' or '') .. V.dollars(net), 448, 24)
  V.text(16, 110, L('жалованье ','wages ') .. V.dollars(wkEarn) .. L(' · жильё ',' · rent ') .. V.dollars(wkRent) .. L(' · еда ',' · food ') .. V.dollars(wkFood) .. (debt > 0 and (L(' · кредит ',' · loan ') .. V.dollars(debt)) or ''), 448, 17)

  local function row(y, title, opts, cur, set)
    V.bold(16, y, title, 448, 18)
    for i, o in ipairs(opts) do
      local x = 8 + (i - 1) * 157
      V.btn(x, y + 26, 150, 60, o[2], function() set(o[1]) end)
      if o[1] == cur then V.box(x + 3, y + 29, 144, 54); V.ink(x + 6, y + 78, 138, 5) end
    end
  end
  row(146, L('Как работать','Work pace'), { { 'mentor', L('Учиться','Learn') }, { 'normal', L('Обычно','Normal') }, { 'hard', L('Сверхурочно','Overtime') } }, Week.tempo, function(v) Week.tempo = v; V.dirty = true end)
  V.text(16, 236, Week.tempo == 'mentor' and L('навык растёт быстрее, жалованье -10%','skill grows faster, pay -10%') or Week.tempo == 'hard' and L('жалованье +15%, устаёте сильнее','pay +15%, much more tiring') or L('обычное жалованье и усталость','usual pay and fatigue'), 448, 17)
  V.bold(16, 268, L('Стол', 'The table'), 448, 18)
  V.btn(8, 294, 464, 60, V.Feast.name(Week.foodPlan) .. ' · ' .. V.dollars(wkFood) .. L(' в неделю  ›', ' a week  ›'), V.go('table'))

  local bal, shName, gain, cost = Week.balance(p)
  V.line(14, 368, 466, 368)
  V.bold(16, 378, L('Хватит ли сил','Will your strength last') .. ': ' .. (bal >= 0 and L('да','yes') or L('нет','no')), 448, 20)
  local msg = L('Ночлег: ','Bed: ') .. shName .. L(', сон даёт +',', sleep gives +') .. gain .. (cost > 0 and (L(', смена забирает ',', a shift takes ') .. cost) or '') .. '. '
  if bal < 0 then msg = msg .. (gain <= 24 and L('Сначала найдите крышу над головой.','Find a roof first.') or L('Сбавьте темп.','Slow down.')) end
  V.wrap(msg, 408, 444, 25, 3)

  local left = Week.remainingDays
  if left > 0 then
    V.btn(8, 490, 464, 58, L('Дожить прерванные дни: ','Live the paused days: ') .. left, function() Week.advanceTurn(left) end)
  end
  V.btn(8, 556, 228, 64, L('Неделя','One week'), function() Week.advanceTurn(7) end)
  V.btn(244, 556, 228, 64, L('Месяц','One month'), function()
    V.confirm(L('Прожить 30 дней подряд?', 'Live 30 days in a row?'), L('Вы будете жить по этому плану. Время остановится само, если случится важное: болезнь, долг, письмо, решение на работе.', 'You will live by this plan. Time stops by itself when something important happens: illness, debt, a letter, a decision at work.'), function() Week.advanceTurn(30) end, L('Прожить месяц','Live a month'))
  end)
  V.bottom(V.go('deals'))
end

local function drawWeekReport()
  local r = Week.lastReport; local p = V.person
  if not r then V.screen = 'deals'; return end
  r.seen = true
  V.header(L('Итог: ', 'Result: ') .. r.daysLived .. L(' дн.', ' d'), V.weekdays()[V.weekday()] .. ' ' .. V.stamp(0))
  local y = 78
  if r.stopReason then y = V.wrap(r.stopReason, y, 444, 28, 4) + 6; V.line(14, y, 466, y); y = y + 8
  elseif r.note then y = V.wrap(r.note, y, 444, 26, 2) + 6 end

  if V.Habit and not r.usual then r.usual = V.Habit.line() or '' end
  if (r.usual or '') ~= '' then y = V.wrap(r.usual, y, 444, 22, 4) + 6; V.line(14, y, 466, y); y = y + 8 end
  local net = p.cash - (r.startCash or p.cash)
  V.bold(16, y, V.dollars(p.cash) .. '  (' .. (net >= 0 and '+' or '') .. V.dollars(net) .. ')', 448, 26)
  y = y + 38
  local parts = {}
  if r.daysWorked > 0 then parts[#parts + 1] = L('смен: ','shifts: ') .. r.daysWorked end
  if r.earned > 0 then parts[#parts + 1] = L('получено ','earned ') .. V.dollars(r.earned) end
  if (r.bizProfit or 0) ~= 0 then parts[#parts + 1] = L('своё дело ','business ') .. V.dollars(r.bizProfit) end
  if r.foodSpent + r.transitSpent > 0 then parts[#parts + 1] = L('еда и дорога ','food and fares ') .. V.dollars(r.foodSpent + r.transitSpent) end
  if r.rentAccrued >= 1 then parts[#parts + 1] = L('жильё ','rent ') .. V.dollars(round(r.rentAccrued)) end
  if (r.family or 0) ~= 0 then parts[#parts + 1] = L('семья ','family ') .. (r.family > 0 and '+' or '') .. V.dollars(r.family) end
  if (r.tax or 0) > 0 then parts[#parts + 1] = L('налоги ','taxes ') .. V.dollars(r.tax) end
  if #parts > 0 then y = V.wrap(table.concat(parts, ' · '), y, 444, 25, 3) + 6 end
  if r.craftId then
    local d = Hero.craftLevel(p, r.craftId) - (r.startCraft or 0)
    if d > 0 then V.text(16, y, Hero.craftName(r.craftId) .. ' +' .. d .. ' (' .. Hero.craftLevel(p, r.craftId) .. '/100)', 448, 19); y = y + 30 end
  end

  -- before → after, one line per need
  local function need(label, now, was, bad)
    V.text(16, y, label, 130, 20)
    V.box(150, y + 4, 180, 16)
    local f = clamp(round(176 * now / 100), 0, 176)
    if f > 0 then V.ink(152, y + 6, f, 12) end
    local d = round(now - (was or now))
    V.bold(340, y, round(now) .. (d ~= 0 and ('  ' .. (d > 0 and '+' or '') .. d) or '') .. (bad and '  !' or ''), 126, 19)
    y = y + 32
  end
  y = y + 4
  need(L('Здоровье','Health'), p.health, r.startHealth, p.health < 35)
  need(L('Бодрость','Energy'), p.energy, r.startEnergy, p.energy < 25)
  need(L('Сытость','Food'), p.satiety, r.startSatiety, p.satiety < 35)
  need(L('Нервы','Stress'), p.stress or 0, r.startStress, (p.stress or 0) >= 60)

  if r.diary and y < 420 then y = V.wrap(L('Из дневника: ','From the diary: ') .. r.diary, y + 6, 444, 23, 4) end
  local diag = Week.diagnose(p, r)
  if diag.btn and diag.act and p.alive then
    y = V.wrap(diag.body, y + 8, 444, 23, 4) + 8
    V.btn(8, min(y, 560), 464, 60, diag.btn, diag.act)
  elseif V.Facts and y < 510 then V.line(14, y + 14, 466, y + 14); V.wrap(V.Owner.news() or V.Alive.news() or L('А знаете ли вы? ','Did you know? ') .. V.Facts.line(), y + 24, 444, 24, 4) end
  if Week.remainingDays > 0 and p.alive then
    V.btn(8, 640, 464, 58, L('Жить дальше, осталось дней: ','Carry on, days left: ') .. Week.remainingDays, function() Week.advanceTurn(Week.remainingDays) end)
  end
  V.bottom(function() V.UI.resume() end, L('Закрыть','Close'))
end

function Week.pack()
  return table.concat({Week.tempo, Week.foodPlan, Week.remainingDays}, ':')
end
function Week.reset() Week.tempo, Week.foodPlan, Week.remainingDays, Week.acc, Week.lastReport = 'normal', 4, 0, nil, nil; V.weekTempo = 'normal' end

function Week.unpack(raw)
  Week.reset()
  if not raw or raw == '' then return end
  local tm, fp, rd = raw:match('^([^:]+):(%d+):(%d+)$')
  if tm then Week.tempo = tm; Week.foodPlan = tonumber(fp) or 4; Week.remainingDays = tonumber(rd) or 0; V.weekTempo = tm end
end

V.Week = Week
App.reg('time_week', {
  advanceTurn = Week.advanceTurn,
  stepOneDay = Week.stepOneDay,
  pack = Week.pack,
  unpack = Week.unpack,
  deal_cards = function(cards)
    cards[#cards + 1] = { L('План недели: темп и еда','Week plan: pace and food'), V.go('week_plan') }
    if Week.lastReport then cards[#cards + 1] = { L('Последний итог','Last result'), V.go('week_report') } end
  end,
  screens = {
    shift_event = drawShiftEvent,
    week_plan = drawWeekPlan,
    week_report = drawWeekReport,
  },
})
