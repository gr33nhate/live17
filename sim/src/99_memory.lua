-- What people remember of the hero, and what comes of it years later (0.29.0).
--  * p.mem = { { k = kind, d = day, w = weight 0..100, u = acted on } }: up to five; a light memory fades in three
--    years, a weighty one stays for decades. The last element is the latest memory. Each can trigger once.
--  * p.rs = { tr = trust, rp = respect, fe = fear, gr = gratitude, rs = resentment }, 0..100 each, beside the old
--    p.rel (liking). A person may respect the hero and not like him, owe him and fear him.
--  * Consequences: once a month a grateful person helps when the hero is in need (a word for a post, money, a cure),
--    a wronged one tells the town; at hiring both count where they work (Memory.atPlot, read by 47_rep).
--  * A child whose schooling the hero paid grows up into a doctor, a teacher or a clerk of his own town.
--  Only the living act: the dead are gone from h.pp (55_people), so nobody comes back from the grave.
local S=Sim
local U,L,P,A,T=S.U,S.L,S.People,S.A,S.Town
local clamp,min,max=S.clamp,math.min,math.max
local M={}
S.Memory=M
-- kind: its name, its weight, what it does to the feelings
local KIND={
  assisted={{'Выручили в личном деле','Helped with a personal matter'},38,{gr=4,tr=3}},
  studyGroup={{'Обсуждали книгу','Discussed a book'},40,{tr=6,rp=6}},
  guide={{'Был вашим наставником','Mentored you'},65,{tr=8,rp=5}},
  partners={{'Общее дело','Partnership'},80,{tr=15,rp=10}},
  help={{'Помощь в беде','Help in hard times'},60,{gr=20,tr=5}}, loan={{'Помощь деньгами','Financial help'},50,{gr=10}},
  paid={{'Долг возвращён','Loan repaid'},40,{tr=15}}, refuse={{'Отказ в помощи','Help refused'},50,{rs=15,tr=-5}},
  doctor={{'Лечение','Treatment'},70,{gr=15,rp=5}}, saved={{'Спас жизнь','Saved a life'},95,{gr=40,rp=20,tr=10}},
  betray={{'Предательство','Betrayal'},90,{rs=40,tr=-30}}, threat={{'Угроза','A threat'},70,{fe=30,rs=15}},
  study={{'Оплатил учёбу','Paid for schooling'},90,{gr=35,rp=10,tr=10}}, taught={{'Учил ремеслу','Taught a trade'},80,{gr=20,rp=20}},
  witness={{'Видел ваше преступление','Saw your crime'},90,{rp=-20,fe=10}}, wronged={{'Обида','A wrong'},70,{rs=25}},
  stood={{'Заступился','Stood up for them'},75,{gr=20,rp=15,tr=10}}, rescue={{'Пытался спасти','Tried to save them'},70,{gr=20,rp=10}},
  kept={{'Сдержал слово','Kept his word'},60,{tr=15,gr=5}}, broke={{'Нарушил обещание','Broke a promise'},70,{tr=-25,rs=20}},
}
M.KIND=KIND
local function label(k) return KIND[k] and KIND[k][1] or {'?','?'} end
function M.last(p) return p.mem and p.mem[#p.mem] end
-- Before 0.34.1 the same event could be used independently by the weekly and monthly rules.
S.on('load',function(st)
  for _,p in ipairs(st.hero.pp) do
    local old=p.memory
    if old then
      local m=M.last(p)
      if not p.mem and old.kind and old.day then
        local e=KIND[old.kind]
        m={k=old.kind,d=old.day,w=e and e[2] or 50}
        p.mem={m}
      end
      if m and m.k==old.kind and m.d==old.day then
        if old.used then m.u=m.k=='refuse' and 'peace' or 'ref' end
        m.cold,m.family=old.cold,old.family
      end
      p.memory=nil
    end
  end
end)
function M.feel(p)
  if not p.rs then p.rs={tr=(p.rel or 10)//2,rp=20,fe=0,gr=0,rs=0} end
  return p.rs
end
function M.remember(p,kind,w)
  local e=KIND[kind]
  p.mem=p.mem or {}
  local m={k=kind,d=S.st.day,w=w or (e and e[2]) or 50}
  if #p.mem>=5 then
    local low=1
    for i,x in ipairs(p.mem) do if x.w<p.mem[low].w then low=i end end
    table.remove(p.mem,low)
  end
  p.mem[#p.mem+1]=m
  local f=M.feel(p)
  for k,n in pairs(e and e[3] or {}) do f[k]=clamp((f[k] or 0)+n,0,100) end
  return m
end
local function known(h,p)
  for _,q in ipairs(h.pp) do if p==q then return true end end
end
A.register('help_friend','people',{'Помочь деньгами','Offer financial help'},{
  mins=30, test=function(h,t,i,p)
    if not known(h,p) or p.town~=t.id then return L('Нужно встретиться лично.','Meet in person first.') end
    if (p.helpDay or -336)+336>S.st.day then return L('Уже помогали в этом году.','Already helped this year.') end
    if h.cash<200 then return L('Нужно $2.','You need $2.') end
  end,
  run=function(h,t,i,p)
    S.pay('hero',{t.id,'folk'},200,'gift')
    p.rel,p.last,p.helpDay=math.min(100,p.rel+12),S.st.day,S.st.day
    M.remember(p,'help')
    S.Self.deed('generous'); S.Self.mark('loyal')
    return P.name(p)..L(' запомнит вашу помощь.',' will remember your help.')
  end})
-- Paying for a child's schooling: the child grows up into somebody of the town (M.year)
A.register('pay_school','people',{'Оплатить учёбу','Pay for schooling'},{
  mins=30, test=function(h,t,i,p)
    if not known(h,p) or p.town~=t.id then return L('Нужно встретиться лично.','Meet in person first.') end
    if p.age>17 or p.kin then return L('Учёбу оплачивают детям.','Schooling is paid for children.') end
    if p.edu then return L('Учёба уже оплачена.','Schooling is already paid for.') end
    if h.cash<4000 then return L('Нужно $40.','You need $40.') end
  end,
  run=function(h,t,i,p)
    S.pay('hero',{t.id,'gov'},4000,'gift')
    p.edu,p.rel,p.last=1,min(100,p.rel+20),S.st.day
    M.remember(p,'study')
    S.Self.deed('generous'); S.Rep.add('intel',5,true); S.Rep.add('church',3)
    return P.name(p)..L(' пойдёт учиться. Этого не забудут.',' will go to school. This will not be forgotten.')
  end})
-- what the people who work on a plot make of the hero applying there
function M.atPlot(t,plot)
  local n=0
  for _,p in ipairs(S.st.hero.pp) do
    if p.town==t.id and p.work==plot and not p.kin then
      local f=M.feel(p)
      if f.rs>=30 and f.rs>f.gr then n=n-25 elseif f.gr>=30 or f.tr>=50 then n=n+15 end
    end
  end
  return n
end
local function note(...) S.Press.note('life',...) end
local function needy(h) return S.Self.class(h)<=2 end
function M.week()
  local st,h=S.st,S.st.hero
  for _,p in ipairs(h.pp) do
    local m=M.last(p)
    if m and not m.u and st.day-m.d>=28 then
      if m.k=='refuse' then
        if p.rel>=50 then m.u='peace'; p.rel=math.min(100,p.rel+5)
        elseif not m.cold then m.cold=true; p.rel=math.max(0,p.rel-8) end
      elseif KIND[m.k] and KIND[m.k][3].gr and not h.job and not h.hasRec and not h.mayor and not h.jail and not h.army and p.work>0
        and p.rel>=10 and T.isOpen(st.towns[p.town],p.work) then
        h.hasRec,m.u=true,'ref'
        p.rel=math.min(100,p.rel+6)
        note({'{1} помнит помощь вашей семьи в {2} году. Из города {3} пришла рекомендация на работу.',
          '{1} remembers your family’s help in {2}. A job reference arrived from {3}.'},
          0,P.full(p),st.y0+m.d//336,T.pair(st.towns[p.town]))
      end
    end
  end
  if st.day%28>=7 then return end
  -- once a month: the weighty memories act, once each
  for _,p in ipairs(h.pp) do
    local f=p.rs
    for _,m in ipairs(p.mem or {}) do
      if not m.u and st.day-m.d>=56 and f then
        local t=st.towns[p.town]
        if f.gr>=35 and f.gr>f.rs and p.age>=18 then
          if not h.job and not h.hasRec and not h.mayor and not h.jail and not h.army and p.work>0 and T.isOpen(t,p.work) then
            m.u='ref'; h.hasRec=true
            note({'{1} не забыл{2}, что вы для него сделали ({3}). Зовёт к себе на работу: {4}.','{1} has not forgotten what you did ({3}). Offers you work: {4}.'},0,P.full(p),p.f and 'а' or '',label(m.k),T.at(t,p.work).name)
          elseif needy(h) and m.w>=60 and t.folk>=50 then
            m.u=true
            local n=min(2000,(t.folk or 0)//50)
            if n>0 then S.pay({t.id,'folk'},'hero',n,'gift'); note({'{1} прислал деньги: «Вы мне когда-то помогли». {2}.','{1} sent money: "You helped me once." {2}.'},0,P.full(p),S.money(n)) end
          elseif h.ill and p.town==h.town and p.work>0 and S.Rep.at(t,p.work)=='med' and S.Hero.medicate(h,5) then
            m.u=true
            note({'{1} работает в больнице и лечит вас без очереди.','{1} works at the hospital and treats you without waiting.'},0,P.full(p))
          end
        elseif f.rs>=40 and f.rs>f.gr and m.w>=60 and (m.k=='betray' or m.k=='wronged' or m.k=='threat' or m.k=='refuse') then
          m.u=true
          S.Self.fame(p.town,-4)
          local g=S.Rep.at(t,p.work)
          if g then S.Rep.add(g,-6,true) end
          note({'{1} рассказывает о вас в городе {2}. Старое не забыто.','{1} is talking about you in {2}. The past is not forgotten.'},0,P.full(p),T.pair(t))
        end
      end
    end
  end
end
S.on('week',M.week)
-- once a year memories fade, and a child that went to school grows up into a post of the town
local GROWN={'hospital','clinic','school','university','offices','paper','court'}
S.on('year',function()
  local st,h=S.st,S.st.hero
  if not h or h.dead then return end
  for _,p in ipairs(h.pp) do
    local l=p.mem
    if l then
      for i=#l,1,-1 do
        local m=l[i]
        if m.w<90 then m.w=m.w-5 end
        if m.w<60 and st.day-m.d>3*336 or m.w<=0 then table.remove(l,i) end
      end
    end
    local f=p.rs
    if f then f.fe=max(0,f.fe-3); f.rs=max(0,f.rs-2) end
    local t=st.towns[p.town]
    if p.edu==1 and p.age>=21 and t then
      for _,id in ipairs(GROWN) do
        local plot
        for i=1,#t.plots do local k=T.isOpen(t,i) and T.at(t,i); if k and k.id==id then plot=i; break end end
        if plot then
          p.edu,p.work=2,plot
          note({'{1}, чью учёбу вы оплатили, теперь работает: {2}, город {3}.','{1}, whose schooling you paid for, now works at: {2}, {3}.'},0,P.full(p),T.at(t,plot).name,T.pair(t))
          break
        end
      end
    end
  end
end)
-- a new acquaintance meets the hero as his circle speaks of him (47_rep)
local chance0=P.chance
function P.chance(t,i,odds,important)
  local p=chance0(t,i,odds,important)
  local g=p and S.Rep.at(t,p.work)
  if g then p.rel=clamp(p.rel+S.Rep.get(g)//10,0,100) end
  return p
end
-- a person met in a scene: somebody living in the town, of the age given
function M.meet(t,age)
  local list={}
  for i=1,#t.plots do
    local k=T.isOpen(t,i) and T.at(t,i)
    if k and k.cap>0 then list[#list+1]=i end
  end
  if #list==0 then return end
  -- one met in a moment that matters is never lost for want of room: the most distant acquaintance makes way
  local p
  for retry=1,6 do
    p=P.chance(t,list[S.rnd(#list)],100,true)
    if p then break end
  end
  if p and age then p.age=age; if age<18 then p.work=0 end end
  return p
end
-- the feelings in words
local DIM={{'tr',{'Доверие','Trust'}},{'rp',{'Уважение','Respect'}},{'gr',{'Благодарность','Gratitude'}},{'fe',{'Страх','Fear'}},{'rs',{'Обида','Resentment'}}}
local function much(n) return n>=70 and L('очень сильно','very strong') or n>=40 and L('сильно','strong') or n>=15 and L('немного','some') or L('нет','none') end
U.personMore[#U.personMore+1]=function(b,p)
  if p.rs then
    for _,d in ipairs(DIM) do
      local n=p.rs[d[1]] or 0
      if n>=15 then b[#b+1]={'r',S.T(d[2]),much(n)} end
    end
  end
  if p.mem and #p.mem>0 then
    b[#b+1]={'s',L('История отношений','The story of you two')}
    for _,m in ipairs(p.mem) do b[#b+1]={'t',(S.st.y0+m.d//336)..' · '..S.T(label(m.k))..(m.u and L(' · отозвалось',' · came back') or '')} end
  end
  local m=M.last(p)
  if m then
    if m.family then b[#b+1]={'s',L('Знаком с вашей семьёй.','Knew your family.')} end
    if m.k=='refuse' then
      b[#b+1]={'s',m.u=='peace' and L('Обида прошла.','Grudge settled.') or L('Восстановите близость до 50, чтобы помириться.','Reach 50 closeness to reconcile.')}
    elseif m.u=='ref' then b[#b+1]={'s',L('Помог с рекомендацией.','Sent a job reference.')} end
  end
  if p.town==S.st.hero.town then
    b[#b+1]=U.action('help_friend',nil,p,nil,L('$2 · 30 мин','$2 · 30 min'))
    if p.age<=17 and not p.kin and not p.edu then b[#b+1]=U.action('pay_school',nil,p,nil,L('$40 · 30 мин','$40 · 30 min')) end
  end
end

-- Assign on contact, never when drawing. IDs survive a change of surname and succession.
function M.id(p)
  local st=S.st
  if not p.uid then st.personId=(st.personId or 0)+1; p.uid=st.personId end
  return p.uid
end
function M.protected(p)
  local h=S.st.hero
  if p.uid and h.inc then
    for _,a in ipairs(h.inc.wait) do if a.uid==p.uid then return true end end
  end
  if p.uid and (p.uid==h.pupil or p.uid==h.mentor or p.grad and not p.grad.result) then return true end
  for _,m in ipairs(p.mem or {}) do if m.w>=80 then return true end end
  for _,o in ipairs(h.prom or {}) do if S.Secret.find(o.w)==p then return true end end
  for _,o in ipairs(h.sec or {}) do if not o.pub and S.Secret.find(o.w)==p then return true end end
  for _,uid in pairs(h.job and h.job.team or {}) do if uid==p.uid then return true end end
  return h.arc and h.arc.uid and h.arc.uid==p.uid
end
