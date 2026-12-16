local P=L17
do
local d=P.V
local C,R,E,V,aI=P.math.fl,P.math.min,P.math.max,P.math.round,P.math.clamp
local g,aU=d.L,d.roll
local L,aC,ar,T=d.World,d.Civic,d.Items,d.Town
local function _(D)return g(D[1],D[2])end
local function ac()return d.elapsed or 0 end
local function aE(t)return-C(-t)end
local function aj(t)return d.Scene.dice(t)end
local w={gone={},job=nil,dir=nil}d.Works=w
local function du(m)return d.Politics.mayorCid==m end
local function bp(m)local p=T.own[m];if not p then p={};T.own[m]=p end;return p end
function w.wage(m)return aI(V((aC.meanWeeklyWage(L.Cities()[m])or 30)*0.75),14,50)end
local cw={[1]=24,[2]=44,[3]=36,[4]=18,[9]=6,[10]=14,[11]=16,[12]=22,[15]=46,[16]=22,[17]=28,[18]=14,[21]=18,[22]=22,[23]=18,park=10,homes=34,social=30,church=40,rent=34,home=24,store=10,shop=18,
}w.MAN=cw
function w.razeMan(j)local e=j.t=='obj'and j.k or j.t=='own'and(j.o.k=='m'and(tonumber(j.o.s)or j.o.s)or j.o.k=='lot'and(j.o.bk or j.o.b)or j.o.k)or j.t
if e=='house'then return 8+C((j.c or 5)/2)end
return({wood=3,field=2,ruin=5,free=0,clear=0})[e]or E(4,aE((cw[e]or 16)/2))
end
function w.buildMat(m,ay)return V(ay*w.wage(m)*0.4)end
function w.razeMat(m,ay)return V(ay*w.wage(m)*0.1)end
function w.big(x)if x.pay=='city'then return nil end
local h=x.fid and w.firm(x.fid)or not x.fid and x.a=='build'and(x.key=='shop'or x.key=='store')and T.firmNear(x.cid,x.i)
return h and d.Biz.size(h)or 1
end
function w.k(x)return w.big(x)or d.Politics.k(x.cid)end
local function dy(t)local u=1;while t/u>=1000 do u=u*10 end;return V(t/u)*u end
function w.usual(m,x)local t=x.mw*w.wage(m)*1.25+x.mat;return x.pay=='city'and dy(t*d.Politics.k(m))or V(t)end
function w.plan(m,N,f,S,bb)local j=T.plan(m)[N]local cu=w.wage(m)local x={cid=m,i=N,a=f,key=S,pay=bb,mw=0,mat=0}if f=='raze'or f=='move'then
local ay=w.razeMan(j)if f=='raze'then x.mw,x.mat=ay,w.razeMat(m,ay)else x.mat=V(ay*cu*1.35);x.rmw=ay end
if j.t=='house'and bb=='city'then x.mat=x.mat+w.comp(m,N)end
end
if f=='build'or f=='move'then
local ay
if bb=='city'then ay=cw[tonumber(S)or S]or 20;x.mat=x.mat+w.buildMat(m,ay)if f=='build'then local p=w.razeMan(j);ay=ay+p;if j.t=='house'then x.mat=x.mat+w.comp(m,N)end end
else
local o=T.buildCost(m,S,T.firmNear(m,N))ay=E(4,V(o*0.52/cu));x.mat=V(o*0.35)end
x.mw=x.mw+ay
end
if f=='go'then x.mw=E(1,aE(j.o.mw or 1));x.mat=0 end
return x
end
function w.comp(m,N)return V((T.landPrice(m,N)or 60)*0.6)end
local dY={{{false,'The Dawn crew'},{false,'Kuzin brothers'},{false,'Good Luck & Co'},{false,'Uncle Pasha\'s crew'},{false,'Two with a crowbar and one more'}},{{false,'Lindberg Builders'},{false,'Plumb Line Ltd'},{false,'Gordeyev Builders'},{false,'Brick Office'},{false,'Weber\'s men'}},
{{false,'Monolith Trust'},{false,'Colossus Company'},{false,'House of Van Dyck'},{false,'Progress Society'},{false,'Orlov Engineers'}},}function w.offers(x)local ai,cu,k={},w.wage(x.cid),C(ac()/14)
local u,a3=x.cid*1000+x.i,w.k(x)local cP=w.big(x)or 1
local ay,ew=x.mw/cP,x.mat/cP
for e=1,3 do
local function p(q,t)return aU(u+e*7,k*5+861+q,t)end
local t=e==1 and 1+p(1,3)or e==2 and 4+p(1,3)or 9+p(1,5)t=R(t,E(e+1,aE(ay/(e==3 and 1.2 or 2))))
local dV=E(1,aE(ay/t))local ev=e==1 and 7+p(2,8)or e==2 and 20+p(2,10)or 38+p(2,17)local a1=V(t*dV*cu*(e==1 and 0.9 or e==3 and 1.15 or 1)*(1+ev/100)+ew)if a3>1 then a1=dy(a1*a3)end
ai[e]={name=dY[e][p(3,5)],n=t,pace=t*cP,men=x.pay=='city'and V(t*E(1,a3/12))or V(t*E(1,a3/2)),weeks=dV,price=a1,first=aE(a1*0.4),k=e,
late=e==1 and 48+p(4,17)or e==2 and 22+p(4,13)or 5+p(4,8),scam=e==1 and 1+p(5,2)or e==2 and 1 or 0,early=e==1 and 0 or e==2 and 8+p(6,7)or 32+p(6,16)}end
return ai
end
local function bq(j,m)if j.py=='c'then local M,eN=d.Politics.ensureCityGov(m);return eN end
local h=w.firm(j.f)
return d.person.cash+(h and E(0,h.cash)or 0)end
local function bb(j,m,t)if j.py=='c'then d.Politics.treasury[m]=d.Politics.treasury[m]-t
else local h=w.firm(j.f);if h then d.Biz.payFrom(h,t)else d.person.cash=d.person.cash-t end end
end
function w.firm(aM)for t,h in ipairs(d.Biz and d.Biz.firms or{})do if h.id==aM then return h,t end end end
function w.away(h)local t=0
for M,j in pairs(T.own[h.cid]or{})do if j.w and j.cw and j.cw.f==h.id then t=t+j.cw.n end end
if h.b and h.b.cw then t=t+h.b.cw.n end
return R(t,h.workers or 0)end
function w.hands(m)local bC,aJ
for M,h in ipairs(d.Biz and d.Biz.firms or{})do
if h.cid==m and not h.illegal and h.cond>0 then local t=(h.workers or 0)-w.away(h);if t>(aJ or 0)then bC,aJ=h,t end end
end
return bC,aJ or 0
end
local da=0.75
function w.crewWeeks(ay,t)return E(1,aE(ay/(t*da)))end
function w.crew(m,N,z)local j=bp(m)[N]
if not j or not j.cw then return false end
local h=w.firm(j.cw.f)if not h or z>0 and(h.workers or 0)-w.away(h)<z then return false,g(false,'There are no free workers.')end
if j.cw.n+z<0 then return false end
return P.tx(function()j.cw.n=j.cw.n+z;if j.cw.n>0 then j.w=w.crewWeeks(j.mw,j.cw.n)end;return true end)
end
function w.gains(m,e)local t=0
for M,j in pairs(T.own[m]or{})do if j.k=='m'and not j.w and j.s==tostring(e)then t=t+1 end end
local c=L.Cities()[m].services[e]return t,t*(c and not c.built and E(1,V(c.count/5))or 1)end
function w.loss(m,e)local r=L.Cities()[m]
local c=r.services and r.services[e]local aZ,bn,cQ=0,w.gains(m,e)for S,D in pairs(w.gone[m]or{})do if D and tonumber(S:match('^(%d+):'))==e then aZ=aZ+1 end end
local aH=c and not c.built and(aZ>0 and T.plan(m).shown[e]or R(5,c.count))or 0
return aZ>0 and aI((aZ-bn)/E(1,aH),0,1)or 0,aZ,bn,aH,cQ
end
function w.lacks(m,e)return w.loss(m,e)>=1 end
local c2={[1]={12,1.5},[2]={8,0.5},[3]={16,2.5},[4]={8,1},[9]={5,0},[10]={5,0.5},[11]={7,1},[12]={5,0.3},[15]={14,3},[16]={16,3},[17]={12,2},[18]={8,1.5},[22]={8,1},[23]={8,0.7}}
function w.anger(m,N,ec)local j=T.plan(m)[N]local r=L.Cities()[m]local e=j.t=='obj'and j.k or j.t=='own'and j.o.k=='m'and(tonumber(j.o.s)or j.o.s)or j.t
if j.t=='house'then return 3+C((j.c or 5)*0.7)end
if e=='park'or e=='sq'then return 5+(r.class or 1)elseif e=='church'then return 14 elseif e=='homes'or e=='flat'or e=='social'then return 9 end
local f=c2[e]if not f then return j.t=='obj'and aC.private(e)and 10 or 0 end
if j.t=='obj'and not j.open then return 1 end
local M,aZ,bn,aH=w.loss(m,e)local bJ=aH-aZ+bn-1
if j.t=='own'and aH==0 then bJ=bn-1 end
local t=bJ>=E(1,aH)and 1 or bJ>=1 and E(2,V(f[1]/(bJ+1)))or f[1]
return ec and E(1,V(t*0.6))or t
end
function w.mood(m)local t=0
for e,f in pairs(c2)do local u=w.loss(m,e);if u>0 then t=t-f[2]*u end end
return t
end
function w.social(m,N)local z=L.Cities()[m].d
local dD=E(1,z.pop)return 2+V(z.poor/dD*22),V((z.rich+z.middle*0.25)/dD*(N<=36 and 26 or 12))
end
function w.can(m,N,f)local j=T.plan(m)[N]if not du(m)then return false end
if j.t=='obj'then
if aC.private(j.k)then if d.Power.dirty()and f~='close'and f~='move'then return true end;return false,g(false,'It is a private business. The town cannot pull it down.')end
if j.k>=5 and j.k<=8 or j.k==14 then return false,g(false,'Stations and the airfield belong to the country, not the town.')end
return true
end
if f=='raze'and j.t=='house'then
local M,M,cz=d.Politics.ensureCityGov(m)
if(j.c or 5)>2 and cz<50 then return false,g(false,'The council protects sound houses while approval is below 50%.')end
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
local S=b3(j)local bW=(w.gone[m]or{})[S]if not bW and not j.open then return false,g(false,'It is already closed for lack of money.')end
if bW and T.grade(m,j.k,j.u)<=1 then return false,g(false,'The building has fallen apart. It can only be pulled down.')end
local t=w.anger(m,N,true)return P.tx(function()if bW then b9(m,S,nil);d.Politics.changeApproval(m,2)else b9(m,S,ac());d.Politics.changeApproval(m,-t)end
aC.refresh();T.touch()d.log(g(false,'Mayor'),aC.placeName(j.k)..(bW and g(false,': open again.')or g(false,': closed, approval -')..t..'%.'))return true
end)end
function w.start(x,Z)local m,N=x.cid,x.i
local j=T.plan(m)[N]local p
local o=bp(m)[N]local aK=x.pay=='city'local h=not aK and(x.key=='shop'or x.key=='store')and T.firmNear(m,N)or nil
local bR=0
if x.a=='raze'then
if aK then local X,ah=w.can(m,N,'raze');if not X then return false,ah end;bR=(j.t=='ruin'or j.t=='wood'or j.t=='field')and 0 or w.anger(m,N)end
p={k='raze',to=aK and'clear'or'lot',c=o and o.c or nil,b=o and o.b or nil,bk=o and o.bk or nil}elseif x.a=='build'then
if aK then p={k='m',s=x.key};if j.t=='house'then bR=w.anger(m,N)end else p={k=x.key,f=h and h.id or nil,c=(o and o.c or 0)+w.usual(m,x)}end
elseif x.a=='move'then
local X,ah=w.can(m,N,'move');if not X then return false,ah end
local H=T.site(m)if not H then return false,g(false,'There is no free land left in the town.')end
p={k='m',s=x.key,mv=N,rw=x.rmw}
N=H
else p=o end
if not p then return false end
local eD=aK and'c'or nil
local be={py=p.py or eD,f=p.f or h and h.id}local aX=Z.crew and x.mat or Z.first
if bq(be,m)<aX then return false,(be.py=='c'and g(false,'The treasury has ')..d.dollars(bq(be,m))..g(false,', you need ')or g(false,'You need '))..d.dollars(aX)..'.'end
local cH
if Z.crew then
local aJ
cH,aJ=w.hands(m)if aK or not cH or Z.crew>aJ then return false,g(false,'There are no free workers.')end
end
return P.tx(function()bb(be,m,aX)p.py=be.py
p.mw=x.mw;p.st=nil
if Z.crew then p.cw={f=cH.id,n=Z.crew};p.ct=nil;p.w=w.crewWeeks(x.mw,Z.crew)
else
local b7=Z.price-Z.first
p.cw=nil;p.w=Z.weeks
p.ct={n=_(Z.name),p=Z.pace or Z.n,r=b7,q=aE(b7/Z.weeks),d=Z.late,s=Z.scam,e=Z.early,t=Z.weeks}end
if x.a=='raze'then
local S=b3(j)if S then b9(m,S,'x')end
if not aK and j.t=='own'then
local q=j.o
if q.k=='home'then local n=w.homeAt(m,N);if n then ar.removeProp(m,n)end
elseif q.k=='shop'then local O=w.firm(q.f);if O then d.Plant.rooms(O);O.ext=E(0,(O.ext or 1)-1);d.Plant.shrink(O);p.b=nil end end
end
end
bp(m)[N]=p
if bR>0 then d.Politics.changeApproval(m,-bR)end
if aK and j.t=='obj'and aC.private(j.k)then d.Mayor.susp=R(100,d.Mayor.susp+14)end
T.touch();aC.refresh()local c1=p.k=='raze'and g(false,'demolition')or p.mv and g(false,'moving: ')..d.lower(T.ownName(p))or T.ownName(p)d.log(aK and g(false,'Mayor')or g(false,'Building'),g(false,'Started: ')..c1..', '..(p.ct and p.ct.n or g(false,'own workers'))..g(false,', weeks: ')..p.w..(bR>0 and g(false,'. Approval -')..bR..'%'or'')..'.')
T.sel=N;T.d=C((N-1)/36)+1
return true
end)end
function w.homeAt(m,N)local aJ,t={},0
for M,n in ipairs(ar.props(m))do if n.at==N then return n elseif not(n.at and bp(m)[n.at]and bp(m)[n.at].k=='home')then aJ[#aJ+1]=n end end
for H=1,N do local a=bp(m)[H];if a and a.k=='home'and not a.w then local bH;for M,n in ipairs(ar.props(m))do if n.at==H then bH=true end end;if not bH then t=t+1 end end end
return aJ[t]end
function w.tick(m,j,aY)if not j.mw then j.w=j.w-1;return j.w<=0 end
local dW=j.k=='raze'and g(false,'Demolition')or T.ownName(j)local function cp(u,eI)d.log(g(false,'Building'),dW..': '..u);if eI and aY and not aY.stopReason then aY.stopReason=dW..': '..u end end
if j.cw then
local h=w.firm(j.cw.f)local t=h and R(j.cw.n,h.workers or 0)or 0
j.cw.n=t
if t<=0 then return false end
j.mw=E(0,j.mw-t*da)if j.mw<=0 then return true end
j.w=w.crewWeeks(j.mw,t)return false
end
local o=j.ct
if not o then return false end
if not o.g then
o.g=1
if aj(1000)<=o.s*10 then
cp(o.n..g(false,' vanished with the advance. Find somebody else.'),true)j.ct,j.st=nil,1
return false
end
end
local ck=R(o.q,o.r)if ck>0 then
if bq(j,m)<ck then
if not o.w then o.w=1;cp(g(false,'there is nothing to pay with, the work has stopped.'),true)end
return false
end
o.w=nil;bb(j,m,ck);o.r=o.r-ck
end
j.mw=E(0,j.mw-o.p)if j.mw>0 then
if not o.l and j.mw<=o.p and aj(100)<=o.e then
if o.r>0 then bb(j,m,R(o.r,E(0,bq(j,m))))end
cp(o.n..g(false,': finished a week early.'))
return true
end
j.w=E(1,aE(j.mw/o.p))return false
end
if not o.l and aj(100)<=o.d then
o.l=1
local t=aj(E(1,aE(o.t/2)))j.mw=t*o.p;j.w=t
cp(o.n..g(false,' are late. More weeks: ')..t..'.',true)return false
end
return true
end
function w.cleared(m,N,j)
if j.b=='wood'and j.to=='lot'then d.person.cash=d.person.cash+6 end
bp(m)[N]=j.to=='clear'and{k='clear'}or{k='lot',c=j.c}end
function w.moved(m,j)local N=j.mv
local co=T.plan(m)[N]local S=co and b3(co)if S then b9(m,S,'x')end
local t=E(4,R(8,j.rw or 8))
bp(m)[N]={k='raze',to='clear',py='c',mw=j.rw or 8,w=aE((j.rw or 8)/t),ct={n=g(false,'The same builders'),p=t,r=0,q=0,d=20,s=0,e=0,g=1,t=2}}j.mv,j.rw=nil,nil
end
local function eb(r,z)local m=r.id
if r.ghost or not m then return end
local a5,bL,a6=0,0,0
local bv={}for S,D in pairs(w.gone[m]or{})do local e=tonumber(S:match('^(%d+):'));if e then if not aC.private(e)then bv[e]=true end elseif S=='park:1'and D then a6=a6-1 end end
for M,j in pairs(T.own[m]or{})do
if j.k=='m'and not j.w then
local e=tonumber(j.s)
if e and not aC.private(e)then bv[e]=true elseif j.s=='park'then a6=a6+1 end
end
end
for e in pairs(bv)do
local bk,aZ,bn,aH,cQ=w.loss(m,e)if bn>0 and not r.services[e]then aC.newService(r,e)end
local c=r.services[e]if c then
if c.built then aC.setOpen(r,e,bn)else aC.setOpen(r,e,(aZ>=aH and 0 or aE(c.open*(1-aZ/aH)))+cQ)end
end
local bi=E(0,bn-aZ)if e==3 then a5=a5+bi*(aH==0 and 3 or 1)-bk*4 elseif e==22 then a5=a5+bi-bk
elseif e==4 or e==11 then bL=bL+bi-bk*(e==4 and 3 or 2)elseif e==15 then a5=a5-bk;bL=bL-bk*2
elseif e==16 then a6=a6+bi-bk*3;a5=a5-bk
elseif e==17 or e==18 then a6=a6+bi-bk*(e==17 and 4 or 3)end
end
for S,cE in pairs(T.fix[m]or{})do
if ac()-cE<360 then
local e=tonumber(S:match('^%d+'))if e==3 or e==22 then a5=a5+0.5 elseif e==4 or e==11 then bL=bL+0.5 elseif e>=15 and e<=18 then a6=a6+0.5 end
end
end
if next(bv)then T.touch()end
local function cy(h,t)if t~=0 then z[h]=aI((z[h]or 5)+C(R(3,t)+0.5),0,10)end end
cy('care',a5);cy('safe',bL);cy('clean',a6)end
function w.tender(x)w.job=x;d.err=nil;d.screen='tender'end
local function dR(x)
if x.a=='sec'then return g(false,'Extension')end
local j=T.plan(x.cid)[x.i]if x.a=='build'then return g(false,'Build: ')..(x.pay=='city'and _(T.MKEY[x.key][2])or({shop=g(false,'workshop'),store=g(false,'warehouse'),home=g(false,'house'),rent=g(false,'tenement')})[x.key]or d.Block.label(x.key))end
if x.a=='move'then return g(false,'Move: ')..T.nameOf(x.cid,x.i)end
if x.a=='go'then return g(false,'Finish what was begun')end
if j.t=='own'and j.o.k=='lot'and j.o.b and j.o.b~='wood'then return(j.o.b=='house'and g(false,'Pull down: ')or g(false,'Clear: '))..d.lower(_(T.LAND[j.o.b]))end
return(j.t=='own'and j.o.b=='wood'or j.t=='wood')and g(false,'Fell the grove')or g(false,'Pull down: ')..T.nameOf(x.cid,x.i)end
local function ej()local x=w.job
if not x then d.screen='town';return end
local m=x.cid
local aK=x.pay=='city'
local dH=bp(m)[x.i]local ex=bq({py=aK and'c'or nil,f=x.fid or dH and dH.f or(x.key=='shop'or x.key=='store')and(T.firmNear(m,x.i)or{}).id or nil},m)d.header(dR(x),(aK and g(false,'treasury ')or g(false,'you have '))..d.dollars(ex)..g(false,' · a worker gets ')..d.dollars(w.wage(m))..g(false,'/wk'))
local function bo(Z)if x.a=='sec'then
local X,ah=d.Plant.begin(x,Z)if X then w.job=nil;d.screen='plant'else d.err=ah or g(false,'Not now.')end
return
end
local X,ah=w.start(x,Z)if X then w.job=nil;d.screen='town';T.cid=m;T.mode=nil else d.err=ah or g(false,'Not now.')end
end
local b=74
local b8=(x.a=='raze'or x.a=='build'and T.plan(m)[x.i].t=='house')and aK and w.anger(m,x.i)or 0
local W=(T.plan(m)[x.i]or{}).t
if W=='ruin'or W=='wood'or W=='field'then b8=0 end
for M,h in ipairs(w.offers(x))do
d.card(8,b,464,130)d.bold(18,b+7,_(h.name),440,20)d.text(18,b+35,g(false,'people ')..h.men..g(false,' · weeks ')..h.weeks..g(false,' · total ')..d.dollars(h.price),440,19)d.text(18,b+61,g(false,'may be late: ')..h.late..'%'..(h.early>0 and h.weeks>1 and g(false,' · early: ')..h.early..'%'or''),440,17)
d.text(18,b+85,h.scam>0 and g(false,'may vanish')or g(false,'never let down'),270,17)d.text(18,b+106,h.scam>0 and g(false,'with the advance: ')..h.scam..'%'or g(false,'anybody'),270,17)d.btn(266,b+82,198,42,g(false,'Advance ')..d.dollars(h.first),function()
d.confirm(dR(x)..'?',_(h.name)..g(false,': advance ')..d.dollars(h.first)..g(false,' now, the rest ')..d.dollars(h.price-h.first)..g(false,' in weekly parts.')..(b8>0 and g(false,' Approval -')..b8..'%.'or''),function()bo(h)end,g(false,'Hire'))
end)b=b+136
end
if not aK then
local h,aJ=w.hands(m)d.bold(16,b+4,g(false,'With your own workers'),448,19)if h then
d.text(16,b+30,h.name..g(false,': free ')..aJ..g(false,' · materials ')..d.dollars(x.mat),448,17)
local a=8
for M,t in ipairs(aJ>=100 and{20,60,100}or aJ>=20 and{5,10,20}or{1,3,6})do
if t==1 or t<=aJ then
d.btn(a,b+54,150,50,t..g(false,' ppl · ')..w.crewWeeks(x.mw,t)..g(false,' wk'),function()bo({crew=t})end)a=a+157
end
end
d.wrap(g(false,'Wages go on as usual, but the shop has fewer hands. You can add or recall people later.'),b+112,444,20,3)
else d.wrap(g(false,'You need a business in this town with workers to spare.'),b+30,444,21,2)end
else
d.wrap((b8>0 and g(false,'People will be angry: approval -')..b8..'%. 'or'')
..(x.a=='move'and g(false,'First the new one is built, then the same people pull down the old one. The town loses nothing.')or x.key=='social'and(function()local f,k=w.social(m,x.i);return g(false,'When it is finished, the poor add +')..f..g(false,'%, the well-off neighbours take -')..k..'%.'end)()
or g(false,'New bidders come every two weeks. If the treasury is empty, the work stops.')),b+6,444,22,5)end
d.bottom(d.go(x.a=='sec'and'plant'or'town'))
end
local function ei()local m,N=T.cid or L.S(d.hero),T.sel
if not m or not N or not du(m)then d.screen='town';return end
local j=T.plan(m)[N]local bU=T.nameOf(m,N)local M,eO,cz=d.Politics.ensureCityGov(m)d.header(bU,g(false,'treasury ')..d.dollars(eO)..g(false,' · approval ')..cz..'%')
local b=76
local function b5(cK,cW,aS)d.card(8,b,464,92,aS)d.bold(18,b+8,cK,436,21)d.wrap(cW,b+37,436,22,2)b=b+100
end
local function cY(aS)return function()local X,ah=aS();if not X then d.err=ah or g(false,'Not now.')end end end
local X,eP=w.can(m,N,'raze')
if not X then d.wrap(eP or g(false,'The town can do nothing with this plot.'),84,444,25);d.bottom(d.go('town'));return end
local f=w.anger(m,N)local eB=j.t=='ruin'or j.t=='wood'or j.t=='field'local dF=w.plan(m,N,'raze',nil,'city')
local S=j.t=='obj'and tostring(j.k)or j.t=='own'and j.o.s or j.t
local bW=j.t=='obj'and w.gone[m]and w.gone[m][b3(j)]local cT=j.t=='obj'and aC.private(j.k)if T.MKEY[S]and not cT then
local dv=w.plan(m,N,'move',S,'city')b5(g(false,'Move · about ')..d.dollars(w.usual(m,dv)),g(false,'build a new one on free land, then pull this down; nobody is hurt'),function()w.tender(dv)end)
end
if j.t=='obj'and not cT then
local c=T.grade(m,j.k,j.u)if j.open and c<9 then b5(g(false,'Repair · ')..d.dollars(T.fixCost(m,j.k,c)),g(false,'condition ')..c..g(false,'/10, will rise by 4; approval +2%'),cY(function()return T.repair(m,j.k,j.u)end))end
if bW then b5(g(false,'Open again'),g(false,'condition ')..c..g(false,'/10, approval +2%; the service will cost money again'),cY(function()return w.close(m,N)end))elseif j.open then b5(g(false,'Close · approval -')..w.anger(m,N,true)..'%',g(false,'free and saves the budget, but the building decays and falls apart in about two years'),cY(function()return w.close(m,N)end))end
end
local eJ=eB and g(false,'nobody minds')or g(false,'approval -')..f..'%'local d9=cT and g(false,'; the owner will complain, auditors may notice')or j.t=='obj'and f>=5 and g(false,'; the town has no other')or j.t=='house'and g(false,'; the price includes paying off the tenants')or''
b5(g(false,'Pull down · about ')..d.dollars(w.usual(m,dF)),eJ..d9,function()w.tender(dF)end)d.wrap(g(false,'The wise order: build a replacement first, then pull down. The freed plot can take any building.'),b+6,444,23,3)
d.bottom(d.go('town'))end
P.reg('works',{reset=function()w.gone,w.job={},nil end,city_mod=eb,extra=function()return{g=w.gone}end,setExtra=function(a)w.gone,w.job=a.g or{},nil;if next(w.gone)and#L.Cities()>0 then aC.refresh();T.touch()end end,
screens={tender=ej,orders=ei},})
end
do
local d=P.V
local C,R,E,V,aI=P.math.fl,P.math.min,P.math.max,P.math.round,P.math.clamp
local g,aU=d.L,d.roll
local L,aC,b0,ar,ak=d.World,d.Civic,d.Hero,d.Items,d.Transit
local function _(D)return g(D[1],D[2])end
local function d7(c)return d.Town and d.Town.word(c)or''end
local ab={sold={},seen={}}d.Market=ab
local function ac()return d.elapsed or 0 end
local cc={{1,'cart',{false,'"Swift" bicycle'},1890,2100,22,1.5,1.1,0,0,10,15,{false,'light, needs no hay'}},{2,'cart',{false,'Farm cart'},0,1960,38,2.0,1.7,0,0,60,90,{false,'carries a lot, moves slowly'}},
{3,'cart',{false,'Sprung chaise'},0,1945,66,1.5,1.1,0,0,40,60,{false,'quick, made for travel'}},{4,'cart',{false,'Covered wagon'},0,1945,88,2.1,1.8,0,0,120,190,{false,'almost a house on wheels'}},
{5,'car',{false,'Forward T'},1910,1930,260,1.1,0.75,14,18,90,140,{false,'simple and tough'}},{6,'car',{false,'Fallow'},1928,1952,340,1.0,0.6,18,20,110,170,{false,'a family car'}},{7,'car',{false,'Volant Luxe'},1932,1960,620,0.9,0.5,24,24,120,190,{false,'fast and expensive'}},
{8,'car',{false,'Percheron lorry'},1924,1962,480,1.2,0.8,9,26,320,520,{false,'a lorry for business'}},{9,'car',{false,'Grasshopper motorcycle'},1920,2100,140,0.9,0.55,12,12,15,20,{false,'cheap and breezy'}},
{10,'car',{false,'Dawn'},1954,1986,420,0.9,0.45,15,24,120,200,{false,'a reliable town car'}},{11,'car',{false,'Boar off-roader'},1947,2100,560,0.8,0.6,4,28,170,260,{false,'not afraid of bad roads'}},
{12,'car',{false,'Pony'},1958,1992,250,1.0,0.55,20,16,70,110,{false,'tiny, but your own'}},{13,'car',{false,'Meridian'},1978,2100,720,0.8,0.35,16,30,140,230,{false,'made for long roads'}},{14,'car',{false,'Atlas truck'},1960,2100,900,1.0,0.6,8,36,650,1100,{false,'carries a whole workshop'}},
{15,'boat',{false,'Punt'},0,2100,30,2.2,2.2,0,0,40,60,{false,'for lakes and quiet shores'}},{16,'boat',{false,'Sailing boat'},0,2100,74,1.4,1.4,0,0,70,110,{false,'goes under sail'}},{17,'boat',{false,'Seagull launch'},1918,2100,280,0.8,0.8,0,0,90,140,{false,'the fastest on water'}},
}ab.CARS=cc
local d1={cart=2,car=6,boat=15}function ak.spec(D)return cc[D.m or d1[D.kind]or 2]end
function ak.name(D)local u=cc[D.m or 0]return u and _(u[3])or D.kind=='car'and g(false,'Automobile')or D.kind=='cart'and g(false,'Cart')or g(false,'Boat')
end
function ak.hexHours(D,en)local u=ak.spec(D);return u[en and 8 or 7]end
function ak.tank(D)return E(1,ak.spec(D)[10])end
function ak.fixCost(D)local em=ar.ownedHome[L.S(d.hero)or 0]return E(4,V(ak.spec(D)[6]*0.045*(d.Home.has(em,'garage')and 0.5 or 1)))
end
function ak.value(D)return E(3,V(ak.spec(D)[6]*(0.1+0.055*D.cond)))end
local function di(z)return C(ac()/z)+(d.year or 0)*3 end
local dc={{false,'the pharmacist\'s widow'},{false,'a retired captain'},{false,'a garage at the edge of town'},{false,'a physics teacher'},{false,'the heirs'},{false,'a hill farmer'},{false,'a former cabman'},{false,'a dealer'}}
function ab.vehicles(m)local r=L.Cities()[m]if not r or r.ghost then return{}end
local k,ai=di(14),{}local ci={}local dM=false
for M,o in ipairs(r.cells)do for z=1,6 do local t=L.near(o,z);if t and L.W(t)~=nil then dM=true end end end
for M,u in ipairs(cc)do
if d.year>=u[4]and d.year<=u[5]+22 and(u[2]~='boat'or dM)then ci[#ci+1]=u end
end
local t=3+R(3,r.class)local ca={}for e=1,t do
local u=ci[aU(m*71+e,k+91,#ci)]if u and not ca[u[1]]then
ca[u[1]]=true
local bg=d.year<=u[5]and aU(m*73+e,k+92,3)==1 and(u[2]~='car'or r.class>=2)
local bF=bg and 10 or 1+aU(m*79+e,k+93,8)local dK=bg and 10 or R(9,bF+aU(m*83+e,k+94,3)-1)local co=d.year>u[5]and 0.8 or 1
local a1=E(4,V(u[6]*(bg and 1 or(0.16+0.065*dK))*co*(88+aU(m*89+e,k+95,27))/100))local S=m..':'..k..':'..u[1]
if not ab.sold[S]then ai[#ai+1]={s=u,new=bg,cond=bF,said=dK,price=a1,key=S,who=dc[aU(m+e*7,k+96,#dc)]}end
end
end
return ai
end
function ab.sharp(l)return b0.craftLevel(l,6)>=20 or b0.craftLevel(l,19)>=20 end
function ab.buyVehicle(j)
local l=d.person
if l.cash<j.price then return false,g(false,'You are short of ')..d.dollars(j.price-l.cash)..'.'end
return P.tx(function()l.cash=l.cash-j.price
ab.sold[j.key]=ac()local cs=1
for M,D in ipairs(ak.vehicles)do cs=E(cs,D.id+1)end
ak.vehicles[#ak.vehicles+1]={id=cs,kind=j.s[2],hex=d.hero,cond=j.cond,fuel=j.s[2]=='car'and C(j.s[10]/(j.new and 1 or 3))or 0,m=j.s[1]}ak.activeVid=cs;ak.syncHere()d.log(g(false,'Purchase'),_(j.s[3])..', '..d.dollars(j.price)..'.')
if j.said>j.cond then d.err=g(false,'It turned out the condition is not ')..j.said..g(false,' but ')..j.cond..'/10.'end
return true
end)end
function ab.sellVehicle(D)local dp=ak.value(D)return P.tx(function()d.person.cash=d.person.cash+dp
for e,O in ipairs(ak.vehicles)do if O==D then table.remove(ak.vehicles,e);break end end
ak.activeVid=0;ak.syncHere();L.updateRoutes()d.err=g(false,'Sold for ')..d.dollars(dp)..'.'return true
end)end
local function ea(a,b,u)
local al,bh=L.Art,d.oy
b=b+bh;d.oy=0
local aM,e=u[1],u[2]local function by(aw,p)al.stroke({aw-p,b,aw-C(p*0.7),b-C(p*0.7),aw,b-p,aw+C(p*0.7),b-C(p*0.7),aw+p,b,aw+C(p*0.7),b+C(p*0.7),aw,b+p,aw-C(p*0.7),b+C(p*0.7),aw-p,b});al.ink(aw-1,b-1,3,3)end
if aM==1 or aM==9 then
by(a+12,10);by(a+46,10)al.stroke({a+12,b,a+22,b-16,a+40,b-16,a+28,b,a+12,b,a+22,b-16,a+20,b-20,a+26,b-20,a+22,b-16,a+28,b,a+40,b-16,a+46,b,a+39,b-22,a+45,b-24})if aM==9 then al.ink(a+24,b-12,14,9);al.ink(a+18,b-22,18,4)end
elseif e=='cart'then
by(a+14,9);by(a+46,9)al.stroke({a+4,b-10,a+58,b-10,a+62,b-22,a+2,b-22,a+4,b-10,a+4,b-16,a+60,b-16})if aM==4 then al.stroke({a+4,b-22,a+6,b-38,a+20,b-43,a+44,b-43,a+58,b-38,a+60,b-22,a+44,b-22,a+44,b-43,a+20,b-43,a+20,b-22})elseif aM==3 then al.stroke({a+4,b-22,a+8,b-36,a+30,b-38,a+34,b-30,a+14,b-22})end
al.stroke({a+60,b-14,a+74,b-12})elseif e=='boat'then
al.stroke({a+2,b-8,a+70,b-8,a+60,b+4,a+12,b+4,a+2,b-8,a+12,b-4,a+66,b-4})if aM==16 then al.stroke({a+34,b-8,a+34,b-44,a+60,b-12,a+34,b-12,a+34,b-40,a+14,b-12,a+34,b-12})elseif aM==17 then al.stroke({a+24,b-8,a+28,b-20,a+46,b-20,a+50,b-8,a+37,b-8,a+37,b-20})end
al.stroke({a-2,b+8,a+8,b+6,a+18,b+8,a+28,b+6,a+38,b+8,a+48,b+6,a+58,b+8,a+70,b+6})elseif aM==8 or aM==14 then
by(a+14,8);by(a+58,8)al.stroke({a+2,b-5,a+2,b-30,a+42,b-30,a+42,b-5,a+2,b-5,a+2,b-22,a+42,b-22,a+42,b-14,a+2,b-14})al.stroke({a+44,b-5,a+44,b-28,a+58,b-28,a+63,b-16,a+72,b-14,a+72,b-5,a+44,b-5});al.stroke({a+48,b-17,a+48,b-24,a+56,b-24,a+59,b-17,a+48,b-17})
else
local cn=aM==13 or aM==10 or aM==12
by(a+15,8);by(a+56,8)al.stroke({a+2,b-4,a+2,b-15,a+14,b-18,a+20,b-(cn and 29 or 33),a+(cn and 42 or 46),b-(cn and 29 or 33),a+(cn and 52 or 48),b-18,a+70,b-14,a+72,b-4,a+2,b-4,a+2,b-10,a+72,b-10})al.stroke({a+19,b-18,a+23,b-27,a+32,b-27,a+32,b-18,a+19,b-18});al.stroke({a+35,b-18,a+35,b-27,a+42,b-27,a+46,b-18,a+35,b-18})
end
d.oy=bh
end
local function ef()local m,l=L.S(d.hero),d.person
local r=m and L.Cities()[m]if not r or r.ghost then d.screen='map';return end
d.header(g(false,'Vehicle market'),g(false,'Wallet ')..d.dollars(l.cash)..g(false,' · offers change every two weeks'))
local av=ab.vehicles(m)if#av==0 then d.wrap(g(false,'Nobody is selling anything now. Come back in a couple of weeks.'),84,444,26)end
local f,k=d.pager(632,#av,4)for e=f,k do
local j=av[e]
local u,b=j.s,70+(e-f)*138
local bH=j.new or ab.sharp(l)or ab.seen[j.key]d.card(8,b,464,132)ea(20,b+56,u)d.bold(108,b+8,_(u[3]),240,20)d.bold(352,b+8,d.dollars(j.price),112,20,true)d.text(108,b+34,j.new and g(false,'new, 10/10')or bH and(g(false,'checked: ')..j.cond..'/10')or(g(false,'the owner says ')..j.said..'/10'),250,17)
d.text(108,b+56,_(u[13])..(j.new and''or' · '.._(j.who)),356,16)d.text(18,b+80,g(false,'cargo +')..u[11]..g(false,' kg')..(u[10]>0 and g(false,' · tank ')..u[10]or''),216,16)d.text(18,b+102,g(false,'an hour: ')..C(5/u[8]+0.5)..g(false,' km on a road'),216,16)
if not bH then
d.btn(236,b+80,112,46,g(false,'Check $3'),function()if l.cash<3 then d.err=g(false,'You need $3.');return end
P.tx(function()l.cash=l.cash-3;ab.seen[j.key]=ac()end)d.err=j.cond<j.said and g(false,'The mechanic shook his head: really ')..j.cond..'/10.'or g(false,'The mechanic nodded: the owner is honest.')
end)end
d.btn(352,b+80,112,46,g(false,'Buy'),function()d.confirm(g(false,'Buy: ').._(u[3])..'?',g(false,'Price ')..d.dollars(j.price)..g(false,', condition ')..(bH and j.cond or j.said)..'/10'..(bH and''or g(false,' by the owner\'s word'))..g(false,'. You have ')..d.dollars(l.cash)..'.',function()
local X,ah=ab.buyVehicle(j);if X then d.open('transit',2)else d.err=ah end
end,g(false,'Buy'))end)end
d.bottom(d.go('transit'))end
local bs={{{false,'Attic room'},0.30,1,false,{},1,{false,'a low ceiling and the best view in town'},{{1}}},
{{false,'Flat'},0.62,2,false,{},2,{false,'two rooms, the neighbours hear everything'},{{2}}},{{false,'Old cottage'},0.55,2,true,{garden=1},1,{false,'it creaks, but has an apple tree'},{{2},{1,1}}},
{{false,'House'},1.0,3,true,{},1,{false,'solid walls and a yard'},{{2,1},{3}}},{{false,'Large flat'},1.15,4,false,{books=1},3,{false,'tall windows, parquet, a library'},{{4}}},{{false,'House with a workshop'},1.3,4,true,{work=1},1,{false,'the former owner was a joiner'},{{4},{2,2},{3,1}}},
{{false,'Mansion'},2.6,8,true,{stove=1,books=1,garden=1},2,{false,'stucco, a garden and echoing halls'},{{4,4},{3,3,2}}},{{false,'Long barrack'},0.95,6,true,{},1,{false,'one floor, six doors in a row'},{{6}}},
{{false,'Long two-storey house'},2.4,10,true,{stove=1},2,{false,'two floors of five rooms, fit for an inn'},{{5,5}}},{{false,'Tenement house'},3.0,12,true,{pipes=1},3,{false,'twelve rooms, four floors and an eternal draught on the stairs'},{{3,3,3,3},{4,4,4}}},
{{false,'Tower house'},0.9,3,true,{},1,{false,'one room per floor: tea is upstairs'},{{1,1,1},{1,1,1,1}}},}ab.HOMES=bs
function ab.homeName(n)return n and n.tp and bs[n.tp]and _(bs[n.tp][1])or g(false,'Own house')end
function ab.hasYard(n)return not n.tp or bs[n.tp]==nil or bs[n.tp][4]end
function ab.homes(m)local r=L.Cities()[m]local dg=r and not r.ghost and ar.homePrice(r)if not dg then return{}end
local k,ai,ca=di(28),{},{}for e=1,3+R(3,r.class)do
local bY=aU(m*61+e,k+71,#bs)local dT=aU(m*71+e,k+74,#bs[bY][8])local n=bs[bY]if r.class>=n[6]and not ca[bY]then
ca[bY]=true
local bF=1+aU(m*67+e,k+72,9)local S='h'..m..':'..k..':'..bY
if not ab.sold[S]then
local cR=0
for M,q in ipairs(n[8][dT])do cR=cR+q end
ai[#ai+1]={tp=bY,h=n,shape=n[8][dT],rooms=cR,cond=bF,key=S,price=E(20,V(dg*n[2]*(0.34+0.07*bF)*(90+aU(m+e,k+73,21))/100))}end
end
end
table.sort(ai,function(a,b)return a.price<b.price end)
return ai
end
function ab.buyHome(m,j)local l,r=d.person,L.Cities()[m]if l.cash<j.price then return false,g(false,'You are short of ')..d.dollars(j.price-l.cash)..'.'end
return P.tx(function()l.cash=l.cash-j.price
local dI=V((aC.monthlyRoomRent(r)or 40)*j.h[2])
local aQ={}for e in pairs(j.h[5])do aQ[e]=1 end
local bg={cond=j.cond,upkeep=E(4,V(dI*0.18)),tenant=false,rentRate=dI,tp=j.tp,f=j.h[2],up=aQ}d.Home.rooms(bg,j.shape)for N,n in pairs(d.Owner.notice(m))do if n~=true and n.key==j.key then bg.at=N end end
d.estate=ar.addProp(m,bg)if bg.at then d.Town.own[m]=d.Town.own[m]or{};d.Town.own[m][bg.at]={k='home'};d.Town.touch()end
ab.sold[j.key]=ac()d.log(g(false,'Home'),_(j.h[1])..', '..L.title(r)..g(false,': bought for ')..d.dollars(j.price)..'.')
return true
end)end
local function dq(a,b,ad,aR)d.House.facade(a,b,ad,aR)end
local function eh()local m,l=L.S(d.hero),d.person
local r=m and L.Cities()[m]if not r or r.ghost then d.screen='map';return end
d.header(g(false,'Homes for sale'),L.title(r)..g(false,' · wallet ')..d.dollars(l.cash)..g(false,' · new every month'))
local av=ab.homes(m)if#av==0 then d.wrap(g(false,'Nothing is for sale now. Come back in a month.'),84,444,26)end
local f,k=d.pager(632,#av,4)for e=f,k do
local j=av[e]local b=70+(e-f)*138
d.card(8,b,464,132)
dq(14,b+84,j.shape,j.h[4])d.bold(104,b+8,_(j.h[1]),250,20)d.bold(356,b+8,d.dollars(j.price),108,20,true)d.text(104,b+34,g(false,'rooms ')..j.rooms..(#j.shape>1 and g(false,', floors ')..#j.shape or'')..g(false,' · cond. ')..j.cond..'/10'..(j.h[4]and g(false,' · yard')or''),356,17)
d.text(104,b+56,_(j.h[7]),356,16)local a={}for M,am in ipairs(d.Home and d.Home.UP or{})do if j.h[5][am[1]]then a[#a+1]=d.lower(d.Home.upName(am,m))end end
for M,am in ipairs(d.Home and d.Home.ROOMS or{})do if j.h[5][am[1]]then a[#a+1]=d.lower(_(am[2]))end end
d.text(18,b+94,#a>0 and g(false,'included: ')..table.concat(a,', ')or j.cond<4 and g(false,'needs a lot of repair')or'',326,16)
d.btn(352,b+80,112,46,g(false,'Buy'),function()d.confirm(g(false,'Buy: ').._(j.h[1])..'?',g(false,'Price ')..d.dollars(j.price)..g(false,', condition ')..j.cond..g(false,'/10. You have ')..d.dollars(l.cash)..'.',function()
local X,ah=ab.buyHome(m,j);if X then d.screen='estate'else d.err=ah end
end,g(false,'Buy'))end)end
d.bottom(d.go('housing'))end
local function eg()local n,m=d.Home.target()if not n then d.screen=L.S(d.hero)and'housing'or'map';return end
local l,r=d.person,L.Cities()[m]
local aQ=n.up or{}local dt=n==ar.ownedHome[m]and l.housing=='own'd.header(ab.homeName(n),L.title(r)..g(false,' · condition ')..n.cond..'/10 · '..d7(n.cond))d.card(8,72,464,96)dq(14,160,d.Home.shape(n),ab.hasYard(n))
d.text(116,82,g(false,'Upkeep $')..E(1,V(n.upkeep/4))..g(false,' a week'),348,18)d.text(116,108,g(false,'Would sell for ')..d.dollars(ar.homeValue(m,n)),348,18)d.bold(116,134,n.tenant and(n.cond>=3 and g(false,'Income $')..ar.rentIncome(n,r)..g(false,' a week')or g(false,'No tenants: needs repair'))or dt and g(false,'You live here')or g(false,'Empty'),348,19)
d.bold(16,182,g(false,'How it is used'),448,19)local function cN(b,b4,cK,cW,aS)d.card(8,b,464,58,aS)if b4 then d.box(11,b+3,458,52);d.box(12,b+4,456,50)end
d.bold(20,b+6,(b4 and'● 'or'')..cK,440,19)d.text(20,b+32,cW,440,16)end
cN(210,dt,g(false,'I live here'),g(false,'your own home: +75 energy, stress -8 a night'),function()if d.Home.ownRooms(n)==0 then d.err=g(false,'Every room is let, there is nowhere to sleep. Keep at least one.');return end
P.tx(function()ar.moveInto(m,n)end)end)cN(274,n.tenant and n.mode==nil,g(false,'Let to a family'),'$'..ar.rentIncome(n,r,'family')..g(false,' a week, calm wear'),function()if n.cond<3 then d.err=g(false,'Repair first: at least 3/10.');return end
P.tx(function()n.tenant,n.mode=true,nil;ar.syncHousing()end)if l.housing=='none'then d.err=g(false,'Let. Now you need a bed yourself: see Where I live.')end
end)local cB=d.Home.roomIncome(n,r)cN(338,n.tenant and n.mode~=nil,g(false,'Let room by room'),cB>0 and('$'..cB..g(false,' a week, rooms let: ')..d.Home.count(n,'rent')+d.Home.count(n,'dorm')+d.Home.count(n,'shop')+d.Home.count(n,'plant'))or g(false,'first set rooms aside for it'),function()
if n.cond<3 then d.err=g(false,'Repair first: at least 3/10.');return end
local function b4()P.tx(function()n.tenant,n.mode=true,'rooms';ar.syncHousing()end)end
if cB>0 then b4()else
local t,a1,bo=d.Home.allLet(n,'rent')
d.confirm(g(false,'Turn every room into one to let?'),g(false,'Rooms: ')..t..g(false,', price ')..d.dollars(a1)..g(false,'. One by one they can be changed in Rooms.'),function()if bo()then b4()end end,g(false,'Do it'))
end
end)d.btn(8,408,228,56,g(false,'Repair $')..ar.repairCost(m,n)..' (+1)',function()local o=ar.repairCost(m,n)if n.cond>=10 then d.err=g(false,'It is in top condition.');return end
if l.cash<o then d.err=g(false,'Not enough money.');return end
P.tx(function()l.cash=l.cash-o;n.cond=n.cond+1;n.wear=0 end)end)d.btn(244,408,228,56,g(false,'Rooms')..': '..d.Home.total(n),d.go('home_up'))if not aQ.furn then d.btn(8,470,464,52,g(false,'Furniture for tenants · $22 (+20% rent)'),function()d.Home.buildKey('furn')end)
else d.text(16,484,g(false,'Furnished for tenants: +20% rent.'),448,18)end
d.btn(8,530,464,52,g(false,'Sell for ')..d.dollars(ar.homeValue(m,n)),function()local D=ar.homeValue(m,n)d.confirm(g(false,'Sell it?'),ab.homeName(n)..g(false,'. You will get ')..d.dollars(D)..g(false,'. The deal cannot be undone.'),function()
P.tx(function()l.cash=l.cash+D;ar.removeProp(m,n);d.estate=nil;d.log(g(false,'Home'),ab.homeName(n)..', '..L.title(r)..g(false,': sold for ')..d.dollars(D)..'.')end)d.open('housing',2)end,g(false,'Sell'))end)d.wrap(g(false,'Each home beyond the first is taxed $4 a month. Rent grows with condition, heating, water and light.'),594,444,22,4)
d.bottom(function()d.open('housing',2)end)end
P.reg('market',{reset=function()ab.sold,ab.seen={},{}end,week_end=function()for M,r in ipairs({ab.sold,ab.seen})do for e,z in pairs(r)do if ac()-z>60 then r[e]=nil end end end
for M,D in ipairs(ak.vehicles)do
local n=ar.ownedHome[L.S(D.hex)or 0]if not d.Home.has(n,'garage')then
D.wear=(D.wear or 0)+1
if D.wear>=20 then D.wear=0;D.cond=E(1,D.cond-1)end
end
end
end,extra=function()local dU,dr={},{}for M,D in ipairs(ak.vehicles)do dU[D.id]={m=D.m,w=D.wear}end
for m,n in pairs(ar.ownedHome)do dr[m]={t=n.tp,f=n.f,m=n.mode,r=n.r,a=n.at}end
return{v=dU,h=dr,s=ab.sold,e=ab.seen}end,setExtra=function(a)ab.sold,ab.seen=a.s or{},a.e or{}for M,D in ipairs(ak.vehicles)do local f=a.v and a.v[D.id];if f then D.m,D.wear=f.m,f.w end end
for m,f in pairs(a.h or{})do local n=ar.ownedHome[m];if n then n.tp,n.f,n.mode,n.r,n.at=f.t,f.f,f.m,f.r,f.a end end
end,screens={cars=ef,homes=eh,estate=eg},})
end
do
local d=P.V
local aa,aA=d.Iso,d.Home
local C,R,E,V,aI=P.math.fl,P.math.min,P.math.max,P.math.round,P.math.clamp
local g,aU=d.L,d.roll
local L,ar=d.World,d.Items
local function _(D)return g(D[1],D[2])end
local Q={f=1,c=1,up=nil,pick=false}
d.House=Q
local s,aB,bZ=aa.path,aa.mark,aa.tree
local function G(a,b,i,n)s({a,b,a+i,b,a+i,b+n,a,b+n,a,b});aB({a,b,a+i,b,a+i,b+n,a,b+n})end
local function F(a,b,i,n)local l,au={},false
if i>=n then for e=0,n-1 do local f,k=a,a+i-1;if au then f,k=k,f end;au=not au;l[#l+1]=f;l[#l+1]=b+e;l[#l+1]=k;l[#l+1]=b+e end
else for e=0,i-1 do local f,k=b,b+n-1;if au then f,k=k,f end;au=not au;l[#l+1]=a+e;l[#l+1]=f;l[#l+1]=a+e;l[#l+1]=k end end
s(l);aB({a,b,a+i-1,b,a+i-1,b+n-1,a,b+n-1})end
local function aN(a,b,i,n,aP)aa.hatch(a,b,a+i,b,a+i,b+n,a,b+n,aP or 3)end
local function aV(a,b,i,n,aP)aa.hatch(a,b,a,b+n,a+i,b+n,a+i,b,aP or 3)end
local function at(a,b,p)local l,au={},false
for e=-p,p do local q=C((p*p-e*e)^0.5+0.5);local f,k=a-q,a+q;if au then f,k=k,f end;au=not au;l[#l+1]=f;l[#l+1]=b+e;l[#l+1]=k;l[#l+1]=b+e end
s(l);aB({a-p,b-p,a+p,b-p,a+p,b+p,a-p,b+p})end
local function ap(a,b,p)local l={};for e=0,10 do local f=e*math.pi/5;l[#l+1]=a+p*math.cos(f);l[#l+1]=b+p*math.sin(f)end;s(l)end
local function as(a,c,dN)at(a,c-(dN and 15 or 20),2)if dN then F(a-2,c-12,5,7);s({a+2,c-6,a+7,c-6,a+7,c,a+8,c,a+8,c-7,a+2,c-7})
else F(a-2,c-17,5,9);s({a-2,c-8,a-2,c,a-1,c,a-1,c-8,a+2,c-8,a+2,c,a+1,c,a+1,c-8})end
end
local function dC(a,b,i,n)s({a+2,b+n-3,a+i*0.4,b+4,a+i*0.6,b+n-5,a+i*0.75,b+5,a+i-2,b+n-3});G(a,b,i,n)end
local function cb(a,b,i,n)s({a+i/2,b,a+i/2,b+n,a+i/2,b+n*0.4,a,b+n*0.4,a+i,b+n*0.4})
s({a+1,b,a+4,b+n*0.5,a+1,b+n,a+2,b,a+1,b+n});s({a+i-1,b,a+i-4,b+n*0.5,a+i-1,b+n,a+i-2,b,a+i-1,b+n})G(a,b,i,n);s({a-2,b+n+1,a+i+2,b+n+1})end
local function eq(a,b,t)s({a,b,a,b+t,a-5,b+t+5,a+5,b+t+5,a,b+t,a-3,b+t+4,a+3,b+t+4})end
local az={}Q.DRAW=az
function az.bed(a,i,r,c,u)local k=R(i-4,46)F(a+2,c-20,3,20);G(a+5,c-15,9,5);aN(a+15,c-14,k-18,8,3);G(a+5,c-14,k-6,9);F(a+k-2,c-12,2,12);s({a+5,c-4,a+k-2,c-4})if i>58 then G(a+i-12,c-11,10,11);s({a+i-7,c-11,a+i-7,c-16,a+i-11,c-16,a+i-9,c-22,a+i-5,c-22,a+i-3,c-16,a+i-7,c-16})end
cb(a+C(i/2)-7,r+6,15,17)end
function az.kitchen(a,i,r,c,u,cO)s({a+9,c-27,a+7,c-31,a+10,c-34,a+8,c-38})F(a+6,c-25,9,4);G(a+2,c-20,17,20);F(a+6,c-12,9,7);s({a+4,c-16,a+17,c-16})if cO and i>50 then G(a+21,c-33,13,33);s({a+21,c-22,a+34,c-22});F(a+23,c-19,2,6);a,i=a+14,i-14 end
local q=a+24
if i>44 then s({q,c,q,c-13,q-2,c-13,a+i-3,c-13,a+i-3,c-14,q-2,c-14,q-2,c-13});s({a+i-6,c-13,a+i-6,c});ap(q+7,c-17,2);G(q+13,c-19,4,5)end
local b=r+15
for e=0,2 do G(a+i-8-e*7,b-6-e%2*2,4,6+e%2*2)end
s({a+i-26,b,a+i-2,b,a+i-2,b+1,a+i-26,b+1})
end
function az.living(a,i,r,c,u)if i>60 then
if d.year>=1955 then G(a+i-17,c-20,15,12);G(a+i-15,c-18,9,8);s({a+i-10,c-20,a+i-14,c-28,a+i-10,c-20,a+i-5,c-27})else G(a+i-16,c-20,14,12);aV(a+i-14,c-18,10,8,2)end
s({a+i-15,c-8,a+i-15,c,a+i-15,c-8,a+i-4,c-8,a+i-4,c})
end
as(a+16,c-2,true)local k=R(i-8,42)G(a+2,c-14,5,12);G(a+k-2,c-14,5,12);G(a+7,c-9,k-9,6);aN(a+8,c-19,k-11,9,5);G(a+7,c-20,k-9,12)s({a+4,c-2,a+4,c});s({a+k,c-2,a+k,c})dC(a+C(i/2)-10,r+8,20,13)end
function az.books(a,i,r,c,u)
local k=i>52 and i-22 or i-4
if i>52 then as(a+i-11,c-1,true);G(a+i-17,c-10,12,9);s({a+i-18,c-10,a+i-18,c-22,a+i-15,c-22,a+i-15,c-10})end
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
function az.work(a,i,r,c,u)
local k=R(i-4,48)F(a+8,c-22,10,5);s({a+13,c-22,a+13,c-27,a+9,c-27,a+17,c-27});G(a+k-16,c-23,11,6)F(a+2,c-17,k,3);F(a+5,c-14,3,14);F(a+k-4,c-14,3,14);s({a+8,c-5,a+k-4,c-5})local b=r+10
s({a+6,b,a+20,b+4,a+20,b+9,a+18,b+7,a+16,b+8,a+14,b+6,a+12,b+7,a+10,b+5,a+8,b+5,a+6,b})
F(a+25,b,8,4);s({a+28,b+4,a+28,b+14,a+29,b+14,a+29,b+4});s({a+38,b,a+38,b+8,a+36,b+13,a+40,b+13,a+39,b+8,a+39,b})end
function az.nursery(a,i,r,c,u)local k=R(i-16,36)for e=0,5 do local q=a+3+e*k/5;s({q,c-4,q,c-20})end
s({a+2,c-20,a+3+k,c-20,a+3+k,c,a+3+k,c-4,a+2,c-4,a+2,c,a+2,c-20});F(a+5,c-9,k-4,4)
G(a+i-9,c-7,7,7);G(a+i-8,c-14,6,6);at(a+i-14,c-3,3)local o=a+C(k/2)s({o,r,o,r+8,o-12,r+10,o-12,r+15,o-14,r+18,o-10,r+18,o-12,r+15,o-12,r+10,o,r+8,o,r+17,o-2,r+20,o+2,r+20,o,r+17,o,r+8,o+12,r+10,o+12,r+15,o+10,r+18,o+14,r+18,o+12,r+15})
end
function az.gym(a,i,r,c,u)local o=a+13
s({o,r,o,r+12});G(o-6,r+12,12,26);aN(o,r+13,6,24,2);as(a+29,c)if i>46 then local q=a+i-13;F(q-2,c-6,3,6);F(q+8,c-6,3,6);s({q,c-3,q+9,c-3})end
s({a+i-12,r+8,a+i-12,c-12,a+i-4,c-12,a+i-4,r+8,a+i-4,r+14,a+i-12,r+14,a+i-12,r+20,a+i-4,r+20,a+i-4,r+26,a+i-12,r+26})
end
function az.office(a,i,r,c,u)local k=R(i-6,44)as(a+12,c-1,true);G(a+23,c-22,12,6);s({a+25,c-22,a+25,c-28,a+33,c-28,a+33,c-22})F(a+16,c-16,k-14,3);G(a+k-10,c-13,11,12);s({a+k-10,c-7,a+k+1,c-7});s({a+18,c-13,a+18,c})
dC(a+C(i/2)-13,r+7,26,15)end
function az.rent(a,i,r,c,u)local k=R(i-14,36)F(a+2,c-16,2,16);G(a+4,c-13,7,4);G(a+4,c-11,k-4,6);aN(a+12,c-11,k-13,5,4);s({a+k,c-5,a+k,c})G(a+i-11,c-9,10,9);s({a+i-8,c-9,a+i-8,c-12,a+i-4,c-12,a+i-4,c-9})
if u%2==0 then as(a+i-6,c-10)end
cb(a+C(i/2)-8,r+6,15,16)end
function az.dorm(a,i,r,c,u)local t=i>62 and 2 or 1
local k=t==2 and C((i-8)/2)or R(i-4,46)for e=0,t-1 do
local q=a+2+e*(k+4)for H=0,1 do
local b=c-6-H*20
G(q+3,b-7,7,4);G(q+2,b-4,k-4,5)
if(u+e+H)%3~=0 then at(q+8,b-8,2);aN(q+12,b-9,k-17,6,2);s({q+11,b-4,q+12,b-9,q+k-5,b-8,q+k-3,b-4})end
end
F(q,c-36,2,36);F(q+k-2,c-36,2,36)end
end
function az.shop(a,i,r,c,u)local k=R(i-6,40)as(a+k-8,c-10);G(a+8,c-24,10,3);s({a+13,c-21,a+13,c-17})
F(a+3,c-17,k,2);aV(a+4,c-14,k-2,14,5);G(a+4,c-15,k-2,15)for e=0,1 do
local b=r+13+e*12
for q=0,C((i-8)/8)-1 do local n=4+(q*3+e+u)%4;if(q+e)%3==0 then F(a+4+q*8,b-n,5,n)else G(a+4+q*8,b-n,5,n)end end
s({a+2,b,a+i-3,b,a+i-3,b+1,a+2,b+1})
end
end
function az.plant(a,i,r,c,u)local o=a+16
ap(o,c-22,10);ap(o,c-22,4);for e=0,3 do local f=e*math.pi/4;s({o-10*math.cos(f),c-22-10*math.sin(f),o+10*math.cos(f),c-22+10*math.sin(f)})end
s({o-4,c-32,a+i-14,r+9,a+i-12,r+13,o+8,c-14});ap(a+i-12,r+10,4)
G(a+4,c-12,24,12);aN(a+5,c-11,22,10,3)if i>42 then as(a+i-12,c)end
if i>60 then G(a+i-32,c-8,9,8);G(a+i-30,c-15,8,7)end
end
function az.bath(a,i,r,c,u)s({a+9,c-25,a+9,r});s({a+11,c-25,a+11,r})for e=0,2 do at(a+6+e*4,c-24-e%2*2,2)end
F(a+5,c-11,9,6);G(a+2,c-21,16,21)for e=0,2 do local q=a+22+e*7;s({q,c-32,q+3,c-36,q,c-40,q+3,c-44,q,c-48})end
local k=R(i-24,44)local q=a+i-k
as(q+k-12,c-23,true)F(q+C(k/2),c-23,k-C(k/2),3);F(q,c-11,k,3)s({q+k-2,c-20,q+k-2,c});s({q+C(k/2)+1,c-20,q+C(k/2)+1,c-11});s({q+2,c-8,q+2,c})
if i>52 then G(q+5,c-18,9,7);s({q+5,c-15,q+14,c-15});s({q+9,c-18,q+6,c-25,q+9,c-18,q+9,c-27,q+9,c-18,q+13,c-25})end
end
function az.garage(a,i,r,c,u)local k=R(i-4,66)local f=a+2
at(f+C(k*0.22),c-5,5);at(f+C(k*0.78),c-5,5)s({f+k*0.34,c-17,f+k*0.4,c-25,f+k*0.68,c-25,f+k*0.76,c-17});s({f+k*0.54,c-25,f+k*0.54,c-8})
F(f+k-3,c-14,3,3);s({f+k*0.46,c-13,f+k*0.5,c-13})s({f,c-7,f,c-15,f+4,c-17,f+k*0.3,c-18,f+k*0.38,c-27,f+k*0.7,c-27,f+k*0.8,c-18,f+k,c-16,f+k,c-7,f,c-7})aB({f,c-7,f,c-16,f+k*0.3,c-18,f+k*0.38,c-27,f+k*0.7,c-27,f+k*0.8,c-18,f+k,c-16,f+k,c-7})
ap(a+8,r+11,6);ap(a+8,r+11,3)local b=r+16
for e=0,2 do G(a+i-9-e*8,b-8,6,8)end
s({a+i-28,b,a+i-2,b,a+i-2,b+1,a+i-28,b+1})end
function az.hall(a,i,r,c,u)G(a+2,c-46,20,46);G(a+6,c-40,12,14);G(a+6,c-20,12,14);at(a+19,c-22,1)if i>44 then
s({a+i-12,c,a+i-12,c-44,a+i-18,c-48,a+i-12,c-40,a+i-6,c-48});s({a+i-17,c,a+i-7,c})aN(a+i-22,c-40,8,22,2);s({a+i-22,c-40,a+i-18,c-46,a+i-14,c-40,a+i-14,c-18,a+i-22,c-18,a+i-22,c-40})end
if i>62 then G(a+28,c-44,11,22);s({a+30,c-30,a+37,c-40})end
end
function az.empty(a,i,r,c,u)s({a+i-14,c,a+i-9,c-34,a+i-8,c-34,a+i-3,c,a+i-8,c-34,a+i-6,c-14,a+i-12,c-14,a+i-10,c-24,a+i-7,c-24,a+i-5,c-6,a+i-13,c-6})G(a+8,c-8,9,8);s({a+8,c-8,a+12,c-14,a+17,c-8})s({a,r+8,a+8,r,a,r+4,a+4,r,a,r+12,a+12,r})
end
local K,cx=404,88
local a4
local function bT(n)local p=aA.rooms(n)local ax=0
for M,h in ipairs(p)do ax=E(ax,#h)end
local aR=d.Market.hasYard(n)local J=R(90,C(330/ax))local U=R(76,C((K-cx-(aR and 62 or 52))/#p))local af=240-C(ax*J/2)
return p,ax,J,U,af,aR
end
local function eE(a,i,b,n,cq,bF)local a2=34
local f,k=a-9,a+i+9
local bu=R(C(i/2)-4,34)if bF>=3 and d.Home.lit then local l={};for q=0,3 do local aw,bf,p=a+i-18+q*8,b-a2-14-q*5,2+q;for e=0,5 do l[#l+1]=aw-p*math.cos(e*1.05);l[#l+1]=bf-p*math.sin(e*1.05)end end;s(l)end
G(a+i-27,b-a2-10,12,4);aN(a+i-21,b-a2-6,5,22,2);G(a+i-25,b-a2-6,8,24)ap(a+C(i/2),b-15,6);s({a+C(i/2)-6,b-15,a+C(i/2)+6,b-15,a+C(i/2),b-15,a+C(i/2),b-21,a+C(i/2),b-9});aB({a+C(i/2)-7,b-22,a+C(i/2)+7,b-22,a+C(i/2)+7,b-8,a+C(i/2)-7,b-8})
for e=0,4 do
local bl=b-3-e*7
local bI,dJ=f+bu*(b-bl)/a2,k-bu*(b-bl)/a2
local l,q={bI,bl},bI+(e%2)*5
while q<dJ-4 do l[#l+1]=q;l[#l+1]=bl;l[#l+1]=q;l[#l+1]=bl-4;l[#l+1]=q;l[#l+1]=bl;q=q+9 end
l[#l+1]=dJ;l[#l+1]=bl
s(l)end
F(f-2,b-2,k-f+5,3)s({f,b,f+bu,b-a2,k-bu,b-a2,k,b});s({f+bu,b-a2-1,k-bu,b-a2-1})
aB({f,b,f+bu,b-a2,k-bu,b-a2,k,b})end
local function ch(n,m,dm,b1)local p,ax,J,U,af,aR=bT(n)local aQ=n.up or{}local cO=d.modernTown(m)and d.year>=1950
aa.begin(0,84,479,424,1,0,0,K)aa.at(0,0)local cq=C((n.rentRate or 7)*13+(n.tp or 0)*7)
if dm then dm(p,J,U,af)end
for h=#p,1,-1 do
local ae=K-(h-1)*U
local Y=ae-U
for o,e in ipairs(p[h])do
local a=af+(o-1)*J
local u=cq+h*5+o*3
if aQ.power then if e~='nursery'and e~='shop'and e~='books'then eq(a+C(J/2)+(e=='living'and 24 or e=='office'and 22 or 0),Y+4,3)end end
if n.cond<5 then local q=a+8+u*7%(J-24);s({q,Y+4,q+5,Y+12,q+1,Y+18,q+7,Y+27,q+4,Y+34});s({q+5,Y+12,q+11,Y+15})end
az[e](a+5,J-9,Y+4,ae-5,u,cO)if aQ.stove and e~='kitchen'and e~='plant'and d.modernTown(m)and J>70 then aN(a+J-17,ae-14,11,8,2);s({a+J-17,ae-14,a+J-6,ae-14,a+J-6,ae-6,a+J-17,ae-6,a+J-17,ae-14})end
local l={}for q=0,C((J-8)/7)do local f=a+4+q*7;for M,D in ipairs({f,ae-4,f+3,ae-1,f+3,ae-4})do l[#l+1]=D end end
s(l)if b1 then b1(a,Y,J,U,h,o)end
F(a-(o==1 and 2 or 1),Y,o==1 and 5 or 3,U)if o==#p[h]then F(a+J-2,Y,5,U)end
F(a-2,ae-1,J+5,3)
if h==#p or o>#p[h+1]then F(a-2,Y-1,J+5,4)end
aB({a,Y,a+J,Y,a+J,ae,a,ae})end
local a_=p[h+1]and#p[h+1]or 0
if h<#p and#p[h]>a_ then
local f,k=af+a_*J+4,af+#p[h]*J
local l={}for q=0,C((k-f)/8)do local D=f+q*8;for M,i in ipairs({D,Y-2,D,Y-13,R(k,D+8),Y-13,D,Y-13,D,Y-11,R(k,D+8),Y-11,D,Y-11,D,Y-2})do l[#l+1]=i end end
s(l)end
end
local eM=K-#p*U
if aR then
aA.lit=true
eE(af,#p[#p]*J,eM,0,cq,n.cond)if aQ.garden then for e=0,11 do local a=70+e*31;s({a,K+14,a,K+9,a-4,K+6,a,K+9,a+4,K+6,a,K+9,a,K+5})end;s({60,K+15,420,K+15})end
if aQ.garden then bZ(60,0,46);bZ(24,0,58)else bZ(30,0,60);bZ(54,0,40,true)end
bZ(452,0,64,true);bZ(430,0,44,true)if aQ.power then s({400,K,400,K-150,402,K-150,402,K,402,K-142,390,K-142,413,K-142});s({413,K-142,440,K-132,479,K-136})end
s({30,128,36,120,46,121,52,114,64,116,70,122,80,122,84,128,30,128});s({396,108,401,104,406,108,411,104,416,108});s({424,118,428,115,432,118,436,115,440,118})else
local b=K-U
for dn=0,4 do
local c=K-dn*U
for e=0,9 do
local a=8+e*47
if c-U>60 then
if(e*3+dn+cq)%4==0 then aN(a+12,c-U+14,24,U-34,3)end
s({a+24,c-20,a+24,c-U+14,a+24,c-U+26,a+12,c-U+26,a+36,c-U+26});s({a+12,c-U+14,a+36,c-U+14,a+36,c-20,a+12,c-20,a+12,c-U+14});s({a+9,c-19,a+39,c-19})end
end
s({2,c,477,c});s({2,c-3,477,c-3})
end
s({2,K,2,84});s({477,K,477,84})end
s({0,K+1,479,K+1});s({0,K+2,479,K+2})aa.hatch(0,K+4,479,K+4,470,K+18,-9,K+18,9)return aa.tidy(16)end
local function S(n,m)local r={m,n.cond,d.year,n.tp or 0,n.tenant and 1 or 0}
for M,h in ipairs(aA.rooms(n))do r[#r+1]=table.concat(h,',')end
for M,am in ipairs(aA.UP)do r[#r+1]=n.up and n.up[am[1]]and'1'or'0'end
return table.concat(r,';')end
function Q.facade(a,b,ad,aR)local bh=d.oy
b=b+bh;d.oy=0
local ax=0
for M,t in ipairs(ad)do ax=E(ax,t)end
local J,bD=R(20,C(80/ax)),R(18,C(46/#ad))if not aR then
d.box(a+8,b-62,68,62);for p=0,3 do for o=0,3 do if not(p==1 and o<#ad+ax-1)then d.box(a+15+o*15,b-56+p*15,8,9)else d.ink(a+15+o*15,b-56+p*15,8,9)end end end
d.oy=bh;return
end
local af=a+42-C(ax*J/2)
for h,t in ipairs(ad)do
d.box(af,b-h*bD,t*J,bD+1)for o=1,t do if h==1 and o==1 then d.ink(af+C(J/2)-3,b-bD+5,6,bD-5)else d.ink(af+(o-1)*J+C(J/2)-3,b-h*bD+5,6,E(4,bD-10))end end
local a_=ad[h+1]or 0
if t>a_ then
local f,k,bl=af+a_*J-3,af+t*J+3,b-h*bD
local l,au={},false
for e=0,a_==0 and 12 or 2 do local bI,p=f+e,k-e;if bI>p then break end;if au then bI,p=p,bI end;au=not au;l[#l+1]=bI;l[#l+1]=bl-e;l[#l+1]=p;l[#l+1]=bl-e end
if d.g.polyline then d.g:polyline(l)end
end
end
d.line(a,b,a+84,b)d.oy=bh
end
local function bi(a,b,aS)
d.cut(a,b,36,36);d.box(a,b,36,36);d.box(a+1,b+1,34,34);d.ink(a+9,b+16,18,4);d.ink(a+16,b+9,4,18)d.hit(a,b,36,36,aS,'+')end
function Q.screen(n,m)local p,ax,J,U,af,aR=bT(n)local l,r=d.person,L.Cities()[m]if Q.h~=n then Q.h,Q.f,Q.c,Q.up,Q.pick,Q.add=n,1,1,nil,false,nil end
Q.f=aI(Q.f,1,#p);Q.c=aI(Q.c,1,#p[Q.f])d.header(d.Market.homeName(n),L.title(r)..g(false,' · condition ')..n.cond..g(false,'/10 · rooms ')..aA.total(n)..(aR and g(false,' of 12')or''))local e=S(n,m)
if not a4 or a4.k~=e then a4={k=e,out=ch(n,m)}end
local bh=d.oy
d.oy=0
aa.show(a4.out)for h,aq in ipairs(p)do for o in ipairs(aq)do
local a,b=af+(o-1)*J,K-h*U
if not Q.up and not Q.add and h==Q.f and o==Q.c then for q=3,5 do d.box(a+q,b+q,J-2*q,U-2*q)end end
d.hit(a,b,J,U,function()Q.f,Q.c,Q.up,Q.add,Q.pick=h,o,nil,nil,false end,'room '..h..':'..o)end end
if aR then for h=1,#p+1 do if aA.canAdd(n,h)then
local t=p[h]and#p[h]or 0
local a,b=af+t*J+(h==1 and 8 or C(J/2)-18),K-h*U+C(U/2)-18
if h==#p+1 then a,b=af-46>4 and af-46 or 6,E(88,K-#p*U-38)elseif h==1 then a=R(438,a)end
bi(a,b,function()Q.add,Q.up,Q.pick=h,nil,false end)end end end
d.oy=bh
if Q.pick then
local H=0
for M,z in ipairs(aA.ROOMS)do if aR or not z[7]then
H=H+1
local a,b=8+(H-1)%2*234,412+C((H-1)/2)*39
d.btn(a,b,230,37,_(z[2])..' · $'..z[3],function()if aA.setRoom(n,Q.f,Q.c,z[1])then Q.pick=false end end)end end
d.bottom(d.go('estate'));return
end
local t=0
for M,am in ipairs(aA.UP)do
if aR or am[1]~='garden'then
local a,b=8+t%4*117,412+C(t/4)*40
local eo=n.up and n.up[am[1]]local bU=({stove=g(false,'Heat'),garden=g(false,'Garden'),furn=g(false,'Furniture'),power=g(false,'Light'),pipes=g(false,'Water')})[am[1]]d.box(a,b,113,37);if Q.up==am[1]then d.box(a+1,b+1,111,35);d.box(a+2,b+2,109,33)end
d.text(a+4,b+8,bU..(eo and' ●'or' $'..am[3]),105,17,true)d.hit(a,b,113,37,function()Q.up,Q.add=am[1],nil end,bU)t=t+1
end
end
local b=t>4 and 498 or 460
if Q.add and aA.canAdd(n,Q.add)then
local o=aA.addCost(m,Q.add)d.bold(16,b,Q.add==#p+1 and g(false,'A new floor')or Q.add==1 and g(false,'An extension at the side')or g(false,'A room on floor ')..Q.add,448,21)
d.wrap(g(false,'The house grows by a room, up to 12. You decide later what it will be.'),b+27,444,21,2)d.btn(8,b+76,464,56,g(false,'Build the room · ')..d.dollars(o),function()
local h=Q.add
if aA.addRoom(n,m,h)then Q.f,Q.c,Q.add=h,#n.r[h],nil end
end)elseif Q.up then
local am
for M,O in ipairs(aA.UP)do if O[1]==Q.up then am=O end end
d.bold(16,b,aA.upName(am,m),448,21)d.wrap(d.upper(_(am[4]))..(am[5]and d.year<am[5]and g(false,'. Available from ')..am[5]..g(false,'')or'')..'.',b+27,444,21,2)
if n.up and n.up[am[1]]then d.text(16,b+90,g(false,'Already there.'),448,19)else d.btn(8,b+76,464,56,g(false,'Install · $')..am[3],function()aA.buildKey(am[1])end)end
else
local W=p[Q.f][Q.c]local z
for M,O in ipairs(aA.ROOMS)do if O[1]==W then z=O end end
d.bold(16,b,aA.roomName(W)..(#p>1 and g(false,' · floor ')..Q.f or''),448,21)d.wrap(z and d.upper(_(z[4]))..'.'or g(false,'Bare walls and a bucket of paint. Decide what it will be.'),b+27,444,21,2)
local dl=W=='work'and not n.tenant and n==ar.ownedHome[m]d.btn(8,b+76,dl and 228 or 464,56,z and g(false,'Change purpose')or g(false,'What will it be?'),function()Q.pick=true end)if dl then d.btn(244,b+76,228,56,g(false,'An evening · 3 h'),aA.evening)end
local ds=aA.roomIncome(n,r)d.text(16,b+142,ds>0 and g(false,'Rooms let bring in $')..ds..g(false,' a week.')or aR and g(false,'The + sign on the picture adds a room.')or g(false,'A flat cannot grow: there are neighbours.'),448,17)
end
d.bottom(d.go('estate'))end
Q.pen={frame=G,solid=F,shade=aN,rows=aV,ball=at,ring=ap,person=as,window=cb,plus=bi,DRAW=az}Q.layout,Q.build,Q.BASE=bT,ch,K
P.reg('house',{reset=function()a4=nil;Q.h=nil end})
end
do
local d=P.V
local Q,an,bm,aa=d.House,d.Biz,d.Works,d.Iso
if not(Q and an and bm)then return end
local C,R,E,V,aI=P.math.fl,P.math.min,P.math.max,P.math.round,P.math.clamp
local aE=math.ceil
local g=d.L
local L,T=d.World,d.Town
local function _(D)return g(D[1],D[2])end
local v={f=1,c=1}d.Plant=v
local a0=Q.pen
local G,F,aN,aV,at,ap,as,cb,bi=a0.frame,a0.solid,a0.shade,a0.rows,a0.ball,a0.ring,a0.person,a0.window,a0.plus
local s,aB=aa.path,aa.mark
local db,c3=6,4
local c8={2,12,6,12,12,[9]=12}function v.limit(h)return c8[h.fmt]or 0 end
function v.has(h)return h~=nil and not h.illegal and c8[h.fmt]~=nil end
local dX={{'store',{false,'Storeroom'},{false,'supplies -5%'},{false,'supplies cost 5% less, up to two count'},0.10},
{'office',{false,'Office'},{false,'keeps order'},{false,'two more workshops or six more departments run without losses, up to two count'},0.12},{'canteen',{false,'Canteen'},{false,'work +6%, calm'},{false,'people work 6% better, a third fewer accidents and strikes'},0.10},
{'fix',{false,'Repair shop'},{false,'half the wear'},{false,'equipment wears out half as fast'},0.12},{'power',{false,'Engine house'},{false,'own power'},{false,'the plant runs on when the town has no power'},0.16},
{'lab',{false,'Drawing office'},{false,'price +$1'},{false,'goods sell for $1 more, up to two count'},0.18},{'dock',{false,'Loading bay'},{false,'delivery -50%'},{false,'delivery at half price, 5% more buyers'},0.12},
{'show',{false,'Show window'},{false,'buyers +8%'},{false,'8% more buyers, up to two count'},0.10},}local d_,d2={'store','office','canteen','fix','power','lab','dock'},{'store','office','canteen','show','dock'}
local cd={{'bread',{false,'Bread and grocery'},'loaf',0.10,0,1.15,1},{'meat',{false,'Meat and fish'},'sausage',0.14,1,1.05,1},{'fruit',{false,'Fruit and greens'},'apple',0.08,0,1.05,1},{'wear',{false,'Clothes'},'coat',0.16,2,0.9,1},
{'shoes',{false,'Shoes and bags'},'boot',0.16,2,0.85,1},{'ware',{false,'Household goods'},'pot',0.12,1,0.95,1},{'toys',{false,'Toys and books'},'ball',0.12,1,0.85,2},{'beauty',{false,'Perfume and haberdashery'},'bottle',0.16,3,0.75,2},
{'furn',{false,'Furniture'},'chair',0.22,4,0.65,2},{'tech',{false,'Radio and appliances'},'radio',0.28,5,0.7,2,1925},{'jewel',{false,'Watches and gold'},'watch',0.34,7,0.5,3},{'cafe',{false,'Cafe'},'cup',0.14,1,1,1},
}local d0={{'pot','radiator','tool'},{'roll','coat','boot'},{'crate','chair','roll'},{'loaf','can','bottle'},{'battery','radio','wheel'}}local aF,al={},{}for M,z in ipairs(cd)do aF[z[1]]=z end
for M,z in ipairs(dX)do al[z[1]]=z end
local bA={a=1,b=2,c=3}
local dZ={{1,1,0,1,1,0.04,0},{1,1.4,0,1,1.5,0.30,1870},{1,0.9,3,1,1,0.38,1860},{0.5,1.6,0,1,2,0.85,1955},}local d3={{1,1,0,1,1,0.04,0},{1,1,1,1.05,1,0.22,1880},{0.5,1.15,0,1.2,1.3,0.45,1950}}local c5={{{false,'Forge and anvil'},{false,'Lathes'},{false,'Precision machines'},{false,'Stamping line'}},
{{false,'Hand looms'},{false,'Power looms'},{false,'Jacquard looms'},{false,'Automatic line'}},{{false,'Benches and saws'},{false,'Frame saw'},{false,'Joinery machines'},{false,'Cutting line'}},
{{false,'Ovens and vats'},{false,'Steam boilers'},{false,'Copper vats'},{false,'Bottling line'}},{{false,'Assembly tables'},{false,'Winding machines'},{false,'Precision benches'},{false,'Assembly line'}},
}local d4={{false,'Counter'},{false,'Glass cases and a till'},{false,'Self-service'}}function v.gears(h)return an.retail(h)and d3 or dZ end
function v.gearName(h,t)return _((an.retail(h)and d4 or c5[h.prof or 1]or c5[1])[t])end
local function bc(u)local e,c=u:match('^(%a+)(%d*)$');return e,tonumber(c)or 1 end
v.split=bc
function v.works(e)return bA[e]~=nil or aF[e]~=nil end
function v.name(h,e)if e=='empty'then return g(false,'Empty space')end
if bA[e]then local k=an.branchDef(h.prof or 1);return(d.ru and k[6]or k[7])[bA[e]]end
return _((aF[e]or al[e])[2])end
local d5={'ware','wear','furn','bread','tech'}local function a1(h)return an.FORMATS[h.fmt][4]end
function v.rooms(h)if h.r then return h.r end
local t,p=aI(h.level or 1,1,5),{{}}if h.fmt==9 then p={{'bread1','ware1','show'},{'wear1','shoes1','office'}}
elseif an.retail(h)then
local b2=d5[h.prof or 1]if b2=='tech'and d.year<1925 or h.fmt==1 and b2=='furn'then b2='ware'end
p[1][1]=b2.. 1
for M,z in ipairs(cd)do if#p[1]<t and z[1]~=b2 and z[7]==1 then p[1][#p[1]+1]=z[1].. 1 end end
else for e=1,t do p[1][e]=({'a','b','c','a','b'})[e].. 1 end end
h.r=p
if not an.retail(h)then h.ext=h.ext or t-1 end
v.sync(h)return p
end
function v.total(h)local t=0;for M,p in ipairs(v.rooms(h))do t=t+#p end;return t end
function v.sync(h)local t=0
for M,p in ipairs(h.r)do for M,u in ipairs(p)do if v.works(bc(u))then t=t+1 end end end
h.level=E(1,t);h.st=nil
end
function v.stats(h)local p=v.rooms(h)local r=L.Cities()[h.cid]local cD=r and r.class or 1
if h.st and h.st.y==d.year and h.st.cl==cD then return h.st end
local z,c4=an.FORMATS[h.fmt],v.gears(h)local u={y=d.year,cl=cD,slots=0,cap=0,dem=0,val=0,n=0,kinds=0,wear=0,total=0}
local bM,cA={},{}for M,aq in ipairs(p)do for M,O in ipairs(aq)do
local e,c=bc(O)u.total=u.total+1
if v.works(e)then
local q,bS=c4[c]or c4[1],aF[e]u.n=u.n+1
bM[e]=(bM[e]or 0)+1
if bM[e]==1 then u.kinds=u.kinds+1 end
local cC=z[5]*z[6]*q[2]u.slots=u.slots+E(1,aE(z[5]*q[1]))
u.cap=u.cap+cC
local c_=cC*q[4]*E(0.35,1-0.09*(u.n-1))*(bM[e]>1 and(bS and 0.6 or 0.9)or 1)if bS then c_=c_*bS[6]*(cD<bS[7]and 0.5 or 1)end
u.dem=u.dem+c_
u.val=u.val+cC*(q[3]+(bS and bS[5]or 0))u.wear=u.wear+q[5]else cA[e]=(cA[e]or 0)+1 end
end end
local function f(e,ah)return R(cA[e]or 0,ah)end
u.val=V(u.val/E(1,u.cap))+(an.retail(h)and 0 or(u.kinds-1))+f('lab',2)u.dem=u.dem*(1+0.08*f('show',2)+0.05*f('dock',1))u.work=1+0.06*f('canteen',1)u.calm=1-0.33*f('canteen',1)u.wear=u.wear/E(1,u.n)*(f('fix',1)>0 and 0.5 or 1)
u.raw=1-0.05*f('store',2)u.del=f('dock',1)>0 and 0.5 or 1
u.power=f('power',1)>0
u.order=2*f('office',2)u.teams=an.retail(h)and aE(u.n/3)or u.n
u.keep=E(0,u.total-1)*E(1,V(z[11]*0.25))h.st=u
return u
end
function v.line(h)local ai,bM={},{}for M,aq in ipairs(v.rooms(h))do for M,O in ipairs(aq)do local e=bc(O);if v.works(e)and not bM[e]then bM[e]=true;ai[#ai+1]=v.name(h,e)end end end
return table.concat(ai,', ')end
local function bq(h)return d.person.cash+E(0,h.cash)end
local function dP(h,t,aS)if bq(h)<t then d.err=g(false,'You need ')..d.dollars(t)..g(false,' in the cash box and wallet together.');return false end
return P.tx(function()an.payFrom(h,t);aS();v.sync(h);return true end)end
local function bk(h,e)if bA[e]then return 0.10+0.05*bA[e]end
return aF[e]and aF[e][4]or al[e][5]end
function v.roomCost(h,e)return E(6,V(a1(h)*bk(h,e)))end
function v.gearCost(h,c)return E(5,V(a1(h)*v.gears(h)[c][6]))end
function v.setRoom(h,f,o,e)local aq=v.rooms(h)[f]if not aq or not aq[o]or not(v.works(e)or al[e])then return false end
local ct=bc(aq[o])if ct==e then return false end
if aF[e]and aF[e][8]and d.year<aF[e][8]then d.err=g(false,'Nobody sells that yet. Wait until ')..aF[e][8]..g(false,'.');return false end
if v.works(ct)and not v.works(e)and v.stats(h).n<=1 then d.err=g(false,'This is the last place where the business earns.');return false end
return dP(h,v.roomCost(h,e),function()aq[o]=v.works(e)and e.. 1 or e end)
end
function v.setGear(h,f,o,c)local aq=v.rooms(h)[f]local e,ct=bc(aq and aq[o]or'empty')local q=v.gears(h)[c]if not v.works(e)or not q or ct==c then return false end
if d.year<q[7]then d.err=g(false,'No such equipment yet. Wait until ')..q[7]..g(false,'.');return false end
return dP(h,v.gearCost(h,c),function()aq[o]=e..c;h.cond=R(10,h.cond+1)d.log(g(false,'Business'),h.name..': '..d.lower(v.gearName(h,c))..', '..d.lower(v.name(h,e))..'.')end)end
function v.canAdd(h,f)local p=v.rooms(h)if v.total(h)>=v.limit(h)or h.b then return false end
if f==#p+1 then return f<=c3 and v.limit(h)>2 end
return p[f]~=nil and#p[f]<(f==1 and db or#p[f-1])end
function v.job(h,f)local t=v.total(h)local o=V(a1(h)*0.36*(1+0.12*(t-1))*(f>1 and 1.15 or 1))local k=h.b
if k then return{cid=h.cid,i=2000+h.id,a='sec',fid=h.id,fl=k.fl,mw=E(1,aE(k.mw)),mat=0}end
return{cid=h.cid,i=2000+h.id,a='sec',fid=h.id,fl=f,mw=E(3,V(o*0.5/bm.wage(h.cid))),mat=V(o*0.3)}end
function v.begin(x,Z)local h=bm.firm(x.fid)if not h or not h.b and not v.canAdd(h,x.fl)then return false end
local aX=Z.crew and x.mat or Z.first
if bq(h)<aX then return false,g(false,'You need ')..d.dollars(aX)..'.'end
if Z.crew and Z.crew>(h.workers or 0)-bm.away(h)then return false,g(false,'There are no free workers.')end
return P.tx(function()an.payFrom(h,aX)
local j={k='shop',f=h.id,fl=x.fl,mw=x.mw}if Z.crew then j.cw={f=h.id,n=Z.crew};j.w=bm.crewWeeks(x.mw,Z.crew)else local b7=Z.price-Z.first;j.w=Z.weeks;j.ct={n=_(Z.name),p=Z.pace or Z.n,r=b7,q=aE(b7/Z.weeks),d=Z.late,s=Z.scam,e=Z.early,t=Z.weeks}end
h.b=j
d.log(g(false,'Building'),h.name..g(false,': the extension has begun, weeks: ')..j.w..'.')return true
end)end
local function dE(h,f,c1)local p=v.rooms(h)if f>1 and(not p[f-1]or#(p[f]or{})>=#p[f-1])then f=1 end
p[f]=p[f]or{}
p[f][#p[f]+1]=c1
v.sync(h)end
function v.grow(h)local p=v.rooms(h)if v.total(h)>=v.limit(h)then return false end
local aH={}for M,aq in ipairs(p)do for M,O in ipairs(aq)do aH[bc(O)]=true end end
local e=not aH.a and'a'or not aH.b and'b'or not aH.c and'c'or'a'
if an.retail(h)then e='bread';for M,z in ipairs(cd)do if not aH[z[1]]and z[7]==1 then e=z[1];break end end end
for f=1,c3 do if f==#p+1 or p[f]and#p[f]<(f==1 and db or#p[f-1])then dE(h,f,e.. 1);return true end end
end
function v.shrink(h)local p=v.rooms(h)if v.total(h)<2 then return end
local bX=p[#p]local e=bc(bX[#bX])if v.works(e)and v.stats(h).n<=1 then return end
table.remove(bX);if#bX==0 then p[#p]=nil end
v.sync(h)end
local function c0(M,aY)for M,h in ipairs(an.firms)do
if h.b and h.cond>0 and bm.tick(h.cid,h.b,aY)then
dE(h,h.b.fl,'empty');h.b=nil
h.lastEvent=g(false,'The extension is ready. Decide what it will be.')d.log(g(false,'Building'),h.name..g(false,': the extension is ready.'))if aY and not aY.stopReason then aY.stopReason=h.name..g(false,': the extension is ready.')end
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
local function cU(a,i,b,ba,t,eF)local aP=14
t=R(t or 9,C((i-6)/aP))local f=a+i-t*aP
for e=0,t-1 do if(e+(eF or 1))%4~=0 then ag[ba](f+e*aP,b-1)end end
s({f-2,b,a+i-2,b});s({f-2,b+1,a+i-2,b+1})
end
local bB={}bB[1]={function(a,i,r,c)s({a+6,c-28,a+10,r,a+18,r,a+22,c-28,a+6,c-28});G(a+4,c-14,20,14);aV(a+5,c-13,18,12,4)s({a+8,c-14,a+11,c-21,a+13,c-16,a+16,c-23,a+20,c-14})local q=a+R(i-18,44);F(q-2,c-14,16,3);F(q+2,c-11,7,5);F(q-1,c-6,13,6);as(q-10,c)
end,function(a,i,r,c)local k=R(i-18,40)G(a+3,c-34,k,34);for e=1,C(k/5)-1 do s({a+3+e*5,c-32,a+3+e*5,c-13})end
F(a+1,c-35,k+4,3);F(a+1,c-14,k+4,4);aN(a+4,c-24,k-2,10,2);as(a+k+11,c-1,true)end,function(a,i,r,c)local k=R(i-14,44)
F(a+2,c-16,k,3);s({a+5,c-13,a+5,c,a+8,c-13});s({a+k-2,c-13,a+k-2,c,a+k-5,c-13})G(a-1+6,c-21,k-2,4);s({a+22,c-21,a+32,c-33,a+37,c-30,a+28,c-21,a+26,c-23});as(a+k+7,c)end,function(a,i,r,c)s({a+2,c,a+2,c-22,a+6,c-29,a+15,c-32,a+24,c-29,a+28,c-22,a+28,c,a+2,c});s({a+9,c-6,a+9,c-15,a+15,c-19,a+21,c-15,a+21,c-6,a+9,c-6});aN(a+10,c-14,10,7,2)
s({a+13,c-32,a+13,r});s({a+17,c-32,a+17,r})if i>56 then local q=a+i-20;s({q,c,q-2,c-8,q,c-17,q+14,c-17,q+16,c-8,q+14,c,q,c});s({q-1,c-5,q+15,c-5});s({q-1,c-12,q+15,c-12})end
as(a+35,c)end,function(a,i,r,c)local k=R(i-6,54)F(a+3,c-15,k,3);s({a+6,c-12,a+6,c});s({a+k,c-12,a+k,c})
for e=0,2 do ap(a+22+e*5,c-20,4)end
s({a+k-6,c-15,a+k-6,c-28,a+k-14,c-32,a+k-18,c-26,a+k-11,c-26,a+k-14,c-32});as(a+12,c-1,true)end,}bB[2]=function(a,i,r,c,k)local q=a+R(i-12,46)F(a+2,r+5,i-6,2);ap(a+14,r+6,6);ap(a+14,c-20,6)s({a+8,r+6,a+8,c-20});s({a+20,r+6,a+20,c-20})
F(a+5,c-13,40,4);F(a+7,c-9,5,9);F(a+37,c-9,5,9)G(a+8,c-26,13,13)if k==2 then for e=0,4 do s({a+24+e*4,c-13,a+24+e*4,c-25})end;s({a+22,c-25,a+42,c-25})elseif k==3 then ap(a+32,c-15,8);for e=0,5 do local f=e*1.05;s({a+32+8*math.cos(f),c-15+8*math.sin(f),a+32+10*math.cos(f+0.3),c-15+10*math.sin(f+0.3)})end
elseif k==4 then s({a+24,c-13,a+24,c-25,a+28,c-30,a+38,c-30,a+42,c-25,a+42,c-13});ap(a+33,c-21,3);s({a+33,c-30,a+33,c-36,a+37,c-36})else F(a+21,c-21,12,2);G(a+33,c-24,8,11)end
if i>58 then as(a+i-9,c)end
end
bB[3]=function(a,i,r,c,k)
local o=a+10
F(o-3,c-38,6,34);F(o-7,c-4,26,4);G(o+3,c-37,15,10);F(o+9,c-27,3,7);F(o+2,c-15,18,3);ap(o+22,c-32,4)if k==2 then aV(o+4,c-36,13,8,2)elseif k==4 then ap(o+11,c-18,5)else F(o+7,c-19,8,4)end
if i>50 then as(o+32,c-1,true)end
if i>70 then G(a+i-14,c-22,12,22);s({a+i-14,c-15,a+i-2,c-15});s({a+i-14,c-8,a+i-2,c-8})end
end
bB[4]=function(a,i,r,c,k,ba)F(a+2,c-14,i-5,2);F(a+2,c-7,i-5,2)for e=0,C((i-8)/9)-1 do ap(a+7+e*9,c-9,2)end
s({a+6,c-5,a+6,c});s({a+i-8,c-5,a+i-8,c})
for e=0,C((i-26)/17)do ag[ba](a+4+e*17,c-15)end
local q=a+i-12
G(q-4,r+6,12,8);s({q+2,r+14,q+2,r+22,q-5,c-26,q-8,c-22,q-5,c-26,q-1,c-23})end
local w={}w[1]=function(a,i,r,c,ba)local k=R(i-6,46)as(a+k-8,c-10);G(a+7,c-23,9,3);s({a+12,c-20,a+12,c-17})
F(a+3,c-17,k,2);aV(a+4,c-14,k-2,14,5);G(a+4,c-15,k-2,15)end
w[2]=function(a,i,r,c,ba)local k=R(i-5,62)as(a+k-5,c-10);G(a+k-22,c-25,10,8);s({a+k-22,c-25,a+k-19,c-29,a+k-12,c-29,a+k-12,c-25})G(a+3,c-17,k,17);s({a+3,c-4,a+3+k,c-4})
for e=0,C((k-6)/15)-1 do ag[ba](a+7+e*15,c-5)end
end
w[3]=function(a,i,r,c,ba)local k=i-22
for H=0,1 do for e=0,C(k/14)-1 do ag[ba](a+5+e*14,c-4-H*15)end;s({a+3,c-3-H*15,a+3+k,c-3-H*15})end
s({a+2,c,a+2,c-32,a+4+k,c-32,a+4+k,c})as(a+i-7,c);s({a+i-17,c-11,a+i-15,c-4,a+i-11,c-4,a+i-10,c-11,a+i-17,c-11})
end
local bd={}function bd.store(a,i,r,c,u)for H=0,2 do for e=0,C((i-6)/13)-1 do if(e*2+H+u)%5~=0 and not(H==2 and e%2==1)then G(a+3+e*13,c-12-H*13,12,12);s({a+3+e*13,c-7-H*13,a+15+e*13,c-7-H*13})end end end
end
bd.office=a0.DRAW.office
function bd.canteen(a,i,r,c,u)
for e=0,i>60 and 1 or 0 do local q=a+6+e*34;as(q,c-1,true);F(q+9,c-13,14,2);s({q+16,c-11,q+16,c});ag.cup(q+11,c-14)end
s({a+i-12,c-20,a+i-3,c-20});cb(a+C(i/2)-8,r+6,16,14)end
function bd.fix(a,i,r,c,u)a0.DRAW.work(a,i,r,c,u);if i>58 then as(a+i-7,c)end
end
function bd.power(a,i,r,c,u)local o=a+18
ap(o,c-18,15);ap(o,c-18,12);at(o,c-18,2)for e=0,2 do local f=e*1.05;s({o-12*math.cos(f),c-18-12*math.sin(f),o+12*math.cos(f),c-18+12*math.sin(f)})end
s({o,c-18,a+i-22,c-16});G(a+i-24,c-23,20,14);F(a+i-26,c-9,24,9);s({a+i-8,c-23,a+i-8,r});s({a+i-12,c-23,a+i-12,r})
end
function bd.lab(a,i,r,c,u)for e=0,i>62 and 1 or 0 do local q=a+4+e*36;s({q+12,c,q+17,c-14,q+22,c});s({q+8,c-12,q+24,c-32,q+28,c-28,q+12,c-8,q+8,c-12});s({q+14,c-16,q+22,c-26,q+23,c-21});as(q+3,c)end
end
function bd.dock(a,i,r,c,u)G(a+i-34,c-40,32,40);aV(a+i-33,c-39,30,13,4)
ag.crate(a+i-29,c-1);ag.crate(a+i-17,c-1);ag.crate(a+i-23,c-11);as(a+i-44,c)if i>62 then ag.crate(a+4,c-1);ag.crate(a+4,c-11)end
end
function bd.show(a,i,r,c,u)G(a+3,r+8,i-8,c-r-16);s({a+8,r+30,a+22,r+12});s({a+13,r+32,a+27,r+14})
ag.coat(a+14,c-12);at(a+19,c-25,2);s({a+19,c-12,a+19,c-9});ag.chair(a+i-26,c-9);s({a+3,c-9,a+i-5,c-9})s({a+i-12,r+8,a+i-12,r+14,a+i-16,r+18,a+i-8,r+18,a+i-12,r+14})end
bd.empty=a0.DRAW.empty
local K,cx=404,88
local a4
local function bT(h)
local p=v.rooms(h)local ax=0
for M,aq in ipairs(p)do ax=E(ax,#aq)end
local J=R(90,C(336/ax))local U=R(76,C((K-cx-54)/#p))return p,ax,J,U,240-C(ax*J/2)end
local function bX(h,a,i,b,eC)if eC then
local t=E(1,V(i/45))
local u=i/t
local n=a+i-20
F(n,b-60,11,60);F(n-2,b-62,15,3)if h.cond>0 and not h.conserved then for e=0,2 do ap(n+10+e*9,b-66-e*5,4+e)end end
aB({n-2,b-62,n+13,b-62,n+13,b,n-2,b})for e=0,t-1 do
local f=a+e*u
s({f,b,f,b-22,f+u,b,f,b});for q=1,3 do s({f+3,b-3-q*4,f+u*(1-(3+q*4)/22)-3,b-3-q*4})end
s({f+1,b-22,f+1,b});aB({f,b,f,b-22,f+u,b})end
F(a-4,b-2,i+8,4)else
local k=R(i+6,150)local f=a+C((i-k)/2)G(f,b-30,k,20);G(f+2,b-28,k-4,16);s({f+10,b-10,f+10,b-4});s({f+k-10,b-10,f+k-10,b-4})F(a-5,b-4,i+10,5);s({a-2,b-7,a+i+2,b-7})
end
end
local function ch(h)local p,ax,J,U,af=bT(h)local bN=an.retail(h)aa.begin(0,84,479,424,1,0,0,K)aa.at(0,0)for f=#p,1,-1 do
local ae=K-(f-1)*U
local Y=ae-U
for o,O in ipairs(p[f])do
local a,e,t=af+(o-1)*J,bc(O)local u=h.id*3+f*5+o*3
local y,i,r,c=a+5,J-9,Y+4,ae-5
if h.cond<5 then local q=a+8+u*7%(J-24);s({q,Y+4,q+5,Y+12,q+1,Y+18,q+7,Y+27})end
if bA[e]then
local ba=d0[h.prof or 1][bA[e]]if t==1 then bB[1][h.prof or 1](y,i,r,c)elseif t==4 then bB[4](y,i,r,c,h.prof,ba)else bB[t](y,i,r,c,h.prof)end
if U>60 then cU(y+i-(t==4 and 30 or 44),t==4 and 14 or 44,r+18,ba,t==4 and 0 or 3,0)end
elseif aF[e]then
w[t](y,i,r,c,aF[e][3])if t<3 then if U>58 then cU(y,i,r+14,aF[e][3],9,u);end;cU(y,i,r+(U>58 and 29 or 14),aF[e][3],9,u+2)end
else bd[e](y,i,r,c,u)end
if not bN then s({a+4,ae-4,a+J-4,ae-4})else local l={};for q=0,C((J-8)/8)do local D=a+4+q*8;for M,eR in ipairs({D,ae-4,D,ae-1,D,ae-4})do l[#l+1]=eR end end;s(l)end
F(a-(o==1 and 2 or 1),Y,o==1 and 5 or 3,U)if o==#p[f]then F(a+J-2,Y,5,U)end
F(a-2,ae-1,J+5,3)if f==#p or o>#p[f+1]then F(a-2,Y-1,J+5,4)end
aB({a,Y,a+J,Y,a+J,ae,a,ae})end
local a_=p[f+1]and#p[f+1]or 0
if f<#p and#p[f]>a_ then local l,k=af+a_*J+4,af+#p[f]*J;s({l,Y-9,k,Y-9,k,Y-2});s({l,Y-5,k,Y-5})end
end
bX(h,af,#p[#p]*J,K-#p*U,not bN)if h.b then
local t=h.b.fl
local a=af+#(p[t]or{})*J+6
local b=K-(t-1)*U
if a+46<478 then s({a,b,a,b-56});s({a+40,b,a+40,b-56});for e=1,3 do s({a-3,b-e*17,a+43,b-e*17})end;s({a,b,a+40,b-17,a,b-34,a+40,b-51});F(a+8,b-22,16,4)end
end
s({14,K,14,K-62,24,K-66,24,K-62})aa.tree(466,0,52)if af>70 then if bN then aa.tree(44,0,46,true)else local c=K;at(28,c-4,4);at(58,c-4,4);G(38,c-26,28,18);aV(39,c-25,26,16,6);s({20,c-5,20,c-14,25,c-22,37,c-22,37,c-5,20,c-5})end end
s({0,K+1,479,K+1});s({0,K+2,479,K+2})aa.hatch(0,K+4,479,K+4,470,K+18,-9,K+18,9)return aa.tidy(16)end
local function S(h)local r={h.id,h.cond<5 and 1 or 0,h.conserved and 1 or 0,d.year,h.b and h.b.fl or 0}for M,aq in ipairs(v.rooms(h))do r[#r+1]=table.concat(aq,',')end
return table.concat(r,';')end
function v.open(h)v.h=nil;for t,O in ipairs(an.firms)do if O==h then an.selIdx=t end end;d.err=nil;d.screen='plant'end
local function dL()local h=an.firms[an.selIdx];return v.has(h)and h or nil end
local function cS()local h=dL()
if not h then d.screen='business';return end
local p,ax,J,U,af=bT(h)if v.h~=h.id then v.h,v.f,v.c,v.add=h.id,1,1,nil end
v.f=aI(v.f,1,#p);v.c=aI(v.c,1,#p[v.f])local bN=an.retail(h)d.header(h.name,L.title(L.Cities()[h.cid])..g(false,' · rooms ')..v.total(h)..g(false,' of ')..v.limit(h)..g(false,' · equipment ')..h.cond..'/10')
local e=S(h)if not a4 or a4.k~=e then a4={k=e,out=ch(h)}end
local bh=d.oy
d.oy=0
aa.show(a4.out)if bN then d.bold(af+C(#p[#p]*J/2)-73,K-#p*U-29,h.fmt==9 and g(false,'STORE')or g(false,'SHOP'),146,15,true)end
for f,aq in ipairs(p)do for o in ipairs(aq)do
local a,b=af+(o-1)*J,K-f*U
if not v.add and f==v.f and o==v.c then for q=3,5 do d.box(a+q,b+q,J-2*q,U-2*q)end end
d.hit(a,b,J,U,function()v.f,v.c,v.add=f,o,nil end,'section '..f..':'..o)end end
if h.cond>0 then for f=1,#p+1 do if v.canAdd(h,f)then
local t=p[f]and#p[f]or 0
local a,b=af+t*J+(f==1 and 8 or C(J/2)-18),K-f*U+C(U/2)-18
if f==#p+1 then a,b=af-46>4 and af-46 or 6,E(88,K-#p*U-38)elseif f==1 then a=R(438,a)end
bi(a,b,function()v.add=f end)end end end
d.oy=bh
local b=412
local u=v.stats(h)local W,c=bc(p[v.f][v.c])
if v.add and v.canAdd(h,v.add)then
local x=v.job(h,v.add)d.bold(16,b,v.add==#p+1 and g(false,'A new floor')or v.add==1 and g(false,'An extension at the side')or g(false,'An extension on floor ')..v.add,448,21)d.wrap(g(false,'Contractors or your own workers build it. You decide what goes in when it is done.'),b+28,444,21,2)
d.btn(8,b+80,464,54,g(false,'Choose builders · about ')..d.dollars(bm.usual(h.cid,x)),function()bm.tender(x)end)else
d.bold(16,b,v.name(h,W)..(#p>1 and g(false,' · floor ')..v.f or''),448,21)local cZ
if v.works(W)then
local q,z=v.gears(h)[c],an.FORMATS[h.fmt]cZ=v.gearName(h,c)..g(false,'. Places: ')..E(1,aE(z[5]*q[1]))..g(false,', output up to ')..V(z[5]*z[6]*q[2])..g(false,' a week.')..(aF[W]and(L.Cities()[h.cid].class or 1)<aF[W][7]and g(false,' The town is small, few buy.')or'')
else cZ=al[W]and d.upper(_(al[W][4]))..'.'or g(false,'Bare walls and an echo. Decide what it will be.')end
d.wrap(cZ,b+28,444,21,2)local dS=v.works(W)d.btn(8,b+80,dS and 228 or 464,54,W=='empty'and g(false,'What will it be?')or g(false,'Purpose'),function()v.mode='room';d.screen='plant_pick'end)
if dS then d.btn(244,b+80,228,54,g(false,'Equipment'),function()v.mode='gear';d.screen='plant_pick'end)end
end
if h.b then
local dQ=h.b.st or h.b.cw and h.b.cw.n<1
d.text(16,b+146,dQ and g(false,'The building has stopped.')or g(false,'Being built. Weeks left: ')..h.b.w..(h.b.ct and h.b.ct.r>0 and g(false,', still to pay ')..d.dollars(h.b.ct.r)or'')..'.',448,18)
if dQ then d.btn(268,b+138,204,42,g(false,'Find people'),function()bm.tender(v.job(h,h.b.fl))end)end
else d.text(16,b+146,g(false,'Places for workers ')..u.slots..g(false,', price bonus $')..u.val..'.',448,18)end
local ey=(h.hasManager and({2,3,12})[h.mgrTier]or 1)+u.order
d.wrap(u.teams>ey and g(false,'Too much for one: a third of the income is lost. Get a manager or an office.')or bN and g(false,'Different departments sell more than equal ones.')or g(false,'Different goods raise the price; the town buys less of the same.'),b+172,444,20,2)
d.btn(8,b+218,228,52,g(false,'To a trade fair'),function()if d.Trip then d.Trip.owner(h)end end)if bN then d.btn(244,b+218,228,52,g(false,'Cash and staff'),function()d.open('business',1)end)else d.btn(244,b+218,228,52,g(false,'Land around'),function()T.showFirm(h)end)end
d.bottom(function()d.open('business',1)end)end
local function eA()local h=dL()if not h then d.screen='business';return end
local aq=v.rooms(h)[v.f]local O=aq and aq[v.c]if not O then d.screen='plant';return end
local W,c=bc(O)local b1=d.go('plant')if v.mode=='gear'and v.works(W)then
d.header(g(false,'Equipment'),v.name(h,W))local b=78
for t,q in ipairs(v.gears(h))do
local er=d.year<q[7]d.card(8,b,464,116)d.bold(18,b+8,v.gearName(h,t),440,20)local ai=V((q[2]-1)*100)local r={}if ai~=0 then r[#r+1]=g(false,'output ')..(ai>0 and'+'or'')..ai..'%'end
if q[1]<1 then r[#r+1]=g(false,'half the people')end
if q[3]>0 then r[#r+1]=g(false,'price +$')..q[3]end
if q[4]>1 then r[#r+1]=g(false,'buyers +')..V((q[4]-1)*100)..'%'end
if q[5]>1 and#r<3 then r[#r+1]=g(false,'faster wear')end
d.wrap(#r>0 and d.upper(table.concat(r,', '))..'.'or g(false,'Cheap and simple. Nothing to break.'),b+34,440,18,2)if t==c then d.text(18,b+84,g(false,'Installed now'),440,18)elseif er then d.text(18,b+84,g(false,'Available from ')..q[7]..g(false,''),440,18)
else d.btn(264,b+70,200,42,g(false,'Buy · ')..d.dollars(v.gearCost(h,t)),function()if v.setGear(h,v.f,v.c,t)then d.screen='plant'end end)end
b=b+124
end
d.wrap(g(false,'Old equipment goes for scrap. The firm pays first, then your wallet.'),b+4,444,21,2)
d.bottom(b1);return
end
d.header(g(false,'What will it be?'),g(false,'cash and wallet: ')..d.dollars(bq(h)))local av={}if an.retail(h)then for M,z in ipairs(cd)do av[#av+1]={z[1],z[8]and d.year<z[8]and g(false,'from ')..z[8]..g(false,'')or(L.Cities()[h.cid].class or 1)<z[7]and g(false,'town too small')or z[5]>0 and g(false,'dearer by $')..z[5]or g(false,'bought daily')}end
else for M,e in ipairs({'a','b','c'})do av[#av+1]={e,g(false,'workshop')}end end
for M,e in ipairs(an.retail(h)and d2 or d_)do av[#av+1]={e,_(al[e][3])}end
for H,z in ipairs(av)do
local a,b=8+(H-1)%2*234,76+C((H-1)/2)*67
d.card(a,b,230,61,function()if z[1]==W or v.setRoom(h,v.f,v.c,z[1])then d.screen='plant'end end)
d.bold(a+10,b+7,v.name(h,z[1]),212,18)d.text(a+10,b+34,(z[1]==W and g(false,'now')or d.dollars(v.roomCost(h,z[1])))..' · '..z[2],212,16)end
d.bottom(b1)end
P.reg('plant',{reset=function()a4=nil;v.h=nil end,week_end=c0,extra=function()
local ai={}for M,h in ipairs(an.firms)do if h.r then ai[h.id]={r=h.r,b=h.b,x=h.ext,d=h.deal}end end
return{f=ai}end,setExtra=function(a)for M,h in ipairs(an.firms)do local f=a.f and a.f[h.id];if f then h.r,h.b,h.ext,h.deal=f.r,f.b,f.x,f.d;v.sync(h)end end
end,
screens={plant=cS,plant_pick=eA},})
end
do
local d=P.V
local aa=d.Iso
local C,R,E,V,eS=P.math.fl,P.math.min,P.math.max,P.math.round,P.math.abs
local g=d.L
local s,aB=aa.path,aa.mark
local ao={}d.Pen=ao
local aO,a7,bV=math.sin,math.cos,math.pi
local cm,b6={},{}
function ao.show(S,af,Y,bz,ae,aS,b_)local ai=cm[S]if not ai then
b_=b_ or{0.5,0.5,0,0}aa.begin(af,Y,bz,ae,b_[1],b_[2],b_[3],b_[4]);aa.at(0,0)local eu=aa.lod;aa.lod=0
aS()aa.lod=eu
ai=aa.tidy(14);aa.out={}cm[S]=ai;b6[#b6+1]=S
if#b6>4 then cm[table.remove(b6,1)]=nil end
end
if d.dry then return end
aa.show(ai)end
function ao.forget()cm,b6={},{}end
local function be(a,b,i,n)s({a,b,a+i,b,a+i,b+n,a,b+n,a,b});aB({a,b,a+i,b,a+i,b+n,a,b+n})end
local function cV(l,eL)
for M=1,eL or 2 do
local q,t={},#l
for e=1,t,2 do
local f,k=l[e],l[e+1];local o,z=l[e+2]or l[1],l[e+3]or l[2]local ah=#q;q[ah+1],q[ah+2],q[ah+3],q[ah+4]=f*0.75+o*0.25,k*0.75+z*0.25,f*0.25+o*0.75,k*0.25+z*0.75
end
l=q
end
return l
end
local function aV(l,aP,dB,aL)
local cM,cI=1e9,-1e9
for e=2,#l,2 do cM=R(cM,l[e]);cI=E(cI,l[e])end
local bw,au,dh={},false,0
local function ai()if#bw>=4 then s(bw)end;bw={}end
for b=C(cM)+1,C(cI),aP do
local br,t={},#l
for e=1,t,2 do
local f,k,o,z=l[e],l[e+1],l[e+2]or l[1],l[e+3]or l[2]
if(k<=b)~=(z<=b)then br[#br+1]=f+(o-f)*(b-k)/(z-k)end
end
table.sort(br)if#br~=dh then ai()end
dh=#br
for e=1,#br-1,2 do
local f,k=br[e],br[e+1]if dB then f=f+(k-f)*(1-dB)*(1+(b*7%5-2)*0.12);if aL then k=k-(k-f)*aL end end
if k-f>=1 then
if au then f,k=k,f end;au=not au
if#br>2 then s({f,b,k,b})else local ah=#bw;bw[ah+1],bw[ah+2],bw[ah+3],bw[ah+4]=f,b,k,b end
end
end
end
ai()end
local function ad(l,W,dO)if dO then l=cV(l,dO)end
if W==1 then aV(l,1)elseif W==3 then aV(l,3,0.45)elseif W==4 then aV(l,3)end
local q={};for e=1,#l do q[e]=l[e]end;q[#q+1]=l[1];q[#q+1]=l[2]s(q);aB(l)end
local function dA(a,b,f,k,t)local l={};t=t or 14;for e=0,t-1 do local O=e/t*2*bV;l[#l+1]=a+f*a7(O);l[#l+1]=b+(k or f)*aO(O)end;return l end
local function at(a,b,p,W,k)ad(dA(a,b,p,k,p>60 and 44 or p>12 and 20 or 12),W or 1)end
local function cL(bz,ae,bx,bP,bQ,bj,W)local z=E(1,((bP-bz)^2+(bQ-ae)^2)^0.5);local f,k=(bP-bz)/z,(bQ-ae)/z
ad({bz-f*bx*0.6-k*bx,ae-k*bx*0.6+f*bx,bP+f*bj*0.6-k*bj,bQ+k*bj*0.6+f*bj,bP+f*bj-0,bQ+k*bj,bP+f*bj*0.6+k*bj,bQ+k*bj*0.6-f*bj,bz-f*bx*0.6+k*bx,ae-k*bx*0.6-f*bx},W)
end
local function eG(a,b,i,n,aP)for f=aP,i+n-1,aP do s({a+R(f,i),b+E(0,f-i),a+E(0,f-n),b+R(f,n)})end
end
local function es(a,b,i,n,aP)aa.hatch(a,b,a,b+n,a+i,b+n,a+i,b,aP or 3)end
ao.box,ao.shape,ao.ball,ao.limb,ao.slope,ao.lines,ao.oval,ao.soft,ao.path,ao.mark=be,ad,at,cL,eG,es,dA,cV,s,aB
function ao.solid(a,b,i,n)ad({a,b,a+i,b,a+i,b+n,a,b+n},1)end
function ao.tree(a,b,u,el)aa.tree(a+b,b-a,u,el)end
function ao.man(a,c,n,j)j=j or{}local e=n/100
local function y(f)return a+f*e end
local function A(k)return c-k*e end
local z,bE=j.face or 1,j.coat or 1
local cg=j.arms or{15,46,-15,46}local function dG(cX,cl,I,W)local dw,dx=(cX+cl)/2+(cl>=cX and 3 or-3),(74+I)/2-5
at(y(cl),A(I),E(1,3.4*e),2);cL(y(dw),A(dx),3.8*e,y(cl),A(I),3*e,W);cL(y(cX),A(73),4.8*e,y(dw),A(dx),4*e,W)end
if j.hold then j.hold(y,A,e)end
dG(9*z,cg[1]*z,cg[2],bE)local I=89
if j.hat=='cap'then ad({y(-8),A(I+3),y(-7),A(I+9),y(0),A(I+11),y(7),A(I+9),y(8),A(I+4),y(8+5*z),A(I+3),y(-8+5*R(0,z)),A(I+3)},1)elseif j.hat=='bowler'then ad({y(-12),A(I+3),y(12),A(I+3),y(12),A(I+5),y(7),A(I+5),y(6),A(I+11),y(-6),A(I+11),y(-7),A(I+5),y(-12),A(I+5)},1)
elseif j.hat=='top'then ad({y(-12),A(I+3),y(12),A(I+3),y(12),A(I+5),y(7),A(I+5),y(7),A(I+18),y(-7),A(I+18),y(-7),A(I+5),y(-12),A(I+5)},1)elseif j.hat=='helm'then ad({y(-9),A(I+2),y(9),A(I+2),y(8),A(I+8),y(1),A(I+12),y(0),A(I+16),y(-1),A(I+12),y(-8),A(I+8)},3)
elseif j.hat=='scarf'then ad({y(-8),A(I-8),y(-9),A(I+4),y(0),A(I+10),y(9),A(I+4),y(8),A(I-8),y(5),A(I-2),y(5),A(I+3),y(-5),A(I+3),y(-5),A(I-2)},4)elseif j.fem then ad({y(-9),A(I-6),y(-9),A(I+5),y(-3),A(I+10),y(4),A(I+10),y(9),A(I+5),y(9),A(I-6),y(6),A(I-2),y(5),A(I+4),y(-5),A(I+4),y(-6),A(I-2)},1)
else ad({y(-8),A(I),y(-7),A(I+7),y(0),A(I+10),y(7),A(I+7),y(8),A(I),y(5),A(I+4),y(-5),A(I+4)},1)end
if j.back then at(y(0),A(I),7.4*e,1)else
if n>=60 then s({y(2*z-3),A(I),y(2*z-1),A(I)});s({y(2*z+2),A(I),y(2*z+4),A(I)});s({y(2*z),A(I-4),y(2*z+3),A(I-4)})end
at(y(0),A(I),7.4*e,2,8*e)end
if bE~=2 and n>=56 and not j.back then ad({y(-3),A(80),y(3),A(80),y(1),A(66),y(0),A(64)},2)end
if j.belt then ad({y(-9),A(53),y(9),A(53),y(9),A(50),y(-9),A(50)},bE==1 and 2 or 1)end
if j.fem then ad({y(-9),A(78),y(9),A(78),y(8),A(60),y(15),A(16),y(-15),A(16),y(-8),A(60)},bE)
else ad({y(-10),A(78),y(10),A(78),y(11),A(60),y(11),A(44),y(-11),A(44),y(-11),A(60)},bE)end
local et=j.legs or(bE==1 and 4 or 1)local eH=j.step and 7 or 0
for u=-1,1,2 do local aT=u*(5+eH)ad({y(aT-3),A(3),y(aT+3+4*E(0,z)),A(3),y(aT+3+4*E(0,z)),A(0),y(aT-3-4*E(0,-z)),A(0),y(aT-3-4*E(0,-z)),A(3)},1)
ad({y(u*5-4.4),A(j.fem and 17 or 45),y(u*5+4.4),A(j.fem and 17 or 45),y(aT+3.4),A(3),y(aT-3.4),A(3)},j.fem and 2 or et)end
dG(-9*z,cg[3]*z,cg[4],bE)end
function ao.house(a,c,u,a3)local i,z,n,p=u,u*0.6,u*(a3 and 0.9 or 0.45),u*0.42
ad({a-i*0.24,c-n*0.2-1,a-i*0.24,c,a-i*0.08,c,a-i*0.08,c-n*(a3 and 0.35 or 0.7),a-i*0.24,c-n*(a3 and 0.35 or 0.7)},1)
for h=0,a3 and 2 or 0 do for e=0,1 do local f,k=a-i*0.5+i*(0.12+e*0.5),c-n*(a3 and 0.42+h*0.2 or 0.75);if not(h==0 and e==0 and not a3)then be(f,k,i*0.16,u*0.13)end end end
be(a+i*0.2,c-n-p-u*0.16,u*0.1,p*0.7)local f,k,o=a-i*0.56,a+i*0.5,c-n
ad({f,o,f+z*0.35,o-p,k+z*0.1,o-p,k,o},4)
aa.hatch(k,o,k+z*0.5,o-3,k+z*0.5,c-3,k,c,3);s({k,c,k+z*0.5,c-4,k+z*0.5,o-4,k+z*0.1,o-p});aB({k,c,k+z*0.5,c-4,k+z*0.5,o-4,k+z*0.1,o-p,k,o})be(a-i*0.5,o,i,n)end
function ao.water(a,b,f,k)for e=-1,1 do s({a-f*0.5+e*5,b+e*k*0.42,a+f*0.4+e*4,b+e*k*0.42})end;ad(cV({a-f,b+2,a-f*0.5,b-k,a+f*0.4,b-k*0.8,a+f,b-2,a+f*0.6,b+k,a-f*0.5,b+k*0.8}),2)end
function ao.wheat(a,b)local l={};for e=-1,1 do local f=a+e*8;for q,D in ipairs({f,b,f,b-15,f-3,b-19,f,b-12,f+3,b-18,f,b-9,f-4,b-14,f,b-7,f,b})do l[#l+1]=D end end;s(l)end
function ao.hill(a,b,i,n)local l={};for e=0,8 do local r=e/8;l[#l+1]=a-i+2*i*r;l[#l+1]=b-n*aO(bV*r)end;for e=5,7 do local r=e/8;local f,k=a-i+2*i*r,b-n*aO(bV*r);s({f,k+2,f+4,k+n*0.55});s({f-5,k+1,f,k+n*0.6})end;s(l);aB(l)end
function ao.lamp(a,c,n)ad({a-7,c-n,a+7,c-n,a+5,c-n+14,a-5,c-n+14},2);ad({a-9,c-n,a,c-n-7,a+9,c-n},1)for e=0,6 do local f=bV*(0.1+e*0.8/6);s({a+a7(f)*14,c-n+8+aO(f)*12,a+a7(f)*30,c-n+8+aO(f)*26})end
ao.solid(a-1.5,c-n+14,3,n-14);ao.solid(a-5,c-5,10,5)
end
local dd={{false,'It failed'},{false,'Done, without shine'},{false,'Well done'},{false,'Brilliant!'}}function ao.seal(bO,eQ)local a,b=240,190
ao.show('seal'..bO,60,92,420,290,function()if bO==0 then
for O=-1,1,2 do local f=a+O*40
for e=0,4 do s({f-24,b-46+e*20+O*3,f+24,b-46+e*20+O*3})end
local bG,dz=a+O*9,a+O*78
ad({dz,b-72+O*4,bG+O*4,b-72-O*4,bG-4,b-50,bG+5,b-30,bG-5,b-8,bG+6,b+14,bG-4,b+36,bG+3,b+66,dz,b+70+O*4},O>0 and 3 or 2)
end
return
end
for q=0,5 do s({a-19,b-8+q,a-6,b+8+q,a+22,b-22+q})end
aB({a-20,b-8,a-6,b+14,a+23,b-22,a+22,b-16});aB({a-20,b-9,a-5,b+6,a-6,b+14})at(a,b-2,33,2);at(a,b-2,37,1)if bO==3 then at(a,b-2,43,2)end
if bO>=2 then for O=-1,1,2 do for e=0,8 do
local f=bV*(0.42-e*0.12);local aw,bf=a+O*a7(f)*60,b-2+aO(f)*60
local am,D=-aO(f)*O,-a7(f)*-1
local a8,a9=O*(a7(f)*0.55+aO(f)*0.85),aO(f)*0.55-a7(f)*0.85
ad({aw,bf,aw+a8*9-a9*5,bf+a9*9+a8*5,aw+a8*21,bf+a9*21,aw+a8*9+a9*5,bf+a9*9-a8*5},O*(am+D)>0 and 1 or 3,1)
a8,a9=O*(-a7(f)*0.5+aO(f)*0.8),-aO(f)*0.5-a7(f)*0.8
ad({aw,bf,aw+a8*7-a9*4,bf+a9*7+a8*4,aw+a8*15,bf+a9*15,aw+a8*7+a9*4,bf+a9*7-a8*4},1,1)end end end
for O=-1,1,2 do ad({a+O*4,b+36,a+O*26,b+30,a+O*40,b+84,a+O*27,b+78,a+O*20,b+90},O>0 and 4 or 2)end
if bO==3 then for e=0,35 do local f=e*bV/18;local p,u=e%2==0 and 92 or 100,e%2==0 and 112 or 106;if aO(f)<0.75 then s({a+a7(f)*p,b+aO(f)*p*0.9,a+a7(f)*u,b+aO(f)*u*0.9})end end end
end)d.bold(10,296-d.oy,eQ or g(dd[bO+1][1],dd[bO+1][2]),460,30,true)
end
local aD={over=nil,seen={}}d.Rules=aD
local ce={}aD.PAGE=ce
function aD.add(S,bU,...)ce[S]={bU,...}end
function aD.page(S,b)local c6={{false,'The aim'},{false,'How to play'},{false,'How it ends'}}
local p=ce[S]for e=2,#p do
d.bold(16,b,g(c6[e-1][1],c6[e-1][2]),448,22);d.ink(16,b+30,60,2)b=d.wrap(g(p[e][1],p[e][2]),b+36,444,24)+12
end
return b
end
function aD.gate(S)local p=ce[S]if aD.seen[S]and aD.over~=S then return false end
d.header(g(p[1][1],p[1][2]),g(false,'the rules'))aD.page(S,84)d.btn(8,600,464,70,g(false,'I see'),function()aD.seen[S]=1;aD.over=nil;d.dirty=true end)return true
end
function aD.mark(S,a,b,aS)a,b=a or 440,b or 67
d.cut(a,b,30,28);d.box(a,b,30,28);d.bold(a,b+3,'?',30,20,true)
d.hit(a,b,30,28,aS or function()aD.over=S end,'?')end
P.reg('art',{reset=function()aD.over,aD.seen=nil,{}end,extra=function()return aD.seen end,setExtra=function(a)aD.over,aD.seen=nil,a or{}end,})
end
do
local d=P.V
local aG,aW,ak,d8=d.Scene,d.Jobs,d.Transit,d.Week
if not(aG and aW and ak)then return end
local C,R,E,V,aI=P.math.fl,P.math.min,P.math.max,P.math.round,P.math.clamp
local g=d.L
local L,aC,c7,b0=d.World,d.Civic,d.Know,d.Hero
local aj=aG.dice
local function _(D)return g(D[1],D[2])end
local function ac()return d.elapsed or 0 end
local B={cur=nil,next=21,no=0,road=0,work=14,count=0}d.Trip=B
function B.away()local o=B.cur;return o~=nil and L.S(d.hero)==o.c end
function B.hotel(m)local o=B.cur;if d.Runs and d.Runs.cur and d.Runs.cur.at and m==d.Runs.cur.to then return true end;return o~=nil and m~=nil and m==o.c and ac()<=o.e+1 end
local function bJ()local o=B.cur;return o and E(0,o.e-ac())or 0 end
local bt={work={{false,'to another plant'},{false,'They are starting a new shop and need someone who has seen one run.'},5},
study={{false,'on a course'},{false,'They teach new methods, feed you in a canteen and give a mark at the end.'},8},fair={{false,'to a trade fair'},{false,'Pavilions, a band and people with cards. Show the goods and look at what others have.'},4},
audit={{false,'on an inspection'},{false,'The papers there do not add up. Sort it out quietly.'},5},aid={{false,'to help out'},{false,'They are short of hands: many sick and few doctors.'},6},
}B.KIND=bt
local d6={eng={'work','study','fair'},mgr={'work','fair','audit','study'},fin={'audit','study'},med={'aid','study'},edu={'study','fair'},law={'audit'},press={'fair','audit'},gov={'audit','study'},trade={'fair'},work={'work','fair'},trd={'work','study'}}
local cv={{{false,'Take their machine apart'},4,22,3,4,{craft=2},{false,'One part was left over. The machine runs faster.'},{stress=6},{false,'Seven parts were left over. The whole shop put it back by evening.'},'work'},
{{false,'Tea with the local foremen'},2,6,2,5,'pal',{false,'By the third glass they told you what the drawings leave out.'},{mood=4},{false,'They talked about fishing. Useful too.'},'work'},
{{false,'Stay for the night shift'},6,34,3,0,{stress=8},{false,'A plant is more honest at night. You found where the steam escapes.'},nil,nil,'work'},{{false,'Argue with the chief engineer'},2,10,4,4,{fame=2,mood=6},{false,'He took off his glasses, wiped them and said: "Do it."'},{stress=10,p=-1},{false,'He was right. All three shifts heard about it.'},'work'},
{{false,'Write everything down'},5,14,2,0,{craft=2},{false,'The notebook ran out, so you went on writing on your cuff.'},nil,nil,'study'},{{false,'An evening in the reading room'},4,12,2,4,{craft=2},{false,'The right book was in the wrong place. A better one stood next to it.'},{energy=-4},{false,'You fell asleep on the contents page. The librarian covered you with a newspaper.'},'study'},
{{false,'Ask the professor a question'},1,6,3,4,{fame=1,mood=6},{false,'The professor paused and said: "Now that is the subject."'},{stress=6},{false,'The answer was on page four. Everybody else was on page ninety.'},'study'},
{{false,'Help the one at the next desk'},3,8,2,5,'pal',{false,'You explained it and finally understood it yourself.'},{mood=4},{false,'Now you both do not understand.'},'study'},
{{false,'Walk round every pavilion'},4,18,2,0,{mood=8},{false,'You saw a machine that peels potatoes, and potatoes running away from it.'},nil,nil,'fair'},
{{false,'Stand at your own stall'},5,20,3,5,{fame=2},{false,'By noon there is a crowd. Somebody even bought the sample and the chair.'},{stress=5},{false,'Two people came up. They asked where the beer was.'},'fair'},
{{false,'Hand out cards'},2,8,2,5,'pal',{false,'One card came back with an address on the other side.'},{mood=-2},{false,'Children played a game with your cards. It was a high-scoring one.'},'fair'},
{{false,'Peek at the neighbours\' novelty'},2,8,4,6,{craft=3},{false,'The wind lifted the cover for exactly a minute. It was enough.'},{p=-2,stress=8},{false,'You were asked to leave. Very politely, by two men.'},'fair'},
{{false,'Go through every invoice'},5,16,2,4,{craft=2},{false,'The same sack was bought six times.'},{stress=6},{false,'Dust, sneezing, nothing. At least the shelf is tidy now.'},'audit'},
{{false,'Count the sacks in the store'},4,22,2,0,{mood=2},{false,'Two hundred on paper, a hundred and forty in the store and one surprised cat.'},nil,nil,'audit'},
{{false,'Get the storekeeper talking'},2,6,3,5,'pal',{false,'He had waited four years for that question.'},{stress=4},{false,'He is deaf. Or very clever.'},'audit'},{{false,'Take the envelope and see nothing'},1,2,-4,0,'bribe',{false,'The envelope is light, the heart is heavy.'},nil,nil,'audit'},
{{false,'See the whole queue'},6,28,3,0,{fame=3,craft=2},{false,'The last one in was the watchman. Just to talk.'},nil,nil,'aid'},{{false,'Visit the far farms'},5,22,3,2,{trust=3,mood=6},{false,'They paid in eggs, honey and their word.'},{health=-4},{false,'The road was washed out. The patients helped you back.'},'aid'},
{{false,'Teach the local nurses'},3,12,2,5,'pal',{false,'A day later they were correcting you.'},{mood=2},{false,'They knew it all. What they lacked was bandages.'},'aid'},
{{false,'Wander about the strange town'},2,6,0,0,{stress=-12,mood=8},{false,'You got lost exactly as much as you wanted to.'},nil,nil},{{false,'Postcards and presents for home · $4'},1,2,0,0,'gift',{false,'The shopkeeper chose for you. His taste is better.'},nil,nil},
}B.ACT=cv
local c9={{false,'engineer'},{false,'foreman'},{false,'bookkeeper'},{false,'buyer'},{false,'laboratory assistant'}}local function cF(f,k)local bz,ae=L.xy(L.Cities()[f].cells[1]);local bP,bQ=L.xy(L.Cities()[k].cells[1])
return E(1,math.abs(bz-bP)+math.abs(ae-bQ))end
local function cJ(f,k)local bC
for M,cr in ipairs(ak.listTickets(f,k))do if cr.hours>0 and cr.seats>=0 and(not bC or cr.hours<bC)then bC=cr.hours end end
return aI(bC or V(cF(f,k)*0.6),2,30)
end
B.hours=cJ
function B.place(aL,W)local ep=L.Cities()[aL]local av={}for m,r in ipairs(L.Cities())do
if m~=aL and not r.ghost and r.country==ep.country then
local X=W=='work'and(r.now or 0)>0 or W=='study'and r.services and r.services[2]and r.services[2].open>0
or W=='fair'and r.class>=2 or W=='audit'or W=='aid'if X then av[#av+1]={m,cF(aL,m)-r.class*(W=='fair'and 14 or 3)+aj(16)}end
end
end
if#av==0 then return nil end
table.sort(av,function(f,k)return f[2]<k[2]end)return av[aj(R(3,#av))][1]
end
local function ez()local H,l=aW.current,d.person
if not H or B.cur or ac()<B.next or(H.weeksWorked or 0)<3 or(l.illness or 0)>0 or L.S(d.hero)~=H.cid then return false end
if(d.Politics and d.Politics.mayorCid>0)or(H.tier or 1)<2 and aj(4)>1 then return false end
local bv=d6[aW.role(H.roleId)[2]]if not bv then return false end
local e=bv[aj(#bv)]local m=B.place(H.cid,e)if not m then return false end
B.next=ac()+75+aj(60)return aG.push('trip_offer',{c=m,k=e,m=E(2,V(H.weeklyPay*0.06)),n=bt[e][3]+aj(3)})
end
local function bo(m,W,cj,ee,cG)local aL=L.S(d.hero)local n=cJ(aL,m)B.cur={c=m,h=aL,k=W,s=ac(),e=ac()+cj+C(n/20),p=0,n=5+C(cj/2),d=-1,u={},f=cG,m=ee}local H=aW.current
if H and not cG then H.leaveUntil=B.cur.e+4 end
B.quiet=true
local X=ak.ride(n,'ride',L.Cities()[m].cells[1])B.quiet=nil
if not X then B.cur=nil;return false end
B.cur.e=ac()+cj
if H and not cG then H.leaveUntil=B.cur.e+4 end
d.Items.syncHousing()d.log(g(false,'Business trip'),L.title(L.Cities()[m])..', '.._(bt[W][1])..g(false,', days: ')..cj..'.')
return true
end
B.go=bo
function B.shift()local o,H,l=B.cur,aW.current,d.person
if not o or ac()>o.e then return 0 end
if H and not o.f then H.lastShiftDay=ac();H.shiftsDone=(H.shiftsDone or 0)+1 end
if o.d~=ac()then o.p=o.p+1;l.energy=E(0,l.energy-14)end
l.cash=l.cash+(o.m or 0)return 1
end
function B.act(N)local o,f,l=B.cur,cv[N],d.person
if not o or not B.away()or o.u[N]then return false end
if ac()>o.e then d.err=g(false,'Time is up, go home.');return false end
if l.energy<f[3]+4 then d.err=g(false,'Not enough energy. Sleep on it.');return false end
if f[6]=='gift'and l.cash<4 then d.err=g(false,'You need $4.');return false end
if not d8.spend(f[2]*60)then return false end
return P.tx(function()o.u[N]=1
l.energy=E(0,l.energy-f[3])local X=f[5]==0 or aj(12)<=(l.stats[f[5]]or 5)+2
local aT,eK,bK=X and f[6]or f[8],X and f[7]or f[9],X and f[4]or 0
local u=_(eK)local ed=aW.current and aW.current.craftId or 11
if aT=='pal'then
local t=aC.mayor({originId=o.c*31+N*7+ac()})c7.addContact(t,_(c9[aj(#c9)]),o.c,14)u=u..g(false,' A new acquaintance: ')..t..'.'elseif aT=='bribe'then
local t=8+aj(10);l.cash=l.cash+t;l.mood=E(0,(l.mood or 60)-8);u=u..' +$'..t..'.'if aj(100)<=25 and d.EduLaw then d.EduLaw.openCase(o.c,g(false,'A bribe at an inspection'),90,14,3);u=u..g(false,' You were seen.')end
elseif aT=='gift'then l.cash=l.cash-4;o.g=1
elseif aT then
local O={}for e,D in pairs(aT)do if e=='p'then bK=D elseif e=='craft'then O.craft={ed,D}else O[e]=D end end
u=u..' '..aG.fx(l,O,{})end
if bK~=0 then o.p=E(0,o.p+bK);if bK>0 then o.d=ac()end end
B.msg=u..(bK~=0 and g(false,' Task: ')..(bK>0 and'+'or'')..bK..'.'or'')
return true
end)end
function B.grade()local o=B.cur;local q=o.p/o.n;return q<0.6 and 1 or q<1 and 2 or q<1.5 and 3 or 4 end
local function ek()local o,H,l=B.cur,aW.current,d.person
local c=B.grade()B.cur,B.msg=nil,nil
B.count=B.count+1
local u=''
if o.g then
for M,e in ipairs(c7.contacts)do if e.cid==o.h then e.trust=aI((e.trust or 20)+3,0,100)end end
if d.Family and d.Family.p then d.Family.p.love=R(100,(d.Family.p.love or 50)+6)end
l.mood=aI((l.mood or 60)+4,0,100)u=g(false,' The presents were welcome.')
end
if o.f then
for M,h in ipairs(d.Biz.firms)do if h.id==o.f then
local ah=({1,1.12,1.25,1.4})[c]if ah>1 then h.deal={m=ah,w=8};u=u..g(false,' Orders: sales +')..V((ah-1)*100)..g(false,'% for eight weeks.')end
end end
elseif H then
local bb=V(H.weeklyPay*({0,0.1,0.25,0.45})[c])if bb>0 then l.cash=l.cash+bb;u=u..g(false,' Bonus $')..bb..'.'end
local aQ=({0,1,3,6})[c]+(o.k=='study'and c>1 and 3 or 0)if aQ>0 then b0.gainCraft(l,H.craftId or 3,aQ);u=u..' '..b0.craftName(H.craftId or 3)..' +'..aQ..'.'end
if c==4 or c==3 and o.k=='study'then
l.hasRec=true
if(H.raises or 0)<6 then H.basePay=(H.basePay or H.weeklyPay)+(c==4 and 3 or 2);H.raises=(H.raises or 0)+1;H.weeklyPay=aW.effectivePay(l,H.basePay,H.craftId or 3);u=u..g(false,' Your pay is now $')..H.weeklyPay..g(false,' a week.')end
elseif c==1 then l.stress=R(100,(l.stress or 0)+10);B.next=ac()+90 end
H.leaveUntil=0
end
d.log(g(false,'Business trip'),({g(false,'Back with nothing.'),g(false,'It went as usual.'),g(false,'The job is done.'),g(false,'A brilliant trip.')})[c])
aG.push('trip_end',{c=o.c,g=c,m=u})end
function B.back()local o=B.cur
if not o then return false end
return P.tx(function()local m=L.S(d.hero)B.quiet=true
local X=m==o.h or ak.ride(cJ(m or o.c,o.h),'ride',L.Cities()[o.h].cells[1])B.quiet=nil
if not X then return true end
ek();d.Items.syncHousing()d.screen=aG.q[1]and'scene'or'place'return true
end)end
function B.owner(h)local aL,l=L.S(d.hero),d.person
if B.cur then d.err=g(false,'You are on a trip already.');return false end
if not aL or aL~=h.cid then d.err=g(false,'The samples are in the firm\'s store: go there first.');return false end
if h.deal then d.err=g(false,'Orders from the last fair are not done yet.');return false end
local m=B.place(aL,'fair')if not m then d.err=g(false,'No fairs nearby: it takes a bigger town in your country.');return false end
local aX=14+V(cF(aL,m)*1.2)+4*bt.fair[3]
d.confirm(g(false,'Take the goods to a trade fair?'),L.title(L.Cities()[m])..g(false,', days: ')..bt.fair[3]..g(false,'. Tickets, a stall and a hotel: ')..d.dollars(aX)..g(false,'. The better it goes, the more orders you get for eight weeks.'),function()
if l.cash+E(0,h.cash)<aX then d.err=g(false,'You need ')..d.dollars(aX)..'.';return end
aW.guardLeaveTown(L.Cities()[m].cells[1],function()P.tx(function()d.Biz.payFrom(h,aX);if bo(m,'fair',bt.fair[3],0,h.id)then d.screen='mission'end;return true end)end)
end,g(false,'Go'))end
aG.add({trip_offer={must=true,t={false,'A business trip'},x={false,'You are called to the office. "Pack your things. The town is {c}. We pay the ticket and the hotel, plus a daily allowance, and your room at home will wait."'},
o=function(M,f)local e=bt[f.k]return{{{'Ехать '.._(e[1])..' · дней '..f.n..', по $'..f.m,'Go '..(e[1][2]or'')..' · '..f.n..' days, $'..f.m..' each'},function()B.no=0;if not bo(f.c,f.k,f.n,f.m)then return false end;if d.person.alive then d.screen='scene'end;return _(e[2])end,{false,'You have arrived. Your tasks are under "Place".'}},
{{false,'Ask for a bigger allowance'},function(l)if aj(12)<=(l.stats[5]or 5)+1 then f.m=f.m+E(1,V(f.m*0.6))else l.stress=R(100,(l.stress or 0)+4)end
if not bo(f.c,f.k,f.n,f.m)then return false end;if l.alive then d.screen='scene'end;return g(false,'The allowance: $')..f.m..'. '.._(e[2])end,{false,'You bargained and went.'}},
{{false,'Refuse'},function(l)B.no=B.no+1;B.next=ac()+45*B.no;l.stress=R(100,(l.stress or 0)+3);return B.no>1 and g(false,'They wrote it down. You will be asked less often.')or''end,{false,'The director\'s nephew went. They lost both him and the suitcase.'}},
}end},trip_end={must=true,quiet=true,t={false,'Home again'},x={false,'The town of {c} is behind the carriage window. {m}'},more=nil,o=function(M,f)return{{({{false,'Say nothing about it'},{false,'Tell it in two words'},{false,'Tell it over supper'},{false,'Tell it for a week'}})[f.g],{mood=f.g*3,stress=-4},({{false,'They only asked about the weather. It was good.'},{false,'"Fine," you said. They understood.'},{false,'Everyone listened. Even the kettle.'},{false,'By Friday the story had grown a bear.'}})[f.g]}}end},
road_chess={t={false,'A fellow traveller with chess'},x={false,'The old man opposite sets up his chessmen. A salt cellar stands for a rook and a thimble for the queen.'},
o={{{false,'Play'},function(l,f)local X=aj(12)<=(l.stats[4]or 5)+1;return aG.fx(l,{mood=X and 10 or 5,stress=-8},f)..(X and g(false,' You took the thimble. The old man raised his hat.')or g(false,' Checkmated by a salt cellar.'))end},{{false,'Ask about his life'},{trust=3,mood=6},{false,'He has travelled this road forty times and never once looked out of the window.'}},{{false,'Sleep'},{energy=10},{false,'You dreamt you were a knight.'}}}},
road_cards={t={false,'Merry company'},x={false,'Three men in caps offer a game, "just for fun, a dollar a go". They have their own pack, and it is warm.'},
o={{{false,'Play · $6'},function(l,f)if l.cash<6 then d.err=g(false,'You need $6.');return false end;local X=aj(10)<=2;return aG.fx(l,{cash=X and 14 or-6},f)..(X and g(false,' They did not expect it. You got off early.')or g(false,' Five aces. You saw all five.'))end},{{false,'Call the conductor'},{fame=2,stress=3},{false,'The conductor sat down as the fourth.'}},{{false,'Turn to the window'},{mood=2},{false,'In the window there are a field, a cow and no tricks.'}}}},
road_child={t={false,'Somebody\'s child'},x={false,'A boy of about five sat down and said his mother "will be right back". That was two stops ago.'},
o={{{false,'Look for the mother'},{energy=-12,trust=5,fame=3,mood=8},{false,'You found her in the dining car. She was looking for him there.'}},{{false,'Feed him a pie and wait · $1'},{cash=-1,mood=10},{false,'The mother came. The boy introduced you as an old friend.'}},{{false,'Hand him to the guard'},{stress=3},{false,'The guard sighed and took out a second mug.'}}}},
road_stop={t={false,'Not moving'},x={false,'Snow on the line ahead, or a fallen tree, or a sleeping signalman. Opinions differ. Two hours already.'},
o={{{false,'Go and clear the way'},{energy=-20,fame=3,mood=6},{false,'It was the sleeping signalman. You cleared him too.'}},{{false,'Make tea for everybody'},{trust=4,mood=6,stress=-5},{false,'By the time you left, the carriage was one family. A rather loud one.'}},{{false,'Quarrel with the train master'},{stress=6},{false,'He agreed with everything. The train stayed where it was.'}}}},
road_case={t={false,'The wrong suitcase'},x={false,'You open the suitcase and the things are not yours: sheet music, a tailcoat and a live tortoise.'},o={{{false,'Take it back to the station'},{mood=8,fame=3,energy=-6},{false,'The violinist wept and hugged the tortoise. You got tickets and your own case.'}},{{false,'Sell the tailcoat'},{cash=11,mood=-6},{false,'You let the tortoise go. It left without looking back, by evening.'}}}},
road_song={t={false,'A song to the bend'},x={false,'Your companion sings. Loudly, and always the same song. The town is still far.'},o={{{false,'Sing along'},{mood=10,stress=-10},{false,'By the end of the road there were two voices and one sore throat.'}},{{false,'Suggest another song'},function(l,f)return aG.fx(l,aj(2)==1 and{mood=8,trust=3}or{stress=4},f)..g(false,' He knew that one too. The tune was the same.')end},{{false,'Bear it'},{stress=5},{false,'At night you caught yourself on the second verse.'}}}},
road_buffet={t={false,'A five-minute stop'},x={false,'Boiled potatoes with dill are sold on the platform. You can smell them from the last carriage. The whistle has gone once.'},
o={{{false,'Run for the potatoes · $1'},function(l,f)if l.cash<1 then d.err=g(false,'You need $1.');return false end;local X=aj(12)<=(l.stats[3]or 5)+3;return aG.fx(l,X and{cash=-1,satiety=35,mood=8}or{cash=-1,energy=-16,satiety=20},f)..(X and g(false,' You made it. The whole carriage envies you.')or g(false,' You caught the train at a run, potatoes in your cap.'))end},{{false,'Buy from the window · $2'},{cash=-2,satiety=20,rations=1},{false,'You got a pickled cucumber and some advice.'}},{{false,'Just smell it'},{mood=2,satiety=-3},{false,'That is a little like eating.'}}}},
road_talk={t={false,'Talk in the dark'},x={false,'The light went out. A voice from above suddenly asked: "Would you change your life if they let you?"'},
o={{{false,'"I would"'},{mood=-3,stress=-8},{false,'"So would I," came the answer. It helped you both.'}},{{false,'"No"'},{mood=10},{false,'You were surprised how fast you said it.'}},{{false,'Pretend to be asleep'},{stress=2},{false,'In the morning everybody pretended they had slept.'}}}},
job_boss={t={false,'In charge'},x={false,'The boss is ill and left you the keys, the stamp and a note: "Just don\'t touch anything."'},o={{{false,'Put things in order'},function(l,f)local X=aj(12)<=(l.stats[4]or 5)+2;return aG.fx(l,X and{fame=3,cash=6,energy=-14}or{stress=10},f)..(X and g(false,' The boss came back and could find nothing for a week. Then he saw that everything was in its place.')or g(false,' You touched something.'))end},{{false,'Touch nothing'},{stress=-4,mood=3},{false,'The stamp lay there for a week. The world did not end.'}},{{false,'Send everyone home early'},{trust=8,stress=-6},{false,'They will remember you at every anniversary.'}}}},
job_new={t={false,'The new one'},x={false,'A newcomer has been put next to you. They write down every word you say, including "oops".'},o={{{false,'Teach properly'},function(l,f)local H=aW.current;return aG.fx(l,{energy=-10,trust=5,craft={H and H.craftId or 3,2}},f)end,{false,'While explaining you found your own mistake, ten years old.'}},{{false,'Send for a square drill'},{mood=10},{false,'Back by evening. With a square drill.'}},{{false,'Let them just watch'},{stress=-3},{false,'A month later they worked with your gestures.'}}}},
job_idea={t={false,'A mistake in the drawing'},x={false,'According to the drawing the pipe goes through the chief accountant. Three people have signed it.'},o={{{false,'Say it aloud'},{fame=4,stress=5,mood=6},{false,'Silence. Then the accountant shook your hand.'}},{{false,'Correct it quietly'},{energy=-8,craft={6,2}},{false,'The pipe went round. Nobody ever knew the risk.'}},{{false,'Sign as the fourth'},{stress=8},{false,'The pipe was laid. The accountant was moved.'}}}},
job_feast={t={false,'The firm\'s anniversary'},x={false,'Tables are laid and the wall newspaper is up. It has your portrait. The nose is clearly not yours.'},o={{{false,'Propose a toast'},function(l,f)local X=aj(12)<=(l.stats[5]or 5)+2;return aG.fx(l,X and{trust=8,fame=3,satiety=20}or{stress=6,satiety=20},f)..(X and g(false,' Even the accounts office laughed.')or g(false,' The toast was longer than the patience.'))end},{{false,'Dance'},{mood=14,energy=-10,stress=-10},{false,'You did not know you could. Now everybody knows.'}},{{false,'Eat and watch'},{satiety=35,mood=4},{false,'The salad was the best speaker of the night.'}}}},
})local cf={'chess','cards','child','stop','case','song','buffet','talk'}function B.met(n)if B.quiet or d.Runs and d.Runs.quiet or n<3 or ac()<B.road or aj(100)>55 or not d.person.alive then return end
local e=cf[aj(#cf)]if e==B.last then e=cf[aj(#cf)]end
if aG.push('road_'..e,{c=L.S(d.hero)})then B.last=e;B.road=ac()+6;d.screen='scene'end
end
local de={'job_boss','job_new','job_idea','job_feast'}local function c0()if ez()then return end
local H=aW.current
if H and not B.cur and ac()>=B.work and(H.weeksWorked or 0)>=2 and aj(3)==1 then
local e=de[aj(#de)]if e~=B.lastw and aG.push(e,{f=aj(2)==1})then B.lastw=e;B.work=ac()+40+aj(30)end
end
end
local function cE(M,aY)local o=B.cur
if not o then return end
local df=L.S(d.hero)if ac()==o.e and df==o.c and aY and not aY.stopReason then aY.stopReason=g(false,'The business trip is over. Time to go home.')end
if ac()>o.e+4 then
B.cur=nil
d.log(g(false,'Business trip'),g(false,'You did not come back in time.'))if df~=o.h then d.Items.onHexEnter(d.hero)end
end
end
local function cS()local o=B.cur
if not o then d.screen=L.S(d.hero)and'place'or'map';return end
local a_=ac()>=o.e
d.header(g(false,'Business trip'),L.title(L.Cities()[o.c])..g(false,' · days left ')..bJ())d.bold(16,76,g(false,'Done'),100,19)for e=1,o.n do local i=C(300/o.n);local a=120+(e-1)*i;if e<=o.p then d.ink(a,80,i-5,14)else d.box(a,80,i-5,14)end end
d.bold(424,76,o.p..'/'..o.n,50,19)local b=d.wrap(B.msg or _(bt[o.k][2])..g(false,' A working day without extra tasks still gives one point.'),106,444,22,5)+8
if B.away()then
for N,f in ipairs(cv)do
if(not f[10]or f[10]==o.k)and b<560 then
local dk=o.u[N]d.card(8,b,464,58,not dk and not a_ and function()B.act(N)end or nil)d.bold(18,b+6,_(f[1]),440,18)d.text(18,b+31,dk and g(false,'done')or f[2]..g(false,' h · energy -')..f[3]..(f[4]>0 and g(false,' · task +')..f[4]or f[4]<0 and g(false,' · task ')..f[4]or'')..(f[5]>0 and g(false,' · with luck')or''),440,16)
b=b+64
end
end
else d.wrap(g(false,'You are not in the town you were sent to. You can go home from here, the fare is paid.'),b,444,24);b=b+80 end
local c=B.grade()d.btn(8,622,464,58,g(false,'Go home · ')..({g(false,'failed'),g(false,'so-so'),g(false,'good'),g(false,'brilliant')})[c],function()
if a_ or c>=3 then B.back()else d.confirm(g(false,'Go home early?'),g(false,'The job is not done: there will be hardly any bonus.'),B.back,g(false,'Go home'))end
end)d.bottom(d.go('place'))
end
P.reg('trips',{reset=function()B.cur,B.msg,B.next,B.no,B.road,B.work,B.count=nil,nil,21,0,0,14,0 end,week_end=c0,day_step=cE,extra=function()return{c=B.cur,n=B.next,o=B.no,r=B.road,w=B.work,k=B.count}end,
setExtra=function(a)B.msg=nil;B.cur,B.next,B.no,B.road,B.work,B.count=a.c,a.n or ac()+21,a.o or 0,a.r or 0,a.w or ac()+14,a.k or 0;if B.cur then d.Items.syncHousing()end end,deal_cards=function(dj)local o=B.cur
if o then dj[#dj+1]={g(false,'Business trip, ')..L.title(L.Cities()[o.c])..': '..o.p..'/'..o.n..g(false,', days ')..bJ(),d.go('mission')}end
end,screens={mission=cS},})
end
