return{function(...)
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,s,w,E,J,af,am,_=a.L,a.U,a.Town,a.Hero,a.W,a.K,a.Scene,a.People
local as,V,L,N=s.screens,a.clamp,math.min,math.max
local Q=a.Story and a.Story.RATE or 40
local U={}a.Civic=U
local Bt={townhall=true,court=true,police=true}
E.CAUSE.doom={'1VN','1VN'}local ix=a.data(1094,0,31,"|debate:01|m1:02|m2:03|m3:04|m4:05|m5:06|m6:07|m7:08|m8:09|m9:0A|m10:0B|m11:0C|m12:0D|m13:0E|m14:0F|m15:0G|g1:0H|g2:0I|g3:0J|g4:0K|g5:0L|g6:0M|omen:0N|come:0O|doom:0P|gwo:0Q|gw1:0R|gw2:0S|gw3:0T|green:0U|hunt:0V")local aH=a.data(1125,7,7,nil)local fg=a.data(1132,0,17,"|rail:01|road:02|dam:03|light:04|mast:05|air:06|stat:07|park:08|star:09|bridge:0A|canal:0B|cathedral:0C|opera:0D|zoo:0E|metro:0F|tv:0G|crane:0H")local eC=a.data(1149,0,13,"|rich:01|poor:02|fair:03|mon:04|econ:05|shift:06|steal:07|way:08|bribe:09|stance:0A|alive:0B|new:0C|why:0D")local function W()return a.st.hero end
local function eR()local q=a.st
local o=q.civ
if not o then o={t={},hits={},gw={},trail={},next=q.day+90,st=2,dirt=0,honor=0};q.civ=o end
return o
end
U.civ=eR
local function Z(z)local o=eR();local l=o.t[z];if not l then l={};o.t[z]=l end;return l end
local be=zCc(4636);
local bw=zCc(4106);
local function eS(b)local g=w.pop(b);return g<150 and 1 or g<600 and 2 or g<2000 and 3 or g<6000 and 4 or 5 end
local function kj(b)return V((b.emp or 0)*35,2000,2000000)end
local cd=zCc(2337);
local kR=zCc(7185);
local g8=zCc(7186);
local aY=zCc(7187);
local fk=zCc(7188);
local hV=zCc(7189);
local nn=zCc(4107);
local gp=zCc(7190);
U.mayor=zCc(3387);
local nw=zCc(7191);
local cm=zCc(7192);
local mr={well={{'0Hc','0Hc'},clean=3,care=1},water={{'1az','1az'},clean=4,econ=6},clinic={{'00p','00p'},care=4,econ=6,build='clinic'},
patrol={{'1a+','1a+'},safe=4,econ=6},gift={{'1a-','1a-'},care=3,build='clinic'},coop={{'1b0','1b0'},econ=8,care=1,build='workshop'},}U.projectName=zCc(7193);
U.project=zCc(7194);
U.localBonus=zCc(7195);
local function iU(b,m9)local o=w.scan(b)local gt=a.st.day//7
if not m9 and o.cvw==gt then return o.cv end
local k,bE=o.n,N(o.res,1)local function ck(z)return(k[af.by[z]]or 0)+(m9 and mr[m9].build==z and 1 or 0)end
local function l(f)return a.hash(a.st.seed,b.id,f,3020)%3 end
local r,u=w.labour(b)
local Ai=r>0 and(r-u)*10//r or 0
local v={care=1+L(6,(ck('clinic')*3+ck('hospital')*40)*400//bE)+L(1,ck('pharmacy'))+L(1,ck('hospital'))+l(1)//2,clean=6+L(1,ck('bath'))+L(1,ck('park'))-L(3,o.prod*5//N(o.jobs,1))-(bE>3000 and 1 or 0)+l(2)-1,
safe=3+L(4,ck('police')*8*500//bE)+L(1,ck('fire'))+(bE<300 and 2 or 0)-Ai//2+l(3),road=3+(w.rail(b)and 2 or 0)+L(1,ck('depot'))+#b.cells//2+l(4)}local fz=a.Towns and a.Towns.lean(b)or 0
v.safe,v.care=v.safe-fz,v.care-fz//2
if a.Rules then a.Rules.scales(b,v)end
local g_=a.st.civ
if g_ then
local X=g_.of
if X and X.c==b.id then
for f,lO in pairs(X.b)do if v[f]then v[f]=v[f]+(lO-100)//34 end end
for f,i in pairs(X.acts or{})do if v[f]then v[f]=v[f]+i[1]end end
end
if g_.hits[b.id]then v.care,v.clean,v.safe=v.care-4,v.clean-4,v.safe-3 end
for C,t in ipairs(g_.gw)do if t.c==b.id and t.e and(t.q or 10)>=4 then local bM=fg:get(t.k);if bM[7]then v[bM[7]]=v[bM[7]]+bM[8]end end end
end
if b.projects then
for C,f in ipairs({'care','clean','safe'})do v[f]=v[f]+U.localBonus(b,f)end
end
for f,y in pairs(v)do
local hi=b.service and(b.service[f]or 0)>gt and 1 or 0
v[f]=V(y+hi+(m9 and mr[m9][f]or 0),1,10)end
v.un=Ai
if not m9 then o.cv,o.cvw=v,gt end
return v
end
U.scales=iU
local function pS(b)local o=w.scan(b)local gt=a.st.day//7
if o.ecw==gt then return o.ec end
if a.Towns and a.Towns.gone(b)then o.ec,o.ecw=4,gt;return 4 end
local r,u=w.labour(b)local n=44+(r>0 and u*16//r or 16)+(w.rail(b)and 4 or 0)+(o.res>=1500 and 4 or 0)+(a.st.seed+b.id*37+a.year()//2*13)%41-20
local g_=a.st.civ
if g_ then
if g_.hits and g_.hits[b.id]then n=n-26 end
for C,t in ipairs(g_.gw or{})do if t.c==b.id and(t.q or 10)>=4 then n=n+(t.e and fg:get(t.k)[6]or 7)end end
end
if b.projects then n=n+U.localBonus(b,'econ')end
o.ec,o.ecw=n>=66 and 1 or n>=51 and 2 or n>=39 and 3 or 4,gt
return o.ec
end
U.econ=pS
local ny=w.wage
function w.wage(b,aI)local u=pS(b);return ny(b,aI)*(u==1 and 118 or u==3 and 88 or u==4 and 75 or 100)//100 end
local zW=zCc(7196);
local function Aw(b,v)
local k,n=b.wardBase or#b.cells,a.st.seed
if k<2 then return 0 end
local l=a.hash(n,b.id,981)%100<45 and 1 or 2+a.hash(n,b.id,982)%(k-1)local g=(l+a.hash(n,b.id,983)%(k-1))%k+1
return v==l and 1 or v==g and-1 or 0
end
function U.ward(b,v)if v==1 then return d(-6468)end
local l=Aw(b,v)return a.T(eC:get(l>0 and'rich'or l<0 and'poor'or'fair')[(a.hash(a.st.seed,b.id,984)%6+v)%6+1])end
local Av=zCc(3122);
U.wardInfo=Av
as.wards=zCc(5682)
local iP=zCc(3843);
local function pI()local B=W().job
local f=B and w.at(a.st.towns[B.town],B.plot)return f and f.id=='townhall'and B or nil
end
local B1=zCc(7197);
local AH=zCc(7198);
local hu
local aM=zCc(2338);
local jE=zCc(7199);
local qO
local AN={keep=function()eR().keep=a.st.day end,
warn=function()eR().warn=true end,clear=zCc(7200),loot=zCc(7201),folder=zCc(7202),save=function(i,b)be({'1bJ','1bJ'},b.id)end,raze=function(i,b)qO(b,i.i,i.k)end,hpay=zCc(7203),hgive=zCc(7204),}local bc=zCc(5121);
local hJ=zCc(5122);
local aO=zCc(5123);
local dP=zCc(5124);
local function fC(j)return{function(i)local v=bc();return aO(v.o[j][1],i)end,function(i)local v=bc()local D=v.o[j]
local an,au=D[2],D[3]local fw=an.q and a.rnd(100)>V(an.q[2]+E.q(an.q[1])*8,5,95)or an.w=='susp'and(iP()and iP().susp or 0)>20
or an.w=='novet'and not(W().vet or W().army)if fw then local c=W();if an.e then c.energy=N(0,c.energy-an.e)end;an,au=D[4],D[5]end
local n=dP(an,i)return(n..' '..(au and aO(au,i)or'')):gsub('^ ','')end,can=function(i)local v=bc()local an,c=v and v.o[j]and v.o[j][2],W()if not an then return end
if an.e and c.energy<an.e+4 then return d(-467)end
if an.c and c.cash<an.c*Q then return a.F(d(-256),a.money(an.c*Q))end
end}end
local Bp={fC(1),fC(2),fC(3),fC(4)}local o9={t=zCc(5125),x=zCc(5126),o=setmetatable({},{__index=zCc(5127)})}
for z in('debate m1 m2 m3 m4 m5 m6 m7 m8 m9 m10 m11 m12 m13 m14 m15 g1 g2 g3 g4 g5 g6 omen come doom gwo gw1 gw2 gw3 green hunt'):gmatch('%S+')do am.def(z,o9)end
local gl=0 zZz.gl0=gl;
local yC=zCc(3625);
local hk=zCc(7205);
local function pO(b)return(50+eS(b)*35)*Q end
local GT=zCc(4108);
local CA=zCc(4109);
local ua=zCc(4110);
local jf=zCc(7206);
local GR=zCc(7207);
as.hall=zCc(4111)
local mo={{'care',{'1H1','1H1'},24,3,'clinic hospital'},{'edu',{'1H2','1H2'},20,2,'school college university'},{'safe',{'1H3','1H3'},18,2,'police fire'},{'clean',{'1H4','1H4'},16,2},
{'road',{'0D9','0D9'},10,1},{'social',{'1c1','1c1'},12,3},{'keep',{'1c2','1c2'},8,1,'townhall post court club library stadium park station depot'}}local s0=zCc(7208);
U.keep=zCc(4398);
local tF=zCc(7209);
local wu=zCc(7210);
local function qX(b)return a.wx(ny(b,1240))end
U.salary=qX
local b5,zU,mt=1,'office',{office=1,great=1} zZz.zU1=zU;zZz.b52=b5;local function Ap(I)zZz.zU1,zZz.b52=I,mt[I]or 1 end
function U.tab(k,I)mt[I or'great']=k end
local iq=zCc(3908);
local zq=zCc(3388);
local wB=zCc(3585);
local AS={{'care',{'1cD','1cD'},220},{'clean',{'1cE','1cE'},190},{'safe',{'1cF','1cF'},190}}
as.office=zCc(4618)
local Gf=zCc(7211);
local xq zZz.xq3=xq;
as.cvsum=zCc(3626)
local xB=zCc(7212);
local n8,s5=1,1 zZz.n84=n8;zZz.s55=s5;
local s4=zCc(7213);
local dd=zCc(7214);
local Dn=zCc(7215);
as.flee=zCc(3844)
as.stance=zCc(5450)
local hi=zCc(2339);
local Er=zCc(7216);
local EG=zCc(2561);
local xe=zCc(5663);
local Gj=zCc(7217);
local CV=zCc(2562);
U.ruin=zCc(3586);
local vA='rail road dam light mast air stat park star bridge canal cathedral opera zoo metro tv'local gE=zCc(5664);
local eL=zCc(5665);
hu=zCc(7218)
local oo=zCc(7219);
U.keepWork=oo
local function DT(o)local q=a.st
local bM=q.day//7
for C,t in ipairs(o.gw)do
if t.e then
local b=q.towns[t.c]
local fb,bk=oo(t),a.Towns.stateAcc and a.Towns.stateAcc(b)local dM=bk and q.towns[bk[1]].state>=fb and bk or b.gov>=fb and{b.id,'gov'}t.q=t.q or 10
if dM then
a.pay(dM,{b.id,'folk'},fb,'upkeep')if t.q<10 and bM%4==0 then t.q=t.q+1 end
elseif bM%6==0 and t.q>0 then
t.q=t.q-1
if t.q==3 then be({'1e0','1e0'},0,fg:get(t.k)[1],w.pair(b))end
end
end
end
end
local f9=zCc(2563);
local oM=zCc(3909);
local BB={care={'1e1','1e1'},clean={'03+','03+'},safe={'1e2','1e2'},road={'1e3','1e3'}}
local xt=zCc(7220);
local og zZz.og6=og;
as.great=zCc(3910)
qO=zCc(5128)
local fh=zCc(2564);
a.on('night',function()local o=a.st.civ
local c=W()if not o or c.dead then return end
local Y,d8=a.st.day,o.camp
if d8 then
if Y>=d8.deb and not d8.done and c.town==d8.c then d8.done=true;am.push('debate',{c=d8.c})end
if Y>=d8.day then GR(o,d8)end
end
local u=o.plan
if u and Y>=u.d then o.plan=nil;Gj(o,c,u)end
end)a.on('week',zCc(2565))a.on('year',zCc(7221))a.on('begin',zCc(3884))local lx=as.city
as.city=zCc(3587)
s.dealsMore[#s.dealsMore+1]={{'1El','1El'},'hall',function()local c=a.st.hero;return c.mayor==c.town or w.has(E.town(),'office')end}s.dealsMore[#s.dealsMore+1]={{'1b-','1b-'},'great'}
s.spotMore[#s.spotMore+1]=zCc(5421)
local Dy=zCc(7222);
as.tbuy=zCc(5655)

Sim.coldEnv[2340]=function()return E,L,N,Q,a,am,be,bw,cm,eS,fg,hV,hu,kj,pI end
Sim.coldEnv[2596]=function()return CV,DT,E,EG,Er,J,N,U,W,Z,_,a,aH,aM,af,am,be,cd,eC,eL,eR,eS,f9,fh,gE,hV,hi,jE,kj,nw,pS,vA,w,xB,xe,zW end
Sim.coldEnv[3108]=function()return Aw,L,N,V,af,eS,iU,w end
Sim.coldEnv[3364]=function()return E,_,a,d,iU end
Sim.coldEnv[3620]=function()return E,Gf,L,N,Q,U,V,W,Z,a,aH,aM,aO,bw,cd,d,eC,eR,fg,hk,iU,kj,lx,mr,pS,s,w,wB,yC,zq,zZz end
Sim.coldEnv[3876]=function()return AH,Ap,Dn,E,J,L,N,Q,W,a,aM,aY,am,as,bw,cd,d,dd,eC,eL,eR,eS,fg,g8,gE,gp,hk,iP,iq,mt,nn,nw,oM,oo,s,s4,vA,w,xB,xt,zZz end
Sim.coldEnv[4132]=function()return CA,E,GT,J,N,Q,U,V,W,_,a,as,be,bw,d,eR,eS,fk,g8,gp,hk,nn,pI,pO,s,ua,w,zZz end
Sim.coldEnv[4388]=function()return a,mo end
Sim.coldEnv[4644]=function()return AS,Ap,E,L,N,V,W,a,af,cd,d,eR,eS,gp,hk,iU,iq,jf,kj,mo,nn,qX,s,s0,tF,w,wB,wu,zq,zZz end
Sim.coldEnv[5156]=function()return AH,AN,B1,Bp,E,L,N,Q,V,W,a,aH,aM,aO,af,bc,be,cd,d,eC,eR,fg,g8,hJ,ix,kR,pI,w end
Sim.coldEnv[5412]=function()return Bt,E,N,Q,W,a,cm,d,eC,eR,eS,pI,s,w end
Sim.coldEnv[5668]=function()return Av,Dy,E,J,U,W,a,be,bw,cm,d,eR,fg,hV,s,w,xe end
Sim.coldEnv[7204]=function()return BB,E,J,L,N,Q,U,V,W,Z,a,aH,af,am,be,bw,cd,cm,d,dd,eC,eR,fg,g8,gp,hV,iP,iU,jE,jf,kj,mo,mr,nw,qX,s,s0,s4,tF,ua,w,wu,zW end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,s,E,w,J,af,am,T=a.L,a.U,a.Hero,a.Town,a.W,a.K,a.Scene,a.A
local as,V,L,N,ag=s.screens,a.clamp,math.min,math.max,a.F
local eN={}a.Law=eN
local dO,rF,Q=336,99999,40
local cp=a.Story and a.Story.sums or function(n)return n end
local function G(g)if type(g)~='table'then return g end return d(g[1],g[2])end
local aH=a.data(1162,0,26,"|resist:01|arson:02|murder:03|felony:04|armed:05|raid:06|raid_try:07|robbery:08|robbery_try:09|banditry:0A|extortion:0B|threats:0C|burglary:0D|illegal:0E|bribe_try:0F|bribe:0G|graft:0H|desertion:0I|carry:0J|keep:0K|confess:0L|tip:0M|theft:0N|escape:0O|treasury:0P|debt:0Q")local mm=a.data(1188,20,24,"|first:0L|back:0M|eve:0N|acts:0O")local rA=a.data(1212,6,14,"|fine:07|soft:08|hard:09|calm:0A|sweat:0B|obj:0C|plead:0D|judge:0E")eN.CASES=rA
local function W()return a.st.hero end
local p=E.q
local dn=zCc(4404);
local function qt()return J.natOf(E.town())end
local pX=zCc(4405);
E.CAUSE.verdict={'1kU','1kU'}local aO=zCc(7223);
local fk=zCc(7224);
local aY=zCc(7225);
eN.code=zCc(4406);
local ei=zCc(4410);
eN.span=ei
local uD=zCc(4411);
local lw=zCc(7226);
local us=zCc(7227);
eN.open=zCc(7228);
local Ay=zCc(4407);
eN.risk=zCc(4408);
eN.crime=zCc(7229);
function eN.case(a9)local b8=a.st and a.st.law
if b8 then for C,o in ipairs(b8.cs)do if o.nat==a9 then return o end end end
end
eN.wanted=zCc(4112);
local zE=zCc(7230);
local ww=zCc(7231);
local Fp=zCc(7232);
local fb=zCc(7233);
local yi=zCc(7234);
local bi=zCc(7235);
local iL=zCc(7236);
eN.jail=zCc(7237);
local dR=zCc(7238);
local wm=zCc(7239);
local yI=zCc(7240);
local v9=zCc(7241);
local wg=zCc(7242);
local yH=zCc(7243);
local Ca=zCc(7244);
local Ci=zCc(7245);
local sZ=zCc(7246);
local rj=zCc(7247);
local DF=zCc(7248);
local vL={'resp',{'1lE','1lE'},'guard',{'1lF','1lF'},'days',{'1lG','1lG'}}
local dP=zCc(7249);
local function pG(a3)return setmetatable({},{__index=function(C,j)local u=a.st.scenes and a.st.scenes[1]return u and a3(u.a)[j]end})end
am.def('jail',{t=function(i)return G(mm:get(i.k).t)end,x=function(i)return G(mm:get(i.k).x)end,
o=pG(zCc(7250))})am.def('lawday',{t={'1lH','1lH'},
x=zCc(7251),o=pG(zCc(7252))})local cn=zCc(7253);
am.def('lawsaid',{t={'1lW','1lW'},x=zCc(7254),
o={{{'1lY','1lY'},cn},{{'1lZ','1lZ'},function(i)return cn(i,true)end}}})local xN=zCc(7255);
local ez=a.Day.one
a.Day.one=function()if W().jail then xN()else ez()end end
local aF=T.can
T.can=function(i,j,h)if W().jail then return d(-7140),'other'end
return aF(i,j,h)end
local ac=s.home
s.home=function(ah,cw)local c=a.st and a.st.hero
if c and c.jail and not c.dead and(not ah or ah=='town'or ah=='place'or ah=='map'or ah=='deals')then ah='prison'end
ac(ah,cw)end
local lT=zCc(7256);
a.on('night',function()local q=a.st
local c,b8,Y=q.hero,q.law,q.day
if not c or c.dead or not b8 then return end
local B=c.jail
if not B then
for j=#b8.cs,1,-1 do if not c.jail then DF(b8,j)end end
return
end
if B.kill then
local u=q.scenes and q.scenes[1]
if Y>=B.kill-1 and not B.eve then B.eve=1;am.push('jail',{k='eve'})end
if Y>=B.kill and not(u and u.a.k=='eve')then
B.kill=nil
if a.rnd(100)>8 then c.health,c.hurt=0,{verdict=1000}return end
B.kind='life'aO({'1lc','1lc'})
end
end
if B.served%84==0 and B.served>0 and B.kind~='death'and a.rnd(28)==1 then
if B.kind=='life'then dR(B,20*dO,{'1ld','1ld'})elseif(B.kills or 0)>0 then dR(B,N(1,B.left*4//5),{'1le','1le'})
else dR(B,B.left<dO and 1 or B.left*3//5,{'1lf','1lf'})end
end
B.served=B.served+1
if not B.kind then B.left=B.left-1 end
local i,k,b=B.act,B.served,E.town()
if i==1 then E.fx({mood=3});if k%3==0 then B.guard=L(100,B.guard+1)end
elseif i==2 then
if b.gov>=Q then a.pay({b.id,'gov'},'hero',Q,'prison')end
B.guard=L(100,B.guard+1)if k%4==0 then c.skill=L(100,c.skill+1)end
elseif i==3 then E.fx({mood=2});if k%3==0 then b8.lore=L(100,b8.lore+1)end
elseif i==4 then E.fx({mood=1,health=1})elseif i==5 then B.resp=L(100,B.resp+1);if k%2==0 then B.guard=N(0,B.guard-1)end
else
B.dig=L(100,B.dig+5+p(1))if a.rnd(100)<=(B.guard<35 and 5 or 3)then
local ab=N(20,L(B.total,9000)//10)if not B.kind then B.left,B.total=B.left+ab,B.total+ab end
B.dig,B.guard,B.act=0,N(0,B.guard-25),1
aO({'1lg','1lg'},ei(ab))end
end
if B.resp<12 and a.rnd(12)==1 then
c.health=N(8,c.health-6)E.fx({mood=-6})a.news({'1lh','1lh'},0)
end
if not B.kind and B.left<=0 then
c.jail=nil
if B.from then
a.pay(b.gov>=8*Q and{b.id,'gov'}or'world','hero',8*Q,'prison')aO({'1li','1li'},w.pair(b),a.money(8*Q))
else aO({'1lj','1lj'})end
elseif Y>=B.next and(B.kind or B.left>2)and am.waiting()==0 then
local ld,fq=B.told or 0,{}if ld==(1<<mm.n)-1 then ld=0 end
for j=1,mm.n do if ld>>(j-1)&1==0 then fq[#fq+1]=j end end
local j=fq[a.rnd(#fq)]if am.push('jail',{k=j})then B.told,B.next=ld|1<<(j-1),Y+7+a.rnd(6)+L(B.total,9000)//60 end
end
end)local bQ=zCc(7257);
local hT=zCc(7258);
as.law=zCc(4409)
as.lawcode=zCc(4412)
as.plea=zCc(4644)
as.breakout=zCc(3364)
as.prison=zCc(4866)
s.dealsMore[#s.dealsMore+1]={{'1m7','1m7'},'law'}s.spotMore[#s.spotMore+1]=zCc(5422)

Sim.coldEnv[3365]=function()return W,d,sZ end
Sim.coldEnv[4133]=function()return eN end
Sim.coldEnv[4389]=function()return Ay,E,G,J,L,N,V,W,a,as,d,dO,dn,eN,ei,hT,p,pX,qt,s,uD,w end
Sim.coldEnv[4645]=function()return Ca,Ci,W,a,aY,bQ,bi,d,ei,fb,lw,v9,wg,wm,yH,yI end
Sim.coldEnv[4901]=function()return E,G,L,W,bi,cp,d,dO,dn,lT,mm,s,w,yH end
Sim.coldEnv[5413]=function()return G,L,N,Q,W,a,cp,d,fk,rA,s,w end
Sim.coldEnv[7205]=function()return Ay,E,Fp,G,J,L,N,Q,V,W,a,aH,aO,aY,ac,af,ag,am,d,dO,dP,dR,dn,eN,ei,fb,fk,iL,lw,mm,p,pX,qt,rF,rj,s,uD,us,v9,vL,w,wg,wm,ww,xN,yI,yi,zE end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,af,J,w,E,T,s=a.L,a.K,a.W,a.Town,a.Hero,a.A,a.U
local V,L,N,a6=a.clamp,math.min,math.max,a.hash
local a1={}a.Towns=a1
E.CAUSE.ruin={'1nD','1nD'}local cR=a.data(1226,0,12,"|res:01|left:02|sick:03|folk:04|find:05|caught:06|night:07|raze:08|revive:09|gone:0A|back:0B|theft:0C")local function Z(b)local q=a.st
q.tl=q.tl or{}local l=q.tl[b.id]if not l then l={};q.tl[b.id]=l end
return l
end
local hA=zCc(7259);
local function iU(b)return a.Civic and a.Civic.scales and a.Civic.scales(b)end
local gQ=zCc(3358);
local mn={mine='m',sawmill='w',fishery='f'}function a1.dry(b,z)local I=mn[z];return I and gQ(b,I)<=0 end
a1.left=zCc(5423);
local Cq=w.build
function w.build(b,M,...)
local f=af.list[M]if f and mn[f.id]and a.st and a.st.tl and a1.dry(b,f.id)then return end
local ib=select(2,...)if ib~=2 and not a1.allow and a1.gone(b)then return end
return Cq(b,M,...)end
local b4=zCc(7260);
local CX=zCc(7261);
local F4=zCc(7262);
a1.outbreak=zCc(7263);
function a1.sick(b)local l=a.st.tl and a.st.tl[b.id];return l and l.sick and l.sk or nil end
local function F3(b,l,c)if not l.sick then return end
l.sick=l.sick-1
if l.sick<=0 then l.sick=nil;return end
if c and c.town==b.id and not c.ill and not c.dead and not c.jail and a.rnd(100)<=V(16-c.health//10,3,14)then
c.ill={sev=2,days=0,len=10}a.news({'1oA','1oA'},b.id,cR:get('sick')[l.sk][1])
if a.Body then a.Body.stop=a.T(cR:get('sick')[l.sk][1])end
end
end
function a1.tax(b)local X=a.st.civ and a.st.civ.of
if X and X.c==b.id and X.tax then return X.tax end
return b.tax or 10
end
function w.pull(b)return V(100-(a1.tax(b)-10)*8,40,140)end
function a1.lean(b)
local u=a.Civic and a.Civic.econ and a.Civic.econ(b)return u==4 and 2 or u==3 and 1 or 0
end
local Gq=zCc(7264);
local CK=zCc(2566);
local oo=zCc(7265);
local function jo(o)return o.prod+o.trade==0 end
local function Du(b,l)local o=w.scan(b)if not l.gone and jo(o)and o.res<=3 and#b.plots>0 and(o.shut+o.ruins)>0 then
l.gone,l.razed=a.year(),nil
local i,e=a6(a.st.seed,b.id,8811)%6+1,a6(a.st.seed,b.id,8812)%6+1
l.who=o.res>0 and(i==e and tostring(i)or i..','..e)or(a6(a.st.seed,b.id,8813)%2==0 and'5'or nil)hA(cR:get('gone'),b,w.pair(b))if b4(b)then a.Echo.push('tl_empty',{})end
elseif l.gone and not(jo(o)and o.res<=3)then
l.gone,l.who,l.razed=nil,nil,nil
hA(cR:get('back'),b,w.pair(b))end
end
function a1.gone(b)local l=a.st and a.st.tl and a.st.tl[b.id];return l and l.gone end
local D2=w.leave
w.leave=zCc(3885);
local Dv=zCc(7425);
local hS,sr={},nil
local function w0()hS,sr={},nil end
a.on('begin',w0);a.on('clear',w0)
function a1.capital(b)if sr~=a.st then hS,sr={},a.st end
local a9=b.nat or 1
local o=hS[a9]if o==nil then
o=false
for C,h in ipairs(a.st.towns)do if h.cap and(h.nat or 1)==a9 then o=h end end
hS[a9]=o
end
return o or nil
end
function a1.people(b)local l=Z(b)
if not l.np or l.npy~=a.year()then
local k,a9=0,b.nat or 1
for C,h in ipairs(a.st.towns)do if(h.nat or 1)==a9 then k=k+w.pop(h)end end
l.np,l.npy=k,a.year()end
return l.np
end
function a1.market(b)local l=Z(b)local A=a.st.day//28
if l.mm==A then return l.mr,l.mk and a.st.towns[l.mk],l.mkm,l.mrl end
local bE,ar,nS,px=w.pop(b),nil,0,false
for C,bs in ipairs(J.roadsOf(b.id))do
local D=a.st.towns[bs[1]==b.id and bs[2]or bs[1]]local cr=w.pop(D)if cr>bE and(not ar or cr*100//(bs[3]+20)>w.pop(ar)*100//(nS+20))then ar,nS,px=D,bs[3],bs[4]==1 end
end
local c0
if not ar then
c0=#J.roadsOf(b.id)==0 and 40 or(w.rail(b)or b.cap)and 100 or 94
elseif px then c0=96
else
c0=V(92-nS//4+(a.year()>=1928 and 4 or 0),50,92)local gJ=a.month()if gJ==3 or gJ==4 then c0=c0-15 end
end
l.mm,l.mr,l.mk,l.mkm,l.mrl=A,c0,ar and ar.id or nil,nS,px
return c0,ar,nS,px
end
local jM,pb={},nil zZz.jM0=jM;
a.on('begin',function()zZz.jM0,pb={},nil end);a.on('clear',function()zZz.jM0,pb={},nil end)local function uU(z)local q=a.st
if pb~=q then zZz.jM0,pb={},q end
local c=q and q.hero
local X=q and q.civ and q.civ.of
return c and(c.town==z or X and X.c==z)end
local t5=a.pay
function a.pay(aW,at,K,aL)t5(aW,at,K,aL)if not a.st then return end
for fr=1,2 do
local i=fr==1 and aW or at
if type(i)=='table'and i[2]=='gov'and uU(i[1])then
local l=zZz.jM0[i[1]]if not l then l={};zZz.jM0[i[1]]=l end
do
local lN=l.lg
if not lN then lN={};l.lg=lN end
local I=(fr==1 and'-'or'+')..aL
local o=(lN[I..'_c']or 0)+K
lN[I]=(lN[I]or 0)+o//100
lN[I..'_c']=o%100
end
end
end
end
local GW=w.week
function w.week(b,dI)if not dI then
if uU(b.id)then local l=zZz.jM0[b.id]or{};zZz.jM0[b.id]=l;l.lw,l.lg=l.lg,{}else zZz.jM0[b.id]=nil end
end
return GW(b,dI)end
local BZ=a.data(1238,0,14,"|project:01|tax:02|wages:03|upkeep:04|state:05|subsidy:06|remit:07|services:08|land:09|fine:0A|build:0B|repair:0C|loan:0D|rules:0E")
a1.ledger=zCc(3588);
a.on('week',function()local q=a.st
if not q or not q.towns then return end
local c=q.hero
for C,b in ipairs(q.towns)do
local l=Z(b)F3(b,l,c)
Du(b,l)end
local b=q.towns[c and c.town or 0]if b then CK(b,c)end
end)a.on('year',zCc(7426))local function zt(b)local A=a.month()local m6=a.winter()and 125 or(A>=8 and A<=10)and 85 or 100
local l=a.st.tl and a.st.tl[b.id]if l and l.sick then m6=m6+20 end
return m6
end
for C,z in ipairs{'buy_food','meal'}do
local i=T.by[z]if i then
local aI=i.cost
i.cost=function(b,j)local o=type(aI)=='function'and aI(b,j)or aI;return o*zt(b or E.town())//100 end
end
end
local sM=zCc(5424);
local mE=zCc(7427);
local function aD(z,ah,el)el.id,el.cat,el.name=z,'ruin',ah
el.mins,el.cost,el.tire=el.mins or 0,0,el.tire or 0
el.from,el.to=el.from or 0,el.to or a.DAY+1
T.by[z]=el
return el
end
local cM=zCc(7428);
aD('ruin_look',{'1oT','1oT'},{mins=120,tire=15,from=60,to=780,
test=zCc(5444),run=zCc(7429)})aD('ruin_sleep',{'1oW','1oW'},{
test=zCc(5445),run=zCc(7430)})aD('ruin_folk',{'1oY','1oY'},{mins=90,from=180,to=780,
test=zCc(7431),run=zCc(7432)})
local oB=zCc(5446);
local cI=zCc(3589);
local lx=s.screens.city
s.screens.city=zCc(3590)
s.spotMore[#s.spotMore+1]=zCc(5425)
local mq=a.data(1252,0,8,"|why:01|w:02|s:03|c:04|h:05|f:06|t:07|n:08")local ox=zCc(3886);
local yb=zCc(3112);
a.on('begin',yb)s.journalTabs=s.journalTabs or{}s.journalTabs[#s.journalTabs+1]={{'1p9','1p9'},zCc(3113)}
Sim.coldEnv[2598]=function()return L,N,a,cR,iU end
Sim.coldEnv[3110]=function()return J,a,a6,cR,mq,ox,w,yb end
Sim.coldEnv[3366]=function()return Z,a,a6 end
Sim.coldEnv[3622]=function()return BZ,E,T,a,a1,cI,cR,d,lx,mn,oB,uU,w,zt,zZz end
Sim.coldEnv[3878]=function()return D2,J,a,a1,jo,oo,w end
Sim.coldEnv[5414]=function()return N,T,a,a1,cR,d,gQ,mn,oB,s,sM,w end
Sim.coldEnv[7206]=function()return N,V,Z,a,a1,a6,b4,cR,gQ,hA,iU,w end
Sim.coldEnv[7462]=function()return CX,Dv,E,F4,Gq,J,L,N,V,Z,a,a1,a6,af,cM,cR,d,gQ,hA,iU,mE,w end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,s,E,w,J,am=a.L,a.U,a.Hero,a.Town,a.W,a.Scene
local G,ag,V,N,L,ai=a.T,a.F,a.clamp,math.max,math.min,a.rnd
local Q=a.Story and a.Story.RATE or 40
local as=s.screens
local function W()return a.st.hero end
local function dC(k)return ai(100)<=k end
local p=E.q
local ak=a.data(1260,0,30,"|rank:01|part:02|med:03|ends:04|maim:05|kind:06|foe:07|style:08|inst:09|songk:0A|names:0B|ta:0C|tb:0D|hall:0E|good:0F|bad:0G|maimed:0H|pension_first:0I|army_call:0J|draft:0K|patrol:0L|ring_fix:0M|bd_fight:0N|bd_fan:0O|bd_crit:0P|bd_lost:0Q|bd_radio:0R|bd_twin:0S|bd_offer:0T|bd_yard:0U")local function cJ()local q=a.st
local A=q.mil
if not A then A={dr=0,rw=0,rl=0,rr={0,0,0},rlast=-9,rch={},rwon=0};q.mil=A end
return A
end
local function ob()local q=a.st
local A=q and q.mil
local x=A and A.f
return x and x.war and q.hero and not q.hero.dead and x or nil
end
local function bw(z,k)a.Self.fame(z,k)end
local cE=zCc(7433);
local bR=zCc(7434);
local d3=zCc(7435);
local e1=zCc(7436);
local hV=zCc(7437);
local mC=zCc(4880);
local hK=zCc(7438);
local fk=zCc(7439);
local aY=zCc(4881);
local function t1(t,h,m,i,e)local o=i*2//3
t:polyline({h-i,m,h-o,m-e,h+o,m-e,h+i,m,h+o,m+e,h-o,m+e,h-i,m})end
local nO=zCc(7440);
local ov=zCc(7441);
local an=zCc(7442);
local jN={}a.Maim=jN
local c4=a.BodyParts
local aH={arm={'arms',2},leg={'legs',2},lame={'legs',1},blind={'eyes',3},deaf={'ears',2}}
local Ae=zCc(7443);
local ck=zCc(5447);
jN.has=ck
function jN.any()return c4.marked(W())end
function jN.unfit(bJ)local c=W()if bJ<3 then local aj=c4.able(c,'see');if aj then return aj end end
if bJ==1 then local aj=c4.able(c,'heavy');if aj then return aj end end
end
local aM
jN.give=zCc(7444);
local iJ=zCc(7445);
local t_=E.unfit
function E.unfit(bJ,b,bn)return jN.unfit(bJ)or t_(bJ,b,bn)end
E.CAUSE.war={'1sR','1sR'}local B6=zCc(7446);
local rU={420,560,900,1400,1900}local function gm(l)return ak:get('rank')[l]end
local function jH()
local q,A=a.st,cJ()local a0=a.Press and a.Press.active('war',q.hero.town)if not a0 then return end
local r=A.w
if not r or r.at~=a0.at or r.d0~=a0.left+q.day//7 then
local f4=q.nn or 1
local i=J.natOf(q.towns[a0.at]or E.town())r={at=a0.at,d0=a0.left+q.day//7,a=i,b=f4>1 and(i+a.hash(q.seed,a0.at,q.day,89)%(f4-1))%f4+1 or 0,tilt=0}
A.w=r
end
return r
end
local function sb(a9)local r=jH()return r and(r.b==0 or r.a==a9 or r.b==a9)and r or nil
end
local sW=zCc(7447);
local function g6()cJ().f=nil;W().army=nil end
local gD=zCc(7448);
local Dr=zCc(7449);
local Ch=zCc(7450);
local ac=zCc(7451);
local CQ=zCc(7452);
local C6=zCc(7453);
local GF=zCc(7454);
as.front=zCc(3855)
local qw=s.go
function s.go(ah,cw)if ob()and ah~='front'and ah~='scene'and ah~='menu'and not s.bare[ah]then
local av=s.stack[#s.stack]
if av and av[1]=='front'then return end
ah,cw='front',nil
end
return qw(ah,cw)end
local EN=a.Day.live
function a.Day.live(k,jC)local x=ob()if not x then
EN(k,jC)if ob()then s.home('front')end
return
end
local q,c=a.st,a.st.hero
local CM=q.day
for C=1,k do
if q.day>=x.at or x.over or c.dead then break end
c.food,c.ill=100,nil
if c.health<45 then c.health=45 end
E.night('ward')end
if c.dead then a.forget();s.home('dead');return end
a.save()a.note(ag(d(-7644),q.day-CM))
end
local pk={{'sport dance',70,100,5,5,7},{'sport dance drink',50,80,8,5,3},{'drink',130,300,6,5,5}}local xy=zCc(4882);
local yZ=zCc(4883);
local zi=zCc(4884);
local Fz=zCc(4885);
local xc=zCc(7455);
local xh={}as.ring=zCc(4886)
local b5,bD,gz=1,nil,nil zZz.b50=b5;zZz.bD1=bD;zZz.gz2=gz;
local function kH()return a.st.band end
local lM=zCc(7456);
local bV=zCc(7457);
local y5=zCc(7458);
local bQ=zCc(7459);
local ar=zCc(7460);
local DA=zCc(7461);
local wP=zCc(7462);
local Fc=zCc(7463);
local t8=zCc(7464);
local Fs=zCc(7465);
local pK=zCc(7466);
local Fr=zCc(7467);
local nd=zCc(7468);
local m7=zCc(7469);
local br=zCc(7470);
local cb=zCc(3329);
local Gk=zCc(7471);
as.band=zCc(3330)
local u8={'bd_fight:g','bd_fan','bd_crit','bd_lost','bd_radio:r','bd_twin:b','bd_offer:gb','bd_yard'}local bc=zCc(7472);
local aO=zCc(7473);
local BH={go=function()return sW(true)end,quit=function()g6();cJ().mil=nil end,
hide=zCc(7474),run=zCc(7475),
fixtake=zCc(7476),fixno=function()return not dC(33-p(6)*5)end,fixwin=zCc(7477),radio=zCc(7478),letgo=zCc(7479),}local B9=zCc(7480);
local function fC(j)return{function(i)return aO(bc(i).o[j][1],i)end,function(i)return B9(i,j)end,can=function(i)
local D=bc(i).o[j]if D[2]and D[2].cash and W().cash<-D[2].cash*Q then return d(-226)end
if D.sp=='run'and(a.st.nn or 1)<2 then return d(-7760)end
end}end
local lm={fC(1),fC(2),fC(3)}local function el(z,k)am.def(z,{t=function(i)return G(bc(i).t)end,x=function(i)return aO(bc(i).x,i)end,o={table.unpack(lm,1,k)}})end
el('draft',3);el('army1',1);el('army2',2);el('army3',3)
aM=zCc(7481)
local GX=zCc(7482);
a.on('week',zCc(2567))a.on('begin',zCc(3887))s.dealsMore[#s.dealsMore+1]={{'1t1','1t1'},'front',function()return a.st.mil and a.st.mil.f~=nil end}
s.dealsMore[#s.dealsMore+1]={{'1tn','1tn'},'ring'}s.dealsMore[#s.dealsMore+1]={{'1uZ','1uZ'},'band'}s.spotMore[#s.spotMore+1]=zCc(5426)
a.Army={front=ob,war=sb}
Sim.coldEnv[2599]=function()return E,GX,J,L,N,Q,a,aM,ai,am,bR,cE,cJ,ck,e1,g6,hV,jH,jN,rU,sb,w end
Sim.coldEnv[3367]=function()return DA,E,Fc,Fr,Fs,G,Gk,J,N,Q,W,a,ag,ak,bQ,br,cE,cb,d,kH,m7,mC,nd,ov,pK,s,t1,t8,w,wP,y5,zZz end
Sim.coldEnv[3879]=function()return C6,CQ,Ch,E,G,GF,W,a,ac,ag,ak,cJ,d,fk,gm,hK,mC,p,rU,s,w,zZz end
Sim.coldEnv[4903]=function()return E,Fz,G,L,N,Q,W,a,aY,ak,c4,cJ,d,mC,p,pk,s,w,xc,xh,xy,yZ,zi end
Sim.coldEnv[5415]=function()return B6,G,J,W,a,aH,ak,c4,cJ,ck,d,kH,rU,s,sW,sb,w,y5,zZz end
Sim.coldEnv[7463]=function()return Ae,BH,Dr,E,G,J,L,N,Q,V,W,a,aH,aM,aO,ag,ai,ak,am,an,ar,bQ,bR,bV,bc,br,bw,c4,cE,cJ,ck,d,d3,dC,e1,fk,g6,gD,gm,hK,hV,iJ,jH,jN,kH,lM,mC,nO,ob,ov,p,pk,s,sW,t1,u8,w,wP,xy,yZ,zi end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,w,E,s,T=a.L,a.Town,a.Hero,a.U,a.A
local V,N,a6=a.clamp,math.max,a.hash
local a7={}a.Rules=a7
local eC={{'drink',1900,0,1,0,1,-4,-3,-4,0,0,-10},{'smoke',1920,0,1,1,0,-1,-2,-3,0,-10,0},{'dry',1910,1950,1,0,-2,-10,-6,-8,0,0,30},
{'curfew',1900,0,0,0,2,-4,-5,-5,0,0,-40},{'sunday',1900,0,0,0,0,-3,1,2,0,0,0},{'vacc',1900,0,1,0,0,0,-2,-3,200,-50,0},{'lamps',1900,0,0,0,1,1,2,2,300,0,-25},{'meals',1920,0,1,0,0,0,3,3,400,0,0},{'casino',1900,0,0,0,-1,5,-1,-2,-150,0,20},{'vendors',1900,0,0,-1,0,3,1,2,0,0,5},
{'dogs',1900,0,0,1,0,0,0,-1,50,-5,0},{'quiet',1900,0,0,0,0,-2,1,1,0,0,0},}local hn={}for f,u in ipairs(eC)do hn[u[1]]=f end
local cR=a.data(1290,0,12,"|drink:01|smoke:02|dry:03|curfew:04|sunday:05|vacc:06|lamps:07|meals:08|casino:09|vendors:0A|dogs:0B|quiet:0C")local function bv(b,z)return b.rul and b.rul[z]end
local gE=zCc(7483);
function a7.on(b,z)return bv(b,z)~=nil end
function a7.scales(b,v)if not b.rul then return end
for z in pairs(b.rul)do
local u=eC[hn[z]]
if u then v.care,v.clean,v.safe=v.care+u[4],v.clean+u[5],v.safe+u[6]end
end
end
local AP={trade=7,sick=11,crime=12}function a7.pct(b,bK)local k,mF=100,AP[bK]if bK=='trade'and b.projects then k=k+a.Civic.localBonus(b,'econ')end
if not b.rul then return k end
for z in pairs(b.rul)do local u=eC[hn[z]];if u then k=k+u[mF]end end
return N(10,k)end
local Af=a.Towns.trade
a.Towns.trade=function(b)return a7.pct(b,'trade')*(Af and Af(b)or 100)//100 end
local pD=T.can
function T.can(i,j,h)if i.tag=='drink'and a.st and a.st.hero and bv(E.town(),'dry')then return d(-7830),'other'end
return pD(i,j,h)end
local so=zCc(7484);
local j5=zCc(7485);
a.on('week',zCc(2568))a.on('year',zCc(7486))local c_=zCc(3591);
s.screens.rules=zCc(4893)
local tZ=s.screens.office
s.screens.office=zCc(4619)
local lx=s.screens.city
s.screens.city=zCc(3592)

Sim.coldEnv[2600]=function()return N,a,eC,hn,w end
Sim.coldEnv[3624]=function()return E,a,bv,cR,c_,d,eC,lx end
Sim.coldEnv[4648]=function()return a,d,s,tZ end
Sim.coldEnv[4904]=function()return V,a,bv,cR,d,eC,gE,j5,so,w end
Sim.coldEnv[7464]=function()return a,a6,bv,cR,eC,gE,j5,so,w end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,J,w,E,T,s,O,a6,V=a.L,a.W,a.Town,a.Hero,a.A,a.U,a.Map,a.hash,a.clamp
local as,L,N=s.screens,math.min,math.max
local Q=a.Story and a.Story.RATE or 40
local a7={}a.Road=a7
local g2,b5=nil,1 zZz.g20=g2;zZz.b51=b5;
E.CAUSE.road={'1we','1we'}
local G=zCc(5667);
local cp=zCc(7487);
local function aO(n)a.note(n);return false end
local function bv()local q=a.st
if zZz.g20 and zZz.g20.st~=q then zZz.g20=nil end
local c=q and q.hero
if not c or c.dead then return end
if q.way and(c.jail or c.army)then q.way=nil end
return zZz.g20 or q.way
end
local fk=zCc(7488);
a7.wheels=zCc(5676);
local hD=a7.wheels
local uQ=zCc(7489);
local kr=zCc(7490);
local vm=a.data(1302,18,18,nil)local Bq={{'1yI','1yI'},{'1yJ','1yJ'},{'1yK','1yK'},{'1yL','1yL'},{'1yM','1yM'}}
local dP=zCc(7491);
local Go=zCc(7492);
local function g7(r)return a.st.roads[r.r]end
local function dv(r)return g7(r)[5][r.i]end
local eI=zCc(7493);
local om=zCc(7494);
local bi=zCc(7495);
local zv=zCc(7496);
local vY={per=0,add=0,fare=0,tire=0}local sa=zCc(7497);
local qm=zCc(7498);
local vW={{'1yP','1yP'},{'1qk','1qk'},{'1yQ','1yQ'},{'1qe','1qe'},{'1yR','1yR'}}local vI,u5,A1={100,110,115,130,120},{0,4,6,8,11},{140,230,270,290,380}
local iZ=zCc(7499);
local B5=zCc(7500);
local jy=zCc(7501);
local hu=zCc(7502);
local jE=zCc(7503);
a7.start=zCc(7504);
local Ah=zCc(7505);
a7.stop=zCc(7506);
a7.go=zCc(7507);
local zD=zCc(7508);
local pw=zCc(7509);
a7.answer=zCc(7510);
a7.rest=zCc(7511);
a7.night=zCc(7512);
a7.service=zCc(7513);
a7.onward=zCc(7681);
local pj={} zZz.pj2=pj;a.on('begin',function()zZz.pj2={}end);a.on('clear',function()zZz.pj2={}end)local c0=zCc(5668);
local x0=zCc(7682);
local mu={{'bus','depot',{'1z8','1z8'},'bus',{'1z9','1z9'}},
{'train','station',{'1zA','1zA'},'train',{'1zB','1zB'}},{'ship','port',{'1zC','1zC'},'sea',{'1zD','1zD'}},{'air',nil,{'1zE','1zE'},'plane',{'1zF','1zF'}}}
local re=zCc(5669);
a7.ticket=re
local FT=zCc(7683);
local uJ=zCc(7684);
a7.travel=zCc(7685);
a7.buy=zCc(7686);
local gI=zCc(5678);
a7.lift=zCc(7687);
local Di=zCc(7688);
local dZ=zCc(7689);
a7.tick=zCc(7690);
local is=zCc(7691);
local qD=zCc(7692);
local cI=zCc(7693);
local BC={{'1zN','1zN'},{'1zO','1zO'},{'1zP','1zP'},{'1zQ','1zQ'},
{'1zR','1zR'},{'1zS','1zS'},{'1zT','1zT'},
{'1zU','1zU'},{'1zV','1zV'},{'1zW','1zW'}}
local ic=zCc(7694);
as.way=zCc(5683)
as.roadrules=zCc(4887)
as.trip=zCc(5677)
as.tickets=zCc(5670)
local ac=s.home
function s.home(ah,cw)if bv()and not s.bare[ah or'town']then ah,cw='way',nil end
return ac(ah,cw)end
local cA=a.Day.live
function a.Day.live(k,jC)if zZz.g20 then if zZz.g20.st==a.st then return dZ()end zZz.g20=nil end
if bv()then return a7.night()end
return cA(k,jC)end
a.on('begin',zCc(3888))
Sim.coldEnv[3881]=function()return a,zZz end
Sim.coldEnv[4905]=function()return d end
Sim.coldEnv[5673]=function()return E,G,J,L,N,Q,V,a,a6,a7,aO,as,bv,c0,cp,d,gI,hD,ic,kr,mu,re,s,uQ,w,zZz end
Sim.coldEnv[7465]=function()return A1,Ah,E,G,Go,J,L,N,O,Q,T,V,a,a6,aO,bi,bv,cp,d,dP,dv,eI,fk,g7,hD,hu,iZ,jE,jy,kr,om,pw,qm,s,sa,u5,vI,vW,vY,vm,w,zD,zv,zZz end
Sim.coldEnv[7721]=function()return B5,BC,Bq,Di,E,FT,G,J,L,N,O,Q,V,a,a7,aO,bi,bv,c0,cI,cp,d,dZ,dv,g7,gI,hD,iZ,is,jE,jy,kr,mu,om,qD,qm,re,s,sa,uJ,uQ,vm,w,x0,zD,zZz end
end

end}
