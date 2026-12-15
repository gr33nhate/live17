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

local CHAT_LINES_RU = {
  '«Давно у нас новых лиц не видать. Если руки не ленивые — не пропадёшь!»',
  '«В нашем деле главное — не спешить. Хороший мастер всегда при куске хлеба.»',
  '«Вечером в кафе после смены самое то посидеть — и новости узнаешь, и отдохнёшь.»',
  '«Дружба не за чаем познаётся, а когда выручить надо в трудный день.»',
  '«Будешь искать жильё — спрашивай сначала у своих, по объявлениям дороже просят.»',
  '«Читал свежую газету? Пишут, в соседних городах открывают новые цеха и платят выше.»',
  '«Без диплома сейчас выше бригадира не прыгнешь — присмотрись, в каких городах есть ВУЗ.»',
  '«Если копишь капитал — лучше своё дело с цехами открыть, чем всю жизнь на чужого дядю.»',
  '«Следи за напряжением: если работать на износ без отдыха, здоровье мигом посадишь.»',
  '«В Ратуше опять спорят из-за налогов. Был бы толковый мэр из наших — навёл бы порядок!»',
  '«Хорошо поговорили! Заходи ещё, не чужие ведь теперь люди.»',
}
local CHAT_LINES_EN = {
  '"We have not seen many newcomers lately. With steady hands you will do fine here!"',
  '"In our trade, patience beats haste. A skilled artisan always earns better pay."',
  '"Stopping by the cafe after a shift is the best way to hear news and unwind."',
  '"True friendship is tested when someone actually needs a hand in tough times."',
  '"When looking for a room, ask folks you know first—street signs cost more."',
  '"Read the paper lately? Booming neighbor towns are hiring at higher wages."',
  '"Without a diploma you hit a ceiling fast — check which nearby cities have a University."',
  '"Once you save up capital, opening your own workshop beats wage labor."',
  '"Watch your stress and health — burnout sneaks up if you never rest."',
  '"City Hall is arguing over taxes again. Someone sensible ought to run for Mayor!"',
  '"Good talking with you! Drop by anytime, friend."',
}

local Social = {
  selectedNpc = nil,
  lastLine = nil,
  helpedDay = {},
  lastReqDay = -40,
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

function Social.townPeople(cid)
  local t = W.Cities()[cid]
  if not t or t.ghost then return {} end
  local Hero, Jobs = V.Hero, V.Jobs
  local dead = V.Under and V.Under.deadNpcs or {}
  local list = {}

  for slot = 1, 5 do
    local seedKey = cid * 61 + slot * 17
    local fem = (seedKey % 2 == 0)
    local fn = fem and Ltbl(FIRST_F_RU, FIRST_F_EN, (seedKey % #FIRST_F_RU) + 1)
                    or Ltbl(FIRST_M_RU, FIRST_M_EN, (seedKey % #FIRST_M_RU) + 1)
    local sur = Civic.mayor({ originId = cid * 13 + slot * 7 }):match('%S+$') or ''
    local fullName = fn .. ' ' .. sur

    if not dead[fullName] then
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
        roleName = slot == 3 and L('Хозяйка буфета','Cafe host') or (L('Местный · ','Local · ') .. Hero.craftName(craftId))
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
        trait = trait, trust = trust,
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
  if led then
    led.stopReason = L('Обращение знакомого (' .. c.name .. ') — нужно решение!', 'Friend (' .. c.name .. ') asks for help!')
  end
  V.screen = 'friend_req'
  return true
end

local function drawFriendRequestScreen()
  local req = Social.pendingReq; local p = V.person
  if not req or not p then V.screen = 'place'; return end
  local c = Know.contacts[req.idx]
  local curTrust = c and c.trust or 40
  local tpl = req.tpl or 1
  local amt = req.amt or 24
  local halfAmt = max(4, round(amt * 0.4))

  V.header(L('Просьба друга · ', 'Friend Request · ') .. req.name)
  V.card(8, 66, 464, 144)
  V.bold(16, 74, req.name .. ' (' .. req.role .. ') · ' .. Social.friendTier(curTrust) .. ' ' .. curTrust .. '/100', 444, 17)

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
  V.wrap(desc, 104, 444, 19)

  local function finishReq()
    Social.pendingReq = nil
    if V.Week and V.Week.lastReport and not V.Week.lastReport.seen then
      V.screen = 'week_report'
    else
      V.screen = 'place'
    end
  end

  V.btn(8, 224, 464, 62, yesLbl, function()
    if not canYes then
      V.err = L('Не хватает денег или сил для полной помощи — выберите компромисс или отказ!', 'Not enough cash/stamina — pick compromise or refuse!')
      return
    end
    App.tx(function() onYes(); finishReq() end)
  end)

  V.btn(8, 296, 464, 58, midLbl, function()
    if not canMid then
      V.err = L('Даже на частичную помощь сейчас нет средств — придётся отказать.', 'Cannot afford partial help either — must refuse.')
      return
    end
    App.tx(function() onMid(); finishReq() end)
  end)

  local drop = (tpl == 6) and 20 or 18
  V.btn(8, 364, 464, 58, L('Отказать прямо (-' .. drop .. ' к дружбе, сберечь своё)', 'Refuse ("Cannot help" · -' .. drop .. ' trust)'), function()
    App.tx(function()
      if c then c.trust = max(0, c.trust - drop) end
      V.log(L('Друзья','Friends'), L('Отказал в трудной просьбе (' .. req.name .. ') — дружба упала (-' .. drop .. ').', 'Refused ' .. req.name .. ' (-' .. drop .. ' trust).'))
      finishReq()
    end)
  end)
end

function Social.openTalk(npc)
  Social.selectedNpc = npc
  local idx = ((npc.cid + npc.slot + (V.day or 1)) % #CHAT_LINES_RU) + 1
  Social.lastLine = Ltbl(CHAT_LINES_RU, CHAT_LINES_EN, idx)
  V.err = nil
  V.screen = 'talk_npc'
end

local function drawTalkScreen()
  local npc = Social.selectedNpc
  local p = V.person; local Hero = V.Hero
  if not npc or not p then V.screen = 'place'; return end
  npc.trust = Social.findTrust(npc.cid, npc.name)
  local tier = Social.friendTier(npc.trust)

  V.header(npc.name .. ' · ' .. npc.age .. L(' л.',' y'))
  V.card(8, 68, 464, 96)
  V.bold(16, 76, '[' .. npc.place .. ']  ' .. npc.role, 444, 18)
  V.text(16, 104, L('Характер: ','Trait: ') .. npc.trait, 444, 17)
  V.text(16, 130, L('Отношения: ','Bond: ') .. tier .. ' (' .. npc.trust .. '/100)', 444, 18)

  if Social.lastLine then
    V.card(8, 172, 464, 86)
    V.wrap(Social.lastLine, 182, 440, 22)
  end

  V.btn(8, 270, 464, 62, L('Поговорить о жизни и всяком (30 мин, +дружба)','Chat about life & news (30m, +friendship)'), function()
    if p.energy < 4 then V.err = L('Слишком устали для прогулки','Too tired right now'); return end
    App.tx(function()
      V.minute = (V.minute or 0) + 30
      if V.minute >= 60 then V.minute = V.minute - 60; V.hour = min(23, (V.hour or 8) + 1) end
      p.energy = max(0, p.energy - 3)
      p.mood = clamp((p.mood or 60) + 7, 0, 100)
      p.stress = max(0, (p.stress or 0) - 6)
      local c = Know.addContact(npc.name, npc.role, npc.cid, 0)
      local prevT = c.trust == 50 and 12 or c.trust
      c.trust = clamp(prevT + 8, 0, 100)
      if prevT < 55 and c.trust >= 55 then
        V.log(L('Друзья','Friends'), L('Стали настоящими друзьями с ' .. npc.name .. ' (' .. npc.role .. ')!', 'Became true friends with ' .. npc.name .. '!'))
      end
      local idx = ((V.hour or 8) + c.trust) % #CHAT_LINES_RU + 1
      Social.lastLine = Ltbl(CHAT_LINES_RU, CHAT_LINES_EN, idx)
    end)
  end)

  local crName = Hero.craftName(npc.craftId)
  V.btn(8, 340, 464, 62, L('Обсудить дело: ','Talk craft: ') .. crName .. L(' (1 ч, +навык)',' (1h, +skill)'), function()
    if p.energy < 8 then V.err = L('Нужно отдохнуть перед практикой','Need rest first'); return end
    App.tx(function()
      V.hour = min(23, (V.hour or 8) + 1)
      p.energy = max(0, p.energy - 7)
      local newLvl = Hero.gainCraft(p, npc.craftId, 3)
      if V.Jobs and V.Jobs.current and V.Jobs.current.craftId == npc.craftId then
        V.Jobs.current.weeklyPay = V.Jobs.effectivePay(p, V.Jobs.current.basePay, npc.craftId)
      end
      local c = Know.addContact(npc.name, npc.role, npc.cid, 0)
      c.trust = clamp((c.trust == 50 and 14 or c.trust) + 5, 0, 100)
      Social.lastLine = L('Переняли тонкости дела («', 'Shared trade tips ("') .. crName .. L('» теперь ', '" is now ') .. newLvl .. '/100)!'
      V.log(L('Навык','Skill'), L('Беседа с ' .. npc.name .. ': навык «' .. crName .. '» вырос до ' .. newLvl .. '/100.', 'Learned ' .. crName .. ' (' .. newLvl .. '/100).'))
    end)
  end)

  V.btn(8, 410, 464, 62, L('Угостить обедом в кафе ($2 · крепче дружба)','Treat to cafe lunch ($2 · strong bond)'), function()
    if p.cash < 2 then V.err = L('Нужно $2','Need $2'); return end
    App.tx(function()
      p.cash = p.cash - 2
      V.hour = min(23, (V.hour or 8) + 1)
      p.satiety = clamp((p.satiety or 50) + 32, 0, 100)
      p.mood = clamp((p.mood or 60) + 10, 0, 100)
      local c = Know.addContact(npc.name, npc.role, npc.cid, 0)
      c.trust = clamp((c.trust == 50 and 18 or c.trust) + 12, 0, 100)
      local t = W.Cities()[npc.cid]
      local wkRent = V.Items and V.Items.weeklyRoomRent and V.Items.weeklyRoomRent(t)
      if wkRent then Know.record(npc.cid, 'rent', '$' .. wkRent .. L('/нед','/wk'), npc.name, false) end
      Social.lastLine = L('Посидели за обедом в кафе и обсудили жизнь в городе!', 'Shared lunch at the cafe and talked local news!')
    end)
  end)

  if npc.trust >= 55 then
    V.btn(8, 480, 464, 62, L('Попросить дружескую рекомендацию / выручку','Ask friend for recommendation / $12 help'), function()
      local last = Social.helpedDay[npc.name] or -99
      if (V.elapsed or 0) - last < 14 then
        V.err = L('Недавно уже выручал — подождите пару недель','Already helped recently — wait 2 weeks'); return
      end
      App.tx(function()
        Social.helpedDay[npc.name] = V.elapsed or 0
        p.hasRec = true
        if p.cash < 15 then p.cash = p.cash + 12 end
        V.log(L('Друзья','Friends'), L('Друг ' .. npc.name .. ' дал рекомендацию и поддержал в делах.', 'Friend ' .. npc.name .. ' vouched for you.'))
        Social.lastLine = L('«Для друга не жалко! Замолвлю за тебя словечко перед мастерами.»',
                            '"Anything for a friend! I will put in a good word for you."')
      end)
    end)
  else
    V.text(16, 496, L('Дружба от 55/100 даёт выручку, но друзья тоже будут просить вашей помощи!',
                      'Friends (55+) help you out, though they will also test your loyalty in tough times!'), 448, 16)
  end

  V.bottom(function() V.filter = 3; V.screen = 'place' end, L('К людям в городе','Back to People'))
end

V.Social = Social
App.reg('social', {
  townPeople = Social.townPeople,
  openTalk = Social.openTalk,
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
    for _, c in ipairs(Know.contacts) do
      if (c.trust or 0) > 15 then c.trust = c.trust - 1 end
    end
    Social.tryTriggerFriendRequest(led)
  end,
  screens = { talk_npc = drawTalkScreen, friend_req = drawFriendRequestScreen },
})
