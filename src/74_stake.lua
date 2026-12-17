-- 74_stake.lua: a share in somebody else's business. Friends bring ideas, some are brilliant, and which ones shows later
local V = App.V
local fl, min, max, round, clamp = App.math.fl, App.math.min, App.math.max, App.math.round, App.math.clamp
local L = V.L
local W, Scene, Know, K = V.World, V.Scene, V.Know, V.Tale
local dice, page = Scene.dice, K.page
local function T(v) return L(v[1], v[2]) end
local function now() return V.elapsed or 0 end
-- a share: n who, f a woman, w what, p paid, v worth now, pct percent, q hidden quality 1..100, t the day of the next accounts, dv dividends, kid a child of the hero
local S = { s = { l = {} } }; V.Stake = S
local WHAT = { -- name, from, to
  { {'Предприятие рабочих','A workers\' company'}, 0, 9999 }, { {'Кафе с роялем','A cafe with a piano'}, 1700, 9999 }, { {'Фабрика пуговиц','A button factory'}, 1800, 9999 }, { {'Разведение страусов','An ostrich farm'}, 1850, 1960 },
  { {'Мельница на ручье','A mill on a stream'}, 0, 1930 }, { {'Караван с перцем','A pepper caravan'}, 0, 1800 }, { {'Кинотеатр в конюшне','A cinema in a stable'}, 1900, 1990 }, { {'Мастерская велосипедов','A bicycle workshop'}, 1880, 9999 },
  { {'Летающая почта','The flying post'}, 1912, 1960 }, { {'Завод радиоприёмников','A radio works'}, 1922, 1985 }, { {'Варенье из одуванчиков','Dandelion jam'}, 0, 9999 }, { {'Лифты для домов','Lifts for houses'}, 1870, 9999 },
  { {'Электронные машины','Computing machines'}, 1955, 9999 }, { {'Магазин в сети','A shop on the net'}, 1996, 9999 }, { {'Гостиница на маяке','A hotel in a lighthouse'}, 1780, 9999 }, { {'Мыло с запахом дождя','Rain-scented soap'}, 1750, 9999 },
}
S.WHAT = WHAT
local function idea() for _ = 1, 40 do local i = dice(#WHAT); if i > 1 and V.year >= WHAT[i][2] and V.year <= WHAT[i][3] then local used; for _, q in ipairs(S.s.l) do used = used or q.w == i end; if not used then return i end end end; return 11 end
function S.room() return #S.s.l < 4 end
function S.found(n, f, v, pct, q, kid, w)
  local l = S.s.l; if #l >= 4 then return false end
  l[#l + 1] = { n = n, f = f and true or false, w = w or idea(), p = v, v = v, pct = pct or 50, q = clamp(round(q or 50), 5, 95), t = now() + 182, dv = 0, kid = kid, d = now() }
  V.log(L('Дело', 'Business'), L('Доля: ', 'A share: ') .. T(WHAT[l[#l].w][1]) .. ', ' .. V.dollars(v) .. '.'); return l[#l]
end
function S.worth() local n = 0; for _, q in ipairs(S.s.l) do n = n + q.v end; return n end
function S.title(q) return T(WHAT[q.w][1]) end
local function at(a) return S.s.l[a.i or 0] end
local function drop(i) return table.remove(S.s.l, i) end
local function buy(p, a, part, q)
  if not S.room() then V.err = L('Долей уже четыре: больше не уследить.', 'You have four shares already: you could not keep an eye on more.'); return false end
  local n = max(5, fl((a.v or 50) * part)); if K.need(p, n) then return false end
  p.cash = p.cash - n; S.found(a.n, a.f, n, part == 1 and 50 or 25, q or 50, nil, a.w); S.s.ask = nil
  for _, c in ipairs(Know.contacts) do if c.name == a.n then c.trust = min(100, (c.trust or 20) + 10) end end
  return true
end
local YES = { {'Пожали руки, потом ещё раз, потом обнялись. Договор написали на салфетке, салфетку застраховали.','You shook hands, then again, then embraced. The contract was written on a napkin and the napkin was insured.'}, {'Половину денег {n} {уронил|уронила} от волнения прямо на стол. Собрали вместе. Доля в «Делах».','{n} dropped half of the money on the table from excitement. You picked it up together. The share is under Affairs.'} }
local ask = { {'{n} {пришёл|пришла} в галстуке. Это плохой знак или очень хороший. «{s}! Нужно {m}. Половина дела твоя».','{n} has come in a tie. It is a bad sign or a very good one. "{s}! I need {m}. Half of it will be yours."'} }
page('ve_ask', {'Верное дело','A sure thing'}, ask[1], {
  { {'Вложить всё, что просят','Put in all they ask'}, function(p, a) if not buy(p, a, 1, a.q) then return false end; return YES[dice(2)] end },
  { {'Половину: четверть дела','Half of it, for a quarter'}, function(p, a) if not buy(p, a, 0.5, a.q) then return false end; return YES[dice(2)] end },
  { {'Почитать бумаги ночью','Read the papers overnight'}, function(p, a) S.s.ask = { n = a.n, f = a.f, v = (a.v or 50), w = a.w, q = a.q, seen = K.try(4, 25) and 1 or 0, d = now() + 1 }; return {'Вы взяли папку домой. В папке цифры, чертежи и засушенный цветок. Утром скажете ответ.','You took the folder home. In it are figures, drawings and a pressed flower. You will answer in the morning.'} end, { energy = -8 } },
  { {'«Прости, не сейчас»','"Sorry, not now"'}, function(p, a) for _, c in ipairs(Know.contacts) do if c.name == a.n then c.trust = max(0, (c.trust or 20) - 4) end end; return {'Галстук сняли и спрятали в карман. Из кармана он смотрел на вас с укором.','The tie was taken off and put in a pocket. From there it looked at you with reproach.'} end } })
page('ve_ask2', {'Утро после бумаг','The morning after the papers'}, {'{s} {n} ждёт у двери с пирогом. Просит {m}.','{s} {n} is waiting at the door with a pie and asks for {m}.'}, {
  { {'Вложить всё','Put in all of it'}, function(p, a) if not buy(p, a, 1, (a.q or 50) + 5) then return false end; return YES[dice(2)] end },
  { {'Половину','Half of it'}, function(p, a) if not buy(p, a, 0.5, (a.q or 50) + 5) then return false end; return YES[dice(2)] end },
  { {'Отказать, но съесть пирог','Refuse, but eat the pie'}, {'Пирог был с грибами. Отказ от этого стал мягче.','It was a mushroom pie. It made the refusal softer.'}, { satiety = 20 } } })
page('ve_bust', {'Всё, что осталось','All that is left'}, {'«{s}» больше нет. {n} молча ставит на стол коробку: печать, вывеска и чашка. Ваших денег в коробке нет.','{s} is no more. {n} silently puts a box on the table: a stamp, a sign and a cup. Your money is not in the box.'}, {
  { {'Налить чаю в эту чашку','Pour tea into the cup'}, function(p, a) for _, c in ipairs(Know.contacts) do if c.name == a.n then c.trust = min(100, (c.trust or 20) + 20) end end; V.Odds.xp(10); return {'Чашка целая. Дружба тоже. Вы поняли, где была ошибка, и это дороже денег. Почти.','The cup is whole. So is the friendship. You saw where the mistake was, and that is worth more than money. Nearly.'} end, { mood = -4 } },
  { {'Подать в суд','Go to court'}, function(p, a) for _, c in ipairs(Know.contacts) do if c.name == a.n then c.trust = 0 end end
    -- a friend taken to court may stay with you for life, on the other side
    local foe = V.Foe and not V.Foe.alive() and dice(3) == 1 and ' ' .. V.Foe.make({ n = a.n or '?', f = a.f }, 'trade', 30, 'bust') or ''
    if K.try(4, 15) then return L('Вернули часть: ', 'You got a part back: ') .. K.gain(max(3, fl(((a.v or 50) or 20) * 0.35))) .. L('. И потеряли друга.', '. And lost a friend.') .. foe end
    return L('Суд присудил вам вывеску. Она висит в кухне.', 'The court awarded you the sign. It hangs in the kitchen.') .. foe end, { stress = 8 } } })
page('ve_big', {'Очередь до угла','A queue to the corner'}, {'«{s}» вдруг нужно всем. Очередь до угла, {n} не спит третий день и смеётся. Ваша доля теперь стоит {m}.','Suddenly everybody wants {s}. The queue reaches the corner, {n} has not slept for three days and keeps laughing. Your share is now worth {m}.'}, {
  { {'Продать долю на пике','Sell at the peak'}, function(p, a) local q = at(a); if not q then return {'Продавать уже нечего.','There is nothing to sell.'} end; local n = fl(q.v * 1.1); drop(a.i); return L('Покупатель торговался шёпотом. На руках ', 'The buyer bargained in a whisper. In hand: ') .. K.gain(n) .. '.' end, { mood = 20 } },
  { {'Открыть ещё три таких же','Open three more'}, function(p, a) local q = at(a); if q then if K.try(4, 25) then q.v = fl(q.v * 1.25); q.q = min(80, q.q + 6); return {'Все три пошли. В четвёртом городе вас встречали с оркестром.','All three took off. In the fourth town you were met by a band.'} end; q.v = fl(q.v * 0.8); q.q = max(5, q.q - 12) end; return {'Одно открыли напротив другого. Они разорили друг друга, но очень вежливо.','One was opened opposite the other. They ruined each other, but very politely.'} end },
  { {'Ничего не менять','Change nothing'}, {'Вы постояли в очереди сами. Приятно, когда выгоняют за то, что не там стоите.','You stood in the queue yourself. It is pleasant to be told off for standing in the wrong place.'}, { mood = 16 } } })
page('ve_more', {'Нужно ещё чуть-чуть','Just a little more'}, {'{n} говорит «чуть-чуть», а пальцами показывает много. Для «{s}» нужен новый станок: {m}.','{n} says "just a little" while the fingers show a lot. {s} needs a new machine: {m}.'}, {
  { {'Добавить денег','Add the money'}, function(p, a) local q = at(a); if not q then return {'Этой доли у вас уже нет.','You no longer hold that share.'} end; if K.need(p, (a.v or 50)) then return false end; p.cash = p.cash - (a.v or 50); q.p, q.v, q.q = q.p + (a.v or 50), q.v + fl((a.v or 50) * 0.95), min(80, q.q + 5); return {'Станок назвали вашим именем. Он гудит, но дружелюбно.','The machine was named after you. It hums, but in a friendly way.'} end },
  { {'Приехать и обойтись старым','Come and make the old one do'}, function(p, a) local q = at(a); if q and K.try(3, 25) then q.q = min(95, q.q + 5); return {'Вы починили его молотком и словом. Словом больше.','You mended it with a hammer and a word. Mostly the word.'} end; if q then q.q = max(5, q.q - 3) end; return {'Теперь у них два станка, и оба не работают.','Now they have two machines, and neither works.'} end, { energy = -15 } },
  { {'Отказать','Refuse'}, function(p, a) local q = at(a); if q then q.q = max(5, q.q - 6) end; return {'Станок не купили. Старый работает и жалуется.','The machine was not bought. The old one works and complains.'} end } })
page('ve_off', {'Пустой кабинет','An empty office'}, {'{n} не отвечает второй день. В кабинете «{s}» открыто окно, на столе недоеденная груша и билет на пароход. Порванный.','{n} has not answered for two days. At {s} the office window is open, and on the desk are a half-eaten pear and a steamer ticket. Torn up.'}, {
  { {'Поехать в порт','Go to the port'}, function(p, a) local q = at(a); if K.try(6, 25) then if q then q.q = min(95, q.q + 6) end; return {'{n} {сидел|сидела} на чемодане и не {смог|смогла} уплыть. Вернулись вместе, кассу пересчитали вслух.','{n} was sitting on a suitcase, unable to sail away. You came back together and counted the till aloud.'} end; if q then q.v = fl(q.v * 0.5) end; return {'Пароход уже гудел. Половина кассы помахала вам платком.','The steamer was already hooting. Half of the till waved you a handkerchief.'} end, { energy = -12 } },
  { {'Взять дело в свои руки','Take the firm into your own hands'}, function(p, a) local q = at(a); if q then q.v = fl(q.v * 0.75); q.pct = 100; if K.try(4, 25) then q.q = min(95, q.q + 12) else q.q = max(5, q.q - 10) end end; return {'Вы доели грушу и сели за стол. Теперь всё дело ваше, вместе с дырой в кассе.','You finished the pear and sat down at the desk. Now the whole firm is yours, hole in the till included.'} end, { stress = 8 } } })
page('ve_buy', {'Человек с портфелем','A man with a briefcase'}, {'Человек с портфелем хочет купить вашу долю в «{s}» за {m}. Он не моргает. Вообще.','A man with a briefcase wants to buy your share in {s} for {m}. He does not blink. At all.'}, {
  { {'Продать','Sell'}, function(p, a) if not at(a) then return {'Этой доли у вас уже нет.','You no longer hold that share.'} end; drop(a.i); return L('Он моргнул, когда отдавал. На руках ', 'He blinked as he paid. In hand: ') .. K.gain((a.v or 50)) .. '.' end, { mood = 12 } },
  { {'Торговаться, не моргая','Bargain without blinking'}, function(p, a) if not at(a) then return {'Этой доли у вас уже нет.','You no longer hold that share.'} end; if K.try(5, 20) then drop(a.i); return L('Он сдался на девятой минуте. На руках ', 'He gave in at the ninth minute. In hand: ') .. K.gain(fl((a.v or 50) * 1.3)) .. '.' end; return {'У вас потекли слёзы. Он ушёл и даже не оглянулся.','Your eyes watered. He left without looking back.'} end },
  { {'Не продавать','Do not sell'}, {'«Мы ещё встретимся», сказал он и застрял в двери с портфелем.','"We shall meet again," he said, and got stuck in the door with the briefcase.'}, { mood = 5 } } })

-- ================================================================ the accounts, twice a year
function S.step(q)
  q.t = q.t + 182
  -- a bad idea dies more often, but any idea can die
  if dice(1000) <= clamp(round(28 - (q.q - 50) * 0.7), 8, 60) then return 'bust' end
  local r = dice(100) + (q.q - 50) * 0.12
  local big = q.v > 1000000 and 0.25 or q.v > 100000 and 0.5 or 1 -- an elephant grows slower
  if r <= 38 then q.v = max(1, fl(q.v * 0.93)); return 'low', 0 end
  local d = round(q.v * (r <= 85 and 0.04 or 0.06) * big)
  q.dv = q.dv + d
  if r <= 85 then q.v = round(q.v * (1 + 0.03 * big)); return 'ok', d end
  if r <= 97 then q.v = round(q.v * (1 + 0.2 * big)); return 'good', d end
  q.v = round(q.v * (1 + 0.8 * big)); return 'big', d
end
local HINT = { { {'Вы всё проверили: цифры сходятся, и это пугает. Дело выглядит отлично.','You checked it all: the figures add up, which is frightening. It looks excellent.'}, {'Дело как дело: половина мечты, половина арифметики.','A business like any other: half dream, half arithmetic.'}, {'В смете дважды посчитан сторож и ни разу налоги. Пахнет бедой.','The estimate counts the watchman twice and the taxes never. It smells of trouble.'} }, {'Вы уснули на третьей странице. Цветок красивый.','You fell asleep on page three. The flower is pretty.'} }
local function who()
  local l = {}
  for _, c in ipairs(Know.contacts) do if (c.trust or 0) >= 36 and c.name ~= S.s.lastn then l[#l + 1] = c end end
  local c = l[1] and l[dice(#l)]; if not c then return end
  return c.name, c.fem, c.trust
end
local function week(p)
  local s = S.s; if not p.alive then return end
  for i = #s.l, 1, -1 do
    local q = s.l[i]
    if now() >= q.t then
      local k, d = S.step(q)
      if (d or 0) > 0 then p.cash = p.cash + d; V.log(L('Дело', 'Business'), S.title(q) .. L(': ваша доля прибыли ', ': your part of the profit ') .. V.dollars(d) .. '.') end
      if k == 'bust' then
        drop(i); V.log(L('Дело', 'Business'), S.title(q) .. L(': закрыто, вложено ', ': closed, invested ') .. V.dollars(q.p) .. '.')
        K.push('ve_bust', { n = q.n, f = q.f, v = q.p, s2 = S.title(q) })
      elseif k == 'big' then K.push('ve_big', { n = q.n, f = q.f, i = i, s2 = S.title(q), v = q.v, m = V.dollars(q.v) }) end
      break -- one set of accounts a week is enough
    end
  end
  if s.ask and now() >= s.ask.d and not Scene.q[1] then
    local a = s.ask; s.ask = nil
    K.push('ve_ask2', { n = a.n, f = a.f, v = (a.v or 50), m = V.dollars((a.v or 50)), w = a.w, q = a.q, s2 = T(a.seen == 1 and HINT[1][a.q >= 62 and 1 or a.q >= 38 and 2 or 3] or HINT[2]) }); return
  end
  if not K.free(18) or now() < (s.next or 90) or dice(3) > 1 then return end
  if #s.l > 0 and dice(2) == 1 then
    local i = dice(#s.l); local q = s.l[i]; local r = dice(10)
    if now() - q.d < 100 then return end
    local a = { n = q.n, f = q.f, i = i, s2 = S.title(q) }
    local k
    if r <= 5 and p.cash >= q.v * 0.4 then k, a.v = 've_more', max(5, fl(q.v * 0.3)) elseif r <= 7 and not q.kid then k = 've_off' else k, a.v = 've_buy', round(q.v * (1.05 + dice(35) / 100)) end
    if (a.v or 50) then a.m = V.dollars((a.v or 50)) end
    if K.push(k, a) then s.next = now() + 120 + dice(90) end
    return
  end
  if S.room() and p.cash >= 60 then
    local n, f, tr = who(); if not n then return end
    local v, w = K.part(0.2, 30, 40000), idea()
    if K.push('ve_ask', { n = n, f = f and true or false, v = v, m = V.dollars(v), w = w, s2 = T(WHAT[w][1]), q = 22 + dice(52) + fl((tr or 40) / 10) }) then s.lastn = n; s.next = now() + 90 + dice(90) end
  end
end
function S.heir() S.s = { l = S.s.l, next = now() + 120 } end
-- come and help: one's own craft is worth more than advice
function S.help(i)
  local q, p = S.s.l[i], V.person; if not q then return {'Этой доли у вас уже нет.','You no longer hold that share.'} end
  if (q.hd or -99) > now() - 28 then V.err = L('Вы недавно помогали. Дайте им ошибиться самим.', 'You helped not long ago. Let them make their own mistakes.'); return false end
  if p.energy < 25 then V.err = L('Не хватает бодрости.', 'Not enough energy.'); return false end
  if not V.Week.spend(180) then return false end
  App.tx(function() p.energy = p.energy - 16; q.hd = now(); local up = K.try(4, 25) and 3 or 1; q.q = min(80, q.q + up); V.err = up == 4 and L('Вы нашли ошибку в счёте и гвоздь в супе. Дело пошло лучше.', 'You found a mistake in the bill and a nail in the soup. Things are going better.') or L('Вы помогали три часа. Один час помогали вам.', 'You helped for three hours. For one of them they helped you.') end)
  return true
end
function S.sell(i)
  local q = S.s.l[i]; if not q then return {'Этой доли у вас уже нет.','You no longer hold that share.'} end
  return App.tx(function() local n = fl(q.v * 0.85); drop(i); V.person.cash = V.person.cash + n; V.log(L('Дело', 'Business'), S.title(q) .. L(': доля продана за ', ': the share was sold for ') .. V.dollars(n) .. '.'); V.err = L('Доля продана: ', 'The share is sold: ') .. V.dollars(n) .. '.'; return true end)
end
local function draw()
  V.header(L('Доли в чужих делах', 'Shares in other firms'), L('всего стоят ', 'worth in all ') .. V.money(S.worth()))
  local y = 78
  if #S.s.l == 0 then V.wrap(L('Пока ни одной. Друзья и знакомые с доверием от 36 сами придут с идеями, если у вас есть хоть немного денег. Чем лучше вы их знаете, тем честнее идеи. Богатых знакомых проще встретить в дорогом ресторане.', 'None yet. Friends and acquaintances with trust from 36 will come with ideas if you have at least a little money. The better you know them, the more honest the ideas. Rich acquaintances are met in an expensive restaurant.'), y + 8, 444, 26) end
  for i, q in ipairs(S.s.l) do
    V.card(8, y, 464, 134)
    V.bold(18, y + 6, S.title(q) .. ' · ' .. q.pct .. '%', 440, 20)
    V.text(18, y + 33, (q.n == S.title(q) and '' or q.n .. ' · ') .. L('вложено ', 'paid ') .. V.money(q.p) .. L(' · стоит ', ' · worth ') .. V.money(q.v), 440, 17)
    V.text(18, y + 56, L('прибыли получено ', 'profit received ') .. V.money(q.dv) .. L(' · отчёт через ', ' · accounts in ') .. max(0, q.t - now()) .. L(' дн.', ' d'), 440, 17)
    V.btn(16, y + 82, 220, 44, L('Помочь · 3 ч', 'Help · 3 h'), function() S.help(i) end)
    V.btn(244, y + 82, 220, 44, L('Продать · ', 'Sell · ') .. V.money(fl(q.v * 0.85)), function() V.confirm(L('Продать долю?', 'Sell the share?'), L('Срочно покупают со скидкой. Выгодное предложение иногда приходит само.', 'A quick sale comes with a discount. A good offer sometimes comes by itself.'), function() S.sell(i) end, L('Продать', 'Sell')) end)
    y = y + 142
  end
  V.bottom(V.go('deals'))
end
App.reg('stake', {
  reset = function() S.s = { l = {} } end, week_end = week,
  extra = function() return { s = S.s } end, setExtra = function(x) S.s = x.s or {}; S.s.l = S.s.l or {} end,
  deal_cards = function(cards) if V.person.cash >= 60 or #S.s.l > 0 then cards[#cards + 1] = { L('Доли в чужих делах', 'Shares in other firms') .. (#S.s.l > 0 and ': ' .. V.money(S.worth()) or ''), V.go('stakes') } end end,
  screens = { stakes = draw },
})
