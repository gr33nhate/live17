return{function(...)
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,s,y,E,J,ag,aj,ab=a.L,a.U,a.Town,a.Hero,a.W,a.K,a.Scene,a.People
local at,W,M,P=s.screens,a.clamp,math.min,math.max
local R=a.Story and a.Story.RATE or 40
local V={}a.Civic=V
local Dj={townhall=true,court=true,police=true}
E.CAUSE.doom={'1gh','1gh'}local iw=a.data(1190,0,31,"|debate:01|m1:02|m2:03|m3:04|m4:05|m5:06|m6:07|m7:08|m8:09|m9:0A|m10:0B|m11:0C|m12:0D|m13:0E|m14:0F|m15:0G|g1:0H|g2:0I|g3:0J|g4:0K|g5:0L|g6:0M|omen:0N|come:0O|doom:0P|gwo:0Q|gw1:0R|gw2:0S|gw3:0T|green:0U|hunt:0V")local aK=a.data(1221,7,7,nil)local fN=a.data(1228,0,17,"|rail:01|road:02|dam:03|light:04|mast:05|air:06|stat:07|park:08|star:09|bridge:0A|canal:0B|cathedral:0C|opera:0D|zoo:0E|metro:0F|tv:0G|crane:0H")local e2=a.data(1245,0,13,"|rich:01|poor:02|fair:03|mon:04|econ:05|shift:06|steal:07|way:08|bribe:09|stance:0A|alive:0B|new:0C|why:0D")local function S()return a.st.hero end
local function fh()local q=a.st
local o=q.civ
if not o then o={t={},hits={},gw={},trail={},next=q.day+90,st=2,dirt=0,honor=0};q.civ=o end
return o
end
V.civ=fh
local function ac(z)local o=fh();local n=o.t[z];if not n then n={};o.t[z]=n end;return n end
local bs=zCc(4619);
local bg=zCc(3911);
local function fi(c)local f=y.pop(c);return f<150 and 1 or f<600 and 2 or f<2000 and 3 or f<6000 and 4 or 5 end
local function lb(c)return W((c.emp or 0)*35,2000,2000000)end
local br=zCc(2339);
local iO=zCc(6948);
local hN=zCc(6949);
local a8=zCc(6950);
local fR=zCc(6951);
local iH=zCc(6952);
local ox=zCc(3912);
local gE=zCc(6953);
V.mayor=zCc(3386);
local oH=zCc(6954);
local cA=zCc(6955);
local nv={well={{'0KB','0KB'},clean=3,care=1},water={{'1mG','1mG'},clean=4,econ=6},clinic={{'00p','00p'},care=4,econ=6,build='clinic'},
patrol={{'1mH','1mH'},safe=4,econ=6},gift={{'1mI','1mI'},care=3,build='clinic'},coop={{'1mJ','1mJ'},econ=8,care=1,build='workshop'},}V.projectName=zCc(6956);
V.project=zCc(6957);
V.localBonus=zCc(6958);
local function jE(c,oj)local o=y.scan(c)local g2=a.st.day//7
if not oj and o.cvw==g2 then return o.cv end
local k,bK=o.n,P(o.res,1)local function cy(z)return(k[ag.by[z]]or 0)+(oj and nv[oj].build==z and 1 or 0)end
local function n(g)return a.hash(a.st.seed,c.id,g,3020)%3 end
local r,t=y.labour(c)
local B4=r>0 and(r-t)*10//r or 0
local v={care=1+M(6,(cy('clinic')*3+cy('hospital')*40)*400//bK)+M(1,cy('pharmacy'))+M(1,cy('hospital'))+n(1)//2,clean=6+M(1,cy('bath'))+M(1,cy('park'))-M(3,o.prod*5//P(o.jobs,1))-(bK>3000 and 1 or 0)+n(2)-1,
safe=3+M(4,cy('police')*8*500//bK)+M(1,cy('fire'))+(bK<300 and 2 or 0)-B4//2+n(3),road=3+(y.rail(c)and 2 or 0)+M(1,cy('depot'))+#c.cells//2+n(4)}local f5=a.Towns and a.Towns.lean(c)or 0
v.safe,v.care=v.safe-f5,v.care-f5//2
if a.Rules then a.Rules.scales(c,v)end
local hF=a.st.civ
if hF then
local Y=hF.of
if Y and Y.c==c.id then
for g,mM in pairs(Y.b)do if v[g]then v[g]=v[g]+(mM-100)//34 end end
for g,i in pairs(Y.acts or{})do if v[g]then v[g]=v[g]+i[1]end end
end
if hF.hits[c.id]then v.care,v.clean,v.safe=v.care-4,v.clean-4,v.safe-3 end
for B,u in ipairs(hF.gw)do if u.c==c.id and u.e and(u.q or 10)>=4 then local bP=fN:get(u.k);if bP[7]then v[bP[7]]=v[bP[7]]+bP[8]end end end
end
if c.projects then
for B,g in ipairs({'care','clean','safe'})do v[g]=v[g]+V.localBonus(c,g)end
end
for g,w in pairs(v)do
local hX=c.service and(c.service[g]or 0)>g2 and 1 or 0
v[g]=W(w+hX+(oj and nv[oj][g]or 0),1,10)end
v.un=B4
if not oj then o.cv,o.cvw=v,g2 end
return v
end
V.scales=jE
local function ri(c)local o=y.scan(c)local g2=a.st.day//7
if o.ecw==g2 then return o.ec end
if a.Towns and a.Towns.gone(c)then o.ec,o.ecw=4,g2;return 4 end
local r,t=y.labour(c)local l=44+(r>0 and t*16//r or 16)+(y.rail(c)and 4 or 0)+(o.res>=1500 and 4 or 0)+(a.st.seed+c.id*37+a.year()//2*13)%41-20
local hF=a.st.civ
if hF then
if hF.hits and hF.hits[c.id]then l=l-26 end
for B,u in ipairs(hF.gw or{})do if u.c==c.id and(u.q or 10)>=4 then l=l+(u.e and fN:get(u.k)[6]or 7)end end
end
if c.projects then l=l+V.localBonus(c,'econ')end
o.ec,o.ecw=l>=66 and 1 or l>=51 and 2 or l>=39 and 3 or 4,g2
return o.ec
end
V.econ=ri
local oJ=y.wage
function y.wage(c,aL)local t=ri(c);return oJ(c,aL)*(t==1 and 118 or t==3 and 88 or t==4 and 75 or 100)//100 end
local BJ=zCc(6959);
local function Cj(c,v)
local k,l=c.wardBase or#c.cells,a.st.seed
if k<2 then return 0 end
local n=a.hash(l,c.id,981)%100<45 and 1 or 2+a.hash(l,c.id,982)%(k-1)local f=(n+a.hash(l,c.id,983)%(k-1))%k+1
return v==n and 1 or v==f and-1 or 0
end
function V.ward(c,v)if v==1 then return d(-7191)end
local n=Cj(c,v)return a.T(e2:get(n>0 and'rich'or n<0 and'poor'or'fair')[(a.hash(a.st.seed,c.id,984)%6+v)%6+1])end
local Ci=zCc(3131);
V.wardInfo=Ci
at.wards=zCc(5637)
local jy=zCc(3647);
local function q6()local C=S().job
local g=C and y.at(a.st.towns[C.town],C.plot)return g and g.id=='townhall'and C or nil
end
local DZ=zCc(6960);
local Ct=zCc(6961);
local gL
local aQ=zCc(2340);
local kv=zCc(6962);
local sf
local ng={keep=function()fh().keep=a.st.day end,
warn=function()fh().warn=true end,clear=zCc(6963),loot=zCc(6964),folder=zCc(6965),save=function(i,c)bs({'1mc','1mc'},c.id)end,raze=function(i,c)sf(c,i.i,i.k)end,hpay=zCc(6966),hgive=zCc(6967),}local bb=zCc(4908);
local im=zCc(4909);
local aJ=zCc(4910);
local dI=zCc(4911);
local function f7(j)return{function(i)local v=bb();return aJ(v.o[j][1],i)end,function(i)local v=bb()local D=v.o[j]
local aq,av=D[2],D[3]local f3=aq.q and a.rnd(100)>W(aq.q[2]+E.q(aq.q[1])*8,5,95)or aq.w=='susp'and(jy()and jy().susp or 0)>20
or aq.w=='novet'and not(S().vet or S().army)if f3 then local b=S();if aq.e then b.energy=P(0,b.energy-aq.e)end;aq,av=D[4],D[5]end
local l=dI(aq,i)return(l..' '..(av and aJ(av,i)or'')):gsub('^ ','')end,can=function(i)local v=bb()local aq,b=v and v.o[j]and v.o[j][2],S()if not aq then return end
if aq.e and b.energy<aq.e+4 then return d(-467)end
if aq.c and b.cash<aq.c*R then return a.F(d(-256),a.money(aq.c*R))end
end}end
local Dd={f7(1),f7(2),f7(3),f7(4)}local qu={t=zCc(4912),x=zCc(4913),o=setmetatable({},{__index=zCc(4914)})}
for z in('debate m1 m2 m3 m4 m5 m6 m7 m8 m9 m10 m11 m12 m13 m14 m15 g1 g2 g3 g4 g5 g6 omen come doom gwo gw1 gw2 gw3 green hunt'):gmatch('%S+')do aj.def(z,qu)end
local gV=0 zZz.gV0=gV;
local Ao=zCc(3616);
local hZ=zCc(6968);
local function rc(c)return(50+fi(c)*35)*R end
local IW=zCc(3913);
local EB=zCc(3914);
local vx=zCc(3915);
local j6=zCc(6969);
local IU=zCc(6970);
at.hall=zCc(3916)
local ns={{'care',{'1SM','1SM'},24,3,'clinic hospital'},{'edu',{'1SN','1SN'},20,2,'school college university'},{'safe',{'1SO','1SO'},18,2,'police fire'},{'clean',{'1SP','1SP'},16,2},
{'road',{'0DG','0DG'},10,1},{'social',{'1nK','1nK'},12,3},{'keep',{'1nL','1nL'},8,1,'townhall post court club library stadium park station depot'}}local uq=zCc(6971);
V.keep=zCc(4187);
local u_=zCc(6972);
local x4=zCc(6973);
local function sn(c)return a.wx(oJ(c,1240))end
V.salary=sn
local cj,BH,ny=1,'office',{office=1,great=1} zZz.BH1=BH;zZz.cj2=cj;local function Cb(K)zZz.BH1,zZz.cj2=K,ny[K]or 1 end
function V.tab(k,K)ny[K or'great']=k end
local i9=zCc(3898);
local Ba=zCc(3387);
local yb=zCc(3388);
local CE={{'care',{'1nW','1nW'},220},{'clean',{'1nX','1nX'},190},{'safe',{'1nY','1nY'},190}}
at.office=zCc(4401)
local Ii=zCc(6974);
local y6 zZz.y63=y6;
at.cvsum=zCc(3617)
local zi=zCc(6975);
local pk,ux=1,1 zZz.pk4=pk;zZz.ux5=ux;
local uw=zCc(6976);
local dw=zCc(6977);
local Fl=zCc(6978);
at.flee=zCc(3648)
at.stance=zCc(5393)
local hX=zCc(2341);
local Gt=zCc(6979);
local GI=zCc(2561);
local yV=zCc(5430);
local In=zCc(6980);
local EW=zCc(2562);
V.ruin=zCc(3389);
local xa='rail road dam light mast air stat park star bridge canal cathedral opera zoo metro tv'local gw=zCc(5431);
local fd=zCc(5432);
gL=zCc(6981)
local pA=zCc(6982);
V.keepWork=pA
local function FU(o)local q=a.st
local bP=q.day//7
for B,u in ipairs(o.gw)do
if u.e then
local c=q.towns[u.c]
local fF,bx=pA(u),a.Towns.stateAcc and a.Towns.stateAcc(c)local ea=bx and q.towns[bx[1]].state>=fF and bx or c.gov>=fF and{c.id,'gov'}u.q=u.q or 10
if ea then
a.pay(ea,{c.id,'folk'},fF,'upkeep')if u.q<10 and bP%4==0 then u.q=u.q+1 end
elseif bP%6==0 and u.q>0 then
u.q=u.q-1
if u.q==3 then bs({'1pJ','1pJ'},0,fN:get(u.k)[1],y.pair(c))end
end
end
end
end
local gH=zCc(2563);
local p5=zCc(3899);
local Ds={care={'1pK','1pK'},clean={'03+','03+'},safe={'1pL','1pL'},road={'1pM','1pM'}}
local y9=zCc(6983);
local ps zZz.ps6=ps;
at.great=zCc(3900)
sf=zCc(4915)
local fu=zCc(2564);
a.on('night',function()local o=a.st.civ
local b=S()if not o or b.dead then return end
local Z,eu=a.st.day,o.camp
if eu then
if Z>=eu.deb and not eu.done and b.town==eu.c then eu.done=true;aj.push('debate',{c=eu.c})end
if Z>=eu.day then IU(o,eu)end
end
local t=o.plan
if t and Z>=t.d then o.plan=nil;In(o,b,t)end
end)a.on('week',zCc(2565))a.on('year',zCc(6984))a.on('begin',zCc(3873))local kS=at.city
at.city=zCc(3390)
s.dealsMore[#s.dealsMore+1]={{'1P-','1P-'},'hall',function()local b=a.st.hero;return b.mayor==b.town or y.has(E.town(),'office')end}s.dealsMore[#s.dealsMore+1]={{'1nI','1nI'},'great'}
s.spotMore[#s.spotMore+1]=zCc(5200)
local Fz=zCc(6985);
at.tbuy=zCc(5422)

Sim.coldEnv[2341]=function()return E,M,P,R,a,aj,bg,bs,cA,fN,fi,gL,iH,lb,q6 end
Sim.coldEnv[2597]=function()return BJ,E,EW,FU,GI,Gt,J,P,S,V,a,aK,aQ,ab,ac,ag,aj,br,bs,e2,fd,fh,fi,fu,gH,gw,hX,iH,kv,lb,oH,ri,xa,y,yV,zi end
Sim.coldEnv[3109]=function()return Cj,M,P,W,ag,fi,jE,y end
Sim.coldEnv[3365]=function()return Ba,E,M,P,V,W,a,aJ,aK,ab,d,e2,jE,kS,nv,ri,s,y,yb end
Sim.coldEnv[3621]=function()return Ao,E,Fl,Ii,J,M,P,R,S,W,a,a8,aQ,ac,bg,br,d,dw,e2,fN,fh,hZ,jy,lb,s,uw,y,zi,zZz end
Sim.coldEnv[3877]=function()return Cb,Ct,E,EB,IW,J,M,P,R,S,V,W,a,aQ,ab,aj,at,bg,br,bs,d,e2,fN,fR,fd,fh,fi,gE,gw,hN,hZ,i9,ny,oH,ox,p5,pA,q6,rc,s,vx,xa,y,y9,zZz end
Sim.coldEnv[4133]=function()return a,ns end
Sim.coldEnv[4389]=function()return Ba,CE,Cb,E,M,P,S,W,a,ag,br,d,fh,fi,gE,hZ,i9,j6,jE,lb,ns,ox,s,sn,u_,uq,x4,y,yb,zZz end
Sim.coldEnv[4645]=function()return a end
Sim.coldEnv[4901]=function()return Ct,DZ,Dd,E,M,P,R,S,W,a,aJ,aK,aQ,ag,bb,br,bs,d,e2,fN,fh,hN,iO,im,iw,ng,q6,y end
Sim.coldEnv[5157]=function()return Dj,S,d,s,y end
Sim.coldEnv[5413]=function()return E,Fz,J,P,R,S,a,bg,bs,cA,d,e2,fN,fh,fi,iH,q6,s,y,yV end
Sim.coldEnv[5669]=function()return Ci,E,V,a,d,s,y end
Sim.coldEnv[6949]=function()return BJ,Ds,E,J,M,P,R,S,V,W,a,aK,ac,ag,aj,bg,br,bs,cA,d,dw,e2,fN,fh,gE,hN,iH,j6,jE,jy,kv,lb,ns,nv,oH,s,sn,u_,uq,uw,vx,x4,y end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,s,E,y,J,ag,aj,X=a.L,a.U,a.Hero,a.Town,a.W,a.K,a.Scene,a.A
local at,W,M,P,ah=s.screens,a.clamp,math.min,math.max,a.F
local ff={}a.Law=ff
local ec,s3,R=336,99999,40
local cF=a.Story and a.Story.sums or function(l)return l end
local function G(f)if type(f)~='table'then return f end return d(f[1],f[2])end
local aK=a.data(1258,0,26,"|resist:01|arson:02|murder:03|felony:04|armed:05|raid:06|raid_try:07|robbery:08|robbery_try:09|banditry:0A|extortion:0B|threats:0C|burglary:0D|illegal:0E|bribe_try:0F|bribe:0G|graft:0H|desertion:0I|carry:0J|keep:0K|confess:0L|tip:0M|theft:0N|escape:0O|treasury:0P|debt:0Q")local np=a.data(1284,34,38,"|first:0Z|back:0a|eve:0b|acts:0c")local s_=a.data(1322,6,14,"|fine:07|soft:08|hard:09|calm:0A|sweat:0B|obj:0C|plead:0D|judge:0E")ff.CASES=s_
local function S()return a.st.hero end
local p=E.q
local dE=zCc(4357);
local function rV()return J.natOf(E.town())end
local rm=zCc(4358);
E.CAUSE.verdict={'1xD','1xD'}local aJ=zCc(6986);
local fR=zCc(6987);
local a8=zCc(6988);
ff.code=zCc(4359);
local eC=zCc(4363);
ff.span=eC
local v2=zCc(4364);
local ms=zCc(6989);
local vR=zCc(6990);
ff.open=zCc(6991);
local sO=zCc(4360);
ff.risk=zCc(4361);
ff.crime=zCc(6992);
function ff.case(bn)local cl=a.st and a.st.law
if cl then for B,o in ipairs(cl.cs)do if o.nat==bn then return o end end end
end
ff.wanted=zCc(3917);
local Br=zCc(6993);
local x6=zCc(6994);
local pW=zCc(6995);
local fF=zCc(6996);
local z0=zCc(6997);
local bm=zCc(6998);
local jt=zCc(6999);
ff.jail=zCc(7000);
local dn=zCc(7001);
local xX=zCc(7002);
local Au=zCc(7003);
local xI=zCc(7004);
local xR=zCc(7005);
local At=zCc(7006);
local D9=zCc(7007);
local Eh=zCc(7008);
local uo=zCc(7009);
local sI=zCc(7010);
local FH=zCc(7011);
local xj={'resp',{'1xz','1xz'},'guard',{'1x+','1x+'},'days',{'1x-','1x-'}}
local dI=zCc(7012);
local function q4(a_)return setmetatable({},{__index=function(B,j)local t=a.st.scenes and a.st.scenes[1]return t and a_(t.a)[j]end})end
aj.def('jail',{t=function(i)return G(np:get(i.k).t)end,x=function(i)return G(np:get(i.k).x)end,
o=q4(zCc(7013))})aj.def('lawday',{t={'1y0','1y0'},
x=zCc(7014),o=q4(zCc(7015))})local cB=zCc(7169);
aj.def('lawsaid',{t={'1yF','1yF'},x=zCc(7170),
o={{{'1yH','1yH'},cB},{{'1yI','1yI'},function(i)return cB(i,true)end}}})local zv=zCc(7171);
local eZ=a.Day.one
a.Day.one=function()if S().jail then zv()else eZ()end end
local ax=X.can
X.can=function(i,j,h)if S().jail then return d(-7955),'other'end
return ax(i,j,h)end
local ae=s.home
s.home=function(aa,cK)local b=a.st and a.st.hero
if b and b.jail and not b.dead and(not aa or aa=='town'or aa=='place'or aa=='map'or aa=='deals')then aa='prison'end
ae(aa,cK)end
local mT=zCc(7172);
a.on('night',function()local q=a.st
local b,cl,Z=q.hero,q.law,q.day
if not b or b.dead or not cl then return end
local C=b.jail
if not C then
for j=#cl.cs,1,-1 do if not b.jail then FH(cl,j)end end
return
end
if C.kill then
local t=q.scenes and q.scenes[1]
if Z>=C.kill-1 and not C.eve then C.eve=1;aj.push('jail',{k='eve'})end
if Z>=C.kill and not(t and t.a.k=='eve')then
C.kill=nil
if a.rnd(100)>8 then b.health,b.hurt=0,{verdict=1000}return end
C.kind='life'aJ({'1yL','1yL'})
end
end
if C.served%84==0 and C.served>0 and C.kind~='death'and a.rnd(28)==1 then
if C.kind=='life'then dn(C,20*ec,{'1yM','1yM'})elseif(C.kills or 0)>0 then dn(C,P(1,C.left*4//5),{'1yN','1yN'})
else dn(C,C.left<ec and 1 or C.left*3//5,{'1yO','1yO'})end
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
aJ({'1yP','1yP'},eC(ad))end
end
if C.resp<12 and a.rnd(12)==1 then
b.health=P(8,b.health-6)E.fx({mood=-6})a.news({'1yQ','1yQ'},0)
end
if not C.kind and C.left<=0 then
b.jail=nil
if C.from then
a.pay(c.gov>=8*R and{c.id,'gov'}or'world','hero',8*R,'prison')aJ({'1yR','1yR'},y.pair(c),a.money(8*R))
else aJ({'1yS','1yS'})end
elseif Z>=C.next and(C.kind or C.left>2)and aj.waiting()==0 then
local l7,fI=C.told or 0,{}for j=1,np.n do if l7>>(j-1)&1==0 and(j<=np.n-10 or C.served>300)and a.fresh('jl'..j,8)then fI[#fI+1]=j end end
C.next=Z+7+a.rnd(6)+M(C.total,9000)//60+M(80,C.served//12)local j=fI[1]and fI[a.rnd(#fI)]if j and aj.push('jail',{k=j})then a.fresh('jl'..j,0,true)end
end
end)local b0=zCc(7173);
local iF=zCc(7174);
at.law=zCc(4362)
at.lawcode=zCc(4365)
at.plea=zCc(4627)
at.breakout=zCc(3363)
at.prison=zCc(4646)
s.dealsMore[#s.dealsMore+1]={{'1ys','1ys'},'law'}s.spotMore[#s.spotMore+1]=zCc(5201)

Sim.coldEnv[3366]=function()return S,d,uo end
Sim.coldEnv[3878]=function()return ff end
Sim.coldEnv[4390]=function()return E,G,J,M,P,S,W,a,at,d,dE,eC,ec,ff,iF,p,rV,rm,s,sO,v2,y end
Sim.coldEnv[4646]=function()return At,Au,D9,E,Eh,G,M,S,a,a8,b0,bm,cF,d,dE,eC,ec,fF,mT,ms,np,s,xI,xR,xX,y end
Sim.coldEnv[5158]=function()return G,M,P,R,S,a,cF,d,fR,s,s_,y end
Sim.coldEnv[6950]=function()return Au,Br,E,G,J,M,P,R,S,W,a,aJ,aK,ag,ah,aj,d,dE,dI,dn,eC,ec,fF,fR,ff,jt,ms,np,p,rV,rm,s,s3,sI,sO,v2,vR,x6,xI,xR,xX,xj,y,z0 end
Sim.coldEnv[7206]=function()return E,J,M,S,a,a8,ae,ah,aj,d,dE,eC,fF,fR,ms,pW,rm,s,y,z0,zv end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,ag,J,y,E,X,s=a.L,a.K,a.W,a.Town,a.Hero,a.A,a.U
local W,M,P,bh=a.clamp,math.min,math.max,a.hash
local bj={}a.Towns=bj
E.CAUSE.ruin={'1zy','1zy'}local c3=a.data(1336,0,12,"|res:01|left:02|sick:03|folk:04|find:05|caught:06|night:07|raze:08|revive:09|gone:0A|back:0B|theft:0C")local function ac(c)local q=a.st
q.tl=q.tl or{}local n=q.tl[c.id]if not n then n={};q.tl[c.id]=n end
return n
end
local gS=zCc(7175);
local function jE(c)return a.Civic and a.Civic.scales and a.Civic.scales(c)end
local hr=zCc(3357);
local nq={mine='m',sawmill='w',fishery='f'}function bj.dry(c,z)local K=nq[z];return K and hr(c,K)<=0 end
bj.left=zCc(5202);
local Er=y.build
y.build=zCc(3874);
local ci=zCc(7176);
local EY=zCc(7177);
local H6=zCc(7178);
bj.outbreak=zCc(7179);
function bj.sick(c)local n=a.st.tl and a.st.tl[c.id];return n and n.sick and n.sk or nil end
local function H5(c,n,b)if not n.sick then return end
n.sick=n.sick-1
if n.sick<=0 then n.sick=nil;return end
if b and b.town==c.id and not b.ill and not b.dead and not b.jail and a.rnd(100)<=W(16-b.health//10,3,14)then
b.ill={sev=2,days=0,len=10}a.news({'1+v','1+v'},c.id,c3:get('sick')[n.sk][1])
if a.Body then a.Body.stop=a.T(c3:get('sick')[n.sk][1])end
end
end
function bj.tax(c)local Y=a.st.civ and a.st.civ.of
if Y and Y.c==c.id and Y.tax then return Y.tax end
return c.tax or 10
end
function y.pull(c)return W(100-(bj.tax(c)-10)*8,40,140)end
function bj.lean(c)
local t=a.Civic and a.Civic.econ and a.Civic.econ(c)return t==4 and 2 or t==3 and 1 or 0
end
local Iv=zCc(7180);
local EK=zCc(2566);
local pA=zCc(7181);
local function kh(o)return o.prod+o.trade==0 end
local function Fv(c,n)local o=y.scan(c)if not n.gone and kh(o)and o.res<=3 and#c.plots>0 and(o.shut+o.ruins)>0 then
n.gone,n.razed=a.year(),nil
local i,e=bh(a.st.seed,c.id,8811)%6+1,bh(a.st.seed,c.id,8812)%6+1
n.who=o.res>0 and(i==e and tostring(i)or i..','..e)or(bh(a.st.seed,c.id,8813)%2==0 and'5'or nil)gS(c3:get('gone'),c,y.pair(c))if ci(c)then a.Echo.push('tl_empty',{})end
elseif n.gone and not(kh(o)and o.res<=3)then
n.gone,n.who,n.razed=nil,nil,nil
gS(c3:get('back'),c,y.pair(c))end
end
function bj.gone(c)local n=a.st and a.st.tl and a.st.tl[c.id];return n and n.gone end
local F5=y.leave
y.leave=zCc(3875);
local Fw=zCc(7182);
local iE,tQ={},nil
local function yE()iE,tQ={},nil end
a.on('begin',yE);a.on('clear',yE)
function bj.capital(c)if tQ~=a.st then iE,tQ={},a.st end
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
local bK,al,o1,qW=y.pop(c),nil,0,false
for B,bF in ipairs(J.roadsOf(c.id))do
local D=a.st.towns[bF[1]==c.id and bF[2]or bF[1]]local cD=y.pop(D)if cD>bK and(not al or cD*100//(bF[3]+20)>y.pop(al)*100//(o1+20))then al,o1,qW=D,bF[3],bF[4]==1 end
end
local db
if not al then
db=#J.roadsOf(c.id)==0 and 40 or(y.rail(c)or c.cap)and 100 or 94
elseif qW then db=96
else
db=W(92-o1//4+(a.year()>=1928 and 4 or 0),50,92)local hl=a.month()if hl==3 or hl==4 then db=db-15 end
end
n.mm,n.mr,n.mk,n.mkm,n.mrl=A,db,al and al.id or nil,o1,qW
return db,al,o1,qW
end
local kE,qx={},nil zZz.kE0=kE;
a.on('begin',function()zZz.kE0,qx={},nil end);a.on('clear',function()zZz.kE0,qx={},nil end)local function wn(z)local q=a.st
if qx~=q then zZz.kE0,qx={},q end
local b=q and q.hero
local Y=q and q.civ and q.civ.of
return b and(b.town==z or Y and Y.c==z)end
local vr=a.pay
function a.pay(aO,ar,N,aP)vr(aO,ar,N,aP)if not a.st then return end
for dP=1,2 do
local i=dP==1 and aO or ar
if type(i)=='table'and i[2]=='gov'and wn(i[1])then
local n=zZz.kE0[i[1]]if not n then n={};zZz.kE0[i[1]]=n end
do
local mL=n.lg
if not mL then mL={};n.lg=mL end
local K=(dP==1 and'-'or'+')..aP
local o=(mL[K..'_c']or 0)+N
mL[K]=(mL[K]or 0)+o//100
mL[K..'_c']=o%100
end
end
end
end
local IY=y.week
function y.week(c,dQ)if not dQ then
if wn(c.id)then local n=zZz.kE0[c.id]or{};zZz.kE0[c.id]=n;n.lw,n.lg=n.lg,{}else zZz.kE0[c.id]=nil end
end
return IY(c,dQ)end
local DU=a.data(1348,0,14,"|project:01|tax:02|wages:03|upkeep:04|state:05|subsidy:06|remit:07|services:08|land:09|fine:0A|build:0B|repair:0C|loan:0D|rules:0E")
bj.ledger=zCc(3391);
a.on('week',function()local q=a.st
if not q or not q.towns then return end
local b=q.hero
for B,c in ipairs(q.towns)do
local n=ac(c)H5(c,n,b)
Fv(c,n)end
local c=q.towns[b and b.town or 0]if c then EK(c,b)end
end)a.on('year',zCc(7183))local function Bd(c)local A=a.month()local og=a.winter()and 125 or(A>=8 and A<=10)and 85 or 100
local n=a.st.tl and a.st.tl[c.id]if n and n.sick then og=og+20 end
return og
end
for B,z in ipairs{'buy_food','meal'}do
local i=X.by[z]if i then
local aL=i.cost
i.cost=function(c,j)local o=type(aL)=='function'and aL(c,j)or aL;return o*Bd(c or E.town())//100 end
end
end
local ua=zCc(5203);
local nM=zCc(7184);
local function aI(z,aa,eK)eK.id,eK.cat,eK.name=z,'ruin',aa
eK.mins,eK.cost,eK.tire=eK.mins or 0,0,eK.tire or 0
eK.from,eK.to=eK.from or 0,eK.to or a.DAY+1
X.by[z]=eK
return eK
end
local cb=zCc(7185);
aI('ruin_look',{'1-C','1-C'},{mins=120,tire=15,from=60,to=780,
test=zCc(5387),run=zCc(7186)})aI('ruin_sleep',{'1-F','1-F'},{
test=zCc(5388),run=zCc(7187)})aI('ruin_folk',{'1-H','1-H'},{mins=90,from=180,to=780,
test=zCc(7188),run=zCc(7189)})
local mW=zCc(5389);
local cf=zCc(3392);
local kS=s.screens.city
s.screens.city=zCc(3393)
s.spotMore[#s.spotMore+1]=zCc(5204)
local nu=a.data(1362,0,8,"|why:01|w:02|s:03|c:04|h:05|f:06|t:07|n:08")local pL=zCc(3876);
local zT=zCc(3121);
a.on('begin',zT)s.journalTabs=s.journalTabs or{}s.journalTabs[#s.journalTabs+1]={{'1-u','1-u'},zCc(3122)}
Sim.coldEnv[2599]=function()return M,P,a,c3,jE end
Sim.coldEnv[3111]=function()return J,a,bh,c3,nu,pL,y,zT end
Sim.coldEnv[3367]=function()return Bd,DU,E,X,a,ac,bh,bj,c3,cf,d,kS,mW,nq,wn,y,zZz end
Sim.coldEnv[3879]=function()return Er,F5,J,a,ag,bj,kh,nq,pA,y end
Sim.coldEnv[5159]=function()return P,X,a,bj,c3,d,hr,mW,nq,ua,y end
Sim.coldEnv[5415]=function()return X,a,d,s,ua end
Sim.coldEnv[7207]=function()return E,EY,Fw,H6,Iv,J,M,P,W,a,ac,ag,bh,bj,c3,cb,ci,d,gS,hr,jE,nM,y end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,s,E,y,J,aj=a.L,a.U,a.Hero,a.Town,a.W,a.Scene
local G,ah,W,P,M,ai=a.T,a.F,a.clamp,math.max,math.min,a.rnd
local R=a.Story and a.Story.RATE or 40
local at=s.screens
local function S()return a.st.hero end
local function dX(k)return ai(100)<=k end
local p=E.q
local ak=a.data(1370,0,30,"|rank:01|part:02|med:03|ends:04|maim:05|kind:06|foe:07|style:08|inst:09|songk:0A|names:0B|ta:0C|tb:0D|hall:0E|good:0F|bad:0G|maimed:0H|pension_first:0I|army_call:0J|draft:0K|patrol:0L|ring_fix:0M|bd_fight:0N|bd_fan:0O|bd_crit:0P|bd_lost:0Q|bd_radio:0R|bd_twin:0S|bd_offer:0T|bd_yard:0U")local function da()local q=a.st
local A=q.mil
if not A then A={dr=0,rw=0,rl=0,rr={0,0,0},rlast=-9,rch={},rwon=0};q.mil=A end
return A
end
local function lN()local q=a.st
local A=q and q.mil
local x=A and A.f
return x and x.war and q.hero and not q.hero.dead and x or nil
end
local function bg(z,k)a.Self.fame(z,k)end
local cS=zCc(7190);
local b2=zCc(7191);
local eq=zCc(7192);
local fw=zCc(7193);
local iH=zCc(7194);
local nK=zCc(4660);
local iq=zCc(7195);
local fR=zCc(7196);
local a8=zCc(4661);
local function vn(u,h,m,i,e)local o=i*2//3
u:polyline({h-i,m,h-o,m-e,h+o,m-e,h+i,m,h+o,m+e,h-o,m+e,h-i,m})end
local oY=zCc(7197);
local pI=zCc(7198);
local aq=zCc(7199);
local kF={}a.Maim=kF
local dg=a.BodyParts
local aK={arm={'arms',2},leg={'legs',2},lame={'legs',1},blind={'eyes',3},deaf={'ears',2}}
local B_=zCc(7200);
local cy=zCc(5390);
kF.has=cy
function kF.any()return dg.marked(S())end
kF.unfit=zCc(5664);
local aQ
kF.give=zCc(7201);
local jq=zCc(7202);
local vl=E.unfit
function E.unfit(bS,c,bw)return kF.unfit(bS)or vl(bS,c,bw)end
E.CAUSE.war={'23A','23A'}local D4=zCc(7203);
local tj={420,560,900,1400,1900}local function gW(n)return ak:get('rank')[n]end
local function kx()
local q,A=a.st,da()local ba=a.Press and a.Press.active('war',q.hero.town)if not ba then return end
local r=A.w
if not r or r.at~=ba.at or r.d0~=ba.left+q.day//7 then
local gC=q.nn or 1
local i=J.natOf(q.towns[ba.at]or E.town())r={at=ba.at,d0=ba.left+q.day//7,a=i,b=gC>1 and(i+a.hash(q.seed,ba.at,q.day,89)%(gC-1))%gC+1 or 0,tilt=0}
A.w=r
end
return r
end
local function tB(bn)local r=kx()return r and(r.b==0 or r.a==bn or r.b==bn)and r or nil
end
local ul=zCc(7204);
local function hL()da().f=nil;S().army=nil end
local hc=zCc(7205);
local Fq=zCc(7206);
local Eg=zCc(7207);
local ae=zCc(7208);
local ER=zCc(7209);
local E4=zCc(7210);
local II=zCc(7211);
at.front=zCc(3841)
local rX=s.go
function s.go(aa,cK)if lN()and aa~='front'and aa~='scene'and aa~='menu'and not s.bare[aa]then
local as=s.stack[#s.stack]
if as and as[1]=='front'then return end
aa,cK='front',nil
end
return rX(aa,cK)end
local GN=a.Day.live
function a.Day.live(k,kt)local x=lN()if not x then
GN(k,kt)if lN()then s.home('front')end
return
end
local q,b=a.st,a.st.hero
local EM=q.day
for B=1,k do
if q.day>=x.at or x.over or b.dead then break end
b.food,b.ill=100,nil
if b.health<45 then b.health=45 end
E.night('ward')end
if b.dead then a.forget();s.home('dead');return end
a.save()a.note(ah(d(-8459),q.day-EM))
end
local qH={{'sport dance',70,100,5,5,7},{'sport dance drink',50,80,8,5,3},{'drink',130,300,6,5,5}}local zf=zCc(4662);
local AJ=zCc(4663);
local A2=zCc(4664);
local HC=zCc(4665);
local yR=zCc(7212);
local yY={}at.ring=zCc(4666)
local cj,bI,gs=1,nil,nil zZz.cj0=cj;zZz.bI1=bI;zZz.gs2=gs;
local function lC()return a.st.band end
local mK=zCc(7213);
local b6=zCc(7214);
local AQ=zCc(7215);
local b0=zCc(7216);
local al=zCc(7217);
local FC=zCc(7218);
local yp=zCc(7219);
local He=zCc(7220);
local vu=zCc(7221);
local Hv=zCc(7222);
local q8=zCc(7223);
local Hu=zCc(7224);
local on=zCc(7225);
local oh=zCc(7226);
local a3=zCc(7227);
local cn=zCc(3142);
local Io=zCc(7228);
at.band=zCc(3329)
local wC={'bd_fight:g','bd_fan','bd_crit','bd_lost','bd_radio:r','bd_twin:b','bd_offer:gb','bd_yard'}local bb=zCc(7229);
local aJ=zCc(7230);
local Dz={go=function()return ul(true)end,quit=function()hL();da().mil=nil end,
hide=zCc(7231),run=zCc(7232),
fixtake=zCc(7233),fixno=function()return not dX(33-p(6)*5)end,fixwin=zCc(7234),radio=zCc(7235),letgo=zCc(7236),}local D7=zCc(7237);
local function f7(j)return{function(i)return aJ(bb(i).o[j][1],i)end,function(i)return D7(i,j)end,can=function(i)
local D=bb(i).o[j]if D[2]and D[2].cash and S().cash<-D[2].cash*R then return d(-226)end
if D.sp=='run'and(a.st.nn or 1)<2 then return d(-8574)end
end}end
local mg={f7(1),f7(2),f7(3)}local function eK(z,k)aj.def(z,{t=function(i)return G(bb(i).t)end,x=function(i)return aJ(bb(i).x,i)end,o={table.unpack(mg,1,k)}})end
eK('draft',3);eK('army1',1);eK('army2',2);eK('army3',3)
aQ=zCc(7238)
local IZ=zCc(7239);
a.on('week',zCc(2567))a.on('begin',zCc(3877))s.dealsMore[#s.dealsMore+1]={{'23m','23m'},'front',function()return a.st.mil and a.st.mil.f~=nil end}
s.dealsMore[#s.dealsMore+1]={{'24W','24W'},'ring'}s.dealsMore[#s.dealsMore+1]={{'1Ih','1Ih'},'band'}s.spotMore[#s.spotMore+1]=zCc(5205)
a.Army={front=lN,war=tB}
Sim.coldEnv[2600]=function()return E,IZ,J,M,P,R,a,aQ,ai,aj,b2,cS,cy,da,fw,hL,iH,kF,kx,tB,tj,y end
Sim.coldEnv[3112]=function()return a,lC,s,vn end
Sim.coldEnv[3368]=function()return AQ,E,FC,G,He,Hu,Hv,Io,J,P,R,S,a,a3,ah,ak,b0,cS,cn,d,lC,nK,oh,on,pI,q8,s,vu,y,yp,zZz end
Sim.coldEnv[3880]=function()return E,E4,ER,Eg,G,II,S,a,ae,ah,ak,d,da,fR,gW,iq,nK,p,s,tj,y,zZz end
Sim.coldEnv[4648]=function()return A2,AJ,E,G,HC,M,P,R,S,a,a8,ak,d,da,dg,nK,p,qH,s,y,yR,yY,zf end
Sim.coldEnv[5160]=function()return AQ,D4,G,J,S,a,ak,cy,d,da,dg,lC,s,tB,tj,ul,y,zZz end
Sim.coldEnv[5416]=function()return S,aK,dg end
Sim.coldEnv[5672]=function()return S,dg end
Sim.coldEnv[7208]=function()return A2,AJ,B_,Dz,E,Fq,G,J,M,P,R,S,W,a,a3,aJ,aK,aQ,ah,ai,aj,ak,al,aq,b0,b2,b6,bb,bg,cS,cy,d,dX,da,dg,eq,fR,fw,gW,hL,hc,iH,iq,jq,kF,kx,lC,lN,mK,nK,oY,p,pI,qH,s,ul,vn,wC,y,yp,zf end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,y,E,s,X=a.L,a.Town,a.Hero,a.U,a.A
local W,P,bh=a.clamp,math.max,a.hash
local aM={}a.Rules=aM
local e2={{'drink',1900,0,1,0,1,-4,-3,-4,0,0,-10},{'smoke',1920,0,1,1,0,-1,-2,-3,0,-10,0},{'dry',1910,1950,1,0,-2,-10,-6,-8,0,0,30},
{'curfew',1900,0,0,0,2,-4,-5,-5,0,0,-40},{'sunday',1900,0,0,0,0,-3,1,2,0,0,0},{'vacc',1900,0,1,0,0,0,-2,-3,200,-50,0},{'lamps',1900,0,0,0,1,1,2,2,300,0,-25},{'meals',1920,0,1,0,0,0,3,3,400,0,0},{'casino',1900,0,0,0,-1,5,-1,-2,-150,0,20},{'vendors',1900,0,0,-1,0,3,1,2,0,0,5},
{'dogs',1900,0,0,1,0,0,0,-1,50,-5,0},{'quiet',1900,0,0,0,0,-2,1,1,0,0,0},}local h2={}for g,t in ipairs(e2)do h2[t[1]]=g end
local c3=a.data(1400,0,12,"|drink:01|smoke:02|dry:03|curfew:04|sunday:05|vacc:06|lamps:07|meals:08|casino:09|vendors:0A|dogs:0B|quiet:0C")local function bz(c,z)return c.rul and c.rul[z]end
local gw=zCc(7240);
function aM.on(c,z)return bz(c,z)~=nil end
function aM.scales(c,v)if not c.rul then return end
for z in pairs(c.rul)do
local t=e2[h2[z]]
if t then v.care,v.clean,v.safe=v.care+t[4],v.clean+t[5],v.safe+t[6]end
end
end
local CB={trade=7,sick=11,crime=12}function aM.pct(c,bT)local k,nN=100,CB[bT]if bT=='trade'and c.projects then k=k+a.Civic.localBonus(c,'econ')end
if not c.rul then return k end
for z in pairs(c.rul)do local t=e2[h2[z]];if t then k=k+t[nN]end end
return P(10,k)end
local B0=a.Towns.trade
a.Towns.trade=function(c)return aM.pct(c,'trade')*(B0 and B0(c)or 100)//100 end
local q1=X.can
function X.can(i,j,h)if i.tag=='drink'and a.st and a.st.hero and bz(E.town(),'dry')then return d(-8644),'other'end
return q1(i,j,h)end
local tN=zCc(7241);
local kY=zCc(7242);
a.on('week',zCc(2568))a.on('year',zCc(7243))local b_=zCc(3394);
s.screens.rules=zCc(4673)
local vk=s.screens.office
s.screens.office=zCc(4402)
local kS=s.screens.city
s.screens.city=zCc(3395)

Sim.coldEnv[2601]=function()return P,a,e2,h2,y end
Sim.coldEnv[3369]=function()return E,a,b_,bz,c3,d,e2,kS end
Sim.coldEnv[4393]=function()return a,d,s,vk end
Sim.coldEnv[4649]=function()return W,a,bz,c3,d,e2,gw,kY,tN,y end
Sim.coldEnv[7209]=function()return a,bh,bz,c3,e2,gw,kY,tN,y end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,J,y,E,X,s,I,bh,W=a.L,a.W,a.Town,a.Hero,a.A,a.U,a.Map,a.hash,a.clamp
local at,M,P=s.screens,math.min,math.max
local R=a.Story and a.Story.RATE or 40
local aM={}a.Road=aM
local gv,cj=nil,1 zZz.gv0=gv;zZz.cj1=cj;
E.CAUSE.road={'27M','27M'}
local G=zCc(5437);
local cF=zCc(7244);
local function aJ(l)a.note(l);return false end
local function bz()local q=a.st
if zZz.gv0 and zZz.gv0.st~=q then zZz.gv0=nil end
local b=q and q.hero
if not b or b.dead then return end
if q.way and(b.jail or b.army)then q.way=nil end
return zZz.gv0 or q.way
end
local fR=zCc(7245);
aM.wheels=zCc(5447);
local ih=aM.wheels
local wi=zCc(7246);
local lo=zCc(7247);
local ma=a.data(1412,18,18,nil)local Df={{'290','290'},{'291','291'},{'292','292'},{'293','293'},{'294','294'}}
local dI=zCc(7248);
local BK=zCc(7249);
local function hM(r)return a.st.roads[r.r]end
local dC=zCc(7250);
local c8=zCc(7251);
local py=zCc(7252);
local bm=zCc(7253);
local Bg=zCc(7254);
local xx={per=0,add=0,fare=0,tire=0}local qN=zCc(7255);
local pC=zCc(7256);
local iz={{'297','297'},{'21T','21T'},{'298','298'},{'21N','21N'},{'299','299'}}local to,wA,CN={100,110,115,130,120},{0,4,6,8,11},{140,230,270,290,380}
local hx=zCc(7257);
local D3=zCc(7258);
local dY=zCc(7259);
local gL=zCc(7260);
local kv=zCc(7261);
aM.start=zCc(7262);
local B3=zCc(7263);
aM.stop=zCc(7264);
aM.go=zCc(7265);
local Bq=zCc(7266);
local qU=zCc(7267);
aM.answer=zCc(7268);
aM.rest=zCc(7425);
aM.night=zCc(7426);
aM.service=zCc(7427);
aM.onward=zCc(7428);
local qG={} zZz.qG2=qG;a.on('begin',function()zZz.qG2={}end);a.on('clear',function()zZz.qG2,zZz.gv0={},nil end)local db=zCc(5438);
local zI=zCc(7429);
local nz={{'bus','depot',{'29s','29s'},'bus',{'29t','29t'}},
{'train','station',{'29u','29u'},'train',{'29v','29v'}},{'ship','port',{'29w','29w'},'sea',{'29x','29x'}},{'air',nil,{'29y','29y'},'plane',{'29z','29z'}}}
local sE=zCc(5439);
aM.ticket=sE
local HV=zCc(7430);
local wb=zCc(7431);
aM.travel=zCc(7432);
aM.buy=zCc(7433);
local hj=zCc(5633);
aM.lift=zCc(7434);
local yS=zCc(7435);
local dx=zCc(7436);
aM.tick=zCc(7437);
local Ik=zCc(7438);
local uv=zCc(7439);
s.heavy.way=zCc(7440)
local hu=zCc(7441);
local r2=zCc(7442);
local cf=zCc(7443);
local Dt={{'2A5','2A5'},{'2A6','2A6'},{'2A7','2A7'},{'2A8','2A8'},
{'2A9','2A9'},{'2AA','2AA'},{'2AB','2AB'},
{'2AC','2AC'},{'2AD','2AD'},{'2AE','2AE'}}
local hR=zCc(7444);
local Fh=zCc(7445);
local hQ=zCc(7446);
at.way=zCc(5638)
at.roadrules=zCc(4667)
at.trip=zCc(5448)
at.tickets=zCc(5440)
local ae=s.home
function s.home(aa,cK)if bz()and not s.bare[aa or'town']then aa,cK='way',nil end
return ae(aa,cK)end
local cP=a.Day.live
function a.Day.live(k,kt)if zZz.gv0 then if zZz.gv0.st==a.st then return dx()end zZz.gv0=nil end
if bz()then return(a.st.way.at and a.Wild or aM).night()end
return cP(k,kt)end
aM.apply,aM.tally,aM.arrive,aM.lookAt,aM.RATE,aM.SKY,aM.SLOW=dI,BK,qN,pC,R,iz,to
a.on('begin',zCc(3878))
Sim.coldEnv[3882]=function()return a,zZz end
Sim.coldEnv[4650]=function()return d end
Sim.coldEnv[5418]=function()return E,G,J,P,R,a,aJ,aM,at,bh,bz,cF,d,db,hj,ih,lo,nz,s,sE,wi,y,zZz end
Sim.coldEnv[5674]=function()return E,J,M,W,a,bh,bz,d,hQ,s,y end
Sim.coldEnv[7210]=function()return B3,BK,Bg,Bq,CN,E,G,I,J,M,P,R,W,X,a,aJ,bh,bm,bz,c8,d,dC,dI,dY,fR,gL,hM,hx,ih,iz,kv,lo,ma,pC,py,qN,qU,s,to,wA,xx,y,zZz end
Sim.coldEnv[7466]=function()return Bq,D3,Df,Dt,E,Fh,G,HV,I,Ik,J,M,P,R,W,X,a,aJ,aM,bm,bz,cF,cf,d,dC,dY,db,dx,hM,hR,hj,hu,hx,ih,kv,lo,ma,nz,pC,py,qN,r2,s,sE,uv,wb,wi,y,yS,zI,zZz end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,J,y,E,s,I,aM,bh=a.L,a.W,a.Town,a.Hero,a.U,a.Map,a.Road,a.hash
local V,at=a.Check,s.screens
local aT={}a.Wild=aT
local function G(f)return a.T(f)end
local function aJ(l)a.note(l);return false end
local bc=zCc(7447);
local nI=zCc(7448);
aT.here=bc
local s1={p=75,a=75,f=90,h=105,H=115,m=150}local nr={p={'2BW','2BW'},a={'2BX','2BX'},f={'0DB','0DB'},h={'0DC','0DC'},H={'0DD','0DD'},m={'0DE','0DE'}}
local hx=zCc(7449);
local an=zCc(7450);
local ja=zCc(7451);
local ee=zCc(7452);
local mN={} zZz.mN0=mN;a.on('clear',function()zZz.mN0={}end)aT.path=zCc(7453);
local nw=a.data(1430,10,10,nil)aT.spot=zCc(7454);
aT.found=zCc(7455);
aT.spotName=zCc(7456);
local ld=zCc(7457);
local hu=zCc(7458);
local Dy={{'2Bs','2Bs'},{'2Bt','2Bt'},{'2Bu','2Bu'},{'2Bv','2Bv'},{'2Bw','2Bw'},{'2Bx','2Bx'}}
local k_=zCc(7459);
local ng=a.data(1440,10,10,nil)local ax=zCc(7460);
aT.acts=zCc(7461);
aT.act=zCc(7462);
local ma=a.data(1450,20,20,nil)local gw=zCc(7463);
aT.pick=zCc(7464);
local zZ=zCc(7465);
aT.answer=zCc(7466);
local cc=zCc(7467);
function aT.far(j)local B,k=cc(j);return k end
aT.start=zCc(7468);
aT.aim=zCc(7469);
aT.back=zCc(7470);
local gL=zCc(7471);
local bM=zCc(7472);
aT.walk=zCc(7473);
aT.stay=zCc(7474);
aT.rest=zCc(7475);
local w6={{'2EY','2EY'},{'2EZ','2EZ'},{'2Ea','2Ea'},
{'2Eb','2Eb'}}aT.night=zCc(7476);
local cf=zCc(7477);
aT.name=zCc(7478);
local hQ=zCc(7479);
local jM=at.way
at.way=zCc(7480)
at.wild=zCc(7481)

Sim.coldEnv[7467]=function()return Dy,E,G,I,J,V,a,aJ,aM,aT,an,ax,bM,bc,bh,cc,cf,d,ee,gL,gw,hQ,hu,hx,jM,ja,k_,ld,ma,nI,ng,nr,nw,s,s1,w6,y,zZ,zZz end
end

end}
