return{function()
do
local a=Sim
local d,af,J,w,E,T,s,am=a.L,a.K,a.W,a.Town,a.Hero,a.A,a.U,a.Scene
local ar,V,ah,G,ag=s.screens,a.clamp,a.rnd,a.T,a.F
local P=a.Story and a.Story.RATE or 40
local aC={}a.Body=aC
local function W()return a.st.hero end
local iL=a.data(800,0,31,"|b_side:01|b_heart:02|b_gas:03|b_river:04|b_mush:05|b_dog:06|b_roof:07|b_bone:08|care_4:09|care_3:0A|care_2:0B|care_1:0C|te_o:0D|te_thrift:0E|te_brave:0F|te_kind:0G|te_hard:0H|te_jail:0I|te_road:0J|te_wary:0K|te_merry:0L|te_grump:0M|te_hands:0N|te_work:0O|te_lone:0P|te_light:0Q|te_ill:0R|te_star:0S|te_risk:0T|te_urge:0U|te_idle:0V")local eR=a.data(831,0,23,"|heart:01|tb:02|ulcer:03|tumor:04|sugar:05|back:06|leg:07|arm:08|head:09|burn:0A|cut:0B|ribs:0C|stage:0D|maim:0E|cause:0F|luck:0G|names:0H|risk:0I|odds:0J|care:0K|course:0L|rank:0M|craft:0N")local aG=a.data(854,0,16,"|thrift:01|brave:02|kind:03|hard:04|jail:05|road:06|wary:07|merry:08|grump:09|hands:0A|work:0B|lone:0C|light:0D|ill:0E|star:0F|risk:0G")local q4={'heart','tb','ulcer','tumor','sugar','back'}local jy={'thrift','brave','kind','hard','jail','road','wary','merry','grump','hands','work','lone','light','ill','star','risk'}local A3=' farm=8 fishery=26 sawmill=4 mine=26 workshop=3 factory=6 plant=6 market=9 shop=9 store=9 tavern=20 cafe=20 restaurant=20 bank=11 club=25 cinema=23 theatre=25 library=13 school=13 college=13 university=13 clinic=12 hospital=12 pharmacy=12 townhall=16 post=17 police=14 court=14 paper=15 station=19 depot=19 port=26 '
local nN=0
local function aM(g,i)local m=G(g):gsub('%$(%d+)',function(j)return a.money(tonumber(j)*P)end)return(m:gsub('{(%a)}',function(f)return f=='g'and a.money(nN)or f=='m'and i and i.v and a.money(i.v)or nil end))end
local function aA(j,av,aN)
local c=W()local b=a.st.towns[c.town]local bg={b.id,av or(j>0 and'folk'or'biz')}if j>0 then
j=math.max(0,math.min(j,b[bg[2]]))a.pay(bg,'hero',j,aN or'luck')else
j=-math.max(0,math.min(-j,c.cash))a.pay('hero',bg,-j,aN or'cure')end
return j
end
local dA=E.employer
local function co(cK)local b=E.town()if not w.has(b,cK or'heal1')then return d(-4344)end
if a.Press and a.Press.active and a.Press.active('epidemic',b.id)and a.hash(a.st.seed,a.st.day,b.id,77)%100<45 then
return d(-4345)
end
end
local function cC(bz,...)a.news(bz,0,...);aC.stop=a.newsText(a.st.news[1])end
local function aD(z,ea,ai,b)b.id,b.cat,b.name=z,ea,ai
b.mins,b.cost,b.tire,b.from,b.to=b.mins or 0,b.cost or 0,b.tire or 0,0,b.to or a.DAY+1
T.list[#T.list+1]=b
T.by[z]=b
end
local function cb(z,h,aR,ej)local i=T.by[z]local al=T.costOf(i,E.town(),0)return{'b',aR or G(i.name),function()local ae=T.run(i,nil,h)if W().dead then a.forget();s.home('dead')elseif ae and ej then ej()end
end,(i.mins>0 and a.span(i.mins)or'')..(al>0 and' · '..a.money(al)or''),(T.can(i,nil,h))}
end
local function c3(aR,ai,ct)return{'b',aR,function()s.go(ai,ct)end}end
setmetatable(E.CAUSE,{__index=function(C,f)return eR:get('cause')[f]end})function aC.kill(fA,bc)local c=W()c.health,c.hurt=0,{[fA]=100}E.die()
if c.dead then c.dead.note=bc end
end
local function mu(t)return(t.h or 0)>a.st.day end
function aC.catch(f,bH)local c=W()c.ail=c.ail or{}local t=c.ail[f]or{s=1}c.ail[f]=t
if bH then t.v=true end
local br=a.BodyParts.AIL[f]if br=='heart'or br=='back'or br=='stomach'then a.BodyParts.set(c,br,1)end
if br=='lungs'and a.BodyParts.get(c,'lungs')==0 then a.BodyParts.set(c,'lungs',1)end
return t
end
local function aX(f,m)local n=a.year()if f=='heart'then return 0,n<1950 and 65 or n<1980 and 80 or 93,0
elseif f=='tb'then if n<1946 then return 34-m*6,45,0 end return 96-m*4,4,0
elseif f=='ulcer'then return n<1945 and 80 or 93,10,n<1930 and 6 or n<1945 and 3 or 1
elseif f=='tumor'then return V(50+(n-1930)//2-m*14,8,85),12,(n<1945 and 6 or 2)+m
elseif f=='sugar'then return 0,n<1923 and 35 or 95,0 end
return 10,80,0
end
local function cN(f,m)return a.medCost(eR:get(f).p*P*(7+m*3)//10)end
function aC.hurt(f,aN,fA)local c,v=W(),eR:get(f)if c.inj and c.inj.w>=v.w then return''end
c.inj={k=f,w=v.w,g=v.g}E.fx({health=-math.min(8*v.g,math.max(0,c.health-8)),energy=-20},fA or'work')a.news({'13w','13w'},0,v.n,aN or'')
return G(v.n)..'. '..(aN and G(aN)or'')end
function aC.maim(f,aN)if not(a.Maim and a.Maim.give(f,false,aN))then return''end
return aC.stop
end
function aC.road(aF)if ah(1000000)>aF*(a.year()<1960 and 26 or 20)//10 then return end
if ah(100)<=14 then
return aC.kill('crash',eR:get('cause').crash)or''
end
local aN={'13x','13x'}local m=aC.hurt(({'ribs','head','leg','arm'})[ah(4)],aN,'crash')if ah(100)<=7 then m=aC.maim(({'leg','lame','eye','arm'})[ah(4)],aN)end
return m
end
local function vu()local i=E.age()
if i<50 then return 0 end
return((i>=60 and(i-58)*(i-58)//4 or 0)+(i-48)//2)*(170-W().health*10//13)//100
end
local function e_()local c,bf,K,aN=W(),eR:get('risk'),0,{}local function r(j,ai)if j>0 then K=K+j;aN[#aN+1]={j,ai}end end
r(vu(),bf.age)
for C,f in ipairs(q4)do
local t=c.ail and c.ail[f]if t and(t.v or t.s>=2)and not mu(t)then
local v=eR:get(f)r(t.s==3 and math.min(900,v.d*40)or t.s==2 and v.d*9 or v.d*5//2,v.n)end
end
if c.job then local C,f=dA(c);r(f and f.risk and c.job.tier<=2 and f.risk*4 or 0,bf.work)end
r(c.health<40 and(40-c.health)*8 or 0,bf.weak)r(c.ill and c.ill.sev==2 and 240 or 0,bf.ill)r(c.food<20 and 150 or 0,bf.hunger)r(c.home and 0 or 40,bf.street)r(6,bf.chance)table.sort(aN,function(h,n)return h[1]>n[1]end)local m=''for k=1,math.min(4,#aN)do m=m..(k>1 and', 'or'')..a.lower(G(aN[k][2]))end
K=a.risk(K)return G(bf[K<10 and 1 or K<50 and 2 or K<150 and 3 or 4]),m
end
aD('exam','care',{'13y','13y'},{tag='heal1',mins=120,cost=8*P,week=true,to=720,test=function()return co()end,run=function(c)local j=0
c.exam=a.st.day
for C,t in pairs(c.ail or{})do if not t.v then j=j+1;t.v=true end end
return j>0 and d(-4349)or d(-4350)
end})aD('cast','care',{'13-','13-'},{tag='heal1',mins=120,cost=12*P,week=true,to=720,test=function(c)if not c.inj then return d(-4352)end
if c.inj.c then return d(-4353)end
return co()end,run=function(c)c.inj.c,c.inj.w=true,math.max(1,(c.inj.w*6+9)//10)return d(-4354)end})local Ai=600
local function pp()
local t=aC.near('heal1')[1]if t and t[1]<=Ai then return a.st.towns[t[2]],t[1]end
end
aD('calldoc','care',{'143','143'},{mins=180,week=true,to=600,cost=function()local C,A=pp();return 40+(A or 0)//6 end,test=function(c)
if w.has(E.town(),'heal1')then return d(-4356)end
if not pp()then return d(-4357)end
if c.ill and c.ill.sev==2 then return d(-4358)end
if not c.ill and not(c.inj and not c.inj.c)and c.health>=E.top()-10 then return d(-506)end
end,run=function(c)local aZ=pp()local F={}if c.ill then c.ill=nil;E.fx({health=6});F[#F+1]=d(-4359)
else E.fx({health=8});F[#F+1]=d(-4360)end
if c.inj and not c.inj.c then c.inj.c,c.inj.w=true,math.max(1,(c.inj.w*6+9)//10);F[#F+1]=d(-4361)end
return a.F(d(-4362),w.name(aZ),table.concat(F,', '))
end})aD('queue','care',{'14B','14B'},{tag='heal1',mins=300,week=true,to=480,test=function(c)if a.st.day-(c.bd and c.bd.free or-9)<7 then return d(-4364)end
if not c.ill and c.health>=E.top()-10 then return d(-506)end
if c.ill and c.ill.sev==2 and not w.has(E.town(),'heal2')then return d(-505)end
return co()end,run=function(c)aC.clocks().free=a.st.day
local cz=c.ill
if cz then cz.sev,cz.len=1,cz.days+(cz.sev==2 and 6 or 4)end
E.fx({health=5})return d(-4365)end})aD('cure',nil,{'14E','14E'},{mins=240,week=true,to=720,test=function(c,b,k,f)local t=c.ail and c.ail[f]
if not t then return d(-4367)end
if mu(t)then return d(-4368)end
local aj=co(eR:get(f).op and'heal2'or'heal1')if aj then return aj end
if c.cash<cN(f,t.s)then return ag(d(-256),a.money(cN(f,t.s)))end
end,run=function(c,b,k,f)local t,v=c.ail[f],eR:get(f)aA(-cN(f,t.s),'gov')local gt,nU,gu=aX(f,t.s)if ah(100)<=gu then
aC.kill('table',{'14H','14H'})
return''end
if v.op then c.energy=math.max(5,c.energy-40)end
local p,m=ah(100)if p<=gt then
c.ail[f]=nil;m=d(-4370)if f=='ulcer'or f=='back'then a.BodyParts.set(c,a.BodyParts.AIL[f],0,true)end
elseif p<=gt+nU then t.h,t.s=a.st.day+168,math.max(1,t.s-1);m=d(-4371)
else m=d(-4372)end
a.news({'{1}{2}','{1}{2}'},0,v.n,m)return G(v.n)..m
end})aD('nap','rest',{'14L','14L'},{mins=120,once=true,fx={energy=12},done={'14M','14M'}})
aD('bedday','rest',{'14N','14N'},{home=true,once=true,test=function()if a.st.min>240 then return d(-4376)end end,run=function()a.st.min=a.DAY-120;E.fx({health=3,energy=30,mood=10});return d(-4377)end})
aD('guest','food',{'14Q','14Q'},{mins=120,need={regard=-2,why={'14R','14R'}},test=function(c)
for C,g in ipairs(c.pp)do if g.town==c.town and(g.rel or 0)>=30 then return end end
return d(-4380)end,run=function(c)local o=aC.clocks()local cH=a.st.day-(o.guest or-9)<6
o.guest=a.st.day
if cH then return d(-4381)end
E.fx({food=25,mood=-3})return d(-4382)
end})do
local i=T.by.doctor
local ou=i.test
i.test=function(c,...)return ou(c,...)or co()end
end
local function g0(o)if type(o)=='number'then return o end
local c,n,ae=W(),a.year(),not co()if o=='side'then return ae and(n<1945 and 3 or 1)or 12
elseif o=='heart'then return ae and(n<1960 and 8 or 4)or 18
elseif o=='noclinic'then return ae and 0 or 100
elseif o=='river'then return math.max(2,7-E.q(2)-c.energy//20)elseif o=='roof'then return math.max(1,3-E.q(3)//2)elseif o=='gas'then return math.max(1,4-E.q(6)-E.q(4)//2)elseif o=='slip'then return(4-E.q(3))*8 end
return aC.odds(o=='wits'and 4 or 6,o=='wits'and 12 or 8)end
local function an(x,i)local c=W()local a1=a.Self.apply(x,{as={cash='_',gain='_',bet='_',trait='_',ill='_'},floor=5,why='ill'})local o=x.cash and aA(a.px(x.cash*P),x.who)or x.bet and aA(-i.v,'folk')or 0
if x.gain then nN=aA((x.gain[1]+ah(x.gain[2]))*P);o=nN end
if x.bet==3 then nN=aA(i.v*3);o=o+nN end
if o~=0 then a1[#a1+1]=(o>0 and'+'or'')..a.money(o)end
local F=#a1>0 and'\n'..a.Self.words(a1)or''if x.hurt then F=F..'\n'..aC.hurt(x.hurt,nil,'ill')end
if x.cut then a.BodyParts.set(c,x.cut,1)end
if x.ill then c.ill={sev=x.ill,days=0,len=6}end
if x.trait then aC.give(i.q)end
if x.shun then aC.temper().no[i.q]=true end
return F
end
local function BK(D,i)local x=D[2]if D.need and not w.has(E.town(),D.need)then return d(-461)end
local o=x.bet and i.v or x.cash and x.cash<0 and not D.soft and a.px(-x.cash*P)if o and W().cash<o then return ag(d(-256),a.money(o))end
end
local function fa(D,i)local gu,jB,x,at=D.die,D.alt,D[2],D[3]
if gu and ah(100)<=a.risk(g0(gu[1]))then aC.kill(gu[2],gu[3]);return G(gu[3])end
if jB and ah(100)<=g0(jB[1])then x,at=jB[2]or x,jB[3]or at end
if x.open then
table.remove(a.st.scenes,1)s.stack[#s.stack]={'care',x.open}a.note(G(at))return false
end
local d8=an(x,i)return aM(at,i)..d8
end
local oP={__index=function(v,f)local g=iL:get(v.id)if f=='t'then return g.t
elseif f=='x'then return function(i)return aM(g.x,i)end
elseif f=='o'then
local F={}for k,D in ipairs(g.o or iL:get('te_o').o)do
F[k]={function(i)return aM(D[1],i)end,function(i)return fa(D,i)end,can=function(i)return BK(D,i)end}end
return F
end
end}for z in('b_side b_heart b_gas b_river b_mush b_dog b_roof b_bone care_1 care_2 care_3 care_4 te_urge te_idle'):gmatch('%S+')do am.def(z,setmetatable({id=z},oP))end
for C,f in ipairs(jy)do am.def('te_'..f,setmetatable({id='te_'..f},oP))end
function aC.temper()local c=W()c.tm=c.tm or{c={},have={},no={}}return c.tm
end
function aC.lived(f,j)local o=aC.temper().c;o[f]=(o[f]or 0)+(j or 1)end
function aC.has(f)local c=a.st and a.st.hero;return c and c.tm and c.tm.have[f]end
function aC.give(f)local d1,v=aC.temper().have,aG:get(f)d1[f]=a.year()if v.op then d1[v.op]=nil end
a.news({'14V','14V'},0,v.n)end
local A4={talk={'honest',4},scare={'kind',-5},fight={'brave',4},run={'brave',-4},sneak={'honest',-4}}
function aC.points(bF)local j=0
for f in pairs(aC.temper().have)do j=j+(aG:get(f).p[bF]or 0)end
local cT=A4[bF]if cT then j=j+a.clamp(a.Self.trail(cT[1]),-3,3)*cT[2]//2 end
return j
end
function aC.odds(k,aH,bF)return V(aH+(E.q(k)+5)*6+(bF and aC.points(bF)or 0),8,93)end
function aC.try(k,aH,bF)return ah(100)<=aC.odds(k,aH,bF)end
local function bv(c)return c.fame and c.fame[c.town]or 0 end
local function bW(c)local m=aC.temper()local r,dk,iG,ax,j=m.was,c.jail,c.cash+c.bank,0,0
local function aa(f,lU)if lU then aC.lived(f)end end
aa('poor',iG<15*P);aa('cell',dk);aa('glad',c.mood>=78 and not dk);aa('sad',c.mood<35);aa('sick',c.ill or c.inj)local vv=not dk
for C,g in ipairs(c.pp)do if g.mate or not g.kin and(g.rel or 0)>=55 then vv=false end end
aa('alone',vv);aa('fame',bv(c)>=50)
if r then
aa('toil',c.job and c.shifts-r.s>=6)aa('hurt',c.health<=r.h-14 and c.health<70)aa('swing',r.c>=100*P and(iG>r.c*8//5 or iG<r.c//2))end
for C in pairs(c.seen)do j=j+1 end
for C,y in pairs(c.crafts or{})do if y>ax then ax=y end end
m.c.towns,m.c.craft=j,ax//100
m.was={h=c.health,c=iG,s=c.shifts}end
local function EF(m)local j,O=0,{}for C in pairs(m.have)do j=j+1 end
if j>=5 then return end
for C,f in ipairs(jy)do
local v=aG:get(f)local bY=m.c[v.need[1]]or 0
if not m.have[f]and not m.no[f]and bY>=v.need[2]and not(v.op and m.have[v.op]and bY*10<(m.c[aG:get(v.op).need[1]]or 0)*13)then O[#O+1]=f end
end
return O[1]and O[ah(#O)]end
local function Fv(c)local m,Y=aC.temper(),a.st.day
bW(c)for C,f in ipairs(jy)do local r=m.have[f]and aG:get(f).w;if r then E.fx(r,'gloom')end end
if m.have.thrift and ah(4)==1 and c.stock<20 then c.stock=c.stock+1 end
if not c.jail and not c.army then
if m.have.hands then aA((2+ah(5))*P,'folk','wages')end
if m.have.work and c.job and c.job.town==c.town then aA(E.pay(E.town(),c.job.tier,c.job.plot)*6//100,dA(c)[2],'wages')end
end
if m.have.road then
if m.at==c.town then m.stay=(m.stay or 0)+1;if m.stay>45 then E.fx({mood=-2})end else m.at,m.stay=c.town,0 end
end
if am.waiting()>0 or c.jail or c.army or ah(3)>1 then return end
local f=Y-(m.d or-999)>=120 and EF(m)if f then m.d=Y;am.push('te_'..f,{q=f})elseif m.have.light and not m.u1 and ah(30)==1 then m.u1=true;am.push('te_urge',{})elseif m.have.risk and ah(40)==1 and c.cash>=10*P and Y-(m.u2 or-999)>900 then
m.u2=Y
am.push('te_idle',{v=V(c.cash//10,5*P,2000*P)})end
end
local function wS()local q=a.st
q.habit=q.habit or{on={},seen={},no={}}return q.habit
end
local function yF(z)if z:find('^hd_')or z:find('^wev_')or z:find('^care_')or z=='tk_req'then return 3 end
if z:find('^[dq]_')or z:find('^r%d')or z:find('^house_')or z=='v_quarrel'or z=='v_peace'then return 2 end
end
local function I(z,i)return z=='tk_req'and i and i.tpl and z..':'..i.tpl or z end
local function lN(y,i)if type(y)=='function'then return y(i)end return G(y)end
local uW={'14W','14W'}local function zE(t)return yF(t.id)and not(t.id:find('^care_')and t.i==4)end
local tQ=ar.scene
ar.scene=function()local e=tQ()local t=a.st.scenes and a.st.scenes[1]if not t or not am.defs[t.id]then return e end
local aO,f,j=wS(),I(t.id,t.a),0
if t.out then
if t.i and zE(t)and not aO.off and not aO.on[f]then
table.insert(e,#e,{'b',d(-4385),function()
aO.no[f],aO.seen[f],aO.on[f]=nil,nil,{i=t.i,id=t.id,a=t.a}t.out=t.out..'\n'..G(uW)end})end
return e
end
for B=1,#e do
local rQ=e[B]local a5=rQ[1]=='b'and rQ[3]if a5 then
j=j+1
local k=j
rQ[3]=function()local c=W()local k8,ai=c.cash,bv(c)t.i=k
a5()if c.dead or a.st.scenes[1]==t and not t.out then t.i=nil;return end
local wd,we=c.cash-k8,bv(c)-ai
if we>=3 and wd<=0 then aC.lived('good')elseif we<=-3 and wd>=0 then aC.lived('bad')end
if not zE(t)or aO.off or aO.no[f]or aO.on[f]then return end
local m=aO.seen[f]if m and m[1]==k then m[2]=m[2]+1 else m={k,1};aO.seen[f]=m end
if m[2]>=yF(t.id)then
aO.on[f],aO.seen[f]={i=k,id=t.id,a=t.a},nil
if t.out then t.out=t.out..'\n'..G(uW)end
end
end
end
end
return e
end
local Eq=am.push
function am.push(z,i)local q=a.st
local aO,v=q and q.habit,am.defs[z]local t=aO and not aO.off and v and q.hero and not q.hero.dead and not aC.busy and aO.on[I(z,i)]
if t then
i=i or{}local D=v.o and v.o[t.i]local aR=D and lN(D[1],i)or''local oB,e4=aR:match('%$(%d+)%.?(%d*)')local K=oB and tonumber(oB)*100+(tonumber(e4)or 0)or 0
if(D or not v.o)and not(D and D.can and D.can(i))and K*4<=q.hero.cash then
aC.busy=true
local F=D and D[2]and D[2](i)aC.busy=nil
if F~=false then
a.news({'14Y','14Y'},0,type(v.t)=='table'and v.t or{'14Z','14Z'},D and type(D[1])=='table'and D[1]or{'14a','14a'})return true
end
end
end
return Eq(z,i)end
ar.habits=function()local aO=wS()local e={{'h',d(-4389)},{'t',d(-4390)}}
local eW={}for f in pairs(aO.on)do eW[#eW+1]=f end
table.sort(eW)for C,f in ipairs(eW)do
local t=aO.on[f]local v=am.defs[t.id]local ae,bN=pcall(lN,v and v.t,t.a)local D=v and v.o and v.o[t.i]local DS,aR=pcall(lN,D and D[1]or'',t.a)e[#e+1]={'b',ae and bN or t.id,function()aO.on[f]=nil;aO.no[f]=true end,nil}
e[#e+1]={'s',DS and aR or''}end
if#eW==0 then e[#e+1]={'t',d(-4391)}end
e[#e+1]={'gap',8}e[#e+1]={'b',aO.off and d(-4392)or d(-4393),function()aO.off=not aO.off or nil end}return e
end
local function r4(f)return tonumber(A3:match(' '..(f and f.id or'')..'=(%d+)'))or 10 end
aC.jobCraft=r4
function aC.craft(z)local o=W().crafts;return(o and o[z]or 0)//100 end
function aC.craftBonus(f,aH)local z=r4(f)return aH*aC.craft(z)*((z>=11 and z<=16 or z==22)and 40 or 25)//10000
end
local function gg(cd)return G(eR:get('rank')[cd>=90 and 5 or cd>=70 and 4 or cd>=45 and 3 or cd>=20 and 2 or 1])end
function aC.gain(z,as)local c=W()c.crafts=c.crafts or{}c.crafts[z]=math.min(10000,(c.crafts[z]or 0)+as)end
do
local i=T.by.shift
local qs=i.run
i.run=function(c,b,k,h)local bg,f=dA(c)local R,CN=c.job,c.hurt.work or 0
local at=qs(c,b,k,h)
if c.dead or c.job~=R then return at end
local z=r4(f)local cd=aC.craft(z)aC.gain(z,math.max(10,40-cd//3+E.q(3)*4)//(c.mood<30 and 2 or 1))if(c.hurt.work or 0)>CN then
if ah(100)<=1 then
aC.kill('work',{'14g','14g'})
return at
end
local K=math.min(E.pay(b,R.tier,R.plot),b[bg[2]])if K>0 then a.pay(bg,'hero',K,'wages')end
at=aC.hurt(({'arm','cut','burn','leg','ribs'})[ah(5)],nil,'work')..ag(d(-4395),a.money(K))
if ah(100)<=(R.tier==1 and 7 or 4)then
local M=c.inj and c.inj.k
at=aC.maim(M=='burn'and'eye'or M=='leg'and'leg'or'arm',{'14i','14i'})end
end
return at
end
local dc=T.by.go
local sI=dc.run
dc.run=function(c,...)local A=a.st.min
local at=sI(c,...)local fo=aC.road(a.st.min-A)return fo and fo~=''and at..' '..fo or at
end
end
ar.crafts=function()local c=W()local e={{'h',d(-4397)},{'s',d(-4398)}}
local U=eR:get('craft')for z=1,#U do
local cd=aC.craft(z)if cd>0 then
e[#e+1]={'bar',G(U[z]),cd}e[#e+1]={'s',gg(cd)}end
end
if#e==2 then e[#e+1]={'t',d(-4399)}end
return e
end
local oM,k_={8,12,18,14,20},{18*P,42*P,95*P,46*P,85*P}local function gC(b,cd)if w.has(b,'study'..cd)then return cd end
if cd==2 and a.year()>=1978 and w.has(b,'mail')then return 4 end
if cd==3 and a.year()>=1998 and w.has(b,'mail')and w.has(b,'bank')then return 5 end
end
local function xm(c)local o=c.course
o.done=o.done+1
if o.done<o.need then return ag(d(-4400),o.done,o.need)end
c.edu,c.learnt,c.course=o.lv,0,nil
c.stats[4]=math.min(10,c.stats[4]+1)cC({'14n','14n'},eR:get('course')[o.kind],c.stats[4])
return aC.stop
end
aD('enrol',nil,{'14o','14o'},{mins=60,test=function(c,b,k,h)local M=c.edu<3 and gC(b,c.edu+1)if c.course or not M then return d(-4403)end
if h then
if not(c.job and c.job.town==b.id)then return d(-4404)end
if b[dA(c)[2]]<k_[M]then return d(-4405)end
elseif c.cash<k_[M]then return ag(d(-256),a.money(k_[M]))end
end,run=function(c,b,k,h)local M=gC(b,c.edu+1)a.pay(h and dA(c)or'hero',{b.id,'gov'},k_[M],'study')c.course={lv=c.edu+1,kind=M,town=b.id,need=math.max(4,oM[M]-math.max(0,E.q(4))),done=0,miss=0}if h then c.bond={w=8,fee=k_[M],town=b.id,plot=c.job.plot}end
return d(-4406)end})aD('seminar','study',{'14t','14t'},{tag='study3',mins=180,cost=35*P,tire=16,once=true,week=true,
test=function(c)if c.edu<3 then return d(-4408)end end,run=function()aC.gain(13,500);aC.gain(14,300);return d(-4409)end})
for cd=1,3 do
local i=T.by['study'..cd]i.name,i.mins,i.cost,i.tire,i.from,i.week={'14w','14w'},120,0,16,0,nil
i.test=function(c)local o=c.course
if not o or o.lv~=cd then return d(-4411)end
if o.town~=c.town then return d(-4412)end
end
i.run=xm
end
ar.study=function()local c,b,U=W(),E.town(),eR:get('course')local e={{'h',d(-458)},{'r',d(-974),a.cap(G(af.edu[c.edu+1]))..ag(d(-4413),c.edu+1,c.stats[4])}}
local o=c.course
local function aa(h)e[#e+1]=h end
if o then
local p=a.st.towns[o.town]aa({'t',G(U[o.kind])..' · '..w.name(p)})aa({'bar',d(-4414),o.done*100//o.need,o.done..'/'..o.need})if o.town==b.id or o.kind>3 then
aa({'t',ag(d(-4415),o.miss)})
if o.kind<=3 then aa(cb('study'..o.lv,nil,d(-4416)))end
else
aa({'t',ag(d(-4417),o.miss)})
local aj=not gC(b,o.lv)and d(-4403)or c.cash<12*P and ag(d(-256),a.money(12*P))or nil
aa({'b',d(-4418),function()aA(-12*P,'gov','study');o.town,o.kind=b.id,gC(b,o.lv)end,a.money(12*P),aj})
aa(c3(d(-4419)..w.name(p),'trip',o.town))end
aa(c3(d(-4420),'ask',{d(-4421),d(-4422),d(-4423),function()c.course=nil end}))
if c.bond then aa({'s',ag(d(-4424),c.bond.w)})end
return e
end
if c.edu>=3 then
aa({'t',d(-4425)})
if w.has(b,'study3')then aa(cb('seminar'))end
return e
end
local cd=c.edu+1
local M=gC(b,cd)if M then
aa({'t',G(U[M])})aa({'s',ag(d(-4426),oM[M])})
aa(cb('enrol',nil,d(-4427)..' · '..a.money(k_[M])))if c.job then aa(cb('enrol',true,d(-4428)))end
else
aa({'t',(cd==3 and d(-4429)or cd==2 and d(-4430)or d(-4431))..d(-4432)})
end
if M~=cd then
local ci=aC.near('study'..cd)if ci[1]then aa({'t',d(-4433)})end
for C,t in ipairs(ci)do aa({'b',w.name(a.st.towns[t[2]])..' · '..a.span(t[1]),function()s.go('trip',t[2])end,d(-4434)..a.money(k_[cd])})end
end
return e
end
function aC.near(cK)local aZ,F=W().town,{}local le=J.reach(aZ)for z,p in ipairs(a.st.towns)do
if z~=aZ and le[z]and w.has(p,cK)then F[#F+1]={le[z],z}end
end
table.sort(F,function(h,n)return h[1]<n[1]end)for k=#F,5,-1 do F[k]=nil end
return F
end
do
local ea=ar.cat
ar.cat=function(o)if o=='study'then return ar.study()elseif o=='care'then return ar.body()end return ea(o)end
end
local uz={doctor=true,ward=true,medicine=true,exam=true,cast=true,cure=true}local function eD()local c,S=W(),a.Money
return c.bank+(S and S.medical and math.max(0,S.billMax()-S.bill())or 0)end
function aC.cover(al)local c,S=W(),a.Money
local dn=al-c.cash
if dn<=0 then return''end
local F=''local e=math.min(dn,c.bank)if e>0 then a.pay('bank','hero',e,'deposit');dn=dn-e;F=ag(d(-4435),a.money(e))end
if dn>0 and S and S.medical then
S.medical(dn)F=F..ag(d(-4436),a.money(dn))end
return F
end
do
local pa,qs=T.can,T.run
T.can=function(i,k,h)
if not uz[i.id]then return pa(i,k,h)end
local c=W()local j=eD()c.cash=c.cash+j
local aj,M=pa(i,k,h)c.cash=c.cash-j
return aj,M
end
T.run=function(i,k,h)if not uz[i.id]or T.can(i,k,h)then return qs(i,k,h)end
local c=W()local al
if i.id=='cure'then local t=c.ail and c.ail[h];al=t and cN(h,t.s)or 0
else al=T.costOf(i,E.town(),T.place(i,k))or 0 end
local cj=aC.cover(al)local ae,at,M=qs(i,k,h)if ae and cj~=''then at=(at or'')..cj;a.note(at)end
return ae,at,M
end
end
local An={'body','clinic','care'}local function sP(bO)return s.tabs({d(-4437),d(-4438),d(-4439)},bO=='body'and 1 or bO=='clinic'and 2 or 3,
function(k)s.stack[#s.stack]={An[k]}end)end
ar.clinic=function()local c,b=W(),E.town()local cz=c.ill
local e={{'h',d(-457)},sP('clinic'),{'bar',d(-457),c.health},{'t',(cz and(cz.sev==2 and d(-4440)or d(-4441)..ag(d(-4442),math.max(1,cz.len-cz.days)))or d(-4443))},
{'s',w.name(b)..': '..(co()or d(-4444))}}local function ab()a.save();s.home('hero')end
local vJ=a.Money and a.Money.bill and a.Money.bill()or 0
e[#e+1]={'s',(vJ>0 and ag(d(-4445),a.money(vJ))or'')
..d(-4446)}if w.has(b,'heal1')then
e[#e+1]=cb('doctor',nil,d(-4447))
e[#e+1]=cb('queue')if c.inj and not c.inj.c then e[#e+1]=cb('cast')end
end
if cz and w.has(b,'medicine')then e[#e+1]=cb('medicine')end
if w.has(b,'heal2')then e[#e+1]=cb('ward',nil,nil,ab)end
local wh=not w.has(b,'heal1')and pp()if wh then e[#e+1]=cb('calldoc',nil,ag(d(-4448),w.name(wh)))end
e[#e+1]={'gap',8}e[#e+1]={'t',w.has(b,'heal1')and d(-4449)or d(-4450)}local ci=aC.near('heal1')local FY=cz and cz.sev==2 or c.health<=35
for C,t in ipairs(ci)do
e[#e+1]={'b',w.name(a.st.towns[t[2]])..' · '..a.span(t[1]),function()s.go('trip',t[2])end,FY and d(-4451)or d(-1996)}
end
if not ci[1]then e[#e+1]={'s',d(-4452)}end
return e
end
ar.body=function()local c=W()local f_,aN=e_()local e={{'h',d(-457)},sP('body'),{'s',ag(d(-4453),E.age(),E.top())},{'bar',d(-457),c.health},
{'t',d(-4454)..f_..'.'},{'s',d(-4455)..aN..'.'},{'gap',6}}local j=#e
local function aa(h)e[#e+1]=h end
if c.ill then aa(c3((c.ill.sev==2 and d(-4440)or d(-4441))..d(-4456),'clinic'))end
local p=c.inj
if p then
aa({'t',G(eR:get(p.k).n)..ag(d(-4457),p.w)..(p.c and d(-4458)or'')})if not p.c then aa(cb('cast'))end
end
local AN=eR:get('stage')for C,f in ipairs(q4)do
local t=c.ail and c.ail[f]
if t and(t.v or t.s>=2)then
local v=eR:get(f)local ai=G(v.n)aa({'t',ai..' · '..G(AN[t.s])})if mu(t)then aa({'s',ag(d(-4459),t.h-a.st.day)})else
aa({'s',G(v.s)})local aj=T.can(T.by.cure,nil,f)aa({'b',d(-4460),function()
local gt,nU,gu=aX(f,t.s)local id=eR:get('odds')local function r(y)return G(id[y>=80 and 1 or y>=50 and 2 or y>=20 and 3 or y>0 and 4 or 5])end
s.go('ask',{ai,a.cap(G(v.c))..', '..a.money(cN(f,t.s))..d(-4461)..r(gt)..d(-4462)..r(math.min(100-gt,nU))
..(gu>0 and d(-4463)..(gu>=5 and d(-4464)or d(-4268))or'')..'.'..(c.cash<cN(f,t.s)and d(-4465)or''),d(-4466),
function()T.run(T.by.cure,nil,f);if c.dead then a.forget();s.home('dead')end end})end,a.money(cN(f,t.s)),aj})end
end
end
if#e==j then aa({'t',d(-4467)})end
aa({'gap',6})local c0=a.BodyParts
aa({'t',d(-4468)})for C,O in ipairs(c0.lines(c))do aa({'r',O[1],O[2]})end
local co=c0.closed(c)if co~=''then aa({'s',d(-4469)..co..'.'})end
if c.exam then aa({'s',ag(d(-4470),a.st.day-c.exam)})end
aa(cb('exam'))return e
end
ar.care=function(f)local c,b=W(),E.town()f=f or(c.health<=50 and 1 or c.food<=30 and 3 or c.energy<=30 and 2 or 4)local U=eR:get('care')local y=({c.health,c.energy,c.food,c.mood})[f]local u=s.tabs({G(U[1][1]),G(U[2][1]),G(U[3][1]),G(U[4][1])},f,function(k)s.stack[#s.stack][2]=k end)
local e={{'h',d(-457)},sP('care'),u,{'bar',f==4 and d(-4471)or G(U[f][1]),y},{'s',G(U[f][2])},{'t',d(-4472)}}local function aa(z)local i=T.by[z];if i and(not i.tag or w.has(b,i.tag))then e[#e+1]=cb(z)end end
local c2=({'medicine stroll bedday','nap coffee bedday','snack meal dine guest buy_food','walk drink wash dine stroll bedday'})[f]for z in c2:gmatch('%S+')do aa(z)end
if f==2 then e[#e+1]=c3(d(-4473),'home')end
if f==4 then e[#e+1]=c3(d(-4474),'people')end
return e
end
ar.temper=function()local d1=aC.temper().have
local e={{'h',d(-4475)},{'s',d(-4476)}}for C,f in ipairs(jy)do
if d1[f]then
local v=aG:get(f)e[#e+1]={'r',G(v.n),tostring(d1[f])}e[#e+1]={'s',G(v.d)}end
end
table.insert(e,3,{'t',#e>2 and d(-4477)
or d(-4478)})return e
end
s.selfMore=s.selfMore or{}
ar.self=function()local j=0
for C in pairs(aC.temper().have)do j=j+1 end
local e={{'h',d(-4479)},{'s',E.name()},c3(ag(d(-4480),j),'temper'),c3(d(-457),'body'),c3(d(-4481),'care'),c3(d(-4397),'crafts'),c3(d(-4389),'habits')}
for C,t in ipairs(s.selfMore)do if not t[3]or t[3]()then e[#e+1]=c3(G(t[1]),t[2])end end
return e
end
table.insert(s.dealsMore,{{'15-','15-'},'self'})table.insert(s.dealsMore,{{'162','162'},'body'})function aC.clocks()local c=W()
c.bd=c.bd or{next=a.st.day+200+ah(300),seen={},care={}}return c.bd
end
local DN=E.night
function E.night(cZ)local c,hB=W(),a.weekday()local o,zo=c.course,c.energy
if o and hB>=2 and hB<=4 and not c.jail and not c.army then
if cZ~='ward'and(o.kind>3 or c.town==o.town and gC(E.town(),o.lv))and c.energy>=14 and not(c.ill and c.ill.sev==2)then xm(c)
else o.miss=o.miss+1 end
end
DN(cZ)if c.dead then return end
local cQ,Y=aC.clocks(),a.st.day
if c.inj then c.energy=math.max(0,c.energy-5*c.inj.g)end
for C,t in pairs(c.ail or{})do if t.s>=2 and not mu(t)then c.energy=math.max(0,c.energy-(t.s==3 and 10 or 4))end end
if a.winter()and ah(100000)<=a.risk(30*(zo<30 and 16 or 10)//10*(E.age()>60 and 5 or 2)//2)then
aC.stop=aC.hurt(ah(2)==1 and'leg'or'arm',{'163','163'},'cold')end
if ah(1000000)<=a.risk(2)then return aC.kill('luck',eR:get('luck')[ah(4)])end
if c.jail or c.army or am.waiting()>0 or Y-(cQ.any or-99)<4 then return end
for C,f in ipairs{1,4,3,2}do
local dN=f==1 and c.health<=35 or f==4 and c.mood<=25 or f==3 and c.food<=25 and c.stock==0 or f==2 and zo<=18
if dN and Y-(cQ.care[f]or-99)>=12 and am.push('care_'..f,{})then
cQ.care[f],cQ.any=Y,Y
return
end
end
end
local function Gc(c,f)local i,dN=E.age(),c.mood<35
if f=='heart'then return(i<40 and 10 or i<55 and 90 or i<70 and 280 or 500)*(200-c.mood)//100
elseif f=='tb'then return(a.year()<1950 and 110 or 25)*(c.clean<20 and 16 or 10)//10*(c.home and 1 or 3)*(a.BodyParts.get(c,'lungs')+1)*(c.food<35 and 16 or 10)//10
elseif f=='ulcer'then return 30*(dN and 5 or 2)//2*(c.food<40 and 2 or 1)elseif f=='tumor'then return i<40 and 4 or i<60 and 90 or 260
elseif f=='sugar'then return i<40 and 12 or 110 end
return(i>=50 and 300 or 40)+(c.job and c.job.tier==1 and 250 or 0)end
a.on('week',function()local c,Y=W(),a.st.day
if c.dead then return end
local cQ,p=aC.clocks(),c.inj
if p then
local ay=a.year()<1943
if not p.c and(p.k=='cut'or p.k=='burn')and not(c.ill and c.ill.sev==2)and ah(100)<=(ay and 14 or 6)then
c.ill={sev=2,days=0,len=6}cC({'164','164'})
elseif not p.c and p.k=='cut'and c.ill and c.ill.sev==2 and ah(100)<=(ay and 16 or 5)then
aC.maim(ah(2)==1 and'arm'or'leg',{'165','165'})end
p.w=p.w-1
if p.w<=0 then
c.inj=nil
local j=p.k=='leg'and 2 or p.k=='arm'and 3
if not p.c and j and ah(100)<=30 then
c.stats[j]=math.max(1,c.stats[j]-1)cC({'166','166'},eR:get(p.k).n,E.STATS[j][1])else cC({'167','167'},eR:get(p.k).n)end
end
end
if ah(48000)<=a.risk(vu())then
local ay=E.age()>=65
return aC.kill(ay and'age'or'heart',ay and{'168','168'}or{'169','169'})
end
for C,f in ipairs(q4)do
local t=c.ail and c.ail[f]if not t then
local e_=Gc(c,f)if c.pred==f and((c.stress or 0)>=60 or c.food<30)then e_=e_+e_//2 end
if ah(480000)<=a.risk(e_)then aC.catch(f)end
elseif mu(t)then
elseif t.s==3 then
local v=eR:get(f)
E.fx({health=-1},f)if ah(1000)<=a.risk(v.d)then return aC.kill(f,{'16A','16A'})end
elseif ah(1000)<=(f=='tumor'and 40 or 13)then
local v=eR:get(f)t.s,t.v=t.s+1,true
cC({'{1}: {2}. {3}','{1}: {2}. {3}'},v.n,v.s,t.s==3 and{'16B','16B'}or{'16C','16C'})
end
end
if Y>=cQ.next and not c.jail and not c.army then
local pK=c.ail and c.ail.heart
local O={}for z in('b_side b_gas b_river b_mush b_dog b_roof b_bone'):gmatch('%S+')do
local ac=cQ.seen[z]if z=='b_side'and a.BodyParts.get(c,'appendix')==0 and ah(80)==1 or z~='b_side'and(not ac or Y-ac>6720)then O[#O+1]=z end
end
local z=pK and pK.s>=2 and not mu(pK)and ah(3)==1 and'b_heart'or not pK and E.age()>=48 and ah(9)==1 and'b_heart'or O[1]and a.Self.choose(O)if not z then cQ.next=Y+60 elseif am.push(z,{})then cQ.seen[z],cQ.next=Y,Y+900+ah(900)end
end
Fv(c)local fz=c.bond
if fz then
local R,b=c.job,a.st.towns[fz.town]if R and R.town==fz.town and R.plot==fz.plot then
fz.w=fz.w-1
if fz.w<=0 then c.bond=nil end
else
c.bond=nil
if w.isOpen(b,fz.plot)then
local K=math.min(c.cash,fz.fee*fz.w//8)
a.pay('hero',{b.id,w.at(b,fz.plot).pub and'gov'or'biz'},K,'study')a.news({'16D','16D'},0,a.money(K))end
end
end
end)local ur=E.newYear
function E.newYear()local c=W()
local wY,it=c.health,c.hurt
ur()if c.health==0 and wY>0 and c.hurt.age==100 then c.health,c.hurt=wY,it end
end
local ak=a.Day
local er=ak.one
function ak.one()if not aC.stop and am.waiting()==0 then er()end end
end
do
local a=Sim
local d,af,J,w,E,T,s,_,am=a.L,a.K,a.W,a.Town,a.Hero,a.A,a.U,a.People,a.Scene
local ar,V,N,L,ag,G,ao=s.screens,a.clamp,math.max,math.min,a.F,a.T,a.money
local P=40
local S={}a.Work=S
local cB,dE,pJ,b5=nil,0,nil,1
local u0=a.data(870,0,37,"|farm:01|fishery:02|sawmill:03|mine:04|workshop:05|factory:06|plant:07|market:08|shop:09|store:0A|tavern:0B|cafe:0C|restaurant:0D|inn:0E|bank:0F|bath:0G|club:0H|cinema:0I|theatre:0J|library:0K|stadium:0L|park:0M|school:0N|college:0O|university:0P|clinic:0Q|hospital:0R|pharmacy:0S|townhall:0T|post:0U|police:0V|fire:0W|court:0X|paper:0Y|station:0Z|depot:0a|port:0b")local z6=a.data(907,26,26,nil)
local uA=a.data(933,8,8,nil)local rf=a.data(941,0,16,"|tune:01|quiz:02|seek:03|cut:04|dx:05|scale:06|pipes:07|lathe:08|till:09|ledger:0A|order:0B|truth:0C|field:0D|load:0E|lock:0F|run:0G")local uM=a.data(957,16,16,nil)local uL={'510 market','510 market','0 shop','0','0 tavern','0 shop','0','0','609 farm','0','0','1103','d shop','d','d','d'}local aG=a.data(973,0,5,"|work:01|study:02|fair:03|audit:04|aid:05")local q3=a.data(978,21,21,nil)local ih=a.data(999,0,29,"|e1:01|e2:02|e3:03|e4:04|e5:05|e6:06|e7:07|e8:08|e9:09|j1:0A|j2:0B|j3:0C|j4:0D|r1:0E|r2:0F|r3:0G|r4:0H|r5:0I|r6:0J|r7:0K|r8:0L|tof:0M|te1:0N|te2:0O|te3:0P|te4:0Q|hc:0R|ht:0S|hcl:0T")local function bI()local q=a.st
local r=q.wk
if not r then
r={tempo=2,ev=-30,ei=0,gig=-1,hl=-9,hn=q.day+10,hk=0,h3=0,log={},tn=q.day+21,tno=0,tw=q.day+14,rn=0,rest=0,rem=0,road=0}q.wk=r
end
return r
end
local function rw(y)if type(y)=='string'then return d(y,y)end return G(y)end
function S.resetTab()b5=1 end
local function iB(b,bj)local f=w.at(b,bj);return f and u0:get(f.id),f end
local Ao={farm=-15,fishery=-5,sawmill=5,mine=25,workshop=0,factory=10,plant=15,market=-10,shop=-10,store=-5,tavern=-10,cafe=-10,restaurant=0,inn=-10,bank=15,bath=-10,club=0,cinema=-5,theatre=5,library=-5,stadium=0,park=-15,school=0,college=5,university=10,clinic=0,hospital=5,pharmacy=5,townhall=10,post=-5,police=10,
fire=15,court=20,paper=5,station=10,depot=5,port=10}function S.payPct(b,bj,bE)local l,f=iB(b,bj)if not f then return 100 end
local j=100+(Ao[f.id]or 0)+(l and l[2]==3 and 5 or 0)local O=l and l[5+bE]return j+(O and l.rate and l.rate[bE*10+bj%#O+1]or 0)
end
function S.title(b,bj,bE)local f=w.at(b,bj)return S.postName(f and f.id,bj,bE,a.year())end
function S.postName(z,bj,bE,cU)local l=z and u0:get(z)local O=l and l[5+bE]if not O then return a.cap(G(af.tier[bE].name))end
if l.was and bE==2 and cU<1912 then return rw(l.was)end
return rw(O[bj%#O+1])end
local function gr(l)return l and G(z6:get(l[1]))or d(-975)end
local dA=E.boss
local function bP(cP,j,aN)if j>0 then
if cP~='world'then j=L(j,N(0,a.st.towns[cP[1]][cP[2]]))end
if j>0 then a.pay(cP,'hero',j,aN)end
elseif j<0 then
j=-L(-j,N(0,a.st.hero.cash))if j<0 then a.pay('hero',cP,-j,aN)end
end
return j
end
local function x7(c,bE)return V((c.skill-af.tier[bE].skill)//3,0,25)end
local function jn(c,R,m4)local b=a.st.towns[R.town]local aH=E.pay(b,R.tier,R.plot)
if R.tier>=2 and b.scarcity then aH=aH+aH*b.scarcity//100 end
local qU=aH+a.Body.craftBonus(w.at(b,R.plot),aH)m4=m4 or(a.st.wk and a.st.wk.tempo)or 2
local ip=m4==3 and qU*15//100 or m4==1 and-(qU//10)or 0
if a.Career.spec(c,R)then ip=ip+aH*5//100 end
return N(0,qU+qU*x7(c,R.tier)//100+ip+(R.plus or 0))end
function S.shiftPay(c,R,m4)local e2=jn(c,R,m4)return e2//6+((R.wn or 0)%6<e2%6 and 1 or 0)end
S.weekPay=jn
S.week=bI
local function mC(j)local c=a.st.hero
j=L(100,c.skill+j)-c.skill
if j<=0 then return''end
c.skill=c.skill+j
return' '..gr(c.job and iB(a.st.towns[c.job.town],c.job.plot))..' +'..j..'.'end
local function bv(j)a.Self.fame(a.st.hero.town,j)end
local function il()if a.st.hero.dead then a.forget();s.home('dead');return true end end
local function an(t)local c,F=a.st.hero,{}local cP,aA=dA()local o=(t.cash or 0)*P+(t.pay or 0)*(aA or 420)//100
if o~=0 then
o=bP(cP or{c.town,'biz'},o,'bonus')if o~=0 then F[1]=(o>0 and'+'or'-')..ao(o>0 and o or-o)end
end
a.Self.apply(t,{as={en='energy',st='stress',hp='health',cash='_',pay='_',skill='_',raise='_'},why='work',parts=F})
local m=a.Self.words(F)if t.skill then m=m..mC((t.skill+1)//2)end
local R=c.job
if t.raise and R and(R.raises or 0)<6 then
R.plus,R.raises=(R.plus or 0)+t.raise*P,(R.raises or 0)+1
m=m..' '..ag(d(-4923),ao(jn(c,R)))
end
return(m:gsub('^ ',''))end
local function fk(bs)return bs<35 and 0 or bs<60 and 1 or bs<85 and 2 or 3 end
local AY='ledger4 dx4 quiz4 truth4 till4 order4 lathe3 pipes3 lock3 cut3 scale3 tune3 run3 field2 load1 seek6'local function fe(z,ew,bJ)
local he=a.Games
if he and he[z]then return he[z](ew,bJ)end
local c=a.st.hero
bJ(V(20+c.skill*2//5+E.q(tonumber(AY:match(z..'(%d)'))or 3)*7+a.rnd(46),0,100))end
function S.caught(b,la,ed,b1)local j=-bP({b.id,'gov'},-ed*P,'fine')
bv(-6)a.news({'1Cy','1Cy'},b.id,la,ao(j))return ag(d(-4925),ao(j))end
local function qy(m,M,at,bN)cB={s=m,k=M,g=at,t=bN}s.go('work_done')end
local function cV(m,i)if m:find('$',1,true)and a.Story then m=a.Story.sums(m)end
if m:find('<',1,true)then
local dr=i.f
if dr==nil then dr=a.st.hero.sex==2 end
m=m:gsub('<(.-)|(.-)>',dr and'%2'or'%1')end
if m:find('{',1,true)then
local C,aA,C,f=dA()aA=aA or 420
m=m:gsub('{(%w)}',function(o)if o=='c'then return w.name(a.st.towns[i.c])
elseif o=='e'then return f and G(f.name)or''elseif o=='w'then return G(aG:get(i.kd)[1])elseif o=='m'then return type(i.m)=='number'and ao(i.m)or i.m or''elseif o=='q'or o=='h'then return G(rf:get(i.kd)[o=='q'and 2 or 3])elseif o=='1'then return ao(aA*16//100)elseif o=='2'then return ao(aA*8//100)elseif o=='3'then return ao(aA*12//100)end
return tostring(i[o]or'')end)end
return m
end
local y2
local function gd(k)return{function(i)return cV(G(ih:get(i.id).o[k][1]),i)end,function(i)local D=ih:get(i.id).o[k]local c=a.st.hero
local t,at,yc=D[2],D[3],''if D.need and c.cash<D.need*P then a.note(ag(d(-256),ao(D.need*P)));return false end
if D.q and a.rnd(100)>45+E.q(D.q)*10+D.add*6 or D.odds and a.rnd(100)<=D.odds then t,at=D.bad,D.bt end
if D.act then yc=y2(D.act,i)end
local m=t and an(t)or''at=yc..(at and cV(G(at),i)or'')return at..(m~=''and(at~=''and'\n'or'')..m or'')end}
end
local id={gd(1),gd(2),gd(3)}for j=1,3 do
local D={}for k=1,j do D[k]=id[k]end
am.def('wk'..j,{t=function(i)local v=ih:get(i.id);return G(i.t2 and v.t2 or v.t)end,x=function(i)return cV(G(ih:get(i.id).x),i)end,o=D})end
local yR=T.by.shift
local DY=yR.run
yR.run=function(c,b,k,h)local R,ee=c.job,c.health
local cg=R.due
local m=DY(c,b,k,h)if c.dead or c.job~=R then return m end
local r,q=bI(),a.st
if r.tempo==3 then c.energy=N(0,c.energy-8);E.fx({mood=-2})elseif r.tempo==1 and c.skill<af.tier[R.tier].top and a.rnd(10)==1 then c.skill=c.skill+1 end
R.wn=(R.wn or 0)+1
c.workDay=q.day
a.Career.shift(c,b)local l,f=iB(b,R.plot)if l and(l[1]==15 or l[1]==16)and a.weekday()==6 then bv(1)end
if R.due>cg and c.health>=ee then m=ag(d(-544),ao(R.due))end
if a.weekday()==3 and q.day-r.ev>=(q.detail==1 and 75 or q.detail==3 and 20 or 40)and am.waiting()==0 and a.rnd(100)<=40 and not(c.jail or c.army)then
local O={}for j=1,9 do if j~=r.ei then O[#O+1]=j end end
local bD=a.Self.choose(O,'wk')if am.push('wk3',{id='e'..bD,t2=l and l[2]==1 or nil})then r.ev,r.ei=q.day,bD end
end
return m
end
local tp=E.unfit
function E.unfit(bE,b,bj)local aj=tp(bE,b,bj)local l=b and bj and iB(b,bj)local h=l and l[5]if not aj and bE==2 and(h=='lorry'or h=='bus'or h=='train')then
aj=a.BodyParts.able(a.st.hero,h=='train'and'see'or'drive')
if aj then return aj end
end
if aj or bE<3 then return aj end
local bT=bE==4 and 208 or 40
local yN=a.st.hero.shifts//6+N(0,E.age()-22)*26
if yN<bT then return ag(d(-4926),bT-yN)end
end
local dJ=T.by.apply
local p9,DT=dJ.test,dJ.run
dJ.test=function(c,b,k,h)if c.mayor then return d(-4927)end
if c.jail then return d(-4928)end
local f=w.at(b,h.plot)if f and c.traits and c.traits.record and(f.id=='court'or f.id=='bank'or f.id=='police'or f.id=='townhall')and a.st.day-(c.freed or c.day0)<1008 then
return d(-4929)
end
return p9(c,b,k,h)end
dJ.run=function(c,b,k,h)local m=DT(c,b,k,h)local R=c.job
if R and R.since==a.st.day and R.plot==h.plot and R.tier==h.tier and R.due==0 then
return ag(d(-4930),S.title(b,h.plot,h.tier),G(w.at(b,h.plot).name),ao(jn(c,R)))
elseif c.tried[E.vacancyKey(b,h)]then
local t4=not c.hasRec and d(-4931)or c.shifts<72 and d(-4932)or d(-4933)if(c.dress or 0)<=50 then t4=t4..d(-4934)end
return m..' '..t4..'.'end
return m
end
local yn=T.by.raise
local DX=yn.run
yn.run=function(c,b)local bE=c.job.tier
local m=DX(c,b)local R=c.job
if R.tier~=bE then a.Bio.post(c);return ag(d(-4935),S.title(b,R.plot,R.tier),ao(jn(c,R)))end
return m
end
local DW=E.night
function E.night(cZ)local q,c=a.st,a.st.hero
local R,r=c.job,q.wk
local cg=R and R.due or 0
if R and((R.leave or 0)>=q.day or r and(r.run or r.trip and r.trip.on))then c.did.shift=q.day end
DW(cZ)if cg>0 and q.day%7==6 then dE=dE+cg end
end
local function wU()local q,c,r=a.st,a.st.hero,bI()local R=c.job
if not(R and R.town==c.town and iB(q.towns[R.town],R.plot))then return d(-463)end
if q.day-r.hl<7 and not r.hc then return ag(d(-4936),N(1,7-(q.day-r.hl)))end
if c.energy<20 then return d(-4937)end
end
function S.hard()local aj=wU()if aj then return a.note(aj)end
local q,c,r=a.st,a.st.hero,bI()local M=r.hc or iB(q.towns[c.job.town],c.job.plot)[3]
c.energy=c.energy-8
r.hc,r.hl,r.hn=nil,q.day,N(r.hn,q.day+14+a.rnd(14))fe(M,{lv=c.skill<30 and 1 or c.skill<60 and 2 or 3,hard=true},function(bs)local m=fk(bs)if#r.log<4 and(m==3 and a.rnd(2)==1 or m==0 and a.rnd(3)==1)then r.log[#r.log+1]={k=M,s=m,d=q.day+15+a.rnd(40)}end
r.hk=r.hk+1
local at=''local cP,aA=dA()if cP then
local j=m>0 and bP(cP,N(P,aA*({4,9,16})[m]//100),'bonus')or 0
if j>0 then at=ag(d(-4938),ao(j))end
at=at..mC(({1,1,2,4})[m+1])if m==0 then E.fx({mood=-8});at=at..d(-4939)end
if m==3 then
E.fx({mood=8});bv(2);r.h3=r.h3+1
at=at..d(-4940)if r.h3%5==0 then c.hasRec=true;at=at..d(-4941)end
end
end
qy(m,M,at)
end)end
local function tn(b)local F,fb,gB,Y={},{},a.month(),a.st.day
for f=1,24 do
local k=a.hash(a.st.seed,Y,b.id*37+f,981)%#uL+1
if not fb[k]then
fb[k]=true
local m=uL[k]local A,bT=tonumber(m:match('^%d+'))or 0,m:match(' (%a+)$')local i,e=A//100,A%100
if(A==0 or i<=e and gB>=i and gB<=e or i>e and(gB>=i or gB<=e))and(m:sub(1,1)=='d')==(#F==3)and(not bT or w.count(b,bT)>0)then
F[#F+1]=k
if#F==4 then break end
end
end
end
return F
end
local function wO(b,B)return N(2*P,E.pay(b,1)//6*B[6]//10)end
local function bH(b,aH)return aH+(w.count(b,'police')>0 and 8 or 0)-E.q(6)*2-E.q(3)*2 end
local function wN(k,fs)local q,c,b,r=a.st,a.st.hero,E.town(),bI()local B=uM:get(k)if r.gig==q.day then return a.note(d(-4942))end
if c.energy<B[5]+6 then return a.note(d(-4943))end
if q.min+B[4]>a.DAY then return a.note(d(-466))end
r.gig,q.min,c.energy=q.day,q.min+B[4],c.energy-B[5]
E.fx({food=-5})local function bJ(bs)local m=fs and 1 or fk(bs)local v=B[8]local j=bP({b.id,'biz'},wO(b,B)*({25,75,100,135})[m+1]//100,'gig')local at=j>0 and ag(d(-4944),ao(j))or d(-4945)
at=at..(m>0 and mC(m)or'')if m==3 then
E.fx({mood=6})if not v then bv(2);at=at..d(-4940)end
end
if v then
if a.rnd(100)<=bH(b,v[2]+(m==0 and 14 or m==3 and-8 or 0))then at=at..d(-4946)..(S.caught(b,v[1],v[3],v[4])or'')
else at=at..d(-4947)end
end
a.news({'1DK','1DK'},b.id,B[1])qy(m,B[3],fs and d(-4949)..' '..at or at,G(B[1]))
end
if fs then return bJ(0)end
fe(B[3],{lv=c.skill>=45 and 3 or c.skill>=15 and 2 or 1,dark=B[8]and true or nil},bJ)end
ar.gigs=function()local q,c,b,r=a.st,a.st.hero,E.town(),bI()local e={{'h',d(-4950)},{'s',w.name(b)..d(-4951)},
{'t',r.gig==q.day and d(-4952)or d(-4953)}}
for C,k in ipairs(tn(b))do
local B=uM:get(k)local v=B[8]local e_=v and bH(b,v[2])e[#e+1]={'s',G(B[2])..' '..a.span(B[4])..d(-4954)..B[5]..' · '..G(rf:get(B[3])[4])..(v and d(-4955)..(e_<12 and d(-4956)or e_<22 and d(-4957)or d(-4958))or'')}
e[#e+1]={'b',G(B[1]),function()wN(k)end,d(-4959)..ao(wO(b,B)*135//100)}if not v and r.gig~=q.day then e[#e+1]={'b',d(-4960),function()wN(k,true)end}end
end
local xO=w.find(b,'odd')
if#xO>0 then
e[#e+1]={'gap',6}e[#e+1]={'t',d(-4961)}for C,k in ipairs(xO)do
local aj,r=T.can(T.by.odd,k),T.season(b,k)e[#e+1]={'b',G(r[3]),function()T.run(T.by.odd,k);il()end,G(w.at(b,k).name)..' · '..ao(T.ODD*r[5]//100)..((r[9]or 0)>0 and d(-4962)or''),aj}
end
end
return e
end
local function ht(au)local c,r=a.st.hero,bI()if c.town==au then return true end
local by,aq,md,c7
for C,l in ipairs(J.roadsOf(c.town))do if l[1]==au or l[2]==au then by=l end end
if not by then return false,d(-670)end
for C,A in ipairs(J.MODES)do
local aF,x=J.leg(by,A)if aF and(not aq or aF<aq)then aq,md,c7=aF,A,x end
end
local cP=dA()or'world'local vt=bP(cP,c7,'fare')local ae,aN=T.run(T.by.go,nil,{to=au,mode=md})if not ae or c.town~=au then
if vt>0 then a.pay('hero',cP,L(vt,c.cash),'fare')end
return false,aN
end
if md.tag and a.st.day>=r.road and am.waiting()==0 and a.rnd(100)<=55 and not c.dead then
local f=a.rnd(8)if f==r.rl then f=f%8+1 end
if am.push(f==5 and'wk2'or'wk3',{id='r'..f,c=au})then r.rl,r.road=f,a.st.day+6 end
end
return true
end
local function qP(o)
local c=a.st.hero
if not o.on and c.town==o.c then
o.on,o.e=true,a.st.day+o.days
bP(dA()or'world',o.m,'trip')end
end
local function zx(i)local r,c=bI(),a.st.hero
r.tno=0
local o={c=i.c,h=c.town,k=i.kd,s=a.st.day,e=a.st.day+i.n+3,days=i.n,p=0,n=5+i.n//2,d=-1,u={},m=i.m}
r.trip=o
local ae=ht(i.c)qP(o)return G(aG:get(i.kd)[2])..' '..(o.on and d(-4963)or d(-4964))
end
y2=function(aD,i)local r,c=bI(),a.st.hero
if aD=='go'then return zx(i)elseif aD=='more'then
if a.rnd(100)<=51+E.q(5)*10 then i.m=i.m+N(P,i.m*6//10)else E.fx({mood=-4})end
return ag(d(-4965),ao(i.m))..zx(i)..' '
elseif aD=='no'then
r.tno=r.tno+1;r.tn=a.st.day+45*r.tno
return r.tno>1 and d(-4966)or''end
r.hc=i.kd
return''end
local function wQ(o)local p=o.p*10//o.n;return p<6 and 1 or p<10 and 2 or p<15 and 3 or 4 end
local function FK()local r,c,q=bI(),a.st.hero,a.st
local o,R=r.trip,c.job
local u=wQ(o)r.trip,r.tc=nil,(r.tc or 0)+1
local m=''if o.g then
for C,g in ipairs(c.pp)do if g.town==o.h then g.rel=V(g.rel+3,0,100)end end
E.fx({mood=4})m=d(-4967)
end
if R then
local cP,aA=dA()local j=bP(cP,aA*({0,10,25,45})[u]//100,'bonus')if j>0 then m=m..ag(d(-4968),ao(j))end
local cD=({0,1,3,6})[u]+(o.k=='study'and u>1 and 3 or 0)if cD>0 then m=m..mC(cD)end
if u==4 or u==3 and o.k=='study'then m=m..' '..an({rec=1,raise=u==4 and 3 or 2})
elseif u==1 then E.fx({mood=-10});r.tn=q.day+90 end
end
a.news(u==1 and{'1Df','1Df'}or u==2 and{'1Dg','1Dg'}or u==3 and{'1Dh','1Dh'}or{'1Di','1Di'},c.town)
am.push('wk1',{id='te'..u,c=o.c,m=m})end
local function FJ(k)local r,c,q=bI(),a.st.hero,a.st
local o,i=r.trip,q3:get(k)if q.day>o.e then return a.note(d(-4973))end
if c.energy<i[3]+4 then return a.note(d(-4974))end
if q.min+i[2]*60>a.DAY then return a.note(d(-466))end
local t,at,as=i[6],i[7],i[4]if t.gift and c.cash<4*P then return a.note(ag(d(-256),ao(4*P)))end
q.min,c.energy,o.u[k]=q.min+i[2]*60,c.energy-i[3],1
if i[5]>0 and a.rnd(100)>57+E.q(i[5])*10 then t,at,as=i[8]or{},i[9],0 end
local m=G(at)local b=q.towns[o.c]if t.pal then
local av=_.chance(b,w.find(b,'bed')[1]or 1,100)if av then m=m..ag(d(-4975),_.name(av))end
elseif t.bribe then
local j=bP({b.id,'biz'},(8+a.rnd(10))*P,'bribe')E.fx({mood=-8});m=m..' +'..ao(j)..'.'if a.rnd(100)<=25 then m=m..d(-4976)..(S.caught(b,{'1Dn','1Dn'},90,14)or'')end
elseif t.gift then bP({b.id,'biz'},-4*P,'gift');o.g=1
else
local l=an(t)if l~=''then m=m..' '..l end
as=t.p or as
end
if as~=0 then
o.p=N(0,o.p+as)if as>0 then o.d=q.day end
m=m..ag(d(-4978),(as>0 and'+'or'')..as)end
a.note(m)end
ar.mission=function()local q,c,r=a.st,a.st.hero,bI()local o=r.trip
local e={{'h',d(-4979)}}if not o then e[2]={'t',d(-4980)};return e end
qP(o)local hk=q.towns[o.c]
e[2]={'s',w.name(hk)..', '..G(aG:get(o.k)[1])..d(-4981)..N(0,o.e-q.day)}e[3]={'img',30,function(u,h,n,hB)s.bold(h,n,d(-4982),19)local bh=280//o.n
for f=1,o.n do
local a3=h+104+(f-1)*bh
if f<=o.p then s.fill(a3,n+4,bh-5,14)else u:rect(a3,n+4,bh-5,14)end
end
s.bold(h+hB-50,n,o.p..'/'..o.n,19)end}local ab=function()local ae,aN=ht(o.h)if il()then return end
if ae then FK();s.back()elseif aN then a.note(aN)end
end
if not o.on then
e[4]={'t',ag(d(-4983),w.name(hk))}
e[5]={'b',d(-669),function()local ae,aN=ht(o.c);if il()then return end;qP(o);if not ae and aN then a.note(aN)end end}e[6]={'b',d(-2303),function()r.trip=nil;s.back()end}return e
end
if c.town==o.c then
e[4]={'t',G(aG:get(o.k)[2])..d(-4984)}
for k=1,q3.n do
local i=q3:get(k)if not i[10]or i[10]==o.k then
local fb=o.u[k]e[#e+1]={'s',fb and d(-4985)or i[2]..d(-4986)..i[3]..(i[4]~=0 and d(-4987)..(i[4]>0 and'+'or'')..i[4]or'')..(i[5]>0 and d(-4988)or'')}
e[#e+1]={'b',cV(G(i[1]),o),function()FJ(k)end,nil,fb and''or nil}end
end
else e[4]={'t',c.town==o.h and d(-4989)or d(-4990)}end
local u=wQ(o)e[#e+1]={'b',d(-4991)..(u==1 and d(-4992)or u==2 and d(-4993)or u==3 and d(-4994)or d(-4995)),ab,nil,nil}if u<3 and q.day<o.e then e[#e+1]={'s',d(-4996)}end
return e
end
local nk={lorry=3,bus=2,train=1}function S.mode()local c=a.st.hero
local R=c.job
if not R or R.tier<2 then return end
local l=iB(a.st.towns[R.town],R.plot)local h=l and l[5]if not h then return end
if nk[h]then return R.tier==2 and not(l.was and a.year()<1912)and h or nil end
return'call',h
end
local function EN(b,bM)local Q={}for C,l in ipairs(J.roadsOf(b.id))do if bM~='train'or l[4]==1 then Q[#Q+1]=l end end
table.sort(Q,function(i,e)if i[3]~=e[3]then return i[3]<e[3]end return i[1]+i[2]<e[1]+e[2]end)local j=#Q
if j>3 then Q={Q[1],Q[(j+1)//2],Q[j]}end
if bI().rn<6 and#Q>2 then Q[3]=nil end
return Q
end
local function tP(aF,gO)local q,c=a.st,a.st.hero
if c.ill then return d(-540)end
if c.energy<30 then return d(-4997)end
if q.min>600 or q.min+aF>a.DAY then return d(-4998)end
if not gO and(c.did.shift==q.day or a.weekday()==7)then return d(-468)end
end
local function r5()local q,c=a.st,a.st.hero
local R=c.job
if R and c.did.shift~=q.day and a.weekday()<=6 then
c.did.shift,c.shifts,c.workDay=q.day,c.shifts+1,q.day
a.Career.shift(c,q.towns[R.town])a.Story.shift(c.town)R.due,R.wn=R.due+S.shiftPay(c,R),(R.wn or 0)+1
end
end
local function yG(au,bQ,bM,gO)local q,c,r=a.st,a.st.hero,bI()local aF=bQ*nk[bM]+20
local aj=tP(aF,gO)if aj then return a.note(aj)end
local aZ=c.town
fe('run',{m=bM,km=bQ},function(bs)local cH,fS,dD=N(0,70-bs)*aF//100,V(50+bs//2+a.rnd(12),0,100),''
q.min=q.min+aF
c.energy=N(5,c.energy-E.tire(15+aF//30))E.fx({food=-aF//40})if bs<18 and a.rnd(100)<=35 then
fS,cH=N(0,fS-35),cH+50
if a.rnd(100)<=5 then
c.health,c.hurt,r.run=0,{work=100},nil
a.news({'1E7','1E7'},0)
E.die()return il()end
E.fx({health=-L(20,N(0,c.health-10))},'work')dD=d(-5000)end
c.town,c.seen[au]=au,true
r5()local o=r.run
if not gO then
local C,aA=dA()r.run={h=aZ,to=au,m=bM,km=bQ,late=cH,load=fS,day=q.day,pay=N(3*P,(aA or 420)*(10+aF*16//600)//100)}
bP(dA()or'world',40,'trip')return a.note(dD..ag(d(-5001),w.name(q.towns[au]))..(cH>5 and ag(d(-5002),cH)or d(-5003))..'.')end
cH,fS=cH+o.late,(fS+o.load)//2
local u=3-(cH>10 and 1 or 0)-(cH>45 and 1 or 0)-(cH>120 and 1 or 0)-(fS<75 and 1 or 0)-(fS<45 and 1 or 0)if u<0 then u=0 end
local j=bP(dA()or{au,'biz'},o.pay*({20,60,100,135})[u+1]//100,'wages')r.run,r.rn=nil,r.rn+1
local m=dD..(u==0 and d(-5004)or u==1 and d(-5005)or u==2 and d(-5006)or d(-5007))
..' '..(cH>5 and ag(d(-5008),cH)or d(-5009))..'. '..(bM=='lorry'and d(-5010)or bM=='bus'and d(-5011)or d(-5012))..': '..fS..'%. '
..ag(d(-5013),ao(j))..mC((2+u)//2)if r.rn%6==0 and r.rn<=18 then m=m..d(-5014)end
a.news({'1EN','1EN'},au,w.pair(q.towns[o.to]),ao(j))
qy(u,'run',m)if a.Echo and a.rnd(100)<=30 then a.Echo.push('rn_'..(bM=='train'and 5+a.rnd(2)or a.rnd(5)),{})end
end)end
local function jH()local q,c,r=a.st,a.st.hero,bI()if c.energy<15 then return a.note(d(-5016))end
if q.min+240>a.DAY then return a.note(d(-466))end
local C,aA,b=dA()local M=iB(b,c.job.plot)[3]q.min,r.rest=q.min+240,q.day+10
c.energy=N(5,c.energy-E.tire(20))fe(M,{lv=c.skill<30 and 1 or c.skill<60 and 2 or 3,call=true},function(bs)
local m=fk(bs)local j=bP(dA()or'world',N(3*P,aA*6//100)*({20,60,100,135})[m+1]//100,'wages')if m>1 then bv(m-1)end
qy(m,M,ag(d(-5013),ao(j))..mC((2+m)//2))end)end
ar.run=function()local q,c,r=a.st,a.st.hero,bI()
local o=r.run
if o and c.town~=o.to then r.run=nil;o=nil end
if o then
local bQ,bM=o.km,o.m
return{{'h',w.name(q.towns[o.h])..' — '..w.name(q.towns[o.to])},{'t',ag(d(-5017),w.name(q.towns[o.to]))},
{'b',d(-5018),function()yG(o.h,bQ,bM,true)end,a.span(bQ*nk[bM]+20),tP(bQ*nk[bM]+20,true)},{'b',d(-5019),function()s.home('place')end}}end
local bM,bF=S.mode()local e={{'h',bM=='call'and d(-5020)or d(-5021)}}
local R=c.job
if not bM or R.town~=c.town then e[2]={'t',d(-463)};return e end
local b=q.towns[R.town]if bM=='call'then
if q.day<r.rest then e[2]={'t',ag(d(-5022),r.rest-q.day)}
else
e[2]={'t',a.cap(rw(bF))..'.'}e[3]={'b',d(-5023),jH,a.span(240)}end
e[#e+1]={'s',d(-5024)}
return e
end
e[2]={'s',d(-5025)..r.rn}local Q=EN(b,bM)local C,aA=dA()for C,l in ipairs(Q)do
local au=l[1]==b.id and l[2]or l[1]local aF=l[3]*nk[bM]+20
e[#e+1]={'s',l[3]..d(-5026)..a.span(aF)..' · '..(bM=='lorry'and d(-5027)..G(uA:get(a.hash(q.day,au,5)%uA.n+1))
or bM=='train'and d(-5028)or d(-5029))}e[#e+1]={'b',w.name(q.towns[au]),function()yG(au,l[3],bM)end,ao(N(3*P,aA*(10+aF*16//600)//100)),tP(aF)}
end
e[#e+1]=#Q==0 and{'t',d(-5030)}or{'s',d(-5031)}
return e
end
local ux={64,59,45,24,0,-24,-45,-59,-64,-59,-45,-24,0,24,45,59}local function ER(u,h,n,r)local l=cB
local m,a9,bp=l.s,h+r//2,n+78
local function ac(k,qn)return a9+ux[k%16+1]*qn//64,bp+ux[(k+12)%16+1]*qn//64 end
local function d5(qn)local g={}
for k=0,16 do g[#g+1],g[#g+2]=ac(k,qn)end
u:polyline(g)end
if l.t then s.mid(h,r,n,l.t,17)end
if m==0 then
for t=-1,1,2 do
local i,k,D=a9+t*40,a9+t*9,a9+t*78
for f=0,4 do u:line(i-24,bp-40+f*18+t*3,i+24,bp-40+f*18+t*3)end
u:polyline({D,bp-60+t*4,k+t*4,bp-60-t*4,k-4,bp-40,k+5,bp-22,k-5,bp-4,k+6,bp+14,k-4,bp+32,k+3,bp+54,D,bp+58+t*4,D,bp-60+t*4})
end
else
for p=0,4 do u:polyline({a9-19,bp-8+p,a9-6,bp+8+p,a9+22,bp-22+p})end
d5(33);d5(37)if m==3 then d5(42)end
for k=0,15 do
if k~=4 and k~=12 then
if m>=2 then
local b0,b9=ac(k,52)local a3,a4=ac(k+(k>4 and k<12 and 1 or-1),60)local cG,c6=(a4-b9)//4,(b0-a3)//4
u:polyline({b0,b9,(b0+a3)//2+cG,(b9+a4)//2+c6,a3,a4,(b0+a3)//2-cG,(b9+a4)//2-c6,b0,b9})
end
if m==3 and(k>6 and k<15 or k<2)then local b0,b9=ac(k,68);local a3,a4=ac(k,76);u:line(b0,b9,a3,a4)end
end
end
for t=-1,1,2 do u:polyline({a9+t*4,bp+36,a9+t*22,bp+32,a9+t*34,bp+70,a9+t*23,bp+64,a9+t*17,bp+74,a9+t*4,bp+36})end
end
s.mid(h,r,n+160,l.k=='run'and''or m==0 and d(-5032)or m==1 and d(-5033)or m==2 and d(-5034)or d(-5035),26,true)
end
ar.work_done=function()local l=cB
local e={}if l then e[1]={'img',196,ER};e[2]={'t',l.g}else e[1]={'h',d(-919)}end
e[#e+1]={'gap',8}e[#e+1]={'b',d(-1055),function()cB=nil;s.back()end}return e
end
local function ey(z,k,h,aR,eP)
local i=T.by[z]return{'b',aR or G(i.name),function()T.run(i,k,h);il()end,eP,(T.can(i,k,h))}end
local function h9()return s.tabs({d(-5036),d(-5037),d(-5038),d(-5039)},b5,function(k)b5=k end)end
local function xk(e,b,fU)local q=a.st
local Q=E.leads(b,fU)for C,t in ipairs(Q)do
local p,aq=q.towns[t.id],t.best
e[#e+1]={'s',w.name(p)..d(-5040)..a.span(t.mins)..' · '..G(w.at(p,aq.plot).name)..d(-5041)..t.n}
e[#e+1]={'b',S.title(p,aq.plot,aq.tier),function()s.go('trip',t.id)end,ao(jn(a.st.hero,{town=p.id,plot=aq.plot,tier=aq.tier}))..d(-818)}end
if#Q==0 then e[#e+1]={'t',d(-5042)}end
return e
end
ar.work=function()local q,c,b,r=a.st,a.st.hero,E.town(),bI()local e={{'h',d(-919)},h9()}if b5==4 then
e[3]={'t',d(-5043)}if c.paper~=q.day//7 then
e[4]={'s',d(-5044)}e[5]=T.by.paper and ey('paper')or{'b',d(-5045),s.link('press')}return e
end
return xk(e,b,15)end
local R=c.job
if R then
local hP=q.towns[R.town]
local l,f=iB(hP,R.plot)local dw=x7(c,R.tier)e[#e+1]={'t',S.title(hP,R.plot,R.tier)..' · '..(R.tier==4 and d(-5046)or R.tier==3 and d(-5047)or R.tier==2 and d(-5048)or d(-5049))}
e[#e+1]={'s',G(f.name)..(hP~=b and', '..w.name(hP)or'')..' · '..ao(jn(c,R))..d(-818)..(dw>0 and' (+'..dw..'%)'or'')}e[#e+1]={'s',gr(l)..': '..c.skill..'/100 · '..ag(d(-5050),R.wn or 0,ao(R.due),R.miss)}
e[#e+1]=ey('shift')e[#e+1]={'g',{d(-5051),s.link('career')},{d(-5052),s.link('team')}}e[#e+1]={'b',d(-5053),s.link('trade_skill')}if r.run or S.mode()then e[#e+1]={'b',r.run and d(-5054)or S.mode()=='call'and d(-5055)or d(-5021),s.link('run')}end
if l and hP==b then e[#e+1]={'b',(q.day-r.hl>=7 or r.hc)and d(-4907)or d(-5056),S.hard,nil,wU()}end
local dv=E.nextTier(f,R.tier)if dv and hP==b then e[#e+1]=ey('raise',nil,nil,d(-5057)..S.title(hP,R.plot,dv),ao(jn(c,{town=hP.id,plot=R.plot,tier=dv,plus=R.plus}))..d(-818))end
if r.trip then e[#e+1]={'b',d(-4979),s.link('mission')}end
e[#e+1]={'g',{d(-5058),s.link('week_plan')},{d(-5059),function()s.ask(d(-5060),d(-5061),d(-5062),function()return(select(2,T.run(T.by.quit)))end)end}}
elseif q.civ and q.civ.of and q.towns[q.civ.of.c]then
local X=q.civ.of
e[#e+1]={'t',E.post(c)..d(-5063)}e[#e+1]={'s',ag(d(-5064),ao(a.Civic.salary(q.towns[X.c])),X.left)}
e[#e+1]={'b',d(-5065),s.link('office')}return e
else
e[#e+1]={'t',ag(d(-5066),G(af.edu[c.edu+1]),c.skill)}end
e[#e+1]={'gap',6}local oy,h7=E.vacancies(b),0
for C,y in ipairs(oy)do
local l,f=iB(b,y.plot)local fS=y.tier>=3 and 1 or l and l[2]or 2
if(f.cat=='civic'and f.pub and 3 or(y.tier>=3 or fS==1)and 2 or 1)==b5 then
h7=h7+1
e[#e+1]={'s',G(f.name)..' · '..(fS==3 and d(-5067)or fS==2 and d(-5068)or d(-5069))
..d(-5070)..G(af.edu[af.tier[y.tier].edu+1])..' · '..gr(l)}e[#e+1]=ey('apply',nil,y,S.title(b,y.plot,y.tier),ao(jn(c,{town=b.id,plot=y.plot,tier=y.tier}))..d(-818))end
end
if h7<=1 then
e[#e+1]={'t',h7==0 and d(-5071)
or d(-5072)}xk(e,b,2)end
e[#e+1]={'b',d(-5073),s.link('gigs')}return e
end
local p8=s.go
function s.go(ai,ct)
local q=a.st
local c=q and q.hero
local R=c and c.job
if ai=='trip'and R and type(ct)=='number'and R.town==c.town and ct~=c.town and(R.leave or 0)<q.day and not(q.wk and(q.wk.trip or q.wk.run))and not c.dead then ai='job_leave'end
return p8(ai,ct)
end
ar.job_leave=function(au)local q,c=a.st,a.st.hero
local R=c.job
local hk=q.towns[au]local e={{'h',d(-5074)}}local function hR()s.back();p8('trip',au)end
if not hk then e[2]={'b',d(-772),s.back};return e end
if not R then e[2]={'b',d(-1055),hR};return e end
local hP=q.towns[R.town]e[2]={'t',S.title(hP,R.plot,R.tier)..' ('..G(w.at(hP,R.plot).name)..')'}e[3]={'t',ag(d(-5075),ao(jn(c,R)),w.name(hk))}
e[4]={'b',ag(d(-5076),ao(a.Funds.net(hP,R.due))),function()E.lose({'09n','09n'});hR()end}local aE=(R.wks or 0)>=1 or R.tier>=2 or c.hasRec
e[5]={'b',d(-5077),function()R.leave=q.day+7;hR()end,nil,not aE and d(-5078)or nil}e[6]={'b',d(-5079),function()s.back()end}
return e
end
local ak=a.Day
local function v1()cB,dE,pJ,b5=nil,0,nil,1;a.Plan.running=nil end
a.on('load',v1)a.on('begin',function()v1()a.st.wk=nil
end)local function hj(l,dV)local c,r=a.st.hero,bI()if c.dead then a.forget();s.home('dead');return end
r.rem=l.want-l.n
l.stop,l.paid,l.ru=dV,dE,a.ru
l.balance,l.diff=c.cash,c.cash+c.bank-l.cash
l.done,l.skill,l.after=c.shifts-l.sh,c.skill,{c.health,c.energy,c.food,c.mood}l.tasks=(a.Plan.get().count or 0)-l.tasks0
l.press=c.stress or 0
r.pending=nil
if l.want>1 then
local i=c.reviews or{}c.reviews=i
if i[1]and i[1][1]==l.day then table.remove(i,1)end
table.insert(i,1,{l.day,l.n,l.diff,c.health-l.hl,c.mood-l.md,c.skill-l.sk,l.press-(l.stress or 0)})i[7]=nil
end
r.report=l
a.save()if l.want==1 then
if not a.saveError then a.note((dV and dV..' 'or'')..a.dateText()..' · '..a.Funds.signed(l.diff)
..(l.done>0 and d(-5080)or''))end
elseif s.stack[#s.stack][1]~='week_report'then s.go('week_report')else s.page=1 end
end
local function nr(q,l)if q~=a.st then return end
local c,r,aC=q.hero,bI(),a.Body
local dV
if ctx.budget and ctx.budget.extend then pcall(ctx.budget.extend,ctx.budget,20000)end
for C=1,L(l.want-l.n,7)do
if am.waiting()>0 or q.story and q.story.pend and not q.story.off then
dV=d(-5081);break
end
local Y,cz,R,ab=q.day,c.ill,c.job,c.home
if l.want>1 then
local g=a.Plan.get()
if g.auto and cz then
local i=T.by.doctor
if cz.sev==2 or c.army or c.jail or q.way or T.can(i)or c.cash-T.costOf(i,E.town(),T.place(i))<g.floor or not T.run(i)or c.ill then
dV=d(-5082);break
end
l.visits=(l.visits or 0)+1
if am.waiting()>0 or c.dead then break end
end
if g.quiet then a.Plan.running=l end
end
if a.Plan.running then
local ae,eA=pcall(ak.one)a.Plan.running=nil
if not ae then error(eA)end
else ak.one()end
l.n=l.n+q.day-Y
dV=c.dead and''or q.day==Y and d(-5083)
or c.ill and(not cz and(l.want==1 or not a.Plan.get().auto)or c.ill.sev==2 and l.want>1)and d(-5084)or R and not c.job and d(-5085)or ab and not c.home and d(-5086)
or c.food<=0 and d(-5087)or pJ or aC.stop~=''and aC.stop or(l.want>1 and a.Plan.stop(c))or nil
if not dV and not E.works(c)and c.cash<20*P and q.day>=(r.pd or 0)and not(c.jail or c.army)then
r.pd=q.day+14
dV=d(-5088)
end
if dV or am.waiting()>0 or c.army or q.way then break end
end
aC.stop=nil
if dV or l.n>=l.want or am.waiting()>0 or c.army or q.way then return hj(l,dV)end
l.paid=dE
r.rem,r.report=l.want-l.n,nil
if not a.save()then return end
local function jj()if s.busyGo~=jj then return end
s.busy,s.busyGo=nil,nil
if a.st~=q then return end
local ae,eA=a.Log.call('plan',nr,q,l)if not ae then a.err=eA;a.note(tostring(eA))end
if not s.busy and not c.dead then a.Story.tick();am.tick()end
s.redraw()end
s.busy,s.busyGo=d(-5089)..' '..l.n,jj
if ctx.after then
local ae,y,eA=pcall(ctx.after,ctx,30,jj)if ae and y~=false and not eA then return end
end
jj()end
function ak.live(j,jj)local q,c=a.st,a.st.hero
if not c or c.dead or s.busy or j<=0 then return end
dE,pJ,a.Body.stop=0,nil,nil
local r=bI()
local l=jj and(r.pending or r.report)if l and l.want-l.n==j and l.day+l.n==q.day then
dE=l.paid or 0
l.inflow=(l.inflow or 0)+(l.pauseinflow or 0)l.outflow=(l.outflow or 0)+(l.pauseoutflow or 0)l.pauseinflow,l.pauseoutflow=nil,nil
else
l={stress=c.stress or 0,want=L(28,j),n=0,cash=c.cash+c.bank,hl=c.health,en=c.energy,fd=c.food,
md=c.mood,sk=c.skill,sh=c.shifts,day=q.day,tasks0=a.Plan.get().count or 0}end
r.pending,r.report=l,nil
nr(q,l)end
local function mI(u,h,n,hB)local r=bI()local bh=(hB-12)//3
for k=1,3 do
s.btn(h+(k-1)*(bh+6),n,bh,42,k==1 and d(-5090)or k==2 and d(-5091)or d(-5092),function()r.tempo=k end,nil,r.tempo==k)
end
end
ar.week_plan=function()local q,c,b,r=a.st,a.st.hero,E.town(),bI()local R,ab=c.job,c.home
local x=a.Funds.forecast()local e={{'h',d(-5058)},{'b',d(-5093),s.link('budget'),a.Funds.signed(x.net)},
{'s',a.F(d(-5094),ao(x.pay),ao(x.rent),ao(x.food))},{'s',a.F(d(-5095),x.shifts)}}
if x.living>0 then e[#e+1]={'b',d(-5096),s.link('living'),ao(x.living)}end
if x.short then e[#e+1]={'s',d(-5097)}end
if R then
e[#e+1]={'img',50,mI}
e[#e+1]={'s',r.tempo==1 and d(-5098)or r.tempo==3 and d(-5099)or d(-5100)}local kv=ab and ab.town==b.id and 100 or a.winter()and 40 or 60
local al=E.tire(45,R.tier==1)+(r.tempo==3 and 8 or 0)e[#e+1]={'s',a.F(d(-5101),al,kv)}else e[#e+1]={'g',{d(-5102),s.link('work')},{d(-4950),s.link('gigs')}}end
a.Plan.rows(e)if r.rem>0 then e[#e+1]={'b',d(-5103)..r.rem,function()ak.live(r.rem,true)end}end
e[#e+1]={'g',{d(-5104),function()ak.live(7)end},{d(-5105),function()ak.live(28)end}}
if r.report then e[#e+1]={'b',d(-5106),s.link('week_report')}end
return e
end
ar.week_report=function()local c,r=a.st.hero,bI()local l=r.report
local e={{'h',l and ag(d(-5107),l.n)or d(-5108)}}if l then
if l.stop and l.stop~=''then e[#e+1]={'note',l.ru==a.ru and l.stop or d(-5109)}end
e[#e+1]={'b',d(-5110),s.link('budget'),a.Funds.signed(l.diff)}e[#e+1]={'s',a.F(d(-5111),l.done,ao(l.paid),l.tasks)}
if l.inflow or l.outflow then e[#e+1]={'s',ag(d(-5112),ao(l.inflow or 0),ao(l.outflow or 0))}end
if l.visits or l.minor then e[#e+1]={'s',ag(d(-5113),l.visits or 0,l.minor or 0)}end
if l.press then e[#e+1]={'s',d(-301)..' '..(l.stress or 0)..' → '..l.press}end
if l.skill>l.sk then e[#e+1]={'s',d(-2560)..(l.skill-l.sk)}end
local function bT(aR,bw,cp)e[#e+1]={'bar',aR..(bw~=cp and(bw>cp and' +'or' ')..bw-cp or''),bw}end
bT(d(-457),l.after[1],l.hl);bT(d(-4271),l.after[2],l.en)bT(d(-4273),l.after[3],l.fd);bT(d(-5114),l.after[4],l.md)if c.ill then
e[#e+1]={'t',d(-5115)}
e[#e+1]={'b',d(-4447),s.link('clinic')}elseif not E.works(c)then e[#e+1]={'b',d(-919),s.link('work')}elseif c.food<35 then e[#e+1]={'b',d(-455),function()s.go('cat','food')end}end
if r.rem>0 then e[#e+1]={'b',d(-5116)..r.rem,function()ak.live(r.rem,true)end}end
end
e[#e+1]={'b',d(-5117),function()s.back()end}return e
end
a.on('week',function()local q,c=a.st,a.st.hero
if not c or c.dead then return end
local r,Y,R=bI(),q.day,c.job
local l,b
if R then
b=q.towns[R.town]l=iB(b,R.plot)if(R.wn or 0)>=3 then
local j=(R.wks or 0)+1
R.wks=j
if j%4==0 then c.hasRec=true end
if j==4 and c.town==b.id then
local av=_.chance(b,R.plot,100)if av then av.rel=av.rel+10;a.news({'1F+','1F+'},b.id,_.full(av))end
end
if j%96==0 and c.stats then
local f=l and(l[2]==3 and 1 or l[2]==2 and 2 or 4)or 2
if c.stats[f]<6 then c.stats[f]=c.stats[f]+1 end
end
end
R.wn=0
end
if c.jail or c.army then return end
for f=#r.log,1,-1 do
local t=r.log[f]if Y>=t.d and am.waiting()==0 and(t.s==3 or R)then table.remove(r.log,f);am.push('wk2',{id=t.s==3 and'ht'or'hcl',kd=t.k});break end
end
if R and c.town==b.id and not r.trip and not r.run and not c.ill then
local ul=R.wks or 0
if Y>=r.tn and ul>=3 and not c.mayor and l and l[4]~=''and(R.tier>=2 or a.rnd(4)==1)then
local jO,Q={},{}for f in l[4]:gmatch('%a+')do jO[#jO+1]=f end
for C,by in ipairs(J.roadsOf(b.id))do
local p=q.towns[by[1]==b.id and by[2]or by[1]]if J.natOf(p)==J.natOf(b)and w.has(p,'bed')then Q[#Q+1]=p.id end
end
if Q[1]then
local d2=jO[a.rnd(#jO)]r.tn=Y+75+a.rnd(60)if am.push('wk3',{id='tof',c=Q[a.rnd(#Q)],kd=d2,n=aG:get(d2)[3]+a.rnd(3),m=40+E.pay(b,R.tier,R.plot)*6//100})then return end
end
end
if Y>=r.tw and am.waiting()==0 and ul>=2 and a.rnd(3)==1 then
local f=a.Self.choose({1,2,3,4},'wj')if f~=r.tl and am.push('wk3',{id='j'..f,f=a.rnd(2)==1})then r.tl,r.tw=f,Y+(q.detail==1 and 140 or q.detail==3 and 40 or 70)+a.rnd(30)end
elseif l and Y>=r.hn and Y-r.hl>=7 and ul>=1 and am.waiting()==0 and rf:get(l[3])[2]then
if am.push('wk2',{id='hc',kd=l[3]})then r.hn=Y+(28+a.rnd(21))*L(3,1+r.hk//15)end
end
end
if not R and c.cash<6*P and c.health>15 then
local j=bP({c.town,'biz'},E.pay(E.town(),1)*(30+E.q(1)*2)//100,'wages')c.energy=N(10,c.energy-12)
if j>0 and Y>=(r.poor or 0)then
r.poor=Y+28
a.news({'1F-','1F-'},c.town,ao(j))end
end
end)a.on('night',function()local q,c=a.st,a.st.hero
if not c or c.dead then return end
local Y=q.day
if Y%7==0 then E.fx({mood=4})end
local r=q.wk
if not r then return end
local o,l=r.trip,r.run
if o then
qP(o)if not o.on then
if Y>o.s+3 then r.trip=nil end
elseif c.town==o.c and Y-1<=o.e then
bP(dA()or'world',o.m,'trip')if Y%7~=0 then
local R=c.job
if R then
R.due,R.wn=R.due+S.shiftPay(c,R),(R.wn or 0)+1
c.workDay=Y-1
a.Career.shift(c,q.towns[R.town],Y-1)end
if o.d~=Y-1 then o.p=o.p+1 end
end
if Y==o.e then pJ=d(-5120)end
elseif Y>o.e+4 then
r.trip=nil
a.news({'1G1','1G1'},0)end
end
if l then
if c.town~=l.to or Y>l.day+5 then r.run=nil else bP(dA()or'world',40,'trip')end
end
end)local fT=s.dealsMore
fT[#fT+1]={{'1DM','1DM'},'gigs'}fT[#fT+1]={{'1F2','1F2'},'week_plan'}fT[#fT+1]={{'1Dp','1Dp'},'mission',function()return a.st.wk and a.st.wk.trip~=nil end}
end
do
local a=Sim
local d,G,ag,af,J,w,E,T,s,_,am=a.L,a.T,a.F,a.K,a.W,a.Town,a.Hero,a.A,a.U,a.People,a.Scene
local ar,a6,V,ao,aA=s.screens,a.hash,a.clamp,a.money,a.pay
local L,N=math.min,math.max
local P=40
local S={}a.Money=S
local function dd()
local m=a.st
local A=m.mon
if not A then A={ln={},own={},ipo={},o={},j={},g={}};m.mon=A end
return A
end
local function W()return a.st.hero end
local function bv(z,j)if j and j~=0 then return a.Self.fame(z,j)end local c=W();return c.fame and c.fame[z]or 0 end
local function cl(m)return a.Story.sums(m)end
local function gj(aF)local q=a.st
if q.min+aF>a.DAY then a.note(d(-466));return false end
q.min=q.min+aF
return true
end
local function aX(j)return j>=70 and d(-5122)or j>=50 and d(-5123)or j>=30 and d(-306)
or j>=15 and d(-307)or d(-5124)end
local function dC(j)return a.rnd(100)<=j end
local function gq(bN,at,aR,a5)s.ask(bN,at,aR,a5)end
local function Bf(z,h,aR,eP,ej)local i=T.by[z]return{'b',aR or G(i.name),function()
local ae=T.run(i,nil,h)if W().dead then a.forget();s.home('dead')elseif ae and ej then ej()end
end,eP,T.can(i,nil,h)}end
local function bx(I,lG)local l=a6(a.st.seed,I,lG)return{f=l%5<2,n=l//5%12+1,s=l//60%16+1,age=30+l//960%41,tm=l//39360%4+1}
end
local function wv(z)local j=bv(z)return j>=50 and d(-5125)or j>=15 and d(-5126)or j>-15 and d(-5127)or j>-50 and d(-5128)or d(-5129)
end
local function ws(e,p,sZ,pV,xd)e[#e+1]={'img',104,function(u,h,n)a.Face.who(u,h,n,0.85,p)s.bold(h+104,n+6,ag(d(-5130),p.age),19);s.text(h+104,n+34,sZ,17)if pV then s.text(h+104,n+58,pV,16)end
if xd then s.text(h+104,n+80,xd,16)end
end}end
local iO=a.data(1028,0,18,"|stage:01|brand:02|coin:03|good:04|bad:05|temper:06|hi:07|coax:08|pro:09|con:0A|serv:0B|care:0C|edu:0D|safe:0E|clean:0F|gift:0G|rank:0H|way:0I")local aG={g={'1He','1He'},s={'1Hf','1Hf'},b={'1Hg','1Hg'},h={'1Hh','1Hh'},m={'1Hi','1Hi'}}local function s5(f)for C,O in ipairs(dd().ln)do if O.k==f then return O end end end
local function hO(c)return c.job and a.Work.weekPay(c,c.job)or a.st.civ and a.st.civ.of and a.wx(1240)or 0 end
function S.limit()local c,b=W(),E.town()if(c.insolvent or 0)>a.st.day then return 0 end
local di,aP=c.job and a.Work.weekPay(c,c.job)*8 or a.st.civ and a.st.civ.of and a.wx(1240)*8 or 0,false
for k=1,#b.plots do if b.plots[k]>>16&3==2 then aP=true;di=di+w.price(b,k)//4 end end
for C,O in ipairs(dd().ln)do if O.k~='s'then di=di-O.p end end
if c.traits and c.traits.record then di=di//2 end
if aP and di<1000*P then di=1000*P end
if di>0 then di=di//100*a.Self.lean(b)end
if(c.auditUntil or 0)>a.st.day then di=di+di//5 end
if a.Press.active("panic",b.id)then di=di//2 end
return V(di,0,4000000)//1000*1000
end
local function BA(f,K,mQ,bI,ac)local A=dd()aA('world','hero',K,'loan')A.ln[#A.ln+1]={k=f,p=K,r=mQ,w=bI,s=0,t=W().town,at=ac}
end
function S.owed()local j=0;for C,O in ipairs(dd().ln)do j=j+O.p end return j end
function S.papers()local A,j=dd(),0;for k,D in pairs(A.own)do local p=A.a[k];if p then j=j+D.n*p.p end end return j end
function S.billMax()return a.px(400*P)end
function S.bill()for C,O in ipairs(dd().ln)do if O.k=='m'then return O.p end end return 0 end
function S.medical(K)local A=dd()aA('world','hero',K,'loan')for C,O in ipairs(A.ln)do if O.k=='m'then O.p=O.p+K;O.w=N(O.w,O.p//20);return end end
A.ln[#A.ln+1]={k='m',p=K,r=0,w=N(2*P,K//20),s=0,t=W().town}end
local function gQ(A,j)
table.remove(A.ln,j)a.news({'1Hj','1Hj'},0)end
local function Ey(j,K)local A,c=dd(),W()local O=A.ln[j]K=L(K,O.p)if c.cash<K then return a.note(a.F(d(-3978),ao(K)))end
aA('hero','world',K,'loan')O.p=O.p-K
if O.p<=0 then gQ(A,j)end
end
local function jk(c,A,O)for k in pairs(A.own)do S.sell(k,false,true)end
if c.cash<O.p then
local o7,rP,jG
for C,b in ipairs(a.st.towns)do
for k=1,#b.plots do
if b.plots[k]>>16&3==2 and b.plots[k]&63>0 and not(c.home and c.home.town==b.id and c.home.plot==k)then
local y=b.id*1000+k==O.at and 2000000000 or w.price(b,k)if y>(jG or 0)then o7,rP,jG=b,k,y end
end
end
end
if o7 then
local ai=w.at(o7,rP).name
T.by.sell.run(c,o7,nil,rP)a.news({'1Hk','1Hk'},0,ai)
end
end
local h=L(c.cash,O.p)if h>0 then aA('hero','world',h,'loan');O.p=O.p-h end
end
local function w4(g,l)return g//48000*l+g%48000*l//48000 end
function S.service(dH)local K,cH=0,0
local A=a.st.mon
if A then for C,O in ipairs(A.ln)do
local g=O.p
cH=N(cH,O.s)
for k=1,dH do
g=g+w4(g,O.r)local cg=L(O.w,g)K,g=K+cg,g-cg
end
end end
return K,cH
end
local function Di(c,A)for j=#A.ln,1,-1 do
local O=A.ln[j]local pP=w4(O.p,O.r)local cg=L(O.w,O.p+pP)if c.cash<cg and c.cash+c.bank>=cg then aA('bank','hero',cg-c.cash,'deposit')end
O.p=O.p+pP
if c.cash>=cg then
aA('hero',{O.t,'biz'},L(pP,cg),'interest');aA('hero','world',cg-L(pP,cg),'loan')O.p,O.s=O.p-cg,0
else
O.s=L(5,O.s+1)if O.s==1 then a.news({'1Hl','1Hl'},0,ao(cg))
elseif O.s==3 then a.news({'1Hm','1Hm'},0)elseif O.s==4 then a.news({'1Hn','1Hn'},0)end
if O.s>=4 then jk(c,A,O)elseif O.s==3 then
local h=L(c.cash,O.p)if h>0 then aA('hero','world',h,'loan');O.p=O.p-h end
end
if O.s==5 and O.p>0 then
if not c.insolvent then
c.insolvent=a.st.day+336
c.defaulted=true
for C,p in ipairs(A.ln)do
p.r,p.w,p.s=0,N(1,p.w//2),0
end
a.news({'1Ho','1Ho'},0)
end
bv(O.t,-3);E.fx({mood=-6})end
end
if O.p<=0 then gQ(A,j)end
end
end
local function dw(l)return l//10 ..d(-5235)..l%10 ..'%'end
ar.bank=function()local c,A,b=W(),dd(),E.town()local bn=w.has(b,'bank')local e={{'h',d(-5236)},{'r',d(-5237),ao(c.bank)..d(-5238)}}
local g7=S.service(1)if g7>0 then
e[#e+1]={'r',d(-5239),ao(g7)}e[#e+1]={'r',d(-5240),ao(hO(c)*2//5)}end
if(c.insolvent or 0)>a.st.day then e[#e+1]={'s',d(-5241)..' '..(c.insolvent-a.st.day)}end
if bn then
e[#e+1]=s.moneyRow('put')e[#e+1]=s.moneyRow('take')else e[#e+1]={'s',d(-5242)}end
if c.debt then
e[#e+1]={'r',d(-1333),ao(c.debt)}e[#e+1]={'b',d(-5243)..ao(L(c.debt,10*P)),function()a.Story.repay()end}
end
for j,O in ipairs(A.ln)do
e[#e+1]={'r',G(aG[O.k]),ao(O.p)}e[#e+1]={'s',dw(O.r)..d(-5244)..ao(O.w)..d(-5245)..G(iO:get('stage')[L(4,O.s)+1])}e[#e+1]={'b',d(-5246),function()
s.sum(G(aG[O.k]),d(-5247)..ao(O.p)..d(-5248)..ao(c.cash),L(O.p,c.cash),d(-5249),function(y)Ey(j,y)end)end,nil,c.cash<=0 and d(-790)or nil}end
if#A.ln==0 and not c.debt then e[#e+1]={'s',d(-5250)}end
if not bn then return e end
local di=S.limit()e[#e+1]={'t',di>0 and ag(d(-5251),ao(di))or d(-5252)}
if s5('g')then e[#e+1]={'s',d(-5253)}elseif di>0 then
e[#e+1]={'b',d(-5254),function()s.sum(d(-5255),d(-5256),di,d(-5257),function(rE)
s.go('loan',{k='g',c=rE,fn=function()return true end,d=1,y=2})end)end,d(-4959)..ao(di)}end
local xZ=c.job
for C,g in ipairs(c.pp)do if g.rel>=60 then xZ=true end end
e[#e+1]={'b',cl(d(-5258)),function()gq(d(-5259),cl(d(-5260)),d(-5261),function()BA('s',120*P,75,8*P)end)end,nil,
(c.insolvent or 0)>a.st.day and d(-5262)or s5('s')and d(-5253)or not xZ and d(-5263)or nil}
return e
end
local function tt()local A,q=dd(),a.st
local i=A.a
if not i then
i={{k=1,p=1000,v=1000,h={}}}A.a=i
for z,b in ipairs(q.towns)do
local az=w.count(b,'plant')>0 and af.by.plant or w.count(b,'factory')>0 and af.by.factory or w.count(b,'mine')>0 and af.by.mine
if az and#i<7 and a6(q.seed,z,901)%4>0 then
local y=320+a6(q.seed,z,902)%40*40
i[#i+1]={k=2,c=z,u=az,b=(#i+q.seed)%12+1,p=y*(70+a6(q.seed,z,903)%70)//100,v=y,o=y,h={}}end
end
if i[3]then i[3].x=q.day+60+a.rnd(490)end
end
local n,b6=a.year(),{}
for C,p in ipairs(i)do b6[p.k]=true end
if n>=1971 and not b6[3]then
for o=1,L(4,q.nn or 1)do
local y=500+a6(q.seed,o,905)%30*120
if o~=J.natOf(q.towns[1])then i[#i+1]={k=3,c=o,p=y,v=y,h={}}end
end
end
if n>=1976 and not b6[4]then i[#i+1]={k=4,p=2000,v=2000,h={}}end
if n>=2010 and not b6[5]then i[#i+1]={k=5,p=360,v=360,h={}}end
return i
end
local function o6(p)return iO:get('brand')[p.b]end
local function ix(p)if p.k==2 then return'«'..G(o6(p))..'»'end
if p.k==3 then return G(iO:get('coin')[(p.c-1)%8+1])..' · '..J.natName(p.c)end
return p.k==1 and d(-5264)or p.k==4 and d(-5265)or d(-5266)end
local function np(p)if p.k==2 then return G(af.list[p.u].name)..', '..w.name(a.st.towns[p.c])end
return p.k==3 and d(-5267)or p.k==1 and d(-5268)or p.k==4 and d(-5269)
or d(-5270)end
local function e6()local b=E.town()if a.year()>=1998 then return 3 end
if w.has(b,'bank')then return w.pop(b)>=1500 and 10 or 25 end
if a.year()>=1905 and w.has(b,'mail')then return 25 end
end
local function uo(p,j)return j*p.p//1000*1000+j*p.p%1000 end
function S.buy(k,k8)local A,c,x=dd(),W(),e6()local p=A.a[k]if not x or p.dead then return a.note(d(-5271))end
local D=A.own[k]or{n=0,b=0}
local zC=p.p*(1000+x)local j=L(L(k8,c.cash,400000)*1000//zC,320000//p.p-D.n)if j<1 then return a.note(d(-5272))end
local o=(j*zC+999)//1000
aA('hero','world',o,'stock')D.n,D.b=D.n+j,D.b+o
A.own[k]=D
a.note(ag(d(-5273),j,ao(o)))end
function S.sell(k,ir,CB)local A,x=dd(),e6()local p,D=A.a[k],A.own[k]if CB then x=x or 25 end
if not x or not D then return a.note(d(-5274))end
local j=ir and N(1,D.n//2)or D.n
local y=j*p.p
local bY=y//1000*(1000-x)+y%1000*(1000-x)//1000
local aH=j==D.n and D.b or D.b//2
aA('world','hero',bY,'stock')D.n,D.b=D.n-j,D.b-aH
if D.n<1 then A.own[k]=nil end
a.note(ag(bY>=aH and d(-5275)or d(-5276),ao(bY),ao(math.abs(bY-aH))))
end
local function bH(p)if not p.s or a.st.day-p.s>120 then return d(-5277)end
if p.r==0 then return d(-5278)end
return p.r>=115 and d(-5279)or p.r<=87 and d(-5280)
or d(-5281)end
local function iY(A,k,p)p.p,p.v,p.x,p.dead=4,4,nil,true
A.nw={a.st.day,k,9}end
local function bP(bg,K)if K<=0 or a.st.towns[bg[1]][bg[2]]<K then return 0 end
aA(bg,'hero',K,'dividend')return K
end
local function Dx(A)local i,q=A.a,a.st
local bI=q.day//7
local function v(k,m,j)return a6(q.seed,bI,k*8+m)%j+1 end
local v9=v(0,0,420)==1
local K,eT=0,0
for k,p in ipairs(i)do
local cp,f=p.p,p.k
if f==2 and not p.dead then
local b=q.towns[p.c]local o=w.scan(b)local lL=p.o*((o.n[p.u]or 0)==0 and 50 or 70+(o.jobs>0 and(b.emp or 0)*30//o.jobs or 0))//100
p.v=N(24,p.v+(lL-p.v)//40+p.v*(v(k,1,41)-21)//2000)if v(k,2,60)==1 then
local cD=v(k,3,2)==1
p.v,p.p=p.v*(cD and 115 or 85)//100,p.p*(cD and 108 or 92)//100
A.nw={q.day,k,cD and v(k,4,4)or 4+v(k,4,4)}if next(A.own)then a.news({'«{1}»: {2}','"{1}": {2}'},0,o6(p),iO:get(cD and'good'or'bad')[A.nw[3]-(cD and 0 or 4)])end
end
if p.x then
p.p=p.p*126//125+1
if q.day>p.x then
iY(A,k,p)if next(A.own)then a.news({'1IY','1IY'},0,o6(p))end
end
else p.p=p.p+(p.v-p.p)//20 end
if not p.dead then p.p=N(4,p.p*(975+v(k,5,49))//1000);K=K+p.p*1000//p.o;eT=eT+1 end
elseif f==3 then
p.v=V((p.v*(995+v(k,1,9))+500)//1000,100,40000)if v(k,2,220)==1 then p.v=p.v*3//5;A.nw={q.day,k,10}end
p.p=N(50,p.p+(p.v-p.p)*3//10+v(k,3,21)-11)
elseif f==5 then p.p=V(p.p*(856+v(k,1,287))//1000,20,900000)end
if v9 and(f==2 and not p.dead or f>=4)then p.p=N(4,p.p*62//100)end
local hn=p.h
hn[#hn+1]=cp
if#hn>24 then table.remove(hn,1)end
end
for C,p in ipairs(i)do if p.k==4 and eT>0 and A.mean then p.p=N(50,p.p*V(K//eT*1000//A.mean,500,1500)//1000)end end
A.mean=eT>0 and K//eT or nil
if v9 then
A.nw={q.day,0,11}if next(A.own)then a.news({'1IZ','1IZ'},0)end
end
A.q=(A.q or 0)+1
if A.q>=12 then
A.q=0
local bY,bL=0,1
for z,b in ipairs(q.towns)do if b.cap and b.nat==J.natOf(E.town())then bL=z end end
for k,D in pairs(A.own)do
local p=i[k]if p.k==1 then bY=bY+bP({bL,'gov'},D.n*10)elseif p.k==2 and not p.dead and not p.x then bY=bY+bP({p.c,'biz'},D.n*p.v*9//1000)
elseif p.k==4 and i[2]then bY=bY+bP({i[2+bI%eT].c,'biz'},D.n*p.p*7//1000)end
end
if bY>0 then a.news({'1Ia','1Ia'},0,ao(bY))end
end
end
local function DQ(A)local t=A.nw
local p=t and A.a[t[2]]if not t or a.st.day-t[1]>=14 then return end
if t[3]==11 then return d(-5283)end
if t[3]==10 then return ix(p)..d(-5285)end
if t[3]==9 then return ix(p)..d(-5286)end
return ix(p)..': '..G(iO:get(t[3]>4 and'bad'or'good')[(t[3]-1)%4+1])end
local function vZ(u,p,h,n,r,c)local hn,d4,eB=p.h,p.p,p.p
for C,y in ipairs(hn)do d4,eB=L(d4,y),N(eB,y)end
if(eB-d4)*16<p.p then d4,eB=d4-p.p//20-1,eB+p.p//20+1 end
local j,as=#hn+1,{}for f=1,j do
local y=hn[f]or p.p
as[#as+1]=h+(f-1)*r//N(1,j-1);as[#as+1]=n+c-(y-d4)*c//(eB-d4)end
if j>1 then u:polyline(as)end
end
local function vY(p)local D=p.h[N(1,#p.h-3)]or p.p
local j=(p.p-D)*100//N(1,D)return(j>0 and'+'or'')..j..'%'end
local function b2(b,k)local c=W();return b.plots[k]>>16&3==2 and b.plots[k]&63>0 and not(c.home and c.home.town==b.id and c.home.plot==k)end
local b5=1
ar.stock=function()local A,b=dd(),E.town()local i=tt()local K=0
for k,D in pairs(A.own)do K=K+uo(i[k],D.n)end
local e={{'h',d(-5287)},{'s',d(-5288)},{'t',d(-5289)..ao(K)},s.tabs({d(-5290),d(-5291),d(-5292)},b5,function(f)b5=f end)}
if b5==3 then
local db
for k=1,#b.plots do
if b2(b,k)then
local I,r=b.id*1000+k,w.price(b,k)local p=A.ipo[I]db=true
e[#e+1]={'r',G(w.at(b,k).name),d(-5293)..ao(r)..(p and ag(d(-5294),p.s)or'')}if p then e[#e+1]={'bar',d(-5295),p.m,p.m>=50 and d(-5296)or p.m>=15 and d(-5297)or d(-5298)}end
local u={'g'}for C,m in ipairs{10,25,40}do
u[#u+1]={m..'%',function()if r<5000*P then return a.note(ag(d(-5299),ao(5000*P),ao(r)))end
if(p and p.s or 0)+m>80 then return a.note(d(-5300))end
local bY=r//100*m*92//100
gq(ag(d(-5301),m),ag(d(-5302),ao(bY)),d(-5303),function()
aA('world','hero',bY,'issue')local t=A.ipo[I]or{s=0,m=60}t.s=t.s+m
A.ipo[I]=t
a.news({'1Iu','1Iu'},0,w.at(b,k).name,t.s)end)end}end
if p then
local o=r//100*p.s*11//10
u[#u+1]={d(-5305),function()
gq(d(-5306),ao(o)..'.',d(-5307),function()if W().cash<o then return a.note(ag(d(-3978),ao(o)))end
aA('hero','world',o,'issue');A.ipo[I]=nil
end)end}end
e[#e+1]=u
end
end
if not db then e[#e+1]={'t',d(-5308)}end
return e
end
local db
for k,p in ipairs(i)do
local D=A.own[k]if b5==1 or D then
db=true
e[#e+1]={'img',64,function(u,h,n,r)s.round(h-8,n,r+16,58)s.bold(h+2,n+6,ix(p),18);s.text(h+2,n+32,D and d(-5309)..D.n..' · '..ao(uo(p,D.n))or np(p),15)
vZ(u,p,h+270,n+10,70,38)s.bold(h+352,n+6,ao(p.p),17);s.text(h+352,n+32,p.dead and d(-5310)or vY(p),16)s.hit(h-8,n,r+16,58,function()s.go('paper',k)end)end}end
end
if not db then e[#e+1]={'t',d(-5311)}end
local m=DQ(A)if m then e[#e+1]={'s',m}end
return e
end
ar.paper=function(k)local A,c,x=dd(),W(),e6()local p=A.a and A.a[k or 0]if not p then return{{'h',d(-5287)}}end
local D=A.own[k]local e={{'h',ix(p)},{'s',np(p)},{'img',150,function(u,h,n,r)
s.bold(h,n,ao(p.p),26);s.text(h+200,n+8,d(-5312)..vY(p),18)s.round(h-2,n+40,r+4,104);vZ(u,p,h+4,n+48,r-8,88)end},{'t',D and ag(d(-5313),D.n,ao(uo(p,D.n)),ao(D.b))or d(-5314)},
{'s',x and d(-5315)..dw(x)or d(-5316)}}if p.k==2 and not p.dead then
e[#e+1]={'t',bH(p)}e[#e+1]={'b',d(-5317),function()
if not gj(120)then return end
p.s,p.r=a.st.day,p.x and 0 or p.v*100//p.p
E.fx({energy=-8})end,nil,c.town~=p.c and d(-5318)..w.name(a.st.towns[p.c])..'.'or nil}if p.x and p.r==0 and p.s and a.st.day-p.s<=120 then
e[#e+1]={'b',d(-5319),function()
iY(A,k,p)local b=E.town()aA(b.biz>=60*P and{b.id,'biz'}or'world','hero',60*P,'story')bv(b.id,10)a.note(cl(d(-5320)))
a.news({'1J9','1J9'},0,o6(p))end}end
end
if x and not p.dead then
e[#e+1]={'b',d(-4041),function()s.sum(d(-5322),d(-5323),c.cash,d(-5324),function(y)S.buy(k,y)end)
end,nil,c.cash<=0 and d(-790)or nil}end
if D then e[#e+1]={'g',{d(-5325),function()S.sell(k,true)end},{d(-5326),function()S.sell(k)end}}end
return e
end
local EU=T.by.sell.run
T.by.sell.run=function(c,b,k,h)local A=dd()local I=b.id*1000+h
local p=A.ipo[I]local cg=p and w.price(b,h)//100*p.s
local F=EU(c,b,k,h)if p then aA('hero','world',L(c.cash,cg),'issue');A.ipo[I]=nil end
A.o[I]=nil
return F
end
local function CT(c,A)
for I,p in pairs(A.ipo)do
local b,k=a.st.towns[I//1000],I%1000
if not b2(b,k)then A.ipo[I]=nil
else
local n=w.yield(b,k)aA('hero','world',L(c.cash,n*p.s//100),'issue')p.m=V(p.m+(n>0 and 1 or-3),0,100)if p.s>50 and p.m<15 then
a.news({'1JF','1JF'},0,w.at(b,k).name)
T.by.sell.run(c,b,nil,k)elseif a6(a.st.seed,a.st.day,I,7)%40==0 and b.id==c.town and am.waiting()==0 then am.push('sx_meet',{key=I})end
end
end
end
local function c4(i,j)local p=dd().ipo[i.key];if p then p.m=V(p.m+j,0,100)end end
am.def('sx_meet',{t={'1JG','1JG'},
x=function(i)return G(w.at(a.st.towns[i.key//1000],i.key%1000).name)..d(-5329)end,
o={{function()return cl(d(-5330))end,function(i)if W().cash<10*P then a.note(cl(d(-5331)));return false end
aA('hero',{W().town,'biz'},10*P,'issue');c4(i,12)return d(-5332)end},
{{'1JL','1JL'},function(i)c4(i,dC(50)and 10 or-4);E.fx({mood=-2});return d(-5334)end},
{{'1JN','1JN'},function(i)c4(i,16);E.fx({mood=-5});return d(-5336)end}}})am.def('sx_tip',{t={'1JP','1JP'},
x=function(i)return ag(d(-5338),ix(dd().a[i.i]))end,o={{function()return cl(d(-5339))end,function(i)
local p=dd().a[i.i]if W().cash<30*P or not e6()or p.dead then a.note(cl(d(-5340)));return false end
p.p=p.p*(dC(45)and 125 or 80)//100
S.buy(i.i,30*P)return d(-5341)end},
{{'1JU','1JU'},function()E.fx({mood=1});return d(-5343)end}}})local oa=w.price
local function fn(b,k,g)local f=af.list[g&63]
return g>>6&3==2 or f.cap>0 and f.cap<=8 and g>>8&255==0 or a6(a.st.seed,b.id*1000+k,954+a.st.day//56)%5==0
end
local function hX(b,k)local f,g=w.at(b,k)if not f or g>>16&3~=0 or g>>6&3==1 or g>>18&15==0 then return end
local I=b.id*1000+k
local p=bx(I,951)
p.key,p.d,p.i,p.t,p.k,p.ad=I,dd().o[I]or{},k,b,f,fn(b,k,g)return p
end
function w.price(b,k)local y=oa(b,k)local A=a.st.mon
local v=A and A.o[b.id*1000+k]if v then
local aP=(b.plots[k]or 0)>>16&3
if v.a and aP==0 then return v.a end
if v.paid and aP==2 and(v.f or a.st.day-v.u<336)and v.paid*5//4<y then return v.paid*5//4 end
end
return y
end
local function s2(p)local v=p.d
local sV=(p.ad and 100 or({135,180,110,115})[p.tm])*(100-E.q(5)*3)//100*(600-V(bv(p.t.id),-60,60))//600*(100-(v.m or 0))//100
if v.f then sV=sV*3//4 end
return oa(p.t,p.i)//100*N(sV,v.f and 54 or 72)
end
local function cq(p)p.d.u=a.st.day;dd().o[p.key]=p.d;return p.d end
local function co(p)local aj=(p.d.no or 0)-a.st.day
if aj>0 then a.note(d(-5344)..aj..'.');return true end
end
local function v3(p)return V(({35,18,55,45})[p.tm]+E.q(5)*8+bv(p.t.id)//5+a.Self.regard(p.t)*4,5,90)end
local function ye(p)return V(22+({0,-18,5,30})[p.tm]+E.q(1)*6-bv(p.t.id)//4+(a.Self.is('cruel')and 8 or 0),5,85)end
local function iR(p,j)if co(p)then return end
if W().cash<j then return a.note(d(-5345))end
if not gj(20)then return end
local v=cq(p)local l=j*100//N(1,s2(p)//100)//100
if l>=100 then
v.a,v.no,v.t=j,nil,nil
a.note(l>=160 and d(-5346)or ag(d(-5347),ao(j)))
return true
end
v.t=(v.t or 0)+(l<40 and 2 or 1)local bo=(E.q(5)>=2 and 4 or 3)-v.t
local m=l<40 and d(-5348)or l<75 and d(-5349)
or d(-5350)if bo<=0 then v.t,v.no=nil,a.st.day+10;m=m..d(-5351)
else m=m..d(-5352)..bo..'.'end
a.note(m)return bo<=0
end
local function BU(p)local v=p.d
if co(p)then return end
if v.day==a.st.day then return a.note(d(-5353))end
if(v.m or 0)>=15 then return a.note(d(-5354))end
if not gj(60)then return end
cq(p).day=a.st.day
if dC(v3(p))then
v.m=(v.m or 0)+5
a.note(d(-5355))
else
a.note(G(iO:get('coax')[p.tm]))if dC(25)then v.no=a.st.day+5 end
end
end
local function n9(p)local v,c,z=p.d,W(),p.t.id
if co(p)then return end
if v.f then return a.note(d(-5356))end
if not gj(60)then return end
cq(p)if dC(ye(p))then
v.a,v.f=nil,1
bv(z,-5)return a.note(d(-5357))
end
v.no=a.st.day+30
local m=bv(z)>=25 and d(-5358)or p.tm==2 and d(-5359)or d(-5360)
bv(z,-3)if dC(26+(c.fame[z]<0 and 10 or 0))then
local ed=L(c.cash,60*P)if ed>0 then aA('hero',{z,'gov'},ed,'fine')end
E.fx({mood=-20})a.news({'1Jn','1Jn'},0,{'1Jo','1Jo'},ao(ed))
m=m..d(-5363)end
a.note(m)end
for C,z in ipairs{'buy','buy_home'}do
local i=T.by[z]local ou,fa=i.test,i.run
i.test=function(c,b,k,h)local p=z=='buy'and h and hX(b,h)if p and not(p.d.a or p.ad)then return d(-5364)end
return ou(c,b,k,h)end
i.run=function(c,b,k,h)local A,I=dd(),b.id*1000+h
local v=A.o[I]local y=v and v.a and oa(b,h)local F=fa(c,b,k,h)A.o[I]=y and v.a<y*4//5 and{paid=v.a,u=a.st.day,f=v.f}or nil
return F
end
end
local lV={h={20,30,50},b={40,50,60},g={0}}
local l8={h={5,10,15,20},b={3,5,10},g={1,2,3,5}}local function mQ(M,v,n)if M=='g'then return 104+(n-1)*4 end
return(M=='h'and 60 or 80)+(v==1 and 10 or v==3 and-5 or 0)+(n-1)*5
end
local function zT(j,l,dg)local ei=dg*48
return j//ei+(j//100)*l//480*(ei+1)//(2*ei)+1
end
function S.own(M,al)return al*lV[M][1]//100 end
local function vS(M,c,r,al)if(c.insolvent or 0)>a.st.day then return d(-5262)end
local i5=hO(c)+(M=='b'and al//150 or 0)
if r>0 and S.service(1)+r>i5*2//5 then
return d(-5365)end
end
local function yz(M,c,b,r,al)local yx=vS(M,c,r,al)if yx then return yx end
if not w.has(b,'bank')then return d(-5366)end
if s5(M)then return M=='h'and d(-5367)or d(-5368)end
if M=='g'then if al>S.limit()then return ag(d(-5369),ao(N(0,S.limit())))end return end
if c.traits and c.traits.record then return d(-5370)end
local i5=hO(c)+(M=='b'and al//150 or 0)if M=='h'and i5==0 then return d(-5371)end
end
function S.credit(M,al,a5,I,v,n)local c=W()v,n=v or 2,n or 2
local j=al-al*lV[M][v]//100
local l=mQ(M,v,n)local r=zT(j,l,l8[M][n])if vS(M,c,r,al)then return false end
local hD=c.cash
aA('world','hero',j,'loan')
local ae=a5()if ae==false or M~='g'and c.cash>hD+j-al//2 then aA('hero','world',L(j,c.cash),'loan');return false end
local A=dd()A.ln[#A.ln+1]={k=M,p=j,r=l,w=r,s=0,t=c.town,at=I}a.news({'1Jy','1Jy'},0,aG[M],ao(j),ao(r))
return true
end
function S.creditRow(M,al,a5,I,ej)local c=W()local dS=yz(M,c,E.town(),0,al)return{'b',M=='h'and d(-5373)or d(-5374),function()s.go('loan',{k=M,c=al,fn=a5,key=I,after=ej,d=2,y=2})end,
ag(d(-5375),ao(al*lV[M][1]//100)),dS}end
ar.loan=function(i)local c,b=W(),E.town()local M,al=i.k,i.c
local aP=al*lV[M][i.d]//100
local j,l,dg=al-aP,mQ(M,i.d,i.y),l8[M][i.y]local r=zT(j,l,dg)
local fs=#lV[M]==1
local e={{'h',G(aG[M])},{'r',fs and d(-5376)or d(-939),ao(al)}}if not fs then
e[#e+1]={'t',d(-5377)}local u={'g'}for v,y in ipairs(lV[M])do u[#u+1]={y..'%',function()i.d=v end,i.d==v}end
e[#e+1]=u
end
e[#e+1]={'t',d(-5378)}local u={'g'}for n,y in ipairs(l8[M])do u[#u+1]={ag(d(-5379),y),function()i.y=n end,i.y==n}end
e[#e+1]=u
if not fs then e[#e+1]={'r',d(-5380),ao(aP)}end
e[#e+1]={'r',d(-5381),ao(j)}
e[#e+1]={'r',d(-5382),dw(l)..d(-5383)}e[#e+1]={'r',d(-5384),ao(r)..d(-818)}e[#e+1]={'r',d(-5385),ao(aP+r*dg*48)}local aj=yz(M,c,b,r,al)e[#e+1]={'t',aj and d(-5386)..aj or d(-5387)}
e[#e+1]={'s',d(-5388)}
e[#e+1]={'b',d(-5389),function()if S.credit(M,al,i.fn,i.key,i.d,i.y)then s.back();if i.after then i.after()end;a.note(ag(d(-5390),ao(r)))end
end,nil,aj or c.cash<aP and ag(d(-5391),ao(aP))or nil}return e
end
local function ll(p)local c=W()local t=44-c.edu*8-E.q(4)*4
if t>44 then return d(-5392)end
t=N(6,t)local c8=s2(p)//100*(100+a6(a.st.seed,p.key,977)%(t+1)-t//2)//100
return ag(d(-5393),ao(c8*(100-t//2)),ao(c8*(100+t//2)))end
local K=0
ar.owner=function(k)local b,c=E.town(),W()local p=k and hX(b,k)if not p then return{{'h',d(-5394)},{'t',d(-5395)}}end
local v,z=p.d,b.id
local e={{'h',_.name(p)}}
ws(e,p,d(-5396)..a.lower(G(p.k.name)),G(iO:get('temper')[p.tm]),wv(z))e[#e+1]={'t',G(iO:get('hi')[p.tm])}e[#e+1]={'t',v.a and d(-5397)..ao(v.a)or p.ad and d(-5398)..ao(w.price(b,k))
or v.f and d(-5399)or(v.m or 0)>0 and d(-5400)or d(-5401)}if not v.a then
e[#e+1]={'s',d(-5402)..aX(v3(p))..d(-5403)..aX(ye(p))..'.'}
e[#e+1]={'s',ll(p)}end
if v.a or p.ad then
local aD=p.k.cap>0 and p.k.cap<=8 and w.numOf(b.plots[k])==0 and w.isOpen(b,k)and'buy_home'or'buy'local al=w.price(b,k)e[#e+1]=Bf(aD,k,d(-5404),ao(al),s.back)
local aI=S.creditRow(aD=='buy_home'and'h'or'b',al,function()return T.run(T.by[aD],nil,k)and true or false end,p.key,s.back)aI[5]=aI[5]or T.can(T.by[aD],nil,k)and d(-5405)or nil
e[#e+1]=aI
end
if not v.a then
e[#e+1]={'b',d(-5406),function()K=L(c.cash,s2(p)*4//5)//100;s.go('bid',k)end}e[#e+1]={'b',d(-5407),function()BU(p)end}end
e[#e+1]={'b',d(-5408),function()
if co(p)or not gj(30)then return end
E.fx({mood=2})local av=_.chance(b,k,30)a.note(d(-5409)..(av and' '..ag(d(-469),_.name(av))or''))
end}if not v.a then e[#e+1]={'b',d(-5410),function()n9(p)end}end
return e
end
ar.bid=function(k)local b,c=E.town(),W()local p=k and hX(b,k)if not p or p.d.a then return{{'h',d(-5411)},{'b',d(-1055),function()s.back()end}}end
local e={{'h',d(-5412)..a.lower(G(p.k.name))},{'t',d(-5413)},{'s',ll(p)}}
s.pad(e,c.cash//100,function()return K end,function(y)K=y end)e[#e+1]={'b',ag(d(-5414),ao(K*100)),function()if iR(p,K*100)then s.back()end end,nil,K<1 and d(-766)or nil}
return e
end
ar.ads=function()local b=E.town()local e={{'h',d(-5415)},{'s',w.name(b)..d(-5416)}}local c1=0
for k=1,#b.plots do
local g=b.plots[k]if g==0 then
c1=c1+1
if c1<=3 then e[#e+1]={'b',d(-5417),function()s.go('spot',k)end,ao(w.land(b))}end
elseif g>>16&3==0 and g>>6&3~=1 and g>>18&15>0 and fn(b,k,g)then
e[#e+1]={'b',G(w.at(b,k).name)..(g>>6&3==2 and d(-5418)or''),function()s.go('spot',k)end,ao(w.price(b,k))}end
end
if#e==2 then e[#e+1]={'t',d(-5419)}end
return e
end
local function Ez(b)if not w.has(b,'ads')then return end
local B=dd().j[b.id]or{r=0}local p=bx(b.id*1000,3000)p.j,p.honest=B,p.tm==2 or p.tm==3
return p
end
local function jC(b,B,dM)local f=a.rnd(4)local bz=iO:get(dM and'pro'or'con')[f]
bv(b.id,dM and 4 or-4)B.last={a.st.day,f,dM}a.news({'1Ki','1Ki'},b.id,ag(G(bz),E.name()),dM and'+4'or'-4')return ag(G(bz),E.name())end
ar.press_man=function()local b,c=E.town(),W()
local p=Ez(b)if not p then return{{'h',d(-5421)},{'t',d(-5422)}}end
local B,Y=p.j,a.st.day
local e={{'h',_.name(p)}}ws(e,p,d(-5423),p.honest and d(-5424)or d(-5425),wv(b.id))
e[#e+1]={'t',B.r>=25 and d(-5426)or B.r<=-25 and d(-5427)
or d(-5428)}e[#e+1]={'s',(B.hush or 0)>Y and d(-5429)or(B.paid or 0)>Y and d(-5430)or B.r>=25 and d(-5431)
or B.r<=-25 and d(-5432)or d(-5433)}if B.last and Y-B.last[1]<7 then e[#e+1]={'s',d(-5434)..ag(G(iO:get(B.last[3]and'pro'or'con')[B.last[2]]),E.name())}end
local al=(25+(w.pop(b)>=3000 and 60 or 40))*P
local function aD(aR,aF,a5,eP,dS)e[#e+1]={'b',aR,function()if B.day==Y then return a.note(d(-5435))end
if not gj(aF)then return end
B.day=Y
dd().j[b.id]=B
a.note(a5())end,eP,dS}end
aD(d(-5436),60,function()B.r=L(100,B.r+5+a.rnd(5));return d(-5437)end)
aD(d(-5438),90,function()B.int=Y;return d(-5439)..jC(b,B,B.r>-25)end,nil,Y-(B.int or-99)<28 and d(-5440)or nil)aD(d(-5441),60,function()
if p.honest then B.r=N(-100,B.r-35);return d(-5442)..jC(b,B,false)end
aA('hero',{b.id,'folk'},al,'bribe')B.paid,B.r=Y+120,N(B.r,20)return d(-5443)
end,ao(al),c.cash<al and d(-226)or nil)aD(d(-5444),60,function()if dC(V(20+(p.tm==4 and 30 or 0)+E.q(1)*6,5,85))then B.hush,B.r=Y+180,L(B.r,-20);return d(-5445)end
B.r=N(-100,B.r-40)return d(-5446)..jC(b,B,false)end)return e
end
a.on('week',function()local q=a.st
local c,A=q.hero,q.mon
if not A or not c or c.dead then return end
local Y,b=q.day,E.town()if A.ln[1]then Di(c,A)end
if A.a then
Dx(A)if next(A.own)and e6()and am.waiting()==0 and a6(q.seed,Y,5,71)%30==0 then
local k=2+a6(q.seed,Y,6,71)%(#A.a-1)if A.a[k].k==2 and not A.a[k].dead then am.push('sx_tip',{i=k})end
end
end
if next(A.ipo)then CT(c,A)end
for I,v in pairs(A.o)do
local be=Y-(v.u or 0)if v.paid then if not v.f and be>=336 then A.o[I]=nil end
elseif be>56 then A.o[I]=nil end
end
local B=A.j[b.id]if B and B.r~=0 and(B.hush or 0)<Y and w.has(b,'ads')and a.rnd(6)==1 then
if(B.paid or 0)>Y or B.r>=25 then jC(b,B,true)elseif B.r<=-25 then jC(b,B,false)end
end
end)local function aa(bz,ai,h7)s.dealsMore[#s.dealsMore+1]={bz,ai,h7}end
aa({'1Hq','1Hq'},'bank')aa({'1Id','1Id'},'stock')
aa({'1Kd','1Kd'},'ads')aa({'1L7','1L7'},'press_man',function()return w.has(E.town(),'ads')end)s.spotMore[#s.spotMore+1]=function(e,b,k)local p=hX(b,k)if p then e[#e+1]={'b',d(-5448).._.name(p),function()s.go('owner',k)end,(p.d.a or p.ad)and d(-5449)or nil}end
local f=w.at(b,k)local m=f and w.isOpen(b,k)and f.tags or''if m:find('bank',1,true)then
e[#e+1]={'b',d(-5450),s.link('bank')}e[#e+1]={'b',d(-5451),s.link('stock')}
elseif m:find('ads',1,true)then e[#e+1]={'b',d(-5452),s.link('press_man')}end
end
end

end}
