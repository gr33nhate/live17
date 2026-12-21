return{function()
do
local a=Sim
local Q,U,aO,s,d=a.Incidents,a.Check,a.Hero,a.U,a.L
local Dx={{'366','366'},{'367','367'},{'0FC','0FC'},{'368','368'},{'369','369'},{'36A','36A'},{'36B','36B'},{'36C','36C'}}
local sC={60,140,190,240,270,295,325,350}function Q.category(z)for j,fC in ipairs(sC)do if z<=fC then return j end end
end
local function by(i)if i.uid then return a.Secret.find(i)end
end
local function e5(i)local f=i.kid and a.st.fam and a.st.fam.kids[i.kid]
if f and f.b==i.born then return f end
end
local function ab(c)return c.home and c.home.town==c.town and a.Town.isOpen(aO.town(),c.home.plot)end
local function e6(z)if Q.category(z)==7 then return a.px(500+(z%4)*150)end
return 0
end
local function gt(z,c,i)if(z==30 or z==106)and not a.winter()then return end
if(z==24 or z==43 or z==329)and(a.month()<7 or a.month()>10)then return end
if z==44 and a.winter()then return end
if z<=30 then return ab(c)end
if z<=60 then return true end
if z<=140 then
local B=c.job
if not B or B.town~=c.town or not a.Town.isOpen(aO.town(),B.plot)then return end
local eN=z>=137 and 11 or 1+(z-61)//8
if a.Career.field(B)~=eN then return end
if eN==1 then return B.tier>=3 and c.edu>=2 end
if eN==3 then return B.tier>=2 and c.edu>=2 end
return true
end
if z<=160 then
for j,f in ipairs(a.st.fam and a.st.fam.kids or{})do
if not f.away and a.Family.age(f)>=7 and a.Family.age(f)<18 and(not i or e5(i)==f)then return j end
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
if z<=325 then return a.Self.class(c)>=4 and c.cash>=e6(z)end
if z<=340 then return a.Self.class(c)<=2 end
return not c.home and a.Self.class(c)<=2
end
Q.fits=gt
local function di(c)if not c.inc then c.inc={seen={},wait={},last={}}end
return c.inc
end
local FE={56,42,35,56,112,84,84,35}local function B0(t,c,y,Y)local eF=(sC[t-1]or 0)+1
local b3=sC[t]-eF+1
local lz=a.hash(a.st.seed,Y,t,33)%b3
for k=0,b3-1 do
local z=eF+(lz+17*k)%b3
if k==0 and t==6 and c.mayor==c.town and lz%2==0 then
local iy=291+lz%5
if not y.seen[iy]or Y-y.seen[iy]>=672 then return iy end
end
local fC=y.seen[z]
if(not fC or Y-fC>=672)and gt(z,c)and(#y.wait<8 or not Q.deck:get(z)[5])then return z end
end
end
function Q.pick(c,Y)local y=di(c)local ar,av=nil,0
for t,bY in ipairs(FE)do
local be=Y-(y.last[t]or(c.day0-bY))if be>=bY then
local bs=math.min(300,be*100//bY)+a.hash(a.st.seed,Y,t)%80
if t==3 and(c.stress or 0)>50 or t==5 and a.Self.trail('crook')>=3 or t==6 and c.mayor then bs=bs+60 end
if bs>av then
local z=B0(t,c,y,Y)if z then ar,av=z,bs end
end
end
end
return ar
end
function Q.offer(z)local c,q=a.st.hero,a.st
if not z or z<1 or z>Q.deck.n or c.dead or c.army or c.jail or q.way or a.Scene.waiting()>0 then return end
local oz=gt(z,c)if not oz then return end
local y=di(c)if#y.wait>=8 and Q.deck:get(z)[5]then return end
local i={id=z,town=c.town}if type(oz)=='table'then i.uid=a.Memory.id(oz)elseif z>=141 and z<=160 then i.kid,i.born=oz,q.fam.kids[oz].b end
if not a.Scene.push('incident',i)then return end
y.seen[z],y.last[Q.category(z)]=q.day,q.day
return true
end
local FI={build=1,eng=4,cook=3,talk=5,probe=9,surv=2,lead=11,money=4,teach=5,trade=5,mind=8,law=4,manage=10,drive=3,med=4,speech=5,fight=1,sneak=3}
local sq={'careful','diligent','loyal','kind','honest','brave','generous','diligent'}local function nE(i,u)local t=Q.category(i.id)local eQ,f=u[1],e5(i)return{s={FI[eQ],t==2 and 10 or 6},sk=eQ,p=by(i)or(f and{rel=f.bond}),history=u[2]=='dirty'and'crook'or sq[t],g=a.Rep.NAME[u[2]]and u[2]or nil,
dom=eQ=='med'and'med'or t==2 and'work'or t==5 and'danger'or'social',d=(t==7 and 12 or t==5 and 8 or 0)-a.Pulse.edge(t),body=(eQ=='build'or eQ=='eng'or eQ=='fight')and'arms'or nil}end
local function zR(i)local c=a.st.hero
if c.cash<e6(i.id)then return d(-12685)end
if c.town~=i.town or not gt(i.id,c,i)then return d(-11882)end
if c.energy<6 then return d(-12686)end
end
local function tX(i,k)local g,f=by(i),e5(i)if g then g.rel=a.clamp(g.rel+k,0,100)
elseif f then f.bond=a.clamp(f.bond+k,0,100)end
end
local function d0(i,I,ss)local c=a.st.hero
local an={}local dP=ss and 2 or 1
local aS
if a.Rep.NAME[I]then
local ay=a.Rep.get(I)a.Rep.add(I,3*dP,true)aS={a.Rep.NAME[I],' +'..(a.Rep.get(I)-ay)}
elseif I=='earn'then an.cash=a.px((Q.category(i.id)==7 and 650 or 60)*dP);an.from='biz'elseif I=='dirty'then
an.cash=a.px(200);an.mark='crook'a.Secret.add('deal',i.town)a.Rep.add('crime',3,true)aS=d(-12687)elseif I=='risk'then a.Rep.add('police',-8,true);an.stress=6;aS={a.Rep.NAME.police,' -8'}
elseif I=='shame'then an.fame=-6
elseif I=='debt'then an.cash=-a.px(120);an.stress=3
elseif I=='meal'then an.stock=2*dP
elseif I=='skill'then an.skill=dP
elseif I=='repair'then an.cond=1;an.clean=5
elseif I=='joy'then an.mood=6*dP
elseif I=='health'then an.health=3*dP
elseif I=='rest'then an.stress=-4*dP;an.energy=5
elseif I=='clean'then an.clean=12*dP
elseif I=='rec'then an.rec=true
elseif I=='fame'then an.fame=2*dP
elseif I=='bond'then tX(i,5*dP);an.mood=4;aS={{'36G','36G'},' +'..5*dP}
else error('incident effect '..I)end
if ss and I=='repair'and(not c.home or c.home.town~=i.town)then an.cond=nil end
local a2=a.Self.apply(an,{unit=1,town=a.st.towns[i.town]})if aS then a2[#a2+1]=aS end
if ss then return a2 end
if#a2==0 then return d(-12689)end
return a.Self.words(a2)end
local function aC(i)local aj=zR(i)if aj then return aj end
local u,c=Q.deck:get(i.id),a.st.hero
local y=di(c)local k=e6(i.id)local e8=nE(i,u)if k>0 then a.pay('hero',{i.town,'biz'},k,'scene')end
local l,aW,a2=U.roll(e8,'incident'..i.id)
aO.fx({energy=-6})local gC
if l<0 then
gC=a.Self.words(a.Self.apply({stress=l==-2 and 5 or 2}))if u[2]=='dirty'then
a.Rep.add('police',-5,true);a.Self.mark('crook')gC=gC..d(-12690)end
else
gC=d0(i,u[2])if u[2]~='bond'then tX(i,2)end
local g=by(i)local fC=g and a.Memory.last(g)if g and i.uid and(not fC or fC.k~='assisted')then a.Memory.remember(g,'assisted')end
if l==0 then a.Mind.change(c,3);gC=gC..d(-12691)elseif l==2 then U.learn(u[1],2,'teacher')end
if u[5]then
y.wait[#y.wait+1]={id=i.id,town=i.town,uid=i.uid,kid=i.kid,born=i.born,due=a.st.day+7*u[5]}gC=gC..'\n'..a.F(d(-12692),u[5])end
end
return a.T(u[4])..' · '..gC..'\n'..U.say(l,aW,a2)
end
local jI={{'36L','36L'},{'36M','36M'},{'36N','36N'},{'36O','36O'},{'36P','36P'},{'36Q','36Q'},
{'36R','36R'},{'36S','36S'}}local function ji(i)local t=Q.category(i.id)if t==3 or t==4 then
tX(i,2)return a.Self.words(a.Self.apply({mood=2}))elseif t==5 then
a.Rep.add('crime',-3,true);a.Self.mark('honest')
return d0(i,'police')elseif t==6 then return d0(i,'press')elseif t==7 then U.learn('money',1);return d0(i,'rest')elseif t==8 then a.Self.mark('modest');return d0(i,'meal')elseif t==2 then a.Mind.change(a.st.hero,-2);return d(-12701)end
return a.Self.words(a.Self.apply({mood=2,trust=1}))end
a.Scene.def('incident',{t=function(i)return a.T(Dx[Q.category(i.id)])end,who=by,x=function(i)local u=Q.deck:get(i.id)local f=e5(i)return(f and a.Family.kidName(f)..' · 'or'')..a.T(u[3])..'\n'..a.T(U.SK[U.SKBY[u[1]]][2])..' · '..U.word(U.odds(nE(i,u)))
end,o={{function(i)local cL=e6(i.id)return a.T(Q.deck:get(i.id)[4])..d(-12702)..(cL>0 and' · '..a.money(cL)or'')end,aC,can=zR},{function(i)return a.T(jI[Q.category(i.id)])end,ji,can=function(i)if i.town~=a.st.hero.town or not gt(i.id,a.st.hero,i)then return d(-12703)end
end},{{'0p4','0p4'},function()end}}})function Q.resolve()local c,Y=a.st.hero,a.st.day
if not c.inc or c.dead then return end
local dQ=c.inc.wait
for j=#dQ,1,-1 do
local i=dQ[j]if Y>=i.due then
table.remove(dQ,j)if(not i.uid or by(i))and(not i.kid or e5(i))then
local u=Q.deck:get(i.id)local B4=d0(i,u[7],true)a.Press.tell('life',0,{u[3],u[6]},B4)U.cnt('followed')end
end
end
end
local mN={{'36W','36W'},{'1FZ','1FZ'},{'36X','36X'}}function Q.tick()local q,c=a.st,a.st.hero
if not c or c.dead then return end
Q.resolve()if c.army or c.jail or q.way or c.health<25 or c.ill and c.ill.sev==2 or a.Scene.waiting()>0
or q.story and q.story.pend and not q.story.off or q.day-c.day0<10 then return end
local y=di(c)if q.day<(y.next or 0)or q.days and q.day-(q.days.last or-10)<3 then return end
local z=Q.pick(c,q.day)if Q.offer(z)then
y.day=q.day
y.next=q.day+({36,19,8})[q.detail or 2]+a.hash(q.seed,q.day,z)%5
else y.next=q.day+5 end
end
a.on('night',Q.tick)local D_=s.screens.menu
s.screens.menu=function()local e,q=D_(),a.st
if q and q.hero and not q.hero.dead then
table.insert(e,4,{'b',d(-12706),function()q.detail=(q.detail or 2)%3+1;a.save();s.redraw()end,a.T(mN[q.detail or 2])})end
return e
end
end
do
local a=Sim
local s,d,aO,_,T,G=a.U,a.L,a.Hero,a.People,a.A,a.Town
local em={}a.Pulse=em
function em.trait(j)local b=a.Self.trail
local c=a.st.hero
return a.clamp(j==1 and b('honest')or j==2 and b('diligent')+math.min(3,c.skill//20)-b('modest')or j==3 and b('kind')+b('generous')
or j==4 and b('brave')-b('careful')or j==5 and b('diligent')+b('careful')or b('vain')+b('loyal'),-6,6)end
local BL={5,2,3,6,4,1,4,5}function em.edge(t)return em.trait(BL[t])end
local function fw(i,k)local g=a.Secret.find(i)if g then g.rel=a.clamp(g.rel+k,0,100)end
end
local function yk()if em.trait(3)<2 and em.trait(1)<3 then return d(-12707)end
end
a.Scene.def('newchief',{t={'36a','36a'},who=a.Secret.find,
x=function(i)return d(-12709)
end,o={{{'36c','36c'},function(i)a.Self.mark('honest');fw(i,4)return d(-12711)end},{{'36e','36e'},function(i)a.Self.mark('crook');fw(i,-8);a.Mind.change(a.st.hero,5)
return d(-12713)end},{{'36g','36g'},function(i)a.Self.mark('kind');fw(i,9);a.Check.learn('probe',2)return d(-12715)
end,can=yk}}})local function nx(g,c,ga)if not g.age or g.age<18 or g.mate or g.kin or not g.work then return end
local q=a.st
local j9=a.Memory.id(g)local e8=a.hash(q.seed,j9,ga,731)local ij=g.aim or a.hash(q.seed,j9,77)%3+1
g.aim=ij
local oM=g.work>0
local gd=oM and(g.grade or 1)or 0
local ay=g.means or 45
g.means=a.clamp(ay+(oM and gd+1 or-4)+(ij==3 and 1 or 0)+e8%9-5-(g.children or 0),0,100)if ay<80 and g.means>=80 or ay>15 and g.means<=15 then
a.news(g.means>=80 and{'36i','36i'}or{'36j','36j'},0,_.full(g))
end
if not g.wed and e8//10%100<(ij==2 and 5 or 2)then
g.wed=ga
a.news(g.ex and{'36k','36k'}or{'36l','36l'},0,_.full(g))elseif g.wed and ga-g.wed>=10 and g.age<45 and(g.children or 0)<3 and e8//1000%100<(ij==2 and 4 or 2)then
g.children=(g.children or 0)+1;g.wed=ga
a.news({'36m','36m'},0,_.full(g))end
if oM and gd<3 and e8//100000%100<(ij==1 and 8 or 3)then
gd=gd+1
if gd==3 and a.Career.member(c,2)==g and not c.job.chiefDay and a.Scene.push('newchief',{uid=j9})then
local ug=c.job.team
ug[1],ug[2]=j9,ug[1]c.job.chiefDay=q.day
else a.news({'36n','36n'},0,_.full(g))end
end
g.grade=math.max(1,gd)if g.town==c.town and g.rel+em.trait(1)+em.trait(3)>=65 and g.means>=55 and c.stock<3 and e8%4==0 then
g.means=g.means-6;c.stock=c.stock+2
a.news({'36o','36o'},0,_.full(g))end
end
em.advance=nx
a.on('week',function()local q=a.st
local c=q.hero
if q.day%28~=0 or not c or c.dead then return end
for C,b in ipairs(q.towns)do
local Ag,C,ls=G.labour(b)b.scarcity=ls>Ag and math.min(10,(ls-Ag)*20//ls)or nil
end
for C,g in ipairs(c.pp)do nx(g,c,q.day//28)end
end)function em.about(e,g)if g.sibling then e[#e+1]={'s',g.f and d(-12723)or d(-12724)}end
if not g.aim or g.mate then return end
e[#e+1]={'s',(g.aim==1 and d(-12725)or g.aim==2 and d(-12726)or d(-12727))..d(-12728)..' '..g.means..d(-12729)..' '..(g.work>0 and g.grade or 0)..'/3'
..(g.wed and d(-12730)..' '..(g.children or 0)or'')}end
a.Scene.def('division',{t={'36x','36x'},who=a.Secret.find,x={'36y','36y'},
o={{{'36z','36z'},function(i)local c=a.st.hero
a.pay('hero',{c.town,'folk'},math.max(1,c.cash//10),'gift')fw(i,20);a.Self.mark('generous')return d(-12734)end,can=function()if a.st.hero.cash<1 then return d(-12735)end end},
{{'370','370'},function(i)fw(i,-25);a.Self.mark('greedy');a.Mind.change(a.st.hero,8)return d(-12737)end},{{'372','372'},function(i)fw(i,10);a.Self.mark('honest')
return d(-12739)end,can=function(i)if not i.trust then return yk()end end}}})function em.inherit(ay,c,f,bw,oq)local q=a.st
local l=q.heritage[#q.heritage]l.heir=f and(f.f and 1 or 2)or bw and 3 or 4
local pJ=0
for I,x in pairs(q.biz and q.biz.f or{})do
local b=q.towns[I//1000]if b and a.Biz.of(b,I%1000)then x.family=true;pJ=pJ+1 end
end
l.firms=pJ
if not f then return end
local fy=ay.dead.cause
c.pred=(fy=='heart'or fy=='sugar')and fy or ay.pred
if ay.skill>=50 then c.skill=math.min(65,c.skill+5);c.talent=true end
for C,g in ipairs(oq)do
if g.contest or pJ>0 and g.rel<55 then
a.Scene.push('division',{uid=a.Memory.id(g),trust=g.rel>=65})break
end
end
end
local r6={{'0vw','0vw'},{'0vx','0vx'},{'0vy','0vy'},{'374','374'}}
function em.tree(e,c)for C,g in ipairs(c.pp)do
if g.sibling then e[#e+1]={'b',_.name(g),function()s.go('person',g)end,g.f and d(-12723)or d(-12724)}end
end
if c.pred then e[#e+1]={'s',(c.pred=='heart'and d(-12741)or d(-12742))..
d(-12743)}end
if c.talent then e[#e+1]={'s',d(-12744)}end
for C,l in ipairs(a.st.heritage or{})do
e[#e+1]={'t',(l.person and _.name(l.person)or l.who)..(l.heir and' → '..a.T(r6[l.heir])or'')
..((l.firms or 0)>0 and d(-12745)..' '..l.firms or'')}end
e[#e+1]={'g',{d(-3638),s.link('legacy')},{d(-3639),s.link('testament')}}end
local c5=' shift read walk stroll wash buy_food meal pray sport doctor medicine sleep_home '
local function iA(R,z)for j,f in ipairs(R or{})do if f==z then return j end end
end
function em.recent(z)if not z or not c5:find(' '..z..' ',1,true)then return end
local c=a.st.hero
local R=c.lastActs or{}c.lastActs=R
local j=iA(R,z)if j then table.remove(R,j)end
table.insert(R,1,z)R[5]=nil
end
s.screens.shortcuts=function()local c=a.st.hero
local e={{'h',d(-11342)}}if c.lastActs then
e[#e+1]={'s',d(-12746)}for C,z in ipairs(c.lastActs)do e[#e+1]=s.action(z)end
end
e[#e+1]={'t',d(-12747)}
for z in c5:gmatch('%S+')do
local j=iA(c.favs,z)e[#e+1]={'b',(j and'- 'or'+ ')..a.T(T.by[z].name),function()local R=c.favs or{}if j then table.remove(R,j)elseif#R<2 then R[#R+1]=z end
c.favs=R
end,nil,not j and c.favs and#c.favs>=2 and d(-12748)or nil}
end
return e
end
s.screens.overview=function()local q,c=a.st,a.st.hero
local e={{'h',d(-11341)}}local function aK(ah,c6,s5)e[#e+1]={'b',ah,s.link(c6),s5}end
if c.ill or c.inj or c.health<40 then aK(d(-12749),'clinic')end
if(c.burnout or 0)>=60 then aK(d(-12750),'week_plan')end
if c.stock<3 then e[#e+1]=s.action('buy_food',nil,nil,d(-12751))end
if not c.home then aK(d(-12752),'home')end
if(c.stress or 0)>=60 then aK(d(-12753),'schedule')end
if q.story and q.story.pend and not q.story.off then aK(d(-12754),'story')end
if q.wk and(q.wk.rem or 0)>0 then aK(d(-12755),'week_plan',q.wk.rem..d(-1304))end
local cd,cE=a.Money.service(4)if cE>0 then aK(d(-12756),'bank')end
local bY
for C,D in ipairs(c.prom or{})do bY=math.min(bY or D.due,D.due)end
aK(d(-11831),'duties',bY and math.max(0,bY-q.day)..d(-1304)or nil)
aK(d(-11383),'budget',a.Funds.signed(a.Funds.forecast(4).net-cd))if aO.town().scarcity then e[#e+1]={'s',d(-12757)..aO.town().scarcity..'%'}end
aK(d(-12758),'tree')aK(d(-12759),'stops')aK(d(-12760),'performance')e[#e+1]={'t',d(-12761)}for C,l in ipairs(c.reviews or{})do
e[#e+1]={'r',d(-12762)..' '..(l[1]+1)..'–'..(l[1]+l[2]),a.Funds.signed(l[3])}e[#e+1]={'s',a.F(d(-12763),l[4],l[5],l[6],l[7])}end
return e
end
s.screens.performance=function()
return{{'h','LifeSim '..a.ver},{'r',d(-12764),a.memKB()..' KiB'},{'r',d(-12765),a.Log.peak..' KiB'},{'s',a.Log.at..' · '..tostring(a.bankMode)},{'b',d(-784),s.link('log')},{'b',d(-12766),function()a.collect()end}}
end
end

end}
