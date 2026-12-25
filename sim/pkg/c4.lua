return{function(...)
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,s,y,E,J,ag,aj,aa=a.L,a.U,a.Town,a.Hero,a.W,a.K,a.Scene,a.People
local au,W,M,P=s.screens,a.clamp,math.min,math.max
local R=a.Story and a.Story.RATE or 40
local U={}a.Civic=U
local Dz={townhall=true,court=true,police=true}
E.CAUSE.doom={'1gh','1gh'}local iw=a.data(1190,0,31,"|debate:01|m1:02|m2:03|m3:04|m4:05|m5:06|m6:07|m7:08|m8:09|m9:0A|m10:0B|m11:0C|m12:0D|m13:0E|m14:0F|m15:0G|g1:0H|g2:0I|g3:0J|g4:0K|g5:0L|g6:0M|omen:0N|come:0O|doom:0P|gwo:0Q|gw1:0R|gw2:0S|gw3:0T|green:0U|hunt:0V")local aK=a.data(1221,7,7,nil)local fP=a.data(1228,0,17,"|rail:01|road:02|dam:03|light:04|mast:05|air:06|stat:07|park:08|star:09|bridge:0A|canal:0B|cathedral:0C|opera:0D|zoo:0E|metro:0F|tv:0G|crane:0H")local e3=a.data(1245,0,13,"|rich:01|poor:02|fair:03|mon:04|econ:05|shift:06|steal:07|way:08|bribe:09|stance:0A|alive:0B|new:0C|why:0D")local function S()return a.st.hero end
local function fj()local q=a.st
local o=q.civ
if not o then o={t={},hits={},gw={},trail={},next=q.day+90,st=2,dirt=0,honor=0};q.civ=o end
return o
end
U.civ=fj
local function ac(z)local o=fj();local n=o.t[z];if not n then n={};o.t[z]=n end;return n end
local bt=zCc(4619);
local bf=zCc(3911);
local function fk(c)local f=y.pop(c);return f<150 and 1 or f<600 and 2 or f<2000 and 3 or f<6000 and 4 or 5 end
local function ld(c)return W((c.emp or 0)*35,2000,2000000)end
local bs=zCc(2339);
local iM=zCc(6951);
local hN=zCc(6952);
local a9=zCc(6953);
local fS=zCc(6954);
local iG=zCc(6955);
local oA=zCc(3912);
local gG=zCc(6956);
U.mayor=zCc(3386);
local oK=zCc(6957);
local cB=zCc(6958);
local nz={well={{'0KB','0KB'},clean=3,care=1},water={{'1mG','1mG'},clean=4,econ=6},clinic={{'00p','00p'},care=4,econ=6,build='clinic'},
patrol={{'1mH','1mH'},safe=4,econ=6},gift={{'1mI','1mI'},care=3,build='clinic'},coop={{'1mJ','1mJ'},econ=8,care=1,build='workshop'},}U.projectName=zCc(6959);
U.project=zCc(6960);
U.localBonus=zCc(6961);
local function jH(c,om)local o=y.scan(c)local g2=a.st.day//7
if not om and o.cvw==g2 then return o.cv end
local k,bK=o.n,P(o.res,1)local function cz(z)return(k[ag.by[z]]or 0)+(om and nz[om].build==z and 1 or 0)end
local function n(g)return a.hash(a.st.seed,c.id,g,3020)%3 end
local r,u=y.labour(c)
local Ci=r>0 and(r-u)*10//r or 0
local v={care=1+M(6,(cz('clinic')*3+cz('hospital')*40)*400//bK)+M(1,cz('pharmacy'))+M(1,cz('hospital'))+n(1)//2,clean=6+M(1,cz('bath'))+M(1,cz('park'))-M(3,o.prod*5//P(o.jobs,1))-(bK>3000 and 1 or 0)+n(2)-1,
safe=3+M(4,cz('police')*8*500//bK)+M(1,cz('fire'))+(bK<300 and 2 or 0)-Ci//2+n(3),road=3+(y.rail(c)and 2 or 0)+M(1,cz('depot'))+#c.cells//2+n(4)}local f9=a.Towns and a.Towns.lean(c)or 0
v.safe,v.care=v.safe-f9,v.care-f9//2
if a.Rules then a.Rules.scales(c,v)end
local hF=a.st.civ
if hF then
local X=hF.of
if X and X.c==c.id then
for g,mO in pairs(X.b)do if v[g]then v[g]=v[g]+(mO-100)//34 end end
for g,i in pairs(X.acts or{})do if v[g]then v[g]=v[g]+i[1]end end
end
if hF.hits[c.id]then v.care,v.clean,v.safe=v.care-4,v.clean-4,v.safe-3 end
for B,t in ipairs(hF.gw)do if t.c==c.id and t.e and(t.q or 10)>=4 then local bP=fP:get(t.k);if bP[7]then v[bP[7]]=v[bP[7]]+bP[8]end end end
end
if c.projects then
for B,g in ipairs({'care','clean','safe'})do v[g]=v[g]+U.localBonus(c,g)end
end
for g,w in pairs(v)do
local hX=c.service and(c.service[g]or 0)>g2 and 1 or 0
v[g]=W(w+hX+(om and nz[om][g]or 0),1,10)end
v.un=Ci
if not om then o.cv,o.cvw=v,g2 end
return v
end
U.scales=jH
local function ro(c)local o=y.scan(c)local g2=a.st.day//7
if o.ecw==g2 then return o.ec end
if a.Towns and a.Towns.gone(c)then o.ec,o.ecw=4,g2;return 4 end
local r,u=y.labour(c)local l=44+(r>0 and u*16//r or 16)+(y.rail(c)and 4 or 0)+(o.res>=1500 and 4 or 0)+(a.st.seed+c.id*37+a.year()//2*13)%41-20
local hF=a.st.civ
if hF then
if hF.hits and hF.hits[c.id]then l=l-26 end
for B,t in ipairs(hF.gw or{})do if t.c==c.id and(t.q or 10)>=4 then l=l+(t.e and fP:get(t.k)[6]or 7)end end
end
if c.projects then l=l+U.localBonus(c,'econ')end
o.ec,o.ecw=l>=66 and 1 or l>=51 and 2 or l>=39 and 3 or 4,g2
return o.ec
end
U.econ=ro
local oM=y.wage
function y.wage(c,aL)local u=ro(c);return oM(c,aL)*(u==1 and 118 or u==3 and 88 or u==4 and 75 or 100)//100 end
local BW=zCc(6962);
local function Cx(c,v)
local k,l=c.wardBase or#c.cells,a.st.seed
if k<2 then return 0 end
local n=a.hash(l,c.id,981)%100<45 and 1 or 2+a.hash(l,c.id,982)%(k-1)local f=(n+a.hash(l,c.id,983)%(k-1))%k+1
return v==n and 1 or v==f and-1 or 0
end
function U.ward(c,v)if v==1 then return d(-7191)end
local n=Cx(c,v)return a.T(e3:get(n>0 and'rich'or n<0 and'poor'or'fair')[(a.hash(a.st.seed,c.id,984)%6+v)%6+1])end
local Cw=zCc(3131);
U.wardInfo=Cw
au.wards=zCc(5636)
local jA=zCc(3647);
local function rc()local C=S().job
local g=C and y.at(a.st.towns[C.town],C.plot)return g and g.id=='townhall'and C or nil
end
local Ef=zCc(6963);
local CH=zCc(6964);
local gN
local aS=zCc(2340);
local kx=zCc(6965);
local sl
local nk={keep=function()fj().keep=a.st.day end,
warn=function()fj().warn=true end,clear=zCc(6966),loot=zCc(6967),folder=zCc(6968),save=function(i,c)bt({'1mc','1mc'},c.id)end,raze=function(i,c)sl(c,i.i,i.k)end,hpay=zCc(6969),hgive=zCc(6970),}local a7=zCc(4908);
local im=zCc(4909);
local aJ=zCc(4910);
local dI=zCc(4911);
local function fZ(j)return{function(i)local v=a7();return aJ(v.o[j][1],i)end,function(i)local v=a7()local D=v.o[j]
local ar,av=D[2],D[3]local f5=ar.q and a.rnd(100)>W(ar.q[2]+E.q(ar.q[1])*8,5,95)or ar.w=='susp'and(jA()and jA().susp or 0)>20
or ar.w=='novet'and not(S().vet or S().army)if f5 then local b=S();if ar.e then b.energy=P(0,b.energy-ar.e)end;ar,av=D[4],D[5]end
local l=dI(ar,i)return(l..' '..(av and aJ(av,i)or'')):gsub('^ ','')end,can=function(i)local v=a7()local ar,b=v and v.o[j]and v.o[j][2],S()if not ar then return end
if ar.e and b.energy<ar.e+4 then return d(-467)end
if ar.c and b.cash<ar.c*R then return a.F(d(-256),a.money(ar.c*R))end
end}end
local Ds={fZ(1),fZ(2),fZ(3),fZ(4)}local qC={t=zCc(4912),x=zCc(4913),o=setmetatable({},{__index=zCc(4914)})}
for z in('debate m1 m2 m3 m4 m5 m6 m7 m8 m9 m10 m11 m12 m13 m14 m15 g1 g2 g3 g4 g5 g6 omen come doom gwo gw1 gw2 gw3 green hunt'):gmatch('%S+')do aj.def(z,qC)end
local gV=0 zZz.gV0=gV;
local AA=zCc(3616);
local hZ=zCc(6971);
local function ri(c)return(50+fk(c)*35)*R end
local Jd=zCc(3913);
local ET=zCc(3914);
local vA=zCc(3915);
local jo=zCc(6972);
U.fall=jo
local Jb=zCc(6973);
au.hall=zCc(3916)
local nw={{'care',{'1SM','1SM'},24,3,'clinic hospital'},{'edu',{'1SN','1SN'},20,2,'school college university'},{'safe',{'1SO','1SO'},18,2,'police fire'},{'clean',{'1SP','1SP'},16,2},
{'road',{'0DG','0DG'},10,1},{'social',{'1nK','1nK'},12,3},{'keep',{'1nL','1nL'},8,1,'townhall post court club library stadium park station depot'}}local us=zCc(6974);
U.keep=zCc(4187);
local u1=zCc(6975);
local x6=zCc(6976);
local function st(c)return a.wx(oM(c,1240))end
U.salary=st
local cl,BU,nC=1,'office',{office=1,great=1} zZz.cl1=cl;zZz.BU2=BU;local function Cp(K)zZz.BU2,zZz.cl1=K,nC[K]or 1 end
function U.tab(k,K)nC[K or'great']=k end
local i9=zCc(3898);
local Bn=zCc(3387);
local ye=zCc(3388);
local CT={{'care',{'1nW','1nW'},220},{'clean',{'1nX','1nX'},190},{'safe',{'1nY','1nY'},190}}
au.office=zCc(4401)
local IA=zCc(6977);
local ze zZz.ze3=ze;
au.cvsum=zCc(3617)
local zq=zCc(6978);
local pr,uz=1,1 zZz.pr4=pr;zZz.uz5=uz;
local uy=zCc(6979);
local dx=zCc(6980);
local FE=zCc(6981);
au.flee=zCc(3648)
au.stance=zCc(5393)
local hX=zCc(2341);
local GM=zCc(6982);
local G0=zCc(2561);
local y1=zCc(5430);
local IF=zCc(6983);
local Fe=zCc(2562);
U.ruin=zCc(3389);
local xd='rail road dam light mast air stat park star bridge canal cathedral opera zoo metro tv'local gy=zCc(5431);
local ff=zCc(5432);
gN=zCc(6984)
local pH=zCc(6985);
U.keepWork=pH
local function Gb(o)local q=a.st
local bP=q.day//7
for B,t in ipairs(o.gw)do
if t.e then
local c=q.towns[t.c]
local eW,bx=pH(t),a.Towns.stateAcc and a.Towns.stateAcc(c)local d9=bx and q.towns[bx[1]].state>=eW and bx or c.gov>=eW and{c.id,'gov'}t.q=t.q or 10
if d9 then
a.pay(d9,{c.id,'folk'},eW,'upkeep')if t.q<10 and bP%4==0 then t.q=t.q+1 end
elseif bP%6==0 and t.q>0 then
t.q=t.q-1
if t.q==3 then bt({'1pJ','1pJ'},0,fP:get(t.k)[1],y.pair(c))end
end
end
end
end
local gJ=zCc(2563);
local qd=zCc(3899);
local DI={care={'1pK','1pK'},clean={'03+','03+'},safe={'1pL','1pL'},road={'1pM','1pM'}}
local zh=zCc(6986);
local pz zZz.pz6=pz;
au.great=zCc(3900)
sl=zCc(4915)
local fw=zCc(2564);
a.on('night',function()local o=a.st.civ
local b=S()if not o or b.dead then return end
local _,es=a.st.day,o.camp
if es then
if _>=es.deb and not es.done and b.town==es.c then es.done=true;aj.push('debate',{c=es.c})end
if _>=es.day then Jb(o,es)end
end
local u=o.plan
if u and _>=u.d then o.plan=nil;IF(o,b,u)end
end)a.on('week',zCc(2565))a.on('year',zCc(6987))a.on('begin',zCc(3873))local kT=au.city
au.city=zCc(3390)
s.dealsMore[#s.dealsMore+1]={{'1P-','1P-'},'hall',function()local b=a.st.hero;return b.mayor==b.town or y.has(E.town(),'office')end}s.dealsMore[#s.dealsMore+1]={{'1nI','1nI'},'great'}
s.spotMore[#s.spotMore+1]=zCc(5199)
local FR=zCc(6988);
au.tbuy=zCc(5422)

Sim.coldEnv[2341]=function()return E,M,P,R,a,aj,bf,bt,cB,fP,fk,gN,iG,ld,rc end
Sim.coldEnv[2597]=function()return BW,E,Fe,G0,GM,Gb,J,P,S,U,a,aK,aS,aa,ac,ag,aj,bs,bt,e3,ff,fj,fk,fw,gJ,gy,hX,iG,kx,ld,oK,ro,xd,y,y1,zq end
Sim.coldEnv[3109]=function()return Cx,M,P,W,ag,fk,jH,y end
Sim.coldEnv[3365]=function()return Bn,E,M,P,U,W,a,aJ,aK,aa,d,e3,jH,kT,nz,ro,s,y,ye end
Sim.coldEnv[3621]=function()return AA,E,FE,IA,J,M,P,R,S,W,a,a9,aS,ac,bf,bs,d,dx,e3,fP,fj,hZ,jA,ld,s,uy,y,zq,zZz end
Sim.coldEnv[3877]=function()return CH,Cp,E,ET,J,Jd,M,P,R,S,U,W,a,aS,aa,aj,au,bf,bs,bt,d,e3,fP,fS,ff,fj,fk,gG,gy,hN,hZ,i9,nC,oA,oK,pH,qd,rc,ri,s,vA,xd,y,zh,zZz end
Sim.coldEnv[4133]=function()return a,nw end
Sim.coldEnv[4389]=function()return Bn,CT,Cp,E,M,P,S,W,a,ag,bs,d,fj,fk,gG,hZ,i9,jH,jo,ld,nw,oA,s,st,u1,us,x6,y,ye,zZz end
Sim.coldEnv[4645]=function()return a end
Sim.coldEnv[4901]=function()return CH,Ds,E,Ef,M,P,R,S,W,a,a7,aJ,aK,aS,ag,bs,bt,d,e3,fP,fj,hN,iM,im,iw,nk,rc,y end
Sim.coldEnv[5157]=function()return Dz,S,d,s,y end
Sim.coldEnv[5413]=function()return E,FR,J,P,R,S,a,bf,bt,cB,d,e3,fP,fj,fk,iG,rc,s,y,y1 end
Sim.coldEnv[5669]=function()return Cw,E,U,a,d,s,y end
Sim.coldEnv[6949]=function()return BW,DI,E,J,M,P,R,S,U,W,a,aK,ac,ag,aj,bf,bs,bt,cB,d,dx,e3,fP,fj,gG,hN,iG,jA,jH,jo,kx,ld,nw,nz,oK,s,st,u1,us,uy,vA,x6,y end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,s,E,y,J,ag,aj,V=a.L,a.U,a.Hero,a.Town,a.W,a.K,a.Scene,a.A
local au,W,M,P,ah=s.screens,a.clamp,math.min,math.max,a.F
local fh={}a.Law=fh
local eb,s9,R=336,99999,40
local cF=a.Story and a.Story.sums or function(l)return l end
local function G(f)if type(f)~='table'then return f end return d(f[1],f[2])end
local aK=a.data(1258,0,26,"|resist:01|arson:02|murder:03|felony:04|armed:05|raid:06|raid_try:07|robbery:08|robbery_try:09|banditry:0A|extortion:0B|threats:0C|burglary:0D|illegal:0E|bribe_try:0F|bribe:0G|graft:0H|desertion:0I|carry:0J|keep:0K|confess:0L|tip:0M|theft:0N|escape:0O|treasury:0P|debt:0Q")local nt=a.data(1284,34,38,"|first:0Z|back:0a|eve:0b|acts:0c")local s5=a.data(1322,6,14,"|fine:07|soft:08|hard:09|calm:0A|sweat:0B|obj:0C|plead:0D|judge:0E")fh.CASES=s5
local function S()return a.st.hero end
local p=E.q
local dE=zCc(4357);
local function r0()return J.natOf(E.town())end
local rs=zCc(4358);
E.CAUSE.verdict={'1xD','1xD'}local aJ=zCc(6989);
local fS=zCc(6990);
local a9=zCc(6991);
fh.code=zCc(4359);
local eA=zCc(4363);
fh.span=eA
local v6=zCc(4364);
local mu=zCc(6992);
local vU=zCc(6993);
fh.open=zCc(6994);
local sU=zCc(4360);
fh.risk=zCc(4361);
fh.crime=zCc(6995);
function fh.case(bn)local cm=a.st and a.st.law
if cm then for B,o in ipairs(cm.cs)do if o.nat==bn then return o end end end
end
fh.wanted=zCc(3917);
local BE=zCc(6996);
local x8=zCc(6997);
local p3=zCc(6998);
local eW=zCc(6999);
local Ab=zCc(7000);
local bm=zCc(7001);
local ju=zCc(7002);
fh.jail=zCc(7003);
local dp=zCc(7004);
local xZ=zCc(7005);
local AG=zCc(7006);
local xK=zCc(7007);
local xT=zCc(7008);
local AF=zCc(7009);
local Eq=zCc(7010);
local Ey=zCc(7011);
local uq=zCc(7012);
local sO=zCc(7013);
local FZ=zCc(7014);
local xl={'resp',{'1xz','1xz'},'guard',{'1x+','1x+'},'days',{'1x-','1x-'}}
local dI=zCc(7015);
local function rb(a0)return setmetatable({},{__index=function(B,j)local u=a.st.scenes and a.st.scenes[1]return u and a0(u.a)[j]end})end
aj.def('jail',{t=function(i)return G(nt:get(i.k).t)end,x=function(i)return G(nt:get(i.k).x)end,
o=rb(zCc(7016))})aj.def('lawday',{t={'1y0','1y0'},
x=zCc(7017),o=rb(zCc(7018))})local cc=zCc(7169);
aj.def('lawsaid',{t={'1yF','1yF'},x=zCc(7170),
o={{{'1yH','1yH'},cc},{{'1yI','1yI'},function(i)return cc(i,true)end}}})local zE=zCc(7171);
local eZ=a.Day.one
a.Day.one=function()if S().jail then zE()else eZ()end end
local ax=V.can
V.can=function(i,j,h)if S().jail then return d(-7955),'other'end
return ax(i,j,h)end
local ae=s.home
s.home=function(ab,cJ)local b=a.st and a.st.hero
if b and b.jail and not b.dead and(not ab or ab=='town'or ab=='place'or ab=='map'or ab=='deals')then ab='prison'end
ae(ab,cJ)end
local mW=zCc(7172);
a.on('night',function()local q=a.st
local b,cm,_=q.hero,q.law,q.day
if not b or b.dead or not cm then return end
local C=b.jail
if not C then
if b.army then return end
for j=#cm.cs,1,-1 do if not b.jail then FZ(cm,j)end end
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
if C.kind=='life'then dp(C,20*eb,{'1yM','1yM'})elseif(C.kills or 0)>0 then dp(C,P(1,C.left*4//5),{'1yN','1yN'})
else dp(C,C.left<eb and 1 or C.left*3//5,{'1yO','1yO'})end
end
C.served=C.served+1
if not C.kind then C.left=C.left-1 end
local i,k,c=C.act,C.served,E.town()
if i==1 then E.fx({mood=3});if k%3==0 then C.guard=M(100,C.guard+1)end
elseif i==2 then
if c.gov>=R then a.pay({c.id,'gov'},'hero',R,'prison')end
C.guard=M(100,C.guard+1)if k%4==0 then b.skill=M(100,b.skill+1)end
elseif i==3 then E.fx({mood=2});if k%3==0 then cm.lore=M(100,cm.lore+1)end
elseif i==4 then E.fx({mood=1,health=1})elseif i==5 then C.resp=M(100,C.resp+1);if k%2==0 then C.guard=P(0,C.guard-1)end
else
C.dig=M(100,C.dig+5+p(1))if a.rnd(100)<=(C.guard<35 and 5 or 3)then
local ad=P(20,M(C.total,9000)//10)if not C.kind then C.left,C.total=C.left+ad,C.total+ad end
C.dig,C.guard,C.act=0,P(0,C.guard-25),1
aJ({'1yP','1yP'},eA(ad))end
end
if C.resp<12 and a.rnd(12)==1 then
b.health=P(8,b.health-6)E.fx({mood=-6})a.news({'1yQ','1yQ'},0)
end
if not C.kind and C.left<=0 then
b.jail=nil
if C.from then
a.pay(c.gov>=8*R and{c.id,'gov'}or'world','hero',8*R,'prison')aJ({'1yR','1yR'},y.pair(c),a.money(8*R))
else aJ({'1yS','1yS'})end
elseif _>=C.next and(C.kind or C.left>2)and aj.waiting()==0 then
local ln,fK=C.told or 0,{}for j=1,nt.n do if ln>>(j-1)&1==0 and(j<=nt.n-10 or C.served>300)and a.fresh('jl'..j,8)then fK[#fK+1]=j end end
C.next=_+7+a.rnd(6)+M(C.total,9000)//60+M(80,C.served//12)local j=fK[1]and fK[a.rnd(#fK)]if j and aj.push('jail',{k=j})then a.fresh('jl'..j,0,true)end
end
end)local b2=zCc(7173);
local gf=zCc(7174);
au.law=zCc(4362)
au.lawcode=zCc(4365)
au.plea=zCc(4627)
au.breakout=zCc(3363)
au.prison=zCc(4646)
s.dealsMore[#s.dealsMore+1]={{'1ys','1ys'},'law'}s.spotMore[#s.spotMore+1]=zCc(5200)
a.on('begin',function()a.st.law=nil end)
Sim.coldEnv[3366]=function()return S,d,uq end
Sim.coldEnv[3878]=function()return fh end
Sim.coldEnv[4390]=function()return E,G,J,M,P,S,W,a,au,d,dE,eA,eb,fh,gf,p,r0,rs,s,sU,v6,y end
Sim.coldEnv[4646]=function()return AF,AG,E,Eq,Ey,G,M,S,a,a9,b2,bm,cF,d,dE,eA,eW,eb,mW,mu,nt,s,xK,xT,xZ,y end
Sim.coldEnv[5158]=function()return G,M,P,R,S,a,cF,d,fS,s,s5,y end
Sim.coldEnv[6950]=function()return AG,Ab,BE,E,G,J,M,P,R,S,W,a,aJ,aK,ag,ah,aj,d,dE,dI,dp,eA,eW,eb,fS,fh,ju,mu,nt,p,r0,rs,s,s9,sO,sU,v6,vU,x8,xK,xT,xZ,xl,y end
Sim.coldEnv[7206]=function()return Ab,E,J,M,S,a,a9,ae,ah,aj,d,dE,eA,eW,fS,mu,p3,rs,s,y,zE end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,ag,J,y,E,V,s=a.L,a.K,a.W,a.Town,a.Hero,a.A,a.U
local W,M,P,bg=a.clamp,math.min,math.max,a.hash
local bj={}a.Towns=bj
E.CAUSE.ruin={'1zy','1zy'}local c4=a.data(1336,0,12,"|res:01|left:02|sick:03|folk:04|find:05|caught:06|night:07|raze:08|revive:09|gone:0A|back:0B|theft:0C")local function ac(c)local q=a.st
q.tl=q.tl or{}local n=q.tl[c.id]if not n then n={};q.tl[c.id]=n end
return n
end
local id=zCc(7175);
local function jH(c)return a.Civic and a.Civic.scales and a.Civic.scales(c)end
local hr=zCc(3357);
local nu={mine='m',sawmill='w',fishery='f'}function bj.dry(c,z)local K=nu[z];return K and hr(c,K)<=0 end
bj.left=zCc(5201);
local EI=y.build
y.build=zCc(3874);
local ck=zCc(7176);
local Fg=zCc(7177);
local Ip=zCc(7178);
bj.outbreak=zCc(7179);
function bj.sick(c)local n=a.st.tl and a.st.tl[c.id];return n and n.sick and n.sk or nil end
local function Io(c,n,b)if not n.sick then return end
n.sick=n.sick-1
if n.sick<=0 then n.sick=nil;return end
if b and b.town==c.id and not b.ill and not b.dead and not b.jail and a.rnd(100)<=W(16-b.health//10,3,14)then
b.ill={sev=2,days=0,len=10}a.news({'1+v','1+v'},c.id,c4:get('sick')[n.sk][1])
if a.Body then a.Body.stop=a.T(c4:get('sick')[n.sk][1])end
end
end
function bj.tax(c)local X=a.st.civ and a.st.civ.of
if X and X.c==c.id and X.tax then return X.tax end
return c.tax or 10
end
function y.pull(c)return W(100-(bj.tax(c)-10)*8,40,140)end
function bj.lean(c)
local u=a.Civic and a.Civic.econ and a.Civic.econ(c)return u==4 and 2 or u==3 and 1 or 0
end
local IN=zCc(7180);
local E2=zCc(2566);
local pH=zCc(7181);
local function kj(o)return o.prod+o.trade==0 end
local function FN(c,n)local o=y.scan(c)if not n.gone and kj(o)and o.res<=3 and#c.plots>0 and(o.shut+o.ruins)>0 then
n.gone,n.razed=a.year(),nil
local i,e=bg(a.st.seed,c.id,8811)%6+1,bg(a.st.seed,c.id,8812)%6+1
n.who=o.res>0 and(i==e and tostring(i)or i..','..e)or(bg(a.st.seed,c.id,8813)%2==0 and'5'or nil)id(c4:get('gone'),c,y.pair(c))if ck(c)then a.Echo.push('tl_empty',{})end
elseif n.gone and not(kj(o)and o.res<=3)then
n.gone,n.who,n.razed=nil,nil,nil
id(c4:get('back'),c,y.pair(c))end
end
function bj.gone(c)local n=a.st and a.st.tl and a.st.tl[c.id];return n and n.gone end
local Gn=y.leave
y.leave=zCc(3875);
local FO=zCc(7182);
local iE,tU={},nil
local function yK()iE,tU={},nil end
a.on('begin',yK);a.on('clear',yK)
function bj.capital(c)if tU~=a.st then iE,tU={},a.st end
local bn=c.nat or 1
local o=iE[bn]if o==nil then
o=false
for B,h in ipairs(a.st.towns)do if h.cap and(h.nat or 1)==bn then o=h end end
iE[bn]=o
end
return o or nil
end
function bj.people(c)local n=ac(c)
if not n.np or n.npy~=a.year()then
local k,bn=0,c.nat or 1
for B,h in ipairs(a.st.towns)do if(h.nat or 1)==bn then k=k+y.pop(h)end end
n.np,n.npy=k,a.year()end
return n.np
end
function bj.market(c)local n=ac(c)local A=a.st.day//28
if n.mm==A then return n.mr,n.mk and a.st.towns[n.mk],n.mkm,n.mrl end
local bK,al,o7,q2=y.pop(c),nil,0,false
for B,bF in ipairs(J.roadsOf(c.id))do
local D=a.st.towns[bF[1]==c.id and bF[2]or bF[1]]local cD=y.pop(D)if cD>bK and(not al or cD*100//(bF[3]+20)>y.pop(al)*100//(o7+20))then al,o7,q2=D,bF[3],bF[4]==1 end
end
local dd
if not al then
dd=#J.roadsOf(c.id)==0 and 40 or(y.rail(c)or c.cap)and 100 or 94
elseif q2 then dd=96
else
dd=W(92-o7//4+(a.year()>=1928 and 4 or 0),50,92)local hk=a.month()if hk==3 or hk==4 then dd=dd-15 end
end
n.mm,n.mr,n.mk,n.mkm,n.mrl=A,dd,al and al.id or nil,o7,q2
return dd,al,o7,q2
end
local kF,qF={},nil zZz.kF0=kF;
a.on('begin',function()zZz.kF0,qF={},nil end);a.on('clear',function()zZz.kF0,qF={},nil end)local function wq(z)local q=a.st
if qF~=q then zZz.kF0,qF={},q end
local b=q and q.hero
local X=q and q.civ and q.civ.of
return b and(b.town==z or X and X.c==z)end
local vu=a.pay
function a.pay(aQ,as,N,aR)vu(aQ,as,N,aR)if not a.st then return end
for dQ=1,2 do
local i=dQ==1 and aQ or as
if type(i)=='table'and i[2]=='gov'and wq(i[1])then
local n=zZz.kF0[i[1]]if not n then n={};zZz.kF0[i[1]]=n end
do
local mN=n.lg
if not mN then mN={};n.lg=mN end
local K=(dQ==1 and'-'or'+')..aR
local o=(mN[K..'_c']or 0)+N
mN[K]=(mN[K]or 0)+o//100
mN[K..'_c']=o%100
end
end
end
end
local Jf=y.week
function y.week(c,dS)if not dS then
if wq(c.id)then local n=zZz.kF0[c.id]or{};zZz.kF0[c.id]=n;n.lw,n.lg=n.lg,{}else zZz.kF0[c.id]=nil end
end
return Jf(c,dS)end
local Ea=a.data(1348,0,14,"|project:01|tax:02|wages:03|upkeep:04|state:05|subsidy:06|remit:07|services:08|land:09|fine:0A|build:0B|repair:0C|loan:0D|rules:0E")
bj.ledger=zCc(3391);
a.on('week',function()local q=a.st
if not q or not q.towns then return end
local b=q.hero
for B,c in ipairs(q.towns)do
local n=ac(c)Io(c,n,b)
FN(c,n)end
local c=q.towns[b and b.town or 0]if c then E2(c,b)end
end)a.on('year',zCc(7183))local function Bq(c)local A=a.month()local oj=a.winter()and 125 or(A>=8 and A<=10)and 85 or 100
local n=a.st.tl and a.st.tl[c.id]if n and n.sick then oj=oj+20 end
return oj
end
for B,z in ipairs{'buy_food','meal'}do
local i=V.by[z]if i then
local aL=i.cost
i.cost=function(c,j)local o=type(aL)=='function'and aL(c,j)or aL;return o*Bq(c or E.town())//100 end
end
end
local ud=zCc(5202);
local nR=zCc(7184);
local function aI(z,ab,eJ)eJ.id,eJ.cat,eJ.name=z,'ruin',ab
eJ.mins,eJ.cost,eJ.tire=eJ.mins or 0,0,eJ.tire or 0
eJ.from,eJ.to=eJ.from or 0,eJ.to or a.DAY+1
V.by[z]=eJ
return eJ
end
local b8=zCc(7185);
aI('ruin_look',{'1-C','1-C'},{mins=120,tire=15,from=60,to=780,
test=zCc(5387),run=zCc(7186)})aI('ruin_sleep',{'1-F','1-F'},{
test=zCc(5388),run=zCc(7187)})aI('ruin_folk',{'1-H','1-H'},{mins=90,from=180,to=780,
test=zCc(7188),run=zCc(7189)})
local mZ=zCc(5389);
local cf=zCc(3392);
local kT=s.screens.city
s.screens.city=zCc(3393)
s.spotMore[#s.spotMore+1]=zCc(5203)
local ny=a.data(1362,0,8,"|why:01|w:02|s:03|c:04|h:05|f:06|t:07|n:08")local pS=zCc(3876);
local z3=zCc(3121);
a.on('begin',z3)s.journalTabs=s.journalTabs or{}s.journalTabs[#s.journalTabs+1]={{'1-u','1-u'},zCc(3122)}
Sim.coldEnv[2599]=function()return M,P,a,c4,jH end
Sim.coldEnv[3111]=function()return J,a,bg,c4,ny,pS,y,z3 end
Sim.coldEnv[3367]=function()return Bq,E,Ea,V,a,ac,bg,bj,c4,cf,d,kT,mZ,nu,wq,y,zZz end
Sim.coldEnv[3879]=function()return EI,Gn,J,a,ag,bj,kj,nu,pH,y end
Sim.coldEnv[5159]=function()return P,V,a,bj,c4,d,hr,mZ,nu,ud,y end
Sim.coldEnv[5415]=function()return V,a,d,s,ud end
Sim.coldEnv[7207]=function()return E,FO,Fg,IN,Ip,J,M,P,W,a,ac,ag,b8,bg,bj,c4,ck,d,hr,id,jH,nR,y end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,s,E,y,J,aj=a.L,a.U,a.Hero,a.Town,a.W,a.Scene
local G,ah,W,P,M,ai=a.T,a.F,a.clamp,math.max,math.min,a.rnd
local R=a.Story and a.Story.RATE or 40
local au=s.screens
local function S()return a.st.hero end
local function dZ(k)return ai(100)<=k end
local p=E.q
local ak=a.data(1370,0,30,"|rank:01|part:02|med:03|ends:04|maim:05|kind:06|foe:07|style:08|inst:09|songk:0A|names:0B|ta:0C|tb:0D|hall:0E|good:0F|bad:0G|maimed:0H|pension_first:0I|army_call:0J|draft:0K|patrol:0L|ring_fix:0M|bd_fight:0N|bd_fan:0O|bd_crit:0P|bd_lost:0Q|bd_radio:0R|bd_twin:0S|bd_offer:0T|bd_yard:0U")local function dc()local q=a.st
local A=q.mil
if not A then A={dr=0,rw=0,rl=0,rr={0,0,0},rlast=-9,rch={},rwon=0};q.mil=A end
return A
end
local function lP()local q=a.st
local A=q and q.mil
local x=A and A.f
return x and x.war and q.hero and not q.hero.dead and x or nil
end
local function bf(z,k)a.Self.fame(z,k)end
local cT=zCc(7190);
local b5=zCc(7191);
local eo=zCc(7192);
local fz=zCc(7193);
local iG=zCc(7194);
local nP=zCc(4660);
local iq=zCc(7195);
local fS=zCc(7196);
local a9=zCc(4661);
local function vp(t,h,m,i,e)local o=i*2//3
t:polyline({h-i,m,h-o,m-e,h+o,m-e,h+i,m,h+o,m+e,h-o,m+e,h-i,m})end
local o3=zCc(7197);
local pP=zCc(7198);
local ar=zCc(7199);
local kG={}a.Maim=kG
local di=a.BodyParts
local aK={arm={'arms',2},leg={'legs',2},lame={'legs',1},blind={'eyes',3},deaf={'ears',2}}
local Cc=zCc(7200);
local cz=zCc(5390);
kG.has=cz
function kG.any()return di.marked(S())end
kG.unfit=zCc(5663);
local aS
kG.give=zCc(7201);
local jr=zCc(7202);
local vm=E.unfit
function E.unfit(bT,c,bq)return kG.unfit(bT)or vm(bT,c,bq)end
E.CAUSE.war={'23A','23A'}local El=zCc(7203);
local to={420,560,900,1400,1900}local function gW(n)return ak:get('rank')[n]end
local function ky()
local q,A=a.st,dc()local bb=a.Press and a.Press.active('war',q.hero.town)if not bb then return end
local r=A.w
if not r or r.at~=bb.at or r.d0~=bb.left+q.day//7 then
local gE=q.nn or 1
local i=J.natOf(q.towns[bb.at]or E.town())r={at=bb.at,d0=bb.left+q.day//7,a=i,b=gE>1 and(i+a.hash(q.seed,bb.at,q.day,89)%(gE-1))%gE+1 or 0,tilt=0}
A.w=r
end
return r
end
local function tG(bn)local r=ky()return r and(r.b==0 or r.a==bn or r.b==bn)and r or nil
end
local un=zCc(7204);
local function hL()dc().f=nil;S().army=nil end
local hb=zCc(7205);
local FI=zCc(7206);
local Ex=zCc(7207);
local ae=zCc(7208);
local E9=zCc(7209);
local Fn=zCc(7210);
local I_=zCc(7211);
au.front=zCc(3841)
local r2=s.go
function s.go(ab,cJ)if lP()and ab~='front'and ab~='scene'and ab~='menu'and not s.bare[ab]then
local an=s.stack[#s.stack]
if an and an[1]=='front'then return end
ab,cJ='front',nil
end
return r2(ab,cJ)end
local G5=a.Day.live
function a.Day.live(k,kv)local x=lP()if not x then
G5(k,kv)if lP()then s.home('front')end
return
end
local q,b=a.st,a.st.hero
local E4=q.day
for B=1,k do
if q.day>=x.at or x.over or b.dead then break end
b.food,b.ill=100,nil
if b.health<45 then b.health=45 end
E.night('ward')end
if b.dead then a.forget();s.home('dead');return end
a.save()a.note(ah(d(-8459),q.day-E4))
end
local qO={{'sport dance',70,100,5,5,7},{'sport dance drink',50,80,8,5,3},{'drink',130,300,6,5,5}}local zn=zCc(4662);
local AV=zCc(4663);
local Bf=zCc(4664);
local HU=zCc(4665);
local yY=zCc(7212);
local y4={}au.ring=zCc(4666)
local cl,bI,gv=1,nil,nil zZz.cl0=cl;zZz.bI1=bI;zZz.gv2=gv;
local function lE()return a.st.band end
local mM=zCc(7213);
local bV=zCc(7214);
local A1=zCc(7215);
local b2=zCc(7216);
local al=zCc(7217);
local FU=zCc(7218);
local yu=zCc(7219);
local Hw=zCc(7220);
local vx=zCc(7221);
local HN=zCc(7222);
local re=zCc(7223);
local HM=zCc(7224);
local oq=zCc(7225);
local ok=zCc(7226);
local a3=zCc(7227);
local co=zCc(3142);
local IG=zCc(7228);
au.band=zCc(3329)
local wF={'bd_fight:g','bd_fan','bd_crit','bd_lost','bd_radio:r','bd_twin:b','bd_offer:gb','bd_yard'}local a7=zCc(7229);
local aJ=zCc(7230);
local DQ={go=function()return un(true)end,quit=function()hL();dc().mil=nil end,
hide=zCc(7231),run=zCc(7232),
fixtake=zCc(7233),fixno=function()return not dZ(33-p(6)*5)end,fixwin=zCc(7234),radio=zCc(7235),letgo=zCc(7236),}local Eo=zCc(7237);
local function fZ(j)return{function(i)return aJ(a7(i).o[j][1],i)end,function(i)return Eo(i,j)end,can=function(i)
local D=a7(i).o[j]if D[2]and D[2].cash and S().cash<-D[2].cash*R then return d(-226)end
if D.sp=='run'and(a.st.nn or 1)<2 then return d(-8574)end
end}end
local mi={fZ(1),fZ(2),fZ(3)}local function eJ(z,k)aj.def(z,{t=function(i)return G(a7(i).t)end,x=function(i)return aJ(a7(i).x,i)end,o={table.unpack(mi,1,k)}})end
eJ('draft',3);eJ('army1',1);eJ('army2',2);eJ('army3',3)
aS=zCc(7238)
local Jg=zCc(7239);
a.on('week',zCc(2567))a.on('begin',zCc(3877))s.dealsMore[#s.dealsMore+1]={{'23m','23m'},'front',function()return a.st.mil and a.st.mil.f~=nil end}
s.dealsMore[#s.dealsMore+1]={{'24W','24W'},'ring'}s.dealsMore[#s.dealsMore+1]={{'1Ih','1Ih'},'band'}s.spotMore[#s.spotMore+1]=zCc(5204)
a.Army={front=lP,war=tG}
Sim.coldEnv[2600]=function()return E,J,Jg,M,P,R,a,aS,ai,aj,b5,cT,cz,dc,fz,hL,iG,kG,ky,tG,to,y end
Sim.coldEnv[3112]=function()return a,lE,s,vp end
Sim.coldEnv[3368]=function()return A1,E,FU,G,HM,HN,Hw,IG,J,P,R,S,a,a3,ah,ak,b2,cT,co,d,lE,nP,ok,oq,pP,re,s,vx,y,yu,zZz end
Sim.coldEnv[3880]=function()return E,E9,Ex,Fn,G,I_,S,a,ae,ah,ak,d,dc,fS,gW,iq,nP,p,s,to,y,zZz end
Sim.coldEnv[4648]=function()return AV,Bf,E,G,HU,M,P,R,S,a,a9,ak,d,dc,di,nP,p,qO,s,y,y4,yY,zn end
Sim.coldEnv[5160]=function()return A1,El,G,J,S,a,ak,cz,d,dc,di,lE,s,tG,to,un,y,zZz end
Sim.coldEnv[5416]=function()return S,aK,di end
Sim.coldEnv[5672]=function()return S,di end
Sim.coldEnv[7208]=function()return AV,Bf,Cc,DQ,E,FI,G,J,M,P,R,S,W,a,a3,a7,aJ,aK,aS,ah,ai,aj,ak,al,ar,b2,b5,bV,bf,cT,cz,d,dZ,dc,di,eo,fS,fz,gW,hL,hb,iG,iq,jr,kG,ky,lE,lP,mM,nP,o3,p,pP,qO,s,un,vp,wF,y,yu,zn end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,y,E,s,V=a.L,a.Town,a.Hero,a.U,a.A
local W,P,bg=a.clamp,math.max,a.hash
local aM={}a.Rules=aM
local e3={{'drink',1900,0,1,0,1,-4,-3,-4,0,0,-10},{'smoke',1920,0,1,1,0,-1,-2,-3,0,-10,0},{'dry',1910,1950,1,0,-2,-10,-6,-8,0,0,30},
{'curfew',1900,0,0,0,2,-4,-5,-5,0,0,-40},{'sunday',1900,0,0,0,0,-3,1,2,0,0,0},{'vacc',1900,0,1,0,0,0,-2,-3,200,-50,0},{'lamps',1900,0,0,0,1,1,2,2,300,0,-25},{'meals',1920,0,1,0,0,0,3,3,400,0,0},{'casino',1900,0,0,0,-1,5,-1,-2,-150,0,20},{'vendors',1900,0,0,-1,0,3,1,2,0,0,5},
{'dogs',1900,0,0,1,0,0,0,-1,50,-5,0},{'quiet',1900,0,0,0,0,-2,1,1,0,0,0},}local h2={}for g,u in ipairs(e3)do h2[u[1]]=g end
local c4=a.data(1400,0,12,"|drink:01|smoke:02|dry:03|curfew:04|sunday:05|vacc:06|lamps:07|meals:08|casino:09|vendors:0A|dogs:0B|quiet:0C")local function by(c,z)return c.rul and c.rul[z]end
local gy=zCc(7240);
function aM.on(c,z)return by(c,z)~=nil end
function aM.scales(c,v)if not c.rul then return end
for z in pairs(c.rul)do
local u=e3[h2[z]]
if u then v.care,v.clean,v.safe=v.care+u[4],v.clean+u[5],v.safe+u[6]end
end
end
local CQ={trade=7,sick=11,crime=12}function aM.pct(c,bU)local k,nS=100,CQ[bU]if bU=='trade'and c.projects then k=k+a.Civic.localBonus(c,'econ')end
if not c.rul then return k end
for z in pairs(c.rul)do local u=e3[h2[z]];if u then k=k+u[nS]end end
return P(10,k)end
local Cd=a.Towns.trade
a.Towns.trade=function(c)return aM.pct(c,'trade')*(Cd and Cd(c)or 100)//100 end
local q8=V.can
function V.can(i,j,h)if i.tag=='drink'and a.st and a.st.hero and by(E.town(),'dry')then return d(-8644),'other'end
return q8(i,j,h)end
local tS=zCc(7241);
local k_=zCc(7242);
a.on('week',zCc(2568))a.on('year',zCc(7243))local b1=zCc(3394);
s.screens.rules=zCc(4673)
local vl=s.screens.office
s.screens.office=zCc(4402)
local kT=s.screens.city
s.screens.city=zCc(3395)

Sim.coldEnv[2601]=function()return P,a,e3,h2,y end
Sim.coldEnv[3369]=function()return E,a,b1,by,c4,d,e3,kT end
Sim.coldEnv[4393]=function()return a,d,s,vl end
Sim.coldEnv[4649]=function()return W,a,by,c4,d,e3,gy,k_,tS,y end
Sim.coldEnv[7209]=function()return a,bg,by,c4,e3,gy,k_,tS,y end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,J,y,E,V,s,I,bg,W=a.L,a.W,a.Town,a.Hero,a.A,a.U,a.Map,a.hash,a.clamp
local au,M,P=s.screens,math.min,math.max
local R=a.Story and a.Story.RATE or 40
local aM={}a.Road=aM
local f6,cl=nil,1 zZz.f60=f6;zZz.cl1=cl;
E.CAUSE.road={'27M','27M'}
local G=zCc(5437);
local cF=zCc(7244);
local function aJ(l)a.note(l);return false end
local function by()local q=a.st
if zZz.f60 and zZz.f60.st~=q then zZz.f60=nil end
local b=q and q.hero
if not b or b.dead then return end
if q.way and(b.jail or b.army)then q.way=nil end
return zZz.f60 or q.way
end
local fS=zCc(7245);
aM.wheels=zCc(5447);
local ih=aM.wheels
local wl=zCc(7246);
local lq=zCc(7247);
local mc=a.data(1412,18,18,nil)local Dv={{'290','290'},{'291','291'},{'292','292'},{'293','293'},{'294','294'}}
local dI=zCc(7248);
local BX=zCc(7249);
local function hM(r)return a.st.roads[r.r]end
local dC=zCc(7250);
local da=zCc(7251);
local pF=zCc(7252);
local bm=zCc(7253);
local Bt=zCc(7254);
local xz={per=0,add=0,fare=0,tire=0}local qU=zCc(7255);
local pJ=zCc(7256);
local iz={{'297','297'},{'21T','21T'},{'298','298'},{'21N','21N'},{'299','299'}}local tt,wD,C1={100,110,115,130,120},{0,4,6,8,11},{140,230,270,290,380}
local hx=zCc(7257);
local Ek=zCc(7258);
local d_=zCc(7259);
local gN=zCc(7260);
local kx=zCc(7261);
aM.start=zCc(7262);
local Ch=zCc(7263);
aM.stop=zCc(7264);
aM.go=zCc(7265);
local BD=zCc(7266);
local q0=zCc(7267);
aM.answer=zCc(7268);
aM.rest=zCc(7425);
aM.night=zCc(7426);
aM.service=zCc(7427);
aM.onward=zCc(7428);
local qN={} zZz.qN2=qN;a.on('begin',function()zZz.qN2={}end);a.on('clear',function()zZz.qN2,zZz.f60={},nil end)local dd=zCc(5438);
local zR=zCc(7429);
local nD={{'bus','depot',{'29s','29s'},'bus',{'29t','29t'}},
{'train','station',{'29u','29u'},'train',{'29v','29v'}},{'ship','port',{'29w','29w'},'sea',{'29x','29x'}},{'air',nil,{'29y','29y'},'plane',{'29z','29z'}}}
local sK=zCc(5439);
aM.ticket=sK
local Id=zCc(7430);
local wf=zCc(7431);
aM.travel=zCc(7432);
aM.buy=zCc(7433);
local hi=zCc(5449);
aM.lift=zCc(7434);
local yZ=zCc(7435);
local dy=zCc(7436);
local ES,a7=a.Story.tick,a.Scene.tick
function a.Story.tick()if not(by()and zZz.f60)then return ES()end end
function a.Scene.tick()if not(by()and zZz.f60)then return a7()end end
aM.tick=zCc(7437);
local IC=zCc(7438);
local ux=zCc(7439);
s.heavy.way=zCc(7440)
local hu=zCc(7441);
local r8=zCc(7442);
local cf=zCc(7443);
local DJ={{'2A5','2A5'},{'2A6','2A6'},{'2A7','2A7'},{'2A8','2A8'},
{'2A9','2A9'},{'2AA','2AA'},{'2AB','2AB'},
{'2AC','2AC'},{'2AD','2AD'},{'2AE','2AE'}}
local hR=zCc(7444);
local FA=zCc(7445);
local hQ=zCc(7446);
au.way=zCc(5637)
au.roadrules=zCc(4667)
au.trip=zCc(5448)
au.tickets=zCc(5440)
local ae=s.home
function s.home(ab,cJ)if by()and not s.bare[ab or'town']then ab,cJ='way',nil end
return ae(ab,cJ)end
local cQ=a.Day.live
function a.Day.live(k,kv)if zZz.f60 then if zZz.f60.st==a.st then return dy()end zZz.f60=nil end
if by()then return(a.st.way.at and a.Wild or aM).night()end
return cQ(k,kv)end
aM.apply,aM.tally,aM.arrive,aM.lookAt,aM.RATE,aM.SKY,aM.SLOW=dI,BX,qU,pJ,R,iz,tt
a.on('begin',zCc(3878))
Sim.coldEnv[3882]=function()return a,zZz end
Sim.coldEnv[4650]=function()return d end
Sim.coldEnv[5418]=function()return E,G,J,M,P,R,W,a,aJ,aM,au,bg,by,cF,d,dd,hi,ih,lq,nD,s,sK,wl,y,zZz end
Sim.coldEnv[5674]=function()return by,d,hQ,s end
Sim.coldEnv[7210]=function()return BD,BX,Bt,C1,Ch,E,G,I,J,M,P,R,V,W,a,aJ,bg,bm,by,d,dC,dI,d_,da,fS,gN,hM,hx,ih,iz,kx,lq,mc,pF,pJ,q0,qU,s,tt,wD,xz,y,zZz end
Sim.coldEnv[7466]=function()return BD,DJ,Dv,E,Ek,FA,G,I,IC,Id,J,M,P,R,V,W,a,aJ,aM,bm,by,cF,cf,d,dC,d_,dd,dy,hM,hR,hi,hu,hx,ih,kx,lq,mc,nD,pF,pJ,qU,r8,s,sK,ux,wf,wl,y,yZ,zR,zZz end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,J,y,E,s,I,aM,bg=a.L,a.W,a.Town,a.Hero,a.U,a.Map,a.Road,a.hash
local U,au=a.Check,s.screens
local aU={}a.Wild=aU
local function G(f)return a.T(f)end
local function aJ(l)a.note(l);return false end
local bh=zCc(7447);
local nM=zCc(7448);
aU.here=bh
local s7={p=75,a=75,f=90,h=105,H=115,m=150}local nv={p={'2BW','2BW'},a={'2BX','2BX'},f={'0DB','0DB'},h={'0DC','0DC'},H={'0DD','0DD'},m={'0DE','0DE'}}
local hx=zCc(7449);
local ap=zCc(7450);
local ja=zCc(7451);
local ed=zCc(7452);
local mP={} zZz.mP0=mP;a.on('clear',function()zZz.mP0={}end)aU.path=zCc(7453);
local nA=a.data(1430,10,10,nil)aU.spot=zCc(7454);
aU.found=zCc(7455);
aU.spotName=zCc(7456);
local le=zCc(7457);
local hu=zCc(7458);
local DO={{'2Bs','2Bs'},{'2Bt','2Bt'},{'2Bu','2Bu'},{'2Bv','2Bv'},{'2Bw','2Bw'},{'2Bx','2Bx'}}
local k1=zCc(7459);
local nk=a.data(1440,10,10,nil)local ax=zCc(7460);
aU.acts=zCc(7461);
aU.act=zCc(7462);
local mc=a.data(1450,20,20,nil)local gy=zCc(7463);
aU.pick=zCc(7464);
local z9=zCc(7465);
aU.answer=zCc(7466);
local bS=zCc(7467);
function aU.far(j)local B,k=bS(j);return k end
aU.start=zCc(7468);
aU.aim=zCc(7469);
aU.back=zCc(7470);
local gN=zCc(7471);
local bL=zCc(7472);
aU.walk=zCc(7473);
aU.stay=zCc(7474);
aU.rest=zCc(7475);
local w9={{'2EY','2EY'},{'2EZ','2EZ'},{'2Ea','2Ea'},
{'2Eb','2Eb'}}aU.night=zCc(7476);
local cf=zCc(7477);
aU.name=zCc(7478);
local hQ=zCc(7479);
local jP=au.way
au.way=zCc(7480)
au.wild=zCc(7481)

Sim.coldEnv[7467]=function()return DO,E,G,I,J,U,a,aJ,aM,aU,ap,ax,bL,bS,bg,bh,cf,d,ed,gN,gy,hQ,hu,hx,jP,ja,k1,le,mc,nA,nM,nk,nv,s,s7,w9,y,z9,zZz end
end

end}
