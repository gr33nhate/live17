-- 54_code.lua: the criminal code. Every country has its own: how stern it is, whether it keeps the gallows, how long "long" is.
-- The sentence grows with what was done and how much was taken; a day in court, an appeal, a petition and an amnesty can change it
local V = App.V
local fl, min, max, round, clamp = App.math.fl, App.math.min, App.math.max, App.math.round, App.math.clamp
local L = V.L
local W, Law, Pr, Scene, O, Pol = V.World, V.EduLaw, V.Prison, V.Scene, V.Odds, V.Politics
local dice = Scene.dice
local function T(v) return L(v[1], v[2]) end
local function now() return V.elapsed or 0 end
local C = {}; V.Code = C
local YEAR, EVER = 365, 99999 -- EVER stands for a sentence without an end
C.YEAR, C.EVER = YEAR, EVER

-- ---------------------------------------------------------------- the code of a country
function C.law(co)
  co = co or 1
  local function r(q, n) return V.roll(co * 131 + 17, 870 + q, n) end
  local s = r(1, 10)
  local harsh = s <= 3 and 1 or s <= 7 and 2 or 3
  -- some gave the gallows up early, most in the second half of the century, a few never
  local e = r(2, 10)
  local gone = e <= 2 and 1868 + r(3, 50) or e <= 8 and 1920 + r(3, 75) or 9999
  if harsh == 3 then gone = gone + 25 elseif harsh == 1 then gone = gone - 15 end
  local life = not (harsh == 1 and V.year >= 1975)
  return { harsh = harsh, death = V.year < gone, gone = gone, life = life, top = harsh == 1 and 21 or harsh == 2 and 25 or 30,
    k = harsh == 1 and 0.7 or harsh == 2 and 1 or 1.4, board = harsh == 1 and 12 or harsh == 2 and 18 or 25 }
end
-- "6 years 3 months", "40 days", "for life"
local function word(n, a, b, c) local m, k = n % 10, n % 100; return n .. ' ' .. (m == 1 and k ~= 11 and a or m >= 2 and m <= 4 and (k < 12 or k > 14) and b or c) end
function C.span(d)
  if d >= 90000 then return L('пожизненно', 'for life') end
  if d < 60 then return d .. L(' дн.', ' days') end
  local y = fl(d / YEAR); local m = fl((d - y * YEAR) / 30.5)
  local s = y > 0 and (V.ru and word(y, 'год', 'года', 'лет') or y .. (y == 1 and ' year' or ' years')) or ''
  if m > 0 and y < 10 then s = s .. (s ~= '' and ' ' or '') .. (V.ru and m .. ' мес.' or m .. (m == 1 and ' month' or ' months')) end
  return s
end

-- what a crime costs: days, and 1 = a life was taken, 2 = the state will not forgive it in war
local KIND = {
  { {'Убийство','Murder'}, 15 * YEAR, 1 }, { {'Тяжкое преступление','Violent felony'}, 15 * YEAR, 1 },
  { {'Вооружённый налёт','Armed raid'}, 6 * YEAR }, { {'Налёт','Assault & raid'}, 2 * YEAR }, { {'Попытка налёта','An attempted raid'}, 300 },
  { {'Грабёж','Robbery'}, 500 }, { {'Попытка грабежа','Attempted robbery'}, 120 }, { {'Разбой и вымогательство','Robbery and extortion'}, 4 * YEAR },
  { {'Вымогательство','Extortion'}, 300 }, { {'Угрозы и вымогательство','Threats and extortion'}, 240 }, { {'Кража со взломом','Burglary'}, 270 },
  { {'Нелегальный промысел','Illegal enterprise'}, 300 }, { {'Подкуп','Attempted bribery'}, 60 }, { {'Дача взятки','Bribery'}, 150 }, { {'Взятки','Corruption'}, 2 * YEAR },
  { {'Дезертирство','Desertion'}, 2 * YEAR, 2 }, { {'Провоз краденого','Carrying stolen goods'}, 60 }, { {'Хранение краденого','Keeping stolen goods'}, 90 },
  { {'Явка с повинной','Confession'}, 200 }, { {'Донос бывшего подельника','A tip from a former partner'}, YEAR },
}
local function kind(s) for _, k in ipairs(KIND) do if T(k[1]) == s then return k end end end

-- stealing is measured in years of an ordinary person's pay: a year of it costs a year and a bit, a hundred years cost twelve
function C.theft(cid, n)
  local t = W.Cities()[cid]
  local pay = max(500, (V.Civic.meanWeeklyWage(t) or 40) * 52)
  return round(1.2 * YEAR * (max(0, n) / pay) ^ 0.5)
end
function C.term(cid, n) return clamp(C.theft(cid, n), 45, 30 * YEAR) end
-- the whole treasury, or close to it: in a stern country that is treason
function C.grand(cid, n) return n >= Pol.base(cid) * 2 end

function C.threat(cid, n)
  local law = C.law(W.Cities()[cid].country)
  if C.grand(cid, n) and law.harsh == 3 and law.death then return L('смертной казни', 'the death penalty') end
  local d = C.term(cid, n) * law.k * 1.25
  if law.life and d > law.top * YEAR then return L('пожизненного срока', 'prison for life') end
  d = min(round(d), law.top * YEAR)
  if not V.ru then return C.span(d) end
  local y = fl(d / YEAR + 0.5)
  return y >= 1 and y .. (y % 10 == 1 and y % 100 ~= 11 and ' года тюрьмы' or ' лет тюрьмы') or fl(d / 30) .. ' мес. тюрьмы'
end

-- one court hears everything together: the gravest term and half of the rest
function Law.openCase(cid, charge, fine, days, due)
  local k = kind(charge)
  if k then days = max(days, k[2]) end
  local p = V.person
  days = round(days * (1 + 0.25 * min(4, Pr.terms)))
  if p and (p.probation or 0) > now() then days = days + max(10, fl(days / 4)); p.probation = nil end -- the suspended sentence is added
  if V.Mayor then V.Mayor.onCase(charge, days) end
  local t = W.Cities()[cid]
  local co = t and t.country or 1
  local lc = Law.legalCase
  if lc and lc.country == co then
    if not lc.charge:find(charge, 1, true) then lc.charge = lc.charge .. ', ' .. V.lower(charge) end
    lc.fine = lc.fine + fine
    lc.prisonDays = max(lc.prisonDays, days) + fl(min(lc.prisonDays, days) / 2)
  else
    lc = { country = co, cid = cid, charge = charge, dueDay = now() + (due or 3), fine = fine, prisonDays = days, hasLawyer = false }
    Law.legalCase = lc
  end
  if k and k[3] == 1 then lc.kills = (lc.kills or 0) + 1 end
  if k and k[3] == 2 and V.Army and V.Army.war() then lc.war = 1 end
  return lc
end
-- may this end on the gallows here?
function C.capital(lc, law)
  law = law or C.law(lc.country)
  return law.death and ((lc.kills or 0) >= 2 or law.harsh >= 2 and (lc.kills or 0) >= 1 or lc.war == 1 and law.harsh >= 2 or law.harsh == 3 and lc.grand == 1) or false
end
-- what may be given: from, to and the highest measure (nil, 'life' or 'death')
function C.range(lc)
  local law = C.law(lc.country)
  local d = lc.prisonDays * law.k * C.soft(lc)
  local a, b = round(d * 0.75), round(d * 1.25)
  local over = b > law.top * YEAR or (lc.kills or 0) >= 1
  return min(a, law.top * YEAR), min(b, law.top * YEAR), C.capital(lc, law) and 'death' or over and law.life and (b > law.top * YEAR or (lc.kills or 0) >= 2 or law.harsh >= 2) and 'life' or nil
end
-- everything that makes a judge kinder
function C.soft(lc)
  local k = 1
  if lc.hasLawyer then k = k * (lc.star and 0.6 or 0.78) end
  if lc.speech then k = k * (lc.speech >= 26 and 0.6 or lc.speech >= 16 and 0.75 or lc.speech > 0 and 0.88 or 1.1) end
  if lc.plea == 'guilty' then k = k * 0.7 elseif lc.plea == 'back' then k = k * 0.55 end
  return k
end
function C.fee(lc, star) return round((35 + min(lc.prisonDays, 25 * YEAR) * 0.25) / 5) * 5 * (star and 4 or 1) end
local mercy = Law.mercy
function Law.mercy(lc)
  local n, why = mercy(lc)
  -- the graver the crime, the better they have looked
  local g = lc.prisonDays > 10 * YEAR and 0.45 or lc.prisonDays > 2 * YEAR and 0.65 or lc.prisonDays > 200 and 0.85 or 1
  if lc.plea then g = 0 end
  return round((n + (lc.star and 10 or 0)) * g), why
end

-- ---------------------------------------------------------------- the day of the hearing
local function say(led, s) V.log(L('Суд','Court'), s); if led then led.stopReason = s end; V.err = s end
local function jail(p, days, kind, lc)
  Law.prisonDays = days; Law.servedDays = 0
  p.traits = p.traits or {}; p.traits.record = true
  Law.legalCase = nil
  if V.Jobs and V.Jobs.current then V.Jobs.quit() end
  Pr.enter(days)
  Pr.kind, Pr.kills, Pr.crime, Pr.co, Pr.day = kind, lc.kills, lc.charge, lc.country, now()
  Pr.kill = kind == 'death' and now() + 90 + dice(60) or nil
  Pr.app, Pr.beg = nil, nil
  Scene.push('law_said', { m = lc.charge, s = kind or C.span(days), d = days })
  if #Scene.q > 1 then table.insert(Scene.q, 1, table.remove(Scene.q)) end
end
C.jail = jail
-- how many murderers of a hundred never come out
local function lifers(lc, law) local n = lc.kills or 0; return n >= 2 and 50 or n == 1 and (law.harsh == 3 and 35 or law.harsh == 2 and 14) or 0 end
function C.verdict(p, led)
  local lc = Law.legalCase
  local law = C.law(lc.country)
  if O.hit((Law.mercy(lc))) then
    Law.legalCase = nil; O.xp(6)
    if V.Purse then V.Purse.clear() end
    return say(led, L('Суд вас оправдал: ', 'The court acquitted you: ') .. lc.charge .. L('. Судья попросил больше не попадаться ему на глаза.', '. The judge asked you to keep out of his sight.'))
  end
  local d = round(lc.prisonDays * law.k * C.soft(lc) * (0.75 + dice(50) / 100))
  local cap = C.capital(lc, law)
  local first = not p.probation and Pr.terms == 0 and not (p.traits and p.traits.record)
  if cap and dice(100) <= (law.harsh == 3 and 60 or 35) * C.soft(lc) + ((lc.kills or 0) >= 2 and 20 or 0) then jail(p, EVER, 'death', lc); return say(led, L('Суд приговорил вас к смертной казни. Есть время на жалобу и прошение.', 'The court sentenced you to death. There is time for an appeal and a petition.')) end
  if law.life and (d > law.top * YEAR or dice(100) <= lifers(lc, law) * C.soft(lc)) then jail(p, EVER, 'life', lc); return say(led, L('Приговор: пожизненное заключение.', 'The sentence: prison for life.')) end
  d = min(d, law.top * YEAR)
  if first and d <= 90 and p.cash < lc.fine then
    Law.legalCase = nil; p.probation = now() + 180
    return say(led, L('Первый раз: срок условный. Полгода лучше не попадаться, иначе добавят.', 'First offence: a suspended sentence. Keep clean for half a year or it will be added.'))
  elseif p.cash >= lc.fine and d <= 21 or lc.hasLawyer and d <= 120 and V.roll(lc.cid, now(), 10) <= Law.countryLaw(lc.country).courtIndep then
    local n = min(p.cash, d <= 21 and lc.fine or lc.fine + d * 4)
    p.cash = p.cash - n; Law.legalCase = nil
    return say(led, L('Суд ограничился штрафом: ', 'The court was content with a fine: ') .. V.dollars(n) .. '.')
  end
  jail(p, max(1, d), nil, lc)
  say(led, L('Приговор: ', 'The sentence: ') .. C.span(d) .. L(' тюрьмы.', ' in prison.'))
end
function Law.hearing(p, led)
  local lc = Law.legalCase
  if not lc or Law.prisonDays > 0 then return end
  if W.C(V.hero) ~= lc.country then
    if not lc.absent and now() >= lc.dueDay + 30 then
      -- hiding abroad: convicted in absence, the sentence waits at the border
      lc.absent = now(); lc.prisonDays = round(lc.prisonDays * 1.15) + 7; lc.fine = fl(lc.fine * 1.5)
      if led then led.stopReason = L('Суд прошёл без вас: вернётесь, и приговор исполнят строже.', 'Tried in absence: a harsher sentence waits if you return.') end
    elseif lc.absent and not lc.kills and now() > (tonumber(lc.absent) or lc.dueDay) + C.limit(lc) then
      Law.legalCase = nil
      say(led, L('Срок давности истёк: дома вас больше не ищут. Следователь даже прислал открытку.', 'The case is too old now: nobody at home is looking for you. The detective even sent a postcard.'))
    end
    return
  end
  if now() < lc.dueDay then return end
  if lc.prisonDays > 60 and not lc.asked and not V.noEvents then
    lc.asked = 1
    if Scene.push('law_day', { c = lc.cid, m = lc.charge }) then return end
  end
  C.verdict(p, led)
end
function C.limit(lc) return clamp(lc.prisonDays, 3 * YEAR, 15 * YEAR) end

Scene.add({
  law_day = { must = true, t = {'День суда', 'The day of the trial'}, x = {'Зал полон, кто-то принёс бутерброды. Секретарь читает: {m}. Судья поднимает глаза: «Подсудим{ый|ая}, что скажете?» До утра суд решит.', 'The room is full and somebody brought sandwiches. The clerk reads: {m}. The judge looks up: "What does the accused say?" By morning the court will decide.'},
    o = function(p)
      local lc = Law.legalCase or { prisonDays = 1, cid = 1, country = 1 }
      local o = { { {'Вину не признаю. Слово защите', 'Not guilty. Let the defence speak'}, function()
        if lc.speech or lc.hasLawyer then return L('Говорили долго. Один присяжный плакал, другой считал мух.', 'They spoke for a long time. One juror wept, another counted flies.') end
        lc.speech = O.hit((O.calc(25, { { k = 5, w = 5 }, { k = 4, w = 3 } }))) and 8 or -6
        return lc.speech > 0 and L('Адвоката нет, говорили сами. Вышло коротко и по-человечески.', 'With no lawyer you spoke yourself. It came out short and human.') or L('Адвоката нет, говорили сами. Судья дважды посмотрел на часы.', 'With no lawyer you spoke yourself. The judge looked at the clock twice.') end },
        { {'Признаю вину и раскаиваюсь', 'I am guilty and I am sorry'}, function() lc.plea = 'guilty'; return L('В зале стало тихо. Оправдания не будет, но срок станет короче.', 'The room went quiet. There will be no acquittal, but the term will be shorter.') end } }
      local owe = V.Purse and V.Purse.owed() or 0
      if owe > 0 and p.cash >= owe * 0.5 then o[3] = { { 'Вернуть деньги: ' .. V.dollars(min(p.cash, owe)), 'Give the money back: ' .. V.dollars(min(p.cash, owe)) }, function() V.Purse.seize(); lc.plea = 'back'; lc.grand = nil; return L('Чемодан вернулся в казну. Судья впервые за день улыбнулся.', 'The suitcase went back to the treasury. The judge smiled for the first time that day.') end } end
      return o
    end },
  law_said = { must = true, jail = true, quiet = true, t = {'Приговор', 'The sentence'}, x = {'{m}. Все встали, даже те, кто спал. Судья читал ровно, без запятых.', '{m}. All rose, even those asleep. The judge read evenly, without commas.'},
    o = function(_, a)
      local s = a.s == 'death' and L('Смертная казнь. Через три-четыре месяца приговор исполнят. До этого можно обжаловать его и просить о помиловании. Или уйти раньше.', 'Death. In three or four months it will be carried out. Before that you may appeal and ask for a pardon. Or leave earlier.')
        or a.s == 'life' and L('Пожизненное заключение. Комиссия впервые выслушает вас через много лет. Приговор можно обжаловать.', 'Prison for life. The board will hear you for the first time in many years. You may appeal.')
        or L('Срок: ', 'The term: ') .. tostring(a.s) .. L('. Обжаловать можно в течение месяца.', '. You may appeal within a month.')
      return { { {'Выслушать стоя', 'Hear it standing'}, function() return s end }, { {'Попросить повторить', 'Ask to hear it again'}, function() return s .. L(' Повторили. Не изменилось.', ' They repeated it. It was the same.') end } }
    end },
  law_eve = { must = true, jail = true, quiet = true, t = {'Последний вечер', 'The last evening'}, x = {'Охранник принёс чай в стакане, а не в кружке, и долго не уходил. Завтра утром. За окном кто-то учится играть на гармони.', 'The guard brought tea in a glass instead of a mug and stayed a while. Tomorrow morning. Outside somebody is learning the accordion.'},
    o = { { {'Написать домой', 'Write home'}, { stress = -20, mood = 10 }, {'Письмо вышло длинным. Про завтра там ни слова.', 'The letter came out long. There is not a word in it about tomorrow.'} }, { {'Слушать гармонь', 'Listen to the accordion'}, { stress = -15 }, {'К ночи мелодия получилась.', 'By night the tune came right.'} } } },
})

-- ---------------------------------------------------------------- appeal, pardon, amnesty
local function cut(n, s) -- a new term instead of the old one
  Pr.kind, Pr.kill = nil, nil
  Pr.total = Pr.served + n; Law.prisonDays = max(1, n)
  V.log(L('Суд','Court'), s); V.err = s
end
function C.appeal(star)
  local p = V.person
  if Pr.app then return false, L('Жалобу уже рассмотрели.', 'The appeal has been heard.') end
  if not Pr.kind and now() - (Pr.day or -99) > 31 then return false, L('Месяц на жалобу прошёл.', 'The month for an appeal has passed.') end
  local cost = C.appealFee(star)
  if p.cash < cost then return false, L('Нужно ', 'You need ') .. V.dollars(cost) .. '.' end
  return App.tx(function()
    p.cash = p.cash - cost; Pr.app = 1
    local n = C.appealOdds(star)
    if not O.hit(n) then V.err = L('Жалобу отклонили. Бумага красивая, с гербом.', 'The appeal was rejected. A handsome paper, with a crest.'); V.log(L('Суд','Court'), V.err); return true end
    local law = C.law(Pr.co)
    if Pr.kind == 'death' and law.life then Pr.kind, Pr.kill = 'life', nil; V.err = L('Казнь заменили пожизненным заключением.', 'Death was replaced by prison for life.'); V.log(L('Суд','Court'), V.err)
    elseif Pr.kind then cut(round(law.top * YEAR * 0.8), L('Высший суд назначил другой срок: ', 'The higher court set another term: ') .. C.span(round(law.top * YEAR * 0.8)) .. '.')
    else local d = max(1, round(Law.prisonDays * (0.45 + dice(30) / 100))); cut(d, L('Высший суд сократил срок. Осталось: ', 'The higher court cut the term. Left: ') .. C.span(d) .. '.') end
    return true
  end)
end
function C.appealFee(star) return round((60 + min(Pr.total, 25 * YEAR) * 0.15) / 5) * 5 * (star and 4 or 1) end
function C.appealOdds(star) return clamp(14 + Law.countryLaw(Pr.co).courtIndep * 3 + (star and 22 or 0) + O.s(4) * 2, 5, 80) end
-- the head of the country reads petitions twice a year
function C.begOdds()
  local p, y = V.person, Pr.served / YEAR
  return clamp(round(6 + y * 3 + O.fame(W.S(V.hero)) / 8 + (Pr.guard - 50) / 5 + (p.vet and 8 or 0) - (Pr.kills or 0) * 8 + ((p.mood or 50) > 60 and 2 or 0)), 2, 70)
end
function C.beg()
  if Pr.beg and now() - Pr.beg < 180 then return false, L('Прошения читают раз в полгода. Дней до следующего: ', 'Petitions are read twice a year. Days until the next: ') .. 180 - (now() - Pr.beg) .. '.' end
  return App.tx(function()
    Pr.beg = now()
    if not O.hit(C.begOdds()) then V.err = L('Ответ: «Рассмотрено». Больше в письме ничего нет.', 'The answer: "Considered." There is nothing else in the letter.'); return true end
    if Pr.kind == 'death' then Pr.kind, Pr.kill = 'life', nil; V.err = L('Помилование: вместо казни пожизненное заключение.', 'A pardon: prison for life instead of death.'); V.log(L('Суд','Court'), V.err)
    elseif Pr.kind == 'life' then cut(15 * YEAR, L('Помилование: вместо пожизненного осталось 15 лет.', 'A pardon: fifteen years left instead of life.'))
    else cut(max(1, fl(Law.prisonDays / 2)), L('Помилование: остаток срока сокращён вдвое.', 'A pardon: what was left is cut by half.')) end
    return true
  end)
end
-- when the board first hears a prisoner: half of a short term, two thirds of a long one, many years of a life sentence
function C.board()
  if Pr.kind == 'death' then return EVER end
  if Pr.kind == 'life' then return C.law(Pr.co).board * YEAR end
  return round(Pr.total * (Pr.total > 8 * YEAR and 0.66 or 0.5))
end
-- every prison day, called before anything else of the day
function C.day(p, led)
  if Pr.kind then Law.prisonDays = EVER end
  if Pr.kill then
    if now() >= Pr.kill - 1 and not Pr.eve and not V.noEvents then Pr.eve = 1; Scene.push('law_eve', {}) end
    if now() >= Pr.kill and not (Scene.q[1] and Scene.q[1].k == 'law_eve') then
      Pr.kill = nil
      if dice(100) <= 8 then Pr.kind = 'life'; say(led, L('На рассвете пришёл курьер, запыхавшийся и без шапки: казнь отменена. Теперь это пожизненное.', 'At dawn a courier came, out of breath and without a hat: the execution is off. Now it is for life.')); return end
      p.alive = false; p.health = 0; p.deathCause = 'verdict'; Law.prisonDays = 0
      Law.checkDeathBio()
      return
    end
  end
  -- an amnesty for a new ruler, a victory or a wedding in the palace: about once in seven years
  if Pr.served % 90 == 0 and Pr.served > 0 and dice(28) == 1 and Pr.kind ~= 'death' then
    if Pr.kind == 'life' then cut(20 * YEAR, L('Амнистия: пожизненное заменили двадцатью годами.', 'An amnesty: life was replaced by twenty years.'))
    elseif (Pr.kills or 0) > 0 then cut(max(1, round(Law.prisonDays * 0.8)), L('Амнистия: срок стал на пятую часть короче.', 'An amnesty: the term is a fifth shorter.'))
    else cut(Law.prisonDays < YEAR and 1 or round(Law.prisonDays * 0.6), L('Амнистия: в стране праздник, сроки сокращают.', 'An amnesty: the country is celebrating and terms are cut.')) end
    if led then led.stopReason = V.err end
  end
end
function C.left()
  if Pr.kill then return L('казнь через дней: ', 'execution in days: ') .. max(0, Pr.kill - now()) end
  if Pr.kind == 'life' then return L('пожизненно · отсижено ', 'for life · served ') .. C.span(Pr.served) end
  return L('осталось ', 'left ') .. C.span(Law.prisonDays) .. L(' из ', ' of ') .. C.span(max(Pr.total, Law.prisonDays + Pr.served))
end

-- ---------------------------------------------------------------- screens
local function back() V.screen = V.jailed() and 'prison' or 'law' end
local function plea()
  if not V.jailed() then back(); return end
  V.header(L('Жалобы и прошения', 'Appeals and petitions'), C.left())
  local y = V.wrap(L('Приговор: ', 'Sentence: ') .. (Pr.crime or L('долг', 'a debt')) .. '. ' .. (Pr.kind == 'death' and L('Смертная казнь.', 'Death.') or Pr.kind == 'life' and L('Пожизненное заключение.', 'Prison for life.') or C.span(Pr.total) .. '.'), 76, 444, 25, 3) + 10
  local function try(fn) return function() local ok, m = fn(); if not ok then V.err = m end end end
  V.bold(16, y, L('Обжаловать приговор', 'Appeal'), 448, 20)
  local late = not Pr.kind and now() - (Pr.day or -99) > 31
  y = V.wrap(Pr.app and L('Жалобу уже рассмотрели, второй раз не берут.', 'It has been heard; they do not take a second one.') or late and L('Жалобу берут в первый месяц. Он прошёл.', 'An appeal is taken in the first month. It has passed.')
    or L('Одна попытка. Успех: срок короче вдвое, казнь меняют на пожизненное, пожизненное на срок.', 'One try. If it works: the term is halved, death becomes life, life becomes a term.'), y + 28, 444, 23) + 6
  if not Pr.app and not late then
    V.btn(8, y, 464, 56, L('Обычный адвокат · ', 'An ordinary lawyer · ') .. V.dollars(C.appealFee()) .. ' · ' .. C.appealOdds() .. '%', try(function() return C.appeal() end))
    V.btn(8, y + 62, 464, 56, L('Знаменитый · ', 'A famous one · ') .. V.dollars(C.appealFee(true)) .. ' · ' .. C.appealOdds(true) .. '%', try(function() return C.appeal(true) end)); y = y + 128
  end
  V.bold(16, y, L('Просить о помиловании', 'Ask for a pardon'), 448, 20)
  y = V.wrap(L('Бесплатно, раз в полгода. Помогают отсиженные годы, известность, военные заслуги и добрые отношения с охраной.', 'Free, twice a year. Years served, fame, war service and good terms with the guards help.'), y + 28, 444, 23) + 6
  V.btn(8, y, 464, 56, L('Написать прошение · ', 'Write a petition · ') .. C.begOdds() .. '%', try(C.beg)); y = y + 70
  V.bold(16, y, L('Досрочное освобождение', 'Parole'), 448, 20)
  local b = C.board() - Pr.served
  y = V.wrap(Pr.kind == 'death' and L('Приговорённых к казни комиссия не слушает.', 'The board does not hear those sentenced to death.') or b > 0 and L('Комиссия выслушает вас через: ', 'The board will hear you in: ') .. C.span(b) .. '.' or L('Комиссия готова вас выслушать.', 'The board is ready to hear you.'), y + 28, 444, 23) + 6
  if b <= 0 then V.btn(8, y, 464, 56, L('Просить досрочно', 'Ask for parole'), try(Pr.parole)) end
  V.bottom(back)
end

-- the code as it hangs on the wall of the court
local function code()
  local co = W.C(V.hero)
  local law = C.law(co)
  V.header(L('Уголовный кодекс', 'The criminal code'), W.title(W.Countries()[co] or {}) or '')
  local y = V.wrap((law.harsh == 1 and L('Законы мягкие. ', 'The laws are mild. ') or law.harsh == 2 and L('Законы обычные. ', 'The laws are ordinary. ') or L('Законы суровые. ', 'The laws are stern. '))
    .. (law.death and L('Смертная казнь есть: за убийство', 'There is a death penalty: for murder') .. (law.harsh == 1 and L(' нескольких человек', ' of several people') or '') .. L(', дезертирство в войну', ', desertion in war') .. (law.harsh == 3 and L(' и кражу всей казны. ', ' and stealing a whole treasury. ') or '. ') or L('Смертной казни нет. ', 'There is no death penalty. '))
    .. (law.life and L('Есть пожизненное. ', 'There is prison for life. ') or L('Пожизненного нет. ', 'There is no prison for life. ')) .. L('Самый долгий срок: ', 'The longest term: ') .. C.span(law.top * YEAR) .. '.', 74, 444, 24) + 10
  local cid = W.S(V.hero) or 1
  local wk = (V.Civic.meanWeeklyWage(W.Cities()[cid]) or 40)
  local rows = {
    { {'Мелкая кража','Petty theft'}, 12 }, { {'Кража со взломом','Burglary'}, 270 }, { {'Грабёж','Robbery'}, 500 }, { {'Вооружённый налёт','Armed raid'}, 6 * YEAR },
    { {'Убийство','Murder'}, 15 * YEAR }, { {'Взятки на посту','Bribes in office'}, 2 * YEAR }, { {'Подпольное дело','Illegal business'}, 300 }, { {'Дезертирство','Desertion'}, 2 * YEAR },
    { { 'Казна: взять ' .. V.money(wk * 52), 'Treasury: taking ' .. V.money(wk * 52) }, C.theft(cid, wk * 52) }, { { 'Казна: взять ' .. V.money(wk * 5200), 'Treasury: taking ' .. V.money(wk * 5200) }, C.theft(cid, wk * 5200) },
  }
  for _, r in ipairs(rows) do
    V.text(16, y, T(r[1]), 270, 18); V.bold(290, y, '~ ' .. C.span(min(law.top * YEAR, max(1, round(r[2] * law.k)))), 182, 18); V.line(14, y + 25, 466, y + 25); y = y + 30
  end
  V.wrap(L('Второй срок длиннее на четверть. Несколько дел складывают. Признание, адвокат, речь и возврат денег сокращают. За границей дело стареет: через несколько лет его закроют, если никто не погиб.', 'A second term is a quarter longer. Several cases add up. A confession, a lawyer, a speech and giving the money back shorten it. Abroad a case grows old: in some years it is closed if nobody died.'), y + 6, 444, 22)
  V.bottom(back)
end

-- what threatens in the open case, for the law screen. Returns the new y
function C.card(lc, y)
  local p = V.person
  local a, b, top = C.range(lc)
  V.card(8, y, 464, 118)
  V.bold(16, y + 8, L('Дело: ','Case: ') .. lc.charge, 444, 19)
  V.text(16, y + 36, L('Срок: ','Term: ') .. (a >= b and C.span(b) or C.span(a) .. ' – ' .. C.span(b)) .. (b <= 30 and L(' или штраф ',' or a fine of ') .. V.dollars(lc.fine) or ''), 444, 17)
  V.text(16, y + 60, top == 'death' and L('Возможна смертная казнь', 'The death penalty is possible') or top == 'life' and L('Возможно пожизненное', 'Prison for life is possible') or L('Высшая мера не грозит', 'No highest measure here'), 444, 17)
  local d = lc.dueDay - now()
  V.text(16, y + 86, lc.absent and L('осуждены заочно, домой нельзя', 'convicted in absence, do not go home') or d > 0 and L('суд через ','hearing in ') .. d .. L(' дн.',' d') or L('суд вас ждёт','the court is waiting'), 444, 17)
  y = y + 126
  if not lc.hasLawyer then
    local function hire(star) return function()
      local n = C.fee(lc, star)
      if p.cash < n then V.err = L('Нужно ', 'You need ') .. V.dollars(n) .. '.'; return end
      App.tx(function() p.cash = p.cash - n; lc.hasLawyer = true; lc.star = star and 1 or nil end)
    end end
    V.btn(8, y, 228, 58, L('Адвокат · ','Lawyer · ') .. V.money(C.fee(lc)), hire()); V.btn(244, y, 228, 58, L('Известный · ','Famous · ') .. V.money(C.fee(lc, true)), hire(true))
    local k = V.Kin and V.Kin.lawyer()
    if k then y = y + 64; V.btn(8, y, 464, 58, (k.f and L('Защитит дочь, ', 'Your daughter defends you, ') or L('Защитит сын, ', 'Your son defends you, ')) .. k.n .. L(' · даром', ' · free'), function() V.Kin.defend(lc, k) end) end
  elseif lc.kin then V.text(16, y + 16, lc.kin .. L(' читает дело по ночам и не берёт денег.', ' reads the case at night and takes no money.'), 448, 18)
  else V.text(16, y + 16, lc.star and L('Знаменитый адвокат точит перо.', 'The famous lawyer is sharpening a pen.') or L('Адвокат готовится к заседанию.', 'Your lawyer is preparing.'), 448, 18) end
  y = y + 64
  if Law.defend and not lc.speech then V.btn(8, y, 464, 58, L('Подготовить речь самому · 2 ч', 'Prepare your own speech · 2 h'), Law.defend); y = y + 66 end
  local mc, mw = Law.mercy(lc); V.text(16, y, L('Оправдают: ', 'Acquittal: ') .. mc .. L(' из 100 · ', ' of 100 · ') .. O.why(mw, 2), 448, 15)
  return y + 24
end

App.reg('code', {
  extra = function() return { k = Pr.kind, n = Pr.kills, c = Pr.crime, o = Pr.co, d = Pr.day, x = Pr.kill, a = Pr.app, b = Pr.beg, e = Pr.eve } end,
  setExtra = function(x) Pr.kind, Pr.kills, Pr.crime, Pr.co, Pr.day, Pr.kill, Pr.app, Pr.beg, Pr.eve = x.k, x.n, x.c, x.o, x.d, x.x, x.a, x.b, x.e end,
  reset = function() Pr.kind, Pr.kills, Pr.crime, Pr.co, Pr.day, Pr.kill, Pr.app, Pr.beg, Pr.eve = nil, nil, nil, nil, nil, nil, nil, nil, nil end,
  screens = { plea = plea, law_code = code },
})
