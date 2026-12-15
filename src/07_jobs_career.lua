-- 07_jobs_career.lua: Real vacancies, 100-pt hiring check, Worker & Engineer career tracks, shift choices & 4-week reviews
local V = App.V
local fl, min, max, round, clamp = App.math.fl, App.math.min, App.math.max, App.math.round, App.math.clamp
local L, Ltbl, esc, unesc, roll = V.L, V.Ltbl, V.esc, V.unesc, V.roll
local W, Civic, Know, Hero = V.World, V.Civic, V.Know, V.Hero

-- Career roles: { id, track, tier, ru, en, coeff, minEdu, loadType(1=light,2=normal,3=heavy), threshold }
local ROLES = {
  {1, 'farm',  1, 'Подёнщик на ферме',  'Farm day-laborer', 0.55, 1, 3,  0},
  {2, 'work',  1, 'Дворник службы',     'Municipal janitor',0.60, 1, 2,  0},
  {3, 'work',  1, 'Ученик слесаря',     'Apprentice fitter',0.55, 1, 2,  0},
  {4, 'trade', 1, 'Подсобник лавки',    'Shop helper',      0.65, 1, 2, 20},
  {5, 'work',  2, 'Слесарь цеха',       'Workshop fitter',  1.00, 1, 3, 25},
  {6, 'trade', 2, 'Продавец-кассир',    'Shop clerk',       0.90, 2, 1, 25},
  {7, 'work',  3, 'Мастер смены',       'Shift master',     1.25, 2, 2, 50},
  {8, 'eng',   2, 'Техник производства','Plant technician', 1.15, 3, 2, 50},
  {9, 'eng',   3, 'Инженер цеха',       'Plant engineer',   1.60, 4, 1, 75},
}

local Jobs = {
  current = nil, -- { cid, roleId, employer, weeklyPay, hireDay, shiftsDone, weeksWorked, recBonus }
  pendingEvent = nil, -- mid-week interactive shift event { title, desc, opts={ {lbl, fn} } }
}

function Jobs.roleDef(id) return ROLES[id] end

-- Map factory good ID (`1..33`) to specialized Craft ID (`1..10`)
local GOOD_CRAFT = {
  [1]=3,[2]=3,[3]=3,[4]=6,[5]=7,[6]=3,[7]=6,[8]=2,[9]=1,[10]=2,[11]=1,[12]=1,[13]=4,[14]=7,
  [15]=3,[16]=5,[17]=5,[18]=3,[19]=3,[20]=6,[21]=6,[22]=5,[23]=4,[24]=4,[25]=5,[26]=3,[27]=6,
  [28]=2,[29]=2,[30]=1,[31]=3,[32]=6,[33]=6,
}

function Jobs.craftForCityPlant(t)
  local g = t and t.items and t.items[1] or 1
  return GOOD_CRAFT[g] or 3
end

function Jobs.effectivePay(p, basePay, craftId)
  local bonusPct = Hero.craftWageBonusPct(p, craftId)
  return round(basePay * (1.0 + bonusPct / 100.0)), bonusPct
end

-- Build real available vacancies in city `t` from actual open plants, tanneries, shops, services & rural farms
function Jobs.listVacancies(cid)
  local t = W.Cities()[cid]
  if not t or t.ghost then return {} end
  local baseW = Civic.meanWeeklyWage(t)
  if not baseW then return {} end
  local p = V.person
  local out = {}
  local shortage = (t.d and t.d.jobs > t.d.work) and 1.12 or 1.0
  local function offer(roleId, empName, craftId, customTitle)
    local r = ROLES[roleId]
    local rawPay = max(12, round(baseW * r[6] * shortage))
    local wkPay, bPct = Jobs.effectivePay(p, rawPay, craftId)
    out[#out + 1] = {
      cid = cid, roleId = roleId, craftId = craftId,
      title = customTitle or L(r[4], r[5]), employer = empName,
      basePay = rawPay, weeklyPay = wkPay, bonusPct = bPct,
      reqEdu = r[7], load = r[8], thresh = r[9]
    }
  end
  if t.class == 1 or W.farmAt(t.cells[1]) then
    offer(1, L('Местное хозяйство', 'Local farm'), 8)
  end
  -- Leatherworking / Tannery guild in towns with pastures, livestock or footwear/apparel workshops!
  if W.B(t.cells[1]) == 3 or t.class >= 2 then
    offer(3, L('Кожевенная мастерская', 'Tannery & leather shop'), 1, L('Кожевник-скорняк', 'Tanner & leatherworker'))
  end
  if t.services and t.services[18] and t.services[18].open > 0 then
    offer(2, L('Городская управа', 'Town public works'), 10)
  end
  if t.business and t.business[19] and t.business[19].open > 0 then
    local _, sname = Civic.shopProfile(t, 1)
    offer(4, sname, 9)
    if t.class >= 2 then offer(6, sname, 9) end
  end
  if t.now > 0 then
    local cr = Jobs.craftForCityPlant(t)
    local pname = W.product(t, 1) .. ' №1'
    offer(3, pname, cr, Hero.craftName(cr) .. L(' (ученик)',' (apprentice)'))
    offer(5, pname, cr, Hero.craftName(cr))
    if t.now >= 2 then offer(7, pname, cr); offer(8, pname, 6) end
    if t.class >= 3 then offer(9, pname, 6) end
  end
  return out
end

-- TZ Candidate Scoring: up to 35 skill + 25 exp + 15 edu + 15 rec + 10 charisma (deterministic per day!)
function Jobs.evaluate(p, vac)
  if (p.health or 90) < App.cfg.healthHeavyLock and vac.load == 3 then
    return false, 0, L('Отказ: здоровье ниже 30 для тяжёлого труда', 'Refused: health < 30 for heavy labor')
  end
  if (p.edu or 1) < vac.reqEdu then
    local needTxt = vac.reqEdu == 4 and L('нужен диплом университета', 'university degree required')
      or vac.reqEdu == 3 and L('нужно училище/техникум', 'trade college required')
      or L('нужен школьный аттестат', 'school certificate required')
    return false, 0, L('Отказ: ', 'Refused: ') .. needTxt
  end
  local craftLvl = Hero.craftLevel(p, vac.craftId or 3)
  local sk = min(35, round(max(p.skills and p.skills.work or 5, craftLvl) * 0.5))
  local ex = min(25, (p.weeksExp or 0) * 3)
  local ed = min(15, ((p.edu or 1) - 1) * 5)
  local rc = (p.hasRec and 15 or 0)
  local ch = clamp(p.stats and p.stats[5] or 5, 1, 10)
  -- Reproducible daily tie-breaker per vacancy (reopening menu on same day gives exact same result!)
  local tie = roll(vac.cid * 31 + vac.roleId, (V.elapsed or 0) + 500, 8) - 4
  local score = sk + ex + ed + rc + ch + tie
  if vac.thresh > 0 and score < vac.thresh then
    return false, score, L('Не хватило опыта/навыка (балл ', 'Need more skill/experience (score ') .. score .. '/' .. vac.thresh .. ')'
  end
  return true, score, L('Принят!', 'Hired!')
end

function Jobs.apply(vac)
  local p = V.person
  local ok, _, msg = Jobs.evaluate(p, vac)
  if not ok then return false, msg end
  return App.tx(function()
    if Jobs.current then Jobs.quit() end
    Jobs.current = {
      cid = vac.cid, roleId = vac.roleId, craftId = vac.craftId or 3,
      employer = vac.employer, basePay = vac.basePay or vac.weeklyPay,
      weeklyPay = vac.weeklyPay, hireDay = V.elapsed or 0,
      shiftsDone = 0, weeksWorked = 0, load = vac.load,
    }
    p.job = vac.roleId
    p.jobTitle = vac.title .. ' (' .. vac.employer .. ')'
    Know.record(vac.cid, 'jobs', vac.title .. ' $' .. vac.weeklyPay .. L('/нед','/wk'), vac.employer, true)
    return true
  end), msg
end

-- Early quit pays earned shifts proportionally without double-paying!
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

-- Execute 1 work shift (8h) + check interactive shift event ("Смена, в которой есть выбор")
function Jobs.workShift(tempo)
  local j = Jobs.current; local p = V.person
  if not j or not p then return 0, false end
  -- Check if plant/employer closed
  local t = W.Cities()[j.cid]
  if not t or t.ghost or W.S(V.hero) ~= j.cid then
    Jobs.quit()
    return 0, L('Работа прервана (вы не в городе работодателя)', 'Work stopped (left employer town)')
  end
  -- Barn/workshop dust trigger for chronic trait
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
  local gainPts = max(1, round(2 * gainMult))
  Hero.gainCraft(p, j.craftId or 3, gainPts)
  -- Recompute weekly pay dynamically so growing your craft skill raises your income automatically!
  j.weeklyPay = Jobs.effectivePay(p, j.basePay or j.weeklyPay, j.craftId or 3)
  j.shiftsDone = (j.shiftsDone or 0) + 1
  V.hour = min(22, (V.hour or 8) + 8)

  -- Mid-week shift choice on Wednesday (weekday == 3) once per week
  if V.weekday() == 3 and not Jobs.pendingEvent and V.rollHero(100) <= 65 then
    local extraPay = max(4, round(j.weeklyPay * 0.12))
    local halfPay = max(2, round(extraPay * 0.5))
    Jobs.pendingEvent = {
      title = L('Среда, 16:00 · Срочный заказ', 'Wed 16:00 · Urgent Order'),
      desc = L('Мастер предлагает 2 сверхурочных часа за $' .. extraPay .. '. Если у вас вечерние занятия, полный сверхурочный вечер их сорвёт.',
               'Foreman offers 2 overtime hours for $' .. extraPay .. '. Full overtime will conflict with evening classes.'),
      opts = {
        { L('Остаться на 2 часа (+$' .. extraPay .. ', +6 напр.)', 'Stay 2h (+$' .. extraPay .. ', +6 stress)'), function()
          App.tx(function()
            p.cash = p.cash + extraPay; p.energy = max(0, p.energy - ePerHour * 2)
            p.stress = clamp((p.stress or 0) + 6, 0, 100); p.hasRec = true; Jobs.pendingEvent = nil
          end)
        end },
        { L('Договориться на 1 час (+$' .. halfPay .. ', успеть везде)', 'Negotiate 1h (+$' .. halfPay .. ', keep evening)'), function()
          App.tx(function()
            p.cash = p.cash + halfPay; p.energy = max(0, p.energy - ePerHour)
            p.stress = clamp((p.stress or 0) + 3, 0, 100); Jobs.pendingEvent = nil
          end)
        end },
        { L('Уйти вовремя (сохранить вечер и силы)', 'Leave on time (save evening & energy)'), function()
          App.tx(function() Jobs.pendingEvent = nil end)
        end },
      }
    }
    return 1, 'event'
  end
  return 1, nil
end

-- Settle 7-day pay cycle + 4-week career evaluation
function Jobs.closePayWeek()
  local j = Jobs.current; local p = V.person
  if not j or not p then return 0 end
  local mult = V.weekTempo == 'hard' and 1.15 or V.weekTempo == 'mentor' and 0.90 or 1.0
  local pay = round(j.weeklyPay * min(6, j.shiftsDone or 0) / 5 * mult)
  p.cash = p.cash + pay
  j.shiftsDone = 0
  j.weeksWorked = (j.weeksWorked or 0) + 1
  p.weeksExp = (p.weeksExp or 0) + 1
  if j.weeksWorked % 4 == 0 then
    p.hasRec = true
    Know.addContact(L('Мастер ','Foreman ') .. Civic.mayor({originId = j.cid + 3}), j.employer, j.cid, 10)
  end
  return pay
end

local function drawJobsScreen()
  local cid = W.S(V.hero); local t = W.city(V.hero); local p = V.person
  if not cid or not t then V.screen = 'place'; return end
  V.header(L('Биржа труда · ', 'Jobs · ') .. W.title(t))
  if Jobs.current then
    local j = Jobs.current
    local crLvl = Hero.craftLevel(p, j.craftId or 3)
    local crBonus = Hero.craftWageBonusPct(p, j.craftId or 3)
    V.card(8, 66, 464, 98)
    V.bold(16, 72, p.jobTitle or L('Работа','Job'), 310, 18)
    V.text(16, 98, L('Оклад: $','Pay: $') .. j.weeklyPay .. L('/нед (+','/wk (+') .. crBonus .. '%) · ' .. L('Смен ','Shifts ') .. j.shiftsDone .. '/5', 310, 17)
    V.text(16, 124, Hero.craftName(j.craftId) .. ': ' .. crLvl .. '/100 (' .. Hero.craftRankTitle(crLvl) .. ')', 310, 17)
    V.btn(334, 86, 128, 56, L('Уволиться','Resign'), function()
      App.tx(function() Jobs.quit() end)
    end)
  end
  local vacs = Jobs.listVacancies(cid)
  local startY = Jobs.current and 172 or 72
  local limit = Jobs.current and 5 or 6
  for i = 1, min(limit, #vacs) do
    local v = vacs[i]
    local y = startY + (i - 1) * 76
    V.card(8, y, 464, 70)
    local bTag = (v.bonusPct or 0) > 0 and (' (+' .. v.bonusPct .. '%)') or ''
    V.bold(16, y + 6, v.title .. ' · $' .. v.weeklyPay .. L('/нед','/wk') .. bTag, 320, 18)
    V.text(16, y + 36, v.employer .. ' · ' .. Hero.craftName(v.craftId), 320, 16)
    V.btn(342, y + 10, 120, 50, L('Устроиться','Apply'), function()
      local ok, msg = Jobs.apply(v)
      V.err = not ok and msg or nil
    end)
  end
  V.bottom(V.go('place'))
end

function Jobs.pack()
  local j = Jobs.current
  if not j then return '' end
  return table.concat({j.cid, j.roleId, esc(j.employer), j.weeklyPay, j.hireDay, j.shiftsDone, j.weeksWorked, j.load, j.craftId or 3, j.basePay or j.weeklyPay}, ':')
end

function Jobs.unpack(raw)
  Jobs.current = nil; Jobs.pendingEvent = nil
  if not raw or raw == '' then return end
  local p = {}
  for x in (raw .. ':'):gmatch('([^:]*):') do p[#p + 1] = x end
  if #p >= 8 and p[1] ~= '' then
    local rid = tonumber(p[2]) or 1
    local r = ROLES[rid] or ROLES[1]
    Jobs.current = {
      cid = tonumber(p[1]), roleId = rid, employer = unesc(p[3]),
      weeklyPay = tonumber(p[4]), hireDay = tonumber(p[5]), shiftsDone = tonumber(p[6]),
      weeksWorked = tonumber(p[7]), load = tonumber(p[8]),
      craftId = tonumber(p[9]) or 3, basePay = tonumber(p[10]) or tonumber(p[4]),
    }
    if V.person then
      V.person.job = Jobs.current.roleId
      V.person.jobTitle = Hero.craftName(Jobs.current.craftId) .. ' (' .. Jobs.current.employer .. ')'
    end
  end
end

V.Jobs = Jobs
App.reg('jobs_career', {
  workShift = Jobs.workShift,
  closePayWeek = Jobs.closePayWeek,
  quit = Jobs.quit,
  pack = Jobs.pack,
  unpack = Jobs.unpack,
  place_actions = function(t, acts)
    acts[#acts + 1] = { L('Отдел кадров и вакансии', 'Job board & hiring'), function() V.err = nil; V.screen = 'jobs' end }
  end,
  deal_cards = function(cards)
    if Jobs.current then
      cards[#cards + 1] = {
        L('Работа: $', 'Job: $') .. Jobs.current.weeklyPay .. L('/нед (смен ', '/wk (shifts ') .. Jobs.current.shiftsDone .. '/5)',
        V.go('jobs')
      }
    end
  end,
  screens = { jobs = drawJobsScreen },
})
