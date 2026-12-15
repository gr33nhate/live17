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
  if cid and (p.housing == 'relatives' or p.housing == 'rent' or p.housing == 'own') then
    if Items and Items.lease and Items.lease.kind == 'dorm' then
      return 'dorm', L('Общежитие','Dormitory'), App.cfg.sleepDorm
    end
    local nm = p.housing == 'own' and L('Свой дом','Own home')
      or p.housing == 'relatives' and L('У родных','Relatives')
      or L('Съёмная комната','Rented room')
    return 'home', nm, App.cfg.sleepHome
  elseif p.tent then
    return 'tent', L('Палатка','Tent'), App.cfg.sleepTent
  end
  return 'open', L('УЛИЦА (нет жилья!)','OUTDOORS (no room!)'), App.cfg.sleepOpen
end

function Week.shiftEnergyCost()
  local j = V.Jobs and V.Jobs.current
  if not j then return 0 end
  local ePerHour = (j.load == 1 and 3 or j.load == 2 and 5 or 7) + (Week.tempo == 'hard' and 2 or 0)
  return ePerHour * 8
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

-- Complete Evening + Calendar Rollover + 7-day Pay Cycle for the current day
function Week.finishDayEvening(led)
  local p = V.person
  if not p or not p.alive then return 'dead' end
  led = led or Week.acc or freshLedger(p)
  local Jobs = V.Jobs

  App.emit('day_step', p, led)

  -- 3. EVENING: Food plan + Shelter + Rent accrual + Overnight sleep
  local cid = W.S(V.hero)
  if (p.rations or 0) > 0 then
    p.rations = p.rations - 1
    p.satiety = clamp(p.satiety + 40, 0, 100)
  elseif cid and p.cash >= Week.foodPlan then
    p.cash = p.cash - Week.foodPlan
    led.foodSpent = led.foodSpent + Week.foodPlan
    p.satiety = clamp(p.satiety + 30 + Week.foodPlan * 4, 0, 100)
    if Week.foodPlan >= 7 then p.mood = clamp(p.mood + 5, 0, 100) end
  else
    p.satiety = max(0, p.satiety - 30)
    if p.satiety == 0 then
      p.health = max(0, p.health - 6)
      led.stopReason = L('Нехватка еды и денег!', 'Out of food and money!')
    end
  end

  local Items = V.Items
  if Items and Items.lease then
    local nightly = (Items.lease.weekly or 8) / 7.0
    Items.accrueRentNight()
    led.rentAccrued = led.rentAccrued + nightly
  end

  local shelter = Week.shelterInfo(p)
  Hero.sleepNight(p, shelter, true)

  local nd, nm, ny = V.future(1)
  local oldY = V.year
  V.day = nd; V.date(nm); V.year = ny; V.elapsed = (V.elapsed or 0) + 1; V.hour = 8
  led.daysLived = led.daysLived + 1

  if V.current() == (p.m or 7) and V.day == (p.day or 1) then
    p.age = Hero.age(p)
  end
  if V.year > oldY then
    App.emit('year_end', V.year)
  end

  if Jobs and Jobs.current and ((V.elapsed - Jobs.current.hireDay) % 7 == 0) then
    local pay = Jobs.closePayWeek()
    led.earned = led.earned + pay
    if Items and Items.lease then Items.settleAccruedRent() end
    App.emit('week_end', p, led)
  elseif not (Jobs and Jobs.current) and (V.elapsed % 7 == 0) then
    App.emit('week_end', p, led)
  end

  if Store then
    Store.pushPagedEntry(V.logbook, 'logPages', 'lg',
      string.format('%s · %s · $%d · Зд %d Эн %d', V.stamp(0), W.shortPlace(V.hero), p.cash, p.health, p.energy))
  end

  if not p.alive then led.stopReason = L('Жизнь героя оборвалась.', 'The hero passed away.'); return 'dead' end
  if led.stopReason then return 'paused' end
  return 'ok'
end

-- Simulate exactly ONE calendar day (Morning -> Day -> Evening -> End-of-Cycle)
function Week.stepOneDay(led)
  local p = V.person
  if not p or not p.alive then return 'dead' end
  led = led or freshLedger(p)
  V.hour = 8; V.minute = 0

  App.emit('morning', p, led)
  if (p.illness or 0) >= 2 then
    led.stopCode = 'ill'
    led.stopReason = L('Обострение болезни — требуется врач или лекарство!', 'Severe illness — doctor or medicine needed!')
    return 'paused'
  end

  local wd = V.weekday()
  local Jobs = V.Jobs
  if Jobs and Jobs.current and wd <= 5 then
    local t = W.Cities()[Jobs.current.cid]
    if t and #t.cells > 2 and p.cash >= 1 then
      p.cash = p.cash - 1; led.transitSpent = led.transitSpent + 1
    end
    local worked, status = Jobs.workShift(Week.tempo)
    led.daysWorked = led.daysWorked + (worked or 0)
    if status == 'event' and Jobs.pendingEvent then
      return 'event'
    elseif type(status) == 'string' then
      -- Hero missed the shift due to exhaustion, cough, or absence:
      -- complete evening meal & overnight sleep so they actually rest instead of looping at 08:00 AM!
      led.stopCode = (p.illness or 0) > 0 and 'ill' or 'exhausted'
      led.stopReason = status
      p.stress = max(0, (p.stress or 0) - 8)
      Week.finishDayEvening(led)
      return 'paused'
    end
  elseif wd >= 6 then
    p.stress = max(0, (p.stress or 0) - 12)
    p.mood = clamp((p.mood or 50) + 6, 0, 100)
  end

  return Week.finishDayEvening(led)
end

function Week.resolveShiftChoice(choiceFn)
  App.tx(function()
    if choiceFn then choiceFn() end
    local led = Week.acc or freshLedger(V.person)
    Week.acc = led
    local res = Week.finishDayEvening(led)
    if res == 'paused' or res == 'dead' then
      Week.lastReport = led; Week.acc = nil
      V.screen = 'week_report'
      return
    end
    if Week.remainingDays > 0 then
      Week.advanceTurn()
    else
      Week.lastReport = led; Week.acc = nil
      V.screen = 'week_report'
    end
  end)
end

-- Context Turn Entry: runs `forcedDays` (e.g. 30 for Month!) or remaining paused days or 7-day week / 1 day
function Week.advanceTurn(forcedDays)
  local p = V.person
  if not p or not p.alive then return end
  if V.Jobs and V.Jobs.pendingEvent then V.screen = 'shift_event'; return end
  if V.Biz and V.Biz.pendingEvent then V.screen = 'biz_event'; return end

  App.tx(function()
    local hasJob = (V.Jobs and V.Jobs.current ~= nil) or (V.Politics and V.Politics.mayorCid > 0) or (V.Biz and #V.Biz.firms > 0)
    local targetDays = forcedDays or (Week.remainingDays > 0 and Week.remainingDays) or (hasJob and 7 or 1)
    local led = Week.acc or freshLedger(p)
    Week.acc = led
    V.weekTempo = Week.tempo

    for d = 1, targetDays do
      V.busySub = L('День ','Day ') .. d .. '/' .. targetDays
      if d % 7 == 0 then V.pause(6) end
      -- During 30-day fast-forward, auto-resolve routine Wednesday 1h overtime so month doesn't nag every week!
      local res = Week.stepOneDay(led)
      if res == 'event' then
        if targetDays >= 20 and V.Jobs and V.Jobs.pendingEvent then
          V.Jobs.pendingEvent.opts[3][2]() -- Leave on time so evening study isn't missed!
          res = Week.finishDayEvening(led)
        else
          Week.remainingDays = targetDays - d
          V.screen = 'shift_event'
          return
        end
      end
      if res == 'paused' or res == 'dead' then
        Week.remainingDays = max(0, targetDays - d)
        Week.lastReport = led; Week.acc = nil
        V.screen = (V.Biz and V.Biz.pendingEvent) and 'biz_event'
          or (V.Social and V.Social.pendingReq) and 'friend_req'
          or 'week_report'
        return
      end
    end
    Week.remainingDays = 0
    V.busySub = nil
    Week.lastReport = led; Week.acc = nil
    if V.Biz and V.Biz.pendingEvent then V.screen = 'biz_event'
    elseif V.Social and V.Social.pendingReq then V.screen = 'friend_req'
    elseif targetDays > 1 or led.stopReason then V.screen = 'week_report' end
  end)
end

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
      body = L('Болезнь отнимает здоровье и удваивает усталость на шагах и сменах. Еда и тусовки болезнь не снимут — идите к врачу в больницу или примите лекарство!',
               'Illness drains health and doubles fatigue. Food or bars will not cure it — visit a hospital doctor or take medicine!'),
      btn = hasMed and L('Принять лекарство из сумки (+10 зд.)', 'Take medicine from bag (+10 hp)')
        or L('Идти к врачу (поиск больницы) >', 'See a doctor (Hospital) >'),
      act = function()
        if hasMed then
          App.tx(function() p.meds = p.meds - 1; p.illness = max(0, (p.illness or 1) - 1); p.health = clamp(p.health + 10, 1, 100) end)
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
      body = L('Еда даёт сытость, а БОДРОСТЬ восстанавливает только сон! На улице вы получаете лишь +24 сил за ночь, а смена тратит ' .. max(32, shiftCost) .. '. Снимите комнату или общежитие!',
               'Food restores satiety, but ENERGY comes from sleep! Sleeping outdoors gives only +24 energy vs ' .. max(32, shiftCost) .. ' needed per shift. Rent a room or dorm!'),
      btn = cid and L('Снять общежитие / комнату (+60..75 сил) >', 'Rent dorm / room (+60..75 en) >') or L('Перейти на карту к городу >', 'Open Map >'),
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
        and L('Сверхурочный темп тратит ' .. shiftCost .. ' сил в день, а ночной сон (' .. shName .. ') возвращает +' .. shGain .. '. Переключите темп на «Обычный» и отоспитесь!',
              'Overtime burns ' .. shiftCost .. ' energy/day while sleep restores +' .. shGain .. '. Switch to Normal tempo and rest!')
        or L('Силы на исходе (' .. p.energy .. '/100). Бар здесь не поможет — чтобы вернуть бодрость для работы, нужно просто выспаться дома без смены.',
              'Energy is low (' .. p.energy .. '/100). Sleep under a roof without working to restore full stamina.'),
      btn = isHard and L('Темп «Обычный» и спать до утра', 'Normal tempo & sleep till dawn')
        or L('День отдыха: выспаться (+' .. shGain .. ' сил)', 'Rest 1 day & sleep (+' .. shGain .. ' en)'),
      act = function()
        App.tx(function()
          Week.tempo = 'normal'; V.weekTempo = 'normal'
          if p.cash >= 2 and p.satiety < 80 then p.cash = p.cash - 2; p.satiety = clamp(p.satiety + 35, 0, 100) end
          Hero.sleepNight(p, shKind, true)
          local nd, nm, ny = V.future(1); V.day = nd; V.date(nm); V.year = ny; V.elapsed = (V.elapsed or 0) + 1; V.hour = 8
        end)
      end
    }
  end

  -- 4. Hunger / Starvation (`satiety < 38`)
  if p.satiety < 38 then
    return {
      title = L('НЕДОЕДАНИЕ РЕЖЕТ СИЛЫ И ЗДОРОВЬЕ!', 'HUNGER IS DRAINING YOUR STRENGTH!'),
      body = L('Сытость упала до ' .. p.satiety .. '/100! Голодный человек плохо спит (-35% к бодрости) и теряет здоровье. Поешьте в кафе или поднимите бюджет еды до $4/день!',
               'Satiety dropped to ' .. p.satiety .. '/100! Hunger cuts sleep recovery by 35% and hurts health. Eat at a cafe or raise your food budget!'),
      btn = (cid and p.cash >= 2) and L('Пообедать в кафе прямо сейчас ($2 · +42 сыт.)', 'Eat hot meal at cafe ($2 · +42 food)')
        or L('План недели: поднять бюджет еды >', 'Week plan: raise food budget >'),
      act = function()
        if cid and p.cash >= 2 then
          App.tx(function() p.cash = p.cash - 2; p.satiety = clamp(p.satiety + 42, 0, 100); p.mood = clamp((p.mood or 60) + 5, 0, 100) end)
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
      body = L('От постоянной работы копится стресс: при 70+ навыки растут вдвое медленнее! Вот тут как раз пора отдохнуть душой — сходить в парк (0$), бар ($4) или ресторан.',
               'High stress halves skill growth at 70+! Unwind at the town park ($0), bar ($4), or restaurant.'),
      btn = L('Пойти в город (парк / бар / кафе) >', 'Go out (park / bar / cafe) >'),
      act = V.go('go_walk'),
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

local function drawWeekPlan()
  local p = V.person
  V.header(L('Моя неделя и режим', 'My Week & Regimen'))
  local wkEarn = (V.Jobs and V.Jobs.current and V.Jobs.current.weeklyPay or 0)
    + (V.Politics and V.Politics.mayorSalary and V.Politics.mayorSalary() or 0)
  local wkRent = (V.Items and V.Items.lease and V.Items.lease.weekly) or 0
  local wkFood = Week.foodPlan * 7
  local netWk = wkEarn - wkRent - wkFood
  V.info(0, V.dollars(p.cash) .. L(' · Здор ',' · HP ') .. p.health .. L(' · Бодр ',' · En ') .. p.energy .. L(' · Сыт ',' · Fd ') .. p.satiety .. L(' · Напр ',' · Str ') .. (p.stress or 0))
  V.card(8, 106, 464, 68)
  V.bold(16, 114, L('Бюджет за 7 дней: ','7-day budget: ') .. (netWk >= 0 and '+' or '') .. V.dollars(netWk) .. L('/нед','/wk'), 444, 18)
  V.text(16, 142, L('Доход +$','Pay +$') .. wkEarn .. L('  ·  Жильё -$','  ·  Rent -$') .. wkRent .. L('  ·  Еда -$','  ·  Food -$') .. wkFood, 444, 16)

  V.btn(8, 184, 464, 54, L('Темп смен: ', 'Work tempo: ') .. (Week.tempo == 'normal' and L('Обычный','Normal') or Week.tempo == 'mentor' and L('Учиться у мастера (+навык)','Learn from master (+skill)') or L('Сверхурочный (+15% $, усталость)','Overtime (+15% $, stress)')), function()
    Week.tempo = Week.tempo == 'normal' and 'mentor' or Week.tempo == 'mentor' and 'hard' or 'normal'
  end)
  V.btn(8, 246, 464, 54, L('Питание: $', 'Food plan: $') .. Week.foodPlan .. L('/день ($','/d ($') .. wkFood .. L('/нед · ','/wk · ') .. (Week.foodPlan == 2 and L('скудно','frugal') or Week.foodPlan == 4 and L('сытно','normal') or L('обильно','hearty')) .. ')', function()
    Week.foodPlan = Week.foodPlan == 2 and 4 or Week.foodPlan == 4 and 7 or 2
  end)

  -- Live Organism & Stamina Forecast Card BEFORE running time!
  local shKind, shName, shGain = Week.shelterInfo(p)
  local shCost = Week.shiftEnergyCost()
  V.card(8, 310, 464, 108)
  V.bold(16, 318, L('Прогноз сил и здоровья:', 'Stamina & Health Forecast:'), 444, 17)
  V.text(16, 344, L('Ночлег: ','Shelter: ') .. shName .. ' (+' .. shGain .. L(' сил) · Смена: -',' en) · Shift: -') .. shCost .. L(' сил',' en'), 444, 15)
  local warnTxt = shKind == 'open' and shCost > shGain
    and L('РИСК ИСТОЩЕНИЯ: на улице мало сна (+24)! Снимите жильё перед рабочей неделей.', 'EXHAUSTION RISK: sleeping outdoors (+24) cannot sustain shifts! Rent a room first.')
    or (shCost > shGain) and L('ВНИМАНИЕ: смена тратит больше сил, чем даёт сон — снизьте темп!', 'WARNING: shift burns more energy than sleep restores — lower work tempo!')
    or L('Баланс в норме: ночной сон и питание полностью восстановят силы.', 'Balanced: nightly sleep and meals will keep your stamina full.')
  V.wrap(warnTxt, 368, 416, 18)

  if Week.remainingDays > 0 then
    V.text(16, 430, L('Пауза периода: осталось промотать дней — ', 'Paused turn: remaining days — ') .. Week.remainingDays, 448, 16)
  end
  V.btn(8, 492, 464, 62, L('Промотать месяц (30 дней по плану)  >>','Fast-forward 1 Month (30 days)  >>'), function()
    Week.advanceTurn(30)
  end)
  V.btn(8, 562, 464, 68, (V.Jobs and V.Jobs.current) and L('Прожить неделю (7 дн.)  >','Run Week (7d)  >') or L('Закончить день (До утра)  >','End Day (Until dawn)  >'), function()
    Week.advanceTurn()
  end)
  V.bottom(V.go('deals'))
end

local function fmtDelta(nowV, oldV, invertWarn)
  nowV = round(nowV or 0)
  oldV = round(oldV or nowV)
  local d = nowV - oldV
  if d == 0 then return tostring(nowV) .. ' (=)' end
  return tostring(nowV) .. ' (' .. (d > 0 and '+' or '') .. tostring(d) .. ')'
end

local function drawWeekReport()
  local r = Week.lastReport; local p = V.person
  if not r then V.screen = 'deals'; return end
  r.seen = true
  V.header(L('Итог периода · ', 'Summary · ') .. V.stamp(0) .. ' (' .. r.daysLived .. L(' дн.)',' d)'))

  -- 1. Money & Skill Card
  local netCash = p.cash - (r.startCash or p.cash)
  local bizPart = (r.bizProfit or 0) ~= 0 and (L(' · Дело ',' · Biz ') .. ((r.bizProfit > 0 and '+' or '') .. V.dollars(r.bizProfit))) or ''
  local skillLine = ''
  if r.craftId then
    local nowCr = Hero.craftLevel(p, r.craftId)
    local dCr = nowCr - (r.startCraft or nowCr)
    if dCr > 0 then
      skillLine = ' · ' .. Hero.craftName(r.craftId) .. ' ' .. nowCr .. '/100 (+' .. dCr .. ')'
    end
  end
  V.card(8, 64, 464, 96)
  V.bold(16, 72, L('Кошелёк: ','Wallet: ') .. V.dollars(p.cash) .. ' (' .. (netCash >= 0 and '+' or '') .. V.dollars(netCash) .. ') · ' .. L('Смен: ','Shifts: ') .. r.daysWorked .. skillLine, 444, 16)
  V.text(16, 98, L('Зарплата +','Pay +') .. V.dollars(r.earned) .. bizPart .. L(' · Еда/путь -',' · Food -') .. V.dollars(r.foodSpent + r.transitSpent) .. L(' · Жильё $',' · Rent $') .. round(r.rentAccrued), 444, 15)
  local _, shName, shGain = Week.shelterInfo(p)
  V.text(16, 124, L('Ночлег: ','Shelter: ') .. shName .. ' (+' .. shGain .. L(' сил/ночь)',' en/night)'), 444, 15)

  -- 2. Organism Changes Card (Health, Energy, Satiety, Stress, Illness!)
  V.card(8, 168, 464, 110)
  V.bold(16, 174, L('Организм и изменения за период:', 'Health & Vitals Changes:'), 444, 17)
  V.text(16, 200, L('Здоровье: ','Health: ') .. fmtDelta(p.health, r.startHealth), 220, 16)
  V.text(244, 200, L('Бодрость: ','Energy: ') .. fmtDelta(p.energy, r.startEnergy), 220, 16)
  V.text(16, 226, L('Сытость: ','Food: ') .. fmtDelta(p.satiety, r.startSatiety), 220, 16)
  V.text(244, 226, L('Напряжение: ','Stress: ') .. fmtDelta(p.stress or 0, r.startStress or 0), 220, 16)
  local stopLine = r.stopReason and (L('Пауза: ','Stopped: ') .. r.stopReason) or (L('Болезнь: ','Illness: ') .. Hero.illName(p.illness))
  V.bold(16, 252, stopLine, 444, 15)

  -- 3. Clear Root-Cause Diagnosis & "What should I do?" Card + 1-Tap Action Button!
  local diag = Week.diagnose(p, r)
  V.card(8, 286, 464, 134)
  V.bold(16, 294, diag.title, 444, 16)
  V.wrap(diag.body, 320, 416, 19)

  local yBtn = 428
  if diag.btn and diag.act then
    V.btn(8, yBtn, 464, 58, diag.btn, diag.act)
    yBtn = yBtn + 66
  end

  if Week.remainingDays > 0 and p.alive then
    V.btn(8, max(yBtn, 560), 464, 62, L('Продолжить оставшиеся дни (','Resume remaining days (') .. Week.remainingDays .. ')', function()
      Week.advanceTurn()
    end)
  end
  V.bottom(V.go('place'), L('Дальше','Continue'))
end

function Week.pack()
  return table.concat({Week.tempo, Week.foodPlan, Week.remainingDays}, ':')
end

function Week.unpack(raw)
  if not raw or raw == '' then return end
  local tm, fp, rd = raw:match('^([^:]+):(%d+):(%d+)$')
  if tm then Week.tempo = tm; Week.foodPlan = tonumber(fp) or 4; Week.remainingDays = tonumber(rd) or 0 end
end

V.Week = Week
App.reg('time_week', {
  advanceTurn = Week.advanceTurn,
  stepOneDay = Week.stepOneDay,
  pack = Week.pack,
  unpack = Week.unpack,
  deal_cards = function(cards)
    cards[#cards + 1] = {
      L('План недели (темп, питание $', 'Week plan (tempo, food $') .. Week.foodPlan .. L('/д)', '/d)'),
      V.go('week_plan')
    }
    if Week.lastReport then
      cards[#cards + 1] = { L('Последняя расчётная ведомость', 'Last weekly report'), V.go('week_report') }
    end
  end,
  screens = {
    shift_event = drawShiftEvent,
    week_plan = drawWeekPlan,
    week_report = drawWeekReport,
  },
})
