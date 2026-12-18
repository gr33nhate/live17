-- Builders, repair and pulling down: one way for every building, a home or not, the hero's or the town's. Who pays
-- is the only difference: the hero for his own, the treasury for the town's when the hero is its mayor (the church
-- too: the whole town goes there). The work is done by a crew of the town: a man who owns it, its kind (craftsmen,
-- a contractor, a firm from the capital), and what the town says of its past work. One can talk to the owner and
-- haggle. Crews are late and skimp by their own honesty, which nobody shows: it is heard in talk and seen in deeds.
-- Repair: the condition to mend up to is set on a scale; the money goes by the week, a step at a time.
-- Building (99_build) takes its crew from the same list.
-- t.rp = { [plot] = { target, weeks on the current step, crew, 1 when the hero pays, cut, 1 when late once } }
-- st.crews[town] = { { n, s (name), k (kind), h (honesty 0..9), d (works done), l (late), x (skimped), cut, tried, met } }
local S = Sim
local L, T, Town, U, K, Hero = S.L, S.T, S.Town, S.U, S.K, S.Hero
local clamp, max = S.clamp, math.max
local Hall = {}
S.Hall = Hall

-- the kind of a crew: name, what it is like, per cent of the price, weeks a repair step, per cent of the building
-- time, how often late, how often they skimp (both before honesty)
local KIND = S.data({
  { {'артель','craftsmen'}, {'Дёшево и неспешно.','Cheap and unhurried.'}, 70, 3, 150, 30, 30 },
  { {'подрядчик','contractor'}, {'Обычная цена и обычные сроки.','The usual price and the usual time.'}, 100, 2, 100, 14, 8 },
  { {'столичная контора','firm from the capital'}, {'Дорого, зато быстро.','Dear, but quick.'}, 160, 1, 60, 5, 0 },
})
Hall.KIND = KIND
local SAYS = S.data({
  {'Смотрит прямо, сроки называет с запасом, лишнего аванса не просит.','Looks you in the eye, names the time with room to spare, asks no extra advance.'},
  {'Обещает быстро и торгуется за каждую доску. Слово, похоже, держит.','Promises it quick and haggles over every plank. Seems to keep his word.'},
  {'Говорит много, клянётся здоровьем матери и в глаза не смотрит.','Talks a lot, swears on his mother\'s health and will not meet your eye.'},
})
local function crews(t)
  local st = S.st
  st.crews = st.crews or {}
  local list = st.crews[t.id]
  if not list then
    list = {}
    for q = 1, 4 do
      local r = S.hash(st.seed, t.id, q, 401)
      local k = q <= 2 and 1 or q - 1
      local d = 2 + r % 9
      local hon = r // 7 % 10
      list[q] = { n = r // 11 % 12 + 1, s = r // 13 % 12 + 1, k = k, h = hon, d = d,
        l = d * (KIND:get(k)[6] + (9 - hon) * 3) // 100, x = d * KIND:get(k)[7] * (10 - hon) // 1000 }
    end
    st.crews[t.id] = list
  end
  return list
end
Hall.crews = crews
function Hall.crewName(c) return S.People.name(c) .. ' · ' .. T(KIND:get(c.k)[1]) end
-- what the town says of a crew: its past works, and a word on them
function Hall.fame(c)
  local bad = (c.l + 2 * c.x) * 10 // max(1, c.d)
  return S.F(L('Сдали работ: {1}, с опозданием {2}, с халтурой {3}. ', 'Works done: {1}, late {2}, skimped {3}. '), c.d, c.l, c.x)
    .. (c.d < 3 and L('Их мало знают.', 'Few know them.') or bad <= 2 and L('Говорят, надёжные.', 'Said to be reliable.') or bad <= 6 and L('Бывает, тянут.', 'They drag on at times.') or L('Слава плохая.', 'A bad name.'))
end
-- the price of a job by this crew: its kind, less what the hero haggled off
function Hall.price(c, base, hero) return base * KIND:get(c.k)[3] // 100 * (100 - (hero and c.cut or 0)) // 100 end
-- a job is done: the town remembers how
function Hall.done(c, late, skimp)
  c.d = c.d + 1
  if late then c.l = c.l + 1 end
  if skimp then c.x = c.x + 1 end
  c.cut = nil
end
function Hall.late(c) return S.rnd(100) <= KIND:get(c.k)[6] + (9 - c.h) * 3 end
function Hall.skimp(c) return S.rnd(1000) <= KIND:get(c.k)[7] * (10 - c.h) end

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
Hall.mayorHere = mayorHere
local function purse(t, who) return who == 'hero' and S.st.hero.cash or t.gov end
Hall.purse = purse
local function acc(t, who) return who == 'hero' and 'hero' or { t.id, 'gov' } end
Hall.acc = acc
local function razeCost(t, k) return max(500, Town.cost(t, k) // 10) end
Hall.razeCost = razeCost
-- the owner may pull down his own (a business is closed first); the mayor the town's (not a church: the parish's)
function Hall.canRaze(t, k, p, i)
  if Town.ownerOf(p) == 2 then return not (S.Biz and S.Biz.of(t, i)) end
  return mayorHere(t) and Town.ownerOf(p) == 1
end

S.on('week', function()
  local st = S.st
  if not st or not st.towns then return end
  for _, t in ipairs(st.towns) do
    if t.rp then
      for i, r in pairs(t.rp) do
        local k, p = Town.at(t, i)
        local cond = p and Town.condOf(p) or 0
        local c = crews(t)[r[3]] or crews(t)[2]
        local f = KIND:get(c.k)
        local who = r[4] == 1 and 'hero' or 'gov'
        if not k or cond == 0 or cond >= r[1] or Town.stageOf(p) == 1 or who == 'hero' and Town.ownerOf(p) ~= 2 then t.rp[i] = nil
        else
          local pay = Town.fix(t, i) * f[3] // 100 * (100 - (r[5] or 0)) // 100 // f[4]
          if purse(t, who) >= pay then
            S.pay(acc(t, who), { t.id, 'folk' }, pay, 'repair')
            r[2] = r[2] + 1
            -- a crew that drags on loses a week once in a job: it is paid for all the same
            if r[2] == 1 and not r[6] and Hall.late(c) then r[2] = 0; r[6] = 1 end
            if r[2] >= f[4] then
              r[2] = 0
              local now = cond + 1
              if now >= r[1] then
                t.rp[i] = nil
                local skimp = Hall.skimp(c)
                local nm = S.People.name(c)
                if skimp then now = cond; S.news({ '{1} схалтурили: {2} так и осталось в состоянии {3}/10.', '{1} skimped: {2} stayed at {3}/10.' }, t.id, { nm, nm }, k.name, now)
                else S.news({ 'Ремонт закончен: {1}, состояние {2}/10.', 'The repair is done: {1}, condition {2}/10.' }, t.id, k.name, now) end
                Hall.done(c, r[6], skimp)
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

-- pulling down is a job for a crew like any other: the price and the weeks are the crew's, the building is shut
-- at once and the plot is clear when they are done. t.rz[i] = { weeks left, crew, late flag }
local function razeWeeks(k, c) return max(1, K.weeks(k) // 3) * KIND:get(c.k)[5] // 100 + 1 end
local function raze(t, i, k, n)
  local p = t.plots[i]
  local who = Town.condOf(p) == 0 and Town.ownerOf(p) ~= 2 and mayorHere(t) and 'gov' or payer(t, k, p)
  if not who then return end
  local c = crews(t)[n] or crews(t)[3]
  local cost = Hall.price(c, razeCost(t, k), who == 'hero')
  if purse(t, who) < cost then S.note(who == 'hero' and L('Не хватает денег на снос.', 'You lack the money to pull it down.') or L('В казне не хватает денег на снос.', 'The treasury lacks the money.')); return end
  if Town.condOf(p) > 0 and Town.stageOf(p) ~= 2 then Town.close(t, i, 'razed') end
  S.pay(acc(t, who), { t.id, 'folk' }, cost, 'build')
  if t.rp then t.rp[i] = nil end
  local h = S.st.hero
  if h.home and h.home.town == t.id and h.home.plot == i then h.home = nil end
  local late = Hall.late(c)
  t.rz = t.rz or {}
  t.rz[i] = { razeWeeks(k, c) + (late and 1 + S.rnd(2) or 0), n, late, Town.ownerOf(p) == 2 or nil }
  local of = mayorHere(t)
  local dear = k.cat == 'care' or k.id == 'church' or k.id == 'park'
  if of and Town.ownerOf(p) ~= 2 then
    of.appr = clamp(of.appr - (dear and 6 or 1), 0, 100)
    S.news({ '{1}: по решению мэра сносят здание — {2}.', '{1}: by the mayor\'s decision a building is being pulled down — {2}.' }, t.id, Town.pair(t), k.name)
  end
  S.note(S.F(L('Бригада взялась за снос ({1}): около {2} нед. Здание закрыто.', 'The crew has taken the job ({1}): about {2} weeks. The building is shut.'), S.People.name(c), razeWeeks(k, c)))
  while U.stack[#U.stack] and (U.stack[#U.stack][1] == 'house' or U.stack[#U.stack][1] == 'repair') do U.back() end
end
function Hall.razing(t, i) return t.rz and t.rz[i] end
S.on('week', function()
  local st = S.st
  if not st or not st.towns then return end
  for _, t in ipairs(st.towns) do
    if t.rz then
      for i, r in pairs(t.rz) do
        r[1] = r[1] - 1
        if r[1] <= 0 then
          t.rz[i] = nil
          local k = Town.at(t, i)
          -- the hero's land stays his: an empty plot with only the owner's mark (the town builds on plots that are 0)
          t.plots[i] = r[4] and 2 << 16 or 0
          Town.touch(t)
          Hall.done(crews(t)[r[2]] or crews(t)[3], r[3])
          if k then S.news({ 'Снос закончен: {1}. Участок свободен.', 'The pulling down is done: {1}. The plot is clear.' }, t.id, k.name) end
        end
      end
      if not next(t.rz) then t.rz = nil end
    end
  end
end)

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
  local w = S.House.wallOf(t, i)
  local rz = Hall.razing(t, i)
  if rz then for q, ln in ipairs(U.wrap(S.F(L('Здание сносят: осталось около {1} нед.', 'Being pulled down: about {1} weeks left.'), rz[1]), 16, 448)) do U.text(16, y + (q - 1) * 20, ln, 16) end; return end
  s = S.F(L('Стоит {1} с землёй. ', 'Worth {1} with the land. '), S.money(Town.price(t, i))) .. (w and S.F(L('Стены: {1}. ', 'Walls: {1}. '), S.lower(T(S.House.walls():get(w)[1]))) or '') .. s
  for q, ln in ipairs(U.wrap(s, 16, 448)) do if q <= 2 then U.text(16, y + (q - 1) * 20, ln, 16) end end
  local r = t.rp and t.rp[i]
  if r then U.text(16, y + 42, S.F(L('Идёт ремонт до {1}/10.', 'Repair under way to {1}/10.'), r[1]), 16) end
  -- the owner's orders, and the mayor's on the town's buildings: on the building's own page, nowhere else
  if payer(t, k, p) then
    local both = Hall.canRaze(t, k, p, i)
    U.btn(8, y + 64, both and 228 or 464, 54, L('Ремонт', 'Repair'), function() U.go('repair', { t = t.id, i = i }) end, true)
    if both then U.btn(244, y + 64, 228, 54, L('Снести', 'Pull down'), function() U.go('hall_raze', { t = t.id, i = i }) end) end
  end
end

-- ---------------------------------------------------------------- the crews of a town: a list to pick from
-- rows of crews for a job worth `base`: the one picked is marked; the owner is talked to on his own page
function Hall.crewRows(b, t, base, sel, onPick, who)
  for n, c in ipairs(crews(t)) do
    b[#b + 1] = { 'b', (sel == n and '[x]  ' or '[  ]  ') .. Hall.crewName(c), function() onPick(n) end, S.money(Hall.price(c, base, who == 'hero')) }
    b[#b + 1] = { 's', T(KIND:get(c.k)[2]) .. ' ' .. Hall.fame(c) .. (who == 'hero' and c.cut and S.F(L(' Уступил вам {1}%.', ' Let you have {1}% off.'), c.cut) or '') }
  end
  local c = crews(t)[sel]
  if c then b[#b + 1] = { 'b', S.F(L('Поговорить: {1}', 'Talk to {1}'), S.People.name(c)), function() U.go('crew', { t = t.id, n = sel }) end } end
end
-- the owner of a crew: what he is like, and a try to haggle the price down
U.screens.crew = function(a)
  local t = a and S.st.towns[a.t]
  if not t then return { { 'h', L('Бригада', 'The crew') } } end
  local list = crews(t)
  a.n = clamp(a.n or 1, 1, #list)
  local st, h = S.st, S.st.hero
  local c, wk = list[a.n], S.st.day // 7
  local b = { { 'h', S.People.name(c) }, { 's', S.cap(T(KIND:get(c.k)[1])) .. ' · ' .. Town.name(t) } }
  b[#b + 1] = { 't', Hall.fame(c) }
  b[#b + 1] = { 't', c.met == wk and T(SAYS:get(c.h >= 7 and 1 or c.h >= 4 and 2 or 3)) or L('Каков он, станет ясно в разговоре.', 'What he is like you will learn by talking to him.') }
  if c.cut then b[#b + 1] = { 's', S.F(L('Вам он уступает {1}%.', 'He lets you have {1}% off.'), c.cut) } end
  local late = st.min + 30 > S.DAY and L('Сегодня уже поздно.', 'It is too late today.')
  b[#b + 1] = { 'b', L('Поговорить', 'Talk'), function() st.min = st.min + 30; c.met = wk end, L('30 мин', '30 min'),
    c.met == wk and L('На этой неделе уже говорили.', 'You have talked this week.') or late or nil }
  b[#b + 1] = { 'b', L('Сторговаться', 'Haggle'), function()
    c.tried = wk
    -- a sly man has more room in his price than an honest one; a smooth tongue and a name in the town get more of it
    if S.rnd(10) + Hero.q(5) * 2 + (h.fame and h.fame[t.id] or 0) // 20 >= 6 then
      c.cut = 4 + S.rnd(4) + (9 - c.h) // 2
      S.note(S.F(L('Сговорились: {1}% скидки.', 'A deal: {1}% off.'), c.cut))
    else S.note(L('Не уступил ни цента.', 'He would not give a cent.')) end
  end, nil, c.cut and L('Скидку он уже дал.', 'He has given a discount already.') or c.tried == wk and L('Торговались на этой неделе.', 'You haggled this week.') or nil }
  return b
end

-- ---------------------------------------------------------------- the repair: a scale, a crew, a button
local pick = {}
local function gone() return { { 'h', L('Здания больше нет', 'The building is gone') } } end
U.screens.repair = function(a)
  local st = S.st
  if not (a and a.t and st.towns[a.t]) then return gone() end
  local t, i = st.towns[a.t], a.i
  local k, p = Town.at(t, i)
  if not k or Town.condOf(p) == 0 or Hall.razing(t, i) then return gone() end
  local cond, who = Town.condOf(p), payer(t, k, p)
  local key = t.id * 1000 + i
  if pick.key ~= key then pick = { key = key, v = 10, f = 3 } end
  pick.v = clamp(pick.v, cond, 10)
  local b = { { 'h', S.F(L('Ремонт: {1}', 'Repair: {1}'), T(k.name)) } }
  b[#b + 1] = { 'bar', L('Сейчас', 'Now'), cond * 10, cond }
  b[#b + 1] = { 'bar', L('Чинить до', 'Mend up to'), pick.v * 10, pick.v, function(v) pick.v = clamp((v + 5) // 10, cond, 10) end }
  b[#b + 1] = { 's', L('Нажмите на шкалу, чтобы выбрать, до какого состояния чинить.', 'Tap the scale to choose the condition to mend up to.') }
  local r = t.rp and t.rp[i]
  if r then b[#b + 1] = { 'note', S.F(L('Идёт ремонт до {1}/10: {2}.', 'Repair under way to {1}/10: {2}.'), r[1], Hall.crewName(crews(t)[r[3]] or crews(t)[2])) } end
  if not who then b[#b + 1] = { 't', L('Чинить это здание может только хозяин.', 'Only the owner may mend this building.') }; return b end
  local steps = pick.v - cond
  local c = crews(t)[pick.f]
  local f = KIND:get(c.k)
  local sum = Hall.price(c, Town.fix(t, i), who == 'hero') // f[4] * f[4] * steps
  b[#b + 1] = { 'r', L('Цена', 'Price'), S.money(sum) .. (who == 'hero' and L(' ваших денег', ' of your money') or L(' из казны', ' from the treasury')) }
  b[#b + 1] = { 'r', L('Срок', 'Time'), S.F(L('{1} нед., платёж понедельно', '{1} weeks, paid by the week'), steps * f[4]) }
  local off = steps <= 0 and L('Выберите на шкале состояние выше нынешнего.', 'Choose a condition above the present one on the scale.')
    or purse(t, who) < sum and (who == 'hero' and L('Не хватает ваших денег.', 'You are short of money.') or L('В казне не хватает денег.', 'The treasury is short of money.')) or nil
  b[#b + 1] = { 'b', S.F(L('Начать ремонт до {1}/10', 'Begin the repair up to {1}/10'), pick.v), function()
    t.rp = t.rp or {}
    t.rp[i] = { pick.v, 0, pick.f, who == 'hero' and 1 or nil, who == 'hero' and c.cut or nil }
    S.note(S.F(L('Ремонт заказан: {1}, до {2}/10, около {3} нед.', 'Repair ordered: {1}, up to {2}/10, about {3} weeks.'), S.People.name(c), pick.v, steps * f[4]))
  end, nil, off }
  if r then b[#b + 1] = { 'b', L('Остановить ремонт', 'Stop the repair'), function() t.rp[i] = nil; if not next(t.rp) then t.rp = nil end end } end
  b[#b + 1] = { 'h', L('Кто будет чинить', 'Who will do it') }
  Hall.crewRows(b, t, Town.fix(t, i) * max(1, steps), pick.f, function(n) pick.f = n end, who)
  return b
end
local rzPick = {}
U.screens.hall_raze = function(a)
  if not (a and a.t and S.st.towns[a.t]) then return gone() end
  local t = S.st.towns[a.t]
  local k, p = Town.at(t, a.i)
  if not k then return gone() end
  if Hall.razing(t, a.i) then return { { 'h', T(k.name) }, { 't', S.F(L('Уже сносят: осталось около {1} нед.', 'Already being pulled down: about {1} weeks left.'), t.rz[a.i][1]) } } end
  local mine = Town.ownerOf(p) == 2
  local who = mine and 'hero' or 'gov'
  local dear = not mine and Town.condOf(p) > 0 and (k.cat == 'care' or k.id == 'church' or k.id == 'park')
  if rzPick.key ~= t.id * 1000 + a.i then rzPick = { key = t.id * 1000 + a.i, n = 3 } end
  local c = crews(t)[rzPick.n]
  local b = { { 'h', S.F(L('Снести: {1}', 'Pull down: {1}'), T(k.name)) },
    { 's', (mine and L('Участок останется вашим: на нём можно построить другое или продать землю. Если вы здесь живёте, придётся съехать.', 'The plot stays yours: build again or sell the land. If you live here, you must move out.')
      or L('Участок станет пустым. Кто здесь работал, останется без места.', 'The plot will be empty. Those who worked here lose their places.'))
      .. (dear and L(' Люди будут недовольны: это здание им нужно.', ' People will be unhappy: they need this building.') or '') },
    { 'h', L('Кто будет сносить', 'Who will do it') } }
  Hall.crewRows(b, t, razeCost(t, k), rzPick.n, function(n) rzPick.n = n end, who)
  b[#b + 1] = { 'r', L('Срок', 'Time'), S.F(L('около {1} нед.', 'about {1} weeks'), razeWeeks(k, c)) }
  b[#b + 1] = { 'b', S.F(L('Снести · {1}', 'Pull it down · {1}'), S.money(Hall.price(c, razeCost(t, k), who == 'hero'))), function() U.back(); raze(t, a.i, k, rzPick.n) end }
  return b
end
U.spotMore[#U.spotMore + 1] = function(b, t, i)
  local k, p = Town.at(t, i)
  if not k then return end
  if Town.condOf(p) == 0 then
    -- a ruin of one's own can be cleared; the mayor clears the town's
    if Town.ownerOf(p) == 2 or mayorHere(t) and Town.ownerOf(p) == 1 then
      b[#b + 1] = { 'b', S.F(L('Расчистить развалины · {1}', 'Clear the ruin · {1}'), S.money(razeCost(t, k))), function() U.go('hall_raze', { t = t.id, i = i }) end }
    end
  end
  -- land for the town: the mayor buys a private ruin or a building left shut from the treasury and clears it
  if mayorHere(t) and Town.ownerOf(p) == 0 and Town.stageOf(p) ~= 1 and (Town.condOf(p) == 0 or Town.stageOf(p) == 2) then
    local sum = Town.land(t) + razeCost(t, k)
    b[#b + 1] = { 'b', L('Выкупить участок для города', 'Buy the plot for the town'), function()
      if Town.condOf(t.plots[i]) > 0 then Town.close(t, i, 'razed') end
      S.pay({ t.id, 'gov' }, { t.id, 'folk' }, sum, 'land')
      t.plots[i] = 0
      Town.touch(t)
      S.note(L('Участок выкуплен и расчищен: город может строить на нём.', 'The plot is bought and cleared: the town may build on it.'))
    end, S.money(sum), t.gov < sum and L('В казне не хватает денег.', 'The treasury is short of money.') or nil }
  end
  if Town.condOf(p) == 0 or Town.stageOf(p) == 1 then return end
  if k.cap == 0 and S.House and S.House.drawn(k) then
    b[#b + 1] = { 'b', k.open and L('Как устроено', 'How it is laid out') or L('Здание изнутри', 'The building inside'), function() U.go('house', { t = t.id, i = i }) end }
  end
  -- the same orders on the plot as under the picture
  if Hall.razing(t, i) then b[#b + 1] = { 's', S.F(L('Здание сносят: осталось около {1} нед.', 'Being pulled down: about {1} weeks left.'), t.rz[i][1]) }
  elseif payer(t, k, p) then
    local row = { 'g', { L('Ремонт', 'Repair'), function() U.go('repair', { t = t.id, i = i }) end } }
    if Hall.canRaze(t, k, p, i) then row[3] = { L('Снести', 'Pull down'), function() U.go('hall_raze', { t = t.id, i = i }) end } end
    b[#b + 1] = row
  end
end

