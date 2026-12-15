-- 03b_social.lua: Living Townspeople, Coworkers, Cafe Patrons & Friendship Conversations
local V = App.V
local fl, min, max, round, clamp = App.math.fl, App.math.min, App.math.max, App.math.round, App.math.clamp
local L, Ltbl, roll = V.L, V.Ltbl, V.roll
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
  '«Цены нынче скачут, зато кто своё ремесло крепко знает, тому прибавку дают.»',
  '«Будешь искать жильё — спрашивай сначала у своих, по объявлениям дороже просят.»',
  '«Хорошо поговорили! Заходи ещё, не чужие ведь теперь люди.»',
}
local CHAT_LINES_EN = {
  '"We have not seen many newcomers lately. With steady hands you will do fine here!"',
  '"In our trade, patience beats haste. A skilled artisan always earns better pay."',
  '"Stopping by the cafe after a shift is the best way to hear news and unwind."',
  '"Prices move around, yet anyone who masters a craft gets paid noticeably more."',
  '"When looking for a room, ask folks you know first—street signs cost more."',
  '"Good talking with you! Drop by anytime, friend."',
}

local Social = {
  selectedNpc = nil,
  lastLine = nil,
  helpedDay = {}, -- npcName -> lastDayHelped
}

function Social.friendTier(trust)
  trust = trust or 15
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

-- Generate 5 living townspeople for `cid` on the fly (0 KB persistent RAM for unvisited cities!):
-- Coworkers from hero's current workplace + Cafe regulars + Neighbors/Artisans
function Social.townPeople(cid)
  local t = W.Cities()[cid]
  if not t or t.ghost then return {} end
  local Hero = V.Hero
  local Jobs = V.Jobs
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
        roleName = (slot == 1 and L('Напарник · ','Colleague · ') or L('Старший мастер · ','Senior · ')) .. Hero.craftName(craftId)
      elseif slot == 1 then
        craftId = 1 -- Leatherworker / local artisan!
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
        craftId = 10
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

  -- 1. Chat about everyday life & news (builds friendship, lifts mood & relieves stress)
  V.btn(8, 270, 464, 62, L('Поговорить о жизни и всяком (30 мин, +дружба)','Chat about life & news (30m, +friendship)'), function()
    if p.energy < 4 then V.err = L('Слишком устали для прогулки','Too tired right now'); return end
    App.tx(function()
      V.minute = (V.minute or 0) + 30
      if V.minute >= 60 then V.minute = V.minute - 60; V.hour = min(23, (V.hour or 8) + 1) end
      p.energy = max(0, p.energy - 3)
      p.mood = clamp((p.mood or 60) + 7, 0, 100)
      p.stress = max(0, (p.stress or 0) - 6)
      local c = Know.addContact(npc.name, npc.role, npc.cid, 0)
      -- First meeting sets base 18, subsequent chats add +9!
      if c.trust == 50 then c.trust = 22 else c.trust = clamp(c.trust + 9, 0, 100) end
      local idx = ((V.hour or 8) + c.trust) % #CHAT_LINES_RU + 1
      Social.lastLine = Ltbl(CHAT_LINES_RU, CHAT_LINES_EN, idx)
    end)
  end)

  -- 2. Talk shop / learn craft tricks!
  local crName = Hero.craftName(npc.craftId)
  V.btn(8, 340, 464, 62, L('Обсудить ремесло: ','Talk craft: ') .. crName .. L(' (1 ч, +навык)',' (1h, +skill)'), function()
    if p.energy < 8 then V.err = L('Нужно отдохнуть перед практикой','Need rest first'); return end
    App.tx(function()
      V.hour = min(23, (V.hour or 8) + 1)
      p.energy = max(0, p.energy - 7)
      local newLvl = Hero.gainCraft(p, npc.craftId, 3)
      if V.Jobs and V.Jobs.current and V.Jobs.current.craftId == npc.craftId then
        V.Jobs.current.weeklyPay = V.Jobs.effectivePay(p, V.Jobs.current.basePay, npc.craftId)
      end
      local c = Know.addContact(npc.name, npc.role, npc.cid, 0)
      if c.trust == 50 then c.trust = 20 else c.trust = clamp(c.trust + 6, 0, 100) end
      Social.lastLine = L('Показал тонкости дела («', 'Shared trade tips ("') .. crName .. L('» теперь ', '" is now ') .. newLvl .. '/100)!'
    end)
  end)

  -- 3. Treat to coffee / meal in cafe ($2 -> big friendship boost + satiety + town tip)
  V.btn(8, 410, 464, 62, L('Угостить обедом в кафе ($2 · крепче дружба)','Treat to cafe lunch ($2 · strong bond)'), function()
    if p.cash < 2 then V.err = L('Нужно $2','Need $2'); return end
    App.tx(function()
      p.cash = p.cash - 2
      V.hour = min(23, (V.hour or 8) + 1)
      p.satiety = clamp((p.satiety or 50) + 32, 0, 100)
      p.mood = clamp((p.mood or 60) + 10, 0, 100)
      local c = Know.addContact(npc.name, npc.role, npc.cid, 0)
      if c.trust == 50 then c.trust = 28 else c.trust = clamp(c.trust + 14, 0, 100) end
      local t = W.Cities()[npc.cid]
      local rent = Civic.monthlyRoomRent(t)
      if rent then Know.record(npc.cid, 'rent', '$' .. rent .. L('/мес','/mo'), npc.name, false) end
      Social.lastLine = L('За обедом разговорились по душам и обсудили местные цены!', 'Had a warm meal together and talked local prices!')
    end)
  end)

  -- 4. Friend favors (unlocked once Friends >= 55!)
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
        Social.lastLine = L('«Для друга не жалко! Замолвлю за тебя словечко перед мастерами.»',
                            '"Anything for a friend! I will put in a good word for you."')
      end)
    end)
  else
    V.text(16, 496, L('Подружитесь до 55/100 («Друг»), чтобы просить рекомендации и выручку.',
                      'Reach 55/100 ("Friend") to ask for job recommendations & favors.'), 448, 17)
  end

  V.bottom(function() V.filter = 3; V.screen = 'place' end, L('К людям в городе','Back to People'))
end

V.Social = Social
App.reg('social', {
  townPeople = Social.townPeople,
  openTalk = Social.openTalk,
  screens = { talk_npc = drawTalkScreen },
})
