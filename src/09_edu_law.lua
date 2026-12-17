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
  lastSelfStudyDay = -1,
  bond = nil,       -- { weeks, fee }: the employer paid for the course
  charityDay = -99,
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
  if EduLaw.visitDay == V.elapsed then return false, L('Врач вас сегодня уже смотрел.', 'The doctor has already seen you today.') end
  if not V.Week.spend(120) then return false, V.err end
  return App.tx(function()
    EduLaw.visitDay = V.elapsed
    p.cash = p.cash - fee
    -- Consultation starts recovery plan rather than instant magic cure!
    if (p.illness or 0) >= 2 then p.illness = p.illness - 1 end
    Hero.heal(p, 12)
    EduLaw.recovery = {
      daysLeft = 3 + (p.illness or 0) * 2,
      followupDay = (V.elapsed or 0) + 4,
      cid = cid,
    }
    Know.record(cid, 'clinic', L('Осмотр $','Visit $') .. fee, L('больница','clinic'), true)
    return true
  end)
end

-- No money: a free queue once a week. Slow and modest, but nobody has to die for a lack of $6
function EduLaw.charityVisit(cid)
  local p = V.person; local st, msg = EduLaw.localClinicState(cid)
  if st ~= 'open' then return false, msg end
  if (V.elapsed or 0) - EduLaw.charityDay < 7 then return false, L('Бесплатный приём — раз в неделю.', 'The free queue is once a week.') end
  if not V.Week.spend(300) then return false, V.err end
  return App.tx(function()
    EduLaw.charityDay = V.elapsed or 0
    if (p.illness or 0) >= 2 then p.illness = p.illness - 1 end
    Hero.heal(p, 5)
    EduLaw.recovery = { daysLeft = 6 + (p.illness or 0) * 2, followupDay = (V.elapsed or 0) + 7, cid = cid }
    return true
  end)
end

-- ============================================================================
-- 2. EDUCATION LADDER ("Учиться можно в любом возрасте" + Nearest Universities + Self-Study)
-- ============================================================================
function EduLaw.availableCourse(cid, forTier)
  local p = V.person; local t = W.Cities()[cid]
  if not t or t.ghost then return nil end
  local nextTier = forTier or ((p and p.edu or 1) + 1)
  if nextTier > 4 then return nil end
  if nextTier == 2 then
    if (t.services and t.services[1] and t.services[1].open > 0) or (t.class or 1) >= 2 and not V.Works.lacks(cid, 1) then
      return { targetEdu = 2, name = L('Вечерняя школа (аттестат)','Evening school (certificate)'), classes = 8, fee = 18 }
    end
  elseif nextTier == 3 then
    if (t.class or 1) >= 2 then
      return { targetEdu = 3, name = L('Ремесленное училище / Колледж','Trade & technical college'), classes = 12, fee = 42 }
    elseif (V.year or 1932) >= 1978 and (t.services and t.services[10] and t.services[10].open > 0) then
      return { targetEdu = 3, name = L('Заочный техникум (по почте)','Correspondence college'), classes = 14, fee = 46 }
    end
  elseif nextTier == 4 then
    if t.services and t.services[2] and t.services[2].open > 0 then
      return { targetEdu = 4, name = L('Государственный Университет (ВУЗ)','State University degree'), classes = 18, fee = 95 }
    elseif (V.year or 1932) >= 1998 and (t.power or 0) >= 65 and (t.class or 1) >= 2 then
      return { targetEdu = 4, name = L('Дистанционный ВУЗ (Интернет)','Online university (>=1998)'), classes = 20, fee = 85 }
    end
  end
  return nil
end

-- Find nearest cities with an open School / College / University so player never searches blindly!
function EduLaw.findNearestSchools(minTier)
  local out = {}
  local hx, hy = W.xy(V.hero)
  local curCid = W.S(V.hero)
  for cid, c in ipairs(W.Cities()) do
    if cid ~= curCid and not c.ghost then
      local crs = EduLaw.availableCourse(cid, minTier)
      if crs then
        local cx, cy = W.xy(c.cells[1])
        local distHex = math.abs(hx - cx) + math.abs(hy - cy)
        local stp = W.routeSteps(c.cells[1])
        local cost = W.routeCost(c.cells[1])
        local hasUni = (c.services and c.services[2] and c.services[2].open > 0) and true or false
        local wkRent = (V.Items and V.Items.weeklyRoomRent and V.Items.weeklyRoomRent(c)) or 8
        local ec = Civic and Civic.econState and Civic.econState(c)
        out[#out + 1] = {
          cid = cid, city = c, hex = c.cells[1],
          distKm = max(5, distHex * 5), steps = stp,
          sortKey = (cost or (distHex * 12)) - (hasUni and 8 or 0),
          crs = crs, hasUni = hasUni, wkRent = wkRent,
          econTag = ec and ec.tag or '',
        }
      end
    end
  end
  table.sort(out, function(a, b) return a.sortKey < b.sortKey end)
  return out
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
    if sponsorByEmployer then EduLaw.bond = { weeks = 8, fee = crs.fee } end
    return true
  end)
end

-- Leaving the employer who paid for the course: the rest of the fee is returned
function EduLaw.onJobQuit()
  local b, p = EduLaw.bond, V.person
  if not b or not p then return end
  local due = max(1, round(b.fee * b.weeks / 8))
  local paid = min(p.cash, due)
  p.cash = p.cash - paid; p.rentDebt = p.rentDebt or 0
  EduLaw.bond = nil
  if EduLaw.course then EduLaw.course.sponsored = false end
  V.log(L('Учёба','Study'), L('Целевой договор расторгнут: вернули $' .. paid .. '.', 'Tuition bond broken: paid back $' .. paid .. '.'))
end

local function graduate(crs, led)
  local p = V.person
  p.edu = max(p.edu or 1, crs.targetEdu)
  if p.stats then
    V.Odds.grow(4, 100); V.Odds.read(15); V.Odds.xp(50)
    if crs.targetEdu >= 4 then V.Odds.grow(6, 100) end
  end
  EduLaw.course = nil
  local msg = L('Диплом получен: ', 'Graduated: ') .. crs.name .. L('. Интеллект ', '. Intellect ') .. p.stats[4] .. '/10.'
  V.log(L('Диплом','Diploma'), msg)
  if led then led.stopReason = msg else V.err = msg end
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
  if ln then amount = min(amount, roundCents((ln.principal or 0) + (ln.accruedInt or 0))) end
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

-- How much the bank trusts this person with: eight weekly incomes, more against property
function EduLaw.creditLimit()
  local inc = V.Jobs and V.Jobs.current and V.Jobs.current.weeklyPay or 0
  inc = inc + (V.Politics and V.Politics.mayorSalary and V.Politics.mayorSalary() or 0)
  for _, f in ipairs(V.Biz and V.Biz.firms or {}) do if not f.illegal then inc = inc + max(0, f.lastProfit or 0) end end
  local lim = fl(inc * 8 / 10) * 10
  for _, f in ipairs(V.Biz and V.Biz.firms or {}) do if not f.illegal and f.cond > 0 then lim = lim + fl(V.Biz.liquidationValue(f) / 20) * 10 end end -- half of what the bank could sell
  for _, l in ipairs(EduLaw.loans) do if l.kind == 'biz' then lim = lim - l.principal end end
  lim = max(0, fl(lim / 10) * 10)
  if V.person.traits and V.person.traits.record then lim = fl(lim / 20) * 10 end
  if V.Items and next(V.Items.ownedHome) ~= nil then lim = max(1000, lim) end
  return lim
end

-- A business bought on credit: two fifths of one's own, the rest from the bank, and the business stands as the pledge
function EduLaw.finance(cost)
  local own = math.ceil(cost * 0.4); local n = cost - own
  for _, l in ipairs(EduLaw.loans) do if l.kind == 'biz' and l.principal > 0 then return nil, L('Сначала погасите прежний кредит на дело.', 'Pay off the earlier business loan first.') end end
  if V.person.traits and V.person.traits.record then return nil, L('С судимостью банк кредит на дело не даёт.', 'With a record the bank gives no business loan.') end
  return own, n, math.ceil(n * 0.0075)
end
function EduLaw.buyOnCredit(cost, buy)
  local own, n, wk = EduLaw.finance(cost)
  local p = V.person
  if not own or p.cash < own then return false, wk end
  p.cash = p.cash + n
  local ok, e = buy()
  if not ok then p.cash = p.cash - n; return false, e end
  local id = 1
  for k = #EduLaw.loans, 1, -1 do if EduLaw.loans[k].principal <= 0 then table.remove(EduLaw.loans, k) end end
  for _, l in ipairs(EduLaw.loans) do id = max(id, l.id + 1) end
  EduLaw.loans[#EduLaw.loans + 1] = { id = id, country = W.C(V.hero), principal = n * 1.0, rate = 0.08, accruedInt = 0.0, weeklyPay = wk, nextDueDay = (V.elapsed or 0) + 21, stage = 0, kind = 'biz' }
  return true, e
end
-- the bank sells the pledge: the dearest business goes first
local function pledge(ln, led)
  local best, v
  for n, f in ipairs(V.Biz.firms) do local x = V.Biz.liquidationValue(f); if not f.illegal and x > (v or 0) then best, v = n, x end end
  if not best then return end
  local name, p = V.Biz.firms[best].name, V.person
  V.Biz.closeAndSellFirm(best)
  EduLaw.payLoan(ln, min(p.cash, ln.principal + ln.accruedInt))
  if led then led.stopReason = L('Банк продал за долги ваше дело: ', 'The bank sold your business for the debt: ') .. name .. '.' end
end

-- From the third missed payment a quarter of every wage goes to the bank
function EduLaw.garnish(pay)
  local taken = 0
  for _, ln in ipairs(EduLaw.loans) do
    if ln.principal > 0 and (ln.stage or 0) >= 3 then
      local x = min(fl(pay / 4), math.ceil(ln.principal + ln.accruedInt))
      if x > 0 then
        local i = min(ln.accruedInt, x)
        ln.accruedInt = roundCents(ln.accruedInt - i)
        ln.principal = max(0, roundCents(ln.principal - (x - i)))
        taken = taken + x
      end
      break
    end
  end
  return taken
end

function EduLaw.takeLoan(principal, rate, weeklyPay, kind, hasGuarantor)
  local p = V.person; local cid = W.S(V.hero); local t = W.city(V.hero)
  if not p or not cid or not t or t.ghost then return false, L('Нужен банк/касса в городе','Need a town bank') end
  local hasIncome = (V.Jobs and V.Jobs.current ~= nil) or (V.Biz and V.Biz.firms and #V.Biz.firms > 0)
  local hasAsset = V.Items and next(V.Items.ownedHome) ~= nil
  for k = #EduLaw.loans, 1, -1 do if EduLaw.loans[k].principal <= 0 then table.remove(EduLaw.loans, k) end end
  for _, l in ipairs(EduLaw.loans) do
    if l.kind == (kind or 'general') then return false, L('Такой кредит у вас уже есть. Сначала погасите его.', 'You already have such a loan. Pay it off first.') end
  end
  if kind == 'student' then
    if not hasGuarantor and not hasIncome then
      return false, L('Для студенческого займа нужен поручитель (знакомый с доверием 60+) или доход','Student loan requires guarantor (trust 60+) or income')
    end
  elseif not hasIncome and not hasAsset then
    return false, L('Банк требует подтверждённый доход или дом в собственности','Bank requires verified income or owned property')
  end
  if kind ~= 'student' and kind ~= 'family' and principal > EduLaw.creditLimit() then
    return false, L('Банк готов дать не больше ','The bank offers at most ') .. V.dollars(EduLaw.creditLimit())
  end
  return App.tx(function()
    local id = 1
    for _, l in ipairs(EduLaw.loans) do id = max(id, l.id + 1) end
    local ln = {
      id = id, country = t.country, principal = roundCents(principal),
      rate = rate, accruedInt = 0.0, weeklyPay = weeklyPay,
      nextDueDay = (V.elapsed or 0) + 7, stage = 0, kind = kind or 'general',
    }
    EduLaw.loans[#EduLaw.loans + 1] = ln
    p.cash = p.cash + fl(principal)
    return true, ln
  end)
end

-- ============================================================================
-- 4. THEFT, COURT, PRISON & DAILY/WEEKLY LIFECYCLE HOOKS
-- ============================================================================
-- Arrest probability strictly increases with city `d.safe`, remaining > 0 even at `safe == 0`!
function EduLaw.arrestChance(cityObj, baseRisk)
  local safe = cityObj and cityObj.d and cityObj.d.safe or 5
  local s = V.Odds and V.person and V.person.stats and (V.Odds.s(4) - 5) * 3 + (V.Odds.s(6) - 5) * 2 + (V.Odds.s(3) - 5) * 2 or 0
  return clamp((baseRisk or 18) + safe * 6 - s, 5, 95)
end

-- One court hears everything together: charges add up instead of replacing each other
-- the chance that the court lets the hero go: wits, a tongue, a good name and a lawyer
function EduLaw.mercy(lc)
  return V.Odds.calc(6, { { k = 4, w = 3 }, { k = 5, w = 3 }, { fl(V.Odds.fame(lc.cid) / 5), {'ваше имя','your name'} }, { lc.hasLawyer and 22 or 0, {'адвокат','the lawyer'} }, { lc.speech or 0, {'ваша речь','your speech'} }, { V.Odds.has('law') and 15 or 0, {'знание законов','knowing the law'} }, { -7 * min(4, V.Prison and V.Prison.terms or 0), {'прошлые сроки','earlier terms'} } }, 2, 75)
end
-- openCase, hearing and the sentences live in 54_code.lua

function EduLaw.commitTheft()
  local cid = W.S(V.hero); local t = W.city(V.hero); local p = V.person
  if not cid or not t or t.ghost or not p then return false end
  if p.energy < 20 then return false, L('Нужно хотя бы 20 бодрости.', 'You need at least 20 energy.') end
  if not V.Week.spend(120) then return false, V.err end
  return App.tx(function()
    p.energy = p.energy - 10
    local gain = 12 + t.class * 8
    local chance = EduLaw.arrestChance(t, 20)
    local r = V.rollHero(100)
    if r <= chance then
      -- Caught! Open dated legal proceeding (NOT instant prison without trial!)
      EduLaw.openCase(cid, L('Кража', 'Theft'), gain * 2, 14, 3)
      for _, c in ipairs(Know.contacts) do if c.cid == cid then c.trust = max(0, c.trust - 18) end end
      return false, L('Задержание! Назначено судебное разбирательство через 3 дня.', 'Detained! Court hearing scheduled in 3 days.')
    else
      p.cash = p.cash + gain
      p.stress = clamp((p.stress or 0) + 8, 0, 100)
      return true, L('Украдено $', 'Stolen $') .. gain
    end
  end)
end

local CAUSES = {
  hunger = {'Умер от голода', 'Died of hunger'}, illness = {'Умер от болезни', 'Died of illness'},
  exhaustion = {'Не выдержало здоровье', 'Health gave out'}, age = {'Умер от старости', 'Died of old age'},
  violence = {'Погиб в опасном деле', 'Killed on a dangerous job'}, road = {'Погиб в дороге', 'Died on the road'},
  heart = {'Умер от сердца', 'Died of a heart attack'}, tb = {'Умер от туберкулёза', 'Died of tuberculosis'}, ulcer = {'Умер от язвы', 'Died of an ulcer'},
  tumor = {'Умер от опухоли', 'Died of a tumour'}, sugar = {'Умер от диабета', 'Died of diabetes'}, side = {'Умер от аппендицита', 'Died of appendicitis'},
  verdict = {'Казнён по приговору суда', 'Executed by sentence of the court'},
  work = {'Погиб на работе', 'Killed at work'}, crash = {'Погиб в аварии', 'Killed in a crash'}, crime = {'Погиб от рук грабителей', 'Killed by robbers'},
  luck = {'Погиб по нелепой случайности', 'Killed by absurd chance'}, fire = {'Погиб при взрыве газа', 'Killed by a gas blast'}, river = {'Погиб, спасая ребёнка', 'Died saving a child'},
  food = {'Умер, отравившись грибами', 'Poisoned by mushrooms'}, rabies = {'Умер от бешенства', 'Died of rabies'}, fall = {'Погиб, упав с крыши', 'Fell off a roof'}, bone = {'Умер, подавившись костью', 'Choked on a fish bone'},
}
function EduLaw.epitaph()
  local p = V.person
  local c = CAUSES[p.deathCause or 'exhaustion'] or CAUSES.exhaustion
  local how = L(c[1], c[2])
  if V.ru and p.sex == 2 then how = how:gsub('^Умер([ ,])', 'Умерла%1'):gsub('^Погиб ', 'Погибла '):gsub('^Казнён', 'Казнена') end
  return how .. ', ' .. W.shortPlace(V.hero) .. ', ' .. Hero.age(p) .. L(' л.', ' y')
end

-- What remains of a life, in a few lines
function EduLaw.lifeSummary()
  local p = V.person
  local out = {}
  local homes, best = 0, nil
  homes = V.Items and #V.Items.allProps() or 0
  for _, c in ipairs(Know.contacts) do if not best or (c.trust or 0) > best.trust then best = c end end
  out[#out + 1] = L('Прожито в игре: ','Lived in the game: ') .. fl((V.elapsed or 0) / 365) .. L(' г. ',' y ') .. ((V.elapsed or 0) % 365) .. L(' дн. Трудовой стаж: ',' d. Weeks worked: ') .. (p.weeksExp or 0) .. L(' нед.','.')
  out[#out + 1] = L('Осталось: ','Left behind: ') .. V.dollars(p.cash) .. (homes > 0 and (L(', домов: ',', houses: ') .. homes) or '') .. ((V.Biz and #V.Biz.firms > 0) and (L(', предприятий: ',', firms: ') .. #V.Biz.firms) or '') .. '.'
  local top, lvl = 0, 0
  for k, v in pairs(p.crafts or {}) do if v > lvl then top, lvl = k, v end end
  if lvl > 0 then out[#out + 1] = L('Лучшее ремесло: ','Best craft: ') .. Hero.craftName(top) .. ' ' .. lvl .. '/100.' end
  if best and best.trust >= 30 then out[#out + 1] = L('Помнит и скучает: ','Remembered by: ') .. best.name .. '.' end
  if V.Past then
    local big = {}
    for i = 2, #V.Past.life do local e = V.Past.life[i]; if e[4] then big[#big + 1] = e[2] .. ': ' .. e[3] end end
    for i = max(1, #big - 2), #big do out[#out + 1] = big[i] end
  end
  if V.Story and V.Story.epitaphLine then local s = V.Story.epitaphLine(); if s then out[#out + 1] = s end end
  return out
end

function EduLaw.checkDeathBio()
  local p = V.person
  if p and not p.alive and not EduLaw.bioSaved then
    EduLaw.bioSaved = true
    if V.Jobs and V.Jobs.current then V.Jobs.current = nil; p.job = nil end
    local yrs = Hero.birthYear(p) .. '–' .. V.year
    local ep = EduLaw.epitaph()
    local full = table.concat(Hero.bioLines(p), '\n') .. '\n' .. table.concat(EduLaw.lifeSummary(), '\n') .. '\n' .. ep
    if Store then Store.saveCompletedBio(p.name, yrs, ep, full) end
    V.dirty = true
    V.screen = 'bio_end'
  end
end

local function onDayStep(p, led)
  -- 1. Recovery plan progress
  if EduLaw.recovery then
    EduLaw.recovery.daysLeft = EduLaw.recovery.daysLeft - 1
    Hero.heal(p, 3)
    if EduLaw.recovery.daysLeft <= 0 then
      p.illness = 0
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
      if crs.classesDone >= crs.classesNeed then graduate(crs, led) end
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
        else
          local near = curCountry == ln.country
          -- 1: Notice -> 2: Restructure offer -> 3: Collection -> 4: Court order -> 5: Contempt arrest (only if country law allows!)
          ln.stage = (ln.stage or 0) + 1
          if ln.stage >= 4 and ln.kind == 'biz' then pledge(ln, led)
          elseif ln.stage == 1 and led then
            led.stopReason = L('Просрочен платёж по кредиту: $', 'Loan payment overdue: $') .. ln.weeklyPay .. '.'
          elseif ln.stage == 3 and led then
            led.stopReason = L('Банк будет удерживать четверть жалованья.', 'The bank will take a quarter of your wages.')
          elseif ln.stage == 4 and led then
            led.stopReason = L('Судебное решение о взыскании долга', 'Court debt judgment issued')
          elseif ln.stage >= 5 and near and ln.kind ~= 'family' and EduLaw.countryLaw(ln.country).debtArrest and EduLaw.prisonDays == 0 then
            EduLaw.prisonDays = 7; ln.stage = 2
            if V.Prison then V.Prison.enter(7) end
            if led then led.stopReason = L('Арест за неисполнение решения суда по долгу (7 дн.)', 'Detained for defying court debt order (7d)') end
          end
        end
      end
    end
  end

  -- 4. Scheduled Court Hearing
  if EduLaw.prisonDays > 0 then V.Code.day(p, led); if not p.alive then return end
  else EduLaw.hearing(p, led) end

  if EduLaw.prisonDays > 0 then
    EduLaw.prisonDays = EduLaw.prisonDays - 1
    EduLaw.servedDays = (EduLaw.servedDays or 0) + 1
    p.stress = clamp((p.stress or 0) + 2, 0, 100)
    if EduLaw.prisonDays == 0 then
      V.log(L('Суд','Court'), L('Срок окончен, вы на свободе.', 'Sentence served, you are free.'))
      if led then led.stopReason = L('Срок окончен, вы на свободе.', 'Sentence served, you are free.') end
    end
  end
  EduLaw.checkDeathBio()
end

-- ============================================================================
-- UI SCREENS: Clinic ("Где лечиться?"), Study & Loans, Law/Court, Prison, Memorial Bio
-- ============================================================================
local function drawClinicScreen()
  local p = V.person; local cid = W.S(V.hero)
  V.header(L('Где лечиться', 'Getting treated'), L('Здоровье ','Health ') .. p.health .. '/100 · ' .. Hero.illName(p.illness) .. (EduLaw.recovery and (L(' · на поправку ещё ',' · recovering, ') .. EduLaw.recovery.daysLeft .. L(' дн.',' d')) or ''))
  local y = 72
  if (p.meds or 0) > 0 and (p.illness or 0) > 0 then
    V.btn(8, y, 464, 56, L('Принять своё лекарство (есть ','Take your medicine (have ') .. p.meds .. ')', function()
      App.tx(function() p.meds = p.meds - 1; p.illness = max(0, p.illness - 1); Hero.heal(p, 6) end)
    end)
    y = y + 64
  end
  if cid then
    local st, msg = EduLaw.localClinicState(cid)
    V.bold(16, y + 4, W.title(W.Cities()[cid]) .. ': ' .. msg, 448, 18)
    y = y + 34
    if st == 'open' then
      local fee = 6 + (p.illness or 0) * 4
      V.btn(8, y, 228, 60, L('К врачу · 2 ч · $','See a doctor · 2 h · $') .. fee, function()
        local ok, m = EduLaw.visitClinic(cid); V.err = ok and L('Врач осмотрел вас и назначил лечение.', 'The doctor examined you and prescribed treatment.') or m
      end)
      V.btn(244, y, 228, 60, L('Бесплатная очередь · 5 ч','Free queue · 5 h'), function()
        local ok, m = EduLaw.charityVisit(cid); V.err = ok and L('Вас приняли бесплатно. Поправка пойдёт медленнее.', 'You were seen for free. Recovery will be slower.') or m
      end)
      y = y + 70
    end
  end
  V.line(14, y, 466, y)
  V.bold(16, y + 8, L('Другие больницы рядом', 'Other hospitals nearby'), 448, 18)
  y = y + 36
  local list = EduLaw.findNearestClinics()
  local n = 0
  for _, h in ipairs(list) do
    if h.cid ~= cid and n < 4 and y + 76 <= 684 then
      n = n + 1
      local enNeed = h.cost and Hero.stepEnergy(p, h.cost) or 999
      local danger = (p.illness or 0) >= 2 or p.health <= 35 or enNeed > p.energy
      V.card(8, y, 464, 72)
      V.bold(16, y + 8, W.title(h.city), 310, 19)
      V.text(16, y + 38, (h.steps and (L('пешком, шагов: ','on foot, steps: ') .. h.steps) or L('только транспортом','by transport only')) .. (danger and L(' · пешком опасно',' · walking is risky') or ''), 316, 17)
      V.btn(334, y + 10, 130, 52, danger and L('Билеты','Tickets') or L('Маршрут','Route'), function()
        V.sel = h.hex
        if danger and cid then V.open('transit', 1) else V.screen = 'trip' end
      end)
      y = y + 80
    end
  end
  if n == 0 then V.text(16, y, L('Других открытых больниц не известно.', 'No other open hospitals are known.'), 448, 18) end
  V.bottom(V.go(cid and 'place' or 'hero'))
end

local function pctTxt(r) return string.format('%.1f%%', r * 100) end

local function drawPage(page)
  local p = V.person; local cid = W.S(V.hero); local t = W.city(V.hero)
  if cid and t and t.ghost then cid = nil end
  V.header(page == 1 and L('Учёба', 'Study') or page == 2 and L('Банк', 'Bank') or L('Суд и закон', 'Court and law'), cid and W.title(t) or nil)

  if page == 1 then
    local names = V.ru and {'грамотность','школа','училище','университет'} or {'literacy','school','college','university'}
    V.text(16, 76, L('Образование: ','Education: ') .. names[p.edu or 1] .. ' (' .. (p.edu or 1) .. L(' из 4) · интеллект ',' of 4) · intellect ') .. (p.stats and p.stats[4] or 5), 448, 18)
    local y = 106
    if EduLaw.course then
      local c = EduLaw.course
      local cTown = W.Cities()[c.cid]
      local sameTown = (cid == c.cid)
      V.bold(16, y, c.name .. (cTown and (' · ' .. W.title(cTown)) or ''), 448, 19)
      V.bar(y + 30, L('Занятия','Lessons'), c.classesDone, c.classesNeed)
      y = V.wrap(sameTown and L('Пары идут по вторникам, средам и четвергам вечером, если вы в городе и есть 14 бодрости. Пропущено: ', 'Classes run Tue, Wed and Thu evenings if you are in town with 14 energy. Missed: ') .. c.missed .. '.'
        or L('Вы уехали из города учёбы: пары пропускаются. Пропущено: ', 'You left the study town: classes are missed. Missed: ') .. c.missed .. '.', y + 72, 444, 24) + 8
      if sameTown then
        V.btn(8, y, 464, 58, L('Заниматься самому · 2 ч, 16 сил · +1 занятие','Study alone · 2 h, 16 energy · +1 lesson'), function()
          if EduLaw.lastSelfStudyDay == V.elapsed then V.err = L('Сегодня вы уже занимались.', 'You have already studied today.'); return end
          if p.energy < 24 then V.err = L('Нужно хотя бы 24 бодрости.', 'You need at least 24 energy.'); return end
          if not V.Week.spend(120) then return end
          EduLaw.lastSelfStudyDay = V.elapsed or 0
          p.energy = max(0, p.energy - 16)
          c.classesDone = c.classesDone + 1
          if c.classesDone >= c.classesNeed then graduate(c) end
        end)
      elseif cid and EduLaw.availableCourse(cid, c.targetEdu) then
        V.btn(8, y, 464, 58, L('Перевестись сюда · $12','Transfer here · $12'), function()
          if p.cash < 12 then V.err = L('Нужно $12.', 'You need $12.'); return end
          App.tx(function() p.cash = p.cash - 12; c.cid = cid end)
        end)
      elseif cTown then
        V.btn(8, y, 464, 58, L('Путь обратно: ','Way back: ') .. W.title(cTown), function() V.sel = cTown.cells[1]; V.screen = 'trip' end)
      end
      V.btn(8, y + 66, 464, 54, L('Бросить учёбу','Drop out'), function()
        V.confirm(L('Бросить учёбу?', 'Drop out?'), L('Пройденные занятия и плата за курс пропадут.', 'Finished lessons and the fee are lost.'), function() App.tx(function() EduLaw.course = nil end) end, L('Бросить','Drop out'))
      end)
      if EduLaw.bond then V.wrap(L('Курс оплатил работодатель: отработать ещё ', 'Your employer paid: work ') .. EduLaw.bond.weeks .. L(' нед., иначе вернуть часть платы.', ' more weeks or return part of the fee.'), y + 134, 444, 24) end
    elseif (p.edu or 1) >= 4 then
      y = V.wrap(L('Высшее образование получено. Вам открыты места врачей, юристов, учёных и банкиров.', 'You have a degree. Doctors, lawyers, scientists and bankers are open to you.'), y, 444, 26) + 10
      if cid and t.services and t.services[2] and t.services[2].open > 0 then
        V.btn(8, y, 464, 60, L('Практикум при университете · $35, 3 ч, 16 сил','University seminar · $35, 3 h, 16 energy'), function()
          if EduLaw.lastSelfStudyDay == V.elapsed then V.err = L('На сегодня хватит науки.', 'Enough science for today.'); return end
          if p.cash < 35 or p.energy < 20 then V.err = L('Нужно $35 и 20 бодрости.', 'You need $35 and 20 energy.'); return end
          if not V.Week.spend(180) then return end
          EduLaw.lastSelfStudyDay = V.elapsed
          p.cash = p.cash - 35; p.energy = p.energy - 16
          Hero.gainCraft(p, 13, 5); Hero.gainCraft(p, 14, 3)
        end)
      end
    else
      local nextTier = (p.edu or 1) + 1
      local crs = cid and EduLaw.availableCourse(cid, nextTier)
      if crs then
        V.bold(16, y, crs.name, 448, 20)
        y = V.wrap(L('Занятий: ', 'Lessons: ') .. crs.classes .. L(', вечером по вторникам, средам и четвергам. Можно совмещать с работой. После диплома интеллект +1.', ', evenings on Tue, Wed and Thu. Fits with a job. The diploma adds +1 intellect.'), y + 30, 444, 24) + 8
        V.btn(8, y, 464, 60, L('Записаться и оплатить · $','Enroll and pay · $') .. crs.fee, function()
          local ok, m = EduLaw.enroll(crs, false); V.err = not ok and m or nil
        end)
        y = y + 68
        if V.Jobs and V.Jobs.current then
          V.btn(8, y, 464, 60, L('Пусть платит работодатель · 8 недель стажа','Let the employer pay · 8 weeks bond'), function()
            local ok, m = EduLaw.enroll(crs, true); V.err = not ok and m or nil
          end)
          y = y + 68
        end
      elseif cid then
        y = V.wrap((nextTier == 4 and L('Университета','A university') or nextTier == 3 and L('Училища','A college') or L('Школы','A school')) .. L(' здесь нет.', ' is not available here.'), y, 444, 26) + 4
      end
      local near = EduLaw.findNearestSchools(crs and 4 or nextTier)
      if not (crs and nextTier == 4) and #near > 0 then
        V.bold(16, y + 6, crs and L('Где есть университет:', 'Where the university is:') or L('Ближайшие города, где учат:', 'Nearest towns that teach it:'), 448, 18)
        y = y + 34
        for i = 1, min(4, #near) do
          if y + 72 <= 772 then
            local s = near[i]
            V.card(8, y, 464, 70)
            V.bold(16, y + 8, W.title(s.city) .. ' · ~' .. s.distKm .. L(' км',' km'), 320, 19)
            V.text(16, y + 38, L('курс $','fee $') .. s.crs.fee .. L(' · комната $',' · room $') .. s.wkRent .. L('/нед · ','/wk · ') .. s.econTag, 320, 17)
            V.btn(340, y + 9, 124, 52, L('Маршрут','Route'), function() V.sel = s.hex; V.screen = 'trip' end)
            y = y + 78
          end
        end
      elseif not crs and #near == 0 then
        V.wrap(L('Нигде поблизости этому не учат. Загляните позже: школы открываются и закрываются.', 'Nobody teaches it nearby. Try later: schools open and close.'), y + 8, 444, 24)
      end
    end
  elseif page == 2 then
    local y = 74
    local any = false
    for _, ln in ipairs(EduLaw.loans) do
      if ln.principal > 0 and y < 480 then
        any = true
        local total = ln.principal + ln.accruedInt
        V.card(8, y, 464, 112)
        V.bold(16, y + 6, (ln.kind == 'family' and L('Семейный долг','Family debt') or ln.kind == 'student' and L('Учебный заём','Student loan') or ln.kind == 'biz' and L('Кредит на дело','Business loan') or L('Кредит','Loan')) .. ' · ' .. (total < 10000 and string.format('$%.2f', total) or V.dollars(math.ceil(total))), 444, 20)
        local stTxt = ({ [0] = L('платежи в срок','on time'), L('просрочка','overdue'), L('второе письмо банка','second notice'), L('удержание из жалованья','wage garnishment'), L('решение суда','court order') })[min(4, ln.stage or 0)]
        V.text(16, y + 34, pctTxt(ln.rate) .. L(' в год · ',' a year · ') .. V.money(ln.weeklyPay) .. L('/нед · ','/wk · ') .. stTxt, 444, 17)
        V.btn(14, y + 60, 224, 46, L('Внести ','Pay ') .. V.money(max(25, ln.weeklyPay * 4)), function()
          if not EduLaw.payLoan(ln, max(25, ln.weeklyPay * 4)) then V.err = L('Не хватает денег.', 'Not enough money.') end
        end)
        V.btn(242, y + 60, 224, 46, L('Закрыть весь','Pay off'), function()
          if not EduLaw.payLoan(ln, total) then V.err = L('Нужно ', 'You need ') .. V.dollars(math.ceil(total)) end
        end)
        y = y + 120
      end
    end
    if not any then V.text(16, y + 4, L('Кредитов у вас нет.', 'You have no loans.'), 448, 18); y = y + 32 end
    if cid then
      local lim = EduLaw.creditLimit()
      y = V.wrap(lim > 0 and L('Банк готов дать до ', 'The bank offers up to ') .. V.dollars(lim) .. L(' под 10,4% в год.', ' at 10.4% a year.')
        or L('Без работы, дела или дома банк даёт только учебный заём.', 'Without a job, business or house only a student loan is possible.'), y + 4, 444, 24) + 8
      local x = 8
      local function r2(n) local s = 10; while n / s >= 100 do s = s * 10 end; return fl(n / s) * s end
      for _, amt in ipairs(lim > 4000 and { r2(lim / 4), r2(lim / 2), r2(lim) } or {100, 400, 1000}) do
        if amt <= lim then
          V.btn(x, y, 149, 60, V.money(amt), function()
            local wk = math.ceil(amt * (amt > 4000 and 0.01 or 0.025))
            V.confirm(L('Взять кредит ', 'Take a loan of ') .. V.dollars(amt) .. '?', L('Платёж ', 'Payment ') .. V.dollars(wk) .. L(' в неделю, 10,4% годовых. После трёх просрочек банк удерживает четверть жалованья.', ' a week, 10.4% a year. After three missed payments the bank takes a quarter of your wages.'), function()
              local ok, m = EduLaw.takeLoan(amt, 0.104, wk, 'general', false); V.err = not ok and m or nil
            end, L('Взять','Take it'))
          end)
          x = x + 157
        end
      end
      if x > 8 then y = y + 70 end
      V.btn(8, y, 464, 60, L('Учебный заём $120 · 7,5% · $8 в неделю','Student loan $120 · 7.5% · $8 a week'), function()
        local g = false
        for _, c in ipairs(Know.contacts) do if (c.trust or 0) >= 60 then g = true end end
        local ok, m = EduLaw.takeLoan(120, 0.075, 8, 'student', g); V.err = not ok and m or nil
      end)
    else
      V.text(16, y + 8, L('Банк есть только в городе.', 'Banks are only in towns.'), 448, 18)
    end
  else
    local law = EduLaw.countryLaw(W.C(V.hero))
    local y = 76
    V.btn(284, 68, 188, 44, L('Кодекс страны','The code'), V.go('law_code'))
    V.bold(16, y, W.title(W.Countries()[W.C(V.hero)] or {}) or '', 260, 20)
    y = V.wrap((law.betRule == 0 and L('Ставки разрешены. ','Betting is allowed. ') or law.betRule == 1 and L('Ставки только по лицензии. ','Betting needs a licence. ') or L('Ставки запрещены. ','Betting is banned. '))
      .. (law.debtArrest and L('За долги могут посадить на неделю. ','Debtors may be jailed for a week. ') or L('За долги не сажают. ','No jail for debts. '))
      .. (law.courtIndep >= 7 and L('Суд независимый, адвокат часто помогает.','Courts are independent and a lawyer often helps.') or L('Суд зависим, на адвоката надежды мало.','Courts are not independent; a lawyer helps little.')), y + 38, 444, 24) + 10
    if EduLaw.legalCase then
      local lc = EduLaw.legalCase
      y = V.Code.card(lc, y)
    end
    if cid then
V.btn(8, y, 464, 60, L('Тёмные дела', 'Dark deeds'), V.go('street'))
    end
  end
  V.bottom(V.go(cid and 'place' or 'deals'))
end

local function drawBioEndScreen()
  local p = V.person
  if not p then V.screen = 'start'; return end
  V.header(L('Жизнь окончена', 'A life has ended'))
  V.bold(16, 92, p.name, 448, 30)
  V.text(16, 134, Hero.birthYear(p) .. '–' .. V.year, 448, 22)
  local y = V.wrap((EduLaw.epitaph() .. '.'):gsub('%.%.$', '.') .. (p.deathNote and ' ' .. p.deathNote or ''), 172, 444, 26) + 8
  V.line(14, y, 466, y); y = y + 10
  for _, s in ipairs(EduLaw.lifeSummary()) do y = V.wrap(s, y, 444, 26) + 8 end
  local lines = Hero.bioLines(p)
  local heirs = V.Family and #V.Family.heirs() or 0
  for i = 1, #lines do if y < (heirs > 0 and 420 or 500) then y = V.wrap(lines[i], y, 444, 22, 2) + 6 end end
  if heirs > 0 then V.btn(8, 496, 464, 64, L('Продолжить за своего ребёнка','Go on as your child'), V.go('heir')) end
  V.btn(8, 568, 464, 64, L('Начать новую жизнь','Start a new life'), function() V.inGame = false; V.Guide.newGame() end)
  V.btn(8, 640, 228, 58, L('Вечерняя газета','The evening paper'), V.go('obit'))
  V.btn(244, 640, 228, 58, L('Зал биографий','Hall of biographies'), function() V.inGame = false; V.open('roster', 3) end)
  V.btn(8, 706, 464, 58, L('На главный экран','Main screen'), function() V.inGame = false; V.screen = 'start' end)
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
  EduLaw.bond, EduLaw.charityDay, EduLaw.lastSelfStudyDay, EduLaw.visitDay, EduLaw.servedDays = nil, -99, -1, nil, 0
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
  week_end = function()
    local b = EduLaw.bond
    if b and V.Jobs and V.Jobs.current then
      b.weeks = b.weeks - 1
      if b.weeks <= 0 then EduLaw.bond = nil end
    end
  end,
  extra = function()
    local c = EduLaw.course
    return { lc = EduLaw.legalCase, rec = EduLaw.recovery, bond = EduLaw.bond, ch = EduLaw.charityDay, st = EduLaw.lastSelfStudyDay,
      v = EduLaw.visitDay, sd = EduLaw.servedDays, bio = EduLaw.bioSaved, fee = c and c.fee }
  end,
  setExtra = function(x)
    EduLaw.legalCase, EduLaw.recovery, EduLaw.bond = x.lc, x.rec, x.bond
    EduLaw.charityDay, EduLaw.lastSelfStudyDay, EduLaw.visitDay, EduLaw.servedDays = x.ch or -99, x.st or -1, x.v, x.sd or 0
    EduLaw.bioSaved = x.bio or false
    if EduLaw.course then EduLaw.course.fee = x.fee or 40 end
  end,
  pack = EduLaw.pack,
  unpack = EduLaw.unpack,
  deal_cards = function(cards)
    for _, l in ipairs(EduLaw.loans) do
      if l.principal > 0 then
        cards[#cards + 1] = { L('Кредит: ','Loan: ') .. V.dollars(math.ceil(l.principal + l.accruedInt)), function() V.open('bank', 1) end }
        break
      end
    end
    if EduLaw.course then
      cards[#cards + 1] = { L('Учёба: ','Course: ') .. EduLaw.course.classesDone .. '/' .. EduLaw.course.classesNeed, function() V.open('edu_law', 1) end }
    end
    if EduLaw.legalCase then
      cards[#cards + 1] = { L('Суд через ','Court in ') .. max(0, EduLaw.legalCase.dueDay - (V.elapsed or 0)) .. L(' дн.: ',' d: ') .. EduLaw.legalCase.charge, function() V.open('law', 1) end }
    end
  end,
  screens = {
    clinic = drawClinicScreen,
    edu_law = function() drawPage(1) end, bank = function() drawPage(2) end, law = function() drawPage(3) end,
    bio_end = drawBioEndScreen,
  },
})
