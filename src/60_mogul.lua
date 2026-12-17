-- 60_mogul.lua: big stakes for the rich. A bank lives by other people's money and dies of a rumour; a railway eats a fortune
-- before the first ticket; a newspaper brings little money and a lot of power. Each can bring a lot and each can ruin its owner
local V = App.V
local fl, min, max, round, clamp = App.math.fl, App.math.min, App.math.max, App.math.round, App.math.clamp
local L = V.L
local W, Law, Scene, Pol, Know, Civic = V.World, V.EduLaw, V.Scene, V.Politics, V.Know, V.Civic
local dice = Scene.dice
local function T(v) return L(v[1], v[2]) end
local function now() return V.elapsed or 0 end
local function title(cid) return W.title(W.Cities()[cid]) end
-- s.b bank { c town, cap own money, dep deposits, lv 1..3 how boldly it lends, tr trust 0..100, own taken by the owner, w last profit }
-- s.r railways { id, a b towns, path, cost, p 0..100 built, paid, q track 1..10, fare -1..1, w, stop } ; s.p newspaper { c, circ, cr credit 0..100, tone 1..3, w, d day of the last campaign }
local M = { s = { r = {}, n = 1 } }; V.Mogul = M
M.BANK, M.PAPER, M.CHARTER = 80000, 25000, 12000
local function sum(n) local s = n >= 1e6 and 50000 or n >= 1e5 and 5000 or n >= 1e4 and 500 or n >= 1000 and 50 or 5; return max(5, round(n / s) * s) end
M.sum = sum
local function short(n) local p = V.person; if p.cash < n then V.err = L('Нужно ', 'You need ') .. V.dollars(n) .. '.'; return true end end
local function pay(n) V.person.cash = max(0, V.person.cash - n) end
local function stat(i) return V.person.stats[i] or 5 end
local function try(i, base) return dice(100) <= clamp(base + stat(i) * 6, 6, 93) end
local function eco(cid) return Civic.econState(W.Cities()[cid]).id end
local function log(h, s) V.log(h, s) end
-- the treasury takes a third of what is above a thousand a week
local function taxed(n) return n > 1000 and round(1000 + (n - 1000) * 0.67) or n end
function M.worth() local s, n = M.s, 0; if s.b then n = n + M.bankValue(s.b) end; if s.p then n = n + M.paperValue(s.p) end; for _, r in ipairs(s.r) do n = n + M.railValue(r) end; return n end

-- ================================================================ the bank
local LEND = { { {'осторожно','with care'}, 0.5, 0.135, 0.4, 2 }, { {'как все','like everybody'}, 0.74, 0.138, 1, 6 }, { {'жадно','greedily'}, 0.88, 0.152, 1.25, 7 } } -- part lent out, interest, losses, runs in ten thousand weeks
M.LEND = LEND
function M.loans(b) return max(0, round((b.cap + b.dep) * LEND[b.lv][2]) - (b.own or 0)) end
function M.vault(b) return max(0, b.cap + b.dep - M.loans(b) - (b.own or 0)) end
function M.bankValue(b) return max(0, round(b.cap * (0.75 + b.tr / 250) - (b.own or 0))) end
function M.openBank()
  local p, cid = V.person, W.S(V.hero); local t = cid and W.Cities()[cid]
  if not t or t.ghost or (t.class or 1) < 3 then V.err = L('Банк открывают в большом городе: в деревне деньги держат в валенке.', 'A bank needs a big town: in a village money lives in a boot.'); return false end
  if p.traits and p.traits.record then V.err = L('С судимостью банк открыть не дадут. Ограбить, говорят, проще.', 'No charter with a criminal record. Robbing one, they say, is easier.'); return false end
  if short(M.BANK) then return false end
  return App.tx(function()
    pay(M.BANK); M.s.b = { c = cid, cap = M.BANK - M.CHARTER, dep = 0, lv = 2, tr = clamp(42 + fl(Pol.getFame(cid) / 4), 20, 65), own = 0, w = 0, y = V.year }
    log(L('Банк', 'The bank'), title(cid) .. L(': двери открыты. Первый вкладчик принёс монету и просил показать, где она будет лежать.', ': the doors are open. The first customer brought a coin and asked to see where it would lie.'))
    if V.Past then V.Past.add(L('Открыт свой банк, город ', 'Opened a bank of one\'s own in ') .. title(cid) .. '.') end
    return true
  end)
end
-- the town does not carry endless money to one door
function M.depTarget(b) return min(b.cap * (0.6 + 0.085 * b.tr), Pol.flow(b.c).pay * 2) end
function M.ruin(why)
  local b, p = M.s.b, V.person; if not b then return 0 end
  local owe = round((b.own or 0) + b.dep * 0.04); local got = min(p.cash, owe); pay(got)
  Pol.addFame(b.c, -35); if M.s.p then M.s.p.cr = max(5, M.s.p.cr - 15) end
  if (b.own or 0) > 0 or b.lv == 3 or got < owe then Law.openCase(b.c, L('Крах банка', 'The fall of a bank'), sum(max(500, (owe - got) * 0.2)), 30 + ((b.own or 0) > b.cap * 0.3 and 60 or 0), 7) end
  if V.Past then V.Past.add(L('Лопнул банк, город ', 'The bank failed in ') .. title(b.c) .. '.') end
  log(L('Банк', 'The bank'), title(b.c) .. ': ' .. why); M.s.b = nil
  return got
end
local function bankWeek(b, led)
  local e, d = eco(b.c), LEND[b.lv]
  local loans = M.loans(b)
  local to = M.depTarget(b); b.dep = max(0, round(b.dep + (to - b.dep) * (to > b.dep and 0.06 or 0.14)))
  local got = loans * d[3] / 52 - b.dep * 0.045 / 52 - 35 - (b.cap + b.dep) * 0.011 / 52
  local bad = dice(8) == 1 and loans * dice(9) / 1000 * d[4] * (e == 'decline' and 3 or e == 'boom' and 0.5 or 1) or 0
  if bad > b.cap * 0.02 then log(L('Банк', 'The bank'), L('Должник уехал за границу в одних туфлях. Списано ', 'A debtor has gone abroad in his slippers. Written off: ') .. V.dollars(round(bad)) .. '.') end
  b.w = taxed(round(got - bad)); b.cap = round(b.cap + b.w)
  local own = (b.own or 0) / max(1, b.cap)
  b.tr = clamp(b.tr + (b.w >= 0 and 0.25 or -0.5) + ({ 0.15, 0, -0.14 })[b.lv] - (own > 0.25 and 0.5 or 0) - (e == 'decline' and 0.3 or 0) + (60 - b.tr) * 0.004, 2, 95)
  if led then led.bizProfit = (led.bizProfit or 0) + b.w end
  if b.cap < max(2000, b.dep * 0.03) then M.ruin(L('своих денег не осталось, чужие кончились тоже.', 'its own money ran out, and so did the other people\'s.')); if led then led.stopReason = L('Ваш банк лопнул', 'Your bank has failed') end; return end
  -- rumours: greed, hard times, low trust, and the owner's hand in the till
  local k = d[5] * (e == 'decline' and 3 or 1) * (b.tr < 35 and 3 or b.tr > 70 and 0.6 or 1) * (own > 0.4 and 2.5 or 1)
  if b.dep > b.cap and dice(10000) <= k and not Scene.q[1] then
    M.run(b); if led then led.stopReason = L('У вашего банка очередь до угла', 'There is a queue round the corner at your bank') end
  end
end
function M.run(b) local n = sum(b.dep * (30 + dice(30)) / 100); return Scene.push('mg_run', { c = b.c, sum = n, m = V.dollars(n) }) end
-- the money is paid out: from the vault first, then from the owner's pocket; the rest of it is the end
local function payout(b, n)
  local v = M.vault(b); local lack = max(0, n - v)
  if lack > V.person.cash then local got = M.ruin(L('касса опустела в четверг, к обеду.', 'the till was empty on Thursday, by lunch.')); return L('Денег хватило до сорок третьего в очереди. Сорок четвёртый позвал прокурора. Банка больше нет, вы отдали ', 'The money lasted until the forty-third in the queue. The forty-fourth fetched the prosecutor. The bank is no more; you paid ') .. V.dollars(got) .. '.' end
  pay(lack); b.cap = b.cap + lack; b.dep = max(0, b.dep - n); b.tr = clamp(b.tr + 14, 0, 95)
  return L('Выдали всем, до копейки. К вечеру половина вернулась с теми же деньгами и виноватыми лицами.', 'Everybody was paid to the last cent. By evening half of them were back with the same money and guilty faces.') .. (lack > 0 and L(' Своих вы доложили ', ' You added of your own ') .. V.dollars(lack) .. '.' or '')
end
function M.move(n) -- money in (n > 0) or out
  local b, p = M.s.b, V.person; if not b then return false end
  if n > 0 then if short(n) then return false end elseif b.cap + n < max(20000, b.dep * 0.08) or M.vault(b) < -n then V.err = L('Закон велит держать своих денег не меньше 8% от вкладов, и они должны лежать в сейфе, а не в кредитах.', 'The law wants 8% of the deposits in your own money, and it must lie in the vault, not in loans.'); return false end
  return App.tx(function() p.cash = p.cash - n; b.cap = b.cap + n; return true end)
end
function M.borrow(n) -- the owner's hand in the till: no papers, no questions, until somebody asks
  local b, p = M.s.b, V.person; if not b then return false end
  if n > 0 then
    if n > M.vault(b) * 0.7 then V.err = L('Столько в сейфе нет: остальное роздано в долг.', 'The vault does not hold so much: the rest is lent out.'); return false end
    if (b.own or 0) + n > b.cap then V.err = L('Кассир побледнел и спрятал ключ. Больше своего капитала он не даст.', 'The cashier turned pale and hid the key. He gives no more than your own capital.'); return false end
  else n = -min(-n, b.own or 0); if n == 0 or short(-n) then return false end end
  return App.tx(function() p.cash = p.cash + n; b.own = (b.own or 0) + n; return true end)
end

-- ================================================================ the railway
local function size(cid) return Pol.flow(cid).pay / 1000 end
-- what a full week brings before costs, and what the rails cost: hills and rivers are paid for separately
function M.railFull(a, b, len) return 28 * math.sqrt(size(a) + size(b)) * (0.75 + min(len, 14) / 16) end
local function railCost(a, b, path)
  local n = 0
  for k = 2, #path do local i = path[k]; n = n + (({ 1, 1.45, 2.3 })[W.T(i) or 1] or 1) + (W.stream(i, path[k - 1]) and 0.8 or 0) end
  return sum((n * 21000 + 60000) * (0.55 + math.sqrt(size(a) + size(b)) / 150))
end
function M.find(id) for k, r in ipairs(M.s.r) do if r.id == id then return r, k end end end
-- up to five towns that can be reached along the roads from here
function M.routes()
  local cid = W.S(V.hero); if not cid or W.Cities()[cid].ghost then return {} end
  local c = M.cache; if c and c.c == cid and c.d == now() and c.n == #M.s.r then return c.l end
  local l, seen = {}, { [cid] = true }
  for _, r in ipairs(M.s.r) do if r.a == cid then seen[r.b] = true elseif r.b == cid then seen[r.a] = true end end
  for _ = 1, 5 do
    local path = W.roadPath(W.cityHex(cid), function(i) local q = W.S(i); return q and not seen[q] and not W.Cities()[q].ghost end)
    if not path then break end
    local to = W.S(path[1]); seen[to] = true
    local x, y = W.Cities()[cid], W.Cities()[to]
    local old = x.railNet and x.railNet == y.railNet and x.station and y.station or false
    if #path <= 16 then l[#l + 1] = { b = to, path = path, old = old, cost = round(railCost(cid, to, path) * (old and 1.15 or 1)), full = M.railFull(cid, to, #path - 1) } end
    if V.pause then V.pause() end
  end
  M.cache = { c = cid, d = now(), n = #M.s.r, l = l }
  return l
end
local FARE = { [-1] = { {'дёшево','cheap'}, 0.82, 1.14 }, [0] = { {'обычно','usual'}, 1, 1 }, [1] = { {'дорого','dear'}, 1.22, 0.79 } }
M.FARE = FARE
function M.take(r) -- takings and costs of an ordinary week
  local f = FARE[r.fare or 0]
  local k = ({ boom = 1.18, stable = 1, stagnant = 0.9, decline = 0.66 })
  local full = r.full * ((k[eco(r.a)] or 1) + (k[eco(r.b)] or 1)) / 2
  return full * f[2] * min(1.05, f[3]) * (0.7 + 0.03 * r.q), full * 0.34 + r.cost * 0.034 / 52
end
function M.railValue(r) return round(r.p < 100 and (r.paid or 0) * 0.45 or r.cost * (0.45 + 0.04 * r.q)) end
function M.railFix(r) return sum(r.cost * 0.009 * (10 - r.q)) end
function M.lay(q)
  local s, cid = M.s, W.S(V.hero)
  if #s.r >= 4 then V.err = L('Четыре дороги, а вы один. Пятую министр уже не подпишет.', 'Four railways and only one of you. The minister will not sign a fifth.'); return false end
  local first = q.old and q.cost or sum(q.cost * 0.2); if short(first) then return false end
  return App.tx(function()
    pay(first); local r = { id = s.n, a = cid, b = q.b, path = q.path, cost = q.cost, full = round(q.full), p = q.old and 100 or 0, paid = first, q = q.old and 7 or 10, fare = 0, w = 0, y = V.year, weeks = 10 + 4 * (#q.path - 1) }
    s.n = s.n + 1; s.r[#s.r + 1] = r; M.cache = nil
    log(L('Железная дорога', 'The railway'), M.line(r) .. (q.old and L(': дорога ваша, вместе с буфетом и свистком.', ': the line is yours, with the buffet and the whistle.') or L(': первый рельс лёг ровно. Второй немного спорил.', ': the first rail lay straight. The second argued a little.')))
    if V.Past then V.Past.add((q.old and L('Куплена железная дорога: ', 'Bought a railway: ') or L('Начата железная дорога: ', 'Began a railway: ')) .. M.line(r) .. '.') end
    return true
  end)
end
function M.line(r) return title(r.a) .. ' – ' .. title(r.b) end
local function railWeek(r, p, led)
  if r.p < 100 then
    if r.stop and r.stop > now() then return end
    local n = round(r.cost * 0.8 / r.weeks)
    if p.cash < n then if not r.dry then log(L('Железная дорога', 'The railway'), M.line(r) .. L(': рабочим нечем платить, стройка встала.', ': there is no money for the workers, the building has stopped.')) end; r.dry = true; return end
    r.dry = nil; pay(n); r.paid = r.paid + n; r.p = min(100, r.p + 100 / r.weeks)
    if led then led.bizProfit = (led.bizProfit or 0) - n end
    if r.p >= 99.5 then r.p = 100; W.layRail(r.path); Pol.addFame(r.a, 20); Pol.addFame(r.b, 20); Civic.refresh()
      if not Scene.push('mg_open', { c = r.b, id = r.id, m = M.line(r) }) then log(L('Железная дорога', 'The railway'), M.line(r) .. L(': движение открыто.', ': the line is open.')) end
      if led then led.stopReason = L('Ваша дорога открыта', 'Your railway is open') end end
    return
  end
  local got, out = M.take(r)
  if r.stop and r.stop > now() then got = 0 else r.stop = nil end
  got = got * (88 + dice(24)) / 100 * (r.ex and 1.3 or 1); if r.ex then r.ex = r.ex - 1; if r.ex <= 0 then r.ex = nil end end
  r.w = taxed(round(got - out)); if r.w >= 0 then p.cash = p.cash + r.w else pay(-r.w) end
  if led then led.bizProfit = (led.bizProfit or 0) + r.w end
  if dice(16) == 1 then r.q = max(1, r.q - 1) end
  if r.q <= 6 and dice(1000) <= (7 - r.q) * 7 and not Scene.q[1] then Scene.push('mg_crash', { c = r.a, id = r.id, m = M.line(r) }); r.stop = now() + 21; if led then led.stopReason = L('Крушение на вашей дороге', 'A crash on your railway') end end
end

-- ================================================================ the newspaper
local TONE = { { {'честно','honest'}, 1 }, { {'крикливо','loud'}, 1 }, { {'как велят','as told'}, 1 } }
M.TONE = TONE
function M.readers(cid) local n, co = 0, W.Cities()[cid].country; for i, t in ipairs(W.Cities()) do if not t.ghost and t.d then n = n + (t.d.work or 0) ^ 0.7 * (i == cid and 2.2 or t.country == co and 1 or 0.25) end end; return 58 * math.sqrt(n) end
function M.paperTarget(q) local n = q.reach or 3000; return n * (q.tone == 1 and 0.25 + q.cr / 110 or q.tone == 2 and 0.45 + q.cr / 130 or 0.4 + q.cr / 220) * (1 + min(0.3, (q.star or 0) / 100)) end
function M.paperValue(q) return round(6000 + q.circ * 2.6 * (0.5 + q.cr / 100)) end
local function paperWeek(q, p, led)
  q.reach = round(M.readers(q.c))
  local to = M.paperTarget(q); q.circ = max(200, round(q.circ + (to - q.circ) * (to > q.circ and 0.045 or 0.09) + q.circ * (dice(7) - 4) / 200))
  q.cr = clamp(q.cr + (q.tone == 1 and (82 - q.cr) * 0.012 or q.tone == 2 and (22 - q.cr) * 0.016 or (34 - q.cr) * 0.014), 3, 97)
  local e = eco(q.c); local ads = e == 'decline' and 0.72 or e == 'boom' and 1.2 or 1
  local got = q.circ * 0.042 * ads * (({ 0.97, 1.1, 1 })[q.tone]) + (q.tone == 3 and 70 or 0)
  q.w = taxed(round(got - 185 - q.circ * 0.0135)); if q.w >= 0 then p.cash = p.cash + q.w else pay(-q.w) end
  if led then led.bizProfit = (led.bizProfit or 0) + q.w end
  -- the owner is known wherever the paper is read
  if fl(now() / 7) % 8 == 0 then local n = q.cr >= 60 and 2 or q.cr < 25 and -1 or 1; for c in pairs(Pol.fame) do if n < 0 or Pol.getFame(c) < 60 then Pol.addFame(c, n) end end end
  if dice(1000) <= (q.tone == 2 and 14 or q.tone == 1 and 4 or 2) and not Scene.q[1] then M.suit(q) end
end
function M.suit(q, who) local n = V.Foe.somebody(nil, dice(2) == 1); local m = sum(1500 + q.circ * 0.35); return Scene.push('mg_suit', { n = who or n, c = q.c, sum = m, m = V.dollars(m) }) end
function M.openPaper()
  local cid = W.S(V.hero); local t = cid and W.Cities()[cid]
  if not t or t.ghost or (t.class or 1) < 2 then V.err = L('Здесь все новости и так знают, причём раньше.', 'Everybody here knows all the news already, and sooner.'); return false end
  if short(M.PAPER) then return false end
  return App.tx(function()
    pay(M.PAPER); local reach = round(M.readers(cid)); M.s.p = { c = cid, reach = reach, circ = round(reach * 0.16), cr = 50, tone = 1, w = 0, d = -99, y = V.year }
    log(L('Газета', 'The newspaper'), L('Первый номер вышел с опечаткой в названии. Его раскупили коллекционеры.', 'The first issue came out with a misprint in its own name. Collectors bought it up.'))
    if V.Past then V.Past.add(L('Основана своя большая газета, город ', 'Founded a great newspaper in ') .. title(cid) .. '.') end; return true
  end)
end
-- what one can do with a newspaper once in two weeks: name, odds, work
local function enemyFirm() if not V.Rival then return end; for _, f in ipairs(V.Biz.firms) do local r = V.Rival.of(f); if r and r.m ~= 'gone' then return f, r end end end
M.DO = {
  { {'Расследование','An investigation'}, function() return clamp(28 + stat(4) * 6, 10, 92) end, function(q)
      q.cr = min(97, q.cr + 9); q.circ = round(q.circ * 1.08); Pol.addFame(q.c, 6); return L('Нашли мост, который построили дважды, и оба раза на бумаге. Номер читали вслух. Доверие +9.', 'You found a bridge built twice, both times on paper. The issue was read aloud. Credit +9.') end, function(q)
      M.suit(q); return L('Мост оказался на месте. Подрядчик пришёл с линейкой и адвокатом.', 'The bridge turned out to be there. The contractor came with a ruler and a lawyer.') end },
  { {'Сенсация из ничего','A sensation out of nothing'}, function() return clamp(45 + stat(5) * 5, 10, 94) end, function(q)
      q.circ = round(q.circ * 1.16); q.cr = max(3, q.cr - 8); return L('«Рыба предсказала погоду». Раскупили к девяти утра. Рыбу просят дать интервью. Доверие -8.', '"Fish foretells weather." Sold out by nine. The fish is asked for an interview. Credit -8.') end, function(q)
      q.cr = max(3, q.cr - 13); return L('Рыба ошиблась, и весь город вышел без зонтов. Доверие -13.', 'The fish was wrong and the whole town went out without umbrellas. Credit -13.') end },
  { {'Портрет хозяина на первой полосе','The owner\'s portrait on page one'}, function(q) return clamp(20 + round(q.cr * 0.6) + stat(5) * 2, 10, 94) end, function(q)
      for c, t in ipairs(W.Cities()) do if not t.ghost and (c == q.c or t.country == W.Cities()[q.c].country) then Pol.addFame(c, c == q.c and 12 or 6) end end; q.cr = max(3, q.cr - 4); return L('Вас узнают на улице. Портрет удачный: художник его не с вас рисовал. Известность выросла по всей стране.', 'You are recognised in the street. It is a good portrait: the artist did not draw it from you. Your fame grew all over the country.') end, function(q)
      q.cr = max(3, q.cr - 7); Pol.addFame(q.c, -4); return L('К вечеру всем портретам пририсовали усы, даже тем, где усы были.', 'By evening every portrait had a moustache drawn on, even those that already had one.') end },
  { {'Утопить соперника','Sink the rival'}, function(q) return clamp(25 + round(q.cr * 0.4) + stat(4) * 3, 8, 92) end, function(q)
      local f, r = enemyFirm(); r.s = max(5, r.s - 18); r.sh = min(95, r.sh + 9); q.cr = max(3, q.cr - 5); return L('Статья называлась «Кто моет пол у ', 'The article was called "Who scrubs the floor at ') .. r.n .. L('». Никто. Покупатели перешли улицу.', '\'s". Nobody. The buyers crossed the street.') end, function(q)
      local _, r = enemyFirm(); q.cr = max(3, q.cr - 9); M.suit(q, r.n); return L('Пол оказался чистым. Вас пригласили проверить и подали в суд.', 'The floor was clean. You were invited to check it, and then sued.') end, function() return enemyFirm() ~= nil end, {'нет соперников в бизнесе','no business rivals'} },
  { {'Успокоить вкладчиков банка','Calm the bank\'s depositors'}, function(q) return clamp(15 + round(q.cr * 0.8), 8, 95) end, function(q)
      local b = M.s.b; b.tr = min(95, b.tr + 12); q.cr = max(3, q.cr - 3); return L('«Сейф осмотрен: полон, сух, без мышей». Деньги понесли назад. Доверие к банку +12.', '"Vault inspected: full, dry, free of mice." People brought their money back. Trust in the bank +12.') end, function(q)
      local b = M.s.b; b.tr = max(2, b.tr - 8); return L('Город задумался, почему газета вдруг пишет про мышей. Доверие к банку -8.', 'The town wondered why the paper should write about mice at all. Trust in the bank -8.') end, function() return M.s.b ~= nil end, {'нет своего банка','no bank of your own'} },
}
function M.act(i)
  local q, d = M.s.p, M.DO[i]
  if not q or not d or now() - (q.d or -99) < 14 then return false end
  if d[5] and not d[5]() then V.err = L('Не выйдет: ', 'Not possible: ') .. T(d[6]) .. '.'; return false end
  if not V.Week.spend(120) then return false end
  return App.tx(function() q.d = now(); local won = dice(100) <= d[2](q); M.say = (won and d[3] or d[4])(q); log(L('Газета', 'The newspaper'), T(d[1]) .. '. ' .. M.say); return true end)
end

-- ================================================================ pages
local function page(key, t, x, opts, must)
  local o = {}
  for i, q in ipairs(opts) do o[i] = { q[1], function(p, a) local s = q[2](p, a); if s == false then return false end; return type(s) == 'table' and Scene.say(s, a) or s end } end
  Scene.add({ [key] = { quiet = true, must = must, t = t, x = x, o = o } })
end
local function bank() return M.s.b end
local function paper() return M.s.p end
local function GONE() return L('Дело уже не ваше. Вы послушали и пошли обедать.', 'It is no longer your business. You listened and went to lunch.') end
local function trust(n) local b = M.s.b; b.tr = clamp(b.tr + n, 2, 95); return L(' Доверие к банку ', ' Trust in the bank ') .. (n > 0 and '+' or '') .. n .. '.' end
local function credit(n) local q = M.s.p; q.cr = clamp(q.cr + n, 3, 97); return L(' Доверие к газете ', ' Credit of the paper ') .. (n > 0 and '+' or '') .. n .. '.' end
page('mg_run', {'Очередь до угла','A queue round the corner'}, {'Кто-то сказал, что сейф пуст. К открытию у дверей стоит весь город со стульями. Требуют {m}, сегодня.','Somebody said the vault was empty. By opening time the whole town is at the door, with chairs. They want {m}, today.'}, {
  { {'Платить всем, до копейки','Pay everyone to the last cent'}, function(_, a) local b = bank(); if not b then return GONE() end; return payout(b, a.sum) end },
  { {'Выставить в окне мешки с золотом','Put sacks of gold in the window'}, function(_, a) local b = bank(); if not b then return GONE() end; if try(5, M.s.p and 34 or 18) then b.dep = round(b.dep * 0.94); return L('Сверху лежало золото, ниже песок. Кот уснул на мешке, и это убедило всех. Очередь разошлась.', 'There was gold on top and sand below. The cat fell asleep on a sack, and that convinced everybody. The queue broke up.') .. trust(8) end; trust(-12); return L('Мешок лопнул. Песок оказался с пляжа. ', 'A sack burst. The sand was from the beach. ') .. payout(b, round(a.sum * 1.35)) end },
  { {'Закрыть двери «на учёт мышей»','Close "to count the mice"'}, function(_, a) local b = bank(); if not b then return GONE() end; b.dep = round(b.dep * 0.8); local s = trust(-24); if dice(100) <= 35 then Law.openCase(b.c, L('Отказ платить вкладчикам', 'Refusing to pay depositors'), sum(a.sum * 0.03), 20, 5) end; return L('Три дня банк считал мышей. Деньги уцелели, память о мышах тоже.', 'For three days the bank counted mice. The money survived, and so did the memory of the mice.') .. s end } }, true)
page('mg_clerk', {'Аккуратный кассир','A tidy cashier'}, {'{n} двадцать лет не {опоздал|опоздала} ни разу. Вчера {купил|купила} яхту.','{n} has not been late once in twenty years. Yesterday {n} bought a yacht.'}, {
  { {'Проверить книги ночью','Go through the books at night'}, function(_, a) local b = bank(); if not b then return GONE() end; local n = sum(b.cap * 0.04); if try(4, 25) then b.cap = b.cap + round(n / 2); return L('На странице 211 нашли яхту. Половину вернули, вторая половина уже плавает. Касса +', 'You found the yacht on page 211. Half came back; the other half is already sailing. The till +') .. V.dollars(round(n / 2)) .. '.' end; b.cap = b.cap - n; return L('Книги безупречны. Утром не стало ни книг, ни кассира. Касса -', 'The books were perfect. By morning both the books and the cashier were gone. The till -') .. V.dollars(n) .. '.' end },
  { {'Попросить покатать','Ask for a ride'}, function(p, a) local b = bank(); if not b then return GONE() end; p.stress = max(0, p.stress - 15); if try(5, 20) then return { 'В море {n} {признался|призналась}: яхта тёщина. Вы выпили за тёщу.', 'Out at sea {n} confessed: the yacht was an aunt\'s. You drank to the aunt.' } end; local n = sum(b.cap * 0.03); b.cap = b.cap - n; return L('Каталась вся касса, вы этого не знали. Недостача ', 'The whole till was aboard, and you did not know. Short by ') .. V.dollars(n) .. '.' end },
  { {'Сменить замки и кассира','Change the locks and the cashier'}, function(_, a) local b = bank(); if not b then return GONE() end; b.cap = b.cap - 400; return { '{n} {плакал|плакала} и {показывал|показывала} лотерейный билет. Настоящий. Зато замки хорошие. Ушло $400.', '{n} wept and showed a lottery ticket. A real one. The locks are good, though. It cost $400.' } end } })
page('mg_min', {'Министр просит','The minister asks'}, {'Министр {n} просит взаймы {m}. Без бумаг, между порядочными людьми. Смотрит при этом на люстру.','Minister {n} asks for a loan of {m}. No papers, as between decent people. The eyes are on the chandelier.'}, {
  { {'Дать','Lend it'}, function(_, a) local b = bank(); if not b then return GONE() end; b.cap = b.cap - a.sum; if dice(100) <= 45 then b.cap = b.cap + round(a.sum * 1.25); return L('Вернули день в день, с четвертью сверху. Люстру тоже попросили. Капитал вырос.', 'It came back on the day, with a quarter on top. They asked for the chandelier too. The capital has grown.') .. trust(6) end; return { 'Через месяц {n} уже посол на далёком острове. Письма оттуда идут год и все с видами. Денег нет.', 'A month later {n} is ambassador on a distant island. Letters take a year and all are picture cards. The money is gone.' } end },
  { {'Попросить расписку','Ask for a receipt'}, function(_, a) local b = bank(); if not b then return GONE() end; if try(4, 22) then b.cap = b.cap + round(a.sum * 0.1); return L('Расписку дали. Под расписку вернули, и даже с процентом.', 'The receipt was given. With it the money came back, and even with interest.') end; return L('Министр обиделся. К вам прислали ревизию из двух человек и чайника.', 'The minister took offence. You were sent an audit: two men and a teapot.') .. trust(-7) end },
  { {'Сослаться на правила','Cite the rules'}, function() local b = bank(); if not b then return GONE() end; return L('Правила пришлось написать за ночь. Получились хорошие, теперь по ним живёт весь банк.', 'You had to write the rules overnight. They came out well; the whole bank lives by them now.') .. trust(3) end } })
page('mg_widow', {'Дом за долг','A house for a debt'}, {'По кредиту не платят полгода. В залоге дом, в доме {n}, пятеро детей и рояль. Юрист точит карандаш.','A loan has not been paid for half a year. The pledge is a house; in it live {n}, five children and a grand piano. The lawyer is sharpening a pencil.'}, {
  { {'Забрать дом','Take the house'}, function(_, a) local b = bank(); if not b then return GONE() end; local n = sum(b.cap * 0.03); b.cap = b.cap + n; Pol.addFame(a.c, -10); return L('Банк богаче на ', 'The bank is richer by ') .. V.dollars(n) .. L('. Рояль не прошёл в дверь и остался играть на улице.', '. The piano would not go through the door and stayed playing in the street.') .. trust(-3) end },
  { {'Дать ещё год','Give another year'}, function(_, a) local b = bank(); if not b then return GONE() end; if dice(100) <= 60 then Pol.addFame(a.c, 6); return { '{n} {вернул|вернула} всё за восемь месяцев: рояль стал давать уроки. Город одобряет.', '{n} paid it all in eight months: the piano began to give lessons. The town approves.' } end; b.cap = b.cap - sum(b.cap * 0.015); return L('Год прошёл. Теперь там семеро детей и два рояля. Долг списали.', 'The year went by. Now there are seven children and two pianos. The debt was written off.') end },
  { {'Нанять семью играть в зале банка','Hire the family to play in the bank hall'}, function(_, a) local b = bank(); if not b then return GONE() end; b.cap = b.cap - 300; Pol.addFame(a.c, 4); return L('Очередь теперь слушает вальсы и забывает, зачем пришла. Обошлось в $300.', 'The queue listens to waltzes now and forgets why it came. It cost $300.') .. trust(5) end } })
-- the line
local function line(a) return M.find(a.id) end
page('mg_open', {'Первый поезд','The first train'}, {'Линия {m} открыта. Оркестр готов, машинист в белом, министр держит ножницы наоборот.','The line {m} is open. The band is ready, the driver is in white, the minister holds the scissors backwards.'}, {
  { {'Ехать в кабине и дёргать гудок','Ride in the cab and pull the whistle'}, function(p) p.mood = min(100, p.mood + 25); p.stress = max(0, p.stress - 20); return L('Вы гудели всю дорогу. Три деревни решили, что пожар, и встретили вас с вёдрами.', 'You whistled all the way. Three villages thought it was a fire and met you with buckets.') end },
  { {'Бесплатный день для всех','A free day for everybody'}, function(_, a) local r = line(a); if not r then return GONE() end; pay(round(r.full * 0.3)); r.ex = 12; Pol.addFame(r.a, 8); Pol.addFame(r.b, 8); return L('Приехали даже те, кому некуда. Двенадцать недель поезда полны: людям понравилось.', 'Even those with nowhere to go came along. For twelve weeks the trains are full: people liked it.') end },
  { {'Сразу продавать билеты','Sell tickets at once'}, function(_, a) local r = line(a); if not r then return GONE() end; local n = round(r.full * 0.8); V.person.cash = V.person.cash + n; return L('Министр тоже купил билет. Он не нашёл, кому пожаловаться. Касса дня ', 'The minister bought a ticket too. There was nobody to complain to. The day brought ') .. V.dollars(n) .. '.' end } }, true)
page('mg_hill', {'Гора не уходит','The mountain stays put'}, {'На чертеже было поле. На месте стоит гора. Инженер {n} предлагает считать её опечаткой.','The drawing showed a field. On the spot stands a mountain. The engineer, {n}, suggests calling it a misprint.'}, {
  { {'Пробить тоннель','Drive a tunnel'}, function(_, a) local r = line(a); if not r then return GONE() end; local n = sum(r.cost * 0.08); if short(n) then return false end; pay(n); r.paid = r.paid + n; r.cost = r.cost + n; r.p = min(99, r.p + 4); return L('Встретились посередине, промахнулись на ладонь. Отметили с обеих сторон. Ушло ', 'They met in the middle, a hand\'s breadth off. Both sides celebrated. It took ') .. V.dollars(n) .. '.' end },
  { {'Обойти','Go round it'}, function(_, a) local r = line(a); if not r then return GONE() end; r.p = max(0, r.p - 12); return L('Дорога стала длиннее и красивее. Художники уже сидят на насыпи и мешают.', 'The line is longer and prettier now. Painters already sit on the bank and get in the way.') end },
  { {'Взорвать сразу побольше','Blow up plenty at once'}, function(_, a) local r = line(a); if not r then return GONE() end; if try(4, 20) then r.p = min(99, r.p + 10); return L('Горы нет. Есть два холмика и очень удивлённый козёл. Работы ушли вперёд.', 'The mountain is gone. There are two hillocks and a very surprised goat. The work has moved ahead.') end; local n = sum(r.cost * 0.06); pay(n); r.stop = now() + 28; Pol.addFame(r.a, -6); return L('Гора переехала на рельсы. Месяц её возят назад. Потеряно ', 'The mountain moved onto the rails. It takes a month to cart it back. Lost: ') .. V.dollars(n) .. '.' end } })
page('mg_gran', {'Дом на линии','A house on the line'}, {'Посреди насыпи стоит домик. {n} сидит на крыльце с ружьём и вязанием. Рельсы упёрлись в грядку.','A cottage stands in the middle of the embankment. {n} sits on the porch with a gun and some knitting. The rails have stopped at the onion bed.'}, {
  { {'Предложить хорошие деньги','Offer good money'}, function(_, a) local r = line(a); if not r then return GONE() end; local n = sum(r.cost * 0.025); if short(n) then return false end; pay(n); return { '{n} {взял|взяла} деньги и {связал|связала} вам носки. Носки с паровозом. Ушло ' .. V.dollars(n) .. '.', '{n} took the money and knitted you socks with an engine on them. It cost ' .. V.dollars(n) .. '.' } end },
  { {'Пустить рельсы вокруг','Run the rails around it'}, function(_, a) local r = line(a); if not r then return GONE() end; r.p = max(0, r.p - 7); Pol.addFame(r.a, 7); Know.addContact(a.n, L('живёт у вашей насыпи', 'lives by your railway'), r.a, 40); return { 'Теперь поезда здесь замедляются, а {n} продаёт в окна пирожки. Город вас полюбил.', 'Now the trains slow down here, and {n} sells pies through the windows. The town has taken to you.' } end },
  { {'Снести по бумаге из управы','Pull it down with a paper from the council'}, function(_, a) local r = line(a); if not r then return GONE() end; Pol.addFame(r.a, -14); r.p = min(99, r.p + 3); if M.s.p then return L('Дом снесли за час. Ваша газета об этом промолчала, чужая нет.', 'The house was down in an hour. Your paper kept quiet about it; the others did not.') .. credit(-8) end; return L('Дом снесли за час. Фотография с вязанием обошла всю страну.', 'The house was down in an hour. The photograph with the knitting went round the country.') end } })
page('mg_strike', {'Кочегары сели','The stokers sat down'}, {'Кочегары сели на рельсы и поют. Просят прибавку, горячий обед и чтобы {n} из конторы {перестал|перестала} свистеть.','The stokers sat down on the rails and sing. They want a rise, a hot lunch, and {n} from the office to stop whistling.'}, {
  { {'Согласиться на всё','Agree to everything'}, function(_, a) local r = line(a); if not r then return GONE() end; local n = sum(r.full * 2); pay(n); r.q = min(10, r.q + 1); return { 'Обед горячий, песни тише. {n} теперь свистит дома. Ушло ' .. V.dollars(n) .. '.', 'Lunch is hot, the songs are quieter. {n} whistles at home now. It cost ' .. V.dollars(n) .. '.' } end },
  { {'Сесть рядом и петь','Sit down and sing along'}, function(_, a) local r = line(a); if not r then return GONE() end; if try(5, 18) then Pol.addFame(r.a, 5); return L('На третьем куплете сторговались на обеде и гармони. Поезд ушёл с опозданием в одну песню.', 'By the third verse you had settled on lunch and an accordion. The train left one song late.') end; r.stop = now() + 14; return L('Вы не знали слов, и все обиделись. Поезда стоят две недели.', 'You did not know the words and everybody took offence. The trains stand for two weeks.') end },
  { {'Нанять других','Hire others'}, function(_, a) local r = line(a); if not r then return GONE() end; r.q = max(1, r.q - 2); Pol.addFame(r.a, -8); return L('Новые кочегары дешевле. Один из них кладёт в топку сапоги. Дорога стала хуже.', 'The new stokers are cheaper. One of them feeds boots into the furnace. The line is in worse shape.') end } })
page('mg_snow', {'Поезд в снегу','A train in the snow'}, {'Поезд встал в заносе между станциями. Внутри двести человек, один гусь и {n} с контрабасом.','The train is stuck in a drift between stations. Inside are two hundred people, one goose, and {n} with a double bass.'}, {
  { {'Ехать с лопатами самому','Go yourself, with shovels'}, function(p, a) local r = line(a); if not r then return GONE() end; p.energy = max(0, p.energy - 30); Pol.addFame(r.a, 9); Pol.addFame(r.b, 9); return { 'Откопали к утру. Внутри шли танцы, {n} не {заметил|заметила} конца пути. Гуся никто не съел, это в газетах отдельно.', 'You dug them out by morning. There was dancing inside, and {n} did not notice the journey was over. Nobody had eaten the goose; the papers made a point of it.' } end },
  { {'Вызвать армию','Call the army'}, function(_, a) local r = line(a); if not r then return GONE() end; local n = sum(r.full * 1.2); pay(n); return L('Армия откопала поезд и ещё один, прошлогодний. Счёт ', 'The army dug out your train and another one, from last year. The bill: ') .. V.dollars(n) .. '.' end },
  { {'Ждать солнца','Wait for the sun'}, function(_, a) local r = line(a); if not r then return GONE() end; r.stop = now() + 14; Pol.addFame(r.a, -9); return L('Солнце вышло на девятый день. Пассажиры тоже, и сразу к адвокату.', 'The sun came out on the ninth day. So did the passengers, and went straight to a lawyer.') end } })
page('mg_crash', {'Крушение','The crash'}, {'Ночью на линии {m} лопнул старый рельс. Вагоны в овраге. Есть раненые. Движение стоит.','At night an old rail broke on the line {m}. The carriages are in the ravine. People are hurt. The trains have stopped.'}, {
  { {'Оплатить всё: врачей, семьи, рельсы','Pay for it all: doctors, families, rails'}, function(p, a) local r = line(a); if not r then return GONE() end; local n = sum(r.cost * 0.09); if short(n) then return false end; pay(n); r.q = 9; Pol.addFame(r.a, 2); p.stress = min(100, p.stress + 15); return L('Вы обошли все палаты. Никто не кричал, и это было хуже всего. Путь переложили. Ушло ', 'You went round every ward. Nobody shouted, and that was the worst of it. The track was relaid. It cost ') .. V.dollars(n) .. '.' end },
  { {'Свалить на стрелочника','Blame the pointsman'}, function(p, a) local r = line(a); if not r then return GONE() end; r.q = min(10, r.q + 2); if try(4, 15) then p.stress = min(100, p.stress + 25); return L('Суд поверил. Стрелочник каждый год присылает вам открытку, без текста.', 'The court believed it. Every year the pointsman sends you a postcard with nothing written on it.') end; Law.openCase(r.a, L('Крушение по вине хозяина', 'A crash by the owner\'s fault'), sum(r.cost * 0.06), 90, 6); Pol.addFame(r.a, -20); Pol.addFame(r.b, -20); return L('Стрелочник три года писал вам про этот рельс. Все письма он переписывал для себя.', 'For three years the pointsman had been writing to you about that rail. He kept copies of every letter.') end },
  { {'Купить тишину','Buy silence'}, function(_, a) local r = line(a); if not r then return GONE() end; local n = sum(r.cost * 0.045); if short(n) then return false end; pay(n); if M.s.p then credit(-12) end; if dice(100) <= 55 then return L('Никто ничего не видел. Старый рельс остался на месте. Ушло ', 'Nobody saw anything. The old rail stayed where it was. It cost ') .. V.dollars(n) .. '.' end; Law.openCase(r.a, L('Подкуп и крушение', 'Bribery and a crash'), sum(r.cost * 0.05), 120, 6); return L('Тишину продали вам и ещё одному покупателю. Он редактор.', 'The silence was sold to you and to one more buyer. He is an editor.') end } }, true)
-- the paper
page('mg_suit', {'Повестка в редакцию','A writ for the editor'}, {'{n} требует {m} за статью. Говорит, что никогда не {ел|ела} чужую герань.','{n} wants {m} for an article and swears never to have eaten anybody\'s geraniums.'}, {
  { {'Идти в суд','Go to court'}, function(_, a) local q = paper(); if not q then return GONE() end; if dice(100) <= clamp(18 + round(q.cr * 0.5) + stat(4) * 3, 10, 90) then return L('Герань принесли в зал. На ней нашли следы зубов. Вы выиграли.', 'The geranium was brought into court. Tooth marks were found on it. You won.') .. credit(6) end; pay(a.sum); return L('Герань оказалась тряпичной. Вы заплатили ', 'The geranium turned out to be made of cloth. You paid ') .. V.dollars(a.sum) .. '.' .. credit(-7) end },
  { {'Извиниться мелким шрифтом','Apologise in small print'}, function(_, a) local q = paper(); if not q then return GONE() end; local n = sum(a.sum * 0.3); pay(n); return L('Извинение напечатали между погодой и шахматами. Его нашли и вырезали. Мировая обошлась в ', 'The apology ran between the weather and the chess. It was found and cut out. The settlement cost ') .. V.dollars(n) .. '.' .. credit(-3) end },
  { {'Напечатать опровержение с портретом герани','Print a denial with a portrait of the geranium'}, function(_, a) local q = paper(); if not q then return GONE() end; if try(5, 15) then q.circ = round(q.circ * 1.07); return { 'Герань полюбили больше депутатов. {n} {забрал|забрала} иск и {попросил|попросила} отросток. Тираж вырос.', 'The geranium became more popular than the deputies. {n} dropped the suit and asked for a cutting. Circulation is up.' } end; pay(round(a.sum * 1.3)); return L('Судья не любит цветов. Вы заплатили ', 'The judge does not like flowers. You paid ') .. V.dollars(round(a.sum * 1.3)) .. '.' end } })
page('mg_dirt', {'Папка без подписи','A folder with no name'}, {'Под дверью редакции лежала папка: мэр продал городу его же собственный фонтан. Дважды.','A folder was left under the editor\'s door: the mayor sold the town its own fountain. Twice.'}, {
  { {'Печатать','Print it'}, function(_, a) local q = paper(); if not q then return GONE() end; q.circ = round(q.circ * 1.12); Pol.addFame(a.c, 10); if dice(3) == 1 then M.suit(q) end; return L('Мэр ушёл по болезни. Фонтан бьёт, теперь бесплатно.', 'The mayor left for his health. The fountain plays, now free of charge.') .. credit(11) end },
  { {'Показать папку мэру','Show the folder to the mayor'}, function(p, a) local q = paper(); if not q then return GONE() end; if dice(100) <= 62 then local n = sum(2000 + q.circ * 0.5); p.cash = p.cash + n; return L('Мэр прочёл, вздохнул и подписался на газету. Сразу на ', 'The mayor read it, sighed and took out a subscription. At once for ') .. V.dollars(n) .. '.' .. credit(-6) end; Law.openCase(a.c, L('Вымогательство', 'Extortion'), 1500, 40, 5); return L('За шторой у мэра стоял следователь. Он как раз зашёл насчёт фонтана.', 'An investigator stood behind the mayor\'s curtain. He had just dropped in about the fountain.') .. credit(-12) end },
  { {'Сжечь и забыть','Burn it and forget'}, function(p) p.stress = min(100, p.stress + 6); return L('Папка горела плохо. Через неделю такую же напечатали другие.', 'The folder burned badly. A week later somebody else printed the same one.') end } })
page('mg_cens', {'Красный карандаш','The red pencil'}, {'Из столицы прислали цензора. {n} вычёркивает слово «пока». Говорит, что оно намекает.','The capital has sent a censor. {n} crosses out the word "yet", because it hints at something.'}, {
  { {'Выйти с белыми пятнами','Come out with blank spaces'}, function() local q = paper(); if not q then return GONE() end; q.circ = round(q.circ * 1.09); return L('Белые места читали внимательнее всего. Некоторые нашли там стихи.', 'The blanks were read most closely of all. Some people found poems in them.') .. credit(9) end },
  { {'Подружиться за обедом','Make friends over lunch'}, function(_, a) local q = paper(); if not q then return GONE() end; pay(200); if try(5, 25) then Know.addContact(a.n, L('цензор', 'censor'), a.c, 30); return { '{n} тайно пишет роман. Вы печатаете его по главам, и «пока» там на каждой странице. Обеды стоили $200.', '{n} is secretly writing a novel. You print it by chapters, and there is a "yet" on every page. The lunches cost $200.' } end; return L('Обед съеден, карандаш заточен. Теперь вычёркивают и «ещё». Ушло $200.', 'Lunch was eaten, the pencil sharpened. Now "still" is crossed out as well. It cost $200.') .. credit(-5) end },
  { {'Печатать как велят','Print as told'}, function() local q = paper(); if not q then return GONE() end; q.tone = 3; return L('Газета стала гладкой и тёплой. В неё хорошо заворачивать. Тон теперь «как велят».', 'The paper has become smooth and warm. It is good for wrapping. Its tone is now "as told".') .. credit(-9) end } })
page('mg_star', {'Лучшее перо','The best pen'}, {'{n} пишет фельетоны, ради которых покупают газету. Сегодня {пришёл|пришла} в новом пальто и {молчит|молчит}. Пальто подарили конкуренты.','{n} writes the columns people buy the paper for. Today {n} came in a new coat and says nothing. The coat is a gift from the competition.'}, {
  { {'Купить пальто получше','Buy a better coat'}, function(_, a) local q = paper(); if not q then return GONE() end; local n = sum(1200 + q.circ * 0.12); if short(n) then return false end; pay(n); q.star = min(30, (q.star or 0) + 12); return { 'Пальто с воротником. {n} {написал|написала} о нём фельетон, лучший за год. Ушло ' .. V.dollars(n) .. '.', 'A coat with a collar. {n} wrote a column about it, the best of the year. It cost ' .. V.dollars(n) .. '.' } end },
  { {'Отпустить с миром','Let them go in peace'}, function(_, a) local q = paper(); if not q then return GONE() end; q.star = max(0, (q.star or 0) - 10); q.circ = round(q.circ * 0.93); return { '{n} {написал|написала} про вас доброе, уже там. Часть читателей ушла следом.', '{n} wrote something kind about you, over there. Some of the readers followed.' } end },
  { {'Писать фельетоны самому','Write the columns yourself'}, function(p) local q = paper(); if not q then return GONE() end; if try(5, 8) then q.star = min(30, (q.star or 0) + 8); p.mood = min(100, p.mood + 12); return L('Первый вышел смешным. Вас просят не останавливаться, даже наборщики.', 'The first one was funny. You are asked to go on, even by the typesetters.') end; q.circ = round(q.circ * 0.9); return L('Смеялись только вы. Наборщик переставил буквы, стало лучше, но поздно.', 'Only you laughed. The typesetter moved some letters about and it improved, but too late.') end } })

-- ================================================================ weeks
local function ripe()
  local s, l = M.s, {}
  if s.b then for _, k in ipairs({ 'mg_clerk', 'mg_min', 'mg_widow' }) do l[#l + 1] = { k, s.b.c } end end
  if s.p then for _, k in ipairs({ 'mg_dirt', 'mg_cens', 'mg_star' }) do l[#l + 1] = { k, s.p.c } end end
  for _, r in ipairs(s.r) do
    if r.p < 100 then for _, k in ipairs({ 'mg_hill', 'mg_gran' }) do l[#l + 1] = { k, r.a, r.id } end
    else l[#l + 1] = { 'mg_strike', r.a, r.id }; if V.season == 4 or V.season == 1 and V.current and V.current() <= 2 then l[#l + 1] = { 'mg_snow', r.a, r.id } end end
  end
  for i = #l, 1, -1 do if l[i][1] == s.last then table.remove(l, i) end end
  return l[1] and l[dice(#l)]
end
local function week(p, led)
  if not p.alive then return end
  local s = M.s
  if s.b then bankWeek(s.b, led) end
  for _, r in ipairs(s.r) do railWeek(r, p, led) end
  if s.p then paperWeek(s.p, p, led) end
  if now() - (s.day or -99) >= 70 and not Scene.q[1] and dice(5) == 1 then
    local k = ripe()
    if k then
      local n, f = V.Foe.somebody(nil, dice(2) == 1); local m = s.b and sum(s.b.cap * 0.12) or 0
      if Scene.push(k[1], { n = n, f = f and true or false, c = k[2], id = k[3], sum = m, m = V.dollars(m) }) then s.day, s.last = now(), k[1] end
    end
  end
end
function M.heir() local s = M.s; if s.b then s.b.tr = max(15, s.b.tr - 15); s.b.own = 0 end; if s.p then s.p.cr = max(10, s.p.cr - 10) end end
function M.sell(what, id)
  local s, p, n = M.s, V.person, 0
  if what == 'b' and s.b then n = M.bankValue(s.b) elseif what == 'p' and s.p then n = M.paperValue(s.p) elseif what == 'r' then local r = M.find(id); if not r then return false end; n = M.railValue(r) else return false end
  return App.tx(function()
    p.cash = p.cash + n; if what == 'b' then s.b = nil elseif what == 'p' then s.p = nil else local r, k = M.find(id); if r.p >= 100 then s.old = s.old or {}; s.old[#s.old + 1] = r.path end; table.remove(s.r, k) end
    M.cache = nil; log(L('Большие ставки', 'Big stakes'), L('Продано за ', 'Sold for ') .. V.dollars(n) .. '.'); return true
  end)
end

-- ================================================================ screens
local function ask(t, x, fn, yes) return function() V.confirm(t, x, fn, yes) end end
local function bar(y, name, n, total, tail) V.text(16, y, name, 200, 18); V.box(216, y + 4, 180, 14); V.ink(218, y + 6, fl(176 * clamp(n / total, 0, 1)), 10); V.text(404, y, tail or tostring(round(n)), 66, 18) end
local function drawMain()
  local s, p = M.s, V.person
  V.header(L('Большие ставки', 'Big stakes'), L('в кошельке ', 'in your wallet ') .. V.money(p.cash))
  local y = V.wrap(L('Здесь можно стать первым человеком страны или остаться в одном ботинке.', 'Here one may become the first person in the land, or be left with one shoe.'), 76, 444, 23) + 8
  local function card(t, x, fn) V.card(8, y, 464, 74, fn); V.bold(20, y + 8, t, 430, 20); V.text(20, y + 40, x, 430, 17); y = y + 80 end
  local b, q = s.b, s.p
  card(L('Банк', 'The bank') .. (b and ' · ' .. title(b.c) or ''), b and L('капитал ', 'capital ') .. V.money(b.cap) .. L(' · вклады ', ' · deposits ') .. V.money(b.dep) .. L(' · неделя ', ' · week ') .. V.money(b.w) or L('от ', 'from ') .. V.dollars(M.BANK) .. L(' · чужие деньги и чужие нервы', ' · other people\'s money and nerves'), function() V.screen = 'mg_bank' end)
  card(L('Газета', 'The newspaper') .. (q and ' · ' .. title(q.c) or ''), q and L('тираж ', 'circulation ') .. V.num(q.circ) .. L(' · неделя ', ' · week ') .. V.money(q.w) or V.dollars(M.PAPER) .. L(' · денег мало, власти много', ' · little money, a lot of power'), function() M.say = nil; V.screen = 'mg_paper' end)
  for _, r in ipairs(s.r) do card(M.line(r), r.p < 100 and L('строится, готово ', 'being built, ready ') .. fl(r.p) .. '%' .. (r.dry and L(' · нет денег', ' · no money') or '') or r.stop and r.stop > now() and L('поезда стоят', 'the trains stand still') or L('путь ', 'track ') .. r.q .. L('/10 · неделя ', '/10 · week ') .. V.money(r.w), function() M.id = r.id; V.screen = 'mg_line' end) end
  if #s.r < 4 then V.btn(8, y + 2, 464, 54, L('Проложить или купить железную дорогу', 'Lay or buy a railway'), function() V.screen = 'mg_rails' end) end
  V.bottom(V.go('deals'))
end
local function drawBank()
  local b, p = M.s.b, V.person
  V.header(L('Банк', 'The bank'), b and title(b.c) or L('нужны деньги и имя', 'it takes money and a name'))
  if not b then
    local y = V.wrap(L('Люди несут деньги, вы даёте их в долг дороже. Пока вам верят, это лучшее дело на свете. Когда перестают, в один день приходят все.', 'People bring money and you lend it out at a higher price. While they trust you there is no better business. When they stop, they all come on the same day.'), 84, 444, 26) + 12
    y = V.wrap(L('Чем жаднее раздаёте в долг, тем больше прибыль и тем меньше остаётся в сейфе.', 'The more greedily you lend, the bigger the profit and the less is left in the vault.'), y, 444, 26) + 16
    V.btn(8, y, 464, 60, L('Открыть банк · ', 'Open a bank · ') .. V.dollars(M.BANK), ask(L('Открыть банк?', 'Open a bank?'), L('Из них ', 'Of this ') .. V.dollars(M.CHARTER) .. L(' уйдёт на здание, печати и люстру. Остальное станет капиталом.', ' goes on the building, the seals and the chandelier. The rest becomes the capital.'), M.openBank, L('Открыть', 'Open')))
    V.bottom(V.go('mogul')); return
  end
  local y = 78
  local function row(a, v) V.text(16, y, a, 270, 18); V.bold(290, y, v, 176, 18); y = y + 27 end
  row(L('Ваш капитал', 'Your capital'), V.dollars(b.cap)); row(L('Вклады людей', 'People\'s deposits'), V.dollars(b.dep)); row(L('Роздано в долг', 'Lent out'), V.dollars(M.loans(b))); row(L('Лежит в сейфе', 'In the vault'), V.dollars(M.vault(b))); row(L('Прибыль за неделю', 'Profit last week'), V.dollars(b.w))
  bar(y, L('Доверие', 'Trust'), b.tr, 100); y = y + 32
  V.text(16, y, L('Как давать в долг:', 'How to lend:'), 440, 18); y = y + 26
  for k = 1, 3 do local x = 8 + (k - 1) * 157; V.btn(x, y, 150, 48, T(LEND[k][1]), function() App.tx(function() b.lv = k; return true end) end); if b.lv == k then V.box(x + 3, y + 3, 144, 42); V.box(x + 4, y + 4, 142, 40) end end
  y = y + 56
  local st = b.cap >= 400000 and 100000 or b.cap >= 150000 and 25000 or 10000
  V.btn(8, y, 228, 48, L('Внести ', 'Put in ') .. V.money(st), function() M.move(st) end); V.btn(244, y, 228, 48, L('Забрать ', 'Take out ') .. V.money(st), function() M.move(-st) end); y = y + 56
  y = V.wrap((b.own or 0) > 0 and L('Вы взяли из чужих денег ', 'You have taken of other people\'s money ') .. V.dollars(b.own) .. L('. Об этом знают вы и кассир.', '. Only you and the cashier know.') or L('Из сейфа можно взять и без бумаг. Если банк лопнет, спросят за всё.', 'One can also take from the vault without papers. If the bank fails, you answer for all of it.'), y, 444, 21, 2) + 6
  V.btn(8, y, 228, 48, L('Взять из сейфа ', 'From the vault ') .. V.money(st), function() M.borrow(st) end); V.btn(244, y, 228, 48, L('Вернуть', 'Give back'), function() M.borrow(-st) end); y = y + 56
  if y <= 644 then V.btn(8, y, 464, 48, L('Продать банк · ', 'Sell the bank · ') .. V.dollars(M.bankValue(b)), ask(L('Продать банк?', 'Sell the bank?'), L('Вкладчики вздохнут с облегчением. Может быть, и вы тоже.', 'The depositors will sigh with relief. Perhaps you will too.'), function() M.sell('b'); V.screen = 'mogul' end, L('Продать', 'Sell'))) end
  V.bottom(V.go('mogul'))
end
local function drawRails()
  local cid = W.S(V.hero)
  V.header(L('Железная дорога', 'The railway'), cid and not W.Cities()[cid].ghost and L('из города ', 'from ') .. title(cid) or '')
  local l = M.routes()
  if not l[1] then V.wrap(L('Отсюда рельсам идти некуда: нужен живой город с дорогой к соседям.', 'From here the rails have nowhere to go: you need a living town with a road to its neighbours.'), 90, 444, 26); V.bottom(V.go('mogul')); return end
  local y = V.wrap(L('Рельсы лягут вдоль дороги. Стройка идёт неделями и каждую неделю ест деньги. Инженер считает доход на глаз, он оптимист.', 'The rails follow the road. The work takes weeks and eats money every week. The engineer guesses the income, and he is an optimist.'), 78, 444, 22) + 8
  for _, q in ipairs(l) do
    V.card(8, y, 464, 84, ask((q.old and L('Купить дорогу: ', 'Buy the line: ') or L('Строить дорогу: ', 'Build a line: ')) .. title(q.b) .. '?', q.old and L('Действующая дорога, путь 7 из 10. Вся сумма сразу: ', 'A working line, track 7 of 10. The whole sum at once: ') .. V.dollars(q.cost) .. '.' or L('Сразу пятая часть, остальное по неделям. Если деньги кончатся, стройка встанет. Всего ', 'One fifth now, the rest week by week. If the money runs out, the work stops. In all ') .. V.dollars(q.cost) .. '.', function() if M.lay(q) then V.screen = 'mogul' end end, q.old and L('Купить', 'Buy') or L('Строить', 'Build')))
    V.bold(20, y + 8, title(q.b) .. ' · ' .. V.money(q.cost), 430, 20)
    local r = { a = cid, b = q.b, full = q.full, cost = q.cost, q = 10, fare = 0 }; local a, o = M.take(r)
    V.text(20, y + 34, (q.old and L('купить готовую', 'buy a working line') or L('новая, недель ', 'new, weeks ') .. 10 + 4 * (#q.path - 1)) .. L(' · участков ', ' · sections ') .. #q.path - 1, 430, 17)
    V.text(20, y + 57, L('инженер обещает в неделю ', 'the engineer promises a week ') .. V.money(sum(max(0, a - o) * 1.12)) .. L(' до налога', ' before tax'), 430, 17); y = y + 90
  end
  V.bottom(V.go('mogul'))
end
local function drawLine()
  local r = M.find(M.id); if not r then V.screen = 'mogul'; return end
  V.header(L('Железная дорога', 'The railway'), M.line(r))
  local y = 82
  local function row(a, v) V.text(16, y, a, 270, 18); V.bold(290, y, v, 176, 18); y = y + 29 end
  row(L('Вложено', 'Put in'), V.dollars(r.paid or r.cost))
  if r.p < 100 then
    row(L('В неделю на стройку', 'Building, a week'), V.dollars(round(r.cost * 0.8 / r.weeks))); bar(y, L('Готово', 'Ready'), r.p, 100, fl(r.p) .. '%'); y = y + 36
    y = V.wrap(r.dry and L('Денег нет. Рабочие сидят на шпалах и играют в домино.', 'There is no money. The workers sit on the sleepers and play dominoes.') or r.stop and r.stop > now() and L('Работы стоят ещё дней: ', 'The work stands still for days: ') .. r.stop - now() or L('Рельсы идут. Деньги уходят из кошелька сами.', 'The rails go on. The money leaves your wallet by itself.'), y, 444, 25) + 12
  else
    row(L('Прибыль за неделю', 'Profit last week'), V.dollars(r.w)); row(L('Состояние пути', 'State of the track'), r.q .. '/10')
    if r.stop and r.stop > now() then row(L('Поезда стоят ещё дней', 'Trains stand still, days'), tostring(r.stop - now())) end
    y = V.wrap(r.q <= 6 and L('Рельсы старые. На таких бывают крушения.', 'The rails are old. This is how crashes happen.') or L('Путь держит. Старый путь опасен: чините вовремя.', 'The track holds. An old track is dangerous: repair it in time.'), y, 444, 23) + 8
    V.text(16, y, L('Билеты:', 'Tickets:'), 440, 18); y = y + 26
    for k = -1, 1 do local x = 8 + (k + 1) * 157; V.btn(x, y, 150, 48, T(FARE[k][1]), function() App.tx(function() r.fare = k; return true end) end); if (r.fare or 0) == k then V.box(x + 3, y + 3, 144, 42); V.box(x + 4, y + 4, 142, 40) end end
    y = y + 60
    if r.q < 10 then V.btn(8, y, 464, 52, L('Переложить путь · ', 'Relay the track · ') .. V.dollars(M.railFix(r)), function() local n = M.railFix(r); if not short(n) then App.tx(function() pay(n); r.q = 10; return true end) end end); y = y + 60 end
  end
  V.btn(8, y, 464, 52, (r.p < 100 and L('Бросить и продать · ', 'Give up and sell · ') or L('Продать дорогу · ', 'Sell the line · ')) .. V.dollars(M.railValue(r)), ask(L('Продать?', 'Sell?'), M.line(r) .. L('. Вам дадут ', '. You will get ') .. V.dollars(M.railValue(r)) .. '.', function() M.sell('r', r.id); V.screen = 'mogul' end, L('Продать', 'Sell')))
  V.bottom(V.go('mogul'))
end
local function drawPaper()
  local q = M.s.p
  V.header(L('Газета', 'The newspaper'), q and title(q.c) or L('четвёртая власть за ваши деньги', 'the fourth estate at your expense'))
  if not q then
    local y = V.wrap(L('Большая газета на всю страну. Денег приносит немного, зато делает мэров, топит соперников и защищает ваш банк. И за каждое слово можно попасть в суд.', 'A great newspaper for the whole country. It brings little money, but it makes mayors, sinks rivals and shields your bank. And any word may land you in court.'), 84, 444, 26) + 16
    V.btn(8, y, 464, 60, L('Основать газету · ', 'Found a newspaper · ') .. V.dollars(M.PAPER), ask(L('Основать газету?', 'Found a newspaper?'), L('Станки, бумага и редактор, который не спит. Первые месяцы будут в убыток.', 'Presses, paper and an editor who never sleeps. The first months will lose money.'), M.openPaper, L('Основать', 'Found')))
    V.bottom(V.go('mogul')); return
  end
  V.text(16, 76, L('Тираж ', 'Circulation ') .. V.num(q.circ) .. L(' · за неделю ', ' · last week ') .. V.dollars(q.w), 448, 19)
  bar(104, L('Доверие', 'Credit'), q.cr, 100)
  for k = 1, 3 do local x = 8 + (k - 1) * 157; V.btn(x, 136, 150, 46, T(TONE[k][1]), function() App.tx(function() q.tone = k; return true end) end); if q.tone == k then V.box(x + 3, 139, 144, 40); V.box(x + 4, 140, 142, 38) end end
  local y = V.wrap(M.say or q.tone == 1 and L('Честной газете верят всё больше, и читают тоже. Но не сразу.', 'An honest paper is trusted more and more, and read too. But not at once.') or q.tone == 2 and L('Крик продаётся сразу, а доверие тает. И чаще зовут в суд.', 'Shouting sells at once, while trust melts. And the court calls more often.') or L('Власти довольны и приплачивают. Читатель зевает.', 'The authorities are pleased and pay a little extra. The reader yawns.'), 192, 444, 22, 4) + 6
  y = max(y, 262)
  local left = 14 - (now() - (q.d or -99))
  if left > 0 then V.text(16, y, L('Следующая кампания через дней: ', 'The next campaign in days: ') .. left, 448, 19); y = y + 36
  else for i, d in ipairs(M.DO) do
    local yes = not d[5] or d[5]()
    V.btn(8, y, 464, 50, '', function() M.act(i) end); V.bold(18, y + 5, T(d[1]), 440, 18); V.text(18, y + 27, yes and L('2 часа · удача ', '2 hours · odds ') .. d[2](q) .. '%' or T(d[6]), 440, 16); y = y + 56
  end end
  V.btn(8, y + 4, 464, 48, L('Продать газету · ', 'Sell the newspaper · ') .. V.dollars(M.paperValue(q)), ask(L('Продать газету?', 'Sell the newspaper?'), L('Новый хозяин уже придумал, что написать о прежнем.', 'The new owner already knows what to write about the old one.'), function() M.sell('p'); V.screen = 'mogul' end, L('Продать', 'Sell')))
  V.bottom(function() M.say = nil; V.screen = 'mogul' end)
end
App.reg('mogul', {
  reset = function() M.s, M.cache, M.say, M.id = { r = {}, n = 1 }, nil, nil, nil end, week_end = week,
  extra = function() return { s = M.s } end,
  setExtra = function(x) M.s, M.cache, M.say = x.s or {}, nil, nil; M.s.r, M.s.n = M.s.r or {}, M.s.n or 1
    if #W.Cities() > 0 then for _, r in ipairs(M.s.r) do if r.p >= 100 and r.path then W.layRail(r.path) end end; for _, q in ipairs(M.s.old or {}) do W.layRail(q) end end end,
  city_mod = function(t) for _, r in ipairs(M.s.r) do if r.p >= 100 and (r.a == t.id or r.b == t.id) then t.econMod = (t.econMod or 0) + 6 end end end,
  deal_cards = function(cards) local s, p = M.s, V.person
    local has = s.b or s.p or s.r[1]
    if has or p and p.cash >= 12000 then table.insert(cards, min(#cards + 1, 4), { L('Большие ставки: ', 'Big stakes: ') .. (has and V.money(M.worth()) or L('банк, газета, железная дорога', 'a bank, a newspaper, a railway')), function() V.screen = 'mogul' end }) end end,
  screens = { mogul = drawMain, mg_bank = drawBank, mg_rails = drawRails, mg_line = drawLine, mg_paper = drawPaper },
})
