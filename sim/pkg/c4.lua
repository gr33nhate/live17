return{function()
do
local a=Sim
local d,af,J,w,E,T,s,_,am=a.L,a.K,a.W,a.Town,a.Hero,a.A,a.U,a.People,a.Scene
local ar=s.screens
local V,N,L=a.clamp,math.max,math.min
local P=a.Story and a.Story.RATE or 40
local gp={}a.Talk=gp
local function G(y)return d(y[1],y[2])end
local function cl(m)return(m:gsub('%$(%d+)',function(j)return a.money(tonumber(j)*P)end))end
local U={}local function i9()local q=a.st
if not q.talk then q.talk={seen={},owed={},used={},reqDay=-40,reqTpl=0,palNext=q.day+90}end
return q.talk
end
local ak=a.data(515,0,62,"|hello:01|work:02|town:03|gossip:04|complain:05|praise:06|bad:07|joke:08|laugh:09|silence:0A|life1:0B|life2:0C|life3:0D|life4:0E|life5:0F|ask1:0G|ask2:0H|ask3:0I|ask4:0J|ask5:0K|ask6:0L|ask7:0M|ask8:0N|ask9:0O|ask10:0P|ask11:0Q|ask12:0R|ask13:0S|ask14:0T|ask15:0U|ask16:0V|ask17:0W|ask18:0X|ask19:0Y|ask20:0Z|ask21:0a|ask22:0b|req1:0c|req2:0d|req3:0e|req4:0f|req5:0g|req6:0h|trait:0i|lesson:0j|lunch:0k|gave:0l|gifts:0m|topic:0n|mood:0o|p_money:0p|p_home:0q|p_alibi:0r|p_wed:0s|p_drink:0t|p_blood:0u|p_bet:0v|p_fish:0w|p_word:0x|p_repay:0y|p_late:0z|look:0+")local z3={[11]='alone',[12]='boss',[16]='autumn',[21]='poor',[22]='kids'}local Ar={work='232212',town='213123',life='323022',joke='212132',gossip='103023',complain='322201',advice='232213',praise='212031'}
local rt={0,18,32,46,60}local uR={work=2,town=3,gossip=4,complain=5,praise=6,life=7}function gp.tier(h0)if h0>=80 then return d(-2492)elseif h0>=55 then return d(-2493)elseif h0>=30 then return d(-2494)elseif h0>=12 then return d(-2495)end
return d(-2496)end
local function m3(g)return g.tr or a.hash(g.n or 1,g.s or 1,(g.f and 1 or 2)+(g.name and#g.name[1]or 0),29)%6+1 end
local function te(g)local l=a.hash(a.st.seed,a.st.day,(g.n or 1)*31+(g.s or 1),77)%10+1;return l<=3 and 1 or l<=7 and 2 or l<=8 and 3 or 4 end
gp.temper,gp.moodOf=m3,te
local function wA(g)local i=_.pairs(g);return(G(i):match('^%S+'))or''end
local function lF(g,i)i=i or{};i.pf,i.pn,i.ps,i.nm=g.f and true or false,g.n or 1,g.s or 1,g.name and g.name[2]or nil;return i end
local function d0(i)
for C,p in ipairs(a.st.hero.pp)do
if(p.f and true or false)==i.pf and(p.n or 1)==i.pn and(p.s or 1)==i.ps and(p.name and p.name[2]or nil)==i.nm then return p end
end
end
local function Ed(i)return _.pairs(d0(i)or{f=i.pf,n=i.pn,s=i.ps})end
local function ix(i)local g=d0(i);if g then return _.name(g)end;local h,n=Ed(i);return G(h)..' '..G(n)end
local function bn(g)if g.town~=a.st.hero.town then return d(-728)end end
local function f0(b,Q)for z in Q:gmatch('%a+')do if w.count(b,z)>0 then return a.T(af.list[af.by[z]].name)end end
end
local function vz(g)local c,b=a.st.hero,a.st.towns[g.town]local r,C,B=w.labour(b)local A,bA,be,h0,R,xE=a.month(),w.pop(b),g.age,g.rel,c.job,a.st.min
local h={h=c,t=b,m=A,winter=A==12 or A<=2,summer=A>=6 and A<=8,autumn=A>=9 and A<=11,spring=A>=3 and A<=5,
hot=A==7 or A==8,evening=xE>=720,morning=xE<300,job=R and true,idle=not R,mayor=c.mayor==b.id,ill=c.ill and true,tired=c.energy<30,rich=c.cash>=800*P,poor=c.cash<12*P,plant=f0(b,'plant factory mine')and true,small=bA<150,large=bA>=1500,crisis=r-B>r//10,boom=B>r,
old=be>=50,young=be<32,friend=h0>=55,new=h0<15,warm=h0>=30,jail=c.traits and c.traits.record,elder=E.age()>=55,modern=a.year()>=1990,past=a.year()<1960,colleague=R and R.town==g.town and R.plot==g.work}h.cold=h.winter
for C,p in ipairs(c.pp)do if p.mate then h.family=true end end
h.alone=not h.family
local x=a.st.fam
h.kids=x and type(x.kids)=='table'and#x.kids>0
for k=1,#b.plots do
local p=b.plots[k]if p&63>0 and w.ownerOf(p)==2 and af.list[p&63].jobs>0 then h.boss=true;break end
end
return h
end
local function p0(b)local y=a.Civic and a.Civic.mayor and a.Civic.mayor(b)
if type(y)=='table'then y=(y.n or y.name)and _.name(y)or G(y)end
if type(y)~='string'or y==''then y=_.name({f=false,n=a.hash(a.st.seed,b.id,5)%12+1,s=a.hash(a.st.seed,b.id,6)%16+1})end
return(y:match('%S+$'))end
local function cV(y,g)local m=type(y)=='table'and cl(G(y))or y
local c,b=a.st.hero,a.st.towns[g.town]if m:find('{o}',1,true)then
local Q={}for C,p in ipairs(c.pp)do if p~=g and p.town==g.town then Q[#Q+1]=p end end
local D=Q[1]and Q[a.hash(a.st.day,#m,g.n or 1)%#Q+1]U.other=D
local ai=D and wA(D)or d(-2497)
m=m:gsub('{o} {([^{}|]*)|([^{}|]*)}',function(i,e)return'{o} '..(D and D.f and e or i)end):gsub('{o}',function()return ai end)end
m=m:gsub('{(%a)}',function(o)if o=='h'then return(E.name():match('^%S+'))elseif o=='n'then return _.name(g)elseif o=='c'then return w.name(b)
elseif o=='m'then return p0(b)elseif o=='r'then return g.work>0 and w.isOpen(b,g.work)and a.T(w.at(b,g.work).name)or d(-919)elseif o=='p'then return f0(b,'plant factory mine')or''elseif o=='w'then
local l=J.roadsOf(b.id)local p=l[1]and l[a.hash(a.st.day,g.s or 1,3)%#l+1]
return p and w.name(a.st.towns[p[1]==b.id and p[2]or p[1]])or d(-2498)end
end)return(m:gsub('{([^{}|]*)|([^{}|]*)}',g.f and'%2'or'%1'):gsub('<([^<>|]*)|([^<>|]*)>',c.sex==2 and'%2'or'%1'))end
gp.fill=cV
local function bD(dT,z,g,h,cT)
local bH=z and i9().seen
local cM,db={},{}for k,p in ipairs(dT)do
local oB=type(p[1])=='table'local o,jS=oB and p[2],oB and p[3]if not(o and not h[o])and not(jS and jS~=cT)then
local ay=false
if bH then for C,m in ipairs(bH)do if m==z*100+k then ay=true;break end end end
db[#db+1]=k
if not ay then cM[#cM+1]=k;if o or jS then cM[#cM+1]=k end end
end
end
local O=#cM>0 and cM or db
if#O==0 then return''end
local k=O[bH and a.rnd(#O)or a.hash(a.st.day,g.n or 1,g.s or 1,g.rel)%#O+1]if bH then
bH[#bH+1]=z*100+k
if#bH>60 then table.remove(bH,1)end
end
local p=dT[k]return cV(type(p[1])=='table'and p[1]or p,g)end
local function Bj(g,h)local c,b=h.h,h.t
local O={}if c.ill then O[#O+1]=d(-2499)end
if c.mood<40 then O[#O+1]=d(-2500)end
if c.energy<30 then O[#O+1]=d(-2501)end
if not a.Hero.works(c)then O[#O+1]=d(-2502)end
if h.m>=9 and(c.dress or 0)==0 then O[#O+1]=d(-2503)end
if not c.home then O[#O+1]=d(-2504)end
if c.cash>600*P and not h.boss then O[#O+1]=d(-2505)end
if c.job and not c.hasRec then O[#O+1]=d(-2506)end
local bB=E.rumour(b)if not bB then local l=J.roadsOf(b.id)[1];bB=l and a.st.towns[l[1]==b.id and l[2]or l[1]]end
if bB then
local aA,hq=a.money(E.pay(bB,1)),f0(bB,'plant factory mine sawmill workshop')O[#O+1]=hq and a.F(d(-2507),w.name(bB),aA,a.lower(hq))
or a.F(d(-2508),w.name(bB),aA)end
if#O==0 then return d(-2097)end
return O[a.rnd(#O)]end
local function zi(g)return 35+(g.rel>=55 and 10 or 0)+(m3(g)==2 and 10 or 0)end
local function wL()local u=ak:get('gifts');return u[U.gift or 1]or u[1]end
local function ou(z)return function(c,b,k,g)if not g or not g.rel then return d(-2509)end
local aj=bn(g)if aj then return aj end
if z=='lesson'then
if g.work==0 or not w.isOpen(b,g.work)then return d(-739)end
if g.rel<12 then return d(-736)end
if c.learnDay==a.st.day then return d(-2510)end
if c.skill>=zi(g)then return d(-2511)end
elseif z=='present'and a.st.day-(g.giftDay or-99)<7 then return d(-2512)end
end
end
local function fa(z)return function(c,b,k,g)local Y=a.st.day
if z=='lesson'then
c.learnDay=Y
a.School.lesson(c,g)c.skill=L(zi(g),c.skill+(g.rel>=55 and 2 or 1))if g.last~=Y then g.rel=V(g.rel+5,0,100);g.last=Y end
return a.F(d(-2513),c.skill)..cV(ak:get('lesson')[Y%4+1],g)
elseif z=='present'then
local u,cT=wL(),m3(g)local ep=u[3]:find(tostring(cT),1,true)and 2 or((U.gift or 1)+cT)%5==0 and 0 or 1
local j=ep==0 and-2 or u[ep==2 and 4 or 5]g.giftDay=Y
g.rel=V(g.rel+j,0,100)if g.mate and g.love and j>0 then g.love=V(g.love+j//2,0,100)end
return cV(ak:get('gave')[ep+1],g)..' '..a.F(d(-2514),(j>0 and'+'or'')..j)end
return a.F(d(-731),_.name(g))end
end
local function aD(z,ai,b)b.id,b.cat,b.name,b.test,b.run=z,'people',ai,ou(z),fa(z)
b.mins,b.cost,b.tire,b.from,b.to=b.mins or 0,b.cost or 0,b.tire or 0,0,a.DAY+1
T.list[#T.list+1]=b;T.by[z]=b
end
aD('chat',{'0dJ','0dJ'},{mins=30,tire=3})aD('lesson',{'0dK','0dK'},{mins=60,tire=7})aD('present',{'0dL','0dL'},{tag='goods',mins=30,cost=function()return wL()[2]*P end})
function gp.open(g)U.p,U.ru,U.said,U.note,U.ask,U.mode,U.other=g,a.ru,nil,nil,nil,nil,nil
U.line=bD(ak:get('hello'),nil,g,vz(g))if(g.rel or 0)<40 and not g.kin then
for C,O in ipairs(ak:get('look'))do if a.Self.is(O[1])then U.said=cV(O[2],g);break end end
end
end
local function sk(an,g)local c,b=a.st.hero,a.st.towns[g.town]a.Self.apply(an,{as={satiety='food',craft='_'},why='tired',town=b,who=g,pay='gift'})if an.craft and c.skill<30 then c.skill=c.skill+1 end
end
local function Er(g,h)local bH,O=i9().seen,{}
for k=1,22 do
local o=z3[k]if not o or h[o]then
local ay=false
for C,m in ipairs(bH)do ay=ay or m==2000+k end
if not ay then O[#O+1]=k end
end
end
if#O==0 then return end
local k=O[a.rnd(#O)]bH[#bH+1]=2000+k
if#bH>60 then table.remove(bH,1)end
U.ask,U.askText=k,cV(ak:get('ask'..k)[1],g)
end
function gp.say(g,eQ)local q=a.st
local ds=g.last~=q.day
local hD=g.rel
local ae,aN=T.run(T.by[ds and'talk'or'chat'],nil,g)a.said=nil
U.said,U.note,U.ask,U.other=nil,nil,nil,nil
if not ae then U.line=aN;return false end
local bY=g.rel-hD
g.rel=hD
local cT,i8=m3(g),te(g)local ep=Ar[eQ]:byte(cT)-48
if g.topic==eQ and ep>0 then ep=ep-1 end
g.topic=eQ
if eQ=='complain'and i8==4 then ep=3 elseif i8==4 and ep>1 then ep=ep-1 elseif i8==1 and ep==1 then ep=2 end
local aH,c4=ep==0 and-2 or 1+ep*3,5
local h=vz(g)if eQ=='joke'then
local pG=a.rnd(100)<=50+E.q(5)*6+ep*9
U.said=bD(ak:get('joke'),7,g,h)U.line=bD(ak:get(pG and'laugh'or'silence'),pG and 8 or 9,g,h)aH=pG and 6+ep*2 or(i8==4 or ep==1)and-2 or 1
c4=pG and 10 or-3
elseif eQ=='life'then
local j=g.known or 0
if j<5 and hD>=rt[j+1]and(ep>0 or hD>=25)then
local gG=ak:get('life'..j+1)g.known=j+1
U.line=cV(gG[a.hash(g.n or 1,g.s or 1,40+j)%#gG+1],g)aH=9
elseif j>=5 then U.line=d(-2518);aH=4
else U.line=bD(ak:get('bad').life,15,g,h);aH=j==0 and 1 or 2 end
c4=4
elseif eQ=='advice'then U.line=Bj(g,h);c4=3
elseif ep==0 then U.line=bD(ak:get('bad')[eQ],uR[eQ]+8,g,h);c4=-1
else
U.line=bD(ak:get(eQ),uR[eQ],g,h,cT)if eQ=='complain'then c4=6 end
end
E.fx({mood=ds and c4-4 or c4>0 and c4//2 or c4})if aH<0 then g.rel=V(hD+aH,0,100)elseif ds then g.rel=V(hD+N(1,(aH+bY-4)*a.Self.lean()//100),0,100)else U.note=d(-2519)end
if eQ=='gossip'and ep>0 and U.other and a.rnd(8)==1 then
local D=U.other
D.rel=N(0,D.rel-3)U.said=a.F(d(-2520),wA(D))end
U.other=nil
if a.rnd(5)<=2 and g.askDay~=q.day then g.askDay=q.day;Er(g,h)end
return true
end
function gp.answer(g,f)local p=U.ask and ak:get('ask'..U.ask)local i=p and p[2][f]if not i then return false end
local c,an=a.st.hero,i[4]if an and(an.cash or 0)<0 and c.cash<-an.cash*P then U.note=d(-226);return false end
local j,cT=i[2],tostring(m3(g))if i[5]and i[5]:find(cT,1,true)then j=j+3 end
if i[6]and i[6]:find(cT,1,true)then j=j-4 end
g.rel=V(g.rel+j,0,100)if an then sk(an,g)end
U.said,U.note,U.ask=nil,nil,nil
U.line=cV(i[3],g)..' '..a.F(d(-2514),(j>0 and'+'or'')..j)
return true
end
local function jK(z,g,Dn)local ae,at=T.run(T.by[z],nil,g)a.said=nil
U.said,U.note,U.ask=nil,nil,nil
if a.st.hero.dead then a.forget();s.home('dead');return end
U.line=ae and Dn and G(ak:get('lunch')[a.st.day%4+1])or at
if ae and z=='stay'then a.save();a.said=at;s.home('hero')end
return ae
end
local function hF(g)return{'img',142,function(u,h,n)local i8=te(g)s.round(h-8,n,116,132)if a.Face then a.Face.who(u,h-5,n+7,1.1,g,i8==1 and 1 or i8==4 and 2 or nil)end
local a9,bh=h+118,330
local ai=_.name(g)if s.width(ai,22)<=bh then s.bold(a9,n-2,ai,22)else s.bold(a9,n,s.wrap(ai,18,bh)[1],18)end
s.text(a9,n+28,gp.tier(g.rel),18)local j=g.rel..'/100's.text(a9+bh-s.width(j,17),n+29,j,17)u:rect(a9,n+54,bh,12)if g.rel>0 then s.fill(a9+2,n+56,(bh-4)*V(g.rel,0,100)//100,8)end
local av=(g.kin==1 and d(-2521)or g.kin==2 and d(-2522)or G(ak:get('trait')[m3(g)]))..a.F(d(-2523),g.age)
s.text(a9,n+72,s.wrap(av,17,bh)[1],17)s.text(a9,n+95,d(-2524)..G(ak:get('mood')[i8]),17)s.text(a9,n+117,a.F(d(-2525),g.known or 0),16)end}end
local function kR(i)local F={}local al=T.costOf(i,E.town(),0)
if T.start(i)>a.st.min then F[#F+1]=d(-786)..a.clock(T.start(i))end
if i.mins>0 then F[#F+1]=a.span(i.mins)end
if al>0 then F[#F+1]=a.money(al)end
return#F>0 and table.concat(F,' · ')or nil
end
local function f7(g)if type(g)=='table'and g.rel then for C,p in ipairs(a.st.hero.pp)do if p==g then return end end end
return{{'h',d(-985)},{'t',d(-2526)},{'b',d(-772),function()s.back()end}}end
local function xM(e)e[#e+1]={'b',d(-2527),function()U.mode=nil end};return e end
ar.people=function()local c,b=a.st.hero,E.town()local e={{'h',d(-985)}}if#c.pp==0 then e[#e+1]={'t',d(-2528)}end
for C,g in ipairs(c.pp)do
e[#e+1]={'b',_.name(g),function()s.go('person',g)end,(g.town~=b.id and w.name(a.st.towns[g.town])..' · 'or'')..gp.tier(g.rel)..' · '..g.rel}end
local A=a.st.talk
if A and#A.owed>0 then
e[#e+1]={'gap',6}for C,D in ipairs(A.owed)do e[#e+1]={'r',d(-2529),ix(D)..': '..a.money(D.full)}end
end
e[#e+1]={'s',d(-2530)}return e
end
ar.person=function(g)local e=f7(g)if e then return e end
e={hF(g)}if a.said then e[#e+1]={'note',a.said}end
e[#e+1]={'t',_.about(g)}
a.Pulse.about(e,g)e[#e+1]={'b',d(-2531),function()gp.open(g);s.go('talk',g)end,nil,bn(g)}for z in('treat stay repay letter'):gmatch('%a+')do
local i=T.by[z]local aj,M=T.can(i,nil,g)if not aj or M~='other'then
e[#e+1]={'b',a.T(i.name),function()
local ae=T.run(i,nil,g)if a.st.hero.dead then a.forget();s.home('dead')elseif ae and z=='stay'then a.save();s.home('hero')end
end,kR(i),aj}end
end
for C,a5 in ipairs(s.personMore)do a5(e,g)end
return e
end
ar.talk=function(g)local e=f7(g)if e then return e end
if U.p~=g or U.ru~=a.ru then gp.open(g)end
local c=a.st.hero
e={hF(g)}if U.said then e[#e+1]={'s',U.said}end
if U.line and U.line~=''then e[#e+1]={'t',U.line}end
if U.note then e[#e+1]={'s',U.note}end
if U.ask then
e[#e+1]={'gap',6}e[#e+1]={'t',U.askText}for f,i in ipairs(ak:get('ask'..U.ask)[2])do e[#e+1]={'b',cl(G(i[1])),function()gp.answer(g,f)end}end
e[#e+1]={'b',d(-2532),function()U.ask,U.note=nil,nil end}return e
end
if U.mode=='gift'then
e[#e+1]={'s',d(-2533)}if not w.has(E.town(),'goods')then
e[#e+1]={'t',d(-2534)}
else
for f,u in ipairs(ak:get('gifts'))do
U.gift=f
e[#e+1]={'b',G(u[1]),function()U.gift=f;if jK('present',g)then U.mode=nil end end,a.money(u[2]*P),(T.can(T.by.present,nil,g))}end
end
return xM(e)end
if U.mode=='help'then
e[#e+1]={'s',d(-2535)}
for z in('tip stay borrow'):gmatch('%a+')do
local i=T.by[z]e[#e+1]={'b',a.T(i.name),function()jK(z,g)end,kR(i),(T.can(i,nil,g))}end
local aj=a.st.day-(g.helpDay or-99)<14 and d(-2536)
or c.hasRec and d(-2537)or nil
e[#e+1]={'b',d(-2538),function()g.helpDay=a.st.day;c.hasRec=true
a.news({'0dh','0dh'},0,_.pairs(g))
U.said,U.note=nil,nil
U.line=d(-2540)end,nil,aj}return xM(e)end
e[#e+1]={'s',a.F(d(-2541),a.span(T.by[g.last~=a.st.day and'talk'or'chat'].mins))}
local u={'g'}for C,p in ipairs(ak:get('topic'))do u[#u+1]={G(p[2]),function()gp.say(g,p[1])end}end
e[#e+1]=u
local function bM(A)return function()U.mode,U.said,U.note=A,nil,nil end end
u={'g',{d(-2516),function()jK('lesson',g)end},
{d(-2542),function()jK('treat',g,true)end},{d(-2543),bM('gift')}}if g.rel>=55 then u[#u+1]={d(-2544),bM('help')}end
e[#e+1]=u
return e
end
local lZ={{14,0,0},{15,0,-5},{14,-34,-9},{12,-28,-7},{15,-24,-7},{14,0,-6}}
local fN={4,-2,8,-3,-4,5}local function ir(i)return i.tpl==1 and N(4*P,i.amt*4//10)or i.tpl==2 and 10*P or i.tpl==3 and i.amt+8*P or i.tpl==6 and 14*P or 0 end
local function yA(y,i)return(G(y):gsub('{h}',function()return(E.name():match('^%S+'))end):gsub('{a}',function()return a.money(i.amt)end):gsub('{b}',function()return a.money(ir(i))end))end
local function hW(g,i,gO,M,b1)local A=i9()A.owed[#A.owed+1]=lF(g,{amt=gO,full=i.amt or gO,due=a.st.day+b1,town=g.town,k=M})end
local function EB(i,k)local g,c=d0(i),a.st.hero
if not g then return end
local b,j=i.tpl,i.amt
local h,n=_.pairs(g)
if k==3 then
a.Memory.remember(g,'refuse')g.rel=N(0,g.rel-(b==6 and 20 or 18))a.news({'0dn','0dn'},0,h,n)return
elseif k==2 then
if b==4 then E.fx({energy=-16,mood=-3})elseif b==5 then E.fx({mood=-4})else a.pay('hero',{g.town,'folk'},ir(i),'gift')end
a.Memory.remember(g,'help')g.rel=V(g.rel+fN[b],0,100)return
end
local x=lZ[b]if b<=2 then
a.pay('hero',{g.town,'folk'},j,'loan')hW(g,i,b==1 and((g.rel>=72 or a.rnd(100)<=75)and j or j//2)or a.rnd(100)<=80 and j or j*6//10,1,14)elseif b<=4 then a.pay('hero',{g.town,'biz'},j,'gift')
elseif b==5 then
if c.job and c.job.due>=j then c.job.due=c.job.due-j else a.pay('hero',{g.town,'biz'},L(c.cash,j),'gift')end
else c.hasRec=nil end
E.fx({energy=x[2],mood=x[3],health=b==3 and-4 or 0},'tired')a.Memory.remember(g,b<=2 and'loan'or'help')a.Self.deed('kind')
g.rel=V(g.rel+x[1],0,100)g.last=a.st.day
local bJ=ak:get('req'..b)[4]a.news(bJ,0,h,n,a.money(j))return a.F(G(bJ),G(h),G(n),a.money(j))end
local function EA(i,k)local c,j,b=a.st.hero,i.amt,i.tpl
if k==1 then
if not(b<=2 and c.cash>=j or b==3 and c.cash>=j and c.energy>=30 and c.health>25 or b==4 and c.cash>=j and c.energy>=26
or b==5 and c.energy>=24 and(c.cash>=j or c.job and c.job.due>=j)or b==6)then
return d(-2546)end
elseif k==2 and not(b==4 and c.energy>=18 or b==5 or b~=4 and c.cash>=ir(i))then
return d(-2547)end
end
local function ts(y,i)local m=cl(G(y))m=m:gsub('{n}',function()return ix(i)end):gsub('{m}',function()return a.money(i.v or 0)end)
return(m:gsub('{([^{}|]*)|([^{}|]*)}',i.pf and'%2'or'%1'):gsub('<([^<>|]*)|([^<>|]*)>',a.st.hero.sex==2 and'%2'or'%1'))end
local function xJ(g,j)g.rel=V(g.rel+(j>0 and g.rel>60 and N(1,j*(105-g.rel)//45)or j),0,100)if j>0 then g.last=a.st.day end
return j>=8 and d(-2548)or j<=-8 and d(-2549)or''end
local function tE(aL,j)j=L(j,N(0,a.st.towns[aL].folk))if j>0 then a.pay({aL,'folk'},'hero',j,'loan')end
return j
end
local function Ee(i,k)local g,c=d0(i),a.st.hero
local ba=ak:get('p_'..tostring(i.k))if not g or not ba then return end
local p,aL=ba[k+2],g.town
local y=(i.v or 0)*(p.part or 100)//100
if p.part and y<1 then y=1 end
if(p.pay or p.bet)and c.cash<y then a.note(a.F(d(-256),a.money(y)));return false end
local m,dM,j,d8=p.x,true,0,''if p.poor then m=c.cash<p.poor*P and p.x or p.y end
if p.pay then
a.pay('hero',{aL,p.pay},y,p.why)if p.owe then hW(g,{amt=y},y,2,250+a.rnd(400))end
end
if p.try then dM=a.rnd(100)<=V(p.try[2]+30+E.q(p.try[1])*8,8,93)
elseif p.chance then dM=a.rnd(100)<=p.chance end
if p.ok then m=dM and p.ok or p.bad end
if p.bet then
a.pay('hero',{aL,'biz'},y,'gift')local l=a.rnd(100)j=l<=30 and y*3 or l<=55 and y or 0
if j>0 then a.pay(a.st.towns[aL].biz>=j and{aL,'biz'}or'world','hero',j,'gift')end
m=l<=30 and p.ok or l<=55 and p.even or p.bad
end
if p.get then j=tE(aL,i.v*p.get//100)end
if p.late then j=tE(aL,i.v*(a.rnd(100)<=55 and 7 or 2)//10)end
if p.fine and not dM then
local ed=L(c.cash,V(c.cash//50,20*P,3000*P))if ed>0 then a.pay('hero',{aL,'gov'},ed,'fine');d8=' '..a.F(d(-2550),a.money(ed))end
end
if p.energy or p.health then E.fx({energy=p.energy,health=p.health and-L(-p.health,N(0,c.health-10))},'tired')end
if p.stock and dM then c.stock=c.stock+p.stock end
if p.jobless=='any'or p.jobless and not dM then g.work=0 end
if p.badcl and not dM then xJ(g,p.badcl)end
local at=a.F(ts(m,i),a.money(j))..d8
if p.die and dM then
a.news({'0BM','0BM'},0,_.pairs(g))local lB=c.pp
for f=#lB,1,-1 do if lB[f]==g then table.remove(lB,f)end end
end
if p.mood then E.fx({mood=(2*p.mood-(p.st or 0))//2})end
return at..(p.cl and xJ(g,p.cl)or'')end
local function zl(aR,aE,dc)local D={}for k=1,3 do D[k]={function(i)return aR(i,k)end,function(i)return dc(i,k)end,can=aE and function(i)return aE(i,k)end}end
return D
end
am.def('tk_req',{t={'0dt','0dt'},who=d0,
x=function(i)local g=d0(i)if not g then return d(-2552)end
local l=ak:get('req'..i.tpl)return gp.tier(g.rel)..', '..g.rel..'/100. '..yA(l[5][i.v or 0]or l[1],i)
end,o=zl(function(i,k)if k==3 then return a.F(d(-2553),i.tpl==6 and 20 or 18)end
return yA(ak:get('req'..i.tpl)[k+1],i)end,EA,EB)})am.def('tk_pal',{who=d0,t=function(i)local ba=ak:get('p_'..tostring(i.k));return ba and G(ba[1])or''end,
x=function(i)local ba=ak:get('p_'..tostring(i.k));return ba and ts(ba[2],i)or''end,o=zl(function(i,k)local ba=ak:get('p_'..tostring(i.k));return ba and ts(ba[k+2][1],i)or d(-1055)end,nil,Ee)})local function Ef(g,A)
local c,aE=a.st.hero,{}local be=E.age()local function aa(f,j,ax)if f~=A.palLast and(A.used[f]or 0)<(ax or 2)then for C=1,j do aE[#aE+1]=f end end end
aa('fish',2,3);aa('drink',1);aa('blood',1,1);aa('alibi',be<50 and 2 or 1,1)if c.home and c.home.town==c.town then aa('home',1,1)end
local xT=false
for C,D in ipairs(A.owed)do if D.k==2 and d0(D)==g then xT=true end end
if not xT then aa('money',3)end
if not g.wed and be>=22 and be<50 then aa('wed',3,1)end
if c.cash>=60*P then aa('bet',2,1)end
if c.cash>=2000*P or be>=35 then aa('word',1,3)end
return aE[1]and a.Self.choose(aE,'pal')end
local AZ={money=1215,bet=1540,blood=625}a.on('week',function()local q,c=a.st,a.st.hero
if not c or c.dead or am.waiting()>0 then return end
local A=i9()if q.day-A.reqDay>=(q.detail==1 and 104 or q.detail==3 and 28 or 56)and a.rnd(100)<=22 then
local o={}for C,g in ipairs(c.pp)do
if not g.kin and g.town==c.town and g.rel>=32 and q.day-(g.reqDay or-99)>=56 then o[#o+1]=g end
end
if o[1]then
local g=o[a.rnd(#o)]local dT={1,2,3,4}if c.job then dT[#dT+1]=5 end
if c.hasRec then dT[#dT+1]=6 end
local iF=a.Self.choose(dT,'req')
if iF==A.reqTpl then iF=dT[1]==iF and dT[2]or dT[1]end
local rE=iF==1 and(24+a.rnd(5)*6)*P or iF==2 and 30*P or iF==3 and 10*P or iF==4 and 8*P
or iF==5 and N(40,E.pay(q.towns[c.job.town],c.job.tier,c.job.plot)//6)or 16*P
if am.push('tk_req',lF(g,{tpl=iF,amt=rE,v=a.rnd(#ak:get('req'..iF)[5]+1)-1}))then
A.reqDay,A.reqTpl,g.reqDay=q.day,iF,q.day
return
end
end
end
if q.day>=A.palNext then
local o={}for C,g in ipairs(c.pp)do if not g.kin and not g.mate and g.town==c.town and g.rel>=55 then o[#o+1]=g end end
if o[1]then
local g=o[a.rnd(#o)]local f=Ef(g,A)local m=f and AZ[f]
if f and am.push('tk_pal',lF(g,{k=f,v=m and N(m%100*P,L(c.cash//100*(m//100),20000*P))or nil}))then
A.used[f]=(A.used[f]or 0)+1;A.palLast=f
if f=='wed'then g.wed=a.year()end
A.palNext=q.day+120+a.rnd(200)end
end
end
end)a.on('night',function()
local q,c=a.st,a.st.hero
if not c or c.dead then return end
for C,g in ipairs(c.pp)do
if g.rel>=55 and not g.fr then
g.fr=true
if not g.kin then a.news({'0dw','0dw'},0,_.pairs(g))end
elseif g.fr and g.rel<45 then g.fr=nil end
end
local A=q.talk
if not A then return end
for k=#A.owed,1,-1 do
local D=A.owed[k]if q.day>=D.due then
local g=d0(D)if not g then table.remove(A.owed,k)elseif D.k==2 then
if am.push('tk_pal',lF(g,{k=a.rnd(100)<=61+g.rel//5 and'repay'or'late',v=D.amt}))then table.remove(A.owed,k)end
else
local h,n=_.pairs(g)local j=tE(D.town,D.amt)if j<D.full then a.news({'0dx','0dx'},0,h,n,a.money(j),a.money(D.full))else a.news({'0dy','0dy'},0,h,n,a.money(j))end
table.remove(A.owed,k)end
end
end
end)end
do
local a=Sim
local d,E,w,af,am,_=a.L,a.Hero,a.Town,a.K,a.Scene,a.People
local V,N,L=a.clamp,math.max,math.min
local P=a.Story and a.Story.RATE or 40
local jp={}a.Days=jp
local function W()return a.st.hero end
local function dw(j)return a.rnd(100)<=V(j,5,95)end
local ju={['Лев']='Льва',['Пётр']='Петра',['Павел']='Павла'}local function nw(j,dr)if not a.ru or ju[j]then return ju[j]or j,ju[j]or j end
local m=j:match('^(.*)а$')if m then
local sL=not(m:match('г$')or m:match('к$')or m:match('х$')or m:match('ж$')or m:match('ш$')or m:match('ч$')or m:match('щ$'))
return m..(sL and'ы'or'и'),m..'у'end
m=j:match('^(.*)я$')if m then return m..'и',m..'ю'end
if dr then return j,j end
m=j:match('^(.*)й$')or j:match('^(.*)ь$')if m then return m..'я',m..'я'end
return j..'а',j..'а'end
local function aM(y,i)local m=type(y)=='table'and a.T(y)or d(y)
if not m:find('[{<$]')then return m end
if m:find('{',1,true)then
local ai=i and(i.n or i.name)and(_.name(i):match('^%S+'))or''local dB,bg=nw(ai,i and i.f)local b=a.st.towns[W().town]m=m:gsub('{([ngvc])}',function(f)return f=='n'and ai or f=='g'and dB or f=='v'and bg or w.name(b)end)
local dr=i and i.f
m=m:gsub('{([^{}|]*)|([^{}|]*)}',function(h,n)return dr and n or h end)end
if m:find('<',1,true)then
local dr=W().sex==2
m=m:gsub('<([^<>|]*)|([^<>|]*)>',function(h,n)return dr and n or h end)end
return(m:gsub('%$(%d+)',function(j)return a.money(tonumber(j)*P)end))
end
local function bx(i)if not(i.n or i.name)then return end
for C,g in ipairs(W().pp)do
if i.name then if g.name and g.name[2]==i.name[2]then return g end
elseif not g.name and g.n==i.n and g.s==i.s and g.f==i.f then return g end
end
end
local function ny(i)local g=bx(i);if g then g.vq=a.st.day end end
local dA=E.boss
local function o4(y)local cP,aA,b=dA()if not cP then return 0 end
local j=L(N(2*P,aA*y//100),N(0,b[cP[2]]))if j>0 then a.pay(cP,'hero',j,'bonus')end
return j
end
local function ed(y)local cP,aA=dA()if not cP then return 0 end
local j=L(W().cash,N(2*P,aA*y//100))if j>0 then a.pay('hero',cP,j,'fine')end
return j
end
local vA=false
local function sF(an,i)local c,q=W(),a.st
local F=a.Self.apply(an,{as={satiety='food',tr='trust',raise='_raise'},why=vA and'work'or'ill',who=an.tr and bx(i)or nil,meds=1})
local d8={}if an.mins then q.min=L(a.DAY,q.min+an.mins);F[#F+1]=a.span(an.mins)end
if an.bonus then
local j=o4(an.bonus)if j>0 then d8[#d8+1]=d(-2557)..a.money(j)..'.'end
end
if an.raise then
local j=o4(an.raise*12)if j>0 then d8[#d8+1]=d(-2558)..a.money(j)..'.'end
end
if an.fine then
local j=ed(an.fine)if j>0 then d8[#d8+1]=d(-2559)..a.money(j)..'.'end
end
local yV=an.skl or an.craft and an.craft[2]if yV then
local ax=c.job and an.skl and N(c.skill,af.tier[c.job.tier].top)or 100
local j=L(ax,c.skill+(yV+1)//2)-c.skill
if j>0 then c.skill=c.skill+j;d8[#d8+1]=d(-2560)..j..'.'end
end
if an.hurt then
E.fx({health=-L(10,N(0,c.health-15))},'work')if not c.ill then c.ill={sev=1,days=0,len=5}end
d8[#d8+1]=d(-2561)
end
if an.cold then ny(i)end
if an.miss and c.job then c.job.miss=c.job.miss+an.miss;d8[#d8+1]=d(-2562)end
if an.sack and c.job then
E.lose({'0e3','0e3'})
d8[#d8+1]=d(-2563)end
local m=a.Self.words(F)if#d8>0 then m=m..(m~=''and' 'or'')..table.concat(d8,' ')end
return m
end
local function cC(an,i,at)local m=sF(an,i)
if not at then return m end
return(at:gsub('^ ',''))..(m~=''and'\n'..m or'')end
local function dn(j)j=j*P
if W().cash<j then return a.F(d(-256),a.money(j))end
end
local iL=a.data(577,0,89,"|d_cow:01|d_hail:02|d_change:03|d_queue:04|d_press:05|d_plan:06|d_night:07|d_hen:08|d_dunce:09|d_mother:0A|d_case:0B|d_rumor:0C|d_penny:0D|d_rider:0E|d_road:0F|d_salt:0G|d_wire:0H|d_sweep:0I|d_strike:0J|d_invent:0K|d_cat:0L|d_wallet:0M|d_lot:0N|d_photo:0O|d_noise:0P|d_old:0Q|d_class:0R|q_circus:0S|q_petard:0T|q_twin:0U|q_flat:0V|q_bees:0W|q_piano:0X|q_chess:0Y|q_ring:0Z|q_vote:0a|q_ladder:0b|q_film:0c|q_swap:0d|q_frost:0e|q_heat:0f|q_goat:0g|q_ghost:0h|q_match:0i|q_debtor:0j|q_lamp:0k|q_lost:0l|q_stamp:0m|q_guard:0n|q_string:0o|q_find:0p|q_defend:0q|hd_newyear:0r|hd_thaw:0s|hd_labour:0t|hd_fires:0u|hd_fair:0v|hd_memory:0w|v_quarrel:0x|v_peace:0y|house_leak:0z|house_mice:0+|house_wall:0-|house_orchard:10|house_guests:11|s_blind:12|s_lame:13|s_deaf:14|s_rich:15|s_ball:16|s_bread:17|s_shoes:18|s_papers:19|s_record:1A|s_trusted:1B|s_fence:1C|s_seat:1D|s_vet:1E|s_scar:1F|s_famous:1G|s_notor:1H|s_letters:1I|s_lecture:1J|s_woman:1K|s_young:1L|s_kids:1M|s_spouse:1N|s_owed:1O|s_night:1P")local A6=a.data(666,10,10,nil)local AL=a.data(676,7,7,nil)local AW={function(i)a.pay('hero','world',25*P,'scene')if dw(42+E.q(4)*8)then
a.pay('world','hero',160*P,'scene')return aM(d(-3331),i)..'\n'..sF({fame=5},i)
end
return d(-3332)end,function()a.pay('hero','world',2*P,'scene')local l=a.rnd(1000)local j=l<=2 and 1000 or l<=30 and 60 or l<=180 and 5 or 0
if j>0 then a.pay('world','hero',j*P,'scene')end
return j==0 and d(-3333)or j>=1000 and d(-3334)..' (+'..a.money(j*P)..')'or d(-3335)..a.money(j*P)..'.'
end,function(i)return cC({cash=3+W().skill//5+a.rnd(4),energy=-16,fame=3},i,d(-3336))end,}local function D8(t,i)if t.special then return AW[t.special](i)end
if t.pick then local o=t[a.rnd(t.pick)];return cC(o[1],i,aM(o[2],i))end
local o=jp.spec(t)if not o then return sF(t,i)end
local cB,j,a1=a.Check.roll(o,(i.id or'?')..(t.try or t.luck or 0))local ae=cB>=0
local an=ae and t[1]or t[2]if cB~=1 then
local km={}for f,y in pairs(an or{})do km[f]=y end
an=km
if cB==2 then an.mood=(an.mood or 0)+6 elseif cB==0 then an.energy=(an.energy or 0)-10;an.mood=(an.mood or 0)-3
else an.health=(an.health or 0)-3 end
end
return cC(an,i,aM(ae and t[3]or t[4],i))..'\n'..a.Check.say(cB,j,a1)end
function jp.spec(t)if t.luck then return{s={6},d=50-t.luck,dom='money'}elseif t.try==0 then return{sk='job',d=-10,dom='work'}elseif t.also then return{s={t.try,t.also},d=-5,dom=t.try==1 and'phys'or t.try==5 and'social'or'mind'}
elseif t.try then return{s={t.try},d=-5,dom=t.try==1 and'phys'or t.try==5 and'social'or'mind'}end
end
local function qe(z)local o,j=z:byte(1),tonumber(z:match('%d+'))if o==118 and j then
local y=A6:get(j)if not y then return end
local e=z:sub(-1)=='b'return{t=y[1],x=y[e and 4 or 2],o=y[e and 5 or 3]}
elseif o==114 and j then
local t=AL:get(j)return t and{t={'0q9','0q9'},x=t[1],o={t[2],t[3]}}end
return iL:get(z)end
local function fa(v,D,i)local an=D[2]vA=i.w or false
local d8=an and D8(an,i)or''local cj=D[3]and aM(D[3],i)or''local at=cj..(cj~=''and d8~=''and'\n'or'')..d8
if at==''then at=d(-3338)end
if a.Body and a.Body.busy then return at end
local b,aR=v.t,D[1]if i.n or i.name or a.T(aR):find('[{<$]')then a.news({'{1}.','{1}.'},W().town,{b[1],b[2]})else a.news({'{1}: {2}.','{1}: {2}.'},W().town,{b[1],b[2]},{aR[1],aR[2]})end
return at
end
local function bO()local p=a.st.scenes;local t=p and p[1];return t and t.a end
local function xY(mr)return setmetatable({t=function(i)local v=qe(mr or i.id);return v and a.T(v.t)or''end,x=function(i)local v=qe(mr or i.id)if not v then return''end
local m=aM(v.x,i)local A=v.more
if A then m=m..'\n'..aM(A[(a.year()+#(mr or i.id))%#A+1],i)end
return m
end,who=function(i)return bx(i)end,},{__index=function(C,f)if f~='o'then return end
local i=bO()local z=mr or i and i.id
local v=z and qe(z)if not v then return end
local F={}for k,D in ipairs(v.o)do
local bT=D.need or(D[2]and not D[2].try and not D[2].luck and(D[2].cash or 0)<0 and-D[2].cash)local o=D[2]and jp.spec(D[2])F[k]={mark=D.mark,function(h)local O=aM(D[1],h);return o and O..' · '..a.Check.word((a.Check.odds(o)))or O end,function(h)return fa(v,D,mr and{id=mr}or h)end,can=bT and function()return dn(bT)end or nil}
end
return F
end})end
am.def('day',xY())for z in('house_mice house_wall house_leak house_guests house_orchard'):gmatch('%S+')do
am.def(z,xY(z))end
local rr,u3,q8,uP,va={'d_press','d_plan'},{'d_change','d_queue'},{'d_salt'},{'d_night','d_hen'},{'d_dunce','d_mother'}
local vb={farm={'d_cow','d_hail'},workshop={'d_press','d_plan','d_wire'},factory=rr,plant=rr,sawmill=rr,mine={'d_press','q_find'},market=u3,shop=u3,store={'d_change','d_queue','d_penny'},tavern=q8,cafe=q8,restaurant=q8,bank={'d_penny'},hospital=uP,clinic=uP,
school=va,college=va,university={'d_dunce'},court={'d_case','q_defend'},paper={'d_rumor'},townhall={'q_stamp'},depot={'d_rider','d_road'},park={'d_sweep'},port={'q_guard'},station={'q_guard'},theatre={'q_string'},club={'q_string'},}local j8={d_night=3,d_hen=3,d_dunce=3,d_mother=3,d_penny=2,d_wire=2,d_rumor=2,q_string=2}
local l_={d_press=3,d_plan=3,d_change=2,d_queue=2,q_find=1,q_guard=1,d_cow=2,d_hail=2}local fc={'d_strike','d_invent'}local u7={'d_cat','d_wallet','d_lot','d_photo','d_noise','d_old','d_class','q_circus','q_petard','q_twin','q_flat','q_bees',
'q_piano','q_chess','q_ring','q_vote','q_ladder','q_film','q_swap','q_frost','q_heat','q_goat','q_ghost','q_match','q_debtor','q_lamp','q_lost','s_blind','s_lame','s_deaf','s_rich','s_ball','s_bread','s_shoes','s_papers','s_record','s_trusted','s_fence','s_seat',
's_vet','s_scar','s_famous','s_notor','s_letters','s_lecture','s_woman','s_young','s_kids','s_spouse','s_owed','s_night'}local uQ={{1,1,'hd_newyear'},{3,1,'hd_thaw'},{5,1,'hd_labour'},{6,24,'hd_fires'},{9,28,'hd_fair'},{11,8,'hd_memory'}}
jp.TRADE,jp.STREET,jp.WORK,jp.HOLIDAYS=vb,u7,fc,uQ
local oN=10
jp.page=qe
local function r0(q)q=q or a.st
local v=q.days
if not v then
local Y=q.day
v={n=Y+12,v=Y+20,h=Y+30,r=Y+3,last=Y-9,u=0}q.days=v
end
q.seen=q.seen or{}
return v
end
a.on('load',function(q)local c=q.hero
if c and c.houseGap then
local v=r0(q)if c.houseGap>=v.h then v.h,v.hl=c.houseGap,c.houseLast end
c.houseGap,c.houseLast=nil,nil
end
local v=q.days
if v and v.hl then v.hl=v.hl:gsub('^h_','house_')end
for C,t in ipairs(q.scenes or{})do
if t.id=='day'and t.a and t.a.id and t.a.id:sub(1,2)=='h_'then
t.id,t.a='house_'..t.a.id:sub(3),{}end
end
end)local function gv(z,eU,bE)local ac=a.st.seen[z]if ac and a.st.day-ac<=eU then return false end
if bE and(bE<(j8[z]or 1)or bE>(l_[z]or 4))then return false end
if z=='q_frost'or z=='s_night'then return a.winter()end
if z=='q_heat'then local A=a.month();return A>=6 and A<=8 end
return z~='q_film'or a.year()>=1910
end
local function oA(dy)local c,q=W(),a.st
local R,K=c.job,0
if R then
local f=w.at(q.towns[R.town],R.plot)
local O=f and vb[f.id]if O then
for C,z in ipairs(O)do
if gv(z,400,R.tier)then K=K+500;if dy and K>=dy then return z,true end end
end
end
if q.day-R.since>=56 then
for C,z in ipairs(fc)do if gv(z,900)then K=K+100;if dy and K>=dy then return z,true end end end
end
end
for C,z in ipairs(u7)do if gv(z,900)then K=K+a.Self.weight(a.Self.AFF:get(z));if dy and K>=dy then return z end end end
return not dy and K or nil
end
local function aK(z,i,v)i.id=z
if not am.push('day',i)then return false end
a.st.seen[z]=a.st.day
v.last=a.st.day
return true
end
local function mK(v)local c,q=W(),a.st
local j=#c.pp
if j==0 then return end
local ez
for k=1,j do
local g=c.pp[(q.day+k)%j+1]if g.town==c.town and not g.kin then
local z
local m=g.vs or 0
if g.vq then
if q.day-g.vq>=21 then z='v_peace'end
elseif m==0 and g.rel>=30 then
if not g.vi then
local f=a.hash(q.seed,g.n or 1,g.s or 1,707)%oN
for B=0,oN-1 do if v.u>>(f+B)%oN&1==0 then f=(f+B)%oN;break end end
g.vi=f+1
end
z='v'..g.vi..'a'elseif m==1 and g.rel>=60 then z='v'..g.vi..'b'elseif m>=1 and g.rel>=45 then
ez=ez or a.rnd(60)if ez==1 then z,ez='v_quarrel',2 end
end
if z and aK(z,{f=g.f,n=g.n,s=g.s,name=g.name},v)then
if z=='v_peace'then g.vq=nil
elseif z~='v_quarrel'then g.vs=m+1;v.u=v.u|1<<g.vi-1 end
v.v=q.day+(q.detail==1 and 56 or q.detail==3 and 14 or 28)+a.rnd(14)
return true
end
end
end
end
local function Br(v)local c,q=W(),a.st
local ab,Q=c.home,{}if ab and ab.town==c.town and(ab.own or ab.kin)then
local b=q.towns[ab.town]local f,g=w.at(b,ab.plot)if f and f.cap>0 and w.isOpen(b,ab.plot)then
Q[1],Q[2]='house_mice','house_wall'if w.condOf(g)<=7 then Q[#Q+1]='house_leak';Q[#Q+1]='house_leak'end
local nO=f.garden
if ab.own and a.House then
nO=a.House.has('garden')if w.numOf(g)>0 and a.House.has('rent')then Q[#Q+1]='house_lodger'end
end
local A=a.month()if nO and(A==8 or A==9)then Q[#Q+1]='house_orchard';Q[#Q+1]='house_orchard'end
end
end
if c.cash>=600*P then Q[#Q+1]='house_guests'end
if#Q==0 or a.rnd(3)>1 then return end
local z=a.Self.choose(Q)if z and z~=v.hl and am.push(z,{})then
v.hl,v.last=z,q.day
v.h=q.day+35+a.rnd(30)return true
end
end
a.on('night',function()local q=a.st
local c=q and q.hero
if not c or c.dead or c.health<=0 then return end
local v=r0()local Y=q.day
local A,B7=a.month(),Y%28+1
for CU,t in ipairs(uQ)do
if t[1]==A and t[2]==B7 then
local Ei=q.detail==1 and 6 or q.detail==3 and 1 or 2
if not(c.jail or c.army)and am.waiting()==0 and(a.year()+CU)%Ei==0 then aK(t[3],{},v)end
return
end
end
if c.ill and c.ill.sev==2 or c.health<20 or c.jail or c.army or am.waiting()>0 or Y-v.last<3 then return end
if Y-c.day0<12 then return end
if Y%7==0 then
if Y>=v.v and mK(v)then return end
if Y>=v.h and Br(v)then return end
end
if Y<v.n or c.inc and Y-(c.inc.day or-10)<3 then return end
local K=oA()if K>0 then
local z,fK=oA(a.rnd(K))if z then aK(z,{w=fK or nil},v)end
end
v.n=Y+(q.detail==1 and 46 or q.detail==3 and 10 or 32)+a.rnd(14)end)local dc=a.A and a.A.by.go
if dc then
local ay=dc.run
dc.run=function(c,b,k,h)local at=ay(c,b,k,h)local bM=h and h.mode and h.mode.id
if(bM=='foot'or bM=='cart')and not c.dead and not(c.jail or c.army)and am.waiting()==0 then
local v=r0()local Y=a.st.day
if Y>=v.r and Y-v.last>=2 and Y-c.day0>=12 then
local z=bM=='foot'and a.rnd(4)or 4+a.rnd(3)if z==v.rl then z=bM=='foot'and z%4+1 or 5+(z-4)%3 end
if aK('r'..z,{},v)then v.rl=z end
v.r=Y+5+a.rnd(9)end
end
return at
end
end
end
do
local a=Sim
local d,af,w,E,T,s,_,am=a.L,a.K,a.Town,a.Hero,a.A,a.U,a.People,a.Scene
local ar=s.screens
local V,L,N=a.clamp,math.min,math.max
local P=a.Story and a.Story.RATE or 40
local cl=a.Story and a.Story.sums or function(m)return m end
local fm={}a.Family=fm
local function G(y)return d(y[1],y[2])end
local function W()return a.st.hero end
local function ag()local q=a.st
local x=q.fam
if not x then x={kids={},gap=q.day+20,gen=1};q.fam=x end
return x
end
local function fD()for C,g in ipairs(W().pp)do if g.mate then return g end end end
local function jN(j)for C,g in ipairs(W().pp)do if g.kin==j then return g end end end
local function e7(f)return(a.st.day-f.b)//336 end
fm.kidAge=e7
local function is()local c=W();return c.home and c.home.town==c.town end
local function qO(p)local c=W();return p and p.mate>=2 and c.home and c.home.town==p.town or false end
local function ds(g)return _.name(g):match('^%S+')end
local fI={s=1}local function iw(f)fI.f,fI.n=f.f,f.n;return ds(fI)end
local function xb(f)fI.f,fI.n=f.f,f.n;return(_.pairs(fI))end
local function m0(j)return(j>0 and'+'or'')..j end
local function un(b,l)local Q={}for k=1,#b.plots do if w.isOpen(b,k)and w.at(b,k).jobs>0 then Q[#Q+1]=k end end
return#Q>0 and Q[l%#Q+1]or 0
end
local function tk(b,ff)local a_=a.Towns
if not(a_ and a_.ntax)then return ff end
return ff-ff*a_.tax(b)//100-(a_.stateAcc(b)and ff*a_.ntax(b)//100 or 0)
end
local function wp(b,bj,ff)if ff<=0 or not w.isOpen(b,bj)then return 0 end
local bg=w.at(b,bj).pub and'gov'or'biz'if b[bg]<ff then return 0 end
a.pay({b.id,bg},'hero',ff,'family')local a_=a.Towns
if a_ and a_.ntax then
a.pay('hero',{b.id,'gov'},ff*a_.tax(b)//100,'tax')
local ft=a_.stateAcc(b)if ft then a.pay('hero',ft,ff*a_.ntax(b)//100,'state')end
end
return tk(b,ff)end
local function sX(c,f)local i=e7(f)if f.away or i<16 or f.sch or(f.edu or 1)>=3 and i<=21 then f.work=nil;return 0 end
local b=a.st.towns[c.home and c.home.town or c.town]
if not(f.work and f.wt==b.id and w.isOpen(b,f.work))then f.work,f.wt=un(b,f.b+a.st.day//336),b.id end
if f.work==0 then f.work=nil;return 0 end
return w.wage(b,af.tier[(f.lv or 0)>=50 and 2 or 1].pay)end
local function dn(j)if W().cash<j then return a.F(d(-256),a.money(j))end end
local function gj(j,aL,eV)local aj=dn(j)if aj then a.note(aj);return false end
a.pay('hero',{aL or W().town,eV and'gov'or'biz'},j,'family')return true
end
local function kv(j)local b=E.town()a.pay(b.folk>=j and{b.id,'folk'}or'world','hero',j,'family')
end
local function qG(aF)local q=a.st
if q.min+aF>a.DAY then return d(-466)end
end
local function s6(g)if not g.look then g.look=a.Face.random(g.f and 2 or 1,(g.n or 1)*977+(g.s or 1)*131+(g.f and 7 or 0))end
return g.look
end
local function nZ(f)if not f.look then
local c,k0=W(),a.Face
local cc=f.n*131+f.b%9973+(f.f and 7 or 0)local o=k0.parse(k0.random(f.f and 2 or 1,cc))if not f.ad then
local i=k0.parse(c.look or k0.random(c.sex,5+(c.n or 1)))local p=fD()local e=p and k0.parse(s6(p))or k0.parse(k0.random(f.f and 2 or 1,cc+5))
for C,B in ipairs{1,3,4,5,6,7,11}do o[B]=a.hash(cc,60+B)%2==0 and i[B]or e[B]end
end
o[8],o[10]=1,1
f.look=table.concat(o,'.')end
return f.look
end
local function s9(g)local F={}for B=1,6 do F[B]=2+a.hash(g.n or 1,g.s or 1,B,5)%5 end
return F
end
local uC={{'0qB','0qB'},{'0qC','0qC'},{'0qD','0qD'},
{'0qE','0qE'},{'0qF','0qF'},{'0qG','0qG'}}local function cM(f)if not f.st then
local i=W().stats or{}
local p=not f.ad and fD()local e=p and s9(p)local cc=f.n*31+f.b%997
f.st={}for B=1,6 do
local b2=f.ad and 2+a.hash(cc,B,4)%5 or i[B]or 4
local jd=e and e[B]or 2+a.hash(cc,B,3)%5
f.st[B]=V((b2+jd+1)//2+a.hash(cc,B,7)%3-1,1,7)end
f.ch=a.hash(cc,11)%6+1
end
f.up=f.up or{0,0,0,0,0,0}return f
end
local function gz(f,B)cM(f);if f.st[B]<7 and f.up[B]<2 then f.st[B],f.up[B]=f.st[B]+1,f.up[B]+1;return true end end
fm.kidName,fm.age,fm.lift,fm.mate=iw,e7,gz,fD
local function ga(i)local x=a.st.fam;return x and x.kids[i.k or 0]end
local function ci(i,j)local f=ga(i);if f then f.bond=V(f.bond+j,0,100)end end
local function fY(B,aH)return a.rnd(100)<=aH+30+E.q(B)*8 end
local ju={['Пётр']='Петра',['Отец']='Отца'}local function nw(j,dr)if not a.ru or ju[j]then return ju[j]or j,ju[j]or j end
local m=j:match('^(.*)а$')if m then
local sL=not(m:match('г$')or m:match('к$')or m:match('х$')or m:match('ж$')or m:match('ш$')or m:match('ч$')or m:match('щ$'))return m..(sL and'ы'or'и'),m..'у'end
m=j:match('^(.*)ья$')if m then return m..'ьи',m..'ью'end
m=j:match('^(.*)я$')
if m then return m..'и',m..'ю'end
if dr then return j,j end
m=j:match('^(.*)й$')or j:match('^(.*)ь$')if m then return m..'я',m..'я'end
return j..'а',j..'а'end
local function ix(i)if i.who then return ds(i.who)end
if i.k then local f=ga(i);return f and iw(f)or''end
if i.nm then fI.f,fI.n=i.f,i.nm;return ds(fI)end
if i.kin then return i.kin==1 and d(-3345)or d(-2522)end
if i.p then local p=fD();return p and ds(p)or''end
return''end
local function ob(h)return(tostring(h or''):gsub('%%','%%%%'))end
local function aM(y,i)local m=type(y)=='table'and cl(G(y))or y
local j=ix(i)local dB,bg=nw(j,i.f)local b=a.st.towns[i.c or W().town]m=m:gsub('{n}',ob(j)):gsub('{g}',ob(dB)):gsub('{v}',ob(bg)):gsub('{c}',b and ob(w.name(b))or'?'):gsub('{m}',ob(i.v and a.money(i.v)or i.m))
if a.ru and i.kin then
for C,f in ipairs{'Отец','Мама','Отца','Маму','Мамы'}do m=m:gsub('([%a\128-\255,] )'..f..'%f[^%w\128-\255]',function(e)return e..a.lower(f)end)end
end
m=m:gsub('{([^{}|]*)|([^{}|]*)}',i.f and'%2'or'%1')return(m:gsub('<([^<>|]*)|([^<>|]*)>',W().sex==2 and'%2'or'%1'))
end
local function dJ(an,i,eY)local c=W()if an.cash and an.cash<0 and not gj(-an.cash*P,i.c)then return false end
if an.cash and an.cash>0 then kv(an.cash*P)end
a.Self.apply(an,{as={cash='_',craft='_'}})if an.love then
local p=fD()if p then p.love=V(p.love+an.love,0,100);eY[#eY+1]=d(-3346)..m0(an.love)..'.'end
end
local f=ga(i)if f then
if an.bond then f.bond=V(f.bond+an.bond,0,100);eY[#eY+1]=iw(f)..d(-3347)..m0(an.bond)..'.'end
if an.kidedu then f.edu=N(f.edu or 1,an.kidedu)end
if an.away then f.away,f.sch,f.tut=true,nil,nil end
end
if an.craft and c.skill<60 then c.skill=L(60,c.skill+an.craft[2])end
return true
end
local function kp(cm,i)local o=cm.cost;if type(o)=='function'then o=o(i)end;return o end
local function ba(z,b,h,D6,v)v=v or{}local D={}for k,cm in ipairs(D6)do
local hJ,cj,ip=cm[2],cm[3],cm[4]
if type(cj)=='table'and cj[1]==nil then ip,cj=cj,nil end
if type(hJ)=='table'and hJ[1]~=nil then cj,hJ=hJ,nil end
D[k]={function(i)local m=type(cm[1])=='function'and cm[1](i)or aM(cm[1],i)local o=cm.shown and kp(cm,i)return o and m..' · '..a.money(o)or m
end,function(i)local c,eY=W(),{}local o=kp(cm,i)if o and not gj(o,i.c,cm.gov)then return false end
local F
if type(hJ)=='function'then
F=hJ(c,i,eY)if F==false then return false end
elseif hJ and not dJ(hJ,i,eY)then return false end
if ip then dJ(ip,i,eY)end
F=F or cj
local m=F and aM(F,i)or''if#eY>0 then m=m..' '..table.concat(eY,' ')end
if not v.quiet and not G(b):find('{',1,true)then a.news({'{1}.','{1}.'},0,b)end
return m
end,can=function(i)local o=kp(cm,i)or type(hJ)=='table'and hJ.cash and hJ.cash<0 and-hJ.cash*P
return cm.can and cm.can(i)or o and dn(o)or nil
end}end
am.def('f_'..z,{t=function(i)return aM(b,i)end,x=function(i)return aM(h,i)end,o=D,who=v.who})end
local function FV(z,i)for C,t in ipairs(a.st.scenes or{})do if t.id==z and(not i or t.a.k==i.k and t.a.kin==i.kin)then return true end end
end
local function aK(z,i)z='f_'..z
if FV(z,i)then return false end
return am.push(z,i)end
local function c1()return am.waiting()==0 end
local function uk()return fD()end
local function F7(i)local f,c=ga(i),W()return f and{look=nZ(f),age=e7(f),f=f.f,n=f.n,s=c.s or c.fam or 1}
end
local function F8(i)return jN(i.kin)end
local function hR(bz)local q,x,p=a.st,ag(),fD()if not p then return end
a.news(bz,0,_.pairs(p))p.mate,p.love,p.seen,p.eve,p.gift,p.asked=nil,nil,nil,nil,nil,nil
p.ex=true
p.rel=L(p.rel,25)x.m,x.want=nil,nil
if p.f then x.due=nil end
local ck=q.scenes
if ck then for k=#ck,2,-1 do if ck[k].a.p then table.remove(ck,k)end end end
end
local function v8(g)return 40+g.rel//2+E.q(5)*6-((W().traits or{}).scar and 8 or 0)end
function fm.canCourt(g)local be=E.age()return not fD()and not(g.kin or g.sibling or g.wed)and g.rel>=45 and be>=18 and g.age>=17 and math.abs(g.age-be)<=20
end
local function BY(g)local q,c=a.st,W()if not fm.canCourt(g)or not gj(4*P)then return end
q.min=q.min+120
g.last=q.day
if a.rnd(100)>v8(g)then
g.rel=V(g.rel-4,0,100)E.fx({mood=-6})a.note(aM({'0qK','0qK'},{who=g,f=g.f}))
return
end
g.mate,g.love,g.seen=1,35,q.day
if g.rel<50 then g.rel=50 end
s6(g)ag().m=true
a.news({'0qL','0qL'},0,_.pairs(g))aK('love_first',{p=1,f=g.f})a.save()end
s.personMore[#s.personMore+1]=function(e,g)
if g.mate then e[#e+1]={'b',d(-972),s.link('family')};return end
if not fm.canCourt(g)then return end
local c=W()local aj=g.town~=c.town and d(-728)or g.last==a.st.day and d(-730)
or qG(120)or dn(4*P)local aX=v8(g)e[#e+1]={'s',aX>=85 and d(-3350)or aX>=65 and d(-3351)
or d(-3352)}e[#e+1]={'b',d(-3353),function()BY(g)end,a.span(120)..' · '..a.money(4*P),aj or nil}
end
local function sA(dr,aZ)local x=ag()for k=0,11 do
local j,fb=(aZ+k-1)%12+1,false
for C,f in ipairs(x.kids)do fb=fb or(f.n==j and(f.f and true or false)==(dr and true or false))end
if not fb then return j end
end
return(aZ-1)%12+1
end
local oX
function fm.kid(dr,dg,j)return oX(dr,dg,j)end
oX=function(dr,dg,j,Bi)local q,x=a.st,ag()local f={n=j,f=dr and true or false,b=q.day-dg*336,bond=dg>0 and 35 or 60,done=dg,edu=1,ad=Bi or nil}x.kids[#x.kids+1]=f
x.due,x.want=nil,nil
nZ(f);cM(f)a.news({'0qQ','0qQ'},0,xb(f))
return f
end
local function gt(i,em)local g=jN(i.kin)if g then g.sick=a.rnd(100)>em or nil end
end
local function xL()if not w.has(E.town(),'medicine')then return d(-461)end
end
local k2={who=uk}
ba('love_first',{'0qR','0qR'},{'0qS','0qS'},{
{{'0qT','0qT'},{love=8,mood=14,stress=-10},{'0qU','0qU'}},{{'0qV','0qV'},{love=12,stress=-6},{'0qW','0qW'}},
{{'0qX','0qX'},{love=10,mood=16},{'0qY','0qY'}}},k2)local function zS(Cr)return function(c,i,eY)local p=fD()
if not p then return end
p.mate=3
a.Archive.keep(3,p)a.news({'0qZ','0qZ'},0,_.pairs(p))if Cr then
for C,o in ipairs(c.pp)do if o.town==c.town and o~=p then o.rel=V(o.rel+6,0,100)end end
dJ({mood=25,stress=-20,fame=10,love=18},i,eY)
else dJ({mood=18,stress=-12,love=14},i,eY)end
end
end
ba('wedding',{'0qa','0qa'},{'0qb','0qb'},{
{{'0qc','0qc'},zS(true),{'0qd','0qd'},cost=40*P},
{{'0qe','0qe'},zS(false),{'0qf','0qf'},cost=5*P,gov=true},
{{'0qg','0qg'},{love=-8},{'0qh','0qh'}}},{who=uk,quiet=true})ba('quarrel_money',{'0qi','0qi'},{'0qj','0qj'},{
{{'0qk','0qk'},{love=7,stress=4,craft={11,1}},{'0ql','0ql'}},{{'0qm','0qm'},{cash=-10,love=10},{'0qn','0qn'}},
{{'0qo','0qo'},{love=-14,stress=-4,mood=-8},{'0qp','0qp'}}},k2)ba('quarrel_time',{'0qq','0qq'},{'0qr','0qr'},{
{{'0qs','0qs'},{love=14,stress=-10,energy=10},{'0qt','0qt'}},{{'0qu','0qu'},{love=2,stress=3},{'0qv','0qv'}},
{{'0qw','0qw'},{love=-12,mood=-5},{'0qx','0qx'}}},k2)ba('partner_ill',{'0qy','0qy'},{'0qz','0qz'},{
{{'0q+','0q+'},{love=12},{'0q-','0q-'},cost=9*P,gov=true},{{'0r0','0r0'},{energy=-28,stress=8,love=15,craft={12,1}},{'0r1','0r1'}},
{{'0r2','0r2'},{love=-15,mood=-6},{'0r3','0r3'}}},k2)ba('partner_offer',{'0r4','0r4'},{'0r5','0r5'},{
{{'0r6','0r6'},function(c,i,eY)a.pay('world','hero',26*P,'family');dJ({love=4,stress=8},i,eY)end,{'0r7','0r7'}},
{{'0r8','0r8'},{love=8,mood=6},{'0r9','0r9'}},{{'0rA','0rA'},function(c,i,eY)a.pay('world','hero',14*P,'family');dJ({love=-7},i,eY)end,{'0rB','0rB'}}},k2)
ba('partner_day',{'0rC','0rC'},{'0rD','0rD'},{
{{'0rE','0rE'},{cash=-7,love=14,mood=10},{'0rF','0rF'}},{{'0rG','0rG'},{love=5,mood=4},{'0rH','0rH'}},
{{'0rI','0rI'},{love=-6,mood=3},{'0rJ','0rJ'}}},k2)ba('leaving',{'0rK','0rK'},{'0rL','0rL'},{
{{'0rM','0rM'},function(c,i)local p=fD()if p and a.rnd(100)<=60+E.q(5)*8 then p.love=32;p.seen=a.st.day;return{'0rN','0rN'}end
local m=aM({'0rO','0rO'},i)hR({'0rP','0rP'});E.fx({mood=-34})
return m
end},{{'0rQ','0rQ'},function(c,i)hR({'0rR','0rR'});E.fx({mood=-15})return{'0rS','0rS'}
end}},{who=uk,quiet=true})ba('expecting',{'0rT','0rT'},{'0rU','0rU'},{
{{'0rV','0rV'},{love=14,mood=22,stress=-8},{'0rW','0rW'}},{{'0rX','0rX'},{love=10,energy=-12,craft={4,4}},{'0rY','0rY'}},
{{'0rZ','0rZ'},{love=12,stress=-6},{'0ra','0ra'}}},k2)local function vL(v)return{function(i)fI.f,fI.n=i.f,sA(i.f,i.i+v);return ds(fI)end,function(c,i)
local f=oX(i.f,0,sA(i.f,i.i+v))E.fx({mood=25})local p=fD()if p then p.love=V(p.love+10,0,100)end
return d(-3429)..iw(f)..d(-3430)
end}end
ba('born',{'0rd','0rd'},{'0re','0re'},
{vL(0),vL(3)},{quiet=true})ba('adopt',{'0rf','0rf'},{'0rg','0rg'},{
{{'0rh','0rh'},function(c,i)local m=aM({'0ri','0ri'},i)
oX(i.f,i.m,i.nm,true);E.fx({mood=18})return m
end,cost=25*P,gov=true},{{'0rj','0rj'},{stress=5},{'0rk','0rk'}}},{quiet=true})
local f2={who=F7}ba('k1',{'0rl','0rl'},{'0rm','0rm'},{{{'0rn','0rn'},{bond=8,mood=12},{'0ro','0ro'}},
{{'0rp','0rp'},{bond=5,mood=12},{'0rq','0rq'}}},f2)ba('k3',{'0rr','0rr'},{'0rs','0rs'},{
{{'0rt','0rt'},{bond=8,energy=-14},{'0ru','0ru'},cost=10*P,gov=true},{{'0rv','0rv'},{bond=8,stress=6},{'0rw','0rw'},cost=25,shown=true,can=xL},
{{'0rx','0rx'},{energy=-30,stress=14,bond=10},{'0ry','0ry'}}},f2)
ba('k5',{'0rz','0rz'},{'0r+','0r+'},{
{{'0r-','0r-'},{bond=10,energy=-8,kidedu=1},{'0s0','0s0'}},{{'0s1','0s1'},{bond=9,mood=8},{'0s2','0s2'}},
{{'0s3','0s3'},{bond=-5},{'0s4','0s4'}}},f2)ba('k7',{'00m','00m'},{'0s5','0s5'},{
{{'0s6','0s6'},{cash=-8,bond=6,kidedu=2},{'0s7','0s7'}},
{{'0s8','0s8'},{energy=-16,bond=12,kidedu=2},{'0s9','0s9'}},{{'0sA','0sA'},{bond=-4,cash=4},{'0sB','0sB'}}},f2)
ba('k9',{'0sC','0sC'},{'0sD','0sD'},{
{{'0sE','0sE'},{bond=14,mood=10,cash=-3},{'0sF','0sF'}},{{'0sG','0sG'},{bond=2,energy=-5},{'0sH','0sH'}},
{{'0sI','0sI'},{bond=-14,stress=3},{'0sJ','0sJ'}}},f2)ba('k11',{'0sK','0sK'},{'0sL','0sL'},{
{{'0sM','0sM'},{bond=12,energy=-14,fame=1},{'0sN','0sN'}},{{'0sO','0sO'},{cash=-4,bond=6},{'0sP','0sP'}},
{{'0sQ','0sQ'},{bond=-10,stress=4},{'0sR','0sR'}}},f2)ba('k13',{'0sS','0sS'},{'0sT','0sT'},{
{{'0sU','0sU'},{bond=10,mood=8},{'0sV','0sV'}},{{'0sW','0sW'},{bond=4},{'0sX','0sX'}},
{{'0sY','0sY'},{bond=-12,craft={4,1}},{'0sZ','0sZ'}}},f2)ba('k15',{'0sa','0sa'},{'0sb','0sb'},{
{{'0sc','0sc'},{cash=-45,bond=10,kidedu=3},{'0sd','0sd'}},{{'0se','0se'},function(c,i,eY)
local f=ga(i)if f then f.lv=N(f.lv or 0,12,c.skill//2)end
dJ({bond=12,energy=-8},i,eY)end,{'0sf','0sf'}},{{'0sg','0sg'},{bond=8},{'0sh','0sh'}}},f2)
local function zq(j,an)return function(c,i,eY)local f=ga(i)a.pay('hero','world',j,'family')if f then f.cash=(f.cash or 0)+j end
dJ(an,i,eY)end
end
ba('k18',{'0si','0si'},{'0sj','0sj'},{
{{'0sk','0sk'},zq(30*P,{bond=14,away=1,mood=-4}),{'0sl','0sl'},can=function()return dn(30*P)end},
{{'0sm','0sm'},{bond=8,away=1,mood=-6},{'0sn','0sn'}},{{'0so','0so'},{bond=-2,mood=4},{'0sp','0sp'}}},f2)
ba('k_letter',{'0sq','0sq'},{'0sr','0sr'},{
{{'0ss','0ss'},{bond=8,stress=-8},{'0st','0st'}},{{'0su','0su'},zq(10*P,{bond=7}),{'0sv','0sv'},can=function()return dn(10*P)end},
{{'0sw','0sw'},{bond=10,mood=14,energy=-5},{'0sx','0sx'}}},f2)local function wH(j)return function(c,i,eY)
local f=ga(i)local aP=f and L(f.cash or 0,j)or 0
if aP>0 then f.cash=f.cash-aP end
a.pay('world','hero',j,'family')end
end
ba('k_help',{'0sy','0sy'},{'0sz','0sz'},{
{{'0s+','0s+'},wH(24*P),{'0s-','0s-'},{bond=4,mood=8}},{{'0t0','0t0'},wH(4*P),{'0t1','0t1'},{bond=9,mood=10}}},f2)
local rj={who=F8}ba('kin_ill',{'0t2','0t2'},{'0t3','0t3'},{
{{'0t4','0t4'},function(c,i)gt(i,92);E.fx({mood=4})end,{'0t5','0t5'},cost=20*P,gov=true},
{{'0t6','0t6'},function(c,i)gt(i,80)end,{'0t7','0t7'},cost=25,shown=true,can=xL},{{'0t8','0t8'},function(c,i)gt(i,55);E.fx({mood=-5})end,{'0t9','0t9'}}},rj)
ba('kin_parcel',{'0tA','0tA'},{'0tB','0tB'},{
{{'0tC','0tC'},{rations=2,mood=14,stress=-8},{'0tD','0tD'}},{{'0tE','0tE'},{rations=2,cash=-8,mood=16,stress=-10},{'0tF','0tF'}}},rj)
ba('kin_help',{'0tG','0tG'},{'0tH','0tH'},{
{{'0tI','0tI'},{cash=-12,mood=10},{'0tJ','0tJ'}},{{'0tK','0tK'},{energy=-5,stress=3},{'0tL','0tL'}}},rj)
ba('kin_dead',{'0tM','0tM'},{'0tN','0tN'},{
{{'0tO','0tO'},{cash=-10,stress=6,mood=-14,energy=-10},{'0tP','0tP'}},
{{'0tQ','0tQ'},{mood=-16,stress=4},{'0tR','0tR'}}},{quiet=true})ba('kin_house',{'0tS','0tS'},{'0tT','0tT'},{
{{'0tU','0tU'},{},{'0tV','0tV'}},{{'0tW','0tW'},function(c,i)local ab=c.home
if not(ab and ab.own and ab.town==i.c)then return d(-3553)end
local m=T.by.sell_home.run(c,a.st.towns[ab.town])E.fx({mood=-8})return m..' '..d(-3554)
end}},{quiet=true})local iM={priv=14*P,board=24*P,tut=8*P}local function cN(i)return i.v end
ba('kn_snob',{'0tZ','0tZ'},{'0ta','0ta'},{
{{'0tb','0tb'},function(c,i)if fY(5,30)then ci(i,10);gz(ga(i),2);return{'0tc','0tc'}end
ci(i,-8);return{'0td','0td'}end},{{'0te','0te'},function(c,i)ci(i,3);gz(ga(i),5);return{'0tf','0tf'}end,cost=cN},
{{'0tg','0tg'},function(c,i)ci(i,-6);return{'0th','0th'}end,{mood=-6}}},f2)
ba('kn_night',{'0ti','0ti'},{'0tj','0tj'},{
{{'0tk','0tk'},function(c,i)local f=ga(i);f.sch=nil;ci(i,18);return{'0tl','0tl'}end,{mood=12}},
{{'0tm','0tm'},function(c,i)ci(i,-5);gz(ga(i),2);return{'0tn','0tn'}end,{stress=6}}},f2)
ba('kn_gift',{'0to','0to'},{'0tp','0tp'},{
{{'0tq','0tq'},function(c,i)local f=cM(ga(i));local B=1
for k=2,6 do if f.st[k]>f.st[B]then B=k end end
gz(f,B);gz(f,B)return{'0tr','0tr'}
end,cost=cN},{{'0ts','0ts'},function(c,i)local f=cM(ga(i));local B=1
for k=2,6 do if f.st[k]>f.st[B]then B=k end end
gz(f,B);ci(i,6)return{'0tt','0tt'}
end,{energy=-16}},{{'0tu','0tu'},function(c,i)ci(i,3);return{'0tv','0tv'}end}},f2)ba('kn_fight',{'0tw','0tw'},{'0tx','0tx'},{
{{'0ty','0ty'},function(c,i)ci(i,12);gz(ga(i),1);return{'0tz','0tz'}end,{mood=10}},
{{'0t+','0t+'},function(c,i)ci(i,-6);gz(ga(i),5);return{'0t-','0t-'}end,{fame=3}}},f2)
ba('kn_talk',{'0u0','0u0'},{'0u1','0u1'},{
{{'0u2','0u2'},function(c,i)gz(ga(i),4);ci(i,4);return{'0u3','0u3'}end},
{{'0u4','0u4'},function(c,i)ci(i,8);return{'0u5','0u5'}end,{mood=8}}},f2)ba('kn_widow',{'0u6','0u6'},{'0u7','0u7'},{
{{'0u8','0u8'},{'0u9','0u9'},{stress=-10,energy=10}},{{'0uA','0uA'},{'0uB','0uB'},{mood=6}}},{quiet=true})
ba('kn_far',{'0uC','0uC'},{'0uD','0uD'},{
{{'0uE','0uE'},{'0uF','0uF'},{mood=14}},{{'0uG','0uG'},{'0uH','0uH'},{mood=6}}},{quiet=true})
local function ph(c,x,p)local gL,e4,i1,vB=0,0,0,false
local m6=qO(p)if m6 then gL,i1=7,1 end
for C,f in ipairs(x.kids)do
if not f.away then
local i=e7(f)if f.sch~=3 then
i1=i1+1
if i<7 then gL,e4=gL+3,e4+20 elseif i<16 then gL,e4=gL+5,e4+30 else gL,e4=gL+3,e4+10 end
end
if i<3 then vB=true end
if i<=18 then e4=e4+(f.sch==2 and iM.priv or f.sch==3 and iM.board or 0)+(f.tut and iM.tut or 0)end
end
end
local ab=c.home
if ab and ab.rent and i1>0 then
local b=a.st.towns[ab.town]if w.isOpen(b,ab.plot)then e4=e4+w.rentAt(b,ab.plot)*L(i1,4)//5 end
end
local aA=0
if m6 and not vB and p.work>0 then
local b=a.st.towns[p.town]if w.isOpen(b,p.work)then aA=w.wage(b,af.tier[tonumber(w.at(b,p.work).tiers:sub(1,1))].pay)end
end
local mB=0
for C,f in ipairs(x.kids)do mB=mB+sX(c,f)end
return gL,e4,aA,mB
end
fm.costs=ph
local function CW(c,x,p)local gL,e4,aA=ph(c,x,p)if aA>0 then wp(a.st.towns[p.town],p.work,aA)end
for C,f in ipairs(x.kids)do if f.work then wp(a.st.towns[f.wt],f.work,sX(c,f))end end
if gL==0 and e4==0 then x.bad=nil;return end
local lf=L(gL,N(0,c.stock-2))c.stock=c.stock-lf
local bT=e4+(gL-lf)*10
local dE=L(bT,N(0,c.cash))a.pay('hero',{c.town,'biz'},dE,'family')if dE>=bT then x.bad=nil;return end
local fq=false
for C,f in ipairs(x.kids)do if not f.away then f.bond=N(0,f.bond-3);fq=true end end
if p then p.love=N(0,p.love-3)end
E.fx({mood=-6})x.bad=(x.bad or 0)+1
if fq then a.news({'0uI','0uI'},0)end
if x.bad>=3 then
local db=false
for C,f in ipairs(x.kids)do if f.sch or f.tut then f.sch,f.tut,db=nil,nil,true end end
if db then a.news({'0uJ','0uJ'},0)end
x.bad=nil
end
end
local iL={1,3,5,7,9,11,13,15,18}local fN={'quarrel_money','quarrel_time','partner_ill','partner_offer','partner_day'}
local function gm()local q,c=a.st,W()if not c or c.dead then return end
local x,p=ag(),fD()if x.m and not p then
x.m,x.want=nil,nil
if c.sex~=2 then x.due=nil end
local ck=q.scenes
if ck then for k=#ck,1,-1 do if ck[k].a.p then table.remove(ck,k)end end end
aK('kn_widow',{})
end
for j=1,2 do
local I,g='k'..j,jN(j)if g then x[I]=g.town
elseif x[I]then
aK('kin_dead',{kin=j,f=j==1,c=x[I]})x[I]=nil
if not x.k1 and not x.k2 and x.hk and c.home and c.home.own then aK('kin_house',{c=c.home.town})end
end
end
x.hk=c.home and c.home.kin and true or nil
if not p and#x.kids==0 and not x.k1 and not x.k2 then return end
CW(c,x,p)if p then
local i4,fO=q.day-(p.seen or 0),p.town~=c.town
if i4>21 or(fO and i4>10)then p.love=N(0,p.love-(fO and 3 or 2))elseif p.mate>=2 and p.love<90 then p.love=p.love+1 end
if p.rel<40 then p.rel=40 end
p.last=q.day
local m6=qO(p)if m6 then p.home=c.home.plot end
local i={p=1,f=p.f}if p.love<=12 and aK('leaving',i)then return end
if p.mate==2 and p.love>=75 and not p.asked and m6 and aK('wedding',i)then p.asked=q.day;return end
if p.asked and q.day-p.asked>120 then p.asked=nil end
if q.day%28==0 and x.want and not x.due and m6 and p.love>=50 and p.f~=(c.sex==2)and#x.kids<6
and(p.f and p.age or E.age())<45 and a.rnd(4)==1 then
x.due,x.want=q.day+250+a.rnd(25),nil
aK('expecting',i)end
end
if x.due and q.day>=x.due and(not p or qO(p))and aK('born',{f=a.rnd(2)==1,i=a.rnd(12)})then x.due=nil;return end
for k,f in ipairs(x.kids)do
local i=e7(f)for C,ac in ipairs(iL)do
if i>=ac and f.done<ac and not f.away then
if i>ac+1 then f.done=ac
elseif aK('k'..ac,{k=k,f=f.f})then f.done=ac;return
else break end
end
end
end
if not c1()then return end
if#x.kids>0 and q.day>=(x.kn or 0)and a.rnd(3)==1 then
local aE={}for k,f in ipairs(x.kids)do
local i=e7(f)if not f.away then
if f.sch==2 then aE[#aE+1]={'kn_snob',k,26*P}elseif f.sch==3 then aE[#aE+1]={'kn_night',k}end
if i>=8 and i<=16 then aE[#aE+1]={'kn_gift',k,20*P};aE[#aE+1]={'kn_fight',k};aE[#aE+1]={'kn_talk',k}end
end
end
local t=aE[1]and aE[a.rnd(#aE)]if t and t[1]~=x.lastKn and aK(t[1],{k=t[2],f=x.kids[t[2]].f,v=t[3]})then x.lastKn,x.kn=t[1],q.day+70+a.rnd(90);return end
end
if q.day<x.gap then return end
local aE={}if qO(p)then for C,m in ipairs(fN)do aE[#aE+1]={m,{p=1,f=p.f}}end end
for k,f in ipairs(x.kids)do
if f.away and e7(f)>=18 then aE[#aE+1]={(f.bond>=60 and c.cash<40*P)and'k_help'or'k_letter',{k=k,f=f.f}}end
end
if not(c.home and c.home.kin)then
for j=1,2 do
local g=jN(j)if g and not g.sick then
local l=a.hash(q.seed,q.day,j)%4
aE[#aE+1]={g.age>=62 and l<2 and'kin_ill'or l%2==1 and'kin_parcel'or'kin_help',{kin=j,f=j==1,c=g.town}}end
end
end
if#aE>0 and a.rnd(3)==1 then
local t=aE[a.rnd(#aE)]if t[1]~=x.last then
local Bx=t[1]=='kin_ill'and a.Household.bills(jN(t[2].kin))if Bx or aK(t[1],t[2])then x.last,x.gap=t[1],q.day+26+a.rnd(24)end
end
end
end
a.on('week',gm)a.on('year',function()local x=a.st.fam
if not x or W().dead then return end
for C,f in ipairs(x.kids)do
cM(f)local i=e7(f)if i>=6 and i<=18 and not f.away then
local function v(j,B)if a.rnd(100)<=j then gz(f,B)end end
if f.sch==2 then v(48,4);v(40,5)elseif f.sch==3 then v(45,4);v(45,2);f.bond=N(0,f.bond-4)elseif(f.edu or 1)>=2 then v(22,4)end
if f.tut then v(60,4)end
if f.bond>=70 then v(18,a.rnd(6))end
end
if f.sch and i>17 then f.sch=nil end
if f.tut and i>18 then f.tut=nil end
end
end)local ur=_.year
_.year=function()local q=a.st
for C,g in ipairs(q.hero.pp)do
if g.sick and g.kin then g.age=250 end
if g.mate and g.mate>=2 and g.work==0 then g.work=un(q.towns[g.town],g.n+q.day)end
end
return ur()end
function fm.heirs()local x,F=ag(),{}for k,f in ipairs(x.kids)do if e7(f)>=1 then F[#F+1]=k end end
table.sort(F,function(i,e)return x.kids[i].b<x.kids[e].b end)local p=fD()if p and p.mate>=2 and p.age<82 then F[#F+1]='sp'end
if#F==0 then F[1]='far'end
return F
end
local function wf()local q=a.st
local l=a.hash(q.seed,q.hero.dead and q.hero.dead.day or q.day,71)local v={f=l%2==0,n=l//2%12+1,age=18+l//24%12,st={}}for B=1,6 do v.st[B]=2+a.hash(l,B,9)%5 end
return v
end
local function Fr(ai,dr)local m=ai:match('%S+$')or''
if a.ru then
local aH=m:gsub('а$','')if aH:match('ов$')or aH:match('ев$')or aH:match('ёв$')or aH:match('ин$')then m=dr and aH..'а'or aH end
local vs=m:match('^(.*)ский$')or m:match('^(.*)ская$')if vs then m=vs..(dr and'ская'or'ский')end
end
return m
end
function fm.continueAs(k)local q,ay,x=a.st,a.st.hero,ag()if not ay.dead then return false end
local p=fD()local f=type(k)=='number'and x.kids[k]or nil
local bB=k=='far'and wf()or nil
if not(f or bB or k=='sp'and p)then return false end
local jZ,e2=a.Household.share(k)
local dg=0
if f then cM(f);dg=N(0,16-e7(f));q.day=q.day+dg*336 end
local av=f or bB or p
local be=f and e7(f)or av.age
local dr=av.f and true or false
local ab=ay.home
if ab and not w.isOpen(q.towns[ab.town],ab.plot)then ab=nil end
if ab and ab.kin then ab={town=ab.town,plot=ab.plot,rent=true,owe=0}end
local aL=ab and ab.town or ay.town
local c={town=aL,age0=be,day0=q.day,cash=ay.cash,bank=ay.bank,health=100,energy=100,food=80,mood=50,clean=70,stock=ay.stock,edu=1,learnt=0,skill=5,did={},tried={},pp={},seen=ay.seen or{},shifts=0,hurt={},
sex=dr and 2 or 1,n=av.n,s=ay.s or ay.fam or 1,fam=ay.fam,traits={},home=ab,born=aL,things=ay.things,fame=ay.fame}c.seen[aL]=true
if ay.name then fI.f,fI.n=dr,av.n;c.name=ds(fI)..' '..Fr(ay.name,dr)end
local oj={}if f then
c.look,c.stats=nZ(f),f.st
c.edu=V((f.edu or 1)-1,0,3)c.skill=V((f.lv or 5)+N(0,be-18)*2,5,60)if p and p.mate>=2 and p.age+dg<80 then
p.age,p.kin,p.rel,p.last=p.age+dg,p.f and 1 or 2,80,q.day
p.mate,p.love,p.seen,p.eve,p.gift,p.asked=nil,nil,nil,nil,nil,nil
c.pp[1]=p
end
for B,D in ipairs(x.kids)do
if B~=k then
local g={f=D.f,n=D.n,s=c.s,age=e7(D),town=aL,rel=V(40+D.bond//3,40,80),met=q.day,lent=0,home=ab and ab.plot or 0,work=0,look=nZ(D)}g.sibling=true
g.contest=ay.testament and(ay.testament[B]or 0)<(ay.testament[k]or 0)or nil
c.pp[#c.pp+1]=g
if g.age>=16 then oj[#oj+1]=g end
end
end
elseif bB then
c.look,c.stats=a.Face.random(c.sex,bB.n*131+bB.age),bB.st
c.skill=10+(be-18)*2
else
c.look,c.stats,c.s=s6(p),s9(p),p.s or c.s
c.name=nil
c.skill=V(10+(be-18),10,50)
for C,g in ipairs(ay.pp)do if g~=p and not g.kin then g.rel=N(10,g.rel*8//10);c.pp[#c.pp+1]=g end end
end
a.Legacy.bequeath(ay,c,dg)a.Archive.inherit(ay,c)q.mil=nil
for C,g in ipairs(c.pp)do g.course,g.grad,g.lessons,g.discuss=nil,nil,nil,nil end
c.accounts,c.booksFrom={},q.day
q.hero=c
a.Bio.init(q)if c.health>E.top()then c.health=E.top()end
local wo=f and 20 or bB and 50 or 10
a.pay('hero',{aL,'gov'},c.cash//100*wo,'estate')a.pay('bank',{aL,'gov'},c.bank//100*wo,'estate')a.Household.split(c,aL,jZ,e2)
if f and(f.cash or 0)>0 then a.pay('world','hero',f.cash,'estate')end
q.fam={kids=k=='sp'and x.kids or{},gap=q.day+30,gen=x.gen+(k=='sp'and 0 or 1)}q.scenes={}a.news({'0uK','0uK'},0,be)
if dg>0 then a.news({'0uL','0uL'},0,dg)end
if a.Story then a.Story.start('legacy',aL)end
if k=='sp'then aK('kn_widow',{})elseif bB then aK('kn_far',{})end
if a.Map then a.Map.center,a.Map.sel,a.Map.trace,a.Map.pin=nil,nil,nil,nil end
a.fire('begin')a.Pulse.inherit(ay,c,f,bB,oj)a.save()s.home('hero')return true
end
local l6={{'0uM','0uM'},{'0uN','0uN'},{'0uO','0uO'}}local Ad={{'0uP','0uP'},{'0uQ','0uQ'},{'016','016'},{'017','017'}}
local re={{'0uR','0uR'},{'015','015'},{'016','016'},{'017','017'}}local function pX(f)if f.sch and e7(f)<=17 and not f.away then return f.sch==2 and d(-3612)or d(-3613)end
return G((f.away or e7(f)>=18)and re[f.edu or 1]or Ad[f.edu or 1])end
local function ma(u,h,n,r,y)u:rect(h,n,r,12)y=(r-4)*V(y,0,100)//100
if y>0 then s.fill(h+2,n+2,y,8)end
end
local function dg(j)return a.F(d(-3614),j)end
local function qZ(o)return a.money(o)..d(-818)end
local function Dz(e,c,x,p)local q=a.st
local bn=p.town==c.town
local bB=not bn and _.name(p)..d(-3615)..w.name(q.towns[p.town])..'.'e[#e+1]={'b',d(-3616),function()a.pay('hero',{c.town,'biz'},3*P,'family')
q.min=q.min+120
p.eve,p.seen,p.last=q.day,q.day,q.day
p.love=V(p.love+5,0,100)E.fx({mood=13})a.note(d(-3617))end,a.span(120)..' · '..a.money(3*P),bB or p.eve==q.day and d(-3618)or qG(120)or dn(3*P)or nil}
local b=E.town()e[#e+1]={'b',bn and d(-3619)or d(-3620),function()a.pay('hero',{c.town,'biz'},8*P,'family')p.gift,p.seen=q.day,q.day
p.love=V(p.love+8,0,100)a.note(d(-3621))
end,a.money(8*P),(p.gift or-9)>q.day-7 and d(-3622)or not(w.has(b,'goods')or w.has(b,'food'))and d(-461)or dn(8*P)or nil}
if p.mate==1 then
e[#e+1]={'b',d(-3623),function()p.mate,p.love,p.home=2,V(p.love+6,0,100),c.home.plot
a.news({'0ue','0ue'},0,_.pairs(p))end,nil,not(bn and is())and d(-3625)or p.love<60 and d(-3626)or nil}
else
if not bn and is()then
e[#e+1]={'b',d(-3627),function()a.pay('hero',{c.town,'biz'},15*P,'family')p.town,p.home,p.work=c.town,c.home.plot,un(b,p.n+q.day)p.love,p.seen=p.love-5,q.day
a.news({'0ui','0ui'},0,w.pair(b))
end,a.money(15*P),p.love<50 and d(-3629)or dn(15*P)or nil}end
if p.f~=(c.sex==2)then
e[#e+1]={'b',x.due and d(-3630)or x.want and d(-3631)or d(-3632),function()
if x.due then a.note(d(-3633)..N(1,(x.due-q.day)//7))else x.want=not x.want or nil end
end}end
end
e[#e+1]={'b',d(-3634),function()s.ask(d(-3635),d(-3636),d(-3634),function()hR({'0ur','0ur'})end)end}
end
ar.family=function()local q,c,x=a.st,W(),ag()local p=fD()local e=ar.tree()table.insert(e,2,{'g',{d(-3638),s.link('legacy')},{d(-3639),s.link('testament')}})e[1]={'h',d(-972)..(x.gen>1 and' · '..d(-3640)..x.gen or'')}
if p then
e[#e+1]={'bar',_.name(p)..d(-3641),p.love}Dz(e,c,x,p)else
e[#e+1]={'t',d(-3642)}
e[#e+1]={'b',d(-985),s.link('people')}end
for k=6,#x.kids do
local f=x.kids[k]e[#e+1]={'b',iw(f)..', '..e7(f),function()s.go('kid',k)end,f.away and d(-3643)or d(-3644)}end
local gL,e4,aA,mB=ph(c,x,p)
if gL+e4+aA+mB>0 then
e[#e+1]={'s',a.F(d(-3645),a.money(e4),(gL+1)//2)}if aA+mB>0 then
local a1={}if aA>0 then a1[1]=a.F('{1} — {2}',ds(p),a.money(tk(a.st.towns[p.town],aA)))end
for C,f in ipairs(x.kids)do if f.work then a1[#a1+1]=a.F('{1} — {2}',G(xb(f)),a.money(tk(a.st.towns[f.wt],sX(c,f))))end end
e[#e+1]={'s',d(-3646)
..table.concat(a1,', ')..'.'}end
if x.kids[1]then e[#e+1]={'s',d(-3647)}end
end
local b=E.town()if w.has(b,'heal2')and#x.kids<5 and is()and(c.home.own or p and p.mate>=2)then
e[#e+1]={'b',d(-3648),function()x.adopt=q.day
local dr=a.rnd(2)==1
aK('adopt',{nm=sA(dr,a.rnd(12)),f=dr,m=3+a.rnd(6)})end,a.money(25*P),x.adopt and q.day-x.adopt<30 and d(-3649)or nil}
end
return e
end
s.dealsMore[#s.dealsMore+1]={{'0FC','0FC'},'family'}ar.kid=function(k)local q,c,x=a.st,W(),ag()local f=x.kids[k]if not f then return{{'h',d(-972)}}end
cM(f)local i=e7(f)local e={{'h',iw(f)..', '..i},{'s',(f.f and d(-3650)or d(-3651))..string.format('%02d.%02d.%d',f.b%28+1,f.b%336//28+1,q.y0+f.b//336)},
{'img',134,function(u,h,n)s.round(h,n,116,128)a.Face.draw(u,h+4,n+6,1.08,nZ(f),i,f.bond>=60 and 1 or f.bond<25 and 2 or nil)s.text(h+128,n+4,d(-3346)..f.bond..'/100',18)ma(u,h+128,n+28,320,f.bond)local m=i<7 and d(-3652)or d(-3653)..pX(f)..'.'
if f.lv then m=m..' '..d(-3654)..f.lv..'/100.'end
local cS=s.wrap(m,17,318)for j=1,L(#cS,4)do s.text(h+128,n+48+(j-1)*21,cS[j],17)end
end},{'s',d(-3655)..G(uC[f.ch])},{'img',84,function(u,h,n)
for B=1,6 do
local c9,df=h+(B-1)%2*232,n+(B-1)//2*26
s.text(c9,df,G(E.STATS[B][1]),16)u:rect(c9+138,df+5,62,10)s.fill(c9+140,df+7,58*f.st[B]//7,6)s.bold(c9+206,df,tostring(f.st[B]),16)end
end}}if not f.away and i<18 then
e[#e+1]={'b',d(-3656),function()s.go('parenting',k)end,a.Household.style(f)}
end
if f.away then
e[#e+1]={'b',d(-531),function()a.pay('hero',{c.town,'gov'},3,'family')q.min=q.min+30
f.mail,f.bond=q.day,V(f.bond+4,0,100)a.note(d(-3657))end,a.span(30)..' · '..a.money(3),(f.mail or-9)>q.day-7 and d(-3658)
or not w.has(E.town(),'mail')and d(-461)or qG(30)or dn(3)or nil}if i>=18 then
local K=V(c.cash//10,10*P,50000*P)e[#e+1]={'b',d(-3659),function()
a.pay('hero','world',K,'family')f.cash,f.sent,f.bond=(f.cash or 0)+K,q.day,L(100,f.bond+7)a.note(iw(f)..': '..d(-3660)..a.money(K)..d(-3661))
end,a.money(K),(f.sent or-99)>q.day-60 and iw(f)..': '..d(-3662)or dn(K)or nil}e[#e+1]={'r',d(-3663),a.money(f.cash or 0)}end
elseif f.sch~=3 then
local function zW(aF,dq,a5)return function()q.min=q.min+aF;f.day=q.day;E.fx({energy=-dq});a5()end,not(is()or not c.home)and d(-3664)or f.day==q.day and d(-3665)
or c.energy<dq+5 and d(-1447)or qG(aF)or nil
end
local a5,aj=zW(60,4,function()f.bond=V(f.bond+4,0,100)E.fx({mood=10})local B=a.rnd(6)local cD=a.rnd(14)==1 and gz(f,B)a.note(d(-3657)..(cD and' '..G(E.STATS[B][1])..' +1.'or''))
end)e[#e+1]={'b',i<10 and d(-3666)or d(-3667),a5,a.span(60),aj}if i>=8 then
a5,aj=zW(120,10,function()f.lv=L(N(5,c.skill*7//10),(f.lv or 0)+1)f.bond=V(f.bond+2,0,100)a.note(d(-975)..': '..f.lv..'/100')
end)e[#e+1]={'b',d(-3668),a5,a.span(120),aj}end
end
if not f.away then e[#e+1]={'b',d(-3669),function()s.go('upbring',k)end}end
e[#e+1]={'s',d(-3670)}
return e
end
ar.upbring=function(k)local c,x=W(),ag()local f=x.kids[k]if not f then return{{'h',d(-972)}}end
local i=e7(f)local C,e4=ph(c,x,fD())local ai=iw(f)local function oh(m)return function()local b=c.home and a.st.towns[c.home.town]or E.town()
local al=m==2 and iM.priv or m==3 and iM.board or 0
local aj=(i<7 and d(-3671))or(i>17 and d(-3672))or(m<3 and not w.has(b,'study1')and d(-3673))
if aj then a.note(ai..': '..aj);return end
if al>0 and c.cash<al*4 then a.note(dn(al*4));return end
f.sch,f.edu=m>1 and m or nil,N(f.edu or 1,2)a.note(ai..': '..(m==3 and d(-3674)
or m==2 and d(-3675)or d(-3676)))end
end
local e={{'h',d(-3677)..ai},{'s',d(-3678)..qZ(e4)},
{'gap',6},{'t',d(-3679)},{'b',d(-3680),oh(1),d(-3681)},{'b',d(-3682),oh(2),qZ(iM.priv)},{'b',d(-3683),oh(3),qZ(iM.board)},{'s',a.F(d(-3684),i<7 and d(-3685)or pX(f))..' '..d(-3686)},
{'gap',6},{'t',d(-3687)},{'b',f.tut and d(-3688)or d(-3689),function()if not f.tut and(i<6 or i>18)then a.note(ai..': '..d(-3690));return end
if not f.tut and c.cash<iM.tut*2 then a.note(dn(iM.tut*2));return end
f.tut=not f.tut or nil
a.note(ai..': '..(f.tut and d(-3691)or d(-3692)))
end,qZ(iM.tut)}}return e
end
local function dk(u,h,n,r,c,i,e,a5)if a5 then s.round(h,n,r,c);s.hit(h,n,r,c,a5)else u:rect(h,n,r,c)end
s.bold(h+5,n+3,i,17)if e then s.text(h+5,n+24,e,15)end
end
ar.tree=function()local c,x=W(),ag()local p=fD()local cD={}
for j=1,2 do cD[#cD+1]=jN(j)end
local fq=x.kids
local j=L(5,#fq)local e={{'h',d(-3693)..(x.gen>1 and' · '..d(-3640)..x.gen or'')},{'img',(cD[1]and 80 or 0)+56+(j>0 and 100 or 0),function(u,C,n)local c8=118
if cD[1]then
local r=464//#cD
s.text(14,n,d(-3694),16);n=n+22
for k,g in ipairs(cD)do
local h=8+(k-1)*r
dk(u,h,n,r-18,46,_.name(g),dg(g.age))if k<#cD then u:line(h+r-18,n+23,h+r,n+23)end
end
c8=8+(#cD-1)*r+(r-18)//2
u:line(c8,n+46,c8,n+58);n=n+58
end
u:line(c8,n,118,n);u:line(118,n,118,n+4);n=n+4
dk(u,8,n,220,48,E.name(c),dg(E.age())..d(-3695))if p then
dk(u,252,n,220,48,_.name(p),dg(p.age)..' · '..(p.mate<3 and G(l6[p.mate])or p.f and d(-3696)or d(-3697)),function()s.go('person',p)end)
u:line(228,n+21,252,n+21);u:line(228,n+27,252,n+27)else s.text(256,n+14,d(-3698),17)end
n=n+48
if j==0 then return end
local r=464//j
local aZ=p and 240 or 118
u:line(aZ,n,aZ,n+12);u:line(8+r//2-4,n+12,8+(j-1)*r+r//2-4,n+12)n=n+12
for k=1,j do
local f,h=fq[k],8+(k-1)*r
local a9=h+r//2-4
u:line(a9,n,a9,n+8)dk(u,h,n+8,r-8,j<=3 and 66 or 48,iw(f),dg(e7(f)),function()s.go('kid',k)end)if j<=3 then s.text(h+5,n+52,e7(f)<7 and d(-3644)or pX(f),14)end
end
end}}a.Pulse.tree(e,c)
if#fq>5 then e[#e+1]={'s',d(-3699)..(#fq-5)..d(-3700)}end
if j==0 then
e[#e+1]={'t',p and d(-3701)
or d(-3702)}end
return e
end
s.bare.heir=true
ar.heir=function()local q,c,x=a.st,W(),ag()local e={{'h',d(-3703)},
{'t',d(-3704)},{'gap',6}}
if not c.dead then return e end
local p=fD()for C,k in ipairs(fm.heirs())do
local f=type(k)=='number'and x.kids[k]or nil
local bB=k=='far'and wf()or nil
local lH=f and cM(f).st or bB and bB.st or s9(p)local be=f and e7(f)or bB and bB.age or p.age
local ai
if f then ai=iw(f)elseif bB then fI.f,fI.n=bB.f,bB.n;ai=ds(fI)else ai=_.name(p)end
local D={1,2,3,4,5,6}table.sort(D,function(h,H)if lH[h]==lH[H]then return h<H end return lH[h]>lH[H]end)if c.testament then
local br,e2=a.Household.share(k)
e[#e+1]={'r',d(-3705),br..'/'..e2}end
local function tW(B)return G(E.STATS[B][1])end
e[#e+1]={'img',116,function(u,h,n)s.round(h,n,448,108)s.hit(h,n,448,108,function()fm.continueAs(k)end)s.bold(h+12,n+7,ai..', '..be,21)
s.text(h+290,n+10,f and(f.f and d(-3706)or d(-3707))or bB and d(-3708)or p.f and d(-3696)or d(-3697),17)s.text(h+12,n+35,f and(be<7 and d(-3644)or pX(f))or bB and d(-3709)or d(-3710),17)
s.text(h+12,n+58,tW(D[1])..' '..lH[D[1]]..' · '..tW(D[2])..' '..lH[D[2]]..' · '..d(-3711)..a.lower(tW(D[6]))..' '..lH[D[6]],16)s.text(h+12,n+81,f and G(uC[f.ch])..((f.cash or 0)>0 and d(-3712)..a.money(f.cash)or'')or bB and d(-3713)or d(-3714),16)
s.chevron(h+432,n+46)end}end
return e
end
local nz=ar.dead
ar.dead=function()local e=nz()if a.st and a.st.hero and a.st.hero.dead then
table.insert(e,#e,{'b',d(-3703),s.link('heir')})end
return e
end
end
do
local a=Sim
local sq={['\\']='\\\\',['"']='\\"',['\n']='\\n'}local function C5(i,e)return tostring(i)<tostring(e)end
local function cr(y,F,iU)if#F>=192 then
iU[#iU+1]=table.concat(F)for k=#F,1,-1 do F[k]=nil end
end
local lL=type(y)
if lL=='number'then F[#F+1]=string.format('%d',y)elseif lL=='boolean'then F[#F+1]=y and'T'or'F'elseif lL=='string'then F[#F+1]='"'..y:gsub('[\\"\n]',sq)..'"'elseif lL=='table'then
F[#F+1]='{'local j=0
while y[j+1]~=nil do j=j+1 end
for k=1,j do cr(y[k],F,iU);F[#F+1]=','end
local eW
for f in pairs(y)do if not(math.type(f)=='integer'and f>=1 and f<=j)then eW=eW or{};eW[#eW+1]=f end end
if eW then
table.sort(eW,C5)for C,f in ipairs(eW)do
if type(f)=='string'then assert(f:match('^[%a_][%w_:]*$'),'invalid save key: '..f)
else assert(math.type(f)=='integer','invalid save index')end
F[#F+1]=type(f)=='number'and'['..f..']='or f..'='cr(y[f],F,iU);F[#F+1]=','end
end
F[#F+1]='}'else error('cannot be saved: '..lL)end
end
function a.dump(y)local F,iU={},{}
cr(y,F,iU)local d8=table.concat(F)if#iU==0 then return d8 end
iU[#iU+1]=d8
return table.concat(iU)end
local function dt(m,k)local o=m:sub(k,k)if o=='{'then
local b,j={},0
k=k+1
while true do
o=m:sub(k,k)if o=='}'then return b,k+1 end
local I
if o=='['then
local B=m:find(']',k,true)assert(m:sub(B+1,B+1)=='=');I=assert(math.tointeger(m:sub(k+1,B-1)));k=B+2
else
local i,e=m:find('^[%a_][%w_:]*=',k)if i then I=m:sub(i,e-1);k=e+1
elseif o=='e'and m:sub(k,k+4)=='ec_-='then
I,k='ec_-',k+5
end
end
local y
y,k=dt(m,k)if I then b[I]=y else j=j+1;b[j]=y end
if m:byte(k)~=44 then error('missing comma')end
k=k+1
end
elseif o=='"'then
local B=k+1
while true do
local p=m:find('["\\]',B)if m:sub(p,p)=='"'then
local eS=m:sub(k+1,p-1)if eS:find('\\',1,true)then eS=eS:gsub('\\(.)',function(t)return t=='n'and'\n'or t end)end
return eS,p+1
end
B=p+2
end
elseif o=='T'then return true,k+1
elseif o=='F'then return false,k+1
else
local i,e=m:find('^-?%d+',k)return assert(math.tointeger(m:sub(i,e))),e+1
end
end
function a.parse(m)local b,k=dt(m,1)assert(k==#m+1,'trailing save data')return b
end
local j7,lY,nh='sim.txt','simb.txt','simhead.txt'local oi,jA,hl
local function lE(ai)local ae,m=pcall(ctx.storage.read,ctx.storage,ai)if ae and type(m)=='string'then return m end
end
function a.writeFile(ai,kq)if not kq then return false end
local ae,gE,eA=pcall(ctx.storage.write,ctx.storage,ai,kq)return ae and gE~=false and not(gE==nil and eA)and lE(ai)==kq
end
local function v_(m,j)local y,k=j,1
while k+15<=#m do
local i,e,o,v=string.unpack('<i4i4i4i4',m,k)y=((((y*33+i)*33+e)*33+o)*33+v)&0xffffffff
k=k+16
end
for B=k,#m do y=(y*33+m:byte(B))&0xffffffff end
return(y~(y>>16))&0x7fffffff
end
local function n7(m)if type(m)~='string'or m:sub(1,3)~='S1{'then return end
if m:sub(-1)=='}'then return 0 end
local j=tonumber(m:match('\n#(%d+)$'))if j and math.type(j)=='integer'and j<2147483647 then return j end
end
local function r3()local i,e=lE(j7),lE(lY)local h,n=n7(i)or-1,n7(e)or-1
oi=math.max(oi or 0,h,n)if n>h then return e,lY,i,j7 end
return i,j7,e,lY
end
local function sa(m)local j=n7(m)if not j then return end
local Cn,K=m:match('()\n!(%d+)\n#%d+$')
local eS=m:sub(3,(Cn or m:find('\n#%d+$')or#m+1)-1)if K and v_(eS,j)~=tonumber(K)then return end
local q=a.parse(eS)local c=type(q)=='table'and q.hero
if type(c)~='table'or q.v~=3 or type(q.towns)~='table'or not q.towns[c.town]or type(q.roads)~='table'or type(q.day)~='number'or type(q.y0)~='number'
or type(c.pp)~='table'or type(c.cash)~='number'or type(q.land)~='string'then return end
if not a.W.sizeOf(q.sz or 3)or type(q.seed)~='number'or type(q.rng)~='number'or type(q.min)~='number'or type(q.world)~='number'or type(c.did)~='table'or type(c.age0)~='number'or type(c.day0)~='number'
or type(c.health)~='number'or type(c.bank)~='number'then return end
for z,b in ipairs(q.towns)do
if b.id~=z or type(b.cells)~='table'or type(b.plots)~='table'then return end
end
for C,by in ipairs(q.roads)do
if not q.towns[by[1]]or not q.towns[by[2]]then return end
end
for C,pu in ipairs(q.diary or{})do if type(pu)~='table'then return end end
a.fire('decode',q)return q,eS
end
function a.saved()if not(ctx and ctx.storage)then return end
if jA then return lE(jA)end
local i=r3()if n7(i)then return i end
end
local function ub()
local c=a.st.hero
hl={name=c.name,n=c.n,s=c.s,sex=c.sex,age=a.Hero.age(),year=a.year()}local kq=a.dump(hl)if lE(nh)~=kq and not a.writeFile(nh,kq)then
pcall(ctx.storage.remove,ctx.storage,nh)if a.Log then a.Log.err('save','header write failed')end
end
end
function a.saveTitle()if not(ctx and ctx.storage)then return end
if hl==nil then
local m=lE(nh)local ae,c=pcall(a.parse,m or'')if ae and type(c)=='table'and type(c.age)=='number'and type(c.year)=='number'then hl=c
elseif m and m:sub(1,1)~='{'then hl=m
else hl=a.saved()and''or false end
end
if not hl then return end
if type(hl)=='table'then
local ae,ai=pcall(a.Hero.name,hl)return ae and type(ai)=='string'and ai..', '..hl.age..' · '..hl.year or''end
local dj,dq=hl:match('^([^\n]*)\n?(.*)$')
return not a.ru and dq~=''and dq or dj
end
local function v4(eS)if not jA then
local i,x,e,u=r3()if n7(i)then
local ae,q=pcall(sa,i)jA=ae and q and x or u
elseif e then jA=u end
end
local pm=jA==lY and j7 or lY
local j=oi+1
local kq='S1'..eS..'\n!'..v_(eS,j)..'\n#'..j
if not a.writeFile(pm,kq)then return false end
oi,jA=j,pm
return true
end
local function EO()a.fire('beforeSave')a.st.build=a.ver
local eS=a.dump(a.st)a.collect()return v4(eS)end
local function wt(eA)a.saveError=true
a.note(a.L('Не удалось сохранить игру. Проверьте свободное место и повторите.','Save failed. Check free space and try again.'))
if a.Log then a.Log.err('save',eA or'write failed')end
return false
end
function a.save()if not(a.st and a.st.hero)or a.st.hero.dead or not(ctx and ctx.storage)then return false end
local ae,gE=pcall(EO)if not ae or not gE then return wt(gE)end
a.saveError=nil
ub()a.fire('saved')if a.Log then a.Log.keep()end
return true
end
function a.readFile(ai)if not(ctx and ctx.storage)then return end
local aq,o3,y0
for C,x in ipairs({ai,ai..'b'})do
local m=lE(x)if m then
local f=tonumber(m:match('\n#(%d+)$'))or 0
local dM,b=pcall(a.parse,(m:gsub('\n#%d+$','')))if dM and type(b)=='table'and(not o3 or f>o3)then aq,o3,y0=b,f,x end
end
end
return aq,o3,y0
end
function a.keepFile(ai,eS)if not(ctx and ctx.storage)then return false end
local C,j,x=a.readFile(ai)
local ae=a.writeFile(x==ai..'b'and ai or ai..'b',eS..'\n#'..((j or 0)+1))if not ae and a.Log then a.Log.err('save',ai..' write failed')end
return ae
end
local function w3(q)a.fire('load',q)if q.build~=a.ver then q.news={}end
a.W.size(q.sz)a.st,a.W.own,a.W.graph,a.Town.cache=q,nil,nil,{}
a.W.riv,a.W.nets=nil,nil
if a.Map then a.Map.forget();a.Map.center,a.Map.sel,a.Map.trace,a.Map.pin=nil,nil,nil,nil end
if a.TownArt then a.TownArt.forget()end
a.W.reach(-1)a.saveError,a.recovered=nil,nil
return true
end
function a.restore(m)if not(ctx and ctx.storage)then return false end
local ae,q,eS=pcall(sa,m)if not ae or not q then return false end
if not v4(eS)then return wt()end
w3(q)ub()return true
end
function a.load()if not(ctx and ctx.storage)then return false end
local i,x,e,u=r3()for k=1,2 do
if i then
local ae,q=pcall(sa,i)
if ae and q then
jA=x
w3(q)ub()if k==2 then
a.recovered=a.L('Загружена резервная копия.','Loaded the backup save.')a.note(a.recovered)end
return true
end
if a.Log then a.Log.err('load','invalid '..x)end
end
i,x=e,u
end
return false
end
function a.forget()
if ctx and ctx.storage then
for C,ai in ipairs({j7,lY,nh})do pcall(ctx.storage.remove,ctx.storage,ai)end
end
oi,jA,hl=nil,nil,false
a.fire('forgot')end
end
do
local a=Sim
local d,af,J,w,E,T,s,am=a.L,a.K,a.W,a.Town,a.Hero,a.A,a.U,a.Scene
local ar=s.screens
local L,N,V=math.min,math.max,a.clamp
local eH={}a.Things=eH
local hg={'1 1 100 1850 9999 24 5 7 0 x','5 2 100 1850 9999 30 1 2 0 x','2 1 100 1850 9999 440 12 25 0 xo1','2 2 100 1850 9999 1120 14 30 0 xo1',
'3 1 100 1850 9999 720 25 30 0 x','4 2 100 1850 9999 360 8 10 0 x','6 2 100 1850 9999 960 28 60 0 x','6 3 100 1925 9999 2200 65 120 0 x','6 2 100 1910 9999 880 32 40 0 x','3 3 100 2000 9999 2600 2 3 0 x','6 1 100 1850 9999 320 4 0 0 xb1','6 2 100 1910 9999 640 8 0 0 xb2',
'6 2 100 1920 9999 1360 16 0 0 xb3','6 3 100 1955 9999 2480 26 0 0 xb4','5 1 100 1850 9999 240 7 10 0 xo3','5 3 100 1930 9999 1920 4 4 0 xo4','2 1 100 1850 9999 880 18 35 0 xo2','1 1 95 0 9999 40 4 5 0 n','1 1 55 0 9999 80 7 8 0 nE','1 2 45 1870 9999 160 10 14 0 ngS',
'1 2 70 0 9999 120 2 3 0 ng','1 1 70 0 9999 80 1 2 0 ng','1 2 75 1860 9999 160 4 8 0 ng','1 1 50 0 9999 160 9 7 0 ng','1 2 65 0 9999 200 12 10 0 ng','1 1 70 0 9999 120 8 7 0 ng','1 1 80 0 9999 120 2 3 0 ng','2 1 70 0 9999 560 16 30 45 kMo5',
'2 1 60 0 9999 240 5 12 30 kMo6','2 2 55 0 9999 360 3 40 40 kgMo7','2 2 45 0 9999 320 1 2 50 kgMo8','2 1 75 0 9999 160 6 15 50 k','2 1 55 0 9999 120 1 8 24 kZo7','2 2 60 1860 9999 280 2 2 10 kg','2 1 65 0 9999 200 3 4 35 k','3 2 45 0 9999 640 18 80 200 kM',
'3 2 45 1898 1965 1360 70 200 250 kH','3 1 55 1926 9999 1200 50 140 250 kHM','3 2 60 1951 9999 3400 140 600 300 kH','3 1 50 1870 9999 1520 90 250 260 kHM','3 1 55 0 9999 240 8 15 150 kgM','3 2 40 1895 9999 1280 11 16 180 k','3 1 65 1893 1975 320 20 50 120 kHM','3 1 55 0 9999 160 30 100 120 kgH',
'3 1 40 0 9999 80 32 90 500 kg','3 2 50 1905 9999 960 1 1 220 kgMo0','3 1 65 0 9999 200 10 30 70 k','4 1 70 0 9999 200 15 20 3 kgM','4 1 60 0 9999 120 3 3 12 kgM','4 1 55 0 9999 280 6 8 12 kM','4 1 55 0 9999 320 9 10 12 kM','4 2 45 0 9999 480 14 15 14 kM',
'4 1 60 0 9999 200 7 9 14 kg','4 2 45 1895 9999 360 8 10 12 kM','4 1 65 1850 9999 120 3 4 0 n','5 1 70 0 1962 160 3 3 0 n','5 1 70 1936 9999 240 1 1 6 k','5 1 65 1840 9999 120 4 4 5 kE','5 1 70 1860 9999 200 1 1 0 n','5 2 45 1890 9999 240 1 1 0 n',
'5 1 80 1865 9999 160 3 6 0 nM','6 1 80 0 9999 80 2 3 12 ko9','6 1 60 1900 9999 240 4 4 60 kM','6 1 60 1907 9999 280 8 13 80 kM','7 1 70 0 9999 80 3 20 1 fgW','7 1 60 0 9999 160 5 12 0 ngM','7 2 45 0 9999 280 3 6 150 fgM','7 2 40 0 9999 1200 1 1 400 kgMoa',
'7 1 80 1860 9999 80 0 0 0 n','7 1 100 0 9999 120 5 6 0 ngh0','7 1 100 0 9999 80 2 3 200 fgh1','7 1 100 0 9999 200 15 16 0 ngh2','7 1 100 0 9999 360 1 2 60 kgh3o8','7 1 100 0 9999 320 6 10 300 fgh4','7 1 100 0 9999 240 4 4 0 ngh5','7 1 100 0 9999 400 5 12 80 kgh6o8',
'7 1 100 0 9999 280 2 2 200 kgh7','7 1 100 0 9999 160 8 8 0 ngh8','7 1 100 0 9999 480 11 10 300 kgh9',}local jq=a.data(683,79,79,nil)local gn=a.data(762,18,18,nil)local l2=a.data(780,20,20,nil)local uH={{'077','077'},{'0Br','0Br'},{'0EM','0EM'},{'0zZ','0zZ'},{'0za','0za'},{'0zb','0zb'},{'0zc','0zc'},{'0zd','0zd'}}
local vh={'0ze','0ze'}local As={[0]=0,8,18,40,65}local ei=#hg
local mk=1
local function cR()local q=a.st
local u=q.gear
if not u then u={w={},off={},loc={},b={},used={},cars={},cs={},bag=0,mech=0,mon=0};q.gear=u end
return u
end
local function iQ()local c=a.st.hero;local e=c.things;if not e then e={};c.things=e end;return e end
local function aB(k)return a.T(l2:get(k))end
local function hp(z)local v,o,m,n,H,g,fh,O,j,x=hg[z]:match('(%d+) (%d+) (%d+) (%d+) (%d+) (%d+) (%d+) (%d+) (%d+) (%S+)')
return tonumber(v),tonumber(o),tonumber(m),tonumber(n),tonumber(H),tonumber(g),tonumber(fh),tonumber(O),tonumber(j),x
end
local function ku(z,x)return hg[z]:find(x,-9)~=nil end
local function j0(z)return hg[z]and hg[z]:match('o(%w)')end
local function ai(z)return a.T(jq:get(z)[1])end
local function iV(j)return j%10==0 and tostring(j//10)or j//10 ..'.'..j%10 end
local function aP(z)local j=a.st.hero.things;j=j and j[z];return type(j)=='number'and j or 0 end
local function hc(z)local e,u,m=iQ(),cR(),j0(z)if not m or aP(z)<=0 or u.off[z]then return false end
for f in pairs(e)do if f<z and aP(f)>0 and not u.off[f]and j0(f)==m then return false end end
return true
end
local function fS()local fh,O=0,0
for z in pairs(iQ())do
local j=aP(z)if hg[z]and j>0 then
local C,C,C,C,C,C,r,y=hp(z)if hc(z)then j=j-1 end
fh,O=fh+r*j,O+y*j
end
end
return fh,O
end
local function mg()local u,c=cR(),a.st.hero;local y=u.cars[u.car or 0];if y and y.t==c.town then return y end end
local function eD()local c,u=a.st.hero,cR()local fh=80+20*(c.stats and c.stats[1]or 4)-(c.body and a.BodyParts.works(c,'legs')>=1 and 40 or 0)
local O=40+As[u.bag]*10
local y=mg()if y then local o=gn:get(y.m);fh,O=fh+o.kg*10,O+o.l*10 end
return fh,O
end
local function fp(z)local m=j0(z)if m and aP(z)==0 then
local c1=true
for f in pairs(iQ())do if hc(f)and j0(f)==m then c1=false end end
if c1 then return end
end
local C,C,C,C,C,C,r,y=hp(z)local fh,O=fS()local ef,kF=eD()if fh+r>ef then return d(-3945)end
if O+y>kF then return d(-3946)end
end
local function bP(z,dH)local e,u=iQ(),cR()local j=aP(z)e[z]=j+1
if j==0 then
local C,C,C,C,C,C,C,C,fR=hp(z)if fR>0 then u.w[z]=dH or fR end
if z==4 then a.st.hero.dress=100 end
end
end
local function dW(z)local e,u=iQ(),cR()local j=aP(z)
if j<=0 then return false end
local C,C,C,C,C,C,C,C,fR=hp(z)e[z]=j>1 and j-1 or nil
u.w[z]=j>1 and fR>0 and fR or nil
if j==1 then u.off[z]=nil end
return true
end
local function is(b)local ab=a.st.hero.home;return ab~=nil and ab.town==b.id end
local function bc(bz,i)a.news(bz,0,i)end
local kZ
local function jL(b)local q=a.st
if kZ and kZ.t==b.id and kZ.day==q.day and kZ.seed==q.seed then return kZ end
local bA=w.pop(b)local C,n=J.xy(b.cells[1])local f0=w.count(b,'factory')+w.count(b,'plant')+w.count(b,'workshop')>0
kZ={t=b.id,day=q.day,seed=q.seed,cls=bA<150 and 1 or bA<1500 and 2 or 3,food=w.has(b,'food'),goods=w.has(b,'goods'),
med=w.has(b,'medicine')or w.has(b,'heal1'),z=L(3,n*3//J.h+1),sea=w.count(b,'fishery')+w.count(b,'port')>0,made=f0,mart=w.count(b,'market')>0 or w.has(b,'ads'),pay=w.wage(b,100)}return kZ
end
local function gc()return a.year()*12+a.month()end
local function xw(b,z,ag)return ag.made and ku(z,'M')and a.hash(b.id,z,7)%3==0 end
local function gI(b,z,ag,dd)local v,eJ,bH,aZ,au,C,C,C,C,a7=hp(z)local n=a.year()if n<aZ or n>au then return 0 end
if v==1 then if not ag.food then return 0 end elseif v==5 then if not ag.med then return 0 end elseif not ag.goods then return 0 end
if z<18 then return ag.cls>=eJ and 3+(b.id+z)%6 or 0 end
local bn=a7:match('h(%d)')if bn then return b.id%10==tonumber(bn)and 4 or 0 end
if xw(b,z,ag)then return 6+b.id%4 end
if ag.cls<eJ or ag.cls==1 and v==4 then return 0 end
local fB=bH-(ag.cls==1 and 22 or ag.cls==2 and 6 or 0)
if a7:find('S',1,true)then fB=fB+(ag.z==3 and 45 or ag.z==1 and-22 or 0)end
if a7:find('Z',1,true)and ag.z~=3 then fB=fB-40 end
if a7:find('E',1,true)then fB=fB+(ag.sea and 45 or-35)end
if a7:find('W',1,true)then local A=a.month();fB=fB+(A>=4 and A<=9 and 25 or-35)end
if(a.hash(b.id*97+z*13,5)%100+a.hash(b.id*89+z*7,dd)%100)//2>=fB then return 0 end
return 2+a.hash(b.id+z,dd+9)%4+(ag.cls>=3 and 2 or 0)end
local function bo(b,z)local ag,u=jL(b),cR()local p=ag.q
if not p then
p={}local dd=gc()for f=1,ei do p[f]=gI(b,f,ag,dd)end
ag.q=p
end
return p[z]-(u.b[b.id*100+z]or 0)end
local function cN(b,z)
local ag=jL(b)local C,C,C,C,C,g,C,C,C,a7=hp(z)local A=100
if z>=18 then
local bn=a7:match('h(%d)')if bn then A=b.id%10==tonumber(bn)and 80 or 145
else
local hq=xw(b,z,ag)A=hq and 65 or 85+a.hash(b.id*53+z,8)%31
if ag.cls==1 and not hq then A=A*112//100 end
if a7:find('S',1,true)then A=A*(ag.z==3 and 60 or ag.z==1 and 160 or 100)//100 end
end
end
return N(1,a.px(g*A//100*ag.pay//100)),g
end
local function qi(b,z)local g=cN(b,z)local C,C,C,C,C,C,C,C,fR,a7=hp(z)if z<18 then return N(1,g*55//100)end
if a7:find('h%d')then return N(1,g*8//10)end
if z==68 then return g*3//4 end
local r=cR().w[z]return N(1,g*(fR>0 and r and V(r*100//fR,20,100)or 100)//200)end
local function co()local c=a.st.hero
if c.jail or c.army or c.dead then return d(-3947)end
if a.st.min>=720 then return a.F(d(-465),a.clock(720))end
end
local function b6(z)if z==1 then return a.st.hero.stock>=2 end
local bE=hg[z]:match('b(%d)')if bE then return cR().bag==tonumber(bE)end
return aP(z)>0
end
local function nv(b,z,fO)local c,u=a.st.hero,cR()local aj=co()if aj then return aj end
if bo(b,z)<=0 then return d(-3948)end
local g=cN(b,z)if c.cash<g then return d(-3949)end
local bE=hg[z]:match('b(%d)')if bE then
if tonumber(bE)<=u.bag then return d(-3950)end
elseif z==1 then
if c.stock>18 then return d(-471)end
elseif not fO then
if z==7 and aP(7)>0 then return d(-3951)end
aj=fp(z)if aj then return aj end
end
local cr=not fO and j0(z)and aP(z)==0
a.pay('hero',{b.id,'biz'},g,'goods')u.b[b.id*100+z]=(u.b[b.id*100+z]or 0)+1
if bE then u.bag=tonumber(bE)elseif z==1 then c.stock=c.stock+2
elseif fO then u.loc[b.id*100+z]=(u.loc[b.id*100+z]or 0)+1;return d(-3952)
else
local ds=aP(z)==0
bP(z)local t=jq:get(z)if ds and t.start then eH.fx(t.start,b)end
if cr and hc(z)then return a.T(t[1])..d(-3953)end
end
end
local function ET(b,z)
local c,u=a.st.hero,cR()local aj=co()if aj then return aj end
if not b6(z)or hg[z]:find('b%d')then return d(-3954)end
local aA=qi(b,z)if b.biz<aA then return d(-3955)end
if z==1 then c.stock=c.stock-2 else dW(z)end
a.pay({b.id,'biz'},'hero',aA,'goods')u.b[b.id*100+z]=(u.b[b.id*100+z]or 0)-1
end
local function fb(b)local u,F,ag=cR(),{},jL(b)if w.count(b,'market')==0 then return F end
local dd,n=gc(),a.year()for f=1,ag.cls+1 do
local z=18+a.hash(b.id*41+f*17,dd+3)%(ei-17)
for C=18,ei do
local C,C,C,aZ,au,g,C,C,fR,a7=hp(z)if a7:sub(1,1)=='k'and fR>=30 and not a7:find('h%d')and g>=200 and n>=aZ and n<=au+25 then break end
z=z>=ei and 18 or z+1
end
local iW=u.used[b.id*100+z]for C,D in ipairs(F)do iW=iW or D==z end
if not iW then F[#F+1]=z end
end
return F
end
local function zH(b,z)local C,C,C,C,C,g=hp(z);return N(1,g*(30+a.hash(z+b.id,gc())%20)//100)end
local function BI(b,z)local c,u=a.st.hero,cR()local aj=co()if aj then return aj end
local g=zH(b,z)if c.cash<g then return d(-3949)end
if aP(z)>0 then return d(-3956)end
local ab=ku(z,'H')and is(b)if not ab and fp(z)then return d(-3957)end
local Cj=a.hash(z*3+b.id,gc()+1)%100<22
a.pay('hero',{b.id,'folk'},g,'goods')u.used[b.id*100+z]=true
if Cj then return d(-3958)end
if ab then u.loc[b.id*100+z]=(u.loc[b.id*100+z]or 0)+1;return d(-3952)end
local C,C,C,C,C,C,C,C,fR=hp(z)bP(z,N(4,fR//2))return d(-3959)end
function eH.fx(an,b)a.Self.apply(an,{why='ill',town=b,unit=1,to='biz',pay='goods'})end
local function hz(z)local c,b=a.st.hero,E.town()
if aP(z)<=0 then return end
local t=jq:get(z)local at=a.T(t[1])..'. 'if z==2 then
local xA=T.by.medicine
local aj=xA.test(c)if aj then return aj end
dW(z)return xA.run(c)end
if not ku(z,'n')then return end
local an=t.fx or{}if an.food and c.food>=96 and not an.mood then return d(-3960)end
dW(z)if t.lottery then
local l=a.rnd(1000)local fZ=(l<=2 and 250 or l<=12 and 40 or l<=50 and 10 or l<=143 and 3 or 0)*40
if fZ==0 then E.fx({mood=-1});return at..aB(12+a.rnd(3))end
a.pay('world','hero',fZ,'lottery')E.fx({mood=fZ>=400 and 12 or 5})return at..a.money(fZ)..d(-3961)
end
eH.fx(an,b)at=at..a.T(t[2])..'.'if t.risk and a.rnd(100)<=t.risk[1]then eH.fx(t.risk[2],b);at=at..' '..a.T(t.risk[3])end
local fq=t.kids and a.st.fam and a.st.fam.kids
if fq and fq[1]then
for C,f in ipairs(fq)do if f.bond then f.bond=V(f.bond+t.kids,0,100)end end
at=at..d(-3962)end
if t.guide then
local bB,i,e=J.reach(c.town)for z,v in pairs(bB)do
if z~=c.town and not c.seen[z]then
if not i or v<bB[i]then i,e=z,i elseif not e or v<bB[e]then e=z end
end
end
for f=1,2 do
local o=a.st.towns[f==1 and i or e or 0]
if o then
local C,gh=w.rooms(o,c.home)local m=a.F(d(-3963),w.name(o),a.money(E.pay(o,1)),gh and a.money(gh)or d(-3964))bc({'0zz','0zz'},m)
at=at..(f==1 and d(-3966)or'; ')..m
end
end
end
return at
end
local function Ch(z)local u,m=cR(),j0(z)if not m or aP(z)<=0 then return end
if hc(z)then
u.off[z]=true
local fh,O=fS()local ef,kF=eD()if fh>ef or O>kF then u.off[z]=nil;return d(-3967)end
else
u.off[z]=nil
for f in pairs(iQ())do if f~=z and j0(f)==m then u.off[f]=true end end
if z==4 then a.st.hero.dress=100 end
end
end
function eH.pack(bE)cR().bag=N(cR().bag,bE)end
function eH.has(z)return aP(z)>0 end
eH.worn,eH.give,eH.take,eH.name=hc,bP,dW,ai
function eH.bonus(M)local j=0
for z in pairs(iQ())do
if z>=18 and aP(z)>0 then local y=jq:get(z)[M];j=j+(y==true and 1 or y or 0)end
end
return L(j,30)end
function eH.mech()return cR().mech end
a.on('week',function()local q=a.st
local c=q.hero
if not c or c.dead then return end
local u,e,b=cR(),iQ(),E.town()local dd=gc()if u.mon~=dd then u.mon,u.b,u.used=dd,{},{}end
if u.cb~=q.day//14 then u.cb,u.cs=q.day//14,{}end
local ag,ab=jL(b),is(b)local K={mood=0,stress=0,health=0,energy=0,cash=0,food=0}local gr,A=0,a.month()
local function fK(z,BL)local t=jq:get(z)local bm=not(t.hot and(A<6 or A>8))and not(t.cold and not a.winter())and not(t.hands and not(c.job and c.job.tier==1))and not(t.water and not(ag.sea or J.around(b,'w')>0))and not(ku(z,'H')and not ab)if bm then
for f,y in pairs(t.wk or K)do if t.wk then K[f]=K[f]+y end end
if t.craft and(q.day//7)%t.craft==0 then gr=gr+1 end
if t.bad and a.rnd(100)<=t.bad[1]then eH.fx(t.bad[2],b);bc(t.bad[3])end
end
if not BL then return end
local gY=t.lose
if gY and a.rnd(100)<=gY[1]and not(gY[3]and ag.cls<gY[3])and not c.jail then dW(z);bc(gY[2]);return end
local C,v,C,C,C,C,C,C,fR=hp(z)local r=(u.w[z]or(fR>0 and fR or 50))-1
u.w[z]=r
if r<=0 then
dW(z)bc(v==4 and{'0+0','0+0'}or z==65 and{'0+1','0+1'}or v==5 and{'0+2','0+2'}or{'0+3','0+3'},{t[1][1],t[1][2]})
end
end
local c2={}for z in pairs(e)do if z>=18 and aP(z)>0 and not ku(z,'n')then c2[#c2+1]=z end end
table.sort(c2)for C,z in ipairs(c2)do fK(z,true)end
if ab then
c2={}for I,j in pairs(u.loc)do if I//100==b.id and j>0 and I%100>=18 and ku(I%100,'H')and aP(I%100)==0 then c2[#c2+1]=I%100 end end
table.sort(c2)for C,z in ipairs(c2)do fK(z)end
end
eH.fx({mood=V(K.mood,-5,7),stress=V(K.stress,-7,5),health=K.health>0 and L(2,K.health)or nil,energy=V(K.energy,-8,8),food=V(K.food,0,14),cash=K.cash~=0 and K.cash or nil},b)
if gr>0 and c.skill<45 then c.skill=c.skill+L(2,gr)end
if hc(4)then c.dress=100 end
for C,y in ipairs(u.cars)do
if not(c.home and c.home.town==y.t and a.House and a.House.has('garage'))then
y.w=y.w+1
if y.w>=20 then y.w=0;y.c=N(1,y.c-1)end
end
end
end)a.on('night',function(cZ)
local q=a.st
local c=q.hero
if not c or c.dead then return end
if cZ=='street'and aP(7)>0 then E.fx({health=a.winter()and 3 or 1,mood=3,energy=15})end
local cz=c.ill
if cz and cz.days==0 and cz.sev==1 and a.winter()and(hc(17)or aP(29)>0 or aP(76)>0)and a.rnd(100)<=40 then
c.ill=nil
local j=q.news[1]if j and j[3]==E.illNews[1]then j[3],j[4]=vh[1],vh[2]end
end
end)local E6=T.by.shift.run
T.by.shift.run=function(c,b,k,h)local F=E6(c,b,k,h)local R=c.job
if R and R.tier==1 and hc(3)then c.energy=L(100,c.energy+4)end
if R and aP(5)>0 and c.shifts%12==0 and c.skill<af.tier[R.tier].top then c.skill=c.skill+1 end
if aP(6)>0 and c.shifts%3==0 then local u=cR();if u.mech<45 then u.mech=u.mech+1 end end
return F
end
local Bp=T.by.apply.run
T.by.apply.run=function(c,b,k,h)local F=Bp(c,b,k,h)
if c.tried[E.vacancyKey(b,h)]and a.rnd(100)<=eH.bonus('job')*3 then
c.tried[E.vacancyKey(b,h)]=nil
F=F..' '..d(-3972)end
return F
end
local function pA(y)return N(160,gn:get(y.m).cost*45//1000//((is(E.town())and a.House and a.House.has('garage'))and 2 or 1))end
local function kX(y)return N(120,gn:get(y.m).cost*(100+55*y.c)//1000)end
function eH.worth()local j,o=0,0;for C,y in ipairs(cR().cars)do j,o=j+kX(y),o+1 end return j,o end
local function E3()return cR().mech>=20 end
local function fe(z,ew,bJ)
if a.Games and a.Games[z]then return a.Games[z](ew,bJ)end
bJ(V(10+cR().mech+E.q(3)*8+E.q(4)*4+a.rnd(50),0,100))end
local function fk(bs)return bs<30 and 0 or bs<55 and 1 or bs<80 and 2 or 3 end
local function ly(j)local q=a.st;q.min=L(a.DAY,q.min+j)end
local gC
local function tn(b)local e,u=a.st.day//14,cR()if not(gC and gC.t==b.id and gC.b==e and gC.seed==a.st.seed)then
local ag,n,aE,bH=jL(b),a.year(),{},{}gC={t=b.id,b=e,seed=a.st.seed}for A=1,gn.n do
local o=gn:get(A)if n>=o.from and n<=o.to+22 and(o.k~='boat'or ag.sea or J.around(b,'w')>0)then aE[#aE+1]=A end
end
for f=1,ag.mart and#aE>0 and 3+ag.cls or 0 do
local A=aE[a.hash(b.id*71+f,e+91)%#aE+1]if not bH[A]then
bH[A]=true
local o=gn:get(A)local mH=n<=o.to and a.hash(b.id*73+f,e+92)%3==0 and(o.k~='car'or ag.cls>=2)local a0=mH and 10 or 2+a.hash(b.id*79+f,e+93)%8
local cj=mH and 10 or L(9,a0+a.hash(b.id*83+f,e+94)%3)gC[#gC+1]={m=A,new=mH,cond=a0,said=cj,who=a.hash(b.id+f*7,e+96)%8+1,price=N(160,o.cost*(mH and 1000 or 160+65*cj)//1000*(n>o.to and 80 or 100)//100*(89+a.hash(b.id*89+f,e+95)%27)//100)}
end
end
end
local F={}for C,D in ipairs(gC)do if u.cs[b.id*100+D.m]~=2 then F[#F+1]=D end end
return F
end
local function BH(b,D)local c,u=a.st.hero,cR()if c.cash<D.price then return a.F(d(-3973),a.money(D.price-c.cash))end
if#u.cars>=4 then return d(-3974)end
a.pay('hero',{b.id,D.new and'biz'or'folk'},D.price,'vehicle')u.cs[b.id*100+D.m]=2
u.cars[#u.cars+1]={m=D.m,c=D.cond,t=b.id,w=0}
u.car=#u.cars
bc({'0+7','0+7'},a.T(gn:get(D.m)[1])..', '..a.money(D.price))if D.said>D.cond then return a.F(d(-3976),D.said,D.cond)end
end
local function EW(k)local u,b=cR(),E.town()local y=u.cars[k]if not y or y.t~=b.id then return end
local bY=kX(y)local av=b.biz>=bY and'biz'or b.folk>=bY and'folk'if not av then return d(-3977)end
a.pay({b.id,av},'hero',bY,'vehicle')table.remove(u.cars,k)u.car=u.cars[1]and 1 or nil
return a.F(d(-658),a.money(bY))end
local function g7(y)local c,b=a.st.hero,E.town()local j=pA(y)if y.c>=9 then return d(-1524)end
if c.cash<j then return a.F(d(-3978),a.money(j))end
a.pay('hero',{b.id,'biz'},j,'repair')y.c=L(10,y.c+4)return d(-3979)end
local function ES(y)
local q,c,u=a.st,a.st.hero,cR()if y.c>=9 then return d(-1524)end
if u.fix==q.day then return d(-3980)end
if c.energy<22 then return d(-3981)end
if q.min+120>a.DAY then return d(-466)end
u.fix=q.day
ly(120)c.energy=c.energy-12
fe(gn:get(y.m).k=='car'and a.rnd(3)>1 and'motor'or'wheel',{id='fix_home',lv=u.mech},function(bs)local j=fk(bs)
y.c=V(y.c+({-1,2,4,6})[j+1],1,10)u.mech=L(100,u.mech+j)a.note(j==0 and d(-3982)or a.F(d(-3983),j,y.c))
end)end
function eH.unable(o)if not o then local y=mg();o=y and gn:get(y.m)end
if not o then return end
local c0,c=a.BodyParts,a.st.hero
if o.k=='car'then return c0.able(c,'drive')end
if o.k=='cart'and o.kg<=10 then return c0.able(c,'cycle')end
return c0.able(c,'see')
end
function eH.ride(by)local u,y=cR(),mg()if not y then return end
local o=gn:get(y.m)if eH.unable(o)then return end
if o.k=='boat'and by then
for f=1,2 do local p=a.st.towns[by[f]];if w.count(p,'fishery')+w.count(p,'port')==0 and J.around(p,'w')==0 then return end end
end
return{id='own',name=o[1],per=o.per,add=10,fare=o.fare,tire=o.tire,own=u.car}end
local vg={cond='c',fuel='fuel',town='t'}function eH.vehicle()local y=mg()if not y then return end
local o=gn:get(y.m)return setmetatable({},{__index=function(C,f)
if f=='cond'then return y.c elseif f=='town'then return y.t elseif f=='kind'then return o.k elseif f=='name'then return o[1]elseif f=='tank'then return o.k=='car'and 20 or nil elseif f=='fuel'then return o.k=='car'and(y.fuel or 20)or nil end
end,__newindex=function(C,f,h)if vg[f]then y[vg[f]]=h end end})
end
local function EC(e,by,au,aR,ac)local A=eH.ride(by)if not A then return end
local aF,c7=J.leg(by,A)if a.Road and gn:get(mg().m).k~='boat'then
table.insert(e,ac or#e+1,{'b',aR..a.T(A.name),function()a.Road.start('ride',au)end,a.span(aF)})
return
end
local i,h=T.by.go,{to=au,mode=A}table.insert(e,ac or#e+1,{'b',aR..a.T(A.name),function()local ae=T.run(i,nil,h)if a.st.hero.dead then a.forget();s.home('dead')elseif ae then
local o=E.town().cells[1]if a.Map then a.Map.pin,a.Map.center=o,o end
s.home('map')end
end,a.span(aF)..(c7>0 and' · '..a.money(c7)or''),T.can(i,nil,h)})end
function eH.fixCost()local y=mg();return y and pA(y)end
local sI=T.by.go.run
T.by.go.run=function(c,b,k,h)local Cl=c.energy
local F=sI(c,b,k,h)local A=h.mode
if A.id=='foot'and aP(28)>0 then c.energy=c.energy+(Cl-c.energy)*15//100 end
local y=A.own and cR().cars[A.own]if y then
y.t,y.w=c.town,y.w+1
local o=gn:get(y.m)local vU=o.brk==0 and o.k=='cart'if a.rnd(100)<=(vU and 12-y.c or o.brk*(13-y.c)//10)then am.push('th_break',{s=a.rnd(vU and 2 or 4),p=pA(y)})end
end
return F
end
am.def('th_break',{t={'0+G','0+G'},x=function(i)return aB(8+i.s)..(i.tried and' '..d(-3985)or'')end,o={{function(i)return i.s<=2 and d(-3986)or d(-3987)end,
function(i)local u=cR()fe(i.s<=2 and'wheel'or'motor',{id='fix_way',lv=u.mech},function(bs)local j=fk(bs)local at
if j==0 and i.s>2 and dW(9)then j=1;at=d(-3988)end
local aF=({40,35,25,15})[j+1]ly(aF)E.fx({energy=-5})if j>0 then
u.mech=L(100,u.mech+j)at=(at or'')..a.F(d(-3989),j,aF)else
at=d(-3990)
am.push('th_break',{s=i.s,p=i.p,tried=true})end
local t=a.st.scenes and a.st.scenes[1]if t and t.id=='th_break'then t.out=at else a.note(at)end
end)return false
end,can=function(i)if i.tried then return d(-3985)end end},
{function(i)return a.F(d(-3991),a.money(i.p))end,function(i)a.pay('hero',{a.st.hero.town,'biz'},i.p,'repair')ly(50)return d(-3992)
end,can=function(i)if a.st.hero.cash<i.p then return a.F(d(-3993),a.money(i.p))end end},{{'0+Q','0+Q'},function()
ly(150)return d(-3995)
end}}})local function cj(at)if at then a.note(at)end end
local function jh(n,c)s.round(8,n,464,c,10)end
local function tM(n,m,j,hm)local h=464-s.width(m,j);if hm then s.bold(h,n,m,j)else s.text(h,n,m,j)end end
local function kP(h,n,m,r)s.text(h,n,m,s.width(m,16)>r and 14 or 16)end
local function E5(b,z,n,gQ)local t=jq:get(z)local aS,aH=cN(b,z)local C,C,C,C,C,C,fh,O,fR,a7=hp(z)local qm,b2=bo(b,z),b6(z)local bw,bE=a7:sub(1,1)=='n',a7:find('b%d')jh(n,88)s.bold(16,n+5,a.T(t[1]),20)tM(n+7,iV(fh)..d(-3996)..iV(O)..d(-3997)..(z>=18 and(aS*5<=aH*4 and d(-3998)or aS*4>=aH*5 and d(-3999))or''),16)
if t[2]then kP(16,n+30,a.T(t[2]),446)end
local r=b2 and fR>0 and cR().w[z]s.text(16,n+58,(qm>0 and qm..d(-4000)or'')..(r and d(-4001)..r or b2 and(hc(z)and d(-4002)or d(-4003))or''),16)if b2 and(bw or z==2)then s.btn(138,n+44,100,40,d(-4004),function()cj(hz(z))end)
elseif qm>0 and not bE and not bw and z>1 and not gQ and is(b)then s.btn(138,n+44,100,40,d(-4005),function()cj(nv(b,z,true))end)end
if gQ then return end
if b2 and not bE then s.btn(241,n+44,114,40,d(-4006)..a.money(qi(b,z)),function()cj(ET(b,z))end)end
if qm>0 then s.btn(358,n+44,112,40,d(-4007)..a.money(aS),function()cj(nv(b,z))end,true)end
end
local function FR(b,z,n,gQ)local t=jq:get(z)jh(n,88)s.bold(16,n+5,a.T(t[1]),20)tM(n+7,d(-4008)..a.money((cN(b,z))),16)
kP(16,n+30,a.T(t[2]),446)s.text(16,n+58,d(-4009),16)if not gQ then s.btn(344,n+44,126,40,d(-4007)..a.money(zH(b,z)),function()cj(BI(b,z))end,true)end
end
ar.shop=function()
local b=E.town()local ag,u=jL(b),cR()local Q,j={},{0,0,0,0,0,0,0,0}for z=1,ei do
if bo(b,z)>0 or b6(z)then
local v=hg[z]:byte(1)-48
j[v]=j[v]+1
if v==mk then Q[#Q+1]=z end
end
end
local kO=fb(b)j[8]=#kO
if mk==8 then Q=kO end
local fh,O=fS()local ef,kF=eD()local gQ=co()local e={{'h',ag.goods and d(-4010)or d(-4011)},{'s',d(-4012)..iV(fh)..'/'..iV(ef)..d(-4013)..iV(O)..'/'..iV(kF)..d(-4014)..a.money(b.biz)},
{'img',94,function(C,C,n)for f=1,8 do s.btn(8+(f-1)%4*117,n+(f-1)//4*45,113,41,a.T(uH[f])..' '..j[f],function()mk=f;s.page=1 end,nil,f==mk)end
end}}if gQ then e[#e+1]={'s',gQ}end
if#Q==0 then
e[#e+1]={'t',d(-4015)}
end
for C,z in ipairs(Q)do
e[#e+1]={'img',93,function(C,C,n)if mk==8 then FR(b,z,n,gQ)else E5(b,z,n,gQ)end end}end
return e
end
ar.bag=function()local b=E.town()local u,t2,ag=cR(),iQ(),jL(b)local fh,O=fS()local ef,kF=eD()
local e={{'h',aB(16+u.bag)},{'bar',d(-4016)..iV(ef)..d(-4017),fh*100//ef,iV(fh)},{'bar',d(-4018)..iV(kF)..d(-4019),O*100//kF,iV(O)},{'gap',6}}a.Archive.rows(e)local c2={}for z in pairs(t2)do if hg[z]and aP(z)>0 then c2[#c2+1]=z end end
table.sort(c2,function(h,n)local g,p=hc(h),hc(n);if g~=p then return g end;return h<n end)if#c2==0 then e[#e+1]={'t',d(-4020)}end
for C,z in ipairs(c2)do
e[#e+1]={'img',72,function(C,C,n)
local t,bm,p=jq:get(z),hc(z),aP(z)local r=u.w[z]local aD=(ku(z,'n')or z==2)and d(-4004)or j0(z)and(bm and d(-4021)or d(-4022))jh(n,66)s.bold(18,n+6,(bm and d(-4023)or'')..a.T(t[1])..(p>1 and' x'..p or''),20)
local m=(r and d(-4024)..r..(t[2]and' · 'or'')or'')..(t[2]and a.T(t[2])or'')for f,aI in ipairs(s.wrap(m,14,aD and 312 or 440))do if f<=2 then s.text(18,n+14+f*16,aI,14)end end
if aD then s.btn(338,n+9,128,48,aD,function()if j0(z)then cj(Ch(z))else cj(hz(z))end end)end
end}end
e[#e+1]={'gap',6}if ag.food or ag.goods then e[#e+1]={'b',ag.goods and d(-4010)or d(-4011),s.link('shop')}end
e[#e+1]={'b',d(-4025),s.link('th_store'),nil,not is(b)and d(-462)or nil}
e[#e+1]={'b',d(-4026),s.link('garage')}return e
end
ar.th_store=function()local b=E.town()local u,t2=cR(),iQ()local e={{'h',d(-4025)}}if not is(b)then e[#e+1]={'t',d(-462)};return e end
local c2={}for I,j in pairs(u.loc)do if I//100==b.id and j>0 then c2[#c2+1]=I%100 end end
table.sort(c2)for C,z in ipairs(c2)do
local I=b.id*100+z
e[#e+1]={'b',d(-4027)..ai(z)..' x'..u.loc[I],function()if z==7 and aP(7)>0 then return cj(d(-3951))end
if fp(z)then return cj(d(-3957))end
u.loc[I]=u.loc[I]>1 and u.loc[I]-1 or nil
bP(z)end}end
c2={}for z in pairs(t2)do if hg[z]and aP(z)>(hc(z)and 1 or 0)then c2[#c2+1]=z end end
table.sort(c2)
if#c2>0 then e[#e+1]={'gap',8}end
for C,z in ipairs(c2)do
e[#e+1]={'b',d(-4028)..ai(z),function()local r=u.w[z]if dW(z)then u.loc[b.id*100+z]=(u.loc[b.id*100+z]or 0)+1;if aP(z)==0 then u.w[z]=nil elseif r then u.w[z]=r end end
end}end
if#e==1 then e[#e+1]={'t',d(-4020)}end
return e
end
local function C0(pH,o,h,n)local r,k=o.w,o.i
for f=1,#r,2 do
local a9,l=h+r[f],r[f+1]local p=l*7//10
pH:polyline({a9-l,n,a9-p,n-p,a9,n-l,a9+p,n-p,a9+l,n,a9+p,n+p,a9,n+l,a9-p,n+p,a9-l,n})
s.fill(a9-1,n-1,3,3)end
for C,m in ipairs(o.s)do
local g={}for f=1,#m,2 do g[f],g[f+1]=h+m[f],n+m[f+1]end
pH:polyline(g)end
for f=1,#k,4 do s.fill(h+k[f],n+k[f+1],k[f+2],k[f+3])end
end
ar.cars=function()local b,c=E.town(),a.st.hero
local u,Q=cR(),tn(b)
local e={{'h',d(-4029)},{'s',d(-4030)}}if#Q==0 then e[#e+1]={'t',d(-4031)}end
for C,D in ipairs(Q)do
e[#e+1]={'img',138,function(pH,C,n)local o=gn:get(D.m)local I=b.id*100+D.m
local i7=D.new or E3()or u.cs[I]==1
jh(n,132)C0(pH,o,20,n+56)s.bold(108,n+8,a.T(o[1]),20)tM(n+8,a.money(D.price),20,true)s.text(108,n+34,D.new and d(-4032)or i7 and d(-4033)..D.cond..'/10'or d(-4034)..D.said..'/10',17)
kP(108,n+56,a.T(o[2])..(D.new and''or' · '..aB(D.who)),356)s.text(18,n+80,d(-4035)..o.kg..d(-4017),16)s.text(18,n+102,d(-4036).. 60//o.per..d(-4037),16)if not i7 then
s.btn(236,n+80,112,46,d(-4038)..a.money(120),function()
if c.cash<120 then return cj(a.F(d(-3978),a.money(120)))end
a.pay('hero',{b.id,'biz'},120,'repair')u.cs[I]=1
cj(D.cond<D.said and a.F(d(-4039),D.cond)or d(-4040))
end)end
s.btn(352,n+80,112,46,d(-4041),function()s.ask(table.unpack({d(-4042)..a.T(o[1])..'?',a.F(d(-4043),a.money(D.price),i7 and D.cond or D.said,i7 and''or d(-4044),a.money(c.cash)),
d(-4041),function()local aj=BH(b,D);if u.cs[I]==2 then s.go('garage')end;return aj end}))end,true)end}end
return e
end
ar.garage=function()local b,c=E.town(),a.st.hero
local u,ag=cR(),jL(b)local e={{'h',d(-4026)}}if u.mech>0 then e[#e+1]={'r',d(-4045),u.mech}end
local bn
for k,y in ipairs(u.cars)do
local ac=y.t==b.id
bn=bn or ac
e[#e+1]={'img',ac and 168 or 70,function(C,C,n)local o=gn:get(y.m)jh(n,ac and 162 or 64)s.bold(16,n+7,a.T(o[1])..(k==u.car and d(-4046)or''),20)s.text(16,n+33,d(-4047)..y.c..'/10'..d(-4048)..o.kg..d(-4017)..(ac and''or' · '..w.name(a.st.towns[y.t])),17)
if not ac then return end
local h,bl=14,n+56
local function cb(aR,a5)s.btn(h,bl,148,46,aR,a5);h=h+152;if h>400 then h,bl=14,bl+52 end end
if y.c<9 then
if ag.made then cb(d(-4049)..a.money(pA(y)),function()cj(g7(y))end)end
if o.k~='boat'then cb(d(-4050),function()cj(ES(y))end)
elseif aP(9)>0 then cb(d(-4051),function()dW(9);y.c=L(10,y.c+3)end)end
end
if k~=u.car then cb(d(-4052),function()u.car=k end)end
cb(d(-4006)..a.money(kX(y)),function()s.ask(table.unpack({d(-4053)..a.T(o[1])..'?',a.F(d(-4054),a.money(kX(y))),d(-823),function()return EW(k)end}))
end)end}end
if not bn then e[#e+1]={'t',d(-4055)}end
if bn then
for C,l in ipairs(J.roadsOf(b.id))do
local au=l[1]==b.id and l[2]or l[1]
EC(e,l,au,w.name(a.st.towns[au])..': ')end
end
e[#e+1]={'b',d(-4029),s.link('cars'),nil,not ag.mart and d(-461)or nil}return e
end
s.dealsMore[#s.dealsMore+1]={{'0-O','0-O'},'bag'}
s.dealsMore[#s.dealsMore+1]={{'0+g','0+g'},'shop',function()local ag=jL(E.town());return ag.food or ag.goods end}s.spotMore[#s.spotMore+1]=function(e,b,k)local f=w.at(b,k)if not f or not w.isOpen(b,k)or b.id~=a.st.hero.town then return end
local e1=f.tags or''
local v=e1:find('goods',1,true)and 2 or e1:find('food',1,true)and 1 or(e1:find('medicine',1,true)or e1:find('heal1',1,true))and 5
if v then e[#e+1]={'b',a.T(uH[v])..d(-4057),function()mk=v;s.go('shop')end}end
if f.id=='market'or f.id=='paper'then e[#e+1]={'b',d(-4029),s.link('cars')}end
if f.id=='workshop'and cR().cars[1]then e[#e+1]={'b',d(-4026),s.link('garage')}end
end
s.personMore[#s.personMore+1]=function(e,g)local c=a.st.hero
if not g.rel or g.town~=c.town or c.things==nil then return end
local j=0
for z in pairs(c.things)do
if j<4 and hg[z]and aP(z)>(hc(z)and 1 or 0)and ku(z,'g')then
j=j+1
e[#e+1]={'b',d(-4058)..ai(z),function()local t=jq:get(z)local cT=g.tr or a.Talk and a.Talk.temper(g)or 1
local C,C,C,C,C,al=hp(z)local ep=t.like and t.like:find(tostring(cT),1,true)and 2 or(z+cT)%5==0 and 0 or 1
local v=ep==0 and-2 or(ep==2 and 10 or 5)+L(ep*3,al//80)dW(z)g.giftDay=a.st.day
g.rel=V(g.rel+v,0,100)if g.mate and g.love and v>0 then g.love=V(g.love+v//2,0,100)end
cj(a.F(d(-4059),a.T(t[1]),(v>0 and'+'or'')..v))
end,nil,a.st.day-(g.giftDay or-99)<7 and d(-2512)or nil}end
end
end
end

end}
