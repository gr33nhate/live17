-- 63_clan.lua: the world remembers those who lived before, and a family becomes a house. Finished lives lie in a small file of their own;
-- later heroes meet their streets, debts, ghosts and songs. An heir inherits a name with its honour, a will and one thing from the drawer
local V = App.V
local fl, min, max, round, clamp = App.math.fl, App.math.min, App.math.max, App.math.round, App.math.clamp
local L = V.L
local W, Law, Scene, Pol, Hero, K, Store = V.World, V.EduLaw, V.Scene, V.Politics, V.Hero, V.Tale, V.Store
local dice, page = Scene.dice, K.page
local function T(v) return L(v[1], v[2]) end
local function now() return V.elapsed or 0 end
-- s: m marks of this life { mayor, top money, weeks in prison, opus }; heads of the family { n, f, b, d, k, w }; hon -100..100; will { k, by, n }; relic; used pages
local H = { s = { m = {}, heads = {}, hon = 0, used = {} } }; V.Clan = H
local KIND = { mayor = {'мэр','mayor'}, opus = {'мастер','maker'}, rich = {'богач','rich person'}, crook = {'гроза округи','terror of the district'}, star = {'любимец публики','darling of the public'}, poor = {'человек без гроша','person without a cent'}, plain = {'тихий человек','quiet person'} }
H.KIND = KIND
function H.hall() if not H.l then H.l = Store.kept('hall'); local l = {}; for i = 1, 40 do if H.l[i] then l[#l + 1] = H.l[i] end end; H.l = l end; return H.l end
function H.kind()
  local m, p = H.s.m, V.person
  local st = V.Street and V.Street.get().rep or 0
  return m.mayor and 'mayor' or m.opus and 'opus' or (m.top or 0) >= 50000 and 'rich' or ((m.cell or 0) >= 52 or st >= 50) and 'crook' or (m.fame or 0) >= 60 and 'star' or p.cash < 40 and #V.Items.allProps() == 0 and 'poor' or 'plain'
end
function H.bury()
  local p, l = V.person, H.hall(); local kind = H.kind(); H.s.k0 = kind -- the heir comes when the rest is already swept away
  for i = #l, 1, -1 do if l[i].n == p.name and l[i].d == V.year and l[i].b == (p.birthY or 1900) then table.remove(l, i) end end -- a dead life opened again is the same life
  l[#l + 1] = { n = p.name, f = p.sex == 2, b = p.birthY or 1900, d = V.year, k = kind, c = W.shortPlace(V.hero), w = H.s.m.opus, g = V.gid or 0 }
  while #l > 14 do table.remove(l, 1) end
  H.l = l; Store.keep('hall', l)
end
local check = Law.checkDeathBio
function Law.checkDeathBio(...)
  local was = Law.bioSaved; local r = check(...)
  if not was and Law.bioSaved then H.bury() end
  return r
end

-- ================================================================ those who lived before
page('wo_street', {'Новая табличка','A new sign'}, {'На вашей улице меняют таблички. Теперь это улица имени: {n}. Мастер прибил её вверх ногами и говорит, что так заметнее.','They are changing the signs in your street. It is named after {n} now. The workman nailed the sign upside down and says it is easier to notice.'}, {
  { {'Рассказать, кто это был','Tell people who that was'}, function(p, a) if K.try(5, 25) then K.fame(6); return {'Вы знали больше, чем экскурсовод. Откуда, вы и сами не поняли. Вам хлопали.','You knew more than the guide. How, you could not say yourself. They clapped.'} end; return {'Вы перепутали годы, но с таким чувством, что их исправили на табличке.','You got the years wrong, but with such feeling that they corrected the sign.'} end, { mood = 8 } },
  { {'Перевернуть табличку ночью','Turn the sign round at night'}, {'Под табличкой была старая надпись углём: «Я тут жил. Было весело». Вы прибили сверху, осторожно.','Under the sign there was an old line in charcoal: "I lived here. It was fun." You nailed the sign back over it, gently.'}, { mood = 10, stress = -8 } } })
page('wo_bust', {'Памятник без носа','A statue with no nose'}, {'На площади стоит памятник: {n}. Нос отбит, на голове голубь. Голубь сидит с таким видом, будто памятник поставили ему.','On the square stands a statue of {n}. The nose is gone, and there is a pigeon on the head. The pigeon looks as if the statue were his.'}, {
  { {'Вылепить новый нос','Model a new nose'}, {'Нос вышел ваш. Теперь памятник смотрит на вас с подозрением, и прохожие тоже.','It came out as your own nose. Now the statue looks at you with suspicion, and so do the passers-by.'}, { fame = 5, mood = 6 } },
  { {'Поговорить с памятником','Have a talk with the statue'}, {'Вы пожаловались на жизнь. Голубь слушал внимательно и один раз кивнул.','You complained about life. The pigeon listened closely and nodded once.'}, { stress = -14 } } })
page('wo_book', {'Параграф девятый','Paragraph nine'}, {'Соседский школьник учит урок: «{n}. Годы жизни: спросить у мамы. {Прославился|Прославилась} усами и честностью». Всё неправда, и вы это откуда-то знаете.','The boy next door is learning his lesson: "{n}. Years: ask Mum. Famous for a moustache and honesty." None of it is true, and somehow you know it.'}, {
  { {'Написать издателям','Write to the publishers'}, function() if K.try(4, 22) then K.fame(4); return L('В новом издании усы убрали. Вам прислали гонорар ', 'The new edition has no moustache. They sent you a fee: ') .. K.gain(25 + dice(40)) .. '.' end; return {'Вам ответили, что усы утверждены министерством.','They replied that the moustache had been approved by the ministry.'} end },
  { {'Рассказать мальчику, как было','Tell the boy how it really was'}, {'Он получил двойку и лучшую историю в классе. Двойкой гордится.','He got the worst mark and the best story in the class. He is proud of the mark.'}, { mood = 12 } } })
page('wo_chest', {'Жестянка под полом','A tin under the floor'}, {'Под половицей нашлась жестянка. На крышке нацарапано: {n}. Внутри что-то звенит и пахнет мятой.','Under a floorboard there was a tin. {n}, says the scratched lid. Something jingles inside and smells of mint.'}, {
  { {'Открыть','Open it'}, function(p, a) local n = a.v or 120; return L('Деньги, леденец и записка: «Кто нашёл, тот и наследник. Леденец не есть». Ваши ', 'Money, a sweet and a note: "Finders are heirs. Do not eat the sweet." You have ') .. K.gain(n) .. '.' end, { mood = 8 } },
  { {'Отнести в музей','Take it to the museum'}, {'Жестянка лежит под стеклом, рядом ваша фамилия мелким шрифтом. Леденец съел директор.','The tin lies under glass with your name beside it in small print. The director ate the sweet.'}, { fame = 9 } },
  { {'Положить обратно и добавить своё','Put it back and add something'}, {'Вы добавили пуговицу и письмо тому, кто найдёт. Половица скрипнула довольно.','You added a button and a letter for whoever finds it. The floorboard creaked contentedly.'}, { mood = 10, stress = -10 } } })
page('wo_ghost', {'Комната тринадцать','Room thirteen'}, {'В гостинице говорят, что в тринадцатом номере ходит {n}. Не пугает, а ищет тапок. Номер дешевле вдвое.','At the hotel they say {n} walks about in number thirteen. Not to frighten: looking for a slipper. The room is half price.'}, {
  { {'Переночевать','Spend the night'}, function(p) if K.try(2, 35) then if V.Odds then V.Odds.xp(8) end; return {'В три часа скрипнуло. Вы молча протянули свой тапок. Больше там никто не ходит, а у вас один тапок и спокойная совесть.','At three something creaked. Without a word you held out your own slipper. Nobody walks there now, and you have one slipper and a clear conscience.'} end; p.stress = min(100, (p.stress or 0) + 10); return {'Вы вышли через окно, с одеялом. Этаж был первый, к счастью.','You left through the window, with the blanket. Luckily it was the ground floor.'} end },
  { {'Принести тапок и уйти','Leave a slipper and go'}, {'Утром тапка не было. Хозяин клянётся, что не он. Вам теперь всегда рады.','In the morning the slipper was gone. The landlord swears it was not him. You are always welcome there now.'}, { fame = 3, mood = 6 } } })
page('wo_debt', {'Долговая книга','The debt book'}, {'Старый трактирщик открыл книгу: {n}, не уплачено за суп, год стёрся. «Вы на это лицо похожи. С процентами {m}».','An old innkeeper opened his book: {n}, soup, never paid, the year rubbed off. "You have that face. With interest, {m}."'}, {
  { {'Заплатить за чужой суп','Pay for somebody else\'s soup'}, function(p, a) local n = a.v or 10; if K.need(p, n) then return false end; p.cash = p.cash - n; return {'Страницу вырвали и съели вдвоём, под суп. Суп и правда стоил того.','The page was torn out and eaten by the two of you, with soup. The soup was indeed worth it.'} end, { fame = 6, mood = 8 } },
  { {'Попросить показать рецепт','Ask to see the recipe'}, function() if K.try(5, 20) then Hero.gainCraft(V.person, 20, 8); return {'Через час вы варили вместе. Долг забыли, соль тоже. Кулинарный навык вырос.','In an hour you were cooking together. The debt was forgotten, and so was the salt. Your cooking has improved.'} end; return {'«Рецепт стоил дороже супа», сказал трактирщик и захлопнул книгу вам на палец.','"The recipe cost more than the soup," said the innkeeper, and shut the book on your finger.'} end } })
page('wo_old', {'Старая женщина на скамейке','An old woman on a bench'}, {'Старуха взяла вас за рукав. «Ты глазами вылитый человек, которого я знала: {n}. Мы танцевали на крыше. Тебе говорили?»','An old woman took you by the sleeve. "You have the very eyes of somebody I knew: {n}. We danced on a roof. Did they tell you?"'}, {
  { {'Попросить рассказать','Ask her to tell you'}, function() if V.Odds then V.Odds.xp(10) end; return {'Она рассказывала до фонарей. В этой истории была крыша, полиция и утка. Вы запомнили каждое слово.','She talked until the lamps were lit. The story had a roof, the police and a duck in it. You remembered every word.'} end, { mood = 10, stress = -10 } },
  { {'Пригласить на танец','Ask her to dance'}, {'Вы танцевали без музыки, у остановки. Водитель автобуса выключил мотор и подождал.','You danced without music, by the bus stop. The driver switched off the engine and waited.'}, { mood = 18, fame = 3 } } })
page('wo_thief', {'Песня о грозе округи','A song of the terror'}, {'В кабаке поют песню: {n} уходит по крышам с мешком, и луна держит лестницу. Двадцать куплетов. За столом плачут сыщики.','In the tavern they sing: {n} gets away over the roofs with a sack, and the moon holds the ladder. Twenty verses. At one table the detectives are weeping.'}, {
  { {'Спеть двадцать первый','Sing the twenty-first'}, function() if K.try(5, 20) then K.fame(5); return {'Вы сочинили его на ходу, с лошадью. Теперь все поют с лошадью.','You made it up on the spot, with a horse in it. Now everybody sings it with the horse.'} end; return {'Вы взяли слишком высоко. Луна уронила лестницу.','You pitched it too high. The moon dropped the ladder.'} end, { mood = 8 } },
  { {'Спросить, где мешок','Ask where the sack is'}, function() if dice(3) == 1 then return L('Один сыщик подмигнул и показал печную трубу. Внутри было ', 'A detective winked and pointed at a chimney. Inside there was ') .. K.gain(80 + dice(160)) .. '.' end; return {'Мешок искали вчетвером до утра. Нашли ещё одну песню.','Four of you looked for the sack until morning. You found another song.'} end } })
page('wo_work', {'Вещь, которая осталась','The thing that remained'}, {'Вы стоите перед работой, которую оставил человек по имени {n}: «{m}». Сторож говорит, что по ночам она чуть слышно вздыхает.','You stand before the work left by {n}: "{m}". The watchman says that at night it sighs, very quietly.'}, {
  { {'Смотреть, пока не закроют','Look until they close'}, function() for c, v in pairs(V.person.crafts or {}) do if v > 0 then Hero.gainCraft(V.person, c, 4); break end end; return {'Вас заперли внутри. Утром вы вышли другим человеком, с одной идеей и без завтрака.','They locked you in. In the morning you came out another person, with one idea and no breakfast.'} end, { mood = 14 } },
  { {'Найти ошибку','Find the mistake'}, function() if K.try(6, 15) then return {'Вы нашли её: в углу, нарочно, крошечная рожица. Она подмигивает только тем, кто ищет.','You found it: a tiny face in the corner, put there on purpose. It winks only at those who look.'} end; return {'Ошибки нет. Сторож нашёл её в вас: вы стоите на его бутерброде.','There is no mistake. The watchman found one in you: you are standing on his sandwich.'} end, { stress = -8 } } })
page('wo_seer', {'Гадалка','A fortune teller'}, {'Гадалка смотрит на вашу ладонь и видит не вас. «Однажды здесь родится {n}. {m}. Вам просили передать: не занимайте лавочку у реки».','A fortune teller looks into your palm and sees somebody else. "One day {n} will be born here. {m}. You are asked to leave the bench by the river free."'}, {
  { {'Вырезать имя на лавочке','Carve the name on the bench'}, {'Вы вырезали имя и «занято». Через много лет кто-то сядет и очень удивится.','You carved the name and the word "taken". Many years from now somebody will sit down and be very surprised.'}, { mood = 9 } },
  { {'Спросить про себя','Ask about yourself'}, {'«Вас будут вспоминать, когда моют посуду». Вы не поняли, но посуду с тех пор моете вдумчиво.','"They will remember you when they do the dishes." You did not understand, but since then you have washed up thoughtfully.'}, { stress = -5, mood = 4 } } })

-- ================================================================ the family through generations
page('dy_will', {'Наказ','The last wish'}, {'Нотариус прочёл завещание и снял очки. В конце приписка: «Реши, за что тебя будут помнить. Только реши». Под ней подпись: {n}.','The notary read the will and took off his glasses. At the end there is a line: "Choose for yourself what they will remember you for. But choose." Signed: {n}.'}, {
  { {'Разбогатеть: {m} за десять лет','Grow rich: {m} in ten years'}, function(p, a) H.s.will = { k = 'rich', n = a.v or 5000, by = V.year + 10 }; return {'Вы записали сумму на обоях. Обои переклеивать нельзя до срока.','You wrote the sum on the wallpaper. The wallpaper may not be changed until then.'} end },
  { {'Прославить фамилию за десять лет','Make the name famous in ten years'}, function() H.s.will = { k = 'fame', n = 50, by = V.year + 10 }; return {'Вы репетировали подпись весь вечер. Особенно удался хвостик.','You practised your signature all evening. The flourish came out especially well.'} end },
  { {'Десять лет жить честно','Ten years of honest life'}, function() H.s.will = { k = 'pure', n = V.Street and V.Street.get().jobs or 0, by = V.year + 10 }; return {'Нотариус пожал вам руку и на всякий случай пересчитал пальцы.','The notary shook your hand and counted his fingers, just in case.'} end } }, true)
page('dy_relic', {'Ящик комода','The drawer'}, {'В нижнем ящике лежит то, что осталось от человека по имени {n}. Взять можно одно, остальное разойдётся по родне.','In the bottom drawer lies what {n} left behind. You may take one thing; the rest goes to the relatives.'}, {
  { {'Часы, которые спешат на семь минут','The watch that runs seven minutes fast'}, function() H.s.relic = 'watch'; return {'Теперь вы всегда приходите раньше, и люди этому верят. Уговоры удаются чаще.','Now you always come early, and people trust that. Persuading works more often.'} end },
  { {'Тяжёлый перстень','The heavy ring'}, function() H.s.relic = 'ring'; return {'Перстень велик и стучит по столу сам. С вами перестали спорить: угрозы действуют сильнее.','The ring is too big and knocks on the table by itself. People no longer argue with you: threats work better.'} end },
  { {'Стоптанные ботинки','The worn-down boots'}, function() H.s.relic = 'boots'; return {'Они помнят все чёрные ходы. Ходят тихо, бегают быстро и иногда сворачивают сами.','They remember every back door. They walk quietly, run fast and sometimes turn off by themselves.'} end } }, true)
page('dy_done', {'Наказ исполнен','The wish is fulfilled'}, {'Вы пришли на кладбище и рассказали всё по порядку. Ветер перевернул страницу календаря у сторожа. {n} {был бы доволен|была бы довольна}.','You came to the cemetery and told it all in order. The wind turned a page of the watchman\'s calendar. {n} would have been pleased.'}, {
  { {'Поставить ограду получше','Put up a better fence'}, function(p) H.honour(20); local n = K.part(0.02, 10, 1500); if p.cash >= n then p.cash = p.cash - n end; return {'Ограду узнают с дороги. Имя рода весит теперь больше.','The fence can be seen from the road. The family name weighs more now.'} end, { mood = 12 } },
  { {'Посидеть и помолчать','Sit there in silence'}, function() H.honour(16); if V.Odds then V.Odds.xp(20) end; return {'Молчали вдвоём. Так хорошо вы при жизни не разговаривали.','You were silent together. You never talked so well while both were alive.'} end, { stress = -20 } } })
page('dy_fail', {'Срок вышел','Time is up'}, {'Десять лет прошли. Портрет, с которого смотрит {n}, висит чуть косо. Вы его поправляете, он опять косо.','Ten years have gone by. The portrait of {n} hangs a little crooked. You straighten it, and it is crooked again.'}, {
  { {'Попросить прощения вслух','Say sorry aloud'}, function() H.honour(-4); return {'Портрет повисел и выпрямился. Может, подсохла верёвка.','The portrait hung there a while and straightened. Perhaps the string dried.'} end, { stress = -6 } },
  { {'Повернуть портрет к стене','Turn the portrait to the wall'}, function() H.honour(-12); return {'На обороте оказалась надпись: «Со своим наказом мне тоже не повезло». Вы повернули обратно.','On the back was written: "I did not manage mine either." You turned it back again.'} end, { mood = -6 } } })
page('dy_cousin', {'Родственник с чемоданом','A relative with a suitcase'}, {'{n} говорит, что вы одной крови: общая прабабка, та самая, с попугаем. У вас никогда не было прабабки с попугаем. Попугай при этом настоящий.','{n} claims to be of your blood: the same great-grandmother, the one with the parrot. You never had one with a parrot. The parrot, though, is real.'}, {
  { {'Принять в семью','Take them in'}, function(p) if dice(100) <= 55 then V.Know.addContact(p.name:match('%S+$') .. L(', родня с попугаем', ', kin with a parrot'), L('дальняя родня','distant kin'), W.S(V.hero) or 1, 50); H.honour(4); return {'Прабабка нашлась в церковной книге. Попугай знал вашу фамилию раньше вас.','The great-grandmother turned up in the parish book. The parrot had known your surname before you did.'} end; local n = K.part(0.08, 8, 3000); p.cash = max(0, p.cash - n); return L('Утром не было ни родни, ни ложек. Остался попугай. Ушло ', 'By morning the relative and the spoons were gone. The parrot stayed. It cost ') .. V.dollars(n) .. '.' end, { mood = 5 } },
  { {'Спросить попугая','Question the parrot'}, function() if K.try(6, 20) then H.honour(3); return {'Попугай сказал: «Не подписывай, дура». Гость побледнел и ушёл, попугай остался вам.','The parrot said: "Don\'t sign it, silly." The visitor turned pale and left. The parrot stayed with you.'} end; return {'Попугай потребовал адвоката.','The parrot demanded a lawyer.'} end, { mood = 8 } } })
page('dy_tree', {'Герцог или козокрад','A duke or a goat thief'}, {'Знаток родословных за {m} готов найти в вашем роду герцога. «Или козокрада. Обычно это один и тот же человек».','An expert in family trees will find you a duke for {m}. "Or a goat thief. It is usually the same person."'}, {
  { {'Заказать герцога','Order the duke'}, function(p, a) local n = a.v or 20; if K.need(p, n) then return false end; p.cash = p.cash - n; if dice(100) <= 60 then H.honour(8); return {'Герцог нашёлся, с портретом и вашими ушами. Дом теперь здоровается с вами шляпой.','The duke was found, with a portrait and your ears. The street raises its hat to you now.'} end; H.honour(-3); return {'Нашёлся козокрад. Коза, зато, была из королевского стада.','It was the goat thief. The goat, however, came from the royal herd.'} end },
  { {'Заказать правду','Order the truth'}, function(p, a) local n = a.v or 20; if K.need(p, n) then return false end; p.cash = p.cash - n; H.honour(4); if V.Odds then V.Odds.xp(12) end; return {'Сто лет простых людей: шли, пахали, чинили крыши, пели. Вы читали всю ночь, и ни разу не было скучно.','A hundred years of plain people: they walked, ploughed, mended roofs and sang. You read all night, and it was never dull.'} end, { mood = 8 } },
  { {'Отказаться','Decline'}, {'Знаток ушёл, но на визитке приписал: «Коза была хорошая».','The expert left, but wrote on the card: "It was a good goat."'} } })
page('dy_photo', {'Семейный портрет','A family portrait'}, {'Фотограф просит не моргать восемь секунд. За это время собака обошла всех, дядя уснул, а из рамы на стене смотрит {n}.','The photographer asks you not to blink for eight seconds. In that time the dog has walked round everybody, an uncle has fallen asleep, and {n} looks on from a frame on the wall.'}, {
  { {'Снять ещё раз, всем серьёзно','Take it again, everybody serious'}, function() H.honour(5); return {'На втором снимке все серьёзны, кроме человека в раме. Раньше он не улыбался.','In the second picture everybody is serious except the person in the frame. There was no smile there before.'} end, { mood = 8 } },
  { {'Оставить этот, с собакой','Keep this one, with the dog'}, {'Через пятьдесят лет на нём узнают только собаку. Она вышла лучше всех.','In fifty years they will recognise only the dog. It came out best of all.'}, { mood = 16 } } })
page('dy_sausage', {'Колбаса с вашей фамилией','A sausage with your name'}, {'Завод выпустил колбасу и назвал её вашей фамилией. Спрос огромный. Вас спрашивают на улице, свежий ли вы.','A factory has made a sausage and given it your surname. It sells splendidly. People in the street ask whether you are fresh.'}, {
  { {'Потребовать долю','Demand a share'}, function() if K.try(4, 25) then H.honour(-2); return L('Вам платят за имя и присылают обрезки. На счёт пришло ', 'They pay for the name and send you the trimmings. You received ') .. K.gain(K.part(0.1, 150, 12000)) .. '.' end; return {'Суд решил, что колбаса носила фамилию раньше вас.','The court ruled that the sausage had held the name before you did.'} end },
  { {'Запретить','Forbid it'}, function() H.honour(8); return {'Колбасу переименовали в «Бывшую». Продаётся ещё лучше, но это уже не про вас.','The sausage was renamed "The Former". It sells even better, but that is no longer about you.'} end } })
page('dy_rumble', {'Старая обида рода','An old family grudge'}, {'{n} требует ответа за то, что ваш предок в прошлом веке увёл у них мельника. Не мельницу. Мельника.','{n} demands satisfaction: last century your forebear stole their miller. Not the mill. The miller.'}, {
  { {'Вернуть мельника','Give the miller back'}, {'Нашли праправнука мельника. Он стоматолог, но согласился раз в год приходить и молоть кофе.','You found the miller\'s great-great-grandson. He is a dentist, but agreed to come once a year and grind coffee.'}, { fame = 5, mood = 8 } },
  { {'Отстоять честь семьи','Defend the family honour'}, function(p) if K.try(1, 30) then H.honour(7); return {'Драка была короткой, по старинным правилам, в цилиндрах. Цилиндры пострадали больше.','The fight was brief, by the old rules, in top hats. The top hats suffered more.'} end; p.health = max(12, p.health - 10); H.honour(2); return {'Вас побили, но очень вежливо. Семья гордится синяком.','You were beaten, but very politely. The family is proud of the bruise.'} end } })

local function sum_(cash) local n = cash * 3; local s = n >= 1e5 and 10000 or n >= 1e4 and 1000 or 100; return min(1e6, round(n / s) * s) end
local function abs_(n) return n < 0 and -n or n end
function H.honour(n) H.s.hon = clamp((H.s.hon or 0) + n, -100, 100) end
local RELIC = { watch = { {'часы, которые спешат','the watch that runs fast'}, { talk = 5 } }, ring = { {'тяжёлый перстень','the heavy ring'}, { scare = 7 } }, boots = { {'стоптанные ботинки','the worn-down boots'}, { run = 5, sneak = 4 } } }
V.Temper.more[#V.Temper.more + 1] = function(what)
  local s = H.s; local r = s.relic and RELIC[s.relic]; local n = r and r[2][what] or 0
  if #s.heads > 0 then if what == 'talk' then n = n + s.hon / 12 elseif what == 'scare' and s.hon < 0 then n = n - s.hon / 12 end end
  return n
end
-- the parent's whole life weighs on the name
local WEIGHT = { mayor = 14, opus = 16, rich = 8, star = 8, plain = 3, poor = 0, crook = -18 }
function H.heir(old)
  local s = H.s; local kind = s.k0 or 'plain'
  s.heads[#s.heads + 1] = { n = old.name, f = old.sex == 2, b = old.birthY or 1900, d = V.year, k = kind, w = s.m.opus }
  if #s.heads > 8 then table.remove(s.heads, 1) end
  H.honour(WEIGHT[kind]); s.m, s.will, s.k0 = {}, nil, nil
  local c = V.person.startCid; if c then Pol.addFame(c, round(s.hon / 4)) end
  s.due = now() + 5; s.r2 = now() + 60; s.seen = nil
end
local function father() local l = H.s.heads; return l[#l] end
local function willDone(w, p)
  if w.k == 'rich' then return p.cash >= w.n elseif w.k == 'fame' then return W.S(V.hero) and Pol.getFame(W.S(V.hero)) >= w.n end
  if Law.legalCase or (Law.prisonDays or 0) > 0 or (V.Street and V.Street.get().jobs or 0) > w.n then return nil end -- nil: broken for good
  return V.year >= w.by
end
H.willDone = willDone
local DIED = {'Нрав лёгкий, ноги длинные','A light temper and long legs'}
function H.pick() -- whose trace is found today
  local l, out = H.hall(), {}
  local p, used = V.person, H.s.used
  for i = 1, #l do local e = l[i]
    if e.n ~= p.name and not (used[e.n] and used[e.n] >= 2) then
      local can = {}
      local function add(k) if not used[k] then can[#can + 1] = k end end
      if V.year < (e.b or 0) then add('wo_seer')
      elseif V.year >= (e.d or 0) then
        if e.k == 'mayor' or e.k == 'star' or e.k == 'opus' then add('wo_street') end
        if e.k == 'mayor' or e.k == 'rich' then add('wo_bust') end
        if e.k == 'rich' then add('wo_chest') end
        if e.k == 'crook' then add('wo_thief') end
        if e.k == 'opus' and e.w then add('wo_work') end
        if e.k == 'poor' then add('wo_debt') end
        if e.k ~= 'plain' and e.k ~= 'poor' then add('wo_book') end
        if V.year - e.d < 55 and V.year - e.d >= 3 then add('wo_old') end
        add('wo_ghost'); if e.k == 'plain' then add('wo_debt') end
      end
      for _, k in ipairs(can) do out[#out + 1] = { k, e } end
    end
  end
  return out[1] and out[dice(#out)]
end
local function week(p)
  local s = H.s; local m = s.m
  if not p.alive then return end
  m.top = max(m.top or 0, fl(p.cash)); if (Law.prisonDays or 0) > 0 then m.cell = (m.cell or 0) + 1 end
  if Pol.mayorCid > 0 then m.mayor = 1 end
  local c = W.S(V.hero); if c then m.fame = max(m.fame or 0, Pol.getFame(c)) end
  local f = father()
  if f and s.due and now() >= s.due and K.free(0) then
    local n = max(2000, sum_(p.cash)); if K.push('dy_will', { n = f.n, f = f.f, v = n, m = V.dollars(n) }) then s.due = nil end; return
  end
  if f and s.r2 and now() >= s.r2 and not s.due and K.free(7) then if K.push('dy_relic', { n = f.n, f = f.f }) then s.r2 = nil end; return end
  local w = s.will
  if w and f then
    local ok = willDone(w, p)
    if ok and K.free(7) then if K.push('dy_done', { n = f.n, f = f.f }) then s.will = nil; V.Past.add(L('Наказ семьи исполнен.', 'The family wish is fulfilled.'), true) end; return
    elseif (ok == nil or V.year > w.by) and K.free(7) then if K.push('dy_fail', { n = f.n, f = f.f }) then s.will = nil end; return end
  end
  if not K.free(35) or now() < 150 or dice(6) > 1 then return end
  if f and now() - (s.fd or -999) > 500 then
    local l = {}; for _, k in ipairs({ 'dy_cousin', 'dy_tree', 'dy_photo', 'dy_sausage', 'dy_rumble' }) do if not s.used[k] then l[#l + 1] = k end end
    if l[1] then
      local k = l[dice(#l)]; local n, fem = f.n, f.f; if k == 'dy_cousin' or k == 'dy_rumble' then n, fem = V.Foe.somebody(nil, dice(2) == 1) end
      local v = K.part(0.03, 12, 2500); if K.push(k, { n = n, f = fem and true or false, v = v, m = V.dollars(v) }) then s.fd, s.used[k] = now(), 1 end; return
    end
  end
  if now() - (s.wd or -999) > 420 then
    local q = H.pick()
    if q then
      local e = q[2]; local v = q[1] == 'wo_chest' and 90 + dice(200) or K.part(0.02, 6, 300)
      if K.push(q[1], { n = e.n, f = e.f and true or false, v = v, m = q[1] == 'wo_work' and tostring(e.w) or q[1] == 'wo_seer' and T(DIED) or V.dollars(v) }) then s.wd = now(); s.used[q[1]] = 1; s.used[e.n] = (s.used[e.n] or 0) + 1; V.Past.add(L('След прошлой жизни: ', 'A trace of a past life: ') .. e.n .. '.') end
    end
  end
end

-- ================================================================ screens
local WILL = { rich = {'Наказ: накопить ','The wish: save up '}, fame = {'Наказ: известность 50 в своём городе','The wish: fame 50 in your town'}, pure = {'Наказ: десять лет без суда и ночных дел','The wish: ten years with no trial and no night work'} }
local function drawHouse()
  local s, p = H.s, V.person
  local sur = V.Family.surname(p.name, false)
  V.header(L('Род: ', 'The house of ') .. sur, L('поколение ', 'generation ') .. #s.heads + 1)
  V.text(16, 78, L('Честь рода ', 'Honour of the name ') .. s.hon, 230, 18); V.box(250, 82, 214, 12); local w = fl(abs_(s.hon) * 1.07); V.ink(s.hon >= 0 and 357 or 357 - w, 82, max(1, w), 12)
  local y = 106
  if s.relic then V.text(16, y, L('Из ящика комода: ', 'From the drawer: ') .. T(RELIC[s.relic][1]), 448, 18); y = y + 26 end
  if s.will then y = V.wrap(T(WILL[s.will.k]) .. (s.will.k == 'rich' and V.dollars(s.will.n) or '') .. L(', до ', ', by ') .. s.will.by .. L(' года', ''), y, 444, 23, 2) + 4 end
  local l = s.heads
  local a, b = V.pager(644, #l, 4)
  for i = a, b do
    local q = l[#l + 1 - i]
    V.card(8, y, 464, 112); V.box(16, y + 6, 92, 100); V.Face.who(18, y + 8, 0.8, { name = q.n, cid = 1, fem = q.f, age = min(70, q.d - q.b) })
    V.bold(122, y + 10, q.n, 340, 20); V.text(122, y + 38, q.b .. '–' .. q.d .. ' · ' .. T(KIND[q.k] or KIND.plain), 340, 18)
    if q.w then V.wrapAt('«' .. q.w .. '»', 122, y + 64, 336, 20, 2) end
    y = y + 120
  end
  V.bottom(V.go('self'))
end
K.menu(function() if #H.s.heads > 0 then return L('Род: ', 'The house of ') .. V.Family.surname(V.person.name, false) .. L(' · честь ', ' · honour ') .. H.s.hon, V.go('house_tree') end end)
App.reg('clan', {
  reset = function() H.s = { m = {}, heads = {}, hon = 0, used = {} }; H.l = nil end, week_end = week,
  extra = function() return { s = H.s } end,
  setExtra = function(x) local s = x.s or {}; s.m, s.heads, s.used, s.hon = s.m or {}, s.heads or {}, s.used or {}, s.hon or 0; H.s = s end,
  screens = { house_tree = drawHouse },
})
