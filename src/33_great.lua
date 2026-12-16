-- 33_great.lua: the world changes: disasters that leave real ruins, and great works that leave real things on the map
local V = App.V
local fl, min, max, round, clamp = App.math.fl, App.math.min, App.math.max, App.math.round, App.math.clamp
local L, roll = V.L, V.roll
local W, Civic, Hero, Scene, Story, Events, Items, Week, Past = V.World, V.Civic, V.Hero, V.Scene, V.Story, V.Events, V.Items, V.Week, V.Past
local dice = Scene.dice
local function T(v) return L(v[1], v[2]) end
local function now() return V.elapsed or 0 end
local function title(cid) return W.title(W.Cities()[cid]) end
local function tune(p, mood, stress) p.mood = clamp((p.mood or 60) + mood, 0, 100); p.stress = clamp((p.stress or 0) + stress, 0, 100) end
local function known(cid, n) if V.Politics then V.Politics.addFame(cid, n) end end

-- ================================================================ DISASTERS
-- hits[town] = { k kind, d day, y year, n people before }; plan = the one that is coming
local Q
local function blankQ() return { hits = {}, plan = nil, met = {} } end
Q = blankQ()
local D = {}
V.Doom = D
function D.hits() return Q.hits end
local function ringHas(hex, ok, r)
  local seen, q = { [hex] = 0 }, { hex }; local k = 1
  while q[k] do local i = q[k]; k = k + 1
    if ok(i) then return i end
    if seen[i] < (r or 1) then for d = 1, 6 do local j = W.near(i, d); if j and not seen[j] then seen[j] = seen[i] + 1; q[#q + 1] = j end end end
  end
end
-- kind: name, what happened, weeks in the papers, weeks in ruins, share of people left, chance for the hero to be hurt, where it may come
local KIND = {
  tsunami = { {'Цунами','Tsunami'}, {'Сначала море ушло, и дети побежали собирать рыбу. Потом оно вернулось выше крыш. Нижнего города {c} больше нет.','First the sea went out and the children ran to gather fish. Then it came back higher than the roofs. The lower town of {c} is gone.'}, 150, 0.55, 45, function(h) return ringHas(h, function(i) return W.W(i) == 0 end) end },
  quake = { {'Землетрясение','Earthquake'}, {'Сорок секунд. Сначала зазвенела посуда, потом замолчала. В городе {c} осталась стоять каждая третья стена.','Forty seconds. First the dishes rang, then they fell silent. In {c} one wall of three still stands.'}, 130, 0.62, 40, function(h) return ringHas(h, function(i) return W.T(i) == 3 end, 2) end },
  volcano = { {'Извержение','An eruption'}, {'Гора, на которую водили экскурсии, проснулась. Над городом {c} третий день ночь, и с неба идёт серый снег.','The mountain the tourists climbed has woken. Over {c} it has been night for three days and grey snow falls.'}, 170, 0.5, 35, function(h) return ringHas(h, function(i) return W.T(i) == 3 end) end },
  storm = { {'Ураган','Hurricane'}, {'Ветер снял крыши с города {c} и сложил их в соседнем поле, почти по порядку.','The wind took the roofs off {c} and put them down in the next field, almost in order.'}, 60, 0.85, 25, function() return true end },
  blaze = { {'Великий пожар','The great fire'}, {'Загорелось на складе свечей. К утру города {c} стало вдвое меньше, а трубы печей стоят как лес.','It began in a candle store. By morning half of {c} was gone, and the chimneys stand like a forest.'}, 100, 0.75, 30, function(_, t) return t.class >= 2 end },
  dam = { {'Прорыв плотины','A burst dam'}, {'Плотина выше города {c} не выдержала весны. Вода пришла ночью и забрала мосты, сады и первые этажи.','The dam above {c} did not survive the spring. The water came at night and took bridges, gardens and ground floors.'}, 110, 0.7, 35, function(h) return ringHas(h, function(i) return W.W(i) and W.W(i) ~= 0 or W.T(i) == 2 end) end },
  stone = { {'Метеорит','A meteorite'}, {'В полдень над городом {c} стало два солнца. Одно упало на рыночную площадь. Профессора едут со всего мира.','At noon there were two suns over {c}. One fell on the market square. Professors are coming from all over the world.'}, 80, 0.8, 20, function(h) return roll(h, 771, 4) == 1 end },
}
local NAMES = { 'tsunami', 'quake', 'volcano', 'storm', 'blaze', 'dam', 'stone' }
D.KIND = KIND
local function spend(p, n) if p.energy < n + 4 then V.err = L('Нет сил.', 'No strength left.'); return false end; p.energy = p.energy - n; return true end
local OPT = {
  { {'Вытаскивать людей из завалов (30 сил)','Pull people out of the rubble (30 energy)'}, function(p, ev)
    if not spend(p, 30) then return false end
    local n = 1 + dice(4); known(ev.cid, 14); tune(p, 12, 8); Hero.gainCraft(p, 12, 3)
    if Past then Past.add(L('Беда в городе ', 'Disaster in ') .. title(ev.cid) .. L('. Из-под завалов вы вытащили людей: ', '. People you pulled from the rubble: ') .. n .. '.') end
    V.err = L('Вы вытащили людей: ', 'People you pulled out: ') .. n .. L('. Один спросил, накрыт ли стол.', '. One asked if the table was laid.')
  end },
  { {'Спасать своё добро','Save your own things'}, function(p) Q.keep = now(); tune(p, -6, 4); V.err = L('Вы вынесли чемодан, кота и чей-то самовар.', 'You carried out a suitcase, a cat and somebody\'s samovar.') end },
  { {'Уйти из города с беженцами','Leave with the refugees'}, function(p) p.satiety = max(10, (p.satiety or 50) - 15); tune(p, -8, 6); V.err = L('Дорога полна телег. Выберите на карте, куда идти.', 'The road is full of carts. Choose on the map where to go.') end },
}
for k, d in pairs(KIND) do Events.KINDS[k] = { weeks = 4, care = -1, econ = -4, t = d[1], x = d[2], e = {'Город в руинах на много месяцев: половина учреждений закрыта, нужны руки, а цены и люди злые.','The town lies in ruins for many months: half of the offices are closed, hands are needed, prices and people are angry.'}, o = OPT } end

function D.strike(kind, cid)
  local d, t, p = KIND[kind], W.Cities()[cid], V.person
  if not d or not t or t.ghost then return false end
  local here = W.S(V.hero) == cid and not (V.jailed and V.jailed())
  for i = #Story.mods, 1, -1 do local m = Story.mods[i]; if m.cid == cid and m.ruin then table.remove(Story.mods, i) end end
  Q.hits[cid] = { k = kind, d = now(), y = V.year, n = t.live or t.pop }
  Story.mods[#Story.mods + 1] = { cid = cid, clean = -5, care = -5, safe = -3, econ = -26, left = d[3], total = d[3], ruin = 1 }
  t.basePop = t.basePop or t.pop; t.live = max(40, fl((t.live or t.pop) * d[4])); t.pop = t.live; t.children, t.seniors = nil, nil
  local own = Items.ownedHome[cid]; local lost
  if own then own.cond = max(1, (own.cond or 5) - 3 - dice(4)); own.tenant = false; lost = L('Ваш дом повреждён.', 'Your house is damaged.') end
  for _, f in ipairs(V.Biz.firms) do if f.cid == cid then f.cond = max(1, f.cond - 4); f.stock = fl(f.stock / 3); f.idle = 2; lost = L('Ваше дело пострадало.', 'Your business has suffered.') end end
  for _, c in ipairs(V.Know.contacts) do if c.cid == cid then c.trust = clamp((c.trust or 20) + (here and 8 or 0), 0, 100) end end
  Events.spawn(kind, cid)
  V.layerKey = nil
  if lost then V.log(L('Потери','Losses'), title(cid) .. ': ' .. lost) end
  if here then
    if Items.lease and Items.lease.cid == cid and dice(2) == 1 then Items.lease = nil; Items.syncHousing() end
    local shield = V.Goods and V.Goods.has('safe') and 8 or 0
    if dice(100) <= d[5] - shield then p.health = max(4, p.health - 14 - dice(16)); V.Body.hurt(p, ({ 'ribs', 'arm', 'leg', 'head' })[dice(4)], T(d[1]) .. '.') end
    if p.alive and dice(100) <= 2 then V.Body.die('luck', T(d[1]) .. L('. Город строили двести лет.', '. The town had taken two hundred years to build.')); return true end
    if Past then Past.add(T(d[1]) .. ': ' .. title(cid) .. L('. Вы были там.', '. You were there.'), true) end
  end
  return true
end
function D.text(cid)
  local h = Q.hits[cid]
  if not h or Past.ruinLevel(cid) <= 0 then return nil end
  return T(KIND[h.k][1]) .. ', ' .. h.y, Scene.say(KIND[h.k][2], { c = cid }) .. L(' До беды здесь жили ', ' Before that ') .. V.num(h.n) .. L(' чел.', ' people lived here.')
end
local oldText = Past.ruinText
function Past.ruinText(cid) local a, b = D.text(cid); if a then return a, b end; return oldText(cid) end

Scene.add({
  dm_omen = { thing = true, t = {'Собаки уходят','The dogs are leaving'}, x = {'Город {c}, раннее утро. Собаки молча уходят по дороге, за ними кошки. Птиц нет со вчерашнего дня. Старики смотрят и собирают узлы.','{c}, early morning. The dogs walk away down the road in silence, the cats behind them. No birds since yesterday. The old people watch and pack.'}, o = {
    { {'Спрятать деньги и вещи повыше','Put money and things in a safe place'}, function(p) Q.keep = now(); tune(p, 0, 6); return L('Соседи смеялись. Один спросил, можно ли и его сервиз.', 'The neighbours laughed. One asked if his china could go there too.') end },
    { {'Уехать на неделю','Go away for a week'}, { stress = -2 }, {'Билеты есть на вокзале, тропа есть на карте. Решать быстро.','Tickets are at the station, the path is on the map. Be quick.'} },
    { {'Предупредить ратушу','Warn the town hall'}, function(p) if dice(10) <= p.stats[5] then Q.warn = true; known(W.S(V.hero) or 1, 8); return L('Вас выслушали и открыли подвалы. На всякий случай.', 'They listened and opened the cellars. Just in case.') end; return L('Секретарь записал: «Собаки. Принято к сведению».', 'The clerk wrote down: "Dogs. Noted."') end } } },
  dm_come = { t = {'Город, которого нет','The town that is not there'}, x = {'Вы читали об этом, но в газете не было запаха. {c}: улица начинается, а домов у неё нет. У колодца очередь. «Вы помогать или смотреть?»','You had read about it, but the paper had no smell. {c}: a street begins and has no houses. A queue stands at the well. "Are you here to help or to look?"'}, o = {
    { {'Разбирать завалы · 25 сил','Clear the rubble · 25 energy'}, function(p) if not spend(p, 25) then return false end; local c = W.S(V.hero); known(c, 10); tune(p, 10, 0); for _, m in ipairs(Story.mods) do if m.cid == c and m.ruin then m.left = max(1, m.left - 6) end end; return L('К вечеру открылась целая улица. Под ней нашли вывеску «Открыто».', 'By evening a whole street was clear. Under it lay a sign: "Open".') end },
    { {'Отдать деньги на хлеб · $20','Give money for bread · $20'}, { cash = -20, fame = 12, mood = 10, honor = 3 }, {'Хлеб раздали за час. Вам тоже дали кусок.','The bread was gone in an hour. You got a piece too.'} },
    { {'Искать, что осталось без хозяев','Look for things without owners'}, function(p) local n = 6 + dice(24); p.cash = p.cash + n; tune(p, -14, 10); if V.Street then local s = V.Street.get(); s.rep = min(100, s.rep + 2) end; if dice(4) == 1 then V.EduLaw.openCase(W.S(V.hero), L('Мародёрство', 'Looting'), 60, 30, 3); return L('Нашли ', 'Found ') .. V.dollars(n) .. L('. Потом вас нашёл патруль.', '. Then a patrol found you.') end; return L('Нашли ', 'Found ') .. V.dollars(n) .. L(' в детской копилке.', ' in a child\'s money box.') end },
    { {'Просто пройти по улицам','Only walk the streets'}, { mood = -8 }, {'На стене мелом: «Мы у тёти. Ключ там же».','Chalk on a wall: "We are at aunt\'s. The key is where it was."'} } } },
})
local oldEnter = Items.onHexEnter
function Items.onHexEnter(h)
  oldEnter(h)
  local c = W.S(h); local q = c and Q.hits[c]
  if q and Past.ruinLevel(c) > 25 and Q.met[c] ~= q.d and q.d < now() then Q.met[c] = q.d; if Scene.push('dm_come', { c = c }) then Q.door = true end end
end
-- The place screen opens the scene at once, so the ruins meet the traveller at the gate
function D.door() if Q.door then Q.door = nil; return Scene.q[1] ~= nil end end

local function doom(p)
  local e = Q.plan
  if e then
    if now() < e.d then return end
    Q.plan = nil
    if e.c == W.S(V.hero) and Q.warn then Q.warn = nil; known(e.c, 15) end
    local cash = p.cash
    D.strike(e.k, e.c)
    if p.alive and e.c == W.S(V.hero) and not (Q.keep and now() - Q.keep < 15) then local n = min(fl(cash * 0.2), 150); if n > 0 then p.cash = p.cash - n; V.log(L('Потери','Losses'), L('Под завалом осталось ', 'Left under the rubble: ') .. V.dollars(n)) end end
    return
  end
  if now() < 60 or dice(64) > 1 or Events.pending then return end
  local all = W.Cities()
  local cid = dice(7) == 1 and W.S(V.hero) or dice(#all)
  local t = all[cid]
  if t.ghost or Past.ruinLevel(cid) > 0 then return end
  local ok = {}
  for _, k in ipairs(NAMES) do if KIND[k][6](t.cells[1], t) then ok[#ok + 1] = k end end
  if #ok == 0 then return end
  Q.plan = { k = ok[dice(#ok)], c = cid, d = now() + 7 + dice(7) }
  if cid == W.S(V.hero) and dice(3) > 1 then Scene.push('dm_omen', { c = cid }) end
end

-- ================================================================ GREAT WORKS
local G = { list = {}, next = 90 }
local M = {}
V.Great = M
-- name, points of work, what it gives, the first year, price in points per dollar is the same for all
local WORK = {
  rail = { {'Железная дорога','A railway'}, 90, {'поезда до самого города','trains to the very town'}, 1840 },
  road = { {'Большая дорога','A highway'}, 70, {'шоссе: ехать быстрее и дешевле','a highway: faster and cheaper travel'}, 1900 },
  dam = { {'Плотина с электростанцией','A dam with a power station'}, 110, {'работа и свет для всего края','work and light for the land'}, 1890 },
  light = { {'Маяк','A lighthouse'}, 40, {'безопасный берег и торговля','a safe shore and trade'}, 0 },
  mast = { {'Радиобашня','A radio tower'}, 60, {'слава разносится дальше','fame travels further'}, 1922 },
  air = { {'Аэропорт','An airport'}, 100, {'самолёты в большой мир','planes to the wide world'}, 1925 },
  stat = { {'Монумент','A monument'}, 35, {'гордость и приезжие с фотоаппаратами','pride and visitors with cameras'}, 0 },
  park = { {'Заповедник','A nature reserve'}, 45, {'чистый воздух и тишина','clean air and silence'}, 1880 },
  star = { {'Обсерватория','An observatory'}, 55, {'учёные, школы и ясные ночи','scholars, schools and clear nights'}, 0 },
}
local ORDER = { 'rail', 'road', 'dam', 'light', 'mast', 'air', 'stat', 'park', 'star' }
M.WORK = WORK
local GIVE = { dam = { econ = 14, clean = -1 }, light = { econ = 6, safe = 1 }, mast = { econ = 4 }, air = { econ = 6 }, stat = { econ = 5 }, park = { clean = 3, econ = 2 }, star = { econ = 4, care = 1 }, rail = { econ = 8 }, road = { econ = 6 } }
function M.mast() for _, w in ipairs(G.list) do if w.k == 'mast' and w.e then return true end end end
local function at(cid, k) for _, w in ipairs(G.list) do if w.c == cid and (not k or w.k == k) then return w end end end
M.of = at
-- the place for it: a free hex beside the town, of the right kind
local function site(cid, k)
  local h = W.cityHex(cid)
  if k == 'rail' or k == 'road' then return h end
  local taken = {}; for _, w in ipairs(G.list) do taken[w.h] = true end
  local function free(i) if W.S(i) or W.W(i) ~= nil or taken[i] then return false end; for d = 1, 6 do local j = W.near(i, d); if j and W.road(i, j) then return false end end; return true end
  local want = { light = function(i) return ringHas(i, function(j) return W.W(j) == 0 end) end, star = function(i) return W.T(i) >= 2 end, dam = function(i) return W.T(i) >= 2 or ringHas(i, function(j) return W.W(j) end) end, park = function(i) return W.B(i) == 1 or W.T(i) == 3 end, air = function(i) return W.T(i) == 1 end }
  return ringHas(h, function(i) return free(i) and (not want[k] or want[k](i)) end, 2)
end
local function path(cid, k) return W.roadPath(W.cityHex(cid), k == 'rail' and function(i) local c = W.S(i); return c and c ~= cid and W.Cities()[c].station end or function(i) local c = W.S(i); return c and c ~= cid and W.Cities()[c].class >= min(3, W.Cities()[cid].class + 1) end) end
function M.fits(cid, k)
  local t, w = W.Cities()[cid], WORK[k]
  if t.ghost or V.year < w[4] or at(cid, k) then return false end
  if k == 'rail' then return not t.station and path(cid, k) ~= nil end
  if k == 'air' then return not t.air and t.class >= 2 and site(cid, k) ~= nil end
  if k == 'road' then return path(cid, k) ~= nil end
  return site(cid, k) ~= nil
end
local function need(w) return WORK[w.k][2] end
function M.start(cid, k, mine)
  local w = { k = k, c = cid, h = site(cid, k), p = 0, y = V.year, me = 0, st = 0, my = mine or nil }
  G.list[#G.list + 1] = w; V.layerKey = nil
  V.log(L('Великая стройка','Great works'), T(WORK[k][1]) .. ': ' .. title(cid) .. L('. Работы начались.', '. The work has begun.'))
  Events.news = T(WORK[k][1]) .. ': ' .. title(cid)
  return w
end
local function apply(w)
  local t = W.Cities()[w.c]
  if w.k == 'rail' then local q = path(w.c, 'rail'); if w.r then q = w.r elseif q then w.r = q end; if q then W.layRail(q) end
  elseif w.k == 'air' then t.air, t.futureAir = true, nil
  elseif w.k == 'road' and not w.r then w.r = path(w.c, 'road'); if w.r then W.paveRoad(w.r, 4) end end
end
function M.name(w) return T(WORK[w.k][1]) .. (w.nm and ' «' .. w.nm .. '»' or '') end
local function finish(w)
  w.e = V.year; apply(w)
  if w.me >= 25 then w.nm = V.person.name; known(w.c, 25); tune(V.person, 20, -15); if Past then Past.add(L('Достроено: ', 'Completed: ') .. T(WORK[w.k][1]) .. ', ' .. title(w.c) .. L('. На плите ваше имя.', '. Your name is on the plaque.')) end end
  V.log(L('Великая стройка','Great works'), M.name(w) .. ', ' .. title(w.c) .. L(': открыто. Теперь здесь ', ': open. Now there is ') .. T(WORK[w.k][3]) .. '.')
  Events.news = M.name(w) .. ': ' .. title(w.c); V.layerKey = nil; Civic.refresh()
  if W.S(V.hero) == w.c then Scene.push('gw_open', { n = T(WORK[w.k][1]), c = w.c }) end
end
local function push(w, n) w.p = w.p + n; if w.p >= need(w) and not w.e then finish(w) end end
function M.give(w, n)
  local p = V.person
  if p.cash < n then V.err = L('Не хватает денег.', 'Not enough money.'); return false end
  return App.tx(function() p.cash = p.cash - n; w.me = w.me + fl(n / 40); V.Purse.note(w.c, n); V.err = L('Деньги ушли в бетон. Вас записали в книгу дарителей.', 'The money went into concrete. You are in the book of donors.'); push(w, n / M.point(w.c)); return true end)
end
-- one point of work in dollars: a railway costs a town several yearly budgets, the country pays most of it
function M.point(cid) return V.Politics.big(cid, 100) end
function M.total(cid, k) return WORK[k][2] * M.point(cid) end
function M.work(w)
  local p = V.person
  if W.S(V.hero) ~= w.c then V.err = L('Стройка в городе ', 'The site is in ') .. title(w.c) .. '.'; return false end
  if w.day == now() then V.err = L('Смена уже отработана.', 'You have worked your shift.'); return false end
  if p.energy < 30 then V.err = L('Нужно 30 бодрости.', 'You need 30 energy.'); return false end
  if not Week.spend(300) then return false end
  return App.tx(function()
    w.day = now(); p.energy = p.energy - 26; local pay = 6 + W.Cities()[w.c].class; p.cash = p.cash + pay; w.me = w.me + 1; Hero.gainCraft(p, 4, 1)
    V.err = L('Смена на стройке: +', 'A shift on the site: +') .. V.dollars(pay) .. '. ' .. T(({ {'Вы положили сто двенадцать кирпичей и один вынули: под ним спал ёж.','You laid a hundred and twelve bricks and took one out: a hedgehog slept under it.'}, {'Прораб нарисовал солнце вместо подписи.','The foreman drew a sun instead of a signature.'}, {'С лесов видно соседний город. Он машет бельём.','From the scaffold you can see the next town. It waves its washing.'} })[dice(3)])
    push(w, 1.5); if dice(5) == 1 then Scene.push('gw_' .. ({ 'find', 'risk', 'song' })[dice(3)], { c = w.c, n = T(WORK[w.k][1]) }) end
    return true
  end)
end
M.COST = 600
function M.propose(cid, k)
  local p = V.person
  local mayor = V.Politics and V.Politics.mayorCid == cid
  if #G.list > 0 then for _, w in ipairs(G.list) do if w.c == cid and not w.e then V.err = L('Город уже строит. Две великие стройки сразу он не потянет.', 'The town is already building. It cannot carry two great works at once.'); return false end end end
  if not mayor and V.Politics and V.Politics.getFame(cid) < 25 then V.err = L('Вас выслушают, когда будут знать: нужна известность 25.', 'They will listen when they know you: fame 25 is needed.'); return false end
  if p.cash < M.COST then V.err = L('Проект и первый взнос: ', 'The project and the first payment: ') .. V.dollars(M.COST) .. '.'; return false end
  return App.tx(function() p.cash = p.cash - M.COST; local w = M.start(cid, k, true); w.me = 15; push(w, 12); known(cid, 8); V.err = L('Чертёж приняли. Первый колышек забили вы.', 'The plan is accepted. You drove in the first peg.'); return true end)
end
local function cur() for _, w in ipairs(G.list) do if w.c == W.S(V.hero) and not w.e then return w end end end
local function work(n) return function() local w = cur(); if w then push(w, n) end end end
Scene.add({
  gw_open = { t = {'Открытие','The opening'}, x = {'Оркестр, ленточка, речь на сорок минут. {n}: готово. Ножницы не режут, ленту перегрызла коза.','A band, a ribbon, a speech of forty minutes. {n}: done. The scissors are blunt, so a goat bit through the ribbon.'}, o = {
    { {'Быть в первом ряду','Stand in the front row'}, { mood = 12, fame = 3 }, {'На общей фотографии вы рядом с козой. Козу узнают чаще.','In the photograph you stand next to the goat. The goat is recognised more often.'} }, { {'Прийти ночью, когда никого','Come at night when nobody is there'}, { mood = 10, stress = -14 }, {'Сторож сказал: «Я тоже люблю, когда тихо».','The watchman said: "I like it quiet too."'} } } },
  gw_find = { t = {'Под фундаментом','Under the foundation'}, x = {'Ковш поднял сундучок. Внутри глиняная птица, ей тысяча лет, и она свистит.','The bucket lifted a small chest. Inside is a clay bird, a thousand years old, and it whistles.'}, o = {
    { {'Отдать в музей','Give it to the museum'}, function(p) work(-3)(); known(W.S(V.hero) or 1, 8); tune(p, 10, 0); return L('Стройка встала на неделю. Птица свистит под стеклом, если попросить.', 'Work stopped for a week. The bird whistles under glass if asked.') end }, { {'Продать антиквару','Sell it to a dealer'}, { cash = 35, honor = -3 }, {'Антиквар свистнул и ушёл быстрее обычного.','The dealer whistled and left faster than usual.'} }, { {'Замуровать обратно, на счастье','Wall it in again, for luck'}, function() work(4)(); return L('С того дня ни одной аварии. По ветреным ночам стена поёт.', 'Not one accident since. On windy nights the wall sings.') end } } },
  gw_risk = { t = {'Срок горит','The deadline'}, x = {'Прораб шепчет: можно успеть к празднику, если не ждать, пока бетон схватится.','The foreman whispers: it can be ready for the holiday if nobody waits for the concrete to set.'}, o = {
    { {'Ждать, сколько надо','Wait as long as it takes'}, function() work(1)(); return L('Бетон схватился. Прораб тоже, но потом остыл.', 'The concrete set. So did the foreman\'s face, but it softened later.') end }, { {'Успеть к празднику','Be ready for the holiday'}, function(p) if dice(2) == 1 then work(10)(); return L('Обошлось. Вы ещё долго обходили тот угол.', 'It held. You walked round that corner for a long time.') end; work(-12)(); p.health = max(5, p.health - 10); return L('Угол осел ночью. Хорошо, что ночью.', 'The corner sank at night. Luckily at night.') end } } },
  gw_song = { t = {'Обед на лесах','Lunch on the scaffold'}, x = {'Сорок человек сидят на балке и едят лук. Кто-то запел, и кран остановился послушать.','Forty people sit on a beam eating onions. Somebody began to sing and the crane stopped to listen.'}, o = {
    { {'Подпеть','Join in'}, function(p) tune(p, 12, -12); work(2)(); return L('После обеда работа шла в такт.', 'After lunch the work went to the beat.') end }, { {'Рассказать про город внизу','Tell them about the town below'}, { fame = 4, mood = 6 }, {'Слушали и показывали пальцем: «А вон мой дом».','They listened and pointed: "There is my house."'} } } },
})

-- ---------------------------------------------------------------- on the map: pictures in the manner of an engraving
local SIGN = {
  dam = { { -24,-12, -14,10, 14,10, 24,-12 }, { -20,-12, 20,-12 }, { -12,-12, -9,9 }, { -4,-12, -3,9 }, { 4,-12, 3,9 }, { 12,-12, 9,9 }, { -18,15, -9,13, 0,16, 9,13, 18,15 }, { -12,20, -4,18, 4,20, 12,18 }, { -6,-12, -6,-22, 6,-22, 6,-12 } },
  light = { { -6,14, -4,-12, 4,-12, 6,14, -6,14 }, { -6,-12, 6,-12 }, { -4,-12, -4,-19, 0,-24, 4,-19, 4,-12 }, { -5,4, 5,4 }, { -5,-3, 5,-3 }, { 8,-16, 24,-22 }, { 8,-14, 26,-13 }, { -8,-16, -24,-22 }, { -8,-14, -26,-13 }, { -16,16, -8,13, 8,13, 16,16 } },
  mast = { { -12,16, 0,-28, 12,16 }, { -9,6, 9,6 }, { -6,-5, 6,-5 }, { -12,16, 9,6, -6,-5, 3,-15 }, { 12,16, -9,6, 6,-5, -3,-15 }, { 7,-30, 11,-25, 7,-20 }, { -7,-30, -11,-25, -7,-20 }, { 12,-34, 18,-25, 12,-16 }, { -12,-34, -18,-25, -12,-16 } },
  air = { { -26,12, 26,12 }, { -26,17, 26,17 }, { -18,14, -10,14 }, { -4,14, 4,14 }, { 10,14, 18,14 }, { -20,-4, 12,-10, 20,-14, 16,-6, -16,0, -20,-4 }, { 2,-8, -8,-18, -4,-19, 8,-9 }, { 0,-4, -6,6, -2,6, 7,-5 } },
  stat = { { -12,16, 12,16, 12,11, -12,11, -12,16 }, { -7,11, -7,-2, 7,-2, 7,11 }, { -3,-2, -4,-14, -1,-18, 3,-15, 3,-2 }, { 3,-14, 12,-24 }, { -4,-12, -9,-5 }, { -2,-18, -2,-23, 2,-23, 2,-18 } },
  park = { { -20,14, 20,14 }, { -14,14, -14,2 }, { -20,4, -14,-14, -8,4, -20,4 }, { 14,14, 14,4 }, { 8,6, 14,-10, 20,6, 8,6 }, { -4,14, -4,4, -8,0, -9,-5 }, { -4,4, 4,3, 5,14 }, { 4,3, 7,-2, 11,-3 }, { 7,-2, 5,-8 } },
  star = { { -14,14, -14,0, 14,0, 14,14, -14,14 }, { -13,0, -11,-9, -5,-15, 5,-15, 11,-9, 13,0 }, { 2,-14, 12,-26, 16,-22, 7,-12 }, { -3,14, -3,6, 3,6, 3,14 }, { -20,-20, -20,-14 }, { -23,-17, -17,-17 }, { 22,-34, 22,-28 }, { 19,-31, 25,-31 } },
}
-- the solid parts: black shapes make it one hand with the towns
local SOLID = {
  dam = { { -24,-14,48,4 }, { -6,-22,12,8 }, { -18,-10,3,12 }, { 15,-10,3,12 } }, light = { { -5,-19,10,3 }, { -5,-3,10,7 }, { -3,-26,6,3 } },
  mast = { { -3,12,6,5 }, { -1,-31,3,6 } }, air = { { -6,14,12,2 }, { -14,-4,20,3 } }, stat = { { -12,12,24,4 }, { -3,-14,6,12 }, { -7,-1,3,12 } },
  park = { { -15,4,3,10 }, { 13,6,3,8 }, { -4,3,9,3 } }, star = { { -14,3,5,11 }, { 9,3,5,11 }, { -13,-1,26,3 } }, crane = { { -13,-24,3,40 }, { -18,-27,9,5 }, { 8,-10,9,7 }, { 8,5,10,5 } },
}
local CRANE = { { -12,16, -12,-24, 18,-24 }, { -12,-16, -4,-24 }, { -18,-24, -12,-24 }, { 12,-24, 12,-10 }, { 8,-10, 16,-10, 16,-4, 8,-4, 8,-10 }, { -2,16, -2,4, 18,4, 18,16 }, { -2,10, 18,10 }, { 8,4, 8,16 }, { -20,16, 22,16 } }
local WRECK = { { -22,-16, -18,-24, -20,-32, -14,-40 }, { -14,-18, -11,-26, -13,-34 }, { 18,-14, 21,-22, 18,-30, 22,-38 } }
function M.sign(k, x, y, stroke)
  for _, q in ipairs(SIGN[k] or CRANE) do stroke(x, y, q) end
  for _, q in ipairs(SOLID[k] or SOLID.crane) do V.ink(x + q[1], y + q[2], q[3], q[4]) end
end
function M.busy(i) for _, w in ipairs(G.list) do if w.h == i then return true end end end
local function pen(x, y, q) for k = 1, #q - 3, 2 do V.line(x + q[k], y + q[k + 1], x + q[k + 2], y + q[k + 3]) end end
-- every sign clears the paper under it, so the woods do not show through
function M.mark(i, x, y, stroke)
  for _, w in ipairs(G.list) do if w.h == i then
    local s = not w.e and CRANE or SIGN[w.k]
    if s then
      local dx, dy = 0, 0
      if w.k == 'rail' or w.k == 'road' then dx, dy = -30, 12 else V.cut(x - 24, y - 20, 48, 38) end
      M.sign(not w.e and 'crane' or w.k, x + dx, y + dy, stroke)
    end
  end end
  local c = W.S(i)
  if c and Past.ruinLevel(c) > 10 then
    for _, q in ipairs(WRECK) do stroke(x, y, q) end
    -- a torn piece of the town and two beams
    V.cut(x + 4, y - 14, 13, 15); stroke(x, y, { 3,-14, 6,-9, 4,-5, 9,-2, 8,2, 17,1, 15,-6, 18,-10 }); stroke(x, y, { 6,2, 15,-9 }); stroke(x, y, { 8,-8, 14,2 })
  end
end
function M.note(i)
  for _, w in ipairs(G.list) do if w.h == i and not W.S(i) then return M.name(w) .. ', ' .. title(w.c) .. '. ' .. (w.e and L('Открыто в ', 'Opened in ') .. w.e .. L('. Даёт: ', '. Gives: ') .. T(WORK[w.k][3]) or L('Стройка, готово на ', 'Under construction, ready: ') .. min(99, fl(w.p / need(w) * 100)) .. '%') .. '.' end end
end

local function week(p)
  if not V.noEvents and p.alive then doom(p) end
  for _, w in ipairs(G.list) do if not w.e then push(w, (0.5 + W.Cities()[w.c].class * 0.22) * (Past.ruinLevel(w.c) > 30 and 0.3 or 1)) end end
  if V.noEvents or now() < G.next then return end
  G.next = now() + 420 + dice(420)
  local open = 0; for _, w in ipairs(G.list) do if not w.e then open = open + 1 end end
  if open >= 3 or #G.list >= 24 then return end
  for _ = 1, 12 do
    local cid = dice(5) <= 2 and W.S(V.hero) or dice(#W.Cities()); local k = ORDER[dice(#ORDER)]
    if M.fits(cid, k) and not (at(cid) and not at(cid).e) then M.start(cid, k); return end
  end
end
local function cityMod(t)
  for _, w in ipairs(G.list) do if w.c == t.id then
    local g = w.e and GIVE[w.k] or { econ = 7 }
    t.econMod = (t.econMod or 0) + g.econ
    for _, x in ipairs({ 'clean', 'care', 'safe' }) do if g[x] and t.d[x] then t.d[x] = clamp(t.d[x] + g[x], 1, 10) end end
  end end
end

local function draw()
  local cid, p = W.S(V.hero), V.person
  if cid and W.Cities()[cid].ghost then cid = nil end
  V.header(L('Великие стройки', 'Great works'), L('то, что остаётся на карте', 'what stays on the map'))
  for k, w in ipairs({ 'dam', 'light', 'crane', 'mast', 'star', 'stat', 'park' }) do M.sign(w, 42 + (k - 1) * 66, 122, pen) end
  V.ink(8, 140, 464, 2)
  V.tabs({ L('Идут и стоят','Built and building'), L('Предложить','Propose') })
  if M.sel and G.list[M.sel] then
    local w = G.list[M.sel]
    V.bold(16, 212, M.name(w), 448, 22); V.text(16, 242, title(w.c) .. (w.e and L(' · открыто в ', ' · opened in ') .. w.e or L(' · начато в ', ' · begun in ') .. w.y), 448, 18)
    V.bar(272, L('Готово','Ready'), w.e and 100 or min(99, fl(w.p / need(w) * 100)), 100)
    local y = V.wrap(L('Даёт: ', 'Gives: ') .. T(WORK[w.k][3]) .. L('. Вся стройка: ', '. The whole work: ') .. V.Purse.short(M.total(w.c, w.k)) .. L('. Ваш вклад ', '. Your part: ') .. w.me .. (w.me >= 25 and L('. Имя будет на плите.', '. Your name will be on the plaque.') or L(' из 25, чтобы имя попало на плиту.', ' of 25 to have your name on the plaque.')), 306, 444, 26) + 10
    if not w.e then
      V.btn(8, y, 464, 60, L('Отработать смену · 5 ч', 'Work a shift · 5 h'), function() M.work(w) end)
      V.btn(8, y + 68, 464, 60, L('Дать денег на стройку', 'Give money to the works'), function() V.Purse.go('great', w) end)
    end
    V.btn(8, y + 136, 464, 60, L('Показать на карте', 'Show on the map'), function() V.sel, V.center, V.layerKey = w.h, w.h, nil; V.screen = 'map' end)
    V.bottom(function() M.sel = nil end); return
  end
  if V.filter == 1 then
    if #G.list == 0 then V.wrap(L('Пока никто ничего великого не строит. Раз в год-два за такое берётся страна, а можно предложить самому.', 'Nobody is building anything great yet. Once in a year or two the country starts, or you may propose it yourself.'), 220, 444, 26) end
    local a, b = V.pager(620, #G.list, 6)
    for k = a, b do local w = G.list[#G.list + 1 - k]; local y = 208 + (k - a) * 67
      V.card(8, y, 464, 61, function() M.sel = #G.list + 1 - k end)
      V.bold(20, y + 7, M.name(w), 440, 19); V.text(20, y + 34, title(w.c) .. ' · ' .. (w.e and L('с ', 'since ') .. w.e or L('готово на ', 'ready: ') .. min(99, fl(w.p / need(w) * 100)) .. '%'), 440, 17) end
  elseif not cid then V.wrap(L('Предлагать надо городу, а его здесь нет.', 'You must propose it to a town and there is none here.'), 220, 444, 26)
  else
    local y = V.wrap(title(cid) .. L('. Чертежи и хлопоты оплачиваете вы: $600. Саму стройку оплачивают город и страна год-три. Быстрее, если помогать.', '. You pay for the drawings and the papers: $600. The town and the country pay for the work itself, one to three years. Faster if you help.'), 210, 444, 24) + 6
    M.c = M.c and M.c.d == now() and M.c.i == cid and M.c.n == #G.list and M.c or (function() local l = {}; for _, k in ipairs(ORDER) do if M.fits(cid, k) then l[#l + 1] = k end end; return { d = now(), i = cid, n = #G.list, l = l } end)()
    for _, k in ipairs(M.c.l) do if y < 650 then V.btn(8, y, 464, 44, T(WORK[k][1]), function()
      V.confirm(T(WORK[k][1]) .. '?', L('Городу это даст: ', 'The town gets: ') .. T(WORK[k][3]) .. L('. Вся стройка стоит ', '. The whole work costs ') .. V.Purse.short(M.total(cid, k)) .. L('. С вас за чертежи ', '. You pay for the drawings ') .. V.dollars(M.COST) .. '.', function() if M.propose(cid, k) then M.sel = #G.list end end, L('Предложить', 'Propose')) end); y = y + 49 end end
  end
  V.bottom(V.back)
end

App.reg('great', {
  reset = function() Q = blankQ(); G = { list = {}, next = 90 }; M.sel, M.c = nil, nil end,
  week_end = week, city_mod = cityMod,
  extra = function() return { q = Q, g = G } end,
  setExtra = function(x)
    Q = blankQ(); for k, v in pairs(x.q or {}) do Q[k] = v end
    G = x.g or { list = {}, next = now() + 90 }; G.list = G.list or {}; M.sel, M.c = nil, nil
    if #W.Cities() > 0 then for _, w in ipairs(G.list) do if w.e then apply(w) end end end
  end,
  deal_cards = function(cards) cards[#cards + 1] = { L('Великие стройки страны', 'Great works of the land'), function() M.sel = nil; V.open('great', 1) end } end,
  screens = { great = draw },
})
