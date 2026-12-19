-- A dilemma is offered only while both bills actually compete for the same money.
local S=Sim
local L,F,Scene=S.L,S.Family,S.Scene
local function family(a)
  local p=S.Secret.find({uid=a.uid})
  local k=S.st.fam and S.st.fam.kids[a.child]
  if p and p.kin and p.sick and k and not k.away and F.age(k)<18 then return p,k end
end
local function school(k)
  k.bond=math.min(100,k.bond+8)
  k.lv=math.min(60,(k.lv or 5)+3)
  F.lift(k,4)
end
local function cure(p)
  p.sick,p.told=nil,nil
  S.Memory.remember(p,'doctor')
  p.rel=math.min(100,p.rel+8)
end
local function option(n,label)
  local function can(a)
    local h=S.st.hero
    if n==4 then return end
    if not family(a) then return L('Обстоятельства изменились.','Circumstances changed.') end
    if h.cash<a.cost then return L('Не хватает денег.','Not enough money.') end
    if n==3 and S.Check.sk('med')<15 and not (h.reading and (h.reading[51] or 0)>=3) then
      return L('Медицина от 15 или три чтения лечебника.','Requires Medicine 15 or three readings of Home doctor.')
    end
  end
  return {label,function(a)
    local p,k=family(a)
    local h=S.st.hero
    if not p or can(a) then return L('Срок прошёл.','The deadline passed.') end
    if n==4 then
      for _,q in ipairs(h.pp) do
        if q~=p and q.town==h.town and q.rs and q.rs.gr>=35 then
          q.rs.gr=q.rs.gr-35; cure(p)
          return L('Старый знакомый отвёз родителя к врачу. На курсы придётся записаться позже.','An old friend took your parent to the doctor. Classes must wait.')
        end
      end
      S.Mind.change(h,8)
      return L('Оба счёта отложены. Болезнь осталась.','Both bills wait. The illness remains.')
    end
    S.pay('hero',{n==1 and p.town or h.town,'biz'},a.cost,n==1 and 'doctor' or 'study')
    if n==1 then
      cure(p); k.bond=math.max(0,k.bond-3)
      return L('Врач помог. Место на курсах досталось другому.','The doctor helped. Another child got the place.')
    end
    school(k)
    if n==2 then
      S.Mind.change(h,6)
      return L('Учёба оплачена. Родителю всё ещё нужна помощь.','Tuition paid. Your parent still needs care.')
    end
    local r,odds,parts=S.Check.roll({s={4,8},sk='med',dom='med',d=18},'familyCare')
    S.Mind.change(h,10)
    if r>=0 then cure(p) end
    return (r>=0 and L('Лечение удалось.','The treatment worked.') or L('Врач ещё нужен.','A doctor is still needed.'))..'\n'..S.Check.say(r,odds,parts)
  end,can=can}
end
Scene.def('twoBills',{
  t={'Два счёта','Two bills'},who=function(a) return family(a) end,
  x=function(a)
    local p,k=family(a)
    if not p then return L('Семья справилась без вас.','The family managed without you.') end
    return S.F(L('За визит врача просят {1}. Столько же стоят курсы для ребёнка. {2} ждёт ответа сегодня. Денег хватит на одно.',
      'A doctor’s visit costs {1}. Tuition costs the same. {2} needs an answer today. You can afford one bill.'),S.money(a.cost),F.kidName(k))
  end,
  o={option(1,{'Оплатить врача','Pay the doctor'}),option(2,{'Записать на курсы','Pay tuition'}),
    option(3,{'Оплатить учёбу и лечить дома','Pay tuition and treat at home'}),option(4,{'Искать помощь у знакомых','Ask friends for help'})}})
function S.Household.bills(telegram)
  local h,st=S.st.hero,S.st
  if not st.fam or h.dead or h.army or h.jail or st.way or Scene.waiting()>0 or (h.nextBills or 0)>st.day then return end
  local cost=S.px(450)
  if h.cash<cost or h.cash>=2*cost then return end
  for _,p in ipairs(h.pp) do
    if (p.kin==1 or p.kin==2) and (telegram==p or not telegram and p.sick) and p.town==h.town then
      for i,k in ipairs(st.fam.kids) do
        if not k.away and F.age(k)>=7 and F.age(k)<18 then
          if Scene.push('twoBills',{uid=S.Memory.id(p),child=i,cost=cost}) then
            p.sick=true; h.nextBills=st.day+336; return true
          end
          return
        end
      end
    end
  end
end
S.on('week',function() S.Household.bills() end)
