return{function()
do
local a=Sim
local d,s,E,aR,bd,am=a.L,a.U,a.Hero,a.Self,a.Check,a.Scene
local as=s.screens
local jN={}a.RPG=jN
jN.LIST=a.data(1714,18,18,nil)local hl
local function a0(i)if not hl then hl={};for j=1,jN.LIST.n do hl[jN.LIST:get(j)[1]]=j end end
local j=i and hl[i.k]return j and jN.LIST:get(j)end
local function DF()local B=a.st.hero.job
local f=B and a.Town.at(a.st.towns[B.town],B.plot)return f and f.id
end
local function Dl(h,ac,bz)if not h then return''end
local b,c=a.st.hero,E.town()local eo=ac and h.mark or h.bmark or h.mark
if eo then aR.mark(eo)end
local eV=ac and h.sec and not h.secw and h.sec
if not ac and h.sec and not h.bsec then eV=nil end
if eV and a.Secret then a.Secret.add(eV,c.id)end
local l=ac and h.rep or not ac and h.brep
if l then for j=1,#l,2 do a.Rep.add(l[j],l[j+1])end end
if ac and h.cnt then bd.cnt(h.cnt)end
local aw,jq=ac and h.who or not ac and h.bwho,ac and h.mem or not ac and h.bmem
if aw and jq and a.Memory then
local g=bz or a.Memory.meet(c,aw=='child'and 7+a.rnd(8)or 18+a.rnd(35))
if g then
a.Memory.remember(g,jq)if h.move then for z,p in ipairs(a.st.towns)do if z~=c.id and a.W.natOf(p)==a.W.natOf(c)then g.town,g.work,g.home=z,0,0;break end end end
if ac and h.prom and a.Secret then a.Secret.promise(g,h.prom[1],h.prom[2],h.prom[3])end
if(ac and h.sec and h.secw or not ac and h.bsec)and a.Secret then a.Secret.add(ac and h.sec or h.bsec,c.id,g)end
if not(jq=='betray'or jq=='wronged'or jq=='witness')then g.rel=a.clamp(g.rel+20,0,100)end
return'\n'..a.F(d(-11751),a.People.name(g),g.f and'а'or'')end
end
return''end
local function EM(i)local u=a0(i)if not u then return end
local F={}for j,D in ipairs(u[6])do
local o,h=D[2]~=0 and D[2]or nil,D[7]or{}local aj
if h.prom and#(a.st.hero.prom or{})>=6 then aj=d(-11752)end
if h.job and DF()~=h.job then aj=d(-11753)end
F[j]={function()local P=a.T(D[1])return o and P..' · '..bd.word((bd.odds(o)))or P
end,function(G0)local cD,k,a3=1,nil,nil
if o then cD,k,a3=bd.roll(o,'rpg'..i.k..j)end
local ac=cD>=0
local an,at=ac and D[3]or D[5]or D[3],ac and D[4]or D[6]or D[4]
local x={}for f,y in pairs(an or{})do x[f]=y end
if cD==2 then x.fame=(x.fame or 0)+3;x.mood=(x.mood or 0)+5
elseif cD==0 then x.health=(x.health or 0)-4;x.energy=(x.energy or 0)-8
elseif cD==-2 then x.health=(x.health or 0)-6 end
local bz
if ac and h.prom then
if#(a.st.hero.prom or{})>=6 then return d(-11754)end
bz=a.Memory.meet(E.town(),18+a.rnd(35))if not bz then return d(-11755)end
end
local EY=aR.apply(x,{why='ill'})local n=a.T(at)..Dl(h,ac,bz)local r=aR.words(EY)
if r~=''then n=n..'\n'..r end
if o then n=n..'\n'..bd.say(cD,k,a3)end
a.news({'{1}.','{1}.'},a.st.hero.town,u[4])return n
end,can=aj and function()return aj end or nil}end
return F
end
am.def('rpg',setmetatable({t=function(i)local u=a0(i);return u and a.T(u[4])or''end,
x=function(i)local u=a0(i);return u and a.T(u[5])or''end,},{__index=function(C,f)if f~='o'then return end
local p=a.st.scenes
return EM(p and p[1]and p[1].a)end}))function jN.pick()local q=a.st
q.rpg=q.rpg or{next=q.day+20,seen={}}local R,nx,K={},{},0
for j=1,jN.LIST.n do
local u=jN.LIST:get(j)local ad=q.rpg.seen[u[1]]if not(ad and q.day-ad<1344)and aR.match(u[2])then
local r=aR.weight(u[3])if r>0 then R[#R+1]=u[1];nx[#nx+1]=r;K=K+r end
end
end
if K<=0 then return end
local l=a.rnd(K)for j,r in ipairs(nx)do l=l-r;if l<=0 then return R[j]end end
end
a.on('night',function()local q=a.st
local b=q and q.hero
if not b or b.dead or b.jail or b.army or b.health<25 or am.waiting()>0 then return end
q.rpg=q.rpg or{next=q.day+20,seen={}}if q.day<q.rpg.next or q.day-b.day0<20 then return end
q.rpg.next=q.day+50+a.rnd(50)
local f=jN.pick()if f and am.push('rpg',{k=f})then q.rpg.seen[f]=q.day end
end)local AZ={{'honest','Честность','Honesty','Лживость','Dishonesty'},{'kind','Доброта','Kindness','Жестокость','Cruelty'},{'brave','Смелость','Courage','Трусость','Cowardice'},{'generous','Щедрость','Generosity','Жадность','Greed'},
{'diligent','Трудолюбие','Diligence','Лень','Idleness'},{'careful','Осторожность','Caution','Безрассудство','Recklessness'},{'loyal','Верность','Loyalty','Ненадёжность','Unreliability'},{'modest','Скромность','Modesty','Тщеславие','Vanity'}}
local function yR(y)return(y+4)*10 end
as.rpg=function()local b=a.st.hero
local e={{'h',d(-11756)},{'s',d(-11757)}}a.Mind.rows(e,b)e[#e+1]={'g',{d(-11758),s.link('biography')},{d(-11759),s.link('schoolmates')}}
e[#e+1]={'b',d(-11551),s.link('leisure')}for j=1,6 do e[#e+1]={'bar',a.T(E.STATS[j][1]),yR(bd.q(j)),bd.q(j)+4}end
e[#e+1]={'s',d(-11760)}for j=7,13 do e[#e+1]={'bar',a.T(bd.SEC[j-6]),yR(bd.q(j)),bd.q(j)+4}end
e[#e+1]={'s',d(-11761)}local dj
for C,P in ipairs(AZ)do
local y=aR.trail(P[1])if math.abs(y)>=2 then
dj=true
local ah=y>0 and d(P[2],P[3])or d(P[4],P[5])e[#e+1]={'r',ah,math.abs(y)>=6 and d(-11762)or d(-11763)}
end
end
if not dj then e[#e+1]={'t',d(-11764)}end
e[#e+1]={'b',d(-11765),s.link('perks')}e[#e+1]={'b',d(-11766),s.link('skills')}
e[#e+1]={'b',d(-11767),s.link('rep')}e[#e+1]={'b',d(-11067),s.link('deeds')}return e
end
as.perks=function()local b=a.st.hero
local e={{'h',d(-11765)},{'t',d(-11768)}}
local b2,hb={},{}for j=1,a.Perks.LIST.n do
local u=a.Perks.LIST:get(j)if b.perks and b.perks[u[1]]then b2[#b2+1]=u else hb[#hb+1]=u end
end
if#b2==0 then e[#e+1]={'s',d(-11769)}end
for C,u in ipairs(b2)do e[#e+1]={'r',a.T(u[2]),u[7]and d(-11770)or''};e[#e+1]={'s',a.T(u[4])}end
e[#e+1]={'s',d(-11771)}for C,u in ipairs(hb)do if not u[7]then e[#e+1]={'t',a.T(u[2])..': '..a.T(u[3])..'.'}end end
return e
end
as.skills=function()local e={{'h',d(-11766)},{'t',d(-11772)}}
local dj
for C,n in ipairs(bd.SK)do
local y=bd.sk(n[1])if y>0 then dj=true;e[#e+1]={'bar',a.T(n[2]),y};e[#e+1]={'s',bd.level(y)}end
end
if not dj then e[#e+1]={'s',d(-11773)}end
return e
end
as.rep=function()local e={{'h',d(-11070)},{'t',d(-11774)}}for C,t in ipairs(a.Rep.G)do
e[#e+1]={'r',a.T(a.Rep.NAME[t]),a.Rep.word(a.Rep.get(t))}e[#e+1]={'s',a.T(a.Rep.GIVES[t])}end
return e
end
end
do
local a=Sim
local s,d,T,_,U,G=a.U,a.L,a.A,a.People,a.Check,a.Town
local O={}a.School=O
local function DY(b,g)if g and g.town==b.town then for C,p in ipairs(b.pp)do if g==p then return true end end end
end
local function eS(g)local c=a.st.towns[g.town]if not g.work or g.work<=0 or not G.isOpen(c,g.work)then return end
local f=G.at(c,g.work).id
for C,u in ipairs(U.SK)do
if(' '..u[3]..' '):find(' '..f..' ',1,true)then return u[1]end
end
return'lead'end
function O.lesson(b,g)local eV=eS(g)if not eV or g.course then return end
g.lessons=(g.lessons or 0)+1
if g.lessons==3 then
b.mentor=a.Memory.id(g);a.Memory.remember(g,'guide')
a.news({'2t-','2t-'},0,_.full(g))end
if g.uid and b.mentor==g.uid then U.learn(eV,2,'teacher')end
end
local function hh(b)local u=a.Career.spec(b)if u then return u[2]end
local ar
for C,n in ipairs(U.SK)do if not ar or U.sk(n[1])>U.sk(ar)then ar=n[1]end end
if b.job and U.sk(ar)<20 then return eS({town=b.job.town,work=b.job.plot})or ar end
return ar
end
local function ur(b)return b.pupil and a.Secret.find({uid=b.pupil})
end
local function k_(b,g)if not DY(b,g)or g.age<16 or g.mate or g.kin then return d(-11776)end
if g.uid and b.mentor==g.uid then return d(-11777)end
if g.grad then return d(-11778)end
local p=ur(b)if p and p~=g then return d(-11779)end
if g.rel<20 then return d(-11780)end
if not g.course and U.sk(hh(b))<20 and b.skill<35 then return d(-11781)end
if(b.teachNext or 0)>a.st.day then return d(-11782)end
end
T.register('trainPupil','people',{'2u7','2u7'},{mins=90,tire=10,
test=function(b,c,j,g)return k_(b,g)end,run=function(b,c,j,g)b.pupil=a.Memory.id(g);b.teachNext=a.st.day+7
local i=g.course or{n=0,sk=hh(b)}g.course=i;i.n=i.n+1
U.learn('teach',2)g.rel=math.min(100,g.rel+3)if i.n==5 then
g.grad={sk=i.sk,level=math.max(10,math.max(U.sk(i.sk),b.skill)//2),due=a.st.day+84}
g.course=nil;b.pupil=nil;U.cnt('taught');a.Memory.remember(g,'taught')return d(-11784)end
return a.T(U.SK[U.SKBY[i.sk]][2])..' · '..i.n..'/5'
end})local function s9(i)local g=a.Secret.find({uid=i.uid})if g and g.grad and not g.grad.result then return g end
end
local function ul(i,k)local g=s9(i)if not g then return d(-11785)end
local t=g.grad
local l,aX,a3
if k==1 then l,aX,a3=U.roll({s={11,5},sk='talk',p=g,dom='work',d=(g.rs and g.rs.rs or 0)//2},'pupil'..i.uid)end
if k==1 and l>=0 then
t.result=1
a.Memory.remember(g,'partners');a.Rep.add('biz',5,true)return d(-11786)..'\n'..U.say(l,aX,a3)
elseif k==2 then
t.result=2
U.learn(t.sk,6,'teacher');a.Self.mark('modest');g.rel=math.min(100,g.rel+8)return d(-11787)end
t.result=3;a.Memory.remember(g,'wronged')g.rel=math.max(0,g.rel-15)
return d(-11788)..(k==1 and'\n'..U.say(l,aX,a3)or'')end
a.Scene.def('graduate',{t={'2uD','2uD'},who=s9,
x=function(i)local g=s9(i)if not g then return d(-11790)end
local t=g.grad
return a.T(U.SK[U.SKBY[t.sk]][2])..' · '..t.level..'. '..(t.level>U.sk(t.sk)and
d(-11791)or
d(-11792))end,o={{{'2uH','2uH'},function(i)return ul(i,1)end},{{'2uI','2uI'},function(i)return ul(i,2)end},
{{'2uJ','2uJ'},function(i)return ul(i,3)end}}})function O.tick()local q,b=a.st,a.st.hero
if b.dead or b.army or b.jail or q.way or a.Scene.waiting()>0 then return end
for C,g in ipairs(b.pp)do
local t=g.grad
if t and not t.result and g.town==b.town and q.day>=t.due then
if not t.exam then
t.level=math.min(100,t.level+5+a.hash(q.seed,t.due,g.uid)%24+U.sk('teach')//6)t.exam=true
end
a.Scene.push('graduate',{uid=g.uid});return
end
end
end
a.on('week',O.tick)function O.support(b)local k=0
for C,g in ipairs(b.pp)do
if g.town==b.town and g.grad then
if g.grad.result==1 then k=k+5 elseif g.grad.result==3 and(g.rs and g.rs.rs or 0)>0 then k=k-5 end
end
end
return a.clamp(k,-10,10)end
local EQ={{'2uK','2uK'},{'2uL','2uL'},{'2uM','2uM'}}function O.rows(e,b)local tE=b.mentor and a.Secret.find({uid=b.mentor})
if tE then e[#e+1]={'b',_.name(tE),function()s.go('person',tE)end,d(-335)}end
local p=ur(b)if p then
e[#e+1]={'b',_.name(p),function()s.go('person',p)end,d(-4283)..' · '..p.course.n..'/5'}e[#e+1]={'b',d(-11799),function()
s.ask(d(-11800),_.name(p),d(-11801),function()if ur(b)==p then p.course=nil;b.pupil=nil;a.Memory.remember(p,'refuse')end
end)end}end
for C,g in ipairs(b.pp)do
if g.grad then e[#e+1]={'b',_.name(g),function()s.go('person',g)end,
g.grad.result and a.T(EQ[g.grad.result])or d(-11802)}end
end
end
s.screens.schoolmates=function()local e={{'h',d(-11165)},{'t',d(-11803)}}O.rows(e,a.st.hero)return e
end
s.personMore[#s.personMore+1]=function(e,g)local b=a.st.hero
if g.uid and b.mentor==g.uid then e[#e+1]={'s',d(-11804)}
elseif g.grad then e[#e+1]={'r',a.T(U.SK[U.SKBY[g.grad.sk]][2]),tostring(g.grad.level)}elseif not(g.kin or g.mate)and g.age>=16 then
e[#e+1]=s.action('trainPupil',nil,g,nil,g.course and g.course.n..'/5'or nil)end
end
end
do
local a=Sim
local d,s,E,aR,bd,am,_,w=a.L,a.U,a.Hero,a.Self,a.Check,a.Scene,a.People,a.Town
local as,V,N,L=s.screens,a.clamp,math.max,math.min
local Q=40
local jO={}a.Secret=jO
local function lV(g)return g and{uid=a.Memory.id(g),f=g.f and true or false,n=g.n or 1,s=g.s or 1}end
local function d9(l)if not l then return end
for C,p in ipairs(a.st.hero.pp)do if l.uid and l.uid==p.uid or not l.uid and(p.f and true or false)==l.f and(p.n or 1)==l.n and(p.s or 1)==l.s then return p end end
end
jO.find=d9
local aH={deal={{'2uT','2uT'},nil,'police'},theft={{'2uU','2uU'},'theft','police'},bribe={{'2uV','2uV'},'bribe','police'},
betray={{'2uW','2uW'},nil,'workers'},illegal={{'2uX','2uX'},'illegal','police'}}function jO.add(f,aN,GX,E4)local b=a.st.hero
b.sec=b.sec or{}if#b.sec>=8 then table.remove(b.sec,1)end
table.insert(b.sec,{k=f,d=a.st.day,t=aN,w=lV(GX),pub=E4 or nil})
end
local function tu(n,aL)n.pub=true
local u=aH[n.k]or aH.theft
aR.fame(n.t,-6)a.Rep.add(u[3],-8,true)a.Press.note('life',{'2uY','2uY'},0,w.pair(a.st.towns[n.t]),u[1],aL or'')
end
local function sF(n)return N(10,L(60,a.st.hero.cash//Q//5))end
am.def('secret',{t={'2uZ','2uZ'},who=function(i)local n=a.st.hero.sec and a.st.hero.sec[i.i];return n and d9(n.w)end,x=function(i)local n=a.st.hero.sec and a.st.hero.sec[i.i]
local g=n and d9(n.w)if not g then return d(-11812)end
return a.F(d(-11813),
_.name(g),a.T((aH[n.k]or aH.theft)[1]),a.money(sF(n)*Q))end,o={{{'2Wm','2Wm'},function(i)local n=a.st.hero.sec[i.i]local k=L(a.st.hero.cash,sF(n)*Q)if k>0 then a.pay('hero',{n.t,'folk'},k,'gift')end
n.paid=(n.paid or 0)+1
return d(-11814)
end,can=function(i)local n=a.st.hero.sec[i.i]if a.st.hero.cash<sF(n)*Q then return d(-11546)end
end},{{'2ud','2ud'},function(i)local n=a.st.hero.sec[i.i]local g=d9(n.w)local cD,k,a3=bd.roll({s={5,8},sk='talk',dom='social',p=g,d=10},'sec'..i.i)
if cD>=0 and g then a.Memory.feel(g).tr=L(100,a.Memory.feel(g).tr+20);n.w=nil;return d(-11816)..'\n'..bd.say(cD,k,a3)end
tu(n,d(-11817))
return d(-11818)..'\n'..bd.say(cD,k,a3)end},{{'2uh','2uh'},function(i)local n=a.st.hero.sec[i.i]local g=d9(n.w)local cD,k,a3=bd.roll({s={1,11},sk='fight',dom='phys',d=15},'secT'..i.i)
aR.mark('cruel')if cD>=0 and g then a.Memory.remember(g,'threat');n.w=nil;return d(-11820)..'\n'..bd.say(cD,k,a3)end
tu(n,d(-11821))
local u=aH[n.k]if u and u[2]and a.Law then a.Law.open(n.t,u[2],20*Q,0)end
return d(-11821)..'\n'..bd.say(cD,k,a3)end},{{'2uk','2uk'},function(i)local n=a.st.hero.sec[i.i]
aR.mark('honest',2)n.pub,n.w=true,nil
aR.fame(n.t,-3)a.Rep.add('police',4,true);a.Rep.add('church',3,true)return d(-11823)
end,mark='brave'},}})function jO.promise(g,f,b0,K)local b=a.st.hero
b.prom=b.prom or{}if#b.prom>=6 then return end
b.promiseId=(b.promiseId or 0)+1
table.insert(b.prom,{uid=b.promiseId,k=f,w=lV(g),due=a.st.day+b0,sum=K})end
local function qd(j,g)
local b=a.st.hero
table.remove(b.prom,j)bd.cnt('kept')aR.mark('loyal')if g then a.Memory.remember(g,'kept');g.rel=L(100,g.rel+10)end
end
local function Cc(j,D,g)local b=a.st.hero
table.remove(b.prom,j)aR.mark('faithless')if g then a.Memory.remember(g,'broke');g.rel=N(0,g.rel-15)end
if D.k=='money'and g and a.Law then a.Law.open(g.town,'debt',D.sum*Q,0)end
a.Press.note('life',{'2um','2um'},0,g and _.full(g)or'?')end
local function iN(i)local R=a.st.hero.prom or{}if not i.uid then return R[i.i]end
for C,D in ipairs(R)do if D.uid==i.uid then return D end end
end
am.def('remind',{t={'2un','2un'},who=function(i)local D=iN(i);return D and d9(D.w)end,x=function(i)local D=iN(i)local g=D and d9(D.w)if not g then return d(-11826)end
local c=a.st.towns[g.town]return D.k=='money'and a.F(d(-11827),_.name(g),a.money(D.sum*Q))or a.F(d(-11828),_.name(g),w.name(c))
end})a.A.register('repay_promise','people',{'2ur','2ur'},{mins=20,test=function(b,c,j,g)local D
for C,p in ipairs(b.prom or{})do if p.k=='money'and d9(p.w)==g then D=p;break end end
if not D then return d(-748)end
if b.cash<D.sum*Q then return a.F(d(-3979),a.money(D.sum*Q))end
end,run=function(b,c,j,g)for k,p in ipairs(b.prom or{})do
if p.k=='money'and d9(p.w)==g then
a.pay('hero',{g.town,'folk'},p.sum*Q,'loan')qd(k,g)return _.name(g)..d(-11830)
end
end
end})s.personMore[#s.personMore+1]=function(e,g)for C,p in ipairs(a.st.hero.prom or{})do
if p.k=='money'and d9(p.w)==g then e[#e+1]=s.action('repay_promise',nil,g,nil,a.money(p.sum*Q));break end
end
end
local function t3(GF)local q=a.st
local b=q.hero
if not b or b.dead then return end
local aU=b.prom or{}for j=#aU,1,-1 do
local D=aU[j]local g=d9(D.w)if not g then table.remove(aU,j)elseif q.day>D.due then Cc(j,D,g)elseif D.k=='visit'and not(q.way or b.jail or b.army)and b.town==g.town then qd(j,g);a.Press.note('life',{'2ut','2ut'},0,_.full(g),g.f and'а'or'')
elseif not GF and not D.told and D.due-q.day<=7 then
if not D.uid then b.promiseId=(b.promiseId or 0)+1;D.uid=b.promiseId end
D.told=am.push('remind',{uid=D.uid})or nil
end
end
end
jO.arrival=function()t3(true)end
a.on('night',function()t3()end)
function jO.week()t3()local q,b=a.st,a.st.hero
if not b or b.dead then return end
if q.day%28>=7 then return end
local uk=b.sec or{}for j=#uk,1,-1 do
local n=uk[j]if not n.pub then
local g=d9(n.w)if n.w and not g then n.w=nil end
if g then
local x=a.Memory.feel(g)if(x.rs>=30 or x.tr<20)and x.fe<40 and a.rnd(6)==1 and am.waiting()==0 then am.push('secret',{i=j});break end
else
local aX=80
for C,p in ipairs(b.pp)do if p.town==n.t and p.rs and p.rs.rs>=40 then aX=40 end end
if a.rnd(aX)==1 then tu(n)elseif q.day-n.d>3360 then table.remove(uk,j)end
end
end
end
end
a.on('week',jO.week)as.duties=function()local q,b=a.st,a.st.hero
local e={{'h',d(-11832)}}local R={}for C,D in ipairs(b.prom or{})do
local g=d9(D.w)if g then R[#R+1]={D.due,(D.k=='money'and d(-11833)..a.money(D.sum*Q)or d(-11834)..w.name(q.towns[g.town]))..' · '.._.name(g)}end
end
for C,D in ipairs(q.talk and q.talk.owed or{})do
if D.due then R[#R+1]={D.due,d(-11835)..a.money(D.full or D.amt or 0)}end
end
table.sort(R,function(i,o)return i[1]<o[1]end)if#R==0 then e[#e+1]={'t',d(-11836)}end
for C,u in ipairs(R)do e[#e+1]={'r',u[2],a.F(d(-11837),N(0,u[1]-q.day))}end
if b.inc and#b.inc.wait>0 then
e[#e+1]={'h',d(-11838)}local iN={}for j,i in ipairs(b.inc.wait)do iN[j]=i end
table.sort(iN,function(i,o)return i.due<o.due end)for C,i in ipairs(iN)do
e[#e+1]={'t',a.F(d(-11839),N(0,i.due-q.day),a.T(a.Incidents.deck:get(i.id)[3]))}end
end
local k=0
for C,n in ipairs(b.sec or{})do if not n.pub then k=k+1 end end
if k>0 then e[#e+1]={'s',a.F(d(-11840),k)}end
return e
end
s.dealsMore[#s.dealsMore+1]={{'2uu','2uu'},'duties'}local v7=a.Legacy and a.Legacy.bequeath
if v7 then
a.Legacy.bequeath=function(az,b,dq)v7(az,b,dq)b.rep={}for t,y in pairs(az.rep or{})do if y//2~=0 then b.rep[t]=y//2 end end
end
end
function jO.title(b)local c,k,oC=aR.tags(b),bd.n,a.Rep.get
return k('saved')>=2 and d(-11841)
or oC('crime')>=60 and aR.trail('honest')<=-6 and d(-11842)or c.mayor and d(-11843)or aR.class(b)==5 and d(-11844)
or bd.sk('med')>=60 and d(-11845)or(k('taught')>=3 or bd.sk('teach')>=60)and d(-11846)or oC('workers')>=60 and d(-11847)or(a.st.fam and a.st.fam.kids and#a.st.fam.kids>=4)and d(-11848)
or k('ruin')>=1 and aR.class(b)==1 and d(-11849)or(b.fame and b.fame[b.town]or 0)>=80 and d(-5596)or aR.trail('honest')>=6 and d(-11850)or aR.trail('kind')>=6 and d(-11851)
or aR.trail('crook')>=6 and d(-11852)or d(-11853)end
local nV=as.dead
as.dead=function()local e=nV()local b=a.st and a.st.hero
if b and b.dead then
table.insert(e,3,{'b',d(-11758),s.link('biography')})
local ac,c=pcall(jO.title,b)if ac then table.insert(e,3,{'s','«'..c..'»'})end
end
return e
end
end
do
local a=Sim
local s,d,T,G,aP=a.U,a.L,a.A,a.Town,a.Hero
local O={}a.Trade=O
local lC={{{'2vE','2vE'},{'2vF','2vF'}},
{{'2vG','2vG'},{'2vH','2vH'}},{{'2vI','2vI'},{'2vJ','2vJ'}},
{{'2vK','2vK'},{'2vL','2vL'}},{{'2vM','2vM'},{'2vN','2vN'}},
{{'2vO','2vO'},{'2vP','2vP'}},{{'2vQ','2vQ'},{'2vR','2vR'}},
{{'2vS','2vS'},{'2vT','2vT'}}}local function k0(b)local B=b.job
local f=B and G.at(a.st.towns[B.town],B.plot)local l=a.Career.field(B)or 8
if l>7 then l=8 end
if l==1 and B.tier<2 or l==3 and B.tier<3 then l=8 end
return l,f
end
function O.pass(i,e)local b=a.st and a.st.hero
return b and b.job and b.job.town==b.railTown and(b.railUntil or 0)>a.st.day
and(i==b.railTown or e==b.railTown)and k0(b)==6
end
local function hg(c,I)c.service=c.service or{}c.service[I]=a.st.day//7+1
G.touch(c)end
local Ge=T.register('trade_task','trade',{'2vU','2vU'},{job=true,mins=120,tire=12,test=function(b,c)if b.army or b.jail or b.ill or a.st.way then return d(-11871)end
if(b.taskUntil or 0)>a.st.day then return a.F(d(-11872),b.taskUntil-a.st.day)end
if k0(b)==4 then
local y=b.home
if not y or not y.own or y.town~=c.id or not G.isOpen(c,y.plot)or G.condOf(c.plots[y.plot])>=10 then
return d(-11873)end
end
end,run=function(b,c)local l,f=k0(b)
b.taskUntil=a.st.day+7
a.Body.gain(a.Body.jobCraft(f),100)if l==1 then
hg(c,'care')for C,g in ipairs(b.pp)do
if g.sick and g.town==c.id then
g.sick,g.told,g.rel=nil,nil,math.min(100,g.rel+12)a.Memory.remember(g,'doctor')a.Self.deed('kind')return a.People.name(g)..d(-11874)
end
end
elseif l==2 then
hg(c,'safe');a.Self.fame(c.id,2);a.Self.deed('honest')elseif l==3 then
for C,p in ipairs(a.st.fam and a.st.fam.kids or{})do
if not p.away and a.st.day-p.b<18*336 then
p.lv=math.min(100,(p.lv or 5)+2);p.bond=math.min(100,p.bond+4);break
end
end
b.pupils=b.pupils or a.st.day+336
elseif l==4 then
local j=b.home.plot
c.plots[j]=G.setCond(c.plots[j],G.condOf(c.plots[j])+1)G.touch(c);a.TownArt.forget()return d(-11875)..' '..G.condOf(c.plots[j])..'/10'elseif l==5 then
local r,u=G.labour(c)a.Legacy.dispatch({day=a.st.day,town=c.id,who=aP.name(),cash=c.gov,w=r,e=u})a.Press.note('life',{'2va','2va'},c.id,G.pair(c),a.money(c.gov),r-u,r,aP.name())
a.Self.fame(c.id,4)elseif l==6 then b.railTown,b.railUntil=c.id,a.st.day+7
elseif l==7 then b.auditUntil=a.st.day+7
else a.Self.fame(c.id,1)end
return a.T(lC[l][1])..d(-11877)end})a.on('night',function()local b=a.st.hero
if b.pupils and b.pupils<=a.st.day then
b.hasRec,b.pupils=true,nil
a.Press.note('life',{'2vc','2vc'},0)end
end)s.screens.trade_skill=function()local b=a.st.hero
local l=k0(b)
local e={{'h',aP.post(b)or d(-11879)},{'t',a.T(lC[l][2])},s.action(Ge,nil,nil,a.T(lC[l][1]),d(-11880))}if l==7 then e[#e+1]={'r',d(-11881),a.money(a.Money.limit())}end
if l==6 and O.pass(b.town,b.job.town)then e[#e+1]={'s',d(-11882)..' '..b.railUntil-a.st.day}end
return e
end
end
do
local a=Sim
local d,ag,am=a.L,a.Family,a.Scene
local function je(i)local g=a.Secret.find({uid=i.uid})local f=a.st.fam and a.st.fam.kids[i.child]if g and g.kin and g.sick and f and not f.away and ag.age(f)<18 then return g,f end
end
local function oF(f)f.bond=math.min(100,f.bond+8)
f.lv=math.min(60,(f.lv or 5)+3)ag.lift(f,4)end
local function gx(g)g.sick,g.told=nil,nil
a.Memory.remember(g,'doctor')g.rel=math.min(100,g.rel+8)end
local function fy(k,aT)local function aF(i)local b=a.st.hero
if k==4 then return end
if not je(i)then return d(-11883)end
if b.cash<i.cost then return d(-226)end
if k==3 and a.Check.sk('med')<15 and not(b.reading and(b.reading[51]or 0)>=3)then
return d(-11884)
end
end
return{aT,function(i)local g,f=je(i)local b=a.st.hero
if not g or aF(i)then return d(-11885)end
if k==4 then
for C,p in ipairs(b.pp)do
if p~=g and p.town==b.town and p.rs and p.rs.gr>=35 then
p.rs.gr=p.rs.gr-35;gx(g)return d(-11886)
end
end
a.Mind.change(b,8)return d(-11887)end
a.pay('hero',{k==1 and g.town or b.town,'biz'},i.cost,k==1 and'doctor'or'study')if k==1 then
gx(g);f.bond=math.max(0,f.bond-3)return d(-11888)
end
oF(f)if k==2 then
a.Mind.change(b,6)return d(-11889)end
local l,aX,a3=a.Check.roll({s={4,8},sk='med',dom='med',d=18},'familyCare')a.Mind.change(b,10)
if l>=0 then gx(g)end
return(l>=0 and d(-11890)or d(-11891))..'\n'..a.Check.say(l,aX,a3)end,can=aF}end
am.def('twoBills',{t={'2vq','2vq'},who=function(i)return je(i)end,
x=function(i)local g,f=je(i)if not g then return d(-11893)end
return a.F(d(-11894),a.money(i.cost),ag.kidName(f))
end,o={fy(1,{'2vt','2vt'}),fy(2,{'2vu','2vu'}),fy(3,{'2vv','2vv'}),fy(4,{'2vw','2vw'})}})function a.Household.bills(zP)
local b,q=a.st.hero,a.st
if not q.fam or b.dead or b.army or b.jail or q.way or am.waiting()>0 or(b.nextBills or 0)>q.day then return end
local al=a.px(450)if b.cash<al or b.cash>=2*al then return end
for C,g in ipairs(b.pp)do
if(g.kin==1 or g.kin==2)and(zP==g or not zP and g.sick)and g.town==b.town then
for j,f in ipairs(q.fam.kids)do
if not f.away and ag.age(f)>=7 and ag.age(f)<18 then
if am.push('twoBills',{uid=a.Memory.id(g),child=j,cost=al})then
g.sick=true;b.nextBills=q.day+336;return true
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
a.Incidents={deck=a.data(1732,350,350,nil)}end

end}
