return{function(...)
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,s,y,E,J,ag,aj,aa=a.L,a.U,a.Town,a.Hero,a.W,a.K,a.Scene,a.People
local au,X,M,N=s.screens,a.clamp,math.min,math.max
local R=a.Story and a.Story.RATE or 40
local U={}a.Civic=U
local DC={townhall=true,court=true,police=true}
E.CAUSE.doom={'1gh','1gh'}local iA=a.data(1190,0,31,"|debate:01|m1:02|m2:03|m3:04|m4:05|m5:06|m6:07|m7:08|m8:09|m9:0A|m10:0B|m11:0C|m12:0D|m13:0E|m14:0F|m15:0G|g1:0H|g2:0I|g3:0J|g4:0K|g5:0L|g6:0M|omen:0N|come:0O|doom:0P|gwo:0Q|gw1:0R|gw2:0S|gw3:0T|green:0U|hunt:0V")local aL=a.data(1221,7,7,nil)local fR=a.data(1228,0,17,"|rail:01|road:02|dam:03|light:04|mast:05|air:06|stat:07|park:08|star:09|bridge:0A|canal:0B|cathedral:0C|opera:0D|zoo:0E|metro:0F|tv:0G|crane:0H")local e6=a.data(1245,0,13,"|rich:01|poor:02|fair:03|mon:04|econ:05|shift:06|steal:07|way:08|bribe:09|stance:0A|alive:0B|new:0C|why:0D")local function S()return a.st.hero end
local function fm()local q=a.st
local o=q.civ
if not o then o={t={},hits={},gw={},trail={},next=q.day+90,st=2,dirt=0,honor=0};q.civ=o end
return o
end
U.civ=fm
local function ac(z)local o=fm();local n=o.t[z];if not n then n={};o.t[z]=n end;return n end
local bw=zCc(4619);
local bh=zCc(3911);
local function fn(c)local f=y.pop(c);return f<150 and 1 or f<600 and 2 or f<2000 and 3 or f<6000 and 4 or 5 end
local function li(c)return X((c.emp or 0)*35,2000,2000000)end
local bv=zCc(2339);
local iP=zCc(6960);
local hQ=zCc(6961);
local ba=zCc(6962);
local fU=zCc(6963);
local iJ=zCc(6964);
local oD=zCc(3912);
local gI=zCc(6965);
U.mayor=zCc(3386);
local oN=zCc(6966);
local cB=zCc(6967);
local nB={well={{'0KB','0KB'},clean=3,care=1},water={{'1mG','1mG'},clean=4,econ=6},clinic={{'00p','00p'},care=4,econ=6,build='clinic'},
patrol={{'1mH','1mH'},safe=4,econ=6},gift={{'1mI','1mI'},care=3,build='clinic'},coop={{'1mJ','1mJ'},econ=8,care=1,build='workshop'},}U.projectName=zCc(6968);
U.project=zCc(6969);
U.localBonus=zCc(6970);
local function jL(c,oq)local o=y.scan(c)local g4=a.st.day//7
if not oq and o.cvw==g4 then return o.cv end
local k,bL=o.n,N(o.res,1)local function cz(z)return(k[ag.by[z]]or 0)+(oq and nB[oq].build==z and 1 or 0)end
local function n(g)return a.hash(a.st.seed,c.id,g,3020)%3 end
local r,u=y.labour(c)
local Cl=r>0 and(r-u)*10//r or 0
local v={care=1+M(6,(cz('clinic')*3+cz('hospital')*40)*400//bL)+M(1,cz('pharmacy'))+M(1,cz('hospital'))+n(1)//2,clean=6+M(1,cz('bath'))+M(1,cz('park'))-M(3,o.prod*5//N(o.jobs,1))-(bL>3000 and 1 or 0)+n(2)-1,
safe=3+M(4,cz('police')*8*500//bL)+M(1,cz('fire'))+(bL<300 and 2 or 0)-Cl//2+n(3),road=3+(y.rail(c)and 2 or 0)+M(1,cz('depot'))+#c.cells//2+n(4)}local ga=a.Towns and a.Towns.lean(c)or 0
v.safe,v.care=v.safe-ga,v.care-ga//2
if a.Rules then a.Rules.scales(c,v)end
local hI=a.st.civ
if hI then
local Y=hI.of
if Y and Y.c==c.id then
for g,mQ in pairs(Y.b)do if v[g]then v[g]=v[g]+(mQ-100)//34 end end
for g,i in pairs(Y.acts or{})do if v[g]then v[g]=v[g]+i[1]end end
end
if hI.hits[c.id]then v.care,v.clean,v.safe=v.care-4,v.clean-4,v.safe-3 end
for B,t in ipairs(hI.gw)do if t.c==c.id and t.e and(t.q or 10)>=4 then local bQ=fR:get(t.k);if bQ[7]then v[bQ[7]]=v[bQ[7]]+bQ[8]end end end
end
if c.projects then
for B,g in ipairs({'care','clean','safe'})do v[g]=v[g]+U.localBonus(c,g)end
end
for g,w in pairs(v)do
local h_=c.service and(c.service[g]or 0)>g4 and 1 or 0
v[g]=X(w+h_+(oq and nB[oq][g]or 0),1,10)end
v.un=Cl
if not oq then o.cv,o.cvw=v,g4 end
return v
end
U.scales=jL
local function rq(c)local o=y.scan(c)local g4=a.st.day//7
if o.ecw==g4 then return o.ec end
if a.Towns and a.Towns.gone(c)then o.ec,o.ecw=4,g4;return 4 end
local r,u=y.labour(c)local l=44+(r>0 and u*16//r or 16)+(y.rail(c)and 4 or 0)+(o.res>=1500 and 4 or 0)+(a.st.seed+c.id*37+a.year()//2*13)%41-20
local hI=a.st.civ
if hI then
if hI.hits and hI.hits[c.id]then l=l-26 end
for B,t in ipairs(hI.gw or{})do if t.c==c.id and(t.q or 10)>=4 then l=l+(t.e and fR:get(t.k)[6]or 7)end end
end
if c.projects then l=l+U.localBonus(c,'econ')end
o.ec,o.ecw=l>=66 and 1 or l>=51 and 2 or l>=39 and 3 or 4,g4
return o.ec
end
U.econ=rq
local oP=y.wage
function y.wage(c,aM)local u=rq(c);return oP(c,aM)*(u==1 and 118 or u==3 and 88 or u==4 and 75 or 100)//100 end
local BZ=zCc(6971);
local function CA(c,v)
local k,l=c.wardBase or#c.cells,a.st.seed
if k<2 then return 0 end
local n=a.hash(l,c.id,981)%100<45 and 1 or 2+a.hash(l,c.id,982)%(k-1)local f=(n+a.hash(l,c.id,983)%(k-1))%k+1
return v==n and 1 or v==f and-1 or 0
end
function U.ward(c,v)if v==1 then return d(-7191)end
local n=CA(c,v)return a.T(e6:get(n>0 and'rich'or n<0 and'poor'or'fair')[(a.hash(a.st.seed,c.id,984)%6+v)%6+1])end
local Cz=zCc(3131);
U.wardInfo=Cz
au.wards=zCc(5636)
local jE=zCc(3647);
local function rg()local C=S().job
local g=C and y.at(a.st.towns[C.town],C.plot)return g and g.id=='townhall'and C or nil
end
local Ei=zCc(6972);
local CK=zCc(6973);
local gP
local aS=zCc(2340);
local kB=zCc(6974);
local sn
local nm={keep=function()fm().keep=a.st.day end,
warn=function()fm().warn=true end,clear=zCc(6975),loot=zCc(6976),folder=zCc(6977),save=function(i,c)bw({'1mc','1mc'},c.id)end,raze=function(i,c)sn(c,i.i,i.k)end,hpay=zCc(6978),hgive=zCc(6979),}local a8=zCc(4908);
local is=zCc(4909);
local aJ=zCc(4910);
local dM=zCc(4911);
local function f0(j)return{function(i)local v=a8();return aJ(v.o[j][1],i)end,function(i)local v=a8()local D=v.o[j]
local ar,av=D[2],D[3]local f6=ar.q and a.rnd(100)>X(ar.q[2]+E.q(ar.q[1])*8,5,95)or ar.w=='susp'and(jE()and jE().susp or 0)>20
or ar.w=='novet'and not(S().vet or S().army)if f6 then local b=S();if ar.e then b.energy=N(0,b.energy-ar.e)end;ar,av=D[4],D[5]end
local l=dM(ar,i)return(l..' '..(av and aJ(av,i)or'')):gsub('^ ','')end,can=function(i)local v=a8()local ar,b=v and v.o[j]and v.o[j][2],S()if not ar then return end
if ar.e and b.energy<ar.e+4 then return d(-467)end
if ar.c and b.cash<ar.c*R then return a.F(d(-256),a.money(ar.c*R))end
end}end
local Dv={f0(1),f0(2),f0(3),f0(4)}local qG={t=zCc(4912),x=zCc(4913),o=setmetatable({},{__index=zCc(4914)})}
for z in('debate m1 m2 m3 m4 m5 m6 m7 m8 m9 m10 m11 m12 m13 m14 m15 g1 g2 g3 g4 g5 g6 omen come doom gwo gw1 gw2 gw3 green hunt'):gmatch('%S+')do aj.def(z,qG)end
local gX=0 zZz.gX0=gX;
local AD=zCc(3616);
local h1=zCc(6980);
local function rm(c)return(50+fn(c)*35)*R end
local Jh=zCc(3913);
local EW=zCc(3914);
local vB=zCc(3915);
local jr=zCc(6981);
U.fall=jr
local Jf=zCc(6982);
au.hall=zCc(3916)
local ny={{'care',{'1SM','1SM'},24,3,'clinic hospital'},{'edu',{'1SN','1SN'},20,2,'school college university'},{'safe',{'1SO','1SO'},18,2,'police fire'},{'clean',{'1SP','1SP'},16,2},
{'road',{'0DG','0DG'},10,1},{'social',{'1nK','1nK'},12,3},{'keep',{'1nL','1nL'},8,1,'townhall post court club library stadium park station depot'}}local uu=zCc(6983);
U.keep=zCc(4187);
local u3=zCc(6984);
local x7=zCc(6985);
local function sv(c)return a.wx(oP(c,1240))end
U.salary=sv
local cm,BX,nE=1,'office',{office=1,great=1} zZz.cm1=cm;zZz.BX2=BX;local function Cs(K)zZz.BX2,zZz.cm1=K,nE[K]or 1 end
function U.tab(k,K)nE[K or'great']=k end
local jc=zCc(3898);
local Bq=zCc(3387);
local yf=zCc(3388);
local CW={{'care',{'1nW','1nW'},220},{'clean',{'1nX','1nX'},190},{'safe',{'1nY','1nY'},190}}
au.office=zCc(4401)
local IE=zCc(6986);
local zf zZz.zf3=zf;
au.cvsum=zCc(3617)
local zs=zCc(6987);
local pv,uB=1,1 zZz.pv4=pv;zZz.uB5=uB;
local uA=zCc(6988);
local dB=zCc(6989);
local FI=zCc(6990);
au.flee=zCc(3648)
au.stance=zCc(5393)
local h_=zCc(2341);
local GQ=zCc(6991);
local G4=zCc(2561);
local y2=zCc(5430);
local IJ=zCc(6992);
local Fi=zCc(2562);
U.ruin=zCc(3389);
local xe='rail road dam light mast air stat park star bridge canal cathedral opera zoo metro tv'local gz=zCc(5431);
local fi=zCc(5432);
gP=zCc(6993)
local pL=zCc(6994);
U.keepWork=pL
local function Gf(o)local q=a.st
local bQ=q.day//7
for B,t in ipairs(o.gw)do
if t.e then
local c=q.towns[t.c]
local eZ,bA=pL(t),a.Towns.stateAcc and a.Towns.stateAcc(c)local eg=bA and q.towns[bA[1]].state>=eZ and bA or c.gov>=eZ and{c.id,'gov'}t.q=t.q or 10
if eg then
a.pay(eg,{c.id,'folk'},eZ,'upkeep')if t.q<10 and bQ%4==0 then t.q=t.q+1 end
elseif bQ%6==0 and t.q>0 then
t.q=t.q-1
if t.q==3 then bw({'1pJ','1pJ'},0,fR:get(t.k)[1],y.pair(c))end
end
end
end
end
local gL=zCc(2563);
local qh=zCc(3899);
local DL={care={'1pK','1pK'},clean={'03+','03+'},safe={'1pL','1pL'},road={'1pM','1pM'}}
local zi=zCc(6995);
local pD zZz.pD6=pD;
au.great=zCc(3900)
sn=zCc(4915)
local fy=zCc(2564);
a.on('night',function()local o=a.st.civ
local b=S()if not o or b.dead then return end
local _,ey=a.st.day,o.camp
if ey then
if _>=ey.deb and not ey.done and b.town==ey.c then ey.done=true;aj.push('debate',{c=ey.c})end
if _>=ey.day then Jf(o,ey)end
end
local u=o.plan
if u and _>=u.d then o.plan=nil;IJ(o,b,u)end
end)a.on('week',zCc(2565))a.on('year',zCc(6996))a.on('begin',zCc(3873))local kY=au.city
au.city=zCc(3390)
s.dealsMore[#s.dealsMore+1]={{'1P-','1P-'},'hall',function()local b=a.st.hero;return b.mayor==b.town or y.has(E.town(),'office')end}s.dealsMore[#s.dealsMore+1]={{'1nI','1nI'},'great'}
s.spotMore[#s.spotMore+1]=zCc(5199)
local FV=zCc(6997);
au.tbuy=zCc(5422)

Sim.coldEnv[2342]=function()return E,M,N,R,a,aj,bh,bw,cB,fR,fn,gP,iJ,li,rg end
Sim.coldEnv[2598]=function()return BZ,E,Fi,G4,GQ,Gf,J,N,S,U,a,aL,aS,aa,ac,ag,aj,bv,bw,e6,fi,fm,fn,fy,gL,gz,h_,iJ,kB,li,oN,rq,xe,y,y2,zs end
Sim.coldEnv[3110]=function()return CA,M,N,X,ag,fn,jL,y end
Sim.coldEnv[3366]=function()return Bq,E,M,N,U,X,a,aJ,aL,aa,d,e6,jL,kY,nB,rq,s,y,yf end
Sim.coldEnv[3622]=function()return AD,E,FI,IE,J,M,N,R,S,X,a,aS,ac,ba,bh,bv,d,dB,e6,fR,fm,h1,jE,li,s,uA,y,zs,zZz end
Sim.coldEnv[3878]=function()return CK,Cs,E,EW,J,Jh,M,N,R,S,U,X,a,aS,aa,aj,au,bh,bv,bw,d,e6,fR,fU,fi,fm,fn,gI,gz,h1,hQ,jc,nE,oD,oN,pL,qh,rg,rm,s,vB,xe,y,zi,zZz end
Sim.coldEnv[4134]=function()return a,ny end
Sim.coldEnv[4390]=function()return Bq,CW,Cs,E,M,N,S,X,a,ag,bv,d,fm,fn,gI,h1,jL,jc,jr,li,ny,oD,s,sv,u3,uu,x7,y,yf,zZz end
Sim.coldEnv[4646]=function()return a end
Sim.coldEnv[4902]=function()return CK,Dv,E,Ei,M,N,R,S,X,a,a8,aJ,aL,aS,ag,bv,bw,d,e6,fR,fm,hQ,iA,iP,is,nm,rg,y end
Sim.coldEnv[5158]=function()return DC,S,d,s,y end
Sim.coldEnv[5414]=function()return E,FV,J,N,R,S,a,bh,bw,cB,d,e6,fR,fm,fn,iJ,rg,s,y,y2 end
Sim.coldEnv[5670]=function()return Cz,E,U,a,d,s,y end
Sim.coldEnv[6950]=function()return BZ,DL,E,J,M,N,R,S,U,X,a,aL,ac,ag,aj,bh,bv,bw,cB,d,dB,e6,fR,fm,gI,hQ,iJ,jE,jL,jr,kB,li,nB,ny,oN,s,sv,u3,uA,uu,vB,x7,y end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,s,E,y,J,ag,aj,V=a.L,a.U,a.Hero,a.Town,a.W,a.K,a.Scene,a.A
local au,X,M,N,ah=s.screens,a.clamp,math.min,math.max,a.F
local fk={}a.Law=fk
local ei,tb,R=336,99999,40
local cG=a.Story and a.Story.sums or function(l)return l end
local function G(f)if type(f)~='table'then return f end return d(f[1],f[2])end
local aL=a.data(1258,0,26,"|resist:01|arson:02|murder:03|felony:04|armed:05|raid:06|raid_try:07|robbery:08|robbery_try:09|banditry:0A|extortion:0B|threats:0C|burglary:0D|illegal:0E|bribe_try:0F|bribe:0G|graft:0H|desertion:0I|carry:0J|keep:0K|confess:0L|tip:0M|theft:0N|escape:0O|treasury:0P|debt:0Q")local nv=a.data(1284,34,38,"|first:0Z|back:0a|eve:0b|acts:0c")local s7=a.data(1322,6,14,"|fine:07|soft:08|hard:09|calm:0A|sweat:0B|obj:0C|plead:0D|judge:0E")fk.CASES=s7
local function S()return a.st.hero end
local p=E.q
local dI=zCc(4357);
local function r2()return J.natOf(E.town())end
local ru=zCc(4358);
E.CAUSE.verdict={'1xD','1xD'}local aJ=zCc(6998);
local fU=zCc(6999);
local ba=zCc(7000);
fk.code=zCc(4359);
local eG=zCc(4363);
fk.span=eG
local v7=zCc(4364);
local my=zCc(7001);
local vV=zCc(7002);
fk.open=zCc(7003);
local sW=zCc(4360);
fk.risk=zCc(4361);
fk.crime=zCc(7004);
function fk.case(bq)local cn=a.st and a.st.law
if cn then for B,o in ipairs(cn.cs)do if o.nat==bq then return o end end end
end
fk.wanted=zCc(3917);
local BH=zCc(7005);
local x9=zCc(7006);
local p7=zCc(7007);
local eZ=zCc(7008);
local Ae=zCc(7009);
local bp=zCc(7010);
local jy=zCc(7011);
fk.jail=zCc(7012);
local ds=zCc(7013);
local x_=zCc(7014);
local AJ=zCc(7015);
local xL=zCc(7016);
local xU=zCc(7017);
local AI=zCc(7018);
local Et=zCc(7019);
local EB=zCc(7020);
local us=zCc(7021);
local sQ=zCc(7022);
local F2=zCc(7023);
local xm={'resp',{'1xz','1xz'},'guard',{'1x+','1x+'},'days',{'1x-','1x-'}}
local dM=zCc(7169);
local function rf(a0)return setmetatable({},{__index=function(B,j)local u=a.st.scenes and a.st.scenes[1]return u and a0(u.a)[j]end})end
aj.def('jail',{t=function(i)return G(nv:get(i.k).t)end,x=function(i)return G(nv:get(i.k).x)end,
o=rf(zCc(7170))})aj.def('lawday',{t={'1y0','1y0'},
x=zCc(7171),o=rf(zCc(7172))})local cd=zCc(7173);
aj.def('lawsaid',{t={'1yF','1yF'},x=zCc(7174),
o={{{'1yH','1yH'},cd},{{'1yI','1yI'},function(i)return cd(i,true)end}}})local zG=zCc(7175);
local e1=a.Day.one
a.Day.one=function()if S().jail then zG()else e1()end end
local ax=V.can
V.can=function(i,j,h)if S().jail then return d(-7955),'other'end
return ax(i,j,h)end
local ae=s.home
s.home=function(ab,cJ)local b=a.st and a.st.hero
if b and b.jail and not b.dead and(not ab or ab=='town'or ab=='place'or ab=='map'or ab=='deals')then ab='prison'end
ae(ab,cJ)end
local mY=zCc(7176);
a.on('night',function()local q=a.st
local b,cn,_=q.hero,q.law,q.day
if not b or b.dead or not cn then return end
local C=b.jail
if not C then
if b.army then return end
for j=#cn.cs,1,-1 do if not b.jail then F2(cn,j)end end
return
end
if C.kill then
local u=q.scenes and q.scenes[1]if _>=C.kill-1 and not C.eve then C.eve=1;aj.push('jail',{k='eve'})end
if _>=C.kill and not(u and u.a.k=='eve')then
C.kill=nil
if a.rnd(100)>8 then b.health,b.hurt=0,{verdict=1000}return end
C.kind='life'aJ({'1yL','1yL'})
end
end
if C.served%84==0 and C.served>0 and C.kind~='death'and a.rnd(28)==1 then
if C.kind=='life'then ds(C,20*ei,{'1yM','1yM'})elseif(C.kills or 0)>0 then ds(C,N(1,C.left*4//5),{'1yN','1yN'})
else ds(C,C.left<ei and 1 or C.left*3//5,{'1yO','1yO'})end
end
C.served=C.served+1
if not C.kind then C.left=C.left-1 end
local i,k,c=C.act,C.served,E.town()
if i==1 then E.fx({mood=3});if k%3==0 then C.guard=M(100,C.guard+1)end
elseif i==2 then
if c.gov>=R then a.pay({c.id,'gov'},'hero',R,'prison')end
C.guard=M(100,C.guard+1)if k%4==0 then b.skill=M(100,b.skill+1)end
elseif i==3 then E.fx({mood=2});if k%3==0 then cn.lore=M(100,cn.lore+1)end
elseif i==4 then E.fx({mood=1,health=1})elseif i==5 then C.resp=M(100,C.resp+1);if k%2==0 then C.guard=N(0,C.guard-1)end
else
C.dig=M(100,C.dig+5+p(1))if a.rnd(100)<=(C.guard<35 and 5 or 3)then
local ad=N(20,M(C.total,9000)//10)if not C.kind then C.left,C.total=C.left+ad,C.total+ad end
C.dig,C.guard,C.act=0,N(0,C.guard-25),1
aJ({'1yP','1yP'},eG(ad))end
end
if C.resp<12 and a.rnd(12)==1 then
b.health=N(8,b.health-6)E.fx({mood=-6})a.news({'1yQ','1yQ'},0)
end
if not C.kind and C.left<=0 then
b.jail=nil
if C.from then
a.pay(c.gov>=8*R and{c.id,'gov'}or'world','hero',8*R,'prison')aJ({'1yR','1yR'},y.pair(c),a.money(8*R))
else aJ({'1yS','1yS'})end
elseif _>=C.next and(C.kind or C.left>2)and aj.waiting()==0 then
local ls,fM=C.told or 0,{}for j=1,nv.n do if ls>>(j-1)&1==0 and(j<=nv.n-10 or C.served>300)and a.fresh('jl'..j,8)then fM[#fM+1]=j end end
C.next=_+7+a.rnd(6)+M(C.total,9000)//60+M(80,C.served//12)local j=fM[1]and fM[a.rnd(#fM)]if j and aj.push('jail',{k=j})then a.fresh('jl'..j,0,true)end
end
end)local b3=zCc(7177);
local gg=zCc(7178);
au.law=zCc(4362)
au.lawcode=zCc(4365)
au.plea=zCc(4627)
au.breakout=zCc(3363)
au.prison=zCc(4646)
s.dealsMore[#s.dealsMore+1]={{'1ys','1ys'},'law'}s.spotMore[#s.spotMore+1]=zCc(5200)
a.on('begin',function()a.st.law=nil end)
Sim.coldEnv[3367]=function()return S,d,us end
Sim.coldEnv[3879]=function()return fk end
Sim.coldEnv[4391]=function()return E,G,J,M,N,S,X,a,au,d,dI,eG,ei,fk,gg,p,r2,ru,s,sW,v7,y end
Sim.coldEnv[4647]=function()return AI,AJ,E,EB,Et,G,M,S,a,b3,ba,bp,cG,d,dI,eG,eZ,ei,mY,my,nv,s,xL,xU,x_,y end
Sim.coldEnv[5159]=function()return G,M,N,R,S,a,cG,d,fU,s,s7,y end
Sim.coldEnv[6951]=function()return AJ,Ae,BH,E,G,J,M,N,R,S,X,a,aJ,aL,ag,ah,aj,d,dI,ds,eG,eZ,ei,fU,fk,jy,my,p,r2,ru,s,sQ,sW,tb,v7,vV,x9,xL,xU,x_,y end
Sim.coldEnv[7207]=function()return Ae,E,G,J,M,N,S,X,a,ae,ah,aj,ba,d,dI,dM,eG,eZ,fU,fk,my,nv,p,p7,ru,s,xm,y,zG end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,ag,J,y,E,V,s=a.L,a.K,a.W,a.Town,a.Hero,a.A,a.U
local X,M,N,bi=a.clamp,math.min,math.max,a.hash
local bk={}a.Towns=bk
E.CAUSE.ruin={'1zy','1zy'}local c5=a.data(1336,0,12,"|res:01|left:02|sick:03|folk:04|find:05|caught:06|night:07|raze:08|revive:09|gone:0A|back:0B|theft:0C")local function ac(c)local q=a.st
q.tl=q.tl or{}local n=q.tl[c.id]if not n then n={};q.tl[c.id]=n end
return n
end
local ii=zCc(7179);
local function jL(c)return a.Civic and a.Civic.scales and a.Civic.scales(c)end
local hu=zCc(3357);
local nw={mine='m',sawmill='w',fishery='f'}function bk.dry(c,z)local K=nw[z];return K and hu(c,K)<=0 end
bk.left=zCc(5201);
local EL=y.build
y.build=zCc(3874);
local cl=zCc(7180);
local Fk=zCc(7181);
local It=zCc(7182);
bk.outbreak=zCc(7183);
function bk.sick(c)local n=a.st.tl and a.st.tl[c.id];return n and n.sick and n.sk or nil end
local function Is(c,n,b)if not n.sick then return end
n.sick=n.sick-1
if n.sick<=0 then n.sick=nil;return end
if b and b.town==c.id and not b.ill and not b.dead and not b.jail and a.rnd(100)<=X(16-b.health//10,3,14)then
b.ill={sev=2,days=0,len=10}a.news({'1+v','1+v'},c.id,c5:get('sick')[n.sk][1])
if a.Body then a.Body.stop=a.T(c5:get('sick')[n.sk][1])end
end
end
function bk.tax(c)local Y=a.st.civ and a.st.civ.of
if Y and Y.c==c.id and Y.tax then return Y.tax end
return c.tax or 10
end
function y.pull(c)return X(100-(bk.tax(c)-10)*8,40,140)end
function bk.lean(c)
local u=a.Civic and a.Civic.econ and a.Civic.econ(c)return u==4 and 2 or u==3 and 1 or 0
end
local IR=zCc(7184);
local E6=zCc(2566);
local pL=zCc(7185);
local function km(o)return o.prod+o.trade==0 end
local function FR(c,n)local o=y.scan(c)if not n.gone and km(o)and o.res<=3 and#c.plots>0 and(o.shut+o.ruins)>0 then
n.gone,n.razed=a.year(),nil
local i,e=bi(a.st.seed,c.id,8811)%6+1,bi(a.st.seed,c.id,8812)%6+1
n.who=o.res>0 and(i==e and tostring(i)or i..','..e)or(bi(a.st.seed,c.id,8813)%2==0 and'5'or nil)ii(c5:get('gone'),c,y.pair(c))if cl(c)then a.Echo.push('tl_empty',{})end
elseif n.gone and not(km(o)and o.res<=3)then
n.gone,n.who,n.razed=nil,nil,nil
ii(c5:get('back'),c,y.pair(c))end
end
function bk.gone(c)local n=a.st and a.st.tl and a.st.tl[c.id];return n and n.gone end
local Gr=y.leave
y.leave=zCc(3875);
local FS=zCc(7186);
local iH,tW={},nil
local function yL()iH,tW={},nil end
a.on('begin',yL);a.on('clear',yL)
function bk.capital(c)if tW~=a.st then iH,tW={},a.st end
local bq=c.nat or 1
local o=iH[bq]if o==nil then
o=false
for B,h in ipairs(a.st.towns)do if h.cap and(h.nat or 1)==bq then o=h end end
iH[bq]=o
end
return o or nil
end
function bk.people(c)local n=ac(c)
if not n.np or n.npy~=a.year()then
local k,bq=0,c.nat or 1
for B,h in ipairs(a.st.towns)do if(h.nat or 1)==bq then k=k+y.pop(h)end end
n.np,n.npy=k,a.year()end
return n.np
end
function bk.market(c)local n=ac(c)local A=a.st.day//28
if n.mm==A then return n.mr,n.mk and a.st.towns[n.mk],n.mkm,n.mrl end
local bL,am,pa,q6=y.pop(c),nil,0,false
for B,bH in ipairs(J.roadsOf(c.id))do
local D=a.st.towns[bH[1]==c.id and bH[2]or bH[1]]local cE=y.pop(D)if cE>bL and(not am or cE*100//(bH[3]+20)>y.pop(am)*100//(pa+20))then am,pa,q6=D,bH[3],bH[4]==1 end
end
local df
if not am then
df=#J.roadsOf(c.id)==0 and 40 or(y.rail(c)or c.cap)and 100 or 94
elseif q6 then df=96
else
df=X(92-pa//4+(a.year()>=1928 and 4 or 0),50,92)local hn=a.month()if hn==3 or hn==4 then df=df-15 end
end
n.mm,n.mr,n.mk,n.mkm,n.mrl=A,df,am and am.id or nil,pa,q6
return df,am,pa,q6
end
local kK,qJ={},nil zZz.kK0=kK;
a.on('begin',function()zZz.kK0,qJ={},nil end);a.on('clear',function()zZz.kK0,qJ={},nil end)local function wr(z)local q=a.st
if qJ~=q then zZz.kK0,qJ={},q end
local b=q and q.hero
local Y=q and q.civ and q.civ.of
return b and(b.town==z or Y and Y.c==z)end
local vw=a.pay
function a.pay(aQ,as,O,aR)vw(aQ,as,O,aR)if not a.st then return end
for dU=1,2 do
local i=dU==1 and aQ or as
if type(i)=='table'and i[2]=='gov'and wr(i[1])then
local n=zZz.kK0[i[1]]if not n then n={};zZz.kK0[i[1]]=n end
do
local mP=n.lg
if not mP then mP={};n.lg=mP end
local K=(dU==1 and'-'or'+')..aR
local o=(mP[K..'_c']or 0)+O
mP[K]=(mP[K]or 0)+o//100
mP[K..'_c']=o%100
end
end
end
end
local Jj=y.week
function y.week(c,dY)if not dY then
if wr(c.id)then local n=zZz.kK0[c.id]or{};zZz.kK0[c.id]=n;n.lw,n.lg=n.lg,{}else zZz.kK0[c.id]=nil end
end
return Jj(c,dY)end
local Ed=a.data(1348,0,14,"|project:01|tax:02|wages:03|upkeep:04|state:05|subsidy:06|remit:07|services:08|land:09|fine:0A|build:0B|repair:0C|loan:0D|rules:0E")
bk.ledger=zCc(3391);
a.on('week',function()local q=a.st
if not q or not q.towns then return end
local b=q.hero
for B,c in ipairs(q.towns)do
local n=ac(c)Is(c,n,b)
FR(c,n)end
local c=q.towns[b and b.town or 0]if c then E6(c,b)end
end)a.on('year',zCc(7187))local function Bt(c)local A=a.month()local om=a.winter()and 125 or(A>=8 and A<=10)and 85 or 100
local n=a.st.tl and a.st.tl[c.id]if n and n.sick then om=om+20 end
return om
end
for B,z in ipairs{'buy_food','meal'}do
local i=V.by[z]if i then
local aM=i.cost
i.cost=function(c,j)local o=type(aM)=='function'and aM(c,j)or aM;return o*Bt(c or E.town())//100 end
end
end
local uf=zCc(5202);
local nT=zCc(7188);
local function aI(z,ab,eO)eO.id,eO.cat,eO.name=z,'ruin',ab
eO.mins,eO.cost,eO.tire=eO.mins or 0,0,eO.tire or 0
eO.from,eO.to=eO.from or 0,eO.to or a.DAY+1
V.by[z]=eO
return eO
end
local b9=zCc(7189);
aI('ruin_look',{'1-C','1-C'},{mins=120,tire=15,from=60,to=780,
test=zCc(5387),run=zCc(7190)})aI('ruin_sleep',{'1-F','1-F'},{
test=zCc(5388),run=zCc(7191)})aI('ruin_folk',{'1-H','1-H'},{mins=90,from=180,to=780,
test=zCc(7192),run=zCc(7193)})
local m0=zCc(5389);
local cg=zCc(3392);
local kY=s.screens.city
s.screens.city=zCc(3393)
s.spotMore[#s.spotMore+1]=zCc(5203)
local nA=a.data(1362,0,8,"|why:01|w:02|s:03|c:04|h:05|f:06|t:07|n:08")local pW=zCc(3876);
local z6=zCc(3121);
a.on('begin',z6)s.journalTabs=s.journalTabs or{}s.journalTabs[#s.journalTabs+1]={{'1-u','1-u'},zCc(3122)}
Sim.coldEnv[2600]=function()return M,N,a,c5,jL end
Sim.coldEnv[3112]=function()return J,a,bi,c5,nA,pW,y,z6 end
Sim.coldEnv[3368]=function()return Bt,E,Ed,V,a,ac,bi,bk,c5,cg,d,kY,m0,nw,wr,y,zZz end
Sim.coldEnv[3880]=function()return EL,Gr,J,a,ag,bk,km,nw,pL,y end
Sim.coldEnv[5160]=function()return N,V,a,bk,c5,d,hu,m0,nw,uf,y end
Sim.coldEnv[5416]=function()return V,a,d,s,uf end
Sim.coldEnv[7208]=function()return E,FS,Fk,IR,It,J,M,N,X,a,ac,ag,b9,bi,bk,c5,cl,d,hu,ii,jL,nT,y end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,s,E,y,J,aj=a.L,a.U,a.Hero,a.Town,a.W,a.Scene
local G,ah,X,N,M,ai=a.T,a.F,a.clamp,math.max,math.min,a.rnd
local R=a.Story and a.Story.RATE or 40
local au=s.screens
local function S()return a.st.hero end
local function d4(k)return ai(100)<=k end
local p=E.q
local ak=a.data(1370,0,30,"|rank:01|part:02|med:03|ends:04|maim:05|kind:06|foe:07|style:08|inst:09|songk:0A|names:0B|ta:0C|tb:0D|hall:0E|good:0F|bad:0G|maimed:0H|pension_first:0I|army_call:0J|draft:0K|patrol:0L|ring_fix:0M|bd_fight:0N|bd_fan:0O|bd_crit:0P|bd_lost:0Q|bd_radio:0R|bd_twin:0S|bd_offer:0T|bd_yard:0U")local function de()local q=a.st
local A=q.mil
if not A then A={dr=0,rw=0,rl=0,rr={0,0,0},rlast=-9,rch={},rwon=0};q.mil=A end
return A
end
local function lT()local q=a.st
local A=q and q.mil
local x=A and A.f
return x and x.war and q.hero and not q.hero.dead and x or nil
end
local function bh(z,k)a.Self.fame(z,k)end
local cT=zCc(7194);
local b6=zCc(7195);
local eu=zCc(7196);
local fB=zCc(7197);
local iJ=zCc(7198);
local nR=zCc(4660);
local iu=zCc(7199);
local fU=zCc(7200);
local ba=zCc(4661);
local function vr(t,h,m,i,e)local o=i*2//3
t:polyline({h-i,m,h-o,m-e,h+o,m-e,h+i,m,h+o,m+e,h-o,m+e,h-i,m})end
local o6=zCc(7201);
local pT=zCc(7202);
local ar=zCc(7203);
local kL={}a.Maim=kL
local dk=a.BodyParts
local aL={arm={'arms',2},leg={'legs',2},lame={'legs',1},blind={'eyes',3},deaf={'ears',2}}
local Cf=zCc(7204);
local cz=zCc(5390);
kL.has=cz
function kL.any()return dk.marked(S())end
kL.unfit=zCc(5663);
local aS
kL.give=zCc(7205);
local jv=zCc(7206);
local vo=E.unfit
function E.unfit(bU,c,bt)return kL.unfit(bU)or vo(bU,c,bt)end
E.CAUSE.war={'23A','23A'}local Eo=zCc(7207);
local tq={420,560,900,1400,1900}local function gY(n)return ak:get('rank')[n]end
local function kC()
local q,A=a.st,de()local bc=a.Press and a.Press.active('war',q.hero.town)if not bc then return end
local r=A.w
if not r or r.at~=bc.at or r.d0~=bc.left+q.day//7 then
local gG=q.nn or 1
local i=J.natOf(q.towns[bc.at]or E.town())r={at=bc.at,d0=bc.left+q.day//7,a=i,b=gG>1 and(i+a.hash(q.seed,bc.at,q.day,89)%(gG-1))%gG+1 or 0,tilt=0}
A.w=r
end
return r
end
local function tI(bq)local r=kC()return r and(r.b==0 or r.a==bq or r.b==bq)and r or nil
end
local up=zCc(7208);
local function hO()de().f=nil;S().army=nil end
local he=zCc(7209);
local FM=zCc(7210);
local EA=zCc(7211);
local ae=zCc(7212);
local Fd=zCc(7213);
local Fr=zCc(7214);
local I3=zCc(7215);
au.front=zCc(3841)
local r4=s.go
function s.go(ab,cJ)if lT()and ab~='front'and ab~='scene'and ab~='menu'and not s.bare[ab]then
local al=s.stack[#s.stack]
if al and al[1]=='front'then return end
ab,cJ='front',nil
end
return r4(ab,cJ)end
local G9=a.Day.live
function a.Day.live(k,kz)local x=lT()if not x then
G9(k,kz)if lT()then s.home('front')end
return
end
local q,b=a.st,a.st.hero
local E8=q.day
for B=1,k do
if q.day>=x.at or x.over or b.dead then break end
b.food,b.ill=100,nil
if b.health<45 then b.health=45 end
E.night('ward')end
if b.dead then a.forget();s.home('dead');return end
a.save()a.note(ah(d(-8459),q.day-E8))
end
local qS={{'sport dance',70,100,5,5,7},{'sport dance drink',50,80,8,5,3},{'drink',130,300,6,5,5}}local zp=zCc(4662);
local AY=zCc(4663);
local Bi=zCc(4664);
local HY=zCc(4665);
local yZ=zCc(7216);
local y5={}au.ring=zCc(4666)
local cm,bK,gw=1,nil,nil zZz.cm0=cm;zZz.bK1=bK;zZz.gw2=gw;
local function lJ()return a.st.band end
local mO=zCc(7217);
local bW=zCc(7218);
local A4=zCc(7219);
local b3=zCc(7220);
local am=zCc(7221);
local FY=zCc(7222);
local yv=zCc(7223);
local HA=zCc(7224);
local vz=zCc(7225);
local HR=zCc(7226);
local ri=zCc(7227);
local HQ=zCc(7228);
local ov=zCc(7229);
local on=zCc(7230);
local a3=zCc(7231);
local cp=zCc(3142);
local IK=zCc(7232);
au.band=zCc(3329)
local wG={'bd_fight:g','bd_fan','bd_crit','bd_lost','bd_radio:r','bd_twin:b','bd_offer:gb','bd_yard'}local a8=zCc(7233);
local aJ=zCc(7234);
local DT={go=function()return up(true)end,quit=function()hO();de().mil=nil end,
hide=zCc(7235),run=zCc(7236),
fixtake=zCc(7237),fixno=function()return not d4(33-p(6)*5)end,fixwin=zCc(7238),radio=zCc(7239),letgo=zCc(7240),}local Er=zCc(7241);
local function f0(j)return{function(i)return aJ(a8(i).o[j][1],i)end,function(i)return Er(i,j)end,can=function(i)
local D=a8(i).o[j]if D[2]and D[2].cash and S().cash<-D[2].cash*R then return d(-226)end
if D.sp=='run'and(a.st.nn or 1)<2 then return d(-8574)end
end}end
local mm={f0(1),f0(2),f0(3)}local function eO(z,k)aj.def(z,{t=function(i)return G(a8(i).t)end,x=function(i)return aJ(a8(i).x,i)end,o={table.unpack(mm,1,k)}})end
eO('draft',3);eO('army1',1);eO('army2',2);eO('army3',3)
aS=zCc(7242)
local Jk=zCc(7243);
a.on('week',zCc(2567))a.on('begin',zCc(3877))s.dealsMore[#s.dealsMore+1]={{'23m','23m'},'front',function()return a.st.mil and a.st.mil.f~=nil end}
s.dealsMore[#s.dealsMore+1]={{'24W','24W'},'ring'}s.dealsMore[#s.dealsMore+1]={{'1Ih','1Ih'},'band'}s.spotMore[#s.spotMore+1]=zCc(5204)
a.Army={front=lT,war=tI}
Sim.coldEnv[2601]=function()return E,J,Jk,M,N,R,a,aS,ai,aj,b6,cT,cz,de,fB,hO,iJ,kC,kL,tI,tq,y end
Sim.coldEnv[3113]=function()return a,lJ,s,vr end
Sim.coldEnv[3369]=function()return A4,E,FY,G,HA,HQ,HR,IK,J,N,R,S,a,a3,ah,ak,b3,cT,cp,d,lJ,nR,on,ov,pT,ri,s,vz,y,yv,zZz end
Sim.coldEnv[3881]=function()return E,EA,Fd,Fr,G,I3,S,a,ae,ah,ak,d,de,fU,gY,iu,nR,p,s,tq,y,zZz end
Sim.coldEnv[4649]=function()return AY,Bi,E,G,HY,M,N,R,S,a,ak,ba,d,de,dk,nR,p,qS,s,y,y5,yZ,zp end
Sim.coldEnv[5161]=function()return A4,Eo,G,J,S,a,ak,cz,d,de,dk,lJ,s,tI,tq,up,y,zZz end
Sim.coldEnv[5417]=function()return S,aL,dk end
Sim.coldEnv[5673]=function()return S,dk end
Sim.coldEnv[7209]=function()return AY,Bi,Cf,DT,E,FM,G,J,M,N,R,S,X,a,a3,a8,aJ,aL,aS,ah,ai,aj,ak,am,ar,b3,b6,bW,bh,cT,cz,d,d4,de,dk,eu,fB,fU,gY,hO,he,iJ,iu,jv,kC,kL,lJ,lT,mO,nR,o6,p,pT,qS,s,up,vr,wG,y,yv,zp end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,y,E,s,V=a.L,a.Town,a.Hero,a.U,a.A
local X,N,bi=a.clamp,math.max,a.hash
local aN={}a.Rules=aN
local e6={{'drink',1900,0,1,0,1,-4,-3,-4,0,0,-10},{'smoke',1920,0,1,1,0,-1,-2,-3,0,-10,0},{'dry',1910,1950,1,0,-2,-10,-6,-8,0,0,30},
{'curfew',1900,0,0,0,2,-4,-5,-5,0,0,-40},{'sunday',1900,0,0,0,0,-3,1,2,0,0,0},{'vacc',1900,0,1,0,0,0,-2,-3,200,-50,0},{'lamps',1900,0,0,0,1,1,2,2,300,0,-25},{'meals',1920,0,1,0,0,0,3,3,400,0,0},{'casino',1900,0,0,0,-1,5,-1,-2,-150,0,20},{'vendors',1900,0,0,-1,0,3,1,2,0,0,5},
{'dogs',1900,0,0,1,0,0,0,-1,50,-5,0},{'quiet',1900,0,0,0,0,-2,1,1,0,0,0},}local h5={}for g,u in ipairs(e6)do h5[u[1]]=g end
local c5=a.data(1400,0,12,"|drink:01|smoke:02|dry:03|curfew:04|sunday:05|vacc:06|lamps:07|meals:08|casino:09|vendors:0A|dogs:0B|quiet:0C")local function bn(c,z)return c.rul and c.rul[z]end
local gz=zCc(7244);
function aN.on(c,z)return bn(c,z)~=nil end
function aN.scales(c,v)if not c.rul then return end
for z in pairs(c.rul)do
local u=e6[h5[z]]
if u then v.care,v.clean,v.safe=v.care+u[4],v.clean+u[5],v.safe+u[6]end
end
end
local CT={trade=7,sick=11,crime=12}function aN.pct(c,bV)local k,nU=100,CT[bV]if bV=='trade'and c.projects then k=k+a.Civic.localBonus(c,'econ')end
if not c.rul then return k end
for z in pairs(c.rul)do local u=e6[h5[z]];if u then k=k+u[nU]end end
return N(10,k)end
local Cg=a.Towns.trade
a.Towns.trade=function(c)return aN.pct(c,'trade')*(Cg and Cg(c)or 100)//100 end
local rc=V.can
function V.can(i,j,h)if i.tag=='drink'and a.st and a.st.hero and bn(E.town(),'dry')then return d(-8644),'other'end
return rc(i,j,h)end
local tU=zCc(7245);
local k4=zCc(7246);
a.on('week',zCc(2568))a.on('year',zCc(7247))local b2=zCc(3394);
s.screens.rules=zCc(4673)
local vn=s.screens.office
s.screens.office=zCc(4402)
local kY=s.screens.city
s.screens.city=zCc(3395)

Sim.coldEnv[2602]=function()return N,a,e6,h5,y end
Sim.coldEnv[3370]=function()return E,a,b2,bn,c5,d,e6,kY end
Sim.coldEnv[4394]=function()return a,d,s,vn end
Sim.coldEnv[4650]=function()return X,a,bn,c5,d,e6,gz,k4,tU,y end
Sim.coldEnv[7210]=function()return a,bi,bn,c5,e6,gz,k4,tU,y end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,J,y,E,V,s,I,bi,X=a.L,a.W,a.Town,a.Hero,a.A,a.U,a.Map,a.hash,a.clamp
local au,M,N=s.screens,math.min,math.max
local R=a.Story and a.Story.RATE or 40
local aN={}a.Road=aN
local f7,cm=nil,1 zZz.f70=f7;zZz.cm1=cm;
E.CAUSE.road={'27M','27M'}
local G=zCc(5437);
local cG=zCc(7248);
local function aJ(l)a.note(l);return false end
local function bn()local q=a.st
if zZz.f70 and zZz.f70.st~=q then zZz.f70=nil end
local b=q and q.hero
if not b or b.dead then return end
if q.way and(b.jail or b.army)then q.way=nil end
return zZz.f70 or q.way
end
local fU=zCc(7249);
aN.wheels=zCc(5447);
local il=aN.wheels
local wm=zCc(7250);
local lv=zCc(7251);
local mg=a.data(1412,18,18,nil)local Dy={{'290','290'},{'291','291'},{'292','292'},{'293','293'},{'294','294'}}
local dM=zCc(7252);
local B_=zCc(7253);
local function hP(r)return a.st.roads[r.r]end
local dG=zCc(7254);
local db=zCc(7255);
local pJ=zCc(7256);
local bp=zCc(7257);
local Bw=zCc(7258);
local xA={per=0,add=0,fare=0,tire=0}local qY=zCc(7259);
local pN=zCc(7260);
local iD={{'297','297'},{'21T','21T'},{'298','298'},{'21N','21N'},{'299','299'}}local tv,wE,C4={100,110,115,130,120},{0,4,6,8,11},{140,230,270,290,380}
local hA=zCc(7261);
local En=zCc(7262);
local d5=zCc(7263);
local gP=zCc(7264);
local kB=zCc(7265);
aN.start=zCc(7266);
local Ck=zCc(7267);
aN.stop=zCc(7268);
aN.go=zCc(7269);
local BG=zCc(7425);
local q4=zCc(7426);
aN.answer=zCc(7427);
aN.rest=zCc(7428);
aN.night=zCc(7429);
aN.service=zCc(7430);
aN.onward=zCc(7431);
local qR={} zZz.qR2=qR;a.on('begin',function()zZz.qR2={}end);a.on('clear',function()zZz.qR2,zZz.f70={},nil end)local df=zCc(5438);
local zU=zCc(7432);
local nF={{'bus','depot',{'29s','29s'},'bus',{'29t','29t'}},
{'train','station',{'29u','29u'},'train',{'29v','29v'}},{'ship','port',{'29w','29w'},'sea',{'29x','29x'}},{'air',nil,{'29y','29y'},'plane',{'29z','29z'}}}
local sM=zCc(5439);
aN.ticket=sM
local Ih=zCc(7433);
local wg=zCc(7434);
aN.travel=zCc(7435);
aN.buy=zCc(7436);
local hl=zCc(5449);
aN.lift=zCc(7437);
local y_=zCc(7438);
local dC=zCc(7439);
local EV,a8=a.Story.tick,a.Scene.tick
function a.Story.tick()if not(bn()and zZz.f70)then return EV()end end
function a.Scene.tick()if not(bn()and zZz.f70)then return a8()end end
aN.tick=zCc(7440);
local IG=zCc(7441);
local uz=zCc(7442);
s.heavy.way=zCc(7443)
local hx=zCc(7444);
local sa=zCc(7445);
local cg=zCc(7446);
local DM={{'2A5','2A5'},{'2A6','2A6'},{'2A7','2A7'},{'2A8','2A8'},
{'2A9','2A9'},{'2AA','2AA'},{'2AB','2AB'},
{'2AC','2AC'},{'2AD','2AD'},{'2AE','2AE'}}
local hU=zCc(7447);
local FE=zCc(7448);
local hT=zCc(7449);
au.way=zCc(5637)
au.roadrules=zCc(4667)
au.trip=zCc(5448)
au.tickets=zCc(5440)
local ae=s.home
function s.home(ab,cJ)if bn()and not s.bare[ab or'town']then ab,cJ='way',nil end
return ae(ab,cJ)end
local cQ=a.Day.live
function a.Day.live(k,kz)if zZz.f70 then if zZz.f70.st==a.st then return dC()end zZz.f70=nil end
if bn()then return(a.st.way.at and a.Wild or aN).night()end
return cQ(k,kz)end
aN.apply,aN.tally,aN.arrive,aN.lookAt,aN.RATE,aN.SKY,aN.SLOW=dM,B_,qY,pN,R,iD,tv
a.on('begin',zCc(3878))
Sim.coldEnv[3883]=function()return a,zZz end
Sim.coldEnv[4651]=function()return d end
Sim.coldEnv[5419]=function()return E,G,J,M,N,R,X,a,aJ,aN,au,bi,bn,cG,d,df,hl,il,lv,nF,s,sM,wm,y,zZz end
Sim.coldEnv[5675]=function()return bn,d,hT,s end
Sim.coldEnv[7211]=function()return Bw,C4,Ck,E,G,I,J,M,N,R,V,X,a,aJ,bi,bn,bp,d,d5,dG,db,fU,gP,hA,hP,iD,il,pJ,pN,qY,s,tv,wE,xA,y,zZz end
Sim.coldEnv[7467]=function()return BG,B_,Ck,DM,Dy,E,En,FE,G,I,IG,Ih,J,M,N,R,V,X,a,aJ,aN,bn,bp,cG,cg,d,d5,dC,dG,dM,df,hA,hP,hU,hl,hx,il,kB,lv,mg,nF,pJ,pN,q4,qY,s,sM,sa,uz,wg,wm,y,y_,zU,zZz end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,J,y,E,s,I,aN,bi=a.L,a.W,a.Town,a.Hero,a.U,a.Map,a.Road,a.hash
local U,au=a.Check,s.screens
local aU={}a.Wild=aU
local function G(f)return a.T(f)end
local function aJ(l)a.note(l);return false end
local bj=zCc(7450);
local nO=zCc(7451);
aU.here=bj
local s9={p=75,a=75,f=90,h=105,H=115,m=150}local nx={p={'2BW','2BW'},a={'2BX','2BX'},f={'0DB','0DB'},h={'0DC','0DC'},H={'0DD','0DD'},m={'0DE','0DE'}}
local hA=zCc(7452);
local ap=zCc(7453);
local jd=zCc(7454);
local ek=zCc(7455);
local mR={} zZz.mR0=mR;a.on('clear',function()zZz.mR0={}end)aU.path=zCc(7456);
local nC=a.data(1430,10,10,nil)aU.spot=zCc(7457);
aU.found=zCc(7458);
aU.spotName=zCc(7459);
local lj=zCc(7460);
local hx=zCc(7461);
local DR={{'2Bs','2Bs'},{'2Bt','2Bt'},{'2Bu','2Bu'},{'2Bv','2Bv'},{'2Bw','2Bw'},{'2Bx','2Bx'}}
local k6=zCc(7462);
local nm=a.data(1440,10,10,nil)local ax=zCc(7463);
aU.acts=zCc(7464);
aU.act=zCc(7465);
local mg=a.data(1450,20,20,nil)local gz=zCc(7466);
aU.pick=zCc(7467);
local Ac=zCc(7468);
aU.answer=zCc(7469);
local bT=zCc(7470);
function aU.far(j)local B,k=bT(j);return k end
aU.start=zCc(7471);
aU.aim=zCc(7472);
aU.back=zCc(7473);
local gP=zCc(7474);
local bM=zCc(7475);
aU.walk=zCc(7476);
aU.stay=zCc(7477);
aU.rest=zCc(7478);
local xa={{'2EY','2EY'},{'2EZ','2EZ'},{'2Ea','2Ea'},
{'2Eb','2Eb'}}aU.night=zCc(7479);
local cg=zCc(7480);
aU.name=zCc(7481);
local hT=zCc(7482);
local jT=au.way
au.way=zCc(7483)
au.wild=zCc(7484)

Sim.coldEnv[7468]=function()return Ac,DR,E,G,I,J,U,a,aJ,aN,aU,ap,ax,bM,bT,bi,bj,cg,d,ek,gP,gz,hA,hT,hx,jT,jd,k6,lj,mg,nC,nO,nm,nx,s,s9,xa,y,zZz end
end

end}
