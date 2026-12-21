return{function()
do
local a=Sim
local d,G,w,s,J,af=a.L,a.T,a.Town,a.U,a.W,a.K
local a1=a.Towns
local V,N,L,a5=a.clamp,math.max,math.min,a.hash
local mm={}a.State=mm
local mj={{'rail',1860,0,0},{'water',1880,14,52,{sick=-30,clean=1}},{'univ',1890,10,60,{}},
{'med',1890,9,40,{care=1,sick=-10}},{'police',1900,7,30,{crime=-20,safe=1}},{'power',1910,22,80,{trade=8}},{'roads',1925,18,70,{reach=4,mud=1}},{'air',1935,16,60,{reach=2}},{'housing',1955,25,90,{pull=5,care=1}},}local li={{'station',1880,20000,4,30,{reach=3,pull=5},1500,'rail'},
{'paving',1870,10000,3,20,{clean=1,mud=1},600},{'water',1880,15000,5,30,{sick=-30,clean=1},1000},{'square',1880,12000,3,20,{pull=5,clean=1},800},{'hospital',1890,30000,4,40,{care=1},2000,nil,'hospital'},{'tram',1895,30000,6,50,{trade=6,pull=5},3000},
{'power',1905,25000,5,40,{trade=5,safe=1},1500},{'stadium',1925,40000,4,40,{pull=5},4000,nil,'stadium'},}local rP,rX={},{}for f,u in ipairs(mj)do rP[u[1]]=f end
for f,u in ipairs(li)do rX[u[1]]=f end
local cQ=a.data(1660,0,21,"|n_rail:01|n_water:02|n_univ:03|n_med:04|n_police:05|n_power:06|n_roads:07|n_air:08|n_housing:09|t_station:0A|t_paving:0B|t_water:0C|t_square:0D|t_hospital:0E|t_tram:0F|t_power:0G|t_stadium:0H|up:0I|down:0J|times:0K|start:0L")local function jr(c)return c.nat or 1 end
local function g_()local m=a.year();return(m>=1914 and 3 or 0)+(m>=1940 and 4 or 0)end
local function Z(k)local q=a.st
q.nt=q.nt or{}local l=q.nt[k]if not l then
l={base=3+a5(q.seed,k,9701)%5,i=0,o=0,d={},e=g_()}l.r=l.base+l.e
q.nt[k]=l
end
return l
end
mm.rec=Z
function a1.ntax(c)return Z(jr(c)).r end
function a1.stateAcc(c)local bN=a1.capital(c)if not bN then return end
if not bN.state then bN.state=0 end
return{bN.id,'state'},bN
end
function a1.canLend(c,K)local C,bN=a1.stateAcc(c)return bN and bN.state-K>=-a1.people(bN)*400
end
function a1.taxes(c,m7)local o,u=w.scan(c),c.emp or 0
if o.jobs==0 then return 0 end
return(u*620+o.prod*u//o.jobs*400+o.trade*u//o.jobs*200)*m7//100
end
local tY=a.pay
function a.pay(a_,au,K,aL)tY(a_,au,K,aL)local l0=a.st and a.st.towns
if type(au)=='table'and au[2]=='state'then local l=Z(jr(l0[au[1]]));l.i=l.i+K//100 end
if type(a_)=='table'and a_[2]=='state'then local l=Z(jr(l0[a_[1]]));l.o=l.o+K//100 end
end
local function aa(u,I)return u and u[I]or 0 end
local function K(c,I)
local k=0
local l=a.st.nt and a.st.nt[jr(c)]if l then for z in pairs(l.d)do local u=mj[rP[z]];if(l.q and l.q[z]or 10)>=4 then k=k+aa(u and u[5],I)end end end
if c.big then for z in pairs(c.big)do local u=li[rX[z]];if(c.bq and c.bq[z]or 10)>=4 then k=k+aa(u and u[6],I)end end end
return k
end
function mm.has(c,I)return K(c,I)>0 end
local a6=a.Rules
local EZ,Fy=a6.pct,a6.scales
function a6.pct(c,bJ)return N(10,EZ(c,bJ)+K(c,bJ))end
function a6.scales(c,v)Fy(c,v)v.care,v.clean,v.safe=v.care+K(c,'care'),v.clean+K(c,'clean'),v.safe+K(c,'safe')
end
local Ed=a1.market
function a1.market(c)local c_,eo,bS,id=Ed(c)if eo then
c_=c_+K(c,'reach')local gF=a.month()if not id and(gF==3 or gF==4)and K(c,'mud')>0 then c_=c_+15 end
c_=L(99,c_)end
return c_,eo,bS,id
end
local E6=w.pull
function w.pull(c)return E6(c)+K(c,'pull')end
local function m2(k)local bN=a1.capital({nat=k});return bN and a1.people(bN)or 0 end
local function Fc(k)local ar
for C,c in ipairs(a.st.towns)do
if jr(c)==k and not c.cap and w.pop(c)>=400 and not w.rail(c)and not(a.Towns.gone and a.Towns.gone(c))and(not ar or w.pop(c)>w.pop(ar))then ar=c end
end
if not ar then return end
local bN=a1.capital(ar)local ae=bN and J.route(ar.id,bN.id,'foot')if not ae then return end
local bS=0
for C,g4 in ipairs(ae.legs)do if g4[4]~=1 then bS=bS+g4[3]end end
return ar,ae,bS
end
local function Eo(k,u)if u[1]=='rail'then
local c,C,bS=Fc(k)if not c then return end
return N(50000,bS*2500)*100,20+bS//2,c
end
if u[1]=='univ'then local bN=a1.capital({nat=k});if not bN or w.count(bN,'university')>0 then return end end
return N(150000,m2(k)*u[3])*100,u[4]end
local function tK(k,l)
local m=a.year()for C,u in ipairs(mj)do
if m>=u[2]and(u[1]=='rail'or not l.d[u[1]])then
local al,dK,c=Eo(k,u)if al then return u,al,dK,c end
end
end
end
function mm.next(k,l)return tK(k,l)end
local function Ep(k,l)local o=l.c
l.c=nil
local u=mj[rP[o[1]]]
local bN=a1.capital({nat=k})local oe=a.st.hero and jr(a.Hero.town())if o[1]=='rail'then
local c=a.st.towns[o[4]]local ae=c and bN and J.route(c.id,bN.id,'foot')if ae then for C,g4 in ipairs(ae.legs)do g4[4]=1 end end
J.graph,J.nets=nil,nil
if a.st.tl then for C,h in pairs(a.st.tl)do h.mm=nil end end
if c and oe==k then a.news(cQ:get('n_rail')[3],a.st.hero.town,w.pair(c))end
return
end
l.d[o[1]]=a.year()if o[1]=='univ'and bN then w.build(bN,af.by.university,true,1)end
if oe==k then a.news(cQ:get('n_'..o[1])[3],a.st.hero.town)end
w.touch(bN or a.st.towns[1])
end
local function oS(c,u)return(u[3]+w.scan(c).res*u[4])*100,u[5]end
local function z0(c,u)if c.big and c.big[u[1]]then return d(-10904)end
if a.year()<u[2]then return a.F(d(-10905),u[2])end
if w.scan(c).res<u[7]then return a.F(d(-10906),u[7])end
if u[8]=='rail'and not w.rail(c)then return d(-10907)end
end
local function zY(c,u)local al,dK=oS(c,u)c.bw={u[1],dK,al//dK+1}w.touch(c)end
local function Go(c)local z=c.bw[1]c.bw=nil
c.big=c.big or{}c.big[z]=a.year()local u=li[rX[z]]if u[9]then w.build(c,af.by[u[9]],true,1)end
local X=a.st.civ and a.st.civ.of
if X and X.c==c.id then X.appr=V(X.appr+6,0,100)end
if a.Press and a.Press.note then a.Press.note('town',cQ:get('t_'..z)[3],c.id,w.pair(c))else a.news(cQ:get('t_'..z)[3],c.id,w.pair(c))end
w.touch(c)end
local function ct(bk,m5,fa,c,p,bL)p=p or 10
if m5>=fa then
a.pay(bk,{c.id,'folk'},fa,'upkeep')if p<10 and bL%4==0 then p=p+1 end
elseif bL%6==0 and p>0 then p=p-1 end
return p
end
a.on('week',function()local q=a.st
if not q or not q.towns then return end
for C,c in ipairs(q.towns)do
local bL=q.day//7
if c.big then
c.bq=c.bq or{}for C,u in ipairs(li)do
local z=u[1]if c.big[z]then c.bq[z]=ct({c.id,'gov'},c.gov,oS(c,u)//1500,c,c.bq[z],bL)end
end
end
local dV=c.bw
if dV then
if c.gov>=dV[3]then
a.pay({c.id,'gov'},{c.id,'folk'},dV[3],'works')
dV[2]=dV[2]-1
if dV[2]<=0 then Go(c)end
end
end
if c.cap then
local k=jr(c)local l=Z(k)local o=l.c
local bk=a1.stateAcc(c)l.q=l.q or{}for C,u in ipairs(mj)do
local z=u[1]if l.d[z]and u[3]>0 then l.q[z]=ct(bk,c.state,m2(k)*u[3]*100//1500,c,l.q[z],bL)end
end
if o and c.state>=o[3]then
local ad=q.towns[o[4]or c.id]or c
a.pay(bk,{ad.id,'folk'},o[3],'works')o[2]=o[2]-1
if o[2]<=0 then Ep(k,l)end
end
local av=a1.people(c)*3000+30000000
if c.state>av then a.pay(bk,'world',c.state-av,'reserve')end
end
end
end)
a.on('year',function()local q=a.st
if not q or not q.towns then return end
local b=q.hero
local oe=b and jr(a.Hero.town())local X=q.civ and q.civ.of
for C,c in ipairs(q.towns)do
if c.cap then
local k=jr(c)local l=Z(k)a1.stateAcc(c)l.li,l.lo,l.i,l.o=l.i,l.o,0,0
local cg,uw=l.r,g_()-(l.e or 0)local u,al,dK,ad=tK(k,l)if uw>0 then l.r,l.e=L(30,l.r+uw),g_()elseif c.state<0 or l.lo>l.li and c.state<l.li*100 then l.r=L(30,l.r+1)elseif l.r>2 and c.state>l.li*200 and not(u and c.state>=al)then l.r=l.r-1 end
if l.r~=cg and oe==k then
a.news(cQ:get(l.r>cg and(uw>0 and'times'or'up')or'down'),b.town,J.NATIONS[(k+q.seed)%#J.NATIONS+1],l.r)end
if not l.c and u and c.state>=al then
l.c={u[1],dK,al//dK+1,ad and ad.id or c.id}if oe==k then
local ah=a.lower(G(cQ:get('n_'..u[1])[1]))..(ad and' — '..w.name(ad)or'')
a.news(cQ:get('start'),b.town,J.NATIONS[(k+q.seed)%#J.NATIONS+1],ah)end
end
end
if not c.bw and not(X and X.c==c.id)and a5(q.seed,c.id,a.year(),9702)%3==0 then
for C,u in ipairs(li)do
if not z0(c,u)then
local al=oS(c,u)if c.gov>=al*3//2 then zY(c,u)end
break
end
end
end
end
end)local function ap(o)return a.money(o)end
s.screens.works=function()local q=a.st
local c=a.Hero.town()local k=jr(c)local l=Z(k)local bk,bN=a1.stateAcc(c)local X=q.civ and q.civ.of
local ql=X and X.c==c.id and q.hero.town==c.id
local e={{'h',d(-10908)}}e[#e+1]={'t',d(-10909)}e[#e+1]={'r',d(-957),J.natName(k)}
e[#e+1]={'r',d(-7340),l.r..'%'}e[#e+1]={'r',d(-10910),a1.tax(c)..'%'}if bN then
e[#e+1]={'r',d(-10911),bN.state>=0 and ap(bN.state)or d(-10912)..ap(-bN.state)}
if l.li then e[#e+1]={'s',a.F(d(-10913),ap(l.li*100),ap(l.lo*100))}end
e[#e+1]={'s',d(-10914)}end
e[#e+1]={'h',d(-10915)}if l.c then
local r=cQ:get('n_'..l.c[1])local ad=q.towns[l.c[4]]e[#e+1]={'note',a.F(d(-10916),G(r[1])..(l.c[1]=='rail'and ad and' — '..w.name(ad)or''),l.c[2],ap(l.c[3]))}
end
for C,u in ipairs(mj)do
if l.d[u[1]]then
local p=l.q and l.q[u[1]]or 10
e[#e+1]={'s',a.F(d(-10917),G(cQ:get('n_'..u[1])[1]),l.d[u[1]],p,p<4 and d(-10918)or'')}
end
end
local u,al,C,ad=tK(k,l)if u and not l.c then
local r=cQ:get('n_'..u[1])e[#e+1]={'s',a.F(d(-10919),G(r[1]),a.F(G(r[2]),ad and w.name(ad)or''),ap(al))}
end
e[#e+1]={'h',a.F(d(-10920),w.name(c))}e[#e+1]={'r',d(-10921),ap(c.gov)}if c.bw then
e[#e+1]={'note',a.F(d(-10916),G(cQ:get('t_'..c.bw[1])[1]),c.bw[2],ap(c.bw[3]))}
end
for C,u in ipairs(li)do
local r=cQ:get('t_'..u[1])local aL=z0(c,u)if not(aL and a.year()<u[2])then
local al,dK=oS(c,u)e[#e+1]={'h',G(r[1])}e[#e+1]={'s',G(r[2])}if aL then
local p=c.big and c.big[u[1]]and(c.bq and c.bq[u[1]]or 10)e[#e+1]={'s',a.cap(aL)..(p and a.F(d(-10922),c.big[u[1]],p,ap(oS(c,u)//1500))..(p<4 and d(-10923)or'')or'.')}
else
e[#e+1]={'r',d(-10924),a.F(d(-10925),ap(al),dK)}if ql then
local dU=c.bw and d(-10926)or c.gov<al and d(-10927)or nil
e[#e+1]={'b',d(-10928),function()zY(c,u)a.note(a.F(d(-10929),G(r[1])))end,nil,dU}end
end
end
end
if not ql then e[#e+1]={'s',d(-10930)}end
return e
end
local tR=s.screens.office
s.screens.office=function()local e=tR()local X=a.st.civ and a.st.civ.of
return e
end
local lq=s.screens.city
s.screens.city=function()local e=lq()local c=a.Hero.town()local bM={}if c.big then for C,u in ipairs(li)do if c.big[u[1]]then bM[#bM+1]=a.lower(G(cQ:get('t_'..u[1])[1]))end end end
if bM[1]then e[#e+1]={'s',d(-10931)..table.concat(bM,', ')..'.'}end
return e
end
end
do
local a=Sim
local d,G,w,s,af,E=a.L,a.T,a.Town,a.U,a.K,a.Hero
local V,N=a.clamp,math.max
local bU={}a.Hall=bU
local aH=a.data(1681,3,3,nil)bU.KIND=aH
local Bn=a.data(1684,3,3,nil)local function gX(c)local q=a.st
q.crews=q.crews or{}local R=q.crews[c.id]if not R then
R={}for p=1,4 do
local l=a.hash(q.seed,c.id,p,401)local f=p<=2 and 1 or p-1
local v=2+l%9
local mM=l//7%10
R[p]={n=l//11%12+1,s=l//13%12+1,k=f,h=mM,d=v,l=v*(aH:get(f)[6]+(9-mM)*3)//100,x=v*aH:get(f)[7]*(10-mM)//1000}
end
q.crews[c.id]=R
end
return R
end
bU.crews=gX
function bU.crewName(o)return a.People.name(o)..' · '..G(aH:get(o.k)[1])end
function bU.fame(o)local ft=(o.l+2*o.x)*10//N(1,o.d)return a.F(d(-10941),o.d,o.l,o.x)
..(o.d<3 and d(-10942)or ft<=2 and d(-10943)or ft<=6 and d(-10944)or d(-10945))end
function bU.price(o,aI,W)return aI*aH:get(o.k)[3]//100*(100-(W and o.cut or 0))//100 end
function bU.done(o,cH,q0)o.d=o.d+1
if cH then o.l=o.l+1 end
if q0 then o.x=o.x+1 end
o.cut=nil
end
function bU.late(o)return a.rnd(100)<=aH:get(o.k)[6]+(9-o.h)*3 end
function bU.skimp(o)return a.rnd(1000)<=aH:get(o.k)[7]*(10-o.h)end
local function mV(c)
local X=a.st.civ and a.st.civ.of
return X and X.c==c.id and a.st.hero.town==c.id and X
end
local function kb(c,f,g)local aQ=w.ownerOf(g)if aQ==2 then return'hero'end
if mV(c)and(aQ==1 or f.id=='church')then return'gov'end
end
bU.payer=kb
bU.mayorHere=mV
local function m5(c,aw)return aw=='hero'and a.st.hero.cash or c.gov end
bU.purse=m5
local function bk(c,aw)return aw=='hero'and'hero'or{c.id,'gov'}end
bU.acc=bk
local function oB(c,f)return N(500,w.cost(c,f)//10)end
bU.razeCost=oB
function bU.canRaze(c,f,g,j)if w.ownerOf(g)==2 then return not(a.Biz and a.Biz.of(c,j))end
return mV(c)and w.ownerOf(g)==1
end
a.on('week',function()local q=a.st
if not q or not q.towns then return end
for C,c in ipairs(q.towns)do
if c.rp then
for j,l in pairs(c.rp)do
local f,g=w.at(c,j)local a2=g and w.condOf(g)or 0
local o=gX(c)[l[3]]or gX(c)[2]local x=aH:get(o.k)local aw=l[4]==1 and'hero'or'gov'if not f or a2==0 or a2>=l[1]or w.stageOf(g)==1 or aw=='hero'and w.ownerOf(g)~=2 then c.rp[j]=nil
else
local aA=w.fix(c,j)*x[3]//100*(100-(l[5]or 0))//100//x[4]
if m5(c,aw)>=aA then
a.pay(bk(c,aw),{c.id,'folk'},aA,'repair')l[2]=l[2]+1
if l[2]==1 and not l[6]and bU.late(o)then l[2]=0;l[6]=1 end
if l[2]>=x[4]then
l[2]=0
local by=a2+1
if by>=l[1]then
c.rp[j]=nil
local q0=bU.skimp(o)local hz=a.People.name(o)
if q0 then by=a2;a.news({'2h2','2h2'},c.id,{hz,hz},f.name,by)else a.news({'2h3','2h3'},c.id,f.name,by)end
bU.done(o,l[6],q0)end
local p=w.setCond(c.plots[j],by)if w.stageOf(p)==2 and by>=3 then p=p&~(3<<6)&~(255<<8)end
c.plots[j]=p
w.touch(c)end
end
end
end
if not next(c.rp)then c.rp=nil end
end
end
end)local function t5(f,o)return N(1,af.weeks(f)//3)*aH:get(o.k)[5]//100+1 end
local function qL(c,j,f,k)local g=c.plots[j]local aw=w.condOf(g)==0 and w.ownerOf(g)~=2 and mV(c)and'gov'or kb(c,f,g)if not aw then return end
local o=gX(c)[k]or gX(c)[3]local al=bU.price(o,oB(c,f),aw=='hero')if m5(c,aw)<al then a.note(aw=='hero'and d(-10948)or d(-10949));return end
if w.condOf(g)>0 and w.stageOf(g)~=2 then w.close(c,j,'razed')end
a.pay(bk(c,aw),{c.id,'folk'},al,'build')if c.rp then c.rp[j]=nil end
local b=a.st.hero
if b.home and b.home.town==c.id and b.home.plot==j then b.home=nil end
local cH=bU.late(o)c.rz=c.rz or{}
c.rz[j]={t5(f,o)+(cH and 1+a.rnd(2)or 0),k,cH,w.ownerOf(g)==2 or nil}local X=mV(c)local sz=f.cat=='care'or f.id=='church'or f.id=='park'if X and w.ownerOf(g)~=2 then
X.appr=V(X.appr-(sz and 6 or 1),0,100)a.news({'2h6','2h6'},c.id,w.pair(c),f.name)
end
a.note(a.F(d(-10951),a.People.name(o),t5(f,o)))while s.stack[#s.stack]and(s.stack[#s.stack][1]=='house'or s.stack[#s.stack][1]=='repair')do s.back()end
end
function bU.razing(c,j)return c.rz and c.rz[j]end
a.on('week',function()local q=a.st
if not q or not q.towns then return end
for C,c in ipairs(q.towns)do
if c.rz then
for j,l in pairs(c.rz)do
l[1]=l[1]-1
if l[1]<=0 then
c.rz[j]=nil
local f=w.at(c,j)c.plots[j]=l[4]and 2<<16 or 0
w.touch(c)bU.done(gX(c)[l[2]]or gX(c)[3],l[3])if f then a.news({'2h8','2h8'},c.id,f.name)end
end
end
if not next(c.rz)then c.rz=nil end
end
end
end)function bU.panel(c,j,f,g,m)
local ct,ay
if f.pub and a.Civic and a.Civic.keep then ct,ay=a.Civic.keep(c,f)end
local n
if ct then
n=a.F(d(-10953),ay,ct)..' '..(ct<100 and d(-10954)or ct>100 and d(-10955)or'')
elseif w.ownerOf(g)==2 then n=d(-10956)elseif kb(c,f,g)then n=d(-10957)
elseif f.pub then n=d(-10958)else n=d(-10959)end
local r=a.House.wallOf(c,j)
local zb=bU.razing(c,j)if zb then for p,dz in ipairs(s.wrap(a.F(d(-10960),zb[1]),16,448))do s.text(16,m+(p-1)*20,dz,16)end;return end
n=a.F(d(-10961),a.money(w.price(c,j)))..(r and a.F(d(-10962),a.lower(G(a.House.walls():get(r)[1])))or'')..n
for p,dz in ipairs(s.wrap(n,16,448))do if p<=2 then s.text(16,m+(p-1)*20,dz,16)end end
local l=c.rp and c.rp[j]if l then s.text(16,m+42,a.F(d(-10963),l[1]),16)end
if kb(c,f,g)then
local wd=bU.canRaze(c,f,g,j)
s.btn(8,m+64,wd and 228 or 464,54,d(-1524),function()s.go('repair',{t=c.id,i=j})end,true)if wd then s.btn(244,m+64,228,54,d(-1526),function()s.go('hall_raze',{t=c.id,i=j})end)end
end
end
function bU.crewRows(e,c,aI,dR,EJ,aw)
for k,o in ipairs(gX(c))do
e[#e+1]={'b',(dR==k and'[x]  'or'[  ]  ')..bU.crewName(o),function()EJ(k)end,a.money(bU.price(o,aI,aw=='hero'))}e[#e+1]={'s',G(aH:get(o.k)[2])..' '..bU.fame(o)..(aw=='hero'and o.cut and a.F(d(-10964),o.cut)or'')}
end
local o=gX(c)[dR]if o then e[#e+1]={'b',a.F(d(-10965),a.People.name(o)),function()s.go('crew',{t=c.id,n=dR})end}end
end
s.screens.crew=function(i)local c=i and a.st.towns[i.t]if not c then return{{'h',d(-10966)}}end
local R=gX(c)i.n=V(i.n or 1,1,#R)local q,b=a.st,a.st.hero
local o,bL=R[i.n],a.st.day//7
local e={{'h',a.People.name(o)},{'s',a.cap(G(aH:get(o.k)[1]))..' · '..w.name(c)}}e[#e+1]={'t',bU.fame(o)}e[#e+1]={'t',o.met==bL and G(Bn:get(o.h>=7 and 1 or o.h>=4 and 2 or 3))or d(-10967)}
if o.cut then e[#e+1]={'s',a.F(d(-10968),o.cut)}end
local cH=q.min+30>a.DAY and d(-10969)e[#e+1]={'b',d(-10970),function()q.min=q.min+30;o.met=bL end,d(-10971),
o.met==bL and d(-10972)or cH or nil}e[#e+1]={'b',d(-10973),function()o.tried=bL
if a.rnd(10)+E.q(5)*2+(b.fame and b.fame[c.id]or 0)//20>=6 then
o.cut=4+a.rnd(4)+(9-o.h)//2
a.note(a.F(d(-10974),o.cut))
else a.note(d(-10975))end
end,nil,o.cut and d(-10976)or o.tried==bL and d(-10977)or nil}return e
end
local bE={}
local function gb()return{{'h',d(-10978)}}end
s.screens.repair=function(i)local q=a.st
if not(i and i.t and q.towns[i.t])then return gb()end
local c,j=q.towns[i.t],i.i
local f,g=w.at(c,j)if not f or w.condOf(g)==0 or bU.razing(c,j)then return gb()end
local a2,aw=w.condOf(g),kb(c,f,g)local I=c.id*1000+j
if bE.key~=I then bE={key=I,v=10,f=3}end
bE.v=V(bE.v,math.min(a2+1,10),10)local e={{'h',a.F(d(-10979),G(f.name))}}e[#e+1]={'bar',d(-971),a2*10,a2}
if a2<9 then e[#e+1]={'slide',d(-10980),bE.v-a2,10-a2,function(y)bE.v=a2+y end,bE.v..'/10',tostring(a2+1),'10'}end
e[#e+1]={'s',d(-10981)}
local l=c.rp and c.rp[j]if l then e[#e+1]={'note',a.F(d(-10982),l[1],bU.crewName(gX(c)[l[3]]or gX(c)[2]))}end
if not aw then e[#e+1]={'t',d(-10983)};return e end
local gM=bE.v-a2
local o=gX(c)[bE.f]local x=aH:get(o.k)local K=bU.price(o,w.fix(c,j),aw=='hero')//x[4]*x[4]*gM
e[#e+1]={'r',d(-940),a.money(K)..(aw=='hero'and d(-10984)or d(-10985))}
e[#e+1]={'r',d(-10986),a.F(d(-10987),gM*x[4])}local df=gM<=0 and d(-10988)or m5(c,aw)<K and(aw=='hero'and d(-10989)or d(-6565))or nil
e[#e+1]={'b',a.F(d(-10990),bE.v),function()c.rp=c.rp or{}c.rp[j]={bE.v,0,bE.f,aw=='hero'and 1 or nil,aw=='hero'and o.cut or nil}a.note(a.F(d(-10991),a.People.name(o),bE.v,gM*x[4]))
end,nil,df}if l then e[#e+1]={'b',d(-10992),function()c.rp[j]=nil;if not next(c.rp)then c.rp=nil end end}end
e[#e+1]={'h',d(-10993)}bU.crewRows(e,c,w.fix(c,j)*N(1,gM),bE.f,function(k)bE.f=k end,aw)
return e
end
local ne={}s.screens.hall_raze=function(i)if not(i and i.t and a.st.towns[i.t])then return gb()end
local c=a.st.towns[i.t]local f,g=w.at(c,i.i)if not f then return gb()end
if bU.razing(c,i.i)then return{{'h',G(f.name)},{'t',a.F(d(-10994),c.rz[i.i][1])}}end
local b2=w.ownerOf(g)==2
local aw=b2 and'hero'or'gov'local sz=not b2 and w.condOf(g)>0 and(f.cat=='care'or f.id=='church'or f.id=='park')if ne.key~=c.id*1000+i.i then ne={key=c.id*1000+i.i,n=3}end
local o=gX(c)[ne.n]local e={{'h',a.F(d(-10995),G(f.name))},
{'s',(b2 and d(-10996)or d(-10997))
..(sz and d(-10998)or'')},{'h',d(-10999)}}bU.crewRows(e,c,oB(c,f),ne.n,function(k)ne.n=k end,aw)e[#e+1]={'r',d(-10986),a.F(d(-11000),t5(f,o))}
e[#e+1]={'b',a.F(d(-11001),a.money(bU.price(o,oB(c,f),aw=='hero'))),function()s.back();qL(c,i.i,f,ne.n)end}return e
end
s.spotMore[#s.spotMore+1]=function(e,c,j)local f,g=w.at(c,j)if not f then return end
if w.condOf(g)==0 then
if w.ownerOf(g)==2 or mV(c)and w.ownerOf(g)==1 then
e[#e+1]={'b',a.F(d(-11002),a.money(oB(c,f))),function()s.go('hall_raze',{t=c.id,i=j})end}end
end
if w.condOf(g)==0 or w.stageOf(g)==1 then return end
if f.cap==0 and a.House and a.House.drawn(f)then
e[#e+1]={'b',f.open and d(-11003)or d(-11004),function()s.go('house',{t=c.id,i=j})end}end
if bU.razing(c,j)then e[#e+1]={'s',a.F(d(-10960),c.rz[j][1])}
elseif kb(c,f,g)then
local aJ={'g',{d(-1524),function()s.go('repair',{t=c.id,i=j})end}}if bU.canRaze(c,f,g,j)then aJ[3]={d(-1526),function()s.go('hall_raze',{t=c.id,i=j})end}end
e[#e+1]=aJ
end
end
end
do
local a=Sim
local d,ag,af,J,w,E,s=a.L,a.F,a.K,a.W,a.Town,a.Hero,a.U
local V,L,N,a5=a.clamp,math.min,math.max,a.hash
local is={}a.Life=is
local function sK()local q,b=a.st,a.st.hero
local c=b and q.towns[b.town]local _=a.Press and a.Press.active
local m,F,K=a.year(),{},5
local function aa(y,dt,dx)K=K+y;F[#F+1]={y,{dt,dx}}end
if _ and c then
if _('war',c.id)then aa(200,'война','the war')end
if _('harvest',c.id)then aa(15,'неурожай','the failed harvest')end
if _('crisis',c.id)then aa(-30,'кризис','the crisis')end
if _('boom',c.id)then aa(5,'хорошие времена','the good times')end
end
if m>=1930 and m<1936 then aa(-20,'великая депрессия','the depression')end
if m>=1939 and m<1947 then aa(30,'карточки и дефицит','rationing and shortages')end
local bN=c and a.Towns and a.Towns.capital and a.Towns.capital(c)
if bN and(bN.state or 0)<0 then aa(15,'долги казны страны','the country\'s debts')end
return K,F
end
is.drivers=sK
local function gp()local q=a.st
if not q or not q.hero then return end
q.px,q.wx=q.px or 10000,q.wx or 10000
local i=sK()local v=q.px*i//48000
if v==0 and i>0 and a5(q.seed,q.day,9801)%48000<q.px*i%48000 then v=1 end
q.px=V(q.px+v,5000,90000)local fu=q.px-q.wx
q.wx=q.wx+(fu>0 and(fu+11)//12 or fu<0 and fu//24 or 0)end
a.on('week',gp)a.on('year',function()local q=a.st
if not q or not q.hero then return end
local xZ,b6=q.lpx or 10000,q.lwx or 10000
local g,r=q.px or 10000,q.wx or 10000
q.lpx,q.lwx=g,r
local sJ,sL=(g-xZ)*1000//xZ,(r-b6)*1000//b6
if sJ>=30 or sJ<=-10 then
a.news({'2hz','2hz'},0,is.pct(sJ),is.pct(sL))
end
end)function is.pct(y)local i=math.abs(y)return(y>0 and'+'or y<0 and'-'or'')..i//10 ..(i%10>0 and(a.ru and','or'.')..i%10 or'')..' %'end
local nt=w.wage
function w.wage(c,aI)return a.wx(nt(c,aI))end
local BI=4
local function cO(c,j)
local v,o=(j-1)//36,(j-1)%36
local h,m=o%6,o//6
local y=0
for b5=-1,1 do
for b1=-1,1 do
local ep,cK=h+b1,m+b5
if(b1~=0 or b5~=0)and ep>=0 and ep<6 and cK>=0 and cK<6 then
local f,g=w.at(c,v*36+cK*6+ep+1)if f then
if w.condOf(g)==0 or w.stageOf(g)==2 then y=y-3
elseif w.stageOf(g)==0 then
if f.id=='park'then y=y+8
elseif f.cat=='prod'then y=y-(f.jobs>=40 and 8 or 4)elseif f.cat=='fun'or af.retail(f)then y=y+2 end
end
end
end
end
end
return V(y,-24,20)end
local function yb(j)local v,o=(j-1)//36,(j-1)%36
if v>0 then return-BI*v end
local l=math.abs(2*(o//6)-5)+math.abs(2*(o%6)-5)
return l<=2 and 15 or l<=4 and 8 or l<=6 and 3 or 0
end
local function uy(c)local y=0
local u=a.Civic and a.Civic.econ and a.Civic.econ(c)y=y+(u==1 and 10 or u==3 and-8 or u==4 and-20 or 0)local cn=a.Civic and a.Civic.scales and a.Civic.scales(c)if cn then y=y+((cn.safe or 5)-5)*3 end
if a.Towns and a.Towns.gone and a.Towns.gone(c)then y=y-40 end
if a.Towns and a.Towns.sick and a.Towns.sick(c)then y=y-5 end
return y
end
is.townPart=uy
function w.spot(c,j)if not(a.st and j and c.plots[j])then return 100 end
local bL=a.st.day//7
local zg=w.scan(c)
local o=zg.spot
if not o or o.w~=bL then o={w=bL,town=uy(c)};zg.spot=o end
local y=o[j]if not y then
local v=w.wardOf(j)if not o[-v]then o[-v]=(a.Civic.wardInfo(c,v).prestige-5)*2 end
y=V(100+yb(j)+cO(c,j)+o.town+o[-v],40,165)o[j]=y
end
return y
end
function is.why(c,j)local F={}local A,k,z1=yb(j),cO(c,j),uy(c)local yM=a.Civic.wardInfo(c,w.wardOf(j)).prestige
if yM>=7 then F[#F+1]=d(-11006)elseif yM<=3 then F[#F+1]=d(-11007)end
if A>=8 then F[#F+1]=d(-11008)elseif A<0 then F[#F+1]=d(-11009)end
if k>=6 then F[#F+1]=d(-11010)elseif k<=-6 then F[#F+1]=d(-11011)end
if z1>=8 then F[#F+1]=d(-11012)elseif z1<=-8 then F[#F+1]=d(-11013)end
return F
end
local ua=w.rent
function w.rent(c,f,j)
local y=ua(c,f,j)if not j then return y end
local fB=w.spot(c,j)return y*fB//100
end
a.on('week',function()local q=a.st
if not(q and q.towns and a.Towns and a.Towns.outbreak)then return end
local m=a.year()for C,i in ipairs(q.towns)do
local l=q.tl and q.tl[i.id]
if l and l.sick and l.sick>=2 then
for C,e in ipairs(q.towns)do
local kY=q.tl and q.tl[e.id]if e~=i and not(kY and(kY.sick or kY.sy==m))and w.pop(e)>=30 then
local v=J.dist(i.cells[1],e.cells[1])local id=w.rail(i)and w.rail(e)if v*J.KM<=40 or id and v*J.KM<=120 then
local cn=a.Civic and a.Civic.scales and a.Civic.scales(e)local Dn=cn and(cn.care or 4)+(cn.clean or 5)or 9
local aX=V(130-Dn*6,15,130)//(1+v//(id and 8 or 4))if a5(q.seed,q.day,i.id*97+e.id,9802)%1000<aX then a.Towns.outbreak(e,l.sk,i)end
end
end
end
end
end
end)function is.fuel(b)local ab=b.home
if not ab or not ab.own or b.dead or b.jail or b.army or not a.winter()then return 0 end
local c=a.st.towns[ab.town]local f=c and w.at(c,ab.plot)return f and a.px(100+L(f.cap,30)*8)or 0
end
a.on('week',function()
local b=a.st and a.st.hero
local K=b and is.fuel(b)or 0
if K==0 then return end
local c=a.st.towns[b.home.town]local dJ=L(K,b.cash)if dJ>0 then a.pay('hero',{c.id,'biz'},dJ,'fuel')end
if dJ<K then b.mood=N(0,b.mood-6);a.news({'2i6','2i6'},0)end
end)local wX=s.screens.era
if wX then
s.screens.era=function(...)local e=wX(...)local q=a.st
local g,r=q.px or 10000,q.wx or 10000
local C,aL=sK()local R={}for C,u in ipairs(aL)do R[#R+1]=a.T(u[2])end
table.insert(e,2,{'r',d(-11015),is.pct((g-10000)//10)})
table.insert(e,3,{'r',d(-11016),is.pct((r-10000)//10)})table.insert(e,4,{'s',#R>0 and ag(d(-11017),table.concat(R,', '))or d(-11018)})
return e
end
end
end
do
local a=Sim
local d,s,T,aP,_,U=a.L,a.U,a.A,a.Hero,a.People,a.Check
local O={}a.Archive=O
local cZ={{'2iB','2iB'},{'2iC','2iC'},{'2iD','2iD'},{'2iE','2iE'},{'2iF','2iF'},{'2iG','2iG'}}
local k8={75,350,270,180,20,10}local dn={{'2iH','2iH'},{'2iI','2iI'},{'2iJ','2iJ'},{'2iK','2iK'}}function O.keep(z,g)local b=a.st.hero
b.keeps=b.keeps or{}if b.keeps[z]then return end
b.keeps[z]={day=a.st.day,town=b.town,status=1,gen=0,who=g and{n=g.n,s=g.s,f=g.f,name=g.name}or nil}
a.news({'2iL','2iL'},0,cZ[z])end
function O.inherit(az,b)b.books=az.books
for j,l in pairs(az.keeps or{})do
if l.status==1 then
b.keeps=b.keeps or{}b.keeps[j]={day=l.day,town=l.town,status=1,gen=l.gen+1,who=l.who}
end
end
end
local function nL(b,z)local l=b.keeps and b.keeps[z]return l and l.status==1 and l
end
local function bz(b,g)for C,p in ipairs(b.pp)do if g==p and g.town==b.town then return true end end
end
local function cP(j)return a.px(k8[j])end
T.register('souvenir','archive',{'2iM','2iM'},{mins=20,
test=function(b,c,j,h)if not h or not nL(b,h.id)then return d(-11031)end
if h.to then
if not bz(b,h.to)then return d(-11032)end
elseif c.biz<cP(h.id)then return d(-11033)end
end,run=function(b,c,j,h)local l=nL(b,h.id)if h.to then
l.status=3
a.Memory.remember(h.to,'help')h.to.rel=math.min(100,h.to.rel+12);a.Self.mark('generous')return d(-11034)end
l.status=2
a.pay({c.id,'biz'},'hero',cP(h.id),'sale')
a.Mind.change(b,5)return a.T(cZ[h.id])..' +'..a.money(cP(h.id))end})local function wA(j,g)local h={id=j,to=g}local aU=g and d(-11035)or d(-823)return{'b',g and _.name(g)or aU,function()s.ask(aU..'?',a.T(cZ[j])..' · '..(g and _.name(g)or a.money(cP(j))),aU,function()
local C,dI=T.run(T.by.souvenir,nil,h)return dI
end)end,not g and a.money(cP(j))or nil,T.can(T.by.souvenir,nil,h)}end
s.screens.keeps=function()local b=a.st.hero
local e={{'h',d(-11036)},{'s',d(-11037)}}
if not b.keeps then e[#e+1]={'t',d(-11038)}end
for j,aU in ipairs(cZ)do
local l=b.keeps and b.keeps[j]if l then
e[#e+1]={'b',a.T(aU),function()s.go('keepsake',j)end,a.T(dn[l.status])}
e[#e+1]={'s',a.st.y0+l.day//336 ..' · '..a.Town.name(a.st.towns[l.town])}end
end
return e
end
s.screens.keepsake=function(j)local b=a.st.hero
local l=b.keeps and b.keeps[j]if not l then return s.screens.keeps()end
local e={{'h',a.T(cZ[j])},{'r',a.Town.name(a.st.towns[l.town]),tostring(a.st.y0+l.day//336)},
{'r',a.T(dn[l.status]),a.F(d(-11039),l.gen)}}if l.who then e[#e+1]={'t',_.name(l.who)}end
if nL(b,j)then
e[#e+1]=wA(j)e[#e+1]={'s',d(-11040)}for C,g in ipairs(b.pp)do if g.town==b.town then e[#e+1]=wA(j,g)end end
end
return e
end
a.Scene.def('bundle',{t={'2iX','2iX'},x=function(i)return a.F(d(-11042),a.T(cZ[i.i]))end,
o={{{'2iZ','2iZ'},function()aP.fx({energy=-20});return d(-11044)end,can=function()if a.st.hero.energy<20 then return d(-11045)end end},
{{'2ic','2ic'},function(i)local g=a.Secret.find({uid=i.uid})if g then g.rel=math.max(0,g.rel-4)end
return d(-11047)end,can=function(i)
local g=i.uid and a.Secret.find({uid=i.uid})if not g or g.town~=a.st.hero.town or g.rel<40 then return d(-11048)end
end},{{'2if','2if'},function(i)local l=nL(a.st.hero,i.i)if l then l.status=4;a.Mind.change(a.st.hero,6)end
return d(-11050)end}}})local Gn={'speech','talk','money','med','law','cook','eng','surv'}local function eX(j)return Gn[j-47]end
local function FP(b)return b.home and b.home.town==b.town and a.Town.isOpen(aP.town(),b.home.plot)end
T.register('shelve','archive',{'2ih','2ih'},{home=true,mins=10,test=function(b,c,j,k)if not k or not eX(k)or not a.Things.has(k)or b.books and b.books[k]then return d(-11052)end
end,run=function(b,c,j,k)
a.Things.take(k);b.books=b.books or{};b.books[k]=true
return a.Things.name(k)..d(-11053)end})T.register('studybook','archive',{'2ik','2ik'},{home=true,mins=90,tire=6,once=true,test=function(b,c,j,k)if not k or not eX(k)or not(b.books and b.books[k])then return d(-11055)end
end,run=function(b,c,j,k)local eV=eX(k)local jn=U.learn(eV,3,'book')b.reading=b.reading or{};b.reading[k]=(b.reading[k]or 0)+1
a.Mind.change(b,-4)return a.T(U.SK[U.SKBY[eV]][2])..' +'..jn..d(-11056)end})local function xJ(b,k)return(b.reading and b.reading[k]or 0)>=3 end
T.register('booktalk','archive',{'2in','2in'},{mins=45,tire=3,once=true,test=function(b,c,j,h)if not h or not xJ(b,h.id)or not bz(b,h.p)then return d(-11058)end
if(h.p.discuss or 0)>a.st.day then return d(-11059)end
end,run=function(b,c,j,h)local g,eV=h.p,eX(h.id)local l,k,a3=U.roll({s={4,5},sk=eV,p=g,dom='social'},'book'..h.id)g.discuss=a.st.day+7
if l>=0 then
g.rel=math.min(100,g.rel+6);a.Memory.remember(g,'studyGroup');U.learn(eV,3,'teacher')else a.Mind.change(b,2)end
return U.say(l,k,a3)end})s.screens.shelf=function()local b=a.st.hero
local e={{'h',d(-11060)},{'s',d(-11061)}}
if not FP(b)then e[#e+1]={'note',d(-11062)}end
local dj=false
for k=48,55 do
local eV=eX(k)if b.books and b.books[k]then
dj=true
e[#e+1]=s.action('studybook',nil,k,a.Things.name(k),a.T(U.SK[U.SKBY[eV]][2])..' · '..(b.reading and b.reading[k]or 0))
elseif a.Things.has(k)then
dj=true;e[#e+1]=s.action('shelve',nil,k,a.Things.name(k),d(-11051))end
end
if not dj then e[#e+1]={'t',d(-11063)}end
e[#e+1]={'b',d(-4011),s.link('shop')}
return e
end
s.personMore[#s.personMore+1]=function(e,g)local b=a.st.hero
if not b.reading or g.town~=b.town then return end
for k=48,55 do
if xJ(b,k)then e[#e+1]=s.action('booktalk',nil,{id=k,p=g},a.Things.name(k),d(-11064))end
end
end
function O.rows(e)
e[#e+1]={'g',{d(-11036),s.link('keeps')},{d(-45),s.link('shelf')}}end
a.on('week',function()local q,b=a.st,a.st.hero
if b.dead or b.jail or b.army or q.way then return end
if q.mil and q.mil.vet and(q.mil.vet.m or 0)>0 then O.keep(4)end
if q.day%28~=0 or not b.keeps or b.home or a.Scene.waiting()>0 or not a.Town.rail(aP.town())then return end
if a.hash(q.seed,q.day,94)%12~=0 then return end
for j=1,#cZ do
if nL(b,j)then
local i={i=j}for C,g in ipairs(b.pp)do if g.rel>=40 and g.town==b.town then i.uid=a.Memory.id(g);break end end
a.Scene.push('bundle',i);break
end
end
end)end
do
local a=Sim
local d,s,aP,G,T=a.L,a.U,a.Hero,a.Town,a.A
local O={}a.Bio=O
function O.record(b,lr,K)local r=a.st.wk
local l=r and(r.pending or(r.rem or 0)>0 and r.report)if l and b==a.st.hero then
local I=lr and'outflow'or'inflow'if not r.pending then I='pause'..I end
l[I]=(l[I]or 0)+K
end
local f=lr and'spentLife'or'earnedLife'local y=b[f]or{0,0}local dQ=y[2]+K%100000000
y[1],y[2]=y[1]+K//100000000+dQ//100000000,dQ%100000000
b[f]=y
end
local function ap(y)if y and y[1]>0 then return'$'..y[1]..string.format('%06d.%02d',y[2]//100,y[2]%100)end
return a.money(y and y[2]or 0)end
function O.post(b)local B=b.job
if not B then return end
b.posts=b.posts or{}local P=b.posts
local ee=P[#P]local f=G.at(a.st.towns[B.town],B.plot)if not f or ee and ee.k==f.id and ee.tier==B.tier and ee.town==B.town and ee.plot==B.plot then return end
if#P==10 then table.remove(P,1)end
P[#P+1]={town=B.town,k=f.id,plot=B.plot,tier=B.tier,day=a.st.day}end
local function mN(q)local b=q.hero
if not b then return end
b.sinceBio=b.sinceBio or q.day
b.startTown=b.startTown or b.town
b.settled=b.settled or(b.home and b.home.town or b.town)
end
O.init=mN
a.on('load',mN)a.on('begin',function()mN(a.st);O.post(a.st.hero)end)function O.event(M)local b=a.st.hero
b.periods=b.periods or{}b.periods[M]=(b.periods[M]or 0)+1
end
local function aJ(e,dt,dx,y)e[#e+1]={'r',d(dt,dx),tostring(y)}end
s.screens.biography=function()local q,b=a.st,a.st.hero
local e={{'h',aP.name()},{'s',a.Secret.title(b)}}aJ(e,'Возраст','Age',aP.age())aJ(e,'Происхождение','Origin',a.Story.originTitle()or G.name(q.towns[b.born or b.startTown or b.town]))aJ(e,'Образование','Education',b.edu..'/3')
aJ(e,'Смен за жизнь','Shifts worked',b.shifts)aJ(e,'Построено','Buildings built',b.built or 0)for C,B in ipairs(b.posts or{})do
local c=q.towns[B.town]e[#e+1]={'s',(q.y0+B.day//336)..' · '..G.name(c)..' · '..a.Work.postName(B.k,B.plot,B.tier,q.y0+B.day//336)}
end
e[#e+1]={'s',a.F(d(-11065),q.y0+(b.sinceBio or q.day)//336)}aJ(e,'Получено','Received',ap(b.earnedLife))aJ(e,'Потрачено','Spent',ap(b.spentLife))
aJ(e,'Деньги и вклад','Cash and savings',a.money(b.cash+b.bank))aJ(e,'Дети','Children',#(q.fam and q.fam.kids or{}))aJ(e,'Знакомые','Contacts',#b.pp)local ar
for C,g in ipairs(b.pp)do if not ar or g.rel>ar.rel then ar=g end end
if ar then
aJ(e,'Самый близкий','Closest contact',a.People.name(ar))
if b.dead and ar.rel>=60 then e[#e+1]={'s',a.F(d(-11066),a.People.name(ar))}end
end
aJ(e,'Спасено жизней','Lives saved',a.Check.n('saved'))aJ(e,'Выпущено учеников','Pupils taught',a.Check.n('taught'))
aJ(e,'Сдержано обещаний','Promises kept',a.Check.n('kept'))aJ(e,'Судебные дела','Legal cases',b.cases or 0)for C,z in ipairs(a.Press.history)do
local k=b.periods and b.periods[z]if k then e[#e+1]={'r',a.T(a.Press.KINDS:get(z).t),tostring(k)}end
end
if b.dead then aJ(e,'Причина смерти','Cause of death',a.T(aP.CAUSE[b.dead.cause]or aP.CAUSE.ill))end
e[#e+1]={'g',{d(-11067),s.link('deeds')},{d(-11068),s.link('chapters')},{d(-11069),s.link('perks')},{d(-11070),s.link('rep')}}return e
end
local function wM(b)if b.home and b.home.town==b.town then return a.Civic.wardInfo(aP.town(),G.wardOf(b.home.plot))end
end
function O.speed(b)local k,je=0,false
for C,g in ipairs(b.pp)do
if g.town==b.town then k=k+1;je=je or g.kin or g.mate end
end
return 1+math.min(2,k)+(je and 2 or 0)+(b.job and b.job.town==b.town and 1 or 0)+((b.fame and b.fame[b.town]or 0)>=20 and 1 or 0)+(b.cash+b.bank>=1000 and 1 or 0)
end
function O.adjust()local b,q=a.st.hero,a.st
if not b or b.dead or b.jail or b.army or q.way then return end
if not b.home or b.home.town~=b.town or b.homeDay==q.day then return end
b.homeDay=q.day
if b.settled~=b.town then
b.settled,b.adjust=b.town,56
a.news({'2i-','2i-'},0,G.pair(aP.town()))
end
if(b.adjust or 0)>0 then
b.adjust=math.max(0,b.adjust-O.speed(b))if b.adjust==0 then
a.Mind.change(b,-10);a.Self.fame(b.town,2)a.news({'2j0','2j0'},0,G.pair(aP.town()))elseif q.day%7==0 then a.Mind.change(b,5)end
end
if q.day%28~=0 then return end
local p=wM(b)if p.clean<=3 then aP.fx({clean=-6})elseif p.clean>=8 then aP.fx({clean=5})end
if p.safe<=3 then a.Mind.change(b,4)end
if p.prestige>=7 and#b.pp<a.People.MAX()then a.People.chance(aP.town(),b.home.plot,35)end
end
a.on('night',O.adjust)function O.penalty(b,c)return b.settled==c.id and(b.adjust or 0)>0 and((b.adjust+9)//10)or 0
end
T.register('neighbours','relocate',{'2j1','2j1'},{home=true,once=true,mins=60,tire=6,run=function(b,c)
local p=wM(b)if b.settled==b.town and(b.adjust or 0)>0 then b.adjust=math.max(1,b.adjust-5)end
local g=a.People.chance(c,b.home.plot,math.min(90,35+p.services*4+p.prestige*2))if g then g.rel=math.min(100,g.rel+6);return a.People.name(g)end
a.Mind.change(b,-2)
return d(-11074)end})function O.rows(e,b)if b.settled==b.town and(b.adjust or 0)>0 then
e[#e+1]={'bar',d(-11075),(56-b.adjust)*100//56}e[#e+1]={'s',a.F(d(-11076),(b.adjust+O.speed(b)-1)//O.speed(b))}
end
e[#e+1]={'b',d(-8739),s.link('wards')}if b.home and b.home.town==b.town then e[#e+1]=s.action('neighbours')end
end
end
do
local a=Sim
local s,J,E,w,d=a.U,a.W,a.Hero,a.Town,a.L
local vk='simlang.txt'function a.setLang(dt)a.ru=dt
if ctx and ctx.storage then pcall(function()ctx.storage:write(vk,dt and'ru'or'en')end)end
s.page=1
end
local function fg(Ek)local e=ctx and ctx.budget;if e and e.extend then pcall(e.extend,e,Ek or 4000)end end
local function ts(a8)if not(ctx and ctx.after)then return false end
local ac,l,u=pcall(function()return ctx:after(30,a8)end)return ac and l~=false and not u
end
function s.prepare()local av=s.stack[#s.stack]local bK=av and s.heavy[av[1]]if not bK or s.busy then return end
local fQ,fC=bK()if not fQ then return end
local function dk()fg(30000)if not s.busy then return end
local ac,b8=a.Log.call('timer '..tostring(fC),fQ)s.busy,s.busyGo=nil,nil
if not ac then a.err=b8;a.note(tostring(b8))else s.prepare()end
s.redraw()
end
s.busy,s.busyGo=fC,dk
if not ts(dk)then dk()end
end
function a.begin(cX,yB,aw,qv,cz,oq)local cf=(ctx and ctx.clock and ctx.clock.millis and math.tointeger(ctx.clock:millis()//1)or 1)%1000000+cX
if cz and cz~=''then cf=tonumber(cz)+cX*1000000 end
J.size(a.Create and a.Create.size)a.prepareSave()local bY=J.make(cf,cX,oq)s.home('gen',20)local function hs()local q=a.st
q.level=a.Create.level or 2
local fz={}for z,c in ipairs(q.towns)do fz[#fz+1]={z,w.pop(c)}end
table.sort(fz,function(i,e)return i[2]<e[2]end)
local z=yB==3 and 1 or yB==2 and fz[#fz*3//4][1]or fz[#fz//4][1]if qv and a.Story then a.Story.begin(qv,aw);a.Create.p=nil
else
E.new(z,aw)a.news({'2j5','2j5'},z,w.pair(q.towns[z]))
end
a.TownArt.forget();a.Map.forget();a.Map.center,a.Map.sel,a.Map.trace,a.Map.pin=nil,nil,nil,nil
a.fire('begin')a.save()s.home('hero')if a.Story then a.Story.tick()end
end
local nu,w6=false,a.memKB()local dk
local function oQ()if not nu or a.genTap~=oQ then return end
nu=false
local ac,b8=a.Log.call('generation',dk)if not ac then
nu,bY,a.genTap,a.st=false,nil,nil,nil
a.err=b8
s.home('start')a.note(tostring(b8))s.redraw()end
end
dk=function()while bY do
fg(20000)local bi=bY()if bi==0 then
bY,a.genTap=nil,nil
a.collect()hs()break
end
if a.memKB()>w6+96 then
a.collect()w6=a.memKB()end
s.stack[1][2]=bi
nu=ts(oQ)if nu then break end
end
s.redraw()end
a.genTap,nu=oQ,true
if not ts(oQ)then oQ()end
end
function on_load(o)ctx=o or ctx
local ac,n=pcall(function()return ctx.storage:read(vk)end)a.ru=not(ac and type(n)=='string'and n:match('^en'))a.Log.start()s.home('start')end
function on_draw(i,e)local t=e or i
fg()local ac,b8=true
if not s.busy then ac,b8=a.Log.call('prepare',s.prepare)end
if ac then ac,b8=a.Log.call('draw',s.draw,t)end
if not ac then t:clear(0);pcall(function()t:text(8,8,'ERR',{font=s.font(20)});t:text_box(8,40,464,700,tostring(b8),{font=s.font(16)})end);a.err=b8 end
end
local sH,sI
function on_input(o,u)if not u then u=o else ctx=o or ctx end
fg()local bM=true
local ac,b8=a.Log.call('input',function()if u.type=='key'then
if u.phase and u.phase~='down'then return end
bM=s.key(u.key)elseif u.type=='pointer'and u.phase=='down'then sH,sI=u.x or 0,u.y or 0;return
elseif u.type=='pointer'and u.phase=='up'or u.type=='touch'then
local h,m=u.x or 0,u.y or 0
local aC,y=h-(sH or u.down_x or h),m-(sI or u.down_y or m)sH,sI=nil,nil
if a.genTap then a.genTap()elseif s.busy then s.busyGo()elseif not s.swipe(aC,y)then s.tap(h,m)end
else return end
if a.Story and a.st and a.st.hero then a.Story.tick();if a.Scene then a.Scene.tick()end end
s.prepare()s.redraw()end)if not ac then a.err=b8;a.note(tostring(b8));s.redraw()end
return bM
end
function on_tick()end
function on_resume()s.redraw()end
function on_leave()local ac=not(a.st and a.st.hero)or a.st.hero.dead or a.save()a.Log.leave()return ac
end
end
do
local a=Sim
local d,G,w,s,af,E=a.L,a.T,a.Town,a.U,a.K,a.Hero
local V,N,L=a.clamp,math.max,math.min
local bU,aP=a.Hall,a.House
local S={}local function aN(i)return i and a.st.towns[i.t]end
local BF={{'2j6','2j6'},{'2j7','2j7'},{'2j8','2j8'},{'2j9','2j9'}}
local vB={2,4,2,5}local function rp(f)return f.cap>0 or f.id=='farm'or f.id=='fishery'or f.id=='sawmill'end
local function bQ()if not S.home then return af.list[af.by[S.kinds[S.n]]]end
return af.list[af.by[S.p==4 and'offices'or S.p==1 and(S.w==1 and'hut'or'house')or S.fl<=3 and'rows'or'tenement']]
end
local function fZ()return math.min(vB[S.w],S.p==1 and 2 or 5)end
local function ug(f)if not(S.home and S.fl)then return aP.plan(f)end
local aI,l=aP.plan(f),{}for x=1,S.fl do
local p=''for o=1,S.rm do
local h=S.p==1 and(aI[x]and aI[x]:sub(o,o)or'')or S.p==4 and'f'or S.p==3 and x==1 and(o%2==1 and's'or'p')or'r'
p=p..(h~=''and h or'e')end
l[x]=p
end
return l
end
local function aI(c,f)return aP.cost(c,f,ug(f),S.w)end
local function tM(c)return not(S.at and w.ownerOf(c.plots[S.at])==2)end
local function eJ(c,f,K)local q,b=a.st,a.st.hero
local aw,o=S.who,S.c>0 and bU.crews(c)[S.c]
local dX=aw=='hero'and tM(c)and w.land(c)or 0
local az=S.at and c.plots[S.at]~=0 and w.at(c,S.at)local Cq=az and bU.razeCost(c,az)or 0
K=K+Cq
if bU.purse(c,aw)<K+dX then a.note(aw=='hero'and d(-995)or d(-6565));return false end
if az and w.condOf(c.plots[S.at])>0 then w.close(c,S.at,'razed')end
if az and c.rp then c.rp[S.at]=nil end
local j=w.build(c,af.by[f.id],false,aw=='hero'and 2 or nil,S.at)if not j then a.note(d(-11082));return false end
if dX>0 then a.pay('hero',{c.id,'gov'},dX,'land')end
a.pay(bU.acc(c,aw),aw=='hero'and{c.id,'biz'}or{c.id,'folk'},K,'build')local dK=o and af.weeks(f)*bU.KIND:get(o.k)[5]//100 or 255
local cH=o and bU.late(o)if cH then dK=dK+2+a.rnd(3)end
c.plots[j]=c.plots[j]&~(255<<8)|V(dK,1,255)<<8
aP.setWall(c,j,S.w)if f.cap>0 or f.id=='offices'then q.plans=q.plans or{};q.plans[c.id*1000+j]={k=af.by[f.id],r=ug(f)}end
if o then bU.done(o,cH)else q.self={t=c.id,i=j,left=af.weeks(f)*10}end
if aw=='hero'then a.Legacy.site(c,j,f)end
if S.biz and a.Biz.start then a.Biz.start(c,j)end
local X=aw=='gov'and bU.mayorHere(c)if X then X.appr=L(100,X.appr+3)end
w.touch(c)a.note(o and a.F(d(-11083),a.People.name(o),af.weeks(f)*bU.KIND:get(o.k)[5]//100)
or a.F(d(-11084),q.self.left))s.back();s.back()return true
end
s.screens.project=function(i)
local c=aN(i)if not c then return{{'h',d(-11085)}}end
if S.a~=i then
S={a=i,who=i.who or'hero',at=i.at,biz=i.biz,kinds=i.kinds or{},home=i.home,n=1,c=3,p=1,fl=1,rm=2}local f=bQ()S.w=(S.home or not rp(f))and 2 or 1
end
local e={{},{'s',w.name(c)..d(-11086)}}
if S.home then
e[#e+1]={'t',d(-11087)}for k,aC in ipairs(BF)do e[#e+1]={'b',(S.p==k and'[x]  'or'[  ]  ')..G(aC),function()S.p=k;if k>1 and S.rm<3 then S.fl,S.rm=2,4 end
end}end
elseif#S.kinds>1 then
local aJ={'g'}for k,z in ipairs(S.kinds)do aJ[#aJ+1]={G(af.list[af.by[z]].name),function()S.n=k end,S.n==k}end
e[#e+1]=aJ
end
local f=bQ()if not f.open then
e[#e+1]={'t',d(-9050)}local aJ,cX={'g'},a.year()for r=1,aP.walls().n do
local h=aP.walls():get(r)if cX>=h[4]and(r~=1 or rp(f))then aJ[#aJ+1]={G(h[1])..(S.home and a.F(d(-11088),vB[r])or''),function()S.w=r end,S.w==r}end
end
e[#e+1]=aJ
if not rp(f)then e[#e+1]={'s',d(-11089)}end
end
if S.w==1 and not rp(f)then S.w=2 end
f=bQ()local l5=aP.walls():get(S.w)if S.home then
local av=fZ()S.fl,S.rm=V(S.fl,1,av),V(S.rm,1,5)
f=bQ()if av>1 then e[#e+1]={'slide',d(-11090),S.fl,av,function(y)S.fl=y end}else e[#e+1]={'r',d(-11090),'1'}end
e[#e+1]={'slide',d(-11091),S.rm,5,function(y)S.rm=y end}e[#e+1]={'s',d(-11092)}
else
local k=0
for C,l in ipairs(ug(f))do k=k+#l end
e[#e+1]={'s',a.F(d(-11093),k)}end
e[1]={'h',a.F(d(-11094),G(f.name))..(f.open and''or', '..a.lower(G(l5[1])))}
local K=aI(c,f)e[#e+1]={'r',d(-6704),a.money(K)}if S.who=='hero'and tM(c)then e[#e+1]={'r',d(-11095),a.money(w.land(c))}end
if not f.open then e[#e+1]={'s',a.F(d(-11096),a.lower(G(l5[1])),l5[2])}end
e[#e+1]={'b',d(-11097),function()s.go('tender',i)end}return e
end
s.screens.tender=function(i)local c=aN(i)if not c or S.a~=i then return{{'h',d(-11085)}}end
local f=bQ()local q7=aI(c,f)
local e={{'h',a.F(d(-11098),G(f.name))},{'s',w.name(c)..d(-11099)}}local b2=S.who=='hero'and f.cap>0 and f.cap<=8 and S.w==1 and not a.st.self
if not b2 and S.c==0 then S.c=3 end
local o=S.c>0 and bU.crews(c)[S.c]local K=o and bU.price(o,q7,S.who=='hero')or q7*45//100
local dX=S.who=='hero'and tM(c)and w.land(c)or 0
local az=S.at and c.plots[S.at]~=0 and w.at(c,S.at)
if az then dX=dX+bU.razeCost(c,az)end
e[#e+1]={'h',d(-11100)}if b2 then
e[#e+1]={'b',(S.c==0 and'[x]  'or'[  ]  ')..d(-11101),function()S.c=0 end,a.money(q7*45//100)}
e[#e+1]={'s',d(-11102)}
end
bU.crewRows(e,c,q7,S.c,function(k)S.c=k end,S.who)e[#e+1]={'h',d(-11103)}e[#e+1]={'r',d(-940),a.money(K+dX)..(dX>0 and d(-11104)or'')}e[#e+1]={'r',d(-10986),o and a.F(d(-11000),af.weeks(f)*bU.KIND:get(o.k)[5]//100)or a.F(d(-11105),af.weeks(f)*10)}
local dw=bU.purse(c,S.who)<K+dX and(S.who=='hero'and d(-10989)or d(-6565))or nil
e[#e+1]={'b',S.who=='hero'and a.F(d(-11106),a.money(K+dX))or a.F(d(-11107),a.money(K)),
function()eJ(c,f,K)end,nil,dw}if S.who=='hero'and a.Money then e[#e+1]=a.Money.creditRow(f.cap>0 and'h'or'b',K+dX,function()return eJ(c,f,K)end)end
return e
end
local function tJ(c,j)local n=a.st.self
if n and n.t==c.id and n.i==j then
if w.ownerOf(c.plots[j])~=2 or w.stageOf(c.plots[j])~=1 then a.st.self=nil;return end
return n
end
end
function bU.selfSite(c,j)return tJ(c,j)~=nil end
local function fQ(c,j)local q,b=a.st,a.st.hero
local n=tJ(c,j)if not n then return end
n.left=n.left-1
n.day=q.day
q.min=q.min+210
E.fx({energy=-E.tire(22,true),food=-12})if n.left%3==0 then E.fx({health=-1},'tired')end
if n.left<=0 then
q.self=nil
c.plots[j]=c.plots[j]&~(255<<8)|1<<8
a.note(d(-11108))else a.note(a.F(d(-11109),n.left))end
end
s.spotMore[#s.spotMore+1]=function(e,c,j)local n=tJ(c,j)if not n then return end
local q,b=a.st,a.st.hero
local df=b.town~=c.id and d(-11110)or q.min+210>a.DAY and d(-10969)
or b.job and n.day==q.day and d(-11111)or b.energy<25 and d(-467)or nil
e[#e+1]={'b',d(-11112),function()fQ(c,j)end,d(-11113),df}
e[#e+1]={'s',a.F(d(-11114),n.left)}end
end

end}
