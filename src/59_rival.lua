-- 59_rival.lua: every lawful business has a rival across the street. They share the buyers of the town: half each is even.
-- The share changes demand and price, so a firm left alone can lose money, and one who fights for it earns more than before
local V = App.V
local fl, min, max, round, clamp = App.math.fl, App.math.min, App.math.max, App.math.round, App.math.clamp
local L = V.L
local W, Law, Scene, Pol, Know, Biz = V.World, V.EduLaw, V.Scene, V.Politics, V.Know, V.Biz
local dice = Scene.dice
local function T(v) return L(v[1], v[2]) end
local function now() return V.elapsed or 0 end
local M = { r = {} }; V.Rival = M
-- r[firm id] = { n f name and sex, s strength 10..95, t temper 1..4, sh share of the market 5..95, m nil|'war'|'pact'|'gone', u until day,
-- k softened by kindness, l day of the last page, d day of the hero's last move, foe = the enemy for life, old generation, b our bonus share for weeks bw }
local TEMPER = { {'держит слово','keeps a promise'}, {'хитрый ум','a sly mind'}, {'любит деньги','loves money'}, {'лезет в драку','looks for a fight'} }
M.TEMPER = TEMPER
function M.firm(id) for _, f in ipairs(Biz.firms) do if f.id == id then return f end end end
function M.of(f) return f and M.r[f.id] end
-- what the place sells in a full week: all sums of the feud follow it
function M.turn(f) return max(120, Biz.weekNeed(f) * (f.sellPrice or 8)) end
local function sum(n) local s = n >= 10000 and 500 or n >= 1000 and 50 or n >= 100 and 10 or 5; return max(5, round(n / s) * s) end
local function purse(f) return max(0, f.cash) + max(0, V.person.cash) end
local function need(f, n) if purse(f) < n then V.err = L('Не хватает денег: нужно ', 'Not enough money: ') .. V.dollars(n); return true end end
local function fights(f) return f and not f.illegal and (f.cond or 0) > 0 and not f.conserved end
local function stat(i) return V.person.stats[i] or 5 end
local function try(i, base) return dice(100) <= clamp(base + stat(i) * 6, 8, 92) end
local function share(r, n) r.sh = clamp(r.sh + n, 5, 95); return L(' Ваша доля ', ' Your share ') .. (n > 0 and '+' or '') .. n .. '%.' end
local function strong(r, n) r.s = clamp(r.s + n, 5, 95) end
local function word(r) return r.s >= 75 and L('богат и спокоен', 'rich and calm') or r.s >= 50 and L('стоит крепко', 'stands firm') or r.s >= 28 and L('считает каждую монету', 'counts every coin') or L('едва держится', 'barely holds on') end
M.word = word
function M.make(f, old)
  local e = V.Foe.e
  local r
  if e and e.p == 'trade' and not e.st and not e.riv then
    e.riv = f.id; r = { n = e.n, f = e.f, t = 4, s = 60 + dice(15), foe = true }
  else local n, fem = V.Foe.somebody(nil, dice(2) == 1); r = { n = n, f = fem and true or false, t = dice(4), s = clamp(26 + dice(30) + (old or 0) * 8, 20, 85) } end
  r.sh, r.l, r.d, r.old = 50, now(), -99, old or 0
  M.r[f.id] = r
  return r
end
-- ---------------------------------------------------------------- the money: called for every lawful firm each week
-- demand multiplier, price multiplier
function M.mult(f)
  local r = M.r[f.id]
  if not r then return 1, 1 end -- the first weeks: everybody comes to have a look
  if r.m == 'gone' then return 1, 1.06 end
  local x = r.sh
  local dem = min(1.1, 0.36 + 0.0106 * x)
  local pr = 0.71 + 0.0033 * x
  if r.m == 'war' then pr = pr * 0.88 elseif r.m == 'pact' then pr = pr * 1.1 end
  local k = f.fmt == 1 and 0.5 or f.fmt == 5 and 0.85 or 1 -- a stall lives by its owner's voice, a plant sells to the whole country
  return 1 - (1 - dem) * k, 1 - (1 - pr) * k
end
-- where the share is drifting
function M.pull(f, r)
  local a = 44 + (54 - r.s) * 0.6 + ((f.cond or 5) - 8) * 3 + (f.hasManager and ({ 0, 5, 10 })[f.mgrTier or 1] or 4) + (f.priceMode == 1 and 14 or f.priceMode == 3 and -14 or 0)
  if r.m == 'war' then a = a + (r.mine and 20 or -14) end
  if r.bw and r.bw > 0 then a = a + (r.b or 0) end
  return clamp(a, 5, 95)
end
local function open(f) return { n = M.r[f.id].n, f = M.r[f.id].f, c = f.cid, id = f.id, m = f.name } end
local function both(a) local f = M.firm(a.id); return f, f and M.r[f.id] end
local function gone(f, r, weeks) r.m, r.u = 'gone', now() + weeks * 7; r.sh = 80; local e = V.Foe.e; if r.foe and e and not e.st then e.h = min(100, e.h + 15); e.riv = nil end end
-- ---------------------------------------------------------------- pages: opt = label, function(f, r) -> text
local function page(key, t, x, opts, must) -- must: comes even with events switched off
  local o = {}
  for i, q in ipairs(opts) do o[i] = { q[1], function(p, a) local f, r = both(a); if not f or not r then return L('Дела этого больше нет.', 'That business is no more.') end; local s = q[2](f, r, p, a); if s == false then return false end; return Scene.say(s, a) end } end
  Scene.add({ [key] = { quiet = true, must = must, t = t, x = x, o = o } })
end
local function S(ru, en) return { ru, en } end
local function plus(v, tail) return { v[1] .. tail, v[2] .. tail } end
page('rv_new', {'Напротив','Across the street'}, {'Напротив вашего дела сняли леса. Вывеска вдвое больше вашей, хозяина зовут {n}. В витрине то же, что у вас, и кот.','The scaffolding opposite your business is down. The sign is twice the size of yours; the owner is called {n}. The window shows the same as yours, plus a cat.'}, {
  { {'Зайти и познакомиться','Go in and say hello'}, function(f, r) r.k = (r.k or 0) + 1; Know.addContact(r.n, L('соперник по делу', 'business rival'), f.cid, 18); return S('{n} {угостил|угостила} чаем и {спросил|спросила} о ценах. Вы ответили про погоду. Расстались почти друзьями.', '{n} gave you tea and asked about prices. You answered about the weather. You parted almost friends.') end },
  { {'Переписать все цены','Copy down all the prices'}, function(f, r) if try(4, 25) then return plus(S('Цены у вас в кармане. Кот видел и промолчал.', 'You have the prices in your pocket. The cat saw it and said nothing.'), share(r, 6)) end; return plus(S('{n} {поймал|поймала} вас с карандашом и {продиктовал|продиктовала} цены, все неверные.', '{n} caught you with the pencil and dictated the prices, all of them wrong.'), share(r, -3)) end },
  { {'Заказать вывеску побольше','Order a bigger sign'}, function(f, r) local n = sum(M.turn(f) * 0.15); if need(f, n) then return false end; Biz.payFrom(f, n); return plus(S('Теперь ваша больше. Солнце в его окна больше не заглядывает.', 'Yours is bigger now. The sun no longer looks into the windows opposite.'), ' -' .. V.dollars(n) .. '.' .. share(r, 8)) end } })
page('rv_price', {'Цены вниз','Prices go down'}, {'{n} {повесил|повесила} плакат «Дешевле, чем напротив». Напротив это вы. К обеду ваш зал пуст.','{n} has put up a poster: "Cheaper than across the street". Across the street is you. By noon your place is empty.'}, {
  { {'Сбить цену ещё ниже','Go lower still'}, function(f, r) r.m, r.u, r.mine = 'war', now() + 56, true; strong(r, -6); return S('Началась война цен на восемь недель. Вы продаёте почти даром, но и {он|она} тоже.', 'A price war has begun, eight weeks of it. You sell almost for nothing, and so does {n}.') end },
  { {'Держать цену и мыть полы','Keep the price and scrub the floor'}, function(f, r) local good = (f.cond or 5) >= 7; return plus(good and S('У вас чисто и не скрипит. Половина ушедших вернулась и извинилась.', 'Your place is clean and nothing squeaks. Half of those who left came back and apologised.') or S('Полы вы вымыли, а под ними дыры. Покупатель не слепой.', 'You washed the floors, and under them there were holes. Buyers are not blind.'), share(r, good and -3 or -14)) end },
  { {'Повесить рядом: «Зато у нас не тухлое»','Hang beside it: "Ours is fresh, though"'}, function(f, r) if try(5, 12) then Pol.addFame(f.cid, 3); return plus(S('Город смеётся неделю. {n} {снял|сняла} плакат ночью, лично.', 'The town laughs for a week. {n} took the poster down at night, in person.'), share(r, 8)) end; Pol.addFame(f.cid, -3); return plus(S('Город понял так, что тухлое бывает. И стал нюхать у вас.', 'The town concluded that stale goods do happen, and began sniffing at yours.'), share(r, -10)) end } })
page('rv_poach', {'Мастера сманивают','Your foreman is being tempted'}, {'Лучший ваш работник мнёт шапку. {n} {предложил|предложила} {v} двойное жалованье и стул со спинкой.','Your best worker is crumpling his cap. {n} has offered him double pay and a chair with a back.'}, {
  { {'Заплатить столько же и купить стул','Match it and buy the chair'}, function(f, r) local n = sum(M.turn(f) * 0.25); if need(f, n) then return false end; Biz.payFrom(f, n); return S('Стул дубовый. Он на нём не сидит, но всем показывает. Вы потратили ' .. V.dollars(n) .. '.', 'An oak chair. He never sits on it but shows it to everybody. You spent ' .. V.dollars(n) .. '.') end },
  { {'Напомнить, как вы начинали вместе','Recall how you started together'}, function(f, r) if try(5, 20) then return plus(S('Он остался и назавтра привёл брата.', 'He stayed, and the next day brought his brother.'), share(r, 4)) end; r.b, r.bw = -12, 12; return plus(S('Он всплакнул и ушёл. Секрет вашей краски ушёл с ним.', 'He shed a tear and left. The secret of your paint left with him.'), share(r, -8)) end },
  { {'Отпустить и подослать с ним слух','Let him go, with a rumour in his pocket'}, function(f, r) if try(4, 15) then strong(r, -10); return plus(S('Он рассказал, что у вас переходят на картон. {n} срочно {закупил|закупила} картон. Вагон.', 'He told them you were going over to cardboard. {n} urgently bought cardboard. A wagon of it.'), share(r, 5)) end; return plus(S('Слух он забыл по дороге, а рецепт вспомнил.', 'He forgot the rumour on the way but remembered the recipe.'), share(r, -9)) end } })
page('rv_pact', {'Чай вдвоём','Tea for two'}, {'{n} зовёт в задний зал и закрывает ставни. «Мы душим друг друга. Давайте держать одну цену, повыше. Никто не узнает, кроме кота».','{n} invites you to the back room and closes the shutters. "We are choking each other. Let us keep one price, a higher one. Nobody will know but the cat."'}, {
  { {'По рукам','Shake on it'}, function(f, r) r.m, r.u = 'pact', now() + 364; return S('Цены выросли у обоих в один день. Закон называет это сговором, а вы называете это чаем.', 'Both prices rose on the same day. The law calls it collusion; you call it tea.') end },
  { {'Отказаться','Refuse'}, function(f, r) Pol.addFame(f.cid, 2); return S('«Зря», {сказал|сказала} {n} и {допил|допила} ваш чай тоже.', '"A pity," said {n}, and drank your tea as well.') end },
  { {'Согласиться и обмануть','Agree and cheat'}, function(f, r) if try(4, 20) then strong(r, -8); return plus(S('{n} {поднял|подняла} цену, а вы нет. Неделю к вам стояла очередь.', '{n} raised the price and you did not. For a week there was a queue at your door.'), share(r, 14)) end; strong(r, 5); return plus(S('Обманули оба. В один день, в одинаковых плакатах.', 'You both cheated, on the same day, with the same posters.'), share(r, -4)) end } })
page('rv_order', {'Большой заказ','A big order'}, {'Городу нужна партия на весь год. Бумаги подали двое: вы и {n}. Конверты вскроют завтра, секретарь сегодня в буфете.','The town wants a supply for the whole year. Two have applied: you and {n}. The envelopes are opened tomorrow; the secretary is in the buffet today.'}, {
  { {'Назвать честную цену','Name an honest price'}, function(f, r) if dice(100) <= clamp(r.sh + stat(4) * 3 - 10, 10, 90) then f.deal = { m = 1.3, w = 26 }; return plus(S('Выиграли! Полгода продажи выше на треть.', 'You won! Sales are a third higher for half a year.'), share(r, 6)) end; strong(r, 6); return plus(S('{n} {дал|дала} на копейку меньше. Ровно на копейку.', '{n} bid one cent less. Exactly one cent.'), share(r, -5)) end },
  { {'Угостить секретаря','Treat the secretary'}, function(f, r) local n = sum(M.turn(f) * 0.2); if need(f, n) then return false end; Biz.payFrom(f, n); if dice(100) <= 72 then f.deal = { m = 1.3, w = 26 }; return S('Заказ ваш. Секретарь впервые поел дважды в день. Вы потратили ' .. V.dollars(n) .. '.', 'The order is yours. The secretary has eaten twice in a day for the first time. You spent ' .. V.dollars(n) .. '.') end; Law.openCase(f.cid, L('Взятка', 'Bribery'), sum(M.turn(f) * 0.4), 14, 3); return S('Секретарь поел и написал, кто платил. Будет суд.', 'The secretary ate and wrote down who had paid. There will be a trial.') end },
  { {'Отдать заказ без боя','Leave the order to the other'}, function(f, r) r.k = (r.k or 0) + 1; strong(r, 8); return S('{n} {прислал|прислала} записку «Спасибо» и бублик.', '{n} sent a note saying "Thank you" and a bagel.') end } })
page('rv_dirt', {'Проверка по письму','An inspection, by letter'}, {'Пришли два инспектора с письмом без подписи. Почерк вы узнали: та же рука пишет ценники напротив.','Two inspectors came with an unsigned letter. You know the hand: it writes the price tags across the street.'}, {
  { {'Показать всё как есть','Show everything as it is'}, function(f, r) if (f.cond or 5) >= 6 then Pol.addFame(f.cid, 3); return plus(S('Нашли один гвоздь не по уставу. Зато теперь у вас бумага с печатью, и она в витрине.', 'They found one nail against regulations. But now you have a paper with a seal, and it is in the window.'), share(r, 6)) end; local n = sum(M.turn(f) * 0.3); Biz.payFrom(f, n); return plus(S('Нашли много. Штраф ' .. V.dollars(n) .. '.', 'They found plenty. The fine is ' .. V.dollars(n) .. '.'), share(r, -8)) end },
  { {'Написать такое же письмо','Write a letter just like it'}, function(f, r) if try(4, 22) then strong(r, -14); return S('Инспекторы перешли улицу и пробыли там до вечера. Вышли сытые и строгие.', 'The inspectors crossed the street and stayed till evening. They came out fed and stern.') end; Pol.addFame(f.cid, -4); return plus(S('Вы забыли сменить почерк. Теперь над двумя письмами смеются оба инспектора.', 'You forgot to disguise your hand. Now both inspectors laugh at both letters.'), share(r, -4)) end },
  { {'Пойти и спросить прямо','Go over and ask outright'}, function(f, r) if r.t == 1 or try(5, 10) then r.k = (r.k or 0) + 1; return S('«Я», {сказал|сказала} {n}. «Стыдно. Год плохой». Больше писем не было.', '"It was me," said {n}. "I am ashamed. A bad year." There were no more letters.') end; return plus(S('«Докажите», {сказал|сказала} {n} и {поправил|поправила} ценник.', '"Prove it," said {n}, and straightened a price tag.'), share(r, -2)) end } })
page('rv_buy', {'Предложение','An offer'}, {'{n} кладёт на стол чек: {m}. «За всё. С вывеской и котом. Вы устали, это видно».','{n} lays a cheque on your table: {m}. "For everything, sign and all. You are tired, one can see it."'}, {
  { {'Продать и уйти красиво','Sell and leave in style'}, function(f, r, p, a) for i, q in ipairs(Biz.firms) do if q == f then table.remove(Biz.firms, i); break end end; Biz.selIdx = 1; p.cash = p.cash + a.sum + max(0, f.cash); M.r[f.id] = nil; V.Past.add(L('Продано дело: ', 'Sold a business: ') .. f.name .. ', ' .. V.dollars(a.sum) .. '.'); return S('Вы получили ' .. V.dollars(a.sum) .. ' и кассу. Вывеску сняли через час, и стена под ней оказалась другого цвета.', 'You got ' .. V.dollars(a.sum) .. ' and the till. The sign came down in an hour; the wall beneath was another colour.') end },
  { {'Порвать чек','Tear up the cheque'}, function(f, r) strong(r, -2); return plus(S('{n} {собрал|собрала} обрывки: чековая бумага нынче дорогая. Ваши люди видели всё и разнесли по городу.', '{n} gathered the scraps: cheque paper is dear these days. Your people saw it all and told the town.'), share(r, 5)) end },
  { {'Оставить чек как закладку','Keep the cheque as a bookmark'}, function(f, r) return S('Книга попалась интересная. Про торговлю.', 'It turned out to be a good book. About trade.') end } })
page('rv_fire', {'Огонь напротив','Fire across the street'}, {'Ночью у соперника загорелся склад. {n} таскает вёдра {один|одна}. Ваш насос стоит у вашей стены, сухой и новый.','At night your rival\'s store caught fire. {n} is carrying buckets alone. Your pump stands by your wall, dry and new.'}, {
  { {'Бежать с насосом','Run with the pump'}, function(f, r, p) p.energy = max(0, p.energy - 20); r.k = (r.k or 0) + 3; strong(r, -5); Pol.addFame(f.cid, 8); return S('Склад отстояли. {n} долго {молчал|молчала}, потом {подарил|подарила} вам кота.', 'You saved the store. {n} was silent for a long time and then gave you the cat.') end },
  { {'Беречь свою стену','Guard your own wall'}, function(f, r) strong(r, -22); return plus(S('Ваша стена цела. Половина товара напротив сгорела, и покупатели пошли к вам, глядя в сторону.', 'Your wall is safe. Half the goods opposite burned, and buyers came to you, looking away.'), share(r, 10)) end },
  { {'Продать {v} воду','Sell water'}, function(f, r) local n = sum(M.turn(f) * 0.2); f.cash = f.cash + n; strong(r, -15); r.k = -3; Pol.addFame(f.cid, -15); return S('Касса +' .. V.dollars(n) .. '. В городе это запомнят дольше, чем пожар.', 'The till +' .. V.dollars(n) .. '. The town will remember it longer than the fire.') end } })
page('rv_fall', {'Ключи на столе','Keys on the table'}, {'{n} {пришёл|пришла} без шляпы и {положил|положила} ключи. «Банк забирает в пятницу. Лучше вы, чем банк».','{n} came without a hat and put down the keys. "The bank takes it on Friday. Better you than the bank."'}, {
  { {'Взять к себе управляющим','Take {n} on as a manager'}, function(f, r) gone(f, r, 150); f.hasManager, f.mgrTier, f.mgrName, f.mgrPay = true, max(2, f.mgrTier or 0), r.n, round((Biz.size(f) ^ 0.6) * 40); Pol.addFame(f.cid, 6); return S('Теперь {n} ведёт ваше дело и знает все ваши слабые места. {Он|Она} же их и нашёл{|а}.', 'Now {n} runs your business and knows all its weak spots, having found them in the first place.') end },
  { {'Выкупить станки за гроши','Buy the fittings for a song'}, function(f, r) local n = sum(M.turn(f) * 0.5); if need(f, n) then return false end; Biz.payFrom(f, n); f.cond = 10; gone(f, r, 130); return S('Ваше дело стало как новое за ' .. V.dollars(n) .. '. На одной полке нацарапано имя, вы не стали стирать.', 'Your place is as good as new for ' .. V.dollars(n) .. '. A name is scratched on one shelf; you did not rub it out.') end },
  { {'Дать в долг до весны','Lend until spring'}, function(f, r) local n = sum(M.turn(f) * 0.8); if need(f, n) then return false end; Biz.payFrom(f, n); r.k = (r.k or 0) + 4; r.s = 35; r.owe, r.due = round(n * 1.2), now() + 180; Pol.addFame(f.cid, 10); return S('Вы дали ' .. V.dollars(n) .. '. Улица решила, что вы святой или не умеете считать.', 'You lent ' .. V.dollars(n) .. '. The street decided you were either a saint or bad at sums.') end } })
page('rv_back', {'Долг весной','The debt in spring'}, {'Срок прошёл. {n} стоит на пороге вашего дела.','The time is up. {n} stands in your doorway.'}, {
  { {'Открыть дверь','Open the door'}, function(f, r) local n = r.owe or 0; r.owe, r.due = nil, nil; if r.t ~= 2 or dice(3) == 1 then f.cash = f.cash + n; return S('{n} {отсчитал|отсчитала} ' .. V.dollars(n) .. ', с процентом, и ещё пирог. Касса пополнилась.', '{n} counted out ' .. V.dollars(n) .. ', interest included, and a pie on top. The till is fuller.') end; return plus(S('«Денег нет, но у меня новая вывеска! Видели?» Видели. На ваши.', '"No money, but I have a new sign! Seen it?" You have. It was bought with yours.'), share(r, -6)) end } }, true)
-- which page may come now
local function ready(f, r)
  local l = {}
  if r.m == 'gone' then return end
  if r.owe and now() >= r.due then return 'rv_back' end
  if r.s <= 12 then return 'rv_fall' end
  if r.m ~= 'war' then l[1] = 'rv_price'; if r.t == 4 then l[2] = 'rv_price' end end
  l[#l + 1] = 'rv_poach'; l[#l + 1] = 'rv_order'
  if (r.k or 0) < 2 and r.t ~= 1 then l[#l + 1] = 'rv_dirt' end
  if not r.m and (r.t ~= 4) then l[#l + 1] = 'rv_pact' end
  if r.s >= 60 and r.sh < 45 and f.acqK == 0 then l[#l + 1] = 'rv_buy' end
  if dice(4) == 1 then l[#l + 1] = 'rv_fire' end
  for i = #l, 1, -1 do if l[i] == r.last then table.remove(l, i) end end
  return l[dice(#l)]
end
local function say(f, ru, en) V.log(L('Соперник', 'The rival'), f.name .. ': ' .. Scene.say({ ru, en }, open(f))) end
local function week(p, led)
  if not p.alive then return end
  local quiet = M.last and now() - M.last < 28
  for id in pairs(M.r) do local f = M.firm(id); if not f or (f.cond or 0) <= 0 then if M.r[id].foe and V.Foe.e then V.Foe.e.riv = nil end; M.r[id] = nil end end
  for _, f in ipairs(Biz.firms) do if fights(f) then
    local r = M.r[f.id]
    f.age = (f.age or 0) + 1
    if not r then
      if f.age >= 8 then M.make(f); if not quiet and not Scene.q[1] and Scene.push('rv_new', open(f)) then M.last = now(); quiet = true end end
    elseif r.m == 'gone' then
      if now() >= r.u then local n = (r.old or 0) + 1; r = M.make(f, n); if not quiet and not Scene.q[1] and Scene.push('rv_new', open(f)) then M.last = now(); quiet = true end end
    else
      if r.bw then r.bw = r.bw - 1; if r.bw <= 0 then r.b, r.bw = nil, nil end end
      local to = M.pull(f, r)
      r.sh = clamp(r.sh + clamp((to - r.sh) * 0.12, -4, 4) + dice(5) - 3, 5, 95)
      -- the winner grows rich, the loser thins out; hunger makes everyone clever again
      r.s = clamp(r.s + (50 - r.sh) * 0.012 + (r.m == 'war' and -0.9 or 0) + (r.s < 45 and 0.3 or r.s < 64 and 0.16 or r.s > 78 and -0.12 or 0), 5, 95)
      if r.m == 'war' and now() >= r.u then r.m, r.mine = nil, nil; say(f, 'война цен кончилась. Оба выдохнули и посчитали убытки.', 'the price war is over. Both sides breathed out and counted their losses.') end
      if r.m == 'pact' then
        if dice(1000) <= 11 then r.m = nil; r.sh = clamp(r.sh - 4, 5, 95); Law.openCase(f.cid, L('Сговор о ценах', 'Price fixing'), sum(M.turn(f) * 0.9), 10, 3); say(f, 'о сговоре узнали. Кот молчал, заговорил бухгалтер.', 'the pact came out. The cat kept quiet; the bookkeeper did not.')
        elseif r.t == 2 and dice(100) <= 2 then r.m = nil; r.sh = clamp(r.sh - 12, 5, 95); say(f, '{n} тайком {сбросил|сбросила} цену. Вот и весь сговор.', '{n} quietly cut the price. So much for the pact.')
        elseif now() >= r.u then r.m = nil; say(f, 'срок уговора вышел, цены снова у каждого свои.', 'the agreement has run out; each sets his own prices again.') end
      end
      if not quiet and not Scene.q[1] and now() - (r.l or 0) > (r.s <= 12 and 14 or 84) and dice(5) == 1 then
        local k = ready(f, r)
        if k then local a = open(f); if k == 'rv_buy' then a.sum = sum(M.value(f) * (0.8 + r.s / 200)); a.m = V.dollars(a.sum) end
          if Scene.push(k, a) then r.l, r.last, M.last = now(), k, now(); quiet = true end end
      end
    end
  end end
end
function M.value(f) local d = Biz.FORMATS[f.fmt]; return d[4] * (f.cond or 5) / 10 * (0.6 + 0.2 * (f.level or 1)) + (f.stock or 0) * (f.unitCost or 0) end
-- ---------------------------------------------------------------- the hero's moves, one in two weeks
M.DO = {
  { {'Реклама по всему городу','Advertise all over town'}, function(f) return sum(M.turn(f) * 0.2) end, function() return 100 end,
    function(f, r) r.b, r.bw = 10, 10; return S('На каждом столбе ваше имя. Столбы довольны.', 'Your name is on every post. The posts are pleased.'), share(r, 7) end },
  { {'Война цен на 8 недель','A price war, 8 weeks'}, function() return 0 end, function() return 100 end,
    function(f, r) r.m, r.u, r.mine = 'war', now() + 56, true; return S('Вы уронили цены. Прибыли почти не будет, но и {n} теряет каждый день.', 'You dropped your prices. There will be hardly any profit, but {n} bleeds every day too.'), '' end, function(r) return r.m ~= 'war' end },
  { {'Переманить мастера','Poach the foreman'}, function(f) return sum(M.turn(f) * 0.3) end, function() return clamp(20 + stat(5) * 6, 8, 90) end,
    function(f, r) strong(r, -13); r.b, r.bw = 8, 16; return S('Мастер перешёл улицу со своим молотком. {n} {смотрел|смотрела} из окна.', 'The foreman crossed the street with his hammer. {n} watched from the window.'), share(r, 6) end,
    function(f, r) return S('Мастер взял задаток и купил на него велосипед. Ездит мимо вас на работу, туда.', 'The foreman took the advance and bought a bicycle. He rides past you to work, over there.'), '' end },
  { {'Пустить слух','Start a rumour'}, function() return 0 end, function() return clamp(16 + stat(4) * 6, 8, 88) end,
    function(f, r) strong(r, -8); r.k = (r.k or 0) - 1; return S('К вечеру город знал, что у {g} в муке мыши. К утру мыши носили фамилию {g}.', 'By evening the town knew there were mice in the flour opposite. By morning the mice had {n}\'s surname.'), share(r, 8) end,
    function(f, r) Pol.addFame(f.cid, -5); r.k = (r.k or 0) - 1; return S('Слух обошёл город и вернулся с вашим именем. Мыши теперь у вас.', 'The rumour went round the town and came back with your name on it. The mice are yours now.'), share(r, -7) end },
  { {'Предложить одну цену на двоих','Offer one price for both'}, function() return 0 end, function(f, r) return clamp(18 + stat(5) * 5 + (r.k or 0) * 8 + (r.t == 3 and 18 or r.t == 4 and -20 or 0), 4, 92) end,
    function(f, r) r.m, r.u, r.mine = 'pact', now() + 364, nil; return S('{n} {закрыл|закрыла} ставни и {пожал|пожала} вам руку. Год вы берёте дороже. Если узнают, будет суд.', '{n} closed the shutters and shook your hand. For a year you charge more. If it comes out, there will be a trial.'), '' end,
    function(f, r) return S('«Я подумаю», {сказал|сказала} {n} и {подумал|подумала} вслух, при покупателях.', '"I will think about it," said {n}, and thought aloud, in front of the customers.'), share(r, -2) end, function(r) return not r.m end },
}
function M.act(f, i)
  local r, d = M.of(f), M.DO[i]
  if not r or not d or r.m == 'gone' or now() - (r.d or -99) < 14 then return false end
  local ok = d[6] or d[5]; if i == 2 then ok = d[5] end
  if (i == 2 or i == 5) and ok and not ok(r) then V.err = L('Сейчас это невозможно.', 'Not possible now.'); return false end
  local n = d[2](f)
  if need(f, n) or not V.Week.spend(90) then return false end
  return App.tx(function()
    r.d = now(); Biz.payFrom(f, n)
    local t, tail; if dice(100) <= d[3](f, r) then t, tail = d[4](f, r) else t, tail = d[5](f, r) end
    M.say = Scene.say(t, open(f)) .. (tail or ''); V.log(L('Соперник', 'The rival'), T(d[1]) .. '. ' .. M.say)
    return true
  end)
end
-- the hero names the sum, the rival answers with the face
function M.ask(f) local r = M.of(f); return M.turn(f) * (2.5 + r.s / 10) * ({ 1, 1.25, 0.95, 1.2 })[r.t] * max(0.7, 1 - 0.06 * (r.k or 0)) end
function M.bid(f, n)
  local r, p = M.of(f), V.person
  if not r or r.m == 'gone' or now() - (r.d or -99) < 14 then return false end
  if n <= 0 or need(f, n) or not V.Week.spend(60) then return false end
  return App.tx(function()
    r.d = now(); local q = n / M.ask(f); local a = open(f)
    if r.foe then M.say = Scene.say(S('«Вам? Лучше сожгу», {сказал|сказала} {n} и {достал|достала} спички. Спички отсырели.', '"To you? I would rather burn it," said {n} and took out the matches. The matches were damp.'), a); return true end
    if q >= 1 then
      Biz.payFrom(f, n); gone(f, r, 130 + dice(80)); Pol.addFame(f.cid, 4)
      M.say = Scene.say(S('{n} {поставил|поставила} подпись и {унёс|унесла} кота. Улица ваша: года на три, пока не придёт кто-то новый.', '{n} signed and took the cat. The street is yours, for three years or so, until somebody new arrives.'), a)
      V.Past.add(L('Выкуплен соперник: ', 'Bought out a rival: ') .. r.n .. ', ' .. V.dollars(n) .. '.')
    elseif q >= 0.75 then M.say = Scene.say(S('{n} долго смотрит на цифру. «Ещё немного, и я начну собирать вещи».', '{n} looks at the figure for a long time. "A little more and I shall start packing."'), a)
    elseif q >= 0.4 then M.say = Scene.say(S('«Это за витрину? Витрина продаётся отдельно».', '"Is that for the window? The window is sold separately."'), a)
    else r.k = (r.k or 0) - 1; M.say = Scene.say(S('{n} смеётся так, что приходит кот посмотреть.', '{n} laughs so hard that the cat comes to see.'), a) end
    V.log(L('Соперник', 'The rival'), V.dollars(n) .. '. ' .. M.say)
    return true
  end)
end
-- ---------------------------------------------------------------- the screen
local function draw()
  local f = Biz.firms[clamp(Biz.selIdx, 1, max(1, #Biz.firms))]; local r = M.of(f)
  if not f then V.screen = 'business'; return end
  V.header(L('Соперник', 'The rival'), f.name)
  if not r or r.m == 'gone' then V.wrap(r and L('Улица ваша. Цены можно держать выше, но пустое место долго не пустует.', 'The street is yours. Prices may stay higher, but an empty place does not stay empty for long.') or L('Пока вы здесь одни. Надолго ли?', 'You are alone here for now. For how long?'), 84, 444, 27); if M.say then V.wrap(M.say, 200, 444, 24, 6) end; V.bottom(function() M.say = nil; V.screen = 'business' end); return end
  V.card(8, 68, 116, 124); V.Face.who(13, 74, 1.06, { name = r.n, cid = f.cid, fem = r.f })
  V.bold(136, 74, r.n, 330, 22); V.text(136, 102, (r.foe and L('ваш враг', 'your enemy') or T(TEMPER[r.t])) .. ', ' .. word(r), 332, 17)
  V.text(136, 128, r.m == 'war' and L('Идёт война цен', 'A price war is on') or r.m == 'pact' and L('Тайный уговор о цене', 'A secret price agreement') or L('Торгует как обычно', 'Trading as usual'), 332, 17)
  V.text(136, 152, L('Ваша доля рынка ', 'Your share of the market ') .. round(r.sh) .. '%', 332, 18)
  V.box(136, 176, 330, 14); V.ink(138, 178, fl(326 * r.sh / 100), 10)
  local dem, pr = M.mult(f)
  local y = V.wrap(M.say or L('Покупателей ', 'Buyers: ') .. round(dem * 100) .. L('% от полного зала, цена ', '% of a full house, the price ') .. round(pr * 100) .. L('%. Долю тянут состояние дела, цена, управляющий и сила соперника.', '%. The share follows the state of the place, the price, the manager and the rival\'s strength.'), 202, 444, 22, 4) + 6
  y = max(y, 296)
  local left = 14 - (now() - (r.d or -99))
  if left > 0 then V.wrap(L('Следующий ход через дней: ', 'Your next move in days: ') .. left, y, 444, 23); V.bottom(function() M.say = nil; V.screen = 'business' end); return end
  for i, d in ipairs(M.DO) do
    local n, o = d[2](f), d[3](f, r)
    V.btn(8, y, 464, 48, '', function() M.act(f, i) end)
    V.bold(18, y + 4, T(d[1]), 440, 18); V.text(18, y + 25, (n > 0 and V.dollars(n) or L('без денег', 'no money')) .. ' · ' .. (o >= 100 and L('наверняка', 'for sure') or L('удача ', 'odds ') .. o .. '%') .. L(' · 1,5 часа', ' · 1.5 hours'), 440, 16); y = y + 53
  end
  M.sum = M.sum or sum(M.turn(f) * 2)
  V.text(16, y + 2, L('Выкупить дело соперника. Ваша цена: ', 'Buy the rival out. Your price: ') .. V.dollars(M.sum), 448, 17); y = y + 26
  local st = sum(M.turn(f) * 0.5)
  V.btn(8, y, 110, 44, '-' .. V.money(st), function() M.sum = max(5, M.sum - st) end); V.btn(124, y, 110, 44, '+' .. V.money(st), function() M.sum = M.sum + st end)
  V.btn(240, y, 232, 44, L('Предложить', 'Offer'), function() M.bid(f, M.sum) end)
  V.bottom(function() M.say = nil; V.screen = 'business' end)
end
function M.show() M.say, M.sum = nil, nil; V.screen = 'rival' end
function M.button(f) -- on the business screen
  local r = M.of(f); if f.illegal then return L('Соперников нет', 'No rivals') end
  return r and r.m ~= 'gone' and L('Соперник напротив: ваша доля ', 'The rival across the street: your share ') .. round(r.sh) .. '%' or L('Соперников пока нет', 'No rivals yet')
end
App.reg('rival', { reset = function() M.r, M.last, M.say, M.sum = {}, nil, nil, nil end, week_end = week,
  extra = function() local o = {}; for id, r in pairs(M.r) do r.id = id; o[#o + 1] = r end; table.sort(o, function(a, b) return a.id < b.id end); return { r = o, l = M.last } end,
  setExtra = function(x) M.r = {}; for _, r in ipairs(x.r or {}) do M.r[r.id] = r end; M.last, M.say, M.sum = x.l, nil, nil end,
  screens = { rival = draw } })
