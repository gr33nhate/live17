return{function(...)
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,G,w,s,af,E=a.L,a.T,a.Town,a.U,a.K,a.Hero
local V,N=a.clamp,math.max
local bU={}a.Hall=bU
local aH=a.data(1681,3,3,nil)bU.KIND=aH
local BA=a.data(1684,3,3,nil)local gZ=zCc(7945);
bU.crews=gZ
bU.crewName=zCc(7946);
bU.fame=zCc(7947);
bU.price=zCc(7948);
bU.done=zCc(7949);
bU.late=zCc(7950);
bU.skimp=zCc(7951);
local mZ=zCc(5427);
local kh=zCc(5428);
bU.payer=kh
bU.mayorHere=mZ
local na=zCc(7952);
bU.purse=na
local bk=zCc(7953);
bU.acc=bk
local oF=zCc(5448);
bU.razeCost=oF
bU.canRaze=zCc(7954);
a.on('week',zCc(2584))local ue=zCc(7955);
local qO=zCc(7956);
bU.razing=zCc(5429);
a.on('week',function()local q=a.st
if not q or not q.towns then return end
for C,b in ipairs(q.towns)do
if b.rz then
for j,l in pairs(b.rz)do
l[1]=l[1]-1
if l[1]<=0 then
b.rz[j]=nil
local f=w.at(b,j)b.plots[j]=l[4]and 2<<16 or 0
w.touch(b)bU.done(gZ(b)[l[2]]or gZ(b)[3],l[3])if f then a.news({'2h8','2h8'},b.id,f.name)end
end
end
if not next(b.rz)then b.rz=nil end
end
end
end)bU.panel=zCc(4399);
bU.crewRows=zCc(7957);
s.screens.crew=zCc(3623)
local bD={} zZz.bD0=bD;
local function gf()return{{'h',d(-10978)}}end
s.screens.repair=zCc(4878)
local nj={} zZz.nj1=nj;s.screens.hall_raze=zCc(4113)
s.spotMore[#s.spotMore+1]=zCc(5430)

Sim.coldEnv[2608]=function()return a,aH,bU,bk,gZ,na,w end
Sim.coldEnv[3632]=function()return BA,E,G,V,a,aH,bU,d,gZ,w end
Sim.coldEnv[4144]=function()return G,a,bU,d,gZ,gf,oF,qO,s,ue,w,zZz end
Sim.coldEnv[4400]=function()return G,a,bU,d,kh,s,w end
Sim.coldEnv[4912]=function()return G,N,V,a,aH,bU,d,gZ,gf,kh,na,w,zZz end
Sim.coldEnv[5424]=function()return N,a,bU,d,kh,mZ,oF,s,w end
Sim.coldEnv[7984]=function()return G,N,V,a,aH,af,bU,bk,d,gZ,kh,mZ,na,oF,s,ue,w end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,ag,af,J,w,E,s=a.L,a.F,a.K,a.W,a.Town,a.Hero,a.U
local V,L,N,a6=a.clamp,math.min,math.max,a.hash
local it={}a.Life=it
local sQ=zCc(3638);
it.drivers=sQ
local function gt()local q=a.st
if not q or not q.hero then return end
q.px,q.wx=q.px or 10000,q.wx or 10000
local i=sQ()local v=q.px*i//48000
if v==0 and i>0 and a6(q.seed,q.day,9801)%48000<q.px*i%48000 then v=1 end
q.px=V(q.px+v,5000,90000)local fx=q.px-q.wx
q.wx=q.wx+(fx>0 and(fx+11)//12 or fx<0 and fx//24 or 0)end
a.on('week',gt)a.on('year',zCc(7958))it.pct=zCc(3639);
local ny=w.wage
function w.wage(b,aI)return a.wx(ny(b,aI))end
local BV=4
local function cP(b,j)
local v,o=(j-1)//36,(j-1)%36
local h,m=o%6,o//6
local y=0
for b7=-1,1 do
for b3=-1,1 do
local ep,cK=h+b3,m+b7
if(b3~=0 or b7~=0)and ep>=0 and ep<6 and cK>=0 and cK<6 then
local f,g=w.at(b,v*36+cK*6+ep+1)if f then
if w.condOf(g)==0 or w.stageOf(g)==2 then y=y-3
elseif w.stageOf(g)==0 then
if f.id=='park'then y=y+8
elseif f.cat=='prod'then y=y-(f.jobs>=40 and 8 or 4)elseif f.cat=='fun'or af.retail(f)then y=y+2 end
end
end
end
end
end
return V(y,-24,20)end
local function yk(j)local v,o=(j-1)//36,(j-1)%36
if v>0 then return-BV*v end
local l=math.abs(2*(o//6)-5)+math.abs(2*(o%6)-5)
return l<=2 and 15 or l<=4 and 8 or l<=6 and 3 or 0
end
local uH=zCc(3123);
it.townPart=uH
function w.spot(b,j)if not(a.st and j and b.plots[j])then return 100 end
local bM=a.st.day//7
local zs=w.scan(b)
local o=zs.spot
if not o or o.w~=bM then o={w=bM,town=uH(b)};zs.spot=o end
local y=o[j]if not y then
local v=w.wardOf(j)if not o[-v]then o[-v]=(a.Civic.wardInfo(b,v).prestige-5)*2 end
y=V(100+yk(j)+cP(b,j)+o.town+o[-v],40,165)o[j]=y
end
return y
end
it.why=zCc(5431);
local uj=w.rent
function w.rent(b,f,j)
local y=uj(b,f,j)if not j then return y end
local fG=w.spot(b,j)return y*fG//100
end
a.on('week',zCc(2585))function it.fuel(c)local ac=c.home
if not ac or not ac.own or c.dead or c.jail or c.army or not a.winter()then return 0 end
local b=a.st.towns[ac.town]local f=b and w.at(b,ac.plot)return f and a.px(100+L(f.cap,30)*8)or 0
end
a.on('week',function()
local c=a.st and a.st.hero
local K=c and it.fuel(c)or 0
if K==0 then return end
local b=a.st.towns[c.home.town]local dM=L(K,c.cash)if dM>0 then a.pay('hero',{b.id,'biz'},dM,'fuel')end
if dM<K then c.mood=N(0,c.mood-6);a.news({'2i6','2i6'},0)end
end)local w6=s.screens.era
if w6 then
s.screens.era=zCc(3640)
end

Sim.coldEnv[2609]=function()return J,V,a,a6,w end
Sim.coldEnv[3121]=function()return a end
Sim.coldEnv[3633]=function()return a,ag,d,it,sQ,w6 end
Sim.coldEnv[5425]=function()return a,cP,d,uH,w,yk end
Sim.coldEnv[7985]=function()return a,it end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,s,T,aP,_,U=a.L,a.U,a.A,a.Hero,a.People,a.Check
local O={}a.Archive=O
local c_={{'2iB','2iB'},{'2iC','2iC'},{'2iD','2iD'},{'2iE','2iE'},{'2iF','2iF'},{'2iG','2iG'}}
local lf={75,350,270,180,20,10}local dn={{'2iH','2iH'},{'2iI','2iI'},{'2iJ','2iJ'},{'2iK','2iK'}}O.keep=zCc(7959);
O.inherit=zCc(7960);
local nQ=zCc(7961);
local bz=zCc(7962);
local function cQ(j)return a.px(lf[j])end
T.register('souvenir','archive',{'2iM','2iM'},{mins=20,
test=zCc(7963),run=zCc(7964)})local wK=zCc(7965);
s.screens.keeps=zCc(4401)
s.screens.keepsake=zCc(4402)
a.Scene.def('bundle',{t={'2iX','2iX'},x=zCc(7966),
o={{{'2iZ','2iZ'},zCc(7967),can=zCc(7968)},
{{'2ic','2ic'},zCc(7969),can=zCc(7970)},{{'2if','2if'},zCc(7971)}}})local Gy={'speech','talk','money','med','law','cook','eng','surv'}local function eZ(j)return Gy[j-47]end
local F_=zCc(5381);
T.register('shelve','archive',{'2ih','2ih'},{home=true,mins=10,test=zCc(7972),run=zCc(7973)})T.register('studybook','archive',{'2ik','2ik'},{home=true,mins=90,tire=6,once=true,test=zCc(7974),run=zCc(7975)})local xS=zCc(7976);
T.register('booktalk','archive',{'2in','2in'},{mins=45,tire=3,once=true,test=zCc(7977),run=zCc(7978)})s.screens.shelf=zCc(5382)
s.personMore[#s.personMore+1]=zCc(7979)
O.rows=zCc(3130);
a.on('week',function()local q,c=a.st,a.st.hero
if c.dead or c.jail or c.army or q.way then return end
if q.mil and q.mil.vet and(q.mil.vet.m or 0)>0 then O.keep(4)end
if q.day%28~=0 or not c.keeps or c.home or a.Scene.waiting()>0 or not a.Town.rail(aP.town())then return end
if a.hash(q.seed,q.day,94)%12~=0 then return end
for j=1,#c_ do
if nQ(c,j)then
local i={i=j}for C,g in ipairs(c.pp)do if g.rel>=40 and g.town==c.town then i.uid=a.Memory.id(g);break end end
a.Scene.push('bundle',i);break
end
end
end)
Sim.coldEnv[3122]=function()return d,s end
Sim.coldEnv[4402]=function()return _,a,c_,d,dn,nQ,s,wK end
Sim.coldEnv[5426]=function()return F_,U,a,aP,d,eZ,s end
Sim.coldEnv[7986]=function()return T,U,_,a,aP,bz,cQ,c_,d,eZ,nQ,s,xS end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,s,aP,G,T=a.L,a.U,a.Hero,a.Town,a.A
local O={}a.Bio=O
function O.record(c,ly,K)local r=a.st.wk
local l=r and(r.pending or(r.rem or 0)>0 and r.report)if l and c==a.st.hero then
local I=ly and'outflow'or'inflow'if not r.pending then I='pause'..I end
l[I]=(l[I]or 0)+K
end
local f=ly and'spentLife'or'earnedLife'local y=c[f]or{0,0}local dT=y[2]+K%100000000
y[1],y[2]=y[1]+K//100000000+dT//100000000,dT%100000000
c[f]=y
end
local aq=zCc(3341);
O.post=zCc(3893);
local mR=zCc(3894);
O.init=mR
a.on('load',mR)a.on('begin',function()mR(a.st);O.post(a.st.hero)end)O.event=zCc(4657);
local function aJ(e,du,dz,y)e[#e+1]={'r',d(du,dz),tostring(y)}end
s.screens.biography=zCc(3342)
local wW=zCc(4637);
O.speed=zCc(7980);
function O.adjust()local c,q=a.st.hero,a.st
if not c or c.dead or c.jail or c.army or q.way then return end
if not c.home or c.home.town~=c.town or c.homeDay==q.day then return end
c.homeDay=q.day
if c.settled~=c.town then
c.settled,c.adjust=c.town,56
a.news({'2i-','2i-'},0,G.pair(aP.town()))
end
if(c.adjust or 0)>0 then
c.adjust=math.max(0,c.adjust-O.speed(c))if c.adjust==0 then
a.Mind.change(c,-10);a.Self.fame(c.town,2)a.news({'2j0','2j0'},0,G.pair(aP.town()))elseif q.day%7==0 then a.Mind.change(c,5)end
end
if q.day%28~=0 then return end
local p=wW(c)if p.clean<=3 then aP.fx({clean=-6})elseif p.clean>=8 then aP.fx({clean=5})end
if p.safe<=3 then a.Mind.change(c,4)end
if p.prestige>=7 and#c.pp<a.People.MAX()then a.People.chance(aP.town(),c.home.plot,35)end
end
a.on('night',O.adjust)O.penalty=zCc(5909);
T.register('neighbours','relocate',{'2j1','2j1'},{home=true,once=true,mins=60,tire=6,run=zCc(4132)})O.rows=zCc(4122);

Sim.coldEnv[3379]=function()return G,a,aJ,aP,aq,d,s end
Sim.coldEnv[3891]=function()return G,a end
Sim.coldEnv[4147]=function()return O,a,d,s,wW end
Sim.coldEnv[4659]=function()return G,a,aP end
end
do
local a=Sim
local s,J,E,w,d=a.U,a.W,a.Hero,a.Town,a.L
local vu='simlang.txt'function a.setLang(du)a.ru=du
if ctx and ctx.storage then pcall(function()ctx.storage:write(vu,du and'ru'or'en')end)end
s.page=1
end
local function fh(Ew)local e=ctx and ctx.budget;if e and e.extend then pcall(e.extend,e,Ew or 4000)end end
local function tA(a3)if not(ctx and ctx.after)then return false end
local aa,l,u=pcall(function()return ctx:after(30,a3)end)return aa and l~=false and not u
end
function a.relief()if a.Map then a.Map.forget()end
if a.TownArt then a.TownArt.forget()end
if a.House then a.House.forget()end
a.coldTrim(0)a.collect()end
function a.short(bH)return bH and tostring(bH):find('not enough memory',1,true)end
function a.again(cM,a3)local aa,bH=a.Log.call(cM,a3)if aa or not a.short(bH)then return aa,bH end
a.relief()return a.Log.call(cM,a3)
end
local r8
function s.prepare()local av=s.stack[#s.stack]local bL=av and s.heavy[av[1]]if not bL or s.busy then return end
local fV,fH=bL()if not fV then return end
local function dk()fh(30000)if not s.busy then return end
local aa,bH=a.Log.call('timer '..tostring(fH),fV)
s.busy,s.busyGo=nil,nil
if not aa and a.short(bH)and not r8 then r8=true;a.relief();s.prepare();s.redraw();return end
if aa then r8=nil end
if not aa then a.err=bH;a.note(tostring(bH))else s.prepare()end
s.redraw()end
s.busy,s.busyGo=fH,dk
if not tA(dk)then dk()end
end
function a.begin(cY,yL,aw,qy,cy,ox)local cf=(ctx and ctx.clock and ctx.clock.millis and math.tointeger(ctx.clock:millis()//1)or 1)%1000000+cY
if cy and cy~=''then cf=tonumber(cy)+cY*1000000 end
J.size(a.Create and a.Create.size)
a.prepareSave()local b_=J.make(cf,cY,ox)s.home('gen',20)local function hu()local q=a.st
q.level=a.Create.level or 2
local fD={}for z,b in ipairs(q.towns)do fD[#fD+1]={z,w.pop(b)}end
table.sort(fD,function(i,e)return i[2]<e[2]end)
local z=yL==3 and 1 or yL==2 and fD[#fD*3//4][1]or fD[#fD//4][1]if qy and a.Story then a.Story.begin(qy,aw);a.Create.p=nil
else
E.new(z,aw)a.news({'2j5','2j5'},z,w.pair(q.towns[z]))
end
a.TownArt.forget();a.Map.forget();a.Map.center,a.Map.sel,a.Map.trace,a.Map.pin=nil,nil,nil,nil
a.fire('begin')a.save()s.home('hero')if a.Story then a.Story.tick()end
end
local nz,xf=false,a.memKB()local dk
local function oU()if not nz or a.genTap~=oU then return end
nz=false
local aa,bH=a.Log.call('generation',dk)if not aa then
nz,b_,a.genTap,a.st=false,nil,nil,nil
a.err=bH
s.home('start')a.note(tostring(bH))s.redraw()end
end
dk=function()while b_ do
fh(20000)local bi=b_()if bi==0 then
b_,a.genTap=nil,nil
a.collect()hu()break
end
if a.memKB()>xf+96 then
a.collect()xf=a.memKB()end
s.stack[1][2]=bi
nz=tA(oU)if nz then break end
end
s.redraw()end
a.genTap,nz=oU,true
if not tA(oU)then oU()end
end
function on_load(o)ctx=o or ctx
a.measure()local aa,n=pcall(function()return ctx.storage:read(vu)end)a.ru=not(aa and type(n)=='string'and n:match('^en'))a.Log.start()s.home('start')end
function on_draw(i,e)local t=e or i
fh()local function yV()if not s.busy then s.prepare()end end
local aa,bH=a.again('prepare',yV)if aa then aa,bH=a.again('draw',function()yV();s.draw(t)end)end
if not aa then t:clear(0);pcall(function()t:text(8,8,'ERR',{font=s.font(20)});t:text_box(8,40,464,700,tostring(bH),{font=s.font(16)})end);a.err=bH end
end
local sN,sO
function on_input(o,u)if not u then u=o else ctx=o or ctx end
fh()local bN=true
local aa,bH=a.Log.call('input',function()if u.type=='key'then
if u.phase and u.phase~='down'then return end
bN=s.key(u.key)elseif u.type=='pointer'and u.phase=='down'then sN,sO=u.x or 0,u.y or 0;return
elseif u.type=='pointer'and u.phase=='up'or u.type=='touch'then
local h,m=u.x or 0,u.y or 0
local aC,y=h-(sN or u.down_x or h),m-(sO or u.down_y or m)sN,sO=nil,nil
if a.genTap then a.genTap()elseif s.busy then s.busyGo()elseif not s.swipe(aC,y)then s.tap(h,m)end
else return end
if a.Story and a.st and a.st.hero then a.Story.tick();if a.Scene then a.Scene.tick()end end
s.prepare()s.redraw()end)if not aa then a.err=bH;a.note(tostring(bH));s.redraw()end
return bN
end
function on_tick()end
function on_resume()s.redraw()end
function on_leave()
local aa=not(a.st and a.st.hero)or a.st.hero.dead or a.save()a.Log.leave()return aa
end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,G,w,s,af,E=a.L,a.T,a.Town,a.U,a.K,a.Hero
local V,N,L=a.clamp,math.max,math.min
local bU,aP=a.Hall,a.House
local S={} zZz.S0=S;local aN=zCc(5659);
local BS={{'2j6','2j6'},{'2j7','2j7'},{'2j8','2j8'},{'2j9','2j9'}}
local vM={2,4,2,5}local rs=zCc(4869);
local bW=zCc(4870);
local f2=zCc(4871);
local up=zCc(4872);
local aI=zCc(4873);
local tU=zCc(4874);
local eL=zCc(7981);
s.screens.project=zCc(4875)
s.screens.tender=zCc(5660)
local tR=zCc(5432);
bU.selfSite=zCc(7982);
local fV=zCc(7983);
s.spotMore[#s.spotMore+1]=zCc(5433)

Sim.coldEnv[4917]=function()return BS,G,V,a,aI,aN,aP,af,bW,d,f2,rs,s,tU,up,vM,w,zZz end
Sim.coldEnv[5429]=function()return a,d,fV,tR,w end
Sim.coldEnv[5685]=function()return G,a,aI,aN,af,bU,bW,d,eL,tU,w,zZz end
Sim.coldEnv[7989]=function()return E,L,V,a,aP,af,bU,d,s,tR,tU,up,w,zZz end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local s,d,G,T,U,_=a.U,a.L,a.Town,a.A,a.Check,a.People
local a7={}a.Career=a7
local sn={clinic=1,hospital=1,pharmacy=1,police=2,court=2,school=3,college=3,university=3,library=3,plant=4,workshop=4,factory=4,mine=4,sawmill=4,fire=4,paper=5,station=6,depot=6,port=6,bank=7,offices=7,
townhall=8,post=8,market=9,shop=9,store=9,tavern=10,restaurant=10,cafe=10,inn=10,farm=11,fishery=11}local n7=a.data(1687,12,12,nil)
local eU=zCc(3371);
a7.field=eU
function a7.spec(c,B)local x=c.trades and eU(B or c.job)local l=x and c.trades[x]return l and n7:get(x)[l.pick]
end
a7.bonus=zCc(5153);
a7.member=zCc(5656);
a7.support=zCc(7984);
a7.shift=zCc(7985);
local bL=zCc(7986);
T.register('specialize','career',{'2kA','2kA'},{mins=120,tire=8,test=bL,run=zCc(7987)})local FC={{'2kC','2kC'},{'2kD','2kD'},{'2kE','2kE'}}local kF={{'2kF','2kF'},{'2kG','2kG'},{'2kH','2kH'},{'2kI','2kI'}}
T.register('teamwork','career',{'1Ez','1Ez'},{mins=60,tire=8,test=zCc(7988),run=zCc(7989)})s.screens.career=zCc(3372)
s.screens.team=zCc(5657)

Sim.coldEnv[3382]=function()return G,U,a,d,eU,n7,s,sn end
Sim.coldEnv[5174]=function()return a7 end
Sim.coldEnv[5686]=function()return FC,_,a,a7,d,kF,s end
Sim.coldEnv[7990]=function()return U,_,a,a7,d,eU,n7 end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local s,d,G,U,am=a.U,a.L,a.Town,a.Check,a.Scene
local O={}a.Chains=O
O.list=a.data(1699,15,15,nil)local bz=zCc(5154);
local ru=zCc(2586);
local GG=zCc(2587);
local Ar=zCc(2588);
local hu=zCc(5155);
O.tick=zCc(2589);
a.on('week',O.tick)local nX=zCc(5156);
local sS=zCc(5157);
O.answer=zCc(5158);
local function fC(ii)return{function(i)local u=O.list:get(i.id)local aU=ii==1 and a.T(u[5+i.stage*2])or d(-11321)return aU..' · '..U.word((U.odds(nX(i,ii))))end,function(i)return O.answer(i,ii)end}
end
am.def('chapter',{t=zCc(5159),who=function(i)return bz(i.uid)end,x=zCc(5160),o={fC(1),fC(2),{{'2mz','2mz'},function(i)return O.answer(i,3)end}}})s.screens.chapters=zCc(3385)
s.dealsMore[#s.dealsMore+1]={{'2iy','2iy'},'chapters'}
Sim.coldEnv[2615]=function()return Ar,G,GG,O,U,a,am,bz,hu,ru end
Sim.coldEnv[3383]=function()return G,O,a,d end
Sim.coldEnv[5175]=function()return Ar,G,O,U,a,bz,d,hu,nX,sS end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local s,d,aP,G,T=a.U,a.L,a.Hero,a.Town,a.A
local ak={}a.Dashboard=ak
local function c9(aU,FK,cw)return{aU,function()s.go(FK,cw)end}end
ak.rows=zCc(2817);
local zG={{'2nM','2nM'},{'2nN','2nN'},{'00q','00q'},{'2nO','2nO'},{'2nP','2nP'},{'2nQ','2nQ'}}
local yj=zCc(3595);
ak.compare=zCc(3615);
s.screens.compare=zCc(3616)
s.screens.city_card=zCc(3596)
s.dealsMore[#s.dealsMore+1]={{'0DD','0DD'},'compare'}
Sim.coldEnv[2872]=function()return G,T,a,c9,d,s end
Sim.coldEnv[3640]=function()return G,a,aP,ak,d,s,yj,zG end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local s,d,T,aP,G,aq=a.U,a.L,a.A,a.Hero,a.Town,a.money
local ag={}a.Funds=ag
local c_={{'2nb','2nb'},{'2nc','2nc'},{'2nd','2nd'},{'077','077'},{'2ne','2ne'},{'2nf','2nf'},{'2ng','2ng'},
{'2nh','2nh'},{'2ni','2ni'},{'2nj','2nj'},{'2nk','2nk'},{'1DN','1DN'},{'2nl','2nl'},{'2nm','2nm'},{'2nn','2nn'},{'2no','2no'}
}local lE={living=15,hobby=16,biz=13,wages=13,loan=14,interest=14,debt=14,buy_food=4,meal=4,dine=4,snack=4,coffee=4,rent=5,keep=5,fuel=5,house=5,repair=5,doctor=6,ward=6,medicine=6,exam=6,cast=6,cure=6,calldoc=6,medical=6,go=7,trip=7,fare=7,ride=7,tax=8,state=8,estate=8,study=9,enrol=9,project=10,build=10,land=10}
function ag.record(q,fS,n4,K,aL)local ly,sC=fS=='hero'or fS=='bank',n4=='hero'or n4=='bank'local c=q.hero
if not c or ly==sC or not c.accounts then return end
if a.Bio and aL~='estate'then a.Bio.record(c,ly,K)end
local j=q.day%28+1
local aJ=c.accounts[j]
if not aJ or aJ[1]~=q.day then aJ={q.day};c.accounts[j]=aJ end
local f=ly and(lE[aL]or 11)or aL=='gig'and 12 or(aL=='wages'or aL=='bonus'or aL=='salary')and 1
or(aL=='profit'or aL=='biz'or aL=='dividend')and 2 or 3
aJ[f+1]=(aJ[f+1]or 0)+(ly and-K or K)
end
local mR=zCc(3895);
a.on('begin',function()mR(a.st)end)a.on('load',mR)ag.total=zCc(3365);
function ag.signed(k)return(k>0 and'+'or'')..aq(k)end
function ag.net(b,fl)local Ea,Ge=aP.tax(b,fl)return fl-Ea-Ge
end
ag.forecast=zCc(3366);
s.screens.budget=zCc(3367)
s.dealsMore[#s.dealsMore+1]={{'2np','2np'},'budget'}
Sim.coldEnv[3385]=function()return G,T,a,aP,ag,aq,c_,d,s end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local s,d,ag=a.U,a.L,a.Family
local O={}a.Household=O
local uB={{{'2o0','2o0'},2,-3,2,{'2o1','2o1'}},{{'2o2','2o2'},5,6,0,{'2o3','2o3'}},
{{'2o4','2o4'},3,2,1,{'2o5','2o5'}},{{'2o6','2o6'},4,-5,3,{'2o7','2o7'}},{{'2o8','2o8'},1,-6,0,{'2o9','2o9'}}}
O.style=zCc(7990);
O.grow=zCc(7991);
a.on('week',function()local q=a.st
if q.fam and not q.hero.dead then for C,f in ipairs(q.fam.kids)do O.grow(f)end end
end)s.screens.parenting=zCc(4628)
local o1=zCc(7992);
O.share=zCc(7993);
O.split=zCc(7994);
s.screens.testament=zCc(5662)
s.dealsMore[#s.dealsMore+1]={{'0uu','0uu'},'testament'}
Sim.coldEnv[4666]=function()return O,a,ag,d,s,uB end
Sim.coldEnv[5690]=function()return O,a,ag,d,o1,s end
Sim.coldEnv[7994]=function()return a,ag,d,o1,uB end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local s,d,aP,G=a.U,a.L,a.Hero,a.Town
local O={}a.Legacy=O
local mx=zCc(5161);
local kZ={honest={'2oK','2oK'},crook={'2oL','2oL'},kind={'2oM','2oM'},cruel={'2oN','2oN'},
brave={'2oO','2oO'},coward={'2oP','2oP'},generous={'2oQ','2oQ'},greedy={'2oR','2oR'},diligent={'2oS','2oS'},lazy={'2oT','2oT'},careful={'2oU','2oU'},reckless={'2oV','2oV'},
loyal={'2oW','2oW'},faithless={'2oX','2oX'},modest={'2oY','2oY'},vain={'2oZ','2oZ'}}O.deed=zCc(5162);
s.screens.deeds=zCc(3631)
local fM=zCc(4615);
function O.loss(c,f,k)c.damage=c.damage or{}c.damage[f]=(c.damage[f]or 0)+k
end
local function bV(c,f)c.exposure=c.exposure or{}c.exposure[f]=(c.exposure[f]or 0)+1
end
a.on('night',function(cM)
local c=a.st.hero
if cM=='street'then bV(c,'street')end
if c.food==0 then bV(c,'hungry')end
if c.ill then bV(c,'ill')end
if c.mood<15 then bV(c,'low')end
end)local tE={{'0GL','0GL'},{'0GM','0GM'},{'0GN','0GN'}}s.bare.mortality=true
s.screens.mortality=zCc(4616)
local q6=zCc(4609);
local nd=zCc(7995);
O.project=zCc(7996);
O.site=zCc(7997);
O.dispatch=zCc(7998);
O.article=zCc(7999);
function O.anniversary()local q=a.st
for C,b in ipairs(q.towns)do
if b.chron then
for C,l in ipairs(b.chron)do
if not l.follow and q.day-l.day>=336 then
l.follow,l.people,l.elapsed=q6(a.Civic.scales(b)),G.pop(b),q.day-l.day
O.dispatch({day=q.day,town=b.id,id=l.id,who=l.who,elapsed=l.elapsed,pop=l.pop,people=l.people,after=l.after,follow=l.follow})
a.Press.note('life',{'2on','2on'},
0,G.pair(b),a.Civic.projectName(l.id),l.who,l.elapsed,l.pop,l.people,table.concat(l.follow,' / '))end
end
end
end
end
a.on('week',O.anniversary)local cY=zCc(8000);
s.screens.local_history=zCc(4610)
O.bequeath=zCc(8001);
local y7={{'2ow','2ow'},{'2ox','2ox'},{'2oy','2oy'},{'2oz','2oz'},{'2o+','2o+'}}s.screens.legacy=zCc(4416)
s.dealsMore[#s.dealsMore+1]={{'2Cf','2Cf'},'legacy'}

Sim.coldEnv[3643]=function()return G,a,d,kZ end
Sim.coldEnv[4411]=function()return G,a,aP,cY,d,fM,s,y7 end
Sim.coldEnv[4667]=function()return G,a,aP,cY,d,fM,q6,s,tE end
Sim.coldEnv[5179]=function()return a,mx end
Sim.coldEnv[7995]=function()return G,a,aP,d,mx,nd,q6 end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,s,aP=a.L,a.U,a.Hero
local db={}a.Living=db
local qg={{{'2p2','2p2'},35,{'2p3','2p3'}},{{'2p4','2p4'},20,{'2p5','2p5'}},{{'2p6','2p6'},30,{'2p7','2p7'}},
{{'2p8','2p8'},42,{'2p9','2p9'}},{{'2pA','2pA'},24,{'2pB','2pB'}},{{'2pC','2pC'},48,{'2pD','2pD'}},{{'2pE','2pE'},25,{'2pF','2pF'}},
{{'2pG','2pG'},65,{'2pH','2pH'}}}local function sT(c,j)if j==6 then
for C,f in ipairs(a.st.fam and a.st.fam.kids or{})do
if not f.away and a.st.day-f.b>=6*336 and a.st.day-f.b<18*336 then return true end
end
return false
end
return j~=3 and j~=8 or c.home and c.home.town==c.town
end
local function cQ(j,k)return a.px(qg[j][2]*(k==2 and 3 or k))end
db.quote=zCc(3368);
db.fare=zCc(5671);
db.week=zCc(2590);
a.on('week',db.week)s.screens.living=zCc(4420)
s.dealsMore[#s.dealsMore+1]={{'1Ff','1Ff'},'living'}

Sim.coldEnv[2620]=function()return a,aP,cQ,qg,sT end
Sim.coldEnv[3388]=function()return a,cQ,qg,sT end
Sim.coldEnv[4412]=function()return a,cQ,d,db,qg,s,sT end
Sim.coldEnv[5692]=function()return a end
end

end}
