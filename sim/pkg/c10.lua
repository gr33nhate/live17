return{function()
do
local a=Sim
local s,d,G,T,U,_=a.U,a.L,a.Town,a.A,a.Check,a.People
local a6={}a.Career=a6
local sj={clinic=1,hospital=1,pharmacy=1,police=2,court=2,school=3,college=3,university=3,library=3,plant=4,workshop=4,factory=4,mine=4,sawmill=4,fire=4,paper=5,station=6,depot=6,port=6,bank=7,offices=7,
townhall=8,post=8,market=9,shop=9,store=9,tavern=10,restaurant=10,cafe=10,inn=10,farm=11,fishery=11}local n2=a.data(1687,12,12,nil)
local function eS(B)if not B then return end
local c=a.st.towns[B.town]local f=c and G.at(c,B.plot)if f then return sj[f.id]or 12 end
end
a6.field=eS
function a6.spec(b,B)local x=b.trades and eS(B or b.job)local l=x and b.trades[x]return l and n2:get(x)[l.pick]
end
function a6.bonus(b,eV)local u=a6.spec(b)return u and u[2]==eV and 8 or 0
end
function a6.member(b,j)local B=b.job
local z=B and B.team and B.team[j]if z then
for C,g in ipairs(b.pp)do
if g.uid==z and g.work==B.plot and g.town==B.town then return g end
end
end
end
function a6.support(b)
local t0=(b.burnout or 0)>=60 and-10 or 0
for j=1,3 do
local g=a6.member(b,j)if g then
local x=g.rs
t0=t0+a.clamp((g.rel+(x and x.tr-x.rs or 0)-20)//12,-6,6)*(j==1 and 2 or 1)end
end
return t0+a.School.support(b)end
function a6.shift(b,c,Y)Y=Y or a.st.day
local B=b.job
local x=eS(B)if not x or B.town~=c.id or B.trained==Y then return end
B.trained=Y
if not b.firstShift then b.firstShift=Y;a.Archive.keep(1)end
b.trades=b.trades or{}local l=b.trades[x]or{days=0}b.trades[x]=l;l.days=l.days+1
local u=n2:get(x)[l.pick]
if u and l.days%6==0 then U.learn(u[2],2,'teacher')end
if b.town~=c.id then return end
B.team=B.team or{}if B.intro and B.intro>a.st.day then return end
local fe={}for j=1,3 do local g=a6.member(b,j);if g then fe[g]=true end end
for j=1,3 do
if not a6.member(b,j)then
local bz
for C,g in ipairs(b.pp)do
if g.work==B.plot and g.town==c.id and g.age>=16 and not fe[g]and not g.kin and not g.mate then bz=g;break end
end
if not bz and#b.pp<_.MAX()then bz=_.chance(c,B.plot,100)end
if bz and bz.work==B.plot then
B.team[j]=a.Memory.id(bz)
if j==3 then local w1=a.Memory.feel(bz);w1.rs=math.min(100,w1.rs+15)end
end
B.intro=a.st.day+2
return
end
end
B.intro=a.st.day+28
end
local function bK(b,c,j,k)local B=b.job
local x=eS(B)if not x or c.id~=B.town or not n2:get(x)[k]then return d(-11142)end
local l=b.trades and b.trades[x]if not l or l.days<12 then return d(-11143)end
if l.pick==k then return d(-11144)end
if l.next and l.next>a.st.day then return a.F(d(-11145),l.next-a.st.day)end
end
T.register('specialize','career',{'2kA','2kA'},{mins=120,tire=8,test=bK,run=function(b,c,j,k)local x=eS(b.job)local l=b.trades[x]l.pick,l.next=k,a.st.day+84
return a.T(n2:get(x)[k][1])..d(-11147)
end})local Fq={{'2kC','2kC'},{'2kD','2kD'},{'2kE','2kE'}}local ky={{'2kF','2kF'},{'2kG','2kG'},{'2kH','2kH'},{'2kI','2kI'}}
T.register('teamwork','career',{'1Ez','1Ez'},{mins=60,tire=8,test=function(b,c,j,k)if not k or not a6.member(b,math.min(3,k))or b.job.town~=c.id then return d(-11155)end
if(b.teamNext or 0)>a.st.day then return d(-11156)end
end,run=function(b,c,j,k)local g=a6.member(b,math.min(3,k))b.teamNext=a.st.day+7
local A=a.Memory
if k==4 then
A.remember(g,'betray');g.rel=math.max(0,g.rel-20)a.Secret.add('betray',c.id,g);a.Self.mark('faithless')a.Mind.change(b,-8);b.hasRec=true
return d(-11157)
end
if k==2 then
A.remember(g,'stood');g.rel=math.min(100,g.rel+10);a.Self.mark('loyal');a.Mind.change(b,4)return d(-11158)end
local l,aX,a3=U.roll({s={5,10},sk=k==1 and'teach'or'talk',p=g,dom='work',d=A.feel(g).rs//3},'team'..k)
if l>=0 then
g.rel=math.min(100,g.rel+8);local pU=A.feel(g);pU.tr=math.min(100,pU.tr+8)if k==1 then local u=a6.spec(b);U.learn(u and u[2]or'lead',4,'teacher')else pU.rs=math.max(0,pU.rs-25)end
else a.Mind.change(b,4)end
return(l<0 and d(-11159)or k==1 and d(-11160)or d(-11161))..'\n'..U.say(l,aX,a3)
end})s.screens.career=function()local b=a.st.hero
local e={{'h',d(-5052)}}local x=eS(b.job)if not x then return e end
local l=b.trades and b.trades[x]e[#e+1]={'r',d(-11162),tostring(l and l.days or 0)}
e[#e+1]={'t',d(-11163)}
for j,u in ipairs(n2:get(x))do
e[#e+1]=s.action('specialize',nil,j,a.T(u[1]),a.T(U.SK[U.SKBY[u[2]]][2]))end
return e
end
s.screens.team=function()local b=a.st.hero
local e={{'h',d(-5053)},{'s',d(-11164)}}
e[#e+1]={'b',d(-11165),s.link('schoolmates')}for j,k0 in ipairs(Fq)do
local g=a6.member(b,j)e[#e+1]={'r',a.T(k0),g and _.name(g)or d(-11166)}if g then
e[#e+1]={'bar',d(-11167),g.rel,g.rel}
e[#e+1]=s.action('teamwork',nil,j,a.T(ky[j]))if j==3 then e[#e+1]=s.action('teamwork',nil,4,a.T(ky[4]))end
end
end
return e
end
end
do
local a=Sim
local s,d,G,U,am=a.U,a.L,a.Town,a.Check,a.Scene
local O={}a.Chains=O
O.list=a.data(1699,15,15,nil)local function bz(kk)if kk then for C,g in ipairs(a.st.hero.pp)do if g.uid==kk then return g end end end
end
local function rr(b)
local B=b.job
if B and B.town==b.town and G.isOpen(a.Hero.town(),B.plot)then return B.plot end
end
local function Gv(f,b)local c=a.Hero.town()local fv=a.st.fam and a.st.fam.kids or{}if f=='mill'then
local j=rr(b)local z=j and G.at(c,j).id
if z=='plant'or z=='workshop'or z=='factory'then return true,nil,j end
elseif f=='family'or f=='kids'then
local b7=0
for C,e9 in ipairs(fv)do if not e9.away and a.Family.age(e9)>=5 then b7=b7+1 end end
return f=='kids'and b7>=2 or f=='family'and b7>0 and b.job~=nil
elseif f=='bank'then return b.bank>0
elseif f=='estate'then return a.st.fam and a.st.fam.gen>1
elseif f=='charge'then return rr(b)and(a.Self.is('record')or#(b.sec or{})>0 or a.Rep.get('workers')<0)elseif f=='graft'then return a.Self.is('mayor')or U.sk('law')>=10 or a.Self.trail('honest')>=2
elseif f=='lost'then return true
elseif f=='firm'then
for j,g in ipairs(c.plots)do if G.ownerOf(g)==2 and G.isOpen(c,j)and G.at(c,j).jobs>0 then return true,nil,j end end
elseif f=='fever'then return b.ill or U.sk('med')>0 or a.st.day>=336
elseif f=='vet'then return a.Self.is('veteran')elseif f=='pupil'then return rr(b)and(b.skill>=20 or b.job.tier>=2)elseif f=='vote'then return a.Self.is('mayor')or(b.fame and b.fame[b.town]or 0)>=12 or U.sk('speech')>=10
elseif f=='name'then return a.Self.is('notorious')or a.Rep.get('police')<0 or a.Self.trail('crook')>=2
elseif f=='enemy'then
for C,g in ipairs(b.pp)do if g.town==b.town and g.rs and g.rs.rs>=25 then return true,g end end
end
end
local function Af(i)local c=a.st.towns[i.town]
if i.uid and not bz(i.uid)then return false end
if i.plot then
if not G.isOpen(c,i.plot)or G.at(c,i.plot).id~=i.kind then return false end
if i.firm then return G.ownerOf(c.plots[i.plot])==2 end
return rr(a.st.hero)==i.plot and i.town==a.st.hero.town
end
return true
end
local function hs(b,i,k)b.chapters=b.chapters or{}b.chapters[i.id]={day=a.st.day,result=k,town=i.town}b.arc=nil
b.nextArc=a.st.day+336+a.hash(a.st.seed,a.st.day,i.id)%337
end
function O.tick()local b,v=a.st.hero,a.st.day
if not b or b.dead or b.jail or b.army or a.st.way or am.waiting()>0 then return end
local i=b.arc
if not i then
if v<(b.nextArc or(b.day0 or 0)+84)then return end
local eJ=a.hash(a.st.seed,v,311)%O.list.n
for bY=1,O.list.n do
local j=(eJ+bY-1)%O.list.n+1
if not(b.chapters and b.chapters[j])then
local u=O.list:get(j)local l8,g,bn=Gv(u[1],b)
if l8 then
i={id=j,stage=1,score=0,due=v,town=b.town,uid=g and a.Memory.id(g),plot=bn,kind=bn and G.at(a.Hero.town(),bn).id,firm=u[1]=='firm'}b.arc=i
break
end
end
end
if not i then b.nextArc=v+84;return end
end
if v<i.due then return end
if v>i.due+84 or not Af(i)then hs(b,i,4);return end
if i.town==b.town then am.push('chapter',{id=i.id,stage=i.stage,score=i.score,uid=i.uid,route=i.route})end
end
a.on('week',O.tick)local function nS(i,ih)local u=O.list:get(i.id)local q4=ih==2
return{s={q4 and 5 or u[4],q4 and 11 or 7},sk=q4 and'talk'or u[2],g=u[3],p=bz(i.uid),
dom=q4 and'social'or'work',d=5+i.stage*3-i.score*4+(i.route==ih and-3 or 0)}end
local function sM(i,u,k)local b,c=a.st.hero,a.st.towns[i.town]local f,ls=u[1],({1,0,-1})[k]a.Rep.add(u[3],ls*8,true);a.Self.fame(c.id,ls*5)a.Mind.change(b,-ls*10)
if i.plot then
local g=c.plots[i.plot]c.plots[i.plot]=G.setCond(g,a.clamp(G.condOf(g)+ls*2,1,10));G.touch(c)end
if f=='kids'or f=='family'then
for C,e9 in ipairs(a.st.fam.kids)do
if not e9.away then
e9.bond=a.clamp(e9.bond+ls*10,0,100)if k==1 and f=='kids'then e9.lv=math.min(60,(e9.lv or 5)+3)end
end
end
elseif f=='enemy'then
local g=bz(i.uid)if g then
a.Memory.remember(g,k==1 and'kept'or k==2 and'refuse'or'wronged')g.rel=a.clamp(g.rel+ls*20,0,100)if k==1 then a.Memory.feel(g).rs=0 end
end
elseif f=='pupil'and k==1 then
local g=a.Memory.meet(c,18)if g then a.Memory.remember(g,'taught');g.rel=60 end
U.cnt('taught')elseif f=='fever'and k==3 then a.Hero.fx({health=-math.min(6,math.max(0,b.health-1))})elseif f=='charge'then a.Rep.add('workers',ls*6,true)elseif f=='graft'and k==1 then a.pay({c.id,'biz'},{c.id,'gov'},math.min(500,math.max(0,c.biz)),'town')
elseif k==1 and(f=='bank'or f=='estate'or f=='firm')then
local fp=f=='estate'and'folk'or'biz'local K=math.max(0,math.min(c[fp],a.px(350)))a.pay({c.id,fp},'hero',K,'bonus')return' +'..a.money(K)end
return''end
function O.answer(bc,ih)local b=a.st.hero
local i=b.arc
if not i or bc.id~=i.id or bc.stage~=i.stage then return d(-11318)end
if ih==3 or not Af(i)then hs(b,i,4);return d(-11319)end
local u=O.list:get(i.id)
local o=nS(bc,ih)local l,aX,a3=U.roll(o,'chapter'..i.id..'_'..i.stage..'_'..ih)U.learn(o.sk,2)i.score=i.score+(l>=0 and 1 or-1)i.route=ih
if l<=0 then a.Mind.change(b,l==0 and 3 or 6)end
local dI=U.say(l,aX,a3)if i.stage<3 then
i.stage,i.due=i.stage+1,a.st.day+(ih==1 and 14 or 21)
return dI..'\n'..a.F(d(-11320),i.due-a.st.day)end
local k=i.score>=3 and 1 or i.score>=1 and 2 or 3
local be=a.T(u[11+k])..sM(i,u,k)hs(b,i,k)a.Press.note('life',{'{1}. {2}','{1}. {2}'},0,u[5],u[11+k])
return be..'\n'..dI
end
local function fy(ih)return{function(i)local u=O.list:get(i.id)local aU=ih==1 and a.T(u[5+i.stage*2])or d(-11321)return aU..' · '..U.word((U.odds(nS(i,ih))))end,function(i)return O.answer(i,ih)end}
end
am.def('chapter',{t=function(i)return a.T(O.list:get(i.id)[5])..' · '..i.stage..'/3'end,who=function(i)return bz(i.uid)end,x=function(i)local at=a.T(O.list:get(i.id)[4+i.stage*2])if i.stage>1 then at=at..' '..(i.score>0 and d(-11322)or i.score<0 and d(-11323)or d(-11324))end
return at
end,o={fy(1),fy(2),{{'2mz','2mz'},function(i)return O.answer(i,3)end}}})s.screens.chapters=function()local b=a.st.hero
local e={{'h',d(-11068)}}local i=b.arc
if i then
e[#e+1]={'r',a.T(O.list:get(i.id)[5]),i.stage..'/3'}
e[#e+1]={'t',a.F(d(-11326),G.name(a.st.towns[i.town]),math.max(0,i.due-a.st.day))}else e[#e+1]={'s',d(-11327)}end
for j=1,O.list.n do
local qD=b.chapters and b.chapters[j]if qD then
local u=O.list:get(j)e[#e+1]={'r',a.T(u[5]),tostring(a.st.y0+qD.day//336)}e[#e+1]={'s',qD.result==4 and d(-11328)or a.T(u[11+qD.result])}end
end
return e
end
s.dealsMore[#s.dealsMore+1]={{'2iy','2iy'},'chapters'}end
do
local a=Sim
local s,d,aP,G,T=a.U,a.L,a.Hero,a.Town,a.A
local ak={}a.Dashboard=ak
local function c9(aU,Fz,cw)return{aU,function()s.go(Fz,cw)end}end
function ak.rows(e,b,c)local q,ab,hE=a.st,b.home,a.st.story
local bo=ab and ab.town==c.id
local a2=bo and ab.own and G.condOf(c.plots[ab.plot])local g=a.Plan.get()if hE and not hE.off and not hE.ended and a.Story.def()then
local iy,bP=a.Story.aimText(),a.T(a.Story.def().t)if hE.id=='rebuild'and hE.ch==1 and not hE.pend then
local k=ab and ab.own and ab.town==hE.home and G.condOf(q.towns[hE.home].plots[ab.plot])or 0
bP=d(-11329)iy=a.F(d(-11330),hE.localSh or 0,k)end
if hE.id=='rebuild'and hE.ch==1 and not hE.pend then
e[#e+1]={'b',bP,s.link('fate'),iy}else
e[#e+1]={'b',iy and iy~=''and iy or bP,function()s.go(hE.pend and'story'or'fate')end}end
elseif g.target>0 then
e[#e+1]={'b',d(-11331),s.link('budget'),a.money(b.cash+b.bank)..' / '..a.money(g.target)}
else
e[#e+1]={'b',d(-11332),s.link('legacy'),d(-11333)}end
local fQ={b.job and d(-919)or d(-5103),function()a.Work.resetTab();s.go('work')end}local na=c9(bo and d(-11334)or d(-11335),'home')
local c5,he=fQ,na
if b.ill or b.inj or b.health<40 then c5=c9(d(-4367),'clinic')elseif a.Law.case(a.W.natOf(c))then c5=c9(d(-11336),'law')elseif b.cash<20 and(not b.job or T.can(T.by.shift))then c5=c9(d(-11337),'gigs')
elseif not bo then c5,he=na,fQ
elseif b.job and not T.can(T.by.shift)then c5={d(-11338),s.action('shift')[3]}elseif b.stock<3 then c5=c9(d(-11339),'cat','food')elseif b.clean<20 then c5=c9(d(-11340),'cat','rest')end
if a2 and a2>0 and a2<10 then he=c9(d(-11341),'repair',{t=c.id,i=ab.plot})end
e[#e+1]={'g',c5,he}e[#e+1]={'g',c9(d(-11342),'overview'),c9(d(-11343),'shortcuts')}for C,z in ipairs(b.favs or{})do e[#e+1]=s.action(z)end
e[#e+1]={'bar',d(-457),b.health}e[#e+1]={'bar',d(-11344),b.energy}e[#e+1]={'bar',d(-11345),b.food}e[#e+1]={'bar',d(-11346),b.mood}e[#e+1]={'bar',d(-6474),b.clean}e[#e+1]={'t',a.F(d(-11347),b.stock//2,b.stock,a.money(b.bank))}
e[#e+1]={'g',c9(d(-5059),'week_plan'),c9(d(-6548),'budget')}local FY=bo and not T.can(T.by.sleep_home)and{d(-11348),s.action('sleep_home')[3]}or c9(d(-11349),'home')local kT=c9(d(-11339),'cat','food')
if c5[1]==kT[1]then kT=c9(d(-457),'body')end
e[#e+1]={'g',kT,FY}local Dz=c5==na or he==na
local o0=c5==fQ or he==fQ
e[#e+1]={'g',Dz and c9(d(-3639),'legacy')or c9(d(-11334),'home'),
o0 and c9(d(-845),'compare')or c9(d(-919),'work')}end
local zu={{'2nM','2nM'},{'2nN','2nN'},{'00q','00q'},{'2nO','2nO'},{'2nP','2nP'},{'2nQ','2nQ'}}
local function ya(c)local b=a.st.hero
local cn=a.Civic.scales(c)local l={id=c.id,jobs=0,pay=0,same=0,kin=0,care=cn.care,safe=cn.safe,hospital=G.has(c,'heal2')}local B=b.job
local hh=B and a.Body.jobCraft(G.at(a.st.towns[B.town],B.plot))for C,y in ipairs(aP.vacancies(c))do
if not aP.unfit(y.tier,c,y.plot)then
l.jobs=l.jobs+1
if hh and hh==a.Body.jobCraft(G.at(c,y.plot))then l.same=l.same+1 end
l.pay=math.max(l.pay,a.Work.weekPay(b,{town=c.id,plot=y.plot,tier=y.tier}))end
end
l.pay=a.Funds.net(c,l.pay)local C,gj=G.rooms(c,b.home)
l.rent=gj
for C,g in ipairs(b.pp)do if(g.kin or g.mate)and g.town==c.id then l.kin=l.kin+1 end end
l.score={l.pay,-(l.rent or 100000000),(l.hospital and 20 or 0)+l.care,l.kin,hh and l.same or l.jobs,l.safe}return l
end
function ak.compare(hD)if ctx.budget and ctx.budget.extend then pcall(ctx.budget.extend,ctx.budget,20000)end
local ca={}for C,c in ipairs(a.st.towns)do ca[#ca+1]=ya(c)end
table.sort(ca,function(i,e)if i.score[hD]==e.score[hD]then return i.id<e.id end
return i.score[hD]>e.score[hD]end)return ca
end
s.screens.compare=function(hD)hD=zu[hD]and hD or 1
local e={{'h',d(-845)}}for j=1,6,2 do
local bB={'g'}for B=j,j+1 do
bB[#bB+1]={B==5 and not a.st.hero.job and d(-11355)or a.T(zu[B]),function()s.stack[#s.stack][2]=B;s.page=1 end,hD==B}end
e[#e+1]=bB
end
e[#e+1]={'s',d(-11356)}for C,l in ipairs(ak.compare(hD))do
local bP=G.name(a.st.towns[l.id])if hD==4 then bP=bP..' · '..l.kin elseif hD==5 then bP=bP..' · '..l.score[5]elseif hD==6 then bP=bP..' · '..l.safe..'/10'end
local ti=l.jobs..' · '..(l.jobs>0 and a.money(l.pay)or'—')..' · '..(l.rent and a.money(l.rent)or'—')..' · '..l.care..'/10'..(l.hospital and' +'or'')e[#e+1]={'b',bP,function()s.go('city_card',l.id)end,ti}end
return e
end
s.screens.city_card=function(z)
local c=a.st.towns[z]or aP.town()local l,b=ya(c),a.st.hero
local aG=a.W.reach(b.town)[c.id]local e={{'h',G.name(c)},{'r',d(-11357),tostring(l.jobs)},{'r',d(-11358),b.job and tostring(l.same)or'—'},
{'r',d(-11359),a.money(l.pay)},{'r',d(-11360),l.rent and a.money(l.rent)or'—'},{'r',d(-11361),l.care..'/10'..(l.hospital and d(-11362)or'')},{'r',d(-11354),l.safe..'/10'},{'r',d(-11352),tostring(l.kin)},
{'b',d(-960),function()s.go('local_history',c.id)end},{'b',d(-11363),function()s.mapAt(c)end}}if c.id==b.town then e[#e+1]={'b',d(-919),function()a.Work.resetTab();s.go('work')end}elseif aG then e[#e+1]={'b',d(-11364),function()s.go('trip',c.id)end,a.span(aG)}end
return e
end
s.dealsMore[#s.dealsMore+1]={{'0DD','0DD'},'compare'}end
do
local a=Sim
local s,d,T,aP,G,ap=a.U,a.L,a.A,a.Hero,a.Town,a.money
local ag={}a.Funds=ag
local cZ={{'2nb','2nb'},{'2nc','2nc'},{'2nd','2nd'},{'077','077'},{'2ne','2ne'},{'2nf','2nf'},{'2ng','2ng'},
{'2nh','2nh'},{'2ni','2ni'},{'2nj','2nj'},{'2nk','2nk'},{'1DN','1DN'},{'2nl','2nl'},{'2nm','2nm'},{'2nn','2nn'},{'2no','2no'}
}local lx={living=15,hobby=16,biz=13,wages=13,loan=14,interest=14,debt=14,buy_food=4,meal=4,dine=4,snack=4,coffee=4,rent=5,keep=5,fuel=5,house=5,repair=5,doctor=6,ward=6,medicine=6,exam=6,cast=6,cure=6,calldoc=6,medical=6,go=7,trip=7,fare=7,ride=7,tax=8,state=8,estate=8,study=9,enrol=9,project=10,build=10,land=10}
function ag.record(q,fp,n_,K,aL)local lr,sw=fp=='hero'or fp=='bank',n_=='hero'or n_=='bank'local b=q.hero
if not b or lr==sw or not b.accounts then return end
if a.Bio and aL~='estate'then a.Bio.record(b,lr,K)end
local j=q.day%28+1
local aJ=b.accounts[j]
if not aJ or aJ[1]~=q.day then aJ={q.day};b.accounts[j]=aJ end
local f=lr and(lx[aL]or 11)or aL=='gig'and 12 or(aL=='wages'or aL=='bonus'or aL=='salary')and 1
or(aL=='profit'or aL=='biz'or aL=='dividend')and 2 or 3
aJ[f+1]=(aJ[f+1]or 0)+(lr and-K or K)
end
local function mN(q)local b=q.hero
if not b.accounts then b.accounts,b.booksFrom={},q.day end
q.level=q.level or 2
end
a.on('begin',function()mN(a.st)end)a.on('load',mN)function ag.total()local q,ca,fx=a.st,{},0
for C,l in pairs(q.hero.accounts or{})do
if l[1]>q.day-28 and l[1]<=q.day then
for j=1,#cZ do
local y=l[j+1]or 0
ca[j],fx=(ca[j]or 0)+y,fx+y
end
end
end
return fx,ca
end
function ag.signed(k)return(k>0 and'+'or'')..ap(k)end
function ag.net(c,fj)local DZ,F3=aP.tax(c,fj)return fj-DZ-F3
end
function ag.forecast(dK)dK=dK or 1
local b,q,aN=a.st.hero,a.st,aP.town()local B,ab=b.job,b.home
local gj,ct,kT,fj,ng=0,0,0,0,0
if ab then
local c=q.towns[ab.town]local f=G.at(c,ab.plot)if f then
if ab.rent then gj=G.rentAt(c,ab.plot)end
if ab.flat then gj=gj+T.flatFee(c,ab.plot,ab.flat)end
if c==aN then ct=a.winter()and 70 or 40 end
ct=ct+a.Life.fuel(b)end
end
local uq=a.Plan.market(aN)local gN,lA=b.stock,b.food
local aA,cj=0,B and B.due or 0
local iN=B and{town=B.town,plot=B.plot,tier=B.tier,plus=B.plus,wn=B.wn or 0}
for v=0,dK*7-1 do
if B and v>0 and(q.day+v)%7==0 then iN.wn=0 end
if B and B.town==aN.id and not b.ill and(q.day+v)%7<6 and(v>0 or not T.can(T.by.shift))then
cj=cj+a.Work.shiftPay(b,iN)iN.wn=iN.wn+1
ng=ng+1
lA=math.max(0,lA-10)
end
if B and(q.day+v)%7==5 then
aA=aA+ag.net(q.towns[B.town],cj)fj,cj=fj+cj,0
end
if gN<3 and uq then kT=kT+T.costOf(T.by.buy_food,aN,uq);gN=gN+14 end
for C=1,2 do if lA<=75 and gN>0 then lA=math.min(100,lA+35);gN=gN-1 end end
lA=math.max(0,lA-40)end
if not B and b.mayor and q.civ and q.civ.of then
local o=q.towns[q.civ.of.c]fj=math.min(dK*a.Civic.salary(o),math.max(0,o.gov))aA=fj
end
local xX=dK*a.Living.quote()gj,ct=gj*dK,ct*dK
return{living=xX,pay=aA,shifts=ng,rent=gj+ct,food=kT,net=aA-gj-ct-kT-xX,
short=not uq and gN<3,tax=fj-aA}end
s.screens.budget=function()local q,b=a.st,a.st.hero
local k=math.min(28,q.day-(b.booksFrom or q.day)+1)local fx,ca=ag.total()local e={{'h',d(-11379)},{'r',d(-11380),ap(b.cash)},
{'r',d(-11381),ap(b.bank)},{'r',d(-11382),ap((b.debt or 0)+a.Money.owed())},{'t',a.F(d(-11383),k,ag.signed(fx))}}local gf=ag.forecast(4)local hg=a.Money.service(4)e[#e+1]={'r',d(-11384),ag.signed(gf.net-hg)}
e[#e+1]={'b',d(-11385),s.link('bank'),ap(hg)}e[#e+1]={'s',d(-11386)}
e[#e+1]={'b',d(-5097),s.link('living'),ap(a.Living.quote())}for j,ah in ipairs(cZ)do
if ca[j]and ca[j]~=0 then e[#e+1]={'r',a.T(ah),ag.signed(ca[j])}end
end
e[#e+1]={'s',d(-11387)}local g=a.Plan.get()if g.target>0 then
local bi=math.max(0,g.target-b.cash-b.bank)e[#e+1]={'r',d(-11388),ap(bi)}if bi>0 and fx>0 and k>=7 then
local b0=math.ceil(bi/fx*k)e[#e+1]={'s',a.F(d(-11389),b0)}end
end
e[#e+1]={'g',{d(-11390),a.Plan.target},{d(-5059),s.link('week_plan')}}
e[#e+1]={'g',{d(-39),s.link('bank')},{d(-11391),s.link('estates')}}return e
end
s.dealsMore[#s.dealsMore+1]={{'2np','2np'},'budget'}end
do
local a=Sim
local s,d,ag=a.U,a.L,a.Family
local O={}a.Household=O
local us={{{'2o0','2o0'},2,-3,2,{'2o1','2o1'}},{{'2o2','2o2'},5,6,0,{'2o3','2o3'}},
{{'2o4','2o4'},3,2,1,{'2o5','2o5'}},{{'2o6','2o6'},4,-5,3,{'2o7','2o7'}},{{'2o8','2o8'},1,-6,0,{'2o9','2o9'}}}
function O.style(f)return f.style and a.T(us[f.style][1])or d(-11402)end
function O.grow(f)local u=us[f.style]if not u or f.away or ag.age(f)>=18 or(f.review or 0)>a.st.day then return end
f.review=a.st.day+336
f.bond=a.clamp(f.bond+u[3],0,100)
f.lv=math.min(60,(f.lv or 5)+u[4])if ag.age(f)>=4 then ag.lift(f,u[2])end
a.Mind.change(a.st.hero,f.style==2 and 6 or f.style==5 and-6 or 0)end
a.on('week',function()local q=a.st
if q.fam and not q.hero.dead then for C,f in ipairs(q.fam.kids)do O.grow(f)end end
end)s.screens.parenting=function(j)
local f=a.st.fam and a.st.fam.kids[j]local e={{'h',d(-3657)}}if not f or f.away or ag.age(f)>=18 then return e end
e[#e+1]={'r',ag.kidName(f),O.style(f)}e[#e+1]={'s',d(-11403)}
if f.review then e[#e+1]={'r',d(-11404),tostring(math.max(0,(f.review-a.st.day+6)//7))}end
for k,u in ipairs(us)do
e[#e+1]={'b',a.T(u[1]),function()if f.style~=k then f.style,f.review=k,a.st.day+336 end
a.save();s.back()end,a.T(u[5])}
end
e[#e+1]={'b',d(-11405),function()f.style,f.review=nil,nil;a.save();s.back()end}return e
end
local function oY(r,j,p)if not r then return 0 end
if j=='sp'and(not p or not p.uid or p.uid~=r.partner)then return 0 end
return r[j]or 0
end
function O.share(j)local r,p=a.st.hero.testament,ag.mate()local fd=0
if r then for C,z in ipairs(ag.heirs())do fd=fd+oY(r,z,p)end end
if fd==0 then return 1,1 end
return oY(r,j,p),fd
end
function O.split(b,aN,k,v)if k==v then return end
local function ju(y)return y-(y//v*k+(y%v)*k//v)end
a.pay('hero',{aN,'folk'},ju(b.cash),'estate')a.pay('bank',{aN,'folk'},ju(b.bank),'estate')end
s.screens.testament=function()local b,p=a.st.hero,ag.mate()local R=ag.heirs()local e={{'h',d(-3640)},{'t',d(-11406)}}if R[1]=='far'then e[#e+1]={'s',d(-11407)};return e end
e[#e+1]={'s',d(-11408)}for C,z in ipairs(R)do
local aU=z=='sp'and a.People.name(p)or ag.kidName(a.st.fam.kids[z])..' · '..ag.age(a.st.fam.kids[z])local r=oY(b.testament,z,p)
local k,v=O.share(z)e[#e+1]={'b',aU,function()if b.dead then return end
b.testament=b.testament or{}if z=='sp'then b.testament.partner=a.Memory.id(p)end
b.testament[z]=(r+1)%5
end,d(-11409)..' '..r..(r==0 and k==1 and v==1 and''or' · '..k..'/'..v)}
end
e[#e+1]={'b',d(-11410),function()if b.dead then return end
local r={}for C,z in ipairs(R)do r[z]=1;if z=='sp'then r.partner=a.Memory.id(p)end end
b.testament=r
end}e[#e+1]={'b',d(-11411),function()if not b.dead then b.testament=nil end end}
e[#e+1]={'b',d(-1022),function()a.save();s.back()end}return e
end
s.dealsMore[#s.dealsMore+1]={{'0uu','0uu'},'testament'}end
do
local a=Sim
local s,d,aP,G=a.U,a.L,a.Hero,a.Town
local O={}a.Legacy=O
local function mr(q,I,tk,gE)local R=q[I]or{}q[I]=R
if#R>=gE then table.remove(R,1)end
R[#R+1]=tk
end
local kS={honest={'2oK','2oK'},crook={'2oL','2oL'},kind={'2oM','2oM'},cruel={'2oN','2oN'},
brave={'2oO','2oO'},coward={'2oP','2oP'},generous={'2oQ','2oQ'},greedy={'2oR','2oR'},diligent={'2oS','2oS'},lazy={'2oT','2oT'},careful={'2oU','2oU'},reckless={'2oV','2oV'},
loyal={'2oW','2oW'},faithless={'2oX','2oX'},modest={'2oY','2oY'},vain={'2oZ','2oZ'}}function O.deed(b,f,k)mr(b,'acts',{day=a.st.day,town=b.town,k=f,n=k},12)end
s.screens.deeds=function()local b=a.st.hero
local e={{'h',d(-11067)},{'s',d(-11428)}}for C,f in ipairs({'honest','crook','kind','cruel','brave','coward','generous','greedy','diligent','lazy','careful','reckless','loyal','faithless','modest','vain'})do
local k=a.Self.trail(f)if k>0 then e[#e+1]={'r',a.T(kS[f]),'+'..k}end
end
local ky=b.acts or{}for j=#ky,1,-1 do
local i=ky[j]e[#e+1]={'s',(a.st.y0+i.day//336)..' · '..G.name(a.st.towns[i.town])..' · '..a.T(kS[i.k])..' '..((i.n>0 and'+'or'')..i.n)}
end
return e
end
local function fH(f)return a.T(aP.CAUSE[f]or aP.CAUSE.ill)end
function O.loss(b,f,k)b.damage=b.damage or{}b.damage[f]=(b.damage[f]or 0)+k
end
local function b7(b,f)b.exposure=b.exposure or{}b.exposure[f]=(b.exposure[f]or 0)+1
end
a.on('night',function(c1)
local b=a.st.hero
if c1=='street'then b7(b,'street')end
if b.food==0 then b7(b,'hungry')end
if b.ill then b7(b,'ill')end
if b.mood<15 then b7(b,'low')end
end)local tw={{'0GL','0GL'},{'0GM','0GM'},{'0GN','0GN'}}s.bare.mortality=true
s.screens.mortality=function()local b=a.st.hero
local v,u=b.dead,b.exposure or{}local e={{'h',aP.name(b)},{'r',d(-1048),a.T(tw[a.st.level or 2])},{'r',d(-11429),tostring(v and v.age or aP.age())},{'r',d(-11430),tostring(b.shifts)}}
if v then
e[#e+1]={'t',d(-11431)..' '..fH(v.cause)}if v.note then e[#e+1]={'s',a.T(v.note)}end
for f,i in pairs(b.ail or{})do
e[#e+1]={'r',a.cap(fH(f)),d(-11432)..' '..i.s}end
end
e[#e+1]={'s',d(-11433)}for j,f in ipairs({'ill','street','hungry','low'})do
e[#e+1]={'r',a.T(({{'2og','2og'},{'2oh','2oh'},{'2oi','2oi'},{'2oj','2oj'}})[j]),tostring(u[f]or 0)}
end
local R={}for f,k in pairs(b.damage or{})do R[#R+1]={f,k}end
table.sort(R,function(i,e)return i[2]>e[2]end)for C,l in ipairs(R)do e[#e+1]={'r',a.cap(fH(l[1])),'-'..l[2]}end
e[#e+1]={'b',d(-772),s.back}return e
end
local function q3(v)return{v.clean,v.care,v.safe}end
local function m8(c)return{day=a.st.day,who=aP.name(),town=c.id}end
function O.project(c,z,hP,al)local l=m8(c)l.id,l.cost,l.base,l.after,l.pop=z,al,q3(hP),q3(a.Civic.scales(c)),G.pop(c)mr(c,'chron',l,8)mr(a.st,'sites',{town=c.id,who=l.who,day=l.day,id=z},32)
end
function O.site(c,j,f)local b=a.st.hero;b.built=(b.built or 0)+1
local l=m8(c)l.kind,l.plot=f.id,j
mr(a.st,'sites',l,32)end
function O.dispatch(l)mr(a.st,'reports',l,12)end
function O.article(l)local aN=G.name(a.st.towns[l.town])if l.id then
return aN..' · '..a.Civic.projectName(l.id),a.F(d(-11438),
l.who,l.elapsed,l.pop,l.people,table.concat(l.after,' / '),table.concat(l.follow,' / ')),l.town
end
return aN..d(-11439),a.F(d(-11440),a.money(l.cash),l.w-l.e,l.w,l.who),l.town
end
function O.anniversary()local q=a.st
for C,c in ipairs(q.towns)do
if c.chron then
for C,l in ipairs(c.chron)do
if not l.follow and q.day-l.day>=336 then
l.follow,l.people,l.elapsed=q3(a.Civic.scales(c)),G.pop(c),q.day-l.day
O.dispatch({day=q.day,town=c.id,id=l.id,who=l.who,elapsed=l.elapsed,pop=l.pop,people=l.people,after=l.after,follow=l.follow})
a.Press.note('life',{'2on','2on'},
0,G.pair(c),a.Civic.projectName(l.id),l.who,l.elapsed,l.pop,l.people,table.concat(l.follow,' / '))end
end
end
end
end
a.on('week',O.anniversary)local function cX(l)return a.st.y0+l.day//336 end
s.screens.local_history=function(z)local c=a.st.towns[z]or aP.town()
local e={{'h',G.name(c)},{'s',d(-11442)},{'r',d(-11443),table.concat(q3(a.Civic.scales(c)),' / ')},{'r',d(-11444),tostring(G.pop(c))}}
local R=c.chron or{}for j=#R,1,-1 do
local l=R[j]e[#e+1]={'t',cX(l)..' · '..a.Civic.projectName(l.id)..' · '..l.who}if l.cost then e[#e+1]={'r',d(-11445),a.money(l.cost)}end
e[#e+1]={'r',d(-11446),table.concat(l.base,' / ')}
e[#e+1]={'r',d(-11447),table.concat(l.after,' / ')}if l.follow then
e[#e+1]={'r',l.elapsed..d(-11448),table.concat(l.follow,' / ')}e[#e+1]={'r',d(-11444),l.pop..' → '..l.people}end
end
for C,l in ipairs(a.st.sites or{})do
if l.town==c.id and l.kind then e[#e+1]={'t',cX(l)..' · '..l.who..' · '..a.T(a.K.list[a.K.by[l.kind]].name)..' №'..l.plot}end
end
if#e==4 then e[#e+1]={'s',d(-11449)}end
e[#e+1]={'b',d(-845),s.link('compare')}
return e
end
function O.bequeath(az,b,dq)local v=az.dead
mr(a.st,'heritage',{who=aP.name(az),person=not az.name and az.n and{n=az.n,s=az.s,f=az.sex==2}or nil,day=v.day,age=v.age,town=v.town,cause=v.cause,cash=az.cash+az.bank,shifts=az.shifts,rank=a.Self.class(az),debt=az.debt},16)
b.debt=az.debt
local k=0
for C,g in ipairs(az.pp)do
local A=a.Memory.last(g)if A and not g.kin and not g.mate and g.age+dq<80 and k<3 and#b.pp<a.People.MAX()then
local jo=false
for C,p in ipairs(b.pp)do if p==g then jo=true end end
if not jo then
g.age,g.rel,g.last=g.age+dq,A.k=='refuse'and 8 or 40,a.st.day
A.family=true
b.pp[#b.pp+1]=g
k=k+1
end
end
end
end
local yX={{'2ow','2ow'},{'2ox','2ox'},{'2oy','2oy'},{'2oz','2oz'},{'2o+','2o+'}}s.screens.legacy=function()local q,b,c=a.st,a.st.hero,aP.town()local e={{'h',d(-9001)},{'r',aP.name(),a.T(yX[a.Self.class(b)])},
{'g',{d(-11455),s.link('clan')},{d(-11391),s.link('estates')}},{'g',{d(-829),function()s.go('project',{t=c.id,home=true,who='hero'})end},{d(-11456),a.Plan.target}}}e[#e+1]={'b',d(-979),s.link('deeds')}
if(b.debt or 0)>0 then e[#e+1]={'b',d(-11457),s.link('fate'),a.money(b.debt)}end
local xy=q.heritage or{}for j=#xy,1,-1 do
local l=xy[j]e[#e+1]={'t',(l.person and a.People.name(l.person)or l.who)..' · '..cX(l)..' · '..a.years(l.age)..' · '..fH(l.cause)}
e[#e+1]={'r',a.T(yX[l.rank]),a.money(l.cash)..' · '..l.shifts..d(-1304)}end
e[#e+1]={'b',d(-960),function()s.go('local_history',c.id)end,G.name(c)}local q_=q.sites or{}for j=#q_,1,-1 do
local l=q_[j]
local tk=l.id and a.Civic.projectName(l.id)or a.T(a.K.list[a.K.by[l.kind]].name)..' №'..l.plot
e[#e+1]={'b',cX(l)..' · '..tk,function()s.go('local_history',l.town)end,G.name(q.towns[l.town])}end
return e
end
s.dealsMore[#s.dealsMore+1]={{'2Cf','2Cf'},'legacy'}
end

end}
