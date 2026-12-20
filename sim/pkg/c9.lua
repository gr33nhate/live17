return{function()
do
local a=Sim
local s,d,G,U,am=a.U,a.L,a.Town,a.Check,a.Scene
local S={}a.Chains=S
S.list=a.data(1634,15,15,nil)local function bx(j1)if j1 then for C,g in ipairs(a.st.hero.pp)do if g.uid==j1 then return g end end end
end
local function q0(c)
local B=c.job
if B and B.town==c.town and G.isOpen(a.Hero.town(),B.plot)then return B.plot end
end
local function FE(f,c)local b=a.Hero.town()local fq=a.st.fam and a.st.fam.kids or{}if f=='mill'then
local k=q0(c)local z=k and G.at(b,k).id
if z=='plant'or z=='workshop'or z=='factory'then return true,nil,k end
elseif f=='family'or f=='kids'then
local bW=0
for C,e4 in ipairs(fq)do if not e4.away and a.Family.age(e4)>=5 then bW=bW+1 end end
return f=='kids'and bW>=2 or f=='family'and bW>0 and c.job~=nil
elseif f=='bank'then return c.bank>0
elseif f=='estate'then return a.st.fam and a.st.fam.gen>1
elseif f=='charge'then return q0(c)and(a.Self.is('record')or#(c.sec or{})>0 or a.Rep.get('workers')<0)elseif f=='graft'then return a.Self.is('mayor')or U.sk('law')>=10 or a.Self.trail('honest')>=2
elseif f=='lost'then return true
elseif f=='firm'then
for k,g in ipairs(b.plots)do if G.ownerOf(g)==2 and G.isOpen(b,k)and G.at(b,k).jobs>0 then return true,nil,k end end
elseif f=='fever'then return c.ill or U.sk('med')>0 or a.st.day>=336
elseif f=='vet'then return a.Self.is('veteran')elseif f=='pupil'then return q0(c)and(c.skill>=20 or c.job.tier>=2)elseif f=='vote'then return a.Self.is('mayor')or(c.fame and c.fame[c.town]or 0)>=12 or U.sk('speech')>=10
elseif f=='name'then return a.Self.is('notorious')or a.Rep.get('police')<0 or a.Self.trail('crook')>=2
elseif f=='enemy'then
for C,g in ipairs(c.pp)do if g.town==c.town and g.rs and g.rs.rs>=25 then return true,g end end
end
end
local function zF(i)local b=a.st.towns[i.town]
if i.uid and not bx(i.uid)then return false end
if i.plot then
if not G.isOpen(b,i.plot)or G.at(b,i.plot).id~=i.kind then return false end
if i.firm then return G.ownerOf(b.plots[i.plot])==2 end
return q0(a.st.hero)==i.plot and i.town==a.st.hero.town
end
return true
end
local function hi(c,i,j)c.chapters=c.chapters or{}c.chapters[i.id]={day=a.st.day,result=j,town=i.town}c.arc=nil
c.nextArc=a.st.day+336+a.hash(a.st.seed,a.st.day,i.id)%337
end
function S.tick()local c,v=a.st.hero,a.st.day
if not c or c.dead or c.jail or c.army or a.st.way or am.waiting()>0 then return end
local i=c.arc
if not i then
if v<(c.nextArc or(c.day0 or 0)+84)then return end
local eC=a.hash(a.st.seed,v,311)%S.list.n
for cc=1,S.list.n do
local k=(eC+cc-1)%S.list.n+1
if not(c.chapters and c.chapters[k])then
local t=S.list:get(k)local lT,g,bj=FE(t[1],c)
if lT then
i={id=k,stage=1,score=0,due=v,town=c.town,uid=g and a.Memory.id(g),plot=bj,kind=bj and G.at(a.Hero.town(),bj).id,firm=t[1]=='firm'}c.arc=i
break
end
end
end
if not i then c.nextArc=v+84;return end
end
if v<i.due then return end
if v>i.due+84 or not zF(i)then hi(c,i,4);return end
if i.town==c.town then am.push('chapter',{id=i.id,stage=i.stage,score=i.score,uid=i.uid,route=i.route})end
end
a.on('week',S.tick)local function nx(i,h1)local t=S.list:get(i.id)local qE=h1==2
return{s={qE and 5 or t[4],qE and 11 or 7},sk=qE and'talk'or t[2],g=t[3],p=bx(i.uid),
dom=qE and'social'or'work',d=5+i.stage*3-i.score*4+(i.route==h1 and-3 or 0)}end
local function sj(i,t,j)local c,b=a.st.hero,a.st.towns[i.town]local f,lc=t[1],({1,0,-1})[j]a.Rep.add(t[3],lc*8,true);a.Self.fame(b.id,lc*5)a.Mind.change(c,-lc*10)
if i.plot then
local g=b.plots[i.plot]b.plots[i.plot]=G.setCond(g,a.clamp(G.condOf(g)+lc*2,1,10));G.touch(b)end
if f=='kids'or f=='family'then
for C,e4 in ipairs(a.st.fam.kids)do
if not e4.away then
e4.bond=a.clamp(e4.bond+lc*10,0,100)if j==1 and f=='kids'then e4.lv=math.min(60,(e4.lv or 5)+3)end
end
end
elseif f=='enemy'then
local g=bx(i.uid)if g then
a.Memory.remember(g,j==1 and'kept'or j==2 and'refuse'or'wronged')g.rel=a.clamp(g.rel+lc*20,0,100)if j==1 then a.Memory.feel(g).rs=0 end
end
elseif f=='pupil'and j==1 then
local g=a.Memory.meet(b,18)if g then a.Memory.remember(g,'taught');g.rel=60 end
U.cnt('taught')elseif f=='fever'and j==3 then a.Hero.fx({health=-math.min(6,math.max(0,c.health-1))})elseif f=='charge'then a.Rep.add('workers',lc*6,true)elseif f=='graft'and j==1 then a.pay({b.id,'biz'},{b.id,'gov'},math.min(500,math.max(0,b.biz)),'town')
elseif j==1 and(f=='bank'or f=='estate'or f=='firm')then
local fi=f=='estate'and'folk'or'biz'local K=math.max(0,math.min(b[fi],a.px(350)))a.pay({b.id,fi},'hero',K,'bonus')return' +'..a.money(K)end
return''end
function S.answer(ba,h1)local c=a.st.hero
local i=c.arc
if not i or ba.id~=i.id or ba.stage~=i.stage then return d(-11317)end
if h1==3 or not zF(i)then hi(c,i,4);return d(-11318)end
local t=S.list:get(i.id)
local o=nx(ba,h1)local l,aX,a1=U.roll(o,'chapter'..i.id..'_'..i.stage..'_'..h1)U.learn(o.sk,2)i.score=i.score+(l>=0 and 1 or-1)i.route=h1
if l<=0 then a.Mind.change(c,l==0 and 3 or 6)end
local dD=U.say(l,aX,a1)if i.stage<3 then
i.stage,i.due=i.stage+1,a.st.day+(h1==1 and 14 or 21)
return dD..'\n'..a.F(d(-11319),i.due-a.st.day)end
local j=i.score>=3 and 1 or i.score>=1 and 2 or 3
local bc=a.T(t[11+j])..sj(i,t,j)hi(c,i,j)a.Press.note('life',{'{1}. {2}','{1}. {2}'},0,t[5],t[11+j])
return bc..'\n'..dD
end
local function gd(h1)return{function(i)local t=S.list:get(i.id)local aR=h1==1 and a.T(t[5+i.stage*2])or d(-11320)return aR..' · '..U.word((U.odds(nx(i,h1))))end,function(i)return S.answer(i,h1)end}
end
am.def('chapter',{t=function(i)return a.T(S.list:get(i.id)[5])..' · '..i.stage..'/3'end,who=function(i)return bx(i.uid)end,x=function(i)local at=a.T(S.list:get(i.id)[4+i.stage*2])if i.stage>1 then at=at..' '..(i.score>0 and d(-11321)or i.score<0 and d(-11322)or d(-11323))end
return at
end,o={gd(1),gd(2),{{'2my','2my'},function(i)return S.answer(i,3)end}}})s.screens.chapters=function()local c=a.st.hero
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
local function c3(aR,EM,ct)return{aR,function()s.go(EM,ct)end}end
function ak.rows(e,c,b)
local q,ab,hv=a.st,c.home,a.st.story
local bn=ab and ab.town==b.id
local a0=bn and ab.own and G.condOf(b.plots[ab.plot])local g=a.Plan.get()if hv and not hv.off and not hv.ended and a.Story.def()then
local ih,bN=a.Story.aimText(),a.T(a.Story.def().t)
if hv.id=='rebuild'and hv.ch==1 and not hv.pend then
local j=ab and ab.own and ab.town==hv.home and G.condOf(q.towns[hv.home].plots[ab.plot])or 0
bN=d(-11328)ih=a.F(d(-11329),hv.localSh or 0,j)
end
if hv.id=='rebuild'and hv.ch==1 and not hv.pend then
e[#e+1]={'b',bN,s.link('fate'),ih}else
e[#e+1]={'b',ih and ih~=''and ih or bN,function()s.go(hv.pend and'story'or'fate')end}end
elseif g.target>0 then
e[#e+1]={'b',d(-11330),s.link('budget'),a.money(c.cash+c.bank)..' / '..a.money(g.target)}
else
e[#e+1]={'b',d(-11331),s.link('legacy'),d(-11332)}end
local fK={c.job and d(-919)or d(-5102),function()a.Work.resetTab();s.go('work')end}local mS=c3(bn and d(-11333)or d(-11334),'home')
local ds,kN=fK,mS
if c.ill or c.inj or c.health<40 then ds=c3(d(-4366),'clinic')elseif a.Law.case(a.W.natOf(b))then ds=c3(d(-11335),'law')elseif c.cash<20 and(not c.job or T.can(T.by.shift))then ds=c3(d(-11336),'gigs')
elseif not bn then ds,kN=mS,fK
elseif c.job and not T.can(T.by.shift)then ds={d(-11337),s.action('shift')[3]}elseif c.stock<3 then ds=c3(d(-11338),'cat','food')elseif c.clean<20 then ds=c3(d(-11339),'cat','rest')end
if a0 and a0>0 and a0<10 then kN=c3(d(-11340),'repair',{t=b.id,i=ab.plot})end
e[#e+1]={'g',ds,kN}e[#e+1]={'g',c3(d(-11341),'overview'),c3(d(-11342),'shortcuts')}for C,z in ipairs(c.favs or{})do e[#e+1]=s.action(z)end
e[#e+1]={'bar',d(-457),c.health}e[#e+1]={'bar',d(-11343),c.energy}e[#e+1]={'bar',d(-11344),c.food}e[#e+1]={'bar',d(-11345),c.mood}e[#e+1]={'bar',d(-6473),c.clean}e[#e+1]={'t',a.F(d(-11346),c.stock//2,c.stock,a.money(c.bank))}
e[#e+1]={'g',c3(d(-5058),'week_plan'),c3(d(-6547),'budget')}local E9=bn and not T.can(T.by.sleep_home)and{d(-11347),s.action('sleep_home')[3]}or c3(d(-11348),'home')local kD=c3(d(-11338),'cat','food')
if ds[1]==kD[1]then kD=c3(d(-457),'body')end
e[#e+1]={'g',kD,E9}local CT=ds==mS or kN==mS
local oB=ds==fK or kN==fK
e[#e+1]={'g',CT and c3(d(-3638),'legacy')or c3(d(-11333),'home'),
oB and c3(d(-845),'compare')or c3(d(-919),'work')}end
local yX={{'2nL','2nL'},{'2nM','2nM'},{'00q','00q'},{'2nN','2nN'},{'2nO','2nO'},{'2nP','2nP'}}
local function xA(b)local c=a.st.hero
local ck=a.Civic.scales(b)local l={id=b.id,jobs=0,pay=0,same=0,kin=0,care=ck.care,safe=ck.safe,hospital=G.has(b,'heal2')}local B=c.job
local g7=B and a.Body.jobCraft(G.at(a.st.towns[B.town],B.plot))for C,y in ipairs(aO.vacancies(b))do
if not aO.unfit(y.tier,b,y.plot)then
l.jobs=l.jobs+1
if g7 and g7==a.Body.jobCraft(G.at(b,y.plot))then l.same=l.same+1 end
l.pay=math.max(l.pay,a.Work.weekPay(c,{town=b.id,plot=y.plot,tier=y.tier}))end
end
l.pay=a.Funds.net(b,l.pay)local C,gg=G.rooms(b,c.home)
l.rent=gg
for C,g in ipairs(c.pp)do if(g.kin or g.mate)and g.town==b.id then l.kin=l.kin+1 end end
l.score={l.pay,-(l.rent or 100000000),(l.hospital and 20 or 0)+l.care,l.kin,g7 and l.same or l.jobs,l.safe}return l
end
function ak.compare(hu)if ctx.budget and ctx.budget.extend then pcall(ctx.budget.extend,ctx.budget,20000)end
local bZ={}for C,b in ipairs(a.st.towns)do bZ[#bZ+1]=xA(b)end
table.sort(bZ,function(i,e)if i.score[hu]==e.score[hu]then return i.id<e.id end
return i.score[hu]>e.score[hu]end)return bZ
end
s.screens.compare=function(hu)hu=yX[hu]and hu or 1
local e={{'h',d(-845)}}for k=1,6,2 do
local bz={'g'}for B=k,k+1 do
bz[#bz+1]={B==5 and not a.st.hero.job and d(-11354)or a.T(yX[B]),function()s.stack[#s.stack][2]=B;s.page=1 end,hu==B}end
e[#e+1]=bz
end
e[#e+1]={'s',d(-11355)}for C,l in ipairs(ak.compare(hu))do
local bN=G.name(a.st.towns[l.id])if hu==4 then bN=bN..' · '..l.kin elseif hu==5 then bN=bN..' · '..l.score[5]elseif hu==6 then bN=bN..' · '..l.safe..'/10'end
local sQ=l.jobs..' · '..(l.jobs>0 and a.money(l.pay)or'—')..' · '..(l.rent and a.money(l.rent)or'—')..' · '..l.care..'/10'..(l.hospital and' +'or'')e[#e+1]={'b',bN,function()s.go('city_card',l.id)end,sQ}end
return e
end
s.screens.city_card=function(z)
local b=a.st.towns[z]or aO.town()local l,c=xA(b),a.st.hero
local aF=a.W.reach(c.town)[b.id]local e={{'h',G.name(b)},{'r',d(-11356),tostring(l.jobs)},{'r',d(-11357),c.job and tostring(l.same)or'—'},
{'r',d(-11358),a.money(l.pay)},{'r',d(-11359),l.rent and a.money(l.rent)or'—'},{'r',d(-11360),l.care..'/10'..(l.hospital and d(-11361)or'')},{'r',d(-11353),l.safe..'/10'},{'r',d(-11351),tostring(l.kin)},
{'b',d(-959),function()s.go('local_history',b.id)end},{'b',d(-11362),function()s.mapAt(b)end}}if b.id==c.town then e[#e+1]={'b',d(-919),function()a.Work.resetTab();s.go('work')end}elseif aF then e[#e+1]={'b',d(-11363),function()s.go('trip',b.id)end,a.span(aF)}end
return e
end
s.dealsMore[#s.dealsMore+1]={{'0DD','0DD'},'compare'}end
do
local a=Sim
local s,d,T,aO,G,ao=a.U,a.L,a.A,a.Hero,a.Town,a.money
local af={}a.Funds=af
local cW={{'2na','2na'},{'2nb','2nb'},{'2nc','2nc'},
{'077','077'},{'2nd','2nd'},{'2ne','2ne'},{'2nf','2nf'},{'2ng','2ng'},{'2nh','2nh'},{'2ni','2ni'},{'2nj','2nj'},{'1DM','1DM'},{'2nk','2nk'},{'2nl','2nl'},{'2nm','2nm'},{'2nn','2nn'}
}local li={living=15,hobby=16,biz=13,wages=13,loan=14,interest=14,debt=14,buy_food=4,meal=4,dine=4,snack=4,coffee=4,rent=5,keep=5,fuel=5,house=5,repair=5,doctor=6,ward=6,medicine=6,exam=6,cast=6,cure=6,calldoc=6,medical=6,go=7,trip=7,fare=7,ride=7,tax=8,state=8,estate=8,study=9,enrol=9,project=10,build=10,land=10}
function af.record(q,fi,nF,K,aN)local lb,r4=fi=='hero'or fi=='bank',nF=='hero'or nF=='bank'local c=q.hero
if not c or lb==r4 or not c.accounts then return end
if a.Bio and aN~='estate'then a.Bio.record(c,lb,K)end
local k=q.day%28+1
local aI=c.accounts[k]
if not aI or aI[1]~=q.day then aI={q.day};c.accounts[k]=aI end
local f=lb and(li[aN]or 11)or aN=='gig'and 12 or(aN=='wages'or aN=='bonus'or aN=='salary')and 1
or(aN=='profit'or aN=='biz'or aN=='dividend')and 2 or 3
aI[f+1]=(aI[f+1]or 0)+(lb and-K or K)
end
local function mv(q)local c=q.hero
if not c.accounts then c.accounts,c.booksFrom={},q.day end
q.level=q.level or 2
end
a.on('begin',function()mv(a.st)end)a.on('load',mv)function af.total()local q,bZ,fh=a.st,{},0
for C,l in pairs(q.hero.accounts or{})do
if l[1]>q.day-28 and l[1]<=q.day then
for k=1,#cW do
local y=l[k+1]or 0
bZ[k],fh=(bZ[k]or 0)+y,fh+y
end
end
end
return fh,bZ
end
function af.signed(j)return(j>0 and'+'or'')..ao(j)end
function af.net(b,fe)local Dg,Ff=aO.tax(b,fe)return fe-Dg-Ff
end
function af.forecast(dH)dH=dH or 1
local c,q,aL=a.st.hero,a.st,aO.town()local B,ab=c.job,c.home
local gg,cr,kD,fe,mY=0,0,0,0,0
if ab then
local b=q.towns[ab.town]local f=G.at(b,ab.plot)if f then
if ab.rent then gg=G.rentAt(b,ab.plot)end
if ab.flat then gg=gg+T.flatFee(b,ab.plot,ab.flat)end
if b==aL then cr=a.winter()and 70 or 40 end
cr=cr+a.Life.fuel(c)end
end
local tY=a.Plan.market(aL)local gH,ll=c.stock,c.food
local aA,cg=0,B and B.due or 0
local iz=B and{town=B.town,plot=B.plot,tier=B.tier,plus=B.plus,wn=B.wn or 0}
for v=0,dH*7-1 do
if B and v>0 and(q.day+v)%7==0 then iz.wn=0 end
if B and B.town==aL.id and not c.ill and(q.day+v)%7<6 and(v>0 or not T.can(T.by.shift))then
cg=cg+a.Work.shiftPay(c,iz)iz.wn=iz.wn+1
mY=mY+1
ll=math.max(0,ll-10)
end
if B and(q.day+v)%7==5 then
aA=aA+af.net(q.towns[B.town],cg)fe,cg=fe+cg,0
end
if gH<3 and tY then kD=kD+T.costOf(T.by.buy_food,aL,tY);gH=gH+14 end
for C=1,2 do if ll<=75 and gH>0 then ll=math.min(100,ll+35);gH=gH-1 end end
ll=math.max(0,ll-40)end
if not B and c.mayor and q.civ and q.civ.of then
local o=q.towns[q.civ.of.c]fe=math.min(dH*a.Civic.salary(o),math.max(0,o.gov))aA=fe
end
local xn=dH*a.Living.quote()gg,cr=gg*dH,cr*dH
return{living=xn,pay=aA,shifts=mY,rent=gg+cr,food=kD,net=aA-gg-cr-kD-xn,
short=not tY and gH<3,tax=fe-aA}end
s.screens.budget=function()local q,c=a.st,a.st.hero
local j=math.min(28,q.day-(c.booksFrom or q.day)+1)local fh,bZ=af.total()local e={{'h',d(-11378)},{'r',d(-11379),ao(c.cash)},
{'r',d(-11380),ao(c.bank)},{'r',d(-11381),ao((c.debt or 0)+a.Money.owed())},{'t',a.F(d(-11382),j,af.signed(fh))}}local gb=af.forecast(4)local g6=a.Money.service(4)e[#e+1]={'r',d(-11383),af.signed(gb.net-g6)}
e[#e+1]={'b',d(-11384),s.link('bank'),ao(g6)}e[#e+1]={'s',d(-11385)}
e[#e+1]={'b',d(-5096),s.link('living'),ao(a.Living.quote())}for k,ai in ipairs(cW)do
if bZ[k]and bZ[k]~=0 then e[#e+1]={'r',a.T(ai),af.signed(bZ[k])}end
end
e[#e+1]={'s',d(-11386)}local g=a.Plan.get()if g.target>0 then
local bo=math.max(0,g.target-c.cash-c.bank)e[#e+1]={'r',d(-11387),ao(bo)}if bo>0 and fh>0 and j>=7 then
local b1=math.ceil(bo/fh*j)e[#e+1]={'s',a.F(d(-11388),b1)}end
end
e[#e+1]={'g',{d(-11389),a.Plan.target},{d(-5058),s.link('week_plan')}}
e[#e+1]={'g',{d(-39),s.link('bank')},{d(-11390),s.link('estates')}}return e
end
s.dealsMore[#s.dealsMore+1]={{'2no','2no'},'budget'}end
do
local a=Sim
local s,d,af=a.U,a.L,a.Family
local S={}a.Household=S
local t_={{{'2n-','2n-'},2,-3,2,{'2o0','2o0'}},{{'2o1','2o1'},5,6,0,{'2o2','2o2'}},{{'2o3','2o3'},3,2,1,{'2o4','2o4'}},
{{'2o5','2o5'},4,-5,3,{'2o6','2o6'}},{{'2o7','2o7'},1,-6,0,{'2o8','2o8'}}}function S.style(f)return f.style and a.T(t_[f.style][1])or d(-11401)
end
function S.grow(f)local t=t_[f.style]if not t or f.away or af.age(f)>=18 or(f.review or 0)>a.st.day then return end
f.review=a.st.day+336
f.bond=a.clamp(f.bond+t[3],0,100)f.lv=math.min(60,(f.lv or 5)+t[4])if af.age(f)>=4 then af.lift(f,t[2])end
a.Mind.change(a.st.hero,f.style==2 and 6 or f.style==5 and-6 or 0)
end
a.on('week',function()local q=a.st
if q.fam and not q.hero.dead then for C,f in ipairs(q.fam.kids)do S.grow(f)end end
end)s.screens.parenting=function(k)local f=a.st.fam and a.st.fam.kids[k]local e={{'h',d(-3656)}}if not f or f.away or af.age(f)>=18 then return e end
e[#e+1]={'r',af.kidName(f),S.style(f)}e[#e+1]={'s',d(-11402)}if f.review then e[#e+1]={'r',d(-11403),tostring(math.max(0,(f.review-a.st.day+6)//7))}end
for j,t in ipairs(t_)do
e[#e+1]={'b',a.T(t[1]),function()if f.style~=j then f.style,f.review=j,a.st.day+336 end
a.save();s.back()end,a.T(t[5])}end
e[#e+1]={'b',d(-11404),function()f.style,f.review=nil,nil;a.save();s.back()end}
return e
end
local function uj(r,k,p)if not r then return 0 end
if k=='sp'and(not p or not p.uid or p.uid~=r.partner)then return 0 end
return r[k]or 0
end
function S.share(k)local r,p=a.st.hero.testament,af.mate()local e1=0
if r then for C,z in ipairs(af.heirs())do e1=e1+uj(r,z,p)end end
if e1==0 then return 1,1 end
return uj(r,k,p),e1
end
function S.split(c,aL,j,v)if j==v then return end
local function jc(y)return y-(y//v*j+(y%v)*j//v)end
a.pay('hero',{aL,'folk'},jc(c.cash),'estate')a.pay('bank',{aL,'folk'},jc(c.bank),'estate')
end
s.screens.testament=function()local c,p=a.st.hero,af.mate()local Q=af.heirs()local e={{'h',d(-3639)},{'t',d(-11405)}}if Q[1]=='far'then e[#e+1]={'s',d(-11406)};return e end
e[#e+1]={'s',d(-11407)}for C,z in ipairs(Q)do
local aR=z=='sp'and a.People.name(p)or af.kidName(a.st.fam.kids[z])..' · '..af.age(a.st.fam.kids[z])local r=uj(c.testament,z,p)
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
local function l7(q,I,sS,gz)
local Q=q[I]or{}q[I]=Q
if#Q>=gz then table.remove(Q,1)end
Q[#Q+1]=sS
end
local kC={honest={'2oJ','2oJ'},crook={'2oK','2oK'},kind={'2oL','2oL'},cruel={'2oM','2oM'},brave={'2oN','2oN'},coward={'2oO','2oO'},generous={'2oP','2oP'},greedy={'2oQ','2oQ'},
diligent={'2oR','2oR'},lazy={'2oS','2oS'},careful={'2oT','2oT'},reckless={'2oU','2oU'},loyal={'2oV','2oV'},faithless={'2oW','2oW'},modest={'2oX','2oX'},vain={'2oY','2oY'}}
function S.deed(c,f,j)l7(c,'acts',{day=a.st.day,town=c.town,k=f,n=j},12)end
s.screens.deeds=function()local c=a.st.hero
local e={{'h',d(-11066)},{'s',d(-11427)}}for C,f in ipairs({'honest','crook','kind','cruel','brave','coward','generous','greedy','diligent','lazy','careful','reckless','loyal','faithless','modest','vain'})do
local j=a.Self.trail(f)if j>0 then e[#e+1]={'r',a.T(kC[f]),'+'..j}end
end
local kf=c.acts or{}for k=#kf,1,-1 do
local i=kf[k]e[#e+1]={'s',(a.st.y0+i.day//336)..' · '..G.name(a.st.towns[i.town])..' · '..a.T(kC[i.k])..' '..((i.n>0 and'+'or'')..i.n)}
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
end)local s2={{'0GK','0GK'},{'0GL','0GL'},{'0GM','0GM'}}s.bare.mortality=true
s.screens.mortality=function()local c=a.st.hero
local v,t=c.dead,c.exposure or{}local e={{'h',aO.name(c)},{'r',d(-1047),a.T(s2[a.st.level or 2])},{'r',d(-11428),tostring(v and v.age or aO.age())},{'r',d(-11429),tostring(c.shifts)}}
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
local function qD(v)return{v.clean,v.care,v.safe}end
local function qp(b)return{day=a.st.day,who=aO.name(),town=b.id}end
function S.project(b,z,hC,al)local l=qp(b)l.id,l.cost,l.base,l.after,l.pop=z,al,qD(hC),qD(a.Civic.scales(b)),G.pop(b)l7(b,'chron',l,8)l7(a.st,'sites',{town=b.id,who=l.who,day=l.day,id=z},32)
end
function S.site(b,k,f)local c=a.st.hero;c.built=(c.built or 0)+1
local l=qp(b)l.kind,l.plot=f.id,k
l7(a.st,'sites',l,32)end
function S.dispatch(l)l7(a.st,'reports',l,12)end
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
l.follow,l.people,l.elapsed=qD(a.Civic.scales(b)),G.pop(b),q.day-l.day
S.dispatch({day=q.day,town=b.id,id=l.id,who=l.who,elapsed=l.elapsed,pop=l.pop,people=l.people,after=l.after,follow=l.follow})
a.Press.note('life',{'2om','2om'},
0,G.pair(b),a.Civic.projectName(l.id),l.who,l.elapsed,l.pop,l.people,table.concat(l.follow,' / '))end
end
end
end
end
a.on('week',S.anniversary)local function cU(l)return a.st.y0+l.day//336 end
s.screens.local_history=function(z)local b=a.st.towns[z]or aO.town()
local e={{'h',G.name(b)},{'s',d(-11441)},{'r',d(-11442),table.concat(qD(a.Civic.scales(b)),' / ')},{'r',d(-11443),tostring(G.pop(b))}}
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
l7(a.st,'heritage',{who=aO.name(ay),person=not ay.name and ay.n and{n=ay.n,s=ay.s,f=ay.sex==2}or nil,day=v.day,age=v.age,town=v.town,cause=v.cause,cash=ay.cash+ay.bank,shifts=ay.shifts,rank=a.Self.class(ay),debt=ay.debt},16)
c.debt=ay.debt
local j=0
for C,g in ipairs(ay.pp)do
local A=a.Memory.last(g)if A and not g.kin and not g.mate and g.age+dg<80 and j<3 and#c.pp<a.People.MAX()then
local i6=false
for C,p in ipairs(c.pp)do if p==g then i6=true end end
if not i6 then
g.age,g.rel,g.last=g.age+dg,A.k=='refuse'and 8 or 40,a.st.day
A.family=true
c.pp[#c.pp+1]=g
j=j+1
end
end
end
end
local yo={{'2ov','2ov'},{'2ow','2ow'},{'2ox','2ox'},{'2oy','2oy'},{'2oz','2oz'}}s.screens.legacy=function()local q,c,b=a.st,a.st.hero,aO.town()local e={{'h',d(-9000)},{'r',aO.name(),a.T(yo[a.Self.class(c)])},
{'g',{d(-11454),s.link('clan')},{d(-11390),s.link('estates')}},{'g',{d(-829),function()s.go('project',{t=b.id,home=true,who='hero'})end},{d(-11455),a.Plan.target}}}e[#e+1]={'b',d(-978),s.link('deeds')}
if(c.debt or 0)>0 then e[#e+1]={'b',d(-11456),s.link('fate'),a.money(c.debt)}end
local w_=q.heritage or{}for k=#w_,1,-1 do
local l=w_[k]e[#e+1]={'t',(l.person and a.People.name(l.person)or l.who)..' · '..cU(l)..' · '..a.years(l.age)..' · '..fA(l.cause)}
e[#e+1]={'r',a.T(yo[l.rank]),a.money(l.cash)..' · '..l.shifts..d(-1303)}end
e[#e+1]={'b',d(-959),function()s.go('local_history',b.id)end,G.name(b)}local qz=q.sites or{}for k=#qz,1,-1 do
local l=qz[k]
local sS=l.id and a.Civic.projectName(l.id)or a.T(a.K.list[a.K.by[l.kind]].name)..' №'..l.plot
e[#e+1]={'b',cU(l)..' · '..sS,function()s.go('local_history',l.town)end,G.name(q.towns[l.town])}end
return e
end
s.dealsMore[#s.dealsMore+1]={{'2Ce','2Ce'},'legacy'}
end
do
local a=Sim
local d,s,aO=a.L,a.U,a.Hero
local cf={}a.Living=cf
local pQ={{{'2p1','2p1'},35,{'2p2','2p2'}},{{'2p3','2p3'},20,{'2p4','2p4'}},{{'2p5','2p5'},30,{'2p6','2p6'}},
{{'2p7','2p7'},42,{'2p8','2p8'}},{{'2p9','2p9'},24,{'2pA','2pA'}},{{'2pB','2pB'},48,{'2pC','2pC'}},{{'2pD','2pD'},25,{'2pE','2pE'}},
{{'2pF','2pF'},65,{'2pG','2pG'}}}local function sk(c,k)if k==6 then
for C,f in ipairs(a.st.fam and a.st.fam.kids or{})do
if not f.away and a.st.day-f.b>=6*336 and a.st.day-f.b<18*336 then return true end
end
return false
end
return k~=3 and k~=8 or c.home and c.home.town==c.town
end
local function cN(k,j)return a.px(pQ[k][2]*(j==2 and 3 or j))end
function cf.quote()local c,K=a.st.hero,0
if c.living and not(c.jail or c.army or a.st.way)then
for k in ipairs(pQ)do if sk(c,k)then K=K+cN(k,c.living[k]or 0)end end
end
return K
end
function cf.fare(j)local c=a.st.hero
if a.Press.active('motors',c.town)then j=j*9//10 end
return j-((c.passEnd or 0)>a.st.day and j*(c.discount or 0)//10 or 0)end
function cf.week()local c,v=a.st.hero,a.st.day
if not c or c.dead or c.jail or c.army or a.st.way or not c.living or c.billed==v then return end
c.billed,c.skipped,c.spent,c.unpaidLiving=v,0,0,nil
for k in ipairs(pQ)do
local j=c.living[k]or 0
if j>0 and sk(c,k)then
local K=cN(k,j)if c.cash-K<(c.plan and c.plan.floor or 0)then
c.skipped=c.skipped+1;c.unpaidLiving=true
else
a.pay('hero',{c.town,'biz'},K,'living')
c.spent=c.spent+K
if k==1 then c.stock=c.stock+2*j;aO.fx({mood=2*j})elseif k==2 then c.dress=math.min(100,(c.dress or 0)+12*j)elseif k==3 then aO.fx({clean=15*j});a.Mind.change(c,-4*j)elseif k==4 then aO.fx({health=2*j})elseif k==5 then aO.fx({mood=5*j});a.Mind.change(c,-9*j)
elseif k==6 then
for C,f in ipairs(a.st.fam.kids)do
if not f.away and v-f.b>=6*336 and v-f.b<18*336 then
f.lessons=(f.lessons or 0)+j
if f.lessons>=4 then f.lessons=f.lessons-4;f.lv=math.min(60,(f.lv or 5)+1)end
end
end
elseif k==7 then c.discount,c.passEnd=j,v+7
else aO.fx({energy=10*j});a.Mind.change(c,-4*j,-5*j)end
end
end
end
end
a.on('week',cf.week)s.screens.living=function()local c=a.st.hero
local e={{'h',d(-5096)},{'r',d(-11473),a.money(cf.quote())},{'s',d(-11474)}}
if c.billed then e[#e+1]={'s',a.F(d(-11475),a.money(c.spent),c.skipped)}end
for k,t in ipairs(pQ)do
local j=c.living and c.living[k]or 0
local aR=j==0 and d(-11476)or(j==1 and'+'or'++')..' '..a.money(cN(k,j))
e[#e+1]={'b',a.T(t[1])..' · '..aR,function()c.living=c.living or{};c.living[k]=(j+1)%3
end,a.T(t[3]),j==0 and not sk(c,k)and(k==6 and d(-11477)or d(-11478))or nil}
end
e[#e+1]={'b',d(-11479),function()c.living=nil;c.unpaidLiving=nil;a.save()end}e[#e+1]={'b',d(-1021),function()a.save();s.back()end}return e
end
s.dealsMore[#s.dealsMore+1]={{'1Fe','1Fe'},'living'}
end
do
local a=Sim
local s,d,_,T,G=a.U,a.L,a.People,a.A,a.Town
local V,L,N=a.clamp,math.min,math.max
local S={}a.Memory=S
local aG={assisted={{'2pO','2pO'},38,{gr=4,tr=3}},studyGroup={{'2pP','2pP'},40,{tr=6,rp=6}},
guide={{'2pQ','2pQ'},65,{tr=8,rp=5}},partners={{'2pR','2pR'},80,{tr=15,rp=10}},help={{'2pS','2pS'},60,{gr=20,tr=5}},loan={{'2pT','2pT'},50,{gr=10}},paid={{'2pU','2pU'},40,{tr=15}},refuse={{'2pV','2pV'},50,{rs=15,tr=-5}},
doctor={{'14E','14E'},70,{gr=15,rp=5}},saved={{'2pW','2pW'},95,{gr=40,rp=20,tr=10}},betray={{'2oW','2oW'},90,{rs=40,tr=-30}},threat={{'2pX','2pX'},70,{fe=30,rs=15}},study={{'2pY','2pY'},90,{gr=35,rp=10,tr=10}},taught={{'2pZ','2pZ'},80,{gr=20,rp=20}},
witness={{'2pa','2pa'},90,{rp=-20,fe=10}},wronged={{'2pb','2pb'},70,{rs=25}},stood={{'2pc','2pc'},75,{gr=20,rp=15,tr=10}},rescue={{'2pd','2pd'},70,{gr=20,rp=10}},
kept={{'2pe','2pe'},60,{tr=15,gr=5}},broke={{'2pf','2pf'},70,{tr=-25,rs=20}},}S.KIND=aG
local function aR(f)return aG[f]and aG[f][1]or{'?','?'}end
function S.last(g)return g.mem and g.mem[#g.mem]end
a.on('load',function(q)for C,g in ipairs(q.hero.pp)do
local ay=g.memory
if ay then
local A=S.last(g)if not g.mem and ay.kind and ay.day then
local t=aG[ay.kind]A={k=ay.kind,d=ay.day,w=t and t[2]or 50}g.mem={A}end
if A and A.k==ay.kind and A.d==ay.day then
if ay.used then A.u=A.k=='refuse'and'peace'or'ref'end
A.cold,A.family=ay.cold,ay.family
end
g.memory=nil
end
end
end)function S.feel(g)if not g.rs then g.rs={tr=(g.rel or 10)//2,rp=20,fe=0,gr=0,rs=0}end
return g.rs
end
function S.remember(g,M,r)local t=aG[M]g.mem=g.mem or{}local A={k=M,d=a.st.day,w=r or(t and t[2])or 50}
if#g.mem>=5 then
local dN=1
for k,h in ipairs(g.mem)do if h.w<g.mem[dN].w then dN=k end end
table.remove(g.mem,dN)end
g.mem[#g.mem+1]=A
local x=S.feel(g)for f,j in pairs(t and t[3]or{})do x[f]=V((x[f]or 0)+j,0,100)end
return A
end
local function i6(c,g)for C,p in ipairs(c.pp)do if g==p then return true end end
end
T.register('help_friend','people',{'2pg','2pg'},{mins=30,test=function(c,b,k,g)if not i6(c,g)or g.town~=b.id then return d(-11499)end
if(g.helpDay or-336)+336>a.st.day then return d(-11500)end
if c.cash<200 then return d(-11501)end
end,run=function(c,b,k,g)a.pay('hero',{b.id,'folk'},200,'gift')g.rel,g.last,g.helpDay=math.min(100,g.rel+12),a.st.day,a.st.day
S.remember(g,'help')a.Self.deed('generous');a.Self.mark('loyal')
return _.name(g)..d(-11502)end})T.register('pay_school','people',{'2pl','2pl'},{mins=30,test=function(c,b,k,g)if not i6(c,g)or g.town~=b.id then return d(-11499)end
if g.age>17 or g.kin then return d(-11504)end
if g.edu then return d(-11505)end
if c.cash<4000 then return d(-11506)end
end,run=function(c,b,k,g)
a.pay('hero',{b.id,'gov'},4000,'gift')g.edu,g.rel,g.last=1,L(100,g.rel+20),a.st.day
S.remember(g,'study')a.Self.deed('generous');a.Rep.add('intel',5,true);a.Rep.add('church',3)return _.name(g)..d(-11507)
end})function S.atPlot(b,bj)local j=0
for C,g in ipairs(a.st.hero.pp)do
if g.town==b.id and g.work==bj and not g.kin then
local x=S.feel(g)if x.rs>=30 and x.rs>x.gr then j=j-25 elseif x.gr>=30 or x.tr>=50 then j=j+15 end
end
end
return j
end
local function bc(...)a.Press.note('life',...)end
local function DI(c)return a.Self.class(c)<=2 end
function S.week()local q,c=a.st,a.st.hero
for C,g in ipairs(c.pp)do
local A=S.last(g)if A and not A.u and q.day-A.d>=28 then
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
elseif DI(c)and A.w>=60 and b.folk>=50 then
A.u=true
local j=L(2000,(b.folk or 0)//50)if j>0 then a.pay({b.id,'folk'},'hero',j,'gift');bc({'2ps','2ps'},0,_.full(g),a.money(j))end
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
a.on('week',S.week)local rd={'hospital','clinic','school','university','offices','paper','court'}a.on('year',function()local q,c=a.st,a.st.hero
if not c or c.dead then return end
for C,g in ipairs(c.pp)do
local O=g.mem
if O then
for k=#O,1,-1 do
local A=O[k]
if A.w<90 then A.w=A.w-5 end
if A.w<60 and q.day-A.d>3*336 or A.w<=0 then table.remove(O,k)end
end
end
local x=g.rs
if x then x.fe=N(0,x.fe-3);x.rs=N(0,x.rs-2)end
local b=q.towns[g.town]if g.edu==1 and g.age>=21 and b then
for C,z in ipairs(rd)do
local bj
for k=1,#b.plots do local f=G.isOpen(b,k)and G.at(b,k);if f and f.id==z then bj=k;break end end
if bj then
g.edu,g.work=2,bj
bc({'2pv','2pv'},0,_.full(g),G.at(b,bj).name,G.pair(b))break
end
end
end
end
end)local BI=_.chance
function _.chance(b,k,aX,nV)local g=BI(b,k,aX,nV)local u=g and a.Rep.at(b,g.work)if u then g.rel=V(g.rel+a.Rep.get(u)//10,0,100)end
return g
end
function S.meet(b,be)local Q={}for k=1,#b.plots do
local f=G.isOpen(b,k)and G.at(b,k)
if f and f.cap>0 then Q[#Q+1]=k end
end
if#Q==0 then return end
local g
for Gd=1,6 do
g=_.chance(b,Q[a.rnd(#Q)],100,true)if g then break end
end
if g and be then g.age=be;if be<18 then g.work=0 end end
return g
end
local z7={{'tr',{'1UT','1UT'}},{'rp',{'1my','1my'}},{'gr',{'2pw','2pw'}},{'fe',{'2px','2px'}},{'rs',{'2py','2py'}}}
local function DC(j)return j>=70 and d(-11517)or j>=40 and d(-11518)or j>=15 and d(-11519)or d(-3964)end
s.personMore[#s.personMore+1]=function(e,g)if g.rs then
for C,v in ipairs(z7)do
local j=g.rs[v[1]]or 0
if j>=15 then e[#e+1]={'r',a.T(v[2]),DC(j)}end
end
end
if g.mem and#g.mem>0 then
e[#e+1]={'s',d(-11520)}for C,A in ipairs(g.mem)do e[#e+1]={'t',(a.st.y0+A.d//336)..' · '..a.T(aR(A.k))..(A.u and d(-11521)or'')}end
end
local A=S.last(g)if A then
if A.family then e[#e+1]={'s',d(-11522)}end
if A.k=='refuse'then
e[#e+1]={'s',A.u=='peace'and d(-11523)or d(-11524)}
elseif A.u=='ref'then e[#e+1]={'s',d(-11525)}end
end
if g.town==a.st.hero.town then
e[#e+1]=s.action('help_friend',nil,g,nil,d(-11526))if g.age<=17 and not g.kin and not g.edu then e[#e+1]=s.action('pay_school',nil,g,nil,d(-11527))end
end
end
function S.id(g)local q=a.st
if not g.uid then q.personId=(q.personId or 0)+1;g.uid=q.personId end
return g.uid
end
function S.protected(g)local c=a.st.hero
if g.uid and c.inc then
for C,i in ipairs(c.inc.wait)do if i.uid==g.uid then return true end end
end
if g.uid and(g.uid==c.pupil or g.uid==c.mentor or g.grad and not g.grad.result)then return true end
for C,A in ipairs(g.mem or{})do if A.w>=80 then return true end end
for C,D in ipairs(c.prom or{})do if a.Secret.find(D.w)==g then return true end end
for C,D in ipairs(c.sec or{})do if not D.pub and a.Secret.find(D.w)==g then return true end end
for C,j1 in pairs(c.job and c.job.team or{})do if j1==g.uid then return true end end
return c.arc and c.arc.uid and c.arc.uid==g.uid
end
end
do
local a=Sim
local s,d,T,aO,U=a.U,a.L,a.A,a.Hero,a.Check
local S={}a.Mind=S
function S.change(c,m,e)local i,H=c.stress or 0,c.burnout or 0
c.stress,c.burnout=a.clamp(i+m,0,100),a.clamp(H+(e or 0),0,100)if i<80 and c.stress>=80 or H<60 and c.burnout>=60 then c.strain=true end
if c.stress<80 and c.burnout<60 then c.strain=nil end
end
function S.night(cZ)local q,c=a.st,a.st.hero
if not c or c.dead or c.mindDay==q.day then return end
c.mindDay=q.day
local fv=c.workDay==q.day-1
local mG=q.wk and q.wk.tempo or 2
local v=fv and(mG==3 and 7 or mG==1 and-2 or 1)or-8
if c.ill then v=v+3 end
if c.food<25 then v=v+3 end
if cZ=='street'then v=v+4 end
if c.jail then v=v+6 end
if v>1 then v=math.max(1,v-a.clamp(U.q(13),-2,2))end
local CO=(c.stress or 0)>=65
S.change(c,v,not fv and-5 or CO and 3 or-1)if c.burnout>=60 then c.energy=math.max(0,c.energy-8)end
if c.stress>=80 then aO.fx({mood=-2})end
end
a.on('night',S.night)T.register('quiet','leisure',{'2q8','2q8'},{mins=120,once=true,run=function(c)S.change(c,-16,-5);aO.fx({mood=5,energy=10})return d(-11529)
end})local Q={{{'0cH','0cH'},'surv',2,9,9},{{'2qA','2qA'},'shoot',9,6,3},{{'2qB','2qB'},'mind',0,6,4},{{'2qC','2qC'},'fight',0,7,2},{{'1uY','1uY'},'speech',4,10,5},{{'2qD','2qD'},'probe',6,10,9},{{'2qE','2qE'},'probe',8,8,3},{{'2qF','2qF'},'trade',10,7,6},
{{'2qG','2qG'},'surv',3,9,2},{{'2qH','2qH'},'speech',1,8,4},{{'2qI','2qI'},'drive',0,10,9}}S.list=Q
local function al(t)return a.px(t[3])end
local function aE(c,b,k,j)local t=Q[j]if not t then return d(-11539)end
if j==11 and(c.town==(c.startTown or c.born)or c.visited and c.visited[c.town])then
return d(-11540)end
if j==1 and a.W.around(b,'w')==0 then return d(-11541)end
if j==2 and a.W.around(b,'f')==0 then return d(-11542)end
if j==7 and a.year()<1888 then return d(-11543)end
if j==9 and not(c.home and c.home.town==b.id)then return d(-11544)end
if c.cash<al(t)then return d(-11545)end
end
T.register('hobby','leisure',{'2qQ','2qQ'},{mins=60,tire=5,once=true,test=aE,run=function(c,b,k,j)local t=Q[j]if al(t)>0 then a.pay('hero',{b.id,'biz'},al(t),'hobby')end
c.hobbies=c.hobbies or{}local bW=(c.hobbies[j]or 0)+1
c.hobbies[j]=bW
if j==11 then
c.visited=c.visited or{};c.visited[b.id]=true
a.Archive.keep(6)local g=a.Memory.meet(b,20+a.rnd(35))if g then g.rel=math.max(20,g.rel)end
end
S.change(c,-t[4],-1)aO.fx({mood=4})
local ku=U.learn(t[2],2)local dD=a.T(t[1])..' · '..a.T(U.SK[U.SKBY[t[2]]][2])..' +'..ku
if bW%5==0 then
local l,aX,a1=U.roll({s={t[5],6},sk=t[2],d=5},'hobby'..j)if l>=0 then
if j==1 or j==2 or j==9 then
c.stock=c.stock+3;dD=dD..d(-11547)
elseif j==4 then aO.fx({health=3});dD=dD..d(-11548)elseif j==3 or j==8 then
local g=a.Memory.meet(b,18+a.rnd(40))if g then g.rel=25;dD=dD..' · '..a.People.name(g)end
else
a.Self.fame(b.id,2);a.Rep.add(j==7 and'press'or'intel',2,true)
dD=dD..d(-11549)end
end
dD=dD..'\n'..U.say(l,aX,a1)end
return dD
end})function S.rows(e,c)e[#e+1]={'bar',d(-301),c.stress or 0,c.stress or 0}e[#e+1]={'bar',d(-302),c.burnout or 0,c.burnout or 0}
end
s.screens.leisure=function()local c=a.st.hero
local e={{'h',d(-11550)}}S.rows(e,c)e[#e+1]={'s',d(-11551)}
e[#e+1]=s.action('quiet')for k,t in ipairs(Q)do
e[#e+1]={'b',a.T(t[1])..(c.favorite==k and' *'or''),function()s.go('pastime',k)end,a.T(U.SK[U.SKBY[t[2]]][2])..' · '..(c.hobbies and c.hobbies[k]or 0)}end
return e
end
s.screens.pastime=function(j)j=Q[j]and j or 1
local c,t=a.st.hero,Q[j]local e={{'h',a.T(t[1])},{'r',d(-11552),a.money(al(t))},{'r',d(-301),'-'..t[4]},{'r',a.T(U.SK[U.SKBY[t[2]]][2]),tostring(U.sk(t[2]))},{'t',d(-11553)},
s.action('hobby',nil,j),{'b',c.favorite==j and d(-11554)or d(-11555),function()c.favorite=j;a.save()end},{'b',d(-11556),s.link('schedule')}}return e
end
s.dealsMore[#s.dealsMore+1]={{'2nn','2nn'},'leisure'}
end
do
local a=Sim
local s,d,T,E,w=a.U,a.L,a.A,a.Hero,a.Town
local _={}a.Plan=_
local xE={{{'1FZ','1FZ'},{'2qb','2qb'}},{{'2qc','2qc'},{'2qd','2qd'}},
{{'2n2','2n2'},{'2qe','2qe'}},{{'0FC','0FC'},{'2qf','2qf'}},
{{'079','079'},{'2qg','2qg'}},{{'07A','07A'},{'2qh','2qh'}},{{'2qi','2qi'},{'2qj','2qj'}},
{{'2qk','2qk'},{'2ql','2ql'}},{{'2nn','2nn'},{'2qm','2qm'}},}function _.get()
local c=a.st.hero
c.plan=c.plan or{mode=1,days={},floor=0,health=40,target=0,family=true}return c.plan
end
local function bM(g)return g.mode==8 and(g.days[a.weekday()]or 1)or g.mode
end
function _.market(b)local Q=w.find(b,'food')local ds=Q[1]local g=a.st.hero.plan
if not g or bM(g)~=3 then return ds end
for C,k in ipairs(Q)do
if T.costOf(T.by.buy_food,b,k)<T.costOf(T.by.buy_food,b,ds)then ds=k end
end
return ds
end
local function sA(c,aF)if c.energy<15 or a.st.min+aF>a.DAY then return false end
c.energy,a.st.min=c.energy-6,a.st.min+aF
return true
end
function _.evening(c,b)if not c.plan or c.jail or c.army or a.st.way or a.Scene.waiting()>0 then return end
local g,Y=c.plan,a.st.day
if g.done==Y then return end
local A=bM(g)if A==1 then return end
local ag
if A==2 then
if c.job and c.job.town==b.id and sA(c,60)then
local f=w.at(b,c.job.plot)a.Body.gain(a.Body.jobCraft(f),45)if Y%4==0 then c.skill=math.min(100,c.skill+1)end
ag=true
else ag=T.run(T.by.read)end
elseif A==3 then
if a.weekday()==6 then
local K=(c.cash-math.max(500,g.floor))//2
if K>0 then ag=T.run(T.by.put,nil,K)end
end
elseif A==4 then
local x,e4=a.st.fam
for C,f in ipairs(x and x.kids or{})do
if not f.away and(not e4 or f.bond<e4.bond)then e4=f end
end
if e4 and c.home and c.home.town==c.town and sA(c,75)then
e4.bond=math.min(100,e4.bond+3)E.fx({mood=4});ag=true
else
for C,p in ipairs(c.pp)do
if(p.kin or p.mate)and T.run(T.by.talk,nil,p)then ag=true;break end
end
end
elseif A==5 then
ag=T.run(T.by.walk)or T.run(T.by.stroll)if ag and c.food>=40 and c.home and c.home.town==c.town then E.fx({health=1})end
elseif A==6 then
ag=c.course and T.run(T.by['study'..c.course.lv])or T.run(T.by.read)
elseif A==7 then
local x=a.st.biz and a.st.biz.f
for k=1,#b.plots do
local tT=x and x[b.id*1000+k]if tT and w.isOpen(b,k)and w.ownerOf(b.plots[k])==2 and(tT.inspected or-1)<=Y and sA(c,90)then
tT.inspected=Y+7;ag=true;break
end
end
end
if A==9 then
local t=a.Mind.list[c.favorite]if t and c.cash-a.px(t[3])>=g.floor then ag=T.run(T.by.hobby,nil,c.favorite)end
if not ag then ag=T.run(T.by.quiet)end
elseif ag and(A==4 or A==5)then a.Mind.change(c,-6,-1)end
if ag then g.done,g.count=Y,(g.count or 0)+1 end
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
if(g.job or g.mode==2 or bM(g)==2)and(g.search or-1)<=a.st.day then
local b=E.town()for C,y in ipairs(E.vacancies(b))do
if(not c.job or y.tier>c.job.tier)and not E.unfit(y.tier,b,y.plot)and not c.tried[E.vacancyKey(b,y)]then
g.search=a.st.day+7
return d(-11577)end
end
end
if a.Story.check()then return d(-11578)end
end
local function yN(j)local g=_.get()g.target,g.met=j,nil
end
function _.target()s.sum(d(-11389),d(-11579),100000000,d(-11455),yN)
end
local function ai(k)return a.T(xE[k][1])end
local function p7(f,Q)local g=_.get()for k,j in ipairs(Q)do if j==g[f]then g[f]=Q[k%#Q+1];break end end
end
local function ov(f,aR)local g=_.get()return{'b',aR,function()g[f]=not g[f]end,g[f]and d(-11580)or d(-4269)}
end
s.screens.stops=function()local g=_.get()local e={{'h',d(-11581)},{'s',d(-11582)},
{'b',d(-11583),function()p7('health',{40,50,65,80,0})end,tostring(g.health)},{'b',d(-11584),function()p7('floor',{0,100,500,1000,2500,5000})end,a.money(g.floor)},ov('food',d(-11585)),ov('job',d(-11586)),
ov('auto',d(-11587)),ov('quiet',d(-11588)),{'s',d(-11589)},
ov('family',d(-11590)),{'b',d(-11591),_.target,a.money(g.target)}}if g.target>0 then e[#e+1]={'b',d(-11592),function()yN(0)end}end
e[#e+1]={'b',d(-1021),function()a.save();s.back()end}
return e
end
local b1={{'2r9','2r9'},{'2rA','2rA'},{'2rB','2rB'},{'2rC','2rC'},{'2rD','2rD'},{'2rE','2rE'},{'11L','11L'}}s.screens.schedule=function()local g=_.get()local e={{'h',d(-11556)}}
for k=1,8,2 do
local u={'g'}for B=k,k+1 do
u[#u+1]={ai(B),function()g.mode=B;s.page=1 end,g.mode==B}end
e[#e+1]=u
end
e[#e+1]={'g',{ai(9),function()g.mode=9 end,g.mode==9},{d(-11599),s.link('leisure')}}e[#e+1]={'note',a.T(xE[g.mode][2])}
if g.mode==8 then
for k=1,7 do
e[#e+1]={'b',a.T(b1[k]),function()local y=g.days[k]or 1;g.days[k]=y==7 and 9 or y==9 and 1 or y+1 end,ai(g.days[k]or 1)}end
end
e[#e+1]={'b',d(-1021),function()a.save();s.back()end}return e
end
function _.rows(e)e[#e+1]={'g',{d(-11600)..' · '..ai(_.get().mode),s.link('schedule')},
{d(-11601),s.link('stops')}}end
end
do
local a=Sim
local d,s,E,aQ,bb,am=a.L,a.U,a.Hero,a.Self,a.Check,a.Scene
local ar=s.screens
local jv={}a.RPG=jv
jv.LIST=a.data(1649,18,18,nil)local hc
local function aY(i)if not hc then hc={};for k=1,jv.LIST.n do hc[jv.LIST:get(k)[1]]=k end end
local k=i and hc[i.k]return k and jv.LIST:get(k)end
local function CZ()local B=a.st.hero.job
local f=B and a.Town.at(a.st.towns[B.town],B.plot)return f and f.id
end
local function CE(h,ag,bx)if not h then return''end
local c,b=a.st.hero,E.town()local ed=ag and h.mark or h.bmark or h.mark
if ed then aQ.mark(ed)end
local eL=ag and h.sec and not h.secw and h.sec
if not ag and h.sec and not h.bsec then eL=nil end
if eL and a.Secret then a.Secret.add(eL,b.id)end
local l=ag and h.rep or not ag and h.brep
if l then for k=1,#l,2 do a.Rep.add(l[k],l[k+1])end end
if ag and h.cnt then bb.cnt(h.cnt)end
local av,i8=ag and h.who or not ag and h.bwho,ag and h.mem or not ag and h.bmem
if av and i8 and a.Memory then
local g=bx or a.Memory.meet(b,av=='child'and 7+a.rnd(8)or 18+a.rnd(35))
if g then
a.Memory.remember(g,i8)if h.move then for z,p in ipairs(a.st.towns)do if z~=b.id and a.W.natOf(p)==a.W.natOf(b)then g.town,g.work,g.home=z,0,0;break end end end
if ag and h.prom and a.Secret then a.Secret.promise(g,h.prom[1],h.prom[2],h.prom[3])end
if(ag and h.sec and h.secw or not ag and h.bsec)and a.Secret then a.Secret.add(ag and h.sec or h.bsec,b.id,g)end
if not(i8=='betray'or i8=='wronged'or i8=='witness')then g.rel=a.clamp(g.rel+20,0,100)end
return'\n'..a.F(d(-11750),a.People.name(g),g.f and'а'or'')end
end
return''end
local function D0(i)local t=aY(i)if not t then return end
local F={}for k,D in ipairs(t[6])do
local o,h=D[2]~=0 and D[2]or nil,D[7]or{}local aj
if h.prom and#(a.st.hero.prom or{})>=6 then aj=d(-11751)end
if h.job and CZ()~=h.job then aj=d(-11752)end
F[k]={function()local O=a.T(D[1])return o and O..' · '..bb.word((bb.odds(o)))or O
end,function(Ga)local cB,j,a1=1,nil,nil
if o then cB,j,a1=bb.roll(o,'rpg'..i.k..k)end
local ag=cB>=0
local an,at=ag and D[3]or D[5]or D[3],ag and D[4]or D[6]or D[4]
local x={}for f,y in pairs(an or{})do x[f]=y end
if cB==2 then x.fame=(x.fame or 0)+3;x.mood=(x.mood or 0)+5
elseif cB==0 then x.health=(x.health or 0)-4;x.energy=(x.energy or 0)-8
elseif cB==-2 then x.health=(x.health or 0)-6 end
local bx
if ag and h.prom then
if#(a.st.hero.prom or{})>=6 then return d(-11753)end
bx=a.Memory.meet(E.town(),18+a.rnd(35))if not bx then return d(-11754)end
end
local Ec=aQ.apply(x,{why='ill'})local m=a.T(at)..CE(h,ag,bx)local r=aQ.words(Ec)
if r~=''then m=m..'\n'..r end
if o then m=m..'\n'..bb.say(cB,j,a1)end
a.news({'{1}.','{1}.'},a.st.hero.town,t[4])return m
end,can=aj and function()return aj end or nil}end
return F
end
am.def('rpg',setmetatable({t=function(i)local t=aY(i);return t and a.T(t[4])or''end,
x=function(i)local t=aY(i);return t and a.T(t[5])or''end,},{__index=function(C,f)if f~='o'then return end
local p=a.st.scenes
return D0(p and p[1]and p[1].a)end}))function jv.pick()local q=a.st
q.rpg=q.rpg or{next=q.day+20,seen={}}local Q,nb,K={},{},0
for k=1,jv.LIST.n do
local t=jv.LIST:get(k)local ac=q.rpg.seen[t[1]]if not(ac and q.day-ac<1344)and aQ.match(t[2])then
local r=aQ.weight(t[3])if r>0 then Q[#Q+1]=t[1];nb[#nb+1]=r;K=K+r end
end
end
if K<=0 then return end
local l=a.rnd(K)for k,r in ipairs(nb)do l=l-r;if l<=0 then return Q[k]end end
end
a.on('night',function()local q=a.st
local c=q and q.hero
if not c or c.dead or c.jail or c.army or c.health<25 or am.waiting()>0 then return end
q.rpg=q.rpg or{next=q.day+20,seen={}}if q.day<q.rpg.next or q.day-c.day0<20 then return end
q.rpg.next=q.day+50+a.rnd(50)
local f=jv.pick()if f and am.push('rpg',{k=f})then q.rpg.seen[f]=q.day end
end)local An={{'honest','Честность','Honesty','Лживость','Dishonesty'},{'kind','Доброта','Kindness','Жестокость','Cruelty'},{'brave','Смелость','Courage','Трусость','Cowardice'},{'generous','Щедрость','Generosity','Жадность','Greed'},
{'diligent','Трудолюбие','Diligence','Лень','Idleness'},{'careful','Осторожность','Caution','Безрассудство','Recklessness'},{'loyal','Верность','Loyalty','Ненадёжность','Unreliability'},{'modest','Скромность','Modesty','Тщеславие','Vanity'}}
local function yi(y)return(y+4)*10 end
ar.rpg=function()local c=a.st.hero
local e={{'h',d(-11755)},{'s',d(-11756)}}a.Mind.rows(e,c)e[#e+1]={'g',{d(-11757),s.link('biography')},{d(-11758),s.link('schoolmates')}}
e[#e+1]={'b',d(-11550),s.link('leisure')}for k=1,6 do e[#e+1]={'bar',a.T(E.STATS[k][1]),yi(bb.q(k)),bb.q(k)+4}end
e[#e+1]={'s',d(-11759)}for k=7,13 do e[#e+1]={'bar',a.T(bb.SEC[k-6]),yi(bb.q(k)),bb.q(k)+4}end
e[#e+1]={'s',d(-11760)}local dc
for C,O in ipairs(An)do
local y=aQ.trail(O[1])if math.abs(y)>=2 then
dc=true
local ai=y>0 and d(O[2],O[3])or d(O[4],O[5])e[#e+1]={'r',ai,math.abs(y)>=6 and d(-11761)or d(-11762)}
end
end
if not dc then e[#e+1]={'t',d(-11763)}end
e[#e+1]={'b',d(-11764),s.link('perks')}e[#e+1]={'b',d(-11765),s.link('skills')}
e[#e+1]={'b',d(-11766),s.link('rep')}e[#e+1]={'b',d(-11066),s.link('deeds')}return e
end
ar.perks=function()local c=a.st.hero
local e={{'h',d(-11764)},{'t',d(-11767)}}
local b2,g3={},{}for k=1,a.Perks.LIST.n do
local t=a.Perks.LIST:get(k)if c.perks and c.perks[t[1]]then b2[#b2+1]=t else g3[#g3+1]=t end
end
if#b2==0 then e[#e+1]={'s',d(-11768)}end
for C,t in ipairs(b2)do e[#e+1]={'r',a.T(t[2]),t[7]and d(-11769)or''};e[#e+1]={'s',a.T(t[4])}end
e[#e+1]={'s',d(-11770)}for C,t in ipairs(g3)do if not t[7]then e[#e+1]={'t',a.T(t[2])..': '..a.T(t[3])..'.'}end end
return e
end
ar.skills=function()local e={{'h',d(-11765)},{'t',d(-11771)}}
local dc
for C,m in ipairs(bb.SK)do
local y=bb.sk(m[1])if y>0 then dc=true;e[#e+1]={'bar',a.T(m[2]),y};e[#e+1]={'s',bb.level(y)}end
end
if not dc then e[#e+1]={'s',d(-11772)}end
return e
end
ar.rep=function()local e={{'h',d(-11069)},{'t',d(-11773)}}for C,u in ipairs(a.Rep.G)do
e[#e+1]={'r',a.T(a.Rep.NAME[u]),a.Rep.word(a.Rep.get(u))}e[#e+1]={'s',a.T(a.Rep.GIVES[u])}end
return e
end
end
do
local a=Sim
local s,d,T,_,U,G=a.U,a.L,a.A,a.People,a.Check,a.Town
local S={}a.School=S
local function Df(c,g)if g and g.town==c.town then for C,p in ipairs(c.pp)do if g==p then return true end end end
end
local function eJ(g)local b=a.st.towns[g.town]if not g.work or g.work<=0 or not G.isOpen(b,g.work)then return end
local f=G.at(b,g.work).id
for C,t in ipairs(U.SK)do
if(' '..t[3]..' '):find(' '..f..' ',1,true)then return t[1]end
end
return'lead'end
function S.lesson(c,g)
local eL=eJ(g)if not eL or g.course then return end
g.lessons=(g.lessons or 0)+1
if g.lessons==3 then
c.mentor=a.Memory.id(g);a.Memory.remember(g,'guide')a.news({'2t+','2t+'},0,_.full(g))
end
if g.uid and c.mentor==g.uid then U.learn(eL,2,'teacher')end
end
local function g7(c)local t=a.Career.spec(c)if t then return t[2]end
local aq
for C,m in ipairs(U.SK)do if not aq or U.sk(m[1])>U.sk(aq)then aq=m[1]end end
if c.job and U.sk(aq)<20 then return eJ({town=c.job.town,work=c.job.plot})or aq end
return aq
end
local function tZ(c)return c.pupil and a.Secret.find({uid=c.pupil})end
local function kJ(c,g)if not Df(c,g)or g.age<16 or g.mate or g.kin then return d(-11775)end
if g.uid and c.mentor==g.uid then return d(-11776)end
if g.grad then return d(-11777)end
local p=tZ(c)if p and p~=g then return d(-11778)end
if g.rel<20 then return d(-11779)end
if not g.course and U.sk(g7(c))<20 and c.skill<35 then return d(-11780)end
if(c.teachNext or 0)>a.st.day then return d(-11781)end
end
T.register('trainPupil','people',{'2u6','2u6'},{mins=90,tire=10,
test=function(c,b,k,g)return kJ(c,g)end,run=function(c,b,k,g)c.pupil=a.Memory.id(g);c.teachNext=a.st.day+7
local i=g.course or{n=0,sk=g7(c)}g.course=i;i.n=i.n+1
U.learn('teach',2)g.rel=math.min(100,g.rel+3)if i.n==5 then
g.grad={sk=i.sk,level=math.max(10,math.max(U.sk(i.sk),c.skill)//2),due=a.st.day+84}
g.course=nil;c.pupil=nil;U.cnt('taught');a.Memory.remember(g,'taught')return d(-11783)end
return a.T(U.SK[U.SKBY[i.sk]][2])..' · '..i.n..'/5'
end})local function sI(i)local g=a.Secret.find({uid=i.uid})if g and g.grad and not g.grad.result then return g end
end
local function tS(i,j)local g=sI(i)if not g then return d(-11784)end
local u=g.grad
local l,aX,a1
if j==1 then l,aX,a1=U.roll({s={11,5},sk='talk',p=g,dom='work',d=(g.rs and g.rs.rs or 0)//2},'pupil'..i.uid)end
if j==1 and l>=0 then
u.result=1
a.Memory.remember(g,'partners');a.Rep.add('biz',5,true)return d(-11785)..'\n'..U.say(l,aX,a1)
elseif j==2 then
u.result=2
U.learn(u.sk,6,'teacher');a.Self.mark('modest');g.rel=math.min(100,g.rel+8)return d(-11786)end
u.result=3;a.Memory.remember(g,'wronged')g.rel=math.max(0,g.rel-15)
return d(-11787)..(j==1 and'\n'..U.say(l,aX,a1)or'')end
a.Scene.def('graduate',{t={'2uC','2uC'},who=sI,
x=function(i)local g=sI(i)if not g then return d(-11789)end
local u=g.grad
return a.T(U.SK[U.SKBY[u.sk]][2])..' · '..u.level..'. '..(u.level>U.sk(u.sk)and
d(-11790)or
d(-11791))end,o={{{'2uG','2uG'},function(i)return tS(i,1)end},{{'2uH','2uH'},function(i)return tS(i,2)end},
{{'2uI','2uI'},function(i)return tS(i,3)end}}})function S.tick()local q,c=a.st,a.st.hero
if c.dead or c.army or c.jail or q.way or a.Scene.waiting()>0 then return end
for C,g in ipairs(c.pp)do
local u=g.grad
if u and not u.result and g.town==c.town and q.day>=u.due then
if not u.exam then
u.level=math.min(100,u.level+5+a.hash(q.seed,u.due,g.uid)%24+U.sk('teach')//6)u.exam=true
end
a.Scene.push('graduate',{uid=g.uid});return
end
end
end
a.on('week',S.tick)function S.support(c)local j=0
for C,g in ipairs(c.pp)do
if g.town==c.town and g.grad then
if g.grad.result==1 then j=j+5 elseif g.grad.result==3 and(g.rs and g.rs.rs or 0)>0 then j=j-5 end
end
end
return a.clamp(j,-10,10)end
local D5={{'2uJ','2uJ'},{'2uK','2uK'},{'2uL','2uL'}}function S.rows(e,c)local ta=c.mentor and a.Secret.find({uid=c.mentor})
if ta then e[#e+1]={'b',_.name(ta),function()s.go('person',ta)end,d(-335)}end
local p=tZ(c)if p then
e[#e+1]={'b',_.name(p),function()s.go('person',p)end,d(-4282)..' · '..p.course.n..'/5'}e[#e+1]={'b',d(-11798),function()
s.ask(d(-11799),_.name(p),d(-11800),function()if tZ(c)==p then p.course=nil;c.pupil=nil;a.Memory.remember(p,'refuse')end
end)end}end
for C,g in ipairs(c.pp)do
if g.grad then e[#e+1]={'b',_.name(g),function()s.go('person',g)end,
g.grad.result and a.T(D5[g.grad.result])or d(-11801)}end
end
end
s.screens.schoolmates=function()local e={{'h',d(-11164)},{'t',d(-11802)}}S.rows(e,a.st.hero)return e
end
s.personMore[#s.personMore+1]=function(e,g)local c=a.st.hero
if g.uid and c.mentor==g.uid then e[#e+1]={'s',d(-11803)}
elseif g.grad then e[#e+1]={'r',a.T(U.SK[U.SKBY[g.grad.sk]][2]),tostring(g.grad.level)}elseif not(g.kin or g.mate)and g.age>=16 then
e[#e+1]=s.action('trainPupil',nil,g,nil,g.course and g.course.n..'/5'or nil)end
end
end
do
local a=Sim
local d,s,E,aQ,bb,am,_,w=a.L,a.U,a.Hero,a.Self,a.Check,a.Scene,a.People,a.Town
local ar,V,N,L=s.screens,a.clamp,math.max,math.min
local P=40
local jw={}a.Secret=jw
local function lE(g)return g and{uid=a.Memory.id(g),f=g.f and true or false,n=g.n or 1,s=g.s or 1}end
local function d_(l)if not l then return end
for C,p in ipairs(a.st.hero.pp)do if l.uid and l.uid==p.uid or not l.uid and(p.f and true or false)==l.f and(p.n or 1)==l.n and(p.s or 1)==l.s then return p end end
end
jw.find=d_
local aG={deal={{'2uS','2uS'},nil,'police'},theft={{'2uT','2uT'},'theft','police'},bribe={{'2uU','2uU'},'bribe','police'},betray={{'2uV','2uV'},nil,'workers'},illegal={{'2uW','2uW'},'illegal','police'}}
function jw.add(f,aL,F6,Ej)local c=a.st.hero
c.sec=c.sec or{}if#c.sec>=8 then table.remove(c.sec,1)end
table.insert(c.sec,{k=f,d=a.st.day,t=aL,w=lE(F6),pub=Ej or nil})end
local function s0(m,aN)m.pub=true
local t=aG[m.k]or aG.theft
aQ.fame(m.t,-6)a.Rep.add(t[3],-8,true)a.Press.note('life',{'2uX','2uX'},0,w.pair(a.st.towns[m.t]),t[1],aN or'')end
local function sc(m)return N(10,L(60,a.st.hero.cash//P//5))end
am.def('secret',{t={'2uY','2uY'},who=function(i)local m=a.st.hero.sec and a.st.hero.sec[i.i];return m and d_(m.w)end,x=function(i)local m=a.st.hero.sec and a.st.hero.sec[i.i]local g=m and d_(m.w)if not g then return d(-11811)end
return a.F(d(-11812),_.name(g),a.T((aG[m.k]or aG.theft)[1]),a.money(sc(m)*P))end,o={
{{'2Wl','2Wl'},function(i)local m=a.st.hero.sec[i.i]local j=L(a.st.hero.cash,sc(m)*P)if j>0 then a.pay('hero',{m.t,'folk'},j,'gift')end
m.paid=(m.paid or 0)+1
return d(-11813)
end,can=function(i)local m=a.st.hero.sec[i.i]if a.st.hero.cash<sc(m)*P then return d(-11545)end
end},{{'2uc','2uc'},function(i)local m=a.st.hero.sec[i.i]local g=d_(m.w)local cB,j,a1=bb.roll({s={5,8},sk='talk',dom='social',p=g,d=10},'sec'..i.i)
if cB>=0 and g then a.Memory.feel(g).tr=L(100,a.Memory.feel(g).tr+20);m.w=nil;return d(-11815)..'\n'..bb.say(cB,j,a1)end
s0(m,d(-11816))
return d(-11817)..'\n'..bb.say(cB,j,a1)end},{{'2ug','2ug'},function(i)local m=a.st.hero.sec[i.i]local g=d_(m.w)local cB,j,a1=bb.roll({s={1,11},sk='fight',dom='phys',d=15},'secT'..i.i)
aQ.mark('cruel')if cB>=0 and g then a.Memory.remember(g,'threat');m.w=nil;return d(-11819)..'\n'..bb.say(cB,j,a1)end
s0(m,d(-11820))
local t=aG[m.k]if t and t[2]and a.Law then a.Law.open(m.t,t[2],20*P,0)end
return d(-11820)..'\n'..bb.say(cB,j,a1)end},{{'2uj','2uj'},function(i)local m=a.st.hero.sec[i.i]
aQ.mark('honest',2)m.pub,m.w=true,nil
aQ.fame(m.t,-3)a.Rep.add('police',4,true);a.Rep.add('church',3,true)return d(-11822)
end,mark='brave'},}})function jw.promise(g,f,b1,K)local c=a.st.hero
c.prom=c.prom or{}if#c.prom>=6 then return end
c.promiseId=(c.promiseId or 0)+1
table.insert(c.prom,{uid=c.promiseId,k=f,w=lE(g),due=a.st.day+b1,sum=K})end
local function pS(k,g)
local c=a.st.hero
table.remove(c.prom,k)bb.cnt('kept')aQ.mark('loyal')if g then a.Memory.remember(g,'kept');g.rel=L(100,g.rel+10)end
end
local function BA(k,D,g)local c=a.st.hero
table.remove(c.prom,k)aQ.mark('faithless')if g then a.Memory.remember(g,'broke');g.rel=N(0,g.rel-15)end
if D.k=='money'and g and a.Law then a.Law.open(g.town,'debt',D.sum*P,0)end
a.Press.note('life',{'2ul','2ul'},0,g and _.full(g)or'?')end
local function iz(i)local Q=a.st.hero.prom or{}if not i.uid then return Q[i.i]end
for C,D in ipairs(Q)do if D.uid==i.uid then return D end end
end
am.def('remind',{t={'2um','2um'},who=function(i)local D=iz(i);return D and d_(D.w)end,x=function(i)local D=iz(i)local g=D and d_(D.w)if not g then return d(-11825)end
local b=a.st.towns[g.town]return D.k=='money'and a.F(d(-11826),_.name(g),a.money(D.sum*P))or a.F(d(-11827),_.name(g),w.name(b))
end})a.A.register('repay_promise','people',{'2uq','2uq'},{mins=20,test=function(c,b,k,g)local D
for C,p in ipairs(c.prom or{})do if p.k=='money'and d_(p.w)==g then D=p;break end end
if not D then return d(-748)end
if c.cash<D.sum*P then return a.F(d(-3978),a.money(D.sum*P))end
end,run=function(c,b,k,g)for j,p in ipairs(c.prom or{})do
if p.k=='money'and d_(p.w)==g then
a.pay('hero',{g.town,'folk'},p.sum*P,'loan')pS(j,g)return _.name(g)..d(-11829)
end
end
end})s.personMore[#s.personMore+1]=function(e,g)for C,p in ipairs(a.st.hero.prom or{})do
if p.k=='money'and d_(p.w)==g then e[#e+1]=s.action('repay_promise',nil,g,nil,a.money(p.sum*P));break end
end
end
local function tA(FP)local q=a.st
local c=q.hero
if not c or c.dead then return end
local aS=c.prom or{}for k=#aS,1,-1 do
local D=aS[k]local g=d_(D.w)if not g then table.remove(aS,k)elseif q.day>D.due then BA(k,D,g)elseif D.k=='visit'and not(q.way or c.jail or c.army)and c.town==g.town then pS(k,g);a.Press.note('life',{'2us','2us'},0,_.full(g),g.f and'а'or'')
elseif not FP and not D.told and D.due-q.day<=7 then
if not D.uid then c.promiseId=(c.promiseId or 0)+1;D.uid=c.promiseId end
D.told=am.push('remind',{uid=D.uid})or nil
end
end
end
jw.arrival=function()tA(true)end
a.on('night',function()tA()end)
function jw.week()tA()local q,c=a.st,a.st.hero
if not c or c.dead then return end
if q.day%28>=7 then return end
local tR=c.sec or{}for k=#tR,1,-1 do
local m=tR[k]if not m.pub then
local g=d_(m.w)if m.w and not g then m.w=nil end
if g then
local x=a.Memory.feel(g)if(x.rs>=30 or x.tr<20)and x.fe<40 and a.rnd(6)==1 and am.waiting()==0 then am.push('secret',{i=k});break end
else
local aX=80
for C,p in ipairs(c.pp)do if p.town==m.t and p.rs and p.rs.rs>=40 then aX=40 end end
if a.rnd(aX)==1 then s0(m)elseif q.day-m.d>3360 then table.remove(tR,k)end
end
end
end
end
a.on('week',jw.week)ar.duties=function()local q,c=a.st,a.st.hero
local e={{'h',d(-11831)}}local Q={}for C,D in ipairs(c.prom or{})do
local g=d_(D.w)if g then Q[#Q+1]={D.due,(D.k=='money'and d(-11832)..a.money(D.sum*P)or d(-11833)..w.name(q.towns[g.town]))..' · '.._.name(g)}end
end
for C,D in ipairs(q.talk and q.talk.owed or{})do
if D.due then Q[#Q+1]={D.due,d(-11834)..a.money(D.full or D.amt or 0)}end
end
table.sort(Q,function(i,o)return i[1]<o[1]end)if#Q==0 then e[#e+1]={'t',d(-11835)}end
for C,t in ipairs(Q)do e[#e+1]={'r',t[2],a.F(d(-11836),N(0,t[1]-q.day))}end
if c.inc and#c.inc.wait>0 then
e[#e+1]={'h',d(-11837)}local iz={}for k,i in ipairs(c.inc.wait)do iz[k]=i end
table.sort(iz,function(i,o)return i.due<o.due end)for C,i in ipairs(iz)do
e[#e+1]={'t',a.F(d(-11838),N(0,i.due-q.day),a.T(a.Incidents.deck:get(i.id)[3]))}end
end
local j=0
for C,m in ipairs(c.sec or{})do if not m.pub then j=j+1 end end
if j>0 then e[#e+1]={'s',a.F(d(-11839),j)}end
return e
end
s.dealsMore[#s.dealsMore+1]={{'2ut','2ut'},'duties'}local vF=a.Legacy and a.Legacy.bequeath
if vF then
a.Legacy.bequeath=function(ay,c,dg)vF(ay,c,dg)c.rep={}for u,y in pairs(ay.rep or{})do if y//2~=0 then c.rep[u]=y//2 end end
end
end
function jw.title(c)local b,j,oe=aQ.tags(c),bb.n,a.Rep.get
return j('saved')>=2 and d(-11840)
or oe('crime')>=60 and aQ.trail('honest')<=-6 and d(-11841)or b.mayor and d(-11842)or aQ.class(c)==5 and d(-11843)
or bb.sk('med')>=60 and d(-11844)or(j('taught')>=3 or bb.sk('teach')>=60)and d(-11845)or oe('workers')>=60 and d(-11846)or(a.st.fam and a.st.fam.kids and#a.st.fam.kids>=4)and d(-11847)
or j('ruin')>=1 and aQ.class(c)==1 and d(-11848)or(c.fame and c.fame[c.town]or 0)>=80 and d(-5595)or aQ.trail('honest')>=6 and d(-11849)or aQ.trail('kind')>=6 and d(-11850)
or aQ.trail('crook')>=6 and d(-11851)or d(-11852)end
local nz=ar.dead
ar.dead=function()local e=nz()local c=a.st and a.st.hero
if c and c.dead then
table.insert(e,3,{'b',d(-11757),s.link('biography')})
local ag,b=pcall(jw.title,c)if ag then table.insert(e,3,{'s','«'..b..'»'})end
end
return e
end
end
do
local a=Sim
local s,d,T,G,aO=a.U,a.L,a.A,a.Town,a.Hero
local S={}a.Trade=S
local lm={{{'2vD','2vD'},{'2vE','2vE'}},
{{'2vF','2vF'},{'2vG','2vG'}},{{'2vH','2vH'},{'2vI','2vI'}},
{{'2vJ','2vJ'},{'2vK','2vK'}},{{'2vL','2vL'},{'2vM','2vM'}},
{{'2vN','2vN'},{'2vO','2vO'}},{{'2vP','2vP'},{'2vQ','2vQ'}},
{{'2vR','2vR'},{'2vS','2vS'}}}local function kK(c)local B=c.job
local f=B and G.at(a.st.towns[B.town],B.plot)local l=a.Career.field(B)or 8
if l>7 then l=8 end
if l==1 and B.tier<2 or l==3 and B.tier<3 then l=8 end
return l,f
end
function S.pass(i,e)local c=a.st and a.st.hero
return c and c.job and c.job.town==c.railTown and(c.railUntil or 0)>a.st.day
and(i==c.railTown or e==c.railTown)and kK(c)==6
end
local function g6(b,I)b.service=b.service or{}b.service[I]=a.st.day//7+1
G.touch(b)end
local Fp=T.register('trade_task','trade',{'2vT','2vT'},{job=true,mins=120,tire=12,test=function(c,b)if c.army or c.jail or c.ill or a.st.way then return d(-11870)end
if(c.taskUntil or 0)>a.st.day then return a.F(d(-11871),c.taskUntil-a.st.day)end
if kK(c)==4 then
local y=c.home
if not y or not y.own or y.town~=b.id or not G.isOpen(b,y.plot)or G.condOf(b.plots[y.plot])>=10 then
return d(-11872)end
end
end,run=function(c,b)local l,f=kK(c)
c.taskUntil=a.st.day+7
a.Body.gain(a.Body.jobCraft(f),100)if l==1 then
g6(b,'care')for C,g in ipairs(c.pp)do
if g.sick and g.town==b.id then
g.sick,g.told,g.rel=nil,nil,math.min(100,g.rel+12)a.Memory.remember(g,'doctor')a.Self.deed('kind')return a.People.name(g)..d(-11873)
end
end
elseif l==2 then
g6(b,'safe');a.Self.fame(b.id,2);a.Self.deed('honest')elseif l==3 then
for C,p in ipairs(a.st.fam and a.st.fam.kids or{})do
if not p.away and a.st.day-p.b<18*336 then
p.lv=math.min(100,(p.lv or 5)+2);p.bond=math.min(100,p.bond+4);break
end
end
c.pupils=c.pupils or a.st.day+336
elseif l==4 then
local k=c.home.plot
b.plots[k]=G.setCond(b.plots[k],G.condOf(b.plots[k])+1)G.touch(b);a.TownArt.forget()return d(-11874)..' '..G.condOf(b.plots[k])..'/10'elseif l==5 then
local r,t=G.labour(b)a.Legacy.dispatch({day=a.st.day,town=b.id,who=aO.name(),cash=b.gov,w=r,e=t})a.Press.note('life',{'2vZ','2vZ'},b.id,G.pair(b),a.money(b.gov),r-t,r,aO.name())
a.Self.fame(b.id,4)elseif l==6 then c.railTown,c.railUntil=b.id,a.st.day+7
elseif l==7 then c.auditUntil=a.st.day+7
else a.Self.fame(b.id,1)end
return a.T(lm[l][1])..d(-11876)end})a.on('night',function()local c=a.st.hero
if c.pupils and c.pupils<=a.st.day then
c.hasRec,c.pupils=true,nil
a.Press.note('life',{'2vb','2vb'},0)end
end)s.screens.trade_skill=function()local c=a.st.hero
local l=kK(c)
local e={{'h',aO.post(c)or d(-11878)},{'t',a.T(lm[l][2])},s.action(Fp,nil,nil,a.T(lm[l][1]),d(-11879))}if l==7 then e[#e+1]={'r',d(-11880),a.money(a.Money.limit())}end
if l==6 and S.pass(c.town,c.job.town)then e[#e+1]={'s',d(-11881)..' '..c.railUntil-a.st.day}end
return e
end
end
do
local a=Sim
local d,af,am=a.L,a.Family,a.Scene
local function ks(i)local g=a.Secret.find({uid=i.uid})local f=a.st.fam and a.st.fam.kids[i.child]if g and g.kin and g.sick and f and not f.away and af.age(f)<18 then return g,f end
end
local function oh(f)
f.bond=math.min(100,f.bond+8)f.lv=math.min(60,(f.lv or 5)+3)af.lift(f,4)end
local function gs(g)g.sick,g.told=nil,nil
a.Memory.remember(g,'doctor')g.rel=math.min(100,g.rel+8)end
local function gd(j,aR)local function aE(i)local c=a.st.hero
if j==4 then return end
if not ks(i)then return d(-11882)end
if c.cash<i.cost then return d(-226)end
if j==3 and a.Check.sk('med')<15 and not(c.reading and(c.reading[51]or 0)>=3)then
return d(-11883)
end
end
return{aR,function(i)local g,f=ks(i)local c=a.st.hero
if not g or aE(i)then return d(-11884)end
if j==4 then
for C,p in ipairs(c.pp)do
if p~=g and p.town==c.town and p.rs and p.rs.gr>=35 then
p.rs.gr=p.rs.gr-35;gs(g)return d(-11885)
end
end
a.Mind.change(c,8)return d(-11886)end
a.pay('hero',{j==1 and g.town or c.town,'biz'},i.cost,j==1 and'doctor'or'study')if j==1 then
gs(g);f.bond=math.max(0,f.bond-3)return d(-11887)
end
oh(f)if j==2 then
a.Mind.change(c,6)return d(-11888)end
local l,aX,a1=a.Check.roll({s={4,8},sk='med',dom='med',d=18},'familyCare')a.Mind.change(c,10)
if l>=0 then gs(g)end
return(l>=0 and d(-11889)or d(-11890))..'\n'..a.Check.say(l,aX,a1)end,can=aE}end
am.def('twoBills',{t={'2vp','2vp'},who=function(i)return ks(i)end,
x=function(i)local g,f=ks(i)if not g then return d(-11892)end
return a.F(d(-11893),a.money(i.cost),af.kidName(f))
end,o={gd(1,{'2vs','2vs'}),gd(2,{'2vt','2vt'}),gd(3,{'2vu','2vu'}),gd(4,{'2vv','2vv'})}})function a.Household.bills(zg)
local c,q=a.st.hero,a.st
if not q.fam or c.dead or c.army or c.jail or q.way or am.waiting()>0 or(c.nextBills or 0)>q.day then return end
local al=a.px(450)if c.cash<al or c.cash>=2*al then return end
for C,g in ipairs(c.pp)do
if(g.kin==1 or g.kin==2)and(zg==g or not zg and g.sick)and g.town==c.town then
for k,f in ipairs(q.fam.kids)do
if not f.away and af.age(f)>=7 and af.age(f)<18 then
if am.push('twoBills',{uid=a.Memory.id(g),child=k,cost=al})then
g.sick=true;c.nextBills=q.day+336;return true
end
return
end
end
end
end
end
a.on('week',function()a.Household.bills()end)
end
do
local a=Sim
a.Incidents={deck=a.data(1667,350,350,nil)}end
do
local a=Sim
local S,U,aO,s,d=a.Incidents,a.Check,a.Hero,a.U,a.L
local C7={{'366','366'},{'367','367'},{'0FC','0FC'},{'368','368'},{'369','369'},{'36A','36A'},{'36B','36B'},{'36C','36C'}}
local sl={60,140,190,240,270,295,325,350}function S.category(z)for k,eA in ipairs(sl)do if z<=eA then return k end end
end
local function bx(i)if i.uid then return a.Secret.find(i)end
end
local function e4(i)local f=i.kid and a.st.fam and a.st.fam.kids[i.kid]
if f and f.b==i.born then return f end
end
local function ab(c)return c.home and c.home.town==c.town and a.Town.isOpen(aO.town(),c.home.plot)end
local function e5(z)if S.category(z)==7 then return a.px(500+(z%4)*150)end
return 0
end
local function gu(z,c,i)if(z==30 or z==106)and not a.winter()then return end
if(z==24 or z==43 or z==329)and(a.month()<7 or a.month()>10)then return end
if z==44 and a.winter()then return end
if z<=30 then return ab(c)end
if z<=60 then return true end
if z<=140 then
local B=c.job
if not B or B.town~=c.town or not a.Town.isOpen(aO.town(),B.plot)then return end
local eJ=z>=137 and 11 or 1+(z-61)//8
if a.Career.field(B)~=eJ then return end
if eJ==1 then return B.tier>=3 and c.edu>=2 end
if eJ==3 then return B.tier>=2 and c.edu>=2 end
return true
end
if z<=160 then
for k,f in ipairs(a.st.fam and a.st.fam.kids or{})do
if not f.away and a.Family.age(f)>=7 and a.Family.age(f)<18 and(not i or e4(i)==f)then return k end
end
return
end
if z<=220 then
for C,g in ipairs(c.pp)do
if g.town==c.town and(not i or i.uid and i.uid==g.uid)then
if z<=175 and g.mate or z>=176 and z<=190 and g.kin or
z>=191 and not g.kin and not g.mate and g.rel>=20 and g.age>=18 then return g end
end
end
return
end
if z<=255 then return true end
if z<=270 then return a.Self.is('record')or a.Self.trail('crook')>0 or a.Rep.get('crime')>=8 or a.Self.class(c)<=2 end
if z<=290 then return aO.age()>=18 end
if z<=295 then return c.mayor==c.town end
if z<=325 then return a.Self.class(c)>=4 and c.cash>=e5(z)end
if z<=340 then return a.Self.class(c)<=2 end
return not c.home and a.Self.class(c)<=2
end
S.fits=gu
local function de(c)if not c.inc then c.inc={seen={},wait={},last={}}end
return c.inc
end
local Fa={56,42,35,56,112,84,84,35}local function BF(u,c,y,Y)local eC=(sl[u-1]or 0)+1
local bW=sl[u]-eC+1
local lv=a.hash(a.st.seed,Y,u,33)%bW
for j=0,bW-1 do
local z=eC+(lv+17*j)%bW
if j==0 and u==6 and c.mayor==c.town and lv%2==0 then
local iy=291+lv%5
if not y.seen[iy]or Y-y.seen[iy]>=672 then return iy end
end
local eA=y.seen[z]
if(not eA or Y-eA>=672)and gu(z,c)and(#y.wait<8 or not S.deck:get(z)[5])then return z end
end
end
function S.pick(c,Y)local y=de(c)local aq,ax=nil,0
for u,b1 in ipairs(Fa)do
local be=Y-(y.last[u]or(c.day0-b1))if be>=b1 then
local bs=math.min(300,be*100//b1)+a.hash(a.st.seed,Y,u)%80
if u==3 and(c.stress or 0)>50 or u==5 and a.Self.trail('crook')>=3 or u==6 and c.mayor then bs=bs+60 end
if bs>ax then
local z=BF(u,c,y,Y)if z then aq,ax=z,bs end
end
end
end
return aq
end
function S.offer(z)local c,q=a.st.hero,a.st
if not z or z<1 or z>S.deck.n or c.dead or c.army or c.jail or q.way or a.Scene.waiting()>0 then return end
local oq=gu(z,c)if not oq then return end
local y=de(c)if#y.wait>=8 and S.deck:get(z)[5]then return end
local i={id=z,town=c.town}if type(oq)=='table'then i.uid=a.Memory.id(oq)elseif z>=141 and z<=160 then i.kid,i.born=oq,q.fam.kids[oq].b end
if not a.Scene.push('incident',i)then return end
y.seen[z],y.last[S.category(z)]=q.day,q.day
return true
end
local Fe={build=1,eng=4,cook=3,talk=5,probe=9,surv=2,lead=11,money=4,teach=5,trade=5,mind=8,law=4,manage=10,drive=3,med=4,speech=5,fight=1,sneak=3}
local sa={'careful','diligent','loyal','kind','honest','brave','generous','diligent'}local function nx(i,t)local u=S.category(i.id)local eL,f=t[1],e4(i)return{s={Fe[eL],u==2 and 10 or 6},sk=eL,p=bx(i)or(f and{rel=f.bond}),history=t[2]=='dirty'and'crook'or sa[u],g=a.Rep.NAME[t[2]]and t[2]or nil,
dom=eL=='med'and'med'or u==2 and'work'or u==5 and'danger'or'social',d=(u==7 and 12 or u==5 and 8 or 0)-a.Pulse.edge(u),body=(eL=='build'or eL=='eng'or eL=='fight')and'arms'or nil}end
local function zx(i)local c=a.st.hero
if c.cash<e5(i.id)then return d(-12685)end
if c.town~=i.town or not gu(i.id,c,i)then return d(-11882)end
if c.energy<6 then return d(-12686)end
end
local function tG(i,j)local g,f=bx(i),e4(i)if g then g.rel=a.clamp(g.rel+j,0,100)
elseif f then f.bond=a.clamp(f.bond+j,0,100)end
end
local function dZ(i,I,sb)local c=a.st.hero
local an={}local dO=sb and 2 or 1
local aR
if a.Rep.NAME[I]then
local ay=a.Rep.get(I)a.Rep.add(I,3*dO,true)aR={a.Rep.NAME[I],' +'..(a.Rep.get(I)-ay)}
elseif I=='earn'then an.cash=a.px((S.category(i.id)==7 and 650 or 60)*dO);an.from='biz'elseif I=='dirty'then
an.cash=a.px(200);an.mark='crook'a.Secret.add('deal',i.town)a.Rep.add('crime',3,true)aR=d(-12687)elseif I=='risk'then a.Rep.add('police',-8,true);an.stress=6;aR={a.Rep.NAME.police,' -8'}
elseif I=='shame'then an.fame=-6
elseif I=='debt'then an.cash=-a.px(120);an.stress=3
elseif I=='meal'then an.stock=2*dO
elseif I=='skill'then an.skill=dO
elseif I=='repair'then an.cond=1;an.clean=5
elseif I=='joy'then an.mood=6*dO
elseif I=='health'then an.health=3*dO
elseif I=='rest'then an.stress=-4*dO;an.energy=5
elseif I=='clean'then an.clean=12*dO
elseif I=='rec'then an.rec=true
elseif I=='fame'then an.fame=2*dO
elseif I=='bond'then tG(i,5*dO);an.mood=4;aR={{'36G','36G'},' +'..5*dO}
else error('incident effect '..I)end
if sb and I=='repair'and(not c.home or c.home.town~=i.town)then an.cond=nil end
local a1=a.Self.apply(an,{unit=1,town=a.st.towns[i.town]})if aR then a1[#a1+1]=aR end
if sb then return a1 end
if#a1==0 then return d(-12689)end
return a.Self.words(a1)end
local function aD(i)local aj=zx(i)if aj then return aj end
local t,c=S.deck:get(i.id),a.st.hero
local y=de(c)local j=e5(i.id)local e8=nx(i,t)if j>0 then a.pay('hero',{i.town,'biz'},j,'scene')end
local l,aX,a1=U.roll(e8,'incident'..i.id)
aO.fx({energy=-6})local gD
if l<0 then
gD=a.Self.words(a.Self.apply({stress=l==-2 and 5 or 2}))if t[2]=='dirty'then
a.Rep.add('police',-5,true);a.Self.mark('crook')gD=gD..d(-12690)end
else
gD=dZ(i,t[2])if t[2]~='bond'then tG(i,2)end
local g=bx(i)local eA=g and a.Memory.last(g)if g and i.uid and(not eA or eA.k~='assisted')then a.Memory.remember(g,'assisted')end
if l==0 then a.Mind.change(c,3);gD=gD..d(-12691)elseif l==2 then U.learn(t[1],2,'teacher')end
if t[5]then
y.wait[#y.wait+1]={id=i.id,town=i.town,uid=i.uid,kid=i.kid,born=i.born,due=a.st.day+7*t[5]}gD=gD..'\n'..a.F(d(-12692),t[5])end
end
return a.T(t[4])..' · '..gD..'\n'..U.say(l,aX,a1)
end
local jA={{'36L','36L'},{'36M','36M'},{'36N','36N'},{'36O','36O'},{'36P','36P'},{'36Q','36Q'},
{'36R','36R'},{'36S','36S'}}local function jc(i)local u=S.category(i.id)if u==3 or u==4 then
tG(i,2)return a.Self.words(a.Self.apply({mood=2}))elseif u==5 then
a.Rep.add('crime',-3,true);a.Self.mark('honest')
return dZ(i,'police')elseif u==6 then return dZ(i,'press')elseif u==7 then U.learn('money',1);return dZ(i,'rest')elseif u==8 then a.Self.mark('modest');return dZ(i,'meal')elseif u==2 then a.Mind.change(a.st.hero,-2);return d(-12701)end
return a.Self.words(a.Self.apply({mood=2,trust=1}))end
a.Scene.def('incident',{t=function(i)return a.T(C7[S.category(i.id)])end,who=bx,x=function(i)local t=S.deck:get(i.id)local f=e4(i)return(f and a.Family.kidName(f)..' · 'or'')..a.T(t[3])..'\n'..a.T(U.SK[U.SKBY[t[1]]][2])..' · '..U.word(U.odds(nx(i,t)))
end,o={{function(i)local cN=e5(i.id)return a.T(S.deck:get(i.id)[4])..d(-12702)..(cN>0 and' · '..a.money(cN)or'')end,aD,can=zx},{function(i)return a.T(jA[S.category(i.id)])end,jc,can=function(i)if i.town~=a.st.hero.town or not gu(i.id,a.st.hero,i)then return d(-12703)end
end},{{'0p4','0p4'},function()end}}})function S.resolve()local c,Y=a.st.hero,a.st.day
if not c.inc or c.dead then return end
local dP=c.inc.wait
for k=#dP,1,-1 do
local i=dP[k]if Y>=i.due then
table.remove(dP,k)if(not i.uid or bx(i))and(not i.kid or e4(i))then
local t=S.deck:get(i.id)local BJ=dZ(i,t[7],true)a.Press.tell('life',0,{t[3],t[6]},BJ)U.cnt('followed')end
end
end
end
local mG={{'36W','36W'},{'1FZ','1FZ'},{'36X','36X'}}function S.tick()local q,c=a.st,a.st.hero
if not c or c.dead then return end
S.resolve()if c.army or c.jail or q.way or c.health<25 or c.ill and c.ill.sev==2 or a.Scene.waiting()>0
or q.story and q.story.pend and not q.story.off or q.day-c.day0<10 then return end
local y=de(c)if q.day<(y.next or 0)or q.days and q.day-(q.days.last or-10)<3 then return end
local z=S.pick(c,q.day)if S.offer(z)then
y.day=q.day
y.next=q.day+({36,19,8})[q.detail or 2]+a.hash(q.seed,q.day,z)%5
else y.next=q.day+5 end
end
a.on('night',S.tick)local Dy=s.screens.menu
s.screens.menu=function()local e,q=Dy(),a.st
if q and q.hero and not q.hero.dead then
table.insert(e,4,{'b',d(-12706),function()q.detail=(q.detail or 2)%3+1;a.save();s.redraw()end,a.T(mG[q.detail or 2])})end
return e
end
end
do
local a=Sim
local s,d,aO,_,T,G=a.U,a.L,a.Hero,a.People,a.A,a.Town
local dp={}a.Pulse=dp
function dp.trait(k)local b=a.Self.trail
local c=a.st.hero
return a.clamp(k==1 and b('honest')or k==2 and b('diligent')+math.min(3,c.skill//20)-b('modest')or k==3 and b('kind')+b('generous')or k==4 and b('brave')-b('careful')or k==5 and b('diligent')+b('careful')
or b('vain')+b('loyal'),-6,6)end
local Bo={5,2,3,6,4,1,4,5}function dp.edge(u)return dp.trait(Bo[u])end
local function fz(i,j)local g=a.Secret.find(i)if g then g.rel=a.clamp(g.rel+j,0,100)end
end
local function x0()if dp.trait(3)<2 and dp.trait(1)<3 then return d(-12707)end
end
a.Scene.def('newchief',{t={'36a','36a'},who=a.Secret.find,x=function(i)return d(-12709)
end,o={{{'36c','36c'},function(i)a.Self.mark('honest');fz(i,4)return d(-12711)end},{{'36e','36e'},function(i)a.Self.mark('crook');fz(i,-8);a.Mind.change(a.st.hero,5)
return d(-12713)end},{{'36g','36g'},function(i)a.Self.mark('kind');fz(i,9);a.Check.learn('probe',2)return d(-12715)
end,can=x0}}})local function nr(g,c,gb)if not g.age or g.age<18 or g.mate or g.kin or not g.work then return end
local q=a.st
local j1=a.Memory.id(g)local e8=a.hash(q.seed,j1,gb,731)local ih=g.aim or a.hash(q.seed,j1,77)%3+1
g.aim=ih
local oB=g.work>0
local gf=oB and(g.grade or 1)or 0
local ay=g.means or 45
g.means=a.clamp(ay+(oB and gf+1 or-4)+(ih==3 and 1 or 0)+e8%9-5-(g.children or 0),0,100)if ay<80 and g.means>=80 or ay>15 and g.means<=15 then
a.news(g.means>=80 and{'36i','36i'}or{'36j','36j'},0,_.full(g))
end
if not g.wed and e8//10%100<(ih==2 and 5 or 2)then
g.wed=gb
a.news(g.ex and{'36k','36k'}or{'36l','36l'},0,_.full(g))elseif g.wed and gb-g.wed>=10 and g.age<45 and(g.children or 0)<3 and e8//1000%100<(ih==2 and 4 or 2)then
g.children=(g.children or 0)+1;g.wed=gb
a.news({'36m','36m'},0,_.full(g))end
if oB and gf<3 and e8//100000%100<(ih==1 and 8 or 3)then
gf=gf+1
if gf==3 and a.Career.member(c,2)==g and not c.job.chiefDay and a.Scene.push('newchief',{uid=j1})then
local t0=c.job.team
t0[1],t0[2]=j1,t0[1]c.job.chiefDay=q.day
else a.news({'36n','36n'},0,_.full(g))end
end
g.grade=math.max(1,gf)if g.town==c.town and g.rel+dp.trait(1)+dp.trait(3)>=65 and g.means>=55 and c.stock<3 and e8%4==0 then
g.means=g.means-6;c.stock=c.stock+2
a.news({'36o','36o'},0,_.full(g))end
end
dp.advance=nr
a.on('week',function()local q=a.st
local c=q.hero
if q.day%28~=0 or not c or c.dead then return end
for C,b in ipairs(q.towns)do
local zW,C,lm=G.labour(b)b.scarcity=lm>zW and math.min(10,(lm-zW)*20//lm)or nil
end
for C,g in ipairs(c.pp)do nr(g,c,q.day//28)end
end)function dp.about(e,g)if g.sibling then e[#e+1]={'s',g.f and d(-12723)or d(-12724)}end
if not g.aim or g.mate then return end
e[#e+1]={'s',(g.aim==1 and d(-12725)or g.aim==2 and d(-12726)or d(-12727))..d(-12728)..' '..g.means..d(-12729)..' '..(g.work>0 and g.grade or 0)..'/3'
..(g.wed and d(-12730)..' '..(g.children or 0)or'')}end
a.Scene.def('division',{t={'36x','36x'},who=a.Secret.find,x={'36y','36y'},
o={{{'36z','36z'},function(i)local c=a.st.hero
a.pay('hero',{c.town,'folk'},math.max(1,c.cash//10),'gift')fz(i,20);a.Self.mark('generous')return d(-12734)end,can=function()if a.st.hero.cash<1 then return d(-12735)end end},
{{'370','370'},function(i)fz(i,-25);a.Self.mark('greedy');a.Mind.change(a.st.hero,8)return d(-12737)end},{{'372','372'},function(i)fz(i,10);a.Self.mark('honest')
return d(-12739)end,can=function(i)if not i.trust then return x0()end end}}})function dp.inherit(ay,c,f,bB,oj)local q=a.st
local l=q.heritage[#q.heritage]l.heir=f and(f.f and 1 or 2)or bB and 3 or 4
local pz=0
for I,x in pairs(q.biz and q.biz.f or{})do
local b=q.towns[I//1000]if b and a.Biz.of(b,I%1000)then x.family=true;pz=pz+1 end
end
l.firms=pz
if not f then return end
local fA=ay.dead.cause
c.pred=(fA=='heart'or fA=='sugar')and fA or ay.pred
if ay.skill>=50 then c.skill=math.min(65,c.skill+5);c.talent=true end
for C,g in ipairs(oj)do
if g.contest or pz>0 and g.rel<55 then
a.Scene.push('division',{uid=a.Memory.id(g),trust=g.rel>=65})break
end
end
end
local rR={{'0vw','0vw'},{'0vx','0vx'},{'0vy','0vy'},{'374','374'}}
function dp.tree(e,c)for C,g in ipairs(c.pp)do
if g.sibling then e[#e+1]={'b',_.name(g),function()s.go('person',g)end,g.f and d(-12723)or d(-12724)}end
end
if c.pred then e[#e+1]={'s',(c.pred=='heart'and d(-12741)or d(-12742))..
d(-12743)}end
if c.talent then e[#e+1]={'s',d(-12744)}end
for C,l in ipairs(a.st.heritage or{})do
e[#e+1]={'t',(l.person and _.name(l.person)or l.who)..(l.heir and' → '..a.T(rR[l.heir])or'')
..((l.firms or 0)>0 and d(-12745)..' '..l.firms or'')}end
e[#e+1]={'g',{d(-3638),s.link('legacy')},{d(-3639),s.link('testament')}}end
local c2=' shift read walk stroll wash buy_food meal pray sport doctor medicine sleep_home '
local function kH(Q,z)for k,f in ipairs(Q or{})do if f==z then return k end end
end
function dp.recent(z)if not z or not c2:find(' '..z..' ',1,true)then return end
local c=a.st.hero
local Q=c.lastActs or{}c.lastActs=Q
local k=kH(Q,z)if k then table.remove(Q,k)end
table.insert(Q,1,z)Q[5]=nil
end
s.screens.shortcuts=function()local c=a.st.hero
local e={{'h',d(-11342)}}if c.lastActs then
e[#e+1]={'s',d(-12746)}for C,z in ipairs(c.lastActs)do e[#e+1]=s.action(z)end
end
e[#e+1]={'t',d(-12747)}
for z in c2:gmatch('%S+')do
local k=kH(c.favs,z)e[#e+1]={'b',(k and'- 'or'+ ')..a.T(T.by[z].name),function()local Q=c.favs or{}if k then table.remove(Q,k)elseif#Q<2 then Q[#Q+1]=z end
c.favs=Q
end,nil,not k and c.favs and#c.favs>=2 and d(-12748)or nil}
end
return e
end
s.screens.overview=function()local q,c=a.st,a.st.hero
local e={{'h',d(-11341)}}local function aI(ai,c3,sQ)e[#e+1]={'b',ai,s.link(c3),sQ}end
if c.ill or c.inj or c.health<40 then aI(d(-12749),'clinic')end
if(c.burnout or 0)>=60 then aI(d(-12750),'week_plan')end
if c.stock<3 then e[#e+1]=s.action('buy_food',nil,nil,d(-12751))end
if not c.home then aI(d(-12752),'home')end
if(c.stress or 0)>=60 then aI(d(-12753),'schedule')end
if q.story and q.story.pend and not q.story.off then aI(d(-12754),'story')end
if q.wk and(q.wk.rem or 0)>0 then aI(d(-12755),'week_plan',q.wk.rem..d(-1304))end
local cg,cH=a.Money.service(4)if cH>0 then aI(d(-12756),'bank')end
local b1
for C,D in ipairs(c.prom or{})do b1=math.min(b1 or D.due,D.due)end
aI(d(-11831),'duties',b1 and math.max(0,b1-q.day)..d(-1304)or nil)
aI(d(-11383),'budget',a.Funds.signed(a.Funds.forecast(4).net-cg))if aO.town().scarcity then e[#e+1]={'s',d(-12757)..aO.town().scarcity..'%'}end
aI(d(-12758),'tree')aI(d(-12759),'stops')aI(d(-12760),'performance')e[#e+1]={'t',d(-12761)}for C,l in ipairs(c.reviews or{})do
e[#e+1]={'r',d(-12762)..' '..(l[1]+1)..'–'..(l[1]+l[2]),a.Funds.signed(l[3])}e[#e+1]={'s',a.F(d(-12763),l[4],l[5],l[6],l[7])}end
return e
end
s.screens.performance=function()
return{{'h','LifeSim '..a.ver},{'r',d(-12764),a.memKB()..' KiB'},{'r',d(-12765),a.Log.peak..' KiB'},{'s',a.Log.at..' · '..tostring(a.bankMode)},{'b',d(-784),s.link('log')},{'b',d(-12766),function()a.collect()end}}
end
end
end}
