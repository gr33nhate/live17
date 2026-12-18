-- The emulator's test buttons (sim/web.py, sim/host.lua: CHEAT name arg). Not part of the game package.
-- Money still moves through S.pay from 'world', so the sum of all accounts stays as it was.
local S = Sim
local M = {}
local function hero() return S.st.hero end
local function here() return S.Hero.town() end
local function give(c) if hero().cash < c then S.pay('world', 'hero', c - hero().cash, 'gift') end end
local function kindsOf(t, test)
  for i = 1, #t.plots do
    local k, p = S.Town.at(t, i)
    if k and S.Town.stageOf(p) == 0 and test(k, p, i) then return i, k end
  end
end
local function townBy(pick)
  local best, bv
  for _, t in ipairs(S.st.towns) do
    local v = pick(t)
    if v and (not bv or v > bv) then best, bv = t, v end
  end
  return best
end
local function move(t) local h = hero(); h.town = t.id; S.Town.touch(t); S.U.home('place'); return 'Вы в городе ' .. S.Town.name(t) end

-- ---------------------------------------------------------------- work and power
-- a job of the tier (1 hands .. 4 the head) at the biggest works in town
function M.job(a)
  local tier = tonumber(a) or 2
  local t = here()
  local fits = function(k) return k.cap == 0 and k.jobs >= 4 and (k.tiers or '12'):find(tostring(tier), 1, true) end
  -- hands at a works first, the head anywhere
  local i, k = kindsOf(t, function(k) return fits(k) and (tier > 2 or k.cat == 'prod') end)
  if not i then i, k = kindsOf(t, fits) end
  if not i then i, k = kindsOf(t, function(k) return k.cap == 0 and k.jobs > 0 end) end
  if not i then return 'В городе нет работы' end
  if hero().job then hero().job = nil end
  S.Hero.hire(t, i, tier)
  S.U.home('work')
  return 'Работа: ' .. S.T(k.name) .. ', ступень ' .. tier
end
function M.mayor()
  local h, t = hero(), here()
  local c = S.Civic.civ()
  if c.of then h.mayor = nil end
  if h.job then h.job = nil end
  h.mayor = t.id
  c.of = { c = t.id, left = 48, appr = 70, susp = 0, took = 0, terms = 0, next = S.st.day + 10, tax = 10, b = {}, away = 0, acc = 0, debt = 0 }
  S.U.home('hall')
  return 'Вы мэр: ' .. S.Town.name(t)
end
function M.unmayor() local h = hero(); local c = S.Civic.civ(); h.mayor, c.of = nil, nil; return 'Больше не мэр' end
function M.biz(a)
  local id = a or 'shop'
  local kind = S.K.by[id]
  if not kind then return 'Нет такого здания: ' .. id end
  give(S.Town.cost(here(), S.K.list[kind]) + S.Town.land(here()) + 100000)
  S.Biz.build(here(), kind)
  -- the builders are done at once
  local t = here()
  for i = 1, #t.plots do
    local p = t.plots[i]
    if p & 63 == kind and S.Town.stageOf(p) == 1 and S.Town.ownerOf(p) == 2 then t.plots[i] = p & ~(3 << 6) & ~(255 << 8) & ~(15 << 18) | (10 << 18); S.Town.touch(t) end
  end
  S.U.home('biz')
  return 'Своё дело: ' .. S.T(S.K.list[kind].name)
end
-- a name in the streets, four in the gang, the first district taken; the group's first rank
function M.gang()
  local s = S.st.sw or { r = 0, ht = {}, g = {}, tf = {}, dd = {}, k = 0, rk = 0, en = 0, nb = 0 }
  S.st.sw = s
  local t = here()
  s.r = math.max(s.r, 60)
  s.g = {}
  for k = 1, 4 do s.g[k] = { n = k, f = k == 4, s = 45, l = 85, c = t.id } end -- n: a nickname of the street's list
  s.tf[t.id] = math.max(s.tf[t.id] or 0, 60)
  s.rk = math.max(s.rk, 1)
  s.oc = s.oc or t.id
  if S.U.screens.street then S.U.home('street') end
  return 'Главарь банды: имя на улице 60, четверо в банде, район за вами'
end

-- ---------------------------------------------------------------- home and family
function M.home()
  local t = here()
  local i = kindsOf(t, function(k, p) return k.cap > 0 and k.cap <= 8 and S.Town.ownerOf(p) ~= 2 and S.Town.numOf(p) == 0 end)
  if not i then
    -- no empty house for sale: one is built for the hero on free land
    give(200000)
    i = S.Town.build(t, S.K.by.house, true, 2)
    if not i then return 'В городе нет ни свободного дома, ни земли' end
    S.pay('hero', { t.id, 'biz' }, S.Town.price(t, i), 'house')
    local ok, why = S.A.run(S.A.by.move_in, nil, i)
    S.U.home('home')
    return ok and 'Построен и куплен дом' or ('Дом построен, въехать не вышло: ' .. tostring(why))
  end
  give(S.Town.price(t, i) + 1000)
  local ok, why = S.A.run(S.A.by.buy_home, nil, i)
  S.U.home('home')
  return ok and 'Дом куплен' or ('Не вышло: ' .. tostring(why))
end
function M.car()
  local g = S.st.gear or { w = {}, off = {}, loc = {}, b = {}, used = {}, cars = {}, cs = {}, bag = 0, mech = 0, mon = 0 }
  S.st.gear = g
  g.cars[#g.cars + 1] = { m = 1, c = 8, t = here().id, w = 0 }
  g.car = #g.cars
  return 'Машина в гараже'
end
function M.spouse()
  local h = hero()
  for _, p in ipairs(h.pp) do if p.mate then p.mate, p.love = 3, 85; return 'Женаты: ' .. S.People.name(p) end end
  for _, p in ipairs(h.pp) do
    if not p.kin and (p.f and true or false) ~= (h.sex == 2) and p.age and p.age >= 18 then p.mate, p.love, p.seen = 3, 85, S.st.day; return 'Женаты: ' .. S.People.name(p) end
  end
  -- nobody suitable: somebody is met in the busiest building of the town until it is one
  local t = here()
  for _ = 1, 60 do
    local i = kindsOf(t, function(k, p, i) return k.cap > 0 and S.Town.numOf(p) > 0 and S.rnd(4) == 1 end)
    local p = i and S.People.chance(t, i, 100)
    if p and not p.kin and (p.f and true or false) ~= (h.sex == 2) and p.age >= 18 then p.mate, p.love, p.seen, p.rel = 3, 85, S.st.day, 80; return 'Женаты: ' .. S.People.name(p) end
  end
  return 'Не нашлось, с кем'
end
function M.child(a) S.Family.kid(S.rnd(2) == 1, tonumber(a) or 0, S.rnd(12)); S.U.home('family'); return 'Ребёнок в семье' end

-- ---------------------------------------------------------------- body and law
function M.age(a) local h = hero(); h.age0 = h.age0 + (tonumber(a) or 10); return 'Герою ' .. S.Hero.age() end
function M.ill() hero().ill = { sev = 2, days = 0, len = 10 }; return 'Тяжёлая болезнь' end
function M.die() local h = hero(); h.health = 0; h.hurt = h.hurt or {}; h.hurt.ill = 100; S.Hero.die(); S.forget(); S.U.home('dead'); return 'Конец жизни' end
function M.court()
  S.Law.open(here().id, 'theft', 2400, 30, 3)
  return 'Дело в суде через 3 дня'
end
function M.free()
  local lw = S.st.law
  if lw then lw.cs = {} end
  hero().jail = nil
  return 'Чисты перед законом'
end
function M.jail() S.Law.jail('theft', 30); S.U.home('hero'); return 'В тюрьме' end

-- ---------------------------------------------------------------- towns
function M.town(a)
  local cur = here()
  local t = a == 'big' and townBy(function(t) return S.Town.pop(t) end)
    or a == 'small' and townBy(function(t) return -S.Town.pop(t) end)
    or a == 'rich' and townBy(function(t) return t.gov + t.biz end)
    or a == 'poor' and townBy(function(t) return -(t.gov + t.biz) end)
    or a == 'gone' and townBy(function(t) return S.Towns.gone(t) and 1 end)
    or S.st.towns[cur.id % #S.st.towns + 1]
  if not t then return 'Такого города нет' end
  return move(t)
end
-- the town loses all its work: people leave, the last ones stay, the ruins wait
function M.abandon()
  local t = here()
  for i = 1, #t.plots do
    local k, p = S.Town.at(t, i)
    if k and S.Town.stageOf(p) == 0 and k.cap == 0 and S.Town.ownerOf(p) ~= 2 then S.Town.close(t, i, 'test') end
  end
  for _ = 1, 40 do S.Town.leave(t, 60) end
  for _ = 1, 2 do S.fire('week') end
  S.U.home('city')
  return S.Towns.gone(t) and 'Город заброшен' or 'Город опустел, но ещё не заброшен'
end
function M.sick() local r = S.st.tl and S.st.tl[here().id]; if not r then return 'Нет данных города' end; r.sick, r.sk, r.sy = 8, 1, S.year(); return 'В городе холера' end
function M.dry()
  local t = here()
  local r = S.st.tl and S.st.tl[t.id]
  if not r then return 'Нет данных города' end
  for _, k in ipairs{ 'm', 'w', 'f' } do r[k] = 1 end
  S.fire('year')
  return 'Запасы на исходе: следующий год их добьёт'
end
function M.scene(a)
  if not a then return 'Нужно имя сцены' end
  S.st.scenes = {}
  local ok = S.Scene.push(a, { c = here().id })
  S.U.home(ok and 'scene' or 'hero')
  return ok and ('Сцена ' .. a) or ('Сцена не открылась: ' .. a)
end
function M.list()
  local out = {}
  for id in pairs(S.Scene.defs or {}) do out[#out + 1] = id end
  table.sort(out)
  return table.concat(out, ' ')
end

function M.run(name, a)
  local f = M[name]
  if not f or name == 'run' then return 'Нет команды ' .. tostring(name) end
  local ok, r = pcall(f, a ~= '' and a or nil)
  if not ok then return 'Не вышло: ' .. tostring(r) end
  return r or ''
end
return M
