-- The family: love, marriage, children who grow, parents who grow old, and the one who carries the life on.
-- The pages and their words are those of the old game (src/16_family.lua, the children's part of src/71_kin.lua),
-- in the old shape { label, what it changes, what came of it }; the adapters below turn that into this world.
-- A husband or a wife is a person the hero knows (h.pp) with a few fields more: mate 1 dating, 2 living together,
-- 3 married; love 0..100; seen, eve, gift, asked are days. The rest is in S.st.fam:
--   kids { { n name, f, b day of birth, bond, done age of the last page, edu 1..4, sch 2 private 3 boarding, tut,
--            st six qualities, up what schooling added, ch character, lv skill, look, away, ad adopted, cash } }
--   gk { grandchildren: { n name, f, b day of birth, p their parent's place in kids, bond, did { pages seen } } }; a child
--            who has married keeps the day in k.wed
--   m there is a mate, want, due (day of the birth), gap, last, kn (clocks of the pages), adopt, gen, k1 k2 hk (parents)
-- A dollar of the old game is forty cents here.
local S = Sim
local L, K, Town, Hero, A, U, P, Scene = S.L, S.K, S.Town, S.Hero, S.A, S.U, S.People, S.Scene
local scr = U.screens
local clamp, min, max = S.clamp, math.min, math.max
local RATE = S.Story and S.Story.RATE or 40
local sums = S.Story and S.Story.sums or function(s) return s end
local Fam = {}
S.Family = Fam
local function T(v) return L(v[1], v[2]) end
local function hero() return S.st.hero end
local function F()
  local st = S.st
  local f = st.fam
  if not f then f = { kids = {}, gap = st.day + 20, gen = 1 }; st.fam = f end
  return f
end
local function mate() for _, p in ipairs(hero().pp) do if p.mate then return p end end end
local function kin(n) for _, p in ipairs(hero().pp) do if p.kin == n then return p end end end
local function kidAge(k) return (S.st.day - k.b) // 336 end
Fam.kidAge = kidAge
local function homeHere() local h = hero(); return h.home and h.home.town == h.town end
local function together(q) local h = hero(); return not Hero.held(h) and q and q.mate >= 2 and h.home and h.home.town == q.town or false end
local function first(p) return P.first(P.name(p)) end
local tmp = { s = 1 }
local function kidName(k) tmp.f, tmp.n = k.f, k.n; return first(tmp) end
local function kidPair(k) tmp.f, tmp.n = k.f, k.n; return (P.pairs(tmp)) end
local function signed(n) return (n > 0 and '+' or '') .. n end
-- a plot of the town where people work
local function workPlot(t, r)
  local list = {}
  for i = 1, #t.plots do if Town.isOpen(t, i) and Town.at(t, i).jobs > 0 then list[#list + 1] = i end end
  return #list > 0 and list[r % #list + 1] or 0
end

-- Money -----------------------------------------------------------------------------------------------------------
-- One purse for the family: what the husband or wife and the grown children living at home earn officially comes
-- into it (the hero's cash) less the town's and the country's taxes; a child who has left home lives on k.cash
local function netOf(t, gross)
  local TL = S.Towns
  if not (TL and TL.ntax) then return gross end
  return gross - gross * TL.tax(t) // 100 - (TL.stateAcc(t) and gross * TL.ntax(t) // 100 or 0)
end
local function earn(t, plot, gross)
  if gross <= 0 or not Town.isOpen(t, plot) then return 0 end
  local acc = Town.at(t, plot).pub and 'gov' or 'biz'
  if t[acc] < gross then return 0 end
  S.pay({ t.id, acc }, 'hero', gross, 'family')
  local TL = S.Towns
  if TL and TL.ntax then
    S.pay('hero', { t.id, 'gov' }, gross * TL.tax(t) // 100, 'tax')
    local sa = TL.stateAcc(t)
    if sa then S.pay('hero', sa, gross * TL.ntax(t) // 100, 'state') end
  end
  return netOf(t, gross)
end
-- a grown child at home who is not studying works in the home town; the pay of a labourer, of a skilled hand
-- once the child has learned the trade
local function kidWork(h, k)
  local a = kidAge(k)
  if k.away or a < 16 or k.sch or (k.edu or 1) >= 3 and a <= 21 then k.work = nil; return 0 end
  local t = S.st.towns[h.home and h.home.town or h.town]
  if not (k.work and k.wt == t.id and Town.isOpen(t, k.work)) then k.work, k.wt = workPlot(t, k.b + S.st.day // 336), t.id end
  if k.work == 0 then k.work = nil; return 0 end
  return Town.wage(t, K.tier[(k.lv or 0) >= 50 and 2 or 1].pay)
end
local function short(n) if hero().cash < n then return S.F(L('Не хватает денег: нужно {1}.', 'Not enough money: {1} needed.'), S.money(n)) end end
local function spend(n, town, gov)
  local no = short(n)
  if no then S.note(no); return false end
  S.pay('hero', { town or hero().town, gov and 'gov' or 'biz' }, n, 'family')
  return true
end
local function gain(n)
  local t = Hero.town()
  S.pay(t.folk >= n and { t.id, 'folk' } or 'world', 'hero', n, 'family')
end
local function spendTime(mins)
  local st = S.st
  if Hero.held() then return Hero.held() end
  if st.min + mins > S.DAY then return L('Сегодня уже не успеть.', 'Too late for that today.') end
end

-- Faces and qualities ---------------------------------------------------------------------------------------------
local function lookOfPerson(p)
  if not p.look then p.look = S.Face.random(p.f and 2 or 1, (p.n or 1) * 977 + (p.s or 1) * 131 + (p.f and 7 or 0)) end
  return p.look
end
-- a child takes after both parents; an adopted one after nobody
local function lookOf(k)
  if not k.look then
    local h, Fc = hero(), S.Face
    local seed = k.n * 131 + k.b % 9973 + (k.f and 7 or 0)
    local c = Fc.parse(Fc.random(k.f and 2 or 1, seed))
    if not k.ad then
      local a = Fc.parse(h.look or Fc.random(h.sex, 5 + (h.n or 1)))
      local q = mate()
      local b = q and Fc.parse(lookOfPerson(q)) or Fc.parse(Fc.random(k.f and 2 or 1, seed + 5))
      for _, j in ipairs{ 1, 3, 4, 5, 6, 7, 11 } do c[j] = S.hash(seed, 60 + j) % 2 == 0 and a[j] or b[j] end
    end
    c[8], c[10] = 1, 1
    k.look = table.concat(c, '.')
  end
  return k.look
end
-- the qualities of a husband or a wife: the same every time one asks
local function mateStats(p)
  local out = {}
  for j = 1, 6 do out[j] = 2 + S.hash(p.n or 1, p.s or 1, j, 5) % 5 end
  return out
end
local CHS = { {'ничего не боится','fears nothing'}, {'жалеет всех, даже гусей','pities everyone, geese included'}, {'смешит даже учителя','makes even the teacher laugh'},
  {'лучше всех играет в тишине','plays best in silence'}, {'спорит на всё, включая обед','bets on everything, lunch included'}, {'не встанет, пока не доделает','will not get up until it is done'} }
local function fit(k)
  if not k.st then
    local a = hero().stats or {}
    local q = not k.ad and mate()
    local b = q and mateStats(q)
    local seed = k.n * 31 + k.b % 997
    k.st = {}
    for j = 1, 6 do
      local mine = k.ad and 2 + S.hash(seed, j, 4) % 5 or a[j] or 4
      local other = b and b[j] or 2 + S.hash(seed, j, 3) % 5
      k.st[j] = clamp((mine + other + 1) // 2 + S.hash(seed, j, 7) % 3 - 1, 1, 7)
    end
    k.ch = S.hash(seed, 11) % 6 + 1
  end
  k.up = k.up or { 0, 0, 0, 0, 0, 0 }
  return k
end
-- schooling can add two points to a quality and no more
local function lift(k, j) fit(k); if k.st[j] < 7 and k.up[j] < 2 then k.st[j], k.up[j] = k.st[j] + 1, k.up[j] + 1; return true end end
Fam.kidName,Fam.age,Fam.lift,Fam.mate=kidName,kidAge,lift,mate
local function kidOf(a) local f = S.st.fam; return f and (a.g and f.gk and f.gk[a.g] or f.kids[a.k or 0]) end
local function near(a, n) local k = kidOf(a); if k then k.bond = clamp(k.bond + n, 0, 100) end end
-- a try that leans on a quality of the hero
local function try(j, base) return S.rnd(100) <= base + 30 + Hero.q(j) * 8 end

-- Words -----------------------------------------------------------------------------------------------------------
-- Russian forms of a first name: "у Веры", "привёл Ивана"
local cases = S.People.cases
-- who a page is about: a child (k), a parent (kin), a name not yet given (nm), or the mate (p)
local function nameOf(a)
  if a.g then local g = (F().gk or {})[a.g]; return g and kidName(g) or '' end
  if a.who then return first(a.who) end
  if a.k then local k = kidOf(a); return k and kidName(k) or '' end
  if a.nm then tmp.f, tmp.n = a.f, a.nm; return first(tmp) end
  if a.kin then return a.kin == 1 and L('Мама', 'Mother') or L('Отец', 'Father') end
  if a.p then local q = mate(); return q and first(q) or '' end
  return ''
end
local function raw(x) return (tostring(x or ''):gsub('%%', '%%%%')) end
-- {n} the name, {g} {v} its forms, {c} the town, {m} a number or a sum, {he|she} by the one on the page, <he|she> by the hero
local function say(v, a)
  local s = type(v) == 'table' and sums(T(v)) or v
  local n = nameOf(a)
  local gen, acc = cases(n, a.f)
  local t = S.st.towns[a.c or hero().town]
  s = s:gsub('{n}', raw(n)):gsub('{g}', raw(gen)):gsub('{v}', raw(acc)):gsub('{c}', t and raw(Town.name(t)) or '?')
    :gsub('{m}', raw(a.v and S.money(a.v) or a.m))
  -- {r} the son or the daughter whose child this is
  if a.r then local k = F().kids[a.r]; s = s:gsub('{r}', raw(k and kidName(k) or '')) end
  if a.kin and (S.ru or S.lang == 'pl') then
    for _, k in ipairs(S.ru and { 'Отец', 'Мама', 'Отца', 'Маму', 'Мамы' } or { 'Ojciec', 'Ojca', 'Mama', 'Mamę', 'Mamy' }) do s = s:gsub('([%a\128-\255,] )' .. k .. '%f[^%w\128-\255]', function(b) return b .. S.lower(k) end) end
  end
  s = s:gsub('{([^{}|]*)|([^{}|]*)}', a.f and '%2' or '%1')
  return (s:gsub('<([^<>|]*)|([^<>|]*)>', hero().sex == 2 and '%2' or '%1'))
end

-- What a choice changes: the old table of changes, in the things of this world
local function apply(fx, a, notes)
  local h = hero()
  if fx.cash and fx.cash < 0 and not spend(-fx.cash * RATE, a.c) then return false end
  if fx.cash and fx.cash > 0 then gain(fx.cash * RATE) end
  -- the body, fame and food in store: the one applier of 42_self (the money of a family is spent above)
  S.Self.apply(fx, { as = { cash = '_', craft = '_' } })
  if fx.love then
    local q = mate()
    if q then q.love = clamp(q.love + fx.love, 0, 100); notes[#notes + 1] = L('Близость ', 'Closeness ') .. signed(fx.love) .. '.' end
  end
  local k = kidOf(a)
  if k then
    if fx.bond then k.bond = clamp(k.bond + fx.bond, 0, 100); notes[#notes + 1] = kidName(k) .. L(': близость ', ': closeness ') .. signed(fx.bond) .. '.' end
    if fx.lv then k.lv = min(60, (k.lv or 0) + fx.lv) end
    if fx.kidedu then k.edu = max(k.edu or 1, fx.kidedu) end
    if fx.away then k.away, k.sch, k.tut = true, nil, nil end
  end
  if fx.craft and h.skill < 60 then h.skill = min(60, h.skill + fx.craft[2]) end
  return true
end
local function costOf(op, a) local c = op.cost; if type(c) == 'function' then c = c(a) end; return c end
-- a page in the old shape. An option: { label, changes or function(h, a, notes), what came of it [, changes],
--   cost = cents or function(a), can = function(a) -> why not }
local function choices(id, t, x, opts, d)
  d = d or {}
  local o = {}
  for i, op in ipairs(opts) do
    local eff, said, extra = op[2], op[3], op[4]
    if type(said) == 'table' and said[1] == nil then extra, said = said, nil end
    if type(eff) == 'table' and eff[1] ~= nil then said, eff = eff, nil end
    o[i] = { function(a)
        local s = type(op[1]) == 'function' and op[1](a) or say(op[1], a)
        local c = op.shown and costOf(op, a)
        return c and s .. ' · ' .. S.money(c) or s
      end,
      function(a)
        local h, notes = hero(), {}
        local c = costOf(op, a)
        if c and not spend(c, a.c, op.gov) then return false end
        local out
        if type(eff) == 'function' then
          out = eff(h, a, notes)
          if out == false then return false end
        elseif eff and not apply(eff, a, notes) then return false end
        if extra then apply(extra, a, notes) end
        out = out or said
        local s = out and say(out, a) or ''
        if #notes > 0 then s = s .. ' ' .. table.concat(notes, ' ') end
        if not d.quiet and not T(t):find('{', 1, true) then S.news({ '{1}.', '{1}.' }, 0, t) end
        return s
      end,
      can = function(a)
        local c = costOf(op, a) or type(eff) == 'table' and eff.cash and eff.cash < 0 and -eff.cash * RATE
        return op.can and op.can(a) or c and short(c) or nil
      end }
  end
  return { t = function(a) return say(t, a) end, x = function(a) return say(S.vary('f_' .. id, x, a), a) end, o = o, who = d.who }
end
-- Keep the registration stable for queued scenes and habits. Only materialize the
-- most recently read page, including its choices and their captured effects.
local current, content
local pageMeta = { __index = function(p, key)
  if current ~= p then current, content = p, choices(p[2], p[1]()) end
  return content[key]
end }
local function page(id, make)
  Scene.def('f_' .. id, setmetatable({make, id}, pageMeta))
end
local function waits(id, a)
  for _, e in ipairs(S.st.scenes or {}) do if e.id == id and (not a or e.a.k == a.k and e.a.kin == a.kin) then return true end end
end
local function push(id, a)
  id = 'f_' .. id
  if waits(id, a) then return false end
  return Scene.push(id, a)
end
local function free() return Scene.waiting() == 0 end
local function whoMate() return mate() end
local function whoKid(a)
  local k, h = kidOf(a), hero()
  return k and { look = lookOf(k), age = kidAge(k), f = k.f, n = k.n, s = h.s or h.fam or 1 }
end
local function whoKin(a) return kin(a.kin) end

-- Love ------------------------------------------------------------------------------------------------------------
local function leave(pair)
  local st, f, q = S.st, F(), mate()
  if not q then return end
  S.news(pair, 0, P.pairs(q))
  q.mate, q.love, q.seen, q.eve, q.gift, q.asked = nil, nil, nil, nil, nil, nil
  q.ex=true
  q.rel = min(q.rel, 25)
  f.m, f.want = nil, nil
  if q.f then f.due = nil end
  -- pages about the two of you that still wait have nobody to be about
  local sc = st.scenes
  if sc then for i = #sc, 2, -1 do if sc[i].a.p then table.remove(sc, i) end end end
end
local function courtOdds(p) return 40 + p.rel // 2 + Hero.q(5) * 6 - ((hero().traits or {}).scar and 8 or 0) end
function Fam.canCourt(p)
  local age = Hero.age()
  return not mate() and not (p.kin or p.sibling or p.wed) and p.rel >= 45 and age >= 18 and p.age >= 17 and math.abs(p.age - age) <= 20
end
local function court(p)
  local st, h = S.st, hero()
  if not Fam.canCourt(p) or not spend(4 * RATE) then return end
  st.min = st.min + 120
  p.last = st.day
  if S.rnd(100) > courtOdds(p) then
    p.rel = clamp(p.rel - 4, 0, 100)
    Hero.fx({ mood = -6 })
    S.note(say({'{n} улыбается: «Мне с вами хорошо. Пусть так и останется». Дружба цела, вечер тоже.', '{n} smiles: "I like your company. Let us keep it that way." The friendship is intact, and so is the evening.'}, { who = p, f = p.f }))
    return
  end
  p.mate, p.love, p.seen = 1, 35, st.day
  if p.rel < 50 then p.rel = 50 end
  lookOfPerson(p)
  F().m = true
  S.news({ '{1} {2}: первое свидание.', '{1} {2}: first date.' }, 0, P.pairs(p))
  push('love_first', { p = 1, f = p.f })
  S.save()
end
U.personMore[#U.personMore + 1] = function(b, p)
  if p.mate then b[#b + 1] = { 'b', L('Семья', 'Family'), U.link('family') }; return end
  if not Fam.canCourt(p) then return end
  local h = hero()
  local no = p.town ~= h.town and L('Этот человек в другом городе.', 'This person is in another town.') or p.last == S.st.day and L('Сегодня вы уже виделись.', 'You have met already today.')
    or spendTime(120) or short(4 * RATE)
  local odds = courtOdds(p)
  b[#b + 1] = { 's', odds >= 85 and L('С вами этому человеку легко. Вечеру вдвоём, похоже, будут рады.', 'This person is at ease with you. An evening for two would likely be welcome.')
    or odds >= 65 and L('Вы друзья. Чем обернётся вечер вдвоём, сказать трудно.', 'You are friends. It is hard to say how an evening for two would turn out.')
    or L('Вы друзья, и только. Вечер вдвоём скорее кончится улыбкой и отказом.', 'You are friends and no more. An evening for two will more likely end in a smile and a no.') }
  b[#b + 1] = { 'b', L('Позвать на свидание', 'Ask out'), function() court(p) end, S.span(120) .. ' · ' .. S.money(4 * RATE), no or nil }
end

-- A child of the family; years: the age already lived
local function freeName(fem, from)
  local f = F()
  for i = 0, 11 do
    local n, used = (from + i - 1) % 12 + 1, false
    for _, k in ipairs(f.kids) do used = used or (k.n == n and (k.f and true or false) == (fem and true or false)) end
    if not used then return n end
  end
  return (from - 1) % 12 + 1
end
local addKid
function Fam.kid(fem, years, n) return addKid(fem, years, n) end -- for the emulator's test buttons
addKid = function(fem, years, n, adopted)
  local st, f = S.st, F()
  local k = { n = n, f = fem and true or false, b = st.day - years * 336, bond = years > 0 and 35 or 60, done = years, edu = 1, ad = adopted or nil }
  f.kids[#f.kids + 1] = k
  f.due, f.want = nil, nil
  lookOf(k); fit(k)
  S.news({ 'В семье теперь есть {1}.', 'The family now has {1}.' }, 0, kidPair(k))
  S.Bio.mile('kid', kidPair(k))
  return k
end
local function cure(a, chance)
  local p = kin(a.kin)
  if p then p.sick = S.rnd(100) > chance or nil end
end
local function noMeds()
  if not Town.has(Hero.town(), 'medicine') then return L('В этом городе такого нет.', 'There is no such place in this town.') end
end

-- The pages of two ------------------------------------------------------------------------------------------------
local MATE = { who = whoMate }
page('love_first', function() return {'Вечер вдвоём', 'An evening for two'}, {'Вы вышли на час, а вернулись, когда гасили фонари. {n} рассказывает про город {c}, про детство на крыше сарая и про то, чего боится. На углу никто не спешит прощаться.', 'You went out for an hour and came back as the lamps were going out. {n} talks about {c}, about a childhood on a barn roof and about fears. At the corner nobody hurries to say goodbye.'}, {
  { {'Проводить до двери', 'Walk to the door'}, { love = 8, mood = 14, stress = -10 }, {'«До завтра», — сказали вы оба. Завтра было уже сегодня.', '"See you tomorrow," you both said. It was tomorrow already.'} },
  { {'Рассказать о себе всё, как есть', 'Tell everything about yourself'}, { love = 12, stress = -6 }, {'{n} слушает и не отводит глаз. Самое трудное оказалось самым лёгким.', '{n} listens without looking away. The hardest part turned out to be the easiest.'} },
  { {'Рассмешить', 'Make {him|her} laugh'}, { love = 10, mood = 16 }, {'Сторож погрозил вам палкой. Вы побежали, как дети.', 'The watchman shook his stick at you. You ran like children.'} } }, MATE end)
local function wed(feast)
  return function(h, a, notes)
    local q = mate()
    if not q then return end
    q.mate = 3
    S.Archive.keep(3,q)
    S.news({ 'Свадьба: {1} {2}.', 'The wedding: {1} {2}.' }, 0, P.pairs(q))
    local first, last = P.pairs(q)
    S.Bio.mile('wed', last and { first[1] .. ' ' .. last[1], first[2] .. ' ' .. last[2] } or first)
    if feast then
      for _, c in ipairs(h.pp) do if c.town == h.town and c ~= q then c.rel = clamp(c.rel + 6, 0, 100) end end
      apply({ mood = 25, stress = -20, fame = 10, love = 18 }, a, notes)
    else apply({ mood = 18, stress = -12, love = 14 }, a, notes) end
  end
end
page('wedding', function() return {'Свадьба', 'The wedding'}, {'{n} стоит у окна и говорит, не оборачиваясь: «Мы живём как семья. Давай так и напишем, в бумаге».', '{n} stands by the window and says without turning: "We live as a family. Let us write it down that way, on paper."'}, {
  { {'Гулять всей улицей · $40', 'A feast for the whole street · $40'}, wed(true), {'Гармонист уснул в тарелке, тёща и тётка помирились, утром нашли чужой тромбон.', 'The accordionist fell asleep in his plate, two aunts made peace and in the morning there was a stranger\'s trombone.'}, cost = 40 * RATE },
  { {'Расписаться вдвоём · $5', 'Just the two of you · $5'}, wed(false), {'Чиновник дважды спросил, не передумали ли вы. Потом пожал обоим руки.', 'The clerk asked twice whether you had changed your minds. Then he shook both your hands.'}, cost = 5 * RATE, gov = true },
  { {'Ещё подождать', 'Wait a little longer'}, { love = -8 }, {'«Хорошо, — говорит {n}. — Я {умел|умела} ждать и раньше».', '"All right," says {n}. "I have always been able to wait."'} } }, { who = whoMate, quiet = true } end)
page('quarrel_money', function() return {'Разговор о деньгах', 'A talk about money'}, {'На столе счета. {n} {считал|считала} два раза: «У нас опять не сходится. Ты хоть знаешь, сколько стоит хлеб?»', 'The bills are on the table. {n} counted them twice: "It does not add up again. Do you even know what bread costs?"'}, {
  { {'Сесть и посчитать вместе', 'Sit down and count together'}, { love = 7, stress = 4, craft = {11, 1} }, {'Нашли ошибку и четыре доллара в старом пальто.', 'You found a mistake and four dollars in an old coat.'} },
  { {'Отдать $10 на хозяйство', 'Give $10 for the house'}, { cash = -10, love = 10 }, {'{n} молча достаёт масло, которое {прятал|прятала} до лучших времён.', '{n} silently takes out the butter hidden for better times.'} },
  { {'Хлопнуть дверью', 'Slam the door'}, { love = -14, stress = -4, mood = -8 }, {'Дверь отвалилась. Чинить пришлось вдвоём, но молча.', 'The door came off. You both had to mend it, in silence.'} } }, MATE end)
page('quarrel_time', function() return {'Тебя не бывает дома', 'You are never home'}, {'Ужин остыл второй раз. {n} накрывает его тарелкой. «Я не про еду. Я про то, что разговариваю с твоим пальто».', 'Dinner is cold for the second time. {n} covers it with a plate. "It is not about the food. It is that I talk to your coat."'}, {
  { {'Остаться завтра дома', 'Stay home tomorrow'}, { love = 14, stress = -10, energy = 10 }, {'Целый день ничего не случилось. Это и было счастьем.', 'Nothing happened all day. That was what happiness looked like.'} },
  { {'Объяснить, ради чего работаешь', 'Explain what the work is for'}, { love = 2, stress = 3 }, {'{n} кивает. Но пальто всё же повесили на крючок подальше.', '{n} nods. But the coat was moved to a farther hook.'} },
  { {'«Не начинай»', '"Do not start"'}, { love = -12, mood = -5 }, {'И правда, не начали. Сидели молча до ночи.', 'So nobody started. You sat in silence until night.'} } }, MATE end)
page('partner_ill', function() return {'Жар', 'Fever'}, {'{n} {заболел|заболела}: лоб горячий, шутит невпопад. «Само пройдёт», — говорит {он|она} и роняет чашку.', '{n} is ill, with a hot forehead and odd jokes. "It will pass," {he|she} says and drops a cup.'}, {
  { {'Позвать врача · $9', 'Call a doctor · $9'}, { love = 12 }, {'Врач прописал порошки, тишину и вас рядом.', 'The doctor prescribed powders, quiet and your company.'}, cost = 9 * RATE, gov = true },
  { {'Сидеть ночами самому', 'Sit up nights yourself'}, { energy = -28, stress = 8, love = 15, craft = {12, 1} }, {'На третью ночь жар спал. Вы тоже уснули, сидя.', 'On the third night the fever broke. You fell asleep too, sitting up.'} },
  { {'Понадеяться, что пройдёт', 'Hope it passes'}, { love = -15, mood = -6 }, {'Прошло. Но {n} {запомнил|запомнила}, кто приносил воду. Соседка.', 'It did. But {n} remembers who brought the water. The neighbour.'} } }, MATE end)
page('partner_offer', function() return {'Хорошее место', 'A good position'}, {'{n} держит письмо: зовут старшим в мастерскую, деньги хорошие, но первый месяц на другом конце страны. «Я не поеду, если скажешь».', '{n} holds a letter: a senior post in a workshop, good money, but the first month is at the other end of the country. "I will not go if you say so."'}, {
  { {'«Поезжай, я справлюсь»', '"Go, I will manage"'}, function(h, a, notes) S.pay('world', 'hero', 26 * RATE, 'family'); apply({ love = 4, stress = 8 }, a, notes) end, {'Месяц вы жили на каше и письмах. Письма были лучше.', 'For a month you lived on porridge and letters. The letters were better.'} },
  { {'«Останься»', '"Stay"'}, { love = 8, mood = 6 }, {'Письмо порвано на мелкие части. {n} {смотрел|смотрела} на них чуть дольше, чем надо.', 'The letter was torn to pieces. {n} looked at them a little longer than needed.'} },
  { {'«Решай {сам|сама}»', '"It is up to you"'}, function(h, a, notes) S.pay('world', 'hero', 14 * RATE, 'family'); apply({ love = -7 }, a, notes) end, {'{n} {решил|решила}. Но вопрос был не про работу.', '{n} decided. But the question had not been about the job.'} } }, MATE end)
page('partner_day', function() return {'Забытая дата', 'A forgotten date'}, {'На столе скатерть и две свечи. {n} {нарядился|нарядилась} и смотрит с интересом: помните ли вы, какой сегодня день?', 'There is a tablecloth and two candles. {n} is dressed up and looks at you with interest: do you remember what day it is?'}, {
  { {'Достать подарок · $7', 'Produce a present · $7'}, { cash = -7, love = 14, mood = 10 }, {'Угадали. Почти: это был день, когда вы впервые поссорились.', 'You guessed right. Almost: it was the day of your first quarrel.'} },
  { {'Честно признаться, что забыли', 'Admit that you forgot'}, { love = 5, mood = 4 }, {'«Я тоже {забыл|забыла}, — смеётся {n}. — Просто захотелось свечей».', '"So did I," laughs {n}. "I just wanted candles."'} },
  { {'«День получки?»', '"Payday?"'}, { love = -6, mood = 3 }, {'Свечи задули. Одну потом всё-таки зажгли снова.', 'The candles were blown out. One was lit again later.'} } }, MATE end)
page('leaving', function() return {'Пустая вешалка', 'An empty hook'}, {'Чемодан стоит у двери. «Я не злюсь, — говорит {n}. — Просто здесь давно никого нет. Даже когда ты дома».', 'There is a suitcase by the door. "I am not angry," says {n}. "There has just been nobody here for a long time. Even when you are home."'}, {
  { {'Просить остаться', 'Ask {him|her} to stay'}, function(h, a)
      local q = mate()
      if q and S.rnd(100) <= 60 + Hero.q(5) * 8 then q.love = 32; q.seen = S.st.day; return {'Чемодан вернулся на шкаф. Это последний раз, и вы оба это знаете.', 'The suitcase went back on the wardrobe. It is the last time, and you both know it.'} end
      local s = say({'Дверь закрылась тихо. Так закрывают, когда решено.', 'The door closed quietly. That is how it closes when the matter is settled.'}, a)
      leave({ '{1} {2}: вы больше не вместе.', '{1} {2}: you are no longer together.' }); Hero.fx({ mood = -34 })
      return s
    end },
  { {'Помочь донести чемодан', 'Help to carry the suitcase'}, function(h, a)
      leave({ '{1} {2}: расстались по-доброму.', '{1} {2}: you parted kindly.' }); Hero.fx({ mood = -15 })
      return {'На станции вы говорили о погоде. Поезд был вовремя.', 'At the station you talked about the weather. The train was on time.'}
    end } }, { who = whoMate, quiet = true } end)
page('expecting', function() return {'Нас будет больше', 'There will be more of us'}, {'{n} берёт вашу руку и говорит не сразу. К осени или к весне, врач ещё считает, но в доме точно станет шумно.', '{n} takes your hand and does not speak at once. The doctor is still counting the months, but the house will certainly get noisy.'}, {
  { {'Обнять и танцевать на кухне', 'Hug and dance in the kitchen'}, { love = 14, mood = 22, stress = -8 }, {'Соседи снизу постучали. Вы постучали в ответ.', 'The neighbours below knocked. You knocked back.'} },
  { {'Сразу мастерить колыбель', 'Start building a cradle'}, { love = 10, energy = -12, craft = {4, 4} }, {'Колыбель качается чуть вбок. Зато крепкая.', 'The cradle rocks slightly sideways. But it is solid.'} },
  { {'Признаться, что страшно', 'Admit that you are scared'}, { love = 12, stress = -6 }, {'«Мне тоже», — говорит {n}. Вдвоём бояться легче.', '"Me too," says {n}. Being afraid is easier together.'} } }, MATE end)
local function bornAs(d)
  return { function(a) tmp.f, tmp.n = a.f, freeName(a.f, a.i + d); return first(tmp) end, function(h, a)
    local k = addKid(a.f, 0, freeName(a.f, a.i + d))
    Hero.fx({ mood = 25 })
    local q = mate()
    if q then q.love = clamp(q.love + 10, 0, 100) end
    return L('Теперь в доме есть ', 'Now there is ') .. kidName(k) .. L('. Спать в ближайший год никто не будет.', ' in the house. Nobody will sleep for a year.')
  end }
end
page('born', function() return {'Имя', 'A name'}, {'Ночь, белый коридор, чужие шаги за дверью. Потом крик, такой сердитый, будто {его|её} разбудили не вовремя. Осталось придумать имя.', 'A night, a white corridor, footsteps behind the door. Then a cry, so angry as if somebody had been woken at a bad time. What is left is the name.'},
  { bornAs(0), bornAs(3) }, { quiet = true } end)
page('adopt', function() return {'Приют', 'The orphanage'}, {'Длинный коридор, железные кровати, двадцать пар глаз. {n}, {m} лет, не смотрит на вас нарочно: {он|она} чинит игрушечный паровоз и сердито сопит.', 'A long corridor, iron beds, twenty pairs of eyes. {n}, aged {m}, refuses to look at you on purpose: {he|she} is mending a toy engine and breathing angrily.'}, {
  { {'Подать инструмент и ждать', 'Hand over a tool and wait'}, function(h, a)
      local s = say({'Через час паровоз поехал. Через два {n} {спросил|спросила}: «А у вас дома есть рельсы?» Бумаги и одежда обошлись в $25.', 'In an hour the engine ran. In two, {n} asked: "Do you have rails at home?" Papers and clothes cost $25.'}, a)
      addKid(a.f, a.m, a.nm, true); Hero.fx({ mood = 18 })
      return s
    end, cost = 25 * RATE, gov = true },
  { {'Уйти: вы ещё не готовы', 'Leave: you are not ready'}, { stress = 5 }, {'Паровоз за спиной стукнул по полу. Вы не обернулись.', 'The engine hit the floor behind you. You did not look back.'} } }, { quiet = true } end)

-- Growing up: one page at each of these ages ----------------------------------------------------------------------
local KID = { who = whoKid }
page('k1', function() return {'Первый шаг', 'The first step'}, {'{n} стоит, держась за вашу штанину, смотрит на окно и вдруг отпускает руку.', '{n} stands holding your trouser leg, looks at the window and suddenly lets go.'}, {
  { {'Ловить', 'Catch {him|her}'}, { bond = 8, mood = 12 }, {'Четыре шага и ваши руки. Потом ещё раз двадцать.', 'Four steps and your hands. Then twenty more times.'} },
  { {'Дать дойти {самому|самой}', 'Let {him|her} get there alone'}, { bond = 5, mood = 12 }, {'{n} {дошёл|дошла} до окна и {ударил|ударила} по нему ладонью: моё.', '{n} reached the window and slapped it: mine.'} } }, KID end)
page('k3', function() return {'Ночной кашель', 'A cough at night'}, {'{n} горит и зовёт вас не по имени, а просто криком. До утра далеко, до врача ещё дальше.', '{n} is burning up and calls for you with no name, just a cry. Morning is far off and the doctor is farther.'}, {
  { {'Бежать за врачом · $10', 'Run for the doctor · $10'}, { bond = 8, energy = -14 }, {'Врач приехал в пальто поверх пижамы. Успели.', 'The doctor came in a coat over pyjamas. In time.'}, cost = 10 * RATE, gov = true },
  { {'Дать лекарство из аптеки', 'Give medicine from the chemist'}, { bond = 8, stress = 6 }, {'К рассвету {n} {спросил|спросила} про завтрак. Лучший вопрос на свете.', 'By dawn {n} asked about breakfast. The best question in the world.'}, cost = 25, shown = true, can = noMeds },
  { {'Отпаивать чаем и не спать', 'Give tea and stay awake'}, { energy = -30, stress = 14, bond = 10 }, {'Три ночи. На четвёртую {n} {уснул|уснула} у вас на плече, и вы не шевелились до полудня.', 'Three nights. On the fourth {n} slept on your shoulder, and you did not move until noon.'} } }, KID end)
page('k5', function() return {'Почему', 'Why'}, {'«Почему солнце не падает? Почему дядя хромает? Почему у нас мало денег?» {n} задаёт сорок вопросов за обед и на каждый ждёт ответа.', '"Why does the sun not fall? Why does that man limp? Why do we have little money?" {n} asks forty questions over lunch and wants an answer to each.'}, {
  { {'Отвечать на все', 'Answer them all'}, { bond = 10, energy = -8, kidedu = 1 }, {'На тридцать восьмом вы сами задумались.', 'The thirty-eighth made you think too.'} },
  { {'Придумывать смешные ответы', 'Invent funny answers'}, { bond = 9, mood = 8 }, {'Теперь вся улица знает, что солнце приколочено.', 'Now the whole street knows that the sun is nailed on.'} },
  { {'«Вырастешь, узнаешь»', '"You will learn when you grow up"'}, { bond = -5 }, {'{n} {ушёл|ушла} спрашивать у соседей. Они отвечали охотно.', '{n} went to ask the neighbours. They answered gladly.'} } }, KID end)
page('k7', function() return {'Школа', 'School'}, {'{n} {вырос|выросла} из всех рубашек. Учитель сказал: грифельная доска, ботинки и книги обойдутся в $8. Или пусть помогает дома, многие так делают.', '{n} has outgrown every shirt. The teacher says a slate, boots and books will cost $8. Or let the child help at home, as many do.'}, {
  { {'Собрать в школу · $8', 'Get ready for school · $8'}, { cash = -8, bond = 6, kidedu = 2 }, {'В первый день {n} {пришёл|пришла} без ботинок: {отдал|отдала} тому, у кого не было.', 'On the first day {n} came back without boots: {he|she} gave them to someone who had none.'} },
  { {'Учить дома по вечерам', 'Teach at home in the evenings'}, { energy = -16, bond = 12, kidedu = 2 }, {'Буквы учили по газете. Первое слово было «убыток».', 'You learned letters from the newspaper. The first word was "loss".'} },
  { {'Пусть помогает по хозяйству', 'Let {him|her} help at home'}, { bond = -4, cash = 4 }, {'{n} таскает воду и смотрит вслед тем, кто идёт с книжками.', '{n} carries water and watches the ones who walk by with books.'} } }, KID end)
page('k9', function() return {'Рыжая дворняга', 'A ginger mongrel'}, {'За пазухой у {g} что-то скулит. «Он сам за мной пошёл. Он почти не ест. Он будет сторожить». Пёс в это время ест ваш ботинок.', 'Something is whining inside {n}\'s coat. "He followed me. He hardly eats. He will be a watchdog." Meanwhile the dog is eating your boot.'}, {
  { {'Оставить', 'Keep him'}, { bond = 14, mood = 10, cash = -3 }, {'Пса назвали Генералом. Он боится кур.', 'They named the dog General. He is afraid of chickens.'} },
  { {'Найти псу хороший двор', 'Find the dog a good yard'}, { bond = 2, energy = -5 }, {'{n} ходит к нему каждый день. Генерал вырос и делает вид, что помнит.', '{n} visits him daily. The General grew up and pretends to remember.'} },
  { {'Выгнать', 'Turn him out'}, { bond = -14, stress = 3 }, {'Три дня тишины. Вам не хватало даже «почему».', 'Three days of silence. You even missed the "why".'} } }, KID end)
page('k11', function() return {'Чужие яблоки', 'Someone else\'s apples'}, {'Садовник привёл {v} за ухо. Полная рубашка яблок, колено разбито, а {он|она} смотрит не виновато, а с вызовом.', 'The gardener brought {n} in by the ear. A shirt full of apples, a grazed knee, and the look is not guilty but defiant.'}, {
  { {'Вместе отработать у садовника', 'Work it off together'}, { bond = 12, energy = -14, fame = 1 }, {'К вечеру садовник {сам|сам} насыпал вам ведро.', 'By evening the gardener filled a bucket for you himself.'} },
  { {'Заплатить $4 и поговорить', 'Pay $4 and talk'}, { cash = -4, bond = 6 }, {'Выяснилось: яблоки были для соседской девочки, которая болеет.', 'It turned out the apples were for a sick girl next door.'} },
  { {'Наказать', 'Punish'}, { bond = -10, stress = 4 }, {'{n} больше не {попался|попалась}. Это не одно и то же, что «не {брал|брала}».', '{n} was never caught again. That is not the same as never doing it again.'} } }, KID end)
page('k13', function() return {'«Вы ничего не понимаете»', '"You understand nothing"'}, {'Дверь закрыта, за ней тихо. На двери бумажка: «Не входить». {n} {вырос|выросла} за одно лето и теперь стесняется вашей шляпы.', 'The door is shut and there is silence behind it. A note says "Keep out". {n} grew up in one summer and is now ashamed of your hat.'}, {
  { {'Подсунуть под дверь смешную записку', 'Slip a funny note under the door'}, { bond = 10, mood = 8 }, {'Через час записка вернулась с исправленными ошибками и рисунком.', 'An hour later it came back with the spelling corrected and a drawing.'} },
  { {'Оставить в покое', 'Leave {him|her} alone'}, { bond = 4 }, {'К ужину {n} {вышел|вышла} {сам|сама} и {сказал|сказала}: «Шляпа ничего».', 'By dinner {n} came out and said: "The hat is all right."'} },
  { {'Снять дверь с петель', 'Take the door off'}, { bond = -12, craft = {4, 1} }, {'Теперь нет двери и нет разговора.', 'Now there is no door and no conversation.'} } }, KID end)
page('k15', function() return {'Кем быть', 'What to become'}, {'{n} стоит с вами одного роста. «Мне пора решать. Учитель хвалит, мастер зовёт, а я не знаю. Ты как {выбирал|выбирал}?»', '{n} is as tall as you are. "It is time to decide. The teacher praises me, the craftsman wants me, and I do not know. How did you choose?"'}, {
  { {'Учиться дальше · $45', 'Study further · $45'}, { cash = -45, bond = 10, kidedu = 3 }, {'Письма из училища приходят по средам. В каждом просьба о варенье.', 'Letters from college come on Wednesdays. Each asks for jam.'} },
  { {'Взять в своё ремесло', 'Teach your own craft'}, function(h, a, notes)
      local k = kidOf(a)
      if k then k.lv = max(k.lv or 0, 12, h.skill // 2) end
      apply({ bond = 12, energy = -8 }, a, notes)
    end, {'Первая работа вышла кривой. Вы поставили её на видное место.', 'The first piece came out crooked. You put it where everyone can see it.'} },
  { {'«Слушай себя»', '"Listen to yourself"'}, { bond = 8 }, {'{n} неделю {ходил|ходила} молча, а потом {сказал|сказала}: «Буду писать в газету».', '{n} was silent for a week and then said: "I will write for a newspaper."'} } }, KID end)
local function toKid(n, fx)
  return function(h, a, notes)
    local k = kidOf(a)
    S.pay('hero', 'world', n, 'family')
    if k then k.cash = (k.cash or 0) + n end
    apply(fx, a, notes)
  end
end
page('k18', function() return {'Чемодан у двери', 'A suitcase by the door'}, {'{n} {уложил|уложила} вещи. Мало, но книгу и тот самый паровозик {взял|взяла}. «Я буду писать. Правда».', '{n} has packed. Not much, but the book and that old toy are there. "I will write. I really will."'}, {
  { {'Дать $30 на дорогу', 'Give $30 for the road'}, toKid(30 * RATE, { bond = 14, away = 1, mood = -4 }), {'Поезд ушёл. Вы ещё долго махали, уже просто семафору.', 'The train left. You kept waving for a long time, by then only at the signal.'}, can = function() return short(30 * RATE) end },
  { {'Обнять и отпустить', 'Hug and let go'}, { bond = 8, away = 1, mood = -6 }, {'Дома стало слышно часы.', 'At home you can hear the clock now.'} },
  { {'Попросить остаться рядом', 'Ask {him|her} to stay near'}, { bond = -2, mood = 4 }, {'{n} {остался|осталась}. Чемодан стоит под кроватью, собранный.', '{n} stayed. The suitcase is under the bed, still packed.'} } }, KID end)
page('k_letter', function() return {'Письмо от {g}', 'A letter from {n}'}, {'Почерк стал взрослым. {n} пишет о работе, о комнате с видом на депо и между строк спрашивает, здоровы ли вы.', 'The handwriting is grown-up now. {n} writes about work, about a room with a view of the depot and, between the lines, asks if you are well.'}, {
  { {'Ответить длинным письмом', 'Write a long answer'}, { bond = 8, stress = -8 }, {'Вы хотели написать три строки. Вышло шесть страниц.', 'You meant to write three lines. It came to six pages.'} },
  { {'Послать $10', 'Send $10'}, toKid(10 * RATE, { bond = 7 }), {'Через месяц деньги вернулись: «Купи себе пальто».', 'A month later the money came back: "Buy yourself a coat."'}, can = function() return short(10 * RATE) end },
  { {'Позвать в гости', 'Invite {him|her}'}, { bond = 10, mood = 14, energy = -5 }, {'{n} {приехал|приехала} на два дня и {починил|починила} всё, что скрипело.', '{n} came for two days and mended everything that creaked.'} } }, KID end)
-- The grandchildren: a wedding, a birth, then one page for each age of each of them
page('k_wed', function() return {'Свадьба', 'A wedding'}, {'{n} {привёл|привела} знакомиться и {сел|села} так, чтобы вы видели обоих сразу. «Мы решили. Нет, не посоветоваться. Сказать». Чай остыл, никто не заметил.', '{n} brought somebody to meet you and sat so that you could see them both at once. "We have decided. No, not to ask you. To tell you." The tea went cold and nobody noticed.'}, {
  { {'Дать на свадьбу · $30', 'Give money for the wedding · $30'}, function(h, a, notes) if not spend(30 * RATE) then return false end; kidOf(a).wed = S.st.day; apply({ bond = 12, mood = 16 }, a, notes) end, {'Гуляли два дня. На третий обнаружили, что гармонист ничей: пришёл на звук.', 'They feasted for two days. On the third it turned out that the accordion player belonged to nobody: he had followed the sound.'}, can = function() return short(30 * RATE) end },
  { {'Сказать тост', 'Propose a toast'}, function(h, a, notes) kidOf(a).wed = S.st.day; apply({ bond = 9, mood = 14, fame = 2 }, a, notes) end, {'Вы готовили речь неделю, а сказали четыре слова. Их потом повторяли весь вечер.', 'You prepared a speech for a week and said four words. They were repeated all evening.'} },
  { {'Спросить, не рано ли', 'Ask whether it is too soon'}, function(h, a, notes) kidOf(a).wed = S.st.day; apply({ bond = -8, mood = 4 }, a, notes) end, {'«Рано», — согласились оба и назначили на субботу.', '"It is," they both agreed, and set it for Saturday.'} } }, KID end)
local function gkAs(d)
  return { function(a) tmp.f, tmp.n = a.f, freeName(a.f, a.i + d); return first(tmp) end, function(h, a)
    local f = F()
    f.gk = f.gk or {}
    local g = { n = freeName(a.f, a.i + d), f = a.f or nil, b = S.st.day, p = a.k, bond = 50 }
    f.gk[#f.gk + 1] = g
    local k = kidOf(a)
    if k then k.bond = clamp(k.bond + 6, 0, 100) end
    Hero.fx({ mood = 24 })
    S.Bio.mile('grand', kidPair(g))
    return kidName(g) .. L('. Имя решили вместе, и крикнули в ответ оба: младенец и вы.', '. You chose the name together, and two voices answered it: the baby\'s and yours.')
  end }
end
page('gk_born', function() return {'Телеграмма', 'A telegram'}, {'«{РОДИЛСЯ|РОДИЛАСЬ} ТЧК {ПОХОЖ|ПОХОЖА} НА ВАС ТЧК ПРОСТИТЕ ТЧК КАК НАЗВАТЬ». Подпись: {r}. Вы перечитали трижды и пошли сообщать соседям, хотя три часа ночи.', '"BORN STOP LOOKS LIKE YOU STOP SORRY STOP WHAT NAME." Signed: {r}. You read it three times and went to tell the neighbours, though it was three in the morning.'}, { gkAs(0), gkAs(4) }, { quiet = true } end)
page('gk_first', function() return {'Первый визит', 'The first visit'}, {'{n} впервые у вас в гостях. {Он|Она} {обошёл|обошла} комнату на четвереньках, проверил{|а} всё на прочность и остановил{ся|ась} перед вашими ботинками. Кажется, это лучшее, что есть в доме.', '{n} is visiting you for the first time. {He|She} went round the room on all fours, tested everything for strength and stopped in front of your boots. They seem to be the best thing in the house.'}, {
  { {'Отдать ботинки', 'Give up the boots'}, { bond = 10, mood = 14 }, {'Один вернули к вечеру. Второй уехал.', 'One was returned by evening. The other left on the train.'} },
  { {'Лечь рядом на пол', 'Lie down on the floor too'}, { bond = 12, mood = 16, energy = -6 }, {'Снизу комната оказалась гораздо интереснее. Встать помогали вдвоём.', 'From below the room was much more interesting. It took two people to help you up.'} } }, KID end)
page('gk_why', function() return {'Почему', 'Why'}, {'{n} спрашивает «почему» с самого утра. К обеду дошли до того, почему небо не падает, почему {r} вас слушается и почему вы вздыхаете.', '{n} has been asking "why" since morning. By lunch you had reached why the sky does not fall, why {r} does as you say, and why you are sighing.'}, {
  { {'Отвечать до конца', 'Answer to the very end'}, { bond = 12, energy = -14, mood = 10 }, {'К вечеру вы поняли, что не знаете, почему. Искали вместе в словаре, на полу.', 'By evening you realised that you did not know why. You looked it up together in the dictionary, on the floor.'} },
  { {'Спросить в ответ: «А ты как думаешь?»', 'Ask back: "What do you think?"'}, { bond = 9, mood = 12, energy = 4 }, {'Небо, оказывается, держат птицы, по очереди. Вы записали.', 'It turns out that birds hold up the sky, taking turns. You wrote it down.'} } }, KID end)
page('gk_summer', function() return {'Лето у вас', 'A summer at your place'}, {'{r} привозит вам {v} на всё лето. В чемодане сандалии, банка с жуком и список на двух страницах, чего нельзя. Поезд ещё не тронулся, а {n} уже {спросил|спросила}, что из списка можно.', '{r} is leaving {n} with you for the whole summer. In the suitcase there are sandals, a beetle in a jar and two pages of things not allowed. The train had not even started when {n} asked which of them were allowed.'}, {
  { {'Удочка, река, никаких списков', 'A rod, a river, no lists'}, { bond = 16, mood = 18, energy = -14 }, {'Рыбы не поймали. {n} потом всем {рассказывал|рассказывала}, какая она была.', 'You caught no fish. {n} told everyone afterwards how big it was.'} },
  { {'Учить своему делу', 'Teach your craft'}, { bond = 9, mood = 10, energy = -12, lv = 8 }, {'К августу у {g} были свои инструменты и своё мнение о ваших.', 'By August {n} had tools of {his|her} own and an opinion of yours.'} },
  { {'Соблюдать список', 'Keep to the list'}, { bond = -2, mood = 3 }, {'Лето прошло без единой царапины. Жук сбежал первым.', 'The summer passed without a scratch. The beetle was the first to escape.'} } }, KID end)
page('gk_glass', function() return {'Стекло', 'The window pane'}, {'Соседское окно разбито. {n} стоит посреди двора с самым честным лицом на свете. Такое лицо вы видели один раз, в зеркале, лет в десять.', 'A neighbour\'s window is broken. {n} stands in the middle of the yard with the most honest face in the world. You have seen that face once, in a mirror, at about ten.'}, {
  { {'Заплатить и вставить вместе · $4', 'Pay and put it in together · $4'}, { cash = -4, bond = 12, mood = 8, energy = -8 }, {'Стекло вставили криво. Сосед сказал, что так даже светлее.', 'The pane went in crooked. The neighbour said it was even brighter that way.'} },
  { {'Сказать, что это вы', 'Say that it was you'}, { bond = 16, mood = 10, fame = -2 }, {'Сосед долго смотрел на вас, потом на мяч у вас под мышкой. {n} с того дня говорит вам правду. Другим не всегда.', 'The neighbour looked at you for a long time, then at the ball under your arm. Since that day {n} tells you the truth. Others not always.'} },
  { {'Позвонить родителям', 'Call the parents'}, { bond = -10 }, {'В трубке помолчали. «А кто у нас раньше бил?» — спрашивает {r}. Дальше говорили о другом.', 'There was a silence on the line. "And who used to break them in our house?" asks {r}. After that you talked of other things.'} } }, KID end)
page('gk_ask', function() return {'Тайный разговор', 'A private talk'}, {'{n} {приехал|приехала} без предупреждения и второй час ест суп. Потом говорит: «Они хотят, чтобы я {пошёл|пошла} в контору. А я не хочу. Скажи им ты».', '{n} came without warning and has been eating soup for the second hour. Then: "They want me to go into an office. I do not want to. You tell them."'}, {
  { {'Сказать', 'Tell them'}, { bond = 14, mood = 8, stress = 4 }, {'{r} долго молчит. «Мне ты когда-то то же самое не разрешил<|а>». «Вот поэтому», — ответили вы.', '{r} is silent for a long time. "You once refused me the very same thing." "That is why," you answered.'} },
  { {'Помочь сказать самим', 'Help to say it without you'}, { bond = 10, mood = 10 }, {'Речь готовили до ночи. {n} {уехал|уехала} утром, забыв бумажку. Она и не понадобилась.', 'You worked on the speech until night. {n} left in the morning and forgot the paper. It was not needed.'} },
  { {'Встать на сторону родителей', 'Side with the parents'}, { bond = -12 }, {'Суп доели молча. Тарелку {n} {вымыл|вымыла} очень тщательно.', 'The soup was finished in silence. {n} washed the plate very carefully.'} } }, KID end)
page('gk_grown', function() return {'Взрослый гость', 'A grown-up guest'}, {'В дверь постучали. На пороге {высокий молодой человек|высокая молодая женщина} с вашими ушами. «Я проездом. На час». {n} снял{|а} пальто, повесил{|а} на детский крючок, и крючок выдержал.', 'There was a knock. In the doorway stood a tall young {man|woman} with your ears. "I am passing through. Just for an hour." {n} took off the coat, hung it on the child\'s hook, and the hook held.'}, {
  { {'Отдать часы, что лежали для этого дня', 'Give the watch you kept for this day'}, { bond = 16, mood = 22 }, {'Час прошёл в четыре. {n} {завёл|завела} часы и {опоздал|опоздала} на поезд, нарочно.', 'The hour took four. {n} wound the watch and missed the train, on purpose.'} },
  { {'Попросить рассказать всё', 'Ask to be told everything'}, { bond = 12, mood = 20, stress = -8 }, {'Вы слушали и узнавали слова, которые сами когда-то говорили. Они стали лучше.', 'You listened and recognised words that you had once said. They had improved.'} } }, KID end)
page('gk_tea', function() return {'Воскресенье', 'Sunday'}, {'{r} и все остальные приехали разом. Стульев не хватило, сидят на подоконнике, на ящике и друг на друге. Говорят разом. Вы вдруг заметили, что молчите и что вам хорошо.', '{r} and all the others came at once. There were not enough chairs, so they sit on the window sill, on a crate and on one another. All talk at once. You suddenly noticed that you were silent, and that you were happy.'}, {
  { {'Запомнить', 'Remember it'}, { mood = 24, stress = -12 }, {'Кто сидел где, кто что сказал, как упала ложка. Всё запомнили.', 'Who sat where, who said what, how the spoon fell. You remembered it all.'} },
  { {'Стукнуть ложкой и рассказать ту самую историю', 'Tap a spoon and tell that same old story'}, { mood = 18, bond = 8 }, {'Её знают наизусть и подсказывают. В этот раз вы изменили конец, и все закричали.', 'They know it by heart and prompt you. This time you changed the ending, and everybody shouted.'} } }, KID end)
local function fromKid(n)
  return function(h, a, notes)
    local k = kidOf(a)
    local own = k and min(k.cash or 0, n) or 0
    if own > 0 then k.cash = k.cash - own end
    S.pay('world', 'hero', n, 'family')
  end
end
page('k_help', function() return {'Помощь от детей', 'Help from the children'}, {'{n} кладёт на стол конверт. «Ты {кормил|кормил} меня восемнадцать лет. Не спорь».', '{n} puts an envelope on the table. "You fed me for eighteen years. Do not argue."'}, {
  { {'Принять', 'Accept'}, fromKid(24 * RATE), {'Принимать оказалось труднее, чем давать.', 'Accepting turned out harder than giving.'}, { bond = 4, mood = 8 } },
  { {'Взять только на чай', 'Take just enough for tea'}, fromKid(4 * RATE), {'Чай пили до полуночи.', 'You drank tea until midnight.'}, { bond = 9, mood = 10 } } }, KID end)

-- Parents ---------------------------------------------------------------------------------------------------------
local KIN = { who = whoKin }
page('kin_ill', function() return {'Телеграмма из дома', 'A telegram from home'}, {'«{n} болеет. Спрашивает о тебе». Врач в городе {c} берёт деньги вперёд.', '"{n} is ill and asks about you." The doctor near {c} wants to be paid in advance.'}, {
  { {'Послать $20 на врача', 'Send $20 for a doctor'}, function(h, a) cure(a, 92); Hero.fx({ mood = 4 }) end, {'Через неделю пришла открытка: {n} уже {ругается|ругается} с врачом. Значит, жить будет.', 'A week later a postcard came: {n} is already arguing with the doctor. A good sign.'}, cost = 20 * RATE, gov = true },
  { {'Послать лекарство', 'Send medicine'}, function(h, a) cure(a, 80) end, {'Посылка шла четыре дня. Вы считали каждый.', 'The parcel took four days. You counted each one.'}, cost = 25, shown = true, can = noMeds },
  { {'Написать, что приедете потом', 'Write that you will come later'}, function(h, a) cure(a, 55); Hero.fx({ mood = -5 }) end, {'«Потом» хорошее слово. Только длинное.', '"Later" is a good word. Only a long one.'} } }, KIN end)
page('kin_parcel', function() return {'Посылка из дома', 'A parcel from home'}, {'Ящик, обшитый тканью. {n} {положил|положила} варенье, вязаные носки и записку: «Носи, не экономь. Мы не бедные».', 'A box sewn into cloth. {n} packed jam, knitted socks and a note: "Wear them, do not save them. We are not poor."'}, {
  { {'Надеть носки сразу', 'Put the socks on at once'}, { rations = 2, mood = 14, stress = -8 }, {'Один длиннее другого. Теплее не бывает.', 'One is longer than the other. Nothing is warmer.'} },
  { {'Отправить в ответ $8 и письмо', 'Send back $8 and a letter'}, { rations = 2, cash = -8, mood = 16, stress = -10 }, {'Деньги {n} {спрятал|спрятала}, а письмо {читал|читала} соседям.', '{n} hid the money and read the letter to the neighbours.'} } }, KIN end)
page('kin_help', function() return {'Дома прохудилась крыша', 'The roof at home leaks'}, {'{n} пишет бодро, и это настораживает. В конце приписка: «Таз стоит ровно посередине, так что всё хорошо».', '{n} writes cheerfully, which is worrying. At the end: "The basin stands exactly in the middle, so all is well."'}, {
  { {'Послать $12 на кровлю', 'Send $12 for the roof'}, { cash = -12, mood = 10 }, {'Таз теперь {у него|у неё} под цветами.', 'The basin now holds flowers.'} },
  { {'Попросить соседей помочь', 'Ask the neighbours to help'}, { energy = -5, stress = 3 }, {'Починили за вечер и ужин. Ужин вам потом припомнят.', 'They mended it for one evening and one dinner. You will hear about that dinner.'} } }, KIN end)
page('kin_dead', function() return {'Чёрная рамка', 'A black border'}, {'{n}. Письмо пришло с опозданием, как всё важное. В конверте лежит пуговица от старого пальто: вы играли ею, когда были маленькими.', '{n}. The letter came late, as important things do. There is a button from an old coat in the envelope: you used to play with it as a child.'}, {
  { {'Поехать проститься · $10', 'Go to say goodbye · $10'}, { cash = -10, stress = 6, mood = -14, energy = -10 }, {'У могилы стояло больше людей, чем вы думали. Каждый рассказал что-то своё.', 'More people stood at the grave than you expected. Each told a story.'} },
  { {'Зажечь свечу здесь', 'Light a candle here'}, { mood = -16, stress = 4 }, {'Свеча горела ровно, до конца.', 'The candle burned steadily to the end.'} } }, { quiet = true } end)
page('kin_house', function() return {'Ключ от дома', 'The key to the house'}, {'Родителей больше нет. Нотариус в городе {c} передал ключ: дом теперь ваш. Внутри пахнет так же, только никто не выходит навстречу.', 'Your parents are gone. A notary in {c} handed over a key: the house is yours now. It smells the same inside, but nobody comes to meet you.'}, {
  { {'Оставить дом себе', 'Keep the house'}, {}, {'На косяке отметки вашего роста. Последняя в двенадцать лет.', 'There are marks of your height on the door frame. The last is from age twelve.'} },
  { {'Продать и взять деньги', 'Sell it'}, function(h, a)
      local home = h.home
      if not (home and home.own and home.town == a.c) then return L('Дом уже не ваш.', 'The house is not yours any more.') end
      local s = A.by.sell_home.run(h, S.st.towns[home.town])
      Hero.fx({ mood = -8 })
      return s .. ' ' .. L('Покупатель обещал не рубить яблоню.', 'The buyer promised not to cut down the apple tree.')
    end } }, { quiet = true } end)

-- Upbringing (src/71_kin.lua) -------------------------------------------------------------------------------------
local PRICE = { priv = 14 * RATE, board = 24 * RATE, tut = 8 * RATE }
local function price(a) return a.v end
page('kn_snob', function() return {'Приглашён граф', 'The count is coming'}, {'{n} просит вас не приходить на школьный праздник. Там будут родители с гербами, а у вас «слишком честные ботинки».', '{n} asks you not to come to the school party. There will be parents with crests, and your boots are "too honest".'}, {
  { {'Прийти в этих ботинках', 'Come in those very boots'}, function(h, a)
      if try(5, 30) then near(a, 10); lift(kidOf(a), 2); return {'Граф спросил, кто шил. Ботинки обсуждали весь вечер. {n} {держал|держала} вас под руку.', 'The count asked who had made them. The boots were the talk of the evening. {n} held your arm all night.'} end
      near(a, -8); return {'Вы поскользнулись и увезли с собой скатерть. С графом, который за неё держался.', 'You slipped and took the tablecloth with you. And the count, who was holding on to it.'}
    end },
  { {'Купить новые · {m}', 'Buy new ones · {m}'}, function(h, a) near(a, 3); lift(kidOf(a), 5); return {'Ботинки жали, но сияли. {n} {понял|поняла}, как делаются знакомства, и это немного грустно.', 'The boots pinched but shone. {n} learned how acquaintances are made, which is a little sad.'} end, cost = price },
  { {'Остаться дома', 'Stay at home'}, function(h, a) near(a, -6); return {'Вечером {n} {принёс|принесла} вам пирожное в кармане. Помятое, но своё.', 'In the evening {n} brought you a cake in a pocket. Squashed, but from the heart.'} end, { mood = -6 } } }, KID end)
page('kn_night', function() return {'Окно второго этажа', 'A first-floor window'}, {'Телеграмма из пансиона: {n} {пропал|пропала} ночью вместе с простынёй. Утром звонят в дверь. На пороге простыня, в простыне {n}: «Я {соскучился|соскучилась}».', 'A telegram from the boarding school: {n} vanished in the night with a bedsheet. In the morning the doorbell rings. On the step is the sheet, and in it {n}: "I missed you."'}, {
  { {'Оставить дома насовсем', 'Keep them home for good'}, function(h, a) local k = kidOf(a); k.sch = nil; near(a, 18); return {'Директор прислал счёт за простыню и вздох облегчения.', 'The headmaster sent a bill for the sheet and a sigh of relief.'} end, { mood = 12 } },
  { {'Накормить и отвезти обратно', 'Feed them and take them back'}, function(h, a) near(a, -5); lift(kidOf(a), 2); return {'Ехали молча. На перроне {n} {сказал|сказала}: «Простыню оставь себе». Вы оставили.', 'You travelled in silence. On the platform {n} said: "Keep the sheet." You did.'} end, { stress = 6 } } }, KID end)
page('kn_gift', function() return {'Дарование', 'A gift'}, {'Учитель бежит за вами три квартала. У {g} талант. Он не знает, к чему, но стены трясутся.', 'A teacher has run after you for three blocks. {n} has a talent. He does not know what for, but the walls shake.'}, {
  { {'Оплатить занятия · {m}', 'Pay for lessons · {m}'}, function(h, a)
      local k = fit(kidOf(a)); local j = 1
      for i = 2, 6 do if k.st[i] > k.st[j] then j = i end end
      lift(k, j); lift(k, j)
      return {'Через полгода стены устояли, а талант окреп. Соседи теперь просят билеты.', 'In half a year the walls held and the talent grew. The neighbours now ask for tickets.'}
    end, cost = price },
  { {'Учить самому, по вечерам', 'Teach them yourself, evenings'}, function(h, a)
      local k = fit(kidOf(a)); local j = 1
      for i = 2, 6 do if k.st[i] > k.st[j] then j = i end end
      lift(k, j); near(a, 6)
      return {'Вы выучили больше, чем {n}. Но вместе, и это было главное.', 'You learned more than {n} did. But together, and that was the point.'}
    end, { energy = -16 } },
  { {'Пусть просто растёт', 'Let them simply grow'}, function(h, a) near(a, 3); return {'Талант обиделся и ушёл в свист. Зато какой свист.', 'The talent took offence and went into whistling. But what whistling.'} end } }, KID end)
page('kn_fight', function() return {'Синяк', 'A black eye'}, {'У {g} синяк, а у сына начальника полиции два. «Он сказал, что ты никто. Я {сказал|сказала}, что у тебя хотя бы есть я».', '{n} has a black eye, and the son of the police chief has two. "He said you are nobody. I said that at least you have me."'}, {
  { {'Молча приложить ложку', 'Press a cold spoon to it'}, function(h, a) near(a, 12); lift(kidOf(a), 1); return {'Ложка нагрелась, вы нет. Потом долго сидели рядом.', 'The spoon grew warm, you stayed cool. Then you sat side by side for a long time.'} end, { mood = 10 } },
  { {'Отвести извиняться', 'Take them to apologise'}, function(h, a) near(a, -6); lift(kidOf(a), 5); return {'{n} {извинился|извинилась} так вежливо, что начальник полиции встал.', '{n} apologised so politely that the police chief stood up.'} end, { fame = 3 } } }, KID end)
page('kn_talk', function() return {'«А мы богатые?»', '"Are we rich?"'}, {'{n} спрашивает за ужином: «А мы богатые или бедные?» Все перестали жевать. Вилка упала сама.', '{n} asks at dinner: "Are we rich or poor?" Everybody stopped chewing. A fork fell by itself.'}, {
  { {'Показать расходную книгу', 'Show the account book'}, function(h, a) lift(kidOf(a), 4); near(a, 4); return {'{n} {читал|читала} её два вечера и {нашёл|нашла} ошибку. В вашу пользу, к сожалению, уже прошлогоднюю.', '{n} read it for two evenings and found a mistake. In your favour, but sadly last year\'s.'} end },
  { {'«Мы весёлые»', '"We are merry"'}, function(h, a) near(a, 8); return {'Ответ приняли. Теперь {n} так и пишет в анкетах.', 'The answer was accepted. {n} now writes it on forms.'} end, { mood = 8 } } }, KID end)
page('kn_widow', function() return {'Две чашки', 'Two cups'}, {'Утром вы по привычке поставили две чашки. Дом, дети, счета и чужие недоделанные дела теперь на вас.', 'In the morning you put out two cups by habit. The house, the children, the bills and somebody else\'s unfinished business are yours now.'}, {
  { {'Выпить обе', 'Drink both'}, {'Чай был крепкий. Потом вы встали и пошли чинить крышу, потому что кто-то должен.', 'The tea was strong. Then you got up and went to mend the roof, because somebody had to.'}, { stress = -10, energy = 10 } },
  { {'Убрать вторую в буфет', 'Put the second one away'}, {'Она стоит за стеклом, ручкой к вам. Жизнь пошла дальше, немного боком.', 'It stands behind the glass, its handle towards you. Life went on, a little sideways.'}, { mood = 6 } } }, { quiet = true } end)
page('kn_far', function() return {'Наследник с вокзала', 'The heir from the station'}, {'Нотариус искал вас два года. Вы родня человеку, о котором не слышали. В руках у вас ключ, под ногами кот, и кот прилагается.', 'A notary spent two years looking for you. You are related to a person you never heard of. There is a key in your hand and a cat at your feet, and the cat comes with it.'}, {
  { {'Почесать кота', 'Scratch the cat'}, {'Кот принял вас в семью. Нотариус вычеркнул строчку «возражения».', 'The cat accepted you into the family. The notary crossed out the line "objections".'}, { mood = 14 } },
  { {'Спросить, каким был тот человек', 'Ask what that person was like'}, {'Нотариус снял очки. Рассказ вышел длиннее завещания и лучше.', 'The notary took off his glasses. The story was longer than the will, and better.'}, { mood = 6 } } }, { quiet = true } end)

-- The weeks of a family -------------------------------------------------------------------------------------------
-- What the family eats (meals from the larder), what else it takes (cents) and what the husband or wife brings home
local function costs(h, f, q)
  local units, cents, heads, baby = 0, 0, 0, false
  local tog = together(q)
  if tog then units, heads = 7, 1 end
  for _, k in ipairs(f.kids) do
    if not k.away then
      local a = kidAge(k)
      if k.sch ~= 3 then
        heads = heads + 1
        if a < 7 then units, cents = units + 3, cents + 20 elseif a < 16 then units, cents = units + 5, cents + 30 else units, cents = units + 3, cents + 10 end
      end
      if a < 3 then baby = true end
      if a <= 18 then cents = cents + (k.sch == 2 and PRICE.priv or k.sch == 3 and PRICE.board or 0) + (k.tut and PRICE.tut or 0) end
    end
  end
  local home = h.home
  if home and home.rent and heads > 0 then
    local t = S.st.towns[home.town]
    if Town.isOpen(t, home.plot) then cents = cents + Town.rentAt(t,home.plot) * min(heads, 4) // 5 end   -- a bigger room
  end
  local pay = 0
  if tog and not baby and q.work > 0 then
    local t = S.st.towns[q.town]
    if Town.isOpen(t, q.work) then pay = Town.wage(t, K.tier[tonumber(Town.at(t, q.work).tiers:sub(1, 1))].pay) end
  end
  local kp = 0
  for _, k in ipairs(f.kids) do kp = kp + kidWork(h, k) end
  return units, cents, pay, kp
end
Fam.costs = costs
local function household(h, f, q)
  local units, cents, pay = costs(h, f, q)
  if pay > 0 then earn(S.st.towns[q.town], q.work, pay) end
  for _, k in ipairs(f.kids) do if k.work then earn(S.st.towns[k.wt], k.work, kidWork(h, k)) end end
  if units == 0 and cents == 0 then f.bad = nil; return end
  local eat = min(units, max(0, h.stock - 2))
  h.stock = h.stock - eat
  local need = cents + (units - eat) * 10
  local paid = min(need, max(0, h.cash))
  S.pay('hero', { h.town, 'biz' }, paid, 'family')
  if paid >= need then f.bad = nil; return end
  local kids = false
  for _, k in ipairs(f.kids) do if not k.away then k.bond = max(0, k.bond - 3); kids = true end end
  if q then q.love = max(0, q.love - 3) end
  Hero.fx({ mood = -6 })
  f.bad = (f.bad or 0) + 1
  if kids then S.news({ 'Детям не хватило на еду и обувь.', 'There was not enough for the children\'s food and shoes.' }, 0) end
  -- nobody teaches on credit for long
  if f.bad >= 3 then
    local any = false
    for _, k in ipairs(f.kids) do if k.sch or k.tut then k.sch, k.tut, any = nil, nil, true end end
    if any then S.news({ 'Денег на няню и школу нет. Детей вернули домой вместе со счетами.', 'There is no money for the nanny and the school. The children came home together with the bills.' }, 0) end
    f.bad = nil
  end
end

-- the next generation: a grown child marries, children come, and each of them is met once at every age
local GK = { { 'first', 1, 3 }, { 'why', 4, 6 }, { 'summer', 7, 11 }, { 'glass', 8, 12 }, { 'ask', 14, 17 }, { 'grown', 18, 24 }, { 'tea', 2, 16 } }
local function later(f)
  local st = S.st
  if st.day < (f.kg or 0) then return false end
  f.gk = f.gk or {}
  local many = {}
  for _, g in ipairs(f.gk) do many[g.p] = (many[g.p] or 0) + 1 end
  for i, k in ipairs(f.kids) do
    local a = kidAge(k)
    if not k.wed and a >= 21 and a <= 40 and S.rnd(90) == 1 then
      if push('k_wed', { k = i, f = k.f }) then f.kg = st.day + 28; return true end
    elseif k.wed and st.day - k.wed > 280 and a <= 44 and (many[i] or 0) < 3 and #f.gk < 9 and S.rnd(110) == 1 then
      if push('gk_born', { k = i, r = i, f = S.rnd(2) == 1, i = S.rnd(12) }) then f.kg = st.day + 28; return true end
    end
  end
  if #f.gk == 0 or S.rnd(4) > 1 then return false end
  local can = {}
  for i, g in ipairs(f.gk) do
    local a = kidAge(g)
    for j, e in ipairs(GK) do if a >= e[2] and a <= e[3] and not (g.did or ''):find(j, 1, true) then can[#can + 1] = { i, j } end end
  end
  local e = can[1] and can[S.rnd(#can)]
  if not e then return false end
  local g = f.gk[e[1]]
  if not push('gk_' .. GK[e[2]][1], { g = e[1], r = g.p, f = g.f }) then return false end
  g.did = (g.did or '') .. e[2]
  f.kg = st.day + 50 + S.rnd(90)
  return true
end

local PAGES = { 1, 3, 5, 7, 9, 11, 13, 15, 18 }
local PART = { 'quarrel_money', 'quarrel_time', 'partner_ill', 'partner_offer', 'partner_day' }
local function week()
  local st, h = S.st, hero()
  if not h or h.dead then return end
  local f, q = F(), mate()
  -- somebody is gone
  if f.m and not q then
    f.m, f.want = nil, nil
    if h.sex ~= 2 then f.due = nil end
    local sc = st.scenes
    if sc then for i = #sc, 1, -1 do if sc[i].a.p then table.remove(sc, i) end end end
    push('kn_widow', {})
  end
  for n = 1, 2 do
    local key, p = 'k' .. n, kin(n)
    if p then f[key] = p.town
    elseif f[key] then
      push('kin_dead', { kin = n, f = n == 1, c = f[key] })
      f[key] = nil
      if not f.k1 and not f.k2 and f.hk and h.home and h.home.own then push('kin_house', { c = h.home.town }) end
    end
  end
  f.hk = h.home and h.home.kin and true or nil
  if not q and #f.kids == 0 and not f.k1 and not f.k2 then return end
  household(h, f, q)
  if q then
    -- closeness needs attention: an evening now and then keeps it, distance and silence wear it down
    local idle, away = st.day - (q.seen or 0), q.town ~= h.town
    if idle > 21 or (away and idle > 10) then q.love = max(0, q.love - (away and 3 or 2)) elseif q.mate >= 2 and q.love < 90 then q.love = q.love + 1 end
    if q.rel < 40 then q.rel = 40 end
    q.last = st.day
    local tog = together(q)
    if tog then q.home = h.home.plot end
    local a = { p = 1, f = q.f }
    if q.love <= 12 and push('leaving', a) then return end
    if q.mate == 2 and q.love >= 75 and not q.asked and tog and push('wedding', a) then q.asked = st.day; return end
    if q.asked and st.day - q.asked > 120 then q.asked = nil end
    -- once a month: a child on the way
    if st.day % 28 == 0 and f.want and not f.due and tog and q.love >= 50 and q.f ~= (h.sex == 2) and #f.kids < 6
      and (q.f and q.age or Hero.age()) < 45 and S.rnd(4) == 1 then
      f.due, f.want = st.day + 250 + S.rnd(25), nil
      push('expecting', a)
    end
  end
  if f.due and st.day >= f.due and (not q or together(q)) and push('born', { f = S.rnd(2) == 1, i = S.rnd(12) }) then f.due = nil; return end
  -- the children are at home: nothing of theirs happens before the eyes of one who is away, in prison or at the front
  if Hero.held(h) or h.home and not homeHere() then return end
  for i, k in ipairs(f.kids) do
    local a = kidAge(k)
    for _, at in ipairs(PAGES) do
      if a >= at and k.done < at and not k.away then
        if a > at + 1 then k.done = at
        elseif push('k' .. at, { k = i, f = k.f }) then k.done = at; return
        else break end
      end
    end
  end
  if not free() then return end
  -- the pages of upbringing have a clock of their own
  if #f.kids > 0 and st.day >= (f.kn or 0) and S.rnd(3) == 1 then
    local can = {}
    for i, k in ipairs(f.kids) do
      local a = kidAge(k)
      if not k.away then
        if k.sch == 2 then can[#can + 1] = { 'kn_snob', i, 26 * RATE } elseif k.sch == 3 then can[#can + 1] = { 'kn_night', i } end
        if a >= 8 and a <= 16 then can[#can + 1] = { 'kn_gift', i, 20 * RATE }; can[#can + 1] = { 'kn_fight', i }; can[#can + 1] = { 'kn_talk', i } end
      end
    end
    local e = can[1] and can[S.rnd(#can)]
    if e and e[1] ~= f.lastKn and push(e[1], { k = e[2], f = f.kids[e[2]].f, v = e[3] }) then f.lastKn, f.kn = e[1], st.day + 70 + S.rnd(90); return end
  end
  if later(f) then return end
  if st.day < f.gap then return end
  local can = {}
  if together(q) then for _, s in ipairs(PART) do can[#can + 1] = { s, { p = 1, f = q.f } } end end
  for i, k in ipairs(f.kids) do
    if k.away and kidAge(k) >= 18 then can[#can + 1] = { (k.bond >= 60 and h.cash < 40 * RATE) and 'k_help' or 'k_letter', { k = i, f = k.f } } end
  end
  if not (h.home and h.home.kin) then
    for n = 1, 2 do
      local p = kin(n)
      if p and not p.sick then
        local r = S.hash(st.seed, st.day, n) % 4
        can[#can + 1] = { p.age >= 62 and r < 2 and 'kin_ill' or r % 2 == 1 and 'kin_parcel' or 'kin_help', { kin = n, f = n == 1, c = p.town } }
      end
    end
  end
  if #can > 0 and S.rnd(3) == 1 then
    local e = can[S.rnd(#can)]
    local key=e[1]..(e[2].kin or e[2].k or '')
    if e[1]~=f.last and S.fresh(key,3) then
      S.fresh(key,0,true)
      local bills=e[1]=='kin_ill' and S.Household.bills(kin(e[2].kin))
      if bills or push(e[1],e[2]) then f.last,f.gap=e[1],st.day+26+S.rnd(24) end
    end
  end
end
S.on('week', week)

-- a year of a child: what school and a close home add
S.on('year', function()
  local f = S.st.fam
  if not f or hero().dead then return end
  for _, k in ipairs(f.kids) do
    fit(k)
    local a = kidAge(k)
    if a >= 6 and a <= 18 and not k.away then
      local function d(n, j) if S.rnd(100) <= n then lift(k, j) end end
      if k.sch == 2 then d(48, 4); d(40, 5) elseif k.sch == 3 then d(45, 4); d(45, 2); k.bond = max(0, k.bond - 4) elseif (k.edu or 1) >= 2 then d(22, 4) end
      if k.tut then d(60, 4) end
      if k.bond >= 70 then d(18, S.rnd(6)) end
    end
    if k.sch and a > 17 then k.sch = nil end
    if k.tut and a > 18 then k.tut = nil end
  end
end)
-- a parent who was not cured does not see the next year; a husband or a wife does not go off to look for work
local year0 = P.year
P.year = function()
  local st = S.st
  for _, p in ipairs(st.hero.pp) do
    if p.sick and p.kin then p.age = 250 end
    if p.mate and p.mate >= 2 and p.work == 0 then p.work = workPlot(st.towns[p.town], p.n + st.day) end
  end
  return year0()
end

-- Who goes on -----------------------------------------------------------------------------------------------------
-- children from the age of one, the eldest first; then the one who shared the house; a person with nobody leaves
-- everything to a stranger of the same blood
function Fam.heirs()
  local f, out = F(), {}
  for i, k in ipairs(f.kids) do if kidAge(k) >= 1 then out[#out + 1] = i end end
  table.sort(out, function(a, b) return f.kids[a].b < f.kids[b].b end)
  local q = mate()
  if q and q.mate >= 2 and q.age < 82 then out[#out + 1] = 'sp' end
  if #out == 0 then out[1] = 'far' end
  return out
end
local function distant()
  local st = S.st
  local r = S.hash(st.seed, st.hero.dead and st.hero.dead.day or st.day, 71)
  local d = { f = r % 2 == 0, n = r // 2 % 12 + 1, age = 18 + r // 24 % 12, st = {} }
  for j = 1, 6 do d.st[j] = 2 + S.hash(r, j, 9) % 5 end
  return d
end
-- the family name, with the Russian ending of a woman or a man
local function surname(name, fem)
  local s = P.last(name)
  if S.ru then
    local base = s:gsub('а$', '')
    if base:match('ов$') or base:match('ев$') or base:match('ёв$') or base:match('ин$') then s = fem and base .. 'а' or base end
    local adj = s:match('^(.*)ский$') or s:match('^(.*)ская$')
    if adj then s = adj .. (fem and 'ская' or 'ский') end
  elseif S.lang == 'pl' then
    local adj = s:match('^(.*[sc]k)[ia]$')
    if adj then s = adj .. (fem and 'a' or 'i') end
  end
  return s
end
-- a son or a daughter with a family of their own goes on: the husband or wife is beside them, the grandchildren are
-- the children now
local function married(h, k, i, gk, fam)
  local st = S.st
  local town = st.towns[h.town]
  local r = S.hash(st.seed, k.wed, 23)
  local q = { f = not k.f, n = r % 12 + 1, s = h.s, age = clamp(h.age0 - 3 + r // 12 % 7, 18, 60), town = h.town, rel = 80, met = k.wed, last = st.day,
    lent = 0, home = h.home and h.home.plot or 0, work = workPlot(town, r), mate = 3, love = 70, seen = st.day }
  table.insert(h.pp, 1, q)
  while #h.pp > P.MAX() do table.remove(h.pp) end
  fam.m = true
  for _, g in ipairs(gk) do
    if g.p == i then
      local a = kidAge(g)
      fam.kids[#fam.kids + 1] = { n = g.n, f = g.f, b = g.b, bond = max(40, g.bond or 50), done = a, edu = a >= 7 and 2 or 1, lv = g.lv, away = a >= 21 or nil }
    end
  end
end
function Fam.continueAs(i)
  local st, old, f = S.st, S.st.hero, F()
  if not old.dead then return false end
  local q = mate()
  local k = type(i) == 'number' and f.kids[i] or nil
  local far = i == 'far' and distant() or nil
  if not (k or far or i == 'sp' and q) then return false end
  local share,total=S.Household.share(i)
  -- a small child grows up first: the years pass
  local years = 0
  if k then fit(k); years = max(0, 16 - kidAge(k)); st.day = st.day + years * 336 end
  local who = k or far or q
  local age = k and kidAge(k) or who.age
  local fem = who.f and true or false
  -- the home stays; a room in the grandparents' house is paid for from now on
  local home = old.home
  if home and not Town.isOpen(st.towns[home.town], home.plot) then home = nil end
  if home and home.kin then home = { town = home.town, plot = home.plot, rent = true, owe = 0 } end
  local town = home and home.town or old.town
  local h = { town = town, age0 = age, day0 = st.day, cash = old.cash, bank = old.bank, health = 100, energy = 100, food = 80, mood = 50, clean = 70,
    stock = old.stock, edu = 1, learnt = 0, skill = 5, did = {}, tried = {}, pp = {}, seen = old.seen or {}, shifts = 0, hurt = {},
    sex = fem and 2 or 1, n = who.n, s = old.s or old.fam or 1, fam = old.fam, traits = {}, home = home, born = town, things = old.things, fame = old.fame }
  h.seen[town] = true
  if old.name then tmp.f, tmp.n = fem, who.n; h.name = P.join(first(tmp), surname(old.name, fem)) end
  local sibs = {}
  if k then
    h.look, h.stats = lookOf(k), k.st
    h.edu = clamp((k.edu or 1) - 1, 0, 3)
    h.skill = clamp((k.lv or 5) + max(0, age - 18) * 2, 5, 60)
    if q and q.mate >= 2 and q.age + years < 80 then
      q.age, q.kin, q.rel, q.last = q.age + years, q.f and 1 or 2, 80, st.day
      q.mate, q.love, q.seen, q.eve, q.gift, q.asked = nil, nil, nil, nil, nil, nil
      h.pp[1] = q
    end
    for j, o in ipairs(f.kids) do
      if j ~= i then
        local p = { f = o.f, n = o.n, s = h.s, age = kidAge(o), town = town, rel = clamp(40 + o.bond // 3, 40, 80), met = st.day, lent = 0, home = home and home.plot or 0, work = 0, look = lookOf(o) }
        p.sibling=true
        p.contest=old.testament and (old.testament[j] or 0)<(old.testament[i] or 0) or nil
        h.pp[#h.pp + 1] = p
        if p.age >= 16 then sibs[#sibs + 1] = p end
      end
    end
  elseif far then
    h.look, h.stats = S.Face.random(h.sex, far.n * 131 + far.age), far.st
    h.skill = 10 + (age - 18) * 2
  else
    h.look, h.stats, h.s = lookOfPerson(q), mateStats(q), q.s or h.s
    h.name = nil
    h.skill = clamp(10 + (age - 18), 10, 50)
    for _, p in ipairs(old.pp) do if p ~= q and not p.kin then p.rel = max(10, p.rel * 8 // 10); h.pp[#h.pp + 1] = p end end
  end
  S.Legacy.bequeath(old,h,years)
  S.Archive.inherit(old,h)
  st.mil=nil -- personal service, medals and injuries belong to the late hero
  for _,p in ipairs(h.pp) do
    -- lessons and personal loans were between him and the late hero
    p.course,p.grad,p.lessons,p.discuss,p.trade,p.lent=nil,nil,nil,nil,nil,0
    for n=#(p.mem or {}),1,-1 do if p.mem[n].k=='guide' then table.remove(p.mem,n) end end
  end
  h.accounts,h.booksFrom={},st.day
  st.hero = h
  S.Bio.init(st)
  if h.health > Hero.top() then h.health = Hero.top() end
  -- the estate: the houses and the money stay in the family, less the death duty; personal loans and the post are gone
  local duty = k and 20 or far and 50 or 10
  S.pay('hero', { town, 'gov' }, h.cash // 100 * duty, 'estate')
  S.pay('bank', { town, 'gov' }, h.bank // 100 * duty, 'estate')
  S.Household.split(h,town,share,total)
  if k and (k.cash or 0) > 0 then S.pay('world', 'hero', k.cash, 'estate') end
  st.fam = { kids = i == 'sp' and f.kids or {}, gk = i == 'sp' and f.gk or nil, gap = st.day + 30, gen = f.gen + (i == 'sp' and 0 or 1),
    due = i == 'sp' and fem and f.due or nil } -- the child she carries will be born
  if k and k.wed then married(h, k, i, f.gk or {}, st.fam) end
  st.scenes = {}
  S.news({ 'Новая глава: вам {1}. Жизнь продолжается.', 'A new chapter: you are {1}. Life goes on.' }, 0, age)
  if years > 0 then S.news({ 'Прошло лет: {1}.', 'Years passed: {1}.' }, 0, years) end
  if S.Story then S.Story.start(i == 'sp' and 'widowed' or far and 'distant' or st.fam.gen > 2 and 'line' or 'legacy', town) end
  if i == 'sp' then push('kn_widow', {}) elseif far then push('kn_far', {}) end
  if S.Map then S.Map.center, S.Map.sel, S.Map.trace, S.Map.pin = nil, nil, nil, nil end
  S.fire('begin')
  S.Pulse.inherit(old,h,k,far,sibs)
  S.save()
  U.home('hero')
  return true
end

-- The screens -----------------------------------------------------------------------------------------------------
local ST = { {'встречаетесь','dating'}, {'живёте вместе','living together'}, {'в браке','married'} }
local EDU = { {'учится дома','taught at home'}, {'ходит в школу','goes to school'}, {'училище','college'}, {'университет','university'} }
local GROWN = { {'без школы','no school'}, {'школа','school'}, {'училище','college'}, {'университет','university'} }
local function learning(k)
  if k.sch and kidAge(k) <= 17 and not k.away then return k.sch == 2 and L('частная школа', 'a private school') or L('пансион', 'a boarding school') end
  return T((k.away or kidAge(k) >= 18) and GROWN[k.edu or 1] or EDU[k.edu or 1])
end
local function bar(g, x, y, w, v)
  g:rect(x, y, w, 12)
  v = (w - 4) * clamp(v, 0, 100) // 100
  if v > 0 then U.fill(x + 2, y + 2, v, 8) end
end
local function years(n) return S.F(L('{1} л.', 'aged {1}'), n) end
local function wkly(c) return S.money(c) .. L(' в нед.', ' a week') end

local function mateButtons(b, h, f, q)
  local st = S.st
  local here = q.town == h.town
  local far = not here and P.name(q) .. L(' живёт в городе ', ' lives in ') .. Town.name(st.towns[q.town]) .. '.'
  b[#b + 1] = { 'b', L('Вечер вдвоём', 'Evening together'), function()
    S.pay('hero', { h.town, 'biz' }, 3 * RATE, 'family')
    st.min = st.min + 120
    q.eve, q.seen, q.last = st.day, st.day, st.day
    q.love = clamp(q.love + 5, 0, 100)
    Hero.fx({ mood = 13 })
    S.note(L('Хороший вечер. Близость +5.', 'A good evening. Closeness +5.'))
  end, S.span(120) .. ' · ' .. S.money(3 * RATE), far or q.eve == st.day and L('Сегодня вы уже провели вечер вместе.', 'You have already spent this evening together.') or spendTime(120) or short(3 * RATE) or nil }
  local t = Hero.town()
  b[#b + 1] = { 'b', here and L('Подарок', 'A present') or L('Письмо с подарком', 'A letter and a present'), function()
    S.pay('hero', { h.town, 'biz' }, 8 * RATE, 'family')
    q.gift, q.seen = st.day, st.day
    q.love = clamp(q.love + 8, 0, 100)
    S.note(L('Близость +8.', 'Closeness +8.'))
  end, S.money(8 * RATE), Hero.held(h) or (q.gift or -9) > st.day - 7 and L('Подарок уже был на этой неделе.', 'There was a present this week already.')
    or not (Town.has(t, 'goods') or Town.has(t, 'food')) and L('В этом городе такого нет.', 'There is no such place in this town.') or short(8 * RATE) or nil }
  if q.mate == 1 then
    b[#b + 1] = { 'b', L('Жить вместе', 'Live together'), function()
      q.mate, q.love, q.home = 2, clamp(q.love + 6, 0, 100), h.home.plot
      S.news({ '{1} {2}: теперь живём вместе.', '{1} {2}: we live together now.' }, 0, P.pairs(q))
    end, nil, not (here and homeHere()) and L('Нужно жильё в одном городе.', 'You need a home in the same town.') or q.love < 60 and L('Рано: нужна близость 60.', 'Too early: closeness 60 is needed.') or nil }
  else
    if not here and homeHere() then
      b[#b + 1] = { 'b', L('Позвать переехать сюда', 'Ask to move here'), function()
        S.pay('hero', { h.town, 'biz' }, 15 * RATE, 'family')
        q.town, q.home, q.work = h.town, h.home.plot, workPlot(t, q.n + st.day)
        q.love, q.seen = q.love - 5, st.day
        S.news({ 'Семья переехала в город {1}.', 'The family moved to {1}.' }, 0, Town.pair(t))
      end, S.money(15 * RATE), q.love < 50 and L('Нужна близость 50.', 'Closeness 50 is needed.') or short(15 * RATE) or nil }
    end
    if q.f ~= (h.sex == 2) then
      b[#b + 1] = { 'b', f.due and L('Ждём ребёнка', 'Expecting a child') or f.want and L('Хотим ребёнка: да', 'Want a child: yes') or L('Хотим ребёнка: нет', 'Want a child: no'), function()
        if f.due then S.note(L('Осталось недель: ', 'Weeks left: ') .. max(1, (f.due - st.day) // 7)) else f.want = not f.want or nil end
      end }
    end
  end
  b[#b + 1] = { 'b', L('Расстаться', 'Part'), function() U.ask(L('Расстаться?', 'Part?'), L('Вернуть это будет нельзя. Дети останутся с вами.', 'This cannot be undone. The children stay with you.'), L('Расстаться', 'Part'), function() leave({ '{1} {2}: расстались.', '{1} {2}: you parted.' }) end) end }
end

-- one page of the family: the tree on top (scr.tree draws it), then what is done with them
scr.family = function()
  local st, h, f = S.st, hero(), F()
  local q = mate()
  local b = scr.tree()
  table.insert(b,2,{'g',{L('Наследие','Legacy'),U.link('legacy')},{L('Завещание','Will'),U.link('testament')}})
  b[1] = { 'h', L('Семья', 'Family') .. (f.gen > 1 and ' · ' .. L('поколение ', 'generation ') .. f.gen or '') }
  if q then
    b[#b + 1] = { 'bar', P.name(q) .. L(': близость', ': closeness'), q.love }
    mateButtons(b, h, f, q)
  else
    b[#b + 1] = { 't', L('Пары пока нет. Когда близость достигнет 45, на странице человека появится «Позвать на свидание».', 'No partner yet. Once closeness reaches 45, a person\'s page shows "Ask out".') }
    b[#b + 1] = { 'b', L('Люди', 'People'), U.link('people') }
  end
  -- children past the fifth do not fit in the tree
  for i = 6, #f.kids do
    local k = f.kids[i]
    b[#b + 1] = { 'b', kidName(k) .. ', ' .. kidAge(k), function() U.go('kid', i) end, k.away and L('живёт отдельно', 'lives apart') or L('дома', 'at home') }
  end
  local units, cents, pay, kp = costs(h, f, q)
  if units + cents + pay + kp > 0 then
    b[#b + 1] = { 's', S.F(L('На семью уходит {1} в неделю и еды на {2} дн. из запаса.', 'The family costs {1} a week and {2} days of food from the larder.'), S.money(cents), (units + 1) // 2) }
    if pay + kp > 0 then
      local parts = {}
      if pay > 0 then parts[1] = S.F('{1} — {2}', first(q), S.money(netOf(S.st.towns[q.town], pay))) end
      for _, k in ipairs(f.kids) do if k.work then parts[#parts + 1] = S.F('{1} — {2}', T(kidPair(k)), S.money(netOf(S.st.towns[k.wt], kidWork(h, k)))) end end
      b[#b + 1] = { 's', L('Кошелёк у семьи общий: всё заработанное складывается в ваши деньги, и тратить их может каждый. В неделю после налогов приносят: ', 'The family has one purse: everything earned goes into your money, and anyone may spend it. A week, after taxes, they bring: ')
        .. table.concat(parts, ', ') .. '.' }
    end
    if f.kids[1] then b[#b + 1] = { 's', L('Дети, которые уехали из дома, живут на свои.', 'Children who have left home live on their own money.') } end
  end
  local t = Hero.town()
  if Town.has(t, 'heal2') and #f.kids < 5 and homeHere() and (h.home.own or q and q.mate >= 2) then
    b[#b + 1] = { 'b', L('Взять ребёнка из приюта', 'Adopt a child'), function()
      f.adopt = st.day
      local fem = S.rnd(2) == 1
      push('adopt', { nm = freeName(fem, S.rnd(12)), f = fem, m = 3 + S.rnd(6) })
    end, S.money(25 * RATE), Hero.held(h) or f.adopt and st.day - f.adopt < 30 and L('В приют зовут не чаще раза в месяц.', 'The orphanage sees you once a month.') or nil }
  end
  return b
end
U.dealsMore[#U.dealsMore + 1] = { {'Семья', 'Family'}, 'family' }


-- A child: the face, the closeness, the six qualities, and what the two of you can do today
scr.kid = function(i)
  local st, h, f = S.st, hero(), F()
  local k = f.kids[i]
  if not k then return { { 'h', L('Семья', 'Family') } } end
  fit(k)
  local a = kidAge(k)
  local b = { { 'h', kidName(k) .. ', ' .. a },
    { 's', (k.f and L('родилась ', 'born ') or L('родился ', 'born ')) .. S.dmy(k.b) },
    { 'img', 134, function(g, x, y)
      U.round(x, y, 116, 128)
      S.Face.draw(g, x + 4, y + 6, 1.08, lookOf(k), a, k.bond >= 60 and 1 or k.bond < 25 and 2 or nil)
      U.text(x + 128, y + 4, L('Близость ', 'Closeness ') .. k.bond .. '/100', 18)
      bar(g, x + 128, y + 28, 320, k.bond)
      local s = a < 7 and L('Пока всё учение: ложка, лестница, слова.', 'For now the lessons are a spoon, stairs and words.') or L('Учёба: ', 'Education: ') .. learning(k) .. '.'
      if k.lv then s = s .. ' ' .. L('Учится вашему делу: ', 'Learning your trade: ') .. k.lv .. '/100.' end
      local lines = U.wrap(s, 17, 318)
      for n = 1, min(#lines, 4) do U.text(x + 128, y + 48 + (n - 1) * 21, lines[n], 17) end
    end },
    { 's', L('Характер: ', 'Character: ') .. T(CHS[k.ch]) },
    { 'img', 84, function(g, x, y)
      for j = 1, 6 do
        local sx, sy = x + (j - 1) % 2 * 232, y + (j - 1) // 2 * 26
        U.text(sx, sy, T(Hero.STATS[j][1]), 16)
        g:rect(sx + 138, sy + 5, 62, 10)
        U.fill(sx + 140, sy + 7, 58 * k.st[j] // 7, 6)
        U.bold(sx + 206, sy, tostring(k.st[j]), 16)
      end
    end } }
  if not k.away and a<18 then
    b[#b+1]={'b',L('Воспитание','Parenting'),function() U.go('parenting',i) end,S.Household.style(k)}
  end
  if k.wed then
    local names = {}
    for _, g in ipairs(f.gk or {}) do if g.p == i then names[#names + 1] = kidName(g) .. ', ' .. kidAge(g) end end
    b[#b + 1] = { 's', (k.f and L('Замужем', 'Married') or L('Женат', 'Married')) .. (names[1] and L('. Дети: ', '. Children: ') .. table.concat(names, '; ') or '') .. '.' }
  end
  if k.away then
    b[#b + 1] = { 'b', L('Написать письмо', 'Write a letter'), function()
      S.pay('hero', { h.town, 'gov' }, 3, 'family')
      st.min = st.min + 30
      k.mail, k.bond = st.day, clamp(k.bond + 4, 0, 100)
      S.note(L('Близость +4.', 'Closeness +4.'))
    end, S.span(30) .. ' · ' .. S.money(3), (k.mail or -9) > st.day - 7 and L('Письмо уже в пути.', 'A letter is already on its way.')
      or not Town.has(Hero.town(), 'mail') and L('В этом городе такого нет.', 'There is no such place in this town.') or spendTime(30) or short(3) or nil }
    if a >= 18 then
      local sum = clamp(h.cash // 10, 10 * RATE, 50000 * RATE)
      b[#b + 1] = { 'b', L('Послать денег', 'Send money'), function()
        S.pay('hero', 'world', sum, 'family')
        k.cash, k.sent, k.bond = (k.cash or 0) + sum, st.day, min(100, k.bond + 7)
        S.note(kidName(k) .. ': ' .. L('перевод получен, ', 'the money has arrived, ') .. S.money(sum) .. L('. Эти деньги останутся в семье.', '. It stays in the family.'))
      end, S.money(sum), (k.sent or -99) > st.day - 60 and kidName(k) .. ': ' .. L('деньги уже были недавно. Избалуете.', 'there was money not long ago. You will spoil them.') or short(sum) or nil }
      b[#b + 1] = { 'r', L('Свои деньги', 'Own savings'), S.money(k.cash or 0) }
    end
  elseif k.sch ~= 3 then
    local function with(mins, en, fn)
      return function() st.min = st.min + mins; k.day = st.day; Hero.fx({ energy = -en }); fn() end,
        not (homeHere() or not h.home) and L('Дети дома, а вы в дороге.', 'The children are at home and you are away.')
        or k.day == st.day and L('На сегодня хватит: спать пора.', 'Enough for today: bedtime.')
        or h.energy < en + 5 and L('Не хватает бодрости.', 'Not enough energy.') or spendTime(mins) or nil
    end
    local fn, no = with(60, 4, function()
      k.bond = clamp(k.bond + 4, 0, 100)
      Hero.fx({ mood = 10 })
      local j = S.rnd(6)
      local up = S.rnd(14) == 1 and lift(k, j)
      S.note(L('Близость +4.', 'Closeness +4.') .. (up and ' ' .. T(Hero.STATS[j][1]) .. ' +1.' or ''))
    end)
    b[#b + 1] = { 'b', a < 10 and L('Играть', 'Play') or L('Погулять и поговорить', 'Walk and talk'), fn, S.span(60), no }
    if a >= 8 then
      fn, no = with(120, 10, function()
        k.lv = min(max(5, h.skill * 7 // 10), (k.lv or 0) + 1)
        k.bond = clamp(k.bond + 2, 0, 100)
        S.note(L('Умение', 'Skill') .. ': ' .. k.lv .. '/100')
      end)
      b[#b + 1] = { 'b', L('Учить своему ремеслу', 'Teach your craft'), fn, S.span(120), no }
    end
  end
  if not k.away then b[#b + 1] = { 'b', L('Воспитание и учёба', 'Upbringing and study'), function() U.go('upbring', i) end } end
  b[#b + 1] = { 's', L('Если ваша жизнь закончится, можно продолжить за этого человека.', 'If your life ends, you can go on as this person.') }
  return b
end

scr.upbring = function(i)
  local h, f = hero(), F()
  local k = f.kids[i]
  if not k then return { { 'h', L('Семья', 'Family') } } end
  local a = kidAge(k)
  local _, cents = costs(h, f, mate())
  local name = kidName(k)
  local function school(s)
    return function()
      local t = h.home and S.st.towns[h.home.town] or Hero.town()
      local cost = s == 2 and PRICE.priv or s == 3 and PRICE.board or 0
      local no = (a < 7 and L('в школу берут с семи лет.', 'school starts at seven.')) or (a > 17 and L('школьные годы прошли.', 'the school years are over.'))
        or (s < 3 and not Town.has(t, 'study1') and L('дома нет школы. Остаётся пансион.', 'there is no school at home. Only a boarding school is left.'))
      if no then S.note(name .. ': ' .. no); return end
      if cost > 0 and h.cash < cost * 4 then S.note(short(cost * 4)); return end
      k.sch, k.edu = s > 1 and s or nil, max(k.edu or 1, 2)
      S.note(name .. ': ' .. (s == 3 and L('уехал чемодан, в нём ребёнок и варенье. Домой по праздникам.', 'a suitcase has left, with a child and some jam. Home on holidays.')
        or s == 2 and L('форма с гербом, герб с гусем. За гуся доплата.', 'a uniform with a crest, the crest has a goose. The goose is extra.')
        or L('обычная школа, зато до неё бегом пять минут.', 'the common school, but it is a five-minute run.')))
    end
  end
  local b = { { 'h', L('Воспитание: ', 'Upbringing: ') .. name }, { 's', L('на детей уходит ', 'the children cost ') .. wkly(cents) },
    { 'gap', 6 }, { 't', L('Школа с 7 до 17 лет', 'School, ages 7 to 17') },
    { 'b', L('Обычная', 'Common'), school(1), L('бесплатно', 'free') }, { 'b', L('Частная', 'Private'), school(2), wkly(PRICE.priv) }, { 'b', L('Пансион', 'Boarding'), school(3), wkly(PRICE.board) },
    { 's', S.F(L('Сейчас: {1}.', 'Now: {1}.'), a < 7 and L('ещё рано', 'too early yet') or learning(k)) .. ' ' .. L('Частная: ум и обаяние. Пансион: ум и стойкость, но без вас близость тает.', 'Private: intellect and charm. Boarding: intellect and endurance, but closeness melts without you.') },
    { 'gap', 6 }, { 't', L('Репетитор с 6 до 18 лет', 'A tutor, ages 6 to 18') },
    { 'b', k.tut and L('Отказать репетитору', 'Dismiss the tutor') or L('Нанять репетитора', 'Hire a tutor'), function()
      if not k.tut and (a < 6 or a > 18) then S.note(name .. ': ' .. L('репетитор нужен с шести до восемнадцати.', 'a tutor is for ages six to eighteen.')); return end
      if not k.tut and h.cash < PRICE.tut * 2 then S.note(short(PRICE.tut * 2)); return end
      k.tut = not k.tut or nil
      S.note(name .. ': ' .. (k.tut and L('репетитор строг и ест печенье.', 'the tutor is strict and eats the biscuits.') or L('репетитор уволен, печенье цело.', 'the tutor is gone, the biscuits are safe.')))
    end, wkly(PRICE.tut) } }
  return b
end

-- The family tree: the parents, you and the one beside you, the children under one line
local function cell(g, x, y, w, h, a, b, fn)
  if fn then U.round(x, y, w, h); U.hit(x, y, w, h, fn) else g:rect(x, y, w, h) end
  U.bold(x + 5, y + 3, a, 17)
  if b then U.text(x + 5, y + 24, b, 15) end
end
scr.tree = function()
  local h, f = hero(), F()
  local q = mate()
  local up = {}
  for n = 1, 2 do up[#up + 1] = kin(n) end
  local kids = f.kids
  local n = min(5, #kids)
  local b = { { 'h', L('Семейное древо', 'The family tree') .. (f.gen > 1 and ' · ' .. L('поколение ', 'generation ') .. f.gen or '') },
    { 'img', (up[1] and 80 or 0) + 56 + (n > 0 and 100 or 0), function(g, _, y)
      local mid = 118
      if up[1] then
        local w = 464 // #up
        U.text(14, y, L('Родители', 'Parents'), 16); y = y + 22
        for i, p in ipairs(up) do
          local x = 8 + (i - 1) * w
          cell(g, x, y, w - 18, 46, P.name(p), years(p.age))
          if i < #up then g:line(x + w - 18, y + 23, x + w, y + 23) end
        end
        mid = 8 + (#up - 1) * w + (w - 18) // 2
        g:line(mid, y + 46, mid, y + 58); y = y + 58
      end
      -- you and the one beside you, joined by a double line
      g:line(mid, y, 118, y); g:line(118, y, 118, y + 4); y = y + 4
      cell(g, 8, y, 220, 48, Hero.name(h), years(Hero.age()) .. L(' · вы', ' · you'))
      if q then
        cell(g, 252, y, 220, 48, P.name(q), years(q.age) .. ' · ' .. (q.mate < 3 and T(ST[q.mate]) or q.f and L('жена', 'wife') or L('муж', 'husband')), function() U.go('person', q) end)
        g:line(228, y + 21, 252, y + 21); g:line(228, y + 27, 252, y + 27)
      else U.text(256, y + 14, L('пары нет', 'no partner'), 17) end
      y = y + 48
      if n == 0 then return end
      -- the children hang from one line under the two
      local w = 464 // n
      local from = q and 240 or 118
      g:line(from, y, from, y + 12); g:line(8 + w // 2 - 4, y + 12, 8 + (n - 1) * w + w // 2 - 4, y + 12)
      y = y + 12
      for i = 1, n do
        local k, x = kids[i], 8 + (i - 1) * w
        local cx = x + w // 2 - 4
        g:line(cx, y, cx, y + 8)
        cell(g, x, y + 8, w - 8, n <= 3 and 66 or 48, kidName(k), years(kidAge(k)), function() U.go('kid', i) end)
        if n <= 3 then U.text(x + 5, y + 52, kidAge(k) < 7 and L('дома', 'at home') or learning(k), 14) end
      end
    end } }
  S.Pulse.tree(b,h)
  if f.gk and f.gk[1] then
    local names = {}
    for _, g in ipairs(f.gk) do names[#names + 1] = kidName(g) .. ', ' .. kidAge(g) end
    b[#b + 1] = { 's', L('Внуки: ', 'Grandchildren: ') .. table.concat(names, '; ') .. '.' }
  end
  if #kids > 5 then b[#b + 1] = { 's', L('Ещё детей: ', 'More children: ') .. (#kids - 5) .. L(', они ниже.', ', listed below.') } end
  if n == 0 then
    b[#b + 1] = { 't', q and L('Детей пока нет. В «Семье» есть кнопка «Хотим ребёнка». Или приют, если город большой.', 'No children yet. Family has a Want a child button. Or the orphanage, in a big town.')
      or L('Древо растёт от свадьбы: с тем, кто вам близок, можно съехаться и пожениться.', 'The tree grows from a wedding: you may move in and marry somebody close.') }
  end
  return b
end

-- Who goes on: the life is over, the family is not
U.bare.heir = true
scr.heir = function()
  local st, h, f = S.st, hero(), F()
  local b = { { 'h', L('Кто продолжит', 'Who goes on') },
    { 't', L('Дом, дела, вещи и большая часть денег останутся семье. Личные займы и должность уйдут, долг семьи и займы под залог останутся. За ребёнка до 16 лет пройдут годы.',
      'The house, the firms, the things and most of the money stay in the family. Personal loans and office go; a family debt and loans with a pledge stay. For a child under 16 years will pass.') }, { 'gap', 6 } }
  if not h.dead then return b end
  local q = mate()
  for _, i in ipairs(Fam.heirs()) do
    local k = type(i) == 'number' and f.kids[i] or nil
    local far = i == 'far' and distant() or nil
    local stt = k and fit(k).st or far and far.st or mateStats(q)
    local age = k and kidAge(k) or far and far.age or q.age
    local name
    if k then name = kidName(k) elseif far then tmp.f, tmp.n = far.f, far.n; name = first(tmp) else name = P.name(q) end
    local o = { 1, 2, 3, 4, 5, 6 }
    table.sort(o, function(x, z) if stt[x] == stt[z] then return x < z end return stt[x] > stt[z] end)
    if h.testament then
      local part,total=S.Household.share(i)
      b[#b+1]={'r',L('Доля денег после налога','After-tax share'),part..'/'..total}
    end
    local function sn(j) return T(Hero.STATS[j][1]) end
    b[#b + 1] = { 'img', 116, function(g, x, y)
      U.round(x, y, 448, 108)
      U.hit(x, y, 448, 108, function() Fam.continueAs(i) end)
      U.bold(x + 12, y + 7, name .. ', ' .. age, 21)
      U.text(x + 290, y + 10, k and (k.f and L('дочь', 'daughter') or L('сын', 'son')) or far and L('дальняя родня', 'distant kin') or q.f and L('жена', 'wife') or L('муж', 'husband'), 17)
      U.text(x + 12, y + 35, k and (age < 7 and L('дома', 'at home') or learning(k)) or far and L('приедет на вокзал с одним чемоданом', 'will arrive with a single suitcase') or L('дом, дети и память', 'the house, the children, the memory'), 17)
      U.text(x + 12, y + 58, sn(o[1]) .. ' ' .. stt[o[1]] .. ' · ' .. sn(o[2]) .. ' ' .. stt[o[2]] .. ' · ' .. L('слабее всего ', 'weakest ') .. S.lower(sn(o[6])) .. ' ' .. stt[o[6]], 16)
      U.text(x + 12, y + 81, k and T(CHS[k.ch]) .. ((k.cash or 0) > 0 and L(' · своих денег ', ' · own money ') .. S.money(k.cash) or '') or far and L('получит половину денег', 'gets half of the money') or L('дети останутся с вами', 'the children stay with you'), 16)
      U.chevron(x + 432, y + 46)
    end }
  end
  return b
end
local dead0 = scr.dead
scr.dead = function()
  local b = dead0()
  if S.st and S.st.hero and S.st.hero.dead then
    table.insert(b, #b, { 'b', L('Кто продолжит', 'Who goes on'), U.link('heir') })
  end
  return b
end
