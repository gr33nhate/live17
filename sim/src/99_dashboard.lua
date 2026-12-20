-- Shortcuts use the normal action checks, including opening hours and travel restrictions.
local S = Sim
local U, L, H, T, A = S.U, S.L, S.Hero, S.Town, S.A
local D = {}
S.Dashboard = D
local function link(label,screen,arg) return {label,function() U.go(screen,arg) end} end
function D.rows(b,h,t)
  local st, home, story = S.st,h.home,S.st.story
  local here = home and home.town == t.id
  local cond = here and home.own and T.condOf(t.plots[home.plot])
  local p = S.Plan.get()
  if story and not story.off and not story.ended and S.Story.def() then
    local aim, title = S.Story.aimText(), S.T(S.Story.def().t)
    if story.id == 'rebuild' and story.ch == 1 and not story.pend then
      local n = home and home.own and home.town == story.home and T.condOf(st.towns[story.home].plots[home.plot]) or 0
      title = L('Поднять город','Rebuild town')
      aim = S.F(L('Смены {1}/18 или дом {2}/4','Shifts {1}/18 or home {2}/4'),story.localSh or 0,n)
    end
    if story.id=='rebuild' and story.ch==1 and not story.pend then
      b[#b+1] = {'b',title,U.link('fate'),aim}
    else
      b[#b+1] = {'b',aim and aim~='' and aim or title,function() U.go(story.pend and 'story' or 'fate') end}
    end
  elseif p.target > 0 then
    b[#b+1] = {'b',L('Накопления','Savings'),U.link('budget'),S.money(h.cash+h.bank)..' / '..S.money(p.target)}
  else
    b[#b+1] = {'b',L('Семья и имущество','Family and property'),U.link('legacy'),L('Планы и наследие','Plans and legacy')}
  end
  local work = {h.job and L('Работа','Work') or L('Найти работу','Find work'),function() S.Work.resetTab(); U.go('work') end}
  local roof = link(here and L('Жильё','Home') or L('Найти ночлег','Find a bed'),'home')
  local first,second = work,roof
  if h.ill or h.inj or h.health < 40 then first=link(L('Лечение','Treatment'),'clinic')
  elseif S.Law.case(S.W.natOf(t)) then first=link(L('К суду','Court case'),'law')
  elseif h.cash < 20 and (not h.job or A.can(A.by.shift)) then first=link(L('Подработать','Odd jobs'),'gigs')
  elseif not here then first,second=roof,work
  elseif h.job and not A.can(A.by.shift) then first={L('Начать смену','Start shift'),U.action('shift')[3]}
  elseif h.stock < 3 then first=link(L('Купить еду','Buy food'),'cat','food')
  elseif h.clean<20 then first=link(L('Помыться','Wash'),'cat','rest') end
  if cond and cond > 0 and cond < 10 then second=link(L('Ремонт дома','Repair home'),'repair',{t=t.id,i=home.plot}) end
  b[#b+1] = {'g',first,second}
  b[#b+1]={'g',link(L('Сводка','Overview'),'overview'),link(L('Быстрые действия','Shortcuts'),'shortcuts')}
  for _,id in ipairs(h.favs or {}) do b[#b+1]=U.action(id) end
  b[#b+1] = {'bar',L('Здоровье','Health'),h.health}
  b[#b+1] = {'bar',L('Силы','Energy'),h.energy}
  b[#b+1] = {'bar',L('Сытость','Fullness'),h.food}
  b[#b+1] = {'bar',L('Настроение','Mood'),h.mood}
  b[#b+1] = {'bar',L('Чистота','Cleanliness'),h.clean}
  b[#b+1] = {'t',S.F(L('Еда на {1} дн. · {2} порц. · банк {3}','Food for {1} days · {2} meals · bank {3}'),h.stock//2,h.stock,S.money(h.bank))}
  b[#b+1] = {'g',link(L('План недели','Week plan'),'week_plan'),link(L('Бюджет','Budget'),'budget')}
  local sleep = here and not A.can(A.by.sleep_home) and {L('Лечь спать','Go to bed'),U.action('sleep_home')[3]} or link(L('Ночлег','Bed'),'home')
  local meal = link(L('Купить еду','Buy food'),'cat','food')
  if first[1]==meal[1] then meal=link(L('Здоровье','Health'),'body') end
  b[#b+1] = {'g',meal,sleep}
  local housing = first==roof or second==roof
  local working = first==work or second==work
  b[#b+1] = {'g',housing and link(L('Наследие','Legacy'),'legacy') or link(L('Жильё','Home'),'home'),
    working and link(L('Сравнить города','Compare towns'),'compare') or link(L('Работа','Work'),'work')}
end

local sorts = {{'Доход','Take-home'},{'Аренда','Rent'},{'Больница','Hospital'},{'Родные','Relatives'},{'Моя профессия','My trade'},{'Безопасность','Safety'}}
local function metrics(t)
  local h = S.st.hero
  local sc = S.Civic.scales(t)
  local r = {id=t.id,jobs=0,pay=0,same=0,kin=0,care=sc.care,safe=sc.safe,hospital=T.has(t,'heal2')}
  local j = h.job
  local skill = j and S.Body.jobCraft(T.at(S.st.towns[j.town],j.plot))
  for _,v in ipairs(H.vacancies(t)) do
    if not H.unfit(v.tier,t,v.plot) then
      r.jobs = r.jobs+1
      if skill and skill == S.Body.jobCraft(T.at(t,v.plot)) then r.same=r.same+1 end
      r.pay = math.max(r.pay,S.Work.weekPay(h,{town=t.id,plot=v.plot,tier=v.tier}))
    end
  end
  r.pay = S.Funds.net(t,r.pay)
  for i=1,#t.plots do
    if T.roomAt(t,i) then
      local rent = T.rent(t,T.at(t,i),i)
      if not r.rent or rent < r.rent then r.rent=rent end
    end
  end
  for _,p in ipairs(h.pp) do if (p.kin or p.mate) and p.town==t.id then r.kin=r.kin+1 end end
  r.score = {r.pay,-(r.rent or 100000000),(r.hospital and 20 or 0)+r.care,r.kin,skill and r.same or r.jobs,r.safe}
  return r
end
function D.compare(sort)
  if ctx.budget and ctx.budget.extend then pcall(ctx.budget.extend,ctx.budget,20000) end
  local rows = {}
  for _,t in ipairs(S.st.towns) do rows[#rows+1]=metrics(t) end
  table.sort(rows,function(a,b)
    if a.score[sort] == b.score[sort] then return a.id<b.id end
    return a.score[sort]>b.score[sort]
  end)
  return rows
end
U.screens.compare = function(sort)
  sort = sorts[sort] and sort or 1
  local b={{'h',L('Сравнить города','Compare towns')}}
  for i=1,6,2 do
    local pair={'g'}
    for j=i,i+1 do
      pair[#pair+1]={j==5 and not S.st.hero.job and L('Вакансии','Openings') or S.T(sorts[j]),function() U.stack[#U.stack][2]=j; U.page=1 end,sort==j}
    end
    b[#b+1]=pair
  end
  b[#b+1]={'s',L('Вакансии · на руки за неделю · аренда · медицина','Jobs · best weekly net · rent · care')}
  for _,r in ipairs(D.compare(sort)) do
    local title = T.name(S.st.towns[r.id])
    if sort==4 then title=title..' · '..r.kin elseif sort==5 then title=title..' · '..r.score[5] elseif sort==6 then title=title..' · '..r.safe..'/10' end
    local info = r.jobs..' · '..(r.jobs>0 and S.money(r.pay) or '—')..' · '..(r.rent and S.money(r.rent) or '—')..' · '..r.care..'/10'..(r.hospital and ' +' or '')
    b[#b+1]={'b',title,function() U.go('city_card',r.id) end,info}
  end
  return b
end
U.screens.city_card = function(id)
  local t = S.st.towns[id] or H.town()
  local r, h = metrics(t), S.st.hero
  local mins = S.W.reach(h.town)[t.id]
  local b={{'h',T.name(t)}, {'r',L('Подходящих мест','Suitable jobs'),tostring(r.jobs)},
    {'r',L('По профессии','In current trade'),h.job and tostring(r.same) or '—'},
    {'r',L('На руки до','Net pay up to'),S.money(r.pay)}, {'r',L('Комната от','Rooms from'),r.rent and S.money(r.rent) or '—'},
    {'r',L('Медицина','Care'),r.care..'/10'..(r.hospital and L(' · больница',' · hospital') or '')},
    {'r',L('Безопасность','Safety'),r.safe..'/10'}, {'r',L('Родные','Relatives'),tostring(r.kin)},
    {'b',L('История города','Town history'),function() U.go('local_history',t.id) end},
    {'b',L('На карте','On map'),function() local m=S.Map; m.sel,m.center,m.big=t.cells[1],t.cells[1],false; U.home('map') end}}
  if t.id==h.town then b[#b+1]={'b',L('Работа','Work'),function() S.Work.resetTab(); U.go('work') end}
  elseif mins then b[#b+1]={'b',L('Проложить путь','Plan trip'),function() U.go('trip',t.id) end,S.span(mins)} end
  return b
end
U.dealsMore[#U.dealsMore+1]={{'Сравнить города','Compare towns'},'compare'}
