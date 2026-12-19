-- 0.31. Exercise the same actions, scene buttons and storage as the reader.
local pkg=os.getenv('SIM_PKG') or 'sim/pkg'
dofile('sim/tests/strict.lua')
local fake,canvas=dofile('sim/tests/fake.lua')({timers=true,seed=9})
dofile(pkg..'/index.lua')
on_load(fake)
local S=Sim
local U,A,T=S.U,S.A,S.Town
local function idle()
  for _=1,300 do if fake.turn()==0 then return end end
  error('timer loop')
end
local function life(origin,level)
  S.Create.reroll()
  S.Create.p.age,S.Create.size,S.Create.level=17,3,level or 2
  S.begin(1910,3,S.Create.p,origin,'777',1)
  idle()
  if origin then assert(S.Story.choose(1)) end
  U.home('hero')
  assert(not S.err,S.err)
  return S.st.hero,S.Hero.town(),S.st
end
local function draw(name,arg)
  U.home(name,arg)
  on_draw(fake,canvas)
  assert(not S.err,S.err)
  assert(canvas.issued()<=1024,name)
  for _,b in ipairs(U.screens[name](arg)) do
    if b[1]=='b' and b[4] then
      local room=410-U.width(b[4],16)
      for word in b[2]:gmatch('%S+') do
        assert(U.width(word,20)<=room,name..' overlap: '..b[2]..' / '..b[4])
      end
    end
  end
end
local function plot(t,kind)
  for i=1,#t.plots do
    if T.isOpen(t,i) and T.at(t,i).id==kind then return i end
  end
  return assert(T.build(t,S.K.by[kind],true,1))
end
local function hire(t,kind,tier)
  S.Hero.hire(t,plot(t,kind),tier)
end
-- A fixed labour market and no bonuses. Same rates under either language bank.
do
  local h,t=life()
  local factory,tavern=plot(t,'factory'),plot(t,'tavern')
  h.skill=0
  for _,ru in ipairs{true,false} do
    S.setLang(ru)
    for _,v in ipairs{{tavern,301,1,396},{factory,301,1,643},{factory,301,2,1073},{factory,305,2,1073}} do
      local i=v[2]
      local old=t.plots[i]
      t.plots[i]=t.plots[v[1]]
      local j={town=t.id,plot=i,tier=v[3]}
      local sum=0
      for n=0,5 do j.wn=n; sum=sum+S.Work.shiftPay(h,j,2) end
      assert(sum==v[4] and sum==S.Work.weekPay(h,j,2),sum)
      t.plots[i]=old
    end
  end
  S.setLang(true)
  print('OK six shifts pay the full quote for four posts in RU and EN')
end
local function reload()
  assert(S.save() and S.load())
  return S.st.hero,S.Hero.town(),S.st
end
local function choose(n)
  U.home('scene')
  for _,b in ipairs(U.screens.scene()) do
    if b[1]=='b' then
      n=n-1
      if n==0 then assert(not b[5],b[5]); b[3](); return end
    end
  end
  error('missing choice')
end
do
  local h,t,st=life()
  local p=assert(S.Memory.meet(t,27))
  local function loan(n) S.Secret.promise(p,'money',7,n) end
  loan(10); loan(1)
  h.cash=100
  assert(A.can(A.by.repay_promise,nil,p))
  st.scenes={}
  for _=1,6 do assert(S.Scene.push('remind',{i=1})) end
  S.Secret.week()
  assert(not h.prom[1].told and not h.prom[2].told)
  st.scenes={}
  S.Secret.week()
  assert(#st.scenes==2)
  local page=st.scenes[1].a
  assert(page.uid==h.prom[2].uid)
  h.cash=600
  assert(A.run(A.by.repay_promise,nil,p) and h.cash==200)
  assert(S.Scene.defs.remind.who(page)==p and #h.prom==1)
  assert(A.run(A.by.repay_promise,nil,p) and h.cash==160)
  assert(not S.Scene.defs.remind.who(page))
  S.Secret.promise(p,'visit',0)
  local count=S.Check.n('kept')
  st.day=st.day+1; S.Secret.week()
  assert(S.Check.n('kept')==count and #h.prom==0)
  S.Secret.promise(p,'visit',1); st.day=st.day+1; S.Secret.week()
  assert(S.Check.n('kept')==count+1)
  for _=1,6 do loan(2) end
  st.scenes={}; S.Scene.push('rpg',{k='loan'})
  assert(U.screens.scene()[4][5] and #h.prom==6)
  assert(S.Memory.protected(p))
  h.sec={}; S.Secret.add('theft',t.id,p); h.cash=0
  assert(S.Scene.defs.secret.o[1].can({i=1}))
  h,t,st=reload()
  assert(S.Secret.find(h.sec[1].w)==S.Secret.find(h.prom[1].w))
  print('OK multiple loans, full queues, deadlines, witnesses, save')
end
do
  local h,t,st=life()
  hire(t,'shop',2)
  local j=h.job
  assert(A.can(A.by.specialize,nil,1))
  local pay=S.Work.shiftPay(h,j)
  for day=1,12 do st.day=st.day+1; S.Career.shift(h,t) end
  assert(A.run(A.by.specialize,nil,1))
  assert(S.Career.bonus(h,'trade')==8 and S.Career.bonus(h,'law')==0)
  assert(S.Work.shiftPay(h,j)>pay and A.can(A.by.specialize,nil,2))
  local p=assert(S.Career.member(h,2),'missing team')
  local support=S.Career.support(h)
  assert(A.run(A.by.teamwork,nil,2))
  assert(S.Career.support(h)>support and A.can(A.by.teamwork,nil,4))
  st.day=st.day+7; assert(A.run(A.by.teamwork,nil,4))
  h,t,st=reload()
  assert(S.Career.member(h,3)==S.Secret.find(h.sec[1].w))
  draw('career'); draw('team')
  hire(t,'shop',1)
  assert(S.Career.spec(h) and not S.Career.member(h,1))
  hire(t,'bank',2)
  assert(not S.Career.spec(h))
  print('OK specialization, pay, team, rival and change of employer')
end
do
  local h,t,st=life()
  h.cash=10000
  local c={dom='work',sk='eng',s={4}}
  local before=S.Check.odds(c)
  S.Work.week().tempo=3
  for _=1,50 do h.workDay=st.day; st.day=st.day+1; S.Mind.night('home') end
  assert(h.burnout>=60 and h.stress==100 and S.Check.odds(c)<before)
  assert(S.Plan.stop(h))
  local z=h.burnout
  assert(A.run(A.by.quiet) and not A.run(A.by.quiet) and h.burnout<z)
  for _=1,20 do st.day=st.day+1; S.Mind.night('home') end
  assert(h.stress==0 and h.burnout==0)
  h.energy=100; st.min=0
  h.favorite=3; S.Plan.get().mode=9
  S.Plan.evening(h,t); S.Plan.evening(h,t)
  assert(h.hobbies[3]==1 and S.Check.sk('mind')>0)
  for _,ru in ipairs{true,false} do
    S.setLang(ru)
    draw('schedule'); draw('leisure'); draw('rpg')
    for i=1,10 do draw('pastime',i) end
  end
  S.setLang(true)
  for i=1,10 do
    st.day=st.day+1; st.min=0; h.energy=100
    h.hobbies[i]=4
    local ok,no=A.run(A.by.hobby,nil,i)
    assert(ok or i==1 or i==2 or i==9,no)
    if ok then assert(h.hobbies[i]==5) end
  end
  print('OK chronic stress, recovery, schedule, hobbies and milestones')
end
do
  local h,t,st=life()
  local k=S.Family.kid(false,9,1)
  local net=S.Funds.forecast().net
  assert(S.Living.quote()==0)
  h.living={1,2,1,1,2,2,2,1}
  local sum=S.Living.quote()
  assert(sum>0 and S.Funds.forecast().net==net-sum)
  h.cash=10000
  local total=S.Funds.total()
  S.Living.week(); S.Living.week()
  assert(h.cash==10000-sum and S.Funds.total()==total-sum)
  assert(S.Living.fare(100)==80 and S.Living.fare(0)==0 and k.lessons==2)
  st.day=st.day+7
  S.Plan.get().floor=h.cash
  S.Living.week()
  assert(h.spent==0 and h.skipped>0 and S.Living.fare(100)==100)
  h,t,st=reload()
  assert(h.living[2]==2 and h.unpaidLiving)
  draw('living'); draw('budget'); draw('week_plan')
  print('OK spending, budget reserve, forecast, tickets and ledger')
end
do
  local h,t,st=life()
  local k=S.Family.kid(false,7,1)
  S.Family.kid(true,18,2)
  U.home('kid',1); U.go('parenting',1)
  U.screens.parenting(1)[5][3]()
  assert(k.style==2)
  local bond=k.bond
  S.Household.grow(k); assert(k.bond==bond)
  st.day=k.review
  S.Household.grow(k); S.Household.grow(k)
  assert(k.bond==bond+6)
  h.testament={1,3}
  h,t,st=reload()
  for _,ru in ipairs{false,true} do
    S.setLang(ru)
    draw('parenting',1); draw('testament'); draw('living')
  end
  local n,d=S.Household.share(2)
  assert(n==3 and d==4)
  h.cash,h.bank=10000,20000
  S.Hero.die(); draw('heir')
  assert(S.Family.continueAs(2))
  assert(st.hero.cash==6000 and st.hero.bank==12000 and not st.hero.testament)
  assert(S.save() and S.load())
  print('OK parenting, review interval, inheritance after tax')
end
do
  local h,t,st=life()
  st.day=st.day+84; st.scenes={}
  S.Chains.tick(); assert(h.arc and #st.scenes==1)
  S.Chains.tick(); assert(#st.scenes==1)
  choose(1)
  local id=h.arc.id
  h,t,st=reload()
  assert(h.arc.stage==2 and h.arc.id==id)
  st.scenes={}; S.Chains.tick(); assert(#st.scenes==0)
  st.day=h.arc.due; S.Chains.tick(); choose(2)
  st.scenes={}; st.day=h.arc.due; S.Chains.tick(); choose(1)
  assert(not h.arc and h.chapters[id] and h.nextArc>st.day)
  draw('chapters')
  S.Family.kid(true,8,3); S.Family.kid(false,11,1)
  local p=assert(S.Memory.meet(t,30))
  local uid=S.Memory.id(p)
  local roll=S.Check.roll
  for i=1,S.Chains.list.n do
    for ending=1,3 do
      h.arc={id=i,stage=1,town=t.id,score=0,due=st.day,uid=i==15 and uid or nil}
      for step=1,3 do
        st.scenes={}; st.day=h.arc.due
        S.Chains.tick()
        assert(st.scenes[1].id=='chapter')
        for _,ru in ipairs{false,true} do S.setLang(ru); draw('scene') end
        S.Check.roll=function(c,key)
          local _,odds,parts=roll(c,key)
          return (ending==1 or ending==2 and step<3) and 1 or -1,odds,parts
        end
        choose(step%2+1)
        S.Check.roll=roll
      end
      assert(h.chapters[i].result==ending)
    end
  end
  draw('chapters'); assert(S.save() and S.load())
  print('OK stories, timing, reload and 45 endings across both languages')
end
print('journey OK')
