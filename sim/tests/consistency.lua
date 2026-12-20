-- Player-facing quotes, real transactions and the records carried into a new build.
local pkg=os.getenv('SIM_PKG') or 'sim/pkg'
dofile('sim/tests/strict.lua')
local c=dofile('sim/tests/fake.lua')({seed=9,timers=true})
dofile(pkg..'/index.lua')
on_load(c)
local S=Sim
local H,T,A,U=S.Hero,S.Town,S.A,S.U
local function life()
  S.Create.reroll()
  S.Create.size,S.Create.p.age=3,22
  S.begin(1900,3,S.Create.p,nil,'3589',1)
  for i=1,300 do if c.turn()==0 then break end end
  assert(not S.err,S.err)
  return S.st.hero,H.town(),S.st
end
do
  local h,t,st=life()
  local other=st.towns[2]
  local v={plot=3,tier=1}
  -- A pre-0.34.1 refusal did not carry a town.
  h.tried[31]=true
  local p=h.pp[1]
  p.mem={{k='saved',d=st.day,w=95}}
  p.memory={kind='saved',day=st.day,used=true,family=true}
  assert(S.save() and S.load())
  h=S.st.hero
  assert(h.tried[H.vacancyKey(t,v)] and not h.tried[H.vacancyKey(other,v)])
  p=h.pp[1]
  assert(not p.memory and #p.mem==1 and p.mem[1].family and p.mem[1].u=='ref')
  assert(S.save() and S.load() and #S.st.hero.pp[1].mem==1)
end
do
  local h,t,st=life()
  h.home=nil
  for i=1,#t.plots do t.plots[i]=0 end
  T.touch(t)
  local i
  for n=1,36 do
    T.build(t,S.K.by.house,true,0,n)
    if T.at(t,n).pct~=100 then i=n;break end
    t.plots[n]=0
  end
  local k=T.at(t,assert(i))
  local price=T.rentAt(t,i)
  local found=false
  for _,row in ipairs(U.screens.home()) do
    if row[1]=='b' and row[2]==S.T(k.name) and row[4]:find(S.money(price),1,true) then found=true end
  end
  assert(found)
  local cash=h.cash
  assert(A.run(A.by.rent,nil,i))
  assert(cash-h.cash==price and h.home.plot==i)
end
do
  local h,t,st=life()
  local i=T.build(t,S.K.by.factory,true,0,3)
  H.hire(t,i,2)
  local j=h.job
  assert(H.post(h)==S.Work.title(t,i,j.tier))
  j.due=1234
  local cash,net=h.cash,S.Funds.net(t,j.due)
  assert(net<j.due and U.screens.job_leave(2)[4][2]:find(S.money(net),1,true))
  local entered=false
  for n=1,#t.plots do
    local k=T.at(t,n)
    if k and k.id=='townhall' then
      for _,row in ipairs(U.screens.spot(n)) do
        if row[1]=='b' and row[2]:find('Призывной пункт',1,true) then row[3]();entered=true;break end
      end
    end
    if entered then break end
  end
  assert(entered and h.army and not h.job and j.due==0 and h.cash==cash+net)
  H.settle(j)
  assert(h.cash==cash+net)
end
do
  local h=life()
  h.ill={sev=1,days=3,len=5}
  assert(H.medicate(h,3) and h.ill.len==4)
  assert(A.by.medicine.test(h) and not H.medicate(h,3) and h.ill.len==4)
  h.ill={sev=2,days=1,len=8}
  assert(A.by.medicine.test(h) and not H.medicate(h,3) and h.ill.len==8)
end
do
  life()
  for id,skill in pairs{police=24,post=10,inn=9,stadium=24} do
    local k=S.K.list[assert(S.K.by[id])]
    assert(S.Body.jobCraft(k)==skill and #S.Body.craftName(skill)>0,id)
    S.st.hero.crafts={[skill]=10000}
    assert(S.Body.craftBonus(k,100)==25,id)
  end
  local lane=S.Scene.defs.sw3
  for _,k in ipairs{2,3,5} do
    for _,option in ipairs(lane.o) do assert(option[1]({k=k})==option[1]({k=1})) end
  end
  assert(lane.o[3][1]({k=4})~=lane.o[3][1]({k=1}))
end
print('OK refusal scope, old memories, rent, profession, army settlement and medicine')
