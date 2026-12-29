return{function(...)
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,G,y,s,ag,E=a.L,a.T,a.Town,a.U,a.K,a.Hero
local X,N=a.clamp,math.max
local ca={}a.Hall=ca
local aL=a.data(1889,3,3,nil)ca.KIND=aL
local DK=a.data(1892,3,3,nil)local hG=zCc(7759);
ca.crews=hG
ca.crewName=zCc(7760);
ca.fame=zCc(7761);
ca.price=zCc(7762);
ca.done=zCc(7763);
ca.late=zCc(7764);
ca.skimp=zCc(7765);
local of=zCc(5205);
local le=zCc(5206);
ca.payer=le
ca.mayorHere=of
local lg=zCc(7766);
ca.purse=lg
local bA=zCc(7767);
ca.acc=bA
local qa=zCc(5391);
ca.razeCost=qa
ca.canRaze=zCc(7768);
a.on('week',zCc(2586))local vH=zCc(7769);
local sn=zCc(7770);
ca.razing=zCc(5207);
a.on('week',function()local q=a.st
if not q or not q.towns then return end
for B,c in ipairs(q.towns)do
if c.rz then
for j,n in pairs(c.rz)do
n[1]=n[1]-1
if n[1]<=0 then
c.rz[j]=nil
local g=y.at(c,j)c.plots[j]=n[4]and 2<<16 or 0
y.touch(c)ca.done(hG(c)[n[2]]or hG(c)[3],n[3])if g then a.news({'35N','35N'},c.id,g.name)end
end
end
if not next(c.rz)then c.rz=nil end
end
end
end)ca.panel=zCc(4188);
ca.crewRows=zCc(7771);
s.screens.crew=zCc(3614)
local bK={} zZz.bK0=bK;
local function f8()return{{'h',d(-12657)}}end
s.screens.repair=zCc(4658)
local oz={} zZz.oz1=oz;s.screens.hall_raze=zCc(3918)
s.spotMore[#s.spotMore+1]=zCc(5208)

Sim.coldEnv[2612]=function()return a,aL,bA,ca,hG,lg,y end
Sim.coldEnv[3636]=function()return DK,E,G,X,a,aL,ca,d,hG,y end
Sim.coldEnv[3892]=function()return G,a,ca,d,f8,hG,qa,s,sn,vH,y,zZz end
Sim.coldEnv[4148]=function()return G,a,ca,d,le,s,y end
Sim.coldEnv[4660]=function()return G,N,X,a,aL,ca,d,f8,hG,le,lg,y,zZz end
Sim.coldEnv[5172]=function()return a,ca,d,le,of,qa,s,y end
Sim.coldEnv[5428]=function()return N,y end
Sim.coldEnv[7732]=function()return G,N,X,a,aL,ag,bA,ca,d,hG,le,lg,of,qa,s,vH,y end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,ah,ag,J,y,E,s=a.L,a.F,a.K,a.W,a.Town,a.Hero,a.U
local X,M,N,bi=a.clamp,math.min,math.max,a.hash
local jg={}a.Life=jg
local uk=zCc(3629);
jg.drivers=uk
local function g4()local q=a.st
if not q or not q.hero then return end
q.px,q.wx=q.px or 10000,q.wx or 10000
local i=uk()local v=q.px*i//48000
if v==0 and i>0 and bi(q.seed,q.day,9801)%48000<q.px*i%48000 then v=1 end
q.px=X(q.px+v,5000,90000)local d1=q.px-q.wx
q.wx=q.wx+(d1>0 and(d1+11)//12 or d1<0 and d1//24 or 0)end
a.on('week',g4)a.on('year',zCc(7772))jg.pct=zCc(3630);
local oP=y.wage
function y.wage(c,aM)return a.wx(oP(c,aM))end
local D8=4
local function bT(c,j)
local v,o=(j-1)//36,(j-1)%36
local h,m=o%6,o//6
local w=0
for b5=-1,1 do
for bY=-1,1 do
local eT,cZ=h+bY,m+b5
if(bY~=0 or b5~=0)and eT>=0 and eT<6 and cZ>=0 and cZ<6 then
local g,f=y.at(c,v*36+cZ*6+eT+1)if g then
if y.condOf(f)==0 or y.stageOf(f)==2 then w=w-3
elseif y.stageOf(f)==0 then
if g.id=='park'then w=w+8
elseif g.cat=='prod'then w=w-(g.jobs>=40 and 8 or 4)elseif g.cat=='fun'or ag.retail(g)then w=w+2 end
end
end
end
end
end
return X(w,-24,20)end
local function Ag(j)local v,o=(j-1)//36,(j-1)%36
if v>0 then return-D8*v end
local n=math.abs(2*(o//6)-5)+math.abs(2*(o%6)-5)
return n<=2 and 15 or n<=4 and 8 or n<=6 and 3 or 0
end
local wd=zCc(3132);
jg.townPart=wd
function y.spot(c,j)if not(a.st and j and c.plots[j])then return 100 end
local bQ=a.st.day//7
local Bs=y.scan(c)
local o=Bs.spot
if not o or o.w~=bQ then o={w=bQ,town=wd(c)};Bs.spot=o end
local w=o[j]if not w then
local v=y.wardOf(j)if not o[-v]then o[-v]=(a.Civic.wardInfo(c,v).prestige-5)*2 end
w=X(100+Ag(j)+bT(c,j)+o.town+o[-v],40,165)o[j]=w
end
return w
end
jg.why=zCc(5209);
local vM=y.rent
function y.rent(c,g,j)
local w=vM(c,g,j)if not j then return w end
local f1=y.spot(c,j)return w*f1//100
end
a.on('week',zCc(2587))function jg.fuel(b)local ae=b.home
if not ae or not ae.own or b.dead or b.jail or b.army or not a.winter()then return 0 end
local c=a.st.towns[ae.town]local g=c and y.at(c,ae.plot)return g and a.px(100+M(g.cap,30)*8)or 0
end
a.on('week',function()
local b=a.st and a.st.hero
local O=b and jg.fuel(b)or 0
if O==0 then return end
local c=a.st.towns[b.home.town]local eg=M(O,b.cash)if eg>0 then a.pay('hero',{c.id,'biz'},eg,'fuel')end
if eg<O then b.mood=N(0,b.mood-6);a.news({'36L','36L'},0)end
end)local yR=s.screens.era
if yR then
s.screens.era=zCc(3631)
end

Sim.coldEnv[2613]=function()return J,X,a,bi,y end
Sim.coldEnv[3125]=function()return a end
Sim.coldEnv[3637]=function()return a,ah,d,jg,uk,yR end
Sim.coldEnv[5173]=function()return Ag,a,bT,d,wd,y end
Sim.coldEnv[7733]=function()return a,jg end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,s,V,aX,aa,U=a.L,a.U,a.A,a.Hero,a.People,a.Check
local I={}a.Archive=I
local b2={{'36Q','36Q'},{'36R','36R'},{'36S','36S'},{'36T','36T'},{'36U','36U'},{'36V','36V'}}
local me={75,350,270,180,20,10}local dI={{'36W','36W'},{'36X','36X'},{'36Y','36Y'},{'36Z','36Z'}}I.keep=zCc(7773);
I.inherit=zCc(7774);
local o8=zCc(7775);
local bE=zCc(7776);
local function c4(j)return a.px(me[j])end
V.register('souvenir','archive',{'36b','36b'},{mins=20,
test=zCc(7777),run=zCc(7937)})local yq=zCc(7938);
s.screens.keeps=zCc(4354)
s.screens.keepsake=zCc(4355)
a.Scene.def('bundle',{t={'36m','36m'},x=zCc(7939),
o={{{'36o','36o'},zCc(7940),can=zCc(7941)},
{{'36r','36r'},zCc(7942),can=zCc(7943)},{{'36u','36u'},zCc(7944)}}})local IY={'speech','talk','money','med','law','cook','eng','surv'}local function fw(j)return IY[j-47]end
local Io=zCc(5160);
V.register('shelve','archive',{'36w','36w'},{home=true,mins=10,test=zCc(7945),run=zCc(7946)})V.register('studybook','archive',{'36z','36z'},{home=true,mins=90,tire=6,once=true,test=zCc(7947),run=zCc(7948)})local zK=zCc(7949);
V.register('booktalk','archive',{'370','370'},{mins=45,tire=3,once=true,test=zCc(7950),run=zCc(7951)})s.screens.shelf=zCc(5161)
s.personMore[#s.personMore+1]=zCc(7952)
I.rows=zCc(3139);
a.on('week',function()local q,b=a.st,a.st.hero
if b.dead or b.jail or b.army or q.way then return end
if q.mil and q.mil.vet and(q.mil.vet.m or 0)>0 then I.keep(4)end
if q.day%28~=0 or not b.keeps or b.home or a.Scene.waiting()>0 or not a.Town.rail(aX.town())then return end
if a.hash(q.seed,q.day,94)%12~=0 then return end
for j=1,#b2 do
if o8(b,j)then
local i={i=j}for B,f in ipairs(b.pp)do if f.rel>=40 and f.town==b.town then i.uid=a.Memory.id(f);break end end
a.Scene.push('bundle',i);break
end
end
end)
Sim.coldEnv[3126]=function()return d,s end
Sim.coldEnv[4406]=function()return a,aa,b2,d,dI,o8,s,yq end
Sim.coldEnv[5174]=function()return Io,U,a,aX,d,fw,s end
Sim.coldEnv[7734]=function()return a,b2,bE,c4,d,o8 end
Sim.coldEnv[7990]=function()return U,V,a,aX,aa,b2,bE,c4,d,fw,o8,s,zK end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,s,aX,G,V=a.L,a.U,a.Hero,a.Town,a.A
local I={}a.Bio=I
function I.record(b,mA,O)local r=a.st.wk
local n=r and(r.pending or(r.rem or 0)>0 and r.report)if n and b==a.st.hero then
local K=mA and'outflow'or'inflow'if not r.pending then K='pause'..K end
n[K]=(n[K]or 0)+O
end
local g=mA and'spentLife'or'earnedLife'local w=b[g]or{0,0}local cX=w[2]+O%100000000
w[1],w[2]=w[1]+O//100000000+cX//100000000,cX%100000000
b[g]=w
end
local at=zCc(3340);
I.post=zCc(3883);
local rM=zCc(3884);
I.init=rM
a.on('begin',function()rM(a.st);I.post(a.st.hero)end)I.event=zCc(4640);
local w7=a.data(1895,0,7,"|story:01|home:02|wed:03|kid:04|grand:05|mayor:06|opus:07")local gl=zCc(7953);
I.mile=zCc(7954);
I.miles=zCc(7955);
local function aO(e,go,fA,w)e[#e+1]={'r',d(go,fA),tostring(w)}end
s.screens.biography=zCc(3341)
local yE=zCc(4620);
I.speed=zCc(7956);
function I.adjust()
local b,q=a.st.hero,a.st
if not b or b.dead or b.jail or b.army or q.way then return end
if not b.home or b.home.town~=b.town or b.homeDay==q.day then return end
b.homeDay=q.day
if b.settled~=b.town then
b.settled,b.adjust=b.town,56
a.news({'37L','37L'},0,G.pair(aX.town()))
end
if(b.adjust or 0)>0 then
b.adjust=math.max(0,b.adjust-I.speed(b))if b.adjust==0 then
a.Mind.change(b,-10);a.Self.fame(b.town,2)a.news({'37M','37M'},0,G.pair(aX.town()))elseif q.day%7==0 then a.Mind.change(b,5)end
end
if q.day%28~=0 then return end
local p=yE(b)if p.clean<=3 then aX.fx({clean=-6})elseif p.clean>=8 then aX.fx({clean=5})end
if p.safe<=3 then a.Mind.change(b,4)end
if p.prestige>=7 and#b.pp<a.People.MAX()then a.People.chance(aX.town(),b.home.plot,35)end
end
a.on('night',I.adjust)I.penalty=zCc(5673);
V.register('neighbours','relocate',{'37N','37N'},{home=true,once=true,mins=60,tire=6,run=zCc(4113)})I.rows=zCc(4103);

Sim.coldEnv[3383]=function()return G,a,aO,aX,at,d,s end
Sim.coldEnv[3895]=function()return G,a end
Sim.coldEnv[4151]=function()return I,a,d,s,yE end
Sim.coldEnv[4663]=function()return G,a,aX end
Sim.coldEnv[7991]=function()return a,gl,w7 end
end
do
local a=Sim
local s,J,E,y,d=a.U,a.W,a.Hero,a.Town,a.L
local w3='simlang.txt'function a.setLang(go)a.ru=go
if a.Map then a.Map.forget()end
if ctx and ctx.storage then pcall(function()ctx.storage:write(w3,go and'ru'or'en')end)end
s.page=1
end
local function fy()local e=ctx and ctx.budget;if e and e.extend then pcall(e.extend,e)end end
local function oc(a0,pU)if not(ctx and ctx.after)then return false end
local W,n,u=pcall(function()return ctx:after(pU or 30,a0)end)return W and n~=false and not u
end
function a.relief()if a.Map then a.Map.forget()end
if a.TownArt then a.TownArt.forget()end
if a.House then a.House.forget()end
a.coldTrim(0)a.collect()end
function a.short(a6)return a6 and tostring(a6):find('not enough memory',1,true)end
function a.again(b9,a0)local W,a6=a.Log.call(b9,a0)if W or not a.short(a6)then return W,a6 end
a.relief()return a.Log.call(b9,a0)
end
local tG
local function pY()local al=s.stack[#s.stack]local bX=al and s.heavy[al[1]]if bX then return bX()end
end
local aw=false
local nX=false
local function vG()if aw then return end
local function cW()aw=false
if s.busy then return end
local d_,eH,kx=pY()
if not d_ then return end
if not kx or kx=='now'then s.prepare();s.redraw();return end
fy()a.room()local W,a6=a.Log.call('timer '..tostring(eH),d_)if W and kx=='spare'then
if pY()then vG()end
return
end
if not W then
if a.short(a6)then a.relief();s.prepare()else a.err=a6;a.note(tostring(a6))end
s.redraw()elseif pY()then vG()else s.redraw()end
end
aw=true
if not oc(cW,60)then cW()end
end
function s.prepare()if s.busy then return end
local d_,eH,kx=pY()if kx=='now'and not nX then
local W,a6=a.again('make '..tostring(s.stack[#s.stack][1]),d_)
if not W then a.err=a6;a.note(tostring(a6));return end
d_,eH,kx=pY()end
if not d_ then return end
if kx and kx~='now'then return vG()end
local function cW()fy()if not s.busy then return end
local W,a6=a.Log.call('timer '..tostring(eH),d_)
s.busy,s.busyGo=nil,nil
if not W and a.short(a6)and not tG then tG=true;a.relief();s.prepare();s.redraw();return end
if W then tG=nil end
if not W then a.err=a6;a.note(tostring(a6))else
s.prepare()if s.busy==eH then return end
end
s.redraw()end
s.busy,s.busyGo=eH,cW
if not oc(cW)then cW()end
end
function a.begin(dd,sg,aA,Az,cN,pW)local co=(ctx and ctx.clock and ctx.clock.millis and math.tointeger(ctx.clock:millis()//1)or 1)%1000000+dd
if cN and cN~=''then co=tonumber(cN)+dd*1000000 end
J.size(a.Create and a.Create.size)
a.prepareSave()local bM=J.make(co,dd,pW)s.home('gen',20)local function gP()local q=a.st
q.level=a.Create.level or 2
local gc={}for z,c in ipairs(q.towns)do gc[#gc+1]={z,y.pop(c)}end
table.sort(gc,function(i,e)return i[2]<e[2]end)
local z=sg==3 and 1 or sg==2 and gc[#gc*3//4][1]or gc[#gc//4][1]if Az and a.Story then a.Story.begin(Az,aA);a.Create.p=nil
else
E.new(z,aA)local a5=E.age()if a5==17 then a.news({'37R','37R'},z,y.pair(q.towns[z]))
else a.news({'37S','37S'},z,y.pair(q.towns[z]))end
end
a.TownArt.forget();a.Map.forget();a.Map.center,a.Map.sel,a.Map.trace,a.Map.pin=nil,nil,nil,nil
a.fire('begin')a.save()s.home('hero')
if a.Story then a.Story.tick()end
end
local oQ,y3=false,a.memKB()local cW
local function qp()if not oQ or a.genTap~=qp then return end
oQ=false
local W,a6=a.Log.call('generation',cW)if not W then
oQ,bM,a.genTap,a.st=false,nil,nil,nil
a.err=a6
s.home('start')a.note(tostring(a6))s.redraw()end
end
cW=function()while bM do
fy()local bp=bM()if bp==0 then
bM,a.genTap=nil,nil
a.collect()gP()break
end
if a.memKB()>y3+96 then
a.collect()y3=a.memKB()end
s.stack[1][2]=bp
oQ=oc(qp)if oQ then break end
end
s.redraw()end
a.genTap,oQ=qp,true
if not oc(qp)then qp()end
end
function on_load(o)ctx=o or ctx
local et=a.Log.clock()a.measure()a.Fit.start()local W,l=pcall(function()return ctx.storage:read(w3)end)
a.ru=W and type(l)=='string'and l:match('^ru')~=nil
a.Log.start()s.home('start')a.Log.took('open',et)end
function on_draw(i,e)local zk=e or i
local t=a.Fit.on(zk)local et,Z=a.Log.clock(),s.stack[#s.stack]a.Log.counted()fy()local function AU()if not s.busy then s.prepare()end end
nX=true
local W,a6=a.again('prepare',AU)if W then W,a6=a.again('draw',function()AU();s.draw(t)end)end
nX=false
if not W then t:clear(0);pcall(function()t:text(8,8,'ERR',{font=s.font(20)});t:text_box(8,40,464,700,tostring(a6),{font=s.font(16)})end);a.err=a6 end
a.Fit.close(zk)a.Log.frame(Z and Z[1]or'-',et)end
local nW,po
function on_input(o,u)if not u then u=o else ctx=o or ctx end
a.Log.counted()fy()local bR=true
local W,a6=a.Log.call('input',function()if u.type=='key'then
if u.phase and u.phase~=(u.key=='back'and'up'or'down')then return end
bR=s.key(u.key)if bR==false and u.key=='back'then return end
elseif u.type=='pointer'and u.phase=='down'then nW,po=a.Fit.touch(u.x or 0,u.y or 0);return
elseif u.type=='pointer'and u.phase=='up'or u.type=='touch'then
local h,m=a.Fit.touch(u.x or 0,u.y or 0)
if not nW and u.down_x then nW,po=a.Fit.touch(u.down_x,u.down_y or u.y or 0)end
local ay,w=h-(nW or h),m-(po or m)nW,po=nil,nil
if a.genTap then a.genTap()elseif s.busy then s.busyGo()elseif not s.swipe(ay,w)then s.tap(h,m)end
else
if u.phase=='cancel'then nW,po=nil,nil end
return
end
if a.Story and a.st and a.st.hero then a.Story.tick();if a.Scene then a.Scene.tick()end end
s.prepare()s.redraw()end)if not W then a.err=a6;a.note(tostring(a6));s.redraw()end
return bR
end
function on_tick()end
function on_resume()s.redraw()end
function on_leave()
a.Log.counted()local W=not(a.st and a.st.hero)or a.st.hero.dead or a.save()a.Log.leave()return W
end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,G,y,s,ag,E=a.L,a.T,a.Town,a.U,a.K,a.Hero
local X,N,M=a.clamp,math.max,math.min
local ca,aX=a.Hall,a.House
local T={} zZz.T0=T;local aH=zCc(5426);
local D4={{'37T','37T'},{'37U','37U'},{'37V','37V'},{'37W','37W'}}
local xn={2,4,2,5}local sZ=zCc(4649);
local ci=zCc(4650);
local gb=zCc(4651);
local vS=zCc(4652);
local aM=zCc(4653);
local vh=zCc(4654);
local fi=zCc(7957);
s.screens.project=zCc(4655)
s.screens.tender=zCc(5427)
local ve=zCc(5210);
ca.selfSite=zCc(7958);
local d_=zCc(7959);
s.spotMore[#s.spotMore+1]=zCc(5211)

Sim.coldEnv[4665]=function()return D4,G,X,a,aH,aM,aX,ag,ci,d,gb,s,sZ,vS,vh,xn,y,zZz end
Sim.coldEnv[5177]=function()return a,d,d_,ve,y end
Sim.coldEnv[5433]=function()return G,a,aH,aM,ag,ca,ci,d,fi,vh,y,zZz end
Sim.coldEnv[7993]=function()return E,M,X,a,aX,ag,ca,d,s,vS,ve,vh,y,zZz end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local s,d,G,V,U,aa=a.U,a.L,a.Town,a.A,a.Check,a.People
local aN={}a.Career=aN
local tT={clinic=1,hospital=1,pharmacy=1,police=2,court=2,school=3,college=3,university=3,library=3,plant=4,workshop=4,factory=4,mine=4,sawmill=4,fire=4,paper=5,station=6,depot=6,port=6,bank=7,offices=7,
townhall=8,post=8,market=9,shop=9,store=9,tavern=10,restaurant=10,cafe=10,inn=10,farm=11,fishery=11}local lR=a.data(1902,12,12,nil)
local fp=zCc(3370);
aN.field=fp
aN.spec=zCc(5664);
aN.bonus=zCc(4941);
aN.member=zCc(5423);
aN.support=zCc(7960);
aN.shift=zCc(7961);
local bX=zCc(7962);
V.register('specialize','career',{'38X','38X'},{mins=120,tire=8,test=bX,run=zCc(7963)})local H0={{'38Z','38Z'},{'38a','38a'},{'38b','38b'}}local lH={{'38c','38c'},{'38d','38d'},{'38e','38e'},{'38f','38f'}}
V.register('teamwork','career',{'1QD','1QD'},{mins=60,tire=8,test=zCc(7964),run=zCc(7965)})s.screens.career=zCc(3371)
s.screens.team=zCc(5424)

Sim.coldEnv[3386]=function()return G,U,a,d,fp,lR,s,tT end
Sim.coldEnv[4922]=function()return aN end
Sim.coldEnv[5434]=function()return H0,a,aN,aa,d,lH,s end
Sim.coldEnv[5690]=function()return fp,lR end
Sim.coldEnv[7994]=function()return U,a,aN,aa,d,fp,lR end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local s,d,G,U,aj=a.U,a.L,a.Town,a.Check,a.Scene
local I={}a.Chains=I
I.list=a.data(1914,15,15,nil)local bE=zCc(4942);
local s1=zCc(2588);
local I4=zCc(2589);
local Cu=zCc(2590);
local gP=zCc(4943);
I.tick=zCc(2591);
a.on('week',I.tick)local pf=zCc(4944);
local um=zCc(4945);
I.answer=zCc(5121);
local function f0(i6)return{function(i)local u=I.list:get(i.id)
local aY=i6==1 and a.T(u[5+i.stage*2])or d(-13008)return aY..' · '..U.word((U.odds(pf(i,i6))))end,function(i)return I.answer(i,i6)end}end
aj.def('chapter',{t=zCc(5122),
who=function(i)return bE(i.uid)end,x=zCc(5123),o={f0(1),f0(2),{{'3BK','3BK'},function(i)return I.answer(i,3)end}}})s.screens.chapters=zCc(3384)
s.dealsMore[#s.dealsMore+1]={{'37I','37I'},'chapters'}
Sim.coldEnv[2619]=function()return Cu,G,I,I4,U,a,aj,bE,gP,s1 end
Sim.coldEnv[3387]=function()return G,I,a,d end
Sim.coldEnv[4923]=function()return G,I,U,a,bE end
Sim.coldEnv[5179]=function()return Cu,I,U,a,d,gP,pf,um end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local s,d,aX,G,V=a.U,a.L,a.Hero,a.Town,a.A
local ak={}a.Dashboard=ak
local function dv(aY,H8,cJ)return{aY,function()s.go(H8,cJ)end}end
ak.rows=zCc(2602);
local BK={{'3Bi','3Bi'},{'3Bj','3Bj'},{'00q','00q'},{'3Bk','3Bk'},{'3Bl','3Bl'},{'3Bm','3Bm'}}
local Af=zCc(3586);
ak.compare=zCc(3606);
s.screens.compare=zCc(3607)
s.screens.city_card=zCc(3587)
s.dealsMore[#s.dealsMore+1]={{'0DK','0DK'},'compare'}
Sim.coldEnv[2620]=function()return G,V,a,d,dv,s end
Sim.coldEnv[3644]=function()return Af,BK,G,a,aX,ak,d,s end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local s,d,V,aX,G,at=a.U,a.L,a.A,a.Hero,a.Town,a.money
local ah={}a.Funds=ah
local b2={{'3Bx','3Bx'},{'3By','3By'},{'3Bz','3Bz'},{'077','077'},{'3B+','3B+'},{'3B-','3B-'},{'3C0','3C0'},
{'3C1','3C1'},{'3C2','3C2'},{'3C3','3C3'},{'3C4','3C4'},{'1Od','1Od'},{'3C5','3C5'},{'3C6','3C6'},{'3C7','3C7'},{'3C8','3C8'}
}local mG={living=15,hobby=16,biz=13,wages=13,loan=14,interest=14,debt=14,buy_food=4,meal=4,dine=4,snack=4,coffee=4,rent=5,keep=5,fuel=5,house=5,repair=5,doctor=6,ward=6,medicine=6,exam=6,cast=6,cure=6,calldoc=6,medical=6,go=7,trip=7,fare=7,ride=7,tax=8,state=8,estate=8,study=9,enrol=9,project=10,build=10,land=10}
function ah.record(q,gp,pq,O,aR)local mA,t4=gp=='hero'or gp=='bank',pq=='hero'or pq=='bank'local b=q.hero
if not b or mA==t4 or not b.accounts then return end
if a.Bio and aR~='estate'then a.Bio.record(b,mA,O)end
local j=q.day%28+1
local aO=b.accounts[j]
if not aO or aO[1]~=q.day then aO={q.day};b.accounts[j]=aO end
local g=mA and(mG[aR]or 11)or aR=='gig'and 12 or(aR=='wages'or aR=='bonus'or aR=='salary')and 1
or(aR=='profit'or aR=='biz'or aR=='dividend')and 2 or 3
aO[g+1]=(aO[g+1]or 0)+(mA and-O or O)
end
local rM=zCc(3885);
a.on('begin',function()rM(a.st)end)ah.total=zCc(3364);
function ah.signed(k)return(k>0 and'+'or'')..at(k)end
function ah.net(c,fV)local Gy,ID=aX.tax(c,fV)return fV-Gy-ID
end
ah.forecast=zCc(3365);
s.screens.budget=zCc(3366)
s.dealsMore[#s.dealsMore+1]={{'3C9','3C9'},'budget'}
Sim.coldEnv[3389]=function()return G,V,a,aX,ah,at,b2,d,s end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local s,d,ah=a.U,a.L,a.Family
local I={}a.Household=I
local v5={{{'3CM','3CM'},2,-3,2,{'3CN','3CN'}},{{'3CO','3CO'},5,6,0,{'3CP','3CP'}},
{{'3CQ','3CQ'},3,2,1,{'3CR','3CR'}},{{'3CS','3CS'},4,-5,3,{'3CT','3CT'}},{{'3CU','3CU'},1,-6,0,{'3CV','3CV'}}}
I.style=zCc(7966);
I.grow=zCc(7967);
a.on('week',function()local q=a.st
if q.fam and not q.hero.dead then for B,g in ipairs(q.fam.kids)do I.grow(g)end end
end)s.screens.parenting=zCc(4611)
local qx=zCc(7968);
I.share=zCc(7969);
I.split=zCc(7970);
s.screens.testament=zCc(5429)
s.dealsMore[#s.dealsMore+1]={{'0zo','0zo'},'testament'}
Sim.coldEnv[4670]=function()return I,a,ah,d,s,v5 end
Sim.coldEnv[5438]=function()return I,a,ah,d,qx,s end
Sim.coldEnv[7998]=function()return a,ah,d,qx,v5 end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local s,d,aX,G=a.U,a.L,a.Hero,a.Town
local I={}a.Legacy=I
local nK=zCc(5124);
local kq={honest={'3Cg','3Cg'},crook={'3Ch','3Ch'},kind={'3Ci','3Ci'},cruel={'3Cj','3Cj'},
brave={'3Ck','3Ck'},coward={'3Cl','3Cl'},generous={'3Cm','3Cm'},greedy={'3Cn','3Cn'},diligent={'3Co','3Co'},lazy={'3Cp','3Cp'},careful={'3Cq','3Cq'},reckless={'3Cr','3Cr'},
loyal={'3Cs','3Cs'},faithless={'3Ct','3Ct'},modest={'3Cu','3Cu'},vain={'3Cv','3Cv'}}I.deed=zCc(5125);
s.screens.deeds=zCc(3622)
local gh=zCc(4398);
function I.loss(b,g,k)b.damage=b.damage or{}b.damage[g]=(b.damage[g]or 0)+k
end
local function bW(b,g)b.exposure=b.exposure or{}b.exposure[g]=(b.exposure[g]or 0)+1
end
a.on('night',function(b9)
local b=a.st.hero
if b9=='street'then bW(b,'street')end
if b.food==0 then bW(b,'hungry')end
if b.ill then bW(b,'ill')end
if b.mood<15 then bW(b,'low')end
end)local u2={{'0GZ','0GZ'},{'0Ga','0Ga'},{'0Gb','0Gb'}}s.bare.mortality=true
s.screens.mortality=zCc(4399)
local sE=zCc(4392);
local ov=zCc(7971);
I.project=zCc(7972);
I.site=zCc(7973);
I.dispatch=zCc(7974);
I.article=zCc(7975);
function I.anniversary()local q=a.st
for B,c in ipairs(q.towns)do
if c.chron then
for B,n in ipairs(c.chron)do
if not n.follow and q.day-n.day>=336 then
n.follow,n.people,n.elapsed=sE(a.Civic.scales(c)),G.pop(c),q.day-n.day
I.dispatch({day=q.day,town=c.id,id=n.id,who=n.who,elapsed=n.elapsed,pop=n.pop,people=n.people,after=n.after,follow=n.follow})
a.Press.note('life',{'3D7','3D7'},
0,G.pair(c),a.Civic.projectName(n.id),n.who,n.elapsed,n.pop,n.people,table.concat(n.follow,' / '))end
end
end
end
end
a.on('week',I.anniversary)local dd=zCc(7976);
s.screens.local_history=zCc(4393)
I.bequeath=zCc(7977);
local A6={{'3DG','3DG'},{'3DH','3DH'},{'3DI','3DI'},{'3DJ','3DJ'},{'3DK','3DK'}}s.screens.legacy=zCc(4370)
s.dealsMore[#s.dealsMore+1]={{'2Sn','2Sn'},'legacy'}

Sim.coldEnv[3647]=function()return G,a,d,kq end
Sim.coldEnv[4415]=function()return A6,G,a,aX,d,dd,gh,s,sE,u2 end
Sim.coldEnv[5183]=function()return a,nK end
Sim.coldEnv[7999]=function()return G,a,aX,d,nK,ov,sE end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,s,aX=a.L,a.U,a.Hero
local aU={}a.Living=aU
local rP={{{'3DO','3DO'},35,{'3DP','3DP'}},{{'3DQ','3DQ'},20,{'3DR','3DR'}},{{'3DS','3DS'},30,{'3DT','3DT'}},
{{'3DU','3DU'},42,{'3DV','3DV'}},{{'3DW','3DW'},24,{'3DX','3DX'}},{{'3DY','3DY'},48,{'3DZ','3DZ'}},{{'3Da','3Da'},25,{'3Db','3Db'}},
{{'3Dc','3Dc'},65,{'3Dd','3Dd'}}}local un=zCc(3119);
local function c4(j,k)return a.px(rP[j][2]*(k==2 and 3 or k))end
aU.quote=zCc(3367);
aU.fare=zCc(5441);
aU.week=zCc(2592);
a.on('week',aU.week)s.screens.living=zCc(4390)
s.dealsMore[#s.dealsMore+1]={{'1Q+','1Q+'},'living'}

Sim.coldEnv[2624]=function()return a,aX,c4,rP,un end
Sim.coldEnv[3136]=function()return a end
Sim.coldEnv[3392]=function()return a,c4,rP,un end
Sim.coldEnv[4416]=function()return a,aU,c4,d,rP,s,un end
Sim.coldEnv[5440]=function()return a end
end

end}
