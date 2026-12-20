-- The personal ledger records actual transfers. Moving cash to or from the bank is neutral.
local S = Sim
local U, L, A, H, T, money = S.U, S.L, S.A, S.Hero, S.Town, S.money
local F = {}
S.Funds = F
local names = {
  {'Заработок','Earnings'}, {'Своё дело','Business'}, {'Прочие доходы','Other income'},
  {'Еда','Food'}, {'Жильё','Housing'}, {'Лечение','Healthcare'}, {'Транспорт','Travel'},
  {'Налоги','Taxes'}, {'Учёба','Education'}, {'Проекты','Projects'}, {'Остальные траты','Other costs'}, {'Подработки','Odd jobs'}, {'Ведение дела','Business costs'}, {'Долги и проценты','Debts and interest'}, {'Образ жизни','Lifestyle'}, {'Увлечения','Hobbies'}
}
local group = { living=15, hobby=16, biz=13, wages=13, loan=14, interest=14, debt=14, buy_food=4, meal=4, dine=4, snack=4, coffee=4, rent=5, keep=5, fuel=5, house=5, repair=5,
  doctor=6, ward=6, medicine=6, exam=6, cast=6, cure=6, calldoc=6, medical=6,
  go=7, trip=7, fare=7, ride=7, tax=8, state=8, estate=8, study=9, enrol=9, project=10, build=10, land=10 }
function F.record(st, src, dst, sum, why)
  local debit, credit = src == 'hero' or src == 'bank', dst == 'hero' or dst == 'bank'
  local h = st.hero
  if not h or debit == credit or not h.accounts then return end
  if S.Bio and why~='estate' then S.Bio.record(h,debit,sum) end
  local i = st.day % 28 + 1
  local row = h.accounts[i]
  if not row or row[1] ~= st.day then row = { st.day }; h.accounts[i] = row end
  local k = debit and (group[why] or 11) or why=='gig' and 12 or (why == 'wages' or why == 'bonus' or why == 'salary') and 1
    or (why == 'profit' or why == 'biz' or why == 'dividend') and 2 or 3
  row[k+1] = (row[k+1] or 0) + (debit and -sum or sum)
end
local function init(st)
  local h = st.hero
  if not h.accounts then h.accounts, h.booksFrom = {}, st.day end
  st.level = st.level or 2
end
S.on('begin', function() init(S.st) end)
S.on('load', init)
function F.total()
  local st, rows, net = S.st, {}, 0
  for _, r in pairs(st.hero.accounts or {}) do
    if r[1] > st.day - 28 and r[1] <= st.day then
      for i = 1, #names do
        local v = r[i+1] or 0
        rows[i], net = (rows[i] or 0) + v, net + v
      end
    end
  end
  return net, rows
end
function F.signed(n) return (n > 0 and '+' or '') .. money(n) end
function F.net(t, gross)
  local localTax, stateTax = H.tax(t, gross)
  return gross - localTax - stateTax
end
-- One or four weeks at today's prices. Do not turn the calendar or spend the world's RNG.
function F.forecast(weeks)
  weeks=weeks or 1
  local h, st, town = S.st.hero, S.st, H.town()
  local j, home = h.job, h.home
  local rent, keep, meal, gross, shifts = 0, 0, 0, 0, 0
  if home then
    local t = st.towns[home.town]
    local k = T.at(t, home.plot)
    if k then
      if home.rent then rent = T.rent(t, k, home.plot) end
      if home.flat then rent = rent + A.flatFee(t, home.plot, home.flat) end
      if t == town then keep = S.winter() and 70 or 40 end
      if home.own and S.winter() then keep = keep + S.px(100 + math.min(k.cap,30) * 8) end
    end
  end
  local store = S.Plan.market(town)
  local stock, hunger = h.stock, h.food
  -- Cash arrives on Saturday night. Work after that goes towards the following pay day.
  local pay,due=0,j and j.due or 0
  local pending=j and {town=j.town,plot=j.plot,tier=j.tier,plus=j.plus,wn=j.wn or 0}
  for d = 0, weeks*7-1 do
    if j and j.town == town.id and not h.ill and (st.day + d) % 7 < 6 and (d > 0 or not A.can(A.by.shift)) then
      due=due+S.Work.shiftPay(h,pending)
      pending.wn=pending.wn+1
      shifts = shifts + 1
      hunger = math.max(0, hunger - 10)
    end
    if j and (st.day+d)%7==5 then
      pay=pay+F.net(st.towns[j.town],due)
      gross,due,pending.wn=gross+due,0,0
    end
    if stock < 3 and store then meal = meal + A.costOf(A.by.buy_food, town, store); stock = stock + 14 end
    for _ = 1, 2 do if hunger <= 75 and stock > 0 then hunger = math.min(100, hunger + 35); stock = stock - 1 end end
    hunger = math.max(0, hunger - 40)
  end
  if not j and h.mayor and st.civ and st.civ.of then
    local c=st.towns[st.civ.of.c]
    gross=math.min(weeks*S.Civic.salary(c),math.max(0,c.gov))
    pay=gross
  end
  local living=weeks*S.Living.quote()
  rent,keep=rent*weeks,keep*weeks
  return { living=living, pay = pay, shifts = shifts, rent = rent + keep, food = meal, net = pay - rent - keep - meal - living,
    short = not store and stock < 3, tax = gross - pay }
end
U.screens.budget = function()
  local st, h = S.st, S.st.hero
  local n = math.min(28, st.day - (h.booksFrom or st.day) + 1)
  local net, rows = F.total()
  local b = { {'h', L('Личный бюджет','Personal budget')}, {'r', L('На руках','Cash'), money(h.cash)},
    {'r', L('В банке','Bank'), money(h.bank)}, {'r', L('Долги','Debt'), money((h.debt or 0) + S.Money.owed())},
    {'t', S.F(L('За {1} дн.  {2}','Over {1} days  {2}'), n, F.signed(net))} }
  local month=F.forecast(4)
  local service=S.Money.service(4)
  b[#b+1]={'r',L('Прогноз на 28 дней','28-day outlook'),F.signed(month.net-service)}
  b[#b+1]={'b',L('Платежи по кредитам','Loan payments'),U.link('bank'),money(service)}
  b[#b+1]={'s',L('Четыре обычные недели по текущим ценам за вычетом платежей банку. Без разовых расходов.','Four normal weeks at current prices after loan payments. Excludes one-off costs.')}
  b[#b+1]={'b',L('Уровень расходов','Living expenses'),U.link('living'),money(S.Living.quote())}
  for i, name in ipairs(names) do
    if rows[i] and rows[i] ~= 0 then b[#b+1] = {'r', S.T(name), F.signed(rows[i])} end
  end
  b[#b+1] = {'s', L('Учтены поступления и расходы за последние 28 дней. Переводы между кошельком и банком исключены.',
    'The last 28 days of income and expenses. Bank transfers between your accounts are excluded.')}
  local p = S.Plan.get()
  if p.target > 0 then
    local left = math.max(0, p.target - h.cash - h.bank)
    b[#b+1] = {'r', L('До цели','Still needed'), money(left)}
    if left > 0 and net > 0 and n >= 7 then
      local days = math.ceil(left / net * n)
      b[#b+1] = {'s', S.F(L('При таком темпе ещё примерно {1} дн.', 'At this rate, about {1} days to go.'), days)}
    end
  end
  b[#b+1] = {'g', {L('Цель накоплений','Savings target'), S.Plan.target}, {L('План недели','Week plan'), U.link('week_plan')}}
  b[#b+1] = {'g', {L('Банк','Bank'), U.link('bank')}, {L('Имущество','Property'), U.link('estates')}}
  return b
end
U.dealsMore[#U.dealsMore+1] = { {'Личный бюджет','Personal budget'}, 'budget' }

