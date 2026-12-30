return{function(...)
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,G,y,s,ag,E=a.L,a.T,a.Town,a.U,a.K,a.Hero
local Y,N=a.clamp,math.max
local b9={}a.Hall=b9
local aL=a.data(1890,3,3,nil)b9.KIND=aL
local DW=a.data(1893,3,3,nil)local hI=zCc(7759);
b9.crews=hI
b9.crewName=zCc(7760);
b9.fame=zCc(7761);
b9.price=zCc(7762);
b9.done=zCc(7763);
b9.late=zCc(7764);
b9.skimp=zCc(7765);
local ol=zCc(5197);
local lj=zCc(5198);
b9.payer=lj
b9.mayorHere=ol
local ll=zCc(7766);
b9.purse=ll
local bA=zCc(7767);
b9.acc=bA
local qf=zCc(5218);
b9.razeCost=qf
b9.canRaze=zCc(7768);
a.on('week',zCc(2586))local vN=zCc(7769);
local st=zCc(7770);
b9.razing=zCc(5199);
a.on('week',function()local q=a.st
if not q or not q.towns then return end
for B,c in ipairs(q.towns)do
if c.rz then
for k,n in pairs(c.rz)do
n[1]=n[1]-1
if n[1]<=0 then
c.rz[k]=nil
local g=y.at(c,k)c.plots[k]=n[4]and 2<<16 or 0
y.touch(c)b9.done(hI(c)[n[2]]or hI(c)[3],n[3])if g then a.news({'35N','35N'},c.id,g.name)end
end
end
if not next(c.rz)then c.rz=nil end
end
end
end)b9.panel=zCc(4188);
b9.crewRows=zCc(7771);
s.screens.crew=zCc(3614)
local bK={} zZz.bK0=bK;
local function f8()return{{'h',d(-12657)}}end
s.screens.repair=zCc(4658)
local oF={} zZz.oF1=oF;s.screens.hall_raze=zCc(3918)
s.spotMore[#s.spotMore+1]=zCc(5200)

Sim.coldEnv[2612]=function()return a,aL,b9,bA,hI,ll,y end
Sim.coldEnv[3636]=function()return DW,E,G,Y,a,aL,b9,d,hI,y end
Sim.coldEnv[3892]=function()return G,a,b9,d,f8,hI,qf,s,st,vN,y,zZz end
Sim.coldEnv[4148]=function()return G,a,b9,d,lj,s,y end
Sim.coldEnv[4660]=function()return G,N,Y,a,aL,b9,d,f8,hI,lj,ll,y,zZz end
Sim.coldEnv[5172]=function()return N,a,b9,d,lj,ol,qf,s,y end
Sim.coldEnv[7732]=function()return G,N,Y,a,aL,ag,b9,bA,d,hI,lj,ll,ol,qf,s,vN,y end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,ah,ag,K,y,E,s=a.L,a.F,a.K,a.W,a.Town,a.Hero,a.U
local Y,M,N,bj=a.clamp,math.min,math.max,a.hash
local jh={}a.Life=jh
local ur=zCc(3629);
jh.drivers=ur
local function g7()local q=a.st
if not q or not q.hero then return end
q.px,q.wx=q.px or 10000,q.wx or 10000
local i=ur()local v=q.px*i//48000
if v==0 and i>0 and bj(q.seed,q.day,9801)%48000<q.px*i%48000 then v=1 end
q.px=Y(q.px+v,5000,90000)local d2=q.px-q.wx
q.wx=q.wx+(d2>0 and(d2+11)//12 or d2<0 and d2//24 or 0)end
a.on('week',g7)a.on('year',zCc(7772))jh.pct=zCc(3630);
local oV=y.wage
function y.wage(c,aM)return a.wx(oV(c,aM))end
local Ek=4
local function bU(c,k)
local v,o=(k-1)//36,(k-1)%36
local h,m=o%6,o//6
local w=0
for b4=-1,1 do
for bZ=-1,1 do
local eT,cZ=h+bZ,m+b4
if(bZ~=0 or b4~=0)and eT>=0 and eT<6 and cZ>=0 and cZ<6 then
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
return Y(w,-24,20)end
local function Aq(k)local v,o=(k-1)//36,(k-1)%36
if v>0 then return-Ek*v end
local n=math.abs(2*(o//6)-5)+math.abs(2*(o%6)-5)
return n<=2 and 15 or n<=4 and 8 or n<=6 and 3 or 0
end
local wk=zCc(3132);
jh.townPart=wk
function y.spot(c,k)if not(a.st and k and c.plots[k])then return 100 end
local bS=a.st.day//7
local BD=y.scan(c)
local o=BD.spot
if not o or o.w~=bS then o={w=bS,town=wk(c)};BD.spot=o end
local w=o[k]if not w then
local v=y.wardOf(k)if not o[-v]then o[-v]=(a.Civic.wardInfo(c,v).prestige-5)*2 end
w=Y(100+Aq(k)+bU(c,k)+o.town+o[-v],40,165)o[k]=w
end
return w
end
jh.why=zCc(5201);
local vS=y.rent
function y.rent(c,g,k)
local w=vS(c,g,k)if not k then return w end
local f1=y.spot(c,k)return w*f1//100
end
a.on('week',zCc(2587))function jh.fuel(b)local ae=b.home
if not ae or not ae.own or b.dead or b.jail or b.army or not a.winter()then return 0 end
local c=a.st.towns[ae.town]local g=c and y.at(c,ae.plot)return g and a.px(100+M(g.cap,30)*8)or 0
end
a.on('week',function()
local b=a.st and a.st.hero
local O=b and jh.fuel(b)or 0
if O==0 then return end
local c=a.st.towns[b.home.town]local ei=M(O,b.cash)if ei>0 then a.pay('hero',{c.id,'biz'},ei,'fuel')end
if ei<O then b.mood=N(0,b.mood-6);a.news({'36L','36L'},0)end
end)local y0=s.screens.era
if y0 then
s.screens.era=zCc(3631)
end

Sim.coldEnv[2613]=function()return K,Y,a,bj,y end
Sim.coldEnv[3125]=function()return a end
Sim.coldEnv[3637]=function()return a,ah,d,jh,ur,y0 end
Sim.coldEnv[5173]=function()return Aq,a,bU,d,wk,y end
Sim.coldEnv[7733]=function()return a,jh end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,s,X,aX,_,U=a.L,a.U,a.A,a.Hero,a.People,a.Check
local I={}a.Archive=I
local b2={{'36Q','36Q'},{'36R','36R'},{'36S','36S'},{'36T','36T'},{'36U','36U'},{'36V','36V'}}
local mi={75,350,270,180,20,10}local dI={{'36W','36W'},{'36X','36X'},{'36Y','36Y'},{'36Z','36Z'}}I.keep=zCc(7773);
I.inherit=zCc(7774);
local pd=zCc(7775);
local bE=zCc(7776);
local function c4(k)return a.px(mi[k])end
X.register('souvenir','archive',{'36b','36b'},{mins=20,
test=zCc(7777),run=zCc(7937)})local yA=zCc(7938);
s.screens.keeps=zCc(4354)
s.screens.keepsake=zCc(4355)
a.Scene.def('bundle',{t={'36m','36m'},x=zCc(7939),
o={{{'36o','36o'},zCc(7940),can=zCc(7941)},
{{'36r','36r'},zCc(7942),can=zCc(7943)},{{'36u','36u'},zCc(7944)}}})local Jd={'speech','talk','money','med','law','cook','eng','surv'}local function fw(k)return Jd[k-47]end
local ID=zCc(5153);
X.register('shelve','archive',{'36w','36w'},{home=true,mins=10,test=zCc(7945),run=zCc(7946)})X.register('studybook','archive',{'36z','36z'},{home=true,mins=90,tire=6,once=true,test=zCc(7947),run=zCc(7948)})local zU=zCc(7949);
X.register('booktalk','archive',{'370','370'},{mins=45,tire=3,once=true,test=zCc(7950),run=zCc(7951)})s.screens.shelf=zCc(5154)
s.personMore[#s.personMore+1]=zCc(7952)
I.rows=zCc(3139);
a.on('week',function()local q,b=a.st,a.st.hero
if b.dead or b.jail or b.army or q.way then return end
if q.mil and q.mil.vet and(q.mil.vet.m or 0)>0 then I.keep(4)end
if q.day%28~=0 or not b.keeps or b.home or a.Scene.waiting()>0 or not a.Town.rail(aX.town())then return end
if a.hash(q.seed,q.day,94)%12~=0 then return end
for k=1,#b2 do
if pd(b,k)then
local i={i=k}for B,f in ipairs(b.pp)do if f.rel>=40 and f.town==b.town then i.uid=a.Memory.id(f);break end end
a.Scene.push('bundle',i);break
end
end
end)
Sim.coldEnv[3126]=function()return d,s end
Sim.coldEnv[4406]=function()return _,a,b2,d,dI,pd,s,yA end
Sim.coldEnv[5174]=function()return ID,U,a,aX,d,fw,s end
Sim.coldEnv[7734]=function()return a,b2,bE,c4,d,pd end
Sim.coldEnv[7990]=function()return U,X,_,a,aX,b2,bE,c4,d,fw,pd,s,zU end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,s,aX,G,X=a.L,a.U,a.Hero,a.Town,a.A
local I={}a.Bio=I
function I.record(b,mE,O)local r=a.st.wk
local n=r and(r.pending or(r.rem or 0)>0 and r.report)if n and b==a.st.hero then
local L=mE and'outflow'or'inflow'if not r.pending then L='pause'..L end
n[L]=(n[L]or 0)+O
end
local g=mE and'spentLife'or'earnedLife'local w=b[g]or{0,0}local cJ=w[2]+O%100000000
w[1],w[2]=w[1]+O//100000000+cJ//100000000,cJ%100000000
b[g]=w
end
local au=zCc(3340);
I.post=zCc(3883);
local rS=zCc(3884);
I.init=rS
a.on('begin',function()rS(a.st);I.post(a.st.hero)end)I.event=zCc(4640);
local xf=a.data(1896,0,7,"|story:01|home:02|wed:03|kid:04|grand:05|mayor:06|opus:07")local gm=zCc(7953);
I.mile=zCc(7954);
I.miles=zCc(7955);
local function aO(e,ab,w)e[#e+1]={'r',ab,tostring(w)}end
s.screens.biography=zCc(3341)
local yO=zCc(4620);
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
local p=yO(b)if p.clean<=3 then aX.fx({clean=-6})elseif p.clean>=8 then aX.fx({clean=5})end
if p.safe<=3 then a.Mind.change(b,4)end
if p.prestige>=7 and#b.pp<a.People.MAX()then a.People.chance(aX.town(),b.home.plot,35)end
end
a.on('night',I.adjust)I.penalty=zCc(5668);
X.register('neighbours','relocate',{'37N','37N'},{home=true,once=true,mins=60,tire=6,run=zCc(4113)})I.rows=zCc(4103);

Sim.coldEnv[3383]=function()return G,a,aO,aX,au,d,s end
Sim.coldEnv[3895]=function()return G,a end
Sim.coldEnv[4151]=function()return I,a,d,s,yO end
Sim.coldEnv[4663]=function()return G,a,aX end
Sim.coldEnv[7991]=function()return a,gm,xf end
end
do
local a=Sim
local s,K,E,y,d=a.U,a.W,a.Hero,a.Town,a.L
local xb='simlang.txt'function a.setLang(gT)a.tongue(gT==true and'ru'or gT or'en')s.retongue()if a.Map then a.Map.forget()end
if ctx and ctx.storage then pcall(function()ctx.storage:write(xb,a.lang)end)end
s.page=1
end
local function fy()local e=ctx and ctx.budget;if e and e.extend then pcall(e.extend,e)end end
local function oi(aZ,pZ)if not(ctx and ctx.after)then return false end
local W,n,u=pcall(function()return ctx:after(pZ or 30,aZ)end)return W and n~=false and not u
end
function a.relief()if a.Map then a.Map.forget()end
if a.TownArt then a.TownArt.forget()end
if a.House then a.House.forget()end
a.coldTrim(0)a.collect()end
function a.short(a3)return a3 and tostring(a3):find('not enough memory',1,true)end
function a.again(b8,aZ)
local W,a3=a.Log.call(b8,aZ)if W or not a.short(a3)then return W,a3 end
a.relief()return a.Log.call(b8,aZ)end
local tO
local function p2()local al=s.stack[#s.stack]local bY=al and s.heavy[al[1]]if bY then return bY()end
end
local aw=false
local n1=false
local function vM()if aw then return end
local function cM()aw=false
if s.busy then return end
local d0,eq,kB=p2()if not d0 then return end
if not kB or kB=='now'then s.prepare();s.redraw();return end
fy()a.room()local W,a3=a.Log.call('timer '..tostring(eq),d0)
if W and kB=='spare'then
if p2()then vM()end
return
end
if not W then
if a.short(a3)then a.relief();s.prepare()else a.err=a3;a.note(tostring(a3))end
s.redraw()elseif p2()then vM()else s.redraw()end
end
aw=true
if not oi(cM,60)then cM()end
end
function s.prepare()if s.busy then return end
local d0,eq,kB=p2()if kB=='now'and not n1 then
local W,a3=a.again('make '..tostring(s.stack[#s.stack][1]),d0)if not W then a.err=a3;a.note(tostring(a3));return end
d0,eq,kB=p2()
end
if not d0 then return end
if kB and kB~='now'then return vM()end
local function cM()fy()if not s.busy then return end
local W,a3=a.Log.call('timer '..tostring(eq),d0)s.busy,s.busyGo=nil,nil
if not W and a.short(a3)and not tO then tO=true;a.relief();s.prepare();s.redraw();return end
if W then tO=nil end
if not W then a.err=a3;a.note(tostring(a3))else
s.prepare()if s.busy==eq then return end
end
s.redraw()end
s.busy,s.busyGo=eq,cM
if not oi(cM)then cM()end
end
function a.begin(dd,sm,aA,AJ,cP,p0)local co=(ctx and ctx.clock and ctx.clock.millis and math.tointeger(ctx.clock:millis()//1)or 1)%1000000+dd
if cP and cP~=''then co=tonumber(cP)+dd*1000000 end
K.size(a.Create and a.Create.size)a.prepareSave()local bR=K.make(co,dd,p0)s.home('gen',20)local function gQ()local q=a.st
q.level=a.Create.level or 2
local gc={}for z,c in ipairs(q.towns)do gc[#gc+1]={z,y.pop(c)}end
table.sort(gc,function(i,e)return i[2]<e[2]end)local z=sm==3 and 1 or sm==2 and gc[#gc*3//4][1]or gc[#gc//4][1]if AJ and a.Story then a.Story.begin(AJ,aA);a.Create.p=nil
else
E.new(z,aA)local a6=E.age()if a6==17 then a.news({'37R','37R'},z,y.pair(q.towns[z]))
else a.news({'37S','37S'},z,y.pair(q.towns[z]))end
end
a.TownArt.forget();a.Map.forget();a.Map.center,a.Map.sel,a.Map.trace,a.Map.pin=nil,nil,nil,nil
a.fire('begin')a.save()s.home('hero')
if a.Story then a.Story.tick()end
end
local oW,zd=false,a.memKB()local cM
local function qv()if not oW or a.genTap~=qv then return end
oW=false
local W,a3=a.Log.call('generation',cM)if not W then
oW,bR,a.genTap,a.st=false,nil,nil,nil
a.err=a3
s.home('start')a.note(tostring(a3))s.redraw()end
end
cM=function()while bR do
fy()local bp=bR()if bp==0 then
bR,a.genTap=nil,nil
a.collect()gQ()break
end
if a.memKB()>zd+96 then
a.collect()zd=a.memKB()end
s.stack[1][2]=bp
oW=oi(qv)if oW then break end
end
s.redraw()end
a.genTap,oW=qv,true
if not oi(qv)then qv()end
end
function on_load(o)ctx=o or ctx
local ev=a.Log.clock()a.measure()a.Fit.start()local W,l=pcall(function()return ctx.storage:read(xb)end)
l=W and type(l)=='string'and l:match('^%a%a')if not l then
local I9,J=pcall(function()return ctx.i18n.locale end)l=I9 and type(J)=='string'and J:match('^%a%a')if l=='ru'then l=nil end
end
a.tongue(l or'en')a.Log.start()s.home('start')a.Log.took('open',ev)
end
function on_draw(i,e)local zu=e or i
local t=a.Fit.on(zu)local ev,V=a.Log.clock(),s.stack[#s.stack]a.Log.counted()fy()local function A4()if not s.busy then s.prepare()end end
n1=true
local W,a3=a.again('prepare',A4)if W then W,a3=a.again('draw',function()A4();s.draw(t)end)end
n1=false
if not W then t:clear(0);pcall(function()t:text(8,8,'ERR',{font=s.font(20)});t:text_box(8,40,464,700,tostring(a3),{font=s.font(16)})end);a.err=a3 end
a.Fit.close(zu)a.Log.frame(V and V[1]or'-',ev)end
local n0,ps
function on_input(o,u)
if not u then u=o else ctx=o or ctx end
a.Log.counted()fy()local bQ=true
local W,a3=a.Log.call('input',function()if u.type=='key'then
if u.phase and u.phase~=(u.key=='back'and'up'or'down')then return end
bQ=s.key(u.key)if bQ==false and u.key=='back'then return end
elseif u.type=='pointer'and u.phase=='down'then n0,ps=a.Fit.touch(u.x or 0,u.y or 0);return
elseif u.type=='pointer'and u.phase=='up'or u.type=='touch'then
local h,m=a.Fit.touch(u.x or 0,u.y or 0)if not n0 and u.down_x then n0,ps=a.Fit.touch(u.down_x,u.down_y or u.y or 0)end
local ay,w=h-(n0 or h),m-(ps or m)n0,ps=nil,nil
if a.genTap then a.genTap()elseif s.busy then s.busyGo()elseif not s.swipe(ay,w)then s.tap(h,m)end
else
if u.phase=='cancel'then n0,ps=nil,nil end
return
end
if a.Story and a.st and a.st.hero then a.Story.tick();if a.Scene then a.Scene.tick()end end
s.prepare()s.redraw()end)if not W then a.err=a3;a.note(tostring(a3));s.redraw()end
return bQ
end
function on_tick()end
function on_resume()s.redraw()end
function on_leave()a.Log.counted()local W=not(a.st and a.st.hero)or a.st.hero.dead or a.save()a.Log.leave()
return W
end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,G,y,s,ag,E=a.L,a.T,a.Town,a.U,a.K,a.Hero
local Y,N,M=a.clamp,math.max,math.min
local b9,aX=a.Hall,a.House
local T={} zZz.T0=T;local aI=zCc(5411);
local Eg={{'37T','37T'},{'37U','37U'},{'37V','37V'},{'37W','37W'}}
local xy={2,4,2,5}local s3=zCc(4649);
local ci=zCc(4650);
local gb=zCc(4651);
local vY=zCc(4652);
local aM=zCc(4653);
local vn=zCc(4654);
local fi=zCc(7957);
s.screens.project=zCc(4655)
s.screens.tender=zCc(5412)
local vk=zCc(5202);
b9.selfSite=zCc(7958);
local d0=zCc(7959);
s.spotMore[#s.spotMore+1]=zCc(5203)

Sim.coldEnv[4665]=function()return Eg,G,Y,a,aI,aM,aX,ag,ci,d,gb,s,s3,vY,vn,xy,y,zZz end
Sim.coldEnv[5177]=function()return a,d,d0,vk,y end
Sim.coldEnv[5433]=function()return G,a,aI,aM,ag,b9,ci,d,fi,vn,y,zZz end
Sim.coldEnv[7993]=function()return E,M,Y,a,aX,ag,b9,d,s,vY,vk,vn,y,zZz end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local s,d,G,X,U,_=a.U,a.L,a.Town,a.A,a.Check,a.People
local aN={}a.Career=aN
local t_={clinic=1,hospital=1,pharmacy=1,police=2,court=2,school=3,college=3,university=3,library=3,plant=4,workshop=4,factory=4,mine=4,sawmill=4,fire=4,paper=5,station=6,depot=6,port=6,bank=7,offices=7,
townhall=8,post=8,market=9,shop=9,store=9,tavern=10,restaurant=10,cafe=10,inn=10,farm=11,fishery=11}local lW=a.data(1903,12,12,nil)
local fp=zCc(3370);
aN.field=fp
aN.spec=zCc(5659);
aN.bonus=zCc(4941);
aN.member=zCc(5408);
aN.support=zCc(7960);
aN.shift=zCc(7961);
local bY=zCc(7962);
X.register('specialize','career',{'38X','38X'},{mins=120,tire=8,test=bY,run=zCc(7963)})local Ie={{'38Z','38Z'},{'38a','38a'},{'38b','38b'}}local lM={{'38c','38c'},{'38d','38d'},{'38e','38e'},{'38f','38f'}}
X.register('teamwork','career',{'1QD','1QD'},{mins=60,tire=8,test=zCc(7964),run=zCc(7965)})s.screens.career=zCc(3371)
s.screens.team=zCc(5409)

Sim.coldEnv[3386]=function()return G,U,a,d,fp,lW,s,t_ end
Sim.coldEnv[4922]=function()return aN end
Sim.coldEnv[5434]=function()return Ie,_,a,aN,d,lM,s end
Sim.coldEnv[5690]=function()return fp,lW end
Sim.coldEnv[7994]=function()return U,_,a,aN,d,fp,lW end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local s,d,G,U,aj=a.U,a.L,a.Town,a.Check,a.Scene
local I={}a.Chains=I
I.list=a.data(1915,15,15,nil)local bE=zCc(4942);
local s6=zCc(2588);
local Jk=zCc(2589);
local CG=zCc(2590);
local gQ=zCc(4943);
I.tick=zCc(2591);
a.on('week',I.tick)local pj=zCc(4944);
local ut=zCc(4945);
I.answer=zCc(4946);
local function f0(i9)return{function(i)local u=I.list:get(i.id)
local aY=i9==1 and a.T(u[5+i.stage*2])or d(-13008)return aY..' · '..U.word((U.odds(pj(i,i9))))end,function(i)return I.answer(i,i9)end}end
aj.def('chapter',{t=zCc(4947),
who=function(i)return bE(i.uid)end,x=zCc(4948),o={f0(1),f0(2),{{'3BK','3BK'},function(i)return I.answer(i,3)end}}})s.screens.chapters=zCc(3384)
s.dealsMore[#s.dealsMore+1]={{'37I','37I'},'chapters'}
Sim.coldEnv[2619]=function()return CG,G,I,Jk,U,a,aj,bE,gQ,s6 end
Sim.coldEnv[3387]=function()return G,I,a,d end
Sim.coldEnv[4923]=function()return CG,G,I,U,a,bE,d,gQ,pj,ut end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local s,d,aX,G,X=a.U,a.L,a.Hero,a.Town,a.A
local ak={}a.Dashboard=ak
local function dv(aY,In,cK)return{aY,function()s.go(In,cK)end}end
ak.rows=zCc(2602);
local BW={{'3Bi','3Bi'},{'3Bj','3Bj'},{'00q','00q'},{'3Bk','3Bk'},{'3Bl','3Bl'},{'3Bm','3Bm'}}
local Ap=zCc(3586);
ak.compare=zCc(3606);
s.screens.compare=zCc(3607)
s.screens.city_card=zCc(3587)
s.dealsMore[#s.dealsMore+1]={{'0DK','0DK'},'compare'}
Sim.coldEnv[2620]=function()return G,X,a,d,dv,s end
Sim.coldEnv[3644]=function()return Ap,BW,G,a,aX,ak,d,s end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local s,d,X,aX,G,au=a.U,a.L,a.A,a.Hero,a.Town,a.money
local ah={}a.Funds=ah
local b2={{'3Bx','3Bx'},{'3By','3By'},{'3Bz','3Bz'},{'077','077'},{'3B+','3B+'},{'3B-','3B-'},{'3C0','3C0'},
{'3C1','3C1'},{'3C2','3C2'},{'3C3','3C3'},{'3C4','3C4'},{'1Od','1Od'},{'3C5','3C5'},{'3C6','3C6'},{'3C7','3C7'},{'3C8','3C8'}
}local mK={living=15,hobby=16,biz=13,wages=13,loan=14,interest=14,debt=14,buy_food=4,meal=4,dine=4,snack=4,coffee=4,rent=5,keep=5,fuel=5,house=5,repair=5,doctor=6,ward=6,medicine=6,exam=6,cast=6,cure=6,calldoc=6,medical=6,go=7,trip=7,fare=7,ride=7,tax=8,state=8,estate=8,study=9,enrol=9,project=10,build=10,land=10}
function ah.record(q,gp,pu,O,aP)local mE,ub=gp=='hero'or gp=='bank',pu=='hero'or pu=='bank'local b=q.hero
if not b or mE==ub or not b.accounts then return end
if a.Bio and aP~='estate'then a.Bio.record(b,mE,O)end
local k=q.day%28+1
local aO=b.accounts[k]
if not aO or aO[1]~=q.day then aO={q.day};b.accounts[k]=aO end
local g=mE and(mK[aP]or 11)or aP=='gig'and 12 or(aP=='wages'or aP=='bonus'or aP=='salary')and 1
or(aP=='profit'or aP=='biz'or aP=='dividend')and 2 or 3
aO[g+1]=(aO[g+1]or 0)+(mE and-O or O)
end
local rS=zCc(3885);
a.on('begin',function()rS(a.st)end)ah.total=zCc(3364);
function ah.signed(j)return(j>0 and'+'or'')..au(j)end
function ah.net(c,fU)local GL,IS=aX.tax(c,fU)return fU-GL-IS
end
ah.forecast=zCc(3365);
s.screens.budget=zCc(3366)
s.dealsMore[#s.dealsMore+1]={{'3C9','3C9'},'budget'}
Sim.coldEnv[3389]=function()return G,X,a,aX,ah,au,b2,d,s end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local s,d,ah=a.U,a.L,a.Family
local I={}a.Household=I
local wc={{{'3CM','3CM'},2,-3,2,{'3CN','3CN'}},{{'3CO','3CO'},5,6,0,{'3CP','3CP'}},
{{'3CQ','3CQ'},3,2,1,{'3CR','3CR'}},{{'3CS','3CS'},4,-5,3,{'3CT','3CT'}},{{'3CU','3CU'},1,-6,0,{'3CV','3CV'}}}
I.style=zCc(7966);
I.grow=zCc(7967);
a.on('week',function()local q=a.st
if q.fam and not q.hero.dead then for B,g in ipairs(q.fam.kids)do I.grow(g)end end
end)s.screens.parenting=zCc(4611)
local qD=zCc(7968);
I.share=zCc(7969);
I.split=zCc(7970);
s.screens.testament=zCc(5414)
s.dealsMore[#s.dealsMore+1]={{'0zo','0zo'},'testament'}
Sim.coldEnv[4670]=function()return I,a,ah,d,s,wc end
Sim.coldEnv[5438]=function()return I,a,ah,d,qD,s end
Sim.coldEnv[7998]=function()return a,ah,d,qD,wc end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local s,d,aX,G=a.U,a.L,a.Hero,a.Town
local I={}a.Legacy=I
local nP=zCc(4949);
local ku={honest={'3Cg','3Cg'},crook={'3Ch','3Ch'},kind={'3Ci','3Ci'},cruel={'3Cj','3Cj'},
brave={'3Ck','3Ck'},coward={'3Cl','3Cl'},generous={'3Cm','3Cm'},greedy={'3Cn','3Cn'},diligent={'3Co','3Co'},lazy={'3Cp','3Cp'},careful={'3Cq','3Cq'},reckless={'3Cr','3Cr'},
loyal={'3Cs','3Cs'},faithless={'3Ct','3Ct'},modest={'3Cu','3Cu'},vain={'3Cv','3Cv'}}I.deed=zCc(4950);
s.screens.deeds=zCc(3622)
local gi=zCc(4398);
function I.loss(b,g,j)b.damage=b.damage or{}b.damage[g]=(b.damage[g]or 0)+j
end
local function bX(b,g)b.exposure=b.exposure or{}b.exposure[g]=(b.exposure[g]or 0)+1
end
a.on('night',function(b8)
local b=a.st.hero
if b8=='street'then bX(b,'street')end
if b.food==0 then bX(b,'hungry')end
if b.ill then bX(b,'ill')end
if b.mood<15 then bX(b,'low')end
end)local u8={{'0GZ','0GZ'},{'0Ga','0Ga'},{'0Gb','0Gb'}}s.bare.mortality=true
s.screens.mortality=zCc(4399)
local sJ=zCc(4392);
local oB=zCc(7971);
I.project=zCc(7972);
I.site=zCc(7973);
I.dispatch=zCc(7974);
I.article=zCc(7975);
function I.anniversary()local q=a.st
for B,c in ipairs(q.towns)do
if c.chron then
for B,n in ipairs(c.chron)do
if not n.follow and q.day-n.day>=336 then
n.follow,n.people,n.elapsed=sJ(a.Civic.scales(c)),G.pop(c),q.day-n.day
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
local Bh={{'3DG','3DG'},{'3DH','3DH'},{'3DI','3DI'},{'3DJ','3DJ'},{'3DK','3DK'}}s.screens.legacy=zCc(4370)
s.dealsMore[#s.dealsMore+1]={{'2Sn','2Sn'},'legacy'}

Sim.coldEnv[3647]=function()return G,a,d,ku end
Sim.coldEnv[4415]=function()return Bh,G,a,aX,d,dd,gi,s,sJ,u8 end
Sim.coldEnv[4927]=function()return a,nP end
Sim.coldEnv[7999]=function()return G,a,aX,d,nP,oB,sJ end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,s,aX=a.L,a.U,a.Hero
local aU={}a.Living=aU
local rV={{{'3DO','3DO'},35,{'3DP','3DP'}},{{'3DQ','3DQ'},20,{'3DR','3DR'}},{{'3DS','3DS'},30,{'3DT','3DT'}},
{{'3DU','3DU'},42,{'3DV','3DV'}},{{'3DW','3DW'},24,{'3DX','3DX'}},{{'3DY','3DY'},48,{'3DZ','3DZ'}},{{'3Da','3Da'},25,{'3Db','3Db'}},
{{'3Dc','3Dc'},65,{'3Dd','3Dd'}}}local uu=zCc(3119);
local function c4(k,j)return a.px(rV[k][2]*(j==2 and 3 or j))end
aU.quote=zCc(3367);
aU.fare=zCc(5426);
aU.week=zCc(2592);
a.on('week',aU.week)s.screens.living=zCc(4390)
s.dealsMore[#s.dealsMore+1]={{'1Q+','1Q+'},'living'}

Sim.coldEnv[2624]=function()return a,aX,c4,rV,uu end
Sim.coldEnv[3136]=function()return a end
Sim.coldEnv[3392]=function()return a,c4,rV,uu end
Sim.coldEnv[4416]=function()return a,aU,c4,d,rV,s,uu end
Sim.coldEnv[5440]=function()return a end
end

end}
