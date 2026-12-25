return{function(...)
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,G,y,s,ag,E=a.L,a.T,a.Town,a.U,a.K,a.Hero
local W,P=a.clamp,math.max
local b5={}a.Hall=b5
local aK=a.data(1889,3,3,nil)b5.KIND=aK
local Dr=a.data(1892,3,3,nil)local hD=zCc(7748);
b5.crews=hD
b5.crewName=zCc(7749);
b5.fame=zCc(7750);
b5.price=zCc(7751);
b5.done=zCc(7752);
b5.late=zCc(7753);
b5.skimp=zCc(7754);
local n8=zCc(5206);
local k7=zCc(5207);
b5.payer=k7
b5.mayorHere=n8
local k9=zCc(7755);
b5.purse=k9
local bx=zCc(7756);
b5.acc=bx
local pZ=zCc(5391);
b5.razeCost=pZ
b5.canRaze=zCc(7757);
a.on('week',zCc(2586))local vD=zCc(7758);
local sf=zCc(7759);
b5.razing=zCc(5208);
a.on('week',function()local q=a.st
if not q or not q.towns then return end
for B,c in ipairs(q.towns)do
if c.rz then
for j,n in pairs(c.rz)do
n[1]=n[1]-1
if n[1]<=0 then
c.rz[j]=nil
local g=y.at(c,j)c.plots[j]=n[4]and 2<<16 or 0
y.touch(c)b5.done(hD(c)[n[2]]or hD(c)[3],n[3])if g then a.news({'35N','35N'},c.id,g.name)end
end
end
if not next(c.rz)then c.rz=nil end
end
end
end)b5.panel=zCc(4188);
b5.crewRows=zCc(7760);
s.screens.crew=zCc(3614)
local bI={} zZz.bI0=bI;
local function gM()return{{'h',d(-12657)}}end
s.screens.repair=zCc(4658)
local ot={} zZz.ot1=ot;s.screens.hall_raze=zCc(3918)
s.spotMore[#s.spotMore+1]=zCc(5209)

Sim.coldEnv[2611]=function()return a,aK,b5,bx,hD,k9,y end
Sim.coldEnv[3635]=function()return Dr,E,G,W,a,aK,b5,d,hD,y end
Sim.coldEnv[3891]=function()return G,a,b5,d,gM,hD,pZ,s,sf,vD,y,zZz end
Sim.coldEnv[4147]=function()return G,a,b5,d,k7,s,y end
Sim.coldEnv[4659]=function()return G,P,W,a,aK,b5,d,gM,hD,k7,k9,y,zZz end
Sim.coldEnv[5171]=function()return a,b5,d,k7,n8,pZ,s,y end
Sim.coldEnv[5427]=function()return P,y end
Sim.coldEnv[7731]=function()return G,P,W,a,aK,ag,b5,bx,d,hD,k7,k9,n8,pZ,s,vD,y end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,ah,ag,J,y,E,s=a.L,a.F,a.K,a.W,a.Town,a.Hero,a.U
local W,M,P,bh=a.clamp,math.min,math.max,a.hash
local jd={}a.Life=jd
local uf=zCc(3629);
jd.drivers=uf
local function g2()local q=a.st
if not q or not q.hero then return end
q.px,q.wx=q.px or 10000,q.wx or 10000
local i=uf()local v=q.px*i//48000
if v==0 and i>0 and bh(q.seed,q.day,9801)%48000<q.px*i%48000 then v=1 end
q.px=W(q.px+v,5000,90000)local dU=q.px-q.wx
q.wx=q.wx+(dU>0 and(dU+11)//12 or dU<0 and dU//24 or 0)end
a.on('week',g2)a.on('year',zCc(7761))jd.pct=zCc(3630);
local oJ=y.wage
function y.wage(c,aL)return a.wx(oJ(c,aL))end
local DP=4
local function cc(c,j)
local v,o=(j-1)//36,(j-1)%36
local h,m=o%6,o//6
local w=0
for b1=-1,1 do
for bW=-1,1 do
local eP,c_=h+bW,m+b1
if(bW~=0 or b1~=0)and eP>=0 and eP<6 and c_>=0 and c_<6 then
local g,f=y.at(c,v*36+c_*6+eP+1)if g then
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
local function z2(j)local v,o=(j-1)//36,(j-1)%36
if v>0 then return-DP*v end
local n=math.abs(2*(o//6)-5)+math.abs(2*(o%6)-5)
return n<=2 and 15 or n<=4 and 8 or n<=6 and 3 or 0
end
local v8=zCc(3132);
jd.townPart=v8
function y.spot(c,j)if not(a.st and j and c.plots[j])then return 100 end
local bP=a.st.day//7
local Bc=y.scan(c)
local o=Bc.spot
if not o or o.w~=bP then o={w=bP,town=v8(c)};Bc.spot=o end
local w=o[j]if not w then
local v=y.wardOf(j)if not o[-v]then o[-v]=(a.Civic.wardInfo(c,v).prestige-5)*2 end
w=W(100+z2(j)+cc(c,j)+o.town+o[-v],40,165)o[j]=w
end
return w
end
jd.why=zCc(5210);
local vI=y.rent
function y.rent(c,g,j)
local w=vI(c,g,j)if not j then return w end
local fY=y.spot(c,j)return w*fY//100
end
a.on('week',zCc(2587))function jd.fuel(b)local ae=b.home
if not ae or not ae.own or b.dead or b.jail or b.army or not a.winter()then return 0 end
local c=a.st.towns[ae.town]local g=c and y.at(c,ae.plot)return g and a.px(100+M(g.cap,30)*8)or 0
end
a.on('week',function()
local b=a.st and a.st.hero
local N=b and jd.fuel(b)or 0
if N==0 then return end
local c=a.st.towns[b.home.town]local ea=M(N,b.cash)if ea>0 then a.pay('hero',{c.id,'biz'},ea,'fuel')end
if ea<N then b.mood=P(0,b.mood-6);a.news({'36L','36L'},0)end
end)local yK=s.screens.era
if yK then
s.screens.era=zCc(3631)
end

Sim.coldEnv[2612]=function()return J,W,a,bh,y end
Sim.coldEnv[3124]=function()return a end
Sim.coldEnv[3636]=function()return a,ah,d,jd,uf,yK end
Sim.coldEnv[5172]=function()return a,cc,d,v8,y,z2 end
Sim.coldEnv[7732]=function()return a,jd end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,s,X,aZ,ab,V=a.L,a.U,a.A,a.Hero,a.People,a.Check
local I={}a.Archive=I
local b_={{'36Q','36Q'},{'36R','36R'},{'36S','36S'},{'36T','36T'},{'36U','36U'},{'36V','36V'}}
local l8={75,350,270,180,20,10}local dE={{'36W','36W'},{'36X','36X'},{'36Y','36Y'},{'36Z','36Z'}}I.keep=zCc(7762);
I.inherit=zCc(7763);
local o_=zCc(7764);
local bD=zCc(7765);
local function c2(j)return a.px(l8[j])end
X.register('souvenir','archive',{'36b','36b'},{mins=20,
test=zCc(7766),run=zCc(7767)})local yk=zCc(7768);
s.screens.keeps=zCc(4354)
s.screens.keepsake=zCc(4355)
a.Scene.def('bundle',{t={'36m','36m'},x=zCc(7937),
o={{{'36o','36o'},zCc(7938),can=zCc(7939)},
{{'36r','36r'},zCc(7940),can=zCc(7941)},{{'36u','36u'},zCc(7942)}}})local IC={'speech','talk','money','med','law','cook','eng','surv'}local function fs(j)return IC[j-47]end
local H1=zCc(5160);
X.register('shelve','archive',{'36w','36w'},{home=true,mins=10,test=zCc(7943),run=zCc(7944)})X.register('studybook','archive',{'36z','36z'},{home=true,mins=90,tire=6,once=true,test=zCc(7945),run=zCc(7946)})local zz=zCc(7947);
X.register('booktalk','archive',{'370','370'},{mins=45,tire=3,once=true,test=zCc(7948),run=zCc(7949)})s.screens.shelf=zCc(5161)
s.personMore[#s.personMore+1]=zCc(7950)
I.rows=zCc(3139);
a.on('week',function()local q,b=a.st,a.st.hero
if b.dead or b.jail or b.army or q.way then return end
if q.mil and q.mil.vet and(q.mil.vet.m or 0)>0 then I.keep(4)end
if q.day%28~=0 or not b.keeps or b.home or a.Scene.waiting()>0 or not a.Town.rail(aZ.town())then return end
if a.hash(q.seed,q.day,94)%12~=0 then return end
for j=1,#b_ do
if o_(b,j)then
local i={i=j}for B,f in ipairs(b.pp)do if f.rel>=40 and f.town==b.town then i.uid=a.Memory.id(f);break end end
a.Scene.push('bundle',i);break
end
end
end)
Sim.coldEnv[3125]=function()return d,s end
Sim.coldEnv[4405]=function()return a,ab,b_,d,dE,o_,s,yk end
Sim.coldEnv[5173]=function()return H1,V,a,aZ,d,fs,s end
Sim.coldEnv[7733]=function()return X,a,ab,bD,b_,c2,d,o_,s end
Sim.coldEnv[7989]=function()return V,a,aZ,bD,b_,d,fs,o_,s,zz end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,s,aZ,G,X=a.L,a.U,a.Hero,a.Town,a.A
local I={}a.Bio=I
function I.record(b,mu,N)local r=a.st.wk
local n=r and(r.pending or(r.rem or 0)>0 and r.report)if n and b==a.st.hero then
local K=mu and'outflow'or'inflow'if not r.pending then K='pause'..K end
n[K]=(n[K]or 0)+N
end
local g=mu and'spentLife'or'earnedLife'local w=b[g]or{0,0}local cY=w[2]+N%100000000
w[1],w[2]=w[1]+N//100000000+cY//100000000,cY%100000000
b[g]=w
end
local au=zCc(3340);
I.post=zCc(3883);
local nZ=zCc(3884);
I.init=nZ
a.on('load',nZ)a.on('begin',function()nZ(a.st);I.post(a.st.hero)end)I.event=zCc(4640);
local w3=a.data(1895,0,7,"|story:01|home:02|wed:03|kid:04|grand:05|mayor:06|opus:07")local gh=zCc(7951);
I.mile=zCc(7952);
I.miles=zCc(7953);
local function aN(e,d_,dT,w)e[#e+1]={'r',d(d_,dT),tostring(w)}end
s.screens.biography=zCc(3341)
local yx=zCc(4620);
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
local p=yx(b)if p.clean<=3 then aZ.fx({clean=-6})elseif p.clean>=8 then aZ.fx({clean=5})end
if p.safe<=3 then a.Mind.change(b,4)end
if p.prestige>=7 and#b.pp<a.People.MAX()then a.People.chance(aZ.town(),b.home.plot,35)end
end
a.on('night',I.adjust)I.penalty=zCc(5674);
X.register('neighbours','relocate',{'37N','37N'},{home=true,once=true,mins=60,tire=6,run=zCc(4113)})I.rows=zCc(4103);

Sim.coldEnv[3382]=function()return G,a,aN,aZ,au,d,s end
Sim.coldEnv[3894]=function()return G,a end
Sim.coldEnv[4150]=function()return I,a,d,s,yx end
Sim.coldEnv[4662]=function()return G,a,aZ end
Sim.coldEnv[7990]=function()return a,gh,w3 end
end
do
local a=Sim
local s,J,E,y,d=a.U,a.W,a.Hero,a.Town,a.L
local w_='simlang.txt'function a.setLang(d_)a.ru=d_
if a.Map then a.Map.forget()end
if ctx and ctx.storage then pcall(function()ctx.storage:write(w_,d_ and'ru'or'en')end)end
s.page=1
end
local function fu()local e=ctx and ctx.budget;if e and e.extend then pcall(e.extend,e)end end
local function n5(a_,pJ)if not(ctx and ctx.after)then return false end
local U,n,t=pcall(function()return ctx:after(pJ or 30,a_)end)return U and n~=false and not t
end
function a.relief()if a.Map then a.Map.forget()end
if a.TownArt then a.TownArt.forget()end
if a.House then a.House.forget()end
a.coldTrim(0)a.collect()end
function a.short(bf)return bf and tostring(bf):find('not enough memory',1,true)end
function a.again(cb,a_)local U,bf=a.Log.call(cb,a_)if U or not a.short(bf)then return U,bf end
a.relief()return a.Log.call(cb,a_)
end
local tz
local function pN()local as=s.stack[#s.stack]local bU=as and s.heavy[as[1]]if bU then return bU()end
end
local aw=false
local nP=false
local function vC()if aw then return end
local function cX()aw=false
if s.busy then return end
local dR,eD,i_=pN()
if not dR then return end
if not i_ or i_=='now'then s.prepare();s.redraw();return end
fu()a.room()local U,bf=a.Log.call('timer '..tostring(eD),dR)if U and i_=='spare'then
if pN()then vC()end
return
end
if not U then
if a.short(bf)then a.relief();s.prepare()else a.err=bf;a.note(tostring(bf))end
s.redraw()elseif pN()then vC()else s.redraw()end
end
aw=true
if not n5(cX,60)then cX()end
end
function s.prepare()if s.busy then return end
local dR,eD,i_=pN()if i_=='now'and not nP then
local U,bf=a.again('make '..tostring(s.stack[#s.stack][1]),dR)
if not U then a.err=bf;a.note(tostring(bf));return end
dR,eD,i_=pN()end
if not dR then return end
if i_ and i_~='now'then return vC()end
local function cX()fu()if not s.busy then return end
local U,bf=a.Log.call('timer '..tostring(eD),dR)
s.busy,s.busyGo=nil,nil
if not U and a.short(bf)and not tz then tz=true;a.relief();s.prepare();s.redraw();return end
if U then tz=nil end
if not U then a.err=bf;a.note(tostring(bf))else
s.prepare()if s.busy==eD then return end
end
s.redraw()end
s.busy,s.busyGo=eD,cX
if not n5(cX)then cX()end
end
function a.begin(c9,r8,aB,Ak,cN,pL)local cm=(ctx and ctx.clock and ctx.clock.millis and math.tointeger(ctx.clock:millis()//1)or 1)%1000000+c9
if cN and cN~=''then cm=tonumber(cN)+c9*1000000 end
J.size(a.Create and a.Create.size)
a.prepareSave()local bM=J.make(cm,c9,pL)s.home('gen',20)local function gL()local q=a.st
q.level=a.Create.level or 2
local f8={}for z,c in ipairs(q.towns)do f8[#f8+1]={z,y.pop(c)}end
table.sort(f8,function(i,e)return i[2]<e[2]end)
local z=r8==3 and 1 or r8==2 and f8[#f8*3//4][1]or f8[#f8//4][1]if Ak and a.Story then a.Story.begin(Ak,aB);a.Create.p=nil
else
E.new(z,aB)local a5=E.age()if a5==17 then a.news({'37R','37R'},z,y.pair(q.towns[z]))
else a.news({'37S','37S'},z,y.pair(q.towns[z]))end
end
a.TownArt.forget();a.Map.forget();a.Map.center,a.Map.sel,a.Map.trace,a.Map.pin=nil,nil,nil,nil
a.fire('begin')a.save()s.home('hero')
if a.Story then a.Story.tick()end
end
local oK,yW=false,a.memKB()local cX
local function qd()if not oK or a.genTap~=qd then return end
oK=false
local U,bf=a.Log.call('generation',cX)if not U then
oK,bM,a.genTap,a.st=false,nil,nil,nil
a.err=bf
s.home('start')a.note(tostring(bf))s.redraw()end
end
cX=function()while bM do
fu()local bm=bM()if bm==0 then
bM,a.genTap=nil,nil
a.collect()gL()break
end
if a.memKB()>yW+96 then
a.collect()yW=a.memKB()end
s.stack[1][2]=bm
oK=n5(qd)if oK then break end
end
s.redraw()end
a.genTap,oK=qd,true
if not n5(qd)then qd()end
end
function on_load(o)ctx=o or ctx
local ep=a.Log.clock()a.measure()local U,l=pcall(function()return ctx.storage:read(w_)end)a.ru=not(U and type(l)=='string'and l:match('^en'))
a.Log.start()s.home('start')a.Log.took('open',ep)end
function on_draw(i,e)local u=e or i
local ep,_=a.Log.clock(),s.stack[#s.stack]a.Log.counted()fu()local function AF()if not s.busy then s.prepare()end end
nP=true
local U,bf=a.again('prepare',AF)
if U then U,bf=a.again('draw',function()AF();s.draw(u)end)end
nP=false
if not U then u:clear(0);pcall(function()u:text(8,8,'ERR',{font=s.font(20)});u:text_box(8,40,464,700,tostring(bf),{font=s.font(16)})end);a.err=bf end
a.Log.frame(_ and _[1]or'-',ep)
end
local rg,rh
function on_input(o,t)if not t then t=o else ctx=o or ctx end
a.Log.counted()fu()local bQ=true
local U,bf=a.Log.call('input',function()if t.type=='key'then
if t.phase and t.phase~=(t.key=='back'and'up'or'down')then return end
bQ=s.key(t.key)
if bQ==false and t.key=='back'then return end
elseif t.type=='pointer'and t.phase=='down'then rg,rh=t.x or 0,t.y or 0;return
elseif t.type=='pointer'and t.phase=='up'or t.type=='touch'then
local h,m=t.x or 0,t.y or 0
local az,w=h-(rg or t.down_x or h),m-(rh or t.down_y or m)
rg,rh=nil,nil
if a.genTap then a.genTap()elseif s.busy then s.busyGo()elseif not s.swipe(az,w)then s.tap(h,m)end
else
if t.phase=='cancel'then rg,rh=nil,nil end
return
end
if a.Story and a.st and a.st.hero then a.Story.tick();if a.Scene then a.Scene.tick()end end
s.prepare()s.redraw()end)if not U then a.err=bf;a.note(tostring(bf));s.redraw()end
return bQ
end
function on_tick()end
function on_resume()s.redraw()end
function on_leave()a.Log.counted()local U=not(a.st and a.st.hero)or a.st.hero.dead or a.save()a.Log.leave()
return U
end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,G,y,s,ag,E=a.L,a.T,a.Town,a.U,a.K,a.Hero
local W,P,M=a.clamp,math.max,math.min
local b5,aZ=a.Hall,a.House
local T={} zZz.T0=T;local aH=zCc(5426);
local DL={{'37T','37T'},{'37U','37U'},{'37V','37V'},{'37W','37W'}}
local xk={2,4,2,5}local sR=zCc(4649);
local b7=zCc(4650);
local f6=zCc(4651);
local vO=zCc(4652);
local aL=zCc(4653);
local ve=zCc(4654);
local fd=zCc(7955);
s.screens.project=zCc(4655)
s.screens.tender=zCc(5427)
local vb=zCc(5211);
b5.selfSite=zCc(7956);
local dR=zCc(7957);
s.spotMore[#s.spotMore+1]=zCc(5212)

Sim.coldEnv[4664]=function()return DL,G,W,a,aH,aL,aZ,ag,b7,d,f6,s,sR,vO,ve,xk,y,zZz end
Sim.coldEnv[5176]=function()return a,d,dR,vb,y end
Sim.coldEnv[5432]=function()return G,a,aH,aL,ag,b5,b7,d,fd,ve,y,zZz end
Sim.coldEnv[7992]=function()return E,M,W,a,aZ,ag,b5,d,s,vO,vb,ve,y,zZz end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local s,d,G,X,V,ab=a.U,a.L,a.Town,a.A,a.Check,a.People
local aM={}a.Career=aM
local tM={clinic=1,hospital=1,pharmacy=1,police=2,court=2,school=3,college=3,university=3,library=3,plant=4,workshop=4,factory=4,mine=4,sawmill=4,fire=4,paper=5,station=6,depot=6,port=6,bank=7,offices=7,
townhall=8,post=8,market=9,shop=9,store=9,tavern=10,restaurant=10,cafe=10,inn=10,farm=11,fishery=11}local lL=a.data(1902,12,12,nil)
local fk=zCc(3370);
aM.field=fk
aM.spec=zCc(5665);
aM.bonus=zCc(4940);
aM.member=zCc(5423);
aM.support=zCc(7958);
aM.shift=zCc(7959);
local bU=zCc(7960);
X.register('specialize','career',{'38X','38X'},{mins=120,tire=8,test=bU,run=zCc(7961)})local HF={{'38Z','38Z'},{'38a','38a'},{'38b','38b'}}local lA={{'38c','38c'},{'38d','38d'},{'38e','38e'},{'38f','38f'}}
X.register('teamwork','career',{'1QD','1QD'},{mins=60,tire=8,test=zCc(7962),run=zCc(7963)})s.screens.career=zCc(3371)
s.screens.team=zCc(5424)

Sim.coldEnv[3385]=function()return G,V,a,d,fk,lL,s,tM end
Sim.coldEnv[4921]=function()return aM end
Sim.coldEnv[5433]=function()return HF,a,aM,ab,d,lA,s end
Sim.coldEnv[5689]=function()return fk,lL end
Sim.coldEnv[7993]=function()return V,a,aM,ab,d,fk,lL end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local s,d,G,V,aj=a.U,a.L,a.Town,a.Check,a.Scene
local I={}a.Chains=I
I.list=a.data(1914,15,15,nil)local bD=zCc(4941);
local sU=zCc(2588);
local IJ=zCc(2589);
local Cd=zCc(2590);
local gL=zCc(4942);
I.tick=zCc(2591);
a.on('week',I.tick)local o6=zCc(4943);
local uh=zCc(4944);
I.answer=zCc(5121);
local function f7(i4)return{function(i)local t=I.list:get(i.id)
local aX=i4==1 and a.T(t[5+i.stage*2])or d(-13008)return aX..' · '..V.word((V.odds(o6(i,i4))))end,function(i)return I.answer(i,i4)end}end
aj.def('chapter',{t=zCc(5122),
who=function(i)return bD(i.uid)end,x=zCc(5123),o={f7(1),f7(2),{{'3BK','3BK'},function(i)return I.answer(i,3)end}}})s.screens.chapters=zCc(3384)
s.dealsMore[#s.dealsMore+1]={{'37I','37I'},'chapters'}
Sim.coldEnv[2618]=function()return Cd,G,I,IJ,V,a,aj,bD,gL,sU end
Sim.coldEnv[3386]=function()return G,I,a,d end
Sim.coldEnv[4922]=function()return G,I,V,a,bD end
Sim.coldEnv[5178]=function()return Cd,I,V,a,d,gL,o6,uh end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local s,d,aZ,G,X=a.U,a.L,a.Hero,a.Town,a.A
local ak={}a.Dashboard=ak
local function dr(aX,HN,cK)return{aX,function()s.go(HN,cK)end}end
ak.rows=zCc(2602);
local Bu={{'3Bi','3Bi'},{'3Bj','3Bj'},{'00q','00q'},{'3Bk','3Bk'},{'3Bl','3Bl'},{'3Bm','3Bm'}}
local z1=zCc(3586);
ak.compare=zCc(3606);
s.screens.compare=zCc(3607)
s.screens.city_card=zCc(3587)
s.dealsMore[#s.dealsMore+1]={{'0DK','0DK'},'compare'}
Sim.coldEnv[2619]=function()return G,X,a,d,dr,s end
Sim.coldEnv[3643]=function()return Bu,G,a,aZ,ak,d,s,z1 end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local s,d,X,aZ,G,au=a.U,a.L,a.A,a.Hero,a.Town,a.money
local ah={}a.Funds=ah
local b_={{'3Bx','3Bx'},{'3By','3By'},{'3Bz','3Bz'},{'077','077'},{'3B+','3B+'},{'3B-','3B-'},{'3C0','3C0'},
{'3C1','3C1'},{'3C2','3C2'},{'3C3','3C3'},{'3C4','3C4'},{'1Od','1Od'},{'3C5','3C5'},{'3C6','3C6'},{'3C7','3C7'},{'3C8','3C8'}
}local mB={living=15,hobby=16,biz=13,wages=13,loan=14,interest=14,debt=14,buy_food=4,meal=4,dine=4,snack=4,coffee=4,rent=5,keep=5,fuel=5,house=5,repair=5,doctor=6,ward=6,medicine=6,exam=6,cast=6,cure=6,calldoc=6,medical=6,go=7,trip=7,fare=7,ride=7,tax=8,state=8,estate=8,study=9,enrol=9,project=10,build=10,land=10}
function ah.record(q,gk,pg,N,aP)local mu,t0=gk=='hero'or gk=='bank',pg=='hero'or pg=='bank'local b=q.hero
if not b or mu==t0 or not b.accounts then return end
if a.Bio and aP~='estate'then a.Bio.record(b,mu,N)end
local j=q.day%28+1
local aN=b.accounts[j]
if not aN or aN[1]~=q.day then aN={q.day};b.accounts[j]=aN end
local g=mu and(mB[aP]or 11)or aP=='gig'and 12 or(aP=='wages'or aP=='bonus'or aP=='salary')and 1
or(aP=='profit'or aP=='biz'or aP=='dividend')and 2 or 3
aN[g+1]=(aN[g+1]or 0)+(mu and-N or N)
end
local nZ=zCc(3885);
a.on('begin',function()nZ(a.st)end)a.on('load',nZ)ah.total=zCc(3364);
function ah.signed(k)return(k>0 and'+'or'')..au(k)end
function ah.net(c,fS)local Gc,Ih=aZ.tax(c,fS)return fS-Gc-Ih
end
ah.forecast=zCc(3365);
s.screens.budget=zCc(3366)
s.dealsMore[#s.dealsMore+1]={{'3C9','3C9'},'budget'}
Sim.coldEnv[3388]=function()return G,X,a,aZ,ah,au,b_,d,s end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local s,d,ah=a.U,a.L,a.Family
local I={}a.Household=I
local v0={{{'3CM','3CM'},2,-3,2,{'3CN','3CN'}},{{'3CO','3CO'},5,6,0,{'3CP','3CP'}},
{{'3CQ','3CQ'},3,2,1,{'3CR','3CR'}},{{'3CS','3CS'},4,-5,3,{'3CT','3CT'}},{{'3CU','3CU'},1,-6,0,{'3CV','3CV'}}}
I.style=zCc(7964);
I.grow=zCc(7965);
a.on('week',function()local q=a.st
if q.fam and not q.hero.dead then for B,g in ipairs(q.fam.kids)do I.grow(g)end end
end)s.screens.parenting=zCc(4611)
local ql=zCc(7966);
I.share=zCc(7967);
I.split=zCc(7968);
s.screens.testament=zCc(5429)
s.dealsMore[#s.dealsMore+1]={{'0zo','0zo'},'testament'}
Sim.coldEnv[4669]=function()return I,a,ah,d,s,v0 end
Sim.coldEnv[5437]=function()return I,a,ah,d,ql,s end
Sim.coldEnv[7997]=function()return a,ah,d,ql,v0 end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local s,d,aZ,G=a.U,a.L,a.Hero,a.Town
local I={}a.Legacy=I
local nE=zCc(5124);
local kk={honest={'3Cg','3Cg'},crook={'3Ch','3Ch'},kind={'3Ci','3Ci'},cruel={'3Cj','3Cj'},
brave={'3Ck','3Ck'},coward={'3Cl','3Cl'},generous={'3Cm','3Cm'},greedy={'3Cn','3Cn'},diligent={'3Co','3Co'},lazy={'3Cp','3Cp'},careful={'3Cq','3Cq'},reckless={'3Cr','3Cr'},
loyal={'3Cs','3Cs'},faithless={'3Ct','3Ct'},modest={'3Cu','3Cu'},vain={'3Cv','3Cv'}}I.deed=zCc(5125);
s.screens.deeds=zCc(3622)
local gd=zCc(4398);
function I.loss(b,g,k)b.damage=b.damage or{}b.damage[g]=(b.damage[g]or 0)+k
end
local function b6(b,g)b.exposure=b.exposure or{}b.exposure[g]=(b.exposure[g]or 0)+1
end
a.on('night',function(cb)
local b=a.st.hero
if cb=='street'then b6(b,'street')end
if b.food==0 then b6(b,'hungry')end
if b.ill then b6(b,'ill')end
if b.mood<15 then b6(b,'low')end
end)local uZ={{'0GZ','0GZ'},{'0Ga','0Ga'},{'0Gb','0Gb'}}s.bare.mortality=true
s.screens.mortality=zCc(4399)
local sw=zCc(4392);
local on=zCc(7969);
I.project=zCc(7970);
I.site=zCc(7971);
I.dispatch=zCc(7972);
I.article=zCc(7973);
function I.anniversary()local q=a.st
for B,c in ipairs(q.towns)do
if c.chron then
for B,n in ipairs(c.chron)do
if not n.follow and q.day-n.day>=336 then
n.follow,n.people,n.elapsed=sw(a.Civic.scales(c)),G.pop(c),q.day-n.day
I.dispatch({day=q.day,town=c.id,id=n.id,who=n.who,elapsed=n.elapsed,pop=n.pop,people=n.people,after=n.after,follow=n.follow})
a.Press.note('life',{'3D7','3D7'},
0,G.pair(c),a.Civic.projectName(n.id),n.who,n.elapsed,n.pop,n.people,table.concat(n.follow,' / '))end
end
end
end
end
a.on('week',I.anniversary)local c9=zCc(7974);
s.screens.local_history=zCc(4393)
I.bequeath=zCc(7975);
local AS={{'3DG','3DG'},{'3DH','3DH'},{'3DI','3DI'},{'3DJ','3DJ'},{'3DK','3DK'}}s.screens.legacy=zCc(4370)
s.dealsMore[#s.dealsMore+1]={{'2Sn','2Sn'},'legacy'}

Sim.coldEnv[3646]=function()return G,a,d,kk end
Sim.coldEnv[4414]=function()return AS,G,a,aZ,c9,d,gd,s,sw,uZ end
Sim.coldEnv[5182]=function()return a,nE end
Sim.coldEnv[7998]=function()return G,a,aZ,d,nE,on,sw end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,s,aZ=a.L,a.U,a.Hero
local aT={}a.Living=aT
local rH={{{'3DO','3DO'},35,{'3DP','3DP'}},{{'3DQ','3DQ'},20,{'3DR','3DR'}},{{'3DS','3DS'},30,{'3DT','3DT'}},
{{'3DU','3DU'},42,{'3DV','3DV'}},{{'3DW','3DW'},24,{'3DX','3DX'}},{{'3DY','3DY'},48,{'3DZ','3DZ'}},{{'3Da','3Da'},25,{'3Db','3Db'}},
{{'3Dc','3Dc'},65,{'3Dd','3Dd'}}}local ui=zCc(3119);
local function c2(j,k)return a.px(rH[j][2]*(k==2 and 3 or k))end
aT.quote=zCc(3367);
aT.fare=zCc(5441);
aT.week=zCc(2592);
a.on('week',aT.week)s.screens.living=zCc(4390)
s.dealsMore[#s.dealsMore+1]={{'1Q+','1Q+'},'living'}

Sim.coldEnv[2623]=function()return a,aZ,c2,rH,ui end
Sim.coldEnv[3135]=function()return a end
Sim.coldEnv[3391]=function()return a,c2,rH,ui end
Sim.coldEnv[4415]=function()return a,aT,c2,d,rH,s,ui end
Sim.coldEnv[5439]=function()return a end
end

end}
