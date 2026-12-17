return function()
local h=L17
do
local b=h.V
local G,C,u,O,_=h.math.fl,h.math.min,h.math.max,h.math.round,h.math.clamp
local i,ah=b.L,b.roll
local v,ak,aG,ad=b.World,b.Civic,b.Items,b.Town
local function K(x)return i(x[1],x[2])end
local function F()return b.elapsed or 0 end
local function aQ(n)return-G(-n)end
local function D(n)return b.Scene.dice(n)end
local R={gone={},job=nil,dir=nil}b.Works=R
local function d8(k)return b.Politics.mayorCid==k end
local function aW(k)local z=ad.own[k];if not z then z={};ad.own[k]=z end;return z end
function R.wage(k)return _(O((ak.meanWeeklyWage(v.Cities()[k])or 30)*0.75),14,50)end
local cT={[1]=24,[2]=44,[3]=36,[4]=18,[9]=6,[10]=14,[11]=16,[12]=22,[15]=46,[16]=22,[17]=28,[18]=14,[21]=18,[22]=22,[23]=18,park=10,homes=34,social=30,church=40,rent=34,home=24,store=10,shop=18,
}R.MAN=cT
function R.razeMan(t)local e=t.t=='obj'and t.k or t.t=='own'and(t.o.k=='m'and(tonumber(t.o.s)or t.o.s)or t.o.k=='lot'and(t.o.bk or t.o.b)or t.o.k)or t.t
if e=='house'then return 8+G((t.c or 5)/2)end
return({wood=3,field=2,ruin=5,free=0,clear=0})[e]or u(4,aQ((cT[e]or 16)/2))
end
function R.buildMat(k,bK)return O(bK*R.wage(k)*0.4)end
function R.razeMat(k,bK)return O(bK*R.wage(k)*0.1)end
function R.big(am)if am.pay=='city'then return nil end
if b.Block.large(am)then return 4 end
local m=am.fid and R.firm(am.fid)or not am.fid and am.a=='build'and(am.key=='shop'or am.key=='store')and ad.firmNear(am.cid,am.i)
return m and b.Biz.size(m)or 1
end
function R.k(am)return R.big(am)or b.Politics.k(am.cid)end
local function ea(n)local y=1;while n/y>=1000 do y=y*10 end;return O(n/y)*y end
function R.usual(k,am)local n=am.mw*R.wage(k)*1.25+am.mat;return am.pay=='city'and ea(n*b.Politics.k(k))or O(n)end
function R.plan(...)return(h.F[4042]or h.cold(4042,function()return cT,R,ad,b,aQ,u,O end))(...)end
function R.comp(k,S)return O(C(ad.landPrice(k,S)or 60,(aG.homePrice(v.Cities()[k])or 400)*2)*0.6)end
local eG={{{false,'The Dawn crew'},{false,'Kuzin brothers'},{false,'Good Luck & Co'},{false,'Uncle Pasha\'s crew'},{false,'Two with a crowbar and one more'}},
{{false,'Lindberg Builders'},{false,'Plumb Line Ltd'},{false,'Gordeyev Builders'},{false,'Brick Office'},{false,'Weber\'s men'}},{{false,'Monolith Trust'},{false,'Colossus Company'},{false,'House of Van Dyck'},{false,'Progress Society'},{false,'Orlov Engineers'}},
}function R.offers(...)return(h.F[4043]or h.cold(4043,function()return eG,R,aQ,G,u,C,ea,F,ah,O end))(...)end
local function bB(t,k)if t.py=='c'then local Q,f7=b.Politics.ensureCityGov(k);return f7 end
local m=R.firm(t.f)return b.person.cash+(m and u(0,m.cash)or 0)
end
local function di(t,k,n)if t.py=='c'then b.Politics.treasury[k]=b.Politics.treasury[k]-n
else local m=R.firm(t.f);if m then b.Biz.payFrom(m,n)else b.person.cash=b.person.cash-n end end
end
function R.firm(bl)for n,m in ipairs(b.Biz and b.Biz.firms or{})do if m.id==bl then return m,n end end end
function R.away(m)local n=0
for Q,t in pairs(ad.own[m.cid]or{})do if t.w and t.cw and t.cw.f==m.id then n=n+t.cw.n end end
if m.b and m.b.cw then n=n+m.b.cw.n end
return C(n,m.workers or 0)end
function R.hands(k)local aV,bI
for Q,m in ipairs(b.Biz and b.Biz.firms or{})do
if m.cid==k and not m.illegal and m.cond>0 then local n=(m.workers or 0)-R.away(m);if n>(bI or 0)then aV,bI=m,n end end
end
return aV,bI or 0
end
local dI=0.75
function R.crewWeeks(bK,n)return u(1,aQ(bK/(n*dI)))end
function R.crew(k,S,N)local t=aW(k)[S]
if not t or not t.cw then return false end
local m=R.firm(t.cw.f)if not m or N>0 and(m.workers or 0)-R.away(m)<N then return false,i(false,'There are no free workers.')end
if t.cw.n+N<0 then return false end
return h.tx(function()t.cw.n=t.cw.n+N;if t.cw.n>0 then t.w=R.crewWeeks(t.mw,t.cw.n)end;return true end)
end
function R.gains(k,e)local n=0
for Q,t in pairs(ad.own[k]or{})do if t.k=='m'and not t.w and t.s==tostring(e)then n=n+1 end end
local c=v.Cities()[k].services[e]return n,n*(c and not c.built and u(1,O(c.count/5))or 1)end
function R.loss(k,e)local q=v.Cities()[k]
local c=q.services and q.services[e]local a4,bk,dk=0,R.gains(k,e)for ae,x in pairs(R.gone[k]or{})do if x and tonumber(ae:match('^(%d+):'))==e then a4=a4+1 end end
local bY=c and not c.built and(a4>0 and ad.plan(k).shown[e]or C(5,c.count))or 0
return a4>0 and _((a4-bk)/u(1,bY),0,1)or 0,a4,bk,bY,dk
end
function R.lacks(k,e)return R.loss(k,e)>=1 end
local dw={[1]={12,1.5},[2]={8,0.5},[3]={16,2.5},[4]={8,1},[9]={5,0},[10]={5,0.5},[11]={7,1},[12]={5,0.3},[15]={14,3},[16]={16,3},[17]={12,2},[18]={8,1.5},[22]={8,1},[23]={8,0.7}}
function R.anger(...)return(h.F[4044]or h.cold(4044,function()return dw,ak,R,ad,v,G,u,O end))(...)end
function R.mood(k)local n=0
for e,o in pairs(dw)do local y=R.loss(k,e);if y>0 then n=n-o[2]*y end end
return n
end
function R.social(k,S)local N=v.Cities()[k].d
local eg=u(1,N.pop)return 2+O(N.poor/eg*22),O((N.rich+N.middle*0.25)/eg*(S<=36 and 26 or 12))
end
function R.can(k,S,o)local t=ad.plan(k)[S]if not d8(k)then return false end
if t.t=='obj'then
if ak.private(t.k)then if b.Power.dirty()and o~='close'and o~='move'then return true end;return false,i(false,'It is a private business. The town cannot pull it down.')end
if t.k>=5 and t.k<=8 or t.k==14 then return false,i(false,'Stations and the airfield belong to the country, not the town.')end
return true
end
if o=='raze'and t.t=='house'then
local Q,Q,fb=b.Politics.ensureCityGov(k)
if(t.c or 5)>2 and fb<50 then return false,i(false,'The council protects sound houses while approval is below 50%.')end
return true
end
if t.t=='own'then return t.o.k=='m'and not t.o.w end
return o=='raze'and(t.t=='park'or t.t=='church'or t.t=='ruin'or t.t=='wood'or t.t=='field')
end
local function ci(t)return t.t=='obj'and t.k..':'..t.u or(t.t=='park'or t.t=='church')and t.t..':1'or nil end
local function cH(k,ae,x)R.gone[k]=R.gone[k]or{};R.gone[k][ae]=x;if not next(R.gone[k])then R.gone[k]=nil end end
function R.drop(k,t)local e=ci(t);if e then cH(k,e,'x')end end
function R.close(...)return(h.F[4045]or h.cold(4045,function()return h,ak,i,R,ad,b,ci,F,cH end))(...)end
function R.start(...)return(h.F[4046]or h.cold(4046,function()return h,ak,aG,i,R,K,ad,b,aQ,G,ci,u,C,aW,di,bB,cH end))(...)end
function R.homeAt(k,S)local bI,n={},0
for Q,w in ipairs(aG.props(k))do if w.at==S then return w elseif not(w.at and aW(k)[w.at]and aW(k)[w.at].k=='home')then bI[#bI+1]=w end end
for B=1,S do local a=aW(k)[B];if a and a.k=='home'and not a.w then local cA;for Q,w in ipairs(aG.props(k))do if w.at==B then cA=true end end;if not cA then n=n+1 end end end
return bI[n]end
function R.tick(k,t,aa)if not t.mw then t.w=t.w-1;return t.w<=0 end
local eA=t.k=='raze'and i(false,'Demolition')or ad.ownName(t)local function Y(y,aL)b.log(i(false,'Building'),eA..': '..y);if aL and aa and not aa.stopReason then aa.stopReason=eA..': '..y end end
if t.cw then
local m=R.firm(t.cw.f)local n=m and C(t.cw.n,m.workers or 0)or 0
t.cw.n=n
if n<=0 then return false end
t.mw=u(0,t.mw-n*dI)if t.mw<=0 then return true end
t.w=R.crewWeeks(t.mw,n)return false
end
local f=t.ct
if not f then return false end
if not f.g then
f.g=1
if D(1000)<=f.s*10 then
Y(f.n..i(false,' vanished with the advance. Find somebody else.'),true)t.ct,t.st=nil,1
return false
end
end
local cy=C(f.q,f.r)if cy>0 then
if bB(t,k)<cy then
if not f.w then f.w=1;Y(i(false,'there is nothing to pay with, the work has stopped.'),true)end
return false
end
f.w=nil;di(t,k,cy);f.r=f.r-cy
end
t.mw=u(0,t.mw-f.p)if t.mw>0 then
if not f.l and t.mw<=f.p and D(100)<=f.e then
if f.r>0 then di(t,k,C(f.r,u(0,bB(t,k))))end
Y(f.n..i(false,': finished a week early.'))
return true
end
t.w=u(1,aQ(t.mw/f.p))return false
end
if not f.l and D(100)<=f.d then
f.l=1
local n=D(u(1,aQ(f.t/2)))t.mw=n*f.p;t.w=n
Y(f.n..i(false,' are late. More weeks: ')..n..'.',true)return false
end
return true
end
function R.cleared(k,S,t)
if t.b=='wood'and t.to=='lot'then b.person.cash=b.person.cash+6 end
aW(k)[S]=t.to=='clear'and{k='clear'}or{k='lot',c=t.c}end
function R.moved(k,t)local S=t.mv
local ed=ad.plan(k)[S]local ae=ed and ci(ed)if ae then cH(k,ae,'x')end
local n=u(4,C(8,t.rw or 8))
aW(k)[S]={k='raze',to='clear',py='c',mw=t.rw or 8,w=aQ((t.rw or 8)/n),ct={n=i(false,'The same builders'),p=n,r=0,q=0,d=20,s=0,e=0,g=1,t=2}}t.mv,t.rw=nil,nil
end
local function c3(q,N)local k=q.id
if q.ghost or not k then return end
local ba,aX,bb=0,0,0
local bA={}for ae,x in pairs(R.gone[k]or{})do local e=tonumber(ae:match('^(%d+):'));if e then if not ak.private(e)then bA[e]=true end elseif ae=='park:1'and x then bb=bb-1 end end
for Q,t in pairs(ad.own[k]or{})do
if t.k=='m'and not t.w then
local e=tonumber(t.s)
if e and not ak.private(e)then bA[e]=true elseif t.s=='park'then bb=bb+1 end
end
end
for e in pairs(bA)do
local az,a4,bk,bY,dk=R.loss(k,e)if bk>0 and not q.services[e]then ak.newService(q,e)end
local c=q.services[e]if c then
if c.built then ak.setOpen(q,e,bk)else ak.setOpen(q,e,(a4>=bY and 0 or aQ(c.open*(1-a4/bY)))+dk)end
end
local bm=u(0,bk-a4)if e==3 then ba=ba+bm*(bY==0 and 3 or 1)-az*4 elseif e==22 then ba=ba+bm-az
elseif e==4 or e==11 then aX=aX+bm-az*(e==4 and 3 or 2)elseif e==15 then ba=ba-az;aX=aX-az*2
elseif e==16 then bb=bb+bm-az*3;ba=ba-az
elseif e==17 or e==18 then bb=bb+bm-az*(e==17 and 4 or 3)end
end
for ae,bc in pairs(ad.fix[k]or{})do
if F()-bc<360 then
local e=tonumber(ae:match('^%d+'))if e==3 or e==22 then ba=ba+0.5 elseif e==4 or e==11 then aX=aX+0.5 elseif e>=15 and e<=18 then bb=bb+0.5 end
end
end
if next(bA)then ad.touch()end
local function bG(m,n)if n~=0 then N[m]=_((N[m]or 5)+G(C(3,n)+0.5),0,10)end end
bG('care',ba);bG('safe',aX);bG('clean',bb)end
function R.tender(am)R.job=am;b.err=nil;b.screen='tender'end
local function f5(...)return(h.F[4047]or h.cold(4047,function()return i,K,ad,b end))(...)end
local function fu(...)return(h.F[4048]or h.cold(4048,function()return i,R,K,ad,b,aW,bB,f5 end))(...)end
local function fr(...)return(h.F[4049]or h.cold(4049,function()return ak,i,R,ad,b,v,ci,d8 end))(...)end
h.reg('works',{reset=function()R.gone,R.job={},nil end,city_mod=c3,extra=function()return{g=R.gone}end,setExtra=function(a)R.gone,R.job=a.g or{},nil;if next(R.gone)and#v.Cities()>0 then ak.refresh();ad.touch()end end,
screens={tender=fu,orders=fr},})
end
do
local b=h.V
local G,C,u,O,_=h.math.fl,h.math.min,h.math.max,h.math.round,h.math.clamp
local i,ah=b.L,b.roll
local v,ak,X,aG,aq=b.World,b.Civic,b.Hero,b.Items,b.Transit
local function K(x)return i(x[1],x[2])end
local function e6(c)return b.Town and b.Town.word(c)or''end
local ap={sold={},seen={}}b.Market=ap
local function F()return b.elapsed or 0 end
local cq={{1,'cart',{false,'"Swift" bicycle'},1890,2100,22,1.5,1.1,0,0,10,15,{false,'light, needs no hay'}},{2,'cart',{false,'Farm cart'},0,1960,38,2.0,1.7,0,0,60,90,{false,'carries a lot, moves slowly'}},
{3,'cart',{false,'Sprung chaise'},0,1945,66,1.5,1.1,0,0,40,60,{false,'quick, made for travel'}},{4,'cart',{false,'Covered wagon'},0,1945,88,2.1,1.8,0,0,120,190,{false,'almost a house on wheels'}},
{5,'car',{false,'Forward T'},1910,1930,260,1.1,0.75,14,18,90,140,{false,'simple and tough'}},{6,'car',{false,'Fallow'},1928,1952,340,1.0,0.6,18,20,110,170,{false,'a family car'}},{7,'car',{false,'Volant Luxe'},1932,1960,620,0.9,0.5,24,24,120,190,{false,'fast and expensive'}},
{8,'car',{false,'Percheron lorry'},1924,1962,480,1.2,0.8,9,26,320,520,{false,'a lorry for business'}},{9,'car',{false,'Grasshopper motorcycle'},1920,2100,140,0.9,0.55,12,12,15,20,{false,'cheap and breezy'}},
{10,'car',{false,'Dawn'},1954,1986,420,0.9,0.45,15,24,120,200,{false,'a reliable town car'}},{11,'car',{false,'Boar off-roader'},1947,2100,560,0.8,0.6,4,28,170,260,{false,'not afraid of bad roads'}},
{12,'car',{false,'Pony'},1958,1992,250,1.0,0.55,20,16,70,110,{false,'tiny, but your own'}},{13,'car',{false,'Meridian'},1978,2100,720,0.8,0.35,16,30,140,230,{false,'made for long roads'}},{14,'car',{false,'Atlas truck'},1960,2100,900,1.0,0.6,8,36,650,1100,{false,'carries a whole workshop'}},
{15,'boat',{false,'Punt'},0,2100,30,2.2,2.2,0,0,40,60,{false,'for lakes and quiet shores'}},{16,'boat',{false,'Sailing boat'},0,2100,74,1.4,1.4,0,0,70,110,{false,'goes under sail'}},{17,'boat',{false,'Seagull launch'},1918,2100,280,0.8,0.8,0,0,90,140,{false,'the fastest on water'}},
}ap.CARS=cq
local eR={cart=2,car=6,boat=15}function aq.spec(x)return cq[x.m or eR[x.kind]or 2]end
function aq.name(x)local y=cq[x.m or 0]return y and K(y[3])or x.kind=='car'and i(false,'Automobile')or x.kind=='cart'and i(false,'Cart')or i(false,'Boat')
end
function aq.hexHours(x,ch)local y=aq.spec(x);return y[ch and 8 or 7]end
function aq.tank(x)return u(1,aq.spec(x)[10])end
function aq.fixCost(x)local fB=aG.ownedHome[v.S(b.hero)or 0]return u(4,O(aq.spec(x)[6]*0.045*(b.Home.has(fB,'garage')and 0.5 or 1)))
end
function aq.value(x)return u(3,O(aq.spec(x)[6]*(0.1+0.055*x.cond)))end
local function dS(N)return G(F()/N)+(b.year or 0)*3 end
local cX={{false,'the pharmacist\'s widow'},{false,'a retired captain'},{false,'a garage at the edge of town'},{false,'a physics teacher'},{false,'the heirs'},{false,'a hill farmer'},{false,'a former cabman'},{false,'a dealer'}}
function ap.vehicles(...)return(h.F[4050]or h.cold(4050,function()return cq,ap,b,v,cX,dS,u,C,ah,O end))(...)end
function ap.sharp(g)return X.craftLevel(g,6)>=20 or X.craftLevel(g,19)>=20 end
function ap.buyVehicle(...)return(h.F[4051]or h.cold(4051,function()return h,i,ap,K,aq,b,G,u,F end))(...)end
function ap.sellVehicle(x)local dZ=aq.value(x)return h.tx(function()b.person.cash=b.person.cash+dZ
for e,s in ipairs(aq.vehicles)do if s==x then table.remove(aq.vehicles,e);break end end
aq.activeVid=0;aq.syncHere();v.updateRoutes()b.err=i(false,'Sold for ')..b.dollars(dZ)..'.'return true
end)end
local function fg(...)return(h.F[4052]or h.cold(4052,function()return b,v,G end))(...)end
local function fm(...)return(h.F[4053]or h.cold(4053,function()return h,i,ap,K,b,v,fg,G,F end))(...)end
local bT={{{false,'Attic room'},0.30,1,false,{},1,{false,'a low ceiling and the best view in town'},{{1}}},
{{false,'Flat'},0.62,2,false,{},2,{false,'two rooms, the neighbours hear everything'},{{2}}},{{false,'Old cottage'},0.55,2,true,{garden=1},1,{false,'it creaks, but has an apple tree'},{{2},{1,1}}},
{{false,'House'},1.0,3,true,{},1,{false,'solid walls and a yard'},{{2,1},{3}}},{{false,'Large flat'},1.15,4,false,{books=1},3,{false,'tall windows, parquet, a library'},{{4}}},{{false,'House with a workshop'},1.3,4,true,{work=1},1,{false,'the former owner was a joiner'},{{4},{2,2},{3,1}}},
{{false,'Mansion'},2.6,8,true,{stove=1,books=1,garden=1},2,{false,'stucco, a garden and echoing halls'},{{4,4},{3,3,2}}},{{false,'Long barrack'},0.95,6,true,{},1,{false,'one floor, six doors in a row'},{{6}}},
{{false,'Long two-storey house'},2.4,10,true,{stove=1},2,{false,'two floors of five rooms, fit for an inn'},{{5,5}}},{{false,'Tenement house'},3.0,12,true,{pipes=1},3,{false,'twelve rooms, four floors and an eternal draught on the stairs'},{{3,3,3,3},{4,4,4}}},
{{false,'Tower house'},0.9,3,true,{},1,{false,'one room per floor: tea is upstairs'},{{1,1,1},{1,1,1,1}}},}ap.HOMES=bT
function ap.homeName(w)return w and w.tp and bT[w.tp]and K(bT[w.tp][1])or i(false,'Own house')end
function ap.hasYard(w)return not w.tp or bT[w.tp]==nil or bT[w.tp][4]end
function ap.homes(...)return(h.F[4054]or h.cold(4054,function()return bT,aG,ap,v,dS,u,C,ah,O end))(...)end
function ap.buyHome(...)return(h.F[4055]or h.cold(4055,function()return h,ak,aG,i,ap,K,b,v,u,F,O end))(...)end
local function d_(a,d,a8,bp)b.House.facade(a,d,a8,bp)end
local function fo(...)return(h.F[4056]or h.cold(4056,function()return i,ap,K,b,v,d_ end))(...)end
local function fn(...)return(h.F[4057]or h.cold(4057,function()return h,aG,i,ap,e6,b,v,d_,u,O end))(...)end
h.reg('market',{reset=function()ap.sold,ap.seen={},{}end,week_end=function()for Q,q in ipairs({ap.sold,ap.seen})do for e,N in pairs(q)do if F()-N>60 then q[e]=nil end end end
for Q,x in ipairs(aq.vehicles)do
local w=aG.ownedHome[v.S(x.hex)or 0]if not b.Home.has(w,'garage')then
x.wear=(x.wear or 0)+1
if x.wear>=20 then x.wear=0;x.cond=u(1,x.cond-1)end
end
end
end,extra=function()local ey,d0={},{}for Q,x in ipairs(aq.vehicles)do ey[x.id]={m=x.m,w=x.wear}end
for k,w in pairs(aG.ownedHome)do d0[k]={t=w.tp,f=w.f,m=w.mode,r=w.r,a=w.at}end
return{v=ey,h=d0,s=ap.sold,e=ap.seen}end,setExtra=function(a)ap.sold,ap.seen=a.s or{},a.e or{}for Q,x in ipairs(aq.vehicles)do local o=a.v and a.v[x.id];if o then x.m,x.wear=o.m,o.w end end
for k,o in pairs(a.h or{})do local w=aG.ownedHome[k];if w then w.tp,w.f,w.mode,w.r,w.at=o.t,o.f,o.m,o.r,o.a end end
end,screens={cars=fm,homes=fo,estate=fn},})
end
do
local b=h.V
local ao,aB=b.Iso,b.Home
local G,C,u,O,_=h.math.fl,h.math.min,h.math.max,h.math.round,h.math.clamp
local i,ah=b.L,b.roll
local v,aG=b.World,b.Items
local function K(x)return i(x[1],x[2])end
local U={f=1,c=1,up=nil,pick=false}
b.House=U
local A,aM,f8=ao.path,ao.mark,ao.tree
local function V(a,d,l,w)A({a,d,a+l,d,a+l,d+w,a,d+w,a,d});aM({a,d,a+l,d,a+l,d+w,a,d+w})end
local function W(a,d,l,w)local g,bi={},false
if l>=w then for e=0,w-1 do local o,r=a,a+l-1;if bi then o,r=r,o end;bi=not bi;g[#g+1]=o;g[#g+1]=d+e;g[#g+1]=r;g[#g+1]=d+e end
else for e=0,l-1 do local o,r=d,d+w-1;if bi then o,r=r,o end;bi=not bi;g[#g+1]=a+e;g[#g+1]=o;g[#g+1]=a+e;g[#g+1]=r end end
A(g);aM({a,d,a+l-1,d,a+l-1,d+w-1,a,d+w-1})end
local function aY(a,d,l,w,a9)ao.hatch(a,d,a+l,d,a+l,d+w,a,d+w,a9 or 3)end
local function aw(a,d,l,w,a9)ao.hatch(a,d,a,d+w,a+l,d+w,a+l,d,a9 or 3)end
local function aI(a,d,z)local g,bi={},false
for e=-z,z do local p=G((z*z-e*e)^0.5+0.5);local o,r=a-p,a+p;if bi then o,r=r,o end;bi=not bi;g[#g+1]=o;g[#g+1]=d+e;g[#g+1]=r;g[#g+1]=d+e end
A(g);aM({a-z,d-z,a+z,d-z,a+z,d+z,a-z,d+z})end
local function av(a,d,z)local g={};for e=0,10 do local o=e*math.pi/5;g[#g+1]=a+z*math.cos(o);g[#g+1]=d+z*math.sin(o)end;A(g)end
local function au(a,c,eo)aI(a,c-(eo and 15 or 20),2)if eo then W(a-2,c-12,5,7);A({a+2,c-6,a+7,c-6,a+7,c,a+8,c,a+8,c-7,a+2,c-7})
else W(a-2,c-17,5,9);A({a-2,c-8,a-2,c,a-1,c,a-1,c-8,a+2,c-8,a+2,c,a+1,c,a+1,c-8})end
end
local function ef(a,d,l,w)A({a+2,d+w-3,a+l*0.4,d+4,a+l*0.6,d+w-5,a+l*0.75,d+5,a+l-2,d+w-3});V(a,d,l,w)end
local function co(a,d,l,w)A({a+l/2,d,a+l/2,d+w,a+l/2,d+w*0.4,a,d+w*0.4,a+l,d+w*0.4})
A({a+1,d,a+4,d+w*0.5,a+1,d+w,a+2,d,a+1,d+w});A({a+l-1,d,a+l-4,d+w*0.5,a+l-1,d+w,a+l-2,d,a+l-1,d+w})V(a,d,l,w);A({a-2,d+w+1,a+l+2,d+w+1})end
local function fI(a,d,n)A({a,d,a,d+n,a-5,d+n+5,a+5,d+n+5,a,d+n,a-3,d+n+4,a+3,d+n+4})end
local aA={}U.DRAW=aA
function aA.bed(a,l,q,c,y)local r=C(l-4,46)W(a+2,c-20,3,20);V(a+5,c-15,9,5);aY(a+15,c-14,r-18,8,3);V(a+5,c-14,r-6,9);W(a+r-2,c-12,2,12);A({a+5,c-4,a+r-2,c-4})if l>58 then V(a+l-12,c-11,10,11);A({a+l-7,c-11,a+l-7,c-16,a+l-11,c-16,a+l-9,c-22,a+l-5,c-22,a+l-3,c-16,a+l-7,c-16})end
co(a+G(l/2)-7,q+6,15,17)end
function aA.kitchen(...)return(h.F[4058]or h.cold(4058,function()return V,A,av,W end))(...)end
function aA.living(...)return(h.F[4059]or h.cold(4059,function()return b,G,V,C,A,au,ef,aw,aY end))(...)end
function aA.books(...)return(h.F[4060]or h.cold(4060,function()return G,V,u,A,au end))(...)end
function aA.work(...)return(h.F[4061]or h.cold(4061,function()return V,C,A,W end))(...)end
function aA.nursery(...)return(h.F[4062]or h.cold(4062,function()return aI,G,V,C,A,W end))(...)end
function aA.gym(a,l,q,c,y)local f=a+13
A({f,q,f,q+12});V(f-6,q+12,12,26);aY(f,q+13,6,24,2);au(a+29,c)if l>46 then local p=a+l-13;W(p-2,c-6,3,6);W(p+8,c-6,3,6);A({p,c-3,p+9,c-3})end
A({a+l-12,q+8,a+l-12,c-12,a+l-4,c-12,a+l-4,q+8,a+l-4,q+14,a+l-12,q+14,a+l-12,q+20,a+l-4,q+20,a+l-4,q+26,a+l-12,q+26})
end
function aA.office(a,l,q,c,y)local r=C(l-6,44)au(a+12,c-1,true);V(a+23,c-22,12,6);A({a+25,c-22,a+25,c-28,a+33,c-28,a+33,c-22})W(a+16,c-16,r-14,3);V(a+r-10,c-13,11,12);A({a+r-10,c-7,a+r+1,c-7});A({a+18,c-13,a+18,c})
ef(a+G(l/2)-13,q+7,26,15)end
function aA.rent(a,l,q,c,y)local r=C(l-14,36)W(a+2,c-16,2,16);V(a+4,c-13,7,4);V(a+4,c-11,r-4,6);aY(a+12,c-11,r-13,5,4);A({a+r,c-5,a+r,c})V(a+l-11,c-9,10,9);A({a+l-8,c-9,a+l-8,c-12,a+l-4,c-12,a+l-4,c-9})
if y%2==0 then au(a+l-6,c-10)end
co(a+G(l/2)-8,q+6,15,16)end
function aA.dorm(a,l,q,c,y)local n=l>62 and 2 or 1
local r=n==2 and G((l-8)/2)or C(l-4,46)for e=0,n-1 do
local p=a+2+e*(r+4)for B=0,1 do
local d=c-6-B*20
V(p+3,d-7,7,4);V(p+2,d-4,r-4,5)
if(y+e+B)%3~=0 then aI(p+8,d-8,2);aY(p+12,d-9,r-17,6,2);A({p+11,d-4,p+12,d-9,p+r-5,d-8,p+r-3,d-4})end
end
W(p,c-36,2,36);W(p+r-2,c-36,2,36)end
end
function aA.shop(a,l,q,c,y)local r=C(l-6,40)au(a+r-8,c-10);V(a+8,c-24,10,3);A({a+13,c-21,a+13,c-17})
W(a+3,c-17,r,2);aw(a+4,c-14,r-2,14,5);V(a+4,c-15,r-2,15)for e=0,1 do
local d=q+13+e*12
for p=0,G((l-8)/8)-1 do local w=4+(p*3+e+y)%4;if(p+e)%3==0 then W(a+4+p*8,d-w,5,w)else V(a+4+p*8,d-w,5,w)end end
A({a+2,d,a+l-3,d,a+l-3,d+1,a+2,d+1})
end
end
function aA.plant(a,l,q,c,y)local f=a+16
av(f,c-22,10);av(f,c-22,4);for e=0,3 do local o=e*math.pi/4;A({f-10*math.cos(o),c-22-10*math.sin(o),f+10*math.cos(o),c-22+10*math.sin(o)})end
A({f-4,c-32,a+l-14,q+9,a+l-12,q+13,f+8,c-14});av(a+l-12,q+10,4)
V(a+4,c-12,24,12);aY(a+5,c-11,22,10,3)if l>42 then au(a+l-12,c)end
if l>60 then V(a+l-32,c-8,9,8);V(a+l-30,c-15,8,7)end
end
function aA.bath(...)return(h.F[4063]or h.cold(4063,function()return aI,G,V,C,A,au,W end))(...)end
function aA.garage(...)return(h.F[4064]or h.cold(4064,function()return aI,G,V,aM,C,A,av,W end))(...)end
function aA.hall(a,l,q,c,y)V(a+2,c-46,20,46);V(a+6,c-40,12,14);V(a+6,c-20,12,14);aI(a+19,c-22,1)if l>44 then
A({a+l-12,c,a+l-12,c-44,a+l-18,c-48,a+l-12,c-40,a+l-6,c-48});A({a+l-17,c,a+l-7,c})aY(a+l-22,c-40,8,22,2);A({a+l-22,c-40,a+l-18,c-46,a+l-14,c-40,a+l-14,c-18,a+l-22,c-18,a+l-22,c-40})end
if l>62 then V(a+28,c-44,11,22);A({a+30,c-30,a+37,c-40})end
end
function aA.empty(a,l,q,c,y)A({a+l-14,c,a+l-9,c-34,a+l-8,c-34,a+l-3,c,a+l-8,c-34,a+l-6,c-14,a+l-12,c-14,a+l-10,c-24,a+l-7,c-24,a+l-5,c-6,a+l-13,c-6})V(a+8,c-8,9,8);A({a+8,c-8,a+12,c-14,a+17,c-8})A({a,q+8,a+8,q,a,q+4,a+4,q,a,q+12,a+12,q})
end
local aT,cV=404,88
local aJ
local function b_(w)local z=aB.rooms(w)local aF=0
for Q,m in ipairs(z)do aF=u(aF,#m)end
local bp=b.Market.hasYard(w)local aC=C(90,G(330/aF))local aD=C(76,G((aT-cV-(bp and 62 or 52))/#z))local aS=240-G(aF*aC/2)
return z,aF,aC,aD,aS,bp
end
local function fS(...)return(h.F[4065]or h.cold(4065,function()return b,G,V,aM,C,A,av,aY,W end))(...)end
local function cw(...)return(h.F[4066]or h.cold(4066,function()return aT,aA,aB,ao,b,G,fI,b_,aM,C,A,fS,aY,W,f8 end))(...)end
local function ae(w,k)local q={k,w.cond,b.year,w.tp or 0,w.tenant and 1 or 0}
for Q,m in ipairs(aB.rooms(w))do q[#q+1]=table.concat(m,',')end
for Q,aE in ipairs(aB.UP)do q[#q+1]=w.up and w.up[aE[1]]and'1'or'0'end
return table.concat(q,';')end
function U.facade(...)return(h.F[4067]or h.cold(4067,function()return b,G,u,C end))(...)end
local function bm(a,d,bs)
b.cut(a,d,36,36);b.box(a,d,36,36);b.box(a+1,d+1,34,34);b.ink(a+9,d+16,18,4);b.ink(a+16,d+9,4,18)b.hit(a,d,36,36,bs,'+')end
function U.screen(w,k)local z,aF,aC,aD,aS,bp=b_(w)local g,q=b.person,v.Cities()[k]if U.h~=w then U.h,U.f,U.c,U.up,U.pick,U.add=w,1,1,nil,false,nil end
U.f=_(U.f,1,#z);U.c=_(U.c,1,#z[U.f])b.header(b.Market.homeName(w),v.title(q)..i(false,' · condition ')..w.cond..i(false,'/10 · rooms ')..aB.total(w)..(bp and i(false,' of 12')or''))local e=ae(w,k)
if not aJ or aJ.k~=e then aJ={k=e,out=cw(w,k)}end
local dh=b.oy
b.oy=0
ao.show(aJ.out)for m,bu in ipairs(z)do for f in ipairs(bu)do
local a,d=aS+(f-1)*aC,aT-m*aD
if not U.up and not U.add and m==U.f and f==U.c then for p=3,5 do b.box(a+p,d+p,aC-2*p,aD-2*p)end end
b.hit(a,d,aC,aD,function()U.f,U.c,U.up,U.add,U.pick=m,f,nil,nil,false end,'room '..m..':'..f)end end
if bp then for m=1,#z+1 do if aB.canAdd(w,m)then
local n=z[m]and#z[m]or 0
local a,d=aS+n*aC+(m==1 and 8 or G(aC/2)-18),aT-m*aD+G(aD/2)-18
if m==#z+1 then a,d=aS-46>4 and aS-46 or 6,u(88,aT-#z*aD-38)elseif m==1 then a=C(438,a)end
bm(a,d,function()U.add,U.up,U.pick=m,nil,false end)end end end
b.oy=dh
if U.pick then
local B=0
for Q,N in ipairs(aB.ROOMS)do if bp or not N[7]then
B=B+1
local a,d=8+(B-1)%2*234,412+G((B-1)/2)*39
b.btn(a,d,230,37,K(N[2])..' · $'..N[3],function()if aB.setRoom(w,U.f,U.c,N[1])then U.pick=false end end)end end
b.bottom(b.go('estate'));return
end
local n=0
for Q,aE in ipairs(aB.UP)do
if bp or aE[1]~='garden'then
local a,d=8+n%4*117,412+G(n/4)*40
local fE=w.up and w.up[aE[1]]local cE=({stove=i(false,'Heat'),garden=i(false,'Garden'),furn=i(false,'Furniture'),power=i(false,'Light'),pipes=i(false,'Water')})[aE[1]]b.box(a,d,113,37);if U.up==aE[1]then b.box(a+1,d+1,111,35);b.box(a+2,d+2,109,33)end
b.text(a+4,d+8,cE..(fE and' ●'or' $'..aE[3]),105,17,true)b.hit(a,d,113,37,function()U.up,U.add=aE[1],nil end,cE)n=n+1
end
end
local d=n>4 and 498 or 460
if U.add and aB.canAdd(w,U.add)then
local f=aB.addCost(k,U.add)b.bold(16,d,U.add==#z+1 and i(false,'A new floor')or U.add==1 and i(false,'An extension at the side')or i(false,'A room on floor ')..U.add,448,21)
b.wrap(i(false,'The house grows by a room, up to 12. You decide later what it will be.'),d+27,444,21,2)b.btn(8,d+76,464,56,i(false,'Build the room · ')..b.dollars(f),function()
local m=U.add
if aB.addRoom(w,k,m)then U.f,U.c,U.add=m,#w.r[m],nil end
end)elseif U.up then
local aE
for Q,s in ipairs(aB.UP)do if s[1]==U.up then aE=s end end
b.bold(16,d,aB.upName(aE,k),448,21)b.wrap(b.upper(K(aE[4]))..(aE[5]and b.year<aE[5]and i(false,'. Available from ')..aE[5]..i(false,'')or'')..'.',d+27,444,21,2)
if w.up and w.up[aE[1]]then b.text(16,d+90,i(false,'Already there.'),448,19)else b.btn(8,d+76,464,56,i(false,'Install · $')..aE[3],function()aB.buildKey(aE[1])end)end
else
local ay=z[U.f][U.c]local N
for Q,s in ipairs(aB.ROOMS)do if s[1]==ay then N=s end end
b.bold(16,d,aB.roomName(ay)..(#z>1 and i(false,' · floor ')..U.f or''),448,21)b.wrap(N and b.upper(K(N[4]))..'.'or i(false,'Bare walls and a bucket of paint. Decide what it will be.'),d+27,444,21,2)
local dW=ay=='work'and not w.tenant and w==aG.ownedHome[k]b.btn(8,d+76,dW and 228 or 464,56,N and i(false,'Change purpose')or i(false,'What will it be?'),function()U.pick=true end)if dW then b.btn(244,d+76,228,56,i(false,'An evening · 3 h'),aB.evening)end
local d1=aB.roomIncome(w,q)b.text(16,d+142,d1>0 and i(false,'Rooms let bring in $')..d1..i(false,' a week.')or bp and i(false,'The + sign on the picture adds a room.')or i(false,'A flat cannot grow: there are neighbours.'),448,17)
end
b.bottom(b.go('estate'))end
U.pen={frame=V,solid=W,shade=aY,rows=aw,ball=aI,ring=av,person=au,window=co,plus=bm,DRAW=aA}U.layout,U.build,U.BASE=b_,cw,aT
function U.forget()aJ=nil end
h.reg('house',{reset=function()aJ=nil;U.h=nil end})
end
do
local b=h.V
local U,aj,aU,ao=b.House,b.Biz,b.Works,b.Iso
if not(U and aj and aU)then return end
local G,C,u,O,_=h.math.fl,h.math.min,h.math.max,h.math.round,h.math.clamp
local aQ=math.ceil
local i=b.L
local v,ad=b.World,b.Town
local function K(x)return i(x[1],x[2])end
local j={f=1,c=1}b.Plant=j
local a6=U.pen
local V,W,aY,aw,aI,av,au,co,bm=a6.frame,a6.solid,a6.shade,a6.rows,a6.ball,a6.ring,a6.person,a6.window,a6.plus
local A,aM=ao.path,ao.mark
local dK,dC=6,4
local dH={2,12,6,12,12,[9]=12}function j.limit(m)return dH[m.fmt]or 0 end
function j.has(m)return m~=nil and not m.illegal and dH[m.fmt]~=nil end
local eE={{'store',{false,'Storeroom'},{false,'supplies -5%'},{false,'supplies cost 5% less, up to two count'},0.10},
{'office',{false,'Office'},{false,'keeps order'},{false,'two more workshops or six more departments run without losses, up to two count'},0.12},{'canteen',{false,'Canteen'},{false,'work +6%, calm'},{false,'people work 6% better, a third fewer accidents and strikes'},0.10},
{'fix',{false,'Repair shop'},{false,'half the wear'},{false,'equipment wears out half as fast'},0.12},{'power',{false,'Engine house'},{false,'own power'},{false,'the plant runs on when the town has no power'},0.16},
{'lab',{false,'Drawing office'},{false,'price +$1'},{false,'goods sell for $1 more, up to two count'},0.18},{'dock',{false,'Loading bay'},{false,'delivery -50%'},{false,'delivery at half price, 5% more buyers'},0.12},
{'show',{false,'Show window'},{false,'buyers +8%'},{false,'8% more buyers, up to two count'},0.10},}local eJ,eU={'store','office','canteen','fix','power','lab','dock'},{'store','office','canteen','show','dock'}
local cr={{'bread',{false,'Bread and grocery'},'loaf',0.10,0,1.15,1},{'meat',{false,'Meat and fish'},'sausage',0.14,1,1.05,1},{'fruit',{false,'Fruit and greens'},'apple',0.08,0,1.05,1},{'wear',{false,'Clothes'},'coat',0.16,2,0.9,1},
{'shoes',{false,'Shoes and bags'},'boot',0.16,2,0.85,1},{'ware',{false,'Household goods'},'pot',0.12,1,0.95,1},{'toys',{false,'Toys and books'},'ball',0.12,1,0.85,2},{'beauty',{false,'Perfume and haberdashery'},'bottle',0.16,3,0.75,2},
{'furn',{false,'Furniture'},'chair',0.22,4,0.65,2},{'tech',{false,'Radio and appliances'},'radio',0.28,5,0.7,2,1925},{'jewel',{false,'Watches and gold'},'watch',0.34,7,0.5,3},{'cafe',{false,'Cafe'},'cup',0.14,1,1,1},
}local eL={{'pot','radiator','tool'},{'roll','coat','boot'},{'crate','chair','roll'},{'loaf','can','bottle'},{'battery','radio','wheel'}}local af,bE={},{}for Q,N in ipairs(cr)do af[N[1]]=N end
for Q,N in ipairs(eE)do bE[N[1]]=N end
local bW={a=1,b=2,c=3}
local eH={{1,1,0,1,1,0.04,0},{1,1.4,0,1,1.5,0.30,1870},{1,0.9,3,1,1,0.38,1860},{0.5,1.6,0,1,2,0.85,1955},}local eW={{1,1,0,1,1,0.04,0},{1,1,1,1.05,1,0.22,1880},{0.5,1.15,0,1.2,1.3,0.45,1950}}local dD={{{false,'Forge and anvil'},{false,'Lathes'},{false,'Precision machines'},{false,'Stamping line'}},
{{false,'Hand looms'},{false,'Power looms'},{false,'Jacquard looms'},{false,'Automatic line'}},{{false,'Benches and saws'},{false,'Frame saw'},{false,'Joinery machines'},{false,'Cutting line'}},
{{false,'Ovens and vats'},{false,'Steam boilers'},{false,'Copper vats'},{false,'Bottling line'}},{{false,'Assembly tables'},{false,'Winding machines'},{false,'Precision benches'},{false,'Assembly line'}},
}local e_={{false,'Counter'},{false,'Glass cases and a till'},{false,'Self-service'}}function j.gears(m)return aj.retail(m)and eW or eH end
function j.gearName(m,n)return K((aj.retail(m)and e_ or dD[m.prof or 1]or dD[1])[n])end
local function bf(y)local e,c=y:match('^(%a+)(%d*)$');return e,tonumber(c)or 1 end
j.split=bf
function j.works(e)return bW[e]~=nil or af[e]~=nil end
function j.name(m,e)if e=='empty'then return i(false,'Empty space')end
if bW[e]then local r=aj.branchDef(m.prof or 1);return(b.ru and r[6]or r[7])[bW[e]]end
return K((af[e]or bE[e])[2])end
local e2={'ware','wear','furn','bread','tech'}local function bN(m)return aj.FORMATS[m.fmt][4]end
function j.rooms(...)return(h.F[4068]or h.cold(4068,function()return aj,cr,j,e2,b,_ end))(...)end
function j.total(m)local n=0;for Q,z in ipairs(j.rooms(m))do n=n+#z end;return n end
function j.sync(m)local n=0
for Q,z in ipairs(m.r)do for Q,y in ipairs(z)do if j.works(bf(y))then n=n+1 end end end
m.level=u(1,n);m.st=nil
end
function j.stats(...)return(h.F[4069]or h.cold(4069,function()return aj,af,j,b,v,aQ,u,C,O,bf end))(...)end
function j.line(m)local ac,el={},{}for Q,bu in ipairs(j.rooms(m))do for Q,s in ipairs(bu)do local e=bf(s);if j.works(e)and not el[e]then el[e]=true;ac[#ac+1]=j.name(m,e)end end end
return table.concat(ac,', ')end
local function bB(m)return b.person.cash+u(0,m.cash)end
local function eq(m,n,bs)if bB(m)<n then b.err=i(false,'You need ')..b.dollars(n)..i(false,' in the cash box and wallet together.');return false end
return h.tx(function()aj.payFrom(m,n);bs();j.sync(m);return true end)end
local function az(m,e)if bW[e]then return 0.10+0.05*bW[e]end
return af[e]and af[e][4]or bE[e][5]end
function j.roomCost(m,e)return u(6,O(bN(m)*az(m,e)))end
function j.gearCost(m,c)return u(5,O(bN(m)*j.gears(m)[c][6]))end
function j.setRoom(...)return(h.F[4070]or h.cold(4070,function()return bE,af,i,j,b,eq,bf end))(...)end
function j.setGear(...)return(h.F[4071]or h.cold(4071,function()return i,j,b,C,eq,bf end))(...)end
function j.canAdd(m,o)local z=j.rooms(m)if j.total(m)>=j.limit(m)or m.b then return false end
if o==#z+1 then return o<=dC and j.limit(m)>2 end
return z[o]~=nil and#z[o]<(o==1 and dK or#z[o-1])end
function j.job(m,o)local n=j.total(m)local f=O(bN(m)*0.36*(1+0.12*(n-1))*(o>1 and 1.15 or 1))local r=m.b
if r then return{cid=m.cid,i=2000+m.id,a='sec',fid=m.id,fl=r.fl,mw=u(1,aQ(r.mw)),mat=0}end
return{cid=m.cid,i=2000+m.id,a='sec',fid=m.id,fl=o,mw=u(3,O(f*0.5/aU.wage(m.cid))),mat=O(f*0.3)}end
function j.begin(...)return(h.F[4072]or h.cold(4072,function()return h,aj,i,j,K,b,aU,aQ,bB end))(...)end
local function eh(m,o,gb)local z=j.rooms(m)if o>1 and(not z[o-1]or#(z[o]or{})>=#z[o-1])then o=1 end
z[o]=z[o]or{}
z[o][#z[o]+1]=gb
j.sync(m)end
function j.grow(...)return(h.F[4073]or h.cold(4073,function()return aj,cr,dC,j,dK,eh,bf end))(...)end
function j.shrink(m)local z=j.rooms(m)if j.total(m)<2 then return end
local b5=z[#z]local e=bf(b5[#b5])if j.works(e)and j.stats(m).n<=1 then return end
table.remove(b5);if#b5==0 then z[#z]=nil end
j.sync(m)end
local function bg(Q,aa)for Q,m in ipairs(aj.firms)do
if m.b and m.cond>0 and aU.tick(m.cid,m.b,aa)then
eh(m,m.b.fl,'empty');m.b=nil
m.lastEvent=i(false,'The extension is ready. Decide what it will be.')b.log(i(false,'Building'),m.name..i(false,': the extension is ready.'))if aa and not aa.stopReason then aa.stopReason=m.name..i(false,': the extension is ready.')end
end
end
end
local al={}function al.loaf(a,d)A({a,d,a,d-4,a+2,d-7,a+8,d-7,a+10,d-4,a+10,d,a,d});A({a+3,d-6,a+4,d-3});A({a+6,d-6,a+7,d-3})end
function al.sausage(a,d)for e=0,1 do W(a+1+e*5,d-9,3,8)end;A({a,d-11,a+10,d-11})end
function al.apple(a,d)aI(a+4,d-3,3);A({a+4,d-6,a+6,d-9})end
function al.coat(a,d)A({a+3,d-10,a+7,d-10,a+10,d-6,a+8,d-5,a+8,d,a+2,d,a+2,d-5,a,d-6,a+3,d-10});A({a+5,d-10,a+5,d})end
function al.boot(a,d)W(a+1,d-9,4,7);W(a+1,d-3,9,3)end
function al.pot(a,d)W(a+1,d-6,8,6);A({a-1,d-5,a+11,d-5});A({a+1,d-8,a+8,d-8,a+5,d-8,a+5,d-10})end
function al.ball(a,d)av(a+5,d-5,4);A({a+1,d-5,a+9,d-5})end
function al.bottle(a,d)for e=0,1 do V(a+e*6,d-6,4,6);A({a+2+e*6,d-6,a+2+e*6,d-10})end end
function al.chair(a,d)A({a+1,d,a+1,d-10,a+2,d-10,a+2,d-5,a+8,d-5,a+8,d,a+7,d,a+7,d-4,a+2,d-4,a+2,d})end
function al.radio(a,d)V(a,d-8,11,8);av(a+4,d-4,2);A({a+8,d-6,a+8,d-2})end
function al.watch(a,d)av(a+5,d-5,5);A({a+5,d-8,a+5,d-5,a+7,d-4})end
function al.cup(a,d)V(a+1,d-5,6,5);A({a+7,d-4,a+9,d-4,a+9,d-1,a+7,d-1});A({a+3,d-7,a+4,d-10})end
function al.radiator(a,d)for e=0,3 do A({a+e*3,d,a+e*3,d-9,a+e*3+1,d-9,a+e*3+1,d})end;A({a,d-8,a+10,d-8});A({a,d-2,a+10,d-2})end
function al.tool(a,d)W(a,d-10,9,4);W(a+3,d-6,2,6)end
function al.roll(a,d)av(a+3,d-4,4);A({a+3,d-8,a+10,d-8,a+10,d,a+3,d})end
function al.crate(a,d)V(a,d-9,10,9);A({a,d-9,a+10,d});A({a,d,a+10,d-9})end
function al.can(a,d)for e=0,1 do V(a+e*6,d-8,5,8);W(a+e*6,d-6,5,3)end end
function al.battery(a,d)V(a,d-7,10,7);W(a+1,d-9,3,2);W(a+7,d-9,3,2);A({a,d-4,a+10,d-4})end
function al.wheel(a,d)av(a+5,d-5,5);aI(a+5,d-5,1)end
local function fX(a,l,d,bz,n,fZ)local a9=14
n=C(n or 9,G((l-6)/a9))local o=a+l-n*a9
for e=0,n-1 do if(e+(fZ or 1))%4~=0 then al[bz](o+e*a9,d-1)end end
A({o-2,d,a+l-2,d});A({o-2,d+1,a+l-2,d+1})
end
local E={}E[1]={function(a,l,q,c)A({a+6,c-28,a+10,q,a+18,q,a+22,c-28,a+6,c-28});V(a+4,c-14,20,14);aw(a+5,c-13,18,12,4)A({a+8,c-14,a+11,c-21,a+13,c-16,a+16,c-23,a+20,c-14})local p=a+C(l-18,44);W(p-2,c-14,16,3);W(p+2,c-11,7,5);W(p-1,c-6,13,6);au(p-10,c)
end,function(a,l,q,c)local r=C(l-18,40)V(a+3,c-34,r,34);for e=1,G(r/5)-1 do A({a+3+e*5,c-32,a+3+e*5,c-13})end
W(a+1,c-35,r+4,3);W(a+1,c-14,r+4,4);aY(a+4,c-24,r-2,10,2);au(a+r+11,c-1,true)end,function(a,l,q,c)local r=C(l-14,44)
W(a+2,c-16,r,3);A({a+5,c-13,a+5,c,a+8,c-13});A({a+r-2,c-13,a+r-2,c,a+r-5,c-13})V(a-1+6,c-21,r-2,4);A({a+22,c-21,a+32,c-33,a+37,c-30,a+28,c-21,a+26,c-23});au(a+r+7,c)end,function(a,l,q,c)A({a+2,c,a+2,c-22,a+6,c-29,a+15,c-32,a+24,c-29,a+28,c-22,a+28,c,a+2,c});A({a+9,c-6,a+9,c-15,a+15,c-19,a+21,c-15,a+21,c-6,a+9,c-6});aY(a+10,c-14,10,7,2)
A({a+13,c-32,a+13,q});A({a+17,c-32,a+17,q})if l>56 then local p=a+l-20;A({p,c,p-2,c-8,p,c-17,p+14,c-17,p+16,c-8,p+14,c,p,c});A({p-1,c-5,p+15,c-5});A({p-1,c-12,p+15,c-12})end
au(a+35,c)end,function(a,l,q,c)local r=C(l-6,54)W(a+3,c-15,r,3);A({a+6,c-12,a+6,c});A({a+r,c-12,a+r,c})
for e=0,2 do av(a+22+e*5,c-20,4)end
A({a+r-6,c-15,a+r-6,c-28,a+r-14,c-32,a+r-18,c-26,a+r-11,c-26,a+r-14,c-32});au(a+12,c-1,true)end,}E[2]=function(a,l,q,c,r)local p=a+C(l-12,46)W(a+2,q+5,l-6,2);av(a+14,q+6,6);av(a+14,c-20,6)A({a+8,q+6,a+8,c-20});A({a+20,q+6,a+20,c-20})
W(a+5,c-13,40,4);W(a+7,c-9,5,9);W(a+37,c-9,5,9)V(a+8,c-26,13,13)if r==2 then for e=0,4 do A({a+24+e*4,c-13,a+24+e*4,c-25})end;A({a+22,c-25,a+42,c-25})elseif r==3 then av(a+32,c-15,8);for e=0,5 do local o=e*1.05;A({a+32+8*math.cos(o),c-15+8*math.sin(o),a+32+10*math.cos(o+0.3),c-15+10*math.sin(o+0.3)})end
elseif r==4 then A({a+24,c-13,a+24,c-25,a+28,c-30,a+38,c-30,a+42,c-25,a+42,c-13});av(a+33,c-21,3);A({a+33,c-30,a+33,c-36,a+37,c-36})else W(a+21,c-21,12,2);V(a+33,c-24,8,11)end
if l>58 then au(a+l-9,c)end
end
E[3]=function(a,l,q,c,r)
local f=a+10
W(f-3,c-38,6,34);W(f-7,c-4,26,4);V(f+3,c-37,15,10);W(f+9,c-27,3,7);W(f+2,c-15,18,3);av(f+22,c-32,4)if r==2 then aw(f+4,c-36,13,8,2)elseif r==4 then av(f+11,c-18,5)else W(f+7,c-19,8,4)end
if l>50 then au(f+32,c-1,true)end
if l>70 then V(a+l-14,c-22,12,22);A({a+l-14,c-15,a+l-2,c-15});A({a+l-14,c-8,a+l-2,c-8})end
end
E[4]=function(a,l,q,c,r,bz)W(a+2,c-14,l-5,2);W(a+2,c-7,l-5,2)for e=0,G((l-8)/9)-1 do av(a+7+e*9,c-9,2)end
A({a+6,c-5,a+6,c});A({a+l-8,c-5,a+l-8,c})
for e=0,G((l-26)/17)do al[bz](a+4+e*17,c-15)end
local p=a+l-12
V(p-4,q+6,12,8);A({p+2,q+14,p+2,q+22,p-5,c-26,p-8,c-22,p-5,c-26,p-1,c-23})end
local R={}R[1]=function(a,l,q,c,bz)local r=C(l-6,46)au(a+r-8,c-10);V(a+7,c-23,9,3);A({a+12,c-20,a+12,c-17})
W(a+3,c-17,r,2);aw(a+4,c-14,r-2,14,5);V(a+4,c-15,r-2,15)end
R[2]=function(a,l,q,c,bz)local r=C(l-5,62)au(a+r-5,c-10);V(a+r-22,c-25,10,8);A({a+r-22,c-25,a+r-19,c-29,a+r-12,c-29,a+r-12,c-25})V(a+3,c-17,r,17);A({a+3,c-4,a+3+r,c-4})
for e=0,G((r-6)/15)-1 do al[bz](a+7+e*15,c-5)end
end
R[3]=function(a,l,q,c,bz)local r=l-22
for B=0,1 do for e=0,G(r/14)-1 do al[bz](a+5+e*14,c-4-B*15)end;A({a+3,c-3-B*15,a+3+r,c-3-B*15})end
A({a+2,c,a+2,c-32,a+4+r,c-32,a+4+r,c})au(a+l-7,c);A({a+l-17,c-11,a+l-15,c-4,a+l-11,c-4,a+l-10,c-11,a+l-17,c-11})
end
local M={}function M.store(a,l,q,c,y)for B=0,2 do for e=0,G((l-6)/13)-1 do if(e*2+B+y)%5~=0 and not(B==2 and e%2==1)then V(a+3+e*13,c-12-B*13,12,12);A({a+3+e*13,c-7-B*13,a+15+e*13,c-7-B*13})end end end
end
M.office=a6.DRAW.office
function M.canteen(a,l,q,c,y)
for e=0,l>60 and 1 or 0 do local p=a+6+e*34;au(p,c-1,true);W(p+9,c-13,14,2);A({p+16,c-11,p+16,c});al.cup(p+11,c-14)end
A({a+l-12,c-20,a+l-3,c-20});co(a+G(l/2)-8,q+6,16,14)end
function M.fix(a,l,q,c,y)a6.DRAW.work(a,l,q,c,y);if l>58 then au(a+l-7,c)end
end
function M.power(a,l,q,c,y)local f=a+18
av(f,c-18,15);av(f,c-18,12);aI(f,c-18,2)for e=0,2 do local o=e*1.05;A({f-12*math.cos(o),c-18-12*math.sin(o),f+12*math.cos(o),c-18+12*math.sin(o)})end
A({f,c-18,a+l-22,c-16});V(a+l-24,c-23,20,14);W(a+l-26,c-9,24,9);A({a+l-8,c-23,a+l-8,q});A({a+l-12,c-23,a+l-12,q})
end
function M.lab(a,l,q,c,y)for e=0,l>62 and 1 or 0 do local p=a+4+e*36;A({p+12,c,p+17,c-14,p+22,c});A({p+8,c-12,p+24,c-32,p+28,c-28,p+12,c-8,p+8,c-12});A({p+14,c-16,p+22,c-26,p+23,c-21});au(p+3,c)end
end
function M.dock(a,l,q,c,y)V(a+l-34,c-40,32,40);aw(a+l-33,c-39,30,13,4)
al.crate(a+l-29,c-1);al.crate(a+l-17,c-1);al.crate(a+l-23,c-11);au(a+l-44,c)if l>62 then al.crate(a+4,c-1);al.crate(a+4,c-11)end
end
function M.show(a,l,q,c,y)V(a+3,q+8,l-8,c-q-16);A({a+8,q+30,a+22,q+12});A({a+13,q+32,a+27,q+14})
al.coat(a+14,c-12);aI(a+19,c-25,2);A({a+19,c-12,a+19,c-9});al.chair(a+l-26,c-9);A({a+3,c-9,a+l-5,c-9})A({a+l-12,q+8,a+l-12,q+14,a+l-16,q+18,a+l-8,q+18,a+l-12,q+14})end
M.empty=a6.DRAW.empty
local aT,cV=404,88
local aJ
local function b_(m)
local z=j.rooms(m)local aF=0
for Q,bu in ipairs(z)do aF=u(aF,#bu)end
local aC=C(90,G(336/aF))local aD=C(76,G((aT-cV-54)/#z))return z,aF,aC,aD,240-G(aF*aC/2)end
local function b5(...)return(h.F[4074]or h.cold(4074,function()return G,V,aM,u,C,A,av,O,W end))(...)end
local function cw(...)return(h.F[4075]or h.cold(4075,function()return aT,aj,af,ao,eL,bW,E,M,R,aI,G,V,b_,aM,A,aw,fX,W,bf,b5 end))(...)end
local function ae(m)local q={m.id,m.cond<5 and 1 or 0,m.conserved and 1 or 0,b.year,m.b and m.b.fl or 0}for Q,bu in ipairs(j.rooms(m))do q[#q+1]=table.concat(bu,',')end
return table.concat(q,';')end
function j.open(m)j.h=nil;for n,s in ipairs(aj.firms)do if s==m then aj.selIdx=n end end;b.err=nil;b.screen='plant'end
local function em()local m=aj.firms[aj.selIdx];return j.has(m)and m or nil end
local function dl()local m=em()
if not m then b.screen='business';return end
local z,aF,aC,aD,aS=b_(m)if j.h~=m.id then j.h,j.f,j.c,j.add=m.id,1,1,nil end
j.f=_(j.f,1,#z);j.c=_(j.c,1,#z[j.f])local dm=aj.retail(m)b.header(m.name,v.title(v.Cities()[m.cid])..i(false,' · rooms ')..j.total(m)..i(false,' of ')..j.limit(m)..i(false,' · equipment ')..m.cond..'/10')
local e=ae(m)if not aJ or aJ.k~=e then aJ={k=e,out=cw(m)}end
local dh=b.oy
b.oy=0
ao.show(aJ.out)if dm then b.bold(aS+G(#z[#z]*aC/2)-73,aT-#z*aD-29,m.fmt==9 and i(false,'STORE')or i(false,'SHOP'),146,15,true)end
for o,bu in ipairs(z)do for f in ipairs(bu)do
local a,d=aS+(f-1)*aC,aT-o*aD
if not j.add and o==j.f and f==j.c then for p=3,5 do b.box(a+p,d+p,aC-2*p,aD-2*p)end end
b.hit(a,d,aC,aD,function()j.f,j.c,j.add=o,f,nil end,'section '..o..':'..f)end end
if m.cond>0 then for o=1,#z+1 do if j.canAdd(m,o)then
local n=z[o]and#z[o]or 0
local a,d=aS+n*aC+(o==1 and 8 or G(aC/2)-18),aT-o*aD+G(aD/2)-18
if o==#z+1 then a,d=aS-46>4 and aS-46 or 6,u(88,aT-#z*aD-38)elseif o==1 then a=C(438,a)end
bm(a,d,function()j.add=o end)end end end
b.oy=dh
local d=412
local y=j.stats(m)local ay,c=bf(z[j.f][j.c])
if j.add and j.canAdd(m,j.add)then
local am=j.job(m,j.add)b.bold(16,d,j.add==#z+1 and i(false,'A new floor')or j.add==1 and i(false,'An extension at the side')or i(false,'An extension on floor ')..j.add,448,21)b.wrap(i(false,'Contractors or your own workers build it. You decide what goes in when it is done.'),d+28,444,21,2)
b.btn(8,d+80,464,54,i(false,'Choose builders · about ')..b.dollars(aU.usual(m.cid,am)),function()aU.tender(am)end)else
b.bold(16,d,j.name(m,ay)..(#z>1 and i(false,' · floor ')..j.f or''),448,21)local ds
if j.works(ay)then
local p,N=j.gears(m)[c],aj.FORMATS[m.fmt]ds=j.gearName(m,c)..i(false,'. Places: ')..u(1,aQ(N[5]*p[1]))..i(false,', output up to ')..O(N[5]*N[6]*p[2])..i(false,' a week.')..(af[ay]and(v.Cities()[m.cid].class or 1)<af[ay][7]and i(false,' The town is small, few buy.')or'')
else ds=bE[ay]and b.upper(K(bE[ay][4]))..'.'or i(false,'Bare walls and an echo. Decide what it will be.')end
b.wrap(ds,d+28,444,21,2)local ex=j.works(ay)b.btn(8,d+80,ex and 228 or 464,54,ay=='empty'and i(false,'What will it be?')or i(false,'Purpose'),function()j.mode='room';b.screen='plant_pick'end)
if ex then b.btn(244,d+80,228,54,i(false,'Equipment'),function()j.mode='gear';b.screen='plant_pick'end)end
end
if m.b then
local es=m.b.st or m.b.cw and m.b.cw.n<1
b.text(16,d+146,es and i(false,'The building has stopped.')or i(false,'Being built. Weeks left: ')..m.b.w..(m.b.ct and m.b.ct.r>0 and i(false,', still to pay ')..b.dollars(m.b.ct.r)or'')..'.',448,18)
if es then b.btn(268,d+138,204,42,i(false,'Find people'),function()aU.tender(j.job(m,m.b.fl))end)end
else b.text(16,d+146,i(false,'Places for workers ')..y.slots..i(false,', price bonus $')..y.val..'.',448,18)end
local fN=(m.hasManager and({2,3,12})[m.mgrTier]or 1)+y.order
b.wrap(y.teams>fN and i(false,'Too much for one: a third of the income is lost. Get a manager or an office.')or dm and i(false,'Different departments sell more than equal ones.')or i(false,'Different goods raise the price; the town buys less of the same.'),d+172,444,20,2)
b.btn(8,d+218,228,52,i(false,'To a trade fair'),function()if b.Trip then b.Trip.owner(m)end end)if dm then b.btn(244,d+218,228,52,i(false,'Cash and staff'),function()b.open('business',1)end)else b.btn(244,d+218,228,52,i(false,'Land around'),function()ad.showFirm(m)end)end
b.bottom(function()b.open('business',1)end)end
local function b1(...)return(h.F[4076]or h.cold(4076,function()return bE,aj,cr,eJ,i,j,eU,K,b,v,G,bB,O,em,bf end))(...)end
function j.forget()aJ=nil end
h.reg('plant',{reset=function()aJ=nil;j.h=nil end,
week_end=bg,extra=function()local ac={}for Q,m in ipairs(aj.firms)do if m.r then ac[m.id]={r=m.r,b=m.b,x=m.ext,d=m.deal}end end
return{f=ac}end,setExtra=function(a)for Q,m in ipairs(aj.firms)do local o=a.f and a.f[m.id];if o then m.r,m.b,m.ext,m.deal=o.r,o.b,o.x,o.d;j.sync(m)end end
end,screens={plant=dl,plant_pick=b1},})
end
do
local b=h.V
local ao=b.Iso
local G,C,u,O,bx=h.math.fl,h.math.min,h.math.max,h.math.round,h.math.abs
local i=b.L
local A,aM=ao.path,ao.mark
local ar={}b.Pen=ar
local b2,cx,cm=math.sin,math.cos,math.pi
local cz,cl={},{}
function ar.show(ae,aS,dv,bD,bo,bs,b6)local ac=cz[ae]if not ac then
b6=b6 or{0.5,0.5,0,0}ao.begin(aS,dv,bD,bo,b6[1],b6[2],b6[3],b6[4]);ao.at(0,0)local fL=ao.lod;ao.lod=0
bs()ao.lod=fL
b.pause(4)ac=ao.tidy(14);ao.out={}cz[ae]=ac;cl[#cl+1]=ae
if#cl>4 then cz[table.remove(cl,1)]=nil end
end
if b.dry then return end
ao.show(ac)end
function ar.forget()cz,cl={},{}end
local function dR(a,d,l,w)A({a,d,a+l,d,a+l,d+w,a,d+w,a,d});aM({a,d,a+l,d,a+l,d+w,a,d+w})end
local function dp(g,f4)
for Q=1,f4 or 2 do
local p,n={},#g
for e=1,n,2 do
local o,r=g[e],g[e+1];local f,N=g[e+2]or g[1],g[e+3]or g[2]local an=#p;p[an+1],p[an+2],p[an+3],p[an+4]=o*0.75+f*0.25,r*0.75+N*0.25,o*0.25+f*0.75,r*0.25+N*0.75
end
g=p
end
return g
end
local function aw(...)return(h.F[4077]or h.cold(4077,function()return G,u,C,A end))(...)end
local function a8(g,ay,ep)if ep then g=dp(g,ep)end
if ay==1 then aw(g,1)elseif ay==3 then aw(g,3,0.45)elseif ay==4 then aw(g,3)end
local p={};for e=1,#g do p[e]=g[e]end;p[#p+1]=g[1];p[#p+1]=g[2]A(p);aM(g)end
local function ee(a,d,o,r,n)local g={};n=n or 14;for e=0,n-1 do local s=e/n*2*cm;g[#g+1]=a+o*cx(s);g[#g+1]=d+(r or o)*b2(s)end;return g end
local function aI(a,d,z,ay,r)a8(ee(a,d,z,r,z>60 and 44 or z>12 and 20 or 12),ay or 1)end
local function d6(bD,bo,bC,bQ,bR,bn,ay)local N=u(1,((bQ-bD)^2+(bR-bo)^2)^0.5);local o,r=(bQ-bD)/N,(bR-bo)/N
a8({bD-o*bC*0.6-r*bC,bo-r*bC*0.6+o*bC,bQ+o*bn*0.6-r*bn,bR+r*bn*0.6+o*bn,bQ+o*bn-0,bR+r*bn,bQ+o*bn*0.6+r*bn,bR+r*bn*0.6-o*bn,bD-o*bC*0.6+r*bC,bo-r*bC*0.6-o*bC},ay)
end
local function f_(a,d,l,w,a9)for o=a9,l+w-1,a9 do A({a+C(o,l),d+u(0,o-l),a+u(0,o-w),d+C(o,w)})end
end
local function fK(a,d,l,w,a9)ao.hatch(a,d,a,d+w,a+l,d+w,a+l,d,a9 or 3)end
ar.box,ar.shape,ar.ball,ar.limb,ar.slope,ar.lines,ar.oval,ar.soft,ar.path,ar.mark=dR,a8,aI,d6,f_,fK,ee,dp,A,aM
function ar.solid(a,d,l,w)a8({a,d,a+l,d,a+l,d+w,a,d+w},1)end
function ar.tree(a,d,y,fy)ao.tree(a+d,d-a,y,fy)end
function ar.man(...)return(h.F[4078]or h.cold(4078,function()return aI,d6,u,C,A,a8 end))(...)end
function ar.house(...)return(h.F[4079]or h.cold(4079,function()return ao,dR,aM,A,a8 end))(...)end
function ar.water(a,d,o,r)for e=-1,1 do A({a-o*0.5+e*5,d+e*r*0.42,a+o*0.4+e*4,d+e*r*0.42})end;a8(dp({a-o,d+2,a-o*0.5,d-r,a+o*0.4,d-r*0.8,a+o,d-2,a+o*0.6,d+r,a-o*0.5,d+r*0.8}),2)end
function ar.wheat(a,d)local g={};for e=-1,1 do local o=a+e*8;for p,x in ipairs({o,d,o,d-15,o-3,d-19,o,d-12,o+3,d-18,o,d-9,o-4,d-14,o,d-7,o,d})do g[#g+1]=x end end;A(g)end
function ar.hill(a,d,l,w)local g={};for e=0,8 do local q=e/8;g[#g+1]=a-l+2*l*q;g[#g+1]=d-w*b2(cm*q)end;for e=5,7 do local q=e/8;local o,r=a-l+2*l*q,d-w*b2(cm*q);A({o,r+2,o+4,r+w*0.55});A({o-5,r+1,o,r+w*0.6})end;A(g);aM(g)end
function ar.lamp(a,c,w)a8({a-7,c-w,a+7,c-w,a+5,c-w+14,a-5,c-w+14},2);a8({a-9,c-w,a,c-w-7,a+9,c-w},1)for e=0,6 do local o=cm*(0.1+e*0.8/6);A({a+cx(o)*14,c-w+8+b2(o)*12,a+cx(o)*30,c-w+8+b2(o)*26})end
ar.solid(a-1.5,c-w+14,3,w-14);ar.solid(a-5,c-5,10,5)
end
local e7={{false,'It failed'},{false,'Done, without shine'},{false,'Well done'},{false,'Brilliant!'}}function ar.seal(...)return(h.F[4080]or h.cold(4080,function()return i,ar,b,e7,aI,cx,aM,A,cm,a8,b2 end))(...)end
local aH={over=nil,seen={}}b.Rules=aH
local cs={}aH.PAGE=cs
function aH.add(ae,cE,...)cs[ae]={cE,...}end
local dF={{false,'The aim'},{false,'How to play'},{false,'How it ends'}}function aH.page(ae,d,fe)
local z,r=cs[ae],{}for e=2,#z do r[#r+1]={i(dF[e-1][1],dF[e-1][2]),i(z[e][1],z[e][2])}end
local Q,n=b.flow(r,d,fe or 760,'rules:'..ae)return n
end
function aH.gate(ae)local z=cs[ae]if aH.seen[ae]and aH.over~=ae then return false end
b.header(i(z[1][1],z[1][2]),i(false,'the rules'))
aH.page(ae,84,592)b.btn(8,600,464,70,i(false,'I see'),function()aH.seen[ae]=1;aH.over=nil;b.dirty=true end)return true
end
function aH.mark(ae,a,d,bs)a,d=a or 440,d or 67
b.cut(a,d,30,28);b.box(a,d,30,28);b.bold(a,d+3,'?',30,20,true)
b.hit(a,d,30,28,bs or function()aH.over=ae end,'?')end
h.reg('art',{reset=function()aH.over,aH.seen=nil,{}end,extra=function()return aH.seen end,setExtra=function(a)aH.over,aH.seen=nil,a or{}end,})
end
do
local b=h.V
local P,ag,aq,e9=b.Scene,b.Jobs,b.Transit,b.Week
if not(P and ag and aq)then return end
local G,C,u,O,_=h.math.fl,h.math.min,h.math.max,h.math.round,h.math.clamp
local i=b.L
local v,ak,bV,X=b.World,b.Civic,b.Know,b.Hero
local D=P.dice
local function K(x)return i(x[1],x[2])end
local function F()return b.elapsed or 0 end
local T={cur=nil,next=21,no=0,road=0,work=14,count=0}b.Trip=T
function T.away()local f=T.cur;return f~=nil and v.S(b.hero)==f.c end
function T.hotel(k)local f=T.cur;if b.Runs and b.Runs.cur and b.Runs.cur.at and k==b.Runs.cur.to then return true end;return f~=nil and k~=nil and k==f.c and F()<=f.e+1 end
local function aK()local f=T.cur;return f and u(0,f.e-F())or 0 end
local bU={work={{false,'to another plant'},{false,'They are starting a new shop and need someone who has seen one run.'},5},
study={{false,'on a course'},{false,'They teach new methods, feed you in a canteen and give a mark at the end.'},8},fair={{false,'to a trade fair'},{false,'Pavilions, a band and people with cards. Show the goods and look at what others have.'},4},
audit={{false,'on an inspection'},{false,'The papers there do not add up. Sort it out quietly.'},5},aid={{false,'to help out'},{false,'They are short of hands: many sick and few doctors.'},6},
}T.KIND=bU
local e4={eng={'work','study','fair'},mgr={'work','fair','audit','study'},fin={'audit','study'},med={'aid','study'},edu={'study','fair'},law={'audit'},press={'fair','audit'},gov={'audit','study'},trade={'fair'},work={'work','fair'},trd={'work','study'}}
local cO={{{false,'Take their machine apart'},4,22,3,4,{craft=2},{false,'One part was left over. The machine runs faster.'},{stress=6},{false,'Seven parts were left over. The whole shop put it back by evening.'},'work'},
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
}T.ACT=cO
local eQ={{false,'engineer'},{false,'foreman'},{false,'bookkeeper'},{false,'buyer'},{false,'laboratory assistant'}}local function c5(o,r)local bD,bo=v.xy(v.Cities()[o].cells[1]);local bQ,bR=v.xy(v.Cities()[r].cells[1])
return u(1,math.abs(bD-bQ)+math.abs(bo-bR))end
local function dd(o,r)local aV
for Q,cL in ipairs(aq.listTickets(o,r))do if cL.hours>0 and cL.seats>=0 and(not aV or cL.hours<aV)then aV=cL.hours end end
return _(aV or O(c5(o,r)*0.6),2,30)
end
T.hours=dd
function T.place(...)return(h.F[4081]or h.cold(4081,function()return v,D,c5,C end))(...)end
local function fO()local B,g=ag.current,b.person
if not B or T.cur or F()<T.next or(B.weeksWorked or 0)<3 or(g.illness or 0)>0 or v.S(b.hero)~=B.cid then return false end
if(b.Politics and b.Politics.mayorCid>0)or(B.tier or 1)<2 and D(4)>1 then return false end
local bA=e4[ag.role(B.roleId)[2]]if not bA then return false end
local e=bA[D(#bA)]local k=T.place(B.cid,e)if not k then return false end
T.next=F()+75+D(60)return P.push('trip_offer',{c=k,k=e,m=u(2,O(B.weeklyPay*0.06)),n=bU[e][3]+D(3)})
end
local function c9(...)return(h.F[4082]or h.cold(4082,function()return ag,bU,i,K,aq,T,b,v,G,dd,F end))(...)end
T.go=c9
function T.shift()local f,B,g=T.cur,ag.current,b.person
if not f or F()>f.e then return 0 end
if B and not f.f then B.lastShiftDay=F();B.shiftsDone=(B.shiftsDone or 0)+1 end
if f.d~=F()then f.p=f.p+1;g.energy=u(0,g.energy-14)end
g.cash=g.cash+(f.m or 0)return 1
end
function T.act(...)return(h.F[4083]or h.cold(4083,function()return cO,h,ak,ag,bV,i,eQ,P,K,T,b,e9,D,u,F end))(...)end
function T.grade()local f=T.cur;local p=f.p/f.n;return p<0.6 and 1 or p<1 and 2 or p<1.5 and 3 or 4 end
local function a3(...)return(h.F[4084]or h.cold(4084,function()return X,ag,bV,i,P,T,b,_,C,F,O end))(...)end
function T.back()local f=T.cur
if not f then return false end
return h.tx(function()local k=v.S(b.hero)T.quiet=true
local bL=k==f.h or aq.ride(dd(k or f.c,f.h),'ride',v.Cities()[f.h].cells[1])T.quiet=nil
if not bL then return true end
a3();b.Items.syncHousing()b.screen=P.q[1]and'scene'or'place'return true
end)end
function T.owner(...)return(h.F[4085]or h.cold(4085,function()return h,ag,bU,i,T,b,v,c5,c9,u,O end))(...)end
P.later('trip_offer:must trip_end:must:quiet road_chess road_cards road_child road_stop road_case road_song road_buffet road_talk job_boss job_new job_idea job_feast',105,function()return ag,bU,i,P,K,T,b,D,c9,u,C,F,O end)local cu={'chess','cards','child','stop','case','song','buffet','talk'}function T.met(w)if T.quiet or b.Runs and b.Runs.quiet or w<3 or F()<T.road or D(100)>55 or not b.person.alive then return end
local e=cu[D(#cu)]if e==T.last then e=cu[D(#cu)]end
if P.push('road_'..e,{c=v.S(b.hero)})then T.last=e;T.road=F()+6;b.screen='scene'end
end
local dO={'job_boss','job_new','job_idea','job_feast'}local function bg()if fO()then return end
local B=ag.current
if B and not T.cur and F()>=T.work and(B.weeksWorked or 0)>=2 and D(3)==1 then
local e=dO[D(#dO)]if e~=T.lastw and P.push(e,{f=D(2)==1})then T.lastw=e;T.work=F()+40+D(30)end
end
end
local function bc(Q,aa)local f=T.cur
if not f then return end
local a1=v.S(b.hero)if F()==f.e and a1==f.c and aa and not aa.stopReason then aa.stopReason=i(false,'The business trip is over. Time to go home.')end
if F()>f.e+4 then
T.cur=nil
b.log(i(false,'Business trip'),i(false,'You did not come back in time.'))if a1~=f.h then b.Items.onHexEnter(b.hero)end
end
end
local function dl(...)return(h.F[4086]or h.cold(4086,function()return cO,bU,i,K,T,b,v,G,aK,F end))(...)end
h.reg('trips',{reset=function()T.cur,T.msg,T.next,T.no,T.road,T.work,T.count=nil,nil,21,0,0,14,0 end,week_end=bg,day_step=bc,extra=function()return{c=T.cur,n=T.next,o=T.no,r=T.road,w=T.work,k=T.count}end,
setExtra=function(a)T.msg=nil;T.cur,T.next,T.no,T.road,T.work,T.count=a.c,a.n or F()+21,a.o or 0,a.r or 0,a.w or F()+14,a.k or 0;if T.cur then b.Items.syncHousing()end end,deal_cards=function(as)local f=T.cur
if f then as[#as+1]={i(false,'Business trip, ')..v.title(v.Cities()[f.c])..': '..f.p..'/'..f.n..i(false,', days ')..aK(),b.go('mission')}end
end,screens={mission=dl},})
end
do
local b=h.V
local G,C,u,O,_=h.math.fl,h.math.min,h.math.max,h.math.round,h.math.clamp
local i,ah=b.L,b.roll
local v,ak,bV,X,aG,P,cU=b.World,b.Civic,b.Know,b.Hero,b.Items,b.Scene,b.Story
local D=P.dice
local function K(x)return i(x[1],x[2])end
local J={own={},before={},life={},seen={},ruin=nil}b.Past=J
local aJ,dU
local function F()return b.elapsed or 0 end
local function bd(n)local f=v.Countries()[n];return f and v.title(f)or'?'end
local function db(g,an,m)return g.sex==2 and m or an end
local cY={{false,'over a disputed border'},{false,'over the mines'},{false,'over a strait and its duties'},{false,'after a shot at a parade'},{false,'over the grain lands'}}
local aZ={{false,'Grey fever'},{false,'Port influenza'},{false,'Red rash'},{false,'Winter plague'}}function J.world()local ae=b.seed..':'..b.base..':'..b.nations..':'..(b.totalHex or 0)if aJ and dU==ae then return aJ end
local ac,bw={},v.Countries()local n=#bw
for e=1,4 do
local d=b.base-84+(e-1)*20+ah(e,901,13)if ah(e,902,100)<=(e==4 and 85 or 72)and n>0 then
local o,r=ah(e,903,n),nil
for B=0,n-1 do local a=(o+B+ah(e,904,n))%n+1;if a~=o and(not r or bw[o].adj and bw[o].adj[a])then r=a;if bw[o].adj and bw[o].adj[a]then break end end end
local s=C(b.base-1,d+1+ah(e,905,5))if d<b.base-1 then ac[#ac+1]={k='war',y=d,e=s,a=o,b=r,w=r and(ah(e,906,2)==1 and o or r)or o,why=ah(e,907,#cY)}end
end
end
for e=1,3 do
if ah(e,911,100)<=80 then local d=b.base-76+(e-1)*25+ah(e,912,18);if d<b.base then ac[#ac+1]={k='flu',y=d,e=C(b.base-1,d+ah(e,913,2)-1),nm=ah(e,914,#aZ)}end end
if ah(e,915,100)<=70 then local d=b.base-70+(e-1)*24+ah(e,916,16);if d<b.base then ac[#ac+1]={k='slump',y=d,e=C(b.base-1,d+1+ah(e,917,3))}end end
end
for f=1,n do
for e=1,2 do if ah(f*10+e,921,100)<=45 then local d=b.base-66+(e-1)*32+ah(f*10+e,922,26);if d<b.base then ac[#ac+1]={k='hunger',y=d,e=d,a=f}end end end
end
table.sort(ac,function(a,d)if a.y==d.y then return a.k<d.k end;return a.y<d.y end)aJ,dU=ac,ae
return ac
end
local function f1(s)return s.y==s.e and tostring(s.y)or s.y..'-'..s.e end
function J.eventText(s)if s.k=='war'then
if not s.b then return i(false,'Civil war, ')..bd(s.a)end
return i(false,'War: ')..bd(s.a)..i(false,' against ')..bd(s.b)..', '..K(cY[s.why or 1])..i(false,'. Winner: ')..bd(s.w)elseif s.k=='flu'then return K(aZ[s.nm])..i(false,', an epidemic in every country')
elseif s.k=='slump'then return i(false,'World crisis, the factories stand idle')end
return i(false,'Crop failure and hunger, ')..bd(s.a)end
local function a1(s,f)return s.k=='war'and(s.a==f or s.b==f)or s.k=='hunger'and s.a==f or s.k=='flu'or s.k=='slump'end
function J.recentWar(f,gd)local aV
for Q,be in ipairs({J.world(),J.own})do for Q,s in ipairs(be)do if s.k=='war'and a1(s,f)and b.year-s.e<=gd then aV=s end end end
return aV
end
local dA={war={false,'The front crossed the town twice. Hardly a roof is whole, and half of the people never came back.'},
quake={false,'The earthquake lasted forty seconds. The town hall stood, some walls, and those who were out in the fields.'},fire={false,'The fire went from warehouse to warehouse for three days. Two thirds of the houses burned.'},
flood={false,'The dam broke at night. The water left in a week and took the lower streets and bridges with it.'},}local eF={war={false,'war'},quake={false,'earthquake'},fire={false,'the great fire'},flood={false,'a dam burst'}}
function J.makeRuin(k)local q=v.Cities()[k]local dt=J.recentWar(q.country,9)local e=dt and'war'or({'quake','fire','flood'})[ah(k,931,3)]J.ruin={cid=k,k=e,y=dt and dt.e or b.base-1,n=q.pop}local a1=#J.before+1;while a1>1 and J.before[a1-1][1]>J.ruin.y do a1=a1-1 end
table.insert(J.before,a1,{J.ruin.y,v.title(q)..': '..K(dA[e])})q.basePop=q.basePop or q.pop
q.live=u(60,G(q.pop*0.42));q.children,q.seniors=nil,nil
end
function J.ruinText(k)local z=J.ruin
if not z or z.cid~=k or J.ruinLevel(k)<=0 then return nil end
return K(eF[z.k])..', '..z.y,K(dA[z.k])..i(false,' Before that ')..b.num(z.n)..i(false,' people lived here.')end
function J.ruinLevel(k)for Q,an in ipairs(cU.mods)do if an.cid==k and an.ruin and an.left>0 then return G(100*an.left/an.total)end end
return 0
end
local function fU(q,N)local at=J.ruinLevel(q.id or 0)if at<=0 or q.ghost then return end
for e,c in pairs(q.services)do
local fF=e==1 and at<85 or e==10 or e==4 and at<70 or e==3 and at<55 or e==16 or at<25
ak.setOpen(q,e,fF and u(1,c.open-G(c.open*at/130))or 0)
end
end
local cd={{1,{false,'as a tanner'},1},{2,{false,'in a tailor\'s shop'},1},{3,{false,'as a fitter in a workshop'},1},{4,{false,'as a joiner'},1},{5,{false,'at a potter\'s'},1},{5,{false,'as a glazier'},1},{6,{false,'as a mechanic'},1,1905},{7,{false,'at a jeweller\'s'},1},{7,{false,'at a watchmaker\'s'},1},
{8,{false,'in the fields and the cattle yard'},1},{9,{false,'behind a counter'},1},{9,{false,'as a pedlar'},1},{10,{false,'as a yard keeper and lamplighter'},1},{11,{false,'as a bookkeeper'},2},{12,{false,'as a hospital orderly'},1},{12,{false,'as a paramedic'},3},{13,{false,'as a village teacher'},2},{14,{false,'as a notary\'s clerk'},2},
{15,{false,'at a town paper'},2},{16,{false,'in the town council, papers and stamps'},2},{17,{false,'as a lineman'},1,1910,1},{18,{false,'as a plumber'},1,1900,1},{19,{false,'as a driver'},1,1925,1},{20,{false,'in a canteen kitchen'},1},{20,{false,'in a bakery, from three in the morning'},1},{21,{false,'on a building site'},1},{23,{false,'at a photographer\'s'},1,1895},
{25,{false,'as a pianist at weddings'},1},{26,{false,'on a fishing boat'},1,1800,1},{22,{false,'at a computing centre'},3,1965},}local cP={village={fam=1,only=1,who={false,'farmers'},jobs={{8,{false,'in the fields and the cattle yard'}},{4,{false,'as a carpenter for the neighbours'}}}},
lame={fam=3,unfit=1,child={9,{false,'Fell off a horse. The leg healed in its own way.'}}},face={fam=3,last={2,{false,'A fire in the house. Carried out last, too late for the face.'}}},
lungs={fam=2,unfit=1,jobs={{3,{false,'at the mill, by the furnaces'}},{6,{false,'with the machines in the workshop'}}},last={1,{false,'A cough from the mill smoke. The doctor wrote "change of air" and underlined it twice.'}}},
deaf={unfit=1,jobs={{7,{false,'at a watchmaker\'s'}}},child={6,{false,'A fever took the hearing. The world grew quiet and the fingers grew clever.'}}},debt={fam=1,noDad=1,last={0,{false,'Father died. He left a name, a hat with a hole and a $180 debt.'}}},
prison={stop=3,last={2,{false,'The trial. Two years behind bars counting bricks: there are 4112.'}}},heir={last={0,{false,'A letter from a notary: a distant aunt has left a house. Never heard of the aunt before.'}}},
refugee={last={0,{false,'The border at night, one bundle shared with a neighbour. The neighbour turned back.'}}},orphan={fam=1,orphan=1},soldier={stop=3,last={0,{false,'Discharged. They let you keep the coat and took the boots.'}}},
sailor={fam=2,jobs={{26,{false,'as a deckhand on the Seagull'}},{6,{false,'in the engine room of the Seagull'}}},last={0,{false,'The Seagull was laid up. So was the crew.'}}},
outcast={fam=3,edu=3,who={false,'a factory owner'},jobs={{16,{false,'as honorary secretary of a charity'}},{11,{false,'in father\'s office: signatures, visits, dinners'}}},last={0,{false,'A quarrel with father before guests. The will was changed by dessert.'}}},
artist={fam=1,jobs={{5,{false,'Painted signs and stage sets'},0,1},{5,{false,'Painted cups at a penny a piece'},0,1}},last={1,{false,'A creditor took the best picture for a $12 debt.'}}},
exile={fam=2,edu=3,jobs={{13,{false,'as a teacher of literature'}},{15,{false,'at a newspaper, a column on manners'}}},last={0,{false,'One article, one hearing, one suitcase. Deported.'}}},
farmer={fam=1,who={false,'farmers'},jobs={{8,{false,'on the family land with grandfather'}}},last={1,{false,'Grandfather died. He left a field, a cow and a mortgage.'}}},
}local dE={[1]=1,[2]=1,[3]=1,[4]=1,[5]=1,[6]=1,[8]=1,[10]=1,[17]=1,[18]=1,[19]=1,[20]=1,[21]=1,[26]=1}function J.noDad(bl)return cP[bl]and cP[bl].noDad~=nil end
function J.compose(g,k,bl)local bj,dq,L=bl=='plain',bl=='soldier',cP[bl]or{}
if L.fam then g.familyTier=L.fam end
if L.only then g.edu=L.only elseif L.edu or g.familyTier==3 then g.edu=u(L.edu or 2,g.edu or 1)end
J.before,g.vet,g.noDad={},nil,nil
local ac=J.before
local dc=v.Cities()[g.home]local bw=dc.country
local ab=g.birthY
local fW=ab*13+(g.day or 1)*31+(g.m or 7)*7+g.stats[1]*3+g.stats[4]+(b.hr or 1)%997
local e=0
local function z(n)e=e+1;return ah(fW+e*17,940+e%37,n)end
local function Y(d,fT,fv)ac[#ac+1]={d,i(fT,fv)}end
local l=db(g,'','а')local function c(an,m)return db(g,an,m)end
local dX=g.familyTier or 2
local bv=dX==1 and({{false,'a farm hand'},{false,'a docker and a laundress'},{false,'a miner'}})[z(3)]or dX==2 and({{false,'a fitter'},{false,'a schoolteacher'},{false,'a postman'},{false,'an engine driver'}})[z(4)]or({{false,'a doctor'},{false,'a shop owner'},{false,'an engineer'}})[z(3)]
bv=L.who or bv
Y(ab,'Родил'..c('ся','ась')..' в г. '..v.title(dc)..', в семье '..K(bv)..'.','Born in '..v.title(dc)..', the child of '..tostring(bv[2])..'.')local bM,bJ,bh,bX=L.orphan~=nil,false,nil,nil
local b3=0
local function aW(x)local y=K(x);if b.ru then y=y:gsub('{a}',l):gsub('{им}',c('им','ей'))end;return y end
if L.child then ac[#ac+1]={ab+L.child[1],aW(L.child[2])}end
if bM then Y(ab+7,'Родителей не стало. С сестрой развели по разным приютам.','The parents were gone. The sister was sent to another orphanage.')end
local be={}for Q,s in ipairs(J.world())do if a1(s,bw)and s.e>=ab and s.y<b.year then be[#be+1]=s end end
local function a4(s)return s.k=='war'and s.b~=nil and s.w~=bw end
local ek=false
local function ej(d)if ek then return end
ek=true
if(g.edu or 1)>=2 then Y(C(d,ab+16),'Окончил'..l..' школу.','Finished school.')else Y(C(d,ab+12),'Школу приш'..'лось бросить: надо было работать.','Had to leave school and work.')end
end
local function f6(s,a0)bJ=true
local y,m=u(s.y,ab+18),s.e
bh,bX=y,m
local br=z(5)if g.sex==2 and br<=2 then br=3 end
local am=({{false,'in the infantry'},{false,'as a scout'},{false,'as a medic'},{false,'with lorries and engines'},{false,'in the signals'}})[br]
if g.sex==2 and br==3 then am={false,'as a nurse'}end
if(g.edu or 1)>=3 and not L.edu and y<=ab+22 and z(100)<=70 then
g.edu=2
Y(y,'Учил'..c('ся','ась')..' в колледже, но война не дала закончить: фронт, '..K(am)..'.','Was at college, but the war cut it short: the front, '..tostring(am[2])..'.')
else Y(y,'Война: '..bd(s.a)..(s.b and' и '..bd(s.b)or'')..'. Уш'..c('ёл','ла')..' на фронт, '..K(am)..'.','War: '..bd(s.a)..(s.b and' and '..bd(s.b)or'')..'. Went to the front, '..tostring(am[2])..'.')end
local cp=u(1,m-y+1)X.gainCraft(g,24,C(46,16+cp*6+(br==2 and 8 or 0)))
if br==3 then X.gainCraft(g,12,14)elseif br==4 then X.gainCraft(g,6,12);X.gainCraft(g,19,12)elseif br==5 then X.gainCraft(g,17,14)end
g.stats[2]=C(10,g.stats[2]+1)local ce=dq and 60 or z(100)if ce<=28 then
Y(C(m,y+1),'Ранение. Четыре месяца в госпитале, потом снова строй.','Wounded. Four months in hospital, then back to the ranks.');if bj then g.health=84 end
elseif ce<=38 and bj then
Y(C(m,y+1),'Контузия под обстрелом. С тех пор плохо спит'..c('ся','ся')..'.','Shell shock under fire. Sleep has been poor since.');g.traits.shell=true;g.stress=26
elseif ce<=44 and bj then
Y(C(m,y+1),'Осколок в колене. Комиссовали, хромота осталась.','A splinter in the knee. Discharged with a limp.');g.traits.lame=true
end
local eB=not a4(s)local df=z(100)<=24+(br==2 and 14 or 0)g.vet={y=m,w=eB and 1 or 0,m=df and 1 or 0}if eB then Y(m,'Победа. Вернул'..c('ся','ась')..(df and' с медалью: в городе здороваются первыми.'or' домой: ветеранов здесь уважают.'),'Victory. Came home'..(df and' with a medal: people greet you first.'or': veterans are respected here.'))
else Y(m,'Война проиграна. Вернул'..c('ся','ась')..' тихо: о фронте здесь не спрашивают. Но стрелять и молчать науч'..c('ился','илась')..'.','The war was lost. Came back quietly: nobody asks about the front. But the skills stayed.')end
end
for Q,s in ipairs(be)do
local a0=s.y-ab
local dQ=s.e-ab
if s.k=='war'then
local cG=g.familyTier==3
if dQ<16 then
local p=z(100)if cG and(p>40 or not bj)then Y(u(ab+1,s.y),'Война. Рояль заколотили досками и год жили на даче.','War. The piano was boarded up and the family spent a year in the country.')
elseif bj and p<=12 and not bM then
bM=true;Y(u(ab,s.y),'В войну погибли родители. Дальше детский дом.','Both parents were killed in the war. Then came the orphanage.')elseif bj and p<=40 then Y(u(ab,s.y),'Отец ушёл на войну и не вернулся. Мать работала в две смены.','Father went to war and never returned. Mother worked two shifts.');g.noDad=true;g.familyTier=u(1,g.familyTier-1)
elseif p<=70 then Y(u(ab+1,s.y),'Война. Эвакуация, чужой двор, хлеб по карточкам.','War. Evacuation, a strange yard, bread on coupons.');g.stats[2]=C(10,g.stats[2]+1)else Y(u(ab+1,s.y),'Война прошла стороной, но игрушки были из гильз.','The war passed at a distance, but the toys were shell cases.')end
elseif not bJ and dQ>=18 and a0<=42 and g.age>s.e-ab-1 then
ej(s.y)local p=dq and(s.e>=b.year-3 and 1 or 75)or z(100)if L.unfit then Y(u(s.y,ab+18),'Война. Комиссия посмотрела, вздохнула и на фронт не взяла.','War. The medical board looked, sighed and did not send you to the front.')
elseif p<=(g.sex==2 and 38 or 62)then f6(s,a0)elseif cG and p<=88 then Y(u(s.y,ab+16),'Войну прове'..c('л','ла')..' в отделе снабжения: бумаги, печати и чужие сапоги.','Spent the war in the supply office: papers, stamps and other people\'s boots.');X.gainCraft(g,11,14)
elseif cG then Y(u(s.y,ab+18),'На фронт не попал'..l..': семейный врач нашёл плоскостопие сразу трёх степеней.','Was spared the front: the family doctor found flat feet of three degrees at once.')elseif p<=88 and L.jobs then Y(u(s.y,ab+16),'Война. Работы прибавилось, людей убавилось.','War. More work and fewer people to do it.')
elseif p<=88 then Y(u(s.y,ab+16),'Войну проработал'..l..' на заводе: двенадцать часов у станка.','Spent the war in a factory: twelve hours a day at the machine.');X.gainCraft(g,3,16);g.stress=18
else Y(u(s.y,ab+18),'От призыва скрыл'..c('ся','ась')..' у лесорубов. Об этом не рассказывает.','Hid from the draft with lumberjacks. Does not talk about it.');X.gainCraft(g,4,14)end
elseif not bJ and a0>17 then Y(s.y,'Война. Дежурства на крышах, письма и очереди.','War. Night watches on the roofs, letters and queues.')elseif not bJ and cG then Y(u(s.y,ab+14),'Война. Уроки перенесли в подвал, диктанты писали под сирену.','War. Lessons moved to the cellar, dictation went on under the siren.')
elseif not bJ then Y(u(s.y,ab+14),'Военный завод, норма взрослого и паёк подростка.','A war plant: an adult quota and a teenager\'s ration.');X.gainCraft(g,3,8)end
elseif s.k=='flu'then
local p=z(100)if a0<=15 and bj and p<=26 and not bM then bM=true;Y(u(ab+1,s.y),K(aZ[s.nm])..' унесла родителей. Детский дом, койка у окна.',K(aZ[s.nm])..' took both parents. An orphanage, a bed by the window.')
elseif p<=50 and bj and p>42 then Y(u(ab+1,s.y),K(aZ[s.nm])..': болел'..l..' тяжело, лёгкие остались слабыми.',K(aZ[s.nm])..': a hard illness that left weak lungs.');g.traits.lungs=true
elseif p<=75 and a0>17 then Y(u(ab+1,s.y),K(aZ[s.nm])..'. Повязки, пустые улицы, работа через день.',K(aZ[s.nm])..'. Masks, empty streets, work every other day.')
elseif p<=75 then Y(u(ab+1,s.y),K(aZ[s.nm])..'. Полгода без школы и гостей.',K(aZ[s.nm])..'. Half a year without school or visitors.')elseif a0>=16 then Y(s.y,K(aZ[s.nm])..': помогал'..l..' в больнице, носил'..l..' вёдра и письма.',K(aZ[s.nm])..': helped in the hospital, carrying buckets and letters.');X.gainCraft(g,12,10)end
elseif s.k=='slump'then
if a0<=16 and bj and z(100)<=55 then Y(u(ab+1,s.y),'Кризис: отец потерял место, мебель продали.','The crisis: father lost his job and the furniture was sold.');g.familyTier=u(1,g.familyTier-1)elseif a0>16 and b3>=1 then b3=b3+1;if b3==2 then Y(s.y,'Опять кризис. Сбережения сгорели за месяц, руки остались.','Another crisis. The savings were gone in a month, the hands remained.')end
elseif a0>16 and g.familyTier==3 then b3=1;Y(s.y,'Кризис. Отец продал '..(s.y<1920 and'второй экипаж'or'вторую машину')..' и неделю ни с кем не разговаривал.','The crisis. Father sold the second '..(s.y<1920 and'carriage'or'car')..' and spoke to nobody for a week.')
elseif a0>16 then b3=1;Y(s.y,'Кризис. Брал'..c('ся','ась')..' за любую работу: разгрузка, газеты, двор.','The crisis. Took any work: unloading, newspapers, yards.');X.gainCraft(g,10,8)end
elseif s.k=='hunger'and z(100)<=70 then
if g.familyTier==3 then Y(u(ab+1,s.y),'Неурожай. К обеду подавали серый хлеб и делали вид, что так модно.','The crops failed. Grey bread was served at dinner, as if it were the fashion.')
elseif g.familyTier==2 then Y(u(ab+1,s.y),'Голодный год. Хлеб резали ниткой, чтобы не было крошек.','A hungry year. Bread was cut with a thread to save the crumbs.')else Y(u(ab+1,s.y),'Голодный год. Варили лебеду и берегли соль.','A hungry year. Goosefoot soup, and salt was precious.')end
if a0<=14 and g.familyTier<3 then g.stats[1]=u(2,g.stats[1]-1);g.stats[2]=C(10,g.stats[2]+1)end
end
end
if ab+16<b.year then ej(ab+16)end
if dq and not bJ then
bh,bX=b.year-2,b.year-1
Y(b.year-2,'Пограничная война. В газетах о ней три строки, вам хватило на всю жизнь.','A border war. Three lines in the papers, enough for a lifetime.');X.gainCraft(g,24,24)
elseif g.age>=20 and not bJ and not L.unfit and not bM and g.sex~=2 and z(100)<=45 then Y(ab+19,'Отслужил срочную: караулы, картошка, стрельбы.','Served his term: guard duty, potatoes, target practice.');X.gainCraft(g,24,10)end
local b0=ab+((g.edu or 1)>=4 and 22 or 19)
if bh and bh<=b0 and bX>=ab+17 then b0=C(b.year-1,u(b0,bX+2))end
if(g.edu or 1)>=4 then Y(b0,'Диплом университета.','A university degree.')elseif g.edu==3 then Y(b0,'Окончил'..l..' колледж.','Finished college.')end
if bM then
g.noKin,g.familyTier=true,1
g.edu=C(g.edu or 1,2)g.stats[2]=C(10,g.stats[2]+1)if z(100)<=45 then Y(ab+15,'Уличная компания: научили открывать чужие замки и держать язык за зубами.','A street gang taught how to open locks and keep quiet.');X.gainCraft(g,24,6);X.gainCraft(g,3,6)end
g.cash=12+z(14)if g.housing=='relatives'then g.housing,g.homeCid='none',0 end
elseif bj and g.familyTier==1 and g.cash>24 then g.cash=14+z(10)end
local d=g.edu>=3 and b0+1 or ab+16
local aP,cB={},b.year-(L.stop or 0)for Q,p in ipairs(L.jobs or{})do aP[#aP+1]=p end
if not L.jobs then for Q,p in ipairs(cd)do if not(g.familyTier==3 and dE[p[1]])and(g.edu or 1)>=p[3]and(p[4]or 0)<=b.year-4 and not(p[5]==1 and g.sex==2 and ab<1935)then aP[#aP+1]=p end end end
if g.edu>=3 and not L.jobs then for d2=#aP,1,-1 do if aP[d2][3]<2 and z(3)~=1 then table.remove(aP,d2)end end end
local cg=d
while d<cB-1 and#aP>0 and#ac<15 do
if bh and d>=bh and d<=bX then d=bX+1;if d>=cB-1 then break end end
local b1=L.jobs and 1 or z(#aP);for Q=1,6 do if not L.jobs and(aP[b1][4]or 0)>d then b1=b1%#aP+1 end end
local p=table.remove(aP,b1);if not L.jobs and(p[4]or 0)>d then break end
local n=C(cB-d,(d==cg and 1 or 2)+z(g.edu>=3 and 11 or 8))if L.jobs and#aP==0 then n=cB-d end
local dT=bh and d<bh and d+n>bh
if dT then n=bh-d;if L.jobs and#aP==0 then aP[1]=p end end
local at=_(O(n*4+z(7)-u(0,b.year-d-n)*0.5),4,62)X.gainCraft(g,p[1],at)
local aK=not L.jobs and not dT and d+n<b.year-1
local bP=aK and({{false,'The place was closed.'},{false,'The owner went bankrupt.'},{'Надоело, уш'..c('ёл','ла')..'.','Grew tired of it and left.'},{false,'Was laid off.'},dE[p[1]]and{false,'The tools are still kept at home.'}or{false,'Remembers it seldom and without a grudge.'}})[z(5)]or nil
local cp=n==1 and i(false,'a year')or b.years(n)if L.jobs and p[4]then ac[#ac+1]={d,aW(p[2])..', '..cp..'.'}else Y(d,'Работал'..l..' '..aW(p[2])..', '..cp..'.'..(bP and' '..K(bP)or''),'Worked '..tostring(p[2][2])..', '..cp..'.'..(bP and' '..tostring(bP[2])or''))end
g.lastCraft=not aK and p[1]or g.lastCraft
d=d+n+(z(3)==1 and 1 or 0)end
g.weeksExp=u(g.weeksExp or 0,C(10,u(0,g.age-18)))if L.last then ac[#ac+1]={u(ab+17,b.year-L.last[1]),aW(L.last[2])}end
if g.startCid~=g.home and bl~='refugee'and bl~='exile'then Y(b.year,'Переезд в г. '..v.title(v.Cities()[k])..'.','Moved to '..v.title(v.Cities()[k])..'.')end
local cZ={};for S,s in ipairs(ac)do cZ[s]=S end
table.sort(ac,function(o,r)if o[1]==r[1]then return cZ[o]<cZ[r]end;return o[1]<r[1]end)for S=2,#ac do if ac[S][1]==ab and ac[S][2]:find(i(false,'Born'),1,true)then table.insert(ac,1,table.remove(ac,S))end end
J.add(i(false,'Independent life begins: ')..v.title(v.Cities()[k])..'.',true)end
function J.hero(g)local x=g and g.vet;return x and x.w==1 and(x.m==1 and 14 or 8)or 0 end
function J.vetText(g)local x=g and g.vet
if not x then return nil end
return x.w==1 and(x.m==1 and i(false,'War hero, a medal')or i(false,'Veteran of the winning side'))or i(false,'Veteran of a lost war')end
function J.add(cK,c1)J.life[#J.life+1]={F(),b.year,cK,c1 and 1 or nil}
if#J.life>60 then for S=2,#J.life do if not J.life[S][4]then table.remove(J.life,S);return end end;table.remove(J.life,2)end
b.dirty=true
end
function J.standing(...)return(h.F[4087]or h.cold(4087,function()return i,J,cU,b,v end))(...)end
local function f0()local g=b.person
local c7,at=0,0
for Q,m in ipairs(b.Biz and b.Biz.firms or{})do if not m.illegal then c7=c7+1;at=u(at,not b.Biz.retail(m)and(m.level or 1)or 0)end end
local bF=b.Family
local d7=0
for f,x in pairs(g.crafts or{})do if x>=75 then d7=f end end
return{m=b.Politics and b.Politics.mayorCid or 0,f=c7,l=at,h=#aG.allProps(),e=g.edu or 1,j=(b.EduLaw and(b.EduLaw.prisonDays or 0)>0)and 1 or 0,s=bF and bF.p and bF.p.st or 0,k=bF and#bF.kids or 0,n=bF and#bF.kin or 0,r=g.cash>=2000 and 1 or 0,w=d7,v=b.Jobs and b.Jobs.current and b.Jobs.current.tier>=3 and 1 or 0,u=b.Under and b.Under.rank or 0}
end
local function ga(g)local y,t=f0(),J.seen
local b9=b.Family
if t.m then
if y.m~=t.m then
if y.m>0 then J.add(i(false,'Elected mayor of ')..v.title(v.Cities()[y.m])..'.',true);P.push('fate_mayor',{c=y.m})else J.add(i(false,'No longer mayor of ')..v.title(v.Cities()[t.m])..'.',true)end
end
if y.f>t.f and not t.f1 then y.f1=1;J.add(i(false,'A business of my own: became')..(b.ru and db(g,'','а')or'')..i(false,' an entrepreneur.'),true);P.push('fate_firm',{c=v.S(b.hero)})elseif y.f>t.f then J.add(i(false,'One more business, total: ')..y.f..'.')end
if y.f==0 and t.f>0 then J.add(i(false,'The last business is closed.'),true)end
if y.l>=3 and(t.l or 0)<3 and not t.l3 then y.l3=1;J.add(i(false,'The plant grew to three workshops.'),true);P.push('fate_plant',{c=v.S(b.hero)})end
if y.h>t.h then J.add(y.h==1 and i(false,'Bought a home.')or i(false,'More property: ')..y.h..'.',y.h==1)end
if y.e>t.e then J.add(y.e==4 and i(false,'A university degree.')or y.e==3 and i(false,'Finished college.')or i(false,'A school certificate.'),true)end
if y.j>t.j then J.add(i(false,'Sentenced to prison: ')..(b.Prison.kind=='death'and i(false,'death')or b.Code.span(b.EduLaw.prisonDays))..'.',true)elseif y.j<t.j then J.freed=F();J.add(i(false,'Free again.'),true);if not b.Prison or b.Prison.terms<=1 or b.Prison.terms%4==0 then P.push('fate_free',{c=v.S(b.hero)})end end
if y.s>t.s and b9.p then J.add(y.s==3 and i(false,'Wedding: ')..b9.p.n..'.'or y.s==2 and i(false,'Living together: ')..b9.p.n..'.'or i(false,'In love: ')..b9.p.n..'.',y.s==3)elseif y.s<t.s then J.add(i(false,'On your own again.'),true)end
if y.k>t.k then J.add(i(false,'A child was born: ')..b9.kids[y.k].n..'.',true)end
if y.n<t.n then J.add(i(false,'Someone close has died.'),true)end
if y.r>t.r and not t.r1 then y.r1=1;J.add(i(false,'The first $2000 in hand.'),true);P.push('fate_rich',{c=v.S(b.hero)})end
if y.w>0 and t.w==0 then J.add(i(false,'Master of the trade: ')..X.craftName(y.w)..'.',true)end
if y.v>t.v and not t.v1 then y.v1=1;J.add(i(false,'A senior post: ')..(b.Jobs.current.posTitle or'')..'.',true)end
if y.u>t.u then J.add(i(false,'Promoted in the shadows: ')..b.Under.rankTitle()..'.',true)end
end
for Q,e in ipairs({'f1','l3','r1','v1'})do y[e]=y[e]or t[e]end
J.seen=y
end
P.later('fate_mayor fate_firm fate_plant fate_free fate_rich draft',106,function()return J,P,b end)function J.serve(...)return(h.F[4088]or h.cold(4088,function()return X,i,J,b,v,_,D,u end))(...)end
function J.warStart(a2)local f=a2.co
local n=#v.Countries()a2.foe=n>1 and(f+D(n-1)-1)%n+1 or nil
a2.y0=b.year
end
function J.warEnd(a2)local cN=D(100)<=55+(a2.tilt or 0)local s={k='war',y=a2.y0 or b.year,e=b.year,a=a2.co,b=a2.foe,w=(cN or not a2.foe)and a2.co or a2.foe,why=1+(a2.y0 or 0)%#cY}
J.own[#J.own+1]=s
local g=b.person
if g and g.vet and g.vet.live then
g.vet.live=nil;g.vet.w=cN and 1 or 0
J.add(cN and i(false,'The war is won: the town greets you as a hero.')or i(false,'The war is lost. People avoid the subject.'),true)
if cN and v.S(b.hero)then b.Politics.addFame(v.S(b.hero),g.vet.m==1 and 25 or 14)end
end
b.log(i(false,'Peace'),J.eventText(s)..'.')end
local function fp()local g=b.person
b.header(i(false,'Fate'),J.standing())b.tabs({i(false,'My life'),i(false,'Before'),i(false,'The world')})
local aw={}if b.filter==1 then for S=#J.life,1,-1 do local s=J.life[S];aw[#aw+1]={s[2],s[3],s[4]}end
elseif b.filter==2 then for Q,s in ipairs(J.before)do aw[#aw+1]={s[1],s[2]}end
else
for Q,fG in ipairs({J.world(),J.own})do for Q,s in ipairs(fG)do aw[#aw+1]={f1(s),J.eventText(s)..'.',a1(s,v.C(b.hero))and s.k~='slump'and s.k~='flu'and 1 or nil}end end
table.sort(aw,function(o,r)return tostring(o[1])>tostring(r[1])end)end
if#aw==0 then b.wrap(b.filter==2 and i(false,'No old papers have survived about this hero.')or i(false,'Empty so far.'),216,444,26)end
local dg=F()==0 and cU.pending
local o,r=b.pager(dg and 640 or 716,#aw,dg and 6 or 7)if dg then b.btn(8,700,464,64,i(false,'Go on: the first day'),b.go('story'))end
for e=o,r do
local d,s=208+(e-o)*71,aw[e]local aF=#tostring(s[1])>4
b.bold(16,d+2,tostring(s[1]),aF and 96 or 56,aF and 17 or 20)b.ink(aF and 116 or 78,d+2,s[3]and 6 or 2,60)local a=aF and 130 or 94
b.wrapAt(s[2],a,d,470-a,21,3)end
b.bottom(b.go('hero'))end
local function a7()J.own,J.before,J.life,J.seen,J.ruin,J.freed={},{},{},{},nil,nil end
h.reg('past',{reset=a7,city_mod=fU,day_step=function(g)if g.alive then ga(g)end end,extra=function()return{w=J.own,b=J.before,l=J.life,s=J.seen,r=J.ruin,f=J.freed,v=b.person and b.person.vet}end,setExtra=function(a)a7()
J.own,J.before,J.life,J.seen,J.ruin,J.freed=a.w or{},a.b or{},a.l or{},a.s or{},a.r,a.f
if b.person then b.person.vet=a.v end
if J.ruin and#v.Cities()>0 then ak.refresh()end
end,screens={life=fp},})
end
do
local b=h.V
local G,C,u,O,_=h.math.fl,h.math.min,h.math.max,h.math.round,h.math.clamp
local i=b.L
local v,bV,X,P,aN=b.World,b.Know,b.Hero,b.Scene,b.EduLaw
local D=P.dice
local function K(x)return i(x[1],x[2])end
local H={act='quiet',resp=15,guard=50,dig=0,total=0,served=0,terms=0,asked=-99,next=0}b.Prison=H
local function F()return b.elapsed or 0 end
function b.jailed()return(aN.prisonDays or 0)>0 end
local eC={{'quiet',{false,'Keep quiet'},{false,'stress -4 a day, the guards are pleased'}},
{'work',{false,'Work in the shop'},{false,'$1 a day, guards +, metalwork'}},{'books',{false,'The library'},{false,'law and science grow, stress -3 a day'}},
{'gym',{false,'The yard and weights'},{false,'strength and fighting, health'}},{'gang',{false,'Stay with the gang'},{false,'respect +, guards -, useful contacts'}},
{'dig',{false,'Prepare an escape'},{false,'the tunnel grows, but if caught: term +10%'}},}P.ext.resp=function(Q,x)H.resp=_(H.resp+x,0,100);return i(false,'Respect ')..(x>0 and'+'or'')..x..'.'end
P.ext.guard=function(Q,x)H.guard=_(H.guard+x,0,100);return i(false,'Guards ')..(x>0 and'+'or'')..x..'.'end
P.ext.days=function(Q,x)if not b.jailed()then return end;aN.prisonDays=u(1,aN.prisonDays+x);return(x>0 and i(false,'Term +')or i(false,'Term '))..x..i(false,' days.')end
local function fx(g,o,ch,c_)local bL=D(100)<=30+g.stats[1]*4+X.craftLevel(g,24)/2
return P.fx(g,bL and ch or c_,o)..(bL and i(false,' You held your ground.')or i(false,' It went badly.'))end
P.later('jail_first:jail jail_bread:jail jail_letter:jail jail_shiv:jail jail_chess:jail jail_card:jail jail_riot:jail jail_teach:jail jail_deal:jail jail_back:jail jail_rat:jail jail_tooth:jail jail_choir:jail jail_wall:jail jail_cook:jail jail_tailor:jail jail_snow:jail jail_judge:jail jail_boots:jail jail_doctor:jail jail_paint:jail jail_bird:jail',107,function()return i,H,P,b,D,fx,C end)local cW={'jail_bread','jail_letter','jail_shiv','jail_chess','jail_card','jail_riot','jail_teach','jail_deal','jail_rat','jail_tooth','jail_choir','jail_wall','jail_cook','jail_tailor','jail_snow','jail_judge','jail_boots','jail_doctor','jail_paint','jail_bird'}
function H.has(k)local q=v.Cities()[k]return q and not q.ghost and(v.Countries()[q.country].cap==k or q.class>=3 and b.roll(k,611,3)==1)or false
end
function H.town(k)if not k or H.has(k)then return k end
local a,d=v.xy(v.cityHex(k));local aV,c0
for e,q in ipairs(v.Cities())do if q.country==v.Cities()[k].country and H.has(e)then local o,r=v.xy(v.cityHex(e));local N=(o-a)^2+(r-d)^2;if not c0 or N<c0 then aV,c0=e,N end end end
return aV or k
end
function H.enter(...)return(h.F[4089]or h.cold(4089,function()return bV,i,H,P,b,v,D,G,u,C,F end))(...)end
function H.parole(...)return(h.F[4090]or h.cold(4090,function()return h,aN,X,i,H,b,_,D,G,F end))(...)end
function H.late(n)return u(n,G(C(H.total,9000)/10))end
function H.escape()return h.tx(function()H.e=b.Escape.new();b.screen='escape';return true end)end
function H.escaped(...)return(h.F[4091]or h.cold(4091,function()return h,aN,i,H,b,v,G,u,C end))(...)end
local function bc(g)if not b.jailed()then
if H.from and H.total>0 then local n=8;g.cash=g.cash+n;b.err=i(false,'You are free. This is ')..v.title(v.city(b.hero))..i(false,'; you were given $8 for the way home.');b.log(i(false,'Prison'),b.err);H.from=nil end
return
end
H.served=H.served+1
local o=H.act
local function b4(n)g.stress=_((g.stress or 0)+n,0,100)end
if o=='quiet'then b4(-4);if H.served%3==0 then H.guard=C(100,H.guard+1)end
elseif o=='work'then g.cash=g.cash+1;b4(-1);H.guard=C(100,H.guard+1);if H.served%4==0 then X.gainCraft(g,3,1)end
elseif o=='books'then b4(-3);if H.served%3==0 then X.gainCraft(g,H.served%2==0 and 14 or 13,1)end
elseif o=='gym'then b4(-2);X.heal(g,1);if H.served%4==0 then X.gainCraft(g,24,1)end;b.Odds.grow(1,3)elseif o=='gang'then
H.resp=C(100,H.resp+1);if H.served%2==0 then H.guard=u(0,H.guard-1)end
if H.served%5==0 then X.gainCraft(g,24,1)end
elseif o=='dig'then
H.dig=C(100,H.dig+4+G(g.stats[1]/4));b4(1)if D(100)<=(H.guard<35 and 5 or 3)then
local bG=H.late(20);aN.prisonDays=aN.prisonDays+bG;H.total=H.total+bG;H.dig,H.guard,H.act=0,u(0,H.guard-25),'quiet'
b.log(i(false,'Prison'),i(false,'The tunnel was found. Term +')..b.Code.span(bG)..'.')end
end
if H.resp<12 and D(12)==1 then g.health=u(8,g.health-6);b4(6);b.log(i(false,'Prison'),i(false,'At night they took your blanket and parcel.'))end
if F()>=H.next and aN.prisonDays>2 and not P.q[1]then
H.told=H.told or{}local aK={};for S,p in ipairs(cW)do if not H.told[S]then aK[#aK+1]=S end end
if#aK==0 then H.told={};for S=1,#cW do aK[S]=S end end
local S=aK[D(#aK)];local e=cW[S]
if P.push(e,{})then H.told[S]=1;H.last=e;H.next=F()+7+D(6)+G(C(H.total,9000)/60)end
end
end
local function by(...)return(h.F[4092]or h.cold(4092,function()return eC,h,aN,i,H,K,b,v,C end))(...)end
local function a7()H.from,H.e=nil,nil;H.act,H.resp,H.guard,H.dig,H.total,H.served,H.terms,H.asked,H.next,H.last='quiet',15,50,0,0,0,0,-99,0,nil end
h.reg('prison',{reset=a7,day_step=bc,extra=function()return{a=H.act,r=H.resp,g=H.guard,d=H.dig,t=H.total,s=H.served,n=H.terms,k=H.asked,x=H.next,l=H.last,f=H.from,e=H.e}end,setExtra=function(a)a7();H.from,H.e=a.f,a.e;H.act,H.resp,H.guard,H.dig,H.total,H.served,H.terms,H.asked,H.next,H.last=a.a or'quiet',a.r or 15,a.g or 50,a.d or 0,a.t or 0,a.s or 0,a.n or 0,a.k or-99,a.x or 0,a.l end,
screens={prison=by},})
end
do
local b=h.V
local G,C,u,O,_=h.math.fl,h.math.min,h.math.max,h.math.round,h.math.clamp
local i,ah=b.L,b.roll
local v,ak,bV,X,P,Z=b.World,b.Civic,b.Know,b.Hero,b.Scene,b.Politics
local D=P.dice
local function K(x)return i(x[1],x[2])end
local function F()return b.elapsed or 0 end
local E={budget={},camp=nil,susp=0,took=0,terms=0,next=0,meet=-99,grant=-99,debt=0,away=0}b.Mayor=E
local cc={{'care',{false,'Hospitals'},0.24,{3,22},3,'care'},{'edu',{false,'Schools'},0.20,{1,2},2,nil},
{'safe',{false,'Police and fire'},0.18,{4,11},2,'safe'},{'clean',{false,'Water and streets'},0.16,{16,17,18},2,'clean'},{'road',{false,'Roads'},0.10,nil,1,'road'},{'social',{false,'Benefits and shelters'},0.12,{23},3,nil},
}E.LINES=cc
function E.level(k,ae)local r=E.budget[k];return r and r[ae]or 100 end
local function c6(q,ax)if not ax[4]or ax[1]=='social'then return true end
for Q,e in ipairs(ax[4])do local c=q.services[e];if c and c.count>0 then return true end end
return false
end
function E.cost(k,ax,at)local q=v.Cities()[k]if not c6(q,ax)then return 0 end
local az,n=0,0
for Q,e in ipairs(ax[4]or{})do if q.services[e]then n=n+1;az=az+b.Works.loss(k,e)end end
return O(Z.base(k)*0.92*ax[3]*(at or E.level(k,ax[1]))/100*(n>0 and 1-0.8*az/n or 1))
end
function E.spending(k)local n=0;for Q,ax in ipairs(cc)do n=n+E.cost(k,ax)end;return n+(E.debt>0 and Z.mayorCid==k and E.debtWk or 0)end
function E.change(k,ae,N)if Z.mayorCid~=k then return false end
local cM=E.level(k,ae)local at=_(cM+N,0,150)
if at==cM then return false end
return h.tx(function()E.budget[k]=E.budget[k]or{}E.budget[k][ae]=at~=100 and at or nil
if N<0 then Z.changeApproval(k,-2)end
ak.refresh();b.Town.touch()if at==0 then b.log(i(false,'Mayor'),i(false,'Funding stopped: ')..ae..'.')end
return true
end)end
function E.mood(k)local n,q=0,v.Cities()[k]for Q,ax in ipairs(cc)do
if c6(q,ax)then n=n+ax[5]*(E.level(k,ax[1])-100)/100
elseif ax[1]=='care'or ax[1]=='edu'then n=n-0.5 end
end
return n+b.Works.mood(k)end
local function c3(q,N)
local r=E.budget[q.id or 0]if not r or q.ghost then return end
for Q,ax in ipairs(cc)do
local at=r[ax[1]]if at then
local m=ax[6]if m then N[m]=_((N[m]or 5)+O((at-100)/25*(m=='care'and 0.9 or 0.7)),0,10)end
if at<50 and ax[4]then for Q,e in ipairs(ax[4])do local c=q.services[e];if c then ak.setOpen(q,e,at==0 and 0 or math.ceil(c.open/2))end end end
end
end
end
function E.deposit(k)return 50+(v.Cities()[k].class or 1)*35 end
function E.checks(...)return(h.F[5001]or h.cold(5001,function()return i,E,Z,b,F end))(...)end
function E.nominate(...)return(h.F[5002]or h.cold(5002,function()return h,ak,i,E,Z,b,v,F end))(...)end
P.ext.appr=function(Q,x)local f=Z.mayorCid;if f>0 then Z.changeApproval(f,x);return i(false,'Approval ')..(x>0 and'+'or'')..x..'%.'end end
P.ext.treas=function(Q,x)local f=Z.mayorCid;if f>0 then Z.ensureCityGov(f);x=Z.big(f,x);Z.treasury[f]=Z.treasury[f]+x;return i(false,'Treasury ')..(x>0 and'+'or'')..b.dollars(x)..'.'end end
P.ext.kick=function(g,x)local n=Z.big(u(1,Z.mayorCid),x);g.cash=g.cash+n;E.took=E.took+n;return i(false,'You get ')..b.dollars(n)..'.'end
P.ext.susp=function(Q,x)E.susp=_(E.susp+x,0,100);return x>0 and i(false,'People may find out.')or nil end
P.ext.votes=function(Q,x)if E.camp then E.camp.pts=E.camp.pts+x;return i(false,'Votes ')..(x>0 and'+'or'')..x..'.'end end
P.later('debate m_bribe m_nurse m_smoke m_dogs m_press m_evict m_party',108,function()return i,E,P,b,D end)local ct={'m_bribe','m_nurse','m_smoke','m_dogs','m_press','m_evict','m_party'}function E.fall(d9)E.camp=nil
if Z.mayorCid<=0 then return end
Z.mayorCid=0;Z.lastRunDay=F()b.person.jobTitle=nil
Z.lastActionMsg=d9
E.susp,E.took,E.terms,E.debt,E.debtWk=0,0,0,0,nil
b.log(i(false,'Dismissed'),d9)end
function E.onCase(...)return(h.F[5003]or h.cold(5003,function()return i,E,Z,b end))(...)end
function E.reelect(...)return(h.F[5004]or h.cold(5004,function()return i,E,Z,b,_,D,O end))(...)end
local function bc(g,aa)local f=E.camp
if not f then return end
if F()>=f.deb and not f.done and v.S(b.hero)==f.cid then f.done=1;P.push('debate',{c=f.cid})end
if F()>=f.day then
E.camp=nil
Z.campPts=f.pts
if v.S(b.hero)~=f.cid then Z.lastActionMsg=i(false,'You were not in town on election day and lost.');b.log(i(false,'Election'),Z.lastActionMsg)
else Z.runForMayor(f.cid,true)end
Z.campPts=nil
if aa then aa.stopReason=Z.lastActionMsg end
end
end
function E.week(...)return(h.F[5005]or h.cold(5005,function()return i,E,ct,Z,P,b,v,D,G,u,C,F end))(...)end
local function fq(...)return(h.F[5006]or h.cold(5006,function()return h,X,i,cc,E,Z,K,b,v,D,c6,G,u,C,F end))(...)end
local function a7()E.budget,E.camp,E.susp,E.took,E.terms,E.next,E.meet,E.grant,E.debt,E.away,E.last,E.debtWk={},nil,0,0,0,0,-99,-99,0,0,nil,nil end
h.reg('mayor',{reset=a7,day_step=bc,city_mod=c3,extra=function()return{b=E.budget,c=E.camp,s=E.susp,t=E.took,n=E.terms,x=E.next,m=E.meet,g=E.grant,d=E.debt,a=E.away,l=E.last,p=E.debtWk}end,setExtra=function(a)a7()E.budget,E.camp,E.susp,E.took,E.terms,E.next,E.meet,E.grant,E.debt,E.away,E.last=a.b or{},a.c,a.s or 0,a.t or 0,a.n or 0,a.x or 0,a.m or-99,a.g or-99,a.d or 0,a.a or 0,a.l
E.debtWk=a.p
if next(E.budget)and#v.Cities()>0 then ak.refresh()end
end,deal_cards=function(as)if E.camp then as[#as+1]={i(false,'Mayoral election in ')..u(0,E.camp.day-F())..i(false,' days · for you ')..Z.pollSupport(E.camp.cid)..'%',b.go('politics')}end
end,screens={mayor_office=fq},})
end
do
local b=h.V
local G,C,u,O,_=h.math.fl,h.math.min,h.math.max,h.math.round,h.math.clamp
local i,ah=b.L,b.roll
local v,ak,aG,ad,aU,Z,E,aj,P=b.World,b.Civic,b.Items,b.Town,b.Works,b.Politics,b.Mayor,b.Biz,b.Scene
local function K(x)return i(x[1],x[2])end
local function F()return b.elapsed or 0 end
local D=P.dice
local j={}b.Power=j
local function a7()j.st,j.dirt,j.honor,j.next,j.know,j.fell,j.no,j.app,j.perm,j.deny,j.trail,j.deal,j.pick,j.ch,j.sack,j.roof='mid',0,0,20,{},{},{},nil,{},{},{},nil,nil,{},{},{}end
a7()function j.epoch(k)return k and j.fell[k]or 0 end
function j.law(k)return ah(v.Cities()[k].country or 1,971,10)end
function j.takes(k)local q=v.Cities()[k]if not q or q.ghost or Z.mayorCid==k then return false end
local cj,aX=j.law(k),q.d and q.d.safe or 5
if cj>=8 or aX>=9 then return false end
return ah(k*61+j.epoch(k),972,60)+(8-cj)*5+(8-aX)*3>=44
end
local eK={{false,'weak'},{false,'so-so'},{false,'strict'}}function j.lawWord(k)local n=j.law(k);return K(eK[n<=3 and 1 or n<=7 and 2 or 3])end
local function ei(k,c1)local n=5+j.law(k)*3+(v.Cities()[k].d.safe or 5);return _(c1 and G(n/2)or n,3,45)end
j.risk=ei
local function fR(k,S)local bK=aU.razeMan(ad.plan(k)[S])return O((v.Cities()[k].class or 1)*18+bK*2*aU.wage(k)*0.35+aU.anger(k,S)*7)
end
function j.price(k,p)local q=v.Cities()[k]local f=q.class or 1
local n=p.k=='chief'and 30+f*25 or p.k=='roof'and 40+f*40 or p.k=='plot'and fR(k,p.i)or p.k=='case'and O(b.EduLaw.legalCase.fine*0.8+C(b.EduLaw.legalCase.prisonDays,9000)*6+40)
or(30+(q.class or 1)*30)*(p.f==4 and 2 or 1)+u(0,60-j.chance(k,p.f,p.b,p.d))*2
return u(20,O(n/5)*5)end
function j.take(...)return(h.F[5007]or h.cold(5007,function()return ak,ad,aU end))(...)end
function j.forSale(t)return t.t=='obj'and ak.private(t.k)end
function j.unseat(k)j.fell[k]=(j.fell[k]or 0)+1;j.no[k]=nil;if j.app and j.app.c==k then j.app=nil end end
function j.canAsk(k,S)local t=ad.plan(k)[S]
if Z.mayorCid==k then return false end
return t.t=='obj'and not(t.k>=5 and t.k<=8 or t.k==14)or t.t=='park'or t.t=='church'or t.t=='own'and t.o.k=='m'and not t.o.w
end
function j.buyPrice(k,S)local t=ad.plan(k)[S]local q=v.Cities()[k]local bd=ad.land(k,S)*1.3
local c,fj=ad.grade(k,t.k,t.u)local fc=(t.k==13 and aj.FORMATS[5][4]or t.k==21 and 160000 or aj.FORMATS[2][4])*(fj and 0.6 or 0.6+c*0.05)return O((bd+fc)/5)*5
end
function j.buy(k,S)local t,g=ad.plan(k)[S],b.person
if not j.forSale(t)then return false,i(false,'This building is not for sale.')end
local n=j.buyPrice(k,S)if g.cash<n then return false,i(false,'You are short of ')..b.dollars(n-g.cash)..'.'end
return h.tx(function()g.cash=g.cash-n
b.log(i(false,'Land'),i(false,'Bought together with the plot: ')..ak.placeName(t.k)..', '..b.dollars(n)..'.')
return j.take(k,S,n)end)end
function j.shut(...)return(h.F[5008]or h.cold(5008,function()return h,aj,ad,b,v,aU,u,O end))(...)end
local function da(n)return n<=50 and 1 or n<=80 and 1.8 or 4 end
function j.chiefEra(k)return G((b.year+ah(k,975,4))/4)*100+j.epoch(k)*10+(j.sack[k]or 0)%10 end
function j.chief(k)return ak.mayor({originId=k*23+j.chiefEra(k)%9973})end
function j.chiefTakes(k)local q=v.Cities()[k]if not q or q.ghost then return false end
local cj,aX=j.law(k),q.d and q.d.safe or 5
if cj>=9 or aX>=10 then return false end
return ah(k*67+j.chiefEra(k),976,60)+(8-cj)*4+(8-aX)*3>=36
end
function j.knownChief(k)local f=j.ch[k];if f and f.e==j.chiefEra(k)and f.k then return f.k==1 end end
function j.chiefFee(k)return O((4+(v.Cities()[k].class or 1)*4)*da(ah(k*71+j.chiefEra(k),977,100)))end
function j.paid(k)return b.Street and b.Street.get().cop[k]and true or false end
function j.roofed(k)local z=j.roof[k];if z and z.e==j.epoch(k)and z.t>F()then return z.t-F()end end
local function bt(p)return p.k=='chief'end
local function et(k,p)if bt(p)then return j.chiefTakes(k)end;return j.takes(k)end
local function cA(k,p)if bt(p)then return j.knownChief(k)end;return j.known(k)end
local function d4(k,p,x)
if bt(p)then j.ch[k]={e=j.chiefEra(k),k=x,no=j.ch[k]and j.ch[k].no}else j.know[k]={j.epoch(k),x}end
end
local function en(k,p)if bt(p)then return j.chief(k)end;return ak.mayor(v.Cities()[k])end
local function fk(k,p)if bt(p)then local f=j.ch[k];return f and f.e==j.chiefEra(k)and f.no or-999 end;return j.no[k]or-999 end
local function fY(k,p)if bt(p)then local f=j.ch[k]or{};j.ch[k]={e=j.chiefEra(k),k=f.e==j.chiefEra(k)and f.k or nil,no=F()}else j.no[k]=F()end
end
function j.need(k,p)local c=bt(p)and da(ah(k*71+j.chiefEra(k),977,100))or da(ah(k*59+j.epoch(k),974,100))
return u(20,O(j.price(k,p)*c/5)*5)end
local function fz(k,p,n)return _(O(ei(k)*j.need(k,p)/u(1,n)),3,45)end
function j.offer(...)return(h.F[5009]or h.cold(5009,function()return h,i,j,Z,b,v,D,fk,fz,bt,d4,u,C,F,O,en,fY,et end))(...)end
function j.ask(k,p)local g=b.person
if g.cash<5 then return false,i(false,'You need $5 for drinks.')end
if not b.Week.spend(120)then return false,b.err end
return h.tx(function()g.cash=g.cash-5
d4(k,p or{},et(k,p or{})and 1 or 0)
return true
end)end
function j.known(k)local e=j.know[k];if e and e[1]==j.epoch(k)then return e[2]==1 end end
function j.go(p)j.deal=p;j.msg=nil;b.screen='bribe'end
local function fl(...)return(h.F[5010]or h.cold(5010,function()return h,i,j,Z,ad,b,v,_,bt,cA,u,en end))(...)end
local eZ={3,1,1,1,2}function j.key(k,m,r)return k..':'..m..':'..r end
function j.needs(m)return m==3 or m==4 or m==5 end
function j.title(m,r)return b.lower(i(aj.FORMATS[m][2],aj.FORMATS[m][3]))..', '..b.lower(aj.branchName(r))end
function j.granted(k,m,r)local a=j.perm[j.key(k,m,r)];return a and a.t>F()and a or nil end
function j.chance(...)return(h.F[5011]or h.cold(5011,function()return Z,eZ,ad,b,v,_,u,C,O end))(...)end
function j.fee(k)return 8+(v.Cities()[k].class or 1)*8 end
function j.filterCost(m)return O(aj.FORMATS[m][4]*0.22)end
function j.file(...)return(h.F[5012]or h.cold(5012,function()return h,i,j,b,D,F end))(...)end
function j.answer(...)return(h.F[5013]or h.cold(5013,function()return i,j,b,D,F end))(...)end
function j.sign(k,m,r,N)
local f=j.chance(k,m,r,N)return h.tx(function()j.perm[j.key(k,m,r)]={t=F()+180,d=N}local n=4+G(u(0,70-f)/6)Z.changeApproval(k,-n);E.susp=C(100,E.susp+12)b.err=i(false,'Signed. The town noticed: approval -')..n..'%.'
return true
end)end
function j.settle(m,a)local q=v.Cities()[m.cid]local N=_(a and a.d or 1,1,ad.districts(q))local fQ=ad.plan(m.cid)local y=ah(m.cid*7+m.id,973,36)for Q,f9 in ipairs({'free','field','wood','ruin','house'})do
for B=0,35 do
local S=(N-1)*36+(y+B-1)%36+1
if fQ[S].t==f9 then ad.own[m.cid]=ad.own[m.cid]or{};ad.own[m.cid][S]={k='firm',f=m.id};ad.touch();return S end
end
end
end
function j.open(...)return(h.F[5014]or h.cold(5014,function()return aj,i,j,b end))(...)end
local function fs(...)return(h.F[5015]or h.cold(5015,function()return h,aj,i,j,Z,ad,b,v,_,G,u,C,F end))(...)end
function j.clerk()local B=b.Jobs and b.Jobs.current;return B and B.craftId==16 and B or nil end
function j.office()return Z.mayorCid>0 and'mayor'or j.clerk()and'clerk'or nil end
function j.dirty()return j.st=='take'end
local function dP(x)if Z.mayorCid>0 then E.susp=_(E.susp+x,0,100)else j.dirt=_(j.dirt+x,0,100)end end
P.ext.dirt=function(Q,x)dP(x);return x>0 and i(false,'People may find out.')or nil end
P.ext.honor=function(Q,x)j.honor=j.honor+x end
P.ext.pay=function(Q,x)local B=j.clerk();if B then B.weeklyPay=O(B.weeklyPay*(1+x/100));return i(false,'Pay +')..x..'%.'end end
P.later('g_permit g_land g_nephew g_folder g_black g_pie',109,function()return i,j,Z,P,b,v,dP,D end)local ct={'g_permit','g_land','g_nephew','g_folder'}function j.ousted(k)j.fell[k]=j.epoch(k)+1
b.log(i(false,'Scandal'),i(false,'The mayor was dismissed for bribery: ')..v.title(v.Cities()[k])..i(false,'. The new mayor: ')..ak.mayor(v.Cities()[k])..'.')
end
local dL={{'honest',{false,'Honestly'},{false,'No cakes and no envelopes. A rise and fame every three months, approval for a mayor, old traces are forgotten.'}},
{'mid',{false,'As it goes'},{false,'You do not ask, but decide every time anew.'}},{'take',{false,'I take'},{false,'Money comes in every week, but so does the risk of audit, trial and dismissal. A mayor may even seize a private building.'}},
}function j.income(k)local f,B=v.Cities()[k].class or 1,j.clerk();return Z.mayorCid==k and 20+f*15 or 4+f*3+(B and B.tier or 1)*4 end
local function ft(...)return(h.F[5016]or h.cold(5016,function()return h,i,E,j,Z,dL,K,b,u end))(...)end
local function bg(g,aa)local function aL(y)if aa and not aa.stopReason then aa.stopReason=y end end
for e=#j.trail,1,-1 do
local r=j.trail[e]r.w=r.w-1
if D(1000)<=r.r*10/12 then
table.remove(j.trail,e)if r.h then j.sack[r.c]=(j.sack[r.c]or 0)+1;b.Street.get().cop[r.c]=nil;b.log(i(false,'Scandal'),i(false,'The police chief was dismissed for bribery: ')..v.title(v.Cities()[r.c])..'.')
elseif Z.mayorCid~=r.c then j.ousted(r.c)end
b.EduLaw.openCase(r.c,i(false,'Bribery'),r.s,20,7)aL(r.h and i(false,'The bribe came to light: the police chief is out and you face a trial.')or i(false,'The bribe came to light: the mayor is out and you face a trial.'))
elseif r.w<=0 then table.remove(j.trail,e)end
end
local c4=b.Street.get().cop
for f,s in pairs(c4)do
local eb=j.chiefEra(f)if s==true then c4[f]=eb elseif s~=eb then c4[f]=nil;b.log(i(false,'Police'),v.title(v.Cities()[f])..i(false,': a new police chief, ')..j.chief(f)..i(false,', who knows nothing of the old envelopes.'))end
end
for f,z in pairs(j.roof)do if z.t<=F()or z.e~=j.epoch(f)then j.roof[f]=nil end end
for e,a in pairs(j.perm)do if a.t<=F()then j.perm[e]=nil end end
for e,N in pairs(j.deny)do if N<=F()then j.deny[e]=nil end end
local t=j.office()if not t then j.dirt=u(0,j.dirt-1);j.honor=0;return end
local k=t=='mayor'and Z.mayorCid or j.clerk().cid
local f3=0.5+j.law(k)/10
if j.st=='take'then
local n=j.income(k)g.cash=g.cash+n;if aa then aa.earned=(aa.earned or 0)+n end
j.honor=0
if t=='mayor'then E.susp,E.took=C(100,E.susp+3),E.took+n else j.dirt=C(100,j.dirt+3)end
elseif j.st=='honest'then
j.honor=j.honor+1
if t=='mayor'then E.susp=u(0,E.susp-1);if j.honor%2==0 then Z.changeApproval(k,1)end
else
j.dirt=u(0,j.dirt-2)if j.honor>=12 then
j.honor=0;local B=j.clerk();B.weeklyPay=O(B.weeklyPay*1.06);Z.addFame(k,4)
b.log(i(false,'Service'),i(false,'A rise for honest service: ')..b.dollars(B.weeklyPay)..i(false,' a week.'))end
end
else j.dirt=u(0,j.dirt-1)end
if t=='clerk'and j.dirt>8 and D(1000)<=j.dirt*2.2*f3 then
b.EduLaw.openCase(k,i(false,'Corruption'),60+j.dirt*2,30,7)b.Jobs.quit();j.dirt=0
aL(i(false,'An inspection found traces of bribes: you are dismissed and face a trial.'))return
end
if F()>=j.next and v.S(b.hero)==k then
local N=t=='mayor'and E.susp or j.dirt
local e=N>=22 and D(2)==1 and'g_black'or j.st=='honest'and D(4)==1 and'g_pie'or ct[D(#ct)]if e~=j.last and P.push(e,{c=k})then j.last=e;j.next=F()+18+D(16)end
end
end
local function bc(g,aa)if j.app and F()>=j.app.t then local y=j.answer();if aa and y and not aa.stopReason then aa.stopReason=y end end
end
local dG={'st','dirt','honor','next','know','fell','no','app','perm','deny','trail','last','ch','sack','roof'}h.reg('power',{reset=function()a7();j.last=nil end,week_end=bg,day_step=bc,extra=function()local a={};for Q,e in ipairs(dG)do a[e]=j[e]end;return a end,
setExtra=function(a)a7();for Q,e in ipairs(dG)do if a[e]~=nil then j[e]=a[e]end end end,deal_cards=function(as)if j.app then as[#as+1]={i(false,'Permit: an answer in days: ')..u(1,j.app.t-F()),function()j.pick={f=j.app.f,d=j.app.d};b.screen='permit'end}end
local t=j.office()if t then local y;for Q,s in ipairs(dL)do if s[1]==j.st then y=K(s[2])end end;as[#as+1]={i(false,'Service: ')..b.lower(y),b.go('stance')}end
local de=b.EduLaw.legalCase
if de and v.S(b.hero)==de.cid and Z.mayorCid~=de.cid then as[#as+1]={i(false,'Hush up the case through the mayor'),function()j.go({k='case'})end}end
end,screens={bribe=fl,permit=fs,stance=ft},})
end
do
local b=h.V
local G,C,u,O,_=h.math.fl,h.math.min,h.math.max,h.math.round,h.math.clamp
local i=b.L
local v,X,P,aN=b.World,b.Hero,b.Scene,b.EduLaw
local function K(x)return i(x[1],x[2])end
local function F()return b.elapsed or 0 end
local D=P.dice
local aO=12345
local function a5(az)aO=aO%44488*48271-aO//44488*3399;if aO<=0 then aO=aO+2147483647 end;aO=aO-(b.hr or 1)%100003;if aO<=0 then aO=aO+2147483646 end;return aO/2147483647*100<az end
local L={next=40,seen={},msg=nil}
b.Body=L
L.lot=a5
function L.die(c2,cF)local g=b.person
if not g or not g.alive then return end
g.alive,g.health,g.deathCause,g.deathNote=false,0,c2,cF
aN.checkDeathBio()end
local bS={heart={{false,'A weak heart'},{false,'short breath, a heavy chest'},1.2,25,nil,{false,'drops and rest'}},
tb={{false,'Tuberculosis'},{false,'a cough, fever in the evenings'},2,40,nil,{false,'treatment of the lungs'}},ulcer={{false,'A stomach ulcer'},{false,'pain on an empty stomach'},1.6,45,true,{false,'an operation'}},
tumor={{false,'A tumour'},{false,'losing weight for no reason'},4,80,true,{false,'an operation'}},sugar={{false,'Diabetes'},{false,'thirst and weakness'},2.6,22,nil,{false,'injections and a diet'}},
back={{false,'A bad back'},{false,'hard to straighten up in the morning'},0,15,nil,{false,'massage and mud baths'}},}L.AIL=bS
local eS={'heart','tb','ulcer','tumor','sugar','back'}local e1={{false,'early'},{false,'middle'},{false,'severe'}}
function L.yearly(g,e)local o,q=X.age(g),v.city(b.hero)local N=q and q.d or{}local cI,B=g.stress or 0,b.Jobs and b.Jobs.current
if e=='heart'then return(o<40 and 0.1 or o<55 and 0.9 or o<70 and 2.8 or 5)*(1+cI/60)elseif e=='tb'then return(b.year<1950 and 1.1 or 0.25)*((N.clean or 5)<=4 and 1.6 or 1)*(g.housing=='none'and 3 or 1)*(X.trait(g,'lungs')and 2 or 1)*((g.satiety or 60)<35 and 1.6 or 1)
elseif e=='ulcer'then return 0.9*(cI>50 and 2.5 or 1)*((g.satiety or 60)<40 and 2 or 1)elseif e=='tumor'then return(o<40 and 0.1 or o<60 and 0.9 or 2.6)*((N.clean or 5)<=3 and 1.5 or 1)elseif e=='sugar'then return o<40 and 0.12 or 1.1
else return(o>=50 and 3 or 0.4)+(B and B.load==3 and 2.5 or 0)end
end
function L.odds(e,y)local d=b.year
if e=='heart'then return 0,d<1950 and 65 or d<1980 and 80 or 93,0
elseif e=='tb'then if d<1946 then return 34-y*6,45,0 end;return 96-y*4,4,0
elseif e=='ulcer'then return d<1945 and 80 or 93,10,d<1930 and 6 or d<1945 and 3 or 1
elseif e=='tumor'then return _(O(50+(d-1930)*0.5-y*14),8,85),12,(d<1945 and 6 or 2)+y
elseif e=='sugar'then return 0,d<1923 and 35 or 95,0
else return 10,80,0 end
end
function L.find(g,e)for S,s in ipairs(g.ail or{})do if s.k==e then return s,S end end end
local function bZ(s)return(s.h or 0)>F()end
function L.catch(g,e)g.ail=g.ail or{};if not L.find(g,e)then g.ail[#g.ail+1]={k=e,s=1};b.dirty=true end end
function L.treat(...)return(h.F[5017]or h.cold(5017,function()return bS,h,L,aN,i,K,b,v,D,bZ,u,F end))(...)end
function L.price(e,y)return O(bS[e][4]*(0.7+y*0.3))end
function L.exam(...)return(h.F[5018]or h.cold(5018,function()return h,L,aN,i,b,v,F end))(...)end
local cb={leg={{false,'A broken leg'},7,2},arm={{false,'A broken arm'},6,2},head={{false,'Concussion'},2,2},burn={{false,'A burn'},3,1},cut={{false,'A deep wound'},3,1},ribs={{false,'Broken ribs'},4,1},
}function L.hurt(g,e,bP)local N=cb[e]if g.inj and g.inj.w>=N[2]then return end
g.inj={k=e,w=N[2]}g.health=u(8,g.health-8*N[3]);g.energy=u(5,g.energy-20)b.log(i(false,'Injury'),K(N[1])..'. '..(bP or''))return K(N[1])..'. '..(bP or'')end
function L.heal(...)return(h.F[5019]or h.cold(5019,function()return h,L,aN,i,b,v,u end))(...)end
local function fa(g,aa)local aL
local cC=aa and aa.loadToday
local eu=(g.energy or 50)<30 and 1.6 or 1
local B=b.Jobs and b.Jobs.current
if cC and cC>=2 and B and a5((cC==3 and 0.1 or 0.035)*eu*(b.Week.tempo=='hard'and 1.4 or 1)*(b.year<1950 and 1.2 or 0.8))then
if D(100)<=1 then return L.die('work',i(false,'The machine was not stopped in time. The shift was sent home.'))end
aL=L.hurt(g,({'arm','cut','burn','leg','ribs'})[D(5)],i(false,'It happened at work. The shop collected ')..b.dollars(B.weeklyPay)..'.')
g.cash=g.cash+B.weeklyPay
if b.Maim and D(100)<=(cC==3 and 7 or 4)then aL=b.Maim.give(g,g.inj and g.inj.k=='burn'and'eye'or g.inj and g.inj.k=='leg'and'leg'or'arm',i(false,'The machine was stopped a second too late.'))or aL end
end
local an,q=b.current(),v.city(b.hero)if(an==12 or an<=2)and b.heat(b.hero)<=2 and a5(0.03*eu*(X.age(g)>60 and 2.5 or 1))then
aL=L.hurt(g,D(2)==1 and'leg'or'arm',i(false,'Ice, a porch, three steps.'))end
if not b.Street and q and not q.ghost and q.d and q.d.safe<=4 and a5(0.02*(5-q.d.safe)*(b.Goods and b.Goods.has('safe')and 0.5 or 1))then
if D(100)<=3 then return L.die('crime',i(false,'A dark lane, two strangers. The witnesses saw nothing.'))end
local n=C(g.cash,10+G(g.cash*0.15));if n>120 then n=120 end
g.cash=g.cash-n
aL=L.hurt(g,D(2)==1 and'ribs'or'head',i(false,'You were beaten and robbed of ')..b.dollars(n)..'.')
end
if a5(0.0006)then
local y=({{false,'Lightning struck a tree. You were under it.'},{false,'A piece of ice fell off a roof. March.'},{false,'An iron, a gown, a wire. The neighbours checked theirs afterwards.'},{false,'The stove was shut too early, the fumes came in your sleep.'}})[D(4)]
return L.die('luck',K(y))end
return aL
end
function L.road(...)return(h.F[5020]or h.cold(5020,function()return L,i,b,D,a5 end))(...)end
function L.ageRisk(g)local o=X.age(g)return o<50 and 0 or C(60,1.5*1.1^(o-55)*(1.7-(g.health or 80)/130))end
function L.risk(...)return(h.F[5021]or h.cold(5021,function()return bS,L,i,K,b,v,bZ,C end))(...)end
local function bc(g,aa)if not g.alive then return end
if g.inj then g.energy=u(0,g.energy-5*cb[g.inj.k][3])end
for Q,s in ipairs(g.ail or{})do if s.s>=2 and not bZ(s)then g.energy=u(0,g.energy-(s.s==3 and 10 or 4))end end
if b.noEvents then return end
local y=fa(g,aa)if y and aa and not aa.stopReason then aa.stopReason=y end
end
local eD={'b_side','b_heart','b_gas','b_river','b_mush','b_dog','b_roof','b_bone'}
local function bg(g,aa)if not g.alive then return end
local function aL(y)b.log(i(false,'Health'),y);if aa and not aa.stopReason then aa.stopReason=y end end
local p=g.inj
if p then
if not p.c and(p.k=='cut'or p.k=='burn')and a5(b.year<1943 and 14 or 6)and(g.illness or 0)<2 then g.illness=2;aL(i(false,'The wound is infected. You need a doctor.'))
elseif b.Maim and not p.c and p.k=='cut'and(g.illness or 0)>=2 and a5(b.year<1943 and 16 or 5)then aL(b.Maim.give(g,D(2)==1 and'arm'or'leg',i(false,'The wound was neglected. The surgeon chose life.'))or'')end
p.w=p.w-1
if p.w<=0 then
g.inj=nil
if not p.c and(p.k=='leg'or p.k=='arm')and D(100)<=30 then
local n=p.k=='leg'and 2 or 3;g.stats[n]=u(1,g.stats[n]-1)aL(K(cb[p.k][1])..i(false,': it healed badly. ')..X.statNames()[n]..' -1.')else aL(K(cb[p.k][1])..i(false,': healed.'))end
end
end
if a5(L.ageRisk(g)/52)then
return L.die(X.age(g)>=65 and'age'or'heart',X.age(g)>=65 and i(false,'In your sleep, in your own bed. A cup of tea was left unfinished.')or i(false,'The heart stopped in the middle of an ordinary day.'))
end
if b.noEvents then return end
for Q,e in ipairs(eS)do if not L.find(g,e)and a5(L.yearly(g,e)/52)then L.catch(g,e)end end
for Q,s in ipairs(g.ail or{})do
local N=bS[s.k]if bZ(s)then
elseif s.s==3 then
g.health=u(5,g.health-1)if N[3]>0 and a5(N[3])then return L.die(s.k,i(false,'The illness outlived you, but not by much.'))end
elseif a5(s.k=='tumor'and 4 or 1.3)then
s.s=s.s+1;s.v=1
aL(K(N[1])..': '..K(N[2])..'. '..(s.s==3 and i(false,'This is now dangerous.')or i(false,'You should see a doctor.')))end
end
if F()>=L.next and v.S(b.hero)then
local w=L.find(g,'heart')local cf={}for Q,e in ipairs(eD)do if e=='b_side'and not L.seen[e]and D(4)==1 or e~='b_side'and(not L.seen[e]or F()-L.seen[e]>3650)then cf[#cf+1]=e end end
local e=w and w.s>=2 and not bZ(w)and D(3)==1 and'b_heart'or cf[1]and cf[D(#cf)]
if e=='b_heart'and not w and(X.age(g)<48 or D(3)>1)then e=nil end
if not e then L.next=F()+60 elseif P.push(e,{c=v.S(b.hero)})then L.seen[e]=F();L.next=F()+80+D(110)end
end
end
local function fh(o)local cI=o.c and aN.localClinicState(o.c);return cI=='open'end
local function ce(dj,c2,cF,c8,cK)return function(g,o)local n=type(dj)=='function'and dj(g,o)or dj
if D(100)<=n then L.die(c2,K(cF));return K(cF)end
return P.fx(g,type(c8)=='function'and c8(g,o)or c8,o)..(cK and' '..K(cK)or'')end
end
local function ge(e)return function(g)return L.hurt(g,e)or''end end
P.ext.hurt=function(g,x)return L.hurt(g,x)end
P.later('b_side b_heart b_gas b_river b_mush b_dog b_roof b_bone',110,function()return L,i,P,b,fh,D,ce,G,u end)local function by(...)return(h.F[5022]or h.cold(5022,function()return bS,L,X,cb,i,e1,K,b,v,bZ,C,F,O end))(...)end
h.reg('body',{reset=function()L.next,L.seen,L.msg=40,{},nil end,day_step=bc,week_end=bg,extra=function()return{n=L.next,l=L.seen,r=aO}end,setExtra=function(a)L.next,L.seen,L.msg=a.n or F()+20,type(a.l)=='table'and a.l or{},nil;aO=a.r or aO end,
screens={body=by},})
end
do
local b=h.V
local u,C,O,_=h.math.max,h.math.min,h.math.round,h.math.clamp
local i=b.L
local v,X,P=b.World,b.Hero,b.Scene
local D=P.dice
local function F()return b.elapsed or 0 end
local af={next=12,seen={}}b.Days=af
local function ew(n,ch,c_,fD,ff)
return function(g,o)local B=b.Jobs and b.Jobs.current
local x=n==0 and 3+X.craftLevel(g,B and B.craftId or 3)/12 or g.stats[n]local bL=D(11)<=x+1
local q=bL and fD or ff
return i(q[1],q[2])..' '..P.fx(g,bL and ch or c_,o)end
end
P.ext.skl=function(g,x)local B=b.Jobs and b.Jobs.current;if B then X.gainCraft(g,B.craftId or 3,x);return i(false,'Skill +')..x..'.'end end
P.ext.raise=function(g,x)local B=b.Jobs and b.Jobs.current
if B then B.basePay=(B.basePay or B.weeklyPay)+u(1,O(B.weeklyPay*x/100));B.weeklyPay=b.Jobs.effectivePay(g,B.basePay,B.craftId or 3);return i(false,'Pay is now ')..b.dollars(B.weeklyPay)..i(false,' a week.')end
end
P.ext.fine=function(g,x)local B=b.Jobs and b.Jobs.current;local n=C(g.cash,u(2,O((B and B.weeklyPay or 20)*x/100)));g.cash=g.cash-n;return i(false,'Docked ')..b.dollars(n)..'.'end
P.ext.bonus=function(g,x)local B=b.Jobs and b.Jobs.current;local n=u(2,O((B and B.weeklyPay or 20)*x/100));g.cash=g.cash+n;return i(false,'A bonus of ')..b.dollars(n)..'.'end
P.ext.sack=function()if b.Jobs.current then b.Jobs.quit();return i(false,'You are out of work. The days worked were paid.')end end
P.later('d_cow d_hail d_change d_queue d_press d_plan d_night d_hen d_dunce d_mother d_case d_rumor d_penny d_rider d_road d_salt d_wall d_wire d_bug d_sweep d_cut d_strike d_invent d_cat d_wallet d_lot d_photo d_noise d_old d_class',111,function()return i,P,b,D,u,ew end)local cd={[8]={'d_cow','d_hail'},[9]={'d_change','d_queue'},[12]={'d_night','d_hen'},[13]={'d_dunce','d_mother'},[14]={'d_case'},[15]={'d_rumor'},[11]={'d_penny'},
[19]={'d_rider','d_road'},[20]={'d_salt'},[21]={'d_wall'},[17]={'d_wire'},[18]={'d_wire'},[22]={'d_bug'},[10]={'d_sweep'},}for f=1,7 do cd[f]={'d_press','d_plan'}end
local e8={'d_cut','d_strike','d_invent'}local dM={'d_cat','d_wallet','d_lot','d_photo','d_noise','d_old','d_class'}
af.STREET,af.TRADE,af.try=dM,cd,ew
local function fJ(g,aa)local B=b.Jobs and b.Jobs.current
if not g.alive or b.noEvents or not B or(B.weeksWorked or 0)<8 or b.Trip and b.Trip.away()or(b.EduLaw.prisonDays or 0)>0 then return end
local dV=b.Civic.econState(v.Cities()[B.cid])
local az=({decline=25,stagnant=12,stable=5,boom=2})[dV.id]or 5
if(B.tier or 1)>=3 then az=az*0.6 end
if D(10000)>az*10 then return end
local n=B.weeklyPay
local y=i(false,'You were laid off: ')..(B.employer or'')..i(false,'. You got a week of pay, ')..b.dollars(n)..'.'
b.Jobs.quit();g.cash=g.cash+n;g.stress=C(100,(g.stress or 0)+10);af.off={B.cid,F()+(({decline=42,stagnant=28})[dV.id]or 14)}y=y..i(false,' Good posts in town are taken; for now there is only simple work.')
b.log(i(false,'Job'),y)if aa and not aa.stopReason then aa.stopReason=y end
end
function af.shut(k)return af.off and af.off[1]==k and F()<af.off[2]and af.off[2]-F()or nil end
local function bg(g,aa)fJ(g,aa)local k=v.S(b.hero)if not g.alive or F()<af.next or not k or(b.EduLaw.prisonDays or 0)>0 or P.q[1]or b.Trip and b.Trip.away()then return end
local B=b.Jobs and b.Jobs.current
local be={}local function cg(f2,n,fA)for Q,e in ipairs(f2 or{})do if(not af.seen[e]or F()-af.seen[e]>fA)and(not af.fits or af.fits(e))then for Q=1,n do be[#be+1]=e end end end end
if B then cg(cd[B.craftId or 3],5,400);if(B.weeksWorked or 0)>=8 then cg(e8,1,900)end end
cg(dM,1,900)local e=be[1]and be[D(#be)]if e and P.push(e,{c=k})then af.seen[e]=F()end
af.next=F()+9+D(14)end
h.reg('days',{reset=function()af.next,af.seen,af.off=12,{},nil end,week_end=bg,extra=function()return{n=af.next,s=af.seen,o=af.off}end,setExtra=function(a)af.next,af.seen,af.off=a.n or 0,a.s or{},a.o end})
end
do
local b=h.V
local G,C,u,O,_,bx=h.math.fl,h.math.min,h.math.max,h.math.round,h.math.clamp,h.math.abs
local i=b.L
local v,X,P,ag,aq=b.World,b.Hero,b.Scene,b.Jobs,b.Transit
local D=P.dice
local function K(x)return i(x[1],x[2])end
local function F()return b.elapsed or 0 end
local M={cur=nil,km=0,n=0,best=0}b.Runs=M
local eO={[32]='lorry',[33]='bus',[35]='train',[36]='train',[60]='plane'}local b7={[12]={false,'a patient in a village, the roads are washed out'},[15]={false,'they saw something the telephone does not believe'},[17]={false,'a village sits without light'},[18]={false,'a village sits without water'},[24]={false,'something is missing and all point at each other'},[6]={false,'a tractor stopped in mid-field'},[14]={false,'two brothers divide one cow'}}
local eP={call={false,'The tools are whole'},lorry={false,'Load'},bus={false,'Happy riders'},train={false,'The train is whole'},plane={false,'Happy riders'}}local dz={{false,'flour'},{false,'bricks'},{false,'crockery'},{false,'apples'},{false,'a grand piano'},{false,'glass'},{false,'mail'},{false,'furniture'}}
local cv={{false,'clear'},{false,'rain'},{false,'fog'},{false,'snow'},{false,'ice'}}local a_={NAME=cv,SLOW={1,1.1,1.15,1.3,1.2},ADD={0,4,6,8,11},FAST={1.4,2.3,2.7,2.9,3.8}}b.Sky=a_
function a_.make(A)local ac,aK,l={},0,1
for S=1,#A do
if aK==0 then
local q,z,cM=b.heat(A[S]),D(10),l
if z<=4 then l=1 elseif q<=-4 then l=z<=8 and 4 or z==9 and 5 or 3 elseif q<=2 then l=z<=7 and 5 or z<=9 and 4 or 3 else l=z<=8 and 2 or 3 end
if l==cM and l>1 then l=1 end
aK=(l==1 and 2 or 1)+D(3)end
ac[S]=l;aK=aK-1
end
return ac
end
function a_.ahead(dn,S)local l,n=dn[S]or 1,0
while dn[S+n]==l do n=n+1 end
local ec=dn[S+n]return K(cv[l])..i(false,', squares: ')..u(1,n)..(ec and i(false,', then ')..K(cv[ec])or i(false,', to the very end'))end
function a_.paint(l,dv,bo)
if l==1 or b.dry then return end
local e=0
for d=dv+14,bo-16,l==3 and 22 or 40 do
e=e+1
for a=14+e*23%46,466,l==3 and 116 or 58 do
if l==2 then b.line(a,d,a-6,d+13)elseif l==3 then b.line(a,d,C(474,a+70),d)elseif l==4 then b.line(a-4,d,a+4,d);b.line(a,d-4,a,d+4)else b.line(a-5,d+3,a,d-4);b.line(a,d-4,a+5,d+3);b.line(a+5,d+3,a-5,d+3)end
end
end
end
function M.mode()local B=ag.current;return B and(eO[B.roleId]or b7[B.craftId]and(B.tier or 1)>=2 and'call')end
function M.away()return M.cur~=nil and M.cur.at~=nil and v.S(b.hero)==M.cur.to end
function M.grade()return 1+C(3,G(M.n/6))end
local function ez(...)return(h.F[5023]or h.cold(5023,function()return b,v,bx,u,O end))(...)end
M.ways=ez
local function fP(an)local d3=b.year>=1955;return an=='plane'and 0.14 or an=='train'and(d3 and 0.3 or 0.42)or d3 and 0.42 or 0.65 end
function M.offers(...)return(h.F[5024]or h.cold(5024,function()return dz,ag,M,b,G,u,C,F,fP,O,ez end))(...)end
local function cJ(...)return(h.F[5025]or h.cold(5025,function()return b,v,G end))(...)end
local function du(f)if f.q then f.sky=f.sky or a_.make(f.path);f.wx=f.sky[f.i]or 1;return end
local w=f.path[C(#f.path,G((f.i-0.5)*#f.path/f.n)+1)]local z=D(10)f.wx=z<=5 and 1 or b.heat(w)<=0 and 4 or z<=8 and 2 or 3
if f.m=='plane'then f.wind={D(5)-3,D(5)-3,D(5)-3}end
end
local function dr(f)if not f.q then return end
f.sky=a_.make(f.path)local bH,bO=f.hrs*60/f.n,0
for S=1,f.n do bO=bO+bH*a_.SLOW[f.sky[S]]end
f.plan,f.t0,f.used=O(bO*0.94+4),f.clock,0
end
function M.spare(f)local bH,bO=f.hrs*60/f.n,0
for S=f.i,f.over and 0 or f.n do bO=bO+bH*a_.SLOW[f.sky[S]or 1]end
return O(f.plan-f.used-bO)end
local function cD(f,q)f.late=f.late+q;f.used=f.used+q;f.clock=f.clock+q/60 end
M.lose=cD
function M.start(...)return(h.F[5026]or h.cold(5026,function()return h,ag,i,M,b,v,_,D,C,F,O,dr,du end))(...)end
local b8={call={{{false,'The footbridge is gone. An old man on the far bank shows where not to drown.'},{{false,'Ford it where he points'},{t=10,l=-8,m=5},{false,'You did not drown. The old man took off his cap: he had not been sure.'}},{{false,'Go round'},{t=45,z=5},{false,'The detour was drawn by someone who never drove it.'}}},
{{false,'The whole village waits at the gate with an accordion. They seem to take you for someone else.'},{{false,'Make a speech'},{t=15,f=4,m=12},{false,'They clapped. The real inspector came an hour later and got no music.'}},{{false,'Own up'},{m=3},{false,'They were sorry but gave you the pie.'}}},
{{false,'Two signs at the fork, both point one way but name different villages.'},{{false,'Follow the poles'},{t=5},{false,'Poles do not lie, they have no reason to.'}},{{false,'Ask the shepherd'},{t=15,m=6},{false,'The shepherd told you the road, the weather and his first love.'}}},
{{false,'A woman with a basket asks for a lift. Somebody is breathing in the basket.'},{{false,'Give a lift'},{c=1,m=8},{false,'It was a goose. It was going to a wedding and did not yet know as what.'}},{{false,'No room'},{m=-3},{false,'The basket looked after you.'}}},
},lorry={{{false,'A man with a goat is thumbing a lift. The goat eyes your load with interest.'},{{false,'Take both'},{c=2,l=-6,m=8},{false,'He paid in milk and two dollars. The goat tried the invoice.'}},{{false,'Drive on'},{},{false,'The goat stood in the mirror for a long time.'}}},
{{false,'The canvas is flapping: a rope has snapped. Ten minutes to the rain.'},{{false,'Tie the load again'},{t=25,z=4},{false,'The knot was such that they sawed it off at the store.'}},{{false,'I will make it'},{l=-18},{false,'You did not. The upper row is washed now.'}}},
{{false,'The hairpin bend is ahead. An old driver advises the low way, through the meadow.'},{{false,'Through the meadow'},{t=-20,l=-8},{false,'A short cut. The meadow rattled the doors.'}},{{false,'The bend, carefully'},{t=15,z=5},{false,'You took it inch by inch, and a shepherd clapped.'}}},
{{false,'A lorry like yours has stalled. Its owner lies under it and sings.'},{{false,'Help'},{t=35,z=6,f=4,m=8,k=1},{false,'You got it going together. You know the song now too.'}},{{false,'Honk and pass'},{m=-4},{false,'He waved a spanner. Kindly or not is unclear.'}}},
},bus={{{false,'A man with a cake is running to the stop. The riders look at the clock.'},{{false,'Wait'},{t=8,l=8,m=5},{false,'He made it. The cake was shared by the whole bus.'}},{{false,'Close the doors'},{l=-6},{false,'He took the next one. The cake did not.'}}},
{{false,'Two riders quarrel over a window: one is cold, one is stuffy. Parties are forming.'},{{false,'Move one to the front'},{l=8,z=2},{false,'Now he calls the stops. Louder than you.'}},{{false,'"I am driving, do not disturb"'},{l=-12},{false,'The window went up and down to the terminus.'}}},
{{false,'A woman at the back is unwell: the baby was due on Saturday and has begun now.'},{{false,'Off the route, to the nearest hospital'},{t=35,f=10,l=12,m=14},{false,'You made it. They named the boy after the route number, then thought better.'}},{{false,'Ask for a doctor on board'},{t=12,l=4,z=6},{false,'There was a vet. He said the principle is the same.'}}},
{{false,'A boy rides with no ticket and no grown-ups. "To my granny, she knows."'},{{false,'Take him and see to it'},{t=10,f=3,m=8},{false,'Granny did not know. But she fed you.'}},{{false,'Hand him to the stationmaster'},{m=-3},{false,'The stationmaster taught him dominoes.'}}},
},train={{{false,'A cow on the rails. The whistle did not convince her.'},{{false,'Brake'},{t=12,z=3},{false,'You stopped two yards away. The cow finished reading the sign and left.'}},{{false,'Another whistle and steam'},{l=-7,m=3},{false,'The cow left, offended. The soup fell in the dining car.'}}},
{{false,'The signal is at danger, but by the clock the line is clear. The telephone in the box is silent.'},{{false,'Wait'},{t=25},{false,'Twenty minutes later a train that was not in the timetable went by.'}},{{false,'Creep on sight'},{t=8,r=12,z=8},{false,'You passed. The signalman slept with a flag under his cheek.'}}},
{{false,'A hot axle box: smoke under the third carriage and a smell of fried eggs.'},{{false,'Stop and oil it'},{t=22,z=4,k=1},{false,'There really were eggs, the guard was frying them. But the box was hot too.'}},{{false,'Make it to the station'},{l=-20,r=5},{false,'You made it on three wheels and a word of honour.'}}},
{{false,'A girl waves at the crossing: her groom is on the train and he forgot the ring.'},{{false,'Slow down'},{t=6,m=12,f=3},{false,'The ring was handed over on the move, on a poker.'}},{{false,'Against the rules'},{m=-6},{false,'The groom got off at the next stop and walked back.'}}},
},plane={{{false,'The left engine sneezed and fell to thinking. The oil needle creeps down.'},{{false,'Throttle back and spare it'},{t=15,z=6},{false,'The engine got there on its honour and kind words.'}},{{false,'Keep going'},{r=10,fu=-8},{false,'The needle tired before the engine.'}}},
{{false,'A passenger asks to see his house from above. "That one, with the red roof." There are forty.'},{{false,'Circle once'},{t=8,l=10,fu=-6,m=8},{false,'A wife waved a tablecloth. Not his wife, but nice.'}},{{false,'Keep the course'},{l=-3},{false,'He waved at every roof in turn.'}}},
{{false,'A flock of geese at the same height and, it seems, on the same timetable.'},{{false,'Go above'},{fu=-7,z=3},{false,'The leader nodded. Or so it seemed.'}},{{false,'Slip under them'},{r=8,t=-4},{false,'You passed. One review was left on the windscreen.'}}},
{{false,'The radio says: fog is closing the airfield, in an hour only birds will land.'},{{false,'Speed up to be in time'},{t=-15,fu=-12,z=5},{false,'Ten minutes ahead of the birds.'}},{{false,'Fly on instruments'},{z=12,k=2},{false,'The instruments argued, you went by majority.'}}},
},}M.EV=b8
M.EV=b8
local e5={call={{false,'You sank to the axles. A horse named Minister pulled you out.'},{false,'The silencer fell off. Now they hear you coming.'},{false,'A flat tyre by the graveyard. The keeper lent a pump.'}},
lorry={{false,'A puncture. The spare is sad too, but it holds.'},{false,'The pit was deeper than the puddle promised.'},{false,'You skidded, spun and stopped straight. The load disagrees.'}},
bus={{false,'A flat tyre. The riders got out to give advice.'},{false,'A sharp stop. A bag of eggs travelled the whole bus.'},{false,'The radiator boiled. Hot water was offered to all.'}},
train={{false,'The wheels slipped. You put down sand and went on.'},{false,'The coupling jerked. The second carriage now knows it is second.'},{false,'A branch on the line. The whole crew sawed it.'}},
plane={{false,'An air pocket. The tea went up, and so did the hats.'},{false,'Ice on the edge of the wing. The plane grew heavy and silent.'},{false,'Rough air. The passengers made friends.'}},
}local function bk(...)return(h.F[5027]or h.cold(5027,function()return X,ag,M,b,_,D,u end))(...)end
function M.crash(...)return(h.F[5028]or h.cold(5028,function()return i,M,b,D,u end))(...)end
function M.risk(...)return(h.F[5029]or h.cold(5029,function()return X,ag,a_,b,_,u,O,cJ end))(...)end
function M.here(f)if not f.q then return cJ(f).town end
local w=f.path[f.i];local q=w and w>=1 and w<=b.totalHex and v.S(w)return q and q~=f.h and q~=f.to and not v.Cities()[q].ghost and q or nil
end
function M.minutes(f,e)local bH=f.hrs*60/f.n
if f.q then return bH*({1.3,1,0.74})[e]*a_.SLOW[f.wx or 1]*(f.m=='train'and f.st<15 and 1.4 or 1)end
if f.m=='plane'then return O(bH*(1-f.wind[e]*0.1))end
return O(bH*({1.25,1,0.8})[e]*(f.m=='train'and f.st<15 and 1.4 or 1))end
function M.go(...)return(h.F[5030]or h.cold(5030,function()return h,b8,i,M,K,e5,b,v,_,D,cD,u,C,O,cJ,du end))(...)end
function M.halt(...)return(h.F[5031]or h.cold(5031,function()return h,i,M,b,_,D,bk,u,C end))(...)end
function M.fill(...)return(h.F[5032]or h.cold(5032,function()return h,i,M,b,bk end))(...)end
function M.onward()local f=M.cur
if not f or not f.q or f.ev or f.fin then return false end
local gc=f.wx
for Q=1,80 do
if not M.go(f.sp or 2)then break end
if M.cur~=f or f.broken or f.at or f.ev or f.fin or f.over or f.msg or f.wx~=gc or f.z>=60 or f.fuel<20 or f.m=='train'and b.year<1956 and f.st<25 or M.here(f)then break end
b.pause(1)end
return true
end
function M.answer(e)local f=M.cur
local s=f and f.ev and b8[f.m][f.ev]if not s then return false end
return h.tx(function()f.ev=nil;f.msg=K(s[e+1][3]);bk(f,s[e+1][2]);return true end)end
function M.brake(...)return(h.F[5033]or h.cold(5033,function()return h,i,M,b,_,D,cD,u,C,O end))(...)end
function M.land(...)return(h.F[5034]or h.cold(5034,function()return h,i,M,b,D,u,C end))(...)end
function M.arrive(...)return(h.F[5035]or h.cold(5035,function()return X,ag,i,eP,M,K,aq,b,v,_,G,u,C,F,O end))(...)end
function M.home(...)return(h.F[5036]or h.cold(5036,function()return h,i,M,b,D,u,dr,du end))(...)end
function M.locked()return M.cur~=nil and not M.cur.at end
local function fV(...)return(h.F[5037]or h.cold(5037,function()return a_,b,v,G,u,C end))(...)end
local function fC(a,d,fH,x)
b.text(a,d,fH,150,15);b.box(a+136,d+2,84,12);if x>0 then b.ink(a+138,d+4,G(80*C(100,x)/100),8)end
end
local function fi(f)local w=G(f.clock)%24;local an=G(f.clock*60)%60;return(w<10 and'0'or'')..w..':'..(an<10 and'0'or'')..an end
local e0={{false,'Slow'},{false,'Steady'},{false,'Fast'}}
local eI={{false,'Low'},{false,'In cloud'},{false,'Above'}}local eX={{false,'from the north'},{false,'from the east'},{false,'from the south'},{false,'from the west'}}local function by(...)return(h.F[5038]or h.cold(5038,function()return h,b7,dz,b8,eI,ag,i,M,eX,e0,a_,K,b,v,cv,bx,fi,G,fC,cD,u,O,fV,cJ end))(...)end
b.Rules.add('run',{false,'A run'},
{false,'Bring the run to its place whole and by the hour set: a lorry, a bus, a train or a plane. Every square of the map is your move.'},
{false,'Choose a speed on every square. The weather is seen ahead: make up time on clear stretches, slow down on ice and in fog, where haste ends in a ditch. "To spare" tells whether a steady pace is enough. "Stop" takes off tiredness, towns sell petrol, a bus changes its riders. If you break down, mend it or pay a mechanic.'},
{false,'The pay depends on the hour and on the state of what you bring. Two hours late eats nearly all of it.'})h.reg('runs',{reset=function()M.cur,M.km,M.n,M.best,M.last,M.day,M.rest=nil,0,0,0,nil,nil,0 end,
extra=function()return{c=M.cur,km=M.km,n=M.n,b=M.best,r=M.rest}end,setExtra=function(a)M.cur,M.km,M.n,M.best,M.rest=a.c,a.km or 0,a.n or 0,a.b or 0,a.r or 0;local f=M.cur;if f and f.q and not f.plan then f.late=0;f.sky=nil;dr(f);f.i=1 end end,day_step=function()local f=M.cur;if f and f.at and(not ag.current or ag.current.cid~=f.h or ag.current.leaveUntil and F()>ag.current.leaveUntil)then M.cur=nil;b.Items.onHexEnter(b.hero)end end,
deal_cards=function(as)if M.cur then as[#as+1]={i(false,'A run: go back to ')..v.title(v.Cities()[M.cur.h]),b.go('run')}elseif M.mode()and v.S(b.hero)==ag.current.cid then if M.mode()~='call'then as[#as+1]={i(false,'Take a run'),b.go('run')}elseif F()>=(M.rest or 0)and#M.offers()>0 then as[#as+1]={i(false,'A village is waiting for you'),b.go('run')}end end
end,screens={run=by},})
end
do
local b=h.V
local G,C,u,O,_,bx=h.math.fl,h.math.min,h.math.max,h.math.round,h.math.clamp,h.math.abs
local i=b.L
local v,X,P,ag=b.World,b.Hero,b.Scene,b.Jobs
local D=P.dice
local function K(x)return i(x[1],x[2])end
local function F()return b.elapsed or 0 end
local I={cur=nil,next=10,last=-9,n=0,three=0,log={}}b.Hands=I
local dy={'lathe','lathe','lathe','lathe','lathe','lathe','lathe','field','till','field','ledger','dx','ledger','truth','truth','ledger','pipes','pipes','lathe','order','lathe','pipes','order','truth','tune','seek'}
local dJ={[96]='till',[98]='till',[99]='quiz',[100]='quiz',[106]='order',[112]='quiz',[16]='quiz',[80]='quiz',[81]='quiz',[84]='order',[87]='quiz',[92]='seek',[61]='seek',[62]='seek',[63]='seek',[82]='dx',[86]='tune',[90]='ledger',[77]='quiz',[14]='cut',[15]='cut',[13]='dx',[54]='scale',[55]='scale',[56]='scale',[42]='pipes',[64]='pipes',[50]='order',[34]='pipes',[53]='truth',[65]='order',[57]='ledger'}
I.BY,I.ROLE=dy,dJ
function I.kind(B)return B and(dJ[B.roleId]or dy[B.craftId or 3])end
function I.pick(B)local e=I.kind(B)if e=='cut'then return({'cut','dx','cut','scale'})[D(4)]elseif e=='dx'then return D(2)==1 and'dx'or'scale'elseif e=='scale'and B.roleId==55 then return D(2)==1 and'dx'or'scale'end
if e=='motor'or e=='wheel'then if b.year<1912 then return'load'end;return D(3)==1 and(e=='motor'and'wheel'or'motor')or e end
if e=='wire'and b.year<1890 then return'pipes'end
if I.more and I.more[e]then return I.more[e](B)end
return e
end
local function d5()local B=ag.current;local n=X.craftLevel(b.person,B and B.craftId or 3);return n<30 and 1 or n<60 and 2 or 3 end
local ai={}I.G=ai
local function a3(...)return(h.F[5039]or h.cold(5039,function()return ai,I,X,ag,i,K,b,D,u,C,F,O end))(...)end
local function W(a,d,z,m)for e=-z,z,2 do local l=G(m(e));if l>0 then b.ink(a-l,d+e,l*2+1,2)end end end
local function bq(bs)return function()h.tx(function()bs(I.cur);return true end)end end
I.finish,I.act=a3,bq
local eY={{{false,'clear'},{false,'rattling'},{false,'a murmur in the heart'}},{{'36,6','98.6'},{'37,5','99.5'},{'39,4','103'}},{{false,'soft'},{false,'sore on the right'},{false,'sore in the pit'}},
{{false,'normal'},{false,'inflammation'},{false,'low iron'}},{{false,'as usual'},{false,'red'},{false,'a white coating'}},{{false,'eats as everybody'},{false,'mushrooms yesterday'},{false,'nothing but rusks'}},
}local ca={{{false,'A cold'},1,2,1,1,2,1},{{false,'Pneumonia'},2,3,1,2,1,1},{{false,'Tonsillitis'},1,3,1,2,3,1},{{false,'Appendicitis'},1,2,2,2,1,1},{{false,'Poisoning'},1,2,3,1,1,2},{{false,'Anaemia'},3,1,1,3,1,3},{{false,'A stomach ulcer'},1,1,3,3,1,3},{{false,'A weak heart'},3,1,1,1,1,1},{{false,'Overwork'},1,1,1,1,1,1},{{false,'Bronchitis'},2,2,1,2,2,1},
}I.ILL=ca
ai.dx={name={false,'Seeing a patient'}}function ai.dx.new(f,aR)f.ill,f.seen,f.max,f.who=D(#ca),{},aR==1 and 4 or 3,D(900)local t,cn={f.ill},{[f.ill]=true}while#t<5 do local e=D(#ca);if not cn[e]then cn[e]=true;t[#t+1]=e end end
table.sort(t);f.o=t
end
local function fd(f)local d=72
for Q,S in ipairs(f.o)do
local y=''for e=1,6 do local n=ca[S][e+1];if n>1 then y=y..(y~=''and', 'or'')..K(eY[e][n])end end
b.bold(16,d,K(ca[S][1]),448,20)d=b.wrap(y==''and i(false,'everything else is normal')or y,d+26,444,21,3)+12
end
b.btn(8,622,464,60,i(false,'Back to the patient'),bq(function()f.book=nil end))end
local dB={{false,'soda'},{false,'aspirin'},{false,'quinine'},{false,'mint'},{false,'sulphur'},{false,'zinc'}}ai.scale={name={false,'A medicine by prescription'}}
function ai.scale.new(f,aR)f.w=aR==1 and{1,3,9}or{1,3,9,27}f.need,f.drug,f.i,f.l,f.r,f.miss={},{},1,{},{},0
for e=1,3 do f.need[e]=1+D(aR==1 and 12 or 39);f.drug[e]=(D(2)+(e-1)*2-1)%#dB+1 end
for e=1,#f.w do f.l[e],f.r[e]=false,false end
end
I.DRUG=dB
ai.pipes={name={false,'The network'}}local cR,cS={0,1,0,-1},{-1,0,1,0}local function er(an,n)for Q=1,n do an=((an<<1)&15)|(an>>3)end;return an end
function ai.pipes.new(...)return(h.F[5040]or h.cold(5040,function()return cR,cS,bx,D,G,er end))(...)end
function ai.pipes.lit(f)local l,w,ck,p,e=f.w,f.h,{},{},1
if f.m[1]&8~=0 then p[1]=1;ck[1]=true end
while e<=#p do
local S=p[e];e=e+1
for N=1,4 do if f.m[S]&(1<<(N-1))~=0 then
local a,d=(S-1)%l+cR[N],G((S-1)/l)+cS[N];local B=1+a+d*l
if a>=0 and a<l and d>=0 and d<w and not ck[B]and f.m[B]&(1<<((N+1)%4))~=0 then ck[B]=true;p[#p+1]=B end
end end
end
return ck,ck[l*w]and f.m[l*w]&2~=0
end
function ai.pipes.draw(...)return(h.F[5041]or h.cold(5041,function()return ai,i,b,bq,a3,G,C,er end))(...)end
ai.lathe={name={false,'An exact part'}}local e3={{{false,'Scraper'},{false,'Cutter'},{false,'Sandpaper'}},{{false,'Big shears'},{false,'Scissors'},{false,'A blade'}},{{false,'Roughing tool'},{false,'Finishing tool'},{false,'Grinding'}},{{false,'Axe'},{false,'Plane'},{false,'Sandpaper'}}}
local eV={1,2,3,4,3,3,3,[19]=3,[21]=4}function ai.lathe.new(f,aR)f.over,f.size,f.n,f.max,f.a=26+D(22),40+D(50),0,9-aR,f.gig and aR or d5()end
function ai.lathe.draw(...)return(h.F[5042]or h.cold(5042,function()return ag,i,eV,K,e3,b,bq,D,a3,G,u end))(...)end
local cQ={1,5,10,25,50,100,200}local dx={{false,'A lady with a lapdog'},{false,'A boy with a note'},{false,'A sailor'},{false,'An old man who counts aloud'},{false,'A schoolmistress'}}
ai.till={name={false,'The queue at the till'}}local function fw(n)local e=0;for S=#cQ,1,-1 do e=e+n//cQ[S];n=n%cQ[S]end;return e end
local function fM(n)return'$'..n//100 ..'.'..(n%100<10 and'0'or'')..n%100 end
function ai.till.new(f,aR)f.i,f.q,f.put,f.bad,f.more=1,{},{},0,0;for e=1,3 do local bN=aR==1 and D(38)*5 or D(380);f.q[e]={bN,bN<=100 and(D(2)==1 and 100 or 200)or bN<=200 and 200 or 500,D(#dx)}end end
I.BUYER=dx
function I.change(...)return(h.F[5043]or h.cold(5043,function()return i,fw,a3,fM end))(...)end
local eN={{false,'Borscht'},{false,'Cutlet'},{false,'Pancakes'},{false,'Fish soup'},{false,'Goulash'},{false,'Porridge'},{false,'Pie'},{false,'Tea'},{false,'Jelly'}}local eT={{false,'Titles'},{false,'The chase'},{false,'The kiss'},{false,'The duel'},{false,'The wedding'},{false,'The train'},{false,'The storm'},{false,'Tears'},{false,'The end'}}
ai.order={name={false,'Everything in order'}}function ai.order.new(f,aR)f.s,f.put={},{};local cn={};while#f.s<3+aR do local e=D(9);if not cn[e]then cn[e]=true;f.s[#f.s+1]=e end end end
function ai.order.draw(...)return(h.F[5044]or h.cold(5044,function()return ag,i,eN,eT,K,b,bq,a3,G end))(...)end
local cX={{false,'The cook'},{false,'The watchman'},{false,'The driver'},{false,'The seamstress'}}ai.truth={name={false,'Testimonies'}}local function ev(f,bv)local n=0;for e=1,4 do local y=f.s[e];local x;if y[1]==1 then x=bv==y[2]elseif y[1]==2 then x=bv~=y[2]else x=bv==y[2]or bv==y[3]end;if x then n=n+1 end end;return n end
I.truths=ev
function ai.truth.new(...)return(h.F[5045]or h.cold(5045,function()return D,ev end))(...)end
local eM={{false,'the samovar'},{false,'the club\'s cash box'},{false,'a pedigree cock'},{false,'the Town Hall seal'}}
function ai.truth.draw(...)return(h.F[5046]or h.cold(5046,function()return i,eM,K,b,cX,bq,a3 end))(...)end
ai.field={name={false,'In one pass'}}function ai.field.new(...)return(h.F[5047]or h.cold(5047,function()return cR,cS,b,D,G end))(...)end
function I.pass(...)return(h.F[5048]or h.cold(5048,function()return i,b,bx,a3,G end))(...)end
ai.seek={name={false,'The search'}}function ai.seek.new(f,aR)f.w=5+(aR>1 and 1 or 0);f.x,f.y,f.t,f.left,f.n=D(f.w),D(f.w),{},6-G(aR/3),0 end
function I.dig(f,o,r)local N=bx(o-f.x)+bx(r-f.y);f.t[o*10+r]=N;f.n=f.n+1;f.left=f.left-1
if N==0 then a3(f.n<=4 and 3 or f.left>=1 and 2 or 1,i(false,'Here it is. It lay and kept silent, as always.'))elseif f.left<=0 then a3(0,i(false,'Evening. It was where you had your lunch.'))end
end
function I.gig(e,c)if I.cur and not I.cur.stars then b.err=i(false,'First finish what you began.');b.screen='hands';return false end
local f={k=e,gig=c,day=F(),z=3}I.cur=f;ai[e].new(f,c.lv or 1);b.screen='hands'return true
end
function I.start(e)
local B=ag.current
e=e or I.pick(B)if not e or I.cur and not I.cur.stars then return false end
local f={k=e,z=3}I.cur=f;ai[e].new(f,d5());I.last=F();I.next=F()+14+D(14)b.screen='hands'return true
end
function I.ready()local B=ag.current;return B and I.kind(B)and v.S(b.hero)==B.cid and F()-I.last>=7 end
function I.take()if I.cur and not I.cur.stars then b.screen='hands';return true end
if not I.ready()then b.err=i(false,'A hard task is given once a week. The next one in days: ')..u(1,7-(F()-I.last))..'.';return false end
if b.person.energy<20 then b.err=i(false,'Your hands do not obey: you need 20 energy.');return false end
return h.tx(function()b.person.energy=b.person.energy-8;return I.start()end)end
local function by()local f=I.cur
if not f then b.screen=v.S(b.hero)and'place'or'map';return end
local c=ai[f.k]b.header(K(c.name),f.gig and b.Gigs.title(f)or ag.current and ag.current.posTitle or nil)if f.stars then
b.Pen.seal(f.stars,f.quit and i(false,'You stepped back')or nil)local d=b.wrap(f.text,330,444,28,5)+12
b.wrap(f.gain,d,444,24,4)b.btn(8,560,464,70,i(false,'Go on'),function()local dY=f.gig;I.cur=nil;if dY then b.Gigs.leave(dY)elseif b.Runs and b.Runs.cur and b.Runs.cur.at then b.screen='run'elseif I.back=='week'then I.back=nil;P.close()else b.screen='jobs'end end)
return
end
if not f.seenHow then
b.Rules.page(f.k,78,540)b.btn(8,548,464,70,f.was and i(false,'Go on playing')or i(false,'Begin'),bq(function()f.seenHow,f.was=1,1 end))if f.gig and not f.gig.dark and not f.gig.hard and not f.was then b.btn(8,624,464,54,i(false,'Do it like everybody, no game'),bq(function()a3(1,i(false,'Done without shine, but done. Your back confirms it.'))end))end
return
end
if f.book then return fd(f)end
c.draw(f,72)if I.cur==f and not f.stars then b.Rules.mark(f.k,(c.at or{438,64})[1],(c.at or{438,64})[2],bq(function()f.seenHow=nil end))end
end
I.drawing=by
P.later('hand_call',112,function()return I,i,P end)
local b7={tune={false,'You play in an hour and the notes have just come. Wet.'},quiz={false,'Six guests stand in the doorway, each with a condition on where to sit.'},seek={false,'The plot is large and the day is short. Search with wit.'},
cut={false,'A patient was brought in. There is one surgeon, and it is you.'},dx={false,'A patient has sat in the corridor for two hours and nobody can tell what is wrong.'},scale={false,'The prescription is tricky, the chemist is on leave, the patient waits.'},
pipes={false,'There is a break somewhere, half the house is cut off. There is a plan, but a kettle stood on it.'},lathe={false,'One part is needed, but an exact one. There is also one blank.'},till={false,'The cashier is ill, the queue is not.'},
ledger={false,'Three sheets on the desk, and something is wrong in each. They are due by evening.'},order={false,'Rush hour, everybody talks at once, no time to write.'},truth={false,'Four people say four things, and all have honest eyes.'},field={false,'Everything must be covered before dark without a wasted step.'}}
local dN={tune={false,'That melody is whistled under your window. Almost right.'},quiz={false,'Two from that seating got married. You are invited to the wedding, to seat the guests.'},seek={false,'Your find stands under glass. Your name is smaller than the inventory number.'},
cut={false,'A man with a stick stands under the window. You sewed him up. He brought a fish and the scar, to show.'},dx={false,'A former patient met you in the street and breathed deep and clear for all to see.'},scale={false,'The old lady your powder helped now treats her neighbour, the cat and rheumatism with it.'},
pipes={false,'The tenants of the house you repaired named a tap after you. It does not drip.'},lathe={false,'Your piece was brought back. Not broken: they want another just like it, for the son.'},till={false,'The lady with the lapdog found you to say it was right to the cent, and she counted twice.'},
ledger={false,'The audit looked for a mistake for three days and found none. The auditor was hurt and shook your hand.'},order={false,'The guests still retell that evening. Each time you grow taller in it.'},truth={false,'The one you cleared sent a postcard. "Out walking. Thank you."'},field={false,'People came from the next district to see your work. They stood in silence, then asked to see it again.'}}
P.later('hand_thanks hand_claim',113,function()return P end)I.CALL,I.THANKS=b7,dN
local function bg(g)
for e=#I.log,1,-1 do local s=I.log[e]if F()>=s.d and g.alive and not b.noEvents and not P.q[1]and(s.s==3 or ag.current)then table.remove(I.log,e);P.push(s.s==3 and'hand_thanks'or'hand_claim',{n=K(dN[s.k])});break end
end
local B=ag.current
if not(I.cur and I.cur.gig)and(not B or I.cur and F()-I.last>13)then I.cur=nil end
if not g.alive or b.noEvents or not B or F()<I.next or P.q[1]or not I.ready()or(B.weeksWorked or 0)<1 or(g.illness or 0)>1 or b.Trip and b.Trip.away()or I.cur then return end
local e=I.pick(B)if e and P.push('hand_call',{k=e,n=K(b7[e])})then I.next=F()+O((28+D(21))*C(3,1+I.n/15))end
end
h.reg('hands',{reset=function()I.cur,I.next,I.last,I.n,I.three,I.back,I.log,I.kept=nil,10,-9,0,0,nil,{},nil end,week_end=bg,extra=function()return{c=I.cur,n=I.next,l=I.last,k=I.n,t=I.three,g=I.log,kp=I.kept}end,setExtra=function(a)I.kept=a.kp;I.cur,I.next,I.last,I.n,I.three,I.log=a.c,a.n or F()+5,a.l or-9,a.k or 0,a.t or 0,a.g or{};local f=I.cur;if f and not f.stars and f.z~=3 and ai[f.k]then local c=f.gig;I.cur={k=f.k,gig=c,day=f.day or F(),z=3};ai[f.k].new(I.cur,c and c.lv or 1)end end,
deal_cards=function(as)if I.cur and not I.cur.stars then as[#as+1]={i(false,'Finish: ')..K(ai[I.cur.k].name),b.go('hands')}elseif I.ready()then as[#as+1]={i(false,'Take a hard task at work'),I.take}end end,
screens={hands=by},})
end

end