-- Whole lives lived by a bot that does what a careful person would. It must not die young, starve with money in
-- its pocket or get stuck with nothing to do.   lua5.4 sim/tests/lives.lua [lives]
local T = dofile('sim/tests/lib.lua')
local S = Sim
local Town, Hero = S.Town, S.Hero
local LIVES = tonumber(arg and arg[1]) or 30
local fails = 0
local function check(ok, text) if not ok then fails = fails + 1; print('FAIL ' .. text) end end
local died, ages, flags, worst, rich, edu, jobs, moved = {}, {}, {}, 0, 0, { 0, 0, 0, 0 }, 0, 0
local young, days, tiers = 0, 0, { 0, 0, 0, 0, [0] = 0 }
for life = 1, LIVES do
  local st = T.world(life * 104729, ({ 1900, 1925, 1950 })[life % 3 + 1])
  -- a third of the lives begin in a village, a third in a town, a third in the capital
  local start = life % 3 == 0 and 1 or life % 3 == 1 and 12 + life % 8 or 2 + life % 9
  local h = Hero.new(start)
  local bot = { study = life % 2 == 0 and 3 or 1, climb = true }
  while not h.dead and Hero.age() < 85 do
    local f = T.day(bot)
    days = days + 1
    for k in pairs(f) do flags[k] = (flags[k] or 0) + 1 end
    if (h.lostDay or 0) > worst then worst = h.lostDay end
    check((h.lostDay or 0) <= 30, 'life ' .. life .. ': lost ' .. tostring(h.lostDay) .. ' health in a day')
    tiers[h.job and h.job.tier or 0] = tiers[h.job and h.job.tier or 0] + 1
    if st.day % 336 == 0 and st.day // 336 == 20 then rich = rich + h.cash + h.bank end
  end
  local d = h.dead or { cause = 'alive', age = Hero.age() }
  died[d.cause] = (died[d.cause] or 0) + 1
  ages[#ages + 1] = d.age
  if d.age < 55 then young = young + 1; print(string.format('  life %d: died at %d of %s in %s (pop %d), cash %d, job %s', life, d.age, d.cause, Town.name(Hero.town()), Town.pop(Hero.town()), h.cash, tostring(h.job ~= nil))) end
  edu[h.edu + 1] = edu[h.edu + 1] + 1
  moved = moved + (bot.moves or 0)
end
table.sort(ages)
local list = {}
for k, v in pairs(died) do list[#list + 1] = k .. ' ' .. v end
table.sort(list)
print(string.format('lives %d: median age at death %d, youngest %d; died under 55: %d', LIVES, ages[#ages // 2 + 1], ages[1], young))
print('ended by: ' .. table.concat(list, ', '))
list = {}
for k, v in pairs(flags) do list[#list + 1] = string.format('%s %.2f%%', k, v * 100 / days) end
table.sort(list)
print('days when something basic could not be done: ' .. table.concat(list, ', '))
print(string.format('days by post: none %d%%, labourer %d%%, skilled %d%%, specialist %d%%, chief %d%%', tiers[0] * 100 // days, tiers[1] * 100 // days, tiers[2] * 100 // days, tiers[3] * 100 // days, tiers[4] * 100 // days))
print(string.format('schooling at the end: none %d, school %d, college %d, university %d; moves per life %.1f; savings at 37: $%d; worst day: -%d health', edu[1], edu[2], edu[3], edu[4], moved / LIVES, rich // LIVES // 100, worst))
check(young <= LIVES // 15, 'too many careful lives end before 55: ' .. young)
check((flags.street or 0) * 100 / days < 3, 'a careful life sleeps in the street too often')
check((flags.nofood or 0) * 100 / days < 1, 'a careful life goes hungry too often')
check((flags.noroom or 0) * 100 / days < 1, 'a careful life finds no room to rent too often')
print(fails == 0 and 'lives OK' or 'lives FAILED: ' .. fails)
os.exit(fails == 0 and 0 or 1)
