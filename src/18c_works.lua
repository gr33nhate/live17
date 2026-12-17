-- 18c_works.lua: contractors with their prices, terms and risks; pulling down, moving and closing town buildings;
-- the owner's own workers on a building site
local V = App.V
local fl, min, max, round, clamp = App.math.fl, App.math.min, App.math.max, App.math.round, App.math.clamp
local L, roll = V.L, V.roll
local W, Civic, Items, Town = V.World, V.Civic, V.Items, V.Town
local function T(v) return L(v[1], v[2]) end
local function now() return V.elapsed or 0 end
local function ceil(n) return -fl(-n) end
local function dice(n) return V.Scene.dice(n) end

-- gone[town]["kind:number"] = 'x' pulled down, or the day it was closed by the mayor
local S = { gone = {}, job = nil, dir = nil }
V.Works = S
local function mayorOf(cid) return V.Politics.mayorCid == cid end
local function own(cid) local r = Town.own[cid]; if not r then r = {}; Town.own[cid] = r end; return r end

-- ---------------------------------------------------------------- what a job costs
-- The work of one man for one week
function S.wage(cid) return clamp(round((Civic.meanWeeklyWage(W.Cities()[cid]) or 30) * 0.75), 14, 50) end
local MAN = { -- man-weeks to build; pulling down takes half of it
  [1] = 24, [2] = 44, [3] = 36, [4] = 18, [9] = 6, [10] = 14, [11] = 16, [12] = 22, [15] = 46, [16] = 22, [17] = 28, [18] = 14, [21] = 18, [22] = 22, [23] = 18,
  park = 10, homes = 34, social = 30, church = 40, rent = 34, home = 24, store = 10, shop = 18,
}
S.MAN = MAN
function S.razeMan(o)
  local k = o.t == 'obj' and o.k or o.t == 'own' and (o.o.k == 'm' and (tonumber(o.o.s) or o.o.s) or o.o.k == 'lot' and (o.o.bk or o.o.b) or o.o.k) or o.t
  if k == 'house' then return 8 + fl((o.c or 5) / 2) end
  return ({ wood = 3, field = 2, ruin = 5, free = 0, clear = 0 })[k] or max(4, ceil((MAN[k] or 16) / 2))
end
-- The usual price, for plans: wages, a quarter for the firm, materials or rubbish removal
function S.buildMat(cid, mw) return round(mw * S.wage(cid) * 0.4) end
function S.razeMat(cid, mw) return round(mw * S.wage(cid) * 0.1) end
-- A hospital is not a shed: what the town orders costs on the scale of the town. The price is mostly materials,
-- machines and the project; wages of the builders are the smaller part
function S.big(job) -- a hall for a plant is built by a trust, not by ten men
  if job.pay == 'city' then return nil end
  if V.Block.large(job) then return 4 end -- a house of several floors as well
  local f = job.fid and S.firm(job.fid) or not job.fid and job.a == 'build' and (job.key == 'shop' or job.key == 'store') and Town.firmNear(job.cid, job.i)
  return f and V.Biz.size(f) or 1
end
function S.k(job) return S.big(job) or V.Politics.k(job.cid) end
local function nice(n) local s = 1; while n / s >= 1000 do s = s * 10 end; return round(n / s) * s end
function S.usual(cid, job) local n = job.mw * S.wage(cid) * 1.25 + job.mat; return job.pay == 'city' and nice(n * V.Politics.k(cid)) or round(n) end

-- A job on a plot: a = build | raze | move, key = what to build, pay = 'city' or the hero
function S.plan(cid, i, a, key, pay)
  local o = Town.plan(cid)[i]
  local wg = S.wage(cid)
  local job = { cid = cid, i = i, a = a, key = key, pay = pay, mw = 0, mat = 0 }
  if a == 'raze' or a == 'move' then
    local mw = S.razeMan(o)
    if a == 'raze' then job.mw, job.mat = mw, S.razeMat(cid, mw)
    else job.mat = round(mw * wg * 1.35); job.rmw = mw end
    if o.t == 'house' and pay == 'city' then job.mat = job.mat + S.comp(cid, i) end
  end
  if a == 'build' or a == 'move' then
    local mw
    if pay == 'city' then mw = MAN[tonumber(key) or key] or 20; job.mat = job.mat + S.buildMat(cid, mw)
      if a == 'build' then local r = S.razeMan(o); mw = mw + r; if o.t == 'house' then job.mat = job.mat + S.comp(cid, i) end end
    else
      local c = Town.buildCost(cid, key, Town.firmNear(cid, i))
      mw = max(4, round(c * 0.52 / wg)); job.mat = round(c * 0.35)
    end
    job.mw = job.mw + mw
  end
  if a == 'floor' then -- one more floor on a building that goes on working
    local b = o.o
    if b.add then job.mw = max(1, ceil(b.add.mw or 1)) else local c = V.Block.floorCost(cid, b.g, b); job.mw, job.mat, job.c = max(4, round(c * 0.52 / wg)), round(c * 0.35), c end
  end
  if a == 'go' then job.mw = max(1, ceil(o.o.mw or 1)); job.mat = 0 end
  return job
end
-- Families of a pulled-down house are paid off by the town
function S.comp(cid, i) return round(min(Town.landPrice(cid, i) or 60, (Items.homePrice(W.Cities()[cid]) or 400) * 2) * 0.6) end

local CREW = {
  { { 'Артель «Рассвет»', 'The Dawn crew' }, { 'Братья Кузины', 'Kuzin brothers' }, { 'Артель «Авось»', 'Good Luck & Co' }, { 'Бригада дяди Паши', 'Uncle Pasha\'s crew' }, { 'Двое с ломом и ещё один', 'Two with a crowbar and one more' } },
  { { 'Контора Линдберга', 'Lindberg Builders' }, { 'Товарищество «Уровень»', 'Plumb Line Ltd' }, { 'Строитель Гордеев', 'Gordeyev Builders' }, { 'Контора «Кирпич»', 'Brick Office' }, { 'Мастера Вебера', 'Weber\'s men' } },
  { { 'Трест «Монолит»', 'Monolith Trust' }, { 'Компания «Колосс»', 'Colossus Company' }, { 'Дом Ван Дейка', 'House of Van Dyck' }, { 'Общество «Прогресс»', 'Progress Society' }, { 'Инженерное бюро Орлова', 'Orlov Engineers' } },
}
-- Three contractors bid for every job; new ones come every two weeks
function S.offers(job)
  local out, wg, b = {}, S.wage(job.cid), fl(now() / 14)
  local s, big = job.cid * 1000 + job.i, S.k(job)
  local own_ = S.big(job) or 1
  local mw, mat = job.mw / own_, job.mat / own_
  for k = 1, 3 do
    local function r(q, n) return roll(s + k * 7, b * 5 + 861 + q, n) end
    local n = k == 1 and 1 + r(1, 3) or k == 2 and 4 + r(1, 3) or 9 + r(1, 5)
    n = min(n, max(k + 1, ceil(mw / (k == 3 and 1.2 or 2))))
    if job.a == 'floor' then n = min(n, max(k, ceil(mw / (k == 3 and 5 or 7)))) end -- a roof has no room for a crowd
    local weeks = max(1, ceil(mw / n))
    local margin = k == 1 and 7 + r(2, 8) or k == 2 and 20 + r(2, 10) or 38 + r(2, 17)
    local price = round(n * weeks * wg * (k == 1 and 0.9 or k == 3 and 1.15 or 1) * (1 + margin / 100) + mat)
    if big > 1 then price = nice(price * big) end
    out[k] = { name = CREW[k][r(3, 5)], n = n, pace = n * own_, men = job.pay == 'city' and round(n * max(1, big / 12)) or round(n * max(1, big / 2)), weeks = weeks, price = price, first = ceil(price * 0.4), k = k,
      late = k == 1 and 48 + r(4, 17) or k == 2 and 22 + r(4, 13) or 5 + r(4, 8),
      scam = k == 1 and 1 + r(5, 2) or k == 2 and 1 or 0,
      early = k == 1 and 0 or k == 2 and 8 + r(6, 7) or 32 + r(6, 16) }
  end
  return out
end

-- ---------------------------------------------------------------- money
local function purse(o, cid)
  if o.py == 'c' then local _, tr = V.Politics.ensureCityGov(cid); return tr end
  local f = S.firm(o.f)
  return V.person.cash + (f and max(0, f.cash) or 0)
end
local function pay(o, cid, n)
  if o.py == 'c' then V.Politics.treasury[cid] = V.Politics.treasury[cid] - n
  else local f = S.firm(o.f); if f then V.Biz.payFrom(f, n) else V.person.cash = V.person.cash - n end end
end
function S.firm(id) for n, f in ipairs(V.Biz and V.Biz.firms or {}) do if f.id == id then return f, n end end end

-- ---------------------------------------------------------------- own workers: taken off the machines for as long as it takes
function S.away(f)
  local n = 0
  for _, o in pairs(Town.own[f.cid] or {}) do if o.w and o.cw and o.cw.f == f.id then n = n + o.cw.n end end
  if f.b and f.b.cw then n = n + f.b.cw.n end
  return min(n, f.workers or 0)
end
function S.hands(cid) -- the firm with the most free workers here
  local best, free
  for _, f in ipairs(V.Biz and V.Biz.firms or {}) do
    if f.cid == cid and not f.illegal and f.cond > 0 then local n = (f.workers or 0) - S.away(f); if n > (free or 0) then best, free = f, n end end
  end
  return best, free or 0
end
local RATE = 0.75 -- they are no builders
function S.crewWeeks(mw, n) return max(1, ceil(mw / (n * RATE))) end
function S.crew(cid, i, d)
  local o = own(cid)[i]
  if not o or not o.cw then return false end
  local f = S.firm(o.cw.f)
  if not f or d > 0 and (f.workers or 0) - S.away(f) < d then return false, L('Свободных рабочих нет.', 'There are no free workers.') end
  if o.cw.n + d < 0 then return false end
  return App.tx(function() o.cw.n = o.cw.n + d; if o.cw.n > 0 then o.w = S.crewWeeks(o.mw, o.cw.n) end; return true end)
end

-- ---------------------------------------------------------------- what voters think
-- Share of a service lost for good or closed: 0 when something new works instead
-- A big city has fifty clinics and shows five on the plan: each of those stands for its share of them all
function S.gains(cid, k)
  local n = 0
  for _, o in pairs(Town.own[cid] or {}) do if o.k == 'm' and not o.w and o.s == tostring(k) then n = n + 1 end end
  local g = W.Cities()[cid].services[k]
  return n, n * (g and not g.built and max(1, round(g.count / 5)) or 1)
end
function S.loss(cid, k)
  local t = W.Cities()[cid]
  local g = t.services and t.services[k]
  local lost, gain, real = 0, S.gains(cid, k)
  for key, v in pairs(S.gone[cid] or {}) do if v and tonumber(key:match('^(%d+):')) == k then lost = lost + 1 end end
  local have = g and not g.built and (lost > 0 and Town.plan(cid).shown[k] or min(5, g.count)) or 0
  return lost > 0 and clamp((lost - gain) / max(1, have), 0, 1) or 0, lost, gain, have, real
end
function S.lacks(cid, k) return S.loss(cid, k) >= 1 end
-- one-time anger for the first and last building of a kind, and the weekly one while there is none
local ANGER = { [1] = { 12, 1.5 }, [2] = { 8, 0.5 }, [3] = { 16, 2.5 }, [4] = { 8, 1 }, [9] = { 5, 0 }, [10] = { 5, 0.5 }, [11] = { 7, 1 }, [12] = { 5, 0.3 }, [15] = { 14, 3 }, [16] = { 16, 3 }, [17] = { 12, 2 }, [18] = { 8, 1.5 }, [22] = { 8, 1 }, [23] = { 8, 0.7 } }
function S.anger(cid, i, closing)
  local o = Town.plan(cid)[i]
  local t = W.Cities()[cid]
  local k = o.t == 'obj' and o.k or o.t == 'own' and o.o.k == 'm' and (tonumber(o.o.s) or o.o.s) or o.t
  if o.t == 'house' then return 3 + fl((o.c or 5) * 0.7) end
  if k == 'park' or k == 'sq' then return 5 + (t.class or 1) elseif k == 'church' then return 14 elseif k == 'homes' or k == 'flat' or k == 'social' then return 9 end
  local a = ANGER[k]
  if not a then return o.t == 'obj' and Civic.private(k) and 10 or 0 end
  if o.t == 'obj' and not o.open then return 1 end
  local _, lost, gain, have = S.loss(cid, k)
  local left = have - lost + gain - 1
  if o.t == 'own' and have == 0 then left = gain - 1 end
  local n = left >= max(1, have) and 1 or left >= 1 and max(2, round(a[1] / (left + 1))) or a[1]
  return closing and max(1, round(n * 0.6)) or n
end
function S.mood(cid)
  local n = 0
  for k, a in pairs(ANGER) do local s = S.loss(cid, k); if s > 0 then n = n - a[2] * s end end
  return n
end
-- Social housing: the poor are glad, the well-off near the centre are not
function S.social(cid, i)
  local d = W.Cities()[cid].d
  local pop = max(1, d.pop)
  return 2 + round(d.poor / pop * 22), round((d.rich + d.middle * 0.25) / pop * (i <= 36 and 26 or 12))
end

-- ---------------------------------------------------------------- orders
function S.can(cid, i, a)
  local o = Town.plan(cid)[i]
  if not mayorOf(cid) then return false end
  if o.t == 'obj' then
    if Civic.private(o.k) then if V.Power.dirty() and a ~= 'close' and a ~= 'move' then return true end; return false, L('Это частное дело. Город его снести не может.', 'It is a private business. The town cannot pull it down.') end
    if o.k >= 5 and o.k <= 8 or o.k == 14 then return false, L('Станции и аэродром принадлежат стране, а не городу.', 'Stations and the airfield belong to the country, not the town.') end
    return true
  end
  if a == 'raze' and o.t == 'house' then
    local _, _, ap = V.Politics.ensureCityGov(cid)
    if (o.c or 5) > 2 and ap < 50 then return false, L('Совет не даст сносить крепкое жильё, пока одобрение ниже 50%.', 'The council protects sound houses while approval is below 50%.') end
    return true
  end
  if o.t == 'own' then return o.o.k == 'm' and not o.o.w end
  return a == 'raze' and (o.t == 'park' or o.t == 'church' or o.t == 'ruin' or o.t == 'wood' or o.t == 'field')
end
local function keyOf(o) return o.t == 'obj' and o.k .. ':' .. o.u or (o.t == 'park' or o.t == 'church') and o.t .. ':1' or nil end
local function setGone(cid, key, v) S.gone[cid] = S.gone[cid] or {}; S.gone[cid][key] = v; if not next(S.gone[cid]) then S.gone[cid] = nil end end
function S.drop(cid, o) local k = keyOf(o); if k then setGone(cid, k, 'x') end end
function S.close(cid, i)
  local ok, m = S.can(cid, i, 'close'); if not ok then return false, m end
  local o = Town.plan(cid)[i]
  if o.t ~= 'obj' then return false end
  local key = keyOf(o)
  local shut = (S.gone[cid] or {})[key]
  if not shut and not o.open then return false, L('Здесь и так закрыто: не хватает денег.', 'It is already closed for lack of money.') end
  if shut and Town.grade(cid, o.k, o.u) <= 1 then return false, L('Здание развалилось. Теперь только снос.', 'The building has fallen apart. It can only be pulled down.') end
  local n = S.anger(cid, i, true)
  return App.tx(function()
    if shut then setGone(cid, key, nil); V.Politics.changeApproval(cid, 2) else setGone(cid, key, now()); V.Politics.changeApproval(cid, -n) end
    Civic.refresh(); Town.touch()
    V.log(L('Мэрия','Mayor'), Civic.placeName(o.k) .. (shut and L(': снова открыто.', ': open again.') or L(': закрыто, одобрение -', ': closed, approval -') .. n .. '%.'))
    return true
  end)
end

-- Start the chosen job: off = one of the offers, or { crew = number } for the owner's own workers
function S.start(job, off)
  local cid, i = job.cid, job.i
  local o = Town.plan(cid)[i]
  local r -- the record of the building site
  local c = own(cid)[i]
  local city = job.pay == 'city'
  local f = not city and (job.key == 'shop' or job.key == 'store') and Town.firmNear(cid, i) or nil
  local anger = 0
  if job.a == 'raze' then
    if city then local ok, m = S.can(cid, i, 'raze'); if not ok then return false, m end; anger = (o.t == 'ruin' or o.t == 'wood' or o.t == 'field') and 0 or S.anger(cid, i) end
    r = { k = 'raze', to = city and 'clear' or 'lot', c = c and c.c or nil, b = c and c.b or nil, bk = c and c.bk or nil }
  elseif job.a == 'build' then
    if city then r = { k = 'm', s = job.key }; if o.t == 'house' then anger = S.anger(cid, i) end else r = { k = job.key, f = f and f.id or nil, c = (c and c.c or 0) + S.usual(cid, job) } end
  elseif job.a == 'move' then
    local ok, m = S.can(cid, i, 'move'); if not ok then return false, m end
    local j = Town.site(cid)
    if not j then return false, L('Свободной земли в городе не осталось.', 'There is no free land left in the town.') end
    r = { k = 'm', s = job.key, mv = i, rw = job.rmw }
    i = j
  elseif job.a == 'floor' then r = c and (c.add or { k = 'floor', c = job.c })
  else r = c end
  if not r or job.a == 'floor' and off.crew then return false end
  local py = city and 'c' or nil
  local box = { py = r.py or py, f = r.f or f and f.id }
  local cost = off.crew and job.mat or off.first
  if purse(box, cid) < cost then return false, (box.py == 'c' and L('В казне ', 'The treasury has ') .. V.dollars(purse(box, cid)) .. L(', нужно ', ', you need ') or L('Нужно ', 'You need ')) .. V.dollars(cost) .. '.' end
  local hf
  if off.crew then
    local free
    hf, free = S.hands(cid)
    if city or not hf or off.crew > free then return false, L('Свободных рабочих нет.', 'There are no free workers.') end
  end
  return App.tx(function()
    pay(box, cid, cost)
    r.py = box.py
    r.mw = job.mw; r.st = nil
    if off.crew then r.cw = { f = hf.id, n = off.crew }; r.ct = nil; r.w = S.crewWeeks(job.mw, off.crew)
    else
      local rest = off.price - off.first
      r.cw = nil; r.w = off.weeks
      r.ct = { n = T(off.name), p = off.pace or off.n, r = rest, q = ceil(rest / off.weeks), d = off.late, s = off.scam, e = off.early, t = off.weeks }
    end
    if job.a == 'raze' then
      local key = keyOf(o)
      if key then setGone(cid, key, 'x') end
      if not city and o.t == 'own' then
        local q = o.o
        if q.k == 'home' then local h = S.homeAt(cid, i); if h then Items.removeProp(cid, h) end
        elseif q.k == 'shop' then local e = S.firm(q.f); if e then V.Plant.rooms(e); e.ext = max(0, (e.ext or 1) - 1); V.Plant.shrink(e); r.b = nil end end
      end
    end
    if job.a == 'floor' then c.add = r else own(cid)[i] = r end
    if anger > 0 then V.Politics.changeApproval(cid, -anger) end
    if city and o.t == 'obj' and Civic.private(o.k) then V.Mayor.susp = min(100, V.Mayor.susp + 14) end
    Town.touch(); Civic.refresh()
    local what = r.k == 'raze' and L('снос', 'demolition') or r.mv and L('перенос: ', 'moving: ') .. V.lower(Town.ownName(r)) or Town.ownName(r)
    V.log(city and L('Мэрия','Mayor') or L('Стройка','Building'), L('Начато: ', 'Started: ') .. what .. ', ' .. (r.ct and r.ct.n or L('своими рабочими', 'own workers')) .. L(', недель: ', ', weeks: ') .. r.w .. (anger > 0 and L('. Одобрение -', '. Approval -') .. anger .. '%' or '') .. '.')
    Town.sel = i; Town.d = fl((i - 1) / 36) + 1
    return true
  end)
end
function S.homeAt(cid, i)
  -- a home bought by a notice knows its plot; the rest go in order
  local free, n = {}, 0
  for _, h in ipairs(Items.props(cid)) do if h.at == i then return h elseif not (h.at and own(cid)[h.at] and own(cid)[h.at].k == 'home') then free[#free + 1] = h end end
  for j = 1, i do local x = own(cid)[j]; if x and x.k == 'home' and not x.w then local known; for _, h in ipairs(Items.props(cid)) do if h.at == j then known = true end end; if not known then n = n + 1 end end end
  return free[n]
end

-- One week on a site. Returns true when it is finished
function S.tick(cid, o, led)
  if not o.mw then o.w = o.w - 1; return o.w <= 0 end -- started in an older version
  local where = o.k == 'raze' and L('Снос', 'Demolition') or Town.ownName(o)
  local function say(s, stop) V.log(L('Стройка','Building'), where .. ': ' .. s); if stop and led and not led.stopReason then led.stopReason = where .. ': ' .. s end end
  if o.cw then
    local f = S.firm(o.cw.f)
    local n = f and min(o.cw.n, f.workers or 0) or 0
    o.cw.n = n
    if n <= 0 then return false end
    o.mw = max(0, o.mw - n * RATE)
    if o.mw <= 0 then return true end
    o.w = S.crewWeeks(o.mw, n)
    return false
  end
  local c = o.ct
  if not c then return false end
  if not c.g then
    c.g = 1
    if dice(1000) <= c.s * 10 then
      say(c.n .. L(' исчезли вместе с авансом. Ищите других.', ' vanished with the advance. Find somebody else.'), true)
      o.ct, o.st = nil, 1
      return false
    end
  end
  local due = min(c.q, c.r)
  if due > 0 then
    if purse(o, cid) < due then
      if not c.w then c.w = 1; say(L('платить нечем, работа стоит.', 'there is nothing to pay with, the work has stopped.'), true) end
      return false
    end
    c.w = nil; pay(o, cid, due); c.r = c.r - due
  end
  o.mw = max(0, o.mw - c.p)
  if o.mw > 0 then
    if not c.l and o.mw <= c.p and dice(100) <= c.e then
      if c.r > 0 then pay(o, cid, min(c.r, max(0, purse(o, cid)))) end
      say(c.n .. L(': закончили на неделю раньше срока.', ': finished a week early.'))
      return true
    end
    o.w = max(1, ceil(o.mw / c.p))
    return false
  end
  if not c.l and dice(100) <= c.d then
    c.l = 1
    local n = dice(max(1, ceil(c.t / 2)))
    o.mw = n * c.p; o.w = n
    say(c.n .. L(' не успели. Ещё недель: ', ' are late. More weeks: ') .. n .. '.', true)
    return false
  end
  return true
end
-- Finished pulling down; a new building finished when the old one is to go
function S.cleared(cid, i, o)
  if o.b == 'wood' and o.to == 'lot' then V.person.cash = V.person.cash + 6 end
  own(cid)[i] = o.to == 'clear' and { k = 'clear' } or { k = 'lot', c = o.c }
end
function S.moved(cid, o)
  local i = o.mv
  local old = Town.plan(cid)[i]
  local key = old and keyOf(old)
  if key then setGone(cid, key, 'x') end
  local n = max(4, min(8, o.rw or 8))
  own(cid)[i] = { k = 'raze', to = 'clear', py = 'c', mw = o.rw or 8, w = ceil((o.rw or 8) / n), ct = { n = L('Те же строители', 'The same builders'), p = n, r = 0, q = 0, d = 20, s = 0, e = 0, g = 1, t = 2 } }
  o.mv, o.rw = nil, nil
end

-- ---------------------------------------------------------------- the census
local function cityMod(t, d)
  local cid = t.id
  if t.ghost or not cid then return end
  local care, safe, clean = 0, 0, 0
  local kinds = {}
  for key, v in pairs(S.gone[cid] or {}) do local k = tonumber(key:match('^(%d+):')); if k then if not Civic.private(k) then kinds[k] = true end elseif key == 'park:1' and v then clean = clean - 1 end end
  for _, o in pairs(Town.own[cid] or {}) do
    if o.k == 'm' and not o.w then
      local k = tonumber(o.s)
      if k and not Civic.private(k) then kinds[k] = true elseif o.s == 'park' then clean = clean + 1 end
    end
  end
  for k in pairs(kinds) do
    local share, lost, gain, have, real = S.loss(cid, k)
    if gain > 0 and not t.services[k] then Civic.newService(t, k) end
    local g = t.services[k]
    if g then
      if g.built then Civic.setOpen(t, k, gain) else Civic.setOpen(t, k, (lost >= have and 0 or ceil(g.open * (1 - lost / have))) + real) end
    end
    local plus = max(0, gain - lost)
    if k == 3 then care = care + plus * (have == 0 and 3 or 1) - share * 4 elseif k == 22 then care = care + plus - share
    elseif k == 4 or k == 11 then safe = safe + plus - share * (k == 4 and 3 or 2)
    elseif k == 15 then care = care - share; safe = safe - share * 2
    elseif k == 16 then clean = clean + plus - share * 3; care = care - share
    elseif k == 17 or k == 18 then clean = clean + plus - share * (k == 17 and 4 or 3) end
  end
  for key, day in pairs(Town.fix[cid] or {}) do
    if now() - day < 360 then
      local k = tonumber(key:match('^%d+'))
      if k == 3 or k == 22 then care = care + 0.5 elseif k == 4 or k == 11 then safe = safe + 0.5 elseif k >= 15 and k <= 18 then clean = clean + 0.5 end
    end
  end
  if next(kinds) then Town.touch() end
  local function add(f, n) if n ~= 0 then d[f] = clamp((d[f] or 5) + fl(min(3, n) + 0.5), 0, 10) end end
  add('care', care); add('safe', safe); add('clean', clean)
end

-- ---------------------------------------------------------------- screens
function S.tender(job)
  S.job = job; V.err = nil; V.screen = 'tender'
end
local function title(job)
  if job.a == 'sec' then return L('Пристройка','Extension') end
  local o = Town.plan(job.cid)[job.i]
  if job.a == 'build' then return L('Построить: ', 'Build: ') .. (job.pay == 'city' and T(Town.MKEY[job.key][2]) or ({ shop = L('цех','workshop'), store = L('склад','warehouse'), home = L('дом','house'), rent = L('доходный дом','tenement') })[job.key] or V.Block.label(job.key)) end
  if job.a == 'move' then return L('Перенести: ', 'Move: ') .. Town.nameOf(job.cid, job.i) end
  if job.a == 'floor' then return L('Надстроить этаж', 'Add a floor') end
  if job.a == 'go' then return L('Достроить начатое', 'Finish what was begun') end
  if o.t == 'own' and o.o.k == 'lot' and o.o.b and o.o.b ~= 'wood' then return (o.o.b == 'house' and L('Снести: ', 'Pull down: ') or L('Расчистить: ', 'Clear: ')) .. V.lower(T(Town.LAND[o.o.b])) end
  return (o.t == 'own' and o.o.b == 'wood' or o.t == 'wood') and L('Вырубить рощу', 'Fell the grove') or L('Снести: ', 'Pull down: ') .. Town.nameOf(job.cid, job.i)
end
local function drawTender()
  local job = S.job
  if not job then V.screen = 'town'; return end
  local cid = job.cid
  local city = job.pay == 'city'
  local rec0 = own(cid)[job.i]
  local money = purse({ py = city and 'c' or nil, f = job.fid or rec0 and rec0.f or (job.key == 'shop' or job.key == 'store') and (Town.firmNear(cid, job.i) or {}).id or nil }, cid)
  V.header(title(job), (city and L('в казне ', 'treasury ') or L('у вас ', 'you have ')) .. V.dollars(money) .. L(' · рабочему ', ' · a worker gets ') .. V.dollars(S.wage(cid)) .. L('/нед', '/wk'))
  local function go(off)
    if job.a == 'sec' then
      local ok, m = V.Plant.begin(job, off)
      if ok then S.job = nil; V.screen = 'plant' else V.err = m or L('Сейчас нельзя.', 'Not now.') end
      return
    end
    local ok, m = S.start(job, off)
    if ok then S.job = nil; V.screen = job.a == 'floor' and 'block' or 'town'; Town.cid = cid; Town.mode = nil else V.err = m or L('Сейчас нельзя.', 'Not now.') end
  end
  local y = 74
  local risk = (job.a == 'raze' or job.a == 'build' and Town.plan(cid)[job.i].t == 'house') and city and S.anger(cid, job.i) or 0
  local kind = (Town.plan(cid)[job.i] or {}).t
  if kind == 'ruin' or kind == 'wood' or kind == 'field' then risk = 0 end
  for _, f in ipairs(S.offers(job)) do
    V.card(8, y, 464, 130)
    V.bold(18, y + 7, T(f.name), 440, 20)
    V.text(18, y + 35, L('людей ', 'people ') .. f.men .. L(' · недель ', ' · weeks ') .. f.weeks .. L(' · всего ', ' · total ') .. V.dollars(f.price), 440, 19)
    V.text(18, y + 61, L('могут затянуть: ', 'may be late: ') .. f.late .. '%' .. (f.early > 0 and f.weeks > 1 and L(' · раньше срока: ', ' · early: ') .. f.early .. '%' or ''), 440, 17)
    V.text(18, y + 85, f.scam > 0 and L('могут пропасть', 'may vanish') or L('не подводили', 'never let down'), 270, 17)
    V.text(18, y + 106, f.scam > 0 and L('с авансом: ', 'with the advance: ') .. f.scam .. '%' or L('ни разу', 'anybody'), 270, 17)
    V.btn(266, y + 82, 198, 42, L('Аванс ', 'Advance ') .. V.dollars(f.first), function()
      V.confirm(title(job) .. '?', T(f.name) .. L(': аванс ', ': advance ') .. V.dollars(f.first) .. L(' сейчас, остальное ', ' now, the rest ') .. V.dollars(f.price - f.first) .. L(' частями каждую неделю.', ' in weekly parts.') .. (risk > 0 and L(' Одобрение -', ' Approval -') .. risk .. '%.' or ''), function() go(f) end, L('Нанять', 'Hire'))
    end)
    y = y + 136
  end
  if job.a == 'floor' then
    V.wrap(L('Здание всё это время работает, но наверху шумно: доход ниже на пятую часть, часть жильцов съедет. Потом вернутся.', 'The building goes on working, but it is noisy above: income is a fifth lower and some tenants leave. They will be back.'), y + 6, 444, 23, 4)
  elseif not city then
    local f, free = S.hands(cid)
    V.bold(16, y + 4, L('Своими рабочими', 'With your own workers'), 448, 19)
    if f then
      V.text(16, y + 30, f.name .. L(': свободно ', ': free ') .. free .. L(' · материалы ', ' · materials ') .. V.dollars(job.mat), 448, 17)
      local x = 8
      for _, n in ipairs(free >= 100 and { 20, 60, 100 } or free >= 20 and { 5, 10, 20 } or { 1, 3, 6 }) do
        if n == 1 or n <= free then
          V.btn(x, y + 54, 150, 50, n .. L(' чел. · ', ' ppl · ') .. S.crewWeeks(job.mw, n) .. L(' нед', ' wk'), function() go({ crew = n }) end)
          x = x + 157
        end
      end
      V.wrap(L('Жалованье идёт как обычно, но в цеху на эти руки станет меньше. Людей потом можно добавить или вернуть.', 'Wages go on as usual, but the shop has fewer hands. You can add or recall people later.'), y + 112, 444, 20, 3)
    else V.wrap(L('Для этого нужно своё дело в этом городе и свободные рабочие.', 'You need a business in this town with workers to spare.'), y + 30, 444, 21, 2) end
  else
    V.wrap((risk > 0 and L('Горожане недовольны: одобрение -', 'People will be angry: approval -') .. risk .. '%. ' or '')
      .. (job.a == 'move' and L('Сначала построят новое, потом те же люди снесут старое. Город ничего не потеряет.', 'First the new one is built, then the same people pull down the old one. The town loses nothing.')
      or job.key == 'social' and (function() local a, b = S.social(cid, job.i); return L('Когда дома достроят, бедные добавят +', 'When it is finished, the poor add +') .. a .. L('%, состоятельные соседи отнимут -', '%, the well-off neighbours take -') .. b .. '%.' end)()
      or L('Новых подрядчиков можно ждать каждые две недели. Если в казне не будет денег, работа встанет.', 'New bidders come every two weeks. If the treasury is empty, the work stops.')), y + 6, 444, 22, 5)
  end
  V.bottom(V.go(job.a == 'sec' and 'plant' or job.a == 'floor' and 'block' or 'town'))
end

-- What the mayor may decide about a building
local function drawOrders()
  local cid, i = Town.cid or W.S(V.hero), Town.sel
  if not cid or not i or not mayorOf(cid) then V.screen = 'town'; return end
  local o = Town.plan(cid)[i]
  local name = Town.nameOf(cid, i)
  local _, treas, ap = V.Politics.ensureCityGov(cid)
  V.header(name, L('казна ', 'treasury ') .. V.dollars(treas) .. L(' · одобрение ', ' · approval ') .. ap .. '%')
  local y = 76
  local function opt(label, sub, fn)
    V.card(8, y, 464, 92, fn)
    V.bold(18, y + 8, label, 436, 21)
    V.wrap(sub, y + 37, 436, 22, 2)
    y = y + 100
  end
  local function try(fn) return function() local ok, m = fn(); if not ok then V.err = m or L('Сейчас нельзя.', 'Not now.') end end end
  local ok, why = S.can(cid, i, 'raze')
  if not ok then V.wrap(why or L('С этим участком город ничего сделать не может.', 'The town can do nothing with this plot.'), 84, 444, 25); V.bottom(V.go('town')); return end
  local a = S.anger(cid, i)
  local plain = o.t == 'ruin' or o.t == 'wood' or o.t == 'field'
  local raze = S.plan(cid, i, 'raze', nil, 'city')
  local key = o.t == 'obj' and tostring(o.k) or o.t == 'own' and o.o.s or o.t
  local shut = o.t == 'obj' and S.gone[cid] and S.gone[cid][keyOf(o)]
  local seize = o.t == 'obj' and Civic.private(o.k)
  if Town.MKEY[key] and not seize then
    local mv = S.plan(cid, i, 'move', key, 'city')
    opt(L('Перенести · около ', 'Move · about ') .. V.dollars(S.usual(cid, mv)), L('построить новое на свободном месте, потом снести это; никто не обидится', 'build a new one on free land, then pull this down; nobody is hurt'), function() S.tender(mv) end)
  end
  if o.t == 'obj' and not seize then
    local g = Town.grade(cid, o.k, o.u)
    if o.open and g < 9 then opt(L('Отремонтировать · ', 'Repair · ') .. V.dollars(Town.fixCost(cid, o.k, g)), L('состояние ', 'condition ') .. g .. L('/10, станет лучше на 4; одобрение +2%', '/10, will rise by 4; approval +2%'), try(function() return Town.repair(cid, o.k, o.u) end)) end
    if shut then opt(L('Открыть снова', 'Open again'), L('состояние ', 'condition ') .. g .. L('/10, одобрение +2%; служба опять будет стоить денег', '/10, approval +2%; the service will cost money again'), try(function() return S.close(cid, i) end))
    elseif o.open then opt(L('Закрыть · одобрение -', 'Close · approval -') .. S.anger(cid, i, true) .. '%', L('бесплатно и экономит бюджет, но здание придёт в упадок и года за два развалится', 'free and saves the budget, but the building decays and falls apart in about two years'), try(function() return S.close(cid, i) end)) end
  end
  local tail = plain and L('никто не против', 'nobody minds') or L('одобрение -', 'approval -') .. a .. '%'
  local bad = seize and L('; хозяин будет жаловаться, ревизия может заметить', '; the owner will complain, auditors may notice') or o.t == 'obj' and a >= 5 and L('; замены в городе нет', '; the town has no other') or o.t == 'house' and L('; в цену входят отступные жильцам', '; the price includes paying off the tenants') or ''
  opt(L('Снести · около ', 'Pull down · about ') .. V.dollars(S.usual(cid, raze)), tail .. bad, function() S.tender(raze) end)
  V.wrap(L('Разумный порядок: сначала построить замену, потом сносить. Освободившийся участок можно застроить чем угодно.', 'The wise order: build a replacement first, then pull down. The freed plot can take any building.'), y + 6, 444, 23, 3)
  V.bottom(V.go('town'))
end

App.reg('works', {
  reset = function() S.gone, S.job = {}, nil end,
  city_mod = cityMod,
  extra = function() return { g = S.gone } end,
  setExtra = function(x) S.gone, S.job = x.g or {}, nil; if next(S.gone) and #W.Cities() > 0 then Civic.refresh(); Town.touch() end end,
  screens = { tender = drawTender, orders = drawOrders },
})
