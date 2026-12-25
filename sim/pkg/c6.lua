return{function(...)
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,G,y,s,ag,E=a.L,a.T,a.Town,a.U,a.K,a.Hero
local V,P=a.clamp,math.max
local b6={}a.Hall=b6
local aK=a.data(1889,3,3,nil)b6.KIND=aK
local Ds=a.data(1892,3,3,nil)local hD=zCc(7749);
b6.crews=hD
b6.crewName=zCc(7750);
b6.fame=zCc(7751);
b6.price=zCc(7752);
b6.done=zCc(7753);
b6.late=zCc(7754);
b6.skimp=zCc(7755);
local oa=zCc(5206);
local k7=zCc(5207);
b6.payer=k7
b6.mayorHere=oa
local k9=zCc(7756);
b6.purse=k9
local bx=zCc(7757);
b6.acc=bx
local p1=zCc(5391);
b6.razeCost=p1
b6.canRaze=zCc(7758);
a.on('week',zCc(2586))local vD=zCc(7759);
local sj=zCc(7760);
b6.razing=zCc(5208);
a.on('week',function()local q=a.st
if not q or not q.towns then return end
for B,c in ipairs(q.towns)do
if c.rz then
for j,n in pairs(c.rz)do
n[1]=n[1]-1
if n[1]<=0 then
c.rz[j]=nil
local g=y.at(c,j)c.plots[j]=n[4]and 2<<16 or 0
y.touch(c)b6.done(hD(c)[n[2]]or hD(c)[3],n[3])if g then a.news({'35N','35N'},c.id,g.name)end
end
end
if not next(c.rz)then c.rz=nil end
end
end
end)b6.panel=zCc(4188);
b6.crewRows=zCc(7761);
s.screens.crew=zCc(3614)
local bI={} zZz.bI0=bI;
local function gO()return{{'h',d(-12657)}}end
s.screens.repair=zCc(4658)
local ou={} zZz.ou1=ou;s.screens.hall_raze=zCc(3918)
s.spotMore[#s.spotMore+1]=zCc(5209)

Sim.coldEnv[2611]=function()return a,aK,b6,bx,hD,k9,y end
Sim.coldEnv[3635]=function()return Ds,E,G,V,a,aK,b6,d,hD,y end
Sim.coldEnv[3891]=function()return G,a,b6,d,gO,hD,p1,s,sj,vD,y,zZz end
Sim.coldEnv[4147]=function()return G,a,b6,d,k7,s,y end
Sim.coldEnv[4659]=function()return G,P,V,a,aK,b6,d,gO,hD,k7,k9,y,zZz end
Sim.coldEnv[5171]=function()return a,b6,d,k7,oa,p1,s,y end
Sim.coldEnv[5427]=function()return P,y end
Sim.coldEnv[7731]=function()return G,P,V,a,aK,ag,b6,bx,d,hD,k7,k9,oa,p1,s,vD,y end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,ah,ag,J,y,E,s=a.L,a.F,a.K,a.W,a.Town,a.Hero,a.U
local V,M,P,bg=a.clamp,math.min,math.max,a.hash
local jb={}a.Life=jb
local ug=zCc(3629);
jb.drivers=ug
local function g3()local q=a.st
if not q or not q.hero then return end
q.px,q.wx=q.px or 10000,q.wx or 10000
local i=ug()local v=q.px*i//48000
if v==0 and i>0 and bg(q.seed,q.day,9801)%48000<q.px*i%48000 then v=1 end
q.px=V(q.px+v,5000,90000)local dV=q.px-q.wx
q.wx=q.wx+(dV>0 and(dV+11)//12 or dV<0 and dV//24 or 0)end
a.on('week',g3)a.on('year',zCc(7762))jb.pct=zCc(3630);
local oK=y.wage
function y.wage(c,aL)return a.wx(oK(c,aL))end
local DR=4
local function cb(c,j)
local v,o=(j-1)//36,(j-1)%36
local h,m=o%6,o//6
local w=0
for b2=-1,1 do
for bW=-1,1 do
local eO,cZ=h+bW,m+b2
if(bW~=0 or b2~=0)and eO>=0 and eO<6 and cZ>=0 and cZ<6 then
local g,f=y.at(c,v*36+cZ*6+eO+1)if g then
if y.condOf(f)==0 or y.stageOf(f)==2 then w=w-3
elseif y.stageOf(f)==0 then
if g.id=='park'then w=w+8
elseif g.cat=='prod'then w=w-(g.jobs>=40 and 8 or 4)elseif g.cat=='fun'or ag.retail(g)then w=w+2 end
end
end
end
end
end
return V(w,-24,20)end
local function z2(j)local v,o=(j-1)//36,(j-1)%36
if v>0 then return-DR*v end
local n=math.abs(2*(o//6)-5)+math.abs(2*(o%6)-5)
return n<=2 and 15 or n<=4 and 8 or n<=6 and 3 or 0
end
local v8=zCc(3132);
jb.townPart=v8
function y.spot(c,j)if not(a.st and j and c.plots[j])then return 100 end
local bP=a.st.day//7
local Bc=y.scan(c)
local o=Bc.spot
if not o or o.w~=bP then o={w=bP,town=v8(c)};Bc.spot=o end
local w=o[j]if not w then
local v=y.wardOf(j)if not o[-v]then o[-v]=(a.Civic.wardInfo(c,v).prestige-5)*2 end
w=V(100+z2(j)+cb(c,j)+o.town+o[-v],40,165)o[j]=w
end
return w
end
jb.why=zCc(5210);
local vI=y.rent
function y.rent(c,g,j)
local w=vI(c,g,j)if not j then return w end
local f_=y.spot(c,j)return w*f_//100
end
a.on('week',zCc(2587))function jb.fuel(b)local ae=b.home
if not ae or not ae.own or b.dead or b.jail or b.army or not a.winter()then return 0 end
local c=a.st.towns[ae.town]local g=c and y.at(c,ae.plot)return g and a.px(100+M(g.cap,30)*8)or 0
end
a.on('week',function()
local b=a.st and a.st.hero
local N=b and jb.fuel(b)or 0
if N==0 then return end
local c=a.st.towns[b.home.town]local d8=M(N,b.cash)if d8>0 then a.pay('hero',{c.id,'biz'},d8,'fuel')end
if d8<N then b.mood=P(0,b.mood-6);a.news({'36L','36L'},0)end
end)local yK=s.screens.era
if yK then
s.screens.era=zCc(3631)
end

Sim.coldEnv[2612]=function()return J,V,a,bg,y end
Sim.coldEnv[3124]=function()return a end
Sim.coldEnv[3636]=function()return a,ah,d,jb,ug,yK end
Sim.coldEnv[5172]=function()return a,cb,d,v8,y,z2 end
Sim.coldEnv[7732]=function()return a,jb end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,s,W,aZ,ab,U=a.L,a.U,a.A,a.Hero,a.People,a.Check
local I={}a.Archive=I
local b_={{'36Q','36Q'},{'36R','36R'},{'36S','36S'},{'36T','36T'},{'36U','36U'},{'36V','36V'}}
local l8={75,350,270,180,20,10}local dE={{'36W','36W'},{'36X','36X'},{'36Y','36Y'},{'36Z','36Z'}}I.keep=zCc(7763);
I.inherit=zCc(7764);
local o1=zCc(7765);
local bD=zCc(7766);
local function c3(j)return a.px(l8[j])end
W.register('souvenir','archive',{'36b','36b'},{mins=20,
test=zCc(7767),run=zCc(7768)})local yk=zCc(7769);
s.screens.keeps=zCc(4354)
s.screens.keepsake=zCc(4355)
a.Scene.def('bundle',{t={'36m','36m'},x=zCc(7770),
o={{{'36o','36o'},zCc(7937),can=zCc(7938)},
{{'36r','36r'},zCc(7939),can=zCc(7940)},{{'36u','36u'},zCc(7941)}}})local IE={'speech','talk','money','med','law','cook','eng','surv'}local function fu(j)return IE[j-47]end
local H3=zCc(5160);
W.register('shelve','archive',{'36w','36w'},{home=true,mins=10,test=zCc(7942),run=zCc(7943)})W.register('studybook','archive',{'36z','36z'},{home=true,mins=90,tire=6,once=true,test=zCc(7944),run=zCc(7945)})local zz=zCc(7946);
W.register('booktalk','archive',{'370','370'},{mins=45,tire=3,once=true,test=zCc(7947),run=zCc(7948)})s.screens.shelf=zCc(5161)
s.personMore[#s.personMore+1]=zCc(7949)
I.rows=zCc(3139);
a.on('week',function()local q,b=a.st,a.st.hero
if b.dead or b.jail or b.army or q.way then return end
if q.mil and q.mil.vet and(q.mil.vet.m or 0)>0 then I.keep(4)end
if q.day%28~=0 or not b.keeps or b.home or a.Scene.waiting()>0 or not a.Town.rail(aZ.town())then return end
if a.hash(q.seed,q.day,94)%12~=0 then return end
for j=1,#b_ do
if o1(b,j)then
local i={i=j}for B,f in ipairs(b.pp)do if f.rel>=40 and f.town==b.town then i.uid=a.Memory.id(f);break end end
a.Scene.push('bundle',i);break
end
end
end)
Sim.coldEnv[3125]=function()return d,s end
Sim.coldEnv[4405]=function()return a,ab,b_,d,dE,o1,s,yk end
Sim.coldEnv[5173]=function()return H3,U,a,aZ,d,fu,s end
Sim.coldEnv[7733]=function()return W,a,ab,bD,b_,c3,d,o1,s end
Sim.coldEnv[7989]=function()return U,a,aZ,bD,d,fu,o1,s,zz end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,s,aZ,G,W=a.L,a.U,a.Hero,a.Town,a.A
local I={}a.Bio=I
function I.record(b,mu,N)local r=a.st.wk
local n=r and(r.pending or(r.rem or 0)>0 and r.report)if n and b==a.st.hero then
local K=mu and'outflow'or'inflow'if not r.pending then K='pause'..K end
n[K]=(n[K]or 0)+N
end
local g=mu and'spentLife'or'earnedLife'local w=b[g]or{0,0}local cX=w[2]+N%100000000
w[1],w[2]=w[1]+N//100000000+cX//100000000,cX%100000000
b[g]=w
end
local au=zCc(3340);
I.post=zCc(3883);
local rI=zCc(3884);
I.init=rI
a.on('begin',function()rI(a.st);I.post(a.st.hero)end)I.event=zCc(4640);
local w2=a.data(1895,0,7,"|story:01|home:02|wed:03|kid:04|grand:05|mayor:06|opus:07")local gl=zCc(7950);
I.mile=zCc(7951);
I.miles=zCc(7952);
local function aN(e,fe,e9,w)e[#e+1]={'r',d(fe,e9),tostring(w)}end
s.screens.biography=zCc(3341)
local yx=zCc(4620);
I.speed=zCc(7953);
function I.adjust()
local b,q=a.st.hero,a.st
if not b or b.dead or b.jail or b.army or q.way then return end
if not b.home or b.home.town~=b.town or b.homeDay==q.day then return end
b.homeDay=q.day
if b.settled~=b.town then
b.settled,b.adjust=b.town,56
a.news({'37L','37L'},0,G.pair(aZ.town()))
end
if(b.adjust or 0)>0 then
b.adjust=math.max(0,b.adjust-I.speed(b))if b.adjust==0 then
a.Mind.change(b,-10);a.Self.fame(b.town,2)a.news({'37M','37M'},0,G.pair(aZ.town()))elseif q.day%7==0 then a.Mind.change(b,5)end
end
if q.day%28~=0 then return end
local p=yx(b)if p.clean<=3 then aZ.fx({clean=-6})elseif p.clean>=8 then aZ.fx({clean=5})end
if p.safe<=3 then a.Mind.change(b,4)end
if p.prestige>=7 and#b.pp<a.People.MAX()then a.People.chance(aZ.town(),b.home.plot,35)end
end
a.on('night',I.adjust)I.penalty=zCc(5674);
W.register('neighbours','relocate',{'37N','37N'},{home=true,once=true,mins=60,tire=6,run=zCc(4113)})I.rows=zCc(4103);

Sim.coldEnv[3382]=function()return G,a,aN,aZ,au,d,s end
Sim.coldEnv[3894]=function()return G,a end
Sim.coldEnv[4150]=function()return I,a,d,s,yx end
Sim.coldEnv[4662]=function()return G,a,aZ end
Sim.coldEnv[7990]=function()return a,gl,w2 end
end
do
local a=Sim
local s,J,E,y,d=a.U,a.W,a.Hero,a.Town,a.L
local wZ='simlang.txt'function a.setLang(fe)a.ru=fe
if a.Map then a.Map.forget()end
if ctx and ctx.storage then pcall(function()ctx.storage:write(wZ,fe and'ru'or'en')end)end
s.page=1
end
local function fw()local e=ctx and ctx.budget;if e and e.extend then pcall(e.extend,e)end end
local function n7(a0,pL)if not(ctx and ctx.after)then return false end
local Y,n,u=pcall(function()return ctx:after(pL or 30,a0)end)return Y and n~=false and not u
end
function a.relief()if a.Map then a.Map.forget()end
if a.TownArt then a.TownArt.forget()end
if a.House then a.House.forget()end
a.coldTrim(0)a.collect()end
function a.short(be)return be and tostring(be):find('not enough memory',1,true)end
function a.again(ca,a0)local Y,be=a.Log.call(ca,a0)if Y or not a.short(be)then return Y,be end
a.relief()return a.Log.call(ca,a0)
end
local tD
local function pP()local ap=s.stack[#s.stack]local bV=ap and s.heavy[ap[1]]if bV then return bV()end
end
local aw=false
local nS=false
local function vC()if aw then return end
local function cW()aw=false
if s.busy then return end
local dT,eC,kq=pP()
if not dT then return end
if not kq or kq=='now'then s.prepare();s.redraw();return end
fw()a.room()local Y,be=a.Log.call('timer '..tostring(eC),dT)if Y and kq=='spare'then
if pP()then vC()end
return
end
if not Y then
if a.short(be)then a.relief();s.prepare()else a.err=be;a.note(tostring(be))end
s.redraw()elseif pP()then vC()else s.redraw()end
end
aw=true
if not n7(cW,60)then cW()end
end
function s.prepare()if s.busy then return end
local dT,eC,kq=pP()if kq=='now'and not nS then
local Y,be=a.again('make '..tostring(s.stack[#s.stack][1]),dT)
if not Y then a.err=be;a.note(tostring(be));return end
dT,eC,kq=pP()end
if not dT then return end
if kq and kq~='now'then return vC()end
local function cW()fw()if not s.busy then return end
local Y,be=a.Log.call('timer '..tostring(eC),dT)
s.busy,s.busyGo=nil,nil
if not Y and a.short(be)and not tD then tD=true;a.relief();s.prepare();s.redraw();return end
if Y then tD=nil end
if not Y then a.err=be;a.note(tostring(be))else
s.prepare()if s.busy==eC then return end
end
s.redraw()end
s.busy,s.busyGo=eC,cW
if not n7(cW)then cW()end
end
function a.begin(da,sc,aA,Ak,cN,pN)local cm=(ctx and ctx.clock and ctx.clock.millis and math.tointeger(ctx.clock:millis()//1)or 1)%1000000+da
if cN and cN~=''then cm=tonumber(cN)+da*1000000 end
J.size(a.Create and a.Create.size)
a.prepareSave()local bL=J.make(cm,da,pN)s.home('gen',20)local function gN()local q=a.st
q.level=a.Create.level or 2
local gb={}for z,c in ipairs(q.towns)do gb[#gb+1]={z,y.pop(c)}end
table.sort(gb,function(i,e)return i[2]<e[2]end)
local z=sc==3 and 1 or sc==2 and gb[#gb*3//4][1]or gb[#gb//4][1]if Ak and a.Story then a.Story.begin(Ak,aA);a.Create.p=nil
else
E.new(z,aA)local a5=E.age()if a5==17 then a.news({'37R','37R'},z,y.pair(q.towns[z]))
else a.news({'37S','37S'},z,y.pair(q.towns[z]))end
end
a.TownArt.forget();a.Map.forget();a.Map.center,a.Map.sel,a.Map.trace,a.Map.pin=nil,nil,nil,nil
a.fire('begin')a.save()s.home('hero')
if a.Story then a.Story.tick()end
end
local oL,yW=false,a.memKB()local cW
local function qg()if not oL or a.genTap~=qg then return end
oL=false
local Y,be=a.Log.call('generation',cW)if not Y then
oL,bL,a.genTap,a.st=false,nil,nil,nil
a.err=be
s.home('start')a.note(tostring(be))s.redraw()end
end
cW=function()while bL do
fw()local bm=bL()if bm==0 then
bL,a.genTap=nil,nil
a.collect()gN()break
end
if a.memKB()>yW+96 then
a.collect()yW=a.memKB()end
s.stack[1][2]=bm
oL=n7(qg)if oL then break end
end
s.redraw()end
a.genTap,oL=qg,true
if not n7(qg)then qg()end
end
function on_load(o)ctx=o or ctx
local en=a.Log.clock()a.measure()local Y,l=pcall(function()return ctx.storage:read(wZ)end)a.ru=Y and type(l)=='string'and l:match('^ru')~=nil
a.Log.start()s.home('start')a.Log.took('open',en)end
function on_draw(i,e)local t=e or i
local en,Z=a.Log.clock(),s.stack[#s.stack]a.Log.counted()fw()local function AF()if not s.busy then s.prepare()end end
nS=true
local Y,be=a.again('prepare',AF)
if Y then Y,be=a.again('draw',function()AF();s.draw(t)end)end
nS=false
if not Y then t:clear(0);pcall(function()t:text(8,8,'ERR',{font=s.font(20)});t:text_box(8,40,464,700,tostring(be),{font=s.font(16)})end);a.err=be end
a.Log.frame(Z and Z[1]or'-',en)
end
local rj,rk
function on_input(o,u)if not u then u=o else ctx=o or ctx end
a.Log.counted()fw()local bQ=true
local Y,be=a.Log.call('input',function()if u.type=='key'then
if u.phase and u.phase~=(u.key=='back'and'up'or'down')then return end
bQ=s.key(u.key)
if bQ==false and u.key=='back'then return end
elseif u.type=='pointer'and u.phase=='down'then rj,rk=u.x or 0,u.y or 0;return
elseif u.type=='pointer'and u.phase=='up'or u.type=='touch'then
local h,m=u.x or 0,u.y or 0
local ay,w=h-(rj or u.down_x or h),m-(rk or u.down_y or m)
rj,rk=nil,nil
if a.genTap then a.genTap()elseif s.busy then s.busyGo()elseif not s.swipe(ay,w)then s.tap(h,m)end
else
if u.phase=='cancel'then rj,rk=nil,nil end
return
end
if a.Story and a.st and a.st.hero then a.Story.tick();if a.Scene then a.Scene.tick()end end
s.prepare()s.redraw()end)if not Y then a.err=be;a.note(tostring(be));s.redraw()end
return bQ
end
function on_tick()end
function on_resume()s.redraw()end
function on_leave()a.Log.counted()local Y=not(a.st and a.st.hero)or a.st.hero.dead or a.save()a.Log.leave()
return Y
end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,G,y,s,ag,E=a.L,a.T,a.Town,a.U,a.K,a.Hero
local V,P,M=a.clamp,math.max,math.min
local b6,aZ=a.Hall,a.House
local T={} zZz.T0=T;local aH=zCc(5426);
local DN={{'37T','37T'},{'37U','37U'},{'37V','37V'},{'37W','37W'}}
local xi={2,4,2,5}local sV=zCc(4649);
local cg=zCc(4650);
local f9=zCc(4651);
local vO=zCc(4652);
local aL=zCc(4653);
local vd=zCc(4654);
local ff=zCc(7954);
s.screens.project=zCc(4655)
s.screens.tender=zCc(5427)
local va=zCc(5211);
b6.selfSite=zCc(7955);
local dT=zCc(7956);
s.spotMore[#s.spotMore+1]=zCc(5212)

Sim.coldEnv[4664]=function()return DN,G,V,a,aH,aL,aZ,ag,cg,d,f9,s,sV,vO,vd,xi,y,zZz end
Sim.coldEnv[5176]=function()return a,d,dT,va,y end
Sim.coldEnv[5432]=function()return G,a,aH,aL,ag,b6,cg,d,ff,vd,y,zZz end
Sim.coldEnv[7992]=function()return E,M,V,a,aZ,ag,b6,d,s,vO,va,vd,y,zZz end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local s,d,G,W,U,ab=a.U,a.L,a.Town,a.A,a.Check,a.People
local aM={}a.Career=aM
local tQ={clinic=1,hospital=1,pharmacy=1,police=2,court=2,school=3,college=3,university=3,library=3,plant=4,workshop=4,factory=4,mine=4,sawmill=4,fire=4,paper=5,station=6,depot=6,port=6,bank=7,offices=7,
townhall=8,post=8,market=9,shop=9,store=9,tavern=10,restaurant=10,cafe=10,inn=10,farm=11,fishery=11}local lL=a.data(1902,12,12,nil)
local fm=zCc(3370);
aM.field=fm
aM.spec=zCc(5665);
aM.bonus=zCc(4940);
aM.member=zCc(5423);
aM.support=zCc(7957);
aM.shift=zCc(7958);
local bV=zCc(7959);
W.register('specialize','career',{'38X','38X'},{mins=120,tire=8,test=bV,run=zCc(7960)})local HH={{'38Z','38Z'},{'38a','38a'},{'38b','38b'}}local lA={{'38c','38c'},{'38d','38d'},{'38e','38e'},{'38f','38f'}}
W.register('teamwork','career',{'1QD','1QD'},{mins=60,tire=8,test=zCc(7961),run=zCc(7962)})s.screens.career=zCc(3371)
s.screens.team=zCc(5424)

Sim.coldEnv[3385]=function()return G,U,a,d,fm,lL,s,tQ end
Sim.coldEnv[4921]=function()return aM end
Sim.coldEnv[5433]=function()return HH,a,aM,ab,d,lA,s end
Sim.coldEnv[5689]=function()return fm,lL end
Sim.coldEnv[7993]=function()return U,a,aM,ab,d,fm,lL end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local s,d,G,U,aj=a.U,a.L,a.Town,a.Check,a.Scene
local I={}a.Chains=I
I.list=a.data(1914,15,15,nil)local bD=zCc(4941);
local sY=zCc(2588);
local IL=zCc(2589);
local Ce=zCc(2590);
local gN=zCc(4942);
I.tick=zCc(2591);
a.on('week',I.tick)local o8=zCc(4943);
local ui=zCc(4944);
I.answer=zCc(5121);
local function ga(i2)return{function(i)local u=I.list:get(i.id)
local aX=i2==1 and a.T(u[5+i.stage*2])or d(-13008)return aX..' · '..U.word((U.odds(o8(i,i2))))end,function(i)return I.answer(i,i2)end}end
aj.def('chapter',{t=zCc(5122),
who=function(i)return bD(i.uid)end,x=zCc(5123),o={ga(1),ga(2),{{'3BK','3BK'},function(i)return I.answer(i,3)end}}})s.screens.chapters=zCc(3384)
s.dealsMore[#s.dealsMore+1]={{'37I','37I'},'chapters'}
Sim.coldEnv[2618]=function()return Ce,G,I,IL,U,a,aj,bD,gN,sY end
Sim.coldEnv[3386]=function()return G,I,a,d end
Sim.coldEnv[4922]=function()return G,I,U,a,bD end
Sim.coldEnv[5178]=function()return Ce,I,U,a,d,gN,o8,ui end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local s,d,aZ,G,W=a.U,a.L,a.Hero,a.Town,a.A
local ak={}a.Dashboard=ak
local function dr(aX,HP,cJ)return{aX,function()s.go(HP,cJ)end}end
ak.rows=zCc(2602);
local Bu={{'3Bi','3Bi'},{'3Bj','3Bj'},{'00q','00q'},{'3Bk','3Bk'},{'3Bl','3Bl'},{'3Bm','3Bm'}}
local z1=zCc(3586);
ak.compare=zCc(3606);
s.screens.compare=zCc(3607)
s.screens.city_card=zCc(3587)
s.dealsMore[#s.dealsMore+1]={{'0DK','0DK'},'compare'}
Sim.coldEnv[2619]=function()return G,W,a,d,dr,s end
Sim.coldEnv[3643]=function()return Bu,G,a,aZ,ak,d,s,z1 end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local s,d,W,aZ,G,au=a.U,a.L,a.A,a.Hero,a.Town,a.money
local ah={}a.Funds=ah
local b_={{'3Bx','3Bx'},{'3By','3By'},{'3Bz','3Bz'},{'077','077'},{'3B+','3B+'},{'3B-','3B-'},{'3C0','3C0'},
{'3C1','3C1'},{'3C2','3C2'},{'3C3','3C3'},{'3C4','3C4'},{'1Od','1Od'},{'3C5','3C5'},{'3C6','3C6'},{'3C7','3C7'},{'3C8','3C8'}
}local mB={living=15,hobby=16,biz=13,wages=13,loan=14,interest=14,debt=14,buy_food=4,meal=4,dine=4,snack=4,coffee=4,rent=5,keep=5,fuel=5,house=5,repair=5,doctor=6,ward=6,medicine=6,exam=6,cast=6,cure=6,calldoc=6,medical=6,go=7,trip=7,fare=7,ride=7,tax=8,state=8,estate=8,study=9,enrol=9,project=10,build=10,land=10}
function ah.record(q,go,pi,N,aP)local mu,t1=go=='hero'or go=='bank',pi=='hero'or pi=='bank'local b=q.hero
if not b or mu==t1 or not b.accounts then return end
if a.Bio and aP~='estate'then a.Bio.record(b,mu,N)end
local j=q.day%28+1
local aN=b.accounts[j]
if not aN or aN[1]~=q.day then aN={q.day};b.accounts[j]=aN end
local g=mu and(mB[aP]or 11)or aP=='gig'and 12 or(aP=='wages'or aP=='bonus'or aP=='salary')and 1
or(aP=='profit'or aP=='biz'or aP=='dividend')and 2 or 3
aN[g+1]=(aN[g+1]or 0)+(mu and-N or N)
end
local rI=zCc(3885);
a.on('begin',function()rI(a.st)end)ah.total=zCc(3364);
function ah.signed(k)return(k>0 and'+'or'')..au(k)end
function ah.net(c,fT)local Gf,Ij=aZ.tax(c,fT)return fT-Gf-Ij
end
ah.forecast=zCc(3365);
s.screens.budget=zCc(3366)
s.dealsMore[#s.dealsMore+1]={{'3C9','3C9'},'budget'}
Sim.coldEnv[3388]=function()return G,W,a,aZ,ah,au,b_,d,s end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local s,d,ah=a.U,a.L,a.Family
local I={}a.Household=I
local v0={{{'3CM','3CM'},2,-3,2,{'3CN','3CN'}},{{'3CO','3CO'},5,6,0,{'3CP','3CP'}},
{{'3CQ','3CQ'},3,2,1,{'3CR','3CR'}},{{'3CS','3CS'},4,-5,3,{'3CT','3CT'}},{{'3CU','3CU'},1,-6,0,{'3CV','3CV'}}}
I.style=zCc(7963);
I.grow=zCc(7964);
a.on('week',function()local q=a.st
if q.fam and not q.hero.dead then for B,g in ipairs(q.fam.kids)do I.grow(g)end end
end)s.screens.parenting=zCc(4611)
local qo=zCc(7965);
I.share=zCc(7966);
I.split=zCc(7967);
s.screens.testament=zCc(5429)
s.dealsMore[#s.dealsMore+1]={{'0zo','0zo'},'testament'}
Sim.coldEnv[4669]=function()return I,a,ah,d,s,v0 end
Sim.coldEnv[5437]=function()return I,a,ah,d,qo,s end
Sim.coldEnv[7997]=function()return a,ah,d,qo,v0 end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local s,d,aZ,G=a.U,a.L,a.Hero,a.Town
local I={}a.Legacy=I
local nG=zCc(5124);
local kj={honest={'3Cg','3Cg'},crook={'3Ch','3Ch'},kind={'3Ci','3Ci'},cruel={'3Cj','3Cj'},
brave={'3Ck','3Ck'},coward={'3Cl','3Cl'},generous={'3Cm','3Cm'},greedy={'3Cn','3Cn'},diligent={'3Co','3Co'},lazy={'3Cp','3Cp'},careful={'3Cq','3Cq'},reckless={'3Cr','3Cr'},
loyal={'3Cs','3Cs'},faithless={'3Ct','3Ct'},modest={'3Cu','3Cu'},vain={'3Cv','3Cv'}}I.deed=zCc(5125);
s.screens.deeds=zCc(3622)
local gh=zCc(4398);
function I.loss(b,g,k)b.damage=b.damage or{}b.damage[g]=(b.damage[g]or 0)+k
end
local function bU(b,g)b.exposure=b.exposure or{}b.exposure[g]=(b.exposure[g]or 0)+1
end
a.on('night',function(ca)
local b=a.st.hero
if ca=='street'then bU(b,'street')end
if b.food==0 then bU(b,'hungry')end
if b.ill then bU(b,'ill')end
if b.mood<15 then bU(b,'low')end
end)local uZ={{'0GZ','0GZ'},{'0Ga','0Ga'},{'0Gb','0Gb'}}s.bare.mortality=true
s.screens.mortality=zCc(4399)
local sA=zCc(4392);
local oo=zCc(7968);
I.project=zCc(7969);
I.site=zCc(7970);
I.dispatch=zCc(7971);
I.article=zCc(7972);
function I.anniversary()local q=a.st
for B,c in ipairs(q.towns)do
if c.chron then
for B,n in ipairs(c.chron)do
if not n.follow and q.day-n.day>=336 then
n.follow,n.people,n.elapsed=sA(a.Civic.scales(c)),G.pop(c),q.day-n.day
I.dispatch({day=q.day,town=c.id,id=n.id,who=n.who,elapsed=n.elapsed,pop=n.pop,people=n.people,after=n.after,follow=n.follow})
a.Press.note('life',{'3D7','3D7'},
0,G.pair(c),a.Civic.projectName(n.id),n.who,n.elapsed,n.pop,n.people,table.concat(n.follow,' / '))end
end
end
end
end
a.on('week',I.anniversary)local da=zCc(7973);
s.screens.local_history=zCc(4393)
I.bequeath=zCc(7974);
local AS={{'3DG','3DG'},{'3DH','3DH'},{'3DI','3DI'},{'3DJ','3DJ'},{'3DK','3DK'}}s.screens.legacy=zCc(4370)
s.dealsMore[#s.dealsMore+1]={{'2Sn','2Sn'},'legacy'}

Sim.coldEnv[3646]=function()return G,a,d,kj end
Sim.coldEnv[4414]=function()return AS,G,a,aZ,d,da,gh,s,sA,uZ end
Sim.coldEnv[5182]=function()return a,nG end
Sim.coldEnv[7998]=function()return G,a,aZ,d,nG,oo,sA end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,s,aZ=a.L,a.U,a.Hero
local aT={}a.Living=aT
local rL={{{'3DO','3DO'},35,{'3DP','3DP'}},{{'3DQ','3DQ'},20,{'3DR','3DR'}},{{'3DS','3DS'},30,{'3DT','3DT'}},
{{'3DU','3DU'},42,{'3DV','3DV'}},{{'3DW','3DW'},24,{'3DX','3DX'}},{{'3DY','3DY'},48,{'3DZ','3DZ'}},{{'3Da','3Da'},25,{'3Db','3Db'}},
{{'3Dc','3Dc'},65,{'3Dd','3Dd'}}}local uj=zCc(3119);
local function c3(j,k)return a.px(rL[j][2]*(k==2 and 3 or k))end
aT.quote=zCc(3367);
aT.fare=zCc(5441);
aT.week=zCc(2592);
a.on('week',aT.week)s.screens.living=zCc(4390)
s.dealsMore[#s.dealsMore+1]={{'1Q+','1Q+'},'living'}

Sim.coldEnv[2623]=function()return a,aZ,c3,rL,uj end
Sim.coldEnv[3135]=function()return a end
Sim.coldEnv[3391]=function()return a,c3,rL,uj end
Sim.coldEnv[4415]=function()return a,aT,c3,d,rL,s,uj end
Sim.coldEnv[5439]=function()return a end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local s,d,ab,W,G=a.U,a.L,a.People,a.A,a.Town
local V,M,P=a.clamp,math.min,math.max
local I={}a.Memory=I
local aK={assisted={{'3Dl','3Dl'},38,{gr=4,tr=3}},studyGroup={{'3Dm','3Dm'},40,{tr=6,rp=6}},
guide={{'3Dn','3Dn'},65,{tr=8,rp=5}},partners={{'3Do','3Do'},80,{tr=15,rp=10}},help={{'3Dp','3Dp'},60,{gr=20,tr=5}},loan={{'3Dq','3Dq'},50,{gr=10}},paid={{'3Dr','3Dr'},40,{tr=15}},refuse={{'3Ds','3Ds'},50,{rs=15,tr=-5}},
doctor={{'19C','19C'},70,{gr=15,rp=5}},saved={{'3Dt','3Dt'},95,{gr=40,rp=20,tr=10}},betray={{'3Ct','3Ct'},90,{rs=40,tr=-30}},threat={{'3Du','3Du'},70,{fe=30,rs=15}},study={{'3Dv','3Dv'},90,{gr=35,rp=10,tr=10}},taught={{'3Dw','3Dw'},80,{gr=20,rp=20}},
witness={{'3Dx','3Dx'},90,{rp=-20,fe=10}},wronged={{'3Dy','3Dy'},70,{rs=25}},stood={{'3Dz','3Dz'},75,{gr=20,rp=15,tr=10}},rescue={{'3D+','3D+'},70,{gr=20,rp=10}},
kept={{'3D-','3D-'},60,{tr=15,gr=5}},broke={{'3E0','3E0'},70,{tr=-25,rs=20}},}I.KIND=aK
local aX=zCc(7975);
function I.last(f)return f.mem and f.mem[#f.mem]end
I.feel=zCc(5126);
I.remember=zCc(5127);
local jt=zCc(7976);
W.register('help_friend','people',{'3E1','3E1'},{
mins=30,test=zCc(7977),run=zCc(7978)})W.register('pay_school','people',{'3E6','3E6'},{mins=30,test=zCc(7979),run=zCc(7980)})I.atPlot=zCc(5675);
local bs=zCc(2603);
local GI=zCc(7981);
I.week=zCc(2593);
a.on('week',I.week)local tb={'hospital','clinic','school','university','offices','paper','court'}a.on('year',zCc(7982))local EB=ab.chance
ab.chance=zCc(4114);
I.meet=zCc(7983);
local CI={{'tr',{'1fo','1fo'}},{'rp',{'1zi','1zi'}},{'gr',{'3EH','3EH'}},{'fe',{'3EI','3EI'}},{'rs',{'3EJ','3EJ'}}}
local GC=zCc(7984);
s.personMore[#s.personMore+1]=zCc(7985)
I.id=zCc(2594);
I.protected=zCc(7986);

Sim.coldEnv[2624]=function()return G,GI,I,M,a,aK,aX,ab,bs end
Sim.coldEnv[4160]=function()return EB,V,a end
Sim.coldEnv[5184]=function()return I,V,a,aK end
Sim.coldEnv[5696]=function()return I,a end
Sim.coldEnv[8000]=function()return CI,G,GC,I,M,P,a,aK,aX,ab,bs,d,jt,s,tb end
end

end}
