return{function(...)
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,s,y,E,J,ag,aj,ab=a.L,a.U,a.Town,a.Hero,a.W,a.K,a.Scene,a.People
local at,V,M,P=s.screens,a.clamp,math.min,math.max
local R=a.Story and a.Story.RATE or 40
local U={}a.Civic=U
local Dk={townhall=true,court=true,police=true}
E.CAUSE.doom={'1gh','1gh'}local iw=a.data(1190,0,31,"|debate:01|m1:02|m2:03|m3:04|m4:05|m5:06|m6:07|m7:08|m8:09|m9:0A|m10:0B|m11:0C|m12:0D|m13:0E|m14:0F|m15:0G|g1:0H|g2:0I|g3:0J|g4:0K|g5:0L|g6:0M|omen:0N|come:0O|doom:0P|gwo:0Q|gw1:0R|gw2:0S|gw3:0T|green:0U|hunt:0V")local aK=a.data(1221,7,7,nil)local fO=a.data(1228,0,17,"|rail:01|road:02|dam:03|light:04|mast:05|air:06|stat:07|park:08|star:09|bridge:0A|canal:0B|cathedral:0C|opera:0D|zoo:0E|metro:0F|tv:0G|crane:0H")local e2=a.data(1245,0,13,"|rich:01|poor:02|fair:03|mon:04|econ:05|shift:06|steal:07|way:08|bribe:09|stance:0A|alive:0B|new:0C|why:0D")local function S()return a.st.hero end
local function fj()local q=a.st
local o=q.civ
if not o then o={t={},hits={},gw={},trail={},next=q.day+90,st=2,dirt=0,honor=0};q.civ=o end
return o
end
U.civ=fj
local function ac(z)local o=fj();local n=o.t[z];if not n then n={};o.t[z]=n end;return n end
local bs=zCc(4619);
local bf=zCc(3911);
local function fk(c)local f=y.pop(c);return f<150 and 1 or f<600 and 2 or f<2000 and 3 or f<6000 and 4 or 5 end
local function lb(c)return V((c.emp or 0)*35,2000,2000000)end
local br=zCc(2339);
local iM=zCc(6947);
local hN=zCc(6948);
local a9=zCc(6949);
local fS=zCc(6950);
local iG=zCc(6951);
local oy=zCc(3912);
local gG=zCc(6952);
U.mayor=zCc(3386);
local oI=zCc(6953);
local cz=zCc(6954);
local nx={well={{'0KB','0KB'},clean=3,care=1},water={{'1mG','1mG'},clean=4,econ=6},clinic={{'00p','00p'},care=4,econ=6,build='clinic'},
patrol={{'1mH','1mH'},safe=4,econ=6},gift={{'1mI','1mI'},care=3,build='clinic'},coop={{'1mJ','1mJ'},econ=8,care=1,build='workshop'},}U.projectName=zCc(6955);
U.project=zCc(6956);
U.localBonus=zCc(6957);
local function jD(c,ok)local o=y.scan(c)local g3=a.st.day//7
if not ok and o.cvw==g3 then return o.cv end
local k,bK=o.n,P(o.res,1)local function cx(z)return(k[ag.by[z]]or 0)+(ok and nx[ok].build==z and 1 or 0)end
local function n(g)return a.hash(a.st.seed,c.id,g,3020)%3 end
local r,u=y.labour(c)
local B5=r>0 and(r-u)*10//r or 0
local v={care=1+M(6,(cx('clinic')*3+cx('hospital')*40)*400//bK)+M(1,cx('pharmacy'))+M(1,cx('hospital'))+n(1)//2,clean=6+M(1,cx('bath'))+M(1,cx('park'))-M(3,o.prod*5//P(o.jobs,1))-(bK>3000 and 1 or 0)+n(2)-1,
safe=3+M(4,cx('police')*8*500//bK)+M(1,cx('fire'))+(bK<300 and 2 or 0)-B5//2+n(3),road=3+(y.rail(c)and 2 or 0)+M(1,cx('depot'))+#c.cells//2+n(4)}local f8=a.Towns and a.Towns.lean(c)or 0
v.safe,v.care=v.safe-f8,v.care-f8//2
if a.Rules then a.Rules.scales(c,v)end
local hF=a.st.civ
if hF then
local X=hF.of
if X and X.c==c.id then
for g,mM in pairs(X.b)do if v[g]then v[g]=v[g]+(mM-100)//34 end end
for g,i in pairs(X.acts or{})do if v[g]then v[g]=v[g]+i[1]end end
end
if hF.hits[c.id]then v.care,v.clean,v.safe=v.care-4,v.clean-4,v.safe-3 end
for B,t in ipairs(hF.gw)do if t.c==c.id and t.e and(t.q or 10)>=4 then local bP=fO:get(t.k);if bP[7]then v[bP[7]]=v[bP[7]]+bP[8]end end end
end
if c.projects then
for B,g in ipairs({'care','clean','safe'})do v[g]=v[g]+U.localBonus(c,g)end
end
for g,w in pairs(v)do
local hX=c.service and(c.service[g]or 0)>g3 and 1 or 0
v[g]=V(w+hX+(ok and nx[ok][g]or 0),1,10)end
v.un=B5
if not ok then o.cv,o.cvw=v,g3 end
return v
end
U.scales=jD
local function rl(c)local o=y.scan(c)local g3=a.st.day//7
if o.ecw==g3 then return o.ec end
if a.Towns and a.Towns.gone(c)then o.ec,o.ecw=4,g3;return 4 end
local r,u=y.labour(c)local l=44+(r>0 and u*16//r or 16)+(y.rail(c)and 4 or 0)+(o.res>=1500 and 4 or 0)+(a.st.seed+c.id*37+a.year()//2*13)%41-20
local hF=a.st.civ
if hF then
if hF.hits and hF.hits[c.id]then l=l-26 end
for B,t in ipairs(hF.gw or{})do if t.c==c.id and(t.q or 10)>=4 then l=l+(t.e and fO:get(t.k)[6]or 7)end end
end
if c.projects then l=l+U.localBonus(c,'econ')end
o.ec,o.ecw=l>=66 and 1 or l>=51 and 2 or l>=39 and 3 or 4,g3
return o.ec
end
U.econ=rl
local oK=y.wage
function y.wage(c,aL)local u=rl(c);return oK(c,aL)*(u==1 and 118 or u==3 and 88 or u==4 and 75 or 100)//100 end
local BJ=zCc(6958);
local function Ck(c,v)
local k,l=c.wardBase or#c.cells,a.st.seed
if k<2 then return 0 end
local n=a.hash(l,c.id,981)%100<45 and 1 or 2+a.hash(l,c.id,982)%(k-1)local f=(n+a.hash(l,c.id,983)%(k-1))%k+1
return v==n and 1 or v==f and-1 or 0
end
function U.ward(c,v)if v==1 then return d(-7191)end
local n=Ck(c,v)return a.T(e2:get(n>0 and'rich'or n<0 and'poor'or'fair')[(a.hash(a.st.seed,c.id,984)%6+v)%6+1])end
local Cj=zCc(3131);
U.wardInfo=Cj
at.wards=zCc(5637)
local jx=zCc(3647);
local function q9()local C=S().job
local g=C and y.at(a.st.towns[C.town],C.plot)return g and g.id=='townhall'and C or nil
end
local D0=zCc(6959);
local Cu=zCc(6960);
local gN
local aQ=zCc(2340);
local ku=zCc(6961);
local sj
local ni={keep=function()fj().keep=a.st.day end,
warn=function()fj().warn=true end,clear=zCc(6962),loot=zCc(6963),folder=zCc(6964),save=function(i,c)bs({'1mc','1mc'},c.id)end,raze=function(i,c)sj(c,i.i,i.k)end,hpay=zCc(6965),hgive=zCc(6966),}local a7=zCc(4908);
local im=zCc(4909);
local aJ=zCc(4910);
local dI=zCc(4911);
local function ga(j)return{function(i)local v=a7();return aJ(v.o[j][1],i)end,function(i)local v=a7()local D=v.o[j]
local ar,av=D[2],D[3]local f5=ar.q and a.rnd(100)>V(ar.q[2]+E.q(ar.q[1])*8,5,95)or ar.w=='susp'and(jx()and jx().susp or 0)>20
or ar.w=='novet'and not(S().vet or S().army)if f5 then local b=S();if ar.e then b.energy=P(0,b.energy-ar.e)end;ar,av=D[4],D[5]end
local l=dI(ar,i)return(l..' '..(av and aJ(av,i)or'')):gsub('^ ','')end,can=function(i)local v=a7()local ar,b=v and v.o[j]and v.o[j][2],S()if not ar then return end
if ar.e and b.energy<ar.e+4 then return d(-467)end
if ar.c and b.cash<ar.c*R then return a.F(d(-256),a.money(ar.c*R))end
end}end
local De={ga(1),ga(2),ga(3),ga(4)}local qx={t=zCc(4912),x=zCc(4913),o=setmetatable({},{__index=zCc(4914)})}
for z in('debate m1 m2 m3 m4 m5 m6 m7 m8 m9 m10 m11 m12 m13 m14 m15 g1 g2 g3 g4 g5 g6 omen come doom gwo gw1 gw2 gw3 green hunt'):gmatch('%S+')do aj.def(z,qx)end
local gW=0 zZz.gW0=gW;
local Ao=zCc(3616);
local hZ=zCc(6967);
local function rf(c)return(50+fk(c)*35)*R end
local IY=zCc(3913);
local EE=zCc(3914);
local vx=zCc(3915);
local j5=zCc(6968);
local IW=zCc(6969);
at.hall=zCc(3916)
local nu={{'care',{'1SM','1SM'},24,3,'clinic hospital'},{'edu',{'1SN','1SN'},20,2,'school college university'},{'safe',{'1SO','1SO'},18,2,'police fire'},{'clean',{'1SP','1SP'},16,2},
{'road',{'0DG','0DG'},10,1},{'social',{'1nK','1nK'},12,3},{'keep',{'1nL','1nL'},8,1,'townhall post court club library stadium park station depot'}}local uq=zCc(6970);
U.keep=zCc(4187);
local u_=zCc(6971);
local x2=zCc(6972);
local function sr(c)return a.wx(oK(c,1240))end
U.salary=sr
local cj,BH,nA=1,'office',{office=1,great=1} zZz.BH1=BH;zZz.cj2=cj;local function Cc(K)zZz.BH1,zZz.cj2=K,nA[K]or 1 end
function U.tab(k,K)nA[K or'great']=k end
local i7=zCc(3898);
local Ba=zCc(3387);
local x9=zCc(3388);
local CF={{'care',{'1nW','1nW'},220},{'clean',{'1nX','1nX'},190},{'safe',{'1nY','1nY'},190}}
at.office=zCc(4401)
local Ik=zCc(6973);
local y6 zZz.y63=y6;
at.cvsum=zCc(3617)
local zi=zCc(6974);
local pm,ux=1,1 zZz.pm4=pm;zZz.ux5=ux;
local uw=zCc(6975);
local dw=zCc(6976);
local Fo=zCc(6977);
at.flee=zCc(3648)
at.stance=zCc(5393)
local hX=zCc(2341);
local Gw=zCc(6978);
local GL=zCc(2561);
local yV=zCc(5430);
local Ip=zCc(6979);
local EZ=zCc(2562);
U.ruin=zCc(3389);
local w9='rail road dam light mast air stat park star bridge canal cathedral opera zoo metro tv'local gy=zCc(5431);
local ff=zCc(5432);
gN=zCc(6980)
local pC=zCc(6981);
U.keepWork=pC
local function FX(o)local q=a.st
local bP=q.day//7
for B,t in ipairs(o.gw)do
if t.e then
local c=q.towns[t.c]
local fH,bx=pC(t),a.Towns.stateAcc and a.Towns.stateAcc(c)local d8=bx and q.towns[bx[1]].state>=fH and bx or c.gov>=fH and{c.id,'gov'}t.q=t.q or 10
if d8 then
a.pay(d8,{c.id,'folk'},fH,'upkeep')if t.q<10 and bP%4==0 then t.q=t.q+1 end
elseif bP%6==0 and t.q>0 then
t.q=t.q-1
if t.q==3 then bs({'1pJ','1pJ'},0,fO:get(t.k)[1],y.pair(c))end
end
end
end
end
local gJ=zCc(2563);
local p8=zCc(3899);
local Dt={care={'1pK','1pK'},clean={'03+','03+'},safe={'1pL','1pL'},road={'1pM','1pM'}}
local y9=zCc(6982);
local pu zZz.pu6=pu;
at.great=zCc(3900)
sj=zCc(4915)
local fw=zCc(2564);
a.on('night',function()local o=a.st.civ
local b=S()if not o or b.dead then return end
local _,es=a.st.day,o.camp
if es then
if _>=es.deb and not es.done and b.town==es.c then es.done=true;aj.push('debate',{c=es.c})end
if _>=es.day then IW(o,es)end
end
local u=o.plan
if u and _>=u.d then o.plan=nil;Ip(o,b,u)end
end)a.on('week',zCc(2565))a.on('year',zCc(6983))a.on('begin',zCc(3873))local kR=at.city
at.city=zCc(3390)
s.dealsMore[#s.dealsMore+1]={{'1P-','1P-'},'hall',function()local b=a.st.hero;return b.mayor==b.town or y.has(E.town(),'office')end}s.dealsMore[#s.dealsMore+1]={{'1nI','1nI'},'great'}
s.spotMore[#s.spotMore+1]=zCc(5200)
local FC=zCc(6984);
at.tbuy=zCc(5422)

Sim.coldEnv[2341]=function()return E,M,P,R,a,aj,bf,bs,cz,fO,fk,gN,iG,lb,q9 end
Sim.coldEnv[2597]=function()return BJ,E,EZ,FX,GL,Gw,J,P,S,U,a,aK,aQ,ab,ac,ag,aj,br,bs,e2,ff,fj,fk,fw,gJ,gy,hX,iG,ku,lb,oI,rl,w9,y,yV,zi end
Sim.coldEnv[3109]=function()return Ck,M,P,V,ag,fk,jD,y end
Sim.coldEnv[3365]=function()return Ba,E,M,P,U,V,a,aJ,aK,ab,d,e2,jD,kR,nx,rl,s,x9,y end
Sim.coldEnv[3621]=function()return Ao,E,Fo,Ik,J,M,P,R,S,V,a,a9,aQ,ac,bf,br,d,dw,e2,fO,fj,hZ,jx,lb,s,uw,y,zi,zZz end
Sim.coldEnv[3877]=function()return Cc,Cu,E,EE,IY,J,M,P,R,S,U,V,a,aQ,ab,aj,at,bf,br,bs,d,e2,fO,fS,ff,fj,fk,gG,gy,hN,hZ,i7,nA,oI,oy,p8,pC,q9,rf,s,vx,w9,y,y9,zZz end
Sim.coldEnv[4133]=function()return a,nu end
Sim.coldEnv[4389]=function()return Ba,CF,Cc,E,M,P,S,V,a,ag,br,d,fj,fk,gG,hZ,i7,j5,jD,lb,nu,oy,s,sr,u_,uq,x2,x9,y,zZz end
Sim.coldEnv[4645]=function()return a end
Sim.coldEnv[4901]=function()return Cu,D0,De,E,M,P,R,S,V,a,a7,aJ,aK,aQ,ag,br,bs,d,e2,fO,fj,hN,iM,im,iw,ni,q9,y end
Sim.coldEnv[5157]=function()return Dk,S,d,s,y end
Sim.coldEnv[5413]=function()return E,FC,J,P,R,S,a,bf,bs,cz,d,e2,fO,fj,fk,iG,q9,s,y,yV end
Sim.coldEnv[5669]=function()return Cj,E,U,a,d,s,y end
Sim.coldEnv[6949]=function()return BJ,Dt,E,J,M,P,R,S,U,V,a,aK,ac,ag,aj,bf,br,bs,cz,d,dw,e2,fO,fj,gG,hN,iG,j5,jD,jx,ku,lb,nu,nx,oI,s,sr,u_,uq,uw,vx,x2,y end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,s,E,y,J,ag,aj,W=a.L,a.U,a.Hero,a.Town,a.W,a.K,a.Scene,a.A
local at,V,M,P,ah=s.screens,a.clamp,math.min,math.max,a.F
local fh={}a.Law=fh
local ea,s7,R=336,99999,40
local cE=a.Story and a.Story.sums or function(l)return l end
local function G(f)if type(f)~='table'then return f end return d(f[1],f[2])end
local aK=a.data(1258,0,26,"|resist:01|arson:02|murder:03|felony:04|armed:05|raid:06|raid_try:07|robbery:08|robbery_try:09|banditry:0A|extortion:0B|threats:0C|burglary:0D|illegal:0E|bribe_try:0F|bribe:0G|graft:0H|desertion:0I|carry:0J|keep:0K|confess:0L|tip:0M|theft:0N|escape:0O|treasury:0P|debt:0Q")local nr=a.data(1284,34,38,"|first:0Z|back:0a|eve:0b|acts:0c")local s3=a.data(1322,6,14,"|fine:07|soft:08|hard:09|calm:0A|sweat:0B|obj:0C|plead:0D|judge:0E")fh.CASES=s3
local function S()return a.st.hero end
local p=E.q
local dE=zCc(4357);
local function rZ()return J.natOf(E.town())end
local rp=zCc(4358);
E.CAUSE.verdict={'1xD','1xD'}local aJ=zCc(6985);
local fS=zCc(6986);
local a9=zCc(6987);
fh.code=zCc(4359);
local eA=zCc(4363);
fh.span=eA
local v2=zCc(4364);
local ms=zCc(6988);
local vR=zCc(6989);
fh.open=zCc(6990);
local sS=zCc(4360);
fh.risk=zCc(4361);
fh.crime=zCc(6991);
function fh.case(bn)local cl=a.st and a.st.law
if cl then for B,o in ipairs(cl.cs)do if o.nat==bn then return o end end end
end
fh.wanted=zCc(3917);
local Br=zCc(6992);
local x4=zCc(6993);
local pZ=zCc(6994);
local fH=zCc(6995);
local z0=zCc(6996);
local bm=zCc(6997);
local js=zCc(6998);
fh.jail=zCc(6999);
local dn=zCc(7000);
local xV=zCc(7001);
local Au=zCc(7002);
local xG=zCc(7003);
local xP=zCc(7004);
local At=zCc(7005);
local Eb=zCc(7006);
local Ej=zCc(7007);
local uo=zCc(7008);
local sM=zCc(7009);
local FK=zCc(7010);
local xh={'resp',{'1xz','1xz'},'guard',{'1x+','1x+'},'days',{'1x-','1x-'}}
local dI=zCc(7011);
local function q7(a0)return setmetatable({},{__index=function(B,j)local u=a.st.scenes and a.st.scenes[1]return u and a0(u.a)[j]end})end
aj.def('jail',{t=function(i)return G(nr:get(i.k).t)end,x=function(i)return G(nr:get(i.k).x)end,
o=q7(zCc(7012))})aj.def('lawday',{t={'1y0','1y0'},
x=zCc(7013),o=q7(zCc(7014))})local cA=zCc(7169);
aj.def('lawsaid',{t={'1yF','1yF'},x=zCc(7170),
o={{{'1yH','1yH'},cA},{{'1yI','1yI'},function(i)return cA(i,true)end}}})local zv=zCc(7171);
local eY=a.Day.one
a.Day.one=function()if S().jail then zv()else eY()end end
local ax=W.can
W.can=function(i,j,h)if S().jail then return d(-7955),'other'end
return ax(i,j,h)end
local ae=s.home
s.home=function(aa,cJ)local b=a.st and a.st.hero
if b and b.jail and not b.dead and(not aa or aa=='town'or aa=='place'or aa=='map'or aa=='deals')then aa='prison'end
ae(aa,cJ)end
local mU=zCc(7172);
a.on('night',function()local q=a.st
local b,cl,_=q.hero,q.law,q.day
if not b or b.dead or not cl then return end
local C=b.jail
if not C then
for j=#cl.cs,1,-1 do if not b.jail then FK(cl,j)end end
return
end
if C.kill then
local u=q.scenes and q.scenes[1]
if _>=C.kill-1 and not C.eve then C.eve=1;aj.push('jail',{k='eve'})end
if _>=C.kill and not(u and u.a.k=='eve')then
C.kill=nil
if a.rnd(100)>8 then b.health,b.hurt=0,{verdict=1000}return end
C.kind='life'aJ({'1yL','1yL'})
end
end
if C.served%84==0 and C.served>0 and C.kind~='death'and a.rnd(28)==1 then
if C.kind=='life'then dn(C,20*ea,{'1yM','1yM'})elseif(C.kills or 0)>0 then dn(C,P(1,C.left*4//5),{'1yN','1yN'})
else dn(C,C.left<ea and 1 or C.left*3//5,{'1yO','1yO'})end
end
C.served=C.served+1
if not C.kind then C.left=C.left-1 end
local i,k,c=C.act,C.served,E.town()
if i==1 then E.fx({mood=3});if k%3==0 then C.guard=M(100,C.guard+1)end
elseif i==2 then
if c.gov>=R then a.pay({c.id,'gov'},'hero',R,'prison')end
C.guard=M(100,C.guard+1)if k%4==0 then b.skill=M(100,b.skill+1)end
elseif i==3 then E.fx({mood=2});if k%3==0 then cl.lore=M(100,cl.lore+1)end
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
local l7,fK=C.told or 0,{}for j=1,nr.n do if l7>>(j-1)&1==0 and(j<=nr.n-10 or C.served>300)and a.fresh('jl'..j,8)then fK[#fK+1]=j end end
C.next=_+7+a.rnd(6)+M(C.total,9000)//60+M(80,C.served//12)local j=fK[1]and fK[a.rnd(#fK)]if j and aj.push('jail',{k=j})then a.fresh('jl'..j,0,true)end
end
end)local b0=zCc(7173);
local gg=zCc(7174);
at.law=zCc(4362)
at.lawcode=zCc(4365)
at.plea=zCc(4627)
at.breakout=zCc(3363)
at.prison=zCc(4646)
s.dealsMore[#s.dealsMore+1]={{'1ys','1ys'},'law'}s.spotMore[#s.spotMore+1]=zCc(5201)

Sim.coldEnv[3366]=function()return S,d,uo end
Sim.coldEnv[3878]=function()return fh end
Sim.coldEnv[4390]=function()return E,G,J,M,P,S,V,a,at,d,dE,eA,ea,fh,gg,p,rZ,rp,s,sS,v2,y end
Sim.coldEnv[4646]=function()return At,Au,E,Eb,Ej,G,M,S,a,a9,b0,bm,cE,d,dE,eA,ea,fH,mU,ms,nr,s,xG,xP,xV,y end
Sim.coldEnv[5158]=function()return G,M,P,R,S,a,cE,d,fS,s,s3,y end
Sim.coldEnv[6950]=function()return Au,Br,E,G,J,M,P,R,S,V,a,aJ,aK,ag,ah,aj,d,dE,dI,dn,eA,ea,fH,fS,fh,js,ms,nr,p,rZ,rp,s,s7,sM,sS,v2,vR,x4,xG,xP,xV,xh,y,z0 end
Sim.coldEnv[7206]=function()return E,J,M,S,a,a9,ae,ah,aj,d,dE,eA,fH,fS,ms,pZ,rp,s,y,z0,zv end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,ag,J,y,E,W,s=a.L,a.K,a.W,a.Town,a.Hero,a.A,a.U
local V,M,P,bg=a.clamp,math.min,math.max,a.hash
local bj={}a.Towns=bj
E.CAUSE.ruin={'1zy','1zy'}local c4=a.data(1336,0,12,"|res:01|left:02|sick:03|folk:04|find:05|caught:06|night:07|raze:08|revive:09|gone:0A|back:0B|theft:0C")local function ac(c)local q=a.st
q.tl=q.tl or{}local n=q.tl[c.id]if not n then n={};q.tl[c.id]=n end
return n
end
local id=zCc(7175);
local function jD(c)return a.Civic and a.Civic.scales and a.Civic.scales(c)end
local hr=zCc(3357);
local ns={mine='m',sawmill='w',fishery='f'}function bj.dry(c,z)local K=ns[z];return K and hr(c,K)<=0 end
bj.left=zCc(5202);
local Et=y.build
y.build=zCc(3874);
local ci=zCc(7176);
local E0=zCc(7177);
local H8=zCc(7178);
bj.outbreak=zCc(7179);
function bj.sick(c)local n=a.st.tl and a.st.tl[c.id];return n and n.sick and n.sk or nil end
local function H7(c,n,b)if not n.sick then return end
n.sick=n.sick-1
if n.sick<=0 then n.sick=nil;return end
if b and b.town==c.id and not b.ill and not b.dead and not b.jail and a.rnd(100)<=V(16-b.health//10,3,14)then
b.ill={sev=2,days=0,len=10}a.news({'1+v','1+v'},c.id,c4:get('sick')[n.sk][1])
if a.Body then a.Body.stop=a.T(c4:get('sick')[n.sk][1])end
end
end
function bj.tax(c)local X=a.st.civ and a.st.civ.of
if X and X.c==c.id and X.tax then return X.tax end
return c.tax or 10
end
function y.pull(c)return V(100-(bj.tax(c)-10)*8,40,140)end
function bj.lean(c)
local u=a.Civic and a.Civic.econ and a.Civic.econ(c)return u==4 and 2 or u==3 and 1 or 0
end
local Ix=zCc(7180);
local EN=zCc(2566);
local pC=zCc(7181);
local function kg(o)return o.prod+o.trade==0 end
local function Fy(c,n)local o=y.scan(c)if not n.gone and kg(o)and o.res<=3 and#c.plots>0 and(o.shut+o.ruins)>0 then
n.gone,n.razed=a.year(),nil
local i,e=bg(a.st.seed,c.id,8811)%6+1,bg(a.st.seed,c.id,8812)%6+1
n.who=o.res>0 and(i==e and tostring(i)or i..','..e)or(bg(a.st.seed,c.id,8813)%2==0 and'5'or nil)id(c4:get('gone'),c,y.pair(c))if ci(c)then a.Echo.push('tl_empty',{})end
elseif n.gone and not(kg(o)and o.res<=3)then
n.gone,n.who,n.razed=nil,nil,nil
id(c4:get('back'),c,y.pair(c))end
end
function bj.gone(c)local n=a.st and a.st.tl and a.st.tl[c.id];return n and n.gone end
local F8=y.leave
y.leave=zCc(3875);
local Fz=zCc(7182);
local iE,tT={},nil
local function yE()iE,tT={},nil end
a.on('begin',yE);a.on('clear',yE)
function bj.capital(c)if tT~=a.st then iE,tT={},a.st end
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
local bK,al,o3,qZ=y.pop(c),nil,0,false
for B,bF in ipairs(J.roadsOf(c.id))do
local D=a.st.towns[bF[1]==c.id and bF[2]or bF[1]]local cC=y.pop(D)if cC>bK and(not al or cC*100//(bF[3]+20)>y.pop(al)*100//(o3+20))then al,o3,qZ=D,bF[3],bF[4]==1 end
end
local dc
if not al then
dc=#J.roadsOf(c.id)==0 and 40 or(y.rail(c)or c.cap)and 100 or 94
elseif qZ then dc=96
else
dc=V(92-o3//4+(a.year()>=1928 and 4 or 0),50,92)local hl=a.month()if hl==3 or hl==4 then dc=dc-15 end
end
n.mm,n.mr,n.mk,n.mkm,n.mrl=A,dc,al and al.id or nil,o3,qZ
return dc,al,o3,qZ
end
local kD,qA={},nil zZz.kD0=kD;
a.on('begin',function()zZz.kD0,qA={},nil end);a.on('clear',function()zZz.kD0,qA={},nil end)local function wm(z)local q=a.st
if qA~=q then zZz.kD0,qA={},q end
local b=q and q.hero
local X=q and q.civ and q.civ.of
return b and(b.town==z or X and X.c==z)end
local vr=a.pay
function a.pay(aO,as,N,aP)vr(aO,as,N,aP)if not a.st then return end
for dQ=1,2 do
local i=dQ==1 and aO or as
if type(i)=='table'and i[2]=='gov'and wm(i[1])then
local n=zZz.kD0[i[1]]if not n then n={};zZz.kD0[i[1]]=n end
do
local mL=n.lg
if not mL then mL={};n.lg=mL end
local K=(dQ==1 and'-'or'+')..aP
local o=(mL[K..'_c']or 0)+N
mL[K]=(mL[K]or 0)+o//100
mL[K..'_c']=o%100
end
end
end
end
local I_=y.week
function y.week(c,dR)if not dR then
if wm(c.id)then local n=zZz.kD0[c.id]or{};zZz.kD0[c.id]=n;n.lw,n.lg=n.lg,{}else zZz.kD0[c.id]=nil end
end
return I_(c,dR)end
local DW=a.data(1348,0,14,"|project:01|tax:02|wages:03|upkeep:04|state:05|subsidy:06|remit:07|services:08|land:09|fine:0A|build:0B|repair:0C|loan:0D|rules:0E")
bj.ledger=zCc(3391);
a.on('week',function()local q=a.st
if not q or not q.towns then return end
local b=q.hero
for B,c in ipairs(q.towns)do
local n=ac(c)H7(c,n,b)
Fy(c,n)end
local c=q.towns[b and b.town or 0]if c then EN(c,b)end
end)a.on('year',zCc(7183))local function Bd(c)local A=a.month()local oh=a.winter()and 125 or(A>=8 and A<=10)and 85 or 100
local n=a.st.tl and a.st.tl[c.id]if n and n.sick then oh=oh+20 end
return oh
end
for B,z in ipairs{'buy_food','meal'}do
local i=W.by[z]if i then
local aL=i.cost
i.cost=function(c,j)local o=type(aL)=='function'and aL(c,j)or aL;return o*Bd(c or E.town())//100 end
end
end
local ub=zCc(5203);
local nP=zCc(7184);
local function aI(z,aa,eJ)eJ.id,eJ.cat,eJ.name=z,'ruin',aa
eJ.mins,eJ.cost,eJ.tire=eJ.mins or 0,0,eJ.tire or 0
eJ.from,eJ.to=eJ.from or 0,eJ.to or a.DAY+1
W.by[z]=eJ
return eJ
end
local ca=zCc(7185);
aI('ruin_look',{'1-C','1-C'},{mins=120,tire=15,from=60,to=780,
test=zCc(5387),run=zCc(7186)})aI('ruin_sleep',{'1-F','1-F'},{
test=zCc(5388),run=zCc(7187)})aI('ruin_folk',{'1-H','1-H'},{mins=90,from=180,to=780,
test=zCc(7188),run=zCc(7189)})
local mX=zCc(5389);
local ce=zCc(3392);
local kR=s.screens.city
s.screens.city=zCc(3393)
s.spotMore[#s.spotMore+1]=zCc(5204)
local nw=a.data(1362,0,8,"|why:01|w:02|s:03|c:04|h:05|f:06|t:07|n:08")local pN=zCc(3876);
local zT=zCc(3121);
a.on('begin',zT)s.journalTabs=s.journalTabs or{}s.journalTabs[#s.journalTabs+1]={{'1-u','1-u'},zCc(3122)}
Sim.coldEnv[2599]=function()return M,P,a,c4,jD end
Sim.coldEnv[3111]=function()return J,a,bg,c4,nw,pN,y,zT end
Sim.coldEnv[3367]=function()return Bd,DW,E,W,a,ac,bg,bj,c4,ce,d,kR,mX,ns,wm,y,zZz end
Sim.coldEnv[3879]=function()return Et,F8,J,a,ag,bj,kg,ns,pC,y end
Sim.coldEnv[5159]=function()return P,W,a,bj,c4,d,hr,mX,ns,ub,y end
Sim.coldEnv[5415]=function()return W,a,d,s,ub end
Sim.coldEnv[7207]=function()return E,E0,Fz,H8,Ix,J,M,P,V,a,ac,ag,bg,bj,c4,ca,ci,d,hr,id,jD,nP,y end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,s,E,y,J,aj=a.L,a.U,a.Hero,a.Town,a.W,a.Scene
local G,ah,V,P,M,ai=a.T,a.F,a.clamp,math.max,math.min,a.rnd
local R=a.Story and a.Story.RATE or 40
local at=s.screens
local function S()return a.st.hero end
local function dY(k)return ai(100)<=k end
local p=E.q
local ak=a.data(1370,0,30,"|rank:01|part:02|med:03|ends:04|maim:05|kind:06|foe:07|style:08|inst:09|songk:0A|names:0B|ta:0C|tb:0D|hall:0E|good:0F|bad:0G|maimed:0H|pension_first:0I|army_call:0J|draft:0K|patrol:0L|ring_fix:0M|bd_fight:0N|bd_fan:0O|bd_crit:0P|bd_lost:0Q|bd_radio:0R|bd_twin:0S|bd_offer:0T|bd_yard:0U")local function db()local q=a.st
local A=q.mil
if not A then A={dr=0,rw=0,rl=0,rr={0,0,0},rlast=-9,rch={},rwon=0};q.mil=A end
return A
end
local function lN()local q=a.st
local A=q and q.mil
local x=A and A.f
return x and x.war and q.hero and not q.hero.dead and x or nil
end
local function bf(z,k)a.Self.fame(z,k)end
local cT=zCc(7190);
local b3=zCc(7191);
local eo=zCc(7192);
local fz=zCc(7193);
local iG=zCc(7194);
local nN=zCc(4660);
local iq=zCc(7195);
local fS=zCc(7196);
local a9=zCc(4661);
local function vm(t,h,m,i,e)local o=i*2//3
t:polyline({h-i,m,h-o,m-e,h+o,m-e,h+i,m,h+o,m+e,h-o,m+e,h-i,m})end
local o_=zCc(7197);
local pK=zCc(7198);
local ar=zCc(7199);
local kE={}a.Maim=kE
local dh=a.BodyParts
local aK={arm={'arms',2},leg={'legs',2},lame={'legs',1},blind={'eyes',3},deaf={'ears',2}}
local B_=zCc(7200);
local cx=zCc(5390);
kE.has=cx
function kE.any()return dh.marked(S())end
kE.unfit=zCc(5664);
local aQ
kE.give=zCc(7201);
local jp=zCc(7202);
local vk=E.unfit
function E.unfit(bS,c,bw)return kE.unfit(bS)or vk(bS,c,bw)end
E.CAUSE.war={'23A','23A'}local D6=zCc(7203);
local tn={420,560,900,1400,1900}local function gX(n)return ak:get('rank')[n]end
local function kw()
local q,A=a.st,db()local bb=a.Press and a.Press.active('war',q.hero.town)if not bb then return end
local r=A.w
if not r or r.at~=bb.at or r.d0~=bb.left+q.day//7 then
local gE=q.nn or 1
local i=J.natOf(q.towns[bb.at]or E.town())r={at=bb.at,d0=bb.left+q.day//7,a=i,b=gE>1 and(i+a.hash(q.seed,bb.at,q.day,89)%(gE-1))%gE+1 or 0,tilt=0}
A.w=r
end
return r
end
local function tF(bn)local r=kw()return r and(r.b==0 or r.a==bn or r.b==bn)and r or nil
end
local ul=zCc(7204);
local function hL()db().f=nil;S().army=nil end
local hc=zCc(7205);
local Ft=zCc(7206);
local Ei=zCc(7207);
local ae=zCc(7208);
local EU=zCc(7209);
local E7=zCc(7210);
local IK=zCc(7211);
at.front=zCc(3841)
local r0=s.go
function s.go(aa,cJ)if lN()and aa~='front'and aa~='scene'and aa~='menu'and not s.bare[aa]then
local ap=s.stack[#s.stack]
if ap and ap[1]=='front'then return end
aa,cJ='front',nil
end
return r0(aa,cJ)end
local GQ=a.Day.live
function a.Day.live(k,ks)local x=lN()if not x then
GQ(k,ks)if lN()then s.home('front')end
return
end
local q,b=a.st,a.st.hero
local EP=q.day
for B=1,k do
if q.day>=x.at or x.over or b.dead then break end
b.food,b.ill=100,nil
if b.health<45 then b.health=45 end
E.night('ward')end
if b.dead then a.forget();s.home('dead');return end
a.save()a.note(ah(d(-8459),q.day-EP))
end
local qK={{'sport dance',70,100,5,5,7},{'sport dance drink',50,80,8,5,3},{'drink',130,300,6,5,5}}local zf=zCc(4662);
local AJ=zCc(4663);
local A2=zCc(4664);
local HE=zCc(4665);
local yR=zCc(7212);
local yY={}at.ring=zCc(4666)
local cj,bI,gv=1,nil,nil zZz.cj0=cj;zZz.bI1=bI;zZz.gv2=gv;
local function lC()return a.st.band end
local mK=zCc(7213);
local bU=zCc(7214);
local AQ=zCc(7215);
local b0=zCc(7216);
local al=zCc(7217);
local FF=zCc(7218);
local yp=zCc(7219);
local Hg=zCc(7220);
local vu=zCc(7221);
local Hx=zCc(7222);
local rb=zCc(7223);
local Hw=zCc(7224);
local oo=zCc(7225);
local oi=zCc(7226);
local a3=zCc(7227);
local cn=zCc(3142);
local Iq=zCc(7228);
at.band=zCc(3329)
local wB={'bd_fight:g','bd_fan','bd_crit','bd_lost','bd_radio:r','bd_twin:b','bd_offer:gb','bd_yard'}local a7=zCc(7229);
local aJ=zCc(7230);
local DB={go=function()return ul(true)end,quit=function()hL();db().mil=nil end,
hide=zCc(7231),run=zCc(7232),
fixtake=zCc(7233),fixno=function()return not dY(33-p(6)*5)end,fixwin=zCc(7234),radio=zCc(7235),letgo=zCc(7236),}local D9=zCc(7237);
local function ga(j)return{function(i)return aJ(a7(i).o[j][1],i)end,function(i)return D9(i,j)end,can=function(i)
local D=a7(i).o[j]if D[2]and D[2].cash and S().cash<-D[2].cash*R then return d(-226)end
if D.sp=='run'and(a.st.nn or 1)<2 then return d(-8574)end
end}end
local mg={ga(1),ga(2),ga(3)}local function eJ(z,k)aj.def(z,{t=function(i)return G(a7(i).t)end,x=function(i)return aJ(a7(i).x,i)end,o={table.unpack(mg,1,k)}})end
eJ('draft',3);eJ('army1',1);eJ('army2',2);eJ('army3',3)
aQ=zCc(7238)
local I0=zCc(7239);
a.on('week',zCc(2567))a.on('begin',zCc(3877))s.dealsMore[#s.dealsMore+1]={{'23m','23m'},'front',function()return a.st.mil and a.st.mil.f~=nil end}
s.dealsMore[#s.dealsMore+1]={{'24W','24W'},'ring'}s.dealsMore[#s.dealsMore+1]={{'1Ih','1Ih'},'band'}s.spotMore[#s.spotMore+1]=zCc(5205)
a.Army={front=lN,war=tF}
Sim.coldEnv[2600]=function()return E,I0,J,M,P,R,a,aQ,ai,aj,b3,cT,cx,db,fz,hL,iG,kE,kw,tF,tn,y end
Sim.coldEnv[3112]=function()return a,lC,s,vm end
Sim.coldEnv[3368]=function()return AQ,E,FF,G,Hg,Hw,Hx,Iq,J,P,R,S,a,a3,ah,ak,b0,cT,cn,d,lC,nN,oi,oo,pK,rb,s,vu,y,yp,zZz end
Sim.coldEnv[3880]=function()return E,E7,EU,Ei,G,IK,S,a,ae,ah,ak,d,db,fS,gX,iq,nN,p,s,tn,y,zZz end
Sim.coldEnv[4648]=function()return A2,AJ,E,G,HE,M,P,R,S,a,a9,ak,d,db,dh,nN,p,qK,s,y,yR,yY,zf end
Sim.coldEnv[5160]=function()return AQ,D6,G,J,S,a,ak,cx,d,db,dh,lC,s,tF,tn,ul,y,zZz end
Sim.coldEnv[5416]=function()return S,aK,dh end
Sim.coldEnv[5672]=function()return S,dh end
Sim.coldEnv[7208]=function()return A2,AJ,B_,DB,E,Ft,G,J,M,P,R,S,V,a,a3,a7,aJ,aK,aQ,ah,ai,aj,ak,al,ar,b0,b3,bU,bf,cT,cx,d,dY,db,dh,eo,fS,fz,gX,hL,hc,iG,iq,jp,kE,kw,lC,lN,mK,nN,o_,p,pK,qK,s,ul,vm,wB,y,yp,zf end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,y,E,s,W=a.L,a.Town,a.Hero,a.U,a.A
local V,P,bg=a.clamp,math.max,a.hash
local aM={}a.Rules=aM
local e2={{'drink',1900,0,1,0,1,-4,-3,-4,0,0,-10},{'smoke',1920,0,1,1,0,-1,-2,-3,0,-10,0},{'dry',1910,1950,1,0,-2,-10,-6,-8,0,0,30},
{'curfew',1900,0,0,0,2,-4,-5,-5,0,0,-40},{'sunday',1900,0,0,0,0,-3,1,2,0,0,0},{'vacc',1900,0,1,0,0,0,-2,-3,200,-50,0},{'lamps',1900,0,0,0,1,1,2,2,300,0,-25},{'meals',1920,0,1,0,0,0,3,3,400,0,0},{'casino',1900,0,0,0,-1,5,-1,-2,-150,0,20},{'vendors',1900,0,0,-1,0,3,1,2,0,0,5},
{'dogs',1900,0,0,1,0,0,0,-1,50,-5,0},{'quiet',1900,0,0,0,0,-2,1,1,0,0,0},}local h2={}for g,u in ipairs(e2)do h2[u[1]]=g end
local c4=a.data(1400,0,12,"|drink:01|smoke:02|dry:03|curfew:04|sunday:05|vacc:06|lamps:07|meals:08|casino:09|vendors:0A|dogs:0B|quiet:0C")local function by(c,z)return c.rul and c.rul[z]end
local gy=zCc(7240);
function aM.on(c,z)return by(c,z)~=nil end
function aM.scales(c,v)if not c.rul then return end
for z in pairs(c.rul)do
local u=e2[h2[z]]
if u then v.care,v.clean,v.safe=v.care+u[4],v.clean+u[5],v.safe+u[6]end
end
end
local CC={trade=7,sick=11,crime=12}function aM.pct(c,bT)local k,nQ=100,CC[bT]if bT=='trade'and c.projects then k=k+a.Civic.localBonus(c,'econ')end
if not c.rul then return k end
for z in pairs(c.rul)do local u=e2[h2[z]];if u then k=k+u[nQ]end end
return P(10,k)end
local B0=a.Towns.trade
a.Towns.trade=function(c)return aM.pct(c,'trade')*(B0 and B0(c)or 100)//100 end
local q4=W.can
function W.can(i,j,h)if i.tag=='drink'and a.st and a.st.hero and by(E.town(),'dry')then return d(-8644),'other'end
return q4(i,j,h)end
local tR=zCc(7241);
local kX=zCc(7242);
a.on('week',zCc(2568))a.on('year',zCc(7243))local b_=zCc(3394);
s.screens.rules=zCc(4673)
local vj=s.screens.office
s.screens.office=zCc(4402)
local kR=s.screens.city
s.screens.city=zCc(3395)

Sim.coldEnv[2601]=function()return P,a,e2,h2,y end
Sim.coldEnv[3369]=function()return E,a,b_,by,c4,d,e2,kR end
Sim.coldEnv[4393]=function()return a,d,s,vj end
Sim.coldEnv[4649]=function()return V,a,by,c4,d,e2,gy,kX,tR,y end
Sim.coldEnv[7209]=function()return a,bg,by,c4,e2,gy,kX,tR,y end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,J,y,E,W,s,I,bg,V=a.L,a.W,a.Town,a.Hero,a.A,a.U,a.Map,a.hash,a.clamp
local at,M,P=s.screens,math.min,math.max
local R=a.Story and a.Story.RATE or 40
local aM={}a.Road=aM
local f6,cj=nil,1 zZz.f60=f6;zZz.cj1=cj;
E.CAUSE.road={'27M','27M'}
local G=zCc(5437);
local cE=zCc(7244);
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
local wh=zCc(7246);
local lo=zCc(7247);
local ma=a.data(1412,18,18,nil)local Dg={{'290','290'},{'291','291'},{'292','292'},{'293','293'},{'294','294'}}
local dI=zCc(7248);
local BK=zCc(7249);
local function hM(r)return a.st.roads[r.r]end
local dC=zCc(7250);
local c9=zCc(7251);
local pA=zCc(7252);
local bm=zCc(7253);
local Bg=zCc(7254);
local xv={per=0,add=0,fare=0,tire=0}local qQ=zCc(7255);
local pE=zCc(7256);
local iz={{'297','297'},{'21T','21T'},{'298','298'},{'21N','21N'},{'299','299'}}local ts,wz,CO={100,110,115,130,120},{0,4,6,8,11},{140,230,270,290,380}
local hx=zCc(7257);
local D5=zCc(7258);
local dZ=zCc(7259);
local gN=zCc(7260);
local ku=zCc(7261);
aM.start=zCc(7262);
local B4=zCc(7263);
aM.stop=zCc(7264);
aM.go=zCc(7265);
local Bq=zCc(7266);
local qX=zCc(7267);
aM.answer=zCc(7425);
aM.rest=zCc(7426);
aM.night=zCc(7427);
aM.service=zCc(7428);
aM.onward=zCc(7429);
local qJ={} zZz.qJ2=qJ;a.on('begin',function()zZz.qJ2={}end);a.on('clear',function()zZz.qJ2,zZz.f60={},nil end)local dc=zCc(5438);
local zI=zCc(7430);
local nB={{'bus','depot',{'29s','29s'},'bus',{'29t','29t'}},
{'train','station',{'29u','29u'},'train',{'29v','29v'}},{'ship','port',{'29w','29w'},'sea',{'29x','29x'}},{'air',nil,{'29y','29y'},'plane',{'29z','29z'}}}
local sI=zCc(5439);
aM.ticket=sI
local HX=zCc(7431);
local wb=zCc(7432);
aM.travel=zCc(7433);
aM.buy=zCc(7434);
local hj=zCc(5633);
aM.lift=zCc(7435);
local yS=zCc(7436);
local dx=zCc(7437);
local ED,a7=a.Story.tick,a.Scene.tick
function a.Story.tick()if not(by()and zZz.f60)then return ED()end end
function a.Scene.tick()if not(by()and zZz.f60)then return a7()end end
aM.tick=zCc(7438);
local Im=zCc(7439);
local uv=zCc(7440);
s.heavy.way=zCc(7441)
local hu=zCc(7442);
local r6=zCc(7443);
local ce=zCc(7444);
local Du={{'2A5','2A5'},{'2A6','2A6'},{'2A7','2A7'},{'2A8','2A8'},
{'2A9','2A9'},{'2AA','2AA'},{'2AB','2AB'},
{'2AC','2AC'},{'2AD','2AD'},{'2AE','2AE'}}
local hR=zCc(7445);
local Fk=zCc(7446);
local hQ=zCc(7447);
at.way=zCc(5638)
at.roadrules=zCc(4667)
at.trip=zCc(5448)
at.tickets=zCc(5440)
local ae=s.home
function s.home(aa,cJ)if by()and not s.bare[aa or'town']then aa,cJ='way',nil end
return ae(aa,cJ)end
local cQ=a.Day.live
function a.Day.live(k,ks)if zZz.f60 then if zZz.f60.st==a.st then return dx()end zZz.f60=nil end
if by()then return(a.st.way.at and a.Wild or aM).night()end
return cQ(k,ks)end
aM.apply,aM.tally,aM.arrive,aM.lookAt,aM.RATE,aM.SKY,aM.SLOW=dI,BK,qQ,pE,R,iz,ts
a.on('begin',zCc(3878))
Sim.coldEnv[3882]=function()return a,zZz end
Sim.coldEnv[4650]=function()return d end
Sim.coldEnv[5418]=function()return E,G,J,P,R,a,aJ,aM,at,bg,by,cE,d,dc,hj,ih,lo,nB,s,sI,wh,y,zZz end
Sim.coldEnv[5674]=function()return E,J,M,V,a,bg,by,d,hQ,s,y end
Sim.coldEnv[7210]=function()return B4,Bg,Bq,CO,E,G,I,J,M,P,R,V,W,a,aJ,bg,bm,by,c9,d,dC,dZ,fS,gN,hM,hx,ih,iz,ku,lo,pA,pE,qQ,s,ts,wz,xv,y,zZz end
Sim.coldEnv[7466]=function()return BK,Bq,D5,Dg,Du,E,Fk,G,HX,I,Im,J,M,P,R,V,W,a,aJ,aM,bm,by,cE,ce,d,dC,dI,dZ,dc,dx,hM,hR,hj,hu,hx,ih,ku,lo,ma,nB,pA,pE,qQ,qX,r6,s,sI,uv,wb,wh,y,yS,zI,zZz end
end

end}
