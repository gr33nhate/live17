return function()
local i=L17
do
local b=i.V
local G,C,u,O,_=i.math.fl,i.math.min,i.math.max,i.math.round,i.math.clamp
local h,ah=b.L,b.roll
local v,ak,aG,ad=b.World,b.Civic,b.Items,b.Town
local function M(x)return h(x[1],x[2])end
local function F()return b.elapsed or 0 end
local function aQ(n)return-G(-n)end
local function D(n)return b.Scene.dice(n)end
local R={gone={},job=nil,dir=nil}b.Works=R
local function ea(k)return b.Politics.mayorCid==k end
local function aW(k)local z=ad.own[k];if not z then z={};ad.own[k]=z end;return z end
function R.wage(k)return _(O((ak.meanWeeklyWage(v.Cities()[k])or 30)*0.75),14,50)end
local cV={[1]=24,[2]=44,[3]=36,[4]=18,[9]=6,[10]=14,[11]=16,[12]=22,[15]=46,[16]=22,[17]=28,[18]=14,[21]=18,[22]=22,[23]=18,park=10,homes=34,social=30,church=40,rent=34,home=24,store=10,shop=18,
}R.MAN=cV
function R.razeMan(t)local f=t.t=='obj'and t.k or t.t=='own'and(t.o.k=='m'and(tonumber(t.o.s)or t.o.s)or t.o.k=='lot'and(t.o.bk or t.o.b)or t.o.k)or t.t
if f=='house'then return 8+G((t.c or 5)/2)end
return({wood=3,field=2,ruin=5,free=0,clear=0})[f]or u(4,aQ((cV[f]or 16)/2))
end
function R.buildMat(k,bL)return O(bL*R.wage(k)*0.4)end
function R.razeMat(k,bL)return O(bL*R.wage(k)*0.1)end
function R.big(am)if am.pay=='city'then return nil end
if b.Block.large(am)then return 4 end
local m=am.fid and R.firm(am.fid)or not am.fid and am.a=='build'and(am.key=='shop'or am.key=='store')and ad.firmNear(am.cid,am.i)
return m and b.Biz.size(m)or 1
end
function R.k(am)return R.big(am)or b.Politics.k(am.cid)end
local function ec(n)local y=1;while n/y>=1000 do y=y*10 end;return O(n/y)*y end
function R.usual(k,am)local n=am.mw*R.wage(k)*1.25+am.mat;return am.pay=='city'and ec(n*b.Politics.k(k))or O(n)end
function R.plan(...)return(i.F[4044]or i.cold(4044,function()return cV,R,ad,b,aQ,u,O end))(...)end
function R.comp(k,S)return O(C(ad.landPrice(k,S)or 60,(aG.homePrice(v.Cities()[k])or 400)*2)*0.6)end
local eI={{{'–êSI˚–†dN¸'},{'–ë ˛'},{'–ê ˚–ê¸'},{'–ë  ¿'},{'˝ÿC ^^qˇ¡ ~o'}},
{{'˛ujB–õoL'},{'–¢Vzˇ√E˚–£HU¸'},{'˜HMSI–ìj'},{'˛ ˚˛¸'},{'–úDLBıL'}},{{'–¢√ ˚–úuXM¸'},{'˛^& ˚˛X”¸'},{'˝ ı ˝'},{'˙ˇ√E˚¿HÃ¸'},{'–òUL]CˆE˙V'}},
}function R.offers(...)return(i.F[4045]or i.cold(4045,function()return eI,R,aQ,G,u,C,ec,F,ah,O end))(...)end
local function bC(t,k)if t.py=='c'then local Q,gb=b.Politics.ensureCityGov(k);return gb end
local m=R.firm(t.f)return b.person.cash+(m and u(0,m.cash)or 0)
end
local function dj(t,k,n)if t.py=='c'then b.Politics.treasury[k]=b.Politics.treasury[k]-n
else local m=R.firm(t.f);if m then b.Biz.payFrom(m,n)else b.person.cash=b.person.cash-n end end
end
function R.firm(bm)for n,m in ipairs(b.Biz and b.Biz.firms or{})do if m.id==bm then return m,n end end end
function R.away(m)local n=0
for Q,t in pairs(ad.own[m.cid]or{})do if t.w and t.cw and t.cw.f==m.id then n=n+t.cw.n end end
if m.b and m.b.cw then n=n+m.b.cw.n end
return C(n,m.workers or 0)end
function R.hands(k)local aV,bJ
for Q,m in ipairs(b.Biz and b.Biz.firms or{})do
if m.cid==k and not m.illegal and m.cond>0 then local n=(m.workers or 0)-R.away(m);if n>(bJ or 0)then aV,bJ=m,n end end
end
return aV,bJ or 0
end
local dJ=0.75
function R.crewWeeks(bL,n)return u(1,aQ(bL/(n*dJ)))end
function R.crew(k,S,N)local t=aW(k)[S]
if not t or not t.cw then return false end
local m=R.firm(t.cw.f)if not m or N>0 and(m.workers or 0)-R.away(m)<N then return false,h('˜y~œ ORN.')end
if t.cw.n+N<0 then return false end
return i.tx(function()t.cw.n=t.cw.n+N;if t.cw.n>0 then t.w=R.crewWeeks(t.mw,t.cw.n)end;return true end)
end
function R.gains(k,f)local n=0
for Q,t in pairs(ad.own[k]or{})do if t.k=='m'and not t.w and t.s==tostring(f)then n=n+1 end end
local d=v.Cities()[k].services[f]return n,n*(d and not d.built and u(1,O(d.count/5))or 1)end
function R.loss(k,f)local q=v.Cities()[k]
local d=q.services and q.services[f]local a5,bl,dl=0,R.gains(k,f)for ae,x in pairs(R.gone[k]or{})do if x and tonumber(ae:match('^(%d+):'))==f then a5=a5+1 end end
local bY=d and not d.built and(a5>0 and ad.plan(k).shown[f]or C(5,d.count))or 0
return a5>0 and _((a5-bl)/u(1,bY),0,1)or 0,a5,bl,bY,dl
end
function R.lacks(k,f)return R.loss(k,f)>=1 end
local dx={[1]={12,1.5},[2]={8,0.5},[3]={16,2.5},[4]={8,1},[9]={5,0},[10]={5,0.5},[11]={7,1},[12]={5,0.3},[15]={14,3},[16]={16,3},[17]={12,2},[18]={8,1.5},[22]={8,1},[23]={8,0.7}}
function R.anger(...)return(i.F[4046]or i.cold(4046,function()return dx,ak,R,ad,v,G,u,O end))(...)end
function R.mood(k)local n=0
for f,o in pairs(dx)do local y=R.loss(k,f);if y>0 then n=n-o[2]*y end end
return n
end
function R.social(k,S)local N=v.Cities()[k].d
local ei=u(1,N.pop)return 2+O(N.poor/ei*22),O((N.rich+N.middle*0.25)/ei*(S<=36 and 26 or 12))
end
function R.can(k,S,o)local t=ad.plan(k)[S]if not ea(k)then return false end
if t.t=='obj'then
if ak.private(t.k)then if b.Power.dirty()and o~='close'and o~='move'then return true end;return false,h('–≠wD]CSG–ìe ŒE√A…ÁN.')end
if t.k>=5 and t.k<=8 or t.k==14 then return false,h('˜◊˘AA—çHH*z=Q DOFB…e.')end
return true
end
if o=='raze'and t.t=='house'then
local Q,Q,fd=b.Politics.ensureCityGov(k)
if(t.c or 5)>2 and fd<50 then return false,h('˜VNRCËDW]÷CZ¡FKÌ~yUC&C50%.')end
return true
end
if t.t=='own'then return t.o.k=='m'and not t.o.w end
return o=='raze'and(t.t=='park'or t.t=='church'or t.t=='ruin'or t.t=='wood'or t.t=='field')
end
local function ck(t)return t.t=='obj'and t.k..':'..t.u or(t.t=='park'or t.t=='church')and t.t..':1'or nil end
local function cK(k,ae,x)R.gone[k]=R.gone[k]or{};R.gone[k][ae]=x;if not next(R.gone[k])then R.gone[k]=nil end end
function R.drop(k,t)local f=ck(t);if f then cK(k,f,'x')end end
function R.close(...)return(i.F[4047]or i.cold(4047,function()return i,ak,h,R,ad,b,ck,F,cK end))(...)end
function R.start(...)return(i.F[4048]or i.cold(4048,function()return i,ak,aG,h,R,M,ad,b,aQ,G,ck,u,C,aW,dj,bC,cK end))(...)end
function R.homeAt(k,S)local bJ,n={},0
for Q,w in ipairs(aG.props(k))do if w.at==S then return w elseif not(w.at and aW(k)[w.at]and aW(k)[w.at].k=='home')then bJ[#bJ+1]=w end end
for B=1,S do local a=aW(k)[B];if a and a.k=='home'and not a.w then local cD;for Q,w in ipairs(aG.props(k))do if w.at==B then cD=true end end;if not cD then n=n+1 end end end
return bJ[n]end
function R.tick(k,t,aa)if not t.mw then t.w=t.w-1;return t.w<=0 end
local eC=t.k=='raze'and h('˜')or ad.ownName(t)local function Z(y,aL)b.log(h('˜'),eC..': '..y);if aL and aa and not aa.stopReason then aa.stopReason=eC..': '..y end end
if t.cw then
local m=R.firm(t.cw.f)local n=m and C(t.cw.n,m.workers or 0)or 0
t.cw.n=n
if n<=0 then return false end
t.mw=u(0,t.mw-n*dJ)if t.mw<=0 then return true end
t.w=R.crewWeeks(t.mw,n)return false
end
local c=t.ct
if not c then return false end
if not c.g then
c.g=1
if D(1000)<=c.s*10 then
Z(c.n..h(' p’A√C  ^G–òˇMC≈.'),true)t.ct,t.st=nil,1
return false
end
end
local cA=C(c.q,c.r)if cA>0 then
if bC(t,k)<cA then
if not c.w then c.w=1;Z(h('Q÷tFOYBDM.'),true)end
return false
end
c.w=nil;dj(t,k,cA);c.r=c.r-cA
end
t.mw=u(0,t.mw-c.p)if t.mw>0 then
if not c.l and t.mw<=c.p and D(100)<=c.e then
if c.r>0 then dj(t,k,C(c.r,u(0,bC(t,k))))end
Z(c.n..h('fsuZA∆+Sˆ OCHT.'))
return true
end
t.w=u(1,aQ(t.mw/c.p))return false
end
if not c.l and D(100)<=c.d then
c.l=1
local n=D(u(1,aQ(c.t/2)))t.mw=n*c.p;t.w=n
Z(c.n..h('RCSG–ïˇ¡R+Sf')..n..'.',true)return false
end
return true
end
function R.cleared(k,S,t)
if t.b=='wood'and t.to=='lot'then b.person.cash=b.person.cash+6 end
aW(k)[S]=t.to=='clear'and{k='clear'}or{k='lot',c=t.c}end
function R.moved(k,t)local S=t.mv
local ef=ad.plan(k)[S]local ae=ef and ck(ef)if ae then cK(k,ae,'x')end
local n=u(4,C(8,t.rw or 8))
aW(k)[S]={k='raze',to='clear',py='c',mw=t.rw or 8,w=aQ((t.rw or 8)/n),ct={n=h('–¢CCDHMS'),p=n,r=0,q=0,d=20,s=0,e=0,g=1,t=2}}t.mv,t.rw=nil,nil
end
local function c5(q,N)local k=q.id
if q.ghost or not k then return end
local bb,aY,bc=0,0,0
local bB={}for ae,x in pairs(R.gone[k]or{})do local f=tonumber(ae:match('^(%d+):'));if f then if not ak.private(f)then bB[f]=true end elseif ae=='park:1'and x then bc=bc-1 end end
for Q,t in pairs(ad.own[k]or{})do
if t.k=='m'and not t.w then
local f=tonumber(t.s)
if f and not ak.private(f)then bB[f]=true elseif t.s=='park'then bc=bc+1 end
end
end
for f in pairs(bB)do
local as,a5,bl,bY,dl=R.loss(k,f)if bl>0 and not q.services[f]then ak.newService(q,f)end
local d=q.services[f]if d then
if d.built then ak.setOpen(q,f,bl)else ak.setOpen(q,f,(a5>=bY and 0 or aQ(d.open*(1-a5/bY)))+dl)end
end
local bn=u(0,bl-a5)if f==3 then bb=bb+bn*(bY==0 and 3 or 1)-as*4 elseif f==22 then bb=bb+bn-as
elseif f==4 or f==11 then aY=aY+bn-as*(f==4 and 3 or 2)elseif f==15 then bb=bb-as;aY=aY-as*2
elseif f==16 then bc=bc+bn-as*3;bb=bb-as
elseif f==17 or f==18 then bc=bc+bn-as*(f==17 and 4 or 3)end
end
for ae,bd in pairs(ad.fix[k]or{})do
if F()-bd<360 then
local f=tonumber(ae:match('^%d+'))if f==3 or f==22 then bb=bb+0.5 elseif f==4 or f==11 then aY=aY+0.5 elseif f>=15 and f<=18 then bc=bc+0.5 end
end
end
if next(bB)then ad.touch()end
local function bH(m,n)if n~=0 then N[m]=_((N[m]or 5)+G(C(3,n)+0.5),0,10)end end
bH('care',bb);bH('safe',aY);bH('clean',bc)end
function R.tender(am)R.job=am;b.err=nil;b.screen='tender'end
local function f9(...)return(i.F[4049]or i.cold(4049,function()return h,M,ad,b end))(...)end
local function fy(...)return(i.F[4050]or i.cold(4050,function()return h,R,M,ad,b,aW,bC,f9 end))(...)end
local function fv(...)return(i.F[4051]or i.cold(4051,function()return ak,h,R,ad,b,v,ck,ea end))(...)end
i.reg('works',{reset=function()R.gone,R.job={},nil end,city_mod=c5,extra=function()return{g=R.gone}end,setExtra=function(a)R.gone,R.job=a.g or{},nil;if next(R.gone)and#v.Cities()>0 then ak.refresh();ad.touch()end end,
screens={tender=fy,orders=fv},})
end
do
local b=i.V
local G,C,u,O,_=i.math.fl,i.math.min,i.math.max,i.math.round,i.math.clamp
local h,ah=b.L,b.roll
local v,ak,X,aG,aq=b.World,b.Civic,b.Hero,b.Items,b.Transit
local function M(x)return h(x[1],x[2])end
local function e8(d)return b.Town and b.Town.word(d)or''end
local ap={sold={},seen={}}b.Market=ap
local function F()return b.elapsed or 0 end
local cs={{1,'cart',{'ıS”+ ˚˜z¸'},1890,2100,22,1.5,1.1,0,0,10,15,{'ŒEA’WU'}},{2,'cart',{'–¢'},0,1960,38,2.0,1.7,0,0,60,90,{'ÿMÈ]F+NÈ+U]'}},
{3,'cart',{'–†Ãj=ÕzT'},0,1945,66,1.5,1.1,0,0,40,60,{'DOFr’Í'}},{4,'cart',{'˛ —Ñ'},0,1945,88,2.1,1.8,0,0,120,190,{'KA^ÎX¡'}},
{5,'car',{'˚–§-–¢¸'},1910,1930,260,1.1,0.75,14,18,90,140,{'‰Dq'}},{6,'car',{'˚–õ¸'},1928,1952,340,1.0,0.6,18,20,110,170,{'t= ŒV'}},{7,'car',{'˚ı –õˆ¸'},1932,1960,620,0.9,0.5,24,24,120,190,{'DOqe'}},
{8,'car',{'¿X‘jÌ˚–ëMˆ¸'},1924,1962,480,1.2,0.8,9,26,320,520,{'≈V@@S'}},{9,'car',{'–ú˘ ˚˛¸'},1920,2100,140,0.9,0.55,12,12,15,20,{'¡EAPNH'}},
{10,'car',{'˚–ó¸'},1954,1986,420,0.9,0.45,15,24,120,200,{'=¡=›eT'}},{11,'car',{'˚˛ 4√ó4¸'},1947,2100,560,0.8,0.6,4,28,170,260,{'…M[Õ’e'}},
{12,'car',{'˚¿¸'},1958,1992,250,1.0,0.55,20,16,70,110,{'H=F‹ÿ'}},{13,'car',{'˚–ú¸'},1978,2100,720,0.8,0.35,16,30,140,230,{'J@eB O·'}},{14,'car',{'–ì ˚–ê¸'},1960,2100,900,1.0,0.6,8,36,650,1100,{'ÿM ˘Sh˘'}},
{15,'boat',{'¿”~uT'},0,2100,30,2.2,2.2,0,0,40,60,{' ¡qÕLŒV'}},{16,'boat',{'¿≈= ~T'},0,2100,74,1.4,1.4,0,0,70,110,{'~Mr*≈^'}},{17,'boat',{'˛ ˚–ß¸'},1918,2100,280,0.8,0.8,0,0,90,140,{'ihDÂÎ~'}},
}ap.CARS=cs
local eT={cart=2,car=6,boat=15}function aq.spec(x)return cs[x.m or eT[x.kind]or 2]end
function aq.name(x)local y=cs[x.m or 0]return y and M(y[3])or x.kind=='car'and h('–ê')or x.kind=='cart'and h('¿')or h('–õ')
end
function aq.hexHours(x,ci)local y=aq.spec(x);return y[ci and 8 or 7]end
function aq.tank(x)return u(1,aq.spec(x)[10])end
function aq.fixCost(x)local fF=aG.ownedHome[v.S(b.hero)or 0]return u(4,O(aq.spec(x)[6]*0.045*(b.Home.has(fF,'garage')and 0.5 or 1)))
end
function aq.value(x)return u(3,O(aq.spec(x)[6]*(0.1+0.055*x.cond)))end
local function dT(N)return G(F()/N)+(b.year or 0)*3 end
local cZ={{' '},{'YD]hTM◊'},{'OÎƒ’'},{'MSI—Ñ'},{'=+&'},{'—ÑLLW XV'},{' '},{'^puL'}}
function ap.vehicles(...)return(i.F[4052]or i.cold(4052,function()return cs,ap,b,v,cZ,dT,u,C,ah,O end))(...)end
function ap.sharp(g)return X.craftLevel(g,6)>=20 or X.craftLevel(g,19)>=20 end
function ap.buyVehicle(...)return(i.F[4053]or i.cold(4053,function()return i,h,ap,M,aq,b,G,u,F end))(...)end
function ap.sellVehicle(x)local d0=aq.value(x)return i.tx(function()b.person.cash=b.person.cash+d0
for f,s in ipairs(aq.vehicles)do if s==x then table.remove(aq.vehicles,f);break end end
aq.activeVid=0;aq.syncHere();v.updateRoutes()b.err=h('¿H◊EB')..b.dollars(d0)..'.'return true
end)end
local function fj(...)return(i.F[4054]or i.cold(4054,function()return b,v,G end))(...)end
local function fq(...)return(i.F[4055]or i.cold(4055,function()return i,h,ap,M,b,v,fj,G,F end))(...)end
local bT={{{'˛^QBÈ◊'},0.30,1,false,{},1,{'&hKXÍqPP›e'},{{1}}},
{{'˛'},0.62,2,false,{},2,{'C^QF”+AQP¡'},{{2}}},{{'˜ '},0.55,2,true,{garden=1},1,{'zMFQE u'},{{2},{1,1}}},
{{'˝'},1.0,3,true,{},1,{'CDUqj'},{{2,1},{3}}},{{'–ëÊﬂ O'},1.15,4,false,{books=1},3,{'ƒÍCÍ=FNFŸYT'},{{4}}},{{'˝^WÈDL'},1.3,4,true,{work=1},1,{'&hoÕ DXH'},{{4},{2,2},{3,1}}},
{{'˙'},2.6,8,true,{stove=1,books=1,garden=1},2,{'&=Fq—çEﬂjO'},{{4,4},{3,3,2}}},{{'˝oœhO'},0.95,6,true,{},1,{'~o —çF√IÒP '},{{6}}},
{{'˝oœ@—çœ@^'},2.4,10,true,{stove=1},2,{'B—çBE«I^QFYI·&˘ YÂ '},{{5,5}}},{{'˝~œ@^'},3.0,12,true,{pipes=1},3,{'U˘»^QFNC—çBAœWÿÎ√&˘'},{{3,3,3,3},{4,4,4}}},
{{'˝-'},0.9,3,true,{},1,{'E^QC∆—çfBt ~«PÒ'},{{1,1,1},{1,1,1,1}}},}ap.HOMES=bT
function ap.homeName(w)return w and w.tp and bT[w.tp]and M(bT[w.tp][1])or h('˜yDUœ@^')end
function ap.hasYard(w)return not w.tp or bT[w.tp]==nil or bT[w.tp][4]end
function ap.homes(...)return(i.F[4056]or i.cold(4056,function()return bT,aG,ap,v,dT,u,C,ah,O end))(...)end
function ap.buyHome(...)return(i.F[4057]or i.cold(4057,function()return i,ak,aG,h,ap,M,b,v,u,F,O end))(...)end
local function d1(a,e,a9,bq)b.House.facade(a,e,a9,bq)end
local function fs(...)return(i.F[4058]or i.cold(4058,function()return h,ap,M,b,v,d1 end))(...)end
local function fr(...)return(i.F[4059]or i.cold(4059,function()return i,aG,h,ap,e8,b,v,d1,u,O end))(...)end
i.reg('market',{reset=function()ap.sold,ap.seen={},{}end,week_end=function()for Q,q in ipairs({ap.sold,ap.seen})do for f,N in pairs(q)do if F()-N>60 then q[f]=nil end end end
for Q,x in ipairs(aq.vehicles)do
local w=aG.ownedHome[v.S(x.hex)or 0]if not b.Home.has(w,'garage')then
x.wear=(x.wear or 0)+1
if x.wear>=20 then x.wear=0;x.cond=u(1,x.cond-1)end
end
end
end,extra=function()local eA,d2={},{}for Q,x in ipairs(aq.vehicles)do eA[x.id]={m=x.m,w=x.wear}end
for k,w in pairs(aG.ownedHome)do d2[k]={t=w.tp,f=w.f,m=w.mode,r=w.r,a=w.at}end
return{v=eA,h=d2,s=ap.sold,e=ap.seen}end,setExtra=function(a)ap.sold,ap.seen=a.s or{},a.e or{}for Q,x in ipairs(aq.vehicles)do local o=a.v and a.v[x.id];if o then x.m,x.wear=o.m,o.w end end
for k,o in pairs(a.h or{})do local w=aG.ownedHome[k];if w then w.tp,w.f,w.mode,w.r,w.at=o.t,o.f,o.m,o.r,o.a end end
end,screens={cars=fq,homes=fs,estate=fr},})
end
do
local b=i.V
local ao,aB=b.Iso,b.Home
local G,C,u,O,_=i.math.fl,i.math.min,i.math.max,i.math.round,i.math.clamp
local h,ah=b.L,b.roll
local v,aG=b.World,b.Items
local function M(x)return h(x[1],x[2])end
local U={f=1,c=1,up=nil,pick=false}
b.House=U
local A,aM,gc=ao.path,ao.mark,ao.tree
local function V(a,e,l,w)A({a,e,a+l,e,a+l,e+w,a,e+w,a,e});aM({a,e,a+l,e,a+l,e+w,a,e+w})end
local function W(a,e,l,w)local g,bj={},false
if l>=w then for f=0,w-1 do local o,r=a,a+l-1;if bj then o,r=r,o end;bj=not bj;g[#g+1]=o;g[#g+1]=e+f;g[#g+1]=r;g[#g+1]=e+f end
else for f=0,l-1 do local o,r=e,e+w-1;if bj then o,r=r,o end;bj=not bj;g[#g+1]=a+f;g[#g+1]=o;g[#g+1]=a+f;g[#g+1]=r end end
A(g);aM({a,e,a+l-1,e,a+l-1,e+w-1,a,e+w-1})end
local function aZ(a,e,l,w,ba)ao.hatch(a,e,a+l,e,a+l,e+w,a,e+w,ba or 3)end
local function ax(a,e,l,w,ba)ao.hatch(a,e,a,e+w,a+l,e+w,a+l,e,ba or 3)end
local function aI(a,e,z)local g,bj={},false
for f=-z,z do local p=G((z*z-f*f)^0.5+0.5);local o,r=a-p,a+p;if bj then o,r=r,o end;bj=not bj;g[#g+1]=o;g[#g+1]=e+f;g[#g+1]=r;g[#g+1]=e+f end
A(g);aM({a-z,e-z,a+z,e-z,a+z,e+z,a-z,e+z})end
local function aw(a,e,z)local g={};for f=0,10 do local o=f*math.pi/5;g[#g+1]=a+z*math.cos(o);g[#g+1]=e+z*math.sin(o)end;A(g)end
local function av(a,d,eq)aI(a,d-(eq and 15 or 20),2)if eq then W(a-2,d-12,5,7);A({a+2,d-6,a+7,d-6,a+7,d,a+8,d,a+8,d-7,a+2,d-7})
else W(a-2,d-17,5,9);A({a-2,d-8,a-2,d,a-1,d,a-1,d-8,a+2,d-8,a+2,d,a+1,d,a+1,d-8})end
end
local function eh(a,e,l,w)A({a+2,e+w-3,a+l*0.4,e+4,a+l*0.6,e+w-5,a+l*0.75,e+5,a+l-2,e+w-3});V(a,e,l,w)end
local function cq(a,e,l,w)A({a+l/2,e,a+l/2,e+w,a+l/2,e+w*0.4,a,e+w*0.4,a+l,e+w*0.4})
A({a+1,e,a+4,e+w*0.5,a+1,e+w,a+2,e,a+1,e+w});A({a+l-1,e,a+l-4,e+w*0.5,a+l-1,e+w,a+l-2,e,a+l-1,e+w})V(a,e,l,w);A({a-2,e+w+1,a+l+2,e+w+1})end
local function fM(a,e,n)A({a,e,a,e+n,a-5,e+n+5,a+5,e+n+5,a,e+n,a-3,e+n+4,a+3,e+n+4})end
local aA={}U.DRAW=aA
function aA.bed(a,l,q,d,y)local r=C(l-4,46)W(a+2,d-20,3,20);V(a+5,d-15,9,5);aZ(a+15,d-14,r-18,8,3);V(a+5,d-14,r-6,9);W(a+r-2,d-12,2,12);A({a+5,d-4,a+r-2,d-4})if l>58 then V(a+l-12,d-11,10,11);A({a+l-7,d-11,a+l-7,d-16,a+l-11,d-16,a+l-9,d-22,a+l-5,d-22,a+l-3,d-16,a+l-7,d-16})end
cq(a+G(l/2)-7,q+6,15,17)end
function aA.kitchen(...)return(i.F[4060]or i.cold(4060,function()return V,A,aw,W end))(...)end
function aA.living(...)return(i.F[4061]or i.cold(4061,function()return b,G,V,C,A,av,eh,ax,aZ end))(...)end
function aA.books(...)return(i.F[4062]or i.cold(4062,function()return G,V,u,A,av end))(...)end
function aA.work(...)return(i.F[4063]or i.cold(4063,function()return V,C,A,W end))(...)end
function aA.nursery(...)return(i.F[4064]or i.cold(4064,function()return aI,G,V,C,A,W end))(...)end
function aA.gym(a,l,q,d,y)local c=a+13
A({c,q,c,q+12});V(c-6,q+12,12,26);aZ(c,q+13,6,24,2);av(a+29,d)if l>46 then local p=a+l-13;W(p-2,d-6,3,6);W(p+8,d-6,3,6);A({p,d-3,p+9,d-3})end
A({a+l-12,q+8,a+l-12,d-12,a+l-4,d-12,a+l-4,q+8,a+l-4,q+14,a+l-12,q+14,a+l-12,q+20,a+l-4,q+20,a+l-4,q+26,a+l-12,q+26})
end
function aA.office(a,l,q,d,y)local r=C(l-6,44)av(a+12,d-1,true);V(a+23,d-22,12,6);A({a+25,d-22,a+25,d-28,a+33,d-28,a+33,d-22})W(a+16,d-16,r-14,3);V(a+r-10,d-13,11,12);A({a+r-10,d-7,a+r+1,d-7});A({a+18,d-13,a+18,d})
eh(a+G(l/2)-13,q+7,26,15)end
function aA.rent(a,l,q,d,y)local r=C(l-14,36)W(a+2,d-16,2,16);V(a+4,d-13,7,4);V(a+4,d-11,r-4,6);aZ(a+12,d-11,r-13,5,4);A({a+r,d-5,a+r,d})V(a+l-11,d-9,10,9);A({a+l-8,d-9,a+l-8,d-12,a+l-4,d-12,a+l-4,d-9})
if y%2==0 then av(a+l-6,d-10)end
cq(a+G(l/2)-8,q+6,15,16)end
function aA.dorm(a,l,q,d,y)local n=l>62 and 2 or 1
local r=n==2 and G((l-8)/2)or C(l-4,46)for f=0,n-1 do
local p=a+2+f*(r+4)for B=0,1 do
local e=d-6-B*20
V(p+3,e-7,7,4);V(p+2,e-4,r-4,5)
if(y+f+B)%3~=0 then aI(p+8,e-8,2);aZ(p+12,e-9,r-17,6,2);A({p+11,e-4,p+12,e-9,p+r-5,e-8,p+r-3,e-4})end
end
W(p,d-36,2,36);W(p+r-2,d-36,2,36)end
end
function aA.shop(a,l,q,d,y)local r=C(l-6,40)av(a+r-8,d-10);V(a+8,d-24,10,3);A({a+13,d-21,a+13,d-17})
W(a+3,d-17,r,2);ax(a+4,d-14,r-2,14,5);V(a+4,d-15,r-2,15)for f=0,1 do
local e=q+13+f*12
for p=0,G((l-8)/8)-1 do local w=4+(p*3+f+y)%4;if(p+f)%3==0 then W(a+4+p*8,e-w,5,w)else V(a+4+p*8,e-w,5,w)end end
A({a+2,e,a+l-3,e,a+l-3,e+1,a+2,e+1})
end
end
function aA.plant(a,l,q,d,y)local c=a+16
aw(c,d-22,10);aw(c,d-22,4);for f=0,3 do local o=f*math.pi/4;A({c-10*math.cos(o),d-22-10*math.sin(o),c+10*math.cos(o),d-22+10*math.sin(o)})end
A({c-4,d-32,a+l-14,q+9,a+l-12,q+13,c+8,d-14});aw(a+l-12,q+10,4)
V(a+4,d-12,24,12);aZ(a+5,d-11,22,10,3)if l>42 then av(a+l-12,d)end
if l>60 then V(a+l-32,d-8,9,8);V(a+l-30,d-15,8,7)end
end
function aA.bath(...)return(i.F[4065]or i.cold(4065,function()return aI,G,V,C,A,av,W end))(...)end
function aA.garage(...)return(i.F[4066]or i.cold(4066,function()return aI,G,V,aM,C,A,aw,W end))(...)end
function aA.hall(a,l,q,d,y)V(a+2,d-46,20,46);V(a+6,d-40,12,14);V(a+6,d-20,12,14);aI(a+19,d-22,1)if l>44 then
A({a+l-12,d,a+l-12,d-44,a+l-18,d-48,a+l-12,d-40,a+l-6,d-48});A({a+l-17,d,a+l-7,d})aZ(a+l-22,d-40,8,22,2);A({a+l-22,d-40,a+l-18,d-46,a+l-14,d-40,a+l-14,d-18,a+l-22,d-18,a+l-22,d-40})end
if l>62 then V(a+28,d-44,11,22);A({a+30,d-30,a+37,d-40})end
end
function aA.empty(a,l,q,d,y)A({a+l-14,d,a+l-9,d-34,a+l-8,d-34,a+l-3,d,a+l-8,d-34,a+l-6,d-14,a+l-12,d-14,a+l-10,d-24,a+l-7,d-24,a+l-5,d-6,a+l-13,d-6})V(a+8,d-8,9,8);A({a+8,d-8,a+12,d-14,a+17,d-8})A({a,q+8,a+8,q,a,q+4,a+4,q,a,q+12,a+12,q})
end
local aT,cX=404,88
local aJ
local function b_(w)local z=aB.rooms(w)local aF=0
for Q,m in ipairs(z)do aF=u(aF,#m)end
local bq=b.Market.hasYard(w)local aC=C(90,G(330/aF))local aD=C(76,G((aT-cX-(bq and 62 or 52))/#z))local aS=240-G(aF*aC/2)
return z,aF,aC,aD,aS,bq
end
local function fW(...)return(i.F[4067]or i.cold(4067,function()return b,G,V,aM,C,A,aw,aZ,W end))(...)end
local function cy(...)return(i.F[4068]or i.cold(4068,function()return aT,aA,aB,ao,b,G,fM,b_,aM,C,A,fW,aZ,W,gc end))(...)end
local function ae(w,k)local q={k,w.cond,b.year,w.tp or 0,w.tenant and 1 or 0}
for Q,m in ipairs(aB.rooms(w))do q[#q+1]=table.concat(m,',')end
for Q,aE in ipairs(aB.UP)do q[#q+1]=w.up and w.up[aE[1]]and'1'or'0'end
return table.concat(q,';')end
function U.facade(...)return(i.F[4069]or i.cold(4069,function()return b,G,u,C end))(...)end
local function bn(a,e,bt)
b.cut(a,e,36,36);b.box(a,e,36,36);b.box(a+1,e+1,34,34);b.ink(a+9,e+16,18,4);b.ink(a+16,e+9,4,18)b.hit(a,e,36,36,bt,'+')end
function U.screen(w,k)local z,aF,aC,aD,aS,bq=b_(w)local g,q=b.person,v.Cities()[k]if U.h~=w then U.h,U.f,U.c,U.up,U.pick,U.add=w,1,1,nil,false,nil end
U.f=_(U.f,1,#z);U.c=_(U.c,1,#z[U.f])b.header(b.Market.homeName(w),v.title(q)..h('„W·&C')..w.cond..h('/10„ﬂ^Q ')..aB.total(w)..(bq and h('  12')or''))local f=ae(w,k)
if not aJ or aJ.k~=f then aJ={k=f,out=cy(w,k)}end
local di=b.oy
b.oy=0
ao.show(aJ.out)for m,aX in ipairs(z)do for c in ipairs(aX)do
local a,e=aS+(c-1)*aC,aT-m*aD
if not U.up and not U.add and m==U.f and c==U.c then for p=3,5 do b.box(a+p,e+p,aC-2*p,aD-2*p)end end
b.hit(a,e,aC,aD,function()U.f,U.c,U.up,U.add,U.pick=m,c,nil,nil,false end,'room '..m..':'..c)end end
if bq then for m=1,#z+1 do if aB.canAdd(w,m)then
local n=z[m]and#z[m]or 0
local a,e=aS+n*aC+(m==1 and 8 or G(aC/2)-18),aT-m*aD+G(aD/2)-18
if m==#z+1 then a,e=aS-46>4 and aS-46 or 6,u(88,aT-#z*aD-38)elseif m==1 then a=C(438,a)end
bn(a,e,function()U.add,U.up,U.pick=m,nil,false end)end end end
b.oy=di
if U.pick then
local B=0
for Q,N in ipairs(aB.ROOMS)do if bq or not N[7]then
B=B+1
local a,e=8+(B-1)%2*234,412+G((B-1)/2)*39
b.btn(a,e,230,37,M(N[2])..' ¬∑ $'..N[3],function()if aB.setRoom(w,U.f,U.c,N[1])then U.pick=false end end)end end
b.bottom(b.go('estate'));return
end
local n=0
for Q,aE in ipairs(aB.UP)do
if bq or aE[1]~='garden'then
local a,e=8+n%4*117,412+G(n/4)*40
local fI=w.up and w.up[aE[1]]local cH=({stove=h('–¢'),garden=h('˜'),furn=h('–ú'),power=h('˜'),pipes=h('ı')})[aE[1]]b.box(a,e,113,37);if U.up==aE[1]then b.box(a+1,e+1,111,35);b.box(a+2,e+2,109,33)end
b.text(a+4,e+8,cH..(fI and' ‚óè'or' $'..aE[3]),105,17,true)b.hit(a,e,113,37,function()U.up,U.add=aE[1],nil end,cH)n=n+1
end
end
local e=n>4 and 498 or 460
if U.add and aB.canAdd(w,U.add)then
local c=aB.addCost(k,U.add)b.bold(16,e,U.add==#z+1 and h('¯ —ç')or U.add==1 and h('¿zDHÌÀ')or h('˛^QB∆—çC')..U.add,448,21)
b.wrap(h('˝^ D◊NÎ~Ôﬂ^QÕÊFE12G–ßwRhNFMCK^.'),e+27,444,21,2)b.btn(8,e+76,464,56,h('¿·H÷^Q„ ')..b.dollars(c),function()
local m=U.add
if aB.addRoom(w,k,m)then U.f,U.c,U.add=m,#w.r[m],nil end
end)elseif U.up then
local aE
for Q,s in ipairs(aB.UP)do if s[1]==U.up then aE=s end end
b.bold(16,e,aB.upName(aE,k),448,21)b.wrap(b.upper(M(aE[4]))..(aE[5]and b.year<aE[5]and h('G¿M[P ')..aE[5]..h(' ')or'')..'.',e+27,444,21,2)
if w.up and w.up[aE[1]]then b.text(16,e+90,h('–£ .'),448,19)else b.btn(8,e+76,464,56,h('¿H√A¬∑ $')..aE[3],function()aB.buildKey(aE[1])end)end
else
local az=z[U.f][U.c]local N
for Q,s in ipairs(aB.ROOMS)do if s[1]==az then N=s end end
b.bold(16,e,aB.roomName(az)..(#z>1 and h(' ¬∑ —ç ')..U.f or''),448,21)b.wrap(N and b.upper(M(N[4]))..'.'or h('–ìXCDUq+EﬂOG–†MFwÃIN.'),e+27,444,21,2)
local dY=az=='work'and not w.tenant and w==aG.ownedHome[k]b.btn(8,e+76,dY and 228 or 464,56,N and h('˜U÷==U')or h('–ßwÃIN?'),function()U.pick=true end)if dY then b.btn(244,e+76,228,56,h('ıL BOYh¬∑ 3Ù'),aB.evening)end
local d3=aB.roomIncome(w,q)b.text(16,e+142,d3>0 and h('˛^QrWË*z][ $')..d3..h('PR+Sˆ.')or bq and h('–ó +  :  .')or h('˛ ≈ O÷SfBDUW”+.'),448,17)
end
b.bottom(b.go('estate'))end
U.pen={frame=V,solid=W,shade=aZ,rows=ax,ball=aI,ring=aw,person=av,window=cq,plus=bn,DRAW=aA}U.layout,U.build,U.BASE=b_,cy,aT
function U.forget()aJ=nil end
i.reg('house',{reset=function()aJ=nil;U.h=nil end})
end
do
local b=i.V
local U,aj,aU,ao=b.House,b.Biz,b.Works,b.Iso
if not(U and aj and aU)then return end
local G,C,u,O,_=i.math.fl,i.math.min,i.math.max,i.math.round,i.math.clamp
local aQ=math.ceil
local h=b.L
local v,ad=b.World,b.Town
local function M(x)return h(x[1],x[2])end
local j={f=1,c=1}b.Plant=j
local a7=U.pen
local V,W,aZ,ax,aI,aw,av,cq,bn=a7.frame,a7.solid,a7.shade,a7.rows,a7.ball,a7.ring,a7.person,a7.window,a7.plus
local A,aM=ao.path,ao.mark
local dL,dD=6,4
local dI={2,12,6,12,12,[9]=12}function j.limit(m)return dI[m.fmt]or 0 end
function j.has(m)return m~=nil and not m.illegal and dI[m.fmt]~=nil end
local eG={{'store',{'˜'},{'sÀÌ-5%'},{'sÀÌC∆5%FMˆ[@ '},0.10},
{'office',{'˛'},{'KÍP@S'},{'’rLIOYˆÎB˘BZA√IYSVÕÊFMˆ[@'},0.12},{'canteen',{'˜'},{' +6%, '},{'ˆAOYˆÎ6% F zhADÎNIU'},0.10},
{'fix',{'–†'},{']PÿC'},{'yjV&C= N[PÿC+U'},0.12},{'power',{'˜'},{' '},{'s~RCD¡F⁄B›eCNWN'},0.16},
{'lab',{'˛uD≈j'},{'˘ +$1'},{'S@eC∆$1FMˆ[@ '},0.18},{'dock',{'˙'},{'·Ì-50%'},{'·ÌÿCFKÀQSÎ5%ÕÊ'},0.12},
{'show',{'ı'},{' +8%'},{'KÀQSÎ8%ÕÊFMˆ[@'},0.10},}local eL,eW={'store','office','canteen','fix','power','lab','dock'},{'store','office','canteen','show','dock'}
local ct={{'bread',{'–•  '},'loaf',0.10,0,1.15,1},{'meat',{'–ú  '},'sausage',0.14,1,1.05,1},{'fruit',{'˙ÿˇAA—Ñ≈'},'apple',0.08,0,1.05,1},{'wear',{'˙'},'coat',0.16,2,0.9,1},
{'shoes',{'˙  '},'boot',0.16,2,0.85,1},{'ware',{'¿”ËFVÂ'},'pot',0.12,1,0.95,1},{'toys',{'–ò≈AA&'},'ball',0.12,1,0.85,2},{'beauty',{'˝AAJ◊L'},'bottle',0.16,3,0.75,2},
{'furn',{'–ú'},'chair',0.22,4,0.65,2},{'tech',{'–†EA&T'},'radio',0.28,5,0.7,2,1925},{'jewel',{'–ßdqXY'},'watch',0.34,7,0.5,3},{'cafe',{'–ë—Ñ'},'cup',0.14,1,1,1},
}local eN={{'pot','radiator','tool'},{'roll','coat','boot'},{'crate','chair','roll'},{'loaf','can','bottle'},{'battery','radio','wheel'}}local af,bF={},{}for Q,N in ipairs(ct)do af[N[1]]=N end
for Q,N in ipairs(eG)do bF[N[1]]=N end
local bW={a=1,b=2,c=3}
local eJ={{1,1,0,1,1,0.04,0},{1,1.4,0,1,1.5,0.30,1870},{1,0.9,3,1,1,0.38,1860},{0.5,1.6,0,1,2,0.85,1955},}local eY={{1,1,0,1,1,0.04,0},{1,1,1,1.05,1,0.22,1880},{0.5,1.15,0,1.2,1.3,0.45,1950}}local dE={{{'–ìjq=VJ'},{'–¢TœCD◊'},{'–¢œCD◊'},{'–õ& iK'}},
{{'–†œCD◊'},{'–ú&ÃCD◊'},{'–£jœCD◊'},{'–¢T˘huL'}},{{'ıLDAAZ'},{'¿'},{'˜XœCD◊'},{'–õ '}},
{{'¿  '},{'¿HƒCY'},{'–ú+œCœ'},{'–õ& HŸ '}},{{'˜XWj'},{'¯iYœCD◊'},{'˜U“]Wj'},{'˜eœhuL'}},
}local e1={{'¿'},{'ıMoqT'},{'˜iy &'}}function j.gears(m)return aj.retail(m)and eY or eJ end
function j.gearName(m,n)return M((aj.retail(m)and e1 or dE[m.prof or 1]or dE[1])[n])end
local function bg(y)local f,d=y:match('^(%a+)(%d*)$');return f,tonumber(d)or 1 end
j.split=bg
function j.works(f)return bW[f]~=nil or af[f]~=nil end
function j.name(m,f)if f=='empty'then return h('¿DCKˇU')end
if bW[f]then local r=aj.branchDef(m.prof or 1);return(b.ru and r[6]or r[7])[bW[f]]end
return M((af[f]or bF[f])[2])end
local e4={'ware','wear','furn','bread','tech'}local function bO(m)return aj.FORMATS[m.fmt][4]end
function j.rooms(...)return(i.F[4070]or i.cold(4070,function()return aj,ct,j,e4,b,_ end))(...)end
function j.total(m)local n=0;for Q,z in ipairs(j.rooms(m))do n=n+#z end;return n end
function j.sync(m)local n=0
for Q,z in ipairs(m.r)do for Q,y in ipairs(z)do if j.works(bg(y))then n=n+1 end end end
m.level=u(1,n);m.st=nil
end
function j.stats(...)return(i.F[4071]or i.cold(4071,function()return aj,af,j,b,v,aQ,u,C,O,bg end))(...)end
function j.line(m)local ac,en={},{}for Q,aX in ipairs(j.rooms(m))do for Q,s in ipairs(aX)do local f=bg(s);if j.works(f)and not en[f]then en[f]=true;ac[#ac+1]=j.name(m,f)end end end
return table.concat(ac,', ')end
local function bC(m)return b.person.cash+u(0,m.cash)end
local function es(m,n,bt)if bC(m)<n then b.err=h('¯ ')..b.dollars(n)..h('P TCASC√Û');return false end
return i.tx(function()aj.payFrom(m,n);bt();j.sync(m);return true end)end
local function as(m,f)if bW[f]then return 0.10+0.05*bW[f]end
return af[f]and af[f][4]or bF[f][5]end
function j.roomCost(m,f)return u(6,O(bO(m)*as(m,f)))end
function j.gearCost(m,d)return u(5,O(bO(m)*j.gears(m)[d][6]))end
function j.setRoom(...)return(i.F[4072]or i.cold(4072,function()return bF,af,h,j,b,es,bg end))(...)end
function j.setGear(m,o,c,d)local aX=j.rooms(m)[o]local f,b7=bg(aX and aX[c]or'empty')local p=j.gears(m)[d]if not j.works(f)or not p or b7==d then return false end
if b.year<p[7]then b.err=h('–¢⁄EyjV& ˇ¡RNG¿~ÁMCE')..p[7]..h(' .');return false end
return es(m,j.gearCost(m,d),function()aX[c]=f..d;m.cond=C(10,m.cond+1)b.log(h('˝'),m.name..': '..b.lower(j.gearName(m,d))..', '..b.lower(j.name(m,f))..'.')end)end
function j.canAdd(m,o)local z=j.rooms(m)if j.total(m)>=j.limit(m)or m.b then return false end
if o==#z+1 then return o<=dD and j.limit(m)>2 end
return z[o]~=nil and#z[o]<(o==1 and dL or#z[o-1])end
function j.job(m,o)local n=j.total(m)local c=O(bO(m)*0.36*(1+0.12*(n-1))*(o>1 and 1.15 or 1))local r=m.b
if r then return{cid=m.cid,i=2000+m.id,a='sec',fid=m.id,fl=r.fl,mw=u(1,aQ(r.mw)),mat=0}end
return{cid=m.cid,i=2000+m.id,a='sec',fid=m.id,fl=o,mw=u(3,O(c*0.5/aU.wage(m.cid))),mat=O(c*0.3)}end
function j.begin(...)return(i.F[4073]or i.cold(4073,function()return i,aj,h,j,M,b,aU,aQ,bC end))(...)end
local function ej(m,o,gf)local z=j.rooms(m)if o>1 and(not z[o-1]or#(z[o]or{})>=#z[o-1])then o=1 end
z[o]=z[o]or{}
z[o][#z[o]+1]=gf
j.sync(m)end
function j.grow(...)return(i.F[4074]or i.cold(4074,function()return aj,ct,dD,j,dL,ej,bg end))(...)end
function j.shrink(m)local z=j.rooms(m)if j.total(m)<2 then return end
local b5=z[#z]local f=bg(b5[#b5])if j.works(f)and j.stats(m).n<=1 then return end
table.remove(b5);if#b5==0 then z[#z]=nil end
j.sync(m)end
local function bh(Q,aa)for Q,m in ipairs(aj.firms)do
if m.b and m.cond>0 and aU.tick(m.cid,m.b,aa)then
ej(m,m.b.fl,'empty');m.b=nil
m.lastEvent=h('¿zDHÌYVG–†MFwRhN.')b.log(h('˜'),m.name..h(':*zDHÌYV.'))if aa and not aa.stopReason then aa.stopReason=m.name..h(':*zDHÌYV.')end
end
end
end
local al={}function al.loaf(a,e)A({a,e,a,e-4,a+2,e-7,a+8,e-7,a+10,e-4,a+10,e,a,e});A({a+3,e-6,a+4,e-3});A({a+6,e-6,a+7,e-3})end
function al.sausage(a,e)for f=0,1 do W(a+1+f*5,e-9,3,8)end;A({a,e-11,a+10,e-11})end
function al.apple(a,e)aI(a+4,e-3,3);A({a+4,e-6,a+6,e-9})end
function al.coat(a,e)A({a+3,e-10,a+7,e-10,a+10,e-6,a+8,e-5,a+8,e,a+2,e,a+2,e-5,a,e-6,a+3,e-10});A({a+5,e-10,a+5,e})end
function al.boot(a,e)W(a+1,e-9,4,7);W(a+1,e-3,9,3)end
function al.pot(a,e)W(a+1,e-6,8,6);A({a-1,e-5,a+11,e-5});A({a+1,e-8,a+8,e-8,a+5,e-8,a+5,e-10})end
function al.ball(a,e)aw(a+5,e-5,4);A({a+1,e-5,a+9,e-5})end
function al.bottle(a,e)for f=0,1 do V(a+f*6,e-6,4,6);A({a+2+f*6,e-6,a+2+f*6,e-10})end end
function al.chair(a,e)A({a+1,e,a+1,e-10,a+2,e-10,a+2,e-5,a+8,e-5,a+8,e,a+7,e,a+7,e-4,a+2,e-4,a+2,e})end
function al.radio(a,e)V(a,e-8,11,8);aw(a+4,e-4,2);A({a+8,e-6,a+8,e-2})end
function al.watch(a,e)aw(a+5,e-5,5);A({a+5,e-8,a+5,e-5,a+7,e-4})end
function al.cup(a,e)V(a+1,e-5,6,5);A({a+7,e-4,a+9,e-4,a+9,e-1,a+7,e-1});A({a+3,e-7,a+4,e-10})end
function al.radiator(a,e)for f=0,3 do A({a+f*3,e,a+f*3,e-9,a+f*3+1,e-9,a+f*3+1,e})end;A({a,e-8,a+10,e-8});A({a,e-2,a+10,e-2})end
function al.tool(a,e)W(a,e-10,9,4);W(a+3,e-6,2,6)end
function al.roll(a,e)aw(a+3,e-4,4);A({a+3,e-8,a+10,e-8,a+10,e,a+3,e})end
function al.crate(a,e)V(a,e-9,10,9);A({a,e-9,a+10,e});A({a,e,a+10,e-9})end
function al.can(a,e)for f=0,1 do V(a+f*6,e-8,5,8);W(a+f*6,e-6,5,3)end end
function al.battery(a,e)V(a,e-7,10,7);W(a+1,e-9,3,2);W(a+7,e-9,3,2);A({a,e-4,a+10,e-4})end
function al.wheel(a,e)aw(a+5,e-5,5);aI(a+5,e-5,1)end
local function f0(a,l,e,bA,n,f2)local ba=14
n=C(n or 9,G((l-6)/ba))local o=a+l-n*ba
for f=0,n-1 do if(f+(f2 or 1))%4~=0 then al[bA](o+f*ba,e-1)end end
A({o-2,e,a+l-2,e});A({o-2,e+1,a+l-2,e+1})
end
local E={}E[1]={function(a,l,q,d)A({a+6,d-28,a+10,q,a+18,q,a+22,d-28,a+6,d-28});V(a+4,d-14,20,14);ax(a+5,d-13,18,12,4)A({a+8,d-14,a+11,d-21,a+13,d-16,a+16,d-23,a+20,d-14})local p=a+C(l-18,44);W(p-2,d-14,16,3);W(p+2,d-11,7,5);W(p-1,d-6,13,6);av(p-10,d)
end,function(a,l,q,d)local r=C(l-18,40)V(a+3,d-34,r,34);for f=1,G(r/5)-1 do A({a+3+f*5,d-32,a+3+f*5,d-13})end
W(a+1,d-35,r+4,3);W(a+1,d-14,r+4,4);aZ(a+4,d-24,r-2,10,2);av(a+r+11,d-1,true)end,function(a,l,q,d)local r=C(l-14,44)
W(a+2,d-16,r,3);A({a+5,d-13,a+5,d,a+8,d-13});A({a+r-2,d-13,a+r-2,d,a+r-5,d-13})V(a-1+6,d-21,r-2,4);A({a+22,d-21,a+32,d-33,a+37,d-30,a+28,d-21,a+26,d-23});av(a+r+7,d)end,function(a,l,q,d)A({a+2,d,a+2,d-22,a+6,d-29,a+15,d-32,a+24,d-29,a+28,d-22,a+28,d,a+2,d});A({a+9,d-6,a+9,d-15,a+15,d-19,a+21,d-15,a+21,d-6,a+9,d-6});aZ(a+10,d-14,10,7,2)
A({a+13,d-32,a+13,q});A({a+17,d-32,a+17,q})if l>56 then local p=a+l-20;A({p,d,p-2,d-8,p,d-17,p+14,d-17,p+16,d-8,p+14,d,p,d});A({p-1,d-5,p+15,d-5});A({p-1,d-12,p+15,d-12})end
av(a+35,d)end,function(a,l,q,d)local r=C(l-6,54)W(a+3,d-15,r,3);A({a+6,d-12,a+6,d});A({a+r,d-12,a+r,d})
for f=0,2 do aw(a+22+f*5,d-20,4)end
A({a+r-6,d-15,a+r-6,d-28,a+r-14,d-32,a+r-18,d-26,a+r-11,d-26,a+r-14,d-32});av(a+12,d-1,true)end,}E[2]=function(a,l,q,d,r)local p=a+C(l-12,46)W(a+2,q+5,l-6,2);aw(a+14,q+6,6);aw(a+14,d-20,6)A({a+8,q+6,a+8,d-20});A({a+20,q+6,a+20,d-20})
W(a+5,d-13,40,4);W(a+7,d-9,5,9);W(a+37,d-9,5,9)V(a+8,d-26,13,13)if r==2 then for f=0,4 do A({a+24+f*4,d-13,a+24+f*4,d-25})end;A({a+22,d-25,a+42,d-25})elseif r==3 then aw(a+32,d-15,8);for f=0,5 do local o=f*1.05;A({a+32+8*math.cos(o),d-15+8*math.sin(o),a+32+10*math.cos(o+0.3),d-15+10*math.sin(o+0.3)})end
elseif r==4 then A({a+24,d-13,a+24,d-25,a+28,d-30,a+38,d-30,a+42,d-25,a+42,d-13});aw(a+33,d-21,3);A({a+33,d-30,a+33,d-36,a+37,d-36})else W(a+21,d-21,12,2);V(a+33,d-24,8,11)end
if l>58 then av(a+l-9,d)end
end
E[3]=function(a,l,q,d,r)
local c=a+10
W(c-3,d-38,6,34);W(c-7,d-4,26,4);V(c+3,d-37,15,10);W(c+9,d-27,3,7);W(c+2,d-15,18,3);aw(c+22,d-32,4)if r==2 then ax(c+4,d-36,13,8,2)elseif r==4 then aw(c+11,d-18,5)else W(c+7,d-19,8,4)end
if l>50 then av(c+32,d-1,true)end
if l>70 then V(a+l-14,d-22,12,22);A({a+l-14,d-15,a+l-2,d-15});A({a+l-14,d-8,a+l-2,d-8})end
end
E[4]=function(a,l,q,d,r,bA)W(a+2,d-14,l-5,2);W(a+2,d-7,l-5,2)for f=0,G((l-8)/9)-1 do aw(a+7+f*9,d-9,2)end
A({a+6,d-5,a+6,d});A({a+l-8,d-5,a+l-8,d})
for f=0,G((l-26)/17)do al[bA](a+4+f*17,d-15)end
local p=a+l-12
V(p-4,q+6,12,8);A({p+2,q+14,p+2,q+22,p-5,d-26,p-8,d-22,p-5,d-26,p-1,d-23})end
local R={}R[1]=function(a,l,q,d,bA)local r=C(l-6,46)av(a+r-8,d-10);V(a+7,d-23,9,3);A({a+12,d-20,a+12,d-17})
W(a+3,d-17,r,2);ax(a+4,d-14,r-2,14,5);V(a+4,d-15,r-2,15)end
R[2]=function(a,l,q,d,bA)local r=C(l-5,62)av(a+r-5,d-10);V(a+r-22,d-25,10,8);A({a+r-22,d-25,a+r-19,d-29,a+r-12,d-29,a+r-12,d-25})V(a+3,d-17,r,17);A({a+3,d-4,a+3+r,d-4})
for f=0,G((r-6)/15)-1 do al[bA](a+7+f*15,d-5)end
end
R[3]=function(a,l,q,d,bA)local r=l-22
for B=0,1 do for f=0,G(r/14)-1 do al[bA](a+5+f*14,d-4-B*15)end;A({a+3,d-3-B*15,a+3+r,d-3-B*15})end
A({a+2,d,a+2,d-32,a+4+r,d-32,a+4+r,d})av(a+l-7,d);A({a+l-17,d-11,a+l-15,d-4,a+l-11,d-4,a+l-10,d-11,a+l-17,d-11})
end
local L={}function L.store(a,l,q,d,y)for B=0,2 do for f=0,G((l-6)/13)-1 do if(f*2+B+y)%5~=0 and not(B==2 and f%2==1)then V(a+3+f*13,d-12-B*13,12,12);A({a+3+f*13,d-7-B*13,a+15+f*13,d-7-B*13})end end end
end
L.office=a7.DRAW.office
function L.canteen(a,l,q,d,y)
for f=0,l>60 and 1 or 0 do local p=a+6+f*34;av(p,d-1,true);W(p+9,d-13,14,2);A({p+16,d-11,p+16,d});al.cup(p+11,d-14)end
A({a+l-12,d-20,a+l-3,d-20});cq(a+G(l/2)-8,q+6,16,14)end
function L.fix(a,l,q,d,y)a7.DRAW.work(a,l,q,d,y);if l>58 then av(a+l-7,d)end
end
function L.power(a,l,q,d,y)local c=a+18
aw(c,d-18,15);aw(c,d-18,12);aI(c,d-18,2)for f=0,2 do local o=f*1.05;A({c-12*math.cos(o),d-18-12*math.sin(o),c+12*math.cos(o),d-18+12*math.sin(o)})end
A({c,d-18,a+l-22,d-16});V(a+l-24,d-23,20,14);W(a+l-26,d-9,24,9);A({a+l-8,d-23,a+l-8,q});A({a+l-12,d-23,a+l-12,q})
end
function L.lab(a,l,q,d,y)for f=0,l>62 and 1 or 0 do local p=a+4+f*36;A({p+12,d,p+17,d-14,p+22,d});A({p+8,d-12,p+24,d-32,p+28,d-28,p+12,d-8,p+8,d-12});A({p+14,d-16,p+22,d-26,p+23,d-21});av(p+3,d)end
end
function L.dock(a,l,q,d,y)V(a+l-34,d-40,32,40);ax(a+l-33,d-39,30,13,4)
al.crate(a+l-29,d-1);al.crate(a+l-17,d-1);al.crate(a+l-23,d-11);av(a+l-44,d)if l>62 then al.crate(a+4,d-1);al.crate(a+4,d-11)end
end
function L.show(a,l,q,d,y)V(a+3,q+8,l-8,d-q-16);A({a+8,q+30,a+22,q+12});A({a+13,q+32,a+27,q+14})
al.coat(a+14,d-12);aI(a+19,d-25,2);A({a+19,d-12,a+19,d-9});al.chair(a+l-26,d-9);A({a+3,d-9,a+l-5,d-9})A({a+l-12,q+8,a+l-12,q+14,a+l-16,q+18,a+l-8,q+18,a+l-12,q+14})end
L.empty=a7.DRAW.empty
local aT,cX=404,88
local aJ
local function b_(m)
local z=j.rooms(m)local aF=0
for Q,aX in ipairs(z)do aF=u(aF,#aX)end
local aC=C(90,G(336/aF))local aD=C(76,G((aT-cX-54)/#z))return z,aF,aC,aD,240-G(aF*aC/2)end
local function b5(...)return(i.F[4075]or i.cold(4075,function()return G,V,aM,u,C,A,aw,O,W end))(...)end
local function cy(...)return(i.F[4076]or i.cold(4076,function()return aT,aj,af,ao,eN,bW,E,L,R,aI,G,V,b_,aM,A,ax,f0,W,bg,b5 end))(...)end
local function ae(m)local q={m.id,m.cond<5 and 1 or 0,m.conserved and 1 or 0,b.year,m.b and m.b.fl or 0}for Q,aX in ipairs(j.rooms(m))do q[#q+1]=table.concat(aX,',')end
return table.concat(q,';')end
function j.open(m)j.h=nil;for n,s in ipairs(aj.firms)do if s==m then aj.selIdx=n end end;b.err=nil;b.screen='plant'end
local function eo()local m=aj.firms[aj.selIdx];return j.has(m)and m or nil end
local function dm()local m=eo()
if not m then b.screen='business';return end
local z,aF,aC,aD,aS=b_(m)if j.h~=m.id then j.h,j.f,j.c,j.add=m.id,1,1,nil end
j.f=_(j.f,1,#z);j.c=_(j.c,1,#z[j.f])local dn=aj.retail(m)b.header(m.name,v.title(v.Cities()[m.cid])..h('„rˇUh')..j.total(m)..h('  ')..j.limit(m)..h('„ yjV&C')..m.cond..'/10')
local f=ae(m)if not aJ or aJ.k~=f then aJ={k=f,out=cy(m)}end
local di=b.oy
b.oy=0
ao.show(aJ.out)if dn then b.bold(aS+G(#z[#z]*aC/2)-73,aT-#z*aD-29,m.fmt==9 and h('–£¯–òı–ï–†–ú–ê–ì')or h('–ú–ê–ì–ê–ó–ò¯'),146,15,true)end
for o,aX in ipairs(z)do for c in ipairs(aX)do
local a,e=aS+(c-1)*aC,aT-o*aD
if not j.add and o==j.f and c==j.c then for p=3,5 do b.box(a+p,e+p,aC-2*p,aD-2*p)end end
b.hit(a,e,aC,aD,function()j.f,j.c,j.add=o,c,nil end,'section '..o..':'..c)end end
if m.cond>0 then for o=1,#z+1 do if j.canAdd(m,o)then
local n=z[o]and#z[o]or 0
local a,e=aS+n*aC+(o==1 and 8 or G(aC/2)-18),aT-o*aD+G(aD/2)-18
if o==#z+1 then a,e=aS-46>4 and aS-46 or 6,u(88,aT-#z*aD-38)elseif o==1 then a=C(438,a)end
bn(a,e,function()j.add=o end)end end end
b.oy=di
local e=412
local y=j.stats(m)local az,d=bg(z[j.f][j.c])
if j.add and j.canAdd(m,j.add)then
local am=j.job(m,j.add)b.bold(16,e,j.add==#z+1 and h('¯ —ç')or j.add==1 and h('¿zDHÌÀ')or h('¿zDHÌ∆—çC')..j.add,448,21)b.wrap(h('¿·H«rAZA AOG–ßwiÕNFMF⁄BsuQ.'),e+28,444,21,2)
b.btn(8,e+80,464,54,h('€OIDHMSh¬∑ ÍXE')..b.dollars(aU.usual(m.cid,am)),function()aU.tender(am)end)else
b.bold(16,e,j.name(m,az)..(#z>1 and h(' ¬∑ —ç ')..j.f or''),448,21)local dt
if j.works(az)then
local p,N=j.gears(m)[d],aj.FORMATS[m.fmt]dt=j.gearName(m,d)..h('G–ú√f')..u(1,aQ(N[5]*p[1]))..h('Fƒ@E')..O(N[5]*N[6]*p[2])..h('PR+Sˆ.')..(af[az]and(v.Cities()[m.cid].class or 1)<af[az][7]and h(' –ìeÈJFL‘*.')or'')
else dt=bF[az]and b.upper(M(bF[az][4]))..'.'or h('–ìXCDUq—çG–†MFwÃIN.')end
b.wrap(dt,e+28,444,21,2)local ez=j.works(az)b.btn(8,e+80,ez and 228 or 464,54,az=='empty'and h('–ßwÃIN?')or h('¯'),function()j.mode='room';b.screen='plant_pick'end)
if ez then b.btn(244,e+80,228,54,h('˙'),function()j.mode='gear';b.screen='plant_pick'end)end
end
if m.b then
local eu=m.b.st or m.b.cw and m.b.cw.n<1
b.text(16,e+146,eu and h('˜HÌDM.')or h('˜HM[G˙DJ”I+Sf')..m.b.w..(m.b.ct and m.b.ct.r>0 and h('Fˇ¡ sQ÷')..b.dollars(m.b.ct.r)or'')..'.',448,18)
if eu then b.btn(268,e+138,204,42,h('¯ ˆ'),function()aU.tender(j.job(m,m.b.fl))end)end
else b.text(16,e+146,h('ıŒE√@ O ')..y.slots..h('F=Ì ˘UC$')..y.val..'.',448,18)end
local fR=(m.hasManager and({2,3,12})[m.mgrTier]or 1)+y.order
b.wrap(y.teams>fR and h('˙^RC+MfLN[“NIƒ≈G¯UﬁOˆˇhZAuO.')or dn and h('–†œCYS*HËˆÕÊFt ~=VÛ')or h('–†œCSr&ˆ ˘UF~=V›eÕL¡ÈUÛ'),e+172,444,20,2)
b.btn(8,e+218,228,52,h('¯BƒDÀ'),function()if b.Trip then b.Trip.owner(m)end end)if dn then b.btn(244,e+218,228,52,h('˛  ˆ'),function()b.open('business',1)end)else b.btn(244,e+218,228,52,h('–ótPÍ≈'),function()ad.showFirm(m)end)end
b.bottom(function()b.open('business',1)end)end
local function b1(...)return(i.F[4077]or i.cold(4077,function()return bF,aj,ct,eL,h,j,eW,M,b,v,G,bC,O,eo,bg end))(...)end
function j.forget()aJ=nil end
i.reg('plant',{reset=function()aJ=nil;j.h=nil end,
week_end=bh,extra=function()local ac={}for Q,m in ipairs(aj.firms)do if m.r then ac[m.id]={r=m.r,b=m.b,x=m.ext,d=m.deal}end end
return{f=ac}end,setExtra=function(a)for Q,m in ipairs(aj.firms)do local o=a.f and a.f[m.id];if o then m.r,m.b,m.ext,m.deal=o.r,o.b,o.x,o.d;j.sync(m)end end
end,screens={plant=dm,plant_pick=b1},})
end
do
local b=i.V
local ao=b.Iso
local G,C,u,O,by=i.math.fl,i.math.min,i.math.max,i.math.round,i.math.abs
local h=b.L
local A,aM=ao.path,ao.mark
local ar={}b.Pen=ar
local b2,cz,co=math.sin,math.cos,math.pi
local cC,cn={},{}
function ar.show(ae,aS,dw,bE,bp,bt,b6)local ac=cC[ae]if not ac then
b6=b6 or{0.5,0.5,0,0}ao.begin(aS,dw,bE,bp,b6[1],b6[2],b6[3],b6[4]);ao.at(0,0)local fP=ao.lod;ao.lod=0
bt()ao.lod=fP
b.pause(4)ac=ao.tidy(14);ao.out={}cC[ae]=ac;cn[#cn+1]=ae
if#cn>4 then cC[table.remove(cn,1)]=nil end
end
if b.dry then return end
ao.show(ac)end
function ar.forget()cC,cn={},{}end
local function dS(a,e,l,w)A({a,e,a+l,e,a+l,e+w,a,e+w,a,e});aM({a,e,a+l,e,a+l,e+w,a,e+w})end
local function dq(g,f8)
for Q=1,f8 or 2 do
local p,n={},#g
for f=1,n,2 do
local o,r=g[f],g[f+1];local c,N=g[f+2]or g[1],g[f+3]or g[2]local an=#p;p[an+1],p[an+2],p[an+3],p[an+4]=o*0.75+c*0.25,r*0.75+N*0.25,o*0.25+c*0.75,r*0.25+N*0.75
end
g=p
end
return g
end
local function ax(...)return(i.F[4078]or i.cold(4078,function()return G,u,C,A end))(...)end
local function a9(g,az,er)if er then g=dq(g,er)end
if az==1 then ax(g,1)elseif az==3 then ax(g,3,0.45)elseif az==4 then ax(g,3)end
local p={};for f=1,#g do p[f]=g[f]end;p[#p+1]=g[1];p[#p+1]=g[2]A(p);aM(g)end
local function eg(a,e,o,r,n)local g={};n=n or 14;for f=0,n-1 do local s=f/n*2*co;g[#g+1]=a+o*cz(s);g[#g+1]=e+(r or o)*b2(s)end;return g end
local function aI(a,e,z,az,r)a9(eg(a,e,z,r,z>60 and 44 or z>12 and 20 or 12),az or 1)end
local function d8(bE,bp,bD,bQ,bR,bo,az)local N=u(1,((bQ-bE)^2+(bR-bp)^2)^0.5);local o,r=(bQ-bE)/N,(bR-bp)/N
a9({bE-o*bD*0.6-r*bD,bp-r*bD*0.6+o*bD,bQ+o*bo*0.6-r*bo,bR+r*bo*0.6+o*bo,bQ+o*bo-0,bR+r*bo,bQ+o*bo*0.6+r*bo,bR+r*bo*0.6-o*bo,bE-o*bD*0.6+r*bD,bp-r*bD*0.6-o*bD},az)
end
local function f3(a,e,l,w,ba)for o=ba,l+w-1,ba do A({a+C(o,l),e+u(0,o-l),a+u(0,o-w),e+C(o,w)})end
end
local function fO(a,e,l,w,ba)ao.hatch(a,e,a,e+w,a+l,e+w,a+l,e,ba or 3)end
ar.box,ar.shape,ar.ball,ar.limb,ar.slope,ar.lines,ar.oval,ar.soft,ar.path,ar.mark=dS,a9,aI,d8,f3,fO,eg,dq,A,aM
function ar.solid(a,e,l,w)a9({a,e,a+l,e,a+l,e+w,a,e+w},1)end
function ar.tree(a,e,y,fC)ao.tree(a+e,e-a,y,fC)end
function ar.man(...)return(i.F[4079]or i.cold(4079,function()return aI,d8,u,C,A,a9 end))(...)end
function ar.house(...)return(i.F[4080]or i.cold(4080,function()return ao,dS,aM,A,a9 end))(...)end
function ar.water(a,e,o,r)for f=-1,1 do A({a-o*0.5+f*5,e+f*r*0.42,a+o*0.4+f*4,e+f*r*0.42})end;a9(dq({a-o,e+2,a-o*0.5,e-r,a+o*0.4,e-r*0.8,a+o,e-2,a+o*0.6,e+r,a-o*0.5,e+r*0.8}),2)end
function ar.wheat(a,e)local g={};for f=-1,1 do local o=a+f*8;for p,x in ipairs({o,e,o,e-15,o-3,e-19,o,e-12,o+3,e-18,o,e-9,o-4,e-14,o,e-7,o,e})do g[#g+1]=x end end;A(g)end
function ar.hill(a,e,l,w)local g={};for f=0,8 do local q=f/8;g[#g+1]=a-l+2*l*q;g[#g+1]=e-w*b2(co*q)end;for f=5,7 do local q=f/8;local o,r=a-l+2*l*q,e-w*b2(co*q);A({o,r+2,o+4,r+w*0.55});A({o-5,r+1,o,r+w*0.6})end;A(g);aM(g)end
function ar.lamp(a,d,w)a9({a-7,d-w,a+7,d-w,a+5,d-w+14,a-5,d-w+14},2);a9({a-9,d-w,a,d-w-7,a+9,d-w},1)for f=0,6 do local o=co*(0.1+f*0.8/6);A({a+cz(o)*14,d-w+8+b2(o)*12,a+cz(o)*30,d-w+8+b2(o)*26})end
ar.solid(a-1.5,d-w+14,3,w-14);ar.solid(a-5,d-5,10,5)
end
local e9={{'¯ '},{'€F‹’ÕÃT'},{'–•eES]'},{'–ëˇ!'}}function ar.seal(...)return(i.F[4081]or i.cold(4081,function()return h,ar,b,e9,aI,cz,aM,A,co,a9,b2 end))(...)end
local aH={over=nil,seen={}}b.Rules=aH
local cu={}aH.PAGE=cu
function aH.add(ae,cH,...)cu[ae]={cH,...}end
local dG={{'–ßwÔ]'},{'˛ '},{'–ßtﬂuM['}}function aH.page(ae,e,fh)
local z,r=cu[ae],{}for f=2,#z do r[#r+1]={h(dG[f-1][1],dG[f-1][2]),h(z[f][1],z[f][2])}end
local Q,n=b.flow(r,e,fh or 760,'rules:'..ae)return n
end
function aH.gate(ae)local z=cu[ae]if aH.seen[ae]and aH.over~=ae then return false end
b.header(h(z[1][1],z[1][2]),h(''))
aH.page(ae,84,592)b.btn(8,600,464,70,h('¿'),function()aH.seen[ae]=1;aH.over=nil;b.dirty=true end)return true
end
function aH.mark(ae,a,e,bt)a,e=a or 440,e or 67
b.cut(a,e,30,28);b.box(a,e,30,28);b.bold(a,e+3,'?',30,20,true)
b.hit(a,e,30,28,bt or function()aH.over=ae end,'?')end
i.reg('art',{reset=function()aH.over,aH.seen=nil,{}end,extra=function()return aH.seen end,setExtra=function(a)aH.over,aH.seen=nil,a or{}end,})
end
do
local b=i.V
local P,ag,aq,fb=b.Scene,b.Jobs,b.Transit,b.Week
if not(P and ag and aq)then return end
local G,C,u,O,_=i.math.fl,i.math.min,i.math.max,i.math.round,i.math.clamp
local h=b.L
local v,ak,bV,X=b.World,b.Civic,b.Know,b.Hero
local D=P.dice
local function M(x)return h(x[1],x[2])end
local function F()return b.elapsed or 0 end
local T={cur=nil,next=21,no=0,road=0,work=14,count=0}b.Trip=T
function T.away()local c=T.cur;return c~=nil and v.S(b.hero)==c.c end
function T.hotel(k)local c=T.cur;if b.Runs and b.Runs.cur and b.Runs.cur.at and k==b.Runs.cur.to then return true end;return c~=nil and k~=nil and k==c.c and F()<=c.e+1 end
local function aK()local c=T.cur;return c and u(0,c.e-F())or 0 end
local bU={work={{'∆≈hs~'},{'–¢i*TˆRVh˘FAÔUÙSVFYjhCS“Cƒ.'},5},
study={{' '},{'–£QRV^@SFj«P DXVhAﬂu˘CD« YNÀ.'},8},fair={{'∆ƒDÀ'},{'¿ZuFj√qˆA TTG¯EKÓ»VqpYNIÛ'},4},
audit={{'*HÒ'},{'ı“i&Õﬂu˘RC~«[Wﬂu˘iG–†LMÃI.'},5},aid={{' ˇ'},{'–¢iRCQN ≈fÊœÈ]FOhJ.'},6},
}T.KIND=bU
local e6={eng={'work','study','fair'},mgr={'work','fair','audit','study'},fin={'audit','study'},med={'aid','study'},edu={'study','fair'},law={'audit'},press={'fair','audit'},gov={'audit','study'},trade={'fair'},work={'work','fair'},trd={'work','study'}}
local cQ={{{'–†yOIhD]*EoÀ'},4,22,3,4,{craft=2},{'˙∆NJI·JdIŸG˜]r¡ÕDÛ'},{stress=6},{'–õ&@NJh·J”ItGıHWyÚt ˘^.'},'work'},
{{'–ßWÈ√œADLi'},2,6,2,5,'pal',{'˛“Nt DTÔPi OÓÚFŒENPÙL.'},{mood=4},{'–ìVjZAEÂJG–¢ÁCK’].'},'work'},
{{'˙DQ[Î]ÔˆWU'},6,34,3,0,{stress=8},{'¯ˆ s~Ù√G€RŸFCLN[*.'},nil,nil,'work'},{{'˜KW›‡œ oUH'},2,10,4,4,{fame=2,mood=6},{'˙W F‰¡F=SqÓJf˚˝S¸.'},{stress=10,p=-1},{'¿O ÓJ[ uG˙ —ç^ﬁÚCAU.'},'work'},
{{'Ïp»¡FwVj«'},5,14,2,0,{craft=2},{'–¢NOIuZdFJCpÚ∆◊NÛ'},nil,nil,'study'},{{'ıLPÙMJ^ J'},4,12,2,4,{craft=2},{'¯=ﬂ&BDB…iG–óQE^RdIÛ'},{energy=-4},{'€ﬁÔA∆⁄‡UG–ëŸYTIÂBd›N.'},'study'},
{{'Ï»ÿ‰*H—ÑÃj'},1,6,3,4,{fame=1,mood=6},{'¿H—ÑÃjrXJqÓJf˚ıY —çwA√It¸.'},{stress=6},{'˙NÕÎDO&˘CNGıCCA∆]D.'},'study'},
{{'¿^I”+*E'},3,8,2,5,'pal',{'€ y—äAA=u˘WiAKŸ.'},{mood=4},{'–¢LI…K&NCÿ¡.'},'study'},
{{'˙ACZu'},4,18,2,0,{mood=8},{'€PSAoFYOÙDM TÀFATÀFYO YR¡ﬁŒJ.'},nil,nil,'fair'},
{{'ıD»WÿŒEDUË'},5,20,3,5,{fame=2},{'˛ y+ﬁ DUBXG˛-wÀZ@CyO˘qD.'},{stress=5},{'¿~AÿG˜‰ZFCÃIÿ.'},'fair'},
{{'–†»T'},2,8,2,5,'pal',{'˙Ô TÀPiPLÔA Ã^ÎyeÛ'},{mood=-2},{'˛TAÚNG˜¡Õﬂ≈œ.'},'fair'},
{{'¿~YNIVoÀﬁW”+'},2,8,4,6,{craft=3},{'–ßXWENH H‹∆o‘Gıi QZ.'},{p=-2,stress=8},{'ıdr‰ZAƒG˙UIŸÿFÿ¡.'},'fair'},
{{'¿~«IC=‡œ'},5,16,2,4,{craft=2},{'˙oqY CÍ ÀZA√IO.'},{stress=6},{'¿F&F&ŒG–óQELI‘rÍ.'},'audit'},
{{'¿LÃM»A∆‡'},4,22,2,0,{mood=2},{'¿Ei@√F∆‡CDEeq~∆¡=ﬂT.'},nil,nil,'audit'},
{{'–†Vj÷‡VˇT'},2,6,3,5,'pal',{'˙ J —ç⁄Eÿ‰BNC~.'},{stress=4},{'˙›G–òAUIœ.'},'audit'},{{'¿o«IuÒq…iNM'},1,2,-4,0,'bribe',{'˛uÒ ¡F∆CS.'},nil,nil,'audit'},
{{'¿o«Iˆ L+'},6,28,3,0,{fame=3,craft=2},{'¿”+& s¡ DeG¿HDEKVjM.'},nil,nil,'aid'},{{'˙—ä»J&Cj'},5,22,3,2,{trust=3,mood=6},{'ÏQZA˘iF¡^q√œWV^.'},{health=-4},{'˝e OG˙O‹dPSAK ≈AÊœÛ'},'aid'},
{{'¯÷√œW√¡'},3,12,2,5,'pal',{'–ßL’@UIuAKOACd.'},{mood=2},{'˙AAP¡ﬁSG¯CQJEoV.'},'aid'},
{{'¿⁄«IE^›e'},2,6,0,0,{stress=-12,mood=8},{'€ sZpIH‹=DÊF=ÊEYS”.'},nil,nil},{{'˙ÂAA·o˘@^h¬∑ $4'},1,2,0,0,'gift',{'¿HË˘PJ BdGıÀﬁRŒEÛ'},nil,nil},
}T.ACT=cQ
local eS={{''},{' ˘'},{''},{'˘'},{''}}local function c7(o,r)local bE,bp=v.xy(v.Cities()[o].cells[1]);local bQ,bR=v.xy(v.Cities()[r].cells[1])
return u(1,math.abs(bE-bQ)+math.abs(bp-bR))end
local function cj(o,r)local aV
for Q,cO in ipairs(aq.listTickets(o,r))do if cO.hours>0 and cO.seats>=0 and(not aV or cO.hours<aV)then aV=cO.hours end end
return _(aV or O(c7(o,r)*0.6),2,30)
end
T.hours=cj
function T.place(...)return(i.F[4082]or i.cold(4082,function()return v,D,c7,C end))(...)end
local function fS()local B,g=ag.current,b.person
if not B or T.cur or F()<T.next or(B.weeksWorked or 0)<3 or(g.illness or 0)>0 or v.S(b.hero)~=B.cid then return false end
if(b.Politics and b.Politics.mayorCid>0)or(B.tier or 1)<2 and D(4)>1 then return false end
local bB=e6[ag.role(B.roleId)[2]]if not bB then return false end
local f=bB[D(#bB)]local k=T.place(B.cid,f)if not k then return false end
T.next=F()+75+D(60)return P.push('trip_offer',{c=k,k=f,m=u(2,O(B.weeklyPay*0.06)),n=bU[f][3]+D(3)})
end
local function db(...)return(i.F[4083]or i.cold(4083,function()return ag,bU,h,M,aq,T,b,v,G,cj,F end))(...)end
T.go=db
function T.shift()local c,B,g=T.cur,ag.current,b.person
if not c or F()>c.e then return 0 end
if B and not c.f then B.lastShiftDay=F();B.shiftsDone=(B.shiftsDone or 0)+1 end
if c.d~=F()then c.p=c.p+1;g.energy=u(0,g.energy-14)end
g.cash=g.cash+(c.m or 0)return 1
end
function T.act(...)return(i.F[4084]or i.cold(4084,function()return cQ,i,ak,ag,bV,h,eS,P,M,T,b,fb,D,u,F end))(...)end
function T.grade()local c=T.cur;local p=c.p/c.n;return p<0.6 and 1 or p<1 and 2 or p<1.5 and 3 or 4 end
local function a4(...)return(i.F[4085]or i.cold(4085,function()return X,ag,bV,h,P,T,b,_,C,F,O end))(...)end
function T.back()local c=T.cur
if not c then return false end
return i.tx(function()local k=v.S(b.hero)T.quiet=true
local bM=k==c.h or aq.ride(cj(k or c.c,c.h),'ride',v.Cities()[c.h].cells[1])T.quiet=nil
if not bM then return true end
a4();b.Items.syncHousing()b.screen=P.q[1]and'scene'or'place'return true
end)end
function T.owner(...)return(i.F[4086]or i.cold(4086,function()return i,ag,bU,h,T,b,v,c7,db,u,O end))(...)end
P.later('trip_offer:must trip_end:must:quiet road_chess road_cards road_child road_stop road_case road_song road_buffet road_talk job_boss job_new job_idea job_feast',105,function()return ag,bU,h,P,M,T,b,D,db,u,C,F,O end)local cw={'chess','cards','child','stop','case','song','buffet','talk'}function T.met(w)if T.quiet or b.Runs and b.Runs.quiet or w<3 or F()<T.road or D(100)>55 or not b.person.alive then return end
local f=cw[D(#cw)]if f==T.last then f=cw[D(#cw)]end
if P.push('road_'..f,{c=v.S(b.hero)})then T.last=f;T.road=F()+6;b.screen='scene'end
end
local dP={'job_boss','job_new','job_idea','job_feast'}local function bh()if fS()then return end
local B=ag.current
if B and not T.cur and F()>=T.work and(B.weeksWorked or 0)>=2 and D(3)==1 then
local f=dP[D(#dP)]if f~=T.lastw and P.push(f,{f=D(2)==1})then T.lastw=f;T.work=F()+40+D(30)end
end
end
local function bd(Q,aa)local c=T.cur
if not c then return end
local a2=v.S(b.hero)if F()==c.e and a2==c.c and aa and not aa.stopReason then aa.stopReason=h('˛^◊HÌsuUG¿jB^.')end
if F()>c.e+4 then
T.cur=nil
b.log(h('˛^◊HT'),h('€RCÒÔpIWH.'))if a2~=c.h then b.Items.onHexEnter(b.hero)end
end
end
local function dm(...)return(i.F[5001]or i.cold(5001,function()return cQ,bU,h,M,T,b,v,G,aK,F end))(...)end
i.reg('trips',{reset=function()T.cur,T.msg,T.next,T.no,T.road,T.work,T.count=nil,nil,21,0,0,14,0 end,week_end=bh,day_step=bd,extra=function()return{c=T.cur,n=T.next,o=T.no,r=T.road,w=T.work,k=T.count}end,
setExtra=function(a)T.msg=nil;T.cur,T.next,T.no,T.road,T.work,T.count=a.c,a.n or F()+21,a.o or 0,a.r or 0,a.w or F()+14,a.k or 0;if T.cur then b.Items.syncHousing()end end,deal_cards=function(at)local c=T.cur
if c then at[#at+1]={h('˛^◊HTF')..v.title(v.Cities()[c.c])..': '..c.p..'/'..c.n..h(',  ')..aK(),b.go('mission')}end
end,screens={mission=dm},})
end
do
local b=i.V
local G,C,u,O,_=i.math.fl,i.math.min,i.math.max,i.math.round,i.math.clamp
local h,ah=b.L,b.roll
local v,ak,bV,X,aG,P,cW=b.World,b.Civic,b.Know,b.Hero,b.Items,b.Scene,b.Story
local D=P.dice
local function M(x)return h(x[1],x[2])end
local J={own={},before={},life={},seen={},ruin=nil}b.Past=J
local aJ,dW
local function F()return b.elapsed or 0 end
local function be(n)local c=v.Countries()[n];return c and v.title(c)or'?'end
local function cB(g,an,m)return g.sex==2 and m or an end
local c_={{'BKÔˆ›O&˘'},{'B≈&'},{'B‰ŸqKo'},{'-BƒDSB∆O'},{'BœCtŸ'}}
local a_={{'˜L ŸOT'},{'¿jVhz'},{'˛ '},{'–ó '}}function J.world()local ae=b.seed..':'..b.base..':'..b.nations..':'..(b.totalHex or 0)if aJ and dW==ae then return aJ end
local ac,bx={},v.Countries()local n=#bx
for f=1,4 do
local e=b.base-84+(f-1)*20+ah(f,901,13)if ah(f,902,100)<=(f==4 and 85 or 72)and n>0 then
local o,r=ah(f,903,n),nil
for B=0,n-1 do local a=(o+B+ah(f,904,n))%n+1;if a~=o and(not r or bx[o].adj and bx[o].adj[a])then r=a;if bx[o].adj and bx[o].adj[a]then break end end end
local s=C(b.base-1,e+1+ah(f,905,5))if e<b.base-1 then ac[#ac+1]={k='war',y=e,e=s,a=o,b=r,w=r and(ah(f,906,2)==1 and o or r)or o,why=ah(f,907,#c_)}end
end
end
for f=1,3 do
if ah(f,911,100)<=80 then local e=b.base-76+(f-1)*25+ah(f,912,18);if e<b.base then ac[#ac+1]={k='flu',y=e,e=C(b.base-1,e+ah(f,913,2)-1),nm=ah(f,914,#a_)}end end
if ah(f,915,100)<=70 then local e=b.base-70+(f-1)*24+ah(f,916,16);if e<b.base then ac[#ac+1]={k='slump',y=e,e=C(b.base-1,e+1+ah(f,917,3))}end end
end
for c=1,n do
for f=1,2 do if ah(c*10+f,921,100)<=45 then local e=b.base-66+(f-1)*32+ah(c*10+f,922,26);if e<b.base then ac[#ac+1]={k='hunger',y=e,e=e,a=c}end end end
end
table.sort(ac,function(a,e)if a.y==e.y then return a.k<e.k end;return a.y<e.y end)aJ,dW=ac,ae
return ac
end
local function f5(s)return s.y==s.e and tostring(s.y)or s.y..'-'..s.e end
function J.eventText(s)if s.k=='war'then
if not s.b then return h('–ìO◊TP=F')..be(s.a)end
return h('ı: ')..be(s.a)..h('  ')..be(s.b)..', '..M(c_[s.why or 1])..h('G¿y+f')..be(s.w)elseif s.k=='flu'then return M(a_[s.nm])..h('F—çtPE DO=')
elseif s.k=='slump'then return h('–úHÿhzpFs~ D«')end
return h('¯HhAX~F')..be(s.a)end
local function a2(s,c)return s.k=='war'and(s.a==c or s.b==c)or s.k=='hunger'and s.a==c or s.k=='flu'or s.k=='slump'end
function J.recentWar(c,gh)local aV
for Q,bf in ipairs({J.world(),J.own})do for Q,s in ipairs(bf)do if s.k=='war'and a2(s,c)and b.year-s.e<=gh then aV=s end end end
return aV
end
local dB={war={'–§H*H¡ÙL’›e@ G–¶SﬂÂrA…·J”FKVoBMSRCÒÔd.'},
quake={'–ótNUCZ”IeWÀG–£DAOFÃÊEDUqFwPrÛ'},fire={'¿Á ¡ YW‡BW‡“HC‘ÍFKÌ…¡[P ÀG˜jSECNA^V.'},
flood={'¿Yo*HJE]ˆGı~BBB+SˆqÃB&&CŸ˘P√CÈ·i.'},}local eH={war={''},quake={''},fire={'ÊhK'},flood={'‰Â*Yo'}}
function J.makeRuin(k)local q=v.Cities()[k]local du=J.recentWar(q.country,9)local f=du and'war'or({'quake','fire','flood'})[ah(k,931,3)]J.ruin={cid=k,k=f,y=du and du.e or b.base-1,n=q.pop}local a2=#J.before+1;while a2>1 and J.before[a2-1][1]>J.ruin.y do a2=a2-1 end
table.insert(J.before,a2,{J.ruin.y,v.title(q)..': '..M(dB[f])})q.basePop=q.basePop or q.pop
q.live=u(60,G(q.pop*0.42));q.children,q.seniors=nil,nil
end
function J.ruinText(k)local z=J.ruin
if not z or z.cid~=k or J.ruinLevel(k)<=0 then return nil end
return M(eH[z.k])..', '..z.y,M(dB[z.k])..h(' ˝E+ ÃIZA')..b.num(z.n)..h(' .')end
function J.ruinLevel(k)for Q,an in ipairs(cW.mods)do if an.cid==k and an.ruin and an.left>0 then return G(100*an.left/an.total)end end
return 0
end
local function fY(q,N)local au=J.ruinLevel(q.id or 0)if au<=0 or q.ghost then return end
for f,d in pairs(q.services)do
local fJ=f==1 and au<85 or f==10 or f==4 and au<70 or f==3 and au<55 or f==16 or au<25
ak.setOpen(q,f,fJ and u(1,d.open-G(d.open*au/130))or 0)
end
end
local ce={{1,{''},1},{2,{' ]hDL'},1},{3,{'ÃtPÈDL'},1},{4,{''},1},{5,{' '},1},{5,{'DÊˇ^'},1},{6,{'&^*A='},1,1905},{7,{' ˆ'},1},{7,{'ÙdVˇT'},1},
{8,{'rCA∆Y^@j'},1},{9,{' '},1},{9,{'O]^W Y^'},1},{10,{'j&^q—Ñ=ˇ^'},1},{11,{'NV~^Pﬂuj'},2},{12,{'◊MHPÕÊ&˘'},1},{12,{'—Ñ'},3},{13,{'MStP@L'},2},{14,{'ptﬁRYz'},2},
{15,{'›ehN'},2},{16,{'ﬁOFAAQ'},2},{17,{'u¡HÎŸ&'},1,1910,1},{18,{'~‰~^'},1,1900,1},{19,{'—Ñ¡'},1,1925,1},{20,{'∆À…DXV'},1},{20,{'*TFUB“¡R'},1},{21,{'∆DH'},1},{23,{' —Ñ—Ñ'},1,1895},
{25,{'¡Hq∆ '},1},{26,{'∆Â˘h~'},1,1800,1},{22,{'∆ƒpMS^ ˘U'},3,1965},}local cR={village={fam=1,only=1,who={''},jobs={{8,{'rCA∆Y^@j'}},{4,{'Y&^*E”+'}}}},
lame={fam=3,unfit=1,child={9,{'–£J{a}W G¯⁄BHdF‹K-ÿt.'}}},face={fam=3,last={2,{'¿ÁP@^G€ÃAK+{}FŸ˘EDA…S.'}}},
lungs={fam=2,unfit=1,jobs={{3,{'∆s~F*'}},{6,{'   ˘'}}},last={1,{'˛SIY s~⁄EGıORpJ ˚U÷ÿ¸qKLÔ@ .'}}},
deaf={unfit=1,jobs={{7,{'ÙdVˇT'}}},child={6,{'¿”CjA‰JWG–ú DJ“FJ˘ DÚÛ'}}},debt={fam=1,noDad=1,last={0,{'–£L Y˘G˙DJpI—ÑiZF  BA$180@X.'}}},
prison={stop=3,last={2,{'˜G˝B~BB¡FMJ{a}ﬂf“i 4112.'}}},heir={last={0,{'¿pEYRYz:@ÿˆH=“¡Ì·ZB^G˙“¡COC…J{a}.'}}},
refugee={last={0,{'–ìO&˘B]ˆF~oﬁSÎÿWW”+^G˜”+rÒÔRs.'}}},orphan={fam=1,orphan=1},soldier={stop=3,last={0,{'˜pÚÙDG–®oSI·ZFKAsJ.'}}},
sailor={fam=2,jobs={{26,{'QH^Î˚–ß¸'}},{6,{'Èo^ YSUA˚–ß¸'}}},last={0,{'˚–ßÀ¸WpÚ∆LŒGı√Cﬂ^◊.'}}},
outcast={fam=3,edu=3,who={'—Ñ'},jobs={{16,{'K¡œWN¡Õ‡YjMS]Eyˇ√ '}},{11,{'ﬂujCY˘fKpFMFy+'}}},last={0,{'˜jB Y˘^*A·GÏˇ&CLpÚEÃL.'}}},
artist={fam=1,jobs={{5,{'¿pJ{a}PÃAAO˘'},0,1},{5,{'–†dpJ{a}ÙAEC'},0,1}},last={1,{'˛+Mj sJ ˆ To BXP $12.'}}},
exile={fam=2,edu=3,jobs={{13,{'MStWVÃ]D'}},{15,{'›NFXuÌEO '}}},last={0,{'˙∆DQF~oWF~oÙt~◊G€ÚBO&˘.'}}},
farmer={fam=1,who={''},jobs={{8,{'∆ÿhtC√C@+^'}}},last={1,{'–£L@+G˙DJpIKFeBAs‡=PÕ◊Û'}}},
}local dF={[1]=1,[2]=1,[3]=1,[4]=1,[5]=1,[6]=1,[8]=1,[10]=1,[17]=1,[18]=1,[19]=1,[20]=1,[21]=1,[26]=1}function J.noDad(bm)return cR[bm]and cR[bm].noDad~=nil end
function J.compose(g,k,bm)local bk,dr,K=bm=='plain',bm=='soldier',cR[bm]or{}
if K.fam then g.familyTier=K.fam end
if K.only then g.edu=K.only elseif K.edu or g.familyTier==3 then g.edu=u(K.edu or 2,g.edu or 1)end
J.before,g.vet,g.noDad={},nil,nil
local ac=J.before
local dd=v.Cities()[g.home]local bx=dd.country
local ab=g.birthY
local f_=ab*13+(g.day or 1)*31+(g.m or 7)*7+g.stats[1]*3+g.stats[4]+(b.hr or 1)%997
local f=0
local function z(n)f=f+1;return ah(f_+f*17,940+f%37,n)end
local function Z(e,fX,fz)ac[#ac+1]={e,h(fX,fz)}end
local l=cB(g,'','–∞')local function d(an,m)return cB(g,an,m)end
local dZ=g.familyTier or 2
local bw=dZ==1 and({{''},{'≈ÌAO'},{'¡'}})[z(3)]or dZ==2 and({{''},{'˘'},{''},{''}})[z(4)]or({{''},{'‡S˘B='},{''}})[z(3)]
bw=K.who or bw
Z(ab,'–†–æ–¥–∏–ª'..d('—Å—è','–∞—Å—å')..' –≤ –≥. '..v.title(dd)..', –≤ —Å–µ–º—å–µ '..M(bw)..'.','Born in '..v.title(dd)..', the child of '..tostring(bw[2])..'.')local bN,bK,bi,bX=K.orphan~=nil,false,nil,nil
local b3=0
local function aW(x)local y=M(x);if b.ru then y=y:gsub('{a}',l):gsub('{–∏–º}',d('–∏–º','–µ–π'))end;return y end
if K.child then ac[#ac+1]={ab+K.child[1],aW(K.child[2])}end
if bN then Z(ab+7,'–†–æ–¥–∏—Ç–µ–ª–µ–π –Ω–µ —Å—Ç–∞–ª–æ. –° —Å–µ—Å—Ç—Ä–æ–π —Ä–∞–∑–≤–µ–ª–∏ –ø–æ —Ä–∞–∑–Ω—ã–º –ø—Ä–∏—é—Ç–∞–º.','The parents were gone. The sister was sent to another orphanage.')end
local bf={}for Q,s in ipairs(J.world())do if a2(s,bx)and s.e>=ab and s.y<b.year then bf[#bf+1]=s end end
local function a5(s)return s.k=='war'and s.b~=nil and s.w~=bx end
local em=false
local function el(e)if em then return end
em=true
if(g.edu or 1)>=2 then Z(C(e,ab+16),'–û–∫–æ–Ω—á–∏–ª'..l..' —à–∫–æ–ª—É.','Finished school.')else Z(C(e,ab+12),'–®–∫–æ–ª—É –ø—Ä–∏—à'..'–ª–æ—Å—å –±—Ä–æ—Å–∏—Ç—å: –Ω–∞–¥–æ –±—ã–ª–æ —Ä–∞–±–æ—Ç–∞—Ç—å.','Had to leave school and work.')end
end
local function ga(s,a1)bK=true
local y,m=u(s.y,ab+18),s.e
bi,bX=y,m
local bs=z(5)if g.sex==2 and bs<=2 then bs=3 end
local am=({{' '},{''},{''},{'A=qYO'},{''}})[bs]
if g.sex==2 and bs==3 then am={'+√H'}end
if(g.edu or 1)>=3 and not K.edu and y<=ab+22 and z(100)<=70 then
g.edu=2
Z(y,'–£—á–∏–ª'..d('—Å—è','–∞—Å—å')..' –≤ –∫–æ–ª–ª–µ–¥–∂–µ, –Ω–æ –≤–æ–π–Ω–∞ –Ω–µ –¥–∞–ª–∞ –∑–∞–∫–æ–Ω—á–∏—Ç—å: —Ñ—Ä–æ–Ω—Ç, '..M(am)..'.','Was at college, but the war cut it short: the front, '..tostring(am[2])..'.')
else Z(y,'–í–æ–π–Ω–∞: '..be(s.a)..(s.b and' –∏ '..be(s.b)or'')..'. –£—à'..d('—ë–ª','–ª–∞')..' –Ω–∞ —Ñ—Ä–æ–Ω—Ç, '..M(am)..'.','War: '..be(s.a)..(s.b and' and '..be(s.b)or'')..'. Went to the front, '..tostring(am[2])..'.')end
local cr=u(1,m-y+1)X.gainCraft(g,24,C(46,16+cr*6+(bs==2 and 8 or 0)))
if bs==3 then X.gainCraft(g,12,14)elseif bs==4 then X.gainCraft(g,6,12);X.gainCraft(g,19,12)elseif bs==5 then X.gainCraft(g,17,14)end
g.stats[2]=C(10,g.stats[2]+1)local cf=dr and 60 or z(100)if cf<=28 then
Z(C(m,y+1),'–†–∞–Ω–µ–Ω–∏–µ. –ß–µ—Ç—ã—Ä–µ –º–µ—Å—è—Ü–∞ –≤ –≥–æ—Å–ø–∏—Ç–∞–ª–µ, –ø–æ—Ç–æ–º —Å–Ω–æ–≤–∞ —Å—Ç—Ä–æ–π.','Wounded. Four months in hospital, then back to the ranks.');if bk then g.health=84 end
elseif cf<=38 and bk then
Z(C(m,y+1),'–ö–æ–Ω—Ç—É–∑–∏—è –ø–æ–¥ –æ–±—Å—Ç—Ä–µ–ª–æ–º. –° —Ç–µ—Ö –ø–æ—Ä –ø–ª–æ—Ö–æ —Å–ø–∏—Ç'..d('—Å—è','—Å—è')..'.','Shell shock under fire. Sleep has been poor since.');g.traits.shell=true;g.stress=26
elseif cf<=44 and bk then
Z(C(m,y+1),'–û—Å–∫–æ–ª–æ–∫ –≤ –∫–æ–ª–µ–Ω–µ. –ö–æ–º–∏—Å—Å–æ–≤–∞–ª–∏, —Ö—Ä–æ–º–æ—Ç–∞ –æ—Å—Ç–∞–ª–∞—Å—å.','A splinter in the knee. Discharged with a limp.');g.traits.lame=true
end
local eD=not a5(s)local df=z(100)<=24+(bs==2 and 14 or 0)g.vet={y=m,w=eD and 1 or 0,m=df and 1 or 0}if eD then Z(m,'–ü–æ–±–µ–¥–∞. –í–µ—Ä–Ω—É–ª'..d('—Å—è','–∞—Å—å')..(df and' —Å –º–µ–¥–∞–ª—å—é: –≤ –≥–æ—Ä–æ–¥–µ –∑–¥–æ—Ä–æ–≤–∞—é—Ç—Å—è –ø–µ—Ä–≤—ã–º–∏.'or' –¥–æ–º–æ–π: –≤–µ—Ç–µ—Ä–∞–Ω–æ–≤ –∑–¥–µ—Å—å —É–≤–∞–∂–∞—é—Ç.'),'Victory. Came home'..(df and' with a medal: people greet you first.'or': veterans are respected here.'))
else Z(m,'–í–æ–π–Ω–∞ –ø—Ä–æ–∏–≥—Ä–∞–Ω–∞. –í–µ—Ä–Ω—É–ª'..d('—Å—è','–∞—Å—å')..' —Ç–∏—Ö–æ: –æ —Ñ—Ä–æ–Ω—Ç–µ –∑–¥–µ—Å—å –Ω–µ —Å–ø—Ä–∞—à–∏–≤–∞—é—Ç. –ù–æ —Å—Ç—Ä–µ–ª—è—Ç—å –∏ –º–æ–ª—á–∞—Ç—å –Ω–∞—É—á'..d('–∏–ª—Å—è','–∏–ª–∞—Å—å')..'.','The war was lost. Came back quietly: nobody asks about the front. But the skills stayed.')end
end
for Q,s in ipairs(bf)do
local a1=s.y-ab
local dR=s.e-ab
if s.k=='war'then
local cJ=g.familyTier==3
if dR<16 then
local p=z(100)if cJ and(p>40 or not bk)then Z(u(ab+1,s.y),'–í–æ–π–Ω–∞. –†–æ—è–ª—å –∑–∞–∫–æ–ª–æ—Ç–∏–ª–∏ –¥–æ—Å–∫–∞–º–∏ –∏ –≥–æ–¥ –∂–∏–ª–∏ –Ω–∞ –¥–∞—á–µ.','War. The piano was boarded up and the family spent a year in the country.')
elseif bk and p<=12 and not bN then
bN=true;Z(u(ab,s.y),'–í –≤–æ–π–Ω—É –ø–æ–≥–∏–±–ª–∏ —Ä–æ–¥–∏—Ç–µ–ª–∏. –î–∞–ª—å—à–µ –¥–µ—Ç—Å–∫–∏–π –¥–æ–º.','Both parents were killed in the war. Then came the orphanage.')elseif bk and p<=40 then Z(u(ab,s.y),'–û—Ç–µ—Ü —É—à—ë–ª –Ω–∞ –≤–æ–π–Ω—É –∏ –Ω–µ –≤–µ—Ä–Ω—É–ª—Å—è. –ú–∞—Ç—å —Ä–∞–±–æ—Ç–∞–ª–∞ –≤ –¥–≤–µ —Å–º–µ–Ω—ã.','Father went to war and never returned. Mother worked two shifts.');g.noDad=true;g.familyTier=u(1,g.familyTier-1)
elseif p<=70 then Z(u(ab+1,s.y),'–í–æ–π–Ω–∞. –≠–≤–∞–∫—É–∞—Ü–∏—è, —á—É–∂–æ–π –¥–≤–æ—Ä, —Ö–ª–µ–± –ø–æ –∫–∞—Ä—Ç–æ—á–∫–∞–º.','War. Evacuation, a strange yard, bread on coupons.');g.stats[2]=C(10,g.stats[2]+1)else Z(u(ab+1,s.y),'–í–æ–π–Ω–∞ –ø—Ä–æ—à–ª–∞ —Å—Ç–æ—Ä–æ–Ω–æ–π, –Ω–æ –∏–≥—Ä—É—à–∫–∏ –±—ã–ª–∏ –∏–∑ –≥–∏–ª—å–∑.','The war passed at a distance, but the toys were shell cases.')end
elseif not bK and dR>=18 and a1<=42 and g.age>s.e-ab-1 then
el(s.y)local p=dr and(s.e>=b.year-3 and 1 or 75)or z(100)if K.unfit then Z(u(s.y,ab+18),'–í–æ–π–Ω–∞. –ö–æ–º–∏—Å—Å–∏—è –ø–æ—Å–º–æ—Ç—Ä–µ–ª–∞, –≤–∑–¥–æ—Ö–Ω—É–ª–∞ –∏ –Ω–∞ —Ñ—Ä–æ–Ω—Ç –Ω–µ –≤–∑—è–ª–∞.','War. The medical board looked, sighed and did not send you to the front.')
elseif p<=(g.sex==2 and 38 or 62)then ga(s,a1)elseif cJ and p<=88 then Z(u(s.y,ab+16),'–í–æ–π–Ω—É –ø—Ä–æ–≤–µ'..d('–ª','–ª–∞')..' –≤ –æ—Ç–¥–µ–ª–µ —Å–Ω–∞–±–∂–µ–Ω–∏—è: –±—É–º–∞–≥–∏, –ø–µ—á–∞—Ç–∏ –∏ —á—É–∂–∏–µ —Å–∞–ø–æ–≥–∏.','Spent the war in the supply office: papers, stamps and other people\'s boots.');X.gainCraft(g,11,14)
elseif cJ then Z(u(s.y,ab+18),'–ù–∞ —Ñ—Ä–æ–Ω—Ç –Ω–µ –ø–æ–ø–∞–ª'..l..': —Å–µ–º–µ–π–Ω—ã–π –≤—Ä–∞—á –Ω–∞—à—ë–ª –ø–ª–æ—Å–∫–æ—Å—Ç–æ–ø–∏–µ —Å—Ä–∞–∑—É —Ç—Ä—ë—Ö —Å—Ç–µ–ø–µ–Ω–µ–π.','Was spared the front: the family doctor found flat feet of three degrees at once.')elseif p<=88 and K.jobs then Z(u(s.y,ab+16),'–í–æ–π–Ω–∞. –†–∞–±–æ—Ç—ã –ø—Ä–∏–±–∞–≤–∏–ª–æ—Å—å, –ª—é–¥–µ–π —É–±–∞–≤–∏–ª–æ—Å—å.','War. More work and fewer people to do it.')
elseif p<=88 then Z(u(s.y,ab+16),'–í–æ–π–Ω—É –ø—Ä–æ—Ä–∞–±–æ—Ç–∞–ª'..l..' –Ω–∞ –∑–∞–≤–æ–¥–µ: –¥–≤–µ–Ω–∞–¥—Ü–∞—Ç—å —á–∞—Å–æ–≤ —É —Å—Ç–∞–Ω–∫–∞.','Spent the war in a factory: twelve hours a day at the machine.');X.gainCraft(g,3,16);g.stress=18
else Z(u(s.y,ab+18),'–û—Ç –ø—Ä–∏–∑—ã–≤–∞ —Å–∫—Ä—ã–ª'..d('—Å—è','–∞—Å—å')..' —É –ª–µ—Å–æ—Ä—É–±–æ–≤. –û–± —ç—Ç–æ–º –Ω–µ —Ä–∞—Å—Å–∫–∞–∑—ã–≤–∞–µ—Ç.','Hid from the draft with lumberjacks. Does not talk about it.');X.gainCraft(g,4,14)end
elseif not bK and a1>17 then Z(s.y,'–í–æ–π–Ω–∞. –î–µ–∂—É—Ä—Å—Ç–≤–∞ –Ω–∞ –∫—Ä—ã—à–∞—Ö, –ø–∏—Å—å–º–∞ –∏ –æ—á–µ—Ä–µ–¥–∏.','War. Night watches on the roofs, letters and queues.')elseif not bK and cJ then Z(u(s.y,ab+14),'–í–æ–π–Ω–∞. –£—Ä–æ–∫–∏ –ø–µ—Ä–µ–Ω–µ—Å–ª–∏ –≤ –ø–æ–¥–≤–∞–ª, –¥–∏–∫—Ç–∞–Ω—Ç—ã –ø–∏—Å–∞–ª–∏ –ø–æ–¥ —Å–∏—Ä–µ–Ω—É.','War. Lessons moved to the cellar, dictation went on under the siren.')
elseif not bK then Z(u(s.y,ab+14),'–í–æ–µ–Ω–Ω—ã–π –∑–∞–≤–æ–¥, –Ω–æ—Ä–º–∞ –≤–∑—Ä–æ—Å–ª–æ–≥–æ –∏ –ø–∞—ë–∫ –ø–æ–¥—Ä–æ—Å—Ç–∫–∞.','A war plant: an adult quota and a teenager\'s ration.');X.gainCraft(g,3,8)end
elseif s.k=='flu'then
local p=z(100)if a1<=15 and bk and p<=26 and not bN then bN=true;Z(u(ab+1,s.y),M(a_[s.nm])..' —É–Ω–µ—Å–ª–∞ —Ä–æ–¥–∏—Ç–µ–ª–µ–π. –î–µ—Ç—Å–∫–∏–π –¥–æ–º, –∫–æ–π–∫–∞ —É –æ–∫–Ω–∞.',M(a_[s.nm])..' took both parents. An orphanage, a bed by the window.')
elseif p<=50 and bk and p>42 then Z(u(ab+1,s.y),M(a_[s.nm])..': –±–æ–ª–µ–ª'..l..' —Ç—è–∂–µ–ª–æ, –ª—ë–≥–∫–∏–µ –æ—Å—Ç–∞–ª–∏—Å—å —Å–ª–∞–±—ã–º–∏.',M(a_[s.nm])..': a hard illness that left weak lungs.');g.traits.lungs=true
elseif p<=75 and a1>17 then Z(u(ab+1,s.y),M(a_[s.nm])..'. –ü–æ–≤—è–∑–∫–∏, –ø—É—Å—Ç—ã–µ —É–ª–∏—Ü—ã, —Ä–∞–±–æ—Ç–∞ —á–µ—Ä–µ–∑ –¥–µ–Ω—å.',M(a_[s.nm])..'. Masks, empty streets, work every other day.')
elseif p<=75 then Z(u(ab+1,s.y),M(a_[s.nm])..'. –ü–æ–ª–≥–æ–¥–∞ –±–µ–∑ —à–∫–æ–ª—ã –∏ –≥–æ—Å—Ç–µ–π.',M(a_[s.nm])..'. Half a year without school or visitors.')elseif a1>=16 then Z(s.y,M(a_[s.nm])..': –ø–æ–º–æ–≥–∞–ª'..l..' –≤ –±–æ–ª—å–Ω–∏—Ü–µ, –Ω–æ—Å–∏–ª'..l..' –≤—ë–¥—Ä–∞ –∏ –ø–∏—Å—å–º–∞.',M(a_[s.nm])..': helped in the hospital, carrying buckets and letters.');X.gainCraft(g,12,10)end
elseif s.k=='slump'then
if a1<=16 and bk and z(100)<=55 then Z(u(ab+1,s.y),'–ö—Ä–∏–∑–∏—Å: –æ—Ç–µ—Ü –ø–æ—Ç–µ—Ä—è–ª –º–µ—Å—Ç–æ, –º–µ–±–µ–ª—å –ø—Ä–æ–¥–∞–ª–∏.','The crisis: father lost his job and the furniture was sold.');g.familyTier=u(1,g.familyTier-1)elseif a1>16 and b3>=1 then b3=b3+1;if b3==2 then Z(s.y,'–û–ø—è—Ç—å –∫—Ä–∏–∑–∏—Å. –°–±–µ—Ä–µ–∂–µ–Ω–∏—è —Å–≥–æ—Ä–µ–ª–∏ –∑–∞ –º–µ—Å—è—Ü, —Ä—É–∫–∏ –æ—Å—Ç–∞–ª–∏—Å—å.','Another crisis. The savings were gone in a month, the hands remained.')end
elseif a1>16 and g.familyTier==3 then b3=1;Z(s.y,'–ö—Ä–∏–∑–∏—Å. –û—Ç–µ—Ü –ø—Ä–æ–¥–∞–ª '..(s.y<1920 and'–≤—Ç–æ—Ä–æ–π —ç–∫–∏–ø–∞–∂'or'–≤—Ç–æ—Ä—É—é –º–∞—à–∏–Ω—É')..' –∏ –Ω–µ–¥–µ–ª—é –Ω–∏ —Å –∫–µ–º –Ω–µ —Ä–∞–∑–≥–æ–≤–∞—Ä–∏–≤–∞–ª.','The crisis. Father sold the second '..(s.y<1920 and'carriage'or'car')..' and spoke to nobody for a week.')
elseif a1>16 then b3=1;Z(s.y,'–ö—Ä–∏–∑–∏—Å. –ë—Ä–∞–ª'..d('—Å—è','–∞—Å—å')..' –∑–∞ –ª—é–±—É—é —Ä–∞–±–æ—Ç—É: —Ä–∞–∑–≥—Ä—É–∑–∫–∞, –≥–∞–∑–µ—Ç—ã, –¥–≤–æ—Ä.','The crisis. Took any work: unloading, newspapers, yards.');X.gainCraft(g,10,8)end
elseif s.k=='hunger'and z(100)<=70 then
if g.familyTier==3 then Z(u(ab+1,s.y),'–ù–µ—É—Ä–æ–∂–∞–π. –ö –æ–±–µ–¥—É –ø–æ–¥–∞–≤–∞–ª–∏ —Å–µ—Ä—ã–π —Ö–ª–µ–± –∏ –¥–µ–ª–∞–ª–∏ –≤–∏–¥, —á—Ç–æ —Ç–∞–∫ –º–æ–¥–Ω–æ.','The crops failed. Grey bread was served at dinner, as if it were the fashion.')
elseif g.familyTier==2 then Z(u(ab+1,s.y),'–ì–æ–ª–æ–¥–Ω—ã–π –≥–æ–¥. –•–ª–µ–± —Ä–µ–∑–∞–ª–∏ –Ω–∏—Ç–∫–æ–π, —á—Ç–æ–±—ã –Ω–µ –±—ã–ª–æ –∫—Ä–æ—à–µ–∫.','A hungry year. Bread was cut with a thread to save the crumbs.')else Z(u(ab+1,s.y),'–ì–æ–ª–æ–¥–Ω—ã–π –≥–æ–¥. –í–∞—Ä–∏–ª–∏ –ª–µ–±–µ–¥—É –∏ –±–µ—Ä–µ–≥–ª–∏ —Å–æ–ª—å.','A hungry year. Goosefoot soup, and salt was precious.')end
if a1<=14 and g.familyTier<3 then g.stats[1]=u(2,g.stats[1]-1);g.stats[2]=C(10,g.stats[2]+1)end
end
end
if ab+16<b.year then el(ab+16)end
if dr and not bK then
bi,bX=b.year-2,b.year-1
Z(b.year-2,'–ü–æ–≥—Ä–∞–Ω–∏—á–Ω–∞—è –≤–æ–π–Ω–∞. –í –≥–∞–∑–µ—Ç–∞—Ö –æ –Ω–µ–π —Ç—Ä–∏ —Å—Ç—Ä–æ–∫–∏, –≤–∞–º —Ö–≤–∞—Ç–∏–ª–æ –Ω–∞ –≤—Å—é –∂–∏–∑–Ω—å.','A border war. Three lines in the papers, enough for a lifetime.');X.gainCraft(g,24,24)
elseif g.age>=20 and not bK and not K.unfit and not bN and g.sex~=2 and z(100)<=45 then Z(ab+19,'–û—Ç—Å–ª—É–∂–∏–ª —Å—Ä–æ—á–Ω—É—é: –∫–∞—Ä–∞—É–ª—ã, –∫–∞—Ä—Ç–æ—à–∫–∞, —Å—Ç—Ä–µ–ª—å–±—ã.','Served his term: guard duty, potatoes, target practice.');X.gainCraft(g,24,10)end
local b0=ab+((g.edu or 1)>=4 and 22 or 19)
if bi and bi<=b0 and bX>=ab+17 then b0=C(b.year-1,u(b0,bX+2))end
if(g.edu or 1)>=4 then Z(b0,'–î–∏–ø–ª–æ–º —É–Ω–∏–≤–µ—Ä—Å–∏—Ç–µ—Ç–∞.','A university degree.')elseif g.edu==3 then Z(b0,'–û–∫–æ–Ω—á–∏–ª'..l..' –∫–æ–ª–ª–µ–¥–∂.','Finished college.')end
if bN then
g.noKin,g.familyTier=true,1
g.edu=C(g.edu or 1,2)g.stats[2]=C(10,g.stats[2]+1)if z(100)<=45 then Z(ab+15,'–£–ª–∏—á–Ω–∞—è –∫–æ–º–ø–∞–Ω–∏—è: –Ω–∞—É—á–∏–ª–∏ –æ—Ç–∫—Ä—ã–≤–∞—Ç—å —á—É–∂–∏–µ –∑–∞–º–∫–∏ –∏ –¥–µ—Ä–∂–∞—Ç—å —è–∑—ã–∫ –∑–∞ –∑—É–±–∞–º–∏.','A street gang taught how to open locks and keep quiet.');X.gainCraft(g,24,6);X.gainCraft(g,3,6)end
g.cash=12+z(14)if g.housing=='relatives'then g.housing,g.homeCid='none',0 end
elseif bk and g.familyTier==1 and g.cash>24 then g.cash=14+z(10)end
local e=g.edu>=3 and b0+1 or ab+16
local aP,cE={},b.year-(K.stop or 0)for Q,p in ipairs(K.jobs or{})do aP[#aP+1]=p end
if not K.jobs then for Q,p in ipairs(ce)do if not(g.familyTier==3 and dF[p[1]])and(g.edu or 1)>=p[3]and(p[4]or 0)<=b.year-4 and not(p[5]==1 and g.sex==2 and ab<1935)then aP[#aP+1]=p end end end
if g.edu>=3 and not K.jobs then for d4=#aP,1,-1 do if aP[d4][3]<2 and z(3)~=1 then table.remove(aP,d4)end end end
local ch=e
while e<cE-1 and#aP>0 and#ac<15 do
if bi and e>=bi and e<=bX then e=bX+1;if e>=cE-1 then break end end
local b1=K.jobs and 1 or z(#aP);for Q=1,6 do if not K.jobs and(aP[b1][4]or 0)>e then b1=b1%#aP+1 end end
local p=table.remove(aP,b1);if not K.jobs and(p[4]or 0)>e then break end
local n=C(cE-e,(e==ch and 1 or 2)+z(g.edu>=3 and 11 or 8))if K.jobs and#aP==0 then n=cE-e end
local dU=bi and e<bi and e+n>bi
if dU then n=bi-e;if K.jobs and#aP==0 then aP[1]=p end end
local au=_(O(n*4+z(7)-u(0,b.year-e-n)*0.5),4,62)X.gainCraft(g,p[1],au)
local aK=not K.jobs and not dU and e+n<b.year-1
local bP=aK and({{'Ï+UCsÂŸ.'},{'–•o OjZ[.'},{'–ù–∞–¥–æ–µ–ª–æ, —É—à'..d('—ë–ª','–ª–∞')..'.','Grew tired of it and left.'},{'˜.'},dF[p[1]]and{'–òD≈U OM@Er.'}or{'ıK=N +EA’ y.'}})[z(5)]or nil
local cr=n==1 and h('')or b.years(n)if K.jobs and p[4]then ac[#ac+1]={e,aW(p[2])..', '..cr..'.'}else Z(e,'–†–∞–±–æ—Ç–∞–ª'..l..' '..aW(p[2])..', '..cr..'.'..(bP and' '..M(bP)or''),'Worked '..tostring(p[2][2])..', '..cr..'.'..(bP and' '..tostring(bP[2])or''))end
g.lastCraft=not aK and p[1]or g.lastCraft
e=e+n+(z(3)==1 and 1 or 0)end
g.weeksExp=u(g.weeksExp or 0,C(10,u(0,g.age-18)))if K.last then ac[#ac+1]={u(ab+17,b.year-K.last[1]),aW(K.last[2])}end
if g.startCid~=g.home and bm~='refugee'and bm~='exile'then Z(b.year,'–ü–µ—Ä–µ–µ–∑–¥ –≤ –≥. '..v.title(v.Cities()[k])..'.','Moved to '..v.title(v.Cities()[k])..'.')end
local c0={};for S,s in ipairs(ac)do c0[s]=S end
table.sort(ac,function(o,r)if o[1]==r[1]then return c0[o]<c0[r]end;return o[1]<r[1]end)for S=2,#ac do if ac[S][1]==ab and ac[S][2]:find(h('–†'),1,true)then table.insert(ac,1,table.remove(ac,S))end end
J.add(h('¯JEi·«S]h&f')..v.title(v.Cities()[k])..'.',true)end
function J.hero(g)local x=g and g.vet;return x and x.w==1 and(x.m==1 and 14 or 8)or 0 end
function J.vetText(g)local x=g and g.vet
if not x then return nil end
return x.w==1 and(x.m==1 and h('–ìHPœF+J')or h('ıNL◊FK+MS'))or h('ıNL◊*HO]Pœ')end
function J.add(cN,c3)J.life[#J.life+1]={F(),b.year,cN,c3 and 1 or nil}
if#J.life>60 then for S=2,#J.life do if not J.life[S][4]then table.remove(J.life,S);return end end;table.remove(J.life,2)end
b.dirty=true
end
function J.standing(...)return(i.F[5002]or i.cold(5002,function()return h,J,cW,b,v end))(...)end
local function f4()local g=b.person
local c9,au=0,0
for Q,m in ipairs(b.Biz and b.Biz.firms or{})do if not m.illegal then c9=c9+1;au=u(au,not b.Biz.retail(m)and(m.level or 1)or 0)end end
local bG=b.Family
local d9=0
for c,x in pairs(g.crafts or{})do if x>=75 then d9=c end end
return{m=b.Politics and b.Politics.mayorCid or 0,f=c9,l=au,h=#aG.allProps(),e=g.edu or 1,j=(b.EduLaw and(b.EduLaw.prisonDays or 0)>0)and 1 or 0,s=bG and bG.p and bG.p.st or 0,k=bG and#bG.kids or 0,n=bG and#bG.kin or 0,r=g.cash>=2000 and 1 or 0,w=d9,v=b.Jobs and b.Jobs.current and b.Jobs.current.tier>=3 and 1 or 0,u=b.Under and b.Under.rank or 0}
end
local function ge(g)local y,t=f4(),J.seen
local ca=b.Family
if t.m then
if y.m~=t.m then
if y.m>0 then J.add(h('–ò'..cB(g,'','–∞')..' —ç . ')..v.title(v.Cities()[y.m])..'.',true);P.push('fate_mayor',{c=y.m})else J.add(h('–ëÊC…—ç›G')..v.title(v.Cities()[t.m])..'.',true)end
end
if y.f>t.f and not t.f1 then y.f1=1;J.add(h('˜ÿ¡@SfDJ')..(b.ru and cB(g,'','–∞')or'')..h('*+z&QSt.'),true);P.push('fate_firm',{c=v.S(b.hero)})elseif y.f>t.f then J.add(h('–ïˇ¡ ~‹SFŒf')..y.f..'.')end
if y.f==0 and t.f>0 then J.add(h('¿”+CSEsÂ.'),true)end
if y.l>=3 and(t.l or 0)<3 and not t.l3 then y.l3=1;J.add(h('Ï~PH@E¡ ˘V.'),true);P.push('fate_plant',{c=v.S(b.hero)})end
if y.h>t.h then J.add(y.h==1 and h('˛UEÿ¡ Z¡.')or h('¯+·ADJEÊf')..y.h..'.',y.h==1)end
if y.e>t.e then J.add(y.e==4 and h('¿XU@^ﬁ&ÒMN.')or y.e==3 and h('˙uUﬂX+.')or h('¿XU ÊœhQ√Q.'),true)end
if y.j>t.j then J.add(h('¿zVjqˆf')..(b.Prison.kind=='death'and h('L= Ó')or b.Code.span(b.EduLaw.prisonDays))..'.',true)elseif y.j<t.j then J.freed=F();J.add(h('˜VB∆y~Û'),true);if not b.Prison or b.Prison.terms<=1 or b.Prison.terms%4==0 then P.push('fate_free',{c=v.S(b.hero)})end end
if y.s>t.s and ca.p then J.add(y.s==3 and h('˜: ')..ca.p.n..'.'or y.s==2 and h('–ñ¡C√f')..ca.p.n..'.'or h('–†: ')..ca.p.n..'.',y.s==3)elseif y.s<t.s then J.add(h('€WVB~oÙSVP@^Û'),true)end
if y.k>t.k then J.add(h('–†~Z[ ¡]f')..ca.kids[y.k].n..'.',true)end
if y.n<t.n then J.add(h('¯CDJEŸ⁄ESVT.'),true)end
if y.r>t.r and not t.r1 then y.r1=1;J.add(h('¿LƒC$2000Î≈T.'),true);P.push('fate_rich',{c=v.S(b.hero)})end
if y.w>0 and t.w==0 then J.add(h('–úDLWÿŒESf')..X.craftName(y.w)..'.',true)end
if y.v>t.v and not t.v1 then y.v1=1;J.add(h('€T@X]Df')..(b.Jobs.current.posTitle or'')..'.',true)end
if y.u>t.u then J.add(h('¿VUC“Uf')..b.Under.rankTitle()..'.',true)end
end
for Q,f in ipairs({'f1','l3','r1','v1'})do y[f]=y[f]or t[f]end
J.seen=y
end
P.later('fate_mayor fate_firm fate_plant fate_free fate_rich draft',106,function()return J,P,b end)function J.serve(...)return(i.F[5003]or i.cold(5003,function()return X,h,J,b,v,_,D,u end))(...)end
function J.warStart(a3)local c=a3.co
local n=#v.Countries()a3.foe=n>1 and(c+D(n-1)-1)%n+1 or nil
a3.y0=b.year
end
function J.warEnd(a3)local cP=D(100)<=55+(a3.tilt or 0)local s={k='war',y=a3.y0 or b.year,e=b.year,a=a3.co,b=a3.foe,w=(cP or not a3.foe)and a3.co or a3.foe,why=1+(a3.y0 or 0)%#c_}
J.own[#J.own+1]=s
local g=b.person
if g and g.vet and g.vet.live then
g.vet.live=nil;g.vet.w=cP and 1 or 0
J.add(cP and h('ı∆ƒO=:P›eCdPDˆ T›H.')or h('ı∆‰O=G˙RhDOˆ[RCVjM.'),true)
if cP and v.S(b.hero)then b.Politics.addFame(v.S(b.hero),g.vet.m==1 and 25 or 14)end
end
b.log(h('–ú'),J.eventText(s)..'.')end
local function ft()local g=b.person
b.header(h('˜'),J.standing())b.tabs({h('–ú '),h('˝ '),h('–òDjÈO')})
local ax={}if b.filter==1 then for S=#J.life,1,-1 do local s=J.life[S];ax[#ax+1]={s[2],s[3],s[4]}end
elseif b.filter==2 then for Q,s in ipairs(J.before)do ax[#ax+1]={s[1],s[2]}end
else
for Q,fK in ipairs({J.world(),J.own})do for Q,s in ipairs(fK)do ax[#ax+1]={f5(s),J.eventText(s)..'.',a2(s,v.C(b.hero))and s.k~='slump'and s.k~='flu'and 1 or nil}end end
table.sort(ax,function(o,r)return tostring(o[1])>tostring(r[1])end)end
if#ax==0 then b.wrap(b.filter==2 and h('˙ —ç^›HCDÂCA…OZp.')or h('¿ .'),216,444,26)end
local dh=F()==0 and cW.pending
local o,r=b.pager(dh and 640 or 716,#ax,dh and 6 or 7)if dh then b.btn(8,700,464,64,h('˝J:*Lƒ@U'),b.go('story'))end
for f=o,r do
local e,s=208+(f-o)*71,ax[f]local aF=#tostring(s[1])>4
b.bold(16,e+2,tostring(s[1]),aF and 96 or 56,aF and 17 or 20)b.ink(aF and 116 or 78,e+2,s[3]and 6 or 2,60)local a=aF and 130 or 94
b.wrapAt(s[2],a,e,470-a,21,3)end
b.bottom(b.go('hero'))end
local function a8()J.own,J.before,J.life,J.seen,J.ruin,J.freed={},{},{},{},nil,nil end
i.reg('past',{reset=a8,city_mod=fY,day_step=function(g)if g.alive then ge(g)end end,extra=function()return{w=J.own,b=J.before,l=J.life,s=J.seen,r=J.ruin,f=J.freed,v=b.person and b.person.vet}end,setExtra=function(a)a8()
J.own,J.before,J.life,J.seen,J.ruin,J.freed=a.w or{},a.b or{},a.l or{},a.s or{},a.r,a.f
if b.person then b.person.vet=a.v end
if J.ruin and#v.Cities()>0 then ak.refresh()end
end,screens={life=ft},})
end
do
local b=i.V
local G,C,u,O,_=i.math.fl,i.math.min,i.math.max,i.math.round,i.math.clamp
local h=b.L
local v,bV,X,P,aN=b.World,b.Know,b.Hero,b.Scene,b.EduLaw
local D=P.dice
local function M(x)return h(x[1],x[2])end
local H={act='quiet',resp=15,guard=50,dig=0,total=0,served=0,terms=0,asked=-99,next=0}b.Prison=H
local function F()return b.elapsed or 0 end
function b.jailed()return(aN.prisonDays or 0)>0 end
local eE={{'quiet',{'˜ '},{'Lƒ -4P@UFO∆VÊ='}},
{'work',{'–†Y» ˘'},{'$1  ,  +,  '}},{'books',{'–ë'},{'OEA=ÌOD‘FLƒ -3P@U'}},
{'gym',{'˝jqz'},{'ZBAUCO[Fe'}},{'gang',{'˝LQ[ÕQœ'},{' +,  -,  '}},
{'dig',{'–ìYV÷KŒ'},{' ¡,   :  +10%'}},}P.ext.resp=function(Q,x)H.resp=_(H.resp+x,0,100);return h('–£ ')..(x>0 and'+'or'')..x..'.'end
P.ext.guard=function(Q,x)H.guard=_(H.guard+x,0,100);return h('˙ ')..(x>0 and'+'or'')..x..'.'end
P.ext.days=function(Q,x)if not b.jailed()then return end;aN.prisonDays=u(1,aN.prisonDays+x);return(x>0 and h('˜ +')or h('˜ '))..x..h(' .')end
local function fB(g,o,ci,c1)local bM=D(100)<=30+g.stats[1]*4+X.craftLevel(g,24)/2
return P.fx(g,bM and ci or c1,o)..(bM and h(' €ﬁDŸ.')or h(' €EÊ].'))end
P.later('jail_first:jail jail_bread:jail jail_letter:jail jail_shiv:jail jail_chess:jail jail_card:jail jail_riot:jail jail_teach:jail jail_deal:jail jail_back:jail jail_rat:jail jail_tooth:jail jail_choir:jail jail_wall:jail jail_cook:jail jail_tailor:jail jail_snow:jail jail_judge:jail jail_boots:jail jail_doctor:jail jail_paint:jail jail_bird:jail',107,function()return h,H,P,b,D,fB,C end)local cY={'jail_bread','jail_letter','jail_shiv','jail_chess','jail_card','jail_riot','jail_teach','jail_deal','jail_rat','jail_tooth','jail_choir','jail_wall','jail_cook','jail_tailor','jail_snow','jail_judge','jail_boots','jail_doctor','jail_paint','jail_bird'}
function H.has(k)local q=v.Cities()[k]return q and not q.ghost and(v.Countries()[q.country].cap==k or q.class>=3 and b.roll(k,611,3)==1)or false
end
function H.town(k)if not k or H.has(k)then return k end
local a,e=v.xy(v.cityHex(k));local aV,c2
for f,q in ipairs(v.Cities())do if q.country==v.Cities()[k].country and H.has(f)then local o,r=v.xy(v.cityHex(f));local N=(o-a)^2+(r-e)^2;if not c2 or N<c2 then aV,c2=f,N end end end
return aV or k
end
function H.enter(...)return(i.F[5004]or i.cold(5004,function()return bV,h,H,P,b,v,D,G,u,C,F end))(...)end
function H.parole(...)return(i.F[5005]or i.cold(5005,function()return i,aN,X,h,H,b,_,D,G,F end))(...)end
function H.late(n)return u(n,G(C(H.total,9000)/10))end
function H.escape()return i.tx(function()H.e=b.Escape.new();b.screen='escape';return true end)end
function H.escaped(...)return(i.F[5006]or i.cold(5006,function()return i,aN,h,H,b,v,G,u,C end))(...)end
local function bd(g)if not b.jailed()then
if H.from and H.total>0 then local n=8;g.cash=g.cash+n;b.err=h('€Wy~œG€P›eC')..v.title(v.city(b.hero))..h('F∆e@^PÚ$8.');b.log(h('–¢ˆ'),b.err);H.from=nil end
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
local bH=H.late(20);aN.prisonDays=aN.prisonDays+bH;H.total=H.total+bH;H.dig,H.guard,H.act=0,u(0,H.guard-25),'quiet'
b.log(h('–¢ˆ'),h('–õ . ˜ +')..b.Code.span(bH)..'.')end
end
if H.resp<12 and D(12)==1 then g.health=u(8,g.health-6);b4(6);b.log(h('–¢ˆ'),h('¯ˆ YyÚ~EAKÀ.'))end
if F()>=H.next and aN.prisonDays>2 and not P.q[1]then
H.told=H.told or{}local aK={};for S,p in ipairs(cY)do if not H.told[S]then aK[#aK+1]=S end end
if#aK==0 then H.told={};for S=1,#cY do aK[S]=S end end
local S=aK[D(#aK)];local f=cY[S]
if P.push(f,{})then H.told[S]=1;H.last=f;H.next=F()+7+D(6)+G(C(H.total,9000)/60)end
end
end
local function bz(...)return(i.F[5007]or i.cold(5007,function()return eE,i,aN,h,H,M,b,v,C end))(...)end
local function a8()H.from,H.e=nil,nil;H.act,H.resp,H.guard,H.dig,H.total,H.served,H.terms,H.asked,H.next,H.last='quiet',15,50,0,0,0,0,-99,0,nil end
i.reg('prison',{reset=a8,day_step=bd,extra=function()return{a=H.act,r=H.resp,g=H.guard,d=H.dig,t=H.total,s=H.served,n=H.terms,k=H.asked,x=H.next,l=H.last,f=H.from,e=H.e}end,setExtra=function(a)a8();H.from,H.e=a.f,a.e;H.act,H.resp,H.guard,H.dig,H.total,H.served,H.terms,H.asked,H.next,H.last=a.a or'quiet',a.r or 15,a.g or 50,a.d or 0,a.t or 0,a.s or 0,a.n or 0,a.k or-99,a.x or 0,a.l end,
screens={prison=bz},})
end
do
local b=i.V
local G,C,u,O,_=i.math.fl,i.math.min,i.math.max,i.math.round,i.math.clamp
local h,ah=b.L,b.roll
local v,ak,bV,X,P,Y=b.World,b.Civic,b.Know,b.Hero,b.Scene,b.Politics
local D=P.dice
local function M(x)return h(x[1],x[2])end
local function F()return b.elapsed or 0 end
local E={budget={},camp=nil,susp=0,took=0,terms=0,next=0,meet=-99,grant=-99,debt=0,away=0}b.Mayor=E
local cd={{'care',{'–ë˘'},0.24,{3,22},3,'care'},{'edu',{'–®  '},0.20,{1,2},2,nil},
{'safe',{'¿X˘FKœ'},0.18,{4,11},2,'safe'},{'clean',{'ı~BAjT'},0.16,{16,17,18},2,'clean'},{'road',{'˝'},0.10,nil,1,'road'},{'social',{'¿”yqzˆ'},0.12,{23},3,nil},
}E.LINES=cd
function E.level(k,ae)local r=E.budget[k];return r and r[ae]or 100 end
local function c8(q,ay)if not ay[4]or ay[1]=='social'then return true end
for Q,f in ipairs(ay[4])do local d=q.services[f];if d and d.count>0 then return true end end
return false
end
function E.cost(k,ay,au)local q=v.Cities()[k]if not c8(q,ay)then return 0 end
local as,n=0,0
for Q,f in ipairs(ay[4]or{})do if q.services[f]then n=n+1;as=as+b.Works.loss(k,f)end end
return O(Y.base(k)*0.92*ay[3]*(au or E.level(k,ay[1]))/100*(n>0 and 1-0.8*as/n or 1))
end
function E.spending(k)local n=0;for Q,ay in ipairs(cd)do n=n+E.cost(k,ay)end;return n+(E.debt>0 and Y.mayorCid==k and E.debtWk or 0)end
function E.change(k,ae,N)if Y.mayorCid~=k then return false end
local b7=E.level(k,ae)local au=_(b7+N,0,150)
if au==b7 then return false end
return i.tx(function()E.budget[k]=E.budget[k]or{}E.budget[k][ae]=au~=100 and au or nil
if N<0 then Y.changeApproval(k,-2)end
ak.refresh();b.Town.touch()if au==0 then b.log(h('–ú—ç'),h('–§=H &C·◊VUf')..ae..'.')end
return true
end)end
function E.mood(k)local n,q=0,v.Cities()[k]for Q,ay in ipairs(cd)do
if c8(q,ay)then n=n+ay[5]*(E.level(k,ay[1])-100)/100
elseif ay[1]=='care'or ay[1]=='edu'then n=n-0.5 end
end
return n+b.Works.mood(k)end
local function c5(q,N)
local r=E.budget[q.id or 0]if not r or q.ghost then return end
for Q,ay in ipairs(cd)do
local au=r[ay[1]]if au then
local m=ay[6]if m then N[m]=_((N[m]or 5)+O((au-100)/25*(m=='care'and 0.9 or 0.7)),0,10)end
if au<50 and ay[4]then for Q,f in ipairs(ay[4])do local d=q.services[f];if d then ak.setOpen(q,f,au==0 and 0 or math.ceil(d.open/2))end end end
end
end
end
function E.deposit(k)return 50+(v.Cities()[k].class or 1)*35 end
function E.checks(...)return(i.F[5008]or i.cold(5008,function()return h,E,Y,b,F end))(...)end
function E.nominate(...)return(i.F[5009]or i.cold(5009,function()return i,ak,h,E,Y,b,v,F end))(...)end
P.ext.appr=function(Q,x)local c=Y.mayorCid;if c>0 then Y.changeApproval(c,x);return h('˙ ')..(x>0 and'+'or'')..x..'%.'end end
P.ext.treas=function(Q,x)local c=Y.mayorCid;if c>0 then Y.ensureCityGov(c);x=Y.big(c,x);Y.treasury[c]=Y.treasury[c]+x;return h('˛ ')..(x>0 and'+'or'')..b.dollars(x)..'.'end end
P.ext.kick=function(g,x)local n=Y.big(u(1,Y.mayorCid),x);g.cash=g.cash+n;E.took=E.took+n;return h('ı ')..b.dollars(n)..'.'end
P.ext.susp=function(Q,x)E.susp=_(E.susp+x,0,100);return x>0 and h('˙ —ç^È⁄‘ﬁQ.')or nil end
P.ext.votes=function(Q,x)if E.camp then E.camp.pts=E.camp.pts+x;return h('–ì ')..(x>0 and'+'or'')..x..'.'end end
P.later('debate m_bribe m_nurse m_smoke m_dogs m_press m_evict m_party',108,function()return h,E,P,b,D end)local cv={'m_bribe','m_nurse','m_smoke','m_dogs','m_press','m_evict','m_party'}function E.fall(eb)E.camp=nil
if Y.mayorCid<=0 then return end
Y.mayorCid=0;Y.lastRunDay=F()b.person.jobTitle=nil
Y.lastActionMsg=eb
E.susp,E.took,E.terms,E.debt,E.debtWk=0,0,0,0,nil
b.log(h('˙'),eb)end
function E.onCase(dV,fn)if E.camp then
E.camp=nil
b.log(h('ı'),h('ıdWAPe -BXV]ES.'))end
local k=Y.mayorCid
if k<=0 then return end
Y.changeApproval(k,-25)b.log(h('˜'),h('–ìN:Î—çBsSASF')..b.lower(dV)..h('G˙yUC-25%.'))if fn>=21 or Y.approval[k]<35 then E.fall(h('˜VNWPdW@X]DAEËf')..b.lower(dV)..'.')end
end
function E.reelect(g,k)local Q,Q,fe=Y.ensureCityGov(k)local as=_(O(fe*0.82+8-E.susp/4)+D(9)-5,5,92)E.terms=E.terms+1
if E.terms>=3 then E.fall(h('–¢AHÌKs:*EsuÕÊCSG–ìeÕ‡~MPd.'));return end
if as>=51 then
Y.termWeeksLeft=52
b.log(h('ı'),h('ıd*LJf')..as..'%.')if b.Past then b.Past.add(h('¿LO&C—çHf')..as..'%.')end
else E.fall(h('˜H ÍuUFƒj*HOœf')..as..'%.')end
end
local function bd(g,aa)local c=E.camp
if not c then return end
if F()>=c.deb and not c.done and v.S(b.hero)==c.cid then c.done=1;P.push('debate',{c=c.cid})end
if F()>=c.day then
E.camp=nil
Y.campPts=c.pts
if v.S(b.hero)~=c.cid then Y.lastActionMsg=h('ıdRCE›eC@UIƒe:PdRCJ.');b.log(h('ı'),Y.lastActionMsg)
else Y.runForMayor(c.cid,true)end
Y.campPts=nil
if aa then aa.stopReason=Y.lastActionMsg end
end
end
function E.week(...)return(i.F[5010]or i.cold(5010,function()return h,E,cv,Y,P,b,v,D,G,u,C,F end))(...)end
local function fu(...)return(i.F[5011]or i.cold(5011,function()return i,X,h,cd,E,Y,M,b,v,D,c8,G,u,C,F end))(...)end
local function a8()E.budget,E.camp,E.susp,E.took,E.terms,E.next,E.meet,E.grant,E.debt,E.away,E.last,E.debtWk={},nil,0,0,0,0,-99,-99,0,0,nil,nil end
i.reg('mayor',{reset=a8,day_step=bd,city_mod=c5,extra=function()return{b=E.budget,c=E.camp,s=E.susp,t=E.took,n=E.terms,x=E.next,m=E.meet,g=E.grant,d=E.debt,a=E.away,l=E.last,p=E.debtWk}end,setExtra=function(a)a8()E.budget,E.camp,E.susp,E.took,E.terms,E.next,E.meet,E.grant,E.debt,E.away,E.last=a.b or{},a.c,a.s or 0,a.t or 0,a.n or 0,a.x or 0,a.m or-99,a.g or-99,a.d or 0,a.a or 0,a.l
E.debtWk=a.p
if next(E.budget)and#v.Cities()>0 then ak.refresh()end
end,deal_cards=function(at)if E.camp then at[#at+1]={h('€jÈ—çBL’ ')..u(0,E.camp.day-F())..h('@G¬∑ Bd ')..Y.pollSupport(E.camp.cid)..'%',b.go('politics')}end
end,screens={mayor_office=fu},})
end
do
local b=i.V
local G,C,u,O,_=i.math.fl,i.math.min,i.math.max,i.math.round,i.math.clamp
local h,ah=b.L,b.roll
local v,ak,aG,ad,aU,Y,E,aj,P=b.World,b.Civic,b.Items,b.Town,b.Works,b.Politics,b.Mayor,b.Biz,b.Scene
local function M(x)return h(x[1],x[2])end
local function F()return b.elapsed or 0 end
local D=P.dice
local j={}b.Power=j
local function a8()j.st,j.dirt,j.honor,j.next,j.know,j.fell,j.no,j.app,j.perm,j.deny,j.trail,j.deal,j.pick,j.ch,j.sack,j.roof='mid',0,0,20,{},{},{},nil,{},{},{},nil,nil,{},{},{}end
a8()function j.epoch(k)return k and j.fell[k]or 0 end
function j.law(k)return ah(v.Cities()[k].country or 1,971,10)end
function j.takes(k)local q=v.Cities()[k]if not q or q.ghost or Y.mayorCid==k then return false end
local cl,aY=j.law(k),q.d and q.d.safe or 5
if cl>=8 or aY>=9 then return false end
return ah(k*61+j.epoch(k),972,60)+(8-cl)*5+(8-aY)*3>=44
end
local eM={{''},{' '},{''}}function j.lawWord(k)local n=j.law(k);return M(eM[n<=3 and 1 or n<=7 and 2 or 3])end
local function ek(k,c3)local n=5+j.law(k)*3+(v.Cities()[k].d.safe or 5);return _(c3 and G(n/2)or n,3,45)end
j.risk=ek
local function fV(k,S)local bL=aU.razeMan(ad.plan(k)[S])return O((v.Cities()[k].class or 1)*18+bL*2*aU.wage(k)*0.35+aU.anger(k,S)*7)
end
function j.price(k,p)local q=v.Cities()[k]local c=q.class or 1
local n=p.k=='chief'and 30+c*25 or p.k=='roof'and 40+c*40 or p.k=='plot'and fV(k,p.i)or p.k=='case'and O(b.EduLaw.legalCase.fine*0.8+C(b.EduLaw.legalCase.prisonDays,9000)*6+40)
or(30+(q.class or 1)*30)*(p.f==4 and 2 or 1)+u(0,60-j.chance(k,p.f,p.b,p.d))*2
return u(20,O(n/5)*5)end
function j.take(...)return(i.F[5012]or i.cold(5012,function()return ak,ad,aU end))(...)end
function j.forSale(t)return t.t=='obj'and ak.private(t.k)end
function j.unseat(k)j.fell[k]=(j.fell[k]or 0)+1;j.no[k]=nil;if j.app and j.app.c==k then j.app=nil end end
function j.canAsk(k,S)local t=ad.plan(k)[S]
if Y.mayorCid==k then return false end
return t.t=='obj'and not(t.k>=5 and t.k<=8 or t.k==14)or t.t=='park'or t.t=='church'or t.t=='own'and t.o.k=='m'and not t.o.w
end
function j.buyPrice(k,S)local t=ad.plan(k)[S]local q=v.Cities()[k]local be=ad.land(k,S)*1.3
local d,fm=ad.grade(k,t.k,t.u)local ff=(t.k==13 and aj.FORMATS[5][4]or t.k==21 and 160000 or aj.FORMATS[2][4])*(fm and 0.6 or 0.6+d*0.05)return O((be+ff)/5)*5
end
function j.buy(k,S)local t,g=ad.plan(k)[S],b.person
if not j.forSale(t)then return false,h('–≠wË&C…‰Ë¡[.')end
local n=j.buyPrice(k,S)if g.cash<n then return false,h('¯  ')..b.dollars(n-g.cash)..'.'end
return i.tx(function()g.cash=g.cash-n
b.log(h('–ó'),h('€ÀUE√CﬁD^f')..ak.placeName(t.k)..', '..b.dollars(n)..'.')
return j.take(k,S,n)end)end
function j.shut(...)return(i.F[5013]or i.cold(5013,function()return i,aj,ad,b,v,aU,u,O end))(...)end
local function dc(n)return n<=50 and 1 or n<=80 and 1.8 or 4 end
function j.chiefEra(k)return G((b.year+ah(k,975,4))/4)*100+j.epoch(k)*10+(j.sack[k]or 0)%10 end
function j.chief(k)return ak.mayor({originId=k*23+j.chiefEra(k)%9973})end
function j.chiefTakes(k)local q=v.Cities()[k]if not q or q.ghost then return false end
local cl,aY=j.law(k),q.d and q.d.safe or 5
if cl>=9 or aY>=10 then return false end
return ah(k*67+j.chiefEra(k),976,60)+(8-cl)*4+(8-aY)*3>=36
end
function j.knownChief(k)local c=j.ch[k];if c and c.e==j.chiefEra(k)and c.k then return c.k==1 end end
function j.chiefFee(k)return O((4+(v.Cities()[k].class or 1)*4)*dc(ah(k*71+j.chiefEra(k),977,100)))end
function j.paid(k)return b.Street and b.Street.get().cop[k]and true or false end
function j.roofed(k)local z=j.roof[k];if z and z.e==j.epoch(k)and z.t>F()then return z.t-F()end end
local function bu(p)return p.k=='chief'end
local function ev(k,p)if bu(p)then return j.chiefTakes(k)end;return j.takes(k)end
local function cD(k,p)if bu(p)then return j.knownChief(k)end;return j.known(k)end
local function d6(k,p,x)
if bu(p)then j.ch[k]={e=j.chiefEra(k),k=x,no=j.ch[k]and j.ch[k].no}else j.know[k]={j.epoch(k),x}end
end
local function ep(k,p)if bu(p)then return j.chief(k)end;return ak.mayor(v.Cities()[k])end
local function fo(k,p)if bu(p)then local c=j.ch[k];return c and c.e==j.chiefEra(k)and c.no or-999 end;return j.no[k]or-999 end
local function f1(k,p)if bu(p)then local c=j.ch[k]or{};j.ch[k]={e=j.chiefEra(k),k=c.e==j.chiefEra(k)and c.k or nil,no=F()}else j.no[k]=F()end
end
function j.need(k,p)local d=bu(p)and dc(ah(k*71+j.chiefEra(k),977,100))or dc(ah(k*59+j.epoch(k),974,100))
return u(20,O(j.price(k,p)*d/5)*5)end
local function fD(k,p,n)return _(O(ek(k)*j.need(k,p)/u(1,n)),3,45)end
function j.offer(...)return(i.F[5014]or i.cold(5014,function()return i,h,j,Y,b,v,D,fo,fD,bu,d6,u,C,F,O,ep,f1,ev end))(...)end
function j.ask(k,p)local g=b.person
if g.cash<5 then return false,h('¯‹$5ÎˇUÛ')end
if not b.Week.spend(120)then return false,b.err end
return i.tx(function()g.cash=g.cash-5
d6(k,p or{},ev(k,p or{})and 1 or 0)
return true
end)end
function j.known(k)local f=j.know[k];if f and f[1]==j.epoch(k)then return f[2]==1 end end
function j.go(p)j.deal=p;j.msg=nil;b.screen='bribe'end
local function fp(...)return(i.F[5015]or i.cold(5015,function()return i,h,j,Y,ad,b,v,_,bu,cD,u,ep end))(...)end
local e0={3,1,1,1,2}function j.key(k,m,r)return k..':'..m..':'..r end
function j.needs(m)return m==3 or m==4 or m==5 end
function j.title(m,r)return b.lower(h(aj.FORMATS[m][2],aj.FORMATS[m][3]))..', '..b.lower(aj.branchName(r))end
function j.granted(k,m,r)local a=j.perm[j.key(k,m,r)];return a and a.t>F()and a or nil end
function j.chance(...)return(i.F[5016]or i.cold(5016,function()return Y,e0,ad,b,v,_,u,C,O end))(...)end
function j.fee(k)return 8+(v.Cities()[k].class or 1)*8 end
function j.filterCost(m)return O(aj.FORMATS[m][4]*0.22)end
function j.file(...)return(i.F[5017]or i.cold(5017,function()return i,h,j,b,D,F end))(...)end
function j.answer(...)return(i.F[5018]or i.cold(5018,function()return h,j,b,D,F end))(...)end
function j.sign(k,m,r,N)
local c=j.chance(k,m,r,N)return i.tx(function()j.perm[j.key(k,m,r)]={t=F()+180,d=N}local n=4+G(u(0,70-c)/6)Y.changeApproval(k,-n);E.susp=C(100,E.susp+12)b.err=h('¿~p]G–ìe —çwiNZf~yUC-')..n..'%.'
return true
end)end
function j.settle(m,a)local q=v.Cities()[m.cid]local N=_(a and a.d or 1,1,ad.districts(q))local fU=ad.plan(m.cid)local y=ah(m.cid*7+m.id,973,36)for Q,gd in ipairs({'free','field','wood','ruin','house'})do
for B=0,35 do
local S=(N-1)*36+(y+B-1)%36+1
if fU[S].t==gd then ad.own[m.cid]=ad.own[m.cid]or{};ad.own[m.cid][S]={k='firm',f=m.id};ad.touch();return S end
end
end
end
function j.open(...)return(i.F[5019]or i.cold(5019,function()return aj,h,j,b end))(...)end
local function fw(...)return(i.F[5020]or i.cold(5020,function()return i,aj,h,j,Y,ad,b,v,_,G,u,C,F end))(...)end
function j.clerk()local B=b.Jobs and b.Jobs.current;return B and B.craftId==16 and B or nil end
function j.office()return Y.mayorCid>0 and'mayor'or j.clerk()and'clerk'or nil end
function j.dirty()return j.st=='take'end
local function dQ(x)if Y.mayorCid>0 then E.susp=_(E.susp+x,0,100)else j.dirt=_(j.dirt+x,0,100)end end
P.ext.dirt=function(Q,x)dQ(x);return x>0 and h('˙ —ç^È⁄‘ﬁQ.')or nil end
P.ext.honor=function(Q,x)j.honor=j.honor+x end
P.ext.pay=function(Q,x)local B=j.clerk();if B then B.weeklyPay=O(B.weeklyPay*(1+x/100));return h('–ñ +')..x..'%.'end end
P.later('g_permit g_land g_nephew g_folder g_black g_pie',109,function()return h,j,Y,P,b,v,dQ,D end)local cv={'g_permit','g_land','g_nephew','g_folder'}function j.ousted(k)j.fell[k]=j.epoch(k)+1
b.log(h('˜'),h('–ú—çBAB«f')..v.title(v.Cities()[k])..h('G¯Vh—çf')..ak.mayor(v.Cities()[k])..'.')
end
local dM={{'honest',{'–ß'},{'¯AjVFAuÒVG–†P“A[˘BzÌA√]DF—ç≈ OD¡ ~yUFDÂC+ s ˆ[.'}},
{'mid',{'˛rM['},{'˜iA…‰MF‹NCThO*E√.'}},{'take',{'–ë'},{'˛ˆR+SˆRÃ‘@UF‹OD¡ p FBAÊUG–ú—çÈÁN Y«IAD]CË&Û'}},
}function j.income(k)local c,B=v.Cities()[k].class or 1,j.clerk();return Y.mayorCid==k and 20+c*15 or 4+c*3+(B and B.tier or 1)*4 end
local function fx(...)return(i.F[5021]or i.cold(5021,function()return i,h,E,j,Y,dM,M,b,u end))(...)end
local function bh(g,aa)local function aL(y)if aa and not aa.stopReason then aa.stopReason=y end end
for f=#j.trail,1,-1 do
local r=j.trail[f]r.w=r.w-1
if D(1000)<=r.r*10/12 then
table.remove(j.trail,f)if r.h then j.sack[r.c]=(j.sack[r.c]or 0)+1;b.Street.get().cop[r.c]=nil;b.log(h('˜'),h('¯J&ÌKŸ˘AAB«f')..v.title(v.Cities()[r.c])..'.')
elseif Y.mayorCid~=r.c then j.ousted(r.c)end
b.EduLaw.openCase(r.c,h('˝ '),r.s,20,7)aL(r.h and h('ı«Ì‡:RJ&ÌKŸ˘AŸFd ¡W.')or h('ı«Ì‡f—çBŸFd ¡W.'))
elseif r.w<=0 then table.remove(j.trail,f)end
end
local c6=b.Street.get().cop
for c,s in pairs(c6)do
local ed=j.chiefEra(c)if s==true then c6[c]=ed elseif s~=ed then c6[c]=nil;b.log(h('¿˘'),v.title(v.Cities()[c])..h(':RVRJ&rŸ˘F')..j.chief(c)..h('G˙ DÂﬂuÒ uRC=N.'))end
end
for c,z in pairs(j.roof)do if z.t<=F()or z.e~=j.epoch(c)then j.roof[c]=nil end end
for f,a in pairs(j.perm)do if a.t<=F()then j.perm[f]=nil end end
for f,N in pairs(j.deny)do if N<=F()then j.deny[f]=nil end end
local t=j.office()if not t then j.dirt=u(0,j.dirt-1);j.honor=0;return end
local k=t=='mayor'and Y.mayorCid or j.clerk().cid
local f7=0.5+j.law(k)/10
if j.st=='take'then
local n=j.income(k)g.cash=g.cash+n;if aa then aa.earned=(aa.earned or 0)+n end
j.honor=0
if t=='mayor'then E.susp,E.took=C(100,E.susp+3),E.took+n else j.dirt=C(100,j.dirt+3)end
elseif j.st=='honest'then
j.honor=j.honor+1
if t=='mayor'then E.susp=u(0,E.susp-1);if j.honor%2==0 then Y.changeApproval(k,1)end
else
j.dirt=u(0,j.dirt-2)if j.honor>=12 then
j.honor=0;local B=j.clerk();B.weeklyPay=O(B.weeklyPay*1.06);Y.addFame(k,4)
b.log(h('˜'),h('–óB√ÔˆW*zZAJV◊f')..b.dollars(B.weeklyPay)..h('PR+Sˆ.'))end
end
else j.dirt=u(0,j.dirt-1)end
if t=='clerk'and j.dirt>8 and D(1000)<=j.dirt*2.2*f7 then
b.EduLaw.openCase(k,h('ı'),60+j.dirt*2,30,7)b.Jobs.quit();j.dirt=0
aL(h('¿HÒÌ=B+P«Í:PﬁXUF==UW.'))return
end
if F()>=j.next and v.S(b.hero)==k then
local N=t=='mayor'and E.susp or j.dirt
local f=N>=22 and D(2)==1 and'g_black'or j.st=='honest'and D(4)==1 and'g_pie'or cv[D(#cv)]if f~=j.last and P.push(f,{c=k})then j.last=f;j.next=F()+18+D(16)end
end
end
local function bd(g,aa)if j.app and F()>=j.app.t then local y=j.answer();if aa and y and not aa.stopReason then aa.stopReason=y end end
end
local dH={'st','dirt','honor','next','know','fell','no','app','perm','deny','trail','last','ch','sack','roof'}i.reg('power',{reset=function()a8();j.last=nil end,week_end=bh,day_step=bd,extra=function()local a={};for Q,f in ipairs(dH)do a[f]=j[f]end;return a end,
setExtra=function(a)a8();for Q,f in ipairs(dH)do if a[f]~=nil then j[f]=a[f]end end end,deal_cards=function(at)if j.app then at[#at+1]={h('–†UfYN@hL’ ')..u(1,j.app.t-F()),function()j.pick={f=j.app.f,d=j.app.d};b.screen='permit'end}end
local t=j.office()if t then local y;for Q,s in ipairs(dM)do if s[1]==j.st then y=M(s[2])end end;at[#at+1]={h('˜: ')..b.lower(y),b.go('stance')}end
local de=b.EduLaw.legalCase
if de and v.S(b.hero)==de.cid and Y.mayorCid~=de.cid then at[#at+1]={h('–ói«ISEL’È—çO'),function()j.go({k='case'})end}end
end,screens={bribe=fp,permit=fw,stance=fx},})
end
do
local b=i.V
local G,C,u,O,_=i.math.fl,i.math.min,i.math.max,i.math.round,i.math.clamp
local h=b.L
local v,X,P,aN=b.World,b.Hero,b.Scene,b.EduLaw
local function M(x)return h(x[1],x[2])end
local function F()return b.elapsed or 0 end
local D=P.dice
local aO=12345
local function a6(as)aO=aO%44488*48271-aO//44488*3399;if aO<=0 then aO=aO+2147483647 end;aO=aO-(b.hr or 1)%100003;if aO<=0 then aO=aO+2147483646 end;return aO/2147483647*100<as end
local K={next=40,seen={},msg=nil}
b.Body=K
K.lot=a6
function K.die(c4,cI)local g=b.person
if not g or not g.alive then return end
g.alive,g.health,g.deathCause,g.deathNote=false,0,c4,cI
aN.checkDeathBio()end
local bS={heart={{'–ëÊ]CL˘'},{'~TFËMP›≈'},1.2,25,nil,{'  '}},
tb={{'–¢¡'},{'TSF*ELi'},2,40,nil,{' ¡'}},ulcer={{'–Ø '},{' ˇ'},1.6,45,true,{'˘'}},
tumor={{'˙'},{'NC’*zo'},4,80,true,{'˘'}},sugar={{'˝'},{'BA‡·'},2.6,22,nil,{'XqN'}},
back={{'–ëÊ=W='},{'‘HRCO⁄‘['},0,15,nil,{'  '}},}K.AIL=bS
local eU={'heart','tb','ulcer','tumor','sugar','back'}local e3={{''},{''},{'¡'}}
function K.yearly(g,f)local o,q=X.age(g),v.city(b.hero)local N=q and q.d or{}local cL,B=g.stress or 0,b.Jobs and b.Jobs.current
if f=='heart'then return(o<40 and 0.1 or o<55 and 0.9 or o<70 and 2.8 or 5)*(1+cL/60)elseif f=='tb'then return(b.year<1950 and 1.1 or 0.25)*((N.clean or 5)<=4 and 1.6 or 1)*(g.housing=='none'and 3 or 1)*(X.trait(g,'lungs')and 2 or 1)*((g.satiety or 60)<35 and 1.6 or 1)
elseif f=='ulcer'then return 0.9*(cL>50 and 2.5 or 1)*((g.satiety or 60)<40 and 2 or 1)elseif f=='tumor'then return(o<40 and 0.1 or o<60 and 0.9 or 2.6)*((N.clean or 5)<=3 and 1.5 or 1)elseif f=='sugar'then return o<40 and 0.12 or 1.1
else return(o>=50 and 3 or 0.4)+(B and B.load==3 and 2.5 or 0)end
end
function K.odds(f,y)local e=b.year
if f=='heart'then return 0,e<1950 and 65 or e<1980 and 80 or 93,0
elseif f=='tb'then if e<1946 then return 34-y*6,45,0 end;return 96-y*4,4,0
elseif f=='ulcer'then return e<1945 and 80 or 93,10,e<1930 and 6 or e<1945 and 3 or 1
elseif f=='tumor'then return _(O(50+(e-1930)*0.5-y*14),8,85),12,(e<1945 and 6 or 2)+y
elseif f=='sugar'then return 0,e<1923 and 35 or 95,0
else return 10,80,0 end
end
function K.find(g,f)for S,s in ipairs(g.ail or{})do if s.k==f then return s,S end end end
local function bZ(s)return(s.h or 0)>F()end
function K.catch(g,f)g.ail=g.ail or{};if not K.find(g,f)then g.ail[#g.ail+1]={k=f,s=1};b.dirty=true end end
function K.treat(...)return(i.F[5022]or i.cold(5022,function()return bS,i,K,aN,h,M,b,v,D,bZ,u,F end))(...)end
function K.price(f,y)return O(bS[f][4]*(0.7+y*0.3))end
function K.exam(...)return(i.F[5023]or i.cold(5023,function()return i,K,aN,h,b,v,F end))(...)end
local cc={leg={{'˜^◊=R⁄'},7,2},arm={{'˜^◊= ≈T'},6,2},head={{'˜'},2,2},burn={{'˙'},3,1},cut={{'–ì '},3,1},ribs={{'˜^◊œC¡O'},4,1},
}function K.hurt(g,f,bP)local N=cc[f]if g.inj and g.inj.w>=N[2]then return end
g.inj={k=f,w=N[2]}g.health=u(8,g.health-8*N[3]);g.energy=u(5,g.energy-20)b.log(h('–¢'),M(N[1])..'. '..(bP or''))return M(N[1])..'. '..(bP or'')end
function K.heal(...)return(i.F[5024]or i.cold(5024,function()return i,K,aN,h,b,v,u end))(...)end
local function fc(g,aa)local aL
local cF=aa and aa.loadToday
local ew=(g.energy or 50)<30 and 1.6 or 1
local B=b.Jobs and b.Jobs.current
if cF and cF>=2 and B and a6((cF==3 and 0.1 or 0.035)*ew*(b.Week.tempo=='hard'and 1.4 or 1)*(b.year<1950 and 1.2 or 0.8))then
if D(100)<=1 then return K.die('work',h('˜]RC·◊VZAVtG˜U YDZA^.'))end
aL=K.hurt(g,({'arm','cut','burn','leg','ribs'})[D(5)],h('˜Z”I∆UG–¶WyJPi ')..b.dollars(B.weeklyPay)..'.')
g.cash=g.cash+B.weeklyPay
if b.Maim and D(100)<=(cF==3 and 7 or 4)then aL=b.Maim.give(g,g.inj and g.inj.k=='burn'and'eye'or g.inj and g.inj.k=='leg'and'leg'or'arm',h('˜] ·◊VZA∆ÀrFtR.'))or aL end
end
local an,q=b.current(),v.city(b.hero)if(an==12 or an<=2)and b.heat(b.hero)<=2 and a6(0.03*ew*(X.age(g)>60 and 2.5 or 1))then
aL=K.hurt(g,D(2)==1 and'leg'or'arm',h('–ìXX¡FÂ˘FADU.'))end
if not b.Street and q and not q.ghost and q.d and q.d.safe<=4 and a6(0.02*(5-q.d.safe)*(b.Goods and b.Goods.has('safe')and 0.5 or 1))then
if D(100)<=3 then return K.die('crime',h('–¢¡œ*LÍFÿC√œG˜NSA&ŒE…S.'))end
local n=C(g.cash,10+G(g.cash*0.15));if n>120 then n=120 end
g.cash=g.cash-n
aL=K.hurt(g,D(2)==1 and'ribs'or'head',h('ıd ZAAsÚ')..b.dollars(n)..'.')
end
if a6(0.0006)then
local y=({{'–úX&ﬁËZB@LÿG¿~@L^ÕAƒ.'},{'˜ﬂÂAJW”hÀÍ ËG–ú.'},{'–£ˆFJQF‰~G˜”+AK^*HÒZAÿ.'},{'¿IsÂAŸ^ O]F*z¡PEÛ'}})[D(4)]
return K.die('luck',M(y))end
return aL
end
function K.road(cj)local g=b.person
if not g or not g.alive or b.noEvents then return end
if a6(cj*0.012*(b.year<1960 and 1.3 or 1))then
if D(100)<=14 then K.die('crash',h('–úÍO@eFDœh≈VG–ßd ·◊VZpI 16:40.'));return end
b.err=K.hurt(g,({'ribs','head','leg','arm'})[D(4)],h('–ê z*EeÛ'))if b.Maim and D(100)<=7 then b.err=b.Maim.give(g,({'leg','lame','eye','arm'})[D(4)],h('–ê z*EeÛ'))or b.err end
end
end
function K.ageRisk(g)local o=X.age(g)return o<50 and 0 or C(60,1.5*1.1^(o-55)*(1.7-(g.health or 80)/130))end
function K.risk(...)return(i.F[5025]or i.cold(5025,function()return bS,K,h,M,b,v,bZ,C end))(...)end
local function bd(g,aa)if not g.alive then return end
if g.inj then g.energy=u(0,g.energy-5*cc[g.inj.k][3])end
for Q,s in ipairs(g.ail or{})do if s.s>=2 and not bZ(s)then g.energy=u(0,g.energy-(s.s==3 and 10 or 4))end end
if b.noEvents then return end
local y=fc(g,aa)if y and aa and not aa.stopReason then aa.stopReason=y end
end
local eF={'b_side','b_heart','b_gas','b_river','b_mush','b_dog','b_roof','b_bone'}
local function bh(g,aa)if not g.alive then return end
local function aL(y)b.log(h('–ó'),y);if aa and not aa.stopReason then aa.stopReason=y end end
local p=g.inj
if p then
if not p.c and(p.k=='cut'or p.k=='burn')and a6(b.year<1943 and 14 or 6)and(g.illness or 0)<2 then g.illness=2;aL(h('–†∆”JZdG¯UPO.'))
elseif b.Maim and not p.c and p.k=='cut'and(g.illness or 0)>=2 and a6(b.year<1943 and 16 or 5)then aL(b.Maim.give(g,D(2)==1 and'arm'or'leg',h('–†◊ sDZG–•≈PJ .'))or'')end
p.w=p.w-1
if p.w<=0 then
g.inj=nil
if not p.c and(p.k=='leg'or p.k=='arm')and D(100)<=30 then
local n=p.k=='leg'and 2 or 3;g.stats[n]=u(1,g.stats[n]-1)aL(M(cc[p.k][1])..h(':WH”IzÿG')..X.statNames()[n]..' -1.')else aL(M(cc[p.k][1])..h(': .'))end
end
end
if a6(K.ageRisk(g)/52)then
return K.die(X.age(g)>=65 and'age'or'heart',X.age(g)>=65 and h('ıEFWÿhKDSG¯BDXC·J[R+Mh.')or h('˜L˘C·◊VZ”I∆~FK+Ay]E.'))
end
if b.noEvents then return end
for Q,f in ipairs(eU)do if not K.find(g,f)and a6(K.yearly(g,f)/52)then K.catch(g,f)end end
for Q,s in ipairs(g.ail or{})do
local N=bS[s.k]if bZ(s)then
elseif s.s==3 then
g.health=u(5,g.health-1)if N[3]>0 and a6(N[3])then return K.die(s.k,h('–ëX’IBÊCdF‹Ui].'))end
elseif a6(s.k=='tumor'and 4 or 1.3)then
s.s=s.s+1;s.v=1
aL(M(N[1])..': '..M(N[2])..'. '..(s.s==3 and h('–≠wCd‹ &.')or h('˜MrÓQ[PO.')))end
end
if F()>=K.next and v.S(b.hero)then
local w=K.find(g,'heart')local cg={}for Q,f in ipairs(eF)do if f=='b_side'and not K.seen[f]and D(4)==1 or f~='b_side'and(not K.seen[f]or F()-K.seen[f]>3650)then cg[#cg+1]=f end end
local f=w and w.s>=2 and not bZ(w)and D(3)==1 and'b_heart'or cg[1]and cg[D(#cg)]
if f=='b_heart'and not w and(X.age(g)<48 or D(3)>1)then f=nil end
if not f then K.next=F()+60 elseif P.push(f,{c=v.S(b.hero)})then K.seen[f]=F();K.next=F()+80+D(110)end
end
end
local function fk(o)local cL=o.c and aN.localClinicState(o.c);return cL=='open'end
local function cf(dk,c4,cI,da,cN)return function(g,o)local n=type(dk)=='function'and dk(g,o)or dk
if D(100)<=n then K.die(c4,M(cI));return M(cI)end
return P.fx(g,type(da)=='function'and da(g,o)or da,o)..(cN and' '..M(cN)or'')end
end
local function gi(f)return function(g)return K.hurt(g,f)or''end end
P.ext.hurt=function(g,x)return K.hurt(g,x)end
P.later('b_side b_heart b_gas b_river b_mush b_dog b_roof b_bone',110,function()return K,h,P,b,fk,D,cf,G,u end)local function bz(...)return(i.F[5026]or i.cold(5026,function()return bS,K,X,cc,h,e3,M,b,v,bZ,C,F,O end))(...)end
i.reg('body',{reset=function()K.next,K.seen,K.msg=40,{},nil end,day_step=bd,week_end=bh,extra=function()return{n=K.next,l=K.seen,r=aO}end,setExtra=function(a)K.next,K.seen,K.msg=a.n or F()+20,type(a.l)=='table'and a.l or{},nil;aO=a.r or aO end,
screens={body=bz},})
end
do
local b=i.V
local u,C,O,_=i.math.max,i.math.min,i.math.round,i.math.clamp
local h=b.L
local v,X,P=b.World,b.Hero,b.Scene
local D=P.dice
local function F()return b.elapsed or 0 end
local af={next=12,seen={}}b.Days=af
local function ey(n,ci,c1,fH,fi)
return function(g,o)local B=b.Jobs and b.Jobs.current
local x=n==0 and 3+X.craftLevel(g,B and B.craftId or 3)/12 or g.stats[n]local bM=D(11)<=x+1
local q=bM and fH or fi
return h(q[1],q[2])..' '..P.fx(g,bM and ci or c1,o)end
end
P.ext.skl=function(g,x)local B=b.Jobs and b.Jobs.current;if B then X.gainCraft(g,B.craftId or 3,x);return h('¯ +')..x..'.'end end
P.ext.raise=function(g,x)local B=b.Jobs and b.Jobs.current
if B then B.basePay=(B.basePay or B.weeklyPay)+u(1,O(B.weeklyPay*x/100));B.weeklyPay=b.Jobs.effectivePay(g,B.basePay,B.craftId or 3);return h('–ñJV◊CLI')..b.dollars(B.weeklyPay)..h('PR+Sˆ.')end
end
P.ext.fine=function(g,x)local B=b.Jobs and b.Jobs.current;local n=C(g.cash,u(2,O((B and B.weeklyPay or 20)*x/100)));g.cash=g.cash-n;return h('ı ')..b.dollars(n)..'.'end
P.ext.bonus=function(g,x)local B=b.Jobs and b.Jobs.current;local n=u(2,O((B and B.weeklyPay or 20)*x/100));g.cash=g.cash+n;return h('¿ ')..b.dollars(n)..'.'end
P.ext.sack=function()if b.Jobs.current then b.Jobs.quit();return h('€Õ’ OYG–óBYOY◊]CsQZ.')end end
P.later('d_cow d_hail d_change d_queue d_press d_plan d_night d_hen d_dunce d_mother d_case d_rumor d_penny d_rider d_road d_salt d_wall d_wire d_bug d_sweep d_cut d_strike d_invent d_cat d_wallet d_lot d_photo d_noise d_old d_class',111,function()return h,P,b,D,u,ey end)local ce={[8]={'d_cow','d_hail'},[9]={'d_change','d_queue'},[12]={'d_night','d_hen'},[13]={'d_dunce','d_mother'},[14]={'d_case'},[15]={'d_rumor'},[11]={'d_penny'},
[19]={'d_rider','d_road'},[20]={'d_salt'},[21]={'d_wall'},[17]={'d_wire'},[18]={'d_wire'},[22]={'d_bug'},[10]={'d_sweep'},}for c=1,7 do ce[c]={'d_press','d_plan'}end
local fa={'d_cut','d_strike','d_invent'}local dN={'d_cat','d_wallet','d_lot','d_photo','d_noise','d_old','d_class'}
af.STREET,af.TRADE,af.try=dN,ce,ey
local function fN(g,aa)local B=b.Jobs and b.Jobs.current
if not g.alive or b.noEvents or not B or(B.weeksWorked or 0)<8 or b.Trip and b.Trip.away()or(b.EduLaw.prisonDays or 0)>0 then return end
local dX=b.Civic.econState(v.Cities()[B.cid])
local as=({decline=25,stagnant=12,stable=5,boom=2})[dX.id]or 5
if(B.tier or 1)>=3 then as=as*0.6 end
if D(10000)>as*10 then return end
local n=B.weeklyPay
local y=h('ıdWÍOZf')..(B.employer or'')..h('G€Ú+SœhO¡F')..b.dollars(n)..'.'
b.Jobs.quit();g.cash=g.cash+n;g.stress=C(100,(g.stress or 0)+10);af.off={B.cid,F()+(({decline=42,stagnant=28})[dX.id]or 14)}y=y..h(' –•eC√B›eCs«FKÌ√IÊE‰D OY.')
b.log(h('–†'),y)if aa and not aa.stopReason then aa.stopReason=y end
end
function af.shut(k)return af.off and af.off[1]==k and F()<af.off[2]and af.off[2]-F()or nil end
local function bh(g,aa)fN(g,aa)local k=v.S(b.hero)if not g.alive or F()<af.next or not k or(b.EduLaw.prisonDays or 0)>0 or P.q[1]or b.Trip and b.Trip.away()then return end
local B=b.Jobs and b.Jobs.current
local bf={}local function ch(f6,n,fE)for Q,f in ipairs(f6 or{})do if(not af.seen[f]or F()-af.seen[f]>fE)and(not af.fits or af.fits(f))then for Q=1,n do bf[#bf+1]=f end end end end
if B then ch(ce[B.craftId or 3],5,400);if(B.weeksWorked or 0)>=8 then ch(fa,1,900)end end
ch(dN,1,900)local f=bf[1]and bf[D(#bf)]if f and P.push(f,{c=k})then af.seen[f]=F()end
af.next=F()+9+D(14)end
i.reg('days',{reset=function()af.next,af.seen,af.off=12,{},nil end,week_end=bh,extra=function()return{n=af.next,s=af.seen,o=af.off}end,setExtra=function(a)af.next,af.seen,af.off=a.n or 0,a.s or{},a.o end})
end
do
local b=i.V
local G,C,u,O,_,by=i.math.fl,i.math.min,i.math.max,i.math.round,i.math.clamp,i.math.abs
local h=b.L
local v,X,P,ag,aq=b.World,b.Hero,b.Scene,b.Jobs,b.Transit
local D=P.dice
local function M(x)return h(x[1],x[2])end
local function F()return b.elapsed or 0 end
local L={cur=nil,km=0,n=0,best=0}b.Runs=L
local eQ={[32]='lorry',[33]='bus',[35]='train',[36]='train',[60]='plane'}local b8={[12]={'Ê]PWSFeAO'},[15]={'iPSAFwS—ÑuRCÒM'},[17]={'SEMÕ’WN'},[18]={'SEMÕ’P~'},[24]={'‰FACKÓ ˆ@≈Î≈'},[6]={'OjPDJr+AK'},[14]={'BOBS« ~Ôﬂe'}}
local eR={call={'–òD≈U ˘S'},lorry={'–ì'},bus={'¿dÂ@VÊœ'},train={'˜ ˘'},plane={'¿dÂ@VÊœ'}}local dA={{''},{''},{''},{''},{''},{''},{''},{''}}
local cx={{''},{''},{''},{''},{'¡'}}local a0={NAME=cx,SLOW={1,1.1,1.15,1.3,1.2},ADD={0,4,6,8,11},FAST={1.4,2.3,2.7,2.9,3.8}}b.Sky=a0
function a0.make(A)local ac,aK,l={},0,1
for S=1,#A do
if aK==0 then
local q,z,b7=b.heat(A[S]),D(10),l
if z<=4 then l=1 elseif q<=-4 then l=z<=8 and 4 or z==9 and 5 or 3 elseif q<=2 then l=z<=7 and 5 or z<=9 and 4 or 3 else l=z<=8 and 2 or 3 end
if l==b7 and l>1 then l=1 end
aK=(l==1 and 2 or 1)+D(3)end
ac[S]=l;aK=aK-1
end
return ac
end
function a0.ahead(dp,S)local l,n=dp[S]or 1,0
while dp[S+n]==l do n=n+1 end
local ee=dp[S+n]return M(cx[l])..h('FNÍf')..u(1,n)..(ee and h(',  ')..M(cx[ee])or h('FAEi⁄Eu˘'))end
function a0.paint(l,dw,bp)
if l==1 or b.dry then return end
local f=0
for e=dw+14,bp-16,l==3 and 22 or 40 do
f=f+1
for a=14+f*23%46,466,l==3 and 116 or 58 do
if l==2 then b.line(a,e,a-6,e+13)elseif l==3 then b.line(a,e,C(474,a+70),e)elseif l==4 then b.line(a-4,e,a+4,e);b.line(a,e-4,a,e+4)else b.line(a-5,e+3,a,e-4);b.line(a,e-4,a+5,e+3);b.line(a+5,e+3,a-5,e+3)end
end
end
end
function L.mode()local B=ag.current;return B and(eQ[B.roleId]or b8[B.craftId]and(B.tier or 1)>=2 and'call')end
function L.away()return L.cur~=nil and L.cur.at~=nil and v.S(b.hero)==L.cur.to end
function L.grade()return 1+C(3,G(L.n/6))end
local function eB(...)return(i.F[5027]or i.cold(5027,function()return b,v,by,u,O end))(...)end
L.ways=eB
local function fT(an)local d5=b.year>=1955;return an=='plane'and 0.14 or an=='train'and(d5 and 0.3 or 0.42)or d5 and 0.42 or 0.65 end
function L.offers(...)return(i.F[5028]or i.cold(5028,function()return dA,ag,L,b,G,u,C,F,fT,O,eB end))(...)end
local function cM(...)return(i.F[5029]or i.cold(5029,function()return b,v,G end))(...)end
local function dv(c)if c.q then c.sky=c.sky or a0.make(c.path);c.wx=c.sky[c.i]or 1;return end
local w=c.path[C(#c.path,G((c.i-0.5)*#c.path/c.n)+1)]local z=D(10)c.wx=z<=5 and 1 or b.heat(w)<=0 and 4 or z<=8 and 2 or 3
if c.m=='plane'then c.wind={D(5)-3,D(5)-3,D(5)-3}end
end
local function ds(c)if not c.q then return end
c.sky=a0.make(c.path)local bI,bv=c.hrs*60/c.n,0
for S=1,c.n do bv=bv+bI*a0.SLOW[c.sky[S]]end
c.plan,c.t0,c.used=O(bv*0.94+4),c.clock,0
end
function L.spare(c)local bI,bv=c.hrs*60/c.n,0
for S=c.i,c.over and 0 or c.n do bv=bv+bI*a0.SLOW[c.sky[S]or 1]end
return O(c.plan-c.used-bv)end
local function cG(c,q)c.late=c.late+q;c.used=c.used+q;c.clock=c.clock+q/60 end
L.lose=cG
function L.start(...)return(i.F[5030]or i.cold(5030,function()return i,ag,h,L,b,v,_,D,C,F,O,ds,dv end))(...)end
local b9={call={{{'–ú·WÃG¯B^ÕLŒ DM@+qKÓ NFC…‘u‘.'},{{'–ï»HFCurÓJ'},{t=10,l=-8,m=5},{'¯C‘uŸG˝+W ÀfuÕRCÒU.'}},{{'ı —ä'},{t=45,z=5},{'˙—ä’RpVJ“YFwEtRC’Z.'}}},
{{'–£ ÍX˘Pd ¡P¡WSEAuG˛N[FdWﬂt-w‘ˆ.'},{{'˜Ó»'},{t=15,f=4,m=12},{'–•JG¯Dˇhoj*zJÙL’ÙdFAtﬁC…J.'}},{{'¿'},{m=3},{'˙jZpF‹H@J.'}}},
{{'¯BOZCBÓQSFAyB ~Ô DeÔF‹ OœA= &.'},{{'–¢ËFCDX'},{t=5},{'˜XRC≈FRst.'}},{{'˜‰÷*D'},{t=15,m=6},{'¿D OÓJ@eFK~qLˆ ˆV.'}}},
{{'¿‘˘Bﬂj]*HMr’GıﬂjoC-wM.'},{{'¿'},{c=1,m=8},{'–≠w›G˙ JÎ qˇ¡RCJF T^ T√Û'}},{{'–ú√BN'},{m=-3},{'˛joBKYSB+.'}}},
},lorry={{{'–£ yo›X”NÙSVWﬂG˛BYMÎ ›≈W oLÃ^.'},{{'ı '},{c=2,l=-6,m=8},{'ÏQZÈXÍ^q@X‡OG˛BK‰VJB=‡Ôˆ.'}},{{'¿'},{},{'˛Bˇ¡@XEDB LJÛ'}}},
{{'–¢U N:PL¡ÌÔ‡G˝EÁ »o‘@[.'},{{'¿L»≈'},{t=25,z=4},{'–£SPS“Fw∆‡CŒE’ÚZ.'}},{{'–£ˆ'},{l=-18},{'¯CSGıL&h“LI.'}}},
{{'ıL+AKe ˚–¢¡ˇo ¸G˜Âh—Ñ¡ÎDCVNN AK&FL’ .'},{{'¿ '},{t=-20,l=-8},{'˜’JG–õ J@Ò˘i.'}},{{'–ßL’reF·e]'},{t=15,z=5},{'¿HAE◊N≈FK ~pU*D.'}}},
{{'Ï“hC≈VG–•o MrRqK¡.'},{{'¿'},{t=35,z=6,f=4,m=8,k=1},{'ıÿ¡ sSG¿ÃˆP“LI=NCÁÛ'}},{{'¿”J÷A'},{m=-4},{'˙rJﬂˆ^G˝yHSQS‹ZANF].'}}},
},bus={{{'˛ ·◊VCMÙSVW“j^G˜JuWYMÎd.'},{{'¿'},{t=8,l=8,m=5},{'˝yJG–¢j OSZA∆ÃIy.'}},{{'ÏÂIÒ'},{l=-6},{'˙@JÎ+ˆˇtG–¢jﬁCN.'}}},
{{'˝ÿCK« -BÍ=f~^@NF≈^@]G–£CS«WJuÎ.'},{{'¿LÃ÷~]EL¡'},{l=8,z=2},{'–¢LIu y—äN ·◊VG–ìHCd.'}},{{'˜Ó»˚+F…¸'},{l=-12},{'˙‹YÂÚAsÂÚEu].'}}},
{{'–ñUˇoC∆stWUCfH»WYFB=J”Id.'},{{'˛ÕŸhÊ&˘F…E≈'},{t=35,f=10,l=12,m=14},{'–£SG–úJÌ=ÚE^LÈ≈F‹K^*L+J.'}},{{'–ò»OB+AdH'},{t=12,l=4,z=6},{'¯¡[PNL=G˜ÓJFwo˘“Y Û'}}},
{{'–úJ +NÕ’ÕZNBA’PHG˚–ØﬂÕFuB=N¸.'},{{'˝V’AA‰+M'},{t=10,f=3,m=8},{'–ëÌ…JG–óQE=jZ.'}},{{'˜»^'},{m=-3},{'˝œRZ ŒEOI@^].'}}},
},train={{{'¯BSﬂe G–ìÍ ¡RC+Z.'},{{'–¢'},{t=12,z=3},{'ıDÚ@ÈNOG˛eBMJBŸÀq‡.'}},{{'–ïˇ¡›ÍqP Deœ'},{l=-7,m=3},{'˛eB‡FypGıPu-√O…JW.'}}},
{{'˜t—Ñj sÂFBEdi*‘Iy~UG–¢S—ÑuPÕCXM.'},{{'–ñ'},{t=25},{'–ßL’@ ˘»o‘ÈE‰¡PDœFYeE…E Op&.'}},{{'¿XA∆U'},{t=8,r=12,z=8},{'¿HJG˜S&WJFKÁr ˇ¡À —Ñ‡Í.'}}},
{{'–ëBN[f-K“NŒE uBÍqs &˘.'},{{'˙D◊VM[qJ÷d^'},{t=22,z=4,k=1},{'–Ø&˘BAOB‡f*H~&TG¯EABÁÛ'}},{{'˝Y‘IED◊˘'},{l=-20,r=5},{'˝YÔA∆¡ﬂX¡q√^WVÛ'}}},
{{'¯BL’CN*Q^@T:P —ç^r’CUFu sﬂÊ˘.'},{{'¿'},{t=6,m=12,f=3},{'˛Ê˘EL+Ú∆~F∆LÛ'}},{{'¯CKÁU'},{m=-6},{'–ñUW¡Î+ˆˇhAK¡Rs*^.'}}},
},plane={{{'–õƒhYjÙÔqsJ[G˜SÌdBK¡P&.'},{{'–£÷qL'},{t=15,z=6},{'–úYj@¡Î√^WVCAŸ^ yOˇU.'}},{{'–¢‘IT √'},{r=10,fu=-8},{'˜SÌDJBOCYO.'}}},
{{'¿d*HMrÓ»Ò ŒE^G˚ıu“YFﬂO]hÂ¸G˛ÂWe.'},{{'˜S»≈'},{t=8,l=10,fu=-6,m=8},{'–ñUBJBQLˆG¯CŒF‹z«].'}},{{'˝L»À'},{l=-3},{'˙ÈJPtﬂÂir.'}}},
{{'˜›ÎhCƒYCFTN[F“t COp&t.'},{{'–£ '},{fu=-7,z=3},{'ıÁﬂÔG–òAKÓJ”.'}},{{'¿H÷KR'},{r=8,t=-4},{'¿HŸG¯BDC·JdI~∆˘U.'}}},
{{'–†D*L+¡fKR=U sÂ N“◊FL’ÙdW‘“ÊE˘.'},{{'¿z÷AN'},{t=-15,fu=-12,z=5},{'–£SAB[Io‘@E˘.'}},{{'–òAEzO'},{z=12,k=2},{'¿zjWKZFƒ ÚÊoD^.'}}},
},}L.EV=b9
L.EV=b9
local e7={call={{'˜SA›IE”G€ˇZBIEUA–ú&D.'},{'–ìMSIYJZ[G–¢LIEd =ˆ sOÛ'},{'˛XÃEDZEﬂ‡ˇG¯d” ~XZ De.'}},
lorry={{'¿HXGÏdÌÁC≈D=F‹LM.'},{'–ØBBFt ByˇJ.'},{'–ó◊ÃFOÒÔEAKDZEH]G–ì≈W —çRC⁄dU.'}},
bus={{'˛XÃEDZG¿dÂPAË»VN.'},{'–†’hjG–ê”Ì ˘iA‰JBÃIJu.'},{'–†Qj sSG–ñSˆˇ OÚ«Í.'}},
train={{'˛X¡BsVJG¿”ÚÃ^FKŸ.'},{'–† ÔE˘ÀGıePu“LI=NFwuPe.'},{'ıNÌ∆‘G¿ZZAhz.'}},
plane={{'ı= G–ßhK[F“ÁÛ'},{'–õ¡ÎHG–úoBDJBSCAXJÛ'},{'–ëX◊TG¿dÂW≈Zp.'}},
}local function bl(...)return(i.F[5031]or i.cold(5031,function()return X,ag,L,b,_,D,u end))(...)end
function L.crash(c)local g=b.person
c.load=u(0,c.load-35);c.late=c.late+50;c.used=c.used+50
if D(100)<=(c.m=='plane'and 12 or 5)then
b.Body.die('crash',c.m=='plane'and h('¿”+FwspJ ODf˚ı tˆG˛O ¸.')or h('˝EeB·J”It]G–ì≈@V’A≈Û'))
L.cur=nil;return
end
c.msg=(c.msg or'')..' '..(b.Body.hurt(g,({'ribs','arm','head','cut'})[D(4)],h('–ê zP Û'))or'')end
function L.risk(...)return(i.F[5032]or i.cold(5032,function()return X,ag,a0,b,_,u,O,cM end))(...)end
function L.here(c)if not c.q then return cM(c).town end
local w=c.path[c.i];local q=w and w>=1 and w<=b.totalHex and v.S(w)return q and q~=c.h and q~=c.to and not v.Cities()[q].ghost and q or nil
end
function L.minutes(c,f)local bI=c.hrs*60/c.n
if c.q then return bI*({1.3,1,0.74})[f]*a0.SLOW[c.wx or 1]*(c.m=='train'and c.st<15 and 1.4 or 1)end
if c.m=='plane'then return O(bI*(1-c.wind[f]*0.1))end
return O(bI*({1.25,1,0.8})[f]*(c.m=='train'and c.st<15 and 1.4 or 1))end
function L.go(...)return(i.F[5033]or i.cold(5033,function()return i,b9,h,L,M,e7,b,v,_,D,cG,u,C,O,cM,dv end))(...)end
function L.halt(...)return(i.F[5034]or i.cold(5034,function()return i,h,L,b,_,D,bl,u,C end))(...)end
function L.fill()local c=L.cur
if not L.here(c)then b.err=h('–ëUo √IÊE›eËG˝’CEŸŒ.');return false end
if c.fuel>92 then b.err=h('–ëqru.');return false end
if b.person.cash<2 then b.err=h('¯ $2.');return false end
return i.tx(function()b.person.cash=b.person.cash-2;c.fuel=100;bl(c,{t=8});c.msg=h('¿XœhGÏOˇ*H¡ DEA‰ZFT“iFYÀBƒ.');return true end)
end
function L.onward()local c=L.cur
if not c or not c.q or c.ev or c.fin then return false end
local gg=c.wx
for Q=1,80 do
if not L.go(c.sp or 2)then break end
if L.cur~=c or c.broken or c.at or c.ev or c.fin or c.over or c.msg or c.wx~=gg or c.z>=60 or c.fuel<20 or c.m=='train'and b.year<1956 and c.st<25 or L.here(c)then break end
b.pause(1)end
return true
end
function L.answer(f)local c=L.cur
local s=c and c.ev and b9[c.m][c.ev]if not s then return false end
return i.tx(function()c.ev=nil;c.msg=M(s[f+1][3]);bl(c,s[f+1][2]);return true end)end
function L.brake(...)return(i.F[5035]or i.cold(5035,function()return i,h,L,b,_,D,cG,u,C,O end))(...)end
function L.land(...)return(i.F[5036]or i.cold(5036,function()return i,h,L,b,D,u,C end))(...)end
function L.arrive(...)return(i.F[5037]or i.cold(5037,function()return X,ag,h,eR,L,M,aq,b,v,_,G,u,C,F,O end))(...)end
function L.home(...)return(i.F[5038]or i.cold(5038,function()return i,h,L,b,D,u,ds,dv end))(...)end
function L.locked()return L.cur~=nil and not L.cur.at end
local function fZ(...)return(i.F[5039]or i.cold(5039,function()return a0,b,v,G,u,C end))(...)end
local function fG(a,e,fL,x)
b.text(a,e,fL,150,15);b.box(a+136,e+2,84,12);if x>0 then b.ink(a+138,e+4,G(80*C(100,x)/100),8)end
end
local function fl(c)local w=G(c.clock)%24;local an=G(c.clock*60)%60;return(w<10 and'0'or'')..w..':'..(an<10 and'0'or'')..an end
local e2={{'–¢'},{'˙'},{'–ë'}}
local eK={{'¯'},{'ı '},{'¯ '}}local eZ={{' '},{'P·T'},{' ˆ'},{' '}}local function bz(...)return(i.F[5040]or i.cold(5040,function()return i,b8,dA,b9,eK,ag,h,L,eZ,e2,a0,M,b,v,cx,by,fl,G,fG,cG,u,O,fZ,cM end))(...)end
b.Rules.add('run',{'–†'},
{'˝V√A@E√B˘SqWHÀf≈VFyFK’ ZAiX¡G˛ËﬂNÌT ‚ÄîP ~.'},
{'¯BThNCƒLMC~G¿⁄~B∆L¡:P Ôˆr”RuF›XX¡q◊WFiWÌuN[ T=ÿG˚Ïd¸rÓ NFNCAWHÀ yœ ~^G˚˙D◊VT¸W&NﬁDJ·F›eC√IsOTFyÈUN*dHG˜^JpfoMCiAZAQMCDL.'},
{'¿QBspM YWHÌAY“⁄F T^PCV’ŸG˙KË&C∆BdB—ä+NrA¡.'})i.reg('runs',{reset=function()L.cur,L.km,L.n,L.best,L.last,L.day,L.rest=nil,0,0,0,nil,nil,0 end,
extra=function()return{c=L.cur,km=L.km,n=L.n,b=L.best,r=L.rest}end,setExtra=function(a)L.cur,L.km,L.n,L.best,L.rest=a.c,a.km or 0,a.n or 0,a.b or 0,a.r or 0;local c=L.cur;if c and c.q and not c.plan then c.late=0;c.sky=nil;ds(c);c.i=1 end end,day_step=function()local c=L.cur;if c and c.at and(not ag.current or ag.current.cid~=c.h or ag.current.leaveUntil and F()>ag.current.leaveUntil)then L.cur=nil;b.Items.onHexEnter(b.hero)end end,
deal_cards=function(at)if L.cur then at[#at+1]={h('–†:PL‘[P›e ')..v.title(v.Cities()[L.cur.h]),b.go('run')}elseif L.mode()and v.S(b.hero)==ag.current.cid then if L.mode()~='call'then at[#at+1]={h('ı  '),b.go('run')}elseif F()>=(L.rest or 0)and#L.offers()>0 then at[#at+1]={h('ıd ‘PWS'),b.go('run')}end end
end,screens={run=bz},})
end
do
local b=i.V
local G,C,u,O,_,by=i.math.fl,i.math.min,i.math.max,i.math.round,i.math.clamp,i.math.abs
local h=b.L
local v,X,P,ag=b.World,b.Hero,b.Scene,b.Jobs
local D=P.dice
local function M(x)return h(x[1],x[2])end
local function F()return b.elapsed or 0 end
local I={cur=nil,next=10,last=-9,n=0,three=0,log={}}b.Hands=I
local dz={'lathe','lathe','lathe','lathe','lathe','lathe','lathe','field','till','field','ledger','dx','ledger','truth','truth','ledger','pipes','pipes','lathe','order','lathe','pipes','order','truth','tune','seek'}
local dK={[96]='till',[98]='till',[99]='quiz',[100]='quiz',[106]='order',[112]='quiz',[16]='quiz',[80]='quiz',[81]='quiz',[84]='order',[87]='quiz',[92]='seek',[61]='seek',[62]='seek',[63]='seek',[82]='dx',[86]='tune',[90]='ledger',[77]='quiz',[14]='cut',[15]='cut',[13]='dx',[54]='scale',[55]='scale',[56]='scale',[42]='pipes',[64]='pipes',[50]='order',[34]='pipes',[53]='truth',[65]='order',[57]='ledger'}
I.BY,I.ROLE=dz,dK
function I.kind(B)return B and(dK[B.roleId]or dz[B.craftId or 3])end
function I.pick(B)local f=I.kind(B)if f=='cut'then return({'cut','dx','cut','scale'})[D(4)]elseif f=='dx'then return D(2)==1 and'dx'or'scale'elseif f=='scale'and B.roleId==55 then return D(2)==1 and'dx'or'scale'end
if f=='motor'or f=='wheel'then if b.year<1912 then return'load'end;return D(3)==1 and(f=='motor'and'wheel'or'motor')or f end
if f=='wire'and b.year<1890 then return'pipes'end
if I.more and I.more[f]then return I.more[f](B)end
return f
end
local function d7()local B=ag.current;local n=X.craftLevel(b.person,B and B.craftId or 3);return n<30 and 1 or n<60 and 2 or 3 end
local ai={}I.G=ai
local function a4(...)return(i.F[5041]or i.cold(5041,function()return ai,I,X,ag,h,M,b,D,u,C,F,O end))(...)end
local function W(a,e,z,m)for f=-z,z,2 do local l=G(m(f));if l>0 then b.ink(a-l,e+f,l*2+1,2)end end end
local function br(bt)return function()i.tx(function()bt(I.cur);return true end)end end
I.finish,I.act=a4,br
local e_={{{''},{''},{'  ˘'}},{{'36,6','98.6'},{'37,5','99.5'},{'39,4','103'}},{{''},{'Ê‹O '},{'Ê‹K Á'}},
{{' '},{''},{'JESs'}},{{''},{''},{' ¡'}},{{'√ TP'},{' '},{' '}},
}local cb={{{'¿'},1,2,1,1,2,1},{{'ı”JUC¡'},2,3,1,2,1,1},{{'–ê'},1,3,1,2,3,1},{{'–ê˘'},1,2,2,2,1,1},{{'˙'},1,2,3,1,1,2},{{'–ú'},3,1,1,3,1,3},{{'–Ø '},1,1,3,3,1,3},{{'–ëÊ]CL˘'},3,1,1,1,1,1},{{'¿L‘^U'},1,1,1,1,1,1},{{'–ë'},2,2,1,2,2,1},
}I.ILL=cb
ai.dx={name={'¿z¡ÕÊ]'}}function ai.dx.new(c,aR)c.ill,c.seen,c.max,c.who=D(#cb),{},aR==1 and 4 or 3,D(900)local t,cp={c.ill},{[c.ill]=true}while#t<5 do local f=D(#cb);if not cp[f]then cp[f]=true;t[#t+1]=f end end
table.sort(t);c.o=t
end
local function fg(c)local e=72
for Q,S in ipairs(c.o)do
local y=''for f=1,6 do local n=cb[S][f+1];if n>1 then y=y..(y~=''and', 'or'')..M(e_[f][n])end end
b.bold(16,e,M(cb[S][1]),448,20)e=b.wrap(y==''and h('¡ ·J]CRj')or y,e+26,444,21,3)+12
end
b.btn(8,622,464,60,h('˛ÕÊ^'),br(function()c.book=nil end))end
local dC={{''},{''},{''},{''},{''},{'˘'}}ai.scale={name={'–õTDEE˘'}}
function ai.scale.new(c,aR)c.w=aR==1 and{1,3,9}or{1,3,9,27}c.need,c.drug,c.i,c.l,c.r,c.miss={},{},1,{},{},0
for f=1,3 do c.need[f]=1+D(aR==1 and 12 or 39);c.drug[f]=(D(2)+(f-1)*2-1)%#dC+1 end
for f=1,#c.w do c.l[f],c.r[f]=false,false end
end
I.DRUG=dC
ai.pipes={name={'˜'}}local cT,cU={0,1,0,-1},{-1,0,1,0}local function et(an,n)for Q=1,n do an=((an<<1)&15)|(an>>3)end;return an end
function ai.pipes.new(...)return(i.F[5042]or i.cold(5042,function()return cT,cU,by,D,G,et end))(...)end
function ai.pipes.lit(c)local l,w,cm,p,f=c.w,c.h,{},{},1
if c.m[1]&8~=0 then p[1]=1;cm[1]=true end
while f<=#p do
local S=p[f];f=f+1
for N=1,4 do if c.m[S]&(1<<(N-1))~=0 then
local a,e=(S-1)%l+cT[N],G((S-1)/l)+cU[N];local B=1+a+e*l
if a>=0 and a<l and e>=0 and e<w and not cm[B]and c.m[B]&(1<<((N+1)%4))~=0 then cm[B]=true;p[#p+1]=B end
end end
end
return cm,cm[l*w]and c.m[l*w]&2~=0
end
function ai.pipes.draw(...)return(i.F[5043]or i.cold(5043,function()return ai,h,b,br,a4,G,C,et end))(...)end
ai.lathe={name={'–¢=@NJ'}}local e5={{{'–®'},{'–†'},{'–®'}},{{'–ëÊC]&˘'},{'¯˘'},{'–õ'}},{{'˙Hœh’˘'},{'–ßDVh’˘'},{'–®—Ñ'}},{{'–¢'},{'–†'},{'–®'}}}
local eX={1,2,3,4,3,3,3,[19]=3,[21]=4}function ai.lathe.new(c,aR)c.over,c.size,c.n,c.max,c.a=26+D(22),40+D(50),0,9-aR,c.gig and aR or d7()end
function ai.lathe.draw(...)return(i.F[5044]or i.cold(5044,function()return ag,h,eX,M,e5,b,br,D,a4,G,u end))(...)end
local cS={1,5,10,25,50,100,200}local dy={{'˝iBWy'},{'–úJW sp'},{'–ú'},{'˜zFMNP'},{'–£˘'}}
ai.till={name={'˙L+I T'}}local function fA(n)local f=0;for S=#cS,1,-1 do f=f+n//cS[S];n=n%cS[S]end;return f end
local function fQ(n)return'$'..n//100 ..'.'..(n%100<10 and'0'or'')..n%100 end
function ai.till.new(c,aR)c.i,c.q,c.put,c.bad,c.more=1,{},{},0,0;for f=1,3 do local bO=aR==1 and D(38)*5 or D(380);c.q[f]={bO,bO<=100 and(D(2)==1 and 100 or 200)or bO<=200 and 200 or 500,D(#dy)}end end
I.BUYER=dy
function I.change(c,bv,n)local p=c.q[c.i];local dg=p[2]-p[1]if bv~=dg then c.bad=c.bad+1;c.note=h('¿HhKÀQSfTF=EE')..fQ(dg)..'.'else c.more=c.more+n-fA(dg);c.note=h('¿HhKÀQSIVXU.')end
c.put={};c.i=c.i+1
if c.i>3 then c.i=3;a4(c.bad==0 and(c.more<=1 and 3 or 2)or c.bad==1 and 1 or 0,c.bad==0 and h('˙L+IOD‡G˜yÌËCKuZd.')or h('˜MÚ√FHFtÈo^.'))end
end
local eP={{'–ëˇ'},{'˛'},{'–ë'},{'–£'},{'–ì'},{'˛'},{'¿'},{'–ß'},{'˛'}}local eV={{'–¢'},{'¿'},{'¿˘'},{'˝—ç'},{'˜'},{'¿'},{'–ë'},{'˜¡'},{'˛˘'}}
ai.order={name={'ı¡*EKÀ'}}function ai.order.new(c,aR)c.s,c.put={},{};local cp={};while#c.s<3+aR do local f=D(9);if not cp[f]then cp[f]=true;c.s[#c.s+1]=f end end end
function ai.order.draw(...)return(i.F[5045]or i.cold(5045,function()return ag,h,eP,eV,M,b,br,a4,G end))(...)end
local cZ={{'¿'},{'˜'},{'–®—Ñ¡'},{'–®'}}ai.truth={name={'¿'}}local function ex(c,bw)local n=0;for f=1,4 do local y=c.s[f];local x;if y[1]==1 then x=bw==y[2]elseif y[1]==2 then x=bw~=y[2]else x=bw==y[2]or bw==y[3]end;if x then n=n+1 end end;return n end
I.truths=ex
function ai.truth.new(...)return(i.F[5046]or i.cold(5046,function()return D,ex end))(...)end
local eO={{''},{' '},{'KHD*N'},{'»Oƒ'}}
function ai.truth.draw(...)return(i.F[5047]or i.cold(5047,function()return h,eO,M,b,cZ,br,a4 end))(...)end
ai.field={name={'˙&*H~^'}}function ai.field.new(...)return(i.F[5048]or i.cold(5048,function()return cT,cU,b,D,G end))(...)end
function I.pass(...)return(i.F[5049]or i.cold(5049,function()return h,b,by,a4,G end))(...)end
ai.seek={name={'¿'}}function ai.seek.new(c,aR)c.w=5+(aR>1 and 1 or 0);c.x,c.y,c.t,c.left,c.n=D(c.w),D(c.w),{},6-G(aR/3),0 end
function I.dig(c,o,r)local N=by(o-c.x)+by(r-c.y);c.t[o*10+r]=N;c.n=c.n+1;c.left=c.left-1
if N==0 then a4(c.n<=4 and 3 or c.left>=1 and 2 or 1,h('ıY ]G–õJEAXJFTPŒË.'))elseif c.left<=0 then a4(0,h('ıLG–ò»=EEiFCƒ y+J.'))end
end
function I.gig(f,d)if I.cur and not I.cur.stars then b.err=h('˜=JBsuMC=QÛ');b.screen='hands';return false end
local c={k=f,gig=d,day=F(),z=3}I.cur=c;ai[f].new(c,d.lv or 1);b.screen='hands'return true
end
function I.start(f)
local B=ag.current
f=f or I.pick(B)if not f or I.cur and not I.cur.stars then return false end
local c={k=f,z=3}I.cur=c;ai[f].new(c,d7());I.last=F();I.next=F()+14+D(14)b.screen='hands'return true
end
function I.ready()local B=ag.current;return B and I.kind(B)and v.S(b.hero)==B.cid and F()-I.last>=7 end
function I.take()if I.cur and not I.cur.stars then b.screen='hands';return true end
if not I.ready()then b.err=h('–¢≈]CSEËˆ OPR+SˆG˜+ˆˇCL’@f')..u(1,7-(F()-I.last))..'.';return false end
if b.person.energy<20 then b.err=h('–†A…ˆ[:R‹20Õ~HD.');return false end
return i.tx(function()b.person.energy=b.person.energy-8;return I.start()end)end
local function bz()local c=I.cur
if not c then b.screen=v.S(b.hero)and'place'or'map';return end
local d=ai[c.k]b.header(M(d.name),c.gig and b.Gigs.title(c)or ag.current and ag.current.posTitle or nil)if c.stars then
b.Pen.seal(c.stars,c.quit and h('€ YDZ')or nil)local e=b.wrap(c.text,330,444,28,5)+12
b.wrap(c.gain,e,444,24,4)b.btn(8,560,464,70,h('˝'),function()local d_=c.gig;I.cur=nil;if d_ then b.Gigs.leave(d_)elseif b.Runs and b.Runs.cur and b.Runs.cur.at then b.screen='run'elseif I.back=='week'then I.back=nil;P.close()else b.screen='jobs'end end)
return
end
if not c.seenHow then
b.Rules.page(c.k,78,540)b.btn(8,548,464,70,c.was and h('¿')or h('¯'),br(function()c.seenHow,c.was=1,1 end))if c.gig and not c.gig.dark and not c.gig.hard and not c.was then b.btn(8,624,464,54,h('˜S»TPF’ Â'),br(function()a4(1,h('˜SÚ’ÕÃTF‹SJG˜oBKÒËN.'))end))end
return
end
if c.book then return fg(c)end
d.draw(c,72)if I.cur==c and not c.stars then b.Rules.mark(c.k,(d.at or{438,64})[1],(d.at or{438,64})[2],br(function()c.seenHow=nil end))end
end
I.drawing=bz
P.later('hand_call',112,function()return I,h,P end)
local b8={tune={'–ßL’Ùd OFBY@·ZAÊEG–úÍÂÛ'},quiz={'–®√LE·hD«P@ÒFA T⁄Eÿ¡ﬁVFCN.'},seek={'–£DÍÕÊFUIeG–ò»=Eﬁ^.'},
cut={'¿z’AÊ]G–•≈ ~oFA—çwƒ.'},dx={'–ëÊ]WMPﬂjjCehdFA&w…K&NFwR.'},scale={'–†˘WÁœFTI YFÊ]h¡.'},
pipes={'–ì-wOÂFK^B’WNBA~G˜tB√F‹∆hDÙ&.'},lathe={'¯∆~∆NJF‹=GÏYVÌÁC~=.'},till={'˛d sXSFBL+IN.'},
ledger={'¯BDXCAŸDFA T^Ù-w…G˙»=EEL.'},order={'–ßd*FCVj«WOFsp»⁄Ë.'},truth={'–ßNÒEVj« O]FACY«Ù√œA‡i.'},field={'¯EyA¡@EtYq…S»Ÿ& V.'}}
local dO={tune={'¿~P Í^RdD ˆ“ÈS~ˆG¿AÒ].'},quiz={'˝ÿC“hOAKUZpGıd V‘Î FOQ.'},seek={'ıR~ÀrDZAK DGıB—ÑiZ“iÈSFt oUœR^L.'},
cut={'–ßSVW“HDˆ DMr Í^G€ ŒEsJG˙*o¡ ÂqOFKÓQ.'},dx={'–ëhÊ]hJPdÎŸ˘CAA sJ›ÍEAD.'},scale={'˜≈TFYehK⁄PrHÍFLIM W”+ÀFYBAQ.'},
pipes={'–ñZ˘@^FCƒroZANF=Ú  UtﬂOG˙RCTN.'},lathe={'ıPˇIz’AyO]G¯C^Jd:*H[Pjˆ“Àˆ FW=.'},till={'˝iBWyRBdFyWÓQ:W”IE˘UFAuBLÃMJB .'},
ledger={'–† pJBÀ“Aq…=‡G–†j yS[qKJPi ≈À.'},order={'–ì·AEr*LÃÓ ˆ“YPLG˜ T O^PPR¡PCHD^.'},truth={'–¢YF⁄Eƒ OJFpJ YÂÀG˚–ìˆG˜d¸.'},field={'¯B  OY*zÚYNIW”+ŒEO=G˜AXFK^r‰ZAdrÓ»ˇ¡ O.'}}
P.later('hand_thanks hand_claim',113,function()return P end)I.CALL,I.THANKS=b8,dO
local function bh(g)
for f=#I.log,1,-1 do local s=I.log[f]if F()>=s.d and g.alive and not b.noEvents and not P.q[1]and(s.s==3 or ag.current)then table.remove(I.log,f);P.push(s.s==3 and'hand_thanks'or'hand_claim',{n=M(dO[s.k])});break end
end
local B=ag.current
if not(I.cur and I.cur.gig)and(not B or I.cur and F()-I.last>13)then I.cur=nil end
if not g.alive or b.noEvents or not B or F()<I.next or P.q[1]or not I.ready()or(B.weeksWorked or 0)<1 or(g.illness or 0)>1 or b.Trip and b.Trip.away()or I.cur then return end
local f=I.pick(B)if f and P.push('hand_call',{k=f,n=M(b8[f])})then I.next=F()+O((28+D(21))*C(3,1+I.n/15))end
end
i.reg('hands',{reset=function()I.cur,I.next,I.last,I.n,I.three,I.back,I.log,I.kept=nil,10,-9,0,0,nil,{},nil end,week_end=bh,extra=function()return{c=I.cur,n=I.next,l=I.last,k=I.n,t=I.three,g=I.log,kp=I.kept}end,setExtra=function(a)I.kept=a.kp;I.cur,I.next,I.last,I.n,I.three,I.log=a.c,a.n or F()+5,a.l or-9,a.k or 0,a.t or 0,a.g or{};local c=I.cur;if c and not c.stars and c.z~=3 and ai[c.k]then local d=c.gig;I.cur={k=c.k,gig=d,day=c.day or F(),z=3};ai[c.k].new(I.cur,d and d.lv or 1)end end,
deal_cards=function(at)if I.cur and not I.cur.stars then at[#at+1]={h('ÏuMf')..M(ai[I.cur.k].name),b.go('hands')}elseif I.ready()then at[#at+1]={h('ı«I≈]CSE∆OY'),I.take}end end,
screens={hands=bz},})
end

end