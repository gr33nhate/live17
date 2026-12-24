-- Integrated 0.34 regression checks on the reader package.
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
local X=S.Pulse
do
  local h,t,st=life()
  local one=S.Day.one
  S.pay('world','hero',5000,'test')
  local cash=h.cash
  local p=S.Plan.get()
  p.floor,p.quiet=h.cash+1,true
  S.Day.one=function()
    S.pay('world','hero',25,'test')
    S.pay('hero','world',10,'test')
    assert(S.Scene.push('incident',{id=40}) and S.Scene.waiting()==0)
    S.st.day=S.st.day+1
  end
  p.floor=h.cash+100
  S.Day.live(28); idle()
  assert(st.wk.report.n==1 and st.wk.rem==27 and st.wk.report.minor==1)
  assert(S.save() and S.load())
  st=S.st
  S.pay('world','hero',30,'test')
  S.Plan.get().floor=0
  S.Day.live(st.wk.rem,true); idle()
  local r=st.wk.report
  assert(r.n==28 and r.minor==28 and r.inflow==730 and r.outflow==280,S.dump(r))
  assert(st.hero.cash-cash==450 and r.diff==450 and #st.hero.reviews==1)
  S.Plan.running={}
  assert(S.Scene.push('incident',{id=1}) and S.Scene.waiting()==1)
  S.Plan.running=nil
  S.Day.one=one
  for _,ru in ipairs{true,false} do
    S.setLang(ru)
    for _,s in ipairs{'overview','performance','shortcuts','week_report','budget','stops'} do draw(s) end
  end
  print('OK paused month, ledger, skipped errands, important choices, bilingual screens')
end
do
  local h,t,st=life()
  S.pay('world','hero',5000,'test')
  local one=S.Day.one
  S.Day.one=function()
    S.pay('hero','world',3,'test')
    S.st.day=S.st.day+1
  end
  S.Day.live(28)
  assert(U.busy and st.wk.rem==21 and st.wk.pending.n==7)
  -- Drop the old timer callback and restore the saved week boundary.
  U.busy,U.busyGo=nil,nil
  idle()
  assert(S.load() and S.st.wk.pending.n==7)
  U.home('week_plan')
  local b=U.screens.week_plan()
  local nextWeek
  for _,r in ipairs(b) do
    if r[1]=='b' and r[2]:find('21',1,true) then nextWeek=r[3] end
  end
  assert(nextWeek)()
  idle()
  S.Day.one=one
  local w=S.st.wk
  assert(w.rem==0 and not w.pending and w.report.n==28 and w.report.outflow==84)
  print('OK interrupted timer, reload and resume via actual button')
end
do
  local h,t,st=life()
  plot(t,'clinic')
  S.pay('world','hero',5000,'test')
  h.ill={sev=1}
  local p=S.Plan.get()
  p.auto,p.floor=true,h.cash
  local before=h.cash
  S.Day.live(7); idle()
  assert(st.wk.report.n==0 and h.cash==before and h.ill)
  h.ill.sev=2; p.floor=0
  S.Day.live(7,true); idle()
  assert(st.wk.report.n==0 and h.cash==before and h.ill)
  h.ill.sev=1
  assert(not A.can(A.by.doctor),A.can(A.by.doctor))
  S.Day.live(7,true); idle()
  assert(st.wk.report.visits==1 and st.wk.report.outflow>=40)
  print('OK doctor, reserve and severe illness')
end
do
  local h,t,st=life()
  local b=U.screens.shortcuts()
  b[3][3]()
  assert(h.favs[1]=='shift')
  local walk=U.action('stroll')
  assert(not walk[5],walk[5])
  walk[3]()
  assert(h.lastActs[1]=='stroll')
  for id in ('read pray wash walk shift'):gmatch('%S+') do X.recent(id) end
  assert(#h.lastActs==4)
  assert(S.save() and S.load())
  assert(S.st.hero.favs[1]=='shift' and S.st.hero.lastActs[1]=='shift')
  draw('shortcuts'); draw('hero')
  print('OK pins and recent actions survive a restart')
end
do
  local h,t,st=life()
  hire(t,'shop',2)
  local initial=S.Work.weekPay(h,h.job)
  t.scarcity=10
  assert(S.Work.weekPay(h,h.job)>initial)
  local rng=st.rng
  assert(S.Funds.forecast(4).pay==4*S.Funds.net(t,S.Work.weekPay(h,h.job)) and rng==st.rng)
  S.Money.owed()
  local l={k='g',p=300,r=0,w=200,s=0,t=t.id}
  st.mon.ln={l}
  assert(S.Money.service(4)==300 and l.p==300)
  l.w,l.p,l.s,l.r=50000,1000000,4,104
  assert(not S.Money.credit('g',1000,function() return true end,nil,1,2))
  h.cash,h.bank=0,0
  st.day=7; S.fire('week')
  assert(h.insolvent==343 and l.r==0 and l.w==25000 and l.p==1002166)
  assert(S.Money.limit()==0 and S.Plan.stop(h))
  draw('bank')
  print('OK 28-day wages, shortage, loan burden, bankruptcy and interest')
end
do
  local h,t,st=life()
  hire(t,'shop',2)
  for day=1,12 do st.day=day; S.Career.shift(h,t) end
  local p=assert(S.Career.member(h,2))
  p.age,p.rel,p.aim,p.grade,p.ex=24,85,1,2,true
  for month=1,500 do
    X.advance(p,h,month)
    if p.wed and h.job.chiefDay then break end
  end
  assert(p.wed and not S.Family.canCourt(p) and p==S.Career.member(h,1))
  assert(st.scenes[1].id=='newchief')
  local option=S.Scene.defs.newchief.o[3]
  assert(option.can())
  S.Self.mark('kind',3)
  assert(not option.can() and X.trait(3)>=3)
  option[2](st.scenes[1].a)
  assert(p.rel>85)
  draw('person',p); draw('team')
  assert(S.save() and S.load() and S.Career.member(S.st.hero,1).wed)
  print('OK family, promotion, empathy and team')
end
do
  local h,t,st=life()
  local i=assert(T.build(t,S.K.by.shop,true,2))
  S.Biz.start(t,i)
  local firm=st.biz.f[t.id*1000+i]
  S.Family.kid(false,24,1); S.Family.kid(true,21,2)
  h.skill,h.cash,h.bank,h.testament=60,10000,0,{1,3}
  h.hurt.heart=100
  S.Hero.die()
  assert(S.Family.continueAs(2))
  h=st.hero
  assert(firm.family and h.talent and h.pred=='heart' and h.cash==6000)
  local a=assert(st.scenes[1])
  assert(a.id=='division')
  local p=S.Secret.find(a.a)
  assert(p.sibling and not S.Family.canCourt(p))
  local rel=p.rel
  S.Scene.defs.division.o[1][2](a.a)
  assert(h.cash==5400 and p.rel==rel+20)
  draw('tree')
  assert(S.save() and S.load() and S.st.hero.pred=='heart')
  print('OK family business, hereditary risk, skill and disputed estate')
end
-- Check retained tables independently from the full-world memory and drawing tests.
-- Keep the encoded buffer alive on both sides, just as the save loader does.
local function budget(label,state,limit)
  local raw=S.dump(state)
  S.parse(raw) -- the code of the parser may lie on the card: read it before the count, it is not a part of the tables
  collectgarbage('collect')
  local before=collectgarbage('count')
  local loaded=S.parse(raw)
  collectgarbage('collect')
  local used=math.ceil(collectgarbage('count')-before)
  assert(loaded and used<=limit,label..' exceeded '..limit..' KiB')
  print('OK retained tables',label,used,'KiB of',limit)
end
do
  local h,t,st=life()
  local p={rel=10}
  S.Self.apply({tr=10,trust=4},{as={tr='trust'},who=p})
  assert(p.rel==20)
  local first=S.Plan.get()
  first.quiet,first.auto=true,true
  local one=S.Day.one
  S.Day.one=function() st.day=st.day+1 end
  S.pay('world','hero',2000,'test')
  for i=1,8 do S.Day.live(28); idle() end
  S.Day.one=one
  assert(#h.reviews==6 and st.wk.report.n==28)
  budget('plans and reports',{first,st.wk.report,h.reviews},8)
  local contacts={}
  for i=1,S.People.MAX() do
    local q={age=23,rel=50,n=1,s=1,town=t.id,work=1}
    X.advance(q,h,1)
    q.wed,q.children,q.ex,q.sibling=1,2,true,true
    contacts[i]=q
  end
  budget('contact profiles',contacts,16)
  local a={}
  for i=1,16 do a[i]={who='A',day=st.day,age=80,town=t.id,cause='age',cash=1,rank=1,shifts=1,heir=1,firms=1} end
  budget('family history',a,16)
end

-- Old saves used two different ids and timers for the same household event.
do
  local h,t,st=life()
  for i,k in ipairs(S.K.list) do assert(S.K.by[k.id]==i,k.id) end
  for _,a in ipairs(A.list) do assert(A.by[a.id]==a,a.id) end
  local aff=S.Self.AFF
  if aff.keys then assert(aff:index("house_wall") and aff:index("house_wall")==aff:index("house_leak")) end
  h.houseGap,h.houseLast=st.day+41,'house_wall'
  st.days={h=st.day+18,hl='h_guests',n=100,v=100,r=10,last=0,u=0}
  st.scenes={{id='day',a={id='h_mice'}},{id='house_leak',a={}}}
  st.habit={on={house_mice={id='house_mice',i=2,a={}}},seen={},no={}}
  assert(S.save() and S.load())
  st=S.st
  assert(st.days.h==st.day+41 and st.days.hl=='house_wall' and not st.hero.houseGap and not st.hero.houseLast)
  for _,id in ipairs{'house_mice','house_leak'} do
    assert(st.scenes[1].id==id)
    draw('scene')
    table.remove(st.scenes,1)
  end
  for _,id in ipairs{'house_mice','house_wall','house_leak','house_orchard','house_guests'} do
    local d=S.Scene.defs[id]
    local p=assert(S.Days.page(id))
    assert(d.t({})==S.T(p.t) and #d.o==#p.o)
  end
  local energy=st.hero.energy
  assert(S.Scene.push('house_mice',{}) and S.Scene.waiting()==0)
  assert(st.hero.energy==energy-12)
  st.hero.cash=0
  assert(S.Scene.defs.house_mice.o[1].can({}) and S.Scene.defs.house_guests.o[2].can({}))
  assert(S.save() and S.load() and S.st.days.hl=='house_wall')
  print('OK unique catalog ids, house events, clocks, saved queue and habit')
end
print('pulse OK')
