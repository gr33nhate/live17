-- 08b_politics.lua: Town Hall Politics, City Stats & Treasury, Tax Slider, Budget Tradeoffs & Impeachment Risk
local V = App.V
local fl, min, max, round, clamp = App.math.fl, App.math.min, App.math.max, App.math.round, App.math.clamp
local L, roll = V.L, V.roll
local W, Civic, Know, Hero = V.World, V.Civic, V.Know, V.Hero

local Politics = {
  fame = {},         -- cid -> 0..100 public recognition
  mayorCid = 0,      -- cid where hero is currently Mayor
  termWeeksLeft = 0,
  cityTax = {},      -- cid -> local tax rate % (4..20, default 10)
  treasury = {},     -- cid -> municipal treasury in $
  approval = {},     -- cid -> mayor approval % (0..100)
  lastSpeechDay = -9,
  lastActionMsg = nil,
}

function Politics.getFame(cid) return (cid and Politics.fame[cid]) or 0 end
function Politics.addFame(cid, delta)
  if not cid then return 0 end
  Politics.fame[cid] = clamp((Politics.fame[cid] or 0) + (delta or 1), 0, 100)
  return Politics.fame[cid]
end

function Politics.ensureCityGov(cid)
  local t = W.Cities()[cid]
  if not t then return 10, 150, 55 end
  if not Politics.cityTax[cid] then Politics.cityTax[cid] = 10 end
  if not Politics.treasury[cid] then Politics.treasury[cid] = 120 + t.class * 80 end
  if not Politics.approval[cid] then Politics.approval[cid] = clamp(t.support or 56, 35, 75) end
  return Politics.cityTax[cid], Politics.treasury[cid], Politics.approval[cid]
end

function Politics.changeApproval(cid, delta)
  Politics.ensureCityGov(cid)
  Politics.approval[cid] = clamp((Politics.approval[cid] or 55) + delta, 0, 100)
  return Politics.approval[cid]
end

-- Weekly municipal tax revenue vs public service upkeep
function Politics.cityBudgetNumbers(cid)
  local t = W.Cities()[cid]
  if not t or t.ghost then return 0, 0, 0 end
  local taxPct = Politics.ensureCityGov(cid)
  local basePotential = clamp(round((t.pop or 2000) / 320) + (t.now or 0) * 16, 40, 420)
  -- Over-taxation (>14%) shrinks economic activity (Laffer curve penalty)!
  local activityMult = taxPct > 14 and max(0.55, 1.0 - (taxPct - 14) * 0.06) or (taxPct < 8 and 1.10 or 1.0)
  local revWk = round(basePotential * (taxPct / 10.0) * activityMult)
  local d = t.d or { care = 5, clean = 5, safe = 5 }
  -- Tightly scaled municipal upkeep so 10% tax is near break-even, <8% runs deficit, >12% builds surplus at approval cost!
  local spendWk = round(basePotential * 0.86 + (d.care + d.clean + d.safe) * (basePotential * 0.012))
  return revWk, spendWk, (revWk - spendWk)
end

function Politics.mayorSalary()
  if Politics.mayorCid <= 0 then return 0 end
  local t = W.Cities()[Politics.mayorCid]
  if not t or t.ghost then return 0 end
  return max(40, round((Civic.meanWeeklyWage(t) or 25) * 3.0))
end

function Politics.pollSupport(cid)
  local p = V.person; local t = W.Cities()[cid]
  if not p or not t then return 0, 50 end
  local fame = Politics.getFame(cid)
  local eduPts = ((p.edu or 1) - 1) * 8
  local chaPts = (p.stats and p.stats[5] or 5) * 3
  local govSkill = fl(Hero.craftLevel(p, 16) * 0.35)
  local friendCount = 0
  for _, c in ipairs(Know.contacts) do if c.cid == cid and (c.trust or 0) >= 50 then friendCount = friendCount + 1 end end
  local heroScore = clamp(round(fame * 0.55 + eduPts + chaPts + govSkill + friendCount * 4), 5, 92)
  local incumbent = clamp(t.support or 52, 25, 78)
  return round(heroScore * 100 / max(1, heroScore + incumbent)), incumbent
end

function Politics.giveSpeech(cid)
  local p = V.person
  if (V.elapsed or 0) == Politics.lastSpeechDay then
    return false, L('Вы уже выступали сегодня — приходите завтра!', 'Already spoke today — try tomorrow!')
  end
  if p.energy < 10 then return false, L('Нужно 10 бодрости для выступления', 'Need 10 energy to speak') end
  return App.tx(function()
    Politics.lastSpeechDay = V.elapsed or 0
    V.hour = min(23, (V.hour or 8) + 2); p.energy = max(0, p.energy - 10)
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
  return App.tx(function()
    p.cash = p.cash - cost
    local nf = Politics.addFame(cid, 12)
    Hero.gainCraft(p, 16, 3)
    Politics.lastActionMsg = L('Предвыборные статьи в газете! Известность: ', 'Published campaign ads! Fame: ') .. nf .. '/100.'
    V.log(L('Политика','Politics'), Politics.lastActionMsg)
    return true
  end)
end

function Politics.runForMayor(cid)
  local p = V.person; local t = W.Cities()[cid]
  if not p or not t or t.ghost then return false end
  if (p.edu or 1) < 2 then return false, L('Нужен хотя бы школьный аттестат (2/4)', 'Need school certificate (2/4)') end
  if Politics.getFame(cid) < 25 then return false, L('Нужна известность в городе от 25/100', 'Need 25/100 town fame') end
  if p.cash < 25 then return false, L('Избирательный взнос $25', 'Registration fee $25') end
  return App.tx(function()
    p.cash = p.cash - 25
    local share = Politics.pollSupport(cid)
    local swing = roll(cid * 43, (V.elapsed or 0) + 811, 11) - 6
    local finalPct = clamp(share + swing, 8, 94)
    if finalPct >= 51 then
      if V.Jobs and V.Jobs.current then V.Jobs.quit() end
      Politics.ensureCityGov(cid)
      Politics.mayorCid = cid
      Politics.termWeeksLeft = 52
      Politics.approval[cid] = clamp(finalPct + 5, 45, 80)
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
  local oldTax = Politics.cityTax[cid]
  local newTax = clamp(oldTax + delta, 4, 20)
  if newTax == oldTax then return false end
  return App.tx(function()
    Politics.cityTax[cid] = newTax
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
  local cost = area == 'care' and 75 or area == 'edu' and 85 or 65
  if treas < cost then
    return false, L('В казне города не хватает средств (нужно $' .. cost .. ', есть $' .. treas .. ')!',
                    'City treasury lacks funds (need $' .. cost .. ', have $' .. treas .. ')!')
  end
  return App.tx(function()
    Politics.treasury[cid] = treas - cost
    if area == 'care' then
      if t.services[3] then t.services[3].open = max(1, t.services[3].count) end
      t.d.care = clamp((t.d.care or 5) + 2, 0, 10)
      Politics.changeApproval(cid, 5)
      Politics.lastActionMsg = L('Выделено $75 больницам: медицина ' .. t.d.care .. '/10 (+5% одобр.)', 'Funded hospitals (-$75, Care ' .. t.d.care .. '/10)')
    elseif area == 'clean' then
      t.d.clean = clamp((t.d.clean or 5) + 2, 0, 10)
      Politics.changeApproval(cid, 4)
      Politics.lastActionMsg = L('Выделено $65 на ЖКХ и воду: чистота ' .. t.d.clean .. '/10 (+4% одобр.)', 'Funded water & streets (-$65, Clean ' .. t.d.clean .. '/10)')
    elseif area == 'safe' then
      if t.services[4] then t.services[4].open = max(1, t.services[4].count) end
      t.d.safe = clamp((t.d.safe or 5) + 2, 0, 10)
      Politics.changeApproval(cid, -2) -- Strict policing slightly annoys locals while raising safety!
      Politics.lastActionMsg = L('Усилены патрули (-$65): безопасность ' .. t.d.safe .. '/10 (-2% одобр.)', 'Funded police (-$65, Safe ' .. t.d.safe .. '/10)')
    elseif area == 'edu' then
      if t.services[1] then t.services[1].open = max(1, t.services[1].count) end
      if t.services[2] then t.services[2].open = max(1, t.services[2].count) end
      Politics.changeApproval(cid, 6)
      Politics.lastActionMsg = L('Гранты школам и ВУЗам (-$85, +6% одобр.)!', 'Funded schools & colleges (-$85)!')
    end
    V.log(L('Мэрия','Mayor'), Politics.lastActionMsg)
    return true
  end)
end

-- Weekly simulation of the Mayor's city: taxes, deficits, municipal wear/crises & impeachment risk!
local function stepMayorWeek(p, led)
  local cid = Politics.mayorCid
  if cid <= 0 then return end
  local t = W.Cities()[cid]
  if not t or t.ghost then Politics.mayorCid = 0; return end

  local sal = Politics.mayorSalary()
  p.cash = p.cash + sal
  if led then led.earned = (led.earned or 0) + sal end

  local taxPct, treas, appr = Politics.ensureCityGov(cid)
  local _, _, netWk = Politics.cityBudgetNumbers(cid)
  treas = treas + netWk
  Politics.treasury[cid] = treas

  -- Tax resentment vs low-tax goodwill
  if taxPct >= 16 then appr = appr - 5
  elseif taxPct >= 13 then appr = appr - 2
  elseif taxPct <= 6 then appr = appr + 2 end

  -- Budget deficit decays city infrastructure & triggers crises!
  if treas < 0 then
    appr = appr - 6
    t.d.clean = max(0, (t.d.clean or 5) - 1)
    Politics.lastActionMsg = L('ДЕФИЦИТ КАЗНЫ ($' .. treas .. ')! Нечем платить службам — падают чистота и рейтинг!',
                               'BUDGET DEFICIT ($' .. treas .. ')! Unpaid utilities — cleanliness & approval dropping!')
    V.log(L('Кризис мэрии','City Crisis'), Politics.lastActionMsg)
  else
    -- Random municipal event (25% chance/wk): pipe burst, flu wave, or factory boom!
    local ev = V.rollHero(100)
    if ev <= 14 then
      t.d.clean = max(0, (t.d.clean or 5) - 2); appr = appr - 4
      Politics.lastActionMsg = L('Авария городского коллектора! Чистота упала до ' .. t.d.clean .. '/10.', 'Water main burst! Cleanliness dropped.')
      V.log(L('Мэрия','Mayor'), Politics.lastActionMsg)
    elseif ev >= 90 then
      Politics.treasury[cid] = treas + 45; appr = appr + 3
      Politics.lastActionMsg = L('Удачная ярмарка пополнила казну города на +$45!', 'Trade fair added +$45 to city treasury!')
    end
  end

  Politics.approval[cid] = clamp(appr, 0, 100)

  -- Impeachment / No-confidence vote if approval < 22% or bankrupt treasury < -$120!
  if Politics.approval[cid] < 22 or Politics.treasury[cid] < -120 then
    Politics.mayorCid = 0; p.jobTitle = nil
    local msg = L('ВОТУМ НЕДОВЕРИЯ! Из-за провала бюджета/рейтинга совет снял вас с поста Мэра!',
                  'IMPEACHED! City council removed you from office due to low approval / bankruptcy!')
    Politics.lastActionMsg = msg
    V.log(L('Отставка','Impeached'), msg)
    if led then led.stopReason = msg end
    return
  end

  Politics.termWeeksLeft = max(0, Politics.termWeeksLeft - 1)
  if Politics.termWeeksLeft == 0 then
    Politics.mayorCid = 0; p.jobTitle = nil
    if led then led.stopReason = L('Срок полномочий мэра истёк — открыты новые выборы!', 'Mayoral term ended — new elections open!') end
  end
end

local function drawPoliticsScreen()
  local cid = W.S(V.hero); local t = W.city(V.hero); local p = V.person
  if not cid or not t then V.screen = 'place'; return end
  local isMayorHere = (Politics.mayorCid == cid)
  local isAideHere = (V.Jobs and V.Jobs.current and V.Jobs.current.cid == cid and V.Jobs.current.craftId == 16)
  local fame = Politics.getFame(cid)
  local pollPct = Politics.pollSupport(cid)

  V.header(isMayorHere and (L('Кабинет Мэра · ','Mayor Office · ') .. W.title(t))
                       or (L('Ратуша и политика · ','Town Hall · ') .. W.title(t)))

  if isMayorHere or isAideHere then
    -- Full Official City Dashboard (Population, Jobs, Treasury, Tax Rate, 0..10 Service Bars, Approval!)
    local taxPct, treas, appr = Politics.ensureCityGov(cid)
    local revWk, spendWk, netWk = Politics.cityBudgetNumbers(cid)
    V.card(8, 64, 464, 118)
    V.bold(16, 70, L('Население: ','Pop: ') .. V.num(t.pop) .. '  ·  ' .. L('Одобрение: ','Approval: ') .. appr .. '%', 444, 17)
    V.text(16, 94, L('Казна города: ','Treasury: ') .. V.dollars(treas) .. ' (' .. (netWk >= 0 and '+' or '') .. V.dollars(netWk) .. L('/нед: сбор +$','/wk: +$') .. revWk .. L(' расх. -$',' -$', '') .. spendWk .. ')', 444, 16)
    V.text(16, 118, string.format('%s %d/10 · %s %d/10 · %s %d/10 · %s %d/%d',
      L('Мед','Care'), t.d.care, L('Чист','Clean'), t.d.clean, L('Безоп','Safe'), t.d.safe, L('Труд','Jobs'), t.d.work, t.d.jobs), 444, 15)
    V.text(16, 142, L('Ставка гор. налога: ','Local tax rate: ') .. taxPct .. '%' .. (taxPct >= 14 and L(' (высокий — падает рейтинг!)',' (high — hurts approval!)') or taxPct <= 6 and L(' (низкий — дефицит!)',' (low — deficit!)') or L(' (умеренный)',' (balanced)')), 444, 15)

    if Politics.lastActionMsg then
      V.card(8, 188, 464, 52)
      V.wrap(Politics.lastActionMsg, 194, 444, 18)
    end

    if isMayorHere then
      local y0 = 248
      -- Tax control row
      V.btn(8, y0, 228, 52, L('Снизить налог (-2%)','Cut Tax (-2%)'), function() Politics.adjustTax(cid, -2) end)
      V.btn(244, y0, 228, 52, L('Поднять налог (+2%)','Raise Tax (+2%)'), function() Politics.adjustTax(cid, 2) end)
      -- Budget allocation buttons with explicit $ treasury costs!
      V.btn(8, y0 + 60, 228, 54, L('Больница (-$75 казны)','Hospital (-$75)'), function()
        local ok, m = Politics.mayorDecree(cid, 'care'); V.err = not ok and m or nil
      end)
      V.btn(244, y0 + 60, 228, 54, L('Вода и ЖКХ (-$65)','Sanitation (-$65)'), function()
        local ok, m = Politics.mayorDecree(cid, 'clean'); V.err = not ok and m or nil
      end)
      V.btn(8, y0 + 122, 228, 54, L('Полиция (-$65, -2% од.)','Police (-$65)'), function()
        local ok, m = Politics.mayorDecree(cid, 'safe'); V.err = not ok and m or nil
      end)
      V.btn(244, y0 + 122, 228, 54, L('Школы и ВУЗ (-$85)','Schools (-$85)'), function()
        local ok, m = Politics.mayorDecree(cid, 'edu'); V.err = not ok and m or nil
      end)
      V.text(16, y0 + 186, L('Жалование мэра: $' .. Politics.mayorSalary() .. '/нед · При одобрении <22% импичмент!',
                             'Mayor salary: $' .. Politics.mayorSalary() .. '/wk · Impeachment below 22% approval!'), 448, 15)
      V.btn(8, y0 + 212, 464, 48, L('Уйти в отставку с поста мэра','Resign as Mayor'), function()
        App.tx(function() Politics.mayorCid = 0; p.jobTitle = nil; Politics.lastActionMsg = nil end)
      end)
    else
      V.text(16, 254, L('Работая в Ратуше, вы видите отчёты города. Наберите известность и баллотируйтесь в Мэры!',
                        'Working at Town Hall grants access to city stats. Build fame to run for Mayor!'), 448, 17)
      V.btn(8, 304, 464, 56, L('Выступить перед жителями (2 ч, +известность)','Speak at town square (2h, +fame)'), function()
        local ok, m = Politics.giveSpeech(cid); V.err = not ok and m or nil
      end)
      V.btn(8, 368, 464, 58, L('Баллотироваться в Мэры города ($25 взнос)!','Run for Mayor ($25)!'), function()
        local ok, m = Politics.runForMayor(cid); V.err = not ok and m or nil
      end)
    end
  else
    V.card(8, 66, 464, 92)
    V.bold(16, 74, L('Глава города: ','Current Mayor: ') .. Civic.mayor(t), 444, 18)
    V.text(16, 102, L('Ваша известность: ','Your fame: ') .. fame .. '/100   ·   ' .. L('Прогноз голосов: ~','Poll: ~') .. pollPct .. '%', 444, 17)
    V.text(16, 128, L('Точный бюджет и налоги открыты сотрудникам Ратуши и Мэру.', 'Exact city stats & taxes are visible to Town Hall staff & the Mayor.'), 444, 15)

    if Politics.lastActionMsg then
      V.card(8, 166, 464, 62)
      V.wrap(Politics.lastActionMsg, 172, 444, 19)
    end
    local y0 = Politics.lastActionMsg and 238 or 176
    V.btn(8, y0, 464, 58, L('Выступить перед жителями (2 ч, +известность)','Speak at town square (2h, +fame)'), function()
      local ok, m = Politics.giveSpeech(cid); V.err = not ok and m or nil
    end)
    local campCost = 18 + t.class * 8
    V.btn(8, y0 + 66, 464, 58, L('Агитация в газетах и листовки ($' .. campCost .. ', +12 изв.)','Press & leaflet campaign ($' .. campCost .. ', +12 fame)'), function()
      local ok, m = Politics.runCampaignAds(cid); V.err = not ok and m or nil
    end)
    V.btn(8, y0 + 132, 464, 58, L('Вакансии Ратуши (помощник мэра)','Town Hall jobs (clerk / mayor aide)'), function()
      V.filter = 3; V.page = 1; V.err = nil; V.screen = 'jobs'
    end)
    V.btn(8, y0 + 198, 464, 62, L('Баллотироваться в Мэры города ($25 взнос)!','Run for Mayor ($25)!'), function()
      local ok, m = Politics.runForMayor(cid); V.err = not ok and m or nil
    end)
  end

  V.bottom(V.go('place'))
end

function Politics.pack()
  local fm, tx, tr, ap = {}, {}, {}, {}
  for cid, v in pairs(Politics.fame) do if v > 0 then fm[#fm + 1] = cid .. ':' .. v end end
  for cid, v in pairs(Politics.cityTax) do tx[#tx + 1] = cid .. ':' .. v end
  for cid, v in pairs(Politics.treasury) do tr[#tr + 1] = cid .. ':' .. v end
  for cid, v in pairs(Politics.approval) do ap[#ap + 1] = cid .. ':' .. v end
  return table.concat({
    Politics.mayorCid, Politics.termWeeksLeft,
    table.concat(fm, ','), table.concat(tx, ','), table.concat(tr, ','), table.concat(ap, ',')
  }, '|')
end

function Politics.unpack(raw)
  Politics.fame, Politics.cityTax, Politics.treasury, Politics.approval = {}, {}, {}, {}
  Politics.mayorCid, Politics.termWeeksLeft, Politics.lastActionMsg = 0, 0, nil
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
end

V.Politics = Politics
App.reg('politics', {
  getFame = Politics.getFame,
  addFame = Politics.addFame,
  changeApproval = Politics.changeApproval,
  mayorSalary = Politics.mayorSalary,
  runForMayor = Politics.runForMayor,
  week_end = stepMayorWeek,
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
