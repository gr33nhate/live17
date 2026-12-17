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

-- ---------------------------------------------------------------- 1. a pocket in a tram: the track ahead is seen, the hand moves when the car shakes
-- a square of track: 1 straight, 2 a joint, 3 a curve, 4 a stop. Cover is how much a shake hides; a stop lets the crowd shuffle
local TRACK = { {'ровно','straight'}, {'стык','joint'}, {'поворот','curve'}, {'стоп','stop'} }
local COVER = { 0, 14, 40, 22 }
-- the four moves of the hand and how loud each is: coat, two fingers, the purse out, into your sleeve
local STEP = { {'Расстегнуть пальто','Undo the coat'}, {'Два пальца в карман','Two fingers in'}, {'Вытянуть кошелёк','Draw the purse'}, {'Спрятать в рукав','Into your sleeve'} }
local LOUD = { 36, 24, 58, 26 }
G.purse = { name = {'Чужой карман','Someone else\'s pocket'} }
function G.purse.new(c, lv)
  c.lv, c.st, c.al, c.pos, c.ds, c.dz, c.who, c.tr = lv, 0, 0, 1, 2, 0, dice(9999), {}
  c.stop = 13 - lv -- he gets off there
  for k = 1, c.stop + 1 do local r = dice(100); c.tr[k] = r <= 44 and 1 or r <= 74 + lv * 2 and 2 or r <= 92 - lv * 3 and 3 or 4 end
  c.tr[c.stop] = 4
  local curve = false; for k = 2, c.stop - 1 do if c.tr[k] == 3 then curve = true end end
  if not curve then c.tr[4 + dice(c.stop - 6)] = 3 end -- one curve at least
end
local function seen(c) return 9 - c.lv * 2 + (eye(7) and 2 or 0) end
-- how loud the next move of the hand is here and now
function G.purse.noise(c)
  local n = round(LOUD[c.st + 1] * (0.9 + c.lv * 0.15)) - COVER[c.tr[c.pos]] - O.s(3) - (O.has('soft') and 4 or 0)
  if c.dz > 0 then n = round(n / 2) end
  return max(2, n)
end
local function ride(c, noise)
  c.al = clamp(c.al + noise - 4, 0, 100); c.dz = max(0, c.dz - 1)
  if c.al >= 100 then finish(0, L('Его рука накрыла вашу. «Вам помочь?» Вагон стал очень тихим.', 'A hand covered yours. "Can I help you?" The car went very quiet.')); return end
  -- a worried man pats his pocket
  if c.al >= 50 and c.st >= 1 and dice(100) <= c.al - 25 then
    if c.st == 3 then finish(0, L('Он хлопнул по карману, а кошелёк был уже у вас в руке. Кондуктор свистнул.', 'He patted his pocket while the purse was in your hand. The conductor blew a whistle.')); return end
    c.st, c.al = 0, c.al + 8; c.msg = L('Он хлопнул себя по карману и застегнулся. Всё сначала.', 'He patted his pocket and buttoned up. Start again.')
  end
  c.pos = c.pos + 1
  if c.pos >= c.stop then c.quit = 1; finish(0, L('Его остановка. Он вышел, кошелёк вышел вместе с ним.', 'His stop. He got off, and the purse went with him.')) end
end
function G.purse.work(c)
  c.msg = nil; local n = G.purse.noise(c); c.st = c.st + 1
  if c.st >= 4 then c.al = c.al + n; finish(c.al < 30 and 3 or c.al < 65 and 2 or 1, L('Кошелёк в рукаве. Вы сошли на следующей и даже сказали «спасибо» вагоновожатому.', 'The purse is in your sleeve. You got off at the next stop and even thanked the driver.')); return end
  ride(c, n)
end
function G.purse.wait(c) c.msg = nil; ride(c, -3) end
function G.purse.talk(c)
  if c.ds <= 0 then return end
  c.ds, c.dz, c.al = c.ds - 1, 2, c.al + 4; c.msg = L('«Не подскажете, который час?» Он полез за часами.', '"Could you tell me the time?" He reached for his watch.')
end
local function rails(x, y, t)
  V.ink(x, y + 22, 56, 2); V.ink(x, y + 40, 56, 2)
  if t == 2 then V.cut(x + 26, y + 18, 4, 28); V.ink(x + 24, y + 18, 2, 28); V.ink(x + 30, y + 18, 2, 28)
  elseif t == 3 then V.cut(x, y + 20, 56, 24); for d = 0, 1 do for r = 0, 1 do local b = y + 22 + r * 18 + d; V.line(x, b, x + 20, b - 2); V.line(x + 20, b - 2, x + 38, b - 8); V.line(x + 38, b - 8, x + 56, b - 18) end end
  elseif t == 4 then V.ink(x + 27, y - 4, 3, 24); V.box(x + 18, y - 12, 21, 14); V.bold(x + 18, y - 13, L('О', 'S'), 21, 13, true) end
end
function G.purse.draw(c, y)
  if not c.tr then G.purse.new(c, c.lv or 1) end -- a pocket saved by an older version
  -- the track ahead, the car on the first square
  local n = min(seen(c), 8)
  V.bold(16, y, L('Путь впереди', 'The track ahead'), 200, 19); V.text(190, y + 2, L('ему выходить через ', 'he gets off in ') .. (c.stop - c.pos), 240, 17)
  y = y + 40
  for k = 0, n - 1 do local q = c.pos + k; local x = 12 + k * 57
    if q <= c.stop then rails(x, y, c.tr[q]); V.text(x - 2, y + 54, T(TRACK[c.tr[q]]), 60, 14, true)
      if q == c.stop then V.ink(x + 4, y + 70, 48, 3) end
    else V.text(x, y + 22, '?', 56, 20, true) end
  end
  V.box(10, y + 6, 58, 48); V.box(11, y + 7, 56, 46)
  y = y + 80
  V.card(8, y, 160, 170); V.Face.who(16, y + 8, 1.35, { name = 'm' .. c.who, cid = 1, fem = false, age = 25 + c.who % 45 }, c.al >= 50 and 2 or nil)
  -- the coat: buttons, then an open flap, fingers, the purse half out
  local px, py = 196, y + 6
  V.box(px, py, 268, 158); V.line(px + 134, py, px + 134, py + 158)
  if c.st == 0 then for k = 0, 2 do V.ink(px + 140, py + 30 + k * 44, 10, 10) end
  else V.line(px + 134, py, px + 190, py + 60); V.line(px + 190, py + 60, px + 134, py + 158) end
  V.box(px + 160, py + 92, 80, 46); V.ink(px + 160, py + 92, 80, 3)
  if c.st >= 2 then for k = 0, 1 do V.ink(px + 186 + k * 14, py + 64, 6, 40) end end
  if c.st >= 3 then V.ink(px + 176, py + 74, 48, 24); V.cut(px + 196, py + 80, 8, 6) end
  y = y + 180
  V.bar(y, L('Подозрение', 'Suspicion'), c.al, 100)
  local nz = G.purse.noise(c)
  V.text(16, y + 28, L('Шум руки сейчас: ', 'Noise of the hand now: ') .. nz .. L(' (тряска скрывает ', ' (the shaking hides ') .. COVER[c.tr[c.pos]] .. ')' .. (c.dz > 0 and L(', он смотрит на часы', ', he looks at his watch') or ''), 448, 17)
  if c.msg then V.wrap(c.msg, y + 52, 444, 22, 2) end
  y = y + 96
  V.btn(8, y, 464, 66, T(STEP[c.st + 1]) .. ' · ' .. c.st + 1 .. '/4', act(function() G.purse.work(c) end))
  V.btn(8, y + 72, 228, 60, L('Ждать', 'Wait'), act(function() G.purse.wait(c) end))
  V.btn(244, y + 72, 228, 60, L('Отвлечь · ', 'Distract · ') .. c.ds, act(function() G.purse.talk(c) end))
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
