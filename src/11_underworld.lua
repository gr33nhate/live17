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
  lastMissionDay = -99, lastEveningDay = -1,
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
    for k = #Under.bets, 1, -1 do if Under.bets[k].status ~= 'open' then table.remove(Under.bets, k) end end
    Under.betSeq = (Under.betSeq or 0) + 1
    local id = Under.betSeq
    local b = {
      id = id, cid = cid, stake = stake, odds10 = odds10 or 24, -- 24 => 2.4x
      matchDay = matchDay or ((V.elapsed or 0) + (6 - min(5, V.weekday()))),
      status = 'open',
    }
    Under.bets[#Under.bets + 1] = b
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
  local active = 0
  for _, c in ipairs(Under.contracts) do
    if c.status == 'active' then
      active = active + 1
      if role == 'borrower' and c.role == 'borrower' then return false, L('Сначала верните прежний частный долг.', 'Repay your current private debt first.') end
    end
  end
  if active >= 3 then return false, L('Не больше трёх договоров сразу.', 'No more than three contracts at once.') end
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
    c.late = 0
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
      if p.cash < 10 then V.err = L('Судебный сбор $10.', 'The court fee is $10.') end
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
        V.EduLaw.openCase(c.cid, L('Вымогательство','Extortion'), 45, 14, 3)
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

-- Jobs done for the group before each next step
Under.NEED = { 2, 5, 9 }
function Under.canPromote()
  local need = Under.NEED[Under.rank]
  if not need then return false, L('Выше ступени нет.', 'No higher rank.') end
  if Under.endorsements < need then return false, L('Нужно выполненных поручений: ', 'Missions needed: ') .. need .. L(', есть ', ', done ') .. Under.endorsements end
  return true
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
  Under.deadNpcs[npcName] = true; if V.Owner then V.Owner.bury(npcName) end
  for i = #Know.contacts, 1, -1 do
    if Know.contacts[i].name == npcName then table.remove(Know.contacts, i) end
  end
end

function Under.startMission(cid)
  if Under.mission and Under.mission.stage ~= 'done' then return false end
  Under.lastMissionDay = V.elapsed or 0
  local npc = Civic.mayor({ originId = cid * 19 + 3 })
  if Under.deadNpcs[npc] then npc = npc .. ' II' end
  return App.tx(function()
    Under.mission = {
      id = (V.txSeq or 0) + 1, cid = cid, targetNpc = npc,
      reward = 55 + Under.rank * 15, stage = 'conflict', outcome = '',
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
    -- a soldier keeps his head: fewer deaths, fewer traces
    local war = deterministicRoll and 0 or Hero.craftLevel(p, 24)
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
      if r <= 15 - fl(war / 8) then
        p.health = 0; p.alive = false; p.deathCause = 'violence'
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
      if r <= 18 - fl(war / 8) then
        p.health = 0; p.alive = false; p.deathCause = 'violence'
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
      if ar <= max(6, arrChance - fl(war / 5)) and V.EduLaw then
        V.EduLaw.openCase(m.cid, choice == 'confirm_kill' and L('Тяжкое преступление','Violent felony') or L('Налёт','Assault & raid'),
          120, choice == 'confirm_kill' and 60 or 21, 3)
        m.outcome = m.outcome .. '+arrested'
      end
    end
    return true, m.outcome
  end)
end

-- Weekly life of debts and of the organization
local function stepWeek(p, led)
  for _, b in ipairs(Under.bets) do
    if b.status == 'open' and (V.elapsed or 0) >= b.matchDay then Under.settleBet(b) end
  end
  Under.betNet4w = fl((Under.betNet4w or 0) * 0.75)
  for _, c in ipairs(Under.contracts) do
    if c.status == 'active' then
      Under.accrueContractWeek(c)
      if c.role == 'lender' then
        c.partyCash = (c.partyCash or 0) + 6 + V.rollHero(10) -- the debtor earns and pays part of it
        local pay = min(c.partyCash, 12, c.principal + c.interestAcc)
        if pay > 0 and V.rollHero(100) <= 75 then
          Under.applyContractPayment(c, pay)
          if led then led.earned = (led.earned or 0) + pay end
        end
      elseif (V.elapsed or 0) >= c.dueDay then
        local due = min(c.principal + c.interestAcc, max(10, fl((c.principal + c.interestAcc) * 0.25)))
        c.dueDay = (V.elapsed or 0) + 7
        if p.cash >= due then Under.applyContractPayment(c, due)
        else
          c.late = (c.late or 0) + 1
          p.stress = clamp((p.stress or 0) + 10, 0, 100)
          local msg
          if c.late >= 3 and V.rollHero(100) <= 60 then
            p.health = max(5, p.health - 18); c.interestAcc = c.interestAcc + 6
            msg = L('Кредиторы пришли сами: вас избили и добавили $6 к долгу.', 'The lenders came in person: you were beaten and $6 was added.')
          else
            msg = L('Частный долг просрочен: нужно $', 'Private debt is overdue: $') .. due .. L(', денег нет.', ' due, no money.')
          end
          V.log(L('Долг','Debt'), msg)
          if led then led.stopReason = msg end
        end
      end
    end
  end
  for k = #Under.contracts, 1, -1 do if Under.contracts[k].status ~= 'active' then table.remove(Under.contracts, k) end end

  if Under.rank >= 2 and p.alive then
    local inc = Under.rank == 2 and 12 or Under.rank == 3 and 30 or 70
    p.cash = p.cash + inc; Under.orgTreasury = Under.orgTreasury + inc
    if led then led.earned = (led.earned or 0) + inc end
    local wk = fl((V.elapsed or 0) / 7)
    if Under.rank == 4 and wk - (Under.lastVoteWeek or 0) >= (App.cfg.mafiaTermWeeks or 13) then
      Under.lastVoteWeek = wk
      local t = W.Cities()[Under.orgCid]
      local n = max(2, #Under.orgCitiesInCountry(t and t.country or 1))
      local pro = 0
      for _ = 1, n do if V.rollHero(100) <= 52 + min(20, Under.endorsements) then pro = pro + 1 end end
      local _, res = Under.runUnionVote(pro, n - pro)
      local msg = res == 'kept' and L('Союз подтвердил вас главой страны.', 'The union confirmed you as country boss.') or L('Союз выбрал другого главу. Касса ушла преемнику.', 'The union chose another boss. The treasury went to the successor.')
      V.log(L('Союз','Union'), msg)
      if led then led.stopReason = msg end
    end
  end
end

-- UI Screens: Underworld Hub (Betting, Private Loans, Organization/Missions)
local function drawUnderScreen()
  local p = V.person; local cid = W.S(V.hero); local t = W.city(V.hero)
  if cid and t and t.ghost then cid = nil end
  V.header(L('Клуб и подполье', 'Club and underworld'))
  V.tabs({L('Ставки','Betting'), L('Займы','Loans'), L('Группа','Syndicate')})

  if V.filter == 1 then
    local cLaw = V.EduLaw and V.EduLaw.countryLaw(W.C(V.hero))
    local banned = (V.elapsed or 0) < Under.selfBanUntil
    V.text(16, 210, L('Итог последних недель: ','Recent weeks: ') .. V.dollars(Under.betNet4w) .. (banned and (L(' · запрет ещё ',' · ban ') .. (Under.selfBanUntil - V.elapsed) .. L(' дн.',' d')) or ''), 448, 18)
    local y = 240
    if Under.lastBetMsg then y = V.wrap(Under.lastBetMsg, y, 444, 24, 2) + 8 end
    if cid then
      if not banned then
        for _, st in ipairs({5, 20}) do
          V.btn(st == 5 and 8 or 244, y, 228, 60, L('Ставка $','Bet $') .. st, function()
            if not V.Week.spend(30) then return end
            local ok, b = Under.placeBet(cid, st, 24)
            if not ok then V.err = b else Under.settleBet(b) end
          end)
        end
        V.text(16, y + 66, L('Победа платит 2,4 к одному, шанс примерно 36 из 100.', 'A win pays 2.4 to 1, the odds are about 36 in 100.'), 448, 16)
        y = y + 94
      end
      V.btn(8, y, 464, 58, L('Вечер за кассой конторы · $7, 3 ч, 9 сил','Evening at the counter · $7, 3 h, 9 energy'), function()
        if Under.lastEveningDay == V.elapsed then V.err = L('На сегодня смена в конторе отработана.', 'You already worked there today.'); return end
        if p.energy < 15 then V.err = L('Нужно хотя бы 15 бодрости.', 'You need at least 15 energy.'); return end
        if V.Week.spend(180) then
          Under.lastEveningDay = V.elapsed
          p.cash = p.cash + 7; p.energy = p.energy - 9
          Under.lastBetMsg = L('Вечер за кассой: +$7.', 'Evening at the counter: +$7.')
        end
      end)
      y = y + 66
      local bookie = Under.bookie
      if not bookie then
        V.btn(8, y, 464, 58, L('Открыть свою контору · $220','Open your own office · $220'), function()
          if not cLaw or cLaw.betRule ~= 0 then V.Ward.choose(6); return end
          V.confirm(L('Открыть букмекерскую контору?', 'Open a bookmaker office?'), cLaw and cLaw.betRule == 0 and L('В этой стране ставки разрешены: контора будет легальной.', 'Betting is legal in this country.') or L('В этой стране это незаконно: каждую неделю возможна облава.', 'This is illegal here: a raid is possible every week.'), function()
            local ok, m = Under.openBookie(cid, cLaw and cLaw.betRule == 0, 60)
            if ok then V.open('business', 1) else V.err = m end
          end, L('Открыть','Open'))
        end)
      else
        V.btn(8, y, 464, 58, L('Управлять своей конторой','Manage your office'), function() V.open('business', 1) end)
      end
      if not banned then
        V.btn(8, y + 66, 464, 54, L('Запретить себе ставки на 28 дней','Ban myself from betting for 28 days'), function()
          App.tx(function() Under.selfBanUntil = (V.elapsed or 0) + 28 end)
        end)
      end
    end
  elseif V.filter == 2 then
    local list = {}
    for _, c in ipairs(Under.contracts) do if c.status == 'active' then list[#list + 1] = c end end
    local y = 208
    if #list == 0 then y = V.wrap(L('Действующих расписок нет. Частный заём не требует справок, но и прощать долг никто не станет.', 'No active contracts. Private loans ask for no papers, and nobody forgives them.'), y + 4, 444, 24) + 8 end
    for _, c in ipairs(list) do
      V.card(8, y, 464, 102)
      V.bold(16, y + 6, c.party .. ' · ' .. (c.role == 'lender' and L('должен вам $','owes you $') or L('вы должны $','you owe $')) .. (c.principal + c.interestAcc), 444, 19)
      V.text(16, y + 30, L('за неделю +$','per week +$') .. c.wkFee .. (c.role == 'borrower' and (L(' · срок через ',' · due in ') .. max(0, c.dueDay - (V.elapsed or 0)) .. L(' дн.',' d')) or ''), 444, 16)
      if c.role == 'lender' then
        V.btn(14, y + 52, 110, 44, L('Догов.','Talk'), function() Under.resolveOverdue(c, 'negotiate') end)
        V.btn(128, y + 52, 110, 44, L('Суд $10','Court $10'), function() Under.resolveOverdue(c, 'court') end)
        V.btn(242, y + 52, 110, 44, L('Простить','Forgive'), function() Under.resolveOverdue(c, 'forgive') end)
        V.btn(356, y + 52, 110, 44, L('Угрозы','Threaten'), function() Under.resolveOverdue(c, 'intimidate') end)
      else
        local full = c.principal + c.interestAcc
        V.btn(14, y + 52, 224, 44, L('Внести $','Pay $') .. min(20, full), function() local ok, m = Under.applyContractPayment(c, min(20, full)); V.err = not ok and m or nil end)
        V.btn(242, y + 52, 224, 44, L('Закрыть: $','Pay off: $') .. full, function() local ok, m = Under.applyContractPayment(c, full); V.err = not ok and m or nil end)
      end
      y = y + 110
    end
    if cid and #list < 3 then
      V.btn(8, y, 464, 58, L('Дать пекарю $60 под $3 в неделю','Lend the baker $60 for $3 a week'), function()
        local ok, m = Under.createPrivateLoan('lender', L('Пекарь','Baker'), cid, 60, 3, 23); V.err = not ok and m or nil
      end)
      V.btn(8, y + 66, 464, 58, L('Занять $50 под $4 в неделю','Borrow $50 for $4 a week'), function()
        V.confirm(L('Взять частный заём?', 'Take a private loan?'), L('Вы получите $50. Каждую неделю долг растёт на $4 и списывается четверть. Три просрочки подряд — за деньгами придут лично.', 'You get $50. The debt grows $4 a week and a quarter is collected weekly. After three misses they come in person.'), function()
          local ok, m = Under.createPrivateLoan('borrower', L('Частная касса','Private lender'), cid, 50, 4, 200); V.err = not ok and m or nil
        end, L('Взять','Take it'))
      end)
    end
  else
    V.bold(16, 210, Under.rankTitle(), 448, 21)
    if Under.rank > 0 then V.text(16, 238, L('Поручений выполнено: ','Missions done: ') .. Under.endorsements .. L(' · общая касса ',' · treasury ') .. V.dollars(Under.orgTreasury), 448, 17) end
    local m = Under.mission
    if m and m.stage ~= 'done' then
      local y = V.wrap(L('Поручение: ', 'Mission: ') .. m.targetNpc .. L('. Плата $', '. Pay $') .. m.reward .. L('. Здесь можно погибнуть самому и попасть под суд.', '. You may die here yourself or end up in court.'), 270, 444, 24)
      if m.stage == 'confirm_kill' then
        y = V.wrap(L('Это необратимо: человек исчезнет из города навсегда.', 'This cannot be undone: the person is gone for good.'), y + 8, 444, 24)
        V.btn(8, y + 16, 464, 64, L('Отказаться от убийства','Step back'), function() Under.resolveMission('cancel_kill') end)
        V.btn(8, y + 90, 464, 64, L('Подтвердить убийство','Confirm the killing'), function() Under.resolveMission('confirm_kill') end)
      else
        local o = { { L('Отказаться','Refuse'), 'abort' }, { L('Договориться','Negotiate'), 'negotiate' }, { L('Сделать без крови','Do it without blood'), 'nonlethal' }, { L('Убить...','Kill...'), 'ask_kill' } }
        for i, q in ipairs(o) do
          V.btn(8, y + 16 + (i - 1) * 68, 464, 60, q[1], function()
            Under.resolveMission(q[2])
            local mm = Under.mission
            if mm and q[2] ~= 'ask_kill' and p.alive then
              V.err = ({ aborted = L('Вы отказались.', 'You refused.'), negotiated = L('Договорились, половина платы ваша.', 'Settled: half the pay is yours.'), talks_failed = L('Разговор не вышел. Решайте снова.', 'Talks failed. Decide again.'), completed_nonlethal = L('Сделано. Плата получена.', 'Done. You were paid.') })[(mm.outcome or ''):gsub('%+arrested', '')] or V.err
              if (mm.outcome or ''):find('arrested', 1, true) then V.err = L('Вас задержали: назначен суд.', 'You were detained: a trial is set.') end
            end
          end)
        end
      end
    elseif cid then
      local left = 7 - ((V.elapsed or 0) - Under.lastMissionDay)
      V.btn(8, 276, 464, 62, left > 0 and (L('Поручений нет, зайти через ','No missions, come back in ') .. left .. L(' дн.',' d')) or L('Взять опасное поручение · 4 ч, 20 сил','Take a dangerous mission · 4 h, 20 energy'), function()
        if left > 0 then return end
        if p.energy < 25 then V.err = L('Нужно хотя бы 25 бодрости.', 'You need at least 25 energy.'); return end
        if V.Week.spend(240) then p.energy = p.energy - 20; Under.startMission(cid) end
      end)
      if Under.rank == 0 then
        V.btn(8, 346, 464, 62, L('Вступить в городскую группу','Join the city group'), function()
          V.confirm(L('Вступить в группу?', 'Join the group?'), L('Вам начнут давать поручения, а с роста ступени — долю. Полиция и соседи это заметят: доверие знакомых снизится.', 'You will get missions and later a share. Police and neighbours will notice: friends trust you less.'), function()
            Under.joinOrganization(cid)
            for _, c in ipairs(Know.contacts) do if c.cid == cid then c.trust = max(0, (c.trust or 0) - 8) end end
          end, L('Вступить','Join'))
        end)
      else
        local ok, why = Under.canPromote()
        V.btn(8, 346, 464, 62, L('Просить следующую ступень','Ask for the next rank'), function()
          if not ok then V.err = why; return end
          local done, err = Under.promoteRank(); V.err = not done and err or nil
        end)
        if not ok then V.text(16, 416, why, 448, 17) end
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
  Under.bookie, Under.lastVoteWeek, Under.lastMissionDay, Under.lastEveningDay, Under.lastBetMsg, Under.betSeq = nil, 0, -99, -1, nil, 0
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
  week_end = stepWeek,
  extra = function()
    local late = {}
    for _, c in ipairs(Under.contracts) do if (c.late or 0) ~= 0 then late[c.id] = c.late end end -- no lateness and zero lateness save alike
    return { b = Under.bookie, v = Under.lastVoteWeek, m = Under.lastMissionDay, e = Under.lastEveningDay, s = Under.betSeq, late = late }
  end,
  setExtra = function(x)
    Under.bookie, Under.lastVoteWeek, Under.lastMissionDay = x.b, x.v or 0, x.m or -99
    Under.lastEveningDay, Under.betSeq = x.e or -1, x.s or 0
    for _, c in ipairs(Under.contracts) do c.late = x.late and x.late[c.id] or 0 end
  end,
  pack = Under.pack,
  unpack = Under.unpack,
  deal_cards = function(cards)
    for _, c in ipairs(Under.contracts) do
      if c.status == 'active' then
        cards[#cards + 1] = { L('Договор #','Contract #') .. c.id .. ': $' .. (c.principal + c.interestAcc), function() V.open('underworld', 2) end }
        break
      end
    end
    if Under.mission and Under.mission.stage ~= 'done' then
      cards[#cards + 1] = { L('СРОЧНО: Опасное поручение','URGENT: Dangerous mission'), function() V.open('underworld', 3) end }
    end
  end,
  screens = { underworld = drawUnderScreen },
})
