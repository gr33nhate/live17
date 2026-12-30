-- The game in a heap of HEAP KB (2048: what an app is promised and what the Studio gives). It opens, makes two worlds,
-- lives YEARS years in each and opens every screen and every building of the town. caplua counts what the blocks
-- would take on the reader.
--   LOADSAVE=file: goes on with a life written by bots.lua SAVEOUT=prefix instead of making worlds
--   LANGX=en, zh, es, pl: the language (ru)
--   SIM_PKG=sim/pkg caplua sim/tests/heap2mb.lua          caplua is made from sim/tests/caplua.c
local fake, canvas = dofile('sim/tests/fake.lua')({ timers = true, scratch = true, seed = 9 })
fake.files['simlang.txt'] = os.getenv('LANGX') or 'ru'
local CAP, YEARS = tonumber(os.getenv('HEAP') or 2048), tonumber(os.getenv('YEARS') or 2)
local OLD = os.getenv('LOADSAVE')
if OLD then local f = assert(io.open(OLD)) fake.files['sim.txt'] = f:read('a') f:close() end
local errs, n, peak, pw = {}, 0, 0, ''
local where = 'open'
local function bad(e) n = n + 1; local k = where .. ': ' .. tostring(e):sub(1, 90); errs[k] = (errs[k] or 0) + 1 end
local write = fake.storage.write
function fake.storage:write(name, data)
  local old = #(fake.files[name] or '')
  local a, b = write(self, name, data)
  growcap(#(fake.files[name] or '') - old)
  return a, b
end
collectgarbage() collectgarbage()
setcap(CAP)
local ok, e = pcall(function() dofile((os.getenv('SIM_PKG') or 'sim/pkg') .. '/index.lua') on_load(fake) end)
if not ok then setcap(0) print('OPEN FAILED', e) os.exit(1) end
local S = Sim
local function try(w, f, ...) where = w; local ok, e = pcall(f, ...); if not ok then bad(e) end
  if S.err then bad(S.err) S.err = nil end
  local k = S.memKB() if k > peak then peak, pw = k, w end end
local function turn() for _ = 1, 400 do local k = 0; try(where, function() k = fake.turn() end) if k == 0 then break end end end
local function show(w, f, ...) try(w, f, ...) try(w, on_draw, fake, canvas) turn() canvas:clear() S.U.busy = nil end
for life = 1, OLD and 1 or 2 do
  if OLD then show('open the life', function() S.U.home('start') end) try('open the life', function() assert(S.load(), 'not loaded') end) turn()
  else S.Create.reroll() try('begin', S.begin, 1905 + 60 * (life - 1), 3, S.Create.p, nil, tostring(15838 + life), 3) turn() end
  if S.st and S.st.hero then
  for step = 1, YEARS * 48 do
    local h = S.st.hero h.dead = nil h.health = 100 h.food = 100 h.jail = nil h.army = nil
    try('week', S.Day.live, 7) S.st.scenes = {} h.dead = nil
    local nm = ({ 'hero', 'map', 'place', 'deals', 'journal' })[step % 5 + 1]
    show(nm, S.U.home, nm)
  end
  local names = {} for k in pairs(S.U.screens) do if not ({ scene = 1, dead = 1, creator = 1, start = 1, biz_gear = 1, biz_one = 1, biz_rival = 1, cat = 1, house = 1, letter = 1, list = 1, loan = 1, obit = 1, spot = 1, trip = 1 })[k] then names[#names + 1] = k end end
  table.sort(names)
  for _, k in ipairs(names) do S.st.hero.dead = nil S.st.scenes = {} show(k, S.U.home, k) end
  local t = S.Hero.town()
  for i = 1, #t.plots do if S.Town.at(t, i) then show('spot', S.U.go, 'spot', i) S.U.home('place') show('house', S.U.go, 'house', { t = t.id, i = i }) end end
  t = nil -- it would hold the whole world
  -- the life must be kept and come back whole
  try('save', function() assert(S.save(), 'not saved') end)
  local day, body = S.st.day, S.dump(S.st)
  try('load', function() assert(S.load(), 'not loaded'); assert(S.st.day == day and #S.dump(S.st) == #body, 'another life') end)
  end
end
local reads, sv = S.coldReads, S.saveError
setcap(0)
print(('cap %d: errors %d, reads %d, peak %d at %s, saveError %s'):format(CAP, n, reads, peak * 100 // 145, pw, tostring(sv)))
local l = {} for k, c in pairs(errs) do l[#l + 1] = c .. 'x ' .. k end table.sort(l) for i = 1, math.min(#l, 6) do print('  ' .. l[i]) end
print(n == 0 and not sv and 'heap OK' or 'heap FAILED')
os.exit(n == 0 and not sv and 0 or 1)
