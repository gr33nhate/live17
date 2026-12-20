return{function()
do
local a=Sim
local s,d,G,T,U,_=a.U,a.L,a.Town,a.A,a.Check,a.People
local bf={}a.Career=bf
local rS={clinic=1,hospital=1,pharmacy=1,police=2,court=2,school=3,college=3,university=3,library=3,plant=4,workshop=4,factory=4,mine=4,sawmill=4,fire=4,paper=5,station=6,depot=6,port=6,bank=7,offices=7,
townhall=8,post=8,market=9,shop=9,store=9,tavern=10,restaurant=10,cafe=10,inn=10,farm=11,fishery=11}local nI=a.data(1702,12,12,nil)
local function eL(B)if not B then return end
local b=a.st.towns[B.town]local f=b and G.at(b,B.plot)if f then return rS[f.id]or 12 end
end
bf.field=eL
function bf.spec(c,B)local x=c.trades and eL(B or c.job)local l=x and c.trades[x]return l and nI:get(x)[l.pick]
end
function bf.bonus(c,eO)local t=bf.spec(c)return t and t[2]==eO and 8 or 0
end
function bf.member(c,k)local B=c.job
local z=B and B.team and B.team[k]if z then
for C,g in ipairs(c.pp)do
if g.uid==z and g.work==B.plot and g.town==B.town then return g end
end
end
end
function bf.support(c)
local ty=(c.burnout or 0)>=60 and-10 or 0
for k=1,3 do
local g=bf.member(c,k)if g then
local x=g.rs
ty=ty+a.clamp((g.rel+(x and x.tr-x.rs or 0)-20)//12,-6,6)*(k==1 and 2 or 1)end
end
return ty+a.School.support(c)end
function bf.shift(c,b,Y)Y=Y or a.st.day
local B=c.job
local x=eL(B)if not x or B.town~=b.id or B.trained==Y then return end
B.trained=Y
if not c.firstShift then c.firstShift=Y;a.Archive.keep(1)end
c.trades=c.trades or{}local l=c.trades[x]or{days=0}c.trades[x]=l;l.days=l.days+1
local t=nI:get(x)[l.pick]
if t and l.days%6==0 then U.learn(t[2],2,'teacher')end
if c.town~=b.id then return end
B.team=B.team or{}if B.intro and B.intro>a.st.day then return end
local fb={}for k=1,3 do local g=bf.member(c,k);if g then fb[g]=true end end
for k=1,3 do
if not bf.member(c,k)then
local bx
for C,g in ipairs(c.pp)do
if g.work==B.plot and g.town==b.id and g.age>=16 and not fb[g]and not g.kin and not g.mate then bx=g;break end
end
if not bx and#c.pp<_.MAX()then bx=_.chance(b,B.plot,100)end
if bx and bx.work==B.plot then
B.team[k]=a.Memory.id(bx)
if k==3 then local ww=a.Memory.feel(bx);ww.rs=math.min(100,ww.rs+15)end
end
B.intro=a.st.day+2
return
end
end
B.intro=a.st.day+28
end
local function bT(c,b,k,j)local B=c.job
local x=eL(B)if not x or b.id~=B.town or not nI:get(x)[j]then return d(-11141)end
local l=c.trades and c.trades[x]if not l or l.days<12 then return d(-11142)end
if l.pick==j then return d(-11143)end
if l.next and l.next>a.st.day then return a.F(d(-11144),l.next-a.st.day)end
end
T.register('specialize','career',{'2k9','2k9'},{mins=120,tire=8,test=bT,run=function(c,b,k,j)local x=eL(c.job)local l=c.trades[x]l.pick,l.next=j,a.st.day+84
return a.T(nI:get(x)[j][1])..d(-11146)
end})local EH={{'2kB','2kB'},{'2kC','2kC'},{'2kD','2kD'}}local kg={{'2kE','2kE'},{'2kF','2kF'},{'2kG','2kG'},{'2kH','2kH'}}
T.register('teamwork','career',{'1Ey','1Ey'},{mins=60,tire=8,test=function(c,b,k,j)if not j or not bf.member(c,math.min(3,j))or c.job.town~=b.id then return d(-11154)end
if(c.teamNext or 0)>a.st.day then return d(-11155)end
end,run=function(c,b,k,j)local g=bf.member(c,math.min(3,j))c.teamNext=a.st.day+7
local A=a.Memory
if j==4 then
A.remember(g,'betray');g.rel=math.max(0,g.rel-20)a.Secret.add('betray',b.id,g);a.Self.mark('faithless')a.Mind.change(c,-8);c.hasRec=true
return d(-11156)
end
if j==2 then
A.remember(g,'stood');g.rel=math.min(100,g.rel+10);a.Self.mark('loyal');a.Mind.change(c,4)return d(-11157)end
local l,aX,a1=U.roll({s={5,10},sk=j==1 and'teach'or'talk',p=g,dom='work',d=A.feel(g).rs//3},'team'..j)
if l>=0 then
g.rel=math.min(100,g.rel+8);local px=A.feel(g);px.tr=math.min(100,px.tr+8)if j==1 then local t=bf.spec(c);U.learn(t and t[2]or'lead',4,'teacher')else px.rs=math.max(0,px.rs-25)end
else a.Mind.change(c,4)end
return(l<0 and d(-11158)or j==1 and d(-11159)or d(-11160))..'\n'..U.say(l,aX,a1)
end})s.screens.career=function()local c=a.st.hero
local e={{'h',d(-5051)}}local x=eL(c.job)if not x then return e end
local l=c.trades and c.trades[x]e[#e+1]={'r',d(-11161),tostring(l and l.days or 0)}
e[#e+1]={'t',d(-11162)}
for k,t in ipairs(nI:get(x))do
e[#e+1]=s.action('specialize',nil,k,a.T(t[1]),a.T(U.SK[U.SKBY[t[2]]][2]))end
return e
end
s.screens.team=function()local c=a.st.hero
local e={{'h',d(-5052)},{'s',d(-11163)}}
e[#e+1]={'b',d(-11164),s.link('schoolmates')}for k,kL in ipairs(EH)do
local g=bf.member(c,k)e[#e+1]={'r',a.T(kL),g and _.name(g)or d(-11165)}if g then
e[#e+1]={'bar',d(-11166),g.rel,g.rel}
e[#e+1]=s.action('teamwork',nil,k,a.T(kg[k]))if k==3 then e[#e+1]=s.action('teamwork',nil,4,a.T(kg[4]))end
end
end
return e
end
end
do
local a=Sim
local s,d,G,U,am=a.U,a.L,a.Town,a.Check,a.Scene
local S={}a.Chains=S
S.list=a.data(1714,15,15,nil)local function bx(j2)if j2 then for C,g in ipairs(a.st.hero.pp)do if g.uid==j2 then return g end end end
end
local function q1(c)
local B=c.job
if B and B.town==c.town and G.isOpen(a.Hero.town(),B.plot)then return B.plot end
end
local function FI(f,c)local b=a.Hero.town()local fq=a.st.fam and a.st.fam.kids or{}if f=='mill'then
local k=q1(c)local z=k and G.at(b,k).id
if z=='plant'or z=='workshop'or z=='factory'then return true,nil,k end
elseif f=='family'or f=='kids'then
local bW=0
for C,e5 in ipairs(fq)do if not e5.away and a.Family.age(e5)>=5 then bW=bW+1 end end
return f=='kids'and bW>=2 or f=='family'and bW>0 and c.job~=nil
elseif f=='bank'then return c.bank>0
elseif f=='estate'then return a.st.fam and a.st.fam.gen>1
elseif f=='charge'then return q1(c)and(a.Self.is('record')or#(c.sec or{})>0 or a.Rep.get('workers')<0)elseif f=='graft'then return a.Self.is('mayor')or U.sk('law')>=10 or a.Self.trail('honest')>=2
elseif f=='lost'then return true
elseif f=='firm'then
for k,g in ipairs(b.plots)do if G.ownerOf(g)==2 and G.isOpen(b,k)and G.at(b,k).jobs>0 then return true,nil,k end end
elseif f=='fever'then return c.ill or U.sk('med')>0 or a.st.day>=336
elseif f=='vet'then return a.Self.is('veteran')elseif f=='pupil'then return q1(c)and(c.skill>=20 or c.job.tier>=2)elseif f=='vote'then return a.Self.is('mayor')or(c.fame and c.fame[c.town]or 0)>=12 or U.sk('speech')>=10
elseif f=='name'then return a.Self.is('notorious')or a.Rep.get('police')<0 or a.Self.trail('crook')>=2
elseif f=='enemy'then
for C,g in ipairs(c.pp)do if g.town==c.town and g.rs and g.rs.rs>=25 then return true,g end end
end
end
local function zI(i)local b=a.st.towns[i.town]
if i.uid and not bx(i.uid)then return false end
if i.plot then
if not G.isOpen(b,i.plot)or G.at(b,i.plot).id~=i.kind then return false end
if i.firm then return G.ownerOf(b.plots[i.plot])==2 end
return q1(a.st.hero)==i.plot and i.town==a.st.hero.town
end
return true
end
local function hj(c,i,j)c.chapters=c.chapters or{}c.chapters[i.id]={day=a.st.day,result=j,town=i.town}c.arc=nil
c.nextArc=a.st.day+336+a.hash(a.st.seed,a.st.day,i.id)%337
end
function S.tick()local c,v=a.st.hero,a.st.day
if not c or c.dead or c.jail or c.army or a.st.way or am.waiting()>0 then return end
local i=c.arc
if not i then
if v<(c.nextArc or(c.day0 or 0)+84)then return end
local eE=a.hash(a.st.seed,v,311)%S.list.n
for b7=1,S.list.n do
local k=(eE+b7-1)%S.list.n+1
if not(c.chapters and c.chapters[k])then
local t=S.list:get(k)local lU,g,bj=FI(t[1],c)
if lU then
i={id=k,stage=1,score=0,due=v,town=c.town,uid=g and a.Memory.id(g),plot=bj,kind=bj and G.at(a.Hero.town(),bj).id,firm=t[1]=='firm'}c.arc=i
break
end
end
end
if not i then c.nextArc=v+84;return end
end
if v<i.due then return end
if v>i.due+84 or not zI(i)then hj(c,i,4);return end
if i.town==c.town then am.push('chapter',{id=i.id,stage=i.stage,score=i.score,uid=i.uid,route=i.route})end
end
a.on('week',S.tick)local function nx(i,h2)local t=S.list:get(i.id)local qF=h2==2
return{s={qF and 5 or t[4],qF and 11 or 7},sk=qF and'talk'or t[2],g=t[3],p=bx(i.uid),
dom=qF and'social'or'work',d=5+i.stage*3-i.score*4+(i.route==h2 and-3 or 0)}end
local function sk(i,t,j)local c,b=a.st.hero,a.st.towns[i.town]local f,ld=t[1],({1,0,-1})[j]a.Rep.add(t[3],ld*8,true);a.Self.fame(b.id,ld*5)a.Mind.change(c,-ld*10)
if i.plot then
local g=b.plots[i.plot]b.plots[i.plot]=G.setCond(g,a.clamp(G.condOf(g)+ld*2,1,10));G.touch(b)end
if f=='kids'or f=='family'then
for C,e5 in ipairs(a.st.fam.kids)do
if not e5.away then
e5.bond=a.clamp(e5.bond+ld*10,0,100)if j==1 and f=='kids'then e5.lv=math.min(60,(e5.lv or 5)+3)end
end
end
elseif f=='enemy'then
local g=bx(i.uid)if g then
a.Memory.remember(g,j==1 and'kept'or j==2 and'refuse'or'wronged')g.rel=a.clamp(g.rel+ld*20,0,100)if j==1 then a.Memory.feel(g).rs=0 end
end
elseif f=='pupil'and j==1 then
local g=a.Memory.meet(b,18)if g then a.Memory.remember(g,'taught');g.rel=60 end
U.cnt('taught')elseif f=='fever'and j==3 then a.Hero.fx({health=-math.min(6,math.max(0,c.health-1))})elseif f=='charge'then a.Rep.add('workers',ld*6,true)elseif f=='graft'and j==1 then a.pay({b.id,'biz'},{b.id,'gov'},math.min(500,math.max(0,b.biz)),'town')
elseif j==1 and(f=='bank'or f=='estate'or f=='firm')then
local fj=f=='estate'and'folk'or'biz'local K=math.max(0,math.min(b[fj],a.px(350)))a.pay({b.id,fj},'hero',K,'bonus')return' +'..a.money(K)end
return''end
function S.answer(ba,h2)local c=a.st.hero
local i=c.arc
if not i or ba.id~=i.id or ba.stage~=i.stage then return d(-11317)end
if h2==3 or not zI(i)then hj(c,i,4);return d(-11318)end
local t=S.list:get(i.id)
local o=nx(ba,h2)local l,aX,a1=U.roll(o,'chapter'..i.id..'_'..i.stage..'_'..h2)U.learn(o.sk,2)i.score=i.score+(l>=0 and 1 or-1)i.route=h2
if l<=0 then a.Mind.change(c,l==0 and 3 or 6)end
local dD=U.say(l,aX,a1)if i.stage<3 then
i.stage,i.due=i.stage+1,a.st.day+(h2==1 and 14 or 21)
return dD..'\n'..a.F(d(-11319),i.due-a.st.day)end
local j=i.score>=3 and 1 or i.score>=1 and 2 or 3
local bc=a.T(t[11+j])..sk(i,t,j)hj(c,i,j)a.Press.note('life',{'{1}. {2}','{1}. {2}'},0,t[5],t[11+j])
return bc..'\n'..dD
end
local function ge(h2)return{function(i)local t=S.list:get(i.id)local aR=h2==1 and a.T(t[5+i.stage*2])or d(-11320)return aR..' · '..U.word((U.odds(nx(i,h2))))end,function(i)return S.answer(i,h2)end}
end
am.def('chapter',{t=function(i)return a.T(S.list:get(i.id)[5])..' · '..i.stage..'/3'end,who=function(i)return bx(i.uid)end,x=function(i)local at=a.T(S.list:get(i.id)[4+i.stage*2])if i.stage>1 then at=at..' '..(i.score>0 and d(-11321)or i.score<0 and d(-11322)or d(-11323))end
return at
end,o={ge(1),ge(2),{{'2my','2my'},function(i)return S.answer(i,3)end}}})s.screens.chapters=function()local c=a.st.hero
local e={{'h',d(-11067)}}local i=c.arc
if i then
e[#e+1]={'r',a.T(S.list:get(i.id)[5]),i.stage..'/3'}
e[#e+1]={'t',a.F(d(-11325),G.name(a.st.towns[i.town]),math.max(0,i.due-a.st.day))}else e[#e+1]={'s',d(-11326)}end
for k=1,S.list.n do
local qh=c.chapters and c.chapters[k]if qh then
local t=S.list:get(k)e[#e+1]={'r',a.T(t[5]),tostring(a.st.y0+qh.day//336)}e[#e+1]={'s',qh.result==4 and d(-11327)or a.T(t[11+qh.result])}end
end
return e
end
s.dealsMore[#s.dealsMore+1]={{'2ix','2ix'},'chapters'}end
do
local a=Sim
local s,d,aO,G,T=a.U,a.L,a.Hero,a.Town,a.A
local ak={}a.Dashboard=ak
local function c3(aR,EQ,ct)return{aR,function()s.go(EQ,ct)end}end
function ak.rows(e,c,b)local q,ab,hw=a.st,c.home,a.st.story
local bn=ab and ab.town==b.id
local a0=bn and ab.own and G.condOf(b.plots[ab.plot])local g=a.Plan.get()if hw and not hw.off and not hw.ended and a.Story.def()then
local ii,bN=a.Story.aimText(),a.T(a.Story.def().t)if hw.id=='rebuild'and hw.ch==1 and not hw.pend then
local j=ab and ab.own and ab.town==hw.home and G.condOf(q.towns[hw.home].plots[ab.plot])or 0
bN=d(-11328)ii=a.F(d(-11329),hw.localSh or 0,j)end
if hw.id=='rebuild'and hw.ch==1 and not hw.pend then
e[#e+1]={'b',bN,s.link('fate'),ii}else
e[#e+1]={'b',ii and ii~=''and ii or bN,function()s.go(hw.pend and'story'or'fate')end}end
elseif g.target>0 then
e[#e+1]={'b',d(-11330),s.link('budget'),a.money(c.cash+c.bank)..' / '..a.money(g.target)}
else
e[#e+1]={'b',d(-11331),s.link('legacy'),d(-11332)}end
local fK={c.job and d(-919)or d(-5102),function()a.Work.resetTab();s.go('work')end}local mU=c3(bn and d(-11333)or d(-11334),'home')
local ds,kO=fK,mU
if c.ill or c.inj or c.health<40 then ds=c3(d(-4366),'clinic')elseif a.Law.case(a.W.natOf(b))then ds=c3(d(-11335),'law')elseif c.cash<20 and(not c.job or T.can(T.by.shift))then ds=c3(d(-11336),'gigs')
elseif not bn then ds,kO=mU,fK
elseif c.job and not T.can(T.by.shift)then ds={d(-11337),s.action('shift')[3]}elseif c.stock<3 then ds=c3(d(-11338),'cat','food')elseif c.clean<20 then ds=c3(d(-11339),'cat','rest')end
if a0 and a0>0 and a0<10 then kO=c3(d(-11340),'repair',{t=b.id,i=ab.plot})end
e[#e+1]={'g',ds,kO}e[#e+1]={'g',c3(d(-11341),'overview'),c3(d(-11342),'shortcuts')}for C,z in ipairs(c.favs or{})do e[#e+1]=s.action(z)end
e[#e+1]={'bar',d(-457),c.health}e[#e+1]={'bar',d(-11343),c.energy}e[#e+1]={'bar',d(-11344),c.food}e[#e+1]={'bar',d(-11345),c.mood}e[#e+1]={'bar',d(-6473),c.clean}e[#e+1]={'t',a.F(d(-11346),c.stock//2,c.stock,a.money(c.bank))}
e[#e+1]={'g',c3(d(-5058),'week_plan'),c3(d(-6547),'budget')}local Fd=bn and not T.can(T.by.sleep_home)and{d(-11347),s.action('sleep_home')[3]}or c3(d(-11348),'home')local kE=c3(d(-11338),'cat','food')
if ds[1]==kE[1]then kE=c3(d(-457),'body')end
e[#e+1]={'g',kE,Fd}local CX=ds==mU or kO==mU
local oC=ds==fK or kO==fK
e[#e+1]={'g',CX and c3(d(-3638),'legacy')or c3(d(-11333),'home'),
oC and c3(d(-845),'compare')or c3(d(-919),'work')}end
local yZ={{'2nL','2nL'},{'2nM','2nM'},{'00q','00q'},{'2nN','2nN'},{'2nO','2nO'},{'2nP','2nP'}}
local function xC(b)local c=a.st.hero
local ck=a.Civic.scales(b)local l={id=b.id,jobs=0,pay=0,same=0,kin=0,care=ck.care,safe=ck.safe,hospital=G.has(b,'heal2')}local B=c.job
local g8=B and a.Body.jobCraft(G.at(a.st.towns[B.town],B.plot))for C,y in ipairs(aO.vacancies(b))do
if not aO.unfit(y.tier,b,y.plot)then
l.jobs=l.jobs+1
if g8 and g8==a.Body.jobCraft(G.at(b,y.plot))then l.same=l.same+1 end
l.pay=math.max(l.pay,a.Work.weekPay(c,{town=b.id,plot=y.plot,tier=y.tier}))end
end
l.pay=a.Funds.net(b,l.pay)local C,gh=G.rooms(b,c.home)
l.rent=gh
for C,g in ipairs(c.pp)do if(g.kin or g.mate)and g.town==b.id then l.kin=l.kin+1 end end
l.score={l.pay,-(l.rent or 100000000),(l.hospital and 20 or 0)+l.care,l.kin,g8 and l.same or l.jobs,l.safe}return l
end
function ak.compare(hv)if ctx.budget and ctx.budget.extend then pcall(ctx.budget.extend,ctx.budget,20000)end
local bZ={}for C,b in ipairs(a.st.towns)do bZ[#bZ+1]=xC(b)end
table.sort(bZ,function(i,e)if i.score[hv]==e.score[hv]then return i.id<e.id end
return i.score[hv]>e.score[hv]end)return bZ
end
s.screens.compare=function(hv)hv=yZ[hv]and hv or 1
local e={{'h',d(-845)}}for k=1,6,2 do
local bz={'g'}for B=k,k+1 do
bz[#bz+1]={B==5 and not a.st.hero.job and d(-11354)or a.T(yZ[B]),function()s.stack[#s.stack][2]=B;s.page=1 end,hv==B}end
e[#e+1]=bz
end
e[#e+1]={'s',d(-11355)}for C,l in ipairs(ak.compare(hv))do
local bN=G.name(a.st.towns[l.id])if hv==4 then bN=bN..' · '..l.kin elseif hv==5 then bN=bN..' · '..l.score[5]elseif hv==6 then bN=bN..' · '..l.safe..'/10'end
local sR=l.jobs..' · '..(l.jobs>0 and a.money(l.pay)or'—')..' · '..(l.rent and a.money(l.rent)or'—')..' · '..l.care..'/10'..(l.hospital and' +'or'')e[#e+1]={'b',bN,function()s.go('city_card',l.id)end,sR}end
return e
end
s.screens.city_card=function(z)
local b=a.st.towns[z]or aO.town()local l,c=xC(b),a.st.hero
local aF=a.W.reach(c.town)[b.id]local e={{'h',G.name(b)},{'r',d(-11356),tostring(l.jobs)},{'r',d(-11357),c.job and tostring(l.same)or'—'},
{'r',d(-11358),a.money(l.pay)},{'r',d(-11359),l.rent and a.money(l.rent)or'—'},{'r',d(-11360),l.care..'/10'..(l.hospital and d(-11361)or'')},{'r',d(-11353),l.safe..'/10'},{'r',d(-11351),tostring(l.kin)},
{'b',d(-959),function()s.go('local_history',b.id)end},{'b',d(-11362),function()s.mapAt(b)end}}if b.id==c.town then e[#e+1]={'b',d(-919),function()a.Work.resetTab();s.go('work')end}elseif aF then e[#e+1]={'b',d(-11363),function()s.go('trip',b.id)end,a.span(aF)}end
return e
end
s.dealsMore[#s.dealsMore+1]={{'0DD','0DD'},'compare'}end
do
local a=Sim
local s,d,T,aO,G,ao=a.U,a.L,a.A,a.Hero,a.Town,a.money
local ag={}a.Funds=ag
local cW={{'2na','2na'},{'2nb','2nb'},{'2nc','2nc'},{'077','077'},{'2nd','2nd'},{'2ne','2ne'},{'2nf','2nf'},
{'2ng','2ng'},{'2nh','2nh'},{'2ni','2ni'},{'2nj','2nj'},{'1DM','1DM'},{'2nk','2nk'},{'2nl','2nl'},{'2nm','2nm'},{'2nn','2nn'}
}local lj={living=15,hobby=16,biz=13,wages=13,loan=14,interest=14,debt=14,buy_food=4,meal=4,dine=4,snack=4,coffee=4,rent=5,keep=5,fuel=5,house=5,repair=5,doctor=6,ward=6,medicine=6,exam=6,cast=6,cure=6,calldoc=6,medical=6,go=7,trip=7,fare=7,ride=7,tax=8,state=8,estate=8,study=9,enrol=9,project=10,build=10,land=10}
function ag.record(q,fj,nF,K,aN)local lc,r5=fj=='hero'or fj=='bank',nF=='hero'or nF=='bank'local c=q.hero
if not c or lc==r5 or not c.accounts then return end
if a.Bio and aN~='estate'then a.Bio.record(c,lc,K)end
local k=q.day%28+1
local aI=c.accounts[k]
if not aI or aI[1]~=q.day then aI={q.day};c.accounts[k]=aI end
local f=lc and(lj[aN]or 11)or aN=='gig'and 12 or(aN=='wages'or aN=='bonus'or aN=='salary')and 1
or(aN=='profit'or aN=='biz'or aN=='dividend')and 2 or 3
aI[f+1]=(aI[f+1]or 0)+(lc and-K or K)
end
local function mx(q)local c=q.hero
if not c.accounts then c.accounts,c.booksFrom={},q.day end
q.level=q.level or 2
end
a.on('begin',function()mx(a.st)end)a.on('load',mx)function ag.total()local q,bZ,fi=a.st,{},0
for C,l in pairs(q.hero.accounts or{})do
if l[1]>q.day-28 and l[1]<=q.day then
for k=1,#cW do
local y=l[k+1]or 0
bZ[k],fi=(bZ[k]or 0)+y,fi+y
end
end
end
return fi,bZ
end
function ag.signed(j)return(j>0 and'+'or'')..ao(j)end
function ag.net(b,ff)local Dk,Fj=aO.tax(b,ff)return ff-Dk-Fj
end
function ag.forecast(dH)dH=dH or 1
local c,q,aL=a.st.hero,a.st,aO.town()local B,ab=c.job,c.home
local gh,cq,kE,ff,m_=0,0,0,0,0
if ab then
local b=q.towns[ab.town]local f=G.at(b,ab.plot)if f then
if ab.rent then gh=G.rentAt(b,ab.plot)end
if ab.flat then gh=gh+T.flatFee(b,ab.plot,ab.flat)end
if b==aL then cq=a.winter()and 70 or 40 end
cq=cq+a.Life.fuel(c)end
end
local tY=a.Plan.market(aL)local gI,lm=c.stock,c.food
local aA,cg=0,B and B.due or 0
local iA=B and{town=B.town,plot=B.plot,tier=B.tier,plus=B.plus,wn=B.wn or 0}
for v=0,dH*7-1 do
if B and v>0 and(q.day+v)%7==0 then iA.wn=0 end
if B and B.town==aL.id and not c.ill and(q.day+v)%7<6 and(v>0 or not T.can(T.by.shift))then
cg=cg+a.Work.shiftPay(c,iA)iA.wn=iA.wn+1
m_=m_+1
lm=math.max(0,lm-10)
end
if B and(q.day+v)%7==5 then
aA=aA+ag.net(q.towns[B.town],cg)ff,cg=ff+cg,0
end
if gI<3 and tY then kE=kE+T.costOf(T.by.buy_food,aL,tY);gI=gI+14 end
for C=1,2 do if lm<=75 and gI>0 then lm=math.min(100,lm+35);gI=gI-1 end end
lm=math.max(0,lm-40)end
if not B and c.mayor and q.civ and q.civ.of then
local o=q.towns[q.civ.of.c]ff=math.min(dH*a.Civic.salary(o),math.max(0,o.gov))aA=ff
end
local xp=dH*a.Living.quote()gh,cq=gh*dH,cq*dH
return{living=xp,pay=aA,shifts=m_,rent=gh+cq,food=kE,net=aA-gh-cq-kE-xp,
short=not tY and gI<3,tax=ff-aA}end
s.screens.budget=function()local q,c=a.st,a.st.hero
local j=math.min(28,q.day-(c.booksFrom or q.day)+1)local fi,bZ=ag.total()local e={{'h',d(-11378)},{'r',d(-11379),ao(c.cash)},
{'r',d(-11380),ao(c.bank)},{'r',d(-11381),ao((c.debt or 0)+a.Money.owed())},{'t',a.F(d(-11382),j,ag.signed(fi))}}local gc=ag.forecast(4)local g7=a.Money.service(4)e[#e+1]={'r',d(-11383),ag.signed(gc.net-g7)}
e[#e+1]={'b',d(-11384),s.link('bank'),ao(g7)}e[#e+1]={'s',d(-11385)}
e[#e+1]={'b',d(-5096),s.link('living'),ao(a.Living.quote())}for k,ai in ipairs(cW)do
if bZ[k]and bZ[k]~=0 then e[#e+1]={'r',a.T(ai),ag.signed(bZ[k])}end
end
e[#e+1]={'s',d(-11386)}local g=a.Plan.get()if g.target>0 then
local bo=math.max(0,g.target-c.cash-c.bank)e[#e+1]={'r',d(-11387),ao(bo)}if bo>0 and fi>0 and j>=7 then
local b1=math.ceil(bo/fi*j)e[#e+1]={'s',a.F(d(-11388),b1)}end
end
e[#e+1]={'g',{d(-11389),a.Plan.target},{d(-5058),s.link('week_plan')}}
e[#e+1]={'g',{d(-39),s.link('bank')},{d(-11390),s.link('estates')}}return e
end
s.dealsMore[#s.dealsMore+1]={{'2no','2no'},'budget'}end
do
local a=Sim
local s,d,ag=a.U,a.L,a.Family
local S={}a.Household=S
local t_={{{'2n-','2n-'},2,-3,2,{'2o0','2o0'}},{{'2o1','2o1'},5,6,0,{'2o2','2o2'}},
{{'2o3','2o3'},3,2,1,{'2o4','2o4'}},{{'2o5','2o5'},4,-5,3,{'2o6','2o6'}},{{'2o7','2o7'},1,-6,0,{'2o8','2o8'}}}
function S.style(f)return f.style and a.T(t_[f.style][1])or d(-11401)end
function S.grow(f)local t=t_[f.style]if not t or f.away or ag.age(f)>=18 or(f.review or 0)>a.st.day then return end
f.review=a.st.day+336
f.bond=a.clamp(f.bond+t[3],0,100)
f.lv=math.min(60,(f.lv or 5)+t[4])if ag.age(f)>=4 then ag.lift(f,t[2])end
a.Mind.change(a.st.hero,f.style==2 and 6 or f.style==5 and-6 or 0)end
a.on('week',function()local q=a.st
if q.fam and not q.hero.dead then for C,f in ipairs(q.fam.kids)do S.grow(f)end end
end)s.screens.parenting=function(k)
local f=a.st.fam and a.st.fam.kids[k]local e={{'h',d(-3656)}}if not f or f.away or ag.age(f)>=18 then return e end
e[#e+1]={'r',ag.kidName(f),S.style(f)}e[#e+1]={'s',d(-11402)}
if f.review then e[#e+1]={'r',d(-11403),tostring(math.max(0,(f.review-a.st.day+6)//7))}end
for j,t in ipairs(t_)do
e[#e+1]={'b',a.T(t[1]),function()if f.style~=j then f.style,f.review=j,a.st.day+336 end
a.save();s.back()end,a.T(t[5])}
end
e[#e+1]={'b',d(-11404),function()f.style,f.review=nil,nil;a.save();s.back()end}return e
end
local function ui(r,k,p)if not r then return 0 end
if k=='sp'and(not p or not p.uid or p.uid~=r.partner)then return 0 end
return r[k]or 0
end
function S.share(k)local r,p=a.st.hero.testament,ag.mate()local e2=0
if r then for C,z in ipairs(ag.heirs())do e2=e2+ui(r,z,p)end end
if e2==0 then return 1,1 end
return ui(r,k,p),e2
end
function S.split(c,aL,j,v)if j==v then return end
local function jd(y)return y-(y//v*j+(y%v)*j//v)end
a.pay('hero',{aL,'folk'},jd(c.cash),'estate')a.pay('bank',{aL,'folk'},jd(c.bank),'estate')end
s.screens.testament=function()local c,p=a.st.hero,ag.mate()local Q=ag.heirs()local e={{'h',d(-3639)},{'t',d(-11405)}}if Q[1]=='far'then e[#e+1]={'s',d(-11406)};return e end
e[#e+1]={'s',d(-11407)}for C,z in ipairs(Q)do
local aR=z=='sp'and a.People.name(p)or ag.kidName(a.st.fam.kids[z])..' · '..ag.age(a.st.fam.kids[z])local r=ui(c.testament,z,p)
local j,v=S.share(z)e[#e+1]={'b',aR,function()if c.dead then return end
c.testament=c.testament or{}if z=='sp'then c.testament.partner=a.Memory.id(p)end
c.testament[z]=(r+1)%5
end,d(-11408)..' '..r..(r==0 and j==1 and v==1 and''or' · '..j..'/'..v)}
end
e[#e+1]={'b',d(-11409),function()if c.dead then return end
local r={}for C,z in ipairs(Q)do r[z]=1;if z=='sp'then r.partner=a.Memory.id(p)end end
c.testament=r
end}e[#e+1]={'b',d(-11410),function()if not c.dead then c.testament=nil end end}
e[#e+1]={'b',d(-1021),function()a.save();s.back()end}return e
end
s.dealsMore[#s.dealsMore+1]={{'0ut','0ut'},'testament'}end
do
local a=Sim
local s,d,aO,G=a.U,a.L,a.Hero,a.Town
local S={}a.Legacy=S
local function l9(q,I,sT,gA)local Q=q[I]or{}q[I]=Q
if#Q>=gA then table.remove(Q,1)end
Q[#Q+1]=sT
end
local kD={honest={'2oJ','2oJ'},crook={'2oK','2oK'},kind={'2oL','2oL'},cruel={'2oM','2oM'},
brave={'2oN','2oN'},coward={'2oO','2oO'},generous={'2oP','2oP'},greedy={'2oQ','2oQ'},diligent={'2oR','2oR'},lazy={'2oS','2oS'},careful={'2oT','2oT'},reckless={'2oU','2oU'},
loyal={'2oV','2oV'},faithless={'2oW','2oW'},modest={'2oX','2oX'},vain={'2oY','2oY'}}function S.deed(c,f,j)l9(c,'acts',{day=a.st.day,town=c.town,k=f,n=j},12)end
s.screens.deeds=function()local c=a.st.hero
local e={{'h',d(-11066)},{'s',d(-11427)}}for C,f in ipairs({'honest','crook','kind','cruel','brave','coward','generous','greedy','diligent','lazy','careful','reckless','loyal','faithless','modest','vain'})do
local j=a.Self.trail(f)if j>0 then e[#e+1]={'r',a.T(kD[f]),'+'..j}end
end
local kg=c.acts or{}for k=#kg,1,-1 do
local i=kg[k]e[#e+1]={'s',(a.st.y0+i.day//336)..' · '..G.name(a.st.towns[i.town])..' · '..a.T(kD[i.k])..' '..((i.n>0 and'+'or'')..i.n)}
end
return e
end
local function fA(f)return a.T(aO.CAUSE[f]or aO.CAUSE.ill)end
function S.loss(c,f,j)c.damage=c.damage or{}c.damage[f]=(c.damage[f]or 0)+j
end
local function bW(c,f)c.exposure=c.exposure or{}c.exposure[f]=(c.exposure[f]or 0)+1
end
a.on('night',function(cZ)
local c=a.st.hero
if cZ=='street'then bW(c,'street')end
if c.food==0 then bW(c,'hungry')end
if c.ill then bW(c,'ill')end
if c.mood<15 then bW(c,'low')end
end)local s3={{'0GK','0GK'},{'0GL','0GL'},{'0GM','0GM'}}s.bare.mortality=true
s.screens.mortality=function()local c=a.st.hero
local v,t=c.dead,c.exposure or{}local e={{'h',aO.name(c)},{'r',d(-1047),a.T(s3[a.st.level or 2])},{'r',d(-11428),tostring(v and v.age or aO.age())},{'r',d(-11429),tostring(c.shifts)}}
if v then
e[#e+1]={'t',d(-11430)..' '..fA(v.cause)}if v.note then e[#e+1]={'s',a.T(v.note)}end
for f,i in pairs(c.ail or{})do
e[#e+1]={'r',a.cap(fA(f)),d(-11431)..' '..i.s}end
end
e[#e+1]={'s',d(-11432)}for k,f in ipairs({'ill','street','hungry','low'})do
e[#e+1]={'r',a.T(({{'2of','2of'},{'2og','2og'},{'2oh','2oh'},{'2oi','2oi'}})[k]),tostring(t[f]or 0)}
end
local Q={}for f,j in pairs(c.damage or{})do Q[#Q+1]={f,j}end
table.sort(Q,function(i,e)return i[2]>e[2]end)for C,l in ipairs(Q)do e[#e+1]={'r',a.cap(fA(l[1])),'-'..l[2]}end
e[#e+1]={'b',d(-772),s.back}return e
end
local function qE(v)return{v.clean,v.care,v.safe}end
local function qp(b)return{day=a.st.day,who=aO.name(),town=b.id}end
function S.project(b,z,hD,al)local l=qp(b)l.id,l.cost,l.base,l.after,l.pop=z,al,qE(hD),qE(a.Civic.scales(b)),G.pop(b)l9(b,'chron',l,8)l9(a.st,'sites',{town=b.id,who=l.who,day=l.day,id=z},32)
end
function S.site(b,k,f)local c=a.st.hero;c.built=(c.built or 0)+1
local l=qp(b)l.kind,l.plot=f.id,k
l9(a.st,'sites',l,32)end
function S.dispatch(l)l9(a.st,'reports',l,12)end
function S.article(l)local aL=G.name(a.st.towns[l.town])if l.id then
return aL..' · '..a.Civic.projectName(l.id),a.F(d(-11437),
l.who,l.elapsed,l.pop,l.people,table.concat(l.after,' / '),table.concat(l.follow,' / ')),l.town
end
return aL..d(-11438),a.F(d(-11439),a.money(l.cash),l.w-l.e,l.w,l.who),l.town
end
function S.anniversary()local q=a.st
for C,b in ipairs(q.towns)do
if b.chron then
for C,l in ipairs(b.chron)do
if not l.follow and q.day-l.day>=336 then
l.follow,l.people,l.elapsed=qE(a.Civic.scales(b)),G.pop(b),q.day-l.day
S.dispatch({day=q.day,town=b.id,id=l.id,who=l.who,elapsed=l.elapsed,pop=l.pop,people=l.people,after=l.after,follow=l.follow})
a.Press.note('life',{'2om','2om'},
0,G.pair(b),a.Civic.projectName(l.id),l.who,l.elapsed,l.pop,l.people,table.concat(l.follow,' / '))end
end
end
end
end
a.on('week',S.anniversary)local function cU(l)return a.st.y0+l.day//336 end
s.screens.local_history=function(z)local b=a.st.towns[z]or aO.town()
local e={{'h',G.name(b)},{'s',d(-11441)},{'r',d(-11442),table.concat(qE(a.Civic.scales(b)),' / ')},{'r',d(-11443),tostring(G.pop(b))}}
local Q=b.chron or{}for k=#Q,1,-1 do
local l=Q[k]e[#e+1]={'t',cU(l)..' · '..a.Civic.projectName(l.id)..' · '..l.who}if l.cost then e[#e+1]={'r',d(-11444),a.money(l.cost)}end
e[#e+1]={'r',d(-11445),table.concat(l.base,' / ')}
e[#e+1]={'r',d(-11446),table.concat(l.after,' / ')}if l.follow then
e[#e+1]={'r',l.elapsed..d(-11447),table.concat(l.follow,' / ')}e[#e+1]={'r',d(-11443),l.pop..' → '..l.people}end
end
for C,l in ipairs(a.st.sites or{})do
if l.town==b.id and l.kind then e[#e+1]={'t',cU(l)..' · '..l.who..' · '..a.T(a.K.list[a.K.by[l.kind]].name)..' №'..l.plot}end
end
if#e==4 then e[#e+1]={'s',d(-11448)}end
e[#e+1]={'b',d(-845),s.link('compare')}
return e
end
function S.bequeath(ay,c,dg)local v=ay.dead
l9(a.st,'heritage',{who=aO.name(ay),person=not ay.name and ay.n and{n=ay.n,s=ay.s,f=ay.sex==2}or nil,day=v.day,age=v.age,town=v.town,cause=v.cause,cash=ay.cash+ay.bank,shifts=ay.shifts,rank=a.Self.class(ay),debt=ay.debt},16)
c.debt=ay.debt
local j=0
for C,g in ipairs(ay.pp)do
local A=a.Memory.last(g)if A and not g.kin and not g.mate and g.age+dg<80 and j<3 and#c.pp<a.People.MAX()then
local i7=false
for C,p in ipairs(c.pp)do if p==g then i7=true end end
if not i7 then
g.age,g.rel,g.last=g.age+dg,A.k=='refuse'and 8 or 40,a.st.day
A.family=true
c.pp[#c.pp+1]=g
j=j+1
end
end
end
end
local yq={{'2ov','2ov'},{'2ow','2ow'},{'2ox','2ox'},{'2oy','2oy'},{'2oz','2oz'}}s.screens.legacy=function()local q,c,b=a.st,a.st.hero,aO.town()local e={{'h',d(-9000)},{'r',aO.name(),a.T(yq[a.Self.class(c)])},
{'g',{d(-11454),s.link('clan')},{d(-11390),s.link('estates')}},{'g',{d(-829),function()s.go('project',{t=b.id,home=true,who='hero'})end},{d(-11455),a.Plan.target}}}e[#e+1]={'b',d(-978),s.link('deeds')}
if(c.debt or 0)>0 then e[#e+1]={'b',d(-11456),s.link('fate'),a.money(c.debt)}end
local w1=q.heritage or{}for k=#w1,1,-1 do
local l=w1[k]e[#e+1]={'t',(l.person and a.People.name(l.person)or l.who)..' · '..cU(l)..' · '..a.years(l.age)..' · '..fA(l.cause)}
e[#e+1]={'r',a.T(yq[l.rank]),a.money(l.cash)..' · '..l.shifts..d(-1303)}end
e[#e+1]={'b',d(-959),function()s.go('local_history',b.id)end,G.name(b)}local qA=q.sites or{}for k=#qA,1,-1 do
local l=qA[k]
local sT=l.id and a.Civic.projectName(l.id)or a.T(a.K.list[a.K.by[l.kind]].name)..' №'..l.plot
e[#e+1]={'b',cU(l)..' · '..sT,function()s.go('local_history',l.town)end,G.name(q.towns[l.town])}end
return e
end
s.dealsMore[#s.dealsMore+1]={{'2Ce','2Ce'},'legacy'}
end

end}
