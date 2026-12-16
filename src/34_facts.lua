-- 34_facts.lua: true and curious things, news of inventions in their own years, facts of this very map, and small chance meetings
local V = App.V
local fl, min, max, round, clamp = App.math.fl, App.math.min, App.math.max, App.math.round, App.math.clamp
local L = V.L
local W, Hero, Scene = V.World, V.Hero, V.Scene
local dice = Scene.dice
local function T(v) return L(v[1], v[2]) end

local FACT = {
  {'У осьминога три сердца и голубая кровь.','An octopus has three hearts and blue blood.'},
  {'Мёд не портится: в древних гробницах находили съедобный.','Honey does not spoil: edible honey was found in ancient tombs.'},
  {'Банан с точки зрения ботаники ягода, а клубника нет.','To a botanist a banana is a berry and a strawberry is not.'},
  {'День на Венере длиннее её года.','A day on Venus is longer than its year.'},
  {'Молния в несколько раз горячее поверхности Солнца.','Lightning is several times hotter than the surface of the Sun.'},
  {'Эйфелева башня летом выше, чем зимой: железо расширяется.','The Eiffel Tower is taller in summer: iron expands.'},
  {'Сердце креветки находится в голове.','The heart of a shrimp is in its head.'},
  {'Вомбаты оставляют помёт кубиками.','Wombats leave droppings shaped like cubes.'},
  {'У жирафа столько же шейных позвонков, сколько у человека: семь.','A giraffe has as many neck bones as a human: seven.'},
  {'Вороны узнают лица людей и помнят обиды годами.','Crows recognise human faces and hold grudges for years.'},
  {'Морские выдры во сне держатся за лапы, чтобы не уплыть друг от друга.','Sea otters hold paws in their sleep so as not to drift apart.'},
  {'Деревьев на Земле больше, чем звёзд в нашей Галактике.','There are more trees on Earth than stars in our Galaxy.'},
  {'Самая короткая война в истории длилась меньше часа: Занзибар, 1896 год.','The shortest war in history lasted under an hour: Zanzibar, 1896.'},
  {'Оксфордский университет старше империи ацтеков.','Oxford University is older than the Aztec Empire.'},
  {'Клеопатра жила ближе к полёту на Луну, чем к постройке пирамиды Хеопса.','Cleopatra lived closer to the Moon landing than to the building of the Great Pyramid.'},
  {'Спички появились позже зажигалок: 1826 год против 1823-го.','The friction match came after the lighter: 1826 against 1823.'},
  {'Консервную банку изобрели на полвека раньше, чем открывалку.','The tin can is about half a century older than the tin opener.'},
  {'Первый светофор поставили в Лондоне в 1868 году. Он был газовым и взорвался.','The first traffic light stood in London in 1868. It ran on gas and exploded.'},
  {'Отпечатки пальцев коалы почти не отличить от человеческих.','The fingerprints of a koala are hard to tell from human ones.'},
  {'Шмель машет крыльями около двухсот раз в секунду.','A bumblebee beats its wings about two hundred times a second.'},
  {'Одно облако средних размеров весит сотни тонн.','One cloud of middling size weighs hundreds of tons.'},
  {'Горячая вода порой замерзает быстрее холодной. Почему, спорят до сих пор.','Hot water sometimes freezes faster than cold. Why is still argued.'},
  {'Медведи-панды едят по двенадцать часов в день.','Giant pandas eat for about twelve hours a day.'},
  {'Бабочки пробуют еду лапками.','Butterflies taste with their feet.'},
  {'Человек чуть выше утром, чем вечером.','A person is a little taller in the morning than in the evening.'},
  {'Шахматных партий возможно больше, чем атомов в видимой Вселенной.','There are more possible games of chess than atoms in the visible Universe.'},
  {'В Австралии армия однажды вела военную операцию против страусов эму. Эму устояли.','Australia once ran a military operation against emus. The emus held out.'},
  {'Пизанская башня начала крениться ещё во время постройки.','The Tower of Pisa began to lean while it was being built.'},
  {'Кошки проводят во сне две трети жизни.','Cats sleep for two thirds of their lives.'},
  {'У улитки тысячи зубов, все на языке.','A snail has thousands of teeth, all on its tongue.'},
  {'Золото есть в морской воде, но добывать его дороже, чем оно стоит.','There is gold in sea water, but getting it costs more than it is worth.'},
  {'Бумагу можно складывать пополам, но рекорд всего двенадцать раз.','Paper can be folded in half, but the record is only twelve times.'},
  {'Киты поют, и песни со временем меняются, как мода.','Whales sing, and their songs change with time like fashion.'},
  {'Тихоходка переживает и кипяток, и открытый космос.','A tardigrade can survive boiling water and open space.'},
  {'В Антарктиде есть водопад красного цвета: в воде много железа.','Antarctica has a red waterfall: the water is full of iron.'},
  {'Ленивец может задержать дыхание дольше дельфина.','A sloth can hold its breath longer than a dolphin.'},
  {'По-английски «зарплата» и «соль» слова-родственники: от римлян.','The word "salary" is related to salt.'},
  {'Сатурн легче воды: в огромной ванне он бы плавал.','Saturn is lighter than water: in a huge bath it would float.'},
  {'Муравьи есть на всех материках, кроме Антарктиды.','Ants live on every continent but Antarctica.'},
  {'У берёзы бересту можно зажечь даже мокрой.','Birch bark burns even when it is wet.'},
  {'Розовые фламинго родятся серыми.','Pink flamingos are born grey.'},
  {'Первый в мире роман написала женщина в Японии тысячу лет назад.','The first novel in the world was written by a woman in Japan a thousand years ago.'},
  {'Луна удаляется от Земли почти на четыре сантиметра в год.','The Moon moves away from the Earth by almost four centimetres a year.'},
  {'Запах будит воспоминания сильнее, чем картинка.','Smells bring back memories more strongly than pictures do.'},
}
-- the world goes on: what was made in which year
local YEAR = {
  {1826,'Во Франции сделали первый снимок светом. Выдержка несколько часов.','In France the first photograph was made. The exposure took hours.'},
  {1844,'Морзе передал по проводу первую телеграмму между городами.','Morse sent the first telegram between two cities.'},
  {1846,'Врачи впервые усыпили больного эфиром перед операцией.','Doctors put a patient to sleep with ether before surgery.'},
  {1863,'В Лондоне открыли железную дорогу под землёй.','London opened a railway under the ground.'},
  {1869,'Менделеев разложил элементы по таблице и оставил пустые места. Их заполнят.','Mendeleev laid out the elements in a table and left gaps. They will be filled.'},
  {1876,'Белл запатентовал телефон.','Bell patented the telephone.'},
  {1879,'Эдисон показал лампу, которая горит ночь напролёт.','Edison showed a lamp that burns all night.'},
  {1885,'Пастер впервые привил человека от бешенства.','Pasteur gave the first rabies vaccine to a person.'},
  {1886,'Бенц получил патент на коляску без лошади.','Benz patented a carriage without a horse.'},
  {1895,'Рентген увидел кости сквозь кожу. Братья Люмьер показали кино.','Roentgen saw bones through skin. The Lumiere brothers showed moving pictures.'},
  {1901,'Вручили первые Нобелевские премии.','The first Nobel Prizes were awarded.'},
  {1903,'Братья Райт пролетели двенадцать секунд.','The Wright brothers flew for twelve seconds.'},
  {1911,'Амундсен дошёл до Южного полюса.','Amundsen reached the South Pole.'},
  {1912,'«Титаник» не дошёл до Нью-Йорка.','The Titanic never reached New York.'},
  {1922,'Инсулин спас первого больного диабетом.','Insulin saved the first patient with diabetes.'},
  {1927,'Линдберг перелетел океан один. Кино заговорило.','Lindbergh crossed the ocean alone. Films began to talk.'},
  {1928,'Флеминг забыл вымыть посуду и открыл пенициллин.','Fleming forgot to wash the dishes and found penicillin.'},
  {1930,'Нашли Плутон. Имя предложила школьница.','Pluto was found. A schoolgirl suggested the name.'},
  {1937,'Открыли мост Золотые Ворота. Работавших на нём спасала сетка.','The Golden Gate Bridge opened. A net saved many of its builders.'},
  {1938,'В Венгрии запатентовали шариковую ручку.','The ballpoint pen was patented in Hungary.'},
  {1947,'Изобрели транзистор. Он меньше спички.','The transistor was invented. It is smaller than a match.'},
  {1953,'Люди поднялись на Эверест и прочли, как свёрнута молекула жизни.','People climbed Everest and learned how the molecule of life is coiled.'},
  {1957,'Первый спутник пищит над головой. Его слышно по радио.','The first satellite beeps overhead. The radio picks it up.'},
  {1961,'Гагарин облетел Землю за 108 минут.','Gagarin went round the Earth in 108 minutes.'},
  {1967,'В Кейптауне впервые пересадили сердце.','The first heart transplant was done in Cape Town.'},
  {1969,'Человек наступил на Луну. Следы останутся на миллионы лет.','A man stepped on the Moon. The prints will last for millions of years.'},
  {1971,'По сети отправили первое электронное письмо. Текст его забыли.','The first e-mail was sent. Nobody remembers what it said.'},
  {1973,'Сделали первый звонок с мобильного телефона. Позвонили конкуренту.','The first mobile phone call was made. It was to a rival.'},
  {1980,'Оспы на Земле больше нет: объявили врачи всего мира.','Smallpox is gone from the Earth, the doctors of the world declared.'},
  {1986,'Комета Галлея вернулась, как обещала.','Halley\'s comet came back as promised.'},
  {1989,'Стена в Берлине пала за одну ночь.','The wall in Berlin fell in one night.'},
  {1990,'На орбиту вывели телескоп «Хаббл». Он близорук, ему сделают очки.','The Hubble telescope went up. It is short-sighted and will get glasses.'},
  {1991,'Открыли первый сайт. На нём написано, что такое сайт.','The first website opened. It explains what a website is.'},
  {1997,'Компьютер обыграл чемпиона мира по шахматам.','A computer beat the world chess champion.'},
  {2001,'Начала работу энциклопедия, которую пишут все.','An encyclopedia that everybody writes has started.'},
  {2004,'Два марсохода рассчитаны на девяносто дней. Один проработает четырнадцать лет.','Two Mars rovers were built for ninety days. One will work for fourteen years.'},
  {2012,'Нашли частицу, которую искали почти полвека.','A particle sought for almost half a century was found.'},
  {2015,'Гравитационные волны впервые услышали: две чёрные дыры столкнулись миллиард лет назад.','Gravitational waves were first heard: two black holes met a billion years ago.'},
  {2019,'Показали первый снимок чёрной дыры. Похоже на бублик.','The first picture of a black hole was shown. It looks like a bagel.'},
}
local F = { n = 0 }
local M = {}
V.Facts = M
-- Things that are true of this map and of nothing else
local function ofMap()
  local l, big, small, all = {}, nil, nil, 0
  for k, t in ipairs(W.Cities()) do if not t.ghost then l[#l + 1] = k; all = all + t.pop; if not big or t.pop > W.Cities()[big].pop then big = k end; if not small or t.pop < W.Cities()[small].pop then small = k end end end
  local function nm(k) return W.title(W.Cities()[k]) end
  local q = dice(6)
  if q == 1 then return L('Самое большое место на карте: ', 'The largest place on the map: ') .. nm(big) .. ', ' .. V.num(W.Cities()[big].pop) .. L(' жителей.', ' people.') end
  if q == 2 then return nm(small) .. L(': здесь живут всего ', ': only ') .. V.num(W.Cities()[small].pop) .. L(' человек, и все знают, чья это собака.', ' people live here, and everyone knows whose dog that is.') end
  if q == 3 then local n = W.country(V.hero); local c = 0; for _, k in ipairs(n.ids) do if V.Prison.has(k) then c = c + 1 end end; return L('Тюрем в вашей стране: ', 'Prisons in your country: ') .. c .. L('. Остальные города отправляют осуждённых туда.', '. Other towns send their convicts there.') end
  if q == 4 then return L('Во всём этом мире живут ', 'This whole world holds ') .. V.num(all) .. L(' человек. Вы один из них.', ' people. You are one of them.') end
  local a = l[dice(#l)]; local t = W.Cities()[a]
  if q == 5 and t.now > 0 then return nm(a) .. L(' славится вот чем: ', ' is known for this: ') .. V.lower(W.product(t, 1)) .. '.' end
  local n = 0; for _ in pairs(V.Doom.hits()) do n = n + 1 end
  return n > 0 and L('Городов, переживших большую беду на вашей памяти: ', 'Towns that lived through a great disaster in your time: ') .. n .. '.' or L('Старики говорят: самые верные приметы пишут в газетах, но на следующий день.', 'Old people say the surest omens are printed in the papers, but a day later.')
end
function M.take() F.n = F.n % #FACT + 1; return F.n % 4 == 0 and ofMap() or T(FACT[(F.n * 17 + (V.seed or 1)) % #FACT + 1]) end
-- one fact for one week: the report shows it again and again without changing it
function M.line() local w = fl((V.elapsed or 0) / 7); if F.w ~= w or not F.s then F.w, F.s = w, M.take() end; return F.s end

-- ---------------------------------------------------------------- chance meetings
local S = {
  { {'Попутчик','A fellow traveller'}, {'Незнакомец на скамейке знает странное: «{n}» И смотрит, поверили ли вы.','A stranger on the bench knows an odd thing: "{n}" He watches whether you believe it.'}, true,
    { {'Рассказать своё','Tell one of your own'}, { mood = 8, fame = 1 }, {'Он записал на манжете.','He wrote it on his cuff.'} }, { {'Поспорить на $2','Bet $2 on it'}, { cash = -2, mood = 4 }, {'Пошли в библиотеку. Он был прав.','You went to the library. He was right.'} } },
  { {'Чужой зонт','Somebody else\'s umbrella'}, {'Утром вы взяли в прихожей зонт. Вечером поняли: не ваш. В ручке записка: «Верните, он привык».','In the morning you took an umbrella in the hall. In the evening you saw it was not yours. A note in the handle: "Return it, it is used to me."'}, nil,
    { {'Вернуть','Return it'}, { mood = 8, fame = 2 }, {'Хозяйка вернула вам ваш. Он тоже привык.','The owner gave you yours. It was used to you too.'} }, { {'Оставить','Keep it'}, { mood = 2, stress = 3 }, {'Он раскрывается, когда хочет.','It opens when it likes.'} } },
  { {'Цирк проехал','The circus passed'}, {'По главной улице провели слона. Он остановился у булочной и стоял, пока не вынесли булку.','An elephant was led down the main street. It stopped at the bakery and stood until they brought a bun.'}, nil,
    { {'Купить ему вторую · $1','Buy it another · $1'}, { cash = -1, mood = 12 }, {'Он положил хобот вам на плечо. Плечо помнит.','It put its trunk on your shoulder. The shoulder remembers.'} }, { {'Идти по делам','Go about your business'}, { stress = -2 }, {'Слон шёл по делам в ту же сторону.','The elephant was going the same way on business.'} } },
  { {'Бутылка','A bottle'}, {'В канаве бутылка, в бутылке карта: ваш город, крестик, подпись «здесь было хорошо».','A bottle in a ditch, a map in the bottle: your town, a cross, the words "it was good here".'}, nil,
    { {'Найти это место','Find the place'}, { mood = 12, energy = -10, stress = -8 }, {'Скамейка, вид на реку, никого. Было хорошо.','A bench, a view of the river, nobody. It was good.'} }, { {'Копать под крестиком','Dig under the cross'}, function(p) if dice(3) == 1 then p.cash = p.cash + 22; return L('Жестянка и $22. И ещё одна карта.', 'A tin and $22. And one more map.') end; p.energy = max(0, p.energy - 14); return L('Черви смотрели с уважением.', 'The worms watched with respect.') end } },
  { {'Кот на почте','The post office cat'}, {'Кот лёг на ваше письмо и не уходит. Почтмейстер говорит: «Он сортирует. Значит, не надо отправлять».','The cat lay down on your letter and will not move. The postmaster says: "He sorts. So it should not be sent."'}, nil,
    { {'Поверить коту','Trust the cat'}, { mood = 7, stress = -6 }, {'Через неделю вы были рады, что не отправили.','A week later you were glad it was not sent.'} }, { {'Отправить телеграмму · $2','Send a telegram · $2'}, { cash = -2, mood = 3 }, {'Кот лёг на телеграфиста.','The cat lay down on the operator.'} } },
  { {'Лотерея','A raffle'}, {'На площади крутят барабан. Главный приз: живой гусь. Второй приз: два гуся.','A drum turns in the square. First prize: a live goose. Second prize: two geese.'}, nil,
    { {'Билет за $2','A ticket for $2'}, function(p) if p.cash < 2 then V.err = L('Нет $2.', 'You have no $2.'); return false end; p.cash = p.cash - 2; local r = dice(10); if r == 1 then p.cash = p.cash + 45; return L('Вы выиграли деньги, $45. Гуси посмотрели с облегчением.', 'You won money, $45. The geese looked relieved.') elseif r < 5 then p.rations = (p.rations or 0) + 3; return L('Гусь. Он стал тремя обедами и долгим угрызением.', 'A goose. It became three dinners and a long regret.') end; return L('Пусто. Гусь подмигнул.', 'Nothing. The goose winked.') end }, { {'Просто смотреть','Just watch'}, { mood = 5 }, {'Второй приз выиграл человек, который уже выиграл первый.','Second prize went to the man who had won the first.'} } },
  { {'Ночной настройщик','The night tuner'}, {'В два часа ночи кто-то настраивает рояль в пустом доме напротив. Один и тот же звук, и каждый раз чуть вернее.','At two in the night somebody tunes a piano in the empty house opposite. The same note, each time a little truer.'}, nil,
    { {'Подойти к окну','Go up to the window'}, { mood = 10, energy = -6 }, {'Там никого, но клавиша ещё опускалась.','Nobody there, but the key was still going down.'} }, { {'Слушать и уснуть','Listen and fall asleep'}, { energy = 12, stress = -10 }, {'Утром вы проснулись в тональности.','In the morning you woke up in tune.'} } },
  { {'Часы на башне','The tower clock'}, {'Башенные часы пробили тринадцать. Город решил считать этот час подарком.','The tower clock struck thirteen. The town decided to call that hour a gift.'}, nil,
    { {'Потратить его на сон','Spend it asleep'}, { energy = 15 }, {'Лучший час за месяц.','The best hour of the month.'} }, { {'Потратить его на прогулку','Spend it on a walk'}, { mood = 12, stress = -6 }, {'Все гуляли и здоровались. Завтра сделают вид, что не было.','Everyone walked and said hello. Tomorrow they will pretend it never was.'} } },
  { {'Фотограф','A photographer'}, {'Фотограф просит постоять рядом с чужой семьёй: для ровного счёта.','A photographer asks you to stand with a strange family: to make the number even.'}, nil,
    { {'Встать','Stand with them'}, { mood = 9, fame = 1 }, {'Карточку прислали. На обороте: «дядя, кажется, Пётр».','They sent the picture. On the back: "uncle, Peter, we think".'} }, { {'Отказаться','Decline'}, { stress = -1 }, {'Вместо вас поставили стул. Он вышел лучше всех.','They put a chair in your place. It came out best of all.'} } },
  { {'Дуэль на шахматах','A duel at chess'}, {'Старик во дворе ждёт соперника с весны. Доска стоит, ход белых, на ладье гнездо.','An old man in the yard has waited for a rival since spring. The board is set, white to move, a nest on the rook.'}, nil,
    { {'Сесть играть','Sit down to play'}, function(p) if dice(12) <= p.stats[4] then p.mood = clamp((p.mood or 60) + 12, 0, 100); return L('Вы выиграли, не тронув ладью. Старик пожал руку вам и птице.', 'You won without moving the rook. He shook hands with you and the bird.') end; p.mood = clamp((p.mood or 60) + 5, 0, 100); return L('Мат. «Приходите осенью, птенцы улетят».', 'Mate. "Come in autumn, the chicks will be gone."') end }, { {'Покормить птицу','Feed the bird'}, { mood = 6 }, {'Старик засчитал это за ход.','The old man counted it as a move.'} } },
  { {'Чемодан на вокзале','A case at the station'}, {'Носильщик вручил вам чемодан и убежал. Внутри сорок левых перчаток.','A porter handed you a case and ran off. Inside are forty left gloves.'}, nil,
    { {'Отнести в стол находок','Take it to lost property'}, { mood = 5, fame = 2 }, {'Там уже третий год лежат сорок правых.','Forty right ones have lain there for three years.'} }, { {'Продать на рынке','Sell them at the market'}, { cash = 11, stress = 2 }, {'Их купил однорукий и не торговался.','A one-armed man bought them without bargaining.'} } },
  { {'Снежный человек','A snowman'}, {'Ночью во дворе слепили снеговика в вашей шапке. Шапка на вас. Их теперь две.','At night a snowman appeared in the yard in your hat. The hat is on your head. Now there are two.'}, 'winter',
    { {'Поздороваться','Say hello'}, { mood = 10 }, {'К весне он похудел, но держался.','By spring he had lost weight but kept his bearing.'} }, { {'Поменяться шапками','Swap hats'}, { mood = 6, health = 1 }, {'Его шапка теплее.','His hat is warmer.'} } },
  { {'Звездопад','Falling stars'}, {'Август, небо сыплется. На крыше уже сидят соседи, и никто не говорит вслух, что загадал.','August, the sky is falling. The neighbours sit on the roof and nobody says what they wished.'}, 'august',
    { {'Загадать денег','Wish for money'}, function(p) local n = dice(12); p.cash = p.cash + n; return L('Утром в старом пальто нашлось ', 'In the morning an old coat gave up ') .. V.dollars(n) .. '.' end }, { {'Загадать покоя','Wish for peace'}, { stress = -20, mood = 8 }, {'Сбылось сразу и до утра.','It came true at once and lasted until morning.'} } },
}
for k, d in ipairs(S) do Scene.add({ ['fc_' .. k] = { thing = true, t = d[1], x = d[2], o = { d[4], d[5] } } }) end
local function week(p)
  if not p.alive then return end
  if V.noEvents or Scene.q[1] or not W.S(V.hero) or V.jailed and V.jailed() or (V.elapsed or 0) < (F.next or 20) or V.Trip and V.Trip.away() then return end
  F.next = (V.elapsed or 0) + 28 + dice(30)
  F.seen = F.seen or {}
  for _ = 1, 8 do
    local k = dice(#S); local w = S[k][3]; local m = V.current()
    if not F.seen[k] and (w ~= 'winter' or (m == 12 or m <= 2) and V.heat(V.hero) <= 2) and (w ~= 'august' or m == 8) then
      local n = 0; F.seen[k] = true; for _ in pairs(F.seen) do n = n + 1 end; if n >= #S - 2 then F.seen = { [k] = true } end
      Scene.push('fc_' .. k, { n = w == true and M.take() or nil }); return
    end
  end
end
-- The wide world goes on beyond the map
local function day()
  if F.y == V.year then return end
  if not F.y then F.y = V.year; return end
  if V.current() < 3 then return end
  F.y = V.year
  for _, y in ipairs(YEAR) do if y[1] == V.year then V.log(L('Мир','The world'), L(y[2], y[3])); if V.Events then V.Events.news = L(y[2], y[3]) end end end
end
App.reg('facts', { reset = function() F = { n = 0 } end, week_end = week, day_step = day, extra = function() return F end, setExtra = function(x) F = x or {}; F.n = F.n or 0 end })
