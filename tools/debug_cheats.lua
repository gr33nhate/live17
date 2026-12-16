-- tools/debug_cheats.lua: test commands of the debug emulator (tools/web_sim.py). Never goes into the package or to the site.
-- run(name, a, b) does one command and answers with a short message; info() lists what can be started
local M = { god = false, sand = false }
local PLACE = {}
local function V() return App.V end
local function T(v) return type(v) == 'table' and V().L(v[1], v[2]) or tostring(v) end
local function here() return V().World.S(V().hero) end
local function live() return V().inGame and V().person ~= nil and V().person.alive end
local function work(fn) return V().run(fn, false) end

-- a life to test on: never touches the saves, the host is in the sandbox by then
local function newLife(origin, year, size)
  local v = V()
  v.candidate, v.draft, v.pending, v.nn, v.nd, v.start = nil, '74219', size or 1, size and size > 1 and 4 or 2, size and size > 1 and 7 or 5, year or 1932
  v.originPick = origin or 1
  v.Hero.reroll(); v.run(function() return App.mods.ui_shell.createLife() end, true)
end
local function settle()
  local n = 0
  while V().task and n < 5000 do V().step(true); n = n + 1 end
end
local function quiet() -- answers everything that waits for the player
  local v = V()
  for _ = 1, 60 do
    if v.Jobs.pendingEvent then v.Jobs.pendingEvent = nil
    elseif v.Biz.pendingEvent then v.Biz.pendingEvent = nil
    elseif v.Social.pendingReq then v.Social.pendingReq = nil
    elseif v.Scene.q[1] then v.Scene.q = {}
    elseif v.Events.pending then v.Events.pending = nil
    elseif v.Story.pending then v.Story.pending = false; if v.Story.s then v.Story.s.pend = false end
    else break end
  end
end
local function fit()
  local v, p = V(), V().person
  p.energy, p.health, p.satiety, p.stress, p.illness, p.inj = 100, math.max(p.health, 95), 100, 0, 0, nil
  v.hour, v.minute = 8, 0
end
-- a life, a town under the feet, strength, morning and nothing left half done
local function ready(class)
  if not live() then newLife(); settle() end
  local v = V()
  quiet(); fit(); v.err, v.nav = nil, {}
  v.Hands.cur = nil; v.Runs.cur = nil; v.Trip.cur = nil; v.Army.f = nil; v.Way.cur, v.Way.film = nil, nil; v.EduLaw.prisonDays = 0
  v.Street.get().h, v.Street.get().m = nil, nil; v.Ring.get().f = nil; v.Band.get().gig = nil
  local t = here() and v.World.Cities()[here()]
  if not t or t.ghost or t.class < (class or 1) then PLACE.big() end
  v.person.cash = math.max(v.person.cash, 500)
  return v, v.person, here()
end
local function some() if not live() then newLife(); settle(); quiet() end end
local function go(cid)
  local v = V()
  v.hero = v.World.cityHex(cid); v.sel, v.center = v.hero, v.hero
  v.Items.onHexEnter(v.hero); v.Items.syncHousing(); v.Transit.syncHere(); v.World.updateRoutes(); v.layerKey = nil
  v.screen = 'place'; v.World.prepare()
end
function PLACE.big()
  local best; for c, t in ipairs(V().World.Cities()) do if not t.ghost and (not best or t.pop > V().World.Cities()[best].pop) then best = c end end
  go(best)
end
function PLACE.small()
  local best; for c, t in ipairs(V().World.Cities()) do if not t.ghost and (not best or t.pop < V().World.Cities()[best].pop) then best = c end end
  go(best)
end
function PLACE.rich() local a, best = nil, -1; for c, t in ipairs(V().World.Cities()) do if not t.ghost and t.d.safe + t.d.clean + t.d.care > best then a, best = c, t.d.safe + t.d.clean + t.d.care end end; go(a) end
function PLACE.poor() local a, best = nil, 999; for c, t in ipairs(V().World.Cities()) do if not t.ghost and t.d.safe + t.d.clean + t.d.care < best then a, best = c, t.d.safe + t.d.clean + t.d.care end end; go(a) end
function PLACE.next() local n, c = #V().World.Cities(), here() or 0; repeat c = c % n + 1 until not V().World.Cities()[c].ghost; go(c) end

local function job(role, craft, cid, tier)
  V().Jobs.current = { cid = cid, roleId = role, craftId = craft, posTitle = T({ 'Проверка', 'Test' }), tier = tier or 2, employer = '—', basePay = 40, weeklyPay = 40, hireDay = -40, shiftsDone = 0, weeksWorked = 9, load = 2, lastShiftDay = -1 }
end
local RUN = { lorry = 32, bus = 33, train = 35, plane = 60, call = 14 }

-- ---------------------------------------------------------------- mini-games that are not puzzles of 28_hands.lua
local EXTRA = {
  { 'ring1', { 'Бокс', 'Boxing' } }, { 'ring2', { 'Борьба', 'Wrestling' } }, { 'ring3', { 'Бой в подвале', 'A cellar fight' } },
  { 'burgle', { 'Чужой дом', 'A stranger\'s house' } }, { 'mug', { 'Ограбление в переулке', 'A robbery' } }, { 'big', { 'Налёт на банк', 'The bank' } },
  { 'run_lorry', { 'Рейс: грузовик', 'A lorry run' } }, { 'run_bus', { 'Рейс: автобус', 'A bus run' } }, { 'run_train', { 'Рейс: поезд', 'A train run' } },
  { 'run_plane', { 'Рейс: самолёт', 'A flight' } }, { 'run_call', { 'Вызов в село', 'A village call' } },
  { 'way_foot', { 'Дорога пешком', 'On foot' } }, { 'way_car', { 'Дорога на машине', 'By car' } }, { 'way_rail', { 'Поездка на поезде', 'By train' } }, { 'way_air', { 'Перелёт', 'By plane' } },
  { 'concert', { 'Концерт', 'A concert' } }, { 'trip', { 'Командировка', 'A business trip' } }, { 'prison', { 'Тюрьма', 'Prison' } }, { 'escape', { 'Побег из тюрьмы', 'Prison break' } },
}
for _, e in ipairs({ { 'front_low', { 'Война: рядовой', 'War: a private' } }, { 'front_high', { 'Война: генерал', 'War: a general' } },
  { 'maim_arm', { 'Увечье: рука', 'Injury: an arm' } }, { 'maim_leg', { 'Увечье: нога', 'Injury: a leg' } }, { 'maim_eye', { 'Увечье: глаз', 'Injury: an eye' } }, { 'maim_blind', { 'Увечье: слепота', 'Injury: blindness' } } }) do EXTRA[#EXTRA + 1] = e end
local GAME = {}
for name, rank in pairs({ low = 116, high = 120 }) do GAME['front_' .. name] = function(lv)
  local v, p, c = ready(); p.traits = {}; v.Army.f = nil
  if not v.Army.war() then v.Events.list[#v.Events.list + 1] = { k = 'war', co = v.World.C(v.hero), til = (v.elapsed or 0) + 900, left = 400 } end
  v.Army.start(p); assert(v.Army.f, v.err); v.Army.f.r, v.Army.f.n = rank, lv
end end
for _, k in ipairs({ 'arm', 'leg', 'eye', 'blind' }) do GAME['maim_' .. k] = function() local v, p = ready(); v.Maim.give(p, k, T({ 'Проверка.', 'A test.' })); v.screen = v.Scene.q[1] and 'scene' or 'body' end end
for k = 1, 3 do GAME['ring' .. k] = function(lv)
  local v = ready(3); local s = v.Ring.get()
  s.last = -99; s.r[k] = ({ 0, 4, 8 })[lv]; v.screen = 'ring'; assert(v.Ring.start(k, 0), v.err)
end end
function GAME.burgle(lv) local v, _, c = ready(3); v.Street.enter(lv, c, 2) end
function GAME.mug() local v = ready(); local was = v.noEvents; v.noEvents = false; v.Street.mug(); v.noEvents = was; if v.Scene.q[1] then v.screen = 'scene' end end
function GAME.big(lv)
  local v, p = ready(3); local s = v.Street.get()
  for k = #s.gang + 1, 3 do s.gang[k] = { n = ({ 'Тихий', 'Рыжая', 'Шило' })[k], f = k == 2, s = 40, l = 80, c = here() } end
  s.bigDay, s.last = nil, -9; p.cash = math.max(p.cash, 900); assert(v.Street.big(lv, 1), v.err)
end
for name, role in pairs(RUN) do GAME['run_' .. name] = function(lv)
  local v = ready(); local far
  for c, t in ipairs(v.World.Cities()) do if not t.ghost then
    job(role, name == 'call' and 12 or 19, c)
    if #v.Runs.ways(c, v.Runs.mode()) > 0 then far = c; if c == here() then break end end
  end end
  if not far then v.Jobs.current = nil; error(T({ 'В этом мире для такого рейса нет пути. Создайте мир побольше.', 'This world has no way for such a run. Make a larger one.' }), 0) end
  go(far); job(role, name == 'call' and 12 or 19, far); v.Runs.day, v.Runs.rest = nil, 0
  local o = v.Runs.offers(); v.screen = 'run'; assert(v.Runs.start(o[math.min(lv, #o)]), v.err)
end end
local function farTown(test) local v = V(); local best, n; for c, t in ipairs(v.World.Cities()) do if c ~= here() and not t.ghost then local d = test(v, c, t); if d and (not n or d > n) then best, n = c, d end end end; return best end
function GAME.way_foot(lv)
  local v, p = ready(); v.World.updateRoutes(); p.rations = 5
  local to = farTown(function(_, _, t) local s = v.World.routeSteps(t.cells[1]); return s and s >= 3 and s <= 4 + lv * 6 and s or nil end); assert(to, 'no road'); v.UI.walkTo(v.World.Cities()[to].cells[1])
end
function GAME.way_car(lv)
  local v = ready(); v.World.updateRoutes(); v.Transit.vehicles[#v.Transit.vehicles + 1] = { id = 90 + #v.Transit.vehicles, kind = 'car', m = 6, hex = v.hero, cond = 9, fuel = 20 }; v.Transit.activeVid = v.Transit.vehicles[#v.Transit.vehicles].id; v.Transit.syncHere(); v.World.updateRoutes()
  local to = farTown(function(_, _, t) local s = v.World.routeSteps(t.cells[1]); return s and s >= 3 and s <= 4 + lv * 6 and s or nil end); assert(to, 'no road'); assert(v.Transit.driveTo(v.World.Cities()[to].cells[1]))
end
local function ticket(mode, name) return function()
  local v, p = ready(); p.cash = p.cash + 100
  for a, t in ipairs(v.World.Cities()) do if not t.ghost then for b, u in ipairs(v.World.Cities()) do if a ~= b and not u.ghost then
    for _, tk in ipairs(v.Transit.listTickets(a, b)) do if tk.mode == mode and tk.seats > 0 then go(a); v.Transit.buyTicket(tk); return end end
  end end end end
  error(T(name), 0)
end end
GAME.way_rail = ticket('rail', { 'В этом мире сегодня нет поездов.', 'No trains in this world today.' })
GAME.way_air = ticket('air', { 'Самолёты летают с 1938 года между крупными городами.', 'Planes fly from 1938 between large towns.' })
function GAME.concert(lv)
  local v, _, c = ready(3); local b = v.Band.get()
  b.on, b.name = true, b.name or T({ 'Проверка', 'The Test' }); for k = #b.songs + 1, 4 do b.songs[k] = { t = T({ 'Песня ', 'Song ' }) .. k, k = k % 3 + 1, q = 4 + k, h = 0 } end
  b.pop[c], b.last[c] = 80, nil; local h = v.Band.halls(c); assert(v.Band.play(h[math.min(lv, #h)]), v.err)
end
function GAME.trip(lv)
  local v, _, c = ready(); local to
  for k, t in ipairs(v.World.Cities()) do if k ~= c and not t.ghost then to = k; break end end
  assert(to, 'no second town'); go(to); local now = v.elapsed or 0
  v.Trip.cur = { c = to, h = c, k = ({ 'work', 'study', 'audit' })[lv], s = now, e = now + 6, p = 0, n = 7, d = -1, u = {}, m = 2 }
  v.Items.syncHousing(); v.screen = 'mission'
end
function GAME.escape() GAME.prison(2); assert(V().Prison.escape(), V().err) end
function GAME.prison(lv) local v = ready(); v.EduLaw.prisonDays = ({ 5, 20, 60 })[lv]; v.Prison.enter(v.EduLaw.prisonDays); v.screen = 'prison' end

local function game(k, lv)
  lv = math.min(3, math.max(1, tonumber(lv) or 1))
  if GAME[k] then GAME[k](lv); return end
  local v = ready(); assert(v.Hands.G[k], 'unknown game ' .. tostring(k))
  v.Gigs.NAMES.test = { 'Проверка', 'Test' }; v.Gigs.ENDS.test = function(_, stars) return T({ 'Звёзд: ', 'Stars: ' }) .. stars .. '.' end
  v.screen = 'place'; v.Hands.gig(k, { id = 'test', c = here(), k = 1, p = 1, lv = lv, back = 'place' })
end

-- ---------------------------------------------------------------- quick changes
local function skip(days) -- whole weeks without questions
  local v, left = V(), days
  local was = v.noEvents
  while left > 0 and v.person.alive do
    quiet(); if M.god then fit() end
    v.Week.remainingDays = 0
    local n = math.min(7, left)
    work(function() v.Week.advanceTurn(n) end); settle(); left = left - n
  end
  v.noEvents = was
  if v.person.alive then quiet(); v.screen = here() and 'place' or 'map'; v.World.prepare() end
end
local C = {}
function C.game(a, b) game(a, b) end
function C.new(a, b) newLife(tonumber(a), tonumber(b)) end
function C.world(a, b) newLife(1, tonumber(b), tonumber(a)) end
function C.cash(a) some(); V().person.cash = V().person.cash + (tonumber(a) or 250) end
function C.broke() some(); V().person.cash = 0 end
function C.energy() ready() end
function C.weak() some(); local p = V().person; p.energy, p.satiety, p.stress, p.health = 8, 10, 90, 30 end
function C.edu() some(); V().person.edu = 4 end
function C.stats(a) some(); for k = 1, 6 do V().person.stats[k] = tonumber(a) or 10 end end
function C.crafts(a) some(); for k = 1, 26 do V().person.crafts[k] = tonumber(a) or 90 end end
function C.level() some(); V().Odds.xp(600) end
function C.fame(a) ready(); V().Politics.addFame(here(), tonumber(a) or 35) end
function C.skill()
  some(); local v, p = V(), V().person; local j = v.Jobs.current; local c = j and j.craftId or 1
  v.Hero.gainCraft(p, c, 25); if j then j.weeklyPay = v.Jobs.effectivePay(p, j.basePay, c) end
end
function C.age(a) some(); local p = V().person; p.birthY = (p.birthY or V().Hero.birthYear(p)) - (tonumber(a) or 10) end
function C.skip(a) if not live() then ready() end; skip(tonumber(a) or 7) end
function C.god() M.god = not M.god; return M.god and 'Бессмертие включено' or 'Бессмертие выключено' end
function C.events() V().noEvents = not V().noEvents; return V().noEvents and 'События выключены' or 'События включены' end
function C.town(a) if not live() then ready() end; quiet(); if PLACE[a] then PLACE[a]() else go(tonumber(a)) end end
function C.ill(a) ready(); V().Body.catch(V().person, a); V().screen = 'body' end
function C.hurt(a) ready(); V().Body.hurt(V().person, a, ''); V().screen = 'body' end
function C.heal() ready(); V().person.ail = nil end
function C.die() ready(); V().Body.die(T({ 'Проверка', 'A test' })) end
function C.case() local v, _, c = ready(); v.EduLaw.openCase(c, T({ 'Проверка суда', 'A test trial' }), 60, 14, 3); v.screen = 'place' end
function C.heat() local v, _, c = ready(); v.Street.get().heat[v.World.Cities()[c].country] = 90; v.screen = 'street' end
function C.free() ready(); V().EduLaw.legalCase = nil; V().EduLaw.prisonDays = 0; V().Street.get().heat = {} end
function C.gang() local v, p, c = ready(); local s = v.Street.get(); s.rep = 60; s.gang = {}; for k = 1, 4 do s.gang[k] = { n = ({ 'Тихий', 'Рыжая', 'Шило', 'Боцман' })[k], f = k == 2, s = 45, l = 85, c = c } end; v.screen = 'street' end
function C.mayor() local v, p, c = ready(); if v.Jobs.current then v.Jobs.quit() end; local P = v.Politics; P.ensureCityGov(c); P.mayorCid, P.termWeeksLeft, P.approval[c] = c, 52, 70; if v.Mayor then v.Mayor.terms, v.Mayor.next, v.Mayor.susp, v.Mayor.away = 0, (v.elapsed or 0) + 10, 0, 0 end; p.jobTitle = T({ 'Мэр', 'Mayor' }); v.screen = 'mayor_office' end
function C.firm(a) local v, p, c = ready(2); p.cash = p.cash + 8000; local ok, e = v.Biz.openNew(c, tonumber(a) or 1, 500, nil, true); assert(ok ~= false, e or v.err); v.screen = 'business' end
function C.home() local v, p, c = ready(); p.cash = p.cash + 20000; v.screen = 'home_up'; local h = v.Market.homes(c); if h[1] then assert(v.Market.buyHome(c, h[1]) ~= false, v.err) end; v.screen = 'place' end
function C.car() local v, p, c = ready(); p.cash = p.cash + 9000; for _, o in ipairs(v.Market.vehicles(c)) do v.Market.buyVehicle(o); break end; v.screen = 'place' end
function C.spouse() local v, p, c = ready(); v.Family.p = { n = p.fem and 'Антон Белов' or 'Вера Белова', f = not p.fem, cid = c, by = v.year - 25, role = 1, craft = 3, love = 85, st = 3, seen = v.elapsed or 0 }; v.screen = 'life' end
function C.child(a) local v = ready(); local y = tonumber(a) or 0; v.Family.kids[#v.Family.kids + 1] = { n = y > 10 and 'Олег' or 'Нина', f = y <= 10, b = (v.elapsed or 0) - y * 365, by = v.year - y, m = v.current(), d = 1, bond = 60, done = y, edu = 1 }; v.screen = 'life' end
function C.event(a) local v, _, c = ready(); v.Events.spawn(a, c); if v.Events.pending then v.screen = 'world_event' end end
function C.story(a) local v, _, c = ready(); v.Story.start(a, c); v.screen = 'story' end
function C.scene(a) if a:find('^trip_') then GAME.trip(1) end; local v, p, c = V(), V().person, here(); if not a:find('^trip_') then v, p, c = ready() end; local was = v.noEvents; v.noEvents = false; local ok = v.Scene.push(a, { n = a:find('^trip_') and 5 or 'Вера', f = true, c = c, k = a == 'trip_offer' and 'work' or v.Family.kids[1] and 1 or nil, g = 2, m = 3 }); v.noEvents = was; assert(ok ~= false, 'сцена сейчас невозможна'); v.screen = 'scene' end
function C.work(a) local v, _, c = ready(); assert(v.Great.fits(c, a), 'этой стройке здесь нет места или ещё не время'); local w = v.Great.start(c, a, true); w.p = 999; v.screen = 'great' end
function C.role(a) local v, _, c = ready(); local r = v.Jobs.role(tonumber(a)); job(r[1], r.craftId or r[4] or 3, c, 2); v.screen = 'place' end
function C.lang() V().otherLang(); local to = V().swapTo; if to then V().swapTo = nil; V().task = nil; _G.L17swap(to) end end
C['goto'] = function(a) if not live() and not ({ start = 1, help = 1, slots = 1, roster = 1, origin = 1, settings = 1, new = 1, keys = 1 })[a] then ready() end; if live() and a ~= 'run' then V().Runs.cur = nil end; V().screen = a; V().layerKey = nil; if V().playing() then V().World.prepare() end end

function M.run(name, a, b)
  local f = C[name]; if not f then return 'Нет команды ' .. tostring(name) end
  local ok, e = pcall(f, a ~= '' and a or nil, b ~= '' and b or nil)
  settle()
  if not ok then return 'Не вышло: ' .. tostring(e):gsub('^[^ ]+debug_cheats.lua:%d+: ', '') end
  if V().dirty ~= nil and live() then V().dirty = true end
  return e or ''
end
function M.before() if M.god and live() then local p = V().person; p.health, p.energy, p.satiety = 100, 100, 100 end end

local function sorted(t, name)
  local out = {}; for k, d in pairs(t) do out[#out + 1] = { tostring(k), name(d, k) } end
  table.sort(out, function(x, y) return x[2] < y[2] end); return out
end
function M.info()
  local v, out = V(), {}
  out.games = sorted(v.Hands.G, function(d) return T(d.name) end)
  out.extra = {}; for k, e in ipairs(EXTRA) do out.extra[k] = { e[1], T(e[2]) } end
  out.events = sorted(v.Events.KINDS, function(d) return T(d.t) end)
  out.ills = sorted(v.Body.AIL, function(d) return T(d[1]) end)
  out.works = sorted(v.Great.WORK, function(d) return T(d[1]) end)
  out.origins = {}; for k, o in ipairs(v.Story.ORIGINS) do out.origins[k] = { tostring(k), T(o.t) } end
  local seen = {}; out.stories = {}; for _, o in ipairs(v.Story.ORIGINS) do if o.story and not seen[o.story] then seen[o.story] = true; out.stories[#out.stories + 1] = { o.story, T(o.t) } end end
  out.scenes = sorted(v.Scene.defs, function(d, k) return k .. ': ' .. (type(d.t) == 'table' and T(d.t) or '') end)
  out.screens = sorted(App.screens, function(_, k) return k end)
  out.towns = {}; if live() then for c, t in ipairs(v.World.Cities()) do if not t.ghost then out.towns[#out.towns + 1] = { tostring(c), v.World.title(t) } end end end
  return out
end
return M
