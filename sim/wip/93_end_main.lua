-- The end of a life and what stays after it: the last page and the evening sheet, the hall of finished lives and
-- the family through generations, life goals, challenges, the save slots and the card file, "How to play", the menu.
-- The words are those of the old game (src/63_clan.lua, 67_obit.lua, 75_goal.lua, 12b_guide.lua, 12_ui_shell.lua).
-- What outlives a life lies outside its save, in two small files: simkeep.txt (stars, side buttons, what the slots
-- hold, heroes, worlds) and simhall.txt (finished lives, at most 24). The hall is read when a life begins or ends
-- and for the card file; a life in progress carries only a few names from it (S.st.fin.tr).
-- S.st.fin: m marks of this life { top, cell, fame, mayor, opus }, heads of the family, hon -100..100, will, relic,
--   used pages, due r2 fd wd (clocks), tr traces, dk dd dc dn ds (the challenge), al ad (goals and the years they
--   were reached), dirty, k0 (what the life came to).
-- For other modules: S.End.mark(key, value), S.End.plus (fn() -> points of the life's score), S.End.left
--   (fn() -> a thing left undone, in words), S.End.bonus(what) (talk, scare, run, sneak: the relic and the honour).
local S = Sim
local L, U, Hero, Town, W, Scene, P, T = S.L, S.U, S.Hero, S.Town, S.W, S.Scene, S.People, S.T
local scr = U.screens
local clamp, min, max = S.clamp, math.min, math.max
local RATE = S.Story and S.Story.RATE or 40
local sums = S.Story and S.Story.sums or function(s) return s end
local E = { plus = {}, left = {} }
S.End = E
local function hero() return S.st.hero end
local function go(name, arg) return function() U.go(name, arg) end end
local function note(pair, ...) if S.Press then S.Press.note('life', pair, 0, ...) else S.news(pair, 0, ...) end end
local function Z()
  local st = S.st
  local z = st.fin
  if not z then z = { m = {}, heads = {}, hon = 0, used = {}, al = {}, ad = {} }; st.fin = z end
  return z
end

-- The shelf: what is kept outside a life ---------------------------------------------------------------------------
local KEEP, HALL = 'simkeep.txt', 'simhall.txt'
local function rd(name)
  local c = ctx and ctx.storage
  if not c then return end
  local ok, s = pcall(c.read, c, name)
  if ok and type(s) == 'string' and s:sub(1, 1) == '{' then
    local good, t = pcall(S.parse, s)
    if good and type(t) == 'table' then return t end
  end
end
local function wr(name, v)
  local c = ctx and ctx.storage
  if not c then return false end
  local ok, r = pcall(c.write, c, name, type(v) == 'string' and v or S.dump(v))
  return ok and r ~= false
end
local keep, hallC
local function K()
  if not keep then
    keep = rd(KEEP) or {}
    for _, k in ipairs{ 'stars', 'slots', 'heroes', 'worlds', 'keys' } do keep[k] = keep[k] or {} end
  end
  return keep
end
local function keepSave() return wr(KEEP, K()) end
local function hall() if not hallC then hallC = rd(HALL) or {} end return hallC end
-- words in both languages at once: what is kept between builds cannot be a mark of the text bank
local function both(fn)
  local was, out = S.ru, {}
  S.ru = true; local ok, a = pcall(fn)
  S.ru = false; local ok2, b = pcall(fn)
  S.ru = was
  for i, s in ipairs(ok and a or {}) do out[i] = { s, ok2 and b[i] or s } end
  return out
end
local function dateOf(day, y0) return string.format('%02d.%02d.%d', day % 28 + 1, day % 336 // 28 + 1, y0 + day // 336) end
local function meta()
  local st, h = S.st, hero()
  local p = both(function() return { Hero.name(), Town.name(Hero.town()) } end)
  return { n = p[1], c = p[2], cash = h.cash + h.bank, day = st.day, y0 = st.y0 }
end
function E.mark(k, v)
  if type(v) == 'table' then v = both(function() return { T(v) } end)[1] end
  Z().m[k] = v
end

-- Small tools of the hand-laid pictures ----------------------------------------------------------------------------
local function fit(s, size, w) return U.wrap(s, size, w)[1] or '' end
local function para(s, x, y, w, size, top)
  local l = U.wrap(s, size, w)
  local n = min(#l, top or 9)
  for i = 1, n do U.text(x, y + (i - 1) * (size + 4), l[i], size) end
  return y + n * (size + 4)
end
local STAR = { 0, -100, 25, -34, 95, -31, 40, 13, 59, 81, 0, 42, -59, 81, -40, 13, -95, -31, -25, -34, 0, -100 }
local function star(g, x, y, r, full)
  for f = full and 1 or 4, 4 do
    local p = {}
    for i = 1, 22, 2 do p[i] = x + STAR[i] * r * f // 400; p[i + 1] = y + STAR[i + 1] * r * f // 400 end
    g:polyline(p)
  end
end
local function tabs(names, cur, pick)
  return { 'img', 44, function(g, x, y, w)
    local n = #names
    local bw = (w - (n - 1) * 6) // n
    for d = 1, n do
      local bx = x + (d - 1) * (bw + 6)
      g:rect(bx, y, bw, 34)
      U.mid(bx, bw, y + 8, fit(names[d], 16, bw - 6), 16, d == cur)
      if d == cur then U.fill(bx, y + 31, bw, 4) end
      U.hit(bx, y, bw, 34, function() U.page = 1; pick(d) end)
    end
  end }
end
-- "Are you sure?": q = { title, text, the word on the button, what to do }
scr.ask = function(q)
  return { { 'h', q[1] }, { 't', q[2] }, { 'gap', 10 }, { 'b', q[3], function() U.back(); q[4]() end },
    { 'b', L('Отмена', 'Cancel'), function() U.back() end } }
end
local function ask(title, text, label, fn) U.go('ask', { title, text, label, fn }) end
-- the screens of this file have no bars and no dock once the life is over
local MINE = { ask = 1, slots = 1, roster = 1, bio = 1, help = 1, settings = 1, diag = 1, keys = 1, dares = 1, aims = 1, clan = 1 }
setmetatable(U.bare, { __index = function(_, k)
  local h = S.st and S.st.hero
  return MINE[k] and h and h.dead and true or nil
end })

-- What a life came to ------------------------------------------------------------------------------------------------
local function fameTop(h) local b = 0; for _, v in pairs(h.fame or {}) do if v > b then b = v end end return b end
local function kind()
  local z, h = Z(), hero()
  local m = z.m
  return m.mayor and 'mayor' or m.opus and 'opus' or (m.top or 0) >= 50000 * RATE and 'rich' or (m.cell or 0) >= 52 and 'crook'
    or (m.fame or 0) >= 60 and 'star' or h.cash + h.bank < 40 * RATE and not (h.home and h.home.own) and 'poor' or 'plain'
end
local function score()
  local st, h, z = S.st, hero(), Z()
  local m = z.m
  local top, bits = max(1, max(m.top or 0, h.cash + h.bank) // RATE), 0
  while top > 1 do top = top // 2; bits = bits + 1 end
  local n = min(20, (h.dead and h.dead.age or Hero.age()) // 4) + min(15, bits * 9 // 10) + min(12, max(m.fame or 0, fameTop(h)) // 8)
    + (m.opus and 10 or 0) + (m.mayor and 8 or 0) + min(9, (st.fam and #st.fam.kids or 0) * 3) + (z.ds == 2 and 6 or 0)
  local friend
  for _, p in ipairs(h.pp) do
    if p.mate and p.mate >= 2 then n = n + 5 elseif not p.kin and p.rel >= 70 then friend = 6 end
  end
  for _ in pairs(z.ad) do n = n + 2 end
  for _, fn in ipairs(E.plus) do n = n + (fn() or 0) end
  return clamp(n + (friend or 0) - min(15, (m.cell or 0) // 26), 1, 100)
end
local function verdict(n)
  return n >= 85 and L('Жизнь, о которой пишут книги', 'A life they write books about') or n >= 65 and L('Большая жизнь', 'A great life')
    or n >= 45 and L('Хорошая жизнь', 'A good life') or n >= 25 and L('Обычная жизнь, а их ещё поискать', 'An ordinary life, and those are hard to find')
    or L('Короткий черновик', 'A short draft')
end
local function epi(cause, town, nat, age)
  return S.cap(T(Hero.CAUSE[cause] or Hero.CAUSE.ill)) .. ', ' .. town .. (nat and ' (' .. nat .. ')' or '') .. ', ' .. S.years(age)
end
-- the lines of the diary a life is remembered by: { year, рус, eng }, the oldest first
local function marks(top)
  local d, out = S.st.diary or {}, {}
  for i = #d, 1, -1 do
    local e = d[i]
    if e[2] == 'life' and not e[5] and #e[3] < 170 and not e[3]:find('^Новый год') then
      table.insert(out, 1, { S.st.y0 + e[1] // 336, e[3], e[4] })
      if #out >= top then break end
    end
  end
  return out
end
-- The finished life goes to the hall. Called once, when the hero dies
local function bury()
  local st, h = S.st, hero()
  local d = h.dead
  if not d or d.rec then return end
  d.rec = true
  local z = Z()
  z.k0 = kind()
  d.sc = score()
  local n = 1
  for _, p in ipairs(h.pp) do if p.rel >= 30 then n = n + 1 end end
  d.came = n + (st.fam and #st.fam.kids or 0) + max(0, h.fame and h.fame[d.town] or 0) * 4
  local i, s = 0, z.dk
  if s and not z.ds then z.ds = 1 end
  if not (ctx and ctx.storage) then return end
  local t = st.towns[d.town]
  local p = both(function() return { Hero.name(), Town.name(t), W.natName(W.natOf(t)) } end)
  local year = st.y0 + d.day // 336
  local l = hall()
  l[#l + 1] = { n = p[1], f = h.sex == 2, b = year - d.age, d = year, a = d.age, k = z.k0, ca = d.cause, sc = d.sc, c = p[2],
    l = (st.nn or 1) > 1 and p[3] or nil, w = z.m.opus, g = #z.heads + 1, x = marks(3) }
  while #l > 24 do table.remove(l, 1) end
  wr(HALL, l)
  hallC = nil
end
local die0 = Hero.die
function Hero.die()
  die0()
  pcall(bury)
end

-- Challenges ---------------------------------------------------------------------------------------------------------
local DARES = {
  { 'zero', {'С нуля', 'From nothing'}, {'Отдать всё до копейки и за пять лет иметь $3000.', 'Give away every cent and have $3000 within five years.'} },
  { 'pure', {'Чистые руки', 'Clean hands'}, {'Двадцать лет без суда, тюрьмы и ночных дел.', 'Twenty years with no trial, no prison and no night work.'} },
  { 'home', {'Домосед', 'Stay-at-home'}, {'Пятнадцать лет не покидать город, где вы сейчас.', 'Fifteen years without leaving the town you are in now.'} },
  { 'road', {'Перекати-поле', 'Tumbleweed'}, {'За десять лет побывать в двенадцати поселениях.', 'See twelve settlements within ten years.'} },
  { 'kids', {'Большой стол', 'A big table'}, {'Вырастить четверых детей.', 'Raise four children.'} },
  { 'mayor', {'Молодой мэр', 'The young mayor'}, {'Стать мэром до тридцати шести лет.', 'Become mayor before you are thirty-six.'} },
  { 'free', {'Вольная птица', 'Free as a bird'}, {'Двенадцать лет без начальника и жалованья.', 'Twelve years with no boss and no wages.'} },
  { 'ace', {'Мастер на все сто', 'A hundred out of a hundred'}, {'Довести одно ремесло до ста.', 'Bring one craft to a hundred.'} },
  { 'rich', {'Четверть миллиона', 'A quarter of a million'}, {'Держать в кошельке $250000.', 'Have $250000 in your wallet.'} },
  { 'old', {'Вековой дуб', 'The old oak'}, {'Дожить до восьмидесяти пяти.', 'Live to eighty-five.'} },
}
local function count(t) local n = 0; for _ in pairs(t) do n = n + 1 end return n end
local function dareOpen(z) local h = hero(); return not z.dk and not h.dead and S.st.day - h.day0 <= 90 and #z.heads == 0 end
-- true: won, false: lost, nil: still going
local function dareNow(z, h)
  local k, age, days = DARES[z.dk][1], Hero.age(), S.st.day - z.dd
  if k == 'zero' then if h.cash + h.bank >= 3000 * RATE then return true end if days > 1680 then return false end
  elseif k == 'pure' then if h.jail then return false end if days >= 6720 then return true end
  elseif k == 'home' then if h.town ~= z.dc then return false end if days >= 5040 then return true end
  elseif k == 'road' then if count(h.seen) >= z.dn then return true end if days > 3360 then return false end
  elseif k == 'kids' then if S.st.fam and #S.st.fam.kids >= 4 then return true end if age > 60 then return false end
  elseif k == 'mayor' then if h.mayor then return true end if age >= 36 then return false end
  elseif k == 'free' then if h.job then return false end if days >= 4032 then return true end
  elseif k == 'ace' then if h.skill >= 100 then return true end if age > 70 then return false end
  elseif k == 'rich' then if h.cash >= 250000 * RATE then return true end
  elseif age >= 85 then return true end
end
local function dareTake(i)
  local st, h, z = S.st, hero(), Z()
  if not dareOpen(z) then return end
  z.dk, z.dd, z.dc, z.dn = i, st.day, h.town, min(12, max(3, #st.towns - 1))
  if i == 1 then
    local folk = { h.town, 'folk' }
    S.pay('hero', folk, h.cash, 'gift'); S.pay('bank', folk, h.bank, 'gift')
  end
  note({ 'Испытание: {1}. {2}', 'A challenge: {1}. {2}' }, DARES[i][2], sums(T(DARES[i][3])))
  S.save()
end
local function dareWeek(z, h)
  if not z.dk or z.ds then return end
  local r = dareNow(z, h)
  if r == nil then return end
  z.ds = r and 2 or 1
  local d = DARES[z.dk]
  if r then
    local st = K().stars
    st[d[1]] = (st[d[1]] or 0) + 1
    keepSave()
    h.fame = h.fame or {}; h.fame[h.town] = (h.fame[h.town] or 0) + 8
    note({ 'Испытание пройдено: {1}.', 'A challenge met: {1}.' }, d[2])
  end
  Scene.push('dare_end', { k = z.dk, won = r })
end
Scene.def('dare_end', { t = {'Испытание', 'A challenge'}, x = function(a)
  local name = T(DARES[a.k][2])
  return a.won and L('Испытание пройдено: ', 'Challenge met: ') .. name .. L(': звезда ваша, навсегда.', ': the star is yours, for ever.')
    or L('Испытание сорвано', 'The challenge is lost') .. '. ' .. name .. L(': не вышло. Жизнь продолжается без зрителей.', ': it did not work out. Life goes on without an audience.')
end })
scr.dares = function()
  local z, st = Z(), K().stars
  local open, s = dareOpen(z), z.dk and DARES[z.dk]
  local b = { { 'h', L('Испытания', 'Challenges') }, { 's', L('звёзд ', 'stars ') .. count(st) .. L(' из ', ' of ') .. #DARES },
    { 't', s and (z.ds == 2 and L('Пройдено: ', 'Met: ') or z.ds == 1 and L('Сорвано: ', 'Lost: ') or L('Вы взялись: ', 'You have taken: ')) .. T(s[2]) .. '. ' .. sums(T(s[3]))
      or open and L('Одно на жизнь, взять можно в первые три месяца. Звёзды остаются навсегда.', 'One for a life, to be taken in the first three months. Stars stay for ever.')
      or L('Испытание берут в первые три месяца новой жизни.', 'A challenge is taken in the first three months of a new life.') } }
  for i, d in ipairs(DARES) do
    local name, what = T(d[2]), sums(T(d[3]))
    b[#b + 1] = { 'img', 74, function(g, x, y, w)
      U.round(x, y, w, 66)
      if open then U.foot(x, y, w, 66); U.hit(x, y, w, 66, function() ask(name .. '?', what, L('Берусь', 'I take it'), function() dareTake(i) end) end) end
      star(g, x + 24, y + 32, 14, st[d[1]])
      U.bold(x + 48, y + 4, name, 18)
      para(what, x + 48, y + 26, w - 56, 15, 2)
    end }
  end
  return b
end

-- Life goals ---------------------------------------------------------------------------------------------------------
-- the name, what it asks, the quality the one who goes on gets
local CAP = 3000 * RATE
local AIMS = {
  { 'cap', {'Капитал', 'Capital'}, {'Держать в кошельке ', 'Hold in your wallet '}, 6 },
  { 'home', {'Свой дом', 'A house of your own'}, {'Купить дом и жить в нём.', 'Buy a house and live in it.'}, 2 },
  { 'uni', {'Диплом', 'A diploma'}, {'Окончить университет.', 'Graduate from a university.'}, 4 },
  { 'kids', {'Двое на ногах', 'Two on their feet'}, {'Вырастить двоих детей до восемнадцати.', 'Raise two children to eighteen.'}, 5 },
  { 'ace', {'Мастер', 'A master'}, {'Довести ремесло до шестидесяти.', 'Bring a craft to sixty.'}, 3 },
  { 'boss', {'Начальник', 'In charge'}, {'Стать руководителем или мэром.', 'Become an executive or a mayor.'}, 5 },
  { 'road', {'Дорога', 'The road'}, {'Побывать в десяти поселениях.', 'Visit ten settlements.'}, 2 },
  { 'fame', {'Имя', 'A name'}, {'Известность 50 хотя бы в одном городе.', 'Fame of 50 in at least one town.'}, 6 },
  { 'old', {'Долгий век', 'A long life'}, {'Дожить до семидесяти.', 'Live to seventy.'}, 1 },
  { 'clean', {'Чистое имя', 'A clean name'}, {'Дожить до пятидесяти без тюрьмы.', 'Reach fifty without prison.'}, 4 },
}
local function aimText(a) return T(a[3]) .. (a[1] == 'cap' and S.money(CAP) .. '.' or '') end
-- how far a goal is: so much of so much, and a short count in words
local function aimNow(id, z, h)
  local age = Hero.age()
  if id == 'cap' then return min(h.cash, CAP), CAP, S.money(h.cash) .. ' / ' .. S.money(CAP)
  elseif id == 'home' then return h.home and h.home.own and 1 or 0, 1
  elseif id == 'uni' then return h.edu, 3
  elseif id == 'kids' then
    local n = 0
    for _, k in ipairs(S.st.fam and S.st.fam.kids or {}) do if (S.st.day - k.b) // 336 >= 18 then n = n + 1 end end
    return n, 2, n .. ' / 2'
  elseif id == 'ace' then return h.skill, 60, h.skill .. ' / 60'
  elseif id == 'boss' then return h.mayor and 4 or h.job and h.job.tier or 0, 4
  elseif id == 'road' then local n = count(h.seen); return n, 10, n .. ' / 10'
  elseif id == 'fame' then local f = fameTop(h); return f, 50, f .. ' / 50'
  elseif id == 'old' then return age, 70, S.years(age) end
  if z.dirty then return 0, 1, L('сидели', 'jailed') end
  return age, 50, S.years(age)
end
local function aimOf(id) for i, a in ipairs(AIMS) do if a[1] == id then return a, i end end end
local function aimsWeek(z, h)
  if h.jail then z.dirty = true end
  for _, id in ipairs(z.al) do
    local a = aimOf(id)
    if a and not z.ad[id] then
      local v, top = aimNow(id, z, h)
      if v >= top then
        z.ad[id] = S.year()
        note({ 'Цель жизни достигнута: {1}. Тот, кто продолжит, родится сильнее: {2} +1.', 'A life goal reached: {1}. Whoever goes on is born stronger: {2} +1.' }, a[2], Hero.STATS[a[4]][1])
      end
    end
  end
end
local function aimTake(i)
  local z, h, a = Z(), hero(), AIMS[i]
  if #z.al >= 3 or h.dead then return end
  for _, id in ipairs(z.al) do if id == a[1] then return end end
  local v, top = aimNow(a[1], z, h)
  if v >= top then S.note(L('Это уже сделано: возьмите цель потруднее.', 'That is done already: take a harder goal.')); return end
  z.al[#z.al + 1] = a[1]
  note({ 'Цель жизни: {1}. {2}', 'A life goal: {1}. {2}' }, a[2], aimText(a))
  S.save()
end
scr.aims = function()
  local z, h = Z(), hero()
  local b = { { 'h', L('Цели жизни', 'Life goals') }, { 's', L('выбрано ', 'chosen ') .. #z.al .. L(' из 3', ' of 3') } }
  for _, id in ipairs(z.al) do
    local a = aimOf(id)
    local v, top, s = aimNow(id, z, h)
    local d = z.ad[id]
    b[#b + 1] = { 'img', 92, function(g, x, y, w)
      U.round(x, y, w, 84)
      U.bold(x + 10, y + 6, T(a[2]), 20)
      local r = d and L('сделано в ', 'done in ') .. d or s or clamp(v * 100 // top, 0, 100) .. '%'
      U.text(x + w - 10 - U.width(r, 16), y + 9, r, 16)
      U.text(x + 10, y + 33, fit(aimText(a), 16, w - 20), 16)
      g:rect(x + 10, y + 60, 280, 12); U.fill(x + 12, y + 62, d and 276 or clamp(v * 276 // top, 0, 276), 8)
      U.text(x + 300, y + 57, fit('+1 ' .. S.lower(T(Hero.STATS[a[4]][1])), 15, w - 306), 15)
    end }
  end
  if #z.al >= 3 then
    b[#b + 1] = { 't', L('Цели не меняются. За каждую достигнутую тот, кто продолжит род, родится сильнее: +1 к свойству, и расти оно сможет выше.',
      'Goals do not change. For each one reached, whoever goes on is born stronger: +1 to a trait, and it can grow higher too.') }
    return b
  end
  b[#b + 1] = { 't', L('Выберите ещё ', 'Choose ') .. (3 - #z.al) .. L('. Сменить нельзя. Справа то, с чем родится наследник.', ' more. No changing later. On the right, what the heir is born with.') }
  for i, a in ipairs(AIMS) do
    local was
    for _, id in ipairs(z.al) do was = was or id == a[1] end
    if not was then
      b[#b + 1] = { 's', aimText(a) }
      b[#b + 1] = { 'b', T(a[2]), function()
        ask(T(a[2]) .. '?', aimText(a) .. L(' Цель нельзя будет сменить.', ' The goal cannot be changed.'), L('Взять', 'Take'), function() aimTake(i) end)
      end, '+1 ' .. S.lower(T(Hero.STATS[a[4]][1])) }
    end
  end
  return b
end

-- The evening sheet: by what the life came to, two headlines, what somebody said, and how such a one is called ------
local OBIT = S.data({
  mayor = { {'Город снял шляпу', 'The town takes off its hat'}, {'Кабинет пуст, часы идут', 'The office is empty, the clock goes on'},
    {'«Ямы при нём были те же, но он хотя бы знал каждую», говорит дворник.', '"The potholes were the same, but each was known by name," says the street sweeper.'}, {'мэр', 'mayor'} },
  opus = { {'Осталась вещь', 'The thing remains'}, {'Мастер вышел на минуту', 'The maker has stepped out for a minute'},
    {'«Я спросил, сколько осталось. Мне ответили: ещё чуть-чуть. Двадцать лет», говорит сосед.', '"I asked how much was left. A little more, I was told. Twenty years," says a neighbour.'}, {'мастер', 'maker'} },
  rich = { {'Богатство осталось дома', 'The fortune stayed at home'}, {'Карманов там нет', 'There are no pockets there'},
    {'«Чаевые давали точно, до цента. Мы это уважали», говорит официант.', '"The tips were exact, to the cent. We respected that," says a waiter.'}, {'богач', 'rich person'} },
  crook = { {'Весь город спит спокойно', 'The whole town sleeps soundly'}, {'Полиция прислала венок', 'The police sent a wreath'},
    {'«Мои часы вернулись по почте. С запиской, что они спешат», говорит судья.', '"My watch came back by post. With a note that it was fast," says the judge.'}, {'гроза округи', 'terror of the district'} },
  star = { {'Занавес', 'Curtain'}, {'Зал не расходится', 'The audience will not leave'},
    {'«Я был на всех выступлениях. Даже на тех, где просто покупали хлеб», говорит поклонник.', '"I was at every performance. Even the ones that were just buying bread," says an admirer.'}, {'любимец публики', 'darling of the public'} },
  poor = { {'Ничего не осталось, кроме хороших слов', 'Nothing is left but kind words'}, {'Ушёл человек с дырявым карманом', 'Gone, with a hole in the pocket'},
    {'«Мне отдали последний пирожок. Я только потом понял, что последний», говорит мальчик.', '"I was given the last pie. Only later did I understand it was the last," says a boy.'}, {'человек без гроша', 'person without a cent'} },
  plain = { {'Соседи заметили тишину', 'The neighbours noticed the silence'}, {'Чайник остыл', 'The kettle has gone cold'},
    {'«Каждое утро мы кивали друг другу. Сегодня я кивнул двери», говорит почтальон.', '"Every morning we nodded to each other. Today I nodded to the door," says the postman.'}, {'тихий человек', 'quiet person'} },
})
U.bare.obit = true
scr.obit = function()
  local st = S.st
  local h = st and st.hero
  local d = h and h.dead
  if not d then return { { 'h', L('Вечерний листок', 'The evening sheet') } } end
  return { { 'img', 684, function(g, _, y)
    local z = Z()
    local o = OBIT:get(z.k0 or 'plain')
    local t = st.towns[d.town]
    local year = st.y0 + d.day // 336
    U.mid(0, 480, y, L('ВЕЧЕРНИЙ ЛИСТОК', 'THE EVENING SHEET'), 28, true)
    g:line(10, y + 36, 470, y + 36); g:line(10, y + 39, 470, y + 39)
    U.mid(0, 480, y + 43, Town.name(t) .. ' · ' .. year .. L(' · цена: одна слеза', ' · price: one tear'), 16)
    g:line(10, y + 65, 470, y + 65)
    local head = T(o[(year + d.age) % 2 + 1])
    U.mid(0, 480, y + 74, head, U.width(head, 26) <= 440 and 26 or 20, true)
    local py = y + 114
    g:rect(14, py, 152, 166); g:rect(17, py + 3, 146, 160)
    S.Face.hero(g, 20, py + 5, 1.38)
    U.bold(180, py, fit(Hero.name(), 22, 284), 22)
    U.text(180, py + 30, (year - d.age) .. ' — ' .. year, 19)
    para(epi(d.cause, Town.name(t), (st.nn or 1) > 1 and W.natName(W.natOf(t)) or nil, d.age) .. '.', 180, py + 58, 284, 18, 3)
    U.text(180, py + 134, L('Проводить пришли: ', 'Came to say goodbye: ') .. (d.came or 1) .. L(' чел.', '.'), 18)
    local yy = para(T(o[3]), 16, py + 176, 448, 18, 3) + 4
    local pal
    for _, p in ipairs(h.pp) do if not p.kin and not p.mate and p.rel >= 60 and (not pal or p.rel > pal.rel) then pal = p end end
    if pal then
      yy = para(L('«Мы познакомились глупо и прожили хорошо», говорит друг, ', '"We met in a silly way and lived in a good one," says the friend, ') .. P.name(pal) .. '.', 16, yy, 448, 18, 3) + 4
    end
    for _, e in ipairs(marks(4)) do
      if yy < y + 500 then U.bold(16, yy, tostring(e[1]), 16); yy = para(S.L(e[2], e[3]), 74, yy, 390, 16, 2) + 3 end
    end
    local u = {}
    for _, fn in ipairs(E.left) do u[#u + 1] = fn() end
    if u[1] and yy < y + 520 then para(L('Осталось: ', 'Left undone: ') .. table.concat(u, ', ') .. '.', 16, yy + 2, 448, 17, 2) end
    local n = d.sc or 1
    g:line(10, y + 572, 470, y + 572)
    U.bold(16, y + 582, fit(verdict(n), 20, 350), 20); U.bold(376, y + 578, n .. '/100', 28)
    for i = 0, 4 do star(g, 34 + i * 40, y + 636, 15, n >= 10 + i * 18) end
    if z.dk then U.text(230, y + 626, fit(T(DARES[z.dk][2]) .. (z.ds == 2 and L(': пройдено', ': met') or L(': нет', ': no')), 17, 236), 17) end
  end } }
end

-- The last page ------------------------------------------------------------------------------------------------------
local rtab = 3
local dead0 = scr.dead
scr.dead = function()
  local st = S.st
  local h = st and st.hero
  local old = dead0()
  local d = h and h.dead
  if not d then return old end
  pcall(bury)
  local t = st.towns[d.town]
  local year = st.y0 + d.day // 336
  local days = d.day - h.day0
  local b = { { 'h', L('Жизнь окончена', 'A life has ended') },
    { 'img', 64, function(_, x, y) U.bold(x, y, fit(Hero.name(), 28, 440), 28); U.text(x, y + 36, (year - d.age) .. ' — ' .. year, 20) end },
    { 't', epi(d.cause, Town.name(t), (st.nn or 1) > 1 and W.natName(W.natOf(t)) or nil, d.age) .. '.' },
    { 'img', 10, function(g, x, y, w) g:line(x - 2, y + 2, x + w + 2, y + 2) end },
    { 't', L('Прожито в игре: ', 'Lived in the game: ') .. days // 336 .. L(' г. ', ' y ') .. days % 336 .. L(' дн. Смен отработано: ', ' d. Shifts worked: ') .. h.shifts .. '.' },
    { 't', L('Осталось: ', 'Left behind: ') .. S.money(h.cash + h.bank) .. (h.home and h.home.own and L(', свой дом', ', a house of your own') or '') .. '. '
      .. L('Образование: ', 'Schooling: ') .. T(S.K.edu[h.edu + 1]) .. '.' } }
  for _, e in ipairs(marks(3)) do b[#b + 1] = { 's', e[1] .. ' · ' .. S.L(e[2], e[3]) } end
  b[#b + 1] = { 'gap', 8 }
  for i = 1, #old - 1 do if old[i][1] == 'b' then b[#b + 1] = old[i] end end
  b[#b + 1] = { 'b', L('Начать новую жизнь', 'Start a new life'), function() U.home('start'); U.go('creator') end }
  b[#b + 1] = { 'g', { L('Вечерняя газета', 'The evening paper'), go('obit') }, { L('Зал биографий', 'Hall of biographies'), function() rtab = 3; U.go('roster') end } }
  b[#b + 1] = { 'b', L('На главный экран', 'Main screen'), function() U.home('start') end }
  return b
end

-- Those who lived before, and the family through generations -------------------------------------------------------
-- A page: t title, x text, o options. An option: l the words on it, x what came of it, and what it changes:
-- mood, stress, fame, hon (the honour of the name), skill, health; m money { 'g', dollars, a throw more } a find,
-- { 'v' } the sum of the page found, { 'p', per mille, low, top } a share of the purse gained, { 'l', ... } lost,
-- { 'f', ... } spent if it is there; pay: the sum of the page is paid first; will, relic: what is chosen;
-- try { quality, base } or luck (of a hundred) choose between ok and no, which change things in the same way.
-- {n} the name, {m} a sum or a thing, {g} the money of the outcome, {he|she} by the one the page is about
--@PAGES@
local function part(e)
  local h = hero()
  return clamp(h.cash // 1000 * e[2], e[3] * RATE, e[4] * RATE)
end
local function say(v, a, g)
  local s = T(v)
  if s:find('{', 1, true) then
    s = s:gsub('{([nmg])}', function(k)
      if k == 'n' then return T(a.n) elseif k == 'g' then return g or '' end
      return a.w and T(a.w) or a.sr and L('Нрав лёгкий, ноги длинные', 'A light temper and long legs') or S.money(a.v or 0)
    end)
    s = s:gsub('{([^{}|]*)|([^{}|]*)}', function(x, y) return a.f and y or x end)
  end
  return s
end
-- what an option changes; answers the money that moved, in words
local function fx(e, a)
  local h, z = hero(), Z()
  local d = (e.mood or 0) - (e.stress or 0)
  if d ~= 0 then Hero.fx({ mood = d }) end
  if e.health then Hero.fx({ health = -min(-e.health, max(0, h.health - 12)) }, 'ill') end
  if e.fame then h.fame = h.fame or {}; h.fame[h.town] = (h.fame[h.town] or 0) + e.fame end
  if e.hon then z.hon = clamp(z.hon + e.hon, -100, 100) end
  if e.skill then h.skill = min(100, h.skill + e.skill) end
  if e.relic then z.relic = e.relic end
  if e.will then z.will = { k = e.will, n = e.will == 'rich' and a.v or 50, by = S.year() + 10 } end
  if e.kin and #h.pp < P.MAX() then
    local r = S.rnd(1000)
    h.pp[#h.pp + 1] = { name = both(function() return { (Hero.name():match('%S+$') or '') .. L(', родня с попугаем', ', kin with a parrot') } end)[1],
      role = L('дальняя родня', 'distant kin'), f = r % 2 == 0, n = 1, s = 1, age = 25 + r % 30, town = h.town, rel = 50, met = S.st.day, lent = 0, home = 0, work = 0 }
  end
  local m = e.m
  if not m then return end
  local k = m[1]
  local n = k == 'g' and (m[2] + S.rnd(m[3])) * RATE or k == 'v' and a.v or part(m)
  if k == 'l' or k == 'f' then
    if k == 'f' and h.cash < n then return end
    n = min(n, h.cash)
    S.pay('hero', { h.town, 'folk' }, n, 'legacy')
  else S.pay('world', 'hero', n, 'legacy') end
  return S.money(n)
end
local function choose(a, o)
  local h = hero()
  if o.pay then
    if h.cash < a.v then S.note(S.F(L('Не хватает денег: нужно {1}.', 'Not enough money: {1} needed.'), S.money(a.v))); return false end
    S.pay('hero', { h.town, 'biz' }, a.v, 'legacy')
  end
  local r = o
  if o.try then r = S.rnd(100) <= clamp(o.try[2] + (h.stats and h.stats[o.try[1]] or 4) * 6, 8, 93) and o.ok or o.no
  elseif o.luck then r = S.rnd(100) <= o.luck and o.ok or o.no end
  local g = fx(o, a)
  if r ~= o then g = fx(r, a) or g end
  return say(r.x, a, g)
end
local PAGE = { __index = function(d, k)
  local p = PAGES:get(d.id)
  if k == 't' or k == 'x' then return function(a) return say(p[k], a) end end
  if k == 'o' then
    local o = {}
    for i, q in ipairs(p.o) do o[i] = { function(a) return say(q.l, a) end, function(a) return choose(a, q) end } end
    return o
  end
end }
for id in ('wo_street wo_bust wo_book wo_chest wo_ghost wo_debt wo_old wo_thief wo_work wo_seer dy_will dy_relic dy_done dy_fail dy_cousin dy_tree dy_photo dy_sausage dy_rumble'):gmatch('%S+') do
  Scene.def(id, setmetatable({ id = id }, PAGE))
end
function E.bonus(what)
  local st = S.st
  local z = st and st.fin
  if not z then return 0 end
  local r, n = z.relic, 0
  if r == 'watch' and what == 'talk' then n = 5 elseif r == 'ring' and what == 'scare' then n = 7
  elseif r == 'boots' then n = what == 'run' and 5 or what == 'sneak' and 4 or 0 end
  if #z.heads > 0 then
    if what == 'talk' then n = n + z.hon // 12 elseif what == 'scare' and z.hon < 0 then n = n - z.hon // 12 end
  end
  return n
end
-- whose trace is found today: the page and the number of the one it is about
local function trace(z)
  local y, out, used = S.year(), {}, z.used
  for i, e in ipairs(z.tr or {}) do
    if (used['t' .. i] or 0) < 2 then
      local k = e.k
      local list = y < e.b and 'wo_seer' or y < e.d and '' or ((k == 'mayor' or k == 'star' or k == 'opus') and 'wo_street ' or '')
        .. ((k == 'mayor' or k == 'rich') and 'wo_bust ' or '') .. (k == 'rich' and 'wo_chest ' or '') .. (k == 'crook' and 'wo_thief ' or '')
        .. (k == 'opus' and e.w and 'wo_work ' or '') .. ((k == 'poor' or k == 'plain') and 'wo_debt ' or '') .. (k ~= 'plain' and k ~= 'poor' and 'wo_book ' or '')
        .. (y - e.d < 55 and y - e.d >= 3 and 'wo_old ' or '') .. 'wo_ghost'
      for id in list:gmatch('%S+') do if not used[id] then out[#out + 1] = id; out[#out + 1] = i end end
    end
  end
  if out[1] then local r = S.rnd(#out // 2) * 2; return out[r - 1], out[r] end
end
local function clanWeek(z, h)
  local st = S.st
  local day = st.day
  if h.jail or h.army or Scene.waiting() > 0 then
    if h.jail and z.will then z.will.bad = true end
    return
  end
  local f = z.heads[#z.heads]
  if f then
    local a = { n = f.n, f = f.f }
    if z.due and day >= z.due then
      local n = h.cash // RATE * 3
      local s = n >= 100000 and 10000 or n >= 10000 and 1000 or 100
      a.v = max(2000, min(1000000, (n + s // 2) // s * s)) * RATE
      if Scene.push('dy_will', a) then z.due = nil end
      return
    end
    if z.r2 and day >= z.r2 then if Scene.push('dy_relic', a) then z.r2 = nil end return end
    local w = z.will
    if w then
      local ok = w.k == 'rich' and h.cash + h.bank >= w.n or w.k == 'fame' and (h.fame and h.fame[h.town] or 0) >= w.n or w.k == 'pure' and not w.bad and S.year() >= w.by
      if ok then
        if Scene.push('dy_done', a) then z.will = nil; note({ 'Наказ семьи исполнен.', 'The family wish is fulfilled.' }) end
        return
      elseif w.bad or S.year() > w.by then
        if Scene.push('dy_fail', a) then z.will = nil end
        return
      end
    end
  end
  if day - h.day0 < 150 or S.hash(st.seed, day, 93) % 6 > 0 then return end
  if f and day - (z.fd or -999) > 500 then
    local l = {}
    for id in ('dy_cousin dy_tree dy_photo dy_sausage dy_rumble'):gmatch('%S+') do if not z.used[id] then l[#l + 1] = id end end
    if l[1] then
      local id = l[S.rnd(#l)]
      local a = { n = f.n, f = f.f, v = part({ 0, 30, 12, 2500 }) }
      if id == 'dy_cousin' or id == 'dy_rumble' then
        local r = S.rnd(384)
        a.f = r % 2 == 0
        a.n = both(function() return { P.name({ f = a.f, n = r % 12 + 1, s = r // 12 % 16 + 1 }) } end)[1]
      end
      if Scene.push(id, a) then z.fd, z.used[id] = day, 1 end
      return
    end
  end
  if day - (z.wd or -999) > 420 then
    local id, i = trace(z)
    if id then
      local e = z.tr[i]
      local a = { n = e.n, f = e.f, v = id == 'wo_chest' and (90 + S.rnd(200)) * RATE or part({ 0, 20, 6, 300 }), w = id == 'wo_work' and e.w or nil, sr = id == 'wo_seer' or nil }
      if Scene.push(id, a) then
        z.wd, z.used[id], z.used['t' .. i] = day, 1, (z.used['t' .. i] or 0) + 1
        note({ 'След прошлой жизни: {1}.', 'A trace of a past life: {1}.' }, e.n)
      end
    end
  end
end
S.on('week', function()
  local st = S.st
  local h = st and st.hero
  if not h or h.dead then return end
  local z = Z()
  local m = z.m
  m.top = max(m.top or 0, h.cash + h.bank)
  m.fame = max(m.fame or 0, fameTop(h))
  if h.jail then m.cell = (m.cell or 0) + 1 end
  if h.mayor then m.mayor = true end
  dareWeek(z, h)
  aimsWeek(z, h)
  clanWeek(z, h)
end)
-- A life begins: a few of those who lived before will leave their traces in it; the world and the hero are filed
S.on('begin', function()
  local st = S.st
  local h = st and st.hero
  if not h then return end
  local z = Z()
  hallC = nil
  local l, tr = hall(), {}
  local me = Hero.name()
  for k = 1, min(4, #l) do
    local e = l[S.hash(st.seed, k, 93) % #l + 1]
    local dup = T(e.n) == me
    for _, q in ipairs(tr) do dup = dup or q.n == e.n end
    if not dup then tr[#tr + 1] = { n = e.n, f = e.f, b = e.b, d = e.d, k = e.k, w = e.w } end
  end
  z.tr, hallC = tr, nil
  if #z.heads > 0 or not (ctx and ctx.storage) then return end
  local k = K()
  local old
  for _, w in ipairs(k.worlds) do old = old or w.seed == st.seed and w.y0 == st.y0 end
  if not old then
    k.worlds[#k.worlds + 1] = { seed = st.seed, y0 = st.y0, nn = st.nn or 1, n = both(function() return { Town.name(st.towns[1]) } end)[1] }
    if #k.worlds > 8 then table.remove(k.worlds, 1) end
  end
  local p = S.Create and S.Create.p
  if p and p.stats then
    local name = Hero.name()
    for i = #k.heroes, 1, -1 do if T(k.heroes[i].nm) == name then table.remove(k.heroes, i) end end
    k.heroes[#k.heroes + 1] = { nm = both(function() return { Hero.name() } end)[1], name = p.name, n = p.n, s = p.s, sex = p.sex, age = p.age, look = p.look,
      stats = { table.unpack(p.stats) } }
    if #k.heroes > 6 then table.remove(k.heroes, 1) end
  end
  keepSave()
end)
-- a world from the card file is made again from its own number
local make0 = W.make
function W.make(seed, year, nn)
  local w = E.world
  E.world = nil
  if w and w.y0 == year and w.nn == nn then seed = w.seed end
  return make0(seed, year, nn)
end
-- The one who goes on inherits a name with its honour and what the goals of the last life earned
local WEIGHT = { mayor = 14, opus = 16, rich = 8, star = 8, plain = 3, poor = 0, crook = -18 }
local Fam = S.Family
if Fam and Fam.continueAs then
  local on = Fam.continueAs
  function Fam.continueAs(i)
    local st = S.st
    local old = st and st.hero
    local d = old and old.dead
    local head
    if d then
      local year = st.y0 + d.day // 336
      head = { n = both(function() return { Hero.name(old) } end)[1], f = old.sex == 2, b = year - d.age, d = year, age = min(70, d.age), look = old.look }
    end
    if not on(i) then return false end
    if not head then return true end
    local z, h = Z(), hero()
    head.k, head.w = z.k0 or 'plain', z.m.opus
    z.heads[#z.heads + 1] = head
    if #z.heads > 8 then table.remove(z.heads, 1) end
    z.hon = clamp(z.hon + WEIGHT[head.k], -100, 100)
    h.fame = h.fame or {}; h.fame[h.town] = (h.fame[h.town] or 0) + z.hon // 4
    for _, id in ipairs(z.al) do
      local a = aimOf(id)
      if a and z.ad[id] then
        h.stats = h.stats or { 4, 4, 4, 4, 4, 4 }
        h.stats[a[4]] = min(10, h.stats[a[4]] + 1)
        note({ 'Цели прошлой жизни: {1} +1 ({2}).', 'Goals of the last life: {1} +1 ({2}).' }, Hero.STATS[a[4]][1], a[2])
      end
    end
    z.m, z.will, z.k0, z.al, z.ad, z.dirty = {}, nil, nil, {}, {}, nil
    z.dk, z.dd, z.dc, z.dn, z.ds = nil, nil, nil, nil, nil
    z.due, z.r2 = st.day + 5, st.day + 60
    K().slots[0] = nil
    S.save()
    return true
  end
end
scr.clan = function()
  local z = Z()
  local b = { { 'h', L('Род: ', 'The house of ') .. (Hero.name():match('%S+$') or '') }, { 's', L('поколение ', 'generation ') .. #z.heads + 1 },
    { 'img', 28, function(g, x, y)
      U.text(x, y, L('Честь рода ', 'Honour of the name ') .. z.hon, 18)
      g:rect(250, y + 4, 214, 12)
      local w = (z.hon < 0 and -z.hon or z.hon) * 107 // 100
      U.fill(z.hon >= 0 and 357 or 357 - w, y + 4, max(1, w), 12)
    end } }
  local r, w = z.relic, z.will
  if r then
    b[#b + 1] = { 's', L('Из ящика комода: ', 'From the drawer: ') .. (r == 'watch' and L('часы, которые спешат', 'the watch that runs fast')
      or r == 'ring' and L('тяжёлый перстень', 'the heavy ring') or L('стоптанные ботинки', 'the worn-down boots')) }
  end
  if w then
    b[#b + 1] = { 't', (w.k == 'rich' and L('Наказ: накопить ', 'The wish: save up ') .. S.money(w.n) or w.k == 'fame' and L('Наказ: известность 50 в своём городе', 'The wish: fame 50 in your town')
      or L('Наказ: десять лет без суда и ночных дел', 'The wish: ten years with no trial and no night work')) .. L(', до ', ', by ') .. w.by .. L(' года', '') }
  end
  for i = #z.heads, 1, -1 do
    local q = z.heads[i]
    b[#b + 1] = { 'img', 120, function(g, x, y, wd)
      U.round(x, y, wd, 112)
      g:rect(x + 8, y + 6, 92, 100)
      S.Face.who(g, x + 10, y + 8, 0.8, q)
      U.bold(x + 114, y + 10, fit(T(q.n), 20, wd - 122), 20)
      U.text(x + 114, y + 38, q.b .. ' — ' .. q.d .. ' · ' .. T(OBIT:get(q.k)[4]), 18)
      if q.w then para('«' .. T(q.w) .. '»', x + 114, y + 64, wd - 124, 16, 2) end
    end }
  end
  return b
end

-- Save slots -----------------------------------------------------------------------------------------------------------
local function slotFile(i) return 'sim' .. i .. '.txt' end
local function openSlot(i)
  local c = ctx and ctx.storage
  if not c then return end
  if i > 0 then
    local ok, s = pcall(c.read, c, slotFile(i))
    if not (ok and type(s) == 'string' and s:sub(1, 3) == 'S1{') or not wr('sim.txt', s) then
      S.note(L('Сохранение не читается.', 'This save cannot be read.'))
      return
    end
  end
  if S.load() then
    local k = K()
    if i > 0 then k.slots[0] = k.slots[i]; keepSave() end
    U.home(hero().dead and 'dead' or 'hero')
  else S.note(L('Сохранение повреждено и не загружено.', 'This save is damaged and was not loaded.')) end
end
local function writeSlot(i)
  local s = S.save() and S.saved()
  if s and wr(slotFile(i), s) then
    K().slots[i] = meta()
    keepSave()
    S.note(L('Записано в ячейку ', 'Saved to slot ') .. i .. '.')
  else S.note(L('Не удалось записать на карту памяти', 'SD write failed')) end
end
local function dropSlot(i)
  local c = ctx and ctx.storage
  if i == 0 then S.forget() elseif c then pcall(c.remove, c, slotFile(i)) end
  K().slots[i] = nil
  keepSave()
end
scr.slots = function()
  local sl = K().slots
  local h = S.st and S.st.hero
  local live = h and not h.dead
  local b = { { 'h', L('Сохранения', 'Saves') } }
  for i = 0, 5 do
    local s = sl[i]
    local who, when
    if i == 0 and live then who, when = Hero.name() .. ' · ' .. S.money(h.cash + h.bank), dateOf(S.st.day, S.st.y0) .. ' · ' .. Town.name(Hero.town())
    elseif s then who, when = T(s.n) .. ' · ' .. S.money(s.cash), dateOf(s.day, s.y0) .. ' · ' .. T(s.c) end
    b[#b + 1] = { 'img', 96, function(g, x, y, w)
      U.round(x, y, w, 90)
      U.bold(x + 10, y + 6, i == 0 and L('Авто', 'Auto') or L('Ячейка ', 'Slot ') .. i, 18)
      U.text(x + 120, y + 6, who and fit(who, 18, w - 130) or L('пусто', 'empty'), 18)
      if when then U.text(x + 10, y + 28, fit(when, 16, w - 20), 16) end
      if s and not (i == 0 and live) then
        U.btn(x + 6, y + 50, 140, 34, L('Открыть', 'Open'), function()
          if live or i > 0 and sl[0] then
            ask(L('Открыть ячейку ', 'Open slot ') .. i .. '?', L('Текущая жизнь в автосохранении будет заменена этой. Если она нужна, сначала запишите её в свободную ячейку.',
              'The current autosaved life will be replaced. If you need it, save it to a free slot first.'), L('Открыть', 'Open'), function() openSlot(i) end)
          else openSlot(i) end
        end)
      end
      if live and i > 0 then
        U.btn(x + 154, y + 50, 140, 34, L('Записать', 'Save'), function()
          if s then
            ask(L('Перезаписать ячейку ', 'Overwrite slot ') .. i .. '?', T(s.n) .. ', ' .. dateOf(s.day, s.y0) .. L('. Эта запись исчезнет.', '. This save will be lost.'), L('Перезаписать', 'Overwrite'), function() writeSlot(i) end)
          else writeSlot(i) end
        end)
      end
      if s and (i > 0 or not live) then
        U.btn(x + 302, y + 50, 140, 34, L('Удалить', 'Delete'), function()
          ask(L('Удалить сохранение?', 'Delete this save?'), T(s.n) .. ', ' .. dateOf(s.day, s.y0) .. L('. Вернуть его будет нельзя.', '. It cannot be restored.'), L('Удалить', 'Delete'), function() dropSlot(i) end)
        end)
      end
    end }
  end
  return b
end
-- the automatic slot is described anew once a month of the game, and forgotten with the life
local save0 = S.save
function S.save()
  local ok = save0()
  local st = S.st
  if ok and st and st.hero and not st.hero.dead then
    local sl = K().slots
    local m = sl[0]
    if not m or m.day // 28 ~= st.day // 28 or m.y0 ~= st.y0 then sl[0] = meta(); keepSave() end
  end
  return ok
end
local forget0 = S.forget
function S.forget()
  forget0()
  if ctx and ctx.storage and K().slots[0] then keep.slots[0] = nil; keepSave() end
end

-- The card file: heroes, worlds, finished lives --------------------------------------------------------------------
local function lifeLine(e) return epi(e.ca, T(e.c), e.l and T(e.l), e.a) end
scr.roster = function()
  local k = K()
  local C = S.Create
  local b = { { 'h', L('Картотека', 'Library') }, tabs({ L('Герои', 'Heroes'), L('Миры', 'Worlds'), L('Биографии', 'Lives') }, rtab, function(d) rtab = d end) }
  local list = rtab == 1 and k.heroes or rtab == 2 and k.worlds or hall()
  if #list == 0 then
    b[#b + 1] = { 't', rtab == 1 and L('Здесь появятся герои, которых вы сохраните в редакторе.', 'Heroes you save in the creator appear here.')
      or rtab == 2 and L('Здесь появятся миры, в которых вы уже жили.', 'Worlds you have lived in appear here.') or L('Здесь останутся прожитые жизни.', 'Finished lives stay here.') }
  end
  for i = #list, 1, -1 do
    local e = list[i]
    b[#b + 1] = { 'img', 84, function(g, x, y, w)
      U.round(x, y, w, 76)
      if rtab == 1 then
        U.bold(x + 10, y + 10, fit(T(e.nm) .. ', ' .. e.age, 20, 250), 20)
        U.text(x + 10, y + 42, table.concat(e.stats, ' · '), 18)
        U.btn(x + 264, y + 12, 86, 50, L('Играть', 'Play'), function()
          C.p = { name = e.name, n = e.n, s = e.s, sex = e.sex, age = e.age, look = e.look, stats = { table.unpack(e.stats) } }
          U.home('start'); U.go('creator')
        end)
        U.btn(x + 356, y + 12, 86, 50, L('Убрать', 'Remove'), function()
          ask(L('Убрать героя?', 'Remove the hero?'), T(e.nm) .. L(' исчезнет из картотеки. Начатые жизни останутся.', ' will leave the library. Lives already started are kept.'), L('Убрать', 'Remove'),
            function() table.remove(k.heroes, i); keepSave() end)
        end)
      elseif rtab == 2 then
        U.bold(x + 10, y + 10, fit(T(e.n) .. '  ·  ' .. e.y0, 20, 290), 20)
        U.text(x + 10, y + 42, L('Стран: ', 'Countries: ') .. e.nn .. ' · #' .. e.seed, 18)
        U.btn(x + 310, y + 12, 132, 50, L('Выбрать', 'Use'), function()
          E.world, C.year, C.nations, C.code = e, e.y0, e.nn, ''
          U.home('start'); U.go('creator')
        end)
      else
        U.bold(x + 10, y + 10, fit(T(e.n) .. ' (' .. e.b .. ' — ' .. e.d .. ')', 20, w - 20), 20)
        U.text(x + 10, y + 42, fit(lifeLine(e), 18, w - 20), 18)
        U.hit(x, y, w, 76, go('bio', i))
      end
    end }
  end
  return b
end
scr.bio = function(i)
  local e = hall()[i]
  local b = { { 'h', L('Прожитая жизнь', 'A finished life') } }
  if not e then b[2] = { 't', L('Подробности не сохранились.', 'No details are left.') }; return b end
  b[2] = { 't', T(e.n) .. ' (' .. e.b .. ' — ' .. e.d .. '), ' .. T(OBIT:get(e.k)[4]) .. '. ' .. lifeLine(e) .. '.' }
  b[3] = { 't', verdict(e.sc) .. ': ' .. e.sc .. '/100.' }
  if e.w then b[#b + 1] = { 't', '«' .. T(e.w) .. '»' } end
  for _, m in ipairs(e.x or {}) do b[#b + 1] = { 's', m[1] .. ' · ' .. S.L(m[2], m[3]) } end
  return b
end

-- "How to play" --------------------------------------------------------------------------------------------------------
-- entry 1: the first steps { name, advice }; entries 2..20: the paragraphs of a topic
--@GUIDE@
--@TOPICS@
local function stepDone(k, h)
  if k == 1 then return h.home ~= nil elseif k == 2 then return h.job ~= nil or h.mayor ~= nil elseif k == 3 then return h.shifts >= 6
  elseif k == 4 then return h.cash + h.bank >= 50 * RATE elseif k == 5 then return h.edu >= 2 or h.learnt > 0
  elseif k == 6 then local n = 0; for _, p in ipairs(h.pp) do if not p.kin then n = n + 1 end end; return n >= 2 end
  if #Z().al >= 3 or h.home and h.home.own then return true end
  for _, p in ipairs(h.pp) do if p.mate then return true end end
  return false
end
scr.help = function(k)
  local top = U.stack[#U.stack]
  local function open(n) return function() top[2] = n; U.page = 1 end end
  local list = topics()
  if not k then
    return { { 'h', L('Как играть', 'How to play') }, { 'img', 560, function(g, x, y, w)
      local cw = (w - 8) // 2
      for i, d in ipairs(list) do
        local bx, by = x + (i - 1) % 2 * (cw + 8), y + (i - 1) // 2 * 56
        U.round(bx, by, cw, 50)
        U.bold(bx + 8, by + 3, fit(T(d[1]), 17, cw - 14), 17)
        U.text(bx + 8, by + 27, fit(T(d[2]), 14, cw - 14), 14)
        U.hit(bx, by, cw, 50, open(i))
      end
    end } }
  end
  local b = { { 'h', T(list[k][1]) } }
  local t = GUIDE:get(k)
  if k > 1 then
    for _, s in ipairs(t) do b[#b + 1] = { 't', sums(T(s)) }; b[#b + 1] = { 'gap', 8 } end
  else
    local h = S.st and S.st.hero
    local live = h and not h.dead
    local told, next = 0, nil
    for i, s in ipairs(t) do
      local done = live and stepDone(i, h)
      b[#b + 1] = { 'img', 30, function(g, x, y)
        g:rect(x, y + 2, 20, 20)
        if done then U.fill(x + 4, y + 6, 12, 12) end
        U.bold(x + 32, y, sums(T(s[1])), 20)
      end }
      if not done and told < 4 then told = told + 1; b[#b + 1] = { 's', sums(T(s[2])) } end
      if live and not done and not next then
        next = i
        local to = i == 1 and 'home' or i == 2 and 'work' or i == 6 and 'people' or i == 7 and 'aims'
        if to then b[#b + 1] = { 'b', L('Перейти', 'Go there'), function() U.home('deals'); U.go(to) end } end
      end
    end
  end
  b[#b + 1] = { 'g', { L('Все темы', 'All topics'), open(nil) }, { L('Дальше', 'Next'), open(k % #list + 1) } }
  return b
end

-- Side buttons ---------------------------------------------------------------------------------------------------------
-- 1 turns the pages; the rest is done by the number
local function acts()
  return { {'Листать страницы', 'Turn pages'}, {'Прожить день', 'Live a day'}, {'Прожить неделю', 'Live a week'}, {'Назад', 'Back'},
    {'Сохранить игру', 'Save the game'}, {'Карта', 'Map'}, {'Место', 'Place'}, {'Герой', 'Hero'}, {'Дела', 'Affairs'}, {'Дневник', 'Journal'}, {'Ничего', 'Nothing'} }
end
local function press(a)
  if a == 2 or a == 3 then S.Day.live(a == 2 and 1 or 7)
  elseif a == 4 then U.back()
  elseif a == 5 then S.note(S.save() and L('Сохранено.', 'Saved.') or L('Не удалось записать на карту памяти', 'SD write failed'))
  elseif a == 6 then U.home('map') elseif a == 7 then U.home('place') elseif a == 8 then U.home('hero')
  elseif a == 9 then U.home('deals') elseif a == 10 then U.home('journal') end
end
local key0 = U.key
function U.key(k)
  local h = S.st and S.st.hero
  local top = U.stack[#U.stack]
  if (k == 'up' or k == 'down') and h and not h.dead and top and top[1] ~= 'map' and not U.bare[top[1]] then
    local ks = K().keys
    local a = ks[k] or 1
    if a > 1 and not (ks.page ~= false and U.pages > 1) then S.said = nil; press(a); return true end
  end
  return key0(k)
end
local which = 'up'
scr.keys = function()
  local ks = K().keys
  local list = acts()
  local cur = ks[which] or 1
  local b = { { 'h', L('Боковые кнопки', 'Side buttons') }, { 's', L('выберите кнопку, потом действие', 'choose a button, then an action') },
    tabs({ L('Верхняя', 'Upper') .. ': ' .. T(list[ks.up or 1]), L('Нижняя', 'Lower') .. ': ' .. T(list[ks.down or 1]) }, which == 'up' and 1 or 2, function(d) which = d == 1 and 'up' or 'down' end) }
  local g = { 'g' }
  for i, a in ipairs(list) do g[#g + 1] = { T(a), function() ks[which] = i; keepSave() end, cur == i } end
  b[#b + 1] = g
  b[#b + 1] = { 'g', { L('Сначала листать, если есть страницы', 'Turn pages first, if there are any'), function() ks.page = ks.page == false; keepSave() end, ks.page ~= false } }
  return b
end

-- The menu and the settings ------------------------------------------------------------------------------------------
scr.menu = function()
  local st = S.st
  return { { 'h', L('Меню', 'Menu') },
    { 'b', L('Сохранения', 'Saves'), go('slots') },
    { 'b', L('Миры и прожитые жизни', 'Worlds and finished lives'), function() rtab = 2; U.go('roster') end },
    { 'b', L('Боковые кнопки', 'Side buttons'), go('keys') },
    { 'b', L('Как играть', 'How to play'), go('help') },
    { 'b', L('Настройки', 'Settings'), go('settings') },
    { 'b', L('Новая жизнь', 'New life'), go('creator') },
    { 'b', L('Выйти в начало', 'Exit to the start screen'), function() S.save(); U.home('start') end },
    { 'b', L('Выйти из игры', 'Leave the game'), function()
      S.save()
      S.note(L('Всё записано. Если игра не закрылась, нажмите клавишу под экраном.', 'All saved. If the game is still open, press the pad under the screen.'))
      local function try(t) return t and (pcall(function() t:quit() end) or pcall(function() t.quit() end)) end
      local _ = try(ctx) or try(ctx and ctx.system)
    end },
    { 's', 'Life17 ' .. S.ver .. (st and L(' · мир #', ' · world #') .. st.seed or '') } }
end
scr.settings = function()
  return { { 'h', L('Настройки', 'Settings') },
    { 'b', L('Язык: русский', 'Language: English'), function() S.setLang(not S.ru) end },
    { 'b', L('Боковые кнопки: что делают', 'Side buttons: what they do'), go('keys') },
    { 'b', L('Состояние программы', 'Program status'), function() U.go('diag', #(S.saved() or '')) end } }
end
scr.diag = function(bytes)
  local st = S.st
  local mem = ctx and ctx.gc and ctx.gc.count and ctx.gc:count() or 0
  if mem < 100000 then mem = mem * 1024 end
  return { { 'h', L('Состояние программы', 'Program status') },
    { 'r', 'Lua', tostring(_VERSION) }, { 'r', L('Версия', 'Version'), S.ver },
    { 'r', L('Память', 'Memory'), string.format('%d KB', mem // 1024) }, { 'r', L('Тексты', 'Texts'), tostring(S.bankMode or '-') },
    { 'r', L('Размер сохранения', 'Save size'), (bytes or 0) .. ' B' },
    { 'r', L('Мир', 'World'), st and '#' .. st.seed .. ', ' .. #st.towns or '-' }, { 'gap', 10 },
    { 'b', L('Освободить память', 'Free memory'), function()
      hallC = nil
      if ctx and ctx.gc then pcall(function() ctx.gc:collect() end) end
    end } }
end
local start0 = scr.start
scr.start = function()
  local b = start0()
  table.insert(b, max(1, #b - 1), { 'g', { L('Сохранения', 'Saves'), go('slots') }, { L('Картотека', 'Library'), function() rtab = 3; U.go('roster') end },
    { L('Как играть', 'How to play'), go('help') }, { L('Настройки', 'Settings'), go('settings') } })
  return b
end
local n = #U.dealsMore
U.dealsMore[n + 1] = { {'Цели жизни', 'Life goals'}, 'aims' }
U.dealsMore[n + 2] = { {'Испытания', 'Challenges'}, 'dares' }
U.dealsMore[n + 3] = { {'Род', 'The house'}, 'clan', function() local z = S.st.fin; return z and #z.heads > 0 end }
S.on('night', function() hallC = nil end)
