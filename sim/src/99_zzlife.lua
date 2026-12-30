-- Long-lived links use person IDs only. Monthly rolls never consume world randomness.
local S=Sim
local U,L,H,P,A,T=S.U,S.L,S.Hero,S.People,S.A,S.Town
local X={}
S.Pulse=X
-- Honesty, ambition, empathy, risk tolerance, discipline and need for approval.
-- The personality is worked out from the trail of deeds and is not kept in the save.
function X.trait(i)
  local t=S.Self.trail
  local h=S.st.hero
  return S.clamp(i==1 and t('honest')
    or i==2 and t('diligent')+math.min(3,h.skill//20)-t('modest')
    or i==3 and t('kind')+t('generous')
    or i==4 and t('brave')-t('careful')
    or i==5 and t('diligent')+t('careful')
    or t('vain')+t('loyal'),-6,6)
end
local axes={5,2,3,6,4,1,4,5}
function X.edge(g)
  return X.trait(axes[g])
end
local function bond(a,n)
  local p=S.Secret.find(a)
  if p then p.rel=S.clamp(p.rel+n,0,100) end
end
local function patient()
  if X.trait(3)<2 and X.trait(1)<3 then return L('Нужны примеры доброты или честности.','Show empathy or honesty first.') end
end
S.Scene.def('newchief',{
  t={'Вчера за соседним столом','Yesterday at the next desk'},
  who=S.Secret.find,
  x=function(a)
    return L('Ваш напарник теперь руководит отделом. Первое поручение — проверить старые табели. У напарника пропущен день.',
      'Your colleague now runs the department. You check the old timesheets and spot a missing day for a colleague.')
  end,
  o={
    {{'Сообщить как есть','Report the gap'},function(a)
      S.Self.mark('honest'); bond(a,4)
      return L('Руководитель ценит вашу точность.','Your supervisor values your accuracy.')
    end},
    {{'Дописать смену','Add a shift'},function(a)
      S.Self.mark('crook'); bond(a,-8); S.Mind.change(S.st.hero,5)
      return L('Цифры не сошлись. Доверие подорвано.','The figures did not add up. Trust suffered.')
    end},
    {{'Сверить с записями врача','Check the clinic records'},function(a)
      S.Self.mark('kind'); bond(a,9); S.Check.learn('probe',2)
      return L('Это больничный. Зарплату сохранили.','Sick leave. Your colleague keeps the pay.')
    end,can=patient}
  }})
local function advance(p,h,month)
  if not p.age or p.age<18 or p.mate or p.kin or not p.work then return end
  local st=S.st
  local uid=S.Memory.id(p)
  local roll=S.hash(st.seed,uid,month,731)
  -- career, family or savings. Wealth is a living-standard index, not a second cash ledger.
  local aim=p.aim or S.hash(st.seed,uid,77)%3+1
  p.aim=aim
  local working=p.work>0
  local rank=working and (p.grade or 1) or 0
  local old=p.means or 45
  p.means=S.clamp(old+(working and rank+1 or -4)+(aim==3 and 1 or 0)+roll%9-5-(p.children or 0),0,100)
  if old<80 and p.means>=80 or old>15 and p.means<=15 then
    S.news(p.means>=80 and {'У {1} дела идут в гору.','{1} is doing well.'} or {'У {1} кончились сбережения.','{1} ran out of savings.'},0,P.full(p))
  end
  if not p.wed and roll//10%100<(aim==2 and 5 or 2) then
    p.wed=month
    S.news(p.ex and {'У вашей прежней любви новая семья. {1}.','Your ex has remarried. {1}.'} or {'Свадьба у знакомых. {1}.','Wedding news. {1}.'},0,P.full(p))
  elseif p.wed and month-p.wed>=10 and p.age<45 and (p.children or 0)<3 and roll//1000%100<(aim==2 and 4 or 2) then
    p.children=(p.children or 0)+1; p.wed=month
    S.news({'{1}: прибавление в семье.','A new baby for {1}.'},0,P.full(p))
  end
  if working and rank<3 and roll//100000%100<(aim==1 and 8 or 3) then
    rank=rank+1
    if rank==3 and S.Career.member(h,2)==p and not h.job.chiefDay and S.Scene.push('newchief',{uid=uid}) then
      local team=h.job.team
      team[1],team[2]=uid,team[1]
      h.job.chiefDay=st.day
    else S.news({'{1}: повышение на службе.','{1} earned a promotion.'},0,P.full(p)) end
  end
  p.grade=math.max(1,rank)
  if p.town==h.town and p.rel+X.trait(1)+X.trait(3)>=65 and p.means>=55 and h.stock<3 and roll%4==0 then
    p.means=p.means-6; h.stock=h.stock+2
    S.news({'{1} делится ужином. Еды +2.','{1} shares supper. Food +2.'},0,P.full(p))
  end
end
X.advance=advance
S.on('week',function()
  local st=S.st
  local h=st.hero
  if st.day%28~=0 or not h or h.dead then return end
  for _,t in ipairs(st.towns) do
    local workers,_,jobs=T.labour(t)
    t.scarcity=jobs>workers and math.min(10,(jobs-workers)*20//jobs) or nil
  end
  for _,p in ipairs(h.pp) do advance(p,h,st.day//28) end
end)
function X.about(b,p)
  if p.sibling then b[#b+1]={'s',p.f and L('Сестра','Sister') or L('Брат','Brother')} end
  if not p.aim or p.mate then return end
  b[#b+1]={'s',(p.aim==1 and L('Цель — карьера','Goal — career') or p.aim==2 and L('Цель — семья','Goal — family') or L('Цель — достаток','Goal — savings'))
    ..L(' · достаток',' · means')..' '..p.means..L('/100 · ранг','/100 · rank')..' '..(p.work>0 and p.grade or 0)..'/3'
    ..(p.wed and L(' · в браке, детей',' · married, children')..' '..(p.children or 0) or '')}
end
S.Scene.def('division',{
  t={'Спор о наследстве','Disputed estate'},who=S.Secret.find,
  x={'Родня считает раздел несправедливым. Просят десятую часть ваших наличных.','The family contests the division and asks for a tenth of your cash.'},
  o={
    {{'Поделиться','Share'},function(a)
      local h=S.st.hero
      S.pay('hero',{h.town,'folk'},math.max(1,h.cash//10),'gift')
      bond(a,20); S.Self.mark('generous')
      return L('Семья приняла раздел.','The family accepted the split.')
    end,can=function() if S.st.hero.cash<1 then return L('Нет наличных.','No cash.') end end},
    {{'Оставить всё себе','Keep everything'},function(a)
      bond(a,-25); S.Self.mark('greedy'); S.Mind.change(S.st.hero,8)
      return L('Родня затаила обиду.','Your relatives resent you.')
    end},
    {{'Открыть семейные книги','Open the family books'},function(a)
      bond(a,10); S.Self.mark('honest')
      return L('Старые счета объяснили разницу.','Old bills explain the difference.')
    end,can=function(a) if not a.trust then return patient() end end}
  }})
function X.inherit(old,h,k,far,sibs)
  local st=S.st
  local r=st.heritage[#st.heritage]
  r.heir=k and (k.f and 1 or 2) or far and 3 or 4
  local firms=0
  for key,f in pairs(st.biz and st.biz.f or {}) do
    local t=st.towns[key//1000]
    if t and S.Biz.of(t,key%1000) then f.family=true; firms=firms+1 end
  end
  r.firms=firms
  if not k then return end
  local cause=old.dead.cause
  h.pred=(cause=='heart' or cause=='sugar') and cause or old.pred
  if old.skill>=50 then h.skill=math.min(65,h.skill+5); h.talent=true end
  for _,p in ipairs(sibs) do
    if p.contest or firms>0 and p.rel<55 then
      S.Scene.push('division',{uid=S.Memory.id(p),trust=p.rel>=65})
      break
    end
  end
end
local branch={{'дочь','daughter'},{'сын','son'},{'дальняя родня','distant kin'},{'супруги','spouses'}}
function X.tree(b,h)
  for _,p in ipairs(h.pp) do
    if p.sibling then b[#b+1]={'b',P.name(p),function() U.go('person',p) end,p.f and L('Сестра','Sister') or L('Брат','Brother')} end
  end
  if h.pred then b[#b+1]={'s',(h.pred=='heart' and L('Семейный риск болезней сердца','Family heart risk') or L('Семейный риск диабета','Family diabetes risk'))..
    L(' выше при стрессе от 60 или сытости ниже 30.',' rises at stress 60 or fullness below 30.')} end
  if h.talent then b[#b+1]={'s',L('Семейное мастерство дало +5 к навыку.','Family expertise gave +5 skill.')} end
  for _,r in ipairs(S.st.heritage or {}) do
    b[#b+1]={'t',(r.person and P.name(r.person) or r.who)..(r.heir and ' → '..S.T(branch[r.heir]) or '')
      ..((r.firms or 0)>0 and L(' · семейных дел',' · family firms')..' '..r.firms or '')}
  end
  table.insert(b,2,{'g',{L('Наследие','Legacy'),U.link('legacy')},{L('Завещание','Will'),U.link('testament')}})
end
-- Only actions safe to repeat without an object, person or amount are pinnable.
local ids=' shift read walk stroll wash buy_food meal pray sport doctor medicine sleep_home '
local function pos(list,id)
  for i,k in ipairs(list or {}) do if k==id then return i end end
end
function X.recent(id)
  if not id or not ids:find(' '..id..' ',1,true) then return end
  local h=S.st.hero
  local list=h.lastActs or {}
  h.lastActs=list
  local i=pos(list,id)
  if i then table.remove(list,i) end
  table.insert(list,1,id)
  list[5]=nil
end
U.screens.shortcuts=function()
  local h=S.st.hero
  local b={{'h',L('Быстрые действия','Shortcuts')}}
  if h.lastActs then
    b[#b+1]={'s',L('Недавние','Recent')}
    for _,id in ipairs(h.lastActs) do b[#b+1]=U.action(id) end
  end
  b[#b+1]={'t',L('Закрепите до двух действий на главной. Повторное нажатие уберёт кнопку.','Pin up to two actions on the home screen. Tap again to unpin.')}
  for id in ids:gmatch('%S+') do
    local i=pos(h.favs,id)
    b[#b+1]={'b',(i and '- ' or '+ ')..S.T(A.by[id].name),function()
      local list=h.favs or {}
      if i then table.remove(list,i) elseif #list<2 then list[#list+1]=id end
      h.favs=list
    end,nil,not i and h.favs and #h.favs>=2 and L('Сначала снимите одну кнопку.','Unpin another action first.') or nil}
  end
  return b
end
U.screens.overview=function()
  local st,h=S.st,S.st.hero
  local b={{'h',L('Сводка','Overview')}}
  local function row(name,link,info) b[#b+1]={'b',name,U.link(link),info} end
  if h.ill or h.inj or h.health<40 then row(L('Нужно лечение','Treatment needed'),'clinic') end
  if (h.burnout or 0)>=60 then row(L('Выгорание. Снизить темп','Burnout. Adjust pace'),'week_plan') end
  if h.stock<3 then b[#b+1]=U.action('buy_food',nil,nil,L('Мало еды. Пополнить запас','Low food. Restock')) end
  if not h.home then row(L('Нужен ночлег','Find a bed'),'home') end
  if (h.stress or 0)>=60 then row(L('Высокий стресс','High stress'),'schedule') end
  if st.story and st.story.pend and not st.story.off then row(L('Ждут решения','Pending decision'),'story') end
  if st.wk and (st.wk.rem or 0)>0 then row(L('Продолжить план','Resume plan'),'week_plan',st.wk.rem..L(' дн.',' d')) end
  local due,late=S.Money.service(4)
  if late>0 then row(L('Просрочка по кредиту','Loan overdue'),'bank') end
  local days
  for _,o in ipairs(h.prom or {}) do days=math.min(days or o.due,o.due) end
  row(L('Обязательства','Duties'),'duties',days and math.max(0,days-st.day)..L(' дн.',' d') or nil)
  row(L('Прогноз на 28 дней','28-day outlook'),'budget',S.Funds.signed(S.Funds.forecast(4).net-due))
  if H.town().scarcity then b[#b+1]={'s',L('Нехватка кадров. На квалифицированной работе +','Staff shortage. Skilled pay +')..H.town().scarcity..'%'} end
  row(L('Семейное древо','Family tree'),'tree')
  row(L('Настройки плана','Plan settings'),'stops')
  row(L('Память и версия','Memory and version'),'performance')
  b[#b+1]={'t',L('Последние периоды по плану','Recent planned periods')}
  for _,r in ipairs(h.reviews or {}) do
    b[#b+1]={'r',L('Дни','Days')..' '..(r[1]+1)..'–'..(r[1]+r[2]),S.Funds.signed(r[3])}
    b[#b+1]={'s',S.F(L('Здоровье {1} · настрой {2} · навык {3} · стресс {4}','Health {1} · mood {2} · skill {3} · stress {4}'),r[4],r[5],r[6],r[7])}
  end
  return b
end
U.screens.performance=function()
  return {{'h','Life17 '..S.ver},
    {'r',L('Память Lua','Lua heap'),S.memKB()..' KiB'},
    {'r',L('Пик при переходах','Screen peak'),S.Log.peak..' KiB'},
    {'s',S.Log.at..' · '..tostring(S.bankMode)},
    {'b',L('Журнал ошибок','Error log'),U.link('log')},
    {'b',L('Освободить временные данные','Collect garbage'),function() S.collect() end}}
end
