-- How often the code is read from the card (01_cold.lua): a day, a week and the main screens of a life in play.
--   SIM_PKG=sim/pkg lua5.4 sim/tests/cold.lua [most reads a day, 1]     POOL=2048: as in the studio
local MOST = tonumber(arg and arg[1]) or 1
local fake, canvas = dofile('sim/tests/fake.lua')({ timers = true, scratch = true, seed = 9 })
fake.files['simlang.txt'] = os.getenv('LANGX') or 'ru'
local collects, collect = 0, fake.gc.collect
fake.gc.collect = function() collects = collects + 1; collect() end
dofile((os.getenv('SIM_PKG') or 'sim/pkg') .. '/index.lua'); on_load(fake)
local S = Sim
if os.getenv('POOL') then S.pool(tonumber(os.getenv('POOL'))) end
local function turn() for _ = 1, 400 do if fake.turn() == 0 then break end end end
turn()
S.Create.reroll(); S.begin(1905, 3, S.Create.p, nil, '15838', 1); turn()
local function heal() local h = S.st.hero; h.dead, h.jail, h.army, h.ill = nil, nil, nil, nil; h.health, h.food = 100, 100; S.st.scenes = {} end
local function count(name, n, fn)
  local r, c, t = S.coldReads, collects, os.clock()
  for k = 1, n do fn(k) end
  local reads = (S.coldReads - r) / n
  print(string.format('%-10s reads %.2f  collections %.2f  ms %.1f  memory %d', name, reads, (collects - c) / n, (os.clock() - t) * 1000 / n, S.memKB()))
  return reads
end
local function look() on_draw(fake, canvas); turn(); on_draw(fake, canvas); assert(not S.err, S.err) end
S.Day.live(28); heal()
local day = count('day', 200, function() S.Day.live(1); heal() end)
count('week', 30, function() S.Day.live(7); heal() end)
count('hero+day', 60, function() S.Day.live(1); heal(); S.U.home('hero'); look() end)
local map
for _, nm in ipairs{ 'hero', 'map', 'place', 'deals', 'journal' } do local r = count(nm, 10, function() S.U.home(nm); look() end); if nm == 'map' then map = r end end
count('tour', 10, function() for _, nm in ipairs{ 'hero', 'map', 'place', 'deals', 'journal' } do S.U.home(nm); look() end end)
-- the inside of the houses, one after another: up to 0.44.0 three files took turns, 25 reads a house
local t, built = S.Hero.town(), {}
for i = 1, #t.plots do if S.Town.at(t, i) then built[#built + 1] = i end end
local house = count('house', #built, function(k) S.U.home('place'); S.U.go('house', { t = t.id, i = built[k] }); look(); S.U.busy = nil end)
local bad = day > MOST and day .. ' reads a day' or map > 3 and map .. ' reads a map' or house > 3 and house .. ' reads a house'
print(bad and 'cold FAILED: ' .. bad or 'cold OK')
os.exit(bad and 1 or 0)
