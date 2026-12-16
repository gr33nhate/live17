-- 03b_social.lua: Living Townspeople, Coworkers, Cafe Patrons, Friendship Decay & Reciprocal Friendship Tests!
local V = App.V
local fl, min, max, round, clamp = App.math.fl, App.math.min, App.math.max, App.math.round, App.math.clamp
local L, Ltbl = V.L, V.Ltbl
local W, Civic, Know = V.World, V.Civic, V.Know

local FIRST_M_RU = {'Илья','Марк','Павел','Антон','Виктор','Лев','Роман','Олег','Пётр','Фёдор','Егор','Яков'}
local FIRST_F_RU = {'Анна','Вера','Елена','Нина','Ольга','Софья','Мария','Клара','Дина','Зоя','Рита','Лида'}
local FIRST_M_EN = {'Arthur','Martin','Paul','Anton','Victor','Leo','Roman','Oscar','Peter','Theo','Evan','Jacob'}
local FIRST_F_EN = {'Anna','Vera','Helen','Nina','Olga','Sophia','Maria','Clara','Dina','Zoe','Rita','Lydia'}

local TRAITS_RU = {'открытый человек','бывалый мастер','любит поговорить','сдержанный нрав','душа компании','знает всех в округе'}
local TRAITS_EN = {'warm & open','seasoned veteran','loves a good chat','quiet & reserved','life of the cafe','knows everyone around'}

local Social = {
  selectedNpc = nil,
  lastLine = nil,
  helpedDay = {},
  lastReqDay = -40, talkDay = {},
  lastReqTpl = 0,
  friendReqDay = {},
  pendingReq = nil,
  owedReturns = {},
}

function Social.friendTier(trust)
  trust = trust or 10
  if trust >= 80 then return L('Близкий друг','Close friend')
  elseif trust >= 55 then return L('Друг','Friend')
  elseif trust >= 30 then return L('Приятель','Buddy')
  elseif trust >= 12 then return L('Знакомый','Acquaintance')
  else return L('Незнакомец','Stranger') end
end

function Social.findTrust(cid, name)
  for _, c in ipairs(Know.contacts) do
    if c.cid == cid and c.name == name then return c.trust or 15 end
  end
  return 10
end

-- One person grows closer once a day: the first conversation counts in full, the rest only lift the mood
function Social.bond(npc, n)
  local c = Know.addContact(npc.name, npc.role, npc.cid, 0)
  local key = npc.cid .. ':' .. npc.name
  local first = Social.talkDay[key] ~= (V.elapsed or 0)
  local prev = c.trust or 14
  if first then
    Social.talkDay[key] = V.elapsed or 0
    c.trust = clamp(prev + (V.Story and V.Story.trustGain(V.person, n) or n), 0, 100)
  end
  if prev < 55 and c.trust >= 55 then
    V.log(L('Друзья','Friends'), L('Новый друг: ', 'A new friend: ') .. npc.name .. '.')
  end
  return c, first
end

function Social.townPeople(cid)
  local t = W.Cities()[cid]
  if not t or t.ghost then return {} end
  local Hero, Jobs = V.Hero, V.Jobs
  local dead = V.Under and V.Under.deadNpcs or {}
  local list = {}

  for slot = 1, 5 do
    local seedKey, fullName, fem, wait = cid * 61 + slot * 17, nil, nil, nil
    for _ = 0, 4 do -- the place of the dead is taken within a week by somebody new
    fem = (seedKey % 2 == 0)
    local fn = fem and Ltbl(FIRST_F_RU, FIRST_F_EN, (seedKey % #FIRST_F_RU) + 1)
                    or Ltbl(FIRST_M_RU, FIRST_M_EN, (seedKey % #FIRST_M_RU) + 1)
    local sur = Civic.mayor({ originId = cid * 13 + slot * 7 }):match('%S+$') or ''
    fullName = fn .. ' ' .. sur
    if fem then -- friends from old saves keep the name they were met with
      local old; for _, c in ipairs(Know.contacts) do if c.name == fullName then old = true end end
      if not old and not dead[fullName] then fullName = fn .. ' ' .. V.Family.surname(sur, true) end
    end

    if not dead[fullName] then break end
    if V.Owner and V.Owner.gone(fullName) > 0 then wait = true; break end
    seedKey = seedKey + 1009
    end
    if not wait and not dead[fullName] then
      local age = 20 + (seedKey * 3) % 42
      local placeTag, roleName, craftId
      if slot <= 2 and Jobs and Jobs.current and Jobs.current.cid == cid then
        craftId = Jobs.current.craftId or 3
        placeTag = L('С работы','Coworker')
        roleName = (slot == 1 and L('Напарник · ','Colleague · ') or L('Старший · ','Senior · ')) .. Hero.craftName(craftId)
      elseif slot == 1 then
        craftId = 1
        placeTag = L('Мастерская','Workshop')
        roleName = Hero.craftName(craftId)
      elseif slot == 2 then
        craftId = (t.now > 0 and Jobs and Jobs.craftForCityPlant and Jobs.craftForCityPlant(t)) or 4
        placeTag = L('У цеха','Factory gate')
        roleName = Hero.craftName(craftId)
      elseif slot == 3 or slot == 4 then
        craftId = slot == 3 and 9 or ((cid + slot) % 8 + 1)
        placeTag = L('В кафе','At cafe')
        roleName = slot == 3 and L('Держит буфет','Cafe host') or (L('Местный · ','Local · ') .. Hero.craftName(craftId))
      else
        craftId = 12
        placeTag = L('Сосед по улице','Neighbor')
        roleName = (t.services and t.services[3] and t.services[3].open > 0) and L('Фельдшер больницы','Clinic medic') or L('Старожил района','Old-timer')
      end
      local trait = Ltbl(TRAITS_RU, TRAITS_EN, (seedKey % #TRAITS_RU) + 1)
      local trust = Social.findTrust(cid, fullName)
      list[#list + 1] = {
        slot = slot, cid = cid, name = fullName, age = age,
        place = placeTag, role = roleName, craftId = craftId,
        trait = trait, tr = (seedKey % #TRAITS_RU) + 1, trust = trust, fem = fem,
      }
    end
  end
  return list
end

-- ============================================================================
-- FRIENDSHIP TEST / INCOMING REQUESTS ("Проверка на дружбу": деньги, силы, блат!)
-- ============================================================================
function Social.tryTriggerFriendRequest(led, forceForTest)
  if Social.pendingReq then return true end
  if V.jailed and V.jailed() then return false end
  local nowEl = V.elapsed or 0
  if not forceForTest and (nowEl - (Social.lastReqDay or -40)) < 28 then return false end

  local curCid = W.S(V.hero)
  local candidates = {}
  for idx, c in ipairs(Know.contacts) do
    local lastForNpc = Social.friendReqDay[c.name] or -99
    if (c.trust or 0) >= 32 and c.cid == curCid and (forceForTest or (nowEl - lastForNpc) >= 56) then
      candidates[#candidates + 1] = { idx = idx, c = c }
    end
  end
  if #candidates == 0 then return false end
  if not forceForTest and V.rollHero(100) > 22 then return false end

  local pick = candidates[V.rollHero(#candidates)]
  local c = pick.c
  local p = V.person
  local isMayor = V.Politics and V.Politics.mayorCid == curCid
  local hasJob = V.Jobs and V.Jobs.current ~= nil

  local pool = { 1, 2, 3, 4 }
  if hasJob then pool[#pool + 1] = 5 end
  if isMayor or (p and p.hasRec) then pool[#pool + 1] = 6 end
  local tpl = pool[V.rollHero(#pool)]
  if tpl == Social.lastReqTpl and #pool > 1 then
    tpl = pool[1] == tpl and pool[2] or pool[1]
  end

  Social.lastReqTpl = tpl
  Social.lastReqDay = nowEl
  Social.friendReqDay[c.name] = nowEl

  local dayWage = (hasJob and max(6, round(V.Jobs.current.weeklyPay / 5))) or 10
  local amt = tpl == 1 and (24 + V.rollHero(5) * 6)
    or tpl == 2 and 30
    or tpl == 3 and 10
    or tpl == 4 and 8
    or tpl == 5 and dayWage
    or 16

  Social.pendingReq = {
    idx = pick.idx, name = c.name, role = c.role, cid = c.cid,
    tpl = tpl, amt = amt,
  }
  if not forceForTest and V.Habit and V.Habit.settleFriend() then return false end
  if led then
    led.stopReason = L('Обращение знакомого (' .. c.name .. ') — нужно решение!', 'Friend (' .. c.name .. ') asks for help!')
  end
  V.screen = 'friend_req'
  return true
end

local ASKS = { {'деньги на врача','money for a doctor'}, {'залог за жильё','a deposit for a room'}, {'ремонт','repairs'}, {'переезд','moving house'}, {'подменить на смене','covering a shift'} }
Social.ASKS = ASKS
-- settle = 1, 2 or 3: the same answer as before, without a screen (a habit)
local function drawFriendRequestScreen(settle)
  local req = Social.pendingReq; local p = V.person
  if not req or not p then V.screen = 'place'; return end
  local c = Know.contacts[req.idx]
  local curTrust = c and c.trust or 40
  local tpl = req.tpl or 1
  local amt = req.amt or 24
  local halfAmt = max(4, round(amt * 0.4))

  if not settle then V.header(L('Просьба друга', 'A friend asks'), req.name .. ' · ' .. Social.friendTier(curTrust) .. ' ' .. curTrust .. '/100') end

  local desc, yesLbl, midLbl, canYes, canMid, onYes, onMid
  if tpl == 1 then
    desc = L('«В семье беда — нужны деньги на врача и лекарства ($' .. amt .. '). Через две недели постараюсь вернуть, хотя сейчас времена тяжёлые. Выручишь?»',
             '"Family medical emergency — I urgently need $' .. amt .. ' for two weeks. Times are tight, can you lend it?"')
    canYes = p.cash >= amt
    canMid = p.cash >= halfAmt
    yesLbl = L('Взаймы -$' .. amt .. ' (+14 дружбы, есть риск)', 'Lend $' .. amt .. ' (+14 trust, delay risk)')
    midLbl = L('Помочь подарком -$' .. halfAmt .. ' (+4 дружбы)', 'Give $' .. halfAmt .. ' gift (+4 trust)')
    onYes = function()
      p.cash = p.cash - amt
      local reliable = (curTrust >= 72) or (V.rollHero(100) <= 75)
      Social.owedReturns[#Social.owedReturns + 1] = { name = req.name, amt = reliable and amt or round(amt * 0.5), fullAmt = amt, dueDay = (V.elapsed or 0) + 14 }
      if c then c.trust = clamp(c.trust + 14, 0, 100) end
      V.log(L('Друзья','Friends'), L('Одолжил ' .. req.name .. ' $' .. amt .. ' на лечение.', 'Lent $' .. amt .. ' to ' .. req.name))
    end
    onMid = function()
      p.cash = p.cash - halfAmt
      if c then c.trust = clamp(c.trust + 4, 0, 100) end
    end
  elseif tpl == 2 then
    desc = L('«Хозяин грозит выселить из комнаты за просрочку, не хватает $' .. amt .. ' на залог в лавке! Поручишься деньгами на пару недель?»',
             '"Landlord threatens eviction — need a $' .. amt .. ' guarantee deposit for two weeks!"')
    canYes = p.cash >= amt
    canMid = p.cash >= 10
    yesLbl = L('Внести залог -$' .. amt .. ' (+10 напр., +15 дружбы)', 'Post $' .. amt .. ' deposit (+10 stress, +15 trust)')
    midLbl = L('Помочь мелкой суммой -$10 (-2 дружбы)', 'Chip in -$10 only (-2 trust)')
    onYes = function()
      p.cash = p.cash - amt; p.stress = clamp((p.stress or 0) + 10, 0, 100)
      local back = (V.rollHero(100) <= 80) and amt or round(amt * 0.6)
      Social.owedReturns[#Social.owedReturns + 1] = { name = req.name, amt = back, fullAmt = amt, dueDay = (V.elapsed or 0) + 14 }
      if c then c.trust = clamp(c.trust + 15, 0, 100) end
      V.log(L('Друзья','Friends'), L('Поручился деньгами ($' .. amt .. ') за жильё для ' .. req.name .. '.', 'Backed ' .. req.name .. ' with $' .. amt))
    end
    onMid = function()
      p.cash = p.cash - 10; if c then c.trust = max(0, c.trust - 2) end
    end
  elseif tpl == 3 then
    desc = L('«Лопнула балка в мастерской и залило двор! Нужно весь выходной таскать брёвна и купить скобы ($' .. amt .. '). Спину сорвать легко, но одному край...»',
             '"Workshop beam cracked! Need heavy hauling all weekend plus $' .. amt .. ' in hardware — exhausting work..."')
    canYes = p.cash >= amt and p.energy >= 30 and p.health > 25
    canMid = p.cash >= (amt + 8)
    yesLbl = L('Работать самому (-$' .. amt .. ', -34 сил, +18 напр.)', 'Haul yourself (-$' .. amt .. ', -34 en, +18 stress)')
    midLbl = L('Нанять ему рабочих (-$' .. (amt + 8) .. ', беречь силы)', 'Pay movers (-$' .. (amt + 8) .. ', save health)')
    onYes = function()
      p.cash = p.cash - amt; p.energy = max(0, p.energy - 34)
      p.stress = clamp((p.stress or 0) + 18, 0, 100); p.health = max(1, p.health - 4)
      if c then c.trust = clamp(c.trust + 14, 0, 100) end
      V.log(L('Друзья','Friends'), L('Проработал весь день на ремонте у ' .. req.name .. ' (-$' .. amt .. ', +18 напр.).', 'Heavy repair for ' .. req.name))
    end
    onMid = function()
      p.cash = p.cash - (amt + 8); if c then c.trust = clamp(c.trust + 8, 0, 100) end
    end
  elseif tpl == 4 then
    desc = L('«Перевозим стариков на новую квартиру — нужна телега/машина за $' .. amt .. ' и полдня таскать узлы по лестницам. Выручишь?»',
             '"Moving elderly parents across town — need $' .. amt .. ' for transport and heavy lifting on stairs."')
    canYes = p.cash >= amt and p.energy >= 26
    canMid = p.energy >= 18
    yesLbl = L('Оплатить и помочь (-$' .. amt .. ', -28 сил, +14 напр.)', 'Pay & lift (-$' .. amt .. ', -28 en, +14 stress)')
    midLbl = L('Помочь 1 час (-16 сил, +6 напр., -3 дружбы)', 'Help 1h (-16 en, +6 stress, -3 trust)')
    onYes = function()
      p.cash = p.cash - amt; p.energy = max(0, p.energy - 28); p.stress = clamp((p.stress or 0) + 14, 0, 100)
      if V.EduLaw and V.EduLaw.course then V.EduLaw.course.missed = (V.EduLaw.course.missed or 0) + 1 end
      if c then c.trust = clamp(c.trust + 12, 0, 100) end
      V.log(L('Друзья','Friends'), L('Помог с тяжёлым переездом семьи ' .. req.name .. '.', 'Helped ' .. req.name .. ' move house.'))
    end
    onMid = function()
      p.energy = max(0, p.energy - 16); p.stress = clamp((p.stress or 0) + 6, 0, 100)
      if c then c.trust = max(0, c.trust - 3) end
    end
  elseif tpl == 5 then
    desc = L('«Начальник грозит увольнением, а мне нужно срочно уехать к родным! Прикроешь мою смену за счёт своего выходного/заработка (-$' .. amt .. ')?»',
             '"Boss will fire me if I miss tomorrow — can you cover for me at the cost of your own shift pay (-$' .. amt .. ')?"')
    canYes = (p.cash >= amt or (V.Jobs and V.Jobs.current and (V.Jobs.current.shiftsDone or 0) >= 1)) and p.energy >= 24
    canMid = true
    yesLbl = L('Подменить смену (-$' .. amt .. ', +15 напр., +15 дружбы)', 'Cover shift (-$' .. amt .. ', +15 stress, +15 trust)')
    midLbl = L('Попросить отгул у мастера (+8 напр., -4 дружбы)', 'Plead with foreman (+8 stress, -4 trust)')
    onYes = function()
      if V.Jobs and V.Jobs.current and (V.Jobs.current.shiftsDone or 0) >= 1 then
        V.Jobs.current.shiftsDone = V.Jobs.current.shiftsDone - 1
      else
        p.cash = max(0, p.cash - amt)
      end
      p.energy = max(0, p.energy - 24); p.stress = clamp((p.stress or 0) + 15, 0, 100)
      if c then c.trust = clamp(c.trust + 15, 0, 100) end
      V.log(L('Друзья','Friends'), L('Отработал чужую смену ради ' .. req.name .. ' (потеря своей выработки).', 'Covered shift for ' .. req.name))
    end
    onMid = function()
      p.stress = clamp((p.stress or 0) + 8, 0, 100); if c then c.trust = max(0, c.trust - 4) end
    end
  else
    local isMayor = V.Politics and V.Politics.mayorCid == req.cid
    desc = isMayor
      and L('«Ты теперь глава города! Можешь списать городской штраф лавке моего брата? Горожанам кумовство не понравится, но мы же друзья...»',
            '"You are Mayor now! Can you quietly cancel a shop fine for my brother? Folks dislike nepotism..."')
      or L('«У тебя отличная репутация в городе! Поручишься за моего племянника перед начальством? Рискуешь своим добрым именем!»',
           '"You have a solid reputation! Will you stake your good name to vouch for my nephew?"')
    canYes = true
    canMid = p.cash >= 14
    yesLbl = isMayor and L('Списать по блату (-8% одобрения, +14 дружбы)', 'Waive fine (-8% approval, +14 trust)')
      or L('Дать рекомендацию (+12 напр., +14 дружбы)', 'Spend recommendation (+12 stress, +14 trust)')
    midLbl = L('Дать $14 на оплату штрафа честно (+5 дружбы)', 'Give $14 toward the fine honestly (+5 trust)')
    onYes = function()
      if isMayor and V.Politics and V.Politics.changeApproval then
        V.Politics.changeApproval(req.cid, -8)
      else
        p.hasRec = false; p.stress = clamp((p.stress or 0) + 12, 0, 100)
      end
      if c then c.trust = clamp(c.trust + 14, 0, 100) end
      V.log(L('Друзья','Friends'), L('Рискнул репутацией ради просьбы ' .. req.name .. '.', 'Risked reputation for ' .. req.name))
    end
    onMid = function()
      p.cash = p.cash - 14; if c then c.trust = clamp(c.trust + 5, 0, 100) end
    end
  end
  local drop = (tpl == 6) and 20 or 18
  if settle then
    if settle ~= 3 and not (settle == 1 and canYes and p.cash >= amt * 4 or settle == 2 and canMid and p.cash >= amt * 2) then return false end
    if settle == 1 then onYes() elseif settle == 2 then onMid() elseif c then c.trust = max(0, c.trust - drop) end
    Social.pendingReq = nil; return true
  end
  if V.Talk then desc = V.Talk.request(req, desc) end
  V.card(8, 68, 116, 124); V.Face.who(13, 74, 1.06, { name = req.name, cid = req.cid, role = req.role }, 2)
  local y = max(250, V.wrapAt(desc, 136, 76, 332, 27) + 20)

  local function finishReq()
    Social.pendingReq = nil
    if V.Week and V.Week.lastReport and not V.Week.lastReport.seen then
      V.screen = 'week_report'
    else
      V.screen = 'place'
    end
  end

  local function did(i, label) if V.Habit and ASKS[tpl] then V.Habit.friend(tpl, i, label) end end
  V.btn(8, y, 464, 70, yesLbl, function()
    if not canYes then
      V.err = L('Не хватает денег или сил для полной помощи — выберите компромисс или отказ!', 'Not enough cash/stamina — pick compromise or refuse!')
      return
    end
    App.tx(function() onYes(); did(1, yesLbl); finishReq() end)
  end)

  V.btn(8, y + 80, 464, 70, midLbl, function()
    if not canMid then
      V.err = L('Даже на частичную помощь сейчас нет средств — придётся отказать.', 'Cannot afford partial help either — must refuse.')
      return
    end
    App.tx(function() onMid(); did(2, midLbl); finishReq() end)
  end)

  V.btn(8, y + 160, 464, 70, L('Отказать (-' .. drop .. ' дружбы)', 'Refuse (-' .. drop .. ' trust)'), function()
    App.tx(function()
      if c then c.trust = max(0, c.trust - drop) end
      V.log(L('Друзья','Friends'), L('Отказал в трудной просьбе (' .. req.name .. ') — дружба упала (-' .. drop .. ').', 'Refused ' .. req.name .. ' (-' .. drop .. ' trust).'))
      did(3, L('Отказать', 'Refuse')); finishReq()
    end)
  end)
end
function Social.settle(i) return drawFriendRequestScreen(i) end

V.Social = Social
App.reg('social', {
  townPeople = Social.townPeople,
  tryTriggerFriendRequest = Social.tryTriggerFriendRequest,
  day_step = function(p, led)
    for i = #Social.owedReturns, 1, -1 do
      local ow = Social.owedReturns[i]
      if (V.elapsed or 0) >= ow.dueDay then
        p.cash = p.cash + ow.amt
        if ow.fullAmt and ow.amt < ow.fullAmt then
          V.log(L('Друзья','Friends'), L(ow.name .. ' смог вернуть только $' .. ow.amt .. ' из $' .. ow.fullAmt .. ', извинившись за трудные дела.', ow.name .. ' could only repay $' .. ow.amt .. ' of $' .. ow.fullAmt .. '.'))
        else
          V.log(L('Друзья','Friends'), L(ow.name .. ' вернул весь долг +$' .. ow.amt .. ' с благодарностью!', ow.name .. ' repaid $' .. ow.amt .. '!'))
        end
        table.remove(Social.owedReturns, i)
      end
    end
  end,
  week_end = function(p, led)
    -- Gentle cooling of neglected acquaintances (-1/wk) + chance of a reciprocal friend request!
    local now = V.elapsed or 0
    for _, c in ipairs(Know.contacts) do
      local last = Social.talkDay[c.cid .. ':' .. c.name] or -99
      if (c.trust or 0) > 15 and now - last > 14 then c.trust = c.trust - 1 end
    end
    for k, d in pairs(Social.talkDay) do if now - d > 60 then Social.talkDay[k] = nil end end
    Social.tryTriggerFriendRequest(led)
  end,
  extra = function()
    return { ow = Social.owedReturns, pr = Social.pendingReq, ld = Social.lastReqDay, lt = Social.lastReqTpl, fd = Social.friendReqDay, hd = Social.helpedDay, td = Social.talkDay }
  end,
  setExtra = function(x)
    Social.owedReturns, Social.pendingReq = x.ow or {}, x.pr
    Social.lastReqDay, Social.lastReqTpl = x.ld or -40, x.lt or 0
    Social.friendReqDay, Social.helpedDay, Social.talkDay = x.fd or {}, x.hd or {}, x.td or {}
    Social.selectedNpc, Social.lastLine = nil, nil
  end,
  screens = { friend_req = drawFriendRequestScreen },
})
