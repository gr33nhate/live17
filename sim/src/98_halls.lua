-- Repair and pulling down, one way for every building, a home or not, the hero's or the town's. Who pays is the
-- only difference: the hero for his own, the treasury for the town's when the hero is its mayor (the church too: the
-- whole town goes there). The condition to mend up to is set on a scale, as skills are shown; a contractor is picked;
-- the money goes by the week and the condition rises a step at a time. A step costs Town.fix, the same as ever.
-- Without money for upkeep in the budget the town's buildings wear faster (30_town Town.year, 86_civic C.keep).
-- The picture of every building is the house's (75_house), with rooms of its kind.
-- t.rp = { [plot] = { target, weeks on the current step, contractor, 1 when the hero pays } }
local S = Sim
local L, T, Town, U, K = S.L, S.T, S.Town, S.U, S.K
local clamp, max = S.clamp, math.max
local Hall = {}
S.Hall = Hall

-- name, what they are like, per cent of the price, weeks a step, whether they may skimp the last step
local FIRMS = S.data({
  { {'Артель','Craftsmen'}, {'Дёшево и неспешно. Бывает, халтурят: тогда последняя ступень пропадает.','Cheap and unhurried. Now and then they skimp: then the last step is lost.'}, 70, 3, true },
  { {'Подрядчик','Contractor'}, {'Обычная цена и обычные сроки.','The usual price and the usual time.'}, 100, 2 },
  { {'Столичная фирма','Firm from the capital'}, {'Дорого, зато быстро и на совесть.','Dear, but quick and done properly.'}, 160, 1 },
})

local function mayorHere(t)
  local of = S.st.civ and S.st.civ.of
  return of and of.c == t.id and S.st.hero.town == t.id and of
end
-- who pays for this building: 'hero', 'gov', or nil when the hero has no say in it
local function payer(t, k, p)
  local own = Town.ownerOf(p)
  if own == 2 then return 'hero' end
  if mayorHere(t) and (own == 1 or k.id == 'church') then return 'gov' end
end
Hall.payer = payer
local function purse(t, who) return who == 'hero' and S.st.hero.cash or t.gov end
local function acc(t, who) return who == 'hero' and 'hero' or { t.id, 'gov' } end
local function razeCost(k) return max(500, K.cost(k) // 10) end

S.on('week', function()
  local st = S.st
  if not st or not st.towns then return end
  for _, t in ipairs(st.towns) do
    if t.rp then
      for i, r in pairs(t.rp) do
        local k, p = Town.at(t, i)
        local cond = p and Town.condOf(p) or 0
        local f = FIRMS:get(r[3] or 2)
        local who = r[4] == 1 and 'hero' or 'gov'
        if not k or cond == 0 or cond >= r[1] or Town.stageOf(p) == 1 or who == 'hero' and Town.ownerOf(p) ~= 2 then t.rp[i] = nil
        else
          local pay = Town.fix(t, i) * f[3] // 100 // f[4]
          if purse(t, who) >= pay then
            S.pay(acc(t, who), { t.id, 'folk' }, pay, 'repair')
            r[2] = r[2] + 1
            if r[2] >= f[4] then
              r[2] = 0
              local now = cond + 1
              if now >= r[1] then
                t.rp[i] = nil
                -- cheap hands sometimes leave the last step undone
                if f[5] and S.rnd(10) <= 3 then now = cond; S.news({ 'Артель схалтурила: {1} так и осталось в состоянии {2}/10.', 'The craftsmen skimped: {1} stayed at {2}/10.' }, t.id, k.name, now)
                else S.news({ 'Ремонт закончен: {1}, состояние {2}/10.', 'The repair is done: {1}, condition {2}/10.' }, t.id, k.name, now) end
              end
              local q = Town.setCond(t.plots[i], now)
              -- a boarded-up building opens again once it is fit to use
              if Town.stageOf(q) == 2 and now >= 3 then q = q & ~(3 << 6) & ~(255 << 8) end
              t.plots[i] = q
              Town.touch(t)
            end
          end
        end
      end
      if not next(t.rp) then t.rp = nil end
    end
  end
end)

local function raze(t, i, k)
  local of = mayorHere(t)
  local cost = razeCost(k)
  if t.gov < cost then S.note(L('В казне не хватает денег на снос.', 'The treasury lacks the money to pull it down.')); return end
  if Town.condOf(t.plots[i]) > 0 then Town.close(t, i, 'razed') end
  S.pay({ t.id, 'gov' }, 'world', cost, 'build')
  t.plots[i] = 0
  if t.rp then t.rp[i] = nil end
  Town.touch(t)
  -- people miss a school, a hospital or a church; a ruin or an idle hall nobody misses
  local dear = k.cat == 'care' or k.id == 'church' or k.id == 'park'
  if of then of.appr = clamp(of.appr - (dear and 6 or 1), 0, 100) end
  S.news({ '{1}: по решению мэра снесли здание — {2}.', '{1}: by the mayor\'s decision a building was pulled down — {2}.' }, t.id, Town.pair(t), k.name)
  S.note(S.F(L('Здание снесено. Участок свободен. Одобрение {1}%.', 'The building is down. The plot is free. Approval {1}%.'), of and of.appr or 0))
  while U.stack[#U.stack] and (U.stack[#U.stack][1] == 'house' or U.stack[#U.stack][1] == 'repair') do U.back() end
end

-- under the picture of a building that is not a home (75_house page): its upkeep and the way to repair
function Hall.panel(t, i, k, p, y)
  local keep, line
  if k.pub and S.Civic and S.Civic.keep then keep, line = S.Civic.keep(t, k) end
  local s
  if keep then
    s = S.F(L('Содержание — статья «{1}», {2}% от обычного.', 'Upkeep: the line "{1}", {2}% of the usual.'), line, keep) .. ' '
      .. (keep < 100 and L('Денег мало: ветшает быстрее.', 'Money is short: it wears faster.') or keep > 100 and L('Ветшает медленнее.', 'It wears more slowly.') or '')
  elseif Town.ownerOf(p) == 2 then s = L('Ваше здание: чините за свой счёт.', 'Your building: you pay for repairs.')
  elseif payer(t, k, p) then s = L('Здание не городское, но чинить его можно из казны: сносить нельзя.', 'Not the town\'s building, but the treasury may mend it: it cannot be pulled down.')
  elseif k.pub then s = L('Здание города: чинят, когда в казне есть деньги.', 'The town\'s building: mended when the treasury has money.')
  else s = L('Частное здание: чинит хозяин.', 'A private building: its owner mends it.') end
  -- what it is worth here: cells and rooms, less the wear, with the land (75_house Town.price)
  s = S.F(L('Стоит {1} с землёй. ', 'Worth {1} with the land. '), S.money(Town.price(t, i))) .. s
  for q, ln in ipairs(U.wrap(s, 16, 448)) do if q <= 2 then U.text(16, y + (q - 1) * 20, ln, 16) end end
  local r = t.rp and t.rp[i]
  if r then U.text(16, y + 42, S.F(L('Идёт ремонт до {1}/10.', 'Repair under way to {1}/10.'), r[1]), 16) end
  if payer(t, k, p) then
    local both = mayorHere(t) and Town.ownerOf(p) == 1
    U.btn(8, y + 64, both and 228 or 464, 54, L('Ремонт', 'Repair'), function() U.go('repair', { t = t.id, i = i }) end, true)
    if both then U.btn(244, y + 64, 228, 54, L('Снести', 'Pull down'), function() U.go('hall_raze', { t = t.id, i = i }) end) end
  end
end

-- ---------------------------------------------------------------- the repair: a scale, a contractor, a button
local pick = {}
local function gone() return { { 'h', L('Здания больше нет', 'The building is gone') } } end
U.screens.repair = function(a)
  local st = S.st
  if not (a and a.t and st.towns[a.t]) then return gone() end
  local t, i = st.towns[a.t], a.i
  local k, p = Town.at(t, i)
  if not k or Town.condOf(p) == 0 then return gone() end
  local cond, who = Town.condOf(p), payer(t, k, p)
  local key = t.id * 1000 + i
  if pick.key ~= key then pick = { key = key, v = 10, f = 2 } end
  pick.v = clamp(pick.v, cond, 10)
  local b = { { 'h', S.F(L('Ремонт: {1}', 'Repair: {1}'), T(k.name)) } }
  b[#b + 1] = { 'bar', L('Сейчас', 'Now'), cond * 10, cond }
  b[#b + 1] = { 'bar', L('Чинить до', 'Mend up to'), pick.v * 10, pick.v, function(v) pick.v = clamp((v + 5) // 10, cond, 10) end }
  b[#b + 1] = { 's', L('Нажмите на шкалу, чтобы выбрать, до какого состояния чинить.', 'Tap the scale to choose the condition to mend up to.') }
  local row = { 'g' }
  for n = 1, 3 do row[#row + 1] = { T(FIRMS:get(n)[1]), function() pick.f = n end, pick.f == n } end
  b[#b + 1] = row
  local f = FIRMS:get(pick.f)
  b[#b + 1] = { 's', T(f[2]) }
  local r = t.rp and t.rp[i]
  if r then b[#b + 1] = { 'note', S.F(L('Идёт ремонт до {1}/10: {2}.', 'Repair under way to {1}/10: {2}.'), r[1], T(FIRMS:get(r[3] or 2)[1])) } end
  if not who then b[#b + 1] = { 't', L('Чинить это здание может только хозяин.', 'Only the owner may mend this building.') }; return b end
  local steps = pick.v - cond
  local sum = Town.fix(t, i) * f[3] // 100 // f[4] * f[4] * steps
  b[#b + 1] = { 'r', L('Цена', 'Price'), S.money(sum) .. (who == 'hero' and L(' ваших денег', ' of your money') or L(' из казны', ' from the treasury')) }
  b[#b + 1] = { 'r', L('Срок', 'Time'), S.F(L('{1} нед., платёж понедельно', '{1} weeks, paid by the week'), steps * f[4]) }
  local off = steps <= 0 and L('Выберите на шкале состояние выше нынешнего.', 'Choose a condition above the present one on the scale.')
    or purse(t, who) < sum and (who == 'hero' and L('Не хватает ваших денег.', 'You are short of money.') or L('В казне не хватает денег.', 'The treasury is short of money.')) or nil
  b[#b + 1] = { 'b', S.F(L('Начать ремонт до {1}/10', 'Begin the repair up to {1}/10'), pick.v), function()
    t.rp = t.rp or {}
    t.rp[i] = { pick.v, 0, pick.f, who == 'hero' and 1 or nil }
    S.note(S.F(L('Ремонт заказан: {1}, до {2}/10, около {3} нед.', 'Repair ordered: {1}, up to {2}/10, about {3} weeks.'), T(f[1]), pick.v, steps * f[4]))
  end, nil, off }
  if r then b[#b + 1] = { 'b', L('Остановить ремонт', 'Stop the repair'), function() t.rp[i] = nil; if not next(t.rp) then t.rp = nil end end } end
  return b
end
U.screens.hall_raze = function(a)
  if not (a and a.t and S.st.towns[a.t]) then return gone() end
  local t = S.st.towns[a.t]
  local k = Town.at(t, a.i)
  if not k then return gone() end
  local dear = k.cat == 'care' or k.id == 'church' or k.id == 'park'
  return { { 'h', S.F(L('Снести: {1}?', 'Pull down: {1}?'), T(k.name)) },
    { 't', L('Здание разберут, участок станет пустым: на нём можно будет построить другое. Кто здесь работал, останется без места.', 'The building will be taken down and the plot left empty: something else can be built there. Those who worked here lose their place.')
      .. (dear and L(' Люди будут недовольны: это здание им нужно.', ' People will be unhappy: they need this building.') or '') },
    { 'b', S.F(L('Да, снести · {1}', 'Yes, pull it down · {1}'), S.money(razeCost(k))), function() U.back(); raze(t, a.i, k) end },
    { 'b', L('Нет', 'No'), function() U.back() end } }
end
U.spotMore[#U.spotMore + 1] = function(b, t, i)
  local k, p = Town.at(t, i)
  if not k then return end
  if Town.condOf(p) == 0 then
    -- a ruin of the town's can be cleared by the mayor
    if mayorHere(t) and Town.ownerOf(p) ~= 2 then
      b[#b + 1] = { 'b', S.F(L('Расчистить развалины · {1}', 'Clear the ruin · {1}'), S.money(razeCost(k))), function() U.go('hall_raze', { t = t.id, i = i }) end }
    end
    return
  end
  if k.cap == 0 and Town.stageOf(p) ~= 1 and S.House and S.House.drawn(k) then
    b[#b + 1] = { 'b', L('Здание изнутри', 'The building inside'), function() U.go('house', { t = t.id, i = i }) end }
  end
end
