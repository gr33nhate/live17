-- 09_edu_law.lua: "Where to get treated?" clinic routing, Education ladder, Exact daily-interest Loans, Country Laws, Court/Prison & Final Bio
local V = App.V
local fl, min, max, round, clamp = App.math.fl, App.math.min, App.math.max, App.math.round, App.math.clamp
local L, esc, unesc, roll = V.L, V.esc, V.unesc, V.roll
local W, Civic, Know, Hero, Store = V.World, V.Civic, V.Know, V.Hero, V.Store

local function roundCents(x) return fl(x * 100 + 0.5) / 100 end

local EduLaw = {
  course = nil,     -- { targetEdu, cid, classesNeed, classesDone, missed, sponsored, bondWeeks }
  recovery = nil,   -- { daysLeft, followupDay, cid }
  loans = {},       -- list of { id, country, principal, rate, accruedInt, weeklyPay, nextDueDay, stage, kind }
  legalCase = nil,  -- { country, cid, charge, dueDay, fine, prisonDays, hasLawyer }
  prisonDays = 0,
  bioSaved = false,
}

-- Deterministic per-country legal code (betting rules, court independence, debt arrest)
function EduLaw.countryLaw(countryId)
  countryId = countryId or 1
  local seed = (V.seed or 1) + countryId * 97
  local betRule = (seed % 3) -- 0=allowed, 1=licensed_only, 2=prohibited
  local debtArrest = (seed % 4 == 0) -- Only 1 in 4 countries allows arrest for defying court debt order
  local courtIndep = clamp(4 + (seed % 6) + (V.year >= 1970 and 1 or 0), 2, 10)
  return {
    country = countryId,
    betRule = betRule,
    debtArrest = debtArrest,
    courtIndep = courtIndep,
  }
end

-- ============================================================================
-- 1. "ГДЕ ЛЕЧИТЬСЯ?" (4 Clinic States, Nearest Hospital Comparison, Death Warning, Recovery Plan)
-- ============================================================================
-- States: 'unknown' | 'none' | 'closed' | 'full' | 'open'
function EduLaw.localClinicState(cid)
  local t = W.Cities()[cid]
  if not t or t.ghost then return 'none', L('В поселении нет больницы', 'No clinic in settlement') end
  local known = Know.visited[cid] or Know.get(cid, 'clinic')
  if not known and W.S(V.hero) ~= cid and not V.debug then
    return 'unknown', L('Ещё не выяснил (нужно спросить или позвонить)', 'Not checked yet (ask locals or call)')
  end
  local svc = t.services and t.services[3]
  if not svc then return 'none', L('Больницы здесь нет', 'No hospital here') end
  if svc.open <= 0 then return 'closed', L('Местная больница закрыта', 'Local hospital is closed') end
  local queueFull = (t.d.care <= 2) and (roll(cid * 13, (V.elapsed or 0) + 77, 100) <= 45)
  if queueFull then return 'full', L('Больница работает, но сегодня мест нет', 'Hospital open, but no beds today') end
  return 'open', L('Приём открыт (врач дежурит)', 'Admissions open (doctor on duty)')
end

function EduLaw.findNearestClinics()
  local out = {}
  local hx, hy = W.xy(V.hero)
  for cid, c in ipairs(W.Cities()) do
    if not c.ghost and c.services and c.services[3] and c.services[3].open > 0 then
      local cx, cy = W.xy(c.cells[1])
      local dist = math.abs(hx - cx) + math.abs(hy - cy)
      local stp = W.routeSteps(c.cells[1])
      local cost = W.routeCost(c.cells[1])
      out[#out + 1] = { cid = cid, city = c, dist = dist, steps = stp, cost = cost, hex = c.cells[1] }
    end
  end
  table.sort(out, function(a, b) return (a.cost or 9999) < (b.cost or 9999) end)
  return out
end

function EduLaw.visitClinic(cid)
  local p = V.person; local st, msg = EduLaw.localClinicState(cid)
  if st ~= 'open' then return false, msg end
  local fee = 6 + (p.illness or 0) * 4
  if p.cash < fee then return false, L('Приём стоит ','Visit costs ') .. V.dollars(fee) end
  return App.tx(function()
    p.cash = p.cash - fee
    V.hour = min(23, (V.hour or 8) + 2)
    -- Consultation starts recovery plan rather than instant magic cure!
    if (p.illness or 0) >= 2 then p.illness = p.illness - 1 end
    p.health = clamp(p.health + 12, 1, 100)
    EduLaw.recovery = {
      daysLeft = 3 + (p.illness or 0) * 2,
      followupDay = (V.elapsed or 0) + 4,
      cid = cid,
    }
    Know.record(cid, 'clinic', L('Осмотр $','Visit $') .. fee, L('больница','clinic'), true)
    return true
  end)
end

-- ============================================================================
-- 2. EDUCATION LADDER ("Учиться можно в любом возрасте" + Employer Tuition Bond)
-- ============================================================================
function EduLaw.availableCourse(cid)
  local p = V.person; local t = W.Cities()[cid]
  if not p or not t or t.ghost then return nil end
  local nextTier = (p.edu or 1) + 1
  if nextTier > 4 then return nil end
  if nextTier == 2 then
    return { targetEdu = 2, name = L('Вечерняя школа (аттестат)','Evening school (certificate)'), classes = 8, fee = 18 }
  elseif nextTier == 3 then
    if t.class >= 2 or (V.year >= 1930) then
      local mode = t.class >= 2 and L('Ремесленное училище','Trade college') or L('Заочный техникум','Correspondence college')
      return { targetEdu = 3, name = mode, classes = 12, fee = 42 }
    end
  elseif nextTier == 4 then
    if t.services and t.services[2] and t.services[2].open > 0 then
      return { targetEdu = 4, name = L('Университетский курс','University degree'), classes = 18, fee = 95 }
    elseif V.year >= 1995 and (t.power or 0) >= 60 then
      return { targetEdu = 4, name = L('Дистанционный факультет (Интернет)','Online university (>=1995)'), classes = 20, fee = 85 }
    end
  end
  return nil
end

function EduLaw.enroll(crs, sponsorByEmployer)
  local p = V.person
  if not crs or EduLaw.course then return false end
  if sponsorByEmployer then
    if not (V.Jobs and V.Jobs.current) then return false, L('Нужен работодатель','Employer required') end
  elseif p.cash < crs.fee then
    return false, L('Нужно за курс ','Tuition needed: ') .. V.dollars(crs.fee)
  end
  return App.tx(function()
    if not sponsorByEmployer then p.cash = p.cash - crs.fee end
    -- High intelligence accelerates mastery per TZ ("Высокий интеллект ускоряет освоение материала")
    local intBonus = max(0, (p.stats and p.stats[4] or 5) - 5)
    local need = max(4, crs.classes - intBonus)
    EduLaw.course = {
      targetEdu = crs.targetEdu, cid = W.S(V.hero) or 1, name = crs.name,
      classesNeed = need, classesDone = 0, missed = 0,
      sponsored = sponsorByEmployer and true or false,
      bondWeeks = sponsorByEmployer and 8 or 0, fee = crs.fee,
    }
    return true
  end)
end

-- ============================================================================
-- 3. BANK & STUDENT LOANS (Exact TZ Simple Daily Interest: debt * rate * days / 365!)
-- ============================================================================
function EduLaw.accrueLoanDays(ln, days)
  if not ln or ln.principal <= 0 or days <= 0 then return 0 end
  local add = roundCents(ln.principal * ln.rate * days / 365.0)
  ln.accruedInt = roundCents((ln.accruedInt or 0) + add)
  return add
end

function EduLaw.payLoan(ln, amount)
  local p = V.person
  if not ln or not p or amount <= 0 or p.cash < math.ceil(amount) then return false end
  return App.tx(function()
    local cashSpend = math.ceil(amount)
    p.cash = p.cash - cashSpend
    local payInt = min(ln.accruedInt or 0, amount)
    ln.accruedInt = roundCents((ln.accruedInt or 0) - payInt)
    local payPrin = roundCents(amount - payInt)
    ln.principal = max(0, roundCents(ln.principal - payPrin))
    ln.stage = 0
    ln.nextDueDay = (V.elapsed or 0) + 7
    return true
  end)
end

function EduLaw.takeLoan(principal, rate, weeklyPay, kind, hasGuarantor)
  local p = V.person; local cid = W.S(V.hero); local t = W.city(V.hero)
  if not p or not cid or not t or t.ghost then return false, L('Нужен банк/касса в городе','Need a town bank') end
  local hasIncome = (V.Jobs and V.Jobs.current ~= nil) or (V.Biz and V.Biz.firms and #V.Biz.firms > 0)
  local hasAsset = V.Items and next(V.Items.ownedHome) ~= nil
  if kind == 'student' then
    if not hasGuarantor and not hasIncome then
      return false, L('Для студенческого займа нужен поручитель (знакомый с доверием 60+) или доход','Student loan requires guarantor (trust 60+) or income')
    end
  elseif not hasIncome and not hasAsset then
    return false, L('Банк требует подтверждённый доход или дом в собственности','Bank requires verified income or owned property')
  end
  return App.tx(function()
    local id = #EduLaw.loans + 1
    EduLaw.loans[id] = {
      id = id, country = t.country, principal = roundCents(principal),
      rate = rate, accruedInt = 0.0, weeklyPay = weeklyPay,
      nextDueDay = (V.elapsed or 0) + 7, stage = 0, kind = kind or 'general',
    }
    p.cash = p.cash + fl(principal)
    return true, EduLaw.loans[id]
  end)
end

-- ============================================================================
-- 4. THEFT, COURT, PRISON & DAILY/WEEKLY LIFECYCLE HOOKS
-- ============================================================================
-- Arrest probability strictly increases with city `d.safe`, remaining > 0 even at `safe == 0`!
function EduLaw.arrestChance(cityObj, baseRisk)
  local safe = cityObj and cityObj.d and cityObj.d.safe or 5
  return clamp((baseRisk or 18) + safe * 6, 5, 95)
end

function EduLaw.commitTheft()
  local cid = W.S(V.hero); local t = W.city(V.hero); local p = V.person
  if not cid or not t or t.ghost or not p then return false end
  return App.tx(function()
    local gain = 12 + t.class * 8
    local chance = EduLaw.arrestChance(t, 20)
    local r = V.rollHero(100)
    V.hour = min(23, (V.hour or 8) + 2)
    if r <= chance then
      -- Caught! Open dated legal proceeding (NOT instant prison without trial!)
      EduLaw.legalCase = {
        country = t.country, cid = cid,
        charge = L('Кража чужого имущества', 'Theft of property'),
        dueDay = (V.elapsed or 0) + 3, fine = gain * 2, prisonDays = 14, hasLawyer = false,
      }
      for _, c in ipairs(Know.contacts) do if c.cid == cid then c.trust = max(0, c.trust - 18) end end
      return false, L('Задержание! Назначено судебное разбирательство через 3 дня.', 'Detained! Court hearing scheduled in 3 days.')
    else
      p.cash = p.cash + gain
      p.stress = clamp((p.stress or 0) + 8, 0, 100)
      return true, L('Украдено $', 'Stolen $') .. gain
    end
  end)
end

function EduLaw.checkDeathBio()
  local p = V.person
  if p and not p.alive and not EduLaw.bioSaved then
    EduLaw.bioSaved = true
    if V.Jobs and V.Jobs.current then V.Jobs.current = nil; p.job = nil end
    local yrs = (p.birthY or 1910) .. '–' .. V.year
    local ep = L('Завершил путь в ', 'Ended journey at ') .. W.shortPlace(V.hero) .. ' (' .. Hero.age(p) .. L(' л.)',' y)')
    local full = table.concat(Hero.bioLines(p), '\n') .. '\n' .. ep .. ' · ' .. V.dollars(p.cash)
    if Store then Store.saveCompletedBio(p.name, yrs, ep, full) end
    V.screen = 'bio_end'
  end
end

local function onDayStep(p, led)
  -- 1. Recovery plan progress
  if EduLaw.recovery then
    EduLaw.recovery.daysLeft = EduLaw.recovery.daysLeft - 1
    p.health = clamp(p.health + 4, 1, 100)
    if EduLaw.recovery.daysLeft <= 0 then
      p.illness = (p.chronic or 0) > 0 and 0 or 0
      EduLaw.recovery = nil
    end
  end

  -- 2. Evening classes on Tue/Wed/Thu (weekday 2..4) if hero finished work before 18:00 and has energy
  local crs = EduLaw.course
  local wd = V.weekday()
  if crs and wd >= 2 and wd <= 4 and EduLaw.prisonDays <= 0 then
    if (V.hour or 16) < 18 and p.energy >= 14 and W.S(V.hero) == crs.cid then
      p.energy = max(0, p.energy - 10)
      crs.classesDone = crs.classesDone + 1
      if crs.classesDone >= crs.classesNeed then
        p.edu = max(p.edu or 1, crs.targetEdu)
        -- Graduating school/college/university permanently raises Intelligence (+1 per tier, up to 10)!
        if p.stats then
          p.stats[4] = min(10, (p.stats[4] or 5) + 1)
          if crs.targetEdu >= 4 then p.stats[6] = min(10, (p.stats[6] or 5) + 1) end
        end
        EduLaw.course = nil
        if led then led.stopReason = L('Диплом получен (ступень ' .. p.edu .. '/4)! Интеллект вырос до ' .. p.stats[4] .. '!', 'Graduated (tier ' .. p.edu .. '/4)! Intelligence rose to ' .. p.stats[4] .. '!') end
      end
    else
      crs.missed = (crs.missed or 0) + 1
    end
  end

  -- 3. Loan daily interest & 5-stage overdue progression
  local curCountry = W.C(V.hero)
  for _, ln in ipairs(EduLaw.loans) do
    if ln.principal > 0 then
      EduLaw.accrueLoanDays(ln, 1)
      if (V.elapsed or 0) >= ln.nextDueDay then
        ln.nextDueDay = (V.elapsed or 0) + 7
        if p.cash >= ln.weeklyPay then
          EduLaw.payLoan(ln, min(ln.principal + ln.accruedInt, ln.weeklyPay))
        elseif curCountry == ln.country then
          -- 1: Notice -> 2: Restructure offer -> 3: Collection -> 4: Court order -> 5: Contempt arrest (only if country law allows!)
          ln.stage = (ln.stage or 0) + 1
          if ln.stage == 1 and led then
            led.stopReason = L('Уведомление банка о просрочке платежа', 'Bank overdue payment notice')
          elseif ln.stage == 4 and led then
            led.stopReason = L('Судебное решение о взыскании долга', 'Court debt judgment issued')
          elseif ln.stage >= 5 and EduLaw.countryLaw(ln.country).debtArrest and EduLaw.prisonDays == 0 then
            EduLaw.prisonDays = 7
            if led then led.stopReason = L('Арест за неисполнение решения суда по долгу (7 дн.)', 'Detained for defying court debt order (7d)') end
          end
        end
      end
    end
  end

  -- 4. Scheduled Court Hearing
  local lc = EduLaw.legalCase
  if lc and (V.elapsed or 0) >= lc.dueDay and curCountry == lc.country then
    local law = EduLaw.countryLaw(lc.country)
    if lc.hasLawyer and roll(lc.cid, V.elapsed or 1, 10) <= law.courtIndep then
      -- Lawyer reduced sentence to fine!
      local paid = min(p.cash, fl(lc.fine * 0.5))
      p.cash = p.cash - paid
      EduLaw.legalCase = nil
      if led then led.stopReason = L('Суд ограничился штрафом благодаря адвокату!', 'Lawyer secured a fine instead of prison!') end
    elseif p.cash >= lc.fine and lc.prisonDays <= 14 then
      p.cash = p.cash - lc.fine
      EduLaw.legalCase = nil
      if led then led.stopReason = L('По решению суда взыскан штраф $' .. lc.fine, 'Court collected fine of $' .. lc.fine) end
    else
      EduLaw.prisonDays = lc.prisonDays
      EduLaw.legalCase = nil
      if V.Jobs and V.Jobs.current then V.Jobs.quit() end
      if led then led.stopReason = L('Приговор суда: заключение на ' .. EduLaw.prisonDays .. ' дн.', 'Court sentence: ' .. EduLaw.prisonDays .. ' days in prison') end
    end
  end

  if EduLaw.prisonDays > 0 then
    EduLaw.prisonDays = EduLaw.prisonDays - 1
  end
  EduLaw.checkDeathBio()
end

-- ============================================================================
-- UI SCREENS: Clinic ("Где лечиться?"), Study & Loans, Law/Court, Memorial Bio
-- ============================================================================
local function drawClinicScreen()
  local p = V.person; local cid = W.S(V.hero)
  V.header(L('Здоровье · Где лечиться?', 'Health · Where to get treated?'))
  V.info(0, L('Состояние: ','Status: ') .. Hero.illName(p.illness) .. '   ·   ' .. L('Здоровье: ','Health: ') .. p.health .. '/100')
  if EduLaw.recovery then
    V.info(1, L('План восстановления: осталось ','Recovery plan: ') .. EduLaw.recovery.daysLeft .. L(' дн.',' days'))
  end
  if cid then
    local st, msg = EduLaw.localClinicState(cid)
    V.card(8, 134, 464, 82)
    V.bold(16, 142, W.title(W.Cities()[cid]) .. ': ' .. msg, 444, 18)
    if st == 'open' then
      local fee = 6 + (p.illness or 0) * 4
      V.btn(16, 172, 448, 38, L('Пройти осмотр врача ($','See doctor ($') .. fee .. ')', function()
        local ok, m = EduLaw.visitClinic(cid); V.err = not ok and m or nil
      end)
    elseif st == 'unknown' then
      V.btn(16, 172, 448, 38, L('Спросить прохожих о больнице (15 мин)','Ask locals about hospital (15m)'), function()
        App.tx(function() Know.onArrive(cid); Know.record(cid, 'clinic', msg, L('опрос','locals'), false) end)
      end)
    end
  end
  V.bold(16, 228, L('Ближайшие действующие больницы:', 'Nearest operating hospitals:'), 448, 19)
  local list = EduLaw.findNearestClinics()
  for i = 1, min(3, #list) do
    local h = list[i]; local y = 258 + (i - 1) * 90
    local enNeed = h.cost and Hero.stepEnergy(p, h.cost) or 999
    local danger = (p.illness or 0) >= 2 or p.health <= 35 or enNeed > p.energy
    V.card(8, y, 464, 82)
    V.bold(16, y + 6, W.title(h.city) .. ' · ' .. (h.steps and (h.steps .. L(' ш.',' st')) or L('транспортом','by transit')), 316, 18)
    V.text(16, y + 36, danger and L('РИСК СМЕРТИ пешком — берите билет!','DEATH RISK on foot — book transit!') or L('Доступен переход','Reachable'), 316, 17)
    V.btn(332, y + 14, 130, 52, L('Маршрут >','Route >'), function()
      V.sel = h.hex; V.screen = 'trip'
    end)
  end
  if V.year >= 2000 and V.Items and V.Items.hasItem(10) then
    V.btn(8, 540, 464, 54, L('Позвонить в регистратуру с мобильного ($1)','Call hospital registry via mobile ($1)'), function()
      if p.cash >= 1 and list[1] then App.tx(function() p.cash = p.cash - 1; Know.record(list[1].cid, 'clinic', L('Места подтверждены по телефону','Confirmed by phone'), L('телефон','phone'), true) end) end
    end)
  end
  V.bottom(V.go(cid and 'place' or 'hero'))
end

local function drawEduLoanScreen()
  local p = V.person; local cid = W.S(V.hero); local t = W.city(V.hero)
  V.header(L('Учёба, кредиты и связь', 'Education, Loans & Comms'))
  V.tabs({L('Образование','Study'), L('Банк и кредиты','Loans'), L('Закон и суд','Law')})

  if V.filter == 1 then
    V.info(0, L('Текущая ступень: ','Current tier: ') .. (p.edu or 1) .. '/4')
    if EduLaw.course then
      local c = EduLaw.course
      V.card(8, 210, 464, 110)
      V.bold(16, 220, c.name, 444, 19)
      V.text(16, 252, L('Занятий пройдено: ','Classes: ') .. c.classesDone .. '/' .. c.classesNeed .. L(' · Пропусков: ',' · Missed: ') .. c.missed, 444, 18)
      V.btn(8, 336, 464, 58, L('Уйти в академический отпуск','Take academic leave'), function() App.tx(function() EduLaw.course = nil end) end)
    elseif cid then
      local crs = EduLaw.availableCourse(cid)
      if crs then
        V.card(8, 210, 464, 86)
        V.bold(16, 220, crs.name .. ' · $' .. crs.fee, 444, 19)
        V.text(16, 252, L('Вечерние занятия (Вт–Чт) · нужно уроков: ','Evening classes (Tue-Thu) · classes: ') .. crs.classes, 444, 17)
        V.btn(8, 310, 464, 58, L('Оплатить курс и записаться ($','Pay & enroll ($') .. crs.fee .. ')', function()
          local ok, m = EduLaw.enroll(crs, false); V.err = not ok and m or nil
        end)
        if V.Jobs and V.Jobs.current then
          V.btn(8, 376, 464, 58, L('Договор с заводом (бесплатно за 8 нед. стажа)','Employer tuition bond (8 wk service)'), function()
            local ok, m = EduLaw.enroll(crs, true); V.err = not ok and m or nil
          end)
        end
      else
        V.wrap(L('Для следующей ступени здесь нет открытого училища или университета — проверьте крупные города.',
                 'No open college or university here for your next tier — check larger cities.'), 220, 444, 24)
      end
    end
  elseif V.filter == 2 then
    local y = 206
    for i = 1, min(2, #EduLaw.loans) do
      local ln = EduLaw.loans[i]
      if ln.principal > 0 then
        V.card(8, y, 464, 86)
        V.bold(16, y + 8, string.format('%s $%.2f (+$%.2f %%) · %.1f%%', L('Долг','Debt'), ln.principal, ln.accruedInt, ln.rate * 100), 312, 18)
        V.text(16, y + 38, L('Стадия: ','Stage: ') .. ln.stage .. L(' · Платёж $',' · Weekly $') .. ln.weeklyPay, 312, 17)
        V.btn(328, y + 14, 134, 54, L('Внести $25','Pay $25'), function() EduLaw.payLoan(ln, min(25, ln.principal + ln.accruedInt)) end)
        y = y + 94
      end
    end
    local hasGuarantor = false
    for _, c in ipairs(Know.contacts) do if (c.trust or 0) >= 60 then hasGuarantor = true end end
    V.btn(8, 410, 464, 58, L('Студенческий заём $120 под 7.5% ($8/нед)','Student loan $120 @ 7.5% ($8/wk)'), function()
      local ok, m = EduLaw.takeLoan(120, 0.075, 8, 'student', hasGuarantor); V.err = not ok and m or nil
    end)
    V.btn(8, 476, 464, 58, L('Нецелевой кредит $1000 под 10.4% ($25/нед)','General loan $1000 @ 10.4% ($25/wk)'), function()
      local ok, m = EduLaw.takeLoan(1000, 0.104, 25, 'general', false); V.err = not ok and m or nil
    end)
  else
    local cId = W.C(V.hero)
    local law = EduLaw.countryLaw(cId)
    if V.debug then
      V.info(1, string.format('[DEBUG] Country #%d · CourtIndep=%d · BetRule=%d · DebtArrest=%s', cId, law.courtIndep, law.betRule, tostring(law.debtArrest)))
    end
    if EduLaw.prisonDays > 0 then
      V.info(2, L('Вы отбываете наказание. Осталось дней: ','Serving sentence. Days remaining: ') .. EduLaw.prisonDays)
      V.btn(8, 320, 464, 62, L('Отбыть следующий день срока','Serve next day'), function()
        if V.Week then V.Week.advanceTurn() end
      end)
    elseif EduLaw.legalCase then
      local lc = EduLaw.legalCase
      V.card(8, 214, 464, 96)
      V.bold(16, 224, lc.charge, 444, 19)
      V.text(16, 258, L('Штраф $','Fine $') .. lc.fine .. L(' · Назначено на день ',' · Hearing day ') .. lc.dueDay, 444, 18)
      if not lc.hasLawyer then
        V.btn(8, 324, 464, 58, L('Нанять адвоката ($35)','Hire defense lawyer ($35)'), function()
          if p.cash >= 35 then App.tx(function() p.cash = p.cash - 35; lc.hasLawyer = true end) end
        end)
      end
    elseif cid and t and not t.ghost then
      V.btn(8, 380, 464, 60, L('Пойти на кражу (высокий риск задержания и суда)','Commit theft (arrest & trial risk)'), function()
        local _, m = EduLaw.commitTheft(); V.err = m
      end)
    end
  end
  V.bottom(V.go(cid and 'place' or 'deals'))
end

local function drawBioEndScreen()
  local p = V.person
  V.header(L('Завершённая биография · Память', 'Completed Biography · Memorial'))
  if p then
    V.bold(16, 82, p.name .. '  (' .. (p.birthY or 1910) .. '–' .. V.year .. ')', 448, 24)
    local lines = Hero.bioLines(p)
    local y = 128
    for i = 1, #lines do y = V.wrap(lines[i], y, 444, 24) + 8 end
    V.wrap(L('Календарь остановлен. Запись сохранена в зал биографий на SD-карте.',
             'Calendar stopped. Biography archived to the SD-card Hall of Biographies.'), y + 16, 444, 24)
  end
  V.bottom(V.go('start'), L('На стартовый экран','Back to Start'))
end

function EduLaw.pack()
  local c = EduLaw.course
  local cs = c and table.concat({c.targetEdu, c.cid, esc(c.name), c.classesNeed, c.classesDone, c.missed, c.sponsored and 1 or 0}, ':') or ''
  local ls = {}
  for _, l in ipairs(EduLaw.loans) do
    ls[#ls + 1] = table.concat({l.id, l.country, string.format('%.2f', l.principal), string.format('%.4f', l.rate), string.format('%.2f', l.accruedInt), l.weeklyPay, l.nextDueDay, l.stage, l.kind}, ':')
  end
  return EduLaw.prisonDays .. '|' .. cs .. '|' .. table.concat(ls, ',')
end

function EduLaw.unpack(raw)
  EduLaw.course, EduLaw.loans, EduLaw.legalCase, EduLaw.recovery, EduLaw.prisonDays, EduLaw.bioSaved = nil, {}, nil, nil, 0, false
  if not raw or raw == '' then return end
  local pd, cp, lp = raw:match('^(%d+)|([^|]*)|(.*)$')
  EduLaw.prisonDays = tonumber(pd) or 0
  if cp and cp ~= '' then
    local te, cid, nm, cn, cd, ms, sp = cp:match('^(%d+):(%d+):([^:]*):(%d+):(%d+):(%d+):(%d+)$')
    if te then
      EduLaw.course = { targetEdu = tonumber(te), cid = tonumber(cid), name = unesc(nm), classesNeed = tonumber(cn), classesDone = tonumber(cd), missed = tonumber(ms), sponsored = sp == '1' }
    end
  end
  for tok in (lp or ''):gmatch('[^,]+') do
    local id, co, pr, rt, ai, wp, nd, st, kd = tok:match('^(%d+):(%d+):([%d%.]+):([%d%.]+):([%d%.]+):(%d+):(%d+):(%d+):([^:]+)$')
    if id then
      EduLaw.loans[#EduLaw.loans + 1] = {
        id = tonumber(id), country = tonumber(co), principal = tonumber(pr), rate = tonumber(rt),
        accruedInt = tonumber(ai), weeklyPay = tonumber(wp), nextDueDay = tonumber(nd), stage = tonumber(st), kind = kd
      }
    end
  end
end

V.EduLaw = EduLaw
App.reg('edu_law', {
  countryLaw = EduLaw.countryLaw,
  arrestChance = EduLaw.arrestChance,
  accrueLoanDays = EduLaw.accrueLoanDays,
  payLoan = EduLaw.payLoan,
  checkDeathBio = EduLaw.checkDeathBio,
  day_step = onDayStep,
  pack = EduLaw.pack,
  unpack = EduLaw.unpack,
  place_actions = function(t, acts)
    acts[#acts + 1] = { L('Где лечиться? (больница и помощь)', 'Where to get treated? (clinic)'), function() V.err = nil; V.screen = 'clinic' end }
    acts[#acts + 1] = { L('Учёба, кредиты и закон', 'Education, loans & law'), function() V.filter = 1; V.err = nil; V.screen = 'edu_law' end }
  end,
  deal_cards = function(cards)
    for _, l in ipairs(EduLaw.loans) do
      if l.principal > 0 then
        cards[#cards + 1] = { string.format('%s: $%.2f (+$%.2f)', L('Кредит','Loan'), l.principal, l.accruedInt), function() V.filter = 2; V.screen = 'edu_law' end }
        break
      end
    end
    if EduLaw.course then
      cards[#cards + 1] = { L('Учёба: ','Course: ') .. EduLaw.course.classesDone .. '/' .. EduLaw.course.classesNeed, function() V.filter = 1; V.screen = 'edu_law' end }
    end
  end,
  screens = {
    clinic = drawClinicScreen,
    edu_law = drawEduLoanScreen,
    bio_end = drawBioEndScreen,
  },
})
