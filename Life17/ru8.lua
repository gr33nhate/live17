local P=L17
do
local d=P.V
local C,R,E,V,aI=P.math.fl,P.math.min,P.math.max,P.math.round,P.math.clamp
local g,aU=d.L,d.roll
local L,aB,ar,T=d.World,d.Civic,d.Items,d.Town
local function _(D)return g(D[1],D[2])end
local function ac()return d.elapsed or 0 end
local function aD(t)return-C(-t)end
local function aj(t)return d.Scene.dice(t)end
local w={gone={},job=nil,dir=nil}d.Works=w
local function dt(m)return d.Politics.mayorCid==m end
local function bo(m)local p=T.own[m];if not p then p={};T.own[m]=p end;return p end
function w.wage(m)return aI(V((aB.meanWeeklyWage(L.Cities()[m])or 30)*0.75),14,50)end
local cw={[1]=24,[2]=44,[3]=36,[4]=18,[9]=6,[10]=14,[11]=16,[12]=22,[15]=46,[16]=22,[17]=28,[18]=14,[21]=18,[22]=22,[23]=18,park=10,homes=34,social=30,church=40,rent=34,home=24,store=10,shop=18,
}w.MAN=cw
function w.razeMan(j)local e=j.t=='obj'and j.k or j.t=='own'and(j.o.k=='m'and(tonumber(j.o.s)or j.o.s)or j.o.k=='lot'and(j.o.bk or j.o.b)or j.o.k)or j.t
if e=='house'then return 8+C((j.c or 5)/2)end
return({wood=3,field=2,ruin=5,free=0,clear=0})[e]or E(4,aD((cw[e]or 16)/2))
end
function w.buildMat(m,aE)return V(aE*w.wage(m)*0.4)end
function w.razeMat(m,aE)return V(aE*w.wage(m)*0.1)end
function w.usual(m,A)return V(A.mw*w.wage(m)*1.25+A.mat)end
function w.plan(m,N,f,S,a9)local j=T.plan(m)[N]
local cu=w.wage(m)local A={cid=m,i=N,a=f,key=S,pay=a9,mw=0,mat=0}if f=='raze'or f=='move'then
local aE=w.razeMan(j)if f=='raze'then A.mw,A.mat=aE,w.razeMat(m,aE)else A.mat=V(aE*cu*1.35);A.rmw=aE end
if j.t=='house'and a9=='city'then A.mat=A.mat+w.comp(m,N)end
end
if f=='build'or f=='move'then
local aE
if a9=='city'then aE=cw[tonumber(S)or S]or 20;A.mat=A.mat+w.buildMat(m,aE)if f=='build'then local p=w.razeMan(j);aE=aE+p;if j.t=='house'then A.mat=A.mat+w.comp(m,N)end end
else
local o=T.buildCost(m,S,T.firmNear(m,N))
aE=E(4,V(o*0.52/cu));A.mat=V(o*0.35)end
A.mw=A.mw+aE
end
if f=='go'then A.mw=E(1,aD(j.o.mw or 1));A.mat=0 end
return A
end
function w.comp(m,N)return V((T.landPrice(m,N)or 60)*0.6)end
local dW={{{'–êPI˚„U¸'},{'–ë ˝'},{'–ê ˚–ê¸'},{'–ë  ¿'},{'˛[Cr»œ]Bˇ¡ X'}},
{{'˝ –õ'},{'–¢eoˇ≈E˚–£Gh¸'},{'˜GSPI–ì'},{'˝ ˚˝¸'},{'–úDNAˆJ'}},{{'–¢≈ ˚–úVS¸'},{'˝ ˚˝¸'},{'˛ ˆ ˛'},{'˙ˇ≈E˚¿G«¸'},{'–òhNVCıE˙»e'}},
}function w.offers(A)local ai,cu,k={},w.wage(A.cid),C(ac()/14)local u=A.cid*1000+A.i
for e=1,3 do
local function p(q,t)return aU(u+e*7,k*5+861+q,t)end
local t=e==1 and 1+p(1,3)or e==2 and 4+p(1,3)or 9+p(1,5)t=R(t,E(e+1,aD(A.mw/(e==3 and 1.2 or 2))))
local dT=E(1,aD(A.mw/t))local et=e==1 and 7+p(2,8)or e==2 and 20+p(2,10)or 38+p(2,17)local bh=V(t*dT*cu*(e==1 and 0.9 or e==3 and 1.15 or 1)*(1+et/100)+A.mat)ai[e]={name=dW[e][p(3,5)],n=t,weeks=dT,price=bh,first=aD(bh*0.4),k=e,
late=e==1 and 48+p(4,17)or e==2 and 22+p(4,13)or 5+p(4,8),scam=e==1 and 1+p(5,2)or e==2 and 1 or 0,early=e==1 and 0 or e==2 and 8+p(6,7)or 32+p(6,16)}end
return ai
end
local function bp(j,m)if j.py=='c'then local M,eK=d.Politics.ensureCityGov(m);return eK end
local i=w.firm(j.f)
return d.person.cash+(i and E(0,i.cash)or 0)end
local function a9(j,m,t)if j.py=='c'then d.Politics.treasury[m]=d.Politics.treasury[m]-t
else local i=w.firm(j.f);if i then d.Biz.payFrom(i,t)else d.person.cash=d.person.cash-t end end
end
function w.firm(aL)for t,i in ipairs(d.Biz and d.Biz.firms or{})do if i.id==aL then return i,t end end end
function w.away(i)local t=0
for M,j in pairs(T.own[i.cid]or{})do if j.w and j.cw and j.cw.f==i.id then t=t+j.cw.n end end
if i.b and i.b.cw then t=t+i.b.cw.n end
return R(t,i.workers or 0)end
function w.hands(m)local bB,aS
for M,i in ipairs(d.Biz and d.Biz.firms or{})do
if i.cid==m and not i.illegal and i.cond>0 then local t=(i.workers or 0)-w.away(i);if t>(aS or 0)then bB,aS=i,t end end
end
return bB,aS or 0
end
local c9=0.75
function w.crewWeeks(aE,t)return E(1,aD(aE/(t*c9)))end
function w.crew(m,N,y)local j=bo(m)[N]
if not j or not j.cw then return false end
local i=w.firm(j.cw.f)if not i or y>0 and(i.workers or 0)-w.away(i)<1 then return false,g('˜[X… J U.')end
if j.cw.n+y<0 then return false end
return P.tx(function()j.cw.n=j.cw.n+y;if j.cw.n>0 then j.w=w.crewWeeks(j.mw,j.cw.n)end;return true end)
end
function w.gains(m,e)local t=0
for M,j in pairs(T.own[m]or{})do if j.k=='m'and not j.w and j.s==tostring(e)then t=t+1 end end
local c=L.Cities()[m].services[e]return t,t*(c and not c.built and E(1,V(c.count/5))or 1)end
function w.loss(m,e)local r=L.Cities()[m]
local c=r.services and r.services[e]local aZ,bm,cP=0,w.gains(m,e)for S,D in pairs(w.gone[m]or{})do if D and tonumber(S:match('^(%d+):'))==e then aZ=aZ+1 end end
local aH=c and not c.built and(aZ>0 and T.plan(m).shown[e]or R(5,c.count))or 0
return aZ>0 and aI((aZ-bm)/E(1,aH),0,1)or 0,aZ,bm,aH,cP
end
function w.lacks(m,e)return w.loss(m,e)>=1 end
local c1={[1]={12,1.5},[2]={8,0.5},[3]={16,2.5},[4]={8,1},[9]={5,0},[10]={5,0.5},[11]={7,1},[12]={5,0.3},[15]={14,3},[16]={16,3},[17]={12,2},[18]={8,1.5},[22]={8,1},[23]={8,0.7}}
function w.anger(m,N,ea)local j=T.plan(m)[N]local r=L.Cities()[m]local e=j.t=='obj'and j.k or j.t=='own'and j.o.k=='m'and(tonumber(j.o.s)or j.o.s)or j.t
if j.t=='house'then return 3+C((j.c or 5)*0.7)end
if e=='park'or e=='sq'then return 5+(r.class or 1)elseif e=='church'then return 14 elseif e=='homes'or e=='flat'or e=='social'then return 9 end
local f=c1[e]if not f then return j.t=='obj'and aB.private(e)and 10 or 0 end
if j.t=='obj'and not j.open then return 1 end
local M,aZ,bm,aH=w.loss(m,e)local bI=aH-aZ+bm-1
if j.t=='own'and aH==0 then bI=bm-1 end
local t=bI>=E(1,aH)and 1 or bI>=1 and E(2,V(f[1]/(bI+1)))or f[1]
return ea and E(1,V(t*0.6))or t
end
function w.mood(m)local t=0
for e,f in pairs(c1)do local u=w.loss(m,e);if u>0 then t=t-f[2]*u end end
return t
end
function w.social(m,N)local y=L.Cities()[m].d
local dB=E(1,y.pop)return 2+V(y.poor/dB*22),V((y.rich+y.middle*0.25)/dB*(N<=36 and 26 or 12))
end
function w.can(m,N,f)local j=T.plan(m)[N]if not dt(m)then return false end
if j.t=='obj'then
if aB.private(j.k)then if d.Power.dirty()and f~='close'and f~='move'then return true end;return false,g('–≠√·DVCŒH–ìË Á=DBjœU.')end
if j.k>=5 and j.k<=8 or j.k==14 then return false,g('˜Ÿ˘BB—çËG]ÌYKDJ=FAjdË.')end
return true
end
if f=='raze'and j.t=='house'then
local M,M,cz=d.Politics.ensureCityGov(m)
if(j.c or 5)>2 and cz<50 then return false,g('˜‘j’D VÊ«WC@¡FLÏX÷«OCOC50%.')end
return true
end
if j.t=='own'then return j.o.k=='m'and not j.o.w end
return f=='raze'and(j.t=='park'or j.t=='church'or j.t=='ruin'or j.t=='wood'or j.t=='field')
end
local function b3(j)return j.t=='obj'and j.k..':'..j.u or(j.t=='park'or j.t=='church')and j.t..':1'or nil end
local function b9(m,S,D)w.gone[m]=w.gone[m]or{};w.gone[m][S]=D;if not next(w.gone[m])then w.gone[m]=nil end end
function w.drop(m,j)local e=b3(j);if e then b9(m,e,'x')end end
function w.close(m,N)local X,ah=w.can(m,N,'close');if not X then return false,ah end
local j=T.plan(m)[N]if j.t~='obj'then return false end
local S=b3(j)local bW=(w.gone[m]or{})[S]if not bW and not j.open then return false,g('–óÕIBŸwp›Z*jQ‘=.')end
if bW and T.grade(m,j.k,j.u)<=1 then return false,g('–ó’OCJM@H–¢ÚIZEV.')end
local t=w.anger(m,N,true)return P.tx(function()if bW then b9(m,S,nil);d.Politics.changeApproval(m,2)else b9(m,S,ac());d.Politics.changeApproval(m,-t)end
aB.refresh();T.touch()d.log(g('–ú—ç'),aB.placeName(j.k)..(bW and g('*VAi›Z.')or g('*p›ZFX÷«OC-')..t..'%.'))return true
end)end
function w.start(A,Z)local m,N=A.cid,A.i
local j=T.plan(m)[N]local p
local o=bo(m)[N]local aJ=A.pay=='city'local i=not aJ and(A.key=='shop'or A.key=='store')and T.firmNear(m,N)or nil
local bQ=0
if A.a=='raze'then
if aJ then local X,ah=w.can(m,N,'raze');if not X then return false,ah end;bQ=(j.t=='ruin'or j.t=='wood'or j.t=='field')and 0 or w.anger(m,N)end
p={k='raze',to=aJ and'clear'or'lot',c=o and o.c or nil,b=o and o.b or nil,bk=o and o.bk or nil}elseif A.a=='build'then
if aJ then p={k='m',s=A.key};if j.t=='house'then bQ=w.anger(m,N)end else p={k=A.key,f=i and i.id or nil,c=(o and o.c or 0)+w.usual(m,A)}end
elseif A.a=='move'then
local X,ah=w.can(m,N,'move');if not X then return false,ah end
local H=T.site(m)if not H then return false,g('˜[XV^BtdËCjDM.')end
p={k='m',s=A.key,mv=N,rw=A.rmw}
N=H
else p=o end
if not p then return false end
local eA=aJ and'c'or nil
local bc={py=p.py or eA,f=p.f or i and i.id}local aX=Z.crew and A.mat or Z.first
if bp(bc,m)<aX then return false,(bc.py=='c'and g('ˆ  ')..d.dollars(bp(bc,m))..g('FÃ◊')or g('¯ '))..d.dollars(aX)..'.'end
local cH
if Z.crew then
local aS
cH,aS=w.hands(m)if aJ or not cH or Z.crew>aS then return false,g('˜[X… J U.')end
end
return P.tx(function()a9(bc,m,aX)p.py=bc.py
p.mw=A.mw;p.st=nil
if Z.crew then p.cw={f=cH.id,n=Z.crew};p.ct=nil;p.w=w.crewWeeks(A.mw,Z.crew)
else
local b7=Z.price-Z.first
p.cw=nil;p.w=Z.weeks
p.ct={n=_(Z.name),p=Z.n,r=b7,q=aD(b7/Z.weeks),d=Z.late,s=Z.scam,e=Z.early,t=Z.weeks}end
if A.a=='raze'then
local S=b3(j)if S then b9(m,S,'x')end
if not aJ and j.t=='own'then
local q=j.o
if q.k=='home'then local n=w.homeAt(m,N);if n then ar.removeProp(m,n)end
elseif q.k=='shop'then local O=w.firm(q.f);if O then d.Plant.rooms(O);O.ext=E(0,(O.ext or 1)-1);d.Plant.shrink(O);p.b=nil end end
end
end
bo(m)[N]=p
if bQ>0 then d.Politics.changeApproval(m,-bQ)end
if aJ and j.t=='obj'and aB.private(j.k)then d.Mayor.susp=R(100,d.Mayor.susp+14)end
T.touch();aB.refresh()local c0=p.k=='raze'and g('')or p.mv and g('ÚV*')..d.lower(T.ownName(p))or T.ownName(p)d.log(aJ and g('–ú—ç')or g('˜'),g('¯: ')..c0..', '..(p.ct and p.ct.n or g(' '))..g('F=Œ*')..p.w..(bQ>0 and g('H˙+«OC-')..bQ..'%'or'')..'.')
T.sel=N;T.d=C((N-1)/36)+1
return true
end)end
function w.homeAt(m,N)local aS,t={},0
for M,n in ipairs(ar.props(m))do if n.at==N then return n elseif not(n.at and bo(m)[n.at]and bo(m)[n.at].k=='home')then aS[#aS+1]=n end end
for H=1,N do local a=bo(m)[H];if a and a.k=='home'and not a.w then local bG;for M,n in ipairs(ar.props(m))do if n.at==H then bG=true end end;if not bG then t=t+1 end end end
return aS[t]end
function w.tick(m,j,aY)if not j.mw then j.w=j.w-1;return j.w<=0 end
local dU=j.k=='raze'and g('˜')or T.ownName(j)local function cp(u,eF)d.log(g('˜'),dU..': '..u);if eF and aY and not aY.stopReason then aY.stopReason=dU..': '..u end end
if j.cw then
local i=w.firm(j.cw.f)local t=i and R(j.cw.n,i.workers or 0)or 0
j.cw.n=t
if t<=0 then return false end
j.mw=E(0,j.mw-t*c9)if j.mw<=0 then return true end
j.w=w.crewWeeks(j.mw,t)return false
end
local o=j.ct
if not o then return false end
if not o.g then
o.g=1
if aj(1000)<=o.s*10 then
cp(o.n..g(' ƒ‹B≈CreÒH–òˇSCz.'),true)j.ct,j.st=nil,1
return false
end
end
local ck=R(o.q,o.r)if ck>0 then
if bp(j,m)<ck then
if not o.w then o.w=1;cp(g('QÊ=ÛFJiAÓS.'),true)end
return false
end
o.w=nil;a9(j,m,ck);o.r=o.r-ck
end
j.mw=E(0,j.mw-o.p)if j.mw>0 then
if not o.l and j.mw<=o.p and aj(100)<=o.e then
if o.r>0 then a9(j,m,R(o.r,E(0,bp(j,m))))end
cp(o.n..g('*pW@B&=Œı JCGT.'))
return true
end
j.w=E(1,aD(j.mw/o.p))return false
end
if not o.l and aj(100)<=o.d then
o.l=1
local t=aj(E(1,aD(o.t/2)))j.mw=t*o.p;j.w=t
cp(o.n..g(' jPH–ïˇ¡ =Œ*')..t..'.',true)return false
end
return true
end
function w.cleared(m,N,j)
if j.b=='wood'and j.to=='lot'then d.person.cash=d.person.cash+6 end
bo(m)[N]=j.to=='clear'and{k='clear'}or{k='lot',c=j.c}end
function w.moved(m,j)local N=j.mv
local co=T.plan(m)[N]local S=co and b3(co)if S then b9(m,S,'x')end
local t=E(4,R(8,j.rw or 8))
bo(m)[N]={k='raze',to='clear',py='c',mw=j.rw or 8,w=aD((j.rw or 8)/t),ct={n=g('–¢CCDGSP'),p=t,r=0,q=0,d=20,s=0,e=0,g=1,t=2}}j.mv,j.rw=nil,nil
end
local function d9(r,y)local m=r.id
if r.ghost or not m then return end
local a3,bK,a4=0,0,0
local bu={}for S,D in pairs(w.gone[m]or{})do local e=tonumber(S:match('^(%d+):'));if e then if not aB.private(e)then bu[e]=true end elseif S=='park:1'and D then a4=a4-1 end end
for M,j in pairs(T.own[m]or{})do
if j.k=='m'and not j.w then
local e=tonumber(j.s)
if e and not aB.private(e)then bu[e]=true elseif j.s=='park'then a4=a4+1 end
end
end
for e in pairs(bu)do
local bj,aZ,bm,aH,cP=w.loss(m,e)if bm>0 and not r.services[e]then aB.newService(r,e)end
local c=r.services[e]if c then
if c.built then aB.setOpen(r,e,bm)else aB.setOpen(r,e,(aZ>=aH and 0 or aD(c.open*(1-aZ/aH)))+cP)end
end
local bg=E(0,bm-aZ)if e==3 then a3=a3+bg*(aH==0 and 3 or 1)-bj*4 elseif e==22 then a3=a3+bg-bj
elseif e==4 or e==11 then bK=bK+bg-bj*(e==4 and 3 or 2)elseif e==15 then a3=a3-bj;bK=bK-bj*2
elseif e==16 then a4=a4+bg-bj*3;a3=a3-bj
elseif e==17 or e==18 then a4=a4+bg-bj*(e==17 and 4 or 3)end
end
for S,cE in pairs(T.fix[m]or{})do
if ac()-cE<360 then
local e=tonumber(S:match('^%d+'))if e==3 or e==22 then a3=a3+0.5 elseif e==4 or e==11 then bK=bK+0.5 elseif e>=15 and e<=18 then a4=a4+0.5 end
end
end
if next(bu)then T.touch()end
local function cy(i,t)if t~=0 then y[i]=aI((y[i]or 5)+C(R(3,t)+0.5),0,10)end end
cy('care',a3);cy('safe',bK);cy('clean',a4)end
function w.tender(A)w.job=A;d.err=nil;d.screen='tender'end
local function dP(A)
if A.a=='sec'then return g('¿oDGT')end
local j=T.plan(A.cid)[A.i]if A.a=='build'then return g('⁄DGS*')..(A.pay=='city'and _(T.MKEY[A.key][2])or({shop=g('˘'),store=g(''),home=g(''),rent=g('+X…^+')})[A.key]or d.Block.label(A.key))end
if A.a=='move'then return g('¿N=D*')..T.nameOf(A.cid,A.i)end
if A.a=='go'then return g('˛DGÊYQ')end
if j.t=='own'and j.o.k=='lot'and j.o.b and j.o.b~='wood'then return(j.o.b=='house'and g('˜: ')or g('„DS*'))..d.lower(_(T.LAND[j.o.b]))end
return(j.t=='own'and j.o.b=='wood'or j.t=='wood')and g('ˆzÊGˇ')or g('˜: ')..T.nameOf(A.cid,A.i)end
local function eh()local A=w.job
if not A then d.screen='town';return end
local m=A.cid
local aJ=A.pay=='city'
local dF=bo(m)[A.i]local eu=bp({py=aJ and'c'or nil,f=A.fid or dF and dF.f or(A.key=='shop'or A.key=='store')and(T.firmNear(m,A.i)or{}).id or nil},m)d.header(dP(A),(aJ and g('tTj')or g('  '))..d.dollars(eu)..g(' sJ^L·‘')..d.dollars(w.wage(m))..g('/'))
local function bn(Z)if A.a=='sec'then
local X,ah=d.Plant.begin(A,Z)if X then w.job=nil;d.screen='plant'else d.err=ah or g('˜ .')end
return
end
local X,ah=w.start(A,Z)if X then w.job=nil;d.screen='town';T.cid=m;T.mode=nil else d.err=ah or g('˜ .')end
end
local b=74
local b8=(A.a=='raze'or A.a=='build'and T.plan(m)[A.i].t=='house')and aJ and w.anger(m,A.i)or 0
local W=(T.plan(m)[A.i]or{}).t
if W=='ruin'or W=='wood'or W=='field'then b8=0 end
for M,i in ipairs(w.offers(A))do
d.card(8,b,464,130)d.bold(18,b+7,_(i.name),440,20)d.text(18,b+35,g('ı ')..i.n..g(' s=ŒI')..i.weeks..g(' ¬∑RÙÁ')..d.dollars(i.price),440,19)d.text(18,b+61,g('œKQÃ*')..i.late..'%'..(i.early>0 and i.weeks>1 and g(' sJCGT*')..i.early..'%'or''),440,17)
d.text(18,b+85,i.scam>0 and g('œK∆D')or g('jLX@'),270,17)d.text(18,b+106,i.scam>0 and g('reÒ*')..i.scam..'%'or g(' '),270,17)d.btn(266,b+82,198,42,g('–ê ')..d.dollars(i.first),function()
d.confirm(dP(A)..'?',_(i.name)..g(':  ')..d.dollars(i.first)..g(' Ù·FDMVC')..d.dollars(i.price-i.first)..g(' ·DBTı =Œı.')..(b8>0 and g(' ˙+«OC-')..b8..'%.'or''),function()bn(i)end,g('¯'))
end)b=b+136
end
if not aJ then
local i,aS=w.hands(m)d.bold(16,b+4,g('˜ '),448,19)if i then
d.text(16,b+30,i.name..g('*[X◊')..aS..g(' sQNMf')..d.dollars(A.mat),448,17)
local a=8
for M,t in ipairs({1,3,6})do
if t==1 or t<=aS then
d.btn(a,b+54,150,50,t..g(' . ¬∑ ')..w.crewWeeks(A.mw,t)..g(' '),function()bn({crew=t})end)a=a+157
end
end
d.wrap(g('–ñMeC¡KTw÷VF◊t˘q&—çBzB‰=KhH–õı^LZ]œ◊+Ê@BÔÃ.'),b+112,444,20,3)
else d.wrap(g('˛~—çZÁÃ◊[¡ ŒEt—çZ]dËCB[X…CJ.'),b+30,444,21,2)end
else
d.wrap((b8>0 and g('–ìGj=+[…*X÷«OC-')..b8..'%. 'or'')
..(A.a=='move'and g('˜YMALDGKV[FLZ]CCıB=K‰GH–ìË OÛÁjLNU.')or A.key=='social'and(function()local f,k=w.social(m,A.i);return g('˝  ,   +')..f..g('%FÒÓﬂP…CÒuBiOK-')..k..'%.'end)()
or g('¯“ LWtœ◊ÀTCC=ŒH–ïBtTjj‘=FJiA‰U.')),b+6,444,22,5)end
d.bottom(d.go(A.a=='sec'and'plant'or'town'))
end
local function eg()local m,N=T.cid or L.S(d.hero),T.sel
if not m or not N or not dt(m)then d.screen='town';return end
local j=T.plan(m)[N]local bU=T.nameOf(m,N)local M,eL,cz=d.Politics.ensureCityGov(m)d.header(bU,g(' ')..d.dollars(eL)..g(' sX÷«OC')..cz..'%')
local b=76
local function b5(cK,cV,aR)d.card(8,b,464,92,aR)d.bold(18,b+8,cK,436,21)d.wrap(cV,b+37,436,22,2)b=b+100
end
local function cX(aR)return function()local X,ah=aR();if not X then d.err=ah or g('˜ .')end end end
local X,eM=w.can(m,N,'raze')
if not X then d.wrap(eM or g('˜ —ç]·DW]dË OÛÁŒÀjœU.'),84,444,25);d.bottom(d.go('town'));return end
local f=w.anger(m,N)local ey=j.t=='ruin'or j.t=='wood'or j.t=='field'local dD=w.plan(m,N,'raze',nil,'city')
local S=j.t=='obj'and tostring(j.k)or j.t=='own'and j.o.s or j.t
local bW=j.t=='obj'and w.gone[m]and w.gone[m][b3(j)]local cS=j.t=='obj'and aB.private(j.k)if T.MKEY[S]and not cS then
local du=w.plan(m,N,'move',S,'city')b5(g('¿N=DBsWE')..d.dollars(w.usual(m,du)),g('LDGÊV[C&[XV]≈FLZ]=DB—çZ; O√j÷Sﬁ'),function()w.tender(du)end)
end
if j.t=='obj'and not cS then
local c=T.grade(m,j.k,j.u)if j.open and c<9 then b5(g('˙«œGÀs')..d.dollars(T.fixCost(m,j.k,c)),g('ÒÓOC')..c..g('/10,    4;  +2%'),cX(function()return T.repair(m,j.k,j.u)end))end
if bW then b5(g('˙›IVe'),g('ÒÓOC')..c..g('/10,  +2%;     '),cX(function()return w.close(m,N)end))elseif j.open then b5(g('ÿ›IsX÷«OC-')..w.anger(m,N,true)..'%',g('ÕQ◊B—çWVKıUF◊’OCÌ¡Kt+wBXAAAJMSﬁ'),cX(function()return w.close(m,N)end))end
end
local eG=ey and g('O√j∆')or g('X÷«OC-')..f..'%'local d7=cS and g('; €‘MQﬁF«~œ‘pUS')or j.t=='obj'and f>=5 and g('; phÈdËCU')or j.t=='house'and g(';È˘hRXKiD…C@˘')or''
b5(g('˜=DBsWE')..d.dollars(w.usual(m,dD)),eG..d7,function()w.tender(dD)end)d.wrap(g('„…^L+*YMALDGÊphFLZ]VSH˙[XÎ·Ówœ◊pDGÊÛ]XV.'),b+6,444,23,3)
d.bottom(d.go('town'))end
P.reg('works',{reset=function()w.gone,w.job={},nil end,city_mod=d9,extra=function()return{g=w.gone}end,setExtra=function(a)w.gone,w.job=a.g or{},nil;if next(w.gone)and#L.Cities()>0 then aB.refresh();T.touch()end end,
screens={tender=eh,orders=eg},})
end
do
local d=P.V
local C,R,E,V,aI=P.math.fl,P.math.min,P.math.max,P.math.round,P.math.clamp
local g,aU=d.L,d.roll
local L,aB,b0,ar,ak=d.World,d.Civic,d.Hero,d.Items,d.Transit
local function _(D)return g(D[1],D[2])end
local function d5(c)return d.Town and d.Town.word(c)or''end
local ab={sold={},seen={}}d.Market=ab
local function ac()return d.elapsed or 0 end
local cc={{1,'cart',{'ˆ ˚˜¸'},1890,2100,22,1.5,1.1,0,0,10,15,{'EB‹ ÙY'}},{2,'cart',{'–¢'},0,1960,38,2.0,1.7,0,0,60,90,{'[KVdFu‘uhV'}},
{3,'cart',{'–†ÕÒY~oT'},0,1945,66,1.5,1.1,0,0,40,60,{'DJF~L‹+'}},{4,'cart',{'˝ —Ñ'},0,1945,88,2.1,1.8,0,0,120,190,{'LB+]&W¡'}},
{5,'car',{'˚–§-–¢¸'},1910,1930,260,1.1,0.75,14,18,90,140,{'∆‰~B·'}},{6,'car',{'˚–õ¸'},1928,1952,340,1.0,0.6,18,20,110,170,{'ÙY~We'}},{7,'car',{'˚ˆ –õı¸'},1932,1960,620,0.9,0.5,24,24,120,190,{'DJ~B+G'}},
{8,'car',{'¿yZÏ˚–ëSı¸'},1924,1962,480,1.2,0.8,9,26,320,520,{'zw~Œ'}},{9,'car',{'–ú˘ ˚˝¸'},1920,2100,140,0.9,0.55,12,12,15,20,{'¡EBRUG'}},
{10,'car',{'˚–ó¸'},1954,1986,420,0.9,0.45,15,24,120,200,{'Y¡Y~dËT'}},{11,'car',{'˚˝ 4√ó4¸'},1947,2100,560,0.8,0.6,4,28,170,260,{'jSÎ‹+G'}},
{12,'car',{'˚¿¸'},1958,1992,250,1.0,0.55,20,16,70,110,{'GYF◊['}},{13,'car',{'˚–ú¸'},1978,2100,720,0.8,0.35,16,30,140,230,{'M~+GAtJ+D'}},{14,'car',{'–ì ˚–ê¸'},1960,2100,900,1.0,0.6,8,36,650,1100,{'[K˘P^˘'}},
{15,'boat',{'¿»W+T'},0,2100,30,2.2,2.2,0,0,40,60,{'~¡ B Nd'}},{16,'boat',{'¿zY~XT'},0,2100,74,1.4,1.4,0,0,70,110,{'XKL zÒ'}},{17,'boat',{'˝ ˚–ß¸'},1918,2100,280,0.8,0.8,0,0,90,140,{'^D›^&X'}},
}ab.CARS=cc
local d_={cart=2,car=6,boat=15}function ak.spec(D)return cc[D.m or d_[D.kind]or 2]end
function ak.name(D)local u=cc[D.m or 0]return u and _(u[3])or D.kind=='car'and g('–ê')or D.kind=='cart'and g('¿')or g('–õ')
end
function ak.hexHours(D,el)local u=ak.spec(D);return u[el and 8 or 7]end
function ak.tank(D)return E(1,ak.spec(D)[10])end
function ak.fixCost(D)local ek=ar.ownedHome[L.S(d.hero)or 0]return E(4,V(ak.spec(D)[6]*0.045*(d.Home.has(ek,'garage')and 0.5 or 1)))
end
function ak.value(D)return E(3,V(ak.spec(D)[6]*(0.1+0.055*D.cond)))end
local function dh(y)return C(ac()/y)+(d.year or 0)*3 end
local db={{' '},{'i‰V^TS'},{'J &“‹'},{'SPI—ÑÍ'},{'YuOÍ'},{'—ÑNN ryœ'},{' '},{''}}
function ab.vehicles(m)local r=L.Cities()[m]if not r or r.ghost then return{}end
local k,ai=dh(14),{}local ci={}local dK=false
for M,o in ipairs(r.cells)do for y=1,6 do local t=L.near(o,y);if t and L.W(t)~=nil then dK=true end end end
for M,u in ipairs(cc)do
if d.year>=u[4]and d.year<=u[5]+22 and(u[2]~='boat'or dK)then ci[#ci+1]=u end
end
local t=3+R(3,r.class)local ca={}for e=1,t do
local u=ci[aU(m*71+e,k+91,#ci)]if u and not ca[u[1]]then
ca[u[1]]=true
local be=d.year<=u[5]and aU(m*73+e,k+92,3)==1 and(u[2]~='car'or r.class>=2)
local bE=be and 10 or 1+aU(m*79+e,k+93,8)local dI=be and 10 or R(9,bE+aU(m*83+e,k+94,3)-1)local co=d.year>u[5]and 0.8 or 1
local bh=E(4,V(u[6]*(be and 1 or(0.16+0.065*dI))*co*(88+aU(m*89+e,k+95,27))/100))local S=m..':'..k..':'..u[1]
if not ab.sold[S]then ai[#ai+1]={s=u,new=be,cond=bE,said=dI,price=bh,key=S,who=db[aU(m+e*7,k+96,#db)]}end
end
end
return ai
end
function ab.sharp(l)return b0.craftLevel(l,6)>=20 or b0.craftLevel(l,19)>=20 end
function ab.buyVehicle(j)
local l=d.person
if l.cash<j.price then return false,g('¯CQ‘')..d.dollars(j.price-l.cash)..'.'end
return P.tx(function()l.cash=l.cash-j.price
ab.sold[j.key]=ac()local cs=1
for M,D in ipairs(ak.vehicles)do cs=E(cs,D.id+1)end
ak.vehicles[#ak.vehicles+1]={id=cs,kind=j.s[2],hex=d.hero,cond=j.cond,fuel=j.s[2]=='car'and C(j.s[10]/(j.new and 1 or 3))or 0,m=j.s[1]}ak.activeVid=cs;ak.syncHere()d.log(g('¿'),_(j.s[3])..', '..d.dollars(j.price)..'.')
if j.said>j.cond then d.err=g('˛A“O»*ÒÓOCj')..j.said..g(',  ')..j.cond..'/10.'end
return true
end)end
function ab.sellVehicle(D)local dn=ak.value(D)return P.tx(function()d.person.cash=d.person.cash+dn
for e,O in ipairs(ak.vehicles)do if O==D then table.remove(ak.vehicles,e);break end end
ak.activeVid=0;ak.syncHere();L.updateRoutes()d.err=g('¿G’◊A')..d.dollars(dn)..'.'return true
end)end
local function d8(a,b,u)
local al,bf=L.Art,d.oy
b=b+bf;d.oy=0
local aL,e=u[1],u[2]local function bx(aw,p)al.stroke({aw-p,b,aw-C(p*0.7),b-C(p*0.7),aw,b-p,aw+C(p*0.7),b-C(p*0.7),aw+p,b,aw+C(p*0.7),b+C(p*0.7),aw,b+p,aw-C(p*0.7),b+C(p*0.7),aw-p,b});al.ink(aw-1,b-1,3,3)end
if aL==1 or aL==9 then
bx(a+12,10);bx(a+46,10)al.stroke({a+12,b,a+22,b-16,a+40,b-16,a+28,b,a+12,b,a+22,b-16,a+20,b-20,a+26,b-20,a+22,b-16,a+28,b,a+40,b-16,a+46,b,a+39,b-22,a+45,b-24})if aL==9 then al.ink(a+24,b-12,14,9);al.ink(a+18,b-22,18,4)end
elseif e=='cart'then
bx(a+14,9);bx(a+46,9)al.stroke({a+4,b-10,a+58,b-10,a+62,b-22,a+2,b-22,a+4,b-10,a+4,b-16,a+60,b-16})if aL==4 then al.stroke({a+4,b-22,a+6,b-38,a+20,b-43,a+44,b-43,a+58,b-38,a+60,b-22,a+44,b-22,a+44,b-43,a+20,b-43,a+20,b-22})elseif aL==3 then al.stroke({a+4,b-22,a+8,b-36,a+30,b-38,a+34,b-30,a+14,b-22})end
al.stroke({a+60,b-14,a+74,b-12})elseif e=='boat'then
al.stroke({a+2,b-8,a+70,b-8,a+60,b+4,a+12,b+4,a+2,b-8,a+12,b-4,a+66,b-4})if aL==16 then al.stroke({a+34,b-8,a+34,b-44,a+60,b-12,a+34,b-12,a+34,b-40,a+14,b-12,a+34,b-12})elseif aL==17 then al.stroke({a+24,b-8,a+28,b-20,a+46,b-20,a+50,b-8,a+37,b-8,a+37,b-20})end
al.stroke({a-2,b+8,a+8,b+6,a+18,b+8,a+28,b+6,a+38,b+8,a+48,b+6,a+58,b+8,a+70,b+6})elseif aL==8 or aL==14 then
bx(a+14,8);bx(a+58,8)al.stroke({a+2,b-5,a+2,b-30,a+42,b-30,a+42,b-5,a+2,b-5,a+2,b-22,a+42,b-22,a+42,b-14,a+2,b-14})al.stroke({a+44,b-5,a+44,b-28,a+58,b-28,a+63,b-16,a+72,b-14,a+72,b-5,a+44,b-5});al.stroke({a+48,b-17,a+48,b-24,a+56,b-24,a+59,b-17,a+48,b-17})
else
local cn=aL==13 or aL==10 or aL==12
bx(a+15,8);bx(a+56,8)al.stroke({a+2,b-4,a+2,b-15,a+14,b-18,a+20,b-(cn and 29 or 33),a+(cn and 42 or 46),b-(cn and 29 or 33),a+(cn and 52 or 48),b-18,a+70,b-14,a+72,b-4,a+2,b-4,a+2,b-10,a+72,b-10})al.stroke({a+19,b-18,a+23,b-27,a+32,b-27,a+32,b-18,a+19,b-18});al.stroke({a+35,b-18,a+35,b-27,a+42,b-27,a+46,b-18,a+35,b-18})
end
d.oy=bf
end
local function ed()local m,l=L.S(d.hero),d.person
local r=m and L.Cities()[m]if not r or r.ghost then d.screen='map';return end
d.header(g('–†VwJLŸ'),g('˝¡ ')..d.dollars(l.cash)..g(' s÷—äO~hıÎJÈC=Œ'))
local av=ab.vehicles(m)if#av==0 then d.wrap(g('˜·rO√OÛÁj∆’¡HÿOCN‹ q=Œ.'),84,444,26)end
local f,k=d.pager(632,#av,4)for e=f,k do
local j=av[e]
local u,b=j.s,70+(e-f)*138
local bG=j.new or ab.sharp(l)or ab.seen[j.key]d.card(8,b,464,132)d8(20,b+56,u)d.bold(108,b+8,_(u[3]),240,20)d.bold(352,b+8,d.dollars(j.price),112,20,true)d.text(108,b+34,j.new and g(', 10/10')or bG and(g('∆ÔV*')..j.cond..'/10')or(g('E»t&')..j.said..'/10'),250,17)
d.text(108,b+56,_(u[13])..(j.new and''or' ¬∑ '.._(j.who)),356,16)d.text(18,b+80,g(' +')..u[11]..g(' ')..(u[10]>0 and g(' ¬∑  ')..u[10]or''),216,16)d.text(18,b+102,g(' : ')..C(5/u[8]+0.5)..g('   '),216,16)
if not bG then
d.btn(236,b+80,112,46,g('˙ $3'),function()if l.cash<3 then d.err=g('¯ $3.');return end
P.tx(function()l.cash=l.cash-3;ab.seen[j.key]=ac()end)d.err=j.cond<j.said and g('–úOwLTM d»[*&ŒC')..j.cond..'/10.'or g('–úOwÍÃ*€j¡.')
end)end
d.btn(352,b+80,112,46,g('˝'),function()d.confirm(g('˝: ').._(u[3])..'?',g('–¶ ')..d.dollars(j.price)..g('FÒÓOC')..(bG and j.cond or j.said)..'/10'..(bG and''or g(' E»tY'))..g('. –£  ')..d.dollars(l.cash)..'.',function()
local X,ah=ab.buyVehicle(j);if X then d.open('transit',2)else d.err=ah end
end,g('˝'))end)end
d.bottom(d.go('transit'))end
local br={{{'˝QAt‡'},0.30,1,false,{},1,{'OÍ^LZ»wBRÈdË'},{{1}}},
{{'˝'},0.62,2,false,{},2,{'CWQFÒuBK¡'},{{2}}},{{'˜Ÿ›^+'},0.55,2,true,{garden=1},1,{'oSFQEr»='},{{2},{1,1}}},
{{'˛'},1.0,3,true,{},1,{'«ÍCDhfB['},{{2,1},{3}}},{{'–ëy~eJ'},1.15,4,false,{books=1},3,{'“ÒÍCYFUF”iT'},{{4}}},{{'˛]r‡DNW'},1.3,4,true,{work=1},1,{'«O^€ DyG'},{{4},{2,2},{3,1}}},
{{'˙'},2.6,8,true,{stove=1,books=1,garden=1},2,{'OYF B—çEtWo+J'},{{4,4},{3,3,2}}},{{'˛”…^J'},0.95,6,true,{},1,{'X€—çŸF≈IÔÈ'},{{6}}},
{{'˛”…^—çŸ…^+'},2.4,10,true,{stove=1},2,{'A—çŸAEﬂIWQFiIdDO˘qi›e'},{{5,5}}},{{'˛X…^+'},3.0,12,true,{pipes=1},3,{'Y˘ÀWQFUC—çŸAB…^[w&≈O˘'},{{3,3,3,3},{4,4,4}}},
{{'˛-'},0.9,3,true,{},1,{'EWQC&—çŸ*A·]XKÔ'},{{1,1,1},{1,1,1,1}}},}ab.HOMES=br
function ab.homeName(n)return n and n.tp and br[n.tp]and _(br[n.tp][1])or g('˜÷Dh…^+')end
function ab.hasYard(n)return not n.tp or br[n.tp]==nil or br[n.tp][4]end
function ab.homes(m)local r=L.Cities()[m]local df=r and not r.ghost and ar.homePrice(r)if not df then return{}end
local k,ai,ca=dh(28),{},{}for e=1,3+R(3,r.class)do
local bY=aU(m*61+e,k+71,#br)local dR=aU(m*71+e,k+74,#br[bY][8])local n=br[bY]if r.class>=n[6]and not ca[bY]then
ca[bY]=true
local bE=1+aU(m*67+e,k+72,9)local S='h'..m..':'..k..':'..bY
if not ab.sold[S]then
local cQ=0
for M,q in ipairs(n[8][dR])do cQ=cQ+q end
ai[#ai+1]={tp=bY,h=n,shape=n[8][dR],rooms=cQ,cond=bE,key=S,price=E(20,V(df*n[2]*(0.34+0.07*bE)*(90+aU(m+e,k+73,21))/100))}end
end
end
table.sort(ai,function(a,b)return a.price<b.price end)
return ai
end
function ab.buyHome(m,j)local l,r=d.person,L.Cities()[m]if l.cash<j.price then return false,g('¯CQ‘')..d.dollars(j.price-l.cash)..'.'end
return P.tx(function()l.cash=l.cash-j.price
local dG=V((aB.monthlyRoomRent(r)or 40)*j.h[2])
local aP={}for e in pairs(j.h[5])do aP[e]=1 end
local be={cond=j.cond,upkeep=E(4,V(dG*0.18)),tenant=false,rentRate=dG,tp=j.tp,f=j.h[2],up=aP}d.Home.rooms(be,j.shape)for N,n in pairs(d.Owner.notice(m))do if n~=true and n.key==j.key then be.at=N end end
d.estate=ar.addProp(m,be)if be.at then d.Town.own[m]=d.Town.own[m]or{};d.Town.own[m][be.at]={k='home'};d.Town.touch()end
ab.sold[j.key]=ac()d.log(g('˛'),_(j.h[1])..', '..L.title(r)..g('*ÂhEA')..d.dollars(j.price)..'.')
return true
end)end
local function dp(a,b,ad,aQ)d.House.facade(a,b,ad,aQ)end
local function ef()local m,l=L.S(d.hero),d.person
local r=m and L.Cities()[m]if not r or r.ghost then d.screen='map';return end
d.header(g('–ñ@¡ &∆’'),L.title(r)..g(' sWP¡w')..d.dollars(l.cash)..g(' sV[CT^Õ˘'))
local av=ab.homes(m)if#av==0 then d.wrap(g('˜·rOÛÁj∆’ıHÿOCN‹ Õ˘.'),84,444,26)end
local f,k=d.pager(632,#av,4)for e=f,k do
local j=av[e]local b=70+(e-f)*138
d.card(8,b,464,132)
dp(14,b+84,j.shape,j.h[4])d.bold(104,b+8,_(j.h[1]),250,20)d.bold(356,b+8,d.dollars(j.price),108,20,true)d.text(104,b+34,g(' ')..j.rooms..(#j.shape>1 and g(', —ç ')..#j.shape or'')..g(' sÒDH')..j.cond..'/10'..(j.h[4]and g(' ¬∑ ')or''),356,17)
d.text(104,b+56,_(j.h[7]),356,16)local a={}for M,am in ipairs(d.Home and d.Home.UP or{})do if j.h[5][am[1]]then a[#a+1]=d.lower(d.Home.upName(am,m))end end
for M,am in ipairs(d.Home and d.Home.ROOMS or{})do if j.h[5][am[1]]then a[#a+1]=d.lower(_(am[2]))end end
d.text(18,b+94,#a>0 and g('C≈*')..table.concat(a,', ')or j.cond<4 and g('Ãh y^«œ')or'',326,16)
d.btn(352,b+80,112,46,g('˝'),function()d.confirm(g('˝: ').._(j.h[1])..'?',g('–¶ ')..d.dollars(j.price)..g('FÒÓOC')..j.cond..g('/10. –£  ')..d.dollars(l.cash)..'.',function()
local X,ah=ab.buyHome(m,j);if X then d.screen='estate'else d.err=ah end
end,g('˝'))end)end
d.bottom(d.go('housing'))end
local function ee()local n,m=d.Home.target()if not n then d.screen=L.S(d.hero)and'housing'or'map';return end
local l,r=d.person,L.Cities()[m]
local aP=n.up or{}local ds=n==ar.ownedHome[m]and l.housing=='own'd.header(ab.homeName(n),L.title(r)..g(' sÒÓOC')..n.cond..'/10 ¬∑ '..d5(n.cond))d.card(8,72,464,96)dp(14,160,d.Home.shape(n),ab.hasYard(n))
d.text(116,82,g('˜XNOC$')..E(1,V(n.upkeep/4))..g('È=Œı'),348,18)d.text(116,108,g('¿ËÀœ◊A')..d.dollars(ar.homeValue(m,n)),348,18)d.bold(116,134,n.tenant and(n.cond>=3 and g('˛ $')..ar.rentIncome(n,r)..g('È=Œı')or g('–ñ@˘tU*Ãh «œ'))or ds and g('–ó  ¡')or g('¿'),348,19)
d.bold(16,182,g('˝wƒLUﬁ'),448,19)local function cN(b,b4,cK,cV,aR)d.card(8,b,464,58,aR)if b4 then d.box(11,b+3,458,52);d.box(12,b+4,456,50)end
d.bold(20,b+6,(b4 and'‚óè 'or'')..cK,440,19)d.text(20,b+32,cV,440,16)end
cN(210,ds,g('–ñ  '),g(' : +75 ,  -8  '),function()if d.Home.ownRooms(n)==0 then d.err=g('ˆCWQf’…FœqI=H˙[XSCi~fXÃ.');return end
P.tx(function()ar.moveInto(m,n)end)end)cN(274,n.tenant and n.mode==nil,g('˜ı '),'$'..ar.rentIncome(n,r,'family')..g('È=ŒıFVrLW…'),function()if n.cond<3 then d.err=g('˜YMA«œ*i~f3/10.');return end
P.tx(function()n.tenant,n.mode=true,nil;ar.syncHousing()end)if l.housing=='none'then d.err=g('˜’VH–¢ÚIe]œqÃh d*˚–ìC¸.')end
end)local cB=d.Home.roomIncome(n,r)cN(338,n.tenant and n.mode~=nil,g('˜’ı EWQ'),cB>0 and('$'..cB..g('È=ŒıFWYKL ’*')..d.Home.count(n,'rent')+d.Home.count(n,'dorm')+d.Home.count(n,'shop')+d.Home.count(n,'plant'))or g('YMAiuSCL —ç√WQ'),function()
if n.cond<3 then d.err=g('˜YMA«œ*i~f3/10.');return end
local function b4()P.tx(function()n.tenant,n.mode=true,'rooms';ar.syncHousing()end)end
if cB>0 then b4()else
local t,bh,bn=d.Home.allLet(n,'rent')
d.confirm(g('¿NuPÀCWQfL ’?'),g('˝: ')..t..g(', ˘ ')..d.dollars(bh)..g('H¿EXV^ œ◊hﬂIt˚˝Q¸.'),function()if bn()then b4()end end,g('¿NuPQ'))
end
end)d.btn(8,408,228,56,g('–† $')..ar.repairCost(m,n)..' (+1)',function()local o=ar.repairCost(m,n)if n.cond>=10 then d.err=g('ˆ¡Èi”V]ÒÓO.');return end
if l.cash<o then d.err=g('¯CQ‘=.');return end
P.tx(function()l.cash=l.cash-o;n.cond=n.cond+1;n.wear=0 end)end)d.btn(244,408,228,56,g('˝')..': '..d.Home.total(n),d.go('home_up'))if not aP.furn then d.btn(8,470,464,52,g('–ú  ˘ ¬∑ $22 ( +20%)'),function()d.Home.buildKey('furn')end)
else d.text(16,484,g('–ú  ˘ :  +20%.'),448,18)end
d.btn(8,530,464,52,g('¿ËÀA')..d.dollars(ar.homeValue(m,n)),function()local D=ar.homeValue(m,n)d.confirm(g('¿?'),ab.homeName(n)..g('HˆfLSC')..d.dollars(D)..g('HˆNÃIŒqP.'),function()
P.tx(function()l.cash=l.cash+D;ar.removeProp(m,n);d.estate=nil;d.log(g('˛'),ab.homeName(n)..', '..L.title(r)..g('*∆’◊A')..d.dollars(D)..'.')end)d.open('housing',2)end,g('¿'))end)d.wrap(g('–óAT+C@¡ Ô Ú[ÁNK$4 MAtÕ˘H¿QAJD¡KrÒÓOFZOFX^BU.'),594,444,22,4)
d.bottom(function()d.open('housing',2)end)end
P.reg('market',{reset=function()ab.sold,ab.seen={},{}end,week_end=function()for M,r in ipairs({ab.sold,ab.seen})do for e,y in pairs(r)do if ac()-y>60 then r[e]=nil end end end
for M,D in ipairs(ak.vehicles)do
local n=ar.ownedHome[L.S(D.hex)or 0]if not d.Home.has(n,'garage')then
D.wear=(D.wear or 0)+1
if D.wear>=20 then D.wear=0;D.cond=E(1,D.cond-1)end
end
end
end,extra=function()local dS,dq={},{}for M,D in ipairs(ak.vehicles)do dS[D.id]={m=D.m,w=D.wear}end
for m,n in pairs(ar.ownedHome)do dq[m]={t=n.tp,f=n.f,m=n.mode,r=n.r,a=n.at}end
return{v=dS,h=dq,s=ab.sold,e=ab.seen}end,setExtra=function(a)ab.sold,ab.seen=a.s or{},a.e or{}for M,D in ipairs(ak.vehicles)do local f=a.v and a.v[D.id];if f then D.m,D.wear=f.m,f.w end end
for m,f in pairs(a.h or{})do local n=ar.ownedHome[m];if n then n.tp,n.f,n.mode,n.r,n.at=f.t,f.f,f.m,f.r,f.a end end
end,screens={cars=ed,homes=ef,estate=ee},})
end
do
local d=P.V
local aa,az=d.Iso,d.Home
local C,R,E,V,aI=P.math.fl,P.math.min,P.math.max,P.math.round,P.math.clamp
local g,aU=d.L,d.roll
local L,ar=d.World,d.Items
local function _(D)return g(D[1],D[2])end
local Q={f=1,c=1,up=nil,pick=false}
d.House=Q
local s,aA,bZ=aa.path,aa.mark,aa.tree
local function G(a,b,h,n)s({a,b,a+h,b,a+h,b+n,a,b+n,a,b});aA({a,b,a+h,b,a+h,b+n,a,b+n})end
local function F(a,b,h,n)local l,au={},false
if h>=n then for e=0,n-1 do local f,k=a,a+h-1;if au then f,k=k,f end;au=not au;l[#l+1]=f;l[#l+1]=b+e;l[#l+1]=k;l[#l+1]=b+e end
else for e=0,h-1 do local f,k=b,b+n-1;if au then f,k=k,f end;au=not au;l[#l+1]=a+e;l[#l+1]=f;l[#l+1]=a+e;l[#l+1]=k end end
s(l);aA({a,b,a+h-1,b,a+h-1,b+n-1,a,b+n-1})end
local function aM(a,b,h,n,aO)aa.hatch(a,b,a+h,b,a+h,b+n,a,b+n,aO or 3)end
local function aV(a,b,h,n,aO)aa.hatch(a,b,a,b+n,a+h,b+n,a+h,b,aO or 3)end
local function at(a,b,p)local l,au={},false
for e=-p,p do local q=C((p*p-e*e)^0.5+0.5);local f,k=a-q,a+q;if au then f,k=k,f end;au=not au;l[#l+1]=f;l[#l+1]=b+e;l[#l+1]=k;l[#l+1]=b+e end
s(l);aA({a-p,b-p,a+p,b-p,a+p,b+p,a-p,b+p})end
local function ap(a,b,p)local l={};for e=0,10 do local f=e*math.pi/5;l[#l+1]=a+p*math.cos(f);l[#l+1]=b+p*math.sin(f)end;s(l)end
local function as(a,c,dL)at(a,c-(dL and 15 or 20),2)if dL then F(a-2,c-12,5,7);s({a+2,c-6,a+7,c-6,a+7,c,a+8,c,a+8,c-7,a+2,c-7})
else F(a-2,c-17,5,9);s({a-2,c-8,a-2,c,a-1,c,a-1,c-8,a+2,c-8,a+2,c,a+1,c,a+1,c-8})end
end
local function dA(a,b,h,n)s({a+2,b+n-3,a+h*0.4,b+4,a+h*0.6,b+n-5,a+h*0.75,b+5,a+h-2,b+n-3});G(a,b,h,n)end
local function cb(a,b,h,n)s({a+h/2,b,a+h/2,b+n,a+h/2,b+n*0.4,a,b+n*0.4,a+h,b+n*0.4})
s({a+1,b,a+4,b+n*0.5,a+1,b+n,a+2,b,a+1,b+n});s({a+h-1,b,a+h-4,b+n*0.5,a+h-1,b+n,a+h-2,b,a+h-1,b+n})G(a,b,h,n);s({a-2,b+n+1,a+h+2,b+n+1})end
local function eo(a,b,t)s({a,b,a,b+t,a-5,b+t+5,a+5,b+t+5,a,b+t,a-3,b+t+4,a+3,b+t+4})end
local ay={}Q.DRAW=ay
function ay.bed(a,h,r,c,u)local k=R(h-4,46)F(a+2,c-20,3,20);G(a+5,c-15,9,5);aM(a+15,c-14,k-18,8,3);G(a+5,c-14,k-6,9);F(a+k-2,c-12,2,12);s({a+5,c-4,a+k-2,c-4})if h>58 then G(a+h-12,c-11,10,11);s({a+h-7,c-11,a+h-7,c-16,a+h-11,c-16,a+h-9,c-22,a+h-5,c-22,a+h-3,c-16,a+h-7,c-16})end
cb(a+C(h/2)-7,r+6,15,17)end
function ay.kitchen(a,h,r,c,u,cO)s({a+9,c-27,a+7,c-31,a+10,c-34,a+8,c-38})F(a+6,c-25,9,4);G(a+2,c-20,17,20);F(a+6,c-12,9,7);s({a+4,c-16,a+17,c-16})if cO and h>50 then G(a+21,c-33,13,33);s({a+21,c-22,a+34,c-22});F(a+23,c-19,2,6);a,h=a+14,h-14 end
local q=a+24
if h>44 then s({q,c,q,c-13,q-2,c-13,a+h-3,c-13,a+h-3,c-14,q-2,c-14,q-2,c-13});s({a+h-6,c-13,a+h-6,c});ap(q+7,c-17,2);G(q+13,c-19,4,5)end
local b=r+15
for e=0,2 do G(a+h-8-e*7,b-6-e%2*2,4,6+e%2*2)end
s({a+h-26,b,a+h-2,b,a+h-2,b+1,a+h-26,b+1})
end
function ay.living(a,h,r,c,u)if h>60 then
if d.year>=1955 then G(a+h-17,c-20,15,12);G(a+h-15,c-18,9,8);s({a+h-10,c-20,a+h-14,c-28,a+h-10,c-20,a+h-5,c-27})else G(a+h-16,c-20,14,12);aV(a+h-14,c-18,10,8,2)end
s({a+h-15,c-8,a+h-15,c,a+h-15,c-8,a+h-4,c-8,a+h-4,c})
end
as(a+16,c-2,true)local k=R(h-8,42)G(a+2,c-14,5,12);G(a+k-2,c-14,5,12);G(a+7,c-9,k-9,6);aM(a+8,c-19,k-11,9,5);G(a+7,c-20,k-9,12)s({a+4,c-2,a+4,c});s({a+k,c-2,a+k,c})dA(a+C(h/2)-10,r+8,20,13)end
function ay.books(a,h,r,c,u)
local k=h>52 and h-22 or h-4
if h>52 then as(a+h-11,c-1,true);G(a+h-17,c-10,12,9);s({a+h-18,c-10,a+h-18,c-22,a+h-15,c-22,a+h-15,c-10})end
local t=E(3,C((c-r-10)/13))for e=0,t-1 do
local b=c-2-e*13
local l,au,q={},false,a+4
while q<a+k-2 do
local n=7+(q*7+e*5+u)%4
if(q+e)%11~=0 then for H=0,1 do local f,O=b,b-n;if au then f,O=O,f end;au=not au;l[#l+1]=q+H;l[#l+1]=f;l[#l+1]=q+H;l[#l+1]=O end end
q=q+3
end
s(l);s({a+2,b+1,a+k,b+1})end
s({a+2,c,a+2,c-t*13,a+k,c-t*13,a+k,c,a+k-1,c,a+k-1,c-t*13})end
function ay.work(a,h,r,c,u)
local k=R(h-4,48)F(a+8,c-22,10,5);s({a+13,c-22,a+13,c-27,a+9,c-27,a+17,c-27});G(a+k-16,c-23,11,6)F(a+2,c-17,k,3);F(a+5,c-14,3,14);F(a+k-4,c-14,3,14);s({a+8,c-5,a+k-4,c-5})local b=r+10
s({a+6,b,a+20,b+4,a+20,b+9,a+18,b+7,a+16,b+8,a+14,b+6,a+12,b+7,a+10,b+5,a+8,b+5,a+6,b})
F(a+25,b,8,4);s({a+28,b+4,a+28,b+14,a+29,b+14,a+29,b+4});s({a+38,b,a+38,b+8,a+36,b+13,a+40,b+13,a+39,b+8,a+39,b})end
function ay.nursery(a,h,r,c,u)local k=R(h-16,36)for e=0,5 do local q=a+3+e*k/5;s({q,c-4,q,c-20})end
s({a+2,c-20,a+3+k,c-20,a+3+k,c,a+3+k,c-4,a+2,c-4,a+2,c,a+2,c-20});F(a+5,c-9,k-4,4)
G(a+h-9,c-7,7,7);G(a+h-8,c-14,6,6);at(a+h-14,c-3,3)local o=a+C(k/2)s({o,r,o,r+8,o-12,r+10,o-12,r+15,o-14,r+18,o-10,r+18,o-12,r+15,o-12,r+10,o,r+8,o,r+17,o-2,r+20,o+2,r+20,o,r+17,o,r+8,o+12,r+10,o+12,r+15,o+10,r+18,o+14,r+18,o+12,r+15})
end
function ay.gym(a,h,r,c,u)local o=a+13
s({o,r,o,r+12});G(o-6,r+12,12,26);aM(o,r+13,6,24,2);as(a+29,c)if h>46 then local q=a+h-13;F(q-2,c-6,3,6);F(q+8,c-6,3,6);s({q,c-3,q+9,c-3})end
s({a+h-12,r+8,a+h-12,c-12,a+h-4,c-12,a+h-4,r+8,a+h-4,r+14,a+h-12,r+14,a+h-12,r+20,a+h-4,r+20,a+h-4,r+26,a+h-12,r+26})
end
function ay.office(a,h,r,c,u)local k=R(h-6,44)as(a+12,c-1,true);G(a+23,c-22,12,6);s({a+25,c-22,a+25,c-28,a+33,c-28,a+33,c-22})F(a+16,c-16,k-14,3);G(a+k-10,c-13,11,12);s({a+k-10,c-7,a+k+1,c-7});s({a+18,c-13,a+18,c})
dA(a+C(h/2)-13,r+7,26,15)end
function ay.rent(a,h,r,c,u)local k=R(h-14,36)F(a+2,c-16,2,16);G(a+4,c-13,7,4);G(a+4,c-11,k-4,6);aM(a+12,c-11,k-13,5,4);s({a+k,c-5,a+k,c})G(a+h-11,c-9,10,9);s({a+h-8,c-9,a+h-8,c-12,a+h-4,c-12,a+h-4,c-9})
if u%2==0 then as(a+h-6,c-10)end
cb(a+C(h/2)-8,r+6,15,16)end
function ay.dorm(a,h,r,c,u)local t=h>62 and 2 or 1
local k=t==2 and C((h-8)/2)or R(h-4,46)for e=0,t-1 do
local q=a+2+e*(k+4)for H=0,1 do
local b=c-6-H*20
G(q+3,b-7,7,4);G(q+2,b-4,k-4,5)
if(u+e+H)%3~=0 then at(q+8,b-8,2);aM(q+12,b-9,k-17,6,2);s({q+11,b-4,q+12,b-9,q+k-5,b-8,q+k-3,b-4})end
end
F(q,c-36,2,36);F(q+k-2,c-36,2,36)end
end
function ay.shop(a,h,r,c,u)local k=R(h-6,40)as(a+k-8,c-10);G(a+8,c-24,10,3);s({a+13,c-21,a+13,c-17})
F(a+3,c-17,k,2);aV(a+4,c-14,k-2,14,5);G(a+4,c-15,k-2,15)for e=0,1 do
local b=r+13+e*12
for q=0,C((h-8)/8)-1 do local n=4+(q*3+e+u)%4;if(q+e)%3==0 then F(a+4+q*8,b-n,5,n)else G(a+4+q*8,b-n,5,n)end end
s({a+2,b,a+h-3,b,a+h-3,b+1,a+2,b+1})
end
end
function ay.plant(a,h,r,c,u)local o=a+16
ap(o,c-22,10);ap(o,c-22,4);for e=0,3 do local f=e*math.pi/4;s({o-10*math.cos(f),c-22-10*math.sin(f),o+10*math.cos(f),c-22+10*math.sin(f)})end
s({o-4,c-32,a+h-14,r+9,a+h-12,r+13,o+8,c-14});ap(a+h-12,r+10,4)
G(a+4,c-12,24,12);aM(a+5,c-11,22,10,3)if h>42 then as(a+h-12,c)end
if h>60 then G(a+h-32,c-8,9,8);G(a+h-30,c-15,8,7)end
end
function ay.bath(a,h,r,c,u)s({a+9,c-25,a+9,r});s({a+11,c-25,a+11,r})for e=0,2 do at(a+6+e*4,c-24-e%2*2,2)end
F(a+5,c-11,9,6);G(a+2,c-21,16,21)for e=0,2 do local q=a+22+e*7;s({q,c-32,q+3,c-36,q,c-40,q+3,c-44,q,c-48})end
local k=R(h-24,44)local q=a+h-k
as(q+k-12,c-23,true)F(q+C(k/2),c-23,k-C(k/2),3);F(q,c-11,k,3)s({q+k-2,c-20,q+k-2,c});s({q+C(k/2)+1,c-20,q+C(k/2)+1,c-11});s({q+2,c-8,q+2,c})
if h>52 then G(q+5,c-18,9,7);s({q+5,c-15,q+14,c-15});s({q+9,c-18,q+6,c-25,q+9,c-18,q+9,c-27,q+9,c-18,q+13,c-25})end
end
function ay.garage(a,h,r,c,u)local k=R(h-4,66)local f=a+2
at(f+C(k*0.22),c-5,5);at(f+C(k*0.78),c-5,5)s({f+k*0.34,c-17,f+k*0.4,c-25,f+k*0.68,c-25,f+k*0.76,c-17});s({f+k*0.54,c-25,f+k*0.54,c-8})
F(f+k-3,c-14,3,3);s({f+k*0.46,c-13,f+k*0.5,c-13})s({f,c-7,f,c-15,f+4,c-17,f+k*0.3,c-18,f+k*0.38,c-27,f+k*0.7,c-27,f+k*0.8,c-18,f+k,c-16,f+k,c-7,f,c-7})aA({f,c-7,f,c-16,f+k*0.3,c-18,f+k*0.38,c-27,f+k*0.7,c-27,f+k*0.8,c-18,f+k,c-16,f+k,c-7})
ap(a+8,r+11,6);ap(a+8,r+11,3)local b=r+16
for e=0,2 do G(a+h-9-e*8,b-8,6,8)end
s({a+h-28,b,a+h-2,b,a+h-2,b+1,a+h-28,b+1})end
function ay.hall(a,h,r,c,u)G(a+2,c-46,20,46);G(a+6,c-40,12,14);G(a+6,c-20,12,14);at(a+19,c-22,1)if h>44 then
s({a+h-12,c,a+h-12,c-44,a+h-18,c-48,a+h-12,c-40,a+h-6,c-48});s({a+h-17,c,a+h-7,c})aM(a+h-22,c-40,8,22,2);s({a+h-22,c-40,a+h-18,c-46,a+h-14,c-40,a+h-14,c-18,a+h-22,c-18,a+h-22,c-40})end
if h>62 then G(a+28,c-44,11,22);s({a+30,c-30,a+37,c-40})end
end
function ay.empty(a,h,r,c,u)s({a+h-14,c,a+h-9,c-34,a+h-8,c-34,a+h-3,c,a+h-8,c-34,a+h-6,c-14,a+h-12,c-14,a+h-10,c-24,a+h-7,c-24,a+h-5,c-6,a+h-13,c-6})G(a+8,c-8,9,8);s({a+8,c-8,a+12,c-14,a+17,c-8})s({a,r+8,a+8,r,a,r+4,a+4,r,a,r+12,a+12,r})
end
local K,cx=404,88
local a2
local function bT(n)local p=az.rooms(n)local ax=0
for M,i in ipairs(p)do ax=E(ax,#i)end
local aQ=d.Market.hasYard(n)local J=R(90,C(330/ax))local U=R(76,C((K-cx-(aQ and 62 or 52))/#p))local af=240-C(ax*J/2)
return p,ax,J,U,af,aQ
end
local function eB(a,h,b,n,cq,bE)local a1=34
local f,k=a-9,a+h+9
local bt=R(C(h/2)-4,34)if bE>=3 and d.Home.lit then local l={};for q=0,3 do local aw,bd,p=a+h-18+q*8,b-a1-14-q*5,2+q;for e=0,5 do l[#l+1]=aw-p*math.cos(e*1.05);l[#l+1]=bd-p*math.sin(e*1.05)end end;s(l)end
G(a+h-27,b-a1-10,12,4);aM(a+h-21,b-a1-6,5,22,2);G(a+h-25,b-a1-6,8,24)ap(a+C(h/2),b-15,6);s({a+C(h/2)-6,b-15,a+C(h/2)+6,b-15,a+C(h/2),b-15,a+C(h/2),b-21,a+C(h/2),b-9});aA({a+C(h/2)-7,b-22,a+C(h/2)+7,b-22,a+C(h/2)+7,b-8,a+C(h/2)-7,b-8})
for e=0,4 do
local bk=b-3-e*7
local bH,dH=f+bt*(b-bk)/a1,k-bt*(b-bk)/a1
local l,q={bH,bk},bH+(e%2)*5
while q<dH-4 do l[#l+1]=q;l[#l+1]=bk;l[#l+1]=q;l[#l+1]=bk-4;l[#l+1]=q;l[#l+1]=bk;q=q+9 end
l[#l+1]=dH;l[#l+1]=bk
s(l)end
F(f-2,b-2,k-f+5,3)s({f,b,f+bt,b-a1,k-bt,b-a1,k,b});s({f+bt,b-a1-1,k-bt,b-a1-1})
aA({f,b,f+bt,b-a1,k-bt,b-a1,k,b})end
local function ch(n,m,dl,b1)local p,ax,J,U,af,aQ=bT(n)local aP=n.up or{}local cO=d.modernTown(m)and d.year>=1950
aa.begin(0,84,479,424,1,0,0,K)aa.at(0,0)local cq=C((n.rentRate or 7)*13+(n.tp or 0)*7)
if dl then dl(p,J,U,af)end
for i=#p,1,-1 do
local ae=K-(i-1)*U
local Y=ae-U
for o,e in ipairs(p[i])do
local a=af+(o-1)*J
local u=cq+i*5+o*3
if aP.power then if e~='nursery'and e~='shop'and e~='books'then eo(a+C(J/2)+(e=='living'and 24 or e=='office'and 22 or 0),Y+4,3)end end
if n.cond<5 then local q=a+8+u*7%(J-24);s({q,Y+4,q+5,Y+12,q+1,Y+18,q+7,Y+27,q+4,Y+34});s({q+5,Y+12,q+11,Y+15})end
ay[e](a+5,J-9,Y+4,ae-5,u,cO)if aP.stove and e~='kitchen'and e~='plant'and d.modernTown(m)and J>70 then aM(a+J-17,ae-14,11,8,2);s({a+J-17,ae-14,a+J-6,ae-14,a+J-6,ae-6,a+J-17,ae-6,a+J-17,ae-14})end
local l={}for q=0,C((J-8)/7)do local f=a+4+q*7;for M,D in ipairs({f,ae-4,f+3,ae-1,f+3,ae-4})do l[#l+1]=D end end
s(l)if b1 then b1(a,Y,J,U,i,o)end
F(a-(o==1 and 2 or 1),Y,o==1 and 5 or 3,U)if o==#p[i]then F(a+J-2,Y,5,U)end
F(a-2,ae-1,J+5,3)
if i==#p or o>#p[i+1]then F(a-2,Y-1,J+5,4)end
aA({a,Y,a+J,Y,a+J,ae,a,ae})end
local a_=p[i+1]and#p[i+1]or 0
if i<#p and#p[i]>a_ then
local f,k=af+a_*J+4,af+#p[i]*J
local l={}for q=0,C((k-f)/8)do local D=f+q*8;for M,h in ipairs({D,Y-2,D,Y-13,R(k,D+8),Y-13,D,Y-13,D,Y-11,R(k,D+8),Y-11,D,Y-11,D,Y-2})do l[#l+1]=h end end
s(l)end
end
local eJ=K-#p*U
if aQ then
az.lit=true
eB(af,#p[#p]*J,eJ,0,cq,n.cond)if aP.garden then for e=0,11 do local a=70+e*31;s({a,K+14,a,K+9,a-4,K+6,a,K+9,a+4,K+6,a,K+9,a,K+5})end;s({60,K+15,420,K+15})end
if aP.garden then bZ(60,0,46);bZ(24,0,58)else bZ(30,0,60);bZ(54,0,40,true)end
bZ(452,0,64,true);bZ(430,0,44,true)if aP.power then s({400,K,400,K-150,402,K-150,402,K,402,K-142,390,K-142,413,K-142});s({413,K-142,440,K-132,479,K-136})end
s({30,128,36,120,46,121,52,114,64,116,70,122,80,122,84,128,30,128});s({396,108,401,104,406,108,411,104,416,108});s({424,118,428,115,432,118,436,115,440,118})else
local b=K-U
for dm=0,4 do
local c=K-dm*U
for e=0,9 do
local a=8+e*47
if c-U>60 then
if(e*3+dm+cq)%4==0 then aM(a+12,c-U+14,24,U-34,3)end
s({a+24,c-20,a+24,c-U+14,a+24,c-U+26,a+12,c-U+26,a+36,c-U+26});s({a+12,c-U+14,a+36,c-U+14,a+36,c-20,a+12,c-20,a+12,c-U+14});s({a+9,c-19,a+39,c-19})end
end
s({2,c,477,c});s({2,c-3,477,c-3})
end
s({2,K,2,84});s({477,K,477,84})end
s({0,K+1,479,K+1});s({0,K+2,479,K+2})aa.hatch(0,K+4,479,K+4,470,K+18,-9,K+18,9)return aa.tidy(16)end
local function S(n,m)local r={m,n.cond,d.year,n.tp or 0,n.tenant and 1 or 0}
for M,i in ipairs(az.rooms(n))do r[#r+1]=table.concat(i,',')end
for M,am in ipairs(az.UP)do r[#r+1]=n.up and n.up[am[1]]and'1'or'0'end
return table.concat(r,';')end
function Q.facade(a,b,ad,aQ)local bf=d.oy
b=b+bf;d.oy=0
local ax=0
for M,t in ipairs(ad)do ax=E(ax,t)end
local J,bC=R(20,C(80/ax)),R(18,C(46/#ad))if not aQ then
d.box(a+8,b-62,68,62);for p=0,3 do for o=0,3 do if not(p==1 and o<#ad+ax-1)then d.box(a+15+o*15,b-56+p*15,8,9)else d.ink(a+15+o*15,b-56+p*15,8,9)end end end
d.oy=bf;return
end
local af=a+42-C(ax*J/2)
for i,t in ipairs(ad)do
d.box(af,b-i*bC,t*J,bC+1)for o=1,t do if i==1 and o==1 then d.ink(af+C(J/2)-3,b-bC+5,6,bC-5)else d.ink(af+(o-1)*J+C(J/2)-3,b-i*bC+5,6,E(4,bC-10))end end
local a_=ad[i+1]or 0
if t>a_ then
local f,k,bk=af+a_*J-3,af+t*J+3,b-i*bC
local l,au={},false
for e=0,a_==0 and 12 or 2 do local bH,p=f+e,k-e;if bH>p then break end;if au then bH,p=p,bH end;au=not au;l[#l+1]=bH;l[#l+1]=bk-e;l[#l+1]=p;l[#l+1]=bk-e end
if d.g.polyline then d.g:polyline(l)end
end
end
d.line(a,b,a+84,b)d.oy=bf
end
local function bg(a,b,aR)
d.cut(a,b,36,36);d.box(a,b,36,36);d.box(a+1,b+1,34,34);d.ink(a+9,b+16,18,4);d.ink(a+16,b+9,4,18)d.hit(a,b,36,36,aR,'+')end
function Q.screen(n,m)local p,ax,J,U,af,aQ=bT(n)local l,r=d.person,L.Cities()[m]if Q.h~=n then Q.h,Q.f,Q.c,Q.up,Q.pick,Q.add=n,1,1,nil,false,nil end
Q.f=aI(Q.f,1,#p);Q.c=aI(Q.c,1,#p[Q.f])d.header(d.Market.homeName(n),L.title(r)..g(' sÒÓOC')..n.cond..g('/10 sWYK')..az.total(n)..(aQ and g('  12')or''))local e=S(n,m)
if not a2 or a2.k~=e then a2={k=e,out=ch(n,m)}end
local bf=d.oy
d.oy=0
aa.show(a2.out)for i,aq in ipairs(p)do for o in ipairs(aq)do
local a,b=af+(o-1)*J,K-i*U
if not Q.up and not Q.add and i==Q.f and o==Q.c then for q=3,5 do d.box(a+q,b+q,J-2*q,U-2*q)end end
d.hit(a,b,J,U,function()Q.f,Q.c,Q.up,Q.add,Q.pick=i,o,nil,nil,false end,'room '..i..':'..o)end end
if aQ then for i=1,#p+1 do if az.canAdd(n,i)then
local t=p[i]and#p[i]or 0
local a,b=af+t*J+(i==1 and 8 or C(J/2)-18),K-i*U+C(U/2)-18
if i==#p+1 then a,b=af-46>4 and af-46 or 6,E(88,K-#p*U-38)elseif i==1 then a=R(438,a)end
bg(a,b,function()Q.add,Q.up,Q.pick=i,nil,false end)end end end
d.oy=bf
if Q.pick then
local H=0
for M,y in ipairs(az.ROOMS)do if aQ or not y[7]then
H=H+1
local a,b=8+(H-1)%2*234,412+C((H-1)/2)*39
d.btn(a,b,230,37,_(y[2])..' ¬∑ $'..y[3],function()if az.setRoom(n,Q.f,Q.c,y[1])then Q.pick=false end end)end end
d.bottom(d.go('estate'));return
end
local t=0
for M,am in ipairs(az.UP)do
if aQ or am[1]~='garden'then
local a,b=8+t%4*117,412+C(t/4)*40
local em=n.up and n.up[am[1]]local bU=({stove=g('–¢'),garden=g('˜'),furn=g('–ú'),power=g('˜'),pipes=g('ˆ')})[am[1]]d.box(a,b,113,37);if Q.up==am[1]then d.box(a+1,b+1,111,35);d.box(a+2,b+2,109,33)end
d.text(a+4,b+8,bU..(em and' ‚óè'or' $'..am[3]),105,17,true)d.hit(a,b,113,37,function()Q.up,Q.add=am[1],nil end,bU)t=t+1
end
end
local b=t>4 and 498 or 460
if Q.add and az.canAdd(n,Q.add)then
local o=az.addCost(m,Q.add)d.bold(16,b,Q.add==#p+1 and g('¯ —ç')or Q.add==1 and g('¿oDGÏÂ')or g('˝QA&—çŸC')..Q.add,448,21)
d.wrap(g('˛]‰=K&XqWQqyFE12H–ß√t=^UF«SCLZ.'),b+27,444,21,2)d.btn(8,b+76,464,56,g('⁄DGÊWQqs')..d.dollars(o),function()
local i=Q.add
if az.addRoom(n,m,i)then Q.f,Q.c,Q.add=i,#n.r[i],nil end
end)elseif Q.up then
local am
for M,O in ipairs(az.UP)do if O[1]==Q.up then am=O end end
d.bold(16,b,az.upName(am,m),448,21)d.wrap(d.upper(_(am[4]))..(am[5]and d.year<am[5]and g('H⁄SﬁÈ')..am[5]..g(' ')or'')..'.',b+27,444,21,2)
if n.up and n.up[am[1]]then d.text(16,b+90,g('–£ .'),448,19)else d.btn(8,b+76,464,56,g('¿G≈Bs$')..am[3],function()az.buildKey(am[1])end)end
else
local W=p[Q.f][Q.c]local y
for M,O in ipairs(az.ROOMS)do if O[1]==W then y=O end end
d.bold(16,b,az.roomName(W)..(#p>1 and g(' ¬∑ —ç ')..Q.f or''),448,21)d.wrap(y and d.upper(_(y[4]))..'.'or g('–ìyCDhfBuErJWH–†SF√ÕIU.'),b+27,444,21,2)
local dk=W=='work'and not n.tenant and n==ar.ownedHome[m]d.btn(8,b+76,dk and 228 or 464,56,y and g('˜OIYYÛO')or g('–ß√ÕIU?'),function()Q.pick=true end)if dk then d.btn(244,b+76,228,56,g('ˆN AJZ^s3 '),az.evening)end
local dr=az.roomIncome(n,r)d.text(16,b+142,dr>0 and g('˝QfL ’Û^ÌVﬁK$')..dr..g('È=Œı.')or aQ and g('–ó +  :  .')or g('˝eqJÊP*ADV^Òu.'),448,17)
end
d.bottom(d.go('estate'))end
Q.pen={frame=G,solid=F,shade=aM,rows=aV,ball=at,ring=ap,person=as,window=cb,plus=bg,DRAW=ay}Q.layout,Q.build,Q.BASE=bT,ch,K
P.reg('house',{reset=function()a2=nil;Q.h=nil end})
end
do
local d=P.V
local Q,an,bl,aa=d.House,d.Biz,d.Works,d.Iso
if not(Q and an and bl)then return end
local C,R,E,V,aI=P.math.fl,P.math.min,P.math.max,P.math.round,P.math.clamp
local aD=math.ceil
local g=d.L
local L,T=d.World,d.Town
local function _(D)return g(D[1],D[2])end
local v={f=1,c=1}d.Plant=v
local a0=Q.pen
local G,F,aM,aV,at,ap,as,cb,bg=a0.frame,a0.solid,a0.shade,a0.rows,a0.ball,a0.ring,a0.person,a0.window,a0.plus
local s,aA=aa.path,aa.mark
local da,c2=6,4
local c7={2,12,6,12,12,[9]=12}function v.limit(i)return c7[i.fmt]or 0 end
function v.has(i)return i~=nil and not i.illegal and c7[i.fmt]~=nil end
local dV={{'store',{'˜'},{'pÂÏ-5%'},{'pÂÏC&5%FSıÎe'},0.10},
{'office',{'˝'},{'L+ÈŒ'},{'‹ LNIJiıK&A˘A@B≈IiŒtyFSıÎ'},0.12},{'canteen',{'˜'},{' +6%, '},{'ıBJiıK&6% Feo^B‰Ûw&UIh'},0.10},
{'fix',{'–†'},{'VR[C«'},{'÷z+eOCYeUﬁR[Cuh='},0.12},{'power',{'˜'},{' '},{'pX j‰¡FWAtdËC=KU'},0.16},
{'lab',{'˝DzZ›'},{'˘ +$1'},{'Œ~+GC&$1FSıÎe'},0.18},{'dock',{'˙'},{'+‰Ï-50%'},{'+‰Ï[CFLÂQP^&5% y'},0.12},
{'show',{'ˆ'},{' +8%'},{'LÂQP^&8% yFSıÎ'},0.10},}local dY,d0={'store','office','canteen','fix','power','lab','dock'},{'store','office','canteen','show','dock'}
local cd={{'bread',{'–•  '},'loaf',0.10,0,1.15,1},{'meat',{'–ú  '},'sausage',0.14,1,1.05,1},{'fruit',{'˙[ˇBB—Ñz'},'apple',0.08,0,1.05,1},{'wear',{'˙'},'coat',0.16,2,0.9,1},
{'shoes',{'˙  '},'boot',0.16,2,0.85,1},{'ware',{'⁄’FZe›'},'pot',0.12,1,0.95,1},{'toys',{'–òzBBO'},'ball',0.12,1,0.85,2},{'beauty',{'˛BBMN'},'bottle',0.16,3,0.75,2},
{'furn',{'–ú'},'chair',0.22,4,0.65,2},{'tech',{'„EBOT'},'radio',0.28,5,0.7,2,1925},{'jewel',{'–ßfByZ'},'watch',0.34,7,0.5,3},{'cafe',{'–ë—Ñ'},'cup',0.14,1,1,1},
}local dZ={{'pot','radiator','tool'},{'roll','coat','boot'},{'crate','chair','roll'},{'loaf','can','bottle'},{'battery','radio','wheel'}}local aF,al={},{}for M,y in ipairs(cd)do aF[y[1]]=y end
for M,y in ipairs(dV)do al[y[1]]=y end
local bz={a=1,b=2,c=3}
local dX={{1,1,0,1,1,0.04,0},{1,1.4,0,1,1.5,0.30,1870},{1,0.9,3,1,1,0.38,1860},{0.5,1.6,0,1,2,0.85,1955},}local d1={{1,1,0,1,1,0.04,0},{1,1,1,1.05,1,0.22,1880},{0.5,1.15,0,1.2,1.3,0.45,1950}}local c4={{{'–ì€BYWM'},{'–¢T…C‰Í'},{'–¢…C‰Í'},{'–õO~ŸLÍ'}},
{{'–†…C‰Í'},{'–úOÕÍC‰Í'},{'–£…C‰Í'},{'–¢T˘Í^WN'}},{{'ˆN‰BB@'},{'¿'},{'˜Z…C‰Í'},{'–õO~JG'}},
{{'¿BB·…'},{'¿G“CW'},{'–úu…C·…'},{'–õO~G”e'}},{{'˜ '},{'¯œZ…C‰Í'},{'˜hfZV^Í'},{'˜G…^WN'}},
}local d2={{'¿'},{'ˆSofBT'},{'˜œ÷eO'}}function v.gears(i)return an.retail(i)and d1 or dX end
function v.gearName(i,t)return _((an.retail(i)and d2 or c4[i.prof or 1]or c4[1])[t])end
local function ba(u)local e,c=u:match('^(%a+)(%d*)$');return e,tonumber(c)or 1 end
v.split=ba
function v.works(e)return bz[e]~=nil or aF[e]~=nil end
function v.name(i,e)if e=='empty'then return g('¿ÓCLˇO')end
if bz[e]then local k=an.branchDef(i.prof or 1);return(d.ru and k[6]or k[7])[bz[e]]end
return _((aF[e]or al[e])[2])end
local d3={'ware','wear','furn','bread','tech'}local function bh(i)return an.FORMATS[i.fmt][4]end
function v.rooms(i)if i.r then return i.r end
local t,p=aI(i.level or 1,1,5),{{}}if i.fmt==9 then p={{'bread1','ware1','show'},{'wear1','shoes1','office'}}
elseif an.retail(i)then
local b2=d3[i.prof or 1]if b2=='tech'and d.year<1925 or i.fmt==1 and b2=='furn'then b2='ware'end
p[1][1]=b2.. 1
for M,y in ipairs(cd)do if#p[1]<t and y[1]~=b2 and y[7]==1 then p[1][#p[1]+1]=y[1].. 1 end end
else for e=1,t do p[1][e]=({'a','b','c','a','b'})[e].. 1 end end
i.r=p
if not an.retail(i)then i.ext=i.ext or t-1 end
v.sync(i)return p
end
function v.total(i)local t=0;for M,p in ipairs(v.rooms(i))do t=t+#p end;return t end
function v.sync(i)local t=0
for M,p in ipairs(i.r)do for M,u in ipairs(p)do if v.works(ba(u))then t=t+1 end end end
i.level=E(1,t);i.st=nil
end
function v.stats(i)local p=v.rooms(i)local r=L.Cities()[i.cid]local cD=r and r.class or 1
if i.st and i.st.y==d.year and i.st.cl==cD then return i.st end
local y,c3=an.FORMATS[i.fmt],v.gears(i)local u={y=d.year,cl=cD,slots=0,cap=0,dem=0,val=0,n=0,kinds=0,wear=0,total=0}
local bL,cA={},{}for M,aq in ipairs(p)do for M,O in ipairs(aq)do
local e,c=ba(O)u.total=u.total+1
if v.works(e)then
local q,bS=c3[c]or c3[1],aF[e]u.n=u.n+1
bL[e]=(bL[e]or 0)+1
if bL[e]==1 then u.kinds=u.kinds+1 end
local cC=y[5]*y[6]*q[2]u.slots=u.slots+E(1,aD(y[5]*q[1]))
u.cap=u.cap+cC
local cZ=cC*q[4]*E(0.35,1-0.09*(u.n-1))*(bL[e]>1 and(bS and 0.6 or 0.9)or 1)if bS then cZ=cZ*bS[6]*(cD<bS[7]and 0.5 or 1)end
u.dem=u.dem+cZ
u.val=u.val+cC*(q[3]+(bS and bS[5]or 0))u.wear=u.wear+q[5]else cA[e]=(cA[e]or 0)+1 end
end end
local function f(e,ah)return R(cA[e]or 0,ah)end
u.val=V(u.val/E(1,u.cap))+(an.retail(i)and 0 or(u.kinds-1))+f('lab',2)u.dem=u.dem*(1+0.08*f('show',2)+0.05*f('dock',1))u.work=1+0.06*f('canteen',1)u.calm=1-0.33*f('canteen',1)u.wear=u.wear/E(1,u.n)*(f('fix',1)>0 and 0.5 or 1)
u.raw=1-0.05*f('store',2)u.del=f('dock',1)>0 and 0.5 or 1
u.power=f('power',1)>0
u.order=2*f('office',2)u.teams=an.retail(i)and aD(u.n/3)or u.n
u.keep=E(0,u.total-1)*E(1,V(y[11]*0.25))i.st=u
return u
end
function v.line(i)local ai,bL={},{}for M,aq in ipairs(v.rooms(i))do for M,O in ipairs(aq)do local e=ba(O);if v.works(e)and not bL[e]then bL[e]=true;ai[#ai+1]=v.name(i,e)end end end
return table.concat(ai,', ')end
local function bp(i)return d.person.cash+E(0,i.cash)end
local function dN(i,t,aR)if bp(i)<t then d.err=g('¯ ')..d.dollars(t)..g('ÈTCBWPC≈.');return false end
return P.tx(function()an.payFrom(i,t);aR();v.sync(i);return true end)end
local function bj(i,e)if bz[e]then return 0.10+0.05*bz[e]end
return aF[e]and aF[e][4]or al[e][5]end
function v.roomCost(i,e)return E(6,V(bh(i)*bj(i,e)))end
function v.gearCost(i,c)return E(5,V(bh(i)*v.gears(i)[c][6]))end
function v.setRoom(i,f,o,e)local aq=v.rooms(i)[f]if not aq or not aq[o]or not(v.works(e)or al[e])then return false end
local ct=ba(aq[o])if ct==e then return false end
if aF[e]and aF[e][8]and d.year<aF[e][8]then d.err=g('–¢WÁˇ¡ j∆’ıH¿XSCE')..aF[e][8]..g(' .');return false end
if v.works(ct)and not v.works(e)and v.stats(i).n<=1 then d.err=g('–≠√Lu=C≈FCŒEpJQeU.');return false end
return dN(i,v.roomCost(i,e),function()aq[o]=v.works(e)and e.. 1 or e end)
end
function v.setGear(i,f,o,c)local aq=v.rooms(i)[f]local e,ct=ba(aq and aq[o]or'empty')local q=v.gears(i)[c]if not v.works(e)or not q or ct==c then return false end
if d.year<q[7]then d.err=g('–¢WÁ÷z+eO~ˇ¡ UH¿XSCE')..q[7]..g(' .');return false end
return dN(i,v.gearCost(i,c),function()aq[o]=e..c;i.cond=R(10,i.cond+1)d.log(g('˛'),i.name..': '..d.lower(v.gearName(i,c))..', '..d.lower(v.name(i,e))..'.')end)end
function v.canAdd(i,f)local p=v.rooms(i)if v.total(i)>=v.limit(i)or i.b then return false end
if f==#p+1 then return f<=c2 and v.limit(i)>2 end
return p[f]~=nil and#p[f]<(f==1 and da or#p[f-1])end
function v.job(i,f)local t=v.total(i)local o=V(bh(i)*0.36*(1+0.12*(t-1))*(f>1 and 1.15 or 1))local k=i.b
if k then return{cid=i.cid,i=2000+i.id,a='sec',fid=i.id,fl=k.fl,mw=E(1,aD(k.mw)),mat=0}end
return{cid=i.cid,i=2000+i.id,a='sec',fid=i.id,fl=f,mw=E(3,V(o*0.5/bl.wage(i.cid))),mat=V(o*0.3)}end
function v.begin(A,Z)local i=bl.firm(A.fid)if not i or not i.b and not v.canAdd(i,A.fl)then return false end
local aX=Z.crew and A.mat or Z.first
if bp(i)<aX then return false,g('¯ ')..d.dollars(aX)..'.'end
if Z.crew and Z.crew>(i.workers or 0)-bl.away(i)then return false,g('˜[X… J U.')end
return P.tx(function()an.payFrom(i,aX)
local j={k='shop',f=i.id,fl=A.fl,mw=A.mw}if Z.crew then j.cw={f=i.id,n=Z.crew};j.w=bl.crewWeeks(A.mw,Z.crew)else local b7=Z.price-Z.first;j.w=Z.weeks;j.ct={n=_(Z.name),p=Z.n,r=b7,q=aD(b7/Z.weeks),d=Z.late,s=Z.scam,e=Z.early,t=Z.weeks}end
i.b=j
d.log(g('˜'),i.name..g('*YQAÌDGTF=Œ*')..j.w..'.')return true
end)end
local function dC(i,f,c0)local p=v.rooms(i)if f>1 and(not p[f-1]or#(p[f]or{})>=#p[f-1])then f=1 end
p[f]=p[f]or{}
p[f][#p[f]+1]=c0
v.sync(i)end
function v.grow(i)local p=v.rooms(i)if v.total(i)>=v.limit(i)then return false end
local aH={}for M,aq in ipairs(p)do for M,O in ipairs(aq)do aH[ba(O)]=true end end
local e=not aH.a and'a'or not aH.b and'b'or not aH.c and'c'or'a'
if an.retail(i)then e='bread';for M,y in ipairs(cd)do if not aH[y[1]]and y[7]==1 then e=y[1];break end end end
for f=1,c2 do if f==#p+1 or p[f]and#p[f]<(f==1 and da or#p[f-1])then dC(i,f,e.. 1);return true end end
end
function v.shrink(i)local p=v.rooms(i)if v.total(i)<2 then return end
local bX=p[#p]local e=ba(bX[#bX])if v.works(e)and v.stats(i).n<=1 then return end
table.remove(bX);if#bX==0 then p[#p]=nil end
v.sync(i)end
local function c_(M,aY)for M,i in ipairs(an.firms)do
if i.b and i.cond>0 and bl.tick(i.cid,i.b,aY)then
dC(i,i.b.fl,'empty');i.b=nil
i.lastEvent=g('¿oDGÏdZeH–†SF√t=^U.')d.log(g('˜'),i.name..g('*ÌDGÏdZe.'))if aY and not aY.stopReason then aY.stopReason=i.name..g('*ÌDGÏdZe.')end
end
end
end
local ag={}function ag.loaf(a,b)s({a,b,a,b-4,a+2,b-7,a+8,b-7,a+10,b-4,a+10,b,a,b});s({a+3,b-6,a+4,b-3});s({a+6,b-6,a+7,b-3})end
function ag.sausage(a,b)for e=0,1 do F(a+1+e*5,b-9,3,8)end;s({a,b-11,a+10,b-11})end
function ag.apple(a,b)at(a+4,b-3,3);s({a+4,b-6,a+6,b-9})end
function ag.coat(a,b)s({a+3,b-10,a+7,b-10,a+10,b-6,a+8,b-5,a+8,b,a+2,b,a+2,b-5,a,b-6,a+3,b-10});s({a+5,b-10,a+5,b})end
function ag.boot(a,b)F(a+1,b-9,4,7);F(a+1,b-3,9,3)end
function ag.pot(a,b)F(a+1,b-6,8,6);s({a-1,b-5,a+11,b-5});s({a+1,b-8,a+8,b-8,a+5,b-8,a+5,b-10})end
function ag.ball(a,b)ap(a+5,b-5,4);s({a+1,b-5,a+9,b-5})end
function ag.bottle(a,b)for e=0,1 do G(a+e*6,b-6,4,6);s({a+2+e*6,b-6,a+2+e*6,b-10})end end
function ag.chair(a,b)s({a+1,b,a+1,b-10,a+2,b-10,a+2,b-5,a+8,b-5,a+8,b,a+7,b,a+7,b-4,a+2,b-4,a+2,b})end
function ag.radio(a,b)G(a,b-8,11,8);ap(a+4,b-4,2);s({a+8,b-6,a+8,b-2})end
function ag.watch(a,b)ap(a+5,b-5,5);s({a+5,b-8,a+5,b-5,a+7,b-4})end
function ag.cup(a,b)G(a+1,b-5,6,5);s({a+7,b-4,a+9,b-4,a+9,b-1,a+7,b-1});s({a+3,b-7,a+4,b-10})end
function ag.radiator(a,b)for e=0,3 do s({a+e*3,b,a+e*3,b-9,a+e*3+1,b-9,a+e*3+1,b})end;s({a,b-8,a+10,b-8});s({a,b-2,a+10,b-2})end
function ag.tool(a,b)F(a,b-10,9,4);F(a+3,b-6,2,6)end
function ag.roll(a,b)ap(a+3,b-4,4);s({a+3,b-8,a+10,b-8,a+10,b,a+3,b})end
function ag.crate(a,b)G(a,b-9,10,9);s({a,b-9,a+10,b});s({a,b,a+10,b-9})end
function ag.can(a,b)for e=0,1 do G(a+e*6,b-8,5,8);F(a+e*6,b-6,5,3)end end
function ag.battery(a,b)G(a,b-7,10,7);F(a+1,b-9,3,2);F(a+7,b-9,3,2);s({a,b-4,a+10,b-4})end
function ag.wheel(a,b)ap(a+5,b-5,5);at(a+5,b-5,1)end
local function cT(a,h,b,a8,t,eC)local aO=14
t=R(t or 9,C((h-6)/aO))local f=a+h-t*aO
for e=0,t-1 do if(e+(eC or 1))%4~=0 then ag[a8](f+e*aO,b-1)end end
s({f-2,b,a+h-2,b});s({f-2,b+1,a+h-2,b+1})
end
local bA={}bA[1]={function(a,h,r,c)s({a+6,c-28,a+10,r,a+18,r,a+22,c-28,a+6,c-28});G(a+4,c-14,20,14);aV(a+5,c-13,18,12,4)s({a+8,c-14,a+11,c-21,a+13,c-16,a+16,c-23,a+20,c-14})local q=a+R(h-18,44);F(q-2,c-14,16,3);F(q+2,c-11,7,5);F(q-1,c-6,13,6);as(q-10,c)
end,function(a,h,r,c)local k=R(h-18,40)G(a+3,c-34,k,34);for e=1,C(k/5)-1 do s({a+3+e*5,c-32,a+3+e*5,c-13})end
F(a+1,c-35,k+4,3);F(a+1,c-14,k+4,4);aM(a+4,c-24,k-2,10,2);as(a+k+11,c-1,true)end,function(a,h,r,c)local k=R(h-14,44)
F(a+2,c-16,k,3);s({a+5,c-13,a+5,c,a+8,c-13});s({a+k-2,c-13,a+k-2,c,a+k-5,c-13})G(a-1+6,c-21,k-2,4);s({a+22,c-21,a+32,c-33,a+37,c-30,a+28,c-21,a+26,c-23});as(a+k+7,c)end,function(a,h,r,c)s({a+2,c,a+2,c-22,a+6,c-29,a+15,c-32,a+24,c-29,a+28,c-22,a+28,c,a+2,c});s({a+9,c-6,a+9,c-15,a+15,c-19,a+21,c-15,a+21,c-6,a+9,c-6});aM(a+10,c-14,10,7,2)
s({a+13,c-32,a+13,r});s({a+17,c-32,a+17,r})if h>56 then local q=a+h-20;s({q,c,q-2,c-8,q,c-17,q+14,c-17,q+16,c-8,q+14,c,q,c});s({q-1,c-5,q+15,c-5});s({q-1,c-12,q+15,c-12})end
as(a+35,c)end,function(a,h,r,c)local k=R(h-6,54)F(a+3,c-15,k,3);s({a+6,c-12,a+6,c});s({a+k,c-12,a+k,c})
for e=0,2 do ap(a+22+e*5,c-20,4)end
s({a+k-6,c-15,a+k-6,c-28,a+k-14,c-32,a+k-18,c-26,a+k-11,c-26,a+k-14,c-32});as(a+12,c-1,true)end,}bA[2]=function(a,h,r,c,k)local q=a+R(h-12,46)F(a+2,r+5,h-6,2);ap(a+14,r+6,6);ap(a+14,c-20,6)s({a+8,r+6,a+8,c-20});s({a+20,r+6,a+20,c-20})
F(a+5,c-13,40,4);F(a+7,c-9,5,9);F(a+37,c-9,5,9)G(a+8,c-26,13,13)if k==2 then for e=0,4 do s({a+24+e*4,c-13,a+24+e*4,c-25})end;s({a+22,c-25,a+42,c-25})elseif k==3 then ap(a+32,c-15,8);for e=0,5 do local f=e*1.05;s({a+32+8*math.cos(f),c-15+8*math.sin(f),a+32+10*math.cos(f+0.3),c-15+10*math.sin(f+0.3)})end
elseif k==4 then s({a+24,c-13,a+24,c-25,a+28,c-30,a+38,c-30,a+42,c-25,a+42,c-13});ap(a+33,c-21,3);s({a+33,c-30,a+33,c-36,a+37,c-36})else F(a+21,c-21,12,2);G(a+33,c-24,8,11)end
if h>58 then as(a+h-9,c)end
end
bA[3]=function(a,h,r,c,k)
local o=a+10
F(o-3,c-38,6,34);F(o-7,c-4,26,4);G(o+3,c-37,15,10);F(o+9,c-27,3,7);F(o+2,c-15,18,3);ap(o+22,c-32,4)if k==2 then aV(o+4,c-36,13,8,2)elseif k==4 then ap(o+11,c-18,5)else F(o+7,c-19,8,4)end
if h>50 then as(o+32,c-1,true)end
if h>70 then G(a+h-14,c-22,12,22);s({a+h-14,c-15,a+h-2,c-15});s({a+h-14,c-8,a+h-2,c-8})end
end
bA[4]=function(a,h,r,c,k,a8)F(a+2,c-14,h-5,2);F(a+2,c-7,h-5,2)for e=0,C((h-8)/9)-1 do ap(a+7+e*9,c-9,2)end
s({a+6,c-5,a+6,c});s({a+h-8,c-5,a+h-8,c})
for e=0,C((h-26)/17)do ag[a8](a+4+e*17,c-15)end
local q=a+h-12
G(q-4,r+6,12,8);s({q+2,r+14,q+2,r+22,q-5,c-26,q-8,c-22,q-5,c-26,q-1,c-23})end
local w={}w[1]=function(a,h,r,c,a8)local k=R(h-6,46)as(a+k-8,c-10);G(a+7,c-23,9,3);s({a+12,c-20,a+12,c-17})
F(a+3,c-17,k,2);aV(a+4,c-14,k-2,14,5);G(a+4,c-15,k-2,15)end
w[2]=function(a,h,r,c,a8)local k=R(h-5,62)as(a+k-5,c-10);G(a+k-22,c-25,10,8);s({a+k-22,c-25,a+k-19,c-29,a+k-12,c-29,a+k-12,c-25})G(a+3,c-17,k,17);s({a+3,c-4,a+3+k,c-4})
for e=0,C((k-6)/15)-1 do ag[a8](a+7+e*15,c-5)end
end
w[3]=function(a,h,r,c,a8)local k=h-22
for H=0,1 do for e=0,C(k/14)-1 do ag[a8](a+5+e*14,c-4-H*15)end;s({a+3,c-3-H*15,a+3+k,c-3-H*15})end
s({a+2,c,a+2,c-32,a+4+k,c-32,a+4+k,c})as(a+h-7,c);s({a+h-17,c-11,a+h-15,c-4,a+h-11,c-4,a+h-10,c-11,a+h-17,c-11})
end
local bb={}function bb.store(a,h,r,c,u)for H=0,2 do for e=0,C((h-6)/13)-1 do if(e*2+H+u)%5~=0 and not(H==2 and e%2==1)then G(a+3+e*13,c-12-H*13,12,12);s({a+3+e*13,c-7-H*13,a+15+e*13,c-7-H*13})end end end
end
bb.office=a0.DRAW.office
function bb.canteen(a,h,r,c,u)
for e=0,h>60 and 1 or 0 do local q=a+6+e*34;as(q,c-1,true);F(q+9,c-13,14,2);s({q+16,c-11,q+16,c});ag.cup(q+11,c-14)end
s({a+h-12,c-20,a+h-3,c-20});cb(a+C(h/2)-8,r+6,16,14)end
function bb.fix(a,h,r,c,u)a0.DRAW.work(a,h,r,c,u);if h>58 then as(a+h-7,c)end
end
function bb.power(a,h,r,c,u)local o=a+18
ap(o,c-18,15);ap(o,c-18,12);at(o,c-18,2)for e=0,2 do local f=e*1.05;s({o-12*math.cos(f),c-18-12*math.sin(f),o+12*math.cos(f),c-18+12*math.sin(f)})end
s({o,c-18,a+h-22,c-16});G(a+h-24,c-23,20,14);F(a+h-26,c-9,24,9);s({a+h-8,c-23,a+h-8,r});s({a+h-12,c-23,a+h-12,r})
end
function bb.lab(a,h,r,c,u)for e=0,h>62 and 1 or 0 do local q=a+4+e*36;s({q+12,c,q+17,c-14,q+22,c});s({q+8,c-12,q+24,c-32,q+28,c-28,q+12,c-8,q+8,c-12});s({q+14,c-16,q+22,c-26,q+23,c-21});as(q+3,c)end
end
function bb.dock(a,h,r,c,u)G(a+h-34,c-40,32,40);aV(a+h-33,c-39,30,13,4)
ag.crate(a+h-29,c-1);ag.crate(a+h-17,c-1);ag.crate(a+h-23,c-11);as(a+h-44,c)if h>62 then ag.crate(a+4,c-1);ag.crate(a+4,c-11)end
end
function bb.show(a,h,r,c,u)G(a+3,r+8,h-8,c-r-16);s({a+8,r+30,a+22,r+12});s({a+13,r+32,a+27,r+14})
ag.coat(a+14,c-12);at(a+19,c-25,2);s({a+19,c-12,a+19,c-9});ag.chair(a+h-26,c-9);s({a+3,c-9,a+h-5,c-9})s({a+h-12,r+8,a+h-12,r+14,a+h-16,r+18,a+h-8,r+18,a+h-12,r+14})end
bb.empty=a0.DRAW.empty
local K,cx=404,88
local a2
local function bT(i)
local p=v.rooms(i)local ax=0
for M,aq in ipairs(p)do ax=E(ax,#aq)end
local J=R(90,C(336/ax))local U=R(76,C((K-cx-54)/#p))return p,ax,J,U,240-C(ax*J/2)end
local function bX(i,a,h,b,ez)if ez then
local t=E(1,V(h/45))
local u=h/t
local n=a+h-20
F(n,b-60,11,60);F(n-2,b-62,15,3)if i.cond>0 and not i.conserved then for e=0,2 do ap(n+10+e*9,b-66-e*5,4+e)end end
aA({n-2,b-62,n+13,b-62,n+13,b,n-2,b})for e=0,t-1 do
local f=a+e*u
s({f,b,f,b-22,f+u,b,f,b});for q=1,3 do s({f+3,b-3-q*4,f+u*(1-(3+q*4)/22)-3,b-3-q*4})end
s({f+1,b-22,f+1,b});aA({f,b,f,b-22,f+u,b})end
F(a-4,b-2,h+8,4)else
local k=R(h+6,150)local f=a+C((h-k)/2)G(f,b-30,k,20);G(f+2,b-28,k-4,16);s({f+10,b-10,f+10,b-4});s({f+k-10,b-10,f+k-10,b-4})F(a-5,b-4,h+10,5);s({a-2,b-7,a+h+2,b-7})
end
end
local function ch(i)local p,ax,J,U,af=bT(i)local bM=an.retail(i)aa.begin(0,84,479,424,1,0,0,K)aa.at(0,0)for f=#p,1,-1 do
local ae=K-(f-1)*U
local Y=ae-U
for o,O in ipairs(p[f])do
local a,e,t=af+(o-1)*J,ba(O)local u=i.id*3+f*5+o*3
local x,h,r,c=a+5,J-9,Y+4,ae-5
if i.cond<5 then local q=a+8+u*7%(J-24);s({q,Y+4,q+5,Y+12,q+1,Y+18,q+7,Y+27})end
if bz[e]then
local a8=dZ[i.prof or 1][bz[e]]if t==1 then bA[1][i.prof or 1](x,h,r,c)elseif t==4 then bA[4](x,h,r,c,i.prof,a8)else bA[t](x,h,r,c,i.prof)end
if U>60 then cT(x+h-(t==4 and 30 or 44),t==4 and 14 or 44,r+18,a8,t==4 and 0 or 3,0)end
elseif aF[e]then
w[t](x,h,r,c,aF[e][3])if t<3 then if U>58 then cT(x,h,r+14,aF[e][3],9,u);end;cT(x,h,r+(U>58 and 29 or 14),aF[e][3],9,u+2)end
else bb[e](x,h,r,c,u)end
if not bM then s({a+4,ae-4,a+J-4,ae-4})else local l={};for q=0,C((J-8)/8)do local D=a+4+q*8;for M,eO in ipairs({D,ae-4,D,ae-1,D,ae-4})do l[#l+1]=eO end end;s(l)end
F(a-(o==1 and 2 or 1),Y,o==1 and 5 or 3,U)if o==#p[f]then F(a+J-2,Y,5,U)end
F(a-2,ae-1,J+5,3)if f==#p or o>#p[f+1]then F(a-2,Y-1,J+5,4)end
aA({a,Y,a+J,Y,a+J,ae,a,ae})end
local a_=p[f+1]and#p[f+1]or 0
if f<#p and#p[f]>a_ then local l,k=af+a_*J+4,af+#p[f]*J;s({l,Y-9,k,Y-9,k,Y-2});s({l,Y-5,k,Y-5})end
end
bX(i,af,#p[#p]*J,K-#p*U,not bM)if i.b then
local t=i.b.fl
local a=af+#(p[t]or{})*J+6
local b=K-(t-1)*U
if a+46<478 then s({a,b,a,b-56});s({a+40,b,a+40,b-56});for e=1,3 do s({a-3,b-e*17,a+43,b-e*17})end;s({a,b,a+40,b-17,a,b-34,a+40,b-51});F(a+8,b-22,16,4)end
end
s({14,K,14,K-62,24,K-66,24,K-62})aa.tree(466,0,52)if af>70 then if bM then aa.tree(44,0,46,true)else local c=K;at(28,c-4,4);at(58,c-4,4);G(38,c-26,28,18);aV(39,c-25,26,16,6);s({20,c-5,20,c-14,25,c-22,37,c-22,37,c-5,20,c-5})end end
s({0,K+1,479,K+1});s({0,K+2,479,K+2})aa.hatch(0,K+4,479,K+4,470,K+18,-9,K+18,9)return aa.tidy(16)end
local function S(i)local r={i.id,i.cond<5 and 1 or 0,i.conserved and 1 or 0,d.year,i.b and i.b.fl or 0}for M,aq in ipairs(v.rooms(i))do r[#r+1]=table.concat(aq,',')end
return table.concat(r,';')end
function v.open(i)v.h=nil;for t,O in ipairs(an.firms)do if O==i then an.selIdx=t end end;d.err=nil;d.screen='plant'end
local function dJ()local i=an.firms[an.selIdx];return v.has(i)and i or nil end
local function cR()local i=dJ()
if not i then d.screen='business';return end
local p,ax,J,U,af=bT(i)if v.h~=i.id then v.h,v.f,v.c,v.add=i.id,1,1,nil end
v.f=aI(v.f,1,#p);v.c=aI(v.c,1,#p[v.f])local bM=an.retail(i)d.header(i.name,L.title(L.Cities()[i.cid])..g(' sLˇO^')..v.total(i)..g('  ')..v.limit(i)..g(' s÷z+eOC')..i.cond..'/10')
local e=S(i)if not a2 or a2.k~=e then a2={k=e,out=ch(i)}end
local bf=d.oy
d.oy=0
aa.show(a2.out)if bM then d.bold(af+C(#p[#p]*J/2)-73,K-#p*U-29,i.fmt==9 and g('–£¯–òˆ–ï–†–ú–ê–ì')or g('–ú–ê–ì–ê–ó–ò¯'),146,15,true)end
for f,aq in ipairs(p)do for o in ipairs(aq)do
local a,b=af+(o-1)*J,K-f*U
if not v.add and f==v.f and o==v.c then for q=3,5 do d.box(a+q,b+q,J-2*q,U-2*q)end end
d.hit(a,b,J,U,function()v.f,v.c,v.add=f,o,nil end,'section '..f..':'..o)end end
if i.cond>0 then for f=1,#p+1 do if v.canAdd(i,f)then
local t=p[f]and#p[f]or 0
local a,b=af+t*J+(f==1 and 8 or C(J/2)-18),K-f*U+C(U/2)-18
if f==#p+1 then a,b=af-46>4 and af-46 or 6,E(88,K-#p*U-38)elseif f==1 then a=R(438,a)end
bg(a,b,function()v.add=f end)end end end
d.oy=bf
local b=412
local u=v.stats(i)local W,c=ba(p[v.f][v.c])
if v.add and v.canAdd(i,v.add)then
local A=v.job(i,v.add)d.bold(16,b,v.add==#p+1 and g('¯ —ç')or v.add==1 and g('¿oDGÏÂ')or g('¿oDGÏ&—çŸC')..v.add,448,21)d.wrap(g('⁄DGKLB@BeBJH–ß√Ÿ]UF«SFWApWQ.'),b+28,444,21,2)
d.btn(8,b+80,464,54,g('ˆJIDGSP^sWE')..d.dollars(bl.usual(i.cid,A)),function()bl.tender(A)end)else
d.bold(16,b,v.name(i,W)..(#p>1 and g(' ¬∑ —ç ')..v.f or''),448,21)local cY
if v.works(W)then
local q,y=v.gears(i)[c],an.FORMATS[i.fmt]cY=v.gearName(i,c)..g('H–ú≈*')..E(1,aD(y[5]*q[1]))..g('F“wE')..V(y[5]*y[6]*q[2])..g('È=Œı.')..(aF[W]and(L.Cities()[i.cid].class or 1)<aF[W][7]and g(' –ìË MFNK».')or'')
else cY=al[W]and d.upper(_(al[W][4]))..'.'or g('–ìyCDhfB—çH–†SF√ÕIU.')end
d.wrap(cY,b+28,444,21,2)local dQ=v.works(W)d.btn(8,b+80,dQ and 228 or 464,54,W=='empty'and g('–ß√ÕIU?')or g('¯'),function()v.mode='room';d.screen='plant_pick'end)
if dQ then d.btn(244,b+80,228,54,g('˙z+eO'),function()v.mode='gear';d.screen='plant_pick'end)end
end
if i.b then
local dO=i.b.st or i.b.cw and i.b.cw.n<1
d.text(16,b+146,dO and g('˜GÏÓS.')or g('˜GSﬁH˙DMI=Œ*')..i.b.w..(i.b.ct and i.b.ct.r>0 and g('Fˇ¡ pQÊ')..d.dollars(i.b.ct.r)or'')..'.',448,18)
if dO then d.btn(268,b+138,204,42,g('¯ ı'),function()bl.tender(v.job(i,i.b.fl))end)end
else d.text(16,b+146,g('ˆÙÁ≈ ~J ')..u.slots..g('FYÏw˘hC$')..u.val..'.',448,18)end
local ev=(i.hasManager and({2,3,12})[i.mgrTier]or 1)+u.order
d.wrap(u.teams>ev and g('˙VqjuS*NUÎUI“zÍH¯h Jıˇ^@BWZJ.')or bM and g('„…CiŒf∆’ıKyFÛ]XYW“.')or g('„…CŒ~LO‡ıK˘hFXYW“ dË N¡Kh.'),b+172,444,20,2)
d.btn(8,b+218,228,52,g('¯A“‰Â'),function()if d.Trip then d.Trip.owner(i)end end)if bM then d.btn(244,b+218,228,52,g('˝  ı'),function()d.open('business',1)end)else d.btn(244,b+218,228,52,g('–ó '),function()T.showFirm(i)end)end
d.bottom(function()d.open('business',1)end)end
local function ex()local i=dJ()if not i then d.screen='business';return end
local aq=v.rooms(i)[v.f]local O=aq and aq[v.c]if not O then d.screen='plant';return end
local W,c=ba(O)local b1=d.go('plant')if v.mode=='gear'and v.works(W)then
d.header(g('˙z+eO'),v.name(i,W))local b=78
for t,q in ipairs(v.gears(i))do
local ep=d.year<q[7]d.card(8,b,464,116)d.bold(18,b+8,v.gearName(i,t),440,20)local ai=V((q[2]-1)*100)local r={}if ai~=0 then r[#r+1]=g(' ')..(ai>0 and'+'or'')..ai..'%'end
if q[1]<1 then r[#r+1]=g('ıR[Ch')end
if q[3]>0 then r[#r+1]=g('˘ +$')..q[3]end
if q[4]>1 then r[#r+1]=g(' +')..V((q[4]-1)*100)..'%'end
if q[5]>1 and#r<3 then r[#r+1]=g('VrD«')end
d.wrap(#r>0 and d.upper(table.concat(r,', '))..'.'or g('˛¡EB∆ÓH–õQÎ=Û.'),b+34,440,18,2)if t==c then d.text(18,b+84,g('˜ZKÙ·'),440,18)elseif ep then d.text(18,b+84,g('⁄SﬁÈ')..q[7]..g(' '),440,18)
else d.btn(264,b+70,200,42,g('˝Ês')..d.dollars(v.gearCost(i,t)),function()if v.setGear(i,v.f,v.c,t)then d.screen='plant'end end)end
b=b+124
end
d.wrap(g('˜ŸGC÷z+eOC¡K&»H¿QK TfŒFLZ] WPT.'),b+4,444,21,2)
d.bottom(b1);return
end
d.header(g('–ß√ÕIU?'),g('TABWP¡*')..d.dollars(bp(i)))local av={}if an.retail(i)then for M,y in ipairs(cd)do av[#av+1]={y[1],y[8]and d.year<y[8]and g(' ')..y[8]..g(' ')or(L.Cities()[i.cid].class or 1)<y[7]and g('dË M')or y[5]>0 and g('+GC&$')..y[5]or g('NKT^h')}end
else for M,e in ipairs({'a','b','c'})do av[#av+1]={e,g('˘')}end end
for M,e in ipairs(an.retail(i)and d0 or dY)do av[#av+1]={e,_(al[e][3])}end
for H,y in ipairs(av)do
local a,b=8+(H-1)%2*234,76+C((H-1)/2)*67
d.card(a,b,230,61,function()if y[1]==W or v.setRoom(i,v.f,v.c,y[1])then d.screen='plant'end end)
d.bold(a+10,b+7,v.name(i,y[1]),212,18)d.text(a+10,b+34,(y[1]==W and g('')or d.dollars(v.roomCost(i,y[1])))..' ¬∑ '..y[2],212,16)end
d.bottom(b1)end
P.reg('plant',{reset=function()a2=nil;v.h=nil end,week_end=c_,extra=function()
local ai={}for M,i in ipairs(an.firms)do if i.r then ai[i.id]={r=i.r,b=i.b,x=i.ext,d=i.deal}end end
return{f=ai}end,setExtra=function(a)for M,i in ipairs(an.firms)do local f=a.f and a.f[i.id];if f then i.r,i.b,i.ext,i.deal=f.r,f.b,f.x,f.d;v.sync(i)end end
end,
screens={plant=cR,plant_pick=ex},})
end
do
local d=P.V
local aa=d.Iso
local C,R,E,V,eP=P.math.fl,P.math.min,P.math.max,P.math.round,P.math.abs
local g=d.L
local s,aA=aa.path,aa.mark
local ao={}d.Pen=ao
local aN,a5,bV=math.sin,math.cos,math.pi
local cm,b6={},{}
function ao.show(S,af,Y,by,ae,aR,b_)local ai=cm[S]if not ai then
b_=b_ or{0.5,0.5,0,0}aa.begin(af,Y,by,ae,b_[1],b_[2],b_[3],b_[4]);aa.at(0,0)local es=aa.lod;aa.lod=0
aR()aa.lod=es
ai=aa.tidy(14);aa.out={}cm[S]=ai;b6[#b6+1]=S
if#b6>4 then cm[table.remove(b6,1)]=nil end
end
if d.dry then return end
aa.show(ai)end
function ao.forget()cm,b6={},{}end
local function bc(a,b,h,n)s({a,b,a+h,b,a+h,b+n,a,b+n,a,b});aA({a,b,a+h,b,a+h,b+n,a,b+n})end
local function cU(l,eI)
for M=1,eI or 2 do
local q,t={},#l
for e=1,t,2 do
local f,k=l[e],l[e+1];local o,y=l[e+2]or l[1],l[e+3]or l[2]local ah=#q;q[ah+1],q[ah+2],q[ah+3],q[ah+4]=f*0.75+o*0.25,k*0.75+y*0.25,f*0.25+o*0.75,k*0.25+y*0.75
end
l=q
end
return l
end
local function aV(l,aO,dz,aK)
local cM,cI=1e9,-1e9
for e=2,#l,2 do cM=R(cM,l[e]);cI=E(cI,l[e])end
local bv,au,dg={},false,0
local function ai()if#bv>=4 then s(bv)end;bv={}end
for b=C(cM)+1,C(cI),aO do
local bq,t={},#l
for e=1,t,2 do
local f,k,o,y=l[e],l[e+1],l[e+2]or l[1],l[e+3]or l[2]
if(k<=b)~=(y<=b)then bq[#bq+1]=f+(o-f)*(b-k)/(y-k)end
end
table.sort(bq)if#bq~=dg then ai()end
dg=#bq
for e=1,#bq-1,2 do
local f,k=bq[e],bq[e+1]if dz then f=f+(k-f)*(1-dz)*(1+(b*7%5-2)*0.12);if aK then k=k-(k-f)*aK end end
if k-f>=1 then
if au then f,k=k,f end;au=not au
if#bq>2 then s({f,b,k,b})else local ah=#bv;bv[ah+1],bv[ah+2],bv[ah+3],bv[ah+4]=f,b,k,b end
end
end
end
ai()end
local function ad(l,W,dM)if dM then l=cU(l,dM)end
if W==1 then aV(l,1)elseif W==3 then aV(l,3,0.45)elseif W==4 then aV(l,3)end
local q={};for e=1,#l do q[e]=l[e]end;q[#q+1]=l[1];q[#q+1]=l[2]s(q);aA(l)end
local function dy(a,b,f,k,t)local l={};t=t or 14;for e=0,t-1 do local O=e/t*2*bV;l[#l+1]=a+f*a5(O);l[#l+1]=b+(k or f)*aN(O)end;return l end
local function at(a,b,p,W,k)ad(dy(a,b,p,k,p>60 and 44 or p>12 and 20 or 12),W or 1)end
local function cL(by,ae,bw,bO,bP,bi,W)local y=E(1,((bO-by)^2+(bP-ae)^2)^0.5);local f,k=(bO-by)/y,(bP-ae)/y
ad({by-f*bw*0.6-k*bw,ae-k*bw*0.6+f*bw,bO+f*bi*0.6-k*bi,bP+k*bi*0.6+f*bi,bO+f*bi-0,bP+k*bi,bO+f*bi*0.6+k*bi,bP+k*bi*0.6-f*bi,by-f*bw*0.6+k*bw,ae-k*bw*0.6-f*bw},W)
end
local function eD(a,b,h,n,aO)for f=aO,h+n-1,aO do s({a+R(f,h),b+E(0,f-h),a+E(0,f-n),b+R(f,n)})end
end
local function eq(a,b,h,n,aO)aa.hatch(a,b,a,b+n,a+h,b+n,a+h,b,aO or 3)end
ao.box,ao.shape,ao.ball,ao.limb,ao.slope,ao.lines,ao.oval,ao.soft,ao.path,ao.mark=bc,ad,at,cL,eD,eq,dy,cU,s,aA
function ao.solid(a,b,h,n)ad({a,b,a+h,b,a+h,b+n,a,b+n},1)end
function ao.tree(a,b,u,ej)aa.tree(a+b,b-a,u,ej)end
function ao.man(a,c,n,j)j=j or{}local e=n/100
local function x(f)return a+f*e end
local function z(k)return c-k*e end
local y,bD=j.face or 1,j.coat or 1
local cg=j.arms or{15,46,-15,46}local function dE(cW,cl,I,W)local dv,dw=(cW+cl)/2+(cl>=cW and 3 or-3),(74+I)/2-5
at(x(cl),z(I),E(1,3.4*e),2);cL(x(dv),z(dw),3.8*e,x(cl),z(I),3*e,W);cL(x(cW),z(73),4.8*e,x(dv),z(dw),4*e,W)end
if j.hold then j.hold(x,z,e)end
dE(9*y,cg[1]*y,cg[2],bD)local I=89
if j.hat=='cap'then ad({x(-8),z(I+3),x(-7),z(I+9),x(0),z(I+11),x(7),z(I+9),x(8),z(I+4),x(8+5*y),z(I+3),x(-8+5*R(0,y)),z(I+3)},1)elseif j.hat=='bowler'then ad({x(-12),z(I+3),x(12),z(I+3),x(12),z(I+5),x(7),z(I+5),x(6),z(I+11),x(-6),z(I+11),x(-7),z(I+5),x(-12),z(I+5)},1)
elseif j.hat=='top'then ad({x(-12),z(I+3),x(12),z(I+3),x(12),z(I+5),x(7),z(I+5),x(7),z(I+18),x(-7),z(I+18),x(-7),z(I+5),x(-12),z(I+5)},1)elseif j.hat=='helm'then ad({x(-9),z(I+2),x(9),z(I+2),x(8),z(I+8),x(1),z(I+12),x(0),z(I+16),x(-1),z(I+12),x(-8),z(I+8)},3)
elseif j.hat=='scarf'then ad({x(-8),z(I-8),x(-9),z(I+4),x(0),z(I+10),x(9),z(I+4),x(8),z(I-8),x(5),z(I-2),x(5),z(I+3),x(-5),z(I+3),x(-5),z(I-2)},4)elseif j.fem then ad({x(-9),z(I-6),x(-9),z(I+5),x(-3),z(I+10),x(4),z(I+10),x(9),z(I+5),x(9),z(I-6),x(6),z(I-2),x(5),z(I+4),x(-5),z(I+4),x(-6),z(I-2)},1)
else ad({x(-8),z(I),x(-7),z(I+7),x(0),z(I+10),x(7),z(I+7),x(8),z(I),x(5),z(I+4),x(-5),z(I+4)},1)end
if j.back then at(x(0),z(I),7.4*e,1)else
if n>=60 then s({x(2*y-3),z(I),x(2*y-1),z(I)});s({x(2*y+2),z(I),x(2*y+4),z(I)});s({x(2*y),z(I-4),x(2*y+3),z(I-4)})end
at(x(0),z(I),7.4*e,2,8*e)end
if bD~=2 and n>=56 and not j.back then ad({x(-3),z(80),x(3),z(80),x(1),z(66),x(0),z(64)},2)end
if j.belt then ad({x(-9),z(53),x(9),z(53),x(9),z(50),x(-9),z(50)},bD==1 and 2 or 1)end
if j.fem then ad({x(-9),z(78),x(9),z(78),x(8),z(60),x(15),z(16),x(-15),z(16),x(-8),z(60)},bD)
else ad({x(-10),z(78),x(10),z(78),x(11),z(60),x(11),z(44),x(-11),z(44),x(-11),z(60)},bD)end
local er=j.legs or(bD==1 and 4 or 1)local eE=j.step and 7 or 0
for u=-1,1,2 do local aT=u*(5+eE)ad({x(aT-3),z(3),x(aT+3+4*E(0,y)),z(3),x(aT+3+4*E(0,y)),z(0),x(aT-3-4*E(0,-y)),z(0),x(aT-3-4*E(0,-y)),z(3)},1)
ad({x(u*5-4.4),z(j.fem and 17 or 45),x(u*5+4.4),z(j.fem and 17 or 45),x(aT+3.4),z(3),x(aT-3.4),z(3)},j.fem and 2 or er)end
dE(-9*y,cg[3]*y,cg[4],bD)end
function ao.house(a,c,u,bR)local h,y,n,p=u,u*0.6,u*(bR and 0.9 or 0.45),u*0.42
ad({a-h*0.24,c-n*0.2-1,a-h*0.24,c,a-h*0.08,c,a-h*0.08,c-n*(bR and 0.35 or 0.7),a-h*0.24,c-n*(bR and 0.35 or 0.7)},1)
for i=0,bR and 2 or 0 do for e=0,1 do local f,k=a-h*0.5+h*(0.12+e*0.5),c-n*(bR and 0.42+i*0.2 or 0.75);if not(i==0 and e==0 and not bR)then bc(f,k,h*0.16,u*0.13)end end end
bc(a+h*0.2,c-n-p-u*0.16,u*0.1,p*0.7)local f,k,o=a-h*0.56,a+h*0.5,c-n
ad({f,o,f+y*0.35,o-p,k+y*0.1,o-p,k,o},4)
aa.hatch(k,o,k+y*0.5,o-3,k+y*0.5,c-3,k,c,3);s({k,c,k+y*0.5,c-4,k+y*0.5,o-4,k+y*0.1,o-p});aA({k,c,k+y*0.5,c-4,k+y*0.5,o-4,k+y*0.1,o-p,k,o})bc(a-h*0.5,o,h,n)end
function ao.water(a,b,f,k)for e=-1,1 do s({a-f*0.5+e*5,b+e*k*0.42,a+f*0.4+e*4,b+e*k*0.42})end;ad(cU({a-f,b+2,a-f*0.5,b-k,a+f*0.4,b-k*0.8,a+f,b-2,a+f*0.6,b+k,a-f*0.5,b+k*0.8}),2)end
function ao.wheat(a,b)local l={};for e=-1,1 do local f=a+e*8;for q,D in ipairs({f,b,f,b-15,f-3,b-19,f,b-12,f+3,b-18,f,b-9,f-4,b-14,f,b-7,f,b})do l[#l+1]=D end end;s(l)end
function ao.hill(a,b,h,n)local l={};for e=0,8 do local r=e/8;l[#l+1]=a-h+2*h*r;l[#l+1]=b-n*aN(bV*r)end;for e=5,7 do local r=e/8;local f,k=a-h+2*h*r,b-n*aN(bV*r);s({f,k+2,f+4,k+n*0.55});s({f-5,k+1,f,k+n*0.6})end;s(l);aA(l)end
function ao.lamp(a,c,n)ad({a-7,c-n,a+7,c-n,a+5,c-n+14,a-5,c-n+14},2);ad({a-9,c-n,a,c-n-7,a+9,c-n},1)for e=0,6 do local f=bV*(0.1+e*0.8/6);s({a+a5(f)*14,c-n+8+aN(f)*12,a+a5(f)*30,c-n+8+aN(f)*26})end
ao.solid(a-1.5,c-n+14,3,n-14);ao.solid(a-5,c-5,10,5)
end
local dc={{'¯ '},{'ˆ»F◊‹ ÕT'},{'–•GEŒV'},{'–ëˇ!'}}function ao.seal(bN,eN)local a,b=240,190
ao.show('seal'..bN,60,92,420,290,function()if bN==0 then
for O=-1,1,2 do local f=a+O*40
for e=0,4 do s({f-24,b-46+e*20+O*3,f+24,b-46+e*20+O*3})end
local bF,dx=a+O*9,a+O*78
ad({dx,b-72+O*4,bF+O*4,b-72-O*4,bF-4,b-50,bF+5,b-30,bF-5,b-8,bF+6,b+14,bF-4,b+36,bF+3,b+66,dx,b+70+O*4},O>0 and 3 or 2)
end
return
end
for q=0,5 do s({a-19,b-8+q,a-6,b+8+q,a+22,b-22+q})end
aA({a-20,b-8,a-6,b+14,a+23,b-22,a+22,b-16});aA({a-20,b-9,a-5,b+6,a-6,b+14})at(a,b-2,33,2);at(a,b-2,37,1)if bN==3 then at(a,b-2,43,2)end
if bN>=2 then for O=-1,1,2 do for e=0,8 do
local f=bV*(0.42-e*0.12);local aw,bd=a+O*a5(f)*60,b-2+aN(f)*60
local am,D=-aN(f)*O,-a5(f)*-1
local a6,a7=O*(a5(f)*0.55+aN(f)*0.85),aN(f)*0.55-a5(f)*0.85
ad({aw,bd,aw+a6*9-a7*5,bd+a7*9+a6*5,aw+a6*21,bd+a7*21,aw+a6*9+a7*5,bd+a7*9-a6*5},O*(am+D)>0 and 1 or 3,1)
a6,a7=O*(-a5(f)*0.5+aN(f)*0.8),-aN(f)*0.5-a5(f)*0.8
ad({aw,bd,aw+a6*7-a7*4,bd+a7*7+a6*4,aw+a6*15,bd+a7*15,aw+a6*7+a7*4,bd+a7*7-a6*4},1,1)end end end
for O=-1,1,2 do ad({a+O*4,b+36,a+O*26,b+30,a+O*40,b+84,a+O*27,b+78,a+O*20,b+90},O>0 and 4 or 2)end
if bN==3 then for e=0,35 do local f=e*bV/18;local p,u=e%2==0 and 92 or 100,e%2==0 and 112 or 106;if aN(f)<0.75 then s({a+a5(f)*p,b+aN(f)*p*0.9,a+a5(f)*u,b+aN(f)*u*0.9})end end end
end)d.bold(10,296-d.oy,eN or g(dc[bN+1][1],dc[bN+1][2]),460,30,true)
end
local aC={over=nil,seen={}}d.Rules=aC
local ce={}aC.PAGE=ce
function aC.add(S,bU,...)ce[S]={bU,...}end
function aC.page(S,b)local c5={{'–ß√ÃV'},{'˝ '},{'–ß]WSﬁ'}}
local p=ce[S]for e=2,#p do
d.bold(16,b,g(c5[e-1][1],c5[e-1][2]),448,22);d.ink(16,b+30,60,2)b=d.wrap(g(p[e][1],p[e][2]),b+36,444,24)+12
end
return b
end
function aC.gate(S)local p=ce[S]if aC.seen[S]and aC.over~=S then return false end
d.header(g(p[1][1],p[1][2]),g(''))aC.page(S,84)d.btn(8,600,464,70,g('¿'),function()aC.seen[S]=1;aC.over=nil;d.dirty=true end)return true
end
function aC.mark(S,a,b,aR)a,b=a or 440,b or 67
d.cut(a,b,30,28);d.box(a,b,30,28);d.bold(a,b+3,'?',30,20,true)
d.hit(a,b,30,28,aR or function()aC.over=S end,'?')end
P.reg('art',{reset=function()aC.over,aC.seen=nil,{}end,extra=function()return aC.seen end,setExtra=function(a)aC.over,aC.seen=nil,a or{}end,})
end
do
local d=P.V
local aG,aW,ak,d6=d.Scene,d.Jobs,d.Transit,d.Week
if not(aG and aW and ak)then return end
local C,R,E,V,aI=P.math.fl,P.math.min,P.math.max,P.math.round,P.math.clamp
local g=d.L
local L,aB,c6,b0=d.World,d.Civic,d.Know,d.Hero
local aj=aG.dice
local function _(D)return g(D[1],D[2])end
local function ac()return d.elapsed or 0 end
local B={cur=nil,next=21,no=0,road=0,work=14,count=0}d.Trip=B
function B.away()local o=B.cur;return o~=nil and L.S(d.hero)==o.c end
function B.hotel(m)local o=B.cur;if d.Runs and d.Runs.cur and d.Runs.cur.at and m==d.Runs.cur.to then return true end;return o~=nil and m~=nil and m==o.c and ac()<=o.e+1 end
local function bI()local o=B.cur;return o and E(0,o.e-ac())or 0 end
local bs={work={{'&zd^pX'},{'–¢]TıKV“^˘FBÃh PFWZ›^CŒ ŸWC“.'},5},
study={{' '},{'–£·KV[qŒFWKtDy[^BtW˘C‰KiUÂ.'},8},fair={{'&“‰Â'},{'¿@…F≈ BıBrTZTH¯ELTÀZe BÌiUI.'},4},
audit={{'r∆ÔW'},{'ˆ ŸœO ‡ W˘fjXﬂÎrW˘H„NSÕI.'},5},aid={{'&Lœˇ'},{'–¢]jQ‘z*y… VdFJÛ^M.'},6},
}B.KIND=bs
local d4={eng={'work','study','fair'},mgr={'work','fair','audit','study'},fin={'audit','study'},med={'aid','study'},edu={'study','fair'},law={'audit'},press={'fair','audit'},gov={'audit','study'},trade={'fair'},work={'work','fair'},trd={'work','study'}}
local cv={{{'„÷JI^‰VwEÂ'},4,22,3,4,{craft=2},{'˙&UMIDMI”=H˜ŸVwL¡ D«.'},{stress=6},{'–õO UM^DMIÙHˆÛG]÷JBÙ]˘.'},'work'},
{{'–ß^r≈…B‡DJ'},2,6,2,5,'pal',{'˝ Uq‰TÃR]JTMBZFÛÁ=KtN.'},{mood=4},{'–ì[@BE›MH–¢CL‹V.'},'work'},
{{'˙DQÎ&VÃı h'},6,34,3,0,{stress=8},{'¯ı pX ≈=HˆfY”FCNUÎ.'},nil,nil,'work'},{{'˜L r …]=G'},2,10,4,4,{fame=2,mood=6},{'˙€ ÍF∆¡FYŒ BTM*˚˛P¸.'},{stress=10,p=-1},{'¿JtTMÎH˙ —çZ]MBCBh.'},'work'},
{{'ÿƒÀ¡F√d[ﬂ'},5,14,2,0,{craft=2},{'–¢UJIW@FMCƒMB&‡U.'},nil,nil,'study'},{{'ˆNÈSMV]M'},4,12,2,4,{craft=2},{'¯Y~OAÓAjŸH–óQE+]Y I.'},{energy=-4},{'ˆfÃB& OH–ë”iTI›AerU.'},'study'},
{{'ÿÀ[∆r∆—ÑÕÒz'},1,6,3,4,{fame=1,mood=6},{'¿G—ÑÕÒ LyM BTM*˚ˆK—ç√B≈I‡¸.'},{stress=6},{'˙‘ &DJO˘CU«HˆCCB&VÓ.'},'study'},
{{'⁄œIÒuqE'},3,8,2,5,'pal',{'ˆf÷—äBBYW=˘ BL”.'},{mood=4},{'–¢ÚIjLO‡UC[¡.'},'study'},
{{'˙BC@…'},4,18,2,0,{mood=8},{'ˆRŒB‡ÃFWZJ~DKTZÂFBTZÂFWZJ~K=¡ M.'},nil,nil,'fair'},
{{'ˆDÀq[ÁDh’'},5,20,3,5,{fame=2},{'˝ ÷uqqDhAZH˝Z-√Â@ ’C÷J˘ BD.'},{stress=5},{'¿XB[H˜∆@FCÕI[.'},'fair'},
{{'„ÀTZÍ'},2,8,2,5,'pal',{'˙qTZÂRRNÃBr«Ò]&÷G.'},{mood=-2},{'˝ZTBJBUH˜¡K z….'},'fair'},
{{'¿XiUIVqqÒu'},2,8,4,6,{craft=3},{'–ßy EUG]G◊&ÃHˆ]Q@.'},{p=-2,stress=8},{'ˆrL∆@B“H˙hI”[F[¡.'},'fair'},
{{'¿XﬂICY …'},5,16,2,4,{craft=2},{'˙€BZKCwÂ@B≈IJ.'},{stress=6},{'¿FOFOÛdH–óQEÚIKL+.'},'audit'},
{{'¿NÕSÀB& '},4,22,2,0,{mood=2},{'¿E‡]≈F& CDEÒGwBX&¡Y~WT.'},nil,nil,'audit'},
{{'„d[Ê +ˇT'},2,6,3,5,'pal',{'˙€M —çZÁ[∆AUCX.'},{stress=4},{'˙€H–òBhI….'},'audit'},{{'¿oﬂIWÔKBjpUS'},1,2,-4,0,'bribe',{'˝ÔK¡ÍF&CP.'},nil,nil,'audit'},
{{'¿oﬂIı Nu'},6,28,3,0,{fame=3,craft=2},{'⁄uO]p¡ ÓGH¿GDELd[S.'},nil,nil,'aid'},{{'˙—äÀMOC[›'},5,22,3,2,{trust=3,mood=6},{'ÿQ@B˘F¡+]B≈…]»[.'},{health=-4},{'˛GqJ»H˙J◊eRPBL zBy….'},'aid'},
{{'¯Ê≈… ≈¡'},3,12,2,5,'pal',{'–ßN‹ hIBLJBCe.'},{mood=2},{'˙BBŸR¡ PH¯CQMEZ.'},'aid'},
{{'⁄ﬂIEqdË'},2,6,0,0,{stress=-12,mood=8},{'ˆfp@ƒIG◊YDyWFYWEiP.'},nil,nil},{{'˙›BBdD˘f+œ^s$4'},1,2,0,0,'gift',{'¿G’˘RJ AeHˆÂrq=Á.'},nil,nil},
}B.ACT=cv
local c8={{''},{' ˘'},{''},{'˘'},{''}}local function cF(f,k)local by,ae=L.xy(L.Cities()[f].cells[1]);local bO,bP=L.xy(L.Cities()[k].cells[1])
return E(1,math.abs(by-bO)+math.abs(ae-bP))end
local function cJ(f,k)local bB
for M,cr in ipairs(ak.listTickets(f,k))do if cr.hours>0 and cr.seats>=0 and(not bB or cr.hours<bB)then bB=cr.hours end end
return aI(bB or V(cF(f,k)*0.6),2,30)
end
B.hours=cJ
function B.place(aK,W)local en=L.Cities()[aK]local av={}for m,r in ipairs(L.Cities())do
if m~=aK and not r.ghost and r.country==en.country then
local X=W=='work'and(r.now or 0)>0 or W=='study'and r.services and r.services[2]and r.services[2].open>0
or W=='fair'and r.class>=2 or W=='audit'or W=='aid'if X then av[#av+1]={m,cF(aK,m)-r.class*(W=='fair'and 14 or 3)+aj(16)}end
end
end
if#av==0 then return nil end
table.sort(av,function(f,k)return f[2]<k[2]end)return av[aj(R(3,#av))][1]
end
local function ew()local H,l=aW.current,d.person
if not H or B.cur or ac()<B.next or(H.weeksWorked or 0)<3 or(l.illness or 0)>0 or L.S(d.hero)~=H.cid then return false end
if(d.Politics and d.Politics.mayorCid>0)or(H.tier or 1)<2 and aj(4)>1 then return false end
local bu=d4[aW.role(H.roleId)[2]]if not bu then return false end
local e=bu[aj(#bu)]local m=B.place(H.cid,e)if not m then return false end
B.next=ac()+75+aj(60)return aG.push('trip_offer',{c=m,k=e,m=E(2,V(H.weeklyPay*0.06)),n=bs[e][3]+aj(3)})
end
local function bn(m,W,cj,ec,cG)local aK=L.S(d.hero)local n=cJ(aK,m)B.cur={c=m,h=aK,k=W,s=ac(),e=ac()+cj+C(n/20),p=0,n=5+C(cj/2),d=-1,u={},f=cG,m=ec}local H=aW.current
if H and not cG then H.leaveUntil=B.cur.e+4 end
B.quiet=true
local X=ak.ride(n,'ride',L.Cities()[m].cells[1])B.quiet=nil
if not X then B.cur=nil;return false end
B.cur.e=ac()+cj
if H and not cG then H.leaveUntil=B.cur.e+4 end
d.Items.syncHousing()d.log(g('˝'),L.title(L.Cities()[m])..', '.._(bs[W][1])..g(', : ')..cj..'.')
return true
end
B.go=bn
function B.shift()local o,H,l=B.cur,aW.current,d.person
if not o or ac()>o.e then return 0 end
if H and not o.f then H.lastShiftDay=ac();H.shiftsDone=(H.shiftsDone or 0)+1 end
if o.d~=ac()then o.p=o.p+1;l.energy=E(0,l.energy-14)end
l.cash=l.cash+(o.m or 0)return 1
end
function B.act(N)local o,f,l=B.cur,cv[N],d.person
if not o or not B.away()or o.u[N]then return false end
if ac()>o.e then d.err=g('˜GRPFLA+œ.');return false end
if l.energy<f[3]+4 then d.err=g('¯CQ‘XGDH¿NV.');return false end
if f[6]=='gift'and l.cash<4 then d.err=g('¯ $4.');return false end
if not d6.spend(f[2]*60)then return false end
return P.tx(function()o.u[N]=1
l.energy=E(0,l.energy-f[3])local X=f[5]==0 or aj(12)<=(l.stats[f[5]]or 5)+2
local aT,eH,bJ=X and f[6]or f[8],X and f[7]or f[9],X and f[4]or 0
local u=_(eH)local eb=aW.current and aW.current.craftId or 11
if aT=='pal'then
local t=aB.mayor({originId=o.c*31+N*7+ac()})c6.addContact(t,_(c8[aj(#c8)]),o.c,14)u=u..g(' ¯“^YW*')..t..'.'elseif aT=='bribe'then
local t=8+aj(10);l.cash=l.cash+t;l.mood=E(0,(l.mood or 60)-8);u=u..' +$'..t..'.'if aj(100)<=25 and d.EduLaw then d.EduLaw.openCase(o.c,g('ˆﬂÏB∆Ô'),90,14,3);u=u..g(' ˆ .')end
elseif aT=='gift'then l.cash=l.cash-4;o.g=1
elseif aT then
local O={}for e,D in pairs(aT)do if e=='p'then bJ=D elseif e=='craft'then O.craft={eb,D}else O[e]=D end end
u=u..' '..aG.fx(l,O,{})end
if bJ~=0 then o.p=E(0,o.p+bJ);if bJ>0 then o.d=ac()end end
B.msg=u..(bJ~=0 and g(' ˛: ')..(bJ>0 and'+'or'')..bJ..'.'or'')
return true
end)end
function B.grade()local o=B.cur;local q=o.p/o.n;return q<0.6 and 1 or q<1 and 2 or q<1.5 and 3 or 4 end
local function ei()local o,H,l=B.cur,aW.current,d.person
local c=B.grade()B.cur,B.msg=nil,nil
B.count=B.count+1
local u=''
if o.g then
for M,e in ipairs(c6.contacts)do if e.cid==o.h then e.trust=aI((e.trust or 20)+3,0,100)end end
if d.Family and d.Family.p then d.Family.p.love=R(100,(d.Family.p.love or 50)+6)end
l.mood=aI((l.mood or 60)+4,0,100)u=g(' –ìD˘]÷J+Mƒ.')
end
if o.f then
for M,i in ipairs(d.Biz.firms)do if i.id==o.f then
local ah=({1,1.12,1.25,1.4})[c]if ah>1 then i.deal={m=ah,w=8};u=u..g(' –ó:  +')..V((ah-1)*100)..g('% &[ÙI=Œ.')end
end end
elseif H then
local a9=V(H.weeklyPay*({0,0.1,0.25,0.45})[c])if a9>0 then l.cash=l.cash+a9;u=u..g(' ¿ $')..a9..'.'end
local aP=({0,1,3,6})[c]+(o.k=='study'and c>1 and 3 or 0)if aP>0 then b0.gainCraft(l,H.craftId or 3,aP);u=u..' '..b0.craftName(H.craftId or 3)..' +'..aP..'.'end
if c==4 or c==3 and o.k=='study'then
l.hasRec=true
if(H.raises or 0)<6 then H.basePay=(H.basePay or H.weeklyPay)+(c==4 and 3 or 2);H.raises=(H.raises or 0)+1;H.weeklyPay=aW.effectivePay(l,H.basePay,H.craftId or 3);u=u..g(' –ñMeCÚI$')..H.weeklyPay..g('È=Œı.')end
elseif c==1 then l.stress=R(100,(l.stress or 0)+10);B.next=ac()+90 end
H.leaveUntil=0
end
d.log(g('˝'),({g('ˆNÃƒIBrÛ.'),g('˜—ä‹@FTRÙ.'),g('˛PEŒV.'),g('˜—ä‹@B≈ˇ.')})[c])
aG.push('trip_end',{c=o.c,g=c,m=u})end
function B.back()local o=B.cur
if not o then return false end
return P.tx(function()local m=L.S(d.hero)B.quiet=true
local X=m==o.h or ak.ride(cJ(m or o.c,o.h),'ride',L.Cities()[o.h].cells[1])B.quiet=nil
if not X then return true end
ei();d.Items.syncHousing()d.screen=aG.q[1]and'scene'or'place'return true
end)end
function B.owner(i)local aK,l=L.S(d.hero),d.person
if B.cur then d.err=g('ˆfCtL‹.');return false end
if not aK or aK~=i.cid then d.err=g('˙J˘fK& CŒ*L‹C’.');return false end
if i.deal then d.err=g('ÿTfr∆»R‰Bˇ¡ j“L=….');return false end
local m=B.place(aK,'fair')if not m then d.err=g('ˆ‰[wL”DBU*Ãh dË LyCR^DJ=.');return false end
local aX=14+V(cF(aK,m)*1.2)+4*bs.fair[3]
d.confirm(g('⁄‹BZe &“‰Â?'),L.title(L.Cities()[m])..g(', : ')..bs.fair[3]..g('H–ë@UFDh BdDO˘*')..d.dollars(aX)..g('H–ß]’=C—ä‹SF]yCpTt&[ÙI=Œ.'),function()
if l.cash+E(0,i.cash)<aX then d.err=g('¯ ')..d.dollars(aX)..'.';return end
aW.guardLeaveTown(L.Cities()[m].cells[1],function()P.tx(function()d.Biz.payFrom(i,aX);if bn(m,'fair',bs.fair[3],0,i.id)then d.screen='mission'end;return true end)end)
end,g('–ï'))end
aG.add({trip_offer={must=true,t={'˝'},x={'ˆReıKtWZzH˚˜÷JÕH–ìË {c}H–ë@‘BdDO˘AAY ¡FZ…CT^hFWQA+AL+¡¸.'},
o=function(M,f)local e=bs[f.k]return{{{'–ï—Ö–∞—Ç—å '.._(e[1])..' ¬∑ –¥–Ω–µ–π '..f.n..', –ø–æ $'..f.m,'Go '..(e[1][2]or'')..' ¬∑ '..f.n..' days, $'..f.m..' each'},function()B.no=0;if not bn(f.c,f.k,f.n,f.m)then return false end;if d.person.alive then d.screen='scene'end;return _(e[2])end,{'ˆf&≈H˛PAKE C˚–ú≈¸.'}},
{{'¿GÊZ…CLy'},function(l)if aj(12)<=(l.stats[5]or 5)+1 then f.m=f.m+E(1,V(f.m*0.6))else l.stress=R(100,(l.stress or 0)+4)end
if not bn(f.c,f.k,f.n,f.m)then return false end;if l.alive then d.screen='scene'end;return g('˜: $')..f.m..'. '.._(e[2])end,{'⁄ZdMƒIBLM.'}},
{{'˙'},function(l)B.no=B.no+1;B.next=ac()+45*B.no;l.stress=R(100,(l.stress or 0)+3);return B.no>1 and g('ÿƒMBtUJH–óÀK«.')or''end,{'⁄M Ow«ZJH¿iNB÷*ÁBÛX.'}},
}end},trip_end={must=true,quiet=true,t={'˛'},x={'–ìË {c} DMÎAVRdYH{m}'},more=nil,o=function(M,f)return{{({{'¿GyÀEL‹'},{'„TÀt »e'},{'„TÀAV'},{'„TÀ=Œı'}})[f.g],{mood=f.g*3,stress=-4},({{'˜∆@BZEELXH⁄XAAG.'},{'˚¯MV¸FTMB“HˆrL”.'},{'˜MBOQPVH˛C·O.'},{'˝ ﬂO˘CÓo~÷GAuu.'}})[f.g]}}end},
road_chess={t={'⁄wrQ'},x={'˜ŸowY∆tJ‰@ —Ñ›Hˆ≈E Bq=ÁyTF≈E—ÑN~Y¡Ó.'},
o={{{'˜'},function(l,f)local X=aj(12)<=(l.stats[4]or 5)+1;return aG.fx(l,{mood=X and 10 or 5,stress=-8},f)..(X and g(' ˆRBY¡ÓH˜Ÿow .')or g(' –ú .'))end},{{'⁄∆ÊJTÀEÙ'},{trust=3,mood=6},{'˙€∆M —çq+GqÒGwJ BBJqjiPÈV.'}},{{'˜'},{energy=10},{'ˆ]O»F√fW.'}}}},
road_cards={t={'ˆÕ¡ ~WO'},x={'–¢GCtT u ıKJI˚∆DEŸFE+ z¸H˝yXAqO [F¡ .'},
o={{{'˜ ¬∑ $6'},function(l,f)if l.cash<6 then d.err=g('¯ $6.');return false end;local X=aj(10)<=2;return aG.fx(l,{cash=X and 14 or-6},f)..(X and g(' ˙BjMHˆRB&‰˘ı J.')or g(' ¿ﬂIHˆRŒBCﬂ.'))end},{{'⁄À∆XOT'},{fame=2,stress=3},{'¿GXOwP U¡.'}},{{'˙ÔÃÎwÃ'},{mood=2},{'ˆ jLFWGABOTWÁ÷‡Y.'}}}},
road_child={t={'–ß^«¡V'},x={'–úMw‘ﬂBP +]BÒ÷ˇ@F√Á‡A˚Ù·rÌ¡¸H–≠√EC‰˘BYp.'},
o={{{'–òÀ‡qEedY'},{energy=-12,trust=5,fame=3,mood=8},{'¯BRd=-≈J=H˙&ƒMAÁŸ].'}},{{'˝ÊGW]BÀs$1'},{cash=-1,mood=10},{'–úAÌ H–úMwu‰@RrTw‰GÁz.'}},{{'˜ÀV'},{stress=3},{'˛…R+Ã B+DMRZzı zÂ.'}}}},
road_stop={t={'˜'},x={'ˆÚuBpPE+GF@BMEN[F@BÃ DPOH–ì[KJVH˜Z]CA·.'},
o={{{'–ò ˇ'},{energy=-20,fame=3,mood=6},{'–≠√ Ã^DPOH„D@BBd.'}},{{'„≈B·^&Ù'},{trust=4,mood=6,stress=-5},{'˝ iJOıRd€ XV^Ù¡H˛[◊V.'}},{{'–†QÎrYMOW]L‹’'},{stress=6},{'˙€Ò @ÎEÙH⁄‹ Ó M.'}}}},
road_case={t={'–ßX€jZ'},x={'ˆfi›BÛXFAŸ]*VF—ÑJwBe~N.'},o={{{'ˆNÃI&[M'},{mood=8,fame=3,energy=-6},{'˜o  M B÷OM NHˆRz@B@UfBe ÛX.'}},{{'¿ËÀ—ÑJ'},{cash=11,mood=-6},{'–ßNRfiD@H˙& FjeFRN.'}}}},
road_song={t={'¿Õ~EL[GŸ'},x={'⁄wL¡H–ìGEBXqBqCÕıH˛EdËAˇ¡ MW.'},o={{{'¿'},{mood=10,stress=-10},{'˝ W˘q+GBRrEAd»ABX&oLŸ.'}},{{'¿u»Êzı Õı'},function(l,f)return aG.fx(l,aj(2)==1 and{mood=8,trust=3}or{stress=4},f)..g(' ˙€M B—çH–úitTMÎZK.')end},{{'–¢'},{stress=5},{'¯ıRfLMBÙ~&ZG]ÂU.'}}}},
road_buffet={t={'˜ZÏﬂIÃ'},x={'¯AÚGjZıKe¡V^TZW^rGLHÿ h ELu=ÁedYH¿G[ CDÃ X€J.'},
o={{{'–ëÀATZW^s$1'},function(l,f)if l.cash<1 then d.err=g('¯ $1.');return false end;local X=aj(12)<=(l.stats[3]or 5)+3;return aG.fx(l,X and{cash=-1,satiety=35,mood=8}or{cash=-1,energy=-16,satiety=20},f)..(X and g(' –£PHˆÕIedR]pU.')or g(' ⁄‹Rf+MB&FrTZWÈ.'))end},{{'˝ÊtVF√’Ks$2'},{cash=-2,satiety=20,rations=1},{'˛MBy¡…^«˘ BÒU.'}},{{'¯ı'},{mood=2,satiety=-3},{'–≠√ZC=VÁu.'}}}},
road_talk={t={'„d[ÈV'},x={'˜‘LH–ìyrÔRz ∆@*˚–êRffLhB[ı FÕBfM?¸'},
o={{{'˚¿<|> ¸'},{mood=-3,stress=-8},{'˚–ò ¸FiU@BÔH˜MEC÷.'}},{{'˚¯¸'},{mood=10},{'ˆfB@ƒFTwDEiU@.'}},{{'˜ŒÀF√S'},{stress=2},{'–£GRCŒMBF√M.'}}}},
job_boss={t={'–óA‰d'},x={'¯MOwpyP B‰@R]ıFÀBpƒq˚–¢yEOÛÁjG¸.'},o={{{'¯≈BL+'},function(l,f)local X=aj(12)<=(l.stats[4]or 5)+2;return aG.fx(l,X and{fame=3,cash=6,energy=-14}or{stress=10},f)..(X and g(' ¯MORNÃÎB=Œı OÛÁjœ YH⁄Z]LF√¡ &≈.')or g(' ˆfGÃ”.'))end},{{'¯ÛÁjGQ'},{stress=-4,mood=3},{'¿À∆MA=ŒıH–ú jzÃ.'}},{{'˙DÊÙ LJ'},{trust=8,stress=-6},{'ˆrKLÀ&T+]ı@.'}}}},
job_new={t={'¯'},x={'˝R]Ì‰@BVTH˙€pƒe‘T+CeC»[Fı·~˚¸.'},o={{{'–£ÊTwuU'},function(l,f)local H=aW.current;return aG.fx(l,{energy=-10,trust=5,craft={H and H.craftId or 3,2}},f)end,{'˙—äFfYB÷DhÃı qÕﬂ@U=^’VD.'}},{{'˙JÊAeJ…]Ô»'},{mood=10},{'ˆNÃÎRNH˜ eJ…]Ô».'}},{{'˛ÀLW◊iU'},{stress=-3},{'–ßN‹ Õ˘ €JiMRBO.'}}}},
job_idea={t={'˙ÏtN'},x={'¿ENqzA∆XK[I VÁMJH¿XƒMBCG.'},o={{{'˜TÀ'},{fame=4,stress=5,mood=6},{'–¢YH⁄Z]MN LM<|>R]zÂ.'}},{{'⁄JÊ'},{energy=-8,craft={6,2}},{'–¢zq∆PBt÷XH¯√jMFÛ]oWM.'}},{{'¿XƒÀU¡'},{stress=8},{'–¢zq∆PH–ëMNAÚÕ@.'}}}},
job_feast={t={'–Æ@^WZ›'},x={'¯›BDyF“Õ@BDhUHˆ =R LUH¯r◊je.'},o={{{'˜TÀZD'},function(l,f)local X=aj(12)<=(l.stats[5]or 5)+2;return aG.fx(l,X and{trust=8,fame=3,satiety=20}or{stress=6,satiety=20},f)..(X and g(' ˜ƒI’CtMN.')or g(' –¢D  ”=FÛ]NO.'))end},{{'–¢˘'},{mood=14,energy=-10,stress=-10},{'ˆfBjMF√UH–¢ÚIYıKÙ.'}},{{'–ïDIBYıQ'},{satiety=35,mood=4},{'˜MK ]+ WRÛJ.'}}}},
})local cf={'chess','cards','child','stop','case','song','buffet','talk'}function B.met(n)if B.quiet or d.Runs and d.Runs.quiet or n<3 or ac()<B.road or aj(100)>55 or not d.person.alive then return end
local e=cf[aj(#cf)]if e==B.last then e=cf[aj(#cf)]end
if aG.push('road_'..e,{c=L.S(d.hero)})then B.last=e;B.road=ac()+6;d.screen='scene'end
end
local dd={'job_boss','job_new','job_idea','job_feast'}local function c_()if ew()then return end
local H=aW.current
if H and not B.cur and ac()>=B.work and(H.weeksWorked or 0)>=2 and aj(3)==1 then
local e=dd[aj(#dd)]if e~=B.lastw and aG.push(e,{f=aj(2)==1})then B.lastw=e;B.work=ac()+40+aj(30)end
end
end
local function cE(M,aY)local o=B.cur
if not o then return end
local de=L.S(d.hero)if ac()==o.e and de==o.c and aY and not aY.stopReason then aY.stopReason=g('˝‡GÏpWÛYH⁄A+œ.')end
if ac()>o.e+4 then
B.cur=nil
d.log(g('˝'),g('ˆfjÔÃƒItG.'))if de~=o.h then d.Items.onHexEnter(d.hero)end
end
end
local function cR()local o=B.cur
if not o then d.screen=L.S(d.hero)and'place'or'map';return end
local a_=ac()>=o.e
d.header(g('˝'),L.title(L.Cities()[o.c])..g(' sDMI=^')..bI())d.bold(16,76,g('˜'),100,19)for e=1,o.n do local h=C(300/o.n);local a=120+(e-1)*h;if e<=o.p then d.ink(a,80,h-5,14)else d.box(a,80,h-5,14)end end
d.bold(424,76,o.p..'/'..o.n,50,19)local b=d.wrap(B.msg or _(bs[o.k][2])..g(' „^hI‹ Œ ZC’¡KX◊W.'),106,444,22,5)+8
if B.away()then
for N,f in ipairs(cv)do
if(not f[10]or f[10]==o.k)and b<560 then
local dj=o.u[N]d.card(8,b,464,58,not dj and not a_ and function()B.act(N)end or nil)d.bold(18,b+6,_(f[1]),440,18)d.text(18,b+31,dj and g('CŒV')or f[2]..g('  sXGDI-')..f[3]..(f[4]>0 and g(' ¬∑  +')..f[4]or f[4]<0 and g(' sŒE')..f[4]or'')..(f[5]>0 and g(' sTwL‹¡')or''),440,16)
b=b+64
end
end
else d.wrap(g('ˆfjtdËCW‡GÍHˆNÃÎ+œ^œ◊iı’F+GqQﬂ.'),b,444,24);b=b+80 end
local c=B.grade()d.btn(8,622,464,58,g('ˆNÃÎ+œ^s')..({g(''),g(' '),g(''),g('ˇ')})[c],function()
if a_ or c>=3 then B.back()else d.confirm(g('ˆNÃÎJCGT?'),g('˛PEˇ¡ jŒV*«BLBjU.'),B.back,g('ˆ'))end
end)d.bottom(d.go('place'))
end
P.reg('trips',{reset=function()B.cur,B.msg,B.next,B.no,B.road,B.work,B.count=nil,nil,21,0,0,14,0 end,week_end=c_,day_step=cE,extra=function()return{c=B.cur,n=B.next,o=B.no,r=B.road,w=B.work,k=B.count}end,
setExtra=function(a)B.msg=nil;B.cur,B.next,B.no,B.road,B.work,B.count=a.c,a.n or ac()+21,a.o or 0,a.r or 0,a.w or ac()+14,a.k or 0;if B.cur then d.Items.syncHousing()end end,deal_cards=function(di)local o=B.cur
if o then di[#di+1]={g('˝‡GTF')..L.title(L.Cities()[o.c])..': '..o.p..'/'..o.n..g(',  ')..bI(),d.go('mission')}end
end,screens={mission=cR},})
end
