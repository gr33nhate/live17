-- Long-lived links use person IDs only. Monthly rolls never consume world randomness.
local S=Sim
local U,L,H,P,A,T=S.U,S.L,S.Hero,S.People,S.A,S.Town
local X={}
S.Pulse=X
-- Honesty, ambition, empathy, risk tolerance, discipline and need for approval.
-- Recompute from the deed trail so old saves immediately have a personality.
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
    local p=S.Secret.find(a)
    return (p and P.name(p) or '')..L(' теперь руководит отделом. Первое поручение — проверить старые табели. У напарника пропущен день.',
      ' now runs the department. You check the old timesheets and spot a missing day for a colleague.')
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
  if p.age<18 or p.mate or p.kin then return end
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
    S.news({'У {1} прибавление в семье.','A new baby for {1}.'},0,P.full(p))
  end
  if working and rank<3 and roll//100000%100<(aim==1 and 8 or 3) then
    rank=rank+1
    if rank==3 and S.Career.member(h,2)==p and not h.chiefDay and S.Scene.push('newchief',{uid=uid}) then
      local team=h.job.team
      team[1],team[2]=uid,team[1]
      h.chiefDay=st.day
    else S.news({'Повышение на службе у {1}.','{1} earned a promotion.'},0,P.full(p)) end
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
    ..L(' · достаток ',' · means ')..p.means..L('/100 · ранг ','/100 · rank ')..(p.work>0 and p.grade or 0)..'/3'
    ..(p.wed and L(' · в браке, детей ',' · married, children ')..(p.children or 0) or '')}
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
