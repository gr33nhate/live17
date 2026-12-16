-- 08b_politics.lua: Town Hall Politics, City Stats & Treasury, Tax Slider, Budget Tradeoffs & Impeachment Risk
local V = App.V
local fl, min, max, round, clamp = App.math.fl, App.math.min, App.math.max, App.math.round, App.math.clamp
local L, roll = V.L, V.roll
local W, Civic, Know, Hero = V.World, V.Civic, V.Know, V.Hero

local Politics = {
  fame = {},         -- cid -> 0..100 public recognition
  old = {},          -- treasuries read from an old save
  mayorCid = 0,      -- cid where hero is currently Mayor
  termWeeksLeft = 0,
  cityTax = {},      -- cid -> local tax rate % (4..20, default 10)
  treasury = {},     -- cid -> municipal treasury in $
  approval = {},     -- cid -> mayor approval % (0..100)
  lastSpeechDay = -9, lastAdsDay = -9, lastRunDay = -999,
  acts = {},         -- cid -> { care/clean/safe = {bonus, weeksLeft}, edu = {1, weeksLeft} }: decrees fade, the census cannot wipe them
  lastDecree = {},   -- area -> day
  lastActionMsg = nil,
}

function Politics.getFame(cid) return (cid and Politics.fame[cid]) or 0 end
function Politics.addFame(cid, delta)
  if not cid then return 0 end
  if (delta or 1) > 1 and V.Odds and V.Odds.has('name') then delta = round(delta * 1.5) end
  Politics.fame[cid] = clamp((Politics.fame[cid] or 0) + (delta or 1), -100, 100)
  return Politics.fame[cid]
end

function Politics.ensureCityGov(cid)
  local t = W.Cities()[cid]
  if not t then return 10, 150, 55 end
  if not Politics.cityTax[cid] then Politics.cityTax[cid] = 10 end
  local old = Politics.old[cid] -- a save made before the budget was counted from wages
  if old then
    local k = Politics.base(cid) / clamp(round((t.pop or 2000) / 110) + (t.now or 0) * 48, 120, 1260)
    Politics.old[cid] = nil; Politics.treasury[cid] = round(old * k)
    local m = V.Mayor
    if m and Politics.mayorCid == cid and m.debt > 0 and not m.debtWk then m.debt = round(m.debt * k); m.debtWk = max(1, round(m.debt / 28)) end
  end
  if not Politics.treasury[cid] then Politics.treasury[cid] = round(Politics.base(cid) * 3) end
  if not Politics.approval[cid] then Politics.approval[cid] = clamp(t.support or 56, 35, 75) end
  return Politics.cityTax[cid], Politics.treasury[cid], Politics.approval[cid]
end

function Politics.changeApproval(cid, delta)
  Politics.ensureCityGov(cid)
  Politics.approval[cid] = clamp((Politics.approval[cid] or 55) + delta, 0, 100)
  return Politics.approval[cid]
end

-- What people and firms of the town earn in a week, and what they pay it when the tax is 10%:
-- 6% of wages, 2.5% of the turnover, a little for land and houses. Everything else in the budget follows from this
Politics.YEAR = 312 -- the census counts turnover in its own units: six of them make a dollar, and a year has 52 weeks
function Politics.flow(cid)
  local t = W.Cities()[cid]
  local wage = Civic.meanWeeklyWage(t) or 25
  local work = max(60, t.d and t.d.work or 0)
  local pay = 1.0 * work * wage
  local sales = 1.0 * (t.turnover or 0) / Politics.YEAR
  return { wage = wage, work = work, pay = pay, sales = sales, people = pay * 0.06, firms = min(sales * 0.025, pay * 0.06), land = pay * 0.01 }
end
function Politics.base(cid) local f = Politics.flow(cid); return max(400, round(f.people + f.firms + f.land)) end
-- How many real dollars stand behind one dollar of a town price list: a big town builds big
function Politics.k(cid) return max(6, 160 * (Politics.base(cid) / 80000) ^ 0.85) end
-- A town sum, rounded the way people say it
function Politics.big(cid, n)
  if n == 0 then return 0 end
  local v, s = math.abs(n) * Politics.k(cid), 1
  while v / s >= 100 do s = s * 10 end
  return round(v / s) * s * (n < 0 and -1 or 1)
end

-- Weekly municipal tax revenue vs public service upkeep
function Politics.cityBudgetNumbers(cid)
  local t = W.Cities()[cid]
  if not t or t.ghost then return 0, 0, 0 end
  local taxPct = Politics.ensureCityGov(cid)
  local basePotential = Politics.base(cid)
  -- Over-taxation (>14%) shrinks economic activity (Laffer curve penalty)!
  local activityMult = taxPct > 14 and max(0.55, 1.0 - (taxPct - 14) * 0.06) or (taxPct < 8 and 1.10 or 1.0)
  local revWk = round(basePotential * (taxPct / 10.0) * activityMult)
  local d = t.d or { care = 5, clean = 5, safe = 5 }
  -- Tightly scaled municipal upkeep so 10% tax is near break-even, <8% runs deficit, >12% builds surplus at approval cost!
  local spendWk = round(basePotential * 0.74 + (d.care + d.clean + d.safe) * (basePotential * 0.012))
  if V.Mayor then spendWk = V.Mayor.spending(cid) end
  local own = V.Town and V.Town.revenue(cid) or 0
  if own > 0 then revWk = revWk + own else spendWk = spendWk - own end
  return revWk, spendWk, (revWk - spendWk)
end

function Politics.mayorSalary()
  if Politics.mayorCid <= 0 then return 0 end
  local t = W.Cities()[Politics.mayorCid]
  if not t or t.ghost then return 0 end
  return max(40, round((Civic.meanWeeklyWage(t) or 25) * 2.0))
end

function Politics.pollSupport(cid)
  local p = V.person; local t = W.Cities()[cid]
  if not p or not t then return 0, 50 end
  local fame = Politics.getFame(cid)
  local eduPts = ((p.edu or 1) - 1) * 5
  local chaPts = (p.stats and p.stats[5] or 5) * 2
  local govSkill = fl(Hero.craftLevel(p, 16) * 0.28)
  local past = (V.Past and V.Past.hero(p) or 0) - ((p.traits and p.traits.record) and 14 or 0) - ((V.Under and V.Under.rank or 0) > 0 and 6 or 0) + (V.Mayor and V.Mayor.camp and V.Mayor.camp.pts or Politics.campPts or 0)
  local friendCount = 0
  for _, c in ipairs(Know.contacts) do if c.cid == cid and (c.trust or 0) >= 50 then friendCount = friendCount + 1 end end
  local heroScore = clamp(round(fame * 0.4 + eduPts + chaPts + govSkill + min(5, friendCount) * 3 + past), 5, 96)
  local incumbent = clamp(t.support or 52, 42, 74)
  return round(heroScore * 100 / max(1, heroScore + incumbent)), incumbent
end

function Politics.giveSpeech(cid)
  local p = V.person
  if (V.elapsed or 0) == Politics.lastSpeechDay then
    return false, L('Вы уже выступали сегодня — приходите завтра!', 'Already spoke today — try tomorrow!')
  end
  if p.energy < 10 then return false, L('Нужно 10 бодрости для выступления', 'Need 10 energy to speak') end
  return App.tx(function()
    if not V.Week.spend(120) then return false, V.err end
    Politics.lastSpeechDay = V.elapsed or 0
    p.energy = max(0, p.energy - 10)
    local gain = 4 + fl((p.stats and p.stats[5] or 5) * 0.6)
    Hero.gainCraft(p, 16, 2)
    local nf = Politics.addFame(cid, gain)
    Politics.lastActionMsg = L('Выступили на площади! Известность: ', 'Spoke at square! Fame: ') .. nf .. '/100.'
    V.log(L('Политика','Politics'), Politics.lastActionMsg)
    return true
  end)
end

function Politics.runCampaignAds(cid)
  local p = V.person; local t = W.Cities()[cid]
  local cost = 18 + (t and t.class or 1) * 8
  if p.cash < cost then return false, L('Нужно ','Campaign costs ') .. V.dollars(cost) end
  if (V.elapsed or 0) - Politics.lastAdsDay < 3 then return false, L('Листовки ещё висят — следующая партия через пару дней.', 'Leaflets are still up — next batch in a couple of days.') end
  return App.tx(function()
    Politics.lastAdsDay = V.elapsed or 0
    p.cash = p.cash - cost
    local nf = Politics.addFame(cid, 12)
    Hero.gainCraft(p, 16, 3)
    Politics.lastActionMsg = L('Предвыборные статьи в газете! Известность: ', 'Published campaign ads! Fame: ') .. nf .. '/100.'
    V.log(L('Политика','Politics'), Politics.lastActionMsg)
    return true
  end)
end

-- The vote itself. Campaigns come here on election day with vote = true
function Politics.runForMayor(cid, vote)
  local p = V.person; local t = W.Cities()[cid]
  if not p or not t or t.ghost then return false end
  if (p.edu or 1) < 2 then return false, L('Нужен хотя бы школьный аттестат (2/4)', 'Need school certificate (2/4)') end
  if not vote and Politics.getFame(cid) < 25 then return false, L('Нужна известность в городе от 25/100', 'Need 25/100 town fame') end
  if Politics.mayorCid > 0 then return false, L('Вы уже мэр.', 'You are already a mayor.') end
  if not vote and (V.elapsed or 0) - Politics.lastRunDay < 182 then
    return false, L('Следующие выборы через ', 'Next election in ') .. (182 - (V.elapsed or 0) + Politics.lastRunDay) .. L(' дн.', ' days')
  end
  if not vote and p.cash < 25 then return false, L('Избирательный взнос $25', 'Registration fee $25') end
  return App.tx(function()
    if not vote then p.cash = p.cash - 25 end
    Politics.lastRunDay = V.elapsed or 0
    local share = Politics.pollSupport(cid)
    local swing = roll(cid * 43, (V.elapsed or 0) + 811, 11) - 6
    local finalPct = clamp(share + swing, 8, 94)
    if finalPct >= 51 then
      if V.Jobs and V.Jobs.current then V.Jobs.quit() end
      Politics.ensureCityGov(cid)
      Politics.mayorCid = cid
      Politics.termWeeksLeft = 52
      Politics.approval[cid] = clamp(finalPct + 5, 45, 80)
      if V.Mayor then V.Mayor.terms, V.Mayor.next, V.Mayor.susp, V.Mayor.away = 0, (V.elapsed or 0) + 10, 0, 0 end
      p.jobTitle = L('Мэр г. ','Mayor of ') .. W.title(t)
      Politics.lastActionMsg = L('ПОБЕДА (' .. finalPct .. '%)! Вы стали Мэром г. ' .. W.title(t) .. '!', 'ELECTED MAYOR (' .. finalPct .. '%)!')
      V.log(L('Выборы','Election'), Politics.lastActionMsg)
      return true
    else
      Politics.addFame(cid, 5)
      Politics.lastActionMsg = L('Набрано ' .. finalPct .. '% (нужно 51%). Укрепите известность!', 'Got ' .. finalPct .. '% (need 51%).')
      V.log(L('Выборы','Election'), Politics.lastActionMsg)
      return false, Politics.lastActionMsg
    end
  end)
end

function Politics.adjustTax(cid, delta)
  if Politics.mayorCid ~= cid then return false end
  Politics.ensureCityGov(cid)
  if Politics.lastDecree.tax == (V.elapsed or 0) then return false, L('Налог меняют не чаще раза в день.', 'Taxes change at most once a day.') end
  local oldTax = Politics.cityTax[cid]
  local newTax = clamp(oldTax + delta, 4, 20)
  if newTax == oldTax then return false end
  return App.tx(function()
    Politics.cityTax[cid] = newTax
    Politics.lastDecree.tax = V.elapsed or 0
    -- Immediate public reaction: raising taxes angers residents, cutting taxes pleases them!
    local appDelta = delta > 0 and (-delta * 2) or (-delta)
    Politics.changeApproval(cid, appDelta)
    Politics.lastActionMsg = L('Городской налог изменён: ' .. newTax .. '% (одобрение ' .. Politics.approval[cid] .. '%).',
                               'Local tax set to ' .. newTax .. '% (approval ' .. Politics.approval[cid] .. '%).')
    V.log(L('Мэрия','Mayor'), Politics.lastActionMsg)
    return true
  end)
end

-- Spend REAL city treasury on municipal programs (cannot spam for free!)
function Politics.mayorDecree(cid, area)
  local t = W.Cities()[cid]
  if Politics.mayorCid ~= cid or not t then return false end
  local _, treas = Politics.ensureCityGov(cid)
  local cost = Politics.big(cid, area == 'care' and 220 or area == 'edu' and 250 or 190)
  if treas < cost then
    return false, L('В казне города не хватает средств (нужно ' .. V.dollars(cost) .. ', есть ' .. V.dollars(treas) .. ')!',
                    'City treasury lacks funds (need ' .. V.dollars(cost) .. ', have ' .. V.dollars(treas) .. ')!')
  end
  if (V.elapsed or 0) - (Politics.lastDecree[area] or -99) < 14 then
    return false, L('Работы уже идут. Новое распоряжение — через две недели.', 'Work is under way. Next order in two weeks.')
  end
  return App.tx(function()
    Politics.treasury[cid] = treas - cost
    Politics.lastDecree[area] = V.elapsed or 0
    local a = Politics.acts[cid] or {}; Politics.acts[cid] = a
    local cur = a[area] and a[area][1] or 0
    a[area] = { min(4, cur + 2), 26 }
    Civic.refresh()
    local d, pts = t.d, area == 'care' and 5 or area == 'clean' and 4 or area == 'safe' and -2 or 6
    Politics.changeApproval(cid, pts)
    local what = area == 'care' and L('Больницы: медицина ', 'Hospitals: care ') .. d.care .. '/10'
      or area == 'clean' and L('Вода и уборка: чистота ', 'Water and streets: ') .. d.clean .. '/10'
      or area == 'safe' and L('Патрули: безопасность ', 'Patrols: safety ') .. d.safe .. '/10'
      or L('Школы и университет получили деньги', 'Schools and university funded')
    Politics.lastActionMsg = what .. ' · -' .. V.dollars(cost) .. L(' казны · одобрение ', ' treasury · approval ') .. (pts > 0 and '+' or '') .. pts .. '%'
    V.log(L('Мэрия','Mayor'), Politics.lastActionMsg)
    return true
  end)
end

-- City statistics are recounted from scratch every year; active decrees are added on top here
local function cityMod(t, d)
  local cid = t.id or 0
  if cid == 0 then for i, c in ipairs(W.Cities()) do if c == t then cid = i; break end end end
  local a = Politics.acts[cid]
  if not a then return end
  for _, k in ipairs({'care', 'clean', 'safe'}) do
    if a[k] then d[k] = clamp((d[k] or 5) + a[k][1], 0, 10) end
  end
  if a.care and t.services[3] then t.services[3].open = max(1, t.services[3].open) end
  if a.safe and t.services[4] then t.services[4].open = max(1, t.services[4].open) end
  if a.edu then for s = 1, 2 do if t.services[s] then t.services[s].open = max(1, t.services[s].open) end end end
end

local function removeFromOffice(p, led, msg, tag)
  Politics.mayorCid = 0; p.jobTitle = nil
  Politics.lastActionMsg = msg
  V.log(tag, msg)
  if led then led.stopReason = msg end
end

-- Weekly simulation of the Mayor's city: first accounts and confidence, only then the salary
local function stepMayorWeek(p, led)
  local changed = false
  for cid, a in pairs(Politics.acts) do
    for k, v in pairs(a) do
      v[2] = v[2] - 1
      if v[2] <= 0 then a[k] = nil; changed = true end
    end
    if not next(a) then Politics.acts[cid] = nil end
  end
  local cid = Politics.mayorCid
  local t = cid > 0 and W.Cities()[cid]
  if cid > 0 and (not t or t.ghost) then Politics.mayorCid = 0; cid = 0 end
  if cid <= 0 then if changed then Civic.refresh() end; return end

  local taxPct, treas, appr = Politics.ensureCityGov(cid)
  local _, _, netWk = Politics.cityBudgetNumbers(cid)
  treas = treas + netWk
  if taxPct >= 16 then appr = appr - 5
  elseif taxPct >= 13 then appr = appr - 2
  elseif taxPct <= 6 then appr = appr + 2 end

  if V.Mayor then
    Politics.approval[cid] = appr
    appr = appr + V.Mayor.week(p, cid, led)
    if Politics.mayorCid ~= cid then return end
  end
  if treas < 0 then
    appr = appr - 6
    local a = Politics.acts[cid] or {}; Politics.acts[cid] = a
    a.clean = { max(-4, (a.clean and a.clean[1] or 0) - 1), 12 }; changed = true
    Politics.lastActionMsg = L('Казна пуста (' .. V.dollars(treas) .. '): службам не платят, чистота и рейтинг падают.', 'Empty treasury (' .. V.dollars(treas) .. '): services go unpaid, cleanliness and approval drop.')
    V.log(L('Мэрия','Mayor'), Politics.lastActionMsg)
  else
    local ev = V.rollHero(100)
    if ev <= 8 then
      local a = Politics.acts[cid] or {}; Politics.acts[cid] = a
      a.clean = { max(-4, (a.clean and a.clean[1] or 0) - 2), 8 }; changed = true; appr = appr - 4
      Politics.lastActionMsg = L('Прорвало коллектор: улицы в грязи, одобрение -4%.', 'A sewer main burst: muddy streets, approval -4%.')
      V.log(L('Мэрия','Mayor'), Politics.lastActionMsg)
    elseif ev >= 92 then
      local fair = Politics.big(cid, 130); treas = treas + fair; appr = appr + 3
      Politics.lastActionMsg = L('Ярмарка принесла казне ', 'The fair brought the treasury ') .. V.dollars(fair) .. L(', одобрение +3%.', ', approval +3%.')
    end
  end
  if changed then Civic.refresh() end
  Politics.treasury[cid], Politics.approval[cid] = treas, clamp(round(appr), 0, 100)

  if Politics.approval[cid] < 22 or treas < -Politics.base(cid) then
    Politics.treasury[cid] = max(0, treas)
    removeFromOffice(p, led, L('Совет выразил недоверие: вы больше не мэр.', 'The council voted no confidence: you are no longer mayor.'), L('Отставка','Impeached'))
    return
  end
  local sal = Politics.mayorSalary()
  p.cash = p.cash + sal
  if led then led.earned = (led.earned or 0) + sal end
  p.weeksExp = (p.weeksExp or 0) + 1
  Politics.termWeeksLeft = max(0, Politics.termWeeksLeft - 1)
  if Politics.termWeeksLeft == 0 and V.Mayor then V.Mayor.reelect(p, cid)
  elseif Politics.termWeeksLeft == 0 then
    Politics.lastRunDay = -999
    removeFromOffice(p, led, L('Срок мэра окончен. Можно баллотироваться снова.', 'Your term as mayor is over. You may run again.'), L('Мэрия','Mayor'))
  end
end

local function drawPoliticsScreen()
  local cid = W.S(V.hero); local t = W.city(V.hero); local p = V.person
  if not cid or not t or t.ghost then V.screen = cid and 'place' or 'map'; return end
  local isMayorHere = (Politics.mayorCid == cid)
  local isAideHere = (V.Jobs and V.Jobs.current and V.Jobs.current.cid == cid and V.Jobs.current.craftId == 16)
  if isMayorHere and App.screens.mayor_office then V.screen = 'mayor_office'; return end
  local fame = Politics.getFame(cid)
  local pollPct = Politics.pollSupport(cid)
  V.header(isMayorHere and L('Кабинет мэра','Mayor office') or L('Ратуша','Town Hall'), W.title(t))
  local y = 72

  if isMayorHere or isAideHere then
    local taxPct, treas, appr = Politics.ensureCityGov(cid)
    local revWk, spendWk, netWk = Politics.cityBudgetNumbers(cid)
    V.card(8, y, 464, 134)
    V.bold(16, y + 8, L('Казна ','Treasury ') .. V.dollars(treas) .. L(' · за неделю ',' · weekly ') .. (netWk >= 0 and '+' or '') .. V.dollars(netWk), 444, 20)
    V.text(16, y + 38, L('сборы ','taxes ') .. V.dollars(revWk) .. L(' · расходы ',' · spending ') .. V.dollars(spendWk) .. L(' · налог ',' · tax rate ') .. taxPct .. '%', 444, 17)
    V.bar(y + 64, L('Одобрение','Approval'), appr, 100)
    V.text(16, y + 104, L('Медицина ','Care ') .. t.d.care .. L(' · Чистота ',' · Clean ') .. t.d.clean .. L(' · Безопасность ',' · Safety ') .. t.d.safe, 444, 17)
    y = y + 142
    if Politics.lastActionMsg then y = V.wrap(Politics.lastActionMsg, y + 2, 444, 22, 3) + 6 end
  else
    V.card(8, y, 464, 62)
    V.bold(16, y + 8, L('Мэр: ','Mayor: ') .. Civic.mayor(t), 444, 20)
    V.text(16, y + 36, L('Бюджет видят только сотрудники ратуши и мэр.', 'Only staff and the mayor see the budget.'), 444, 16)
    y = y + 70
    if Politics.lastActionMsg then y = V.wrap(Politics.lastActionMsg, y + 2, 444, 22, 3) + 6 end
  end
  V.bar(y + 4, fame < 0 and L('Дурная слава','A bad name') or L('Вас знают','Your fame'), math.abs(fame), 100)
  V.bar(y + 40, L('Голоса за вас','Votes for you'), pollPct, 100)
  y = y + 84
  V.btn(8, y, 464, 58, L('Выступить на площади · 2 ч, 10 сил','Speak in the square · 2 h, 10 energy'), function()
    local ok, m = Politics.giveSpeech(cid); V.err = not ok and m or nil
  end)
  V.btn(8, y + 66, 464, 58, L('Листовки и газета · $','Leaflets and press · $') .. (18 + t.class * 8) .. L(' · +12 известности',' · +12 fame'), function()
    local ok, m = Politics.runCampaignAds(cid); V.err = not ok and m or nil
  end)
  local camp = V.Mayor and V.Mayor.camp
  if camp and camp.cid == cid then
    V.bold(16, y + 136, L('Вы кандидат. До голосования дней: ','You are a candidate. Days to the vote: ') .. max(0, camp.day - (V.elapsed or 0)), 448, 20)
    V.text(16, y + 164, L('Выступайте, печатайте листовки, ждите дебатов.','Speak, print leaflets, wait for the debate.'), 448, 17)
  else
    V.btn(8, y + 132, 464, 58, L('Выдвинуться в мэры · залог ','Run for mayor · deposit ') .. V.dollars(V.Mayor.deposit(cid)), function()
      V.confirm(L('Выдвинуться в мэры?', 'Run for mayor?'), L('Кампания идёт 4 недели, в день выборов надо быть в городе. Сейчас за вас около ', 'The campaign lasts 4 weeks and you must be in town on election day. Polls give you about ') .. pollPct .. L('%, нужен 51%. При победе вы оставите нынешнюю работу.', '%, you need 51%. If you win, you leave your job.'), function()
        local ok, m = V.Mayor.nominate(cid); V.err = not ok and m or nil
      end, L('Выдвинуться','Run'))
    end)
  end
  if not isAideHere then V.btn(8, y + 198, 228, 52, L('Вакансии','Vacancies'), function() V.open('jobs', 3) end) end
  V.btn(isAideHere and 8 or 244, y + 198, isAideHere and 464 or 228, 52, L('Пожертвовать городу','Give to the town'), function() V.Purse.go('gift') end)
  if not (camp and camp.cid == cid) then
    local yy = y + 256
    V.bold(16, yy, L('Что нужно кандидату','What a candidate needs'), 448, 18); yy = yy + 25
    for _, c in ipairs(V.Mayor.checks(cid)) do if yy < 664 then V.text(16, yy, (c[2] and '+ ' or '- ') .. c[1], 448, 17); yy = yy + 22 end end
  end
  V.bottom(V.go('place'))
end

function Politics.pack()
  for cid in pairs(Politics.old) do if W.Cities()[cid] then Politics.ensureCityGov(cid) end end
  local fm, tx, tr, ap = {}, {}, {}, {}
  for cid, v in pairs(Politics.fame) do if v ~= 0 then fm[#fm + 1] = cid .. ':' .. v end end
  for cid, v in pairs(Politics.cityTax) do tx[#tx + 1] = cid .. ':' .. v end
  for cid, v in pairs(Politics.treasury) do tr[#tr + 1] = cid .. ':' .. v end
  for cid, v in pairs(Politics.approval) do ap[#ap + 1] = cid .. ':' .. v end
  return table.concat({
    Politics.mayorCid, Politics.termWeeksLeft,
    table.concat(fm, ','), table.concat(tx, ','), table.concat(tr, ','), table.concat(ap, ','), 2
  }, '|')
end

function Politics.unpack(raw)
  Politics.fame, Politics.cityTax, Politics.treasury, Politics.approval = {}, {}, {}, {}
  Politics.mayorCid, Politics.termWeeksLeft, Politics.lastActionMsg = 0, 0, nil
  Politics.acts, Politics.lastDecree, Politics.old = {}, {}, {}
  Politics.lastSpeechDay, Politics.lastAdsDay, Politics.lastRunDay = -9, -9, -999
  if not raw or raw == '' then return end
  local p = {}
  for x in (raw .. '|'):gmatch('([^|]*)|') do p[#p + 1] = x end
  Politics.mayorCid = tonumber(p[1]) or 0
  Politics.termWeeksLeft = tonumber(p[2]) or 0
  local function loadMap(str, dst)
    for tok in (str or ''):gmatch('[^,]+') do
      local k, v = tok:match('^(%d+):([%-%d]+)$')
      if k then dst[tonumber(k)] = tonumber(v) end
    end
  end
  loadMap(p[3], Politics.fame); loadMap(p[4], Politics.cityTax)
  loadMap(p[5], Politics.treasury); loadMap(p[6], Politics.approval)
  if p[7] ~= '2' then Politics.old, Politics.treasury = Politics.treasury, {} end
end

V.Politics = Politics
App.reg('politics', {
  getFame = Politics.getFame,
  addFame = Politics.addFame,
  changeApproval = Politics.changeApproval,
  mayorSalary = Politics.mayorSalary,
  runForMayor = Politics.runForMayor,
  week_end = stepMayorWeek,
  city_mod = cityMod,
  extra = function()
    return { sp = Politics.lastSpeechDay, ad = Politics.lastAdsDay, run = Politics.lastRunDay, acts = Politics.acts, dec = Politics.lastDecree }
  end,
  setExtra = function(x)
    Politics.lastSpeechDay, Politics.lastAdsDay, Politics.lastRunDay = x.sp or -9, x.ad or -9, x.run or -999
    Politics.acts, Politics.lastDecree = x.acts or {}, x.dec or {}
    if next(Politics.acts) and #W.Cities() > 0 then Civic.refresh() end
  end,
  pack = Politics.pack,
  unpack = Politics.unpack,
  deal_cards = function(cards)
    if Politics.mayorCid > 0 then
      local cid = Politics.mayorCid
      local t = W.Cities()[cid]
      local _, treas, appr = Politics.ensureCityGov(cid)
      cards[#cards + 1] = {
        L('Мэр г. ','Mayor ') .. (t and W.title(t) or '?') .. ': ' .. L('казна ','treas ') .. V.dollars(treas) .. ' · ' .. appr .. '%',
        V.go('politics')
      }
    end
  end,
  screens = { mayor = drawPoliticsScreen, politics = drawPoliticsScreen },
})
