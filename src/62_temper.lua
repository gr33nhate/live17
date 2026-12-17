-- 62_temper.lua: what a life makes of a person. Habits of the heart grow out of what was really lived: poverty, prison, roads, kindness.
-- Each helps and hinders. Also V.Tale: the common helpers of the long stories and the one clock that keeps them from coming all at once
local V = App.V
local fl, min, max, round, clamp = App.math.fl, App.math.min, App.math.max, App.math.round, App.math.clamp
local L = V.L
local W, Law, Scene, Pol, Hero, Know, O = V.World, V.EduLaw, V.Scene, V.Politics, V.Hero, V.Know, V.Odds
local dice = Scene.dice
local function T(v) return L(v[1], v[2]) end
local function now() return V.elapsed or 0 end

-- ================================================================ helpers of the long stories
local K = { last = -99 }; V.Tale = K
-- an answer: the label, what is said (or a function that says it, false = cannot), effects
function K.page(key, t, x, opts, must)
  local o = {}
  for i, q in ipairs(opts) do o[i] = { q[1], function(p, a)
    local s = q[2]; if type(s) == 'function' then s = s(p, a) end
    if s == false then return false end
    s = type(s) == 'table' and Scene.say(s, a) or s
    return s .. (q[3] and Scene.fx(p, q[3], a) or '') end } end
  Scene.add({ [key] = { must = must, t = t, x = x, o = o } })
end
local page = K.page
-- all that is about oneself lies behind one door of "Affairs"
local MENU = {}
function K.menu(fn) MENU[#MENU + 1] = fn end
-- may a long story speak now? One page in so many days, all stories together
function K.free(gap)
  return not V.noEvents and not Scene.q[1] and V.person.alive and now() - K.last >= (gap or 24) and W.S(V.hero) and (Law.prisonDays or 0) == 0
    and not (V.Trip and V.Trip.away()) and not (V.Army and V.Army.f)
end
function K.push(k, a) a = a or {}; a.c = a.c or W.S(V.hero); if Scene.push(k, a) then K.last = now(); return true end end
function K.part(share, low, top) return max(low, min(round(V.person.cash * share), top or 20000)) end
function K.need(p, n) if p.cash < n then V.err = L('Не хватает денег: нужно ', 'Not enough money: ') .. V.dollars(n) .. '.'; return true end end
function K.try(i, base) return dice(100) <= clamp(base + O.s(i) * 6, 8, 93) end
function K.fame(n) local c = W.S(V.hero); if c then Pol.addFame(c, n) end end
function K.case(v, fine, days) Law.openCase(W.S(V.hero) or V.person.home or 1, T(v), fine, days, 10) end
function K.gain(n) V.person.cash = V.person.cash + n; return V.dollars(n) end

-- ================================================================ the traits
-- name, what it gives, points to chances { talk scare caught fight run sneak prey }, every week { mood stress energy }, the opposite one
local KIND = {
  thrift = { {'Бережливость','Thrift'}, {'еды хватает дольше, но щедрым вас не назовут: уговоры -3','food lasts longer, but nobody calls you generous: persuading -3'}, { talk = -3 } },
  brave = { {'Бесстрашие','Fearlessness'}, {'драка +8, угрозы +5, бегство -5: вы бежите слишком поздно','fights +8, threats +5, flight -5: you always start running too late'}, { fight = 8, scare = 5, run = -5 } },
  kind = { {'Доброе сердце','A kind heart'}, {'уговоры +8, угрозы -8, нападают чаще','persuading +8, threats -8, you are attacked more often'}, { talk = 8, scare = -8, prey = 15 }, nil, 'hard' },
  hard = { {'Чёрствость','A hard heart'}, {'угрозы +8, уговоры -6, нервы крепче','threats +8, persuading -6, stronger nerves'}, { scare = 8, talk = -6 }, { stress = -2 }, 'kind' },
  jail = { {'Тюремная закалка','Prison temper'}, {'драка +6, угрозы +6, ловят реже, уговоры -5','fights +6, threats +6, caught less often, persuading -5'}, { fight = 6, scare = 6, caught = -4, talk = -5 } },
  road = { {'Дорожная пыль','Dust of the road'}, {'бегство +6, уговоры +3, но на одном месте тоскливо','flight +6, persuading +3, but staying put is dreary'}, { run = 6, talk = 3 } },
  wary = { {'Недоверие','Distrust'}, {'нападают и крадут реже, уговоры -5','attacked and robbed less often, persuading -5'}, { prey = -25, caught = -3, talk = -5 } },
  merry = { {'Весёлый нрав','A merry temper'}, {'уговоры +6, настроение растёт само, угрозы -5: вам не верят','persuading +6, the mood rises by itself, threats -5: nobody believes you'}, { talk = 6, scare = -5 }, { mood = 2 }, 'grump' },
  grump = { {'Ворчливость','Grumpiness'}, {'угрозы +5, уговоры -4, ворчание лечит нервы','threats +5, persuading -4, grumbling heals the nerves'}, { scare = 5, talk = -4 }, { stress = -2 }, 'merry' },
  hands = { {'Золотые руки','Golden hands'}, {'соседи несут чинить: немного денег каждую неделю, но и отдыха меньше','the neighbours bring things to mend: a little money every week, and a little less rest'}, {}, { energy = -2 } },
  work = { {'Трудоголизм','Workaholism'}, {'добавка к жалованью за усердие, бодрость и настроение уходят','a bonus for zeal on top of the pay; energy and mood drain away'}, {}, { energy = -2, mood = -1 } },
  lone = { {'Привычка к одиночеству','Used to being alone'}, {'скрытность +6, нервы крепче, уговоры -4','stealth +6, stronger nerves, persuading -4'}, { sneak = 6, talk = -4 }, { stress = -2 } },
  light = { {'Лёгкая рука','Light fingers'}, {'скрытность +6, ловят реже, но вещи сами прыгают в карман','stealth +6, caught less often, but things jump into your pocket by themselves'}, { sneak = 6, caught = -5 } },
  ill = { {'Мнительность','Hypochondria'}, {'здоровье бережёте, нервы нет','you take care of your health, not of your nerves'}, {}, { health = 1, stress = 1 } },
  star = { {'Привычка к славе','Used to fame'}, {'уговоры +7, скрытность -6: вас везде узнают','persuading +7, stealth -6: you are recognised everywhere'}, { talk = 7, sneak = -6, caught = 4 } },
  risk = { {'Азарт','A taste for risk'}, {'драка +3, бегство +3, спокойная жизнь злит','fights +3, flight +3, a quiet life is annoying'}, { fight = 3, run = 3, prey = 8 } },
}
local ORDER = { 'thrift', 'brave', 'kind', 'hard', 'jail', 'road', 'wary', 'merry', 'grump', 'hands', 'work', 'lone', 'light', 'ill', 'star', 'risk' }
-- c what was lived, counted; have the traits; no those fought off; was the last week
local M = { s = { c = {}, have = {}, no = {} } }; V.Temper = M
M.KIND, M.ORDER, M.TOP = KIND, ORDER, 5
function M.has(k) return M.s.have[k] end
function M.count() local n = 0; for _ in pairs(M.s.have) do n = n + 1 end; return n end
function M.give(k) local h = M.s.have; h[k] = V.year; local op = KIND[k][5]; if op then h[op] = nil end
  V.log(L('Характер', 'Character'), L('Теперь это про вас: ', 'This is you now: ') .. V.lower(T(KIND[k][1])) .. '.')
  V.Past.add(L('Жизнь оставила черту: ', 'Life left its mark: ') .. V.lower(T(KIND[k][1])) .. '.') end

-- every chance of the game asks the character too; other modules add their own voices to M.more
M.more = {}
local WHY = {'вы сами','who you are'}
local function points(what)
  local n = 0
  for k in pairs(M.s.have) do n = n + (KIND[k] and KIND[k][3][what] or 0) end
  for _, fn in ipairs(M.more) do n = n + (fn(what) or 0) end
  return round(n)
end
M.points = points
for _, name in ipairs({ 'talk', 'scare', 'caught', 'fight', 'run', 'sneak' }) do
  local old = O[name]
  O[name] = function(...)
    local n, why = old(...); local d = points(name)
    if d == 0 then return n, why end
    why = why or {}; why[#why + 1] = { d, WHY, #why + 1 }
    return clamp(n + d, 2, 95), why
  end
end
local prey = O.prey
function O.prey() return clamp(prey() + points('prey'), 15, 220) end

-- ---------------------------------------------------------------- the pages: how one notices it
local function keep(p, a) M.give(a.q or 'merry'); return {'Так тому и быть. С собой не поспоришь, можно только поторговаться.','So be it. There is no arguing with oneself, only haggling.'} end
local function fight(p, a)
  local k = a.q or 'merry'
  if K.try(4, 12) then M.s.no[k] = 1; return {'Месяц вы следили за собой, как сыщик. Привычка обиделась и ушла.','For a month you watched yourself like a detective. The habit took offence and left.'} end
  M.give(k); return {'Вы боролись честно. Победил тот, кого вы знаете дольше.','You fought fairly. The one you have known longest won.'}
end
local OPT = { { {'Да, это я','Yes, that is me'}, keep, { mood = 3 } }, { {'Бороться с собой','Fight it'}, fight, { stress = 5 } } }
page('te_thrift', {'Верёвочка','A bit of string'}, {'Вы нашли в комоде коробку с надписью «Верёвочки, ни на что не годные». Почерк ваш. Верёвочки рассортированы.','In the chest of drawers you found a box marked "Bits of string, no use for anything". The hand is yours. The bits are sorted.'}, OPT)
page('te_brave', {'Гроза','A thunderstorm'}, {'Молния ударила в дерево рядом. Все легли. Вы стояли и дожёвывали яблоко. Теперь на вас смотрят странно, яблоко тоже кончилось.','Lightning struck a tree close by. Everybody lay down. You stood there finishing an apple. Now people look at you oddly, and the apple is gone too.'}, OPT)
page('te_kind', {'Семь котов','Seven cats'}, {'Вы заметили, что кормите семь котов, двух соседей и почтальона. Почтальон приходит даже без писем.','You noticed that you are feeding seven cats, two neighbours and the postman. The postman comes even without letters.'}, OPT)
page('te_hard', {'Сухие глаза','Dry eyes'}, {'На похоронах плакали все, даже лошадь. Вы считали доски в заборе. Досок было сорок одна.','At the funeral everybody wept, even the horse. You counted the boards in the fence. There were forty-one.'}, OPT)
page('te_jail', {'Ложка в рукаве','A spoon up the sleeve'}, {'В ресторане официант нашёл у вас в рукаве ложку. Вы спрятали её сами, по привычке, ещё до супа.','In a restaurant the waiter found a spoon up your sleeve. You had hidden it yourself, out of habit, before the soup.'}, OPT)
page('te_road', {'Чемодан','The suitcase'}, {'Вы живёте здесь давно, а чемодан всё стоит собранный. Внутри носки, карта и сухарь для непредвиденного случая.','You have lived here a long time, and the suitcase is still packed. Socks, a map and a rusk, in case of the unforeseen.'}, OPT)
page('te_wary', {'Три замка','Three locks'}, {'Вы поставили третий замок и теперь сами попадаете домой с пятого раза. Вор ушёл бы раньше.','You fitted a third lock and now get into your own home at the fifth try. A burglar would have left by then.'}, OPT)
page('te_merry', {'Смех в очереди','Laughter in the queue'}, {'Вы рассмешили очередь в управе так, что начальник вышел посмотреть. Потом рассказали ему тоже. Бумагу подписали на полу.','You made the queue at the council laugh so hard that the head came out to look. Then you told it to him too. The paper was signed on the floor.'}, OPT)
page('te_grump', {'Раньше было лучше','It used to be better'}, {'Вы сказали «раньше снег был белее» и поняли, что говорите это снегу.','You said "snow used to be whiter" and realised that you were saying it to the snow.'}, OPT)
page('te_hands', {'Чужой утюг','Somebody\'s iron'}, {'В гостях вы починили хозяйский утюг, часы и сына: у него застревала пуговица. За стол сели в полночь.','While visiting you mended the host\'s iron, the clock and the son, who had a stuck button. Dinner began at midnight.'}, OPT)
page('te_work', {'Воскресенье','Sunday'}, {'В воскресенье вы пришли на работу. Было закрыто. Вы подмели снаружи.','You came to work on Sunday. It was closed. You swept the outside.'}, OPT)
page('te_lone', {'Вторая чашка','The second cup'}, {'Вы купили новую чашку и заметили, что вторая вам не нужна. Со шкафом вы уже на «ты».','You bought a new cup and noticed that you do not need a second one. You and the wardrobe are on first-name terms.'}, OPT)
page('te_light', {'Чужие часы','Somebody\'s watch'}, {'Вы пожали руку знакомому и пошли домой. Дома на столе тикали его часы. Вы этого не помните.','You shook hands with an acquaintance and went home. At home his watch was ticking on the table. You do not remember doing it.'}, OPT)
page('te_ill', {'Справочник','The medical guide'}, {'Вы прочли медицинский справочник и нашли у себя всё, кроме родов. Врач попросил книгу вернуть.','You read a medical guide and found you had everything but childbirth. The doctor asked for the book back.'}, OPT)
page('te_star', {'Автограф','An autograph'}, {'Вы подписали чек в лавке, и лавочник повесил его в рамку. Деньги просит отдельно.','You signed a bill in a shop, and the shopkeeper framed it. He wants the money separately.'}, OPT)
page('te_risk', {'Монета','A coin'}, {'Вы бросили монету, чтобы решить, бросать ли монету. Она упала на ребро, и вам это понравилось.','You tossed a coin to decide whether to toss a coin. It landed on its edge, and you liked that.'}, OPT)
-- the character makes itself felt
page('te_urge', {'Карман раскрылся сам','The pocket opened by itself'}, {'Из лавки вы вышли с чужим серебряным свистком. Рука говорит, что это не она.','You left the shop with somebody\'s silver whistle. Your hand says it was not her.'}, {
  { {'Вернуть и свистнуть на прощание','Return it and whistle goodbye'}, {'Лавочник растрогался и подарил вам свисток. Теперь он честно ваш.','The shopkeeper was touched and gave you the whistle. Now it is honestly yours.'}, { fame = 3, mood = 5 } },
  { {'Продать','Sell it'}, function() if dice(100) <= 25 then K.case({'Кража свистка','Theft of a whistle'}, 30, 5); return {'Покупатель свистнул. Пришла полиция: свисток был её.','The buyer blew it. The police came: it was theirs.'} end; return L('Свисток ушёл за ', 'The whistle went for ') .. K.gain(12 + dice(20)) .. '.' end } })
page('te_idle', {'Тихая среда','A quiet Wednesday'}, {'Третий месяц ничего не происходит. Кровь стоит. На углу играют в напёрстки, и вы уже видели, где шарик.','Nothing has happened for three months. Your blood stands still. On the corner they play the shell game, and you have already seen where the pea is.'}, {
  { {'Поставить {m}','Bet {m}'}, function(p, a) local n = a.v or 10; if K.need(p, n) then return false end; p.cash = p.cash - n; if K.try(6, 8) then return L('Шарик был там. Игрок тоже удивился. Ваши ', 'The pea was there. The man was surprised too. You take ') .. K.gain(n * 3) .. '.' end; return {'Шарика не было нигде. Это тоже по-своему красиво.','The pea was nowhere at all. That too is beautiful in its way.'} end, { stress = -6 } },
  { {'Пройти мимо, сжав кулаки','Walk past with clenched fists'}, {'Вы прошли. Трижды, туда и обратно.','You walked past. Three times, to and fro.'}, { stress = 6 } } })

-- ---------------------------------------------------------------- what was lived, week by week
local NEED = { thrift = { 'poor', 60 }, brave = { 'hurt', 4 }, kind = { 'good', 8 }, hard = { 'bad', 8 }, jail = { 'cell', 40 }, wary = { 'robbed', 3 }, merry = { 'glad', 110 }, grump = { 'sad', 60 },
  work = { 'toil', 130 }, lone = { 'alone', 170 }, ill = { 'sick', 14 }, star = { 'fame', 50 }, risk = { 'swing', 7 }, road = { 'towns', 10 }, hands = { 'craft', 75 }, light = { 'jobs', 10 } }
M.NEED = NEED
local function add(k, yes, n) if yes then local c = M.s.c; c[k] = (c[k] or 0) + (n or 1) end end
local function top(p) local b = 0; for i, v in pairs(p.crafts or {}) do if i ~= 24 and v > b then b = v end end; return b end
local function count(p)
  local s = M.s; local c, w = s.c, s.was
  local cell = (Law.prisonDays or 0) > 0
  add('poor', p.cash < 15); add('cell', cell); add('glad', (p.mood or 60) >= 78 and not cell); add('sad', (p.mood or 60) < 35); add('sick', (p.illness or 0) > 0)
  add('toil', V.Jobs.current and p.energy < 60)
  add('alone', not cell and not (V.Family and V.Family.p) and not (V.Pal and V.Pal.alive()))
  add('fame', W.S(V.hero) and Pol.getFame(W.S(V.hero)) >= 50)
  if w then add('hurt', p.health <= w.h - 14 and p.health < 70); add('robbed', w.c >= 25 and p.cash < w.c * 0.45 and (s.bought or 0) < now() - 7); add('swing', w.c >= 100 and (p.cash > w.c * 1.6 or p.cash < w.c * 0.5)) end
  c.towns = #Know.visitedCityIds(); c.craft = top(p); c.jobs = V.Street and V.Street.get().jobs or 0
  s.was = { h = p.health, c = p.cash }
end
-- an answer that costs money and earns a name is kindness; the other way round is not
local choose = Scene.choose
function Scene.choose(i)
  local p, c = V.person, W.S(V.hero); local e = Scene.q[1]
  local a, b, s = p.cash, c and Pol.getFame(c) or 0, p.stress or 0
  local r = choose(i)
  if r and e and p == V.person then
    local d, g = p.cash - a, (c and Pol.getFame(c) or 0) - b
    if g >= 3 and d <= 0 then add('good', true) elseif g <= -3 and d >= 0 then add('bad', true) end
    if d < 0 then M.s.bought = now() end
  end
  return r
end
function M.ripe()
  local s = M.s; if M.count() >= M.TOP then return end
  local l = {}
  for _, k in ipairs(ORDER) do local q = NEED[k]; if not s.have[k] and not s.no[k] and (s.c[q[1]] or 0) >= q[2] then local op = KIND[k][5]
    if not (op and s.have[op] and (s.c[q[1]] or 0) < (s.c[NEED[op][1]] or 0) * 1.3) then l[#l + 1] = k end end end
  return l[1] and l[dice(#l)]
end
local function week(p)
  if not p.alive then return end
  count(p)
  local s = M.s
  for k in pairs(s.have) do local w = KIND[k] and KIND[k][4]; if w then for f, n in pairs(w) do p[f] = clamp((p[f] or 50) + n, f == 'health' and 1 or 0, f == 'health' and Hero.healthCap(p) or 100) end end end
  if s.have.thrift and dice(4) == 1 then p.rations = min(20, (p.rations or 0) + 1) end
  if s.have.hands and W.S(V.hero) and (Law.prisonDays or 0) == 0 then p.cash = p.cash + 2 + dice(5) end
  if s.have.work and V.Jobs.current then p.cash = p.cash + max(1, round((V.Jobs.current.weeklyPay or 20) * 0.06)) end
  if s.have.road and s.at == W.S(V.hero) then s.stay = (s.stay or 0) + 1; if s.stay > 45 then p.mood = max(0, (p.mood or 60) - 2) end else s.at, s.stay = W.S(V.hero), 0 end
  if not K.free(28) or dice(3) > 1 then return end
  local k = now() - (s.d or -999) >= 120 and M.ripe()
  if k then s.d = now(); K.push('te_' .. k, { q = k })
  elseif s.have.light and not s.u1 and dice(30) == 1 then s.u1 = 1; K.push('te_urge')
  elseif s.have.risk and dice(40) == 1 and p.cash >= 10 and now() - (s.u2 or -999) > 900 then s.u2 = now(); local n = K.part(0.1, 5, 2000); K.push('te_idle', { v = n, m = V.dollars(n) }) end
end
function M.lines() local out = {}; for _, k in ipairs(ORDER) do if M.s.have[k] then out[#out + 1] = { T(KIND[k][1]), T(KIND[k][2]), M.s.have[k] } end end; return out end
function M.heir() M.s = { c = {}, have = {}, no = {} } end
local function draw()
  V.header(L('Характер', 'Character'), L('что сделала из вас жизнь', 'what life has made of you'))
  local l = M.lines()
  local y = V.wrap(l[1] and L('Черты приходят сами, из того, что вы прожили. Больше пяти в одном человеке не помещается.', 'Traits come by themselves, out of what you have lived. One person has room for five.') or L('Пока вы чистый лист. Годы бедности, дороги, тюрьма, доброта и чужие кошельки оставят след.', 'So far you are a blank sheet. Years of poverty, roads, prison, kindness and other people\'s purses will leave their mark.'), 84, 444, 24) + 12
  for _, q in ipairs(l) do
    V.card(8, y, 464, 92); V.bold(20, y + 8, q[1], 350, 21); V.text(400, y + 10, tostring(q[3]), 60, 17); V.wrapAt(q[2], 20, y + 38, 436, 21, 2); y = y + 98
  end
  V.bottom(V.go('self'))
end
K.menu(function() return L('Характер: черт ', 'Character: traits ') .. M.count() .. L(' из 5', ' of 5'), V.go('temper') end)
local function drawSelf()
  V.header(L('О себе', 'About me'), V.person.name)
  local y = 84
  for _, fn in ipairs(MENU) do local s, go = fn(); if s then V.btn(8, y, 464, 66, '', go); V.text(20, y + 21, s, 440, 21); y = y + 74 end end
  V.bottom(V.go('deals'))
end
App.reg('temper', {
  reset = function() M.s = { c = {}, have = {}, no = {} }; K.last = -99 end, week_end = week,
  extra = function() return { s = M.s, l = K.last } end,
  setExtra = function(x) local s = x.s or {}; s.c, s.have, s.no = s.c or {}, s.have or {}, s.no or {}; M.s = s; K.last = x.l or -99 end,
  deal_cards = function(cards) cards[#cards + 1] = { L('О себе: характер, тайна, дело жизни', 'About me: character, secret, life\'s work'), V.go('self') } end,
  screens = { temper = draw, self = drawSelf },
})
