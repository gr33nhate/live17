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

local function freshLedger(p)
  return {
    startCash = p.cash, earned = 0, bizProfit = 0, bizDivs = 0,
    foodSpent = 0, rentAccrued = 0, transitSpent = 0,
    daysWorked = 0, daysLived = 0, stopReason = nil, seen = false,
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

  local shelter = (cid and (p.housing == 'relatives' or p.housing == 'rent' or p.housing == 'own'))
    and ((Items and Items.lease and Items.lease.kind == 'dorm') and 'dorm' or 'home')
    or p.tent and 'tent' or 'open'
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
    led.stopReason = L('Обострение болезни — требуется врач или покой!', 'Severe illness — doctor or rest needed!')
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
      led.stopReason = status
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
      if d % 10 == 0 then V.pause(6) end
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
    Week.lastReport = led; Week.acc = nil
    if V.Biz and V.Biz.pendingEvent then V.screen = 'biz_event'
    elseif V.Social and V.Social.pendingReq then V.screen = 'friend_req'
    elseif targetDays > 1 then V.screen = 'week_report' end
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

local function drawWeekPlan()
  local p = V.person
  V.header(L('Моя неделя и бюджет', 'My Week & Budget'))
  local wkEarn = (V.Jobs and V.Jobs.current and V.Jobs.current.weeklyPay or 0)
    + (V.Politics and V.Politics.mayorSalary and V.Politics.mayorSalary() or 0)
  local wkRent = (V.Items and V.Items.lease and V.Items.lease.weekly) or 0
  local wkFood = Week.foodPlan * 7
  local netWk = wkEarn - wkRent - wkFood
  V.info(0, L('Наличные: ','Cash: ') .. V.dollars(p.cash) .. L('   ·   Напряжение: ','   ·   Stress: ') .. (p.stress or 0) .. '/100')
  V.card(8, 108, 464, 72)
  V.bold(16, 116, L('Баланс за 7 дней: ','7-day net: ') .. (netWk >= 0 and '+' or '') .. V.dollars(netWk) .. L('/нед','/wk'), 444, 19)
  V.text(16, 146, L('Доход +$','Pay +$') .. wkEarn .. L('  ·  Жильё -$','  ·  Rent -$') .. wkRent .. L('  ·  Еда -$','  ·  Food -$') .. wkFood, 444, 17)

  V.btn(8, 194, 464, 58, L('Темп смен: ', 'Work tempo: ') .. (Week.tempo == 'normal' and L('Обычный','Normal') or Week.tempo == 'mentor' and L('Учиться у мастера (+навык)','Learn from master (+skill)') or L('Сверхурочный (+15% $, усталость)','Overtime (+15% $, stress)')), function()
    Week.tempo = Week.tempo == 'normal' and 'mentor' or Week.tempo == 'mentor' and 'hard' or 'normal'
  end)
  V.btn(8, 260, 464, 58, L('Питание: $', 'Food plan: $') .. Week.foodPlan .. L('/день ($','/d ($') .. wkFood .. L('/нед)','/wk)'), function()
    Week.foodPlan = Week.foodPlan == 2 and 4 or Week.foodPlan == 4 and 7 or 2
  end)
  if Week.remainingDays > 0 then
    V.info(6, L('Незавершённая неделя: осталось дней — ', 'Paused week: remaining days — ') .. Week.remainingDays)
  end
  V.btn(8, 492, 464, 62, L('Промотать месяц (30 дней по плану)  >>','Fast-forward 1 Month (30 days)  >>'), function()
    Week.advanceTurn(30)
  end)
  V.btn(8, 562, 464, 68, (V.Jobs and V.Jobs.current) and L('Прожить неделю (7 дн.)  >','Run Week (7d)  >') or L('Закончить день (До утра)  >','End Day (Until dawn)  >'), function()
    Week.advanceTurn()
  end)
  V.bottom(V.go('deals'))
end

local function drawWeekReport()
  local r = Week.lastReport; local p = V.person
  if not r then V.screen = 'deals'; return end
  r.seen = true
  V.header(L('Итог периода · ', 'Period Summary · ') .. V.stamp(0))
  local bizLine = ((r.bizProfit or 0) >= 0 and '+' or '') .. V.dollars(r.bizProfit or 0)
    .. ((r.bizDivs or 0) > 0 and (L(' (на руки +',' (div +') .. V.dollars(r.bizDivs) .. ')') or '')
  local rows = {
    { L('Прожито дней / смен','Days lived / shifts'), r.daysLived .. ' / ' .. r.daysWorked },
    { L('Зарплата и посты','Wages & office'), '+' .. V.dollars(r.earned) },
    { L('Прибыль моего дела','Business profit'), bizLine },
    { L('Питание и проезд','Food & commute'), '-' .. V.dollars(r.foodSpent + r.transitSpent) },
    { L('Начислено аренды','Rent accrued'), V.dollars(round(r.rentAccrued)) },
    { L('Кошелёк сейчас','Wallet now'), V.dollars(p.cash) .. ' (' .. (p.cash >= r.startCash and '+' or '') .. V.dollars(p.cash - r.startCash) .. ')' },
    { L('Здоровье / Бодрость','Health / Energy'), p.health .. ' / ' .. p.energy },
  }
  for i, rw in ipairs(rows) do
    local y = 74 + (i - 1) * 52
    V.text(16, y, rw[1], 246, 19); V.bold(266, y, rw[2], 198, 19, true)
    V.line(14, y + 40, 466, y + 40)
  end
  if r.stopReason then
    V.wrap(L('Остановка: ','Paused: ') .. r.stopReason, 448, 444, 24)
  end
  if Week.remainingDays > 0 and p.alive then
    V.btn(8, 566, 464, 66, L('Продолжить оставшиеся дни (','Resume remaining days (') .. Week.remainingDays .. ')', function()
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
