return{function()
do
local a=Sim
local P,U,aP,s,d=a.Incidents,a.Check,a.Hero,a.U,a.L
local DP={{'366','366'},{'367','367'},{'0FC','0FC'},{'368','368'},{'369','369'},{'36A','36A'},{'36B','36B'},{'36C','36C'}}
local sN={60,140,190,240,270,295,325,350}function P.category(z)for j,fJ in ipairs(sN)do if z<=fJ then return j end end
end
local function bz(i)if i.uid then return a.Secret.find(i)end
end
local function e9(i)local f=i.kid and a.st.fam and a.st.fam.kids[i.kid]
if f and f.b==i.born then return f end
end
local function ab(b)return b.home and b.home.town==b.town and a.Town.isOpen(aP.town(),b.home.plot)end
local function fa(z)if P.category(z)==7 then return a.px(500+(z%4)*150)end
return 0
end
local function gz(z,b,i)if(z==30 or z==106)and not a.winter()then return end
if(z==24 or z==43 or z==329)and(a.month()<7 or a.month()>10)then return end
if z==44 and a.winter()then return end
if z<=30 then return ab(b)end
if z<=60 then return true end
if z<=140 then
local B=b.job
if not B or B.town~=b.town or not a.Town.isOpen(aP.town(),B.plot)then return end
local eS=z>=137 and 11 or 1+(z-61)//8
if a.Career.field(B)~=eS then return end
if eS==1 then return B.tier>=3 and b.edu>=2 end
if eS==3 then return B.tier>=2 and b.edu>=2 end
return true
end
if z<=160 then
for j,f in ipairs(a.st.fam and a.st.fam.kids or{})do
if not f.away and a.Family.age(f)>=7 and a.Family.age(f)<18 and(not i or e9(i)==f)then return j end
end
return
end
if z<=220 then
for C,g in ipairs(b.pp)do
if g.town==b.town and(not i or i.uid and i.uid==g.uid)then
if z<=175 and g.mate or z>=176 and z<=190 and g.kin or
z>=191 and not g.kin and not g.mate and g.rel>=20 and g.age>=18 then return g end
end
end
return
end
if z<=255 then return true end
if z<=270 then return a.Self.is('record')or a.Self.trail('crook')>0 or a.Rep.get('crime')>=8 or a.Self.class(b)<=2 end
if z<=290 then return aP.age()>=18 end
if z<=295 then return b.mayor==b.town end
if z<=325 then return a.Self.class(b)>=4 and b.cash>=fa(z)end
if z<=340 then return a.Self.class(b)<=2 end
return not b.home and a.Self.class(b)<=2
end
P.fits=gz
local function dm(b)if not b.inc then b.inc={seen={},wait={},last={}}end
return b.inc
end
local FZ={56,42,35,56,112,84,84,35}local function Ch(t,b,x,Y)local eJ=(sN[t-1]or 0)+1
local b7=sN[t]-eJ+1
local lL=a.hash(a.st.seed,Y,t,33)%b7
for k=0,b7-1 do
local z=eJ+(lL+17*k)%b7
if k==0 and t==6 and b.mayor==b.town and lL%2==0 then
local iK=291+lL%5
if not x.seen[iK]or Y-x.seen[iK]>=672 then return iK end
end
local fJ=x.seen[z]
if(not fJ or Y-fJ>=672)and gz(z,b)and(#x.wait<8 or not P.deck:get(z)[5])then return z end
end
end
function P.pick(b,Y)local x=dm(b)local ar,av=nil,0
for t,b_ in ipairs(FZ)do
local bg=Y-(x.last[t]or(b.day0-b_))if bg>=b_ then
local bt=math.min(300,bg*100//b_)+a.hash(a.st.seed,Y,t)%80
if t==3 and(b.stress or 0)>50 or t==5 and a.Self.trail('crook')>=3 or t==6 and b.mayor then bt=bt+60 end
if bt>av then
local z=Ch(t,b,x,Y)if z then ar,av=z,bt end
end
end
end
return ar
end
function P.offer(z)local b,q=a.st.hero,a.st
if not z or z<1 or z>P.deck.n or b.dead or b.army or b.jail or q.way or a.Scene.waiting()>0 then return end
local oK=gz(z,b)if not oK then return end
local x=dm(b)if#x.wait>=8 and P.deck:get(z)[5]then return end
local i={id=z,town=b.town}if type(oK)=='table'then i.uid=a.Memory.id(oK)elseif z>=141 and z<=160 then i.kid,i.born=oK,q.fam.kids[oK].b end
if not a.Scene.push('incident',i)then return end
x.seen[z],x.last[P.category(z)]=q.day,q.day
return true
end
local F2={build=1,eng=4,cook=3,talk=5,probe=9,surv=2,lead=11,money=4,teach=5,trade=5,mind=8,law=4,manage=10,drive=3,med=4,speech=5,fight=1,sneak=3}
local sB={'careful','diligent','loyal','kind','honest','brave','generous','diligent'}local function nO(i,u)local t=P.category(i.id)local eV,f=u[1],e9(i)return{s={F2[eV],t==2 and 10 or 6},sk=eV,p=bz(i)or(f and{rel=f.bond}),history=u[2]=='dirty'and'crook'or sB[t],g=a.Rep.NAME[u[2]]and u[2]or nil,
dom=eV=='med'and'med'or t==2 and'work'or t==5 and'danger'or'social',d=(t==7 and 12 or t==5 and 8 or 0)-a.Pulse.edge(t),body=(eV=='build'or eV=='eng'or eV=='fight')and'arms'or nil}end
local function z7(i)local b=a.st.hero
if b.cash<fa(i.id)then return d(-12685)end
if b.town~=i.town or not gz(i.id,b,i)then return d(-11882)end
if b.energy<6 then return d(-12686)end
end
local function t9(i,k)local g,f=bz(i),e9(i)if g then g.rel=a.clamp(g.rel+k,0,100)
elseif f then f.bond=a.clamp(f.bond+k,0,100)end
end
local function d6(i,I,sD)local b=a.st.hero
local an={}local dS=sD and 2 or 1
local aT
if a.Rep.NAME[I]then
local az=a.Rep.get(I)a.Rep.add(I,3*dS,true)aT={a.Rep.NAME[I],' +'..(a.Rep.get(I)-az)}
elseif I=='earn'then an.cash=a.px((P.category(i.id)==7 and 650 or 60)*dS);an.from='biz'elseif I=='dirty'then
an.cash=a.px(200);an.mark='crook'a.Secret.add('deal',i.town)a.Rep.add('crime',3,true)aT=d(-12687)elseif I=='risk'then a.Rep.add('police',-8,true);an.stress=6;aT={a.Rep.NAME.police,' -8'}
elseif I=='shame'then an.fame=-6
elseif I=='debt'then an.cash=-a.px(120);an.stress=3
elseif I=='meal'then an.stock=2*dS
elseif I=='skill'then an.skill=dS
elseif I=='repair'then an.cond=1;an.clean=5
elseif I=='joy'then an.mood=6*dS
elseif I=='health'then an.health=3*dS
elseif I=='rest'then an.stress=-4*dS;an.energy=5
elseif I=='clean'then an.clean=12*dS
elseif I=='rec'then an.rec=true
elseif I=='fame'then an.fame=2*dS
elseif I=='bond'then t9(i,5*dS);an.mood=4;aT={{'36G','36G'},' +'..5*dS}
else error('incident effect '..I)end
if sD and I=='repair'and(not b.home or b.home.town~=i.town)then an.cond=nil end
local a3=a.Self.apply(an,{unit=1,town=a.st.towns[i.town]})if aT then a3[#a3+1]=aT end
if sD then return a3 end
if#a3==0 then return d(-12689)end
return a.Self.words(a3)end
local function aD(i)local aj=z7(i)if aj then return aj end
local u,b=P.deck:get(i.id),a.st.hero
local x=dm(b)local k=fa(i.id)local fc=nO(i,u)if k>0 then a.pay('hero',{i.town,'biz'},k,'scene')end
local l,aX,a3=U.roll(fc,'incident'..i.id)
aP.fx({energy=-6})local gI
if l<0 then
gI=a.Self.words(a.Self.apply({stress=l==-2 and 5 or 2}))if u[2]=='dirty'then
a.Rep.add('police',-5,true);a.Self.mark('crook')gI=gI..d(-12690)end
else
gI=d6(i,u[2])if u[2]~='bond'then t9(i,2)end
local g=bz(i)local fJ=g and a.Memory.last(g)if g and i.uid and(not fJ or fJ.k~='assisted')then a.Memory.remember(g,'assisted')end
if l==0 then a.Mind.change(b,3);gI=gI..d(-12691)elseif l==2 then U.learn(u[1],2,'teacher')end
if u[5]then
x.wait[#x.wait+1]={id=i.id,town=i.town,uid=i.uid,kid=i.kid,born=i.born,due=a.st.day+7*u[5]}gI=gI..'\n'..a.F(d(-12692),u[5])end
end
return a.T(u[4])..' · '..gI..'\n'..U.say(l,aX,a3)
end
local jT={{'36L','36L'},{'36M','36M'},{'36N','36N'},{'36O','36O'},{'36P','36P'},{'36Q','36Q'},
{'36R','36R'},{'36S','36S'}}local function ju(i)local t=P.category(i.id)if t==3 or t==4 then
t9(i,2)return a.Self.words(a.Self.apply({mood=2}))elseif t==5 then
a.Rep.add('crime',-3,true);a.Self.mark('honest')
return d6(i,'police')elseif t==6 then return d6(i,'press')elseif t==7 then U.learn('money',1);return d6(i,'rest')elseif t==8 then a.Self.mark('modest');return d6(i,'meal')elseif t==2 then a.Mind.change(a.st.hero,-2);return d(-12701)end
return a.Self.words(a.Self.apply({mood=2,trust=1}))end
a.Scene.def('incident',{t=function(i)return a.T(DP[P.category(i.id)])end,who=bz,x=function(i)local u=P.deck:get(i.id)local f=e9(i)return(f and a.Family.kidName(f)..' · 'or'')..a.T(u[3])..'\n'..a.T(U.SK[U.SKBY[u[1]]][2])..' · '..U.word(U.odds(nO(i,u)))
end,o={{function(i)local cO=fa(i.id)return a.T(P.deck:get(i.id)[4])..d(-12702)..(cO>0 and' · '..a.money(cO)or'')end,aD,can=z7},{function(i)return a.T(jT[P.category(i.id)])end,ju,can=function(i)if i.town~=a.st.hero.town or not gz(i.id,a.st.hero,i)then return d(-12703)end
end},{{'0p4','0p4'},function()end}}})function P.resolve()local b,Y=a.st.hero,a.st.day
if not b.inc or b.dead then return end
local dT=b.inc.wait
for j=#dT,1,-1 do
local i=dT[j]if Y>=i.due then
table.remove(dT,j)if(not i.uid or bz(i))and(not i.kid or e9(i))then
local u=P.deck:get(i.id)local Cm=d6(i,u[7],true)a.Press.tell('life',0,{u[3],u[6]},Cm)U.cnt('followed')end
end
end
end
local mY={{'36W','36W'},{'1FZ','1FZ'},{'36X','36X'}}function P.tick()local q,b=a.st,a.st.hero
if not b or b.dead then return end
P.resolve()if b.army or b.jail or q.way or b.health<25 or b.ill and b.ill.sev==2 or a.Scene.waiting()>0
or q.story and q.story.pend and not q.story.off or q.day-b.day0<10 then return end
local x=dm(b)if q.day<(x.next or 0)or q.days and q.day-(q.days.last or-10)<3 then return end
local z=P.pick(b,q.day)if P.offer(z)then
x.day=q.day
x.next=q.day+({36,19,8})[q.detail or 2]+a.hash(q.seed,q.day,z)%5
else x.next=q.day+5 end
end
a.on('night',P.tick)local Eh=s.screens.menu
s.screens.menu=function()local e,q=Eh(),a.st
if q and q.hero and not q.hero.dead then
table.insert(e,4,{'b',d(-12706),function()q.detail=(q.detail or 2)%3+1;a.save();s.redraw()end,a.T(mY[q.detail or 2])})end
return e
end
end
do
local a=Sim
local s,d,aP,_,T,G=a.U,a.L,a.Hero,a.People,a.A,a.Town
local es={}a.Pulse=es
function es.trait(j)local c=a.Self.trail
local b=a.st.hero
return a.clamp(j==1 and c('honest')or j==2 and c('diligent')+math.min(3,b.skill//20)-c('modest')or j==3 and c('kind')+c('generous')
or j==4 and c('brave')-c('careful')or j==5 and c('diligent')+c('careful')or c('vain')+c('loyal'),-6,6)end
local B1={5,2,3,6,4,1,4,5}function es.edge(t)return es.trait(B1[t])end
local function fF(i,k)local g=a.Secret.find(i)if g then g.rel=a.clamp(g.rel+k,0,100)end
end
local function yy()if es.trait(3)<2 and es.trait(1)<3 then return d(-12707)end
end
a.Scene.def('newchief',{t={'36a','36a'},who=a.Secret.find,
x=function(i)return d(-12709)
end,o={{{'36c','36c'},function(i)a.Self.mark('honest');fF(i,4)return d(-12711)end},{{'36e','36e'},function(i)a.Self.mark('crook');fF(i,-8);a.Mind.change(a.st.hero,5)
return d(-12713)end},{{'36g','36g'},function(i)a.Self.mark('kind');fF(i,9);a.Check.learn('probe',2)return d(-12715)
end,can=yy}}})local function nH(g,b,gf)if not g.age or g.age<18 or g.mate or g.kin or not g.work then return end
local q=a.st
local km=a.Memory.id(g)local fc=a.hash(q.seed,km,gf,731)local iw=g.aim or a.hash(q.seed,km,77)%3+1
g.aim=iw
local oZ=g.work>0
local gi=oZ and(g.grade or 1)or 0
local az=g.means or 45
g.means=a.clamp(az+(oZ and gi+1 or-4)+(iw==3 and 1 or 0)+fc%9-5-(g.children or 0),0,100)if az<80 and g.means>=80 or az>15 and g.means<=15 then
a.news(g.means>=80 and{'36i','36i'}or{'36j','36j'},0,_.full(g))
end
if not g.wed and fc//10%100<(iw==2 and 5 or 2)then
g.wed=gf
a.news(g.ex and{'36k','36k'}or{'36l','36l'},0,_.full(g))elseif g.wed and gf-g.wed>=10 and g.age<45 and(g.children or 0)<3 and fc//1000%100<(iw==2 and 4 or 2)then
g.children=(g.children or 0)+1;g.wed=gf
a.news({'36m','36m'},0,_.full(g))end
if oZ and gi<3 and fc//100000%100<(iw==1 and 8 or 3)then
gi=gi+1
if gi==3 and a.Career.member(b,2)==g and not b.job.chiefDay and a.Scene.push('newchief',{uid=km})then
local us=b.job.team
us[1],us[2]=km,us[1]b.job.chiefDay=q.day
else a.news({'36n','36n'},0,_.full(g))end
end
g.grade=math.max(1,gi)if g.town==b.town and g.rel+es.trait(1)+es.trait(3)>=65 and g.means>=55 and b.stock<3 and fc%4==0 then
g.means=g.means-6;b.stock=b.stock+2
a.news({'36o','36o'},0,_.full(g))end
end
es.advance=nH
a.on('week',function()local q=a.st
local b=q.hero
if q.day%28~=0 or not b or b.dead then return end
for C,c in ipairs(q.towns)do
local Aw,C,lE=G.labour(c)c.scarcity=lE>Aw and math.min(10,(lE-Aw)*20//lE)or nil
end
for C,g in ipairs(b.pp)do nH(g,b,q.day//28)end
end)function es.about(e,g)if g.sibling then e[#e+1]={'s',g.f and d(-12723)or d(-12724)}end
if not g.aim or g.mate then return end
e[#e+1]={'s',(g.aim==1 and d(-12725)or g.aim==2 and d(-12726)or d(-12727))..d(-12728)..' '..g.means..d(-12729)..' '..(g.work>0 and g.grade or 0)..'/3'
..(g.wed and d(-12730)..' '..(g.children or 0)or'')}end
a.Scene.def('division',{t={'36x','36x'},who=a.Secret.find,x={'36y','36y'},
o={{{'36z','36z'},function(i)local b=a.st.hero
a.pay('hero',{b.town,'folk'},math.max(1,b.cash//10),'gift')fF(i,20);a.Self.mark('generous')return d(-12734)end,can=function()if a.st.hero.cash<1 then return d(-12735)end end},
{{'370','370'},function(i)fF(i,-25);a.Self.mark('greedy');a.Mind.change(a.st.hero,8)return d(-12737)end},{{'372','372'},function(i)fF(i,10);a.Self.mark('honest')
return d(-12739)end,can=function(i)if not i.trust then return yy()end end}}})function es.inherit(az,b,f,bx,oE)local q=a.st
local l=q.heritage[#q.heritage]l.heir=f and(f.f and 1 or 2)or bx and 3 or 4
local pU=0
for I,y in pairs(q.biz and q.biz.f or{})do
local c=q.towns[I//1000]if c and a.Biz.of(c,I%1000)then y.family=true;pU=pU+1 end
end
l.firms=pU
if not f then return end
local fG=az.dead.cause
b.pred=(fG=='heart'or fG=='sugar')and fG or az.pred
if az.skill>=50 then b.skill=math.min(65,b.skill+5);b.talent=true end
for C,g in ipairs(oE)do
if g.contest or pU>0 and g.rel<55 then
a.Scene.push('division',{uid=a.Memory.id(g),trust=g.rel>=65})break
end
end
end
local sh={{'0vw','0vw'},{'0vx','0vx'},{'0vy','0vy'},{'374','374'}}
function es.tree(e,b)for C,g in ipairs(b.pp)do
if g.sibling then e[#e+1]={'b',_.name(g),function()s.go('person',g)end,g.f and d(-12723)or d(-12724)}end
end
if b.pred then e[#e+1]={'s',(b.pred=='heart'and d(-12741)or d(-12742))..
d(-12743)}end
if b.talent then e[#e+1]={'s',d(-12744)}end
for C,l in ipairs(a.st.heritage or{})do
e[#e+1]={'t',(l.person and _.name(l.person)or l.who)..(l.heir and' → '..a.T(sh[l.heir])or'')
..((l.firms or 0)>0 and d(-12745)..' '..l.firms or'')}end
e[#e+1]={'g',{d(-3638),s.link('legacy')},{d(-3639),s.link('testament')}}end
local c8=' shift read walk stroll wash buy_food meal pray sport doctor medicine sleep_home '
local function iN(R,z)for j,f in ipairs(R or{})do if f==z then return j end end
end
function es.recent(z)if not z or not c8:find(' '..z..' ',1,true)then return end
local b=a.st.hero
local R=b.lastActs or{}b.lastActs=R
local j=iN(R,z)if j then table.remove(R,j)end
table.insert(R,1,z)R[5]=nil
end
s.screens.shortcuts=function()local b=a.st.hero
local e={{'h',d(-11342)}}if b.lastActs then
e[#e+1]={'s',d(-12746)}for C,z in ipairs(b.lastActs)do e[#e+1]=s.action(z)end
end
e[#e+1]={'t',d(-12747)}
for z in c8:gmatch('%S+')do
local j=iN(b.favs,z)e[#e+1]={'b',(j and'- 'or'+ ')..a.T(T.by[z].name),function()local R=b.favs or{}if j then table.remove(R,j)elseif#R<2 then R[#R+1]=z end
b.favs=R
end,nil,not j and b.favs and#b.favs>=2 and d(-12748)or nil}
end
return e
end
s.screens.overview=function()local q,b=a.st,a.st.hero
local e={{'h',d(-11341)}}local function aJ(ah,c9,th)e[#e+1]={'b',ah,s.link(c9),th}end
if b.ill or b.inj or b.health<40 then aJ(d(-12749),'clinic')end
if(b.burnout or 0)>=60 then aJ(d(-12750),'week_plan')end
if b.stock<3 then e[#e+1]=s.action('buy_food',nil,nil,d(-12751))end
if not b.home then aJ(d(-12752),'home')end
if(b.stress or 0)>=60 then aJ(d(-12753),'schedule')end
if q.story and q.story.pend and not q.story.off then aJ(d(-12754),'story')end
if q.wk and(q.wk.rem or 0)>0 then aJ(d(-12755),'week_plan',q.wk.rem..d(-1304))end
local ci,cG=a.Money.service(4)if cG>0 then aJ(d(-12756),'bank')end
local b_
for C,D in ipairs(b.prom or{})do b_=math.min(b_ or D.due,D.due)end
aJ(d(-11831),'duties',b_ and math.max(0,b_-q.day)..d(-1304)or nil)
aJ(d(-11383),'budget',a.Funds.signed(a.Funds.forecast(4).net-ci))if aP.town().scarcity then e[#e+1]={'s',d(-12757)..aP.town().scarcity..'%'}end
aJ(d(-12758),'tree')aJ(d(-12759),'stops')aJ(d(-12760),'performance')e[#e+1]={'t',d(-12761)}for C,l in ipairs(b.reviews or{})do
e[#e+1]={'r',d(-12762)..' '..(l[1]+1)..'–'..(l[1]+l[2]),a.Funds.signed(l[3])}e[#e+1]={'s',a.F(d(-12763),l[4],l[5],l[6],l[7])}end
return e
end
s.screens.performance=function()
return{{'h','LifeSim '..a.ver},{'r',d(-12764),a.memKB()..' KiB'},{'r',d(-12765),a.Log.peak..' KiB'},{'s',a.Log.at..' · '..tostring(a.bankMode)},{'b',d(-784),s.link('log')},{'b',d(-12766),function()a.collect()end}}
end
end

end}
