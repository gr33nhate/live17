-- 0.32. Exercise the same actions, scene buttons and storage as the reader.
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
local function run(id,x)
  local ok,no=A.run(A.by[id],nil,x)
  assert(ok,id..' '..tostring(no))
end
local function days(n)
  local st=S.st
  st.day,st.min,st.hero.energy=st.day+n,0,100
end
local function bilingual(name,arg)
  local rng=S.st.rng
  for _,ru in ipairs{false,true} do
    S.setLang(ru)
    draw(name,arg); draw(name,arg)
    assert(S.st.rng==rng,name)
  end
end
do
  local h,t,st=life(12)
  while #h.pp<S.People.MAX() do
    local p=assert(S.Memory.meet(t,25))
    S.Memory.remember(p,'saved')
  end
  assert(not S.Memory.meet(t,25))
  local a=st.story
  a.cid,a.ch,a.pend=t.id,3,true
  assert(S.Story.choose(1))
  assert(h.pp[#h.pp].kin==3 and h.home.kin and #h.pp==13)
  h,t,st=reload()
  assert(h.pp[13].kin==3)
  print('OK reunion when every ordinary contact has a protected memory')
end
do
  local h,t,st=life()
  hire(t,'factory',1)
  local base=S.Work.weekPay(h,h.job,2)
  h.job.plus=43
  local total=0
  for n=0,5 do h.job.wn=n; total=total+S.Work.shiftPay(h,h.job,2) end
  assert(total==base+43)
  h.job.wn=0
  assert(S.save())
  S.fire('week')
  local cash=h.cash
  assert(S.load())
  h=S.st.hero; h.job.plus=0
  S.fire('week')
  assert(h.cash==cash,'pay without work')
  h.earnedLife,h.spentLife=nil,nil
  S.pay('hero','bank',25,'put')
  assert(not h.earnedLife and not h.spentLife)
  S.Bio.record(h,false,99999999); S.Bio.record(h,false,2)
  assert(h.earnedLife[1]==1 and h.earnedLife[2]==1)
  bilingual('biography')
  print('OK raises paid only in shifts, cash flow carry and bank transfers')
end
do
  local h,t,st=life()
  local p=assert(S.Memory.meet(t,28))
  h.skill,p.rel,p.work=0,50,plot(t,'factory')
  for i=1,3 do days(1); run('lesson',p) end
  assert(h.mentor and h.mentor==p.uid and S.Check.sk('eng')>0)
  local q=assert(S.Memory.meet(t,20))
  h.skill,q.rel=45,30
  days(1); run('trainPupil',q)
  assert(A.can(A.by.trainPupil,nil,q))
  local id=q.uid
  for i=1,40 do S.Memory.meet(t,25) end
  assert(#h.pp==S.People.MAX() and S.Secret.find({uid=id})==q and S.Secret.find({uid=h.mentor})==p)
  bilingual('schoolmates')
  h,t,st=reload(); q=S.Secret.find({uid=id})
  for i=2,5 do days(7); run('trainPupil',q) end
  assert(q.grad and not h.pupil and S.Check.n('taught')==1)
  st.scenes={}; days(83); S.School.tick(); assert(#st.scenes==0)
  days(1); S.School.tick(); assert(st.scenes[1].id=='graduate')
  h,t,st=reload(); bilingual('scene')
  choose(3)
  assert(S.Secret.find({uid=id}).grad.result==3 and S.School.support(h)==-5)
  days(28); S.Memory.week(); assert(not h.hasRec)
  st.scenes={}; S.School.tick(); assert(#st.scenes==0)
  local grad=S.Secret.find({uid=id})
  grad.grad.result=nil
  local pos
  for i,v in ipairs(h.pp) do if v==grad then pos=i end end
  table.remove(h.pp,pos)
  S.School.tick(); assert(#st.scenes==0)
  -- a teacher from a story: in the list with his craft, teaches without a place of work, is not forgotten
  for _,o in ipairs({{'letter',20},{'silence',7},{'face',23}}) do
    h,t,st=life()
    st.story,st.tale,h.mentor=nil,nil,nil
    local tutor
    if o[1]=='silence' then for _,g in ipairs(S.Story.ORIGINS) do if g.story=='silence' then g.go(setmetatable({},{__index=function() return 0 end,__newindex=function() end}),h.town) end end
    else
      S.Story.start(o[1],h.town); st.story.pend=true
      if o[1]=='letter' then S.Story.choose(1); h.town=st.story.cid; S.Story.check(); assert(S.Story.choose(3)) else assert(S.Story.choose(2)) end
    end
    for _,q in ipairs(h.pp) do if q.trade==o[2] then tutor=q end end
    assert(tutor and h.mentor==tutor.uid and S.Memory.protected(tutor),o[1])
    local was=S.Body.craft(o[2]); assert(was>0)
    h.skill,h.mood,tutor.work=10,60,0
    h.town=tutor.town
    for i=1,3 do days(1); h.food,h.energy,h.mood=90,90,70; S.st.min=600; run('lesson',tutor) end
    assert(S.Body.craft(o[2])>was)
    local b,names={},0; S.School.rows(b,h)
    for _,r in ipairs(b) do if r[1]=='s' and r[2]:find(S.Body.craftName(o[2]),1,true) then names=names+1 end end
    assert(names==1,o[1]..' '..names)
    bilingual('schoolmates'); bilingual('crafts')
  end
  print('OK mentor, apprentice, protected contacts, return after 84 days, rival, absent graduate')
end
do
  local h,t,st=life()
  local p=h.pp[1]
  S.Things.give(51)
  assert(S.Things.name(51):find('лечебник'),S.Things.name(51))
  run('shelve',51)
  assert(h.books[51] and not S.Things.has(51))
  assert(A.can(A.by.shelve,nil,51))
  for i=1,3 do
    assert(A.can(A.by.booktalk,nil,{id=51,p=p}))
    days(1); run('studybook',51)
    assert(A.can(A.by.studybook,nil,51))
  end
  run('booktalk',{id=51,p=p})
  assert(S.Check.sk('med')>0 and p.discuss>st.day)
  for i=1,6 do S.Archive.keep(i,p) end
  bilingual('keeps'); bilingual('keepsake',2); bilingual('shelf')
  local cash=h.cash
  run('souvenir',{id=1}); assert(h.cash>cash and A.can(A.by.souvenir,nil,{id=1}))
  run('souvenir',{id=2,to=p})
  st.scenes={}; S.Scene.push('bundle',{i=3}); choose(3)
  assert(h.keeps[1].status==2 and h.keeps[2].status==3 and h.keeps[3].status==4)
  S.Family.kid(true,18,2)
  st.mil={vet={m=1}}
  S.Hero.die(); bilingual('biography')
  assert(S.Family.continueAs(1))
  h,t,st=reload()
  assert(h.books[51] and not h.reading and not h.keeps[1] and not h.keeps[2] and not h.keeps[3])
  assert(not st.mil and h.keeps[4].gen==1 and h.settled==h.town and not h.earnedLife)
  print('OK books, discussion, sale, gift, loss, inheritance and personal records')
end
do
  local h,t,st=life()
  local original=S.Civic.wardInfo
  local function price(prestige)
    S.Civic.wardInfo=function() return {prestige=prestige} end
    days(7)
    return T.spot(t,h.home.plot)
  end
  local poor=price(2)
  assert(price(8)>poor)
  S.Civic.wardInfo=original
  local old=h.pp[1]
  local city=st.towns[t.id%#st.towns+1]
  assert(A.can(A.by.hobby,nil,11))
  h.town=city.id; S.Bio.adjust()
  run('hobby',11)
  assert(h.keeps[6].status==1 and h.visited[city.id])
  days(1)
  assert(A.can(A.by.hobby,nil,11))
  assert(not h.adjust and h.settled==t.id)
  local home
  for i=1,#city.plots do if T.isOpen(city,i) and T.at(city,i).cap>0 then home=i; break end end
  h.home={town=city.id,plot=assert(home)}
  days(1); S.Bio.adjust()
  assert(S.Bio.penalty(h,city)>0 and S.Bio.penalty(h,t)==0)
  local before=h.adjust; S.Bio.adjust(); assert(before==h.adjust)
  run('neighbours')
  assert(h.adjust<before and h.pp[1]==old)
  bilingual('wards'); bilingual('home')
  for i=1,56 do days(1); S.Bio.adjust() end
  assert(h.adjust==0 and S.Bio.penalty(h,city)==0)
  print('OK visit, relocation, local hiring, contacts and adjustment')
end
do
  local h,t,st=life()
  hire(t,'factory',2)
  local pr=S.Press
  st.y0=1890
  assert(pr.wave('grid') and not pr.wave('motors') and not pr.wave('television'))
  st.y0=1950
  assert(pr.wave('television') and not pr.wave('grid'))
  local n=0
  for i=10,#pr.history do
    local id=pr.history[i]
    local opt=pr.KINDS:get(id).o
    for j=1,#opt do
      h.energy,h.cash=100,5000
      st.scenes={}
      -- the page of one kind of event comes once in a year and a half; here every answer is tried
      if st.press then st.press.ev,st.press.shown,st.pgs={},nil,nil end
      local limit=S.Money.limit()
      pr.spawn(id,t.id)
      if id=='panic' then assert(limit>0 and S.Money.limit()<limit) end
      if id=='motors' then assert(S.Living.fare(100)==90) end
      assert(st.scenes[1].a.k==id and h.periods[id]==j)
      bilingual('scene')
      choose(j); n=n+1
    end
  end
  h,t,st=reload()
  bilingual('biography')
  assert(h.periods.revolt==3)
  print('OK world events, '..n..' responses, credit and tickets')
end
for i=1,5 do
  local h,t,st=life()
  S.Family.kid(false,9,1)
  local cost=S.px(450)
  h.pp[1].sick,h.cash,st.scenes=true,2*cost,{}
  S.Household.bills(); assert(#st.scenes==0)
  h.cash=cost
  S.Household.bills(); assert(st.scenes[1].id=='twoBills')
  h,t,st=reload()
  local p,k=h.pp[1],st.fam.kids[1]
  local bond=k.bond
  local can=S.Scene.defs.twoBills.o[3].can
  assert(can(st.scenes[1].a))
  if i==3 then h.reading={[51]=3}; assert(not can(st.scenes[1].a)) end
  if i==4 then S.Memory.feel(h.pp[2]).gr=35 end
  bilingual('scene'); choose(math.min(i,4))
  assert(h.cash==(i<=3 and 0 or cost))
  if i==1 or i==4 then assert(not p.sick) end
  if i==2 or i==5 then assert(p.sick) end
  if i==2 or i==3 then assert(k.bond>bond) end
  st.scenes={}; p.sick=true; h.cash=cost
  S.Household.bills(); assert(#st.scenes==0)
end
print('OK competing family bills, reading, friends, cooldown')
do
  local h,t,st=life()
  local d=st.day
  assert(S.save())
  local function trial(a,b)
    assert(S.load())
    h,st=S.st.hero,S.st
    h.stats[1],h.stats[4]=a,b
    local strong,smart=0,0
    for i=1,336 do
      st.day=d+i
      if S.Check.roll({s={1}},'lift')>=0 then strong=strong+1 end
      if S.Check.roll({s={4}},'think')>=0 then smart=smart+1 end
    end
    return strong,smart
  end
  local a,b=trial(7,1)
  S.setLang(false)
  local c,e=trial(7,1)
  assert(a==c and b==e)
  local f,g=trial(1,7)
  assert(a>f and g>b)
  print('OK matched world 336 trials each. Strength '..a..' vs '..f..', intellect '..g..' vs '..b)
end
print('future OK')
