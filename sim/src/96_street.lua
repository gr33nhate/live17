-- The street and the underworld, carried over from the old game (src/32_street.lua, src/11_underworld.lua) onto the
-- new rules. The street: a name in the streets, the police's attention in each country, small jobs (pockets, a shop,
-- a lane), a big job with the gang, the gang itself, districts and their bosses, and the street's
-- own scenes. The club and underworld: bets and the group with its ranks and dangerous missions.
-- The mini-games of the old game are left out: a job is decided by the hero's qualities, name and luck.
-- Every sum goes through S.pay: loot comes out of the town's people or owners, a gang's share stays in the town,
-- the mail car carries the country's money ('world'); the law is 87_law (S.Law.crime / open), town safety 86_civic.
-- Memory is tight: one function (act) does every button, outcomes of scenes are data read by run().
-- State S.st.sw: r name 0..100, ht[nat] police attention, g gang { n nick, f, s strength, l loyalty, c town },
--   tf[town] turf, dd[town] bosses removed, k kills, l last job day, bd last big job, pk the job picked, gh vd hd lk days of ghost / revenge / next robbery / the lock, inc the week;
--   nb bets' result, ban, ev the counter, rk rank, oc town of the group, en missions done, lm last mission,
--   ms mission { t town, p person, r reward, k stage }.
local S = Sim
local L, T, F, U, Hero, Scene = S.L, S.T, S.F, S.U, S.Hero, S.Scene
local clamp, min, max, money, pay, hash, rnd = S.clamp, math.min, math.max, S.money, S.pay, S.hash, S.rnd
local RATE, tab, q = 40, { 1, 1 }, Hero.q
Hero.CAUSE.violence = {'насилие', 'violence'}
local function st()
  local s = S.st.sw
  if not s then s = { r = 0, ht = {}, g = {}, tf = {}, dd = {}, k = 0, rk = 0, en = 0, nb = 0 }; S.st.sw = s end
  return s
end
local NM = S.data({
  { {'Сава','Sava'}, {'Фома','Foma'}, {'Аркадий','Arkady'}, {'Мирон','Miron'}, {'Лука','Luka'}, {'Клим','Klim'} },
  { {'Портной','the Tailor'}, {'Косой','Crosseye'}, {'Бухгалтер','the Bookkeeper'}, {'Тихий','the Quiet'}, {'Мясник','the Butcher'}, {'Скрипач','the Fiddler'}, {'Гвоздь','the Nail'} },
  { {'Шило','Awl'}, {'Борода','Beard'}, {'Студент','Student'}, {'Рыжая','Red Rose'}, {'Моряк','Sailor'}, {'Лиса','Vixen'}, {'Кирпич','Brick'}, {'Немой','Mute'}, {'Графиня','Countess'}, {'Пекарь','Baker'} },
  { { {'Лавка ювелира','The jeweller'}, 90, 25 }, { {'Почтовый вагон','The mail car'}, 220, 45 }, { {'Банк','The bank'}, 520, 70 } },
  { { {'Ночью, через крышу','At night, by the roof'}, 5, 1, 240, -10, 80 }, { {'Днём, в масках и быстро','By day, masked and fast'}, 5, 2, 240, 12, 115 }, { {'В форме инкассаторов','Dressed as cash guards'}, 5, 3, 240, 0, 100 } },
  {
    { ht = 12, try = { 50, 'f' }, ok = { tf = 18, tr = 14, nm = 4, s = {'Две улицы за вами. Фонари там теперь зажигают по вашему слову.', 'Two streets are yours. The lamps there are lit at your word now.'} },
      bad = { hurt = 10, hr = 12, tf = -10, gl = -8, s = {'Отступали дворами. {2} даже не вышел из дома.', 'You fell back through the yards. {2} did not even leave his house.'} } },
    { try = { 34, 't' }, ok = { tf = 12, tr = 10, cap = 90, s = {'{2} уступил вам рынок. Чай был крепкий, руки на виду.', '{2} gave up the market. The tea was strong and all hands were on the table.'} },
      bad = { nm = -2, s = {'{2} выслушал, посмеялся и вылил ваш чай в фикус.', '{2} listened, laughed and poured your tea into the ficus.'} } },
    { ht = 35, try = { 22, 'f' }, ok = { kl = 1, tf = 45, nm = 14, fx = { mood = -30 }, set = 'gh', days = 8, rd = 20, cr = 'murder', ca = 15, ls = {' Полиция тоже смотрела.', ' So did the police.'},
        s = {'{2} больше не хозяин этих улиц. На похоронах было много цветов, и все смотрели на вас.', '{2} no longer rules these streets. There were many flowers at the funeral and everyone watched you.'} },
      bad = { try = { 22, 'p' }, ok = { die = {'{2} ждал вас. Стул напротив был уже отодвинут.', '{2} was waiting. The chair opposite had been drawn back.'} },
        bad = { hurt = 35, nm = -3, set = 'vd', days = 5, rd = 12, s = {'{2} выжил и запомнил. Вас тоже пришлось зашивать.', '{2} survived and remembers. You had to be stitched up too.'} } } } },
  { false,
    { try = { 60, 'p' }, ok = { rw = 50, cr = 'raid', ca = 40, ls = {' Вас задержали: назначен суд.', ' You were detained: a trial is set.'}, s = {'Договорились, половина платы ваша.', 'Settled: half the pay is yours.'} },
      bad = { ms = 1, s = {'Разговор не вышел. Решайте снова.', 'Talks failed. Decide again.'} } },
    { try = { 15, 'p' }, ok = { die = 1 }, bad = { rw = 100, hurt = 12, cr = 'raid', ca = 40, ls = {' Вас задержали: назначен суд.', ' You were detained: a trial is set.'}, s = {'Сделано. Плата получена.', 'Done. You were paid.'} } },
    false,
    { try = { 18, 'p' }, ok = { die = 1 }, bad = { rw = 100, kl = 1, fx = { mood = -25 }, cr = 'felony', ca = 40, ls = {' Вас задержали: назначен суд.', ' You were detained: a trial is set.'}, s = {'Сделано. Плата получена.', 'Done. You were paid.'} } } },
  { ht = 3, try = { 50, 'k' }, ok = { nm = 1, gt = { 3, 5, 4 }, s = {'В кошельке {1} и чужая расчёска.', 'The purse held {1} and a stranger\'s comb.'} },
    bad = { s = {'', ''}, cr = 'theft', ca = 22, ls = {'Вас отвели в участок, будет суд.', 'You were taken to the station, there will be a trial.'}, lt = {'Вы вырвались и два квартала не оборачивались.', 'You broke free and did not look back for two blocks.'} } },
  { ht = 4, try = { 50, 'k' }, ok = { nm = 1, gt = { 5, 5, 5, 'biz' }, stock = 1, cr = 'theft', ca = -40, ls = {' Хозяин вспомнил ваше лицо. Будет суд.', ' The owner remembered your face. There will be a trial.'}, s = {'Вещи ушли за {1}, и колбаса осталась себе.', 'The things went for {1}, and the sausage stayed with you.'} },
    bad = { s = {'', ''}, cr = 'theft', ca = 24, ls = {'Участок через дорогу. Будет суд.', 'The station is across the road. There will be a trial.'}, lt = {'Вас выгнали метлой. Метла новая, из той же лавки.', 'You were chased out with a broom. A new one, from the same shop.'} } },
  { {'Независимый','Independent'}, {'Рядовой участник','Member'}, {'Глава группы','Group Boss'}, {'Глава города','City Boss'}, {'Глава страны','Country Boss'} },
  { { {'Карманы','Pockets'}, 3, 0, 60 }, { {'Лавка','A shop'}, 3, 1, 60 }, { {'Переулок','A lane'}, 4, 0, 90 } },
  { { {'Вытеснить его людей','Push his people out'}, 6, 1, 180 }, { {'Договориться о разделе','Agree on a division'}, 6, 2, 180 } },
  { { {'Отказаться','Refuse'}, 16, 1 }, { {'Договориться','Negotiate'}, 16, 2 }, { {'Сделать без крови','Do it without blood'}, 16, 3 }, { {'Убить...','Kill...'}, 16, 4 } },
  { { {'Отказаться от убийства','Step back'}, 16, 6 }, { {'Подтвердить убийство','Confirm the killing'}, 16, 5 } },
  { { {'Пойти на убийство?','Go for a killing?'}, {'Можно погибнуть самому. Полиция будет искать, а ночью придут сны.','You may die yourself. The police will search, and at night there will be dreams.'}, {'Идти','Go'}, 6, 3 },
    { {'Вступить в группу?','Join the group?'}, {'Вам начнут давать поручения, а с роста ступени — долю. Полиция и соседи это заметят: доверие знакомых снизится.','You will get missions and later a share. Police and neighbours will notice: friends trust you less.'}, {'Вступить','Join'}, 17 } },
  { {'король улиц','king of the streets'}, {'хозяин города','boss of a town'}, {'вас обходят стороной','people step aside'}, {'имя на слуху','a known name'}, {'мелкая рыба','small fry'}, {'чистые руки','clean hands'} },
})
-- the lane, read by run(): 1 blocking the way, 2 with a knife, 3 what the knife says first; a man's words, then a woman's
local MG = S.data({
  { try = { 62, 'u' }, ok = { ht = 16, nm = 2, fx = { mood = -11 }, gm = 1, s = {'Он отдал кошелёк сам. Добыча {1}. ', 'He handed the purse over himself. You took {1}. '}, sf = {'Она отдала кошелёк сама. Добыча {1}. ', 'She handed the purse over herself. You took {1}. '}, cr = 'robbery', ca = 0, ls = {'На углу стоял постовой.', 'A policeman stood at the corner.'}, lt = {'Шаги стихли.', 'The steps died away.'} },
    bad = { try = { 35, 'p' }, ok = { ht = 8, try = { 50, 'l' }, ok = { s = {'Из-за угла вышел патруль с фонарями. ', 'A patrol with lanterns turned the corner. '}, lt = {'Вы ушли дворами, с пустыми руками.', 'You left through the yards, empty-handed.'} }, bad = { s = {'Из-за угла вышел патруль с фонарями. ', 'A patrol with lanterns turned the corner. '}, cr = 'robbery_try', ca = 40, ls = {'Убежать не вышло. Будет суд.', 'You did not get away. A trial follows.'}, lt = {'Вы ушли дворами, с пустыми руками.', 'You left through the yards, empty-handed.'} } }, bad = { ht = 14, nm = -1, try = { 40, 'b' }, ok = { lp = 15, hurt = 12, hr = 15, fx = { mood = -12 }, s = {'Он оказался сильнее. Вы лежите в луже, а ваши {1} уходят вместе с ним.', 'He was the stronger one. You lie in a puddle, and your {1} walk away with him.'}, sf = {'Она оказалась сильнее. Вы лежите в луже, а ваши {1} уходят вместе с ней.', 'She was the stronger one. You lie in a puddle, and your {1} walk away with her.'}, cr = 'robbery_try', ca = 10, ls = {' Потом был участок.', ' Then came the police station.'} }, bad = { hurt = 5, s = {'Он оттолкнул вас к стене и побежал на свет. Кошелёк убежал с ним.', 'He pushed you against the wall and ran for the light. The purse ran with him.'}, sf = {'Она оттолкнула вас к стене и побежала на свет. Кошелёк убежал с ней.', 'She pushed you against the wall and ran for the light. The purse ran with her.'}, cr = 'robbery_try', ca = 0, ls = {' Через квартал он нашёл постового.', ' A block away he found a policeman.'}, lf = {' Через квартал она нашла постового.', ' A block away she found a policeman.'} } } } },
  { try = { 62, 'u' }, ok = { ht = 24, nm = 3, fx = { mood = -16 }, gm = 1, s = {'Он отдал кошелёк сам. Добыча {1}. ', 'He handed the purse over himself. You took {1}. '}, sf = {'Она отдала кошелёк сама. Добыча {1}. ', 'She handed the purse over herself. You took {1}. '}, cr = 'robbery', ca = 0, ls = {'На углу стоял постовой.', 'A policeman stood at the corner.'}, lt = {'Шаги стихли.', 'The steps died away.'} },
    bad = { try = { 35, 'p' }, ok = { ht = 8, try = { 50, 'l' }, ok = { s = {'Из-за угла вышел патруль с фонарями. ', 'A patrol with lanterns turned the corner. '}, lt = {'Вы ушли дворами, с пустыми руками.', 'You left through the yards, empty-handed.'} }, bad = { s = {'Из-за угла вышел патруль с фонарями. ', 'A patrol with lanterns turned the corner. '}, cr = 'robbery_try', ca = 40, ls = {'Убежать не вышло. Будет суд.', 'You did not get away. A trial follows.'}, lt = {'Вы ушли дворами, с пустыми руками.', 'You left through the yards, empty-handed.'} } }, bad = { ht = 20, try = { 22, 'p' }, ok = { kl = 1, nm = 8, ht = 30, fx = { mood = -65 }, set = 'gh', days = 10, rd = 20, gm = 1, s = {'Он бросился на нож. Упал и больше не встал. У вас {1} и его часы. Часы идут.', 'He threw himself at the knife, fell and did not get up. You have {1} and his watch. It is still ticking.'}, sf = {'Она бросилась на нож. Упала и больше не встала. У вас {1} и её часы. Часы идут.', 'She threw herself at the knife, fell and did not get up. You have {1} and her watch. It is still ticking.'}, cr = 'murder', ca = 25, ls = {' Вас видели.', ' You were seen.'} }, bad = { nm = -1, try = { 40, 'b' }, ok = { lp = 15, hurt = 12, hr = 15, fx = { mood = -12 }, s = {'Он оказался сильнее. Вы лежите в луже, а ваши {1} уходят вместе с ним.', 'He was the stronger one. You lie in a puddle, and your {1} walk away with him.'}, sf = {'Она оказалась сильнее. Вы лежите в луже, а ваши {1} уходят вместе с ней.', 'She was the stronger one. You lie in a puddle, and your {1} walk away with her.'}, cr = 'robbery_try', ca = 10, ls = {' Потом был участок.', ' Then came the police station.'} }, bad = { hurt = 5, s = {'Он оттолкнул вас к стене и побежал на свет. Кошелёк убежал с ним.', 'He pushed you against the wall and ran for the light. The purse ran with him.'}, sf = {'Она оттолкнула вас к стене и побежала на свет. Кошелёк убежал с ней.', 'She pushed you against the wall and ran for the light. The purse ran with her.'}, cr = 'robbery_try', ca = 0, ls = {' Через квартал он нашёл постового.', ' A block away he found a policeman.'}, lf = {' Через квартал она нашла постового.', ' A block away she found a policeman.'} } } } } },
  { {'Лезвие поймало свет фонаря. ', 'The blade caught the light of the lamp. '}, {'Лезвие поймало свет фонаря. Он посмотрел на нож, как на вызов. ', 'The blade caught the light of the lamp. He looked at it as at a challenge. '} },
})
-- A scene: t, x, o = { { label, step } }. A step is read by run(): lose ('m' the sum of the scene, or old dollars)
-- goes to the town's people, buy to its owners, get comes from the people ('m' gives back what was lost), fx, hurt,
-- nm the name, set/days a clock, law a case, mug the lane, die, try { base, n nerve | l luck | c charm | g gang |
-- r name at least | p plain } with ok / bad, s the text ({1} the sum)
local SC = S.data({
  { t = {'Переулок','The lane'}, x = {'Клерк с портфелем. Прижимает его к груди, как ребёнка.','A clerk with a case. He holds it like a child.'}, o = {
    { {'Преградить дорогу','Block the way'}, { mug = 1 } }, { {'Достать нож','Draw a knife'}, { mug = 2 } },
    { {'Пропустить','Let him pass'}, { fx = { mood = 2 }, s = {'Прохожий так и не узнал, какой сегодня был вечер.','He never learned what kind of evening it was.'} } } } },
  { t = {'Переулок','The lane'}, x = {'Господин в хорошем пальто, навеселе. Поёт и здоровается с фонарями.','A gentleman in a good coat, tipsy. He sings and greets the lamps.'}, o = {
    { {'Преградить дорогу','Block the way'}, { mug = 1 } }, { {'Достать нож','Draw a knife'}, { mug = 2 } },
    { {'Пропустить','Let him pass'}, { fx = { mood = 2 }, s = {'Прохожий так и не узнал, какой сегодня был вечер.','He never learned what kind of evening it was.'} } } } },
  { t = {'Переулок','The lane'}, x = {'Грузчик после смены. Плечи не помещаются в переулок.','A docker after his shift. His shoulders do not fit the lane.'}, o = {
    { {'Преградить дорогу','Block the way'}, { mug = 1 } }, { {'Достать нож','Draw a knife'}, { mug = 2 } },
    { {'Пропустить','Let him pass'}, { fx = { mood = 2 }, s = {'Прохожий так и не узнал, какой сегодня был вечер.','He never learned what kind of evening it was.'} } } } },
  { t = {'Переулок','The lane'}, x = {'Старуха с узлом. Смотрит прямо на вас: «Ты чей будешь?»','An old woman with a bundle. She looks straight at you: "Whose boy are you?"'}, o = {
    { {'Преградить дорогу','Block the way'}, { mug = 1 } }, { {'Достать нож','Draw a knife'}, { mug = 2 } },
    { {'Донести ей узел до дома','Carry the bundle home for her'}, { fx = { mood = 14, food = 25 }, s = {'Дома она накормила вас и спрятала кошелёк при вас, не стесняясь.','She fed you at home and hid her purse before your eyes, without shame.'} } } } },
  { t = {'Переулок','The lane'}, x = {'Отставной военный, идёт в ногу сам с собой.','A retired soldier, marching in step with himself.'}, o = {
    { {'Преградить дорогу','Block the way'}, { mug = 1 } }, { {'Достать нож','Draw a knife'}, { mug = 2 } },
    { {'Пропустить','Let him pass'}, { fx = { mood = 2 }, s = {'Прохожий так и не узнал, какой сегодня был вечер.','He never learned what kind of evening it was.'} } } } },
  { t = {'Переулок без фонарей','A lane without lamps'}, x = {'Трое отделились от стены. «Вечер добрый. Что в карманах?» Вопрос задан так, будто ответ им известен.','Three men left the wall. "Good evening. What have you in your pockets?" They ask as if they knew the answer.'}, o = {
    { {'Отдать кошелёк','Give them the wallet'}, { lose = 'm', fx = { mood = -10 }, s = {'Забрали {1}. Один пожелал хорошего вечера и, кажется, искренне.', 'They took {1}. One wished you a good evening and seemed to mean it.'} } },
    { {'Бежать','Run'}, { try = { 62, 'l' }, ok = { s = {'Вы бежали, пока не кончился город. Потом вернулись.', 'You ran until the town ended. Then you came back.'} },
      bad = { lose = 'm', hurt = 12, s = {'Догнали на втором углу. Отдали {1}.', 'They caught you at the second corner. You lost {1}.'} } } },
    { {'Драться','Fight'}, { try = { 22, 'n' }, ok = { nm = 2, get = 9, s = {'Двое лежат, третий извиняется. У них нашлось {1}.', 'Two are down, the third apologises. They had {1}.'} },
      bad = { try = { 4, 'p' }, ok = { lose = 'm', die = {'Надо было отдать кошелёк. В нём было {1}.', 'The wallet should have been given up. It held {1}.'} },
        bad = { lose = 'm', hurt = 10, s = {'Их было трое. Забрали {1}.', 'There were three. They took {1}.'} } } } },
    { {'Заговорить им зубы','Talk them out of it'}, { try = { 45, 'c' }, ok = { s = {'Через десять минут они жаловались вам на начальство. Один просил совета о женитьбе.', 'In ten minutes they were complaining to you about their boss. One asked for advice on marriage.'} },
      bad = { lose = 'm', fx = { mood = -6 }, s = {'«Красиво говорит. Жалко, что богатый». Забрали {1}.', '"Speaks well. A pity he is rich." They took {1}.'} } } },
    { {'Назвать своё имя','Say your name'}, { try = { 20, 'r' }, ok = { nm = 1, s = {'Молчание. Потом вас проводили до дома и несли вашу сумку.', 'Silence. Then they walked you home and carried your bag.'} },
      bad = { lose = 'm', s = {'Имя им ничего не сказало. Кошелёк сказал больше: {1}.', 'The name told them nothing. The wallet told more: {1}.'} } } } } },
  { t = {'Чужие следы','Strange footprints'}, x = {'Дверь открыта, ящики на полу. Вор доел ваш суп и вымыл тарелку.','The door is open, drawers on the floor. The thief finished your soup and washed the plate.'}, o = {
    { {'Заявить в полицию','Tell the police'}, { lose = 'm', try = { 25, 'p' }, ok = { get = 'm', s = {'Нашли за день: вор вернулся за рецептом супа.', 'Found in a day: the thief came back for the recipe.'} },
      bad = { s = {'Унесли {1}. В участке записали и вздохнули.', 'Stolen: {1}. The station wrote it down and sighed.'} } } },
    { {'Поставить хороший замок · $6','Fit a good lock · $6'}, { lose = 'm', buy = 6, set = 'lk', days = 336, s = {'Унесли {1}. Новый замок год будет хранить то, что осталось.', 'Stolen: {1}. The new lock will guard what is left for a year.'} } },
    { {'Спросить на улице','Ask in the street'}, { try = { 15, 'r' }, ok = { s = {'К вечеру всё лежало у двери, с запиской «обознались».', 'By evening it all lay at the door with a note: "wrong address".'} },
      bad = { lose = 'm', s = {'Улица пожала плечами.', 'The street shrugged.'} } } } } },
  { t = {'Не спится','No sleep'}, x = {'Третью ночь вы слышите, как идут чужие часы. Вы продали их неделю назад.','For the third night you hear a stranger\'s watch ticking. You sold it a week ago.'}, o = {
    { {'Отнести деньги семье','Take money to the family'}, { lose = 40, fx = { mood = 27 }, s = {'Вы оставили {1} под дверью. Часы стали тише.', 'You left {1} at the door. The ticking grew softer.'} } },
    { {'Выпить и забыть','Drink and forget'}, { hurt = 6, buy = 4, fx = { mood = 4 }, s = {'Забыли всё, кроме этого.','You forgot all but that.'} } },
    { {'Прийти с повинной','Give yourself up'}, { law = 'confess', fx = { mood = 40 }, s = {'Следователь налил чаю. Вы впервые выспались, на стуле.', 'The detective poured tea. You slept at last, on a chair.'} } } } },
  { t = {'Ответный визит','A return visit'}, x = {'Ночью в окно влетел камень, обёрнутый в карту города. Ваш дом обведён.','At night a stone came through the window, wrapped in a map of the town. Your house is circled.'}, o = {
    { {'Ударить первым','Strike first'}, { try = { 35, 'g' }, ok = { nm = 6, s = {'К утру карту перерисовали.', 'By morning the map had been redrawn.'} }, bad = { hurt = 22, s = {'Там вас и ждали.', 'They were waiting for just that.'} } } },
    { {'Заплатить за мир · $40','Pay for peace · $40'}, { lose = 40, fx = { mood = 6 }, s = {'Вам прислали новое стекло. С вырезанной буквой.','They sent you a new pane. With a letter cut into it.'} } },
    { {'Уехать на время','Leave for a while'}, { fx = { mood = -6 }, s = {'Чемодан под кроватью всегда был хорошей мыслью.','A suitcase under the bed was always a good idea.'} } } } },
  { t = {'Ученик','An apprentice'}, x = {'Мальчишка лет двенадцати просится в банду. Говорит, что уже украл трамвай. Трамвай вернули.','A boy of twelve wants to join the gang. He says he has stolen a tram. The tram was returned.'}, o = {
    { {'Отвести в школу за ухо','Lead him to school by the ear'}, { fx = { mood = 10 }, s = {'Учительница спросила, не учились ли вы тут. Учились.','The teacher asked if you had studied here. You had.'} } },
    { {'Пусть носит записки','Let him carry notes'}, { nm = 2, s = {'Записки он читал и исправлял ошибки.', 'He read the notes and corrected the spelling.'} } } } },
})
-- with n: add to the police's attention in this country (a bought chief halves it); answers it
local function heat(n)
  local s, k = st(), S.W.natOf(Hero.town())
  if n then
    n = clamp((s.ht[k] or 0) + n, 0, 100); s.ht[k] = n > 0 and n or nil
  end
  return s.ht[k] or 0
end
local function crew() local n = 0; for _, m in ipairs(st().g) do n = n + m.s end; return n end
local function nerve() return q(1) * 2 + q(2) + q(3) + 24 + st().r // 8 - (S.st.hero.health < 40 and 12 or 0) end
local function cls(t) local p = S.Town.pop(t); return p >= 3000 and 3 or p >= 800 and 2 or 1 end
-- money to the hero out of a town's account (none: the world), no more than it holds; from the hero, no more than he has
local function take(n, kind, id)
  local acc = 'world'
  if kind then id = id or Hero.town().id; acc = { id, kind }; n = min(n, max(0, S.st.towns[id][kind])) end
  if n <= 0 then return 0 end
  pay(acc, 'hero', n, 'crime')
  return n
end
local function give(n, kind, id)
  n = min(n, max(0, S.st.hero.cash))
  if n <= 0 then return 0 end
  pay('hero', { id or Hero.town().id, kind or 'folk' }, n, 'crime')
  return n
end
local function diary(pair, ...) S.Press.note('case', pair, 0, ...) end
-- the town's watch decides (87_law); add makes it likelier or rarer
local function caught(kind, add, sum) return rnd(100) <= 60 + (add or 0) and S.Law.crime(kind, Hero.town().id, sum or 0) end
-- the old game never let a lost fight end a life by itself: only a knife or a bullet does that
local function hurt(n) local h = S.st.hero; Hero.fx({ health = -min(n, max(0, h.health - 6)) }, 'violence') end
local function die(pair, ...)
  local h = S.st.hero
  if type(pair) == 'table' then diary(pair, ...) end
  h.hurt, h.health = { violence = 999 }, 0
  Hero.die()
end
-- minutes and strength; once: one such job a day
local function can(e, mins, once)
  local h, s, sd = S.st.hero, st(), S.st
  local no = (h.jail or h.army) and L('Не сейчас.', 'Not now.') or e > 0 and h.energy < e + 8 and L('Нет сил на такое дело.', 'No strength for such a job.')
    or once and s.l == sd.day and L('На сегодня хватит. Жадных ловят первыми.', 'Enough for today. The greedy are caught first.')
    or sd.min + mins > S.DAY and L('Сегодня уже не успеть.', 'Too late for that today.')
  if no then S.note(no); return end
  sd.min, h.energy = sd.min + mins, h.energy - (e > 0 and Hero.tire(e) or 0)
  if once then s.l = sd.day end
  return true
end

-- ---------------------------------------------------------------- the lane and the scenes
local TOUGH = { 20, 10, 45, 15, 60 }
local function run(o, a, x)
  local s, id = st(), Hero.town().id
  if o.lose then x = give(o.lose == 'm' and a.m or o.lose * RATE) end
  if o.buy then give(o.buy * RATE, 'biz') end
  if o.get then x = take(o.get == 'm' and x or rnd(o.get) * RATE, 'folk') end
  if o.gm then x = take(a.m, 'folk') end
  if o.lp then x = give(S.st.hero.cash * o.lp // 100 + rnd(6) * RATE) end
  if o.gt then x = take((o.gt[1] + rnd(o.gt[2]) + a.c * o.gt[3]) * RATE, o.gt[4] or 'folk') end
  if o.stock then S.st.hero.stock = S.st.hero.stock + 1 end
  if o.rw then x = take(a.ms.r * o.rw // 100, 'biz', a.ms.t); s.en = s.en + 1 end
  if o.ms then s.ms = a.ms end
  if o.fx then Hero.fx(o.fx) end
  if o.hurt then hurt(o.hurt + rnd(o.hr or 1) - 1) end
  if o.nm then s.r = clamp(s.r + o.nm, 0, 100) end
  if o.ht then heat(o.ht) end
  if o.set then s[o.set] = S.st.day + o.days + rnd(o.rd or 1) end
  if o.law then S.Law.crime(o.law, id, 0, true) end
  if o.gl then for _, m in ipairs(s.g) do m.l = m.l + o.gl end end
  if o.kl then s.k = s.k + 1; if a.bs then s.dd[id] = (s.dd[id] or 0) + 1 end end
  if o.tf then
    local v = clamp((s.tf[id] or 0) + o.tf + rnd(o.tr or 1) - 1, 0, o.cap or 100)
    s.tf[id] = v > 0 and v or nil
    if v >= 100 and not s.crown then s.crown = true; diary({ 'Улицы города {1} теперь ваши.', 'The streets of {1} are yours now.' }, S.Town.pair(Hero.town())) end
  end
  if o.mug then
    local n, w = nerve(), TOUGH[a.w]
    a.u, a.b, a.pre = n // 2 - w + (o.mug == 2 and (w >= 45 and -10 or 15) or 0), w - n, o.mug == 2 and T(MG:get(3)[w >= 45 and 2 or 1]) or ''
    return run(MG:get(o.mug), a)
  end
  if o.die then return die(o.die, money(x or 0), a.bs) end
  local y = o.try
  if y then
    local k = y[2]
    y = k == 'r' and (s.r >= y[1] and 100 or 0) or k == 'p' and y[1] or clamp(y[1] + (k == 'n' and nerve() or k == 'l' and q(6) * 6 or k == 'c' and q(5) * 8 or k == 'g' and crew()
      or k == 't' and s.r // 3 + q(5) * 5 + q(4) * 2 or a[k] or 0), 5, 95)
    return run(rnd(100) <= y and o.ok or o.bad, a, x)
  end
  y = (a.pre or '') .. F(T(a.w == 4 and o.sf or o.s), money(x or 0), a.bs)
  if o.cr and caught(o.cr, o.ca) then return y .. T(a.w == 4 and o.lf or o.ls) end
  return o.lt and y .. T(o.lt) or y
end
do
  local OPT = {}
  for k = 1, 5 do OPT[k] = { function(a) return S.Story.sums(T(SC:get(a.k).o[k][1])) end, function(a) return run(SC:get(a.k).o[k][2], a) end } end
  for _, n in ipairs({ 2, 3, 5 }) do Scene.def('sw' .. n, { t = function(a) return T(SC:get(a.k).t) end, x = function(a) return T(SC:get(a.k).x) end, o = table.move(OPT, 1, n, 1, {}) }) end
end

-- ---------------------------------------------------------------- the street's people, the boss, the money of the districts
local function gname(m) return T(NM:get(3)[m.n]) end
-- the master of a town's streets until somebody moves him: his name and his strength
local function boss(t)
  local n, sd = st().dd[t.id] or 0, S.st.seed
  return T(NM:get(1)[hash(sd, t.id * 7, 731 + n) % 6 + 1]) .. ' ' .. T(NM:get(2)[hash(sd, t.id * 11, 733 + n) % 7 + 1]),
    12 + cls(t) * 14 + (10 - S.Civic.scales(t).safe) * 3 + hash(sd, t.id, 735 + n) % 15
end
local function income(id, v) return v * (6 + cls(S.st.towns[id]) * 11) * (v >= 100 and 14 or 10) // 1000 * RATE end

-- ---------------------------------------------------------------- every button: act(what, argument) -> the text of what came of it
local act
local function cb(k, a) return function()
  local r = act(k, a)
  if S.st.hero.dead then S.forget(); U.home('dead') elseif r then S.note(r) end
end end
act = function(k, a)
  local s, h, t, d = st(), S.st.hero, Hero.town(), S.st.day
  if k == 1 then tab[a // 10] = a % 10
  elseif k == 2 then s.pk = a
  elseif k == 3 then -- pockets (a 0) or a shop (a 1)
    if not can(8 + a * 2, 60, 1) then return end
    return run(NM:get(8 + a), { k = q(3) * 9 + q(6) * 5 + s.r // 5, c = cls(t) })
  elseif k == 4 then -- the lane
    if not can(16, 90, 1) then return end
    local w = rnd(5)
    Scene.push('sw3', { k = w, w = w, m = (6 + rnd(8) + cls(t) * 5 + (w == 2 and 14 or 0)) * RATE })
    U.go('scene')
  elseif k == 5 then -- the big job: a the plan, s.pk the target
    local b, p = NM:get(4)[s.pk], NM:get(5)[a]
    if #s.g < s.pk then return L('Нужны люди: ', 'People needed: ') .. s.pk .. '.' end
    if s.bd and d - s.bd < 30 then return L('После прошлого дела надо выждать дней: ', 'After the last job wait days: ') .. 30 - d + s.bd .. '.' end
    if not can(35, 240, 1) then return end
    -- the safe first: how many bags it gave and whether the bell rang
    local v, x = 45 + q(3) * 9 + q(6) * 5 + rnd(41) - 21 - s.pk * 5, T(b[1]) .. '. '
    local bags = clamp((v - 20) // 15, 0, 5)
    s.bd = d
    if v >= 30 and bags == 0 then
      heat(6)
      x = caught('raid_try', 10) and L('Сторож запомнил лица. Будет суд.', 'The watchman remembered your faces. A trial follows.') or L('Ушли через крышу, ни с чем.', 'You left by the roof with nothing.')
    else
      local ok = rnd(100) <= clamp(58 + crew() - b[3] + nerve() // 2 - p[5] - heat() // 4 - (v < 30 and 34 or 0) + q(6) * 3, 6, 94)
      heat(25 + s.pk * 10)
      if ok then
        local n = take(b[2] * p[6] // 10 * (35 + bags * 25) // 100 * (80 + rnd(40)) // 100 * RATE // 10, s.pk ~= 2 and 'biz' or nil)
        local my = n * 2 // (2 + #s.g)
        if n > my then pay('hero', { t.id, 'folk' }, n - my, 'crime') end   -- the people's shares stay in the town
        s.r = min(100, s.r + 6 + s.pk * 4)
        for _, m in ipairs(s.g) do m.l, m.s = min(100, m.l + 10), min(60, m.s + 2) end
        x = x .. F(L('Чисто. Всего {1}, ваша доля {2}.', 'Clean. In all {1}, your share {2}.'), money(n), money(my))
      else
        hurt(10 + rnd(15))
        x = x .. L('Сработал колокол. Отстреливались до угла. ', 'The bell rang. It was a fight to the corner. ')
        if rnd(2) == 1 then x = x .. gname(table.remove(s.g, rnd(#s.g))) .. L(' не вернулся.', ' did not come back.') end
      end
      if caught('armed', ok and 0 or 30) then x = x .. L(' Вас опознали, будет суд.', ' You were identified, a trial follows.') end
    end
    s.pk = nil
    diary({ '{1}', '{1}' }, x)
    return x
  elseif k == 6 then -- 1 push his people out, 2 talk, 3 kill the boss
    local bs, str = boss(t)
    if #s.g < 1 and a ~= 3 then return L('Одному улицы не взять. Соберите людей.', 'Nobody takes the streets alone. Gather people.') end
    if not can(28, 180, 1) then return end
    return run(NM:get(6)[a], { bs = bs, f = crew() + nerve() // 2 + (s.tf[t.id] or 0) // 4 - str * (a == 3 and 1 or 2) // 2 })
  elseif k == 8 then -- take a recruit
    local c = a.s * 2 * RATE
    if #s.g >= 5 then return L('Пятеро уже много: за одним столом не помещаетесь.', 'Five is plenty: the table is full.') end
    if s.r < 5 then return L('«А ты кто?» Сначала нужно имя. Его делают делами.', '"And who are you?" First make a name by deeds.') end
    if h.cash < c then return L('Задаток: ', 'An advance: ') .. money(c) .. '.' end
    give(c); s.g[#s.g + 1] = a
    return gname(a) .. L(' теперь с вами.', ' is with you now.')
  elseif k == 9 then table.remove(s.g, a)
  elseif k == 10 then -- a bet of a old dollars, settled the same evening
    a = a * RATE
    if h.cash < a then return L('Не хватает свободных денег', 'Not enough cash') end
    if not can(0, 30) then return end
    pay('hero', { t.id, 'biz' }, a, 'bet')
    local r = rnd(100)
    if r <= 6 then return F(L('Матч отменён из-за ливня — взнос {1} возвращён.', 'Match rained out — {1} stake refunded.'), money(take(a, 'biz'))) end
    if r > 42 then s.nb = s.nb - a; return F(L('ПРОИГРЫШ 0:2! Ставка -{1} ушла букмекеру.', 'LOSS 0:2! Lost stake -{1}.'), money(a)) end
    r = take(a * 24 // 10, 'biz')
    s.nb = s.nb + r - a
    return F(L('ПОБЕДА 2:1! Выплата +{1} (чистыми +{2})!', 'WIN 2:1! Payout +{1}!'), money(r), money(r - a))
  elseif k == 11 then -- an evening at the counter
    if s.ev == d then return L('На сегодня смена в конторе отработана.', 'You already worked there today.') end
    if not can(9, 180) then return end
    s.ev = d
    return F(L('Вечер за кассой: +{1}.', 'Evening at the counter: +{1}.'), money(take(7 * RATE, 'biz')))
  elseif k == 12 then s.ban = d + 28
  elseif k == 15 then -- a dangerous mission
    if not can(20, 240) then return end
    s.lm, s.ms = d, { t = t.id, p = d * 31 + t.id, r = (55 + s.rk * 15) * RATE, k = 1 }
  elseif k == 16 then -- 1 refuse, 2 talk, 3 without blood, 4 ask to kill, 5 kill, 6 step back
    local m = s.ms
    if not m then return end
    if a == 4 or a == 6 then m.k = a == 4 and 2 or 1; return end
    s.ms = nil
    if a == 1 then s.en = max(0, s.en - 1); return L('Вы отказались.', 'You refused.') end
    return run(NM:get(7)[a], { ms = m })
  elseif k == 17 then -- join the group
    s.rk, s.oc, s.en = 1, t.id, 0
    for _, p in ipairs(h.pp) do if p.town == t.id and p.rel then p.rel = max(0, p.rel - 8) end end
  elseif k == 18 then s.rk = s.rk + 1
  elseif k == 20 then if can(20, 180, true) then S.Echo.push('bg_1', {}) end
  elseif k == 19 then a = NM:get(15)[a]; U.ask(T(a[1]), T(a[2]), T(a[3]), cb(a[4], a[5])) end
end
local function B(label, k, a, sub, off) return { 'b', label, cb(k, a), sub, off } end
-- buttons from the data: { label, what, argument, minutes }
local function put(b, n) for _, x in ipairs(NM:get(n)) do b[#b + 1] = B(T(x[1]), x[2], x[3], x[4] and S.span(x[4])) end end

-- ---------------------------------------------------------------- the nights and the weeks
S.on('night', function(where)
  local h, s, d, t = S.st.hero, S.st.sw or {}, S.st.day, Hero.town()
  if h.dead or h.jail or h.army or Scene.waiting() > 0 then return end
  if s.gh and d >= s.gh then s.gh = nil; return Scene.push('sw3', { k = 8 }) end
  if s.vd and d >= s.vd then s.vd = nil; return Scene.push('sw3', { k = 9 }) end
  local bad = 7 - S.Civic.scales(t).safe
  if d < (s.hd or 12) or S.Towns.gone(t) or bad <= 0 then return end
  -- a night out of doors in a bad town is when the lanes come for you; indoors it is rare
  if h.cash >= 4 * RATE and rnd(1000) <= bad * (where == 'street' and 15 or 3) // 2 // ((s.tf and s.tf[t.id] or 0) >= 60 and 5 or 1) then
    st().hd = d + 25; Scene.push('sw5', { k = 6, m = min(120 * RATE, max(3 * RATE, h.cash * (15 + rnd(20)) // 100)) })
  elseif h.home and h.home.town == t.id and h.cash >= 10 * RATE and d > (s.lk or 0) and rnd(1000) <= bad then
    st().hd = d + 25; Scene.push('sw3', { k = 7, m = min(90 * RATE, max(3 * RATE, h.cash // 5)) })
  end
end)
S.on('week', function()
  local s, h, d = S.st.sw, S.st.hero, S.st.day
  if not s or h.dead then return end
  local t, jail, sum, n, due = Hero.town(), h.jail, 0, #s.g, 0
  for k, v in pairs(s.ht) do v = v - (k == S.W.natOf(t) and 3 or 8); s.ht[k] = v > 0 and v or nil end
  for id, v in pairs(s.tf) do
    sum = sum + take(income(id, v), 'biz', id)
    if jail or n == 0 or h.town ~= id then v = v - (n > 0 and d % 14 < 7 and 0 or 1) elseif v >= 100 then v = 101 end
    s.tf[id] = v > 0 and min(100, v) or nil
  end
  -- while the boss is inside, the people live by their own trade and only slowly lose heart
  if not jail then for _, m in ipairs(s.g) do due = due + (3 + m.s // 8) * RATE end end
  n = give(due)
  s.inc = sum - due
  for k = #s.g, 1, -1 do
    local m = s.g[k]
    m.l = min(100, m.l + (s.inc > 0 and 1 or -2) - (jail and 1 or 0) - (n < due and 20 or 0))
    if m.l <= 15 then
      table.remove(s.g, k)
      local rat = rnd(3) == 1
      if rat then S.Law.open(m.c or t.id, 'tip', 60 * RATE, 0, 5) end
      diary(rat and { '{1} ушёл к следователю и рассказал всё.', '{1} went to the detective and told everything.' } or { '{1} ушёл без прощания.', '{1} left without a word.' }, NM:get(3)[m.n])
    end
  end
  if not jail and heat() >= 55 and rnd(100) <= heat() - 45 then
    S.Law.crime('banditry', t.id, 0, true); heat(-30)
    diary({ 'Облава. Подняли с постели, дали три дня до суда.', 'A raid. You were dragged out of bed and given three days until the trial.' })
  elseif not jail and s.r >= 10 and rnd(18) == 1 then Scene.push('sw2', { k = 10 }) end
  -- the group: a share every week
  if s.rk >= 2 and not jail then take(({ 12, 30, 70 })[s.rk - 1] * RATE, 'biz', s.oc) end
end)

-- ---------------------------------------------------------------- the screens
local function tabs(n, ...)
  local g = { 'g' }
  for i, x in ipairs({ ... }) do g[i + 1] = { x, cb(1, n * 10 + i), tab[n] == i } end
  return g
end
-- a person of the gang or of the pub: a face, the name, a line and a button
local function row(b, m, line, label, k, a)
  local fn = cb(k, a)
  b[#b + 1] = { 'img', 62, function(g, x, y, w)
    S.Face.who(g, x + 4, y + 4, 0.46, { f = m.f, n = m.n, s = m.n + 3, age = 20 + m.s // 2 }); U.bold(x + 64, y + 6, gname(m), 20); U.text(x + 64, y + 34, line, 16)
    U.btn(x + w - 132, y + 9, 132, 44, label, fn)
  end }
end
U.screens.street = function()
  local s, t = st(), Hero.town()
  local k, b = 0, { { 'h', L('Улица', 'The street') }, false,
    { 'bar', L('Имя на улице', 'Street name'), s.r }, { 'bar', L('Внимание полиции', 'Police attention'), heat() },
    { 's', L('Розыск у каждой страны свой, за границей тише.', 'Abroad you are wanted less: every country searches for itself.') },
    tabs(1, L('Дела', 'Jobs'), L('Банда', 'Gang'), L('Районы', 'Districts')) }
  for _, v in pairs(s.tf) do if v >= 100 then k = k + 1 end end
  b[2] = { 's', T(NM:get(16)[k >= 3 and 1 or k > 0 and 2 or s.r >= 50 and 3 or s.r >= 20 and 4 or s.r > 0 and 5 or 6]) .. (s.k > 0 and L(' · на совести ', ' · on your conscience ') .. s.k or '') }
  if S.Towns.gone(t) then b[#b + 1] = { 't', L('В лесу грабить некого. Белки бедны.', 'Nobody to rob in the woods. Squirrels are poor.') }; return b end
  if tab[1] == 1 then
    put(b, 11)
    b[10], b[11] = { 's', S.Law.risk(t) }, { 's', L('Большое дело с бандой', 'A big job with the gang') }
    if s.pk then
      put(b, 5)
      b[#b + 1] = B(L('Передумать', 'Change your mind'), 2)
    else
      for i, x in ipairs(NM:get(4)) do b[#b + 1] = B(T(x[1]) .. L(' · людей ', ' · people ') .. i .. L(' · до ', ' · up to ') .. money(x[2] * 14 // 10 * RATE), 2, i) end
      b[#b + 1] = { 's', L('За убийство сидят до ста дней, а снится оно дольше.', 'Murder costs up to a hundred days, and the dreams last longer.') }
    end
    b[#b + 1] = { 'gap', 6 }
    b[#b + 1] = B(L('Залезть ночью в чужой дом', 'Break into a house at night'), 20, nil, S.span(180))
  elseif tab[1] == 2 then
    for i, m in ipairs(s.g) do row(b, m, L('сила ', 'strength ') .. m.s .. L(' · верность ', ' · loyalty ') .. m.l, L('Выгнать', 'Dismiss'), 9, i) end
    b[#b + 1] = { 's', F(L('Итог недели: {1} после долей', 'A week gives: {1} after shares'), money(s.inc or 0)) }
    if #s.g < 5 then
      local mo, seen = S.year() * 12 + S.month(), 0
      for _, m in ipairs(s.g) do seen = seen | 1 << m.n end
      for i = 1, 3 do
        local n = hash(S.st.seed, t.id * 19 + i, mo) % 10 + 1
        if seen & 1 << n == 0 then
          local m = { n = n, f = n == 4 or n == 6 or n == 9, s = 8 + hash(S.st.seed, t.id + i * 5, mo + 1) % 22, l = 60, c = t.id }
          seen = seen | 1 << n
          row(b, m, L('сила ', 'strength ') .. m.s .. L(' · ждёт в пивной', ' · waits in the pub'), L('Взять · ', 'Take · ') .. money(m.s * 2 * RATE), 8, m)
        end
      end
    end
  else
    local bs, str = boss(t)
    local v = s.tf[t.id] or 0
    b[7] = { 'bar', S.Town.name(t), v }
    b[8] = { 't', v >= 100 and L('Город ваш. Пока вы здесь и люди при деле, никто не спорит.', 'The town is yours. While you are here with your people nobody argues.')
      or F(L('Хозяин улиц: {1}. {2}', 'The street boss: {1}. {2}'), bs, (function()
        -- strength is told in words, never in numbers: who is stronger, and by how much
        local mine = crew() + nerve() // 2 + v // 4
        return mine >= str * 3 // 2 and L('Вы заметно сильнее его.', 'You are clearly stronger.') or mine >= str and L('Силы примерно равны, перевес на вашей стороне.', 'About even, with the edge on your side.')
          or mine * 3 // 2 >= str and L('Он чуть сильнее вас.', 'He is a little stronger than you.') or L('Он намного сильнее: пока не время.', 'He is far stronger: not yet.')
      end)()) }
    if v < 100 then
      put(b, 12)
      b[11] = B(L('Убрать хозяина...', 'Remove the boss...'), 19, 1)
    end
    for id, x in pairs(s.tf) do
      local hold = x >= 100 and L('город ваш', 'the town is yours') or x >= 60 and L('держите крепко', 'a firm hold') or x >= 30 and L('держите половину улиц', 'half the streets') or L('только начало', 'only a foothold')
      b[#b + 1] = { 's', S.Town.name(S.st.towns[id]) .. ': ' .. hold .. L(' · сбор ', ' · income ') .. money(income(id, x)) }
    end
    b[#b + 1] = { 's', L('Три города под вами, и вас назовут королём улиц.', 'Three towns, and they will call you king of the streets.') }
  end
  return b
end
U.screens.under = function()
  local s, t, d = st(), Hero.town(), S.st.day
  local sums, m = S.Story.sums, s.ms
  if m then tab[2] = 2 end   -- a mission waits for the hero's own word
  local b, away, ban = { { 'h', L('Клуб и подполье', 'Club and underworld') }, tabs(2, L('Ставки', 'Betting'), L('Группа', 'Syndicate')) }, S.Towns.gone(t), d < (s.ban or 0)
  if tab[2] == 1 then
    b[3] = { 's', L('Итог последних недель: ', 'Recent weeks: ') .. money(s.nb) .. (ban and L(' · запрет ещё ', ' · ban ') .. s.ban - d .. L(' дн.', ' d') or '') }
    if away then return b end
    if not ban then
      b[4] = { 'g', { sums(L('Ставка $5', 'Bet $5')), cb(10, 5) }, { sums(L('Ставка $20', 'Bet $20')), cb(10, 20) } }
      b[5] = { 's', L('Победа платит 2,4 к одному. Выигрывают реже, чем проигрывают: на долгом счету контора всегда в плюсе.', 'A win pays 2.4 to 1. People win less often than they lose: over time the house always comes out ahead.') }
    end
    b[#b + 1] = B(sums(L('Вечер за кассой конторы · $7, 3 ч, 9 сил', 'Evening at the counter · $7, 3 h, 9 energy')), 11)
    if not ban then b[#b + 1] = B(L('Запретить себе ставки на 28 дней', 'Ban myself from betting for 28 days'), 12) end
  else
    b[3] = { 't', T(NM:get(10)[s.rk + 1]) .. (s.rk > 0 and L(' · поручений выполнено: ', ' · missions done: ') .. s.en or '') }
    if m then
      local r = hash(S.st.seed, m.p, 77)
      local p = { f = r % 3 == 0, n = r // 3 % 12 + 1, s = r // 36 % 16 + 1, age = 30 + r // 576 % 30 }
      b[4] = { 'img', 96, function(g, x, y) S.Face.who(g, x, y, 0.8, p); U.bold(x + 96, y + 30, S.People.name(p), 20) end }
      b[5] = { 't', F(L('Поручение: {1}. Плата {2}. Здесь можно погибнуть самому и попасть под суд.', 'Mission: {1}. Pay {2}. You may die here yourself or end up in court.'), S.People.name(p), money(m.r)) }
      if m.k == 2 then
        b[6] = { 't', L('Это необратимо: человек исчезнет из города навсегда.', 'This cannot be undone: the person is gone for good.') }
        put(b, 14)
      else
        put(b, 13)
      end
    elseif not away then
      local left = 7 - d + (s.lm or -99)
      b[4] = left > 0 and { 's', F(L('Поручений нет, зайти через {1} дн.', 'No missions, come back in {1} d'), left) } or B(L('Взять опасное поручение · 4 ч, 20 сил', 'Take a dangerous mission · 4 h, 20 energy'), 15)
      if s.rk == 0 then
        b[5] = B(L('Вступить в городскую группу', 'Join the city group'), 19, 2)
      else
        local need, orgs, k = ({ 2, 5, 9 })[s.rk], 0, S.W.natOf(t)
        for _, x in ipairs(S.st.towns) do if S.W.natOf(x) == k and not S.Towns.gone(x) and S.Town.pop(x) >= 800 then orgs = orgs + 1 end end
        b[5] = B(L('Просить следующую ступень', 'Ask for the next rank'), 18, nil, nil, not need and L('Выше ступени нет.', 'No higher rank.')
          or s.en < need and F(L('Нужно выполненных поручений: {1}, есть {2}', 'Missions needed: {1}, done {2}'), need, s.en)
          or s.rk == 3 and orgs < 2 and L('В стране одна организация — высший ранг Глава города', 'Single-city org: max rank is City Boss') or nil)
      end
    end
  end
  return b
end
U.dealsMore[#U.dealsMore + 1] = { {'Улица', 'The street'}, 'street' }
U.dealsMore[#U.dealsMore + 1] = { {'Клуб и подполье', 'Club and underworld'}, 'under' }
U.dealsMore[#U.dealsMore + 1] = { {'СРОЧНО: Опасное поручение', 'URGENT: Dangerous mission'}, 'under', function() return S.st.sw and S.st.sw.ms ~= nil end }
