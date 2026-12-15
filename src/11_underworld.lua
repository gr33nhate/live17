-- 11_underworld.lua: Sports Betting, Bilateral Private Loans, 5-Rank Mafia Hierarchy (13-wk Union Vote) & Dangerous Missions
local V = App.V
local fl, min, max, round, clamp = App.math.fl, App.math.min, App.math.max, App.math.round, App.math.clamp
local L, esc, unesc, roll = V.L, V.esc, V.unesc, V.roll
local W, Civic, Know, Hero = V.World, V.Civic, V.Know, V.Hero

local RANKS_RU = {[0]='Независимый', 'Рядовой участник', 'Глава группы', 'Глава города', 'Глава страны'}
local RANKS_EN = {[0]='Independent', 'Member', 'Group Boss', 'City Boss', 'Country Boss'}

local Under = {
  nextCid = 1,
  bets = {},          -- { id, cid, stake, odds10, matchDay, status='open'|'won'|'lost'|'cancelled', bookCashDelta }
  bookie = nil,       -- player bookmaker shop { cid, licensed, cash, reserved }
  betNet4w = 0,
  selfBanUntil = 0,   -- voluntary self-exclusion day
  contracts = {},     -- bilateral loans { id, role='lender'|'borrower', party, cid, principal, interestAcc, wkFee, dueDay, partyCash, status='active'|'closed' }
  rank = 0,           -- 0..4
  orgCid = 0,
  endorsements = 0,
  orgTreasury = 0,    -- common organization treasury (transfers to successor on lost vote!)
  lastVoteWeek = 0,
  deadNpcs = {},      -- npcName -> true (permanently removed from contacts & future meetings!)
  mission = nil,      -- { id, cid, targetNpc, reward, stage='offer'|'conflict'|'confirm_kill'|'done', outcome='' }
}

function Under.rankTitle()
  return (V.ru and RANKS_RU or RANKS_EN)[Under.rank or 0]
end

-- ============================================================================
-- 1. SPORTS BETTING ("По обе стороны ставки": Player, Clerk, Bookmaker & Self-Ban)
-- ============================================================================
function Under.placeBet(cid, stake, odds10, matchDay)
  local p = V.person
  if not p or stake <= 0 or p.cash < stake then return false, L('Не хватает свободных денег','Not enough cash') end
  if (V.elapsed or 0) < (Under.selfBanUntil or 0) then
    return false, L('Действует добровольный запрет на ставки','Voluntary self-exclusion active')
  end
  if Under.bookie and Under.bookie.cid == cid then
    return false, L('Владелец не ставит в своей конторе','Bookmaker cannot bet in own shop')
  end
  return App.tx(function()
    p.cash = p.cash - stake
    local id = #Under.bets + 1
    local b = {
      id = id, cid = cid, stake = stake, odds10 = odds10 or 24, -- 24 => 2.4x
      matchDay = matchDay or ((V.elapsed or 0) + (6 - min(5, V.weekday()))),
      status = 'open',
    }
    Under.bets[id] = b
    return true, b
  end)
end

-- Resolve match once (`forcedOutcome`: 'win' | 'loss' | 'cancel' | nil for fair random match outcome!)
function Under.settleBet(b, forcedOutcome)
  local p = V.person
  if not b or b.status ~= 'open' or not p then return false end
  return App.tx(function()
    local res = forcedOutcome
    if not res then
      -- Fair sportsbook probability at 2.4x odds: 6% cancelled, 36% win, 58% loss (no deterministic same-day repeat!)
      local r = V.rollHero(100)
      res = r <= 6 and 'cancel' or r <= 42 and 'win' or 'loss'
    end
    if res == 'cancel' then
      p.cash = p.cash + b.stake
      b.status = 'cancelled'
      Under.lastBetMsg = L('Матч отменён из-за ливня — взнос $' .. b.stake .. ' возвращён.', 'Match rained out — $' .. b.stake .. ' stake refunded.')
    elseif res == 'win' then
      local payout = round(b.stake * b.odds10 / 10.0)
      p.cash = p.cash + payout
      Under.betNet4w = (Under.betNet4w or 0) + (payout - b.stake)
      b.status = 'won'
      Under.lastBetMsg = L('ПОБЕДА 2:1! Выплата +$' .. payout .. ' (чистыми +$' .. (payout - b.stake) .. ')!', 'WIN 2:1! Payout +$' .. payout .. '!')
    else
      Under.betNet4w = (Under.betNet4w or 0) - b.stake
      b.status = 'lost'
      Under.lastBetMsg = L('ПРОИГРЫШ 0:2! Ставка -$' .. b.stake .. ' ушла букмекеру.', 'LOSS 0:2! Lost stake -$' .. b.stake .. '.')
    end
    return true, b.status
  end)
end

function Under.openBookie(cid, licensed, capital)
  local p = V.person
  local cap = capital or 60
  if V.Biz and V.Biz.openNew then
    local ok, f = V.Biz.openNew(cid, 6, cap, licensed and L('Букмекерская касса','Licensed Bookie') or L('Подпольный тотализатор','Shadow Bookie'), licensed)
    if not ok then return false, f end
    Under.bookie = { cid = cid, licensed = licensed and true or false, cash = cap, reserved = 0, firmId = f.id }
    return true
  end
  local fee = (licensed and 60 or 15) + cap
  if not p or p.cash < fee then return false, L('Нужно ','Need ') .. V.dollars(fee) end
  return App.tx(function()
    p.cash = p.cash - fee
    Under.bookie = { cid = cid, licensed = licensed and true or false, cash = cap, reserved = 0 }
    return true
  end)
end

-- ============================================================================
-- 2. BILATERAL PRIVATE LOANS ("Одно обязательство для обеих сторон", Interest-First!)
-- ============================================================================
function Under.createPrivateLoan(role, partyName, cid, principal, wkFee, partyCash)
  local p = V.person
  if not p or principal <= 0 then return false end
  if role == 'lender' and p.cash < principal then return false, L('Не хватает денег для выдачи займа','Not enough cash to lend') end
  return App.tx(function()
    if role == 'lender' then p.cash = p.cash - principal else p.cash = p.cash + principal end
    local id = Under.nextCid; Under.nextCid = Under.nextCid + 1
    local c = {
      id = id, role = role, party = partyName, cid = cid,
      principal = principal, interestAcc = 0, wkFee = wkFee,
      dueDay = (V.elapsed or 0) + 7,
      partyCash = partyCash ~= nil and partyCash or principal,
      status = 'active',
    }
    Under.contracts[#Under.contracts + 1] = c
    return true, c
  end)
end

function Under.accrueContractWeek(c)
  if not c or c.status ~= 'active' or c.principal <= 0 then return 0 end
  c.interestAcc = (c.interestAcc or 0) + (c.wkFee or 0)
  return c.principal + c.interestAcc
end

-- Interest-first partial or full repayment (`$60 + $3 - $23 -> $40` exact TZ rule!)
function Under.applyContractPayment(c, payAmount)
  local p = V.person
  if not c or c.status ~= 'active' or payAmount <= 0 then return false end
  if c.role == 'lender' then
    payAmount = min(payAmount, c.partyCash or payAmount) -- Debtor cannot pay more than they actually have!
    if payAmount <= 0 then return false, L('У должника нет денег','Debtor has $0') end
  elseif p.cash < payAmount then
    return false, L('Не хватает денег','Not enough cash')
  end
  return App.tx(function()
    if c.role == 'lender' then
      c.partyCash = max(0, (c.partyCash or 0) - payAmount)
      p.cash = p.cash + payAmount
    else
      p.cash = p.cash - payAmount
    end
    local intPaid = min(c.interestAcc or 0, payAmount)
    c.interestAcc = (c.interestAcc or 0) - intPaid
    local prinPaid = payAmount - intPaid
    c.principal = max(0, c.principal - prinPaid)
    if c.principal == 0 and c.interestAcc == 0 then c.status = 'closed' end
    return true, c.principal
  end)
end

function Under.resolveOverdue(c, action)
  local p = V.person; if not c or c.status ~= 'active' then return false end
  return App.tx(function()
    if action == 'forgive' then
      c.principal = 0; c.interestAcc = 0; c.status = 'closed'
      Know.addContact(c.party, L('должник','debtor'), c.cid, 12)
    elseif action == 'negotiate' then
      c.dueDay = (V.elapsed or 0) + 7
      local part = min(c.partyCash or 0, fl((c.principal + c.interestAcc) * 0.35))
      if part > 0 then Under.applyContractPayment(c, part) end
    elseif action == 'court' then
      if p.cash >= 10 then
        p.cash = p.cash - 10
        local collect = min(c.partyCash or 0, c.principal + c.interestAcc)
        if collect > 0 then Under.applyContractPayment(c, collect) end
      end
    elseif action == 'intimidate' then
      local collect = min(c.partyCash or 0, c.principal + c.interestAcc)
      if collect > 0 then Under.applyContractPayment(c, collect) end
      Know.addContact(c.party, L('должник','debtor'), c.cid, -35)
      local t = W.Cities()[c.cid]
      local arr = (V.EduLaw and V.EduLaw.arrestChance(t, 15)) or 35
      if V.rollHero(100) <= arr and V.EduLaw then
        V.EduLaw.legalCase = { country = t.country, cid = c.cid, charge = L('Вымогательство','Extortion'), dueDay = (V.elapsed or 0) + 3, fine = 45, prisonDays = 14, hasLawyer = false }
      end
    end
    return true
  end)
end

-- ============================================================================
-- 3. CRIMINAL HIERARCHY (Ranks 0..4 & 13-Week Country Union Vote + Treasury Succession)
-- ============================================================================
function Under.orgCitiesInCountry(countryId)
  local list = {}
  for cid, c in ipairs(W.Cities()) do
    if not c.ghost and c.country == countryId and c.class >= 2 then list[#list + 1] = cid end
  end
  if #list == 0 then
    for cid, c in ipairs(W.Cities()) do if not c.ghost and c.country == countryId then list[#list + 1] = cid end end
  end
  return list
end

function Under.joinOrganization(cid)
  if Under.rank > 0 then return false end
  return App.tx(function()
    Under.rank = 1; Under.orgCid = cid; Under.endorsements = 0
    return true
  end)
end

function Under.promoteRank(votesFor, totalOrgsOverride)
  local cid = Under.orgCid > 0 and Under.orgCid or W.S(V.hero) or 1
  local t = W.Cities()[cid]
  local countryOrgs = totalOrgsOverride or #Under.orgCitiesInCountry(t and t.country or 1)
  return App.tx(function()
    if Under.rank == 1 and Under.endorsements >= 2 then
      Under.rank = 2; Under.orgTreasury = 120; return true
    elseif Under.rank == 2 then
      Under.rank = 3; Under.orgTreasury = Under.orgTreasury + 250; return true
    elseif Under.rank == 3 then
      -- TZ: In a country with only 1 city organization, max available rank is City Boss (3)!
      if countryOrgs < 2 then return false, L('В стране одна организация — высший ранг Глава города','Single-city org: max rank is City Boss') end
      local vFor = votesFor or countryOrgs
      if vFor * 2 > countryOrgs then
        Under.rank = 4; Under.orgTreasury = Under.orgTreasury + 600; Under.lastVoteWeek = fl((V.elapsed or 0) / 7)
        return true
      end
      return false, L('Нет большинства голосов городов страны','Need majority of active city organizations')
    end
    return false
  end)
end

-- 13-week Union confirmation vote: tie keeps incumbent; loss transfers `orgTreasury` to successor while keeping personal cash!
function Under.runUnionVote(votesFor, votesAgainst)
  if Under.rank < 4 then return false end
  return App.tx(function()
    if votesFor >= votesAgainst then
      -- Majority or tie keeps incumbent!
      return true, 'kept'
    else
      -- Lost union vote: common treasury passes to successor, personal wallet & property stay untouched!
      Under.orgTreasury = 0
      Under.rank = 3
      return true, 'transferred'
    end
  end)
end

-- ============================================================================
-- 4. DANGEROUS MISSION ("Дело может стать последним": Explicit Kill Confirm, Arrest & NPC Fate)
-- ============================================================================
function Under.removeDeadNpc(npcName)
  Under.deadNpcs[npcName] = true
  for i = #Know.contacts, 1, -1 do
    if Know.contacts[i].name == npcName then table.remove(Know.contacts, i) end
  end
end

function Under.startMission(cid)
  if Under.mission and Under.mission.stage ~= 'done' then return false end
  local npc = Civic.mayor({ originId = cid * 19 + 3 })
  if Under.deadNpcs[npc] then npc = npc .. ' II' end
  return App.tx(function()
    Under.mission = {
      id = (V.txSeq or 0) + 1, cid = cid, targetNpc = npc,
      reward = 65, stage = 'conflict', outcome = '',
    }
    return true, Under.mission
  end)
end

-- Choices: 'abort' | 'negotiate' | 'nonlethal' | 'ask_kill' | 'confirm_kill' | 'cancel_kill'
function Under.resolveMission(choice, deterministicRoll)
  local m = Under.mission; local p = V.person
  if not m or m.stage == 'done' or not p then return false end
  if choice == 'ask_kill' then
    return App.tx(function() m.stage = 'confirm_kill'; return true end)
  elseif choice == 'cancel_kill' then
    return App.tx(function() m.stage = 'conflict'; return true end)
  end

  return App.tx(function()
    local t = W.Cities()[m.cid]
    local r = deterministicRoll or V.rollHero(100)
    if choice == 'abort' then
      m.stage = 'done'; m.outcome = 'aborted'
      if Under.rank > 0 then Under.endorsements = max(0, Under.endorsements - 1) end
    elseif choice == 'negotiate' then
      if r <= 60 then
        p.cash = p.cash + fl(m.reward * 0.5)
        m.stage = 'done'; m.outcome = 'negotiated'
      else
        m.outcome = 'talks_failed' -- Remains in conflict for a new player choice!
        return true, m.outcome
      end
    elseif choice == 'nonlethal' then
      if r <= 15 then
        p.health = 0; p.alive = false
        m.stage = 'done'; m.outcome = 'hero_died'
        if V.EduLaw then V.EduLaw.checkDeathBio() end
        return true, m.outcome
      else
        p.cash = p.cash + m.reward
        p.health = max(5, p.health - 12)
        Under.endorsements = (Under.endorsements or 0) + 1
        m.stage = 'done'; m.outcome = 'completed_nonlethal'
      end
    elseif choice == 'confirm_kill' and m.stage == 'confirm_kill' then
      if r <= 18 then
        p.health = 0; p.alive = false
        m.stage = 'done'; m.outcome = 'hero_died'
        if V.EduLaw then V.EduLaw.checkDeathBio() end
        return true, m.outcome
      else
        -- Target NPC permanently dies & disappears from future encounters!
        Under.removeDeadNpc(m.targetNpc)
        p.cash = p.cash + m.reward
        p.stress = clamp((p.stress or 0) + 25, 0, 100)
        Under.endorsements = (Under.endorsements or 0) + 1
        m.stage = 'done'; m.outcome = 'target_killed'
      end
    else
      return false
    end

    -- Separate Arrest Check (strictly monotonic with city safety, >0 even at low safety, even after success!)
    if m.stage == 'done' and choice ~= 'abort' and p.alive then
      local arrChance = (V.EduLaw and V.EduLaw.arrestChance(t, choice == 'confirm_kill' and 32 or 16)) or 30
      local ar = deterministicRoll or roll(m.id * 37, (V.elapsed or 0) + 707, 100)
      if ar <= arrChance and V.EduLaw then
        V.EduLaw.legalCase = {
          country = t and t.country or 1, cid = m.cid,
          charge = choice == 'confirm_kill' and L('Тяжкое преступление','Violent felony') or L('Налёт','Assault & raid'),
          dueDay = (V.elapsed or 0) + 3, fine = 120, prisonDays = choice == 'confirm_kill' and 60 or 21, hasLawyer = false,
        }
        m.outcome = m.outcome .. '+arrested'
      end
    end
    return true, m.outcome
  end)
end

-- UI Screens: Underworld Hub (Betting, Private Loans, Organization/Missions)
local function drawUnderScreen()
  local p = V.person; local cid = W.S(V.hero); local t = W.city(V.hero)
  V.header(L('Ставки, частные займы и тень', 'Betting, Private Loans & Shadows'))
  V.tabs({L('Ставки','Betting'), L('Частные долги','Loans'), L('Организация','Syndicate')})

  if V.filter == 1 then
    local cLaw = V.EduLaw and V.EduLaw.countryLaw(W.C(V.hero))
    if V.debug and cLaw then V.info(0, '[DEBUG] BetRule=' .. cLaw.betRule .. ' · 4wNet=' .. V.dollars(Under.betNet4w)) end
    V.text(16, 202, L('4-нед. итог ставок: ','4-wk net: ') .. V.dollars(Under.betNet4w) .. ((V.elapsed or 0) < Under.selfBanUntil and L(' [Самозапрет]',' [Self-banned]') or ''), 448, 17)
    if Under.lastBetMsg then
      V.card(8, 226, 464, 44)
      V.bold(16, 236, Under.lastBetMsg, 444, 16)
    end
    if cid and t and not t.ghost then
      V.btn(8, 278, 464, 54, L('Поставить $5 на матч (коэф. 2.4 · шанс ~36%)','Bet $5 on match (2.4x · ~36% win)'), function()
        local ok, b = Under.placeBet(cid, 5, 24)
        if not ok then V.err = b else V.err = nil; Under.settleBet(b) end
      end)
      V.btn(8, 340, 464, 54, L('Вечерняя подработка в конторе (+$7, 3 ч)','Work evening shift at bookmaker (+$7, 3h)'), function()
        if (V.hour or 8) <= 19 then
          App.tx(function() V.hour = (V.hour or 8) + 3; p.cash = p.cash + 7; p.energy = max(0, p.energy - 9); Under.lastBetMsg = L('Отработали вечер в конторе (+$7).','Worked evening shift (+$7).') end)
        else V.err = L('Вечер уже занят','Evening already spent') end
      end)
      if not Under.bookie then
        V.btn(8, 402, 464, 54, L('Открыть свою букмекерскую контору ($220)','Open own bookmaker office ($220)'), function()
          local ok, m = Under.openBookie(cid, cLaw and cLaw.betRule == 0, 60)
          if ok then V.filter = 1; V.screen = 'business' else V.err = m end
        end)
      else
        V.btn(8, 402, 464, 54, L('Управлять своей конторой («Моё дело») >','Manage your bookmaker office >'), function()
          V.filter = 1; V.screen = 'business'
        end)
      end
      V.btn(8, 464, 464, 50, L('Добровольно закрыть себе ставки на 28 дней','Voluntary 28-day self-exclusion'), function()
        App.tx(function() Under.selfBanUntil = (V.elapsed or 0) + 28 end)
      end)
    end
  elseif V.filter == 2 then
    local y = 206
    for i = 1, min(2, #Under.contracts) do
      local c = Under.contracts[i]
      if c.status == 'active' then
        V.card(8, y, 464, 92)
        V.bold(16, y + 6, '#' .. c.id .. ' · ' .. c.party .. ' · $' .. c.principal .. ' (+$' .. c.interestAcc .. ')', 300, 18)
        V.text(16, y + 36, c.role == 'lender' and L('Должен вам','Owes you') or L('Вы должны','You owe'), 300, 17)
        if c.role == 'lender' then
          V.btn(316, y + 8, 72, 36, L('Догов.','Talk'), function() Under.resolveOverdue(c, 'negotiate') end)
          V.btn(392, y + 8, 72, 36, L('Суд','Court'), function() Under.resolveOverdue(c, 'court') end)
          V.btn(316, y + 48, 72, 36, L('Прост.','Forgive'), function() Under.resolveOverdue(c, 'forgive') end)
          V.btn(392, y + 48, 72, 36, L('Нажать','Press'), function() Under.resolveOverdue(c, 'intimidate') end)
        else
          V.btn(320, y + 18, 144, 54, L('Внести $20','Pay $20'), function() Under.applyContractPayment(c, min(20, c.principal + c.interestAcc)) end)
        end
        y = y + 98
      end
    end
    if cid then
      V.btn(8, 420, 464, 58, L('Дать $60 пекарне под $3/нед (договор)','Lend $60 to bakery @ $3/wk'), function()
        local ok, m = Under.createPrivateLoan('lender', L('Пекарь','Baker'), cid, 60, 3, 23); V.err = not ok and m or nil
      end)
      V.btn(8, 486, 464, 58, L('Занять $50 у местных без вступления ($4/нед)','Borrow $50 independently ($4/wk)'), function()
        local ok, m = Under.createPrivateLoan('borrower', L('Городская касса','Local group'), cid, 50, 4, 200); V.err = not ok and m or nil
      end)
    end
  else
    V.info(1, L('Положение: ','Status: ') .. Under.rankTitle() .. (Under.orgTreasury > 0 and (' · ' .. L('Общая касса ','Org ') .. V.dollars(Under.orgTreasury)) or ''))
    local m = Under.mission
    if m and m.stage ~= 'done' then
      local tCity = W.Cities()[m.cid]
      local warnTxt = L('ВНИМАНИЕ: Возможна гибель людей, включая вашего героя! Риск полиции высок.',
                        'WARNING: Risk of death, including your hero! Arrest risk applies.')
      if V.debug and V.EduLaw then
        warnTxt = warnTxt .. ' [DEBUG Arrest=' .. V.EduLaw.arrestChance(tCity, 22) .. '%]'
      end
      V.wrap(warnTxt, 214, 444, 22)
      if m.stage == 'confirm_kill' then
        V.wrap(L('Подтвердите необратимое намерение убить ','Confirm irreversible lethal intent against ') .. m.targetNpc .. ':', 290, 444, 22)
        V.btn(8, 360, 464, 60, L('Отказаться от убийства (вернуться к выбору)','Cancel lethal intent (go back)'), function() Under.resolveMission('cancel_kill') end)
        V.btn(8, 430, 464, 60, L('ПОДТВЕРДИТЬ: Убить персонажа','CONFIRM: Kill character'), function() Under.resolveMission('confirm_kill') end)
      else
        V.btn(8, 290, 464, 54, L('Прекратить участие (отказаться)','Abort participation'), function() Under.resolveMission('abort') end)
        V.btn(8, 350, 464, 54, L('Попытаться договориться','Attempt negotiation'), function() Under.resolveMission('negotiate') end)
        V.btn(8, 410, 464, 54, L('Продолжить без намерения убивать','Proceed without lethal intent'), function() Under.resolveMission('nonlethal') end)
        V.btn(8, 470, 464, 54, L('Убить персонажа (потребует подтверждения)...','Kill character (requires confirmation)...'), function() Under.resolveMission('ask_kill') end)
      end
    elseif cid then
      if Under.rank == 0 then
        V.btn(8, 240, 464, 58, L('Остаться одиночкой: взять разовое поручение','Stay independent: take one-off job'), function() Under.startMission(cid) end)
        V.btn(8, 308, 464, 58, L('Принять приглашение в городскую группу','Accept invitation to join city group'), function() Under.joinOrganization(cid) end)
      else
        V.btn(8, 240, 464, 58, L('Взять опасное поручение группы','Take syndicate mission'), function() Under.startMission(cid) end)
        V.btn(8, 308, 464, 58, L('Выдвинуться на следующую ступень иерархии','Seek promotion in syndicate'), function()
          local ok, err = Under.promoteRank(); V.err = not ok and err or nil
        end)
      end
    end
  end
  V.bottom(V.go(cid and 'place' or 'deals'))
end

function Under.pack()
  local bs, cs, dn = {}, {}, {}
  for _, b in ipairs(Under.bets) do
    bs[#bs + 1] = table.concat({b.id, b.cid, b.stake, b.odds10, b.matchDay, b.status}, ':')
  end
  for _, c in ipairs(Under.contracts) do
    cs[#cs + 1] = table.concat({c.id, c.role, esc(c.party), c.cid, c.principal, c.interestAcc, c.wkFee, c.dueDay, c.partyCash, c.status}, ':')
  end
  for k in pairs(Under.deadNpcs) do dn[#dn + 1] = esc(k) end
  local m = Under.mission
  local ms = m and table.concat({m.id, m.cid, esc(m.targetNpc), m.reward, m.stage, esc(m.outcome or '')}, ':') or ''
  return table.concat({
    Under.nextCid, Under.rank, Under.orgCid, Under.endorsements, Under.orgTreasury, Under.betNet4w, Under.selfBanUntil
  }, ':') .. '|' .. table.concat(bs, ',') .. '|' .. table.concat(cs, ',') .. '|' .. table.concat(dn, ',') .. '|' .. ms
end

function Under.unpack(raw)
  Under.bets, Under.contracts, Under.deadNpcs, Under.mission = {}, {}, {}, nil
  Under.nextCid, Under.rank, Under.orgCid, Under.endorsements, Under.orgTreasury, Under.betNet4w, Under.selfBanUntil = 1, 0, 0, 0, 0, 0, 0
  if not raw or raw == '' then return end
  local hp, bp, cp, dp, mp = raw:match('^([^|]*)|([^|]*)|([^|]*)|([^|]*)|(.*)$')
  if hp then
    local a = {}
    for x in (hp .. ':'):gmatch('([^:]*):') do a[#a + 1] = tonumber(x) or 0 end
    Under.nextCid, Under.rank, Under.orgCid, Under.endorsements, Under.orgTreasury, Under.betNet4w, Under.selfBanUntil = a[1], a[2], a[3], a[4], a[5], a[6], a[7]
  end
  for tok in (bp or ''):gmatch('[^,]+') do
    local id, cid, st, od, md, sts = tok:match('^(%d+):(%d+):(%d+):(%d+):(%d+):([^:]+)$')
    if id then Under.bets[#Under.bets + 1] = { id = tonumber(id), cid = tonumber(cid), stake = tonumber(st), odds10 = tonumber(od), matchDay = tonumber(md), status = sts } end
  end
  for tok in (cp or ''):gmatch('[^,]+') do
    local p = {}; for x in (tok .. ':'):gmatch('([^:]*):') do p[#p + 1] = x end
    if #p >= 10 then
      Under.contracts[#Under.contracts + 1] = {
        id = tonumber(p[1]), role = p[2], party = unesc(p[3]), cid = tonumber(p[4]),
        principal = tonumber(p[5]), interestAcc = tonumber(p[6]), wkFee = tonumber(p[7]),
        dueDay = tonumber(p[8]), partyCash = tonumber(p[9]), status = p[10],
      }
    end
  end
  for tok in (dp or ''):gmatch('[^,]+') do Under.deadNpcs[unesc(tok)] = true end
  if mp and mp ~= '' then
    local p = {}; for x in (mp .. ':'):gmatch('([^:]*):') do p[#p + 1] = x end
    if #p >= 6 then
      Under.mission = { id = tonumber(p[1]), cid = tonumber(p[2]), targetNpc = unesc(p[3]), reward = tonumber(p[4]), stage = p[5], outcome = unesc(p[6]) }
    end
  end
end

V.Under = Under
App.reg('underworld', {
  placeBet = Under.placeBet,
  settleBet = Under.settleBet,
  createPrivateLoan = Under.createPrivateLoan,
  accrueContractWeek = Under.accrueContractWeek,
  applyContractPayment = Under.applyContractPayment,
  promoteRank = Under.promoteRank,
  runUnionVote = Under.runUnionVote,
  startMission = Under.startMission,
  resolveMission = Under.resolveMission,
  morning = function(p, led)
    if Under.mission and Under.mission.stage ~= 'done' and led then
      led.stopReason = L('Опасное поручение требует личного решения!', 'Dangerous mission requires your decision!')
    end
  end,
  week_end = function()
    for _, b in ipairs(Under.bets) do
      if b.status == 'open' and (V.elapsed or 0) >= b.matchDay then Under.settleBet(b) end
    end
    for _, c in ipairs(Under.contracts) do
      if c.status == 'active' then Under.accrueContractWeek(c) end
    end
  end,
  pack = Under.pack,
  unpack = Under.unpack,
  place_actions = function(t, acts)
    acts[#acts + 1] = { L('Клуб, ставки, займы и подполье', 'Club, betting, private loans & shadows'), function() V.filter = 1; V.err = nil; V.screen = 'underworld' end }
  end,
  deal_cards = function(cards)
    for _, c in ipairs(Under.contracts) do
      if c.status == 'active' then
        cards[#cards + 1] = { L('Договор #','Contract #') .. c.id .. ': $' .. (c.principal + c.interestAcc), function() V.filter = 2; V.screen = 'underworld' end }
        break
      end
    end
    if Under.mission and Under.mission.stage ~= 'done' then
      cards[#cards + 1] = { L('СРОЧНО: Опасное поручение','URGENT: Dangerous mission'), function() V.filter = 3; V.screen = 'underworld' end }
    end
  end,
  screens = { underworld = drawUnderScreen },
})
