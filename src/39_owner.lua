-- 39_owner.lua: every business and every house has an owner with a name, a face and a price. What the notices sell, the plan sells too.
-- An owner can be persuaded, paid, frightened or worse. A town with a newspaper has a journalist with an opinion about the hero
local V = App.V
local fl, min, max, round, clamp = App.math.fl, App.math.min, App.math.max, App.math.round, App.math.clamp
local L, roll = V.L, V.roll
local W, Civic, Town, Scene, Week, Social, EduLaw, Know = V.World, V.Civic, V.Town, V.Scene, V.Week, V.Social, V.EduLaw, V.Know
local dice = Scene.dice
local function T(v) return L(v[1], v[2]) end
local function now() return V.elapsed or 0 end
local M = {}
V.Owner = M
-- o[town:place] = { g generation, no = day the door opens again, a = agreed price, f = frightened 1..2, m = softened by talk, t = bids refused, v = day the heir comes };
-- v[town] = day the new mayor comes, gone[name] = day a successor takes the place; j[town] = journalist { g, r, bought until, silent until }
local function blank() return { o = {}, j = {}, v = {}, gone = {} } end
local S = blank()
function M.get() return S end
local TEMPER = { {'жадный: любит цифры','greedy: loves figures'}, {'упрямый: это дом его деда','stubborn: it was his grandfather\'s'}, {'добрый: слушает людей','kind: listens to people'}, {'робкий: боится темноты','timid: afraid of the dark'} }
local MALE = { {'Захар','Zachary'}, {'Семён','Simon'}, {'Игнат','Ignatius'}, {'Матвей','Matthew'}, {'Глеб','Gleb'}, {'Тимур','Timur'}, {'Степан','Stephen'}, {'Макар','Macarius'} }
local FEMALE = { {'Варвара','Barbara'}, {'Лидия','Lydia'}, {'Тамара','Tamara'}, {'Агата','Agatha'}, {'Полина','Pauline'}, {'Раиса','Raisa'}, {'Зинаида','Zinaida'}, {'Глафира','Glafira'} }
local function person(cid, seed, g)
  local h = roll(cid * 97 + seed, 951 + g, 960)
  local fem = h % 5 < 2
  local sur = Civic.mayor({ originId = h }):match('%S+$') or ''
  local name = T((fem and FEMALE or MALE)[h % 8 + 1]) .. ' ' .. V.Family.surname(sur, fem)
  return { cid = cid, name = name, trust = Social.findTrust(cid, name), role = '', fem = fem, age = 30 + h % 41, slot = 6 + seed % 50, tr = h % 6 + 1, tm = fl(h / 8) % 4 + 1, craftId = 9 }
end
local function keyOf(o, i) return o.t == 'obj' and o.k .. ':' .. o.u or 'h' .. i end
-- the stations and the Town Hall itself are never sold
local function never(o) return o.t == 'hall' or o.t == 'obj' and (o.k >= 5 and o.k <= 8 or o.k == 14) end
-- whose land: 'm' the town's, 'p' a person's, nil the hero's own
local function whose(cid, i, o)
  if o.t == 'own' then return (o.o.k == 'm' or o.o.k == 'clear') and not o.o.w and 'm' or nil end
  if o.t == 'obj' then return Civic.private(o.k) and 'p' or 'm' end
  if o.t == 'hall' or o.t == 'park' then return 'm' end
  if o.t == 'house' or o.t == 'bank' or o.t == 'club' or o.t == 'church' then return 'p' end
  if o.t == 'free' then return roll(cid * 31 + i, 955, 2) == 1 and 'm' or 'p' end
  if Town.LAND[o.t] then return roll(cid * 31 + i, 955, 3) == 1 and 'm' or 'p' end
end
function M.vacant(cid) return max(0, (S.v[cid] or 0) - now()) end
function M.gone(name) return max(0, (S.gone[name] or 0) - now()) end
function M.bury(name) S.gone[name] = now() + 7 end
local JOB = { bank = {'директор банка','the bank manager'}, club = {'держит клуб','runs the club'}, church = {'настоятель','the dean'}, field = {'хозяин огородов','owns the allotments'}, wood = {'хозяин рощи','owns the grove'}, ruin = {'наследник развалин','heir to the ruins'}, free = {'хозяин участка','owns the plot'}, house = {'хозяин дома','owns the house'} }
-- the mayor as a person one can talk to, pay, frighten or bury
function M.mayor(cid)
  local t = W.Cities()[cid]
  if not t or t.ghost or V.Politics.mayorCid == cid then return nil end
  local e = V.Power.epoch(cid); local key = cid .. ':mayor'; local s = S.o[key] or {}
  local q = person(cid, 4000, e)
  local name = Civic.mayor(t, true)
  q.name, q.fem, q.trust, q.craftId, q.slot = name, false, Social.findTrust(cid, name), 16, 61
  q.key, q.s, q.town, q.gone = key, s, true, M.vacant(cid)
  q.role, q.place, q.trait = L('мэр города', 'mayor of the town'), L('Ратуша', 'Town Hall'), V.Power.known(cid) == nil and L('берёт ли, неизвестно', 'takes bribes or not: unknown') or V.Power.known(cid) and L('берёт', 'takes bribes') or L('не берёт', 'takes no bribes')
  return q
end
-- who owns the plot; nil only for the hero's own land and, for a mayor, the town's
function M.of(cid, i)
  local o = Town.plan(cid)[i]; local w = o and whose(cid, i, o)
  if not w or W.Cities()[cid].ghost then return nil end
  local q
  if w == 'm' then
    q = M.mayor(cid); if not q then return nil end
    local key = cid .. ':t' .. i; q.deal = S.o[key] or {}; q.dealKey = key
  else
    local key = cid .. ':' .. keyOf(o, i); local s = S.o[key] or {}
    q = person(cid, o.t == 'obj' and o.k * 40 + o.u or 2000 + i, s.g or 0)
    q.key, q.s, q.deal, q.dealKey, q.gone = key, s, s, key, max(0, (s.v or 0) - now())
    q.role = JOB[o.t] and T(JOB[o.t]) or L('владелец: ', 'owner: ') .. V.lower(Civic.placeName(o.k))
    q.place, q.trait = L('У себя', 'At home'), T(TEMPER[q.tm]); if o.t ~= 'obj' then q.craftId = roll(cid + i, 952, 8) end
  end
  q.i, q.o, q.never = i, o, never(o)
  return q
end
local function keep(q) S.o[q.key] = q.s; if q.dealKey then S.o[q.dealKey] = q.deal end; return q.s end
local allHomes = V.Market.homes
-- homes from the notices stand on plots of their own
function M.notice(cid)
  local out, used, plan = {}, {}, Town.plan(cid)
  for k, h in ipairs(allHomes(cid)) do
    local s = roll(cid * 7 + h.tp, 953 + fl(now() / 28), plan.n)
    for j = 0, plan.n - 1 do local i = (s + j * 5 - 1) % plan.n + 1; if not used[i] and plan[i].t == 'house' and not (Town.own[cid] or {})[i] then used[i] = h; h.at = i; break end end
  end
  -- every fifth business is tired of itself
  for i = 1, plan.n do local o = plan[i]; if o.t == 'obj' and Civic.private(o.k) and roll(cid * 19 + i, 954 + fl(now() / 56), 5) == 1 then used[i] = true; out[#out + 1] = i end end
  return used, out
end
function V.Market.homes(cid) -- no plot on the plan, no notice
  local out = {}
  for _, h in pairs(M.notice(cid)) do if h ~= true then out[#out + 1] = h end end
  table.sort(out, function(a, b) return a.price < b.price or a.price == b.price and a.tp < b.tp end)
  return out
end
-- an advertised place has an open price; everybody else keeps the figure to himself
function M.ad(q) return q.o and not q.never and (q.o.t == 'free' or q.o.t == 'own' and q.o.o.k == 'clear' or M.notice(q.cid)[q.i] ~= nil) or false end
function M.sells(q) return q.o ~= nil and q.gone == 0 and (q.deal.a ~= nil or M.ad(q)) end
-- what the place is really worth
function M.worth(q)
  local o, cid, i = q.o, q.cid, q.i
  local h = M.notice(cid)[i]
  if type(h) == 'table' then return h.price end
  if o.t == 'obj' then return V.Power.buyPrice(cid, i) end
  local n = Town.landPrice(cid, i)
  if n then return max(10, round(n * (o.t == 'house' and 1.6 or 1))) end
  local land = (V.Items.homePrice(W.Cities()[cid]) or 400) * (i <= 36 and 1.25 or 1)
  return max(10, round(land * (o.t == 'bank' and 3 or o.t == 'club' and 1.6 or o.t == 'church' and 1.4 or o.t == 'own' and (o.o.k == 'clear' and 0.045 or 0.7) or 0.3)))
end
function M.price(q) return q.deal.a or M.worth(q) end
-- the sum below which the owner only laughs. It is never shown
function M.least(q)
  local k = M.ad(q) and 1 or q.town and 1.5 or ({ 1.35, 1.8, 1.1, 1.15 })[q.tm]
  k = k * (1 - (V.Odds.s(5) - 5) * 0.03) * (1 - clamp(V.Odds.fame(q.cid), -60, 60) / 600) * (1 - Social.findTrust(q.cid, q.name) / 450) * (1 - (q.deal.m or 0) / 100) * (V.Odds.has('trade') and 0.9 or 1)
  return max(3, round(M.worth(q) * k * (({ 0.55, 0.3 })[q.deal.f or 0] or 1)))
end
local function agree(q, n) keep(q); q.deal.a = n; q.s.no = nil end
local function refuse(q, days) if q.key then keep(q).no = now() + days end end -- a journalist has no door to shut
local function shut(q)
  if (q.gone or 0) > 0 then V.err = L('Здесь пока никого. Новый человек приедет через дней: ', 'Nobody is here yet. A new person comes in days: ') .. q.gone .. '.'; return true end
  if (q.s.no or 0) > now() then V.err = L('Дверь закрыта. Попробуйте через дней: ', 'The door is closed. Try again in days: ') .. q.s.no - now() .. '.'; return true end
  if q.never then M.line = q.o.t == 'hall' and L('«Ратушу? А я где сидеть буду? На вокзале? Вокзал тоже не продаётся».', '"The Town Hall? And where shall I sit? At the station? That is not for sale either."') or L('«Это не город и не я. Это государство, а оно ничего не продаёт, только теряет».', '"That is not the town and not me. It is the state, and the state never sells, it only loses."'); return true end
end
-- the hero names a sum; the owner answers by how far it is from the hidden one
function M.bid(q, n)
  if shut(q) then return false end
  if V.person.cash < n then V.err = L('У вас нет таких денег.', 'You do not have that much.'); return false end
  if not Week.spend(20) then return false end
  return App.tx(function()
    local need = M.least(q); local r = n / need
    if r >= 1 then
      agree(q, n); V.Odds.xp(8); M.line = r >= 1.6 and L('Рука протянулась раньше, чем вы договорили. «Согласен. Сегодня. Сейчас». Кажется, можно было дешевле.', 'The hand was out before you finished. "Agreed. Today. Now." It seems it could have been cheaper.')
        or q.town and L('«Совет не будет против. Я и есть совет». Продаёт за ', '"The council will not mind. I am the council." Will sell for ') .. V.dollars(n) .. '.' or L('Долгое молчание, вздох. «Ладно. Продам за ', 'A long silence, a sigh. "All right. I will sell for ') .. V.dollars(n) .. L('».', '."')
      return true
    end
    q.deal.t = (q.deal.t or 0) + 1; keep(q)
    local left = (V.Odds.s(5) >= 7 and 4 or 3) - q.deal.t
    if r < 0.4 then left = left - 1; q.deal.t = q.deal.t + 1 end
    M.line = r < 0.4 and L('Громкий смех. «За это я продам вам ручку от двери. Одну».', 'Loud laughter. "For that I will sell you the door handle. One."') or r < 0.75 and L('«Мало. Вы торгуетесь или здороваетесь?»', '"Too little. Are you bargaining or saying hello?"') or L('Рука потянулась к перу и остановилась. «Почти. Ещё немного».', 'The hand reached for the pen and stopped. "Almost. A little more."')
    if left <= 0 then q.deal.t = 0; refuse(q, 10); M.line = M.line .. L(' Разговор окончен на десять дней.', ' The talk is over for ten days.') else M.line = M.line .. L(' Можно назвать ещё раз: ', ' You may name another sum, times: ') .. left .. '.' end
    return true
  end)
end
-- an honest talk: the hidden sum goes down
function M.coaxOdds(q) return V.Odds.talk(q.cid, ({ 35, 18, 55, 45 })[q.tm] - (q.town and 5 or 0), Social.findTrust(q.cid, q.name)) end
function M.coax(q)
  if shut(q) then return false end
  if q.deal.day == now() then V.err = L('Сегодня уже уговаривали. Завтра.', 'You have already tried today. Tomorrow.'); return false end
  if (q.deal.m or 0) >= 45 then V.err = L('Уступать больше некуда. Назовите сумму.', 'There is nothing more to give. Name a sum.'); return false end
  if not Week.spend(60) then return false end
  return App.tx(function()
    q.deal.day = now(); keep(q)
    if V.Odds.hit(M.coaxOdds(q)) then q.deal.m = min(45, (q.deal.m or 0) + 15); V.Odds.grow(5, 2); V.Odds.xp(4); M.line = q.town and L('«Городу и правда нужен хозяин, который метёт двор». Теперь на цену посмотрят мягче.', '"The town does need an owner who sweeps the yard." The price will be looked at more kindly.') or L('«Знаете, а мне одному тут и правда тяжело». Теперь согласится и на меньшие деньги.', '"You know, it is hard for me here alone." Now a smaller sum will do.')
    else M.line = ({ L('«Красиво говорите. Я прямо слышу, как дорожает».', '"You speak well. I can hear the price going up."'), L('«Здесь дед умер, отец родился, а я обедаю. Нет».', '"My grandfather died here, my father was born here and I am having dinner. No."'), L('«Простите. Я к этим стенам привык больше, чем к людям».', '"Forgive me. I am used to these walls more than to people."'), L('«Мне надо посоветоваться с мамой». Мама сказала нет.', '"I must ask my mother." Mother said no.') })[q.tm]; if dice(4) == 1 then refuse(q, 5) end end
    return true
  end)
end
local function crime(q, name, fine, days, c)
  V.Politics.addFame(q.cid, -3)
  if V.Odds.hit((V.Odds.caught(q.cid, c))) then EduLaw.openCase(q.cid, name, fine, days, 4); return true end
end
local function heat(q, n) local s = V.Street.get(); local l = W.Cities()[q.cid].country; s.heat[l] = clamp((s.heat[l] or 0) + n, 0, 100) end
-- hard: 1 words, 2 the gang at the door
function M.pressOdds(q, hard) return V.Odds.scare(q.cid, 22 + (hard == 2 and 25 or 0) + ({ 0, -18, 5, 30 })[q.tm] - (q.town and 12 or 0)) end
function M.press(q, hard)
  local st = V.Street.get()
  if shut(q) then return false end
  if hard == 2 and #st.gang == 0 then V.err = L('Посылать некого: банды у вас нет.', 'Nobody to send: you have no gang.'); return false end
  if (q.deal.f or 0) >= hard then V.err = L('Здесь вас уже боятся. Назовите сумму.', 'You are already feared here. Name a sum.'); return false end
  if not Week.spend(60) then return false end
  return App.tx(function()
    heat(q, hard * 6 + (q.town and 10 or 0)); Social.bond(q, -40)
    if V.Odds.hit((M.pressOdds(q, hard))) then q.deal.a = nil; q.deal.f = hard; keep(q); V.Odds.xp(5); st.rep = min(100, st.rep + 1); V.Politics.addFame(q.cid, -2)
      M.line = hard == 2 and L('Утром на крыльце лежали цветы и кирпич. «Я всё понимаю. Назовите вашу цену».', 'In the morning flowers and a brick lay on the steps. "I understand everything. Name your price."') or L('Газету складывали долго, руки дрожали. «Хорошо. Назовите вашу цену».', 'The paper was folded for a long time, with shaking hands. "Very well. Name your price."')
    else refuse(q, 30); local court = crime(q, L('Угрозы и вымогательство', 'Threats and extortion'), 60, 12 + hard * 6, 26 + (q.town and 15 or 0))
      M.line = V.Odds.fame(q.cid) >= 25 and L('«Вы? Да вас вся улица знает, вы кошек снимаете с крыш. Идите домой».', '"You? The whole street knows you, you take cats down from roofs. Go home."') or q.tm == 2 and L('Со стены сняли ружьё и попросили повторить громче.', 'A gun was taken from the wall and you were asked to say it louder.') or L('«Вон». Дверь закрылась, за ней щёлкнул телефон.', '"Out." The door closed, and behind it a telephone clicked.')
      if court then M.line = M.line .. L(' Будет суд.', ' There will be a trial.') end end
    return true
  end)
end
function M.kill(q, what)
  local st, p = V.Street.get(), V.person
  if (q.gone or 0) > 0 then return shut(q) and false end
  if p.energy < 30 then V.err = L('Нет сил на такое дело.', 'No strength for such a job.'); return false end
  if not Week.spend(180) then return false end
  return App.tx(function()
    p.energy = p.energy - 26; heat(q, q.town and 50 or 35)
    if not V.Odds.hit((V.Odds.sneak(q.town and 68 or 80))) then p.health = max(4, p.health - 30); M.line = L('В доме не спали. Вы ушли через окно, и не через открытое.', 'The house was awake. You left through the window, and not an open one.'); refuse(q, 60); crime(q, L('Покушение', 'Attempted murder'), 120, 50, 45); return true end
    st.kills = st.kills + 1; st.rep = min(100, st.rep + 8); st.ghost = now() + 8 + dice(20)
    p.stress = clamp(p.stress + 35, 0, 100); p.mood = clamp((p.mood or 60) - 30, 0, 100)
    if V.Under then V.Under.deadNpcs[q.name] = true end; M.bury(q.name)
    for k = #Know.contacts, 1, -1 do if Know.contacts[k].name == q.name and Know.contacts[k].cid == q.cid then table.remove(Know.contacts, k) end end
    local court = crime(q, L('Убийство', 'Murder'), 200, 100, q.town and 42 or 30)
    V.Politics.addFame(q.cid, court and -35 or -8)
    if what == 'j' then local j = S.j[q.cid] or {}; S.j[q.cid] = { g = (j.g or 0) + 1, r = -30, v = now() + 7 }
    elseif q.town then V.Power.unseat(q.cid); S.v[q.cid] = now() + 7; for k in pairs(S.o) do if k:find('^' .. q.cid .. ':t') or k == q.key then S.o[k] = nil end end
    else S.o[q.key] = { g = (q.s.g or 0) + 1, v = now() + 7 } end
    if V.Past then V.Past.add(q.name .. L(': смерть, о которой вы знаете больше всех.', ': a death you know more about than anybody.'), true) end
    V.log(L('Газета','The paper'), L('Смерть в городе: ', 'A death in the town: ') .. q.name .. '.')
    M.line = (what == 'j' and L('Газета вышла с пустой колонкой. Через неделю приедет другой журналист, и он читал.', 'The paper came out with an empty column. Another journalist comes in a week, and he has read it.') or q.town and L('Флаг приспустили, оркестр играл мимо. Через неделю в ратуше будет новый мэр.', 'The flag was lowered and the band played out of tune. In a week the Town Hall will have a new mayor.') or L('На похоронах был весь квартал. Через неделю приедет наследник, он вас не знает. Пока.', 'The whole street came to the funeral. In a week an heir will come. He does not know you. Yet.')) .. (court and L(' Вас видели. Будет суд.', ' You were seen. There will be a trial.') or '')
    return true
  end)
end
-- run = keep the business working, otherwise only the walls
function M.buy(q, run)
  local p, n, cid = V.person, M.price(q), q.cid
  if p.cash < n then V.err = L('Не хватает ', 'You are short of ') .. V.dollars(n - p.cash) .. '.'; return false end
  return App.tx(function()
    local ok
    if run then ok = V.Biz.acquireExisting(cid, q.o.k, q.o.u, n) else p.cash = p.cash - n; ok = V.Power.take(cid, q.i, n) end
    if not ok then return false end
    if q.town then local _, tr = V.Politics.ensureCityGov(cid); V.Politics.treasury[cid] = (tr or 0) + n; if q.o.t ~= 'free' and q.o.t ~= 'own' and not Town.LAND[q.o.t] then V.Politics.addFame(cid, -6) end end
    S.o[q.dealKey] = nil; V.Town.touch(); Town.settle(cid)
    V.log(L('Покупка','Purchase'), q.name .. L(': продано вам за ', ': sold to you for ') .. V.dollars(n) .. '.'); V.screen = 'town'; return true
  end)
end
function M.go(cid, i) M.at, M.line, M.sum = { cid, i }, nil, nil; V.screen = 'owner' end

local HI = { {'«Опять покупатель? Садитесь. Считать будем вслух».','"Another buyer? Sit down. We shall count aloud."'}, {'«Если вы насчёт продажи, то до свидания. Если насчёт чая, то здравствуйте».','"If it is about selling, goodbye. If it is about tea, good day."'}, {'«Заходите. Осторожно, кошка».','"Come in. Mind the cat."'}, {'«Вы от кого? Ни от кого? Это ещё страшнее».','"Who sent you? Nobody? That is even worse."'} }
local function buttons(list) for k, b in ipairs(list) do if b then V.btn(8 + (k - 1) % 2 * 236, 420 + fl((k - 1) / 2) * 62, 228, 56, b[1], b[2]) end end end
local function head(q, sub, text)
  V.header(q.name, sub)
  V.card(8, 72, 116, 132); V.Face.who(11, 79, 1.1, q, q.s and q.s.f and 2 or nil)
  V.bold(136, 80, q.age .. L(' лет', ' years old'), 330, 19); V.text(136, 108, q.trait, 330, 17)
  V.text(136, 134, L('Доверие ', 'Trust ') .. (q.r or Social.findTrust(q.cid, q.name)) .. L(' из 100', ' of 100'), 330, 17)
  V.wrap(M.line or text, 220, 444, 26, 5)
end
local function killAsk(q, what) return function() V.confirm(L('Пойти на убийство?', 'Go for a killing?'), q.name .. L('. Полиция будет искать, а ночью придут сны.', '. The police will search, and at night there will be dreams.'), function() M.kill(q, what) end, L('Идти', 'Go')) end end
-- what the hero thinks the place costs; a simple soul knows nothing
local function hint(q)
  local a, b = V.Odds.guess(M.worth(q), q.cid * 41 + q.i)
  return a and L('По-вашему, место стоит ', 'You would say it is worth ') .. V.dollars(a) .. L('–', ' to ') .. V.dollars(b) .. '.' or L('Настоящей цены вы не знаете: мало читали.', 'You do not know the real price: too few books read.')
end
local function current()
  local q = M.at and M.of(M.at[1], M.at[2])
  if not q or W.S(V.hero) ~= q.cid then V.screen = W.S(V.hero) and 'town' or 'map'; return end
  return q
end
local function draw()
  local q = current(); if not q then return end
  local what = Town.nameOf(q.cid, q.i)
  if q.gone > 0 then
    V.header(what, q.role)
    V.wrap(M.line or (q.town and L('Кабинет мэра пуст, на столе чай с плёнкой. Новый мэр вступит в должность через дней: ', 'The mayor\'s office is empty, with cold tea on the desk. A new mayor takes office in days: ') or L('Ставни закрыты, на двери венок. Наследник приедет через дней: ', 'The shutters are closed and a wreath hangs on the door. The heir comes in days: ')) .. q.gone .. '.', 90, 444, 28)
    V.btn(8, 560, 464, 68, L('Вернуться к плану', 'Back to the plan'), function() V.screen = 'town' end); V.bottom(function() V.screen = 'town' end); return
  end
  head(q, q.role .. ' · ' .. what, q.town and L('«Участок? У города всё можно попросить. Вежливо, письменно или с конвертом».', '"A plot? One may ask the town for anything. Politely, in writing or with an envelope."') or T(HI[q.tm]))
  local ad, deal = M.ad(q), q.deal.a
  V.bold(16, 340, deal and L('Договорились: продаёт вам за ', 'Agreed: will sell to you for ') .. V.dollars(deal) or ad and L('Продаётся по объявлению: ', 'Advertised for sale: ') .. V.dollars(M.price(q)) or q.deal.f and L('Напуган и ждёт вашу цену', 'Frightened, waits for your price') or (q.deal.m or 0) > 0 and L('Готов слушать про цену', 'Ready to hear a price') or L('Объявления не давал, но спросить можно', 'No notice was put up, but you may ask'), 448, 19)
  V.text(16, 394, V.Odds.fameWord(q.cid) .. L(': уговоры ', ': persuading ') .. M.coaxOdds(q) .. L(' из 100, угроза ', ' of 100, a threat ') .. M.pressOdds(q, 1), 448, 16)
  local run = q.o.t == 'obj' and (q.o.k == 13 or q.o.k == 19) and q.o.open
  local list = {}
  local function add(a, b, fn) list[#list + 1] = { L(a, b), fn } end
  if deal or ad then
    if run then add('Купить и вести дело', 'Buy and run it', function() M.buy(q, run) end); add('Купить только стены', 'Buy the walls only', function() M.buy(q) end) else add('Купить за эту цену', 'Buy at this price', function() M.buy(q) end) end
  end
  if not deal then add('Назвать свою цену', 'Name your price', function() M.sum, M.line = M.sum or max(5, fl(min(V.person.cash, (V.Odds.guess(M.worth(q), q.cid * 41 + q.i)) or 50) / 5) * 5), nil; V.screen = 'bid' end) end
  if not deal then add('Уговорить уступить · 1 ч', 'Talk the price down · 1 h', function() M.coax(q) end) end
  add('Просто поговорить', 'Just talk', function() Social.openTalk(q) end)
  if q.town and not deal then add('Дать взятку мэру', 'Bribe the mayor', function() if not shut(q) then V.Power.go({ k = 'plot', i = q.i }) end end) end
  if not deal and #list < 7 then add('Угрожать, чтобы продал', 'Threaten: sell it to me', function() M.press(q, 1) end) end
  if not deal and #list < 7 then add('Прислать банду', 'Send the gang', function() M.press(q, 2) end) end
  V.wrap(hint(q), 362, 444, 17, 1)
  list[#list + 1] = { L('Убить...', 'Kill...'), killAsk(q) }
  buttons(list)
  V.bottom(function() V.screen = 'town' end)
end
-- the hero names the sum
local function drawBid()
  local q = current(); if not q then return end
  if q.gone > 0 or q.deal.a then V.screen = 'owner'; return end
  local p = V.person
  head(q, L('Покупка: ', 'Buying: ') .. Town.nameOf(q.cid, q.i), L('Сколько вы готовы заплатить за это место? Слишком маленькая сумма обидит, после трёх отказов разговор закончится.', 'How much will you pay for this place? Too small a sum offends, and after three refusals the talk is over.'))
  V.wrap(hint(q), 332, 444, 22, 2)
  M.sum = clamp(M.sum or 50, 1, max(1, p.cash))
  V.box(8, 384, 464, 60); V.bold(16, 398, V.dollars(M.sum), 448, 30, true)
  local k = p.cash >= 15000 and 100 or p.cash >= 1500 and 10 or 1
  for j = 0, 2 do local n = k * 10 ^ j // 1
    n = fl(n)
    V.btn(8 + j * 156, 452, 152, 56, '+' .. n, function() M.sum = M.sum + n end)
    V.btn(8 + j * 156, 512, 152, 56, '-' .. n, function() M.sum = max(1, M.sum - n) end)
  end
  V.text(16, 574, L('У вас ', 'You have ') .. V.dollars(p.cash), 448, 17, true)
  V.btn(8, 600, 464, 68, L('Предложить ', 'Offer ') .. V.dollars(M.sum) .. L(' за это место', ' for this place'), function() if M.bid(q, M.sum) ~= nil then V.screen = 'owner' end end)
  V.bottom(function() V.screen = 'owner' end)
end

-- ---------------------------------------------------------------- notices: one list for the plan and the paper
local function drawAds()
  local cid = W.S(V.hero); local t = cid and W.Cities()[cid]
  if not t or t.ghost then V.screen = 'map'; return end
  V.header(L('Объявления', 'Notices'), W.title(t) .. L(' · на плане то же самое', ' · the plan shows the same'))
  local list, plan = {}, Town.plan(cid)
  local used, biz = M.notice(cid)
  for i, h in pairs(used) do if h ~= true then list[#list + 1] = { i, T(h.h[1]), V.dollars(h.price) } end end
  for _, i in ipairs(biz) do local q = M.of(cid, i); list[#list + 1] = { i, Town.nameOf(cid, i), q and V.dollars(M.price(q)) or '' } end
  for i = 1, plan.n do if plan[i].t == 'free' then local q = M.of(cid, i); list[#list + 1] = { i, L('Участок под стройку', 'A plot to build on'), V.dollars(q and M.price(q) or Town.landPrice(cid, i) or 0) } end end
  table.sort(list, function(a, b) return a[1] < b[1] end)
  if #list == 0 then V.wrap(L('Сегодня никто ничего не продаёт. Поговорите с хозяевами на плане города.', 'Nobody sells today. Talk to the owners on the town plan.'), 90, 444, 26) end
  local a, b = V.pager(628, #list, 9)
  for k = a, b do local e = list[k]; local y = 76 + (k - a) * 60
    V.card(8, y, 464, 55, function() Town.show(cid, e[1]) end); V.bold(20, y + 7, e[2], 330, 18); V.text(20, y + 31, L('план, район ', 'plan, district ') .. fl((e[1] - 1) / 36) + 1, 300, 15); V.bold(356, y + 16, e[3], 106, 19) end
  V.bottom(V.back)
end

-- ---------------------------------------------------------------- the journalist
function M.reporter(cid)
  local t = W.Cities()[cid]
  if not t or t.ghost or t.class < 2 then return nil end
  local j = S.j[cid] or { g = 0, r = 0 }
  if (j.v or 0) > now() then return nil end
  local q = person(cid, 3000, j.g or 0); q.s, q.j, q.craftId, q.slot = {}, j, 15, 60
  q.r = clamp(50 + fl(j.r / 2), 0, 100); q.honest = q.tm == 2 or q.tm == 3
  q.role, q.place, q.trait = L('журналист', 'journalist'), L('Редакция', 'The editors'), q.honest and L('пишет, что видит','writes what is seen') or L('пишет, что закажут','writes what is ordered')
  return q
end
local PRO = { {'«{n}: человек, который вернул зонт»','"{n}: the one who returned the umbrella"'}, {'«Город держится на таких, как {n}»','"The town rests on people like {n}"'}, {'«{n} кормит голубей и, кажется, нас всех»','"{n} feeds the pigeons and, it seems, all of us"'}, {'«Интервью с {n}: о хлебе, совести и погоде»','"{n} on bread, conscience and the weather"'} }
local CON = { {'«Откуда деньги, {n}?»','"Where is the money from, {n}?"'}, {'«{n} и тень на заборе»','"{n} and the shadow on the fence"'}, {'«Семь вопросов, на которые {n} не ответит»','"Seven questions {n} will not answer"'}, {'«Вчера {n} не поздоровался с памятником»','"{n} did not greet the monument yesterday"'} }
local function article(cid, j, good)
  local p = V.person
  local s = T((good and PRO or CON)[dice(4)]):gsub('{n}', p.name)
  V.Politics.addFame(cid, good and 4 or -4)
  if not good then
    if V.Politics.mayorCid == cid then V.Politics.changeApproval(cid, -3) end
    if V.Street.get().rep >= 20 then local h = V.Street.get().heat; local l = W.Cities()[cid].country; h[l] = min(100, (h[l] or 0) + 8) end
  end
  for _, h in ipairs(V.Serv.list()) do if h.c == cid then h.r = clamp(h.r + (good and 4 or -4), 5, 100) end end
  V.log(L('Газета','The paper'), s .. (good and L('. Известность +4.', '. Fame +4.') or L('. Известность -4.', '. Fame -4.')))
  S.last = { d = now(), s = s }
  return s
end
local function drawPress()
  local cid, p = W.S(V.hero), V.person; local q = cid and M.reporter(cid)
  if not q then V.screen = cid and 'place' or 'map'; return end
  local j = q.j
  local function save() S.j[cid] = j end
  head(q, L('журналист городской газеты', 'journalist of the town paper'), j.r >= 25 and L('«А, герой моей рубрики! Чай горячий, новости тоже».', '"Ah, the hero of my column! The tea is hot, so is the news."') or j.r <= -25 and L('«Вы? Сами пришли? Подождите, я возьму блокнот».', '"You? Here by yourself? Wait, let me take my notebook."') or L('«Садитесь на стопку газет. Нет, на вчерашнюю».', '"Sit down on that pile of papers. No, on yesterday\'s."'))
  V.text(16, 364, (j.hush or 0) > now() and L('Молчит и о вас не пишет.', 'Silent: writes nothing about you.') or (j.paid or 0) > now() and L('Куплен: пишет хорошее.', 'Bought: writes good things.') or j.r >= 25 and L('Пишет о вас с теплом.', 'Writes of you warmly.') or j.r <= -25 and L('Копает под вас.', 'Digs for dirt on you.') or L('Присматривается.', 'Is watching you.'), 448, 18)
  V.text(16, 390, L('Статья меняет известность, доход и интерес полиции.', 'A word in the paper changes fame, income and police attention.'), 448, 15)
  local function act(mins, fn) return function() if j.day == now() then V.err = L('На сегодня разговоров хватит.', 'Enough talk for today.'); return end; if Week.spend(mins) then App.tx(function() j.day = now(); fn(); save(); return true end) end end end
  local pay = 25 + W.Cities()[cid].class * 20
  buttons({
    { L('Выпить чаю · 1 ч', 'Have tea · 1 h'), act(60, function() local n = 5 + dice(5); j.r = min(100, j.r + n); M.line = L('Говорили о запятых. Расстались почти друзьями.', 'You talked of commas and parted almost friends.') end) },
    { L('Поговорить', 'Talk'), function() Social.openTalk(q) end },
    { L('Дать интервью', 'Give an interview'), function() if now() - (j.int or -99) < 30 then V.err = L('Интервью дают раз в месяц.', 'One interview a month.'); return end; act(90, function() j.int = now(); M.line = L('Завтра выйдет: ', 'Tomorrow in print: ') .. article(cid, j, j.r > -25) end)() end },
    { L('Подкупить · ', 'Bribe · ') .. V.dollars(pay), function() if p.cash < pay then V.err = L('Не хватает денег.', 'Not enough money.'); return end; act(60, function()
      if q.honest then j.r = max(-100, j.r - 35); M.line = L('Конверт сфотографировали и вернули. ', 'The envelope was photographed and returned. ') .. article(cid, j, false) else p.cash = p.cash - pay; j.paid = now() + 120; j.r = max(j.r, 20); M.line = L('Конверт лёг в ящик с рукописями. Ящик закрылся сам.', 'The envelope went into the drawer with manuscripts. The drawer closed by itself.') end end)() end },
    { L('Запугать', 'Frighten'), act(60, function() if V.Odds.hit((V.Odds.scare(cid, 20 + (q.tm == 4 and 30 or 0)))) then j.hush = now() + 180; j.r = min(j.r, -20); M.line = L('Колонка полгода будет о погоде.', 'For half a year the column will be about the weather.') else j.r = max(-100, j.r - 40); M.line = L('Угрозу напечатали. С ошибкой в вашей фамилии, нарочно. ', 'The threat was printed. With your name misspelt, on purpose. ') .. article(cid, j, false) end end) },
    { L('Убрать...', 'Remove...'), function() S.j[cid] = j; killAsk(q, 'j')() end } })
  V.bottom(V.back)
end
local function week(p)
  for k, s in pairs(S.o) do if not s.g and not s.a and not s.f and not s.m and (s.no or 0) < now() then S.o[k] = nil end end
  for k, d in pairs(S.gone) do if d < now() - 1 then S.gone[k] = nil end end
  for k, d in pairs(S.v) do if d <= now() then S.v[k] = nil; if k == W.S(V.hero) then V.log(L('Мэрия','Town Hall'), L('В ратуше новый мэр: ', 'The Town Hall has a new mayor: ') .. Civic.mayor(W.Cities()[k]) .. '.') end end end
  local cid = W.S(V.hero); local q = cid and p.alive and M.reporter(cid)
  if not q then return end
  local j = q.j
  if Social.findTrust(cid, q.name) >= 55 and j.r < 25 then j.r = 25; S.j[cid] = j end -- a friend does not dig
  -- crimes and a dirty office do not stay unseen
  if V.Street.get().rep >= 25 and dice(3) == 1 then j.r = max(-100, j.r - 3); S.j[cid] = j end
  if j.r ~= 0 and (j.hush or 0) < now() and dice(6) == 1 then
    if (j.paid or 0) > now() or j.r >= 25 then article(cid, j, true) elseif j.r <= -25 then article(cid, j, false) end end
end
function M.news() if S.last and now() - S.last.d < 7 then return L('Газета: ', 'The paper: ') .. S.last.s end end
App.reg('owner', {
  reset = function() S = blank(); M.at, M.sum, M.line = nil, nil, nil end, week_end = week,
  extra = function() return S end, setExtra = function(x) S = blank(); for k, v in pairs(x or {}) do S[k] = v end end,
  deal_cards = function(cards)
    local cid = W.S(V.hero); local t = cid and W.Cities()[cid]; if not t or t.ghost then return end
    cards[#cards + 1] = { L('Объявления: дома, дела, земля', 'Notices: houses, firms, land'), V.go('ads') }
    local q = M.reporter(cid); if q then cards[#cards + 1] = { L('Журналист: ', 'Journalist: ') .. q.name, function() M.line = nil; V.screen = 'press_man' end } end
  end,
  screens = { owner = draw, bid = drawBid, ads = drawAds, press_man = drawPress },
})
