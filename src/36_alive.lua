-- 36_alive.lua: towns change by themselves: houses are repaired or left empty, monuments and squares appear and make way for flats, plants and offices
local V = App.V
local min, max, clamp = App.math.min, App.math.max, App.math.clamp
local L, roll = V.L, V.roll
local W, Civic, Town, Works, Scene = V.World, V.Civic, V.Town, V.Works, V.Scene
local dice = Scene.dice
local function T(v) return L(v[1], v[2]) end
local function now() return V.elapsed or 0 end
local A = { log = {} }
local M = {}
V.Alive = M
local MON = { {'Памятник коту с вокзала','A monument to the station cat'}, {'Памятник неизвестному дворнику','A monument to the unknown street sweeper'}, {'Бронзовый всадник без коня','A bronze rider without a horse'}, {'Памятник первому трамваю','A monument to the first tram'},
  {'Девушка с зонтом','A girl with an umbrella'}, {'Памятник букве «Ё»','A monument to the letter Yo'}, {'Гранитный хлеб','The granite loaf'}, {'Памятник тем, кто ждёт','A monument to those who wait'} }
function M.monument(n) return T(MON[(n - 1) % #MON + 1]) end
local NEW = { flat = {'многоквартирный дом','a block of flats'}, bc = {'бизнес-центр','a business centre'}, ['13'] = {'новый завод','a new plant'}, sq = {'сквер','a square'}, ['9'] = {'памятник','a monument'} }
local SHUT = { [13] = {'завод','a plant'}, [19] = {'магазин','a shop'}, [20] = {'контора','an office'} }

local function rec(cid) local r = Town.own[cid]; if not r then r = {}; Town.own[cid] = r end; return r end
local function pick(cid, fit)
  local plan = Town.plan(cid); local list = {}
  for i = 1, plan.n do if fit(plan[i], i) then list[#list + 1] = i end end
  if #list > 0 then local i = list[dice(#list)]; return i, plan[i] end
end
local function say(cid, s)
  table.insert(A.log, 1, { c = cid, d = now(), s = s }); A.log[13] = nil
  if cid == W.S(V.hero) then V.log(L('Город','The town'), s) end
end
local function build(cid, i, key)
  local mn = key == '9' and dice(#MON) or nil
  rec(cid)[i] = { k = 'm', s = key, w = ({ ['9'] = 6, sq = 5, flat = 14, bc = 20 })[key] or 16, ci = 1, mn = mn }
  return mn and M.monument(mn) or T(NEW[key])
end
local function green(o) return o.t == 'park' or o.t == 'own' and o.o.k == 'm' and not o.o.w and (o.o.s == 'park' or o.o.s == 'sq' or o.o.s == '9') or o.t == 'obj' and o.k == 9 and o.u > 1 end
local function bare(o) return o.t == 'free' or o.t == 'ruin' or o.t == 'field' or o.t == 'wood' or o.t == 'own' and o.o.k == 'clear' end
local function wish(cid)
  local c = W.Cities()[cid].class
  local l = { 'flat' }
  if c >= 2 then l[2] = '13' end
  if c >= 3 and V.year >= 1925 then l[#l + 1] = 'bc'; l[#l + 1] = 'bc' end
  return l[dice(#l)]
end
-- the green place goes, something tall comes
function M.replace(cid, i, key)
  local o = Town.plan(cid)[i]
  if not o or not green(o) then return end
  local was = V.lower(Town.nameOf(cid, i))
  Works.drop(cid, o); local s = build(cid, i, key)
  say(cid, L('Снесли: ', 'Pulled down: ') .. was .. L('. На этом месте будет ', '. In its place comes ') .. s .. '.')
  Town.touch(); Civic.refresh()
end
local ACT = {}
function ACT.fix(cid)
  local i, o = pick(cid, function(o) return o.t == 'house' and (o.c or 5) <= 6 end); if not i then return end
  rec(cid)[i] = { k = 'alt', tt = 'house', cc = min(10, (o.c or 5) + 3) }
  return L('Старый дом отремонтировали. Жильцы ищут свои окна.', 'An old house was repaired. The tenants look for their windows.')
end
function ACT.new(cid) local i = pick(cid, bare); if i then return L('Начали строить: ', 'Work began: ') .. build(cid, i, wish(cid)) .. '.' end end
function ACT.mon(cid) local i = pick(cid, bare); if i then return L('Будет открыт: ', 'Soon to open: ') .. build(cid, i, dice(2) == 1 and '9' or 'sq') .. '.' end end
function ACT.open(cid)
  for k, d in pairs(Works.gone[cid] or {}) do local n = tonumber(k:match('^(%d+):'))
    if d ~= 'x' and SHUT[n] then Works.gone[cid][k] = nil; return L('Снова открыт: ', 'Open again: ') .. T(SHUT[n]) .. '.' end end
end
function ACT.green(cid)
  local i, o = pick(cid, green); if not i then return end
  local key = wish(cid)
  if cid == W.S(V.hero) and not V.noEvents and not Scene.q[1] and not (V.jailed and V.jailed()) then Scene.push('al_green', { c = cid, i = i, k = key, m = T(NEW[key]), n = Town.nameOf(cid, i) }); return end
  M.replace(cid, i, key)
end
function ACT.void(cid)
  local i = pick(cid, function(o) return o.t == 'house' and (o.c or 5) <= 7 end); if not i then return end
  rec(cid)[i] = { k = 'alt', tt = 'ruin' }
  return L('Ещё один дом опустел. В окнах доски, на крыльце кошка.', 'One more house stands empty. Boards in the windows, a cat on the steps.')
end
function ACT.worn(cid)
  local i, o = pick(cid, function(o) return o.t == 'house' and (o.c or 5) >= 4 end); if not i then return end
  rec(cid)[i] = { k = 'alt', tt = 'house', cc = max(1, (o.c or 5) - 2) }
end
function ACT.shut(cid)
  local i, o = pick(cid, function(o) return o.t == 'obj' and o.open and SHUT[o.k] and o.u > 1 end); if not i then return end
  Works.gone[cid] = Works.gone[cid] or {}; Works.gone[cid][o.k .. ':' .. o.u] = now()
  return L('Заброшен: ', 'Abandoned: ') .. T(SHUT[o.k]) .. L('. Сторож остался, по привычке.', '. The watchman stayed, out of habit.')
end
function ACT.lose(cid)
  local i, o = pick(cid, function(o) return o.t == 'own' and o.o.k == 'm' and o.o.ci and not o.o.w and (o.o.s == '9' or o.o.s == 'sq') end); if not i then return end
  local s = V.lower(Town.nameOf(cid, i)); rec(cid)[i] = { k = 'clear' }
  return L('Разобрали на камень: ', 'Taken apart for stone: ') .. s .. '.'
end
local GOOD, BAD = { 'fix', 'fix', 'new', 'new', 'mon', 'open', 'green' }, { 'void', 'shut', 'worn', 'worn', 'lose' }
function M.change(cid, what)
  local t = W.Cities()[cid]
  if not t or t.ghost then return end
  local id = Civic.econState(t).id
  local n = 0; for _, o in pairs(Town.own[cid] or {}) do if o.k == 'alt' or o.ci then n = n + 1 end end
  local good = id == 'boom' or id == 'stable' and dice(3) > 1 or id == 'stagnant' and dice(4) == 1
  what = what or good and GOOD[dice(#GOOD)] or not good and BAD[dice(#BAD)]
  -- the list of changes in one town stays short enough for the memory of the reader
  if n >= 16 and what ~= 'green' and what ~= 'lose' and what ~= 'open' then return end
  if what == 'new' or what == 'mon' then -- the last plots stay for the hero
    local free, plan = 0, Town.plan(cid); for i = 1, plan.n do if bare(plan[i]) then free = free + 1 end end
    if free < 5 then return end
  end
  local s = ACT[what](cid)
  if s then say(cid, s) end
  Town.touch(); if what == 'shut' or what == 'open' then Civic.refresh() end
  return s
end
function M.news() local e = A.log[1]; if e and now() - e.d < 7 then return W.title(W.Cities()[e.c]) .. ': ' .. e.s end end
function M.last(cid) for _, e in ipairs(A.log) do if e.c == cid then return e.s end end end
local function raze(a) M.replace(a.c, a.i, a.k) end
Scene.add({ al_green = { t = {'Колышки на траве','Pegs in the grass'}, x = {'{n}. По траве ходят люди с рулеткой. Вместо этого здесь встанет {m}. Старушка на скамейке спрашивает, дадут ли ей досидеть.','{n}. Men with a tape measure walk the grass. Instead there will be {m}. An old woman on the bench asks if she may finish sitting.'}, o = {
  { {'Собирать подписи','Collect signatures'}, function(p, a)
    p.energy = max(0, p.energy - 16)
    if dice(100) <= 35 + p.stats[5] * 4 + min(25, V.Politics.getFame(a.c) / 3) then V.Politics.addFame(a.c, 5); p.mood = min(100, (p.mood or 60) + 10); say(a.c, L('Стройку отменили: жители отстояли зелень.', 'The works were cancelled: people saved the green.')); return L('Подписался даже тот, с рулеткой. Колышки выдернули, скамейку покрасили.', 'Even the man with the tape signed. The pegs were pulled out, the bench was painted.') end
    raze(a); return L('Подписи приняли, подшили и построили.', 'The signatures were accepted, filed and built over.') end },
  { {'Наняться на стройку','Sign on with the builders'}, function(p, a) raze(a); p.cash = p.cash + 14; p.energy = max(0, p.energy - 20); return L('Два дня работы, $14. Старушке поставили стул у забора.', 'Two days of work, $14. The old woman got a chair by the fence.') end },
  { {'Пройти мимо','Walk past'}, function(_, a) raze(a); return L('Через неделю вы не смогли вспомнить, что тут росло.', 'In a week you could not recall what had grown there.') end } } } })
App.reg('alive', {
  reset = function() A = { log = {} } end,
  week_end = function(p)
    if not p.alive then return end
    local cid, n = W.S(V.hero), #W.Cities()
    if cid and dice(3) == 1 then M.change(cid) end
    for _ = 1, 2 do local c = dice(n); if c ~= cid then M.change(c) end end
  end,
  extra = function() return A end, setExtra = function(x) A = x or {}; A.log = A.log or {} end,
})
