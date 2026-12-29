return{function(...)
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,s,y,E,K,ag,aj,_=a.L,a.U,a.Town,a.Hero,a.W,a.K,a.Scene,a.People
local at,Y,M,N=s.screens,a.clamp,math.min,math.max
local R=a.Story and a.Story.RATE or 40
local T={}a.Civic=T
local DQ={townhall=true,court=true,police=true}
E.CAUSE.doom={'1gh','1gh'}local iD=a.data(1190,0,31,"|debate:01|m1:02|m2:03|m3:04|m4:05|m5:06|m6:07|m7:08|m8:09|m9:0A|m10:0B|m11:0C|m12:0D|m13:0E|m14:0F|m15:0G|g1:0H|g2:0I|g3:0J|g4:0K|g5:0L|g6:0M|omen:0N|come:0O|doom:0P|gwo:0Q|gw1:0R|gw2:0S|gw3:0T|green:0U|hunt:0V")local aL=a.data(1221,7,7,nil)local fQ=a.data(1228,0,17,"|rail:01|road:02|dam:03|light:04|mast:05|air:06|stat:07|park:08|star:09|bridge:0A|canal:0B|cathedral:0C|opera:0D|zoo:0E|metro:0F|tv:0G|crane:0H")local e7=a.data(1245,0,13,"|rich:01|poor:02|fair:03|mon:04|econ:05|shift:06|steal:07|way:08|bribe:09|stance:0A|alive:0B|new:0C|why:0D")local function S()return a.st.hero end
local function fm()local q=a.st
local o=q.civ
if not o then o={t={},hits={},gw={},trail={},next=q.day+90,st=2,dirt=0,honor=0};q.civ=o end
return o
end
T.civ=fm
local function ac(z)local o=fm();local n=o.t[z];if not n then n={};o.t[z]=n end;return n end
local bw=zCc(4619);
local bi=zCc(3911);
local function fn(c)local f=y.pop(c);return f<150 and 1 or f<600 and 2 or f<2000 and 3 or f<6000 and 4 or 5 end
local function ll(c)return Y((c.emp or 0)*35,2000,2000000)end
local bv=zCc(2339);
local iS=zCc(6959);
local hS=zCc(6960);
local bb=zCc(6961);
local fT=zCc(6962);
local iM=zCc(6963);
local oI=zCc(3912);
local gI=zCc(6964);
T.mayor=zCc(3386);
local oS=zCc(6965);
local cB=zCc(6966);
local nF={well={{'0KB','0KB'},clean=3,care=1},water={{'1mG','1mG'},clean=4,econ=6},clinic={{'00p','00p'},care=4,econ=6,build='clinic'},
patrol={{'1mH','1mH'},safe=4,econ=6},gift={{'1mI','1mI'},care=3,build='clinic'},coop={{'1mJ','1mJ'},econ=8,care=1,build='workshop'},}T.projectName=zCc(6967);
T.project=zCc(6968);
T.localBonus=zCc(6969);
local function jM(c,ox)local o=y.scan(c)local g7=a.st.day//7
if not ox and o.cvw==g7 then return o.cv end
local j,bL=o.n,N(o.res,1)local function cz(z)return(j[ag.by[z]]or 0)+(ox and nF[ox].build==z and 1 or 0)end
local function n(g)return a.hash(a.st.seed,c.id,g,3020)%3 end
local r,u=y.labour(c)
local Cy=r>0 and(r-u)*10//r or 0
local v={care=1+M(6,(cz('clinic')*3+cz('hospital')*40)*400//bL)+M(1,cz('pharmacy'))+M(1,cz('hospital'))+n(1)//2,clean=6+M(1,cz('bath'))+M(1,cz('park'))-M(3,o.prod*5//N(o.jobs,1))-(bL>3000 and 1 or 0)+n(2)-1,
safe=3+M(4,cz('police')*8*500//bL)+M(1,cz('fire'))+(bL<300 and 2 or 0)-Cy//2+n(3),road=3+(y.rail(c)and 2 or 0)+M(1,cz('depot'))+#c.cells//2+n(4)}local f9=a.Towns and a.Towns.lean(c)or 0
v.safe,v.care=v.safe-f9,v.care-f9//2
if a.Rules then a.Rules.scales(c,v)end
local hK=a.st.civ
if hK then
local Z=hK.of
if Z and Z.c==c.id then
for g,mS in pairs(Z.b)do if v[g]then v[g]=v[g]+(mS-100)//34 end end
for g,i in pairs(Z.acts or{})do if v[g]then v[g]=v[g]+i[1]end end
end
if hK.hits[c.id]then v.care,v.clean,v.safe=v.care-4,v.clean-4,v.safe-3 end
for B,t in ipairs(hK.gw)do if t.c==c.id and t.e and(t.q or 10)>=4 then local bR=fQ:get(t.k);if bR[7]then v[bR[7]]=v[bR[7]]+bR[8]end end end
end
if c.projects then
for B,g in ipairs({'care','clean','safe'})do v[g]=v[g]+T.localBonus(c,g)end
end
for g,w in pairs(v)do
local h1=c.service and(c.service[g]or 0)>g7 and 1 or 0
v[g]=Y(w+h1+(ox and nF[ox][g]or 0),1,10)end
v.un=Cy
if not ox then o.cv,o.cvw=v,g7 end
return v
end
T.scales=jM
local function rv(c)local o=y.scan(c)local g7=a.st.day//7
if o.ecw==g7 then return o.ec end
if a.Towns and a.Towns.gone(c)then o.ec,o.ecw=4,g7;return 4 end
local r,u=y.labour(c)local l=44+(r>0 and u*16//r or 16)+(y.rail(c)and 4 or 0)+(o.res>=1500 and 4 or 0)+(a.st.seed+c.id*37+a.year()//2*13)%41-20
local hK=a.st.civ
if hK then
if hK.hits and hK.hits[c.id]then l=l-26 end
for B,t in ipairs(hK.gw or{})do if t.c==c.id and(t.q or 10)>=4 then l=l+(t.e and fQ:get(t.k)[6]or 7)end end
end
if c.projects then l=l+T.localBonus(c,'econ')end
o.ec,o.ecw=l>=66 and 1 or l>=51 and 2 or l>=39 and 3 or 4,g7
return o.ec
end
T.econ=rv
local oU=y.wage
function y.wage(c,aM)local u=rv(c);return oU(c,aM)*(u==1 and 118 or u==3 and 88 or u==4 and 75 or 100)//100 end
local Cb=zCc(6970);
local function CN(c,v)
local j,l=c.wardBase or#c.cells,a.st.seed
if j<2 then return 0 end
local n=a.hash(l,c.id,981)%100<45 and 1 or 2+a.hash(l,c.id,982)%(j-1)local f=(n+a.hash(l,c.id,983)%(j-1))%j+1
return v==n and 1 or v==f and-1 or 0
end
function T.ward(c,v)if v==1 then return d(-7191)end
local n=CN(c,v)return a.T(e7:get(n>0 and'rich'or n<0 and'poor'or'fair')[(a.hash(a.st.seed,c.id,984)%6+v)%6+1])end
local CM=zCc(3131);
T.wardInfo=CM
at.wards=zCc(5438)
local jF=zCc(3647);
local function rl()local C=S().job
local g=C and y.at(a.st.towns[C.town],C.plot)return g and g.id=='townhall'and C or nil
end
local Ew=zCc(6971);
local CX=zCc(6972);
local gQ
local aS=zCc(2340);
local kE=zCc(6973);
local ss
local nq={keep=function()fm().keep=a.st.day end,
warn=function()fm().warn=true end,clear=zCc(6974),loot=zCc(6975),folder=zCc(6976),save=function(i,c)bw({'1mc','1mc'},c.id)end,raze=function(i,c)ss(c,i.i,i.k)end,hpay=zCc(6977),hgive=zCc(6978),}local a8=zCc(4908);
local iu=zCc(4909);
local aJ=zCc(4910);
local dM=zCc(4911);
local function f_(k)return{function(i)local v=a8();return aJ(v.o[k][1],i)end,function(i)local v=a8()local D=v.o[k]
local ar,av=D[2],D[3]local f5=ar.q and a.rnd(100)>Y(ar.q[2]+E.q(ar.q[1])*8,5,95)or ar.w=='susp'and(jF()and jF().susp or 0)>20
or ar.w=='novet'and not(S().vet or S().army)if f5 then local b=S();if ar.e then b.energy=N(0,b.energy-ar.e)end;ar,av=D[4],D[5]end
local l=dM(ar,i)return(l..' '..(av and aJ(av,i)or'')):gsub('^ ','')end,can=function(i)local v=a8()local ar,b=v and v.o[k]and v.o[k][2],S()if not ar then return end
if ar.e and b.energy<ar.e+4 then return d(-467)end
if ar.c and b.cash<ar.c*R then return a.F(d(-256),a.money(ar.c*R))end
end}end
local DJ={f_(1),f_(2),f_(3),f_(4)}local qK={t=zCc(4912),x=zCc(4913),o=setmetatable({},{__index=zCc(4914)})}
for z in('debate m1 m2 m3 m4 m5 m6 m7 m8 m9 m10 m11 m12 m13 m14 m15 g1 g2 g3 g4 g5 g6 omen come doom gwo gw1 gw2 gw3 green hunt'):gmatch('%S+')do aj.def(z,qK)end
local gZ=0 zZz.gZ0=gZ;
local AO=zCc(3616);
local h3=zCc(6979);
local function rr(c)return(50+fn(c)*35)*R end
local Jx=zCc(3913);
local E9=zCc(3914);
local vG=zCc(3915);
local js=zCc(6980);
T.fall=js
local Jv=zCc(6981);
at.hall=zCc(3916)
local nC={{'care',{'1SM','1SM'},24,3,'clinic hospital'},{'edu',{'1SN','1SN'},20,2,'school college university'},{'safe',{'1SO','1SO'},18,2,'police fire'},{'clean',{'1SP','1SP'},16,2},
{'road',{'0DG','0DG'},10,1},{'social',{'1nK','1nK'},12,3},{'keep',{'1nL','1nL'},8,1,'townhall post court club library stadium park station depot'}}local uA=zCc(6982);
T.keep=zCc(4187);
local u8=zCc(6983);
local yi=zCc(6984);
local function sA(c)return a.wx(oU(c,1240))end
T.salary=sA
local cm,B9,nI=1,'office',{office=1,great=1} zZz.cm1=cm;zZz.B92=B9;local function CF(L)zZz.B92,zZz.cm1=L,nI[L]or 1 end
function T.tab(j,L)nI[L or'great']=j end
local je=zCc(3898);
local BC=zCc(3387);
local yq=zCc(3388);
local C9={{'care',{'1nW','1nW'},220},{'clean',{'1nX','1nX'},190},{'safe',{'1nY','1nY'},190}}
at.office=zCc(4401)
local IT=zCc(6985);
local zq zZz.zq3=zq;
at.cvsum=zCc(3617)
local zD=zCc(6986);
local pz,uH=1,1 zZz.uH4=uH;zZz.pz5=pz;
local uG=zCc(6987);
local dB=zCc(6988);
local FW=zCc(6989);
at.flee=zCc(3648)
at.stance=zCc(5378)
local h1=zCc(2341);
local G3=zCc(6990);
local Hi=zCc(2561);
local zd=zCc(5415);
local IY=zCc(6991);
local Fw=zCc(2562);
T.ruin=zCc(3389);
local xo='rail road dam light mast air stat park star bridge canal cathedral opera zoo metro tv'local gx=zCc(5416);
local fi=zCc(5417);
gQ=zCc(6992)
local pQ=zCc(6993);
T.keepWork=pQ
local function Gt(o)local q=a.st
local bR=q.day//7
for B,t in ipairs(o.gw)do
if t.e then
local c=q.towns[t.c]
local e_,bA=pQ(t),a.Towns.stateAcc and a.Towns.stateAcc(c)local ei=bA and q.towns[bA[1]].state>=e_ and bA or c.gov>=e_ and{c.id,'gov'}t.q=t.q or 10
if ei then
a.pay(ei,{c.id,'folk'},e_,'upkeep')if t.q<10 and bR%4==0 then t.q=t.q+1 end
elseif bR%6==0 and t.q>0 then
t.q=t.q-1
if t.q==3 then bw({'1pJ','1pJ'},0,fQ:get(t.k)[1],y.pair(c))end
end
end
end
end
local gL=zCc(2563);
local jO=zCc(3899);
local DZ={care={'1pK','1pK'},clean={'03+','03+'},safe={'1pL','1pL'},road={'1pM','1pM'}}
local zt=zCc(6994);
local pI zZz.pI6=pI;
at.great=zCc(3900)
ss=zCc(4915)
local fy=zCc(2564);
a.on('night',function()local o=a.st.civ
local b=S()if not o or b.dead then return end
local aa,eA=a.st.day,o.camp
if eA then
if aa>=eA.deb and not eA.done and b.town==eA.c then eA.done=true;aj.push('debate',{c=eA.c})end
if aa>=eA.day then Jv(o,eA)end
end
local u=o.plan
if u and aa>=u.d then o.plan=nil;IY(o,b,u)end
end)a.on('week',zCc(2565))a.on('year',zCc(6995))a.on('begin',zCc(3873))local k0=at.city
at.city=zCc(3390)
s.dealsMore[#s.dealsMore+1]={{'1P-','1P-'},'hall',function()local b=a.st.hero;return b.mayor==b.town or y.has(E.town(),'office')end}s.dealsMore[#s.dealsMore+1]={{'1nI','1nI'},'great'}
s.spotMore[#s.spotMore+1]=zCc(5191)
local F8=zCc(6996);
at.tbuy=zCc(5407)

Sim.coldEnv[2342]=function()return E,M,N,R,a,aj,bi,bw,cB,fQ,fn,gQ,iM,ll,rl end
Sim.coldEnv[2598]=function()return Cb,E,Fw,G3,Gt,Hi,K,N,S,T,_,a,aL,aS,ac,ag,aj,bv,bw,e7,fi,fm,fn,fy,gL,gx,h1,iM,kE,ll,oS,rv,xo,y,zD,zd end
Sim.coldEnv[3110]=function()return CN,M,N,Y,ag,fn,jM,y end
Sim.coldEnv[3366]=function()return BC,E,M,N,T,Y,_,a,aJ,aL,d,e7,jM,k0,nF,rv,s,y,yq end
Sim.coldEnv[3622]=function()return AO,E,FW,IT,K,M,N,R,S,Y,a,aS,ac,bb,bi,bv,d,dB,e7,fQ,fm,h3,jF,ll,s,uG,y,zD,zZz end
Sim.coldEnv[3878]=function()return CF,CX,E,E9,Jx,K,M,N,R,S,T,Y,_,a,aS,aj,at,bi,bv,bw,d,e7,fQ,fT,fi,fm,fn,gI,gx,h3,hS,jO,je,nI,oI,oS,pQ,rl,rr,s,vG,xo,y,zt,zZz end
Sim.coldEnv[4134]=function()return a,nC end
Sim.coldEnv[4390]=function()return BC,C9,CF,E,M,N,S,Y,a,ag,bv,d,fm,fn,gI,h3,jM,je,js,ll,nC,oI,s,sA,u8,uA,y,yi,yq,zZz end
Sim.coldEnv[4646]=function()return a end
Sim.coldEnv[4902]=function()return CX,DJ,E,Ew,M,N,R,S,Y,a,a8,aJ,aL,aS,ag,bv,bw,d,e7,fQ,fm,hS,iD,iS,iu,nq,rl,y end
Sim.coldEnv[5158]=function()return DQ,S,d,s,y end
Sim.coldEnv[5414]=function()return CM,E,F8,K,N,R,S,T,a,bi,bw,cB,d,e7,fQ,fm,fn,iM,rl,s,y,zd end
Sim.coldEnv[6950]=function()return Cb,DZ,E,K,M,N,R,S,T,Y,a,aL,ac,ag,aj,bi,bv,bw,cB,d,dB,e7,fQ,fm,gI,hS,iM,jF,jM,js,kE,ll,nC,nF,oS,s,sA,u8,uA,uG,vG,y,yi end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,s,E,y,K,ag,aj,X=a.L,a.U,a.Hero,a.Town,a.W,a.K,a.Scene,a.A
local at,Y,M,N,ah=s.screens,a.clamp,math.min,math.max,a.F
local fk={}a.Law=fk
local ek,tg,R=336,99999,40
local cG=a.Story and a.Story.sums or function(l)return l end
local function G(f)if type(f)~='table'then return f end return d(f[1],f[2])end
local aL=a.data(1258,0,26,"|resist:01|arson:02|murder:03|felony:04|armed:05|raid:06|raid_try:07|robbery:08|robbery_try:09|banditry:0A|extortion:0B|threats:0C|burglary:0D|illegal:0E|bribe_try:0F|bribe:0G|graft:0H|desertion:0I|carry:0J|keep:0K|confess:0L|tip:0M|theft:0N|escape:0O|treasury:0P|debt:0Q")local nz=a.data(1284,34,38,"|first:0Z|back:0a|eve:0b|acts:0c")local tc=a.data(1322,6,14,"|fine:07|soft:08|hard:09|calm:0A|sweat:0B|obj:0C|plead:0D|judge:0E")fk.CASES=tc
local function S()return a.st.hero end
local p=E.q
local dI=zCc(4357);
local function r7()return K.natOf(E.town())end
local rz=zCc(4358);
E.CAUSE.verdict={'1xD','1xD'}local aJ=zCc(6997);
local fT=zCc(6998);
local bb=zCc(6999);
fk.code=zCc(4359);
local eI=zCc(4363);
fk.span=eI
local wd=zCc(4364);
local mA=zCc(7000);
local v_=zCc(7001);
fk.open=zCc(7002);
local s0=zCc(4360);
fk.risk=zCc(4361);
fk.crime=zCc(7003);
function fk.case(bq)local cn=a.st and a.st.law
if cn then for B,o in ipairs(cn.cs)do if o.nat==bq then return o end end end
end
fk.wanted=zCc(3917);
local BU=zCc(7004);
local yk=zCc(7005);
local qc=zCc(7006);
local e_=zCc(7007);
local Ap=zCc(7008);
local bp=zCc(7009);
local jz=zCc(7010);
fk.jail=zCc(7011);
local ds=zCc(7012);
local ya=zCc(7013);
local AU=zCc(7014);
local xW=zCc(7015);
local x4=zCc(7016);
local AT=zCc(7017);
local EH=zCc(7018);
local EP=zCc(7019);
local uy=zCc(7020);
local sV=zCc(7021);
local Gg=zCc(7022);
local xw={'resp',{'1xz','1xz'},'guard',{'1x+','1x+'},'days',{'1x-','1x-'}}
local dM=zCc(7169);
local function rk(aZ)return setmetatable({},{__index=function(B,k)local u=a.st.scenes and a.st.scenes[1]return u and aZ(u.a)[k]end})end
aj.def('jail',{t=function(i)return G(nz:get(i.k).t)end,x=function(i)return G(nz:get(i.k).x)end,
o=rk(zCc(7170))})aj.def('lawday',{t={'1y0','1y0'},
x=zCc(7171),o=rk(zCc(7172))})local cc=zCc(7173);
aj.def('lawsaid',{t={'1yF','1yF'},x=zCc(7174),
o={{{'1yH','1yH'},cc},{{'1yI','1yI'},function(i)return cc(i,true)end}}})local zR=zCc(7175);
local e2=a.Day.one
a.Day.one=function()if S().jail then zR()else e2()end end
local ax=X.can
X.can=function(i,k,h)if S().jail then return d(-7955),'other'end
return ax(i,k,h)end
local ae=s.home
s.home=function(ab,cJ)local b=a.st and a.st.hero
if b and b.jail and not b.dead and(not ab or ab=='town'or ab=='place'or ab=='map'or ab=='deals')then ab='prison'end
ae(ab,cJ)end
local m_=zCc(7176);
a.on('night',function()local q=a.st
local b,cn,aa=q.hero,q.law,q.day
if not b or b.dead or not cn then return end
local C=b.jail
if not C then
if b.army then return end
for k=#cn.cs,1,-1 do if not b.jail then Gg(cn,k)end end
return
end
if C.kill then
local u=q.scenes and q.scenes[1]if aa>=C.kill-1 and not C.eve then C.eve=1;aj.push('jail',{k='eve'})end
if aa>=C.kill and not(u and u.a.k=='eve')then
C.kill=nil
if a.rnd(100)>8 then b.health,b.hurt=0,{verdict=1000}return end
C.kind='life'aJ({'1yL','1yL'})
end
end
if C.served%84==0 and C.served>0 and C.kind~='death'and a.rnd(28)==1 then
if C.kind=='life'then ds(C,20*ek,{'1yM','1yM'})elseif(C.kills or 0)>0 then ds(C,N(1,C.left*4//5),{'1yN','1yN'})
else ds(C,C.left<ek and 1 or C.left*3//5,{'1yO','1yO'})end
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
aJ({'1yP','1yP'},eI(ad))end
end
if C.resp<12 and a.rnd(12)==1 then
b.health=N(8,b.health-6)E.fx({mood=-6})a.news({'1yQ','1yQ'},0)
end
if not C.kind and C.left<=0 then
b.jail=nil
if C.from then
a.pay(c.gov>=8*R and{c.id,'gov'}or'world','hero',8*R,'prison')aJ({'1yR','1yR'},y.pair(c),a.money(8*R))
else aJ({'1yS','1yS'})end
elseif aa>=C.next and(C.kind or C.left>2)and aj.waiting()==0 then
local lv,fL=C.told or 0,{}for k=1,nz.n do if lv>>(k-1)&1==0 and(k<=nz.n-10 or C.served>300)and a.fresh('jl'..k,8)then fL[#fL+1]=k end end
C.next=aa+7+a.rnd(6)+M(C.total,9000)//60+M(80,C.served//12)local k=fL[1]and fL[a.rnd(#fL)]if k and aj.push('jail',{k=k})then a.fresh('jl'..k,0,true)end
end
end)local b3=zCc(7177);
local gg=zCc(7178);
at.law=zCc(4362)
at.lawcode=zCc(4365)
at.plea=zCc(4627)
at.breakout=zCc(3363)
at.prison=zCc(4646)
s.dealsMore[#s.dealsMore+1]={{'1ys','1ys'},'law'}s.spotMore[#s.spotMore+1]=zCc(5192)
a.on('begin',function()a.st.law=nil end)
Sim.coldEnv[3367]=function()return S,d,uy end
Sim.coldEnv[3879]=function()return fk end
Sim.coldEnv[4391]=function()return E,G,K,M,N,S,Y,a,at,d,dI,eI,ek,fk,gg,p,r7,rz,s,s0,wd,y end
Sim.coldEnv[4647]=function()return AT,AU,E,EH,EP,G,M,S,a,b3,bb,bp,cG,d,dI,eI,e_,ek,mA,m_,nz,s,x4,xW,y,ya end
Sim.coldEnv[5159]=function()return G,M,N,R,S,a,cG,d,fT,s,tc,y end
Sim.coldEnv[6951]=function()return AU,Ap,BU,E,G,K,M,N,R,S,Y,a,aJ,aL,ag,ah,aj,d,dI,ds,eI,e_,ek,fT,fk,jz,mA,p,r7,rz,s,s0,sV,tg,v_,wd,x4,xW,y,ya,yk end
Sim.coldEnv[7207]=function()return Ap,E,G,K,M,N,S,Y,a,ae,ah,aj,bb,d,dI,dM,eI,e_,fT,fk,mA,nz,p,qc,rz,s,xw,y,zR end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,ag,K,y,E,X,s=a.L,a.K,a.W,a.Town,a.Hero,a.A,a.U
local Y,M,N,bj=a.clamp,math.min,math.max,a.hash
local bk={}a.Towns=bk
E.CAUSE.ruin={'1zy','1zy'}local c5=a.data(1336,0,12,"|res:01|left:02|sick:03|folk:04|find:05|caught:06|night:07|raze:08|revive:09|gone:0A|back:0B|theft:0C")local function ac(c)local q=a.st
q.tl=q.tl or{}local n=q.tl[c.id]if not n then n={};q.tl[c.id]=n end
return n
end
local ik=zCc(7179);
local function jM(c)return a.Civic and a.Civic.scales and a.Civic.scales(c)end
local hw=zCc(3357);
local nA={mine='m',sawmill='w',fishery='f'}function bk.dry(c,z)local L=nA[z];return L and hw(c,L)<=0 end
bk.left=zCc(5193);
local EZ=y.build
y.build=zCc(3874);
local cl=zCc(7180);
local Fy=zCc(7181);
local II=zCc(7182);
bk.outbreak=zCc(7183);
function bk.sick(c)local n=a.st.tl and a.st.tl[c.id];return n and n.sick and n.sk or nil end
local function IH(c,n,b)if not n.sick then return end
n.sick=n.sick-1
if n.sick<=0 then n.sick=nil;return end
if b and b.town==c.id and not b.ill and not b.dead and not b.jail and a.rnd(100)<=Y(16-b.health//10,3,14)then
b.ill={sev=2,days=0,len=10}a.news({'1+v','1+v'},c.id,c5:get('sick')[n.sk][1])
if a.Body then a.Body.stop=a.T(c5:get('sick')[n.sk][1])end
end
end
function bk.tax(c)local Z=a.st.civ and a.st.civ.of
if Z and Z.c==c.id and Z.tax then return Z.tax end
return c.tax or 10
end
function y.pull(c)return Y(100-(bk.tax(c)-10)*8,40,140)end
function bk.lean(c)
local u=a.Civic and a.Civic.econ and a.Civic.econ(c)return u==4 and 2 or u==3 and 1 or 0
end
local I5=zCc(7184);
local Fk=zCc(2566);
local pQ=zCc(7185);
local function kp(o)return o.prod+o.trade==0 end
local function F4(c,n)local o=y.scan(c)if not n.gone and kp(o)and o.res<=3 and#c.plots>0 and(o.shut+o.ruins)>0 then
n.gone,n.razed=a.year(),nil
local i,e=bj(a.st.seed,c.id,8811)%6+1,bj(a.st.seed,c.id,8812)%6+1
n.who=o.res>0 and(i==e and tostring(i)or i..','..e)or(bj(a.st.seed,c.id,8813)%2==0 and'5'or nil)ik(c5:get('gone'),c,y.pair(c))if cl(c)then a.Echo.push('tl_empty',{})end
elseif n.gone and not(kp(o)and o.res<=3)then
n.gone,n.who,n.razed=nil,nil,nil
ik(c5:get('back'),c,y.pair(c))end
end
function bk.gone(c)local n=a.st and a.st.tl and a.st.tl[c.id];return n and n.gone end
local GF=y.leave
y.leave=zCc(3875);
local F5=zCc(7186);
local iK,t1={},nil
local function yW()iK,t1={},nil end
a.on('begin',yW);a.on('clear',yW)
function bk.capital(c)if t1~=a.st then iK,t1={},a.st end
local bq=c.nat or 1
local o=iK[bq]if o==nil then
o=false
for B,h in ipairs(a.st.towns)do if h.cap and(h.nat or 1)==bq then o=h end end
iK[bq]=o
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
local bL,an,pe,rb=y.pop(c),nil,0,false
for B,bH in ipairs(K.roadsOf(c.id))do
local D=a.st.towns[bH[1]==c.id and bH[2]or bH[1]]local cE=y.pop(D)if cE>bL and(not an or cE*100//(bH[3]+20)>y.pop(an)*100//(pe+20))then an,pe,rb=D,bH[3],bH[4]==1 end
end
local df
if not an then
df=#K.roadsOf(c.id)==0 and 40 or(y.rail(c)or c.cap)and 100 or 94
elseif rb then df=96
else
df=Y(92-pe//4+(a.year()>=1928 and 4 or 0),50,92)local hp=a.month()if hp==3 or hp==4 then df=df-15 end
end
n.mm,n.mr,n.mk,n.mkm,n.mrl=A,df,an and an.id or nil,pe,rb
return df,an,pe,rb
end
local kN,qN={},nil zZz.kN0=kN;
a.on('begin',function()zZz.kN0,qN={},nil end);a.on('clear',function()zZz.kN0,qN={},nil end)local function wy(z)local q=a.st
if qN~=q then zZz.kN0,qN={},q end
local b=q and q.hero
local Z=q and q.civ and q.civ.of
return b and(b.town==z or Z and Z.c==z)end
local vB=a.pay
function a.pay(aR,as,O,aP)vB(aR,as,O,aP)if not a.st then return end
for dU=1,2 do
local i=dU==1 and aR or as
if type(i)=='table'and i[2]=='gov'and wy(i[1])then
local n=zZz.kN0[i[1]]if not n then n={};zZz.kN0[i[1]]=n end
do
local mR=n.lg
if not mR then mR={};n.lg=mR end
local L=(dU==1 and'-'or'+')..aP
local o=(mR[L..'_c']or 0)+O
mR[L]=(mR[L]or 0)+o//100
mR[L..'_c']=o%100
end
end
end
end
local Jz=y.week
function y.week(c,dY)if not dY then
if wy(c.id)then local n=zZz.kN0[c.id]or{};zZz.kN0[c.id]=n;n.lw,n.lg=n.lg,{}else zZz.kN0[c.id]=nil end
end
return Jz(c,dY)end
local Er=a.data(1348,0,15,"|project:01|tax:02|wages:03|upkeep:04|state:05|subsidy:06|remit:07|services:08|land:09|fine:0A|build:0B|repair:0C|loan:0D|rules:0E|event:0F")
bk.ledger=zCc(3391);
a.on('week',function()local q=a.st
if not q or not q.towns then return end
local b=q.hero
for B,c in ipairs(q.towns)do
local n=ac(c)IH(c,n,b)
F4(c,n)end
local c=q.towns[b and b.town or 0]if c then Fk(c,b)end
end)a.on('year',zCc(7187))local function BF(c)local A=a.month()local ot=a.winter()and 125 or(A>=8 and A<=10)and 85 or 100
local n=a.st.tl and a.st.tl[c.id]if n and n.sick then ot=ot+20 end
return ot
end
for B,z in ipairs{'buy_food','meal'}do
local i=X.by[z]if i then
local aM=i.cost
i.cost=function(c,k)local o=type(aM)=='function'and aM(c,k)or aM;return o*BF(c or E.town())//100 end
end
end
local ul=zCc(5194);
local nX=zCc(7188);
local function aI(z,ab,eP)eP.id,eP.cat,eP.name=z,'ruin',ab
eP.mins,eP.cost,eP.tire=eP.mins or 0,0,eP.tire or 0
eP.from,eP.to=eP.from or 0,eP.to or a.DAY+1
X.by[z]=eP
return eP
end
local b8=zCc(7189);
aI('ruin_look',{'1-C','1-C'},{mins=120,tire=15,from=60,to=780,
test=zCc(5214),run=zCc(7190)})aI('ruin_sleep',{'1-F','1-F'},{
test=zCc(5215),run=zCc(7191)})aI('ruin_folk',{'1-H','1-H'},{mins=90,from=180,to=780,
test=zCc(7192),run=zCc(7193)})
local m2=zCc(5216);
local cg=zCc(3392);
local k0=s.screens.city
s.screens.city=zCc(3393)
s.spotMore[#s.spotMore+1]=zCc(5195)
local nE=a.data(1363,0,8,"|why:01|w:02|s:03|c:04|h:05|f:06|t:07|n:08")local p0=zCc(3876);
local Ah=zCc(3121);
a.on('begin',Ah)s.journalTabs=s.journalTabs or{}s.journalTabs[#s.journalTabs+1]={{'1-u','1-u'},zCc(3122)}
Sim.coldEnv[2600]=function()return M,N,a,c5,jM end
Sim.coldEnv[3112]=function()return Ah,K,a,bj,c5,nE,p0,y end
Sim.coldEnv[3368]=function()return BF,E,Er,X,a,ac,bj,bk,c5,cg,d,k0,m2,nA,wy,y,zZz end
Sim.coldEnv[3880]=function()return EZ,GF,K,a,ag,bk,kp,nA,pQ,y end
Sim.coldEnv[5160]=function()return N,X,a,bk,c5,d,hw,m2,nA,s,ul,y end
Sim.coldEnv[7208]=function()return E,F5,Fy,I5,II,K,M,N,Y,a,ac,ag,b8,bj,bk,c5,cl,d,hw,ik,jM,nX,y end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,s,E,y,K,aj=a.L,a.U,a.Hero,a.Town,a.W,a.Scene
local G,ah,Y,N,M,ai=a.T,a.F,a.clamp,math.max,math.min,a.rnd
local R=a.Story and a.Story.RATE or 40
local at=s.screens
local function S()return a.st.hero end
local function d5(j)return ai(100)<=j end
local p=E.q
local ak=a.data(1371,0,30,"|rank:01|part:02|med:03|ends:04|maim:05|kind:06|foe:07|style:08|inst:09|songk:0A|names:0B|ta:0C|tb:0D|hall:0E|good:0F|bad:0G|maimed:0H|pension_first:0I|army_call:0J|draft:0K|patrol:0L|ring_fix:0M|bd_fight:0N|bd_fan:0O|bd_crit:0P|bd_lost:0Q|bd_radio:0R|bd_twin:0S|bd_offer:0T|bd_yard:0U")local function de()local q=a.st
local A=q.mil
if not A then A={dr=0,rw=0,rl=0,rr={0,0,0},rlast=-9,rch={},rwon=0};q.mil=A end
return A
end
local function lW()local q=a.st
local A=q and q.mil
local x=A and A.f
return x and x.war and q.hero and not q.hero.dead and x or nil
end
local function bi(z,j)a.Self.fame(z,j)end
local cU=zCc(7194);
local b5=zCc(7195);
local ew=zCc(7196);
local fA=zCc(7197);
local iM=zCc(7198);
local nV=zCc(4660);
local iw=zCc(7199);
local fT=zCc(7200);
local bb=zCc(4661);
local function vw(t,h,m,i,e)local o=i*2//3
t:polyline({h-i,m,h-o,m-e,h+o,m-e,h+i,m,h+o,m+e,h-o,m+e,h-i,m})end
local pa=zCc(7201);
local pY=zCc(7202);
local ar=zCc(7203);
local kO={}a.Maim=kO
local dk=a.BodyParts
local aL={arm={'arms',2},leg={'legs',2},lame={'legs',1},blind={'eyes',3},deaf={'ears',2}}
local Cs=zCc(7204);
local cz=zCc(5217);
kO.has=cz
function kO.any()return dk.marked(S())end
kO.unfit=zCc(5658);
local aS
kO.give=zCc(7205);
local jw=zCc(7206);
local vt=E.unfit
function E.unfit(bU,c,bt)return kO.unfit(bU)or vt(bU,c,bt)end
E.CAUSE.war={'23A','23A'}local EC=zCc(7207);
local tv={420,560,900,1400,1900}local function g0(n)return ak:get('rank')[n]end
local function kF()
local q,A=a.st,de()local bd=a.Press and a.Press.active('war',q.hero.town)if not bd then return end
local r=A.w
if not r or r.at~=bd.at or r.d0~=bd.left+q.day//7 then
local gF=q.nn or 1
local i=K.natOf(q.towns[bd.at]or E.town())r={at=bd.at,d0=bd.left+q.day//7,a=i,b=gF>1 and(i+a.hash(q.seed,bd.at,q.day,89)%(gF-1))%gF+1 or 0,tilt=0}
A.w=r
end
return r
end
local function tP(bq)local r=kF()return r and(r.b==0 or r.a==bq or r.b==bq)and r or nil
end
local uv=zCc(7208);
local function hQ()de().f=nil;S().army=nil end
local hh=zCc(7209);
local F_=zCc(7210);
local EO=zCc(7211);
local ae=zCc(7212);
local Fr=zCc(7213);
local FF=zCc(7214);
local Jj=zCc(7215);
at.front=zCc(3841)
local r9=s.go
function s.go(ab,cJ)if lW()and ab~='front'and ab~='scene'and ab~='menu'and not s.bare[ab]then
local al=s.stack[#s.stack]
if al and al[1]=='front'then return end
ab,cJ='front',nil
end
return r9(ab,cJ)end
local Hn=a.Day.live
function a.Day.live(j,kC)local x=lW()if not x then
Hn(j,kC)if lW()then s.home('front')end
return
end
local q,b=a.st,a.st.hero
local Fm=q.day
for B=1,j do
if q.day>=x.at or x.over or b.dead then break end
b.food,b.ill=100,nil
if b.health<45 then b.health=45 end
E.night('ward')end
if b.dead then a.forget();s.home('dead');return end
a.save()a.note(ah(d(-8459),q.day-Fm))
end
local qW={{'sport dance',70,100,5,5,7},{'sport dance drink',50,80,8,5,3},{'drink',130,300,6,5,5}}local zA=zCc(4662);
local A9=zCc(4663);
local Bu=zCc(4664);
local Ib=zCc(4665);
local y9=zCc(7216);
local zg={}at.ring=zCc(4666)
local cm,bK,gu=1,nil,nil zZz.cm0=cm;zZz.bK1=bK;zZz.gu2=gu;
local function lM()return a.st.band end
local mQ=zCc(7217);
local bW=zCc(7218);
local Bg=zCc(7219);
local b3=zCc(7220);
local an=zCc(7221);
local Gb=zCc(7222);
local yG=zCc(7223);
local HO=zCc(7224);
local vE=zCc(7225);
local H4=zCc(7226);
local rn=zCc(7227);
local H3=zCc(7228);
local oA=zCc(7229);
local ou=zCc(7230);
local a4=zCc(7231);
local cp=zCc(3142);
local IZ=zCc(7232);
at.band=zCc(3329)
local wN={'bd_fight:g','bd_fan','bd_crit','bd_lost','bd_radio:r','bd_twin:b','bd_offer:gb','bd_yard'}local a8=zCc(7233);
local aJ=zCc(7234);
local D6={go=function()return uv(true)end,quit=function()hQ();de().mil=nil end,
hide=zCc(7235),run=zCc(7236),
fixtake=zCc(7237),fixno=function()return not d5(33-p(6)*5)end,fixwin=zCc(7238),radio=zCc(7239),letgo=zCc(7240),}local EF=zCc(7241);
local function f_(k)return{function(i)return aJ(a8(i).o[k][1],i)end,function(i)return EF(i,k)end,can=function(i)
local D=a8(i).o[k]if D[2]and D[2].cash and S().cash<-D[2].cash*R then return d(-226)end
if D.sp=='run'and(a.st.nn or 1)<2 then return d(-8574)end
end}end
local mo={f_(1),f_(2),f_(3)}local function eP(z,j)aj.def(z,{t=function(i)return G(a8(i).t)end,x=function(i)return aJ(a8(i).x,i)end,o={table.unpack(mo,1,j)}})end
eP('draft',3);eP('army1',1);eP('army2',2);eP('army3',3)
aS=zCc(7242)
local JA=zCc(7243);
a.on('week',zCc(2567))a.on('begin',zCc(3877))s.dealsMore[#s.dealsMore+1]={{'23m','23m'},'front',function()return a.st.mil and a.st.mil.f~=nil end}
s.dealsMore[#s.dealsMore+1]={{'24W','24W'},'ring'}s.dealsMore[#s.dealsMore+1]={{'1Ih','1Ih'},'band'}s.spotMore[#s.spotMore+1]=zCc(5196)
a.Army={front=lW,war=tP}
Sim.coldEnv[2601]=function()return E,JA,K,M,N,R,a,aS,ai,aj,b5,cU,cz,de,fA,hQ,iM,kF,kO,tP,tv,y end
Sim.coldEnv[3113]=function()return a,lM,s,vw end
Sim.coldEnv[3369]=function()return Bg,E,G,Gb,H3,H4,HO,IZ,K,N,R,S,a,a4,ah,ak,b3,cU,cp,d,lM,nV,oA,ou,pY,rn,s,vE,y,yG,zZz end
Sim.coldEnv[3881]=function()return E,EO,FF,Fr,G,Jj,S,a,ae,ah,ak,d,de,fT,g0,iw,nV,p,s,tv,y,zZz end
Sim.coldEnv[4649]=function()return A9,Bu,E,G,Ib,M,N,R,S,a,ak,bb,d,de,dk,nV,p,qW,s,y,y9,zA,zg end
Sim.coldEnv[5161]=function()return Bg,EC,G,K,S,a,aL,ak,cz,d,de,dk,lM,s,tP,tv,uv,y,zZz end
Sim.coldEnv[5673]=function()return S,dk end
Sim.coldEnv[7209]=function()return A9,Bu,Cs,D6,E,F_,G,K,M,N,R,S,Y,a,a4,a8,aJ,aL,aS,ah,ai,aj,ak,an,ar,b3,b5,bW,bi,cU,cz,d,d5,de,dk,ew,fA,fT,g0,hQ,hh,iM,iw,jw,kF,kO,lM,lW,mQ,nV,p,pY,pa,qW,s,uv,vw,wN,y,yG,zA end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,y,E,s,X=a.L,a.Town,a.Hero,a.U,a.A
local Y,N,bj=a.clamp,math.max,a.hash
local aN={}a.Rules=aN
local e7={{'drink',1900,0,1,0,1,-4,-3,-4,0,0,-10},{'smoke',1920,0,1,1,0,-1,-2,-3,0,-10,0},{'dry',1910,1950,1,0,-2,-10,-6,-8,0,0,30},
{'curfew',1900,0,0,0,2,-4,-5,-5,0,0,-40},{'sunday',1900,0,0,0,0,-3,1,2,0,0,0},{'vacc',1900,0,1,0,0,0,-2,-3,200,-50,0},{'lamps',1900,0,0,0,1,1,2,2,300,0,-25},{'meals',1920,0,1,0,0,0,3,3,400,0,0},{'casino',1900,0,0,0,-1,5,-1,-2,-150,0,20},{'vendors',1900,0,0,-1,0,3,1,2,0,0,5},
{'dogs',1900,0,0,1,0,0,0,-1,50,-5,0},{'quiet',1900,0,0,0,0,-2,1,1,0,0,0},}local h7={}for g,u in ipairs(e7)do h7[u[1]]=g end
local c5=a.data(1401,0,12,"|drink:01|smoke:02|dry:03|curfew:04|sunday:05|vacc:06|lamps:07|meals:08|casino:09|vendors:0A|dogs:0B|quiet:0C")local function bn(c,z)return c.rul and c.rul[z]end
local gx=zCc(7244);
function aN.on(c,z)return bn(c,z)~=nil end
function aN.scales(c,v)if not c.rul then return end
for z in pairs(c.rul)do
local u=e7[h7[z]]
if u then v.care,v.clean,v.safe=v.care+u[4],v.clean+u[5],v.safe+u[6]end
end
end
local C6={trade=7,sick=11,crime=12}function aN.pct(c,bV)local j,nY=100,C6[bV]if bV=='trade'and c.projects then j=j+a.Civic.localBonus(c,'econ')end
if not c.rul then return j end
for z in pairs(c.rul)do local u=e7[h7[z]];if u then j=j+u[nY]end end
return N(10,j)end
local Ct=a.Towns.trade
a.Towns.trade=function(c)return aN.pct(c,'trade')*(Ct and Ct(c)or 100)//100 end
local rh=X.can
function X.can(i,k,h)if i.tag=='drink'and a.st and a.st.hero and bn(E.town(),'dry')then return d(-8644),'other'end
return rh(i,k,h)end
local t_=zCc(7245);
local k7=zCc(7246);
a.on('week',zCc(2568))a.on('year',zCc(7247))local b2=zCc(3394);
s.screens.rules=zCc(4673)
local vs=s.screens.office
s.screens.office=zCc(4402)
local k0=s.screens.city
s.screens.city=zCc(3395)

Sim.coldEnv[2602]=function()return N,a,e7,h7,y end
Sim.coldEnv[3370]=function()return E,a,b2,bn,c5,d,e7,k0 end
Sim.coldEnv[4394]=function()return a,d,s,vs end
Sim.coldEnv[4650]=function()return Y,a,bn,c5,d,e7,gx,k7,t_,y end
Sim.coldEnv[7210]=function()return a,bj,bn,c5,e7,gx,k7,t_,y end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,K,y,E,X,s,I,bj,Y=a.L,a.W,a.Town,a.Hero,a.A,a.U,a.Map,a.hash,a.clamp
local at,M,N=s.screens,math.min,math.max
local R=a.Story and a.Story.RATE or 40
local aN={}a.Road=aN
local f6,cm=nil,1 zZz.f60=f6;zZz.cm1=cm;
E.CAUSE.road={'27M','27M'}
local G=zCc(5422);
local cG=zCc(7248);
local function aJ(l)a.note(l);return false end
local function bn()local q=a.st
if zZz.f60 and zZz.f60.st~=q then zZz.f60=nil end
local b=q and q.hero
if not b or b.dead then return end
if q.way and(b.jail or b.army)then q.way=nil end
return zZz.f60 or q.way
end
local fT=zCc(7249);
aN.wheels=zCc(5432);
local ip=aN.wheels
local wt=zCc(7250);
local ly=zCc(7251);
local mi=a.data(1413,18,18,nil)local DM={{'290','290'},{'291','291'},{'292','292'},{'293','293'},{'294','294'}}
local dM=zCc(7252);
local Cc=zCc(7253);
local function hR(r)return a.st.roads[r.r]end
local dG=zCc(7254);
local db=zCc(7255);
local pO=zCc(7256);
local bp=zCc(7257);
local BI=zCc(7258);
local xL={per=0,add=0,fare=0,tire=0}local q1=zCc(7259);
local pS=zCc(7260);
local iG={{'297','297'},{'21T','21T'},{'298','298'},{'21N','21N'},{'299','299'}}local tB,wL,Di={100,110,115,130,120},{0,4,6,8,11},{140,230,270,290,380}
local hC=zCc(7261);
local EB=zCc(7262);
local d6=zCc(7263);
local gQ=zCc(7264);
local kE=zCc(7265);
aN.start=zCc(7266);
local Cx=zCc(7267);
aN.stop=zCc(7268);
aN.go=zCc(7269);
local BT=zCc(7270);
local q9=zCc(7425);
aN.answer=zCc(7426);
aN.rest=zCc(7427);
aN.night=zCc(7428);
aN.service=zCc(7429);
aN.onward=zCc(7430);
local qV={} zZz.qV2=qV;a.on('begin',function()zZz.qV2={}end);a.on('clear',function()zZz.qV2,zZz.f60={},nil end)local df=zCc(5423);
local z4=zCc(7431);
local nJ={{'bus','depot',{'29s','29s'},'bus',{'29t','29t'}},
{'train','station',{'29u','29u'},'train',{'29v','29v'}},{'ship','port',{'29w','29w'},'sea',{'29x','29x'}},{'air',nil,{'29y','29y'},'plane',{'29z','29z'}}}
local sR=zCc(5424);
aN.ticket=sR
local Iw=zCc(7432);
local wm=zCc(7433);
aN.travel=zCc(7434);
aN.buy=zCc(7435);
local hn=zCc(5434);
aN.lift=zCc(7436);
local za=zCc(7437);
local dC=zCc(7438);
local E8,a8=a.Story.tick,a.Scene.tick
function a.Story.tick()if not(bn()and zZz.f60)then return E8()end end
function a.Scene.tick()if not(bn()and zZz.f60)then return a8()end end
aN.tick=zCc(7439);
local IV=zCc(7440);
local uF=zCc(7441);
s.heavy.way=zCc(7442)
local hz=zCc(7443);
local sf=zCc(7444);
local cg=zCc(7445);
local D_={{'2A5','2A5'},{'2A6','2A6'},{'2A7','2A7'},{'2A8','2A8'},
{'2A9','2A9'},{'2AA','2AA'},{'2AB','2AB'},
{'2AC','2AC'},{'2AD','2AD'},{'2AE','2AE'}}
local hW=zCc(7446);
local FS=zCc(7447);
local hV=zCc(7448);
at.way=zCc(5439)
at.roadrules=zCc(4667)
at.trip=zCc(5433)
at.tickets=zCc(5425)
local ae=s.home
function s.home(ab,cJ)if bn()and not s.bare[ab or'town']then ab,cJ='way',nil end
return ae(ab,cJ)end
local cR=a.Day.live
function a.Day.live(j,kC)if zZz.f60 then if zZz.f60.st==a.st then return dC()end zZz.f60=nil end
if bn()then return(a.st.way.at and a.Wild or aN).night()end
return cR(j,kC)end
aN.apply,aN.tally,aN.arrive,aN.lookAt,aN.RATE,aN.SKY,aN.SLOW=dM,Cc,q1,pS,R,iG,tB
a.on('begin',zCc(3878))
Sim.coldEnv[3883]=function()return a,zZz end
Sim.coldEnv[4651]=function()return d end
Sim.coldEnv[5419]=function()return E,G,K,M,N,R,Y,a,aJ,aN,at,bj,bn,cG,d,df,hV,hn,ip,ly,nJ,s,sR,wt,y,zZz end
Sim.coldEnv[7211]=function()return BI,Cx,Di,E,G,I,K,M,N,R,X,Y,a,aJ,bj,bn,bp,d,d6,dG,db,fT,gQ,hC,hR,iG,ip,pO,pS,q1,s,tB,wL,xL,y,zZz end
Sim.coldEnv[7467]=function()return BT,Cc,Cx,DM,D_,E,EB,FS,G,I,IV,Iw,K,M,N,R,X,Y,a,aJ,aN,bn,bp,cG,cg,d,d6,dC,dG,dM,df,hC,hR,hW,hn,hz,ip,kE,ly,mi,nJ,pO,pS,q1,q9,s,sR,sf,uF,wm,wt,y,z4,za,zZz end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,K,y,E,s,I,aN,bj=a.L,a.W,a.Town,a.Hero,a.U,a.Map,a.Road,a.hash
local T,at=a.Check,s.screens
local aU={}a.Wild=aU
local function G(f)return a.T(f)end
local function aJ(l)a.note(l);return false end
local be=zCc(7449);
local nS=zCc(7450);
aU.here=be
local te={p=75,a=75,f=90,h=105,H=115,m=150}local nB={p={'2BW','2BW'},a={'2BX','2BX'},f={'0DB','0DB'},h={'0DC','0DC'},H={'0DD','0DD'},m={'0DE','0DE'}}
local hC=zCc(7451);
local ap=zCc(7452);
local jf=zCc(7453);
local em=zCc(7454);
local mT={} zZz.mT0=mT;a.on('clear',function()zZz.mT0={}end)aU.path=zCc(7455);
local nG=a.data(1431,10,10,nil)aU.spot=zCc(7456);
aU.found=zCc(7457);
aU.spotName=zCc(7458);
local lm=zCc(7459);
local hz=zCc(7460);
local D4={{'2Bs','2Bs'},{'2Bt','2Bt'},{'2Bu','2Bu'},{'2Bv','2Bv'},{'2Bw','2Bw'},{'2Bx','2Bx'}}
local k9=zCc(7461);
local nq=a.data(1441,10,10,nil)local ax=zCc(7462);
aU.acts=zCc(7463);
aU.act=zCc(7464);
local mi=a.data(1451,20,20,nil)local gx=zCc(7465);
aU.pick=zCc(7466);
local An=zCc(7467);
aU.answer=zCc(7468);
local bT=zCc(7469);
function aU.far(k)local B,j=bT(k);return j end
aU.start=zCc(7470);
aU.aim=zCc(7471);
aU.back=zCc(7472);
local gQ=zCc(7473);
local bM=zCc(7474);
aU.walk=zCc(7475);
aU.stay=zCc(7476);
aU.rest=zCc(7477);
local xi={{'2EY','2EY'},{'2EZ','2EZ'},{'2Ea','2Ea'},
{'2Eb','2Eb'}}aU.night=zCc(7478);
local cg=zCc(7479);
aU.name=zCc(7480);
local hV=zCc(7481);
local jV=at.way
at.way=zCc(7482)
at.wild=zCc(7483)

Sim.coldEnv[7468]=function()return An,D4,E,G,I,K,T,a,aJ,aN,aU,ap,ax,bM,bT,be,bj,cg,d,em,gQ,gx,hC,hV,hz,jV,jf,k9,lm,mi,nB,nG,nS,nq,s,te,xi,y,zZz end
end

end}
