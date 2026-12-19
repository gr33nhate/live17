-- The two buttons at the top of every screen: live a day, live a week. The hero does what he would do anyway:
-- goes to work, eats, keeps clean and sleeps under the best roof he has. Nothing is bought beyond bread and a bed,
-- and the days stop as soon as something asks for a decision.
local S = Sim
local L, A, Hero, Town = S.L, S.A, S.Hero, S.Town
local D = {}
S.Day = D
local function try(id, i, x) return (A.run(A.by[id], i, x)) end
-- one ordinary day, from now till the morning
function D.one()
  local st, h = S.st, S.st.hero
  local t = Hero.town()
  if h.job and h.job.town == t.id and not h.ill and S.weekday() <= 6 then try('shift') end
  if h.dead then return end
  if h.stock < 3 then try('buy_food', S.Plan and S.Plan.market(t)) end
  if h.food < 40 and h.stock == 0 then if not try('meal') then try('snack') end end
  if h.clean < 30 then try('wash') end
  if h.dead then return end
  if S.Plan and not h.ill then S.Plan.evening(h, t) end
  if h.dead then return end
  if not try('sleep_home') then
    local done = false
    for _, p in ipairs(h.pp) do if not done and try('stay', nil, p) then done = true end end
    if not done and not try('sleep_inn') then try('sleep_out') end
  end
end
