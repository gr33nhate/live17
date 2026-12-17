-- 25_body.lua: diseases, injuries, accidents and old age. Every way to die has a name, a warning and, mostly, a way out
local V = App.V
local fl, min, max, round, clamp = App.math.fl, App.math.min, App.math.max, App.math.round, App.math.clamp
local L = V.L
local W, Hero, Scene, EduLaw = V.World, V.Hero, V.Scene, V.EduLaw
local function T(v) return L(v[1], v[2]) end
local function now() return V.elapsed or 0 end
local dice = Scene.dice
-- Share in percent. The common dice has only a hundred thousand states, too few for rare things
local rng = 12345
local function lot(share) rng = rng % 44488 * 48271 - rng // 44488 * 3399; if rng <= 0 then rng = rng + 2147483647 end; rng = rng - (V.hr or 1) % 100003; if rng <= 0 then rng = rng + 2147483646 end; return rng / 2147483647 * 100 < share end

local B = { next = 40, seen = {}, msg = nil }
V.Body = B
B.lot = lot

function B.die(cause, note)
  local p = V.person
  if not p or not p.alive then return end
  p.alive, p.health, p.deathCause, p.deathNote = false, 0, cause, note
  EduLaw.checkDeathBio()
end

-- ---------------------------------------------------------------- diseases that stay
-- name, what it is like, chance of death a week at the last stage, price, operation, what the treatment is called
local AIL = {
  heart = { {'Больное сердце','A weak heart'}, {'одышка, давит в груди','short breath, a heavy chest'}, 1.2, 25, nil, {'капли и режим','drops and rest'} },
  tb = { {'Туберкулёз','Tuberculosis'}, {'кашель, жар по вечерам','a cough, fever in the evenings'}, 2, 40, nil, {'лечение лёгких','treatment of the lungs'} },
  ulcer = { {'Язва желудка','A stomach ulcer'}, {'боль натощак','pain on an empty stomach'}, 1.6, 45, true, {'операция','an operation'} },
  tumor = { {'Опухоль','A tumour'}, {'худеете без причины','losing weight for no reason'}, 4, 80, true, {'операция','an operation'} },
  sugar = { {'Диабет','Diabetes'}, {'жажда и слабость','thirst and weakness'}, 2.6, 22, nil, {'уколы и диета','injections and a diet'} },
  back = { {'Больная спина','A bad back'}, {'утром не разогнуться','hard to straighten up in the morning'}, 0, 15, nil, {'массаж и грязи','massage and mud baths'} },
}
B.AIL = AIL
local ORDER = { 'heart', 'tb', 'ulcer', 'tumor', 'sugar', 'back' }
local STAGE = { {'начало','early'}, {'средняя','middle'}, {'тяжёлая','severe'} }

-- Chance to get it within a year, percent
function B.yearly(p, k)
  local a, t = Hero.age(p), W.city(V.hero)
  local d = t and t.d or {}
  local st, j = p.stress or 0, V.Jobs and V.Jobs.current
  if k == 'heart' then return (a < 40 and 0.1 or a < 55 and 0.9 or a < 70 and 2.8 or 5) * (1 + st / 60)
  elseif k == 'tb' then return (V.year < 1950 and 1.1 or 0.25) * ((d.clean or 5) <= 4 and 1.6 or 1) * (p.housing == 'none' and 3 or 1) * (Hero.trait(p, 'lungs') and 2 or 1) * ((p.satiety or 60) < 35 and 1.6 or 1)
  elseif k == 'ulcer' then return 0.9 * (st > 50 and 2.5 or 1) * ((p.satiety or 60) < 40 and 2 or 1)
  elseif k == 'tumor' then return (a < 40 and 0.1 or a < 60 and 0.9 or 2.6) * ((d.clean or 5) <= 3 and 1.5 or 1)
  elseif k == 'sugar' then return a < 40 and 0.12 or 1.1
  else return (a >= 50 and 3 or 0.4) + (j and j.load == 3 and 2.5 or 0) end
end
-- What medicine can do in this year: chance to cure, chance to hold it, chance to die on the table
function B.odds(k, s)
  local y = V.year
  if k == 'heart' then return 0, y < 1950 and 65 or y < 1980 and 80 or 93, 0
  elseif k == 'tb' then if y < 1946 then return 34 - s * 6, 45, 0 end; return 96 - s * 4, 4, 0
  elseif k == 'ulcer' then return y < 1945 and 80 or 93, 10, y < 1930 and 6 or y < 1945 and 3 or 1
  elseif k == 'tumor' then return clamp(round(50 + (y - 1930) * 0.5 - s * 14), 8, 85), 12, (y < 1945 and 6 or 2) + s
  elseif k == 'sugar' then return 0, y < 1923 and 35 or 95, 0
  else return 10, 80, 0 end
end
function B.find(p, k) for i, e in ipairs(p.ail or {}) do if e.k == k then return e, i end end end
local function held(e) return (e.h or 0) > now() end
function B.catch(p, k) p.ail = p.ail or {}; if not B.find(p, k) then p.ail[#p.ail + 1] = { k = k, s = 1 }; V.dirty = true end end

function B.treat(k)
  local p, cid = V.person, W.S(V.hero)
  local e, i = B.find(p, k)
  if not e or not cid then return false end
  if held(e) then return false, L('Лечение ещё действует.', 'The treatment still holds.') end
  local st, msg = EduLaw.localClinicState(cid)
  if st ~= 'open' then return false, msg end
  local n = B.price(k, e.s)
  if p.cash < n then return false, L('Нужно ', 'You need ') .. V.dollars(n) .. '.' end
  if not V.Week.spend(240) then return false, V.err end
  return App.tx(function()
    p.cash = p.cash - n
    local cure, hold, die = B.odds(k, e.s)
    local r = dice(100)
    if r <= die then B.die(k, L('Операция шла три часа. Хирург сделал всё, что мог.', 'The operation took three hours. The surgeon did all he could.')); return true end
    if AIL[k][5] then p.energy = max(5, p.energy - 40) end
    local q = dice(100)
    if q <= cure then table.remove(p.ail, i); B.msg = T(AIL[k][1]) .. L(': вылечено.', ': cured.')
    elseif q <= cure + hold then e.h = now() + 182; e.s = max(1, e.s - 1); B.msg = T(AIL[k][1]) .. L(': болезнь притихла. Через полгода лечение надо повторить.', ': it has gone quiet. Repeat the treatment in half a year.')
    else e.f = now(); B.msg = T(AIL[k][1]) .. L(': не помогло. Можно попробовать ещё раз.', ': it did not help. You may try again.') end
    V.log(L('Больница','Hospital'), B.msg)
    return true
  end)
end
function B.price(k, s) return round(AIL[k][4] * (0.7 + s * 0.3)) end
-- The doctor hears what the patient does not yet feel
function B.exam()
  local p, cid = V.person, W.S(V.hero)
  if not cid then return false, L('Врачи есть только в городах.', 'Doctors are found in towns.') end
  local st, msg = EduLaw.localClinicState(cid)
  if st ~= 'open' then return false, msg end
  if p.cash < 8 then return false, L('Осмотр стоит $8.', 'The check-up costs $8.') end
  if not V.Week.spend(120) then return false, V.err end
  return App.tx(function()
    p.cash = p.cash - 8; p.exam = now()
    local n = 0
    for _, e in ipairs(p.ail or {}) do if not e.v then n = n + 1; e.v = 1 end end
    B.msg = n > 0 and L('Врач нахмурился и что-то записал. Нашли болезнь, о которой вы не знали.', 'The doctor frowned and wrote something down. An illness you did not know of was found.') or L('Врач послушал, постучал и сказал: «Годен». Нового не нашли.', 'The doctor listened, tapped and said "Fit". Nothing new was found.')
    return true
  end)
end

-- ---------------------------------------------------------------- injuries
local INJ = {
  leg = { {'Сломанная нога','A broken leg'}, 7, 2 }, arm = { {'Сломанная рука','A broken arm'}, 6, 2 }, head = { {'Сотрясение','Concussion'}, 2, 2 },
  burn = { {'Ожог','A burn'}, 3, 1 }, cut = { {'Глубокая рана','A deep wound'}, 3, 1 }, ribs = { {'Сломанные рёбра','Broken ribs'}, 4, 1 },
}
function B.hurt(p, k, why)
  local d = INJ[k]
  if p.inj and p.inj.w >= d[2] then return end
  p.inj = { k = k, w = d[2] }
  p.health = max(8, p.health - 8 * d[3]); p.energy = max(5, p.energy - 20)
  V.log(L('Травма','Injury'), T(d[1]) .. '. ' .. (why or ''))
  return T(d[1]) .. '. ' .. (why or '')
end
function B.heal()
  local p, cid = V.person, W.S(V.hero)
  local q = p.inj
  if not q or q.c then return false, L('Травму уже лечат.', 'The injury is being treated.') end
  if not cid then return false, L('Врачи есть только в городах.', 'Doctors are found in towns.') end
  local st, msg = EduLaw.localClinicState(cid)
  if st ~= 'open' then return false, msg end
  if p.cash < 12 then return false, L('Нужно $12.', 'You need $12.') end
  if not V.Week.spend(120) then return false, V.err end
  return App.tx(function() p.cash = p.cash - 12; q.c = 1; q.w = max(1, math.ceil(q.w * 0.6)); B.msg = L('Наложили гипс и бинты. Заживёт быстрее и без осложнений.', 'Plaster and bandages. It will heal faster and cleanly.'); return true end)
end

-- Sudden things of one day
local function accident(p, led)
  local stop
  local load = led and led.loadToday
  local tired = (p.energy or 50) < 30 and 1.6 or 1
  local j = V.Jobs and V.Jobs.current
  if load and load >= 2 and j and lot((load == 3 and 0.1 or 0.035) * tired * (V.Week.tempo == 'hard' and 1.4 or 1) * (V.year < 1950 and 1.2 or 0.8)) then
    if dice(100) <= 1 then return B.die('work', L('Станок не остановили вовремя. Смену отпустили домой.', 'The machine was not stopped in time. The shift was sent home.')) end
    stop = B.hurt(p, ({ 'arm', 'cut', 'burn', 'leg', 'ribs' })[dice(5)], L('Случилось на смене. Цех собрал вам ', 'It happened at work. The shop collected ') .. V.dollars(j.weeklyPay) .. '.')
    p.cash = p.cash + j.weeklyPay
    if V.Maim and dice(100) <= (load == 3 and 7 or 4) then stop = V.Maim.give(p, p.inj and p.inj.k == 'burn' and 'eye' or p.inj and p.inj.k == 'leg' and 'leg' or 'arm', L('Станок остановили на секунду позже, чем надо.', 'The machine was stopped a second too late.')) or stop end
  end
  local m, t = V.current(), W.city(V.hero)
  if (m == 12 or m <= 2) and V.heat(V.hero) <= 2 and lot(0.03 * tired * (Hero.age(p) > 60 and 2.5 or 1)) then
    stop = B.hurt(p, dice(2) == 1 and 'leg' or 'arm', L('Гололёд, крыльцо, три ступеньки.', 'Ice, a porch, three steps.'))
  end
  if not V.Street and t and not t.ghost and t.d and t.d.safe <= 4 and lot(0.02 * (5 - t.d.safe) * (V.Goods and V.Goods.has('safe') and 0.5 or 1)) then
    if dice(100) <= 3 then return B.die('crime', L('Тёмный переулок, двое неизвестных. Свидетели ничего не видели.', 'A dark lane, two strangers. The witnesses saw nothing.')) end
    local n = min(p.cash, 10 + fl(p.cash * 0.15)); if n > 120 then n = 120 end
    p.cash = p.cash - n
    stop = B.hurt(p, dice(2) == 1 and 'ribs' or 'head', L('Вас избили и забрали ', 'You were beaten and robbed of ') .. V.dollars(n) .. '.')
  end
  if lot(0.0006) then
    local s = ({ {'Молния ударила в дерево. Под деревом были вы.', 'Lightning struck a tree. You were under it.'}, {'С крыши упал сосулькой кусок льда. Март.', 'A piece of ice fell off a roof. March.'}, {'Утюг, халат, провод. Соседи потом проверили свои.', 'An iron, a gown, a wire. The neighbours checked theirs afterwards.'}, {'Печь закрыли слишком рано, угар пришёл во сне.', 'The stove was shut too early, the fumes came in your sleep.'} })[dice(4)]
    return B.die('luck', T(s))
  end
  return stop
end
-- Called for every journey: hours on the road
function B.road(hours)
  local p = V.person
  if not p or not p.alive or V.noEvents then return end
  if lot(hours * 0.012 * (V.year < 1960 and 1.3 or 1)) then
    if dice(100) <= 14 then B.die('crash', L('Мокрая дорога, встречный грузовик. Часы остановились в 16:40.', 'A wet road, a lorry coming the other way. The watch stopped at 16:40.')); return end
    V.err = B.hurt(p, ({ 'ribs', 'head', 'leg', 'arm' })[dice(4)], L('Авария по дороге.', 'An accident on the way.'))
    if V.Maim and dice(100) <= 7 then V.err = V.Maim.give(p, ({ 'leg', 'lame', 'eye', 'arm' })[dice(4)], L('Авария по дороге.', 'An accident on the way.')) or V.err end
  end
end

-- ---------------------------------------------------------------- old age and the honest figure
function B.ageRisk(p) -- percent a year
  local a = Hero.age(p)
  return a < 50 and 0 or min(60, 1.5 * 1.1 ^ (a - 55) * (1.7 - (p.health or 80) / 130))
end
function B.risk(p)
  local why, s = {}, 0
  local function w(n, ru, en) if n >= 0.1 then s = s + n; why[#why + 1] = { n, L(ru, en) } end end
  w(B.ageRisk(p), 'возраст', 'age')
  for _, e in ipairs(p.ail or {}) do
    if e.v or e.s >= 2 then local d = AIL[e.k]; if d[3] > 0 and not held(e) then w(e.s == 3 and min(90, d[3] * 40) or e.s == 2 and d[3] * 9 or d[3] * 2.5, V.lower(T(d[1])), V.lower(T(d[1]))) end end
  end
  local j, t = V.Jobs and V.Jobs.current, W.city(V.hero)
  if j and (j.load or 1) >= 2 then w((j.load == 3 and 1 or 0.35) * (V.Week.tempo == 'hard' and 1.4 or 1), 'опасная работа', 'dangerous work') end
  if (p.health or 80) < 40 then w((40 - p.health) * 0.8, 'слабое здоровье', 'poor health') end
  if (p.illness or 0) >= 2 then w(p.illness * 12, 'тяжёлая болезнь', 'a serious illness') end
  if (p.satiety or 60) < 20 then w(15, 'голод', 'hunger') end
  if p.housing == 'none' and not p.tent then w(4, 'ночёвки на улице', 'nights in the open') end
  if t and t.d and t.d.safe and t.d.safe <= 4 then w((5 - t.d.safe) * 0.22, 'опасный город', 'a dangerous town') end
  w(0.6, 'случай', 'chance')
  table.sort(why, function(x, y) return x[1] > y[1] end)
  return min(99, s), why
end

local function day(p, led)
  if not p.alive then return end
  if p.inj then p.energy = max(0, p.energy - 5 * INJ[p.inj.k][3]) end
  for _, e in ipairs(p.ail or {}) do if e.s >= 2 and not held(e) then p.energy = max(0, p.energy - (e.s == 3 and 10 or 4)) end end
  if V.noEvents then return end
  local s = accident(p, led)
  if s and led and not led.stopReason then led.stopReason = s end
end

local ACUTE = { 'b_side', 'b_heart', 'b_gas', 'b_river', 'b_mush', 'b_dog', 'b_roof', 'b_bone' }
local function week(p, led)
  if not p.alive then return end
  local function stop(s) V.log(L('Здоровье','Health'), s); if led and not led.stopReason then led.stopReason = s end end
  local q = p.inj
  if q then
    if not q.c and (q.k == 'cut' or q.k == 'burn') and lot(V.year < 1943 and 14 or 6) and (p.illness or 0) < 2 then p.illness = 2; stop(L('Рана воспалилась. Нужен врач.', 'The wound is infected. You need a doctor.'))
    elseif V.Maim and not q.c and q.k == 'cut' and (p.illness or 0) >= 2 and lot(V.year < 1943 and 16 or 5) then stop(V.Maim.give(p, dice(2) == 1 and 'arm' or 'leg', L('Рану запустили. Хирург выбрал жизнь.', 'The wound was neglected. The surgeon chose life.')) or '') end
    q.w = q.w - 1
    if q.w <= 0 then
      p.inj = nil
      if not q.c and (q.k == 'leg' or q.k == 'arm') and dice(100) <= 30 then
        local n = q.k == 'leg' and 2 or 3; p.stats[n] = max(1, p.stats[n] - 1)
        stop(T(INJ[q.k][1]) .. L(': срослось криво. ', ': it healed badly. ') .. Hero.statNames()[n] .. ' -1.')
      else stop(T(INJ[q.k][1]) .. L(': зажило.', ': healed.')) end
    end
  end
  -- old age comes to everybody, whatever is switched off in the settings
  if lot(B.ageRisk(p) / 52) then
    return B.die(Hero.age(p) >= 65 and 'age' or 'heart', Hero.age(p) >= 65 and L('Во сне, в своей постели. На столе остался недопитый чай.', 'In your sleep, in your own bed. A cup of tea was left unfinished.') or L('Сердце остановилось на ходу, посреди обычного дня.', 'The heart stopped in the middle of an ordinary day.'))
  end
  if V.noEvents then return end
  for _, k in ipairs(ORDER) do if not B.find(p, k) and lot(B.yearly(p, k) / 52) then B.catch(p, k) end end
  for _, e in ipairs(p.ail or {}) do
    local d = AIL[e.k]
    if held(e) then -- quiet for half a year
    elseif e.s == 3 then
      p.health = max(5, p.health - 1)
      if d[3] > 0 and lot(d[3]) then return B.die(e.k, L('Болезнь была дольше вас, но ненамного.', 'The illness outlived you, but not by much.')) end
    elseif lot(e.k == 'tumor' and 4 or 1.3) then
      e.s = e.s + 1; e.v = 1
      stop(T(d[1]) .. ': ' .. T(d[2]) .. '. ' .. (e.s == 3 and L('Это уже опасно для жизни.', 'This is now dangerous.') or L('Стоит показаться врачу.', 'You should see a doctor.')))
    end
  end
  if now() >= B.next and W.S(V.hero) then
    local h = B.find(p, 'heart')
    local fresh = {}
    for _, k in ipairs(ACUTE) do if k == 'b_side' and not B.seen[k] and dice(4) == 1 or k ~= 'b_side' and (not B.seen[k] or now() - B.seen[k] > 3650) then fresh[#fresh + 1] = k end end
    local k = h and h.s >= 2 and not held(h) and dice(3) == 1 and 'b_heart' or fresh[1] and fresh[dice(#fresh)]
    if k == 'b_heart' and not h and (Hero.age(p) < 48 or dice(3) > 1) then k = nil end
    if not k then B.next = now() + 60 elseif Scene.push(k, { c = W.S(V.hero) }) then B.seen[k] = now(); B.next = now() + 80 + dice(110) end
  end
end

-- ---------------------------------------------------------------- moments when everything is decided in a minute
local function clinic(a) local st = a.c and EduLaw.localClinicState(a.c); return st == 'open' end
local function fate(pct, cause, note, fx, text)
  return function(p, a)
    local n = type(pct) == 'function' and pct(p, a) or pct
    if dice(100) <= n then B.die(cause, T(note)); return T(note) end
    return Scene.fx(p, type(fx) == 'function' and fx(p, a) or fx, a) .. (text and ' ' .. T(text) or '')
  end
end
local function get(k) return function(p) return B.hurt(p, k) or '' end end
Scene.ext.hurt = function(p, v) return B.hurt(p, v) end
Scene.add({
  b_side = { t = {'Колет справа', 'A stitch in the side'}, x = {'Ночью проснулись: справа внизу живота будто гвоздь. К утру гвоздь стал больше.', 'You woke at night: low on the right it feels like a nail. By morning the nail is bigger.'},
    o = { { {'В больницу, сейчас же · $30', 'To hospital at once · $30'}, function(p, a)
        if p.cash < 30 and clinic(a) then p.cash = 0 elseif p.cash >= 30 then p.cash = p.cash - 30 end
        local n = clinic(a) and (V.year < 1945 and 3 or 1) or 12
        if dice(100) <= n then B.die('side', L('До операции не хватило часа.', 'The operation was an hour too late.')); return '' end
        p.energy = 20; return Scene.fx(p, { health = -6, stress = 6 }, a) .. (clinic(a) and L(' Аппендицит. Хирург показал его в банке и предложил забрать.', ' Appendicitis. The surgeon showed it in a jar and offered it to you.') or L(' Больницы рядом нет, резал фельдшер на кухонном столе. Повезло.', ' With no hospital near, a medic cut on a kitchen table. You were lucky.')) end },
      { {'Грелка и терпение', 'A hot-water bottle and patience'}, fate(30, 'side', {'Грелку на аппендицит не кладут. Это знают все, кто пробовал, кроме тех, кто пробовал.', 'A hot-water bottle is no cure for appendicitis. Everybody who tried it knows, except those who tried.'}, { health = -20, stress = 8 }, {'Отпустило. Врачи потом назвали это чудом и попросили больше так не делать.', 'It let go. Doctors later called it a miracle and asked you not to repeat it.'}) } } },
  b_heart = { t = {'Тяжесть в груди', 'A weight on the chest'}, x = {'На лестнице вдруг стало нечем дышать. Левая рука чужая, перила уходят вниз.', 'On the stairs there is suddenly no air. Your left arm is not yours, the rail is sinking.'},
    o = { { {'Сесть и звать на помощь · $20', 'Sit down and call for help · $20'}, function(p, a) p.cash = max(0, p.cash - 20); if dice(100) <= (clinic(a) and (V.year < 1960 and 8 or 4) or 18) then B.die('heart', L('Помощь бежала по лестнице. Не добежала один этаж.', 'Help was running up the stairs. One floor short.')); return '' end; B.catch(p, 'heart'); local e = B.find(p, 'heart'); e.v = 1; return Scene.fx(p, { health = -18, stress = 5 }, a) .. L(' Откачали. Сердце теперь надо беречь и лечить.', ' They brought you round. The heart now needs care and treatment.') end },
      { {'Дойти до квартиры', 'Walk on to your room'}, fate(28, 'heart', {'Ключ нашли в замке, уже повёрнутый.', 'They found the key in the lock, already turned.'}, function(p) B.catch(p, 'heart'); B.find(p, 'heart').v = 1; return { health = -25 } end, {'Дошли и легли. Утром всё было серым, но было.', 'You got there and lay down. In the morning everything was grey, but it was there.'}) } } },
  b_gas = { t = {'Странный запах', 'A strange smell'}, x = {'В кухне пахнет то ли газом, то ли соседским супом. Темно, под рукой спички.', 'The kitchen smells of gas, or of the neighbour\'s soup. It is dark, the matches are at hand.'},
    o = { { {'Посветить спичкой', 'Strike a match'}, fate(14, 'fire', {'Это был не суп.', 'It was not the soup.'}, { hurt = 'burn', stress = 8 }, {'Это был не совсем суп. Бровей пока нет.', 'It was not quite soup. No eyebrows for now.'}) },
      { {'Открыть окно и выйти', 'Open the window and leave'}, { stress = 3, fame = 2 }, {'Оказалось, суп. Сосед обиделся, но лучше так.', 'It was soup. The neighbour took offence, but better so.'} } } },
  b_river = { t = {'Крик с реки', 'A cry from the river'}, x = {'Мальчишка провалился под лодочный мостик. Народ стоит и советует. Вода холодная.', 'A boy has fallen through the jetty. People stand about and advise. The water is cold.'},
    o = { { {'Прыгнуть', 'Jump in'}, fate(function(p) return max(2, 12 - p.stats[2] - fl(p.energy / 20)) end, 'river', {'Мальчишку вы вытолкнули на мостки. Сами не выбрались. Его назовут потом вашим именем, вернее, его сына.', 'You pushed the boy onto the jetty but did not get out. Later his son was given your name.'}, { fame = 15, mood = 14, energy = -25, health = -5 }, {'Мать мальчишки неделю носила вам пироги.', 'For a week the boy\'s mother brought you pies.'}) },
      { {'Кинуть верёвку', 'Throw a rope'}, { fame = 5, mood = 5, energy = -8 }, {'Верёвка долетела с третьего раза. Хватило.', 'The rope reached him at the third throw. It was enough.'} },
      { {'Позвать взрослых', 'Call for grown-ups'}, { fame = -3, mood = -8 }, {'Вы и есть взрослый. Вытащил рыбак.', 'You are the grown-up. A fisherman pulled him out.'} } } },
  b_mush = { t = {'Белый, крепкий', 'White and firm'}, x = {'Сосед принёс корзину грибов. Один подозрительно красивый. «Я такие всю жизнь ем», сказал сосед, которому двадцать.', 'A neighbour brought a basket of mushrooms. One is suspiciously pretty. "I have eaten these all my life," says the neighbour, aged twenty.'},
    o = { { {'Пожарить всё', 'Fry them all'}, fate(7, 'food', {'Соседа откачали: ему красивый гриб не достался.', 'The neighbour was saved: the pretty one was not his.'}, function(p) if dice(3) == 1 then p.illness = max(p.illness or 0, 2); return { satiety = -20 } end; return { satiety = 30, mood = 8 } end, {'С картошкой вышло замечательно. Почти со всей.', 'With potatoes it was splendid. Nearly all of it.'}) },
      { {'Красивый выбросить', 'Throw the pretty one away'}, { satiety = 22, mood = 5 }, {'Сосед уважительно покрутил пальцем у виска.', 'The neighbour respectfully tapped his temple.'} } } },
  b_dog = { t = {'Чужая собака', 'A strange dog'}, x = {'Собака с пеной на морде укусила вас за ногу и ушла по делам. Рана маленькая.', 'A dog with foam on its muzzle bit your leg and went about its business. The wound is small.'},
    o = { { {'Уколы в живот · $15', 'The injections · $15'}, function(p, a) if p.cash < 15 then V.err = L('Нужно $15. Можно хотя бы промыть.', 'You need $15.'); return false end; return Scene.fx(p, { cash = -15, energy = -10, stress = 5 }, a) end, {'Сорок уколов. Собаку вы теперь узнаёте издалека и первым переходите улицу.', 'Forty injections. Now you spot that dog from afar and cross the road first.'} },
      { {'Промыть и забыть', 'Wash it and forget'}, fate(9, 'rabies', {'Через месяц вы испугались стакана воды. Было поздно.', 'A month later a glass of water frightened you. It was too late.'}, { hurt = 'cut' }, {'Собака просто ела мыло. Бывает.', 'The dog had simply been eating soap. It happens.'}) } } },
  b_roof = { t = {'Крыша течёт', 'The roof leaks'}, x = {'Капает ровно на подушку. Лестница есть, дождь ещё идёт, мастер придёт в четверг.', 'It drips right on the pillow. There is a ladder, the rain goes on, the roofer comes on Thursday.'},
    o = { { {'Залезть самому', 'Climb up yourself'}, fate(function(p) return max(1, 5 - fl(p.stats[3] / 2)) end, 'fall', {'Крышу вы починили. Спуск вышел короче подъёма.', 'You fixed the roof. The way down was shorter than the way up.'}, function(p) return dice(12) > p.stats[3] + 3 and { hurt = 'leg' } or { mood = 10, energy = -15 } end) },
      { {'Подставить таз', 'Put a basin under it'}, { mood = -3 }, {'К утру таз сыграл две симфонии.', 'By morning the basin had played two symphonies.'} } } },
  b_bone = { t = {'Рыбная кость', 'A fish bone'}, x = {'Обед, щука, и вдруг ни вдохнуть, ни сказать. Соседи по столу продолжают спорить о погоде.', 'Lunch, pike, and suddenly no breath and no words. The others go on arguing about the weather.'},
    o = { { {'Стучать по столу', 'Bang on the table'}, fate(0, 'bone', {'О погоде спорили ещё минуту. Потом заметили.', 'They argued about the weather for another minute. Then they noticed.'}, { health = -5, stress = 6 }, {'Повар обнял вас сзади так, что кость улетела в графин.', 'The cook hugged you from behind so hard that the bone flew into the jug.'}) },
      { {'Заесть хлебом', 'Swallow some bread'}, fate(5, 'bone', {'Хлеб кости не помог, вам тоже.', 'The bread helped neither the bone nor you.'}, { health = -9, satiety = 5 }, {'Прошло. Щуку вы с тех пор не уважаете.', 'It went down. You have had no respect for pike since.'}) } } },
})

-- ---------------------------------------------------------------- the screen
local function draw()
  local p = V.person
  local r, why = B.risk(p)
  V.header(L('Здоровье', 'Health'), V.years(Hero.age(p)) .. L(' · предел здоровья ', ' · the most health ') .. Hero.healthCap(p))
  V.bar(76, L('Здоровье','Health'), p.health, 100)
  V.bold(16, 108, L('Риск умереть за год: ', 'Risk to die within a year: ') .. (r < 1 and '<1' or tostring(round(r))) .. '%', 448, 22)
  local s = ''
  for k = 1, min(4, #why) do s = s .. (k > 1 and ', ' or '') .. why[k][2] .. ' ' .. (why[k][1] < 1 and '<1' or tostring(round(why[k][1]))) end
  local y = V.wrap(L('Из чего складывается: ', 'It is made of: ') .. s .. '.', 138, 444, 22, 2) + 6
  V.line(14, y, 466, y); y = y + 8
  local function try(fn) return function() local ok, m = fn(); if not ok then V.err = m or L('Сейчас нельзя.', 'Not now.') else V.err = B.msg end; B.msg = nil end end
  if (p.illness or 0) > 0 then
    V.card(8, y, 464, 58, V.go('clinic')); V.bold(18, y + 6, Hero.illName(p.illness), 420, 19); V.text(18, y + 32, L('простуда или жар: врач или лекарство','a chill or fever: a doctor or medicine'), 420, 16); V.bold(446, y + 12, '›', 22, 26); y = y + 64
  end
  if p.inj then
    V.card(8, y, 464, 58); V.bold(18, y + 6, T(INJ[p.inj.k][1]), 300, 19); V.text(18, y + 32, L('заживёт через недель: ','heals in weeks: ') .. p.inj.w .. (p.inj.c and L(' · лечат',' · treated') or ''), 310, 16)
    if not p.inj.c then V.btn(344, y + 6, 122, 46, L('Гипс · $12','Treat · $12'), try(B.heal)) end
    y = y + 64
  end
  if V.Maim and W.S(V.hero) then local y1 = V.Maim.rows(p, y); if B.msg then V.err = B.msg; B.msg = nil end; y = y1 end
  local shown = 0
  for _, e in ipairs(p.ail or {}) do
    if (e.v or e.s >= 2) and y < 540 then
      shown = shown + 1
      V.card(8, y, 464, 58); V.bold(18, y + 6, T(AIL[e.k][1]) .. ' · ' .. T(STAGE[e.s]), 320, 18)
      V.text(18, y + 32, held(e) and L('притихла, ещё дней: ','quiet, days left: ') .. e.h - now() or T(AIL[e.k][2]), 320, 16)
      if not held(e) then
        V.btn(344, y + 6, 122, 46, L('Лечить','Treat'), function()
          local c, h, d = B.odds(e.k, e.s)
          V.confirm(T(AIL[e.k][1]), V.upper(T(AIL[e.k][6])) .. ', ' .. V.dollars(B.price(e.k, e.s)) .. L('. Вылечит совсем: ', '. Cures it: ') .. c .. L('%, утихнет на полгода: ', '%, quiet for half a year: ') .. min(100 - c, h) .. '%' .. (d > 0 and L('. Риск умереть на столе: ', '. Risk to die on the table: ') .. d .. '%' or '') .. '.', try(function() return B.treat(e.k) end), L('Лечиться','Treat it'))
        end)
      end
      y = y + 64
    end
  end
  if shown == 0 and not p.inj and (p.illness or 0) == 0 then y = V.wrap(L('Вы ничего не чувствуете. Это хорошо, но некоторые болезни сначала молчат: раз в год стоит пройти осмотр.', 'You feel nothing. Good, but some illnesses are silent at first: have a check-up once a year.'), y + 6, 444, 24) + 8 end
  V.btn(8, 610, 228, 62, L('Осмотр · 2 ч, $8','Check-up · 2 h, $8'), try(B.exam))
  V.btn(244, 610, 228, 62, L('Больницы','Hospitals'), V.go('clinic'))
  if p.exam then V.text(16, 582, L('Последний осмотр дней назад: ','Last check-up, days ago: ') .. now() - p.exam, 448, 17) end
  V.bottom(function() V.open('hero', 1) end)
end

App.reg('body', {
  reset = function() B.next, B.seen, B.msg = 40, {}, nil end, day_step = day, week_end = week,
  extra = function() return { n = B.next, l = B.seen, r = rng } end,
  setExtra = function(x) B.next, B.seen, B.msg = x.n or now() + 20, type(x.l) == 'table' and x.l or {}, nil; rng = x.r or rng end,
  screens = { body = draw },
})
