return{function()
do
local a=Sim
local d,s,aP=a.L,a.U,a.Hero
local c4={}a.Living=c4
local p9={{{'2p1','2p1'},35,{'2p2','2p2'}},{{'2p3','2p3'},20,{'2p4','2p4'}},{{'2p5','2p5'},30,{'2p6','2p6'}},
{{'2p7','2p7'},42,{'2p8','2p8'}},{{'2p9','2p9'},24,{'2pA','2pA'}},{{'2pB','2pB'},48,{'2pC','2pC'}},{{'2pD','2pD'},25,{'2pE','2pE'}},
{{'2pF','2pF'},65,{'2pG','2pG'}}}local function sM(b,j)if j==6 then
for C,f in ipairs(a.st.fam and a.st.fam.kids or{})do
if not f.away and a.st.day-f.b>=6*336 and a.st.day-f.b<18*336 then return true end
end
return false
end
return j~=3 and j~=8 or b.home and b.home.town==b.town
end
local function cO(j,k)return a.px(p9[j][2]*(k==2 and 3 or k))end
function c4.quote()local b,K=a.st.hero,0
if b.living and not(b.jail or b.army or a.st.way)then
for j in ipairs(p9)do if sM(b,j)then K=K+cO(j,b.living[j]or 0)end end
end
return K
end
function c4.fare(k)local b=a.st.hero
if a.Press.active('motors',b.town)then k=k*9//10 end
return k-((b.passEnd or 0)>a.st.day and k*(b.discount or 0)//10 or 0)end
function c4.week()local b,v=a.st.hero,a.st.day
if not b or b.dead or b.jail or b.army or a.st.way or not b.living or b.billed==v then return end
b.billed,b.skipped,b.spent,b.unpaidLiving=v,0,0,nil
for j in ipairs(p9)do
local k=b.living[j]or 0
if k>0 and sM(b,j)then
local K=cO(j,k)if b.cash-K<(b.plan and b.plan.floor or 0)then
b.skipped=b.skipped+1;b.unpaidLiving=true
else
a.pay('hero',{b.town,'biz'},K,'living')
b.spent=b.spent+K
if j==1 then b.stock=b.stock+2*k;aP.fx({mood=2*k})elseif j==2 then b.dress=math.min(100,(b.dress or 0)+12*k)elseif j==3 then aP.fx({clean=15*k});a.Mind.change(b,-4*k)elseif j==4 then aP.fx({health=2*k})elseif j==5 then aP.fx({mood=5*k});a.Mind.change(b,-9*k)
elseif j==6 then
for C,f in ipairs(a.st.fam.kids)do
if not f.away and v-f.b>=6*336 and v-f.b<18*336 then
f.lessons=(f.lessons or 0)+k
if f.lessons>=4 then f.lessons=f.lessons-4;f.lv=math.min(60,(f.lv or 5)+1)end
end
end
elseif j==7 then b.discount,b.passEnd=k,v+7
else aP.fx({energy=10*k});a.Mind.change(b,-4*k,-5*k)end
end
end
end
end
a.on('week',c4.week)s.screens.living=function()local b=a.st.hero
local e={{'h',d(-5096)},{'r',d(-11473),a.money(c4.quote())},{'s',d(-11474)}}
if b.billed then e[#e+1]={'s',a.F(d(-11475),a.money(b.spent),b.skipped)}end
for j,u in ipairs(p9)do
local k=b.living and b.living[j]or 0
local aT=k==0 and d(-11476)or(k==1 and'+'or'++')..' '..a.money(cO(j,k))
e[#e+1]={'b',a.T(u[1])..' · '..aT,function()b.living=b.living or{};b.living[j]=(k+1)%3
end,a.T(u[3]),k==0 and not sM(b,j)and(j==6 and d(-11477)or d(-11478))or nil}
end
e[#e+1]={'b',d(-11479),function()b.living=nil;b.unpaidLiving=nil;a.save()end}e[#e+1]={'b',d(-1021),function()a.save();s.back()end}return e
end
s.dealsMore[#s.dealsMore+1]={{'1Fe','1Fe'},'living'}
end
do
local a=Sim
local s,d,_,T,G=a.U,a.L,a.People,a.A,a.Town
local V,L,N=a.clamp,math.min,math.max
local P={}a.Memory=P
local aH={assisted={{'2pO','2pO'},38,{gr=4,tr=3}},studyGroup={{'2pP','2pP'},40,{tr=6,rp=6}},
guide={{'2pQ','2pQ'},65,{tr=8,rp=5}},partners={{'2pR','2pR'},80,{tr=15,rp=10}},help={{'2pS','2pS'},60,{gr=20,tr=5}},loan={{'2pT','2pT'},50,{gr=10}},paid={{'2pU','2pU'},40,{tr=15}},refuse={{'2pV','2pV'},50,{rs=15,tr=-5}},
doctor={{'14E','14E'},70,{gr=15,rp=5}},saved={{'2pW','2pW'},95,{gr=40,rp=20,tr=10}},betray={{'2oW','2oW'},90,{rs=40,tr=-30}},threat={{'2pX','2pX'},70,{fe=30,rs=15}},study={{'2pY','2pY'},90,{gr=35,rp=10,tr=10}},taught={{'2pZ','2pZ'},80,{gr=20,rp=20}},
witness={{'2pa','2pa'},90,{rp=-20,fe=10}},wronged={{'2pb','2pb'},70,{rs=25}},stood={{'2pc','2pc'},75,{gr=20,rp=15,tr=10}},rescue={{'2pd','2pd'},70,{gr=20,rp=10}},
kept={{'2pe','2pe'},60,{tr=15,gr=5}},broke={{'2pf','2pf'},70,{tr=-25,rs=20}},}P.KIND=aH
local function aT(f)return aH[f]and aH[f][1]or{'?','?'}end
function P.last(g)return g.mem and g.mem[#g.mem]end
a.on('load',function(q)for C,g in ipairs(q.hero.pp)do
local az=g.memory
if az then
local A=P.last(g)if not g.mem and az.kind and az.day then
local u=aH[az.kind]A={k=az.kind,d=az.day,w=u and u[2]or 50}g.mem={A}end
if A and A.k==az.kind and A.d==az.day then
if az.used then A.u=A.k=='refuse'and'peace'or'ref'end
A.cold,A.family=az.cold,az.family
end
g.memory=nil
end
end
end)function P.feel(g)if not g.rs then g.rs={tr=(g.rel or 10)//2,rp=20,fe=0,gr=0,rs=0}end
return g.rs
end
function P.remember(g,M,r)local u=aH[M]g.mem=g.mem or{}local A={k=M,d=a.st.day,w=r or(u and u[2])or 50}
if#g.mem>=5 then
local dQ=1
for j,h in ipairs(g.mem)do if h.w<g.mem[dQ].w then dQ=j end end
table.remove(g.mem,dQ)end
g.mem[#g.mem+1]=A
local y=P.feel(g)for f,k in pairs(u and u[3]or{})do y[f]=V((y[f]or 0)+k,0,100)end
return A
end
local function jo(b,g)for C,p in ipairs(b.pp)do if g==p then return true end end
end
T.register('help_friend','people',{'2pg','2pg'},{mins=30,test=function(b,c,j,g)if not jo(b,g)or g.town~=c.id then return d(-11499)end
if(g.helpDay or-336)+336>a.st.day then return d(-11500)end
if b.cash<200 then return d(-11501)end
end,run=function(b,c,j,g)a.pay('hero',{c.id,'folk'},200,'gift')g.rel,g.last,g.helpDay=math.min(100,g.rel+12),a.st.day,a.st.day
P.remember(g,'help')a.Self.deed('generous');a.Self.mark('loyal')
return _.name(g)..d(-11502)end})T.register('pay_school','people',{'2pl','2pl'},{mins=30,test=function(b,c,j,g)if not jo(b,g)or g.town~=c.id then return d(-11499)end
if g.age>17 or g.kin then return d(-11504)end
if g.edu then return d(-11505)end
if b.cash<4000 then return d(-11506)end
end,run=function(b,c,j,g)
a.pay('hero',{c.id,'gov'},4000,'gift')g.edu,g.rel,g.last=1,L(100,g.rel+20),a.st.day
P.remember(g,'study')a.Self.deed('generous');a.Rep.add('intel',5,true);a.Rep.add('church',3)return _.name(g)..d(-11507)
end})function P.atPlot(c,bn)local k=0
for C,g in ipairs(a.st.hero.pp)do
if g.town==c.id and g.work==bn and not g.kin then
local y=P.feel(g)if y.rs>=30 and y.rs>y.gr then k=k-25 elseif y.gr>=30 or y.tr>=50 then k=k+15 end
end
end
return k
end
local function be(...)a.Press.note('life',...)end
local function Er(b)return a.Self.class(b)<=2 end
function P.week()local q,b=a.st,a.st.hero
for C,g in ipairs(b.pp)do
local A=P.last(g)if A and not A.u and q.day-A.d>=28 then
if A.k=='refuse'then
if g.rel>=50 then A.u='peace';g.rel=math.min(100,g.rel+5)elseif not A.cold then A.cold=true;g.rel=math.max(0,g.rel-8)end
elseif aH[A.k]and aH[A.k][3].gr and not b.job and not b.hasRec and not b.mayor and not b.jail and not b.army and g.work>0
and g.rel>=10 and G.isOpen(q.towns[g.town],g.work)then
b.hasRec,A.u=true,'ref'g.rel=math.min(100,g.rel+6)be({'2pq',
'2pq'},0,_.full(g),q.y0+A.d//336,G.pair(q.towns[g.town]))end
end
end
if q.day%28>=7 then return end
for C,g in ipairs(b.pp)do
local y=g.rs
for C,A in ipairs(g.mem or{})do
if not A.u and q.day-A.d>=56 and y then
local c=q.towns[g.town]if y.gr>=35 and y.gr>y.rs and g.age>=18 then
if not b.job and not b.hasRec and not b.mayor and not b.jail and not b.army and g.work>0 and G.isOpen(c,g.work)then
A.u='ref';b.hasRec=true
be({'2pr','2pr'},0,_.full(g),g.f and'а'or'',aT(A.k),G.at(c,g.work).name)
elseif Er(b)and A.w>=60 and c.folk>=50 then
A.u=true
local k=L(2000,(c.folk or 0)//50)if k>0 then a.pay({c.id,'folk'},'hero',k,'gift');be({'2ps','2ps'},0,_.full(g),a.money(k))end
elseif b.ill and g.town==b.town and g.work>0 and a.Rep.at(c,g.work)=='med'and a.Hero.medicate(b,5)then
A.u=true
be({'2pt','2pt'},0,_.full(g))end
elseif y.rs>=40 and y.rs>y.gr and A.w>=60 and(A.k=='betray'or A.k=='wronged'or A.k=='threat'or A.k=='refuse')then
A.u=true
a.Self.fame(g.town,-4)local t=a.Rep.at(c,g.work)if t then a.Rep.add(t,-6,true)end
be({'2pu','2pu'},0,_.full(g),G.pair(c))end
end
end
end
end
a.on('week',P.week)local rC={'hospital','clinic','school','university','offices','paper','court'}a.on('year',function()local q,b=a.st,a.st.hero
if not b or b.dead then return end
for C,g in ipairs(b.pp)do
local O=g.mem
if O then
for j=#O,1,-1 do
local A=O[j]
if A.w<90 then A.w=A.w-5 end
if A.w<60 and q.day-A.d>3*336 or A.w<=0 then table.remove(O,j)end
end
end
local y=g.rs
if y then y.fe=N(0,y.fe-3);y.rs=N(0,y.rs-2)end
local c=q.towns[g.town]if g.edu==1 and g.age>=21 and c then
for C,z in ipairs(rC)do
local bn
for j=1,#c.plots do local f=G.isOpen(c,j)and G.at(c,j);if f and f.id==z then bn=j;break end end
if bn then
g.edu,g.work=2,bn
be({'2pv','2pv'},0,_.full(g),G.at(c,bn).name,G.pair(c))break
end
end
end
end
end)local Cl=_.chance
function _.chance(c,j,aX,oc)local g=Cl(c,j,aX,oc)local t=g and a.Rep.at(c,g.work)if t then g.rel=V(g.rel+a.Rep.get(t)//10,0,100)end
return g
end
function P.meet(c,bg)local R={}for j=1,#c.plots do
local f=G.isOpen(c,j)and G.at(c,j)
if f and f.cap>0 then R[#R+1]=j end
end
if#R==0 then return end
local g
for G3=1,6 do
g=_.chance(c,R[a.rnd(#R)],100,true)if g then break end
end
if g and bg then g.age=bg;if bg<18 then g.work=0 end end
return g
end
local AJ={{'tr',{'1UT','1UT'}},{'rp',{'1my','1my'}},{'gr',{'2pw','2pw'}},{'fe',{'2px','2px'}},{'rs',{'2py','2py'}}}
local function El(k)return k>=70 and d(-11517)or k>=40 and d(-11518)or k>=15 and d(-11519)or d(-3964)end
s.personMore[#s.personMore+1]=function(e,g)if g.rs then
for C,v in ipairs(AJ)do
local k=g.rs[v[1]]or 0
if k>=15 then e[#e+1]={'r',a.T(v[2]),El(k)}end
end
end
if g.mem and#g.mem>0 then
e[#e+1]={'s',d(-11520)}for C,A in ipairs(g.mem)do e[#e+1]={'t',(a.st.y0+A.d//336)..' · '..a.T(aT(A.k))..(A.u and d(-11521)or'')}end
end
local A=P.last(g)if A then
if A.family then e[#e+1]={'s',d(-11522)}end
if A.k=='refuse'then
e[#e+1]={'s',A.u=='peace'and d(-11523)or d(-11524)}
elseif A.u=='ref'then e[#e+1]={'s',d(-11525)}end
end
if g.town==a.st.hero.town then
e[#e+1]=s.action('help_friend',nil,g,nil,d(-11526))if g.age<=17 and not g.kin and not g.edu then e[#e+1]=s.action('pay_school',nil,g,nil,d(-11527))end
end
end
function P.id(g)local q=a.st
if not g.uid then q.personId=(q.personId or 0)+1;g.uid=q.personId end
return g.uid
end
function P.protected(g)local b=a.st.hero
if g.uid and b.inc then
for C,i in ipairs(b.inc.wait)do if i.uid==g.uid then return true end end
end
if g.uid and(g.uid==b.pupil or g.uid==b.mentor or g.grad and not g.grad.result)then return true end
for C,A in ipairs(g.mem or{})do if A.w>=80 then return true end end
for C,D in ipairs(b.prom or{})do if a.Secret.find(D.w)==g then return true end end
for C,D in ipairs(b.sec or{})do if not D.pub and a.Secret.find(D.w)==g then return true end end
for C,km in pairs(b.job and b.job.team or{})do if km==g.uid then return true end end
return b.arc and b.arc.uid and b.arc.uid==g.uid
end
end
do
local a=Sim
local s,d,T,aP,U=a.U,a.L,a.A,a.Hero,a.Check
local P={}a.Mind=P
function P.change(b,n,e)local i,H=b.stress or 0,b.burnout or 0
b.stress,b.burnout=a.clamp(i+n,0,100),a.clamp(H+(e or 0),0,100)if i<80 and b.stress>=80 or H<60 and b.burnout>=60 then b.strain=true end
if b.stress<80 and b.burnout<60 then b.strain=nil end
end
function P.night(c0)local q,b=a.st,a.st.hero
if not b or b.dead or b.mindDay==q.day then return end
b.mindDay=q.day
local fC=b.workDay==q.day-1
local mY=q.wk and q.wk.tempo or 2
local v=fC and(mY==3 and 7 or mY==1 and-2 or 1)or-8
if b.ill then v=v+3 end
if b.food<25 then v=v+3 end
if c0=='street'then v=v+4 end
if b.jail then v=v+6 end
if v>1 then v=math.max(1,v-a.clamp(U.q(13),-2,2))end
local Du=(b.stress or 0)>=65
P.change(b,v,not fC and-5 or Du and 3 or-1)if b.burnout>=60 then b.energy=math.max(0,b.energy-8)end
if b.stress>=80 then aP.fx({mood=-2})end
end
a.on('night',P.night)T.register('quiet','leisure',{'2q8','2q8'},{mins=120,once=true,run=function(b)P.change(b,-16,-5);aP.fx({mood=5,energy=10})return d(-11529)
end})local R={{{'0cH','0cH'},'surv',2,9,9},{{'2qA','2qA'},'shoot',9,6,3},{{'2qB','2qB'},'mind',0,6,4},{{'2qC','2qC'},'fight',0,7,2},{{'1uY','1uY'},'speech',4,10,5},{{'2qD','2qD'},'probe',6,10,9},{{'2qE','2qE'},'probe',8,8,3},{{'2qF','2qF'},'trade',10,7,6},
{{'2qG','2qG'},'surv',3,9,2},{{'2qH','2qH'},'speech',1,8,4},{{'2qI','2qI'},'drive',0,10,9}}P.list=R
local function al(u)return a.px(u[3])end
local function aF(b,c,j,k)local u=R[k]if not u then return d(-11539)end
if k==11 and(b.town==(b.startTown or b.born)or b.visited and b.visited[b.town])then
return d(-11540)end
if k==1 and a.W.around(c,'w')==0 then return d(-11541)end
if k==2 and a.W.around(c,'f')==0 then return d(-11542)end
if k==7 and a.year()<1888 then return d(-11543)end
if k==9 and not(b.home and b.home.town==c.id)then return d(-11544)end
if b.cash<al(u)then return d(-11545)end
end
T.register('hobby','leisure',{'2qQ','2qQ'},{mins=60,tire=5,once=true,test=aF,run=function(b,c,j,k)local u=R[k]if al(u)>0 then a.pay('hero',{c.id,'biz'},al(u),'hobby')end
b.hobbies=b.hobbies or{}local b7=(b.hobbies[k]or 0)+1
b.hobbies[k]=b7
if k==11 then
b.visited=b.visited or{};b.visited[c.id]=true
a.Archive.keep(6)local g=a.Memory.meet(c,20+a.rnd(35))if g then g.rel=math.max(20,g.rel)end
end
P.change(b,-u[4],-1)aP.fx({mood=4})
local kL=U.learn(u[2],2)local dH=a.T(u[1])..' · '..a.T(U.SK[U.SKBY[u[2]]][2])..' +'..kL
if b7%5==0 then
local l,aX,a3=U.roll({s={u[5],6},sk=u[2],d=5},'hobby'..k)if l>=0 then
if k==1 or k==2 or k==9 then
b.stock=b.stock+3;dH=dH..d(-11547)
elseif k==4 then aP.fx({health=3});dH=dH..d(-11548)elseif k==3 or k==8 then
local g=a.Memory.meet(c,18+a.rnd(40))if g then g.rel=25;dH=dH..' · '..a.People.name(g)end
else
a.Self.fame(c.id,2);a.Rep.add(k==7 and'press'or'intel',2,true)
dH=dH..d(-11549)end
end
dH=dH..'\n'..U.say(l,aX,a3)end
return dH
end})function P.rows(e,b)e[#e+1]={'bar',d(-301),b.stress or 0,b.stress or 0}e[#e+1]={'bar',d(-302),b.burnout or 0,b.burnout or 0}
end
s.screens.leisure=function()local b=a.st.hero
local e={{'h',d(-11550)}}P.rows(e,b)e[#e+1]={'s',d(-11551)}
e[#e+1]=s.action('quiet')for j,u in ipairs(R)do
e[#e+1]={'b',a.T(u[1])..(b.favorite==j and' *'or''),function()s.go('pastime',j)end,a.T(U.SK[U.SKBY[u[2]]][2])..' · '..(b.hobbies and b.hobbies[j]or 0)}end
return e
end
s.screens.pastime=function(k)k=R[k]and k or 1
local b,u=a.st.hero,R[k]local e={{'h',a.T(u[1])},{'r',d(-11552),a.money(al(u))},{'r',d(-301),'-'..u[4]},{'r',a.T(U.SK[U.SKBY[u[2]]][2]),tostring(U.sk(u[2]))},{'t',d(-11553)},
s.action('hobby',nil,k),{'b',b.favorite==k and d(-11554)or d(-11555),function()b.favorite=k;a.save()end},{'b',d(-11556),s.link('schedule')}}return e
end
s.dealsMore[#s.dealsMore+1]={{'2nn','2nn'},'leisure'}
end
do
local a=Sim
local s,d,T,E,w=a.U,a.L,a.A,a.Hero,a.Town
local _={}a.Plan=_
local yd={{{'1FZ','1FZ'},{'2qb','2qb'}},{{'2qc','2qc'},{'2qd','2qd'}},
{{'2n2','2n2'},{'2qe','2qe'}},{{'0FC','0FC'},{'2qf','2qf'}},
{{'079','079'},{'2qg','2qg'}},{{'07A','07A'},{'2qh','2qh'}},{{'2qi','2qi'},{'2qj','2qj'}},
{{'2qk','2qk'},{'2ql','2ql'}},{{'2nn','2nn'},{'2qm','2qm'}},}function _.get()
local b=a.st.hero
b.plan=b.plan or{mode=1,days={},floor=0,health=40,target=0,family=true}return b.plan
end
local function bO(g)return g.mode==8 and(g.days[a.weekday()]or 1)or g.mode
end
function _.market(c)local R=w.find(c,'food')local c5=R[1]local g=a.st.hero.plan
if not g or bO(g)~=3 then return c5 end
for C,j in ipairs(R)do
if T.costOf(T.by.buy_food,c,j)<T.costOf(T.by.buy_food,c,c5)then c5=j end
end
return c5
end
local function s1(b,aG)if b.energy<15 or a.st.min+aG>a.DAY then return false end
b.energy,a.st.min=b.energy-6,a.st.min+aG
return true
end
function _.evening(b,c)if not b.plan or b.jail or b.army or a.st.way or a.Scene.waiting()>0 then return end
local g,Y=b.plan,a.st.day
if g.done==Y then return end
local A=bO(g)if A==1 then return end
local ac
if A==2 then
if b.job and b.job.town==c.id and s1(b,60)then
local f=w.at(c,b.job.plot)a.Body.gain(a.Body.jobCraft(f),45)if Y%4==0 then b.skill=math.min(100,b.skill+1)end
ac=true
else ac=T.run(T.by.read)end
elseif A==3 then
if a.weekday()==6 then
local K=(b.cash-math.max(500,g.floor))//2
if K>0 then ac=T.run(T.by.put,nil,K)end
end
elseif A==4 then
local y,e9=a.st.fam
for C,f in ipairs(y and y.kids or{})do
if not f.away and(not e9 or f.bond<e9.bond)then e9=f end
end
if e9 and b.home and b.home.town==b.town and s1(b,75)then
e9.bond=math.min(100,e9.bond+3)E.fx({mood=4});ac=true
else
for C,p in ipairs(b.pp)do
if(p.kin or p.mate)and T.run(T.by.talk,nil,p)then ac=true;break end
end
end
elseif A==5 then
ac=T.run(T.by.walk)or T.run(T.by.stroll)if ac and b.food>=40 and b.home and b.home.town==b.town then E.fx({health=1})end
elseif A==6 then
ac=b.course and T.run(T.by['study'..b.course.lv])or T.run(T.by.read)
elseif A==7 then
local y=a.st.biz and a.st.biz.f
for j=1,#c.plots do
local ul=y and y[c.id*1000+j]if ul and w.isOpen(c,j)and w.ownerOf(c.plots[j])==2 and(ul.inspected or-1)<=Y and s1(b,90)then
ul.inspected=Y+7;ac=true;break
end
end
end
if A==9 then
local u=a.Mind.list[b.favorite]if u and b.cash-a.px(u[3])>=g.floor then ac=T.run(T.by.hobby,nil,b.favorite)end
if not ac then ac=T.run(T.by.quiet)end
elseif ac and(A==4 or A==5)then a.Mind.change(b,-6,-1)end
if ac then g.done,g.count=Y,(g.count or 0)+1 end
end
function _.stop(b)
local g=_.get()if b.defaulted then b.defaulted=nil;return d(-11569)end
if b.strain then b.strain=nil;return d(-11570)end
if b.unpaidLiving then b.unpaidLiving=nil;return d(-11571)end
if g.health>0 and b.health<g.health then return d(-11572)end
if b.cash<g.floor then return d(-11573)end
if g.food and b.stock<=2 then return d(-11574)end
if g.target>0 and b.cash+b.bank>=g.target and not g.met then
g.met=true
return d(-11575)end
if g.family then
for C,p in ipairs(b.pp)do
if(p.kin or p.mate)and p.sick and not p.told then
p.told=true
return a.People.name(p)..d(-11576)elseif not p.sick then p.told=nil end
end
end
if(g.job or g.mode==2 or bO(g)==2)and(g.search or-1)<=a.st.day then
local c=E.town()for C,x in ipairs(E.vacancies(c))do
if(not b.job or x.tier>b.job.tier)and not E.unfit(x.tier,c,x.plot)and not b.tried[E.vacancyKey(c,x)]then
g.search=a.st.day+7
return d(-11577)end
end
end
if a.Story.check()then return d(-11578)end
end
local function zk(k)local g=_.get()g.target,g.met=k,nil
end
function _.target()s.sum(d(-11389),d(-11579),100000000,d(-11455),zk)
end
local function ah(j)return a.T(yd[j][1])end
local function qq(f,R)local g=_.get()for j,k in ipairs(R)do if k==g[f]then g[f]=R[j%#R+1];break end end
end
local function oO(f,aT)local g=_.get()return{'b',aT,function()g[f]=not g[f]end,g[f]and d(-11580)or d(-4269)}
end
s.screens.stops=function()local g=_.get()local e={{'h',d(-11581)},{'s',d(-11582)},
{'b',d(-11583),function()qq('health',{40,50,65,80,0})end,tostring(g.health)},{'b',d(-11584),function()qq('floor',{0,100,500,1000,2500,5000})end,a.money(g.floor)},oO('food',d(-11585)),oO('job',d(-11586)),
oO('auto',d(-11587)),oO('quiet',d(-11588)),{'s',d(-11589)},
oO('family',d(-11590)),{'b',d(-11591),_.target,a.money(g.target)}}if g.target>0 then e[#e+1]={'b',d(-11592),function()zk(0)end}end
e[#e+1]={'b',d(-1021),function()a.save();s.back()end}
return e
end
local b_={{'2r9','2r9'},{'2rA','2rA'},{'2rB','2rB'},{'2rC','2rC'},{'2rD','2rD'},{'2rE','2rE'},{'11L','11L'}}s.screens.schedule=function()local g=_.get()local e={{'h',d(-11556)}}
for j=1,8,2 do
local t={'g'}for B=j,j+1 do
t[#t+1]={ah(B),function()g.mode=B;s.page=1 end,g.mode==B}end
e[#e+1]=t
end
e[#e+1]={'g',{ah(9),function()g.mode=9 end,g.mode==9},{d(-11599),s.link('leisure')}}e[#e+1]={'note',a.T(yd[g.mode][2])}
if g.mode==8 then
for j=1,7 do
e[#e+1]={'b',a.T(b_[j]),function()local x=g.days[j]or 1;g.days[j]=x==7 and 9 or x==9 and 1 or x+1 end,ah(g.days[j]or 1)}end
end
e[#e+1]={'b',d(-1021),function()a.save();s.back()end}return e
end
function _.rows(e)e[#e+1]={'g',{d(-11600)..' · '..ah(_.get().mode),s.link('schedule')},
{d(-11601),s.link('stops')}}end
end

end}
