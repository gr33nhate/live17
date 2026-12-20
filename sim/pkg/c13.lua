return{function()
do
local a=Sim
local S,U,aO,s,d=a.Incidents,a.Check,a.Hero,a.U,a.L
local Db={{'366','366'},{'367','367'},{'0FC','0FC'},{'368','368'},{'369','369'},{'36A','36A'},{'36B','36B'},{'36C','36C'}}
local sm={60,140,190,240,270,295,325,350}function S.category(z)for k,eC in ipairs(sm)do if z<=eC then return k end end
end
local function bx(i)if i.uid then return a.Secret.find(i)end
end
local function e5(i)local f=i.kid and a.st.fam and a.st.fam.kids[i.kid]
if f and f.b==i.born then return f end
end
local function ab(c)return c.home and c.home.town==c.town and a.Town.isOpen(aO.town(),c.home.plot)end
local function e6(z)if S.category(z)==7 then return a.px(500+(z%4)*150)end
return 0
end
local function gv(z,c,i)if(z==30 or z==106)and not a.winter()then return end
if(z==24 or z==43 or z==329)and(a.month()<7 or a.month()>10)then return end
if z==44 and a.winter()then return end
if z<=30 then return ab(c)end
if z<=60 then return true end
if z<=140 then
local B=c.job
if not B or B.town~=c.town or not a.Town.isOpen(aO.town(),B.plot)then return end
local eL=z>=137 and 11 or 1+(z-61)//8
if a.Career.field(B)~=eL then return end
if eL==1 then return B.tier>=3 and c.edu>=2 end
if eL==3 then return B.tier>=2 and c.edu>=2 end
return true
end
if z<=160 then
for k,f in ipairs(a.st.fam and a.st.fam.kids or{})do
if not f.away and a.Family.age(f)>=7 and a.Family.age(f)<18 and(not i or e5(i)==f)then return k end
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
S.fits=gv
local function de(c)if not c.inc then c.inc={seen={},wait={},last={}}end
return c.inc
end
local Fe={56,42,35,56,112,84,84,35}local function BJ(u,c,y,Y)local eE=(sm[u-1]or 0)+1
local bW=sm[u]-eE+1
local lw=a.hash(a.st.seed,Y,u,33)%bW
for j=0,bW-1 do
local z=eE+(lw+17*j)%bW
if j==0 and u==6 and c.mayor==c.town and lw%2==0 then
local iz=291+lw%5
if not y.seen[iz]or Y-y.seen[iz]>=672 then return iz end
end
local eC=y.seen[z]
if(not eC or Y-eC>=672)and gv(z,c)and(#y.wait<8 or not S.deck:get(z)[5])then return z end
end
end
function S.pick(c,Y)local y=de(c)local aq,ax=nil,0
for u,b1 in ipairs(Fe)do
local be=Y-(y.last[u]or(c.day0-b1))if be>=b1 then
local bs=math.min(300,be*100//b1)+a.hash(a.st.seed,Y,u)%80
if u==3 and(c.stress or 0)>50 or u==5 and a.Self.trail('crook')>=3 or u==6 and c.mayor then bs=bs+60 end
if bs>ax then
local z=BJ(u,c,y,Y)if z then aq,ax=z,bs end
end
end
end
return aq
end
function S.offer(z)local c,q=a.st.hero,a.st
if not z or z<1 or z>S.deck.n or c.dead or c.army or c.jail or q.way or a.Scene.waiting()>0 then return end
local oq=gv(z,c)if not oq then return end
local y=de(c)if#y.wait>=8 and S.deck:get(z)[5]then return end
local i={id=z,town=c.town}if type(oq)=='table'then i.uid=a.Memory.id(oq)elseif z>=141 and z<=160 then i.kid,i.born=oq,q.fam.kids[oq].b end
if not a.Scene.push('incident',i)then return end
y.seen[z],y.last[S.category(z)]=q.day,q.day
return true
end
local Fi={build=1,eng=4,cook=3,talk=5,probe=9,surv=2,lead=11,money=4,teach=5,trade=5,mind=8,law=4,manage=10,drive=3,med=4,speech=5,fight=1,sneak=3}
local sb={'careful','diligent','loyal','kind','honest','brave','generous','diligent'}local function nx(i,t)local u=S.category(i.id)local eO,f=t[1],e5(i)return{s={Fi[eO],u==2 and 10 or 6},sk=eO,p=bx(i)or(f and{rel=f.bond}),history=t[2]=='dirty'and'crook'or sb[u],g=a.Rep.NAME[t[2]]and t[2]or nil,
dom=eO=='med'and'med'or u==2 and'work'or u==5 and'danger'or'social',d=(u==7 and 12 or u==5 and 8 or 0)-a.Pulse.edge(u),body=(eO=='build'or eO=='eng'or eO=='fight')and'arms'or nil}end
local function zA(i)local c=a.st.hero
if c.cash<e6(i.id)then return d(-12685)end
if c.town~=i.town or not gv(i.id,c,i)then return d(-11882)end
if c.energy<6 then return d(-12686)end
end
local function tH(i,j)local g,f=bx(i),e5(i)if g then g.rel=a.clamp(g.rel+j,0,100)
elseif f then f.bond=a.clamp(f.bond+j,0,100)end
end
local function d_(i,I,sc)local c=a.st.hero
local an={}local dO=sc and 2 or 1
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
elseif I=='bond'then tH(i,5*dO);an.mood=4;aR={{'36G','36G'},' +'..5*dO}
else error('incident effect '..I)end
if sc and I=='repair'and(not c.home or c.home.town~=i.town)then an.cond=nil end
local a1=a.Self.apply(an,{unit=1,town=a.st.towns[i.town]})if aR then a1[#a1+1]=aR end
if sc then return a1 end
if#a1==0 then return d(-12689)end
return a.Self.words(a1)end
local function aD(i)local aj=zA(i)if aj then return aj end
local t,c=S.deck:get(i.id),a.st.hero
local y=de(c)local j=e6(i.id)local e9=nx(i,t)if j>0 then a.pay('hero',{i.town,'biz'},j,'scene')end
local l,aX,a1=U.roll(e9,'incident'..i.id)
aO.fx({energy=-6})local gE
if l<0 then
gE=a.Self.words(a.Self.apply({stress=l==-2 and 5 or 2}))if t[2]=='dirty'then
a.Rep.add('police',-5,true);a.Self.mark('crook')gE=gE..d(-12690)end
else
gE=d_(i,t[2])if t[2]~='bond'then tH(i,2)end
local g=bx(i)local eC=g and a.Memory.last(g)if g and i.uid and(not eC or eC.k~='assisted')then a.Memory.remember(g,'assisted')end
if l==0 then a.Mind.change(c,3);gE=gE..d(-12691)elseif l==2 then U.learn(t[1],2,'teacher')end
if t[5]then
y.wait[#y.wait+1]={id=i.id,town=i.town,uid=i.uid,kid=i.kid,born=i.born,due=a.st.day+7*t[5]}gE=gE..'\n'..a.F(d(-12692),t[5])end
end
return a.T(t[4])..' · '..gE..'\n'..U.say(l,aX,a1)
end
local jB={{'36L','36L'},{'36M','36M'},{'36N','36N'},{'36O','36O'},{'36P','36P'},{'36Q','36Q'},
{'36R','36R'},{'36S','36S'}}local function jd(i)local u=S.category(i.id)if u==3 or u==4 then
tH(i,2)return a.Self.words(a.Self.apply({mood=2}))elseif u==5 then
a.Rep.add('crime',-3,true);a.Self.mark('honest')
return d_(i,'police')elseif u==6 then return d_(i,'press')elseif u==7 then U.learn('money',1);return d_(i,'rest')elseif u==8 then a.Self.mark('modest');return d_(i,'meal')elseif u==2 then a.Mind.change(a.st.hero,-2);return d(-12701)end
return a.Self.words(a.Self.apply({mood=2,trust=1}))end
a.Scene.def('incident',{t=function(i)return a.T(Db[S.category(i.id)])end,who=bx,x=function(i)local t=S.deck:get(i.id)local f=e5(i)return(f and a.Family.kidName(f)..' · 'or'')..a.T(t[3])..'\n'..a.T(U.SK[U.SKBY[t[1]]][2])..' · '..U.word(U.odds(nx(i,t)))
end,o={{function(i)local cN=e6(i.id)return a.T(S.deck:get(i.id)[4])..d(-12702)..(cN>0 and' · '..a.money(cN)or'')end,aD,can=zA},{function(i)return a.T(jB[S.category(i.id)])end,jd,can=function(i)if i.town~=a.st.hero.town or not gv(i.id,a.st.hero,i)then return d(-12703)end
end},{{'0p4','0p4'},function()end}}})function S.resolve()local c,Y=a.st.hero,a.st.day
if not c.inc or c.dead then return end
local dP=c.inc.wait
for k=#dP,1,-1 do
local i=dP[k]if Y>=i.due then
table.remove(dP,k)if(not i.uid or bx(i))and(not i.kid or e5(i))then
local t=S.deck:get(i.id)local BN=d_(i,t[7],true)a.Press.tell('life',0,{t[3],t[6]},BN)U.cnt('followed')end
end
end
end
local mI={{'36W','36W'},{'1FZ','1FZ'},{'36X','36X'}}function S.tick()local q,c=a.st,a.st.hero
if not c or c.dead then return end
S.resolve()if c.army or c.jail or q.way or c.health<25 or c.ill and c.ill.sev==2 or a.Scene.waiting()>0
or q.story and q.story.pend and not q.story.off or q.day-c.day0<10 then return end
local y=de(c)if q.day<(y.next or 0)or q.days and q.day-(q.days.last or-10)<3 then return end
local z=S.pick(c,q.day)if S.offer(z)then
y.day=q.day
y.next=q.day+({36,19,8})[q.detail or 2]+a.hash(q.seed,q.day,z)%5
else y.next=q.day+5 end
end
a.on('night',S.tick)local DC=s.screens.menu
s.screens.menu=function()local e,q=DC(),a.st
if q and q.hero and not q.hero.dead then
table.insert(e,4,{'b',d(-12706),function()q.detail=(q.detail or 2)%3+1;a.save();s.redraw()end,a.T(mI[q.detail or 2])})end
return e
end
end
do
local a=Sim
local s,d,aO,_,T,G=a.U,a.L,a.Hero,a.People,a.A,a.Town
local dp={}a.Pulse=dp
function dp.trait(k)local b=a.Self.trail
local c=a.st.hero
return a.clamp(k==1 and b('honest')or k==2 and b('diligent')+math.min(3,c.skill//20)-b('modest')or k==3 and b('kind')+b('generous')
or k==4 and b('brave')-b('careful')or k==5 and b('diligent')+b('careful')or b('vain')+b('loyal'),-6,6)end
local Bs={5,2,3,6,4,1,4,5}function dp.edge(u)return dp.trait(Bs[u])end
local function fz(i,j)local g=a.Secret.find(i)if g then g.rel=a.clamp(g.rel+j,0,100)end
end
local function x2()if dp.trait(3)<2 and dp.trait(1)<3 then return d(-12707)end
end
a.Scene.def('newchief',{t={'36a','36a'},who=a.Secret.find,
x=function(i)return d(-12709)
end,o={{{'36c','36c'},function(i)a.Self.mark('honest');fz(i,4)return d(-12711)end},{{'36e','36e'},function(i)a.Self.mark('crook');fz(i,-8);a.Mind.change(a.st.hero,5)
return d(-12713)end},{{'36g','36g'},function(i)a.Self.mark('kind');fz(i,9);a.Check.learn('probe',2)return d(-12715)
end,can=x2}}})local function nr(g,c,gc)if not g.age or g.age<18 or g.mate or g.kin or not g.work then return end
local q=a.st
local j2=a.Memory.id(g)local e9=a.hash(q.seed,j2,gc,731)local ii=g.aim or a.hash(q.seed,j2,77)%3+1
g.aim=ii
local oC=g.work>0
local gg=oC and(g.grade or 1)or 0
local ay=g.means or 45
g.means=a.clamp(ay+(oC and gg+1 or-4)+(ii==3 and 1 or 0)+e9%9-5-(g.children or 0),0,100)if ay<80 and g.means>=80 or ay>15 and g.means<=15 then
a.news(g.means>=80 and{'36i','36i'}or{'36j','36j'},0,_.full(g))
end
if not g.wed and e9//10%100<(ii==2 and 5 or 2)then
g.wed=gc
a.news(g.ex and{'36k','36k'}or{'36l','36l'},0,_.full(g))elseif g.wed and gc-g.wed>=10 and g.age<45 and(g.children or 0)<3 and e9//1000%100<(ii==2 and 4 or 2)then
g.children=(g.children or 0)+1;g.wed=gc
a.news({'36m','36m'},0,_.full(g))end
if oC and gg<3 and e9//100000%100<(ii==1 and 8 or 3)then
gg=gg+1
if gg==3 and a.Career.member(c,2)==g and not c.job.chiefDay and a.Scene.push('newchief',{uid=j2})then
local t0=c.job.team
t0[1],t0[2]=j2,t0[1]c.job.chiefDay=q.day
else a.news({'36n','36n'},0,_.full(g))end
end
g.grade=math.max(1,gg)if g.town==c.town and g.rel+dp.trait(1)+dp.trait(3)>=65 and g.means>=55 and c.stock<3 and e9%4==0 then
g.means=g.means-6;c.stock=c.stock+2
a.news({'36o','36o'},0,_.full(g))end
end
dp.advance=nr
a.on('week',function()local q=a.st
local c=q.hero
if q.day%28~=0 or not c or c.dead then return end
for C,b in ipairs(q.towns)do
local zZ,C,ln=G.labour(b)b.scarcity=ln>zZ and math.min(10,(ln-zZ)*20//ln)or nil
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
return d(-12739)end,can=function(i)if not i.trust then return x2()end end}}})function dp.inherit(ay,c,f,bB,oj)local q=a.st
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
local rS={{'0vw','0vw'},{'0vx','0vx'},{'0vy','0vy'},{'374','374'}}
function dp.tree(e,c)for C,g in ipairs(c.pp)do
if g.sibling then e[#e+1]={'b',_.name(g),function()s.go('person',g)end,g.f and d(-12723)or d(-12724)}end
end
if c.pred then e[#e+1]={'s',(c.pred=='heart'and d(-12741)or d(-12742))..
d(-12743)}end
if c.talent then e[#e+1]={'s',d(-12744)}end
for C,l in ipairs(a.st.heritage or{})do
e[#e+1]={'t',(l.person and _.name(l.person)or l.who)..(l.heir and' → '..a.T(rS[l.heir])or'')
..((l.firms or 0)>0 and d(-12745)..' '..l.firms or'')}end
e[#e+1]={'g',{d(-3638),s.link('legacy')},{d(-3639),s.link('testament')}}end
local c2=' shift read walk stroll wash buy_food meal pray sport doctor medicine sleep_home '
local function kI(Q,z)for k,f in ipairs(Q or{})do if f==z then return k end end
end
function dp.recent(z)if not z or not c2:find(' '..z..' ',1,true)then return end
local c=a.st.hero
local Q=c.lastActs or{}c.lastActs=Q
local k=kI(Q,z)if k then table.remove(Q,k)end
table.insert(Q,1,z)Q[5]=nil
end
s.screens.shortcuts=function()local c=a.st.hero
local e={{'h',d(-11342)}}if c.lastActs then
e[#e+1]={'s',d(-12746)}for C,z in ipairs(c.lastActs)do e[#e+1]=s.action(z)end
end
e[#e+1]={'t',d(-12747)}
for z in c2:gmatch('%S+')do
local k=kI(c.favs,z)e[#e+1]={'b',(k and'- 'or'+ ')..a.T(T.by[z].name),function()local Q=c.favs or{}if k then table.remove(Q,k)elseif#Q<2 then Q[#Q+1]=z end
c.favs=Q
end,nil,not k and c.favs and#c.favs>=2 and d(-12748)or nil}
end
return e
end
s.screens.overview=function()local q,c=a.st,a.st.hero
local e={{'h',d(-11341)}}local function aI(ai,c3,sR)e[#e+1]={'b',ai,s.link(c3),sR}end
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
