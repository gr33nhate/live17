return{function(...)
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,G,y,s,ag,E=a.L,a.T,a.Town,a.U,a.K,a.Hero
local W,P=a.clamp,math.max
local b9={}a.Hall=b9
local aK=a.data(1889,3,3,nil)b9.KIND=aK
local DH=a.data(1892,3,3,nil)local hD=zCc(7754);
b9.crews=hD
b9.crewName=zCc(7755);
b9.fame=zCc(7756);
b9.price=zCc(7757);
b9.done=zCc(7758);
b9.late=zCc(7759);
b9.skimp=zCc(7760);
local oc=zCc(5205);
local k9=zCc(5206);
b9.payer=k9
b9.mayorHere=oc
local lb=zCc(7761);
b9.purse=lb
local bx=zCc(7762);
b9.acc=bx
local p6=zCc(5391);
b9.razeCost=p6
b9.canRaze=zCc(7763);
a.on('week',zCc(2586))local vG=zCc(7764);
local sl=zCc(7765);
b9.razing=zCc(5207);
a.on('week',function()local q=a.st
if not q or not q.towns then return end
for B,c in ipairs(q.towns)do
if c.rz then
for j,n in pairs(c.rz)do
n[1]=n[1]-1
if n[1]<=0 then
c.rz[j]=nil
local g=y.at(c,j)c.plots[j]=n[4]and 2<<16 or 0
y.touch(c)b9.done(hD(c)[n[2]]or hD(c)[3],n[3])if g then a.news({'35N','35N'},c.id,g.name)end
end
end
if not next(c.rz)then c.rz=nil end
end
end
end)b9.panel=zCc(4188);
b9.crewRows=zCc(7766);
s.screens.crew=zCc(3614)
local bI={} zZz.bI0=bI;
local function f7()return{{'h',d(-12657)}}end
s.screens.repair=zCc(4658)
local ow={} zZz.ow1=ow;s.screens.hall_raze=zCc(3918)
s.spotMore[#s.spotMore+1]=zCc(5208)

Sim.coldEnv[2611]=function()return a,aK,b9,bx,hD,lb,y end
Sim.coldEnv[3635]=function()return DH,E,G,W,a,aK,b9,d,hD,y end
Sim.coldEnv[3891]=function()return G,a,b9,d,f7,hD,p6,s,sl,vG,y,zZz end
Sim.coldEnv[4147]=function()return G,a,b9,d,k9,s,y end
Sim.coldEnv[4659]=function()return G,P,W,a,aK,b9,d,f7,hD,k9,lb,y,zZz end
Sim.coldEnv[5171]=function()return a,b9,d,k9,oc,p6,s,y end
Sim.coldEnv[5427]=function()return P,y end
Sim.coldEnv[7731]=function()return G,P,W,a,aK,ag,b9,bx,d,hD,k9,lb,oc,p6,s,vG,y end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,ah,ag,J,y,E,s=a.L,a.F,a.K,a.W,a.Town,a.Hero,a.U
local W,M,P,bg=a.clamp,math.min,math.max,a.hash
local jd={}a.Life=jd
local ui=zCc(3629);
jd.drivers=ui
local function g2()local q=a.st
if not q or not q.hero then return end
q.px,q.wx=q.px or 10000,q.wx or 10000
local i=ui()local v=q.px*i//48000
if v==0 and i>0 and bg(q.seed,q.day,9801)%48000<q.px*i%48000 then v=1 end
q.px=W(q.px+v,5000,90000)local dW=q.px-q.wx
q.wx=q.wx+(dW>0 and(dW+11)//12 or dW<0 and dW//24 or 0)end
a.on('week',g2)a.on('year',zCc(7767))jd.pct=zCc(3630);
local oM=y.wage
function y.wage(c,aL)return a.wx(oM(c,aL))end
local D5=4
local function bS(c,j)
local v,o=(j-1)//36,(j-1)%36
local h,m=o%6,o//6
local w=0
for b4=-1,1 do
for bX=-1,1 do
local eO,cZ=h+bX,m+b4
if(bX~=0 or b4~=0)and eO>=0 and eO<6 and cZ>=0 and cZ<6 then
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
return W(w,-24,20)end
local function Ad(j)local v,o=(j-1)//36,(j-1)%36
if v>0 then return-D5*v end
local n=math.abs(2*(o//6)-5)+math.abs(2*(o%6)-5)
return n<=2 and 15 or n<=4 and 8 or n<=6 and 3 or 0
end
local wc=zCc(3132);
jd.townPart=wc
function y.spot(c,j)if not(a.st and j and c.plots[j])then return 100 end
local bP=a.st.day//7
local Bp=y.scan(c)
local o=Bp.spot
if not o or o.w~=bP then o={w=bP,town=wc(c)};Bp.spot=o end
local w=o[j]if not w then
local v=y.wardOf(j)if not o[-v]then o[-v]=(a.Civic.wardInfo(c,v).prestige-5)*2 end
w=W(100+Ad(j)+bS(c,j)+o.town+o[-v],40,165)o[j]=w
end
return w
end
jd.why=zCc(5209);
local vL=y.rent
function y.rent(c,g,j)
local w=vL(c,g,j)if not j then return w end
local f0=y.spot(c,j)return w*f0//100
end
a.on('week',zCc(2587))function jd.fuel(b)local ae=b.home
if not ae or not ae.own or b.dead or b.jail or b.army or not a.winter()then return 0 end
local c=a.st.towns[ae.town]local g=c and y.at(c,ae.plot)return g and a.px(100+M(g.cap,30)*8)or 0
end
a.on('week',function()
local b=a.st and a.st.hero
local N=b and jd.fuel(b)or 0
if N==0 then return end
local c=a.st.towns[b.home.town]local d9=M(N,b.cash)if d9>0 then a.pay('hero',{c.id,'biz'},d9,'fuel')end
if d9<N then b.mood=P(0,b.mood-6);a.news({'36L','36L'},0)end
end)local yQ=s.screens.era
if yQ then
s.screens.era=zCc(3631)
end

Sim.coldEnv[2612]=function()return J,W,a,bg,y end
Sim.coldEnv[3124]=function()return a end
Sim.coldEnv[3636]=function()return a,ah,d,jd,ui,yQ end
Sim.coldEnv[5172]=function()return Ad,a,bS,d,wc,y end
Sim.coldEnv[7732]=function()return a,jd end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,s,V,aZ,aa,U=a.L,a.U,a.A,a.Hero,a.People,a.Check
local I={}a.Archive=I
local b1={{'36Q','36Q'},{'36R','36R'},{'36S','36S'},{'36T','36T'},{'36U','36U'},{'36V','36V'}}
local ma={75,350,270,180,20,10}local dE={{'36W','36W'},{'36X','36X'},{'36Y','36Y'},{'36Z','36Z'}}I.keep=zCc(7768);
I.inherit=zCc(7769);
local o5=zCc(7770);
local bD=zCc(7771);
local function c3(j)return a.px(ma[j])end
V.register('souvenir','archive',{'36b','36b'},{mins=20,
test=zCc(7772),run=zCc(7773)})local yp=zCc(7774);
s.screens.keeps=zCc(4354)
s.screens.keepsake=zCc(4355)
a.Scene.def('bundle',{t={'36m','36m'},x=zCc(7937),
o={{{'36o','36o'},zCc(7938),can=zCc(7939)},
{{'36r','36r'},zCc(7940),can=zCc(7941)},{{'36u','36u'},zCc(7942)}}})local IU={'speech','talk','money','med','law','cook','eng','surv'}local function fu(j)return IU[j-47]end
local Ik=zCc(5160);
V.register('shelve','archive',{'36w','36w'},{home=true,mins=10,test=zCc(7943),run=zCc(7944)})V.register('studybook','archive',{'36z','36z'},{home=true,mins=90,tire=6,once=true,test=zCc(7945),run=zCc(7946)})local zI=zCc(7947);
V.register('booktalk','archive',{'370','370'},{mins=45,tire=3,once=true,test=zCc(7948),run=zCc(7949)})s.screens.shelf=zCc(5161)
s.personMore[#s.personMore+1]=zCc(7950)
I.rows=zCc(3139);
a.on('week',function()local q,b=a.st,a.st.hero
if b.dead or b.jail or b.army or q.way then return end
if q.mil and q.mil.vet and(q.mil.vet.m or 0)>0 then I.keep(4)end
if q.day%28~=0 or not b.keeps or b.home or a.Scene.waiting()>0 or not a.Town.rail(aZ.town())then return end
if a.hash(q.seed,q.day,94)%12~=0 then return end
for j=1,#b1 do
if o5(b,j)then
local i={i=j}for B,f in ipairs(b.pp)do if f.rel>=40 and f.town==b.town then i.uid=a.Memory.id(f);break end end
a.Scene.push('bundle',i);break
end
end
end)
Sim.coldEnv[3125]=function()return d,s end
Sim.coldEnv[4405]=function()return a,aa,b1,d,dE,o5,s,yp end
Sim.coldEnv[5173]=function()return Ik,U,a,aZ,d,fu,s end
Sim.coldEnv[7733]=function()return V,a,aa,b1,bD,c3,d,o5,s end
Sim.coldEnv[7989]=function()return U,a,aZ,b1,bD,d,fu,o5,s,zI end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,s,aZ,G,V=a.L,a.U,a.Hero,a.Town,a.A
local I={}a.Bio=I
function I.record(b,mw,N)local r=a.st.wk
local n=r and(r.pending or(r.rem or 0)>0 and r.report)if n and b==a.st.hero then
local K=mw and'outflow'or'inflow'if not r.pending then K='pause'..K end
n[K]=(n[K]or 0)+N
end
local g=mw and'spentLife'or'earnedLife'local w=b[g]or{0,0}local cX=w[2]+N%100000000
w[1],w[2]=w[1]+N//100000000+cX//100000000,cX%100000000
b[g]=w
end
local at=zCc(3340);
I.post=zCc(3883);
local rK=zCc(3884);
I.init=rK
a.on('begin',function()rK(a.st);I.post(a.st.hero)end)I.event=zCc(4640);
local w6=a.data(1895,0,7,"|story:01|home:02|wed:03|kid:04|grand:05|mayor:06|opus:07")local gk=zCc(7951);
I.mile=zCc(7952);
I.miles=zCc(7953);
local function aO(e,gn,fy,w)e[#e+1]={'r',d(gn,fy),tostring(w)}end
s.screens.biography=zCc(3341)
local yD=zCc(4620);
I.speed=zCc(7954);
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
local p=yD(b)if p.clean<=3 then aZ.fx({clean=-6})elseif p.clean>=8 then aZ.fx({clean=5})end
if p.safe<=3 then a.Mind.change(b,4)end
if p.prestige>=7 and#b.pp<a.People.MAX()then a.People.chance(aZ.town(),b.home.plot,35)end
end
a.on('night',I.adjust)I.penalty=zCc(5673);
V.register('neighbours','relocate',{'37N','37N'},{home=true,once=true,mins=60,tire=6,run=zCc(4113)})I.rows=zCc(4103);

Sim.coldEnv[3382]=function()return G,a,aO,aZ,at,d,s end
Sim.coldEnv[3894]=function()return G,a end
Sim.coldEnv[4150]=function()return I,a,d,s,yD end
Sim.coldEnv[4662]=function()return G,a,aZ end
Sim.coldEnv[7990]=function()return a,gk,w6 end
end
do
local a=Sim
local s,J,E,y,d=a.U,a.W,a.Hero,a.Town,a.L
local w2='simlang.txt'function a.setLang(gn)a.ru=gn
if a.Map then a.Map.forget()end
if ctx and ctx.storage then pcall(function()ctx.storage:write(w2,gn and'ru'or'en')end)end
s.page=1
end
local function fw()local e=ctx and ctx.budget;if e and e.extend then pcall(e.extend,e)end end
local function n9(a0,pQ)if not(ctx and ctx.after)then return false end
local Y,n,u=pcall(function()return ctx:after(pQ or 30,a0)end)return Y and n~=false and not u
end
function a.relief()if a.Map then a.Map.forget()end
if a.TownArt then a.TownArt.forget()end
if a.House then a.House.forget()end
a.coldTrim(0)a.collect()end
function a.short(be)return be and tostring(be):find('not enough memory',1,true)end
function a.again(b8,a0)local Y,be=a.Log.call(b8,a0)if Y or not a.short(be)then return Y,be end
a.relief()return a.Log.call(b8,a0)
end
local tE
local function pU()local an=s.stack[#s.stack]local bW=an and s.heavy[an[1]]if bW then return bW()end
end
local aw=false
local nU=false
local function vF()if aw then return end
local function cW()aw=false
if s.busy then return end
local dU,eC,kt=pU()
if not dU then return end
if not kt or kt=='now'then s.prepare();s.redraw();return end
fw()a.room()local Y,be=a.Log.call('timer '..tostring(eC),dU)if Y and kt=='spare'then
if pU()then vF()end
return
end
if not Y then
if a.short(be)then a.relief();s.prepare()else a.err=be;a.note(tostring(be))end
s.redraw()elseif pU()then vF()else s.redraw()end
end
aw=true
if not n9(cW,60)then cW()end
end
function s.prepare()if s.busy then return end
local dU,eC,kt=pU()if kt=='now'and not nU then
local Y,be=a.again('make '..tostring(s.stack[#s.stack][1]),dU)
if not Y then a.err=be;a.note(tostring(be));return end
dU,eC,kt=pU()end
if not dU then return end
if kt and kt~='now'then return vF()end
local function cW()fw()if not s.busy then return end
local Y,be=a.Log.call('timer '..tostring(eC),dU)
s.busy,s.busyGo=nil,nil
if not Y and a.short(be)and not tE then tE=true;a.relief();s.prepare();s.redraw();return end
if Y then tE=nil end
if not Y then a.err=be;a.note(tostring(be))else
s.prepare()if s.busy==eC then return end
end
s.redraw()end
s.busy,s.busyGo=eC,cW
if not n9(cW)then cW()end
end
function a.begin(db,se,aA,Aw,cN,pS)local cn=(ctx and ctx.clock and ctx.clock.millis and math.tointeger(ctx.clock:millis()//1)or 1)%1000000+db
if cN and cN~=''then cn=tonumber(cN)+db*1000000 end
J.size(a.Create and a.Create.size)
a.prepareSave()local bL=J.make(cn,db,pS)s.home('gen',20)local function gN()local q=a.st
q.level=a.Create.level or 2
local gb={}for z,c in ipairs(q.towns)do gb[#gb+1]={z,y.pop(c)}end
table.sort(gb,function(i,e)return i[2]<e[2]end)
local z=se==3 and 1 or se==2 and gb[#gb*3//4][1]or gb[#gb//4][1]if Aw and a.Story then a.Story.begin(Aw,aA);a.Create.p=nil
else
E.new(z,aA)local a5=E.age()if a5==17 then a.news({'37R','37R'},z,y.pair(q.towns[z]))
else a.news({'37S','37S'},z,y.pair(q.towns[z]))end
end
a.TownArt.forget();a.Map.forget();a.Map.center,a.Map.sel,a.Map.trace,a.Map.pin=nil,nil,nil,nil
a.fire('begin')a.save()s.home('hero')
if a.Story then a.Story.tick()end
end
local oN,y2=false,a.memKB()local cW
local function ql()if not oN or a.genTap~=ql then return end
oN=false
local Y,be=a.Log.call('generation',cW)if not Y then
oN,bL,a.genTap,a.st=false,nil,nil,nil
a.err=be
s.home('start')a.note(tostring(be))s.redraw()end
end
cW=function()while bL do
fw()local bm=bL()if bm==0 then
bL,a.genTap=nil,nil
a.collect()gN()break
end
if a.memKB()>y2+96 then
a.collect()y2=a.memKB()end
s.stack[1][2]=bm
oN=n9(ql)if oN then break end
end
s.redraw()end
a.genTap,oN=ql,true
if not n9(ql)then ql()end
end
function on_load(o)ctx=o or ctx
local en=a.Log.clock()a.measure()local Y,l=pcall(function()return ctx.storage:read(w2)end)a.ru=Y and type(l)=='string'and l:match('^ru')~=nil
a.Log.start()s.home('start')a.Log.took('open',en)end
function on_draw(i,e)local t=e or i
local en,Z=a.Log.clock(),s.stack[#s.stack]a.Log.counted()fw()local function AR()if not s.busy then s.prepare()end end
nU=true
local Y,be=a.again('prepare',AR)
if Y then Y,be=a.again('draw',function()AR();s.draw(t)end)end
nU=false
if not Y then t:clear(0);pcall(function()t:text(8,8,'ERR',{font=s.font(20)});t:text_box(8,40,464,700,tostring(be),{font=s.font(16)})end);a.err=be end
a.Log.frame(Z and Z[1]or'-',en)
end
local rm,rn
function on_input(o,u)if not u then u=o else ctx=o or ctx end
a.Log.counted()fw()local bQ=true
local Y,be=a.Log.call('input',function()if u.type=='key'then
if u.phase and u.phase~=(u.key=='back'and'up'or'down')then return end
bQ=s.key(u.key)
if bQ==false and u.key=='back'then return end
elseif u.type=='pointer'and u.phase=='down'then rm,rn=u.x or 0,u.y or 0;return
elseif u.type=='pointer'and u.phase=='up'or u.type=='touch'then
local h,m=u.x or 0,u.y or 0
local ay,w=h-(rm or u.down_x or h),m-(rn or u.down_y or m)
rm,rn=nil,nil
if a.genTap then a.genTap()elseif s.busy then s.busyGo()elseif not s.swipe(ay,w)then s.tap(h,m)end
else
if u.phase=='cancel'then rm,rn=nil,nil end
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
local W,P,M=a.clamp,math.max,math.min
local b9,aZ=a.Hall,a.House
local T={} zZz.T0=T;local aH=zCc(5426);
local D1={{'37T','37T'},{'37U','37U'},{'37V','37V'},{'37W','37W'}}
local xm={2,4,2,5}local sX=zCc(4649);
local ch=zCc(4650);
local ga=zCc(4651);
local vR=zCc(4652);
local aL=zCc(4653);
local vf=zCc(4654);
local ff=zCc(7955);
s.screens.project=zCc(4655)
s.screens.tender=zCc(5427)
local vc=zCc(5210);
b9.selfSite=zCc(7956);
local dU=zCc(7957);
s.spotMore[#s.spotMore+1]=zCc(5211)

Sim.coldEnv[4664]=function()return D1,G,W,a,aH,aL,aZ,ag,ch,d,ga,s,sX,vR,vf,xm,y,zZz end
Sim.coldEnv[5176]=function()return a,d,dU,vc,y end
Sim.coldEnv[5432]=function()return G,a,aH,aL,ag,b9,ch,d,ff,vf,y,zZz end
Sim.coldEnv[7992]=function()return E,M,W,a,aZ,ag,b9,d,s,vR,vc,vf,y,zZz end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local s,d,G,V,U,aa=a.U,a.L,a.Town,a.A,a.Check,a.People
local aM={}a.Career=aM
local tR={clinic=1,hospital=1,pharmacy=1,police=2,court=2,school=3,college=3,university=3,library=3,plant=4,workshop=4,factory=4,mine=4,sawmill=4,fire=4,paper=5,station=6,depot=6,port=6,bank=7,offices=7,
townhall=8,post=8,market=9,shop=9,store=9,tavern=10,restaurant=10,cafe=10,inn=10,farm=11,fishery=11}local lN=a.data(1902,12,12,nil)
local fm=zCc(3370);
aM.field=fm
aM.spec=zCc(5664);
aM.bonus=zCc(4941);
aM.member=zCc(5423);
aM.support=zCc(7958);
aM.shift=zCc(7959);
local bW=zCc(7960);
V.register('specialize','career',{'38X','38X'},{mins=120,tire=8,test=bW,run=zCc(7961)})local HX={{'38Z','38Z'},{'38a','38a'},{'38b','38b'}}local lC={{'38c','38c'},{'38d','38d'},{'38e','38e'},{'38f','38f'}}
V.register('teamwork','career',{'1QD','1QD'},{mins=60,tire=8,test=zCc(7962),run=zCc(7963)})s.screens.career=zCc(3371)
s.screens.team=zCc(5424)

Sim.coldEnv[3385]=function()return G,U,a,d,fm,lN,s,tR end
Sim.coldEnv[4921]=function()return aM end
Sim.coldEnv[5433]=function()return HX,a,aM,aa,d,lC,s end
Sim.coldEnv[5689]=function()return fm,lN end
Sim.coldEnv[7993]=function()return U,a,aM,aa,d,fm,lN end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local s,d,G,U,aj=a.U,a.L,a.Town,a.Check,a.Scene
local I={}a.Chains=I
I.list=a.data(1914,15,15,nil)local bD=zCc(4942);
local s_=zCc(2588);
local I0=zCc(2589);
local Cr=zCc(2590);
local gN=zCc(4943);
I.tick=zCc(2591);
a.on('week',I.tick)local pc=zCc(4944);
local uk=zCc(4945);
I.answer=zCc(5121);
local function fZ(i3)return{function(i)local u=I.list:get(i.id)
local aX=i3==1 and a.T(u[5+i.stage*2])or d(-13008)return aX..' · '..U.word((U.odds(pc(i,i3))))end,function(i)return I.answer(i,i3)end}end
aj.def('chapter',{t=zCc(5122),
who=function(i)return bD(i.uid)end,x=zCc(5123),o={fZ(1),fZ(2),{{'3BK','3BK'},function(i)return I.answer(i,3)end}}})s.screens.chapters=zCc(3384)
s.dealsMore[#s.dealsMore+1]={{'37I','37I'},'chapters'}
Sim.coldEnv[2618]=function()return Cr,G,I,I0,U,a,aj,bD,gN,s_ end
Sim.coldEnv[3386]=function()return G,I,a,d end
Sim.coldEnv[4922]=function()return G,I,U,a,bD end
Sim.coldEnv[5178]=function()return Cr,I,U,a,d,gN,pc,uk end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local s,d,aZ,G,V=a.U,a.L,a.Hero,a.Town,a.A
local ak={}a.Dashboard=ak
local function ds(aX,H4,cJ)return{aX,function()s.go(H4,cJ)end}end
ak.rows=zCc(2602);
local BH={{'3Bi','3Bi'},{'3Bj','3Bj'},{'00q','00q'},{'3Bk','3Bk'},{'3Bl','3Bl'},{'3Bm','3Bm'}}
local Ac=zCc(3586);
ak.compare=zCc(3606);
s.screens.compare=zCc(3607)
s.screens.city_card=zCc(3587)
s.dealsMore[#s.dealsMore+1]={{'0DK','0DK'},'compare'}
Sim.coldEnv[2619]=function()return G,V,a,d,ds,s end
Sim.coldEnv[3643]=function()return Ac,BH,G,a,aZ,ak,d,s end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local s,d,V,aZ,G,at=a.U,a.L,a.A,a.Hero,a.Town,a.money
local ah={}a.Funds=ah
local b1={{'3Bx','3Bx'},{'3By','3By'},{'3Bz','3Bz'},{'077','077'},{'3B+','3B+'},{'3B-','3B-'},{'3C0','3C0'},
{'3C1','3C1'},{'3C2','3C2'},{'3C3','3C3'},{'3C4','3C4'},{'1Od','1Od'},{'3C5','3C5'},{'3C6','3C6'},{'3C7','3C7'},{'3C8','3C8'}
}local mD={living=15,hobby=16,biz=13,wages=13,loan=14,interest=14,debt=14,buy_food=4,meal=4,dine=4,snack=4,coffee=4,rent=5,keep=5,fuel=5,house=5,repair=5,doctor=6,ward=6,medicine=6,exam=6,cast=6,cure=6,calldoc=6,medical=6,go=7,trip=7,fare=7,ride=7,tax=8,state=8,estate=8,study=9,enrol=9,project=10,build=10,land=10}
function ah.record(q,go,pm,N,aR)local mw,t2=go=='hero'or go=='bank',pm=='hero'or pm=='bank'local b=q.hero
if not b or mw==t2 or not b.accounts then return end
if a.Bio and aR~='estate'then a.Bio.record(b,mw,N)end
local j=q.day%28+1
local aO=b.accounts[j]
if not aO or aO[1]~=q.day then aO={q.day};b.accounts[j]=aO end
local g=mw and(mD[aR]or 11)or aR=='gig'and 12 or(aR=='wages'or aR=='bonus'or aR=='salary')and 1
or(aR=='profit'or aR=='biz'or aR=='dividend')and 2 or 3
aO[g+1]=(aO[g+1]or 0)+(mw and-N or N)
end
local rK=zCc(3885);
a.on('begin',function()rK(a.st)end)ah.total=zCc(3364);
function ah.signed(k)return(k>0 and'+'or'')..at(k)end
function ah.net(c,fT)local Gu,Iz=aZ.tax(c,fT)return fT-Gu-Iz
end
ah.forecast=zCc(3365);
s.screens.budget=zCc(3366)
s.dealsMore[#s.dealsMore+1]={{'3C9','3C9'},'budget'}
Sim.coldEnv[3388]=function()return G,V,a,aZ,ah,at,b1,d,s end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local s,d,ah=a.U,a.L,a.Family
local I={}a.Household=I
local v4={{{'3CM','3CM'},2,-3,2,{'3CN','3CN'}},{{'3CO','3CO'},5,6,0,{'3CP','3CP'}},
{{'3CQ','3CQ'},3,2,1,{'3CR','3CR'}},{{'3CS','3CS'},4,-5,3,{'3CT','3CT'}},{{'3CU','3CU'},1,-6,0,{'3CV','3CV'}}}
I.style=zCc(7964);
I.grow=zCc(7965);
a.on('week',function()local q=a.st
if q.fam and not q.hero.dead then for B,g in ipairs(q.fam.kids)do I.grow(g)end end
end)s.screens.parenting=zCc(4611)
local qt=zCc(7966);
I.share=zCc(7967);
I.split=zCc(7968);
s.screens.testament=zCc(5429)
s.dealsMore[#s.dealsMore+1]={{'0zo','0zo'},'testament'}
Sim.coldEnv[4669]=function()return I,a,ah,d,s,v4 end
Sim.coldEnv[5437]=function()return I,a,ah,d,qt,s end
Sim.coldEnv[7997]=function()return a,ah,d,qt,v4 end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local s,d,aZ,G=a.U,a.L,a.Hero,a.Town
local I={}a.Legacy=I
local nI=zCc(5124);
local km={honest={'3Cg','3Cg'},crook={'3Ch','3Ch'},kind={'3Ci','3Ci'},cruel={'3Cj','3Cj'},
brave={'3Ck','3Ck'},coward={'3Cl','3Cl'},generous={'3Cm','3Cm'},greedy={'3Cn','3Cn'},diligent={'3Co','3Co'},lazy={'3Cp','3Cp'},careful={'3Cq','3Cq'},reckless={'3Cr','3Cr'},
loyal={'3Cs','3Cs'},faithless={'3Ct','3Ct'},modest={'3Cu','3Cu'},vain={'3Cv','3Cv'}}I.deed=zCc(5125);
s.screens.deeds=zCc(3622)
local gg=zCc(4398);
function I.loss(b,g,k)b.damage=b.damage or{}b.damage[g]=(b.damage[g]or 0)+k
end
local function bV(b,g)b.exposure=b.exposure or{}b.exposure[g]=(b.exposure[g]or 0)+1
end
a.on('night',function(b8)
local b=a.st.hero
if b8=='street'then bV(b,'street')end
if b.food==0 then bV(b,'hungry')end
if b.ill then bV(b,'ill')end
if b.mood<15 then bV(b,'low')end
end)local u0={{'0GZ','0GZ'},{'0Ga','0Ga'},{'0Gb','0Gb'}}s.bare.mortality=true
s.screens.mortality=zCc(4399)
local sC=zCc(4392);
local oq=zCc(7969);
I.project=zCc(7970);
I.site=zCc(7971);
I.dispatch=zCc(7972);
I.article=zCc(7973);
function I.anniversary()local q=a.st
for B,c in ipairs(q.towns)do
if c.chron then
for B,n in ipairs(c.chron)do
if not n.follow and q.day-n.day>=336 then
n.follow,n.people,n.elapsed=sC(a.Civic.scales(c)),G.pop(c),q.day-n.day
I.dispatch({day=q.day,town=c.id,id=n.id,who=n.who,elapsed=n.elapsed,pop=n.pop,people=n.people,after=n.after,follow=n.follow})
a.Press.note('life',{'3D7','3D7'},
0,G.pair(c),a.Civic.projectName(n.id),n.who,n.elapsed,n.pop,n.people,table.concat(n.follow,' / '))end
end
end
end
end
a.on('week',I.anniversary)local db=zCc(7974);
s.screens.local_history=zCc(4393)
I.bequeath=zCc(7975);
local A3={{'3DG','3DG'},{'3DH','3DH'},{'3DI','3DI'},{'3DJ','3DJ'},{'3DK','3DK'}}s.screens.legacy=zCc(4370)
s.dealsMore[#s.dealsMore+1]={{'2Sn','2Sn'},'legacy'}

Sim.coldEnv[3646]=function()return G,a,d,km end
Sim.coldEnv[4414]=function()return A3,G,a,aZ,d,db,gg,s,sC,u0 end
Sim.coldEnv[5182]=function()return a,nI end
Sim.coldEnv[7998]=function()return G,a,aZ,d,nI,oq,sC end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,s,aZ=a.L,a.U,a.Hero
local aU={}a.Living=aU
local rN={{{'3DO','3DO'},35,{'3DP','3DP'}},{{'3DQ','3DQ'},20,{'3DR','3DR'}},{{'3DS','3DS'},30,{'3DT','3DT'}},
{{'3DU','3DU'},42,{'3DV','3DV'}},{{'3DW','3DW'},24,{'3DX','3DX'}},{{'3DY','3DY'},48,{'3DZ','3DZ'}},{{'3Da','3Da'},25,{'3Db','3Db'}},
{{'3Dc','3Dc'},65,{'3Dd','3Dd'}}}local ul=zCc(3119);
local function c3(j,k)return a.px(rN[j][2]*(k==2 and 3 or k))end
aU.quote=zCc(3367);
aU.fare=zCc(5441);
aU.week=zCc(2592);
a.on('week',aU.week)s.screens.living=zCc(4390)
s.dealsMore[#s.dealsMore+1]={{'1Q+','1Q+'},'living'}

Sim.coldEnv[2623]=function()return a,aZ,c3,rN,ul end
Sim.coldEnv[3135]=function()return a end
Sim.coldEnv[3391]=function()return a,c3,rN,ul end
Sim.coldEnv[4415]=function()return a,aU,c3,d,rN,s,ul end
Sim.coldEnv[5439]=function()return a end
end

end}
