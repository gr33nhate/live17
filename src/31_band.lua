-- 31_band.lua: a musician's life: songs, a group with tempers of its own, concerts played by hand, tours, records and fame
local V = App.V
local fl, min, max, round, clamp = App.math.fl, App.math.min, App.math.max, App.math.round, App.math.clamp
local L, roll = V.L, V.roll
local W, Know, Hero, Scene, Week, Jobs, Transit = V.World, V.Know, V.Hero, V.Scene, V.Week, V.Jobs, V.Transit
local dice = Scene.dice
local function T(v) return L(v[1], v[2]) end
local function now() return V.elapsed or 0 end
local CRAFT = 25

-- m: { n name, f female, i instrument, s skill, h mood, c town }; songs: { t title, k kind, q quality, h heat }
-- pop[town] 0..100, last[town] day of the last concert, gig: the concert being played
local B
local function blank() return { on = false, st = 1, m = {}, songs = {}, recs = {}, pop = {}, last = {}, tie = 20, n = 0, tour = {}, next = 20, reh = -1, best = 0 } end
B = blank()
local M = {}
V.Band = M
function M.get() return B end

local STYLE = {
  { {'Народные песни','Folk songs'}, 0, 2100 }, { {'Вальсы и романсы','Waltzes and romances'}, 0, 1950 }, { {'Духовой оркестр','Brass band'}, 1850, 2100 },
  { {'Джаз','Jazz'}, 1917, 2100 }, { {'Танго','Tango'}, 1905, 2100 }, { {'Рок-н-ролл','Rock and roll'}, 1955, 2100 }, { {'Авторская песня','Songs with a guitar'}, 1955, 2100 }, { {'Электронная музыка','Electronic music'}, 1980, 2100 },
}
local INST = { {'скрипка','violin'}, {'барабаны','drums'}, {'бас','bass'}, {'труба','trumpet'}, {'аккордеон','accordion'}, {'рояль','piano'}, {'голос','voice'} }
local KIND = { {'быстрая','fast'}, {'медленная','slow'}, {'шуточная','funny'} }
local NAMES = { {'Три чемодана','Three Suitcases'}, {'Поздний трамвай','The Late Tram'}, {'Северный ветер','North Wind'}, {'Медный чайник','The Copper Kettle'}, {'Соседи снизу','The Downstairs Neighbours'}, {'Лунные столяры','Moon Carpenters'}, {'Второе дыхание','Second Wind'}, {'Запасной выход','Emergency Exit'}, {'Рыжий кот','The Ginger Cat'}, {'Полный вагон','A Full Carriage'} }
local TA = { {'Последний','The last'}, {'Мокрый','The wet'}, {'Соседский','The neighbour\'s'}, {'Ночной','The night'}, {'Бумажный','The paper'}, {'Старый','The old'}, {'Влюблённый','The loving'}, {'Чужой','Another\'s'}, {'Синий','The blue'}, {'Пьяный','The tipsy'} }
local TB = { {'трамвай','tram'}, {'зонт','umbrella'}, {'перрон','platform'}, {'снег','snow'}, {'почтальон','postman'}, {'вальс','waltz'}, {'маяк','lighthouse'}, {'чемодан','suitcase'}, {'фонарь','lantern'}, {'дождь','rain'}, {'адрес','address'}, {'барабан','drum'} }
local HALL = { -- name, seats, rent, price of a seat in cents, smallest town, popularity wanted
  { {'На улице, у фонтана','In the street, by the fountain'}, 40, 0, 30, 1, 0 },
  { {'Кафе','A café'}, 70, 3, 90, 1, 0 },
  { {'Клуб','A club'}, 220, 18, 75, 2, 18 },
  { {'Театр','The theatre'}, 700, 80, 50, 3, 40 },
  { {'Стадион','The stadium'}, 4000, 350, 25, 3, 70 },
}
M.HALL = HALL

-- 0..100: how much of the whole map knows the group
function M.fame()
  local a, b = 0, 0
  for k, t in ipairs(W.Cities()) do if not t.ghost then a = a + (B.pop[k] or 0) * t.class; b = b + 100 * t.class end end
  return b > 0 and round(a / b * 100) or 0
end
function M.rank(f)
  f = f or M.fame()
  return f >= 60 and L('легенда','a legend') or f >= 35 and L('звёзды','stars') or f >= 15 and L('вас знают в крае','known in the region') or f >= 4 and L('местные любимцы','local favourites') or L('вас пока не знают','nobody knows you yet')
end
local function cap(p, n) return clamp(round(p), 0, n or 100) end
local function addPop(cid, n)
  if not cid or not W.Cities()[cid] then return end
  B.pop[cid] = cap((B.pop[cid] or 0) + n)
  if B.pop[cid] == 0 then B.pop[cid] = nil end
end
M.addPop = addPop
-- Fame walks to the neighbours by itself; a radio mast carries it across the land
local function spread(cid, n)
  local x, y = W.xy(W.cityHex(cid))
  for k, t in ipairs(W.Cities()) do if k ~= cid and not t.ghost then
    local a, b = W.xy(W.cityHex(k))
    local far = (a - x) ^ 2 + (b - y) ^ 2 > (V.year >= 1925 and 144 or 64)
    if not far or V.Great and V.Great.mast() then addPop(k, n * (far and 0.15 or 0.3)) end
  end end
end
local function moods(n) for _, m in ipairs(B.m) do m.h = cap(m.h + n) end end
local function skill() return Hero.craftLevel(V.person, CRAFT) end
local function level() -- 0..10
  local s = skill() * 0.5; local n = 0
  for _, m in ipairs(B.m) do n = n + m.s end
  if #B.m > 0 then s = s + n / #B.m * 0.3 + B.tie * 0.2 else s = s + skill() * 0.15 end
  if V.Goods and V.Goods.has('music') then s = s + 4 end
  return clamp(s / 10, 0, 10)
end
M.level = level
local function hit() local b; for _, s in ipairs(B.songs) do if not b or s.q * 10 + s.h > b.q * 10 + b.h then b = s end end; return b end
M.hit = hit
local function tired(n) local p = V.person; if p.energy < n + 5 then V.err = L('Нет сил. Сначала отдохните.', 'No strength left. Rest first.'); return true end end

function M.start(name, st)
  return App.tx(function()
    B.on = true; B.name = name; B.st = st; B.day = now()
    if skill() < 8 then Hero.gainCraft(V.person, CRAFT, 8) end
    V.log(L('Музыка','Music'), L('Вы вышли на сцену под именем «' .. name .. '».', 'You go on stage as ' .. name .. '.'))
    if V.Past then V.Past.add(L('Первое выступление: «' .. name .. '».', 'On stage for the first time: ' .. name .. '.')) end
    return true
  end)
end
function M.rehearse()
  if B.reh == now() then V.err = L('На сегодня хватит: соседи уже стучат.', 'Enough for today: the neighbours are knocking.'); return false end
  if tired(14) then return false end
  if not Week.spend(120) then return false end
  return App.tx(function()
    local p = V.person
    B.reh = now(); p.energy = p.energy - 14
    Hero.gainCraft(p, CRAFT, skill() < 50 and 2 or 1)
    B.tie = cap(B.tie + 5 + dice(4)); moods(1)
    for _, m in ipairs(B.m) do if dice(3) == 1 then m.s = cap(m.s + 1) end end
    V.err = #B.m == 0 and L('Вы играли два часа. Кошка осталась до конца.', 'You played for two hours. The cat stayed to the end.') or L('Сыгранность ', 'Harmony ') .. B.tie .. '.'
    return true
  end)
end
function M.compose(k)
  if tired(18) then return false end
  if B.wr and now() - B.wr < 6 then V.err = L('Слова не идут. Новая песня придёт через дней: ', 'No words come. A new song in days: ') .. 6 - (now() - B.wr) .. '.'; return false end
  if not Week.spend(180) then return false end
  return App.tx(function()
    local p = V.person
    p.energy = p.energy - 18; B.wr = now()
    local t = T(TA[dice(#TA)]) .. ' ' .. T(TB[dice(#TB)])
    -- strong feelings make strong songs: both grief and joy help, an even mind does not
    local soul = math.abs((p.mood or 60) - 55) / 15 + (p.stress or 0) / 40
    local q = clamp(round(1 + skill() / 16 + (p.stats[4] + p.stats[6]) / 6 + soul + dice(4) - 3), 1, 10)
    if #B.songs >= 8 then local w = 1; for i, s in ipairs(B.songs) do if s.q < B.songs[w].q then w = i end end; table.remove(B.songs, w) end
    B.songs[#B.songs + 1] = { t = t, k = k, q = q, h = 0 }
    Hero.gainCraft(p, CRAFT, 1)
    V.err = '«' .. t .. '»: ' .. (q >= 9 and L('все замолчали, а потом попросили ещё раз.', 'everyone fell silent, then asked to hear it again.') or q >= 6 and L('хорошая песня.', 'a good song.') or q >= 4 and L('петь можно.', 'it can be sung.') or L('её поймёт только мама.', 'only mother will understand it.'))
    V.log(L('Музыка','Music'), L('Новая песня ', 'A new song ') .. '«' .. t .. '».')
    return true
  end)
end
-- Three people who are ready to play, the same all month
function M.people(cid)
  local out, mo = {}, V.year * 12 + V.current()
  for k = 1, 3 do
    local s = cid * 71 + k * 13
    local f = roll(s, mo, 2) == 1
    local n = T((f and { {'Ольга','Olga'}, {'Нина','Nina'}, {'Рита','Rita'}, {'Вера','Vera'} } or { {'Глеб','Gleb'}, {'Антон','Anton'}, {'Марк','Mark'}, {'Борис','Boris'} })[roll(s, mo + 3, 4)]) .. ' ' .. T(({ {'Штраус','Strauss'}, {'Гром','Grom'}, {'Линд','Lind'}, {'Вольт','Volt'}, {'Бах','Bach'}, {'Соколик','Sokolik'} })[roll(s, mo + 4, 6)])
    local have; for _, m in ipairs(B.m) do if m.n == n then have = true end end
    if not have then out[#out + 1] = { n = n, f = f, i = roll(s, mo + 1, #INST), s = 15 + roll(s, mo + 2, 60), h = 70, c = cid } end
  end
  return out
end
function M.hire(m)
  if #B.m >= 4 then V.err = L('Вас уже пятеро. Шестой не влезет на афишу.', 'There are five of you. A sixth will not fit on the poster.'); return false end
  if m.s > 35 + M.fame() and m.s > skill() + 25 then V.err = L('«С вами? Когда-нибудь. Когда о вас услышат».', '"With you? Some day. When people have heard of you."'); return false end
  return App.tx(function() B.m[#B.m + 1] = m; B.tie = max(5, B.tie - 12); V.err = m.n .. L(' теперь с вами.', ' is with you now.'); V.log(L('Музыка','Music'), V.err); return true end)
end
local function leave(k, why) local m = table.remove(B.m, k); B.tie = max(5, B.tie - 10); V.log(L('Музыка','Music'), m.n .. ': ' .. why); return m end
function M.fire(k) return App.tx(function() leave(k, L('расстались.', 'you parted.')); moods(-6); return true end) end

-- ---------------------------------------------------------------- the concert: five numbers, each answered by the hall
local CUE = {
  { {'В проходе уже пляшут. Кто-то снял сапоги.','They are dancing in the aisle. Somebody took off his boots.'}, 1 },
  { {'Топают в такт, люстра считает вместе с ними.','They stamp to the beat and the chandelier counts with them.'}, 1 },
  { {'Пары придвинулись ближе. Старик в третьем ряду снял шляпу.','Couples moved closer. An old man in the third row took off his hat.'}, 2 },
  { {'Зал притих, слышно дождь по крыше.','The hall is quiet, rain can be heard on the roof.'}, 2 },
  { {'Кто-то смотрит на часы. Его сосед смотрит на его часы.','Somebody looks at his watch. His neighbour looks at it too.'}, 3 },
  { {'Публика разглядывает потолок. Потолок правда хороший, но всё же.','The public studies the ceiling. It is a good ceiling, but still.'}, 3 },
  { {'С галёрки кричат: «А где вы так научились?» Смех.','A shout from the gallery: "Where did you learn to play like that?" Laughter.'}, 4 },
  { {'Погас свет. Зал гудит и ждёт, что вы скажете.','The lights went out. The hall hums and waits for a word from you.'}, 4 },
  { {'Требуют ту самую. Название не помнят, но поют.','They want that one song. Nobody recalls its name, but they sing it.'}, 5 },
  { {'Первый ряд пришёл с плакатом. На нём строчка из вашей песни.','The front row brought a banner with a line from your song.'}, 5 },
}
local DO = { {'Быструю, и громче','A fast one, and louder'}, {'Медленную, вполголоса','A slow one, under the breath'}, {'Соло','A solo'}, {'Поговорить с залом','Talk to the hall'}, {'Главную песню','The big song'} }
local GOOD = { {'Пол ходит ходуном. Буфетчица танцует с огнетушителем.','The floor heaves. The barmaid dances with a fire extinguisher.'}, {'На последней ноте никто не хлопает: боятся спугнуть.','Nobody claps at the last note: they fear to scare it off.'}, {'Часы забыты. Потолок тоже.','The watch is forgotten. So is the ceiling.'}, {'Хохот, потом тишина, потом они ваши.','Laughter, then silence, then they are yours.'}, {'Поют все. Вы просто держите микрофон.','Everyone sings. You merely hold on.'} }
local BAD = { {'Быстрая вышла быстрее зала.','The fast one was faster than the hall.'}, {'Медленно. Слишком. Кто-то зевнул в тональности.','Slow. Too slow. Somebody yawned in key.'}, {'Соло понравилось тому, кто его играл.','The solo pleased the one who played it.'}, {'Шутка дошла до пятого ряда и там осталась.','The joke reached the fifth row and stayed there.'}, {'Главную песню истратили не вовремя.','The big song was spent at the wrong time.'} }
function M.halls(cid)
  local t = W.Cities()[cid]; local out = {}
  for k, h in ipairs(HALL) do if t.class >= h[5] then out[#out + 1] = k end end
  return out
end
function M.crowd(cid, k)
  local h, p = HALL[k], B.pop[cid] or 0
  local share = k == 1 and 0.5 or clamp(0.3 + p / 100 * 0.8 - (k - 2) * 0.07, 0.06, 1)
  if B.last[cid] and now() - B.last[cid] < 28 then share = share * 0.45 end
  local t = W.Cities()[cid]
  return max(3, min(h[2], round(h[2] * share), round((t.live or t.pop) * 0.25)))
end
function M.play(k)
  local p, cid = V.person, W.S(V.hero)
  if not cid or W.Cities()[cid].ghost then return false end
  local h = HALL[k]
  if #B.songs < 2 then V.err = L('Нужны хотя бы две свои песни.', 'You need at least two songs of your own.'); return false end
  if B.last[cid] and now() - B.last[cid] < 3 then V.err = L('Афиши ещё не высохли. Дайте городу пару дней или езжайте в другой.', 'The posters are still wet. Give the town a couple of days or go to another.'); return false end
  if (B.pop[cid] or 0) < h[6] then V.err = L('Сюда зовут тех, кого в городе знают: нужно ', 'This hall wants a name people know: you need ') .. h[6] .. L(', у вас ', ', you have ') .. fl(B.pop[cid] or 0) .. '.'; return false end
  if p.cash < h[3] then V.err = L('Аренда стоит ', 'The rent is ') .. V.dollars(h[3]) .. '.'; return false end
  if (V.hour or 8) > 19 then V.err = L('Поздно: публика уже спит.', 'Too late: the public is asleep.'); return false end
  if tired(26) then return false end
  return App.tx(function()
    p.cash = p.cash - h[3]
    local q = {}; for i = 1, 5 do q[i] = dice(#CUE); for j = 1, i - 1 do if q[j] == q[i] then q[i] = q[i] % #CUE + 1 end end end
    B.gig = { c = cid, k = k, i = 1, q = q, p = 0, n = M.crowd(cid, k), hall = 12 + round(level()), air = 70 }
    V.screen = 'gig'; return true
  end)
end
-- what number a would give now: the hall, the strength of the group. A wish of the hall counts in full, anything else for a third
function M.effect(a)
  local g, p = B.gig, V.person
  if not g.hall then g.hall, g.air = clamp(20 + g.p * 5, 5, 70), 60 end -- a concert from an older version
  local want = CUE[g.q[g.i]][2] == a
  local h = ({ 22, 14, 10 + round(level()), 9 + round(p.stats[5] * 0.7), g.hall >= 60 and 34 or 20 })[a]
  local air = ({ -28, 16, -14, 8, -26 })[a]
  if not want then h = round(h / 3) - 2 end
  if a == 1 and g.prev == 2 then h = h + 9 end -- after a quiet song a fast one hits harder
  if a == g.prev then h = round(h / 2) - 2 end
  if g.air + air < 0 then h = -8 end -- out of breath
  return h, air, want
end
function M.number(a)
  local g, p = B.gig, V.person
  if not g or g.done then return end
  App.tx(function()
    if a == 5 then if g.big then V.err = L('Главную песню сегодня уже играли.', 'The big song has been played tonight.'); return false end; g.big = true end
    local h, air, want = M.effect(a)
    if g.air + air < 0 then g.say = L('Сил не хватило: сбились на середине и доиграли стоя.', 'No strength left: you lost it halfway and finished on your feet.')
    elseif want then g.say = T(GOOD[a]) elseif h > 4 then g.say = L('Хлопают вежливо.', 'Polite applause.') else g.say = T(BAD[a]) end
    h = h + dice(5) - 3
    g.hall = clamp(g.hall + h, 0, 100); g.air = clamp(g.air + air, 0, 100); g.prev = a; g.p = g.p + (want and 3 or 0)
    g.i = g.i + 1
    if g.i > 5 then
      local h = HALL[g.k]
      local grade = clamp(g.hall / 100, 0, 1) -- 0..1
      local old = B.last[g.c] and now() - B.last[g.c] < 28
      local got = round(g.n * h[4] / 100 * (g.k == 1 and grade * 1.6 or 0.4 + grade * 0.8)) -- a warm hall buys drinks and comes back: the pay follows the evening
      local mine = round(got / (1 + #B.m * 0.2))
      local up = round(grade * (6 + g.k * 4) * (old and 0.3 or 1) * (1 - (B.pop[g.c] or 0) / 160) - (grade < 0.3 and 4 or 0))
      p.cash = p.cash + mine; p.energy = max(3, p.energy - 26); p.mood = clamp((p.mood or 60) + round(grade * 16 - 4), 0, 100); p.stress = clamp((p.stress or 0) + round(6 - grade * 14), 0, 100)
      addPop(g.c, up); if up > 0 then spread(g.c, up) end
      B.last[g.c] = now(); B.n = B.n + 1; B.best = max(B.best, g.n); moods(grade > 0.5 and 6 or -4)
      Hero.gainCraft(p, CRAFT, 2); for _, s in ipairs(B.songs) do s.h = cap(s.h + round(s.q * grade * h[2] ^ 0.3 / 2)) end
      if V.Politics and up > 2 then V.Politics.addFame(g.c, fl(up / 3)) end
      g.done, g.got, g.up, g.gr = true, mine, up, grade
      B.tour[g.c] = now()
      local n = 0; for c, d in pairs(B.tour) do if now() - d > 70 then B.tour[c] = nil else n = n + 1 end end
      if n >= 5 then
        B.tour = {}; B.tours = (B.tours or 0) + 1
        local prize = 20 + M.fame() * 4; p.cash = p.cash + prize; g.tour = prize
        for c in pairs(B.pop) do addPop(c, 5) end
        if V.Past then V.Past.add(L('Гастроли: пять городов за одну поездку.', 'A tour: five towns in one go.')) end
      end
      V.log(L('Концерт','Concert'), W.title(W.Cities()[g.c]) .. ', ' .. V.lower(T(h[1])) .. L(': публики ', ': public ') .. g.n .. ', +' .. V.dollars(mine) .. '.')
      Week.spend(180)
    end
    return true
  end)
end
function M.record()
  local s, p = hit(), V.person
  if V.year < 1900 then V.err = L('Пластинок ещё не придумали. Зато песни поют на улицах.', 'Records are not invented yet. But songs are sung in the streets.'); return false end
  if #B.songs < 4 then V.err = L('Для пластинки нужны четыре песни.', 'A record needs four songs.'); return false end
  if B.rd and now() - B.rd < 120 then V.err = L('Прошлая пластинка ещё не остыла. Дней до новой: ', 'The last record is still warm. Days to the next: ') .. 120 - (now() - B.rd) .. '.'; return false end
  if p.cash < 60 then V.err = L('Студия стоит $60.', 'The studio costs $60.'); return false end
  if W.city(V.hero).class < 2 then V.err = L('Студии есть только в городах.', 'Only towns have a studio.'); return false end
  return App.tx(function()
    p.cash = p.cash - 60; B.rd = now()
    local q = 0; for _, x in ipairs(B.songs) do q = q + x.q end; q = q / #B.songs * 0.5 + level() * 0.5
    B.recs[#B.recs + 1] = { t = s.t, q = round(q * 10), w = 40 }
    if #B.recs > 4 then table.remove(B.recs, 1) end
    V.err = L('Пластинка «', 'The record ') .. s.t .. L('» вышла. Доход идёт каждую неделю, пока её помнят.', ' is out. It pays every week while people remember it.')
    V.log(L('Музыка','Music'), V.err); return true
  end)
end

-- ---------------------------------------------------------------- what happens to people on the road
local function who() return B.m[1] and B.m[dice(#B.m)] end
Scene.ext.pop = function(_, v) local c = W.S(V.hero); for k in pairs(B.pop) do addPop(k, v) end; if c then addPop(c, v) end; return L('Известность группы ','The group\'s fame ') .. (v > 0 and '+' or '') .. v .. '.' end
Scene.ext.band = function(_, v) moods(v); B.tie = cap(B.tie + fl(v / 2)); return L('Настрой группы ','The group\'s spirits ') .. (v > 0 and '+' or '') .. v .. '.' end
Scene.add({
  bd_fight = { group = true, t = {'Спор о названии','A quarrel about the name'}, x = {'{n} считает, что на афише фамилии надо писать по алфавиту. Фамилия у {g}, разумеется, на нужную букву.','{n} thinks the names on the poster should go by the alphabet. The name of {n}, naturally, starts with the right letter.'}, o = {
    { {'Писать по алфавиту','By the alphabet then'}, { band = 10, mood = -3 }, {'Афиша стала длиннее, а группа дружнее.','The poster got longer and the group got closer.'} },
    { {'Писать только название','Only the group\'s name'}, { band = -8, pop = 2 }, {'Обиделись все поровну. Это тоже единство.','Everyone was equally hurt. That is unity too.'} } } },
  bd_fan = { t = {'Поклонник','An admirer'}, x = {'Он ходит за вами третий город подряд, знает все слова и поправляет, если вы ошибаетесь.','He has followed you through three towns, knows every word and corrects you when you slip.'}, o = {
    { {'Взять носить инструменты','Let him carry the instruments'}, { pop = 3, energy = 8 }, {'Он носит бережно и рассказывает о вас всем вокзалам.','He carries them with care and tells every station about you.'} },
    { {'Подписать карточку','Sign a photograph'}, { pop = 1, mood = 8 }, {'Он попросил написать: «Слова на второй строке верны».','He asked you to write: "The words of line two are correct."'} } } },
  bd_crit = { t = {'Критик','The critic'}, x = {'В газете пишут: «Музыканты смело обошлись без таланта». Подпись неразборчива.','The paper says: "The musicians bravely did without talent." The signature cannot be read.'}, o = {
    { {'Напечатать это на афише','Print it on the poster'}, { pop = 4, mood = 10 }, {'Народ пошёл проверить лично.','People came to check in person.'} },
    { {'Репетировать назло','Rehearse out of spite'}, { energy = -18, stress = 5, muz = 4 }, {'Критик пришёл снова и забыл карандаш.','The critic came again and forgot his pencil.'} } } },
  bd_lost = { t = {'Чемодан без ручки','The lost case'}, x = {'Инструмент уехал в багажном вагоне не туда. В ответ пришла телеграмма: «Играет хорошо, вернём завтра».','An instrument went off in the wrong luggage van. A telegram came: "Plays well, will return tomorrow."'}, o = {
    { {'Играть на чём есть','Play what is at hand'}, { pop = 3, energy = -12 }, {'Кастрюля звучала честно. Просили повторить с кастрюлей.','The saucepan sounded honest. They asked for an encore with the saucepan.'} },
    { {'Взять напрокат · $9','Hire another · $9'}, { cash = -9, stress = -3 }, {'На прокатном кто-то выцарапал: «Не унывай».','Somebody had scratched on it: "Cheer up."'} } } },
  bd_radio = { year = 1924, t = {'Радио зовёт','The radio calls'}, x = {'Дают шесть минут в прямом эфире, между прогнозом погоды и ценами на зерно.','They give you six minutes live, between the weather and the price of grain.'}, o = {
    { {'Сыграть новое','Play something new'}, function(p) local ok = dice(10) <= level() + 2; return Scene.fx(p, ok and { pop = 9, mood = 10 } or { pop = 1, stress = 6 }) .. ' ' .. (ok and L('Вас слышали в каждой кухне.', 'You were heard in every kitchen.') or L('Зерно понравилось больше.', 'The grain was liked better.')) end },
    { {'Сыграть проверенное','Play the sure thing'}, { pop = 5 }, {'Диктор забыл объявить цены и никто не заметил.','The speaker forgot the prices and nobody noticed.'} } } },
  bd_twin = { big = true, t = {'Двойники','The doubles'}, x = {'В соседнем городе выступает группа с вашим названием. Фальшивят, говорят, но с душой.','In the next town a group performs under your name. Out of tune, they say, but with soul.'}, o = {
    { {'Приехать и выйти вместе с ними','Come and join them on stage'}, { pop = 7, energy = -15, mood = 12 }, {'Публика выбирала настоящих и ошиблась. Зато весело.','The public guessed who was real and got it wrong. But it was fun.'} },
    { {'Подать в суд · $20','Go to court · $20'}, { cash = -12, pop = 2 }, {'Судья попросил спеть. Вы выиграли по слуху.','The judge asked for a song. You won by ear.'} } } },
  bd_offer = { group = true, big = true, t = {'Переманивают','Poached'}, x = {'{n} {получил|получила} предложение от знаменитого оркестра: жалованье, фрак и собственный крючок для шляпы.','{n} has an offer from a famous orchestra: a salary, tails and a personal hat peg.'}, o = {
    { {'Доплатить $30 и повесить крючок','Pay $30 and put up a peg'}, { cash = -30, band = 14 }, {'Крючок решил всё.','It was the peg that settled it.'} },
    { {'Отпустить с оркестром','Let the bird fly'}, function(_, a) for k, m in ipairs(B.m) do if m.n == a.n then leave(k, L('ушёл в большой оркестр.', 'left for the big orchestra.')); break end end; return L('На прощание сыграли вдвоём. Потом место у сцены опустело.', 'You played a farewell duet. Then a place on the stage stood empty.') end } } },
  bd_yard = { t = {'Песня во дворе','A song in the yard'}, x = {'Дети поют вашу песню. Слова у них другие, про козу, и надо признать: складнее.','Children are singing your song. Their words are different, about a goat, and it must be said: better.'}, o = {
    { {'Взять куплет про козу','Take the goat verse'}, { pop = 4, mood = 10 }, {'Авторам выдали мороженое. На следующий день их было двадцать.','The authors were paid in ice cream. The next day there were twenty of them.'} },
    { {'Спеть им как надо','Sing it the right way'}, { mood = 6, pop = 1 }, {'Выслушали. «С козой лучше».','They heard you out. "The goat is better."'} } } },
})
Scene.ext.muz = function(p, v) Hero.gainCraft(p, CRAFT, v); return Hero.craftName(CRAFT) .. ' +' .. v .. '.' end

local function week(p)
  if not B.on or not p.alive then return end
  for c, v in pairs(B.pop) do local n = v > 5 and v * 0.985 or v - 0.2; B.pop[c] = n > 0.5 and n or nil end
  local f, sum = M.fame(), 0
  for k = #B.recs, 1, -1 do local r = B.recs[k]; sum = sum + r.q / 100 * (2 + f * 0.9) * r.w / 40; r.w = r.w - 1; if r.w <= 0 then table.remove(B.recs, k) end end
  sum = round(sum); B.roy = sum; if sum > 0 then p.cash = p.cash + sum end
  for _, s in ipairs(B.songs) do s.h = max(0, s.h - 1) end
  if #B.m > 0 and now() - (B.gigDay or 0) > 0 then
    local idle = 999; for _, d in pairs(B.last) do idle = min(idle, now() - d) end
    if idle > 35 then moods(-4) end
    for k = #B.m, 1, -1 do if B.m[k].h <= 10 then local m = leave(k, L('без концертов скучно. Ушёл из группы.', 'bored without concerts, left the group.')); V.err = m.n .. L(' больше не с вами: давно не было концертов.', ' is no longer with you: no concerts for too long.') end end
  end
  if B.n > 0 and now() >= B.next and not V.noEvents and not Scene.q[1] and not (V.jailed and V.jailed()) and W.S(V.hero) then
    local l = {}
    for _, k in ipairs(Scene.names()) do local d = k:sub(1, 3) == 'bd_' and Scene.mark(k); if d and (not d.group or #B.m > 0) and (not d.big or f >= 8) and (not d.year or V.year >= d.year) and k ~= B.sc then l[#l + 1] = k end end
    table.sort(l)
    local k = l[dice(#l)]; local m = who()
    if k and Scene.push(k, Scene.mark(k).group and { n = m.n, f = m.f, c = m.c } or {}) then B.sc = k end
    B.next = now() + 21 + dice(21)
  end
end

-- ---------------------------------------------------------------- the screens
-- the hall seen from the stage: rows of heads, the light and the player
V.Rules.add('gig', {'Концерт','A concert'},
  {'За пять номеров разогреть зал: полоска «Зал» должна подойти к краю.','Warm up the hall in five numbers: the bar "Hall" should come to its end.'},
  {'Зал показывает, чего хочет, и этот номер помечен чёрным квадратом. Угодите, и он теплеет втрое сильнее. Быстрые песни отнимают силы, медленные и разговор возвращают. Быстрая сразу после медленной бьёт сильнее, повтор скучен. Главную песню берегите: когда зал уже за 60, она гремит.','The hall shows what it wants, and that number is marked by a black square. Please it and it warms three times as much. Fast songs take strength, slow ones and talking give it back. A fast one right after a slow one hits harder, a repeat is dull. Save the big song: when the hall is past 60 it thunders.'},
  {'Чем теплее зал в конце, тем больше денег и славы. Кончились силы: номер сорвётся.','The warmer the hall at the end, the more money and fame. Without strength a number falls apart.'})
local function instrument(i) -- held in front of the player
  local Pen = V.Pen
  return function(X, Y, k)
    if i == 1 then Pen.limb(X(4), Y(70), 0.8 * k, X(30), Y(78), 0.8 * k, 1); Pen.ball(X(6), Y(70), 6 * k, 4, 4 * k); Pen.path({ X(0), Y(84), X(28), Y(62) })
    elseif i == 2 then Pen.ball(X(-20), Y(52), 10 * k, 2, 2.5 * k); Pen.ball(X(20), Y(56), 12 * k, 2, 2 * k); Pen.ball(X(0), Y(26), 17 * k, 3); Pen.box(X(-30), Y(52), 20 * k, 22 * k); Pen.path({ X(20), Y(56), X(20), Y(4) })
    elseif i == 3 then Pen.limb(X(14), Y(96), 1.4 * k, X(14), Y(54), 1.6 * k, 1); Pen.shape({ X(4), Y(58), X(24), Y(58), X(22), Y(42), X(30), Y(22), X(22), Y(4), X(6), Y(4), X(-2), Y(22), X(6), Y(42) }, 3, 2)
    elseif i == 4 then Pen.shape({ X(8), Y(84), X(30), Y(84), X(38), Y(90), X(38), Y(76), X(30), Y(81), X(8), Y(81) }, 1); Pen.box(X(14), Y(82), 10 * k, 6 * k)
    elseif i == 5 then for q = -3, 3 do Pen.path({ X(q * 3), Y(72), X(q * 3), Y(50) }) end; Pen.box(X(-12), Y(73), 24 * k, 24 * k); Pen.box(X(-18), Y(75), 6 * k, 28 * k); Pen.box(X(12), Y(75), 6 * k, 28 * k)
    elseif i == 6 then Pen.box(X(-26), Y(44), 52 * k, 5 * k); for q = 0, 8 do Pen.path({ X(-24 + q * 6), Y(44), X(-24 + q * 6), Y(39) }) end; Pen.shape({ X(-28), Y(39), X(28), Y(39), X(28), Y(4), X(-28), Y(4) }, 4)
    elseif i == 7 then Pen.ball(X(12), Y(80), 2.6 * k, 1); Pen.path({ X(12), Y(79), X(12), Y(2) }); Pen.path({ X(13), Y(79), X(13), Y(2) }); Pen.path({ X(4), Y(1), X(20), Y(1) })
    else Pen.limb(X(6), Y(54), 1.2 * k, X(34), Y(72), 1.2 * k, 1); Pen.ball(X(4), Y(53), 4 * k, 1); Pen.ball(X(-3), Y(50), 9 * k, 3); Pen.ball(X(8), Y(56), 7 * k, 3) end
  end
end
-- y is kept for the callers: the picture takes 200 rows below it
local function stage(y, g)
  local Pen = V.Pen
  local n = 1 + #B.m; local mood = g and fl((g.hall or 0) / 25) or 1
  y = y + V.oy
  local crowd = clamp(round((g and g.n or 8) ^ 0.5 * 1.3), 4, 17)
  Pen.show('stage' .. n .. mood .. crowd .. (g and g.i or 0), 8, y, 471, y + 200, function()
    -- the public: backs of heads, arms up when the hall is warm
    for row = 0, 1 do for k = 1, crowd - row do
      local x = 240 + (k - (crowd - row + 1) / 2) * 448 / crowd; local z = y + 186 - row * 13
      if k * 7 % 5 < mood then local e = k % 2 == 0 and 1 or -1; Pen.limb(x + e * 8, z + 12, 3, x + e * 13, z - 17, 2.5, 1); Pen.ball(x + e * 13, z - 20, 3, 2) end
      local hat = (k * 5 + row) % 4
      if hat == 0 then Pen.shape({ x - 14, z - 3, x + 14, z - 3, x + 14, z - 5, x + 8, z - 5, x + 7, z - 12, x - 7, z - 12, x - 8, z - 5, x - 14, z - 5 }, 1) elseif hat == 1 then Pen.ball(x, z - 9, 4, 1) end
      Pen.ball(x, z, 8, hat == 3 and 2 or 1); Pen.shape({ x - 14, z + 26, x - 13, z + 13, x - 5, z + 8, x + 5, z + 8, x + 13, z + 13, x + 14, z + 26 }, row == 0 and 1 or 4)
    end end
    Pen.lines(34, y + 148, 412, 12, 3); Pen.box(34, y + 146, 412, 16); Pen.solid(30, y + 143, 420, 4)
    for k = 0, 8 do local x = 60 + k * 45; Pen.ball(x, y + 141, 6, 2, 4) end
    -- the players
    for k = 1, n do
      local x = 240 + (k - (n + 1) / 2) * min(86, 330 / n); local m = B.m[k - (k > (n + 1) / 2 and 1 or 0)]; local hero = k == fl((n + 1) / 2)
      local t = hero and V.person or m or B.m[1]; if hero then m = nil else m = B.m[k < fl((n + 1) / 2) and k or k - 1] end
      Pen.man(x, y + 141, 92, { coat = hero and 1 or k % 2 == 0 and 3 or 2, legs = 1, fem = hero and V.person.female or m and m.f, hat = hero and 'bowler' or nil, arms = m and m.i == 6 and { 12, 46, -14, 46 } or m and m.i == 4 and { 16, 80, 10, 80 } or { 17, 62, -4, 54 }, hold = instrument(m and m.i or 8), step = k % 2 == 1 })
    end
    -- boards, the painted cloth, a chandelier
    for k = 0, 10 do Pen.path({ 90 + k * 30, y + 122, 46 + k * 39, y + 143 }) end; Pen.path({ 80, y + 122, 400, y + 122 }); Pen.mark({ 80, y + 122, 400, y + 122, 450, y + 143, 30, y + 143 })
    for e = -1, 1 do for q = 0, 1 do Pen.ball(240 + e * 30, y + 32 + q + (e == 0 and 5 or 0), 4, 2, 6) end end
    Pen.shape({ 196, y + 40, 284, y + 40, 264, y + 50, 216, y + 50 }, 3); for k = 0, 6 do Pen.path({ 208 + k * 11, y + 50, 208 + k * 11, y + 56 }) end; Pen.path({ 240, y + 20, 240, y + 40 }); Pen.path({ 200, y + 40, 240, y + 20, 280, y + 40 })
    -- curtains
    for e = -1, 1, 2 do local x = 240 + e * 232
      local p = { x, y + 6, x - e * 96, y + 6, x - e * 88, y + 50, x - e * 62, y + 92, x - e * 34, y + 108, x - e * 52, y + 143, x, y + 143 }
      for k = 1, 8 do Pen.path({ x - e * k * 11, y + 20, x - e * k * 9, y + 56, x - e * k * 4.4, y + 106 }); Pen.path({ x - e * k * 4.4, y + 110, x - e * k * 6, y + 143 }) end
      Pen.shape({ x, y + 103, x - e * 37, y + 104, x - e * 35, y + 111, x, y + 110 }, 1); Pen.shape(p, 2)
    end
    for k = 0, 7 do local x = 8 + k * 58; Pen.shape({ x, y + 5, x + 58, y + 5, x + 50, y + 18, x + 29, y + 25, x + 8, y + 18 }, 3, 1) end
    Pen.solid(8, y, 464, 5)
    Pen.path({ 120, y + 122, 120, y + 90, 170, y + 78, 210, y + 92, 262, y + 72, 310, y + 90, 360, y + 80, 360, y + 122 }) -- hills on the cloth
    Pen.ball(318, y + 66, 12, 4); Pen.box(8, y, 463, 200)
  end)
end
local function drawGig()
  local g = B.gig
  if not g then V.screen = 'band'; return end
  if not g.done and V.Rules.gate('gig') then return end
  if not g.done then M.effect(1) end
  V.header(W.title(W.Cities()[g.c]) .. ', ' .. V.lower(T(HALL[g.k][1])), L('публики ', 'public ') .. g.n .. (g.done and '' or L(' · номер ', ' · number ') .. g.i .. L(' из 5', ' of 5')))
  stage(70, g)
  if V.dry then return end
  if g.done then
    V.bold(16, 290, g.gr > 0.75 and L('Не отпускали час','They would not let you go') or g.gr > 0.5 and L('Хороший вечер','A good night') or g.gr > 0.3 and L('Обошлось','It went off') or L('Провал','A flop'), 448, 28, true)
    local y = V.wrap((g.say or '') .. ' ' .. L('Ваша доля ', 'Your share is ') .. V.dollars(g.got) .. L('. Известность в городе ', '. Fame in town ') .. (g.up >= 0 and '+' or '') .. g.up .. L(', теперь ', ', now ') .. round(B.pop[g.c] or 0) .. '.', 340, 444, 28)
    if g.tour then V.wrap(L('Пять городов за одну поездку: гастроли удались. Премия ', 'Five towns in one go: the tour is a success. A bonus of ') .. V.dollars(g.tour) .. L(', о вас говорят везде.', ', people talk of you everywhere.'), y + 8, 444, 28) end
    V.btn(8, 600, 464, 70, L('За кулисы', 'Backstage'), function() App.tx(function() B.gig = nil end); V.screen = 'band' end)
    return
  end
  V.bar(278, L('Зал','Hall'), g.hall, 100); V.bar(304, L('Силы группы','Strength'), g.air, 100)
  V.Rules.mark('gig', 440, 332)
  V.wrap(g.say or L('Занавес пошёл. Пять номеров, и все ваши.', 'The curtain is up. Five numbers, all yours.'), 332, 414, 20, 2)
  V.wrap(T(CUE[g.q[g.i]][1]), 378, 444, 23, 2)
  local soon = g.i < 5 and CUE[g.q[g.i + 1]][2]
  if soon then V.text(16, 428, L('А потом, похоже, захотят: ', 'After that they seem to want: ') .. V.lower(T(DO[soon])) .. '.', 448, 16) end
  for k, d in ipairs(DO) do
    local lbl = k == 5 and hit() and '«' .. hit().t .. '»' or T(d); local y = 452 + (k - 1) * 46
    local h, air, want = M.effect(k)
    V.card(8, y, 464, 43, function() M.number(k) end)
    if want then V.ink(16, y + 15, 12, 12) end
    V.bold(36, y + 10, lbl, 236, 18)
    V.text(272, y + 11, k == 5 and g.big and L('уже звучала', 'already played') or L('зал ', 'hall ') .. (h >= 0 and '+' or '') .. h .. L(', силы ', ', strength ') .. (air > 0 and '+' or '') .. air, 190, 16)
  end
end

local function startScreen()
  V.header(L('Музыка', 'Music'), L('своё имя на афише', 'your name on the poster'))
  B.pick = B.pick or { n = 1, s = 1 }
  stage(72)
  local y = V.wrap(L('Песни, репетиции, концерты. В одном городе быстро надоедаешь, поэтому музыканты живут в дороге: чем больше городов, тем громче имя. Работу бросать не обязательно.', 'Songs, rehearsals, concerts. One town tires of you soon, so musicians live on the road: more towns, a bigger name. You need not leave your job.'), 278, 444, 24) + 8
  local st = STYLE[B.pick.s]
  V.btn(8, y, 464, 60, L('Название: ', 'Name: ') .. T(NAMES[B.pick.n]) .. ' ›', function() B.pick.n = B.pick.n % #NAMES + 1 end)
  V.btn(8, y + 68, 464, 60, L('Играть: ', 'Play: ') .. V.lower(T(st[1])) .. ' ›', function() repeat B.pick.s = B.pick.s % #STYLE + 1 until V.year >= STYLE[B.pick.s][2] and V.year <= STYLE[B.pick.s][3] end)
  V.btn(8, y + 136, 464, 70, L('Выйти к публике', 'Face the public'), function() M.start(T(NAMES[B.pick.n]), B.pick.s); B.pick = nil end)
  V.bottom(V.back)
end
-- towns one can reach by ticket, with the group
local function routes(cid)
  local l = {}
  for k, t in ipairs(W.Cities()) do if k ~= cid and not t.ghost then
    local b; for _, tk in ipairs(Transit.listTickets(cid, k)) do if tk.seats > 0 and (not b or tk.fare < b.fare) then b = tk end end
    if b then
      local fresh = not B.last[k] or now() - B.last[k] >= 28
      local hk = 1; for _, h in ipairs(M.halls(k)) do if (B.pop[k] or 0) >= HALL[h][6] then hk = h end end
      l[#l + 1] = { c = k, tk = b, cost = round(b.fare * (1 + #B.m * 0.2)), fresh = fresh, gain = round(M.crowd(k, hk) * HALL[hk][4] / 100 / (1 + #B.m * 0.2)) - HALL[hk][3] }
    end
  end end
  table.sort(l, function(a, b) if a.fresh ~= b.fresh then return a.fresh end; local x, y = a.gain - a.cost, b.gain - b.cost; if x ~= y then return x > y end; return a.c < b.c end)
  return l
end
M.routes = routes
function M.go(r)
  local p = V.person
  if p.cash < r.cost then V.err = L('На билеты нужно ', 'The tickets cost ') .. V.dollars(r.cost) .. '.'; return false end
  Jobs.guardLeaveTown(W.cityHex(r.c), function()
    local ok, m = App.tx(function() p.cash = p.cash - (r.cost - r.tk.fare); return true end)
    ok, m = Transit.buyTicket(r.tk)
    if ok then if V.person.alive and W.S(V.hero) == r.c and V.screen == 'place' then V.screen = 'band'; V.filter = 1 end else V.err = m or V.err end
  end)
end

local function draw()
  if not B.on then return startScreen() end
  if B.gig then V.screen = 'gig'; return end
  local cid, p = W.S(V.hero), V.person
  if cid and W.Cities()[cid].ghost then cid = nil end
  V.header('«' .. B.name .. '»', M.rank() .. L(' · концертов ', ' · concerts ') .. B.n)
  V.text(16, 78, T(STYLE[B.st][1]) .. L(' · мастерство ', ' · mastery ') .. skill() .. (#B.m > 0 and L(' · сыгранность ', ' · harmony ') .. B.tie or ''), 448, 18)
  V.bar(106, L('Известность','Fame'), M.fame(), 100)
  V.text(16, 132, (B.roy or 0) > 0 and L('Пластинки приносят ', 'Records bring ') .. V.dollars(B.roy) .. L(' в неделю', ' a week') or L('Гастроли: пять разных городов за 70 дней', 'A tour: five different towns in 70 days'), 448, 17)
  V.tabs({ L('Концерт','Concert'), L('Дорога','The road'), L('Песни','Songs'), L('Группа','Group') })
  if V.filter == 1 then
    if not cid then V.wrap(L('Здесь поют только птицы. Доберитесь до города.', 'Only birds sing here. Get to a town.'), 220, 444, 26)
    else
      local y = V.wrap(L('В этом городе вас знают на ', 'In this town you are known at ') .. round(B.pop[cid] or 0) .. L(' из 100. ', ' of 100. ') .. (B.last[cid] and now() - B.last[cid] < 28 and L('Вы здесь недавно играли: придут немногие.', 'You have just played here: few will come.') or L('Вас здесь давно не слышали.', 'You have not been heard here for a while.')), 214, 444, 24, 3) + 8
      for _, k in ipairs(M.halls(cid)) do local h = HALL[k]
        V.btn(8, y, 464, 62, T(h[1]) .. ((B.pop[cid] or 0) < h[6] and L(' · нужна известность ', ' · fame needed ') .. h[6] or L(' · придут ', ' · public ') .. M.crowd(cid, k) .. (h[3] > 0 and L(' · аренда ', ' · rent ') .. V.dollars(h[3]) or '')), function() M.play(k) end); y = y + 69 end
      V.btn(8, 620, 464, 60, L('Репетиция · 2 ч', 'Rehearsal · 2 h'), M.rehearse)
    end
  elseif V.filter == 2 then
    local l = cid and routes(cid) or {}
    if #l == 0 then V.wrap(L('Отсюда билетов нет. По карте можно дойти пешком или доехать на попутке.', 'No tickets from here. You can walk by the map or catch a lift.'), 220, 444, 26) end
    local a, b = V.pager(618, #l, 5)
    for k = a, b do local r = l[k]; local y = 208 + (k - a) * 80
      V.card(8, y, 464, 74, function() M.go(r) end)
      V.bold(20, y + 11, W.title(W.Cities()[r.c]), 250, 20)
      V.text(20, y + 42, L('знают на ', 'fame ') .. round(B.pop[r.c] or 0) .. (r.fresh and L(' · сбор около ', ' · takings about ') .. V.dollars(max(1, r.gain)) or L(' · недавно играли', ' · played lately')), 300, 17)
      V.bold(330, y + 25, L('Ехать · ', 'Go · ') .. V.dollars(r.cost), 130, 18) end
  elseif V.filter == 3 then
    for k, s in ipairs(B.songs) do local y = 206 + (k - 1) * 37
      V.text(16, y + 6, '«' .. s.t .. '», ' .. T(KIND[s.k]), 290, 18)
      for q = 1, 10 do if q <= s.q then V.ink(316 + q * 14, y + 9, 10, 12) else V.box(316 + q * 14, y + 9, 10, 12) end end end
    if #B.songs == 0 then V.wrap(L('Песен пока нет. Лучше всего пишется в сильной радости и в сильной печали.', 'No songs yet. They come best in great joy and in great sorrow.'), 220, 444, 26) end
    for k = 1, 3 do V.btn(8 + (k - 1) * 157, 512, 150, 60, L('Новая ', 'New ') .. V.lower(T(KIND[k])), function() M.compose(k) end) end
    V.btn(8, 582, 464, 60, L('Записать пластинку · $60', 'Make a record · $60'), M.record)
    V.text(16, 650, L('Песня занимает 3 часа. Больше восьми не держат в голове.', 'A song takes 3 hours. Nobody keeps more than eight in mind.'), 448, 17)
  else
    local y = 206
    for k, m in ipairs(B.m) do
      V.card(8, y, 464, 66); V.Face.who(13, y + 3, 0.54, { name = m.n, cid = m.c or 1, fem = m.f, craftId = CRAFT }, m.h > 70 and 1 or m.h < 30 and 2 or nil)
      V.bold(80, y + 8, m.n, 240, 19); V.text(80, y + 36, T(INST[m.i]) .. ' ' .. m.s .. L(' · настрой ', ' · spirits ') .. m.h, 260, 17)
      V.btn(352, y + 10, 112, 46, L('Проститься', 'Part'), function() V.confirm(L('Расстаться?', 'Part ways?'), m.n .. L(' уйдёт, остальным это не понравится.', ' will leave and the others will not like it.'), function() M.fire(k) end) end)
      y = y + 71
    end
    if cid and #B.m < 4 then
      local l = M.people(cid)
      V.bold(16, y + 2, #l > 0 and L('Готовы играть в этом городе:', 'Ready to play in this town:') or L('Больше музыкантов здесь нет до следующего месяца.', 'No more musicians here until next month.'), 448, 18); y = y + 28
      for _, m in ipairs(l) do if y < 620 then
        V.card(8, y, 464, 60); V.Face.who(13, y + 2, 0.48, { name = m.n, cid = m.c, fem = m.f, craftId = CRAFT })
        V.bold(80, y + 7, m.n, 240, 19); V.text(80, y + 33, T(INST[m.i]) .. L(', играет на ', ', plays at ') .. m.s .. L(' из 100', ' of 100'), 260, 17)
        V.btn(352, y + 8, 112, 44, L('Позвать', 'Invite'), function() M.hire(m) end); y = y + 65 end end
    elseif not cid then V.text(16, y + 8, L('Музыкантов ищут в городах.', 'Musicians are found in towns.'), 448, 18) end
  end
  V.bottom(V.back)
end

App.reg('band', {
  reset = function() B = blank() end, week_end = week,
  extra = function() return B end,
  setExtra = function(x) B = blank(); for k, v in pairs(x) do B[k] = v end end,
  deal_cards = function(cards)
    cards[#cards + 1] = { B.on and '«' .. B.name .. '»: ' .. M.rank() or L('Музыка: собрать группу и ездить с концертами', 'Music: form a group and tour'), function() V.open('band', 1) end }
  end,
  screens = { band = draw, gig = drawGig },
})
