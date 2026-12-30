return{function(...)
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,s,y,E,K,ag,ak,_=a.L,a.U,a.Town,a.Hero,a.W,a.K,a.Scene,a.People
local at,Z,M,N=s.screens,a.clamp,math.min,math.max
local R=a.Story and a.Story.RATE or 40
local U={}a.Civic=U
local DY={townhall=true,court=true,police=true}
E.CAUSE.doom={'1gh','1gh'}local iF=a.data(1190,0,31,"|debate:01|m1:02|m2:03|m3:04|m4:05|m5:06|m6:07|m7:08|m8:09|m9:0A|m10:0B|m11:0C|m12:0D|m13:0E|m14:0F|m15:0G|g1:0H|g2:0I|g3:0J|g4:0K|g5:0L|g6:0M|omen:0N|come:0O|doom:0P|gwo:0Q|gw1:0R|gw2:0S|gw3:0T|green:0U|hunt:0V")local aM=a.data(1221,7,7,nil)local fU=a.data(1228,0,17,"|rail:01|road:02|dam:03|light:04|mast:05|air:06|stat:07|park:08|star:09|bridge:0A|canal:0B|cathedral:0C|opera:0D|zoo:0E|metro:0F|tv:0G|crane:0H")local fc=a.data(1245,0,13,"|rich:01|poor:02|fair:03|mon:04|econ:05|shift:06|steal:07|way:08|bribe:09|stance:0A|alive:0B|new:0C|why:0D")local function S()return a.st.hero end
local function fq()local q=a.st
local o=q.civ
if not o then o={t={},hits={},gw={},trail={},next=q.day+90,st=2,dirt=0,honor=0};q.civ=o end
return o
end
U.civ=fq
local function ac(z)local o=fq();local n=o.t[z];if not n then n={};o.t[z]=n end;return n end
local bw=zCc(4619);
local bi=zCc(3911);
local function fr(c)local f=y.pop(c);return f<150 and 1 or f<600 and 2 or f<2000 and 3 or f<6000 and 4 or 5 end
local function lo(c)return Z((c.emp or 0)*35,2000,2000000)end
local bv=zCc(2339);
local iU=zCc(6965);
local hU=zCc(6966);
local bc=zCc(6967);
local fX=zCc(6968);
local iO=zCc(6969);
local oO=zCc(3912);
local gJ=zCc(6970);
U.mayor=zCc(3386);
local oZ=zCc(6971);
local cB=zCc(6972);
local nL={well={{'0KB','0KB'},clean=3,care=1},water={{'1mG','1mG'},clean=4,econ=6},clinic={{'00p','00p'},care=4,econ=6,build='clinic'},
patrol={{'1mH','1mH'},safe=4,econ=6},gift={{'1mI','1mI'},care=3,build='clinic'},coop={{'1mJ','1mJ'},econ=8,care=1,build='workshop'},}U.projectName=zCc(6973);
U.project=zCc(6974);
U.localBonus=zCc(6975);
local function jN(c,oD)local o=y.scan(c)local g9=a.st.day//7
if not oD and o.cvw==g9 then return o.cv end
local j,bL=o.n,N(o.res,1)local function cy(z)return(j[ag.by[z]]or 0)+(oD and nL[oD].build==z and 1 or 0)end
local function n(g)return a.hash(a.st.seed,c.id,g,3020)%3 end
local r,u=y.labour(c)
local CH=r>0 and(r-u)*10//r or 0
local v={care=1+M(6,(cy('clinic')*3+cy('hospital')*40)*400//bL)+M(1,cy('pharmacy'))+M(1,cy('hospital'))+n(1)//2,clean=6+M(1,cy('bath'))+M(1,cy('park'))-M(3,o.prod*5//N(o.jobs,1))-(bL>3000 and 1 or 0)+n(2)-1,
safe=3+M(4,cy('police')*8*500//bL)+M(1,cy('fire'))+(bL<300 and 2 or 0)-CH//2+n(3),road=3+(y.rail(c)and 2 or 0)+M(1,cy('depot'))+#c.cells//2+n(4)}local ge=a.Towns and a.Towns.lean(c)or 0
v.safe,v.care=v.safe-ge,v.care-ge//2
if a.Rules then a.Rules.scales(c,v)end
local hL=a.st.civ
if hL then
local Y=hL.of
if Y and Y.c==c.id then
for g,mY in pairs(Y.b)do if v[g]then v[g]=v[g]+(mY-100)//34 end end
for g,i in pairs(Y.acts or{})do if v[g]then v[g]=v[g]+i[1]end end
end
if hL.hits[c.id]then v.care,v.clean,v.safe=v.care-4,v.clean-4,v.safe-3 end
for B,t in ipairs(hL.gw)do if t.c==c.id and t.e and(t.q or 10)>=4 then local bU=fU:get(t.k);if bU[7]then v[bU[7]]=v[bU[7]]+bU[8]end end end
end
if c.projects then
for B,g in ipairs({'care','clean','safe'})do v[g]=v[g]+U.localBonus(c,g)end
end
for g,w in pairs(v)do
local h3=c.service and(c.service[g]or 0)>g9 and 1 or 0
v[g]=Z(w+h3+(oD and nL[oD][g]or 0),1,10)end
v.un=CH
if not oD then o.cv,o.cvw=v,g9 end
return v
end
U.scales=jN
local function rA(c)local o=y.scan(c)local g9=a.st.day//7
if o.ecw==g9 then return o.ec end
if a.Towns and a.Towns.gone(c)then o.ec,o.ecw=4,g9;return 4 end
local r,u=y.labour(c)local l=44+(r>0 and u*16//r or 16)+(y.rail(c)and 4 or 0)+(o.res>=1500 and 4 or 0)+(a.st.seed+c.id*37+a.year()//2*13)%41-20
local hL=a.st.civ
if hL then
if hL.hits and hL.hits[c.id]then l=l-26 end
for B,t in ipairs(hL.gw or{})do if t.c==c.id and(t.q or 10)>=4 then l=l+(t.e and fU:get(t.k)[6]or 7)end end
end
if c.projects then l=l+U.localBonus(c,'econ')end
o.ec,o.ecw=l>=66 and 1 or l>=51 and 2 or l>=39 and 3 or 4,g9
return o.ec
end
U.econ=rA
local o0=y.wage
function y.wage(c,aN)local u=rA(c);return o0(c,aN)*(u==1 and 118 or u==3 and 88 or u==4 and 75 or 100)//100 end
local Ck=zCc(6976);
local function CW(c,v)
local j,l=c.wardBase or#c.cells,a.st.seed
if j<2 then return 0 end
local n=a.hash(l,c.id,981)%100<45 and 1 or 2+a.hash(l,c.id,982)%(j-1)local f=(n+a.hash(l,c.id,983)%(j-1))%j+1
return v==n and 1 or v==f and-1 or 0
end
function U.ward(c,v)if v==1 then return d(-7191)end
local n=CW(c,v)return a.T(fc:get(n>0 and'rich'or n<0 and'poor'or'fair')[(a.hash(a.st.seed,c.id,984)%6+v)%6+1])end
local CV=zCc(3131);
U.wardInfo=CV
at.wards=zCc(5438)
local jG=zCc(3647);
local function rq()local C=S().job
local g=C and y.at(a.st.towns[C.town],C.plot)return g and g.id=='townhall'and C or nil
end
local ED=zCc(6977);
local C5=zCc(6978);
local gS
local aS=zCc(2340);
local kG=zCc(6979);
local sv
local nx={keep=function()fq().keep=a.st.day end,
warn=function()fq().warn=true end,clear=zCc(6980),loot=zCc(6981),folder=zCc(6982),save=function(i,c)bw({'1mc','1mc'},c.id)end,raze=function(i,c)sv(c,i.i,i.k)end,hpay=zCc(6983),hgive=zCc(6984),}local a8=zCc(4908);
local iw=zCc(4909);
local aK=zCc(4910);
local dn=zCc(4911);
local function f4(k)return{function(i)local v=a8();return aK(v.o[k][1],i)end,function(i)local v=a8()local D=v.o[k]
local as,av=D[2],D[3]local ga=as.q and a.rnd(100)>Z(as.q[2]+E.q(as.q[1])*8,5,95)or as.w=='susp'and(jG()and jG().susp or 0)>20
or as.w=='novet'and not(S().vet or S().army)if ga then local b=S();if as.e then b.energy=N(0,b.energy-as.e)end;as,av=D[4],D[5]end
local l=dn(as,i)return(l..' '..(av and aK(av,i)or'')):gsub('^ ','')end,can=function(i)local v=a8()local as,b=v and v.o[k]and v.o[k][2],S()if not as then return end
if as.e and b.energy<as.e+4 then return d(-467)end
if as.c and b.cash<as.c*R then return a.F(d(-256),a.money(as.c*R))end
end}end
local DR={f4(1),f4(2),f4(3),f4(4)}local qQ={t=zCc(4912),x=zCc(4913),o=setmetatable({},{__index=zCc(4914)})}
for z in('debate m1 m2 m3 m4 m5 m6 m7 m8 m9 m10 m11 m12 m13 m14 m15 g1 g2 g3 g4 g5 g6 omen come doom gwo gw1 gw2 gw3 green hunt'):gmatch('%S+')do ak.def(z,qQ)end
local g_=0 zZz.g_0=g_;
local AW=zCc(3616);
local h5=zCc(6985);
local function rw(c)return(50+fr(c)*35)*R end
local JF=zCc(3913);
local Fh=zCc(3914);
local vN=zCc(3915);
local jt=zCc(6986);
U.fall=jt
local JD=zCc(6987);
at.hall=zCc(3916)
local nI={{'care',{'1SM','1SM'},24,3,'clinic hospital'},{'edu',{'1SN','1SN'},20,2,'school college university'},{'safe',{'1SO','1SO'},18,2,'police fire'},{'clean',{'1SP','1SP'},16,2},
{'road',{'0DG','0DG'},10,1},{'social',{'1nK','1nK'},12,3},{'keep',{'1nL','1nL'},8,1,'townhall post court club library stadium park station depot'}}local uD=zCc(6988);
U.keep=zCc(4187);
local vc=zCc(6989);
local yn=zCc(6990);
local function sD(c)return a.wx(o0(c,1240))end
U.salary=sD
local cm,Ci,nO=1,'office',{office=1,great=1} zZz.Ci1=Ci;zZz.cm2=cm;local function CO(L)zZz.Ci1,zZz.cm2=L,nO[L]or 1 end
function U.tab(j,L)nO[L or'great']=j end
local jf=zCc(3898);
local BL=zCc(3387);
local yv=zCc(3388);
local Di={{'care',{'1nW','1nW'},220},{'clean',{'1nX','1nX'},190},{'safe',{'1nY','1nY'},190}}
at.office=zCc(4401)
local I0=zCc(6991);
local zv zZz.zv3=zv;
at.cvsum=zCc(3617)
local zI=zCc(6992);
local pF,uK=1,1 zZz.pF4=pF;zZz.uK5=uK;
local uJ=zCc(6993);
local dD=zCc(6994);
local F3=zCc(6995);
at.flee=zCc(3648)
at.stance=zCc(5378)
local h3=zCc(2341);
local G9=zCc(6996);
local Ho=zCc(2561);
local zi=zCc(5415);
local I5=zCc(6997);
local FE=zCc(2562);
U.ruin=zCc(3389);
local xu='rail road dam light mast air stat park star bridge canal cathedral opera zoo metro tv'local gB=zCc(5416);
local fo=zCc(5417);
gS=zCc(6998)
local pW=zCc(6999);
U.keepWork=pW
local function GA(o)local q=a.st
local bU=q.day//7
for B,t in ipairs(o.gw)do
if t.e then
local c=q.towns[t.c]local e2,bz=pW(t),a.Towns.stateAcc and a.Towns.stateAcc(c)local ei=bz and q.towns[bz[1]].state>=e2 and bz or c.gov>=e2 and{c.id,'gov'}t.q=t.q or 10
if ei then
a.pay(ei,{c.id,'folk'},e2,'upkeep')if t.q<10 and bU%4==0 then t.q=t.q+1 end
elseif bU%6==0 and t.q>0 then
t.q=t.q-1
if t.q==3 then bw({'1pJ','1pJ'},0,fU:get(t.k)[1],y.pair(c))end
end
end
end
end
local gM=zCc(2563);
local jP=zCc(3899);
local D7={care={'1pK','1pK'},clean={'03+','03+'},safe={'1pL','1pL'},road={'1pM','1pM'}}
local zy=zCc(7000);
local pO zZz.pO6=pO;
at.great=zCc(3900)
sv=zCc(4915)
local fC=zCc(2564);
a.on('night',function()local o=a.st.civ
local b=S()if not o or b.dead then return end
local aa,eB=a.st.day,o.camp
if eB then
if aa>=eB.deb and not eB.done and b.town==eB.c and not b.jail then eB.done=true;ak.push('debate',{c=eB.c})end
if aa>=eB.day then JD(o,eB)end
end
local u=o.plan
if u and aa>=u.d then o.plan=nil;I5(o,b,u)end
end)a.on('week',zCc(2565))a.on('year',zCc(7001))a.on('begin',zCc(3873))local k3=at.city
at.city=zCc(3390)
s.dealsMore[#s.dealsMore+1]={{'1P-','1P-'},'hall',function()local b=a.st.hero;return b.mayor==b.town or y.has(E.town(),'office')end}s.dealsMore[#s.dealsMore+1]={{'1nI','1nI'},'great'}
s.spotMore[#s.spotMore+1]=zCc(5191)
local Gg=zCc(7002);
at.tbuy=zCc(5407)

Sim.coldEnv[2342]=function()return E,M,N,R,a,ak,bi,bw,cB,fU,fr,gS,iO,lo,rq end
Sim.coldEnv[2598]=function()return Ck,E,FE,G9,GA,Ho,K,N,S,U,_,a,aM,aS,ac,ag,ak,bv,bw,fC,fc,fo,fq,fr,gB,gM,h3,iO,kG,lo,oZ,rA,xu,y,zI,zi end
Sim.coldEnv[3110]=function()return CW,M,N,Z,ag,fr,jN,y end
Sim.coldEnv[3366]=function()return BL,E,M,N,U,Z,_,a,aK,aM,d,fc,jN,k3,nL,rA,s,y,yv end
Sim.coldEnv[3622]=function()return AW,E,F3,I0,K,M,N,R,S,Z,a,aS,ac,bc,bi,bv,d,dD,fU,fc,fq,h5,jG,lo,s,uJ,y,zI,zZz end
Sim.coldEnv[3878]=function()return C5,CO,E,Fh,JF,K,M,N,R,S,U,Z,_,a,aS,ak,at,bi,bv,bw,d,fU,fX,fc,fo,fq,fr,gB,gJ,h5,hU,jP,jf,nO,oO,oZ,pW,rq,rw,s,vN,xu,y,zy,zZz end
Sim.coldEnv[4134]=function()return a,nI end
Sim.coldEnv[4390]=function()return BL,CO,Di,E,M,N,S,Z,a,ag,bv,d,fq,fr,gJ,h5,jN,jf,jt,lo,nI,oO,s,sD,uD,vc,y,yn,yv,zZz end
Sim.coldEnv[4646]=function()return a end
Sim.coldEnv[4902]=function()return C5,DR,E,ED,M,N,R,S,Z,a,a8,aK,aM,aS,ag,bv,bw,d,fU,fc,fq,hU,iF,iU,iw,nx,rq,y end
Sim.coldEnv[5158]=function()return DY,S,d,s,y end
Sim.coldEnv[5414]=function()return CV,E,Gg,K,N,R,S,U,a,bi,bw,cB,d,fU,fc,fq,fr,iO,rq,s,y,zi end
Sim.coldEnv[6950]=function()return Ck,D7,E,K,M,N,R,S,U,Z,a,aM,ac,ag,ak,bi,bv,bw,cB,d,dD,fU,fc,fq,gJ,hU,iO,jG,jN,jt,kG,lo,nI,nL,oZ,s,sD,uD,uJ,vN,vc,y,yn end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,s,E,y,K,ag,ak,X=a.L,a.U,a.Hero,a.Town,a.W,a.K,a.Scene,a.A
local at,Z,M,N,ah=s.screens,a.clamp,math.min,math.max,a.F
local fp={}a.Law=fp
local ek,ti,R=336,99999,40
local cG=a.Story and a.Story.sums or function(l)return l end
local function G(f)if type(f)~='table'then return f end return d(f[1],f[2])end
local aM=a.data(1258,0,26,"|resist:01|arson:02|murder:03|felony:04|armed:05|raid:06|raid_try:07|robbery:08|robbery_try:09|banditry:0A|extortion:0B|threats:0C|burglary:0D|illegal:0E|bribe_try:0F|bribe:0G|graft:0H|desertion:0I|carry:0J|keep:0K|confess:0L|tip:0M|theft:0N|escape:0O|treasury:0P|debt:0Q")local nF=a.data(1284,34,38,"|first:0Z|back:0a|eve:0b|acts:0c")local te=a.data(1322,6,14,"|fine:07|soft:08|hard:09|calm:0A|sweat:0B|obj:0C|plead:0D|judge:0E")fp.CASES=te
local function S()return a.st.hero end
local p=E.q
local dL=zCc(4357);
local function sa()return K.natOf(E.town())end
local rE=zCc(4358);
E.CAUSE.verdict={'1xD','1xD'}local aK=zCc(7003);
local fX=zCc(7004);
local bc=zCc(7005);
fp.code=zCc(4359);
local eJ=zCc(4363);
fp.span=eJ
local wj=zCc(4364);
local mH=zCc(7006);
local v6=zCc(7007);
fp.open=zCc(7008);
local s2=zCc(4360);
fp.risk=zCc(4361);
fp.crime=zCc(7009);
function fp.case(bq)local cn=a.st and a.st.law
if cn then for B,o in ipairs(cn.cs)do if o.nat==bq then return o end end end
end
fp.wanted=zCc(3917);
local B2=zCc(7010);
local yp=zCc(7011);
local qi=zCc(7012);
local e2=zCc(7013);
local Aw=zCc(7014);
local bp=zCc(7015);
local jA=zCc(7016);
fp.jail=zCc(7017);
local dt=zCc(7018);
local yf=zCc(7019);
local A2=zCc(7020);
local x0=zCc(7021);
local x9=zCc(7022);
local A1=zCc(7023);
local EP=zCc(7024);
local EX=zCc(7025);
local uB=zCc(7026);
local sX=zCc(7027);
local Go=zCc(7169);
local xD={'resp',{'1xz','1xz'},'guard',{'1x+','1x+'},'days',{'1x-','1x-'}}
local dn=zCc(7170);
local function rp(aZ)return setmetatable({},{__index=function(B,k)local u=a.st.scenes and a.st.scenes[1]return u and aZ(u.a)[k]end})end
ak.def('jail',{t=function(i)return G(nF:get(i.k).t)end,x=function(i)return G(nF:get(i.k).x)end,
o=rp(zCc(7171))})ak.def('lawday',{t={'1y0','1y0'},
x=zCc(7172),o=rp(zCc(7173))})local cd=zCc(7174);
ak.def('lawsaid',{t={'1yF','1yF'},x=zCc(7175),
o={{{'1yH','1yH'},cd},{{'1yI','1yI'},function(i)return cd(i,true)end}}})local zX=zCc(7176);
local e7=a.Day.one
a.Day.one=function()if S().jail then zX()else e7()end end
local ax=X.can
X.can=function(i,k,h)if S().jail then return d(-7955),'other'end
return ax(i,k,h)end
local ae=s.home
s.home=function(ab,cL)local b=a.st and a.st.hero
if b and b.jail and not b.dead and(not ab or ab=='town'or ab=='place'or ab=='map'or ab=='deals')then ab='prison'end
ae(ab,cL)end
local m6=zCc(7177);
a.on('night',function()local q=a.st
local b,cn,aa=q.hero,q.law,q.day
if not b or b.dead or not cn then return end
local C=b.jail
if not C then
if b.army then return end
for k=#cn.cs,1,-1 do if not b.jail then Go(cn,k)end end
return
end
if C.kill then
local u=q.scenes and q.scenes[1]if aa>=C.kill-1 and not C.eve then C.eve=1;ak.push('jail',{k='eve'})end
if aa>=C.kill and not(u and u.a.k=='eve')then
C.kill=nil
if a.rnd(100)>8 then b.health,b.hurt=0,{verdict=1000}return end
C.kind='life'aK({'1yL','1yL'})
end
end
if C.served%84==0 and C.served>0 and C.kind~='death'and a.rnd(28)==1 then
if C.kind=='life'then dt(C,20*ek,{'1yM','1yM'})elseif(C.kills or 0)>0 then dt(C,N(1,C.left*4//5),{'1yN','1yN'})
else dt(C,C.left<ek and 1 or C.left*3//5,{'1yO','1yO'})end
end
C.served=C.served+1
if not C.kind then C.left=C.left-1 end
local i,j,c=C.act,C.served,E.town()
if i==1 then E.fx({mood=3});if j%3==0 then C.guard=M(100,C.guard+1)end
elseif i==2 then
if c.gov>=R then a.pay({c.id,'gov'},'hero',R,'prison')end
C.guard=M(100,C.guard+1)if j%4==0 then b.skill=M(100,b.skill+1)end
elseif i==3 then E.fx({mood=2});if j%3==0 then cn.lore=M(100,cn.lore+1)end
elseif i==4 then E.fx({mood=1,health=1})elseif i==5 then C.resp=M(100,C.resp+1);if j%2==0 then C.guard=N(0,C.guard-1)end
else
C.dig=M(100,C.dig+5+p(1))if a.rnd(100)<=(C.guard<35 and 5 or 3)then
local ad=N(20,M(C.total,9000)//10)if not C.kind then C.left,C.total=C.left+ad,C.total+ad end
C.dig,C.guard,C.act=0,N(0,C.guard-25),1
aK({'1yP','1yP'},eJ(ad))end
end
if C.resp<12 and a.rnd(12)==1 then
b.health=N(8,b.health-6)E.fx({mood=-6})a.news({'1yQ','1yQ'},0)
end
if not C.kind and C.left<=0 then
b.jail=nil
if C.from then
a.pay(c.gov>=8*R and{c.id,'gov'}or'world','hero',8*R,'prison')aK({'1yR','1yR'},y.pair(c),a.money(8*R))
else aK({'1yS','1yS'})end
elseif aa>=C.next and(C.kind or C.left>2)and ak.waiting()==0 then
local ly,fP=C.told or 0,{}for k=1,nF.n do if ly>>(k-1)&1==0 and(k<=nF.n-10 or C.served>300)and a.fresh('jl'..k,8)then fP[#fP+1]=k end end
C.next=aa+7+a.rnd(6)+M(C.total,9000)//60+M(80,C.served//12)local k=fP[1]and fP[a.rnd(#fP)]if k and ak.push('jail',{k=k})then a.fresh('jl'..k,0,true)end
end
end)local b4=zCc(7178);
local gk=zCc(7179);
at.law=zCc(4362)
at.lawcode=zCc(4365)
at.plea=zCc(4627)
at.breakout=zCc(3363)
at.prison=zCc(4646)
s.dealsMore[#s.dealsMore+1]={{'1ys','1ys'},'law'}s.spotMore[#s.spotMore+1]=zCc(5192)
a.on('begin',function()a.st.law=nil end)
Sim.coldEnv[3367]=function()return S,d,uB end
Sim.coldEnv[3879]=function()return fp end
Sim.coldEnv[4391]=function()return E,G,K,M,N,S,Z,a,at,d,dL,eJ,ek,fp,gk,p,rE,s,s2,sa,wj,y end
Sim.coldEnv[4647]=function()return A1,A2,E,EP,EX,G,M,S,a,b4,bc,bp,cG,d,dL,e2,eJ,ek,m6,mH,nF,s,x0,x9,y,yf end
Sim.coldEnv[5159]=function()return G,M,N,R,S,a,cG,d,fX,s,te,y end
Sim.coldEnv[6951]=function()return A2,Aw,B2,E,G,K,M,N,R,S,Z,a,aK,aM,ag,ah,ak,d,dL,dt,e2,eJ,ek,fX,fp,jA,mH,p,rE,s,s2,sa,ti,v6,wj,x0,x9,y,yf,yp end
Sim.coldEnv[7207]=function()return Aw,E,G,K,M,N,S,Z,a,aK,ae,ah,ak,bc,d,dL,dn,e2,eJ,ek,fX,fp,mH,nF,p,qi,rE,s,sX,sa,xD,y,zX end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,ag,K,y,E,X,s=a.L,a.K,a.W,a.Town,a.Hero,a.A,a.U
local Z,M,N,bj=a.clamp,math.min,math.max,a.hash
local bk={}a.Towns=bk
E.CAUSE.ruin={'1zy','1zy'}local c6=a.data(1336,0,12,"|res:01|left:02|sick:03|folk:04|find:05|caught:06|night:07|raze:08|revive:09|gone:0A|back:0B|theft:0C")local function ac(c)local q=a.st
q.tl=q.tl or{}local n=q.tl[c.id]if not n then n={};q.tl[c.id]=n end
return n
end
local im=zCc(7180);
local function jN(c)return a.Civic and a.Civic.scales and a.Civic.scales(c)end
local hx=zCc(3357);
local nG={mine='m',sawmill='w',fishery='f'}function bk.dry(c,z)local L=nG[z];return L and hx(c,L)<=0 end
bk.left=zCc(5193);
local E6=y.build
y.build=zCc(3874);
local ce=zCc(7181);
local FG=zCc(7182);
local IQ=zCc(7183);
bk.outbreak=zCc(7184);
function bk.sick(c)local n=a.st.tl and a.st.tl[c.id];return n and n.sick and n.sk or nil end
local function IP(c,n,b)if not n.sick then return end
n.sick=n.sick-1
if n.sick<=0 then n.sick=nil;return end
if b and b.town==c.id and not b.ill and not b.dead and not b.jail and a.rnd(100)<=Z(16-b.health//10,3,14)then
b.ill={sev=2,days=0,len=10}a.news({'1+v','1+v'},c.id,c6:get('sick')[n.sk][1])
if a.Body then a.Body.stop=a.T(c6:get('sick')[n.sk][1])end
end
end
function bk.tax(c)local Y=a.st.civ and a.st.civ.of
if Y and Y.c==c.id and Y.tax then return Y.tax end
return c.tax or 10
end
function y.pull(c)return Z(100-(bk.tax(c)-10)*8,40,140)end
function bk.lean(c)
local u=a.Civic and a.Civic.econ and a.Civic.econ(c)return u==4 and 2 or u==3 and 1 or 0
end
local Jd=zCc(7185);
local Fs=zCc(2566);
local pW=zCc(7186);
local function kq(o)return o.prod+o.trade==0 end
local function Gc(c,n)local o=y.scan(c)if not n.gone and kq(o)and o.res<=3 and#c.plots>0 and(o.shut+o.ruins)>0 then
n.gone,n.razed=a.year(),nil
local i,e=bj(a.st.seed,c.id,8811)%6+1,bj(a.st.seed,c.id,8812)%6+1
n.who=o.res>0 and(i==e and tostring(i)or i..','..e)or(bj(a.st.seed,c.id,8813)%2==0 and'5'or nil)im(c6:get('gone'),c,y.pair(c))if ce(c)then a.Echo.push('tl_empty',{})end
elseif n.gone and not(kq(o)and o.res<=3)then
n.gone,n.who,n.razed=nil,nil,nil
im(c6:get('back'),c,y.pair(c))end
end
function bk.gone(c)local n=a.st and a.st.tl and a.st.tl[c.id];return n and n.gone end
local GM=y.leave
y.leave=zCc(3875);
local Gd=zCc(7187);
local iM,t4={},nil
local function y0()iM,t4={},nil end
a.on('begin',y0);a.on('clear',y0)
function bk.capital(c)if t4~=a.st then iM,t4={},a.st end
local bq=c.nat or 1
local o=iM[bq]if o==nil then
o=false
for B,h in ipairs(a.st.towns)do if h.cap and(h.nat or 1)==bq then o=h end end
iM[bq]=o
end
return o or nil
end
function bk.people(c)local n=ac(c)
if not n.np or n.npy~=a.year()then
local j,bq=0,c.nat or 1
for B,h in ipairs(a.st.towns)do if(h.nat or 1)==bq then j=j+y.pop(h)end end
n.np,n.npy=j,a.year()end
return n.np
end
function bk.market(c)local n=ac(c)local A=a.st.day//28
if n.mm==A then return n.mr,n.mk and a.st.towns[n.mk],n.mkm,n.mrl end
local bL,an,pl,rg=y.pop(c),nil,0,false
for B,bH in ipairs(K.roadsOf(c.id))do
local D=a.st.towns[bH[1]==c.id and bH[2]or bH[1]]local cE=y.pop(D)if cE>bL and(not an or cE*100//(bH[3]+20)>y.pop(an)*100//(pl+20))then an,pl,rg=D,bH[3],bH[4]==1 end
end
local dg
if not an then
dg=#K.roadsOf(c.id)==0 and 40 or(y.rail(c)or c.cap)and 100 or 94
elseif rg then dg=96
else
dg=Z(92-pl//4+(a.year()>=1928 and 4 or 0),50,92)local hq=a.month()if hq==3 or hq==4 then dg=dg-15 end
end
n.mm,n.mr,n.mk,n.mkm,n.mrl=A,dg,an and an.id or nil,pl,rg
return dg,an,pl,rg
end
local kP,qT={},nil zZz.kP0=kP;
a.on('begin',function()zZz.kP0,qT={},nil end);a.on('clear',function()zZz.kP0,qT={},nil end)local function wE(z)local q=a.st
if qT~=q then zZz.kP0,qT={},q end
local b=q and q.hero
local Y=q and q.civ and q.civ.of
return b and(b.town==z or Y and Y.c==z)end
local vI=a.pay
function a.pay(aR,aq,O,aP)vI(aR,aq,O,aP)if not a.st then return end
for dX=1,2 do
local i=dX==1 and aR or aq
if type(i)=='table'and i[2]=='gov'and wE(i[1])then
local n=zZz.kP0[i[1]]if not n then n={};zZz.kP0[i[1]]=n end
do
local mX=n.lg
if not mX then mX={};n.lg=mX end
local L=(dX==1 and'-'or'+')..aP
local o=(mX[L..'_c']or 0)+O
mX[L]=(mX[L]or 0)+o//100
mX[L..'_c']=o%100
end
end
end
end
local JH=y.week
function y.week(c,dJ)if not dJ then
if wE(c.id)then local n=zZz.kP0[c.id]or{};zZz.kP0[c.id]=n;n.lw,n.lg=n.lg,{}else zZz.kP0[c.id]=nil end
end
return JH(c,dJ)end
local xP=a.data(1348,0,21,"|project:01|tax:02|wages:03|upkeep:04|state:05|subsidy:06|remit:07|services:08|land:09|fine:0A|build:0B|repair:0C|loan:0D|rules:0E|event:0F|bribe:0G|theft:0H|gift:0I|study:0J|care:0K|other:0L")local D5={grant='subsidy',works='build'}
bk.ledger=zCc(3391);
a.on('week',function()local q=a.st
if not q or not q.towns then return end
local b=q.hero
for B,c in ipairs(q.towns)do
local n=ac(c)IP(c,n,b)Gc(c,n)end
local c=q.towns[b and b.town or 0]if c then Fs(c,b)end
end)a.on('year',zCc(7188))local function BO(c)local A=a.month()local oy=a.winter()and 125 or(A>=8 and A<=10)and 85 or 100
local n=a.st.tl and a.st.tl[c.id]if n and n.sick then oy=oy+20 end
return oy
end
for B,z in ipairs{'buy_food','meal'}do
local i=X.by[z]
if i then
local aN=i.cost
i.cost=function(c,k)local o=type(aN)=='function'and aN(c,k)or aN;return o*BO(c or E.town())//100 end
end
end
local uo=zCc(5194);
local n2=zCc(7189);
local function aJ(z,ab,eR)eR.id,eR.cat,eR.name=z,'ruin',ab
eR.mins,eR.cost,eR.tire=eR.mins or 0,0,eR.tire or 0
eR.from,eR.to=eR.from or 0,eR.to or a.DAY+1
X.by[z]=eR
return eR
end
local b8=zCc(7190);
aJ('ruin_look',{'1-C','1-C'},{mins=120,tire=15,from=60,to=780,test=zCc(5214),run=zCc(7191)})aJ('ruin_sleep',{'1-F','1-F'},{test=zCc(5215),
run=zCc(7192)})aJ('ruin_folk',{'1-H','1-H'},{mins=90,from=180,to=780,test=zCc(7193),run=zCc(7194)})local m9=zCc(5216);
local cc=zCc(3392);
local k3=s.screens.city
s.screens.city=zCc(3393)
s.spotMore[#s.spotMore+1]=zCc(5195)
local nK=a.data(1369,0,8,"|why:01|w:02|s:03|c:04|h:05|f:06|t:07|n:08")local p6=zCc(3876);
local Ao=zCc(3121);
a.on('begin',Ao)s.journalTabs=s.journalTabs or{}s.journalTabs[#s.journalTabs+1]={{'1-u','1-u'},zCc(3122)}
Sim.coldEnv[2600]=function()return M,N,a,c6,jN end
Sim.coldEnv[3112]=function()return Ao,K,a,bj,c6,nK,p6,y end
Sim.coldEnv[3368]=function()return BO,D5,E,X,a,ac,bj,bk,c6,cc,d,k3,m9,nG,wE,xP,y,zZz end
Sim.coldEnv[3880]=function()return E6,GM,K,a,ag,bk,kq,nG,pW,y end
Sim.coldEnv[5160]=function()return N,X,a,bk,c6,d,hx,m9,nG,s,uo,y end
Sim.coldEnv[7208]=function()return E,FG,Gd,IQ,Jd,K,M,N,Z,a,ac,ag,b8,bj,bk,c6,ce,d,hx,im,jN,n2,y end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,s,E,y,K,ak=a.L,a.U,a.Hero,a.Town,a.W,a.Scene
local G,ah,Z,N,M,aj=a.T,a.F,a.clamp,math.max,math.min,a.rnd
local R=a.Story and a.Story.RATE or 40
local at=s.screens
local function S()return a.st.hero end
local function d5(j)return aj(100)<=j end
local p=E.q
local al=a.data(1377,0,30,"|rank:01|part:02|med:03|ends:04|maim:05|kind:06|foe:07|style:08|inst:09|songk:0A|names:0B|ta:0C|tb:0D|hall:0E|good:0F|bad:0G|maimed:0H|pension_first:0I|army_call:0J|draft:0K|patrol:0L|ring_fix:0M|bd_fight:0N|bd_fan:0O|bd_crit:0P|bd_lost:0Q|bd_radio:0R|bd_twin:0S|bd_offer:0T|bd_yard:0U")local function df()local q=a.st
local A=q.mil
if not A then A={dr=0,rw=0,rl=0,rr={0,0,0},rlast=-9,rch={},rwon=0};q.mil=A end
return A
end
local function l_()local q=a.st
local A=q and q.mil
local x=A and A.f
return x and x.war and q.hero and not q.hero.dead and x or nil
end
local function bi(z,j)a.Self.fame(z,j)end
local cV=zCc(7195);
local b6=zCc(7196);
local ex=zCc(7197);
local fF=zCc(7198);
local iO=zCc(7199);
local n0=zCc(4660);
local iy=zCc(7200);
local fX=zCc(7201);
local bc=zCc(4661);
local function vD(t,h,m,i,e)local o=i*2//3
t:polyline({h-i,m,h-o,m-e,h+o,m-e,h+i,m,h+o,m+e,h-o,m+e,h-i,m})end
local pg=zCc(7202);
local p3=zCc(7203);
local as=zCc(7204);
local kQ={}a.Maim=kQ
local dl=a.BodyParts
local aM={arm={'arms',2},leg={'legs',2},lame={'legs',1},blind={'eyes',3},deaf={'ears',2}}
local CB=zCc(7205);
local cy=zCc(5217);
kQ.has=cy
function kQ.any()return dl.marked(S())end
kQ.unfit=zCc(5658);
local aS
kQ.give=zCc(7206);
local jx=zCc(7207);
local vA=E.unfit
function E.unfit(bT,c,bt)return kQ.unfit(bT)or vA(bT,c,bt)end
E.CAUSE.war={'23A','23A'}local EJ=zCc(7208);
local tx={420,560,900,1400,1900}local function g1(n)return al:get('rank')[n]end
local function kI()
local q,A=a.st,df()local be=a.Press and a.Press.active('war',q.hero.town)if not be then return end
local r=A.w
if not r or r.at~=be.at or r.d0~=be.left+q.day//7 then
local gF=q.nn or 1
local i=K.natOf(q.towns[be.at]or E.town())r={at=be.at,d0=be.left+q.day//7,a=i,b=gF>1 and(i+a.hash(q.seed,be.at,q.day,89)%(gF-1))%gF+1 or 0,tilt=0}
A.w=r
end
return r
end
local function tS(bq)local r=kI()return r and(r.b==0 or r.a==bq or r.b==bq)and r or nil
end
local uy=zCc(7209);
local function hS()df().f=nil;S().army=nil end
local hj=zCc(7210);
local F7=zCc(7211);
local EW=zCc(7212);
local ae=zCc(7213);
local Fz=zCc(7214);
local FN=zCc(7215);
local Jr=zCc(7216);
at.front=zCc(3841)
local sc=s.go
function s.go(ab,cL)if l_()and ab~='front'and ab~='scene'and ab~='menu'and not s.bare[ab]then
local ai=s.stack[#s.stack]
if ai and ai[1]=='front'then return end
ab,cL='front',nil
end
return sc(ab,cL)end
local Hu=a.Day.live
function a.Day.live(j,kE)local x=l_()if not x then
Hu(j,kE)if l_()then s.home('front')end
return
end
local q,b=a.st,a.st.hero
local Fu=q.day
for B=1,j do
if q.day>=x.at or x.over or b.dead then break end
b.food,b.ill=100,nil
if b.health<45 then b.health=45 end
E.night('ward')end
if b.dead then a.forget();s.home('dead');return end
a.save()a.note(ah(d(-8459),q.day-Fu))
end
local q1={{'sport dance',70,100,5,5,7},{'sport dance drink',50,80,8,5,3},{'drink',130,300,6,5,5}}local zF=zCc(4662);
local Bi=zCc(4663);
local BD=zCc(4664);
local Ij=zCc(4665);
local ze=zCc(7217);
local zl={}at.ring=zCc(4666)
local cm,bK,gz=1,nil,nil zZz.cm0=cm;zZz.bK1=bK;zZz.gz2=gz;
local function lQ()return a.st.band end
local mW=zCc(7218);
local bP=zCc(7219);
local Bp=zCc(7220);
local b4=zCc(7221);
local an=zCc(7222);
local Gj=zCc(7223);
local yL=zCc(7224);
local HV=zCc(7225);
local vL=zCc(7226);
local Ic=zCc(7227);
local rs=zCc(7228);
local Ib=zCc(7229);
local oG=zCc(7230);
local oz=zCc(7231);
local a4=zCc(7232);
local cp=zCc(3142);
local I6=zCc(7233);
at.band=zCc(3329)
local wT={'bd_fight:g','bd_fan','bd_crit','bd_lost','bd_radio:r','bd_twin:b','bd_offer:gb','bd_yard'}local a8=zCc(7234);
local aK=zCc(7235);
local Ee={go=function()return uy(true)end,quit=function()hS();df().mil=nil end,
hide=zCc(7236),run=zCc(7237),
fixtake=zCc(7238),fixno=function()return not d5(33-p(6)*5)end,fixwin=zCc(7239),radio=zCc(7240),letgo=zCc(7241),}local EN=zCc(7242);
local function f4(k)return{function(i)return aK(a8(i).o[k][1],i)end,function(i)return EN(i,k)end,can=function(i)
local D=a8(i).o[k]if D[2]and D[2].cash and S().cash<-D[2].cash*R then return d(-226)end
if D.sp=='run'and(a.st.nn or 1)<2 then return d(-8574)end
end}end
local mu={f4(1),f4(2),f4(3)}local function eR(z,j)ak.def(z,{t=function(i)return G(a8(i).t)end,x=function(i)return aK(a8(i).x,i)end,o={table.unpack(mu,1,j)}})end
eR('draft',3);eR('army1',1);eR('army2',2);eR('army3',3)
aS=zCc(7243)
local JI=zCc(7244);
a.on('week',zCc(2567))a.on('begin',zCc(3877))s.dealsMore[#s.dealsMore+1]={{'23m','23m'},'front',function()return a.st.mil and a.st.mil.f~=nil end}
s.dealsMore[#s.dealsMore+1]={{'24W','24W'},'ring'}s.dealsMore[#s.dealsMore+1]={{'1Ih','1Ih'},'band'}s.spotMore[#s.spotMore+1]=zCc(5196)
a.Army={front=l_,war=tS}
Sim.coldEnv[2601]=function()return E,JI,K,M,N,R,a,aS,aj,ak,b6,cV,cy,df,fF,hS,iO,kI,kQ,tS,tx,y end
Sim.coldEnv[3113]=function()return a,lQ,s,vD end
Sim.coldEnv[3369]=function()return Bp,E,G,Gj,HV,I6,Ib,Ic,K,N,R,S,a,a4,ah,al,b4,cV,cp,d,lQ,n0,oG,oz,p3,rs,s,vL,y,yL,zZz end
Sim.coldEnv[3881]=function()return E,EW,FN,Fz,G,Jr,S,a,ae,ah,al,d,df,fX,g1,iy,n0,p,s,tx,y,zZz end
Sim.coldEnv[4649]=function()return BD,Bi,E,G,Ij,M,N,R,S,a,al,bc,d,df,dl,n0,p,q1,s,y,zF,ze,zl end
Sim.coldEnv[5161]=function()return Bp,EJ,G,K,S,a,aM,al,cy,d,df,dl,lQ,s,tS,tx,uy,y,zZz end
Sim.coldEnv[5673]=function()return S,dl end
Sim.coldEnv[7209]=function()return BD,Bi,CB,E,Ee,F7,G,K,M,N,R,S,Z,a,a4,a8,aK,aM,aS,ah,aj,ak,al,an,as,b4,b6,bP,bi,cV,cy,d,d5,df,dl,ex,fF,fX,g1,hS,hj,iO,iy,jx,kI,kQ,lQ,l_,mW,n0,p,p3,pg,q1,s,uy,vD,wT,y,yL,zF end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,y,E,s,X=a.L,a.Town,a.Hero,a.U,a.A
local Z,N,bj=a.clamp,math.max,a.hash
local aO={}a.Rules=aO
local fc={{'drink',1900,0,1,0,1,-4,-3,-4,0,0,-10},{'smoke',1920,0,1,1,0,-1,-2,-3,0,-10,0},{'dry',1910,1950,1,0,-2,-10,-6,-8,0,0,30},
{'curfew',1900,0,0,0,2,-4,-5,-5,0,0,-40},{'sunday',1900,0,0,0,0,-3,1,2,0,0,0},{'vacc',1900,0,1,0,0,0,-2,-3,200,-50,0},{'lamps',1900,0,0,0,1,1,2,2,300,0,-25},{'meals',1920,0,1,0,0,0,3,3,400,0,0},{'casino',1900,0,0,0,-1,5,-1,-2,-150,0,20},{'vendors',1900,0,0,-1,0,3,1,2,0,0,5},
{'dogs',1900,0,0,1,0,0,0,-1,50,-5,0},{'quiet',1900,0,0,0,0,-2,1,1,0,0,0},}local h9={}for g,u in ipairs(fc)do h9[u[1]]=g end
local c6=a.data(1407,0,12,"|drink:01|smoke:02|dry:03|curfew:04|sunday:05|vacc:06|lamps:07|meals:08|casino:09|vendors:0A|dogs:0B|quiet:0C")local function bn(c,z)return c.rul and c.rul[z]end
local gB=zCc(7245);
function aO.on(c,z)return bn(c,z)~=nil end
function aO.scales(c,v)if not c.rul then return end
for z in pairs(c.rul)do
local u=fc[h9[z]]
if u then v.care,v.clean,v.safe=v.care+u[4],v.clean+u[5],v.safe+u[6]end
end
end
local Df={trade=7,sick=11,crime=12}function aO.pct(c,bX)local j,n3=100,Df[bX]if bX=='trade'and c.projects then j=j+a.Civic.localBonus(c,'econ')end
if not c.rul then return j end
for z in pairs(c.rul)do local u=fc[h9[z]];if u then j=j+u[n3]end end
return N(10,j)end
local CC=a.Towns.trade
a.Towns.trade=function(c)return aO.pct(c,'trade')*(CC and CC(c)or 100)//100 end
local rm=X.can
function X.can(i,k,h)if i.tag=='drink'and a.st and a.st.hero and bn(E.town(),'dry')then return d(-8644),'other'end
return rm(i,k,h)end
local t2=zCc(7246);
local la=zCc(7247);
a.on('week',zCc(2568))a.on('year',zCc(7248))local b3=zCc(3394);
s.screens.rules=zCc(4673)
local vz=s.screens.office
s.screens.office=zCc(4402)
local k3=s.screens.city
s.screens.city=zCc(3395)

Sim.coldEnv[2602]=function()return N,a,fc,h9,y end
Sim.coldEnv[3370]=function()return E,a,b3,bn,c6,d,fc,k3 end
Sim.coldEnv[4394]=function()return a,d,s,vz end
Sim.coldEnv[4650]=function()return Z,a,bn,c6,d,fc,gB,la,t2,y end
Sim.coldEnv[7210]=function()return a,bj,bn,c6,fc,gB,la,t2,y end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,K,y,E,X,s,I,bj,Z=a.L,a.W,a.Town,a.Hero,a.A,a.U,a.Map,a.hash,a.clamp
local at,M,N=s.screens,math.min,math.max
local R=a.Story and a.Story.RATE or 40
local aO={}a.Road=aO
local gb,cm=nil,1 zZz.gb0=gb;zZz.cm1=cm;
E.CAUSE.road={'27M','27M'}
local G=zCc(5422);
local cG=zCc(7249);
local function aK(l)a.note(l);return false end
local function bn()local q=a.st
if zZz.gb0 and zZz.gb0.st~=q then zZz.gb0=nil end
local b=q and q.hero
if not b or b.dead then return end
if q.way and(b.jail or b.army)then q.way=nil end
return zZz.gb0 or q.way
end
local fX=zCc(7250);
aO.wheels=zCc(5432);
local ir=aO.wheels
local wz=zCc(7251);
local lB=zCc(7252);
local mo=a.data(1419,18,18,nil)local DU={{'290','290'},{'291','291'},{'292','292'},{'293','293'},{'294','294'}}
local dn=zCc(7253);
local Cl=zCc(7254);
local function hT(r)return a.st.roads[r.r]end
local dI=zCc(7255);
local dc=zCc(7256);
local pU=zCc(7257);
local bp=zCc(7258);
local BR=zCc(7259);
local xS={per=0,add=0,fare=0,tire=0}local q7=zCc(7260);
local pY=zCc(7261);
local iI={{'297','297'},{'21T','21T'},{'298','298'},{'21N','21N'},{'299','299'}}local tD,wR,Dr={100,110,115,130,120},{0,4,6,8,11},{140,230,270,290,380}
local hD=zCc(7262);
local EI=zCc(7263);
local d6=zCc(7264);
local gS=zCc(7265);
local kG=zCc(7266);
aO.start=zCc(7267);
local CG=zCc(7268);
aO.stop=zCc(7269);
aO.go=zCc(7270);
local B1=zCc(7425);
local re=zCc(7426);
aO.answer=zCc(7427);
aO.rest=zCc(7428);
aO.night=zCc(7429);
aO.service=zCc(7430);
aO.onward=zCc(7431);
local q0={} zZz.q02=q0;a.on('begin',function()zZz.q02={}end);a.on('clear',function()zZz.q02,zZz.gb0={},nil end)local dg=zCc(5423);
local Aa=zCc(7432);
local nP={{'bus','depot',{'29s','29s'},'bus',{'29t','29t'}},
{'train','station',{'29u','29u'},'train',{'29v','29v'}},{'ship','port',{'29w','29w'},'sea',{'29x','29x'}},{'air',nil,{'29y','29y'},'plane',{'29z','29z'}}}
local sT=zCc(5424);
aO.ticket=sT
local IE=zCc(7433);
local ws=zCc(7434);
aO.travel=zCc(7435);
aO.buy=zCc(7436);
local hp=zCc(5434);
aO.lift=zCc(7437);
local zf=zCc(7438);
local dE=zCc(7439);
local Fg,a8=a.Story.tick,a.Scene.tick
function a.Story.tick()if not(bn()and zZz.gb0)then return Fg()end end
function a.Scene.tick()if not(bn()and zZz.gb0)then return a8()end end
aO.tick=zCc(7440);
local I2=zCc(7441);
local uI=zCc(7442);
s.heavy.way=zCc(7443)
local hA=zCc(7444);
local si=zCc(7445);
local cc=zCc(7446);
local D8={{'2A5','2A5'},{'2A6','2A6'},{'2A7','2A7'},{'2A8','2A8'},
{'2A9','2A9'},{'2AA','2AA'},{'2AB','2AB'},
{'2AC','2AC'},{'2AD','2AD'},{'2AE','2AE'}}
local hY=zCc(7447);
local F_=zCc(7448);
local hX=zCc(7449);
at.way=zCc(5439)
at.roadrules=zCc(4667)
at.trip=zCc(5433)
at.tickets=zCc(5425)
local ae=s.home
function s.home(ab,cL)if bn()and not s.bare[ab or'town']then ab,cL='way',nil end
return ae(ab,cL)end
local cS=a.Day.live
function a.Day.live(j,kE)if zZz.gb0 then if zZz.gb0.st==a.st then return dE()end zZz.gb0=nil end
if bn()then return(a.st.way.at and a.Wild or aO).night()end
return cS(j,kE)end
aO.apply,aO.tally,aO.arrive,aO.lookAt,aO.RATE,aO.SKY,aO.SLOW=dn,Cl,q7,pY,R,iI,tD
a.on('begin',zCc(3878))
Sim.coldEnv[3883]=function()return a,zZz end
Sim.coldEnv[4651]=function()return d end
Sim.coldEnv[5419]=function()return E,G,K,M,N,R,Z,a,aK,aO,at,bj,bn,cG,d,dg,hX,hp,ir,lB,nP,s,sT,wz,y,zZz end
Sim.coldEnv[7211]=function()return BR,CG,Dr,E,G,I,K,M,N,R,X,Z,a,aK,bj,bn,bp,d,d6,dI,dc,fX,gS,hD,hT,iI,ir,pU,pY,q7,s,tD,wR,xS,y,zZz end
Sim.coldEnv[7467]=function()return Aa,B1,CG,Cl,D8,DU,E,EI,F_,G,I,I2,IE,K,M,N,R,X,Z,a,aK,aO,bn,bp,cG,cc,d,d6,dE,dI,dg,dn,hA,hD,hT,hY,hp,ir,kG,lB,mo,nP,pU,pY,q7,re,s,sT,si,uI,ws,wz,y,zf,zZz end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,K,y,E,s,I,aO,bj=a.L,a.W,a.Town,a.Hero,a.U,a.Map,a.Road,a.hash
local U,at=a.Check,s.screens
local aU={}a.Wild=aU
local function G(f)return a.T(f)end
local function aK(l)a.note(l);return false end
local ba=zCc(7450);
local nY=zCc(7451);
aU.here=ba
local tg={p=75,a=75,f=90,h=105,H=115,m=150}local nH={p={'2BW','2BW'},a={'2BX','2BX'},f={'0DB','0DB'},h={'0DC','0DC'},H={'0DD','0DD'},m={'0DE','0DE'}}
local hD=zCc(7452);
local ap=zCc(7453);
local jg=zCc(7454);
local em=zCc(7455);
local mZ={} zZz.mZ0=mZ;a.on('clear',function()zZz.mZ0={}end)aU.path=zCc(7456);
local nM=a.data(1437,10,10,nil)aU.spot=zCc(7457);
aU.found=zCc(7458);
aU.spotName=zCc(7459);
local lp=zCc(7460);
local hA=zCc(7461);
local Ec={{'2Bs','2Bs'},{'2Bt','2Bt'},{'2Bu','2Bu'},{'2Bv','2Bv'},{'2Bw','2Bw'},{'2Bx','2Bx'}}
local lc=zCc(7462);
local nx=a.data(1447,10,10,nil)local ax=zCc(7463);
aU.acts=zCc(7464);
aU.act=zCc(7465);
local mo=a.data(1457,20,20,nil)local gB=zCc(7466);
aU.pick=zCc(7467);
local Au=zCc(7468);
aU.answer=zCc(7469);
local bW=zCc(7470);
function aU.far(k)local B,j=bW(k);return j end
aU.start=zCc(7471);
aU.aim=zCc(7472);
aU.back=zCc(7473);
local gS=zCc(7474);
local bN=zCc(7475);
aU.walk=zCc(7476);
aU.stay=zCc(7477);
aU.rest=zCc(7478);
local xo={{'2EY','2EY'},{'2EZ','2EZ'},{'2Ea','2Ea'},
{'2Eb','2Eb'}}aU.night=zCc(7479);
local cc=zCc(7480);
aU.name=zCc(7481);
local hX=zCc(7482);
local jW=at.way
at.way=zCc(7483)
at.wild=zCc(7484)

Sim.coldEnv[7468]=function()return Au,E,Ec,G,I,K,U,a,aK,aO,aU,ap,ax,bN,bW,ba,bj,cc,d,em,gB,gS,hA,hD,hX,jW,jg,lc,lp,mo,nH,nM,nY,nx,s,tg,xo,y,zZz end
end

end}
