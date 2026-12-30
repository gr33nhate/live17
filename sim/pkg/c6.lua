return{function(...)
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,G,y,s,ag,E=a.L,a.T,a.Town,a.U,a.K,a.Hero
local Z,N=a.clamp,math.max
local b9={}a.Hall=b9
local aM=a.data(1896,3,3,nil)b9.KIND=aM
local D6=a.data(1899,3,3,nil)local hJ=zCc(7760);
b9.crews=hJ
b9.crewName=zCc(7761);
b9.fame=zCc(7762);
b9.price=zCc(7763);
b9.done=zCc(7764);
b9.late=zCc(7765);
b9.skimp=zCc(7766);
local op=zCc(5197);
local ll=zCc(5198);
b9.payer=ll
b9.mayorHere=op
local lm=zCc(7767);
b9.purse=lm
local bz=zCc(7768);
b9.acc=bz
local ql=zCc(5218);
b9.razeCost=ql
b9.canRaze=zCc(7769);
a.on('week',zCc(2586))local vT=zCc(7770);
local sv=zCc(7771);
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
y.touch(c)b9.done(hJ(c)[n[2]]or hJ(c)[3],n[3])if g then a.news({'35N','35N'},c.id,g.name)end
end
end
if not next(c.rz)then c.rz=nil end
end
end
end)b9.panel=zCc(4188);
b9.crewRows=zCc(7772);
s.screens.crew=zCc(3614)
local bK={} zZz.bK0=bK;
local function gc()return{{'h',d(-12657)}}end
s.screens.repair=zCc(4658)
local oK={} zZz.oK1=oK;s.screens.hall_raze=zCc(3918)
s.spotMore[#s.spotMore+1]=zCc(5200)

Sim.coldEnv[2612]=function()return a,aM,b9,bz,hJ,lm,y end
Sim.coldEnv[3636]=function()return D6,E,G,Z,a,aM,b9,d,hJ,y end
Sim.coldEnv[3892]=function()return G,a,b9,d,gc,hJ,ql,s,sv,vT,y,zZz end
Sim.coldEnv[4148]=function()return G,a,b9,d,ll,s,y end
Sim.coldEnv[4660]=function()return G,N,Z,a,aM,b9,d,gc,hJ,ll,lm,y,zZz end
Sim.coldEnv[5172]=function()return N,a,b9,d,ll,op,ql,s,y end
Sim.coldEnv[7732]=function()return G,N,Z,a,aM,ag,b9,bz,d,hJ,ll,lm,op,ql,s,vT,y end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,ah,ag,K,y,E,s=a.L,a.F,a.K,a.W,a.Town,a.Hero,a.U
local Z,M,N,bj=a.clamp,math.min,math.max,a.hash
local ji={}a.Life=ji
local ut=zCc(3629);
ji.drivers=ut
local function g9()local q=a.st
if not q or not q.hero then return end
q.px,q.wx=q.px or 10000,q.wx or 10000
local i=ut()local v=q.px*i//48000
if v==0 and i>0 and bj(q.seed,q.day,9801)%48000<q.px*i%48000 then v=1 end
q.px=Z(q.px+v,5000,90000)local d2=q.px-q.wx
q.wx=q.wx+(d2>0 and(d2+11)//12 or d2<0 and d2//24 or 0)end
a.on('week',g9)a.on('year',zCc(7773))ji.pct=zCc(3630);
local o0=y.wage
function y.wage(c,aN)return a.wx(o0(c,aN))end
local Eu=4
local function bW(c,k)
local v,o=(k-1)//36,(k-1)%36
local h,m=o%6,o//6
local w=0
for b5=-1,1 do
for b_=-1,1 do
local eW,c_=h+b_,m+b5
if(b_~=0 or b5~=0)and eW>=0 and eW<6 and c_>=0 and c_<6 then
local g,f=y.at(c,v*36+c_*6+eW+1)if g then
if y.condOf(f)==0 or y.stageOf(f)==2 then w=w-3
elseif y.stageOf(f)==0 then
if g.id=='park'then w=w+8
elseif g.cat=='prod'then w=w-(g.jobs>=40 and 8 or 4)elseif g.cat=='fun'or ag.retail(g)then w=w+2 end
end
end
end
end
end
return Z(w,-24,20)end
local function Ay(k)local v,o=(k-1)//36,(k-1)%36
if v>0 then return-Eu*v end
local n=math.abs(2*(o//6)-5)+math.abs(2*(o%6)-5)
return n<=2 and 15 or n<=4 and 8 or n<=6 and 3 or 0
end
local wp=zCc(3132);
ji.townPart=wp
function y.spot(c,k)if not(a.st and k and c.plots[k])then return 100 end
local bU=a.st.day//7
local BN=y.scan(c)
local o=BN.spot
if not o or o.w~=bU then o={w=bU,town=wp(c)};BN.spot=o end
local w=o[k]if not w then
local v=y.wardOf(k)if not o[-v]then o[-v]=(a.Civic.wardInfo(c,v).prestige-5)*2 end
w=Z(100+Ay(k)+bW(c,k)+o.town+o[-v],40,165)o[k]=w
end
return w
end
ji.why=zCc(5201);
local vY=y.rent
function y.rent(c,g,k)
local w=vY(c,g,k)if not k then return w end
local f5=y.spot(c,k)return w*f5//100
end
a.on('week',zCc(2587))function ji.fuel(b)local ae=b.home
if not ae or not ae.own or b.dead or b.jail or b.army or not a.winter()then return 0 end
local c=a.st.towns[ae.town]local g=c and y.at(c,ae.plot)return g and a.px(100+M(g.cap,30)*8)or 0
end
a.on('week',function()
local b=a.st and a.st.hero
local O=b and ji.fuel(b)or 0
if O==0 then return end
local c=a.st.towns[b.home.town]local ei=M(O,b.cash)if ei>0 then a.pay('hero',{c.id,'biz'},ei,'fuel')end
if ei<O then b.mood=N(0,b.mood-6);a.news({'36L','36L'},0)end
end)local y6=s.screens.era
if y6 then
s.screens.era=zCc(3631)
end

Sim.coldEnv[2613]=function()return K,Z,a,bj,y end
Sim.coldEnv[3125]=function()return a end
Sim.coldEnv[3637]=function()return a,ah,d,ji,ut,y6 end
Sim.coldEnv[5173]=function()return Ay,a,bW,d,wp,y end
Sim.coldEnv[7733]=function()return a,ji end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,s,X,aY,_,U=a.L,a.U,a.A,a.Hero,a.People,a.Check
local I={}a.Archive=I
local b3={{'36Q','36Q'},{'36R','36R'},{'36S','36S'},{'36T','36T'},{'36U','36U'},{'36V','36V'}}
local ml={75,350,270,180,20,10}local dL={{'36W','36W'},{'36X','36X'},{'36Y','36Y'},{'36Z','36Z'}}I.keep=zCc(7774);
I.inherit=zCc(7775);
local pj=zCc(7776);
local bE=zCc(7777);
local function c5(k)return a.px(ml[k])end
X.register('souvenir','archive',{'36b','36b'},{mins=20,
test=zCc(7778),run=zCc(7937)})local yG=zCc(7938);
s.screens.keeps=zCc(4354)
s.screens.keepsake=zCc(4355)
a.Scene.def('bundle',{t={'36m','36m'},x=zCc(7939),
o={{{'36o','36o'},zCc(7940),can=zCc(7941)},
{{'36r','36r'},zCc(7942),can=zCc(7943)},{{'36u','36u'},zCc(7944)}}})local Jl={'speech','talk','money','med','law','cook','eng','surv'}local function fA(k)return Jl[k-47]end
local IL=zCc(5153);
X.register('shelve','archive',{'36w','36w'},{home=true,mins=10,test=zCc(7945),run=zCc(7946)})X.register('studybook','archive',{'36z','36z'},{home=true,mins=90,tire=6,once=true,test=zCc(7947),run=zCc(7948)})local z0=zCc(7949);
X.register('booktalk','archive',{'370','370'},{mins=45,tire=3,once=true,test=zCc(7950),run=zCc(7951)})s.screens.shelf=zCc(5154)
s.personMore[#s.personMore+1]=zCc(7952)
I.rows=zCc(3139);
a.on('week',function()local q,b=a.st,a.st.hero
if b.dead or b.jail or b.army or q.way then return end
if q.mil and q.mil.vet and(q.mil.vet.m or 0)>0 then I.keep(4)end
if q.day%28~=0 or not b.keeps or b.home or a.Scene.waiting()>0 or not a.Town.rail(aY.town())then return end
if a.hash(q.seed,q.day,94)%12~=0 then return end
for k=1,#b3 do
if pj(b,k)then
local i={i=k}for B,f in ipairs(b.pp)do if f.rel>=40 and f.town==b.town then i.uid=a.Memory.id(f);break end end
a.Scene.push('bundle',i);break
end
end
end)
Sim.coldEnv[3126]=function()return d,s end
Sim.coldEnv[4406]=function()return _,a,b3,d,dL,pj,s,yG end
Sim.coldEnv[5174]=function()return IL,U,a,aY,d,fA,s end
Sim.coldEnv[7734]=function()return a,b3,bE,c5,d,pj end
Sim.coldEnv[7990]=function()return U,X,_,a,aY,b3,bE,c5,d,fA,pj,s,z0 end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,s,aY,G,X=a.L,a.U,a.Hero,a.Town,a.A
local I={}a.Bio=I
function I.record(b,mJ,O)local r=a.st.wk
local n=r and(r.pending or(r.rem or 0)>0 and r.report)if n and b==a.st.hero then
local L=mJ and'outflow'or'inflow'if not r.pending then L='pause'..L end
n[L]=(n[L]or 0)+O
end
local g=mJ and'spentLife'or'earnedLife'local w=b[g]or{0,0}local cJ=w[2]+O%100000000
w[1],w[2]=w[1]+O//100000000+cJ//100000000,cJ%100000000
b[g]=w
end
local au=zCc(3340);
I.post=zCc(3883);
local rV=zCc(3884);
I.init=rV
a.on('begin',function()rV(a.st);I.post(a.st.hero)end)I.event=zCc(4640);
local xk=a.data(1902,0,7,"|story:01|home:02|wed:03|kid:04|grand:05|mayor:06|opus:07")local gq=zCc(7953);
I.mile=zCc(7954);
I.miles=zCc(7955);
local function aL(e,ab,w)e[#e+1]={'r',ab,tostring(w)}end
s.screens.biography=zCc(3341)
local yU=zCc(4620);
I.speed=zCc(7956);
function I.adjust()
local b,q=a.st.hero,a.st
if not b or b.dead or b.jail or b.army or q.way then return end
if not b.home or b.home.town~=b.town or b.homeDay==q.day then return end
b.homeDay=q.day
if b.settled~=b.town then
b.settled,b.adjust=b.town,56
a.news({'37L','37L'},0,G.pair(aY.town()))
end
if(b.adjust or 0)>0 then
b.adjust=math.max(0,b.adjust-I.speed(b))if b.adjust==0 then
a.Mind.change(b,-10);a.Self.fame(b.town,2)a.news({'37M','37M'},0,G.pair(aY.town()))elseif q.day%7==0 then a.Mind.change(b,5)end
end
if q.day%28~=0 then return end
local p=yU(b)if p.clean<=3 then aY.fx({clean=-6})elseif p.clean>=8 then aY.fx({clean=5})end
if p.safe<=3 then a.Mind.change(b,4)end
if p.prestige>=7 and#b.pp<a.People.MAX()then a.People.chance(aY.town(),b.home.plot,35)end
end
a.on('night',I.adjust)I.penalty=zCc(5668);
X.register('neighbours','relocate',{'37N','37N'},{home=true,once=true,mins=60,tire=6,run=zCc(4113)})I.rows=zCc(4103);

Sim.coldEnv[3383]=function()return G,a,aL,aY,au,d,s end
Sim.coldEnv[3895]=function()return G,a end
Sim.coldEnv[4151]=function()return I,a,d,s,yU end
Sim.coldEnv[4663]=function()return G,a,aY end
Sim.coldEnv[7991]=function()return a,gq,xk end
end
do
local a=Sim
local s,K,E,y,d=a.U,a.W,a.Hero,a.Town,a.L
local xg='simlang.txt'function a.setLang(gT)a.tongue(gT==true and'ru'or gT or'en')s.retongue()if a.Map then a.Map.forget()end
if ctx and ctx.storage then pcall(function()ctx.storage:write(xg,a.lang)end)end
s.page,a.said=1,nil
end
local function fC()local e=ctx and ctx.budget;if e and e.extend then pcall(e.extend,e)end end
local function on(aZ,p4)if not(ctx and ctx.after)then return false end
local W,n,u=pcall(function()return ctx:after(p4 or 30,aZ)end)return W and n~=false and not u
end
function a.relief()if a.Map then a.Map.forget()end
if a.TownArt then a.TownArt.forget()end
if a.House then a.House.forget()end
a.coldTrim(0)a.collect()end
function a.short(a3)return a3 and tostring(a3):find('not enough memory',1,true)end
function a.again(b8,aZ)
local W,a3=a.Log.call(b8,aZ)if W or not a.short(a3)then return W,a3 end
a.relief()return a.Log.call(b8,aZ)end
local tQ
local function p8()local ai=s.stack[#s.stack]local bZ=ai and s.heavy[ai[1]]if bZ then return bZ()end
end
local aw=false
local n6=false
local function vS()if aw then return end
local function cN()aw=false
if s.busy then return end
local d0,eq,kC=p8()if not d0 then return end
if not kC or kC=='now'then s.prepare();s.redraw();return end
fC()a.room()local W,a3=a.Log.call('timer '..tostring(eq),d0)
if W and kC=='spare'then
if p8()then vS()end
return
end
if not W then
if a.short(a3)then a.relief();s.prepare()else a.err=a3;a.note(tostring(a3))end
s.redraw()elseif p8()then vS()else s.redraw()end
end
aw=true
if not on(cN,60)then cN()end
end
function s.prepare()if s.busy then return end
local d0,eq,kC=p8()if kC=='now'and not n6 then
local W,a3=a.again('make '..tostring(s.stack[#s.stack][1]),d0)if not W then a.err=a3;a.note(tostring(a3));return end
d0,eq,kC=p8()
end
if not d0 then return end
if kC and kC~='now'then return vS()end
local function cN()fC()if not s.busy then return end
local W,a3=a.Log.call('timer '..tostring(eq),d0)s.busy,s.busyGo=nil,nil
if not W and a.short(a3)and not tQ then tQ=true;a.relief();s.prepare();s.redraw();return end
if W then tQ=nil end
if not W then a.err=a3;a.note(tostring(a3))else
s.prepare()if s.busy==eq then return end
end
s.redraw()end
s.busy,s.busyGo=eq,cN
if not on(cN)then cN()end
end
function a.begin(de,so,az,AS,cP,p6)local co=(ctx and ctx.clock and ctx.clock.millis and math.tointeger(ctx.clock:millis()//1)or 1)%1000000+de
if cP and cP~=''then co=tonumber(cP)+de*1000000 end
K.size(a.Create and a.Create.size)a.prepareSave()local bS=K.make(co,de,p6)s.home('gen',20)local function gQ()local q=a.st
q.level=a.Create.level or 2
local gg={}for z,c in ipairs(q.towns)do gg[#gg+1]={z,y.pop(c)}end
table.sort(gg,function(i,e)return i[2]<e[2]end)local z=so==3 and 1 or so==2 and gg[#gg*3//4][1]or gg[#gg//4][1]if AS and a.Story then a.Story.begin(AS,az);a.Create.p=nil
else
E.new(z,az)local a6=E.age()if a6==17 then a.news({'37R','37R'},z,y.pair(q.towns[z]))
else a.news({'37S','37S'},z,y.pair(q.towns[z]))end
end
a.TownArt.forget();a.Map.forget();a.Map.center,a.Map.sel,a.Map.trace,a.Map.pin=nil,nil,nil,nil
a.fire('begin')a.save()s.home('hero')
if a.Story then a.Story.tick()end
end
local o1,zj=false,a.memKB()local cN
local function qA()if not o1 or a.genTap~=qA then return end
o1=false
local W,a3=a.Log.call('generation',cN)if not W then
o1,bS,a.genTap,a.st=false,nil,nil,nil
a.err=a3
s.home('start')a.note(tostring(a3))s.redraw()end
end
cN=function()while bS do
fC()local bp=bS()if bp==0 then
bS,a.genTap=nil,nil
a.collect()gQ()break
end
if a.memKB()>zj+96 then
a.collect()zj=a.memKB()end
s.stack[1][2]=bp
o1=on(qA)if o1 then break end
end
s.redraw()end
a.genTap,o1=qA,true
if not on(qA)then qA()end
end
function on_load(o)ctx=o or ctx
local ew=a.Log.clock()a.measure()a.Fit.start()local W,l=pcall(function()return ctx.storage:read(xg)end)
l=W and type(l)=='string'and l:match('^%a%a')if not l then
local Jh,J=pcall(function()return ctx.i18n.locale end)l=Jh and type(J)=='string'and J:match('^%a%a')end
a.tongue(l or'en')a.Log.start()s.home('start')a.Log.took('open',ew)end
function on_draw(i,e)
local zA=e or i
local t=a.Fit.on(zA)local ew,V=a.Log.clock(),s.stack[#s.stack]a.Log.counted()fC()local function Be()if not s.busy then s.prepare()end end
n6=true
local W,a3=a.again('prepare',Be)if W then W,a3=a.again('draw',function()Be();s.draw(t)end)end
n6=false
if not W then t:clear(0);pcall(function()t:text(8,8,'ERR',{font=s.font(20)});t:text_box(8,40,464,700,tostring(a3),{font=s.font(16)})end);a.err=a3 end
a.Fit.close(zA)a.Log.frame(V and V[1]or'-',ew)end
local n5,py
function on_input(o,u)
if not u then u=o else ctx=o or ctx end
a.Log.counted()fC()local bR=true
local W,a3=a.Log.call('input',function()if u.type=='key'then
if u.phase and u.phase~=(u.key=='back'and'up'or'down')then return end
bR=s.key(u.key)if bR==false and u.key=='back'then return end
elseif u.type=='pointer'and u.phase=='down'then n5,py=a.Fit.touch(u.x or 0,u.y or 0);return
elseif u.type=='pointer'and u.phase=='up'or u.type=='touch'then
local h,m=a.Fit.touch(u.x or 0,u.y or 0)if not n5 and u.down_x then n5,py=a.Fit.touch(u.down_x,u.down_y or u.y or 0)end
local ay,w=h-(n5 or h),m-(py or m)n5,py=nil,nil
if a.genTap then a.genTap()elseif s.busy then s.busyGo()elseif not s.swipe(ay,w)then s.tap(h,m)end
else
if u.phase=='cancel'then n5,py=nil,nil end
return
end
if a.Story and a.st and a.st.hero then a.Story.tick();if a.Scene then a.Scene.tick()end end
s.prepare()s.redraw()end)if not W then a.err=a3;a.note(tostring(a3));s.redraw()end
return bR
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
local Z,N,M=a.clamp,math.max,math.min
local b9,aY=a.Hall,a.House
local T={} zZz.T0=T;local aI=zCc(5411);
local Eq={{'37T','37T'},{'37U','37U'},{'37V','37V'},{'37W','37W'}}
local xE={2,4,2,5}local s5=zCc(4649);
local cj=zCc(4650);
local gf=zCc(4651);
local v3=zCc(4652);
local aN=zCc(4653);
local vt=zCc(4654);
local fo=zCc(7957);
s.screens.project=zCc(4655)
s.screens.tender=zCc(5412)
local vo=zCc(5202);
b9.selfSite=zCc(7958);
local d0=zCc(7959);
s.spotMore[#s.spotMore+1]=zCc(5203)

Sim.coldEnv[4665]=function()return Eq,G,Z,a,aI,aN,aY,ag,cj,d,gf,s,s5,v3,vt,xE,y,zZz end
Sim.coldEnv[5177]=function()return a,d,d0,vo,y end
Sim.coldEnv[5433]=function()return G,a,aI,aN,ag,b9,cj,d,fo,vt,y,zZz end
Sim.coldEnv[7993]=function()return E,M,Z,a,aY,ag,b9,d,s,v3,vo,vt,y,zZz end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local s,d,G,X,U,_=a.U,a.L,a.Town,a.A,a.Check,a.People
local aO={}a.Career=aO
local t1={clinic=1,hospital=1,pharmacy=1,police=2,court=2,school=3,college=3,university=3,library=3,plant=4,workshop=4,factory=4,mine=4,sawmill=4,fire=4,paper=5,station=6,depot=6,port=6,bank=7,offices=7,
townhall=8,post=8,market=9,shop=9,store=9,tavern=10,restaurant=10,cafe=10,inn=10,farm=11,fishery=11}local lY=a.data(1909,12,12,nil)
local ft=zCc(3370);
aO.field=ft
aO.spec=zCc(5659);
aO.bonus=zCc(4941);
aO.member=zCc(5408);
aO.support=zCc(7960);
aO.shift=zCc(7961);
local bZ=zCc(7962);
X.register('specialize','career',{'38X','38X'},{mins=120,tire=8,test=bZ,run=zCc(7963)})local Im={{'38Z','38Z'},{'38a','38a'},{'38b','38b'}}local lO={{'38c','38c'},{'38d','38d'},{'38e','38e'},{'38f','38f'}}
X.register('teamwork','career',{'1QD','1QD'},{mins=60,tire=8,test=zCc(7964),run=zCc(7965)})s.screens.career=zCc(3371)
s.screens.team=zCc(5409)

Sim.coldEnv[3386]=function()return G,U,a,d,ft,lY,s,t1 end
Sim.coldEnv[4922]=function()return aO end
Sim.coldEnv[5434]=function()return Im,_,a,aO,d,lO,s end
Sim.coldEnv[5690]=function()return ft,lY end
Sim.coldEnv[7994]=function()return U,_,a,aO,d,ft,lY end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local s,d,G,U,ak=a.U,a.L,a.Town,a.Check,a.Scene
local I={}a.Chains=I
I.list=a.data(1921,15,15,nil)local bE=zCc(4942);
local s8=zCc(2588);
local Js=zCc(2589);
local CQ=zCc(2590);
local gQ=zCc(4943);
I.tick=zCc(2591);
a.on('week',I.tick)local pp=zCc(4944);
local uv=zCc(4945);
I.answer=zCc(4946);
local function f4(ja)return{function(i)local u=I.list:get(i.id)
local aW=ja==1 and a.T(u[5+i.stage*2])or d(-13008)return aW..' · '..U.word((U.odds(pp(i,ja))))end,function(i)return I.answer(i,ja)end}end
ak.def('chapter',{t=zCc(4947),
who=function(i)return bE(i.uid)end,x=zCc(4948),o={f4(1),f4(2),{{'3BK','3BK'},function(i)return I.answer(i,3)end}}})s.screens.chapters=zCc(3384)
s.dealsMore[#s.dealsMore+1]={{'37I','37I'},'chapters'}
Sim.coldEnv[2619]=function()return CQ,G,I,Js,U,a,ak,bE,gQ,s8 end
Sim.coldEnv[3387]=function()return G,I,a,d end
Sim.coldEnv[4923]=function()return CQ,G,I,U,a,bE,d,gQ,pp,uv end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local s,d,aY,G,X=a.U,a.L,a.Hero,a.Town,a.A
local al={}a.Dashboard=al
local function dx(aW,Iv,cL)return{aW,function()s.go(Iv,cL)end}end
al.rows=zCc(2602);
local B5={{'3Bi','3Bi'},{'3Bj','3Bj'},{'00q','00q'},{'3Bk','3Bk'},{'3Bl','3Bl'},{'3Bm','3Bm'}}
local Ax=zCc(3586);
al.compare=zCc(3606);
s.screens.compare=zCc(3607)
s.screens.city_card=zCc(3587)
s.dealsMore[#s.dealsMore+1]={{'0DK','0DK'},'compare'}
Sim.coldEnv[2620]=function()return G,X,a,d,dx,s end
Sim.coldEnv[3644]=function()return Ax,B5,G,a,aY,al,d,s end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local s,d,X,aY,G,au=a.U,a.L,a.A,a.Hero,a.Town,a.money
local ah={}a.Funds=ah
local b3={{'3Bx','3Bx'},{'3By','3By'},{'3Bz','3Bz'},{'077','077'},{'3B+','3B+'},{'3B-','3B-'},{'3C0','3C0'},
{'3C1','3C1'},{'3C2','3C2'},{'3C3','3C3'},{'3C4','3C4'},{'1Od','1Od'},{'3C5','3C5'},{'3C6','3C6'},{'3C7','3C7'},{'3C8','3C8'}
}local mP={living=15,hobby=16,biz=13,wages=13,loan=14,interest=14,debt=14,buy_food=4,meal=4,dine=4,snack=4,coffee=4,rent=5,keep=5,fuel=5,house=5,repair=5,doctor=6,ward=6,medicine=6,exam=6,cast=6,cure=6,calldoc=6,medical=6,go=7,trip=7,fare=7,ride=7,tax=8,state=8,estate=8,study=9,enrol=9,project=10,build=10,land=10}
function ah.record(q,gt,pA,O,aP)local mJ,ud=gt=='hero'or gt=='bank',pA=='hero'or pA=='bank'local b=q.hero
if not b or mJ==ud or not b.accounts then return end
if a.Bio and aP~='estate'then a.Bio.record(b,mJ,O)end
local k=q.day%28+1
local aL=b.accounts[k]
if not aL or aL[1]~=q.day then aL={q.day};b.accounts[k]=aL end
local g=mJ and(mP[aP]or 11)or aP=='gig'and 12 or(aP=='wages'or aP=='bonus'or aP=='salary')and 1
or(aP=='profit'or aP=='biz'or aP=='dividend')and 2 or 3
aL[g+1]=(aL[g+1]or 0)+(mJ and-O or O)
end
local rV=zCc(3885);
a.on('begin',function()rV(a.st)end)ah.total=zCc(3364);
function ah.signed(j)return(j>0 and'+'or'')..au(j)end
function ah.net(c,fY)local GS,I_=aY.tax(c,fY)return fY-GS-I_
end
ah.forecast=zCc(3365);
s.screens.budget=zCc(3366)
s.dealsMore[#s.dealsMore+1]={{'3C9','3C9'},'budget'}
Sim.coldEnv[3389]=function()return G,X,a,aY,ah,au,b3,d,s end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local s,d,ah=a.U,a.L,a.Family
local I={}a.Household=I
local wh={{{'3CM','3CM'},2,-3,2,{'3CN','3CN'}},{{'3CO','3CO'},5,6,0,{'3CP','3CP'}},
{{'3CQ','3CQ'},3,2,1,{'3CR','3CR'}},{{'3CS','3CS'},4,-5,3,{'3CT','3CT'}},{{'3CU','3CU'},1,-6,0,{'3CV','3CV'}}}
I.style=zCc(7966);
I.grow=zCc(7967);
a.on('week',function()local q=a.st
if q.fam and not q.hero.dead then for B,g in ipairs(q.fam.kids)do I.grow(g)end end
end)s.screens.parenting=zCc(4611)
local qI=zCc(7968);
I.share=zCc(7969);
I.split=zCc(7970);
s.screens.testament=zCc(5414)
s.dealsMore[#s.dealsMore+1]={{'0zo','0zo'},'testament'}
Sim.coldEnv[4670]=function()return I,a,ah,d,s,wh end
Sim.coldEnv[5438]=function()return I,a,ah,d,qI,s end
Sim.coldEnv[7998]=function()return a,ah,d,qI,wh end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local s,d,aY,G=a.U,a.L,a.Hero,a.Town
local I={}a.Legacy=I
local nU=zCc(4949);
local kv={honest={'3Cg','3Cg'},crook={'3Ch','3Ch'},kind={'3Ci','3Ci'},cruel={'3Cj','3Cj'},
brave={'3Ck','3Ck'},coward={'3Cl','3Cl'},generous={'3Cm','3Cm'},greedy={'3Cn','3Cn'},diligent={'3Co','3Co'},lazy={'3Cp','3Cp'},careful={'3Cq','3Cq'},reckless={'3Cr','3Cr'},
loyal={'3Cs','3Cs'},faithless={'3Ct','3Ct'},modest={'3Cu','3Cu'},vain={'3Cv','3Cv'}}I.deed=zCc(4950);
s.screens.deeds=zCc(3622)
local gl=zCc(4398);
function I.loss(b,g,j)b.damage=b.damage or{}b.damage[g]=(b.damage[g]or 0)+j
end
local function bO(b,g)b.exposure=b.exposure or{}b.exposure[g]=(b.exposure[g]or 0)+1
end
a.on('night',function(b8)
local b=a.st.hero
if b8=='street'then bO(b,'street')end
if b.food==0 then bO(b,'hungry')end
if b.ill then bO(b,'ill')end
if b.mood<15 then bO(b,'low')end
end)local vb={{'0GZ','0GZ'},{'0Ga','0Ga'},{'0Gb','0Gb'}}s.bare.mortality=true
s.screens.mortality=zCc(4399)
local sL=zCc(4392);
local oG=zCc(7971);
I.project=zCc(7972);
I.site=zCc(7973);
I.dispatch=zCc(7974);
I.article=zCc(7975);
function I.anniversary()local q=a.st
for B,c in ipairs(q.towns)do
if c.chron then
for B,n in ipairs(c.chron)do
if not n.follow and q.day-n.day>=336 then
n.follow,n.people,n.elapsed=sL(a.Civic.scales(c)),G.pop(c),q.day-n.day
I.dispatch({day=q.day,town=c.id,id=n.id,who=n.who,elapsed=n.elapsed,pop=n.pop,people=n.people,after=n.after,follow=n.follow})
a.Press.note('life',{'3D7','3D7'},
0,G.pair(c),a.Civic.projectName(n.id),n.who,n.elapsed,n.pop,n.people,table.concat(n.follow,' / '))end
end
end
end
end
a.on('week',I.anniversary)local de=zCc(7976);
s.screens.local_history=zCc(4393)
I.bequeath=zCc(7977);
local Br={{'3DG','3DG'},{'3DH','3DH'},{'3DI','3DI'},{'3DJ','3DJ'},{'3DK','3DK'}}s.screens.legacy=zCc(4370)
s.dealsMore[#s.dealsMore+1]={{'2Sn','2Sn'},'legacy'}

Sim.coldEnv[3647]=function()return G,a,d,kv end
Sim.coldEnv[4415]=function()return Br,G,a,aY,d,de,gl,s,sL,vb end
Sim.coldEnv[4927]=function()return a,nU end
Sim.coldEnv[7999]=function()return G,a,aY,d,nU,oG,sL end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,s,aY=a.L,a.U,a.Hero
local aU={}a.Living=aU
local rY={{{'3DO','3DO'},35,{'3DP','3DP'}},{{'3DQ','3DQ'},20,{'3DR','3DR'}},{{'3DS','3DS'},30,{'3DT','3DT'}},
{{'3DU','3DU'},42,{'3DV','3DV'}},{{'3DW','3DW'},24,{'3DX','3DX'}},{{'3DY','3DY'},48,{'3DZ','3DZ'}},{{'3Da','3Da'},25,{'3Db','3Db'}},
{{'3Dc','3Dc'},65,{'3Dd','3Dd'}}}local uw=zCc(3119);
local function c5(k,j)return a.px(rY[k][2]*(j==2 and 3 or j))end
aU.quote=zCc(3367);
aU.fare=zCc(5426);
aU.week=zCc(2592);
a.on('week',aU.week)s.screens.living=zCc(4390)
s.dealsMore[#s.dealsMore+1]={{'1Q+','1Q+'},'living'}

Sim.coldEnv[2624]=function()return a,aY,c5,rY,uw end
Sim.coldEnv[3136]=function()return a end
Sim.coldEnv[3392]=function()return a,c5,rY,uw end
Sim.coldEnv[4416]=function()return a,aU,c5,d,rY,s,uw end
Sim.coldEnv[5440]=function()return a end
end

end}
