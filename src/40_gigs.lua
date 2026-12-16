-- 40_gigs.lua: everything beside the ordinary job is a small game: a pocket, a lock, a shop with a watchful owner, a cart to load.
-- The board of odd jobs is new every day, some of it honest
local V = App.V
local fl, min, max, round, clamp, abs = App.math.fl, App.math.min, App.math.max, App.math.round, App.math.clamp, App.math.abs
local L, roll = V.L, V.roll
local W, Civic, Hero, Scene, Week, O, H = V.World, V.Civic, V.Hero, V.Scene, V.Week, V.Odds, V.Hands
local G, act, finish, dice = H.G, H.act, H.finish, Scene.dice
local function T(v) return L(v[1], v[2]) end
local function now() return V.elapsed or 0 end
local M = {}
V.Gigs = M
local S = { day = -1, n = 0 }
function M.get() return S end
local function eye(n) return O.has('eye') or O.s(6) >= n end

-- ---------------------------------------------------------------- 1. a pocket: the eyes of the victim go round in a circle
local LOOK = { {'читает газету','reads the paper'}, {'смотрит на трамвай','looks at the tram'}, {'поправляет шляпу','adjusts the hat'}, {'смотрит на вас','looks at you'} }
G.purse = { name = {'Чужой карман','Someone else\'s pocket'} }
function G.purse.new(c, lv)
  local n = 3 + (lv >= 2 and 1 or 0) + (lv >= 3 and dice(2) - 1 or 0)
  c.p = {}; for k = 1, n do c.p[k] = dice(3) end; c.p[dice(n)] = 4; if n >= 5 then local k = dice(n); c.p[k] = 4 end
  c.need, c.got, c.al, c.i, c.left, c.h, c.who = 3 + (lv >= 2 and 1 or 0), 0, 0, dice(n), 12 + (O.has('pick') and 2 or 0), {}, dice(9999)
  c.h[1] = c.p[c.i]
end
local function glance(c) c.i = c.i % #c.p + 1; c.left = c.left - 1; c.h[#c.h + 1] = c.p[c.i]; if #c.h > 8 then table.remove(c.h, 1) end
  if c.left <= 0 and c.got < c.need then c.quit = 1; finish(0, L('Пришёл трамвай и увёз кошелёк вместе с хозяином.', 'The tram came and took the purse away together with its owner.')) end end
function G.purse.draw(c, y)
  local here = c.p[c.i]
  V.card(8, y, 180, 196); V.Face.who(16, y + 10, 1.55, { name = 'm' .. c.who, cid = 1, fem = false, age = 25 + c.who % 45 }, c.al >= 50 and 2 or nil)
  -- the pocket with stitches and the purse climbing out of it
  local px, py, up = 250, y + 92, round(54 * c.got / c.need)
  for k = 0, 2 do V.box(px + 40 + k, py - up - 16 + k, 100 - k * 2, 80 - k * 2) end
  V.ink(px + 82, py - up - 4, 16, 10); V.cut(px + 86, py - up - 1, 8, 4)
  V.cut(px, py, 190, 100); for k = 0, 1 do V.box(px + k, py + k, 188 - k * 2, 100 - k * 2) end
  for k = 0, 15 do V.ink(px + 8 + k * 11, py + 8, 6, 2) end; for k = 0, 7 do V.ink(px + 8, py + 14 + k * 11, 2, 6); V.ink(px + 178, py + 14 + k * 11, 2, 6) end
  for k = 0, 8 do V.line(px + 24 + k * 16, py + 92, px + 34 + k * 16, py + 78) end
  y = y + 208
  V.bold(16, y, L('Сейчас ', 'Now he ') .. T(LOOK[here]), 448, 23)
  local t = {}; for k = 1, #c.h do t[k] = T(({ {'газета','paper'}, {'трамвай','tram'}, {'шляпа','hat'}, {'ВЫ','YOU'} })[c.h[k]]) end
  V.wrap(L('Было: ', 'So far: ') .. table.concat(t, ', ') .. '.', y + 32, 444, 22, 2)
  if eye(7) then V.text(16, y + 80, L('Глаз подсказывает: дальше ', 'Your eye tells you: next he ') .. T(LOOK[c.p[c.i % #c.p + 1]]) .. '.', 448, 17) end
  V.bar(y + 106, L('Подозрение', 'Suspicion'), c.al, 100)
  V.text(16, y + 134, L('До трамвая ходов: ', 'Moves until the tram: ') .. c.left .. L(' · вытянуто ', ' · pulled out ') .. c.got .. '/' .. c.need, 448, 18)
  y = y + 168
  V.btn(8, y, 228, 70, L('Тянуть', 'Pull'), act(function()
    if here == 4 then c.al = c.al + max(18, 62 - O.s(3) * 4 - (O.has('soft') and 10 or 0)) else c.al = c.al + 3 end
    c.got = c.got + 1
    if c.al >= 100 then finish(0, L('Его рука накрыла вашу. «Вам помочь?» Вокруг стало очень тихо.', 'A hand covered yours. "Can I help you?" It became very quiet around.')); return end
    if c.got >= c.need then finish(c.al < 15 and 3 or c.al < 55 and 2 or 1, L('Кошелёк сменил хозяина. Прохожий поблагодарил вас за то, что вы подвинулись.', 'The purse changed its owner. The passer-by thanked you for making room.')); return end
    glance(c)
  end))
  V.btn(244, y, 228, 70, L('Наблюдать', 'Watch'), act(function() c.al = max(0, c.al - 8); glance(c) end))
  V.btn(8, y + 76, 464, 56, L('Отойти с пустыми руками', 'Walk away empty-handed'), act(function() c.quit = 1; finish(0, L('Вы передумали. Это тоже ремесло.', 'You changed your mind. That is a craft too.')) end))
end

-- ---------------------------------------------------------------- 4. a cart: fill it to the brim and no further
G.load = { name = {'Погрузка','Loading'} }
-- ---------------------------------------------------------------- the board of odd jobs
-- id, name, what is said, game, minutes, energy, pay as a share of a day's wage, craft, { months }, dark = { charge, base, fine, days }, least class
local JOB = {
  { 'fair_till', {'На ярмарке за прилавком','Behind a stall at the fair'}, {'Торговка отошла на час и оставила вам кассу. Час длинный.','The stallholder left you the till for an hour. A long hour.'}, 'till', 150, 12, 0.8, 9, { 5, 10 } },
  { 'fair_load', {'Ставить шатры на ярмарке','Put up tents at the fair'}, {'Столбы, канаты и слон, который помогает не туда.','Poles, ropes and an elephant that helps the wrong way.'}, 'load', 180, 22, 1, 21, { 5, 10 } },
  { 'till', {'Подменить кассира','Stand in for the cashier'}, {'Кассир рожает, вернее, его жена, но он тоже не может.','The cashier is having a baby. His wife is, but he cannot work either.'}, 'till', 180, 12, 0.9, 9 },
  { 'cart', {'Погрузить прицеп','Load a trailer'}, {'Хозяин спешит, шофёр обедает.','The owner is in a hurry, the driver is at lunch.'}, 'load', 150, 22, 0.9, 21 },
  { 'feast', {'Разносить на свадьбе','Wait at a wedding'}, {'Сорок гостей, три официанта и один тамада, который считает вас племянником.','Forty guests, three waiters and a toastmaster who takes you for a nephew.'}, 'order', 210, 16, 1, 20 },
  { 'books', {'Проверить счета лавочника','Check a shopkeeper\'s books'}, {'Лавочник подозревает, что его обманывает кот. Кот спокоен.','The shopkeeper suspects the cat of cheating him. The cat is calm.'}, 'ledger', 120, 8, 1, 11 },
  { 'key', {'Открыть замок вдове','Open a lock for a widow'}, {'Сундук мужа, ключ ушёл вместе с ним.','Her husband\'s chest. The key went with him.'}, 'lock', 90, 8, 0.9, 3 },
  { 'lost', {'Найти пропажу','Find a lost thing'}, {'Обручальное кольцо где-то в огороде. Жених тоже, но его уже нашли.','A wedding ring is somewhere in the garden. So was the groom, but he has been found.'}, 'seek', 120, 14, 0.8, 8 },
  { 'mow', {'Скосить луг','Mow a meadow'}, {'Луг большой, роса короткая.','The meadow is large, the dew is short.'}, 'field', 180, 22, 0.9, 8, { 6, 9 } },
  { 'fence', {'Помирить соседей','Settle a quarrel'}, {'Четверо говорят разное о гусе. Гусь молчит.','Four people tell different stories about a goose. The goose is silent.'}, 'truth', 120, 8, 0.8, 14 },
  { 'pipe', {'Починить трубы в подвале','Mend pipes in a cellar'}, {'В подвале по щиколотку. Хозяин уже ловит там рыбу.','The cellar is ankle-deep. The owner has begun to fish there.'}, 'pipes', 150, 16, 1.1, 18 },
  { 'snow', {'Развезти дрова','Deliver firewood'}, {'Печи голодны, прицеп узкий.','The stoves are hungry, the trailer is narrow.'}, 'load', 180, 22, 1, 10, { 11, 3 } },
  { 'cheat', {'Касса с секретом','A till with a secret'}, {'«Считай быстро, сдачу давай медленно, разницу пополам». Хозяин подмигивает обоими глазами.','"Count fast, give change slowly, we split the difference." The owner winks with both eyes.'}, 'till', 150, 12, 2.2, 9, nil, { {'Обман покупателей','Cheating customers'}, 16, 14, 7 } },
  { 'cook', {'Поправить чужие книги','Correct someone\'s books'}, {'В книге должно стать меньше, чем было. Налоговый инспектор приедет завтра.','The book must show less than there was. The tax inspector comes tomorrow.'}, 'ledger', 120, 8, 2.6, 11, nil, { {'Подделка бумаг','Forging papers'}, 18, 30, 10 } },
  { 'safe', {'Вскрыть конторский сейф','Open an office safe'}, {'«Сейф мой. Почти. Контора тоже не совсем».','"The safe is mine. Almost. So is the office."'}, 'lock', 120, 12, 3, 3, nil, { {'Взлом','Breaking in'}, 22, 40, 14 } },
  { 'night', {'Ночная погрузка без накладной','Night loading without papers'}, {'Ящики тёплые и тикают. «Часы», говорит человек в кепке.','The crates are warm and they tick. "Clocks," says the man in the cap.'}, 'load', 180, 24, 2.4, 19, nil, { {'Контрабанда','Smuggling'}, 18, 30, 12 } },
}
M.JOB = JOB
local function byId(id) for _, j in ipairs(JOB) do if j[1] == id then return j end end end
function M.pay(cid, j) return max(2, round((Civic.meanWeeklyWage(W.Cities()[cid]) or 20) / 5 * j[7])) end
function M.offers(cid)
  local out, used, mo = {}, {}, V.current()
  for k = 1, 24 do
    local i = roll(cid * 37 + k, 981 + now(), #JOB); local j = JOB[i]; local m = j[9]
    local dark = #out == 3 -- the last line of the board is for those who do not ask questions
    if not used[i] and V.year >= (j[12] or 0) and (not m or m[1] <= m[2] and mo >= m[1] and mo <= m[2] or m[1] > m[2] and (mo >= m[1] or mo <= m[2])) and (j[10] ~= nil) == dark then used[i] = true; out[#out + 1] = j; if #out == 4 then break end end
  end
  if #out < 4 then for _, j in ipairs(JOB) do if j[10] and roll(cid + now(), 985, 4) == 1 then out[#out + 1] = j; break end end end
  return out
end
function M.take(id)
  local p, cid, j = V.person, W.S(V.hero), byId(id)
  if not cid or not j then return false end
  if S.day == now() then V.err = L('Одна подработка в день. Завтра доска будет новая.', 'One odd job a day. Tomorrow the board is new.'); return false end
  if p.energy < j[6] + 6 then V.err = L('Не хватает бодрости. Выспитесь.', 'Not enough energy. Get some sleep.'); return false end
  if H.cur and not H.cur.stars then V.screen = 'hands'; return false end
  if not Week.spend(j[5]) then return false end
  return App.tx(function()
    S.day = now(); p.energy = p.energy - j[6]; p.satiety = max(0, p.satiety - 5)
    local lv = Hero.craftLevel(p, j[8]) >= 45 and 3 or Hero.craftLevel(p, j[8]) >= 15 and 2 or 1
    return H.gig(j[4], { id = id, c = cid, lv = lv, dark = j[10] and 1 or nil, back = 'gigs' })
  end)
end
-- other modules hand in their own endings: pocket, shop, burglary, a big job, seasonal work
M.ENDS, M.NAMES = {}, {}
App.mods.street.wire()
function M.title(c) local j = byId(c.gig.id); return j and T(j[2]) or M.NAMES[c.gig.id] and T(M.NAMES[c.gig.id]) or nil end
function M.done(c, stars)
  local g, p = c.gig, V.person
  if M.ENDS[g.id] then return M.ENDS[g.id](c, stars, g) or '' end
  local j = byId(g.id); if not j then return '' end
  S.n = S.n + 1
  local n = round(M.pay(g.c, j) * ({ 0.25, 0.75, 1, 1.35 })[stars + 1] * (O.has('deft') and 1.25 or 1))
  if c.quit then n = 0 end
  p.cash = p.cash + n
  local s = n > 0 and L('Заплатили ', 'Paid ') .. V.dollars(n) .. '. ' or L('Не заплатили. ', 'Not paid. ')
  local up = ({ 0, 1, 2, 3 })[stars + 1]; if up > 0 then Hero.gainCraft(p, j[8], up); s = s .. Hero.craftName(j[8]) .. ' +' .. up .. '. ' end
  if stars == 3 then p.mood = min(100, (p.mood or 60) + 6); if not j[10] then V.Politics.addFame(g.c, 2); s = s .. L('О вас говорят. ', 'People talk of you. ') end end
  if j[10] then
    local d = j[10]; V.Street.name(1)
    local n2 = O.caught(g.c, d[2] + (stars == 0 and 14 or stars == 3 and -8 or 0))
    if O.hit(n2) then V.EduLaw.openCase(g.c, T(d[1]), d[3], d[4], 4); V.Politics.addFame(g.c, -6); s = s .. L('Вечером пришёл участковый. Будет суд.', 'In the evening a policeman came. There will be a trial.') else s = s .. L('Никто ничего не видел.', 'Nobody saw a thing.') end
  end
  V.log(L('Подработка','Odd job'), T(j[2]) .. (n > 0 and ': ' .. V.dollars(n) or '') .. '.')
  return s
end
function M.leave(g) if H.kept then H.cur = H.kept; H.kept = nil end; V.screen = g.back or (W.S(V.hero) and 'place' or 'map'); if V.screen == 'street' then V.filter = 1 end end

local GAME = { till = {'сдача','change'}, load = {'погрузка','loading'}, order = {'память','memory'}, ledger = {'ошибки в бумагах','mistakes in papers'}, lock = {'замок','a lock'}, seek = {'поиск','a search'}, field = {'путь без повторов','a path without repeats'}, truth = {'кто лжёт','who lies'}, pipes = {'трубы','pipes'} }
M.GAME = GAME
local function draw()
  local cid = W.S(V.hero); local t = cid and W.Cities()[cid]
  if not t or t.ghost then V.screen = 'map'; return end
  V.header(L('Подработки', 'Odd jobs'), W.title(t) .. L(' · доска меняется каждый день', ' · the board changes every day'))
  local y = V.wrap(S.day == now() and L('На сегодня вы отработали. Завтра повесят новые бумажки.', 'You have done your share today. New papers tomorrow.') or L('Чем лучше сыграете, тем больше заплатят. Одна работа в день.', 'The better you play, the better the pay. One job a day.'), 72, 444, 22, 2) + 8
  for _, j in ipairs(M.offers(cid)) do
    V.card(8, y, 464, 114, function() M.take(j[1]) end)
    V.bold(20, y + 8, T(j[2]), 330, 20); V.bold(352, y + 8, L('до ', 'up to ') .. V.dollars(round(M.pay(cid, j) * 1.35)), 112, 19)
    V.wrapAt(T(j[3]), 20, y + 36, 436, 21, 2)
    local h = j[5] / 60; V.text(20, y + 88, (h % 1 == 0 and fl(h) or fl(h) .. (V.ru and ',5' or '.5')) .. L(' ч · бодрость -', ' h · energy -') .. j[6] .. ' · ' .. T(GAME[j[4]]) .. (j[10] and L(' · поймают: ', ' · caught: ') .. O.caught(cid, j[10][2]) .. '%' or ''), 440, 16)
    y = y + 119
  end
  V.btn(8, 622, 464, 56, L('Сезонная работа', 'Seasonal work'), V.go('season_work'))
  V.bottom(V.go('go_walk'))
end
-- whoever walks away from a dark deed half-way has still been seen
local function day() local c = H.cur; if c and c.gig and not c.stars and now() >= (c.day or 0) + 1 then c.quit = 1; H.finish(0, L('Время вышло, и дело развалилось само.', 'Time ran out and the job fell apart by itself.')); H.cur = nil end end
-- those with no work and no money are not left to die in a street: day labour pays for bread, and a charity bed takes the sick
local function week(p, led)
  local cid = W.S(V.hero); local t = cid and W.Cities()[cid]
  if not p.alive or not t or t.ghost or V.jailed and V.jailed() or V.noEvents then return end
  if not V.Jobs.current and p.cash < 6 and p.health > 15 then
    local n = max(5, round((Civic.meanWeeklyWage(t) or 20) * (0.3 + O.s(1) * 0.02)))
    p.cash = p.cash + n; p.energy = max(10, p.energy - 12)
    if now() >= (S.poor or 0) then S.poor = now() + 28; V.log(L('Подёнщина','Day labour'), L('Денег не осталось. Разгружали вагоны за ', 'No money left. You unloaded wagons for ') .. V.dollars(n) .. L(' в неделю. На хлеб хватает, на мечты нет.', ' a week. Enough for bread, not for dreams.')) end
  end
  if p.cash < 12 and p.health < 45 and now() >= (S.bed or 0) then
    S.bed = now() + 35; p.illness = max(0, (p.illness or 0) - 2); Hero.heal(p, 22)
    V.log(L('Больница для бедных','The charity ward'), L('Соседи отвели вас в бесплатную палату. Лечат кипятком и строгостью.', 'The neighbours took you to the free ward. They cure with hot water and strictness.'))
  end
end
App.reg('gigs', {
  week_end = week,
  reset = function() S = { day = -1, n = 0 } end, day_step = day,
  extra = function() return S end, setExtra = function(x) S = { day = -1, n = 0 }; for k, v in pairs(x or {}) do S[k] = v end end,
  deal_cards = function(cards) local cid = W.S(V.hero); if cid and not W.Cities()[cid].ghost then cards[#cards + 1] = { L('Подработки: доска на сегодня', 'Odd jobs: today\'s board'), V.go('gigs') } end end,
  screens = { gigs = draw },
})
