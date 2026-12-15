-- 08b_politics.lua: Town Hall Politics, Public Fame, Campaigning, Mayor Elections & City Budget Governance
local V = App.V
local fl, min, max, round, clamp = App.math.fl, App.math.min, App.math.max, App.math.round, App.math.clamp
local L, esc, unesc, roll = V.L, V.esc, V.unesc, V.roll
local W, Civic, Know, Hero = V.World, V.Civic, V.Know, V.Hero

local Politics = {
  fame = {},         -- cid -> 0..100 public recognition & citizen support
  mayorCid = 0,      -- cid where hero is currently serving as elected Mayor (0 = none)
  termWeeksLeft = 0, -- weeks remaining in current 52-week mayoral term
  lastSpeechDay = -9,
  lastActionMsg = nil,
}

function Politics.getFame(cid) return (cid and Politics.fame[cid]) or 0 end

function Politics.addFame(cid, delta)
  if not cid then return 0 end
  Politics.fame[cid] = clamp((Politics.fame[cid] or 0) + (delta or 1), 0, 100)
  return Politics.fame[cid]
end

function Politics.mayorSalary()
  if Politics.mayorCid <= 0 then return 0 end
  local t = W.Cities()[Politics.mayorCid]
  if not t or t.ghost then return 0 end
  return max(40, round((Civic.meanWeeklyWage(t) or 25) * 3.1))
end

-- Calculate election support % against incumbent mayor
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
  local share = round(heroScore * 100 / max(1, heroScore + incumbent))
  return share, incumbent
end

function Politics.giveSpeech(cid)
  local p = V.person
  if (V.elapsed or 0) == Politics.lastSpeechDay then
    return false, L('Вы уже выступали сегодня — дайте людям обсудить речь!', 'Already spoke today — try again tomorrow!')
  end
  if p.energy < 10 then return false, L('Нужно хотя бы 10 бодрости для выступления', 'Need 10 energy to speak') end
  return App.tx(function()
    Politics.lastSpeechDay = V.elapsed or 0
    V.hour = min(23, (V.hour or 8) + 2)
    p.energy = max(0, p.energy - 10)
    local gain = 4 + fl((p.stats and p.stats[5] or 5) * 0.6)
    Hero.gainCraft(p, 16, 2)
    local nf = Politics.addFame(cid, gain)
    Politics.lastActionMsg = L('Вы выступили перед горожанами на площади! Известность выросла до ', 'Spoke at town square! Fame rose to ') .. nf .. '/100.'
    return true
  end)
end

function Politics.runCampaignAds(cid)
  local p = V.person; local t = W.Cities()[cid]
  local cost = 18 + (t and t.class or 1) * 8
  if p.cash < cost then return false, L('На листовки и газету нужно ','Campaign costs ') .. V.dollars(cost) end
  return App.tx(function()
    p.cash = p.cash - cost
    local nf = Politics.addFame(cid, 12)
    Hero.gainCraft(p, 16, 3)
    Politics.lastActionMsg = L('Опубликована программа кандидата в прессе! Известность: ', 'Published campaign platform! Fame: ') .. nf .. '/100.'
    return true
  end)
end

function Politics.runForMayor(cid)
  local p = V.person; local t = W.Cities()[cid]
  if not p or not t or t.ghost then return false end
  if (p.edu or 1) < 2 then
    return false, L('Кандидату в мэры нужен минимум школьный аттестат (2/4)', 'Mayor candidate needs at least school certificate (2/4)')
  end
  if Politics.getFame(cid) < 25 then
    return false, L('Мало кто вас знает в городе (нужна известность от 25/100)', 'Need at least 25/100 town fame to get on the ballot')
  end
  local regFee = 25
  if p.cash < regFee then return false, L('Избирательный взнос $25', 'Registration fee $25 required') end
  return App.tx(function()
    p.cash = p.cash - regFee
    local share = Politics.pollSupport(cid)
    local swing = roll(cid * 43, (V.elapsed or 0) + 811, 11) - 6 -- deterministic election day turnout swing -5..+5%
    local finalPct = clamp(share + swing, 8, 94)
    if finalPct >= 51 then
      if V.Jobs and V.Jobs.current then V.Jobs.quit() end
      Politics.mayorCid = cid
      Politics.termWeeksLeft = 52
      p.jobTitle = L('Мэр г. ','Mayor of ') .. W.title(t)
      Politics.lastActionMsg = L('ПОБЕДА НА ВЫБОРАХ (' .. finalPct .. '% голосов)! Вы избраны Мэром города!',
                                 'ELECTION VICTORY (' .. finalPct .. '% votes)! You are now Mayor!')
      return true
    else
      Politics.addFame(cid, 5)
      Politics.lastActionMsg = L('На выборах вы набрали ' .. finalPct .. '% (нужно 51%). Попробуйте укрепить поддержку!',
                                 'You received ' .. finalPct .. '% of the vote (need 51%). Build more local support!')
      return false, Politics.lastActionMsg
    end
  end)
end

-- Mayoral Executive Order: allocate municipal budget to upgrade Hospital, Schools, Sanitation, or Police!
function Politics.mayorDecree(cid, area)
  local t = W.Cities()[cid]
  if Politics.mayorCid ~= cid or not t then return false end
  return App.tx(function()
    if area == 'care' then
      if t.services[3] then t.services[3].open = max(1, t.services[3].count) end
      t.d.care = clamp((t.d.care or 5) + 2, 0, 10)
      Politics.lastActionMsg = L('Указ мэра: средства направлены в больницу (медицина улучшена)!', 'Decree: hospital funded & reopened!')
    elseif area == 'clean' then
      t.d.clean = clamp((t.d.clean or 5) + 2, 0, 10)
      Politics.lastActionMsg = L('Указ мэра: модернизированы водопровод и уборка улиц!', 'Decree: water & street sanitation upgraded!')
    elseif area == 'safe' then
      if t.services[4] then t.services[4].open = max(1, t.services[4].count) end
      t.d.safe = clamp((t.d.safe or 5) + 2, 0, 10)
      Politics.lastActionMsg = L('Указ мэра: усилены городские патрули и порядок!', 'Decree: police patrols reinforced!')
    elseif area == 'edu' then
      if t.services[1] then t.services[1].open = max(1, t.services[1].count) end
      if t.services[2] then t.services[2].open = max(1, t.services[2].count) end
      Politics.lastActionMsg = L('Указ мэра: выделены гранты школам и факультетам!', 'Decree: schools & university funded!')
    end
    Politics.addFame(cid, 3)
    return true
  end)
end

local function drawPoliticsScreen()
  local cid = W.S(V.hero); local t = W.city(V.hero); local p = V.person
  if not cid or not t then V.screen = 'place'; return end
  local isMayorHere = (Politics.mayorCid == cid)
  local fame = Politics.getFame(cid)
  local pollPct = Politics.pollSupport(cid)

  V.header(isMayorHere and (L('Кабинет Мэра · ','Mayor Office · ') .. W.title(t))
                       or (L('Ратуша и политика · ','Town Hall & Politics · ') .. W.title(t)))

  V.card(8, 66, 464, 92)
  V.bold(16, 74, L('Глава города: ','Current Mayor: ') .. Civic.mayor(t), 444, 18)
  V.text(16, 102, L('Ваша известность в городе: ','Your town fame: ') .. fame .. '/100   ·   ' .. L('Опрос: ~','Poll: ~') .. pollPct .. '%', 444, 17)
  V.text(16, 128, L('Навык госслужбы: ','Governance skill: ') .. Hero.craftLevel(p, 16) .. '/100', 444, 17)

  if Politics.lastActionMsg then
    V.card(8, 166, 464, 68)
    V.wrap(Politics.lastActionMsg, 174, 444, 20)
  end

  local y0 = Politics.lastActionMsg and 244 or 176
  if isMayorHere then
    V.bold(16, y0, L('Управление бюджетом (жалование $' .. Politics.mayorSalary() .. '/нед, срок ' .. Politics.termWeeksLeft .. ' нед.):',
                     'City Governance (salary $' .. Politics.mayorSalary() .. '/wk, ' .. Politics.termWeeksLeft .. ' wk left):'), 448, 17)
    V.btn(8, y0 + 28, 228, 56, L('Укрепить больницу','Fund Hospital'), function() Politics.mayorDecree(cid, 'care') end)
    V.btn(244, y0 + 28, 228, 56, L('Чистота и вода','Fund Sanitation'), function() Politics.mayorDecree(cid, 'clean') end)
    V.btn(8, y0 + 92, 228, 56, L('Усилить полицию','Fund Police'), function() Politics.mayorDecree(cid, 'safe') end)
    V.btn(244, y0 + 92, 228, 56, L('Школы и ВУЗы','Fund Education'), function() Politics.mayorDecree(cid, 'edu') end)
    V.btn(8, y0 + 160, 464, 54, L('Сложить полномочия мэра','Step down as Mayor'), function()
      App.tx(function() Politics.mayorCid = 0; p.jobTitle = nil; Politics.lastActionMsg = nil end)
    end)
  else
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
    V.btn(8, y0 + 198, 464, 62, L('Баллотироваться в Мэры города ($25 взнос)!','Run for Mayor of ' .. W.title(t) .. ' ($25)!'), function()
      local ok, m = Politics.runForMayor(cid); V.err = not ok and m or nil
    end)
  end

  V.bottom(V.go('place'))
end

function Politics.pack()
  local fm = {}
  for cid, v in pairs(Politics.fame) do if v > 0 then fm[#fm + 1] = cid .. ':' .. v end end
  return Politics.mayorCid .. '|' .. Politics.termWeeksLeft .. '|' .. table.concat(fm, ',')
end

function Politics.unpack(raw)
  Politics.fame, Politics.mayorCid, Politics.termWeeksLeft, Politics.lastActionMsg = {}, 0, 0, nil
  if not raw or raw == '' then return end
  local mc, tw, fp = raw:match('^(%d+)|(%d+)|(.*)$')
  Politics.mayorCid = tonumber(mc) or 0
  Politics.termWeeksLeft = tonumber(tw) or 0
  for tok in (fp or ''):gmatch('[^,]+') do
    local k, v = tok:match('^(%d+):(%d+)$')
    if k then Politics.fame[tonumber(k)] = tonumber(v) end
  end
end

V.Politics = Politics
App.reg('politics', {
  getFame = Politics.getFame,
  addFame = Politics.addFame,
  mayorSalary = Politics.mayorSalary,
  runForMayor = Politics.runForMayor,
  week_end = function(p, led)
    if Politics.mayorCid > 0 then
      local sal = Politics.mayorSalary()
      p.cash = p.cash + sal
      if led then led.earned = (led.earned or 0) + sal end
      Politics.termWeeksLeft = max(0, Politics.termWeeksLeft - 1)
      if Politics.termWeeksLeft == 0 then
        Politics.mayorCid = 0; p.jobTitle = nil
        if led then led.stopReason = L('Срок полномочий мэра истёк — пора на новые выборы!', 'Mayoral term ended — new elections open!') end
      end
    end
  end,
  pack = Politics.pack,
  unpack = Politics.unpack,
  deal_cards = function(cards)
    if Politics.mayorCid > 0 then
      local t = W.Cities()[Politics.mayorCid]
      cards[#cards + 1] = {
        L('Пост Мэра г. ','Mayor of ') .. (t and W.title(t) or '?') .. ': $' .. Politics.mayorSalary() .. L('/нед','/wk'),
        V.go('mayor')
      }
    end
  end,
  screens = { mayor = drawPoliticsScreen, politics = drawPoliticsScreen },
})
