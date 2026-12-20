return{function()
do
local a=Sim
local d,s,E,aQ,bb,am=a.L,a.U,a.Hero,a.Self,a.Check,a.Scene
local ar=s.screens
local jw={}a.RPG=jw
jw.LIST=a.data(1729,18,18,nil)local hd
local function aY(i)if not hd then hd={};for k=1,jw.LIST.n do hd[jw.LIST:get(k)[1]]=k end end
local k=i and hd[i.k]return k and jw.LIST:get(k)end
local function C2()local B=a.st.hero.job
local f=B and a.Town.at(a.st.towns[B.town],B.plot)return f and f.id
end
local function CI(h,ae,bx)if not h then return''end
local c,b=a.st.hero,E.town()local ef=ae and h.mark or h.bmark or h.mark
if ef then aQ.mark(ef)end
local eO=ae and h.sec and not h.secw and h.sec
if not ae and h.sec and not h.bsec then eO=nil end
if eO and a.Secret then a.Secret.add(eO,b.id)end
local l=ae and h.rep or not ae and h.brep
if l then for k=1,#l,2 do a.Rep.add(l[k],l[k+1])end end
if ae and h.cnt then bb.cnt(h.cnt)end
local av,i9=ae and h.who or not ae and h.bwho,ae and h.mem or not ae and h.bmem
if av and i9 and a.Memory then
local g=bx or a.Memory.meet(b,av=='child'and 7+a.rnd(8)or 18+a.rnd(35))
if g then
a.Memory.remember(g,i9)if h.move then for z,p in ipairs(a.st.towns)do if z~=b.id and a.W.natOf(p)==a.W.natOf(b)then g.town,g.work,g.home=z,0,0;break end end end
if ae and h.prom and a.Secret then a.Secret.promise(g,h.prom[1],h.prom[2],h.prom[3])end
if(ae and h.sec and h.secw or not ae and h.bsec)and a.Secret then a.Secret.add(ae and h.sec or h.bsec,b.id,g)end
if not(i9=='betray'or i9=='wronged'or i9=='witness')then g.rel=a.clamp(g.rel+20,0,100)end
return'\n'..a.F(d(-11750),a.People.name(g),g.f and'а'or'')end
end
return''end
local function D4(i)local t=aY(i)if not t then return end
local F={}for k,D in ipairs(t[6])do
local o,h=D[2]~=0 and D[2]or nil,D[7]or{}local aj
if h.prom and#(a.st.hero.prom or{})>=6 then aj=d(-11751)end
if h.job and C2()~=h.job then aj=d(-11752)end
F[k]={function()local O=a.T(D[1])return o and O..' · '..bb.word((bb.odds(o)))or O
end,function(Ge)local cB,j,a1=1,nil,nil
if o then cB,j,a1=bb.roll(o,'rpg'..i.k..k)end
local ae=cB>=0
local an,at=ae and D[3]or D[5]or D[3],ae and D[4]or D[6]or D[4]
local x={}for f,y in pairs(an or{})do x[f]=y end
if cB==2 then x.fame=(x.fame or 0)+3;x.mood=(x.mood or 0)+5
elseif cB==0 then x.health=(x.health or 0)-4;x.energy=(x.energy or 0)-8
elseif cB==-2 then x.health=(x.health or 0)-6 end
local bx
if ae and h.prom then
if#(a.st.hero.prom or{})>=6 then return d(-11753)end
bx=a.Memory.meet(E.town(),18+a.rnd(35))if not bx then return d(-11754)end
end
local Eg=aQ.apply(x,{why='ill'})local m=a.T(at)..CI(h,ae,bx)local r=aQ.words(Eg)
if r~=''then m=m..'\n'..r end
if o then m=m..'\n'..bb.say(cB,j,a1)end
a.news({'{1}.','{1}.'},a.st.hero.town,t[4])return m
end,can=aj and function()return aj end or nil}end
return F
end
am.def('rpg',setmetatable({t=function(i)local t=aY(i);return t and a.T(t[4])or''end,
x=function(i)local t=aY(i);return t and a.T(t[5])or''end,},{__index=function(C,f)if f~='o'then return end
local p=a.st.scenes
return D4(p and p[1]and p[1].a)end}))function jw.pick()local q=a.st
q.rpg=q.rpg or{next=q.day+20,seen={}}local Q,nd,K={},{},0
for k=1,jw.LIST.n do
local t=jw.LIST:get(k)local ac=q.rpg.seen[t[1]]if not(ac and q.day-ac<1344)and aQ.match(t[2])then
local r=aQ.weight(t[3])if r>0 then Q[#Q+1]=t[1];nd[#nd+1]=r;K=K+r end
end
end
if K<=0 then return end
local l=a.rnd(K)for k,r in ipairs(nd)do l=l-r;if l<=0 then return Q[k]end end
end
a.on('night',function()local q=a.st
local c=q and q.hero
if not c or c.dead or c.jail or c.army or c.health<25 or am.waiting()>0 then return end
q.rpg=q.rpg or{next=q.day+20,seen={}}if q.day<q.rpg.next or q.day-c.day0<20 then return end
q.rpg.next=q.day+50+a.rnd(50)
local f=jw.pick()if f and am.push('rpg',{k=f})then q.rpg.seen[f]=q.day end
end)local Aq={{'honest','Честность','Honesty','Лживость','Dishonesty'},{'kind','Доброта','Kindness','Жестокость','Cruelty'},{'brave','Смелость','Courage','Трусость','Cowardice'},{'generous','Щедрость','Generosity','Жадность','Greed'},
{'diligent','Трудолюбие','Diligence','Лень','Idleness'},{'careful','Осторожность','Caution','Безрассудство','Recklessness'},{'loyal','Верность','Loyalty','Ненадёжность','Unreliability'},{'modest','Скромность','Modesty','Тщеславие','Vanity'}}
local function yk(y)return(y+4)*10 end
ar.rpg=function()local c=a.st.hero
local e={{'h',d(-11755)},{'s',d(-11756)}}a.Mind.rows(e,c)e[#e+1]={'g',{d(-11757),s.link('biography')},{d(-11758),s.link('schoolmates')}}
e[#e+1]={'b',d(-11550),s.link('leisure')}for k=1,6 do e[#e+1]={'bar',a.T(E.STATS[k][1]),yk(bb.q(k)),bb.q(k)+4}end
e[#e+1]={'s',d(-11759)}for k=7,13 do e[#e+1]={'bar',a.T(bb.SEC[k-6]),yk(bb.q(k)),bb.q(k)+4}end
e[#e+1]={'s',d(-11760)}local db
for C,O in ipairs(Aq)do
local y=aQ.trail(O[1])if math.abs(y)>=2 then
db=true
local ai=y>0 and d(O[2],O[3])or d(O[4],O[5])e[#e+1]={'r',ai,math.abs(y)>=6 and d(-11761)or d(-11762)}
end
end
if not db then e[#e+1]={'t',d(-11763)}end
e[#e+1]={'b',d(-11764),s.link('perks')}e[#e+1]={'b',d(-11765),s.link('skills')}
e[#e+1]={'b',d(-11766),s.link('rep')}e[#e+1]={'b',d(-11066),s.link('deeds')}return e
end
ar.perks=function()local c=a.st.hero
local e={{'h',d(-11764)},{'t',d(-11767)}}
local b2,g4={},{}for k=1,a.Perks.LIST.n do
local t=a.Perks.LIST:get(k)if c.perks and c.perks[t[1]]then b2[#b2+1]=t else g4[#g4+1]=t end
end
if#b2==0 then e[#e+1]={'s',d(-11768)}end
for C,t in ipairs(b2)do e[#e+1]={'r',a.T(t[2]),t[7]and d(-11769)or''};e[#e+1]={'s',a.T(t[4])}end
e[#e+1]={'s',d(-11770)}for C,t in ipairs(g4)do if not t[7]then e[#e+1]={'t',a.T(t[2])..': '..a.T(t[3])..'.'}end end
return e
end
ar.skills=function()local e={{'h',d(-11765)},{'t',d(-11771)}}
local db
for C,m in ipairs(bb.SK)do
local y=bb.sk(m[1])if y>0 then db=true;e[#e+1]={'bar',a.T(m[2]),y};e[#e+1]={'s',bb.level(y)}end
end
if not db then e[#e+1]={'s',d(-11772)}end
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
local function Dj(c,g)if g and g.town==c.town then for C,p in ipairs(c.pp)do if g==p then return true end end end
end
local function eL(g)local b=a.st.towns[g.town]if not g.work or g.work<=0 or not G.isOpen(b,g.work)then return end
local f=G.at(b,g.work).id
for C,t in ipairs(U.SK)do
if(' '..t[3]..' '):find(' '..f..' ',1,true)then return t[1]end
end
return'lead'end
function S.lesson(c,g)local eO=eL(g)if not eO or g.course then return end
g.lessons=(g.lessons or 0)+1
if g.lessons==3 then
c.mentor=a.Memory.id(g);a.Memory.remember(g,'guide')
a.news({'2t+','2t+'},0,_.full(g))end
if g.uid and c.mentor==g.uid then U.learn(eO,2,'teacher')end
end
local function g8(c)local t=a.Career.spec(c)if t then return t[2]end
local aq
for C,m in ipairs(U.SK)do if not aq or U.sk(m[1])>U.sk(aq)then aq=m[1]end end
if c.job and U.sk(aq)<20 then return eL({town=c.job.town,work=c.job.plot})or aq end
return aq
end
local function tZ(c)return c.pupil and a.Secret.find({uid=c.pupil})
end
local function kK(c,g)if not Dj(c,g)or g.age<16 or g.mate or g.kin then return d(-11775)end
if g.uid and c.mentor==g.uid then return d(-11776)end
if g.grad then return d(-11777)end
local p=tZ(c)if p and p~=g then return d(-11778)end
if g.rel<20 then return d(-11779)end
if not g.course and U.sk(g8(c))<20 and c.skill<35 then return d(-11780)end
if(c.teachNext or 0)>a.st.day then return d(-11781)end
end
T.register('trainPupil','people',{'2u6','2u6'},{mins=90,tire=10,
test=function(c,b,k,g)return kK(c,g)end,run=function(c,b,k,g)c.pupil=a.Memory.id(g);c.teachNext=a.st.day+7
local i=g.course or{n=0,sk=g8(c)}g.course=i;i.n=i.n+1
U.learn('teach',2)g.rel=math.min(100,g.rel+3)if i.n==5 then
g.grad={sk=i.sk,level=math.max(10,math.max(U.sk(i.sk),c.skill)//2),due=a.st.day+84}
g.course=nil;c.pupil=nil;U.cnt('taught');a.Memory.remember(g,'taught')return d(-11783)end
return a.T(U.SK[U.SKBY[i.sk]][2])..' · '..i.n..'/5'
end})local function sJ(i)local g=a.Secret.find({uid=i.uid})if g and g.grad and not g.grad.result then return g end
end
local function tT(i,j)local g=sJ(i)if not g then return d(-11784)end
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
a.Scene.def('graduate',{t={'2uC','2uC'},who=sJ,
x=function(i)local g=sJ(i)if not g then return d(-11789)end
local u=g.grad
return a.T(U.SK[U.SKBY[u.sk]][2])..' · '..u.level..'. '..(u.level>U.sk(u.sk)and
d(-11790)or
d(-11791))end,o={{{'2uG','2uG'},function(i)return tT(i,1)end},{{'2uH','2uH'},function(i)return tT(i,2)end},
{{'2uI','2uI'},function(i)return tT(i,3)end}}})function S.tick()local q,c=a.st,a.st.hero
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
local D9={{'2uJ','2uJ'},{'2uK','2uK'},{'2uL','2uL'}}function S.rows(e,c)local tb=c.mentor and a.Secret.find({uid=c.mentor})
if tb then e[#e+1]={'b',_.name(tb),function()s.go('person',tb)end,d(-335)}end
local p=tZ(c)if p then
e[#e+1]={'b',_.name(p),function()s.go('person',p)end,d(-4282)..' · '..p.course.n..'/5'}e[#e+1]={'b',d(-11798),function()
s.ask(d(-11799),_.name(p),d(-11800),function()if tZ(c)==p then p.course=nil;c.pupil=nil;a.Memory.remember(p,'refuse')end
end)end}end
for C,g in ipairs(c.pp)do
if g.grad then e[#e+1]={'b',_.name(g),function()s.go('person',g)end,
g.grad.result and a.T(D9[g.grad.result])or d(-11801)}end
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
local jx={}a.Secret=jx
local function lF(g)return g and{uid=a.Memory.id(g),f=g.f and true or false,n=g.n or 1,s=g.s or 1}end
local function d0(l)if not l then return end
for C,p in ipairs(a.st.hero.pp)do if l.uid and l.uid==p.uid or not l.uid and(p.f and true or false)==l.f and(p.n or 1)==l.n and(p.s or 1)==l.s then return p end end
end
jx.find=d0
local aG={deal={{'2uS','2uS'},nil,'police'},theft={{'2uT','2uT'},'theft','police'},bribe={{'2uU','2uU'},'bribe','police'},
betray={{'2uV','2uV'},nil,'workers'},illegal={{'2uW','2uW'},'illegal','police'}}function jx.add(f,aL,Ga,En)local c=a.st.hero
c.sec=c.sec or{}if#c.sec>=8 then table.remove(c.sec,1)end
table.insert(c.sec,{k=f,d=a.st.day,t=aL,w=lF(Ga),pub=En or nil})
end
local function s1(m,aN)m.pub=true
local t=aG[m.k]or aG.theft
aQ.fame(m.t,-6)a.Rep.add(t[3],-8,true)a.Press.note('life',{'2uX','2uX'},0,w.pair(a.st.towns[m.t]),t[1],aN or'')
end
local function sd(m)return N(10,L(60,a.st.hero.cash//P//5))end
am.def('secret',{t={'2uY','2uY'},who=function(i)local m=a.st.hero.sec and a.st.hero.sec[i.i];return m and d0(m.w)end,x=function(i)local m=a.st.hero.sec and a.st.hero.sec[i.i]
local g=m and d0(m.w)if not g then return d(-11811)end
return a.F(d(-11812),
_.name(g),a.T((aG[m.k]or aG.theft)[1]),a.money(sd(m)*P))end,o={{{'2Wl','2Wl'},function(i)local m=a.st.hero.sec[i.i]local j=L(a.st.hero.cash,sd(m)*P)if j>0 then a.pay('hero',{m.t,'folk'},j,'gift')end
m.paid=(m.paid or 0)+1
return d(-11813)
end,can=function(i)local m=a.st.hero.sec[i.i]if a.st.hero.cash<sd(m)*P then return d(-11545)end
end},{{'2uc','2uc'},function(i)local m=a.st.hero.sec[i.i]local g=d0(m.w)local cB,j,a1=bb.roll({s={5,8},sk='talk',dom='social',p=g,d=10},'sec'..i.i)
if cB>=0 and g then a.Memory.feel(g).tr=L(100,a.Memory.feel(g).tr+20);m.w=nil;return d(-11815)..'\n'..bb.say(cB,j,a1)end
s1(m,d(-11816))
return d(-11817)..'\n'..bb.say(cB,j,a1)end},{{'2ug','2ug'},function(i)local m=a.st.hero.sec[i.i]local g=d0(m.w)local cB,j,a1=bb.roll({s={1,11},sk='fight',dom='phys',d=15},'secT'..i.i)
aQ.mark('cruel')if cB>=0 and g then a.Memory.remember(g,'threat');m.w=nil;return d(-11819)..'\n'..bb.say(cB,j,a1)end
s1(m,d(-11820))
local t=aG[m.k]if t and t[2]and a.Law then a.Law.open(m.t,t[2],20*P,0)end
return d(-11820)..'\n'..bb.say(cB,j,a1)end},{{'2uj','2uj'},function(i)local m=a.st.hero.sec[i.i]
aQ.mark('honest',2)m.pub,m.w=true,nil
aQ.fame(m.t,-3)a.Rep.add('police',4,true);a.Rep.add('church',3,true)return d(-11822)
end,mark='brave'},}})function jx.promise(g,f,b1,K)local c=a.st.hero
c.prom=c.prom or{}if#c.prom>=6 then return end
c.promiseId=(c.promiseId or 0)+1
table.insert(c.prom,{uid=c.promiseId,k=f,w=lF(g),due=a.st.day+b1,sum=K})end
local function pS(k,g)
local c=a.st.hero
table.remove(c.prom,k)bb.cnt('kept')aQ.mark('loyal')if g then a.Memory.remember(g,'kept');g.rel=L(100,g.rel+10)end
end
local function BE(k,D,g)local c=a.st.hero
table.remove(c.prom,k)aQ.mark('faithless')if g then a.Memory.remember(g,'broke');g.rel=N(0,g.rel-15)end
if D.k=='money'and g and a.Law then a.Law.open(g.town,'debt',D.sum*P,0)end
a.Press.note('life',{'2ul','2ul'},0,g and _.full(g)or'?')end
local function iA(i)local Q=a.st.hero.prom or{}if not i.uid then return Q[i.i]end
for C,D in ipairs(Q)do if D.uid==i.uid then return D end end
end
am.def('remind',{t={'2um','2um'},who=function(i)local D=iA(i);return D and d0(D.w)end,x=function(i)local D=iA(i)local g=D and d0(D.w)if not g then return d(-11825)end
local b=a.st.towns[g.town]return D.k=='money'and a.F(d(-11826),_.name(g),a.money(D.sum*P))or a.F(d(-11827),_.name(g),w.name(b))
end})a.A.register('repay_promise','people',{'2uq','2uq'},{mins=20,test=function(c,b,k,g)local D
for C,p in ipairs(c.prom or{})do if p.k=='money'and d0(p.w)==g then D=p;break end end
if not D then return d(-748)end
if c.cash<D.sum*P then return a.F(d(-3978),a.money(D.sum*P))end
end,run=function(c,b,k,g)for j,p in ipairs(c.prom or{})do
if p.k=='money'and d0(p.w)==g then
a.pay('hero',{g.town,'folk'},p.sum*P,'loan')pS(j,g)return _.name(g)..d(-11829)
end
end
end})s.personMore[#s.personMore+1]=function(e,g)for C,p in ipairs(a.st.hero.prom or{})do
if p.k=='money'and d0(p.w)==g then e[#e+1]=s.action('repay_promise',nil,g,nil,a.money(p.sum*P));break end
end
end
local function tB(FT)local q=a.st
local c=q.hero
if not c or c.dead then return end
local aS=c.prom or{}for k=#aS,1,-1 do
local D=aS[k]local g=d0(D.w)if not g then table.remove(aS,k)elseif q.day>D.due then BE(k,D,g)elseif D.k=='visit'and not(q.way or c.jail or c.army)and c.town==g.town then pS(k,g);a.Press.note('life',{'2us','2us'},0,_.full(g),g.f and'а'or'')
elseif not FT and not D.told and D.due-q.day<=7 then
if not D.uid then c.promiseId=(c.promiseId or 0)+1;D.uid=c.promiseId end
D.told=am.push('remind',{uid=D.uid})or nil
end
end
end
jx.arrival=function()tB(true)end
a.on('night',function()tB()end)
function jx.week()tB()local q,c=a.st,a.st.hero
if not c or c.dead then return end
if q.day%28>=7 then return end
local tS=c.sec or{}for k=#tS,1,-1 do
local m=tS[k]if not m.pub then
local g=d0(m.w)if m.w and not g then m.w=nil end
if g then
local x=a.Memory.feel(g)if(x.rs>=30 or x.tr<20)and x.fe<40 and a.rnd(6)==1 and am.waiting()==0 then am.push('secret',{i=k});break end
else
local aX=80
for C,p in ipairs(c.pp)do if p.town==m.t and p.rs and p.rs.rs>=40 then aX=40 end end
if a.rnd(aX)==1 then s1(m)elseif q.day-m.d>3360 then table.remove(tS,k)end
end
end
end
end
a.on('week',jx.week)ar.duties=function()local q,c=a.st,a.st.hero
local e={{'h',d(-11831)}}local Q={}for C,D in ipairs(c.prom or{})do
local g=d0(D.w)if g then Q[#Q+1]={D.due,(D.k=='money'and d(-11832)..a.money(D.sum*P)or d(-11833)..w.name(q.towns[g.town]))..' · '.._.name(g)}end
end
for C,D in ipairs(q.talk and q.talk.owed or{})do
if D.due then Q[#Q+1]={D.due,d(-11834)..a.money(D.full or D.amt or 0)}end
end
table.sort(Q,function(i,o)return i[1]<o[1]end)if#Q==0 then e[#e+1]={'t',d(-11835)}end
for C,t in ipairs(Q)do e[#e+1]={'r',t[2],a.F(d(-11836),N(0,t[1]-q.day))}end
if c.inc and#c.inc.wait>0 then
e[#e+1]={'h',d(-11837)}local iA={}for k,i in ipairs(c.inc.wait)do iA[k]=i end
table.sort(iA,function(i,o)return i.due<o.due end)for C,i in ipairs(iA)do
e[#e+1]={'t',a.F(d(-11838),N(0,i.due-q.day),a.T(a.Incidents.deck:get(i.id)[3]))}end
end
local j=0
for C,m in ipairs(c.sec or{})do if not m.pub then j=j+1 end end
if j>0 then e[#e+1]={'s',a.F(d(-11839),j)}end
return e
end
s.dealsMore[#s.dealsMore+1]={{'2ut','2ut'},'duties'}local vH=a.Legacy and a.Legacy.bequeath
if vH then
a.Legacy.bequeath=function(ay,c,dg)vH(ay,c,dg)c.rep={}for u,y in pairs(ay.rep or{})do if y//2~=0 then c.rep[u]=y//2 end end
end
end
function jx.title(c)local b,j,oe=aQ.tags(c),bb.n,a.Rep.get
return j('saved')>=2 and d(-11840)
or oe('crime')>=60 and aQ.trail('honest')<=-6 and d(-11841)or b.mayor and d(-11842)or aQ.class(c)==5 and d(-11843)
or bb.sk('med')>=60 and d(-11844)or(j('taught')>=3 or bb.sk('teach')>=60)and d(-11845)or oe('workers')>=60 and d(-11846)or(a.st.fam and a.st.fam.kids and#a.st.fam.kids>=4)and d(-11847)
or j('ruin')>=1 and aQ.class(c)==1 and d(-11848)or(c.fame and c.fame[c.town]or 0)>=80 and d(-5595)or aQ.trail('honest')>=6 and d(-11849)or aQ.trail('kind')>=6 and d(-11850)
or aQ.trail('crook')>=6 and d(-11851)or d(-11852)end
local nz=ar.dead
ar.dead=function()local e=nz()local c=a.st and a.st.hero
if c and c.dead then
table.insert(e,3,{'b',d(-11757),s.link('biography')})
local ae,b=pcall(jx.title,c)if ae then table.insert(e,3,{'s','«'..b..'»'})end
end
return e
end
end
do
local a=Sim
local s,d,T,G,aO=a.U,a.L,a.A,a.Town,a.Hero
local S={}a.Trade=S
local ln={{{'2vD','2vD'},{'2vE','2vE'}},
{{'2vF','2vF'},{'2vG','2vG'}},{{'2vH','2vH'},{'2vI','2vI'}},
{{'2vJ','2vJ'},{'2vK','2vK'}},{{'2vL','2vL'},{'2vM','2vM'}},
{{'2vN','2vN'},{'2vO','2vO'}},{{'2vP','2vP'},{'2vQ','2vQ'}},
{{'2vR','2vR'},{'2vS','2vS'}}}local function kL(c)local B=c.job
local f=B and G.at(a.st.towns[B.town],B.plot)local l=a.Career.field(B)or 8
if l>7 then l=8 end
if l==1 and B.tier<2 or l==3 and B.tier<3 then l=8 end
return l,f
end
function S.pass(i,e)local c=a.st and a.st.hero
return c and c.job and c.job.town==c.railTown and(c.railUntil or 0)>a.st.day
and(i==c.railTown or e==c.railTown)and kL(c)==6
end
local function g7(b,I)b.service=b.service or{}b.service[I]=a.st.day//7+1
G.touch(b)end
local Ft=T.register('trade_task','trade',{'2vT','2vT'},{job=true,mins=120,tire=12,test=function(c,b)if c.army or c.jail or c.ill or a.st.way then return d(-11870)end
if(c.taskUntil or 0)>a.st.day then return a.F(d(-11871),c.taskUntil-a.st.day)end
if kL(c)==4 then
local y=c.home
if not y or not y.own or y.town~=b.id or not G.isOpen(b,y.plot)or G.condOf(b.plots[y.plot])>=10 then
return d(-11872)end
end
end,run=function(c,b)local l,f=kL(c)
c.taskUntil=a.st.day+7
a.Body.gain(a.Body.jobCraft(f),100)if l==1 then
g7(b,'care')for C,g in ipairs(c.pp)do
if g.sick and g.town==b.id then
g.sick,g.told,g.rel=nil,nil,math.min(100,g.rel+12)a.Memory.remember(g,'doctor')a.Self.deed('kind')return a.People.name(g)..d(-11873)
end
end
elseif l==2 then
g7(b,'safe');a.Self.fame(b.id,2);a.Self.deed('honest')elseif l==3 then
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
return a.T(ln[l][1])..d(-11876)end})a.on('night',function()local c=a.st.hero
if c.pupils and c.pupils<=a.st.day then
c.hasRec,c.pupils=true,nil
a.Press.note('life',{'2vb','2vb'},0)end
end)s.screens.trade_skill=function()local c=a.st.hero
local l=kL(c)
local e={{'h',aO.post(c)or d(-11878)},{'t',a.T(ln[l][2])},s.action(Ft,nil,nil,a.T(ln[l][1]),d(-11879))}if l==7 then e[#e+1]={'r',d(-11880),a.money(a.Money.limit())}end
if l==6 and S.pass(c.town,c.job.town)then e[#e+1]={'s',d(-11881)..' '..c.railUntil-a.st.day}end
return e
end
end
do
local a=Sim
local d,ag,am=a.L,a.Family,a.Scene
local function kt(i)local g=a.Secret.find({uid=i.uid})local f=a.st.fam and a.st.fam.kids[i.child]if g and g.kin and g.sick and f and not f.away and ag.age(f)<18 then return g,f end
end
local function oh(f)f.bond=math.min(100,f.bond+8)
f.lv=math.min(60,(f.lv or 5)+3)ag.lift(f,4)end
local function gt(g)g.sick,g.told=nil,nil
a.Memory.remember(g,'doctor')g.rel=math.min(100,g.rel+8)end
local function ge(j,aR)local function aE(i)local c=a.st.hero
if j==4 then return end
if not kt(i)then return d(-11882)end
if c.cash<i.cost then return d(-226)end
if j==3 and a.Check.sk('med')<15 and not(c.reading and(c.reading[51]or 0)>=3)then
return d(-11883)
end
end
return{aR,function(i)local g,f=kt(i)local c=a.st.hero
if not g or aE(i)then return d(-11884)end
if j==4 then
for C,p in ipairs(c.pp)do
if p~=g and p.town==c.town and p.rs and p.rs.gr>=35 then
p.rs.gr=p.rs.gr-35;gt(g)return d(-11885)
end
end
a.Mind.change(c,8)return d(-11886)end
a.pay('hero',{j==1 and g.town or c.town,'biz'},i.cost,j==1 and'doctor'or'study')if j==1 then
gt(g);f.bond=math.max(0,f.bond-3)return d(-11887)
end
oh(f)if j==2 then
a.Mind.change(c,6)return d(-11888)end
local l,aX,a1=a.Check.roll({s={4,8},sk='med',dom='med',d=18},'familyCare')a.Mind.change(c,10)
if l>=0 then gt(g)end
return(l>=0 and d(-11889)or d(-11890))..'\n'..a.Check.say(l,aX,a1)end,can=aE}end
am.def('twoBills',{t={'2vp','2vp'},who=function(i)return kt(i)end,
x=function(i)local g,f=kt(i)if not g then return d(-11892)end
return a.F(d(-11893),a.money(i.cost),ag.kidName(f))
end,o={ge(1,{'2vs','2vs'}),ge(2,{'2vt','2vt'}),ge(3,{'2vu','2vu'}),ge(4,{'2vv','2vv'})}})function a.Household.bills(zj)
local c,q=a.st.hero,a.st
if not q.fam or c.dead or c.army or c.jail or q.way or am.waiting()>0 or(c.nextBills or 0)>q.day then return end
local al=a.px(450)if c.cash<al or c.cash>=2*al then return end
for C,g in ipairs(c.pp)do
if(g.kin==1 or g.kin==2)and(zj==g or not zj and g.sick)and g.town==c.town then
for k,f in ipairs(q.fam.kids)do
if not f.away and ag.age(f)>=7 and ag.age(f)<18 then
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
a.Incidents={deck=a.data(1747,350,350,nil)}end

end}
