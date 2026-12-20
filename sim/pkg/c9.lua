return{function()
do
local a=Sim
local d,G,w,s,J,af=a.L,a.T,a.Town,a.U,a.W,a.K
local a_=a.Towns
local V,N,L,a6=a.clamp,math.max,math.min,a.hash
local l6={}a.State=l6
local l3={{'rail',1860,0,0},{'water',1880,14,52,{sick=-30,clean=1}},{'univ',1890,10,60,{}},
{'med',1890,9,40,{care=1,sick=-10}},{'police',1900,7,30,{crime=-20,safe=1}},{'power',1910,22,80,{trade=8}},{'roads',1925,18,70,{reach=4,mud=1}},{'air',1935,16,60,{reach=2}},{'housing',1955,25,90,{pull=5,care=1}},}local k5={{'station',1880,20000,4,30,{reach=3,pull=5},1500,'rail'},
{'paving',1870,10000,3,20,{clean=1,mud=1},600},{'water',1880,15000,5,30,{sick=-30,clean=1},1000},{'square',1880,12000,3,20,{pull=5,clean=1},800},{'hospital',1890,30000,4,40,{care=1},2000,nil,'hospital'},{'tram',1895,30000,6,50,{trade=6,pull=5},3000},
{'power',1905,25000,5,40,{trade=5,safe=1},1500},{'stadium',1925,40000,4,40,{pull=5},4000,nil,'stadium'},}local ro,rv={},{}for f,t in ipairs(l3)do ro[t[1]]=f end
for f,t in ipairs(k5)do rv[t[1]]=f end
local cO=a.data(1675,0,21,"|n_rail:01|n_water:02|n_univ:03|n_med:04|n_police:05|n_power:06|n_roads:07|n_air:08|n_housing:09|t_station:0A|t_paving:0B|t_water:0C|t_square:0D|t_hospital:0E|t_tram:0F|t_power:0G|t_stadium:0H|up:0I|down:0J|times:0K|start:0L")local function ja(b)return b.nat or 1 end
local function gT()local n=a.year();return(n>=1914 and 3 or 0)+(n>=1940 and 4 or 0)end
local function Z(j)local q=a.st
q.nt=q.nt or{}local l=q.nt[j]if not l then
l={base=3+a6(q.seed,j,9701)%5,i=0,o=0,d={},e=gT()}l.r=l.base+l.e
q.nt[j]=l
end
return l
end
l6.rec=Z
function a_.ntax(b)return Z(ja(b)).r end
function a_.stateAcc(b)local bL=a_.capital(b)if not bL then return end
if not bL.state then bL.state=0 end
return{bL.id,'state'},bL
end
function a_.canLend(b,K)local C,bL=a_.stateAcc(b)return bL and bL.state-K>=-a_.people(bL)*400
end
function a_.taxes(b,mQ)local o,t=w.scan(b),b.emp or 0
if o.jobs==0 then return 0 end
return(t*620+o.prod*t//o.jobs*400+o.trade*t//o.jobs*200)*mQ//100
end
local tv=a.pay
function a.pay(aZ,au,K,aN)tv(aZ,au,K,aN)local lM=a.st and a.st.towns
if type(au)=='table'and au[2]=='state'then local l=Z(ja(lM[au[1]]));l.i=l.i+K//100 end
if type(aZ)=='table'and aZ[2]=='state'then local l=Z(ja(lM[aZ[1]]));l.o=l.o+K//100 end
end
local function aa(t,I)return t and t[I]or 0 end
local function K(b,I)
local j=0
local l=a.st.nt and a.st.nt[ja(b)]if l then for z in pairs(l.d)do local t=l3[ro[z]];if(l.q and l.q[z]or 10)>=4 then j=j+aa(t and t[5],I)end end end
if b.big then for z in pairs(b.big)do local t=k5[rv[z]];if(b.bq and b.bq[z]or 10)>=4 then j=j+aa(t and t[6],I)end end end
return j
end
function l6.has(b,I)return K(b,I)>0 end
local bf=a.Rules
local Eh,EP=bf.pct,bf.scales
function bf.pct(b,bF)return N(10,Eh(b,bF)+K(b,bF))end
function bf.scales(b,v)EP(b,v)v.care,v.clean,v.safe=v.care+K(b,'care'),v.clean+K(b,'clean'),v.safe+K(b,'safe')
end
local Dy=a_.market
function a_.market(b)local cX,ef,bQ,hZ=Dy(b)if ef then
cX=cX+K(b,'reach')local gB=a.month()if not hZ and(gB==3 or gB==4)and K(b,'mud')>0 then cX=cX+15 end
cX=L(99,cX)end
return cX,ef,bQ,hZ
end
local Ep=w.pull
function w.pull(b)return Ep(b)+K(b,'pull')end
local function mK(j)local bL=a_.capital({nat=j});return bL and a_.people(bL)or 0 end
local function Eu(j)local aq
for C,b in ipairs(a.st.towns)do
if ja(b)==j and not b.cap and w.pop(b)>=400 and not w.rail(b)and not(a.Towns.gone and a.Towns.gone(b))and(not aq or w.pop(b)>w.pop(aq))then aq=b end
end
if not aq then return end
local bL=a_.capital(aq)local ad=bL and J.route(aq.id,bL.id,'foot')if not ad then return end
local bQ=0
for C,gX in ipairs(ad.legs)do if gX[4]~=1 then bQ=bQ+gX[3]end end
return aq,ad,bQ
end
local function DJ(j,t)if t[1]=='rail'then
local b,C,bQ=Eu(j)if not b then return end
return N(50000,bQ*2500)*100,20+bQ//2,b
end
if t[1]=='univ'then local bL=a_.capital({nat=j});if not bL or w.count(bL,'university')>0 then return end end
return N(150000,mK(j)*t[3])*100,t[4]end
local function th(j,l)
local n=a.year()for C,t in ipairs(l3)do
if n>=t[2]and(t[1]=='rail'or not l.d[t[1]])then
local al,dH,b=DJ(j,t)if al then return t,al,dH,b end
end
end
end
function l6.next(j,l)return th(j,l)end
local function DK(j,l)local o=l.c
l.c=nil
local t=l3[ro[o[1]]]
local bL=a_.capital({nat=j})local nT=a.st.hero and ja(a.Hero.town())if o[1]=='rail'then
local b=a.st.towns[o[4]]local ad=b and bL and J.route(b.id,bL.id,'foot')if ad then for C,gX in ipairs(ad.legs)do gX[4]=1 end end
J.graph,J.nets=nil,nil
if a.st.tl then for C,h in pairs(a.st.tl)do h.mm=nil end end
if b and nT==j then a.news(cO:get('n_rail')[3],a.st.hero.town,w.pair(b))end
return
end
l.d[o[1]]=a.year()if o[1]=='univ'and bL then w.build(bL,af.by.university,true,1)end
if nT==j then a.news(cO:get('n_'..o[1])[3],a.st.hero.town)end
w.touch(bL or a.st.towns[1])
end
local function ox(b,t)return(t[3]+w.scan(b).res*t[4])*100,t[5]end
local function zt(b,t)if b.big and b.big[t[1]]then return d(-10903)end
if a.year()<t[2]then return a.F(d(-10904),t[2])end
if w.scan(b).res<t[7]then return a.F(d(-10905),t[7])end
if t[8]=='rail'and not w.rail(b)then return d(-10906)end
end
local function zs(b,t)local al,dH=ox(b,t)b.bw={t[1],dH,al//dH+1}w.touch(b)end
local function FC(b)local z=b.bw[1]b.bw=nil
b.big=b.big or{}b.big[z]=a.year()local t=k5[rv[z]]if t[9]then w.build(b,af.by[t[9]],true,1)end
local X=a.st.civ and a.st.civ.of
if X and X.c==b.id then X.appr=V(X.appr+6,0,100)end
if a.Press and a.Press.note then a.Press.note('town',cO:get('t_'..z)[3],b.id,w.pair(b))else a.news(cO:get('t_'..z)[3],b.id,w.pair(b))end
w.touch(b)end
local function cq(bg,mO,e6,b,p,bI)p=p or 10
if mO>=e6 then
a.pay(bg,{b.id,'folk'},e6,'upkeep')if p<10 and bI%4==0 then p=p+1 end
elseif bI%6==0 and p>0 then p=p-1 end
return p
end
a.on('week',function()local q=a.st
if not q or not q.towns then return end
for C,b in ipairs(q.towns)do
local bI=q.day//7
if b.big then
b.bq=b.bq or{}for C,t in ipairs(k5)do
local z=t[1]if b.big[z]then b.bq[z]=cq({b.id,'gov'},b.gov,ox(b,t)//1500,b,b.bq[z],bI)end
end
end
local dQ=b.bw
if dQ then
if b.gov>=dQ[3]then
a.pay({b.id,'gov'},{b.id,'folk'},dQ[3],'works')
dQ[2]=dQ[2]-1
if dQ[2]<=0 then FC(b)end
end
end
if b.cap then
local j=ja(b)local l=Z(j)local o=l.c
local bg=a_.stateAcc(b)l.q=l.q or{}for C,t in ipairs(l3)do
local z=t[1]if l.d[z]and t[3]>0 then l.q[z]=cq(bg,b.state,mK(j)*t[3]*100//1500,b,l.q[z],bI)end
end
if o and b.state>=o[3]then
local ac=q.towns[o[4]or b.id]or b
a.pay(bg,{ac.id,'folk'},o[3],'works')o[2]=o[2]-1
if o[2]<=0 then DK(j,l)end
end
local ax=a_.people(b)*3000+30000000
if b.state>ax then a.pay(bg,'world',b.state-ax,'reserve')end
end
end
end)
a.on('year',function()local q=a.st
if not q or not q.towns then return end
local c=q.hero
local nT=c and ja(a.Hero.town())local X=q.civ and q.civ.of
for C,b in ipairs(q.towns)do
if b.cap then
local j=ja(b)local l=Z(j)a_.stateAcc(b)l.li,l.lo,l.i,l.o=l.i,l.o,0,0
local cp,t3=l.r,gT()-(l.e or 0)local t,al,dH,ac=th(j,l)if t3>0 then l.r,l.e=L(30,l.r+t3),gT()elseif b.state<0 or l.lo>l.li and b.state<l.li*100 then l.r=L(30,l.r+1)elseif l.r>2 and b.state>l.li*200 and not(t and b.state>=al)then l.r=l.r-1 end
if l.r~=cp and nT==j then
a.news(cO:get(l.r>cp and(t3>0 and'times'or'up')or'down'),c.town,J.NATIONS[(j+q.seed)%#J.NATIONS+1],l.r)end
if not l.c and t and b.state>=al then
l.c={t[1],dH,al//dH+1,ac and ac.id or b.id}if nT==j then
local ai=a.lower(G(cO:get('n_'..t[1])[1]))..(ac and' — '..w.name(ac)or'')
a.news(cO:get('start'),c.town,J.NATIONS[(j+q.seed)%#J.NATIONS+1],ai)end
end
end
if not b.bw and not(X and X.c==b.id)and a6(q.seed,b.id,a.year(),9702)%3==0 then
for C,t in ipairs(k5)do
if not zt(b,t)then
local al=ox(b,t)if b.gov>=al*3//2 then zs(b,t)end
break
end
end
end
end
end)local function ao(o)return a.money(o)end
s.screens.works=function()local q=a.st
local b=a.Hero.town()local j=ja(b)local l=Z(j)local bg,bL=a_.stateAcc(b)local X=q.civ and q.civ.of
local p0=X and X.c==b.id and q.hero.town==b.id
local e={{'h',d(-10907)}}e[#e+1]={'t',d(-10908)}e[#e+1]={'r',d(-956),J.natName(j)}
e[#e+1]={'r',d(-7339),l.r..'%'}e[#e+1]={'r',d(-10909),a_.tax(b)..'%'}if bL then
e[#e+1]={'r',d(-10910),bL.state>=0 and ao(bL.state)or d(-10911)..ao(-bL.state)}
if l.li then e[#e+1]={'s',a.F(d(-10912),ao(l.li*100),ao(l.lo*100))}end
e[#e+1]={'s',d(-10913)}end
e[#e+1]={'h',d(-10914)}if l.c then
local r=cO:get('n_'..l.c[1])local ac=q.towns[l.c[4]]e[#e+1]={'note',a.F(d(-10915),G(r[1])..(l.c[1]=='rail'and ac and' — '..w.name(ac)or''),l.c[2],ao(l.c[3]))}
end
for C,t in ipairs(l3)do
if l.d[t[1]]then
local p=l.q and l.q[t[1]]or 10
e[#e+1]={'s',a.F(d(-10916),G(cO:get('n_'..t[1])[1]),l.d[t[1]],p,p<4 and d(-10917)or'')}
end
end
local t,al,C,ac=th(j,l)if t and not l.c then
local r=cO:get('n_'..t[1])e[#e+1]={'s',a.F(d(-10918),G(r[1]),a.F(G(r[2]),ac and w.name(ac)or''),ao(al))}
end
e[#e+1]={'h',a.F(d(-10919),w.name(b))}e[#e+1]={'r',d(-10920),ao(b.gov)}if b.bw then
e[#e+1]={'note',a.F(d(-10915),G(cO:get('t_'..b.bw[1])[1]),b.bw[2],ao(b.bw[3]))}
end
for C,t in ipairs(k5)do
local r=cO:get('t_'..t[1])local aN=zt(b,t)if not(aN and a.year()<t[2])then
local al,dH=ox(b,t)e[#e+1]={'h',G(r[1])}e[#e+1]={'s',G(r[2])}if aN then
local p=b.big and b.big[t[1]]and(b.bq and b.bq[t[1]]or 10)e[#e+1]={'s',a.cap(aN)..(p and a.F(d(-10921),b.big[t[1]],p,ao(ox(b,t)//1500))..(p<4 and d(-10922)or'')or'.')}
else
e[#e+1]={'r',d(-10923),a.F(d(-10924),ao(al),dH)}if p0 then
local dP=b.bw and d(-10925)or b.gov<al and d(-10926)or nil
e[#e+1]={'b',d(-10927),function()zs(b,t)a.note(a.F(d(-10928),G(r[1])))end,nil,dP}end
end
end
end
if not p0 then e[#e+1]={'s',d(-10929)}end
return e
end
local to=s.screens.office
s.screens.office=function()local e=to()local X=a.st.civ and a.st.civ.of
return e
end
local lb=s.screens.city
s.screens.city=function()local e=lb()local b=a.Hero.town()local bJ={}if b.big then for C,t in ipairs(k5)do if b.big[t[1]]then bJ[#bJ+1]=a.lower(G(cO:get('t_'..t[1])[1]))end end end
if bJ[1]then e[#e+1]={'s',d(-10930)..table.concat(bJ,', ')..'.'}end
return e
end
end
do
local a=Sim
local d,G,w,s,af,E=a.L,a.T,a.Town,a.U,a.K,a.Hero
local V,N=a.clamp,math.max
local bS={}a.Hall=bS
local aG=a.data(1696,3,3,nil)bS.KIND=aG
local AO=a.data(1699,3,3,nil)local function gR(b)local q=a.st
q.crews=q.crews or{}local Q=q.crews[b.id]if not Q then
Q={}for p=1,4 do
local l=a.hash(q.seed,b.id,p,401)local f=p<=2 and 1 or p-1
local v=2+l%9
local mw=l//7%10
Q[p]={n=l//11%12+1,s=l//13%12+1,k=f,h=mw,d=v,l=v*(aG:get(f)[6]+(9-mw)*3)//100,x=v*aG:get(f)[7]*(10-mw)//1000}
end
q.crews[b.id]=Q
end
return Q
end
bS.crews=gR
function bS.crewName(o)return a.People.name(o)..' · '..G(aG:get(o.k)[1])end
function bS.fame(o)local fo=(o.l+2*o.x)*10//N(1,o.d)return a.F(d(-10940),o.d,o.l,o.x)
..(o.d<3 and d(-10941)or fo<=2 and d(-10942)or fo<=6 and d(-10943)or d(-10944))end
function bS.price(o,aH,W)return aH*aG:get(o.k)[3]//100*(100-(W and o.cut or 0))//100 end
function bS.done(o,cH,qB)o.d=o.d+1
if cH then o.l=o.l+1 end
if qB then o.x=o.x+1 end
o.cut=nil
end
function bS.late(o)return a.rnd(100)<=aG:get(o.k)[6]+(9-o.h)*3 end
function bS.skimp(o)return a.rnd(1000)<=aG:get(o.k)[7]*(10-o.h)end
local function mE(b)
local X=a.st.civ and a.st.civ.of
return X and X.c==b.id and a.st.hero.town==b.id and X
end
local function jV(b,f,g)local aP=w.ownerOf(g)if aP==2 then return'hero'end
if mE(b)and(aP==1 or f.id=='church')then return'gov'end
end
bS.payer=jV
bS.mayorHere=mE
local function mO(b,av)return av=='hero'and a.st.hero.cash or b.gov end
bS.purse=mO
local function bg(b,av)return av=='hero'and'hero'or{b.id,'gov'}end
bS.acc=bg
local function od(b,f)return N(500,w.cost(b,f)//10)end
bS.razeCost=od
function bS.canRaze(b,f,g,k)if w.ownerOf(g)==2 then return not(a.Biz and a.Biz.of(b,k))end
return mE(b)and w.ownerOf(g)==1
end
a.on('week',function()local q=a.st
if not q or not q.towns then return end
for C,b in ipairs(q.towns)do
if b.rp then
for k,l in pairs(b.rp)do
local f,g=w.at(b,k)local a0=g and w.condOf(g)or 0
local o=gR(b)[l[3]]or gR(b)[2]local x=aG:get(o.k)local av=l[4]==1 and'hero'or'gov'if not f or a0==0 or a0>=l[1]or w.stageOf(g)==1 or av=='hero'and w.ownerOf(g)~=2 then b.rp[k]=nil
else
local aA=w.fix(b,k)*x[3]//100*(100-(l[5]or 0))//100//x[4]
if mO(b,av)>=aA then
a.pay(bg(b,av),{b.id,'folk'},aA,'repair')l[2]=l[2]+1
if l[2]==1 and not l[6]and bS.late(o)then l[2]=0;l[6]=1 end
if l[2]>=x[4]then
l[2]=0
local bw=a0+1
if bw>=l[1]then
b.rp[k]=nil
local qB=bS.skimp(o)local hs=a.People.name(o)
if qB then bw=a0;a.news({'2h1','2h1'},b.id,{hs,hs},f.name,bw)else a.news({'2h2','2h2'},b.id,f.name,bw)end
bS.done(o,l[6],qB)end
local p=w.setCond(b.plots[k],bw)if w.stageOf(p)==2 and bw>=3 then p=p&~(3<<6)&~(255<<8)end
b.plots[k]=p
w.touch(b)end
end
end
end
if not next(b.rp)then b.rp=nil end
end
end
end)local function tD(f,o)return N(1,af.weeks(f)//3)*aG:get(o.k)[5]//100+1 end
local function qo(b,k,f,j)local g=b.plots[k]local av=w.condOf(g)==0 and w.ownerOf(g)~=2 and mE(b)and'gov'or jV(b,f,g)if not av then return end
local o=gR(b)[j]or gR(b)[3]local al=bS.price(o,od(b,f),av=='hero')if mO(b,av)<al then a.note(av=='hero'and d(-10947)or d(-10948));return end
if w.condOf(g)>0 and w.stageOf(g)~=2 then w.close(b,k,'razed')end
a.pay(bg(b,av),{b.id,'folk'},al,'build')if b.rp then b.rp[k]=nil end
local c=a.st.hero
if c.home and c.home.town==b.id and c.home.plot==k then c.home=nil end
local cH=bS.late(o)b.rz=b.rz or{}
b.rz[k]={tD(f,o)+(cH and 1+a.rnd(2)or 0),j,cH,w.ownerOf(g)==2 or nil}local X=mE(b)local r8=f.cat=='care'or f.id=='church'or f.id=='park'if X and w.ownerOf(g)~=2 then
X.appr=V(X.appr-(r8 and 6 or 1),0,100)a.news({'2h5','2h5'},b.id,w.pair(b),f.name)
end
a.note(a.F(d(-10950),a.People.name(o),tD(f,o)))while s.stack[#s.stack]and(s.stack[#s.stack][1]=='house'or s.stack[#s.stack][1]=='repair')do s.back()end
end
function bS.razing(b,k)return b.rz and b.rz[k]end
a.on('week',function()local q=a.st
if not q or not q.towns then return end
for C,b in ipairs(q.towns)do
if b.rz then
for k,l in pairs(b.rz)do
l[1]=l[1]-1
if l[1]<=0 then
b.rz[k]=nil
local f=w.at(b,k)b.plots[k]=l[4]and 2<<16 or 0
w.touch(b)bS.done(gR(b)[l[2]]or gR(b)[3],l[3])if f then a.news({'2h7','2h7'},b.id,f.name)end
end
end
if not next(b.rz)then b.rz=nil end
end
end
end)function bS.panel(b,k,f,g,n)
local cq,aB
if f.pub and a.Civic and a.Civic.keep then cq,aB=a.Civic.keep(b,f)end
local m
if cq then
m=a.F(d(-10952),aB,cq)..' '..(cq<100 and d(-10953)or cq>100 and d(-10954)or'')
elseif w.ownerOf(g)==2 then m=d(-10955)elseif jV(b,f,g)then m=d(-10956)
elseif f.pub then m=d(-10957)else m=d(-10958)end
local r=a.House.wallOf(b,k)
local yH=bS.razing(b,k)if yH then for p,du in ipairs(s.wrap(a.F(d(-10959),yH[1]),16,448))do s.text(16,n+(p-1)*20,du,16)end;return end
m=a.F(d(-10960),a.money(w.price(b,k)))..(r and a.F(d(-10961),a.lower(G(a.House.walls():get(r)[1])))or'')..m
for p,du in ipairs(s.wrap(m,16,448))do if p<=2 then s.text(16,n+(p-1)*20,du,16)end end
local l=b.rp and b.rp[k]if l then s.text(16,n+42,a.F(d(-10962),l[1]),16)end
if jV(b,f,g)then
local vM=bS.canRaze(b,f,g,k)
s.btn(8,n+64,vM and 228 or 464,54,d(-1523),function()s.go('repair',{t=b.id,i=k})end,true)if vM then s.btn(244,n+64,228,54,d(-1525),function()s.go('hall_raze',{t=b.id,i=k})end)end
end
end
function bS.crewRows(e,b,aH,dF,D1,av)
for j,o in ipairs(gR(b))do
e[#e+1]={'b',(dF==j and'[x]  'or'[  ]  ')..bS.crewName(o),function()D1(j)end,a.money(bS.price(o,aH,av=='hero'))}e[#e+1]={'s',G(aG:get(o.k)[2])..' '..bS.fame(o)..(av=='hero'and o.cut and a.F(d(-10963),o.cut)or'')}
end
local o=gR(b)[dF]if o then e[#e+1]={'b',a.F(d(-10964),a.People.name(o)),function()s.go('crew',{t=b.id,n=dF})end}end
end
s.screens.crew=function(i)local b=i and a.st.towns[i.t]if not b then return{{'h',d(-10965)}}end
local Q=gR(b)i.n=V(i.n or 1,1,#Q)local q,c=a.st,a.st.hero
local o,bI=Q[i.n],a.st.day//7
local e={{'h',a.People.name(o)},{'s',a.cap(G(aG:get(o.k)[1]))..' · '..w.name(b)}}e[#e+1]={'t',bS.fame(o)}e[#e+1]={'t',o.met==bI and G(AO:get(o.h>=7 and 1 or o.h>=4 and 2 or 3))or d(-10966)}
if o.cut then e[#e+1]={'s',a.F(d(-10967),o.cut)}end
local cH=q.min+30>a.DAY and d(-10968)e[#e+1]={'b',d(-10969),function()q.min=q.min+30;o.met=bI end,d(-10970),
o.met==bI and d(-10971)or cH or nil}e[#e+1]={'b',d(-10972),function()o.tried=bI
if a.rnd(10)+E.q(5)*2+(c.fame and c.fame[b.id]or 0)//20>=6 then
o.cut=4+a.rnd(4)+(9-o.h)//2
a.note(a.F(d(-10973),o.cut))
else a.note(d(-10974))end
end,nil,o.cut and d(-10975)or o.tried==bI and d(-10976)or nil}return e
end
local bD={}
local function f7()return{{'h',d(-10977)}}end
s.screens.repair=function(i)local q=a.st
if not(i and i.t and q.towns[i.t])then return f7()end
local b,k=q.towns[i.t],i.i
local f,g=w.at(b,k)if not f or w.condOf(g)==0 or bS.razing(b,k)then return f7()end
local a0,av=w.condOf(g),jV(b,f,g)local I=b.id*1000+k
if bD.key~=I then bD={key=I,v=10,f=3}end
bD.v=V(bD.v,math.min(a0+1,10),10)local e={{'h',a.F(d(-10978),G(f.name))}}e[#e+1]={'bar',d(-970),a0*10,a0}
if a0<9 then e[#e+1]={'slide',d(-10979),bD.v-a0,10-a0,function(y)bD.v=a0+y end,bD.v..'/10',tostring(a0+1),'10'}end
e[#e+1]={'s',d(-10980)}
local l=b.rp and b.rp[k]if l then e[#e+1]={'note',a.F(d(-10981),l[1],bS.crewName(gR(b)[l[3]]or gR(b)[2]))}end
if not av then e[#e+1]={'t',d(-10982)};return e end
local gH=bD.v-a0
local o=gR(b)[bD.f]local x=aG:get(o.k)local K=bS.price(o,w.fix(b,k),av=='hero')//x[4]*x[4]*gH
e[#e+1]={'r',d(-939),a.money(K)..(av=='hero'and d(-10983)or d(-10984))}
e[#e+1]={'r',d(-10985),a.F(d(-10986),gH*x[4])}local dS=gH<=0 and d(-10987)or mO(b,av)<K and(av=='hero'and d(-10988)or d(-6564))or nil
e[#e+1]={'b',a.F(d(-10989),bD.v),function()b.rp=b.rp or{}b.rp[k]={bD.v,0,bD.f,av=='hero'and 1 or nil,av=='hero'and o.cut or nil}a.note(a.F(d(-10990),a.People.name(o),bD.v,gH*x[4]))
end,nil,dS}if l then e[#e+1]={'b',d(-10991),function()b.rp[k]=nil;if not next(b.rp)then b.rp=nil end end}end
e[#e+1]={'h',d(-10992)}bS.crewRows(e,b,w.fix(b,k)*N(1,gH),bD.f,function(j)bD.f=j end,av)
return e
end
local mY={}s.screens.hall_raze=function(i)if not(i and i.t and a.st.towns[i.t])then return f7()end
local b=a.st.towns[i.t]local f,g=w.at(b,i.i)if not f then return f7()end
if bS.razing(b,i.i)then return{{'h',G(f.name)},{'t',a.F(d(-10993),b.rz[i.i][1])}}end
local b2=w.ownerOf(g)==2
local av=b2 and'hero'or'gov'local r8=not b2 and w.condOf(g)>0 and(f.cat=='care'or f.id=='church'or f.id=='park')if mY.key~=b.id*1000+i.i then mY={key=b.id*1000+i.i,n=3}end
local o=gR(b)[mY.n]local e={{'h',a.F(d(-10994),G(f.name))},
{'s',(b2 and d(-10995)or d(-10996))
..(r8 and d(-10997)or'')},{'h',d(-10998)}}bS.crewRows(e,b,od(b,f),mY.n,function(j)mY.n=j end,av)e[#e+1]={'r',d(-10985),a.F(d(-10999),tD(f,o))}
e[#e+1]={'b',a.F(d(-11000),a.money(bS.price(o,od(b,f),av=='hero'))),function()s.back();qo(b,i.i,f,mY.n)end}return e
end
s.spotMore[#s.spotMore+1]=function(e,b,k)local f,g=w.at(b,k)if not f then return end
if w.condOf(g)==0 then
if w.ownerOf(g)==2 or mE(b)and w.ownerOf(g)==1 then
e[#e+1]={'b',a.F(d(-11001),a.money(od(b,f))),function()s.go('hall_raze',{t=b.id,i=k})end}end
end
if w.condOf(g)==0 or w.stageOf(g)==1 then return end
if f.cap==0 and a.House and a.House.drawn(f)then
e[#e+1]={'b',f.open and d(-11002)or d(-11003),function()s.go('house',{t=b.id,i=k})end}end
if bS.razing(b,k)then e[#e+1]={'s',a.F(d(-10959),b.rz[k][1])}
elseif jV(b,f,g)then
local aI={'g',{d(-1523),function()s.go('repair',{t=b.id,i=k})end}}if bS.canRaze(b,f,g,k)then aI[3]={d(-1525),function()s.go('hall_raze',{t=b.id,i=k})end}end
e[#e+1]=aI
end
end
end
do
local a=Sim
local d,ag,af,J,w,E,s=a.L,a.F,a.K,a.W,a.Town,a.Hero,a.U
local V,L,N,a6=a.clamp,math.min,math.max,a.hash
local ic={}a.Life=ic
local function si()local q,c=a.st,a.st.hero
local b=c and q.towns[c.town]local _=a.Press and a.Press.active
local n,F,K=a.year(),{},5
local function aa(y,dj,dq)K=K+y;F[#F+1]={y,{dj,dq}}end
if _ and b then
if _('war',b.id)then aa(200,'война','the war')end
if _('harvest',b.id)then aa(15,'неурожай','the failed harvest')end
if _('crisis',b.id)then aa(-30,'кризис','the crisis')end
if _('boom',b.id)then aa(5,'хорошие времена','the good times')end
end
if n>=1930 and n<1936 then aa(-20,'великая депрессия','the depression')end
if n>=1939 and n<1947 then aa(30,'карточки и дефицит','rationing and shortages')end
local bL=b and a.Towns and a.Towns.capital and a.Towns.capital(b)
if bL and(bL.state or 0)<0 then aa(15,'долги казны страны','the country\'s debts')end
return K,F
end
ic.drivers=si
local function gm()local q=a.st
if not q or not q.hero then return end
q.px,q.wx=q.px or 10000,q.wx or 10000
local i=si()local v=q.px*i//48000
if v==0 and i>0 and a6(q.seed,q.day,9801)%48000<q.px*i%48000 then v=1 end
q.px=V(q.px+v,5000,90000)local eU=q.px-q.wx
q.wx=q.wx+(eU>0 and(eU+11)//12 or eU<0 and eU//24 or 0)end
a.on('week',gm)a.on('year',function()local q=a.st
if not q or not q.hero then return end
local xr,b3=q.lpx or 10000,q.lwx or 10000
local g,r=q.px or 10000,q.wx or 10000
q.lpx,q.lwx=g,r
local sh,sj=(g-xr)*1000//xr,(r-b3)*1000//b3
if sh>=30 or sh<=-10 then
a.news({'2hy','2hy'},0,ic.pct(sh),ic.pct(sj))
end
end)function ic.pct(y)local i=math.abs(y)return(y>0 and'+'or y<0 and'-'or'')..i//10 ..(i%10>0 and(a.ru and','or'.')..i%10 or'')..' %'end
local m9=w.wage
function w.wage(b,aH)return a.wx(m9(b,aH))end
local A8=4
local function ci(b,k)
local v,o=(k-1)//36,(k-1)%36
local h,n=o%6,o//6
local y=0
for c6=-1,1 do
for cG=-1,1 do
local eg,cJ=h+cG,n+c6
if(cG~=0 or c6~=0)and eg>=0 and eg<6 and cJ>=0 and cJ<6 then
local f,g=w.at(b,v*36+cJ*6+eg+1)if f then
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
local function xD(k)local v,o=(k-1)//36,(k-1)%36
if v>0 then return-A8*v end
local l=math.abs(2*(o//6)-5)+math.abs(2*(o%6)-5)
return l<=2 and 15 or l<=4 and 8 or l<=6 and 3 or 0
end
local function t5(b)local y=0
local t=a.Civic and a.Civic.econ and a.Civic.econ(b)y=y+(t==1 and 10 or t==3 and-8 or t==4 and-20 or 0)local ck=a.Civic and a.Civic.scales and a.Civic.scales(b)if ck then y=y+((ck.safe or 5)-5)*3 end
if a.Towns and a.Towns.gone and a.Towns.gone(b)then y=y-40 end
if a.Towns and a.Towns.sick and a.Towns.sick(b)then y=y-5 end
return y
end
ic.townPart=t5
function w.spot(b,k)if not(a.st and k and b.plots[k])then return 100 end
local bI=a.st.day//7
local yL=w.scan(b)
local o=yL.spot
if not o or o.w~=bI then o={w=bI,town=t5(b)};yL.spot=o end
local y=o[k]if not y then
local v=w.wardOf(k)if not o[-v]then o[-v]=(a.Civic.wardInfo(b,v).prestige-5)*2 end
y=V(100+xD(k)+ci(b,k)+o.town+o[-v],40,165)o[k]=y
end
return y
end
function ic.why(b,k)local F={}local A,j,zu=xD(k),ci(b,k),t5(b)local yf=a.Civic.wardInfo(b,w.wardOf(k)).prestige
if yf>=7 then F[#F+1]=d(-11005)elseif yf<=3 then F[#F+1]=d(-11006)end
if A>=8 then F[#F+1]=d(-11007)elseif A<0 then F[#F+1]=d(-11008)end
if j>=6 then F[#F+1]=d(-11009)elseif j<=-6 then F[#F+1]=d(-11010)end
if zu>=8 then F[#F+1]=d(-11011)elseif zu<=-8 then F[#F+1]=d(-11012)end
return F
end
local tI=w.rent
function w.rent(b,f,k)
local y=tI(b,f,k)if not k then return y end
local fu=w.spot(b,k)return y*fu//100
end
a.on('week',function()local q=a.st
if not(q and q.towns and a.Towns and a.Towns.outbreak)then return end
local n=a.year()for C,i in ipairs(q.towns)do
local l=q.tl and q.tl[i.id]
if l and l.sick and l.sick>=2 then
for C,e in ipairs(q.towns)do
local kJ=q.tl and q.tl[e.id]if e~=i and not(kJ and(kJ.sick or kJ.sy==n))and w.pop(e)>=30 then
local v=J.dist(i.cells[1],e.cells[1])local hZ=w.rail(i)and w.rail(e)if v*J.KM<=40 or hZ and v*J.KM<=120 then
local ck=a.Civic and a.Civic.scales and a.Civic.scales(e)local CK=ck and(ck.care or 4)+(ck.clean or 5)or 9
local aX=V(130-CK*6,15,130)//(1+v//(hZ and 8 or 4))if a6(q.seed,q.day,i.id*97+e.id,9802)%1000<aX then a.Towns.outbreak(e,l.sk,i)end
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
local b=a.st.towns[c.home.town]local dE=L(K,c.cash)if dE>0 then a.pay('hero',{b.id,'biz'},dE,'fuel')end
if dE<K then c.mood=N(0,c.mood-6);a.news({'2i5','2i5'},0)end
end)local wr=s.screens.era
if wr then
s.screens.era=function(...)local e=wr(...)local q=a.st
local g,r=q.px or 10000,q.wx or 10000
local C,aN=si()local Q={}for C,t in ipairs(aN)do Q[#Q+1]=a.T(t[2])end
table.insert(e,2,{'r',d(-11014),ic.pct((g-10000)//10)})
table.insert(e,3,{'r',d(-11015),ic.pct((r-10000)//10)})table.insert(e,4,{'s',#Q>0 and ag(d(-11016),table.concat(Q,', '))or d(-11017)})
return e
end
end
end
do
local a=Sim
local d,s,T,aO,_,U=a.L,a.U,a.A,a.Hero,a.People,a.Check
local S={}a.Archive=S
local cW={{'2iA','2iA'},{'2iB','2iB'},{'2iC','2iC'},{'2iD','2iD'},{'2iE','2iE'},{'2iF','2iF'}}
local kX={75,350,270,180,20,10}local de={{'2iG','2iG'},{'2iH','2iH'},{'2iI','2iI'},{'2iJ','2iJ'}}function S.keep(z,g)local c=a.st.hero
c.keeps=c.keeps or{}if c.keeps[z]then return end
c.keeps[z]={day=a.st.day,town=c.town,status=1,gen=0,who=g and{n=g.n,s=g.s,f=g.f,name=g.name}or nil}
a.news({'2iK','2iK'},0,cW[z])end
function S.inherit(ay,c)c.books=ay.books
for k,l in pairs(ay.keeps or{})do
if l.status==1 then
c.keeps=c.keeps or{}c.keeps[k]={day=l.day,town=l.town,status=1,gen=l.gen+1,who=l.who}
end
end
end
local function ns(c,z)local l=c.keeps and c.keeps[z]return l and l.status==1 and l
end
local function bx(c,g)for C,p in ipairs(c.pp)do if g==p and g.town==c.town then return true end end
end
local function cN(k)return a.px(kX[k])end
T.register('souvenir','archive',{'2iL','2iL'},{mins=20,
test=function(c,b,k,h)if not h or not ns(c,h.id)then return d(-11030)end
if h.to then
if not bx(c,h.to)then return d(-11031)end
elseif b.biz<cN(h.id)then return d(-11032)end
end,run=function(c,b,k,h)local l=ns(c,h.id)if h.to then
l.status=3
a.Memory.remember(h.to,'help')h.to.rel=math.min(100,h.to.rel+12);a.Self.mark('generous')return d(-11033)end
l.status=2
a.pay({b.id,'biz'},'hero',cN(h.id),'sale')
a.Mind.change(c,5)return a.T(cW[h.id])..' +'..a.money(cN(h.id))end})local function v6(k,g)local h={id=k,to=g}local aR=g and d(-11034)or d(-823)return{'b',g and _.name(g)or aR,function()s.ask(aR..'?',a.T(cW[k])..' · '..(g and _.name(g)or a.money(cN(k))),aR,function()
local C,dD=T.run(T.by.souvenir,nil,h)return dD
end)end,not g and a.money(cN(k))or nil,T.can(T.by.souvenir,nil,h)}end
s.screens.keeps=function()local c=a.st.hero
local e={{'h',d(-11035)},{'s',d(-11036)}}
if not c.keeps then e[#e+1]={'t',d(-11037)}end
for k,aR in ipairs(cW)do
local l=c.keeps and c.keeps[k]if l then
e[#e+1]={'b',a.T(aR),function()s.go('keepsake',k)end,a.T(de[l.status])}
e[#e+1]={'s',a.st.y0+l.day//336 ..' · '..a.Town.name(a.st.towns[l.town])}end
end
return e
end
s.screens.keepsake=function(k)local c=a.st.hero
local l=c.keeps and c.keeps[k]if not l then return s.screens.keeps()end
local e={{'h',a.T(cW[k])},{'r',a.Town.name(a.st.towns[l.town]),tostring(a.st.y0+l.day//336)},
{'r',a.T(de[l.status]),a.F(d(-11038),l.gen)}}if l.who then e[#e+1]={'t',_.name(l.who)}end
if ns(c,k)then
e[#e+1]=v6(k)e[#e+1]={'s',d(-11039)}for C,g in ipairs(c.pp)do if g.town==c.town then e[#e+1]=v6(k,g)end end
end
return e
end
a.Scene.def('bundle',{t={'2iW','2iW'},x=function(i)return a.F(d(-11041),a.T(cW[i.i]))end,
o={{{'2iY','2iY'},function()aO.fx({energy=-20});return d(-11043)end,can=function()if a.st.hero.energy<20 then return d(-11044)end end},
{{'2ib','2ib'},function(i)local g=a.Secret.find({uid=i.uid})if g then g.rel=math.max(0,g.rel-4)end
return d(-11046)end,can=function(i)
local g=i.uid and a.Secret.find({uid=i.uid})if not g or g.town~=a.st.hero.town or g.rel<40 then return d(-11047)end
end},{{'2ie','2ie'},function(i)local l=ns(a.st.hero,i.i)if l then l.status=4;a.Mind.change(a.st.hero,6)end
return d(-11049)end}}})local FB={'speech','talk','money','med','law','cook','eng','surv'}local function eQ(k)return FB[k-47]end
local function E4(c)return c.home and c.home.town==c.town and a.Town.isOpen(aO.town(),c.home.plot)end
T.register('shelve','archive',{'2ig','2ig'},{home=true,mins=10,test=function(c,b,k,j)if not j or not eQ(j)or not a.Things.has(j)or c.books and c.books[j]then return d(-11051)end
end,run=function(c,b,k,j)
a.Things.take(j);c.books=c.books or{};c.books[j]=true
return a.Things.name(j)..d(-11052)end})T.register('studybook','archive',{'2ij','2ij'},{home=true,mins=90,tire=6,once=true,test=function(c,b,k,j)if not j or not eQ(j)or not(c.books and c.books[j])then return d(-11054)end
end,run=function(c,b,k,j)local eO=eQ(j)local i5=U.learn(eO,3,'book')c.reading=c.reading or{};c.reading[j]=(c.reading[j]or 0)+1
a.Mind.change(c,-4)return a.T(U.SK[U.SKBY[eO]][2])..' +'..i5..d(-11055)end})local function xc(c,j)return(c.reading and c.reading[j]or 0)>=3 end
T.register('booktalk','archive',{'2im','2im'},{mins=45,tire=3,once=true,test=function(c,b,k,h)if not h or not xc(c,h.id)or not bx(c,h.p)then return d(-11057)end
if(h.p.discuss or 0)>a.st.day then return d(-11058)end
end,run=function(c,b,k,h)local g,eO=h.p,eQ(h.id)local l,j,a1=U.roll({s={4,5},sk=eO,p=g,dom='social'},'book'..h.id)g.discuss=a.st.day+7
if l>=0 then
g.rel=math.min(100,g.rel+6);a.Memory.remember(g,'studyGroup');U.learn(eO,3,'teacher')else a.Mind.change(c,2)end
return U.say(l,j,a1)end})s.screens.shelf=function()local c=a.st.hero
local e={{'h',d(-11059)},{'s',d(-11060)}}
if not E4(c)then e[#e+1]={'note',d(-11061)}end
local db=false
for j=48,55 do
local eO=eQ(j)if c.books and c.books[j]then
db=true
e[#e+1]=s.action('studybook',nil,j,a.Things.name(j),a.T(U.SK[U.SKBY[eO]][2])..' · '..(c.reading and c.reading[j]or 0))
elseif a.Things.has(j)then
db=true;e[#e+1]=s.action('shelve',nil,j,a.Things.name(j),d(-11050))end
end
if not db then e[#e+1]={'t',d(-11062)}end
e[#e+1]={'b',d(-4010),s.link('shop')}
return e
end
s.personMore[#s.personMore+1]=function(e,g)local c=a.st.hero
if not c.reading or g.town~=c.town then return end
for j=48,55 do
if xc(c,j)then e[#e+1]=s.action('booktalk',nil,{id=j,p=g},a.Things.name(j),d(-11063))end
end
end
function S.rows(e)
e[#e+1]={'g',{d(-11035),s.link('keeps')},{d(-45),s.link('shelf')}}end
a.on('week',function()local q,c=a.st,a.st.hero
if c.dead or c.jail or c.army or q.way then return end
if q.mil and q.mil.vet and(q.mil.vet.m or 0)>0 then S.keep(4)end
if q.day%28~=0 or not c.keeps or c.home or a.Scene.waiting()>0 or not a.Town.rail(aO.town())then return end
if a.hash(q.seed,q.day,94)%12~=0 then return end
for k=1,#cW do
if ns(c,k)then
local i={i=k}for C,g in ipairs(c.pp)do if g.rel>=40 and g.town==c.town then i.uid=a.Memory.id(g);break end end
a.Scene.push('bundle',i);break
end
end
end)end
do
local a=Sim
local d,s,aO,G,T=a.L,a.U,a.Hero,a.Town,a.A
local S={}a.Bio=S
function S.record(c,lc,K)local r=a.st.wk
local l=r and(r.pending or(r.rem or 0)>0 and r.report)if l and c==a.st.hero then
local I=lc and'outflow'or'inflow'if not r.pending then I='pause'..I end
l[I]=(l[I]or 0)+K
end
local f=lc and'spentLife'or'earnedLife'local y=c[f]or{0,0}local dN=y[2]+K%100000000
y[1],y[2]=y[1]+K//100000000+dN//100000000,dN%100000000
c[f]=y
end
local function ao(y)if y and y[1]>0 then return'$'..y[1]..string.format('%06d.%02d',y[2]//100,y[2]%100)end
return a.money(y and y[2]or 0)end
function S.post(c)local B=c.job
if not B then return end
c.posts=c.posts or{}local O=c.posts
local e8=O[#O]local f=G.at(a.st.towns[B.town],B.plot)if not f or e8 and e8.k==f.id and e8.tier==B.tier and e8.town==B.town and e8.plot==B.plot then return end
if#O==10 then table.remove(O,1)end
O[#O+1]={town=B.town,k=f.id,plot=B.plot,tier=B.tier,day=a.st.day}end
local function mx(q)local c=q.hero
if not c then return end
c.sinceBio=c.sinceBio or q.day
c.startTown=c.startTown or c.town
c.settled=c.settled or(c.home and c.home.town or c.town)
end
S.init=mx
a.on('load',mx)a.on('begin',function()mx(a.st);S.post(a.st.hero)end)function S.event(M)local c=a.st.hero
c.periods=c.periods or{}c.periods[M]=(c.periods[M]or 0)+1
end
local function aI(e,dj,dq,y)e[#e+1]={'r',d(dj,dq),tostring(y)}end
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
local j=c.periods and c.periods[z]if j then e[#e+1]={'r',a.T(a.Press.KINDS:get(z).t),tostring(j)}end
end
if c.dead then aI(e,'Причина смерти','Cause of death',a.T(aO.CAUSE[c.dead.cause]or aO.CAUSE.ill))end
e[#e+1]={'g',{d(-11066),s.link('deeds')},{d(-11067),s.link('chapters')},{d(-11068),s.link('perks')},{d(-11069),s.link('rep')}}return e
end
local function wg(c)if c.home and c.home.town==c.town then return a.Civic.wardInfo(aO.town(),G.wardOf(c.home.plot))end
end
function S.speed(c)local j,kt=0,false
for C,g in ipairs(c.pp)do
if g.town==c.town then j=j+1;kt=kt or g.kin or g.mate end
end
return 1+math.min(2,j)+(kt and 2 or 0)+(c.job and c.job.town==c.town and 1 or 0)+((c.fame and c.fame[c.town]or 0)>=20 and 1 or 0)+(c.cash+c.bank>=1000 and 1 or 0)
end
function S.adjust()local c,q=a.st.hero,a.st
if not c or c.dead or c.jail or c.army or q.way then return end
if not c.home or c.home.town~=c.town or c.homeDay==q.day then return end
c.homeDay=q.day
if c.settled~=c.town then
c.settled,c.adjust=c.town,56
a.news({'2i+','2i+'},0,G.pair(aO.town()))
end
if(c.adjust or 0)>0 then
c.adjust=math.max(0,c.adjust-S.speed(c))if c.adjust==0 then
a.Mind.change(c,-10);a.Self.fame(c.town,2)a.news({'2i-','2i-'},0,G.pair(aO.town()))elseif q.day%7==0 then a.Mind.change(c,5)end
end
if q.day%28~=0 then return end
local p=wg(c)if p.clean<=3 then aO.fx({clean=-6})elseif p.clean>=8 then aO.fx({clean=5})end
if p.safe<=3 then a.Mind.change(c,4)end
if p.prestige>=7 and#c.pp<a.People.MAX()then a.People.chance(aO.town(),c.home.plot,35)end
end
a.on('night',S.adjust)function S.penalty(c,b)return c.settled==b.id and(c.adjust or 0)>0 and((c.adjust+9)//10)or 0
end
T.register('neighbours','relocate',{'2j0','2j0'},{home=true,once=true,mins=60,tire=6,run=function(c,b)
local p=wg(c)if c.settled==c.town and(c.adjust or 0)>0 then c.adjust=math.max(1,c.adjust-5)end
local g=a.People.chance(b,c.home.plot,math.min(90,35+p.services*4+p.prestige*2))if g then g.rel=math.min(100,g.rel+6);return a.People.name(g)end
a.Mind.change(c,-2)
return d(-11073)end})function S.rows(e,c)if c.settled==c.town and(c.adjust or 0)>0 then
e[#e+1]={'bar',d(-11074),(56-c.adjust)*100//56}e[#e+1]={'s',a.F(d(-11075),(c.adjust+S.speed(c)-1)//S.speed(c))}
end
e[#e+1]={'b',d(-8738),s.link('wards')}if c.home and c.home.town==c.town then e[#e+1]=s.action('neighbours')end
end
end
do
local a=Sim
local s,J,E,w,d=a.U,a.W,a.Hero,a.Town,a.L
local uS='simlang.txt'function a.setLang(dj)a.ru=dj
if ctx and ctx.storage then pcall(function()ctx.storage:write(uS,dj and'ru'or'en')end)end
s.page=1
end
local function f4(DF)local e=ctx and ctx.budget;if e and e.extend then pcall(e.extend,e,DF or 4000)end end
local function s_(a5)if not(ctx and ctx.after)then return false end
local ae,l,t=pcall(function()return ctx:after(30,a5)end)return ae and l~=false and not t
end
function s.prepare()local ax=s.stack[#s.stack]local bT=ax and s.heavy[ax[1]]if not bT or s.busy then return end
local fK,f_=bT()if not fK then return end
local function dc()f4(30000)if not s.busy then return end
local ae,eA=a.Log.call('timer '..tostring(f_),fK)s.busy,s.busyGo=nil,nil
if not ae then a.err=eA;a.note(tostring(eA))end
s.redraw()end
s.busy,s.busyGo=f_,dc
if not s_(dc)then dc()end
end
function a.begin(cU,x4,av,qa,cy,n3)local cc=(ctx and ctx.clock and ctx.clock.millis and math.tointeger(ctx.clock:millis()//1)or 1)%1000000+cU
if cy and cy~=''then cc=tonumber(cy)+cU*1000000 end
J.size(a.Create and a.Create.size)
local b7=J.make(cc,cU,n3)s.home('gen',20)local function hj()local q=a.st
q.level=a.Create.level or 2
local fr={}for z,b in ipairs(q.towns)do fr[#fr+1]={z,w.pop(b)}end
table.sort(fr,function(i,e)return i[2]<e[2]end)local z=x4==3 and 1 or x4==2 and fr[#fr*3//4][1]or fr[#fr//4][1]
if qa and a.Story then a.Story.begin(qa,av);a.Create.p=nil
else
E.new(z,av)a.news({'2j4','2j4'},z,w.pair(q.towns[z]))end
a.TownArt.forget();a.Map.forget();a.Map.center,a.Map.sel,a.Map.trace,a.Map.pin=nil,nil,nil,nil
a.fire('begin')a.save()s.home('hero')if a.Story then a.Story.tick()end
end
local na=false
local dc
local function ov()if not na or a.genTap~=ov then return end
na=false
local ae,eA=a.Log.call('generation',dc)if not ae then
na,b7,a.genTap,a.st=false,nil,nil,nil
a.err=eA
s.home('start')a.note(tostring(eA))s.redraw()end
end
dc=function()while b7 do
f4(20000)local bo=b7()if bo==0 then b7=nil;a.genTap=nil;hj();break end
s.stack[1][2]=bo
na=s_(ov)if na then break end
end
s.redraw()end
a.genTap,na=ov,true
if not s_(ov)then ov()end
end
function on_load(o)ctx=o or ctx
local ae,m=pcall(function()return ctx.storage:read(uS)end)a.ru=not(ae and type(m)=='string'and m:match('^en'))a.Log.start()s.home('start')end
function on_draw(i,e)local u=e or i
f4()local ae,eA=true
if not s.busy then ae,eA=a.Log.call('prepare',s.prepare)end
if ae then ae,eA=a.Log.call('draw',s.draw,u)end
if not ae then u:clear(0);pcall(function()u:text(8,8,'ERR',{font=s.font(20)});u:text_box(8,40,464,700,tostring(eA),{font=s.font(16)})end);a.err=eA end
end
local sf,sg
function on_input(o,t)if not t then t=o else ctx=o or ctx end
f4()local bJ=true
local ae,eA=a.Log.call('input',function()if t.type=='key'then
if t.phase and t.phase~='down'then return end
bJ=s.key(t.key)elseif t.type=='pointer'and t.phase=='down'then sf,sg=t.x or 0,t.y or 0;return
elseif t.type=='pointer'and t.phase=='up'or t.type=='touch'then
local h,n=t.x or 0,t.y or 0
local az,y=h-(sf or t.down_x or h),n-(sg or t.down_y or n)sf,sg=nil,nil
if a.genTap then a.genTap()elseif s.busy then s.busyGo()elseif not s.swipe(az,y)then s.tap(h,n)end
else return end
if a.Story and a.st and a.st.hero then a.Story.tick();if a.Scene then a.Scene.tick()end end
s.prepare()s.redraw()end)if not ae then a.err=eA;a.note(tostring(eA));s.redraw()end
return bJ
end
function on_tick()end
function on_resume()s.redraw()end
function on_leave()
local ae=not(a.st and a.st.hero)or a.st.hero.dead or a.save()a.Log.leave()return ae
end
end
do
local a=Sim
local d,G,w,s,af,E=a.L,a.T,a.Town,a.U,a.K,a.Hero
local V,N,L=a.clamp,math.max,math.min
local bS,aO=a.Hall,a.House
local R={}local function aL(i)return i and a.st.towns[i.t]end
local A5={{'2j5','2j5'},{'2j6','2j6'},{'2j7','2j7'},{'2j8','2j8'}}
local u9={2,4,2,5}local function q_(f)return f.cap>0 or f.id=='farm'or f.id=='fishery'or f.id=='sawmill'end
local function bO()if not R.home then return af.list[af.by[R.kinds[R.n]]]end
return af.list[af.by[R.p==4 and'offices'or R.p==1 and(R.w==1 and'hut'or'house')or R.fl<=3 and'rows'or'tenement']]
end
local function fU()return math.min(u9[R.w],R.p==1 and 2 or 5)end
local function tO(f)if not(R.home and R.fl)then return aO.plan(f)end
local aH,l=aO.plan(f),{}for x=1,R.fl do
local p=''for o=1,R.rm do
local h=R.p==1 and(aH[x]and aH[x]:sub(o,o)or'')or R.p==4 and'f'or R.p==3 and x==1 and(o%2==1 and's'or'p')or'r'
p=p..(h~=''and h or'e')end
l[x]=p
end
return l
end
local function aH(b,f)return aO.cost(b,f,tO(f),R.w)end
local function tj(b)return not(R.at and w.ownerOf(b.plots[R.at])==2)end
local function eE(b,f,K)local q,c=a.st,a.st.hero
local av,o=R.who,R.c>0 and bS.crews(b)[R.c]
local dR=av=='hero'and tj(b)and w.land(b)or 0
local ay=R.at and b.plots[R.at]~=0 and w.at(b,R.at)local BR=ay and bS.razeCost(b,ay)or 0
K=K+BR
if bS.purse(b,av)<K+dR then a.note(av=='hero'and d(-994)or d(-6564));return false end
if ay and w.condOf(b.plots[R.at])>0 then w.close(b,R.at,'razed')end
if ay and b.rp then b.rp[R.at]=nil end
local k=w.build(b,af.by[f.id],false,av=='hero'and 2 or nil,R.at)if not k then a.note(d(-11081));return false end
if dR>0 then a.pay('hero',{b.id,'gov'},dR,'land')end
a.pay(bS.acc(b,av),av=='hero'and{b.id,'biz'}or{b.id,'folk'},K,'build')local dH=o and af.weeks(f)*bS.KIND:get(o.k)[5]//100 or 255
local cH=o and bS.late(o)if cH then dH=dH+2+a.rnd(3)end
b.plots[k]=b.plots[k]&~(255<<8)|V(dH,1,255)<<8
aO.setWall(b,k,R.w)if f.cap>0 or f.id=='offices'then q.plans=q.plans or{};q.plans[b.id*1000+k]={k=af.by[f.id],r=tO(f)}end
if o then bS.done(o,cH)else q.self={t=b.id,i=k,left=af.weeks(f)*10}end
if av=='hero'then a.Legacy.site(b,k,f)end
if R.biz and a.Biz.start then a.Biz.start(b,k)end
local X=av=='gov'and bS.mayorHere(b)if X then X.appr=L(100,X.appr+3)end
w.touch(b)a.note(o and a.F(d(-11082),a.People.name(o),af.weeks(f)*bS.KIND:get(o.k)[5]//100)
or a.F(d(-11083),q.self.left))s.back();s.back()return true
end
s.screens.project=function(i)
local b=aL(i)if not b then return{{'h',d(-11084)}}end
if R.a~=i then
R={a=i,who=i.who or'hero',at=i.at,biz=i.biz,kinds=i.kinds or{},home=i.home,n=1,c=3,p=1,fl=1,rm=2}local f=bO()R.w=(R.home or not q_(f))and 2 or 1
end
local e={{},{'s',w.name(b)..d(-11085)}}
if R.home then
e[#e+1]={'t',d(-11086)}for j,az in ipairs(A5)do e[#e+1]={'b',(R.p==j and'[x]  'or'[  ]  ')..G(az),function()R.p=j;if j>1 and R.rm<3 then R.fl,R.rm=2,4 end
end}end
elseif#R.kinds>1 then
local aI={'g'}for j,z in ipairs(R.kinds)do aI[#aI+1]={G(af.list[af.by[z]].name),function()R.n=j end,R.n==j}end
e[#e+1]=aI
end
local f=bO()if not f.open then
e[#e+1]={'t',d(-9049)}local aI,cU={'g'},a.year()for r=1,aO.walls().n do
local h=aO.walls():get(r)if cU>=h[4]and(r~=1 or q_(f))then aI[#aI+1]={G(h[1])..(R.home and a.F(d(-11087),u9[r])or''),function()R.w=r end,R.w==r}end
end
e[#e+1]=aI
if not q_(f)then e[#e+1]={'s',d(-11088)}end
end
if R.w==1 and not q_(f)then R.w=2 end
f=bO()local lR=aO.walls():get(R.w)if R.home then
local ax=fU()R.fl,R.rm=V(R.fl,1,ax),V(R.rm,1,5)
f=bO()if ax>1 then e[#e+1]={'slide',d(-11089),R.fl,ax,function(y)R.fl=y end}else e[#e+1]={'r',d(-11089),'1'}end
e[#e+1]={'slide',d(-11090),R.rm,5,function(y)R.rm=y end}e[#e+1]={'s',d(-11091)}
else
local j=0
for C,l in ipairs(tO(f))do j=j+#l end
e[#e+1]={'s',a.F(d(-11092),j)}end
e[1]={'h',a.F(d(-11093),G(f.name))..(f.open and''or', '..a.lower(G(lR[1])))}
local K=aH(b,f)e[#e+1]={'r',d(-6703),a.money(K)}if R.who=='hero'and tj(b)then e[#e+1]={'r',d(-11094),a.money(w.land(b))}end
if not f.open then e[#e+1]={'s',a.F(d(-11095),a.lower(G(lR[1])),lR[2])}end
e[#e+1]={'b',d(-11096),function()s.go('tender',i)end}return e
end
s.screens.tender=function(i)local b=aL(i)if not b or R.a~=i then return{{'h',d(-11084)}}end
local f=bO()local qI=aH(b,f)
local e={{'h',a.F(d(-11097),G(f.name))},{'s',w.name(b)..d(-11098)}}local b2=R.who=='hero'and f.cap>0 and f.cap<=8 and R.w==1 and not a.st.self
if not b2 and R.c==0 then R.c=3 end
local o=R.c>0 and bS.crews(b)[R.c]local K=o and bS.price(o,qI,R.who=='hero')or qI*45//100
local dR=R.who=='hero'and tj(b)and w.land(b)or 0
local ay=R.at and b.plots[R.at]~=0 and w.at(b,R.at)
if ay then dR=dR+bS.razeCost(b,ay)end
e[#e+1]={'h',d(-11099)}if b2 then
e[#e+1]={'b',(R.c==0 and'[x]  'or'[  ]  ')..d(-11100),function()R.c=0 end,a.money(qI*45//100)}
e[#e+1]={'s',d(-11101)}
end
bS.crewRows(e,b,qI,R.c,function(j)R.c=j end,R.who)e[#e+1]={'h',d(-11102)}e[#e+1]={'r',d(-939),a.money(K+dR)..(dR>0 and d(-11103)or'')}e[#e+1]={'r',d(-10985),o and a.F(d(-10999),af.weeks(f)*bS.KIND:get(o.k)[5]//100)or a.F(d(-11104),af.weeks(f)*10)}
local dn=bS.purse(b,R.who)<K+dR and(R.who=='hero'and d(-10988)or d(-6564))or nil
e[#e+1]={'b',R.who=='hero'and a.F(d(-11105),a.money(K+dR))or a.F(d(-11106),a.money(K)),
function()eE(b,f,K)end,nil,dn}if R.who=='hero'and a.Money then e[#e+1]=a.Money.creditRow(f.cap>0 and'h'or'b',K+dR,function()return eE(b,f,K)end)end
return e
end
local function tg(b,k)local m=a.st.self
if m and m.t==b.id and m.i==k then
if w.ownerOf(b.plots[k])~=2 or w.stageOf(b.plots[k])~=1 then a.st.self=nil;return end
return m
end
end
function bS.selfSite(b,k)return tg(b,k)~=nil end
local function fK(b,k)local q,c=a.st,a.st.hero
local m=tg(b,k)if not m then return end
m.left=m.left-1
m.day=q.day
q.min=q.min+210
E.fx({energy=-E.tire(22,true),food=-12})if m.left%3==0 then E.fx({health=-1},'tired')end
if m.left<=0 then
q.self=nil
b.plots[k]=b.plots[k]&~(255<<8)|1<<8
a.note(d(-11107))else a.note(a.F(d(-11108),m.left))end
end
s.spotMore[#s.spotMore+1]=function(e,b,k)local m=tg(b,k)if not m then return end
local q,c=a.st,a.st.hero
local dS=c.town~=b.id and d(-11109)or q.min+210>a.DAY and d(-10968)
or c.job and m.day==q.day and d(-11110)or c.energy<25 and d(-467)or nil
e[#e+1]={'b',d(-11111),function()fK(b,k)end,d(-11112),dS}
e[#e+1]={'s',a.F(d(-11113),m.left)}end
end

end}
