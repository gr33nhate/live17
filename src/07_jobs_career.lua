-- 07_jobs_career.lua: Manual Crafts, Educated White-Collar & Town Hall Careers, Position Ladder & Travel Leave Guard
local V = App.V
local fl, min, max, round, clamp = App.math.fl, App.math.min, App.math.max, App.math.round, App.math.clamp
local L, esc, unesc, roll = V.L, V.esc, V.unesc, V.roll
local W, Civic, Know, Hero = V.World, V.Civic, V.Know, V.Hero

-- Roles: { id, track, tier(1..4), ru, en, coeff, minEdu(1..4), loadType(1=light,2=normal,3=heavy), threshold, defaultCraft }
local ROLES = {
  -- Manual & Trade Roles (fast entry without diplomas, heavier stamina cost, moderate pay ceiling)
  {1,  'farm',  1, 'Подёнщик на ферме',     'Farm day-laborer',  0.55, 1, 3,  0,  8},
  {2,  'work',  1, 'Дворник службы',        'Municipal janitor', 0.60, 1, 2,  0, 10},
  {3,  'work',  1, 'Ученик мастерской',     'Workshop apprentice',0.58, 1, 2,  0,  3},
  {4,  'trade', 1, 'Подсобник лавки',       'Shop helper',       0.65, 1, 2, 15,  9},
  {5,  'work',  2, 'Мастер участка',        'Workshop artisan',  0.98, 1, 3, 25,  3},
  {6,  'trade', 2, 'Продавец-приказчик',    'Senior shop clerk', 0.92, 2, 1, 25,  9},
  {7,  'work',  3, 'Бригадир смены',        'Shift foreman',     1.22, 2, 2, 48,  3},
  -- Technical & Engineering (College / University)
  {8,  'eng',   2, 'Техник производства',   'Plant technician',  1.35, 3, 2, 45,  6},
  {9,  'eng',   3, 'Главный инженер цеха',  'Chief engineer',    1.95, 4, 1, 70,  6},
  -- Intellectual / White-Collar Professions (Require Education 2..4! Light stamina, high prestige & high income!)
  {10, 'fin',   2, 'Счетовод конторы',      'Junior bookkeeper', 1.20, 2, 1, 28, 11},
  {11, 'fin',   3, 'Бухгалтер предприятия', 'Senior accountant', 1.75, 3, 1, 52, 11},
  {12, 'fin',   4, 'Главный экономист',     'Chief economist',   2.55, 4, 1, 76, 11},
  {13, 'med',   2, 'Фельдшер приёмного',    'Clinic paramedic',  1.45, 3, 2, 42, 12},
  {14, 'med',   3, 'Лечащий врач',          'Attending doctor',  2.35, 4, 1, 68, 12},
  {15, 'med',   4, 'Главврач больницы',     'Chief physician',   3.10, 4, 1, 86, 12},
  {16, 'edu',   2, 'Школьный учитель',      'School teacher',    1.38, 3, 1, 40, 13},
  {17, 'edu',   4, 'Профессор кафедры',     'University professor',2.60,4, 1, 78, 13},
  {18, 'law',   3, 'Помощник адвоката',     'Legal counsel',     1.65, 3, 1, 50, 14},
  {19, 'law',   4, 'Городской прокурор',    'City prosecutor',   2.75, 4, 1, 80, 14},
  {20, 'press', 2, 'Репортёр газеты',       'Newspaper reporter',1.25, 2, 1, 30, 15},
  -- Civil Service & Politics Ladder (leads to Mayor candidacy!)
  {21, 'gov',   1, 'Писарь городской управы','Town hall clerk',  1.12, 2, 1, 22, 16},
  {22, 'gov',   2, 'Помощник чиновника',    'Official aide',     1.50, 3, 1, 44, 16},
  {23, 'gov',   3, 'Помощник мэра города',  'Deputy mayor aide', 2.05, 3, 1, 62, 16},
  {24, 'gov',   4, 'Глава гор. департамента','Department head',  2.65, 4, 1, 80, 16},
}

local GOOD_CRAFT = {
  [1]=3,[2]=3,[3]=3,[4]=6,[5]=7,[6]=3,[7]=6,[8]=2,[9]=1,[10]=2,[11]=1,[12]=1,[13]=4,[14]=7,
  [15]=3,[16]=5,[17]=5,[18]=3,[19]=3,[20]=6,[21]=6,[22]=5,[23]=4,[24]=4,[25]=5,[26]=3,[27]=6,
  [28]=2,[29]=2,[30]=1,[31]=3,[32]=6,[33]=6,
}

local Jobs = {
  current = nil,       -- { cid, roleId, craftId, posTitle, employer, basePay, weeklyPay, hireDay, shiftsDone, weeksWorked, load, leaveUntil }
  pendingEvent = nil,
  lastEventDay = -30,
  lastEventIdx = 0,
  leaveCallback = nil, -- pending travel action blocked by active job!
  leaveDestName = '',
  tabMode = 1,
}

function Jobs.roleDef(id) return ROLES[id] end
function Jobs.craftForCityPlant(t) return GOOD_CRAFT[t and t.items and t.items[1] or 1] or 3 end

function Jobs.effectivePay(p, basePay, craftId)
  local bonusPct = Hero.craftWageBonusPct(p, craftId)
  return round(basePay * (1.0 + bonusPct / 100.0)), bonusPct
end

function Jobs.tierLabel(tier)
  if tier >= 4 then return L('Руководитель (4/4)','Executive (4/4)')
  elseif tier == 3 then return L('Старший специалист (3/4)','Senior (3/4)')
  elseif tier == 2 then return L('Специалист (2/4)','Specialist (2/4)')
  else return L('Начальная позиция (1/4)','Entry level (1/4)') end
end

-- Build real available vacancies in city `t` across Manual, Intellectual & Government sectors,
-- dynamically modulated by the settlement's economic state ('boom' / 'stable' / 'stagnant' / 'decline')!
function Jobs.listVacancies(cid, categoryFilter, rawAll)
  local t = W.Cities()[cid]
  if not t or t.ghost then return {} end
  local baseW = Civic.meanWeeklyWage(t)
  if not baseW then return {} end
  local p = V.person
  local ec = Civic.econState and Civic.econState(t) or { id = 'stable', mult = 1.0, ratio = 0.85 }
  local shortage = ((t.d and t.d.jobs > t.d.work) and 1.08 or 1.0) * (ec.mult or 1.0)
  local weekBucket = fl((V.elapsed or 0) / 7)
  local cand = {}

  local function offer(roleId, empName, craftOverride, customTitle, cat)
    if categoryFilter and categoryFilter ~= cat then return end
    local r = ROLES[roleId]
    local craftId = craftOverride or r[10]
    local rawPay = max(10, round(baseW * r[6] * shortage))
    local wkPay, bPct = Jobs.effectivePay(p, rawPay, craftId)
    cand[#cand + 1] = {
      cid = cid, roleId = roleId, craftId = craftId, tier = r[3], cat = cat,
      title = customTitle or L(r[4], r[5]), employer = empName,
      basePay = rawPay, weeklyPay = wkPay, bonusPct = bPct,
      reqEdu = r[7], load = r[8], thresh = r[9]
    }
  end

  -- Category 1: Manual, Crafts & Trade
  if t.class == 1 or W.farmAt(t.cells[1]) then offer(1, L('Местное хозяйство','Local farm'), 8, nil, 1) end
  if W.B(t.cells[1]) == 3 or t.class >= 2 then
    offer(3, L('Кожевенная мастерская','Tannery & leather shop'), 1, L('Кожевник-скорняк','Tanner & leatherworker'), 1)
  end
  if t.services and t.services[18] and t.services[18].open > 0 then offer(2, L('Городская служба','Public works'), 10, nil, 1) end
  if t.business and t.business[19] and t.business[19].open > 0 then
    local _, sname = Civic.shopProfile(t, 1)
    offer(4, sname, 9, nil, 1)
    if t.class >= 2 then offer(6, sname, 9, nil, 1) end
  end
  if t.now > 0 then
    local cr = Jobs.craftForCityPlant(t)
    local pname = W.product(t, 1) .. ' №1'
    offer(3, pname, cr, Hero.craftName(cr) .. L(' (ученик)',' (apprentice)'), 1)
    offer(5, pname, cr, Hero.craftName(cr), 1)
    if t.now >= 2 then offer(7, pname, cr, nil, 1) end
  end

  -- Category 2: Educated / Intellectual Professions (Finance, Medicine, Education, Law, Engineering, Press)
  if t.class >= 2 or t.now > 0 then
    offer(10, L('Торговая контора','Trade office'), 11, nil, 2)
    offer(20, L('Редакция вестника','Town Gazette'), 15, nil, 2)
  end
  if t.now > 0 then
    local pname = W.product(t, 1) .. ' №1'
    offer(11, pname, 11, nil, 2)
    if t.now >= 2 then offer(8, pname, 6, nil, 2); offer(9, pname, 6, nil, 2) end
    if t.class >= 3 then offer(12, L('Городской банк','City Bank'), 11, nil, 2) end
  end
  if t.services and t.services[3] and t.services[3].open > 0 then
    offer(13, L('Городская больница','City Hospital'), 12, nil, 2)
    offer(14, L('Городская больница','City Hospital'), 12, nil, 2)
    if t.class >= 3 then offer(15, L('Городская больница','City Hospital'), 12, nil, 2) end
  end
  if t.services and t.services[1] and t.services[1].open > 0 then
    offer(16, L('Городская школа','Town School'), 13, nil, 2)
  end
  if t.services and t.services[2] and t.services[2].open > 0 then
    offer(17, L('Университет','University'), 13, nil, 2)
  end
  if t.class >= 2 then
    offer(18, L('Судебная палата','Court chamber'), 14, nil, 2)
    if t.class >= 3 then offer(19, L('Прокуратура города','Prosecutor office'), 14, nil, 2) end
  end

  -- Category 3: Civil Service & Politics (Town Hall -> Mayor's Assistant -> Department Head)
  offer(21, L('Ратуша и управа','Town Hall'), 16, nil, 3)
  if t.class >= 2 then
    offer(22, L('Аппарат управы','Municipal office'), 16, nil, 3)
    offer(23, L('Приёмная мэра','Mayor office'), 16, nil, 3)
  end
  if t.class >= 3 then
    offer(24, L('Магистрат города','City Magistrate'), 16, nil, 3)
  end

  if rawAll or ec.id == 'boom' then return cand end

  -- Filter vacancies by city economic health so depressed villages/towns truly lack jobs!
  local out = {}
  local pct = round((ec.ratio or 0.8) * 100)
  for idx, v in ipairs(cand) do
    local h = roll(cid * 43 + v.roleId * 7 + idx, weekBucket + 301, 100)
    if h <= pct then out[#out + 1] = v end
  end
  -- Active industrial cities keep at least 1 opening so major factories aren't completely locked
  if #out == 0 and #cand > 0 and (t.now or 0) > 0 then
    out[1] = cand[(weekBucket % #cand) + 1]
  end
  return out
end

-- Regional Newspaper Job Bulletin: suggests booming / hiring neighbor cities when local jobs are scarce or low-paid!
function Jobs.findRegionalLeads(fromCid, preferredCat)
  local leads = {}
  local hx, hy = W.xy(V.hero)
  for cid, c in ipairs(W.Cities()) do
    if cid ~= fromCid and not c.ghost then
      local ec = Civic.econState and Civic.econState(c) or { id = 'stable', tag = '' }
      if ec.id ~= 'decline' then
        local vacs = Jobs.listVacancies(cid, preferredCat, false)
        if #vacs == 0 then vacs = Jobs.listVacancies(cid, nil, false) end
        if #vacs > 0 then
          -- Highlight diverse signature openings per city (factory/clinic/university/office) instead of identical titles!
          local eligible = {}
          for _, v in ipairs(vacs) do
            if not V.person or (V.person.edu or 1) >= (v.reqEdu or 1) then eligible[#eligible + 1] = v end
          end
          local pool = #eligible > 0 and eligible or vacs
          table.sort(pool, function(a, b) return a.weeklyPay > b.weeklyPay end)
          local best = pool[((cid - 1) % min(3, #pool)) + 1]
          local cx, cy = W.xy(c.cells[1])
          local distKm = max(5, (math.abs(hx - cx) + math.abs(hy - cy)) * 5)
          local cost = W.routeCost(c.cells[1]) or (distKm * 3)
          local hasUni = (c.services and c.services[2] and c.services[2].open > 0) and true or false
          local tierBonus = ec.id == 'boom' and 220 or ec.id == 'stable' and 120 or 40
          leads[#leads + 1] = {
            cid = cid, city = c, hex = c.cells[1], distKm = distKm,
            econId = ec.id, econTag = ec.tag, count = #vacs,
            sample = best, hasUni = hasUni,
            score = tierBonus + best.weeklyPay - fl(cost * 0.8),
          }
        end
      end
    end
  end
  table.sort(leads, function(a, b) return a.score > b.score end)
  return leads
end

-- Check if employed hero qualifies for a direct promotion in current city!
function Jobs.findPromotion()
  local j = Jobs.current; local p = V.person
  if not j or not p or (j.weeksWorked or 0) < 2 then return nil end
  local all = Jobs.listVacancies(j.cid, nil, true)
  local best = nil
  for _, v in ipairs(all) do
    if v.craftId == j.craftId and (v.tier or 1) > (j.tier or 1) and v.weeklyPay > j.weeklyPay then
      local ok = Jobs.evaluate(p, v)
      if ok and (not best or v.weeklyPay > best.weeklyPay) then best = v end
    end
  end
  return best
end

function Jobs.evaluate(p, vac)
  if (p.health or 90) < App.cfg.healthHeavyLock and vac.load == 3 then
    return false, 0, L('Отказ: здоровье ниже 30 для тяжёлого труда', 'Refused: health < 30 for heavy labor')
  end
  if (p.edu or 1) < vac.reqEdu then
    local needTxt = vac.reqEdu == 4 and L('нужен диплом университета (4/4)', 'university degree (4/4) required')
      or vac.reqEdu == 3 and L('нужен колледж/училище (3/4)', 'college diploma (3/4) required')
      or L('нужен школьный аттестат (2/4)', 'school certificate (2/4) required')
    return false, 0, L('Отказ: ', 'Refused: ') .. needTxt
  end
  local craftLvl = Hero.craftLevel(p, vac.craftId or 3)
  local intBonus = (vac.craftId and vac.craftId >= 11) and ((p.stats and p.stats[4] or 5) * 2) or 0
  local sk = min(35, round(max(p.skills and p.skills.work or 5, craftLvl) * 0.5) + intBonus)
  local ex = min(25, (p.weeksExp or 0) * 3)
  local ed = min(15, ((p.edu or 1) - 1) * 5)
  local rc = (p.hasRec and 15 or 0)
  local ch = clamp(p.stats and p.stats[5] or 5, 1, 10)
  local tie = roll(vac.cid * 31 + vac.roleId, (V.elapsed or 0) + 500, 8) - 4
  local score = sk + ex + ed + rc + ch + tie
  if vac.thresh > 0 and score < vac.thresh then
    return false, score, L('Не хватило квалификации/стажа (балл ', 'Need more skill/tenure (score ') .. score .. '/' .. vac.thresh .. ')'
  end
  return true, score, L('Принят на должность!', 'Hired!')
end

function Jobs.apply(vac)
  local p = V.person
  local ok, _, msg = Jobs.evaluate(p, vac)
  if not ok then return false, msg end
  return App.tx(function()
    if Jobs.current then Jobs.quit() end
    Jobs.current = {
      cid = vac.cid, roleId = vac.roleId, craftId = vac.craftId or 3,
      posTitle = vac.title, tier = vac.tier or 1,
      employer = vac.employer, basePay = vac.basePay or vac.weeklyPay,
      weeklyPay = vac.weeklyPay, hireDay = V.elapsed or 0,
      shiftsDone = 0, weeksWorked = 0, load = vac.load, leaveUntil = 0,
    }
    p.job = vac.roleId
    p.jobTitle = vac.title .. ' · ' .. vac.employer
    Know.record(vac.cid, 'jobs', vac.title .. ' $' .. vac.weeklyPay .. L('/нед','/wk'), vac.employer, true)
    V.lastMsg = L('Вы приняты: ','Hired as: ') .. vac.title .. ' ($' .. vac.weeklyPay .. L('/нед)','/wk)')
    if V.log then V.log(L('Работа','Job'), L('Устроился на должность: ' .. vac.title .. ' (' .. vac.employer .. ', $' .. vac.weeklyPay .. '/нед).', 'Hired as ' .. vac.title)) end
    return true
  end), msg
end

function Jobs.quit()
  local j = Jobs.current; local p = V.person
  if not j or not p then return 0 end
  local earned = round(j.weeklyPay * min(5, j.shiftsDone or 0) / 5)
  p.cash = p.cash + earned
  Jobs.current = nil
  p.job = nil; p.jobTitle = nil
  V.dirty = true
  return earned
end

-- ============================================================================
-- INTERCITY TRAVEL GUARD WHEN EMPLOYED ("Почему дворник может молча уехать?")
-- ============================================================================
function Jobs.guardLeaveTown(destHex, proceedFn)
  local j = Jobs.current
  local destCid = destHex and W.S(destHex) or nil
  if not j or destCid == j.cid or (V.elapsed or 0) < (j.leaveUntil or 0) then
    return proceedFn()
  end
  Jobs.leaveCallback = proceedFn
  Jobs.leaveDestName = W.shortPlace(destHex)
  V.err = nil
  V.screen = 'job_leave'
  return false
end

local function drawJobLeavePrompt()
  local j = Jobs.current; local p = V.person
  if not j or not Jobs.leaveCallback then V.screen = 'map'; return end
  local earnedNow = round(j.weeklyPay * min(5, j.shiftsDone or 0) / 5)
  V.header(L('Работа держит в городе!', 'Active Job in Town!'))
  V.card(8, 72, 464, 128)
  V.bold(16, 82, (j.posTitle or L('Сотрудник','Employee')) .. ' (' .. j.employer .. ')', 444, 19)
  V.wrap(L('Вы числитесь на работе в этом городе ($' .. j.weeklyPay .. '/нед). Нельзя просто бросить смены и уехать в ' .. Jobs.leaveDestName .. ' без решения:',
           'You are employed in this town ($' .. j.weeklyPay .. '/wk). Choose how to handle your job before leaving for ' .. Jobs.leaveDestName .. ':'), 114, 444, 21)

  V.btn(8, 224, 464, 68, L('Уволиться, получить расчёт (+$' .. earnedNow .. ') и ехать', 'Resign, collect earned pay (+$' .. earnedNow .. ') & depart'), function()
    local cb = Jobs.leaveCallback; Jobs.leaveCallback = nil
    App.tx(function() Jobs.quit() end)
    cb()
  end)

  local canLeave7 = (j.weeksWorked or 0) >= 1 or (j.tier or 1) >= 2 or p.hasRec
  V.btn(8, 304, 464, 68, canLeave7 and L('Взять отпуск без оплаты на 7 дней и ехать', 'Take 7-day unpaid leave & depart')
                                   or L('Отпуск недоступен (нужна хотя бы 1 отработанная нед.)', 'Unpaid leave locked (work 1 full week first)'), function()
    if not canLeave7 then V.err = L('Отработайте хотя бы 1 неделю для отпуска','Work at least 1 week first'); return end
    local cb = Jobs.leaveCallback; Jobs.leaveCallback = nil
    App.tx(function() j.leaveUntil = (V.elapsed or 0) + 7 end)
    cb()
  end)

  V.btn(8, 384, 464, 64, L('Остаться в городе (отменить поездку)', 'Stay in town (cancel trip)'), function()
    Jobs.leaveCallback = nil; V.screen = 'place'
  end)
  V.bottom(function() Jobs.leaveCallback = nil; V.screen = 'map' end)
end

-- Execute 1 work shift (8h) + level up specific craft/profession + check Wednesday choice
function Jobs.workShift(tempo)
  local j = Jobs.current; local p = V.person
  if not j or not p then return 0, false end
  if (V.elapsed or 0) < (j.leaveUntil or 0) and W.S(V.hero) ~= j.cid then
    return 0, nil -- On approved unpaid leave!
  end
  local t = W.Cities()[j.cid]
  if not t or t.ghost or W.S(V.hero) ~= j.cid then
    Jobs.quit()
    return 0, L('Уволен за неявку (вы не вернулись в город работы)', 'Dismissed for absence (left employer town)')
  end
  if (p.chronic or 0) > 0 and j.load == 3 and V.rollHero(100) <= 18 then
    p.illness = max(p.illness or 0, 1)
    return 0, L('Приступ кашля от пыли в цехе — смена прервана!', 'Dust triggered a coughing fit — shift interrupted!')
  end
  local ePerHour = (j.load == 1 and 3 or j.load == 2 and 5 or 7) + (tempo == 'hard' and 2 or 0)
  local totalE = ePerHour * 8
  if p.energy - totalE < App.cfg.energyStop then
    return 0, L('Сильное истощение — смена остановлена для отдыха!', 'Exhausted — shift stopped for rest!')
  end
  p.energy = max(0, p.energy - totalE)
  if tempo == 'hard' then p.stress = clamp((p.stress or 0) + 6, 0, 100) end
  local gainMult = (p.stress or 0) >= App.cfg.burnoutStress and 0.5 or (tempo == 'mentor' and 1.5 or 1.0)
  Hero.gainCraft(p, j.craftId or 3, max(1, round(2 * gainMult)))
  j.weeklyPay = Jobs.effectivePay(p, j.basePay or j.weeklyPay, j.craftId or 3)
  j.shiftsDone = (j.shiftsDone or 0) + 1
  -- Working in Journalism (15) or Town Hall/Politics (16) builds public fame in town!
  if (j.craftId == 15 or j.craftId == 16) and V.Politics and V.Politics.addFame then
    V.Politics.addFame(j.cid, j.roleId == 23 and 2 or 1)
  end
  V.hour = min(22, (V.hour or 8) + 8)

  -- Varied workplace situations with a 21-day cooldown (no repetitive every-Wednesday spam!)
  local nowEl = V.elapsed or 0
  if V.weekday() == 3 and not Jobs.pendingEvent and (nowEl - (Jobs.lastEventDay or -30)) >= 21 and V.rollHero(100) <= 28 then
    Jobs.lastEventDay = nowEl
    local extraPay = max(5, round(j.weeklyPay * 0.16))
    local halfPay = max(2, round(extraPay * 0.5))
    local pick = (((Jobs.lastEventIdx or 1) - 1 + V.rollHero(3)) % 4) + 1
    Jobs.lastEventIdx = pick

    if pick == 1 then
      Jobs.pendingEvent = {
        title = L('Срочный заказ на участке', 'Urgent Order on Shift'),
        desc = L('Поступил горящий заказ (' .. j.employer .. '). Начальник предлагает двойную оплату за вечер (+$' .. extraPay .. '), но полная задержка сорвёт вечерние занятия.',
                 'A rush order arrived. Boss offers +$' .. extraPay .. ' for evening overtime, which conflicts with evening study.'),
        opts = {
          { L('Взять подработку (+$' .. extraPay .. ', -' .. (ePerHour * 2) .. ' сил, +7 напр.)', 'Work late (+$' .. extraPay .. ', +7 stress)'), function()
            App.tx(function()
              p.cash = p.cash + extraPay; p.energy = max(0, p.energy - ePerHour * 2); V.hour = 20
              p.stress = clamp((p.stress or 0) + 7, 0, 100); p.hasRec = true; Jobs.pendingEvent = nil
            end)
          end },
          { L('Помочь 1 час (+$' .. halfPay .. ', успеть на учёбу)', 'Help 1h (+$' .. halfPay .. ', keep evening)'), function()
            App.tx(function()
              p.cash = p.cash + halfPay; p.energy = max(0, p.energy - ePerHour)
              p.stress = clamp((p.stress or 0) + 3, 0, 100); Jobs.pendingEvent = nil
            end)
          end },
          { L('Отказаться и уйти вовремя', 'Decline & leave on time'), function()
            App.tx(function() Jobs.pendingEvent = nil end)
          end },
        }
      }
    elseif pick == 2 then
      Jobs.pendingEvent = {
        title = L('Обучение стажёра', 'Mentoring a Newcomer'),
        desc = L('В ' .. j.employer .. ' прислали неопытного новичка. Если взяться его обучать — потеряете темп, но заработаете авторитет и рост мастерства.',
                 'A green rookie joined your unit. Coaching them takes patience, but earns respect and skill mastery.'),
        opts = {
          { L('Взять шефство (+4 к навыку, рекомендация, +5 напр.)', 'Mentor rookie (+4 skill, rec, +5 stress)'), function()
            App.tx(function()
              Hero.gainCraft(p, j.craftId or 3, 4); p.hasRec = true
              p.stress = clamp((p.stress or 0) + 5, 0, 100); Jobs.pendingEvent = nil
            end)
          end },
          { L('Показать только основы (+2 к навыку)', 'Show basics (+2 skill)'), function()
            App.tx(function() Hero.gainCraft(p, j.craftId or 3, 2); Jobs.pendingEvent = nil end)
          end },
          { L('Заниматься только своей нормой', 'Focus on own quota'), function()
            App.tx(function() Jobs.pendingEvent = nil end)
          end },
        }
      }
    elseif pick == 3 then
      local fine = max(4, round(j.weeklyPay * 0.12))
      Jobs.pendingEvent = {
        title = L('Брак в партии / Ошибка в отчёте', 'Batch Defect / Audit Glitch'),
        desc = L('Перед сдачей обнаружилась чужая недоделка. Если промолчать — могут оштрафовать всю смену на $' .. fine .. '; если исправить самому — потратите силы.',
                 'Someone left a flaw before inspection. Fixing it yourself costs stamina; ignoring it risks a $' .. fine .. ' shift fine.'),
        opts = {
          { L('Исправить самому (-14 сил, +3 к навыку, премия +$' .. halfPay .. ')', 'Fix it yourself (-14 en, +3 skill, +$' .. halfPay .. ')'), function()
            App.tx(function()
              p.energy = max(0, p.energy - 14); p.cash = p.cash + halfPay
              Hero.gainCraft(p, j.craftId or 3, 3); Jobs.pendingEvent = nil
            end)
          end },
          { L('Доложить старшему по инструкции (+4 напр.)', 'Report formally (+4 stress)'), function()
            App.tx(function() p.stress = clamp((p.stress or 0) + 4, 0, 100); Jobs.pendingEvent = nil end)
          end },
          { L('Авось пронесёт (риск вычета -$' .. fine .. ')', 'Hope nobody notices (risk -$' .. fine .. ')'), function()
            App.tx(function()
              if V.rollHero(100) <= 55 then p.cash = max(0, p.cash - fine) end
              Jobs.pendingEvent = nil
            end)
          end },
        }
      }
    else
      Jobs.pendingEvent = {
        title = L('Рацпредложение на работе', 'Efficiency Idea at Work'),
        desc = L('Вы заметили, как ускорить процесс в «' .. j.employer .. '». Оформление займёт вечер, зато поднимет оклад и репутацию!',
                 'You spotted a way to streamline work at ' .. j.employer .. '. Drafting it raises your base pay!'),
        opts = {
          { L('Внедрить идею (-12 сил, постоянный оклад +$3/нед!)', 'Implement idea (-12 en, base pay +$3/wk!)'), function()
            App.tx(function()
              p.energy = max(0, p.energy - 12); j.basePay = (j.basePay or j.weeklyPay) + 3
              j.weeklyPay = Jobs.effectivePay(p, j.basePay, j.craftId or 3)
              V.log(L('Карьера','Career'), L('Рацпредложение принято! Новый оклад: $' .. j.weeklyPay .. '/нед.', 'Pay raised to $' .. j.weeklyPay .. '/wk!'))
              Jobs.pendingEvent = nil
            end)
          end },
          { L('Поделиться с коллегами (+дружба на работе)', 'Share with coworkers (+trust)'), function()
            App.tx(function()
              p.mood = clamp((p.mood or 60) + 8, 0, 100)
              for _, c in ipairs(Know.contacts) do if c.cid == j.cid then c.trust = clamp((c.trust or 20) + 6, 0, 100) end end
              Jobs.pendingEvent = nil
            end)
          end },
          { L('Не высовываться (сберечь силы)', 'Keep quiet (save energy)'), function()
            App.tx(function() Jobs.pendingEvent = nil end)
          end },
        }
      }
    end
    return 1, 'event'
  end
  return 1, nil
end

function Jobs.closePayWeek()
  local j = Jobs.current; local p = V.person
  if not j or not p then return 0 end
  local mult = V.weekTempo == 'hard' and 1.15 or V.weekTempo == 'mentor' and 0.90 or 1.0
  local pay = round(j.weeklyPay * min(6, j.shiftsDone or 0) / 5 * mult)
  p.cash = p.cash + pay
  j.shiftsDone = 0
  j.weeksWorked = (j.weeksWorked or 0) + 1
  p.weeksExp = (p.weeksExp or 0) + 1
  -- Long-term work trains physical or mental attributes (+1 every 4 weeks, cap 10)!
  if j.weeksWorked % 4 == 0 then
    p.hasRec = true
    if p.stats then
      if j.load == 3 then p.stats[1] = min(10, (p.stats[1] or 5) + 1) -- Strength from heavy work
      elseif j.load == 2 then p.stats[2] = min(10, (p.stats[2] or 5) + 1) -- Endurance
      elseif (j.craftId or 0) == 16 or (j.craftId or 0) == 15 then p.stats[5] = min(10, (p.stats[5] or 5) + 1) -- Charisma
      elseif (j.craftId or 0) >= 11 then p.stats[4] = min(10, (p.stats[4] or 5) + 1) -- Intellect
      else p.stats[3] = min(10, (p.stats[3] or 5) + 1) end -- Agility
    end
    Know.addContact(L('Наставник ','Supervisor ') .. Civic.mayor({originId = j.cid + 3}), j.employer, j.cid, 10)
  end
  return pay
end

local function drawJobsScreen()
  local cid = W.S(V.hero); local t = W.city(V.hero); local p = V.person
  if not cid or not t then V.screen = 'place'; return end
  local ec = Civic.econState and Civic.econState(t) or { id = 'stable', tag = L('Стабильно','Stable') }
  V.header(L('Работа · ', 'Jobs · ') .. W.title(t) .. ' [' .. ec.tag .. ']')
  V.tabs({L('Ремёсла','Trades'), L('ВУЗ/Офис','Educated'), L('Ратуша','Gov'), L('Газета','Region')})
  local cat = V.filter or 1

  -- Tab 4: Regional Newspaper Job Bulletin across neighboring cities!
  if cat == 4 then
    V.bold(16, 202, L('Из свежих газет: где сейчас ищут людей', 'Regional Newspaper: Booming Towns & Jobs'), 448, 17)
    local leads = Jobs.findRegionalLeads(cid, nil)
    if #leads == 0 then
      V.wrap(L('В ближайших городах сейчас тихо — новых крупных наборов в прессе не отмечено.', 'No major hiring waves reported in nearby cities right now.'), 238, 444, 20)
    else
      for i = 1, min(4, #leads) do
        local ld = leads[i]; local y = 232 + (i - 1) * 96
        local uniStr = ld.hasUni and L(' · ВУЗ',' · Uni') or ''
        V.card(8, y, 464, 88)
        V.bold(16, y + 7, W.title(ld.city) .. ' [' .. ld.econTag .. '] · ~' .. ld.distKm .. L(' км',' km') .. uniStr, 322, 17)
        V.text(16, y + 34, ld.sample.title .. ' · $' .. ld.sample.weeklyPay .. L('/нед','/wk'), 322, 16)
        V.text(16, y + 56, ld.sample.employer .. L(' (всего вакансий: ',' (openings: ') .. ld.count .. ')', 322, 14)
        V.btn(338, y + 18, 124, 52, L('В путь >','Travel >'), function()
          V.sel = ld.hex; V.screen = 'trip'
        end)
      end
    end
    V.bottom(V.go('place'))
    return
  end

  if Jobs.current then
    local j = Jobs.current
    local crLvl = Hero.craftLevel(p, j.craftId or 3)
    local crBonus = Hero.craftWageBonusPct(p, j.craftId or 3)
    local promo = Jobs.findPromotion()
    V.card(8, 200, 464, 90)
    V.bold(16, 206, (j.posTitle or p.jobTitle or L('Работа','Job')) .. ' · ' .. Jobs.tierLabel(j.tier or 1), 320, 16)
    V.text(16, 232, j.employer .. ' · $' .. j.weeklyPay .. L('/нед (+','/wk (+') .. crBonus .. '%)', 320, 16)
    V.text(16, 256, Hero.craftName(j.craftId) .. ': ' .. crLvl .. '/100 · ' .. L('Смен ','Shifts ') .. j.shiftsDone .. '/5', 320, 15)
    if promo then
      V.btn(334, 206, 130, 38, L('Повышение!','Promote!'), function()
        Jobs.apply(promo)
      end)
      V.btn(334, 248, 130, 36, L('Уволиться','Resign'), function() App.tx(function() Jobs.quit() end) end)
    else
      V.btn(336, 216, 126, 56, L('Уволиться','Resign'), function() App.tx(function() Jobs.quit() end) end)
    end
  end

  local vacs = Jobs.listVacancies(cid, cat)
  local startY = Jobs.current and 298 or 204
  local perPage = Jobs.current and 4 or 5
  local pages = max(1, math.ceil(#vacs / perPage))
  V.page = clamp(V.page or 1, 1, pages)
  local eduNames = {'Грамота','Школа','Колледж','ВУЗ'}
  local eduNamesEn = {'Basic','School','College','Univ.'}
  for k = 1, perPage do
    local v = vacs[(V.page - 1) * perPage + k]
    if v then
      local y = startY + (k - 1) * 74
      V.card(8, y, 464, 68)
      local bTag = (v.bonusPct or 0) > 0 and (' (+' .. v.bonusPct .. '%)') or ''
      local eduReq = (V.ru and eduNames or eduNamesEn)[v.reqEdu or 1]
      V.bold(16, y + 6, v.title .. ' · $' .. v.weeklyPay .. L('/нед','/wk') .. bTag, 322, 17)
      V.text(16, y + 34, v.employer .. ' · [' .. eduReq .. '] · ' .. Hero.craftName(v.craftId), 322, 15)
      V.btn(340, y + 9, 122, 50, L('Устроиться','Apply'), function()
        local ok, msg = Jobs.apply(v)
        V.err = not ok and msg or nil
      end)
    end
  end
  if pages > 1 then
    if V.page > 1 then V.btn(8, 598, 110, 44, '<', function() V.page = V.page - 1 end) end
    V.text(124, 608, V.page .. ' / ' .. pages, 232, 18, true)
    if V.page < pages then V.btn(362, 598, 110, 44, '>', function() V.page = V.page + 1 end) end
  elseif #vacs <= 1 then
    -- Automatically surface newspaper leads from booming neighboring cities when local vacancies are scarce!
    local yNews = startY + (#vacs * 74) + 8
    if #vacs == 0 then
      V.wrap(L('В этом поселении сейчас нет открытых вакансий по профилю (' .. ec.tag .. '). Объявления из свежей газеты по соседним городам:',
               'No local openings in this category (' .. ec.tag .. '). Regional newspaper job ads nearby:'), yNews, 444, 18)
      yNews = yNews + 48
    else
      V.bold(16, yNews, L('В газете пишут — больше вакансий у соседей:', 'Newspaper ads — booming neighbor towns:'), 448, 16)
      yNews = yNews + 26
    end
    local leads = Jobs.findRegionalLeads(cid, cat)
    for i = 1, min(2, #leads) do
      local ld = leads[i]
      if yNews + 76 <= 618 then
        V.card(8, yNews, 464, 72)
        V.bold(16, yNews + 6, W.title(ld.city) .. ' [' .. ld.econTag .. '] · ~' .. ld.distKm .. L(' км',' km'), 320, 16)
        V.text(16, yNews + 34, ld.sample.title .. ' · $' .. ld.sample.weeklyPay .. L('/нед','/wk'), 320, 15)
        V.btn(336, yNews + 11, 126, 50, L('Ехать >','Go >'), function() V.sel = ld.hex; V.screen = 'trip' end)
        yNews = yNews + 78
      end
    end
  end
  V.bottom(V.go('place'))
end

function Jobs.pack()
  local j = Jobs.current
  if not j then return '' end
  return table.concat({
    j.cid, j.roleId, esc(j.employer), j.weeklyPay, j.hireDay, j.shiftsDone,
    j.weeksWorked, j.load, j.craftId or 3, j.basePay or j.weeklyPay,
    esc(j.posTitle or ''), j.tier or 1, j.leaveUntil or 0
  }, ':')
end

function Jobs.unpack(raw)
  Jobs.current = nil; Jobs.pendingEvent = nil; Jobs.leaveCallback = nil
  if not raw or raw == '' then return end
  local p = {}
  for x in (raw .. ':'):gmatch('([^:]*):') do p[#p + 1] = x end
  if #p >= 8 and p[1] ~= '' then
    local rid = tonumber(p[2]) or 1
    local r = ROLES[rid] or ROLES[1]
    local posT = (p[11] and p[11] ~= '') and unesc(p[11]) or L(r[4], r[5])
    Jobs.current = {
      cid = tonumber(p[1]), roleId = rid, employer = unesc(p[3]),
      weeklyPay = tonumber(p[4]), hireDay = tonumber(p[5]), shiftsDone = tonumber(p[6]),
      weeksWorked = tonumber(p[7]), load = tonumber(p[8]),
      craftId = tonumber(p[9]) or r[10] or 3, basePay = tonumber(p[10]) or tonumber(p[4]),
      posTitle = posT, tier = tonumber(p[12]) or r[3] or 1, leaveUntil = tonumber(p[13]) or 0,
    }
    if V.person then
      V.person.job = Jobs.current.roleId
      V.person.jobTitle = posT .. ' · ' .. Jobs.current.employer
    end
  end
end

V.Jobs = Jobs
App.reg('jobs_career', {
  workShift = Jobs.workShift,
  closePayWeek = Jobs.closePayWeek,
  quit = Jobs.quit,
  guardLeaveTown = Jobs.guardLeaveTown,
  pack = Jobs.pack,
  unpack = Jobs.unpack,
  place_actions = function(t, acts)
    acts[#acts + 1] = { L('Биржа труда и карьера', 'Jobs & career ladder'), function() V.filter = 1; V.err = nil; V.screen = 'jobs' end }
  end,
  deal_cards = function(cards)
    if Jobs.current then
      cards[#cards + 1] = {
        (Jobs.current.posTitle or L('Работа','Job')) .. ': $' .. Jobs.current.weeklyPay .. L('/нед (', '/wk (') .. Jobs.current.shiftsDone .. '/5)',
        V.go('jobs')
      }
    end
  end,
  screens = { jobs = drawJobsScreen, job_leave = drawJobLeavePrompt },
})
