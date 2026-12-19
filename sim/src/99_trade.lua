-- One community job per seven days. A new employer does not reset the cooldown.
local S=Sim
local U,L,A,T,H=S.U,S.L,S.A,S.Town,S.Hero
local M={}
S.Trade=M
local roles={clinic=1,hospital=1,pharmacy=1,police=2,court=2,school=3,college=3,university=3,
  plant=4,workshop=4,factory=4,sawmill=4,paper=5,station=6,bank=7}
local jobs={
  {{'Обойти больных','Visit the sick'},{'Лечение одного близкого в городе. Медицина +1 до следующего понедельника.','Treat one sick contact in town. Care +1 until next Monday.'}},
  {{'Расследовать кражи','Investigate thefts'},{'Безопасность +1 до следующего понедельника. Известность +2.','Safety +1 until next Monday. Fame +2.'}},
  {{'Открытый урок','Public lesson'},{'Умение ребёнка +2, близость +4. Через год о занятии напомнят выпускники.','Child skill +2, bond +4. The class will write back in a year.'}},
  {{'Починить свой дом','Repair your house'},{'Состояние дома +1 без оплаты подрядчика.','Restore one point of condition without hiring a crew.'}},
  {{'Проверить городские счета','Review town accounts'},{'Опубликовать данные о казне и занятости. Известность +4.','Publish treasury and employment figures. Fame +4.'}},
  {{'Оформить проездной','Get a rail pass'},{'Семь дней без платы за поезд из города работы и обратно. Ночлег оплачивается отдельно.','Free rail tickets to and from work for seven days. Overnight stays cost extra.'}},
  {{'Проверить кредитное дело','Review loan file'},{'Кредитный лимит +20% на неделю до округления и общего ограничения.','Credit limit +20% for a week before rounding and the maximum cap.'}},
  {{'Помочь ученику','Help an apprentice'},{'Практика по профессии и известность +1.','Trade practice and +1 fame.'}}}
local function role(h)
  local j=h.job
  local k=j and T.at(S.st.towns[j.town],j.plot)
  local r=k and roles[k.id] or 8
  if r==1 and j.tier<2 or r==3 and j.tier<3 then r=8 end
  return r,k
end
function M.pass(a,b)
  local h=S.st and S.st.hero
  return h and h.job and h.job.town==h.railTown and (h.railUntil or 0)>S.st.day
    and (a==h.railTown or b==h.railTown) and role(h)==6
end
local function service(t,key)
  t.service=t.service or {}
  t.service[key]=S.st.day//7+1
  T.touch(t)
end
local task=A.register('trade_task','trade',{'Дело по профессии','Trade task'},{job=true,mins=120,tire=12,
  test=function(h,t)
    if h.army or h.jail or h.ill or S.st.way then return L('Сейчас вы заняты или больны.','You are busy or sick.') end
    if (h.taskUntil or 0)>S.st.day then return S.F(L('Осталось {1} дн.','Available in {1} days.'),h.taskUntil-S.st.day) end
    if role(h)==4 then
      local v=h.home
      if not v or not v.own or v.town~=t.id or not T.isOpen(t,v.plot) or T.condOf(t.plots[v.plot])>=10 then
        return L('Нужен свой повреждённый жилой дом здесь.','You need a damaged, occupied home here.')
      end
    end
  end,
  run=function(h,t)
    local r,k=role(h)
    h.taskUntil=S.st.day+7
    S.Body.gain(S.Body.jobCraft(k),100)
    if r==1 then
      service(t,'care')
      for _,p in ipairs(h.pp) do
        if p.sick and p.town==t.id then
          p.sick,p.told,p.rel=nil,nil,math.min(100,p.rel+12)
          S.Memory.remember(p,'doctor')
          S.Self.deed('kind')
          return S.People.name(p)..L(' снова здоров.',' has recovered.')
        end
      end
    elseif r==2 then
      service(t,'safe'); S.Self.fame(t.id,2); S.Self.deed('honest')
    elseif r==3 then
      for _,q in ipairs(S.st.fam and S.st.fam.kids or {}) do
        if not q.away and S.st.day-q.b<18*336 then
          q.lv=math.min(100,(q.lv or 5)+2); q.bond=math.min(100,q.bond+4); break
        end
      end
      h.pupils=h.pupils or S.st.day+336
    elseif r==4 then
      local i=h.home.plot
      t.plots[i]=T.setCond(t.plots[i],T.condOf(t.plots[i])+1)
      T.touch(t); S.TownArt.forget()
      return L('Состояние дома','Home condition') .. ' '..T.condOf(t.plots[i])..'/10'
    elseif r==5 then
      local w,e=T.labour(t)
      S.Legacy.dispatch({day=S.st.day,town=t.id,who=H.name(),cash=t.gov,w=w,e=e})
      S.Press.note('life',{'{1}. В казне {2}. Без работы {3} из {4}. Автор — {5}.','{1}. Treasury {2}. Unemployed {3} of {4}. By {5}.'},
        t.id,T.pair(t),S.money(t.gov),w-e,w,H.name())
      S.Self.fame(t.id,4)
    elseif r==6 then h.railTown,h.railUntil=t.id,S.st.day+7
    elseif r==7 then h.auditUntil=S.st.day+7
    else S.Self.fame(t.id,1) end
    return S.T(jobs[r][1])..L(' · выполнено',' · done')
  end})
S.on('night',function()
  local h=S.st.hero
  if h.pupils and h.pupils<=S.st.day then
    h.hasRec,h.pupils=true,nil
    S.Press.note('life',{'Выпускники вспомнили ваш урок и прислали рекомендацию.','Your former students remembered the lesson and sent a reference.'},0)
  end
end)
U.screens.trade_skill=function()
  local h=S.st.hero
  local r=role(h)
  local b={{'h',H.post(h) or L('Профессия','Trade')},{'t',S.T(jobs[r][2])},
    U.action(task,nil,nil,S.T(jobs[r][1]),L('2 ч · силы -12','2 h · energy -12'))}
  if r==7 then b[#b+1]={'r',L('Лимит','Credit limit'),S.money(S.Money.limit())} end
  if r==6 and M.pass(h.town,h.job.town) then b[#b+1]={'s',L('Проездной действует, дн.','Pass valid, days') .. ' '..h.railUntil-S.st.day} end
  return b
end
