-- 53_purse.lua: the town purse. Where the money comes from and goes, how much a mayor may carry away, how to flee with it, and gifts to the town
local V = App.V
local fl, min, max, round, clamp = App.math.fl, App.math.min, App.math.max, App.math.round, App.math.clamp
local L = V.L
local W, Civic, Know, Scene, Pol, Town, Mayor, Law = V.World, V.Civic, V.Know, V.Scene, V.Politics, V.Town, V.Mayor, V.EduLaw
local function T(v) return L(v[1], v[2]) end
local function now() return V.elapsed or 0 end
local function dice(n) return Scene.dice(n) end

local P = {}
V.Purse = P
-- g[town] = given in all; back = { town, sum } to be taken away by a court; hunt = { country, sum, day } after a flight
local S
local function blank() return { g = {}, t = 0 } end
S = blank()

-- $840, $12 400, $84 тыс., $3.1 млн: a town sum must fit into a narrow column
P.short = V.money

-- ---------------------------------------------------------------- who is paid out of each line
-- share of the line, pay in average wages; without a wage it is things, not people
local STAFF = {
  care = { { {'Врачи','Doctors'}, 0.42, 2.2 }, { {'Медсёстры, санитары','Nurses, orderlies'}, 0.30, 0.9 }, { {'Лекарства и бинты','Medicines, bandages'}, 0.16 }, { {'Ремонт, отопление, еда','Repairs, heating, food'}, 0.12 } },
  edu = { { {'Учителя','Teachers'}, 0.62, 1.3 }, { {'Сторожа, уборка','Caretakers'}, 0.12, 0.6 }, { {'Книги, отопление, ремонт','Books, heating, repairs'}, 0.26 } },
  safe = { { {'Полицейские','Policemen'}, 0.48, 1.1 }, { {'Пожарные','Firemen'}, 0.26, 1 }, { {'Машины, форма, рации','Cars, uniforms, radios'}, 0.26 } },
  clean = { { {'Слесари, инженеры','Fitters, engineers'}, 0.28, 1.1 }, { {'Дворники, мусорщики','Sweepers, dustmen'}, 0.34, 0.65 }, { {'Трубы, насосы, грузовики','Pipes, pumps, lorries'}, 0.38 } },
  road = { { {'Дорожные рабочие','Road workers'}, 0.46, 0.9 }, { {'Щебень, асфальт, катки','Gravel, asphalt, rollers'}, 0.54 } },
  social = { { {'Получают пособие','People on benefit'}, 0.72, 0.25 }, { {'Сиделки, воспитатели','Carers, tutors'}, 0.16, 0.8 }, { {'Еда и уголь приютам','Food, coal for shelters'}, 0.12 } },
}
P.STAFF = STAFF
local function line(key) for _, ln in ipairs(Mayor.LINES) do if ln[1] == key then return ln end end end
-- people, what one gets, all together
function P.staff(cid, key, k)
  local e, cost = STAFF[key][k], Mayor.cost(cid, line(key))
  local sum = cost * e[2]
  if not e[3] then return nil, nil, round(sum) end
  local pay = max(1, round(Pol.flow(cid).wage * e[3]))
  return sum > 0 and max(1, round(sum / pay)) or 0, pay, round(sum)
end
function P.doctors(cid)
  local t = W.Cities()[cid]
  if (t.d and t.d.doctors or 0) <= 0 then return 0 end
  return (P.staff(cid, 'care', 1))
end

-- ---------------------------------------------------------------- the number pad: any sum
P.sum = 0
local function pad(y, limit)
  P.sum = clamp(P.sum, 0, max(0, limit))
  V.box(8, y, 464, 56); V.bold(16, y + 12, V.dollars(P.sum), 448, 30, true)
  local function key(c, r, w, label, fn) V.btn(8 + c * 93, y + 62 + r * 54, w, 50, label, fn) end
  local function add(q) return function() P.sum = min(limit, P.sum * (q == '00' and 100 or 10) + (tonumber(q) or 0)) end end
  for r = 0, 2 do for c = 0, 2 do local q = tostring(r * 3 + c + 1); key(c, r, 89, q, add(q)) end end
  key(0, 3, 89, '0', add('0')); key(1, 3, 89, '00', add('00')); key(2, 3, 89, L('Стереть', 'Erase'), function() P.sum = fl(P.sum / 10) end)
  key(3, 0, 182, L('Всё', 'Everything'), function() P.sum = limit end)
  key(3, 1, 182, L('Половина', 'Half'), function() P.sum = fl(limit / 2) end)
  key(3, 2, 182, L('Десятая часть', 'One tenth'), function() P.sum = fl(limit / 10) end)
  key(3, 3, 182, L('Сначала', 'Clear'), function() P.sum = 0 end)
  return y + 62 + 4 * 54 + 4
end

-- ---------------------------------------------------------------- stealing
-- The bigger the part of the treasury, the louder it is missed
function P.noise(treas, n) return clamp(6 + round(120 * (n / max(1, treas)) ^ 0.7), 7, 100) end
function P.steal(cid, n)
  local p = V.person
  local _, treas = Pol.ensureCityGov(cid)
  n = fl(n)
  if Pol.mayorCid ~= cid or n < 1 then return false, L('Назовите сумму.', 'Name the sum.') end
  if n > treas then return false, L('В казне столько нет.', 'The treasury does not hold that much.') end
  return App.tx(function()
    local part = n / max(1, treas)
    Pol.treasury[cid] = treas - n; p.cash = p.cash + n
    Mayor.took = Mayor.took + n; Mayor.susp = min(100, Mayor.susp + P.noise(treas, n))
    p.stress = min(100, (p.stress or 0) + 4 + fl(part * 14))
    if part >= 0.3 then Pol.changeApproval(cid, -fl(part * 20)) end
    V.err = part >= 0.8 and L('В сейфе осталась скрепка. Бухгалтер смотрит на неё и молчит. До ревизии считанные дни.', 'A paper clip is left in the safe. The accountant looks at it in silence. The audit is days away.')
      or part >= 0.3 and L('Чемодан еле закрылся. Учителям задержат зарплату, и они об этом спросят.', 'The suitcase barely shut. Teachers will be paid late and will ask why.')
      or part >= 0.05 and L('Провели как «ремонт фонтана». Фонтана в городе нет.', 'Entered as "fountain repairs". The town has no fountain.')
      or L('Никто не заметил. Кажется.', 'Nobody noticed. It seems.')
    V.log(L('Казна', 'Treasury'), L('Взято себе: ', 'Taken for yourself: ') .. V.dollars(n) .. '.')
    return true
  end)
end
-- Days in prison for the sum, and what a court will look for
function P.term(cid, took) return V.Code.term(cid, took) end
function P.owed() return S.back and S.back[2] or 0 end
function P.clear() S.back = nil end
function P.owe(cid, n) if n > 0 then S.back = { cid, n } end end
function P.seize()
  local b, p = S.back, V.person
  if not b then return 0 end
  S.back = nil
  local n = min(max(0, p.cash), b[2])
  if n < 1 then return 0 end
  p.cash = p.cash - n
  if W.Cities()[b[1]] then local _, tr = Pol.ensureCityGov(b[1]); Pol.treasury[b[1]] = tr + n end
  V.log(L('Суд', 'Court'), L('Украденное вернули в казну: ', 'What was stolen went back to the treasury: ') .. V.dollars(n) .. '.')
  return n
end

-- ---------------------------------------------------------------- flight abroad
local WAY = {
  { {'Ночной поезд, чужой паспорт','A night train, a false passport'}, 66, {'Паспорт на имя человека с усами. Усы придётся отрастить.','The passport belongs to a man with a moustache. You will have to grow one.'} },
  { {'Лодка контрабандистов','A smugglers\' boat'}, 84, {'Надёжно, но возьмут шестую часть всего, что при вас.','Reliable, but they take a sixth of all you carry.'} },
  { {'Официальный визит','An official visit'}, 78, {'Бесплатно и с оркестром. Если вас ещё ни в чём не подозревают.','Free and with a band. If nobody suspects you yet.'} },
}
P.WAY = WAY
function P.fare(k, cid)
  if k == 1 then return (Pol.flow(cid).wage) * 6 elseif k == 2 then return max(50, fl(V.person.cash / 6)) end
  return 0
end
function P.chance(k)
  return clamp(round((V.Odds.sneak(WAY[k][2])) - Mayor.susp * (k == 3 and 0.75 or k == 1 and 0.35 or 0.2)), 5, 95)
end
-- The nearest towns of other countries, one in each
function P.havens(cid)
  local home, x, y = W.Cities()[cid].country, W.xy(W.cityHex(cid))
  local best = {}
  for k, t in ipairs(W.Cities()) do
    if t.country ~= home and not t.ghost then
      local a, b = W.xy(W.cityHex(k)); local d = (a - x) ^ 2 + (b - y) ^ 2
      local q = best[t.country]
      if not q or d < q[2] then best[t.country] = { k, d } end
    end
  end
  local out = {}
  for _, q in pairs(best) do out[#out + 1] = q end
  table.sort(out, function(a, b) return a[2] < b[2] or a[2] == b[2] and a[1] < b[1] end)
  for k = 1, #out do out[k] = out[k][1] end
  while #out > 3 do out[#out] = nil end
  return out
end
local function move(to)
  if V.Runs then V.Runs.cur = nil end; if V.Trip then V.Trip.cur = nil end
  V.hero = W.cityHex(to); V.sel, V.center = V.hero, V.hero
  V.Items.onHexEnter(V.hero); V.Transit.syncHere(); W.updateRoutes()
  Know.onArrive(to); if V.Store.swapActiveTown then V.Store.swapActiveTown(to) end
end
function P.flee(cid, k, to)
  local p = V.person
  if Pol.mayorCid ~= cid or W.S(V.hero) ~= cid then return false, L('Бежать надо из своего города.', 'You must flee from your own town.') end
  if not W.Cities()[to or 0] then return false, L('Бежать некуда: других стран нет.', 'There is nowhere to flee: there are no other countries.') end
  local fare, odds, took = P.fare(k, cid), P.chance(k), Mayor.took
  if p.cash < fare then return false, L('Нужно ', 'You need ') .. V.dollars(fare) .. '.' end
  if not V.Week.spend(240) then return false, V.err end
  return App.tx(function()
    p.cash = p.cash - fare; p.stress = min(100, (p.stress or 0) + 15)
    local charge = took > 0 and L('Казнокрадство', 'Embezzlement') or L('Бегство с поста', 'Desertion of office')
    local fine, days = 120 + fl(min(took, 4000000) / 4), took > 0 and P.term(cid, took) or 14
    local home = W.Cities()[cid].country
    if V.Odds.hit(odds) then
      P.owe(cid, took)
      move(to)
      local lc = Law.openCase(cid, charge, fine, days, 7); if V.Code.grand(cid, took) then lc.grand = 1 end
      Mayor.fall(L('Мэр уехал и не вернулся. На столе остались ключи и недопитый чай.', 'The mayor left and did not return. Keys and half a cup of tea remain on the desk.'))
      Pol.addFame(cid, -60)
      if took > 0 then S.hunt = { home, took, now() + 25 + dice(40) } end
      if V.Past then V.Past.add(L('Побег за границу с казной: ', 'Fled abroad with the treasury: ') .. W.title(W.Cities()[to]) .. ', ' .. V.dollars(took) .. '.', true) end
      V.err = L('Граница позади. ', 'The border is behind you. ') .. W.title(W.Cities()[to]) .. L(': новый город, старый чемодан. Домой теперь нельзя, там суд.', ': a new town, an old suitcase. You cannot go home now: a court is waiting.')
      V.log(L('Побег', 'Flight'), V.err)
      V.screen = 'place'
    else
      P.owe(cid, took); P.seize()
      local lc = Law.openCase(cid, charge, fine, days, 3); if V.Code.grand(cid, took) then lc.grand = 1 end
      Mayor.fall(L('Мэра сняли с границы вместе с чемоданом.', 'The mayor was taken off at the border together with the suitcase.'))
      Pol.addFame(cid, -40)
      V.err = k == 1 and L('Пограничник посмотрел на паспорт, на вас и спросил, где усы. Деньги забрали, через три дня суд.', 'The guard looked at the passport, at you, and asked where the moustache was. The money is taken, the trial is in three days.')
        or k == 2 and L('Лодка села на мель под прожектором. Деньги забрали, через три дня суд.', 'The boat ran aground under a searchlight. The money is taken, the trial is in three days.')
        or L('Оркестр играл, пока чемодан открывали. Деньги забрали, через три дня суд.', 'The band played while the suitcase was opened. The money is taken, the trial is in three days.')
      V.log(L('Побег', 'Flight'), V.err)
      V.screen = 'place'
    end
    return true
  end)
end
Scene.add({
  p_hunt = { t = {'Человек в сером плаще', 'The man in a grey coat'}, x = {'Он садится напротив и кладёт на стол вашу фотографию. «Город просит вернуть {m}. Я прошу меньше».', 'He sits down opposite and puts your photograph on the table. "The town wants {m} back. I want less."'},
    o = { { {'Откупиться пятой частью', 'Buy him off with a fifth'}, function(p, a)
        local n = min(max(0, p.cash), fl((tonumber(a.s) or 0) / 5)); p.cash = p.cash - n; if n >= fl((tonumber(a.s) or 0) / 10) then S.hunt = nil end
        if S.hunt then S.hunt[3] = now() + 30 end
        return V.dollars(n) .. (S.hunt and L('. Он пересчитал и поморщился: «Я ещё зайду».', '. He counted it and winced: "I will be back."') or L('. Фотографию он порвал. Обрывки забрал с собой.', '. He tore the photograph up. He took the scraps with him.')) end },
      { {'Уйти через кухню', 'Leave through the kitchen'}, function(p)
        p.energy = max(0, p.energy - 15)
        if V.Odds.hit((V.Odds.sneak(62))) then if S.hunt then S.hunt[3] = now() + 60 + dice(60) end; return L('Повар показал чёрный ход и попросил рецепт успеха. Через пару месяцев вас найдут снова.', 'The cook showed you the back door and asked for the recipe of success. In a couple of months they will find you again.') end
        local n = P.seize(); S.hunt = nil; p.stress = min(100, (p.stress or 0) + 25)
        return L('У чёрного хода ждал второй. Забрали всё, что нашли: ', 'A second one was waiting at the back door. They took all they found: ') .. V.dollars(n) .. '.' end },
      { {'Вернуть всё, что осталось', 'Give back all that is left'}, function(p)
        local n = P.seize(); S.hunt = nil; Law.legalCase = nil; p.stress = max(0, (p.stress or 0) - 20)
        return L('Вы вернули ', 'You gave back ') .. V.dollars(n) .. L('. Дело закрыли. Спать стало легче, жить дороже.', '. The case is closed. Sleep is easier, life is dearer.') end } } },
})

-- ---------------------------------------------------------------- gifts
-- Fame grows with everything given so far, so ten small gifts are worth one big one
local HEAD = { 0.8, 1, 1.3, 1.7, 2, 2.5 }
local function weight(cid, n) return 7 * math.log(1 + n / (2 * Pol.flow(cid).wage)) / (HEAD[W.Cities()[cid].class or 1] or 1) end
local RANK = { { 50, {'имя на табличке','your name on a plaque'} }, { 500, {'почётный гражданин','an honorary citizen'} }, { 5000, {'улица вашего имени','a street named after you'} } }
function P.given(cid) return S.g[cid] or 0 end
function P.rank(cid, n)
  local r
  for _, q in ipairs(RANK) do if (n or P.given(cid)) >= q[1] * Pol.flow(cid).wage then r = q end end
  return r
end
function P.note(cid, n)
  local was = P.given(cid)
  local up = max(n >= 20 and 1 or 0, round(weight(cid, was + n)) - round(weight(cid, was)))
  if was > 0 and n < 20 then up = 0 end
  local r0 = P.rank(cid, was)
  S.g[cid] = was + n
  Pol.addFame(cid, up)
  if Pol.mayorCid == cid then Pol.changeApproval(cid, min(15, round(up / 2))) end
  local r = P.rank(cid)
  if r and r ~= r0 then
    V.log(L('Благодарность', 'Gratitude'), W.title(W.Cities()[cid]) .. ': ' .. T(r[2]) .. '.')
    if V.Past then V.Past.add(L('Меценат, ', 'Patron of ') .. W.title(W.Cities()[cid]) .. ': ' .. T(r[2]) .. '.') end
    return up, r
  end
  return up
end
local GIFT = {
  { 'town', {'Казна','Treasury'}, {'Город решит сам, на что потратить. Это видно по дорогам.','The town decides what to spend it on. The roads will show.'} },
  { 'care', {'Больница','Hospital'}, {'Лекарства, врачи, койки. Медицина в городе станет лучше, пока хватит денег.','Medicines, doctors, beds. Health care improves while the money lasts.'} },
  { 'edu', {'Школы','Schools'}, {'Книги, печи, учителя. Школы будут открыты, пока хватит денег.','Books, stoves, teachers. Schools stay open while the money lasts.'} },
  { 'clean', {'Парки','Parks'}, {'Деревья, дворники, чистая вода. Город станет чище, пока хватит денег.','Trees, sweepers, clean water. The town is cleaner while the money lasts.'} },
  { 'poor', {'Бедным','The poor'}, {'Супная кухня и уголь на зиму. Благодарят не все, но помнят все.','A soup kitchen and coal for winter. Not all say thanks, but all remember.'} },
}
P.GIFT = GIFT
-- A tenth of a service's weekly money lifts it by a point for a week
function P.weeks(cid, key, n)
  local ln = line(key); if not ln then return 0 end
  local c = max(1, Pol.base(cid) * 0.92 * ln[3] * 0.1)
  return min(104, fl(n / c))
end
function P.give(cid, what, n)
  local p = V.person
  n = fl(n)
  if n < 1 then return false, L('Назовите сумму.', 'Name the sum.') end
  if n > p.cash then return false, L('Не хватает денег.', 'Not enough money.') end
  local _, treas = Pol.ensureCityGov(cid)
  return App.tx(function()
    p.cash = p.cash - n
    local s
    if what == 'town' then
      Pol.treasury[cid] = treas + n
      if Pol.mayorCid == cid and Mayor.took > 0 then -- paying back what was taken
        local b = min(n, Mayor.took); Mayor.susp = max(0, Mayor.susp - round(40 * b / Mayor.took)); Mayor.took = Mayor.took - b
        s = L('Деньги вернулись в сейф. Бухгалтер выдохнул и пошёл пить чай.', 'The money is back in the safe. The accountant breathed out and went for tea.')
      else s = L('В казну легло ', 'The treasury received ') .. V.dollars(n) .. '.' end
    elseif what == 'poor' then
      if V.Power then V.Power.honor = V.Power.honor + min(5, 1 + fl(n / 200)) end
      p.mood = min(100, (p.mood or 60) + min(15, 3 + fl(n / 100))); p.stress = max(0, (p.stress or 0) - min(12, 2 + fl(n / 100)))
      local meals = fl(n / max(0.2, Pol.flow(cid).wage / 60))
      s = L('Обедов хватит на ', 'Enough for meals: ') .. V.num(meals) .. L('. Очередь вежливая, суп густой.', '. The queue is polite, the soup is thick.')
    else
      local w = P.weeks(cid, what, n)
      if w >= 1 then
        local a = Pol.acts[cid] or {}; Pol.acts[cid] = a
        local o = a[what]
        a[what] = { max(o and o[1] or 0, w >= 26 and 2 or 1), min(104, (o and o[1] > 0 and o[2] or 0) + w) }
        Civic.refresh(); Town.touch()
        s = L('Хватит надолго, недель: ', 'It will last, weeks: ') .. a[what][2] .. '.'
      else s = ({ care = L('Купили бинты и градусник. Градусник подписали вашим именем.', 'They bought bandages and a thermometer. Your name is on the thermometer.'), edu = L('Купили глобус. На нём уже ищут, откуда вы.', 'They bought a globe. They are looking for where you come from.'), clean = L('Посадили липу. Первая собака уже одобрила.', 'They planted a lime tree. The first dog has approved it.') })[what] end
    end
    local up, r = P.note(cid, n)
    V.err = s .. (up > 0 and L(' Известность +', ' Fame +') .. up .. '.' or '') .. (r and L(' Теперь вы: ', ' You now have: ') .. T(r[2]) .. '.' or '')
    V.log(L('Меценат', 'Patron'), W.title(W.Cities()[cid]) .. ': ' .. V.dollars(n) .. '. ' .. s)
    P.sum = 0
    return true
  end)
end

-- ---------------------------------------------------------------- screens
function P.go(mode, a)
  P.mode, P.arg, P.sum, P.way, P.to, P.from = mode, a, 0, 1, 1, V.screen
  P.back = { V.screen, V.filter }
  V.err = nil; V.filter, V.page = 1, 1; V.screen = 'purse'
end
local function leave() local b = P.back or { 'politics' }; V.screen = b[1]; V.filter = b[2] end
local function try(fn) return function() local ok, m = fn(); if not ok then V.err = m or L('Сейчас нельзя.', 'Not now.') end end end
local function row(y, a, b, c) V.text(16, y, a, 292, 18); if b then V.bold(312, y, b, 152, 19, true) end; if c then V.text(16, y + 24, c, 448, 16) end end
local function pct(n) local s = string.format('%.1f', n):gsub('%.0$', ''); return L((s:gsub('%.', ',')), s) .. '%' end

local draws = {}
function draws.flow(cid, t)
  local f = Pol.flow(cid)
  local tax, treas = Pol.ensureCityGov(cid)
  local rev, spend, net = Pol.cityBudgetNumbers(cid)
  local own = Town.revenue(cid)
  local got = rev - max(0, own)
  local base = f.people + f.firms + f.land
  V.header(L('Деньги города', 'The town\'s money'), W.title(t) .. L(' · казна ', ' · treasury ') .. P.short(treas))
  local y = 78
  V.bold(16, y, L('Приходит за неделю ', 'Comes in a week ') .. P.short(rev), 448, 21); y = y + 32
  row(y, L('С зарплат, ', 'From wages, ') .. pct(tax * 0.6), P.short(got * f.people / base), V.num(f.work) .. L(' чел. получают в среднем ', ' people earn on average ') .. V.dollars(f.wage)); y = y + 50
  row(y, L('С предприятий, ', 'From firms, ') .. pct(tax * 0.25), P.short(got * f.firms / base), L('предприятий ', 'firms ') .. V.num(t.firms or 0) .. L(', продают на ', ', they sell for ') .. P.short(f.sales)); y = y + 50
  row(y, L('С земли и домов', 'From land and houses'), P.short(got * f.land / base)); y = y + 28
  if own > 0 then row(y, L('Постройки города', 'Town buildings'), P.short(own)); y = y + 28 end
  V.line(16, y + 2, 464, y + 2); y = y + 12
  V.bold(16, y, L('Уходит за неделю ', 'Goes out a week ') .. P.short(spend), 448, 21); y = y + 32
  for _, ln in ipairs(Mayor.LINES) do
    V.card(8, y - 4, 464, 38, function() P.mode, P.arg, P.up = 'line', ln[1], 'flow' end)
    V.text(18, y + 4, T(ln[2]), 270, 18); V.bold(300, y + 4, P.short(Mayor.cost(cid, ln)), 130, 19, true); V.bold(448, y + 2, '›', 20, 22)
    y = y + 42
  end
  if own < 0 then row(y, L('Постройки города', 'Town buildings'), P.short(-own)); y = y + 28 end
  if Mayor.debt > 0 and Pol.mayorCid == cid then row(y, L('Заём', 'The loan'), P.short(Mayor.debtWk or 0)); y = y + 28 end
  V.bold(16, y + 4, L('Итог недели ', 'Result of the week ') .. (net >= 0 and '+' or '') .. P.short(net), 448, 20)
end
function draws.line(cid, t)
  local ln = line(P.arg) or Mayor.LINES[1]
  local key = ln[1]
  V.header(T(ln[2]), W.title(t) .. L(' · деньги ', ' · money ') .. Mayor.level(cid, key) .. '%')
  V.bold(16, 80, L('В неделю ', 'A week ') .. V.dollars(Mayor.cost(cid, ln)), 448, 24)
  local y = 124
  if Mayor.cost(cid, ln) == 0 then y = V.wrap(L('Сейчас город за это не платит: таких учреждений нет или деньги остановлены.', 'The town pays nothing for this now: there are no such places or the money is stopped.'), y, 444, 24)
  else for k, e in ipairs(STAFF[key]) do
    local n, pay, sum = P.staff(cid, key, k)
    V.card(8, y, 464, 74)
    V.bold(18, y + 9, T(e[1]), 300, 20); V.bold(322, y + 9, P.short(sum), 140, 20, true)
    V.text(18, y + 42, n and (V.num(n) .. L(' чел. · по ', ' people · ') .. V.dollars(pay) .. L(' в неделю', ' a week each')) or L('вещи, а не люди', 'things, not people'), 440, 18)
    y = y + 82
  end end
  V.wrap(L('Средняя зарплата в городе ', 'The average wage in town is ') .. V.dollars(Pol.flow(cid).wage) .. L(' в неделю. Урежете деньги, и людей станет меньше.', ' a week. Cut the money and there will be fewer people.'), y + 8, 444, 24)
end
function draws.steal(cid, t)
  local _, treas = Pol.ensureCityGov(cid)
  treas = max(0, treas)
  V.header(L('Взять из казны', 'Take from the treasury'), L('в казне ', 'in the treasury ') .. V.dollars(treas))
  local y = V.wrap(Mayor.took > 0 and L('Вы уже взяли ', 'You have already taken ') .. V.dollars(Mayor.took) .. '. ' .. L('Сколько ещё?', 'How much more?') or L('Сколько? Чем больше доля казны, тем быстрее её хватятся.', 'How much? The bigger the part of the treasury, the sooner it is missed.'), 80, 444, 25, 3) + 8
  y = pad(y, treas)
  local n = P.sum
  local part = n / max(1, treas)
  V.bold(16, y + 6, n < 1 and ' ' or part >= 0.5 and L('Заметят почти сразу. Есть куда бежать?', 'Noticed almost at once. Have you a place to flee?') or part >= 0.15 and L('Заметят скоро', 'It will be noticed soon') or part >= 0.03 and L('Могут заметить', 'It may be noticed') or L('Потеряется в бумагах', 'It will be lost in the papers'), 448, 19)
  V.btn(8, y + 38, 464, 64, n > 0 and L('Взять ', 'Take ') .. V.dollars(n) or L('Наберите сумму', 'Enter the sum'), function()
    if n < 1 then V.err = L('Наберите сумму.', 'Enter the sum.'); return end
    V.confirm(L('Взять ', 'Take ') .. V.dollars(n) .. '?', L('Деньги ваши, пока не пришла ревизия. Потом суд, до ', 'The money is yours until the audit. Then a trial, up to ') .. V.Code.threat(cid, Mayor.took + n) .. L(', а украденное заберут.', ', and what was stolen is taken back.'), try(function() local ok, m = P.steal(cid, n); if ok then P.sum = 0 end; return ok, m end), L('Взять', 'Take'))
  end)
end
function draws.gift(cid, t)
  local p = V.person
  local r = P.rank(cid)
  V.header(L('Пожертвовать городу', 'A gift to the town'), L('у вас ', 'you have ') .. V.dollars(p.cash) .. (P.given(cid) > 0 and L(' · уже дали ', ' · given so far ') .. P.short(P.given(cid)) or ''))
  if r then V.text(16, 112, L('Город помнит: ', 'The town remembers: ') .. T(r[2]), 448, 19) else V.text(16, 112, L('Хоть сто, хоть десять тысяч: сумму называете вы.', 'A hundred or ten thousand: you name the sum.'), 448, 19) end
  local names = {}
  for k, g in ipairs(GIFT) do names[k] = T(g[2]) end
  V.tabs(names)
  local g = GIFT[V.filter]
  local y = V.wrap(T(g[3]), 210, 444, 24, 2) + 8
  y = pad(y, max(0, p.cash))
  local w = P.weeks(cid, g[1], P.sum)
  if line(g[1]) and P.sum > 0 then V.text(16, y + 2, w >= 1 and L('Хватит на недель: ', 'Enough for weeks: ') .. w or L('На такой город это мелочь, но спасибо скажут.', 'A trifle for such a town, but they will say thanks.'), 448, 18) end
  V.btn(8, y + 30, 464, 62, P.sum > 0 and L('Пожертвовать ', 'Give ') .. V.dollars(P.sum) or L('Наберите сумму', 'Enter the sum'), try(function() return P.give(cid, g[1], P.sum) end))
end
function draws.great(cid, t)
  local w, p = P.arg, V.person
  if not w or w.e then leave(); return end
  V.header(V.Great.name(w), L('у вас ', 'you have ') .. V.dollars(p.cash))
  local y = V.wrap(L('Вся стройка стоит ', 'The whole work costs ') .. V.dollars(V.Great.total(w.c, w.k)) .. L('. Ваши деньги ускорят её, а имя запишут в книгу дарителей.', '. Your money speeds it up and your name goes into the book of donors.'), 80, 444, 25, 3) + 8
  y = pad(y, max(0, p.cash))
  V.btn(8, y + 20, 464, 64, P.sum > 0 and L('Дать ', 'Give ') .. V.dollars(P.sum) or L('Наберите сумму', 'Enter the sum'), function()
    if P.sum < 1 then V.err = L('Наберите сумму.', 'Enter the sum.') elseif V.Great.give(w, P.sum) then leave() end
  end)
end
function draws.flee(cid, t)
  local p = V.person
  V.header(L('Бежать за границу', 'Flee abroad'), L('при вас ', 'you carry ') .. V.dollars(p.cash) .. L(' · из казны ', ' · from the treasury ') .. P.short(Mayor.took))
  local y = 78
  local list = P.havens(cid)
  if #list == 0 then V.wrap(L('Других стран в этом мире не осталось. Бежать некуда.', 'No other countries are left in this world. There is nowhere to flee.'), y, 444, 26); return end
  P.to = clamp(P.to or 1, 1, #list)
  V.bold(16, y, L('Куда', 'Where to'), 448, 20); y = y + 30
  for k, c in ipairs(list) do
    V.card(8, y, 464, 54, function() P.to = k end)
    if P.to == k then V.ink(8, y, 8, 54) end
    V.bold(26, y + 5, W.title(W.Cities()[c]), 430, 19); V.text(26, y + 29, W.title(W.Countries()[W.Cities()[c].country]), 430, 16)
    y = y + 60
  end
  V.bold(16, y + 4, L('Как', 'How'), 448, 20); y = y + 34
  for k, q in ipairs(WAY) do
    V.card(8, y, 464, 92, function() P.way = k end)
    if P.way == k then V.ink(8, y, 8, 92) end
    local fare = P.fare(k, cid)
    V.bold(26, y + 6, T(q[1]), 430, 19)
    V.wrapAt(T(q[3]), 26, y + 29, 430, 19, 2)
    V.text(26, y + 69, L('удача ', 'chance ') .. P.chance(k) .. '% · ' .. (fare > 0 and V.dollars(fare) or L('бесплатно', 'free')), 430, 16)
    y = y + 98
  end
  V.btn(8, y + 2, 464, 56, L('Бежать', 'Flee'), function()
    local to = list[P.to]
    V.confirm(L('Бежать?', 'Flee?'), W.title(W.Cities()[to]) .. '. ' .. L('Удача ', 'Chance ') .. P.chance(P.way) .. L('%. Домой вернуться будет нельзя: там суд. Если поймают, деньги заберут.', '%. You will not be able to come home: a court waits there. If you are caught, the money is taken.'), try(function() return P.flee(cid, P.way, to) end), L('Бежать', 'Flee'))
  end)
end
local function draw()
  local cid = P.mode == 'great' and P.arg and P.arg.c or (P.mode == 'flow' or P.mode == 'line') and (Pol.mayorCid > 0 and Pol.mayorCid or Town.cid) or W.S(V.hero)
  if P.mode == 'flow' and P.back and P.back[1] == 'town_sum' then cid = Town.cid or cid end
  local t = cid and W.Cities()[cid]
  if not t or t.ghost or not draws[P.mode or ''] or (P.mode == 'steal' or P.mode == 'flee') and Pol.mayorCid ~= cid then V.screen = V.hero and W.S(V.hero) and 'place' or 'map'; return end
  draws[P.mode](cid, t)
  if V.screen ~= 'purse' then return end
  V.bottom(function() if P.mode == 'line' and P.up then P.mode, P.up = P.up, nil else leave() end end)
end

local function week(p)
  if S.back and not S.hunt and not Law.legalCase and not V.jailed() then S.back = nil end
  local h = S.hunt
  if h and not V.noEvents and not V.jailed() and now() >= h[3] and W.S(V.hero) and W.Cities()[W.S(V.hero)].country ~= h[1] then
    if Scene.push('p_hunt', { c = W.S(V.hero), m = V.dollars(h[2]), s = h[2] }) then h[3] = now() + 45 end
  end
end
App.reg('purse', {
  reset = function() S = blank(); P.mode, P.sum, P.up, P.back = nil, 0, nil, nil end,
  week_end = week,
  extra = function() return S end,
  setExtra = function(x) S = blank(); for k, v in pairs(x) do S[k] = v end; local g = {}; for k, v in pairs(S.g or {}) do g[tonumber(k) or k] = v end; S.g = g end,
  screens = { purse = draw },
})
