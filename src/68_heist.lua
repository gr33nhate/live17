-- 68_heist.lua: the heist of the century. A target, a crew of four, weeks of watching, a plan for every obstacle, one night in three acts,
-- and then the hardest part: to share. The player names what the crew gets, and the crew remembers
local V = App.V
local fl, min, max, round, clamp = App.math.fl, App.math.min, App.math.max, App.math.round, App.math.clamp
local L = V.L
local W, Law, Scene, Pol, Hero, K, O = V.World, V.EduLaw, V.Scene, V.Politics, V.Hero, V.Tale, V.Odds
local dice, page = Scene.dice, K.page
local function T(v) return L(v[1], v[2]) end
local function now() return V.elapsed or 0 end
-- s: open = the door to such work is known, k target, cid, crew = { [role] = { n, f, s skill, q quirk } }, cut the crew's share of a hundred, sc scouted 0..100,
-- plan = { way for each act }, act 1..3, al alarm, won acts done well, loot, last the day of the last one, due what comes later { k, d, n, f }
local M = { s = { crew = {}, plan = {} } }; V.Heist = M
local ROLE = { {'Взломщик','The safe-cracker'}, {'Болтун','The talker'}, {'Силач','The muscle'}, {'Водитель','The driver'} }
local QUIRK = {
  { {'насвистывает, когда страшно','whistles when scared'} }, { {'боится темноты','is afraid of the dark'} }, { {'всегда с бутербродом','never without a sandwich'} }, { {'верит снам','believes in dreams'} },
  { {'икает от волнения','gets the hiccups'} }, { {'пишет стихи на чеках','writes poems on receipts'} }, { {'кормит всех собак','feeds every dog'} }, { {'не врёт по пятницам','never lies on Fridays'} },
}
-- the ways: quiet, by talk, by force. Who of the crew does it and which trait of the hero helps
local WAY = { { {'тихо','quietly'}, 1, 3 }, { {'хитростью','by cunning'}, 2, 5 }, { {'силой','by force'}, 3, 1 } }
local LIST = {
  { id = 'train', t = {'Почтовый поезд','The mail train'}, x = {'Раз в месяц он везёт жалованье целой округи. Охрана играет в домино.','Once a month it carries the wages of the whole district. The guards play dominoes.'}, loot = 7000, base = 46, gear = 400,
    a = { {'Станция','The station'}, {'Вагон с сейфом','The safe car'}, {'Мост','The bridge'} } },
  { id = 'casino', t = {'Казино «Фортуна»','The Fortuna casino'}, x = {'Деньги считают в подвале, под сценой, где поют. Чем громче песня, тем больше выручка.','The money is counted in the basement, under the stage. The louder the song, the bigger the take.'}, loot = 11000, base = 40, gear = 900,
    a = { {'Зал','The hall'}, {'Подвал','The basement'}, {'Чёрный ход','The back door'} } },
  { id = 'museum', t = {'Алмаз «Слеза коменданта»','The Commandant\'s Tear'}, x = {'Камень с голубиное яйцо под стеклом, шесть сторожей и один очень внимательный кот.','A diamond the size of a pigeon\'s egg under glass, six watchmen and one very attentive cat.'}, loot = 17000, base = 33, gear = 1500,
    a = { {'Крыша','The roof'}, {'Зал алмаза','The diamond room'}, {'Кот','The cat'} } },
  { id = 'mint', t = {'Монетный двор','The mint'}, x = {'Там делают деньги. Буквально. Ещё никто не уходил оттуда с мешком, и все помнят почему.','They make money there. Literally. Nobody has ever left with a sack, and everybody remembers why.'}, loot = 32000, base = 22, gear = 3500,
    a = { {'Проходная','The gatehouse'}, {'Печатный цех','The press room'}, {'Стена','The wall'} } },
}
M.LIST, M.ROLE, M.WAY, M.QUIRK = LIST, ROLE, WAY, QUIRK
local function harm(p, n) p.health = max(6, p.health - n) end
local function target() return LIST[M.s.k or 0] end
local function size(t) return min(W.Cities()[t] and W.Cities()[t].class or 1, 5) end
function M.able() return Hero.age(V.person) >= 18 and now() - (M.s.last or -9999) >= 1800 end
function M.close(gone) local s = M.s; M.s = { open = s.open, n = s.n, last = gone and now() or s.last, due = s.due, crew = {}, plan = {} } end

-- ---------------------------------------------------------------- the night
-- how likely this way works in this act
function M.chance(act, w)
  local s, d = M.s, target(); if not d then return 50 end
  local q = WAY[w]; local man = s.crew[q[2]]; local rows = {
    { k = q[3], w = 2 }, { man and (man.s - 5) * 3 or -18, man and {'человек на своём месте','the right person'} or {'некому','nobody to do it'} },
    { (s.sc or 0) / 7, {'разведка','scouting'} }, { s.plan[act] == w and 6 or -6, s.plan[act] == w and {'по плану','as planned'} or {'на ходу','off the cuff'} },
    { -(s.al or 0) * 9, {'тревога','alarm'} }, { (act * 7 + w * 5 + (s.seed or 0)) % 3 * 8 - 8, {'само место','the place itself'} } }
  return O.calc(d.base, rows, 8, 90)
end
local GOOD = {
  { {'Замок вздохнул и открылся. Сторож во сне сказал «спасибо».','The lock sighed and opened. The watchman said "thank you" in his sleep.'}, {'Вы прошли так тихо, что потом сами усомнились, были ли там.','You went through so quietly that later you doubted you had been there.'}, {'Ни звука. Только у кого-то урчало в животе, в такт часам.','Not a sound. Only somebody\'s stomach, in time with the clock.'} },
  { {'Вас приняли за проверку и пожаловались на начальство. Вы обещали разобраться.','They took you for inspectors and complained about the boss. You promised to look into it.'}, {'Через пять минут охранник сам держал вам дверь и показывал фотографии детей.','In five minutes the guard was holding the door for you and showing pictures of his children.'}, {'«Вы от Семёна?» «От него». Никто не знает, кто такой Семён, но он очень помог.','"Are you from Simon?" "We are." Nobody knows who Simon is, but he was a great help.'} },
  { {'Дверь вышла вместе с косяком. Охрана посмотрела на неё и решила не вмешиваться.','The door came out with its frame. The guards looked at it and decided not to interfere.'}, {'Всё заняло девять секунд. Восемь из них искали выключатель.','It took nine seconds. Eight of them went on finding the light switch.'}, {'Троих связали их же шарфами. Один попросил потуже: так теплее.','Three were tied up with their own scarves. One asked for it tighter: warmer that way.'} },
}
local BADLY = {
  { {'Тихо не вышло: упало ведро. Оно падало долго, по всем ступенькам.','Quiet it was not: a bucket fell. It fell for a long time, down every step.'}, {'Отмычка сломалась. Вы открыли дверь ручкой, она была не заперта. Но это услышали.','The pick broke. You opened the door by the handle: it was not locked. But they heard.'} },
  { {'«Семён умер в прошлом году», сказал охранник и потянулся к звонку.','"Simon died last year," said the guard, and reached for the bell.'}, {'Удостоверение оказалось абонементом в баню. Вас пропустили, но запомнили.','The pass turned out to be a bathhouse ticket. They let you through, but remembered you.'} },
  { {'Стена оказалась крепче. Гул стоял, как от колокола, минуты три.','The wall was stronger. It rang like a bell for about three minutes.'}, {'Вы победили, но очень громко. В соседнем доме зажгли свет и зааплодировали.','You won, but very loudly. In the house next door they lit the lamps and applauded.'} },
}
local function act(i, w) return function()
  local s = M.s; if not target() then return {'Ночь уже кончилась.','The night is already over.'} end
  local ok = dice(100) <= M.chance(i, w); local man = s.crew[WAY[w][2]]
  local say = T(ok and GOOD[w][dice(3)] or BADLY[w][dice(2)])
  if ok then s.won = (s.won or 0) + 1 else s.al = (s.al or 0) + (w == 3 and 2 or 1); if man and dice(2) == 1 then say = say .. ' ' .. man.n .. ': ' .. T(QUIRK[man.q][1]) .. '.' end end
  s.act = i + 1
  if i < 3 then M.next('he_' .. target().id .. (i + 1)) elseif (s.al or 0) >= 1 then M.next('he_run') else M.next('he_split') end
  return say
end end
local function ways(i, a, b, c, fx) return { { a, act(i, 1), fx }, { b, act(i, 2), fx }, { c, act(i, 3), fx } } end
local FX = { stress = 4, energy = -5 }
page('he_train1', {'Станция, полночь','The station, midnight'}, {'Туман, один фонарь и дежурный с чайником. Поезд стоит здесь четыре минуты. Одна уже прошла.','Fog, one lamp and a station master with a kettle. The train stops here for four minutes. One has already gone.'}, ways(1, {'Пролезть под вагонами','Crawl under the cars'}, {'Выйти в форме контролёров','Walk out dressed as inspectors'}, {'Запереть дежурного с чайником','Lock the station master in with his kettle'}, FX), true)
page('he_train2', {'Вагон с сейфом','The safe car'}, {'Колёса стучат. За дверью домино: «Рыба!» Сейф привинчен к полу, а пол уже не очень привинчен к вагону.','The wheels clatter. Behind the door there are dominoes: "Blocked!" The safe is screwed to the floor, and the floor is no longer quite screwed to the car.'}, ways(2, {'Вскрыть сейф под стук колёс','Crack it to the beat of the wheels'}, {'Сесть играть в домино','Join the dominoes'}, {'Вынести сейф вместе с полом','Take the safe, floor and all'}, FX), true)
page('he_train3', {'Мост','The bridge'}, {'До моста две минуты. Внизу река и ваша лодка. Машинист уже высунулся и пересчитывает вагоны.','Two minutes to the bridge. Below are the river and your boat. The engine driver is leaning out, counting the cars.'}, ways(3, {'Спустить мешки на верёвке','Lower the sacks on a rope'}, {'Крикнуть, что на путях корова','Shout that there is a cow on the line'}, {'Сорвать стоп-кран и прыгать','Pull the brake and jump'}, FX), true)
page('he_casino1', {'Зал «Фортуны»','The hall of the Fortuna'}, {'Шампанское, рулетка и люди с квадратными плечами. Один из них смотрит на ваши ботинки. Ботинки не из этого зала.','Champagne, roulette and people with square shoulders. One of them is looking at your shoes. The shoes do not belong in this hall.'}, ways(1, {'Уйти за занавес','Slip behind the curtain'}, {'Проиграть пять раз подряд, весело','Lose five times in a row, cheerfully'}, {'Затеять драку у рояля','Start a fight by the piano'}, FX), true)
page('he_casino2', {'Подвал','The basement'}, {'Наверху поют. Здесь трое считают деньги и шевелят губами. Дверь толщиной с хлеб.','They are singing upstairs. Here three people count money, moving their lips. The door is as thick as a loaf.'}, ways(2, {'Открыть на высокой ноте','Open it on the high note'}, {'Принести им ужин от хозяина','Bring them supper from the boss'}, {'Войти и попросить встать','Walk in and ask them to stand'}, FX), true)
page('he_casino3', {'Чёрный ход','The back door'}, {'Во дворе повар курит и смотрит на ваши мешки. «Картошка?» спрашивает он. Картошка шелестит.','In the yard the cook is smoking and looking at your sacks. "Potatoes?" he asks. The potatoes rustle.'}, ways(3, {'Уйти через прачечную','Leave through the laundry'}, {'Сказать: «Картошка. Новый сорт»','Say: "Potatoes. A new kind"'}, {'Посадить повара в мешок','Put the cook in a sack'}, FX), true)
page('he_museum1', {'Крыша музея','The museum roof'}, {'Луна, мокрое железо и стеклянный купол. Под ним шесть сторожей ходят кругами, как рыбы.','The moon, wet iron and a glass dome. Under it six watchmen go round in circles, like fish.'}, ways(1, {'Вырезать стекло','Cut the glass'}, {'Войти утром и остаться под видом рыцаря','Come in by day and stay behind as a suit of armour'}, {'Спуститься всем сразу','Come down all at once'}, FX), true)
page('he_museum2', {'Зал алмаза','The diamond room'}, {'Камень светит сам. Вокруг него нитки с колокольчиками: такая теперь наука.','The stone shines by itself. Around it there are threads with little bells: such is science nowadays.'}, ways(2, {'Пройти между нитками','Step between the threads'}, {'Подменить камень пробкой от графина','Swap it for a decanter stopper'}, {'Накрыть всё ковром и взять','Throw a carpet over it all and grab'}, FX), true)
page('he_museum3', {'Кот','The cat'}, {'На пути сидит кот. Штатный, с жетоном. Он открывает рот, чтобы сказать всё.','A cat sits in the way. On the staff, with a badge. He opens his mouth to tell everything.'}, ways(3, {'Не дышать','Do not breathe'}, {'Договориться: селёдка сейчас, вторая потом','Make a deal: one herring now, another later'}, {'Взять кота с собой','Take the cat along'}, FX), true)
page('he_mint1', {'Проходная','The gatehouse'}, {'Всех взвешивают на входе и на выходе. Весовщик помнит каждого по граммам и поздравляет с похудением.','Everybody is weighed going in and coming out. The weigher knows them by the gram and congratulates them on losing weight.'}, ways(1, {'Через трубу прачечной','Through the laundry pipe'}, {'Прийти с кирпичами в карманах','Come in with bricks in your pockets'}, {'Сломать весы и уйти в суматохе','Break the scales and go in the confusion'}, FX), true)
page('he_mint2', {'Печатный цех','The press room'}, {'Станки стучат, и каждый стук стоит больше вашей жизни. Мастер спит на тёплой пачке.','The presses thump, and every thump is worth more than your life. The foreman sleeps on a warm bundle.'}, ways(2, {'Брать из-под мастера по одной','Take them from under the foreman one by one'}, {'Объявить обеденный перерыв','Announce a lunch break'}, {'Остановить станки ломом','Stop the presses with a crowbar'}, FX), true)
page('he_mint3', {'Стена','The wall'}, {'Четыре метра кирпича, наверху стекло. За стеной ваша машина, мотор кашляет. Собаки проснулись и вежливо ждут.','Four metres of brick with glass on top. Behind it your car is coughing. The dogs are awake and wait politely.'}, ways(3, {'По водосточной трубе','Up the drainpipe'}, {'Погрузить мешки в их же фургон','Load the sacks into their own van'}, {'Сквозь стену, на грузовике','Through the wall, in a lorry'}, FX), true)
-- the alarm is up
local function caught(p)
  local s = M.s; local d = target() or LIST[1]
  K.case({'Ограбление века','The heist of the century'}, 500, ({ 1300, 1700, 2000, 2900 })[s.k or 1]); if Law.legalCase then Law.legalCase.dueDay = now() + 4 end
  p.stress = min(100, (p.stress or 0) + 25); V.Past.add(L('Большое ограбление провалилось: ', 'The great heist failed: ') .. T(d.t) .. '.', true); M.close(true)
end
local function flee(base, keep, bad) return function(p)
  local s = M.s; if not target() then return {'Погоня уехала без вас.','The chase left without you.'} end
  local dr = s.crew[4]; local n = clamp(base + O.s(3) * 2 + O.s(2) * 2 + (dr and dr.s * 4 or 0) - (s.al or 1) * 8 - (s.k or 1) * 4, 8, 85)
  if dice(100) <= n then s.keep = keep; M.next('he_split'); return dr and L('Сирены отстали у реки. За рулём ', 'The sirens fell behind at the river. At the wheel: ') .. dr.n .. L(', это было похоже на полёт.', '; it was much like flying.') or {'Вы бежали так, что обогнали собственную тень.','You ran so fast that you overtook your own shadow.'} end
  if bad then harm(p, bad) end
  caught(p); return {'Фонари со всех сторон. Следователь сказал: «Красиво», и попросил руки. Будет суд.','Lights on every side. The detective said "Beautiful", and asked for your hands. There will be a trial.'}
end end
page('he_run', {'Сирены','Sirens'}, {'За спиной сирены, на крыльце люди в халатах. Мешки тяжёлые, ночь короткая.','Sirens behind you, people in dressing gowns on their doorsteps. The sacks are heavy and the night is short.'}, {
  { {'Бросить половину мешков и уходить','Drop half the sacks and go'}, flee(44, 0.5), { energy = -15 } },
  { {'Уходить со всем','Go with everything'}, flee(26, 1, 12), { energy = -20, stress = 8 } },
  { {'Отвлечь погоню на себя, пусть уйдут другие','Draw them off so the others get away'}, function(p) local s = M.s; local e = s.crew[4] or s.crew[1]; if dice(100) <= 30 + O.s(3) * 3 then s.keep = 0.8; s.hero = 1; M.next('he_split'); return {'Вы водили их за нос по крышам до рассвета и ушли в трубочисты. Команда вам этого не забудет.','You led them a dance over the roofs until dawn and left as a chimney sweep. The crew will not forget it.'} end; if e then V.Know.addContact(e.n, L('вы взяли вину на себя', 'you took the blame'), W.S(V.hero) or 1, 95) end; caught(p); if e then M.s.due = { k = 'he_back', d = now() + 500, n = e.n, f = e.f, v = fl((LIST[1].loot) / 4) } end; return {'Вас взяли, остальные ушли. Кто-то долго смотрел на вас с другого берега и снял шапку.','You were taken; the others got away. Somebody on the far bank looked at you for a long time and took off a hat.'} end } }, true)
-- the hardest part
function M.take() local s, d = M.s, target(); return d and round(d.loot * (0.4 + 0.2 * (s.won or 0)) * (s.keep or 1) / 100) * 100 or 0 end
local function finish(p, mine, later)
  local s = M.s; local n = 0; for _ in pairs(s.crew) do n = n + 1 end
  local k = { 4, 3, 1, 2 }; local e; for _, r in ipairs(k) do e = e or s.crew[r] end
  V.Past.add(L('Большое ограбление: ', 'The great heist: ') .. T((target() or LIST[1]).t) .. '. ' .. V.dollars(mine) .. '.', true)
  local st = V.Street and V.Street.get(); if st then st.jobs = (st.jobs or 0) + 3; st.rep = min(100, (st.rep or 0) + 20); local co = W.C(V.hero); if co then st.heat[co] = min(100, (st.heat[co] or 0) + 35) end end
  p.cash = p.cash + mine; O.xp(60); M.s.n = (s.n or 0) + 1; local al = s.al or 0; M.close(true)
  M.s.due = e and { k = later or (al >= 1 and dice(2) == 1 and 'he_cop' or dice(2) == 1 and 'he_back' or 'he_loud'), d = now() + 60 + dice(200), n = e.n, f = e.f, v = fl(mine * 0.12) } or nil
end
page('he_split', {'Делёж','The split'}, {'Сарай, свеча, куча денег: {m}. Все молчат и смотрят на ваши руки. Обещали команде {s} из ста.','A barn, a candle, a heap of money: {m}. Everybody is silent, looking at your hands. You promised the crew {s} of every hundred.'}, {
  { {'Как обещали','As promised'}, function(p) local n = M.take(); local mine = fl(n * (100 - (M.s.cut or 40)) / 100); finish(p, mine, M.s.hero and 'he_back' or nil); return L('Считали до петухов. Обнялись, разошлись в четыре стороны. Ваша часть ', 'You counted until cockcrow, embraced and went four different ways. Your part: ') .. V.dollars(mine) .. '.' end, { mood = 15, honor = 2 } },
  { {'Всем поровну','Equal parts for all'}, function(p) local c = 1; for _ in pairs(M.s.crew) do c = c + 1 end; local mine = min(fl(M.take() / c), fl(M.take() * (100 - (M.s.cut or 40)) / 100)); finish(p, mine, 'he_back'); return L('Сначала не поверили. Потом кто-то заплакал в мешок. Ваша часть ', 'At first they did not believe it. Then somebody wept into a sack. Your part: ') .. V.dollars(mine) .. '.' end, { mood = 20, honor = 4 } },
  { {'Погасить свечу и уйти со всем','Blow out the candle and leave with everything'}, function(p) if dice(100) <= 45 + O.s(3) * 3 then local n = M.take(); finish(p, n, 'he_rage'); return L('Когда свечу зажгли снова, в сарае были трое и записка. Ваши все ', 'When the candle was lit again, there were the others and a note in the barn. All yours: ') .. V.dollars(n) .. '.' end; harm(p, 22); local mine = fl(M.take() * 0.1); finish(p, mine); return L('В темноте вы наступили на силача. Вам оставили зубы и ', 'In the dark you stepped on somebody very strong. They left you your teeth and ') .. V.dollars(mine) .. '.' end, { honor = -8 } } }, true)
page('he_loud', {'Красный автомобиль','The red car'}, {'{n} купил{|а} красный автомобиль, золотые зубы и оркестр. Оркестр едет следом и играет. Весь город спрашивает, откуда деньги.','{n} has bought a red car, gold teeth and a band. The band drives behind and plays. The whole town asks where the money is from.'}, {
  { {'Уговорить уехать к морю','Persuade them to go to the seaside'}, function(_, a) if K.try(5, 35) then return {'Уехали втроём: {n}, автомобиль и тромбон. Открытка пришла без обратного адреса. Умница.','Three left: {n}, the car and the trombone. The postcard came with no return address. Clever.'} end; K.case({'Старое ограбление','An old robbery'}, 300, 500); return {'Уехать не успели. Золотые зубы заговорили первыми.','There was no time to leave. The gold teeth talked first.'} end, { stress = 6 } },
  { {'Заплатить газете: наследство от тёти','Pay the paper: an aunt left it'}, function(p, a) local n = min(a.v or 100, 6000); if K.need(p, n) then return false end; p.cash = p.cash - n; return {'Статья вышла с портретом тёти. Тётя получилась такая, что к ней на могилу носят цветы. Могилу пришлось выдумать тоже.','The article came out with the aunt\'s portrait. She turned out so well that people bring flowers to her grave. The grave had to be invented too.'} end } })
page('he_cop', {'Человек в плаще','The person in the raincoat'}, {'Следователь в мокром плаще садится за ваш столик и кладёт пуговицу. «С места одного ограбления. У вас как раз не хватает».','A detective sits down at your table and puts down a button. "From the scene of a robbery. You happen to be one short."'}, {
  { {'Показать, что пуговицы все на месте','Show that all your buttons are there'}, function() if K.try(4, 30) then return {'Вы пришили её ещё в ту ночь, зелёной ниткой. Плащ вздохнул, допил ваш чай и ушёл.','You had sewn it on that very night, with green thread. The raincoat sighed, drank up your tea and left.'} end; K.case({'Старое ограбление','An old robbery'}, 400, 900); return {'Нитка была зелёная. «Вот и я думаю: зелёная», сказал плащ. Будет суд.','The thread was green. "That is what I thought: green," said the raincoat. There will be a trial.'} end, { stress = 10 } },
  { {'Предложить {m}','Offer {m}'}, function(p, a) local n = a.v or 500; if K.need(p, n) then return false end; p.cash = p.cash - n; if dice(100) <= 62 then return {'Конверт исчез вместе с пуговицей. На прощание вам посоветовали портного.','The envelope vanished together with the button. In parting you were recommended a tailor.'} end; K.case({'Старое ограбление и взятка','An old robbery and a bribe'}, 500, 1000); return {'Конверт приложили к делу. Пуговицу тоже.','The envelope was added to the file. So was the button.'} end },
  { {'Сказать: «Пойдёмте»','Say: "Let us go"'}, function() K.case({'Старое ограбление','An old robbery'}, 200, 420); return {'За то, что сами, попросили поменьше. Шли пешком и говорили о рыбалке.','For coming of your own accord they asked for less. You walked, and talked about fishing.'} end, { stress = -15 } } })
page('he_back', {'Свёрток на пороге','A parcel on the doorstep'}, {'На пороге свёрток и записка: «С тобой было честно. Мне хватило. Это лишнее». Подпись: {n}. Внутри {m}.','On the doorstep there is a parcel and a note: "You did not cheat us. I had enough. This is extra." Signed: {n}. Inside is {m}.'}, {
  { {'Взять и выпить за здоровье','Take it and drink their health'}, function(p, a) return L('Пили с пустым стаканом напротив. В карман легло ', 'You drank facing an empty glass. Into the pocket went ') .. K.gain(a.v or 100) .. '.' end, { mood = 14 } },
  { {'Отнести в детский дом','Take it to the orphanage'}, {'Дети получили велосипеды, все красные. Никто не спросил, от кого. Один сказал: «От Семёна».','The children got bicycles, all red. Nobody asked who they were from. One said: "From Simon."'}, { fame = 14, mood = 16 } } })
page('he_rage', {'Они вас нашли','They have found you'}, {'{n} и остальные сидят у вас на кухне. Чайник уже вскипел. «Мы без обид. Мы за своим».','{n} and the others are sitting in your kitchen. The kettle has already boiled. "No hard feelings. We came for what is ours."'}, {
  { {'Отдать их часть','Give them their part'}, function(p) local n = fl(p.cash * 0.6); p.cash = p.cash - n; return L('Пересчитали, вымыли чашки и ушли. Минус ', 'They counted it, washed the cups and left. You lose ') .. V.dollars(n) .. L('. Спать стало легче.', '. It became easier to sleep.') end, { stress = -10 } },
  { {'Сказать, что всё потрачено','Say it is all spent'}, function(p) if K.try(5, 10) then return {'Вы показали дырявый носок. Его рассматривали долго и поверили носку.','You showed them a sock with a hole. They studied it for a long time and believed the sock.'} end; harm(p, 35); local n = fl(p.cash * 0.7); p.cash = p.cash - n; return L('Деньги нашли в носке. Минус ', 'They found the money in the sock. You lose ') .. V.dollars(n) .. L(' и два ребра.', ' and two ribs.') end, { stress = 10 } },
  { {'Выскочить в окно','Jump out of the window'}, function(p) if K.try(3, 20) then M.s.due = { k = 'he_rage', d = now() + 900, n = (M.s.who or '?'), f = false, v = 100 }; return {'Вы убежали в тапках. Они остались допивать чай. Вернутся.','You ran off in slippers. They stayed to finish the tea. They will be back.'} end; harm(p, 28); local n = fl(p.cash * 0.6); p.cash = p.cash - n; return L('Под окном стоял четвёртый. Минус ', 'The fourth was standing under the window. You lose ') .. V.dollars(n) .. '.' end, { energy = -20 } } }, true)
page('he_call', {'Записка под дверью','A note under the door'}, {'«Есть работа. Не на одну ночь, а на всю жизнь. {n} ручается за вас». Записка пахнет порохом и корицей.','"There is a job. Not for one night but for a lifetime. {n} vouches for you." The note smells of gunpowder and cinnamon.'}, {
  { {'Прийти и послушать','Come and listen'}, function(_, a) M.s.open = 1; return {'На столе карта, четыре крестика и булочки. Теперь в «Делах» есть большая работа. Можно взяться, можно забыть.','On the table lies a map with four crosses, and buns. There is now big work in "Affairs". You may take it, or forget it.'} end, { stress = 4 } },
  { {'Сжечь записку','Burn the note'}, {'Пламя было зелёным. Корица чувствовалась ещё неделю.','The flame was green. The cinnamon lingered for another week.'} },
  { {'Отнести в полицию','Take it to the police'}, function() return {'Сержант прочёл, покраснел и спросил, понравились ли вам булочки.','The sergeant read it, blushed and asked whether you had liked the buns.'} end, { fame = 2 } } })
function M.next(k) local s = M.s; s.at = k; s.atd = now(); return M.show() end
function M.show()
  local s = M.s; local a = { c = W.S(V.hero) or s.cid or 1 }
  if s.at == 'he_split' then a.v = M.take(); a.m, a.s2 = V.dollars(a.v), tostring(s.cut or 40) end
  if Scene.push(s.at, a) then s.at = nil; V.screen = 'scene'; return true end
end

-- ---------------------------------------------------------------- preparing
local function here() local s = M.s; if (Law.prisonDays or 0) > 0 or W.S(V.hero) ~= s.cid then V.err = L('Для этого надо быть в городе: ', 'You have to be in the town of ') .. W.title(W.Cities()[s.cid or 1]) .. '.'; return false end; return true end
function M.start(k)
  local d, c = LIST[k], W.S(V.hero); if not c or (Law.prisonDays or 0) > 0 or not M.able() or M.s.k then return false end
  if k >= 3 and size(c) < 3 or k == 2 and size(c) < 2 then V.err = L('В таком маленьком городе этого нет. Нужен город побольше.', 'A town this small has none. You need a bigger one.'); return false end
  return App.tx(function() local s = M.s; s.k, s.cid, s.crew, s.plan, s.sc, s.cut, s.al, s.won, s.seed, s.since = k, c, {}, {}, 0, 40, 0, 0, dice(97), now(); M.cand = nil; V.log(L('Большая работа', 'Big work'), T(d.t)); return true end)
end
-- a share once promised to somebody hired cannot be taken back
function M.cut(n) local s = M.s; s.cut = clamp((s.cut or 40) + n, s.low or 10, 80); if n < 0 and s.low and s.cut <= s.low then V.err = L('Меньше нельзя: столько уже обещали команде.', 'No lower: this much was already promised to the crew.') end end
-- somebody for a role; a small share brings only the desperate
function M.hire(r)
  local s = M.s; if not here() or s.crew[r] or (s.ask and s.ask[r] and now() - s.ask[r] < 3) or not V.Week.spend(60) then if s.ask and s.ask[r] and not V.err then V.err = L('Новых людей пока нет. Спросите через пару дней.', 'Nobody new yet. Ask in a couple of days.') end; return false end
  return App.tx(function()
    s.ask = s.ask or {}; s.ask[r] = now()
    local n, f = V.Foe.somebody(nil, dice(2) == 1); local want = 6 + dice(16); local st = V.Street and V.Street.get().rep or 0
    local skill = clamp(dice(7) + fl((s.cut or 40) / 18) + (st >= 40 and 1 or 0), 1, 10)
    if (s.cut or 40) / 4 + O.s(5) < want then M.say = n .. L(': «За такую долю я лучше буду честно работать». И дверь закрылась.', ': "For a share like that I would rather work honestly." And the door closed.')
    else s.low = max(s.low or 10, s.cut or 40); s.crew[r] = { n = n, f = f and true or false, s = skill, q = dice(#QUIRK) }; M.say = n .. L(' в деле. ', ' is in. ') .. (skill >= 8 and L('О таких рассказывают шёпотом. ', 'People like that are spoken of in whispers. ') or skill >= 5 and L('Дело знает. ', 'Knows the trade. ') or L('Зато очень хочет. ', 'But is very keen. ')) .. L('Примета: ', 'A habit: ') .. T(QUIRK[s.crew[r].q][1]) .. '.' end
    return true
  end)
end
function M.fire(r) local s = M.s; if s.crew[r] then App.tx(function() M.say = s.crew[r].n .. L(' уходит и обещает молчать.', ' leaves and promises to keep quiet.'); s.crew[r] = nil; return true end) end end
function M.scout()
  local s = M.s; if not here() then return false end
  if now() - (s.sd or -9) < 4 then V.err = L('Не мелькайте там каждый день. Подождите дня три.', 'Do not show yourself there every day. Wait three days or so.'); return false end
  if not V.Week.spend(120) then return false end
  return App.tx(function()
    s.sd = now()
    if dice(100) <= 78 + O.s(6) * 2 - fl((s.sc or 0) / 5) then s.sc = min(100, (s.sc or 0) + 9 + O.s(6) + dice(6)); M.say = T(({ {'Вы знаете теперь, когда сторож зевает. В 2:10 и в 3:40.','Now you know when the watchman yawns. At 2:10 and at 3:40.'}, {'Вы купили открытку с видом и отметили на ней окна.','You bought a postcard of the place and marked the windows on it.'}, {'Сторожа зовут Клим, у него болит спина и добрая жена.','The watchman is called Clem; he has a bad back and a kind wife.'} })[dice(3)])
    else s.sc = max(0, (s.sc or 0) - 6); local st = V.Street and V.Street.get(); local co = W.C(V.hero); if st and co then st.heat[co] = min(100, (st.heat[co] or 0) + 5) end; M.say = L('На вас обратили внимание. Пришлось купить билет и восхищаться потолком.', 'You were noticed. You had to buy a ticket and admire the ceiling.') end
    return true
  end)
end
function M.way(i) local s = M.s; s.plan[i] = (s.plan[i] or 0) % 3 + 1 end
function M.ready() local s = M.s; local n = 0; for _ in pairs(s.crew) do n = n + 1 end; return s.k and n >= 3 and s.plan[1] and s.plan[2] and s.plan[3] and true or false, n end
function M.go()
  local s, d, p = M.s, target(), V.person; if not d or not here() then return false end
  if not M.ready() then V.err = L('Нужны хотя бы трое и план на каждый шаг.', 'You need at least three people and a plan for every step.'); return false end
  if p.energy < 35 then V.err = L('Сначала выспитесь: нужно 35 бодрости.', 'Sleep first: you need 35 energy.'); return false end
  if K.need(p, d.gear) or not V.Week.spend(240) then return false end
  return App.tx(function() p.cash = p.cash - d.gear; s.act, s.al, s.won, s.keep, s.hero = 1, 0, 0, nil, nil; return M.next('he_' .. d.id .. 1) end)
end
local function week(p)
  local s = M.s; if not p.alive then return end
  if s.at and not Scene.q[1] and W.S(V.hero) and (Law.prisonDays or 0) == 0 then M.show(); return end -- the night goes on where it stopped
  if s.k and (s.act or 0) > 0 and not s.at and not Scene.q[1] then M.close(true); return end
  local e = s.due; if e and now() >= e.d and (K.free(10)) then if K.push(e.k, { n = e.n, f = e.f, v = e.v, m = V.dollars(e.v) }) then s.due = nil; s.who = e.n end; return end
  if s.k and now() - s.since > 540 then V.log(L('Большая работа', 'Big work'), L('Ждали слишком долго, команда разошлась.', 'You waited too long, and the crew broke up.')); M.close(); return end
  local st = V.Street and V.Street.get()
  if not s.open and not s.asked and Hero.age(p) >= 20 and p.cash >= 300 and K.free(40) and dice(((st and st.jobs or 0) >= 3) and 12 or 160) == 1 then s.asked = 1; local n, f = V.Foe.somebody(nil, dice(2) == 1); K.push('he_call', { n = n, f = f and true or false }) end
end
function M.heir() M.s = { crew = {}, plan = {} } end

-- ---------------------------------------------------------------- screens
local function choose()
  V.header(L('Большая работа', 'Big work'), L('раз в пять лет, не чаще', 'once in five years, no more often'))
  local y = V.wrap(M.able() and L('Выберите крестик на карте. Дальше люди, разведка и план. Попадётесь: ', 'Pick a cross on the map. Then people, scouting and a plan. If you are caught: ') .. L('от трёх до восьми лет тюрьмы.', 'three to eight years in prison.') or L('Город ещё не остыл. Следующее дело возможно через несколько лет.', 'The town has not cooled down yet. The next job is possible in a few years.'), 80, 444, 24) + 10
  for i, d in ipairs(LIST) do
    if M.able() then V.btn(8, y, 464, 118, '', function() if M.start(i) then M.say = nil end end) else V.card(8, y, 464, 118) end
    V.bold(20, y + 8, T(d.t), 440, 22); V.wrapAt(T(d.x), 20, y + 38, 440, 22, 2); V.text(20, y + 90, L('Куш до ', 'Up to ') .. V.dollars(d.loot) .. L(' · снаряжение ', ' · gear ') .. V.dollars(d.gear), 440, 17); y = y + 126
  end
  V.bottom(V.go('deals'))
end
local function draw()
  local s, d = M.s, target(); if not d then return choose() end
  V.header(T(d.t), W.title(W.Cities()[s.cid]))
  local y = 72
  for r = 1, 4 do
    local e = s.crew[r]; V.card(8, y, 464, 62)
    if e then V.Face.who(12, y + 3, 0.49, { name = e.n, cid = s.cid, fem = e.f }); V.bold(78, y + 4, e.n, 290, 18); V.text(78, y + 41, T(QUIRK[e.q][1]), 290, 14); V.text(78, y + 24, V.lower(T(ROLE[r])) .. ' · ' .. (e.s >= 8 and L('мастер', 'a master') or e.s >= 5 and L('толковый', 'capable') or L('новичок', 'a beginner')), 290, 15); V.btn(374, y + 8, 90, 46, L('Убрать', 'Drop'), function() M.fire(r) end)
    else V.bold(20, y + 7, T(ROLE[r]), 270, 19); V.text(20, y + 32, L('пока никого', 'nobody yet'), 270, 16); V.btn(300, y + 8, 164, 46, L('Искать · 1 ч', 'Look · 1 h'), function() M.hire(r) end) end
    y = y + 66
  end
  V.btn(8, y, 60, 44, '-5', function() M.cut(-5) end); V.text(76, y + 12, L('Команде обещаем ', 'The crew is promised ') .. (s.cut or 40) .. '%', 328, 19, true); V.btn(412, y, 60, 44, '+5', function() M.cut(5) end); y = y + 50
  for i = 1, 3 do
    local w = s.plan[i]; V.btn(8, y, 464, 44, '', function() M.way(i) end); V.text(18, y + 12, i .. '. ' .. T(d.a[i]) .. ': ' .. (w and T(WAY[w][1]) or L('как?', 'how?')), 290, 19)
    if w and (s.sc or 0) >= i * 25 then local n = M.chance(i, w); V.text(310, y + 13, n >= 70 and L('надёжно', 'safe') or n >= 50 and L('можно', 'fair') or n >= 34 and L('рискованно', 'risky') or L('безумие', 'madness'), 152, 18, true) elseif w then V.text(310, y + 13, L('надо разведать', 'scout it first'), 152, 16, true) end
    y = y + 46
  end
  V.text(16, y + 2, L('Разведано', 'Scouted'), 150, 18); V.box(170, y + 5, 294, 13); V.ink(172, y + 7, fl(290 * (s.sc or 0) / 100), 9); y = y + 25
  if M.say then V.wrapAt(M.say, 16, y, 448, 20, 2) end
  y = 594
  V.btn(8, y, 228, 46, L('Разведка · 2 ч', 'Scout · 2 h'), function() M.scout() end)
  V.btn(244, y, 228, 46, L('Идём · ', 'Go · ') .. V.dollars(d.gear), function() V.confirm(L('Этой ночью?', 'Tonight?'), L('Обратной дороги не будет. Снаряжение ', 'There will be no way back. Gear: ') .. V.dollars(d.gear) .. '.', function() M.say = nil; M.go() end, L('Идём', 'Go')) end)
  V.btn(8, 642, 464, 40, '', function() V.confirm(L('Распустить команду?', 'Break up the crew?'), L('Люди разойдутся, план сгорит в пепельнице.', 'The people will leave, and the plan will burn in an ashtray.'), function() M.close() end) end); V.text(8, 652, L('Отказаться от дела', 'Give it up'), 464, 17, true)
  V.bottom(function() M.say = nil; V.screen = 'deals' end)
end
App.reg('heist', {
  reset = function() M.s, M.say = { crew = {}, plan = {} }, nil end, week_end = week,
  extra = function() return { s = M.s } end,
  setExtra = function(x) local s = x.s or {}; s.crew, s.plan = s.crew or {}, s.plan or {}; M.s, M.say = s, nil end,
  deal_cards = function(cards) local s = M.s; local st = V.Street and V.Street.get()
    if s.k or s.open or st and (st.jobs or 0) >= 5 then cards[#cards + 1] = { s.k and L('Большая работа: ', 'Big work: ') .. V.lower(T(target().t)) or L('Большая работа', 'Big work'), function() M.say = nil; V.screen = 'heist' end } end end,
  screens = { heist = draw },
})
