-- 55_foe.lua: an enemy for life. Somebody whose way the hero crossed grows along with the hero: a detective, a merchant,
-- a politician or the master of the streets. One may fight, make peace, become relatives or see each other to the grave
local V = App.V
local fl, min, max, round, clamp = App.math.fl, App.math.min, App.math.max, App.math.round, App.math.clamp
local L = V.L
local W, Law, Scene, O, Pol, Hero, Civic, Know = V.World, V.EduLaw, V.Scene, V.Odds, V.Politics, V.Hero, V.Civic, V.Know
local dice = Scene.dice
local function T(v) return L(v[1], v[2]) end
local function now() return V.elapsed or 0 end
local F = { next = 120 }; V.Foe = F
local NOBODY = { n = '?', f = false, by = 1900, p = 'power', r = 1, h = 0, b = 0, d = 0, hist = {} }
local function S() return F.e or NOBODY end

-- four ways up, four steps each
local PATH = {
  law = { {'постовой','constable'}, {'следователь','detective'}, {'начальник полиции','chief of police'}, {'судья','judge'} },
  trade = { {'приказчик','shop assistant'}, {'хозяин лавки','shopkeeper'}, {'хозяин трёх магазинов','owner of three stores'}, {'владелец фабрик','owner of factories'} },
  power = { {'писарь в управе','town hall clerk'}, {'начальник отдела в управе','head of a town hall department'}, {'заместитель мэра','deputy mayor'}, {'депутат в столице','deputy in the capital'} },
  street = { {'карманник','pickpocket'}, {'вышибала','bouncer'}, {'вожак банды','gang leader'}, {'ночной хозяин города','night master of the town'} },
}
local MEN = { {'Аркадий','Arkady'}, {'Виктор','Victor'}, {'Герман','Herman'}, {'Захар','Zakhar'}, {'Марк','Mark'}, {'Роман','Roman'}, {'Семён','Simon'}, {'Эдуард','Edward'} }
local WOMEN = { {'Алла','Alla'}, {'Виктория','Victoria'}, {'Зинаида','Zinaida'}, {'Инга','Inga'}, {'Маргарита','Margaret'}, {'Раиса','Raisa'}, {'Стелла','Stella'}, {'Элеонора','Eleonora'} }
local function somebody(sur, fem)
  if fem == nil then fem = dice(3) == 1 end
  sur = sur or Civic.mayor({ originId = 400 + dice(900) }):match('%S+$') or 'Орлов'
  return T((fem and WOMEN or MEN)[dice(8)]) .. ' ' .. (fem and V.Family and V.Family.surname(sur, true) or sur), fem
end
F.somebody = somebody
function F.title(e) e = e or S(); return T(PATH[e.p][e.r]) end
function F.age(e) return V.year - (e or S()).by end
function F.alive() return F.e and not F.e.st end
local function cap(s) return (s:gsub('^[%z\1-\127\194-\244][\128-\191]*', V.upper)) end
local function note(s) local e = F.e; if not e then return end; e.hist[#e.hist + 1] = { V.year, s }; if #e.hist > 6 then table.remove(e.hist, 1) end end
local function hate(n) local e = S(); e.h = clamp(e.h + n, 0, 100); return n < 0 and L('Вражда остывает.', 'The feud is cooling.') or L('Вражда крепнет.', 'The feud grows.') end
Scene.ext.hate = function(_, v) return hate(v) end
local function need(p, n) if p.cash < n then V.err = L('Не хватает денег: нужно ', 'Not enough money: ') .. V.dollars(n); return true end end
-- a blow is felt by the poor and by the rich
local function bite(p, share, low) return max(low, min(round(p.cash * share), 50000)) end
local function try(i, base) return dice(100) <= clamp(base + ((V.person.stats or {})[i] or 5) * 6, 8, 92) end
local function firm() for _, f in ipairs(V.Biz and V.Biz.firms or {}) do if not f.illegal and not f.conserved then return f end end end
local function fame(n) local c = W.S(V.hero); if c then Pol.addFame(c, n) end end

-- how it began. Words for the page of the enemy
local WHY = {
  post = {'Вам досталось место, которого {он|она} {ждал|ждала} годами.','You got the post {he|she} had waited years for.'},
  till = {'Вы видели, как {он|она} берёт деньги из чужой кассы, и не промолчали.','You saw {him|her} take money from a till and did not keep silent.'},
  share = {'Вы потребовали долю от украденного. Это {он|она} {запомнил|запомнила}.','You demanded a share of the stolen money. {He|She} remembered that.'},
  cards = {'Вы забрали за карточным столом всё, что у {него|неё} было.','You took everything {he|she} had at a card table.'},
  truth = {'Ваши показания отправили {его|её} за решётку.','Your evidence sent {him|her} behind bars.'},
  lie = {'Вы солгали в суде, и за смерть брата никто не ответил.','You lied in court, and nobody answered for the brother\'s death.'},
  shop = {'Ваше дело разорило {его|её} лавку.','Your business ruined {his|her} shop.'},
  love = {'Вы вместе с тем человеком, которого {он|она} {любил|любила}.','You are with the person {he|she} loved.'},
  blood = {'Вражда досталась по наследству.','The feud was inherited.'},
  bust = {'Вы засудили {его|её}, когда общее дело прогорело.','You took {him|her} to court when your shared venture failed.'},
}
local function make(a, p, h, why, sur, rank)
  local c = W.S(V.hero) or V.person.home
  F.e = { n = a.n, f = a.f and true or false, by = V.year - clamp(Hero.age(V.person) - 4 + dice(9), 17, 60), p = p, r = rank or 1, h = h, why = why, b = now(), d = 0, c = c, hist = {} }
  F.next = now() + 150 + dice(120)
  V.Past.add(L('Нажит враг: ', 'An enemy made: ') .. a.n .. '.', true)
  return L('У вас появился враг. Он растёт вместе с вами: «Дела», «Враг».', 'You have made an enemy who will grow along with you: Affairs, Enemy.')
end
F.make = make
local function friend(a) local c = Know.addContact(a.n, L('старое знакомство','an old acquaintance'), W.S(V.hero) or 1, 35); F.next = now() + 300 + dice(200); return c.name .. L(' теперь в ваших знакомых.', ' is now among your contacts.') end

Scene.add({
  fo_post = { t = {'Место одно', 'One post'}, x = {'Начальник ставит вас старшим на большой заказ. {n} {ждал|ждала} этого шесть лет. {Он|Она} жмёт вам руку и слишком долго не отпускает.', 'The boss puts you in charge of a big order. {n} has waited six years for this. {He|She} shakes your hand and holds it too long.'},
    o = { { {'Место моё, я его заслужил<|а>', 'The post is mine, I earned it'}, function(p, a) local n = max(10, V.Jobs.current and V.Jobs.current.weeklyPay or 10); p.cash = p.cash + n; fame(2); return L('Премия ', 'A bonus of ') .. V.dollars(n) .. '. ' .. make(a, dice(2) == 1 and 'power' or 'trade', 60, 'post') end },
      { {'Сказать, что без {g} не справлюсь', 'Say you cannot do it without {n}'}, function(p, a) if try(5, 30) then p.mood = min(100, (p.mood or 60) + 6); return L('Заказ сделали вдвоём. Премию поделили пополам.', 'You did the order together and split the bonus.') .. ' ' .. friend(a) end; return L('Вас назначили всё равно, а фразу передали с издёвкой.', 'You were appointed anyway, and your words were passed on with a sneer.') .. ' ' .. make(a, 'power', 45, 'post') end },
      { {'Уступить место', 'Give up the post'}, function(p, a) p.mood = max(0, (p.mood or 60) - 8); return friend(a) end, {'Дома вы долго объясняли, почему так правильно.', 'At home it took you long to explain why this was right.'} } } },
  fo_till = { t = {'Чужая касса', 'Somebody else\'s till'}, x = {'Вы зашли в лавку не вовремя. {n} перекладывает деньги из кассы в сапог. {Он|Она} поднимает глаза и ждёт, что вы сделаете.', 'You walked into the shop at the wrong moment. {n} is moving money from the till into a boot. {He|She} looks up and waits to see what you will do.'},
    o = { { {'Рассказать хозяину', 'Tell the owner'}, function(p, a) p.cash = p.cash + 10; fame(3); return L('Хозяин дал $10 и всем рассказал, кто помог.', 'The owner gave you $10 and told everybody who had helped.') .. ' ' .. make(a, 'street', 65, 'till') end },
      { {'Потребовать половину', 'Demand half of it'}, function(p, a) local n = bite(p, 0.05, 20); p.cash = p.cash + n; return L('Вам отсчитали ', 'You were handed ') .. V.dollars(n) .. '. ' .. make(a, 'trade', 50, 'share') end },
      { {'Сделать вид, что не видели', 'Pretend you saw nothing'}, function(p, a) p.stress = min(100, (p.stress or 0) + 5); F.next = now() + 200 + dice(150); return L('Вы купили спички и вышли. Через месяц лавка закрылась.', 'You bought matches and left. A month later the shop closed.') end } } },
  fo_cards = { t = {'Последняя ставка', 'The last stake'}, x = {'Ночь, прокуренная комната. {n} {проиграл|проиграла} вам всё и ставит на стол кольцо матери. У вас на руках верная карта.', 'Night, a smoky room. {n} has lost everything to you and puts a mother\'s ring on the table. You hold the winning card.'},
    o = { { {'Открыть карту', 'Show the card'}, function(p, a) local n = bite(p, 0.06, 25); p.cash = p.cash + n; return L('Кольцо ушло за ', 'The ring went for ') .. V.dollars(n) .. '. ' .. make(a, dice(2) == 1 and 'street' or 'law', 65, 'cards') end },
      { {'Сбросить карту и отдать кольцо', 'Fold and give the ring back'}, function(p, a) p.mood = min(100, (p.mood or 60) + 8); return friend(a) end, {'{n} {надел|надела} кольцо и больше не {играл|играла}. С вами, по крайней мере.', '{n} put the ring on and never played again. Not with you, at least.'} } } },
  fo_court = { t = {'Вы всё видели', 'You saw it all'}, x = {'Грузовик задавил человека, за рулём был племянник богача. Вы единственный свидетель. У дверей суда вас ждут двое: сын богача с конвертом и {n}, {брат|сестра} погибшего.', 'A lorry killed a man, and a rich man\'s nephew was driving. You are the only witness. Two people wait at the court door: the rich man\'s son with an envelope and {n}, the dead man\'s {brother|sister}.'},
    o = { { {'Сказать правду', 'Tell the truth'}, function(p, a) fame(5); local n, f = somebody(nil, false); return L('Племянника посадили. Его зовут ', 'The nephew was jailed. His name is ') .. n .. L(', и он запомнил вас. ', ', and he remembered you. ') .. make({ n = n, f = f }, 'street', 65, 'truth') end },
      { {'Взять конверт и ничего не вспомнить', 'Take the envelope and remember nothing'}, function(p, a) local n = bite(p, 0.15, 40); p.cash = p.cash + n; p.stress = min(100, (p.stress or 0) + 12); return L('В конверте ', 'The envelope held ') .. V.dollars(n) .. '. ' .. make(a, 'law', 75, 'lie') end },
      { {'Не прийти в суд', 'Stay away from court'}, function(p, a) p.mood = max(0, (p.mood or 60) - 10); return make(a, 'law', 45, 'lie') end, {'Дело закрыли. {n} {стоял|стояла} у вашего дома до вечера.', 'The case was dropped. {n} stood outside your house until evening.'} } } },
  fo_shop = { t = {'Через дорогу', 'Across the street'}, x = {'У {g} через дорогу была лавка. Теперь покупатели ходят к вам, а {он|она} стоит на пороге и считает их.', '{n} had a shop across the street. The customers come to you now, and {he|she} stands in the doorway counting them.'},
    o = { { {'Сбросить цены и добить', 'Cut prices and finish it'}, function(p, a) local f = firm(); if f then f.deal = { m = 1.25, w = 12 } end; return L('Двенадцать недель продажи выше на четверть.', 'Sales are a quarter higher for twelve weeks.') .. ' ' .. make(a, 'trade', 65, 'shop') end },
      { {'Договориться, кто чем торгует', 'Agree on who sells what'}, function(p, a) if try(5, 35) then return friend(a) end; return make(a, 'trade', 40, 'shop') end, {'Чай пили долго.', 'It was a long tea.'} },
      { {'Предложить {ему|ей} место у себя', 'Offer {him|her} a job'}, function(p, a) if try(5, 10) then return friend(a) end; return L('«У вас? За прилавком?» Больше с вами не здоровались.', '"For you? Behind a counter?" You were never greeted again.') .. ' ' .. make(a, 'trade', 55, 'shop') end } } },
  fo_love = { t = {'Письмо под дверью', 'A letter under the door'}, x = {'Письмо не вам, а тому, с кем вы живёте. {n} пишет, что ждёт уже три года и будет ждать ещё. Почерк хороший, ошибок нет.', 'The letter is not for you but for the one you live with. {n} writes that {he|she} has waited three years and will wait longer. Good handwriting, no mistakes.'},
    o = { { {'Прочесть его вслух при гостях', 'Read it aloud to your guests'}, function(p, a) p.mood = min(100, (p.mood or 60) + 4); return L('Смеялись все, кроме одного человека за столом.', 'Everybody laughed except one person at the table.') .. ' ' .. make(a, 'power', 75, 'love') end },
      { {'Вернуть письмо и поговорить', 'Return the letter and talk'}, function(p, a) if try(5, 25) then return L('Разговор вышел честный.', 'It was an honest talk.') .. ' ' .. friend(a) end; return make(a, dice(2) == 1 and 'law' or 'power', 45, 'love') end },
      { {'Сжечь и промолчать', 'Burn it and say nothing'}, function(p, a) p.stress = min(100, (p.stress or 0) + 8); return make(a, 'law', 35, 'love') end, {'Ответа не было, и {он|она} {решил|решила}, что знает почему.', 'No answer came, and {he|she} decided {he|she} knew why.'} } } },
})
-- ---------------------------------------------------------------- what an enemy does
local function lose(p, n) n = min(max(0, p.cash), n); p.cash = p.cash - n; return L('Потеряно ', 'You lost ') .. V.dollars(n) .. '.' end
Scene.add({
  fo_news = { t = {'Знакомая фамилия', 'A familiar name'}, x = {'В газете портрет: {n}. Новая должность: {m}. Вы узнали бы это лицо и без подписи.', 'A portrait in the paper: {n}. The new post: {m}. You would have known the face without the caption.'},
    o = { { {'Послать поздравление', 'Send congratulations'}, function() return hate(try(5, 25) and -10 or 4) end, {'Открытку рассматривали на свет.', 'The card was held up to the light.'} },
      { {'Вырезать и повесить на стену', 'Cut it out and pin it to the wall'}, function() local e = S(); e.d = min(100, e.d + 8); return L('Врага надо знать в лицо. Компромат +8.', 'Know your enemy. Dirt +8.') end },
      { {'Завернуть в газету рыбу', 'Wrap fish in it'}, { mood = 6 }, {'Рыба смотрела с укором.', 'The fish looked reproachful.'} } } },
  fo_rumor = { t = {'О вас говорят', 'They talk about you'}, x = {'В лавке замолчали, когда вы вошли. Слух пустил человек с хорошей памятью: {n}. Говорят, вы живёте на чужие деньги и бьёте собак.', 'The shop went quiet when you came in. The rumour comes from someone with a good memory: {n}. They say you live on other people\'s money and beat dogs.'},
    o = { { {'Ответить при всех', 'Answer in public'}, function(p) if try(5, 20) then fame(6); return L('Вы спросили, какую именно собаку. Смеялась вся площадь.', 'You asked which dog exactly. The whole square laughed.') .. ' ' .. hate(4) end; fame(-6); p.stress = min(100, (p.stress or 0) + 8); return L('Чем дольше вы объясняли, тем меньше верили.', 'The longer you explained, the less they believed.') end },
      { {'Не замечать', 'Take no notice'}, { fame = -4, stress = 3 }, {'Через месяц говорили уже о другом. Но не все.', 'In a month they talked of something else. Not all of them.'} },
      { {'Пустить слух погаже', 'Spread a nastier one'}, function() if try(6, 30) then local e = S(); e.d = min(100, e.d + 10); return L(e.f and 'Теперь обсуждают её.' or 'Теперь обсуждают его.', 'Now they discuss the other one.') .. ' ' .. hate(10) end; fame(-8); return L('Узнали, откуда ветер.', 'They found out where it came from.') .. ' ' .. hate(8) end } } },
  fo_boss = { t = {'Анонимное письмо', 'An anonymous letter'}, x = {'Начальник кладёт перед вами письмо без подписи: вы опаздываете, пьёте и выносите гвозди. Почерк вы узнали, {n} всегда {писал|писала} «т» с тремя палочками.', 'The boss lays an unsigned letter before you: you come late, drink and carry off nails. You know the hand: {n}.'},
    o = { { {'Показать табель и мастерскую', 'Show the time sheet and the workshop'}, function(p) local j = V.Jobs.current; if try(4, 25) then p.hasRec = true; return L('Гвозди пересчитали: лишних даже больше. Вам дали рекомендацию.', 'The nails were counted: there were even some extra. You got a recommendation.') end; if j then j.weeklyPay = max(4, round(j.weeklyPay * 0.92)); j.basePay = max(4, round((j.basePay or j.weeklyPay) * 0.92)) end; return L('Осадок остался: жалованье урезали на 8%.', 'The doubt stayed: your pay was cut by 8%.') end },
      { {'Сказать, кто это написал и почему', 'Say who wrote it and why'}, function(p) if try(5, 30) then return L('Начальник вздохнул: у него самого есть такой человек.', 'The boss sighed: he has such a person too.') .. ' ' .. hate(3) end; p.stress = min(100, (p.stress or 0) + 10); return L('«Разбирайтесь дома», сказал начальник.', '"Settle it at home," said the boss.') end },
      { {'Уйти, хлопнув дверью', 'Walk out and slam the door'}, function(p) if V.Jobs.current then V.Jobs.quit() end; p.mood = min(100, (p.mood or 60) + 5); return hate(-6) end, {'Дверь была тяжёлая, хлопок вышел отличный.', 'It was a heavy door and it slammed beautifully.'} } } },
  fo_search = { t = {'Обыск', 'A search'}, x = {'Шесть утра. На пороге трое в форме и {n} с бумагой. «Ищем краденое. Сапоги можете не снимать, мы тоже не будем».', 'Six in the morning. Three men in uniform at the door, and {n} with a paper. "We are looking for stolen goods. Keep your boots on, we shall."'},
    o = { { {'Открыть всё самому', 'Open everything yourself'}, function(p) local dirty = (V.Street and V.Street.get and (V.Street.get().rep or 0) or 0) >= 15 or (p.traits and p.traits.record and dice(3) == 1); for _, f in ipairs(V.Biz.firms) do dirty = dirty or f.illegal end
          if dirty and dice(100) <= 55 then Law.openCase(W.S(V.hero) or 1, L('Хранение краденого', 'Keeping stolen goods'), 80, 60, 10); return L('Нашли то, о чём вы сами забыли. Будет суд.', 'They found something you had forgotten yourself. There will be a trial.') end
          p.mood = max(0, (p.mood or 60) - 4); return L('Перевернули всё, нашли носок, потерянный три года назад.', 'They turned everything over and found a sock lost three years ago.') .. ' ' .. hate(-4) end },
      { {'Позвать адвоката', 'Call a lawyer'}, function(p) local n = bite(p, 0.04, 20); if need(p, n) then return false end; p.cash = p.cash - n; local e = S(); e.d = min(100, e.d + 12); return L('Адвокат нашёл в бумаге две ошибки и взял ', 'The lawyer found two mistakes in the paper and took ') .. V.dollars(n) .. L('. Ошибки пригодятся: компромат +12.', '. The mistakes will be useful: dirt +12.') end },
      { {'Уйти через окно', 'Leave by the window'}, function(p) if dice(100) <= O.run(55) then p.energy = max(0, p.energy - 15); return L('Вы вернулись к обеду. Вещи сложили аккуратнее, чем было.', 'You came back by lunch. Your things were tidier than before.') end; Law.openCase(W.S(V.hero) or 1, L('Неподчинение полиции', 'Resisting the police'), 30, 10, 7); return L('Под окном стоял четвёртый. Будет суд.', 'A fourth one stood under the window. There will be a trial.') end } } },
  fo_fine = { t = {'Мелкий шрифт', 'The small print'}, x = {'Вы перешли улицу, и {n} {насчитал|насчитала} в этом три нарушения. Квитанция уже выписана, на {m}. {Он|Она} готовил{ся|ась}.', 'You crossed the street, and {n} counted three offences in it. The ticket is already written, for {m}. {He|She} came prepared.'},
    o = { { {'Заплатить и поблагодарить', 'Pay and say thank you'}, function(p, a) local s = lose(p, a.v or 10); return s .. ' ' .. hate(-5) end },
      { {'Судиться из-за перехода', 'Go to court over the crossing'}, function(p, a) if try(4, 15) then fame(5); return L('Судья смеялся до слёз и отменил всё. Улицу теперь зовут вашим именем, пока в шутку.', 'The judge laughed to tears and cancelled it all. The crossing is now jokingly named after you.') .. ' ' .. hate(6) end; return lose(p, (a.v or 10) * 2) .. L(' Вдвое, с издержками.', ' Double, with costs.') end } } },
  fo_price = { t = {'Дешевле на копейку', 'A penny cheaper'}, x = {'Напротив вашего дела новая вывеска: {n}. Всё то же самое, но дешевле. Торгует себе в убыток и улыбается вам через стекло.', 'A new sign opposite your business: {n}. The same goods, only cheaper. {He|She} sells at a loss and smiles at you through the glass.'},
    o = { { {'Торговать ещё дешевле', 'Sell cheaper still'}, function(p) local f, e = firm(), S(); local n = f and max(20, round((f.lastSales or 40) * 2)) or 20; if f then f.cash = f.cash - n end; if (f and f.cash or 0) >= 0 then e.r = max(1, e.r - 1); return L('Это стоило ', 'It cost ') .. V.dollars(n) .. L(' из кассы. Напротив не выдержали и закрылись.', ' from the till. They gave up first and closed.') .. ' ' .. hate(12) end; return L('Касса пуста, а напротив всё ещё улыбаются.', 'Your till is empty and they are still smiling opposite.') end },
      { {'Держать цену и качество', 'Keep your price and quality'}, function() local f = firm(); if f then local ok = (f.cond or 5) >= 7; f.deal = { m = ok and 0.92 or 0.75, w = 14 }; return ok and L('Ушли не все: продажи меньше на 8%, недель: 14.', 'Not all left: sales down 8% for 14 weeks.') or L('Дело запущено, покупатели ушли: продажи меньше на четверть, недель: 14.', 'The place is run-down and customers left: sales down a quarter for 14 weeks.') end; return L('Покупатели разделились поровну.', 'The customers split evenly.') end },
      { {'Прийти и поделить улицу', 'Go over and divide the street'}, function() local f = firm(); if try(5, 15) then if f then f.deal = { m = 1.12, w = 20 } end; return L('Цены подняли оба. Покупатели вздохнули, продажи выше на 12%.', 'You both raised prices. Customers sighed; sales are up 12%.') .. ' ' .. hate(-18) end; if f then f.deal = { m = 0.8, w = 12 } end; return L('Вас вывели под руки при покупателях. Продажи меньше на пятую часть.', 'You were led out in front of the customers. Sales are down a fifth.') .. ' ' .. hate(5) end } } },
  fo_master = { t = {'Пустой верстак', 'An empty bench'}, x = {'Лучший мастер положил на стол фартук: {n} платит вдвое. Он извиняется и смотрит в пол.', 'Your best hand laid the apron on the table: {n} pays double. He apologises and looks at the floor.'},
    o = { { {'Заплатить больше · {m}', 'Pay more · {m}'}, function(p, a) local n = a.v or 20; if need(p, n) then return false end; p.cash = p.cash - n; return L('Мастер надел фартук. Остальные вдруг тоже захотели поговорить.', 'He put the apron on again. The others suddenly wanted a talk too.') end },
      { {'Отпустить и пожать руку', 'Let him go and shake hands'}, function() local f = firm(); if f then f.deal = { m = 0.85, w = 8 } end; local e = S(); e.d = min(100, e.d + 15); return L('Восемь недель дело идёт хуже. Зато мастер рассказывает, что видит там: компромат +15.', 'Eight weeks of poor trade. But he tells you what he sees there: dirt +15.') end } } },
  fo_owner = { t = {'Новый хозяин', 'The new owner'}, x = {'Вашу контору купили. Новый хозяин идёт вдоль столов и здоровается с каждым за руку. До вас очередь не дошла: это {n}.', 'Your firm has been bought. The new owner walks along the desks shaking hands with everybody. Not with you: it is {n}.'},
    o = { { {'Работать так, чтобы не придрались', 'Work so that no fault can be found'}, function(p) p.energy = max(0, p.energy - 20); p.stress = min(100, (p.stress or 0) + 12); local j = V.Jobs.current; if j then Hero.gainCraft(p, j.craftId or 3, 4) end; return L('Придраться не вышло. Ремесло выросло, нервы тоже.', 'No fault was found. Your skill grew, and so did your nerves.') .. ' ' .. hate(-8) end },
      { {'Сказать всё при всех и уйти', 'Say it all aloud and leave'}, function(p) if V.Jobs.current then V.Jobs.quit() end; fame(4); p.mood = min(100, (p.mood or 60) + 10); return L('Контора аплодировала стоя. Потом села работать, а вы ушли искать место.', 'The office gave you a standing ovation, then sat down to work while you left to look for a job.') end },
      { {'Попросить забыть старое', 'Ask to forget the past'}, function(p) if try(5, 15) then return L('Долгая пауза. «Садитесь работать».', 'A long pause. "Sit down and work."') .. ' ' .. hate(-22) end; local j = V.Jobs.current; if j then j.weeklyPay = max(4, round(j.weeklyPay * 0.85)); j.basePay = max(4, round((j.basePay or j.weeklyPay) * 0.85)) end; return L('«Я забуду. Бухгалтерия тоже». Жалованье меньше на 15%.', '"I shall forget. So will the cashier." Your pay is down 15%.') end } } },
  fo_permit = { t = {'Не хватает справки', 'One paper short'}, x = {'В управе ваши бумаги лежат на столе, за которым сидит {n}. Не хватает одной справки. Её выдают в соседнем окне, а окно закрыто с войны.', 'At the town hall your papers lie on the desk of {n}. One certificate is missing. It is issued at the next window, which has been shut since the war.'},
    o = { { {'Заплатить «сбор» · {m}', 'Pay the "duty" · {m}'}, function(p, a) local n = a.v or 15; if need(p, n) then return false end; p.cash = p.cash - n; local e = S(); e.d = min(100, e.d + 16); return L('Квитанцию не дали. Зато вы запомнили день и час: компромат +16.', 'No receipt. But you remember the day and the hour: dirt +16.') end },
      { {'Сидеть в коридоре, пока не примут', 'Sit in the corridor until they see you'}, function(p) p.energy = max(0, p.energy - 18); p.stress = min(100, (p.stress or 0) + 8); return try(2, 35) and L('На третий день вас приняли, лишь бы вы ушли. Уборщица болела за вас.', 'On the third day they saw you just to be rid of you. The cleaner was on your side.') or L('Через неделю вам вернули бумаги с пятном от чая.', 'A week later you got the papers back with a tea stain.') .. ' ' .. lose(p, bite(p, 0.03, 8)) end },
      { {'Написать жалобу в столицу', 'Complain to the capital'}, function() if try(4, 10) then local e = S(); e.r = max(1, e.r - 1); return L('Приехала проверка. Окно открыли, а стол врага теперь пониже.', 'An inspection came. The window opened, and your enemy now has a lower desk.') .. ' ' .. hate(14) end; return L('Жалобу переслали тому, на кого вы жаловались.', 'The complaint was forwarded to the person you complained about.') .. ' ' .. hate(6) end } } },
  fo_vote = { t = {'Соперник на выборах', 'A rival at the polls'}, x = {'На столбе рядом с вашим портретом портрет {g}. {n} тоже идёт в мэры и рассказывает городу всё, что помнит о вас. Помнит {он|она} много.', 'Next to your portrait on the post hangs that of {n}, who runs for mayor too and tells the town all {he|she} remembers about you. {He|She} remembers a lot.'},
    o = { { {'Признать всё и рассказать самому', 'Admit it all and tell it yourself'}, function(p) if try(5, 28) then Scene.ext.votes(p, 9); return L('Честность удивила площадь. Голоса +9.', 'Honesty surprised the square. Votes +9.') end; Scene.ext.votes(p, -5); return L('Площадь слушала слишком внимательно. Голоса -5.', 'The square listened too carefully. Votes -5.') end },
      { {'Показать людям бумаги на {v}', 'Show people the papers on {n}'}, function(p) local e = S(); if e.d >= 30 then e.d = e.d - 30; e.r = max(1, e.r - 1); Scene.ext.votes(p, 14); return L('Компромат пригодился. Голоса +14.', 'The dirt came in useful. Votes +14.') .. ' ' .. hate(15) end; Scene.ext.votes(p, -6); return L('Показывать оказалось нечего, и это заметили. Голоса -6.', 'There was nothing to show, and people noticed. Votes -6.') end },
      { {'Говорить только о городе', 'Speak only of the town'}, { votes = 3, energy = -8 }, {'Скучно, зато по делу.', 'Dull, but to the point.'} } } },
  fo_audit = { t = {'Ревизор по призванию', 'A born auditor'}, x = {'В вашей приёмной {n} с портфелем и мандатом. «Я так, посмотреть. Покажите, где лежат книги за прошлый год».', '{n} sits in your reception with a briefcase and a warrant. "Just having a look. Show me last year\'s books."'},
    o = { { {'Показать всё до последней скрепки', 'Show everything to the last paper clip'}, function(p) local M = V.Mayor; if M and M.took > 0 then M.susp = min(100, M.susp + 22); return L('Одна страница склеена. Её аккуратно подержали над паром. Подозрений больше.', 'One page was glued. It was held over steam with care. Suspicion grows.') end; if Pol.mayorCid > 0 then Pol.changeApproval(Pol.mayorCid, 6) end; return L('Скрепки сошлись. Город узнал, что мэр чист: одобрение +6.', 'The clips added up. The town learned that its mayor is clean: approval +6.') .. ' ' .. hate(-6) end },
      { {'Угостить обедом и показать парк', 'Offer lunch and a walk in the park'}, function(p) if try(5, 25) then return L('Парк понравился. Книги подождут.', 'The park was a success. The books can wait.') .. ' ' .. hate(-4) end; local M = V.Mayor; if M then M.susp = min(100, M.susp + 10) end; return L('Обед записали в протокол, с ценой супа.', 'The lunch went into the report, with the price of the soup.') end } } },
  fo_night = { t = {'Фонарь не горит', 'The lamp is out'}, x = {'Переулок, два силуэта и голос, который вы узнали бы из тысячи. {n}: «Давно не виделись. Кошелёк потом, сначала поговорим».', 'A lane, two shapes and a voice you would know among a thousand. {n}: "Long time no see. The purse can wait; let us talk first."'},
    o = { { {'Драться', 'Fight'}, function(p) local ok = dice(100) <= clamp(18 + (p.stats[1] + p.stats[2]) * 4 + fl(Hero.craftLevel(p, 24) / 3) - S().r * 6, 8, 85); if ok then V.Street.name(4); p.health = max(8, p.health - 6); return L('Второй убежал сразу. Первый ушёл сам, хромая и запоминая.', 'The second ran at once. The first left limping and remembering.') .. ' ' .. hate(6) end; V.Body.hurt(p, ({ 'ribs', 'arm', 'head' })[dice(3)], L('Ночной разговор.', 'A talk at night.')); return L('Говорили недолго. ', 'The talk was short. ') .. lose(p, bite(p, 0.12, 10)) end },
      { {'Бежать', 'Run'}, function(p) if dice(100) <= O.run(58) then p.energy = max(0, p.energy - 20); return L('Вы бежали так, что обогнали трамвай.', 'You ran so fast you overtook a tram.') end; p.health = max(8, p.health - 12); return L('Догнали у моста. ', 'They caught you at the bridge. ') .. lose(p, bite(p, 0.1, 8)) end },
      { {'Отдать кошелёк и выслушать', 'Hand over the purse and listen'}, function(p) return lose(p, bite(p, 0.15, 10)) .. ' ' .. hate(-12) end, {'Слушать пришлось долго. Кое в чём {он|она} {прав|права}.', 'You listened for a long time. About some things {he|she} is right.'} } } },
  fo_burn = { t = {'Запах керосина', 'A smell of paraffin'}, x = {'Ночью горело ваше добро. Соседи передавали вёдра и не смотрели вам в глаза. На углу видели {v}.', 'Your property burned at night. The neighbours passed buckets and avoided your eyes. {n} was seen at the corner.'},
    o = { { {'Искать доказательства', 'Look for evidence'}, function(p) F.burn(); p.energy = max(0, p.energy - 15); if try(4, 12) then local e = S(); e.d = min(100, e.d + 40); return L('Канистра, а на ней отпечаток большого пальца. Компромат +40.', 'A can with a thumbprint on it. Dirt +40.') end; return L('Всё ценное смыли пожарные.', 'The firemen washed away everything of value.') end },
      { {'Ответить тем же', 'Answer in kind'}, function(p) F.burn(); if O.hit((O.sneak(48))) then local e = S(); e.r = max(1, e.r - 1); return L('Вторая ночь была светлее первой. Враг потерял больше вас.', 'The second night was brighter than the first. Your enemy lost more than you.') .. ' ' .. hate(22) end; Law.openCase(W.S(V.hero) or 1, L('Поджог', 'Arson'), 150, 400, 7); return L('Вас ждали с фонарями. Будет суд.', 'They were waiting with lanterns. There will be a trial.') .. ' ' .. hate(10) end },
      { {'Чинить молча', 'Repair it in silence'}, function(p) F.burn(); fame(5); return L('Город смотрел, как вы таскаете доски. Помогать пришли девять человек.', 'The town watched you carry the planks. Nine people came to help.') end } } },
  -- turns of fate
  fo_down = { t = {'На скамейке', 'On a bench'}, x = {'Дождь, скамейка у вокзала. {n} сидит без шляпы и без всего, что нажил{|а}. {Его|Её} обобрали свои же. {Он|Она} вас {увидел|увидела} и не {отвернулся|отвернулась}.', 'Rain, a bench by the station. {n} sits without a hat and without everything {he|she} had made. {His|Her} own people robbed {him|her}. {He|She} saw you and did not turn away.'},
    o = { { {'Сесть рядом и помочь · {m}', 'Sit down and help · {m}'}, function(p, a) local n = a.v or 20; if need(p, n) then return false end; p.cash = p.cash - n; p.mood = min(100, (p.mood or 60) + 8); return hate(-45) end, {'Долго молчали. Потом {он|она} {спросил|спросила}: «Зачем?» Вы и сами не знали.', 'You were silent for a long time. Then {he|she} asked: "Why?" You did not know yourself.'} },
      { {'Пройти мимо', 'Walk past'}, function() return hate(-6) end, {'Зонт вы всё-таки оставили на соседней скамейке.', 'Still, you left your umbrella on the next bench.'} },
      { {'Рассказать об этом всему городу', 'Tell the whole town'}, function() local e = S(); e.r = max(1, e.r - 1); fame(-3); return hate(25) end, {'Смеялись охотно. Кто-то смотрел на вас иначе, чем раньше.', 'They laughed willingly. Somebody looked at you differently than before.'} } } },
  fo_peace = { t = {'Две рюмки', 'Two glasses'}, x = {'{n} стоит на пороге с бутылкой и без свиты. «Столько лет. Я уже не помню, с чего началось. Вы помните?»', '{n} stands at your door with a bottle and no escort. "So many years. I cannot recall how it began. Can you?"'},
    o = { { {'«Не помню. Заходите»', '"No. Come in"'}, function(p, a) return F.peace(p) end },
      { {'«Помню всё» и закрыть дверь', '"I remember everything" and shut the door'}, function(p) return hate(40) end, {'Бутылку оставили на ступеньке. Она простояла до весны.', 'The bottle was left on the step. It stood there until spring.'} } } },
  fo_kin = { t = {'Дети всё решили', 'The children have decided'}, x = {'{m} сияет и держит за руку чужого взрослого ребёнка. Фамилию вы узнали раньше, чем её назвали. {n} сидит напротив и тоже не {рад|рада}.', '{m} is beaming and holds somebody\'s grown child by the hand. You knew the surname before it was spoken. {n} sits opposite and is not happy either.'},
    o = { { {'Благословить обоих', 'Bless them both'}, function(p, a) local k = V.Family.kids[a.k or 0]; if k then k.bond = min(100, (k.bond or 50) + 25) end; return L('На свадьбе вас посадили рядом. К третьему тосту говорили о внуках.', 'You were seated together at the wedding. By the third toast you spoke of grandchildren.') .. ' ' .. F.peace(p, true) end },
      { {'«Только не с ними»', '"Anyone but them"'}, function(p, a) local k = V.Family.kids[a.k or 0]; if k then k.bond = max(0, (k.bond or 50) - 35) end; p.stress = min(100, (p.stress or 0) + 12); return hate(18) end, {'Дверью хлопнули так, что упала фотография.', 'The door slammed so hard that a photograph fell.'} } } },
  fo_ally = { t = {'Старый враг заходит на чай', 'An old enemy drops in for tea'}, x = {'{n} сидит на вашей кухне и ругает погоду. Потом ставит чашку: «Вам ведь что-то нужно. Говорите, пока я в духе».', '{n} sits in your kitchen and scolds the weather. Then the cup is put down: "You need something. Speak while I am in the mood."'},
    o = { { {'Попросить помощи в деле', 'Ask for help'}, function(p) local e = S(); local lc = Law.legalCase
          if e.p == 'law' and lc then lc.prisonDays = max(3, round(lc.prisonDays * 0.5)); lc.fine = round(lc.fine * 0.5); return L('Две страницы из вашего дела потерялись. Срок и штраф вдвое меньше.', 'Two pages of your case were lost. Term and fine are halved.') end
          local f = firm(); if e.p == 'trade' and f then f.deal = { m = 1.3, w = 12 }; return L('Вам прислали покупателей: двенадцать недель продажи выше на треть.', 'Customers were sent your way: sales up by a third for twelve weeks.') end
          if e.p == 'power' then fame(14); p.hasRec = true; return L('Одно слово в нужном кабинете. Известность +14, есть рекомендация.', 'One word in the right office. Fame +14 and a recommendation.') end
          local n = 15 * e.r + dice(20); p.cash = p.cash + n; return L('На столе остался конверт: ', 'An envelope was left on the table: ') .. V.dollars(n) .. '.' end },
      { {'Ничего не нужно, пейте чай', 'Nothing, drink your tea'}, { mood = 12, stress = -12 }, {'Вспоминали, как ненавидели друг друга. Хорошее было время.', 'You recalled how you hated each other. Those were good times.'} } } },
  fo_end = { t = {'Последний счёт', 'The last score'}, x = {'Столько лет. Мост, туман, и {n} {пришёл один|пришла одна}, как и вы. «Давайте закончим. Одному из нас пора отдохнуть».', 'So many years. A bridge, fog, and {n} has come alone, as you have. "Let us finish this. One of us should have a rest."'},
    o = { { {'Бросить оружие в воду', 'Throw your weapon into the water'}, function(p) if try(5, 35) then return L('Второй всплеск раздался через минуту.', 'A second splash came a minute later.') .. ' ' .. F.peace(p) end; V.Body.hurt(p, 'ribs', L('Мост в тумане.', 'A bridge in the fog.')); return L('Второго всплеска не было. Вас нашли утром рыбаки.', 'There was no second splash. Fishermen found you in the morning.') .. ' ' .. hate(-20) end },
      { {'Стрелять', 'Shoot'}, function(p) local ok = dice(100) <= clamp(30 + (p.stats[3] + p.stats[6]) * 3, 20, 80)
          if ok then local e = S(); V.Past.add(L('Мост в тумане. Обратно вернулся один человек: вы. ', 'A bridge in the fog. Only one came back: you. ') .. e.n .. '.', true); F.gone('shot'); if dice(100) <= 45 then Law.openCase(W.S(V.hero) or 1, L('Убийство', 'Murder'), 300, 90, 14); return L('Стало очень тихо. Рыбак на берегу всё видел. Будет суд.', 'It became very quiet. A fisherman on the bank saw it all. There will be a trial.') end; return L('Стало очень тихо. Туман никому ничего не сказал.', 'It became very quiet. The fog told nobody anything.') end
          if dice(100) <= 35 then V.Body.die('duel', L('Мост в тумане. Выстрел был один, и не ваш.', 'A bridge in the fog. There was one shot, and it was not yours.')); return L('Выстрел был один.', 'There was one shot.') end
          V.Body.hurt(p, 'ribs', L('Выстрел на мосту.', 'A shot on the bridge.')); return L('Оба промахнулись мимо главного. Вражда кончилась там же, на мосту.', 'Both missed what mattered. The feud ended there, on the bridge.') .. ' ' .. hate(-60) end },
      { {'Выйти на свет: у вас всё записано', 'Step into the light: you have it all in writing'}, function(p) local e = S(); if e.d >= 50 then e.d = 0; e.r = 1; e.away = now() + 1460; V.Past.add(L('Старый враг сел на четыре года: ', 'The old enemy got four years: ') .. e.n .. '.', true); return L('Папка была толстая. Суд дал четыре года.', 'It was a thick folder. The court gave four years.') end; return L('Папка была тонкая. Над ней посмеялись.', 'It was a thin folder. It was laughed at.') .. ' ' .. hate(8) end } } },
  fo_dead = { must = true, t = {'Некролог', 'An obituary'}, x = {'{n}. Чёрная рамка, хорошая фотография, {m}. Вы прочли дважды и поняли, что не знаете, чему радоваться.', '{n}. A black border, a good photograph, {m}. You read it twice and found you did not know what to be glad about.'},
    o = { { {'Прийти на похороны', 'Go to the funeral'}, function(p) fame(5); p.stress = max(0, (p.stress or 0) - 15); F.heir = nil; return L('Вдова и дети смотрели на вас. Потом подвинулись на скамье.', 'The family looked at you. Then they made room on the bench.') end },
      { {'Послать венок без подписи', 'Send a wreath with no name'}, { mood = -4, stress = -8 }, {'Все поняли, от кого он.', 'Everybody knew who it was from.'} },
      { {'Открыть бутылку', 'Open a bottle'}, function(p) p.mood = max(0, (p.mood or 60) - 6); F.heir = { F.e and F.e.n or '?', F.e and F.e.p or 'law', now() + 500 + dice(900) }; return L('Пилось плохо. Под окнами остановился молодой человек с той же фамилией, постоял и ушёл.', 'It did not go down well. A young person with the same surname stopped under your window, stood there and left.') end } } },
})
-- ---------------------------------------------------------------- endings
function F.burn()
  local f = firm(); if f then f.cond = max(1, f.cond - 3); return end
  local h = V.Items.ownedHome[W.S(V.hero) or 0]; if h then h.cond = max(1, (h.cond or 8) - 3) end
end
function F.gone(st) local e = F.e; if not e then return end; e.st = st; e.end_ = now(); F.next = now() + 1500 + dice(1200) end
function F.peace(p, kin)
  local e = F.e; if not e then return L('Мир.', 'Peace.') end
  e.h = 0; F.gone(kin and 'kin' or 'peace'); F.ally = now() + 200
  Know.addContact(e.n, kin and L('родня','a relative') or F.title(e), W.S(V.hero) or e.c, 50)
  p.stress = max(0, (p.stress or 0) - 20)
  V.Past.add((kin and L('Враг стал роднёй: ', 'An enemy became a relative: ') or L('Помирились после долгой вражды: ', 'Reconciled after a long feud: ')) .. e.n .. '.', true)
  return L('Вражда кончилась. Теперь у вас есть должник и собеседник.', 'The feud is over. Now you have someone who owes you and someone to talk to.')
end
-- ---------------------------------------------------------------- time
local function push(k, a) local e = S(); a = a or {}; a.n, a.f, a.c = a.n or e.n, a.f == nil and e.f or a.f, W.S(V.hero); return Scene.push(k, a) end
local function money(share, low) local n = bite(V.person, share, low); return { m = V.dollars(n), v = n } end
function F.meet() -- a first clash, fitting the life the hero leads
  local can = { 'fo_till', 'fo_cards', 'fo_court' }
  if V.Jobs.current and (V.Jobs.current.weeksWorked or 0) >= 6 then can[#can + 1] = 'fo_post'; can[#can + 1] = 'fo_post' end
  if firm() then can[#can + 1] = 'fo_shop'; can[#can + 1] = 'fo_shop' end
  if V.Family and V.Family.p and V.Family.p.st >= 1 then can[#can + 1] = 'fo_love' end
  local n, f = somebody()
  if Scene.push(can[dice(#can)], { n = n, f = f, c = W.S(V.hero) }) then F.next = now() + 260 + dice(200) end
end
function F.options() -- what may come next
  local e, p, can = S(), V.person, { 'fo_rumor' }
  local function add(k, n) if k ~= e.last then for _ = 1, n or 1 do can[#can + 1] = k end end end
  local j, f, home = V.Jobs.current, firm(), V.Items.ownedHome[W.S(V.hero) or 0]
  if Pol.mayorCid > 0 then add('fo_audit', 3) end
  if j and Pol.mayorCid == 0 then add('fo_boss') end
  if e.p == 'law' then add('fo_fine', 2); if e.r >= 2 then add('fo_search', 3) end
  elseif e.p == 'trade' then if f then if V.Biz.retail(f) then add('fo_price', 3) end; add('fo_master', 2) elseif j and e.r >= 3 then add('fo_owner', 3) end
  elseif e.p == 'power' then if f or home then add('fo_permit', 3) end
  else add('fo_night', 3); if (f or home) and e.h >= 55 then add('fo_burn', 2) end end
  return can
end
function F.act()
  local e, p = F.e, V.person
  F.next = now() + 280 + dice(220) - e.h
  local grown; for i, k in ipairs(V.Family and V.Family.kids or {}) do if not e.kin and V.Family.kidAge(k) >= 19 and not k.away then grown = i end end
  if grown and dice(3) == 1 then e.kin = 1; return push('fo_kin', { m = V.Family.kids[grown].n, k = grown }) end
  if e.h <= 18 then return push('fo_peace') end
  if e.r == 4 and e.h >= 60 and now() - e.b >= 4000 and not e.fin then e.fin = 1; e.used = {}; return push('fo_end') end
  if e.weak then e.weak = nil; return push('fo_down', money(0.08, 12)) end
  -- nobody plays the same trick more than three times; when the tricks run out the feud has to end
  local can, used = {}, e.used or {}; e.used = used
  for _, k in ipairs(F.options()) do if (used[k] or 0) < 3 then can[#can + 1] = k end end
  if not can[1] then e.used = {}; F.next = now() + 700 + dice(400); return push(e.h >= 50 and 'fo_end' or 'fo_peace') end
  local k = can[dice(#can)]
  used[k] = (used[k] or 0) + 1; e.last = k; note(T(Scene.defs[k].t))
  local x = (k == 'fo_fine' or k == 'fo_permit') and money(0.03, 8) or k == 'fo_master' and money(0.05, 20) or nil
  return push(k, x)
end
local function week(p)
  local cid = W.S(V.hero)
  if not p.alive or V.noEvents or not cid or Scene.q[1] or (Law.prisonDays or 0) > 0 or V.Trip and V.Trip.away() or V.Army and V.Army.f then return end
  local e = F.e
  if F.heir and now() >= F.heir[3] and not F.alive() then
    local h = F.heir; F.heir = nil; local n, f = somebody(h[1]:match('%S+$'), false)
    make({ n = n, f = f }, h[2], 45, 'blood', nil, 2); F.e.by = V.year - 26
    push('fo_news', { m = F.title() }); return
  end
  if not e or e.st then
    if e and (e.st == 'peace' or e.st == 'kin') and now() >= (F.ally or 0) and dice(4) == 1 then F.ally = now() + 700 + dice(500); push('fo_ally'); return end
    if now() >= F.next and Hero.age(p) >= 18 and Hero.age(p) < 68 then F.meet() end
    return
  end
  if (e.away or 0) > now() or (e.quiet or 0) > now() then return end
  local c = V.Mayor and V.Mayor.camp
  if c and c.cid == cid and e.p == 'power' and e.voted ~= c.day then e.voted = c.day; push('fo_vote'); return end
  if e.news then e.news = nil; if push('fo_news', { m = F.title() }) then return end end
  if now() >= F.next and W.C(V.hero) == (W.Cities()[e.c] or {}).country then F.act() end
end
local function year()
  local e = F.e
  if not e or e.st == 'dead' or e.st == 'shot' then return end
  local a = F.age(e)
  if a > 58 and dice(100) <= (a - 57) * 1.3 then local feud = not e.st; F.gone('dead'); V.Past.add(L('Умер старый враг: ', 'The old enemy has died: ') .. e.n .. '.', true); if feud then push('fo_dead', { m = F.title(e) }) end; return end
  if e.st or (e.away or 0) > now() then return end
  if e.r < 4 and dice(100) <= 30 then e.r = e.r + 1; if e.r > (e.top or 1) then e.top = e.r; e.news = 1 end; V.log(L('Враг', 'Enemy'), e.n .. L(': теперь ', ': now ') .. F.title(e) .. '.'); note(L('Новая должность: ', 'A new post: ') .. F.title(e))
  elseif dice(100) <= 12 then e.weak = 1; e.r = max(1, e.r - 1) end
  e.h = max(0, e.h - 1)
end
-- a judge who remembers you, a mayor's rival
local mercy = Law.mercy
function Law.mercy(lc)
  local n, why = mercy(lc); local e = F.e
  if e and e.p == 'law' and e.r >= 3 and e.st ~= 'dead' and e.st ~= 'shot' and (W.Cities()[e.c] or {}).country == lc.country then n = e.st and n + 12 or (e.away or 0) <= now() and round(n * 0.6) or n end
  return n, why
end
-- ---------------------------------------------------------------- the hero strikes back
local function cost() return max(12, round(V.person.cash * 0.02)) * S().r end
F.DO = {
  { {'Позвать на разговор','Invite to a talk'}, function(e) return clamp(38 + V.person.stats[5] * 5 - fl(e.h / 2), 5, 90) end, nil, function(p, e, ok) return ok and L('Говорили до закрытия. Ни разу не крикнули.', 'You talked until closing time. Nobody shouted.') .. ' ' .. hate(-16) or L('Первые десять минут шло хорошо.', 'The first ten minutes went well.') .. ' ' .. hate(5) end },
  { {'Собирать компромат','Dig for dirt'}, function() return clamp(40 + V.person.stats[4] * 5, 20, 92) end, cost, function(p, e, ok) local n = ok and 18 + dice(14) or 4; e.d = min(100, e.d + n); return (ok and L('Нашёлся человек с памятью и счётной книгой.', 'A person with a memory and an account book was found.') or L('Одни сплетни.', 'Nothing but gossip.')) .. L(' Компромат +', ' Dirt +') .. n .. '.' end },
  { {'Отдать компромат в газету','Give the dirt to the papers'}, function() return 100 end, nil, function(p, e) e.d = e.d - 40; e.r = max(1, e.r - 1); fame(4); return L('Весь город читал вслух. Враг потерял должность.', 'The whole town read it aloud. Your enemy lost the post.') .. ' ' .. hate(14) end, 40 },
  { {'Показать компромат и потребовать тишины','Show the dirt and demand quiet'}, function(e) return clamp(50 + e.d / 3, 20, 90) end, nil, function(p, e, ok) if ok then e.quiet = now() + 730; return L('Два года вас не тронут.', 'You will be left alone for two years.') end; e.d = e.d - 20; return L('Папку вырвали из рук.', 'The folder was torn from your hands.') .. ' ' .. hate(10) end, 40 },
  { {'Передать папку прокурору','Take the folder to the prosecutor'}, function(e) return clamp(30 + fl(e.d / 2), 20, 85) end, nil, function(p, e, ok) e.d = 0; if ok then e.away = now() + 1095; e.r = max(1, e.r - 2); V.Past.add(L('Враг осуждён на три года: ', 'The enemy got three years: ') .. e.n .. '.', true); return L('Три года тюрьмы. Выйдет злее.', 'Three years in prison, to come out angrier.') .. ' ' .. hate(20) end; return L('Папка потерялась между двумя столами.', 'The folder was lost between two desks.') .. ' ' .. hate(15) end, 80 },
  { {'Нанять хулиганов','Hire some thugs'}, function(e) return clamp((O.sneak(52)) - e.r * 4, 10, 85) end, cost, function(p, e, ok) if ok then e.r = max(1, e.r - 1); return L('Витрины, зубы и репутация. Чинить будут долго.', 'Windows, teeth and reputation. Repairs will take long.') .. ' ' .. hate(20) end; Law.openCase(W.S(V.hero) or 1, L('Угрозы и вымогательство', 'Threats and extortion'), 80, 60, 7); return L('Хулиганы назвали вашу фамилию раньше, чем их спросили. Будет суд.', 'The thugs gave your name before they were asked. There will be a trial.') .. ' ' .. hate(12) end },
}
function F.ready() return F.alive() and now() - (S().did or -99) >= 28 end
function F.doit(i)
  local d, e, p = F.DO[i], F.e, V.person
  if not F.alive() or not F.ready() or (e.away or 0) > now() or e.d < (d[5] or 0) then return false end
  if not W.S(V.hero) then V.err = L('Это делается в городе.', 'This is done in a town.'); return false end
  local n = d[3] and d[3]() or 0
  if need(p, n) or not V.Week.spend(120) then return false end
  return App.tx(function()
    p.cash = p.cash - n; e.did = now()
    local s = d[4](p, e, dice(100) <= d[2](e)); V.log(L('Враг', 'Enemy'), T(d[1]) .. '. ' .. s); note(T(d[1])); F.say = s
    return true
  end)
end
local function mood(e) return e.st == 'dead' and L('в могиле', 'in the grave') or e.st == 'shot' and L('остался на мосту', 'stayed on the bridge') or e.st == 'kin' and L('теперь родня', 'a relative now') or e.st and L('теперь друг', 'a friend now')
  or (e.away or 0) > now() and L('в тюрьме', 'in prison') or (e.quiet or 0) > now() and L('притих', 'lying low') or e.h >= 75 and L('ненавидит', 'hates you') or e.h >= 45 and L('не простил', 'has not forgiven') or e.h >= 20 and L('косится', 'looks askance') or L('почти остыл', 'has almost cooled')  end
local function draw()
  local e = F.e; if not e then V.screen = 'deals'; return end
  V.header(L('Враг', 'Enemy'), mood(e))
  V.card(8, 68, 116, 124); V.Face.who(13, 74, 1.06, { name = e.n, cid = e.c, fem = e.f, age = F.age(e) })
  V.bold(136, 74, e.n, 330, 22); V.wrapAt(cap(F.title(e)) .. ', ' .. F.age(e) .. L(' л.', ' y'), 136, 102, 330, 21, 2)
  V.text(136, 148, L('Вражда ', 'Feud ') .. e.h .. '/100', 160, 18); V.text(300, 148, L('Компромат ', 'Dirt ') .. e.d .. '/100', 168, 18)
  V.box(136, 172, 150, 12); V.ink(136, 172, fl(e.h * 1.5), 12); V.box(300, 172, 150, 12); V.ink(300, 172, fl(e.d * 1.5), 12)
  local y = V.wrap(Scene.say(WHY[e.why] or WHY.blood, { f = e.f, n = e.n }), 202, 444, 22, 2) + 4
  if F.say then y = V.wrap(F.say, y, 444, 22, 4) + 6
  else for k = #e.hist, max(1, #e.hist - 2), -1 do V.bold(16, y, tostring(e.hist[k][1]), 56, 17); V.text(78, y, e.hist[k][2], 384, 17); y = y + 23 end end
  if e.st then V.bottom(V.go('deals')); return end
  y = max(y + 6, 330)
  if (e.away or 0) > now() then V.wrap(L('Враг за решёткой. Вернётся ', 'Your enemy is behind bars and will be back in ') .. (V.year + fl((e.away - now()) / 365)) .. L(' года или чуть позже.', ' or a bit later.'), y, 444, 24); V.bottom(V.go('deals')); return end
  if not F.ready() then V.text(16, y, L('Следующий ход через дней: ', 'Your next move in days: ') .. 28 - now() + e.did, 448, 18); V.bottom(function() F.say = nil; V.screen = 'deals' end); return end
  V.text(16, y, L('Ваш ход, один раз в четыре недели:', 'Your move, once in four weeks:'), 448, 18); y = y + 26
  for i, d in ipairs(F.DO) do
    local lock = e.d < (d[5] or 0)
    local s = lock and L('нужно компромата ', 'dirt needed ') .. d[5] or (d[3] and V.dollars(d[3]()) .. ' · ' or '') .. (d[2](e) < 100 and L('удача ', 'odds ') .. round(d[2](e)) .. '%' or L('наверняка', 'for sure'))
    if lock then V.card(8, y, 464, 48) else V.btn(8, y, 464, 48, '', function() F.doit(i) end) end
    V.bold(18, y + 4, T(d[1]), 444, 18); V.text(18, y + 25, s, 444, 16); y = y + 53
  end
  V.bottom(function() F.say = nil; V.screen = 'deals' end)
end
App.reg('foe', {
  reset = function() F.e, F.next, F.heir, F.ally, F.say = nil, 90 + dice(160), nil, nil, nil end,
  week_end = week, year_end = year,
  extra = function() return { e = F.e, n = F.next, h = F.heir, a = F.ally } end,
  setExtra = function(x) F.e, F.next, F.heir, F.ally, F.say = x.e, x.n or now() + 120, x.h, x.a, nil; if F.e then F.e.hist = F.e.hist or {} end end,
  deal_cards = function(cards) local e = F.e; if e then cards[#cards + 1] = { L('Враг: ', 'Enemy: ') .. e.n .. ' · ' .. mood(e), function() F.say = nil; V.screen = 'foe' end } end end,
  screens = { foe = draw },
})
