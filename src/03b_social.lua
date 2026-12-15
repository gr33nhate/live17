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
  '«Хорошо поговорили! Заходи ещё, не чужие ведь теперь люди.»',
}
local CHAT_LINES_EN = {
  '"We have not seen many newcomers lately. With steady hands you will do fine here!"',
  '"In our trade, patience beats haste. A skilled artisan always earns better pay."',
  '"Stopping by the cafe after a shift is the best way to hear news and unwind."',
  '"True friendship is tested when someone actually needs a hand in tough times."',
  '"When looking for a room, ask folks you know first—street signs cost more."',
  '"Good talking with you! Drop by anytime, friend."',
}

local Social = {
  selectedNpc = nil,
  lastLine = nil,
  helpedDay = {},
  pendingReq = nil, -- Reciprocal friendship test! { contactIdx, name, role, cid, kind='money'|'help'|'favor', amt, dueReturnDay }
  owedReturns = {}, -- { { name, amt, dueDay } }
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
function Social.tryTriggerFriendRequest(led)
  if Social.pendingReq then return true end
  local curCid = W.S(V.hero)
  local candidates = {}
  for idx, c in ipairs(Know.contacts) do
    if (c.trust or 0) >= 30 and c.cid == curCid then candidates[#candidates + 1] = { idx = idx, c = c } end
  end
  if #candidates == 0 then return false end
  if V.rollHero(100) > 42 then return false end

  local pick = candidates[(V.rollHero(#candidates))]
  local c = pick.c
  local isMayor = V.Politics and V.Politics.mayorCid == curCid
  local r = V.rollHero(3)
  local kind = (isMayor and r == 3) and 'favor' or (r == 1 and 'money' or 'labor')
  local amt = kind == 'money' and (14 + (V.rollHero(4) * 5)) or 24

  Social.pendingReq = {
    idx = pick.idx, name = c.name, role = c.role, cid = c.cid,
    kind = kind, amt = amt,
  }
  if led then
    led.stopReason = L('Просьба друга (' .. c.name .. ') — требуется ваш ответ!', 'A friend (' .. c.name .. ') asks for your help!')
  end
  V.screen = 'friend_req'
  return true
end

local function drawFriendRequestScreen()
  local req = Social.pendingReq; local p = V.person
  if not req or not p then V.screen = 'place'; return end
  local c = Know.contacts[req.idx]
  local curTrust = c and c.trust or 40

  V.header(L('Проверка дружбы · ', 'Friendship Test · ') .. req.name)
  V.card(8, 68, 464, 152)
  V.bold(16, 76, req.name .. ' (' .. req.role .. ') · ' .. Social.friendTier(curTrust) .. ' ' .. curTrust .. '/100', 444, 18)

  local desc, yesLbl, canAfford
  if req.kind == 'money' then
    desc = L('«Слушай, беда дома — срочно нужно перехватить $' .. req.amt .. ' на лекарства и ремонт до получки! Через две недели верну всё до копейки. Выручишь по-дружески?»',
             '"Things got rough at home — I urgently need to borrow $' .. req.amt .. ' for two weeks. Can you help a friend out?"')
    canAfford = (p.cash >= req.amt)
    yesLbl = canAfford and L('Выручить деньгами (-$' .. req.amt .. ', вернёт через 2 нед., +14 дружбы)', 'Lend $' .. req.amt .. ' (+14 friendship, repaid in 2 wk)')
                       or L('Не хватает денег в кошельке (нужно $' .. req.amt .. ')', 'Not enough money (need $' .. req.amt .. ')')
  elseif req.kind == 'labor' then
    desc = L('«В эти выходные крыша потекла и дрова разгрузить некому — один не справлюсь! Поможешь полдня руками? Понимаю, что устал, но больше просить некого.»',
             '"My roof is leaking and I cannot haul the timber alone! Can you spare half a day and 24 energy to help me?"')
    canAfford = (p.energy >= 24)
    yesLbl = canAfford and L('Прийти и помочь руками (-24 бодрости, +12 дружбы)', 'Help out (-24 energy, +12 friendship)')
                       or L('Нет сил помочь (нужно 24 бодрости, сейчас ' .. p.energy .. ')', 'Too exhausted (need 24 energy, have ' .. p.energy .. ')')
  else
    desc = L('«Ты теперь большой человек в Ратуше! Можешь замять штраф лавке моего брата и подвинуть очередь? По закону нельзя, но мы же свои люди...»',
             '"You run City Hall now! Can you waive my brother\'s shop fine quietly? It bends the rules, but we are friends..."')
    canAfford = true
    yesLbl = L('Помочь по блату (+12 дружбы, но -8% одобрения в городе!)', 'Pull strings (+12 friendship, -8% town approval!)')
  end
  V.wrap(desc, 108, 444, 21)

  V.btn(8, 240, 464, 68, yesLbl, function()
    if not canAfford then
      V.err = L('У вас физически нет ресурса — придётся извиниться и отказать!', 'You lack the cash/energy — you have to refuse!')
      return
    end
    App.tx(function()
      if req.kind == 'money' then
        p.cash = p.cash - req.amt
        Social.owedReturns[#Social.owedReturns + 1] = { name = req.name, amt = req.amt, dueDay = (V.elapsed or 0) + 14 }
        if c then c.trust = clamp(c.trust + 14, 0, 100) end
        V.log(L('Друзья','Friends'), L('Выручил друга (' .. req.name .. ') суммой $' .. req.amt .. ' до получки.', 'Lent friend ' .. req.name .. ' $' .. req.amt .. '.'))
      elseif req.kind == 'labor' then
        p.energy = max(0, p.energy - 24); V.hour = min(23, (V.hour or 8) + 4)
        if c then c.trust = clamp(c.trust + 12, 0, 100) end
        V.log(L('Друзья','Friends'), L('Помог другу (' .. req.name .. ') с тяжёлой работой по дому (+дружба).', 'Helped ' .. req.name .. ' with heavy repairs.'))
      else
        if c then c.trust = clamp(c.trust + 12, 0, 100) end
        if V.Politics and V.Politics.changeApproval then V.Politics.changeApproval(req.cid, -8) end
        V.log(L('Мэрия','Politics'), L('Пошёл навстречу просьбе друга (' .. req.name .. ') в обход правил (-8% одобрения).', 'Granted favor to ' .. req.name .. ' (-8% approval).'))
      end
      Social.pendingReq = nil
      V.screen = 'place'
    end)
  end)

  local drop = req.kind == 'favor' and 22 or 18
  V.btn(8, 322, 464, 68, L('Отказать («Не могу сейчас» · -' .. drop .. ' к дружбе!)', 'Refuse ("I cannot right now" · -' .. drop .. ' friendship!)'), function()
    App.tx(function()
      if c then c.trust = max(0, c.trust - drop) end
      V.log(L('Друзья','Friends'), L('Пришлось отказать в просьбе (' .. req.name .. ') — отношения заметно охладели (-' .. drop .. ').', 'Refused ' .. req.name .. '\'s request (-' .. drop .. ' trust).'))
      Social.pendingReq = nil
      V.screen = 'place'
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
    -- Repay friend loans on due date!
    for i = #Social.owedReturns, 1, -1 do
      local ow = Social.owedReturns[i]
      if (V.elapsed or 0) >= ow.dueDay then
        p.cash = p.cash + ow.amt
        V.log(L('Друзья','Friends'), L(ow.name .. ' честно вернул долг +$' .. ow.amt .. ' с благодарностью!', ow.name .. ' repaid $' .. ow.amt .. '!'))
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
