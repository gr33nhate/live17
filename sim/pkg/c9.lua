return{function()
do
local a=Sim
local d,G,w,s,J,af=a.L,a.T,a.Town,a.U,a.W,a.K
local a_=a.Towns
local V,N,L,a5=a.clamp,math.max,math.min,a.hash
local l7={}a.State=l7
local l4={{'rail',1860,0,0},{'water',1880,14,52,{sick=-30,clean=1}},{'univ',1890,10,60,{}},
{'med',1890,9,40,{care=1,sick=-10}},{'police',1900,7,30,{crime=-20,safe=1}},{'power',1910,22,80,{trade=8}},{'roads',1925,18,70,{reach=4,mud=1}},{'air',1935,16,60,{reach=2}},{'housing',1955,25,90,{pull=5,care=1}},}local k5={{'station',1880,20000,4,30,{reach=3,pull=5},1500,'rail'},
{'paving',1870,10000,3,20,{clean=1,mud=1},600},{'water',1880,15000,5,30,{sick=-30,clean=1},1000},{'square',1880,12000,3,20,{pull=5,clean=1},800},{'hospital',1890,30000,4,40,{care=1},2000,nil,'hospital'},{'tram',1895,30000,6,50,{trade=6,pull=5},3000},
{'power',1905,25000,5,40,{trade=5,safe=1},1500},{'stadium',1925,40000,4,40,{pull=5},4000,nil,'stadium'},}local rr,rz={},{}for f,t in ipairs(l4)do rr[t[1]]=f end
for f,t in ipairs(k5)do rz[t[1]]=f end
local cO=a.data(1660,0,21,"|n_rail:01|n_water:02|n_univ:03|n_med:04|n_police:05|n_power:06|n_roads:07|n_air:08|n_housing:09|t_station:0A|t_paving:0B|t_water:0C|t_square:0D|t_hospital:0E|t_tram:0F|t_power:0G|t_stadium:0H|up:0I|down:0J|times:0K|start:0L")local function jg(b)return b.nat or 1 end
local function gT()local m=a.year();return(m>=1914 and 3 or 0)+(m>=1940 and 4 or 0)end
local function Z(k)local q=a.st
q.nt=q.nt or{}local l=q.nt[k]if not l then
l={base=3+a5(q.seed,k,9701)%5,i=0,o=0,d={},e=gT()}l.r=l.base+l.e
q.nt[k]=l
end
return l
end
l7.rec=Z
function a_.ntax(b)return Z(jg(b)).r end
function a_.stateAcc(b)local bM=a_.capital(b)if not bM then return end
if not bM.state then bM.state=0 end
return{bM.id,'state'},bM
end
function a_.canLend(b,K)local C,bM=a_.stateAcc(b)return bM and bM.state-K>=-a_.people(bM)*400
end
function a_.taxes(b,mS)local o,t=w.scan(b),b.emp or 0
if o.jobs==0 then return 0 end
return(t*620+o.prod*t//o.jobs*400+o.trade*t//o.jobs*200)*mS//100
end
local tz=a.pay
function a.pay(aZ,au,K,aN)tz(aZ,au,K,aN)local lN=a.st and a.st.towns
if type(au)=='table'and au[2]=='state'then local l=Z(jg(lN[au[1]]));l.i=l.i+K//100 end
if type(aZ)=='table'and aZ[2]=='state'then local l=Z(jg(lN[aZ[1]]));l.o=l.o+K//100 end
end
local function aa(t,I)return t and t[I]or 0 end
local function K(b,I)
local k=0
local l=a.st.nt and a.st.nt[jg(b)]if l then for z in pairs(l.d)do local t=l4[rr[z]];if(l.q and l.q[z]or 10)>=4 then k=k+aa(t and t[5],I)end end end
if b.big then for z in pairs(b.big)do local t=k5[rz[z]];if(b.bq and b.bq[z]or 10)>=4 then k=k+aa(t and t[6],I)end end end
return k
end
function l7.has(b,I)return K(b,I)>0 end
local bf=a.Rules
local Eo,EX=bf.pct,bf.scales
function bf.pct(b,bG)return N(10,Eo(b,bG)+K(b,bG))end
function bf.scales(b,v)EX(b,v)v.care,v.clean,v.safe=v.care+K(b,'care'),v.clean+K(b,'clean'),v.safe+K(b,'safe')
end
local DF=a_.market
function a_.market(b)local cX,ef,bR,h2=DF(b)if ef then
cX=cX+K(b,'reach')local gB=a.month()if not h2 and(gB==3 or gB==4)and K(b,'mud')>0 then cX=cX+15 end
cX=L(99,cX)end
return cX,ef,bR,h2
end
local Ew=w.pull
function w.pull(b)return Ew(b)+K(b,'pull')end
local function mM(k)local bM=a_.capital({nat=k});return bM and a_.people(bM)or 0 end
local function EB(k)local aq
for C,b in ipairs(a.st.towns)do
if jg(b)==k and not b.cap and w.pop(b)>=400 and not w.rail(b)and not(a.Towns.gone and a.Towns.gone(b))and(not aq or w.pop(b)>w.pop(aq))then aq=b end
end
if not aq then return end
local bM=a_.capital(aq)local ae=bM and J.route(aq.id,bM.id,'foot')if not ae then return end
local bR=0
for C,gX in ipairs(ae.legs)do if gX[4]~=1 then bR=bR+gX[3]end end
return aq,ae,bR
end
local function DQ(k,t)if t[1]=='rail'then
local b,C,bR=EB(k)if not b then return end
return N(50000,bR*2500)*100,20+bR//2,b
end
if t[1]=='univ'then local bM=a_.capital({nat=k});if not bM or w.count(bM,'university')>0 then return end end
return N(150000,mM(k)*t[3])*100,t[4]end
local function tl(k,l)
local m=a.year()for C,t in ipairs(l4)do
if m>=t[2]and(t[1]=='rail'or not l.d[t[1]])then
local al,dG,b=DQ(k,t)if al then return t,al,dG,b end
end
end
end
function l7.next(k,l)return tl(k,l)end
local function DR(k,l)local o=l.c
l.c=nil
local t=l4[rr[o[1]]]
local bM=a_.capital({nat=k})local nW=a.st.hero and jg(a.Hero.town())if o[1]=='rail'then
local b=a.st.towns[o[4]]local ae=b and bM and J.route(b.id,bM.id,'foot')if ae then for C,gX in ipairs(ae.legs)do gX[4]=1 end end
J.graph,J.nets=nil,nil
if a.st.tl then for C,h in pairs(a.st.tl)do h.mm=nil end end
if b and nW==k then a.news(cO:get('n_rail')[3],a.st.hero.town,w.pair(b))end
return
end
l.d[o[1]]=a.year()if o[1]=='univ'and bM then w.build(bM,af.by.university,true,1)end
if nW==k then a.news(cO:get('n_'..o[1])[3],a.st.hero.town)end
w.touch(bM or a.st.towns[1])
end
local function oz(b,t)return(t[3]+w.scan(b).res*t[4])*100,t[5]end
local function zA(b,t)if b.big and b.big[t[1]]then return d(-10903)end
if a.year()<t[2]then return a.F(d(-10904),t[2])end
if w.scan(b).res<t[7]then return a.F(d(-10905),t[7])end
if t[8]=='rail'and not w.rail(b)then return d(-10906)end
end
local function zz(b,t)local al,dG=oz(b,t)b.bw={t[1],dG,al//dG+1}w.touch(b)end
local function FK(b)local z=b.bw[1]b.bw=nil
b.big=b.big or{}b.big[z]=a.year()local t=k5[rz[z]]if t[9]then w.build(b,af.by[t[9]],true,1)end
local X=a.st.civ and a.st.civ.of
if X and X.c==b.id then X.appr=V(X.appr+6,0,100)end
if a.Press and a.Press.note then a.Press.note('town',cO:get('t_'..z)[3],b.id,w.pair(b))else a.news(cO:get('t_'..z)[3],b.id,w.pair(b))end
w.touch(b)end
local function cp(bg,mQ,e7,b,p,bI)p=p or 10
if mQ>=e7 then
a.pay(bg,{b.id,'folk'},e7,'upkeep')if p<10 and bI%4==0 then p=p+1 end
elseif bI%6==0 and p>0 then p=p-1 end
return p
end
a.on('week',function()local q=a.st
if not q or not q.towns then return end
for C,b in ipairs(q.towns)do
local bI=q.day//7
if b.big then
b.bq=b.bq or{}for C,t in ipairs(k5)do
local z=t[1]if b.big[z]then b.bq[z]=cp({b.id,'gov'},b.gov,oz(b,t)//1500,b,b.bq[z],bI)end
end
end
local dO=b.bw
if dO then
if b.gov>=dO[3]then
a.pay({b.id,'gov'},{b.id,'folk'},dO[3],'works')
dO[2]=dO[2]-1
if dO[2]<=0 then FK(b)end
end
end
if b.cap then
local k=jg(b)local l=Z(k)local o=l.c
local bg=a_.stateAcc(b)l.q=l.q or{}for C,t in ipairs(l4)do
local z=t[1]if l.d[z]and t[3]>0 then l.q[z]=cp(bg,b.state,mM(k)*t[3]*100//1500,b,l.q[z],bI)end
end
if o and b.state>=o[3]then
local ac=q.towns[o[4]or b.id]or b
a.pay(bg,{ac.id,'folk'},o[3],'works')o[2]=o[2]-1
if o[2]<=0 then DR(k,l)end
end
local ax=a_.people(b)*3000+30000000
if b.state>ax then a.pay(bg,'world',b.state-ax,'reserve')end
end
end
end)
a.on('year',function()local q=a.st
if not q or not q.towns then return end
local c=q.hero
local nW=c and jg(a.Hero.town())local X=q.civ and q.civ.of
for C,b in ipairs(q.towns)do
if b.cap then
local k=jg(b)local l=Z(k)a_.stateAcc(b)l.li,l.lo,l.i,l.o=l.i,l.o,0,0
local co,t9=l.r,gT()-(l.e or 0)local t,al,dG,ac=tl(k,l)if t9>0 then l.r,l.e=L(30,l.r+t9),gT()elseif b.state<0 or l.lo>l.li and b.state<l.li*100 then l.r=L(30,l.r+1)elseif l.r>2 and b.state>l.li*200 and not(t and b.state>=al)then l.r=l.r-1 end
if l.r~=co and nW==k then
a.news(cO:get(l.r>co and(t9>0 and'times'or'up')or'down'),c.town,J.NATIONS[(k+q.seed)%#J.NATIONS+1],l.r)end
if not l.c and t and b.state>=al then
l.c={t[1],dG,al//dG+1,ac and ac.id or b.id}if nW==k then
local ai=a.lower(G(cO:get('n_'..t[1])[1]))..(ac and' — '..w.name(ac)or'')
a.news(cO:get('start'),c.town,J.NATIONS[(k+q.seed)%#J.NATIONS+1],ai)end
end
end
if not b.bw and not(X and X.c==b.id)and a5(q.seed,b.id,a.year(),9702)%3==0 then
for C,t in ipairs(k5)do
if not zA(b,t)then
local al=oz(b,t)if b.gov>=al*3//2 then zz(b,t)end
break
end
end
end
end
end)local function ao(o)return a.money(o)end
s.screens.works=function()local q=a.st
local b=a.Hero.town()local k=jg(b)local l=Z(k)local bg,bM=a_.stateAcc(b)local X=q.civ and q.civ.of
local p4=X and X.c==b.id and q.hero.town==b.id
local e={{'h',d(-10907)}}e[#e+1]={'t',d(-10908)}e[#e+1]={'r',d(-956),J.natName(k)}
e[#e+1]={'r',d(-7339),l.r..'%'}e[#e+1]={'r',d(-10909),a_.tax(b)..'%'}if bM then
e[#e+1]={'r',d(-10910),bM.state>=0 and ao(bM.state)or d(-10911)..ao(-bM.state)}
if l.li then e[#e+1]={'s',a.F(d(-10912),ao(l.li*100),ao(l.lo*100))}end
e[#e+1]={'s',d(-10913)}end
e[#e+1]={'h',d(-10914)}if l.c then
local r=cO:get('n_'..l.c[1])local ac=q.towns[l.c[4]]e[#e+1]={'note',a.F(d(-10915),G(r[1])..(l.c[1]=='rail'and ac and' — '..w.name(ac)or''),l.c[2],ao(l.c[3]))}
end
for C,t in ipairs(l4)do
if l.d[t[1]]then
local p=l.q and l.q[t[1]]or 10
e[#e+1]={'s',a.F(d(-10916),G(cO:get('n_'..t[1])[1]),l.d[t[1]],p,p<4 and d(-10917)or'')}
end
end
local t,al,C,ac=tl(k,l)if t and not l.c then
local r=cO:get('n_'..t[1])e[#e+1]={'s',a.F(d(-10918),G(r[1]),a.F(G(r[2]),ac and w.name(ac)or''),ao(al))}
end
e[#e+1]={'h',a.F(d(-10919),w.name(b))}e[#e+1]={'r',d(-10920),ao(b.gov)}if b.bw then
e[#e+1]={'note',a.F(d(-10915),G(cO:get('t_'..b.bw[1])[1]),b.bw[2],ao(b.bw[3]))}
end
for C,t in ipairs(k5)do
local r=cO:get('t_'..t[1])local aN=zA(b,t)if not(aN and a.year()<t[2])then
local al,dG=oz(b,t)e[#e+1]={'h',G(r[1])}e[#e+1]={'s',G(r[2])}if aN then
local p=b.big and b.big[t[1]]and(b.bq and b.bq[t[1]]or 10)e[#e+1]={'s',a.cap(aN)..(p and a.F(d(-10921),b.big[t[1]],p,ao(oz(b,t)//1500))..(p<4 and d(-10922)or'')or'.')}
else
e[#e+1]={'r',d(-10923),a.F(d(-10924),ao(al),dG)}if p4 then
local dN=b.bw and d(-10925)or b.gov<al and d(-10926)or nil
e[#e+1]={'b',d(-10927),function()zz(b,t)a.note(a.F(d(-10928),G(r[1])))end,nil,dN}end
end
end
end
if not p4 then e[#e+1]={'s',d(-10929)}end
return e
end
local ts=s.screens.office
s.screens.office=function()local e=ts()local X=a.st.civ and a.st.civ.of
return e
end
local lc=s.screens.city
s.screens.city=function()local e=lc()local b=a.Hero.town()local bJ={}if b.big then for C,t in ipairs(k5)do if b.big[t[1]]then bJ[#bJ+1]=a.lower(G(cO:get('t_'..t[1])[1]))end end end
if bJ[1]then e[#e+1]={'s',d(-10930)..table.concat(bJ,', ')..'.'}end
return e
end
end
do
local a=Sim
local d,G,w,s,af,E=a.L,a.T,a.Town,a.U,a.K,a.Hero
local V,N=a.clamp,math.max
local bT={}a.Hall=bT
local aG=a.data(1681,3,3,nil)bT.KIND=aG
local AU=a.data(1684,3,3,nil)local function gR(b)local q=a.st
q.crews=q.crews or{}local Q=q.crews[b.id]if not Q then
Q={}for p=1,4 do
local l=a.hash(q.seed,b.id,p,401)local f=p<=2 and 1 or p-1
local v=2+l%9
local mx=l//7%10
Q[p]={n=l//11%12+1,s=l//13%12+1,k=f,h=mx,d=v,l=v*(aG:get(f)[6]+(9-mx)*3)//100,x=v*aG:get(f)[7]*(10-mx)//1000}
end
q.crews[b.id]=Q
end
return Q
end
bT.crews=gR
function bT.crewName(o)return a.People.name(o)..' · '..G(aG:get(o.k)[1])end
function bT.fame(o)local fp=(o.l+2*o.x)*10//N(1,o.d)return a.F(d(-10940),o.d,o.l,o.x)
..(o.d<3 and d(-10941)or fp<=2 and d(-10942)or fp<=6 and d(-10943)or d(-10944))end
function bT.price(o,aH,W)return aH*aG:get(o.k)[3]//100*(100-(W and o.cut or 0))//100 end
function bT.done(o,cG,qE)o.d=o.d+1
if cG then o.l=o.l+1 end
if qE then o.x=o.x+1 end
o.cut=nil
end
function bT.late(o)return a.rnd(100)<=aG:get(o.k)[6]+(9-o.h)*3 end
function bT.skimp(o)return a.rnd(1000)<=aG:get(o.k)[7]*(10-o.h)end
local function mF(b)
local X=a.st.civ and a.st.civ.of
return X and X.c==b.id and a.st.hero.town==b.id and X
end
local function jY(b,f,g)local aP=w.ownerOf(g)if aP==2 then return'hero'end
if mF(b)and(aP==1 or f.id=='church')then return'gov'end
end
bT.payer=jY
bT.mayorHere=mF
local function mQ(b,av)return av=='hero'and a.st.hero.cash or b.gov end
bT.purse=mQ
local function bg(b,av)return av=='hero'and'hero'or{b.id,'gov'}end
bT.acc=bg
local function of(b,f)return N(500,w.cost(b,f)//10)end
bT.razeCost=of
function bT.canRaze(b,f,g,j)if w.ownerOf(g)==2 then return not(a.Biz and a.Biz.of(b,j))end
return mF(b)and w.ownerOf(g)==1
end
a.on('week',function()local q=a.st
if not q or not q.towns then return end
for C,b in ipairs(q.towns)do
if b.rp then
for j,l in pairs(b.rp)do
local f,g=w.at(b,j)local a0=g and w.condOf(g)or 0
local o=gR(b)[l[3]]or gR(b)[2]local x=aG:get(o.k)local av=l[4]==1 and'hero'or'gov'if not f or a0==0 or a0>=l[1]or w.stageOf(g)==1 or av=='hero'and w.ownerOf(g)~=2 then b.rp[j]=nil
else
local aA=w.fix(b,j)*x[3]//100*(100-(l[5]or 0))//100//x[4]
if mQ(b,av)>=aA then
a.pay(bg(b,av),{b.id,'folk'},aA,'repair')l[2]=l[2]+1
if l[2]==1 and not l[6]and bT.late(o)then l[2]=0;l[6]=1 end
if l[2]>=x[4]then
l[2]=0
local by=a0+1
if by>=l[1]then
b.rp[j]=nil
local qE=bT.skimp(o)local ht=a.People.name(o)
if qE then by=a0;a.news({'2h1','2h1'},b.id,{ht,ht},f.name,by)else a.news({'2h2','2h2'},b.id,f.name,by)end
bT.done(o,l[6],qE)end
local p=w.setCond(b.plots[j],by)if w.stageOf(p)==2 and by>=3 then p=p&~(3<<6)&~(255<<8)end
b.plots[j]=p
w.touch(b)end
end
end
end
if not next(b.rp)then b.rp=nil end
end
end
end)local function tJ(f,o)return N(1,af.weeks(f)//3)*aG:get(o.k)[5]//100+1 end
local function qs(b,j,f,k)local g=b.plots[j]local av=w.condOf(g)==0 and w.ownerOf(g)~=2 and mF(b)and'gov'or jY(b,f,g)if not av then return end
local o=gR(b)[k]or gR(b)[3]local al=bT.price(o,of(b,f),av=='hero')if mQ(b,av)<al then a.note(av=='hero'and d(-10947)or d(-10948));return end
if w.condOf(g)>0 and w.stageOf(g)~=2 then w.close(b,j,'razed')end
a.pay(bg(b,av),{b.id,'folk'},al,'build')if b.rp then b.rp[j]=nil end
local c=a.st.hero
if c.home and c.home.town==b.id and c.home.plot==j then c.home=nil end
local cG=bT.late(o)b.rz=b.rz or{}
b.rz[j]={tJ(f,o)+(cG and 1+a.rnd(2)or 0),k,cG,w.ownerOf(g)==2 or nil}local X=mF(b)local sc=f.cat=='care'or f.id=='church'or f.id=='park'if X and w.ownerOf(g)~=2 then
X.appr=V(X.appr-(sc and 6 or 1),0,100)a.news({'2h5','2h5'},b.id,w.pair(b),f.name)
end
a.note(a.F(d(-10950),a.People.name(o),tJ(f,o)))while s.stack[#s.stack]and(s.stack[#s.stack][1]=='house'or s.stack[#s.stack][1]=='repair')do s.back()end
end
function bT.razing(b,j)return b.rz and b.rz[j]end
a.on('week',function()local q=a.st
if not q or not q.towns then return end
for C,b in ipairs(q.towns)do
if b.rz then
for j,l in pairs(b.rz)do
l[1]=l[1]-1
if l[1]<=0 then
b.rz[j]=nil
local f=w.at(b,j)b.plots[j]=l[4]and 2<<16 or 0
w.touch(b)bT.done(gR(b)[l[2]]or gR(b)[3],l[3])if f then a.news({'2h7','2h7'},b.id,f.name)end
end
end
if not next(b.rz)then b.rz=nil end
end
end
end)function bT.panel(b,j,f,g,m)
local cp,aD
if f.pub and a.Civic and a.Civic.keep then cp,aD=a.Civic.keep(b,f)end
local n
if cp then
n=a.F(d(-10952),aD,cp)..' '..(cp<100 and d(-10953)or cp>100 and d(-10954)or'')
elseif w.ownerOf(g)==2 then n=d(-10955)elseif jY(b,f,g)then n=d(-10956)
elseif f.pub then n=d(-10957)else n=d(-10958)end
local r=a.House.wallOf(b,j)
local yO=bT.razing(b,j)if yO then for p,du in ipairs(s.wrap(a.F(d(-10959),yO[1]),16,448))do s.text(16,m+(p-1)*20,du,16)end;return end
n=a.F(d(-10960),a.money(w.price(b,j)))..(r and a.F(d(-10961),a.lower(G(a.House.walls():get(r)[1])))or'')..n
for p,du in ipairs(s.wrap(n,16,448))do if p<=2 then s.text(16,m+(p-1)*20,du,16)end end
local l=b.rp and b.rp[j]if l then s.text(16,m+42,a.F(d(-10962),l[1]),16)end
if jY(b,f,g)then
local vQ=bT.canRaze(b,f,g,j)
s.btn(8,m+64,vQ and 228 or 464,54,d(-1523),function()s.go('repair',{t=b.id,i=j})end,true)if vQ then s.btn(244,m+64,228,54,d(-1525),function()s.go('hall_raze',{t=b.id,i=j})end)end
end
end
function bT.crewRows(e,b,aH,dE,D8,av)
for k,o in ipairs(gR(b))do
e[#e+1]={'b',(dE==k and'[x]  'or'[  ]  ')..bT.crewName(o),function()D8(k)end,a.money(bT.price(o,aH,av=='hero'))}e[#e+1]={'s',G(aG:get(o.k)[2])..' '..bT.fame(o)..(av=='hero'and o.cut and a.F(d(-10963),o.cut)or'')}
end
local o=gR(b)[dE]if o then e[#e+1]={'b',a.F(d(-10964),a.People.name(o)),function()s.go('crew',{t=b.id,n=dE})end}end
end
s.screens.crew=function(i)local b=i and a.st.towns[i.t]if not b then return{{'h',d(-10965)}}end
local Q=gR(b)i.n=V(i.n or 1,1,#Q)local q,c=a.st,a.st.hero
local o,bI=Q[i.n],a.st.day//7
local e={{'h',a.People.name(o)},{'s',a.cap(G(aG:get(o.k)[1]))..' · '..w.name(b)}}e[#e+1]={'t',bT.fame(o)}e[#e+1]={'t',o.met==bI and G(AU:get(o.h>=7 and 1 or o.h>=4 and 2 or 3))or d(-10966)}
if o.cut then e[#e+1]={'s',a.F(d(-10967),o.cut)}end
local cG=q.min+30>a.DAY and d(-10968)e[#e+1]={'b',d(-10969),function()q.min=q.min+30;o.met=bI end,d(-10970),
o.met==bI and d(-10971)or cG or nil}e[#e+1]={'b',d(-10972),function()o.tried=bI
if a.rnd(10)+E.q(5)*2+(c.fame and c.fame[b.id]or 0)//20>=6 then
o.cut=4+a.rnd(4)+(9-o.h)//2
a.note(a.F(d(-10973),o.cut))
else a.note(d(-10974))end
end,nil,o.cut and d(-10975)or o.tried==bI and d(-10976)or nil}return e
end
local bC={}
local function f7()return{{'h',d(-10977)}}end
s.screens.repair=function(i)local q=a.st
if not(i and i.t and q.towns[i.t])then return f7()end
local b,j=q.towns[i.t],i.i
local f,g=w.at(b,j)if not f or w.condOf(g)==0 or bT.razing(b,j)then return f7()end
local a0,av=w.condOf(g),jY(b,f,g)local I=b.id*1000+j
if bC.key~=I then bC={key=I,v=10,f=3}end
bC.v=V(bC.v,math.min(a0+1,10),10)local e={{'h',a.F(d(-10978),G(f.name))}}e[#e+1]={'bar',d(-970),a0*10,a0}
if a0<9 then e[#e+1]={'slide',d(-10979),bC.v-a0,10-a0,function(y)bC.v=a0+y end,bC.v..'/10',tostring(a0+1),'10'}end
e[#e+1]={'s',d(-10980)}
local l=b.rp and b.rp[j]if l then e[#e+1]={'note',a.F(d(-10981),l[1],bT.crewName(gR(b)[l[3]]or gR(b)[2]))}end
if not av then e[#e+1]={'t',d(-10982)};return e end
local gH=bC.v-a0
local o=gR(b)[bC.f]local x=aG:get(o.k)local K=bT.price(o,w.fix(b,j),av=='hero')//x[4]*x[4]*gH
e[#e+1]={'r',d(-939),a.money(K)..(av=='hero'and d(-10983)or d(-10984))}
e[#e+1]={'r',d(-10985),a.F(d(-10986),gH*x[4])}local dq=gH<=0 and d(-10987)or mQ(b,av)<K and(av=='hero'and d(-10988)or d(-6564))or nil
e[#e+1]={'b',a.F(d(-10989),bC.v),function()b.rp=b.rp or{}b.rp[j]={bC.v,0,bC.f,av=='hero'and 1 or nil,av=='hero'and o.cut or nil}a.note(a.F(d(-10990),a.People.name(o),bC.v,gH*x[4]))
end,nil,dq}if l then e[#e+1]={'b',d(-10991),function()b.rp[j]=nil;if not next(b.rp)then b.rp=nil end end}end
e[#e+1]={'h',d(-10992)}bT.crewRows(e,b,w.fix(b,j)*N(1,gH),bC.f,function(k)bC.f=k end,av)
return e
end
local m_={}s.screens.hall_raze=function(i)if not(i and i.t and a.st.towns[i.t])then return f7()end
local b=a.st.towns[i.t]local f,g=w.at(b,i.i)if not f then return f7()end
if bT.razing(b,i.i)then return{{'h',G(f.name)},{'t',a.F(d(-10993),b.rz[i.i][1])}}end
local b2=w.ownerOf(g)==2
local av=b2 and'hero'or'gov'local sc=not b2 and w.condOf(g)>0 and(f.cat=='care'or f.id=='church'or f.id=='park')if m_.key~=b.id*1000+i.i then m_={key=b.id*1000+i.i,n=3}end
local o=gR(b)[m_.n]local e={{'h',a.F(d(-10994),G(f.name))},
{'s',(b2 and d(-10995)or d(-10996))
..(sc and d(-10997)or'')},{'h',d(-10998)}}bT.crewRows(e,b,of(b,f),m_.n,function(k)m_.n=k end,av)e[#e+1]={'r',d(-10985),a.F(d(-10999),tJ(f,o))}
e[#e+1]={'b',a.F(d(-11000),a.money(bT.price(o,of(b,f),av=='hero'))),function()s.back();qs(b,i.i,f,m_.n)end}return e
end
s.spotMore[#s.spotMore+1]=function(e,b,j)local f,g=w.at(b,j)if not f then return end
if w.condOf(g)==0 then
if w.ownerOf(g)==2 or mF(b)and w.ownerOf(g)==1 then
e[#e+1]={'b',a.F(d(-11001),a.money(of(b,f))),function()s.go('hall_raze',{t=b.id,i=j})end}end
end
if w.condOf(g)==0 or w.stageOf(g)==1 then return end
if f.cap==0 and a.House and a.House.drawn(f)then
e[#e+1]={'b',f.open and d(-11002)or d(-11003),function()s.go('house',{t=b.id,i=j})end}end
if bT.razing(b,j)then e[#e+1]={'s',a.F(d(-10959),b.rz[j][1])}
elseif jY(b,f,g)then
local aI={'g',{d(-1523),function()s.go('repair',{t=b.id,i=j})end}}if bT.canRaze(b,f,g,j)then aI[3]={d(-1525),function()s.go('hall_raze',{t=b.id,i=j})end}end
e[#e+1]=aI
end
end
end
do
local a=Sim
local d,ag,af,J,w,E,s=a.L,a.F,a.K,a.W,a.Town,a.Hero,a.U
local V,L,N,a5=a.clamp,math.min,math.max,a.hash
local ie={}a.Life=ie
local function sn()local q,c=a.st,a.st.hero
local b=c and q.towns[c.town]local _=a.Press and a.Press.active
local m,F,K=a.year(),{},5
local function aa(y,dm,ds)K=K+y;F[#F+1]={y,{dm,ds}}end
if _ and b then
if _('war',b.id)then aa(200,'война','the war')end
if _('harvest',b.id)then aa(15,'неурожай','the failed harvest')end
if _('crisis',b.id)then aa(-30,'кризис','the crisis')end
if _('boom',b.id)then aa(5,'хорошие времена','the good times')end
end
if m>=1930 and m<1936 then aa(-20,'великая депрессия','the depression')end
if m>=1939 and m<1947 then aa(30,'карточки и дефицит','rationing and shortages')end
local bM=b and a.Towns and a.Towns.capital and a.Towns.capital(b)
if bM and(bM.state or 0)<0 then aa(15,'долги казны страны','the country\'s debts')end
return K,F
end
ie.drivers=sn
local function gm()local q=a.st
if not q or not q.hero then return end
q.px,q.wx=q.px or 10000,q.wx or 10000
local i=sn()local v=q.px*i//48000
if v==0 and i>0 and a5(q.seed,q.day,9801)%48000<q.px*i%48000 then v=1 end
q.px=V(q.px+v,5000,90000)local eU=q.px-q.wx
q.wx=q.wx+(eU>0 and(eU+11)//12 or eU<0 and eU//24 or 0)end
a.on('week',gm)a.on('year',function()local q=a.st
if not q or not q.hero then return end
local xA,b4=q.lpx or 10000,q.lwx or 10000
local g,r=q.px or 10000,q.wx or 10000
q.lpx,q.lwx=g,r
local sm,so=(g-xA)*1000//xA,(r-b4)*1000//b4
if sm>=30 or sm<=-10 then
a.news({'2hy','2hy'},0,ie.pct(sm),ie.pct(so))
end
end)function ie.pct(y)local i=math.abs(y)return(y>0 and'+'or y<0 and'-'or'')..i//10 ..(i%10>0 and(a.ru and','or'.')..i%10 or'')..' %'end
local nb=w.wage
function w.wage(b,aH)return a.wx(nb(b,aH))end
local Be=4
local function cM(b,j)
local v,o=(j-1)//36,(j-1)%36
local h,m=o%6,o//6
local y=0
for c8=-1,1 do
for cF=-1,1 do
local eg,cI=h+cF,m+c8
if(cF~=0 or c8~=0)and eg>=0 and eg<6 and cI>=0 and cI<6 then
local f,g=w.at(b,v*36+cI*6+eg+1)if f then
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
local function xM(j)local v,o=(j-1)//36,(j-1)%36
if v>0 then return-Be*v end
local l=math.abs(2*(o//6)-5)+math.abs(2*(o%6)-5)
return l<=2 and 15 or l<=4 and 8 or l<=6 and 3 or 0
end
local function ub(b)local y=0
local t=a.Civic and a.Civic.econ and a.Civic.econ(b)y=y+(t==1 and 10 or t==3 and-8 or t==4 and-20 or 0)local cj=a.Civic and a.Civic.scales and a.Civic.scales(b)if cj then y=y+((cj.safe or 5)-5)*3 end
if a.Towns and a.Towns.gone and a.Towns.gone(b)then y=y-40 end
if a.Towns and a.Towns.sick and a.Towns.sick(b)then y=y-5 end
return y
end
ie.townPart=ub
function w.spot(b,j)if not(a.st and j and b.plots[j])then return 100 end
local bI=a.st.day//7
local yS=w.scan(b)
local o=yS.spot
if not o or o.w~=bI then o={w=bI,town=ub(b)};yS.spot=o end
local y=o[j]if not y then
local v=w.wardOf(j)if not o[-v]then o[-v]=(a.Civic.wardInfo(b,v).prestige-5)*2 end
y=V(100+xM(j)+cM(b,j)+o.town+o[-v],40,165)o[j]=y
end
return y
end
function ie.why(b,j)local F={}local A,k,zB=xM(j),cM(b,j),ub(b)local yo=a.Civic.wardInfo(b,w.wardOf(j)).prestige
if yo>=7 then F[#F+1]=d(-11005)elseif yo<=3 then F[#F+1]=d(-11006)end
if A>=8 then F[#F+1]=d(-11007)elseif A<0 then F[#F+1]=d(-11008)end
if k>=6 then F[#F+1]=d(-11009)elseif k<=-6 then F[#F+1]=d(-11010)end
if zB>=8 then F[#F+1]=d(-11011)elseif zB<=-8 then F[#F+1]=d(-11012)end
return F
end
local tO=w.rent
function w.rent(b,f,j)
local y=tO(b,f,j)if not j then return y end
local fv=w.spot(b,j)return y*fv//100
end
a.on('week',function()local q=a.st
if not(q and q.towns and a.Towns and a.Towns.outbreak)then return end
local m=a.year()for C,i in ipairs(q.towns)do
local l=q.tl and q.tl[i.id]
if l and l.sick and l.sick>=2 then
for C,e in ipairs(q.towns)do
local kL=q.tl and q.tl[e.id]if e~=i and not(kL and(kL.sick or kL.sy==m))and w.pop(e)>=30 then
local v=J.dist(i.cells[1],e.cells[1])local h2=w.rail(i)and w.rail(e)if v*J.KM<=40 or h2 and v*J.KM<=120 then
local cj=a.Civic and a.Civic.scales and a.Civic.scales(e)local CQ=cj and(cj.care or 4)+(cj.clean or 5)or 9
local aV=V(130-CQ*6,15,130)//(1+v//(h2 and 8 or 4))if a5(q.seed,q.day,i.id*97+e.id,9802)%1000<aV then a.Towns.outbreak(e,l.sk,i)end
end
end
end
end
end
end)function ie.fuel(c)local ab=c.home
if not ab or not ab.own or c.dead or c.jail or c.army or not a.winter()then return 0 end
local b=a.st.towns[ab.town]local f=b and w.at(b,ab.plot)return f and a.px(100+L(f.cap,30)*8)or 0
end
a.on('week',function()
local c=a.st and a.st.hero
local K=c and ie.fuel(c)or 0
if K==0 then return end
local b=a.st.towns[c.home.town]local dD=L(K,c.cash)if dD>0 then a.pay('hero',{b.id,'biz'},dD,'fuel')end
if dD<K then c.mood=N(0,c.mood-6);a.news({'2i5','2i5'},0)end
end)local wx=s.screens.era
if wx then
s.screens.era=function(...)local e=wx(...)local q=a.st
local g,r=q.px or 10000,q.wx or 10000
local C,aN=sn()local Q={}for C,t in ipairs(aN)do Q[#Q+1]=a.T(t[2])end
table.insert(e,2,{'r',d(-11014),ie.pct((g-10000)//10)})
table.insert(e,3,{'r',d(-11015),ie.pct((r-10000)//10)})table.insert(e,4,{'s',#Q>0 and ag(d(-11016),table.concat(Q,', '))or d(-11017)})
return e
end
end
end
do
local a=Sim
local d,s,T,aO,_,U=a.L,a.U,a.A,a.Hero,a.People,a.Check
local R={}a.Archive=R
local cW={{'2iA','2iA'},{'2iB','2iB'},{'2iC','2iC'},{'2iD','2iD'},{'2iE','2iE'},{'2iF','2iF'}}
local kY={75,350,270,180,20,10}local dh={{'2iG','2iG'},{'2iH','2iH'},{'2iI','2iI'},{'2iJ','2iJ'}}function R.keep(z,g)local c=a.st.hero
c.keeps=c.keeps or{}if c.keeps[z]then return end
c.keeps[z]={day=a.st.day,town=c.town,status=1,gen=0,who=g and{n=g.n,s=g.s,f=g.f,name=g.name}or nil}
a.news({'2iK','2iK'},0,cW[z])end
function R.inherit(ay,c)c.books=ay.books
for j,l in pairs(ay.keeps or{})do
if l.status==1 then
c.keeps=c.keeps or{}c.keeps[j]={day=l.day,town=l.town,status=1,gen=l.gen+1,who=l.who}
end
end
end
local function nu(c,z)local l=c.keeps and c.keeps[z]return l and l.status==1 and l
end
local function bz(c,g)for C,p in ipairs(c.pp)do if g==p and g.town==c.town then return true end end
end
local function cN(j)return a.px(kY[j])end
T.register('souvenir','archive',{'2iL','2iL'},{mins=20,
test=function(c,b,j,h)if not h or not nu(c,h.id)then return d(-11030)end
if h.to then
if not bz(c,h.to)then return d(-11031)end
elseif b.biz<cN(h.id)then return d(-11032)end
end,run=function(c,b,j,h)local l=nu(c,h.id)if h.to then
l.status=3
a.Memory.remember(h.to,'help')h.to.rel=math.min(100,h.to.rel+12);a.Self.mark('generous')return d(-11033)end
l.status=2
a.pay({b.id,'biz'},'hero',cN(h.id),'sale')
a.Mind.change(c,5)return a.T(cW[h.id])..' +'..a.money(cN(h.id))end})local function wa(j,g)local h={id=j,to=g}local aR=g and d(-11034)or d(-823)return{'b',g and _.name(g)or aR,function()s.ask(aR..'?',a.T(cW[j])..' · '..(g and _.name(g)or a.money(cN(j))),aR,function()
local C,dC=T.run(T.by.souvenir,nil,h)return dC
end)end,not g and a.money(cN(j))or nil,T.can(T.by.souvenir,nil,h)}end
s.screens.keeps=function()local c=a.st.hero
local e={{'h',d(-11035)},{'s',d(-11036)}}
if not c.keeps then e[#e+1]={'t',d(-11037)}end
for j,aR in ipairs(cW)do
local l=c.keeps and c.keeps[j]if l then
e[#e+1]={'b',a.T(aR),function()s.go('keepsake',j)end,a.T(dh[l.status])}
e[#e+1]={'s',a.st.y0+l.day//336 ..' · '..a.Town.name(a.st.towns[l.town])}end
end
return e
end
s.screens.keepsake=function(j)local c=a.st.hero
local l=c.keeps and c.keeps[j]if not l then return s.screens.keeps()end
local e={{'h',a.T(cW[j])},{'r',a.Town.name(a.st.towns[l.town]),tostring(a.st.y0+l.day//336)},
{'r',a.T(dh[l.status]),a.F(d(-11038),l.gen)}}if l.who then e[#e+1]={'t',_.name(l.who)}end
if nu(c,j)then
e[#e+1]=wa(j)e[#e+1]={'s',d(-11039)}for C,g in ipairs(c.pp)do if g.town==c.town then e[#e+1]=wa(j,g)end end
end
return e
end
a.Scene.def('bundle',{t={'2iW','2iW'},x=function(i)return a.F(d(-11041),a.T(cW[i.i]))end,
o={{{'2iY','2iY'},function()aO.fx({energy=-20});return d(-11043)end,can=function()if a.st.hero.energy<20 then return d(-11044)end end},
{{'2ib','2ib'},function(i)local g=a.Secret.find({uid=i.uid})if g then g.rel=math.max(0,g.rel-4)end
return d(-11046)end,can=function(i)
local g=i.uid and a.Secret.find({uid=i.uid})if not g or g.town~=a.st.hero.town or g.rel<40 then return d(-11047)end
end},{{'2ie','2ie'},function(i)local l=nu(a.st.hero,i.i)if l then l.status=4;a.Mind.change(a.st.hero,6)end
return d(-11049)end}}})local FJ={'speech','talk','money','med','law','cook','eng','surv'}local function eR(j)return FJ[j-47]end
local function Fc(c)return c.home and c.home.town==c.town and a.Town.isOpen(aO.town(),c.home.plot)end
T.register('shelve','archive',{'2ig','2ig'},{home=true,mins=10,test=function(c,b,j,k)if not k or not eR(k)or not a.Things.has(k)or c.books and c.books[k]then return d(-11051)end
end,run=function(c,b,j,k)
a.Things.take(k);c.books=c.books or{};c.books[k]=true
return a.Things.name(k)..d(-11052)end})T.register('studybook','archive',{'2ij','2ij'},{home=true,mins=90,tire=6,once=true,test=function(c,b,j,k)if not k or not eR(k)or not(c.books and c.books[k])then return d(-11054)end
end,run=function(c,b,j,k)local eP=eR(k)local jb=U.learn(eP,3,'book')c.reading=c.reading or{};c.reading[k]=(c.reading[k]or 0)+1
a.Mind.change(c,-4)return a.T(U.SK[U.SKBY[eP]][2])..' +'..jb..d(-11055)end})local function xk(c,k)return(c.reading and c.reading[k]or 0)>=3 end
T.register('booktalk','archive',{'2im','2im'},{mins=45,tire=3,once=true,test=function(c,b,j,h)if not h or not xk(c,h.id)or not bz(c,h.p)then return d(-11057)end
if(h.p.discuss or 0)>a.st.day then return d(-11058)end
end,run=function(c,b,j,h)local g,eP=h.p,eR(h.id)local l,k,a1=U.roll({s={4,5},sk=eP,p=g,dom='social'},'book'..h.id)g.discuss=a.st.day+7
if l>=0 then
g.rel=math.min(100,g.rel+6);a.Memory.remember(g,'studyGroup');U.learn(eP,3,'teacher')else a.Mind.change(c,2)end
return U.say(l,k,a1)end})s.screens.shelf=function()local c=a.st.hero
local e={{'h',d(-11059)},{'s',d(-11060)}}
if not Fc(c)then e[#e+1]={'note',d(-11061)}end
local de=false
for k=48,55 do
local eP=eR(k)if c.books and c.books[k]then
de=true
e[#e+1]=s.action('studybook',nil,k,a.Things.name(k),a.T(U.SK[U.SKBY[eP]][2])..' · '..(c.reading and c.reading[k]or 0))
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
if xk(c,k)then e[#e+1]=s.action('booktalk',nil,{id=k,p=g},a.Things.name(k),d(-11063))end
end
end
function R.rows(e)
e[#e+1]={'g',{d(-11035),s.link('keeps')},{d(-45),s.link('shelf')}}end
a.on('week',function()local q,c=a.st,a.st.hero
if c.dead or c.jail or c.army or q.way then return end
if q.mil and q.mil.vet and(q.mil.vet.m or 0)>0 then R.keep(4)end
if q.day%28~=0 or not c.keeps or c.home or a.Scene.waiting()>0 or not a.Town.rail(aO.town())then return end
if a.hash(q.seed,q.day,94)%12~=0 then return end
for j=1,#cW do
if nu(c,j)then
local i={i=j}for C,g in ipairs(c.pp)do if g.rel>=40 and g.town==c.town then i.uid=a.Memory.id(g);break end end
a.Scene.push('bundle',i);break
end
end
end)end
do
local a=Sim
local d,s,aO,G,T=a.L,a.U,a.Hero,a.Town,a.A
local R={}a.Bio=R
function R.record(c,ld,K)local r=a.st.wk
local l=r and(r.pending or(r.rem or 0)>0 and r.report)if l and c==a.st.hero then
local I=ld and'outflow'or'inflow'if not r.pending then I='pause'..I end
l[I]=(l[I]or 0)+K
end
local f=ld and'spentLife'or'earnedLife'local y=c[f]or{0,0}local dL=y[2]+K%100000000
y[1],y[2]=y[1]+K//100000000+dL//100000000,dL%100000000
c[f]=y
end
local function ao(y)if y and y[1]>0 then return'$'..y[1]..string.format('%06d.%02d',y[2]//100,y[2]%100)end
return a.money(y and y[2]or 0)end
function R.post(c)local B=c.job
if not B then return end
c.posts=c.posts or{}local O=c.posts
local e0=O[#O]local f=G.at(a.st.towns[B.town],B.plot)if not f or e0 and e0.k==f.id and e0.tier==B.tier and e0.town==B.town and e0.plot==B.plot then return end
if#O==10 then table.remove(O,1)end
O[#O+1]={town=B.town,k=f.id,plot=B.plot,tier=B.tier,day=a.st.day}end
local function my(q)local c=q.hero
if not c then return end
c.sinceBio=c.sinceBio or q.day
c.startTown=c.startTown or c.town
c.settled=c.settled or(c.home and c.home.town or c.town)
end
R.init=my
a.on('load',my)a.on('begin',function()my(a.st);R.post(a.st.hero)end)function R.event(M)local c=a.st.hero
c.periods=c.periods or{}c.periods[M]=(c.periods[M]or 0)+1
end
local function aI(e,dm,ds,y)e[#e+1]={'r',d(dm,ds),tostring(y)}end
s.screens.biography=function()local q,c=a.st,a.st.hero
local e={{'h',aO.name()},{'s',a.Secret.title(c)}}aI(e,'Возраст','Age',aO.age())aI(e,'Происхождение','Origin',a.Story.originTitle()or G.name(q.towns[c.born or c.startTown or c.town]))aI(e,'Образование','Education',c.edu..'/3')
aI(e,'Смен за жизнь','Shifts worked',c.shifts)aI(e,'Построено','Buildings built',c.built or 0)for C,B in ipairs(c.posts or{})do
local b=q.towns[B.town]e[#e+1]={'s',(q.y0+B.day//336)..' · '..G.name(b)..' · '..a.Work.postName(B.k,B.plot,B.tier,q.y0+B.day//336)}
end
e[#e+1]={'s',a.F(d(-11064),q.y0+(c.sinceBio or q.day)//336)}aI(e,'Получено','Received',ao(c.earnedLife))aI(e,'Потрачено','Spent',ao(c.spentLife))
aI(e,'Деньги и вклад','Cash and savings',a.money(c.cash+c.bank))aI(e,'Дети','Children',#(q.fam and q.fam.kids or{}))aI(e,'Знакомые','Contacts',#c.pp)local aq
for C,g in ipairs(c.pp)do if not aq or g.rel>aq.rel then aq=g end end
if aq then
aI(e,'Самый близкий','Closest contact',a.People.name(aq))
if c.dead and aq.rel>=60 then e[#e+1]={'s',a.F(d(-11065),a.People.name(aq))}end
end
aI(e,'Спасено жизней','Lives saved',a.Check.n('saved'))aI(e,'Выпущено учеников','Pupils taught',a.Check.n('taught'))
aI(e,'Сдержано обещаний','Promises kept',a.Check.n('kept'))aI(e,'Судебные дела','Legal cases',c.cases or 0)for C,z in ipairs(a.Press.history)do
local k=c.periods and c.periods[z]if k then e[#e+1]={'r',a.T(a.Press.KINDS:get(z).t),tostring(k)}end
end
if c.dead then aI(e,'Причина смерти','Cause of death',a.T(aO.CAUSE[c.dead.cause]or aO.CAUSE.ill))end
e[#e+1]={'g',{d(-11066),s.link('deeds')},{d(-11067),s.link('chapters')},{d(-11068),s.link('perks')},{d(-11069),s.link('rep')}}return e
end
local function wm(c)if c.home and c.home.town==c.town then return a.Civic.wardInfo(aO.town(),G.wardOf(c.home.plot))end
end
function R.speed(c)local k,i2=0,false
for C,g in ipairs(c.pp)do
if g.town==c.town then k=k+1;i2=i2 or g.kin or g.mate end
end
return 1+math.min(2,k)+(i2 and 2 or 0)+(c.job and c.job.town==c.town and 1 or 0)+((c.fame and c.fame[c.town]or 0)>=20 and 1 or 0)+(c.cash+c.bank>=1000 and 1 or 0)
end
function R.adjust()local c,q=a.st.hero,a.st
if not c or c.dead or c.jail or c.army or q.way then return end
if not c.home or c.home.town~=c.town or c.homeDay==q.day then return end
c.homeDay=q.day
if c.settled~=c.town then
c.settled,c.adjust=c.town,56
a.news({'2i+','2i+'},0,G.pair(aO.town()))
end
if(c.adjust or 0)>0 then
c.adjust=math.max(0,c.adjust-R.speed(c))if c.adjust==0 then
a.Mind.change(c,-10);a.Self.fame(c.town,2)a.news({'2i-','2i-'},0,G.pair(aO.town()))elseif q.day%7==0 then a.Mind.change(c,5)end
end
if q.day%28~=0 then return end
local p=wm(c)if p.clean<=3 then aO.fx({clean=-6})elseif p.clean>=8 then aO.fx({clean=5})end
if p.safe<=3 then a.Mind.change(c,4)end
if p.prestige>=7 and#c.pp<a.People.MAX()then a.People.chance(aO.town(),c.home.plot,35)end
end
a.on('night',R.adjust)function R.penalty(c,b)return c.settled==b.id and(c.adjust or 0)>0 and((c.adjust+9)//10)or 0
end
T.register('neighbours','relocate',{'2j0','2j0'},{home=true,once=true,mins=60,tire=6,run=function(c,b)
local p=wm(c)if c.settled==c.town and(c.adjust or 0)>0 then c.adjust=math.max(1,c.adjust-5)end
local g=a.People.chance(b,c.home.plot,math.min(90,35+p.services*4+p.prestige*2))if g then g.rel=math.min(100,g.rel+6);return a.People.name(g)end
a.Mind.change(c,-2)
return d(-11073)end})function R.rows(e,c)if c.settled==c.town and(c.adjust or 0)>0 then
e[#e+1]={'bar',d(-11074),(56-c.adjust)*100//56}e[#e+1]={'s',a.F(d(-11075),(c.adjust+R.speed(c)-1)//R.speed(c))}
end
e[#e+1]={'b',d(-8738),s.link('wards')}if c.home and c.home.town==c.town then e[#e+1]=s.action('neighbours')end
end
end
do
local a=Sim
local s,J,E,w,d=a.U,a.W,a.Hero,a.Town,a.L
local uY='simlang.txt'function a.setLang(dm)a.ru=dm
if ctx and ctx.storage then pcall(function()ctx.storage:write(uY,dm and'ru'or'en')end)end
s.page=1
end
local function f4(DM)local e=ctx and ctx.budget;if e and e.extend then pcall(e.extend,e,DM or 4000)end end
local function s3(a4)if not(ctx and ctx.after)then return false end
local ad,l,t=pcall(function()return ctx:after(30,a4)end)return ad and l~=false and not t
end
function s.prepare()local ax=s.stack[#s.stack]local bU=ax and s.heavy[ax[1]]if not bU or s.busy then return end
local fL,f_=bU()if not fL then return end
local function df()f4(30000)if not s.busy then return end
local ad,eA=a.Log.call('timer '..tostring(f_),fL)s.busy,s.busyGo=nil,nil
if not ad then a.err=eA;a.note(tostring(eA))end
s.redraw()end
s.busy,s.busyGo=f_,df
if not s3(df)then df()end
end
function a.begin(cU,yd,av,qe,cx,n6)local cb=(ctx and ctx.clock and ctx.clock.millis and math.tointeger(ctx.clock:millis()//1)or 1)%1000000+cU
if cx and cx~=''then cb=tonumber(cx)+cU*1000000 end
J.size(a.Create and a.Create.size)
a.prepareSave()local b6=J.make(cb,cU,n6)s.home('gen',20)local function hj()local q=a.st
q.level=a.Create.level or 2
local fs={}for z,b in ipairs(q.towns)do fs[#fs+1]={z,w.pop(b)}end
table.sort(fs,function(i,e)return i[2]<e[2]end)
local z=yd==3 and 1 or yd==2 and fs[#fs*3//4][1]or fs[#fs//4][1]if qe and a.Story then a.Story.begin(qe,av);a.Create.p=nil
else
E.new(z,av)a.news({'2j4','2j4'},z,w.pair(q.towns[z]))
end
a.TownArt.forget();a.Map.forget();a.Map.center,a.Map.sel,a.Map.trace,a.Map.pin=nil,nil,nil,nil
a.fire('begin')a.save()s.home('hero')if a.Story then a.Story.tick()end
end
local nc,wI=false,a.memKB()local df
local function ox()if not nc or a.genTap~=ox then return end
nc=false
local ad,eA=a.Log.call('generation',df)if not ad then
nc,b6,a.genTap,a.st=false,nil,nil,nil
a.err=eA
s.home('start')a.note(tostring(eA))s.redraw()end
end
df=function()while b6 do
f4(20000)local bo=b6()if bo==0 then
b6,a.genTap=nil,nil
a.collect()hj()break
end
if a.memKB()>wI+96 then
a.collect()wI=a.memKB()end
s.stack[1][2]=bo
nc=s3(ox)if nc then break end
end
s.redraw()end
a.genTap,nc=ox,true
if not s3(ox)then ox()end
end
function on_load(o)ctx=o or ctx
local ad,n=pcall(function()return ctx.storage:read(uY)end)a.ru=not(ad and type(n)=='string'and n:match('^en'))a.Log.start()s.home('start')end
function on_draw(i,e)local u=e or i
f4()local ad,eA=true
if not s.busy then ad,eA=a.Log.call('prepare',s.prepare)end
if ad then ad,eA=a.Log.call('draw',s.draw,u)end
if not ad then u:clear(0);pcall(function()u:text(8,8,'ERR',{font=s.font(20)});u:text_box(8,40,464,700,tostring(eA),{font=s.font(16)})end);a.err=eA end
end
local sk,sl
function on_input(o,t)if not t then t=o else ctx=o or ctx end
f4()local bJ=true
local ad,eA=a.Log.call('input',function()if t.type=='key'then
if t.phase and t.phase~='down'then return end
bJ=s.key(t.key)elseif t.type=='pointer'and t.phase=='down'then sk,sl=t.x or 0,t.y or 0;return
elseif t.type=='pointer'and t.phase=='up'or t.type=='touch'then
local h,m=t.x or 0,t.y or 0
local az,y=h-(sk or t.down_x or h),m-(sl or t.down_y or m)sk,sl=nil,nil
if a.genTap then a.genTap()elseif s.busy then s.busyGo()elseif not s.swipe(az,y)then s.tap(h,m)end
else return end
if a.Story and a.st and a.st.hero then a.Story.tick();if a.Scene then a.Scene.tick()end end
s.prepare()s.redraw()end)if not ad then a.err=eA;a.note(tostring(eA));s.redraw()end
return bJ
end
function on_tick()end
function on_resume()s.redraw()end
function on_leave()local ad=not(a.st and a.st.hero)or a.st.hero.dead or a.save()a.Log.leave()return ad
end
end
do
local a=Sim
local d,G,w,s,af,E=a.L,a.T,a.Town,a.U,a.K,a.Hero
local V,N,L=a.clamp,math.max,math.min
local bT,aO=a.Hall,a.House
local S={}local function aL(i)return i and a.st.towns[i.t]end
local Bb={{'2j5','2j5'},{'2j6','2j6'},{'2j7','2j7'},{'2j8','2j8'}}
local ve={2,4,2,5}local function q2(f)return f.cap>0 or f.id=='farm'or f.id=='fishery'or f.id=='sawmill'end
local function bP()if not S.home then return af.list[af.by[S.kinds[S.n]]]end
return af.list[af.by[S.p==4 and'offices'or S.p==1 and(S.w==1 and'hut'or'house')or S.fl<=3 and'rows'or'tenement']]
end
local function fU()return math.min(ve[S.w],S.p==1 and 2 or 5)end
local function tU(f)if not(S.home and S.fl)then return aO.plan(f)end
local aH,l=aO.plan(f),{}for x=1,S.fl do
local p=''for o=1,S.rm do
local h=S.p==1 and(aH[x]and aH[x]:sub(o,o)or'')or S.p==4 and'f'or S.p==3 and x==1 and(o%2==1 and's'or'p')or'r'
p=p..(h~=''and h or'e')end
l[x]=p
end
return l
end
local function aH(b,f)return aO.cost(b,f,tU(f),S.w)end
local function tn(b)return not(S.at and w.ownerOf(b.plots[S.at])==2)end
local function eE(b,f,K)local q,c=a.st,a.st.hero
local av,o=S.who,S.c>0 and bT.crews(b)[S.c]
local dP=av=='hero'and tn(b)and w.land(b)or 0
local ay=S.at and b.plots[S.at]~=0 and w.at(b,S.at)local BW=ay and bT.razeCost(b,ay)or 0
K=K+BW
if bT.purse(b,av)<K+dP then a.note(av=='hero'and d(-994)or d(-6564));return false end
if ay and w.condOf(b.plots[S.at])>0 then w.close(b,S.at,'razed')end
if ay and b.rp then b.rp[S.at]=nil end
local j=w.build(b,af.by[f.id],false,av=='hero'and 2 or nil,S.at)if not j then a.note(d(-11081));return false end
if dP>0 then a.pay('hero',{b.id,'gov'},dP,'land')end
a.pay(bT.acc(b,av),av=='hero'and{b.id,'biz'}or{b.id,'folk'},K,'build')local dG=o and af.weeks(f)*bT.KIND:get(o.k)[5]//100 or 255
local cG=o and bT.late(o)if cG then dG=dG+2+a.rnd(3)end
b.plots[j]=b.plots[j]&~(255<<8)|V(dG,1,255)<<8
aO.setWall(b,j,S.w)if f.cap>0 or f.id=='offices'then q.plans=q.plans or{};q.plans[b.id*1000+j]={k=af.by[f.id],r=tU(f)}end
if o then bT.done(o,cG)else q.self={t=b.id,i=j,left=af.weeks(f)*10}end
if av=='hero'then a.Legacy.site(b,j,f)end
if S.biz and a.Biz.start then a.Biz.start(b,j)end
local X=av=='gov'and bT.mayorHere(b)if X then X.appr=L(100,X.appr+3)end
w.touch(b)a.note(o and a.F(d(-11082),a.People.name(o),af.weeks(f)*bT.KIND:get(o.k)[5]//100)
or a.F(d(-11083),q.self.left))s.back();s.back()return true
end
s.screens.project=function(i)
local b=aL(i)if not b then return{{'h',d(-11084)}}end
if S.a~=i then
S={a=i,who=i.who or'hero',at=i.at,biz=i.biz,kinds=i.kinds or{},home=i.home,n=1,c=3,p=1,fl=1,rm=2}local f=bP()S.w=(S.home or not q2(f))and 2 or 1
end
local e={{},{'s',w.name(b)..d(-11085)}}
if S.home then
e[#e+1]={'t',d(-11086)}for k,az in ipairs(Bb)do e[#e+1]={'b',(S.p==k and'[x]  'or'[  ]  ')..G(az),function()S.p=k;if k>1 and S.rm<3 then S.fl,S.rm=2,4 end
end}end
elseif#S.kinds>1 then
local aI={'g'}for k,z in ipairs(S.kinds)do aI[#aI+1]={G(af.list[af.by[z]].name),function()S.n=k end,S.n==k}end
e[#e+1]=aI
end
local f=bP()if not f.open then
e[#e+1]={'t',d(-9049)}local aI,cU={'g'},a.year()for r=1,aO.walls().n do
local h=aO.walls():get(r)if cU>=h[4]and(r~=1 or q2(f))then aI[#aI+1]={G(h[1])..(S.home and a.F(d(-11087),ve[r])or''),function()S.w=r end,S.w==r}end
end
e[#e+1]=aI
if not q2(f)then e[#e+1]={'s',d(-11088)}end
end
if S.w==1 and not q2(f)then S.w=2 end
f=bP()local lS=aO.walls():get(S.w)if S.home then
local ax=fU()S.fl,S.rm=V(S.fl,1,ax),V(S.rm,1,5)
f=bP()if ax>1 then e[#e+1]={'slide',d(-11089),S.fl,ax,function(y)S.fl=y end}else e[#e+1]={'r',d(-11089),'1'}end
e[#e+1]={'slide',d(-11090),S.rm,5,function(y)S.rm=y end}e[#e+1]={'s',d(-11091)}
else
local k=0
for C,l in ipairs(tU(f))do k=k+#l end
e[#e+1]={'s',a.F(d(-11092),k)}end
e[1]={'h',a.F(d(-11093),G(f.name))..(f.open and''or', '..a.lower(G(lS[1])))}
local K=aH(b,f)e[#e+1]={'r',d(-6703),a.money(K)}if S.who=='hero'and tn(b)then e[#e+1]={'r',d(-11094),a.money(w.land(b))}end
if not f.open then e[#e+1]={'s',a.F(d(-11095),a.lower(G(lS[1])),lS[2])}end
e[#e+1]={'b',d(-11096),function()s.go('tender',i)end}return e
end
s.screens.tender=function(i)local b=aL(i)if not b or S.a~=i then return{{'h',d(-11084)}}end
local f=bP()local qL=aH(b,f)
local e={{'h',a.F(d(-11097),G(f.name))},{'s',w.name(b)..d(-11098)}}local b2=S.who=='hero'and f.cap>0 and f.cap<=8 and S.w==1 and not a.st.self
if not b2 and S.c==0 then S.c=3 end
local o=S.c>0 and bT.crews(b)[S.c]local K=o and bT.price(o,qL,S.who=='hero')or qL*45//100
local dP=S.who=='hero'and tn(b)and w.land(b)or 0
local ay=S.at and b.plots[S.at]~=0 and w.at(b,S.at)
if ay then dP=dP+bT.razeCost(b,ay)end
e[#e+1]={'h',d(-11099)}if b2 then
e[#e+1]={'b',(S.c==0 and'[x]  'or'[  ]  ')..d(-11100),function()S.c=0 end,a.money(qL*45//100)}
e[#e+1]={'s',d(-11101)}
end
bT.crewRows(e,b,qL,S.c,function(k)S.c=k end,S.who)e[#e+1]={'h',d(-11102)}e[#e+1]={'r',d(-939),a.money(K+dP)..(dP>0 and d(-11103)or'')}e[#e+1]={'r',d(-10985),o and a.F(d(-10999),af.weeks(f)*bT.KIND:get(o.k)[5]//100)or a.F(d(-11104),af.weeks(f)*10)}
local dr=bT.purse(b,S.who)<K+dP and(S.who=='hero'and d(-10988)or d(-6564))or nil
e[#e+1]={'b',S.who=='hero'and a.F(d(-11105),a.money(K+dP))or a.F(d(-11106),a.money(K)),
function()eE(b,f,K)end,nil,dr}if S.who=='hero'and a.Money then e[#e+1]=a.Money.creditRow(f.cap>0 and'h'or'b',K+dP,function()return eE(b,f,K)end)end
return e
end
local function tk(b,j)local n=a.st.self
if n and n.t==b.id and n.i==j then
if w.ownerOf(b.plots[j])~=2 or w.stageOf(b.plots[j])~=1 then a.st.self=nil;return end
return n
end
end
function bT.selfSite(b,j)return tk(b,j)~=nil end
local function fL(b,j)local q,c=a.st,a.st.hero
local n=tk(b,j)if not n then return end
n.left=n.left-1
n.day=q.day
q.min=q.min+210
E.fx({energy=-E.tire(22,true),food=-12})if n.left%3==0 then E.fx({health=-1},'tired')end
if n.left<=0 then
q.self=nil
b.plots[j]=b.plots[j]&~(255<<8)|1<<8
a.note(d(-11107))else a.note(a.F(d(-11108),n.left))end
end
s.spotMore[#s.spotMore+1]=function(e,b,j)local n=tk(b,j)if not n then return end
local q,c=a.st,a.st.hero
local dq=c.town~=b.id and d(-11109)or q.min+210>a.DAY and d(-10968)
or c.job and n.day==q.day and d(-11110)or c.energy<25 and d(-467)or nil
e[#e+1]={'b',d(-11111),function()fL(b,j)end,d(-11112),dq}
e[#e+1]={'s',a.F(d(-11113),n.left)}end
end

end}
