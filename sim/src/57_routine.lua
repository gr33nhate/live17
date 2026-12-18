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
  if h.stock < 3 then try('buy_food') end
  if h.food < 40 and h.stock == 0 then if not try('meal') then try('snack') end end
  if h.clean < 30 then try('wash') end
  if h.dead then return end
  if not try('sleep_home') then
    local done = false
    for _, p in ipairs(h.pp) do if not done and try('stay', nil, p) then done = true end end
    if not done and not try('sleep_inn') then try('sleep_out') end
  end
end
-- why the days should stop now: a reason, or nil
local function alarm(h, was)
  if h.dead then return '' end
  if h.ill and not was.ill then return L('Вы заболели.', 'You have fallen ill.') end
  if was.job and not h.job then return L('Вы остались без работы.', 'You are out of work.') end
  if was.home and not h.home then return L('Вы остались без жилья.', 'You have lost your home.') end
  if h.food <= 0 then return L('Вам нечего есть.', 'You have nothing to eat.') end
  if h.health < 40 and was.health >= 40 then return L('Здоровье на исходе.', 'Your health is failing.') end
end
function D.live(n)
  local st, h = S.st, S.st.hero
  if not h or h.dead then return end
  local cash, day = h.cash + h.bank, st.day
  local stop
  for _ = 1, n do
    local was = { ill = h.ill, job = h.job, home = h.home, health = h.health }
    D.one()
    stop = alarm(h, was)
    if stop then break end
  end
  if h.dead then S.forget(); S.U.home('dead'); return end
  S.save()
  local diff = h.cash + h.bank - cash
  local days = st.day - day
  S.note((stop and stop .. ' ' or '') .. S.F(L('Прошло дней: {1}. Деньги: {2}.', 'Days passed: {1}. Money: {2}.'), days, (diff >= 0 and '+' or '') .. S.money(diff)))
end
