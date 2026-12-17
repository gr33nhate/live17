-- 67_obit.lua: the last page and challenges. When a life is over the local paper says what it thinks of it: a headline, a portrait, what people said,
-- what was left undone. And a challenge may be taken at the start of a life: a rule to live by and a goal; its stars stay for ever
local V = App.V
local fl, min, max, round, clamp = App.math.fl, App.math.min, App.math.max, App.math.round, App.math.clamp
local L = V.L
local W, Law, Scene, Pol, Hero, K, Store = V.World, V.EduLaw, V.Scene, V.Politics, V.Hero, V.Tale, V.Store
local dice = Scene.dice
local function T(v) return L(v[1], v[2]) end
local function now() return V.elapsed or 0 end

-- ================================================================ challenges
-- check returns true = won, false = lost, nil = still going; a = what was written down at the start
local LIST = {
  { id = 'zero', t = {'С нуля','From nothing'}, x = {'Отдать всё до копейки и за пять лет иметь $3000.','Give away every cent and have $3,000 within five years.'}, go = function(p) p.cash = 0 end, f = function(p, a) if p.cash >= 3000 then return true end; if now() - a.d > 1826 then return false end end },
  { id = 'pure', t = {'Чистые руки','Clean hands'}, x = {'Двадцать лет без суда, тюрьмы и ночных дел.','Twenty years with no trial, no prison and no night work.'}, f = function(_, a) if Law.legalCase or (Law.prisonDays or 0) > 0 or (V.Street and V.Street.get().jobs or 0) > a.j then return false end; if now() - a.d >= 7305 then return true end end },
  { id = 'home', t = {'Домосед','Stay-at-home'}, x = {'Пятнадцать лет не покидать город, где вы сейчас.','Fifteen years without leaving the town you are in now.'}, f = function(_, a) if W.S(V.hero) ~= a.c then return false end; if now() - a.d >= 5479 then return true end end },
  { id = 'road', t = {'Перекати-поле','Tumbleweed'}, x = {'За десять лет побывать в двенадцати поселениях.','See twelve settlements within ten years.'}, f = function(_, a) if #V.Know.visitedCityIds() >= min(12, a.n) then return true end; if now() - a.d > 3652 then return false end end },
  { id = 'kids', t = {'Большой стол','A big table'}, x = {'Вырастить четверых детей.','Raise four children.'}, f = function(p) if #V.Family.kids >= 4 then return true end; if Hero.age(p) > 60 then return false end end },
  { id = 'mayor', t = {'Молодой мэр','The young mayor'}, x = {'Стать мэром до тридцати шести лет.','Become mayor before you are thirty-six.'}, f = function(p) if Pol.mayorCid > 0 then return true end; if Hero.age(p) >= 36 then return false end end },
  { id = 'free', t = {'Вольная птица','Free as a bird'}, x = {'Двенадцать лет без начальника и жалованья.','Twelve years with no boss and no wages.'}, f = function(_, a) if V.Jobs.current then return false end; if now() - a.d >= 4383 then return true end end },
  { id = 'ace', t = {'Мастер на все сто','A hundred out of a hundred'}, x = {'Довести одно ремесло до ста.','Bring one craft to a hundred.'}, f = function(p) for k, v in pairs(p.crafts or {}) do if k ~= 24 and v >= 100 then return true end end; if Hero.age(p) > 70 then return false end end },
  { id = 'rich', t = {'Четверть миллиона','A quarter of a million'}, x = {'Держать в кошельке $250 000.','Have $250,000 in your wallet.'}, f = function(p) if p.cash >= 250000 then return true end end },
  { id = 'old', t = {'Вековой дуб','The old oak'}, x = {'Дожить до восьмидесяти пяти.','Live to eighty-five.'}, f = function(p) if Hero.age(p) >= 85 then return true end end },
}
local M = { s = {} }; V.Dare = M
M.LIST = LIST
function M.stars() if not M.st then M.st = Store.kept('dares') end; return M.st end
function M.open() return not M.s.k and now() <= 90 and #(V.Clan and V.Clan.s.heads or {}) == 0 end
function M.take(i)
  local d = LIST[i]; if not M.open() then return false end
  return App.tx(function()
    local n = 0; for _, t in ipairs(W.Cities()) do if not t.ghost then n = n + 1 end end
    M.s = { k = i, d = now(), c = W.S(V.hero), j = V.Street and V.Street.get().jobs or 0, n = max(3, n - 1) }
    if d.go then d.go(V.person) end
    V.log(L('Испытание', 'A challenge'), T(d.t) .. '. ' .. T(d.x)); return true
  end)
end
local function over(won)
  local s = M.s; local d = LIST[s.k]; s.st = won and 2 or 1
  if won then
    local st = M.stars(); local new = not st[d.id]; st[d.id] = (st[d.id] or 0) + 1; Store.keep('dares', st); if new and V.Odds then V.Odds.xp(60) end
    V.Past.add(L('Испытание пройдено: ', 'A challenge met: ') .. T(d.t) .. '.', true); V.log(L('Испытание', 'A challenge'), T(d.t) .. L(': звезда ваша, навсегда.', ': the star is yours, for ever.')); Pol.addFame(W.S(V.hero) or 1, 8)
  else V.log(L('Испытание', 'A challenge'), T(d.t) .. L(': не вышло. Жизнь продолжается без зрителей.', ': it did not work out. Life goes on without an audience.')) end
end
local function check(led)
  local s, p = M.s, V.person; if not s.k or s.st or not p.alive then return end
  local r = LIST[s.k].f(p, s); if r == nil then return end
  over(r); if led then led.stopReason = r and L('Испытание пройдено: ', 'Challenge met: ') .. T(LIST[s.k].t) or L('Испытание сорвано', 'The challenge is lost') end
end
M.check = check
function M.heir() M.s = {} end
local function star(x, y, r, full)
  local pts = {}
  for i = 0, 10 do local a = -math.pi / 2 + i * math.pi / 5; local q = i % 2 == 0 and r or r * 0.42; pts[#pts + 1] = x + q * math.cos(a); pts[#pts + 1] = y + q * math.sin(a) end
  if full then for k = 1, #pts - 2, 2 do for j = 0, 3 do local f = j / 4; V.line(x + (pts[k] - x) * (1 - f), y + (pts[k + 1] - y) * (1 - f), x + (pts[k + 2] - x) * (1 - f), y + (pts[k + 3] - y) * (1 - f)) end end
  else for k = 1, #pts - 2, 2 do V.line(pts[k], pts[k + 1], pts[k + 2], pts[k + 3]) end end
end
local function drawDares()
  local s, st = M.s, M.stars(); local n = 0; for _, d in ipairs(LIST) do if st[d.id] then n = n + 1 end end
  V.header(L('Испытания', 'Challenges'), L('звёзд ', 'stars ') .. n .. L(' из ', ' of ') .. #LIST)
  local y = 74
  if s.k then local d = LIST[s.k]
    y = V.wrap((s.st == 2 and L('Пройдено: ', 'Met: ') or s.st == 1 and L('Сорвано: ', 'Lost: ') or L('Вы взялись: ', 'You have taken: ')) .. T(d.t) .. '. ' .. T(d.x), y, 444, 23) + 6
  else y = V.wrap(M.open() and L('Одно на жизнь, взять можно в первые три месяца. Звёзды остаются навсегда.', 'One for a life, to be taken in the first three months. Stars stay for ever.') or L('Испытание берут в первые три месяца новой жизни.', 'A challenge is taken in the first three months of a new life.'), y, 444, 23) + 6 end
  for i, d in ipairs(LIST) do
    local free = M.open()
    if free then V.btn(8, y, 464, 52, '', function() V.confirm(T(d.t) .. '?', T(d.x), function() M.take(i) end, L('Берусь', 'I take it')) end) else V.card(8, y, 464, 52) end
    star(30, y + 26, 13, st[d.id]); V.bold(54, y + 5, T(d.t), 400, 18); V.text(54, y + 28, T(d.x), 408, 15); y = y + 56
  end
  V.bottom(V.go(M.open() and 'deals' or 'self'))
end

-- ================================================================ the last page
local HEAD = {
  mayor = { {'Город снял шляпу','The town takes off its hat'}, {'Кабинет пуст, часы идут','The office is empty, the clock goes on'} },
  opus = { {'Осталась вещь','The thing remains'}, {'Мастер вышел на минуту','The maker has stepped out for a minute'} },
  rich = { {'Богатство осталось дома','The fortune stayed at home'}, {'Карманов там нет','There are no pockets there'} },
  crook = { {'Весь город спит спокойно','The whole town sleeps soundly'}, {'Полиция прислала венок','The police sent a wreath'} },
  star = { {'Занавес','Curtain'}, {'Зал не расходится','The audience will not leave'} },
  poor = { {'Ничего не осталось, кроме хороших слов','Nothing is left but kind words'}, {'Ушёл человек с дырявым карманом','Gone, with a hole in the pocket'} },
  plain = { {'Соседи заметили тишину','The neighbours noticed the silence'}, {'Чайник остыл','The kettle has gone cold'} },
}
local SAID = {
  mayor = {'«Ямы при нём были те же, но он хотя бы знал каждую», говорит дворник.','"The potholes were the same, but each was known by name," says the street sweeper.'},
  opus = {'«Я спросил, сколько осталось. Мне ответили: ещё чуть-чуть. Двадцать лет», говорит сосед.','"I asked how much was left. A little more, I was told. Twenty years," says a neighbour.'},
  rich = {'«Чаевые давали точно, до цента. Мы это уважали», говорит официант.','"The tips were exact, to the cent. We respected that," says a waiter.'},
  crook = {'«Мои часы вернулись по почте. С запиской, что они спешат», говорит судья.','"My watch came back by post. With a note that it was fast," says the judge.'},
  star = {'«Я был на всех выступлениях. Даже на тех, где просто покупали хлеб», говорит поклонник.','"I was at every performance. Even the ones that were just buying bread," says an admirer.'},
  poor = {'«Мне отдали последний пирожок. Я только потом понял, что последний», говорит мальчик.','"I was given the last pie. Only later did I understand it was the last," says a boy.'},
  plain = {'«Каждое утро мы кивали друг другу. Сегодня я кивнул двери», говорит почтальон.','"Every morning we nodded to each other. Today I nodded to the door," says the postman.'},
}
local O = {}; V.Obit = O
function O.score()
  local p, n = V.person, 0
  local m = V.Clan and V.Clan.s.m or {}
  local function add(x) n = n + x end
  add(min(20, fl(Hero.age(p) / 4))); add(min(15, fl(math.log(max(1, m.top or p.cash)) * 1.3))); add(min(12, fl((m.fame or 0) / 8))); add(m.opus and 10 or 0); add(m.mayor and 8 or 0)
  add(min(9, #V.Family.kids * 3)); add(V.Family.p and V.Family.p.st >= 2 and 5 or 0); add(V.Pal and V.Pal.e and V.Pal.e.cl >= 50 and 6 or 0)
  local D = V.Dream; for _, q in ipairs(D and D.past or {}) do add((q[2] or 0) * 2) end; if D and D.s and D.s.st then add(D.s.st * 2) end
  if M.s.st == 2 then add(6) end; if V.Secret and (V.Secret.s.fin or 0) >= 2 then add(4) end
  add(-min(15, fl((m.cell or 0) / 26)))
  return clamp(n, 1, 100)
end
function O.came() -- how many people came to the funeral
  local n = 1; for _, c in ipairs(V.Know.contacts) do if (c.trust or 0) >= 30 then n = n + 1 end end
  local f = W.S(V.hero) and Pol.getFame(W.S(V.hero)) or 0
  return n + #V.Family.kids + (V.Family.p and 1 or 0) + (V.Pal and V.Pal.alive() and 1 or 0) + max(0, f) * 4 + (V.Foe and V.Foe.e and 1 or 0)
end
local VERDICT = { {85,{'Жизнь, о которой пишут книги','A life they write books about'}}, {65,{'Большая жизнь','A great life'}}, {45,{'Хорошая жизнь','A good life'}}, {25,{'Обычная жизнь, а их ещё поискать','An ordinary life, and those are hard to find'}}, {0,{'Короткий черновик','A short draft'}} }
function O.verdict(n) for _, v in ipairs(VERDICT) do if n >= v[1] then return T(v[2]) end end end
local function undone()
  local out = {}
  if V.Dream and V.Dream.s and not V.Dream.s.st then out[#out + 1] = L('мечта «', 'the dream "') .. V.Dream.title() .. L('»', '"') end
  if V.Opus and V.Opus.s.k and not V.Opus.s.fin then out[#out + 1] = L('«', '"') .. T(V.Opus.LIST[V.Opus.s.k].t) .. L('», шаг ', '", step ') .. V.Opus.s.st .. L(' из 5', ' of 5') end
  if V.Secret and V.Secret.s.k and not V.Secret.s.fin then out[#out + 1] = L('одна тайна', 'one secret') end
  if V.Pal and V.Pal.e and V.Pal.e.me then out[#out + 1] = L('долг другу ', 'a debt to a friend, ') .. V.dollars(V.Pal.e.me) end
  if V.Fork and V.Fork.s.w then out[#out + 1] = L('непрочитанное письмо самому себе', 'an unread letter to oneself') end
  return out
end
local function draw()
  local p = V.person; if not p then V.screen = 'start'; return end
  local hall = V.Clan and V.Clan.hall() or {}; local last = hall[#hall]; local k = last and last.n == p.name and last.k or 'plain'
  local seed = (p.birthY or 1900) * 7 + V.year
  V.bold(16, 8, L('ВЕЧЕРНИЙ ЛИСТОК', 'THE EVENING SHEET'), 448, 30, true)
  V.line(10, 44, 470, 44); V.line(10, 47, 470, 47)
  V.text(16, 51, W.shortPlace(V.hero) .. ' · ' .. V.year .. L(' · цена: одна слеза', ' · price: one tear'), 448, 16, true)
  V.line(10, 73, 470, 73)
  V.bold(16, 84, T(HEAD[k][seed % 2 + 1]), 448, 28, true)
  local y = 128
  V.box(14, y, 152, 166); V.box(17, y + 3, 146, 160); Hero.portrait(20, y + 5, p, 1.38)
  V.bold(180, y, p.name, 286, 22); V.text(180, y + 30, Hero.birthYear(p) .. '–' .. V.year, 286, 19)
  V.wrapAt((Law.epitaph():gsub('%.$', '')) .. '.', 180, y + 58, 284, 22, 3)
  V.wrapAt(L('Проводить пришли: ', 'Came to say goodbye: ') .. O.came() .. L(' чел.', '.'), 180, y + 130, 284, 22, 1)
  y = 304
  y = V.wrap(T(SAID[k]), y, 448, 22, 3) + 4
  local e = V.Pal and V.Pal.alive() and V.Pal.e
  if e and e.cl >= 40 then y = V.wrap(L('«Мы познакомились глупо и прожили хорошо», говорит друг, ', '"We met in a silly way and lived in a good one," says the friend, ') .. e.n .. '.', y, 448, 22, 3) + 4 end
  local f = V.Foe and V.Foe.e
  if f and not f.st and f.h >= 30 then y = V.wrap(L('«С кем мне теперь ссориться?» говорит враг, ', '"Whom shall I quarrel with now?" says the enemy, ') .. f.n .. '.', y, 448, 22, 2) + 4 end
  local big = {}
  for i = 2, #V.Past.life do local q = V.Past.life[i]; if q[4] then big[#big + 1] = q end end
  for i = max(1, #big - fl((506 - y) / 46)), #big do if y < 520 then V.bold(16, y, tostring(big[i][2]), 54, 17); y = V.wrapAt(big[i][3], 74, y, 390, 20, 2) + 3 end end
  local u = undone()
  if u[1] and y < 530 then y = V.wrap(L('Осталось: ', 'Left undone: ') .. table.concat(u, ', ') .. '.', y + 2, 448, 21, 2) + 4 end
  local n = O.score()
  V.line(10, 584, 470, 584); V.bold(16, 594, O.verdict(n), 350, 22); V.bold(376, 590, n .. '/100', 90, 28)
  for i = 0, 4 do star(34 + i * 40, 644, 15, n >= 10 + i * 18) end
  if M.s.k then V.text(230, 634, T(LIST[M.s.k].t) .. (M.s.st == 2 and L(': пройдено', ': met') or L(': нет', ': no')), 238, 17) end
  V.bottom(V.go('bio_end'))
end
K.menu(function() local s = M.s; return s.k and L('Испытание: ', 'Challenge: ') .. V.lower(T(LIST[s.k].t)) .. (s.st == 2 and L(' · пройдено', ' · met') or s.st == 1 and L(' · сорвано', ' · lost') or '') or L('Испытания', 'Challenges'), V.go('dares') end)
App.reg('obit', {
  reset = function() M.s, M.st = {}, nil end,
  week_end = function(_, led) check(led) end,
  extra = function() return { s = M.s } end, setExtra = function(x) M.s = x.s or {} end,
  deal_cards = function(cards) if M.open() then table.insert(cards, min(#cards + 1, 3), { L('Испытания: взять одно на жизнь', 'Challenges: take one for a life'), V.go('dares') }) end end,
  screens = { obit = draw, dares = drawDares },
})
