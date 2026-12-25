-- Reproduce the Olkhovets mismatch on the packaged game, including actual tab text and tap targets.
local pkg=os.getenv('SIM_PKG') or 'sim/pkg'
dofile('sim/tests/strict.lua')
local fake,canvas=dofile('sim/tests/fake.lua')({timers=true,seed=9})
dofile(pkg..'/index.lua')
fake.files['simlang.txt'] = 'ru'
on_load(fake)
local S=Sim
local U,T,C=S.U,S.Town,S.Civic
local function idle()
  for i=1,300 do if fake.turn()==0 then return end end
  error('timer loop')
end
local function draw()
  S.said=nil
  U.prepare();idle()
  on_draw(fake,canvas)
  assert(not S.err,S.err)
  assert(canvas.issued()<=1024)
end
local function textAt(name,low,high)
  for _,op in ipairs(canvas.ops()) do
    if op[1]=='T' and op[6]==name and op[3]>=low and op[3]<high then return op end
  end
  error('not drawn: '..name)
end
local function life(size,code)
  S.Create.reroll()
  S.Create.size,S.Create.p.age=size,17
  S.begin(1900,3,S.Create.p,nil,tostring(code),1)
  idle()
  assert(not S.err,S.err)
  return S.st.towns[1]
end
local t=life(3,3589)
assert(T.name(t)=='Ольховец' and #t.cells==4)
assert(C.ward(t,2)=='Бельвю' and C.ward(t,3)=='Овраги')
local function tab(d,town)
  local t=town or t
  local name=C.ward(t,d)
  local op=textAt(name,88,121)
  local w=U.width(name,op[4])
  for _,h in ipairs(U.hits) do
    if h[2]==88 and op[2]>=h[1]+3 and op[2]+w+2<h[1]+h[3] then
      assert(U.tap(h[1]+h[3]//2,100))
      draw()
      assert(not S.TownArt.stale(t,d),name..' opened the wrong plan')
      return
    end
  end
  error('tab overflow: '..name)
end
for _,ru in ipairs{true,false} do
  S.setLang(ru)
  U.home('place');draw()
  for d=1,#t.cells do tab(d) end
  U.home('wards');draw()
  local seen=0
  for page=1,U.pages do
    U.page=page;draw()
    for _,op in ipairs(canvas.ops()) do
      if op[1]=='T' and op[6]==S.L('Мест услуг','Services') then seen=seen+1 end
    end
    assert(seen==2*page,'split district card')
  end
  assert(seen==4)
  local headers=0
  for _,b in ipairs(U.screens.wards()) do
    if headers<4 and b[1]=='b' and b[2]==C.ward(t,headers+1) then
      headers=headers+1
      b[3]();draw()
      assert(U.stack[#U.stack][1]=='place' and not S.TownArt.stale(t,headers))
    end
  end
  assert(headers==4)
  for d,cell in ipairs(t.cells) do
    local name=C.ward(t,d)
    S.Map.sel,S.Map.center,S.Map.big=cell,cell,false
    U.home('map');draw()
    textAt(name,657,700)
    assert(U.tap(362,633));draw()
    assert(U.stack[1][1]=='place' and not S.TownArt.stale(t,d))
    for _,n in ipairs{1,36} do
      local i=36*(d-1)+n
      local rows=U.screens.spot(i)
      local found=false
      for _,b in ipairs(rows) do
        if b[1]=='t' and b[2]:sub(1,#name+1)==name..'.' then found=true end
      end
      assert(found,'plot '..i..' missing '..name)
    end
  end
  for _,cat in ipairs{'home','prod','trade','fun','care','civic','idle','land'} do
    local header
    for _,b in ipairs(U.screens.list(cat)) do
      if b[1]=='s' then header=b[2]
      elseif b[1]=='b' then
        b[3]()
        local top=U.stack[#U.stack]
        assert(top[1]=='spot' and header==C.ward(t,T.wardOf(top[2])))
        U.back()
      end
    end
  end
end
S.setLang(true)
print('OK Olkhovets world hexes, tabs, district cards, lists and plot boundaries, RU/EN')
local h=S.st.hero
local home,work=h.home,h.job
for d=2,4 do
  local i=(d-1)*36+1
  T.build(t,S.K.by.house,true,2,i)
  T.build(t,S.K.by.shop,true,2,i+1)
  h.home,h.job={town=t.id,plot=i},{town=t.id,plot=i+1,tier=1}
  local links=0
  for _,b in ipairs(U.screens.spots()) do
    if b[1]=='b' and (b[2]:match('^Дом:') or b[2]:match('^Работа:')) then
      S.Map.sel=nil
      b[3]();assert(S.Map.sel==t.cells[d])
      links=links+1
    end
  end
  assert(links==2)
  local owned=S.House.holdings()
  local mapped=0
  for _,b in ipairs(U.screens.estates(t.id)) do
    if b[1]=='g' and b[3][1]=='На карте' then
      mapped=mapped+1
      S.Map.sel=nil
      b[3][2]()
      assert(S.Map.sel==t.cells[T.wardOf(owned[t.id][mapped])])
    end
  end
  assert(mapped==#owned[t.id] and mapped>=2)
  h.home,h.job=home,work
end
assert(S.save() and S.load())
t=S.st.towns[1]
assert(C.ward(t,2)=='Бельвю' and C.ward(t,3)=='Овраги')
-- Isolate a block and test the price cache before and after a same-week change.
for i=37,72 do t.plots[i]=0 end
T.touch(t)
local target=51
T.build(t,S.K.by.house,true,0,target)
local before=T.spot(t,target)
local cost=T.price(t,target)
local nextServices=C.wardInfo(t,3).services
for _,id in ipairs{'store','market','shop'} do
  T.build(t,S.K.by[id],false,0,target+1)
  assert(C.wardInfo(t,2).services==0 and T.spot(t,target)==before)
  T.build(t,S.K.by[id],true,0,target+1)
  assert(C.wardInfo(t,2).services==1 and T.spot(t,target)>before and T.price(t,target)>cost)
  assert(C.wardInfo(t,3).services==nextServices)
  T.close(t,target+1)
  assert(C.wardInfo(t,2).services==0 and T.spot(t,target)<before)
end
print('OK retail, construction, closed premises and same-week repricing')
local towns,plots=0,0
local checkedTabs={}
for size=1,3 do for seed=1,5 do
  life(size,seed*573)
  for _,town in ipairs(S.st.towns) do
    towns=towns+1
    assert(#town.plots==#town.cells*36)
    for _,ru in ipairs{true,false} do
      S.setLang(ru)
      local names={}
      for d,cell in ipairs(town.cells) do
        local name=C.ward(town,d)
        assert(name and not names[name],name)
        names[name]=true
        if #town.cells==4 and not checkedTabs[name] then
          local prev=S.st.hero.town
          S.st.hero.town=town.id
          U.home('place');draw()
          tab(d,town)
          S.st.hero.town=prev
          checkedTabs[name]=true
        end
        assert(S.W.owner(cell)==town.id and T.wardAt(town,cell)==d)
        local m=C.wardInfo(town,d)
        for _,k in ipairs{'wealth','safe','cond','clean','prestige'} do assert(m[k]>=1 and m[k]<=10) end
        assert(m.services>=0 and m.services<=36)
      end
    end
    for i=1,#town.plots do
      plots=plots+1
      assert(town.cells[T.wardOf(i)] and T.spot(town,i)>=40 and T.spot(town,i)<=165)
    end
  end
end end
print('OK 15 worlds',towns,'towns',plots,'plots')
local count=0
for _ in pairs(checkedTabs) do count=count+1 end
assert(count>=38)
print('OK different district labels on the narrowest tabs',count)
local grown={}
for _,town in ipairs(S.st.towns) do
  local n=#town.cells
  if n==2 or n==3 then
    local names={}
    for d=1,n do names[d]=C.ward(town,d) end
    for i,p in ipairs(town.plots) do
      if p==0 or T.condOf(p)==0 then T.build(town,S.K.by.house,true,0,i) end
    end
    local i=T.build(town,S.K.by.shop,true,0)
    if #town.cells>n then
      assert(T.wardOf(i)==n+1 and S.W.owner(town.cells[n+1])==town.id)
      for d,name in ipairs(names) do assert(C.ward(town,d)==name) end
      grown[#grown+1]={town.id,names}
    end
  end
end
assert(#grown>0 and S.save() and S.load())
for _,g in ipairs(grown) do
  for d,name in ipairs(g[2]) do assert(C.ward(S.st.towns[g[1]],d)==name) end
end
print('OK stable district names after growth and reload',#grown)
