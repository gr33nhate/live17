-- 0.33. Exercise the same actions, scene buttons and storage as the reader.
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
local I=S.Incidents
local function total()
  local st=S.st
  local n=st.world+(st.worldBig or 0)*1000000000+st.hero.cash+st.hero.bank
  for _,t in ipairs(st.towns) do n=n+t.biz+t.gov+t.folk+(t.state or 0) end
  return n
end
local h,t,st=life()
local function setup()
  local friend=assert(S.Memory.meet(t,28))
  friend.rel=55
  local mate=assert(S.Memory.meet(t,29))
  mate.rel,mate.mate,mate.love=70,2,80
  S.Family.kid(false,9,1)
  h.age0,h.edu=35,3
end
local function fresh()
  h,t,st=life()
  setup()
end
local jobs={'hospital','police','school','factory','paper','station','bank','townhall','shop','tavern','farm'}
local function prep(id)
  if id==30 or id==106 then st.day=st.day//336*336+336 end
  if id==43 or id==329 then st.day=st.day//336*336+336+196 end
  if id==139 then st.day=st.day//336*336+196 end
  if id==24 then st.day=st.day//336*336+336+224 end -- the first frosts: September and October
  if id==44 and S.winter() then st.day=st.day+120 end
  if id>=61 and id<=140 then
    local f=id>=137 and 11 or 1+(id-61)//8
    hire(t,jobs[f],f==1 and 3 or 2)
  elseif id==147 or id==164 or id==173 then hire(t,'shop',1)          -- these speak of the hero's work
  else h.job=nil end
  -- two situations are letters from relatives in another town
  for _,p in ipairs(h.pp) do if p.kin then p.town=(id==184 or id==190) and t.id%#st.towns+1 or t.id end end
  h.mayor=id>=291 and id<=295 and t.id or nil
  if id>340 then h.home=nil end
  h.energy,h.cash,h.bank=100,id>=296 and id<=325 and 3000000 or 200,0
  st.scenes={}
  S.Self.touch()
end
assert(I.deck.n==350)
for _,mode in ipairs{3,1,2} do
  draw('menu')
  U.screens.menu()[4][3]()
  h,t,st=reload()
  assert(st.detail==mode)
end
local rule={history='careful'}
assert(S.Check.odds(rule)==50)
S.Self.mark('careful',12)
assert(S.Check.odds(rule)==56)
S.Self.mark('reckless',24)
assert(S.Check.odds(rule)==44)
local totals,follow={},0
local unique,echo={},{}
local oldRoll=S.Check.roll
local forced
S.Check.roll=function(c,key)
  local n,parts=S.Check.odds(c)
  return forced,n,parts
end
local function checkText(e,id)
  for _,index in ipairs{3,4,6} do
    if e[index] then
      local msg=S.T(e[index])
      assert(type(msg)=='string' and #msg>2 and not msg:find('\11'),id)
      assert(S.ru==not not msg:find('[\208\209]'),msg)
      if index~=4 then
        local set=index==3 and unique or echo
        assert(not set[msg],'duplicate '..msg)
        set[msg]=id
      end
    end
  end
end
for _,ru in ipairs{true,false} do
  S.setLang(ru)
  for id=1,I.deck.n do
    if id%50==1 or id==326 then fresh() end
    prep(id)
    local e=I.deck:get(id)
    assert(S.Check.SKBY[e[1]],id)
    checkText(e,id)
    assert(I.offer(id),'inaccessible '..id)
    local v=h.inc
    local ev=st.scenes[1]
    local a=ev.a
    local d=S.Scene.defs.incident
    local rng=st.rng
    draw('scene')
    assert(rng==st.rng and not d.o[1].can(a) and not d.o[2].can(a),id)
    local g=I.category(id)
    if ru then totals[g]=(totals[g] or 0)+1 end
    local before=total()
    forced=-2
    choose(1); assert(ev.out and #v.wait==0 and total()==before,id)
    h.energy=100
    assert(d.o[2][2](a) and total()==before,id)
    assert(not d.o[3][2](a) and #v.wait==0,id)
    prep(id); assert(I.offer(id))
    forced=1
    before=total()
    choose(1)
    assert(st.scenes[1].out and total()==before,id)
    if e[5] then
      if ru then follow=follow+1 end
      assert(#v.wait==1 and v.wait[1].id==id and v.wait[1].due==st.day+7*e[5],id)
      local spent=h.cash
      choose(1) -- a second tap on the result must not issue a second reward
      assert(h.cash==spent and #v.wait==1,id)
      if ru then h,t,st=reload(); v=h.inc end
      st.day=v.wait[1].due-1
      local count=S.Check.n('followed')
      I.resolve(); assert(#v.wait==1,id)
      st.day=st.day+1
      I.resolve(); I.resolve()
      assert(#v.wait==0 and S.Check.n('followed')==count+1 and total()==before,id)
      assert(S.newsText(st.news[1]):find(S.T(e[6]),1,true),id)
    else assert(#v.wait==0,id) end
  end
end
assert(follow==80 and table.concat(totals,',')=='60,80,50,50,30,25,30,25')
print('OK 350 distinct situations, 80 distinct consequences, RU/EN, no money moved out of the world')
S.setLang(true)
fresh()
local day=st.day
assert(not I.fits(61,h) and not I.fits(291,h) and not I.fits(296,h))
hire(t,'hospital',1); assert(not I.fits(61,h))
h.job.tier=3; h.edu=1; assert(not I.fits(61,h))
h.edu=3; assert(I.fits(61,h) and not I.fits(85,h))
h.job=nil; st.scenes={}
assert(I.offer(191))
choose(1)
local a=h.inc.wait[1]
assert(a.uid and S.Memory.protected(S.Secret.find(a)))
for i,p in ipairs(h.pp) do if p.uid==a.uid then table.remove(h.pp,i); break end end
st.day=a.due; I.resolve()
assert(#h.inc.wait==0 and S.Check.n('followed')==0)
st.scenes={}
assert(I.offer(141)); choose(1)
st.fam.kids[1].b=st.fam.kids[1].b-1
st.day=h.inc.wait[1].due; I.resolve()
assert(#h.inc.wait==0 and S.Check.n('followed')==0)
fresh(); st.scenes={}
for i=1,8 do assert(I.offer(i)); choose(1); st.scenes={} end
assert(#h.inc.wait==8 and not I.offer(9))
h,t,st=reload()
for _,ru in ipairs{false,true} do
  S.setLang(ru)
  draw('duties')
  local b=U.screens.duties()
  assert(b[#b][2]:find(S.T(I.deck:get(6)[3]),1,true))
end
assert(h.inc.wait[1].id==1)
assert(I.offer(11)); assert(not I.offer(12))
S.Check.roll=oldRoll
fresh()
st.scenes={}
h.cash=S.px(450)
assert(S.Household.bills(h.pp[1]))
assert(st.scenes[1].id=='twoBills' and h.pp[1].sick)
print('OK qualification, stale relatives, full queue, family telegram')
local function rate(mode)
  fresh()
  st.detail=mode
  local n,seen=0,{}
  for _=1,336*5 do
    st.day=st.day+1
    I.tick()
    if S.Scene.waiting()>0 then
      local id=st.scenes[1].a.id
      assert(not seen[id] or st.day-seen[id]>=1344)
      seen[id]=st.day
      n=n+1; st.scenes={}
    end
  end
  return n
end
local q,m,f=rate(1),rate(2),rate(3)
assert(q<m and m<f)
print('OK 5 years quiet / normal / frequent',q,m,f)
-- Exercise rare roles through the calendar without forcing an event ID.
for _,range in ipairs{{291,295},{341,350}} do
  fresh()
  prep(range[1])
  local seen={}
  for _=1,336*20 do
    st.day=st.day+1
    I.tick()
    local ev=st.scenes[1]
    if ev then seen[ev.a.id]=true; st.scenes={} end
  end
  for id=range[1],range[2] do assert(seen[id],'calendar missed '..id) end
end
print('OK calendar selection for mayor and homeless')
print('incidents OK')
