-- 38_stock.lua: the exchange. Shares belong to real plants in real towns, and one may go and look at the plant.
-- Later come currencies, a fund and digital money; the hero can sell shares of a firm of his own
local V = App.V
local fl, min, max, round, clamp = App.math.fl, App.math.min, App.math.max, App.math.round, App.math.clamp
local L, roll = V.L, V.roll
local W, Civic, Hero, Scene, Week = V.World, V.Civic, V.Hero, V.Scene, V.Week
local dice = Scene.dice
local function T(v) return L(v[1], v[2]) end
local function now() return V.elapsed or 0 end
-- a = { k kind, c town or country, u product, p price, v what it is worth (cents), x an empty shell, s seen on day, h old prices }; own[i] = { n, paid cents }; ipo[firm] = { s share %, m mood }
local S
local function blank() return { own = {}, ipo = {} } end
S = blank()
local M = {}
V.Stock = M
function M.get() return S end
local BRAND = { {'Заря','Dawn'}, {'Прогресс','Progress'}, {'Титан','Titan'}, {'Братья Линд','Lind Brothers'}, {'Север','North'}, {'Феникс','Phoenix'}, {'Орион','Orion'}, {'Надежда','Hope'}, {'Гранит','Granite'}, {'Меркурий','Mercury'}, {'Атлант','Atlas'}, {'Рассвет','Sunrise'} }
local MONEY = { {'крона','crown'}, {'лира','lira'}, {'талер','thaler'}, {'франк','franc'}, {'динар','dinar'}, {'песо','peso'}, {'дукат','ducat'}, {'марка','mark'} }
local function cents(n) return '$' .. fl(n / 100) .. '.' .. string.format('%02d', n % 100) end
function M.name(a)
  if a.k == 'co' then return '«' .. T(BRAND[a.b]) .. '»' end
  if a.k == 'fx' then return T(MONEY[(a.c - 1) % #MONEY + 1]) .. ' · ' .. W.title(W.Countries()[a.c]) end
  return a.k == 'bond' and L('Государственный заём', 'State loan') or a.k == 'fund' and L('Фонд всего рынка', 'Whole market fund') or L('Цифровая монета', 'Digital coin')
end
local function about(a)
  if a.k == 'co' then return W.product(W.Cities()[a.c], a.u) .. ', ' .. W.title(W.Cities()[a.c]) end
  return a.k == 'fx' and L('валюта', 'currency') or a.k == 'bond' and L('4% в год, цена почти не ходит', '4% a year, a steady price') or a.k == 'fund' and L('понемногу от каждого завода', 'a little of every plant') or L('держится на честном слове', 'rests on a word of honour')
end
local function fill()
  if not S.a then
    S.a = { { k = 'bond', p = 2500, v = 2500, h = { 2500 } } }
    local seen, n = {}, #W.Cities()
    for q = 1, n do local c = (roll(q, 901, n) + q * 7) % n + 1; local t = W.Cities()[c]
      if #S.a < 11 and not seen[c] and not t.ghost and t.items and t.items[1] then
        seen[c] = true; local v = 800 + roll(c, 902, 40) * 100
        S.a[#S.a + 1] = { k = 'co', c = c, u = 1, b = #S.a, p = round(v * (70 + roll(c, 903, 70)) / 100), v = v, h = {} }
      end end
    if #S.a > 4 then S.a[4].x = now() + 250 + dice(300) end
  end
  local function has(k) for _, a in ipairs(S.a) do if a.k == k then return true end end end
  local function add(k, c, v) S.a[#S.a + 1] = { k = k, c = c, p = v, v = v, h = {} } end
  if V.year >= 1971 and not has('fx') then for c = 1, min(6, #W.Countries()) do add('fx', c, 40 + roll(c, 905, 30) * 12) end end
  if V.year >= 1976 and not has('fund') then add('fund', nil, 5000) end
  if V.year >= 2010 and not has('coin') then add('coin', nil, 900) end
end
-- where the orders are given: a big town, a wire to the broker, later a telephone in the pocket. The fee in thousandths
function M.fee() local t = W.city(V.hero)
  if V.year >= 1998 then return 3 elseif t and not t.ghost and t.class >= 3 then return 10 elseif V.year >= 1905 and t and not t.ghost then return 25 end end
local GOODN = { {'получил заказ от флота','won an order from the navy'}, {'нанял ночную смену','hired a night shift'}, {'выпустил новинку, её раскупили до обеда','made a novelty, sold out before noon'}, {'расплатился с долгами','paid off its debts'} }
local BADN = { {'пожар на складе','a fire in the warehouse'}, {'директор уехал и не оставил адреса','the director left no address'}, {'партию вернули целиком','a whole batch was sent back'}, {'рабочие остановили станки','the workers stopped the machines'} }
local function step(p)
  fill()
  local crash = dice(420) == 1
  local sum, cnt = 0, 0
  for _, a in ipairs(S.a) do
    local was = a.p
    if a.k == 'co' then
      local t = W.Cities()[a.c]; local id = Civic.econState(t).id
      a.v = max(60, round(a.v * (10000 + ({ boom = a.v < 20000 and 14 or 4, stable = 6, stagnant = -3, decline = -25 })[id] + dice(131) - 66) / 10000))
      if V.Doom and V.Doom.hits()[a.c] and now() - V.Doom.hits()[a.c].d < 7 then a.v = round(a.v * 0.5); a.p = round(a.p * 0.6) end
      if dice(60) == 1 then local up = dice(2) == 1; a.v = round(a.v * (up and 1.2 or 0.8)); a.p = round(a.p * (up and 1.1 or 0.88)); S.news = { d = now(), s = M.name(a) .. ': ' .. T((up and GOODN or BADN)[dice(4)]) } end
      if a.x then a.p = round(a.p * 1.008) + 1
        if now() > a.x then a.p, a.v, a.x, a.dead = 4, 60, nil, true; S.news = { d = now(), s = M.name(a) .. L(': завода не существовало. Были ворота и вывеска.', ': there was no plant. Only a gate and a sign.') } end
      else a.p = a.p + round((a.v - a.p) * 0.05) end
      a.p = max(4, round(a.p * (970 + dice(59)) / 1000)); sum = sum + a.p; cnt = cnt + 1
    elseif a.k == 'fx' then a.v = clamp(round(a.v * (995 + dice(9)) / 1000), 10, 4000); if dice(220) == 1 then a.v = round(a.v * 0.6); S.news = { d = now(), s = M.name(a) .. L(': курс обрушили указом, в пятницу вечером.', ': devalued by decree, on a Friday evening.') } end; a.p = max(5, a.p + round((a.v - a.p) * 0.3) + dice(5) - 3)
    elseif a.k == 'coin' then a.p = clamp(round(a.p * (860 + dice(287)) / 1000), 20, 900000) end
    if crash and a.k ~= 'bond' and a.k ~= 'fx' then a.p = max(4, round(a.p * 0.62)) end
    a.h[#a.h + 1] = was; if #a.h > 24 then table.remove(a.h, 1) end
  end
  for _, a in ipairs(S.a) do if a.k == 'fund' and cnt > 0 then local m = sum / cnt; if S.mean then a.p = max(50, round(a.p * clamp(m / S.mean, 0.5, 1.5))) end end end
  S.mean = cnt > 0 and round(sum / cnt) or nil
  if crash then S.news = { d = now(), s = L('Обвал на бирже. Маклеры считают, сколько стоит карандаш.', 'The exchange has crashed. Brokers are counting what a pencil costs.') } end
  if S.news and S.news.d == now() and next(S.own) then V.log(L('Биржа','Exchange'), S.news.s) end
  -- dividends four times a year
  S.q = (S.q or 0) + 1
  if S.q >= 13 then S.q = 0; local got = 0
    for i, o in pairs(S.own) do local a = S.a[i]; if a and o.n > 0 then if a.k == 'bond' then got = got + o.n * 25 elseif a.k == 'co' and not a.dead and not a.x then got = got + o.n * a.v * 0.009 elseif a.k == 'fund' then got = got + o.n * a.p * 0.007 end end end
    got = round(got / 100); if got > 0 then p.cash = p.cash + got; V.log(L('Биржа','Exchange'), L('Дивиденды и проценты: ', 'Dividends and interest: ') .. V.dollars(got) .. '.') end
  end
end
function M.buy(i, money)
  local a, p, fee = S.a[i], V.person, M.fee()
  if not fee then V.err = L('Отсюда до маклера не достучаться.', 'No broker can be reached from here.'); return false end
  local price = a.p * (1 + fee / 1000)
  local o = S.own[i] or { n = 0, b = 0 }
  local n = min(fl(min(money, p.cash) * 100 / price), fl(800000 / a.p) - o.n)
  if n < 1 then V.err = L('Не хватает даже на одну, или столько вам не продадут.', 'Not enough for a single one, or no more are sold to you.'); return false end
  return App.tx(function()
    local c = min(p.cash, math.ceil(n * price / 100)); p.cash = p.cash - c; o.n = o.n + n; o.b = o.b + c; S.own[i] = o
    V.err = L('Куплено: ', 'Bought: ') .. n .. L(' шт. за ', ' for ') .. V.dollars(c) .. '.'; Hero.gainCraft(p, 11, dice(4) == 1 and 1 or 0); return true
  end)
end
function M.sell(i, part)
  local a, p, o, fee = S.a[i], V.person, S.own[i], M.fee()
  if not fee or not o or o.n < 1 then V.err = L('Продать сейчас нельзя.', 'Cannot sell now.'); return false end
  return App.tx(function()
    local n = part and max(1, fl(o.n * part)) or o.n; local got = fl(n * a.p * (1 - fee / 1000) / 100); local base = round(o.b * n / o.n)
    p.cash = p.cash + got; o.n = o.n - n; o.b = o.b - base; if o.n < 1 then S.own[i] = nil end
    V.err = L('Продано за ', 'Sold for ') .. V.dollars(got) .. (got >= base and L(', прибыль ', ', profit ') or L(', убыток ', ', loss ')) .. V.dollars(math.abs(got - base)) .. '.'; return true
  end)
end
-- two hours at the gates: what the papers do not print
function M.look(i)
  local a, p = S.a[i], V.person
  if W.S(V.hero) ~= a.c then V.err = L('Завод в городе ', 'The plant is in ') .. W.title(W.Cities()[a.c]) .. '.'; return false end
  if not Week.spend(120) then return false end
  return App.tx(function() a.s = now(); a.r = a.x and 0 or round(a.v * 100 / a.p); p.energy = max(0, p.energy - 8); return true end)
end
function M.seen(a)
  if not a.s or now() - a.s > 120 then return L('Акции в газете одно, а завод другое. Съездите и посмотрите сами.', 'Shares in the paper are one thing, the plant is another. Go and see for yourself.') end
  if a.r == 0 then return L('Вы видели: свежие ворота, вывеска, за ними пустырь и сторож. Станки нарисованы на заборе.', 'You saw fresh gates and a sign, behind them waste ground and a watchman. The machines are painted on the fence.') end
  return a.r >= 115 and L('Вы видели: три смены, очередь грузовиков, в столовой смеются. Акции стоят дешевле завода.', 'You saw three shifts, a queue of lorries, laughter in the canteen. The shares are cheaper than the plant.')
    or a.r <= 87 and L('Вы видели: половина цехов под замком, директор с новым автомобилем. Акции переоценены.', 'You saw half the shops locked and a director with a new motor car. The shares are too dear.')
    or L('Вы видели: обычный завод, обычный дым. Цена честная.', 'You saw an ordinary plant and ordinary smoke. The price is fair.')
end
function M.expose(i)
  local a, p = S.a[i], V.person
  if not (a.x and a.s and now() - a.s <= 120) then return false end
  return App.tx(function() a.p, a.v, a.x, a.dead = 4, 60, nil, true; p.cash = p.cash + 60; V.Politics.addFame(W.S(V.hero) or a.c, 10); V.err = L('Газета вышла с фотографией забора. Вам $60 и известность +10.', 'The paper printed the photo of the fence. You get $60 and fame +10.'); if V.Past then V.Past.add(L('Вы разоблачили завод, которого не было: ', 'You exposed a plant that never was: ') .. M.name(a) .. '.') end; return true end)
end

-- ---------------------------------------------------------------- shares of one's own firm
function M.worth(f) return max(0, V.Biz.liquidationValue(f)) + max(0, round((S.avg and S.avg[f.id] or f.lastProfit or 0) * 45)) end
function M.issue(f, share)
  local w = M.worth(f)
  if f.illegal then V.err = L('Подпольный цех на биржу не берут.', 'An illegal workshop is not listed.'); return false end
  if w < 5000 then V.err = L('Биржа берёт дело от $5000. Ваше тянет на ', 'The exchange lists firms from $5000. Yours makes ') .. V.dollars(w) .. '.'; return false end
  local q = S.ipo[f.id] or { s = 0, m = 60 }
  if q.s + share > 80 then V.err = L('Больше 80% продать нельзя.', 'No more than 80% can be sold.'); return false end
  return App.tx(function()
    local got = round(w * share / 100 * 0.92); V.person.cash = V.person.cash + got; q.s = q.s + share; S.ipo[f.id] = q
    V.err = L('Выпуск разошёлся. Вам ', 'The issue is sold. You get ') .. V.dollars(got) .. '.'
    V.log(L('Биржа','Exchange'), f.name .. L(': продано акций ', ': shares sold ') .. q.s .. '%.'); if V.Past and q.s == share then V.Past.add(f.name .. L(' вышло на биржу.', ' went public.'), true) end; return true
  end)
end
function M.buyback(f)
  local q, p = S.ipo[f.id], V.person; local c = round(M.worth(f) * q.s / 100 * 1.1)
  if p.cash < c then V.err = L('Нужно ', 'You need ') .. V.dollars(c) .. '.'; return false end
  return App.tx(function() p.cash = p.cash - c; S.ipo[f.id] = nil; return true end)
end
-- a closed firm is shared with those who own its shares
local sellFirm = V.Biz.closeAndSellFirm
function V.Biz.closeAndSellFirm(idx)
  local f = V.Biz.firms[idx]; local q = f and S.ipo[f.id]; local w = q and V.Biz.liquidationValue(f)
  local ok, got = sellFirm(idx)
  if ok and q then V.person.cash = max(0, V.person.cash - round(w * q.s / 100)); S.ipo[f.id] = nil end
  return ok, got
end
local function holders(p, led)
  S.avg = S.avg or {}
  for k = #V.Biz.firms, 1, -1 do local f = V.Biz.firms[k]
    S.avg[f.id] = round((S.avg[f.id] or f.lastProfit or 0) * 0.85 + (f.lastProfit or 0) * 0.15)
    local q = S.ipo[f.id]
    if q then
      local due = round(max(0, f.lastProfit or 0) * q.s / 100); local a = min(due, max(0, f.cash)); f.cash = f.cash - a; p.cash = max(0, p.cash - (due - a))
      q.m = clamp(q.m + ((f.lastProfit or 0) > 0 and 1 or -3), 0, 100)
      if q.s > 50 and q.m < 15 then
        local s = f.name .. L(': акционеры сняли вас с поста. Вам выплатили вашу долю.', ': the shareholders removed you and paid you your part.'); V.Biz.closeAndSellFirm(k); V.log(L('Биржа','Exchange'), s); if led then led.stopReason = s end
      elseif not V.noEvents and not Scene.q[1] and dice(40) == 1 and W.S(V.hero) then Scene.push('sx_meet', { f = f.id, n = f.name }) end
    end
  end
end
local function mood(a, n) local q = S.ipo[a.f]; if q then q.m = clamp(q.m + n, 0, 100) end end
Scene.add({
  sx_meet = { t = {'Собрание акционеров','The shareholders meet'}, x = {'{n}. Сорок человек, у каждого по пять акций и по десять вопросов. Первый: почему на собрании нет бутербродов.','{n}. Forty people with five shares and ten questions each. The first: why are there no sandwiches.'}, o = {
    { {'Подать бутерброды · $10','Serve sandwiches · $10'}, function(p, a) if p.cash < 10 then V.err = L('Нужно $10.', 'You need $10.'); return false end; p.cash = p.cash - 10; mood(a, 12); return L('Остальные вопросы сняли единогласно.', 'The other questions were dropped unanimously.') end },
    { {'Показать честный отчёт','Show an honest report'}, function(p, a) mood(a, dice(2) == 1 and 10 or -4); p.stress = min(100, p.stress + 4); return L('Цифры читали вслух. Одна старушка нашла ошибку на цент.', 'The figures were read aloud. One old lady found an error of one cent.') end },
    { {'Пообещать золотые горы','Promise mountains of gold'}, function(p, a) mood(a, 16); p.stress = min(100, p.stress + 10); return L('Аплодировали стоя. Теперь вам надо где-то взять горы.', 'They applauded standing. Now you must find the mountains.') end } } },
  sx_tip = { t = {'Шёпот у кассы','A whisper at the desk'}, x = {'Маклер наклоняется: «{n}. Не спрашивайте откуда. Только завтра все узнают».','The broker leans over: "{n}. Do not ask how I know. Tomorrow everybody will."'}, o = {
    { {'Купить на $30','Buy for $30'}, function(p, a) fill(); local q = S.a[a.i or 2]; if p.cash < 30 then V.err = L('Нужно $30.', 'You need $30.'); return false end; if dice(100) <= 45 then q.p = round(q.p * 1.25) else q.p = round(q.p * 0.8) end; p.cash = p.cash - 30; local o = S.own[a.i or 2] or { n = 0, b = 0 }; local n = max(1, fl(3000 / q.p)); o.n, o.b = o.n + n, o.b + 30; S.own[a.i or 2] = o; return L('Вы купили. Маклер тоже: у вас.', 'You bought. So did the broker: from you.') end },
    { {'Поблагодарить и уйти','Thank him and leave'}, { stress = -2 }, {'К вечеру он шептал это уже всему залу.','By evening he was whispering it to the whole hall.'} } } } })

-- ---------------------------------------------------------------- screens
local function chart(a, x, y, w, h)
  local n = #a.h + 1; local lo, hi = a.p, a.p
  for _, q in ipairs(a.h) do lo, hi = min(lo, q), max(hi, q) end
  if hi - lo < a.p * 0.06 then lo, hi = lo - a.p * 0.05, hi + a.p * 0.05 end
  local px, py
  for k = 1, n do local q = a.h[k] or a.p; local X, Y = x + round((k - 1) * w / max(1, n - 1)), y + h - round((q - lo) * h / max(1, hi - lo)); if px then V.line(px, py, X, Y); V.line(px, py + 1, X, Y + 1) end; px, py = X, Y end
end
local function pct(a) local o = a.h[max(1, #a.h - 3)] or a.p; local n = round((a.p - o) * 100 / max(1, o)); return (n > 0 and '+' or '') .. n .. '%' end
local function drawOne(i)
  local a, p, fee, o = S.a[i], V.person, M.fee(), S.own[i]
  V.header(M.name(a), about(a))
  V.bold(16, 82, cents(a.p), 200, 28); V.text(230, 90, L('за месяц ', 'in a month ') .. pct(a), 230, 18)
  V.box(14, 124, 452, 130); chart(a, 20, 132, 440, 114)
  V.text(16, 264, o and (L('У вас ', 'You hold ') .. o.n .. L(' шт. на ', ' worth ') .. V.dollars(fl(o.n * a.p / 100)) .. L(', заплачено ', ', paid ') .. V.dollars(o.b)) or L('У вас таких нет', 'You hold none'), 448, 18)
  V.text(16, 290, fee and L('Комиссия маклера ', 'Broker\'s fee ') .. fee / 10 .. '%' or L('Биржа в больших городах. Отсюда не торговать.', 'The exchange is in big towns. No trading from here.'), 448, 17)
  local y = 318
  if a.k == 'co' then y = V.wrap(M.seen(a), y, 444, 24, 3) + 6
    V.btn(8, 406, 228, 50, L('Посмотреть завод · 2 ч', 'See the plant · 2 h'), function() M.look(i) end)
    if a.x and a.r == 0 and a.s and now() - a.s <= 120 then V.btn(244, 406, 228, 50, L('Рассказать газете', 'Tell the paper'), function() M.expose(i) end)
    else V.btn(244, 406, 228, 50, L('Где это на карте', 'Where it is'), function() local c = W.cityHex(a.c); V.center, V.sel, V.layerKey = c, c, nil; V.screen = 'map' end) end
  end
  for k, m in ipairs({ 25, 100, 500 }) do V.btn(8 + (k - 1) * 156, 470, 152, 54, L('На ', 'For ') .. V.dollars(m), function() M.buy(i, m) end) end
  V.btn(8, 530, 464, 50, L('Купить на всё: ', 'Buy for all: ') .. V.dollars(p.cash), function() V.confirm(L('Вложить всё?', 'Put in everything?'), L('Есть и платить за жильё будет нечем, пока не продадите.', 'There will be nothing for food and rent until you sell.'), function() M.buy(i, p.cash) end, L('Купить', 'Buy')) end)
  if o then V.btn(8, 590, 228, 54, L('Продать половину', 'Sell half'), function() M.sell(i, 0.5) end); V.btn(244, 590, 228, 54, L('Продать всё', 'Sell all'), function() M.sell(i) end) end
  V.bottom(function() S.i = nil end)
end
local function draw()
  fill()
  if S.i and S.a[S.i] then return drawOne(S.i) end
  V.header(L('Биржа', 'The exchange'), L('акции, займы, валюта', 'shares, loans, currencies'))
  local sum = 0; for i, o in pairs(S.own) do if S.a[i] then sum = sum + fl(o.n * S.a[i].p / 100) end end
  V.bold(16, 80, L('Ваши бумаги стоят ', 'Your papers are worth ') .. V.dollars(sum), 448, 20)
  V.tabs({ L('Торги','Market'), L('Мои','Mine'), L('Свой выпуск','My issue') })
  if V.filter == 3 then
    local a, b = V.pager(628, #V.Biz.firms, 3); local y = 204
    if #V.Biz.firms == 0 then V.wrap(L('Когда у вас будет завод или магазин, часть его можно продать людям. Деньги сразу, зато прибылью придётся делиться, а больше половины отдать опасно: уволят.', 'When you own a plant or a shop you may sell a part of it to people. Money at once, but the profit is shared, and giving away more than half is dangerous: they may dismiss you.'), 220, 444, 26) end
    for k = a, b do local f = V.Biz.firms[k]; local q = S.ipo[f.id]
      V.card(8, y, 464, 130); V.bold(20, y + 8, f.name, 440, 19)
      V.text(20, y + 36, L('Дело стоит ', 'The firm is worth ') .. V.dollars(M.worth(f)) .. (q and L(' · чужих акций ', ' · sold ') .. q.s .. L('% · настроение ', '% · mood ') .. q.m or ''), 440, 17)
      for j, s in ipairs({ 10, 25, 40 }) do V.btn(16 + (j - 1) * 112, y + 70, 106, 50, s .. '%', function() V.confirm(L('Продать акции: ', 'Sell shares: ') .. s .. '%?', L('Вам ', 'You get ') .. V.dollars(round(M.worth(f) * s / 100 * 0.92)) .. L('. Эта часть прибыли будет уходить людям каждую неделю.', '. This part of the profit will go to people every week.'), function() M.issue(f, s) end, L('Выпустить', 'Issue')) end) end
      if q then V.btn(352, y + 70, 112, 50, L('Выкупить', 'Buy back'), function() V.confirm(L('Выкупить акции?', 'Buy the shares back?'), V.dollars(round(M.worth(f) * q.s / 100 * 1.1)) .. '.', function() M.buyback(f) end, L('Выкупить', 'Buy')) end) end
      y = y + 138 end
    V.bottom(V.back); return
  end
  local list = {}
  for i, a in ipairs(S.a) do if V.filter == 1 or S.own[i] then list[#list + 1] = i end end
  if #list == 0 then V.wrap(L('Бумаг пока нет. Самые спокойные: государственный заём.', 'No papers yet. The calmest is the state loan.'), 220, 444, 26) end
  local a, b = V.pager(628, #list, 6)
  for k = a, b do local i = list[k]; local q = S.a[i]; local y = 200 + (k - a) * 66
    V.card(8, y, 464, 61, function() S.i = i end)
    V.bold(18, y + 7, M.name(q), 250, 18); V.text(18, y + 34, S.own[i] and L('у вас ', 'you hold ') .. S.own[i].n .. ' · ' .. V.dollars(fl(S.own[i].n * q.p / 100)) or about(q), 262, 15)
    chart(q, 286, y + 10, 76, 40); V.bold(374, y + 8, cents(q.p), 94, 17); V.text(374, y + 34, pct(q), 90, 16) end
  if S.news and now() - S.news.d < 14 then V.text(16, 602, S.news.s, 448, 16) end
  V.bottom(V.back)
end
App.reg('stock', {
  reset = function() S = blank() end,
  week_end = function(p, led)
    if not p.alive then return end
    step(p); holders(p, led)
    if next(S.own) and not V.noEvents and not Scene.q[1] and dice(30) == 1 and M.fee() and W.S(V.hero) then local i = 1 + dice(min(9, #S.a - 1)); if S.a[i].k == 'co' and not S.a[i].dead then Scene.push('sx_tip', { i = i, n = M.name(S.a[i]) }) end end
  end,
  extra = function() return S end, setExtra = function(x) S = blank(); for k, v in pairs(x) do S[k] = v end end,
  deal_cards = function(cards) cards[#cards + 1] = { L('Биржа: акции, займы, валюта', 'The exchange: shares, loans, currencies'), function() S.i = nil; V.open('stock', 1) end } end,
  screens = { stock = draw },
})
