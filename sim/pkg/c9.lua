return{function()
do
local a=Sim
local d,G,w,s,J,af=a.L,a.T,a.Town,a.U,a.W,a.K
local a0=a.Towns
local V,N,L,a4=a.clamp,math.max,math.min,a.hash
local ma={}a.State=ma
local l7={{'rail',1860,0,0},{'water',1880,14,52,{sick=-30,clean=1}},{'univ',1890,10,60,{}},
{'med',1890,9,40,{care=1,sick=-10}},{'police',1900,7,30,{crime=-20,safe=1}},{'power',1910,22,80,{trade=8}},{'roads',1925,18,70,{reach=4,mud=1}},{'air',1935,16,60,{reach=2}},{'housing',1955,25,90,{pull=5,care=1}},}local k8={{'station',1880,20000,4,30,{reach=3,pull=5},1500,'rail'},
{'paving',1870,10000,3,20,{clean=1,mud=1},600},{'water',1880,15000,5,30,{sick=-30,clean=1},1000},{'square',1880,12000,3,20,{pull=5,clean=1},800},{'hospital',1890,30000,4,40,{care=1},2000,nil,'hospital'},{'tram',1895,30000,6,50,{trade=6,pull=5},3000},
{'power',1905,25000,5,40,{trade=5,safe=1},1500},{'stadium',1925,40000,4,40,{pull=5},4000,nil,'stadium'},}local rD,rL={},{}for f,u in ipairs(l7)do rD[u[1]]=f end
for f,u in ipairs(k8)do rL[u[1]]=f end
local cM=a.data(1660,0,21,"|n_rail:01|n_water:02|n_univ:03|n_med:04|n_police:05|n_power:06|n_roads:07|n_air:08|n_housing:09|t_station:0A|t_paving:0B|t_water:0C|t_square:0D|t_hospital:0E|t_tram:0F|t_power:0G|t_stadium:0H|up:0I|down:0J|times:0K|start:0L")local function je(b)return b.nat or 1 end
local function gS()local m=a.year();return(m>=1914 and 3 or 0)+(m>=1940 and 4 or 0)end
local function Z(k)local q=a.st
q.nt=q.nt or{}local l=q.nt[k]if not l then
l={base=3+a4(q.seed,k,9701)%5,i=0,o=0,d={},e=gS()}l.r=l.base+l.e
q.nt[k]=l
end
return l
end
ma.rec=Z
function a0.ntax(b)return Z(je(b)).r end
function a0.stateAcc(b)local bK=a0.capital(b)if not bK then return end
if not bK.state then bK.state=0 end
return{bK.id,'state'},bK
end
function a0.canLend(b,K)local C,bK=a0.stateAcc(b)return bK and bK.state-K>=-a0.people(bK)*400
end
function a0.taxes(b,mV)local o,u=w.scan(b),b.emp or 0
if o.jobs==0 then return 0 end
return(u*620+o.prod*u//o.jobs*400+o.trade*u//o.jobs*200)*mV//100
end
local tM=a.pay
function a.pay(a_,au,K,aN)tM(a_,au,K,aN)local lR=a.st and a.st.towns
if type(au)=='table'and au[2]=='state'then local l=Z(je(lR[au[1]]));l.i=l.i+K//100 end
if type(a_)=='table'and a_[2]=='state'then local l=Z(je(lR[a_[1]]));l.o=l.o+K//100 end
end
local function aa(u,I)return u and u[I]or 0 end
local function K(b,I)
local k=0
local l=a.st.nt and a.st.nt[je(b)]if l then for z in pairs(l.d)do local u=l7[rD[z]];if(l.q and l.q[z]or 10)>=4 then k=k+aa(u and u[5],I)end end end
if b.big then for z in pairs(b.big)do local u=k8[rL[z]];if(b.bq and b.bq[z]or 10)>=4 then k=k+aa(u and u[6],I)end end end
return k
end
function ma.has(b,I)return K(b,I)>0 end
local bg=a.Rules
local EF,Fd=bg.pct,bg.scales
function bg.pct(b,bG)return N(10,EF(b,bG)+K(b,bG))end
function bg.scales(b,v)Fd(b,v)v.care,v.clean,v.safe=v.care+K(b,'care'),v.clean+K(b,'clean'),v.safe+K(b,'safe')
end
local DV=a0.market
function a0.market(b)local cX,ei,bP,h_=DV(b)if ei then
cX=cX+K(b,'reach')local gy=a.month()if not h_ and(gy==3 or gy==4)and K(b,'mud')>0 then cX=cX+15 end
cX=L(99,cX)end
return cX,ei,bP,h_
end
local EN=w.pull
function w.pull(b)return EN(b)+K(b,'pull')end
local function mP(k)local bK=a0.capital({nat=k});return bK and a0.people(bK)or 0 end
local function ES(k)local ar
for C,b in ipairs(a.st.towns)do
if je(b)==k and not b.cap and w.pop(b)>=400 and not w.rail(b)and not(a.Towns.gone and a.Towns.gone(b))and(not ar or w.pop(b)>w.pop(ar))then ar=b end
end
if not ar then return end
local bK=a0.capital(ar)local ae=bK and J.route(ar.id,bK.id,'foot')if not ae then return end
local bP=0
for C,gX in ipairs(ae.legs)do if gX[4]~=1 then bP=bP+gX[3]end end
return ar,ae,bP
end
local function D5(k,u)if u[1]=='rail'then
local b,C,bP=ES(k)if not b then return end
return N(50000,bP*2500)*100,20+bP//2,b
end
if u[1]=='univ'then local bK=a0.capital({nat=k});if not bK or w.count(bK,'university')>0 then return end end
return N(150000,mP(k)*u[3])*100,u[4]end
local function ty(k,l)
local m=a.year()for C,u in ipairs(l7)do
if m>=u[2]and(u[1]=='rail'or not l.d[u[1]])then
local al,dJ,b=D5(k,u)if al then return u,al,dJ,b end
end
end
end
function ma.next(k,l)return ty(k,l)end
local function D6(k,l)local o=l.c
l.c=nil
local u=l7[rD[o[1]]]
local bK=a0.capital({nat=k})local n0=a.st.hero and je(a.Hero.town())if o[1]=='rail'then
local b=a.st.towns[o[4]]local ae=b and bK and J.route(b.id,bK.id,'foot')if ae then for C,gX in ipairs(ae.legs)do gX[4]=1 end end
J.graph,J.nets=nil,nil
if a.st.tl then for C,h in pairs(a.st.tl)do h.mm=nil end end
if b and n0==k then a.news(cM:get('n_rail')[3],a.st.hero.town,w.pair(b))end
return
end
l.d[o[1]]=a.year()if o[1]=='univ'and bK then w.build(bK,af.by.university,true,1)end
if n0==k then a.news(cM:get('n_'..o[1])[3],a.st.hero.town)end
w.touch(bK or a.st.towns[1])
end
local function oE(b,u)return(u[3]+w.scan(b).res*u[4])*100,u[5]end
local function zK(b,u)if b.big and b.big[u[1]]then return d(-10903)end
if a.year()<u[2]then return a.F(d(-10904),u[2])end
if w.scan(b).res<u[7]then return a.F(d(-10905),u[7])end
if u[8]=='rail'and not w.rail(b)then return d(-10906)end
end
local function zJ(b,u)local al,dJ=oE(b,u)b.bw={u[1],dJ,al//dJ+1}w.touch(b)end
local function F2(b)local z=b.bw[1]b.bw=nil
b.big=b.big or{}b.big[z]=a.year()local u=k8[rL[z]]if u[9]then w.build(b,af.by[u[9]],true,1)end
local X=a.st.civ and a.st.civ.of
if X and X.c==b.id then X.appr=V(X.appr+6,0,100)end
if a.Press and a.Press.note then a.Press.note('town',cM:get('t_'..z)[3],b.id,w.pair(b))else a.news(cM:get('t_'..z)[3],b.id,w.pair(b))end
w.touch(b)end
local function co(bi,mT,e6,b,p,bI)p=p or 10
if mT>=e6 then
a.pay(bi,{b.id,'folk'},e6,'upkeep')if p<10 and bI%4==0 then p=p+1 end
elseif bI%6==0 and p>0 then p=p-1 end
return p
end
a.on('week',function()local q=a.st
if not q or not q.towns then return end
for C,b in ipairs(q.towns)do
local bI=q.day//7
if b.big then
b.bq=b.bq or{}for C,u in ipairs(k8)do
local z=u[1]if b.big[z]then b.bq[z]=co({b.id,'gov'},b.gov,oE(b,u)//1500,b,b.bq[z],bI)end
end
end
local dR=b.bw
if dR then
if b.gov>=dR[3]then
a.pay({b.id,'gov'},{b.id,'folk'},dR[3],'works')
dR[2]=dR[2]-1
if dR[2]<=0 then F2(b)end
end
end
if b.cap then
local k=je(b)local l=Z(k)local o=l.c
local bi=a0.stateAcc(b)l.q=l.q or{}for C,u in ipairs(l7)do
local z=u[1]if l.d[z]and u[3]>0 then l.q[z]=co(bi,b.state,mP(k)*u[3]*100//1500,b,l.q[z],bI)end
end
if o and b.state>=o[3]then
local ad=q.towns[o[4]or b.id]or b
a.pay(bi,{ad.id,'folk'},o[3],'works')o[2]=o[2]-1
if o[2]<=0 then D6(k,l)end
end
local av=a0.people(b)*3000+30000000
if b.state>av then a.pay(bi,'world',b.state-av,'reserve')end
end
end
end)
a.on('year',function()local q=a.st
if not q or not q.towns then return end
local c=q.hero
local n0=c and je(a.Hero.town())local X=q.civ and q.civ.of
for C,b in ipairs(q.towns)do
if b.cap then
local k=je(b)local l=Z(k)a0.stateAcc(b)l.li,l.lo,l.i,l.o=l.i,l.o,0,0
local cn,uk=l.r,gS()-(l.e or 0)local u,al,dJ,ad=ty(k,l)if uk>0 then l.r,l.e=L(30,l.r+uk),gS()elseif b.state<0 or l.lo>l.li and b.state<l.li*100 then l.r=L(30,l.r+1)elseif l.r>2 and b.state>l.li*200 and not(u and b.state>=al)then l.r=l.r-1 end
if l.r~=cn and n0==k then
a.news(cM:get(l.r>cn and(uk>0 and'times'or'up')or'down'),c.town,J.NATIONS[(k+q.seed)%#J.NATIONS+1],l.r)end
if not l.c and u and b.state>=al then
l.c={u[1],dJ,al//dJ+1,ad and ad.id or b.id}if n0==k then
local ah=a.lower(G(cM:get('n_'..u[1])[1]))..(ad and' — '..w.name(ad)or'')
a.news(cM:get('start'),c.town,J.NATIONS[(k+q.seed)%#J.NATIONS+1],ah)end
end
end
if not b.bw and not(X and X.c==b.id)and a4(q.seed,b.id,a.year(),9702)%3==0 then
for C,u in ipairs(k8)do
if not zK(b,u)then
local al=oE(b,u)if b.gov>=al*3//2 then zJ(b,u)end
break
end
end
end
end
end)local function ap(o)return a.money(o)end
s.screens.works=function()local q=a.st
local b=a.Hero.town()local k=je(b)local l=Z(k)local bi,bK=a0.stateAcc(b)local X=q.civ and q.civ.of
local p9=X and X.c==b.id and q.hero.town==b.id
local e={{'h',d(-10907)}}e[#e+1]={'t',d(-10908)}e[#e+1]={'r',d(-956),J.natName(k)}
e[#e+1]={'r',d(-7339),l.r..'%'}e[#e+1]={'r',d(-10909),a0.tax(b)..'%'}if bK then
e[#e+1]={'r',d(-10910),bK.state>=0 and ap(bK.state)or d(-10911)..ap(-bK.state)}
if l.li then e[#e+1]={'s',a.F(d(-10912),ap(l.li*100),ap(l.lo*100))}end
e[#e+1]={'s',d(-10913)}end
e[#e+1]={'h',d(-10914)}if l.c then
local r=cM:get('n_'..l.c[1])local ad=q.towns[l.c[4]]e[#e+1]={'note',a.F(d(-10915),G(r[1])..(l.c[1]=='rail'and ad and' — '..w.name(ad)or''),l.c[2],ap(l.c[3]))}
end
for C,u in ipairs(l7)do
if l.d[u[1]]then
local p=l.q and l.q[u[1]]or 10
e[#e+1]={'s',a.F(d(-10916),G(cM:get('n_'..u[1])[1]),l.d[u[1]],p,p<4 and d(-10917)or'')}
end
end
local u,al,C,ad=ty(k,l)if u and not l.c then
local r=cM:get('n_'..u[1])e[#e+1]={'s',a.F(d(-10918),G(r[1]),a.F(G(r[2]),ad and w.name(ad)or''),ap(al))}
end
e[#e+1]={'h',a.F(d(-10919),w.name(b))}e[#e+1]={'r',d(-10920),ap(b.gov)}if b.bw then
e[#e+1]={'note',a.F(d(-10915),G(cM:get('t_'..b.bw[1])[1]),b.bw[2],ap(b.bw[3]))}
end
for C,u in ipairs(k8)do
local r=cM:get('t_'..u[1])local aN=zK(b,u)if not(aN and a.year()<u[2])then
local al,dJ=oE(b,u)e[#e+1]={'h',G(r[1])}e[#e+1]={'s',G(r[2])}if aN then
local p=b.big and b.big[u[1]]and(b.bq and b.bq[u[1]]or 10)e[#e+1]={'s',a.cap(aN)..(p and a.F(d(-10921),b.big[u[1]],p,ap(oE(b,u)//1500))..(p<4 and d(-10922)or'')or'.')}
else
e[#e+1]={'r',d(-10923),a.F(d(-10924),ap(al),dJ)}if p9 then
local dQ=b.bw and d(-10925)or b.gov<al and d(-10926)or nil
e[#e+1]={'b',d(-10927),function()zJ(b,u)a.note(a.F(d(-10928),G(r[1])))end,nil,dQ}end
end
end
end
if not p9 then e[#e+1]={'s',d(-10929)}end
return e
end
local tF=s.screens.office
s.screens.office=function()local e=tF()local X=a.st.civ and a.st.civ.of
return e
end
local lg=s.screens.city
s.screens.city=function()local e=lg()local b=a.Hero.town()local bJ={}if b.big then for C,u in ipairs(k8)do if b.big[u[1]]then bJ[#bJ+1]=a.lower(G(cM:get('t_'..u[1])[1]))end end end
if bJ[1]then e[#e+1]={'s',d(-10930)..table.concat(bJ,', ')..'.'}end
return e
end
end
do
local a=Sim
local d,G,w,s,af,E=a.L,a.T,a.Town,a.U,a.K,a.Hero
local V,N=a.clamp,math.max
local bR={}a.Hall=bR
local aG=a.data(1681,3,3,nil)bR.KIND=aG
local A5=a.data(1684,3,3,nil)local function gP(b)local q=a.st
q.crews=q.crews or{}local R=q.crews[b.id]if not R then
R={}for p=1,4 do
local l=a.hash(q.seed,b.id,p,401)local f=p<=2 and 1 or p-1
local v=2+l%9
local mA=l//7%10
R[p]={n=l//11%12+1,s=l//13%12+1,k=f,h=mA,d=v,l=v*(aG:get(f)[6]+(9-mA)*3)//100,x=v*aG:get(f)[7]*(10-mA)//1000}
end
q.crews[b.id]=R
end
return R
end
bR.crews=gP
function bR.crewName(o)return a.People.name(o)..' · '..G(aG:get(o.k)[1])end
function bR.fame(o)local fl=(o.l+2*o.x)*10//N(1,o.d)return a.F(d(-10940),o.d,o.l,o.x)
..(o.d<3 and d(-10941)or fl<=2 and d(-10942)or fl<=6 and d(-10943)or d(-10944))end
function bR.price(o,aH,W)return aH*aG:get(o.k)[3]//100*(100-(W and o.cut or 0))//100 end
function bR.done(o,cE,qP)o.d=o.d+1
if cE then o.l=o.l+1 end
if qP then o.x=o.x+1 end
o.cut=nil
end
function bR.late(o)return a.rnd(100)<=aG:get(o.k)[6]+(9-o.h)*3 end
function bR.skimp(o)return a.rnd(1000)<=aG:get(o.k)[7]*(10-o.h)end
local function mI(b)
local X=a.st.civ and a.st.civ.of
return X and X.c==b.id and a.st.hero.town==b.id and X
end
local function j0(b,f,g)local aP=w.ownerOf(g)if aP==2 then return'hero'end
if mI(b)and(aP==1 or f.id=='church')then return'gov'end
end
bR.payer=j0
bR.mayorHere=mI
local function mT(b,aw)return aw=='hero'and a.st.hero.cash or b.gov end
bR.purse=mT
local function bi(b,aw)return aw=='hero'and'hero'or{b.id,'gov'}end
bR.acc=bi
local function ol(b,f)return N(500,w.cost(b,f)//10)end
bR.razeCost=ol
function bR.canRaze(b,f,g,j)if w.ownerOf(g)==2 then return not(a.Biz and a.Biz.of(b,j))end
return mI(b)and w.ownerOf(g)==1
end
a.on('week',function()local q=a.st
if not q or not q.towns then return end
for C,b in ipairs(q.towns)do
if b.rp then
for j,l in pairs(b.rp)do
local f,g=w.at(b,j)local a1=g and w.condOf(g)or 0
local o=gP(b)[l[3]]or gP(b)[2]local x=aG:get(o.k)local aw=l[4]==1 and'hero'or'gov'if not f or a1==0 or a1>=l[1]or w.stageOf(g)==1 or aw=='hero'and w.ownerOf(g)~=2 then b.rp[j]=nil
else
local az=w.fix(b,j)*x[3]//100*(100-(l[5]or 0))//100//x[4]
if mT(b,aw)>=az then
a.pay(bi(b,aw),{b.id,'folk'},az,'repair')l[2]=l[2]+1
if l[2]==1 and not l[6]and bR.late(o)then l[2]=0;l[6]=1 end
if l[2]>=x[4]then
l[2]=0
local bx=a1+1
if bx>=l[1]then
b.rp[j]=nil
local qP=bR.skimp(o)local hs=a.People.name(o)
if qP then bx=a1;a.news({'2h1','2h1'},b.id,{hs,hs},f.name,bx)else a.news({'2h2','2h2'},b.id,f.name,bx)end
bR.done(o,l[6],qP)end
local p=w.setCond(b.plots[j],bx)if w.stageOf(p)==2 and bx>=3 then p=p&~(3<<6)&~(255<<8)end
b.plots[j]=p
w.touch(b)end
end
end
end
if not next(b.rp)then b.rp=nil end
end
end
end)local function tU(f,o)return N(1,af.weeks(f)//3)*aG:get(o.k)[5]//100+1 end
local function qz(b,j,f,k)local g=b.plots[j]local aw=w.condOf(g)==0 and w.ownerOf(g)~=2 and mI(b)and'gov'or j0(b,f,g)if not aw then return end
local o=gP(b)[k]or gP(b)[3]local al=bR.price(o,ol(b,f),aw=='hero')if mT(b,aw)<al then a.note(aw=='hero'and d(-10947)or d(-10948));return end
if w.condOf(g)>0 and w.stageOf(g)~=2 then w.close(b,j,'razed')end
a.pay(bi(b,aw),{b.id,'folk'},al,'build')if b.rp then b.rp[j]=nil end
local c=a.st.hero
if c.home and c.home.town==b.id and c.home.plot==j then c.home=nil end
local cE=bR.late(o)b.rz=b.rz or{}
b.rz[j]={tU(f,o)+(cE and 1+a.rnd(2)or 0),k,cE,w.ownerOf(g)==2 or nil}local X=mI(b)local so=f.cat=='care'or f.id=='church'or f.id=='park'if X and w.ownerOf(g)~=2 then
X.appr=V(X.appr-(so and 6 or 1),0,100)a.news({'2h5','2h5'},b.id,w.pair(b),f.name)
end
a.note(a.F(d(-10950),a.People.name(o),tU(f,o)))while s.stack[#s.stack]and(s.stack[#s.stack][1]=='house'or s.stack[#s.stack][1]=='repair')do s.back()end
end
function bR.razing(b,j)return b.rz and b.rz[j]end
a.on('week',function()local q=a.st
if not q or not q.towns then return end
for C,b in ipairs(q.towns)do
if b.rz then
for j,l in pairs(b.rz)do
l[1]=l[1]-1
if l[1]<=0 then
b.rz[j]=nil
local f=w.at(b,j)b.plots[j]=l[4]and 2<<16 or 0
w.touch(b)bR.done(gP(b)[l[2]]or gP(b)[3],l[3])if f then a.news({'2h7','2h7'},b.id,f.name)end
end
end
if not next(b.rz)then b.rz=nil end
end
end
end)function bR.panel(b,j,f,g,m)
local co,aD
if f.pub and a.Civic and a.Civic.keep then co,aD=a.Civic.keep(b,f)end
local n
if co then
n=a.F(d(-10952),aD,co)..' '..(co<100 and d(-10953)or co>100 and d(-10954)or'')
elseif w.ownerOf(g)==2 then n=d(-10955)elseif j0(b,f,g)then n=d(-10956)
elseif f.pub then n=d(-10957)else n=d(-10958)end
local r=a.House.wallOf(b,j)
local yX=bR.razing(b,j)if yX then for p,dw in ipairs(s.wrap(a.F(d(-10959),yX[1]),16,448))do s.text(16,m+(p-1)*20,dw,16)end;return end
n=a.F(d(-10960),a.money(w.price(b,j)))..(r and a.F(d(-10961),a.lower(G(a.House.walls():get(r)[1])))or'')..n
for p,dw in ipairs(s.wrap(n,16,448))do if p<=2 then s.text(16,m+(p-1)*20,dw,16)end end
local l=b.rp and b.rp[j]if l then s.text(16,m+42,a.F(d(-10962),l[1]),16)end
if j0(b,f,g)then
local v_=bR.canRaze(b,f,g,j)
s.btn(8,m+64,v_ and 228 or 464,54,d(-1523),function()s.go('repair',{t=b.id,i=j})end,true)if v_ then s.btn(244,m+64,228,54,d(-1525),function()s.go('hall_raze',{t=b.id,i=j})end)end
end
end
function bR.crewRows(e,b,aH,dz,Eq,aw)
for k,o in ipairs(gP(b))do
e[#e+1]={'b',(dz==k and'[x]  'or'[  ]  ')..bR.crewName(o),function()Eq(k)end,a.money(bR.price(o,aH,aw=='hero'))}e[#e+1]={'s',G(aG:get(o.k)[2])..' '..bR.fame(o)..(aw=='hero'and o.cut and a.F(d(-10963),o.cut)or'')}
end
local o=gP(b)[dz]if o then e[#e+1]={'b',a.F(d(-10964),a.People.name(o)),function()s.go('crew',{t=b.id,n=dz})end}end
end
s.screens.crew=function(i)local b=i and a.st.towns[i.t]if not b then return{{'h',d(-10965)}}end
local R=gP(b)i.n=V(i.n or 1,1,#R)local q,c=a.st,a.st.hero
local o,bI=R[i.n],a.st.day//7
local e={{'h',a.People.name(o)},{'s',a.cap(G(aG:get(o.k)[1]))..' · '..w.name(b)}}e[#e+1]={'t',bR.fame(o)}e[#e+1]={'t',o.met==bI and G(A5:get(o.h>=7 and 1 or o.h>=4 and 2 or 3))or d(-10966)}
if o.cut then e[#e+1]={'s',a.F(d(-10967),o.cut)}end
local cE=q.min+30>a.DAY and d(-10968)e[#e+1]={'b',d(-10969),function()q.min=q.min+30;o.met=bI end,d(-10970),
o.met==bI and d(-10971)or cE or nil}e[#e+1]={'b',d(-10972),function()o.tried=bI
if a.rnd(10)+E.q(5)*2+(c.fame and c.fame[b.id]or 0)//20>=6 then
o.cut=4+a.rnd(4)+(9-o.h)//2
a.note(a.F(d(-10973),o.cut))
else a.note(d(-10974))end
end,nil,o.cut and d(-10975)or o.tried==bI and d(-10976)or nil}return e
end
local bC={}
local function f5()return{{'h',d(-10977)}}end
s.screens.repair=function(i)local q=a.st
if not(i and i.t and q.towns[i.t])then return f5()end
local b,j=q.towns[i.t],i.i
local f,g=w.at(b,j)if not f or w.condOf(g)==0 or bR.razing(b,j)then return f5()end
local a1,aw=w.condOf(g),j0(b,f,g)local I=b.id*1000+j
if bC.key~=I then bC={key=I,v=10,f=3}end
bC.v=V(bC.v,math.min(a1+1,10),10)local e={{'h',a.F(d(-10978),G(f.name))}}e[#e+1]={'bar',d(-970),a1*10,a1}
if a1<9 then e[#e+1]={'slide',d(-10979),bC.v-a1,10-a1,function(y)bC.v=a1+y end,bC.v..'/10',tostring(a1+1),'10'}end
e[#e+1]={'s',d(-10980)}
local l=b.rp and b.rp[j]if l then e[#e+1]={'note',a.F(d(-10981),l[1],bR.crewName(gP(b)[l[3]]or gP(b)[2]))}end
if not aw then e[#e+1]={'t',d(-10982)};return e end
local gF=bC.v-a1
local o=gP(b)[bC.f]local x=aG:get(o.k)local K=bR.price(o,w.fix(b,j),aw=='hero')//x[4]*x[4]*gF
e[#e+1]={'r',d(-939),a.money(K)..(aw=='hero'and d(-10983)or d(-10984))}
e[#e+1]={'r',d(-10985),a.F(d(-10986),gF*x[4])}local ds=gF<=0 and d(-10987)or mT(b,aw)<K and(aw=='hero'and d(-10988)or d(-6564))or nil
e[#e+1]={'b',a.F(d(-10989),bC.v),function()b.rp=b.rp or{}b.rp[j]={bC.v,0,bC.f,aw=='hero'and 1 or nil,aw=='hero'and o.cut or nil}a.note(a.F(d(-10990),a.People.name(o),bC.v,gF*x[4]))
end,nil,ds}if l then e[#e+1]={'b',d(-10991),function()b.rp[j]=nil;if not next(b.rp)then b.rp=nil end end}end
e[#e+1]={'h',d(-10992)}bR.crewRows(e,b,w.fix(b,j)*N(1,gF),bC.f,function(k)bC.f=k end,aw)
return e
end
local m1={}s.screens.hall_raze=function(i)if not(i and i.t and a.st.towns[i.t])then return f5()end
local b=a.st.towns[i.t]local f,g=w.at(b,i.i)if not f then return f5()end
if bR.razing(b,i.i)then return{{'h',G(f.name)},{'t',a.F(d(-10993),b.rz[i.i][1])}}end
local bZ=w.ownerOf(g)==2
local aw=bZ and'hero'or'gov'local so=not bZ and w.condOf(g)>0 and(f.cat=='care'or f.id=='church'or f.id=='park')if m1.key~=b.id*1000+i.i then m1={key=b.id*1000+i.i,n=3}end
local o=gP(b)[m1.n]local e={{'h',a.F(d(-10994),G(f.name))},
{'s',(bZ and d(-10995)or d(-10996))
..(so and d(-10997)or'')},{'h',d(-10998)}}bR.crewRows(e,b,ol(b,f),m1.n,function(k)m1.n=k end,aw)e[#e+1]={'r',d(-10985),a.F(d(-10999),tU(f,o))}
e[#e+1]={'b',a.F(d(-11000),a.money(bR.price(o,ol(b,f),aw=='hero'))),function()s.back();qz(b,i.i,f,m1.n)end}return e
end
s.spotMore[#s.spotMore+1]=function(e,b,j)local f,g=w.at(b,j)if not f then return end
if w.condOf(g)==0 then
if w.ownerOf(g)==2 or mI(b)and w.ownerOf(g)==1 then
e[#e+1]={'b',a.F(d(-11001),a.money(ol(b,f))),function()s.go('hall_raze',{t=b.id,i=j})end}end
end
if w.condOf(g)==0 or w.stageOf(g)==1 then return end
if f.cap==0 and a.House and a.House.drawn(f)then
e[#e+1]={'b',f.open and d(-11002)or d(-11003),function()s.go('house',{t=b.id,i=j})end}end
if bR.razing(b,j)then e[#e+1]={'s',a.F(d(-10959),b.rz[j][1])}
elseif j0(b,f,g)then
local aK={'g',{d(-1523),function()s.go('repair',{t=b.id,i=j})end}}if bR.canRaze(b,f,g,j)then aK[3]={d(-1525),function()s.go('hall_raze',{t=b.id,i=j})end}end
e[#e+1]=aK
end
end
end
do
local a=Sim
local d,ag,af,J,w,E,s=a.L,a.F,a.K,a.W,a.Town,a.Hero,a.U
local V,L,N,a4=a.clamp,math.min,math.max,a.hash
local ic={}a.Life=ic
local function sz()local q,c=a.st,a.st.hero
local b=c and q.towns[c.town]local _=a.Press and a.Press.active
local m,F,K=a.year(),{},5
local function aa(y,dp,du)K=K+y;F[#F+1]={y,{dp,du}}end
if _ and b then
if _('war',b.id)then aa(200,'война','the war')end
if _('harvest',b.id)then aa(15,'неурожай','the failed harvest')end
if _('crisis',b.id)then aa(-30,'кризис','the crisis')end
if _('boom',b.id)then aa(5,'хорошие времена','the good times')end
end
if m>=1930 and m<1936 then aa(-20,'великая депрессия','the depression')end
if m>=1939 and m<1947 then aa(30,'карточки и дефицит','rationing and shortages')end
local bK=b and a.Towns and a.Towns.capital and a.Towns.capital(b)
if bK and(bK.state or 0)<0 then aa(15,'долги казны страны','the country\'s debts')end
return K,F
end
ic.drivers=sz
local function gj()local q=a.st
if not q or not q.hero then return end
q.px,q.wx=q.px or 10000,q.wx or 10000
local i=sz()local v=q.px*i//48000
if v==0 and i>0 and a4(q.seed,q.day,9801)%48000<q.px*i%48000 then v=1 end
q.px=V(q.px+v,5000,90000)local fm=q.px-q.wx
q.wx=q.wx+(fm>0 and(fm+11)//12 or fm<0 and fm//24 or 0)end
a.on('week',gj)a.on('year',function()local q=a.st
if not q or not q.hero then return end
local xJ,b1=q.lpx or 10000,q.lwx or 10000
local g,r=q.px or 10000,q.wx or 10000
q.lpx,q.lwx=g,r
local sy,sA=(g-xJ)*1000//xJ,(r-b1)*1000//b1
if sy>=30 or sy<=-10 then
a.news({'2hy','2hy'},0,ic.pct(sy),ic.pct(sA))
end
end)function ic.pct(y)local i=math.abs(y)return(y>0 and'+'or y<0 and'-'or'')..i//10 ..(i%10>0 and(a.ru and','or'.')..i%10 or'')..' %'end
local ng=w.wage
function w.wage(b,aH)return a.wx(ng(b,aH))end
local Bq=4
local function cK(b,j)
local v,o=(j-1)//36,(j-1)%36
local h,m=o%6,o//6
local y=0
for cj=-1,1 do
for cd=-1,1 do
local ej,cG=h+cd,m+cj
if(cd~=0 or cj~=0)and ej>=0 and ej<6 and cG>=0 and cG<6 then
local f,g=w.at(b,v*36+cG*6+ej+1)if f then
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
local function xW(j)local v,o=(j-1)//36,(j-1)%36
if v>0 then return-Bq*v end
local l=math.abs(2*(o//6)-5)+math.abs(2*(o%6)-5)
return l<=2 and 15 or l<=4 and 8 or l<=6 and 3 or 0
end
local function um(b)local y=0
local u=a.Civic and a.Civic.econ and a.Civic.econ(b)y=y+(u==1 and 10 or u==3 and-8 or u==4 and-20 or 0)local ch=a.Civic and a.Civic.scales and a.Civic.scales(b)if ch then y=y+((ch.safe or 5)-5)*3 end
if a.Towns and a.Towns.gone and a.Towns.gone(b)then y=y-40 end
if a.Towns and a.Towns.sick and a.Towns.sick(b)then y=y-5 end
return y
end
ic.townPart=um
function w.spot(b,j)if not(a.st and j and b.plots[j])then return 100 end
local bI=a.st.day//7
local y1=w.scan(b)
local o=y1.spot
if not o or o.w~=bI then o={w=bI,town=um(b)};y1.spot=o end
local y=o[j]if not y then
local v=w.wardOf(j)if not o[-v]then o[-v]=(a.Civic.wardInfo(b,v).prestige-5)*2 end
y=V(100+xW(j)+cK(b,j)+o.town+o[-v],40,165)o[j]=y
end
return y
end
function ic.why(b,j)local F={}local A,k,zL=xW(j),cK(b,j),um(b)local yx=a.Civic.wardInfo(b,w.wardOf(j)).prestige
if yx>=7 then F[#F+1]=d(-11005)elseif yx<=3 then F[#F+1]=d(-11006)end
if A>=8 then F[#F+1]=d(-11007)elseif A<0 then F[#F+1]=d(-11008)end
if k>=6 then F[#F+1]=d(-11009)elseif k<=-6 then F[#F+1]=d(-11010)end
if zL>=8 then F[#F+1]=d(-11011)elseif zL<=-8 then F[#F+1]=d(-11012)end
return F
end
local tZ=w.rent
function w.rent(b,f,j)
local y=tZ(b,f,j)if not j then return y end
local fs=w.spot(b,j)return y*fs//100
end
a.on('week',function()local q=a.st
if not(q and q.towns and a.Towns and a.Towns.outbreak)then return end
local m=a.year()for C,i in ipairs(q.towns)do
local l=q.tl and q.tl[i.id]
if l and l.sick and l.sick>=2 then
for C,e in ipairs(q.towns)do
local kQ=q.tl and q.tl[e.id]if e~=i and not(kQ and(kQ.sick or kQ.sy==m))and w.pop(e)>=30 then
local v=J.dist(i.cells[1],e.cells[1])local h_=w.rail(i)and w.rail(e)if v*J.KM<=40 or h_ and v*J.KM<=120 then
local ch=a.Civic and a.Civic.scales and a.Civic.scales(e)local C4=ch and(ch.care or 4)+(ch.clean or 5)or 9
local aW=V(130-C4*6,15,130)//(1+v//(h_ and 8 or 4))if a4(q.seed,q.day,i.id*97+e.id,9802)%1000<aW then a.Towns.outbreak(e,l.sk,i)end
end
end
end
end
end
end)function ic.fuel(c)local ab=c.home
if not ab or not ab.own or c.dead or c.jail or c.army or not a.winter()then return 0 end
local b=a.st.towns[ab.town]local f=b and w.at(b,ab.plot)return f and a.px(100+L(f.cap,30)*8)or 0
end
a.on('week',function()
local c=a.st and a.st.hero
local K=c and ic.fuel(c)or 0
if K==0 then return end
local b=a.st.towns[c.home.town]local dH=L(K,c.cash)if dH>0 then a.pay('hero',{b.id,'biz'},dH,'fuel')end
if dH<K then c.mood=N(0,c.mood-6);a.news({'2i5','2i5'},0)end
end)local wI=s.screens.era
if wI then
s.screens.era=function(...)local e=wI(...)local q=a.st
local g,r=q.px or 10000,q.wx or 10000
local C,aN=sz()local R={}for C,u in ipairs(aN)do R[#R+1]=a.T(u[2])end
table.insert(e,2,{'r',d(-11014),ic.pct((g-10000)//10)})
table.insert(e,3,{'r',d(-11015),ic.pct((r-10000)//10)})table.insert(e,4,{'s',#R>0 and ag(d(-11016),table.concat(R,', '))or d(-11017)})
return e
end
end
end
do
local a=Sim
local d,s,T,aO,_,U=a.L,a.U,a.A,a.Hero,a.People,a.Check
local Q={}a.Archive=Q
local cW={{'2iA','2iA'},{'2iB','2iB'},{'2iC','2iC'},{'2iD','2iD'},{'2iE','2iE'},{'2iF','2iF'}}
local k_={75,350,270,180,20,10}local di={{'2iG','2iG'},{'2iH','2iH'},{'2iI','2iI'},{'2iJ','2iJ'}}function Q.keep(z,g)local c=a.st.hero
c.keeps=c.keeps or{}if c.keeps[z]then return end
c.keeps[z]={day=a.st.day,town=c.town,status=1,gen=0,who=g and{n=g.n,s=g.s,f=g.f,name=g.name}or nil}
a.news({'2iK','2iK'},0,cW[z])end
function Q.inherit(ay,c)c.books=ay.books
for j,l in pairs(ay.keeps or{})do
if l.status==1 then
c.keeps=c.keeps or{}c.keeps[j]={day=l.day,town=l.town,status=1,gen=l.gen+1,who=l.who}
end
end
end
local function ny(c,z)local l=c.keeps and c.keeps[z]return l and l.status==1 and l
end
local function by(c,g)for C,p in ipairs(c.pp)do if g==p and g.town==c.town then return true end end
end
local function cL(j)return a.px(k_[j])end
T.register('souvenir','archive',{'2iL','2iL'},{mins=20,
test=function(c,b,j,h)if not h or not ny(c,h.id)then return d(-11030)end
if h.to then
if not by(c,h.to)then return d(-11031)end
elseif b.biz<cL(h.id)then return d(-11032)end
end,run=function(c,b,j,h)local l=ny(c,h.id)if h.to then
l.status=3
a.Memory.remember(h.to,'help')h.to.rel=math.min(100,h.to.rel+12);a.Self.mark('generous')return d(-11033)end
l.status=2
a.pay({b.id,'biz'},'hero',cL(h.id),'sale')
a.Mind.change(c,5)return a.T(cW[h.id])..' +'..a.money(cL(h.id))end})local function wl(j,g)local h={id=j,to=g}local aS=g and d(-11034)or d(-823)return{'b',g and _.name(g)or aS,function()s.ask(aS..'?',a.T(cW[j])..' · '..(g and _.name(g)or a.money(cL(j))),aS,function()
local C,dG=T.run(T.by.souvenir,nil,h)return dG
end)end,not g and a.money(cL(j))or nil,T.can(T.by.souvenir,nil,h)}end
s.screens.keeps=function()local c=a.st.hero
local e={{'h',d(-11035)},{'s',d(-11036)}}
if not c.keeps then e[#e+1]={'t',d(-11037)}end
for j,aS in ipairs(cW)do
local l=c.keeps and c.keeps[j]if l then
e[#e+1]={'b',a.T(aS),function()s.go('keepsake',j)end,a.T(di[l.status])}
e[#e+1]={'s',a.st.y0+l.day//336 ..' · '..a.Town.name(a.st.towns[l.town])}end
end
return e
end
s.screens.keepsake=function(j)local c=a.st.hero
local l=c.keeps and c.keeps[j]if not l then return s.screens.keeps()end
local e={{'h',a.T(cW[j])},{'r',a.Town.name(a.st.towns[l.town]),tostring(a.st.y0+l.day//336)},
{'r',a.T(di[l.status]),a.F(d(-11038),l.gen)}}if l.who then e[#e+1]={'t',_.name(l.who)}end
if ny(c,j)then
e[#e+1]=wl(j)e[#e+1]={'s',d(-11039)}for C,g in ipairs(c.pp)do if g.town==c.town then e[#e+1]=wl(j,g)end end
end
return e
end
a.Scene.def('bundle',{t={'2iW','2iW'},x=function(i)return a.F(d(-11041),a.T(cW[i.i]))end,
o={{{'2iY','2iY'},function()aO.fx({energy=-20});return d(-11043)end,can=function()if a.st.hero.energy<20 then return d(-11044)end end},
{{'2ib','2ib'},function(i)local g=a.Secret.find({uid=i.uid})if g then g.rel=math.max(0,g.rel-4)end
return d(-11046)end,can=function(i)
local g=i.uid and a.Secret.find({uid=i.uid})if not g or g.town~=a.st.hero.town or g.rel<40 then return d(-11047)end
end},{{'2ie','2ie'},function(i)local l=ny(a.st.hero,i.i)if l then l.status=4;a.Mind.change(a.st.hero,6)end
return d(-11049)end}}})local F1={'speech','talk','money','med','law','cook','eng','surv'}local function eS(j)return F1[j-47]end
local function Ft(c)return c.home and c.home.town==c.town and a.Town.isOpen(aO.town(),c.home.plot)end
T.register('shelve','archive',{'2ig','2ig'},{home=true,mins=10,test=function(c,b,j,k)if not k or not eS(k)or not a.Things.has(k)or c.books and c.books[k]then return d(-11051)end
end,run=function(c,b,j,k)
a.Things.take(k);c.books=c.books or{};c.books[k]=true
return a.Things.name(k)..d(-11052)end})T.register('studybook','archive',{'2ij','2ij'},{home=true,mins=90,tire=6,once=true,test=function(c,b,j,k)if not k or not eS(k)or not(c.books and c.books[k])then return d(-11054)end
end,run=function(c,b,j,k)local eQ=eS(k)local i8=U.learn(eQ,3,'book')c.reading=c.reading or{};c.reading[k]=(c.reading[k]or 0)+1
a.Mind.change(c,-4)return a.T(U.SK[U.SKBY[eQ]][2])..' +'..i8..d(-11055)end})local function xu(c,k)return(c.reading and c.reading[k]or 0)>=3 end
T.register('booktalk','archive',{'2im','2im'},{mins=45,tire=3,once=true,test=function(c,b,j,h)if not h or not xu(c,h.id)or not by(c,h.p)then return d(-11057)end
if(h.p.discuss or 0)>a.st.day then return d(-11058)end
end,run=function(c,b,j,h)local g,eQ=h.p,eS(h.id)local l,k,a2=U.roll({s={4,5},sk=eQ,p=g,dom='social'},'book'..h.id)g.discuss=a.st.day+7
if l>=0 then
g.rel=math.min(100,g.rel+6);a.Memory.remember(g,'studyGroup');U.learn(eQ,3,'teacher')else a.Mind.change(c,2)end
return U.say(l,k,a2)end})s.screens.shelf=function()local c=a.st.hero
local e={{'h',d(-11059)},{'s',d(-11060)}}
if not Ft(c)then e[#e+1]={'note',d(-11061)}end
local de=false
for k=48,55 do
local eQ=eS(k)if c.books and c.books[k]then
de=true
e[#e+1]=s.action('studybook',nil,k,a.Things.name(k),a.T(U.SK[U.SKBY[eQ]][2])..' · '..(c.reading and c.reading[k]or 0))
elseif a.Things.has(k)then
de=true;e[#e+1]=s.action('shelve',nil,k,a.Things.name(k),d(-11050))end
end
if not de then e[#e+1]={'t',d(-11062)}end
e[#e+1]={'b',d(-4010),s.link('shop')}
return e
end
s.personMore[#s.personMore+1]=function(e,g)local c=a.st.hero
if not c.reading or g.town~=c.town then return end
for k=48,55 do
if xu(c,k)then e[#e+1]=s.action('booktalk',nil,{id=k,p=g},a.Things.name(k),d(-11063))end
end
end
function Q.rows(e)
e[#e+1]={'g',{d(-11035),s.link('keeps')},{d(-45),s.link('shelf')}}end
a.on('week',function()local q,c=a.st,a.st.hero
if c.dead or c.jail or c.army or q.way then return end
if q.mil and q.mil.vet and(q.mil.vet.m or 0)>0 then Q.keep(4)end
if q.day%28~=0 or not c.keeps or c.home or a.Scene.waiting()>0 or not a.Town.rail(aO.town())then return end
if a.hash(q.seed,q.day,94)%12~=0 then return end
for j=1,#cW do
if ny(c,j)then
local i={i=j}for C,g in ipairs(c.pp)do if g.rel>=40 and g.town==c.town then i.uid=a.Memory.id(g);break end end
a.Scene.push('bundle',i);break
end
end
end)end
do
local a=Sim
local d,s,aO,G,T=a.L,a.U,a.Hero,a.Town,a.A
local Q={}a.Bio=Q
function Q.record(c,lh,K)local r=a.st.wk
local l=r and(r.pending or(r.rem or 0)>0 and r.report)if l and c==a.st.hero then
local I=lh and'outflow'or'inflow'if not r.pending then I='pause'..I end
l[I]=(l[I]or 0)+K
end
local f=lh and'spentLife'or'earnedLife'local y=c[f]or{0,0}local dO=y[2]+K%100000000
y[1],y[2]=y[1]+K//100000000+dO//100000000,dO%100000000
c[f]=y
end
local function ap(y)if y and y[1]>0 then return'$'..y[1]..string.format('%06d.%02d',y[2]//100,y[2]%100)end
return a.money(y and y[2]or 0)end
function Q.post(c)local B=c.job
if not B then return end
c.posts=c.posts or{}local O=c.posts
local d7=O[#O]local f=G.at(a.st.towns[B.town],B.plot)if not f or d7 and d7.k==f.id and d7.tier==B.tier and d7.town==B.town and d7.plot==B.plot then return end
if#O==10 then table.remove(O,1)end
O[#O+1]={town=B.town,k=f.id,plot=B.plot,tier=B.tier,day=a.st.day}end
local function mB(q)local c=q.hero
if not c then return end
c.sinceBio=c.sinceBio or q.day
c.startTown=c.startTown or c.town
c.settled=c.settled or(c.home and c.home.town or c.town)
end
Q.init=mB
a.on('load',mB)a.on('begin',function()mB(a.st);Q.post(a.st.hero)end)function Q.event(M)local c=a.st.hero
c.periods=c.periods or{}c.periods[M]=(c.periods[M]or 0)+1
end
local function aK(e,dp,du,y)e[#e+1]={'r',d(dp,du),tostring(y)}end
s.screens.biography=function()local q,c=a.st,a.st.hero
local e={{'h',aO.name()},{'s',a.Secret.title(c)}}aK(e,'Возраст','Age',aO.age())aK(e,'Происхождение','Origin',a.Story.originTitle()or G.name(q.towns[c.born or c.startTown or c.town]))aK(e,'Образование','Education',c.edu..'/3')
aK(e,'Смен за жизнь','Shifts worked',c.shifts)aK(e,'Построено','Buildings built',c.built or 0)for C,B in ipairs(c.posts or{})do
local b=q.towns[B.town]e[#e+1]={'s',(q.y0+B.day//336)..' · '..G.name(b)..' · '..a.Work.postName(B.k,B.plot,B.tier,q.y0+B.day//336)}
end
e[#e+1]={'s',a.F(d(-11064),q.y0+(c.sinceBio or q.day)//336)}aK(e,'Получено','Received',ap(c.earnedLife))aK(e,'Потрачено','Spent',ap(c.spentLife))
aK(e,'Деньги и вклад','Cash and savings',a.money(c.cash+c.bank))aK(e,'Дети','Children',#(q.fam and q.fam.kids or{}))aK(e,'Знакомые','Contacts',#c.pp)local ar
for C,g in ipairs(c.pp)do if not ar or g.rel>ar.rel then ar=g end end
if ar then
aK(e,'Самый близкий','Closest contact',a.People.name(ar))
if c.dead and ar.rel>=60 then e[#e+1]={'s',a.F(d(-11065),a.People.name(ar))}end
end
aK(e,'Спасено жизней','Lives saved',a.Check.n('saved'))aK(e,'Выпущено учеников','Pupils taught',a.Check.n('taught'))
aK(e,'Сдержано обещаний','Promises kept',a.Check.n('kept'))aK(e,'Судебные дела','Legal cases',c.cases or 0)for C,z in ipairs(a.Press.history)do
local k=c.periods and c.periods[z]if k then e[#e+1]={'r',a.T(a.Press.KINDS:get(z).t),tostring(k)}end
end
if c.dead then aK(e,'Причина смерти','Cause of death',a.T(aO.CAUSE[c.dead.cause]or aO.CAUSE.ill))end
e[#e+1]={'g',{d(-11066),s.link('deeds')},{d(-11067),s.link('chapters')},{d(-11068),s.link('perks')},{d(-11069),s.link('rep')}}return e
end
local function wx(c)if c.home and c.home.town==c.town then return a.Civic.wardInfo(aO.town(),G.wardOf(c.home.plot))end
end
function Q.speed(c)local k,i_=0,false
for C,g in ipairs(c.pp)do
if g.town==c.town then k=k+1;i_=i_ or g.kin or g.mate end
end
return 1+math.min(2,k)+(i_ and 2 or 0)+(c.job and c.job.town==c.town and 1 or 0)+((c.fame and c.fame[c.town]or 0)>=20 and 1 or 0)+(c.cash+c.bank>=1000 and 1 or 0)
end
function Q.adjust()local c,q=a.st.hero,a.st
if not c or c.dead or c.jail or c.army or q.way then return end
if not c.home or c.home.town~=c.town or c.homeDay==q.day then return end
c.homeDay=q.day
if c.settled~=c.town then
c.settled,c.adjust=c.town,56
a.news({'2i+','2i+'},0,G.pair(aO.town()))
end
if(c.adjust or 0)>0 then
c.adjust=math.max(0,c.adjust-Q.speed(c))if c.adjust==0 then
a.Mind.change(c,-10);a.Self.fame(c.town,2)a.news({'2i-','2i-'},0,G.pair(aO.town()))elseif q.day%7==0 then a.Mind.change(c,5)end
end
if q.day%28~=0 then return end
local p=wx(c)if p.clean<=3 then aO.fx({clean=-6})elseif p.clean>=8 then aO.fx({clean=5})end
if p.safe<=3 then a.Mind.change(c,4)end
if p.prestige>=7 and#c.pp<a.People.MAX()then a.People.chance(aO.town(),c.home.plot,35)end
end
a.on('night',Q.adjust)function Q.penalty(c,b)return c.settled==b.id and(c.adjust or 0)>0 and((c.adjust+9)//10)or 0
end
T.register('neighbours','relocate',{'2j0','2j0'},{home=true,once=true,mins=60,tire=6,run=function(c,b)
local p=wx(c)if c.settled==c.town and(c.adjust or 0)>0 then c.adjust=math.max(1,c.adjust-5)end
local g=a.People.chance(b,c.home.plot,math.min(90,35+p.services*4+p.prestige*2))if g then g.rel=math.min(100,g.rel+6);return a.People.name(g)end
a.Mind.change(c,-2)
return d(-11073)end})function Q.rows(e,c)if c.settled==c.town and(c.adjust or 0)>0 then
e[#e+1]={'bar',d(-11074),(56-c.adjust)*100//56}e[#e+1]={'s',a.F(d(-11075),(c.adjust+Q.speed(c)-1)//Q.speed(c))}
end
e[#e+1]={'b',d(-8738),s.link('wards')}if c.home and c.home.town==c.town then e[#e+1]=s.action('neighbours')end
end
end
do
local a=Sim
local s,J,E,w,d=a.U,a.W,a.Hero,a.Town,a.L
local u7='simlang.txt'function a.setLang(dp)a.ru=dp
if ctx and ctx.storage then pcall(function()ctx.storage:write(u7,dp and'ru'or'en')end)end
s.page=1
end
local function f2(D1)local e=ctx and ctx.budget;if e and e.extend then pcall(e.extend,e,D1 or 4000)end end
local function tg(a6)if not(ctx and ctx.after)then return false end
local ac,l,u=pcall(function()return ctx:after(30,a6)end)return ac and l~=false and not u
end
function s.prepare()local av=s.stack[#s.stack]local bT=av and s.heavy[av[1]]if not bT or s.busy then return end
local fI,fY=bT()if not fI then return end
local function df()f2(30000)if not s.busy then return end
local ac,dm=a.Log.call('timer '..tostring(fY),fI)s.busy,s.busyGo=nil,nil
if not ac then a.err=dm;a.note(tostring(dm))end
s.redraw()end
s.busy,s.busyGo=fY,df
if not tg(df)then df()end
end
function a.begin(cU,ym,aw,qj,cv,oc)local b9=(ctx and ctx.clock and ctx.clock.millis and math.tointeger(ctx.clock:millis()//1)or 1)%1000000+cU
if cv and cv~=''then b9=tonumber(cv)+cU*1000000 end
J.size(a.Create and a.Create.size)
a.prepareSave()local b5=J.make(b9,cU,oc)s.home('gen',20)local function hk()local q=a.st
q.level=a.Create.level or 2
local fq={}for z,b in ipairs(q.towns)do fq[#fq+1]={z,w.pop(b)}end
table.sort(fq,function(i,e)return i[2]<e[2]end)
local z=ym==3 and 1 or ym==2 and fq[#fq*3//4][1]or fq[#fq//4][1]if qj and a.Story then a.Story.begin(qj,aw);a.Create.p=nil
else
E.new(z,aw)a.news({'2j4','2j4'},z,w.pair(q.towns[z]))
end
a.TownArt.forget();a.Map.forget();a.Map.center,a.Map.sel,a.Map.trace,a.Map.pin=nil,nil,nil,nil
a.fire('begin')a.save()s.home('hero')if a.Story then a.Story.tick()end
end
local nh,wS=false,a.memKB()local df
local function oC()if not nh or a.genTap~=oC then return end
nh=false
local ac,dm=a.Log.call('generation',df)if not ac then
nh,b5,a.genTap,a.st=false,nil,nil,nil
a.err=dm
s.home('start')a.note(tostring(dm))s.redraw()end
end
df=function()while b5 do
f2(20000)local bh=b5()if bh==0 then
b5,a.genTap=nil,nil
a.collect()hk()break
end
if a.memKB()>wS+96 then
a.collect()wS=a.memKB()end
s.stack[1][2]=bh
nh=tg(oC)if nh then break end
end
s.redraw()end
a.genTap,nh=oC,true
if not tg(oC)then oC()end
end
function on_load(o)ctx=o or ctx
local ac,n=pcall(function()return ctx.storage:read(u7)end)a.ru=not(ac and type(n)=='string'and n:match('^en'))a.Log.start()s.home('start')end
function on_draw(i,e)local t=e or i
f2()local ac,dm=true
if not s.busy then ac,dm=a.Log.call('prepare',s.prepare)end
if ac then ac,dm=a.Log.call('draw',s.draw,t)end
if not ac then t:clear(0);pcall(function()t:text(8,8,'ERR',{font=s.font(20)});t:text_box(8,40,464,700,tostring(dm),{font=s.font(16)})end);a.err=dm end
end
local sw,sx
function on_input(o,u)if not u then u=o else ctx=o or ctx end
f2()local bJ=true
local ac,dm=a.Log.call('input',function()if u.type=='key'then
if u.phase and u.phase~='down'then return end
bJ=s.key(u.key)elseif u.type=='pointer'and u.phase=='down'then sw,sx=u.x or 0,u.y or 0;return
elseif u.type=='pointer'and u.phase=='up'or u.type=='touch'then
local h,m=u.x or 0,u.y or 0
local aB,y=h-(sw or u.down_x or h),m-(sx or u.down_y or m)sw,sx=nil,nil
if a.genTap then a.genTap()elseif s.busy then s.busyGo()elseif not s.swipe(aB,y)then s.tap(h,m)end
else return end
if a.Story and a.st and a.st.hero then a.Story.tick();if a.Scene then a.Scene.tick()end end
s.prepare()s.redraw()end)if not ac then a.err=dm;a.note(tostring(dm));s.redraw()end
return bJ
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
local bR,aO=a.Hall,a.House
local S={}local function aL(i)return i and a.st.towns[i.t]end
local Bn={{'2j5','2j5'},{'2j6','2j6'},{'2j7','2j7'},{'2j8','2j8'}}
local vo={2,4,2,5}local function rd(f)return f.cap>0 or f.id=='farm'or f.id=='fishery'or f.id=='sawmill'end
local function bN()if not S.home then return af.list[af.by[S.kinds[S.n]]]end
return af.list[af.by[S.p==4 and'offices'or S.p==1 and(S.w==1 and'hut'or'house')or S.fl<=3 and'rows'or'tenement']]
end
local function fR()return math.min(vo[S.w],S.p==1 and 2 or 5)end
local function t4(f)if not(S.home and S.fl)then return aO.plan(f)end
local aH,l=aO.plan(f),{}for x=1,S.fl do
local p=''for o=1,S.rm do
local h=S.p==1 and(aH[x]and aH[x]:sub(o,o)or'')or S.p==4 and'f'or S.p==3 and x==1 and(o%2==1 and's'or'p')or'r'
p=p..(h~=''and h or'e')end
l[x]=p
end
return l
end
local function aH(b,f)return aO.cost(b,f,t4(f),S.w)end
local function tA(b)return not(S.at and w.ownerOf(b.plots[S.at])==2)end
local function eF(b,f,K)local q,c=a.st,a.st.hero
local aw,o=S.who,S.c>0 and bR.crews(b)[S.c]
local dS=aw=='hero'and tA(b)and w.land(b)or 0
local ay=S.at and b.plots[S.at]~=0 and w.at(b,S.at)local B7=ay and bR.razeCost(b,ay)or 0
K=K+B7
if bR.purse(b,aw)<K+dS then a.note(aw=='hero'and d(-994)or d(-6564));return false end
if ay and w.condOf(b.plots[S.at])>0 then w.close(b,S.at,'razed')end
if ay and b.rp then b.rp[S.at]=nil end
local j=w.build(b,af.by[f.id],false,aw=='hero'and 2 or nil,S.at)if not j then a.note(d(-11081));return false end
if dS>0 then a.pay('hero',{b.id,'gov'},dS,'land')end
a.pay(bR.acc(b,aw),aw=='hero'and{b.id,'biz'}or{b.id,'folk'},K,'build')local dJ=o and af.weeks(f)*bR.KIND:get(o.k)[5]//100 or 255
local cE=o and bR.late(o)if cE then dJ=dJ+2+a.rnd(3)end
b.plots[j]=b.plots[j]&~(255<<8)|V(dJ,1,255)<<8
aO.setWall(b,j,S.w)if f.cap>0 or f.id=='offices'then q.plans=q.plans or{};q.plans[b.id*1000+j]={k=af.by[f.id],r=t4(f)}end
if o then bR.done(o,cE)else q.self={t=b.id,i=j,left=af.weeks(f)*10}end
if aw=='hero'then a.Legacy.site(b,j,f)end
if S.biz and a.Biz.start then a.Biz.start(b,j)end
local X=aw=='gov'and bR.mayorHere(b)if X then X.appr=L(100,X.appr+3)end
w.touch(b)a.note(o and a.F(d(-11082),a.People.name(o),af.weeks(f)*bR.KIND:get(o.k)[5]//100)
or a.F(d(-11083),q.self.left))s.back();s.back()return true
end
s.screens.project=function(i)
local b=aL(i)if not b then return{{'h',d(-11084)}}end
if S.a~=i then
S={a=i,who=i.who or'hero',at=i.at,biz=i.biz,kinds=i.kinds or{},home=i.home,n=1,c=3,p=1,fl=1,rm=2}local f=bN()S.w=(S.home or not rd(f))and 2 or 1
end
local e={{},{'s',w.name(b)..d(-11085)}}
if S.home then
e[#e+1]={'t',d(-11086)}for k,aB in ipairs(Bn)do e[#e+1]={'b',(S.p==k and'[x]  'or'[  ]  ')..G(aB),function()S.p=k;if k>1 and S.rm<3 then S.fl,S.rm=2,4 end
end}end
elseif#S.kinds>1 then
local aK={'g'}for k,z in ipairs(S.kinds)do aK[#aK+1]={G(af.list[af.by[z]].name),function()S.n=k end,S.n==k}end
e[#e+1]=aK
end
local f=bN()if not f.open then
e[#e+1]={'t',d(-9049)}local aK,cU={'g'},a.year()for r=1,aO.walls().n do
local h=aO.walls():get(r)if cU>=h[4]and(r~=1 or rd(f))then aK[#aK+1]={G(h[1])..(S.home and a.F(d(-11087),vo[r])or''),function()S.w=r end,S.w==r}end
end
e[#e+1]=aK
if not rd(f)then e[#e+1]={'s',d(-11088)}end
end
if S.w==1 and not rd(f)then S.w=2 end
f=bN()local lV=aO.walls():get(S.w)if S.home then
local av=fR()S.fl,S.rm=V(S.fl,1,av),V(S.rm,1,5)
f=bN()if av>1 then e[#e+1]={'slide',d(-11089),S.fl,av,function(y)S.fl=y end}else e[#e+1]={'r',d(-11089),'1'}end
e[#e+1]={'slide',d(-11090),S.rm,5,function(y)S.rm=y end}e[#e+1]={'s',d(-11091)}
else
local k=0
for C,l in ipairs(t4(f))do k=k+#l end
e[#e+1]={'s',a.F(d(-11092),k)}end
e[1]={'h',a.F(d(-11093),G(f.name))..(f.open and''or', '..a.lower(G(lV[1])))}
local K=aH(b,f)e[#e+1]={'r',d(-6703),a.money(K)}if S.who=='hero'and tA(b)then e[#e+1]={'r',d(-11094),a.money(w.land(b))}end
if not f.open then e[#e+1]={'s',a.F(d(-11095),a.lower(G(lV[1])),lV[2])}end
e[#e+1]={'b',d(-11096),function()s.go('tender',i)end}return e
end
s.screens.tender=function(i)local b=aL(i)if not b or S.a~=i then return{{'h',d(-11084)}}end
local f=bN()local qW=aH(b,f)
local e={{'h',a.F(d(-11097),G(f.name))},{'s',w.name(b)..d(-11098)}}local bZ=S.who=='hero'and f.cap>0 and f.cap<=8 and S.w==1 and not a.st.self
if not bZ and S.c==0 then S.c=3 end
local o=S.c>0 and bR.crews(b)[S.c]local K=o and bR.price(o,qW,S.who=='hero')or qW*45//100
local dS=S.who=='hero'and tA(b)and w.land(b)or 0
local ay=S.at and b.plots[S.at]~=0 and w.at(b,S.at)
if ay then dS=dS+bR.razeCost(b,ay)end
e[#e+1]={'h',d(-11099)}if bZ then
e[#e+1]={'b',(S.c==0 and'[x]  'or'[  ]  ')..d(-11100),function()S.c=0 end,a.money(qW*45//100)}
e[#e+1]={'s',d(-11101)}
end
bR.crewRows(e,b,qW,S.c,function(k)S.c=k end,S.who)e[#e+1]={'h',d(-11102)}e[#e+1]={'r',d(-939),a.money(K+dS)..(dS>0 and d(-11103)or'')}e[#e+1]={'r',d(-10985),o and a.F(d(-10999),af.weeks(f)*bR.KIND:get(o.k)[5]//100)or a.F(d(-11104),af.weeks(f)*10)}
local dt=bR.purse(b,S.who)<K+dS and(S.who=='hero'and d(-10988)or d(-6564))or nil
e[#e+1]={'b',S.who=='hero'and a.F(d(-11105),a.money(K+dS))or a.F(d(-11106),a.money(K)),
function()eF(b,f,K)end,nil,dt}if S.who=='hero'and a.Money then e[#e+1]=a.Money.creditRow(f.cap>0 and'h'or'b',K+dS,function()return eF(b,f,K)end)end
return e
end
local function tx(b,j)local n=a.st.self
if n and n.t==b.id and n.i==j then
if w.ownerOf(b.plots[j])~=2 or w.stageOf(b.plots[j])~=1 then a.st.self=nil;return end
return n
end
end
function bR.selfSite(b,j)return tx(b,j)~=nil end
local function fI(b,j)local q,c=a.st,a.st.hero
local n=tx(b,j)if not n then return end
n.left=n.left-1
n.day=q.day
q.min=q.min+210
E.fx({energy=-E.tire(22,true),food=-12})if n.left%3==0 then E.fx({health=-1},'tired')end
if n.left<=0 then
q.self=nil
b.plots[j]=b.plots[j]&~(255<<8)|1<<8
a.note(d(-11107))else a.note(a.F(d(-11108),n.left))end
end
s.spotMore[#s.spotMore+1]=function(e,b,j)local n=tx(b,j)if not n then return end
local q,c=a.st,a.st.hero
local ds=c.town~=b.id and d(-11109)or q.min+210>a.DAY and d(-10968)
or c.job and n.day==q.day and d(-11110)or c.energy<25 and d(-467)or nil
e[#e+1]={'b',d(-11111),function()fI(b,j)end,d(-11112),ds}
e[#e+1]={'s',a.F(d(-11113),n.left)}end
end

end}
