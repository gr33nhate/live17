return{function()
do
local a=Sim
local d,af,J,w,E,T,s,_,am=a.L,a.K,a.W,a.Town,a.Hero,a.A,a.U,a.People,a.Scene
local as=s.screens
local V,N,L=a.clamp,math.max,math.min
local P=a.Story and a.Story.RATE or 40
local gp={}a.Talk=gp
local function G(y)return d(y[1],y[2])end
local function cj(n)return(n:gsub('%$(%d+)',function(k)return a.money(tonumber(k)*P)end))end
local U={}local function jd()local q=a.st
if not q.talk then q.talk={seen={},owed={},used={},reqDay=-40,reqTpl=0,palNext=q.day+90}end
return q.talk
end
local ak=a.data(515,0,62,"|hello:01|work:02|town:03|gossip:04|complain:05|praise:06|bad:07|joke:08|laugh:09|silence:0A|life1:0B|life2:0C|life3:0D|life4:0E|life5:0F|ask1:0G|ask2:0H|ask3:0I|ask4:0J|ask5:0K|ask6:0L|ask7:0M|ask8:0N|ask9:0O|ask10:0P|ask11:0Q|ask12:0R|ask13:0S|ask14:0T|ask15:0U|ask16:0V|ask17:0W|ask18:0X|ask19:0Y|ask20:0Z|ask21:0a|ask22:0b|req1:0c|req2:0d|req3:0e|req4:0f|req5:0g|req6:0h|trait:0i|lesson:0j|lunch:0k|gave:0l|gifts:0m|topic:0n|mood:0o|p_money:0p|p_home:0q|p_alibi:0r|p_wed:0s|p_drink:0t|p_blood:0u|p_bet:0v|p_fish:0w|p_word:0x|p_repay:0y|p_late:0z|look:0+")local Ao={[11]='alone',[12]='boss',[16]='autumn',[21]='poor',[22]='kids'}local AL={work='232212',town='213123',life='323022',joke='212132',gossip='103023',complain='322201',advice='232213',praise='212031'}
local rI={0,18,32,46,60}local u5={work=2,town=3,gossip=4,complain=5,praise=6,life=7}function gp.tier(h3)if h3>=80 then return d(-2492)elseif h3>=55 then return d(-2493)elseif h3>=30 then return d(-2494)elseif h3>=12 then return d(-2495)end
return d(-2496)end
local function m9(g)return g.tr or a.hash(g.n or 1,g.s or 1,(g.f and 1 or 2)+(g.name and#g.name[1]or 0),29)%6+1 end
local function tu(g)local l=a.hash(a.st.seed,a.st.day,(g.n or 1)*31+(g.s or 1),77)%10+1;return l<=3 and 1 or l<=7 and 2 or l<=8 and 3 or 4 end
gp.temper,gp.moodOf=m9,tu
local function wQ(g)local i=_.pairs(g);return(G(i):match('^%S+'))or''end
local function lL(g,i)i=i or{};i.pf,i.pn,i.ps,i.nm=g.f and true or false,g.n or 1,g.s or 1,g.name and g.name[2]or nil;return i end
local function d3(i)
for C,p in ipairs(a.st.hero.pp)do
if(p.f and true or false)==i.pf and(p.n or 1)==i.pn and(p.s or 1)==i.ps and(p.name and p.name[2]or nil)==i.nm then return p end
end
end
local function EE(i)return _.pairs(d3(i)or{f=i.pf,n=i.pn,s=i.ps})end
local function iy(i)local g=d3(i);if g then return _.name(g)end;local h,m=EE(i);return G(h)..' '..G(m)end
local function bn(g)if g.town~=a.st.hero.town then return d(-728)end end
local function f_(b,R)for z in R:gmatch('%a+')do if w.count(b,z)>0 then return a.T(af.list[af.by[z]].name)end end
end
local function vN(g)local c,b=a.st.hero,a.st.towns[g.town]local r,C,B=w.labour(b)local A,bD,be,h3,S,xX=a.month(),w.pop(b),g.age,g.rel,c.job,a.st.min
local h={h=c,t=b,m=A,winter=A==12 or A<=2,summer=A>=6 and A<=8,autumn=A>=9 and A<=11,spring=A>=3 and A<=5,
hot=A==7 or A==8,evening=xX>=720,morning=xX<300,job=S and true,idle=not S,mayor=c.mayor==b.id,ill=c.ill and true,tired=c.energy<30,rich=c.cash>=800*P,poor=c.cash<12*P,plant=f_(b,'plant factory mine')and true,small=bD<150,large=bD>=1500,crisis=r-B>r//10,boom=B>r,
old=be>=50,young=be<32,friend=h3>=55,new=h3<15,warm=h3>=30,jail=c.traits and c.traits.record,elder=E.age()>=55,modern=a.year()>=1990,past=a.year()<1960,colleague=S and S.town==g.town and S.plot==g.work}h.cold=h.winter
for C,p in ipairs(c.pp)do if p.mate then h.family=true end end
h.alone=not h.family
local x=a.st.fam
h.kids=x and type(x.kids)=='table'and#x.kids>0
for j=1,#b.plots do
local p=b.plots[j]if p&63>0 and w.ownerOf(p)==2 and af.list[p&63].jobs>0 then h.boss=true;break end
end
return h
end
local function p9(b)local y=a.Civic and a.Civic.mayor and a.Civic.mayor(b)
if type(y)=='table'then y=(y.n or y.name)and _.name(y)or G(y)end
if type(y)~='string'or y==''then y=_.name({f=false,n=a.hash(a.st.seed,b.id,5)%12+1,s=a.hash(a.st.seed,b.id,6)%16+1})end
return(y:match('%S+$'))end
local function cV(y,g)local n=type(y)=='table'and cj(G(y))or y
local c,b=a.st.hero,a.st.towns[g.town]if n:find('{o}',1,true)then
local R={}for C,p in ipairs(c.pp)do if p~=g and p.town==g.town then R[#R+1]=p end end
local D=R[1]and R[a.hash(a.st.day,#n,g.n or 1)%#R+1]U.other=D
local ah=D and wQ(D)or d(-2497)
n=n:gsub('{o} {([^{}|]*)|([^{}|]*)}',function(i,e)return'{o} '..(D and D.f and e or i)end):gsub('{o}',function()return ah end)end
n=n:gsub('{(%a)}',function(o)if o=='h'then return(E.name():match('^%S+'))elseif o=='n'then return _.name(g)elseif o=='c'then return w.name(b)
elseif o=='m'then return p9(b)elseif o=='r'then return g.work>0 and w.isOpen(b,g.work)and a.T(w.at(b,g.work).name)or d(-919)elseif o=='p'then return f_(b,'plant factory mine')or''elseif o=='w'then
local l=J.roadsOf(b.id)local p=l[1]and l[a.hash(a.st.day,g.s or 1,3)%#l+1]
return p and w.name(a.st.towns[p[1]==b.id and p[2]or p[1]])or d(-2498)end
end)return(n:gsub('{([^{}|]*)|([^{}|]*)}',g.f and'%2'or'%1'):gsub('<([^<>|]*)|([^<>|]*)>',c.sex==2 and'%2'or'%1'))end
gp.fill=cV
local function bC(dW,z,g,h,cR)
local bE=z and jd().seen
local cJ,de={},{}for j,p in ipairs(dW)do
local oN=type(p[1])=='table'local o,jX=oN and p[2],oN and p[3]if not(o and not h[o])and not(jX and jX~=cR)then
local ay=false
if bE then for C,n in ipairs(bE)do if n==z*100+j then ay=true;break end end end
de[#de+1]=j
if not ay then cJ[#cJ+1]=j;if o or jX then cJ[#cJ+1]=j end end
end
end
local O=#cJ>0 and cJ or de
if#O==0 then return''end
local j=O[bE and a.rnd(#O)or a.hash(a.st.day,g.n or 1,g.s or 1,g.rel)%#O+1]if bE then
bE[#bE+1]=z*100+j
if#bE>60 then table.remove(bE,1)end
end
local p=dW[j]return cV(type(p[1])=='table'and p[1]or p,g)end
local function BD(g,h)local c,b=h.h,h.t
local O={}if c.ill then O[#O+1]=d(-2499)end
if c.mood<40 then O[#O+1]=d(-2500)end
if c.energy<30 then O[#O+1]=d(-2501)end
if not a.Hero.works(c)then O[#O+1]=d(-2502)end
if h.m>=9 and(c.dress or 0)==0 then O[#O+1]=d(-2503)end
if not c.home then O[#O+1]=d(-2504)end
if c.cash>600*P and not h.boss then O[#O+1]=d(-2505)end
if c.job and not c.hasRec then O[#O+1]=d(-2506)end
local bw=E.rumour(b)if not bw then local l=J.roadsOf(b.id)[1];bw=l and a.st.towns[l[1]==b.id and l[2]or l[1]]end
if bw then
local aA,ht=a.money(E.pay(bw,1)),f_(bw,'plant factory mine sawmill workshop')O[#O+1]=ht and a.F(d(-2507),w.name(bw),aA,a.lower(ht))
or a.F(d(-2508),w.name(bw),aA)end
if#O==0 then return d(-2097)end
return O[a.rnd(#O)]end
local function zz(g)return 35+(g.rel>=55 and 10 or 0)+(m9(g)==2 and 10 or 0)end
local function w1()local t=ak:get('gifts');return t[U.gift or 1]or t[1]end
local function oD(z)return function(c,b,j,g)if not g or not g.rel then return d(-2509)end
local aj=bn(g)if aj then return aj end
if z=='lesson'then
if g.work==0 or not w.isOpen(b,g.work)then return d(-739)end
if g.rel<12 then return d(-736)end
if c.learnDay==a.st.day then return d(-2510)end
if c.skill>=zz(g)then return d(-2511)end
elseif z=='present'and a.st.day-(g.giftDay or-99)<7 then return d(-2512)end
end
end
local function dh(z)return function(c,b,j,g)local Y=a.st.day
if z=='lesson'then
c.learnDay=Y
a.School.lesson(c,g)c.skill=L(zz(g),c.skill+(g.rel>=55 and 2 or 1))if g.last~=Y then g.rel=V(g.rel+5,0,100);g.last=Y end
return a.F(d(-2513),c.skill)..cV(ak:get('lesson')[Y%4+1],g)
elseif z=='present'then
local t,cR=w1(),m9(g)local eu=t[3]:find(tostring(cR),1,true)and 2 or((U.gift or 1)+cR)%5==0 and 0 or 1
local k=eu==0 and-2 or t[eu==2 and 4 or 5]g.giftDay=Y
g.rel=V(g.rel+k,0,100)if g.mate and g.love and k>0 then g.love=V(g.love+k//2,0,100)end
return cV(ak:get('gave')[eu+1],g)..' '..a.F(d(-2514),(k>0 and'+'or'')..k)end
return a.F(d(-731),_.name(g))end
end
local function aD(z,ah,b)b.id,b.cat,b.name,b.test,b.run=z,'people',ah,oD(z),dh(z)
b.mins,b.cost,b.tire,b.from,b.to=b.mins or 0,b.cost or 0,b.tire or 0,0,a.DAY+1
T.list[#T.list+1]=b;T.by[z]=b
end
aD('chat',{'0dJ','0dJ'},{mins=30,tire=3})aD('lesson',{'0dK','0dK'},{mins=60,tire=7})aD('present',{'0dL','0dL'},{tag='goods',mins=30,cost=function()return w1()[2]*P end})
function gp.open(g)U.p,U.ru,U.said,U.note,U.ask,U.mode,U.other=g,a.ru,nil,nil,nil,nil,nil
U.line=bC(ak:get('hello'),nil,g,vN(g))if(g.rel or 0)<40 and not g.kin then
for C,O in ipairs(ak:get('look'))do if a.Self.is(O[1])then U.said=cV(O[2],g);break end end
end
end
local function sA(an,g)local c,b=a.st.hero,a.st.towns[g.town]a.Self.apply(an,{as={satiety='food',craft='_'},why='tired',town=b,who=g,pay='gift'})if an.craft and c.skill<30 then c.skill=c.skill+1 end
end
local function ES(g,h)local bE,O=jd().seen,{}
for j=1,22 do
local o=Ao[j]if not o or h[o]then
local ay=false
for C,n in ipairs(bE)do ay=ay or n==2000+j end
if not ay then O[#O+1]=j end
end
end
if#O==0 then return end
local j=O[a.rnd(#O)]bE[#bE+1]=2000+j
if#bE>60 then table.remove(bE,1)end
U.ask,U.askText=j,cV(ak:get('ask'..j)[1],g)
end
function gp.say(g,eS)local q=a.st
local c2=g.last~=q.day
local hI=g.rel
local ac,aN=T.run(T.by[c2 and'talk'or'chat'],nil,g)a.said=nil
U.said,U.note,U.ask,U.other=nil,nil,nil,nil
if not ac then U.line=aN;return false end
local bW=g.rel-hI
g.rel=hI
local cR,jc=m9(g),tu(g)local eu=AL[eS]:byte(cR)-48
if g.topic==eS and eu>0 then eu=eu-1 end
g.topic=eS
if eS=='complain'and jc==4 then eu=3 elseif jc==4 and eu>1 then eu=eu-1 elseif jc==1 and eu==1 then eu=2 end
local aH,c7=eu==0 and-2 or 1+eu*3,5
local h=vN(g)if eS=='joke'then
local pR=a.rnd(100)<=50+E.q(5)*6+eu*9
U.said=bC(ak:get('joke'),7,g,h)U.line=bC(ak:get(pR and'laugh'or'silence'),pR and 8 or 9,g,h)aH=pR and 6+eu*2 or(jc==4 or eu==1)and-2 or 1
c7=pR and 10 or-3
elseif eS=='life'then
local k=g.known or 0
if k<5 and hI>=rI[k+1]and(eu>0 or hI>=25)then
local gH=ak:get('life'..k+1)g.known=k+1
U.line=cV(gH[a.hash(g.n or 1,g.s or 1,40+k)%#gH+1],g)aH=9
elseif k>=5 then U.line=d(-2518);aH=4
else U.line=bC(ak:get('bad').life,15,g,h);aH=k==0 and 1 or 2 end
c7=4
elseif eS=='advice'then U.line=BD(g,h);c7=3
elseif eu==0 then U.line=bC(ak:get('bad')[eS],u5[eS]+8,g,h);c7=-1
else
U.line=bC(ak:get(eS),u5[eS],g,h,cR)if eS=='complain'then c7=6 end
end
E.fx({mood=c2 and c7-4 or c7>0 and c7//2 or c7})if aH<0 then g.rel=V(hI+aH,0,100)elseif c2 then g.rel=V(hI+N(1,(aH+bW-4)*a.Self.lean()//100),0,100)else U.note=d(-2519)end
if eS=='gossip'and eu>0 and U.other and a.rnd(8)==1 then
local D=U.other
D.rel=N(0,D.rel-3)U.said=a.F(d(-2520),wQ(D))end
U.other=nil
if a.rnd(5)<=2 and g.askDay~=q.day then g.askDay=q.day;ES(g,h)end
return true
end
function gp.answer(g,f)local p=U.ask and ak:get('ask'..U.ask)local i=p and p[2][f]if not i then return false end
local c,an=a.st.hero,i[4]if an and(an.cash or 0)<0 and c.cash<-an.cash*P then U.note=d(-226);return false end
local k,cR=i[2],tostring(m9(g))if i[5]and i[5]:find(cR,1,true)then k=k+3 end
if i[6]and i[6]:find(cR,1,true)then k=k-4 end
g.rel=V(g.rel+k,0,100)if an then sA(an,g)end
U.said,U.note,U.ask=nil,nil,nil
U.line=cV(i[3],g)..' '..a.F(d(-2514),(k>0 and'+'or'')..k)
return true
end
local function jP(z,g,DM)local ac,at=T.run(T.by[z],nil,g)a.said=nil
U.said,U.note,U.ask=nil,nil,nil
if a.st.hero.dead then a.forget();s.home('dead');return end
U.line=ac and DM and G(ak:get('lunch')[a.st.day%4+1])or at
if ac and z=='stay'then a.save();a.said=at;s.home('hero')end
return ac
end
local function hK(g)return{'img',142,function(t,h,m)local jc=tu(g)s.round(h-8,m,116,132)if a.Face then a.Face.who(t,h-5,m+7,1.1,g,jc==1 and 1 or jc==4 and 2 or nil)end
local a9,bj=h+118,330
local ah=_.name(g)if s.width(ah,22)<=bj then s.bold(a9,m-2,ah,22)else s.bold(a9,m,s.wrap(ah,18,bj)[1],18)end
s.text(a9,m+28,gp.tier(g.rel),18)local k=g.rel..'/100's.text(a9+bj-s.width(k,17),m+29,k,17)t:rect(a9,m+54,bj,12)if g.rel>0 then s.fill(a9+2,m+56,(bj-4)*V(g.rel,0,100)//100,8)end
local aw=(g.kin==1 and d(-2521)or g.kin==2 and d(-2522)or G(ak:get('trait')[m9(g)]))..a.F(d(-2523),g.age)
s.text(a9,m+72,s.wrap(aw,17,bj)[1],17)s.text(a9,m+95,d(-2524)..G(ak:get('mood')[jc]),17)s.text(a9,m+117,a.F(d(-2525),g.known or 0),16)end}end
local function kX(i)local F={}local al=T.costOf(i,E.town(),0)
if T.start(i)>a.st.min then F[#F+1]=d(-786)..a.clock(T.start(i))end
if i.mins>0 then F[#F+1]=a.span(i.mins)end
if al>0 then F[#F+1]=a.money(al)end
return#F>0 and table.concat(F,' · ')or nil
end
local function f6(g)if type(g)=='table'and g.rel then for C,p in ipairs(a.st.hero.pp)do if p==g then return end end end
return{{'h',d(-985)},{'t',d(-2526)},{'b',d(-772),function()s.back()end}}end
local function x4(e)e[#e+1]={'b',d(-2527),function()U.mode=nil end};return e end
as.people=function()local c,b=a.st.hero,E.town()local e={{'h',d(-985)}}if#c.pp==0 then e[#e+1]={'t',d(-2528)}end
for C,g in ipairs(c.pp)do
e[#e+1]={'b',_.name(g),function()s.go('person',g)end,(g.town~=b.id and w.name(a.st.towns[g.town])..' · 'or'')..gp.tier(g.rel)..' · '..g.rel}end
local A=a.st.talk
if A and#A.owed>0 then
e[#e+1]={'gap',6}for C,D in ipairs(A.owed)do e[#e+1]={'r',d(-2529),iy(D)..': '..a.money(D.full)}end
end
e[#e+1]={'s',d(-2530)}return e
end
as.person=function(g)local e=f6(g)if e then return e end
e={hK(g)}if a.said then e[#e+1]={'note',a.said}end
e[#e+1]={'t',_.about(g)}
a.Pulse.about(e,g)e[#e+1]={'b',d(-2531),function()gp.open(g);s.go('talk',g)end,nil,bn(g)}for z in('treat stay repay letter'):gmatch('%a+')do
local i=T.by[z]local aj,M=T.can(i,nil,g)if not aj or M~='other'then
e[#e+1]={'b',a.T(i.name),function()
local ac=T.run(i,nil,g)if a.st.hero.dead then a.forget();s.home('dead')elseif ac and z=='stay'then a.save();s.home('hero')end
end,kX(i),aj}end
end
for C,a6 in ipairs(s.personMore)do a6(e,g)end
return e
end
as.talk=function(g)local e=f6(g)if e then return e end
if U.p~=g or U.ru~=a.ru then gp.open(g)end
local c=a.st.hero
e={hK(g)}if U.said then e[#e+1]={'s',U.said}end
if U.line and U.line~=''then e[#e+1]={'t',U.line}end
if U.note then e[#e+1]={'s',U.note}end
if U.ask then
e[#e+1]={'gap',6}e[#e+1]={'t',U.askText}for f,i in ipairs(ak:get('ask'..U.ask)[2])do e[#e+1]={'b',cj(G(i[1])),function()gp.answer(g,f)end}end
e[#e+1]={'b',d(-2532),function()U.ask,U.note=nil,nil end}return e
end
if U.mode=='gift'then
e[#e+1]={'s',d(-2533)}if not w.has(E.town(),'goods')then
e[#e+1]={'t',d(-2534)}
else
for f,t in ipairs(ak:get('gifts'))do
U.gift=f
e[#e+1]={'b',G(t[1]),function()U.gift=f;if jP('present',g)then U.mode=nil end end,a.money(t[2]*P),(T.can(T.by.present,nil,g))}end
end
return x4(e)end
if U.mode=='help'then
e[#e+1]={'s',d(-2535)}
for z in('tip stay borrow'):gmatch('%a+')do
local i=T.by[z]e[#e+1]={'b',a.T(i.name),function()jP(z,g)end,kX(i),(T.can(i,nil,g))}end
local aj=a.st.day-(g.helpDay or-99)<14 and d(-2536)
or c.hasRec and d(-2537)or nil
e[#e+1]={'b',d(-2538),function()g.helpDay=a.st.day;c.hasRec=true
a.news({'0dh','0dh'},0,_.pairs(g))
U.said,U.note=nil,nil
U.line=d(-2540)end,nil,aj}return x4(e)end
e[#e+1]={'s',a.F(d(-2541),a.span(T.by[g.last~=a.st.day and'talk'or'chat'].mins))}
local t={'g'}for C,p in ipairs(ak:get('topic'))do t[#t+1]={G(p[2]),function()gp.say(g,p[1])end}end
e[#e+1]=t
local function bM(A)return function()U.mode,U.said,U.note=A,nil,nil end end
t={'g',{d(-2516),function()jP('lesson',g)end},
{d(-2542),function()jP('treat',g,true)end},{d(-2543),bM('gift')}}if g.rel>=55 then t[#t+1]={d(-2544),bM('help')}end
e[#e+1]=t
return e
end
local l3={{14,0,0},{15,0,-5},{14,-34,-9},{12,-28,-7},{15,-24,-7},{14,0,-6}}
local fN={4,-2,8,-3,-4,5}local function is(i)return i.tpl==1 and N(4*P,i.amt*4//10)or i.tpl==2 and 10*P or i.tpl==3 and i.amt+8*P or i.tpl==6 and 14*P or 0 end
local function yQ(y,i)return(G(y):gsub('{h}',function()return(E.name():match('^%S+'))end):gsub('{a}',function()return a.money(i.amt)end):gsub('{b}',function()return a.money(is(i))end))end
local function h_(g,i,gP,M,bY)local A=jd()A.owed[#A.owed+1]=lL(g,{amt=gP,full=i.amt or gP,due=a.st.day+bY,town=g.town,k=M})end
local function E2(i,j)local g,c=d3(i),a.st.hero
if not g then return end
local b,k=i.tpl,i.amt
local h,m=_.pairs(g)
if j==3 then
a.Memory.remember(g,'refuse')g.rel=N(0,g.rel-(b==6 and 20 or 18))a.news({'0dn','0dn'},0,h,m)return
elseif j==2 then
if b==4 then E.fx({energy=-16,mood=-3})elseif b==5 then E.fx({mood=-4})else a.pay('hero',{g.town,'folk'},is(i),'gift')end
a.Memory.remember(g,'help')g.rel=V(g.rel+fN[b],0,100)return
end
local x=l3[b]if b<=2 then
a.pay('hero',{g.town,'folk'},k,'loan')h_(g,i,b==1 and((g.rel>=72 or a.rnd(100)<=75)and k or k//2)or a.rnd(100)<=80 and k or k*6//10,1,14)elseif b<=4 then a.pay('hero',{g.town,'biz'},k,'gift')
elseif b==5 then
if c.job and c.job.due>=k then c.job.due=c.job.due-k else a.pay('hero',{g.town,'biz'},L(c.cash,k),'gift')end
else c.hasRec=nil end
E.fx({energy=x[2],mood=x[3],health=b==3 and-4 or 0},'tired')a.Memory.remember(g,b<=2 and'loan'or'help')a.Self.deed('kind')
g.rel=V(g.rel+x[1],0,100)g.last=a.st.day
local bK=ak:get('req'..b)[4]a.news(bK,0,h,m,a.money(k))return a.F(G(bK),G(h),G(m),a.money(k))end
local function E1(i,j)local c,k,b=a.st.hero,i.amt,i.tpl
if j==1 then
if not(b<=2 and c.cash>=k or b==3 and c.cash>=k and c.energy>=30 and c.health>25 or b==4 and c.cash>=k and c.energy>=26
or b==5 and c.energy>=24 and(c.cash>=k or c.job and c.job.due>=k)or b==6)then
return d(-2546)end
elseif j==2 and not(b==4 and c.energy>=18 or b==5 or b~=4 and c.cash>=is(i))then
return d(-2547)end
end
local function tI(y,i)local n=cj(G(y))n=n:gsub('{n}',function()return iy(i)end):gsub('{m}',function()return a.money(i.v or 0)end)
return(n:gsub('{([^{}|]*)|([^{}|]*)}',i.pf and'%2'or'%1'):gsub('<([^<>|]*)|([^<>|]*)>',a.st.hero.sex==2 and'%2'or'%1'))end
local function x1(g,k)g.rel=V(g.rel+(k>0 and g.rel>60 and N(1,k*(105-g.rel)//45)or k),0,100)if k>0 then g.last=a.st.day end
return k>=8 and d(-2548)or k<=-8 and d(-2549)or''end
local function tU(aL,k)k=L(k,N(0,a.st.towns[aL].folk))if k>0 then a.pay({aL,'folk'},'hero',k,'loan')end
return k
end
local function EF(i,j)local g,c=d3(i),a.st.hero
local bb=ak:get('p_'..tostring(i.k))if not g or not bb then return end
local p,aL=bb[j+2],g.town
local y=(i.v or 0)*(p.part or 100)//100
if p.part and y<1 then y=1 end
if(p.pay or p.bet)and c.cash<y then a.note(a.F(d(-256),a.money(y)));return false end
local n,d4,k,ec=p.x,true,0,''if p.poor then n=c.cash<p.poor*P and p.x or p.y end
if p.pay then
a.pay('hero',{aL,p.pay},y,p.why)if p.owe then h_(g,{amt=y},y,2,250+a.rnd(400))end
end
if p.try then d4=a.rnd(100)<=V(p.try[2]+30+E.q(p.try[1])*8,8,93)
elseif p.chance then d4=a.rnd(100)<=p.chance end
if p.ok then n=d4 and p.ok or p.bad end
if p.bet then
a.pay('hero',{aL,'biz'},y,'gift')local l=a.rnd(100)k=l<=30 and y*3 or l<=55 and y or 0
if k>0 then a.pay(a.st.towns[aL].biz>=k and{aL,'biz'}or'world','hero',k,'gift')end
n=l<=30 and p.ok or l<=55 and p.even or p.bad
end
if p.get then k=tU(aL,i.v*p.get//100)end
if p.late then k=tU(aL,i.v*(a.rnd(100)<=55 and 7 or 2)//10)end
if p.fine and not d4 then
local eh=L(c.cash,V(c.cash//50,20*P,3000*P))if eh>0 then a.pay('hero',{aL,'gov'},eh,'fine');ec=' '..a.F(d(-2550),a.money(eh))end
end
if p.energy or p.health then E.fx({energy=p.energy,health=p.health and-L(-p.health,N(0,c.health-10))},'tired')end
if p.stock and d4 then c.stock=c.stock+p.stock end
if p.jobless=='any'or p.jobless and not d4 then g.work=0 end
if p.badcl and not d4 then x1(g,p.badcl)end
local at=a.F(tI(n,i),a.money(k))..ec
if p.die and d4 then
a.news({'0BM','0BM'},0,_.pairs(g))local lF=c.pp
for f=#lF,1,-1 do if lF[f]==g then table.remove(lF,f)end end
end
if p.mood then E.fx({mood=(2*p.mood-(p.st or 0))//2})end
return at..(p.cl and x1(g,p.cl)or'')end
local function zC(aS,aE,df)local D={}for j=1,3 do D[j]={function(i)return aS(i,j)end,function(i)return df(i,j)end,can=aE and function(i)return aE(i,j)end}end
return D
end
am.def('tk_req',{t={'0dt','0dt'},who=d3,
x=function(i)local g=d3(i)if not g then return d(-2552)end
local l=ak:get('req'..i.tpl)return gp.tier(g.rel)..', '..g.rel..'/100. '..yQ(l[5][i.v or 0]or l[1],i)
end,o=zC(function(i,j)if j==3 then return a.F(d(-2553),i.tpl==6 and 20 or 18)end
return yQ(ak:get('req'..i.tpl)[j+1],i)end,E1,E2)})am.def('tk_pal',{who=d3,t=function(i)local bb=ak:get('p_'..tostring(i.k));return bb and G(bb[1])or''end,
x=function(i)local bb=ak:get('p_'..tostring(i.k));return bb and tI(bb[2],i)or''end,o=zC(function(i,j)local bb=ak:get('p_'..tostring(i.k));return bb and tI(bb[j+2][1],i)or d(-1055)end,nil,EF)})local function EG(g,A)
local c,aE=a.st.hero,{}local be=E.age()local function aa(f,k,av)if f~=A.palLast and(A.used[f]or 0)<(av or 2)then for C=1,k do aE[#aE+1]=f end end end
aa('fish',2,3);aa('drink',1);aa('blood',1,1);aa('alibi',be<50 and 2 or 1,1)if c.home and c.home.town==c.town then aa('home',1,1)end
local ya=false
for C,D in ipairs(A.owed)do if D.k==2 and d3(D)==g then ya=true end end
if not ya then aa('money',3)end
if not g.wed and be>=22 and be<50 then aa('wed',3,1)end
if c.cash>=60*P then aa('bet',2,1)end
if c.cash>=2000*P or be>=35 then aa('word',1,3)end
return aE[1]and a.Self.choose(aE,'pal')end
local Bk={money=1215,bet=1540,blood=625}a.on('week',function()local q,c=a.st,a.st.hero
if not c or c.dead or am.waiting()>0 then return end
local A=jd()if q.day-A.reqDay>=(q.detail==1 and 104 or q.detail==3 and 28 or 56)and a.rnd(100)<=22 then
local o={}for C,g in ipairs(c.pp)do
if not g.kin and g.town==c.town and g.rel>=32 and q.day-(g.reqDay or-99)>=56 then o[#o+1]=g end
end
if o[1]then
local g=o[a.rnd(#o)]local dW={1,2,3,4}if c.job then dW[#dW+1]=5 end
if c.hasRec then dW[#dW+1]=6 end
local iG=a.Self.choose(dW,'req')
if iG==A.reqTpl then iG=dW[1]==iG and dW[2]or dW[1]end
local rS=iG==1 and(24+a.rnd(5)*6)*P or iG==2 and 30*P or iG==3 and 10*P or iG==4 and 8*P
or iG==5 and N(40,E.pay(q.towns[c.job.town],c.job.tier,c.job.plot)//6)or 16*P
if am.push('tk_req',lL(g,{tpl=iG,amt=rS,v=a.rnd(#ak:get('req'..iG)[5]+1)-1}))then
A.reqDay,A.reqTpl,g.reqDay=q.day,iG,q.day
return
end
end
end
if q.day>=A.palNext then
local o={}for C,g in ipairs(c.pp)do if not g.kin and not g.mate and g.town==c.town and g.rel>=55 then o[#o+1]=g end end
if o[1]then
local g=o[a.rnd(#o)]local f=EG(g,A)local n=f and Bk[f]
if f and am.push('tk_pal',lL(g,{k=f,v=n and N(n%100*P,L(c.cash//100*(n//100),20000*P))or nil}))then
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
for j=#A.owed,1,-1 do
local D=A.owed[j]if q.day>=D.due then
local g=d3(D)if not g then table.remove(A.owed,j)elseif D.k==2 then
if am.push('tk_pal',lL(g,{k=a.rnd(100)<=61+g.rel//5 and'repay'or'late',v=D.amt}))then table.remove(A.owed,j)end
else
local h,m=_.pairs(g)local k=tU(D.town,D.amt)if k<D.full then a.news({'0dx','0dx'},0,h,m,a.money(k),a.money(D.full))else a.news({'0dy','0dy'},0,h,m,a.money(k))end
table.remove(A.owed,j)end
end
end
end)end
do
local a=Sim
local d,E,w,af,am,_=a.L,a.Hero,a.Town,a.K,a.Scene,a.People
local V,N,L=a.clamp,math.max,math.min
local P=a.Story and a.Story.RATE or 40
local jv={}a.Days=jv
local function W()return a.st.hero end
local function dx(k)return a.rnd(100)<=V(k,5,95)end
local nD=a.People.cases
local function aM(y,i)local n=type(y)=='table'and a.T(y)or d(y)if not n:find('[{<$]')then return n end
if n:find('{',1,true)then
local ah=i and(i.n or i.name)and(_.name(i):match('^%S+'))or''local dC,bi=nD(ah,i and i.f)local b=a.st.towns[W().town]
n=n:gsub('{([ngvc])}',function(f)return f=='n'and ah or f=='g'and dC or f=='v'and bi or w.name(b)end)local d2=i and i.f
n=n:gsub('{([^{}|]*)|([^{}|]*)}',function(h,m)return d2 and m or h end)end
if n:find('<',1,true)then
local d2=W().sex==2
n=n:gsub('<([^<>|]*)|([^<>|]*)>',function(h,m)return d2 and m or h end)
end
return(n:gsub('%$(%d+)',function(k)return a.money(tonumber(k)*P)end))end
local function by(i)if not(i.n or i.name)then return end
for C,g in ipairs(W().pp)do
if i.name then if g.name and g.name[2]==i.name[2]then return g end
elseif not g.name and g.n==i.n and g.s==i.s and g.f==i.f then return g end
end
end
local function nF(i)local g=by(i);if g then g.vq=a.st.day end end
local dB=E.boss
local function pe(y)local cN,aA,b=dB()if not cN then return 0 end
local k=L(N(2*P,aA*y//100),N(0,b[cN[2]]))if k>0 then a.pay(cN,'hero',k,'bonus')end
return k
end
local function eh(y)local cN,aA=dB()if not cN then return 0 end
local k=L(W().cash,N(2*P,aA*y//100))if k>0 then a.pay('hero',cN,k,'fine')end
return k
end
local vO=false
local function sU(an,i)local c,q=W(),a.st
local F=a.Self.apply(an,{as={satiety='food',tr='trust',raise='_raise'},why=vO and'work'or'ill',who=an.tr and by(i)or nil,meds=1})
local ec={}if an.mins then q.min=L(a.DAY,q.min+an.mins);F[#F+1]=a.span(an.mins)end
if an.bonus then
local k=pe(an.bonus)if k>0 then ec[#ec+1]=d(-2557)..a.money(k)..'.'end
end
if an.raise then
local k=pe(an.raise*12)if k>0 then ec[#ec+1]=d(-2558)..a.money(k)..'.'end
end
if an.fine then
local k=eh(an.fine)if k>0 then ec[#ec+1]=d(-2559)..a.money(k)..'.'end
end
local zb=an.skl or an.craft and an.craft[2]if zb then
local av=c.job and an.skl and N(c.skill,af.tier[c.job.tier].top)or 100
local k=L(av,c.skill+(zb+1)//2)-c.skill
if k>0 then c.skill=c.skill+k;ec[#ec+1]=d(-2560)..k..'.'end
end
if an.hurt then
E.fx({health=-L(10,N(0,c.health-15))},'work')if not c.ill then c.ill={sev=1,days=0,len=5}end
ec[#ec+1]=d(-2561)
end
if an.cold then nF(i)end
if an.miss and c.job then c.job.miss=c.job.miss+an.miss;ec[#ec+1]=d(-2562)end
if an.sack and c.job then
E.lose({'0e3','0e3'})
ec[#ec+1]=d(-2563)end
local n=a.Self.words(F)if#ec>0 then n=n..(n~=''and' 'or'')..table.concat(ec,' ')end
return n
end
local function cA(an,i,at)local n=sU(an,i)
if not at then return n end
return(at:gsub('^ ',''))..(n~=''and'\n'..n or'')end
local function dt(k)k=k*P
if W().cash<k then return a.F(d(-256),a.money(k))end
end
local iM=a.data(577,0,89,"|d_cow:01|d_hail:02|d_change:03|d_queue:04|d_press:05|d_plan:06|d_night:07|d_hen:08|d_dunce:09|d_mother:0A|d_case:0B|d_rumor:0C|d_penny:0D|d_rider:0E|d_road:0F|d_salt:0G|d_wire:0H|d_sweep:0I|d_strike:0J|d_invent:0K|d_cat:0L|d_wallet:0M|d_lot:0N|d_photo:0O|d_noise:0P|d_old:0Q|d_class:0R|q_circus:0S|q_petard:0T|q_twin:0U|q_flat:0V|q_bees:0W|q_piano:0X|q_chess:0Y|q_ring:0Z|q_vote:0a|q_ladder:0b|q_film:0c|q_swap:0d|q_frost:0e|q_heat:0f|q_goat:0g|q_ghost:0h|q_match:0i|q_debtor:0j|q_lamp:0k|q_lost:0l|q_stamp:0m|q_guard:0n|q_string:0o|q_find:0p|q_defend:0q|hd_newyear:0r|hd_thaw:0s|hd_labour:0t|hd_fires:0u|hd_fair:0v|hd_memory:0w|v_quarrel:0x|v_peace:0y|house_leak:0z|house_mice:0+|house_wall:0-|house_orchard:10|house_guests:11|s_blind:12|s_lame:13|s_deaf:14|s_rich:15|s_ball:16|s_bread:17|s_shoes:18|s_papers:19|s_record:1A|s_trusted:1B|s_fence:1C|s_seat:1D|s_vet:1E|s_scar:1F|s_famous:1G|s_notor:1H|s_letters:1I|s_lecture:1J|s_woman:1K|s_young:1L|s_kids:1M|s_spouse:1N|s_owed:1O|s_night:1P")local Br=a.data(666,10,10,nil)local A5=a.data(676,7,7,nil)local Bh={function(i)a.pay('hero','world',25*P,'scene')if dx(42+E.q(4)*8)then
a.pay('world','hero',160*P,'scene')return aM(d(-3331),i)..'\n'..sU({fame=5},i)
end
return d(-3332)end,function()a.pay('hero','world',2*P,'scene')local l=a.rnd(1000)local k=l<=2 and 1000 or l<=30 and 60 or l<=180 and 5 or 0
if k>0 then a.pay('world','hero',k*P,'scene')end
return k==0 and d(-3333)or k>=1000 and d(-3334)..' (+'..a.money(k*P)..')'or d(-3335)..a.money(k*P)..'.'
end,function(i)return cA({cash=3+W().skill//5+a.rnd(4),energy=-16,fame=3},i,d(-3336))end,}local function Ez(u,i)if u.special then return Bh[u.special](i)end
if u.pick then local o=u[a.rnd(u.pick)];return cA(o[1],i,aM(o[2],i))end
local o=jv.spec(u)if not o then return sU(u,i)end
local cz,k,a2=a.Check.roll(o,(i.id or'?')..(u.try or u.luck or 0))local ac=cz>=0
local an=ac and u[1]or u[2]if cz~=1 then
local ks={}for f,y in pairs(an or{})do ks[f]=y end
an=ks
if cz==2 then an.mood=(an.mood or 0)+6 elseif cz==0 then an.energy=(an.energy or 0)-10;an.mood=(an.mood or 0)-3
else an.health=(an.health or 0)-3 end
end
return cA(an,i,aM(ac and u[3]or u[4],i))..'\n'..a.Check.say(cz,k,a2)end
function jv.spec(u)if u.luck then return{s={6},d=50-u.luck,dom='money'}elseif u.try==0 then return{sk='job',d=-10,dom='work'}elseif u.also then return{s={u.try,u.also},d=-5,dom=u.try==1 and'phys'or u.try==5 and'social'or'mind'}
elseif u.try then return{s={u.try},d=-5,dom=u.try==1 and'phys'or u.try==5 and'social'or'mind'}end
end
local function qn(z)local o,k=z:byte(1),tonumber(z:match('%d+'))if o==118 and k then
local y=Br:get(k)if not y then return end
local e=z:sub(-1)=='b'return{t=y[1],x=y[e and 4 or 2],o=y[e and 5 or 3]}
elseif o==114 and k then
local u=A5:get(k)return u and{t={'0q9','0q9'},x=u[1],o={u[2],u[3]}}end
return iM:get(z)end
local function dh(v,D,i)local an=D[2]vO=i.w or false
local ec=an and Ez(an,i)or''local ch=D[3]and aM(D[3],i)or''local at=ch..(ch~=''and ec~=''and'\n'or'')..ec
if at==''then at=d(-3338)end
if a.Body and a.Body.busy then return at end
local b,aS=v.t,D[1]if i.n or i.name or a.T(aS):find('[{<$]')then a.news({'{1}.','{1}.'},W().town,{b[1],b[2]})else a.news({'{1}: {2}.','{1}: {2}.'},W().town,{b[1],b[2]},{aS[1],aS[2]})end
return at
end
local function bO()local p=a.st.scenes;local u=p and p[1];return u and u.a end
local function yf(mx)return setmetatable({t=function(i)local v=qn(mx or i.id);return v and a.T(v.t)or''end,x=function(i)local v=qn(mx or i.id)if not v then return''end
local n=aM(v.x,i)local A=v.more
if A then n=n..'\n'..aM(A[(a.year()+#(mx or i.id))%#A+1],i)end
return n
end,who=function(i)return by(i)end,},{__index=function(C,f)if f~='o'then return end
local i=bO()local z=mx or i and i.id
local v=z and qn(z)if not v then return end
local F={}for j,D in ipairs(v.o)do
local bI=D.need or(D[2]and not D[2].try and not D[2].luck and(D[2].cash or 0)<0 and-D[2].cash)local o=D[2]and jv.spec(D[2])F[j]={mark=D.mark,function(h)local O=aM(D[1],h);return o and O..' · '..a.Check.word((a.Check.odds(o)))or O end,function(h)return dh(v,D,mx and{id=mx}or h)end,can=bI and function()return dt(bI)end or nil}
end
return F
end})end
am.def('day',yf())for z in('house_mice house_wall house_leak house_guests house_orchard'):gmatch('%S+')do
am.def(z,yf(z))end
local rF,vh,rm,u3,vo={'d_press','d_plan'},{'d_change','d_queue'},{'d_salt'},{'d_night','d_hen'},{'d_dunce','d_mother'}
local vp={farm={'d_cow','d_hail'},workshop={'d_press','d_plan','d_wire'},factory=rF,plant=rF,sawmill=rF,mine={'d_press','q_find'},market=vh,shop=vh,store={'d_change','d_queue','d_penny'},tavern=rm,cafe=rm,restaurant=rm,bank={'d_penny'},hospital=u3,clinic=u3,
school=vo,college=vo,university={'d_dunce'},court={'d_case','q_defend'},paper={'d_rumor'},townhall={'q_stamp'},depot={'d_rider','d_road'},park={'d_sweep'},port={'q_guard'},station={'q_guard'},theatre={'q_string'},club={'q_string'},}local kf={d_night=3,d_hen=3,d_dunce=3,d_mother=3,d_penny=2,d_wire=2,d_rumor=2,q_string=2}
local l4={d_press=3,d_plan=3,d_change=2,d_queue=2,q_find=1,q_guard=1,d_cow=2,d_hail=2}local fa={'d_strike','d_invent'}local vl={'d_cat','d_wallet','d_lot','d_photo','d_noise','d_old','d_class','q_circus','q_petard','q_twin','q_flat','q_bees',
'q_piano','q_chess','q_ring','q_vote','q_ladder','q_film','q_swap','q_frost','q_heat','q_goat','q_ghost','q_match','q_debtor','q_lamp','q_lost','s_blind','s_lame','s_deaf','s_rich','s_ball','s_bread','s_shoes','s_papers','s_record','s_trusted','s_fence','s_seat',
's_vet','s_scar','s_famous','s_notor','s_letters','s_lecture','s_woman','s_young','s_kids','s_spouse','s_owed','s_night'}local u4={{1,1,'hd_newyear'},{3,1,'hd_thaw'},{5,1,'hd_labour'},{6,24,'hd_fires'},{9,28,'hd_fair'},{11,8,'hd_memory'}}
jv.TRADE,jv.STREET,jv.WORK,jv.HOLIDAYS=vp,vl,fa,u4
local oZ=10
jv.page=qn
local function sf(q)q=q or a.st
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
local v=sf(q)if c.houseGap>=v.h then v.h,v.hl=c.houseGap,c.houseLast end
c.houseGap,c.houseLast=nil,nil
end
local v=q.days
if v and v.hl then v.hl=v.hl:gsub('^h_','house_')end
for C,u in ipairs(q.scenes or{})do
if u.id=='day'and u.a and u.a.id and u.a.id:sub(1,2)=='h_'then
u.id,u.a='house_'..u.a.id:sub(3),{}end
end
end)local function gv(z,fn,bF)local ad=a.st.seen[z]if ad and a.st.day-ad<=fn then return false end
if bF and(bF<(kf[z]or 1)or bF>(l4[z]or 4))then return false end
if z=='q_frost'or z=='s_night'then return a.winter()end
if z=='q_heat'then local A=a.month();return A>=6 and A<=8 end
return z~='q_film'or a.year()>=1910
end
local function oL(dz)local c,q=W(),a.st
local S,K=c.job,0
if S then
local f=w.at(q.towns[S.town],S.plot)
local O=f and vp[f.id]if O then
for C,z in ipairs(O)do
if gv(z,400,S.tier)then K=K+500;if dz and K>=dz then return z,true end end
end
end
if q.day-S.since>=56 then
for C,z in ipairs(fa)do if gv(z,900)then K=K+100;if dz and K>=dz then return z,true end end end
end
end
for C,z in ipairs(vl)do if gv(z,900)then K=K+a.Self.weight(a.Self.AFF:get(z));if dz and K>=dz then return z end end end
return not dz and K or nil
end
local function aJ(z,i,v)i.id=z
if not am.push('day',i)then return false end
a.st.seen[z]=a.st.day
v.last=a.st.day
return true
end
local function mQ(v)local c,q=W(),a.st
local k=#c.pp
if k==0 then return end
local eC
for j=1,k do
local g=c.pp[(q.day+j)%k+1]if g.town==c.town and not g.kin then
local z
local n=g.vs or 0
if g.vq then
if q.day-g.vq>=21 then z='v_peace'end
elseif n==0 and g.rel>=30 then
if not g.vi then
local f=a.hash(q.seed,g.n or 1,g.s or 1,707)%oZ
for B=0,oZ-1 do if v.u>>(f+B)%oZ&1==0 then f=(f+B)%oZ;break end end
g.vi=f+1
end
z='v'..g.vi..'a'elseif n==1 and g.rel>=60 then z='v'..g.vi..'b'elseif n>=1 and g.rel>=45 then
eC=eC or a.rnd(60)if eC==1 then z,eC='v_quarrel',2 end
end
if z and aJ(z,{f=g.f,n=g.n,s=g.s,name=g.name},v)then
if z=='v_peace'then g.vq=nil
elseif z~='v_quarrel'then g.vs=n+1;v.u=v.u|1<<g.vi-1 end
v.v=q.day+(q.detail==1 and 56 or q.detail==3 and 14 or 28)+a.rnd(14)
return true
end
end
end
end
local function BM(v)local c,q=W(),a.st
local ab,R=c.home,{}if ab and ab.town==c.town and(ab.own or ab.kin)then
local b=q.towns[ab.town]local f,g=w.at(b,ab.plot)if f and f.cap>0 and w.isOpen(b,ab.plot)then
R[1],R[2]='house_mice','house_wall'if w.condOf(g)<=7 then R[#R+1]='house_leak';R[#R+1]='house_leak'end
local nW=f.garden
if ab.own and a.House then
nW=a.House.has('garden')if w.numOf(g)>0 and a.House.has('rent')then R[#R+1]='house_lodger'end
end
local A=a.month()if nW and(A==8 or A==9)then R[#R+1]='house_orchard';R[#R+1]='house_orchard'end
end
end
if c.cash>=600*P then R[#R+1]='house_guests'end
if#R==0 or a.rnd(3)>1 then return end
local z=a.Self.choose(R)if z and z~=v.hl and am.push(z,{})then
v.hl,v.last=z,q.day
v.h=q.day+35+a.rnd(30)return true
end
end
a.on('night',function()local q=a.st
local c=q and q.hero
if not c or c.dead or c.health<=0 then return end
local v=sf()local Y=q.day
local A,Cq=a.month(),Y%28+1
for Dg,u in ipairs(u4)do
if u[1]==A and u[2]==Cq then
local EJ=q.detail==1 and 6 or q.detail==3 and 1 or 2
if not(c.jail or c.army)and am.waiting()==0 and(a.year()+Dg)%EJ==0 then aJ(u[3],{},v)end
return
end
end
if c.ill and c.ill.sev==2 or c.health<20 or c.jail or c.army or am.waiting()>0 or Y-v.last<3 then return end
if Y-c.day0<12 then return end
if Y%7==0 then
if Y>=v.v and mQ(v)then return end
if Y>=v.h and BM(v)then return end
end
if Y<v.n or c.inc and Y-(c.inc.day or-10)<3 then return end
local K=oL()if K>0 then
local z,fK=oL(a.rnd(K))if z then aJ(z,{w=fK or nil},v)end
end
v.n=Y+(q.detail==1 and 46 or q.detail==3 and 10 or 32)+a.rnd(14)end)local df=a.A and a.A.by.go
if df then
local ay=df.run
df.run=function(c,b,j,h)local at=ay(c,b,j,h)local bM=h and h.mode and h.mode.id
if(bM=='foot'or bM=='cart')and not c.dead and not(c.jail or c.army)and am.waiting()==0 then
local v=sf()local Y=a.st.day
if Y>=v.r and Y-v.last>=2 and Y-c.day0>=12 then
local z=bM=='foot'and a.rnd(4)or 4+a.rnd(3)if z==v.rl then z=bM=='foot'and z%4+1 or 5+(z-4)%3 end
if aJ('r'..z,{},v)then v.rl=z end
v.r=Y+5+a.rnd(9)end
end
return at
end
end
end
do
local a=Sim
local d,af,w,E,T,s,_,am=a.L,a.K,a.Town,a.Hero,a.A,a.U,a.People,a.Scene
local as=s.screens
local V,L,N=a.clamp,math.min,math.max
local P=a.Story and a.Story.RATE or 40
local cj=a.Story and a.Story.sums or function(n)return n end
local fk={}a.Family=fk
local function G(y)return d(y[1],y[2])end
local function W()return a.st.hero end
local function ag()local q=a.st
local x=q.fam
if not x then x={kids={},gap=q.day+20,gen=1};q.fam=x end
return x
end
local function fE()for C,g in ipairs(W().pp)do if g.mate then return g end end end
local function jS(k)for C,g in ipairs(W().pp)do if g.kin==k then return g end end end
local function e6(f)return(a.st.day-f.b)//336 end
fk.kidAge=e6
local function it()local c=W();return c.home and c.home.town==c.town end
local function q0(p)local c=W();return p and p.mate>=2 and c.home and c.home.town==p.town or false end
local function c2(g)return _.name(g):match('^%S+')end
local fI={s=1}local function ix(f)fI.f,fI.n=f.f,f.n;return c2(fI)end
local function xt(f)fI.f,fI.n=f.f,f.n;return(_.pairs(fI))end
local function m4(k)return(k>0 and'+'or'')..k end
local function uC(b,l)local R={}for j=1,#b.plots do if w.isOpen(b,j)and w.at(b,j).jobs>0 then R[#R+1]=j end end
return#R>0 and R[l%#R+1]or 0
end
local function tA(b,fe)local a0=a.Towns
if not(a0 and a0.ntax)then return fe end
return fe-fe*a0.tax(b)//100-(a0.stateAcc(b)and fe*a0.ntax(b)//100 or 0)
end
local function wG(b,bl,fe)if fe<=0 or not w.isOpen(b,bl)then return 0 end
local bi=w.at(b,bl).pub and'gov'or'biz'if b[bi]<fe then return 0 end
a.pay({b.id,bi},'hero',fe,'family')local a0=a.Towns
if a0 and a0.ntax then
a.pay('hero',{b.id,'gov'},fe*a0.tax(b)//100,'tax')
local ft=a0.stateAcc(b)if ft then a.pay('hero',ft,fe*a0.ntax(b)//100,'state')end
end
return tA(b,fe)end
local function tc(c,f)local i=e6(f)if f.away or i<16 or f.sch or(f.edu or 1)>=3 and i<=21 then f.work=nil;return 0 end
local b=a.st.towns[c.home and c.home.town or c.town]
if not(f.work and f.wt==b.id and w.isOpen(b,f.work))then f.work,f.wt=uC(b,f.b+a.st.day//336),b.id end
if f.work==0 then f.work=nil;return 0 end
return w.wage(b,af.tier[(f.lv or 0)>=50 and 2 or 1].pay)end
local function dt(k)if W().cash<k then return a.F(d(-256),a.money(k))end end
local function gh(k,aL,eW)local aj=dt(k)if aj then a.note(aj);return false end
a.pay('hero',{aL or W().town,eW and'gov'or'biz'},k,'family')return true
end
local function kB(k)local b=E.town()a.pay(b.folk>=k and{b.id,'folk'}or'world','hero',k,'family')
end
local function qU(aF)local q=a.st
if q.min+aF>a.DAY then return d(-466)end
end
local function tm(g)if not g.look then g.look=a.Face.random(g.f and 2 or 1,(g.n or 1)*977+(g.s or 1)*131+(g.f and 7 or 0))end
return g.look
end
local function n8(f)if not f.look then
local c,k4=W(),a.Face
local b9=f.n*131+f.b%9973+(f.f and 7 or 0)local o=k4.parse(k4.random(f.f and 2 or 1,b9))if not f.ad then
local i=k4.parse(c.look or k4.random(c.sex,5+(c.n or 1)))local p=fE()local e=p and k4.parse(tm(p))or k4.parse(k4.random(f.f and 2 or 1,b9+5))
for C,B in ipairs{1,3,4,5,6,7,11}do o[B]=a.hash(b9,60+B)%2==0 and i[B]or e[B]end
end
o[8],o[10]=1,1
f.look=table.concat(o,'.')end
return f.look
end
local function tp(g)local F={}for B=1,6 do F[B]=2+a.hash(g.n or 1,g.s or 1,B,5)%5 end
return F
end
local uR={{'0qB','0qB'},{'0qC','0qC'},{'0qD','0qD'},
{'0qE','0qE'},{'0qF','0qF'},{'0qG','0qG'}}local function cJ(f)if not f.st then
local i=W().stats or{}
local p=not f.ad and fE()local e=p and tp(p)local b9=f.n*31+f.b%997
f.st={}for B=1,6 do
local bZ=f.ad and 2+a.hash(b9,B,4)%5 or i[B]or 4
local jh=e and e[B]or 2+a.hash(b9,B,3)%5
f.st[B]=V((bZ+jh+1)//2+a.hash(b9,B,7)%3-1,1,7)end
f.ch=a.hash(b9,11)%6+1
end
f.up=f.up or{0,0,0,0,0,0}return f
end
local function gz(f,B)cJ(f);if f.st[B]<7 and f.up[B]<2 then f.st[B],f.up[B]=f.st[B]+1,f.up[B]+1;return true end end
fk.kidName,fk.age,fk.lift,fk.mate=ix,e6,gz,fE
local function f8(i)local x=a.st.fam;return x and x.kids[i.k or 0]end
local function cK(i,k)local f=f8(i);if f then f.bond=V(f.bond+k,0,100)end end
local function fY(B,aH)return a.rnd(100)<=aH+30+E.q(B)*8 end
local nD=a.People.cases
local function iy(i)if i.who then return c2(i.who)end
if i.k then local f=f8(i);return f and ix(f)or''end
if i.nm then fI.f,fI.n=i.f,i.nm;return c2(fI)end
if i.kin then return i.kin==1 and d(-3345)or d(-2522)end
if i.p then local p=fE();return p and c2(p)or''end
return''end
local function lJ(h)return(tostring(h or''):gsub('%%','%%%%'))end
local function aM(y,i)local n=type(y)=='table'and cj(G(y))or y
local k=iy(i)local dC,bi=nD(k,i.f)local b=a.st.towns[i.c or W().town]n=n:gsub('{n}',lJ(k)):gsub('{g}',lJ(dC)):gsub('{v}',lJ(bi)):gsub('{c}',b and lJ(w.name(b))or'?'):gsub('{m}',lJ(i.v and a.money(i.v)or i.m))
if a.ru and i.kin then
for C,f in ipairs{'Отец','Мама','Отца','Маму','Мамы'}do n=n:gsub('([%a\128-\255,] )'..f..'%f[^%w\128-\255]',function(e)return e..a.lower(f)end)end
end
n=n:gsub('{([^{}|]*)|([^{}|]*)}',i.f and'%2'or'%1')return(n:gsub('<([^<>|]*)|([^<>|]*)>',W().sex==2 and'%2'or'%1'))
end
local function dL(an,i,eZ)local c=W()if an.cash and an.cash<0 and not gh(-an.cash*P,i.c)then return false end
if an.cash and an.cash>0 then kB(an.cash*P)end
a.Self.apply(an,{as={cash='_',craft='_'}})if an.love then
local p=fE()if p then p.love=V(p.love+an.love,0,100);eZ[#eZ+1]=d(-3346)..m4(an.love)..'.'end
end
local f=f8(i)if f then
if an.bond then f.bond=V(f.bond+an.bond,0,100);eZ[#eZ+1]=ix(f)..d(-3347)..m4(an.bond)..'.'end
if an.kidedu then f.edu=N(f.edu or 1,an.kidedu)end
if an.away then f.away,f.sch,f.tut=true,nil,nil end
end
if an.craft and c.skill<60 then c.skill=L(60,c.skill+an.craft[2])end
return true
end
local function kv(cl,i)local o=cl.cost;if type(o)=='function'then o=o(i)end;return o end
local function pp(b,h,mN,v)v=v or{}local D={}for j,cl in ipairs(mN)do
local hO,ch,iq=cl[2],cl[3],cl[4]
if type(ch)=='table'and ch[1]==nil then iq,ch=ch,nil end
if type(hO)=='table'and hO[1]~=nil then ch,hO=hO,nil end
D[j]={function(i)local n=type(cl[1])=='function'and cl[1](i)or aM(cl[1],i)local o=cl.shown and kv(cl,i)return o and n..' · '..a.money(o)or n
end,function(i)local c,eZ=W(),{}local o=kv(cl,i)if o and not gh(o,i.c,cl.gov)then return false end
local F
if type(hO)=='function'then
F=hO(c,i,eZ)if F==false then return false end
elseif hO and not dL(hO,i,eZ)then return false end
if iq then dL(iq,i,eZ)end
F=F or ch
local n=F and aM(F,i)or''if#eZ>0 then n=n..' '..table.concat(eZ,' ')end
if not v.quiet and not G(b):find('{',1,true)then a.news({'{1}.','{1}.'},0,b)end
return n
end,can=function(i)local o=kv(cl,i)or type(hO)=='table'and hO.cash and hO.cash<0 and-hO.cash*P
return cl.can and cl.can(i)or o and dt(o)or nil
end}end
return{t=function(i)return aM(b,i)end,x=function(i)return aM(h,i)end,o=D,who=v.who}end
local ws,wm
local ED={__index=function(g,I)if ws~=g then ws,wm=g,pp(g[1]())end
return wm[I]end}local function bb(z,DN)am.def('f_'..z,setmetatable({DN},ED))end
local function Gp(z,i)for C,u in ipairs(a.st.scenes or{})do if u.id==z and(not i or u.a.k==i.k and u.a.kin==i.kin)then return true end end
end
local function aJ(z,i)
z='f_'..z
if Gp(z,i)then return false end
return am.push(z,i)end
local function c3()return am.waiting()==0 end
local function uz()return fE()end
local function GC(i)local f,c=f8(i),W()return f and{look=n8(f),age=e6(f),f=f.f,n=f.n,s=c.s or c.fam or 1}
end
local function GD(i)return jS(i.kin)end
local function hV(bz)local q,x,p=a.st,ag(),fE()if not p then return end
a.news(bz,0,_.pairs(p))p.mate,p.love,p.seen,p.eve,p.gift,p.asked=nil,nil,nil,nil,nil,nil
p.ex=true
p.rel=L(p.rel,25)x.m,x.want=nil,nil
if p.f then x.due=nil end
local ci=q.scenes
if ci then for j=#ci,2,-1 do if ci[j].a.p then table.remove(ci,j)end end end
end
local function wo(g)return 40+g.rel//2+E.q(5)*6-((W().traits or{}).scar and 8 or 0)end
function fk.canCourt(g)local be=E.age()return not fE()and not(g.kin or g.sibling or g.wed)and g.rel>=45 and be>=18 and g.age>=17 and math.abs(g.age-be)<=20
end
local function Cg(g)local q,c=a.st,W()if not fk.canCourt(g)or not gh(4*P)then return end
q.min=q.min+120
g.last=q.day
if a.rnd(100)>wo(g)then
g.rel=V(g.rel-4,0,100)E.fx({mood=-6})a.note(aM({'0qK','0qK'},{who=g,f=g.f}))
return
end
g.mate,g.love,g.seen=1,35,q.day
if g.rel<50 then g.rel=50 end
tm(g)ag().m=true
a.news({'0qL','0qL'},0,_.pairs(g))aJ('love_first',{p=1,f=g.f})a.save()end
s.personMore[#s.personMore+1]=function(e,g)
if g.mate then e[#e+1]={'b',d(-972),s.link('family')};return end
if not fk.canCourt(g)then return end
local c=W()local aj=g.town~=c.town and d(-728)or g.last==a.st.day and d(-730)
or qU(120)or dt(4*P)local aW=wo(g)e[#e+1]={'s',aW>=85 and d(-3350)or aW>=65 and d(-3351)
or d(-3352)}e[#e+1]={'b',d(-3353),function()Cg(g)end,a.span(120)..' · '..a.money(4*P),aj or nil}
end
local function sQ(d2,a_)local x=ag()for j=0,11 do
local k,e9=(a_+j-1)%12+1,false
for C,f in ipairs(x.kids)do e9=e9 or(f.n==k and(f.f and true or false)==(d2 and true or false))end
if not e9 then return k end
end
return(a_-1)%12+1
end
local o6
function fk.kid(d2,dk,k)return o6(d2,dk,k)end
o6=function(d2,dk,k,BC)local q,x=a.st,ag()local f={n=k,f=d2 and true or false,b=q.day-dk*336,bond=dk>0 and 35 or 60,done=dk,edu=1,ad=BC or nil}x.kids[#x.kids+1]=f
x.due,x.want=nil,nil
n8(f);cJ(f)a.news({'0qQ','0qQ'},0,xt(f))
return f
end
local function gt(i,eq)local g=jS(i.kin)if g then g.sick=a.rnd(100)>eq or nil end
end
local function x3()if not w.has(E.town(),'medicine')then return d(-461)end
end
local k6={who=uz}
bb('love_first',function()return{'0qR','0qR'},{'0qS','0qS'},{
{{'0qT','0qT'},{love=8,mood=14,stress=-10},{'0qU','0qU'}},{{'0qV','0qV'},{love=12,stress=-6},{'0qW','0qW'}},
{{'0qX','0qX'},{love=10,mood=16},{'0qY','0qY'}}},k6 end)local function Ab(CN)return function(c,i,eZ)local p=fE()
if not p then return end
p.mate=3
a.Archive.keep(3,p)a.news({'0qZ','0qZ'},0,_.pairs(p))if CN then
for C,o in ipairs(c.pp)do if o.town==c.town and o~=p then o.rel=V(o.rel+6,0,100)end end
dL({mood=25,stress=-20,fame=10,love=18},i,eZ)
else dL({mood=18,stress=-12,love=14},i,eZ)end
end
end
bb('wedding',function()return{'0qa','0qa'},{'0qb','0qb'},{
{{'0qc','0qc'},Ab(true),{'0qd','0qd'},cost=40*P},
{{'0qe','0qe'},Ab(false),{'0qf','0qf'},cost=5*P,gov=true},
{{'0qg','0qg'},{love=-8},{'0qh','0qh'}}},{who=uz,quiet=true}end)bb('quarrel_money',function()return{'0qi','0qi'},{'0qj','0qj'},{
{{'0qk','0qk'},{love=7,stress=4,craft={11,1}},{'0ql','0ql'}},{{'0qm','0qm'},{cash=-10,love=10},{'0qn','0qn'}},
{{'0qo','0qo'},{love=-14,stress=-4,mood=-8},{'0qp','0qp'}}},k6 end)bb('quarrel_time',function()return{'0qq','0qq'},{'0qr','0qr'},{
{{'0qs','0qs'},{love=14,stress=-10,energy=10},{'0qt','0qt'}},{{'0qu','0qu'},{love=2,stress=3},{'0qv','0qv'}},
{{'0qw','0qw'},{love=-12,mood=-5},{'0qx','0qx'}}},k6 end)bb('partner_ill',function()return{'0qy','0qy'},{'0qz','0qz'},{
{{'0q+','0q+'},{love=12},{'0q-','0q-'},cost=9*P,gov=true},{{'0r0','0r0'},{energy=-28,stress=8,love=15,craft={12,1}},{'0r1','0r1'}},
{{'0r2','0r2'},{love=-15,mood=-6},{'0r3','0r3'}}},k6 end)bb('partner_offer',function()return{'0r4','0r4'},{'0r5','0r5'},{
{{'0r6','0r6'},function(c,i,eZ)a.pay('world','hero',26*P,'family');dL({love=4,stress=8},i,eZ)end,{'0r7','0r7'}},
{{'0r8','0r8'},{love=8,mood=6},{'0r9','0r9'}},{{'0rA','0rA'},function(c,i,eZ)a.pay('world','hero',14*P,'family');dL({love=-7},i,eZ)end,{'0rB','0rB'}}},k6 end)
bb('partner_day',function()return{'0rC','0rC'},{'0rD','0rD'},{
{{'0rE','0rE'},{cash=-7,love=14,mood=10},{'0rF','0rF'}},{{'0rG','0rG'},{love=5,mood=4},{'0rH','0rH'}},
{{'0rI','0rI'},{love=-6,mood=3},{'0rJ','0rJ'}}},k6 end)bb('leaving',function()return{'0rK','0rK'},{'0rL','0rL'},{
{{'0rM','0rM'},function(c,i)local p=fE()if p and a.rnd(100)<=60+E.q(5)*8 then p.love=32;p.seen=a.st.day;return{'0rN','0rN'}end
local n=aM({'0rO','0rO'},i)hV({'0rP','0rP'});E.fx({mood=-34})
return n
end},{{'0rQ','0rQ'},function(c,i)hV({'0rR','0rR'});E.fx({mood=-15})return{'0rS','0rS'}
end}},{who=uz,quiet=true}end)bb('expecting',function()return{'0rT','0rT'},{'0rU','0rU'},{
{{'0rV','0rV'},{love=14,mood=22,stress=-8},{'0rW','0rW'}},{{'0rX','0rX'},{love=10,energy=-12,craft={4,4}},{'0rY','0rY'}},
{{'0rZ','0rZ'},{love=12,stress=-6},{'0ra','0ra'}}},k6 end)local function vY(v)return{function(i)fI.f,fI.n=i.f,sQ(i.f,i.i+v);return c2(fI)end,function(c,i)
local f=o6(i.f,0,sQ(i.f,i.i+v))E.fx({mood=25})local p=fE()if p then p.love=V(p.love+10,0,100)end
return d(-3429)..ix(f)..d(-3430)
end}end
bb('born',function()return{'0rd','0rd'},{'0re','0re'},
{vY(0),vY(3)},{quiet=true}end)bb('adopt',function()return{'0rf','0rf'},{'0rg','0rg'},{
{{'0rh','0rh'},function(c,i)local n=aM({'0ri','0ri'},i)
o6(i.f,i.m,i.nm,true);E.fx({mood=18})return n
end,cost=25*P,gov=true},{{'0rj','0rj'},{stress=5},{'0rk','0rk'}}},{quiet=true}end)
local f1={who=GC}bb('k1',function()return{'0rl','0rl'},{'0rm','0rm'},{
{{'0rn','0rn'},{bond=8,mood=12},{'0ro','0ro'}},{{'0rp','0rp'},{bond=5,mood=12},{'0rq','0rq'}}},f1 end)
bb('k3',function()return{'0rr','0rr'},{'0rs','0rs'},{
{{'0rt','0rt'},{bond=8,energy=-14},{'0ru','0ru'},cost=10*P,gov=true},{{'0rv','0rv'},{bond=8,stress=6},{'0rw','0rw'},cost=25,shown=true,can=x3},
{{'0rx','0rx'},{energy=-30,stress=14,bond=10},{'0ry','0ry'}}},f1 end)
bb('k5',function()return{'0rz','0rz'},{'0r+','0r+'},{
{{'0r-','0r-'},{bond=10,energy=-8,kidedu=1},{'0s0','0s0'}},{{'0s1','0s1'},{bond=9,mood=8},{'0s2','0s2'}},
{{'0s3','0s3'},{bond=-5},{'0s4','0s4'}}},f1 end)bb('k7',function()return{'00m','00m'},{'0s5','0s5'},{
{{'0s6','0s6'},{cash=-8,bond=6,kidedu=2},{'0s7','0s7'}},
{{'0s8','0s8'},{energy=-16,bond=12,kidedu=2},{'0s9','0s9'}},{{'0sA','0sA'},{bond=-4,cash=4},{'0sB','0sB'}}},f1 end)
bb('k9',function()return{'0sC','0sC'},{'0sD','0sD'},{
{{'0sE','0sE'},{bond=14,mood=10,cash=-3},{'0sF','0sF'}},{{'0sG','0sG'},{bond=2,energy=-5},{'0sH','0sH'}},
{{'0sI','0sI'},{bond=-14,stress=3},{'0sJ','0sJ'}}},f1 end)bb('k11',function()return{'0sK','0sK'},{'0sL','0sL'},{
{{'0sM','0sM'},{bond=12,energy=-14,fame=1},{'0sN','0sN'}},{{'0sO','0sO'},{cash=-4,bond=6},{'0sP','0sP'}},
{{'0sQ','0sQ'},{bond=-10,stress=4},{'0sR','0sR'}}},f1 end)bb('k13',function()return{'0sS','0sS'},{'0sT','0sT'},{
{{'0sU','0sU'},{bond=10,mood=8},{'0sV','0sV'}},{{'0sW','0sW'},{bond=4},{'0sX','0sX'}},
{{'0sY','0sY'},{bond=-12,craft={4,1}},{'0sZ','0sZ'}}},f1 end)bb('k15',function()return{'0sa','0sa'},{'0sb','0sb'},{
{{'0sc','0sc'},{cash=-45,bond=10,kidedu=3},{'0sd','0sd'}},{{'0se','0se'},function(c,i,eZ)
local f=f8(i)if f then f.lv=N(f.lv or 0,12,c.skill//2)end
dL({bond=12,energy=-8},i,eZ)end,{'0sf','0sf'}},{{'0sg','0sg'},{bond=8},{'0sh','0sh'}}},f1 end)
local function zH(k,an)return function(c,i,eZ)local f=f8(i)a.pay('hero','world',k,'family')if f then f.cash=(f.cash or 0)+k end
dL(an,i,eZ)end
end
bb('k18',function()return{'0si','0si'},{'0sj','0sj'},{
{{'0sk','0sk'},zH(30*P,{bond=14,away=1,mood=-4}),{'0sl','0sl'},can=function()return dt(30*P)end},
{{'0sm','0sm'},{bond=8,away=1,mood=-6},{'0sn','0sn'}},{{'0so','0so'},{bond=-2,mood=4},{'0sp','0sp'}}},f1 end)
bb('k_letter',function()return{'0sq','0sq'},{'0sr','0sr'},{
{{'0ss','0ss'},{bond=8,stress=-8},{'0st','0st'}},{{'0su','0su'},zH(10*P,{bond=7}),{'0sv','0sv'},can=function()return dt(10*P)end},
{{'0sw','0sw'},{bond=10,mood=14,energy=-5},{'0sx','0sx'}}},f1 end)local function wY(k)return function(c,i,eZ)
local f=f8(i)local aP=f and L(f.cash or 0,k)or 0
if aP>0 then f.cash=f.cash-aP end
a.pay('world','hero',k,'family')end
end
bb('k_help',function()return{'0sy','0sy'},{'0sz','0sz'},{
{{'0s+','0s+'},wY(24*P),{'0s-','0s-'},{bond=4,mood=8}},{{'0t0','0t0'},wY(4*P),{'0t1','0t1'},{bond=9,mood=10}}},f1 end)
local rx={who=GD}bb('kin_ill',function()return{'0t2','0t2'},{'0t3','0t3'},{
{{'0t4','0t4'},function(c,i)gt(i,92);E.fx({mood=4})end,{'0t5','0t5'},cost=20*P,gov=true},
{{'0t6','0t6'},function(c,i)gt(i,80)end,{'0t7','0t7'},cost=25,shown=true,can=x3},{{'0t8','0t8'},function(c,i)gt(i,55);E.fx({mood=-5})end,{'0t9','0t9'}}},rx end)
bb('kin_parcel',function()return{'0tA','0tA'},{'0tB','0tB'},{
{{'0tC','0tC'},{rations=2,mood=14,stress=-8},{'0tD','0tD'}},{{'0tE','0tE'},{rations=2,cash=-8,mood=16,stress=-10},{'0tF','0tF'}}},rx end)
bb('kin_help',function()return{'0tG','0tG'},{'0tH','0tH'},{
{{'0tI','0tI'},{cash=-12,mood=10},{'0tJ','0tJ'}},{{'0tK','0tK'},{energy=-5,stress=3},{'0tL','0tL'}}},rx end)
bb('kin_dead',function()return{'0tM','0tM'},{'0tN','0tN'},{
{{'0tO','0tO'},{cash=-10,stress=6,mood=-14,energy=-10},{'0tP','0tP'}},
{{'0tQ','0tQ'},{mood=-16,stress=4},{'0tR','0tR'}}},{quiet=true}end)bb('kin_house',function()return{'0tS','0tS'},{'0tT','0tT'},{
{{'0tU','0tU'},{},{'0tV','0tV'}},{{'0tW','0tW'},function(c,i)local ab=c.home
if not(ab and ab.own and ab.town==i.c)then return d(-3553)end
local n=T.by.sell_home.run(c,a.st.towns[ab.town])E.fx({mood=-8})return n..' '..d(-3554)
end}},{quiet=true}end)local iN={priv=14*P,board=24*P,tut=8*P}local function cL(i)return i.v end
bb('kn_snob',function()return{'0tZ','0tZ'},{'0ta','0ta'},{
{{'0tb','0tb'},function(c,i)if fY(5,30)then cK(i,10);gz(f8(i),2);return{'0tc','0tc'}end
cK(i,-8);return{'0td','0td'}end},{{'0te','0te'},function(c,i)cK(i,3);gz(f8(i),5);return{'0tf','0tf'}end,cost=cL},
{{'0tg','0tg'},function(c,i)cK(i,-6);return{'0th','0th'}end,{mood=-6}}},f1 end)
bb('kn_night',function()return{'0ti','0ti'},{'0tj','0tj'},{
{{'0tk','0tk'},function(c,i)local f=f8(i);f.sch=nil;cK(i,18);return{'0tl','0tl'}end,{mood=12}},
{{'0tm','0tm'},function(c,i)cK(i,-5);gz(f8(i),2);return{'0tn','0tn'}end,{stress=6}}},f1 end)
bb('kn_gift',function()return{'0to','0to'},{'0tp','0tp'},{
{{'0tq','0tq'},function(c,i)local f=cJ(f8(i));local B=1
for j=2,6 do if f.st[j]>f.st[B]then B=j end end
gz(f,B);gz(f,B)return{'0tr','0tr'}
end,cost=cL},{{'0ts','0ts'},function(c,i)local f=cJ(f8(i));local B=1
for j=2,6 do if f.st[j]>f.st[B]then B=j end end
gz(f,B);cK(i,6)return{'0tt','0tt'}
end,{energy=-16}},{{'0tu','0tu'},function(c,i)cK(i,3);return{'0tv','0tv'}end}},f1 end)bb('kn_fight',function()return{'0tw','0tw'},{'0tx','0tx'},{
{{'0ty','0ty'},function(c,i)cK(i,12);gz(f8(i),1);return{'0tz','0tz'}end,{mood=10}},
{{'0t+','0t+'},function(c,i)cK(i,-6);gz(f8(i),5);return{'0t-','0t-'}end,{fame=3}}},f1 end)
bb('kn_talk',function()return{'0u0','0u0'},{'0u1','0u1'},{
{{'0u2','0u2'},function(c,i)gz(f8(i),4);cK(i,4);return{'0u3','0u3'}end},
{{'0u4','0u4'},function(c,i)cK(i,8);return{'0u5','0u5'}end,{mood=8}}},f1 end)bb('kn_widow',function()return{'0u6','0u6'},{'0u7','0u7'},{
{{'0u8','0u8'},{'0u9','0u9'},{stress=-10,energy=10}},{{'0uA','0uA'},{'0uB','0uB'},{mood=6}}},{quiet=true}end)
bb('kn_far',function()return{'0uC','0uC'},{'0uD','0uD'},{
{{'0uE','0uE'},{'0uF','0uF'},{mood=14}},{{'0uG','0uG'},{'0uH','0uH'},{mood=6}}},{quiet=true}end)
local function pu(c,x,p)local gM,e3,i4,vP=0,0,0,false
local nc=q0(p)if nc then gM,i4=7,1 end
for C,f in ipairs(x.kids)do
if not f.away then
local i=e6(f)if f.sch~=3 then
i4=i4+1
if i<7 then gM,e3=gM+3,e3+20 elseif i<16 then gM,e3=gM+5,e3+30 else gM,e3=gM+3,e3+10 end
end
if i<3 then vP=true end
if i<=18 then e3=e3+(f.sch==2 and iN.priv or f.sch==3 and iN.board or 0)+(f.tut and iN.tut or 0)end
end
end
local ab=c.home
if ab and ab.rent and i4>0 then
local b=a.st.towns[ab.town]if w.isOpen(b,ab.plot)then e3=e3+w.rentAt(b,ab.plot)*L(i4,4)//5 end
end
local aA=0
if nc and not vP and p.work>0 then
local b=a.st.towns[p.town]if w.isOpen(b,p.work)then aA=w.wage(b,af.tier[tonumber(w.at(b,p.work).tiers:sub(1,1))].pay)end
end
local mG=0
for C,f in ipairs(x.kids)do mG=mG+tc(c,f)end
return gM,e3,aA,mG
end
fk.costs=pu
local function Di(c,x,p)local gM,e3,aA=pu(c,x,p)if aA>0 then wG(a.st.towns[p.town],p.work,aA)end
for C,f in ipairs(x.kids)do if f.work then wG(a.st.towns[f.wt],f.work,tc(c,f))end end
if gM==0 and e3==0 then x.bad=nil;return end
local ll=L(gM,N(0,c.stock-2))c.stock=c.stock-ll
local bI=e3+(gM-ll)*10
local dG=L(bI,N(0,c.cash))a.pay('hero',{c.town,'biz'},dG,'family')if dG>=bI then x.bad=nil;return end
local fo=false
for C,f in ipairs(x.kids)do if not f.away then f.bond=N(0,f.bond-3);fo=true end end
if p then p.love=N(0,p.love-3)end
E.fx({mood=-6})x.bad=(x.bad or 0)+1
if fo then a.news({'0uI','0uI'},0)end
if x.bad>=3 then
local de=false
for C,f in ipairs(x.kids)do if f.sch or f.tut then f.sch,f.tut,de=nil,nil,true end end
if de then a.news({'0uJ','0uJ'},0)end
x.bad=nil
end
end
local iM={1,3,5,7,9,11,13,15,18}local fN={'quarrel_money','quarrel_time','partner_ill','partner_offer','partner_day'}
local function gl()local q,c=a.st,W()if not c or c.dead then return end
local x,p=ag(),fE()if x.m and not p then
x.m,x.want=nil,nil
if c.sex~=2 then x.due=nil end
local ci=q.scenes
if ci then for j=#ci,1,-1 do if ci[j].a.p then table.remove(ci,j)end end end
aJ('kn_widow',{})
end
for k=1,2 do
local I,g='k'..k,jS(k)if g then x[I]=g.town
elseif x[I]then
aJ('kin_dead',{kin=k,f=k==1,c=x[I]})x[I]=nil
if not x.k1 and not x.k2 and x.hk and c.home and c.home.own then aJ('kin_house',{c=c.home.town})end
end
end
x.hk=c.home and c.home.kin and true or nil
if not p and#x.kids==0 and not x.k1 and not x.k2 then return end
Di(c,x,p)if p then
local i8,fO=q.day-(p.seen or 0),p.town~=c.town
if i8>21 or(fO and i8>10)then p.love=N(0,p.love-(fO and 3 or 2))elseif p.mate>=2 and p.love<90 then p.love=p.love+1 end
if p.rel<40 then p.rel=40 end
p.last=q.day
local nc=q0(p)if nc then p.home=c.home.plot end
local i={p=1,f=p.f}if p.love<=12 and aJ('leaving',i)then return end
if p.mate==2 and p.love>=75 and not p.asked and nc and aJ('wedding',i)then p.asked=q.day;return end
if p.asked and q.day-p.asked>120 then p.asked=nil end
if q.day%28==0 and x.want and not x.due and nc and p.love>=50 and p.f~=(c.sex==2)and#x.kids<6
and(p.f and p.age or E.age())<45 and a.rnd(4)==1 then
x.due,x.want=q.day+250+a.rnd(25),nil
aJ('expecting',i)end
end
if x.due and q.day>=x.due and(not p or q0(p))and aJ('born',{f=a.rnd(2)==1,i=a.rnd(12)})then x.due=nil;return end
for j,f in ipairs(x.kids)do
local i=e6(f)for C,ad in ipairs(iM)do
if i>=ad and f.done<ad and not f.away then
if i>ad+1 then f.done=ad
elseif aJ('k'..ad,{k=j,f=f.f})then f.done=ad;return
else break end
end
end
end
if not c3()then return end
if#x.kids>0 and q.day>=(x.kn or 0)and a.rnd(3)==1 then
local aE={}for j,f in ipairs(x.kids)do
local i=e6(f)if not f.away then
if f.sch==2 then aE[#aE+1]={'kn_snob',j,26*P}elseif f.sch==3 then aE[#aE+1]={'kn_night',j}end
if i>=8 and i<=16 then aE[#aE+1]={'kn_gift',j,20*P};aE[#aE+1]={'kn_fight',j};aE[#aE+1]={'kn_talk',j}end
end
end
local u=aE[1]and aE[a.rnd(#aE)]if u and u[1]~=x.lastKn and aJ(u[1],{k=u[2],f=x.kids[u[2]].f,v=u[3]})then x.lastKn,x.kn=u[1],q.day+70+a.rnd(90);return end
end
if q.day<x.gap then return end
local aE={}if q0(p)then for C,n in ipairs(fN)do aE[#aE+1]={n,{p=1,f=p.f}}end end
for j,f in ipairs(x.kids)do
if f.away and e6(f)>=18 then aE[#aE+1]={(f.bond>=60 and c.cash<40*P)and'k_help'or'k_letter',{k=j,f=f.f}}end
end
if not(c.home and c.home.kin)then
for k=1,2 do
local g=jS(k)if g and not g.sick then
local l=a.hash(q.seed,q.day,k)%4
aE[#aE+1]={g.age>=62 and l<2 and'kin_ill'or l%2==1 and'kin_parcel'or'kin_help',{kin=k,f=k==1,c=g.town}}end
end
end
if#aE>0 and a.rnd(3)==1 then
local u=aE[a.rnd(#aE)]if u[1]~=x.last then
local BT=u[1]=='kin_ill'and a.Household.bills(jS(u[2].kin))if BT or aJ(u[1],u[2])then x.last,x.gap=u[1],q.day+26+a.rnd(24)end
end
end
end
a.on('week',gl)a.on('year',function()local x=a.st.fam
if not x or W().dead then return end
for C,f in ipairs(x.kids)do
cJ(f)local i=e6(f)if i>=6 and i<=18 and not f.away then
local function v(k,B)if a.rnd(100)<=k then gz(f,B)end end
if f.sch==2 then v(48,4);v(40,5)elseif f.sch==3 then v(45,4);v(45,2);f.bond=N(0,f.bond-4)elseif(f.edu or 1)>=2 then v(22,4)end
if f.tut then v(60,4)end
if f.bond>=70 then v(18,a.rnd(6))end
end
if f.sch and i>17 then f.sch=nil end
if f.tut and i>18 then f.tut=nil end
end
end)local uG=_.year
_.year=function()local q=a.st
for C,g in ipairs(q.hero.pp)do
if g.sick and g.kin then g.age=250 end
if g.mate and g.mate>=2 and g.work==0 then g.work=uC(q.towns[g.town],g.n+q.day)end
end
return uG()end
function fk.heirs()local x,F=ag(),{}for j,f in ipairs(x.kids)do if e6(f)>=1 then F[#F+1]=j end end
table.sort(F,function(i,e)return x.kids[i].b<x.kids[e].b end)local p=fE()if p and p.mate>=2 and p.age<82 then F[#F+1]='sp'end
if#F==0 then F[1]='far'end
return F
end
local function ww()local q=a.st
local l=a.hash(q.seed,q.hero.dead and q.hero.dead.day or q.day,71)local v={f=l%2==0,n=l//2%12+1,age=18+l//24%12,st={}}for B=1,6 do v.st[B]=2+a.hash(l,B,9)%5 end
return v
end
local function FU(ah,d2)local n=ah:match('%S+$')or''
if a.ru then
local aH=n:gsub('а$','')if aH:match('ов$')or aH:match('ев$')or aH:match('ёв$')or aH:match('ин$')then n=d2 and aH..'а'or aH end
local vG=n:match('^(.*)ский$')or n:match('^(.*)ская$')if vG then n=vG..(d2 and'ская'or'ский')end
end
return n
end
function fk.continueAs(j)local q,ay,x=a.st,a.st.hero,ag()if not ay.dead then return false end
local p=fE()local f=type(j)=='number'and x.kids[j]or nil
local bw=j=='far'and ww()or nil
if not(f or bw or j=='sp'and p)then return false end
local j5,e8=a.Household.share(j)
local dk=0
if f then cJ(f);dk=N(0,16-e6(f));q.day=q.day+dk*336 end
local aw=f or bw or p
local be=f and e6(f)or aw.age
local d2=aw.f and true or false
local ab=ay.home
if ab and not w.isOpen(q.towns[ab.town],ab.plot)then ab=nil end
if ab and ab.kin then ab={town=ab.town,plot=ab.plot,rent=true,owe=0}end
local aL=ab and ab.town or ay.town
local c={town=aL,age0=be,day0=q.day,cash=ay.cash,bank=ay.bank,health=100,energy=100,food=80,mood=50,clean=70,stock=ay.stock,edu=1,learnt=0,skill=5,did={},tried={},pp={},seen=ay.seen or{},shifts=0,hurt={},
sex=d2 and 2 or 1,n=aw.n,s=ay.s or ay.fam or 1,fam=ay.fam,traits={},home=ab,born=aL,things=ay.things,fame=ay.fame}c.seen[aL]=true
if ay.name then fI.f,fI.n=d2,aw.n;c.name=c2(fI)..' '..FU(ay.name,d2)end
local ou={}if f then
c.look,c.stats=n8(f),f.st
c.edu=V((f.edu or 1)-1,0,3)c.skill=V((f.lv or 5)+N(0,be-18)*2,5,60)if p and p.mate>=2 and p.age+dk<80 then
p.age,p.kin,p.rel,p.last=p.age+dk,p.f and 1 or 2,80,q.day
p.mate,p.love,p.seen,p.eve,p.gift,p.asked=nil,nil,nil,nil,nil,nil
c.pp[1]=p
end
for B,D in ipairs(x.kids)do
if B~=j then
local g={f=D.f,n=D.n,s=c.s,age=e6(D),town=aL,rel=V(40+D.bond//3,40,80),met=q.day,lent=0,home=ab and ab.plot or 0,work=0,look=n8(D)}g.sibling=true
g.contest=ay.testament and(ay.testament[B]or 0)<(ay.testament[j]or 0)or nil
c.pp[#c.pp+1]=g
if g.age>=16 then ou[#ou+1]=g end
end
end
elseif bw then
c.look,c.stats=a.Face.random(c.sex,bw.n*131+bw.age),bw.st
c.skill=10+(be-18)*2
else
c.look,c.stats,c.s=tm(p),tp(p),p.s or c.s
c.name=nil
c.skill=V(10+(be-18),10,50)
for C,g in ipairs(ay.pp)do if g~=p and not g.kin then g.rel=N(10,g.rel*8//10);c.pp[#c.pp+1]=g end end
end
a.Legacy.bequeath(ay,c,dk)a.Archive.inherit(ay,c)q.mil=nil
for C,g in ipairs(c.pp)do g.course,g.grad,g.lessons,g.discuss=nil,nil,nil,nil end
c.accounts,c.booksFrom={},q.day
q.hero=c
a.Bio.init(q)if c.health>E.top()then c.health=E.top()end
local wF=f and 20 or bw and 50 or 10
a.pay('hero',{aL,'gov'},c.cash//100*wF,'estate')a.pay('bank',{aL,'gov'},c.bank//100*wF,'estate')a.Household.split(c,aL,j5,e8)
if f and(f.cash or 0)>0 then a.pay('world','hero',f.cash,'estate')end
q.fam={kids=j=='sp'and x.kids or{},gap=q.day+30,gen=x.gen+(j=='sp'and 0 or 1)}q.scenes={}a.news({'0uK','0uK'},0,be)
if dk>0 then a.news({'0uL','0uL'},0,dk)end
if a.Story then a.Story.start('legacy',aL)end
if j=='sp'then aJ('kn_widow',{})elseif bw then aJ('kn_far',{})end
if a.Map then a.Map.center,a.Map.sel,a.Map.trace,a.Map.pin=nil,nil,nil,nil end
a.fire('begin')a.Pulse.inherit(ay,c,f,bw,ou)a.save()s.home('hero')return true
end
local mb={{'0uM','0uM'},{'0uN','0uN'},{'0uO','0uO'}}local Ax={{'0uP','0uP'},{'0uQ','0uQ'},{'016','016'},{'017','017'}}
local rs={{'0uR','0uR'},{'015','015'},{'016','016'},{'017','017'}}local function p5(f)if f.sch and e6(f)<=17 and not f.away then return f.sch==2 and d(-3612)or d(-3613)end
return G((f.away or e6(f)>=18)and rs[f.edu or 1]or Ax[f.edu or 1])end
local function mh(t,h,m,r,y)t:rect(h,m,r,12)y=(r-4)*V(y,0,100)//100
if y>0 then s.fill(h+2,m+2,y,8)end
end
local function dk(k)return a.F(d(-3614),k)end
local function rc(o)return a.money(o)..d(-818)end
local function DZ(e,c,x,p)local q=a.st
local bn=p.town==c.town
local bw=not bn and _.name(p)..d(-3615)..w.name(q.towns[p.town])..'.'e[#e+1]={'b',d(-3616),function()a.pay('hero',{c.town,'biz'},3*P,'family')
q.min=q.min+120
p.eve,p.seen,p.last=q.day,q.day,q.day
p.love=V(p.love+5,0,100)E.fx({mood=13})a.note(d(-3617))end,a.span(120)..' · '..a.money(3*P),bw or p.eve==q.day and d(-3618)or qU(120)or dt(3*P)or nil}
local b=E.town()e[#e+1]={'b',bn and d(-3619)or d(-3620),function()a.pay('hero',{c.town,'biz'},8*P,'family')p.gift,p.seen=q.day,q.day
p.love=V(p.love+8,0,100)a.note(d(-3621))
end,a.money(8*P),(p.gift or-9)>q.day-7 and d(-3622)or not(w.has(b,'goods')or w.has(b,'food'))and d(-461)or dt(8*P)or nil}
if p.mate==1 then
e[#e+1]={'b',d(-3623),function()p.mate,p.love,p.home=2,V(p.love+6,0,100),c.home.plot
a.news({'0ue','0ue'},0,_.pairs(p))end,nil,not(bn and it())and d(-3625)or p.love<60 and d(-3626)or nil}
else
if not bn and it()then
e[#e+1]={'b',d(-3627),function()a.pay('hero',{c.town,'biz'},15*P,'family')p.town,p.home,p.work=c.town,c.home.plot,uC(b,p.n+q.day)p.love,p.seen=p.love-5,q.day
a.news({'0ui','0ui'},0,w.pair(b))
end,a.money(15*P),p.love<50 and d(-3629)or dt(15*P)or nil}end
if p.f~=(c.sex==2)then
e[#e+1]={'b',x.due and d(-3630)or x.want and d(-3631)or d(-3632),function()
if x.due then a.note(d(-3633)..N(1,(x.due-q.day)//7))else x.want=not x.want or nil end
end}end
end
e[#e+1]={'b',d(-3634),function()s.ask(d(-3635),d(-3636),d(-3634),function()hV({'0ur','0ur'})end)end}
end
as.family=function()local q,c,x=a.st,W(),ag()local p=fE()local e=as.tree()table.insert(e,2,{'g',{d(-3638),s.link('legacy')},{d(-3639),s.link('testament')}})e[1]={'h',d(-972)..(x.gen>1 and' · '..d(-3640)..x.gen or'')}
if p then
e[#e+1]={'bar',_.name(p)..d(-3641),p.love}DZ(e,c,x,p)else
e[#e+1]={'t',d(-3642)}
e[#e+1]={'b',d(-985),s.link('people')}end
for j=6,#x.kids do
local f=x.kids[j]e[#e+1]={'b',ix(f)..', '..e6(f),function()s.go('kid',j)end,f.away and d(-3643)or d(-3644)}end
local gM,e3,aA,mG=pu(c,x,p)
if gM+e3+aA+mG>0 then
e[#e+1]={'s',a.F(d(-3645),a.money(e3),(gM+1)//2)}if aA+mG>0 then
local a2={}if aA>0 then a2[1]=a.F('{1} — {2}',c2(p),a.money(tA(a.st.towns[p.town],aA)))end
for C,f in ipairs(x.kids)do if f.work then a2[#a2+1]=a.F('{1} — {2}',G(xt(f)),a.money(tA(a.st.towns[f.wt],tc(c,f))))end end
e[#e+1]={'s',d(-3646)
..table.concat(a2,', ')..'.'}end
if x.kids[1]then e[#e+1]={'s',d(-3647)}end
end
local b=E.town()if w.has(b,'heal2')and#x.kids<5 and it()and(c.home.own or p and p.mate>=2)then
e[#e+1]={'b',d(-3648),function()x.adopt=q.day
local d2=a.rnd(2)==1
aJ('adopt',{nm=sQ(d2,a.rnd(12)),f=d2,m=3+a.rnd(6)})end,a.money(25*P),x.adopt and q.day-x.adopt<30 and d(-3649)or nil}
end
return e
end
s.dealsMore[#s.dealsMore+1]={{'0FC','0FC'},'family'}as.kid=function(j)local q,c,x=a.st,W(),ag()local f=x.kids[j]if not f then return{{'h',d(-972)}}end
cJ(f)local i=e6(f)local e={{'h',ix(f)..', '..i},{'s',(f.f and d(-3650)or d(-3651))..string.format('%02d.%02d.%d',f.b%28+1,f.b%336//28+1,q.y0+f.b//336)},
{'img',134,function(t,h,m)s.round(h,m,116,128)a.Face.draw(t,h+4,m+6,1.08,n8(f),i,f.bond>=60 and 1 or f.bond<25 and 2 or nil)s.text(h+128,m+4,d(-3346)..f.bond..'/100',18)mh(t,h+128,m+28,320,f.bond)local n=i<7 and d(-3652)or d(-3653)..p5(f)..'.'
if f.lv then n=n..' '..d(-3654)..f.lv..'/100.'end
local cQ=s.wrap(n,17,318)for k=1,L(#cQ,4)do s.text(h+128,m+48+(k-1)*21,cQ[k],17)end
end},{'s',d(-3655)..G(uR[f.ch])},{'img',84,function(t,h,m)
for B=1,6 do
local dc,dj=h+(B-1)%2*232,m+(B-1)//2*26
s.text(dc,dj,G(E.STATS[B][1]),16)t:rect(dc+138,dj+5,62,10)s.fill(dc+140,dj+7,58*f.st[B]//7,6)s.bold(dc+206,dj,tostring(f.st[B]),16)end
end}}if not f.away and i<18 then
e[#e+1]={'b',d(-3656),function()s.go('parenting',j)end,a.Household.style(f)}
end
if f.away then
e[#e+1]={'b',d(-531),function()a.pay('hero',{c.town,'gov'},3,'family')q.min=q.min+30
f.mail,f.bond=q.day,V(f.bond+4,0,100)a.note(d(-3657))end,a.span(30)..' · '..a.money(3),(f.mail or-9)>q.day-7 and d(-3658)
or not w.has(E.town(),'mail')and d(-461)or qU(30)or dt(3)or nil}if i>=18 then
local K=V(c.cash//10,10*P,50000*P)e[#e+1]={'b',d(-3659),function()
a.pay('hero','world',K,'family')f.cash,f.sent,f.bond=(f.cash or 0)+K,q.day,L(100,f.bond+7)a.note(ix(f)..': '..d(-3660)..a.money(K)..d(-3661))
end,a.money(K),(f.sent or-99)>q.day-60 and ix(f)..': '..d(-3662)or dt(K)or nil}e[#e+1]={'r',d(-3663),a.money(f.cash or 0)}end
elseif f.sch~=3 then
local function Af(aF,du,a6)return function()q.min=q.min+aF;f.day=q.day;E.fx({energy=-du});a6()end,not(it()or not c.home)and d(-3664)or f.day==q.day and d(-3665)
or c.energy<du+5 and d(-1447)or qU(aF)or nil
end
local a6,aj=Af(60,4,function()f.bond=V(f.bond+4,0,100)E.fx({mood=10})local B=a.rnd(6)local cB=a.rnd(14)==1 and gz(f,B)a.note(d(-3657)..(cB and' '..G(E.STATS[B][1])..' +1.'or''))
end)e[#e+1]={'b',i<10 and d(-3666)or d(-3667),a6,a.span(60),aj}if i>=8 then
a6,aj=Af(120,10,function()f.lv=L(N(5,c.skill*7//10),(f.lv or 0)+1)f.bond=V(f.bond+2,0,100)a.note(d(-975)..': '..f.lv..'/100')
end)e[#e+1]={'b',d(-3668),a6,a.span(120),aj}end
end
if not f.away then e[#e+1]={'b',d(-3669),function()s.go('upbring',j)end}end
e[#e+1]={'s',d(-3670)}
return e
end
as.upbring=function(j)local c,x=W(),ag()local f=x.kids[j]if not f then return{{'h',d(-972)}}end
local i=e6(f)local C,e3=pu(c,x,fE())local ah=ix(f)local function oq(n)return function()local b=c.home and a.st.towns[c.home.town]or E.town()
local al=n==2 and iN.priv or n==3 and iN.board or 0
local aj=(i<7 and d(-3671))or(i>17 and d(-3672))or(n<3 and not w.has(b,'study1')and d(-3673))
if aj then a.note(ah..': '..aj);return end
if al>0 and c.cash<al*4 then a.note(dt(al*4));return end
f.sch,f.edu=n>1 and n or nil,N(f.edu or 1,2)a.note(ah..': '..(n==3 and d(-3674)
or n==2 and d(-3675)or d(-3676)))end
end
local e={{'h',d(-3677)..ah},{'s',d(-3678)..rc(e3)},
{'gap',6},{'t',d(-3679)},{'b',d(-3680),oq(1),d(-3681)},{'b',d(-3682),oq(2),rc(iN.priv)},{'b',d(-3683),oq(3),rc(iN.board)},{'s',a.F(d(-3684),i<7 and d(-3685)or p5(f))..' '..d(-3686)},
{'gap',6},{'t',d(-3687)},{'b',f.tut and d(-3688)or d(-3689),function()if not f.tut and(i<6 or i>18)then a.note(ah..': '..d(-3690));return end
if not f.tut and c.cash<iN.tut*2 then a.note(dt(iN.tut*2));return end
f.tut=not f.tut or nil
a.note(ah..': '..(f.tut and d(-3691)or d(-3692)))
end,rc(iN.tut)}}return e
end
local function dq(t,h,m,r,c,i,e,a6)if a6 then s.round(h,m,r,c);s.hit(h,m,r,c,a6)else t:rect(h,m,r,c)end
s.bold(h+5,m+3,i,17)if e then s.text(h+5,m+24,e,15)end
end
as.tree=function()local c,x=W(),ag()local p=fE()local cB={}
for k=1,2 do cB[#cB+1]=jS(k)end
local fo=x.kids
local k=L(5,#fo)local e={{'h',d(-3693)..(x.gen>1 and' · '..d(-3640)..x.gen or'')},{'img',(cB[1]and 80 or 0)+56+(k>0 and 100 or 0),function(t,C,m)local da=118
if cB[1]then
local r=464//#cB
s.text(14,m,d(-3694),16);m=m+22
for j,g in ipairs(cB)do
local h=8+(j-1)*r
dq(t,h,m,r-18,46,_.name(g),dk(g.age))if j<#cB then t:line(h+r-18,m+23,h+r,m+23)end
end
da=8+(#cB-1)*r+(r-18)//2
t:line(da,m+46,da,m+58);m=m+58
end
t:line(da,m,118,m);t:line(118,m,118,m+4);m=m+4
dq(t,8,m,220,48,E.name(c),dk(E.age())..d(-3695))if p then
dq(t,252,m,220,48,_.name(p),dk(p.age)..' · '..(p.mate<3 and G(mb[p.mate])or p.f and d(-3696)or d(-3697)),function()s.go('person',p)end)
t:line(228,m+21,252,m+21);t:line(228,m+27,252,m+27)else s.text(256,m+14,d(-3698),17)end
m=m+48
if k==0 then return end
local r=464//k
local a_=p and 240 or 118
t:line(a_,m,a_,m+12);t:line(8+r//2-4,m+12,8+(k-1)*r+r//2-4,m+12)m=m+12
for j=1,k do
local f,h=fo[j],8+(j-1)*r
local a9=h+r//2-4
t:line(a9,m,a9,m+8)dq(t,h,m+8,r-8,k<=3 and 66 or 48,ix(f),dk(e6(f)),function()s.go('kid',j)end)if k<=3 then s.text(h+5,m+52,e6(f)<7 and d(-3644)or p5(f),14)end
end
end}}a.Pulse.tree(e,c)
if#fo>5 then e[#e+1]={'s',d(-3699)..(#fo-5)..d(-3700)}end
if k==0 then
e[#e+1]={'t',p and d(-3701)
or d(-3702)}end
return e
end
s.bare.heir=true
as.heir=function()local q,c,x=a.st,W(),ag()local e={{'h',d(-3703)},
{'t',d(-3704)},{'gap',6}}
if not c.dead then return e end
local p=fE()for C,j in ipairs(fk.heirs())do
local f=type(j)=='number'and x.kids[j]or nil
local bw=j=='far'and ww()or nil
local lN=f and cJ(f).st or bw and bw.st or tp(p)local be=f and e6(f)or bw and bw.age or p.age
local ah
if f then ah=ix(f)elseif bw then fI.f,fI.n=bw.f,bw.n;ah=c2(fI)else ah=_.name(p)end
local D={1,2,3,4,5,6}table.sort(D,function(h,H)if lN[h]==lN[H]then return h<H end return lN[h]>lN[H]end)if c.testament then
local bq,e8=a.Household.share(j)
e[#e+1]={'r',d(-3705),bq..'/'..e8}end
local function ub(B)return G(E.STATS[B][1])end
e[#e+1]={'img',116,function(t,h,m)s.round(h,m,448,108)s.hit(h,m,448,108,function()fk.continueAs(j)end)s.bold(h+12,m+7,ah..', '..be,21)
s.text(h+290,m+10,f and(f.f and d(-3706)or d(-3707))or bw and d(-3708)or p.f and d(-3696)or d(-3697),17)s.text(h+12,m+35,f and(be<7 and d(-3644)or p5(f))or bw and d(-3709)or d(-3710),17)
s.text(h+12,m+58,ub(D[1])..' '..lN[D[1]]..' · '..ub(D[2])..' '..lN[D[2]]..' · '..d(-3711)..a.lower(ub(D[6]))..' '..lN[D[6]],16)s.text(h+12,m+81,f and G(uR[f.ch])..((f.cash or 0)>0 and d(-3712)..a.money(f.cash)or'')or bw and d(-3713)or d(-3714),16)
s.chevron(h+432,m+46)end}end
return e
end
local nH=as.dead
as.dead=function()local e=nH()if a.st and a.st.hero and a.st.hero.dead then
table.insert(e,#e,{'b',d(-3703),s.link('heir')})end
return e
end
end
do
local a=Sim
local sG={['\\']='\\\\',['"']='\\"',['\n']='\\n'}local function Dt(i,e)return tostring(i)<tostring(e)end
local function cy(y,F,iW)if#F>=192 then
iW[#iW+1]=table.concat(F)for j=#F,1,-1 do F[j]=nil end
end
local lR=type(y)
if lR=='number'then F[#F+1]=string.format('%d',y)elseif lR=='boolean'then F[#F+1]=y and'T'or'F'elseif lR=='string'then F[#F+1]='"'..y:gsub('[\\"\n]',sG)..'"'elseif lR=='table'then
F[#F+1]='{'local k=0
while y[k+1]~=nil do k=k+1 end
for j=1,k do cy(y[j],F,iW);F[#F+1]=','end
local eY
for f in pairs(y)do if not(math.type(f)=='integer'and f>=1 and f<=k)then eY=eY or{};eY[#eY+1]=f end end
if eY then
table.sort(eY,Dt)for C,f in ipairs(eY)do
if type(f)=='string'then assert(f:match('^[%a_][%w_:]*$'),'invalid save key: '..f)
else assert(math.type(f)=='integer','invalid save index')end
F[#F+1]=type(f)=='number'and'['..f..']='or f..'='cy(y[f],F,iW);F[#F+1]=','end
end
F[#F+1]='}'else error('cannot be saved: '..lR)end
end
function a.dump(y)local F,iW={},{}
cy(y,F,iW)local ec=table.concat(F)if#iW==0 then return ec end
iW[#iW+1]=ec
return table.concat(iW)end
local function dv(n,j)local o=n:sub(j,j)if o=='{'then
local b,k={},0
j=j+1
while true do
o=n:sub(j,j)if o=='}'then return b,j+1 end
local I
if o=='['then
local B=n:find(']',j,true)assert(n:sub(B+1,B+1)=='=');I=assert(math.tointeger(n:sub(j+1,B-1)));j=B+2
else
local i,e=n:find('^[%a_][%w_:]*=',j)if i then I=n:sub(i,e-1);j=e+1
elseif o=='e'and n:sub(j,j+4)=='ec_-='then
I,j='ec_-',j+5
end
end
local y
y,j=dv(n,j)if I then b[I]=y else k=k+1;b[k]=y end
if n:byte(j)~=44 then error('missing comma')end
j=j+1
end
elseif o=='"'then
local B=j+1
while true do
local p=n:find('["\\]',B)if n:sub(p,p)=='"'then
local eT=n:sub(j+1,p-1)if eT:find('\\',1,true)then eT=eT:gsub('\\(.)',function(u)return u=='n'and'\n'or u end)end
return eT,p+1
end
B=p+2
end
elseif o=='T'then return true,j+1
elseif o=='F'then return false,j+1
else
local i,e=n:find('^-?%d+',j)return assert(math.tointeger(n:sub(i,e))),e+1
end
end
function a.parse(n)local b,j=dv(n,1)assert(j==#n+1,'trailing save data')return b
end
local ke,l2,np='sim.txt','simb.txt','simhead.txt'local ot,jG,hp
local function lK(ah)local ac,n=pcall(ctx.storage.read,ctx.storage,ah)if ac and type(n)=='string'then return n end
end
function a.writeFile(ah,kw)if not kw then return false end
local ac,gE,dm=pcall(ctx.storage.write,ctx.storage,ah,kw)return ac and gE~=false and not(gE==nil and dm)and lK(ah)==kw
end
local function we(n,k)local y,j=k,1
while j+15<=#n do
local i,e,o,v=string.unpack('<i4i4i4i4',n,j)y=((((y*33+i)*33+e)*33+o)*33+v)&0xffffffff
j=j+16
end
for B=j,#n do y=(y*33+n:byte(B))&0xffffffff end
return(y~(y>>16))&0x7fffffff
end
local function oh(n)if type(n)~='string'or n:sub(1,3)~='S1{'then return end
if n:sub(-1)=='}'then return 0 end
local k=tonumber(n:match('\n#(%d+)$'))if k and math.type(k)=='integer'and k<2147483647 then return k end
end
local function si()local i,e=lK(ke),lK(l2)local h,m=oh(i)or-1,oh(e)or-1
ot=math.max(ot or 0,h,m)if m>h then return e,l2,i,ke end
return i,ke,e,l2
end
local function sp(n)local k=oh(n)if not k then return end
local CJ,K=n:match('()\n!(%d+)\n#%d+$')
local eT=n:sub(3,(CJ or n:find('\n#%d+$')or#n+1)-1)if K and we(eT,k)~=tonumber(K)then return end
local q=a.parse(eT)local c=type(q)=='table'and q.hero
if type(c)~='table'or q.v~=3 or type(q.towns)~='table'or not q.towns[c.town]or type(q.roads)~='table'or type(q.day)~='number'or type(q.y0)~='number'
or type(c.pp)~='table'or type(c.cash)~='number'or type(q.land)~='string'then return end
if not a.W.sizeOf(q.sz or 3)or type(q.seed)~='number'or type(q.rng)~='number'or type(q.min)~='number'or type(q.world)~='number'or type(c.did)~='table'or type(c.age0)~='number'or type(c.day0)~='number'
or type(c.health)~='number'or type(c.bank)~='number'then return end
for z,b in ipairs(q.towns)do
if b.id~=z or type(b.cells)~='table'or type(b.plots)~='table'then return end
end
for C,br in ipairs(q.roads)do
if not q.towns[br[1]]or not q.towns[br[2]]then return end
end
for C,pF in ipairs(q.diary or{})do if type(pF)~='table'then return end end
a.fire('decode',q)return q,eT
end
function a.saved()if not(ctx and ctx.storage)then return end
if jG then return lK(jG)end
local i=si()if oh(i)then return i end
end
local function ur()
local c=a.st.hero
hp={name=c.name,n=c.n,s=c.s,sex=c.sex,age=a.Hero.age(),year=a.year()}local kw=a.dump(hp)if lK(np)~=kw and not a.writeFile(np,kw)then
pcall(ctx.storage.remove,ctx.storage,np)if a.Log then a.Log.err('save','header write failed')end
end
end
function a.saveTitle()if not(ctx and ctx.storage)then return end
if hp==nil then
local n=lK(np)local ac,c=pcall(a.parse,n or'')if ac and type(c)=='table'and type(c.age)=='number'and type(c.year)=='number'then hp=c
elseif n and n:sub(1,1)~='{'then hp=n
else hp=a.saved()and''or false end
end
if not hp then return end
if type(hp)=='table'then
local ac,ah=pcall(a.Hero.name,hp)return ac and type(ah)=='string'and ah..', '..hp.age..' · '..hp.year or''end
local dp,du=hp:match('^([^\n]*)\n?(.*)$')
return not a.ru and du~=''and du or dp
end
function a.prepareSave()if jG or not(ctx and ctx.storage)then return end
local i,x,e,t=si()if oh(i)then
local ac,q=pcall(sp,i)if not ac and tostring(q):find('memory',1,true)then error(q,0)end
jG=ac and q and x or t
elseif e then jG=t end
end
local function wj(eT)a.prepareSave()local jQ=jG==l2 and ke or l2
local k=ot+1
local kw='S1'..eT..'\n!'..we(eT,k)..'\n#'..k
if not a.writeFile(jQ,kw)then return false end
ot,jG=k,jQ
return true
end
local function Ff()a.fire('beforeSave')a.st.build=a.ver
local eT=a.dump(a.st)a.collect()return wj(eT)end
local function wK(dm)a.saveError=true
a.note(a.L('Не удалось сохранить игру. Проверьте свободное место и повторите.','Save failed. Check free space and try again.'))
if a.Log then a.Log.err('save',dm or'write failed')end
return false
end
function a.save()if not(a.st and a.st.hero)or a.st.hero.dead or not(ctx and ctx.storage)then return false end
local ac,gE=pcall(Ff)if not ac or not gE then return wK(gE)end
a.saveError=nil
ur()a.fire('saved')if a.Log then a.Log.keep()end
return true
end
function a.readFile(ah)if not(ctx and ctx.storage)then return end
local ar,pd,zh
for C,x in ipairs({ah,ah..'b'})do
local n=lK(x)if n then
local f=tonumber(n:match('\n#(%d+)$'))or 0
local d4,b=pcall(a.parse,(n:gsub('\n#%d+$','')))if d4 and type(b)=='table'and(not pd or f>pd)then ar,pd,zh=b,f,x end
end
end
return ar,pd,zh
end
function a.keepFile(ah,eT)if not(ctx and ctx.storage)then return false end
local C,k,x=a.readFile(ah)
local ac=a.writeFile(x==ah..'b'and ah or ah..'b',eT..'\n#'..((k or 0)+1))if not ac and a.Log then a.Log.err('save',ah..' write failed')end
return ac
end
local function xl(q)a.fire('load',q)if q.build~=a.ver then q.news={}end
a.W.size(q.sz)a.st,a.W.own,a.W.graph,a.Town.cache=q,nil,nil,{}
a.W.riv,a.W.nets=nil,nil
if a.Map then a.Map.forget();a.Map.center,a.Map.sel,a.Map.trace,a.Map.pin=nil,nil,nil,nil end
if a.TownArt then a.TownArt.forget()end
a.W.reach(-1)a.saveError,a.recovered=nil,nil
return true
end
function a.restore(n)if not(ctx and ctx.storage)then return false end
local ac,q,eT=pcall(sp,n)if not ac or not q then return false end
if not wj(eT)then return wK()end
xl(q)ur()return true
end
function a.load()if not(ctx and ctx.storage)then return false end
local i,x,e,t=si()for j=1,2 do
if i then
local ac,q=pcall(sp,i)
if ac and q then
jG=x
xl(q)ur()if j==2 then
a.recovered=a.L('Загружена резервная копия.','Loaded the backup save.')a.note(a.recovered)end
return true
end
if a.Log then a.Log.err('load','invalid '..x)end
end
i,x=e,t
end
return false
end
function a.forget()
if ctx and ctx.storage then
for C,ah in ipairs({ke,l2,np})do pcall(ctx.storage.remove,ctx.storage,ah)end
end
ot,jG,hp=nil,nil,false
a.fire('forgot')end
end
do
local a=Sim
local d,af,J,w,E,T,s,am=a.L,a.K,a.W,a.Town,a.Hero,a.A,a.U,a.Scene
local as=s.screens
local L,N,V=math.min,math.max,a.clamp
local eJ={}a.Things=eJ
local hj={'1 1 100 1850 9999 24 5 7 0 x','5 2 100 1850 9999 30 1 2 0 x','2 1 100 1850 9999 440 12 25 0 xo1','2 2 100 1850 9999 1120 14 30 0 xo1',
'3 1 100 1850 9999 720 25 30 0 x','4 2 100 1850 9999 360 8 10 0 x','6 2 100 1850 9999 960 28 60 0 x','6 3 100 1925 9999 2200 65 120 0 x','6 2 100 1910 9999 880 32 40 0 x','3 3 100 2000 9999 2600 2 3 0 x','6 1 100 1850 9999 320 4 0 0 xb1','6 2 100 1910 9999 640 8 0 0 xb2',
'6 2 100 1920 9999 1360 16 0 0 xb3','6 3 100 1955 9999 2480 26 0 0 xb4','5 1 100 1850 9999 240 7 10 0 xo3','5 3 100 1930 9999 1920 4 4 0 xo4','2 1 100 1850 9999 880 18 35 0 xo2','1 1 95 0 9999 40 4 5 0 n','1 1 55 0 9999 80 7 8 0 nE','1 2 45 1870 9999 160 10 14 0 ngS',
'1 2 70 0 9999 120 2 3 0 ng','1 1 70 0 9999 80 1 2 0 ng','1 2 75 1860 9999 160 4 8 0 ng','1 1 50 0 9999 160 9 7 0 ng','1 2 65 0 9999 200 12 10 0 ng','1 1 70 0 9999 120 8 7 0 ng','1 1 80 0 9999 120 2 3 0 ng','2 1 70 0 9999 560 16 30 45 kMo5',
'2 1 60 0 9999 240 5 12 30 kMo6','2 2 55 0 9999 360 3 40 40 kgMo7','2 2 45 0 9999 320 1 2 50 kgMo8','2 1 75 0 9999 160 6 15 50 k','2 1 55 0 9999 120 1 8 24 kZo7','2 2 60 1860 9999 280 2 2 10 kg','2 1 65 0 9999 200 3 4 35 k','3 2 45 0 9999 640 18 80 200 kM',
'3 2 45 1898 1965 1360 70 200 250 kH','3 1 55 1926 9999 1200 50 140 250 kHM','3 2 60 1951 9999 3400 140 600 300 kH','3 1 50 1870 9999 1520 90 250 260 kHM','3 1 55 0 9999 240 8 15 150 kgM','3 2 40 1895 9999 1280 11 16 180 k','3 1 65 1893 1975 320 20 50 120 kHM','3 1 55 0 9999 160 30 100 120 kgH',
'3 1 40 0 9999 80 32 90 500 kg','3 2 50 1905 9999 960 1 1 220 kgMo0','3 1 65 0 9999 200 10 30 70 k','4 1 70 0 9999 200 15 20 3 kgM','4 1 60 0 9999 120 3 3 12 kgM','4 1 55 0 9999 280 6 8 12 kM','4 1 55 0 9999 320 9 10 12 kM','4 2 45 0 9999 480 14 15 14 kM',
'4 1 60 0 9999 200 7 9 14 kg','4 2 45 1895 9999 360 8 10 12 kM','4 1 65 1850 9999 120 3 4 0 n','5 1 70 0 1962 160 3 3 0 n','5 1 70 1936 9999 240 1 1 6 k','5 1 65 1840 9999 120 4 4 5 kE','5 1 70 1860 9999 200 1 1 0 n','5 2 45 1890 9999 240 1 1 0 n',
'5 1 80 1865 9999 160 3 6 0 nM','6 1 80 0 9999 80 2 3 12 ko9','6 1 60 1900 9999 240 4 4 60 kM','6 1 60 1907 9999 280 8 13 80 kM','7 1 70 0 9999 80 3 20 1 fgW','7 1 60 0 9999 160 5 12 0 ngM','7 2 45 0 9999 280 3 6 150 fgM','7 2 40 0 9999 1200 1 1 400 kgMoa',
'7 1 80 1860 9999 80 0 0 0 n','7 1 100 0 9999 120 5 6 0 ngh0','7 1 100 0 9999 80 2 3 200 fgh1','7 1 100 0 9999 200 15 16 0 ngh2','7 1 100 0 9999 360 1 2 60 kgh3o8','7 1 100 0 9999 320 6 10 300 fgh4','7 1 100 0 9999 240 4 4 0 ngh5','7 1 100 0 9999 400 5 12 80 kgh6o8',
'7 1 100 0 9999 280 2 2 200 kgh7','7 1 100 0 9999 160 8 8 0 ngh8','7 1 100 0 9999 480 11 10 300 kgh9',}local jw=a.data(683,79,79,nil)local Be=a.data(762,11,11,nil)local gn=a.data(773,18,18,nil)local l7=a.data(791,20,20,nil)local uW={{'077','077'},{'0Br','0Br'},{'0EM','0EM'},{'0zZ','0zZ'},{'0za','0za'},{'0zb','0zb'},{'0zc','0zc'},{'0zd','0zd'}}local vv={'0ze','0ze'}
local AM={[0]=0,8,18,40,65}local em=#hj
local mq=1
local function cP()local q=a.st
local t=q.gear
if not t then t={w={},off={},loc={},b={},used={},cars={},cs={},bag=0,mech=0,mon=0};q.gear=t end
return t
end
local function iR()local c=a.st.hero;local e=c.things;if not e then e={};c.things=e end;return e end
local function az(j)return a.T(l7:get(j))end
local function hs(z)local v,o,n,m,H,g,fg,O,k,x=hj[z]:match('(%d+) (%d+) (%d+) (%d+) (%d+) (%d+) (%d+) (%d+) (%d+) (%S+)')return tonumber(v),tonumber(o),tonumber(n),tonumber(m),tonumber(H),tonumber(g),tonumber(fg),tonumber(O),tonumber(k),x
end
local function kA(z,x)return hj[z]:find(x,-9)~=nil end
local function j7(z)return hj[z]and hj[z]:match('o(%w)')end
local function ah(z)return a.T(jw:get(z)[1])end
local function iX(k)return k%10==0 and tostring(k//10)or k//10 ..'.'..k%10 end
local function aP(z)local k=a.st.hero.things;k=k and k[z];return type(k)=='number'and k or 0 end
local function hf(z)local e,t,n=iR(),cP(),j7(z)if not n or aP(z)<=0 or t.off[z]then return false end
for f in pairs(e)do if f<z and aP(f)>0 and not t.off[f]and j7(f)==n then return false end end
return true
end
local function fR()local fg,O=0,0
for z in pairs(iR())do
local k=aP(z)if hj[z]and k>0 then
local C,C,C,C,C,C,r,y=hs(z)if hf(z)then k=k-1 end
fg,O=fg+r*k,O+y*k
end
end
return fg,O
end
local function mn()local t,c=cP(),a.st.hero;local y=t.cars[t.car or 0];if y and y.t==c.town then return y end end
local function eE()local c,t=a.st.hero,cP()local fg=80+20*(c.stats and c.stats[1]or 4)-(c.body and a.BodyParts.works(c,'legs')>=1 and 40 or 0)local O=40+AM[t.bag]*10
local y=mn()if y then local o=gn:get(y.m);fg,O=fg+o.kg*10,O+o.l*10 end
return fg,O
end
local function fC(z)
local n=j7(z)if n and aP(z)==0 then
local c3=true
for f in pairs(iR())do if hf(f)and j7(f)==n then c3=false end end
if c3 then return end
end
local C,C,C,C,C,C,r,y=hs(z)local fg,O=fR()local ej,kM=eE()if fg+r>ej then return d(-3945)end
if O+y>kM then return d(-3946)end
end
local function bP(z,dJ)local e,t=iR(),cP()local k=aP(z)e[z]=k+1
if k==0 then
local C,C,C,C,C,C,C,C,fQ=hs(z)if fQ>0 then t.w[z]=dJ or fQ end
if z==4 then a.st.hero.dress=100 end
end
end
local function dX(z)local e,t=iR(),cP()local k=aP(z)if k<=0 then return false end
local C,C,C,C,C,C,C,C,fQ=hs(z)e[z]=k>1 and k-1 or nil
t.w[z]=k>1 and fQ>0 and fQ or nil
if k==1 then t.off[z]=nil end
return true
end
local function it(b)local ab=a.st.hero.home;return ab~=nil and ab.town==b.id end
local function bd(bz,i)a.news(bz,0,i)end
local k2
local function jR(b)local q=a.st
if k2 and k2.t==b.id and k2.day==q.day and k2.seed==q.seed then return k2 end
local bD=w.pop(b)local C,m=J.xy(b.cells[1])local f_=w.count(b,'factory')+w.count(b,'plant')+w.count(b,'workshop')>0
k2={t=b.id,day=q.day,seed=q.seed,cls=bD<150 and 1 or bD<1500 and 2 or 3,food=w.has(b,'food'),goods=w.has(b,'goods'),med=w.has(b,'medicine')or w.has(b,'heal1'),z=L(3,m*3//J.h+1),sea=w.count(b,'fishery')+w.count(b,'port')>0,made=f_,mart=w.count(b,'market')>0 or w.has(b,'ads'),pay=w.wage(b,100)}
return k2
end
local function ga()return a.year()*12+a.month()end
local function xO(b,z,ag)return ag.made and kA(z,'M')and a.hash(b.id,z,7)%3==0 end
local function gJ(b,z,ag,dg)local v,eL,bE,a_,au,C,C,C,C,ba=hs(z)local m=a.year()if m<a_ or m>au then return 0 end
if v==1 then if not ag.food then return 0 end elseif v==5 then if not ag.med then return 0 end elseif not ag.goods then return 0 end
if z<18 then return ag.cls>=eL and 3+(b.id+z)%6 or 0 end
local bn=ba:match('h(%d)')if bn then return b.id%10==tonumber(bn)and 4 or 0 end
if xO(b,z,ag)then return 6+b.id%4 end
if ag.cls<eL or ag.cls==1 and v==4 then return 0 end
local eU=bE-(ag.cls==1 and 22 or ag.cls==2 and 6 or 0)if ba:find('S',1,true)then eU=eU+(ag.z==3 and 45 or ag.z==1 and-22 or 0)end
if ba:find('Z',1,true)and ag.z~=3 then eU=eU-40 end
if ba:find('E',1,true)then eU=eU+(ag.sea and 45 or-35)end
if ba:find('W',1,true)then local A=a.month();eU=eU+(A>=4 and A<=9 and 25 or-35)end
if(a.hash(b.id*97+z*13,5)%100+a.hash(b.id*89+z*7,dg)%100)//2>=eU then return 0 end
return 2+a.hash(b.id+z,dg+9)%4+(ag.cls>=3 and 2 or 0)end
local function bh(b,z)local ag,t=jR(b),cP()
local p=ag.q
if not p then
p={}local dg=ga()for f=1,em do p[f]=gJ(b,f,ag,dg)end
ag.q=p
end
return p[z]-(t.b[b.id*100+z]or 0)end
local function cL(b,z)local ag=jR(b)local C,C,C,C,C,g,C,C,C,ba=hs(z)local A=100
if z>=18 then
local bn=ba:match('h(%d)')if bn then A=b.id%10==tonumber(bn)and 80 or 145
else
local ht=xO(b,z,ag)A=ht and 65 or 85+a.hash(b.id*53+z,8)%31
if ag.cls==1 and not ht then A=A*112//100 end
if ba:find('S',1,true)then A=A*(ag.z==3 and 60 or ag.z==1 and 160 or 100)//100 end
end
end
return N(1,a.px(g*A//100*ag.pay//100)),g
end
local function qs(b,z)
local g=cL(b,z)local C,C,C,C,C,C,C,C,fQ,ba=hs(z)if z<18 then return N(1,g*55//100)end
if ba:find('h%d')then return N(1,g*8//10)end
if z==68 then return g*3//4 end
local r=cP().w[z]return N(1,g*(fQ>0 and r and V(r*100//fQ,20,100)or 100)//200)
end
local function cn()local c=a.st.hero
if c.jail or c.army or c.dead then return d(-3947)end
if a.st.min>=720 then return a.F(d(-465),a.clock(720))end
end
local function cf(z)
if z==1 then return a.st.hero.stock>=2 end
local bF=hj[z]:match('b(%d)')if bF then return cP().bag==tonumber(bF)end
return aP(z)>0
end
local function nC(b,z,fO)local c,t=a.st.hero,cP()local aj=cn()if aj then return aj end
if bh(b,z)<=0 then return d(-3948)end
local g=cL(b,z)if c.cash<g then return d(-3949)end
local bF=hj[z]:match('b(%d)')if bF then
if tonumber(bF)<=t.bag then return d(-3950)end
elseif z==1 then
if c.stock>18 then return d(-471)end
elseif not fO then
if z==7 and aP(7)>0 then return d(-3951)end
aj=fC(z)if aj then return aj end
end
local cy=not fO and j7(z)and aP(z)==0
a.pay('hero',{b.id,'biz'},g,'goods')t.b[b.id*100+z]=(t.b[b.id*100+z]or 0)+1
if bF then t.bag=tonumber(bF)elseif z==1 then c.stock=c.stock+2
elseif fO then t.loc[b.id*100+z]=(t.loc[b.id*100+z]or 0)+1;return d(-3952)else
local c2=aP(z)==0
bP(z)
local u=jw:get(z)if c2 and u.start then eJ.fx(u.start,b)end
if cy and hf(z)then return a.T(u[1])..d(-3953)end
end
end
local function Fk(b,z)local c,t=a.st.hero,cP()
local aj=cn()if aj then return aj end
if not cf(z)or hj[z]:find('b%d')then return d(-3954)end
local aA=qs(b,z)if b.biz<aA then return d(-3955)end
if z==1 then c.stock=c.stock-2 else dX(z)end
a.pay({b.id,'biz'},'hero',aA,'goods')t.b[b.id*100+z]=(t.b[b.id*100+z]or 0)-1
end
local function e9(b)local t,F,ag=cP(),{},jR(b)if w.count(b,'market')==0 then return F end
local dg,m=ga(),a.year()for f=1,ag.cls+1 do
local z=18+a.hash(b.id*41+f*17,dg+3)%(em-17)
for C=18,em do
local C,C,C,a_,au,g,C,C,fQ,ba=hs(z)if ba:sub(1,1)=='k'and fQ>=30 and not ba:find('h%d')and g>=200 and m>=a_ and m<=au+25 then break end
z=z>=em and 18 or z+1
end
local iY=t.used[b.id*100+z]for C,D in ipairs(F)do iY=iY or D==z end
if not iY then F[#F+1]=z end
end
return F
end
local function z_(b,z)local C,C,C,C,C,g=hs(z);return N(1,g*(30+a.hash(z+b.id,ga())%20)//100)end
local function B1(b,z)local c,t=a.st.hero,cP()local aj=cn()if aj then return aj end
local g=z_(b,z)if c.cash<g then return d(-3949)end
if aP(z)>0 then return d(-3956)end
local ab=kA(z,'H')and it(b)if not ab and fC(z)then return d(-3957)end
local CF=a.hash(z*3+b.id,ga()+1)%100<22
a.pay('hero',{b.id,'folk'},g,'goods')t.used[b.id*100+z]=true
if CF then return d(-3958)end
if ab then t.loc[b.id*100+z]=(t.loc[b.id*100+z]or 0)+1;return d(-3952)end
local C,C,C,C,C,C,C,C,fQ=hs(z)bP(z,N(4,fQ//2))return d(-3959)end
function eJ.fx(an,b)a.Self.apply(an,{why='ill',town=b,unit=1,to='biz',pay='goods'})end
local function hD(z)local c,b=a.st.hero,E.town()
if aP(z)<=0 then return end
local u=jw:get(z)local at=a.T(u[1])..'. 'if z==2 then
local xT=T.by.medicine
local aj=xT.test(c)if aj then return aj end
dX(z)return xT.run(c)end
if not kA(z,'n')then return end
local an=u.fx or{}if an.food and c.food>=96 and not an.mood then return d(-3960)end
dX(z)if u.lottery then
local l=a.rnd(1000)local fZ=(l<=2 and 250 or l<=12 and 40 or l<=50 and 10 or l<=143 and 3 or 0)*40
if fZ==0 then E.fx({mood=-1});return at..az(12+a.rnd(3))end
a.pay('world','hero',fZ,'lottery')E.fx({mood=fZ>=400 and 12 or 5})return at..a.money(fZ)..d(-3961)
end
eJ.fx(an,b)at=at..a.T(u[2])..'.'if u.risk and a.rnd(100)<=u.risk[1]then eJ.fx(u.risk[2],b);at=at..' '..a.T(u.risk[3])end
local fo=u.kids and a.st.fam and a.st.fam.kids
if fo and fo[1]then
for C,f in ipairs(fo)do if f.bond then f.bond=V(f.bond+u.kids,0,100)end end
at=at..d(-3962)end
if u.guide then
local bw,i,e=J.reach(c.town)for z,v in pairs(bw)do
if z~=c.town and not c.seen[z]then
if not i or v<bw[i]then i,e=z,i elseif not e or v<bw[e]then e=z end
end
end
for f=1,2 do
local o=a.st.towns[f==1 and i or e or 0]
if o then
local C,ge=w.rooms(o,c.home)local n=a.F(d(-3963),w.name(o),a.money(E.pay(o,1)),ge and a.money(ge)or d(-3964))bd({'0zz','0zz'},n)
at=at..(f==1 and d(-3966)or'; ')..n
end
end
end
return at
end
local function CD(z)local t,n=cP(),j7(z)if not n or aP(z)<=0 then return end
if hf(z)then
t.off[z]=true
local fg,O=fR()local ej,kM=eE()if fg>ej or O>kM then t.off[z]=nil;return d(-3967)end
else
t.off[z]=nil
for f in pairs(iR())do if f~=z and j7(f)==n then t.off[f]=true end end
if z==4 then a.st.hero.dress=100 end
end
end
function eJ.pack(bF)cP().bag=N(cP().bag,bF)end
function eJ.has(z)return aP(z)>0 end
eJ.worn,eJ.give,eJ.take,eJ.name=hf,bP,dX,ah
function eJ.bonus(M)local k=0
for z in pairs(iR())do
if z>=18 and aP(z)>0 then local y=jw:get(z)[M];k=k+(y==true and 1 or y or 0)end
end
return L(k,30)end
function eJ.mech()return cP().mech end
a.on('week',function()local q=a.st
local c=q.hero
if not c or c.dead then return end
local t,e,b=cP(),iR(),E.town()local dg=ga()if t.mon~=dg then t.mon,t.b,t.used=dg,{},{}end
if t.cb~=q.day//14 then t.cb,t.cs=q.day//14,{}end
local ag,ab=jR(b),it(b)local K={mood=0,stress=0,health=0,energy=0,cash=0,food=0}local gr,A=0,a.month()
local function fK(z,B4)local u=jw:get(z)local bu=not(u.hot and(A<6 or A>8))and not(u.cold and not a.winter())and not(u.hands and not(c.job and c.job.tier==1))and not(u.water and not(ag.sea or J.around(b,'w')>0))and not(kA(z,'H')and not ab)if bu then
for f,y in pairs(u.wk or K)do if u.wk then K[f]=K[f]+y end end
if u.craft and(q.day//7)%u.craft==0 then gr=gr+1 end
if u.bad and a.rnd(100)<=u.bad[1]then eJ.fx(u.bad[2],b);bd(u.bad[3])end
end
if not B4 then return end
local g0=u.lose
if g0 and a.rnd(100)<=g0[1]and not(g0[3]and ag.cls<g0[3])and not c.jail then dX(z);bd(g0[2]);return end
local C,v,C,C,C,C,C,C,fQ=hs(z)local r=(t.w[z]or(fQ>0 and fQ or 50))-1
t.w[z]=r
if r<=0 then
dX(z)bd(v==4 and{'0+0','0+0'}or z==65 and{'0+1','0+1'}or v==5 and{'0+2','0+2'}or{'0+3','0+3'},{u[1][1],u[1][2]})
end
end
local c5={}for z in pairs(e)do if z>=18 and aP(z)>0 and not kA(z,'n')then c5[#c5+1]=z end end
table.sort(c5)for C,z in ipairs(c5)do fK(z,true)end
if ab then
c5={}for I,k in pairs(t.loc)do if I//100==b.id and k>0 and I%100>=18 and kA(I%100,'H')and aP(I%100)==0 then c5[#c5+1]=I%100 end end
table.sort(c5)for C,z in ipairs(c5)do fK(z)end
end
eJ.fx({mood=V(K.mood,-5,7),stress=V(K.stress,-7,5),health=K.health>0 and L(2,K.health)or nil,energy=V(K.energy,-8,8),food=V(K.food,0,14),cash=K.cash~=0 and K.cash or nil},b)
if gr>0 and c.skill<45 then c.skill=c.skill+L(2,gr)end
if hf(4)then c.dress=100 end
for C,y in ipairs(t.cars)do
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
local cw=c.ill
if cw and cw.days==0 and cw.sev==1 and a.winter()and(hf(17)or aP(29)>0 or aP(76)>0)and a.rnd(100)<=40 then
c.ill=nil
local k=q.news[1]if k and k[3]==E.illNews[1]then k[3],k[4]=vv[1],vv[2]end
end
end)local Fy=T.by.shift.run
T.by.shift.run=function(c,b,j,h)local F=Fy(c,b,j,h)local S=c.job
if S and S.tier==1 and hf(3)then c.energy=L(100,c.energy+4)end
if S and aP(5)>0 and c.shifts%12==0 and c.skill<af.tier[S.tier].top then c.skill=c.skill+1 end
if aP(6)>0 and c.shifts%3==0 then local t=cP();if t.mech<45 then t.mech=t.mech+1 end end
return F
end
local BK=T.by.apply.run
T.by.apply.run=function(c,b,j,h)local F=BK(c,b,j,h)
if c.tried[E.vacancyKey(b,h)]and a.rnd(100)<=eJ.bonus('job')*3 then
c.tried[E.vacancyKey(b,h)]=nil
F=F..' '..d(-3972)end
return F
end
local function pL(y)return N(160,gn:get(y.m).cost*45//1000//((it(E.town())and a.House and a.House.has('garage'))and 2 or 1))end
local function k0(y)return N(120,gn:get(y.m).cost*(100+55*y.c)//1000)end
function eJ.worth()local k,o=0,0;for C,y in ipairs(cP().cars)do k,o=k+k0(y),o+1 end return k,o end
local function Fv()return cP().mech>=20 end
local function fd(z,ez,bK)
if a.Games and a.Games[z]then return a.Games[z](ez,bK)end
bK(V(10+cP().mech+E.q(3)*8+E.q(4)*4+a.rnd(50),0,100))end
local function fj(bs)return bs<30 and 0 or bs<55 and 1 or bs<80 and 2 or 3 end
local function lC(k)local q=a.st;q.min=L(a.DAY,q.min+k)end
local gC
local function tD(b)local e,t=a.st.day//14,cP()if not(gC and gC.t==b.id and gC.b==e and gC.seed==a.st.seed)then
local ag,m,aE,bE=jR(b),a.year(),{},{}gC={t=b.id,b=e,seed=a.st.seed}for A=1,gn.n do
local o=gn:get(A)if m>=o.from and m<=o.to+22 and(o.k~='boat'or ag.sea or J.around(b,'w')>0)then aE[#aE+1]=A end
end
for f=1,ag.mart and#aE>0 and 3+ag.cls or 0 do
local A=aE[a.hash(b.id*71+f,e+91)%#aE+1]if not bE[A]then
bE[A]=true
local o=gn:get(A)local mM=m<=o.to and a.hash(b.id*73+f,e+92)%3==0 and(o.k~='car'or ag.cls>=2)local a1=mM and 10 or 2+a.hash(b.id*79+f,e+93)%8
local ch=mM and 10 or L(9,a1+a.hash(b.id*83+f,e+94)%3)gC[#gC+1]={m=A,new=mM,cond=a1,said=ch,who=a.hash(b.id+f*7,e+96)%8+1,price=N(160,o.cost*(mM and 1000 or 160+65*ch)//1000*(m>o.to and 80 or 100)//100*(89+a.hash(b.id*89+f,e+95)%27)//100)}
end
end
end
local F={}for C,D in ipairs(gC)do if t.cs[b.id*100+D.m]~=2 then F[#F+1]=D end end
return F
end
local function B0(b,D)local c,t=a.st.hero,cP()if c.cash<D.price then return a.F(d(-3973),a.money(D.price-c.cash))end
if#t.cars>=4 then return d(-3974)end
a.pay('hero',{b.id,D.new and'biz'or'folk'},D.price,'vehicle')t.cs[b.id*100+D.m]=2
t.cars[#t.cars+1]={m=D.m,c=D.cond,t=b.id,w=0}
t.car=#t.cars
bd({'0+7','0+7'},a.T(gn:get(D.m)[1])..', '..a.money(D.price))if D.said>D.cond then return a.F(d(-3976),D.said,D.cond)end
end
local function Fn(j)local t,b=cP(),E.town()local y=t.cars[j]if not y or y.t~=b.id then return end
local bW=k0(y)local aw=b.biz>=bW and'biz'or b.folk>=bW and'folk'if not aw then return d(-3977)end
a.pay({b.id,aw},'hero',bW,'vehicle')table.remove(t.cars,j)t.car=t.cars[1]and 1 or nil
return a.F(d(-658),a.money(bW))end
local function hb(y)local c,b=a.st.hero,E.town()local k=pL(y)if y.c>=9 then return d(-1524)end
if c.cash<k then return a.F(d(-3978),a.money(k))end
a.pay('hero',{b.id,'biz'},k,'repair')y.c=L(10,y.c+4)return d(-3979)end
local function Fj(y)
local q,c,t=a.st,a.st.hero,cP()if y.c>=9 then return d(-1524)end
if t.fix==q.day then return d(-3980)end
if c.energy<22 then return d(-3981)end
if q.min+120>a.DAY then return d(-466)end
t.fix=q.day
lC(120)c.energy=c.energy-12
fd(gn:get(y.m).k=='car'and a.rnd(3)>1 and'motor'or'wheel',{id='fix_home',lv=t.mech},function(bs)local k=fj(bs)
y.c=V(y.c+({-1,2,4,6})[k+1],1,10)t.mech=L(100,t.mech+k)a.note(k==0 and d(-3982)or a.F(d(-3983),k,y.c))
end)end
function eJ.unable(o)if not o then local y=mn();o=y and gn:get(y.m)end
if not o then return end
local c0,c=a.BodyParts,a.st.hero
if o.k=='car'then return c0.able(c,'drive')end
if o.k=='cart'and o.kg<=10 then return c0.able(c,'cycle')end
return c0.able(c,'see')
end
function eJ.ride(br)local t,y=cP(),mn()if not y then return end
local o=gn:get(y.m)if eJ.unable(o)then return end
if o.k=='boat'and br then
for f=1,2 do local p=a.st.towns[br[f]];if w.count(p,'fishery')+w.count(p,'port')==0 and J.around(p,'w')==0 then return end end
end
return{id='own',name=o[1],per=o.per,add=10,fare=o.fare,tire=o.tire,own=t.car}end
local vu={cond='c',fuel='fuel',town='t'}function eJ.vehicle()local y=mn()if not y then return end
local o=gn:get(y.m)return setmetatable({},{__index=function(C,f)
if f=='cond'then return y.c elseif f=='town'then return y.t elseif f=='kind'then return o.k elseif f=='name'then return o[1]elseif f=='tank'then return o.k=='car'and 20 or nil elseif f=='fuel'then return o.k=='car'and(y.fuel or 20)or nil end
end,__newindex=function(C,f,h)if vu[f]then y[vu[f]]=h end end})
end
local function E3(e,br,au,aS,ad)local A=eJ.ride(br)if not A then return end
local aF,c9=J.leg(br,A)if a.Road and gn:get(mn().m).k~='boat'then
table.insert(e,ad or#e+1,{'b',aS..a.T(A.name),function()a.Road.start('ride',au)end,a.span(aF)})
return
end
local i,h=T.by.go,{to=au,mode=A}table.insert(e,ad or#e+1,{'b',aS..a.T(A.name),function()local ac=T.run(i,nil,h)if a.st.hero.dead then a.forget();s.home('dead')elseif ac then
local o=E.town().cells[1]if a.Map then a.Map.pin,a.Map.center=o,o end
s.home('map')end
end,a.span(aF)..(c9>0 and' · '..a.money(c9)or''),T.can(i,nil,h)})end
function eJ.fixCost()local y=mn();return y and pL(y)end
local sX=T.by.go.run
T.by.go.run=function(c,b,j,h)local CH=c.energy
local F=sX(c,b,j,h)local A=h.mode
if A.id=='foot'and aP(28)>0 then c.energy=c.energy+(CH-c.energy)*15//100 end
local y=A.own and cP().cars[A.own]if y then
y.t,y.w=c.town,y.w+1
local o=gn:get(y.m)local v8=o.brk==0 and o.k=='cart'if a.rnd(100)<=(v8 and 12-y.c or o.brk*(13-y.c)//10)then am.push('th_break',{s=a.rnd(v8 and 2 or 4),p=pL(y)})end
end
return F
end
am.def('th_break',{t={'0+G','0+G'},x=function(i)return az(8+i.s)..(i.tried and' '..d(-3985)or'')end,o={{function(i)return i.s<=2 and d(-3986)or d(-3987)end,
function(i)local t=cP()fd(i.s<=2 and'wheel'or'motor',{id='fix_way',lv=t.mech},function(bs)local k=fj(bs)local at
if k==0 and i.s>2 and dX(9)then k=1;at=d(-3988)end
local aF=({40,35,25,15})[k+1]lC(aF)E.fx({energy=-5})if k>0 then
t.mech=L(100,t.mech+k)at=(at or'')..a.F(d(-3989),k,aF)else
at=d(-3990)
am.push('th_break',{s=i.s,p=i.p,tried=true})end
local u=a.st.scenes and a.st.scenes[1]if u and u.id=='th_break'then u.out=at else a.note(at)end
end)return false
end,can=function(i)if i.tried then return d(-3985)end end},
{function(i)return a.F(d(-3991),a.money(i.p))end,function(i)a.pay('hero',{a.st.hero.town,'biz'},i.p,'repair')lC(50)return d(-3992)
end,can=function(i)if a.st.hero.cash<i.p then return a.F(d(-3993),a.money(i.p))end end},{{'0+Q','0+Q'},function()
lC(150)return d(-3995)
end}}})local function ch(at)if at then a.note(at)end end
local function jl(m,c)s.round(8,m,464,c,10)end
local function t1(m,n,k,gZ)local h=464-s.width(n,k);if gZ then s.bold(h,m,n,k)else s.text(h,m,n,k)end end
local function kV(h,m,n,r)s.text(h,m,n,s.width(n,16)>r and 14 or 16)end
local function Fx(b,z,m,gR)local u=jw:get(z)local aT,aH=cL(b,z)local C,C,C,C,C,C,fg,O,fQ,ba=hs(z)local qw,bZ=bh(b,z),cf(z)local bx,bF=ba:sub(1,1)=='n',ba:find('b%d')jl(m,88)s.bold(16,m+5,a.T(u[1]),20)t1(m+7,iX(fg)..d(-3996)..iX(O)..d(-3997)..(z>=18 and(aT*5<=aH*4 and d(-3998)or aT*4>=aH*5 and d(-3999))or''),16)
if u[2]then kV(16,m+27,a.T(u[2]),446)end
local r=bZ and fQ>0 and cP().w[z]s.text(16,m+58,(qw>0 and qw..d(-4000)or'')..(r and d(-4001)..r or bZ and(hf(z)and d(-4002)or d(-4003))or''),16)if bZ and(bx or z==2)then s.btn(138,m+44,100,40,d(-4004),function()ch(hD(z))end)
elseif qw>0 and not bF and not bx and z>1 and not gR and it(b)then s.btn(138,m+44,100,40,d(-4005),function()ch(nC(b,z,true))end)end
if gR then return end
if bZ and not bF then s.btn(241,m+44,114,40,d(-4006)..a.money(qs(b,z)),function()ch(Fk(b,z))end)end
if qw>0 then s.btn(358,m+44,112,40,d(-4007)..a.money(aT),function()ch(nC(b,z))end,true)end
end
local function Gl(b,z,m,gR)local u=jw:get(z)jl(m,88)s.bold(16,m+5,a.T(u[1]),20)t1(m+7,d(-4008)..a.money((cL(b,z))),16)
kV(16,m+27,a.T(u[2]),446)s.text(16,m+58,d(-4009),16)if not gR then s.btn(344,m+44,126,40,d(-4007)..a.money(z_(b,z)),function()ch(B1(b,z))end,true)end
end
as.shop=function()
local b=E.town()local ag,t=jR(b),cP()local R,k={},{0,0,0,0,0,0,0,0}for z=1,em do
if bh(b,z)>0 or cf(z)then
local v=hj[z]:byte(1)-48
k[v]=k[v]+1
if v==mq then R[#R+1]=z end
end
end
local g9=e9(b)k[8]=#g9
if mq==8 then R=g9 end
local fg,O=fR()local ej,kM=eE()local gR=cn()local e={{'h',ag.goods and d(-4010)or d(-4011)},{'s',d(-4012)..iX(fg)..'/'..iX(ej)..d(-4013)..iX(O)..'/'..iX(kM)..d(-4014)..a.money(b.biz)},
{'img',94,function(C,C,m)for f=1,8 do s.btn(8+(f-1)%4*117,m+(f-1)//4*45,113,41,a.T(uW[f])..' '..k[f],function()mq=f;s.page=1 end,nil,f==mq)end
end}}if gR then e[#e+1]={'s',gR}end
if#R==0 then
e[#e+1]={'t',d(-4015)}
end
for C,z in ipairs(R)do
e[#e+1]={'img',93,function(C,C,m)if mq==8 then Gl(b,z,m,gR)else Fx(b,z,m,gR)end end}end
return e
end
as.bag=function()local b=E.town()local t,ui,ag=cP(),iR(),jR(b)local fg,O=fR()local ej,kM=eE()
local e={{'h',az(16+t.bag)},{'bar',d(-4016)..iX(ej)..d(-4017),fg*100//ej,iX(fg)},{'bar',d(-4018)..iX(kM)..d(-4019),O*100//kM,iX(O)},{'gap',6}}a.Archive.rows(e)local c5={}for z in pairs(ui)do if hj[z]and aP(z)>0 then c5[#c5+1]=z end end
table.sort(c5,function(h,m)local g,p=hf(h),hf(m);if g~=p then return g end;return h<m end)if#c5==0 then e[#e+1]={'t',d(-4020)}end
for C,z in ipairs(c5)do
e[#e+1]={'img',72,function(C,C,m)
local u,bu,p=jw:get(z),hf(z),aP(z)local r=t.w[z]local aD=(kA(z,'n')or z==2)and d(-4004)or j7(z)and(bu and d(-4021)or d(-4022))jl(m,66)s.bold(18,m+6,(bu and d(-4023)or'')..a.T(u[1])..(p>1 and' x'..p or''),20)
local n=(r and d(-4024)..r..(u[2]and' · 'or'')or'')..(u[2]and a.T(u[2])or'')for f,aK in ipairs(s.wrap(n,14,aD and 312 or 440))do if f<=2 then s.text(18,m+14+f*16,aK,14)end end
if aD then s.btn(338,m+9,128,48,aD,function()if j7(z)then ch(CD(z))else ch(hD(z))end end)end
end}end
e[#e+1]={'gap',6}if ag.food or ag.goods then e[#e+1]={'b',ag.goods and d(-4010)or d(-4011),s.link('shop')}end
e[#e+1]={'b',d(-4025),s.link('th_store'),nil,not it(b)and d(-462)or nil}
e[#e+1]={'b',d(-4026),s.link('garage')}return e
end
as.th_store=function()local b=E.town()local t,ui=cP(),iR()local e={{'h',d(-4025)}}if not it(b)then e[#e+1]={'t',d(-462)};return e end
local c5={}for I,k in pairs(t.loc)do if I//100==b.id and k>0 then c5[#c5+1]=I%100 end end
table.sort(c5)for C,z in ipairs(c5)do
local I=b.id*100+z
e[#e+1]={'b',d(-4027)..ah(z)..' x'..t.loc[I],function()if z==7 and aP(7)>0 then return ch(d(-3951))end
if fC(z)then return ch(d(-3957))end
t.loc[I]=t.loc[I]>1 and t.loc[I]-1 or nil
bP(z)end}end
c5={}for z in pairs(ui)do if hj[z]and aP(z)>(hf(z)and 1 or 0)then c5[#c5+1]=z end end
table.sort(c5)
if#c5>0 then e[#e+1]={'gap',8}end
for C,z in ipairs(c5)do
e[#e+1]={'b',d(-4028)..ah(z),function()local r=t.w[z]if dX(z)then t.loc[b.id*100+z]=(t.loc[b.id*100+z]or 0)+1;if aP(z)==0 then t.w[z]=nil elseif r then t.w[z]=r end end
end}end
if#e==1 then e[#e+1]={'t',d(-4020)}end
return e
end
local function Dn(pS,o,h,m)local r,j=o.w,o.i
for f=1,#r,2 do
local a9,l=h+r[f],r[f+1]local p=l*7//10
pS:polyline({a9-l,m,a9-p,m-p,a9,m-l,a9+p,m-p,a9+l,m,a9+p,m+p,a9,m+l,a9-p,m+p,a9-l,m})
s.fill(a9-1,m-1,3,3)end
for C,n in ipairs(Be:get(o.s))do
local g={}for f=1,#n,2 do g[f],g[f+1]=h+n[f],m+n[f+1]end
pS:polyline(g)end
for f=1,#j,4 do s.fill(h+j[f],m+j[f+1],j[f+2],j[f+3])end
end
as.cars=function()local b,c=E.town(),a.st.hero
local t,R=cP(),tD(b)
local e={{'h',d(-4029)},{'s',d(-4030)}}if#R==0 then e[#e+1]={'t',d(-4031)}end
for C,D in ipairs(R)do
e[#e+1]={'img',138,function(pS,C,m)local o=gn:get(D.m)local I=b.id*100+D.m
local jb=D.new or Fv()or t.cs[I]==1
jl(m,132)Dn(pS,o,20,m+56)s.bold(108,m+8,a.T(o[1]),20)t1(m+8,a.money(D.price),20,true)s.text(108,m+34,D.new and d(-4032)or jb and d(-4033)..D.cond..'/10'or d(-4034)..D.said..'/10',17)
kV(108,m+56,a.T(o[2])..(D.new and''or' · '..az(D.who)),356)s.text(18,m+80,d(-4035)..o.kg..d(-4017),16)s.text(18,m+102,d(-4036).. 60//o.per..d(-4037),16)if not jb then
s.btn(236,m+80,112,46,d(-4038)..a.money(120),function()
if c.cash<120 then return ch(a.F(d(-3978),a.money(120)))end
a.pay('hero',{b.id,'biz'},120,'repair')t.cs[I]=1
ch(D.cond<D.said and a.F(d(-4039),D.cond)or d(-4040))
end)end
s.btn(352,m+80,112,46,d(-4041),function()s.ask(table.unpack({d(-4042)..a.T(o[1])..'?',a.F(d(-4043),a.money(D.price),jb and D.cond or D.said,jb and''or d(-4044),a.money(c.cash)),
d(-4041),function()local aj=B0(b,D);if t.cs[I]==2 then s.go('garage')end;return aj end}))end,true)end}end
return e
end
as.garage=function()local b,c=E.town(),a.st.hero
local t,ag=cP(),jR(b)local e={{'h',d(-4026)}}if t.mech>0 then e[#e+1]={'r',d(-4045),t.mech}end
local bn
for j,y in ipairs(t.cars)do
local ad=y.t==b.id
bn=bn or ad
e[#e+1]={'img',ad and 168 or 70,function(C,C,m)local o=gn:get(y.m)jl(m,ad and 162 or 64)s.bold(16,m+7,a.T(o[1])..(j==t.car and d(-4046)or''),20)s.text(16,m+33,d(-4047)..y.c..'/10'..d(-4048)..o.kg..d(-4017)..(ad and''or' · '..w.name(a.st.towns[y.t])),17)
if not ad then return end
local h,bm=14,m+56
local function b8(aS,a6)s.btn(h,bm,148,46,aS,a6);h=h+152;if h>400 then h,bm=14,bm+52 end end
if y.c<9 then
if ag.made then b8(d(-4049)..a.money(pL(y)),function()ch(hb(y))end)end
if o.k~='boat'then b8(d(-4050),function()ch(Fj(y))end)
elseif aP(9)>0 then b8(d(-4051),function()dX(9);y.c=L(10,y.c+3)end)end
end
if j~=t.car then b8(d(-4052),function()t.car=j end)end
b8(d(-4006)..a.money(k0(y)),function()s.ask(table.unpack({d(-4053)..a.T(o[1])..'?',a.F(d(-4054),a.money(k0(y))),d(-823),function()return Fn(j)end}))
end)end}end
if not bn then e[#e+1]={'t',d(-4055)}end
if bn then
for C,l in ipairs(J.roadsOf(b.id))do
local au=l[1]==b.id and l[2]or l[1]
E3(e,l,au,w.name(a.st.towns[au])..': ')end
end
e[#e+1]={'b',d(-4029),s.link('cars'),nil,not ag.mart and d(-461)or nil}return e
end
s.dealsMore[#s.dealsMore+1]={{'0-O','0-O'},'bag'}
s.dealsMore[#s.dealsMore+1]={{'0+g','0+g'},'shop',function()local ag=jR(E.town());return ag.food or ag.goods end}s.spotMore[#s.spotMore+1]=function(e,b,j)local f=w.at(b,j)if not f or not w.isOpen(b,j)or b.id~=a.st.hero.town then return end
local e1=f.tags or''
local v=e1:find('goods',1,true)and 2 or e1:find('food',1,true)and 1 or(e1:find('medicine',1,true)or e1:find('heal1',1,true))and 5
if v then e[#e+1]={'b',a.T(uW[v])..d(-4057),function()mq=v;s.go('shop')end}end
if f.id=='market'or f.id=='paper'then e[#e+1]={'b',d(-4029),s.link('cars')}end
if f.id=='workshop'and cP().cars[1]then e[#e+1]={'b',d(-4026),s.link('garage')}end
end
s.personMore[#s.personMore+1]=function(e,g)local c=a.st.hero
if not g.rel or g.town~=c.town or c.things==nil then return end
local k=0
for z in pairs(c.things)do
if k<4 and hj[z]and aP(z)>(hf(z)and 1 or 0)and kA(z,'g')then
k=k+1
e[#e+1]={'b',d(-4058)..ah(z),function()local u=jw:get(z)local cR=g.tr or a.Talk and a.Talk.temper(g)or 1
local C,C,C,C,C,al=hs(z)local eu=u.like and u.like:find(tostring(cR),1,true)and 2 or(z+cR)%5==0 and 0 or 1
local v=eu==0 and-2 or(eu==2 and 10 or 5)+L(eu*3,al//80)dX(z)g.giftDay=a.st.day
g.rel=V(g.rel+v,0,100)if g.mate and g.love and v>0 then g.love=V(g.love+v//2,0,100)end
ch(a.F(d(-4059),a.T(u[1]),(v>0 and'+'or'')..v))
end,nil,a.st.day-(g.giftDay or-99)<7 and d(-2512)or nil}end
end
end
end

end}
