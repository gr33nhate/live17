-- Version 0.28. Run against the built Lua and text banks. Saves live only in the fake reader.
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
do
  local h,t,st=life()
  local initial=h.cash+h.bank
  h.stock=0
  assert(A.run(A.by.buy_food) and h.stock==14)
  S.pay('hero','bank',10,'deposit')
  S.pay('world','hero',107,'wages')
  local amount,rows=S.Funds.total()
  assert(rows[1]==107 and rows[4]<0 and amount==initial*-1+h.cash+h.bank)
  assert(S.save() and S.load())
  assert(S.Funds.total()==amount)
  S.st.day=S.st.day+28
  assert(S.Funds.total()==0)
  print('OK food, personal transfers and 28-day window')
end
do
  local h,t,st=life()
  hire(t,'shop',1)
  h.job.plus=43
  local j=h.job
  for tempo=1,3 do
    S.Work.week().tempo=tempo
    local sum=0
    for i=0,5 do j.wn=i; sum=sum+S.Work.shiftPay(h,j) end
    j.wn=0
    local rng=st.rng
    assert(sum==S.Work.weekPay(h,j))
    assert(S.Funds.forecast().pay==S.Funds.net(t,sum) and st.rng==rng)
  end
  local due=S.Work.shiftPay(h,j)
  assert(A.run(A.by.shift))
  assert(j.due==due and j.wn==1)
  local expected=j.due
  for i=1,5 do j.wn=i; expected=expected+S.Work.shiftPay(h,j) end
  j.wn=1
  assert(S.Funds.forecast().pay==S.Funds.net(t,expected))
  assert(S.Funds.forecast().shifts==5)
  for m=1,8 do
    local p=S.Plan.get()
    p.mode,p.done,p.days[S.weekday()]=m,nil,5
    h.energy,st.min=80,0
    S.Plan.evening(h,t)
    if m==2 or m==5 or m==8 then assert(p.done==st.day,'profile '..m) end
  end
  local p=S.Plan.get()
  p.target=h.cash+h.bank
  assert(S.Plan.stop(h) and p.met and not S.Plan.stop(h))
  p.floor=h.cash+1
  assert(S.Plan.stop(h))
  p.floor,p.health=0,80
  h.health=75
  assert(S.Plan.stop(h))
  assert(S.save() and S.load() and S.Plan.get().mode==8)
  print('OK weekly profiles, financial stops, forecast and raises')
end
do
  local h,t,st=life()
  local p=S.Plan.get()
  local child=S.Family.kid(false,6,1)
  p.mode=4
  S.Plan.evening(h,t)
  assert(child.bond==38)
  local i=assert(T.build(t,S.K.by.shop,true,2))
  S.Biz.start(t,i)
  local firm=st.biz.f[t.id*1000+i]
  st.day,p.mode=st.day+1,7
  S.Plan.evening(h,t)
  assert(firm.inspected==st.day+7)
  local k=T.at(t,i)
  local boosted=S.Biz.pct(t,i,firm,k)
  st.day=st.day+7
  assert(S.Biz.pct(t,i,firm,k)<boosted)
  plot(t,'bank')
  S.pay('world','hero',2000,'test')
  local bal=h.bank
  st.day,p.mode=st.day+(5-st.day%7)%7,3
  S.Plan.evening(h,t)
  assert(h.bank>bal and h.cash>=500)
  print('OK family, business inspection and Saturday deposits')
end
do
  local h,t,st=life()
  S.Plan.get().floor=h.cash+100000
  S.Day.live(28); idle()
  assert(st.wk.rem==27 and st.wk.report.n==1)
  local old=st.wk.report.diff
  assert(S.save() and S.load() and S.st.wk.rem==27)
  S.pay('world','hero',1,'wages')
  assert(S.st.wk.report.diff==old)
  S.Day.live(S.st.wk.rem); idle()
  assert(S.st.wk.rem==26)
  life()
  assert(not S.Work.week().report and S.Work.week().rem==0)
  -- Test the timer boundary independently of random interruptions.
  S.pay('world','hero',2000,'test')
  local one=S.Day.one
  S.Day.one=function() S.st.day=S.st.day+1 end
  S.Day.live(28)
  assert(S.st.wk.rem==21 and U.busy)
  idle()
  assert(S.st.wk.report.n==28 and S.st.wk.rem==0 and not U.busy)
  S.Day.one=one
  print('OK interrupted month, reload, resume, timers and fresh life')
end
for i,id in ipairs({'water','clinic','patrol'}) do
  local h,t,st=life(3)
  for _=1,18 do h.shifts=h.shifts+1; S.Story.shift(h.town%#st.towns+1) end
  assert(not S.Story.check())
  for _=1,18 do h.shifts=h.shifts+1; S.Story.shift(h.town) end
  assert(S.Story.check())
  local key=({'clean','care','safe'})[i]
  local expected=S.Civic.scales(t,id)[key]
  local cash=h.cash
  assert(S.Story.choose(i))
  assert(S.Civic.scales(t)[key]==expected and t.chron[1].cost==cash-h.cash)
  assert(st.sites[1].id==id)
  st.story.localDays=167
  assert(not S.Story.check())
  st.story.localDays=168
  assert(S.Story.check())
  st.day=st.day+336
  S.Legacy.anniversary()
  assert(t.chron[1].follow and t.chron[1].people==T.pop(t))
  assert(S.save() and S.load() and S.Hero.town().chron[1].follow)
  draw('local_history',h.town)
  local current=S.st
  current.day=current.day+28
  current.hero.town=1
  plot(current.towns[1],'paper')
  S.pay('world','hero',500,'test')
  assert(A.run(A.by.issue))
  assert(current.press.iss[#current.press.iss].a[1][2]=='local')
  draw('press')
  assert(S.save() and S.load())
  draw('press')
  print('OK local shifts, 168 days, project preview and anniversary',id,expected)
end
do
  local h,t,st=life()
  S.Story.start('exile',h.town)
  assert(S.Story.choose(1))
  h.shifts=h.shifts+71
  S.Law.open(h.town,'theft',20,2,5)
  h.shifts=h.shifts+72
  assert(not S.Story.check())
  st.law.cs={}
  h.shifts=h.shifts-1
  assert(not S.Story.check())
  h.shifts=h.shifts+1
  assert(S.Story.check())
  print('OK a court case restarts probation and blocks the next chapter')
end
for _,ru in ipairs({true,false}) do
  S.setLang(ru)
  local h,t,st=life(3)
  assert(h.trail.kind==1 and not h.trail.greedy)
  for _,name in ipairs({'hero','week_plan','budget','stops','schedule','legacy','deeds','local_history','city_card','home','work','trade_skill'}) do draw(name) end
  for i=1,6 do
    local rng=st.rng
    local rows=S.Dashboard.compare(i)
    assert(#rows==#st.towns and rng==st.rng)
    for j=2,#rows do assert(rows[j-1].score[i]>=rows[j].score[i]) end
    draw('compare',i)
    U.page=2; U.go('city_card',rows[1].id); U.back()
    assert(U.page==2 and U.stack[#U.stack][2]==i)
  end
  print('OK hero, menus, explicit deeds and six town rankings',ru and 'ru' or 'en')
end
do
  local h,t,st=life(3)
  local p={n=2,s=1,age=23,rel=41,town=t.id,home=0,work=plot(t,'shop'),met=st.day,lent=0}
  h.pp[#h.pp+1]=p
  assert(A.run(A.by.help_friend,nil,p))
  assert(not A.run(A.by.help_friend,nil,p))
  h.hasRec=nil
  st.day=st.day+27
  S.Memory.week()
  assert(not h.hasRec)
  st.day=st.day+1
  S.Memory.week()
  assert(h.hasRec and S.Memory.last(p).u=='ref')
  S.Memory.remember(p,'refuse')
  st.day=st.day+28
  p.rel=25
  S.Memory.week()
  assert(p.rel==17)
  h.debt=375
  S.Family.kid(false,18,1)
  S.Hero.fx({health=-25},'work')
  assert(h.damage.work==25)
  S.Hero.die()
  draw('mortality')
  assert(S.Family.continueAs(1))
  assert(st.hero.debt==375 and st.heritage[1].who==S.Hero.name(h))
  assert(S.Memory.last(p).family and p.rel==8 and st.hero.pp[#st.hero.pp]==p)
  assert(S.save() and S.load() and S.st.hero.debt==375)
  draw('legacy')
  print('OK gratitude, resentment, inheritance and cause of death')
end
do
  local h,t,st=life(3)
  local kid=S.Family.kid(false,8,1)
  local p={n=2,s=1,age=23,rel=41,town=t.id,home=0,work=0,met=st.day,lent=0,sick=true}
  h.pp[#h.pp+1]=p
  for i,kind in ipairs({'clinic','police','school','plant','paper','station','bank','shop'}) do
    hire(t,kind,({3,2,3,1,2,2,2,1})[i])
    h.energy,st.min=100,0
    draw('trade_skill')
    local before=T.condOf(t.plots[h.home.plot])
    assert(A.run(A.by.trade_task))
    assert(not A.run(A.by.trade_task))
    if i==1 then assert(not p.sick and t.service.care and S.Memory.last(p).k=='doctor')
    elseif i==2 then assert(t.service.safe)
    elseif i==3 then assert(kid.bond==39 and h.pupils)
    elseif i==4 then assert(T.condOf(t.plots[h.home.plot])==before+1)
    elseif i==5 then assert(S.newsText(st.news[1]):find(S.money(t.gov),1,true))
    elseif i==6 then assert(S.Trade.pass(t.id,1))
    elseif i==7 then assert(h.auditUntil==st.day+7) end
    st.day=st.day+7
  end
  print('OK seven trade benefits, fallback and cooldown')
end
for i=1,3 do
  local h,t,st=life(nil,i)
  assert(st.level==i and S.medCost(100)==({75,100,150})[i] and S.risk(40)==({20,40,50})[i])
  assert(S.save() and S.load() and S.st.level==i)
end
print('paths OK')
