-- Life17 Atlas / Licorice 2
local fl,abs,min,max=math.floor,math.abs,math.min,math.max
local function round(x) return fl(x+.5) end
local function clamp(x,a,b) return min(b,max(a,x)) end
local ru=true
local function L(a,b) if ru then return a else return b end end
local seed,profile,season,hero,sel,center,boat=74219,1,2,1,1,1,false
local screen,prev,err,seq='start','map',nil,0
local R,C,B,H,T,W,Z,O,D,S,A,N,P,Cities,Countries,Routes,Lakes
local sizes={{30,20},{40,30},{50,40},{60,50}}
local sizeId,pending,cols,rows,total=1,1,30,20,600
local function resize(n)
 sizeId=n cols=sizes[n][1] rows=sizes[n][2] total=cols*rows
end
local function xy(i) return (i-1)%cols,fl((i-1)/cols) end
local function near(i,d)
 local x,y=xy(i)
 if d==1 then x=x+1 elseif d==4 then x=x-1 else
 x=x+y%2-((d==3 or d==5) and 1 or 0)
 y=y+(d<4 and 1 or -1) end
 if x>=0 and x<cols and y>=0 and y<rows then return y*cols+x+1 end
end
local function key(i,j) return min(i,j)*(total+1)+max(i,j) end
local rng
local function rand(n) rng=(rng%127773)*16807-fl(rng/127773)*2836 if rng<=0 then rng=rng+2147483647 end return 1+fl(rng/2147483647*n) end
local V={month=7,on={true,true,true,false,true,false,false},guide=1}
-- Yield only between complete units of work, never inside a drawing callback.
function V.now()
 if ctx.clock and ctx.clock.millis then return ctx.clock:millis() end
 return 0
end
function V.pause(units)
 local j=V.task
 if not j then return end
 j.left=j.left-units
 if j.left<=0 or V.now()-j.started>=24 then coroutine.yield() end
end
function V.stage(n)
 local j=V.task
 if not j then return end
 j.phase=n
 if n==1 then j.building=true else V.pause(6) end
end

local function smooth()
 local a={}
 for i=1,total do if i%32==0 then V.pause(4) end a[i]=rand(100) end
 for _=1,3 do
 local b={}
 for i=1,total do if i%32==0 then V.pause(9) end local s,k=2*a[i],2
 for d=1,6 do local j=near(i,d) if j then s=s+a[j] k=k+1 end end
 b[i]=clamp(round((s/k-50)*1.45+50),0,100) end
 a=b end
 return a
end
local function lake(i) return W[i]~=nil end
local function city(i) return Cities[S[i]] end
local function title(c) return L(c.ru,c.en) end

local function mark(i,j,river)
 local k=key(i,j)
 if river then R[k]=river else D[k]=true end
end
local function road(i,j) return D[key(i,j)] end
local function stream(i,j) return R[key(i,j)] end
local function country(i) return Countries[C[i]] end

V.temps={{-22,-18,-12,-3,4,8,12,9,4,-3,-12,-19},{-8,-6,1,8,15,19,23,21,15,8,2,-5},{21,23,26,29,33,36,39,38,35,31,27,23},{26,26,27,28,29,30,31,30,29,29,28,27}}
function V.date(m)
 V.month=m season=fl(m%12/3) season=season==0 and 4 or season
end
function V.current()
 local s=fl(V.month%12/3)
 return (s==season or s==0 and season==4) and V.month or ({4,7,10,1})[season]
end
function V.calendar()
 return L({'Январь','Февраль','Март','Апрель','Май','Июнь','Июль','Август','Сентябрь','Октябрь','Ноябрь','Декабрь'},
 {'January','February','March','April','May','June','July','August','September','October','November','December'})
end
function V.encode()
 local bits=0 for k=1,7 do if V.on[k] then bits=bits+2^(k-1) end end
 return fl(100+bits*100+V.current())
end
function V.decode(v)
 local bits=v>=100 and fl(v/100)-1 or 23
 for k=1,7 do V.on[k]=bits%2==1 bits=fl(bits/2) end
 V.date(v>=100 and v%100 or ({4,7,10,1})[v])
end
function V.heat(i)
 local z=Z[i]==3 and O[i]>=55 and 4 or Z[i]
 return V.temps[z][V.current()]-(W[i] and 0 or T[i]==3 and 7 or T[i]==2 and 2 or 0)
end
local function frozen(i) return V.heat(i)<=0 end
local function ice(i)
 return W[i]~=0 and V.temps[Lakes[W[i]].warm][V.current()]<=-3
end
local function crossing(i,j)
 if W[i]==0 or W[j]==0 then return 2 end
 if W[i] or W[j] then return ice(W[i] and i or j) and 3 or 2 end
 if stream(i,j) then
 if road(i,j) and V.quality(road(i,j))~=6 then return 4 end
 if frozen(i) and frozen(j) then return 3 end
 return 2 end
 return 1
end
local parents={}
V.year,V.day,V.elapsed,V.car,V.sheet=2026,1,0,false,1
V.base=2026 V.start=1900
V.unlock={[7]=1860,[12]=1890,[20]=1890,[21]=1900,[31]=1890,[32]=1910,[33]=1830}
function V.tech(j) return V.unlock[j] or 0 end
function V.motor() return V.year>=1890 end
V.daily=40
V.lengths={31,28,31,30,31,30,31,31,30,31,30,31}
function V.length(m,y)
 if m==2 and y%4==0 and (y%100~=0 or y%400==0) then return 29 end
 return V.lengths[m]
end
function V.future(days)
 local d,m,y=V.day+days,V.current(),V.year
 while d>V.length(m,y) do
 d=d-V.length(m,y) m=m+1 if m>12 then m=1 y=y+1 end end
 return d,m,y
end
function V.stamp(days)
 local d,m,y=V.future(days)
 return (d<10 and '0' or '')..d..'.'..(m<10 and '0' or '')..m..'.'..y
end
function V.advance(days)
 local d,m,y=V.future(days)
 V.day=d V.date(m) V.elapsed=V.elapsed+days
 while V.year<y do V.year=V.year+1 V.refresh() end
end
function V.days(c) return fl((c+V.daily-1)/V.daily) end
function V.mode() return V.car and 2 or boat and 3 or 1 end
function V.vehicle() return V.motor() and L('Машина','Car') or L('Повозка','Cart') end
function V.modes() return {L('Пешком','Walk'),V.vehicle(),L('С лодкой','With boat')} end
function V.pickMode(m)
 V.car=m==2 boat=m==3 V.sheet=1 V.daily=V.range(V.person,V.car)
end
V.drive={1,2,3,6} V.cart={3,4,5,7}
function V.costRoad(i) return (V.motor() and V.drive or V.cart)[i] end
V.walk={5,6,6,7,8}
function V.cost(a,j,allow)
 local id=road(a,j)
 if id then
 local state=V.quality(id)
 if V.car then return V.costRoad(state) end
 if state~=6 then return V.walk[state] end end
 if V.car then return nil end
 local c=crossing(a,j)
 if c==2 then if allow then return 10 end return nil end
 if c==3 then return 12 end
 return (T[j]==3 and 28 or T[j]==2 and 15 or 8)+(B[j]==1 and 7 or 0)
end
-- Positive integer weights, at most 35. Tie-break on the number of steps.
local function distances(i,allow)
 parents={}
 local q,dist,cost={{i}},{[i]=0},{[i]=0}
 local n,w=1,0
 while n>0 do
 V.pause(1)
 local bucket=q[1+w%36]
 if not bucket or #bucket==0 then w=w+1 else
 local a=bucket[#bucket] bucket[#bucket]=nil n=n-1
 if cost[a]==w then
 for d=1,6 do local j=near(a,d)
 if j and (not cost[j] or cost[j]>w) then
 local f=V.cost(a,j,allow)
 if f and (not cost[j] or w+f<cost[j] or w+f==cost[j] and dist[a]+1<dist[j]) then
 if cost[j]~=w+f then
 local slot=1+(w+f)%36
 local b=q[slot] or {} q[slot]=b b[#b+1]=j n=n+1 end
 parents[j]=a dist[j]=dist[a]+1 cost[j]=w+f
 end end end end end end
 V.total=cost
 return dist
end
local pref={'Ар','Бель','Вей','Гран','Дор','Эль','Кир','Лан','Мер','Нор','Ор','Рун','Сар','Таль','Фар','Хол'}
local pe={'Ar','Bel','Vey','Gran','Dor','El','Kir','Lan','Mer','Nor','Or','Run','Sar','Tal','Far','Hol'}
local suff={'вик','ден','лин','мор','вен','бург','тон','дар','град','вель','нор','хольм','форд','вуд','рей','ланд'}
local se={'vik','den','lin','mor','ven','burg','ton','dar','grad','vel','nor','holm','ford','wood','rey','land'}
local civic,chance,pendingChance=false,6,6
local economy
local legacy=false
local modern,nations,density,nn,nd,events=false,6,5,3,5,{}
local function frontier()
 -- Independent growth along low-cost corridors, with jittered starting sites.
 local best,owner,queue,done={},{},{},{}
 local latest=0
 local function push(i,n,cost)
 if not best[i] or cost<best[i] then
 latest=max(latest,cost)
 best[i]=cost owner[i]=n
 local b=queue[cost] or {} queue[cost]=b b[#b+1]=i end end
 local remaining=0
 for i=1,total do if i%32==0 then V.pause(4) end if not W[i] then remaining=remaining+1 end end
 local sites={}
 for n=1,nations do
 local i,score
 for m=1,36 do
 local v=rand(total)
 local x,y=xy(v)
 if not W[v] and x>1 and x<cols-2 and y>1 and y<rows-2 then
 local nearest=total
 for _,u in ipairs(sites) do local a,b=xy(u)
 nearest=min(nearest,(x-a)^2+(y-b)^2) end
 local merit=nearest*(60+rand(55))
 if nearest>0 and (not score or merit>score) then i=v score=merit end
 end end
 if not i then return false end
 sites[n]=i push(i,n,1)
 end
 local tick=0
 while remaining>0 and tick<latest and tick<total*40 do
 if tick%64==0 then V.pause(3) end
 tick=tick+1
 local b=queue[tick]
 if b then
 for _,i in ipairs(b) do if not done[i] and best[i]==tick then
 done[i]=true remaining=remaining-1 if remaining%24==0 then V.pause(12) end
 for d=1,6 do local j=near(i,d)
 if j and not done[j] and not W[j] then
 local rough=fl(abs(H[i]-H[j])/9)+(T[j]==3 and 6 or 0)
 push(j,owner[i],tick+2+rough+rand(12)+(stream(i,j) and 22 or 0))
 end end end end queue[tick]=nil end end
 local count={0,0,0,0,0,0}
 for i=1,total do if i%32==0 then V.pause(4) end if owner[i] then count[owner[i]]=count[owner[i]]+1 end end
 for n=1,nations do if count[n]<(modern and 29 or 35) then return false end end
 for _,l in ipairs(Lakes) do
 local scores={0,0,0,0,0,0}
 for _,i in ipairs(l.cells) do for d=1,6 do local j=near(i,d)
 if j and not W[j] then local k=owner[j] scores[k]=scores[k]+1 end end end
 local n=1 for k=2,nations do if scores[k]>scores[n] then n=k end end
 for _,i in ipairs(l.cells) do owner[i]=n end end
 C=owner return true
end

local function roll(i,s,n)
 local h=((seed%1000003)*31+i*997+s*4513+total*11+profile*71)%1000003
 h=(h*1093+719)%1000003
 h=(h*997+fl(h/17)*13)%1000003
 return h%n+1
end
local ocean=true
local ore,dry
local deposits,farms,rail,roads
local function mineral(k)
 return L({'Железо','Медь','Уголь','Серебро','Золото','Олово','Свинец','Бокситы'},{'Iron','Copper','Coal','Silver','Gold','Tin','Lead','Bauxite'})[k]
end
local function metal(i) return mineral(ore[i]) end
local function goods(j)
 return L({'Прокат','Кабель','Кокс','Контакты','Украшения','Припой','Батареи','Нитки','Одежда','Бинты','Резина','Шины','Игрушки','Часы','Утюги','Посуда','Фарфор','Ружья','Пистолеты','Легковые машины','Грузовые машины','Стекло','Бумага','Мебель','Керамика','Инструменты','Насосы','Ткань','Хлопок','Каучук','Алюминий','Самолёты','Поезда'},
 {'Steel','Cable','Coke','Contacts','Jewellery','Solder','Batteries','Thread','Clothing','Bandages','Rubber','Tyres','Toys','Watches','Irons','Tableware','Porcelain','Shotguns','Pistols','Cars','Trucks','Glass','Paper','Furniture','Ceramics','Tools','Pumps','Fabric','Cotton','Natural rubber','Aluminium','Aircraft','Trains'})[j]
end
local function product(t,k) return goods(t.items[k]) end
local function supply()
 farms,deposits={},{}
 local sources={}
 for i=1,total do if i%32==0 then V.pause(4) end
 if ore[i] and roll(i,144,100)<=38 then deposits[i]=(ore[i]+roll(i,145,modern and 7 or 6)-1)%(modern and 8 or 7)+1 end
 if not W[i] and Z[i]>1 and (S[i] and city(i).class==1 or not S[i] and (B[i]==2 or B[i]==1 and Z[i]==3)) then
 local hot=Z[i]==3 and O[i]>=48
 if roll(i,151,100)<=(S[i] and 55 or 19) then
 farms[i]=hot and 30 or B[i]~=1 and 29 or nil
 if farms[i] then sources[#sources+1]=i end end end end
 -- A grower can ship to several settlements. Prefer local suppliers.
 for _,t in ipairs(Cities) do V.pause(3)
 t.items={} t.inputs={} t.from={}
 local h=t.cells[1] local x,y=xy(h)
 local function add(j,parent,site)
 if V.tech(j)>V.base then return end
 if #t.items>=t.now then return end
 for _,v in ipairs(t.items) do if v==j then return end end
 local k=#t.items+1 t.items[k]=j t.inputs[k]=parent t.from[k]=site
 return k end
 if t.mine and V.tech(t.main)>V.base then t.main=26 if t.old then dry[t.old]=nil t.old=nil end t.mine=nil end
 if t.mine then add(t.main,nil,t.mine) end
 if t.factory then add(t.factory==8 and 32 or t.factory==2 and 20 or 33,1)
 if t.factory==2 then add(21,1) end end
 local function chain(crop)
 if #t.items>=t.now then return end
 for _,v in ipairs(t.items) do if v==(crop==29 and 8 or 11) then return end end
 local best,cost
 for ix,i in ipairs(sources) do if ix%48==0 then V.pause(4) end if farms[i]==crop then
 local a,b=xy(i)
 local dist=(a-x)^2+(b-y)^2+(C[i]==t.country and 0 or 225)+(S[i] and 0 or 12)
 if not cost or dist<cost then best=i cost=dist end end end
 if best then
 if crop==29 then
 local p=add(8,nil,best)
 local q=add(28,p)
 if roll(h,133,2)==1 then add(10,q) add(9,q) else add(9,q) add(10,q) end
 else
 local p=add(11,nil,best)
 local q=add(12,p) add(13,p)
 if t.now>6 then add(roll(h,135,2)+19,q) end
 end end end
 local family=roll(h,131,5)
 local first=family%2+29
 if family<=3 and t.now>1 then chain(first) end
 local groups={{14,15,26,27},{17,16,25,22},{20,21,27,26},{18,19,26,15},{23,24,16,14}}
 local group=groups[roll(h,137,5)]
 if modern and roll(h,201,3)~=1 then group=groups[({5,3,2,5,1,2})[Countries[t.origin or t.country].culture]] end
 for _,j in ipairs(group) do add(j) end
 if t.now>=7 then chain(59-first) chain(first) end
 local tyre
 for k,j in ipairs(t.items) do if j==12 then tyre=k end end
 if tyre then for k,j in ipairs(t.items) do if (j==20 or j==21) and k>tyre then t.inputs[k]=tyre end end end
 for j=14,27 do add(j) end
 for j=1,10 do add(j) end
 end
end
-- Road numbers follow whole links. Shared sections retain the main route.
local function register(a,b,kind)
 local id=#roads+1
 roads[id]={a,b,kind}
 return id end
local function segment(a,b,id)
 local k=key(a,b) local old=D[k]
 if not old or roads[old][3]<roads[id][3] then D[k]=id end
end
local function roadname(id)
 return ({'S','P','M'})[roads[id][3]]..'-'..id end
function V.decay(initial,since)
 local age=max(0,V.year-since)
 if age>=20 then return 0 end
 return max(1,initial-fl((initial-1)*age/19))
end
function V.grade(score)
 return score..'/10'
end
function V.roadGrade(id)
 local a=roads[id]
 if not a then return 10 end
 if a.since then return V.decay(a.start,a.since) end
 if not a.annual or a.annual==0 then return a.start end
 local coverage=a.paid/a.annual
 return clamp(round(a.start+(V.year-V.base)*(coverage-.84)),1,10)
end
function V.quality(id)
 local a=roads[id]
 if not a then return 1 end
 if not a.state then
 local damage=max(country(a[1]).damage or 0,country(a[2]).damage or 0)
 local u,v=city(a[1]),city(a[2])
 if u.ghost or v.ghost then
 a.since=min(u.empty or (u.ghost and u.year) or V.base,v.empty or (v.ghost and v.year) or V.base)
 a.state=5
 elseif damage>35 and roll(id,209,100)<=damage+20 then a.state=4
 else a.state=roll(id,207,3) end
 a.start=({8,4,2,0,4})[a.state]+roll(id,932,({2,4,3,2,6})[a.state])
 end
 if a.since then return V.roadGrade(id)==0 and 6 or 5 end
 if not a.annual or V.year==V.base then return a.state end
 local grade=V.roadGrade(id)
 return grade>=9 and 1 or grade<3 and 4 or a.state==2 and 2 or 3
end
function V.conditionName(id)
 return L({'Хорошая','Ремонт','Износ','Разрушена','Заброшена','Руины'},{'Good','Repairs','Worn','Damaged','Abandoned','Ruins'})[V.quality(id)]
end
local function trains()
 rail={}
 -- Intercity tracks share rights of way with the road network.
 for n=1,nations do
 local c=Countries[n] local h=Cities[c.cap].cells[1]
 local q,prev={h},{[h]=0} local k=1
 while k<=#q do if k%32==0 then V.pause(13) end local i=q[k] k=k+1
 for d=1,6 do local j=near(i,d)
 if j and not prev[j] and road(i,j) then q[#q+1]=j prev[j]=i end end end
 for id,t in ipairs(Cities) do V.pause(3)
 if (t.country==n and t.class>1 and id~=c.cap) or (t.country>n and c.adj[t.country] and Countries[t.country].cap==id) then
 local i=t.cells[1]
 if prev[i] then
 while i~=h do local j=prev[i]
 rail[key(i,j)]=true
 if S[i] then city(i).station=true city(i).stop=i end
 if S[j] then city(j).station=true city(j).stop=j end
 i=j end end end end end
 for _,t in ipairs(Cities) do V.pause(3) if t.station then
 for _,a in ipairs(t.cells) do for d=1,6 do local b=near(a,d)
 if b and S[b]==S[a] and road(a,b) then rail[key(a,b)]=true end end end end end
end
local function stops(i)
 local list,seen,q,visited={},{},{i},{[i]=0}
 local k=1
 while k<=#q do if k%32==0 then V.pause(13) end local a=q[k] k=k+1
 for d=1,6 do local j=near(a,d)
 if j and not visited[j] and rail[key(a,j)] and V.quality(road(a,j))~=6 then
 visited[j]=a
 if S[j] and S[j]~=S[i] and not city(j).ghost then
 if not city(j).ghost and not seen[S[j]] then list[#list+1]=j seen[S[j]]=true end
 else q[#q+1]=j end end end end
 return list,visited end
-- The geography is immutable after settlement except for recorded border changes.
local function geology()
 ore,dry={},{}
 for i=1,total do if i%32==0 then V.pause(4) end
 if not W[i] and roll(i,72,100)<=({10,27,55})[T[i]] then
 local v=roll(i,91,100)
 ore[i]=v<=23 and 1 or v<=39 and 2 or v<=62 and 3 or v<=70 and 4 or v<=75 and 5 or v<=82 and 6 or v<=87 and 7 or 8
 end end
end
local function prospect(n,edge)
 local best,score
 for i=1,total do if i%32==0 then V.pause(10) end if C[i]==n and not S[i] and not W[i] and not ore[i] then
 local v=roll(i,306,20) local ok=true local border=false
 for d=1,6 do local j=near(i,d)
 if j and not W[j] then
 if S[j] then ok=false end
 if C[j]~=n then border=true end
 if ore[j] then v=v+8 elseif B[j]==2 then v=v+3 end
 if stream(i,j) then v=v+2 end end end
 if ok and (not edge or border) and (not score or v>score) then best=i score=v end end end
 return best end
local function nation(n)
 local c=Countries[n]
 local k=(seed%6+(n-1)*5)%6+1
 c.culture=k
 local a=roll(n,302,5)
 local root=({'Вель','Саар','Кан','Оль','Мир'})[a]
 local en=({'Vel','Saar','Kan','Ol','Mir'})[a]
 c.ru=({root..'хейм',root..'ская Лига','Аш-'..root..'ан',root..'орра',root..'овье','Тай'..root..'у'})[k]
 c.en=({en..'heim',en..' League','Ash-'..en..'an',en..'orra',en..'ovia','Tai'..en..'u'})[k]
 c.grain=0 c.mines=0 c.bauxite=nil c.fuel=nil c.iron=nil c.land=0
 for i=1,total do if i%32==0 then V.pause(4) end if C[i]==n and not W[i] then
 c.land=c.land+1
 if B[i]==2 then c.grain=c.grain+1 end
 if ore[i] then c.mines=c.mines+1 end
 if ore[i]==8 then c.bauxite=i elseif ore[i]==1 then c.iron=i elseif ore[i]==3 then c.fuel=i end
 end end
end
local function annex(t)
 local a=t.country local i=t.cells[1] local b,changes=nil,0
 local prev=C[near(i,6)]==a and not W[near(i,6)]
 for d=1,6 do local j=near(i,d)
 local same=j and not W[j] and C[j]==a or false
 if same and not prev then changes=changes+1 end prev=same
 if j and not W[j] and C[j]~=a then b=C[j] end end
 if b and changes<=1 then t.origin=a t.country=b C[i]=b return true end
end
local function record(y,k,n,id)
 events[#events+1]={year=y,k=k,n=n,id=id} end
-- Use a private random stream so that calendar draws never change the map.
function V.centuries()
 events={}
 local state=(seed%800000+total*7+profile*907+nations*137+density*83)+1
 local function draw(n)
 state=(state%127773)*16807-fl(state/127773)*2836
 if state<=0 then state=state+2147483647 end
 return 1+fl(state/2147483647*n) end
 for n,c in ipairs(Countries) do
 c.damage=draw(13) c.bonus=0 c.boom=(V.base-66) c.flu=nil
 c.tech=fl(110*c.mines/c.land)+draw(27)+(c.iron and 13 or 0)+(c.bauxite and 12 or 0)
 c.high=clamp(45+c.tech+fl(85*c.grain/c.land),65,175)
 end
 for id,t in ipairs(Cities) do V.pause(3)
 t.founded=1220+draw(508) t.initial=t.pop t.prewar=t.pop t.preflu=t.pop
 t.originId=id t.maxpop=t.pop t.log={}
 end
 local function point(t,year,label)
 t.log[#t.log+1]={year,t.pop,label}
 t.maxpop=max(t.maxpop,t.pop) end
 local function abandon(id,year,cause,site)
 local t=Cities[id] local c=Countries[t.country]
 t.ghost=site or -id t.reason=cause t.empty=year
 t.ruin=V.base-year>=20 t.peak=t.pop t.lastPop=t.pop
 t.startFall=max(1750,year-(cause=='battle' and 2 or draw(12)+12))
 t.archive=cause=='mine' and 3 or ({16,17,22,23,24,25,28})[draw(7)]
 t.was=draw(4)+1
 if site then
 t.span=t.startFall-t.founded dry[site]=t.startFall
 c.exhaust=t.startFall c.damage=c.damage+9 end
 local target=Cities[c.cap]
 t.dest=c.cap
 local moved=cause=='battle' and fl(t.pop*.72) or t.pop
 target.pop=target.pop+moved
 point(target,year,'arrivals')
 t.pop=0
 point(t,year,cause)
 end
 local function locate(y,why)
 local start=draw(#Cities)
 for k=0,#Cities-1 do local id=(start+k-1)%#Cities+1
 local t=Cities[id] local c=Countries[t.country]
 if not t.ghost and c.cap~=id and not t.arrivals and t.class>1 and #t.cells==1 then
 if why=='war' then
 if not t.origin and annex(t) then return id end
 elseif why=='mine' then
 for d=1,6 do local j=near(t.cells[1],d)
 if j and ore[j]==3 and not dry[j] and C[j]==t.country then return id,j end end
 elseif t.pop<Cities[c.cap].pop then return id end end end end
 local due=1775
 for y=1775,V.base do if y%20==0 then V.pause(4) end
 if y>=due and draw(100)<=chance then
 local k=draw(100)
 local why=k<=25 and 'war' or k<=43 and 'jobs' or k<=58 and 'mine' or k<=69 and 'flu' or k<=80 and 'boom' or k<=90 and 'trade' or 'slump'
 local id,site
 if why=='war' or why=='mine' or why=='jobs' then
 id,site=locate(y,why)
 if not id then why=why=='mine' and 'jobs' or 'slump'
 if why=='jobs' then id=locate(y,why) if not id then why='boom' end end end end
 local t=Cities[id] local lost=0
 if why=='war' then
 local a,b=Countries[t.origin],Countries[t.country]
 a.loss=y a.damage=a.damage+26 b.gain=y b.bonus=b.bonus+6
 t.war=y t.prewar=t.pop
 if draw(100)<=38 then abandon(id,y,'battle') else t.pop=fl(t.pop*.73) point(t,y,'war') end
 elseif why=='mine' or why=='jobs' then abandon(id,y,why,site)
 else
 for _,c in ipairs(Countries) do
 if why=='flu' then c.flu=y c.damage=c.damage+draw(11)
 elseif why=='boom' then c.boom=clamp(y,(V.base-86),(V.base-7)) c.bonus=c.bonus+9
 elseif why=='trade' then c.bonus=c.bonus+fl(38*c.grain/c.land)+3
 else c.damage=c.damage+fl(55*c.mines/c.land)+4 end end
 for _,u in ipairs(Cities) do if not u.ghost then
 local old=u.pop
 if why=='flu' then u.preflu=old u.pop=max(1,fl(old*(100-draw(15))/100)) lost=lost+old-u.pop
 elseif why=='boom' then u.pop=fl(old*(103+draw(12))/100)
 elseif why=='slump' then u.pop=max(1,fl(old*(100-draw(8))/100)) end
 if old~=u.pop then point(u,y,why) end end end end
 record(y,why,t and t.country,id) events[#events].lost=lost
 due=y+21
 end end
 for n,c in ipairs(Countries) do
 c.ids={} c.pop=0 c.cap=nil
 c.damage=min(105,c.damage) c.high=min(180,c.high+c.bonus)
 c.inc=clamp(c.high-c.damage,22,170)
 c.ind=min(100,fl(c.tech*c.inc/92))
 c.developed=c.inc>=98 and c.ind>=60
 end
 for id,t in ipairs(Cities) do V.pause(3)
 local c=Countries[t.country] c.ids[#c.ids+1]=id
 if not t.ghost then
 if not c.cap or Cities[c.cap].pop<t.pop then c.cap=id end
 if c.flu and t.class<=2 and t.preflu>t.pop and t.pop<t.initial*.76 then t.decline=true end end
 c.pop=c.pop+t.pop
 for m,i in ipairs(t.cells) do P[i]=fl(t.pop/#t.cells)+(m<=t.pop%#t.cells and 1 or 0) end end
 local leader
 for n,c in ipairs(Countries) do
 if c.developed and c.bauxite and (not leader or Countries[leader].ind<c.ind) then leader=n end end
 for n,c in ipairs(Countries) do if c.developed then
 local t=Cities[c.cap] t.air=true
 if leader==n then t.factory=8 elseif c.iron then t.factory=c.culture%2==0 and 2 or 1 end
 for _,id in ipairs(c.ids) do V.pause(2) local u=Cities[id]
 if not u.ghost and u.class>1 and id~=c.cap then
 u.air=u.class>=3
 if t.factory==8 and c.iron then u.factory=1 end break end end end end
end

local function timeline()
 if civic then return V.centuries() end
 events={}
 local war=1895+roll(1,301,55)
 local flu=(V.base-18)+roll(1,99,11)
 local boom=1955+roll(2,301,19)
 local crash=1981+roll(3,301,18)
 local captured
 for a=1,#Cities do
 local id=(a-1+(seed%nations)*fl(#Cities/nations))%#Cities+1
 local t=Cities[id]
 local c=Countries[t.country]
 t.founded=1250+roll(t.cells[1],32,632)
 if not captured and nations>1 and seed%7~=0 and #t.cells==1 and t.class>1 and id~=c.cap and annex(t) then
 captured=id
 record(war,'war',t.country,id)
 Countries[t.origin].loss=war Countries[t.country].gain=war
 t.war=war end end
 for n=1,nations do
 local c=Countries[n] nation(n)
 c.pop=0 c.ids={} c.cap=nil
 c.tech=fl(110*c.mines/c.land)+roll(n,503,27)+(c.iron and 13 or 0)+(c.bauxite and 12 or 0)
 c.high=clamp(45+c.tech+fl(85*c.grain/c.land)+(c.gain and 10 or 0),65,175)
 c.flu=flu c.damage=(c.loss and 36 or 0)+roll(n,510,14)
 c.boom=boom end
 record(boom,'boom') record(flu,'flu')
 local ghost,site
 for id,t in ipairs(Cities) do V.pause(3)
 local c=Countries[t.country]
 c.ids[#c.ids+1]=id
 if not c.cap or t.pop>Cities[c.cap].pop then c.cap=id end end
 for id,t in ipairs(Cities) do V.pause(3)
 local c=Countries[t.country]
 if id~=c.cap and not t.origin and #t.cells==1 then
 for d=1,6 do local j=near(t.cells[1],d)
 if j and ore[j]==3 and C[j]==t.country and not S[j] and (not ghost or Cities[ghost].class<t.class) then ghost=id site=j end end end end
 if ghost and roll(1,537,5)~=5 then
 local t=Cities[ghost] local c=Countries[t.country]
 t.span=seed%3==0 and 590 or 100+roll(site,625,380)
 t.ghost=site t.class=2 t.founded=crash-t.span t.peak=seed%3==0 and 50000 or 12000+roll(site,622,68)*1000
 t.mid=round(t.peak*.624) t.late=round(t.peak*.1296) t.pop=0 t.year=crash
 dry[site]=crash c.damage=c.damage+17 c.exhaust=crash
 record(crash,'coal',t.country,ghost) record(crash+25,'empty',t.country,ghost)
 end
 record(crash-1,'slump')
 local shock=seed%2==0 and 'drought' or 'trade'
 record(boom+8,shock)
 for n=1,nations do local c=Countries[n]
 c.damage=c.damage+fl(55*c.mines/c.land)
 if shock=='drought' then c.damage=c.damage+fl(42*c.grain/c.land)
 else c.high=min(180,c.high+fl(28*c.grain/c.land)) end
 c.inc=clamp(c.high-c.damage,25,168)
 c.ind=min(100,fl(c.tech*c.inc/92))
 c.developed=c.inc>=98 and c.ind>=60
 c.hub=c.cap
 c.cap=nil
 end
 for id,t in ipairs(Cities) do V.pause(3)
 local c=Countries[t.country] local h=t.cells[1]
 if not t.ghost then
 local original=t.pop
 t.prewar=original
 if t.war then t.pop=fl(t.pop*.73) end
 t.preflu=t.pop
 local loss=roll(h,501,11)+fl(c.damage/5)
 if t.class<=2 and t.pop>1200 and roll(h,87,10)<=2 then loss=55+roll(h,504,33) t.decline=true end
 t.pop=max(1,fl(t.pop*(100-loss)/100))
 if not c.cap or t.pop>Cities[c.cap].pop then c.cap=id end end
 c.pop=c.pop+t.pop
 for m,i in ipairs(t.cells) do P[i]=fl(t.pop/#t.cells)+(m<=t.pop%#t.cells and 1 or 0) end
 end
 local leader
 for n=1,nations do local c=Countries[n]
 if c.developed and c.bauxite and (not leader or Countries[leader].ind<c.ind) then leader=n end end
 for n=1,nations do local c=Countries[n]
 if c.developed then
 local t=Cities[c.cap] t.air=true
 if leader==n then t.factory=8 elseif c.iron then t.factory=(c.culture%2==0 and 2 or 1) end
 for _,id in ipairs(c.ids) do V.pause(2) local u=Cities[id]
 if id~=c.cap and u.class>=3 and not u.ghost then u.air=true break end end
 if c.iron and t.factory==8 then for _,id in ipairs(c.ids) do V.pause(2) local u=Cities[id]
 if not u.ghost and u.class>1 and id~=c.cap then u.factory=1 break end end end
 end end
 -- Events are inserted by theme. Keep equal years in insertion order.
 for i=2,#events do local j=i
 while j>1 and events[j].year<events[j-1].year do events[j-1],events[j]=events[j],events[j-1] j=j-1 end end
end
local function specialities()
 for n=1,nations do
 local c=Countries[n]
 local scores={fl(36*c.grain/c.land),fl(25*c.mines/c.land),0,0,0,0}
 if c.exhaust then scores[2]=fl(scores[2]/2) end
 if c.culture==3 or c.culture==4 then scores[1]=scores[1]+3 end
 local plants=0
 for _,id in ipairs(c.ids) do V.pause(2) local t=Cities[id]
 plants=plants+t.now
 for _,v in ipairs(t.items) do
 local k=({[20]=3,[21]=3,[32]=4,[33]=5,[8]=6,[9]=6,[28]=6})[v]
 if k then scores[k]=scores[k]+(k==4 and 13 or k==5 and 8 or k==6 and 2 or 4) end end end
 c.focus=1
 for k=2,6 do if scores[k]>scores[c.focus] then c.focus=k end end
 c.plants=plants
 end
end

local function industry()
 if not modern then
 ore,dry={},{}
 for i=1,total do if i%32==0 then V.pause(4) end
 if not W[i] and not S[i] and roll(i,72,100)<=({9,23,52})[T[i]] then
 local v=roll(i,91,100)
 ore[i]=v<=25 and 1 or v<=45 and 2 or v<=70 and 3 or v<=79 and 4 or v<=84 and 5 or v<=93 and 6 or 7
 end end
 end
 local taken={}
 if modern then for i in pairs(dry) do taken[i]=true end
 for n=1,nations do local c=Countries[n] if c.developed then
 if c.bauxite then taken[c.bauxite]=true end
 if c.iron then taken[c.iron]=true end end end end
 for id,t in ipairs(Cities) do V.pause(3)
 local h=t.cells[1] local x,y=xy(h)
 local event=roll(h,87,10)
 local small=t.class<=2
 local decline=t.decline or not modern and small and t.pop>1200 and event<=2
 t.now=({0,1,2,4,7,10})[t.class]+roll(h,81,t.class==1 and 1 or 3)-1
 if decline then t.now=roll(h,83,2)-1 end
 t.before=t.now==0 and not decline and 0 or decline and 3+roll(h,82,6) or max(1,t.now-roll(h,89,3)+1)
 t.peak=decline and t.pop*(2+roll(h,84,4))+15000 or t.pop
 t.event=decline and 1 or t.now==0 and 0 or event
 t.year=(V.base-46)+roll(h,85,33)
 t.main=7+roll(h,86,7)
 if modern then
 t.peak=t.ghost and (t.lastPop or t.peak) or decline and t.preflu or t.pop
 if t.ghost then t.before=t.was or 5 t.now=0 t.year=t.startFall or dry[t.ghost]
 elseif t.factory then
 t.decline=false t.peak=t.pop
 t.mine=t.factory==8 and Countries[t.country].bauxite or Countries[t.country].iron
 t.main=t.factory==8 and 31 or 1 t.now=max(t.now,3) t.before=min(t.before,t.now)
 end end
 if t.now>0 and not decline and not t.factory then
 local function nearest(except)
 local best,score
 for b=max(0,y-7),min(rows-1,y+7) do
 for a=max(0,x-7),min(cols-1,x+7) do
 local i=b*cols+a+1
 if ore[i] and C[i]==t.country and not taken[i] and ore[i]~=except then
 local dist=(a-x)^2+(b-y)^2
 if not score or dist<score then best=i score=dist end end end end
 return best end
 local i=nearest()
 if i and event<=3 then
 local j=nearest(ore[i])
 if j then t.old=i dry[i]=t.year taken[i]=true i=j end end
 if i then taken[i]=true t.mine=i t.main=ore[i]==8 and 31 or ore[i] end
 end
 end
end

function V.adopt()
 if V.base==2026 then return end
 for _,t in ipairs(Cities) do
 if t.futureAir and V.year>=1910 then t.air=true end
 if t.plan and V.year>=V.tech(t.plan==8 and 32 or 20) then
 t.factory=t.plan t.plan=nil
 t.mine=t.factory==8 and Countries[t.country].bauxite or Countries[t.country].iron
 t.main=t.factory==8 and 31 or 1 t.now=max(t.now,3)
 t.items[1]=t.main t.items[2]=t.factory==8 and 32 or 20
 t.from[1]=t.mine t.from[2]=nil t.inputs[1]=nil t.inputs[2]=1
 if not t.items[3] then t.items[3]=26 end
 local used={[t.items[1]]=true,[t.items[2]]=true}
 for j=3,#t.items do
 if used[t.items[j]] or t.inputs[j] and t.inputs[j]<=2 then
 for _,k in ipairs({26,27,16,17,22,23,24,25,14,15,9,10}) do
 if not used[k] then t.items[j]=k t.from[j]=nil t.inputs[j]=nil break end end end
 used[t.items[j]]=true end
 end end
end
local function gen(savedHero)
 V.stage(1) V.stocks=nil V.siteN=nil V.filter=1 V.page=1
 V.total=nil V.world=nil V.stocks=nil ore=nil dry=nil deposits=nil farms=nil rail=nil
 events={} roads={}
 R,C,B,H,T,W,Z,O,D,S,A,N,P,Cities,Countries,Routes,Lakes=nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil
 parents={}
 rng=seed
 V.stage(2)
 R,C,B,H,T,W,Z,O,D,S,A,N,P,Cities,Countries,Routes,Lakes={},{},{},smooth(),{},{},{},smooth(),{},{},{},{},{},{},{},{},{}
 local q={}
 if modern then for i=1,total do if i%32==0 then V.pause(4) end C[i]=1 end else
 for n=1,nations do
 local p=(seed+n*5)%16+1
 Countries[n]={ru=pref[p]..'ия',en=pe[p]..'ia',pop=0,area=0,forest=0,size=0,ind=rand(100),inc=40+rand(120),adj={},ids={}}
 local i=(fl((n-1)/3)*rows/2+fl(rows/4)-2+rand(3))*cols+fl(((n-1)%3+.5)*cols/3)-2+rand(4)
 q[n]=i C[i]=n end end
 for i=1,total do if i%32==0 then V.pause(4) end
 local x,y=xy(i)
 local heat=y*100/(rows-1)-H[i]/5+rand(11)-6-(profile==2 and 35 or 0)
 Z[i]=profile==4 and 3 or profile==3 and 2 or heat<25 and 1 or heat<65 and 2 or 3
 T[i]=H[i]<40 and 1 or H[i]<70 and 2 or 3
 B[i]=O[i]>=57 and 1 or O[i]<32 and Z[i]==3 and 4 or T[i]==3 and 5 or O[i]>29 and rand(3)>1 and 2 or 3
 A[i]=49+rand(201)
 end
 -- Contiguous country growth
 local h=1
 while h<=#q do if h%24==0 then V.pause(9) end local i=q[h] h=h+1 local offset=rand(6)
 for k=1,6 do local j=near(i,1+(offset+k)%6)
 if j and not C[j] then C[j]=C[i] q[#q+1]=j end end end
 if ocean then
 local depth=fl(rows*.16)
 for x=0,cols-1 do
 depth=clamp(depth+rand(3)-2,fl(rows*.10),fl(rows*.23))
 for y=rows-depth,rows-1 do W[y*cols+x+1]=0 end end end
 for n=1,3+rand(5)+3*(sizeId-1) do V.pause(10)
 local a,best=nil,-1000
 for _=1,45 do local i=rand(total) local score=O[i]-H[i]+rand(30)
 if not W[i] and score>best then
 local good=true for d=1,6 do if C[near(i,d)]~=C[i] or W[near(i,d)] then good=false end end
 if good then a=i best=score end end end
 if a then
 local l={warm=1,cells={a}} Lakes[#Lakes+1]=l W[a]=#Lakes
 for k=2,rand(5) do local j=near(a,rand(6))
 if j and not W[j] and C[j]==C[a] then
 local ok=true for d=1,6 do local v=W[near(j,d)] if C[near(j,d)]~=C[a] or v and v~=W[a] then ok=false end end
 if ok then W[j]=W[a] l.cells[#l.cells+1]=j end end end
 for _,i in ipairs(l.cells) do for d=1,6 do l.warm=max(l.warm,Z[i],Z[near(i,d)] or 0) end end
 end end
 -- Two banks follow a zig-zag along shared edges
 local count=4+rand(5)+2*(sizeId-1)
 for n=1,count do
 local x=fl((n-.5)*cols/count)+rand(2)-2
 local y0=rand(6)-1
 for y=y0,rows-1 do
 local i=y*cols+x+1
 if W[i] or W[i+1] then break end
 mark(i,i+1,n)
 if y<rows-1 then
 local j=near(i,2) local left=rand(2)==1
 if x<=1 then left=false elseif x>=cols-3 then left=true end
 if W[j] then break end
 mark(left and i or i+1,j,n)
 x=x+y%2-(left and 1 or 0)
 end end end
 if modern then
 V.stage(3) geology()
 for n=1,nations do Countries[n]={pop=0,area=0,forest=0,size=0,adj={},ids={}} end
 local tries=0
 while not frontier() do tries=tries+1 if tries>100 then error('land') end end
 for n=1,nations do nation(n) end
 elseif not legacy then for attempt=1,8 do if frontier() then break end end end
 Countries[0]={ru='Южный океан',en='South Ocean'}
 for i=1,total do if i%32==0 then V.pause(4) end if W[i]==0 then C[i]=0 end end
 local borders={}
 local function boundaries()
 for i=1,total do if i%32==0 then V.pause(10) end if not W[i] then
 local a=country(i) a.size=a.size+1 a.area=a.area+A[i]
 for d=1,3 do local j=near(i,d)
 if j and not W[j] and C[i]~=C[j] then
 local k=key(C[i],C[j]) local cost=T[i]+T[j]+(stream(i,j) and 8 or 0)
 if not borders[k] or borders[k][3]>cost then borders[k]={i,j,cost} end
 a.adj[C[j]]=true country(j).adj[C[i]]=true end end end end
 end
 if not modern then boundaries() end
 -- Reuse pathfinding buffers across roads. Every visited cell is queued.
 local queue,par,cost,waiting={},{},{},{}
 local function link(a,b,id)
 if a==b then return end
 id=id or register(a,b,city(a).class>1 and city(b).class>1 and 3 or 2)
 queue[1]=a cost[a]=0 waiting[a]=true
 local h=1
 while h<=#queue do if h%24==0 then V.pause(13) end local i=queue[h] h=h+1 waiting[i]=false
 if not cost[b] or cost[i]<cost[b] then
 for d=1,6 do local j=near(i,d)
 if j and not W[j] and C[j]==C[a] then
 local f=cost[i]+(road(i,j) and 1 or (T[j]==3 and 5 or T[j])+(B[j]==1 and 1 or 0)+(stream(i,j) and 8 or 0))
 if not cost[j] or f<cost[j] then
 cost[j]=f par[j]=i if not waiting[j] then queue[#queue+1]=j waiting[j]=true end end end end end end
 while par[b] do segment(b,par[b],id) b=par[b] end
 for k=#queue,1,-1 do
 if k%128==0 then V.pause(3) end
 local cell=queue[k]
 cost[cell]=nil par[cell]=nil waiting[cell]=nil queue[k]=nil
 end
 end
 V.stage(4)
 local limits={50,10000,50000,250000,1000000,5000000,12000001}
 for n=1,nations do
 local c=Countries[n] local towns=modern and density or 2+rand(4)
 for t=1,modern and towns+fl(towns*.7)+1 or towns+3+rand(6) do V.pause(5)
 local z=rand(100) local class=t>towns and 1 or z<=38 and 2 or z<=70 and 3 or z<=92 and 4 or z<=98 and 5 or 6
 if modern and t==2 then class=2 end
 local size=max(1,class-2+rand(2)-1)
 if class==6 then size=4+rand(2) end
 local i
 if modern and t<=2 then i=prospect(n,t==2) end
 for _=1,modern and 1200 or 240 do if _%64==0 then V.pause(5) end if i then break end local v=rand(total)
 if C[v]==n and not S[v] and not W[v] and (not modern or not ore[v]) then
 local ok=true for d=1,6 do if S[near(v,d)] and class>1 then ok=false end end
 if ok then i=v break end end end
 if i then
 local id=#Cities+1 local v=(seed+id*73)%256 local p=v%16+1 local s=fl(v/16)+1
 local town={ru=pref[p]..suff[s],en=pe[p]..se[s],cells={i},country=n}
 if modern then
 local k=c.culture
 town.ru=pref[p]..({'вик','фельд','абад','елло','ов','ами'})[k]..({'','а','ен','о','ир','ис'})[fl((t-1)/16)+1]
 town.en=pe[p]..({'vik','feld','abad','ello','ov','ami'})[k]..({'','a','en','o','ir','is'})[fl((t-1)/16)+1]
 end
 Cities[id]=town c.ids[#c.ids+1]=id S[i]=id
 for m=2,size do
 local j,from
 for _,a in ipairs(town.cells) do
 for d=1,6 do local b=near(a,d)
 if b and C[b]==n and not W[b] and not S[b] and (not modern or not ore[b]) then
 local ok=true for e=1,6 do local u=S[near(b,e)] if u and u~=id then ok=false end end
 if ok then j=b from=a break end end end
 if j then break end end
 if j then S[j]=id town.cells[m]=j segment(from,j,register(from,j,1)) else break end end
 class=min(class,#town.cells+2)
 if class==6 and #town.cells<5 then class=5 end
 town.class=class town.pop=limits[class]+rand(limits[class+1]-limits[class])-1
 c.pop=c.pop+town.pop
 for m,a in ipairs(town.cells) do N[a]=m P[a]=fl(town.pop/#town.cells)+(m<=town.pop%#town.cells and 1 or 0) end
 if not c.cap or (class>1 and town.pop>Cities[c.cap].pop) then c.cap=id end
 if not modern and #c.ids>1 then
 local best,score
 for m=1,#c.ids-1 do local a=Cities[c.ids[m]].cells[1] local x,y=xy(a) local u,w=xy(i)
 local f=(x-u)^2+(y-w)^2
 if not score or f<score then best=a score=f end end
 link(i,best) end
 end end
 if not modern and #c.ids>3 then link(Cities[c.ids[1]].cells[1],Cities[c.ids[3]].cells[1]) end
 end
 if modern then
 V.stage(5) timeline() boundaries()
 for _,c in ipairs(Countries) do
 for m=2,#c.ids do
 local a=Cities[c.ids[m]].cells[1] local x,y=xy(a) local best,score
 for j=1,m-1 do local b=Cities[c.ids[j]].cells[1] local u,v=xy(b)
 local f=(x-u)^2+(y-v)^2
 if not score or f<score then best=b score=f end end
 link(a,best)
 if c.high>116 and m%3==0 then link(a,Cities[c.cap].cells[1]) end
 end end end
 for n=1,nations do for m=n+1,nations do local edge=borders[key(n,m)]
 if edge then local id=register(Cities[Countries[n].cap].cells[1],Cities[Countries[m].cap].cells[1],3) segment(edge[1],edge[2],id)
 for a=1,2 do local i=edge[a] link(i,Cities[country(i).cap].cells[1],id) end end end end
 for i=1,total do if i%32==0 then V.pause(4) end if not W[i] and B[i]==1 then local c=country(i) c.forest=c.forest+A[i] end end
 queue,par,cost,waiting=nil,nil,nil,nil
 V.stage(6)
 if V.base<2026 then
 for _,t in ipairs(Cities) do
 if V.base<1910 then t.futureAir=t.air t.air=nil end
 if t.factory and V.base<V.tech(t.factory==8 and 32 or t.factory==2 and 20 or 33) then
 t.plan=t.factory t.factory=Countries[t.country].iron and 1 or nil end end end
 industry() supply() V.adopt() trains()
 for n,c in ipairs(Countries) do
 c.flag=1+(n+roll(1,319,6)-2)%6 c.symbol=roll(n,320,3) end
 if modern then specialities() end
 if civic then economy() end V.restored=nil
 hero=Cities[rand(#Cities)].cells[1] if modern and city(hero).ghost then hero=Cities[Countries[1].cap].cells[1] end sel=hero center=hero
 if savedHero and savedHero>=1 and savedHero<=total then hero=savedHero end
 V.spawn() V.daily=V.range(V.person,V.car)
 V.stage(9)
 Routes=distances(hero,boat)
end
local function seasons() return L({'Весна','Лето','Осень','Зима'},{'Spring','Summer','Autumn','Winter'}) end
local function profiles() return L({'Смешанный','Холодный','Умеренный','Жаркий'},{'Mixed','Cold','Temperate','Hot'}) end
local function climate(i) return L({'Холодный','Умеренный','Жаркий сухой','Тропический'},{'Cold','Temperate','Hot dry','Tropical'})[Z[i]==3 and O[i]>=55 and 4 or Z[i]] end
local function temp(i) local n=V.heat(i) return (n>0 and '+' or '')..n..' °C' end
function V.game(i)
 if W[i] or S[i] then return end
 if B[i]==1 then return Z[i]==3 and L('кабан','boar') or L({'олень','заяц','кабан'},{'deer','hare','boar'})[roll(i,6,3)] end
 if B[i]~=2 and roll(i,424,100)<=(T[i]==2 and 32 or B[i]==3 and 18 or 0) then
 return L({'косуля','заяц','лиса'},{'roe deer','hare','fox'})[roll(i,425,3)] end
end
local function cover(i) return L({'Лес','Поле','Луг','Пески','Скалы'},{'Forest','Fields','Meadow','Sand','Rocks'})[B[i]] end
local function terrain(i) return L({'Равнина','Холмы','Горы'},{'Plain','Hills','Mountains'})[T[i]] end
local function name(i)
 if W[i]==0 then return title(Countries[0]) end
 if W[i] then return L('Озеро ','Lake ')..W[i] end
 if S[i] then local t=city(i) return title(t)..(#t.cells>1 and ' '..N[i]..'/'..#t.cells or '') end
 return cover(i)..' / '..terrain(i)
end
local function water(i)
 local s=''
 if W[i]==0 then return L('Солёная вода','Salt water') end
 if W[i] then return ice(i) and L('Лёд, рыба подо льдом','Ice, fish under ice') or L('Вода, рыба','Open water, fish') end
 if frozen(i) then s=L('Снег ','Snow ') end
 local a,b=false,false
 for d=1,6 do local j=near(i,d)
 if j then if W[j]==0 then a=2 elseif W[j] then a=a or 1 end if stream(i,j) then b=true end end end
 if a==2 then s=s..L('Побережье ','Coast ') elseif a then s=s..L('Берег озера ','Lakeshore ') end
 if b then s=s..L('Река','River') end
 if s=='' then s=L('Нет источника','No source') end
 return s
end
local function steps(i) return Routes[i] and L('Шагов от героя: ','Steps from home: ')..Routes[i] or V.car and L('Нет проезда','No car access') or L('Нужна лодка','Boat required') end
local function hash(s)
 local h=1 for i=1,#s do h=(h*131+string.byte(s,i))%10000019 end return h end
local function save()
 if not S then return end
 seq=seq+1
 local s=table.concat({seq,seed,profile,V.encode(),sel,center,ru and 1 or 0,boat and 1 or 0,hero,sizeId,legacy and 0 or ocean and 2 or 1},',')
 if modern then s=s..','..nations..','..density end
 if civic then s=s..','..chance end
 s=s..','..V.year..','..V.day..','..V.elapsed..','..V.mode()..',12012'
 if civic and V.year>V.base then
 local parts={s}
 for _,t in ipairs(Cities) do V.pause(3) parts[#parts+1]=t.pop parts[#parts+1]=t.d.kids parts[#parts+1]=t.d.old end
 s=table.concat(parts,',')..','..#Cities..',14014' end
 if V.base~=2026 then s=s..','..V.base..',10001' end
 s=s..V.pack()
 s=s..','..hash(s)
 local ok=pcall(function() local f='world'..(seq%2)..'.txt' ctx.storage:write(f,s) if ctx.storage:read(f)~=s then err='Save failed' end end)
 if not ok then err='Save failed' end
end
local function load(scan)
 local savedHero
 for n=0,1 do
 local ok,s=pcall(function() return ctx.storage:read('world'..n..'.txt') end)
 if ok and type(s)=='string' then
 local a,b=s:match('^(.*),(%d+)$')
 if a and hash(a)==tonumber(b) then
 local extra=a:match('(|.*)$')
 a=a:match('^[%d,]+') or ''
 local v={} for t in a:gmatch('%d+') do v[#v+1]=tonumber(t) end
 local restored
 local epoch=2026
 if v[#v]==10001 and #v>=21 and v[#v-1]>=1850 and v[#v-1]<=2005 then
 table.remove(v) epoch=table.remove(v) end
 if #v>=21 and v[#v]==14014 and #v==21+3*v[#v-1] then
 restored={} for i=1,v[#v-1] do local j=17+3*i restored[i]={v[j],v[j+1],v[j+2]} end
 for j=#v,20,-1 do v[j]=nil end end
 local year,day,elapsed,mode=2026,1,0,nil
 if #v>=16 and v[#v]==12012 then
 table.remove(v) mode=table.remove(v) elapsed=table.remove(v) day=table.remove(v) year=table.remove(v)
 end
 if (#v==8 or #v==9 or #v==10 or #v==11 or #v==13 or #v==14) and v[1]>seq then if not scan then V.unpack(extra) end V.base=epoch V.restored=restored civic=#v==14 chance=v[14] or 6 pendingChance=chance modern=#v>=13 nations=v[12] or 6 density=v[13] or 5 nn=modern and nations or 3 nd=density ocean=v[11]==2 legacy=(v[11] or 0)==0 resize(v[10] or 1) savedHero=v[9]  seq,seed,profile,season,sel,center,ru,boat=v[1],v[2],v[3],v[4],v[5],v[6],v[7]==1,v[8]==1 V.decode(v[4]) V.year=year V.day=day V.elapsed=elapsed V.pickMode(mode or (boat and 3 or 1)) end end end end
 if scan then
 V.saved=seq>0 and seed or nil V.restored=nil
 civic=false S=nil screen='start'
 pending=1 nn=3 nd=5
 return end
 if seq>0 then local a,b=sel,center gen(savedHero) sel,center=a,b screen='map' end
end
local g,hits,tiles,dx,dy,draft,mode,backto
local function line(x,y,u,v) g:line(clamp(round(x),0,479),round(y),clamp(round(u),0,479),round(v)) end
local function box(x,y,w,h) g:rect(round(x),round(y),round(w),round(h)) end
local function text(x,y,s,w,sz,mid)
 s=tostring(s) w=w or 470-x sz=sz or 22
 local f=ctx.fonts.small
 pcall(function() f=ctx.fonts:size(sz) end)
 local function width() return f:measure(s) end
 while width()>w and sz>16 do sz=sz-2 pcall(function() f=ctx.fonts:size(sz) end) end
 if width()>w then while #s>0 and width()>w-20 do s=s:gsub('[%z\1-\127\194-\244][\128-\191]*$','') end s=s..'..' end
 if mid then x=x+fl((w-width())/2) end
 g:text(round(x),round(y),s,{font=f})
end
local function btn(x,y,w,h,s,fn)
 box(x+2,y+2,w-4,h-4) text(x+6,y+(h-26)/2,s,w-12,22,true)
 hits[#hits+1]={x,y,w,h,fn}
end
local function go(s) return function() screen=s end end
local function header(s)
 text(14,10,s,450,31) line(12,56,468,56) line(12,59,468,59)
end
local function bottom(fn) btn(6,645,468,56,L('Назад','Back'),fn or go('map')) end
local function tab(n,s,fn) btn(8,68+55*n,464,54,s,fn) end
local fill={fill=true}
local function ink(x,y,w,h) g:rect(round(x),round(y),w,h,fill) end
local function icon(x,y,k)
 local r='480101460205440309430411410515390619370711490711360810510810340911520911321011541011301111561111281211581211271311591311251411611411231511631511211612641612191712661712181811681811161911601906701911142012392001592008712012122112382103572112732112112211382203572212752211092312372305562314762312072412362407552416782412072510352508552516802510072608352604402604552616822608072707342704412704552716832707072805332805412805552816852805072905322905422904552916852905073005323004433004563014853005073105313104433105573112853105073205303205443204573212853205073305303304453304593308853305073405293404453405603406853405073505283504463504633501853505073605273605463605623603853605073705273704353701473705613705853705073805263804333803423801483805603807853805073905253904323905413903483905593904643904853905074005254004314007414005494005584004654004854005074105234101254103294109404107504105574104664103854105074205234201264201284211404209504205564205674203854205074305224303264324514309674304854305074405224403274432684404854405074505214505274531694504854505074605214605284630604601704603854605074705204707284729594702644702714702744701854705074805204807294827584804644803744801854805074905194909294926574905634906734903854905075005195009305025565015735003855005075105165101185111305124555116725105785101855105075205195209315209595211725205795201855205075305155301195309315313575313715307795301855305075405145401185411325415555414715407805401855405075505135503185511315513535516705509805502855505075605135603175613315610515617705609815602855605075708195709325706495719695711815703855705075808185811325806475820705809825808075907175913335905515916705909825908076009176013316007556011696011836007076108166115326110596108696111826108076207226203336212636204686213826208076307226303336316706309836307076406226403346418696411836407076512226503286528686513846506076612226603286626686613826608076712226703286724676715836707076812286822646801846806076912286920626903846906077012287017617003857005077136597131077234577233097330557333117426537433127524517534147622507633167719487733187817467833197915477931218016488028238116498125258217498223278317508320288419518418308519528515328620538612348729368825378923399019419115439211449309469405489501'
 for j=1,#r,6 do
 local a,b,w=tonumber(r:sub(j,j+1)),tonumber(r:sub(j+2,j+3)),tonumber(r:sub(j+4,j+5))
 ink(x+(a-48)*k,y+(b-48)*k,w*k,k) end
end
local vx,vy={40,40,0,-40,-40,0},{-23,23,46,23,-23,-46}
-- Monochrome woodcut symbols. White strokes double as highlights on dark ink.
local white={fill=true,color=0}
local function cut(x,y,w,h) g:rect(round(x),round(y),w,h,white) end
local function glyph(i,x,y,demo)
 local chosen=not demo and i==sel
 local town=demo and demo.town or not demo and V.on[1] and city(i)
 local player=demo and demo.hero or not demo and i==hero
 local waterId=demo and demo.w or not demo and W[i]
 local land=demo or V.on[5]
 local relief=demo and (demo.r or 1) or T[i]
 local biome=demo and (demo.b or 3) or B[i]
 local district=demo and demo.n or N[i]
 local function p(a,b,w,h) if chosen then cut(x+a,y+b,w,h) else ink(x+a,y+b,w,h) end end
 local function erase(a,b,w,h) if chosen then ink(x+a,y+b,w,h) else cut(x+a,y+b,w,h) end end
 local function peak(a,b,r)
 for k=0,r,2 do
 local w=round(k*.82)
 p(a-w,b+k,2*w+1,2)
 if k>4 then erase(a-w+2,b+k,max(1,w-1+fl(k/5)),2) end
 if k>8 and k%4==0 then erase(a+3,b+k,max(1,w-4),1) end
 end
 p(a-3,b+7,3,3)
 end
 if town and town.ghost and not player then
 for j=-2,2 do local w=7+(j*j*7)%13 p(j*8,-w+7,6,w+8) erase(j*8+2,10-w,2,4) end
 erase(-16,-21,32,3) p(-12,-23,24,2) p(-3,-29,3,12) return end
 if player then
 -- Wide-brimmed traveller, scarf, walking staff and pack
 erase(-19,-26,39,51)
 p(-6,-25,11,3) p(-8,-22,15,5) p(-13,-17,26,3)
 p(-6,-14,13,8) erase(-1,-14,8,5) p(3,-14,2,3)
 p(-8,-6,16,4) p(-12,-4,6,4) p(-16,-1,6,3)
 p(-7,-2,13,15) p(-13,1,5,10) p(-12,11,4,2)
 erase(-4,0,2,11) erase(-1,6,7,1)
 p(6,0,3,6) p(9,4,6,3) p(13,-5,2,29) p(12,-6,4,3)
 p(-7,13,6,6) p(-10,18,6,5) p(-12,23,9,3)
 p(2,13,5,10) p(2,23,9,3)
 p(-15,28,30,1)
 return end
 if waterId==0 then
 for j=-2,2 do
 local w=abs(j)==2 and 1 or 2
 for a=-w,w-1 do
 local u=a*16+(j%2)*3-1
 p(u,j*10,4,2) p(u+4,j*10-2,3,2) p(u+7,j*10-3,4,2) p(u+11,j*10-2,3,2) p(u+14,j*10,2,2)
 end end return end
 if waterId then
 for j=-3,3 do local w=26-abs(j)*3
 for a=-w,w,8 do p(a,5*j,5,2) p(a+4,5*j-1,3,1) end end
 if demo and demo.ice or not demo and ice(i) then erase(-10,-11,21,23) p(-1,-10,3,21)
 for a=-7,7 do p(a,a,2,2) p(a,-a,2,2) end end
 return end
 local r=land and not town and relief
 if r==3 and biome~=1 then peak(-13,-16,23) peak(5,-29,31) peak(16,-10,19)
 elseif r==3 then peak(-10,-26,16) peak(6,-30,20)
 elseif r==2 then for k=0,5 do local a=fl((36-k*k)^.5*2)
 p(-10-a,-12-k,a*2+1,1) p(9-a,-14-k,a*2+1,1)
 if k%2==0 then erase(-10,-12-k,a+1,1) end end end
 local function pine(a,b,h)
 for k=0,2 do local w=h+k
 for t=0,w-1,2 do p(a-t,b+k*h+t,2*t+1,2) end end
 p(a-1,b+3*h,3,5)
 end
 if town then
 erase(-19,-9,38,23)
 if town.class==1 then
 p(-14,0,28,14) erase(-12,2,15,11)
 p(-7,5,6,9) p(8,-11,4,8)
 for k=0,9 do p(-7-k,-8+k,18+k*2,1) erase(-6-k,-8+k,2*k+1,1) end
 p(-9,1,4,3) erase(8,5,4,4) p(-19,14,38,2)
 else
 for a=-1,1 do local h=a==0 and 24 or a==1 and 14 or 18
 p(a*12-5,13-h,11,h) p(a*12-3,11-h,7,2)
 for b=2,h-3,5 do erase(a*12-3,13-h+b,2,3) erase(a*12+1,13-h+b,2,3) end end
 p(-20,13,40,2)
 if (demo and demo.cap or not demo and country(i).cap==S[i]) and district==1 then p(-1,-26,2,14) p(1,-26,10,6) end
 if town.air and district==1 then
 erase(-24,-27,19,16) p(-16,-26,3,14) p(-22,-20,15,3) p(-18,-14,7,2) end
 if #town.cells>1 then
 local k=district for j=1,k do p(j*5-3-fl(k*2.5),18,3,3) end end end
 elseif not land then return
 elseif r==3 and biome~=1 then p(-14,16,30,1) p(-8,19,13,1)
 elseif biome==1 then
 if r==1 then
 pine(-10,-23,4) pine(9,-25,5)
 pine(-19,-8,5) pine(18,-7,5) pine(0,-9,6)
 pine(-9,7,5) pine(10,9,4)
 else pine(-14,-3,5) pine(14,-4,5) pine(0,-9,7) end
 elseif biome==2 then
 for k=0,8 do local w=10+k
 p(-w,-3+k*2,2*w+1,1)
 for a=-2,2 do erase(fl(a*w/2.5),-3+k*2,2,1) end end
 p(-18,14,37,2)
 elseif biome==3 then
 for j=-1,1 do local b=j==0 and 6 or 1 local a=j*12
 p(a,b-4,1,9)
 for k=0,3 do p(a-4+k,b+k,1,2) p(a+4-k,b-2+k,1,3) end end
 p(-12,12,24,1) p(-4,15,12,1)
 elseif biome==4 then
 for k=0,7 do p(-21+k*2,6-k,12,1) p(2+k*2,k,6,1) end
 for j=0,6 do p(j*5-14,10+j%3*2,2,1) end
 else peak(-8,-1,12) peak(6,2,10) end
 if land and not demo and not town and frozen(i) and not V.on[6] then p(19,18,9,1) p(23,14,1,9) p(21,16,5,5) end
end

local layer,cache,trace,labels
-- Small monochrome stamps, drawn from horizontal runs for e-ink.
local stamps={
 {2047,1022,508,248,112,112,248,508,1022},
 {1022,1795,1277,1493,1493,1501,1217,1279,768,510},
 {112,504,1020,1018,2041,2047,2047,1022,508},
 {16,56,124,254,511,254,124,56,16},
 {248,508,1022,2047,1365,762,372,168,32},
 {508,1022,771,891,891,891,771,1022,508},
 {112,248,508,1022,2047,1795,1915,1795,2047},
 {28,62,127,957,2046,1787,2047,991,462},
 {112,248,886,1795,1025,1795,1022,376,112,32},
 {32,112,248,508,1022,2047,1987,1022,508,248},
 {112,248,508,1022,2047,508,1022,2047,112,112},
 {32,178,250,32,438,254,32,438,254,32,32},
 {0,124,766,2047,2039,2047,766,124,0},
 {0,12,62,126,252,504,1008,2046,2047},
 {16,48,120,120,252,510,1023,1023,510,252},
 {32,112,112,248,2047,2047,112,112,508,216},
 {1022,2047,1795,1795,2047,1911,2047,1022,396,774},
 {4,252,1980,2044,2044,1020,4,4,4,4,31},
 {112,112,80,1655,1911,1365,1911,1365,1911,2047},
 {168,136,292,292,324,514,514,546,1025,1057},
 {2047,1025,1533,1025,1533,1025,1533,1025,2047},
 {32,32,248,32,32,547,955,955,2047},
 {1025,1285,681,337,161,337,681,1285,1025}}
local function badge(x,y,k,s)
 local mask=stamps[k]
 for b,v in ipairs(mask) do
 local a=0
 while v>0 do
 if v%2==0 then a=a+1 v=fl(v/2) else
 local start=a
 repeat a=a+1 v=fl(v/2) until v%2==0
 ink(x+(start-5)*s,y+(b-6)*s,(a-start)*s,s) end end end end
local function matches(i,k)
 if k<=8 then return ore[i]==k or deposits[i]==k end
 if k<=10 then return farms[i]==k+20 end
 if k==13 then return W[i]~=nil end
 if k==15 then return W[i] and W[i]~=0 and roll(i,47,100)<=2 end
 return not S[i] and not W[i] and (k==11 and B[i]==1 or k==12 and B[i]==2 and roll(i,11,6)<=4 or k==14 and B[i]==4)
end
local function resourceId(i)
 return ore[i] or (matches(i,15) and 15) or (farms[i] and farms[i]-20) or (W[i] and 13) or (not S[i] and (B[i]==1 and 11 or B[i]==2 and roll(i,11,6)<=4 and 12 or B[i]==4 and 14)) or nil end
local function abbr(k)
 return L({'Fe','Cu','C','Ag','Au','Sn','Pb','Al','Хл','Ка','Лес','Зл','Рб','Пс','Нф'},
 {'Fe','Cu','C','Ag','Au','Sn','Pb','Al','Ct','Rb','Wd','Gr','Fi','Si','Oil'})[k] end
local function resourceName(k)
 if k<=8 then return mineral(k) end
 return L({'Хлопок','Каучук','Древесина','Зерно','Рыба','Песок','Нефть'},
 {'Cotton','Natural rubber','Timber','Grain','Fish','Sand','Oil'})[k-8] end

function V.weather(x,y,k)
 cut(x-9,y-9,19,19)
 if k==1 then
 ink(x-1,y-8,3,17)
 for d=-1,1,2 do
 for a=-1,0 do line(x-7,y-4*d+a,x+7,y+4*d+a) end
 line(x-4,y+7*d,x,y+4*d) line(x+4,y+7*d,x,y+4*d)
 for a=-1,1,2 do ink(x+5*a,y+d*3-2,2,5) end end
 elseif k==2 then
 for u=0,1 do
 local function puff(a,b,r)
 for j=-r,r do local h=fl((r*r-j*j)^.5+.5)
 if u==0 then ink(x+a-h,y+b+j,h*2+1,1) else cut(x+a-h,y+b+j,h*2+1,1) end end end
 puff(-5,1,4-u*2) puff(0,-1,6-u*2) puff(5,1,4-u*2)
 if u==0 then ink(x-5,y+3,11,3) else cut(x-5,y+1,11,3) end end
 else
 ink(x-4,y-2,9,5) ink(x-3,y-3,7,7) ink(x-2,y-4,5,9)
 for a=-1,1,2 do ink(x-1,y+7*a-1,3,3) ink(x+7*a-1,y-1,3,3)
 for b=-1,1,2 do line(x+5*a,y+5*b,x+7*a,y+7*b) line(x+4*a,y+5*b,x+6*a,y+7*b) end end end
end
function V.sky(i)
 local n=V.heat(i) return n<=0 and 1 or n<25 and 2 or 3
end
function V.markers(i,x,y)
 if V.on[1] and V.on[3] and S[i] and not city(i).ghost and city(i).stop==i and i~=hero then
 cut(x+6,y+11,22,17) badge(x+16,y+19,17,1) end
 local k=V.on[4] and resourceId(i)
 if k then
 if not V.on[5] and not (S[i] and V.on[1]) and i~=hero and not (V.on[7] and V.on[2]) then
 cut(x-22,y-19,45,41) box(x-22,y-19,45,41)
 badge(x,y-5,k,2) text(x-21,y+3,abbr(k)..(deposits[i] and '+' or ''),43,16,true)
 if dry[i] then line(x-20,y+19,x+20,y-17) end
 else
 cut(x-24,y+9,22,19) box(x-24,y+9,22,19) badge(x-15,y+19,k,1)
 if deposits[i] then ink(x-8,y+17,5,1) ink(x-6,y+15,1,5) end
 if dry[i] then line(x-23,y+26,x-4,y+10) end end end
 if V.on[6] then V.weather(x+17,y-17,V.sky(i)) end
end

local function drawtile(t,big,simple)
 local x,y,i=t[1],t[2],t[3]
 if big then
 local sx,sy=460/cols,452/rows
 local on=V.on
 local zone=C[i]
 if W[i]==0 then
 for a=-1,1 do local v=y+a*sy*.27
 line(x-sx*.48,v,x-sx*.15,v-1) line(x-sx*.15,v-1,x+sx*.46,v+1) end
 end
 if not on[5] then elseif zone==1 then ink(x,y,1,1)
 elseif zone==2 then line(x-1,y-1,x+1,y+1)
 elseif zone==3 then ink(x-1,y,3,1)
 elseif zone==4 then ink(x,y-1,1,3)
 elseif zone==5 then line(x-1,y+1,x+1,y-1)
 end
 for d=1,6 do local j=near(i,d)
 if j then local e=d%6+1
 if C[i]~=C[j] then line(x+vx[d]*sx/80,y+vy[d]*sy/69,x+vx[e]*sx/80,y+vy[e]*sy/69) end
 if d<4 and stream(i,j) then
 for h=0,1 do line(x+vx[d]*sx/80+h,y+vy[d]*sy/69,x+vx[e]*sx/80+h,y+vy[e]*sy/69) end end
 if d<4 and on[3] and rail[key(i,j)] and V.quality(road(i,j))~=6 then for h=0,1 do line(x+h,y+1,x+h+(vx[d]+vx[e])*sx/80,y+1+(vy[d]+vy[e])*sy/69) end end
 if d<4 and on[2] and road(i,j) and V.quality(road(i,j))~=6 then line(x,y,x+(vx[d]+vx[e])*sx/80,y+(vy[d]+vy[e])*sy/69) end
 if trace[key(i,j)] then ink(x-1,y-1,3,3) end end end
 if on[4] and resourceId(i) then box(x-3,y-3,5,5) end
 if on[6] then local k=V.sky(i) if k==1 then line(x+1,y-3,x+4,y) line(x+1,y,x+4,y-3) elseif k==2 then ink(x+1,y-2,4,1) else ink(x+1,y-3,3,3) end end
 if W[i]==0 then elseif W[i] then line(x-3,y,x+3,y) line(x-3,y+2,x+3,y+2)
 elseif on[1] and S[i] then ink(x-1,y-1,3,3) if country(i).cap==S[i] then box(x-4,y-4,8,8) end end
 if i==hero then ink(x-3,y-4,7,9) end
 if i==sel then box(x-6,y-6,12,12) end
 return end
 local full=x>=34 and x<=445
 local bare=not V.on[5] and not (V.on[1] and S[i]) and i~=hero and not W[i]
 local reach=bare and 0 or .44
 if full then
 if not simple and V.on[5] and sel~=i and W[i]~=0 then
 -- Stippled shoulders on a fixed grid, sparse in lowlands and denser on uplands
 local step=W[i] and 5 or frozen(i) and 11 or B[i]==1 and 9 or T[i]==3 and 7 or 10
 for b=-28,28,step do
 local w=min(30,fl((36-abs(b))*1.7))
 for a=-w+(fl(b/step)%2)*2,w,max(4,step) do
 if abs(a)>18 or abs(b)>16 then ink(x+a,y+b,step<5 and 2 or 1,1) end end end
 end
 if sel==i then
 for h=-19,19 do local w=min(34,fl((39-abs(h)*2)*1.72))
 ink(x-w,y+h*2,2*w+1,2) end
 elseif not simple and V.on[5] and W[i]~=0 and (T[i]==3 or B[i]==1 or W[i]) then
 -- Variable density, engraved hatching at the sides
 for j=-3,3 do local w=abs(j)*2
 for a=-1,1,2 do local u=x+a*(30-w)
 line(u-3,y+j*6+2,u+2,y+j*6-3)
 if T[i]==3 or W[i] then line(u-2,y+j*6+4,u+3,y+j*6-1) end end end
 end end
 for d=1,6 do
 local j=near(i,d) local e=d%6+1
 local a,b,u,v=vx[d],vy[d],vx[e],vy[e]
 local function edge(k,f,t)
 line(x+k*(a+(u-a)*f),y+k*(b+(v-b)*f),x+k*(a+(u-a)*t),y+k*(b+(v-b)*t)) end
 if not j or not stream(i,j) then edge(1,0,1) end
 if sel==i then edge(.95,0,1) end
 if j then
 if C[j]~=C[i] then for h=0,2 do for k=0,2 do edge(.88+k*.027,h/3,h/3+.20) end end end
 local m,n=(a+u)/2,(b+v)/2
 if stream(i,j) then
 -- Two banks with varying separation; short ripples mark the current.
 for h=0,4 do
 local f=h/5 local z=f+.2
 local k=({1,.93,.90,.94,.92,1})[h+1]
 local r=({1,.93,.90,.94,.92,1})[h+2]
 for w=0,1 do line(x+(k-w*.024)*(a+(u-a)*f),y+(k-w*.024)*(b+(v-b)*f),x+(r-w*.024)*(a+(u-a)*z),y+(r-w*.024)*(b+(v-b)*z)) end
 end
 edge(.97,.22,.36) edge(.98,.61,.76)
 if frozen(i) and frozen(j) then edge(.94,.4,.6) end
 elseif W[i]==0 and W[j]~=0 then edge(.96,0,1) edge(.93,0,1) end
 if (V.on[2] and road(i,j)) or (V.on[3] and rail[key(i,j)]) then
 local function strip(h,l,r)
 line(x+m*l+(u-a)*h,y+n*l+(v-b)*h,x+m*r+(u-a)*h,y+n*r+(v-b)*h) end
 if V.on[2] and road(i,j) then
 if V.quality(road(i,j))==6 then
 for h=2,4 do strip(0,h*.21,h*.21+.08) end
 elseif i~=sel then
 for side=-1,1,2 do strip(.064*side,reach,1) strip(.086*side,reach,1) end
 if roads[road(i,j)][3]==3 then strip(-.025,reach,1) strip(.025,reach,1)
 else if bare then strip(0,.04,.17) strip(0,.29,.42) end strip(0,.54,.67) strip(0,.82,.93) end
 if stream(i,j) and V.quality(road(i,j))~=6 then for h=0,3 do edge(.69+h*.09,.37,.63) end end
 else for h=bare and 0 or 17,39 do local px=x+m*h/40 if px>3 and px<477 then cut(px-2,y+n*h/40-2,5,5) end end
 strip(0,reach,1) end
 end
 if V.on[3] and rail[key(i,j)] and V.quality(road(i,j))~=6 then
 local side=i<j and 1 or -1
 local offset=V.on[2] and side*.193 or 0
 for h=-1,1,2 do
 local p=offset+h*.038
 strip(p,.43,1)
 if bare then line(x,y,x+m*.43+(u-a)*p,y+n*.43+(v-b)*p) end
 end
 for h=4,8 do edge(h/8,.5+offset-.072,.5+offset+.072) end
 if bare and offset==0 then for h=1,3 do edge(h/8,.428,.572) end end end end
 if trace[key(i,j)] and i~=sel then
 for h=bare and 0 or 3,5 do local px=round(x+m*h/5) local py=round(y+n*h/5)
 if px>=3 and px<477 then ink(px-2,py-2,5,5) end end end
 end end
 if full then
 if V.on[7] and V.on[2] and i~=hero and not (V.on[1] and S[i]) then
 local id
 for d=1,6 do local j=near(i,d)
 if j and road(i,j) and (not id or roads[road(i,j)][3]>roads[id][3]) then id=road(i,j) end end
 if id then
 cut(x-26,y-14,53,29) box(x-26,y-14,53,29) text(x-25,y-11,roadname(id),51,18,true)
 
 else glyph(i,x,y) end
 else glyph(i,x,y) end
 V.markers(i,x,y)
 end
end
local function prepare()
 if screen~='map' and screen~='world' then return end
 V.stage(10)
 local big=screen=='world'
 local cx,cy=xy(center)
 local origin=clamp(cx*80+cy%2*40,200,cols*80-240)
 cy=clamp(cy,3,rows-4)
 trace={} cache={} labels={}
 if big then for n=1,nations do labels[n]={x=0,y=0,k=0} end end
 local endpt=sel
 while endpt and parents[endpt] do trace[key(endpt,parents[endpt])]=true endpt=parents[endpt] end
 for i=1,total do if i%32==0 then V.pause(4) end local a,b=xy(i)
 local x,y=240+a*80+b%2*40-origin,319+(b-cy)*69
 if big then x,y=round(10+(a+.25+b%2*.5)*460/cols),round(110+(b+.5)*452/rows)
 local l=labels[C[i]] if l then l.x=l.x+x l.y=l.y+y l.k=l.k+1 end end
 if x>=0 and x<480 and y>=107 and (big or y<=530) then cache[#cache+1]={x,y,i} end end
 if ctx.layers and layer~=false then
 local old=g
 local ok=pcall(function()
 if not layer then layer=ctx.layers:create(480,576) end
 layer:draw(function(lg) lg:clear(0) end)
 local batch=big and 16 or 1
 for first=1,#cache,batch do V.pause(big and 25 or 9)
 layer:draw(function(lg) g=lg
 for k=first,min(first+batch-1,#cache) do drawtile(cache[k],big,false) end end)
 end end)
 g=old if not ok then layer=false end
 end
end
local function showmap(big)
 tiles=cache or {}
 if layer then g:image(layer,0,0)
 else for _,t in ipairs(tiles) do drawtile(t,big,layer==false) end end
 if big and V.on[1] then
 for n,l in ipairs(labels) do
 local x=clamp(round(l.x/l.k),57,421) local y=round(l.y/l.k)
 local closest,xx,yy
 for _,pt in ipairs(tiles) do if C[pt[3]]==n and not W[pt[3]] then
 local dist=(pt[1]-x)^2+(pt[2]-y)^2
 if not closest or dist<closest then closest=dist xx=pt[1] yy=pt[2] end end end
 local half=modern and 78 or 54
 x=clamp(xx,half+3,475-half) y=clamp(yy,130,520)
 local function overlap(i)
 local a,b=xy(i)
 return abs(x-10-(a+.25+b%2*.5)*460/cols)<60 and abs(y-110-(b+.5)*452/rows)<22 end
 if overlap(sel) or overlap(hero) then y=y+40 end
 cut(x-half,y-13,2*half+1,27) box(x-half,y-13,2*half+1,27)
 text(x-half+2,y-10,title(Countries[n]),2*half-3,17,true)
 end end
end

local function selecttile(i) return function() sel=i center=i screen='map' end end
local function info(n,s) text(16,69+42*n,s,450,23) end
local function move()
 if sel~=hero and Routes[sel] then
 V.journey(sel)
 elseif sel~=hero then screen='blocked' end
end
-- Stateless, local facts. No interaction with the terrain random stream.
local function resource(i)
 local a={kind='none',short=L('Нет запасов','No stocks'),land=L('Нет','None'),use=L('Нет','None'),food=L('Нет','None'),extra=L('Не обнаружено','None known')}
 local function choose(s,r,e) return L(r,e)[roll(i,s,#r)] end
 if W[i] then
 a.kind='fish'
 if W[i]==0 then
 a.short=choose(5,{'Тунец','Скумбрия','Сардины'},{'Tuna','Mackerel','Sardines'})
 a.land=a.short a.food=L('Морская рыба','Sea fish') a.use=L('Промысловый лов','Sea fishing')
 a.extra=choose(42,{'Морская соль','Водоросли','Крабы'},{'Sea salt','Kelp','Crabs'}) return a end
 local fish=Z[i]==3 and choose(1,{'тиляпия','сом','карп'},{'tilapia','catfish','carp'}) or choose(1,{'окунь','щука','лещ','судак'},{'perch','pike','bream','zander'})
 a.short=L('Рыба: ','Fish: ')..fish a.land=a.short
 a.use=ice(i) and L('Подлёдный лов','Ice fishing') or L('Рыбалка','Fishing')
 a.food=L('Рыба после вылова','Fish after catch')
 local v=roll(i,47,100)
 if v<=2 then a.extra=L('Нефть под дном','Oil beneath lake bed')
 elseif v<=7 then a.extra=L('Пресноводный жемчуг','Freshwater pearls')
 elseif v<=18 then a.extra=L('Озёрный ил для удобрения','Lake mud for fertiliser') end
 elseif S[i] then
 local k=N[i] local t=city(i)
 if t.ghost then a.short=L('Город-призрак','Ghost town') a.land=L('Пустые цеха','Empty workshops') a.use=L('Заброшено','Abandoned')
 elseif t.class==1 and roll(i,64,3)==1 then
 a.kind='honey' a.short=L('Мёд и воск','Honey and wax') a.land=L('Пасека','Apiary') a.food=L('Мёд','Honey') a.use=L('Свечи и вощина','Candles and comb')
 elseif t.class==1 and roll(i,65,2)==1 then
 a.kind='fruit' a.short=L('Фруктовый сад','Orchard') a.land=Z[i]==3 and L('Манго','Mangoes') or L('Яблони','Apple trees')
 a.food=season==3 and L('Спелые плоды','Ripe fruit') or L('Урожая пока нет','No harvest now') a.use=L('Сок и сухофрукты','Juice and dried fruit')
 elseif t.class==1 then
 a.kind='wool' a.short=L('Овечья шерсть','Sheep wool') a.land=L('Овчарня','Sheepfold') a.food=L('Молоко и сыр','Milk and cheese') a.use=L('Шерсть для пряжи','Wool for spinning')
 else
 a.kind='urban' a.short=t.now>0 and product(t,1) or L('Нет заводов','No factories')
 a.land=L('Заводов: ','Factories: ')..t.now a.use=L('Промышленность','Industry') end
 elseif B[i]==1 then
 a.kind='wood' a.short=L('Древесина и дичь','Timber and game')
 a.land=Z[i]==3 and L('Твёрдая древесина','Hardwood') or choose(5,{'Сосна','Берёза','Ель'},{'Pine','Birch','Spruce'})
 a.use=L('Доски и топливо','Boards and fuel')
 a.food=L('Охота: ','Game: ')..V.game(i)
 if season==3 then a.extra=L('Съедобные грибы','Edible mushrooms') elseif season==2 then a.extra=L('Лесные ягоды','Wild berries') end
 elseif B[i]==2 then
 local crop=roll(i,11,6)
 if crop<=4 then
 a.kind='grain'
 a.crop=Z[i]==3 and L({'кукуруза','просо','сорго','пшеница'},{'maize','millet','sorghum','wheat'})[crop] or L({'овёс','рожь','ячмень','пшеница'},{'oats','rye','barley','wheat'})[crop]
 a.land=L('Культура: ','Crop: ')..a.crop
 a.short=a.land
 a.use=L({'Посев','Созревание','Сбор зерна','После уборки'},{'Sowing','Ripening','Harvest','After harvest'})[season]
 if season==3 then a.food=L('Спелое зерно','Ripe grain') end
 else a.short=L('Поле под паром','Fallow field') a.land=L('Не засеяно','Unsown') a.use=L('Готово к посеву','Ready to sow') end
 elseif B[i]==3 then
 a.short=L('Луг без посевов','Uncultivated meadow') a.land=L('Свободная земля','Open land') a.use=L('Можно разбить поле','Suitable for farming')
 elseif B[i]==4 then
 a.kind='sand' a.short=L('Кварцевый песок','Quartz sand') a.land=a.short a.use=L('Производство стекла','Glassmaking')
 if roll(i,12,100)<=9 then a.extra=L('Каменная соль','Rock salt') end
 else
 a.kind='rock' a.short=choose(15,{'Гранит','Известняк','Сланец'},{'Granite','Limestone','Slate'})
 a.land=a.short a.use=L('Строительный камень','Building stone')
 end
 if B[i]~=1 and V.game(i) then a.food=L('Дичь — ','Game — ')..V.game(i) end
 if farms[i] then
 a.extra=goods(farms[i])..(a.extra==L('Не обнаружено','None known') and '' or '  /  '..a.extra)
 if not S[i] then a.short=goods(farms[i]) end end
 if ore[i] then a.short=metal(i)..(dry[i] and L(' / истощено ',' / spent ')..dry[i] or '')..(deposits[i] and ' + '..mineral(deposits[i]) or '') end
 return a
end
local buyerPage=1
local function resourcePage()
 local i=sel local a=resource(i)
 header(name(i))
 info(0,V.calendar()[V.current()]..'    /    '..temp(i))
 local keys=L({'Местные ресурсы','Использование','Пища','Дополнительно','Вода'},{'Local resources','Use','Food','Other finds','Water'})
 local vals={a.land==a.short and a.short or (S[i] and a.short..' / '..a.land or a.land),a.use,a.food,a.extra,water(i)}
 for n=1,5 do local y=112+(n-1)*79
 line(15,y,465,y) text(15,y+9,keys[n],450,18) text(15,y+38,vals[n],450,25) end
 if farms[i] then btn(8,511,464,58,goods(farms[i])..L('   /   поставки','   /   buyers'),function() buyerPage=1 screen='buyers' end) end
 if ore[i] then badge(30,604,ore[i],3) btn(57,572,415,62,a.short,go('ores')) end
 if S[i] then btn(8,572,464,62,L('Производство','Production')..'  >',go('industry')) end
 bottom(go('map'))
end
local chapter=1
local function openHistory(i)
 chapter=S[i] or country(i).cap or 1 screen='history'
end
-- Phrases use the same index in both languages. A trade is chosen once per town.
local function lower(s)
 if not ru then return s:lower() end
 local a=string.byte(s,2)
 if a>=144 and a<=159 then return string.char(208,a+32)..s:sub(3) end
 if a>=160 and a<=175 then return string.char(209,a-32)..s:sub(3) end
 return s
end
local function oreName(i)
 return L({'железной руды','меди','угля','серебра','золота','олова','свинца','бокситов'},{'iron','copper','coal','silver','gold','tin','lead','bauxite'})[ore[i]]
end
local function lore(id)
 if civic and Cities[id].ghost then return V.civicArchive(Cities[id]) end
 local t=Cities[id] local home=t.cells[1]
 local function pick(n,a,b) return L(a,b)[roll(home,n,#a)] end
 local options,seen={},{}
 local function offer(i)
 if not i or seen[i] or (S[i] and city(i).class~=1) then return end
 seen[i]=true local a=resource(i)
 if a.kind~='none' then options[#options+1]={a,i} end end
 for _,i in ipairs(t.cells) do offer(i)
 for d=1,6 do local j=near(i,d) if j then offer(j) for e=1,6 do offer(near(j,e)) end end end end
 local pair=options[roll(home,30,max(1,#options))] or {{kind='market'},home}
 local a,source=pair[1],pair[2]
 local kind=a.kind
 if kind=='wood' and roll(home,12,2)==1 then kind='hunt' end
 local craft
 if kind=='grain' then
 craft=L(pick(44,{'Главная культура здешних полей — *','На старой печати изображён местный урожай. Это *'},{'',''})..a.crop..'*.','Farmers grew *'..a.crop..'*.')..pick(45,{' За зерном приезжали за три дня пути.',' На мельнице до сих пор хранят первую мерку.',' На ярмарке за лучший сноп давали часы.'},{' Buyers travelled three days for the grain.',' The mill still keeps its first measuring cup.',' The fair awarded a watch for the best sheaf.'})

 elseif kind=='hunt' then
 craft=L('Место славилось *охотниками*. Здешних следопытов нанимали за сотни вёрст.','Local *hunters* were famous. Trackers found work hundreds of miles away.')

 elseif kind=='wood' then
 craft=pick(40,{'Местные *плотники* собирали дома без единого гвоздя.','На ярмарке здешние *резные ставни* раскупали до полудня.'},{'Local *carpenters* built houses without nails.','The fair sold out of local *carved shutters* before noon.'})

 elseif kind=='fruit' then
 craft=L('Место славилось *фруктовыми садами*. Осенью школьников отпускали с уроков на сбор плодов.','The *orchards* made the place famous. In autumn schoolchildren had time off for the harvest.')

 elseif kind=='honey' then
 craft=L('Летом сюда везли ульи. Местный *мёд* продавали в синих глиняных горшках.','Every summer beekeepers brought their hives here. Local *honey* was sold in blue clay pots.')

 elseif kind=='wool' then
 craft=L('За *шерстяной пряжей* сюда приезжали издалека. Целый моток проходил сквозь обручальное кольцо.','Buyers came from afar for *wool yarn* fine enough to pass through a wedding ring.')

 elseif kind=='fish' then
 craft=W[source]==0 and L('На рассвете у причала торговали *морской рыбой*.','At dawn the wharf sold *sea fish*.') or L('На базаре особенно ценили *копчёную рыбу* с местного озера. Рецепт держали в семье.','The market prized *smoked lake fish*. Families guarded their recipes.')

 elseif kind=='rock' then
 craft=L('Здешние *каменотёсы* оставляли на каждом доме маленькую звезду.','Local *stonemasons* left a small star on every house.')

 elseif kind=='sand' then
 craft=L('Здешнее *стекло* узнавали по голубоватой кромке.','The blue rim gave local *glass* away.')

 else
 craft=L('На осенний *торг* съезжались лавочники из соседних городов.','Merchants came from neighbouring towns for the *autumn fair*.')
 end
 local year=t.year
 local foundation=t.founded or min(V.base,1250+roll(home,32,632))
 local first=L('В *'..foundation..' году* ','In *'..foundation..'* ')..pick(36,{'у почтового двора поставили первые дома.','здесь стояло всего семь дворов.','у колодца вырос постоялый двор.','сюда перебрались семьи погорельцев.'},{'houses rose by the post office.','only seven families lived here.','an inn opened beside the well.','families settled here after a fire.'})
 local start=max(V.tech(t.items[1]),(V.base-96)+roll(home,33,40)) year=max(year,start)
 local middle,last
 if modern and t.ghost then
 local y=t.year
 return {L('В *'..t.founded..' году* у первой угольной штольни вырос посёлок.','In *'..t.founded..'* families settled by the coal mine.'),
 L('К '..(y-1)..' году здесь жили *'..t.peak..' человек*. Работали пять заводов.','By '..(y-1)..' there were *'..t.peak..' residents* and five plants.'),
 L('В *'..y..' году* после '..t.span..' лет добычи пласт иссяк. Первыми уехали шахтёры, затем закрылась школа.','In *'..y..'* the seam ran out after '..t.span..' years. Miners left and the school closed.'),
 L((y+7)..' г. — '..t.mid..' жителей. '..(y+16)..' г. — '..t.late..'. В *'..(y+25)..' году* уехала последняя семья.',(y+7)..' — '..t.mid..' people. '..(y+16)..' — '..t.late..'. The last family left in *'..(y+25)..'*.')},t.ghost
 end
 if t.peak>t.pop then
 local p=civic and Countries[t.country].flu or (V.base-18)+roll(1,99,11)
 middle=L('До пандемии *'..p..' года* здесь жили '..t.peak..' человек. Заводов было '..t.before..'.','Before the *'..p..' pandemic* there were '..t.peak..' residents and '..t.before..' factories.')
 last=L('После карантина семьи уезжали за работой. Население упало до *'..t.pop..'*. ','Families left for work after quarantine. *'..t.pop..'* remain. ')..(t.now==0 and L('Последний цех стал складом.','The last shop became a warehouse.') or L('Единственный завод выпускает *'..lower(product(t,1))..'*.','One plant still makes *'..lower(product(t,1))..'*.'))
 elseif t.old then
 middle=L('В *'..year..' году* на участке №'..t.old..' иссякли запасы '..oreName(t.old)..'. Комбинат остановили.','In *'..year..'* the '..metal(t.old)..' deposit at #'..t.old..' ran out. The works shut down.')
 last=L('В '..(year+3)..' году нашли залежи '..oreName(t.mine)..'. В *'..(year+5)..' году* в старых корпусах заработал новый завод. Теперь здесь выпускают *'..lower(product(t,1))..'*.','In '..(year+3)..' surveyors found '..metal(t.mine)..'. In *'..(year+5)..'* a new plant opened on the site to make *'..lower(product(t,1))..'*.')
 source=t.mine
 elseif t.now==0 then
 middle=L('В *'..start..' году* ','In *'..start..'* ')..pick(77,{'артель заняла старый амбар. ','открыли первую лавку. ','провели дорогу к ярмарке. ','семь семей создали кооператив. ','на площади открыли торговые ряды. '},{'a co-op took over the barn. ','the first shop opened. ','a road reached the fair. ','seven families formed a co-op. ','market stalls opened on the square. '})..pick(67,{'Заказы записывали мелом на воротах.','Общую кассу хранили у мельника.','На выручку купили первый грузовик.'},{'Orders were chalked on the gate.','The miller kept the accounts.','Profits paid for the first truck.'})
 last=pick(68,{'До сих пор по субботам сюда приезжают скупщики.','Теперь семьи работают на дому. Заводов здесь нет.','Каждую осень на площади выбирают лучшего мастера.'},{'Buyers still come on Saturdays.','Families work at home. There are no factories.','Each autumn the town honours its finest artisan.'})
 else
 source=t.mine or source
 middle=L('С *'..start..' года* здесь выпускают *'..lower(product(t,1))..'*. ','Since *'..start..'* local factories have made *'..lower(product(t,1))..'*. ')..pick(73,{'Часы сверяли по гудку.','На смену ходил рабочий поезд.','Первую партию увезли на телегах.'},{'The whistle set the town clocks.','A train brought the workers.','Carts carried the first batch.'})
 last=L('В *'..year..' году* ','In *'..year..'* ')..L({'обновили станки и удвоили выпуск.','рабочие выкупили цех в складчину.','вместо угольной котельной построили электроподстанцию.','первую линию перевели на автоматику.','после пожара цех отстроили заново.','к проходной подвели железную дорогу.','открыли училище для заводских мастеров.','ночную смену заменили роботами.','завод получил первый иностранный заказ.','собрали новую линию без остановки старой.'},
 {'new machines doubled output.','workers bought the shop together.','a substation replaced the coal boilers.','the first line was automated.','the shop was rebuilt after a fire.','a railway reached the factory gates.','a trade school opened.','robots took over the night shift.','the first export order arrived.','a new line opened beside the old one.'})[(year<1980 and t.event==8 or year<1960 and t.event==4 or year<1890 and t.event==3 or year<1830 and t.event==6) and 2 or t.event]
 if t.now>t.before then last=last..L(' Заводов стало '..t.now..', было '..t.before..'.',' Plants grew from '..t.before..' to '..t.now..'.') end
 end
 if modern then
 if t.origin then
 first=L('В *'..t.founded..' году* город основали на территории государства «*'..title(Countries[t.origin])..'*».','In *'..t.founded..'* settlers from *'..title(Countries[t.origin])..'* founded the town.')
 craft=L('В *'..t.war..' году* город перешёл под власть государства «*'..title(Countries[t.country])..'*». На рыночной площади всё ещё говорят на старом наречии.','In *'..t.war..'* the town was taken by *'..title(Countries[t.country])..'*. The old dialect survives in the square.')
 end
 if t.factory then
 middle=L('Во время промышленного подъёма '..max(V.tech(t.items[1]),Countries[t.country].boom)..' года здесь построили *металлургический завод*.','The boom in '..Countries[t.country].boom..' brought a *metal works*.')
 last=L('Местное сырьё — '..lower(metal(t.mine))..'. В '..(max(V.tech(t.items[2]),Countries[t.country].boom+6))..' году рядом открыли сборочный цех. Его продукция — *'..lower(product(t,2))..'*.','Local input: '..metal(t.mine)..'. In '..(max(V.tech(t.items[2]),Countries[t.country].boom+6))..' a new plant began making *'..lower(product(t,2))..'*.')
 source=t.mine end end
 return {first,craft,middle,last},source
end
local kind,unit,page,route=1,1,1,1
local function place(k)
 if k==5 and V.year<1900 then return L('Почтовая станция','Coach station') end
 if k==21 and V.year<1955 then return L('Торговые ряды','Market hall') end
 if k==22 then return L('Роддом','Maternity hospital') end
 if k==23 then return L('Дом престарелых','Nursing home') end
 if k>=19 then return L({'Магазин','Офис','Торговый центр'},{'Shop','Office','Shopping mall'})[k-18] end
 if k==13 then return L('Заводы','Factories') end
 if k==14 then return L('Аэропорт','Airport') end
 return L({'Школа','Университет','Больница','Участок полиции','Автостанция','Вокзал','Локомотивное депо','Грузовой терминал','Достопримечательности','Почта','Пожарная часть','Музей'},
 {'School','University','Hospital','Police station','Bus station','Rail station','Rail depot','Freight terminal','Landmarks','Post office','Fire station','Museum'})[k]
end
local function wealth(t) return Countries[t.country].inc end
local function amount(t,k)
 local endYear=(t.startFall or V.year+1)-1
 if k==14 and endYear<1910 or k>=6 and k<=8 and endYear<1830 then return 0 end
 if k==22 or k==23 then
 local base=t.ghost and t.peak or t.basePop or t.pop
 if t.class==1 then return k==23 and base>=3000 and wealth(t)>95 and roll(t.cells[1],412,5)==1 and 1 or 0 end
 if base<(k==22 and 12000 or 8000) and roll(t.cells[1],410+k,4)>1 then return 0 end
 return clamp(1+fl(base*(Countries[t.country].high or 90)/(k==22 and 9500000 or 6800000)),1,96) end
 if civic and k>=15 then return 1 end
 if civic and k==13 then return t.ghost and t.was or t.now end
 local h=t.cells[1] local w=Countries[t.country].high or wealth(t) local c=t.class
 if k==14 then return t.air and 1 or 0 end
 if k==6 then return t.station and 1 or 0 end
 if k==7 then return (not modern or Countries[t.country].developed) and t.station and (c>=4 or Countries[t.country].cap==S[h]) and 1 or 0 end
 if k==8 then return t.station and t.now>1 and 1 or 0 end
 if k==9 then return c==1 and (roll(h,225,4)==1 and 1 or 0) or min(4,c-1) end
 if c==1 then
 if k==2 or k==12 then return 0 end
 return roll(h,220+k,1000)<=w*({2,0,.3,.6,1,0,0,0,0,3,.5})[k] and (t.basePop or t.pop)>700 and 1 or 0 end
 if k==5 then return max(1,fl(c*w/215)) end
 if k==2 and (c<3 or c==3 and w<85) then return 0 end
 local base=({5,1,2,2,1,1,1,1,1,3,2,1})[k]
 return min(96,fl((c-1)^2*w*base/155+roll(h,233+k,100)/100))
end
local function landmark(t,n)
 local j=(roll(t.cells[1],254,6)+n-2)%6+1
 return L({'Башня часовщика','Крытый рынок','Старый маяк почты','Сад семи ключей','Арка переселенцев','Дом с синей крышей'},
 {'Clock tower','Covered market','Postal beacon','Seven Springs','Settlers’ arch','Blue Roof House'})[j],
 L({'Мастер сделал две стрелки из разных металлов. В полдень башенные часы играют мелодию местной ярмарки.',
 'Под стеклянной крышей сохранились весы с клеймами трёх торговых домов.',
 'Ночью на крыше зажигали фонарь. По нему почтовые экипажи находили въезд в город.',
 'Здесь сходятся семь каменных желобов. Каждый выложила одна из семей основателей.',
 'На внутренней стороне арки высечены названия мест, откуда приехали первые семьи.',
 'Крышу покрыли глазурованной черепицей. На каждой десятой плитке виден оттиск ладони мастера.'},
 {'The maker used two metals for the hands. At noon the clock plays a fairground tune.',
 'Under the glass roof, old scales still bear the marks of three trading houses.',
 'A lantern on the roof once guided mail coaches at night.',
 'Seven stone channels meet here. Each was built by a founding family.',
 'Names of the first settlers’ hometowns are carved inside the arch.',
 'Every tenth glazed tile bears a print of the maker’s hand.'})[j]
end
local function factories()
 local t=city(sel)
 header(L('Производство','Production'))
 info(0,title(t)..L('   /   население ','   /   population ')..t.pop)
 if t.now==0 then
 info(3,L('Действующих заводов нет','No active plants'))
 if civic and t.ghost then info(4,L('Раньше   /   ','Former output   /   ')..goods(t.archive))
 tab(7,L('Архив заводов   /   ','Factory archive   /   ')..t.was,function() kind=13 page=1 screen='units' end)
 if t.ghost>0 then tab(6,L('Истощённая шахта','Spent mine'),selecttile(t.ghost)) end
 elseif t.ghost then tab(4,L('Истощённая шахта','Spent mine'),selecttile(t.ghost)) end
 if t.class==1 then
 btn(8,253,464,60,resource(sel).short,go('resources'))
 if farms[sel] then btn(8,317,464,60,goods(farms[sel]),function() buyerPage=1 screen='buyers' end) end end
 else
 for k=1,t.now do
 btn(8+((k-1)%2)*232,117+fl((k-1)/2)*55,232,55,product(t,k),function() unit=k screen='plant' end)
 end end
 if t.mine then btn(8,452,464,58,metal(t.mine)..L('   /   участок #','   /   site #')..t.mine,selecttile(t.mine)) end
 if t.old then btn(8,511,464,58,metal(t.old)..L('   /   истощено в ','   /   exhausted in ')..t.year,selecttile(t.old)) end
 btn(8,575,232,60,L('Хроника','History'),function() openHistory(sel) end)
 btn(240,575,232,60,L('Объекты','Buildings'),go('places'))
 bottom(go('town'))
end
local function wrap(s,y)
 local row='' local f=ctx.fonts.small
 for w in s:gmatch('%S+') do
 local nextrow=row=='' and w or row..' '..w
 if f:measure(nextrow)>439 then g:text(17,y,row,{font=f}) y=y+28 row=w else row=nextrow end end
 g:text(17,y,row,{font=f})
end
function V.lineYear(t,u) return max(t.founded or 0,V.tech(t.items[u]),(t.old and t.year+5 or 0)) end
local function built(t,u)
 if t.factory and u<=2 then return max(V.lineYear(t,u),(civic and max((V.base-86),Countries[t.country].boom) or Countries[t.country].boom)+(u-1)*6) end
 local year=u==1 and (t.old and t.year+5 or (V.base-96)+roll(t.cells[1],33,40)) or (V.base-66)+roll(t.cells[1],13501+u*9,64)
 year=max(year,V.lineYear(t,u)) if u>t.before then year=max(year,t.year) end
 if t.inputs[u] then year=max(year,built(t,t.inputs[u])) end
 return year
end
-- Only one small record per service is kept. Recreate individual assets on demand.
function V.dollars(v)
 local s=string.format("%.0f",fl(v))
 if #s>3 then local head=#s%3 if head==0 then head=3 end
 s=s:sub(1,head)..s:sub(head+1):gsub('(...)',' %1') end
 return '$'..s end
function V.pickLocal(t,s,n)
 local h=t.cells[1]
 return roll(h,7000+s*37+(s*h)%853,n) end
function V.mayor(t)
 local u=t.originId
 local a=(seed+u*5)%16+1 local b=(fl((seed%256+u*5)/16)+u*3)%16+1
 return L({'Лев','Роман','Марк','Филипп','Адам','Виктор','Юрий','Артур','Павел','Тимур','Илья','Антон','Михаил','Даниил','Борис','Ян'},
 {'Lev','Roman','Mark','Philip','Adam','Viktor','Yuri','Arthur','Pavel','Timur','Ilya','Anton','Michael','Daniel','Boris','Jan'})[a]..' '..L({'Ветров','Коваль','Белов','Майер','Ланге','Северин','Рудин','Линд','Туров','Грин','Ким','Штайн','Норд','Берг','Сато','Крамер'},
 {'Vetrov','Koval','Belov','Meyer','Lange','Severin','Rudin','Lind','Turov','Green','Kim','Stein','Nord','Berg','Sato','Kramer'})[b]
end
function V.nuclear(t)
 return V.year>=1960 and V.base<2026 and not t.ghost and Countries[t.country].developed and t.class>=3 and V.pickLocal(t,773,4)==1 end
function V.utility(t,k)
 if k==15 then
 if (t.startFall or V.year+1)-1<1885 then return L('Паровая котельная','Steam boiler house') end
 if V.nuclear(t) then return L('Атомная электростанция','Nuclear power station') end
 for _,i in ipairs(t.cells) do for d=1,6 do local j=near(i,d)
 if j and stream(i,j) then return L('Гидроэлектростанция','Hydropower station') end end end
 return (V.base<1950 or Countries[t.country].fuel) and L('Угольная ТЭЦ','Coal power plant') or L('Газовая ТЭЦ','Gas power plant') end
 if k==16 then return L('Водозабор и насосы','Water pumping') end
 if k==17 then return L('Очистные сооружения','Sewage treatment') end
 if k==18 then return V.base>=1900 and Countries[t.country].high>135 and t.class>2 and L('Мусоросжигание','Waste incinerator') or L('Полигон отходов','Landfill') end
 if k==13 then return L('Промышленность','Industry') end
 return place(k)
end
function V.yearBuilt(t,k,u)
 local earliest=V.buildTech(t,k)
 return max(earliest,V.builtRaw(t,k,u)) end
function V.buildTech(t,k)
 if V.base==2026 then return 0 end
 local year=t.startFall and t.startFall-1 or V.year
 if k==14 then return 1910 end
 if k==5 and year>=1900 then return 1900 end
 if k>=6 and k<=8 then return 1830 end
 if k==15 and year>=1885 then
 if V.nuclear(t) then return 1960 end
 if V.utility(t,15)==L('Газовая ТЭЦ','Gas power plant') then return 1950 end
 return 1885 end
 if k==18 and year>=1900 and Countries[t.country].high>135 and t.class>2 then return 1900 end
 if k==21 and year>=1955 then return 1955 end
 return 0 end
function V.builtRaw(t,k,u)
 if t.ghost then return max(t.founded,t.startFall-1-V.pickLocal(t,k*1000+u,62)) end
 if k==13 then return built(t,u) end
 if k>=19 then return (V.base-67)+V.pickLocal(t,k*500+u,66) end
 if k==9 then return (V.base-145)+V.pickLocal(t,u,54) end
 if k>=15 then return (V.base-76)+V.pickLocal(t,k,43) end
 return (V.base-88)+V.pickLocal(t,k*1000+u,86)
end
-- One aggregate per type, individual firms regenerated from stable keys.
V.sectors={19,20,21,13}
function V.private(k) return k==13 or k>=19 and k<=21 end
function V.company(t,k,u)
 local g=t.business[k]
 local tag=k*501+u
 local start=V.pickLocal(t,tag+660,5)+5
 local closed
 if u>g.open then
 closed=t.empty or (k==13 and t.year or (V.base+1)-V.pickLocal(t,tag+12,26))
 end
 local year=V.yearBuilt(t,k,u)
 if closed then year=max(V.buildTech(t,k),min(year,closed-1)) closed=max(year,closed) end
 local score=closed and V.decay(start,closed) or clamp(round((start+wealth(t)/35+V.pickLocal(t,tag+92,4)-5)),1,10)
 local sales=closed and 0 or fl(t.market*g.weight*(67+V.pickLocal(t,tag+10,44)+score)/100)
 local tax=fl(1.0*sales*Countries[t.country].rate/100)
 local upkeep=fl(sales*(4.0+V.pickLocal(t,tag+73,6))/100)
 local staff=closed and 0 or max(1,min(fl(t.pop*.05),fl(sales/(30000+V.pickLocal(t,tag+5,30000)))))
 if g.filled then staff=V.staff(g,u) end
 return sales,tax,upkeep,score,closed,year,staff,start
end
function V.commerce(t)
 local c=Countries[t.country] local n=t.class
 local base=t.ghost and t.peak or t.pop
 t.business={} t.tax=0.0 t.turnover=0.0 t.firms=0 t.privateCost=0
 local weight=0
 for _,k in ipairs(V.sectors) do
 local count,w
 if k==19 then count=min(96,1+fl(base/1800)+V.pickLocal(t,91,n)-1) w=1
 elseif k==20 then count=n>=2 and min(54,1+fl(base/8500)) or 0 w=3
 elseif k==21 then count=n>=3 and min(15,1+fl(base/110000)) or 0 w=18
 else count=t.ghost and t.was or max(t.now,t.before) w=14 end
 if count>0 then
 local active=count
 if t.ghost then active=0 elseif k==13 then active=t.now
 else active=max(k==19 and 1 or 0,count-fl(count*max(0,100-c.inc)/260+V.pickLocal(t,10+k,100)/100)) end
 t.business[k]={count=count,open=active,weight=w,tax=0.0,sales=0.0}
 weight=weight+w*count
 end end
 t.market=t.pop*(2630.0+c.inc*70+t.now*90+V.pickLocal(t,57,850))/max(1,weight)
 for _,k in ipairs(V.sectors) do local g=t.business[k]
 if g then
 for u=1,g.open do if u%12==0 then V.pause(6) end
 local sales,tax,cost=V.company(t,k,u)
 g.tax=g.tax+tax g.sales=g.sales+sales t.privateCost=t.privateCost+cost
 end
 t.firms=t.firms+g.open t.tax=t.tax+g.tax t.turnover=t.turnover+g.sales end end
end
function V.model(c)
 return c.central and L('Централизованный бюджет','Central budget') or L('Разделение налогов','Shared taxes')
end
function V.distribute()
 for n,c in ipairs(Countries) do
 c.central=(seed+n)%2==0 c.rate=7+roll(n,917,4) c.share=14+roll(n,918,12)
 c.tax=0.0 c.turnover=0.0 c.income=0.0 c.need=0.0 c.spend=0.0 c.repairs=0.0 c.closed=0
 local weights=0.0
 for _,id in ipairs(c.ids) do V.pause(2)
 local t=Cities[id]
 t.ruin=t.empty and V.year>=t.empty+20 or false
 V.commerce(t)
 c.tax=c.tax+t.tax c.turnover=c.turnover+t.turnover
 t.claim=t.ghost and 0 or t.pop*(135.0-min(40,t.class*6)) + 12000
 weights=weights+t.claim end
 local pool=fl(c.tax*(100.0-c.share)/100)
 local cumulative,paid=0.0,0.0
 for _,id in ipairs(c.ids) do V.pause(2) local t=Cities[id]
 t.sent=c.central and t.tax or fl(1.0*t.tax*c.share/100)
 if c.central then
 cumulative=cumulative+t.claim
 local target=cumulative==weights and pool or fl(pool*(cumulative/weights))
 t.grant=target-paid paid=target
 else t.grant=0 end
 t.income=t.tax-t.sent+t.grant
 c.income=c.income+t.income end
 c.reserve=c.tax-c.income
 end
end

function V.condition(t,k,u)
 if V.private(k) then
 local _,_,_,h,closed,_,_,start=V.company(t,k,u)
 return closed and (h==0 and 6 or 5) or h>=9 and 2 or h>=5 and 3 or 4,h,closed,start end
 local g=t.services[k]
 if u>g.open then
 local since=t.empty or max(V.yearBuilt(t,k,u),(V.base+1)-V.pickLocal(t,k*1100+u,25))
 local start=V.pickLocal(t,k*1200+u,8)+2
 local score=V.decay(start,since)
 return score==0 and 6 or 5,score,since,start end
 local score=g.health
 if g.count>1 then
 local age=min(1,(V.year+1-V.yearBuilt(t,k,u))/20)
 score=clamp(96+(score-96)*age+V.pickLocal(t,k*1000+u,17)-9,4,100) end
 local grade=clamp(round(score/10),1,10)
 return grade==10 and V.yearBuilt(t,k,u)>=V.year-7 and 1 or grade>=8 and 2 or grade>=5 and 3 or 4,grade
end
function V.connects(t)
 local out,seen={},{}
 for _,r in ipairs(roads) do
 local a,b=city(r[1]),city(r[2])
 local other=a==t and b or b==t and a
 if other and other~=t and not seen[other] then seen[other]=true out[#out+1]=other end end
 return out
end
function V.affinity(t,b)
 local v=V.pickLocal(t,101+b.originId,75)+13
 if t.country==b.country then v=v+9 end
 if t.origin==b.country or b.origin==t.country then v=v-27 end
 return clamp(v,1,99)
end
-- Dense service records keep the public field names via shared accessors.
V.keys={count=1,open=2,health=3,unit=4,cost=5,repair=6,kw=7,m3=8,kg=9,slots=10,filled=11,load=12,bias=13,active=14,base=15,weight=16,opened=17}
V.rec={__index=function(t,k) local i=V.keys[k] if i then return rawget(t,i) end end,
 __newindex=function(t,k,v) rawset(t,V.keys[k] or k,v) end}
function V.resolve(t)
 local c=Countries[t.country] local pop=t.pop local base=t.ghost and t.peak or pop
 t.style=V.pickLocal(t,11,5) t.birth=(t.empty or V.base)-32-V.pickLocal(t,12,36)
 t.support=clamp(48+fl((c.inc-85)/2)+V.pickLocal(t,14,55)-26-(t.origin and 20 or 0),1,99)
 t.tenure=(t.empty or V.base)-min(V.pickLocal(t,17,15),(t.empty or V.base)-t.birth-27)
 local svc={} t.services=svc
 local prices={390,720,1180,250,190,420,550,460,55,90,240,140,660,1700,760,430,470,305,0,0,0,585,340}
 local raw=0
 for k=1,23 do
 local count=V.private(k) and 0 or amount(t,k)
 if count>0 then
 local load=prices[k]*(60+V.pickLocal(t,350+k,80))
 raw=raw+load*count
 local fav=({[1]=3,[2]=16,[3]=15,[4]=4,[5]=18})[t.style]
 local weight=(fav==k and 49 or 0)+(k==2 and t.style==1 and 24 or 0)+(k==17 and t.style==2 and 25 or 0)
 if k>=22 and t.style==1 then weight=weight+32 end
 local bias=weight+V.pickLocal(t,520+k,37)-19
 local hp=77+V.pickLocal(t,83+k,22)
 if setmetatable and rawget and rawset then
 svc[k]=setmetatable({count,count,hp,nil,nil,nil,nil,nil,nil,nil,nil,load,bias,nil,nil,nil,nil},V.rec)
 else svc[k]={count=count,load=load,bias=bias,health=hp,open=count} end
 end end
 local need=0.0
 for k=1,23 do local g=svc[k] if g then
 g.unit=max(80,fl(base*(335+2.15*c.high)*g.load/raw+g.load*.08))
 need=need+1.0*g.unit*g.count end end
 t.need=t.ghost and 0 or need
 t.spend=0.0 t.repairs=0.0 t.closed=0 t.waterUse=0 t.powerUse=0 t.trash=0
 if t.ghost then
 for _,g in pairs(svc) do g.open=0 g.health=0 g.cost=0 g.repair=0 t.closed=t.closed+g.count end
 t.cover=0 t.med=0 t.risk=0 t.doctors=0 return end
 local budget=t.income
 t.cover=min(100,fl(budget*100.0/need))
 for k=1,23 do local g=svc[k] if g then
 local priority=g.bias
 if t.cover<80 and priority<5 and k~=13 and k~=6 and k~=14 then
 local cut=clamp((80-t.cover-priority)/100,0,.7)
 g.open=g.count-fl(g.count*cut)
 if g.count==1 and t.cover<60 and V.pickLocal(t,816+k,100)<cut*100 then g.open=0 end
 end
 t.closed=t.closed+g.count-g.open
 g.base=g.open*g.unit
 end end
 -- Annual wear since (V.base-24). An earlier administration uses a neutral allocation.
 for y=(V.base-24),V.base do V.pause(5)
 local sum=0
 for k=1,23 do local g=svc[k] if g and g.open>0 then
 if not g.opened then
 g.opened={} g.active=0
 for u=1,g.open do if u%12==0 then V.pause(6) end local yr=clamp(V.yearBuilt(t,k,u),V.base-24,V.base)
 g.opened[yr]=(g.opened[yr] or 0)+1 end end
 g.active=g.active+(g.opened[y] or 0)
 local p=y>=t.tenure and g.bias or V.pickLocal(t,924+k,39)-20
 local noise=roll(t.cells[1],y*71+k*811,29)-15
 g.weight=g.active*g.unit*max(.30,1+(p+noise)/100)
 sum=sum+g.weight end end
 local available=y==V.base and budget or fl(budget*(.88+roll(t.cells[1],y,23)/100))
 for k=1,23 do local g=svc[k] if g then
 local baseCost=1.0*(g.active or 0)*g.unit
 local paid=baseCost>0 and min(baseCost,fl(available*g.weight/max(sum,1))) or 0
 local frac=paid/max(1,baseCost)
 if baseCost>0 then
 local opened=g.opened[y] or 0
 if y>(V.base-24) and g.active>0 then g.health=(g.health*(g.active-opened)+97*opened)/g.active end
 local wear=5.7+V.pickLocal(t,400+k,26)/10
 g.health=clamp(g.health+1.25*frac-wear*(1-frac),4,100) end
 if y==V.base then
 g.health=clamp(g.health+(V.year-V.base)*(1.25*frac-(5.7+V.pickLocal(t,400+k,26)/10)*(1-frac)),4,100)
 g.opened=nil g.cost=paid g.repair=max(0,paid-fl(g.base*.68))
 t.spend=t.spend+paid t.repairs=t.repairs+g.repair
 g.kw=fl(g.unit/35)+2 g.m3=fl(g.unit/145)+1 g.kg=fl(g.unit/24)+5
 t.powerUse=t.powerUse+g.kw*g.open t.waterUse=t.waterUse+g.m3*g.open t.trash=t.trash+g.kg*g.open
 end end end end
 local function service(k)
 local g=svc[k] if not g then return 0 end
 local sum=0 for u=1,g.open do if u%12==0 then V.pause(6) end local _,score=V.condition(t,k,u) sum=sum+score*10 end
 return round(sum/g.count) end
 t.power=service(15)
 t.water=round(service(16)*(.38+.0062*t.power))
 t.sewer=round(service(17)*(.45+.0055*t.power))
 t.waste=service(18)
 local training=svc[2] and service(2) or (t.class==1 and 24 or 40)
 t.med=round(service(3)*(.4+.006*training)*(.6+.004*t.power))
 t.doctors=fl(t.med*(svc[3] and svc[3].count or 0)*.54)
 t.risk=clamp(round(100-(t.water*.26+t.sewer*.21+t.waste*.2+t.med*.26+t.power*.07)),1,99)
 t.cases=fl(pop*t.risk/1900)
end
function V.roadBudget()
 for _,c in ipairs(Countries) do c.roadNeed=0 c.roadPaid=0 end
 for id,a in ipairs(roads) do if id%20==0 then V.pause(6) end
 local c=country(a[1]) local quality=V.quality(id)
 local x,y=xy(a[1]) local u,v=xy(a[2])
 a.annual=quality>=5 and 0 or (1+abs(x-u)+abs(y-v))*({3000,12000,41000})[a[3]]
 c.roadNeed=c.roadNeed+a.annual end
 for _,a in ipairs(roads) do local c=country(a[1])
 a.paid=fl(a.annual*min(1,fl(c.reserve*.6)/max(1,c.roadNeed)))
 c.roadPaid=c.roadPaid+a.paid end
end
-- Workplaces are apportioned once per sector and split evenly across its open units.
V.norm={38,280,155,46,26,56,92,38,5,16,32,15,0,480,94,36,44,31,0,0,0,74,39}
function V.staff(g,u)
 if not g or u>g.open or not g.filled then return 0,0 end
 local function share(v) return fl(v/g.open)+(u<=v%g.open and 1 or 0) end
 return share(g.filled),share(g.slots)
end
function V.split(n,size,u)
 if size==0 or u>size then return 0 end
 return fl(n/size)+(u<=n%size and 1 or 0)
end
function V.counts()
 local d={}
 for _,k in ipairs(V.fields) do d[k]=0 end
 return d
end
V.fields={'pop','kids','adults','old','work','jobs','seek','outside','public','private','own','poor','middle','rich','pay','births','deaths','clinics','homes','doctors','beds','residents','birthBeds','crimes','safeSum','careSum','cleanSum','roadsSum','towns','childLoss','adultLoss','oldLoss'}
function V.addCounts(a,d)
 for _,k in ipairs(V.fields) do a[k]=a[k]+d[k] end
end
function V.census(t)
 local d=V.counts()
 t.d=d
 if t.ghost then return end
 local c=Countries[t.country] local p=t.pop
 local function pick(a,b) return V.pickLocal(t,3020+a,b) end
 local function grade(x) return clamp(round(x),1,10) end
 local function count(x,v) return fl(x)+(pick(V.year*17+v,10000)<=fl((x-fl(x))*10000) and 1 or 0) end
 local function svc(k) return t.services[k] end
 local function opened(k) local g=svc(k) return g and g.open or 0 end
 local function quality(k)
 local g=svc(k)
 if not g or g.open==0 then return 0 end
 return (g.health/100)*g.open/g.count end
 local roadgrade=t.gradeCount>0 and t.gradeSum/t.gradeCount or 1
 local prosperity=clamp(.52*c.inc+.27*t.cover+1.6*roadgrade+1.2*t.now+pick(2,15)-20-(t.decline and 15 or 0),5,100)
 d.pop=p d.towns=1
 d.kids=t.children or round(p*(140+pick(3,82)+prosperity*.41)/1000)
 d.old=t.seniors or round(p*(105+pick(4,85)+(t.class==1 and 45 or 0)+(t.decline and 80 or 0)+.23*(100-prosperity))/1000)
 d.adults=p-d.kids-d.old
 d.outside=round(d.adults*(.10+pick(5,8)/100+(100-prosperity)*.0007))
 local labor=d.adults-d.outside
 local groups={} local demand=0
 for k=1,23 do
 local g=t.services[k] or t.business[k]
 if g then
 groups[#groups+1]=g
 if V.private(k) then
 g.slots=g.open==0 and 0 or max(g.open,round(g.sales/(k==13 and 21500 or k==19 and 55000 or 31000)))
 else
 g.slots=g.open==0 and 0 or max(g.open,round(g.open*V.norm[k]*(.42+.58*g.health/100)*min(1,t.basePop/3500)))
 end
 demand=demand+g.slots end end
 -- Local farms and independent trades have no separate building cards.
 local target=round(t.baseLabor*(.61+.00495*prosperity+pick(9,6)*.004))
 local cap=round(t.baseLabor*.945)
 local independent=max(0,target-min(cap,demand))
 -- Urban firms absorb most additional demand. Farms dominate in small rural settlements.
 if t.class>1 and independent>0 then
 local extra=max(0,independent-round(target*(.09+pick(14,9)*.01)))
 local market=t.business[20] and t.business[20].open>0 and t.business[20] or t.business[19]
 if market and market.open>0 then
 extra=min(extra,max(0,cap-demand))
 market.slots=market.slots+extra demand=demand+extra independent=independent-extra end end
 local assigned=0 local raw=0
 for _,g in ipairs(groups) do
 raw=raw+g.slots
 local upto=round(raw*min(1,cap/max(1,demand)))
 g.slots=upto-assigned assigned=upto end
 d.jobs=assigned+independent
 d.work=min(d.jobs,labor)
 d.seek=labor-d.work
 local slots,filled=0,0
 for k=1,23 do local g=t.services[k] or t.business[k]
 if g then
 slots=slots+g.slots
 local upto=round(1.0*slots*d.work/max(1,d.jobs))
 g.filled=upto-filled filled=upto
 if V.private(k) then d.private=d.private+g.filled else d.public=d.public+g.filled end
 end end
 d.own=d.work-filled
 local unemp=d.seek/max(1,labor)
 local means=clamp(prosperity-35*unemp,0,100)
 d.poor=round(p*clamp(.52-.0045*means+unemp*.42,.04,.82))
 d.rich=min(p-d.poor,round(p*(.015+.00155*means)))
 d.middle=p-d.rich-d.poor
 d.pay=1.0*d.work*round(205+means*19+pick(10,160))
 d.clinics=opened(22) d.homes=opened(23)
 d.beds=d.homes*110 d.birthBeds=d.clinics*62
 d.residents=min(round(d.old*.035),fl(d.beds*quality(23)))
 local function staffed(k) local g=svc(k) return g and g.filled or 0 end
 local medStaff=staffed(3)+staffed(22)
 d.doctors=min(t.doctors+fl(staffed(22)*.23),fl(medStaff*.34))
 t.doctors=d.doctors
 d.road=grade(roadgrade)
 d.clean=grade(1+9*(.28*t.water+.33*t.sewer+.39*t.waste)/100)
 local police=quality(4)*min(1,staffed(4)*400/max(1,p))
 d.safe=grade(3.4+3*police+means*.032-4.8*unemp+pick(11,17)*.1-.9)
 d.crimes=count(p*(11-d.safe)*.003,1)
 local birthCare=quality(22)*min(1,d.birthBeds*1200/max(1,p))
 local elderCare=quality(23)*min(1,d.beds*38/max(1,d.old))
 d.care=grade(1+5.1*t.med/100+1.4*min(1,d.doctors*900/max(1,p))+.9*birthCare+.8*elderCare+.08*roadgrade)
 d.safeSum=d.safe*p d.careSum=d.care*p d.cleanSum=d.clean*p d.roadsSum=roadgrade*p
 local birthRate=8+means*.098+birthCare*3.6+d.care*.39+pick(13,5)-2.5
 d.births=count(d.adults*birthRate/1000,2)
 local risk=(10-d.care)*.44+(10-d.clean)*.24+(10-roadgrade)*.18+(100-means)*.015+100*d.crimes/max(1,p)
 d.childLoss=min(d.kids,count(d.kids*(.35+risk*.19+1-birthCare)/1000,3))
 d.adultLoss=min(d.adults,count(d.adults*(1.2+risk*.76)/1000,4))
 d.oldLoss=min(d.old,count(d.old*(32+risk*2.25+6*(1-elderCare))/1000,5))
 d.deaths=d.childLoss+d.adultLoss+d.oldLoss
 if d.deaths>=p then
 if d.oldLoss>0 then d.oldLoss=d.oldLoss-1 elseif d.adultLoss>0 then d.adultLoss=d.adultLoss-1 else d.childLoss=d.childLoss-1 end
 d.deaths=p-1 end
 d.toAdult=count((d.kids-d.childLoss)/18,6)
 d.toOld=count((d.adults-d.adultLoss)/47,7)
end
function V.sumPeople()
 V.world=V.counts()
 for _,c in ipairs(Countries) do c.d=V.counts() end
 for _,t in ipairs(Cities) do V.pause(3) t.gradeCount=0 t.gradeSum=0 end
 for id,a in ipairs(roads) do if id%20==0 then V.pause(6) end
 local first=city(a[1])
 for i=1,2 do local t=city(a[i])
 if i==1 or t~=first then t.gradeCount=t.gradeCount+1 t.gradeSum=t.gradeSum+V.roadGrade(id) end end end
 for _,t in ipairs(Cities) do V.pause(3)
 t.pop=t.live or t.basePop
 for n,i in ipairs(t.cells) do P[i]=V.split(t.pop,#t.cells,n) end
 V.census(t) V.addCounts(Countries[t.country].d,t.d)
 end
 for _,c in ipairs(Countries) do c.pop=c.d.pop V.addCounts(V.world,c.d) end
end
function V.newYear()
 for _,t in ipairs(Cities) do V.pause(3) if not t.ghost then
 local d=t.d
 t.children=d.kids+d.births-d.childLoss-d.toAdult
 t.seniors=d.old+d.toOld-d.oldLoss
 t.live=d.pop+d.births-d.deaths
 end end
end

economy=function()
 for i,t in ipairs(Cities) do
 if not t.basePop then
 t.basePop=t.pop t.baseLabor=round(.526*t.pop)
 local a=V.restored and V.restored[i]
 if a and not t.ghost and a[1]>0 and a[2]+a[3]<=a[1] then t.live=a[1] t.children=a[2] t.seniors=a[3] end
 end
 t.pop=t.basePop
 end
 V.stage(7) V.distribute() V.roadBudget()
 for _,t in ipairs(Cities) do V.pause(3)
 V.resolve(t) local c=Countries[t.country]
 c.need=c.need+t.need c.spend=c.spend+t.spend c.repairs=c.repairs+t.repairs c.closed=c.closed+t.closed
 end
 V.stage(8) V.sumPeople()
end
function V.refresh() if civic then V.newYear() V.adopt() specialities() economy() end end


local function buildings()
 local t=city(sel) local h=t.cells[1] local w=wealth(t)
 if screen=='places' then
 header(civic and L('Муниципальные здания','Public buildings') or title(t))
 info(0,title(country(sel))..(civic and '   /   '..V.dollars(t.income) or L('   /   доход ','   /   income ')..w))
 local n=0
 for k=1,(civic and 23 or 14) do if k~=13 and (k<=14 or k>=22) then local count=amount(t,k)
 if count>0 then
 local label=(k==9 and L('Памятные места','Landmarks') or place(k))..'  /  '..count
 btn(8+(n%2)*232,(civic and 116 or 120)+fl(n/2)*(civic and 55 or 62),232,civic and 55 or 62,label,function()
 kind=k page=1 unit=1 screen=count==1 and 'object' or 'units' end)
 n=n+1 end end end
 if n==0 then info(4,L('Общественных зданий нет','No public buildings')) end
 if civic then
 btn(8,563,232,54,L('Службы','Utilities'),go('services'))
 btn(240,563,232,54,L('Частный бизнес','Private business'),go('business'))
 else tab(9,L('Производство','Production'),go('industry')) end bottom(go('town')) return end
 if screen=='units' then
 header(place(kind))
 local count=amount(t,kind)
 for k=(page-1)*8+1,min(page*8,count) do
 local a=kind==9 and landmark(t,k) or (kind==13 and L('Завод','Plant') or place(kind))..' №'..k
 tab((k-1)%8,a,function() unit=k screen='object' end) end
 if page>1 then btn(8,545,115,64,'<',function() page=page-1 end) end
 text(130,560,page..' / '..fl((count+7)/8),220,23,true)
 if page*8<count then btn(357,545,115,64,'>',function() page=page+1 end) end
 bottom(go('places')) return end
 local plant=screen=='plant' local k=plant and 13 or kind
 local salt=500+k*1000+unit*9
 local function dice(n,r) return roll(h,salt+n,r) end
 local year=(V.base-87)+dice(1,86)
 if k==9 then year=(V.base-145)+dice(1,54) end
 if plant then year=built(t,unit) end
 local loss=Countries[t.country].damage or 0
 if t.ghost then year=min(year,t.year-1) elseif loss>35 and k~=14 and not plant then year=min(year,(V.base-47)-dice(7,35)) end
 local rating=dice(2,100)+fl((w-90)/3)-fl(loss*.7)
 local state=year>=V.base-5 and 1 or rating>54 and 2 or rating>25 and 3 or rating>7 and 4 or 5
 if (plant or k==14 or k>=5 and k<=8) and state==5 then state=4 end
 if t.ghost then state=5 end
 local grade,since,initial
 if civic then year=V.yearBuilt(t,k,unit) state,grade,since,initial=V.condition(t,k,unit) end
 local capacity=fl(({650,4600,350,85,2200,3400,48,1200,480,200,60,350,810,9500,150,9000,8600,220,0,0,0,62,110})[k]*(Countries[t.country].high or w)*(55+dice(3,85))/10000)
 capacity=max(2,min(capacity,fl((t.ghost and t.peak or t.pop)*.3)))
 local used=state>=5 and 0 or fl(capacity*(48+dice(4,49))/100)
 if civic and k==3 then used=fl(used*t.med/100) elseif civic and k>=15 and k<=18 then used=fl(capacity*({t.power or 0,t.water or 0,t.sewer or 0,t.waste or 0})[k-14]/100) end
 local staff=state>=5 and 0 or max(1,fl(used/({12,8,1.3,1,55,40,.6,9,25,10,1,12,1,26,3,150,130,4,1,1,1,1,1})[k]))
 local jobs
 if civic then
 local g=t.services[k] or t.business[k]
 staff,jobs=V.staff(g,unit)
 if k==22 or k==23 then
 capacity=k==22 and 62 or 110
 used=V.split(k==22 and min(t.d.birthBeds,math.ceil(t.d.births*5/365)) or t.d.residents,g.open,unit)
 elseif k==4 or k==11 then used=staff capacity=jobs end end
 if civic and k==13 then
 local _,_,_,_,_,yr,workers=V.company(t,k,unit)
 year=yr staff=workers used=staff capacity=jobs
 end
 local name,desc
 if k==9 then name,desc=landmark(t,unit)
 elseif plant then name=product(t,unit)
 elseif k==13 then name=L('Завод №','Plant #')..unit elseif k>=15 then name=V.utility(t,k) else name=place(k)..' №'..unit end
 header(name)
 if plant and t.factory and unit==1 then text(17,300,L('Металлургический завод','Metal works'),440,21)
 elseif plant and t.factory and unit==2 then text(17,300,L('Сборочное предприятие','Assembly plant'),440,21) end
 local site=(k==6 or k==7 or k==8) and (t.stop or h) or t.cells[(unit-1)%#t.cells+1]
 info(0,title(t)..'   /   #'..site..(civic and (k==13 and L('   /   Частное','   /   Private') or L('   /   Город','   /   Public')) or ''))
 info(1,L('Год постройки   ','Built   ')..year)
 info(2,(civic and V.grade(grade)..'   /   ' or '')..L({'Новое','Хорошее состояние','Требует косметического ремонта','Запущено','Заброшено','Руины'},{'New','Good condition','Minor repairs needed','Neglected','Abandoned','Ruins'})[state])
 info(3,civic and L('Сотрудники / места   ','Staff / jobs   ')..staff..' / '..jobs or L('Сотрудников   ','Staff   ')..staff)
 local label=L({'Учащиеся','Студенты','Пациенты / койки','Занято ставок','Пассажиров в день','Пассажиров в день','Локомотивы','Тонн в сутки','Посетителей в день','Клиентов в день','Занято ставок','Посетителей в день','Рабочие места','Пассажиров в день','Мощность, МВт','Подача, м³/день','Очистка, м³/день','Отходы, т/день'},
 {'Pupils','Students','Occupied beds','Filled posts','Passengers/day','Passengers/day','Locomotives','Tonnes/day','Visitors/day','Clients/day','Filled posts','Visitors/day','Jobs','Passengers/day','Output, MW','Water, m³/day','Treated, m³/day','Waste, t/day'})[k]
 if k==22 then label=L('Занято коек','Beds in use') elseif k==23 then label=L('Жильцы / места','Residents / beds') end
 info(4,label..'   '..used..' / '..capacity)
 line(14,285,466,285)
 if desc then wrap(desc,310) end
 if k==13 and not plant then info(6,L('Продукция   /   ','Output   /   ')..goods(t.archive)) elseif k>=15 then
 if not since then info(6,k==22 and L('Родильное и послеродовое отделения','Birth and postnatal care') or k==23 and L('Круглосуточный уход за пожилыми','Residential care for older adults') or L('Служба работает','Utility in service')) end
 elseif k==14 then tab(6,L("Рейсы","Flights"),go("flights")) elseif not plant and k~=9 then
 local note=L({'Начальные и старшие классы','Лекционные залы и лаборатории','Стационар и приёмное отделение','Дежурная часть и приём граждан','Местные и междугородние рейсы','Пассажирские платформы','Обслуживание поездов','Погрузка и хранение товаров','','Письма, посылки и выдача почты','Пожарные расчёты и диспетчерская','Местная история и ремёсла'},
 {'Elementary and senior classes','Lecture halls and labs','Inpatient wards and admissions','Front desk and public enquiries','Local and intercity routes','Passenger platforms','Train maintenance','Loading and warehouse space','','Post and parcel collection','Fire crews and dispatch','Local history and crafts'})[k]
 wrap(note,310) end
 if plant then
 local p=t.inputs[unit] local i=t.from[unit]
 if p then tab(5,L('Сырьё: ','Input: ')..product(t,p),function() unit=p end)
 elseif i then tab(5,(farms[i] and not (unit==1 and t.mine==i) and goods(farms[i]) or metal(i))..'   /   '..(S[i] and title(city(i)) or '#'..i),selecttile(i))
 else info(6,L('Сырьё от внешних поставщиков','External suppliers')) end
 local n=0
 for j=1,t.now do if t.inputs[j]==unit then
 tab(6+n,L('Поставка: ','Supplies: ')..product(t,j),function() unit=j end) n=n+1 end end
 elseif k>=5 and k<=8 then
 tab(7,L('Транспорт','Transport'),function() sel=site center=site screen='network' end) end
 if civic then
 if since then text(14,514,V.abandoned(since,initial)..'   /   '..L('Руины с ','Ruins from ')..(since+20),452,18) end
 btn(8,563,232,54,k==13 and L('Финансы','Finances') or L('Расходы','Costs'),function()
 kind=k
 if k==13 then V.biz=13 V.bu=unit V.bp=math.ceil(unit/7) screen='company' else screen='asset' end end)
 btn(240,563,232,54,L('На карте','Map'),selecttile(site))
 else tab(9,L('Показать на карте','Show on map'),selecttile(site)) end
 bottom(go(plant and 'industry' or k>=15 and k<=18 and 'services' or amount(t,k)>1 and 'units' or 'places'))
end
local function transport()
 local i=sel local t=city(i)
 if screen=='buyers' then
 header(goods(farms[i])..'   /   #'..i)
 local n=0
 for _,a in ipairs(Cities) do for j=1,a.now do
 if a.from[j]==i and (a.items[j]==8 or a.items[j]==11) then
 n=n+1
 if fl((n-1)/8)+1==buyerPage then
 tab((n-1)%8,title(a)..'   /   '..product(a,j),function()
 sel=a.cells[1] center=sel unit=j screen='plant' end) end end end end
 if n==0 then info(2,L('Нет постоянных покупателей','No regular buyers')) end
 if buyerPage>1 then btn(8,545,115,64,'<',function() buyerPage=buyerPage-1 end) end
 if buyerPage*8<n then btn(357,545,115,64,'>',function() buyerPage=buyerPage+1 end) end
 bottom(go('resources')) return end
 if screen=='ores' then
 header(L('Недра','Deposits')..'  /  #'..i)
 info(1,metal(i)..(dry[i] and L('   /   истощено ','   /   spent ')..dry[i] or L('   /   запасы есть','   /   reserves')))
 if deposits[i] then info(2,mineral(deposits[i])..L('   /   запасы есть','   /   reserves')) end
 for id,c in ipairs(Cities) do if c.ghost==i then tab(4,title(c)..L("   /   история","   /   history"),function() openHistory(c.cells[1]) end) elseif c.mine==i or c.old==i then
 tab(4,title(c)..L('   /   производство','   /   production'),function() sel=c.cells[1] center=sel screen='industry' end) end end
 bottom(go('resources')) return end
 if screen=='road' then
 local a=roads[route]
 header(roadname(route))
 info(0,V.base<1930 and a[3]==3 and L('Большой тракт','Main road') or L({'Городская улица','Местная дорога','Автомагистраль'},{'Town street','Local road','Highway'})[a[3]])
 info(1,L('Полос: ','Lanes: ')..(V.base>=1930 and a[3]==3 and 4 or 2))
 local opened=(V.base-91)+roll(route,206,85)
 if a[3]==3 and V.base>=1930 then opened=max(opened,1930) end
 for j=1,2 do local nt=city(a[j]) if nt.ghost then opened=min(opened,nt.year-1) end end
 info(2,L('Год открытия: ','Opened: ')..opened)
 local state=V.quality(route)
 info(3,V.conditionName(route)..'   '..V.grade(V.roadGrade(route))..(a.since and L('   /   с ','   /   since ')..a.since or ''))
 info(4,state==6 and L('Покрытие утрачено навсегда','Road permanently lost') or L('Пешком — ','Walk — ')..V.walk[state]..'   /   '..V.vehicle()..' — '..(V.costRoad(state) or L('нет проезда','blocked')))
 if civic then
 info(5,L('Содержание   ','Upkeep   ')..V.dollars(a.paid)..'   /   '..title(country(a[1])))
 if a.since then info(6,L('При закрытии   ','At closure   ')..V.grade(a.start)..L('   /   Руины с ','   /   Ruins from ')..(a.since+20)) end end
 for n=1,2 do local j=a[n] tab((civic and 6 or 4)+n,name(j)..'  #'..j,selecttile(j)) end
 bottom(go('network')) return end
 if screen=='station' then
 header(L('Поезда','Trains')..'  /  '..title(t))
 local here=city(hero)==t
 info(0,here and L('Выбери станцию назначения','Choose a destination') or L('Для поездки приди в город','Visit this town to ride'))
 local list=stops(t.stop)
 for n=(page-1)*8+1,min(page*8,#list) do local j=list[n]
 tab(1+(n-1)%8,(here and L('1 д.   ','1 d   ') or L('На карте   ','Map   '))..name(j),function()
 if here then V.journey(j,7) else selecttile(j)() end end) end
 if page>1 then btn(8,568,200,56,'<',function() page=page-1 end) end
 if page*8<#list then btn(270,568,200,56,'>',function() page=page+1 end) end
 bottom(go('network')) return end
 header(L('Транспорт','Transport')..'  /  #'..i)
 local n=0
 for d=1,6 do local j=near(i,d)
 if j and road(i,j) then
 local id=road(i,j)
 local st=V.quality(id) local label=roadname(id)..' '..V.grade(V.roadGrade(id))..'   '..L({'В','ЮВ','ЮЗ','З','СЗ','СВ'},{'E','SE','SW','W','NW','NE'})[d]..'   '..name(j)
 if rail[key(i,j)] and st~=6 then label=label..L('  + ЖД','  + Rail') end
 tab(n,label,function() route=id screen='road' end) n=n+1 end end
 if n==0 then info(1,L('Дорог здесь нет','No roads here')) end
 if t and t.air then tab(8,L('Аэропорт','Airport'),function() kind=14 unit=1 screen='object' end) end
 if t and t.station and not t.ghost then tab(6,L('Поезда   /   ','Trains   /   ')..title(t),function() page=1 screen='station' end) end
 if t then tab(7,L('Объекты города','Buildings'),go('places')) end
 tab(9,L('Слои карты','Map layers'),go('layers'))
 bottom(go('detail'))
end
local function history()
 local t=Cities[chapter] local paras,origin=lore(chapter)
 header(title(t)..'    /    '..title(Countries[t.country]))
 local f=ctx.fonts.small pcall(function() f=ctx.fonts:size(20) end)
 local y=71
 for _,para in ipairs(paras) do
 local bold=false local x=16
 for word in para:gmatch('%S+') do
 local strong=bold or word:sub(1,1)=='*'
 local w,n=word:gsub('%*','')
 if n%2==1 then bold=not bold end
 local len=f:measure(w)+1
 if x+len>466 then y=y+25 x=16 end
 g:text(x,y,w,{font=f}) if strong then g:text(x+1,y,w,{font=f}) end
 x=x+len+f:measure(' ')
 end y=y+37 end
 if civic then
 btn(8,530,228,53,L('Летопись','Chronicle'),function() V.logpage=1 screen='chronicle' end)
 else btn(8,530,228,53,(ore[origin] and metal(origin) or L('Промысел','Source'))..' #'..origin,selecttile(origin)) end
 btn(236,530,236,53,L('Производство','Industry'),function() sel=t.cells[1] center=sel screen='industry' end)
 btn(8,584,90,55,'<',function() chapter=(chapter-2)%#Cities+1 end)
 btn(100,584,280,55,L('Показать на карте','Show on map'),selecttile(t.cells[1]))
 btn(382,584,90,55,'>',function() chapter=chapter%#Cities+1 end)
 bottom(go('map'))
end

local section,leaf,entry,serial,flightPage=1,1,1,1,1
local function focus(c)
 return L({'Сельское хозяйство','Добыча руды','Автомобили','Авиастроение','Вагоны и локомотивы','Текстиль'},
 {'Agriculture','Mining','Automobiles','Aircraft','Rolling stock','Textiles'})[c.focus or 1] end
local function custom(c)
 return L({'Северные артели','Города цехов','Караванные дворы','Сады и террасы','Речные общины','Гончарные школы'},
 {'Northern cooperatives','Guild towns','Caravan courts','Terraced gardens','River communes','Pottery schools'})[c.culture or 1] end
function V.num(n)
 if n<0 then return '-'..V.num(-n) end
 return V.dollars(n):sub(2)
end
function V.per(a,b,k)
 if b==0 then return '—' end
 local x=round(a*k*10/b)
 return fl(x/10)..L(',','.')..x%10
end
function V.rating14(d,k)
 return d.pop==0 and '—' or V.grade(clamp(round(d[k..'Sum']/d.pop),1,10))
end
function V.statLink(scope,back,which)
 return function()
 V.scope=scope V.statBack=back V.tab14=which or 1 screen='population'
 end
end
function V.population()
 local t=city(sel)
 local c=country(sel)
 local scope=V.scope
 local d=scope==1 and t.d or scope==2 and c.d or V.world
 local sheet=V.tab14
 local title14=scope==1 and title(t) or scope==2 and title(c) or L('Весь мир','World')
 text(13,9,title14,315,29)
 text(333,15,V.year,133,23,true)
 line(10,55,470,55)
 for i,n in ipairs(L({'Жители','Работа','Здоровье'},{'Residents','Work','Health'})) do
 local x=7+(i-1)*155
 btn(x,65,155,57,n,function() V.tab14=i end)
 if sheet==i or i==2 and sheet==4 or i==3 and sheet==5 then ink(x+12,112,131,5) end end
 local function row(i,a,b,v)
 local y=136+(i-1)*41
 text(15,y,L(a,b),272,20)
 text(290,y,type(v)=='number' and V.num(v) or v,180,21,true)
 line(13,y+34,467,y+34)
 end
 if sheet==1 then
 row(1,'Всего жителей','Population',d.pop)
 row(2,'Дети до 18 лет','Children 0–17',d.kids)
 row(3,'Взрослые 18–64','Adults 18–64',d.adults)
 row(4,'Пенсионеры 65+','Retired 65+',d.old)
 row(5,'Рождений за год','Births this year',d.births)
 row(6,'Смертей за год','Deaths this year',d.deaths)
 row(7,'Естественный прирост','Natural change',(d.births>d.deaths and '+' or '')..V.num(d.births-d.deaths))
 row(8,'Рождений на 1 000','Births per 1,000',V.per(d.births,d.pop,1000))
 row(9,'Смертей на 1 000','Deaths per 1,000',V.per(d.deaths,d.pop,1000))
 row(10,'На начало '..(V.year+1),'Start of '..(V.year+1),d.pop+d.births-d.deaths)
 elseif sheet==2 then
 row(1,'Рабочие места','Jobs',d.jobs)
 row(2,'Работают','Employed',d.work)
 row(3,'Вакансии','Vacancies',d.jobs-d.work)
 row(4,'Ищут работу','Seeking work',d.seek)
 row(5,'Вне рынка труда, 18–64','Inactive adults',d.outside)
 row(6,'Безработица','Unemployment',d.seek+d.work==0 and '—' or V.per(d.seek,d.seek+d.work,100)..'%')
 row(7,'Муниципальные службы','Municipal workers',d.public)
 row(8,'Сотрудники компаний','Private employees',d.private)
 row(9,'Самозанятые и фермеры','Self-employed and farmers',d.own)
 row(10,'Средняя зарплата в месяц','Mean monthly earnings',d.work>0 and V.dollars(round(d.pay/d.work)) or '—')
 elseif sheet==3 then
 local names=L({'Безопасность','Здравоохранение','Чистота'},{'Safety','Health care','Cleanliness'})
 for i,k in ipairs({'safe','care','clean'}) do
 local y=139+(i-1)*40
 text(15,y,names[i],212,20)
 local n=d.pop>0 and round(d[k..'Sum']/d.pop) or 0
 for j=1,10 do local x=219+16*(j-1)
 if j<=n then ink(x,y+5,13,16) else box(x,y+5,13,16) end end
 text(390,y,V.rating14(d,k),77,21,true)
 end
 row(4,'Преступлений за год','Crimes per year',d.crimes)
 row(5,'Доступность дорог','Road access',V.rating14(d,'roads'))
 row(6,'Врачи','Doctors',d.doctors)
 row(7,'Роддома / койки','Maternity units / beds',V.num(d.clinics)..' / '..V.num(d.birthBeds))
 row(8,'Дома престарелых','Nursing homes',d.homes)
 row(9,'Жильцы / места','Residents / beds',V.num(d.residents)..' / '..V.num(d.beds))
 btn(8,496,464,52,L('От чего зависит смертность?','What affects mortality?'),function() V.tab14=5 end)
 elseif sheet==5 then
 row(1,'Смертей за год','Deaths this year',d.deaths)
 row(2,'Дети','Children',d.childLoss)
 row(3,'Взрослые','Adults',d.adultLoss)
 row(4,'Пенсионеры','Retirees',d.oldLoss)
 text(15,309,L('Что повышает смертность','Mortality factors'),447,23)
 wrap(L('Плохие дороги затрудняют доступ к врачам. Бедность, преступность, грязная вода и мусор увеличивают риск. Для детей важна работа роддомов, для пожилых — уход в домах престарелых.','Poor roads limit access to care. Poverty, crime, unsafe water and waste raise risk. Maternity care protects children. Nursing homes support seniors.'),349)
 else
 row(1,'Низкий достаток','Lower income',d.poor)
 row(2,'Средний достаток','Middle income',d.middle)
 row(3,'Высокий достаток','Higher income',d.rich)
 row(4,'Все жители','All residents',d.pop)
 row(5,'Работающие','Employed',d.work)
 row(6,'Все неработающие','All non-workers',d.pop-d.work)
 row(7,'Без работы, 18–64','Not employed, 18–64',d.adults-d.work)
 row(8,'Из них ищут работу','Of these, seeking work',d.seek)
 text(14,471,L('Достаток семьи учитывает занятость','Household income reflects employment'),449,19)
 text(14,500,L('и состояние местной экономики.','and local economic conditions.'),449,19)
 end
 if sheet==5 then btn(7,553,466,60,L('К здоровью','Health'),function() V.tab14=3 end)
 elseif sheet==2 or sheet==4 then
 btn(7,553,466,60,sheet==2 and L('Достаток семей','Household income') or L('К занятости','Employment'),function() V.tab14=sheet==2 and 4 or 2 end)
 elseif scope==1 then
 if sheet==3 then
 for n,k in ipairs({22,23}) do
 local count=amount(t,k)
 btn(7+(n-1)*233,553,233,60,place(k)..(count==0 and '  —' or '  >'),function()
 if count==0 then screen='places' else kind=k page=1 unit=1 screen=count==1 and 'object' or 'units' end end)
 end
 else btn(7,553,466,60,L('История населения','Population history'),go('trend')) end
 elseif scope==2 then btn(7,553,466,60,L('Поселения','Settlements'),go('list'))
 else btn(7,553,466,60,L('Страны','Countries'),go('countries')) end
 btn(7,631,156,69,L('Назад','Back'),go(V.statBack))
 if scope==1 then btn(163,631,155,69,L('Страна','Country'),function() V.scope=2 end)
 elseif t then btn(163,631,155,69,L('Поселение','Settlement'),function() V.scope=1 end)
 elseif c and c.d then btn(163,631,155,69,L('Страна','Country'),function() V.scope=2 end) end
 if scope~=3 then btn(318,631,155,69,L('Весь мир','World'),function() V.scope=3 end)
 elseif t then btn(318,631,155,69,L('Страна','Country'),function() V.scope=2 end) end
end

local function profilePage()
 local c=country(sel)
 V.flagTitle(c)
 info(0,L('Столица   ','Capital   ')..title(Cities[c.cap]))
 info(1,c.pop..L(' жителей   /   ',' residents   /   ')..c.area..L(' км²',' km²'))
 info(2,L('Славится   /   ','Known for   /   ')..focus(c))
 if civic then btn(8,197,464,62,L('Налоги   ','Taxes   ')..V.dollars(c.tax)..'   >',go('nationBudget')) else info(3,L('Доход сейчас   ','Income now   ')..c.inc..L('   /   пик   ','   /   peak   ')..c.high)
 box(16,244,438,14) ink(19,247,round(432*c.inc/c.high),8) end
 if civic then btn(8,264,464,65,L('Статистика населения','Population statistics'),V.statLink(2,'country'))
 else info(5,L('Заводов   ','Plants   ')..c.plants..L('   /   развитие   ','   /   industry   ')..c.ind..'/100') end
 tab(5,custom(c)..'   >',go('culture'))
 tab(6,L('К столице','Capital'),selecttile(Cities[c.cap].cells[1]))
 tab(7,L('Поселения','Settlements')..'   /   '..#c.ids,go('list'))
 tab(8,L('Мировая хроника','Timeline'),function() section=5 leaf=1 screen='index' end)
 tab(9,L('Все страны','All countries'),go('countries'))
 bottom(go('book'))
end
local function topic(k)
 return L({'Ресурсы','Страны','Города и деревни','Дороги','Хроника мира','Производство','Станции','Аэропорты','Заброшенные города','Спорные земли'},
 {'Resources','Countries','Settlements','Roads','World timeline','Production','Rail stations','Airports','Ghost towns','Border changes'})[k] end
local function eventName(e)
 return L({trade='Открытие рынков',drought='Великая засуха',jobs='Отъезд за работой',mine='Шахтёры уехали',war='Пограничная война',boom='Промышленный подъём',coal='Последняя смена',slump='Мировой обвал цен',flu='Пандемия',empty='Последняя семья'},
 {trade='Free trade',drought='Great drought',jobs='Job migration',mine='Mining exodus',war='Border war',boom='Industrial boom',coal='Last shift',slump='World price crash',flu='Pandemic',empty='Last family'})[e.k] end
local function openIndex(k)
 return function() V.siteN=nil section=k leaf=1 screen='index' end end
local function navigate(i,view)
 return function() sel=i center=i screen=view end end
local function pager(n)
 local m=max(1,fl((n+7)/8))
 if leaf>1 then btn(8,549,116,65,'<',function() leaf=leaf-1 end) end
 text(127,568,leaf..'   /   '..m,226,22,true)
 if leaf<m then btn(356,549,116,65,'>',function() leaf=leaf+1 end) end end
local function atlas()
 local t=city(sel) local c=country(sel)
 if screen=='book' then
 header(L('Энциклопедия','Encyclopedia'))
 btn(8,64,232,60,L('Обучение','Tutorial'),go('key')) btn(240,64,232,60,L('Слои карты','Map layers'),go('layers'))
 for k=1,10 do if k~=8 or V.year>=1910 then
 local x=8+(k-1)%2*232 local y=125+fl((k-1)/2)*96
 btn(x,y,232,91,'',openIndex(k))
 local stamp=({4,18,19,20,21,1,17,16,22,23})[k]
 badge(x+115,y+26,stamp,2)
 text(x+5,y+47,topic(k),222,22,true) end end
 if civic then btn(8,630,292,70,L('Статистика мира','World statistics'),V.statLink(3,'book'))
 btn(300,630,172,70,L('К карте','Map'),go('map')) else bottom(go('map')) end return end
 if screen=='culture' then
 header(custom(c))
 wrap(L({'Зимой семьи сходятся в общем доме и делят выручку артели поровну. На коньках крыш вырезают семейные знаки.',
 'Ремесло здесь наследуют вместе с клеймом. В день города ученики несут по улицам первую работу.',
 'Гостей принимают во внутреннем дворе. Глиняную чашу путника хранят до его возвращения.',
 'Воду для садов делят по звону колокола. На праздник урожая весь квартал ужинает на террасах.',
 'Семьи собираются у воды на весеннюю ярмарку. За общим столом выбирают старшего лодочника.',
 'Каждая мастерская хранит свой рецепт глазури. Раз в год горожане обмениваются чашами.'},
 {'In winter families gather to divide the cooperative income. Roof ridges carry family marks.',
 'Crafts pass down with makers’ marks. Apprentices parade their first work each year.',
 'Travellers dine in courtyards. Hosts keep their clay bowls until they return.',
 'Bells divide irrigation turns. Harvest dinners fill the terraces.',
 'Spring fairs bring families to the water to elect the senior boatman.',
 'Each school guards a glaze recipe. Once a year neighbours exchange bowls.'})[c.culture],78)
 info(5,L('Поля   ','Fields   ')..c.grain..L('   /   залежи   ','   /   deposits   ')..c.mines)
 info(6,L('Леса   ','Forest   ')..c.forest..L(' км²',' km²'))
 local names={} for n=1,nations do if c.adj[n] then names[#names+1]=title(Countries[n]) end end
 info(7,L('Соседи','Neighbours')) wrap(#names>0 and table.concat(names,', ') or '—',410)
 info(10,c.loss and L('Утрата территории   ','Territory lost   ')..c.loss or c.gain and L('Новая граница   ','Border change   ')..c.gain or L('Границы не менялись','Borders unchanged'))
 info(11,L('Пандемия   ','Pandemic   ')..(c.flu or '—'))
 bottom(go('country')) return end
 if screen=='trend' then
 header(title(t))
 local a={}
 local function add(y,p) a[#a+1]={y,p} end
 if t.ghost then add(t.year-1,t.peak) add(t.year+7,t.mid) add(t.year+16,t.late) add(t.year+25,0)
 elseif modern then
 if t.war then add(t.war-1,t.prewar) add(t.war,t.preflu) end
 add(c.flu-1,t.preflu) add(c.flu,t.pop) add(V.base,t.pop)
 else add(L('Пик','Peak'),t.peak) add(V.base,t.pop) end
 info(0,L('Жители по годам','Residents over time'))
 for n,v in ipairs(a) do local y=124+(n-1)*78
 text(17,y,v[1]..'    /    '..v[2],440,22)
 box(17,y+34,440,17) if v[2]>0 then ink(20,y+37,max(1,round(434*v[2]/a[1][2])),11) end end
 tab(9,L('История','History'),function() openHistory(sel) end) bottom(go('town')) return end
 if screen=='flights' then
 header(L('Аэропорт   /   ','Airport   /   ')..title(t))
 local here=city(hero)==t
 local list={}
 for _,u in ipairs(Cities) do if u.air and u~=t then list[#list+1]=u end end
 if #list==0 then info(1,L('Регулярных рейсов нет','No scheduled service')) end
 for k=1,min(12,#list) do local u=list[k]
 btn(8+(k-1)%2*232,80+fl((k-1)/2)*82,232,77,(here and L('1 д.  ','1 d  ') or '')..title(u),function()
 if here then V.journey(u.cells[1],8) else selecttile(u.cells[1])() end end) end
 if #list>0 and not here then info(12,L('Для полёта приди в город','Visit the city to fly')) end
 bottom(go('network')) return end
 if screen=='event' then
 local e=events[serial] local u=Cities[e.id]
 header(e.year..'   /   '..eventName(e))
 local s
 if civic and (e.k=='jobs' or e.k=='mine') then
 s=title(u)..L('. Последняя семья уехала в '..e.year..' году. ','. The last family left in '..e.year..'. ')..(e.k=='mine' and L('Уголь закончился в '..u.startFall..' году.','Coal ran out in '..u.startFall..'.') or L('Рабочие места исчезли.','The jobs disappeared.'))..L(' Переселенцев принял город ',' People moved to ')..title(Cities[u.dest])..'.'
 elseif civic and e.k=='war' then
 s=L('Город '..title(u)..' перешёл от государства «'..title(Countries[u.origin])..'» к государству «'..title(Countries[u.country])..'». ',title(u)..' changed hands from '..title(Countries[u.origin])..' to '..title(Countries[u.country])..'. ')..(u.reason=='battle' and L('Уцелевшие жители эвакуированы.','Survivors evacuated.') or L('Жители сохранили местные традиции.','Residents kept their traditions.'))
 elseif e.k=='war' then
 s=L(title(Countries[u.country])..' захватывает город '..title(u)..'. Прежняя страна — '..title(Countries[u.origin])..'. Граница проходит по окраине. Население сократилось с '..u.prewar..' до '..u.preflu..'.',title(Countries[u.country])..' took '..title(u)..' from '..title(Countries[u.origin])..'. Population fell from '..u.prewar..' to '..u.preflu..'.')
 elseif e.k=='boom' then s=L('Страны расширяют дорожную сеть. Там, где хватает руды и квалифицированных рабочих, строят металлургические предприятия. Через шесть лет открываются сборочные цеха.','Countries expand roads. Skilled industrial regions invest in metal works and open assembly lines six years later.')
 elseif e.k=='trade' then s=L('Страны отменили пошлины на зерно. Доходы выросли сильнее там, где больше земли занято полями.','Grain tariffs ended. Countries with more farmland gained the most income.')
 elseif e.k=='drought' then s=L('Сухое лето погубило урожай. Страны с большой долей полей потеряли больше доходов.','A dry summer ruined crops. Farming countries lost the most income.')
 elseif e.k=='slump' then s=L('На мировом рынке падают цены на сырьё. Чем больше в стране месторождений, тем сильнее сокращаются доходы на содержание дорог и зданий.','Raw material prices fall worldwide. Mining economies lose more income for maintenance.')
 elseif e.k=='flu' then
 local lost=e.lost or 0 if not civic then for _,v in ipairs(Cities) do if v.preflu then lost=lost+v.preflu-v.pop end end end
 s=L('Карантин остановил часть производств. Болезнь и отъезд семей сократили число жителей действующих поселений на '..lost..'. Особенно пострадали малые города.','Illness and migration reduced the population of active settlements by '..lost..'. Small towns suffered most.')
 else s=title(u)..L('. '..(e.k=='coal' and 'После '..u.span..' лет добычи истощился угольный пласт. Закрылись пять заводов.' or 'За 25 лет город потерял '..u.peak..' жителей. Остались пустые дома и дороги.'),e.k=='coal' and ' ran out of coal after '..u.span..' years. Five plants closed.' or ' lost '..u.peak..' residents over 25 years.') end
 wrap(s,90)
 if u then tab(6,title(u),navigate(u.cells[1],'town')) tab(7,L('Население','Population'),navigate(u.cells[1],'trend'))
 else for n=1,nations do local a=Countries[n]
 tab(n+3,title(a)..'   /   '..(civic and V.dollars(a.tax) or a.high..' > '..a.inc),navigate(Cities[a.cap].cells[1],'country')) end end
 bottom(go('index')) return end
 header(section==11 and resourceName(entry) or topic(section))
 local count=0
 local function row(label,fn,stamp)
 count=count+1
 if fl((count-1)/8)+1~=leaf then return end
 local y=68+(count-1)%8*57
 btn(stamp and 60 or 8,y,stamp and 412 or 464,56,label,fn)
 if type(stamp)=='table' then V.flag(stamp,9,y+15,46) elseif stamp then badge(29,y+28,stamp,3) end end
 if section==1 then
 local totals={}
 for i=1,total do if i%32==0 then V.pause(4) end for k=1,15 do if matches(i,k) then totals[k]=(totals[k] or 0)+1 end end end
 for k=1,15 do row(resourceName(k)..'   /   '..(totals[k] or 0),function() entry=k leaf=1 section=11 end,k) end
 elseif section==11 then
 for i=1,total do if i%32==0 then V.pause(4) end if matches(i,entry) and (not V.siteN or C[i]==V.siteN and (not not (dry[i] and ore[i]==entry))==V.spentOnly) then
 row('#'..i..'   '..title(country(i))..(dry[i] and ore[i]==entry and L('   истощено','   spent') or ''),selecttile(i),entry) end end
 elseif section==2 then for _,a in ipairs(Countries) do row(title(a)..'   /   '..(modern and focus(a) or a.pop),navigate(Cities[a.cap].cells[1],'country'),a) end
 elseif section==4 then for id,a in ipairs(roads) do if id%20==0 then V.pause(6) end local st=V.quality(id) row(roadname(id)..'   '..V.grade(V.roadGrade(id))..'   '..name(a[1])..' — '..name(a[2]),function() route=id screen='road' end) end
 elseif section==5 then for j,e in ipairs(events) do row(e.year..'   /   '..eventName(e),function() serial=j screen='event' end) end
 else
 for _,a in ipairs(Cities) do local i=a.cells[1]
 if section==3 or section==9 and a.ghost or section==10 and a.origin then row(title(a)..'   /   '..title(country(i))..'   /   '..a.pop,navigate(i,'town'))
 elseif section==6 and a.now>0 then row(title(a)..'   /   '..product(a,math.min(a.now,a.factory and 2 or 1)),navigate(i,'industry'))
 elseif section==7 and a.station and not a.ghost then row(title(a),navigate(a.stop,'network'),17)
 elseif section==8 and a.air then row(title(a)..'   /   '..title(country(i)),function() kind=14 unit=1 navigate(i,'object')() end,16) end end end
 if count==0 then info(3,not modern and L('Для новых событий создай мир 0.9','Create a 0.9 world for events') or L('В этом мире записей нет','No records in this world')) end
 pager(count)
 bottom(section==11 and openIndex(1) or go('book'))
end

-- The town directory and its linked records
V.pos=1 V.ask=1
function V.rating(t)
 return L({'врач','хозяйственник','инженер','сторонник порядка','эколог'},{'physician','public works manager','engineer','law and order advocate','environmentalist'})[t.style] end
function V.cityView(t)
 header(title(t))
 local a=t.ghost and (t.ruin and L('Руины с ','Ruins since ')..(t.empty+20) or L('Пустует с ','Empty since ')..t.empty) or L('Население   ','Population   ')..t.pop
 info(0,a..'   /   '..title(Countries[t.country]))
 if t.ghost then text(16,117,L('Последний мэр   ','Last mayor   ')..V.mayor(t),450,22)
 else
 btn(8,109,464,54,L('Безопасность ','Safety ')..t.d.safe..L('   Медицина ','   Health ')..t.d.care..L('   Чистота ','   Cleanliness ')..t.d.clean..'  / 10',V.statLink(1,'town',3)) end
 local labels=L({t.ghost and 'Архив мэра' or 'Поговорить с мэром','Летопись','Бюджет','Жизнь города','Здания','Службы','Производство','Население','Транспорт','Районы'},
 {t.ghost and 'Mayor archive' or 'Meet mayor','Chronicle','Budget','Living conditions','Buildings','Utilities','Production','Population','Transport','Districts'})
 local dest={'mayor','history','finance','life','places','services','industry','trend','network','districts'}
 for i=1,10 do btn(8+(i-1)%2*232,169+fl((i-1)/2)*77,232,75,labels[i],function()
 chapter=S[sel] V.pos=1 V.logpage=1 if i==8 and not t.ghost then V.statLink(1,'town')() else screen=i==2 and 'chronicle' or dest[i] end end) end
 btn(8,563,232,58,L('Частный бизнес','Private business'),go('business')) btn(240,563,232,58,title(Countries[t.country]),go('country'))
 bottom(go('detail'))
end
function V.flag(c,x,y,w)
 local h=fl(w*.6) local b=fl(h/3) local m=fl(w*.5) local v=fl(h*.5)
 cut(x,y,w,h)
 local a=c.flag
 if a==1 then ink(x,y,w,b) ink(x,y+h-b,w,b)
 elseif a==2 then ink(x,y,fl(w/3),h) ink(x+w-fl(w/3),y,fl(w/3),h)
 elseif a==3 then ink(x,y,w,h) cut(x,y+v-fl(b/3),w,fl(b*.7)) cut(x+fl(w*.28),y,fl(b*.7),h)
 elseif a==4 then for j=0,h-1 do ink(x,y+j,1+fl((h-abs(j*2-h))*0.85),1) end
 elseif a==5 then ink(x,y,m,v) ink(x+m,y+v,w-m,h-v)
 else for j=0,h-1 do ink(x,y+j,1+fl((w-2)*(h-j)/h),1) end end
 local r=fl(h*.27)
 for j=-r,r do
 local q=c.symbol==1 and r-abs(j) or c.symbol==2 and fl(math.sqrt(r*r-j*j)) or fl((j+r)/2)
 cut(x+m-q-2,y+v+j,2*q+5,1)
 if abs(j)<r-1 and q>0 then ink(x+m-q,y+v+j,2*q+1,1) end end
 box(x,y,w,h)
end
function V.flagTitle(c)
 text(14,10,title(c),349,30) V.flag(c,377,5,81)
 line(12,56,468,56) line(12,59,468,59)
end
function V.abandoned(since,start)
 if not since then return L('Работает','In use') end
 return L('С ','Since ')..since..'   /   '..start..L('/10 при закрытии','/10 at closure')
end
function V.bizName(t,k,u)
 if k==13 then return (u<=t.now and product(t,u) or L('Завод','Factory'))..' №'..u end
 if k==19 then
 local names=L({'Продукты','Булочная','Одежда','Хозтовары','Книги','Электроника','Обувь','Мебель'},{'Groceries','Bakery','Clothing','Home goods','Books','Electronics','Shoes','Furniture'})
 if V.year<1960 then names[6]=L('Галантерея','Haberdashery') end
 return names[u==1 and 1 or V.pickLocal(t,u+2500,#names)]..' №'..u end
 return place(k)..' №'..u
end
function V.businessView(t)
 local c=Countries[t.country]
 if screen=='business' then
 header(L('Частный бизнес','Private business'))
 info(0,title(t)..L('   /   Открыто ','   /   Open ')..t.firms)
 info(1,L('Выручка   ','Sales   ')..V.dollars(t.turnover))
 info(2,L('Налоги   ','Taxes   ')..V.dollars(t.tax))
 local j=0
 for _,k in ipairs(V.sectors) do local g=t.business[k] if g then
 local y=210+j*88 j=j+1
 btn(8,y,464,85,'',function() V.biz=k V.bp=1 screen='firms' end)
 text(21,y+10,(k==13 and L('Заводы','Factories') or L({'Магазины','Офисы','Торговые центры'},{'Shops','Offices','Shopping malls'})[k-18])..'    '..g.open..' / '..g.count,432,23)
 text(21,y+44,L('Налоги   ','Taxes   ')..V.dollars(g.tax),432,19) end end
 tab(9,L('Бюджет города','Local budget'),go('finance'))
 bottom(go('town')) return end
 local k=V.biz local g=t.business[k]
 if screen=='firms' then
 header(place(k)..'   /   '..title(t))
 local p=V.bp
 for u=1+(p-1)*7,min(p*7,g.count) do
 local _,tax,_,h,since=V.company(t,k,u)
 local y=68+(u-1)%7*68
 btn(8,y,464,67,'',function() V.bu=u screen='company' end)
 text(22,y+6,V.bizName(t,k,u),342,21)
 text(365,y+7,V.grade(h),90,21,true)
 text(22,y+34,since and ((h==0 and L('Руины с ','Ruins since ') or L('Закрыто с ','Closed since '))..(h==0 and since+20 or since)) or L('Налоги   ','Taxes   ')..V.dollars(tax),430,18)
 end
 if p>1 then btn(8,552,124,65,'<',function() V.bp=p-1 end) end
 text(135,571,p..' / '..math.ceil(g.count/7),210,21,true)
 if p*7<g.count then btn(348,552,124,65,'>',function() V.bp=p+1 end) end
 bottom(go('business')) return end
 local u=V.bu local sales,tax,cost,h,since,year,staff,start=V.company(t,k,u)
 header(V.bizName(t,k,u))
 info(0,title(t)..L('   /   Частное   /   ','   /   Private   /   ')..V.year)
 local _,jobs=V.staff(g,u)
 info(1,L('Постройка   ','Built   ')..year..L('   /   Штат   ','   /   Staff   ')..staff..' / '..jobs)
 info(2,V.grade(h)..'   /   '..(h==0 and L('Руины','Ruins') or since and L('Заброшено','Abandoned') or L('Работает','Open')))
 if since then info(3,V.abandoned(since,start)) else
 info(3,L('Собственник оплачивает содержание','Owner pays upkeep'))
 info(4,L('Налог с выручки   /   ','Sales tax   /   ')..V.year) end
 if since then info(4,(h==0 and L('Утрачено навсегда с ','Lost forever since ') or L('Станет руинами в ','Ruins in '))..(since+20)) end
 line(14,281,464,281)
 info(6,L('Выручка   ','Sales   ')..V.dollars(sales))
 info(7,L('Налог ','Tax ')..c.rate..'%    '..V.dollars(tax))
 info(8,L('Содержание владельцем   ','Private upkeep   ')..V.dollars(cost))
 info(9,L('Энергия   ','Power   ')..fl(cost/35)..L(' кВт·ч',' kWh')..L('   /   Вода ','   /   Water ')..fl(cost/145)..L(' м³',' m³'))
 info(10,L('Отходы   ','Waste   ')..fl(cost/24)..L(' кг',' kg'))
 if k==13 and u<=t.now then tab(9,L('Производство','Production'),function() unit=u screen='plant' end)
 else tab(9,L('На карте','Show on map'),selecttile(t.cells[(u-1)%#t.cells+1])) end
 bottom(go('firms'))
end
function V.finance(t,nation)
 local c=country(sel)
 if nation then V.flagTitle(c) else header(title(t)) end
 text(16,70,V.model(c)..'   /   '..V.year,450,22)
 local rows={}
 local function row(r,e,v) rows[#rows+1]={L(r,e),V.dollars(v)} end
 if nation then
 row('Выручка бизнеса','Business sales',c.turnover)
 row('Налоги '..c.rate..'%','Taxes '..c.rate..'%',c.tax)
 row('В казну поступило','Treasury receipts',c.central and c.tax or c.reserve)
 row('Из казны городам','Grants to towns',c.central and c.income or 0)
 row('Содержание дорог','Road upkeep',c.roadPaid)
 row('В казне осталось','Treasury balance',c.reserve-c.roadPaid)
 row('Бюджеты поселений','Local budgets',c.income)
 row('Затраты поселений','Local expenses',c.spend)

 row('Остаток в городах','Local balance',c.income-c.spend)
 else
 row('Налоги бизнеса '..c.rate..'%','Business tax '..c.rate..'%',t.tax)
 row('В казну '..(c.central and 100 or c.share)..'%','To treasury '..(c.central and 100 or c.share)..'%',t.sent)
 row('Из казны','Grant',t.grant)
 row('Бюджет города','Local budget',t.income)
 row('Содержание','Upkeep',t.spend-t.repairs)
 row('Ремонт','Repairs',t.repairs)
 row('Всего затрат','Total expenses',t.spend)
 row('Остаток','Balance',t.income-t.spend)
 row('Не хватает на здания','Unfunded upkeep',max(0,t.need-t.spend))
 end
 for j,r in ipairs(rows) do local y=110+(j-1)*48 line(14,y,465,y)
 text(16,y+9,r[1],225,20) text(244,y+9,r[2],220,20,true) end
 if nation then tab(9,L('Бюджеты поселений','Settlement budgets'),go('incomeList'))
 else btn(8,563,232,58,L('Частный бизнес','Private business'),go('business'))
 btn(240,563,232,58,L('Расходы города','Town expenses'),function() V.pos=1 screen='spending' end) end
 bottom(go(nation and 'country' or 'town'))
end

function V.fiscal(t)
 local rows={} local list=screen=='incomeList'
 if list then
 for _,id in ipairs(country(sel).ids) do local u=Cities[id]
 rows[#rows+1]={title(u),u.income,navigate(u.cells[1],'finance')} end
 else for k=1,23 do local a=t.services[k] if a then
 rows[#rows+1]={V.utility(t,k),a.cost,function() kind=k screen='department' end} end end end
 header(list and L('Доходы городов','Local revenues') or L('Содержание и ремонт','Upkeep and repairs'))
 for j=(V.pos-1)*8+1,min(V.pos*8,#rows) do local a=rows[j] tab((j-1)%8,a[1]..'   /   '..V.dollars(a[2]),a[3]) end
 if V.pos>1 then btn(8,539,170,60,'<',function() V.pos=V.pos-1 end) end
 if V.pos*8<#rows then btn(302,539,170,60,'>',function() V.pos=V.pos+1 end) end
 bottom(go(list and 'nationBudget' or 'finance'))
end
function V.serviceView(t)
 header(title(t))
 if screen=='services' then
 info(0,L('Городские службы','Public utilities'))
 for k=15,18 do local g=t.services[k]
 local st,h=V.condition(t,k,1)
 local y=133+(k-15)*116
 btn(8,y,464,106,'',function() kind=k unit=1 screen='object' end)
 text(23,y+11,V.utility(t,k),427,22)
 text(23,y+48,V.grade(h)..'   /   '..(st>=5 and (st==6 and L('Руины','Ruins') or L('Заброшено','Abandoned')) or V.dollars(g.cost)..L(' в год',' per year')),412,19)
 box(25,y+82,424,10) if h>0 then ink(27,y+84,round(420*h/10),6) end end
 bottom(go('town')) return end
 if t.ghost then info(1,L('Жителей нет. Все службы остановлены.','No residents. All utilities have stopped.'))
 tab(5,L('Архив служб','Utility archive'),go('services')) bottom(go('town')) return end
 btn(8,63,464,56,L('Оценки города  /  10','Town scores  /  10'),V.statLink(1,'life',3))
 local a={t.power,t.water,t.sewer,t.waste,t.med}
 for j,n in ipairs(a) do local y=126+(j-1)*52
 text(16,y,L({'Энергия','Чистая вода','Канализация','Вывоз мусора','Лечение'},{'Power','Clean water','Sewage','Waste pickup','Health care'})[j],170,20)
 box(188,y+6,195,15) if n>0 then ink(190,y+8,round(n*1.91),11) end
 text(390,y,n..'%',77,20,true) end
 text(16,391,L('Врачи   ','Doctors   ')..t.doctors..L('   /   риск инфекций   ','   /   infection risk   ')..t.risk..'/100',450,21)
 text(16,426,L('Случаев за год   ','Annual cases   ')..t.cases,450,21)
 local msg={}
 if t.power<60 then msg[#msg+1]=L('Отключения света мешают насосам.','Outages disrupt pumps.') end
 if t.water<65 or t.sewer<65 then msg[#msg+1]=L('Вода небезопасна.','Water is unsafe.') end
 if t.waste<65 then msg[#msg+1]=L('Мусор копится во дворах.','Waste piles up.') end
 if t.med<50 then msg[#msg+1]=L('Не хватает врачей.','Doctors are scarce.') end
 wrap(#msg>0 and table.concat(msg,' ') or L('Службы справляются с нагрузкой.','Services can meet local needs.'),465)
 tab(9,L('Городские службы','Utilities'),go('services')) bottom(go('town'))
end
function V.detailCost(t)
 if kind==13 then V.biz=13 V.bu=unit V.bp=math.ceil(unit/7) screen='company' V.businessView(t) return end
 local g=t.services[kind] local single=screen=='asset'
 header(V.utility(t,kind))
 local function portion(x)
 if not single then return x end
 if unit>g.open then return 0 end
 return fl(x/g.open)+(unit<=x%g.open and 1 or 0) end
 info(0,single and L('Объект №','Unit #')..unit or L('Работает   ','Open   ')..g.open..' / '..g.count)
 info(1,L('План   ','Target   ')..V.dollars((t.ghost or single and unit>g.open) and 0 or g.unit*(single and 1 or g.count)))
 if single then
 local state,h,since,initial=V.condition(t,kind,unit)
 info(10,V.grade(h)..'   /   '..V.abandoned(since,initial))
 if since then info(11,state==6 and L('Восстановление невозможно','Permanent ruins') or L('Руины с ','Ruins from ')..(since+20)) end end
 info(2,L('Содержание   ','Upkeep   ')..V.dollars(portion(g.cost)-portion(g.repair)))
 info(3,L('Ремонт   ','Repairs   ')..V.dollars(portion(g.repair)))
 info(4,L('Итого за год   ','Annual total   ')..V.dollars(portion(g.cost)))
 line(14,283,466,283)
 local m=single and (unit<=g.open and 1 or 0) or g.open
 info(6,L('Энергия   ','Power   ')..(g.kw or 0)*m..L(' кВт·ч',' kWh'))
 info(7,L('Вода   ','Water   ')..(g.m3 or 0)*m..L(' м³',' m³'))
 info(8,L('Отходы   ','Waste   ')..(g.kg or 0)*m..L(' кг',' kg'))
 if kind==15 then info(9,L('Источник   ','Source   ')..V.utility(t,15)) end
 if single then bottom(go(kind==13 and not t.ghost and 'plant' or 'object'))
 else tab(9,L('Объекты','Buildings'),go(kind>=15 and kind<=18 and 'services' or kind==13 and 'industry' or 'places'))
 bottom(go('spending')) end
end
function V.bio(t)
 local birth=t.birth local h=t.cells[1] local c=Countries[t.country]
 local src=Cities[c.cap]
 if V.pickLocal(t,23,3)>1 then src=t end
 local cityName=title(src)
 local family=V.pickLocal(t,24,100)
 local phase
 for _,e in ipairs(events) do if e.year<=birth and e.year>=birth-32 then phase=e.k end end
 local good=phase=='boom' or phase=='trade'
 local rich=family<=(good and 74 or phase and 14 or 42)
 local intro=L('Я родился в '..birth..' году. Мой родной город — '..cityName..'. ','I was born in '..birth..' in '..cityName..'. ')
 local childhood=good and L('Тогда открывались мастерские. ','Workshops were opening. ') or phase and L('Тогда работы было мало. ','Jobs were scarce. ') or L('Это были тихие годы. ','Those were quiet years. ')
 local parents=rich and L('У родителей был торговый дом. Денег хватало даже на частные уроки. ','My parents ran a trading house and could afford private lessons. ') or L('Отец брал ночные смены, а я после занятий разносил почту. ','My father worked nights. I delivered mail after school. ')
 local college=Cities[c.cap]
 for _,id in ipairs(c.ids) do V.pause(2) local a=Cities[id]
 if a.services[2] and (not a.empty or a.empty>birth+22) and V.yearBuilt(a,2,1)<=birth+18 then college=a break end end
 local study=college.services[2] and V.yearBuilt(college,2,1)<=birth+18 and L('университет','university') or L('ремесленную школу','trade school')
 return intro..childhood..parents..L('В '..(birth+22)..' году я окончил '..study..' в городе '..title(college)..'. С '..t.tenure..' года возглавляю город.','I graduated from '..study..' in '..title(college)..' in '..(birth+22)..'. I took office in '..t.tenure..'.')
end
function V.links(t)
 local a=V.connects(t)
 header(V.mayor(t))
 if screen=='relation' then
 local u=Cities[V.neighbour] local v=V.affinity(t,u)
 info(0,title(u)..'   /   '..title(Countries[u.country]))
 if u.ghost and (not t.empty or u.empty<t.empty) then
 wrap(L('Там теперь пусто. Дорога осталась, но встречать путников некому.','The road remains, but no one lives there now.'),144)
 else
 local s=L('Глава поселения — ','Their mayor is ')..V.mayor(u)..'. '
 s=s..(v>=65 and L('Мы доверяем друг другу. Если у меня встанут насосы, я первым делом позвоню туда.','We trust each other. I would call them first if our pumps failed.') or v<37 and L('Из-за старых споров о перевозках я требую все договорённости на бумаге.','Old freight disputes mean I want everything in writing.') or L('Мы ладим, пока речь идёт о дороге. В бюджетные дела друг друга не лезем.','We agree on roads and keep our budgets separate.'))
 wrap(s,138) info(8,L('Доверие   ','Trust   ')..v..'/100') end
 tab(9,L('Открыть город','Open town'),navigate(u.cells[1],'town')) bottom(go('links')) return end
 info(0,L('Прямые дороги','Direct road links'))
 for j=(V.pos-1)*7+1,min(V.pos*7,#a) do local u=a[j]
 tab(1+(j-1)%7,title(u)..'   /   '..(u.ghost and L('Архив','Archive') or V.mayor(u)),function() V.neighbour=u.originId screen='relation' end) end
 if #a==0 then info(3,L('Прямых связей нет','No direct links')) end
 if V.pos>1 then btn(8,540,160,62,'<',function() V.pos=V.pos-1 end) end
 if V.pos*7<#a then btn(312,540,160,62,'>',function() V.pos=V.pos+1 end) end
 bottom(go('mayor'))
end
function V.talk(t)
 header(V.mayor(t))
 local c=Countries[t.country]
 info(0,title(t)..'   /   '..V.rating(t))
 local qs=L({'Как вы выросли?','Чем живёт город?','Кому вы доверяете?','Что думаете о своей стране?','Куда уходят деньги?','Часто ли болеют жители?'},{'Where did you grow up?','What sustains the town?','Who do you trust?','How loyal are you?','Where does the money go?','How healthy is the town?'})
 if screen=='mayor' then
 text(16,123,t.ghost and L('Архив последнего главы','Last mayor archive') or L('На посту с ','In office since ')..t.tenure,444,21)
 for k,q in ipairs(qs) do btn(8,180+(k-1)*73,464,70,q,function() V.ask=k V.pos=1 screen=k==3 and 'links' or 'reply' end) end
 bottom(go('town')) return end
 text(16,125,qs[V.ask],446,22)
 local s
 if V.ask==1 then s=V.bio(t)
 elseif V.ask==4 then
 s=title(c)..'. '..(t.support>=65 and L('Я поддерживаю нашу страну. Вместе проще содержать дороги и больницы.','I back our country. Together we can maintain roads and hospitals.') or t.support<=35 and L('В столице плохо понимают наши нужды. Я бы оставлял больше налогов на местах.','The capital ignores us. I would keep more taxes locally.') or L('Я за сотрудничество, но городу нужен свой голос.','I favour cooperation, but our town needs its own voice.'))
 s=s..L(' Лояльность — ',' Loyalty: ')..t.support..'/100.'
 elseif t.ghost then
 s=L('Из последней описи. Здесь жили '..t.peak..' человек. Заводов — '..t.was..'. Главная продукция — '..lower(goods(t.archive))..'. В '..t.empty..' году город опустел.','Final census. Population '..t.peak..', plants '..t.was..'. Main output: '..goods(t.archive)..'. The town emptied in '..t.empty..'.')
 if V.ask==5 then s=L('Архив расходов не сохранился. С отъездом жителей городская казна закрыта.','The ledger is lost. The treasury closed when residents left.') end
 if V.ask==6 then s=L('В описи числятся больницы — '..amount(t,3)..'. Сегодня принимать пациентов некому.','The town had '..amount(t,3)..' hospitals. None are staffed today.') end
 elseif V.ask==2 then
 s=L('У нас '..t.pop..' жителей. ','We have '..t.pop..' residents. ')..(t.now>0 and L('Заводов — '..t.now..'. Мы выпускаем '..lower(product(t,1))..'.','We have '..t.now..' plants. Our main output is '..lower(product(t,1))..'.') or L('Заводов нет. Живём местными промыслами.','No factories. We live by local trades.'))
 if t.origin then s=s..L(' В '..t.war..' году граница сместилась. Мы сохранили прежнее имя города.','The border moved in '..t.war..'. We kept our name.') end
 elseif V.ask==5 then
 local k=({3,16,15,4,18})[t.style]
 s=L('Мой приоритет — ','My priority is ')..lower(V.utility(t,k))..'. '..L('За год на содержание и ремонт ушло ','Annual operating costs and repairs: ')..V.dollars(t.spend)..L('. Закрыто объектов — ','. Sites closed: ')..t.closed..'.'
 else s=L('Врачей у нас '..t.doctors..'. За год зарегистрировано '..t.cases..' случаев инфекций. ','We have '..t.doctors..' doctors and recorded '..t.cases..' cases this year. ')
 if t.med<50 then s=s..(t.services[2] and t.services[2].health<50 and L('Университет теряет преподавателей, больницам трудно найти выпускников. ','Our university is losing teachers. Clinics lack graduates. ') or L('Не хватает медиков на все смены. ','We cannot staff all shifts. ')) end
 if t.water<60 then s=s..L('Перебои с чистой водой усугубляют ситуацию.','Water cuts make things worse.') end end
 wrap(s,187) bottom(go('mayor'))
end
function V.logLabel(k)
 return L({war='Переход границы',jobs='Отъезд за работой',battle='Разрушен войной',mine='Шахта закрыта',arrivals='Переселение',flu='Пандемия',slump='Спад',boom='Подъём',first='Первая перепись',today='Сегодня',fall='Начало оттока',late='Последние жители'},
 {war='Border shift',jobs='Job migration',battle='War damage',mine='Mine closed',arrivals='New arrivals',flu='Pandemic',slump='Recession',boom='Boom',first='First count',today='Today',fall='Exodus',late='Last residents'})[k] end
function V.civicTrend(t)
 header(title(t))
 local rows={{1749,t.initial,'first'}}
 for _,a in ipairs(t.log) do if not t.ghost or a[1]<t.startFall then rows[#rows+1]=a end end
 if t.ghost then
 rows[#rows+1]={t.startFall,t.peak,'fall'}
 rows[#rows+1]={t.empty-1,fl(t.peak*.12),'late'}
 rows[#rows+1]={t.empty,0,t.reason}
 else if rows[#rows][1]<V.base then rows[#rows+1]={V.base,t.basePop,'today'} end
 if V.year>V.base then rows[#rows+1]={V.year,t.pop,'today'} end end
 local gap=min(77,fl(481/#rows))
 for j,a in ipairs(rows) do local y=75+(j-1)*gap
 text(16,y,a[1]..'    '..(a[1]==V.base and V.year>V.base and a[3]=='today' and L('Перепись','Census') or V.logLabel(a[3])),270,19)
 text(285,y,a[2],174,19,true)
 box(16,y+24,440,8) if a[2]>0 then ink(18,y+26,max(1,fl(a[2]*436/max(t.pop,t.maxpop))),4) end end
 tab(9,L('Летопись','Chronicle'),function() openHistory(sel) end) bottom(go('town'))
end
function V.localStory(t)
 local rows={}
 local function add(y,s) local k=#rows+1
 while k>1 and rows[k-1][1]>y do rows[k]=rows[k-1] k=k-1 end rows[k]={y,s} end
 add(t.founded,L('Основание   /   ','Founded   /   ')..title(Countries[t.origin or t.country]))
 local last=t.startFall or V.base
 local pool=L({'На площади открылась ярмарка','Наводнение смыло старый мост','Открылась первая пекарня','Мастера объединились в артель','Пожар уничтожил торговые ряды','Появилась бесплатная читальня','Жители восстановили ратушу','Почтовый тракт связал соседей','Засуха погубила сады','Открылась ночная школа','Заложили общественный парк','Мороз сорвал весенний сев'},
 {'First market fair','Flood destroyed an old bridge','The first bakery opened','Craft guild founded','Fire swept the market','Free reading room opened','Town hall rebuilt','Mail route established','Drought ruined orchards','Night school opened','Public park planted','Frost ruined spring crops'})
 local used={}
 for j=1,4 do local k=V.pickLocal(t,620+j,#pool)
 while used[k] do k=k%#pool+1 end used[k]=true
 add(t.founded+fl((last-t.founded-1)*(j*19+V.pickLocal(t,j+710,16))/100),pool[k]) end
 for _,a in ipairs(t.log) do if a[1]<last and a[3]~='war' then add(a[1],V.logLabel(a[3])..'   /   '..a[2]) end end
 if t.war then add(t.war,L('Новая власть   /   ','New rule   /   ')..title(Countries[t.country])) end
 if t.ghost then
 add(last,t.reason=='mine' and L('Иссяк уголь','Coal exhausted') or t.reason=='jobs' and L('Потеря рабочих мест','Jobs lost') or L('Начало эвакуации','Evacuation begins'))
 add(t.empty,L('Уехала последняя семья','Last household left'))
 if t.ruin then add(t.empty+20,L('Здания превратились в руины','Buildings fell into ruin')) end
 else
 if t.old then add(t.year,L('Исчерпан участок №','Site exhausted #')..t.old) end
 if t.now>0 then add(built(t,1),L('Начало выпуска   /   ','First output   /   ')..product(t,1)) end
 add(t.tenure,L('Избран ','Elected ')..V.mayor(t))
 if t.closed>0 then add(V.base,L('Экономия. Закрыто объектов   ','Budget closures   ')..t.closed) end end
 return rows end
function V.chronicle(t)
 header(title(t))
 local rows=V.localStory(t)
 local leafno=V.logpage or 1
 if leafno>fl((#rows+6)/7) then leafno=1 end
 for i=(leafno-1)*7+1,min(#rows,leafno*7) do local y=78+(i-1)%7*59
 local a=rows[i] line(81,y-2,81,y+57) ink(76,y+12,11,11)
 text(9,y+3,a[1],65,20,true) text(99,y+3,a[2],362,20) end
 if #rows>7 then
 btn(8,491,464,58,L('Дальше   ','Next   ')..leafno..' / '..fl((#rows+6)/7),function() V.logpage=leafno%fl((#rows+6)/7)+1 end) end
 btn(8,561,232,64,L('История','Story'),go('history'))
 btn(240,561,232,64,L('Город','Town'),navigate(t.cells[1],'town'))
 bottom(go('history'))
end
function V.civicArchive(t)
 local c=Countries[t.country]
 local a=L('В *'..t.founded..' году* на карте появился город *'..title(t)..'*.','The town of *'..title(t)..'* was founded in *'..t.founded..'*.')
 local b=L('Население перед оттоком — '..t.peak..'. Заводов — '..t.was..'. Продукция — *'..lower(goods(t.archive))..'*. Больниц — '..amount(t,3)..', школ — '..amount(t,1)..'.','Population '..t.peak..'. Plants '..t.was..'. Output: '..goods(t.archive)..'. Hospitals '..amount(t,3)..', schools '..amount(t,1)..'.')
 local m=t.reason=='mine' and L('В '..t.startFall..' году иссяк угольный пласт.','In '..t.startFall..' the coal seam ran out.') or t.reason=='jobs' and L('В '..t.startFall..' году предприятия лишились заказов. Рабочие уехали в поисках заработка.','In '..t.startFall..' orders dried up. Workers left to find jobs.') or L('Война разрушила жилые кварталы. Соседи приняли эвакуированных.','War destroyed the neighbourhoods. Neighbours took in evacuees.')
 local d=L('В *'..t.empty..' году* уехала последняя семья. Переселенцев принял город '..title(Cities[t.dest])..'. ','The last family left in *'..t.empty..'*. Refugees went to '..title(Cities[t.dest])..'. ')..(t.ruin and L('С '..(t.empty+20)..' года здесь только руины.','Only ruins remain since '..(t.empty+20)..'.') or L('Дома ещё стоят пустыми.','The houses stand empty.'))
 return {a,b,m,d},t.ghost>0 and t.ghost or t.cells[1] end
function V.scene()
 local t=city(sel)
 if screen=='population' then V.population()
 elseif screen=='town' or screen=='cityInfo' then V.cityView(t)
 elseif screen=='districts' then header(title(t)) for k,i in ipairs(t.cells) do tab(k,k..'   '..terrain(i)..'   /   '..P[i],selecttile(i)) end bottom(go('town'))
 elseif screen=='business' or screen=='firms' or screen=='company' then V.businessView(t)
 elseif screen=='mayor' or screen=='reply' then V.talk(t)
 elseif screen=='links' or screen=='relation' then V.links(t)
 elseif screen=='finance' or screen=='nationBudget' then V.pos=1 V.finance(t,screen=='nationBudget')
 elseif screen=='incomeList' or screen=='spending' then V.fiscal(t)
 elseif screen=='department' or screen=='asset' then V.detailCost(t)
 elseif screen=='services' or screen=='life' then V.serviceView(t)
 elseif screen=='chronicle' then V.chronicle(Cities[chapter])
 elseif screen=='trend' then V.civicTrend(t)
 else return false end return true end

function V.layers()
 header(L('Слои карты','Map layers'))
 local names=L({'Города и деревни','Дороги и мосты','Железные дороги','Ресурсы и недра','Ландшафт','Температура','Номера дорог'},{'Cities and villages','Roads and bridges','Railways','Resources and deposits','Landscape','Temperature','Road numbers'})
 for k,n in ipairs(names) do
 local y=76+(k-1)*67
 btn(8,y,464,64,'',function() V.on[k]=not V.on[k]
 if k==7 and V.on[k] then V.on[2]=true elseif k==2 and not V.on[k] then V.on[7]=false end end)
 box(28,y+17,29,29)
 if V.on[k] then ink(34,y+23,17,17) end
 text(77,y+16,n,380,23)
 end
 btn(8,558,230,65,L('По умолчанию','Reset'),function() V.on={true,true,true,false,true,false,false} end)
 btn(238,558,234,65,L('Скрыть всё','Hide all'),function() V.on={} end)
 btn(8,645,464,56,L('К карте','Show map'),function() screen=V.back or 'map' V.back=nil end)
end
function V.months()
 header(L('Календарь','Calendar')..'   /   '..V.stamp(0))
 local m=V.current()
 info(0,climate(sel)..'   /   '..temp(sel)..'   /   '..seasons()[season])
 for j,v in ipairs(V.calendar()) do
 local x=8+(j-1)%3*155 local y=133+fl((j-1)/3)*106
 btn(x,y,155,101,'',function() V.date(j) V.day=min(V.day,V.length(j,V.year)) Routes=distances(hero,boat) screen='map' end)
 text(x+3,y+14,v,149,22,true)
 local z=Z[sel]==3 and O[sel]>=55 and 4 or Z[sel]
 local h=V.heat(sel)-V.temps[z][m]+V.temps[z][j]
 V.weather(x+37,y+66,h<=0 and 1 or h<25 and 2 or 3)
 text(x+52,y+51,(h>0 and '+' or '')..h..' °C',95,21,true)
 if m==j then box(x+6,y+6,143,89) ink(x+25,y+87,105,4) end end
 text(8,579,L('Выберите месяц для пересчёта пути','Choose a month to update the route'),464,21,true)
 bottom()
end
function V.learn()
 local n=V.guide
 local titles=L({'Первые шаги','Поселения','Ландшафт','Вода и погода','Дороги','Металлы и уголь','Природные ресурсы','Метки ресурсов','Обзор мира'},
 {'First steps','Settlements','Landscape','Water and weather','Roads','Metals and coal','Natural resources','Resource markers','World overview'})
 header(titles[n]..'    '..n..' / '..#titles)
 local r=0
 local function row(a,b,c,d,art)
 local y=67+r*92 r=r+1
 line(9,y+89,470,y+89)
 if type(art)=='table' then glyph(sel,52,y+46,art) else art(52,y+46) end
 text(103,y+10,L(a,b),366,23)
 text(103,y+45,L(c,d),367,19)
 end
 local function label(s) return function(x,y) text(x-43,y-15,s,86,23,true) end end
 local function track(k)
 return function(x,y)
 if k==4 then for j=-3,3 do ink(x+j*10-2,y-2,5,5) end return end
 if k==5 then for j=-2,2 do ink(x+j*14-5,y,9,2) end return end
 for a=-1,1,2 do ink(x-32,y+5*a,65,2) end
 if k==3 then for j=-3,3 do ink(x+j*9,y-9,2,20) end
 elseif k==2 then ink(x-32,y-1,65,1) ink(x-32,y+2,65,1)
 else for j=-2,2 do ink(x+j*13-3,y,7,1) end end end end
 local function settlement(k,cap,air,ghost)
 return {town={class=k,cells={1},air=air,ghost=ghost},n=1,cap=cap} end
 if n==1 then
 row('Путешественник','Traveller','Здесь находится ваш герой','Your position on the map',{hero=true})
 row('Цель пути','Destination','Выберите гекс и «Маршрут»','Tap a hex and then Route',function(x,y) for j=-25,25 do local a=min(23,fl((26-abs(j))*1.7)) ink(x-a,y+j,2*a+1,1) end end)
 row('Маршрут','Route','Дорога выгоднее леса и гор','Roads are faster than woods and peaks',track(4))
 row('Граница стран','National border','Пунктир вдоль грани гекса','Dashes along the edge of a hex',track(5))
 row('Сдвинуть карту','Pan the map','Проведите пальцем по карте','Swipe across the local map',label('<  >'))
 row('Включить слой','Enable a layer','Вверху карты нажмите «Слои»','Tap Layers at the top of the map',function(x,y) box(x-14,y-14,29,29) ink(x-8,y-8,17,17) end)
 elseif n==2 then
 row('Деревня','Village','Небольшое поселение','Small settlement',settlement(1))
 row('Город','Town','В деталях нажмите название','Tap its name in Details',settlement(3))
 row('Столица','Capital','Флаг над центром города','Flag above the centre',settlement(3,true))
 if V.year>=1910 then row('Аэропорт','Airport','Самолёт у центра города','Plane beside the city centre',settlement(3,false,true)) end
 row('Пустой город','Ghost town','История хранится в архиве','Read the town archive',settlement(3,false,false,true))
 row('Номер района','District number','Точки под домами','Count the dots below buildings',{town={class=3,cells={1,2,3}},n=3})
 elseif n==3 then
 row('Горы','Mountains','Самый трудный путь по суше','Hardest land crossing',{r=3,b=5})
 row('Холмы','Hills','Иногда встречаются звери','Occasional wild animals',{r=2,b=3})
 row('Лес','Forest','Древесина, дичь и ягоды','Timber, game and berries',{b=1})
 row('Луг','Meadow','Открытая местность','Open grassland',{b=3})
 row('Поле','Fields','Урожай зависит от сезона','Harvests depend on the season',{b=2})
 row('Пески','Sand','Возможны залежи соли','May contain rock salt',{b=4})
 elseif n==4 then
 row('Океан','Ocean','Для перехода нужна лодка','A boat is required',{w=0})
 row('Озеро','Lake','Короткие волны на воде','Short waves on the surface',{w=1})
 row('Лёд на озере','Frozen lake','Можно перейти пешком','Cross on foot',{w=1,ice=true})
 for j=1,3 do row(({'Мороз','Умеренно','Жара'})[j],({'Freezing','Mild','Hot'})[j],({'0 °C и ниже','От +1 до +24 °C','От +25 °C'})[j],({'0 °C or below','+1 to +24 °C','+25 °C or hotter'})[j],function(x,y) V.weather(x,y,j) end) end
 elseif n==5 then
 row('Местная дорога','Local road','P — между сёлами, S — улица','P connects villages, S is a street',track(1))
 row('Магистраль','Highway','M — связь между городами','M connects towns',track(2))
 row('Железная дорога','Railway','Шпалы пересекают рельсы','Sleepers cross the rails',track(3))
 row('Река','River','Открытая вода требует лодки','Open water requires a boat',function(x,y) for a=-1,1,2 do for j=-32,31 do ink(x+j,y+a*3+fl(3*math.sin(j/10)),1,2) end end end)
 row('Мост','Bridge','Дорога пересекает реку','A road crosses a river',function(x,y) track(1)(x,y) for a=-1,1,2 do ink(x+a*3,y-22,2,45) end for j=-2,2 do ink(x+j*4,y-6,1,14) end end)
 row('Станция','Rail station','Поезда и рейсы в транспорте','Check Transport for trains',function(x,y) badge(x,y,17,3) end)
 elseif n==9 then
 row('Герой','Traveller','Чёрная метка вашего положения','Solid mark at your location',function(x,y) ink(x-7,y-9,14,18) end)
 row('Выбор','Selection','Рамка вокруг выбранной клетки','Frame around the selected tile',function(x,y) box(x-12,y-12,24,24) end)
 row('Столица','Capital','Город в квадратной рамке','Town inside a square',function(x,y) box(x-8,y-8,16,16) ink(x-2,y-2,6,6) end)
 row('Ресурс','Resource','Малая рамка на клетке','Small outline on the tile',function(x,y) box(x-5,y-5,10,10) end)
 row('Холод, тепло, жара','Cold, mild, hot','Упрощённые знаки температуры','Compact temperature marks',function(x,y) line(x-26,y-4,x-18,y+4) line(x-26,y+4,x-18,y-4) ink(x-5,y,10,2) ink(x+18,y-4,8,8) end)
 row('Номер дороги','Route number','Включается в слоях крупного плана','Enable on the local map in Layers',label('M-1'))
 else
 for k=1+(n-6)*6,min(15,(n-5)*6) do
 local a=resourceName(k)
 row(a,a,abbr(k)..'   /   '..(k<=8 and 'Недра' or 'Ресурс'),abbr(k)..'   /   Resource',function(x,y) badge(x,y,k,3) end) end
 if n==8 then
 row('Вторая залежь','Second deposit','На гексе несколько ресурсов','Multiple deposits in this hex',label('+'))
 row('Истощено','Depleted','Основная залежь иссякла','Main deposit exhausted',function(x,y) badge(x,y,3,2) line(x-16,y+16,x+16,y-16) end)
 row('Снег','Snow','Звёздочка на холодной земле','Small star on frozen ground',function(x,y) ink(x-5,y,11,1) ink(x,y-5,1,11) ink(x-2,y-2,5,5) end)
 end end
 btn(8,636,113,65,'<',function() V.guide=(n-2)%#titles+1 end)
 btn(121,636,238,65,L('Энциклопедия','Encyclopedia'),go('book'))
 btn(359,636,113,65,'>',function() V.guide=n%#titles+1 end)
end

function V.changeMode(k)
 V.pickMode(k) Routes=distances(hero,boat)
end
function V.brief(i)
 local c=V.total[i]
 if not c then return V.car and L('Нет проезда','No car access') or L('Нужна лодка','Boat required') end
 return Routes[i]..L(' ш.   ',' steps   ')..c..L(' оч.   ',' pts   ')..V.days(c)..L(' д.',' d')
end
function V.explain(a,b)
 local id=road(a,b)
 if id and V.quality(id)~=6 then return roadname(id)..'  /  '..V.conditionName(id) end
 local c=crossing(a,b)
 if c==2 then return L('Лодка','Boat') elseif c==3 then return L('Переход по льду','Ice crossing') end
 return terrain(b)..(B[b]==1 and L(' + лес',' + forest') or '')
end
function V.trip()
 if screen=='rates' then
 header(L('Цена шага','Step cost'))
 local rows=L({'Дорога','Хорошая','Ремонт','Износ','Разрушена','Заброшена','Руины'},{'Road','Good','Repairs','Worn','Damaged','Abandoned','Ruins'})
 for i,s in ipairs(rows) do
 local y=74+(i-1)*47
 text(16,y,s,217,21)
 text(234,y,i==1 and L('Пешком','Walk') or V.walk[i-1],100,21,true)
 text(342,y,i==1 and V.vehicle() or V.costRoad(i-1) or '—',120,21,true)
 line(14,y+36,465,y+36) end
 info(7,L('Равнина 8    Холмы 15    Горы 28','Plain 8    Hills 15    Mountains 28'))
 info(8,L('Лес добавляет 7 вне дорог','Forest adds 7 off road'))
 info(9,L('Лёд 12    Лодка 10','Ice 12    Boat 10'))
 info(10,V.daily..L(' очков за день, округляем вверх',' points per day, rounded up'))
 info(11,L('Транспорт едет только по дорогам','Vehicles can only use roads'))
 info(12,L('Условия фиксируются на старте','Conditions fixed at departure'))
 bottom(go('trip')) return end
 header(L('Маршрут','Route')..'    #'..hero..'  →  #'..sel)
 for k,s in ipairs(V.modes()) do
 local x=7+(k-1)*155
 btn(x,68,155,57,s,function() V.changeMode(k) end)
 if V.mode()==k then ink(x+13,115,129,5) end end
 local c=V.total[sel]
 if not c or hero==sel then
 text(14,160,hero==sel and L('Вы на месте','You are here') or L('Путь недоступен','Route unavailable'),450,27)
 local s=hero==sel and L('Выберите другой гекс на карте.','Select another tile on the map.') or V.car and L('Нужна непрерывная цепочка дорог. По заброшенной дороге можно пройти пешком.','Vehicles require connected roads. Abandoned roads are passable on foot.') or L('Попробуйте режим «С лодкой» для открытой воды.','Choose With boat to cross open water.')
 wrap(s,226)
 info(9,V.stamp(0)..L('   /   Дней в пути — ','   /   Days travelled — ')..(V.person and V.person.travel or V.elapsed))
 tab(9,L('Цена шага','Step cost'),go('rates')) bottom() return end
 local days=V.days(c)
 local summaries=L({'Шагов','Сложность','Дней в пути'},{'Steps','Difficulty','Travel days'})
 for k,v in ipairs({Routes[sel],c,days}) do
 local x=8+(k-1)*155
 text(x,136,summaries[k],154,19,true)
 text(x,160,v,154,31,true)
 if k>1 then line(x,138,x,196) end end
 text(10,202,V.stamp(0)..'   →   '..V.stamp(days),460,23,true)
 line(12,242,467,242)
 local path={} local u=sel
 for j=Routes[sel],1,-1 do path[j]=u u=parents[u] end
 local pages=fl((#path+5)/6)
 V.sheet=clamp(V.sheet,1,pages)
 text(15,250,L('Гекс','Hex'),76,18)
 text(98,250,L('Переход','Crossing'),211,18)
 text(311,250,L('Цена','Cost'),73,18,true)
 text(383,250,L('Итого','Total'),85,18,true)
 for k=1,6 do local j=(V.sheet-1)*6+k local b=path[j]
 if b then local y=279+(k-1)*43
 local a=parents[b]
 text(15,y,'#'..b,80,20)
 text(98,y,V.explain(a,b),211,20)
 text(311,y,'+'..(V.total[b]-V.total[a]),73,20,true)
 text(383,y,V.total[b],85,20,true)
 line(12,y+34,467,y+34) end end
 if V.sheet>1 then btn(6,541,93,65,'<',function() V.sheet=V.sheet-1 end) end
 btn(100,541,280,65,L('Цена шага','Step cost')..'    '..V.sheet..' / '..pages,go('rates'))
 if V.sheet<pages then btn(381,541,93,65,'>',function() V.sheet=V.sheet+1 end) end
 btn(6,628,160,72,L('К карте','Map'),go('map'))
 btn(166,628,308,72,L('В путь','Travel')..'   /   '..days..L(' д.',' d'),move)
end


-- Touch interface for 480 x 800 monochrome screens
V.page=1 V.filter=1
function V.hit(x,y,w,h,fn)
 hits[#hits+1]={x,y,w,h,fn}
end
function V.card(x,y,w,h,fn)
 line(x+5,y,x+w-5,y) line(x+5,y+h,x+w-5,y+h)
 for _,a in ipairs({x,x+w}) do
 local d=a==x and 5 or -5
 line(a,y+5,a,y+h-5) line(a,y+5,a+d,y) line(a,y+h-5,a+d,y+h) end
 if fn then V.hit(x,y,w,h,fn) end
end
function V.bold(x,y,s,w,n,mid)
 text(x,y,s,w,n,mid) text(x+1,y,s,w,n,mid)
end
function V.num(n) return V.dollars(n):sub(2) end
function V.money(n)
 local a=abs(n) local k=a>=1e9 and 1e9 or a>=1e6 and 1e6 or a>=1e3 and 1e3 or 1
 return '$'..round(n*10.0/k)/10 ..(k==1e9 and L(' млрд','B') or k==1e6 and L(' млн','M') or k==1e3 and L(' тыс.','K') or '') end
function V.pct(a,b) return b==0 and '—' or round(a*100.0/b)..'%' end
function V.section(k)
 return function() V.page=1 V.filter=1 screen=k end end
function V.top(map)
 cut(0,0,480,78)
 V.bold(12,5,L('Life17 / Семнадцать','Life17 / Seventeen'),317,23)
 local ok,b=pcall(function() return ctx.device:battery().percent end)
 b=ok and tonumber(b) or nil
 box(367,11,31,15) ink(399,15,3,7)
 if b then ink(370,14,max(1,fl(25*b/100)),9) end
 text(407,5,b and b..'%' or '—',66,20,true)
 line(0,35,479,35) line(0,77,479,77) line(63,36,63,77)
 for i=0,2 do ink(17,46+i*9,30,4) end
 V.hit(0,32,65,47,go('menu'))
 V.weather(94,56,season==4 and 1 or season==2 and 3 or 2)
 V.bold(119,43,seasons()[season]..', '..V.stamp(0),map and 224 or 345,23)
 V.hit(68,36,270,43,go('season'))
 if map then
 for k=1,2 do local x=288+k*63
 V.card(x,38,58,36,k==1 and go('layers') or function() V.journey(hero,9) end)
 if k==1 then for j=0,2 do ink(x+13,46+j*8,31,2) ink(x+16+j%2*16,44+j*8,6,6) end
 else text(x,43,'+1',58,21,true) end end end
end
V.symbols={
 {0x082,0x1c6,0x32a,0x212,0x612,0x492,0x492,0x492,0x492,0x52e,0x638},
 {0x0f8,0x306,0x252,0x451,0x451,0x7ff,0x451,0x451,0x252,0x306,0x0f8},
 {0x070,0x088,0x104,0x104,0x088,0x070,0x18c,0x202,0x401,0x401,0x7ff},
 {0x020,0x0d8,0x306,0x401,0x603,0x52d,0x471,0x421,0x326,0x0f8,0x020},
 {0x3fc,0x402,0x702,0x102,0x17a,0x102,0x17a,0x102,0x1ff,0x102,0x0fc},
 {0x020,0x070,0x050,0x0f8,0x5fd,0x777,0x555,0x777,0x471,0x451,0x7df},
 {0x1ff,0x301,0x401,0x4ff,0x408,0x408,0x408,0x400,0x400,0x400,0x400},
 {0x070,0x1fc,0x386,0x7fc,0x7ec,0x3a6,0x32c,0x1fc,0x0f8,0x3de,0x7ff}}
function V.symbol(x,y,k,s,inv)
 local dot=inv and cut or ink
 for a,bits in ipairs(V.symbols[k]) do
 local run
 for m=10,-1,-1 do
 if m>=0 and fl(bits/2^m)%2==1 then run=run or m
 elseif run then dot(x+(5-run)*s,y+(a-6)*s,(run-m)*s,s) run=nil end end end
end
function V.dock()
 local tabs=L({'Карта','Мир','Герой','Ресурсы','Хроника'},{'Map','World','Hero','Goods','History'})
 local target={'map','country','hero','goods','news'}
 cut(0,704,480,96) line(0,705,479,705)
 for i,v in ipairs(tabs) do
 local x=(i-1)*96 local active=screen==target[i] or screen=='world' and i==1
 local fn=V.section(target[i])
 V.hit(x,706,95,93,function()
 if i==2 and C[sel]==0 then sel=Cities[Countries[1].cap].cells[1] end
 if i==4 then V.stock() end
 fn() end)
 if active then ink(x+2,707,92,51) end
 V.symbol(x+46,730,i,3,active)
 text(x+2,764,v,92,20,true)
 line(x,706,x,799) end
end
function V.tabs(labels,actions)
 for i,v in ipairs(labels) do local w=fl(462/#labels) local x=9+(i-1)*w
 box(x,160,w,41) text(x+3,166,v,w-6,19,true)
 if i==V.filter then ink(x,196,w,6) end
 V.hit(x,157,w,48,actions and actions[i] or function() V.filter=i V.page=1 end) end
end
function V.head(k,label,sub,step)
 V.top()
 V.card(10,94,45,47,go('map')) text(11,101,'<',44,26,true)
 if k==7 then V.flag(country(sel),70,100,56) else V.symbol(91,113,k,4) end
 V.bold(132,84,label,221,28) text(132,120,sub,222,19)
 for a=1,2 do local x=307+a*55
 V.card(x,94,48,47,function() step(a*2-3) end)
 text(x,101,a==1 and '<' or '>',48,26,true) end
end
function V.mapPage()
 local big=screen=='world'
 showmap(big)
 if not big and V.on[1] then
 local used={}
 for _,pt in ipairs(tiles) do
 local x,y,i=pt[1],pt[2],pt[3]
 if S[i] and N[i]==1 and y>=118 and y<=534 then
 x=clamp(x-53,5,361) y=y+17
 local good=true
 for _,p in ipairs(used) do if abs(x-p[1])<112 and abs(y-p[2])<30 then good=false end end
 if good and not (x>305 and y>384) then
 used[#used+1]={x,y} cut(x,y,109,27) V.card(x,y,108,26)
 V.bold(x+3,y+2,title(city(i)),102,17,true)
 V.hit(x,y,109,27,function() sel=i end) end end end end
 V.top(true)
 if not big and C[center]~=0 then
 cut(9,85,158,39) V.card(9,85,157,38,go('countries'))
 V.bold(13,90,title(country(center)),148,22,true) end
 for i,fn in ipairs({go('map'),go('world'),selecttile(hero)}) do
 local y=373+49*i cut(424,y,50,46) V.card(424,y,49,45,fn)
 if i==3 then box(438,y+12,21,21) ink(445,y+19,7,7) else text(425,y+4,i==1 and '+' or '−',48,29,true) end end
 cut(0,574,480,132)
 local t=city(sel)
 V.card(7,580,465,116)
 if t then V.symbol(42,620,6,4) else badge(42,625,resourceId(sel) or 11,4) end
 V.bold(80,588,t and title(t) or name(sel),224,26)
 text(80,622,(t and (t.ghost and L('Руины','Ruins') or t.class==1 and L('Деревня','Village') or L('Город','City'))..', '..title(country(sel)) or temp(sel)..'   # '..sel),224,19)
 text(18,659,t and L('Население  ','Residents  ')..V.num(t.pop) or resource(sel).short,282,21)
 btn(305,584,163,53,L('Детали   >','Details   >'),go(t and civic and 'town' or 'detail'))
 btn(305,638,163,53,sel==hero and L('Герой   >','Hero   >') or L('Перейти   >','Travel   >'),sel==hero and V.section('hero') or function() V.sheet=1 screen='trip' end)
 V.hit(7,582,290,110,go('detail'))
end
function V.bar(y,label,value)
 text(23,y,label,176,20)
 for j=1,10 do local x=188+j*20 if j<=value then ink(x,y+6,16,13) else box(x,y+6,16,13) end end
 text(409,y,value..'/10',51,18,true)
end
function V.over(nat)
 local t=city(sel) local c=country(sel)
 local model=nat and c or t local d=model.d
 local function cycle(delta)
 local id=((nat and C[sel] or S[sel])-1+delta)%(nat and nations or #Cities)+1
 sel=Cities[nat and Countries[id].cap or id].cells[1] center=sel end
 V.head(nat and 7 or 6,title(model),nat and L('Государство','Country') or title(c),cycle)
 V.filter=1
 local pop=V.statLink(nat and 2 or 1,screen)
 local fin=go(nat and 'nationBudget' or 'finance')
 V.tabs(L({'Обзор','Экономика','Население',nat and 'Регионы' or 'Здания'},{'Overview','Economy','People',nat and 'Towns' or 'Buildings'}),{go(screen),fin,pop,go(nat and 'list' or 'places')})
 V.card(9,215,462,134,pop)
 V.symbol(32,237,3,2)
 V.bold(58,226,L('Население   ','Population   ')..V.num(d.pop),389,24)
 for i,v in ipairs({d.kids,d.adults,d.old}) do
 local y=231+i*28
 text(22,y,L({'Дети','Взрослые','Пенсионеры'},{'Children','Adults','Seniors'})[i],131,18)
 text(155,y,V.num(v)..'  ('..V.pct(v,d.pop)..')',174,18) end
 line(325,257,325,340)
 text(331,258,L('За год','Annual'),133,17,true)
 text(331,285,'+ '..V.num(d.births),133,18,true)
 text(331,312,'− '..V.num(d.deaths),133,18,true)
 if nat then
 V.card(9,359,462,139,fin)
 V.bold(23,367,L('Экономика за год','Annual economy'),420,23)
 for i,k in ipairs(L({'Доход городов','Расходы городов','Остаток казны'},{'Local income','Local spending','Treasury balance'})) do
 local y=374+i*29 text(22,y,k,230,20)
 text(258,y,V.money(({c.income,c.spend,c.reserve-c.roadPaid})[i]),195,20) end
 local top={}
 for _,id in ipairs(c.ids) do local a=Cities[id] for i=1,3 do if not top[i] or top[i].pop<a.pop then table.insert(top,i,a) break end end end
 V.card(9,510,462,133)
 V.bold(22,515,L('Крупнейшие города','Largest settlements'),430,22)
 for i=1,min(3,#top) do local a=top[i] local y=519+i*31
 text(22,y,title(a),161,19) text(187,y,V.num(a.pop),124,18)
 box(315,y+6,136,13) ink(316,y+7,max(1,fl(134.0*a.pop/max(top[1].pop,1))),11)
 V.hit(10,y,454,30,navigate(a.cells[1],'town')) end
 btn(7,648,231,52,L('Все страны','Countries'),go('countries'))
 btn(240,648,232,52,L('О стране   >','Profile   >'),go('nationInfo'))
 else
 V.card(9,359,462,182,go(t.ghost and 'trend' or 'life'))
 V.bold(22,368,t.ghost and L('Город покинут','Abandoned') or L('Качество жизни','Quality of life'),430,24)
 if t.ghost then text(25,425,L('Последние жители уехали в ','Abandoned in ')..t.empty,430,21)
 text(25,475,L('Население на пике   ','Peak population   ')..V.num(t.peak),426,20)
 else
 for i,v in ipairs({d.safe,d.care,d.clean,round((d.safe+d.care+d.clean)/3)}) do V.bar(370+34*i,L({'Безопасность','Медицина','Чистота','Комфорт'},{'Safety','Health','Cleanliness','Comfort'})[i],v) end end
 for i,v in ipairs({V.money(t.income),V.pct(d.work,d.adults),t.now}) do local x=9+(i-1)*156
 V.card(x,551,149,84,({fin,pop,go('industry')})[i])
 text(x+4,560,L({'Бюджет','Занятость','Заводы'},{'Budget','Employed','Plants'})[i],141,18,true)
 V.bold(x+3,590,v,143,23,true) end
 btn(7,642,225,56,L('Государство','Country'),go('country'))
 btn(233,642,239,56,L('О городе   >','Town hall   >'),go('cityInfo')) end
end
function V.traveller()
 local p=V.person local home=Cities[p.home]
 local days=p.travel
 V.head(3,L('Герой','Hero'),V.modes()[V.mode()],function(delta) V.filter=1+(V.filter-1+delta)%4 end)
 V.tabs(L({'Профиль','Навыки','Инвентарь','Задачи'},{'Profile','Skills','Inventory','Tasks'}))
 V.card(10,217,460,147,selecttile(hero))
 V.portrait(24,218)
 V.bold(157,231,p.name,300,26)
 text(157,270,L('Возраст   ','Age   ')..V.age(p),290,21)
 text(157,299,L('Картограф','Cartographer')..'   /   '..V.daily..L(' оч.',' pts'),290,21)
 text(157,328,name(hero),300,20)
 local a=city(hero)
 if V.filter==1 then
 V.card(10,381,460,146,go('bio'))
 V.bold(22,390,L('Биография    >','Biography    >'),410,22)
 text(22,430,V.birthYear(p)..'    /    '..title(home),429,20)
 text(22,462,L('Старт   ','Start   ')..name(p.start),429,20)
 text(22,494,L('В пути, дней   ','Days on the road   ')..days,429,20)
 btn(8,543,464,65,L('Путевой дневник','Travel journal')..'   /   '..#V.logbook,function() V.page=1 V.filter=5 screen='news' end)
 elseif V.filter==2 then
 for i,k in ipairs(V.attributes()) do V.bar(340+i*51,k,p[i]) end
 text(10,554,L('За день   /   пешком ','Daily   /   walking ')..V.range(p,false)..L('   /   транспорт ','   /   driving ')..V.range(p,true),460,19,true)
 text(10,589,L('Ориентация помогает в обоих режимах','Navigation helps in both modes'),460,18,true)
 elseif V.filter==3 then
 for i,n in ipairs(V.modes()) do btn(10,315+69*i,460,65,(i==V.mode() and '+   ' or '')..n,function() V.changeMode(i) end) end
 else
 local dest=Cities[Countries[1+(seed+1)%nations].cap]
 V.bold(20,389,L('Экспедиция в столицу','Capital expedition'),434,22)
 btn(9,433,462,72,title(dest)..'    '..(a==dest and L('На месте','Arrived') or V.brief(dest.cells[1])),selecttile(dest.cells[1]))
 text(20,548,L('Провести в пути 30 дней','Travel for 30 days')..'   '..min(days,30)..' / 30',436,21) end
 btn(8,631,230,63,L('К герою','Locate'),selecttile(hero))
 btn(240,631,231,63,L('Маршрут','Route'),function() V.sheet=1 screen='trip' end)
end
function V.stock()
 local n=C[sel]~=0 and C[sel] or 1
 local z={n=n,sites={},spent={},prod={},buyers={}}
 V.stocks=z
 for i=1,total do
 if i%16==0 then V.pause(10) end
 if C[i]==n then
 for k=1,15 do if matches(i,k) then
 local tab=dry[i] and ore[i]==k and z.spent or z.sites
 tab[k]=(tab[k] or 0)+1 end end end end
 for _,id in ipairs(Countries[n].ids) do local t=Cities[id]
 for j,v in ipairs(t.items) do z.prod[v]=(z.prod[v] or 0)+1
 if t.from[j] then z.buyers[#z.buyers+1]={t,j} end end end
end
function V.rows(rows,limit)
 local pages=max(1,fl((#rows+limit-1)/limit))
 V.page=clamp(V.page,1,pages)
 if #rows==0 then text(15,365,L('Записей пока нет','No entries yet'),450,22,true) end
 for i=1,limit do local r=rows[(V.page-1)*limit+i]
 if r then local h=fl(410/limit) local y=222+(i-1)*h
 V.card(10,y,460,h-6,r[4])
 badge(42,y+fl(h/2)-3,r[1],3)
 if limit==5 then V.bold(77,y+8,r[2],370,20) text(77,y+40,r[3],370,18)
 else text(76,y+11,r[2],238,20) V.bold(313,y+11,r[3],148,19,true) end end end
 if V.page>1 then btn(9,639,114,56,'<',function() V.page=V.page-1 end) end
 text(135,651,V.page..' / '..pages,210,22,true)
 if V.page<pages then btn(357,639,114,56,'>',function() V.page=V.page+1 end) end
end
function V.market()
 local z=V.stocks
 V.head(4,L('Ресурсы','Resources'),title(Countries[z.n]),function(step)
 sel=Cities[Countries[(z.n-1+step)%nations+1].cap].cells[1] V.stock() V.page=1 end)
 V.tabs(L({'Источники','Выпуск','Иссякли','Поставки'},{'Sites','Products','Spent','Supply'}))
 local rows={}
 if V.filter==2 then
 for j=1,33 do if z.prod[j] then
 rows[#rows+1]={1,goods(j),z.prod[j]..L(' зав.',' plants'),function()
 for _,id in ipairs(Countries[z.n].ids) do local t=Cities[id]
 for i,k in ipairs(t.items) do if k==j then sel=t.cells[1] unit=i screen='plant' return end end end end} end end
 elseif V.filter==4 then
 for _,p in ipairs(z.buyers) do local t,i=p[1],p[2]
 rows[#rows+1]={resourceId(t.from[i]) or 1,title(t),goods(t.items[i]),navigate(t.cells[1],'industry')} end
 else
 local tab=V.filter==1 and z.sites or z.spent
 for j=1,15 do if tab[j] then rows[#rows+1]={j,resourceName(j),tab[j]..L(' гекс.',' hex'),function()
 entry=j section=11 leaf=1 screen='index' V.siteN=z.n V.spentOnly=V.filter==3 end} end end end
 V.rows(rows,8)
end
function V.historyPage()
 local f=V.filter
 V.head(5,L('Хроника','Chronicle'),L('События мира','World events'),function(d) V.page=1 V.filter=(f-1+d)%5+1 end)
 V.tabs(L({'Все','Города','Рынок','События','Герой'},{'All','Towns','Market','Events','Hero'}))
 local rows={}
 if f==1 or f==5 then
 for i=#V.logbook,(f==1 and max(1,#V.logbook-2) or 1),-1 do rows[#rows+1]=V.journalRow(i) end
 if f==5 and #rows==0 then rows[1]={19,L('Дневник пока пуст','Empty journal'),L('Выберите маршрут на карте','Choose a route on the map'),selecttile(hero)} end end
 for j=#events,1,-1 do local e=events[j]
 local econ=e.k=='trade' or e.k=='boom' or e.k=='slump' or e.k=='drought'
 if f==1 or f==2 and e.id or f==3 and econ or f==4 then
 local t=e.id and Cities[e.id]
 rows[#rows+1]={t and 19 or econ and 1 or 21,e.year..'    '..eventName(e),t and title(t) or L('Мировое событие','Global event'),function() section=5 leaf=1 serial=j screen='event' end} end end
 if f==2 or f==1 then
 for id,a in ipairs(Cities) do rows[#rows+1]={19,a.founded..'    '..title(a),L('Основание поселения','Settlement founded'),function() chapter=id sel=a.cells[1] V.logpage=1 screen='chronicle' end} end
 table.sort(rows,function(a,b) return (a[2]:sub(3,3)=="." and V.year or tonumber(a[2]:sub(1,4)) or V.year)>(b[2]:sub(3,3)=="." and V.year or tonumber(b[2]:sub(1,4)) or V.year) end) end
 V.rows(rows,5)
end
function V.panel()
 if screen=='map' or screen=='world' then V.mapPage()
 elseif screen=='hero' then V.traveller()
 elseif screen=='bio' then V.lifeStory()
 elseif screen=='diary' then V.diary()
 elseif screen=='goods' then V.market()
 elseif screen=='news' then V.historyPage()
 elseif civic and (screen=='town' or screen=='country') and C[sel]~=0 then V.over(screen=='country')
 else return false end
 V.dock() return true end
-- Ink portrait. Each row is a 24-bit scanline.
function V.portrait(x,y)
 local rows={0x003f00,0x01ffe0,0x03fbb0,0x07de78,0x0ffdfc,0x0fff78,0x0ff808,0x1ff004,
 0x1fe07c,0x1ce020,0x1a60c8,0x18e004,0x0be002,0x0fc03e,0x07c038,0x0741fc,0x07e008,0x067ff8,
 0x0e3cf8,0x193ff8,0x3c0ff0,0x7e83c0,0xffc7e0,0xffe3f0,0xfdf3f8,0xfef9fc,0xfffffe}
 local p=screen=='creator' and V.candidate or V.person
 if p and p.sex==2 then rows={0x003f00,0x01ffc0,0x03ff70,0x07fdf8,0x0fdffc,0x1fff78,0x3ffb08,0x7ff004,
 0x7fe07c,0x7fe020,0x7de0c8,0x73e004,0x77e002,0x7fc01e,0x37c008,0x6fc038,0x6fc008,0x6fe008,
 0x5fc078,0x6fc3c0,0x77c200,0x3bc600,0x3de700,0x1f3f80,0x3ff9c0,0x7ffce0,0xfffe70} end
 for j,b in ipairs(rows) do
 local start
 for i=0,24 do
 if i<24 and fl(b/2^(23-i))%2==1 then start=start or i
 elseif start then ink(x+start*5,y+j*5,(i-start)*5,5) start=nil end end end
end

-- The traveller has an independent random stream and never changes map generation.
V.logbook={}
function V.rollHero(n)
 V.hr=((V.hr or 1)*16807)%100003
 return 1+V.hr%n
end
function V.rollName(p)
 local list=p.sex==1 and L({'Марк','Артур','Павел','Илья','Лев','Максим','Ян','Артём'},{'Mark','Arthur','Paul','Ilya','Lev','Max','Jan','Artem'}) or L({'Нина','Елена','Анна','Мария','Лада','Вера','Алиса','Ольга'},{'Nina','Elena','Anna','Maria','Lada','Vera','Alice','Olga'})
 local last=L({'Линд','Майер','Рудин','Северин','Коваль','Берг','Ветров','Белов'},{'Lind','Meyer','Rudin','Severin','Koval','Berg','Vetrov','Belov'})
 local k=V.rollHero(#last)
 p.name=list[V.rollHero(#list)]..' '..last[k]..(ru and p.sex==2 and (k==3 or k==4 or k>=7) and 'а' or '')
end
function V.reroll()
 V.hr=1+((V.hr or 19)+V.now()%99991+seq*17+V.start*103)%100001
 local p={sex=V.rollHero(2),age=17+V.rollHero(38),1,1,1}
 V.rollName(p)
 for j=1,12 do local k=V.rollHero(3) while p[k]>=10 do k=k%3+1 end p[k]=p[k]+1 end
 V.candidate=p
end
function V.birthYear(p) return V.base-p.age-((p.m>7 or p.m==7 and p.day>1) and 1 or 0) end
function V.age(p)
 return V.year-V.birthYear(p)-((V.current()<p.m or V.current()==p.m and V.day<p.day) and 1 or 0) end
function V.spawn()
 local p=V.person
 if not p then
 p={name=V.mayor({originId=seed%131+1}),sex=1,age=21+seed%20,5,5,5,m=7,day=1,home=Countries[1+seed%nations].cap,start=hero,travel=V.elapsed}
 V.person=p end
 if p.home then return end
 V.hr=1+(V.hr+seed%100000+V.now()%100003)%100002
 local live={}
 for i,t in ipairs(Cities) do if not t.ghost and t.pop>0 then live[#live+1]=i end end
 p.m=V.rollHero(12) p.day=V.rollHero(28) p.travel=0
 p.home=live[V.rollHero(#live)]
 p.start=Cities[live[V.rollHero(#live)]].cells[1]
 hero=p.start sel=hero center=hero
end
function V.pack()
 local p=V.person
 if not p or not p.home then return '' end
 return '|'..p.name..'|'..table.concat({p.sex,p.age,p[1],p[2],p[3],p.m,p.day,p.home,p.start,p.travel},',')..'|'..table.concat(V.logbook,';')
end
function V.unpack(extra)
 V.logbook={} V.person=nil
 if not extra then return end
 local nick,nums,book=extra:match('^|([^|]+)|([%d,]+)|(.*)$')
 if not nick then return end
 local a={} for v in nums:gmatch('%d+') do a[#a+1]=tonumber(v) end
 if #a~=10 then return end
 V.person={name=nick,sex=a[1],age=a[2],a[3],a[4],a[5],m=a[6],day=a[7],home=a[8],start=a[9],travel=a[10]}
 for d in book:gmatch('[^;]+') do V.logbook[#V.logbook+1]=d end
end
function V.range(p,drive)
 if not p then return 40 end
 return 25+2*p[drive and 3 or 1]+p[2] end
function V.attributes()
 return L({'Выносливость','Ориентация','Управление'},{'Endurance','Navigation','Driving'}) end
function V.makeHero()
 local p=V.candidate
 header(L('Новый герой','New traveller'))
 V.card(9,75,462,148)
 V.portrait(17,76)
 V.bold(153,86,p.name,302,25)
 btn(145,127,313,58,L('Изменить имя','Edit name'),function() V.edit=p.name V.lat=not ru V.cap=true screen='letter' end)
 text(154,189,L('Год начала   ','Start year   ')..V.start,295,19)
 btn(6,234,191,65,L('Случайно','Randomise'),V.reroll)
 btn(198,234,275,65,p.sex==1 and L('Мужчина   >','Male   >') or L('Женщина   >','Female   >'),function() p.sex=3-p.sex if not p.custom then V.rollName(p) end end)
 local left=15-p[1]-p[2]-p[3]
 for i=0,3 do
 local y=305+i*64
 text(14,y+16,i==0 and L('Возраст','Age') or V.attributes()[i],195,21)
 if i==0 then
 for j,d in ipairs({-5,-1,1,5}) do btn(({183,240,360,417})[j],y,56,58,(d>0 and '+' or '')..d,function() p.age=clamp(p.age+d,18,65) end) end
 V.bold(296,y+14,p.age,64,23,true)
 else
 btn(214,y,68,58,'−',function() p[i]=max(1,p[i]-1) end)
 text(285,y+14,p[i]..'/10',109,22,true)
 btn(398,y,75,58,'+',function() if left>0 then p[i]=min(10,p[i]+1) end end)
 end end
 text(8,566,L('Свободные очки   ','Free points   ')..left,463,20,true)
 text(8,601,L('За день   •   пешком ','Daily   •   walking ')..V.range(p,false)..L('   /   транспорт ','   /   driving ')..V.range(p,true),463,19,true)
 text(8,646,L('Место старта выберет случай','Random starting settlement'),463,20,true)
 btn(6,709,146,78,L('Назад','Back'),go('new'))
 btn(154,709,319,78,L('Начать путь   >','Begin journey   >'),V.begin)
end
function V.keyboard()
 header(L('Имя героя','Traveller name'))
 V.card(10,80,460,72)
 V.bold(19,101,V.edit..'_',440,24,true)
 local lowerCase=V.lat and 'abcdefghijklmnopqrstuvwxyz' or 'абвгдеёжзийклмнопрстуфхцчшщъыьэюя'
 local upperCase=V.lat and 'ABCDEFGHIJKLMNOPQRSTUVWXYZ' or 'АБВГДЕЁЖЗИЙКЛМНОПРСТУФХЦЧШЩЪЫЬЭЮЯ'
 local alpha=V.cap and upperCase or lowerCase
 local size=V.lat and 1 or 2
 local function add(k)
 local _,n=V.edit:gsub('[^\128-\191]','')
 if n<24 then V.edit=V.edit..k V.cap=k==' ' or k=='-' end end
 for j=1,#alpha/size do
 local c=alpha:sub(1+(j-1)*size,j*size)
 btn(5+((j-1)%7)*67,170+fl((j-1)/7)*73,67,72,c,function() add(c) end) end
 btn(7,540,100,68,V.lat and 'АБВ' or 'ABC',function() V.lat=not V.lat end)
 btn(108,540,93,68,V.cap and 'abc' or 'ABC',function() V.cap=not V.cap end)
 btn(202,540,180,68,L('Пробел','Space'),function() add(' ') end)
 btn(382,540,91,68,'-',function() add('-') end)
 btn(7,614,222,66,L('Очистить','Clear'),function() V.edit='' V.cap=true end)
 btn(231,614,242,66,L('Удалить','Backspace'),function() V.edit=V.edit:gsub('[^\128-\191][\128-\191]*$','') V.cap=V.edit=='' or V.edit:sub(-1)==' ' end)
 btn(7,708,180,78,L('Отмена','Cancel'),go('creator'))
 btn(189,708,284,78,L('Готово','Done'),function()
 local n=V.edit:match('^%s*(.-)%s*$')
 if n:find('[^ %-]') then V.candidate.name=n V.candidate.custom=true screen='creator' end end)
end
function V.lifeStory()
 local p=V.person local t=Cities[p.home] local y=V.birthYear(p)
 local n=(t.war and t.war>y and t.origin) or t.country
 header(L('Биография','Biography'))
 V.bold(18,82,p.name,445,28)
 text(18,127,string.format('%02d.%02d.%04d',p.day,p.m,y)..'    /    '..title(Countries[n]),443,21)
 btn(8,171,464,61,title(t)..'    >',selecttile(t.cells[1]))
 local e
 for _,a in ipairs(events) do
 if a.year>=y-6 and a.year<y+18 and (not a.id or a.id==p.home) then e=a end end
 local good=e and (e.k=='boom' or e.k=='trade')
 local line1
 if e then line1=e.year..'   /   '..eventName(e)
 else line1=L('Детство в мирное время','A peaceful childhood') end
 V.bold(18,260,line1,446,22)
 local family=good and L('Семья накопила денег на учёбу.','The family saved up for tuition.') or e and L('Семье приходилось экономить.','The family had to live frugally.') or L('Дом стоял у рыночной площади.','Home was beside the marketplace.')
 if e and e.k=='flu' then family=L('В карантин учёба шла дома.','The family taught at home during quarantine.') end
 if e and e.k=='war' then family=L('После войны семья сменила подданство.','The war changed the family’s citizenship.') end
 if e and e.k=='slump' then family=L('Родители подрабатывали на рынке.','My parents took extra work at the market.') end
 if e and e.k=='trade' then family=L('Родные открыли лавку на тракте.','The family opened a roadside shop.') end
 if not e and t.class==1 then family=L('С детства помогал семье в поле.','Childhood was spent on the farm.') end
 if not e and t.class==1 and p.sex==2 then family=L('С детства помогала семье в поле.','Childhood was spent on the farm.') end
 text(18,301,family,445,20)
 local skill=p[1]>=p[2] and p[1]>=p[3] and 1 or p[2]>=p[3] and 2 or 3
 local study=L({'Работа с караванами','Ученичество у землемера','Помощь на почтовой станции'},{'Caravan work','Surveying apprenticeship','Work at the post station'})[skill]
 text(18,360,(y+16)..'   /   '..study,445,20)
 text(18,407,V.base..L('   /   Начало экспедиции','   /   First expedition'),445,21)
 btn(8,449,464,58,name(p.start)..'   >',selecttile(p.start))
 text(18,536,L('Дней в дороге   ','Days on the road   ')..p.travel,440,21)
 btn(7,630,465,65,L('К герою','Traveller'),V.section('hero'))
end
-- Journey snapshots keep original movement, cost and crossing type across seasons.
-- Compact entries contain date, day, duration, origin, end and packed legs.
function V.routeKind(a,b)
 local id=road(a,b)
 if id and V.quality(id)~=6 then
 return V.car and (V.motor() and 3 or 4) or 2 end
 local c=crossing(a,b)
 return c==2 and 5 or c==3 and 6 or 1
end
function V.flightPath(a,b)
 local function axial(i) local x,y=xy(i) return x-fl(y/2),y end
 local q,r=axial(a) local x,y=axial(b)
 local count=max(abs(x-q),abs(y-r),abs(x+y-q-r))
 local list={}
 for j=1,count do
 local u=q+(x-q)*j/count local v=r+(y-r)*j/count
 local h,k=round(u),round(v) local m=round(-u-v)
 if abs(h-u)>abs(k-v) and abs(h-u)>abs(m+u+v) then h=-k-m
 elseif abs(k-v)>abs(m+u+v) then k=-h-m end
 local col=h+fl(k/2)
 if col>=0 and col<cols and k>=0 and k<rows then list[#list+1]=k*cols+col+1 end end
 return list
end
function V.journey(dest,mode)
 local path={} local from=hero
 local days=1
 if mode==8 then path=V.flightPath(hero,dest)
 elseif mode==7 then
 local stop=city(hero).stop
 local list,prev=stops(stop)
 local a=dest
 while a and a~=stop do path[#path+1]=a a=prev[a] end
 if not a then screen='blocked' return end
 for i=1,fl(#path/2) do local j=#path+1-i path[i],path[j]=path[j],path[i] end
 from=stop
 elseif mode==9 then path={hero}
 else
 local j=dest
 for i=Routes[dest],1,-1 do path[i]=j j=parents[j] end
 days=V.days(V.total[dest]) end
 local book=V.logbook
 local count,used=1,0
 local function fresh(a) return {V.stamp(count-1),count,days,a,a} end
 local batch=fresh(from)
 local function commit()
 book[#book+1]=table.concat(batch,',')
 count=count+1 used=0
 end
 local a=from
 for i,b in ipairs(path) do
 if i%18==0 then V.pause(14) end
 local k=mode or V.routeKind(a,b)
 local remain=mode and 0 or V.total[b]-V.total[a]
 local part=0
 repeat
 if used==V.daily then commit() batch=fresh(a) end
 local take=min(V.daily-used,remain)
 used=used+take remain=remain-take
 local flag=part+(remain>0 and 2 or 0)
 batch[#batch+1]=b*10000+k*1000+take*10+flag
 if remain==0 then batch[5]=b end
 part=1
 until remain==0
 a=b end
 commit()
 -- Retain the complete last expedition even when it spans more than 30 days.
 local keep=max(days,30)
 while #book>keep do table.remove(book,1) end
 V.diaryIndex=#book-days+1 V.linePage=1
 if mode~=9 then V.person.travel=V.person.travel+days end
 V.advance(days)
 hero=dest sel=dest center=dest Routes=distances(hero,boat)
 screen='diary'
end
function V.dayData(n)
 local r={}
 for a in V.logbook[n]:gmatch('[^,]+') do r[#r+1]=tonumber(a) or a end
 return r end
function V.shortPlace(i)
 local t=city(i)
 return t and title(t) or '#'..i end
function V.leg(a,b,k,flag)
 local t=city(b)
 local wat=W[b]
 local relief=wat and (wat==0 and L('океан','ocean') or L('озеро','lake')) or L({'равнина','холмы','горы'},{'plain','hills','mountains'})[T[b]]
 if not wat and B[b]==1 then relief=relief..L(', лес',', forest') end
 local way=road(a,b)
 local route=k>=2 and k<=4 and way and roadname(way) or ''
 local s=L({'Иду пешком','Иду по дороге','Еду на машине','Еду на повозке','Плыву на лодке','Иду по льду','Еду на поезде','Лечу над местностью','День отдыха'},{'Walking','On foot along','Driving','By cart','By boat','Crossing ice','Riding the train','Flying over','Rest day'})[k]
 if k==1 and T[b]==3 then s=L('Пересекаю горный перевал','Crossing a mountain pass')
 elseif k==1 and T[b]==2 then s=L('Поднимаюсь на холмы','Climbing the hills')
 elseif k==1 and B[b]==1 then s=L('Пробираюсь через лес','Walking through the woods')
 elseif k==1 then s=L('Иду по равнине','Walking across the plain')
 elseif k==5 and not W[a] and not W[b] then s=L('Переправляюсь через реку','Crossing a river by boat')
 elseif k==8 then s=L('Пролетаю над гексом','Flying over tile')..' #'..b end
 if k>=2 and k<=4 and stream(a,b) then s=s..L(' через мост',' across bridge') end
 if route~='' then s=s..'  '..route end
 if k==5 then
 if W[a] and not W[b] then s=L('Причаливаю к берегу','Coming ashore')
 elseif W[b] and not W[a] then s=L('Спускаю лодку на воду','Launching the boat')
 elseif W[a] and W[b] then s=L('Держу курс на вёслах','Rowing onward') end
 elseif k==7 then s=t and L('Поезд входит на станцию','The train pulls in') or T[b]==3 and L('Поезд идёт через горы','Taking the mountain railway') or L('Еду по железной дороге','Travelling by rail')
 elseif k==8 then s=t and L('Под крылом — город','Flying over a town') or W[b] and L('Под крылом блестит вода','Flying over water') or T[b]==3 and L('Пролетаю над вершинами','Flying over the peaks') or B[b]==1 and L('Пролетаю над лесом','Flying over the forest') or L('Лечу над сушей','Flying over land') end
 if flag%2==1 then s=L('С утра ','Morning • ')..lower(s) end
 local desc=(t and title(t)..'  ·  ' or '')..relief
 if flag>=2 then desc=relief..L('  ·  в пути к ','  ·  heading for ')..V.shortPlace(b) end
 return s,desc
end
function V.diary()
 local book=V.logbook local idx=V.diaryIndex
 local d=V.dayData(idx)
 local lines={} local points=0
 for j=6,#d do
 local z=d[j] local b=fl(z/10000) local k=fl(z/1000)%10
 local a=j==6 and d[4] or fl(d[j-1]/10000)
 local title,desc=V.leg(a,b,k,z%10)
 local cost=fl(z/10)%100
 points=points+cost
 local prev=lines[#lines]
 if prev and prev[1]==title and prev[2]==desc and z%10==0 then
 prev[3]=prev[3]+cost prev[4]=b prev[5]=prev[5]+1
 else lines[#lines+1]={title,desc,cost,b,1} end
 end
 local pages=fl((#lines+2)/3)
 V.linePage=clamp(V.linePage,1,pages)
 local function change(k)
 V.diaryIndex=clamp(idx+k,1,#book) V.linePage=1 end
 header(L('Путевой дневник','Travel journal'))
 V.bold(14,75,d[1],198,24)
 text(212,76,L('День ','Day ')..d[2]..' / '..d[3],250,22,true)
 local last=d[#d]%10>=2
 local finish=last and L('Привал в пути','Camp en route') or V.shortPlace(d[5])
 text(14,112,V.shortPlace(d[4])..'   >   '..finish,452,22,true)
 local first=fl(d[6]/1000)%10
 local summary=points>0 and L('Сложность   ','Effort   ')..points or first==8 and L('Авиарейс','Flight') or first==7 and L('Железная дорога','Railway') or L('Без переходов','No travel')
 text(12,145,summary..'    /    '..L('Стр. ','Page ')..V.linePage..' / '..pages,455,19,true)
 for i=1,3 do local row=lines[(V.linePage-1)*3+i]
 if row then
 local y=179+(i-1)*94
 local label,desc,cost,b=row[1],row[2],row[3],row[4]
 if row[5]>1 then desc=desc..'  ·  '..row[5]..L(' уч.',' legs') end
 V.card(8,y,462,86,selecttile(b))
 V.bold(20,y+10,label,430,21)
 text(20,y+48,desc,335,19)
 text(352,y+48,cost>0 and '+'..cost or '#'..b,106,19,true) end end
 local month=tonumber(d[1]:sub(4,5))
 local loc=d[5] local z=Z[loc]==3 and O[loc]>=55 and 4 or Z[loc]
 local temp=V.temps[z][month]-(W[loc] and 0 or T[loc]==3 and 7 or T[loc]==2 and 2 or 0)
 local mood
 if first==9 then mood=city(loc) and L('Остаюсь в поселении до утра.','Staying in town until dawn.') or W[loc] and L('День на воде, без переходов.','A quiet day on the water.') or L('Остаюсь в лагере до утра.','Staying at camp until dawn.')
 elseif first==8 then mood=L('Посадка в аэропорту.','Landing at the airport.')
 elseif first==7 then mood=L('Схожу на станции.','Getting off at the station.')
 elseif last then
 local k=fl(d[#d]/1000)%10
 mood=k==5 and L('Завтра продолжу переправу.','I will finish crossing tomorrow.') or k==6 and L('Впереди ещё участок льда.','More ice ahead tomorrow.') or k>=2 and k<=4 and L('Останавливаюсь у дороги до утра.','Stopping by the road for the night.') or T[fl(d[#d]/10000)]==3 and L('До перевала не успеваю засветло.','No time to reach the pass before dark.') or L('Завтра продолжу этот переход.','I will continue tomorrow.')
 elseif d[2]==d[3] then mood=city(loc) and (city(loc).ghost and L('Вокруг только пустые дома.','Only empty houses here.') or L('Добираюсь до поселения.','Arriving in town.')) or W[loc] and L('Путь окончен на воде.','Journey ends on the water.') or B[loc]==1 and L('Разбиваю лагерь среди деревьев.','Making camp among the trees.') or T[loc]==3 and L('Нахожу укрытие среди скал.','Finding shelter among rocks.') or L('Здесь заканчивается мой путь.','End of the journey.')
 else mood=L('Здесь остановлюсь на ночь.','I will spend the night here.') end
 line(12,468,466,468)
 text(17,480,mood,448,21)
 text(17,516,(temp>0 and '+' or '')..temp..' °C   /   '..finish,443,20)
 if V.linePage>1 then btn(7,558,224,57,L('< Ранее','< Earlier'),function() V.linePage=V.linePage-1 end) end
 if V.linePage<pages then btn(237,558,235,57,L('Дальше >','More >'),function() V.linePage=V.linePage+1 end) end
 if idx>1 then btn(7,622,150,75,L('< День','< Day'),function() change(-1) end) end
 btn(159,622,163,75,L('Карта','Map'),go('map'))
 if idx<#book then btn(324,622,149,75,L('День >','Day >'),function() change(1) end)
 else btn(324,622,149,75,L('Записи','Entries'),function() V.page=1 V.filter=5 screen='news' end) end
end
function V.journalRow(i)
 local raw=V.logbook[i]
 local date,day,duration,origin,dest=raw:match('^([^,]+),(%d+),(%d+),(%d+),(%d+),')
 return {19,date..L('    День ','    Day ')..day..' / '..duration,V.shortPlace(tonumber(origin))..'  >  '..(tonumber(raw:sub(-1))>=2 and L('Привал','Camp') or V.shortPlace(tonumber(dest))),function() V.diaryIndex=i V.linePage=1 screen='diary' end}
end

function V.begin()
 V.person=V.candidate V.candidate=nil V.logbook={}
 local time=0 pcall(function() time=ctx.clock:millis() end)
 seed=tonumber(draft) or fl(((seed%200000)*7919+(time or 0))%99999999)+1
 if seed<1 then seed=1 end
 civic=true chance=pendingChance modern=true nations=nn density=nd legacy=false ocean=true resize(pending) profile=mode V.date(7) V.day=1 V.base=V.start V.year=V.base V.elapsed=0 V.pickMode(1) gen() screen='map' end

local function draw()
 hits={} tiles={} g:clear(0)
 if screen=='creator' then V.makeHero() return elseif screen=='letter' then V.keyboard() return end
 if S and screen~='new' and screen~='start' then if V.panel() then return end V.dock() end
 if screen=='trip' or screen=='rates' then V.trip() return end
 if civic and S and V.scene() then return end
 if screen=='book' or screen=='index' or screen=='event' or screen=='flights' or screen=='trend' or screen=='culture' then atlas()
 elseif screen=='blocked' then
 header(L('Нужна лодка','Boat required'))
 info(1,L('Пешего пути сейчас нет.','No walking route this season.'))
 tab(3,L('Включить лодку','Enable boat'),function() boat=true Routes=distances(hero,true) screen='map' end)
 bottom()
 elseif screen=='start' then
 header('LIFE 17     /     ATLAS      1.1')
 icon(240,151,2)
 text(8,242,L('Атлас миров','World atlas'),464,32,true)
 if V.saved then
 btn(10,310,460,70,L('Продолжить   /   ','Continue   /   ')..V.saved,function()
 V.taskLoad() end)
 else text(10,327,L('Выберите язык нового мира','Choose a language'),460,21,true) end
 tab(6,'Новый мир   /   Русский',function() ru=true screen='new' draft='' mode=1 end)
 tab(7,'New world   /   English',function() ru=false screen='new' draft='' mode=1 end)
 btn(8,547,464,65,L('Лёгкий мир   /   Настроить','Light world   /   Configure'),function()
 pending=1 nn=2 nd=2 mode=1 draft='1' screen='new' end)
 text(8,626,L('30 × 20   /   2 страны по 2 города','30 × 20   /   2 countries, 2 towns each'),464,19,true)
 btn(8,710,464,74,L('Диагностика','Diagnostics'),go('diagnostics'))
 elseif screen=='diagnostics' then
 header(L('Диагностика','Diagnostics'))
 local d=V.report or {}
 local function item(n,k,v) text(16,90+n*51,k..'   '..tostring(v or '—'),448,20) end
 item(0,L('Прошивка','Firmware'),ctx.device and ctx.device.firmware)
 item(1,'Lua',_VERSION)
 item(2,'GC / '..L('сейчас','now'),V.mem())
 item(3,'GC / '..L('пик сеанса','session peak'),V.highGC)
 item(4,L('Автошаги','Auto steps'),d.auto)
 item(5,L('Касания','Taps'),d.taps)
 item(6,L('Самый долгий шаг, мс','Longest step, ms'),d.slow)
 item(7,L('Код мира','World code'),d.code)
 item(8,'GC / '..L('генерация','generation'),d.peak)
 if ctx.gc and ctx.gc.collect then btn(10,546,460,66,L('Собрать мусор','Collect garbage'),function() pcall(function() ctx.gc:collect() end) end) end

 bottom(go(S and 'menu' or 'start'))
 elseif screen=='new' then
 header(L('Новый мир','New world'))
 info(0,L('Код мира   /   ','World code   /   ')..(draft=='' and L('случайный','random') or draft))
 for k=1,10 do local v=k%10
 btn(8+(k-1)%5*93,145+fl((k-1)/5)*76,92,74,v,function() if #draft<8 then draft=draft..v end end) end
 btn(8,288,175,54,L('Стереть код','Clear code'),function() draft='' end)
 btn(183,288,289,54,L('События: ','Events: ')..pendingChance..L('% в год  >','% / year  >'),function() pendingChance=({[3]=6,[6]=10,[10]=15,[15]=3})[pendingChance] end)
 tab(5,L('Климат: ','Climate: ')..profiles()[mode]..'  >',function() mode=mode%4+1 end)
 local dims=sizes[pending]
 tab(6,L('Размер: ','Size: ')..dims[1]..' x '..dims[2]..'   /   '..dims[1]*dims[2]..'  >',function() pending=pending%4+1 end)
 btn(8,453,223,54,L('Страны: ','Countries: ')..nn..'  >',function() nn=nn%6+1 end)
 btn(232,453,240,54,L('Города: ','Towns: ')..nd..L(' на страну  >',' each  >'),function() nd=nd==2 and 3 or nd==9 and 2 or nd+2 end)
 text(10,581,(S or V.saved) and L('Заменит сохранённый мир','Replaces current world') or L('Деревни добавятся отдельно','Villages are added separately'),460,19,true)
 for i,delta in ipairs({-10,-1,1,10}) do
 local x=({6,84,320,398})[i]
 btn(x,510,76,58,(delta>0 and '+' or '')..delta,function() V.start=clamp(V.start+delta,1850,2005) end) end
 text(160,524,L('Год ','Year ')..V.start,160,24,true)
 V.hit(161,510,157,58,function() V.start=V.start==1850 and 2005 or 1850 end)
 btn(6,620,468,72,L('Создать героя    >','Create traveller    >'),function() V.reroll() screen='creator' end)
 btn(6,712,468,76,L('Назад','Back'),go(S and 'map' or 'start'))
 elseif screen=='menu' then
 header('Life17   /   '..seed..'     '..total..' HEX')
 btn(8,64,464,56,L('Диагностика','Diagnostics')..'   /   GC '..tostring(V.mem() or '—'),go('diagnostics'))
 tab(1,L('Новый мир','New world'),function() draft='' pending=sizeId mode=profile screen='new' end)
 tab(2,L('Язык: Русский','Language: English'),function() ru=not ru end)
 tab(3,L('Маршрут   /   ','Route   /   ')..V.modes()[V.mode()],function() V.sheet=1 screen='trip' end)
 btn(8,288,195,54,L('Страны','Countries'),go('countries'))
 btn(203,288,269,54,L('Энциклопедия','Encyclopedia'),go('book'))
 tab(5,L('Соседние гексы','Adjacent hexes'),go('neighbors'))
 tab(6,L('Местные истории','Local stories'),function() openHistory(sel) end)
 tab(8,L('Слои карты','Map layers'),go('layers'))
 tab(9,L('Обучение','Tutorial'),go('key'))
 tab(7,L('Ресурсы гекса','Hex resources'),go('resources'))
 bottom()
 elseif screen=='industry' then factories()
 elseif screen=='places' or screen=='units' or screen=='object' or screen=='plant' then buildings()
 elseif screen=='network' or screen=='road' or screen=='station' or screen=='ores' or screen=='buyers' then transport()
 elseif screen=='history' then history()
 elseif screen=='resources' then resourcePage()
 elseif screen=='season' then V.months()
 elseif screen=='layers' then V.layers()
 elseif screen=='key' then V.learn()
 elseif screen=='detail' then
 local i=sel local c=country(i) header(name(i))
 info(0,title(c)..'   /   #'..i)
 info(1,climate(i)..'   /   '..temp(i))
 info(2,W[i] and (ice(i) and L('Ледостав','Frozen') or L('Открытая вода','Open water')) or terrain(i)..'   /   '..cover(i))
 info(3,water(i))
 info(4,W[i] and L('Есть рыба','Fish present') or V.game(i) and L('Дикие животные — ','Wildlife — ')..V.game(i) or L('Диких зверей нет','No wild animals'))
 info(5,steps(i))
 if S[i] then local t=city(i)
 info(6,(#t.cells>1 and L('Жителей в районе: ','District pop. ') or t.class==1 and L('Деревня: ','Village: ') or L('Город: ','City: '))..P[i])
 info(7,L('Плотность: ','Density: ')..round(P[i]/(A[i]*.65))..L(' чел/км²',' / km²'))
 btn(8,453,226,54,title(t),go('town'))
 btn(235,453,237,54,L('Объекты','Buildings'),go('places'))
 else info(6,L('Влажность: ','Humidity: ')..O[i]..'%')
 info(7,L('Высота, индекс: ','Elevation index: ')..H[i]) end
 btn(8,508,221,54,L('Соседи','Neighbors'),go('neighbors'))
 btn(230,508,242,54,L('Транспорт','Transport'),go('network'))
 if C[i]~=0 then tab(9,L('Страна: ','Country: ')..title(c),go('country')) end
 btn(6,626,231,65,S[i] and L('История','Story') or L('Описание','Read'),function() if S[i] then openHistory(i) else screen='story' end end)
 btn(240,626,234,65,L('Ресурсы','Resources'),go('resources'))
 elseif screen=='story' then
 local i=sel local t=city(i)
 header(name(i))
 local y=82
 local function paragraph(s)
 if y>610 then return end
 local f=ctx.fonts.small local row=''
 for word in s:gmatch('%S+') do
 local line=row=='' and word or row..' '..word
 if f:measure(line)>440 then if y>648 then return end g:text(15,y,row,{font=f}) y=y+34 row=word else row=line end end
 if y<645 then g:text(15,y,row,{font=f}) end y=y+50 end
 if W[i]==0 then paragraph(L("Длинная зыбь идёт с юга. У берега ставят сети, за отмелью ловят тунца. Даже зимой сюда выходят только на лодке.","Long swells roll in from the south. Nets line the shore and tuna run offshore. Boats are needed even in winter.")) elseif W[i] then paragraph(ice(i) and L('Лёд сковал озеро. Под ним осталась рыба. До другого берега теперь можно дойти пешком.','The lake is frozen. Fish shelter under the ice. You can walk to the far shore.') or L('В озере водится рыба. Чтобы добраться до другого берега по воде, понадобится лодка.','The lake holds fish. You will need a boat to cross the open water.'))
 else
 paragraph(L({'Далеко вокруг тянется равнина.','Здесь невысокие холмы сменяют друг друга до горизонта.','Над местностью поднимаются острые горные вершины.'},{'The land stretches flat into the distance.','Low hills roll away to the horizon.','Steep mountain peaks rise above you.'})[T[i]])
 if t then
 paragraph(L('В поселении '..title(t)..' живут '..t.pop..' человек.','The population of '..title(t)..' is '..t.pop..'.'))
 if #t.cells>1 then paragraph(L('В этом районе живут '..P[i]..' человек. Всего районов в городе: '..#t.cells..'.','This district has '..P[i]..' residents. The city spans '..#t.cells..' districts.')) end
 elseif V.game(i) then paragraph(L('Здесь встречается ','Local wildlife includes the ')..V.game(i)..'.')
 elseif B[i]==2 then paragraph(L('Участок занят полями. Диких зверей здесь нет.','Fields cover this stretch of land. No wild animals live here.')) end
 if frozen(i) then paragraph(L('Земля покрыта снегом. Его можно растопить, чтобы получить воду.','Snow covers the ground. You can melt it for water.')) end
 end
 local roads,rivers,bridges=0,0,0
 for d=1,6 do local j=near(i,d) if j then
 if road(i,j) and V.quality(road(i,j))~=6 then roads=roads+1 end
 if stream(i,j) then rivers=rivers+1 if road(i,j) and V.quality(road(i,j))~=6 then bridges=bridges+1 end end end end
 if rivers>0 then paragraph(L('Рядом течёт река. Мостов у этой локации: ','A river runs nearby. Bridges here: ')..bridges..'.') end
 if not W[i] then paragraph(L('Дорожных направлений: ','Road connections: ')..roads..'.') end
 bottom(go('detail'))
 elseif screen=='neighbors' then
 header(name(sel))
 for d=1,6 do local j=near(sel,d)
 if j then
 local dir=L({'В','ЮВ','ЮЗ','З','СЗ','СВ'},{'E','SE','SW','W','NW','NE'})[d]
 local kind=L({'Пешком','Лодка','Лёд','Мост'},{'Walk','Boat','Ice','Bridge'})[crossing(sel,j)]
 if road(sel,j) and not stream(sel,j) and V.quality(road(sel,j))~=6 then kind=roadname(road(sel,j)) end
 tab(d-1,dir..'  '..name(j)..' / '..kind..(C[j]~=C[sel] and ' *' or ''),selecttile(j)) end end
 info(9,L('* Другая страна','* Border crossing')) bottom(go('detail'))
 elseif screen=='countries' then
 header(L('Страны','Countries'))
 for n=1,nations do local c=Countries[n] V.flag(c,12,79+n*55,52) btn(71,68+n*55,401,54,title(c)..'   /   '..(civic and V.dollars(c.tax) or c.pop),function() sel=Cities[c.cap].cells[1] center=sel screen='country' end) end bottom()
 elseif (screen=='country' or screen=='nationInfo') and modern then profilePage()
 elseif screen=='country' then
 local c=country(sel) header(title(c))
 info(0,L('Столица: ','Capital: ')..title(Cities[c.cap]))
 info(1,L('Население: ','Population: ')..c.pop)
 info(2,c.area..L(' км²   /   ',' km²   /   ')..round(c.pop/c.area)..L(' чел/км²',' / km²'))
 info(3,L('Леса занимают ','Forest covers ')..round(c.forest*100/c.area)..'%')
 info(4,L('Доход / промышленность: ','Income / industry: ')..c.inc..' / '..c.ind)
 local s='' for n=1,nations do if c.adj[n] then s=s..title(Countries[n])..'  ' end end
 info(5,L('Соседи','Borders')) info(6,s)
 info(7,L('Загрязнение: ','Pollution: ')..round(c.ind*.64+#c.ids*1.5)..' / 100')
 tab(6,L('К столице','Capital'),selecttile(Cities[c.cap].cells[1]))
 tab(7,L('Поселения','Settlements'),go('list'))
 tab(8,L('Все страны','All countries'),go('countries'))
 tab(9,L('Местные истории','Local stories'),function() openHistory(Cities[c.cap].cells[1]) end) bottom()
 elseif screen=='list' then
 local c=country(sel) header(title(c))
 for n,id in ipairs(c.ids) do local t=Cities[id] btn(6+(n-1)%2*234,68+fl((n-1)/2)*62,232,61,title(t),selecttile(t.cells[1])) end
 bottom(go('country'))
 elseif screen=='town' then
 local t=city(sel) header(title(t))
 info(0,t.ghost and L('Заброшенный город','Ghost town') or L({'Деревня','Малый город','Средний город','Крупный город','Миллионник','Мегаполис'},{'Village','Small town','Town','City','Metropolis','Megacity'})[t.class]..'   /   '..t.pop)
 for n,i in ipairs(t.cells) do tab(n,n..'   '..terrain(i)..'   /   '..P[i],selecttile(i)) end
 btn(8,563,232,54,L('Производство','Production'),go('industry'))
 btn(240,563,232,54,L('Транспорт','Transport'),go('network'))
 btn(8,453,229,54,L('История','History'),function() openHistory(sel) end)
 btn(238,453,234,54,L('Объекты','Buildings'),go('places'))
 btn(8,508,232,54,L('Поселения','Settlements'),go('list'))
 btn(240,508,232,54,L('Население','Population'),go('trend')) bottom(go('detail'))
 end
 if err then text(8,684,err,464,16) end
end
function V.busy(gg)
 g=gg g:clear(0)
 local j=V.task
 if V.failure then
 header(L('Не удалось открыть мир','World unavailable'))
 text(16,132,V.failure,444,18)
 text(16,246,L('Сохранение не изменено','Save unchanged'),446,22)
 text(16,372,L('Коснитесь экрана для нового мира','Tap to create a world'),450,22)
 return end
 local stage=L({'Подготовка','Ландшафт','Границы','Поселения','Дороги','Производство','Бюджеты','Население','Маршруты','Карта'},
 {'Preparing','Terrain','Borders','Settlements','Roads','Industry','Budgets','Population','Routes','Map'})
 header('Life17   /   '..seed)
 text(10,201,j.building and (j.loading and L('Загрузка мира','Loading world') or L('Создание мира','Creating world')) or L('Расчёт','Updating'),460,32,true)
 text(12,292,stage[j.phase] or L('Подготовка','Preparing'),455,24,true)
 if j.building then
 for k=1,10 do local x=35+41*(k-1)
 if k<=j.phase then ink(x,356,36,19) else box(x,356,36,19) end end
 text(10,401,j.phase..' / 10',460,21,true)
 text(10,501,cols..' × '..rows..'   /   '..L('Стран   ','Countries   ')..nations,460,21,true)
 end
 text(8,552,'GC '..tostring(j.peak or '—')..'    /    '..j.auto..' + '..j.taps..'    /    '..j.slow..' ms',464,18,true)
 text(8,620,L('Если стоит — коснитесь экрана','Tap if stalled'),464,22,true)
 box(8,706,464,75)
 text(12,729,L('Отмена','Cancel'),456,23,true)
end
function V.mem()
 if ctx.gc and ctx.gc.count then
 local ok,v=pcall(function() return ctx.gc:count() end)
 if ok and type(v)=='number' then V.highGC=max(V.highGC or 0,fl(v)) return fl(v) end end
end
function V.taskLoad()
 if V.task then V.task.loading=true end
 seq=0 load()
end
function V.home()
 V.person=nil V.candidate=nil V.logbook={} V.daily=40
 R,C,B,H,T,W,Z,O,D,S,A,N,P,Cities,Countries,Routes,Lakes=nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil
 V.total=nil V.world=nil V.stocks=nil ore=nil dry=nil deposits=nil farms=nil rail=nil events={} roads={} parents={}
 V.stop() V.failure=nil seq=0 S=nil civic=false
 hits={} tiles={} cache={} V.restored=nil screen='start' load(true)
 ctx:invalidate()
end
function V.stop()
 local j=V.task
 V.task=nil
 if j and j.building then
 V.report={peak=j.peak,slow=j.slow,auto=j.auto,taps=j.taps,code=seed} end
 if j and j.ticking then pcall(function() ctx:set_tick(0) end) end
end
function V.schedule(j)
 if j.pending or j.ticking then return end
 if ctx.after and not j.tryTick then
 j.pending=true
 local ok,res,err=pcall(function() return ctx:after(25,function()
 if V.task==j and j.pending then j.pending=false j.auto=j.auto+1 V.step() end end) end)
 if ok and res~=false and not err then return end
 j.pending=false
 end
 local ok,res,err=pcall(function() return ctx:set_tick(50) end)
 j.ticking=ok and res~=false and not err
end
function V.step(manual)
 local j=V.task
 if not j then return end
 j.started=V.now() j.left=manual and 200 or 100
 local ok,result=coroutine.resume(j.co)
 local now=V.now()
 j.slow=max(j.slow,now-j.started)
 local mem=V.mem()
 if mem then j.peak=max(mem,j.peak or 0) end
 if not ok or coroutine.status(j.co)=='dead' then
 V.stop()
 if not ok then
 V.failure=tostring(result) V.restored=nil hits={} tiles={}
 elseif result and not j.loading and screen~='letter' and screen~='creator' then pcall(save) end
 if result or not ok or j.last then ctx:invalidate() end
 return result end
 V.schedule(j)
 if manual or (not j.pending and not j.ticking) or (j.building and (not j.last or j.phase~=j.last and now-j.paint>=350)) or now-j.paint>=1200 then
 j.last=j.phase j.paint=now ctx:invalidate() end
 return true
end
function V.run(fn,loading)
 if not ctx.set_tick and not ctx.after and not ctx.clock and not ctx.device then
 local r=fn()
 if r and not loading then pcall(save) ctx:invalidate() end
 return r end
 if not coroutine or not coroutine.create then
 V.failure=L('Нет поддержки coroutine','Missing coroutine support') ctx:invalidate() return true end
 V.task={paint=V.now(),co=coroutine.create(fn),phase=1,loading=loading,auto=0,taps=0,slow=0}
 return V.step()
end
function on_tick(c)
 local j=V.task
 if j and j.ticking then j.auto=j.auto+1 V.step() end
end
function on_resume(c)
 if V.task then V.step() end
end
function on_load(c)
 V.home()
end
function on_draw(c,gg)
 if V.task or V.failure then V.busy(gg) return end
 g=gg local ok,e=pcall(draw) V.mem()
 if not ok then gg:text(5,12,tostring(e)) end
end
local function input(e)
 if screen~='layers' then V.back=nil end
 if e.type=='key' and e.key=='back' and e.phase=='up' then
 if screen=='letter' then screen='creator' return true elseif screen=='creator' then screen='new' return true end
 if screen=='map' or screen=='start' then return false end
 V.back=nil
 screen=S and 'map' or 'start' return true end
 if e.type~='pointer' then return false end
 local x,y=e.x or 0,e.y or 0
 if e.phase=='down' then dx=x dy=y return true end
 if e.phase~='up' then return true end
 local u,v=x-(dx or e.down_x or x),y-(dy or e.down_y or y) dx=nil dy=nil
 if abs(u)+abs(v)>30 then
 if screen=='map' then local a,b=xy(center)
 if abs(u)>=abs(v) and abs(u)<40 then u=u<0 and -80 or 80 end
 center=1+clamp(clamp(a,2,cols-3)-round(u/80),2,cols-3)+cols*clamp(clamp(b,3,rows-4)-round(v/69),3,rows-4) end
 return true end
 for _,h in ipairs(hits) do if x>=h[1] and y>=h[2] and x<h[1]+h[3] and y<h[2]+h[4] then h[5]() return true end end
 for _,t in ipairs(tiles) do local a,b=abs(x-t[1]),abs(y-t[2])
 if screen=='world' and a<=230/cols and b<=226/rows or screen=='map' and a<=40 and b<=46-a*23/40 then
 sel=t[3] if screen=='world' or t[1]<36 or t[1]>444 then center=sel screen='map' end break end end
 return true
end
function on_input(c,e)
 if V.failure or V.task then
 if e.phase=='up' then
 if V.failure or e.type=='key' and e.key=='back' or e.type=='pointer' and (e.y or 0)>=706 then V.home()
 elseif e.type=='pointer' then
 local j=V.task j.taps=j.taps+1
 if j.pending and V.now()-j.started>=750 then j.pending=false j.tryTick=true end
 V.step(true)
 end end
 return true end
 if e.phase~='up' then return input(e) end
 return V.run(function()
 local r=input(e)
 if r then hits={} tiles={} prepare() end
 return r end,false)
end
function on_leave()
 if not V.task and not V.failure then save() end
end
