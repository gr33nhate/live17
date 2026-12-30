-- People the hero knows. Nobody is made up from nothing: a person is met in a building that stands, works in a
-- building that stands and lives in a home that stands. The nameless rest are only numbers in the plots.
local S = Sim
local L, K, W, Town, Hero, A = S.L, S.K, S.W, S.Town, S.Hero, S.A
local P = {}
S.People = P
local MEN = { {'Иван','Ivan'}, {'Пётр','Pyotr'}, {'Фёдор','Fyodor'}, {'Степан','Stepan'}, {'Григорий','Grigory'}, {'Захар','Zakhar'},
  {'Николай','Nikolai'}, {'Матвей','Matvei'}, {'Осип','Osip'}, {'Савва','Savva'}, {'Тимофей','Timofei'}, {'Яков','Yakov'} }
local WOMEN = { {'Анна','Anna'}, {'Мария','Maria'}, {'Вера','Vera'}, {'Ольга','Olga'}, {'Дарья','Darya'}, {'Зоя','Zoya'},
  {'Нина','Nina'}, {'Татьяна','Tatyana'}, {'Глафира','Glafira'}, {'Ксения','Ksenia'}, {'Раиса','Raisa'}, {'Софья','Sofya'} }
local FAMILY = { {'Коваль','Koval'}, {'Мельник','Melnik'}, {'Бондарь','Bondar'}, {'Гончар','Gonchar'}, {'Лесник','Lesnik'}, {'Рыбак','Rybak'},
  {'Шевчук','Shevchuk'}, {'Сорока','Soroka'}, {'Заяц','Zayats'}, {'Дрозд','Drozd'}, {'Кравец','Kravets'}, {'Столяр','Stolyar'},
  {'Жук','Zhuk'}, {'Чайка','Chaika'}, {'Скрипник','Skripnik'}, {'Пасечник','Pasechnik'} }
-- a first name and a surname together: Chinese puts a point between the two of a foreign name
function P.join(a, b) return a .. (S.zh and '·' or ' ') .. b end
-- the first name out of a whole one, and the surname. A Chinese name typed by the player has no point: 李雷 is called so
-- to the face, and the children get 李
function P.first(s) return s and (S.zh and s:match('^(.-)·') or s:match('^%S+')) or '' end
function P.last(s)
  if S.zh then return s:match('·([^·]+)$') or s:match('^[\228-\233][\128-\191][\128-\191]') or s:match('%S+$') or '' end
  return s:match('%S+$') or ''
end
function P.name(p) if p.name then return S.T(p.name) end return P.join(S.T((p.f and WOMEN or MEN)[p.n]), S.T(FAMILY[p.s])) end
function P.full(p)
  if p.name then return p.name end
  local a,b=(p.f and WOMEN or MEN)[p.n],FAMILY[p.s]
  return {a[1]..' '..b[1],a[2]..' '..b[2]}
end
-- the two halves of a name as they are kept, for the news
function P.pairs(p) if p.name then return p.name, {'', ''} end return (p.f and WOMEN or MEN)[p.n], FAMILY[p.s] end
function P.MAX() return 12 end

local ODD = { ['Отец'] = 'Отца', ['Лев'] = 'Льва', ['Пётр'] = 'Петра', ['Павел'] = 'Павла' }
-- the same in Polish, and with whom: Anny, Annę, z Anną; Olgi; Marii; Iwana, Iwana, z Iwanem
local function polish(n, fem)
  local s = n:match('^(.*)a$')
  if s then return s:match('j$') and s:sub(1, -2) .. 'i' or s .. (s:match('[iklg]$') and 'i' or 'y'), s .. 'ę', s .. 'ą' end
  if fem or n:match('[eiouy]$') then return n, n, n end
  s = n == 'Lew' and 'Lw' or n:gsub('ek$', 'k'):gsub('ciec$', 'c'):gsub('iec$', 'c'):gsub('eł$', 'ł') -- Marka, Ojca, Pawła
  return s .. 'a', s .. 'a', s .. (s:match('[kg]$') and 'iem' or 'em')
end
function P.cases(n, fem)
  if S.lang == 'pl' then return polish(n, fem) end
  if not S.ru then return n, n, n end
  if ODD[n] then return ODD[n], ODD[n] end
  local s = n:match('^(.*)а$')
  if s then
    local hard = not (s:match('г$') or s:match('к$') or s:match('х$') or s:match('ж$') or s:match('ш$') or s:match('ч$') or s:match('щ$'))
    return s .. (hard and 'ы' or 'и'), s .. 'у'
  end
  s = n:match('^(.*)я$')
  if s then return s .. 'и', s .. 'ю' end
  if fem then return n, n end
  s = n:match('^(.*)й$') or n:match('^(.*)ь$')
  if s then return s .. 'я', s .. 'я' end
  return n .. 'а', n .. 'а'
end

-- a plot of the town by the look of its kind, chosen by a number
local function somePlot(t, r, home)
  local list = {}
  for i = 1, #t.plots do
    if Town.isOpen(t, i) then
      local k, p = Town.at(t, i)
      if home and k.cap > 0 and Town.numOf(p) > 0 or not home and k.jobs > 0 then list[#list + 1] = i end
    end
  end
  return #list > 0 and list[r % #list + 1] or 0
end
-- a home in the town for somebody of a story, and a place of work of the given kinds, if there is one
function P.settle(q, kinds)
  local t = S.st.towns[q.town]
  q.home, q.work = somePlot(t, S.hash(#S.T(q.name), t.id), true), 0
  for w in (kinds or ''):gmatch('%S+') do
    for i = 1, #t.plots do
      if Town.isOpen(t, i) and Town.at(t, i).id == w then q.work = i; return end
    end
  end
end
-- All introductions use the same eviction rule, including dreams and story pages.
function P.add(who,important)
  local h=S.st.hero
  if #h.pp >= P.MAX() then
    local low
    for n, q in ipairs(h.pp) do
      if (important or q.rel <= who.rel) and not (q.lt or q.kin or q.sibling or q.mate or (q.lent or 0)>0 or S.Memory and S.Memory.protected(q)) and (not low or q.rel < h.pp[low].rel) then low = n end
    end
    if low then table.remove(h.pp,low)
    elseif not (who.lt or who.name) then return end -- life ties and named origin characters must exist
  end
  h.pp[#h.pp + 1] = who
  return who
end
-- Meet somebody in a building: odds of a hundred. Answers the person or nil
function P.chance(t, i, odds, important)
  local h = S.st.hero
  if S.rnd(100) > odds or not Town.isOpen(t, i) then return end
  local k, p = Town.at(t, i)
  if k.cap > 0 and Town.numOf(p) == 0 or k.cap == 0 and Town.staff(t, i) == 0 and k.jobs == 0 then return end
  local r = S.rnd(100000)
  local who = { f = r % 2 == 0, n = r // 2 % 12 + 1, s = r // 24 % #FAMILY + 1, age = 17 + r // 400 % 45, town = t.id, rel = 10, met = S.st.day, lent = 0 }
  for _, q in ipairs(h.pp) do if q.n == who.n and q.s == who.s and q.f == who.f then return end end
  if k.cap > 0 then who.home, who.work = i, somePlot(t, r, false)
  else who.work, who.home = (k.jobs > 0 and Town.staff(t, i) > 0) and i or somePlot(t, r, false), somePlot(t, r, true) end
  return P.add(who,important)
end
-- what is known about a person: where he works and lives, from the plots
function P.about(p)
  local t = S.st.towns[p.town]
  local out = { (p.kin == 1 and L('Ваша мать. ', 'Your mother. ') or p.kin == 2 and L('Ваш отец. ', 'Your father. ') or '') .. S.F(L('Возраст: {1}. {2}.', 'Aged {1}. {2}.'), p.age, Town.name(t)) }
  out[#out + 1] = p.work > 0 and S.F(L('Работает: {1}.', 'Works at: {1}.'), S.T(Town.at(t, p.work).name)) or L('Без работы.', 'Out of work.')
  out[#out + 1] = p.home > 0 and S.F(L('Живёт: {1}.', 'Lives in: {1}.'), S.T(Town.at(t, p.home).name)) or L('Без своего угла.', 'Has no home.')
  if p.lent > 0 then out[#out + 1] = S.F(L('Вы должны: {1}.', 'You owe: {1}.'), S.money(p.lent)) end
  return table.concat(out, ' ')
end
-- The hero's mother and father: they live in a home of the town and the hero lives with them
function P.family(h, t)
  local r = S.hash(S.st.seed, t.id, 77)
  local home = somePlot(t, r, true)
  local fam = h.s or r // 7 % #FAMILY + 1 -- one surname for the whole family
  h.fam = fam
  -- both are as many years older as parents are; those of a hero in years may be gone already
  local own = math.max(17, h.age0 or 17)
  local a, b, last = own + 21 + r % 9, own + 24 + r // 13 % 9, 72 + r // 29 % 14
  if a <= last then h.pp[#h.pp + 1] = { f = true, n = r // 3 % 12 + 1, s = fam, age = a, town = t.id, rel = 80, met = S.st.day, lent = 0, kin = 1, home = home, work = a < 62 and somePlot(t, r // 11, false) or 0 } end
  if b <= last then h.pp[#h.pp + 1] = { f = false, n = r // 5 % 12 + 1, s = fam, age = b, town = t.id, rel = 80, met = S.st.day, lent = 0, kin = 2, home = home, work = b < 62 and somePlot(t, r // 17, false) or 0 } end
  if home > 0 then h.home = h.pp[1] and { town = t.id, plot = home, kin = true } or { town = t.id, plot = home, rent = true, owe = 0 } end
end
-- the last of the parents is gone: their home passes to the hero if it is a small one, otherwise he pays rent now
local function orphan(h, sister)
  for _, p in ipairs(h.pp) do if p.kin then return end end
  local home = h.home
  if not (home and home.kin) then return end
  home.kin = nil
  local t = S.st.towns[home.town]
  local k, p = Town.at(t, home.plot)
  if k.cap <= 8 and Town.isOpen(t, home.plot) then
    home.own = true
    S.st.outside = S.st.outside + Town.numOf(p)
    t.plots[home.plot] = (p & ~(255 << 8)) | 2 << 16
    Town.touch(t)
    S.news(sister and { 'Дом сестры теперь ваш.', 'Your sister\'s house is yours now.' } or { 'Родительский дом теперь ваш.', 'Your parents\' house is yours now.' }, t.id)
  else
    home.rent, home.owe = true, 0
    S.news(sister and { 'Сестры не стало. За жильё теперь платите вы.', 'Your sister is gone. The rent is yours to pay now.' } or { 'Родителей не стало. За жильё теперь платите вы.', 'Your parents are gone. The rent is yours to pay now.' }, t.id)
  end
end
-- the hero lives in the sister's room, not with parents
function P.withSister() for _, p in ipairs(S.st.hero.pp) do if p.kin == 3 then return true end end end
function P.closed(t, i)
  for _, p in ipairs(S.st.hero.pp) do
    if p.town == t.id then
      if p.work == i then
        p.work = 0
        S.news({ '{1} {2} теперь без работы: здание закрылось.', '{1} {2} is out of work now: the building has closed.' }, 0, P.pairs(p))
      end
      if p.home == i then p.home = somePlot(t, p.n + p.s, true) end
    end
  end
end
function P.day()
  local st = S.st
  if st.day % 28 ~= 0 then return end
  for _, p in ipairs(st.hero.pp) do
    if p.rel > 10 and (p.last or p.met) < st.day - 28 then p.rel = p.rel - 2 end
    if p.lent > 0 and st.day - p.lentDay > 56 then p.rel = S.clamp(p.rel - 6, 0, 100) end
  end
end
function P.year()
  local st, h = S.st, S.st.hero
  for n = #h.pp, 1, -1 do
    local p = h.pp[n]
    p.age = p.age + 1
    local t = st.towns[p.town]
    if p.age > 62 and S.rnd(1000) <= (p.age - 60) * (p.age - 60) // 4 then
      S.news((p.mate or 0) >= 3 and (p.f and { 'Умерла ваша жена: {1} {2}.', 'Your wife has died: {1} {2}.' } or { 'Умер ваш муж: {1} {2}.', 'Your husband has died: {1} {2}.' })
        or p.mate and { 'Умер близкий вам человек: {1} {2}.', 'Somebody close to you has died: {1} {2}.' }
        or p.kin == 1 and { 'Умерла ваша мать: {1} {2}.', 'Your mother has died: {1} {2}.' } or p.kin == 2 and { 'Умер ваш отец: {1} {2}.', 'Your father has died: {1} {2}.' }
        or p.sibling and (p.f and { 'Умерла ваша сестра: {1} {2}.', 'Your sister has died: {1} {2}.' } or { 'Умер ваш брат: {1} {2}.', 'Your brother has died: {1} {2}.' })
        or { 'Умер ваш знакомый: {1} {2}.', 'Someone you knew has died: {1} {2}.' }, 0, P.pairs(p))
      if S.Archive then
        if p.kin==2 then S.Archive.keep(2,p)
        elseif not p.kin and not p.mate and p.rel>=60 and st.day-(p.met or st.day)>=336 then S.Archive.keep(5,p) end
      end
      table.remove(h.pp, n)
      orphan(h, p.kin == 3)
    elseif p.work == 0 and p.age >= 17 and p.age < 60 and not p.kin and not p.name then
      -- a year without work: he finds a post here, or goes where there is work
      local w, _, j = Town.labour(t)
      if j >= w then p.work = somePlot(t, p.n * 7 + st.day, false)
      else
        local best, room
        for id, q in ipairs(st.towns) do
          local qw, _, qj = Town.labour(q)
          if id ~= p.town and qj - qw > (room or 0) then best, room = id, qj - qw end
        end
        if best then
          S.news({ 'Ваш знакомый уехал искать работу: {1}. Это {2} {3}.', 'Someone you know has gone to look for work: {1}. It is {2} {3}.' }, 0, Town.pair(st.towns[best]), P.pairs(p))
          p.town = best
          p.work, p.home = somePlot(st.towns[best], p.n, false), somePlot(st.towns[best], p.s, true)
        end
      end
    end
  end
end

local function here(h, t, i, p)
  if not p or p.town ~= t.id then return L('Этот человек в другом городе.', 'This person is in another town.') end
end
A.CATS[#A.CATS + 1] = nil
local act = function(id, name, t)
  t.id, t.cat, t.name = id, 'people', name
  t.mins, t.cost, t.tire, t.from, t.to = t.mins or 0, t.cost or 0, t.tire or 0, t.from or 0, t.to or S.DAY + 1
  A.list[#A.list + 1] = t; A.by[id] = t
end
local function warm(p, d)
  if d > 0 then
    d = math.max(1, d + Hero.q(5))
    local h = S.st.hero
    local tr = h.traits
    if tr and ((S.BodyParts.works(h, 'ears') >= 2 and not (h.things and h.things[16])) or (tr.foreign and h.shifts < 156)) then d = math.max(1, d * 6 // 10) end
  end
  p.rel = S.clamp(p.rel + d, 0, 100); p.last = S.st.day end
act('talk', {'Зайти поговорить','Call in for a talk'}, { mins = 45, fx = { mood = 4 },
  test = function(h, t, i, p)
    local no = here(h, t, i, p)
    if no then return no end
    if p.last == S.st.day then return L('Сегодня вы уже виделись.', 'You have met already today.') end
  end,
  run = function(h, t, i, p) warm(p, 4); return S.F(L('Поговорили: {1}.', 'A talk with {1}.'), P.name(p)) end })
act('treat', {'Позвать в [1950:трактир|бар]','Ask to the [1950:tavern|bar]'}, { tag = 'drink', mins = 120, cost = 30, from = 600, fx = { mood = 14, energy = -5 },
  test = function(h, t, i, p)
    local no = here(h, t, i, p)
    if no then return no end
    if p.age < 18 then return L('Рано ещё по таким местам.', 'Too young for such places.') end
    if p.last == S.st.day then return L('Сегодня вы уже виделись.', 'You have met already today.') end
  end,
  run = function(h, t, i, p) warm(p, 10); return S.F(L('Хороший вечер: {1}.', 'A good evening with {1}.'), P.name(p)) end })
act('stay', {'Попроситься переночевать','Ask to stay the night'}, {
  test = function(h, t, i, p)
    local no = here(h, t, i, p)
    if no then return no end
    if p.home == 0 or not Town.isOpen(t, p.home) then return L('Ему самому негде жить.', 'This person has no home either.') end
    if p.rel < 40 then return L('Вы не так близко знакомы.', 'You do not know each other that well.') end
  end,
  run = function(h, t, i, p) warm(p, -4); Hero.night('friend'); return S.F(L('Вас приютили на ночь: {1}.', '{1} put you up for the night.'), P.name(p)) end })
act('tip', {'Спросить про работу','Ask about work'}, { mins = 20,
  test = function(h, t, i, p)
    local no = here(h, t, i, p)
    if no then return no end
    if p.work == 0 or not Town.isOpen(t, p.work) then return L('Он сам без работы.', 'This person is out of work too.') end
    if p.rel < 30 then return L('Вы не так близко знакомы.', 'You do not know each other that well.') end
  end,
  run = function(h, t, i, p)
    local k = Town.at(t, p.work)
    for _, v in ipairs(Hero.vacancies(t)) do
      if v.plot == p.work and not Hero.unfit(v.tier, t, v.plot) then
        h.tried[Hero.vacancyKey(t,v)] = nil
        return S.F(L('«У нас как раз ищут: {1}, {2}. Скажите, что от меня».', '"We are looking for someone: {1}, {2}. Say I sent you."'), S.T(k.name), S.Work.title(t,v.plot,v.tier))
      end
    end
    return S.F(L('«У нас сейчас мест нет». ({1})', '"We have no openings now." ({1})'), S.T(k.name))
  end })
act('borrow', {'Занять $2','Borrow $2'}, { mins = 20,
  test = function(h, t, i, p)
    local no = here(h, t, i, p)
    if no then return no end
    if p.lent > 0 then return L('Сначала верните прежний долг.', 'Pay back the old debt first.') end
    if p.rel < 60 then return L('В долг дают близким друзьям.', 'Money is lent to close friends.') end
    if p.work == 0 then return L('Ему самому не на что жить.', 'This person has nothing to live on.') end
  end,
  run = function(h, t, i, p)
    S.pay({ t.id, 'folk' }, 'hero', 200, 'loan'); p.lent, p.lentDay = 200, S.st.day
    return S.F(L('{1} даёт вам $2 в долг.', '{1} lends you $2.'), P.name(p))
  end })
act('repay', {'Вернуть долг','Pay the debt back'}, { mins = 20,
  test = function(h, t, i, p)
    local no = here(h, t, i, p)
    if no then return no end
    if p.lent == 0 then return L('Вы ничего не должны.', 'You owe nothing.') end
    if h.cash < p.lent then return L('Не хватает денег.', 'Not enough money.') end
  end,
  run = function(h, t, i, p)
    S.pay('hero', { t.id, 'folk' }, p.lent, 'loan'); p.lent = 0; warm(p, 5)
    if S.Memory then S.Memory.remember(p,'paid'); S.Self.deed('honest') end
    return L('Долг возвращён.', 'The debt is paid.')
  end })
