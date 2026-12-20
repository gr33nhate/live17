return{function()
do
local a=Sim
local d,s,aO=a.L,a.U,a.Hero
local ce={}a.Living=ce
local pU={{{'2p1','2p1'},35,{'2p2','2p2'}},{{'2p3','2p3'},20,{'2p4','2p4'}},{{'2p5','2p5'},30,{'2p6','2p6'}},
{{'2p7','2p7'},42,{'2p8','2p8'}},{{'2p9','2p9'},24,{'2pA','2pA'}},{{'2pB','2pB'},48,{'2pC','2pC'}},{{'2pD','2pD'},25,{'2pE','2pE'}},
{{'2pF','2pF'},65,{'2pG','2pG'}}}local function sq(c,j)if j==6 then
for C,f in ipairs(a.st.fam and a.st.fam.kids or{})do
if not f.away and a.st.day-f.b>=6*336 and a.st.day-f.b<18*336 then return true end
end
return false
end
return j~=3 and j~=8 or c.home and c.home.town==c.town
end
local function cN(j,k)return a.px(pU[j][2]*(k==2 and 3 or k))end
function ce.quote()local c,K=a.st.hero,0
if c.living and not(c.jail or c.army or a.st.way)then
for j in ipairs(pU)do if sq(c,j)then K=K+cN(j,c.living[j]or 0)end end
end
return K
end
function ce.fare(k)local c=a.st.hero
if a.Press.active('motors',c.town)then k=k*9//10 end
return k-((c.passEnd or 0)>a.st.day and k*(c.discount or 0)//10 or 0)end
function ce.week()local c,v=a.st.hero,a.st.day
if not c or c.dead or c.jail or c.army or a.st.way or not c.living or c.billed==v then return end
c.billed,c.skipped,c.spent,c.unpaidLiving=v,0,0,nil
for j in ipairs(pU)do
local k=c.living[j]or 0
if k>0 and sq(c,j)then
local K=cN(j,k)if c.cash-K<(c.plan and c.plan.floor or 0)then
c.skipped=c.skipped+1;c.unpaidLiving=true
else
a.pay('hero',{c.town,'biz'},K,'living')
c.spent=c.spent+K
if j==1 then c.stock=c.stock+2*k;aO.fx({mood=2*k})elseif j==2 then c.dress=math.min(100,(c.dress or 0)+12*k)elseif j==3 then aO.fx({clean=15*k});a.Mind.change(c,-4*k)elseif j==4 then aO.fx({health=2*k})elseif j==5 then aO.fx({mood=5*k});a.Mind.change(c,-9*k)
elseif j==6 then
for C,f in ipairs(a.st.fam.kids)do
if not f.away and v-f.b>=6*336 and v-f.b<18*336 then
f.lessons=(f.lessons or 0)+k
if f.lessons>=4 then f.lessons=f.lessons-4;f.lv=math.min(60,(f.lv or 5)+1)end
end
end
elseif j==7 then c.discount,c.passEnd=k,v+7
else aO.fx({energy=10*k});a.Mind.change(c,-4*k,-5*k)end
end
end
end
end
a.on('week',ce.week)s.screens.living=function()local c=a.st.hero
local e={{'h',d(-5096)},{'r',d(-11473),a.money(ce.quote())},{'s',d(-11474)}}
if c.billed then e[#e+1]={'s',a.F(d(-11475),a.money(c.spent),c.skipped)}end
for j,t in ipairs(pU)do
local k=c.living and c.living[j]or 0
local aR=k==0 and d(-11476)or(k==1 and'+'or'++')..' '..a.money(cN(j,k))
e[#e+1]={'b',a.T(t[1])..' · '..aR,function()c.living=c.living or{};c.living[j]=(k+1)%3
end,a.T(t[3]),k==0 and not sq(c,j)and(j==6 and d(-11477)or d(-11478))or nil}
end
e[#e+1]={'b',d(-11479),function()c.living=nil;c.unpaidLiving=nil;a.save()end}e[#e+1]={'b',d(-1021),function()a.save();s.back()end}return e
end
s.dealsMore[#s.dealsMore+1]={{'1Fe','1Fe'},'living'}
end
do
local a=Sim
local s,d,_,T,G=a.U,a.L,a.People,a.A,a.Town
local V,L,N=a.clamp,math.min,math.max
local R={}a.Memory=R
local aG={assisted={{'2pO','2pO'},38,{gr=4,tr=3}},studyGroup={{'2pP','2pP'},40,{tr=6,rp=6}},
guide={{'2pQ','2pQ'},65,{tr=8,rp=5}},partners={{'2pR','2pR'},80,{tr=15,rp=10}},help={{'2pS','2pS'},60,{gr=20,tr=5}},loan={{'2pT','2pT'},50,{gr=10}},paid={{'2pU','2pU'},40,{tr=15}},refuse={{'2pV','2pV'},50,{rs=15,tr=-5}},
doctor={{'14E','14E'},70,{gr=15,rp=5}},saved={{'2pW','2pW'},95,{gr=40,rp=20,tr=10}},betray={{'2oW','2oW'},90,{rs=40,tr=-30}},threat={{'2pX','2pX'},70,{fe=30,rs=15}},study={{'2pY','2pY'},90,{gr=35,rp=10,tr=10}},taught={{'2pZ','2pZ'},80,{gr=20,rp=20}},
witness={{'2pa','2pa'},90,{rp=-20,fe=10}},wronged={{'2pb','2pb'},70,{rs=25}},stood={{'2pc','2pc'},75,{gr=20,rp=15,tr=10}},rescue={{'2pd','2pd'},70,{gr=20,rp=10}},
kept={{'2pe','2pe'},60,{tr=15,gr=5}},broke={{'2pf','2pf'},70,{tr=-25,rs=20}},}R.KIND=aG
local function aR(f)return aG[f]and aG[f][1]or{'?','?'}end
function R.last(g)return g.mem and g.mem[#g.mem]end
a.on('load',function(q)for C,g in ipairs(q.hero.pp)do
local ay=g.memory
if ay then
local A=R.last(g)if not g.mem and ay.kind and ay.day then
local t=aG[ay.kind]A={k=ay.kind,d=ay.day,w=t and t[2]or 50}g.mem={A}end
if A and A.k==ay.kind and A.d==ay.day then
if ay.used then A.u=A.k=='refuse'and'peace'or'ref'end
A.cold,A.family=ay.cold,ay.family
end
g.memory=nil
end
end
end)function R.feel(g)if not g.rs then g.rs={tr=(g.rel or 10)//2,rp=20,fe=0,gr=0,rs=0}end
return g.rs
end
function R.remember(g,M,r)local t=aG[M]g.mem=g.mem or{}local A={k=M,d=a.st.day,w=r or(t and t[2])or 50}
if#g.mem>=5 then
local dL=1
for j,h in ipairs(g.mem)do if h.w<g.mem[dL].w then dL=j end end
table.remove(g.mem,dL)end
g.mem[#g.mem+1]=A
local x=R.feel(g)for f,k in pairs(t and t[3]or{})do x[f]=V((x[f]or 0)+k,0,100)end
return A
end
local function jd(c,g)for C,p in ipairs(c.pp)do if g==p then return true end end
end
T.register('help_friend','people',{'2pg','2pg'},{mins=30,test=function(c,b,j,g)if not jd(c,g)or g.town~=b.id then return d(-11499)end
if(g.helpDay or-336)+336>a.st.day then return d(-11500)end
if c.cash<200 then return d(-11501)end
end,run=function(c,b,j,g)a.pay('hero',{b.id,'folk'},200,'gift')g.rel,g.last,g.helpDay=math.min(100,g.rel+12),a.st.day,a.st.day
R.remember(g,'help')a.Self.deed('generous');a.Self.mark('loyal')
return _.name(g)..d(-11502)end})T.register('pay_school','people',{'2pl','2pl'},{mins=30,test=function(c,b,j,g)if not jd(c,g)or g.town~=b.id then return d(-11499)end
if g.age>17 or g.kin then return d(-11504)end
if g.edu then return d(-11505)end
if c.cash<4000 then return d(-11506)end
end,run=function(c,b,j,g)
a.pay('hero',{b.id,'gov'},4000,'gift')g.edu,g.rel,g.last=1,L(100,g.rel+20),a.st.day
R.remember(g,'study')a.Self.deed('generous');a.Rep.add('intel',5,true);a.Rep.add('church',3)return _.name(g)..d(-11507)
end})function R.atPlot(b,bj)local k=0
for C,g in ipairs(a.st.hero.pp)do
if g.town==b.id and g.work==bj and not g.kin then
local x=R.feel(g)if x.rs>=30 and x.rs>x.gr then k=k-25 elseif x.gr>=30 or x.tr>=50 then k=k+15 end
end
end
return k
end
local function bc(...)a.Press.note('life',...)end
local function DT(c)return a.Self.class(c)<=2 end
function R.week()local q,c=a.st,a.st.hero
for C,g in ipairs(c.pp)do
local A=R.last(g)if A and not A.u and q.day-A.d>=28 then
if A.k=='refuse'then
if g.rel>=50 then A.u='peace';g.rel=math.min(100,g.rel+5)elseif not A.cold then A.cold=true;g.rel=math.max(0,g.rel-8)end
elseif aG[A.k]and aG[A.k][3].gr and not c.job and not c.hasRec and not c.mayor and not c.jail and not c.army and g.work>0
and g.rel>=10 and G.isOpen(q.towns[g.town],g.work)then
c.hasRec,A.u=true,'ref'g.rel=math.min(100,g.rel+6)bc({'2pq',
'2pq'},0,_.full(g),q.y0+A.d//336,G.pair(q.towns[g.town]))end
end
end
if q.day%28>=7 then return end
for C,g in ipairs(c.pp)do
local x=g.rs
for C,A in ipairs(g.mem or{})do
if not A.u and q.day-A.d>=56 and x then
local b=q.towns[g.town]if x.gr>=35 and x.gr>x.rs and g.age>=18 then
if not c.job and not c.hasRec and not c.mayor and not c.jail and not c.army and g.work>0 and G.isOpen(b,g.work)then
A.u='ref';c.hasRec=true
bc({'2pr','2pr'},0,_.full(g),g.f and'а'or'',aR(A.k),G.at(b,g.work).name)
elseif DT(c)and A.w>=60 and b.folk>=50 then
A.u=true
local k=L(2000,(b.folk or 0)//50)if k>0 then a.pay({b.id,'folk'},'hero',k,'gift');bc({'2ps','2ps'},0,_.full(g),a.money(k))end
elseif c.ill and g.town==c.town and g.work>0 and a.Rep.at(b,g.work)=='med'and a.Hero.medicate(c,5)then
A.u=true
bc({'2pt','2pt'},0,_.full(g))end
elseif x.rs>=40 and x.rs>x.gr and A.w>=60 and(A.k=='betray'or A.k=='wronged'or A.k=='threat'or A.k=='refuse')then
A.u=true
a.Self.fame(g.town,-4)local u=a.Rep.at(b,g.work)if u then a.Rep.add(u,-6,true)end
bc({'2pu','2pu'},0,_.full(g),G.pair(b))end
end
end
end
end
a.on('week',R.week)local rh={'hospital','clinic','school','university','offices','paper','court'}a.on('year',function()local q,c=a.st,a.st.hero
if not c or c.dead then return end
for C,g in ipairs(c.pp)do
local O=g.mem
if O then
for j=#O,1,-1 do
local A=O[j]
if A.w<90 then A.w=A.w-5 end
if A.w<60 and q.day-A.d>3*336 or A.w<=0 then table.remove(O,j)end
end
end
local x=g.rs
if x then x.fe=N(0,x.fe-3);x.rs=N(0,x.rs-2)end
local b=q.towns[g.town]if g.edu==1 and g.age>=21 and b then
for C,z in ipairs(rh)do
local bj
for j=1,#b.plots do local f=G.isOpen(b,j)and G.at(b,j);if f and f.id==z then bj=j;break end end
if bj then
g.edu,g.work=2,bj
bc({'2pv','2pv'},0,_.full(g),G.at(b,bj).name,G.pair(b))break
end
end
end
end
end)local BR=_.chance
function _.chance(b,j,aV,nY)local g=BR(b,j,aV,nY)local u=g and a.Rep.at(b,g.work)if u then g.rel=V(g.rel+a.Rep.get(u)//10,0,100)end
return g
end
function R.meet(b,be)local Q={}for j=1,#b.plots do
local f=G.isOpen(b,j)and G.at(b,j)
if f and f.cap>0 then Q[#Q+1]=j end
end
if#Q==0 then return end
local g
for Gp=1,6 do
g=_.chance(b,Q[a.rnd(#Q)],100,true)if g then break end
end
if g and be then g.age=be;if be<18 then g.work=0 end end
return g
end
local Ag={{'tr',{'1UT','1UT'}},{'rp',{'1my','1my'}},{'gr',{'2pw','2pw'}},{'fe',{'2px','2px'}},{'rs',{'2py','2py'}}}
local function DN(k)return k>=70 and d(-11517)or k>=40 and d(-11518)or k>=15 and d(-11519)or d(-3964)end
s.personMore[#s.personMore+1]=function(e,g)if g.rs then
for C,v in ipairs(Ag)do
local k=g.rs[v[1]]or 0
if k>=15 then e[#e+1]={'r',a.T(v[2]),DN(k)}end
end
end
if g.mem and#g.mem>0 then
e[#e+1]={'s',d(-11520)}for C,A in ipairs(g.mem)do e[#e+1]={'t',(a.st.y0+A.d//336)..' · '..a.T(aR(A.k))..(A.u and d(-11521)or'')}end
end
local A=R.last(g)if A then
if A.family then e[#e+1]={'s',d(-11522)}end
if A.k=='refuse'then
e[#e+1]={'s',A.u=='peace'and d(-11523)or d(-11524)}
elseif A.u=='ref'then e[#e+1]={'s',d(-11525)}end
end
if g.town==a.st.hero.town then
e[#e+1]=s.action('help_friend',nil,g,nil,d(-11526))if g.age<=17 and not g.kin and not g.edu then e[#e+1]=s.action('pay_school',nil,g,nil,d(-11527))end
end
end
function R.id(g)local q=a.st
if not g.uid then q.personId=(q.personId or 0)+1;g.uid=q.personId end
return g.uid
end
function R.protected(g)local c=a.st.hero
if g.uid and c.inc then
for C,i in ipairs(c.inc.wait)do if i.uid==g.uid then return true end end
end
if g.uid and(g.uid==c.pupil or g.uid==c.mentor or g.grad and not g.grad.result)then return true end
for C,A in ipairs(g.mem or{})do if A.w>=80 then return true end end
for C,D in ipairs(c.prom or{})do if a.Secret.find(D.w)==g then return true end end
for C,D in ipairs(c.sec or{})do if not D.pub and a.Secret.find(D.w)==g then return true end end
for C,j5 in pairs(c.job and c.job.team or{})do if j5==g.uid then return true end end
return c.arc and c.arc.uid and c.arc.uid==g.uid
end
end
do
local a=Sim
local s,d,T,aO,U=a.U,a.L,a.A,a.Hero,a.Check
local R={}a.Mind=R
function R.change(c,n,e)local i,H=c.stress or 0,c.burnout or 0
c.stress,c.burnout=a.clamp(i+n,0,100),a.clamp(H+(e or 0),0,100)if i<80 and c.stress>=80 or H<60 and c.burnout>=60 then c.strain=true end
if c.stress<80 and c.burnout<60 then c.strain=nil end
end
function R.night(cZ)local q,c=a.st,a.st.hero
if not c or c.dead or c.mindDay==q.day then return end
c.mindDay=q.day
local fw=c.workDay==q.day-1
local mK=q.wk and q.wk.tempo or 2
local v=fw and(mK==3 and 7 or mK==1 and-2 or 1)or-8
if c.ill then v=v+3 end
if c.food<25 then v=v+3 end
if cZ=='street'then v=v+4 end
if c.jail then v=v+6 end
if v>1 then v=math.max(1,v-a.clamp(U.q(13),-2,2))end
local CY=(c.stress or 0)>=65
R.change(c,v,not fw and-5 or CY and 3 or-1)if c.burnout>=60 then c.energy=math.max(0,c.energy-8)end
if c.stress>=80 then aO.fx({mood=-2})end
end
a.on('night',R.night)T.register('quiet','leisure',{'2q8','2q8'},{mins=120,once=true,run=function(c)R.change(c,-16,-5);aO.fx({mood=5,energy=10})return d(-11529)
end})local Q={{{'0cH','0cH'},'surv',2,9,9},{{'2qA','2qA'},'shoot',9,6,3},{{'2qB','2qB'},'mind',0,6,4},{{'2qC','2qC'},'fight',0,7,2},{{'1uY','1uY'},'speech',4,10,5},{{'2qD','2qD'},'probe',6,10,9},{{'2qE','2qE'},'probe',8,8,3},{{'2qF','2qF'},'trade',10,7,6},
{{'2qG','2qG'},'surv',3,9,2},{{'2qH','2qH'},'speech',1,8,4},{{'2qI','2qI'},'drive',0,10,9}}R.list=Q
local function al(t)return a.px(t[3])end
local function aE(c,b,j,k)local t=Q[k]if not t then return d(-11539)end
if k==11 and(c.town==(c.startTown or c.born)or c.visited and c.visited[c.town])then
return d(-11540)end
if k==1 and a.W.around(b,'w')==0 then return d(-11541)end
if k==2 and a.W.around(b,'f')==0 then return d(-11542)end
if k==7 and a.year()<1888 then return d(-11543)end
if k==9 and not(c.home and c.home.town==b.id)then return d(-11544)end
if c.cash<al(t)then return d(-11545)end
end
T.register('hobby','leisure',{'2qQ','2qQ'},{mins=60,tire=5,once=true,test=aE,run=function(c,b,j,k)local t=Q[k]if al(t)>0 then a.pay('hero',{b.id,'biz'},al(t),'hobby')end
c.hobbies=c.hobbies or{}local b5=(c.hobbies[k]or 0)+1
c.hobbies[k]=b5
if k==11 then
c.visited=c.visited or{};c.visited[b.id]=true
a.Archive.keep(6)local g=a.Memory.meet(b,20+a.rnd(35))if g then g.rel=math.max(20,g.rel)end
end
R.change(c,-t[4],-1)aO.fx({mood=4})
local kw=U.learn(t[2],2)local dC=a.T(t[1])..' · '..a.T(U.SK[U.SKBY[t[2]]][2])..' +'..kw
if b5%5==0 then
local l,aV,a1=U.roll({s={t[5],6},sk=t[2],d=5},'hobby'..k)if l>=0 then
if k==1 or k==2 or k==9 then
c.stock=c.stock+3;dC=dC..d(-11547)
elseif k==4 then aO.fx({health=3});dC=dC..d(-11548)elseif k==3 or k==8 then
local g=a.Memory.meet(b,18+a.rnd(40))if g then g.rel=25;dC=dC..' · '..a.People.name(g)end
else
a.Self.fame(b.id,2);a.Rep.add(k==7 and'press'or'intel',2,true)
dC=dC..d(-11549)end
end
dC=dC..'\n'..U.say(l,aV,a1)end
return dC
end})function R.rows(e,c)e[#e+1]={'bar',d(-301),c.stress or 0,c.stress or 0}e[#e+1]={'bar',d(-302),c.burnout or 0,c.burnout or 0}
end
s.screens.leisure=function()local c=a.st.hero
local e={{'h',d(-11550)}}R.rows(e,c)e[#e+1]={'s',d(-11551)}
e[#e+1]=s.action('quiet')for j,t in ipairs(Q)do
e[#e+1]={'b',a.T(t[1])..(c.favorite==j and' *'or''),function()s.go('pastime',j)end,a.T(U.SK[U.SKBY[t[2]]][2])..' · '..(c.hobbies and c.hobbies[j]or 0)}end
return e
end
s.screens.pastime=function(k)k=Q[k]and k or 1
local c,t=a.st.hero,Q[k]local e={{'h',a.T(t[1])},{'r',d(-11552),a.money(al(t))},{'r',d(-301),'-'..t[4]},{'r',a.T(U.SK[U.SKBY[t[2]]][2]),tostring(U.sk(t[2]))},{'t',d(-11553)},
s.action('hobby',nil,k),{'b',c.favorite==k and d(-11554)or d(-11555),function()c.favorite=k;a.save()end},{'b',d(-11556),s.link('schedule')}}return e
end
s.dealsMore[#s.dealsMore+1]={{'2nn','2nn'},'leisure'}
end
do
local a=Sim
local s,d,T,E,w=a.U,a.L,a.A,a.Hero,a.Town
local _={}a.Plan=_
local xP={{{'1FZ','1FZ'},{'2qb','2qb'}},{{'2qc','2qc'},{'2qd','2qd'}},
{{'2n2','2n2'},{'2qe','2qe'}},{{'0FC','0FC'},{'2qf','2qf'}},
{{'079','079'},{'2qg','2qg'}},{{'07A','07A'},{'2qh','2qh'}},{{'2qi','2qi'},{'2qj','2qj'}},
{{'2qk','2qk'},{'2ql','2ql'}},{{'2nn','2nn'},{'2qm','2qm'}},}function _.get()
local c=a.st.hero
c.plan=c.plan or{mode=1,days={},floor=0,health=40,target=0,family=true}return c.plan
end
local function bN(g)return g.mode==8 and(g.days[a.weekday()]or 1)or g.mode
end
function _.market(b)local Q=w.find(b,'food')local c1=Q[1]local g=a.st.hero.plan
if not g or bN(g)~=3 then return c1 end
for C,j in ipairs(Q)do
if T.costOf(T.by.buy_food,b,j)<T.costOf(T.by.buy_food,b,c1)then c1=j end
end
return c1
end
local function sG(c,aF)if c.energy<15 or a.st.min+aF>a.DAY then return false end
c.energy,a.st.min=c.energy-6,a.st.min+aF
return true
end
function _.evening(c,b)if not c.plan or c.jail or c.army or a.st.way or a.Scene.waiting()>0 then return end
local g,Y=c.plan,a.st.day
if g.done==Y then return end
local A=bN(g)if A==1 then return end
local ad
if A==2 then
if c.job and c.job.town==b.id and sG(c,60)then
local f=w.at(b,c.job.plot)a.Body.gain(a.Body.jobCraft(f),45)if Y%4==0 then c.skill=math.min(100,c.skill+1)end
ad=true
else ad=T.run(T.by.read)end
elseif A==3 then
if a.weekday()==6 then
local K=(c.cash-math.max(500,g.floor))//2
if K>0 then ad=T.run(T.by.put,nil,K)end
end
elseif A==4 then
local x,e6=a.st.fam
for C,f in ipairs(x and x.kids or{})do
if not f.away and(not e6 or f.bond<e6.bond)then e6=f end
end
if e6 and c.home and c.home.town==c.town and sG(c,75)then
e6.bond=math.min(100,e6.bond+3)E.fx({mood=4});ad=true
else
for C,p in ipairs(c.pp)do
if(p.kin or p.mate)and T.run(T.by.talk,nil,p)then ad=true;break end
end
end
elseif A==5 then
ad=T.run(T.by.walk)or T.run(T.by.stroll)if ad and c.food>=40 and c.home and c.home.town==c.town then E.fx({health=1})end
elseif A==6 then
ad=c.course and T.run(T.by['study'..c.course.lv])or T.run(T.by.read)
elseif A==7 then
local x=a.st.biz and a.st.biz.f
for j=1,#b.plots do
local t_=x and x[b.id*1000+j]if t_ and w.isOpen(b,j)and w.ownerOf(b.plots[j])==2 and(t_.inspected or-1)<=Y and sG(c,90)then
t_.inspected=Y+7;ad=true;break
end
end
end
if A==9 then
local t=a.Mind.list[c.favorite]if t and c.cash-a.px(t[3])>=g.floor then ad=T.run(T.by.hobby,nil,c.favorite)end
if not ad then ad=T.run(T.by.quiet)end
elseif ad and(A==4 or A==5)then a.Mind.change(c,-6,-1)end
if ad then g.done,g.count=Y,(g.count or 0)+1 end
end
function _.stop(c)
local g=_.get()if c.defaulted then c.defaulted=nil;return d(-11569)end
if c.strain then c.strain=nil;return d(-11570)end
if c.unpaidLiving then c.unpaidLiving=nil;return d(-11571)end
if g.health>0 and c.health<g.health then return d(-11572)end
if c.cash<g.floor then return d(-11573)end
if g.food and c.stock<=2 then return d(-11574)end
if g.target>0 and c.cash+c.bank>=g.target and not g.met then
g.met=true
return d(-11575)end
if g.family then
for C,p in ipairs(c.pp)do
if(p.kin or p.mate)and p.sick and not p.told then
p.told=true
return a.People.name(p)..d(-11576)elseif not p.sick then p.told=nil end
end
end
if(g.job or g.mode==2 or bN(g)==2)and(g.search or-1)<=a.st.day then
local b=E.town()for C,y in ipairs(E.vacancies(b))do
if(not c.job or y.tier>c.job.tier)and not E.unfit(y.tier,b,y.plot)and not c.tried[E.vacancyKey(b,y)]then
g.search=a.st.day+7
return d(-11577)end
end
end
if a.Story.check()then return d(-11578)end
end
local function yW(k)local g=_.get()g.target,g.met=k,nil
end
function _.target()s.sum(d(-11389),d(-11579),100000000,d(-11455),yW)
end
local function ai(j)return a.T(xP[j][1])end
local function qb(f,Q)local g=_.get()for j,k in ipairs(Q)do if k==g[f]then g[f]=Q[j%#Q+1];break end end
end
local function oy(f,aR)local g=_.get()return{'b',aR,function()g[f]=not g[f]end,g[f]and d(-11580)or d(-4269)}
end
s.screens.stops=function()local g=_.get()local e={{'h',d(-11581)},{'s',d(-11582)},
{'b',d(-11583),function()qb('health',{40,50,65,80,0})end,tostring(g.health)},{'b',d(-11584),function()qb('floor',{0,100,500,1000,2500,5000})end,a.money(g.floor)},oy('food',d(-11585)),oy('job',d(-11586)),
oy('auto',d(-11587)),oy('quiet',d(-11588)),{'s',d(-11589)},
oy('family',d(-11590)),{'b',d(-11591),_.target,a.money(g.target)}}if g.target>0 then e[#e+1]={'b',d(-11592),function()yW(0)end}end
e[#e+1]={'b',d(-1021),function()a.save();s.back()end}
return e
end
local b1={{'2r9','2r9'},{'2rA','2rA'},{'2rB','2rB'},{'2rC','2rC'},{'2rD','2rD'},{'2rE','2rE'},{'11L','11L'}}s.screens.schedule=function()local g=_.get()local e={{'h',d(-11556)}}
for j=1,8,2 do
local u={'g'}for B=j,j+1 do
u[#u+1]={ai(B),function()g.mode=B;s.page=1 end,g.mode==B}end
e[#e+1]=u
end
e[#e+1]={'g',{ai(9),function()g.mode=9 end,g.mode==9},{d(-11599),s.link('leisure')}}e[#e+1]={'note',a.T(xP[g.mode][2])}
if g.mode==8 then
for j=1,7 do
e[#e+1]={'b',a.T(b1[j]),function()local y=g.days[j]or 1;g.days[j]=y==7 and 9 or y==9 and 1 or y+1 end,ai(g.days[j]or 1)}end
end
e[#e+1]={'b',d(-1021),function()a.save();s.back()end}return e
end
function _.rows(e)e[#e+1]={'g',{d(-11600)..' · '..ai(_.get().mode),s.link('schedule')},
{d(-11601),s.link('stops')}}end
end

end}
