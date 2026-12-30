return{function(...)
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,s,y,E,K,ag,aj,_=a.L,a.U,a.Town,a.Hero,a.W,a.K,a.Scene,a.People
local at,Y,M,N=s.screens,a.clamp,math.min,math.max
local R=a.Story and a.Story.RATE or 40
local U={}a.Civic=U
local DO={townhall=true,court=true,police=true}
E.CAUSE.doom={'1gh','1gh'}local iD=a.data(1190,0,31,"|debate:01|m1:02|m2:03|m3:04|m4:05|m5:06|m6:07|m7:08|m8:09|m9:0A|m10:0B|m11:0C|m12:0D|m13:0E|m14:0F|m15:0G|g1:0H|g2:0I|g3:0J|g4:0K|g5:0L|g6:0M|omen:0N|come:0O|doom:0P|gwo:0Q|gw1:0R|gw2:0S|gw3:0T|green:0U|hunt:0V")local aL=a.data(1221,7,7,nil)local fQ=a.data(1228,0,17,"|rail:01|road:02|dam:03|light:04|mast:05|air:06|stat:07|park:08|star:09|bridge:0A|canal:0B|cathedral:0C|opera:0D|zoo:0E|metro:0F|tv:0G|crane:0H")local e7=a.data(1245,0,13,"|rich:01|poor:02|fair:03|mon:04|econ:05|shift:06|steal:07|way:08|bribe:09|stance:0A|alive:0B|new:0C|why:0D")local function S()return a.st.hero end
local function fm()local q=a.st
local o=q.civ
if not o then o={t={},hits={},gw={},trail={},next=q.day+90,st=2,dirt=0,honor=0};q.civ=o end
return o
end
U.civ=fm
local function ac(z)local o=fm();local n=o.t[z];if not n then n={};o.t[z]=n end;return n end
local bw=zCc(4619);
local bi=zCc(3911);
local function fn(c)local f=y.pop(c);return f<150 and 1 or f<600 and 2 or f<2000 and 3 or f<6000 and 4 or 5 end
local function ln(c)return Y((c.emp or 0)*35,2000,2000000)end
local bv=zCc(2339);
local iS=zCc(6959);
local hS=zCc(6960);
local bc=zCc(6961);
local fT=zCc(6962);
local iM=zCc(6963);
local oJ=zCc(3912);
local gI=zCc(6964);
U.mayor=zCc(3386);
local oT=zCc(6965);
local cB=zCc(6966);
local nG={well={{'0KB','0KB'},clean=3,care=1},water={{'1mG','1mG'},clean=4,econ=6},clinic={{'00p','00p'},care=4,econ=6,build='clinic'},
patrol={{'1mH','1mH'},safe=4,econ=6},gift={{'1mI','1mI'},care=3,build='clinic'},coop={{'1mJ','1mJ'},econ=8,care=1,build='workshop'},}U.projectName=zCc(6967);
U.project=zCc(6968);
U.localBonus=zCc(6969);
local function jM(c,oy)local o=y.scan(c)local g7=a.st.day//7
if not oy and o.cvw==g7 then return o.cv end
local j,bM=o.n,N(o.res,1)local function cz(z)return(j[ag.by[z]]or 0)+(oy and nG[oy].build==z and 1 or 0)end
local function n(g)return a.hash(a.st.seed,c.id,g,3020)%3 end
local r,u=y.labour(c)
local Cx=r>0 and(r-u)*10//r or 0
local v={care=1+M(6,(cz('clinic')*3+cz('hospital')*40)*400//bM)+M(1,cz('pharmacy'))+M(1,cz('hospital'))+n(1)//2,clean=6+M(1,cz('bath'))+M(1,cz('park'))-M(3,o.prod*5//N(o.jobs,1))-(bM>3000 and 1 or 0)+n(2)-1,
safe=3+M(4,cz('police')*8*500//bM)+M(1,cz('fire'))+(bM<300 and 2 or 0)-Cx//2+n(3),road=3+(y.rail(c)and 2 or 0)+M(1,cz('depot'))+#c.cells//2+n(4)}local ga=a.Towns and a.Towns.lean(c)or 0
v.safe,v.care=v.safe-ga,v.care-ga//2
if a.Rules then a.Rules.scales(c,v)end
local hK=a.st.civ
if hK then
local Z=hK.of
if Z and Z.c==c.id then
for g,mT in pairs(Z.b)do if v[g]then v[g]=v[g]+(mT-100)//34 end end
for g,i in pairs(Z.acts or{})do if v[g]then v[g]=v[g]+i[1]end end
end
if hK.hits[c.id]then v.care,v.clean,v.safe=v.care-4,v.clean-4,v.safe-3 end
for B,t in ipairs(hK.gw)do if t.c==c.id and t.e and(t.q or 10)>=4 then local bS=fQ:get(t.k);if bS[7]then v[bS[7]]=v[bS[7]]+bS[8]end end end
end
if c.projects then
for B,g in ipairs({'care','clean','safe'})do v[g]=v[g]+U.localBonus(c,g)end
end
for g,w in pairs(v)do
local h1=c.service and(c.service[g]or 0)>g7 and 1 or 0
v[g]=Y(w+h1+(oy and nG[oy][g]or 0),1,10)end
v.un=Cx
if not oy then o.cv,o.cvw=v,g7 end
return v
end
U.scales=jM
local function rw(c)local o=y.scan(c)local g7=a.st.day//7
if o.ecw==g7 then return o.ec end
if a.Towns and a.Towns.gone(c)then o.ec,o.ecw=4,g7;return 4 end
local r,u=y.labour(c)local l=44+(r>0 and u*16//r or 16)+(y.rail(c)and 4 or 0)+(o.res>=1500 and 4 or 0)+(a.st.seed+c.id*37+a.year()//2*13)%41-20
local hK=a.st.civ
if hK then
if hK.hits and hK.hits[c.id]then l=l-26 end
for B,t in ipairs(hK.gw or{})do if t.c==c.id and(t.q or 10)>=4 then l=l+(t.e and fQ:get(t.k)[6]or 7)end end
end
if c.projects then l=l+U.localBonus(c,'econ')end
o.ec,o.ecw=l>=66 and 1 or l>=51 and 2 or l>=39 and 3 or 4,g7
return o.ec
end
U.econ=rw
local oV=y.wage
function y.wage(c,aM)local u=rw(c);return oV(c,aM)*(u==1 and 118 or u==3 and 88 or u==4 and 75 or 100)//100 end
local Ca=zCc(6970);
local function CM(c,v)
local j,l=c.wardBase or#c.cells,a.st.seed
if j<2 then return 0 end
local n=a.hash(l,c.id,981)%100<45 and 1 or 2+a.hash(l,c.id,982)%(j-1)local f=(n+a.hash(l,c.id,983)%(j-1))%j+1
return v==n and 1 or v==f and-1 or 0
end
function U.ward(c,v)if v==1 then return d(-7191)end
local n=CM(c,v)return a.T(e7:get(n>0 and'rich'or n<0 and'poor'or'fair')[(a.hash(a.st.seed,c.id,984)%6+v)%6+1])end
local CL=zCc(3131);
U.wardInfo=CL
at.wards=zCc(5438)
local jF=zCc(3647);
local function rm()local C=S().job
local g=C and y.at(a.st.towns[C.town],C.plot)return g and g.id=='townhall'and C or nil
end
local Eu=zCc(6971);
local CW=zCc(6972);
local gQ
local aS=zCc(2340);
local kF=zCc(6973);
local st
local nr={keep=function()fm().keep=a.st.day end,
warn=function()fm().warn=true end,clear=zCc(6974),loot=zCc(6975),folder=zCc(6976),save=function(i,c)bw({'1mc','1mc'},c.id)end,raze=function(i,c)st(c,i.i,i.k)end,hpay=zCc(6977),hgive=zCc(6978),}local a8=zCc(4908);
local iu=zCc(4909);
local aK=zCc(4910);
local dM=zCc(4911);
local function f0(k)return{function(i)local v=a8();return aK(v.o[k][1],i)end,function(i)local v=a8()local D=v.o[k]
local ar,av=D[2],D[3]local f6=ar.q and a.rnd(100)>Y(ar.q[2]+E.q(ar.q[1])*8,5,95)or ar.w=='susp'and(jF()and jF().susp or 0)>20
or ar.w=='novet'and not(S().vet or S().army)if f6 then local b=S();if ar.e then b.energy=N(0,b.energy-ar.e)end;ar,av=D[4],D[5]end
local l=dM(ar,i)return(l..' '..(av and aK(av,i)or'')):gsub('^ ','')end,can=function(i)local v=a8()local ar,b=v and v.o[k]and v.o[k][2],S()if not ar then return end
if ar.e and b.energy<ar.e+4 then return d(-467)end
if ar.c and b.cash<ar.c*R then return a.F(d(-256),a.money(ar.c*R))end
end}end
local DH={f0(1),f0(2),f0(3),f0(4)}local qL={t=zCc(4912),x=zCc(4913),o=setmetatable({},{__index=zCc(4914)})}
for z in('debate m1 m2 m3 m4 m5 m6 m7 m8 m9 m10 m11 m12 m13 m14 m15 g1 g2 g3 g4 g5 g6 omen come doom gwo gw1 gw2 gw3 green hunt'):gmatch('%S+')do aj.def(z,qL)end
local gZ=0 zZz.gZ0=gZ;
local AN=zCc(3616);
local h3=zCc(6979);
local function rs(c)return(50+fn(c)*35)*R end
local Jx=zCc(3913);
local E8=zCc(3914);
local vH=zCc(3915);
local js=zCc(6980);
U.fall=js
local Jv=zCc(6981);
at.hall=zCc(3916)
local nD={{'care',{'1SM','1SM'},24,3,'clinic hospital'},{'edu',{'1SN','1SN'},20,2,'school college university'},{'safe',{'1SO','1SO'},18,2,'police fire'},{'clean',{'1SP','1SP'},16,2},
{'road',{'0DG','0DG'},10,1},{'social',{'1nK','1nK'},12,3},{'keep',{'1nL','1nL'},8,1,'townhall post court club library stadium park station depot'}}local uB=zCc(6982);
U.keep=zCc(4187);
local u9=zCc(6983);
local yh=zCc(6984);
local function sB(c)return a.wx(oV(c,1240))end
U.salary=sB
local cm,B8,nJ=1,'office',{office=1,great=1} zZz.B81=B8;zZz.cm2=cm;local function CE(L)zZz.B81,zZz.cm2=L,nJ[L]or 1 end
function U.tab(j,L)nJ[L or'great']=j end
local je=zCc(3898);
local BB=zCc(3387);
local yp=zCc(3388);
local C8={{'care',{'1nW','1nW'},220},{'clean',{'1nX','1nX'},190},{'safe',{'1nY','1nY'},190}}
at.office=zCc(4401)
local IT=zCc(6985);
local zp zZz.zp3=zp;
at.cvsum=zCc(3617)
local zC=zCc(6986);
local pz,uI=1,1 zZz.pz4=pz;zZz.uI5=uI;
local uH=zCc(6987);
local dB=zCc(6988);
local FV=zCc(6989);
at.flee=zCc(3648)
at.stance=zCc(5378)
local h1=zCc(2341);
local G2=zCc(6990);
local Hh=zCc(2561);
local zc=zCc(5415);
local IY=zCc(6991);
local Fv=zCc(2562);
U.ruin=zCc(3389);
local xp='rail road dam light mast air stat park star bridge canal cathedral opera zoo metro tv'local gy=zCc(5416);
local fi=zCc(5417);
gQ=zCc(6992)
local pQ=zCc(6993);
U.keepWork=pQ
local function Gs(o)local q=a.st
local bS=q.day//7
for B,t in ipairs(o.gw)do
if t.e then
local c=q.towns[t.c]
local eZ,bA=pQ(t),a.Towns.stateAcc and a.Towns.stateAcc(c)local ei=bA and q.towns[bA[1]].state>=eZ and bA or c.gov>=eZ and{c.id,'gov'}t.q=t.q or 10
if ei then
a.pay(ei,{c.id,'folk'},eZ,'upkeep')if t.q<10 and bS%4==0 then t.q=t.q+1 end
elseif bS%6==0 and t.q>0 then
t.q=t.q-1
if t.q==3 then bw({'1pJ','1pJ'},0,fQ:get(t.k)[1],y.pair(c))end
end
end
end
end
local gL=zCc(2563);
local jO=zCc(3899);
local DX={care={'1pK','1pK'},clean={'03+','03+'},safe={'1pL','1pL'},road={'1pM','1pM'}}
local zs=zCc(6994);
local pI zZz.pI6=pI;
at.great=zCc(3900)
st=zCc(4915)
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
end)a.on('week',zCc(2565))a.on('year',zCc(6995))a.on('begin',zCc(3873))local k2=at.city
at.city=zCc(3390)
s.dealsMore[#s.dealsMore+1]={{'1P-','1P-'},'hall',function()local b=a.st.hero;return b.mayor==b.town or y.has(E.town(),'office')end}s.dealsMore[#s.dealsMore+1]={{'1nI','1nI'},'great'}
s.spotMore[#s.spotMore+1]=zCc(5191)
local F7=zCc(6996);
at.tbuy=zCc(5407)

Sim.coldEnv[2342]=function()return E,M,N,R,a,aj,bi,bw,cB,fQ,fn,gQ,iM,ln,rm end
Sim.coldEnv[2598]=function()return Ca,E,Fv,G2,Gs,Hh,K,N,S,U,_,a,aL,aS,ac,ag,aj,bv,bw,e7,fi,fm,fn,fy,gL,gy,h1,iM,kF,ln,oT,rw,xp,y,zC,zc end
Sim.coldEnv[3110]=function()return CM,M,N,Y,ag,fn,jM,y end
Sim.coldEnv[3366]=function()return BB,E,M,N,U,Y,_,a,aK,aL,d,e7,jM,k2,nG,rw,s,y,yp end
Sim.coldEnv[3622]=function()return AN,E,FV,IT,K,M,N,R,S,Y,a,aS,ac,bc,bi,bv,d,dB,e7,fQ,fm,h3,jF,ln,s,uH,y,zC,zZz end
Sim.coldEnv[3878]=function()return CE,CW,E,E8,Jx,K,M,N,R,S,U,Y,_,a,aS,aj,at,bi,bv,bw,d,e7,fQ,fT,fi,fm,fn,gI,gy,h3,hS,jO,je,nJ,oJ,oT,pQ,rm,rs,s,vH,xp,y,zs,zZz end
Sim.coldEnv[4134]=function()return a,nD end
Sim.coldEnv[4390]=function()return BB,C8,CE,E,M,N,S,Y,a,ag,bv,d,fm,fn,gI,h3,jM,je,js,ln,nD,oJ,s,sB,u9,uB,y,yh,yp,zZz end
Sim.coldEnv[4646]=function()return a end
Sim.coldEnv[4902]=function()return CW,DH,E,Eu,M,N,R,S,Y,a,a8,aK,aL,aS,ag,bv,bw,d,e7,fQ,fm,hS,iD,iS,iu,nr,rm,y end
Sim.coldEnv[5158]=function()return DO,S,d,s,y end
Sim.coldEnv[5414]=function()return CL,E,F7,K,N,R,S,U,a,bi,bw,cB,d,e7,fQ,fm,fn,iM,rm,s,y,zc end
Sim.coldEnv[6950]=function()return Ca,DX,E,K,M,N,R,S,U,Y,a,aL,ac,ag,aj,bi,bv,bw,cB,d,dB,e7,fQ,fm,gI,hS,iM,jF,jM,js,kF,ln,nD,nG,oT,s,sB,u9,uB,uH,vH,y,yh end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,s,E,y,K,ag,aj,X=a.L,a.U,a.Hero,a.Town,a.W,a.K,a.Scene,a.A
local at,Y,M,N,ah=s.screens,a.clamp,math.min,math.max,a.F
local fk={}a.Law=fk
local ek,tg,R=336,99999,40
local cG=a.Story and a.Story.sums or function(l)return l end
local function G(f)if type(f)~='table'then return f end return d(f[1],f[2])end
local aL=a.data(1258,0,26,"|resist:01|arson:02|murder:03|felony:04|armed:05|raid:06|raid_try:07|robbery:08|robbery_try:09|banditry:0A|extortion:0B|threats:0C|burglary:0D|illegal:0E|bribe_try:0F|bribe:0G|graft:0H|desertion:0I|carry:0J|keep:0K|confess:0L|tip:0M|theft:0N|escape:0O|treasury:0P|debt:0Q")local nA=a.data(1284,34,38,"|first:0Z|back:0a|eve:0b|acts:0c")local tc=a.data(1322,6,14,"|fine:07|soft:08|hard:09|calm:0A|sweat:0B|obj:0C|plead:0D|judge:0E")fk.CASES=tc
local function S()return a.st.hero end
local p=E.q
local dI=zCc(4357);
local function r8()return K.natOf(E.town())end
local rA=zCc(4358);
E.CAUSE.verdict={'1xD','1xD'}local aK=zCc(6997);
local fT=zCc(6998);
local bc=zCc(6999);
fk.code=zCc(4359);
local eH=zCc(4363);
fk.span=eH
local we=zCc(4364);
local mC=zCc(7000);
local v0=zCc(7001);
fk.open=zCc(7002);
local s0=zCc(4360);
fk.risk=zCc(4361);
fk.crime=zCc(7003);
function fk.case(bq)local cn=a.st and a.st.law
if cn then for B,o in ipairs(cn.cs)do if o.nat==bq then return o end end end
end
fk.wanted=zCc(3917);
local BT=zCc(7004);
local yj=zCc(7005);
local qc=zCc(7006);
local eZ=zCc(7007);
local Ao=zCc(7008);
local bp=zCc(7009);
local jz=zCc(7010);
fk.jail=zCc(7011);
local ds=zCc(7012);
local x9=zCc(7013);
local AT=zCc(7014);
local xV=zCc(7015);
local x3=zCc(7016);
local AS=zCc(7017);
local EG=zCc(7018);
local EO=zCc(7019);
local uz=zCc(7020);
local sV=zCc(7021);
local Gf=zCc(7022);
local xx={'resp',{'1xz','1xz'},'guard',{'1x+','1x+'},'days',{'1x-','1x-'}}
local dM=zCc(7169);
local function rl(aZ)return setmetatable({},{__index=function(B,k)local u=a.st.scenes and a.st.scenes[1]return u and aZ(u.a)[k]end})end
aj.def('jail',{t=function(i)return G(nA:get(i.k).t)end,x=function(i)return G(nA:get(i.k).x)end,
o=rl(zCc(7170))})aj.def('lawday',{t={'1y0','1y0'},
x=zCc(7171),o=rl(zCc(7172))})local cc=zCc(7173);
aj.def('lawsaid',{t={'1yF','1yF'},x=zCc(7174),
o={{{'1yH','1yH'},cc},{{'1yI','1yI'},function(i)return cc(i,true)end}}})local zQ=zCc(7175);
local e2=a.Day.one
a.Day.one=function()if S().jail then zQ()else e2()end end
local ax=X.can
X.can=function(i,k,h)if S().jail then return d(-7955),'other'end
return ax(i,k,h)end
local ae=s.home
s.home=function(ab,cK)local b=a.st and a.st.hero
if b and b.jail and not b.dead and(not ab or ab=='town'or ab=='place'or ab=='map'or ab=='deals')then ab='prison'end
ae(ab,cK)end
local m0=zCc(7176);
a.on('night',function()local q=a.st
local b,cn,aa=q.hero,q.law,q.day
if not b or b.dead or not cn then return end
local C=b.jail
if not C then
if b.army then return end
for k=#cn.cs,1,-1 do if not b.jail then Gf(cn,k)end end
return
end
if C.kill then
local u=q.scenes and q.scenes[1]if aa>=C.kill-1 and not C.eve then C.eve=1;aj.push('jail',{k='eve'})end
if aa>=C.kill and not(u and u.a.k=='eve')then
C.kill=nil
if a.rnd(100)>8 then b.health,b.hurt=0,{verdict=1000}return end
C.kind='life'aK({'1yL','1yL'})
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
aK({'1yP','1yP'},eH(ad))end
end
if C.resp<12 and a.rnd(12)==1 then
b.health=N(8,b.health-6)E.fx({mood=-6})a.news({'1yQ','1yQ'},0)
end
if not C.kind and C.left<=0 then
b.jail=nil
if C.from then
a.pay(c.gov>=8*R and{c.id,'gov'}or'world','hero',8*R,'prison')aK({'1yR','1yR'},y.pair(c),a.money(8*R))
else aK({'1yS','1yS'})end
elseif aa>=C.next and(C.kind or C.left>2)and aj.waiting()==0 then
local lx,fL=C.told or 0,{}for k=1,nA.n do if lx>>(k-1)&1==0 and(k<=nA.n-10 or C.served>300)and a.fresh('jl'..k,8)then fL[#fL+1]=k end end
C.next=aa+7+a.rnd(6)+M(C.total,9000)//60+M(80,C.served//12)local k=fL[1]and fL[a.rnd(#fL)]if k and aj.push('jail',{k=k})then a.fresh('jl'..k,0,true)end
end
end)local b3=zCc(7177);
local gh=zCc(7178);
at.law=zCc(4362)
at.lawcode=zCc(4365)
at.plea=zCc(4627)
at.breakout=zCc(3363)
at.prison=zCc(4646)
s.dealsMore[#s.dealsMore+1]={{'1ys','1ys'},'law'}s.spotMore[#s.spotMore+1]=zCc(5192)
a.on('begin',function()a.st.law=nil end)
Sim.coldEnv[3367]=function()return S,d,uz end
Sim.coldEnv[3879]=function()return fk end
Sim.coldEnv[4391]=function()return E,G,K,M,N,S,Y,a,at,d,dI,eH,ek,fk,gh,p,r8,rA,s,s0,we,y end
Sim.coldEnv[4647]=function()return AS,AT,E,EG,EO,G,M,S,a,b3,bc,bp,cG,d,dI,eH,eZ,ek,m0,mC,nA,s,x3,x9,xV,y end
Sim.coldEnv[5159]=function()return G,M,N,R,S,a,cG,d,fT,s,tc,y end
Sim.coldEnv[6951]=function()return AT,Ao,BT,E,G,K,M,N,R,S,Y,a,aK,aL,ag,ah,aj,d,dI,ds,eH,eZ,ek,fT,fk,jz,mC,p,r8,rA,s,s0,sV,tg,v0,we,x3,x9,xV,y,yj end
Sim.coldEnv[7207]=function()return Ao,E,G,K,M,N,S,Y,a,ae,ah,aj,bc,d,dI,dM,eH,eZ,fT,fk,mC,nA,p,qc,rA,s,xx,y,zQ end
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
local nB={mine='m',sawmill='w',fishery='f'}function bk.dry(c,z)local L=nB[z];return L and hw(c,L)<=0 end
bk.left=zCc(5193);
local EY=y.build
y.build=zCc(3874);
local cl=zCc(7180);
local Fx=zCc(7181);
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
local Fj=zCc(2566);
local pQ=zCc(7185);
local function kp(o)return o.prod+o.trade==0 end
local function F3(c,n)local o=y.scan(c)if not n.gone and kp(o)and o.res<=3 and#c.plots>0 and(o.shut+o.ruins)>0 then
n.gone,n.razed=a.year(),nil
local i,e=bj(a.st.seed,c.id,8811)%6+1,bj(a.st.seed,c.id,8812)%6+1
n.who=o.res>0 and(i==e and tostring(i)or i..','..e)or(bj(a.st.seed,c.id,8813)%2==0 and'5'or nil)ik(c5:get('gone'),c,y.pair(c))if cl(c)then a.Echo.push('tl_empty',{})end
elseif n.gone and not(kp(o)and o.res<=3)then
n.gone,n.who,n.razed=nil,nil,nil
ik(c5:get('back'),c,y.pair(c))end
end
function bk.gone(c)local n=a.st and a.st.tl and a.st.tl[c.id];return n and n.gone end
local GE=y.leave
y.leave=zCc(3875);
local F4=zCc(7186);
local iK,t2={},nil
local function yV()iK,t2={},nil end
a.on('begin',yV);a.on('clear',yV)
function bk.capital(c)if t2~=a.st then iK,t2={},a.st end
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
local bM,an,pf,rc=y.pop(c),nil,0,false
for B,bH in ipairs(K.roadsOf(c.id))do
local D=a.st.towns[bH[1]==c.id and bH[2]or bH[1]]local cE=y.pop(D)if cE>bM and(not an or cE*100//(bH[3]+20)>y.pop(an)*100//(pf+20))then an,pf,rc=D,bH[3],bH[4]==1 end
end
local df
if not an then
df=#K.roadsOf(c.id)==0 and 40 or(y.rail(c)or c.cap)and 100 or 94
elseif rc then df=96
else
df=Y(92-pf//4+(a.year()>=1928 and 4 or 0),50,92)local hp=a.month()if hp==3 or hp==4 then df=df-15 end
end
n.mm,n.mr,n.mk,n.mkm,n.mrl=A,df,an and an.id or nil,pf,rc
return df,an,pf,rc
end
local kO,qO={},nil zZz.kO0=kO;
a.on('begin',function()zZz.kO0,qO={},nil end);a.on('clear',function()zZz.kO0,qO={},nil end)local function wz(z)local q=a.st
if qO~=q then zZz.kO0,qO={},q end
local b=q and q.hero
local Z=q and q.civ and q.civ.of
return b and(b.town==z or Z and Z.c==z)end
local vC=a.pay
function a.pay(aR,as,O,aP)vC(aR,as,O,aP)if not a.st then return end
for dU=1,2 do
local i=dU==1 and aR or as
if type(i)=='table'and i[2]=='gov'and wz(i[1])then
local n=zZz.kO0[i[1]]if not n then n={};zZz.kO0[i[1]]=n end
do
local mS=n.lg
if not mS then mS={};n.lg=mS end
local L=(dU==1 and'-'or'+')..aP
local o=(mS[L..'_c']or 0)+O
mS[L]=(mS[L]or 0)+o//100
mS[L..'_c']=o%100
end
end
end
end
local Jz=y.week
function y.week(c,dY)if not dY then
if wz(c.id)then local n=zZz.kO0[c.id]or{};zZz.kO0[c.id]=n;n.lw,n.lg=n.lg,{}else zZz.kO0[c.id]=nil end
end
return Jz(c,dY)end
local Ep=a.data(1348,0,15,"|project:01|tax:02|wages:03|upkeep:04|state:05|subsidy:06|remit:07|services:08|land:09|fine:0A|build:0B|repair:0C|loan:0D|rules:0E|event:0F")
bk.ledger=zCc(3391);
a.on('week',function()local q=a.st
if not q or not q.towns then return end
local b=q.hero
for B,c in ipairs(q.towns)do
local n=ac(c)IH(c,n,b)
F3(c,n)end
local c=q.towns[b and b.town or 0]if c then Fj(c,b)end
end)a.on('year',zCc(7187))local function BE(c)local A=a.month()local ou=a.winter()and 125 or(A>=8 and A<=10)and 85 or 100
local n=a.st.tl and a.st.tl[c.id]if n and n.sick then ou=ou+20 end
return ou
end
for B,z in ipairs{'buy_food','meal'}do
local i=X.by[z]if i then
local aM=i.cost
i.cost=function(c,k)local o=type(aM)=='function'and aM(c,k)or aM;return o*BE(c or E.town())//100 end
end
end
local um=zCc(5194);
local nY=zCc(7188);
local function aJ(z,ab,eO)eO.id,eO.cat,eO.name=z,'ruin',ab
eO.mins,eO.cost,eO.tire=eO.mins or 0,0,eO.tire or 0
eO.from,eO.to=eO.from or 0,eO.to or a.DAY+1
X.by[z]=eO
return eO
end
local b8=zCc(7189);
aJ('ruin_look',{'1-C','1-C'},{mins=120,tire=15,from=60,to=780,
test=zCc(5214),run=zCc(7190)})aJ('ruin_sleep',{'1-F','1-F'},{
test=zCc(5215),run=zCc(7191)})aJ('ruin_folk',{'1-H','1-H'},{mins=90,from=180,to=780,
test=zCc(7192),run=zCc(7193)})
local m3=zCc(5216);
local cg=zCc(3392);
local k2=s.screens.city
s.screens.city=zCc(3393)
s.spotMore[#s.spotMore+1]=zCc(5195)
local nF=a.data(1363,0,8,"|why:01|w:02|s:03|c:04|h:05|f:06|t:07|n:08")local p0=zCc(3876);
local Ag=zCc(3121);
a.on('begin',Ag)s.journalTabs=s.journalTabs or{}s.journalTabs[#s.journalTabs+1]={{'1-u','1-u'},zCc(3122)}
Sim.coldEnv[2600]=function()return M,N,a,c5,jM end
Sim.coldEnv[3112]=function()return Ag,K,a,bj,c5,nF,p0,y end
Sim.coldEnv[3368]=function()return BE,E,Ep,X,a,ac,bj,bk,c5,cg,d,k2,m3,nB,wz,y,zZz end
Sim.coldEnv[3880]=function()return EY,GE,K,a,ag,bk,kp,nB,pQ,y end
Sim.coldEnv[5160]=function()return N,X,a,bk,c5,d,hw,m3,nB,s,um,y end
Sim.coldEnv[7208]=function()return E,F4,Fx,I5,II,K,M,N,Y,a,ac,ag,b8,bj,bk,c5,cl,d,hw,ik,jM,nY,y end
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
local function lY()local q=a.st
local A=q and q.mil
local x=A and A.f
return x and x.war and q.hero and not q.hero.dead and x or nil
end
local function bi(z,j)a.Self.fame(z,j)end
local cV=zCc(7194);
local b5=zCc(7195);
local ew=zCc(7196);
local fA=zCc(7197);
local iM=zCc(7198);
local nW=zCc(4660);
local iw=zCc(7199);
local fT=zCc(7200);
local bc=zCc(4661);
local function vx(t,h,m,i,e)local o=i*2//3
t:polyline({h-i,m,h-o,m-e,h+o,m-e,h+i,m,h+o,m+e,h-o,m+e,h-i,m})end
local pb=zCc(7201);
local pY=zCc(7202);
local ar=zCc(7203);
local kP={}a.Maim=kP
local dk=a.BodyParts
local aL={arm={'arms',2},leg={'legs',2},lame={'legs',1},blind={'eyes',3},deaf={'ears',2}}
local Cr=zCc(7204);
local cz=zCc(5217);
kP.has=cz
function kP.any()return dk.marked(S())end
kP.unfit=zCc(5658);
local aS
kP.give=zCc(7205);
local jw=zCc(7206);
local vu=E.unfit
function E.unfit(bV,c,bt)return kP.unfit(bV)or vu(bV,c,bt)end
E.CAUSE.war={'23A','23A'}local EA=zCc(7207);
local tv={420,560,900,1400,1900}local function g0(n)return ak:get('rank')[n]end
local function kG()
local q,A=a.st,de()local be=a.Press and a.Press.active('war',q.hero.town)if not be then return end
local r=A.w
if not r or r.at~=be.at or r.d0~=be.left+q.day//7 then
local gF=q.nn or 1
local i=K.natOf(q.towns[be.at]or E.town())r={at=be.at,d0=be.left+q.day//7,a=i,b=gF>1 and(i+a.hash(q.seed,be.at,q.day,89)%(gF-1))%gF+1 or 0,tilt=0}
A.w=r
end
return r
end
local function tQ(bq)local r=kG()return r and(r.b==0 or r.a==bq or r.b==bq)and r or nil
end
local uw=zCc(7208);
local function hQ()de().f=nil;S().army=nil end
local hh=zCc(7209);
local FZ=zCc(7210);
local EN=zCc(7211);
local ae=zCc(7212);
local Fq=zCc(7213);
local FE=zCc(7214);
local Jj=zCc(7215);
at.front=zCc(3841)
local sa=s.go
function s.go(ab,cK)if lY()and ab~='front'and ab~='scene'and ab~='menu'and not s.bare[ab]then
local al=s.stack[#s.stack]
if al and al[1]=='front'then return end
ab,cK='front',nil
end
return sa(ab,cK)end
local Hn=a.Day.live
function a.Day.live(j,kD)local x=lY()if not x then
Hn(j,kD)if lY()then s.home('front')end
return
end
local q,b=a.st,a.st.hero
local Fl=q.day
for B=1,j do
if q.day>=x.at or x.over or b.dead then break end
b.food,b.ill=100,nil
if b.health<45 then b.health=45 end
E.night('ward')end
if b.dead then a.forget();s.home('dead');return end
a.save()a.note(ah(d(-8459),q.day-Fl))
end
local qX={{'sport dance',70,100,5,5,7},{'sport dance drink',50,80,8,5,3},{'drink',130,300,6,5,5}}local zz=zCc(4662);
local A8=zCc(4663);
local Bt=zCc(4664);
local Ib=zCc(4665);
local y8=zCc(7216);
local zf={}at.ring=zCc(4666)
local cm,bK,gv=1,nil,nil zZz.cm0=cm;zZz.bK1=bK;zZz.gv2=gv;
local function lO()return a.st.band end
local mR=zCc(7217);
local bX=zCc(7218);
local Bf=zCc(7219);
local b3=zCc(7220);
local an=zCc(7221);
local Ga=zCc(7222);
local yF=zCc(7223);
local HO=zCc(7224);
local vF=zCc(7225);
local H4=zCc(7226);
local ro=zCc(7227);
local H3=zCc(7228);
local oB=zCc(7229);
local ov=zCc(7230);
local a4=zCc(7231);
local cp=zCc(3142);
local IZ=zCc(7232);
at.band=zCc(3329)
local wO={'bd_fight:g','bd_fan','bd_crit','bd_lost','bd_radio:r','bd_twin:b','bd_offer:gb','bd_yard'}local a8=zCc(7233);
local aK=zCc(7234);
local D4={go=function()return uw(true)end,quit=function()hQ();de().mil=nil end,
hide=zCc(7235),run=zCc(7236),
fixtake=zCc(7237),fixno=function()return not d5(33-p(6)*5)end,fixwin=zCc(7238),radio=zCc(7239),letgo=zCc(7240),}local EE=zCc(7241);
local function f0(k)return{function(i)return aK(a8(i).o[k][1],i)end,function(i)return EE(i,k)end,can=function(i)
local D=a8(i).o[k]if D[2]and D[2].cash and S().cash<-D[2].cash*R then return d(-226)end
if D.sp=='run'and(a.st.nn or 1)<2 then return d(-8574)end
end}end
local mq={f0(1),f0(2),f0(3)}local function eO(z,j)aj.def(z,{t=function(i)return G(a8(i).t)end,x=function(i)return aK(a8(i).x,i)end,o={table.unpack(mq,1,j)}})end
eO('draft',3);eO('army1',1);eO('army2',2);eO('army3',3)
aS=zCc(7242)
local JA=zCc(7243);
a.on('week',zCc(2567))a.on('begin',zCc(3877))s.dealsMore[#s.dealsMore+1]={{'23m','23m'},'front',function()return a.st.mil and a.st.mil.f~=nil end}
s.dealsMore[#s.dealsMore+1]={{'24W','24W'},'ring'}s.dealsMore[#s.dealsMore+1]={{'1Ih','1Ih'},'band'}s.spotMore[#s.spotMore+1]=zCc(5196)
a.Army={front=lY,war=tQ}
Sim.coldEnv[2601]=function()return E,JA,K,M,N,R,a,aS,ai,aj,b5,cV,cz,de,fA,hQ,iM,kG,kP,tQ,tv,y end
Sim.coldEnv[3113]=function()return a,lO,s,vx end
Sim.coldEnv[3369]=function()return Bf,E,G,Ga,H3,H4,HO,IZ,K,N,R,S,a,a4,ah,ak,b3,cV,cp,d,lO,nW,oB,ov,pY,ro,s,vF,y,yF,zZz end
Sim.coldEnv[3881]=function()return E,EN,FE,Fq,G,Jj,S,a,ae,ah,ak,d,de,fT,g0,iw,nW,p,s,tv,y,zZz end
Sim.coldEnv[4649]=function()return A8,Bt,E,G,Ib,M,N,R,S,a,ak,bc,d,de,dk,nW,p,qX,s,y,y8,zf,zz end
Sim.coldEnv[5161]=function()return Bf,EA,G,K,S,a,aL,ak,cz,d,de,dk,lO,s,tQ,tv,uw,y,zZz end
Sim.coldEnv[5673]=function()return S,dk end
Sim.coldEnv[7209]=function()return A8,Bt,Cr,D4,E,FZ,G,K,M,N,R,S,Y,a,a4,a8,aK,aL,aS,ah,ai,aj,ak,an,ar,b3,b5,bX,bi,cV,cz,d,d5,de,dk,ew,fA,fT,g0,hQ,hh,iM,iw,jw,kG,kP,lO,lY,mR,nW,p,pY,pb,qX,s,uw,vx,wO,y,yF,zz end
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
local gy=zCc(7244);
function aN.on(c,z)return bn(c,z)~=nil end
function aN.scales(c,v)if not c.rul then return end
for z in pairs(c.rul)do
local u=e7[h7[z]]
if u then v.care,v.clean,v.safe=v.care+u[4],v.clean+u[5],v.safe+u[6]end
end
end
local C5={trade=7,sick=11,crime=12}function aN.pct(c,bW)local j,nZ=100,C5[bW]if bW=='trade'and c.projects then j=j+a.Civic.localBonus(c,'econ')end
if not c.rul then return j end
for z in pairs(c.rul)do local u=e7[h7[z]];if u then j=j+u[nZ]end end
return N(10,j)end
local Cs=a.Towns.trade
a.Towns.trade=function(c)return aN.pct(c,'trade')*(Cs and Cs(c)or 100)//100 end
local ri=X.can
function X.can(i,k,h)if i.tag=='drink'and a.st and a.st.hero and bn(E.town(),'dry')then return d(-8644),'other'end
return ri(i,k,h)end
local t0=zCc(7245);
local k9=zCc(7246);
a.on('week',zCc(2568))a.on('year',zCc(7247))local b2=zCc(3394);
s.screens.rules=zCc(4673)
local vt=s.screens.office
s.screens.office=zCc(4402)
local k2=s.screens.city
s.screens.city=zCc(3395)

Sim.coldEnv[2602]=function()return N,a,e7,h7,y end
Sim.coldEnv[3370]=function()return E,a,b2,bn,c5,d,e7,k2 end
Sim.coldEnv[4394]=function()return a,d,s,vt end
Sim.coldEnv[4650]=function()return Y,a,bn,c5,d,e7,gy,k9,t0,y end
Sim.coldEnv[7210]=function()return a,bj,bn,c5,e7,gy,k9,t0,y end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,K,y,E,X,s,I,bj,Y=a.L,a.W,a.Town,a.Hero,a.A,a.U,a.Map,a.hash,a.clamp
local at,M,N=s.screens,math.min,math.max
local R=a.Story and a.Story.RATE or 40
local aN={}a.Road=aN
local f7,cm=nil,1 zZz.f70=f7;zZz.cm1=cm;
E.CAUSE.road={'27M','27M'}
local G=zCc(5422);
local cG=zCc(7248);
local function aK(l)a.note(l);return false end
local function bn()local q=a.st
if zZz.f70 and zZz.f70.st~=q then zZz.f70=nil end
local b=q and q.hero
if not b or b.dead then return end
if q.way and(b.jail or b.army)then q.way=nil end
return zZz.f70 or q.way
end
local fT=zCc(7249);
aN.wheels=zCc(5432);
local ip=aN.wheels
local wu=zCc(7250);
local lA=zCc(7251);
local mk=a.data(1413,18,18,nil)local DK={{'290','290'},{'291','291'},{'292','292'},{'293','293'},{'294','294'}}
local dM=zCc(7252);
local Cb=zCc(7253);
local function hR(r)return a.st.roads[r.r]end
local dG=zCc(7254);
local db=zCc(7255);
local pO=zCc(7256);
local bp=zCc(7257);
local BH=zCc(7258);
local xL={per=0,add=0,fare=0,tire=0}local q2=zCc(7259);
local pS=zCc(7260);
local iG={{'297','297'},{'21T','21T'},{'298','298'},{'21N','21N'},{'299','299'}}local tB,wM,Dh={100,110,115,130,120},{0,4,6,8,11},{140,230,270,290,380}
local hC=zCc(7261);
local Ez=zCc(7262);
local d6=zCc(7263);
local gQ=zCc(7264);
local kF=zCc(7265);
aN.start=zCc(7266);
local Cw=zCc(7267);
aN.stop=zCc(7268);
aN.go=zCc(7269);
local BS=zCc(7270);
local ra=zCc(7425);
aN.answer=zCc(7426);
aN.rest=zCc(7427);
aN.night=zCc(7428);
aN.service=zCc(7429);
aN.onward=zCc(7430);
local qW={} zZz.qW2=qW;a.on('begin',function()zZz.qW2={}end);a.on('clear',function()zZz.qW2,zZz.f70={},nil end)local df=zCc(5423);
local z3=zCc(7431);
local nK={{'bus','depot',{'29s','29s'},'bus',{'29t','29t'}},
{'train','station',{'29u','29u'},'train',{'29v','29v'}},{'ship','port',{'29w','29w'},'sea',{'29x','29x'}},{'air',nil,{'29y','29y'},'plane',{'29z','29z'}}}
local sR=zCc(5424);
aN.ticket=sR
local Iw=zCc(7432);
local wn=zCc(7433);
aN.travel=zCc(7434);
aN.buy=zCc(7435);
local hn=zCc(5434);
aN.lift=zCc(7436);
local y9=zCc(7437);
local dC=zCc(7438);
local E7,a8=a.Story.tick,a.Scene.tick
function a.Story.tick()if not(bn()and zZz.f70)then return E7()end end
function a.Scene.tick()if not(bn()and zZz.f70)then return a8()end end
aN.tick=zCc(7439);
local IV=zCc(7440);
local uG=zCc(7441);
s.heavy.way=zCc(7442)
local hz=zCc(7443);
local sg=zCc(7444);
local cg=zCc(7445);
local DY={{'2A5','2A5'},{'2A6','2A6'},{'2A7','2A7'},{'2A8','2A8'},
{'2A9','2A9'},{'2AA','2AA'},{'2AB','2AB'},
{'2AC','2AC'},{'2AD','2AD'},{'2AE','2AE'}}
local hW=zCc(7446);
local FR=zCc(7447);
local hV=zCc(7448);
at.way=zCc(5439)
at.roadrules=zCc(4667)
at.trip=zCc(5433)
at.tickets=zCc(5425)
local ae=s.home
function s.home(ab,cK)if bn()and not s.bare[ab or'town']then ab,cK='way',nil end
return ae(ab,cK)end
local cS=a.Day.live
function a.Day.live(j,kD)if zZz.f70 then if zZz.f70.st==a.st then return dC()end zZz.f70=nil end
if bn()then return(a.st.way.at and a.Wild or aN).night()end
return cS(j,kD)end
aN.apply,aN.tally,aN.arrive,aN.lookAt,aN.RATE,aN.SKY,aN.SLOW=dM,Cb,q2,pS,R,iG,tB
a.on('begin',zCc(3878))
Sim.coldEnv[3883]=function()return a,zZz end
Sim.coldEnv[4651]=function()return d end
Sim.coldEnv[5419]=function()return E,G,K,M,N,R,Y,a,aK,aN,at,bj,bn,cG,d,df,hV,hn,ip,lA,nK,s,sR,wu,y,zZz end
Sim.coldEnv[7211]=function()return BH,Cw,Dh,E,G,I,K,M,N,R,X,Y,a,aK,bj,bn,bp,d,d6,dG,db,fT,gQ,hC,hR,iG,ip,pO,pS,q2,s,tB,wM,xL,y,zZz end
Sim.coldEnv[7467]=function()return BS,Cb,Cw,DK,DY,E,Ez,FR,G,I,IV,Iw,K,M,N,R,X,Y,a,aK,aN,bn,bp,cG,cg,d,d6,dC,dG,dM,df,hC,hR,hW,hn,hz,ip,kF,lA,mk,nK,pO,pS,q2,ra,s,sR,sg,uG,wn,wu,y,y9,z3,zZz end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,K,y,E,s,I,aN,bj=a.L,a.W,a.Town,a.Hero,a.U,a.Map,a.Road,a.hash
local U,at=a.Check,s.screens
local aU={}a.Wild=aU
local function G(f)return a.T(f)end
local function aK(l)a.note(l);return false end
local ba=zCc(7449);
local nT=zCc(7450);
aU.here=ba
local te={p=75,a=75,f=90,h=105,H=115,m=150}local nC={p={'2BW','2BW'},a={'2BX','2BX'},f={'0DB','0DB'},h={'0DC','0DC'},H={'0DD','0DD'},m={'0DE','0DE'}}
local hC=zCc(7451);
local ap=zCc(7452);
local jf=zCc(7453);
local em=zCc(7454);
local mU={} zZz.mU0=mU;a.on('clear',function()zZz.mU0={}end)aU.path=zCc(7455);
local nH=a.data(1431,10,10,nil)aU.spot=zCc(7456);
aU.found=zCc(7457);
aU.spotName=zCc(7458);
local lo=zCc(7459);
local hz=zCc(7460);
local D2={{'2Bs','2Bs'},{'2Bt','2Bt'},{'2Bu','2Bu'},{'2Bv','2Bv'},{'2Bw','2Bw'},{'2Bx','2Bx'}}
local lb=zCc(7461);
local nr=a.data(1441,10,10,nil)local ax=zCc(7462);
aU.acts=zCc(7463);
aU.act=zCc(7464);
local mk=a.data(1451,20,20,nil)local gy=zCc(7465);
aU.pick=zCc(7466);
local Am=zCc(7467);
aU.answer=zCc(7468);
local bU=zCc(7469);
function aU.far(k)local B,j=bU(k);return j end
aU.start=zCc(7470);
aU.aim=zCc(7471);
aU.back=zCc(7472);
local gQ=zCc(7473);
local bR=zCc(7474);
aU.walk=zCc(7475);
aU.stay=zCc(7476);
aU.rest=zCc(7477);
local xj={{'2EY','2EY'},{'2EZ','2EZ'},{'2Ea','2Ea'},
{'2Eb','2Eb'}}aU.night=zCc(7478);
local cg=zCc(7479);
aU.name=zCc(7480);
local hV=zCc(7481);
local jV=at.way
at.way=zCc(7482)
at.wild=zCc(7483)

Sim.coldEnv[7468]=function()return Am,D2,E,G,I,K,U,a,aK,aN,aU,ap,ax,bR,bU,ba,bj,cg,d,em,gQ,gy,hC,hV,hz,jV,jf,lb,lo,mk,nC,nH,nT,nr,s,te,xj,y,zZz end
end

end}
