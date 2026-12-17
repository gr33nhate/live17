-- 24_power.lua: permits for production, bribes to the mayor, honest or not while in office
local V = App.V
local fl, min, max, round, clamp = App.math.fl, App.math.min, App.math.max, App.math.round, App.math.clamp
local L, roll = V.L, V.roll
local W, Civic, Items, Town, Works, Pol, M, Biz, Scene = V.World, V.Civic, V.Items, V.Town, V.Works, V.Politics, V.Mayor, V.Biz, V.Scene
local function T(v) return L(v[1], v[2]) end
local function now() return V.elapsed or 0 end
local dice = Scene.dice

local P = {}
V.Power = P
-- st: how the hero behaves in office; dirt: what may be found out about a clerk; honor: good service in a row
-- know[town]: what is known of the mayor; fell[town]: mayors already dismissed; no[town]: day of the last refusal
-- app: the paper being considered; perm/deny["town:format:branch"]; trail: bribes that may come to light
local function reset() P.st, P.dirt, P.honor, P.next, P.know, P.fell, P.no, P.app, P.perm, P.deny, P.trail, P.deal, P.pick, P.ch, P.sack, P.roof = 'mid', 0, 0, 20, {}, {}, {}, nil, {}, {}, {}, nil, nil, {}, {}, {} end
reset()

-- ---------------------------------------------------------------- how things are done here
function P.epoch(cid) return cid and P.fell[cid] or 0 end
function P.law(cid) return roll(W.Cities()[cid].country or 1, 971, 10) end -- 1 anything goes, 10 strict
function P.takes(cid)
  local t = W.Cities()[cid]
  if not t or t.ghost or Pol.mayorCid == cid then return false end
  local law, safe = P.law(cid), t.d and t.d.safe or 5
  if law >= 8 or safe >= 9 then return false end
  return roll(cid * 61 + P.epoch(cid), 972, 60) + (8 - law) * 5 + (8 - safe) * 3 >= 44
end
local LAW = { {'слабый','weak'}, {'так себе','so-so'}, {'строгий','strict'} }
function P.lawWord(cid) local n = P.law(cid); return T(LAW[n <= 3 and 1 or n <= 7 and 2 or 3]) end
local function risk(cid, big) local n = 5 + P.law(cid) * 3 + (W.Cities()[cid].d.safe or 5); return clamp(big and fl(n / 2) or n, 3, 45) end
P.risk = risk

-- what the mayor is asked for: { k = 'plot'|'permit'|'case', i = plot, f = format, b = branch, d = district }
local function plotCost(cid, i)
  local mw = Works.razeMan(Town.plan(cid)[i])
  return round((W.Cities()[cid].class or 1) * 18 + mw * 2 * Works.wage(cid) * 0.35 + Works.anger(cid, i) * 7)
end
function P.price(cid, q)
  local t = W.Cities()[cid]
  local c = t.class or 1
  local n = q.k == 'chief' and 30 + c * 25 or q.k == 'roof' and 40 + c * 40 or q.k == 'plot' and plotCost(cid, q.i) or q.k == 'case' and round(V.EduLaw.legalCase.fine * 0.8 + min(V.EduLaw.legalCase.prisonDays, 9000) * 6 + 40)
    or (30 + (t.class or 1) * 30) * (q.f == 4 and 2 or 1) + max(0, 60 - P.chance(cid, q.f, q.b, q.d)) * 2
  return max(20, round(n / 5) * 5)
end

-- The plot with everything on it goes to the hero; the building is his to pull down
function P.take(cid, i, paid)
  local o = Town.plan(cid)[i]
  local r = { k = 'lot', c = paid }
  if o.t == 'obj' then r.b, r.bk = 'bld', o.k
  elseif o.t == 'park' or o.t == 'church' or o.t == 'bank' or o.t == 'club' then r.b, r.bk = 'bld', o.t
  elseif o.t == 'own' and o.o.k == 'm' then r.b, r.bk = 'bld', tonumber(o.o.s) or o.o.s
  elseif o.t == 'own' and o.o.k == 'clear' then r.b = nil
  elseif o.t == 'free' then r.b = nil
  elseif Town.LAND[o.t] then r.b = o.t
  else return false end
  Works.drop(cid, o)
  Town.own[cid] = Town.own[cid] or {}
  Town.own[cid][i] = r
  Town.touch(); Civic.refresh()
  return true
end
function P.forSale(o) -- by law only private property
  return o.t == 'obj' and Civic.private(o.k)
end
function P.unseat(cid) P.fell[cid] = (P.fell[cid] or 0) + 1; P.no[cid] = nil; if P.app and P.app.c == cid then P.app = nil end end
function P.canAsk(cid, i)
  local o = Town.plan(cid)[i]
  if Pol.mayorCid == cid then return false end
  return o.t == 'obj' and not (o.k >= 5 and o.k <= 8 or o.k == 14) or o.t == 'park' or o.t == 'church' or o.t == 'own' and o.o.k == 'm' and not o.o.w
end
-- Buying a private building to pull it down: the land, the walls and the owner's peace of mind
function P.buyPrice(cid, i)
  local o = Town.plan(cid)[i]
  local t = W.Cities()[cid]
  local land = Town.land(cid, i) * 1.3
  local g, closed = Town.grade(cid, o.k, o.u)
  local biz = (o.k == 13 and Biz.FORMATS[5][4] or o.k == 21 and 160000 or Biz.FORMATS[2][4]) * (closed and 0.6 or 0.6 + g * 0.05)
  return round((land + biz) / 5) * 5
end
function P.buy(cid, i)
  local o, p = Town.plan(cid)[i], V.person
  if not P.forSale(o) then return false, L('Это здание не продаётся.', 'This building is not for sale.') end
  local n = P.buyPrice(cid, i)
  if p.cash < n then return false, L('Не хватает ', 'You are short of ') .. V.dollars(n - p.cash) .. '.' end
  return App.tx(function()
    p.cash = p.cash - n
    V.log(L('Земля','Land'), L('Выкуплено вместе с участком: ', 'Bought together with the plot: ') .. Civic.placeName(o.k) .. ', ' .. V.dollars(n) .. '.')
    return P.take(cid, i, n)
  end)
end
-- The hero's own business: closed, the walls stay to be pulled down
function P.shut(cid, i)
  local o = Town.plan(cid)[i]
  local q = o.t == 'own' and o.o
  if not q or q.k ~= 'firm' then return false end
  local f, n = Works.firm(q.f)
  if not f then return false end
  return App.tx(function()
    if (f.acqK or 0) > 0 then Works.drop(cid, { t = 'obj', k = f.acqK, u = f.acqU }) end
    local shop = Biz.retail(f)
    Biz.closeAndSellFirm(n)
    Town.own[cid][i] = { k = 'lot', b = 'bld', bk = shop and 19 or 13, c = max((Town.own[cid][i] or {}).c or 0, round(Town.land(cid, i) + (V.Items.homePrice(W.Cities()[cid]) or 400) * 0.3)) }
    for j, e in pairs(Town.own[cid]) do if e.f == f.id and e.k ~= 'lot' then Town.own[cid][j] = { k = 'lot', b = 'bld', bk = 13, c = max(e.c or 0, 20) } end end
    Town.touch()
    return true
  end)
end

-- ---------------------------------------------------------------- bribes
-- The hero names the sum. Honest people refuse, some are content with the usual, some want a great deal
local function greed(n) return n <= 50 and 1 or n <= 80 and 1.8 or 4 end
-- the police chief: a new one every four years, after a new mayor or a scandal
function P.chiefEra(cid) return fl((V.year + roll(cid, 975, 4)) / 4) * 100 + P.epoch(cid) * 10 + (P.sack[cid] or 0) % 10 end
function P.chief(cid) return Civic.mayor({ originId = cid * 23 + P.chiefEra(cid) % 9973 }) end
function P.chiefTakes(cid)
  local t = W.Cities()[cid]
  if not t or t.ghost then return false end
  local law, safe = P.law(cid), t.d and t.d.safe or 5
  if law >= 9 or safe >= 10 then return false end
  return roll(cid * 67 + P.chiefEra(cid), 976, 60) + (8 - law) * 4 + (8 - safe) * 3 >= 36
end
function P.knownChief(cid) local c = P.ch[cid]; if c and c.e == P.chiefEra(cid) and c.k then return c.k == 1 end end
function P.chiefFee(cid) return round((4 + (W.Cities()[cid].class or 1) * 4) * greed(roll(cid * 71 + P.chiefEra(cid), 977, 100))) end
function P.paid(cid) return V.Street and V.Street.get().cop[cid] and true or false end
-- days left while the mayor looks away from illegal business
function P.roofed(cid) local r = P.roof[cid]; if r and r.e == P.epoch(cid) and r.t > now() then return r.t - now() end end
local function isChief(q) return q.k == 'chief' end
local function takes(cid, q) if isChief(q) then return P.chiefTakes(cid) end; return P.takes(cid) end
local function known(cid, q) if isChief(q) then return P.knownChief(cid) end; return P.known(cid) end
local function learn(cid, q, v)
  if isChief(q) then P.ch[cid] = { e = P.chiefEra(cid), k = v, no = P.ch[cid] and P.ch[cid].no } else P.know[cid] = { P.epoch(cid), v } end
end
local function shown(cid, q) if isChief(q) then return P.chief(cid) end; return Civic.mayor(W.Cities()[cid]) end
local function door(cid, q) if isChief(q) then local c = P.ch[cid]; return c and c.e == P.chiefEra(cid) and c.no or -999 end; return P.no[cid] or -999 end
local function shutDoor(cid, q)
  if isChief(q) then local c = P.ch[cid] or {}; P.ch[cid] = { e = P.chiefEra(cid), k = c.e == P.chiefEra(cid) and c.k or nil, no = now() } else P.no[cid] = now() end
end
-- how much this very person wants for it
function P.need(cid, q)
  local g = isChief(q) and greed(roll(cid * 71 + P.chiefEra(cid), 977, 100)) or greed(roll(cid * 59 + P.epoch(cid), 974, 100))
  return max(20, round(P.price(cid, q) * g / 5) * 5)
end
local function found(cid, q, n) return clamp(round(risk(cid) * P.need(cid, q) / max(1, n)), 3, 45) end
function P.offer(cid, q, n)
  local p = V.person
  if p.cash < n then return false, L('Не хватает ', 'You are short of ') .. V.dollars(n - p.cash) .. '.' end
  if now() - door(cid, q) < 60 then return false, L('Вас уже выставили за дверь. Подождите пару месяцев.', 'You have been shown the door. Wait a couple of months.') end
  if (q.n or 0) == 0 and not V.Week.spend(60) then return false, V.err end
  return App.tx(function()
    local name, need = shown(cid, q), P.need(cid, q)
    q.n = (q.n or 0) + 1
    if not takes(cid, q) then
      learn(cid, q, 0); shutDoor(cid, q)
      Pol.addFame(cid, -5)
      if dice(100) <= 20 + P.law(cid) * 5 then
        V.EduLaw.openCase(cid, L('Подкуп', 'Attempted bribery'), round(min(n, 400) / 2), 15, 7)
        P.msg = isChief(q) and name .. L(' пересчитывает деньги вслух, при понятых. Понятые стояли за шкафом. Деньги вернули, суд через неделю.', ' counts the money aloud, before witnesses. The witnesses stood behind the wardrobe. You get the money back, the trial is in a week.')
          or name .. L(' нажимает кнопку под столом. Входит милиционер. Деньги остались у вас, но суд через неделю.', ' presses a button under the desk. A policeman walks in. You keep the money, but the trial is in a week.')
      else P.msg = name .. L(' смотрит на конверт, потом на вас: «Заберите. И дверь закройте с той стороны».', ' looks at the envelope, then at you: "Take it. And close the door from the outside."') end
      V.log(isChief(q) and L('Полиция','Police') or L('Мэрия','Town Hall'), L('Взятку не приняли.', 'The bribe was refused.'))
      return true
    end
    if n < need then
      learn(cid, q, 1)
      if q.n >= 4 or n < need * 0.2 and q.n >= 2 then
        shutDoor(cid, q)
        P.msg = name .. L(' встаёт: «Мы с вами тратим казённое время». Пару месяцев сюда лучше не ходить.', ' stands up: "We are wasting public time." Better stay away for a couple of months.')
      else
        q.say = n < need * 0.35 and L('«Это на чай? Я не пью чай». Сумма его обидела.', '"Is this for tea? I do not drink tea." The sum offended him.')
          or n < need * 0.7 and L('«Я плохо слышу. Говорите громче, намного громче».', '"I am hard of hearing. Speak louder, much louder."')
          or L('«Почти расслышал. Ещё чуть-чуть громче».', '"I almost heard you. Just a little louder."')
      end
      return true
    end
    p.cash = p.cash - n
    learn(cid, q, 1)
    if q.k == 'plot' then P.take(cid, q.i, n)
    elseif q.k == 'permit' then P.perm[P.key(cid, q.f, q.b)] = { t = now() + 180, d = q.d }; if P.app and P.app.c == cid then P.app = nil end
    elseif q.k == 'case' then V.EduLaw.legalCase = nil
    elseif q.k == 'roof' then P.roof[cid] = { e = P.epoch(cid), t = now() + 180 }
    elseif isChief(q) then local st = V.Street.get(); st.cop[cid] = P.chiefEra(cid); local l = W.Cities()[cid].country; st.heat[l] = max(0, (st.heat[l] or 0) - 20) end
    P.trail[#P.trail + 1] = { c = cid, s = n, r = found(cid, q, n), w = 12, h = isChief(q) and 1 or nil }
    P.msg = name .. (q.k == 'plot' and L(' снимает трубку: «Здание признать аварийным. Да, сегодня». Участок ваш, дальше дело за подрядчиком.', ' picks up the phone: "Declare the building unsafe. Yes, today." The plot is yours, now call a contractor.')
      or q.k == 'permit' and L(' ставит печать не глядя: «Экология в надёжных руках». Разрешение действует полгода.', ' stamps it without looking: "The environment is in good hands." The permit is valid for half a year.')
      or q.k == 'roof' and L(' рисует на карте города кружок и пишет в нём: «Здесь всё спокойно». Полгода так и будет.', ' draws a circle on the town map and writes in it: "All quiet here." For half a year it will be.')
      or isChief(q) and L(' кладёт конверт в сейф, а очки в карман. Без очков он видит гораздо хуже. Теперь конверт нужен каждую неделю: ', ' puts the envelope in the safe and the glasses in a pocket. Without them he sees far worse. Now an envelope is due every week: ') .. V.dollars(P.chiefFee(cid)) .. '.'
      or L(' листает папку и роняет её в камин. «Какое дело? Не вижу никакого дела».', ' leafs through the file and drops it into the fireplace. "What case? I see no case."'))
    V.log(isChief(q) and L('Полиция','Police') or L('Мэрия','Town Hall'), (isChief(q) and L('Вы договорились с начальником полиции: ', 'You came to terms with the police chief: ') or L('Вы договорились с мэром: ', 'You came to terms with the mayor: ')) .. V.dollars(n) .. '.')
    return true
  end)
end
function P.ask(cid, q)
  local p = V.person
  if p.cash < 5 then return false, L('Нужно $5 на угощение.', 'You need $5 for drinks.') end
  if not V.Week.spend(120) then return false, V.err end
  return App.tx(function()
    p.cash = p.cash - 5
    learn(cid, q or {}, takes(cid, q or {}) and 1 or 0)
    return true
  end)
end
function P.known(cid) local k = P.know[cid]; if k and k[1] == P.epoch(cid) then return k[2] == 1 end end
function P.go(q) P.deal = q; P.msg = nil; V.screen = 'bribe' end

local function drawBribe()
  local cid, q, p = W.S(V.hero), P.deal, V.person
  if not cid or not q or Pol.mayorCid == cid and not isChief(q) or q.k == 'case' and not V.EduLaw.legalCase and not P.msg then V.screen = cid and 'place' or 'map'; return end
  local t = W.Cities()[cid]
  local back = q.back or q.k == 'plot' and 'town' or q.k == 'permit' and 'permit' or 'place'
  V.header(L('Разговор без свидетелей', 'A talk without witnesses'), W.title(t))
  local name, k = shown(cid, q), known(cid, q)
  V.card(8, 72, 116, 124); V.Face.who(11, 75, 1.1, { name = name, cid = cid, craftId = isChief(q) and 24 or 16, slot = isChief(q) and 71 or 70 }, nil)
  V.bold(136, 78, (isChief(q) and L('Начальник полиции ', 'Police chief ') or L('Мэр ', 'Mayor ')) .. name, 334, 20)
  V.text(136, 108, k == nil and L('Берёт ли, вы не знаете', 'Takes money or not: unknown') or k and L('Говорят, берёт. И дачу строит', 'They say: takes. And is building a villa') or L('Говорят, честный. Даже обидно', 'They say: honest. A pity'), 334, 17)
  V.text(136, 134, L('Порядок в стране: ', 'Order in the country: ') .. P.lawWord(cid), 334, 17)
  V.text(136, 160, L('В городе ', 'In the town ') .. t.d.safe .. '/10 · ' .. L('у вас ', 'you have ') .. V.dollars(p.cash), 334, 17)
  if P.msg then
    local y = V.wrap(P.msg, 216, 444, 27)
    V.btn(8, max(380, y + 24), 464, 68, L('Дальше','Go on'), function() P.msg, P.deal = nil, nil; V.screen = q.k == 'permit' and not q.back and 'business' or back end)
    V.bottom(function() P.msg, P.deal = nil, nil; V.screen = back end)
    return
  end
  if isChief(q) and P.paid(cid) then
    V.wrap(L('«Всё спокойно, город спит. А вы идите, идите». Каждую неделю уходит ', '"All quiet, the town is asleep. And you go along." Every week it costs ') .. V.dollars(P.chiefFee(cid)) .. '.', 216, 444, 27)
    V.btn(8, 400, 464, 62, L('Перестать платить', 'Stop paying'), function() App.tx(function() V.Street.get().cop[cid] = nil; return true end) end)
    V.bottom(V.go(back)); return
  end
  local want = q.k == 'plot' and L('Нужен участок целиком, под снос: ', 'You need the whole plot, to be cleared: ') .. Town.nameOf(cid, q.i) or q.k == 'case' and L('Нужно закрыть дело: ', 'You need the case closed: ') .. V.lower(V.EduLaw.legalCase.charge)
    or q.k == 'permit' and L('Нужно разрешение: ', 'You need a permit: ') .. P.title(q.f, q.b)
    or q.k == 'roof' and (P.roofed(cid) and L('Он уже прикрывает вас, ещё дней: ', 'Already covers you, days left: ') .. P.roofed(cid) .. L('. Можно продлить', '. You may extend it') or L('Пусть полгода не замечает ваших незаконных дел', 'Let him not notice your illegal business for half a year'))
    or L('Пусть полиция смотрит в другую сторону: реже облавы, меньше розыск', 'Let the police look the other way: fewer raids, less searching')
  local y = V.wrap(q.say or want .. '.', 208, 444, 24, 3)
  local a, b = V.Odds.guess(P.need(cid, q), cid * 83 + (isChief(q) and 1 or 2))
  y = V.wrap(a and k ~= false and L('По-вашему, такому человеку нужно ', 'You would say such a person wants ') .. V.dollars(a) .. L('–', ' to ') .. V.dollars(b) .. '.' or L('Сколько он хочет, неизвестно. Одним хватит обычного конверта, другим мало и пачки.', 'What he wants is unknown. A plain envelope is enough for some, a whole pack is too little for others.'), max(y + 4, 262), 444, 21, 2)
  local function try(fn) return function() local ok, m = fn(); if not ok then V.err = m or L('Сейчас нельзя.', 'Not now.') end end end
  y = max(y + 6, 312)
  if k == nil then V.btn(8, y, 464, 52, L('Сначала разузнать · 2 ч, $5','Ask around first · 2 h, $5'), try(function() return P.ask(cid, q) end)) end
  q.sum = clamp(q.sum or 50, 5, max(5, p.cash))
  V.box(8, 370, 464, 52); V.bold(16, 380, V.dollars(q.sum), 448, 30, true)
  local u = p.cash >= 15000 and 100 or p.cash >= 1500 and 10 or 5
  for j = 0, 2 do local n = u * ({ 1, 5, 20 })[j + 1]
    V.btn(8 + j * 156, 428, 152, 50, '+' .. n, function() q.sum = q.sum + n end)
    V.btn(8 + j * 156, 482, 152, 50, '-' .. n, function() q.sum = max(5, q.sum - n) end)
  end
  V.btn(8, 540, 464, 64, L('Положить в конверт ', 'Put into the envelope ') .. V.dollars(q.sum), function()
    if (q.n or 0) > 0 then try(function() return P.offer(cid, q, q.sum) end)(); return end
    V.confirm(L('Дать взятку?', 'Offer a bribe?'), V.dollars(q.sum) .. L('. Честный откажет и может позвать полицию. Кто берёт, сделает всё сразу, но ещё три месяца это может всплыть: тогда суд.', '. An honest one refuses and may call the police. One who takes does it at once, but for three months it may come to light: then a trial.'), try(function() return P.offer(cid, q, q.sum) end), L('Дать','Offer'))
  end)
  V.wrap(L('Щедрый конверт получает и секретарь: чем больше дали, тем меньше болтают. С новым человеком в кабинете всё начинать заново.', 'A generous envelope covers the secretary too: the more you give, the less they talk. With a new person in the office you start again.'), 612, 444, 21, 4)
  V.bottom(V.go(back))
end

-- ---------------------------------------------------------------- permits
local SMOKE = { 3, 1, 1, 1, 2 } -- metal, textiles, wood, food, electrics
function P.key(cid, f, b) return cid .. ':' .. f .. ':' .. b end
function P.needs(f) return f == 3 or f == 4 or f == 5 end
function P.title(f, b) return V.lower(L(Biz.FORMATS[f][2], Biz.FORMATS[f][3])) .. ', ' .. V.lower(Biz.branchName(b)) end
function P.granted(cid, f, b) local x = P.perm[P.key(cid, f, b)]; return x and x.t > now() and x or nil end
-- A rich centre wants no smoke; a poor town wants the jobs. Returns the chance and the reasons, strongest first
function P.chance(cid, f, b, d, clean)
  local t = W.Cities()[cid]
  local c, n = t.class or 1, Town.districts(t)
  local centre, edge = d == 1 and n > 1, d == n and n > 1 or n == 1
  local dd = t.d or {}
  local poor = (dd.poor or 0) / max(1, dd.pop or 1)
  local idle = (dd.seek or 0) / max(1, (dd.seek or 0) + (dd.work or 0))
  local why = {}
  local function w(v, ru, en) v = round(v); if v ~= 0 then why[#why + 1] = { v, ru, en } end; return v end
  local s = 62
  s = s + w(-SMOKE[b] * (f == 3 and 6 or 11) * (centre and 1.7 or edge and 0.6 or 1) * (clean and 0.4 or 1), 'дым и грохот', 'smoke and noise')
  s = s + w(-(c - 1) * (centre and 13 or edge and 2 or 6), centre and 'центр богатого города' or 'город небедный', centre and 'the centre of a rich town' or 'the town is not poor')
  s = s + w(min(26, poor * 45), 'городу нужны деньги', 'the town needs money')
  s = s + w(min(24, idle * 170), 'людям нужна работа', 'people need jobs')
  local rich = V.Ward.info(cid, d).wealth
  if n > 1 then s = s + w((5 - rich) * 2, rich > 5 and 'район богатый' or 'район бедный', rich > 5 and 'a rich district' or 'a poor district') end
  if centre and c >= 2 then s = s + w(-10, 'жители центра напишут жалобу', 'the centre will complain') end
  s = s + w(min(8, Pol.getFame(cid) / 8), 'вас здесь знают', 'you are known here')
  if V.person.traits and V.person.traits.record then s = s + w(-12, 'у вас судимость', 'you have a record') end
  table.sort(why, function(x, y) return math.abs(x[1]) > math.abs(y[1]) end)
  return clamp(s, 2, 97), why
end
function P.fee(cid) return 8 + (W.Cities()[cid].class or 1) * 8 end
function P.filterCost(f) return round(Biz.FORMATS[f][4] * 0.22) end
function P.file(cid, f, b, d, clean)
  local p, n = V.person, P.fee(cid)
  if P.app then return false, L('Одну бумагу уже рассматривают.', 'One paper is already being considered.') end
  local k = P.key(cid, f, b)
  if (P.deny[k .. ':' .. d] or 0) > now() then return false, L('Здесь уже отказали. Снова через ', 'Refused here. Again in ') .. (P.deny[k .. ':' .. d] - now()) .. L(' дн., или другой район.', ' days, or another district.') end
  if p.cash < n then return false, L('Нужно ', 'You need ') .. V.dollars(n) .. '.' end
  if not V.Week.spend(60) then return false, V.err end
  return App.tx(function()
    p.cash = p.cash - n
    P.app = { c = cid, f = f, b = b, d = d, k = clean and 1 or nil, t = now() + 6 + dice(9) }
    V.log(L('Бумаги','Papers'), L('Подано прошение: ', 'Application filed: ') .. P.title(f, b) .. '.')
    return true
  end)
end
function P.answer()
  local a = P.app
  if not a then return end
  P.app = nil
  local k = P.key(a.c, a.f, a.b)
  local c, why = P.chance(a.c, a.f, a.b, a.d, a.k)
  local s
  if dice(100) <= c then P.perm[k] = { t = now() + 180, d = a.d, k = a.k }; s = L('Разрешение получено: ', 'Permit granted: ') .. P.title(a.f, a.b) .. L('. Действует полгода.', '. Valid for half a year.')
  else
    P.deny[k .. ':' .. a.d] = now() + 60
    local r; for _, x in ipairs(why) do if x[1] < 0 then r = L(x[2], x[3]); break end end
    s = L('Отказ: ', 'Refused: ') .. P.title(a.f, a.b) .. (r and L('. Причина: ', '. Reason: ') .. r or '') .. '.'
  end
  V.log(L('Бумаги','Papers'), s)
  return s
end
function P.sign(cid, f, b, d) -- the mayor signs for himself
  local c = P.chance(cid, f, b, d)
  return App.tx(function()
    P.perm[P.key(cid, f, b)] = { t = now() + 180, d = d }
    local n = 4 + fl(max(0, 70 - c) / 6)
    Pol.changeApproval(cid, -n); M.susp = min(100, M.susp + 12)
    V.err = L('Подписано. Город это заметил: одобрение -', 'Signed. The town noticed: approval -') .. n .. '%.'
    return true
  end)
end
-- The business takes a plot in the district named in the permit
function P.settle(f, x)
  local t = W.Cities()[f.cid]
  local d = clamp(x and x.d or 1, 1, Town.districts(t))
  local plan = Town.plan(f.cid)
  local s = roll(f.cid * 7 + f.id, 973, 36)
  for _, want in ipairs({ 'free', 'field', 'wood', 'ruin', 'house' }) do
    for j = 0, 35 do
      local i = (d - 1) * 36 + (s + j - 1) % 36 + 1
      if plan[i].t == want then Town.own[f.cid] = Town.own[f.cid] or {}; Town.own[f.cid][i] = { k = 'firm', f = f.id }; Town.touch(); return i end
    end
  end
end
function P.open(cid, f, b)
  local x = P.granted(cid, f, b)
  if not x then return false, L('Нужно разрешение города.', 'A town permit is needed.') end
  local extra = x.k and P.filterCost(f) or 0
  if V.person.cash < Biz.FORMATS[f][4] + Biz.start(f) + extra then return false, L('Нужно ', 'You need ') .. V.dollars(Biz.FORMATS[f][4] + Biz.start(f) + extra) .. '.' end
  local ok, e = Biz.openNew(cid, f, Biz.start(f), nil, false, b)
  if not ok then return false, e end
  V.person.cash = V.person.cash - extra
  P.perm[P.key(cid, f, b)] = nil
  P.settle(Biz.firms[#Biz.firms], x)
  return true
end

local function drawPermit()
  local cid, q = W.S(V.hero), P.pick
  local t = cid and W.Cities()[cid]
  if not t or t.ghost or not q then V.screen = 'business'; return end
  local n = Town.districts(t)
  q.d = clamp(q.d or n, 1, n)
  local bid = Biz.chosenBranch or 1
  V.header(L('Разрешение на производство', 'A permit for production'), P.title(q.f, bid))
  local a = P.app
  if a then
    V.wrap(L('Комиссия рассматривает: ', 'The committee is considering: ') .. P.title(a.f, a.b) .. ', ' .. W.title(W.Cities()[a.c]) .. L('. Ответ дней через ', '. The answer in days: ') .. max(1, a.t - now()) .. '.', 90, 444, 28)
    if a.c == cid and Pol.mayorCid ~= cid then V.btn(8, 230, 464, 62, L('Поговорить с мэром','Talk to the mayor'), function() P.go({ k = 'permit', f = a.f, b = a.b, d = a.d }) end) end
    V.btn(8, 304, 464, 62, L('Отозвать прошение','Withdraw the application'), function() App.tx(function() P.app = nil; return true end) end)
    V.bottom(V.go('business')); return
  end
  local x = P.granted(cid, q.f, bid)
  if x then
    V.wrap(L('Разрешение есть: ', 'The permit is here: ') .. V.Ward.name(cid, x.d or 1) .. L(', ещё дней ', ', days left ') .. x.t - now() .. L('. Дело откроется в этом районе, участок под него город уже отвёл.', '. The business will open in this district, the plot is set aside.') .. (x.k and L(' По бумаге нужны фильтры: ещё ', ' The paper demands filters: another ') .. V.dollars(P.filterCost(q.f)) .. '.' or ''), 90, 444, 27)
    local full = Biz.FORMATS[q.f][4] + Biz.start(q.f) + (x.k and P.filterCost(q.f) or 0)
    V.btn(8, 260, 464, 70, L('Открыть · ','Open · ') .. V.dollars(Biz.FORMATS[q.f][4] + Biz.start(q.f) + (x.k and P.filterCost(q.f) or 0)), function()
      if V.person.cash < full then Biz.credit(full, V.upper(P.title(q.f, bid)), function() return P.open(cid, q.f, bid) end); return end
      local ok, m = P.open(cid, q.f, bid)
      if ok then V.screen = 'business'; V.filter = 1; V.navFilter = true else V.err = m end
    end)
    V.bottom(V.go('business')); return
  end
  V.bold(16, 76, L('Где ставить','Where to put it'), 448, 20)
  local w = fl(464 / n)
  for k = 1, n do
    V.btn(8 + (k - 1) * w, 102, w - 4, 54, n == 1 and L('У деревни','By the village') or V.Ward.name(cid, k), function() q.d = k end)
    if k == q.d then V.ink(14 + (k - 1) * w, 148, w - 16, 5) end
  end
  V.btn(8, 166, 464, 54, (q.k and '● ' or '○ ') .. L('Поставить фильтры · ','Fit filters · ') .. V.dollars(P.filterCost(q.f)), function() q.k = not q.k end)
  local c, why = P.chance(cid, q.f, bid, q.d, q.k)
  V.bar(236, L('Шанс','Chance'), c, 100)
  local y = 280
  for k = 1, min(5, #why) do V.bold(16, y, (why[k][1] > 0 and '+' or '') .. why[k][1], 60, 19); V.text(80, y, L(why[k][2], why[k][3]), 384, 19); y = y + 28 end
  y = 432
  local function try(fn) return function() local ok, m = fn(); if not ok then V.err = m or L('Сейчас нельзя.', 'Not now.') end end end
  V.btn(8, y, 464, 62, L('Подать прошение · 1 ч, ','File the application · 1 h, ') .. V.dollars(P.fee(cid)), try(function() return P.file(cid, q.f, bid, q.d, q.k) end))
  if Pol.mayorCid == cid then
    V.btn(8, y + 72, 464, 62, L('Подписать самому себе','Sign it yourself'), function()
      V.confirm(L('Подписать самому себе?', 'Sign it yourself?'), L('Быстро, но город увидит, как мэр выдаёт бумаги себе. Упадёт одобрение, и этим может заняться ревизия.', 'Quick, but the town will see the mayor serving himself. Approval falls and the auditors may take interest.'), function() P.sign(cid, q.f, bid, q.d) end, L('Подписать','Sign'))
    end)
  else V.btn(8, y + 72, 464, 62, L('Поговорить с мэром','Talk to the mayor'), function() P.go({ k = 'permit', f = q.f, b = bid, d = q.d }) end) end
  V.wrap(L('Ответ придёт через одну-две недели. После отказа можно выбрать другой район или другую отрасль, а здесь попробовать снова через два месяца.', 'The answer comes in a week or two. After a refusal choose another district or branch, or try here again in two months.'), y + 148, 444, 23, 4)
  V.bottom(V.go('business'))
end

-- ---------------------------------------------------------------- in office: honest or not
function P.clerk() local j = V.Jobs and V.Jobs.current; return j and j.craftId == 16 and j or nil end
function P.office() return Pol.mayorCid > 0 and 'mayor' or P.clerk() and 'clerk' or nil end
function P.dirty() return P.st == 'take' end
local function addDirt(v) if Pol.mayorCid > 0 then M.susp = clamp(M.susp + v, 0, 100) else P.dirt = clamp(P.dirt + v, 0, 100) end end
Scene.ext.dirt = function(_, v) addDirt(v); return v > 0 and L('Об этом могут узнать.', 'People may find out.') or nil end
Scene.ext.honor = function(_, v) P.honor = P.honor + v end
Scene.ext.pay = function(_, v) local j = P.clerk(); if j then j.weeklyPay = round(j.weeklyPay * (1 + v / 100)); return L('Жалованье +', 'Pay +') .. v .. '%.' end end
Scene.add({
  g_permit = { t = {'Очередь в коридоре', 'A queue in the corridor'}, x = {'Хозяин лесопилки ждёт бумагу третью неделю. Сегодня он пришёл с тортом. Торт тяжёлый и шуршит.', 'A sawmill owner has waited three weeks for a paper. Today he brought a cake. The cake is heavy and rustles.'},
    o = { { {'Взять торт', 'Take the cake'}, { cash = 45, dirt = 14, honor = -3 }, {'Бумага нашлась сразу. Крема в торте не было совсем.', 'The paper was found at once. There was no cream in the cake at all.'} },
      { {'Выдать бумагу без торта', 'Give him the paper, no cake'}, { fame = 3, honor = 2, energy = -5 }, {'Он растерялся и торт съел сам, прямо на лестнице.', 'He was so confused that he ate the cake himself, on the stairs.'} },
      { {'Пусть ждёт, как все', 'Let him wait like everybody'}, { honor = 1, stress = 2 }, {'Бумага вышла через неделю. Торт к тому времени подали другому отделу.', 'The paper came out in a week. By then the cake had gone to another department.'} } } },
  g_land = { t = {'Красная папка', 'The red folder'}, x = {'Застройщик просит считать сквер пустырём. На карте для этого хватит одной точки. В папке лежит $90.', 'A developer asks you to call a garden waste ground. One dot on the map will do. There are $90 in the folder.'},
    o = { { {'Поставить точку', 'Put the dot'}, { cash = 90, dirt = 24, fame = -3, honor = -4 }, {'Весной скамейки увезли. Старик с газетой теперь стоит.', 'In spring the benches were taken away. The old man with the newspaper now stands.'} },
      { {'Вынести дело на собрание', 'Put it before a public meeting'}, { fame = 6, honor = 3, stress = 6 }, {'Пришли все, даже голуби. Сквер остался сквером.', 'Everybody came, even the pigeons. The garden stayed a garden.'} } } },
  g_nephew = { t = {'Племянник', 'The nephew'}, x = {'Начальник просит взять на работу племянника. Племянник умеет свистеть и больше ничего не скрывает.', 'Your superior asks you to hire his nephew. The nephew can whistle and hides nothing else.'},
    o = { { {'Взять', 'Hire him'}, { dirt = 6, pay = 4, stress = 3 }, {'Он свистит в архиве. Акустика там, говорит, прекрасная.', 'He whistles in the archive. The acoustics are splendid, he says.'} },
      { {'Устроить честный экзамен', 'Hold a fair exam'}, { honor = 2, fame = 2, stress = 5 }, {'Победила девушка из Заречья. Племянник свистнул ей вслед, но с уважением.', 'A girl from Riverside won. The nephew whistled after her, but with respect.'} } } },
  g_folder = { t = {'Чужой стол', 'Somebody else\'s desk'}, x = {'Вы искали скрепки и нашли у соседа по кабинету список: фамилии, суммы, даты. Ваша фамилия тоже есть, против неё стоит «пока не берёт».', 'Looking for paper clips you found a list in your colleague\'s desk: names, sums, dates. Yours is there too, marked "does not take yet".'},
    o = { { {'Отнести список прокурору', 'Take it to the prosecutor'}, function(p, a) P.honor = P.honor + 4; local c = a.c or W.S(V.hero); if c and Pol.mayorCid ~= c and P.takes(c) and dice(2) == 1 then P.ousted(c); return L('Потянули за нитку и вытянули мэра. В городе новый мэр. ', 'They pulled a thread and out came the mayor. The town has a new one. ') .. Scene.fx(p, { fame = 10, stress = 10 }, a) end; return Scene.fx(p, { fame = 6, stress = 10 }, a) end, {'Сосед теперь сидит в другом кабинете. Там решётка.', 'Your colleague now sits in another room. It has bars.'} },
      { {'Попросить долю', 'Ask for a share'}, { cash = 70, dirt = 20, honor = -4 }, {'Против вашей фамилии исправили отметку. Почерк красивый.', 'The mark against your name was corrected. Lovely handwriting.'} },
      { {'Положить на место', 'Put it back'}, { stress = 7 }, {'Скрепки вы так и не нашли.', 'You never found the paper clips.'} } } },
  g_black = { t = {'Письмо без подписи', 'A letter without a signature'}, x = {'«Мы всё знаем про вашу кассу. $80 в дупло у пруда, иначе узнают остальные». Печатная машинка без буквы «ы».', '"We know all about your money. $80 in the hollow tree by the pond, or others will know too." The typewriter has no letter Y.'},
    o = { { {'Положить деньги в дупло', 'Put the money in the tree'}, { cash = -80, stress = 6 }, {'Через день в дупле лежала расписка. Порядочные люди.', 'The next day there was a receipt in the hollow. Decent people.'} },
      { {'Не платить', 'Do not pay'}, { dirt = 15, stress = 10 }, {'Письмо ушло выше. Там его пока читают.', 'The letter went higher. They are still reading it.'} },
      { {'Повиниться и вернуть часть', 'Confess and return some of it'}, function(p, a) if p.cash < 120 then V.err = L('Нужно $120.', 'You need $120.'); return false end; addDirt(-60); P.honor = 0; return Scene.fx(p, { cash = -120, fame = -6, stress = -8 }, a) end, {'Вас отругали перед всеми и простили. Спать стало легче.', 'You were scolded before everybody and forgiven. Sleep came easier.'} } } },
  g_pie = { t = {'Пирог на подоконнике', 'A pie on the windowsill'}, x = {'Кто-то оставил пирог с запиской: «Вы первый, кто не взял». Записку подписала вся улица.', 'Somebody left a pie with a note: "You are the first who did not take." The whole street signed it.'},
    o = { { {'Разделить с отделом', 'Share it with the office'}, { mood = 12, stress = -8, fame = 4 }, {'Пирог с капустой. Отдел впервые за год замолчал.', 'Cabbage pie. The office fell silent for the first time in a year.'} },
      { {'Вернуть: подарки запрещены', 'Return it: gifts are forbidden'}, { honor = 3, fame = 2, mood = -4 }, {'Улица обиделась, потом зауважала ещё больше.', 'The street was offended, then respected you even more.'} } } },
})
local PAGES = { 'g_permit', 'g_land', 'g_nephew', 'g_folder' }
function P.ousted(cid)
  P.fell[cid] = P.epoch(cid) + 1
  V.log(L('Скандал','Scandal'), L('Мэра сняли за взятки: ', 'The mayor was dismissed for bribery: ') .. W.title(W.Cities()[cid]) .. L('. Новый мэр: ', '. The new mayor: ') .. Civic.mayor(W.Cities()[cid]) .. '.')
end

local STANCE = {
  { 'honest', {'Честно','Honestly'}, {'Ни тортов, ни конвертов. Раз в три месяца прибавка и известность, мэру растёт одобрение, старые следы забываются.','No cakes and no envelopes. A rise and fame every three months, approval for a mayor, old traces are forgotten.'} },
  { 'mid', {'Как получится','As it goes'}, {'Сами не просите, но решаете каждый раз по месту.','You do not ask, but decide every time anew.'} },
  { 'take', {'Беру','I take'}, {'Каждую неделю несут деньги, но растёт риск ревизии, суда и увольнения. Мэр может отнять и частное здание.','Money comes in every week, but so does the risk of audit, trial and dismissal. A mayor may even seize a private building.'} },
}
function P.income(cid) local c, j = W.Cities()[cid].class or 1, P.clerk(); return Pol.mayorCid == cid and 20 + c * 15 or 4 + c * 3 + (j and j.tier or 1) * 4 end
local function drawStance()
  local o = P.office()
  if not o then V.screen = 'deals'; return end
  local cid = o == 'mayor' and Pol.mayorCid or P.clerk().cid
  V.header(L('Как вы служите', 'How you serve'), o == 'mayor' and L('вы мэр', 'you are the mayor') or P.clerk().posTitle)
  local y = 78
  for _, s in ipairs(STANCE) do
    V.card(8, y, 464, 124, function() App.tx(function() P.st = s[1]; return true end) end)
    if P.st == s[1] then V.box(11, y + 3, 458, 118) end
    V.bold(20, y + 10, (P.st == s[1] and '● ' or '○ ') .. T(s[2]) .. (s[1] == 'take' and ' · +' .. V.dollars(P.income(cid)) .. L('/нед','/wk') or ''), 430, 21)
    V.wrap(T(s[3]), y + 42, 432, 23, 3)
    y = y + 134
  end
  local d = o == 'mayor' and M.susp or P.dirt
  V.bar(y + 6, L('Следы','Traces'), d, 100)
  V.wrap((P.st == 'honest' and o == 'clerk' and L('До прибавки недель: ', 'Weeks to the rise: ') .. max(1, 12 - P.honor) .. '. ' or '')
    .. L('Порядок в стране: ', 'Order in the country: ') .. P.lawWord(cid) .. L('. Чем он строже, тем быстрее находят следы.', '. The stricter it is, the sooner traces are found.'), y + 46, 444, 24, 3)
  V.bottom(V.go('deals'))
end

local function week(p, led)
  local function stop(s) if led and not led.stopReason then led.stopReason = s end end
  for k = #P.trail, 1, -1 do -- old bribes of the hero
    local b = P.trail[k]
    b.w = b.w - 1
    if dice(1000) <= b.r * 10 / 12 then
      table.remove(P.trail, k)
      if b.h then P.sack[b.c] = (P.sack[b.c] or 0) + 1; V.Street.get().cop[b.c] = nil; V.log(L('Скандал','Scandal'), L('Начальника полиции сняли за взятки: ', 'The police chief was dismissed for bribery: ') .. W.title(W.Cities()[b.c]) .. '.')
      elseif Pol.mayorCid ~= b.c then P.ousted(b.c) end
      V.EduLaw.openCase(b.c, L('Дача взятки', 'Bribery'), b.s, 20, 7)
      stop(b.h and L('Взятка всплыла: начальника полиции сняли, вас ждёт суд.', 'The bribe came to light: the police chief is out and you face a trial.') or L('Взятка всплыла: мэра сняли, вас ждёт суд.', 'The bribe came to light: the mayor is out and you face a trial.'))
    elseif b.w <= 0 then table.remove(P.trail, k) end
  end
  -- a new chief knows nothing of the old envelopes
  local cop = V.Street.get().cop
  for c, e in pairs(cop) do
    local now2 = P.chiefEra(c)
    if e == true then cop[c] = now2 elseif e ~= now2 then cop[c] = nil; V.log(L('Полиция','Police'), W.title(W.Cities()[c]) .. L(': новый начальник полиции, ', ': a new police chief, ') .. P.chief(c) .. L('. О старых конвертах он не знает.', ', who knows nothing of the old envelopes.')) end
  end
  for c, r in pairs(P.roof) do if r.t <= now() or r.e ~= P.epoch(c) then P.roof[c] = nil end end
  for k, x in pairs(P.perm) do if x.t <= now() then P.perm[k] = nil end end
  for k, d in pairs(P.deny) do if d <= now() then P.deny[k] = nil end end
  local o = P.office()
  if not o then P.dirt = max(0, P.dirt - 1); P.honor = 0; return end
  local cid = o == 'mayor' and Pol.mayorCid or P.clerk().cid
  local strict = 0.5 + P.law(cid) / 10
  if P.st == 'take' then
    local n = P.income(cid)
    p.cash = p.cash + n; if led then led.earned = (led.earned or 0) + n end
    P.honor = 0
    if o == 'mayor' then M.susp, M.took = min(100, M.susp + 3), M.took + n else P.dirt = min(100, P.dirt + 3) end
  elseif P.st == 'honest' then
    P.honor = P.honor + 1
    if o == 'mayor' then M.susp = max(0, M.susp - 1); if P.honor % 2 == 0 then Pol.changeApproval(cid, 1) end
    else
      P.dirt = max(0, P.dirt - 2)
      if P.honor >= 12 then
        P.honor = 0; local j = P.clerk(); j.weeklyPay = round(j.weeklyPay * 1.06) ; Pol.addFame(cid, 4)
        V.log(L('Служба','Service'), L('За честную службу прибавили жалованье: ', 'A rise for honest service: ') .. V.dollars(j.weeklyPay) .. L(' в неделю.', ' a week.'))
      end
    end
  else P.dirt = max(0, P.dirt - 1) end
  if o == 'clerk' and P.dirt > 8 and dice(1000) <= P.dirt * 2.2 * strict then
    V.EduLaw.openCase(cid, L('Взятки', 'Corruption'), 60 + P.dirt * 2, 30, 7)
    V.Jobs.quit(); P.dirt = 0
    stop(L('Проверка нашла следы взяток: вы уволены, назначен суд.', 'An inspection found traces of bribes: you are dismissed and face a trial.'))
    return
  end
  if now() >= P.next and W.S(V.hero) == cid then
    local d = o == 'mayor' and M.susp or P.dirt
    local k = d >= 22 and dice(2) == 1 and 'g_black' or P.st == 'honest' and dice(4) == 1 and 'g_pie' or PAGES[dice(#PAGES)]
    if k ~= P.last and Scene.push(k, { c = cid }) then P.last = k; P.next = now() + 18 + dice(16) end
  end
end
local function day(p, led)
  if P.app and now() >= P.app.t then local s = P.answer(); if led and s and not led.stopReason then led.stopReason = s end end
end

local KEEP = { 'st', 'dirt', 'honor', 'next', 'know', 'fell', 'no', 'app', 'perm', 'deny', 'trail', 'last', 'ch', 'sack', 'roof' }
App.reg('power', {
  reset = function() reset(); P.last = nil end, week_end = week, day_step = day,
  extra = function() local x = {}; for _, k in ipairs(KEEP) do x[k] = P[k] end; return x end,
  setExtra = function(x) reset(); for _, k in ipairs(KEEP) do if x[k] ~= nil then P[k] = x[k] end end end,
  deal_cards = function(cards)
    if P.app then cards[#cards + 1] = { L('Разрешение: ответ дней через ','Permit: an answer in days: ') .. max(1, P.app.t - now()), function() P.pick = { f = P.app.f, d = P.app.d }; V.screen = 'permit' end } end
    local o = P.office()
    if o then local s; for _, e in ipairs(STANCE) do if e[1] == P.st then s = T(e[2]) end end; cards[#cards + 1] = { L('Служба: ','Service: ') .. V.lower(s), V.go('stance') } end
    local lc = V.EduLaw.legalCase
    if lc and W.S(V.hero) == lc.cid and Pol.mayorCid ~= lc.cid then cards[#cards + 1] = { L('Замять дело через мэра','Hush up the case through the mayor'), function() P.go({ k = 'case' }) end } end
  end,
  screens = { bribe = drawBribe, permit = drawPermit, stance = drawStance },
})
