-- 64_secret.lua: something about the hero that the hero does not know. Four secrets; three clues each come over the years, or sooner to those
-- who look; the last page is opened by the hero's own hand, and what it says depends on how much was found out
local V = App.V
local fl, min, max, round, clamp = App.math.fl, App.math.min, App.math.max, App.math.round, App.math.clamp
local L = V.L
local W, Law, Scene, Pol, Hero, K = V.World, V.EduLaw, V.Scene, V.Politics, V.Hero, V.Tale
local dice, page = Scene.dice, K.page
local function T(v) return L(v[1], v[2]) end
local function now() return V.elapsed or 0 end
-- s: k which secret, n clues seen 0..3, q what is understood 0..100, next day, did the day of the last search, fin how it ended, p f the person in it
local M = { s = {} }; V.Secret = M
local function know(n) M.s.q = clamp((M.s.q or 0) + n, 0, 100); return n > 0 and L(' Стало яснее.', ' It is clearer now.') or '' end
local function sure() return (M.s.q or 0) >= 55 end
local function kin(ru, en, t) V.Know.addContact(M.s.p or '?', L(ru, en), W.S(V.hero) or 1, t or 60) end
local LIST = {
  med = { {'Половина медальона','Half a locket'}, {'На шее с детства половина медальона. Мать говорит, что купила на ярмарке, и каждый раз роняет чашку.','Since childhood you have worn half a locket. Mother says she bought it at a fair, and drops a cup every time.'}, {'Спрашивать у ювелиров','Ask the jewellers'} },
  doc = { {'Чужое имя','Somebody else\'s name'}, {'В вашей метрике подчищена одна буква. Чернила другие, печать съехала. Писарь, говорят, в тот день очень торопился.','One letter in your birth certificate has been scraped out. The ink is different, the stamp has slipped. The clerk, they say, was in a great hurry that day.'}, {'Рыться в архиве','Dig in the archive'} },
  twin = { {'Кто-то с вашим лицом','Somebody with your face'}, {'В соседнем городе с вами поздоровались, вернули вам долг и назвали чужим именем. Вы там никогда не были.','In a nearby town people greeted you, paid you back a debt and called you by another name. You had never been there.'}, {'Расспрашивать приезжих','Question the travellers'} },
  pay = { {'Неизвестный благодетель','An unknown benefactor'}, {'Каждую осень вам приходит перевод без имени. На бланке всегда одно слово: «Живите». Почерк дрожит сильнее с каждым годом.','Every autumn a money order comes without a name. The form always says one word: "Live." The hand shakes more each year.'}, {'Следить за почтой','Watch the post office'} },
}
local ORDER = { 'med', 'doc', 'twin', 'pay' }
M.LIST, M.ORDER = LIST, ORDER

page('sq_med1', {'Ювелир щурится','The jeweller squints'}, {'Ювелир долго смотрит на ваш медальон, потом на вас, потом запирает дверь. «Вторую половину мне приносили чинить. Хозяйка плакала и заплатила вдвое».','The jeweller looks at your locket, then at you, then locks the door. "The other half was brought to me for repair. The lady wept and paid double."'}, {
  { {'Спросить имя','Ask her name'}, function() if K.try(5, 25) then return L('Он написал имя на чеке и съел чек. Но вы успели прочесть.', 'He wrote the name on a bill and ate the bill. But you had time to read it.') .. know(30) end; return L('Он написал имя на чеке и съел чек. Вы запомнили только запах чернил.', 'He wrote the name on a bill and ate the bill. You remember only the smell of ink.') .. know(10) end },
  { {'Оставить свой адрес','Leave your address'}, function() return L('Адрес он положил в самый красивый ящик. «Такие вещи не торопят».', 'He put the address in his finest drawer. "One does not hurry such things."') .. know(16) end, { stress = -4 } } })
page('sq_med2', {'Дом с башенкой','The house with a turret'}, {'Вас привели в большой дом. На стене портрет ребёнка с целым медальоном. Служанка уронила поднос и сказала: «Глаза нашлись».','You were brought to a big house. On the wall is a portrait of a child with a whole locket. The maid dropped the tray and said: "The eyes are found."'}, {
  { {'Расспросить служанку на кухне','Question the maid in the kitchen'}, function() return L('За пирогом всё просто: была нянька, был пожар, был не тот поезд. Плакали оба, пирог пересолили.', 'Over a pie everything is simple: there was a nurse, a fire and the wrong train. You both cried, and the pie got too salty.') .. know(32) end, { mood = 6 } },
  { {'Уйти, пока не позвали хозяев','Leave before the owners are called'}, function() return L('Вы ушли через сад. У калитки вас догнала собака и легла на ваши ботинки. Собаки не забывают.', 'You left through the garden. At the gate the dog caught up with you and lay down on your shoes. Dogs do not forget.') .. know(12) end, { stress = 4 } } })
page('sq_med3', {'Чай с хозяйкой','Tea with the lady'}, {'Хозяйка дома говорит о погоде сорок минут. Её рука всё время лежит на второй половине медальона. Чашка стучит.','The lady of the house talks about the weather for forty minutes. Her hand never leaves the other half of the locket. The cup rattles.'}, {
  { {'Положить свою половину на стол','Put your half on the table'}, function() return L('Половины сошлись с тихим щелчком. Погода кончилась.', 'The halves met with a quiet click. That was the end of the weather.') .. know(30) end, { mood = 10 } },
  { {'Тоже говорить о погоде','Talk about the weather too'}, function() return L('Вы узнали всё об облаках. Провожая, она поправила вам воротник, как поправляют только своим.', 'You learned all about clouds. Seeing you out, she straightened your collar, as one does only for one\'s own.') .. know(16) end } })
page('sq_med', {'Две половины','Two halves'}, {'Завещание, церковная книга и одна старая нянька сходятся в одном: вы потерянный ребёнок этого дома. Осталось решить, хотите ли вы найтись.','A will, a parish book and one old nurse agree: you are the lost child of this house. It remains to decide whether you wish to be found.'}, {
  { {'Найтись','Be found'}, function(p) if sure() then M.s.fin = 3; p.mood = min(100, p.mood + 25); kin('родная мать', 'your mother by blood', 80); return L('Вас обняли так, что хрустнул медальон. Наследство, дом с башенкой вы делить не стали, но вам выдали ', 'You were hugged so hard that the locket cracked. You did not ask for the house with the turret, but were given ') .. K.gain(4000 + dice(40) * 100) .. '.' end
      M.s.fin = 1; return {'Племянник хозяйки нанял трёх адвокатов, и бумаг не хватило. Медальон признали похожим. Хозяйка всё равно прислала вам варенье.','The lady\'s nephew hired three lawyers, and your papers were not enough. The locket was ruled "similar". She sent you jam all the same.'} end },
  { {'Остаться, кем были','Stay who you were'}, function(p) M.s.fin = 2; p.stress = max(0, (p.stress or 0) - 30); return {'Вы вернулись домой. Мать, которая вас вырастила, спросила, где вы были. «На ярмарке», сказали вы. Чашка осталась цела.','You went home. The mother who had raised you asked where you had been. "At a fair," you said. The cup stayed whole.'} end, { mood = 15 } } }, true)
page('sq_doc1', {'Буква «в»','The letter'}, {'Архивариус показал вам книгу рождений. В ваш день записаны двое, и оба вычеркнуты. Потом один вписан снова, другой рукой.','The archivist showed you the register of births. On your day two were entered, and both crossed out. Then one was written in again, in another hand.'}, {
  { {'Переписать обе строки','Copy both lines'}, function() if K.try(6, 25) then return L('Вы заметили то, чего не заметил архив: отчества поменяны местами.', 'You saw what the archive had missed: the fathers\' names are swapped.') .. know(30) end; return L('Переписали. Одна строка оказалась рецептом щей.', 'You copied them. One of the lines proved to be a soup recipe.') .. know(12) end },
  { {'Угостить архивариуса','Treat the archivist'}, function() return L('После третьей рюмки архив заговорил. Писаря звали к начальству в ту самую ночь, и вышел он оттуда с новыми сапогами.', 'After the third glass the archive began to talk. The clerk was called to his superior that very night, and came out in new boots.') .. know(22) end, { health = -2 } } })
page('sq_doc2', {'Новые сапоги','The new boots'}, {'Старый писарь жив. Он в тех самых сапогах. «Я поменял вам отцов. За сапоги. Второй ребёнок думает, что он вы».','The old clerk is alive. He is wearing those very boots. "I swapped your fathers. For the boots. The other child thinks he is you."'}, {
  { {'Записать и дать подписать','Write it down and have him sign'}, function() return L('Он подписал с облегчением и снял сапоги. Ушёл босиком, молодым шагом.', 'He signed with relief and took off the boots. He left barefoot, with a young step.') .. know(32) end },
  { {'Закричать на него','Shout at him'}, function() return L('Он кивал. Никто не кричал на него сорок лет, а он всё ждал.', 'He nodded. Nobody had shouted at him for forty years, and he had been waiting.') .. know(16) end, { stress = -10 } } })
page('sq_doc3', {'Тот, кто думает, что он вы','The one who thinks he is you'}, {'{n} живёт вашу жизнь: богатый дом, скучные гости и портрет вашего деда в столовой. Портрет смотрит мимо хозяина, на вас.','{n} is living your life: a rich house, dull guests and your grandfather\'s portrait in the dining room. The portrait looks past the owner, at you.'}, {
  { {'Представиться и рассказать','Introduce yourself and tell'}, function() return L('Слушали молча. Потом спросили: «А там, у вас, весело было?» Вы подумали и сказали, что да.', 'You were heard in silence. Then came the question: "And was it fun, over there, at yours?" You thought and said yes.') .. know(26) end, { mood = 6 } },
  { {'Уйти и подумать','Go away and think'}, function() return L('Дед на портрете проводил вас глазами до двери.', 'Grandfather in the portrait followed you with his eyes to the door.') .. know(14) end } })
page('sq_doc', {'Чьё имя','Whose name'}, {'Суд готов исправить букву. Тогда вы станете другим человеком с хорошей фамилией, а {n} в тот же день станет никем.','The court is ready to correct the letter. You would become another person with a good surname, and {n} would become nobody on the same day.'}, {
  { {'Исправить букву','Correct the letter'}, function() if sure() then M.s.fin = 3; K.fame(12); return L('Судья стукнул молотком. Вам вернули имя и часть дома, деньгами ', 'The judge struck his hammer. You got back the name and a part of the house, in money ') .. K.gain(3500 + dice(35) * 100) .. L('. Из окна смотрел человек без имени.', '. A person with no name was looking out of the window.') end; M.s.fin = 1; return {'Без показаний писаря суд развёл руками. Буква осталась, сапоги тоже.','Without the clerk\'s word the court spread its hands. The letter stayed, and so did the boots.'} end },
  { {'Оставить всё как есть','Leave it as it is'}, function() M.s.fin = 2; kin('живёт вашу жизнь', 'is living your life', 70); return {'Вы пожали друг другу руки. Раз в год вы теперь меняетесь: неделю вы там, неделю здесь. Гости стали веселее.','You shook hands. Once a year you now change places for a week. The guests have become livelier.'} end, { mood = 18, stress = -10 } } }, true)
page('sq_twin1', {'Вы уже обедали','You have had your lunch'}, {'В трактире вам отказали: вы только что пообедали и ушли, не заплатив. Хозяин узнал вас по родинке. Родинка у вас правда есть.','The inn refuses to serve you: you have just had lunch and left without paying. The landlord knew you by the mole. You do have that mole.'}, {
  { {'Заплатить и спросить, куда вы пошли','Pay and ask which way you went'}, function(p) if p.cash >= 2 then p.cash = p.cash - 2 end; return L('«К вокзалу. И шляпа у вас была лучше». Вы побежали за собой.', '"To the station. And you had a better hat." You ran after yourself.') .. know(28) end },
  { {'Доказывать, что вы не вы','Prove that you are not you'}, function() return L('Доказывали час. Под конец засомневались сами.', 'It took an hour. Towards the end you began to doubt it yourself.') .. know(12) end, { stress = 5 } } })
page('sq_twin2', {'Афиша','A poster'}, {'На афише ваше лицо и чужое имя: «{n}, человек, который исчезает». Выступление было вчера.','On the poster is your face and another name: "{n}, the one who vanishes". The show was yesterday.'}, {
  { {'Поговорить с хозяином балагана','Talk to the showman'}, function() if K.try(5, 25) then return L('«Подкидыш, как и все хорошие артисты. Нашли в корзине, у второй ручки был привязан пустой бант». Пустой бант вы помните: он у вас.', '"A foundling, like all good artists. Found in a basket; an empty ribbon was tied to the second handle." You remember that ribbon: you have it.') .. know(32) end; return L('Он предложил вам контракт. Сказал, что два исчезающих выгоднее.', 'He offered you a contract. Two vanishing people pay better, he said.') .. know(14) end },
  { {'Снять афишу на память','Take the poster as a keepsake'}, function() return L('Афиша висит у вас дома. Гости хвалят усы, которых у вас нет.', 'The poster hangs in your home. Guests praise the moustache you do not have.') .. know(14) end, { mood = 6 } } })
page('sq_twin3', {'Письмо самому себе','A letter to yourself'}, {'Пришло письмо вашим почерком, но не от вас: «Я знаю, что ты есть. Мне всю жизнь кто-то занимал половину кровати. Не ищи меня, я приду».','A letter has come in your own hand, but not from you: "I know that you exist. All my life somebody has been taking up half of my bed. Do not look for me. I will come."'}, {
  { {'Ответить до востребования','Answer, to be called for'}, function() return L('Вы написали три слова. Почтальон спросил, зачем писать себе.', 'You wrote three words. The postman asked why one would write to oneself.') .. know(28) end, { mood = 8 } },
  { {'Ждать','Wait'}, function() return L('Вы теперь спите на одной половине кровати. На всякий случай.', 'You now sleep on one half of the bed. Just in case.') .. know(16) end } })
page('sq_twin', {'Вторая половина кровати','The other half of the bed'}, {'{n} стоит на пороге. Вы одновременно сказали «здравствуй» и одновременно замолчали. В кармане у гостя железнодорожный билет и чужие часы: за ним идут.','{n} is at the door. You both said "hello" at the same moment and fell silent at the same moment. The guest has a railway ticket and somebody\'s watch: people are coming after it.'}, {
  { {'Спрятать и сказать, что это были вы','Hide them and say it was you'}, function() if sure() and K.try(4, 30) then M.s.fin = 3; kin('ваша вторая половина', 'your other half', 95); return {'Вы вышли к полиции дважды, из двух дверей. Сержант сел на ступеньку и попросил воды. Теперь вас двое, и это лучшее, что с вами было.','You came out to the police twice, from two doors. The sergeant sat down on the step and asked for water. There are two of you now, and nothing better has ever happened to you.'} end; M.s.fin = 2; K.case({'Укрывательство','Hiding a wanted person'}, 80, 10); kin('ваша вторая половина', 'your other half', 90); return {'Не вышло: арестовали обоих, для верности. В камере вы проговорили всю ночь и сошлись во всём, кроме супа.','It did not work: both were arrested, to be on the safe side. You talked all night in the cell and agreed on everything but soup.'} end, { mood = 20 } },
  { {'Дать денег на дорогу','Give money for the road'}, function(p) M.s.fin = 2; p.cash = max(0, p.cash - K.part(0.1, 5, 3000)); return {'Вы постояли на перроне с обеих сторон стекла. Одинаково подышали на него и нарисовали одно и то же.','You stood on the platform on both sides of the glass. You breathed on it in the same way and drew the same thing.'} end, { mood = 6, stress = -6 } },
  { {'Закрыть дверь','Close the door'}, function() M.s.fin = 1; return {'За дверью постояли и ушли вашей походкой. Кровать с тех пор широкая.','Somebody stood behind the door and left with your walk. The bed has been wide ever since.'} end, { mood = -20, stress = 15 } } }, true)
page('sq_pay1', {'Осенний перевод','The autumn order'}, {'Пришёл очередной перевод: {m}. Почтмейстер клянётся, что не знает, от кого, и потеет. На бланке пятно, пахнет машинным маслом.','Another money order: {m}. The postmaster swears he does not know the sender, and sweats. There is a stain on the form; it smells of machine oil.'}, {
  { {'Взять и понюхать ещё раз','Take it and smell it again'}, function(p, a) p.cash = p.cash + (a.v or 10); if K.try(6, 25) then return L('Не машинное. Это масло для протезов.', 'Not machine oil. It is the oil they use for artificial limbs.') .. know(30) end; return L('Вы нюхали деньги на глазах у очереди. Очередь тоже понюхала.', 'You smelled the money before the whole queue. The queue smelled it too.') .. know(12) end },
  { {'Отослать обратно с вопросом','Send it back with a question'}, function() return L('Вернулось через неделю: деньги, и к слову «Живите» приписано «пожалуйста».', 'It came back in a week: the money, and after "Live" somebody had added "please".') .. know(24) end } })
page('sq_pay2', {'Человек на перроне','The man on the platform'}, {'Вы проследили за почтой. Старик на деревянной ноге опустил конверт, увидел вас и снял шапку. Поезд тронулся, он не успел ни сесть, ни убежать.','You watched the post. An old man with a wooden leg dropped in an envelope, saw you and took off his hat. The train moved; he had no time either to board it or to run.'}, {
  { {'Подойти и поздороваться','Go up and say hello'}, function() return L('«Я {n}, друг твоего отца», сказал он. И сел на ваш чемодан.', '"I am {n}, a friend of your father\'s," he said. And sat down on your suitcase.'):gsub('{n}', (tostring(M.s.p or '?'):gsub('%%', ''))) .. know(30) end, { mood = 4 } },
  { {'Сделать вид, что не узнали','Pretend not to recognise him'}, function() return L('Он постоял и ушёл, стуча. Стук вы слышали потом всю ночь.', 'He stood for a while and left, knocking. You heard the knocking all night.') .. know(14) end, { stress = 4 } } })
page('sq_pay3', {'Фотография взвода','A photograph of a platoon'}, {'Старик прислал фотографию. Двенадцать солдат, один обведён: ваш отец. Другой зачёркнут: это он сам. На обороте дата того дня, о котором дома не говорят.','The old man sent a photograph. Twelve soldiers, one circled: your father. Another crossed out: himself. On the back is the date nobody mentions at home.'}, {
  { {'Найти других с фотографии','Find the others in the picture'}, function() if K.try(4, 25) then return L('Нашёлся один. «Твой отец нёс его на себе два дня. Вернулся один из двоих, и это был не твой отец».', 'One was found. "Your father carried him for two days. One of the two came back, and it was not your father."') .. know(34) end; return L('Адреса старые, люди тоже. Нашли только полкового повара, он помнит одну кашу.', 'The addresses are old, and so are the people. You found only the cook, and he remembers nothing but the porridge.') .. know(14) end },
  { {'Поставить фотографию на стол','Put it on the table'}, function() return L('Отец на ней моложе вас. Вы извинились перед ним за это.', 'Your father in it is younger than you. You apologised to him for that.') .. know(18) end, { mood = 6, stress = -6 } } })
page('sq_pay', {'Последний перевод','The last order'}, {'В этот раз пришёл не бланк, а сам старик. «Я живу его жизнь. Он остался вместо меня. Я хотел отдать, да всё не хватало». На столе лежит {m}.','This time it was not a form that came, but the old man. "I am living his life. He stayed there instead of me. I wanted to pay it back, and it was never enough." On the table lies {m}.'}, {
  { {'Обнять и вернуть деньги','Hug him and give the money back'}, function() M.s.fin = 3; kin('друг отца', 'your father\'s friend', 95); if V.Odds then V.Odds.xp(25) end; return {'Он плакал в вашу куртку и стучал ногой. Теперь он приходит по воскресеньям и чинит то, что не сломано.','He wept into your jacket and knocked with his leg. Now he comes on Sundays and mends what is not broken.'} end, { mood = 25, stress = -20 } },
  { {'Взять и попросить рассказать об отце','Take it and ask him about your father'}, function(p, a) M.s.fin = sure() and 3 or 2; kin('друг отца', 'your father\'s friend', 80); return L('Рассказ занял три вечера. Отец, оказалось, тоже не умел варить кашу. Деньги ваши: ', 'The story took three evenings. Your father, it turned out, could not cook porridge either. The money is yours: ') .. K.gain(a.v or 500) .. '.' end, { mood = 15 } },
  { {'Попросить уйти','Ask him to leave'}, function() M.s.fin = 1; return {'Он кивнул, будто ждал этого все годы. Осенью перевода не было.','He nodded as if he had expected it all these years. In autumn no money came.'} end, { mood = -15, stress = 10 } } }, true)

-- ---------------------------------------------------------------- time
local function push(k) local s = M.s; local v = s.k == 'pay' and (k == 'sq_pay' and 900 + dice(12) * 100 or 10 + dice(20)) or nil; return K.push(k, { n = s.p, f = s.f and true or false, v = v, m = v and V.dollars(v) or nil }) end
local function begin(p)
  local n, f = V.Foe.somebody(nil, dice(2) == 1); local k = ORDER[dice(4)]
  if k == 'pay' then n, f = V.Foe.somebody(nil, false) elseif k == 'med' then n, f = V.Foe.somebody(nil, true) elseif k == 'doc' then n, f = V.Foe.somebody(nil, false) elseif k == 'twin' then n, f = V.Foe.somebody(nil, p.sex == 2) end
  M.s = { k = k, n = 0, q = 0, p = n, f = f, next = now() + 250 + dice(300) }
  V.log(L('Тайна', 'A secret'), T(LIST[k][1]) .. '. ' .. T(LIST[k][2]))
end
function M.advance()
  local s = M.s
  if not push('sq_' .. s.k .. (s.n < 3 and s.n + 1 or '')) then return false end
  s.n = s.n + 1; s.next = now() + 420 + dice(500); return true
end
local function week(p)
  local s = M.s
  if not p.alive or s.none or s.fin then return end
  if s.n == 4 and not s.fin and not Scene.q[1] then s.n = 3 end -- the last page was lost on the way
  if not s.k then if now() >= (s.wait or 60) and K.free(20) then begin(p) end; return end
  if now() >= s.next and K.free(24) and s.n < 4 then M.advance() end
end
-- looking for it oneself
function M.search()
  local s, p = M.s, V.person
  if not s.k or s.fin or s.n >= 3 or now() - (s.did or -99) < 28 then return false end
  if (Law.prisonDays or 0) > 0 or not W.S(V.hero) then V.err = L('Для этого надо быть в городе.', 'You need to be in a town for this.'); return false end
  if not V.Week.spend(120) then return false end
  return App.tx(function()
    s.did = now()
    if K.try(s.k == 'med' and 5 or s.k == 'doc' and 4 or 6, 10) then s.q = min(100, s.q + 8); s.next = min(s.next, now() + 10 + dice(20)); M.say = L('Ниточка нашлась. На днях что-то выяснится.', 'You found a thread. Something will come up within days.') else s.next = s.next - 40; M.say = T(({ {'Вам улыбались и ничего не сказали. Так улыбаются, когда знают.','They smiled and said nothing. People smile like that when they know.'}, {'Полдня разговоров, из них полезен один, и тот о погоде.','Half a day of talks; one was useful, and it was about the weather.'}, {'Пусто. Но на вас теперь тоже смотрят с интересом.','Nothing. But now they look at you with interest too.'} })[dice(3)]) end
    return true
  end)
end
function M.heir() M.s = { none = dice(2) == 1 or nil, wait = now() + 500 } end
local END = { {'Тайна ушла, не попрощавшись.','The secret left without a goodbye.'}, {'Вы узнали правду и остались собой.','You learned the truth and stayed yourself.'}, {'Правда нашлась, и вы ей рады.','The truth was found, and you are glad of it.'} }
local function draw()
  local s = M.s; if not s.k then V.screen = 'deals'; return end
  local q = LIST[s.k]
  V.header(L('Тайна', 'A secret'), T(q[1]))
  local y = V.wrap(T(q[2]), 84, 444, 27) + 14
  V.text(16, y, L('Следов найдено: ', 'Clues found: ') .. min(3, s.n) .. L(' из 3', ' of 3'), 448, 19); y = y + 30
  V.text(16, y, L('Понятно', 'Understood'), 180, 19); V.box(200, y + 5, 264, 13); V.ink(202, y + 7, fl(260 * (s.q or 0) / 100), 9); y = y + 40
  for i = 1, min(3, s.n) do V.ink(18, y + 8, 7, 7); y = V.wrapAt(T(Scene.defs['sq_' .. s.k .. i].t), 38, y, 420, 24, 1) + 6 end
  if s.fin then V.wrap(T(END[s.fin]), y + 8, 444, 26)
  else
    if M.say then y = V.wrap(M.say, y + 8, 444, 24, 4) + 8 end
    local left = 28 - (now() - (s.did or -99))
    if s.n < 3 then if left > 0 then V.text(16, y + 8, L('Искать снова можно через дней: ', 'You can search again in days: ') .. left, 448, 18) else V.btn(8, y + 8, 464, 58, T(q[3]) .. L(' · 2 часа', ' · 2 hours'), function() M.search() end) end
    else V.wrap(L('Остался последний шаг. Он придёт сам.', 'One last step is left. It will come by itself.'), y + 8, 444, 25) end
  end
  V.bottom(function() M.say = nil; V.screen = 'self' end)
end
local line = V.Story.epitaphLine
function V.Story.epitaphLine()
  local a, s = line(), M.s; if not s.k then return a end
  local b = L('Тайна «', 'The secret "') .. T(LIST[s.k][1]) .. (s.fin and s.fin >= 2 and L('» раскрыта.', '" was solved.') or L('» осталась тайной.', '" remained a secret.'))
  return a and a .. ' ' .. b or b
end
V.Tale.menu(function() local s = M.s; if s.k then return L('Тайна: ', 'A secret: ') .. V.lower(T(LIST[s.k][1])) .. (s.fin and '' or ' · ' .. min(3, s.n) .. '/3'), function() M.say = nil; V.screen = 'secret' end end end)
App.reg('secret', {
  reset = function() M.s, M.say = { wait = 40 + dice(120) }, nil end, week_end = week,
  extra = function() return { s = M.s } end, setExtra = function(x) M.s, M.say = x.s or { wait = now() + 60 }, nil end,
  screens = { secret = draw },
})
