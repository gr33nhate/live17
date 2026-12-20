return{function()
do
local a=Sim
local d,af,J,w,E,T,s,_,am=a.L,a.K,a.W,a.Town,a.Hero,a.A,a.U,a.People,a.Scene
local ar=s.screens
local V,N,L=a.clamp,math.max,math.min
local P=a.Story and a.Story.RATE or 40
local gp={}a.Talk=gp
local function G(y)return d(y[1],y[2])end
local function ck(n)return(n:gsub('%$(%d+)',function(k)return a.money(tonumber(k)*P)end))end
local U={}local function jf()local q=a.st
if not q.talk then q.talk={seen={},owed={},used={},reqDay=-40,reqTpl=0,palNext=q.day+90}end
return q.talk
end
local ak=a.data(515,0,62,"|hello:01|work:02|town:03|gossip:04|complain:05|praise:06|bad:07|joke:08|laugh:09|silence:0A|life1:0B|life2:0C|life3:0D|life4:0E|life5:0F|ask1:0G|ask2:0H|ask3:0I|ask4:0J|ask5:0K|ask6:0L|ask7:0M|ask8:0N|ask9:0O|ask10:0P|ask11:0Q|ask12:0R|ask13:0S|ask14:0T|ask15:0U|ask16:0V|ask17:0W|ask18:0X|ask19:0Y|ask20:0Z|ask21:0a|ask22:0b|req1:0c|req2:0d|req3:0e|req4:0f|req5:0g|req6:0h|trait:0i|lesson:0j|lunch:0k|gave:0l|gifts:0m|topic:0n|mood:0o|p_money:0p|p_home:0q|p_alibi:0r|p_wed:0s|p_drink:0t|p_blood:0u|p_bet:0v|p_fish:0w|p_word:0x|p_repay:0y|p_late:0z|look:0+")local Aa={[11]='alone',[12]='boss',[16]='autumn',[21]='poor',[22]='kids'}local Ax={work='232212',town='213123',life='323022',joke='212132',gossip='103023',complain='322201',advice='232213',praise='212031'}
local rx={0,18,32,46,60}local uX={work=2,town=3,gossip=4,complain=5,praise=6,life=7}function gp.tier(h3)if h3>=80 then return d(-2492)elseif h3>=55 then return d(-2493)elseif h3>=30 then return d(-2494)elseif h3>=12 then return d(-2495)end
return d(-2496)end
local function m5(g)return g.tr or a.hash(g.n or 1,g.s or 1,(g.f and 1 or 2)+(g.name and#g.name[1]or 0),29)%6+1 end
local function ti(g)local l=a.hash(a.st.seed,a.st.day,(g.n or 1)*31+(g.s or 1),77)%10+1;return l<=3 and 1 or l<=7 and 2 or l<=8 and 3 or 4 end
gp.temper,gp.moodOf=m5,ti
local function wG(g)local i=_.pairs(g);return(G(i):match('^%S+'))or''end
local function lF(g,i)i=i or{};i.pf,i.pn,i.ps,i.nm=g.f and true or false,g.n or 1,g.s or 1,g.name and g.name[2]or nil;return i end
local function dZ(i)
for C,p in ipairs(a.st.hero.pp)do
if(p.f and true or false)==i.pf and(p.n or 1)==i.pn and(p.s or 1)==i.ps and(p.name and p.name[2]or nil)==i.nm then return p end
end
end
local function Ej(i)return _.pairs(dZ(i)or{f=i.pf,n=i.pn,s=i.ps})end
local function iA(i)local g=dZ(i);if g then return _.name(g)end;local h,m=Ej(i);return G(h)..' '..G(m)end
local function bn(g)if g.town~=a.st.hero.town then return d(-728)end end
local function f0(b,Q)for z in Q:gmatch('%a+')do if w.count(b,z)>0 then return a.T(af.list[af.by[z]].name)end end
end
local function vE(g)local c,b=a.st.hero,a.st.towns[g.town]local r,C,B=w.labour(b)local A,bD,be,h3,S,xN=a.month(),w.pop(b),g.age,g.rel,c.job,a.st.min
local h={h=c,t=b,m=A,winter=A==12 or A<=2,summer=A>=6 and A<=8,autumn=A>=9 and A<=11,spring=A>=3 and A<=5,
hot=A==7 or A==8,evening=xN>=720,morning=xN<300,job=S and true,idle=not S,mayor=c.mayor==b.id,ill=c.ill and true,tired=c.energy<30,rich=c.cash>=800*P,poor=c.cash<12*P,plant=f0(b,'plant factory mine')and true,small=bD<150,large=bD>=1500,crisis=r-B>r//10,boom=B>r,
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
local function p4(b)local y=a.Civic and a.Civic.mayor and a.Civic.mayor(b)
if type(y)=='table'then y=(y.n or y.name)and _.name(y)or G(y)end
if type(y)~='string'or y==''then y=_.name({f=false,n=a.hash(a.st.seed,b.id,5)%12+1,s=a.hash(a.st.seed,b.id,6)%16+1})end
return(y:match('%S+$'))end
local function cV(y,g)local n=type(y)=='table'and ck(G(y))or y
local c,b=a.st.hero,a.st.towns[g.town]if n:find('{o}',1,true)then
local Q={}for C,p in ipairs(c.pp)do if p~=g and p.town==g.town then Q[#Q+1]=p end end
local D=Q[1]and Q[a.hash(a.st.day,#n,g.n or 1)%#Q+1]U.other=D
local ai=D and wG(D)or d(-2497)
n=n:gsub('{o} {([^{}|]*)|([^{}|]*)}',function(i,e)return'{o} '..(D and D.f and e or i)end):gsub('{o}',function()return ai end)end
n=n:gsub('{(%a)}',function(o)if o=='h'then return(E.name():match('^%S+'))elseif o=='n'then return _.name(g)elseif o=='c'then return w.name(b)
elseif o=='m'then return p4(b)elseif o=='r'then return g.work>0 and w.isOpen(b,g.work)and a.T(w.at(b,g.work).name)or d(-919)elseif o=='p'then return f0(b,'plant factory mine')or''elseif o=='w'then
local l=J.roadsOf(b.id)local p=l[1]and l[a.hash(a.st.day,g.s or 1,3)%#l+1]
return p and w.name(a.st.towns[p[1]==b.id and p[2]or p[1]])or d(-2498)end
end)return(n:gsub('{([^{}|]*)|([^{}|]*)}',g.f and'%2'or'%1'):gsub('<([^<>|]*)|([^<>|]*)>',c.sex==2 and'%2'or'%1'))end
gp.fill=cV
local function bC(dR,z,g,h,cT)
local bE=z and jf().seen
local cL,de={},{}for j,p in ipairs(dR)do
local oD=type(p[1])=='table'local o,jV=oD and p[2],oD and p[3]if not(o and not h[o])and not(jV and jV~=cT)then
local ay=false
if bE then for C,n in ipairs(bE)do if n==z*100+j then ay=true;break end end end
de[#de+1]=j
if not ay then cL[#cL+1]=j;if o or jV then cL[#cL+1]=j end end
end
end
local O=#cL>0 and cL or de
if#O==0 then return''end
local j=O[bE and a.rnd(#O)or a.hash(a.st.day,g.n or 1,g.s or 1,g.rel)%#O+1]if bE then
bE[#bE+1]=z*100+j
if#bE>60 then table.remove(bE,1)end
end
local p=dR[j]return cV(type(p[1])=='table'and p[1]or p,g)end
local function Bo(g,h)local c,b=h.h,h.t
local O={}if c.ill then O[#O+1]=d(-2499)end
if c.mood<40 then O[#O+1]=d(-2500)end
if c.energy<30 then O[#O+1]=d(-2501)end
if not a.Hero.works(c)then O[#O+1]=d(-2502)end
if h.m>=9 and(c.dress or 0)==0 then O[#O+1]=d(-2503)end
if not c.home then O[#O+1]=d(-2504)end
if c.cash>600*P and not h.boss then O[#O+1]=d(-2505)end
if c.job and not c.hasRec then O[#O+1]=d(-2506)end
local bx=E.rumour(b)if not bx then local l=J.roadsOf(b.id)[1];bx=l and a.st.towns[l[1]==b.id and l[2]or l[1]]end
if bx then
local aA,hr=a.money(E.pay(bx,1)),f0(bx,'plant factory mine sawmill workshop')O[#O+1]=hr and a.F(d(-2507),w.name(bx),aA,a.lower(hr))
or a.F(d(-2508),w.name(bx),aA)end
if#O==0 then return d(-2097)end
return O[a.rnd(#O)]end
local function zp(g)return 35+(g.rel>=55 and 10 or 0)+(m5(g)==2 and 10 or 0)end
local function wS()local u=ak:get('gifts');return u[U.gift or 1]or u[1]end
local function ow(z)return function(c,b,j,g)if not g or not g.rel then return d(-2509)end
local aj=bn(g)if aj then return aj end
if z=='lesson'then
if g.work==0 or not w.isOpen(b,g.work)then return d(-739)end
if g.rel<12 then return d(-736)end
if c.learnDay==a.st.day then return d(-2510)end
if c.skill>=zp(g)then return d(-2511)end
elseif z=='present'and a.st.day-(g.giftDay or-99)<7 then return d(-2512)end
end
end
local function fa(z)return function(c,b,j,g)local Y=a.st.day
if z=='lesson'then
c.learnDay=Y
a.School.lesson(c,g)c.skill=L(zp(g),c.skill+(g.rel>=55 and 2 or 1))if g.last~=Y then g.rel=V(g.rel+5,0,100);g.last=Y end
return a.F(d(-2513),c.skill)..cV(ak:get('lesson')[Y%4+1],g)
elseif z=='present'then
local u,cT=wS(),m5(g)local ep=u[3]:find(tostring(cT),1,true)and 2 or((U.gift or 1)+cT)%5==0 and 0 or 1
local k=ep==0 and-2 or u[ep==2 and 4 or 5]g.giftDay=Y
g.rel=V(g.rel+k,0,100)if g.mate and g.love and k>0 then g.love=V(g.love+k//2,0,100)end
return cV(ak:get('gave')[ep+1],g)..' '..a.F(d(-2514),(k>0 and'+'or'')..k)end
return a.F(d(-731),_.name(g))end
end
local function aC(z,ai,b)b.id,b.cat,b.name,b.test,b.run=z,'people',ai,ow(z),fa(z)
b.mins,b.cost,b.tire,b.from,b.to=b.mins or 0,b.cost or 0,b.tire or 0,0,a.DAY+1
T.list[#T.list+1]=b;T.by[z]=b
end
aC('chat',{'0dJ','0dJ'},{mins=30,tire=3})aC('lesson',{'0dK','0dK'},{mins=60,tire=7})aC('present',{'0dL','0dL'},{tag='goods',mins=30,cost=function()return wS()[2]*P end})
function gp.open(g)U.p,U.ru,U.said,U.note,U.ask,U.mode,U.other=g,a.ru,nil,nil,nil,nil,nil
U.line=bC(ak:get('hello'),nil,g,vE(g))if(g.rel or 0)<40 and not g.kin then
for C,O in ipairs(ak:get('look'))do if a.Self.is(O[1])then U.said=cV(O[2],g);break end end
end
end
local function sp(an,g)local c,b=a.st.hero,a.st.towns[g.town]a.Self.apply(an,{as={satiety='food',craft='_'},why='tired',town=b,who=g,pay='gift'})if an.craft and c.skill<30 then c.skill=c.skill+1 end
end
local function Ex(g,h)local bE,O=jf().seen,{}
for j=1,22 do
local o=Aa[j]if not o or h[o]then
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
function gp.say(g,eR)local q=a.st
local c1=g.last~=q.day
local hI=g.rel
local ad,aN=T.run(T.by[c1 and'talk'or'chat'],nil,g)a.said=nil
U.said,U.note,U.ask,U.other=nil,nil,nil,nil
if not ad then U.line=aN;return false end
local bY=g.rel-hI
g.rel=hI
local cT,je=m5(g),ti(g)local ep=Ax[eR]:byte(cT)-48
if g.topic==eR and ep>0 then ep=ep-1 end
g.topic=eR
if eR=='complain'and je==4 then ep=3 elseif je==4 and ep>1 then ep=ep-1 elseif je==1 and ep==1 then ep=2 end
local aH,c6=ep==0 and-2 or 1+ep*3,5
local h=vE(g)if eR=='joke'then
local pL=a.rnd(100)<=50+E.q(5)*6+ep*9
U.said=bC(ak:get('joke'),7,g,h)U.line=bC(ak:get(pL and'laugh'or'silence'),pL and 8 or 9,g,h)aH=pL and 6+ep*2 or(je==4 or ep==1)and-2 or 1
c6=pL and 10 or-3
elseif eR=='life'then
local k=g.known or 0
if k<5 and hI>=rx[k+1]and(ep>0 or hI>=25)then
local gG=ak:get('life'..k+1)g.known=k+1
U.line=cV(gG[a.hash(g.n or 1,g.s or 1,40+k)%#gG+1],g)aH=9
elseif k>=5 then U.line=d(-2518);aH=4
else U.line=bC(ak:get('bad').life,15,g,h);aH=k==0 and 1 or 2 end
c6=4
elseif eR=='advice'then U.line=Bo(g,h);c6=3
elseif ep==0 then U.line=bC(ak:get('bad')[eR],uX[eR]+8,g,h);c6=-1
else
U.line=bC(ak:get(eR),uX[eR],g,h,cT)if eR=='complain'then c6=6 end
end
E.fx({mood=c1 and c6-4 or c6>0 and c6//2 or c6})if aH<0 then g.rel=V(hI+aH,0,100)elseif c1 then g.rel=V(hI+N(1,(aH+bY-4)*a.Self.lean()//100),0,100)else U.note=d(-2519)end
if eR=='gossip'and ep>0 and U.other and a.rnd(8)==1 then
local D=U.other
D.rel=N(0,D.rel-3)U.said=a.F(d(-2520),wG(D))end
U.other=nil
if a.rnd(5)<=2 and g.askDay~=q.day then g.askDay=q.day;Ex(g,h)end
return true
end
function gp.answer(g,f)local p=U.ask and ak:get('ask'..U.ask)local i=p and p[2][f]if not i then return false end
local c,an=a.st.hero,i[4]if an and(an.cash or 0)<0 and c.cash<-an.cash*P then U.note=d(-226);return false end
local k,cT=i[2],tostring(m5(g))if i[5]and i[5]:find(cT,1,true)then k=k+3 end
if i[6]and i[6]:find(cT,1,true)then k=k-4 end
g.rel=V(g.rel+k,0,100)if an then sp(an,g)end
U.said,U.note,U.ask=nil,nil,nil
U.line=cV(i[3],g)..' '..a.F(d(-2514),(k>0 and'+'or'')..k)
return true
end
local function jO(z,g,Ds)local ad,at=T.run(T.by[z],nil,g)a.said=nil
U.said,U.note,U.ask=nil,nil,nil
if a.st.hero.dead then a.forget();s.home('dead');return end
U.line=ad and Ds and G(ak:get('lunch')[a.st.day%4+1])or at
if ad and z=='stay'then a.save();a.said=at;s.home('hero')end
return ad
end
local function hK(g)return{'img',142,function(u,h,m)local je=ti(g)s.round(h-8,m,116,132)if a.Face then a.Face.who(u,h-5,m+7,1.1,g,je==1 and 1 or je==4 and 2 or nil)end
local a9,bh=h+118,330
local ai=_.name(g)if s.width(ai,22)<=bh then s.bold(a9,m-2,ai,22)else s.bold(a9,m,s.wrap(ai,18,bh)[1],18)end
s.text(a9,m+28,gp.tier(g.rel),18)local k=g.rel..'/100's.text(a9+bh-s.width(k,17),m+29,k,17)u:rect(a9,m+54,bh,12)if g.rel>0 then s.fill(a9+2,m+56,(bh-4)*V(g.rel,0,100)//100,8)end
local av=(g.kin==1 and d(-2521)or g.kin==2 and d(-2522)or G(ak:get('trait')[m5(g)]))..a.F(d(-2523),g.age)
s.text(a9,m+72,s.wrap(av,17,bh)[1],17)s.text(a9,m+95,d(-2524)..G(ak:get('mood')[je]),17)s.text(a9,m+117,a.F(d(-2525),g.known or 0),16)end}end
local function kS(i)local F={}local al=T.costOf(i,E.town(),0)
if T.start(i)>a.st.min then F[#F+1]=d(-786)..a.clock(T.start(i))end
if i.mins>0 then F[#F+1]=a.span(i.mins)end
if al>0 then F[#F+1]=a.money(al)end
return#F>0 and table.concat(F,' · ')or nil
end
local function f7(g)if type(g)=='table'and g.rel then for C,p in ipairs(a.st.hero.pp)do if p==g then return end end end
return{{'h',d(-985)},{'t',d(-2526)},{'b',d(-772),function()s.back()end}}end
local function xV(e)e[#e+1]={'b',d(-2527),function()U.mode=nil end};return e end
ar.people=function()local c,b=a.st.hero,E.town()local e={{'h',d(-985)}}if#c.pp==0 then e[#e+1]={'t',d(-2528)}end
for C,g in ipairs(c.pp)do
e[#e+1]={'b',_.name(g),function()s.go('person',g)end,(g.town~=b.id and w.name(a.st.towns[g.town])..' · 'or'')..gp.tier(g.rel)..' · '..g.rel}end
local A=a.st.talk
if A and#A.owed>0 then
e[#e+1]={'gap',6}for C,D in ipairs(A.owed)do e[#e+1]={'r',d(-2529),iA(D)..': '..a.money(D.full)}end
end
e[#e+1]={'s',d(-2530)}return e
end
ar.person=function(g)local e=f7(g)if e then return e end
e={hK(g)}if a.said then e[#e+1]={'note',a.said}end
e[#e+1]={'t',_.about(g)}
a.Pulse.about(e,g)e[#e+1]={'b',d(-2531),function()gp.open(g);s.go('talk',g)end,nil,bn(g)}for z in('treat stay repay letter'):gmatch('%a+')do
local i=T.by[z]local aj,M=T.can(i,nil,g)if not aj or M~='other'then
e[#e+1]={'b',a.T(i.name),function()
local ad=T.run(i,nil,g)if a.st.hero.dead then a.forget();s.home('dead')elseif ad and z=='stay'then a.save();s.home('hero')end
end,kS(i),aj}end
end
for C,a4 in ipairs(s.personMore)do a4(e,g)end
return e
end
ar.talk=function(g)local e=f7(g)if e then return e end
if U.p~=g or U.ru~=a.ru then gp.open(g)end
local c=a.st.hero
e={hK(g)}if U.said then e[#e+1]={'s',U.said}end
if U.line and U.line~=''then e[#e+1]={'t',U.line}end
if U.note then e[#e+1]={'s',U.note}end
if U.ask then
e[#e+1]={'gap',6}e[#e+1]={'t',U.askText}for f,i in ipairs(ak:get('ask'..U.ask)[2])do e[#e+1]={'b',ck(G(i[1])),function()gp.answer(g,f)end}end
e[#e+1]={'b',d(-2532),function()U.ask,U.note=nil,nil end}return e
end
if U.mode=='gift'then
e[#e+1]={'s',d(-2533)}if not w.has(E.town(),'goods')then
e[#e+1]={'t',d(-2534)}
else
for f,u in ipairs(ak:get('gifts'))do
U.gift=f
e[#e+1]={'b',G(u[1]),function()U.gift=f;if jO('present',g)then U.mode=nil end end,a.money(u[2]*P),(T.can(T.by.present,nil,g))}end
end
return xV(e)end
if U.mode=='help'then
e[#e+1]={'s',d(-2535)}
for z in('tip stay borrow'):gmatch('%a+')do
local i=T.by[z]e[#e+1]={'b',a.T(i.name),function()jO(z,g)end,kS(i),(T.can(i,nil,g))}end
local aj=a.st.day-(g.helpDay or-99)<14 and d(-2536)
or c.hasRec and d(-2537)or nil
e[#e+1]={'b',d(-2538),function()g.helpDay=a.st.day;c.hasRec=true
a.news({'0dh','0dh'},0,_.pairs(g))
U.said,U.note=nil,nil
U.line=d(-2540)end,nil,aj}return xV(e)end
e[#e+1]={'s',a.F(d(-2541),a.span(T.by[g.last~=a.st.day and'talk'or'chat'].mins))}
local u={'g'}for C,p in ipairs(ak:get('topic'))do u[#u+1]={G(p[2]),function()gp.say(g,p[1])end}end
e[#e+1]=u
local function bN(A)return function()U.mode,U.said,U.note=A,nil,nil end end
u={'g',{d(-2516),function()jO('lesson',g)end},
{d(-2542),function()jO('treat',g,true)end},{d(-2543),bN('gift')}}if g.rel>=55 then u[#u+1]={d(-2544),bN('help')}end
e[#e+1]=u
return e
end
local l_={{14,0,0},{15,0,-5},{14,-34,-9},{12,-28,-7},{15,-24,-7},{14,0,-6}}
local fO={4,-2,8,-3,-4,5}local function iu(i)return i.tpl==1 and N(4*P,i.amt*4//10)or i.tpl==2 and 10*P or i.tpl==3 and i.amt+8*P or i.tpl==6 and 14*P or 0 end
local function yH(y,i)return(G(y):gsub('{h}',function()return(E.name():match('^%S+'))end):gsub('{a}',function()return a.money(i.amt)end):gsub('{b}',function()return a.money(iu(i))end))end
local function h_(g,i,gO,M,b1)local A=jf()A.owed[#A.owed+1]=lF(g,{amt=gO,full=i.amt or gO,due=a.st.day+b1,town=g.town,k=M})end
local function EI(i,j)local g,c=dZ(i),a.st.hero
if not g then return end
local b,k=i.tpl,i.amt
local h,m=_.pairs(g)
if j==3 then
a.Memory.remember(g,'refuse')g.rel=N(0,g.rel-(b==6 and 20 or 18))a.news({'0dn','0dn'},0,h,m)return
elseif j==2 then
if b==4 then E.fx({energy=-16,mood=-3})elseif b==5 then E.fx({mood=-4})else a.pay('hero',{g.town,'folk'},iu(i),'gift')end
a.Memory.remember(g,'help')g.rel=V(g.rel+fO[b],0,100)return
end
local x=l_[b]if b<=2 then
a.pay('hero',{g.town,'folk'},k,'loan')h_(g,i,b==1 and((g.rel>=72 or a.rnd(100)<=75)and k or k//2)or a.rnd(100)<=80 and k or k*6//10,1,14)elseif b<=4 then a.pay('hero',{g.town,'biz'},k,'gift')
elseif b==5 then
if c.job and c.job.due>=k then c.job.due=c.job.due-k else a.pay('hero',{g.town,'biz'},L(c.cash,k),'gift')end
else c.hasRec=nil end
E.fx({energy=x[2],mood=x[3],health=b==3 and-4 or 0},'tired')a.Memory.remember(g,b<=2 and'loan'or'help')a.Self.deed('kind')
g.rel=V(g.rel+x[1],0,100)g.last=a.st.day
local bJ=ak:get('req'..b)[4]a.news(bJ,0,h,m,a.money(k))return a.F(G(bJ),G(h),G(m),a.money(k))end
local function EH(i,j)local c,k,b=a.st.hero,i.amt,i.tpl
if j==1 then
if not(b<=2 and c.cash>=k or b==3 and c.cash>=k and c.energy>=30 and c.health>25 or b==4 and c.cash>=k and c.energy>=26
or b==5 and c.energy>=24 and(c.cash>=k or c.job and c.job.due>=k)or b==6)then
return d(-2546)end
elseif j==2 and not(b==4 and c.energy>=18 or b==5 or b~=4 and c.cash>=iu(i))then
return d(-2547)end
end
local function tw(y,i)local n=ck(G(y))n=n:gsub('{n}',function()return iA(i)end):gsub('{m}',function()return a.money(i.v or 0)end)
return(n:gsub('{([^{}|]*)|([^{}|]*)}',i.pf and'%2'or'%1'):gsub('<([^<>|]*)|([^<>|]*)>',a.st.hero.sex==2 and'%2'or'%1'))end
local function xS(g,k)g.rel=V(g.rel+(k>0 and g.rel>60 and N(1,k*(105-g.rel)//45)or k),0,100)if k>0 then g.last=a.st.day end
return k>=8 and d(-2548)or k<=-8 and d(-2549)or''end
local function tK(aL,k)k=L(k,N(0,a.st.towns[aL].folk))if k>0 then a.pay({aL,'folk'},'hero',k,'loan')end
return k
end
local function Ek(i,j)local g,c=dZ(i),a.st.hero
local ba=ak:get('p_'..tostring(i.k))if not g or not ba then return end
local p,aL=ba[j+2],g.town
local y=(i.v or 0)*(p.part or 100)//100
if p.part and y<1 then y=1 end
if(p.pay or p.bet)and c.cash<y then a.note(a.F(d(-256),a.money(y)));return false end
local n,d_,k,d7=p.x,true,0,''if p.poor then n=c.cash<p.poor*P and p.x or p.y end
if p.pay then
a.pay('hero',{aL,p.pay},y,p.why)if p.owe then h_(g,{amt=y},y,2,250+a.rnd(400))end
end
if p.try then d_=a.rnd(100)<=V(p.try[2]+30+E.q(p.try[1])*8,8,93)
elseif p.chance then d_=a.rnd(100)<=p.chance end
if p.ok then n=d_ and p.ok or p.bad end
if p.bet then
a.pay('hero',{aL,'biz'},y,'gift')local l=a.rnd(100)k=l<=30 and y*3 or l<=55 and y or 0
if k>0 then a.pay(a.st.towns[aL].biz>=k and{aL,'biz'}or'world','hero',k,'gift')end
n=l<=30 and p.ok or l<=55 and p.even or p.bad
end
if p.get then k=tK(aL,i.v*p.get//100)end
if p.late then k=tK(aL,i.v*(a.rnd(100)<=55 and 7 or 2)//10)end
if p.fine and not d_ then
local ed=L(c.cash,V(c.cash//50,20*P,3000*P))if ed>0 then a.pay('hero',{aL,'gov'},ed,'fine');d7=' '..a.F(d(-2550),a.money(ed))end
end
if p.energy or p.health then E.fx({energy=p.energy,health=p.health and-L(-p.health,N(0,c.health-10))},'tired')end
if p.stock and d_ then c.stock=c.stock+p.stock end
if p.jobless=='any'or p.jobless and not d_ then g.work=0 end
if p.badcl and not d_ then xS(g,p.badcl)end
local at=a.F(tw(n,i),a.money(k))..d7
if p.die and d_ then
a.news({'0BM','0BM'},0,_.pairs(g))local lB=c.pp
for f=#lB,1,-1 do if lB[f]==g then table.remove(lB,f)end end
end
if p.mood then E.fx({mood=(2*p.mood-(p.st or 0))//2})end
return at..(p.cl and xS(g,p.cl)or'')end
local function zs(aR,aE,df)local D={}for j=1,3 do D[j]={function(i)return aR(i,j)end,function(i)return df(i,j)end,can=aE and function(i)return aE(i,j)end}end
return D
end
am.def('tk_req',{t={'0dt','0dt'},who=dZ,
x=function(i)local g=dZ(i)if not g then return d(-2552)end
local l=ak:get('req'..i.tpl)return gp.tier(g.rel)..', '..g.rel..'/100. '..yH(l[5][i.v or 0]or l[1],i)
end,o=zs(function(i,j)if j==3 then return a.F(d(-2553),i.tpl==6 and 20 or 18)end
return yH(ak:get('req'..i.tpl)[j+1],i)end,EH,EI)})am.def('tk_pal',{who=dZ,t=function(i)local ba=ak:get('p_'..tostring(i.k));return ba and G(ba[1])or''end,
x=function(i)local ba=ak:get('p_'..tostring(i.k));return ba and tw(ba[2],i)or''end,o=zs(function(i,j)local ba=ak:get('p_'..tostring(i.k));return ba and tw(ba[j+2][1],i)or d(-1055)end,nil,Ek)})local function El(g,A)
local c,aE=a.st.hero,{}local be=E.age()local function aa(f,k,ax)if f~=A.palLast and(A.used[f]or 0)<(ax or 2)then for C=1,k do aE[#aE+1]=f end end end
aa('fish',2,3);aa('drink',1);aa('blood',1,1);aa('alibi',be<50 and 2 or 1,1)if c.home and c.home.town==c.town then aa('home',1,1)end
local x1=false
for C,D in ipairs(A.owed)do if D.k==2 and dZ(D)==g then x1=true end end
if not x1 then aa('money',3)end
if not g.wed and be>=22 and be<50 then aa('wed',3,1)end
if c.cash>=60*P then aa('bet',2,1)end
if c.cash>=2000*P or be>=35 then aa('word',1,3)end
return aE[1]and a.Self.choose(aE,'pal')end
local A5={money=1215,bet=1540,blood=625}a.on('week',function()local q,c=a.st,a.st.hero
if not c or c.dead or am.waiting()>0 then return end
local A=jf()if q.day-A.reqDay>=(q.detail==1 and 104 or q.detail==3 and 28 or 56)and a.rnd(100)<=22 then
local o={}for C,g in ipairs(c.pp)do
if not g.kin and g.town==c.town and g.rel>=32 and q.day-(g.reqDay or-99)>=56 then o[#o+1]=g end
end
if o[1]then
local g=o[a.rnd(#o)]local dR={1,2,3,4}if c.job then dR[#dR+1]=5 end
if c.hasRec then dR[#dR+1]=6 end
local iH=a.Self.choose(dR,'req')
if iH==A.reqTpl then iH=dR[1]==iH and dR[2]or dR[1]end
local rI=iH==1 and(24+a.rnd(5)*6)*P or iH==2 and 30*P or iH==3 and 10*P or iH==4 and 8*P
or iH==5 and N(40,E.pay(q.towns[c.job.town],c.job.tier,c.job.plot)//6)or 16*P
if am.push('tk_req',lF(g,{tpl=iH,amt=rI,v=a.rnd(#ak:get('req'..iH)[5]+1)-1}))then
A.reqDay,A.reqTpl,g.reqDay=q.day,iH,q.day
return
end
end
end
if q.day>=A.palNext then
local o={}for C,g in ipairs(c.pp)do if not g.kin and not g.mate and g.town==c.town and g.rel>=55 then o[#o+1]=g end end
if o[1]then
local g=o[a.rnd(#o)]local f=El(g,A)local n=f and A5[f]
if f and am.push('tk_pal',lF(g,{k=f,v=n and N(n%100*P,L(c.cash//100*(n//100),20000*P))or nil}))then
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
local g=dZ(D)if not g then table.remove(A.owed,j)elseif D.k==2 then
if am.push('tk_pal',lF(g,{k=a.rnd(100)<=61+g.rel//5 and'repay'or'late',v=D.amt}))then table.remove(A.owed,j)end
else
local h,m=_.pairs(g)local k=tK(D.town,D.amt)if k<D.full then a.news({'0dx','0dx'},0,h,m,a.money(k),a.money(D.full))else a.news({'0dy','0dy'},0,h,m,a.money(k))end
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
local function dv(k)return a.rnd(100)<=V(k,5,95)end
local nz=a.People.cases
local function aM(y,i)local n=type(y)=='table'and a.T(y)or d(y)if not n:find('[{<$]')then return n end
if n:find('{',1,true)then
local ai=i and(i.n or i.name)and(_.name(i):match('^%S+'))or''local dA,bg=nz(ai,i and i.f)local b=a.st.towns[W().town]
n=n:gsub('{([ngvc])}',function(f)return f=='n'and ai or f=='g'and dA or f=='v'and bg or w.name(b)end)local dY=i and i.f
n=n:gsub('{([^{}|]*)|([^{}|]*)}',function(h,m)return dY and m or h end)end
if n:find('<',1,true)then
local dY=W().sex==2
n=n:gsub('<([^<>|]*)|([^<>|]*)>',function(h,m)return dY and m or h end)
end
return(n:gsub('%$(%d+)',function(k)return a.money(tonumber(k)*P)end))end
local function bz(i)if not(i.n or i.name)then return end
for C,g in ipairs(W().pp)do
if i.name then if g.name and g.name[2]==i.name[2]then return g end
elseif not g.name and g.n==i.n and g.s==i.s and g.f==i.f then return g end
end
end
local function nB(i)local g=bz(i);if g then g.vq=a.st.day end end
local dz=E.boss
local function o6(y)local cP,aA,b=dz()if not cP then return 0 end
local k=L(N(2*P,aA*y//100),N(0,b[cP[2]]))if k>0 then a.pay(cP,'hero',k,'bonus')end
return k
end
local function ed(y)local cP,aA=dz()if not cP then return 0 end
local k=L(W().cash,N(2*P,aA*y//100))if k>0 then a.pay('hero',cP,k,'fine')end
return k
end
local vF=false
local function sJ(an,i)local c,q=W(),a.st
local F=a.Self.apply(an,{as={satiety='food',tr='trust',raise='_raise'},why=vF and'work'or'ill',who=an.tr and bz(i)or nil,meds=1})
local d7={}if an.mins then q.min=L(a.DAY,q.min+an.mins);F[#F+1]=a.span(an.mins)end
if an.bonus then
local k=o6(an.bonus)if k>0 then d7[#d7+1]=d(-2557)..a.money(k)..'.'end
end
if an.raise then
local k=o6(an.raise*12)if k>0 then d7[#d7+1]=d(-2558)..a.money(k)..'.'end
end
if an.fine then
local k=ed(an.fine)if k>0 then d7[#d7+1]=d(-2559)..a.money(k)..'.'end
end
local y1=an.skl or an.craft and an.craft[2]if y1 then
local ax=c.job and an.skl and N(c.skill,af.tier[c.job.tier].top)or 100
local k=L(ax,c.skill+(y1+1)//2)-c.skill
if k>0 then c.skill=c.skill+k;d7[#d7+1]=d(-2560)..k..'.'end
end
if an.hurt then
E.fx({health=-L(10,N(0,c.health-15))},'work')if not c.ill then c.ill={sev=1,days=0,len=5}end
d7[#d7+1]=d(-2561)
end
if an.cold then nB(i)end
if an.miss and c.job then c.job.miss=c.job.miss+an.miss;d7[#d7+1]=d(-2562)end
if an.sack and c.job then
E.lose({'0e3','0e3'})
d7[#d7+1]=d(-2563)end
local n=a.Self.words(F)if#d7>0 then n=n..(n~=''and' 'or'')..table.concat(d7,' ')end
return n
end
local function cB(an,i,at)local n=sJ(an,i)
if not at then return n end
return(at:gsub('^ ',''))..(n~=''and'\n'..n or'')end
local function dr(k)k=k*P
if W().cash<k then return a.F(d(-256),a.money(k))end
end
local iN=a.data(577,0,89,"|d_cow:01|d_hail:02|d_change:03|d_queue:04|d_press:05|d_plan:06|d_night:07|d_hen:08|d_dunce:09|d_mother:0A|d_case:0B|d_rumor:0C|d_penny:0D|d_rider:0E|d_road:0F|d_salt:0G|d_wire:0H|d_sweep:0I|d_strike:0J|d_invent:0K|d_cat:0L|d_wallet:0M|d_lot:0N|d_photo:0O|d_noise:0P|d_old:0Q|d_class:0R|q_circus:0S|q_petard:0T|q_twin:0U|q_flat:0V|q_bees:0W|q_piano:0X|q_chess:0Y|q_ring:0Z|q_vote:0a|q_ladder:0b|q_film:0c|q_swap:0d|q_frost:0e|q_heat:0f|q_goat:0g|q_ghost:0h|q_match:0i|q_debtor:0j|q_lamp:0k|q_lost:0l|q_stamp:0m|q_guard:0n|q_string:0o|q_find:0p|q_defend:0q|hd_newyear:0r|hd_thaw:0s|hd_labour:0t|hd_fires:0u|hd_fair:0v|hd_memory:0w|v_quarrel:0x|v_peace:0y|house_leak:0z|house_mice:0+|house_wall:0-|house_orchard:10|house_guests:11|s_blind:12|s_lame:13|s_deaf:14|s_rich:15|s_ball:16|s_bread:17|s_shoes:18|s_papers:19|s_record:1A|s_trusted:1B|s_fence:1C|s_seat:1D|s_vet:1E|s_scar:1F|s_famous:1G|s_notor:1H|s_letters:1I|s_lecture:1J|s_woman:1K|s_young:1L|s_kids:1M|s_spouse:1N|s_owed:1O|s_night:1P")local Bc=a.data(666,10,10,nil)local AR=a.data(676,7,7,nil)local A2={function(i)a.pay('hero','world',25*P,'scene')if dv(42+E.q(4)*8)then
a.pay('world','hero',160*P,'scene')return aM(d(-3331),i)..'\n'..sJ({fame=5},i)
end
return d(-3332)end,function()a.pay('hero','world',2*P,'scene')local l=a.rnd(1000)local k=l<=2 and 1000 or l<=30 and 60 or l<=180 and 5 or 0
if k>0 then a.pay('world','hero',k*P,'scene')end
return k==0 and d(-3333)or k>=1000 and d(-3334)..' (+'..a.money(k*P)..')'or d(-3335)..a.money(k*P)..'.'
end,function(i)return cB({cash=3+W().skill//5+a.rnd(4),energy=-16,fame=3},i,d(-3336))end,}local function Ed(t,i)if t.special then return A2[t.special](i)end
if t.pick then local o=t[a.rnd(t.pick)];return cB(o[1],i,aM(o[2],i))end
local o=jv.spec(t)if not o then return sJ(t,i)end
local cA,k,a1=a.Check.roll(o,(i.id or'?')..(t.try or t.luck or 0))local ad=cA>=0
local an=ad and t[1]or t[2]if cA~=1 then
local ko={}for f,y in pairs(an or{})do ko[f]=y end
an=ko
if cA==2 then an.mood=(an.mood or 0)+6 elseif cA==0 then an.energy=(an.energy or 0)-10;an.mood=(an.mood or 0)-3
else an.health=(an.health or 0)-3 end
end
return cB(an,i,aM(ad and t[3]or t[4],i))..'\n'..a.Check.say(cA,k,a1)end
function jv.spec(t)if t.luck then return{s={6},d=50-t.luck,dom='money'}elseif t.try==0 then return{sk='job',d=-10,dom='work'}elseif t.also then return{s={t.try,t.also},d=-5,dom=t.try==1 and'phys'or t.try==5 and'social'or'mind'}
elseif t.try then return{s={t.try},d=-5,dom=t.try==1 and'phys'or t.try==5 and'social'or'mind'}end
end
local function qi(z)local o,k=z:byte(1),tonumber(z:match('%d+'))if o==118 and k then
local y=Bc:get(k)if not y then return end
local e=z:sub(-1)=='b'return{t=y[1],x=y[e and 4 or 2],o=y[e and 5 or 3]}
elseif o==114 and k then
local t=AR:get(k)return t and{t={'0q9','0q9'},x=t[1],o={t[2],t[3]}}end
return iN:get(z)end
local function fa(v,D,i)local an=D[2]vF=i.w or false
local d7=an and Ed(an,i)or''local ci=D[3]and aM(D[3],i)or''local at=ci..(ci~=''and d7~=''and'\n'or'')..d7
if at==''then at=d(-3338)end
if a.Body and a.Body.busy then return at end
local b,aR=v.t,D[1]if i.n or i.name or a.T(aR):find('[{<$]')then a.news({'{1}.','{1}.'},W().town,{b[1],b[2]})else a.news({'{1}: {2}.','{1}: {2}.'},W().town,{b[1],b[2]},{aR[1],aR[2]})end
return at
end
local function bP()local p=a.st.scenes;local t=p and p[1];return t and t.a end
local function x6(mt)return setmetatable({t=function(i)local v=qi(mt or i.id);return v and a.T(v.t)or''end,x=function(i)local v=qi(mt or i.id)if not v then return''end
local n=aM(v.x,i)local A=v.more
if A then n=n..'\n'..aM(A[(a.year()+#(mt or i.id))%#A+1],i)end
return n
end,who=function(i)return bz(i)end,},{__index=function(C,f)if f~='o'then return end
local i=bP()local z=mt or i and i.id
local v=z and qi(z)if not v then return end
local F={}for j,D in ipairs(v.o)do
local bU=D.need or(D[2]and not D[2].try and not D[2].luck and(D[2].cash or 0)<0 and-D[2].cash)local o=D[2]and jv.spec(D[2])F[j]={mark=D.mark,function(h)local O=aM(D[1],h);return o and O..' · '..a.Check.word((a.Check.odds(o)))or O end,function(h)return fa(v,D,mt and{id=mt}or h)end,can=bU and function()return dr(bU)end or nil}
end
return F
end})end
am.def('day',x6())for z in('house_mice house_wall house_leak house_guests house_orchard'):gmatch('%S+')do
am.def(z,x6(z))end
local ru,u8,rb,uV,vf={'d_press','d_plan'},{'d_change','d_queue'},{'d_salt'},{'d_night','d_hen'},{'d_dunce','d_mother'}
local vg={farm={'d_cow','d_hail'},workshop={'d_press','d_plan','d_wire'},factory=ru,plant=ru,sawmill=ru,mine={'d_press','q_find'},market=u8,shop=u8,store={'d_change','d_queue','d_penny'},tavern=rb,cafe=rb,restaurant=rb,bank={'d_penny'},hospital=uV,clinic=uV,
school=vf,college=vf,university={'d_dunce'},court={'d_case','q_defend'},paper={'d_rumor'},townhall={'q_stamp'},depot={'d_rider','d_road'},park={'d_sweep'},port={'q_guard'},station={'q_guard'},theatre={'q_string'},club={'q_string'},}local kc={d_night=3,d_hen=3,d_dunce=3,d_mother=3,d_penny=2,d_wire=2,d_rumor=2,q_string=2}
local l0={d_press=3,d_plan=3,d_change=2,d_queue=2,q_find=1,q_guard=1,d_cow=2,d_hail=2}local fd={'d_strike','d_invent'}local vc={'d_cat','d_wallet','d_lot','d_photo','d_noise','d_old','d_class','q_circus','q_petard','q_twin','q_flat','q_bees',
'q_piano','q_chess','q_ring','q_vote','q_ladder','q_film','q_swap','q_frost','q_heat','q_goat','q_ghost','q_match','q_debtor','q_lamp','q_lost','s_blind','s_lame','s_deaf','s_rich','s_ball','s_bread','s_shoes','s_papers','s_record','s_trusted','s_fence','s_seat',
's_vet','s_scar','s_famous','s_notor','s_letters','s_lecture','s_woman','s_young','s_kids','s_spouse','s_owed','s_night'}local uW={{1,1,'hd_newyear'},{3,1,'hd_thaw'},{5,1,'hd_labour'},{6,24,'hd_fires'},{9,28,'hd_fair'},{11,8,'hd_memory'}}
jv.TRADE,jv.STREET,jv.WORK,jv.HOLIDAYS=vg,vc,fd,uW
local oP=10
jv.page=qi
local function r4(q)q=q or a.st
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
local v=r4(q)if c.houseGap>=v.h then v.h,v.hl=c.houseGap,c.houseLast end
c.houseGap,c.houseLast=nil,nil
end
local v=q.days
if v and v.hl then v.hl=v.hl:gsub('^h_','house_')end
for C,t in ipairs(q.scenes or{})do
if t.id=='day'and t.a and t.a.id and t.a.id:sub(1,2)=='h_'then
t.id,t.a='house_'..t.a.id:sub(3),{}end
end
end)local function gv(z,eU,bF)local ac=a.st.seen[z]if ac and a.st.day-ac<=eU then return false end
if bF and(bF<(kc[z]or 1)or bF>(l0[z]or 4))then return false end
if z=='q_frost'or z=='s_night'then return a.winter()end
if z=='q_heat'then local A=a.month();return A>=6 and A<=8 end
return z~='q_film'or a.year()>=1910
end
local function oC(dx)local c,q=W(),a.st
local S,K=c.job,0
if S then
local f=w.at(q.towns[S.town],S.plot)
local O=f and vg[f.id]if O then
for C,z in ipairs(O)do
if gv(z,400,S.tier)then K=K+500;if dx and K>=dx then return z,true end end
end
end
if q.day-S.since>=56 then
for C,z in ipairs(fd)do if gv(z,900)then K=K+100;if dx and K>=dx then return z,true end end end
end
end
for C,z in ipairs(vc)do if gv(z,900)then K=K+a.Self.weight(a.Self.AFF:get(z));if dx and K>=dx then return z end end end
return not dx and K or nil
end
local function aK(z,i,v)i.id=z
if not am.push('day',i)then return false end
a.st.seen[z]=a.st.day
v.last=a.st.day
return true
end
local function mM(v)local c,q=W(),a.st
local k=#c.pp
if k==0 then return end
local ez
for j=1,k do
local g=c.pp[(q.day+j)%k+1]if g.town==c.town and not g.kin then
local z
local n=g.vs or 0
if g.vq then
if q.day-g.vq>=21 then z='v_peace'end
elseif n==0 and g.rel>=30 then
if not g.vi then
local f=a.hash(q.seed,g.n or 1,g.s or 1,707)%oP
for B=0,oP-1 do if v.u>>(f+B)%oP&1==0 then f=(f+B)%oP;break end end
g.vi=f+1
end
z='v'..g.vi..'a'elseif n==1 and g.rel>=60 then z='v'..g.vi..'b'elseif n>=1 and g.rel>=45 then
ez=ez or a.rnd(60)if ez==1 then z,ez='v_quarrel',2 end
end
if z and aK(z,{f=g.f,n=g.n,s=g.s,name=g.name},v)then
if z=='v_peace'then g.vq=nil
elseif z~='v_quarrel'then g.vs=n+1;v.u=v.u|1<<g.vi-1 end
v.v=q.day+(q.detail==1 and 56 or q.detail==3 and 14 or 28)+a.rnd(14)
return true
end
end
end
end
local function Bw(v)local c,q=W(),a.st
local ab,Q=c.home,{}if ab and ab.town==c.town and(ab.own or ab.kin)then
local b=q.towns[ab.town]local f,g=w.at(b,ab.plot)if f and f.cap>0 and w.isOpen(b,ab.plot)then
Q[1],Q[2]='house_mice','house_wall'if w.condOf(g)<=7 then Q[#Q+1]='house_leak';Q[#Q+1]='house_leak'end
local nR=f.garden
if ab.own and a.House then
nR=a.House.has('garden')if w.numOf(g)>0 and a.House.has('rent')then Q[#Q+1]='house_lodger'end
end
local A=a.month()if nR and(A==8 or A==9)then Q[#Q+1]='house_orchard';Q[#Q+1]='house_orchard'end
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
local v=r4()local Y=q.day
local A,Cb=a.month(),Y%28+1
for CZ,t in ipairs(uW)do
if t[1]==A and t[2]==Cb then
local Eo=q.detail==1 and 6 or q.detail==3 and 1 or 2
if not(c.jail or c.army)and am.waiting()==0 and(a.year()+CZ)%Eo==0 then aK(t[3],{},v)end
return
end
end
if c.ill and c.ill.sev==2 or c.health<20 or c.jail or c.army or am.waiting()>0 or Y-v.last<3 then return end
if Y-c.day0<12 then return end
if Y%7==0 then
if Y>=v.v and mM(v)then return end
if Y>=v.h and Bw(v)then return end
end
if Y<v.n or c.inc and Y-(c.inc.day or-10)<3 then return end
local K=oC()if K>0 then
local z,fL=oC(a.rnd(K))if z then aK(z,{w=fL or nil},v)end
end
v.n=Y+(q.detail==1 and 46 or q.detail==3 and 10 or 32)+a.rnd(14)end)local df=a.A and a.A.by.go
if df then
local ay=df.run
df.run=function(c,b,j,h)local at=ay(c,b,j,h)local bN=h and h.mode and h.mode.id
if(bN=='foot'or bN=='cart')and not c.dead and not(c.jail or c.army)and am.waiting()==0 then
local v=r4()local Y=a.st.day
if Y>=v.r and Y-v.last>=2 and Y-c.day0>=12 then
local z=bN=='foot'and a.rnd(4)or 4+a.rnd(3)if z==v.rl then z=bN=='foot'and z%4+1 or 5+(z-4)%3 end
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
local ck=a.Story and a.Story.sums or function(n)return n end
local fn={}a.Family=fn
local function G(y)return d(y[1],y[2])end
local function W()return a.st.hero end
local function ag()local q=a.st
local x=q.fam
if not x then x={kids={},gap=q.day+20,gen=1};q.fam=x end
return x
end
local function fE()for C,g in ipairs(W().pp)do if g.mate then return g end end end
local function jQ(k)for C,g in ipairs(W().pp)do if g.kin==k then return g end end end
local function e8(f)return(a.st.day-f.b)//336 end
fn.kidAge=e8
local function iv()local c=W();return c.home and c.home.town==c.town end
local function qR(p)local c=W();return p and p.mate>=2 and c.home and c.home.town==p.town or false end
local function c1(g)return _.name(g):match('^%S+')end
local fJ={s=1}local function iz(f)fJ.f,fJ.n=f.f,f.n;return c1(fJ)end
local function xj(f)fJ.f,fJ.n=f.f,f.n;return(_.pairs(fJ))end
local function m2(k)return(k>0 and'+'or'')..k end
local function ut(b,l)local Q={}for j=1,#b.plots do if w.isOpen(b,j)and w.at(b,j).jobs>0 then Q[#Q+1]=j end end
return#Q>0 and Q[l%#Q+1]or 0
end
local function to(b,fg)local a_=a.Towns
if not(a_ and a_.ntax)then return fg end
return fg-fg*a_.tax(b)//100-(a_.stateAcc(b)and fg*a_.ntax(b)//100 or 0)
end
local function wv(b,bj,fg)if fg<=0 or not w.isOpen(b,bj)then return 0 end
local bg=w.at(b,bj).pub and'gov'or'biz'if b[bg]<fg then return 0 end
a.pay({b.id,bg},'hero',fg,'family')local a_=a.Towns
if a_ and a_.ntax then
a.pay('hero',{b.id,'gov'},fg*a_.tax(b)//100,'tax')
local fu=a_.stateAcc(b)if fu then a.pay('hero',fu,fg*a_.ntax(b)//100,'state')end
end
return to(b,fg)end
local function s0(c,f)local i=e8(f)if f.away or i<16 or f.sch or(f.edu or 1)>=3 and i<=21 then f.work=nil;return 0 end
local b=a.st.towns[c.home and c.home.town or c.town]
if not(f.work and f.wt==b.id and w.isOpen(b,f.work))then f.work,f.wt=ut(b,f.b+a.st.day//336),b.id end
if f.work==0 then f.work=nil;return 0 end
return w.wage(b,af.tier[(f.lv or 0)>=50 and 2 or 1].pay)end
local function dr(k)if W().cash<k then return a.F(d(-256),a.money(k))end end
local function gj(k,aL,eV)local aj=dr(k)if aj then a.note(aj);return false end
a.pay('hero',{aL or W().town,eV and'gov'or'biz'},k,'family')return true
end
local function kw(k)local b=E.town()a.pay(b.folk>=k and{b.id,'folk'}or'world','hero',k,'family')
end
local function qJ(aF)local q=a.st
if q.min+aF>a.DAY then return d(-466)end
end
local function ta(g)if not g.look then g.look=a.Face.random(g.f and 2 or 1,(g.n or 1)*977+(g.s or 1)*131+(g.f and 7 or 0))end
return g.look
end
local function n1(f)if not f.look then
local c,k0=W(),a.Face
local cb=f.n*131+f.b%9973+(f.f and 7 or 0)local o=k0.parse(k0.random(f.f and 2 or 1,cb))if not f.ad then
local i=k0.parse(c.look or k0.random(c.sex,5+(c.n or 1)))local p=fE()local e=p and k0.parse(ta(p))or k0.parse(k0.random(f.f and 2 or 1,cb+5))
for C,B in ipairs{1,3,4,5,6,7,11}do o[B]=a.hash(cb,60+B)%2==0 and i[B]or e[B]end
end
o[8],o[10]=1,1
f.look=table.concat(o,'.')end
return f.look
end
local function td(g)local F={}for B=1,6 do F[B]=2+a.hash(g.n or 1,g.s or 1,B,5)%5 end
return F
end
local uI={{'0qB','0qB'},{'0qC','0qC'},{'0qD','0qD'},
{'0qE','0qE'},{'0qF','0qF'},{'0qG','0qG'}}local function cL(f)if not f.st then
local i=W().stats or{}
local p=not f.ad and fE()local e=p and td(p)local cb=f.n*31+f.b%997
f.st={}for B=1,6 do
local b2=f.ad and 2+a.hash(cb,B,4)%5 or i[B]or 4
local jj=e and e[B]or 2+a.hash(cb,B,3)%5
f.st[B]=V((b2+jj+1)//2+a.hash(cb,B,7)%3-1,1,7)end
f.ch=a.hash(cb,11)%6+1
end
f.up=f.up or{0,0,0,0,0,0}return f
end
local function gz(f,B)cL(f);if f.st[B]<7 and f.up[B]<2 then f.st[B],f.up[B]=f.st[B]+1,f.up[B]+1;return true end end
fn.kidName,fn.age,fn.lift,fn.mate=iz,e8,gz,fE
local function ga(i)local x=a.st.fam;return x and x.kids[i.k or 0]end
local function cM(i,k)local f=ga(i);if f then f.bond=V(f.bond+k,0,100)end end
local function fY(B,aH)return a.rnd(100)<=aH+30+E.q(B)*8 end
local nz=a.People.cases
local function iA(i)if i.who then return c1(i.who)end
if i.k then local f=ga(i);return f and iz(f)or''end
if i.nm then fJ.f,fJ.n=i.f,i.nm;return c1(fJ)end
if i.kin then return i.kin==1 and d(-3345)or d(-2522)end
if i.p then local p=fE();return p and c1(p)or''end
return''end
local function od(h)return(tostring(h or''):gsub('%%','%%%%'))end
local function aM(y,i)local n=type(y)=='table'and ck(G(y))or y
local k=iA(i)local dA,bg=nz(k,i.f)local b=a.st.towns[i.c or W().town]n=n:gsub('{n}',od(k)):gsub('{g}',od(dA)):gsub('{v}',od(bg)):gsub('{c}',b and od(w.name(b))or'?'):gsub('{m}',od(i.v and a.money(i.v)or i.m))
if a.ru and i.kin then
for C,f in ipairs{'Отец','Мама','Отца','Маму','Мамы'}do n=n:gsub('([%a\128-\255,] )'..f..'%f[^%w\128-\255]',function(e)return e..a.lower(f)end)end
end
n=n:gsub('{([^{}|]*)|([^{}|]*)}',i.f and'%2'or'%1')return(n:gsub('<([^<>|]*)|([^<>|]*)>',W().sex==2 and'%2'or'%1'))
end
local function dI(an,i,eZ)local c=W()if an.cash and an.cash<0 and not gj(-an.cash*P,i.c)then return false end
if an.cash and an.cash>0 then kw(an.cash*P)end
a.Self.apply(an,{as={cash='_',craft='_'}})if an.love then
local p=fE()if p then p.love=V(p.love+an.love,0,100);eZ[#eZ+1]=d(-3346)..m2(an.love)..'.'end
end
local f=ga(i)if f then
if an.bond then f.bond=V(f.bond+an.bond,0,100);eZ[#eZ+1]=iz(f)..d(-3347)..m2(an.bond)..'.'end
if an.kidedu then f.edu=N(f.edu or 1,an.kidedu)end
if an.away then f.away,f.sch,f.tut=true,nil,nil end
end
if an.craft and c.skill<60 then c.skill=L(60,c.skill+an.craft[2])end
return true
end
local function kr(cl,i)local o=cl.cost;if type(o)=='function'then o=o(i)end;return o end
local function pg(b,h,mJ,v)v=v or{}local D={}for j,cl in ipairs(mJ)do
local hO,ci,is=cl[2],cl[3],cl[4]
if type(ci)=='table'and ci[1]==nil then is,ci=ci,nil end
if type(hO)=='table'and hO[1]~=nil then ci,hO=hO,nil end
D[j]={function(i)local n=type(cl[1])=='function'and cl[1](i)or aM(cl[1],i)local o=cl.shown and kr(cl,i)return o and n..' · '..a.money(o)or n
end,function(i)local c,eZ=W(),{}local o=kr(cl,i)if o and not gj(o,i.c,cl.gov)then return false end
local F
if type(hO)=='function'then
F=hO(c,i,eZ)if F==false then return false end
elseif hO and not dI(hO,i,eZ)then return false end
if is then dI(is,i,eZ)end
F=F or ci
local n=F and aM(F,i)or''if#eZ>0 then n=n..' '..table.concat(eZ,' ')end
if not v.quiet and not G(b):find('{',1,true)then a.news({'{1}.','{1}.'},0,b)end
return n
end,can=function(i)local o=kr(cl,i)or type(hO)=='table'and hO.cash and hO.cash<0 and-hO.cash*P
return cl.can and cl.can(i)or o and dr(o)or nil
end}end
return{t=function(i)return aM(b,i)end,x=function(i)return aM(h,i)end,o=D,who=v.who}end
local wh,wb
local Eh={__index=function(g,I)if wh~=g then wh,wb=g,pg(g[1]())end
return wb[I]end}local function ba(z,Dt)am.def('f_'..z,setmetatable({Dt},Eh))end
local function F1(z,i)for C,t in ipairs(a.st.scenes or{})do if t.id==z and(not i or t.a.k==i.k and t.a.kin==i.kin)then return true end end
end
local function aK(z,i)
z='f_'..z
if F1(z,i)then return false end
return am.push(z,i)end
local function c2()return am.waiting()==0 end
local function uq()return fE()end
local function Ge(i)local f,c=ga(i),W()return f and{look=n1(f),age=e8(f),f=f.f,n=f.n,s=c.s or c.fam or 1}
end
local function Gf(i)return jQ(i.kin)end
local function hV(bA)local q,x,p=a.st,ag(),fE()if not p then return end
a.news(bA,0,_.pairs(p))p.mate,p.love,p.seen,p.eve,p.gift,p.asked=nil,nil,nil,nil,nil,nil
p.ex=true
p.rel=L(p.rel,25)x.m,x.want=nil,nil
if p.f then x.due=nil end
local cj=q.scenes
if cj then for j=#cj,2,-1 do if cj[j].a.p then table.remove(cj,j)end end end
end
local function wd(g)return 40+g.rel//2+E.q(5)*6-((W().traits or{}).scar and 8 or 0)end
function fn.canCourt(g)local be=E.age()return not fE()and not(g.kin or g.sibling or g.wed)and g.rel>=45 and be>=18 and g.age>=17 and math.abs(g.age-be)<=20
end
local function B1(g)local q,c=a.st,W()if not fn.canCourt(g)or not gj(4*P)then return end
q.min=q.min+120
g.last=q.day
if a.rnd(100)>wd(g)then
g.rel=V(g.rel-4,0,100)E.fx({mood=-6})a.note(aM({'0qK','0qK'},{who=g,f=g.f}))
return
end
g.mate,g.love,g.seen=1,35,q.day
if g.rel<50 then g.rel=50 end
ta(g)ag().m=true
a.news({'0qL','0qL'},0,_.pairs(g))aK('love_first',{p=1,f=g.f})a.save()end
s.personMore[#s.personMore+1]=function(e,g)
if g.mate then e[#e+1]={'b',d(-972),s.link('family')};return end
if not fn.canCourt(g)then return end
local c=W()local aj=g.town~=c.town and d(-728)or g.last==a.st.day and d(-730)
or qJ(120)or dr(4*P)local aV=wd(g)e[#e+1]={'s',aV>=85 and d(-3350)or aV>=65 and d(-3351)
or d(-3352)}e[#e+1]={'b',d(-3353),function()B1(g)end,a.span(120)..' · '..a.money(4*P),aj or nil}
end
local function sF(dY,aZ)local x=ag()for j=0,11 do
local k,fc=(aZ+j-1)%12+1,false
for C,f in ipairs(x.kids)do fc=fc or(f.n==k and(f.f and true or false)==(dY and true or false))end
if not fc then return k end
end
return(aZ-1)%12+1
end
local oZ
function fn.kid(dY,dj,k)return oZ(dY,dj,k)end
oZ=function(dY,dj,k,Bn)local q,x=a.st,ag()local f={n=k,f=dY and true or false,b=q.day-dj*336,bond=dj>0 and 35 or 60,done=dj,edu=1,ad=Bn or nil}x.kids[#x.kids+1]=f
x.due,x.want=nil,nil
n1(f);cL(f)a.news({'0qQ','0qQ'},0,xj(f))
return f
end
local function gt(i,em)local g=jQ(i.kin)if g then g.sick=a.rnd(100)>em or nil end
end
local function xU()if not w.has(E.town(),'medicine')then return d(-461)end
end
local k2={who=uq}
ba('love_first',function()return{'0qR','0qR'},{'0qS','0qS'},{
{{'0qT','0qT'},{love=8,mood=14,stress=-10},{'0qU','0qU'}},{{'0qV','0qV'},{love=12,stress=-6},{'0qW','0qW'}},
{{'0qX','0qX'},{love=10,mood=16},{'0qY','0qY'}}},k2 end)local function zZ(Cv)return function(c,i,eZ)local p=fE()
if not p then return end
p.mate=3
a.Archive.keep(3,p)a.news({'0qZ','0qZ'},0,_.pairs(p))if Cv then
for C,o in ipairs(c.pp)do if o.town==c.town and o~=p then o.rel=V(o.rel+6,0,100)end end
dI({mood=25,stress=-20,fame=10,love=18},i,eZ)
else dI({mood=18,stress=-12,love=14},i,eZ)end
end
end
ba('wedding',function()return{'0qa','0qa'},{'0qb','0qb'},{
{{'0qc','0qc'},zZ(true),{'0qd','0qd'},cost=40*P},
{{'0qe','0qe'},zZ(false),{'0qf','0qf'},cost=5*P,gov=true},
{{'0qg','0qg'},{love=-8},{'0qh','0qh'}}},{who=uq,quiet=true}end)ba('quarrel_money',function()return{'0qi','0qi'},{'0qj','0qj'},{
{{'0qk','0qk'},{love=7,stress=4,craft={11,1}},{'0ql','0ql'}},{{'0qm','0qm'},{cash=-10,love=10},{'0qn','0qn'}},
{{'0qo','0qo'},{love=-14,stress=-4,mood=-8},{'0qp','0qp'}}},k2 end)ba('quarrel_time',function()return{'0qq','0qq'},{'0qr','0qr'},{
{{'0qs','0qs'},{love=14,stress=-10,energy=10},{'0qt','0qt'}},{{'0qu','0qu'},{love=2,stress=3},{'0qv','0qv'}},
{{'0qw','0qw'},{love=-12,mood=-5},{'0qx','0qx'}}},k2 end)ba('partner_ill',function()return{'0qy','0qy'},{'0qz','0qz'},{
{{'0q+','0q+'},{love=12},{'0q-','0q-'},cost=9*P,gov=true},{{'0r0','0r0'},{energy=-28,stress=8,love=15,craft={12,1}},{'0r1','0r1'}},
{{'0r2','0r2'},{love=-15,mood=-6},{'0r3','0r3'}}},k2 end)ba('partner_offer',function()return{'0r4','0r4'},{'0r5','0r5'},{
{{'0r6','0r6'},function(c,i,eZ)a.pay('world','hero',26*P,'family');dI({love=4,stress=8},i,eZ)end,{'0r7','0r7'}},
{{'0r8','0r8'},{love=8,mood=6},{'0r9','0r9'}},{{'0rA','0rA'},function(c,i,eZ)a.pay('world','hero',14*P,'family');dI({love=-7},i,eZ)end,{'0rB','0rB'}}},k2 end)
ba('partner_day',function()return{'0rC','0rC'},{'0rD','0rD'},{
{{'0rE','0rE'},{cash=-7,love=14,mood=10},{'0rF','0rF'}},{{'0rG','0rG'},{love=5,mood=4},{'0rH','0rH'}},
{{'0rI','0rI'},{love=-6,mood=3},{'0rJ','0rJ'}}},k2 end)ba('leaving',function()return{'0rK','0rK'},{'0rL','0rL'},{
{{'0rM','0rM'},function(c,i)local p=fE()if p and a.rnd(100)<=60+E.q(5)*8 then p.love=32;p.seen=a.st.day;return{'0rN','0rN'}end
local n=aM({'0rO','0rO'},i)hV({'0rP','0rP'});E.fx({mood=-34})
return n
end},{{'0rQ','0rQ'},function(c,i)hV({'0rR','0rR'});E.fx({mood=-15})return{'0rS','0rS'}
end}},{who=uq,quiet=true}end)ba('expecting',function()return{'0rT','0rT'},{'0rU','0rU'},{
{{'0rV','0rV'},{love=14,mood=22,stress=-8},{'0rW','0rW'}},{{'0rX','0rX'},{love=10,energy=-12,craft={4,4}},{'0rY','0rY'}},
{{'0rZ','0rZ'},{love=12,stress=-6},{'0ra','0ra'}}},k2 end)local function vP(v)return{function(i)fJ.f,fJ.n=i.f,sF(i.f,i.i+v);return c1(fJ)end,function(c,i)
local f=oZ(i.f,0,sF(i.f,i.i+v))E.fx({mood=25})local p=fE()if p then p.love=V(p.love+10,0,100)end
return d(-3429)..iz(f)..d(-3430)
end}end
ba('born',function()return{'0rd','0rd'},{'0re','0re'},
{vP(0),vP(3)},{quiet=true}end)ba('adopt',function()return{'0rf','0rf'},{'0rg','0rg'},{
{{'0rh','0rh'},function(c,i)local n=aM({'0ri','0ri'},i)
oZ(i.f,i.m,i.nm,true);E.fx({mood=18})return n
end,cost=25*P,gov=true},{{'0rj','0rj'},{stress=5},{'0rk','0rk'}}},{quiet=true}end)
local f2={who=Ge}ba('k1',function()return{'0rl','0rl'},{'0rm','0rm'},{
{{'0rn','0rn'},{bond=8,mood=12},{'0ro','0ro'}},{{'0rp','0rp'},{bond=5,mood=12},{'0rq','0rq'}}},f2 end)
ba('k3',function()return{'0rr','0rr'},{'0rs','0rs'},{
{{'0rt','0rt'},{bond=8,energy=-14},{'0ru','0ru'},cost=10*P,gov=true},{{'0rv','0rv'},{bond=8,stress=6},{'0rw','0rw'},cost=25,shown=true,can=xU},
{{'0rx','0rx'},{energy=-30,stress=14,bond=10},{'0ry','0ry'}}},f2 end)
ba('k5',function()return{'0rz','0rz'},{'0r+','0r+'},{
{{'0r-','0r-'},{bond=10,energy=-8,kidedu=1},{'0s0','0s0'}},{{'0s1','0s1'},{bond=9,mood=8},{'0s2','0s2'}},
{{'0s3','0s3'},{bond=-5},{'0s4','0s4'}}},f2 end)ba('k7',function()return{'00m','00m'},{'0s5','0s5'},{
{{'0s6','0s6'},{cash=-8,bond=6,kidedu=2},{'0s7','0s7'}},
{{'0s8','0s8'},{energy=-16,bond=12,kidedu=2},{'0s9','0s9'}},{{'0sA','0sA'},{bond=-4,cash=4},{'0sB','0sB'}}},f2 end)
ba('k9',function()return{'0sC','0sC'},{'0sD','0sD'},{
{{'0sE','0sE'},{bond=14,mood=10,cash=-3},{'0sF','0sF'}},{{'0sG','0sG'},{bond=2,energy=-5},{'0sH','0sH'}},
{{'0sI','0sI'},{bond=-14,stress=3},{'0sJ','0sJ'}}},f2 end)ba('k11',function()return{'0sK','0sK'},{'0sL','0sL'},{
{{'0sM','0sM'},{bond=12,energy=-14,fame=1},{'0sN','0sN'}},{{'0sO','0sO'},{cash=-4,bond=6},{'0sP','0sP'}},
{{'0sQ','0sQ'},{bond=-10,stress=4},{'0sR','0sR'}}},f2 end)ba('k13',function()return{'0sS','0sS'},{'0sT','0sT'},{
{{'0sU','0sU'},{bond=10,mood=8},{'0sV','0sV'}},{{'0sW','0sW'},{bond=4},{'0sX','0sX'}},
{{'0sY','0sY'},{bond=-12,craft={4,1}},{'0sZ','0sZ'}}},f2 end)ba('k15',function()return{'0sa','0sa'},{'0sb','0sb'},{
{{'0sc','0sc'},{cash=-45,bond=10,kidedu=3},{'0sd','0sd'}},{{'0se','0se'},function(c,i,eZ)
local f=ga(i)if f then f.lv=N(f.lv or 0,12,c.skill//2)end
dI({bond=12,energy=-8},i,eZ)end,{'0sf','0sf'}},{{'0sg','0sg'},{bond=8},{'0sh','0sh'}}},f2 end)
local function zx(k,an)return function(c,i,eZ)local f=ga(i)a.pay('hero','world',k,'family')if f then f.cash=(f.cash or 0)+k end
dI(an,i,eZ)end
end
ba('k18',function()return{'0si','0si'},{'0sj','0sj'},{
{{'0sk','0sk'},zx(30*P,{bond=14,away=1,mood=-4}),{'0sl','0sl'},can=function()return dr(30*P)end},
{{'0sm','0sm'},{bond=8,away=1,mood=-6},{'0sn','0sn'}},{{'0so','0so'},{bond=-2,mood=4},{'0sp','0sp'}}},f2 end)
ba('k_letter',function()return{'0sq','0sq'},{'0sr','0sr'},{
{{'0ss','0ss'},{bond=8,stress=-8},{'0st','0st'}},{{'0su','0su'},zx(10*P,{bond=7}),{'0sv','0sv'},can=function()return dr(10*P)end},
{{'0sw','0sw'},{bond=10,mood=14,energy=-5},{'0sx','0sx'}}},f2 end)local function wO(k)return function(c,i,eZ)
local f=ga(i)local aP=f and L(f.cash or 0,k)or 0
if aP>0 then f.cash=f.cash-aP end
a.pay('world','hero',k,'family')end
end
ba('k_help',function()return{'0sy','0sy'},{'0sz','0sz'},{
{{'0s+','0s+'},wO(24*P),{'0s-','0s-'},{bond=4,mood=8}},{{'0t0','0t0'},wO(4*P),{'0t1','0t1'},{bond=9,mood=10}}},f2 end)
local rm={who=Gf}ba('kin_ill',function()return{'0t2','0t2'},{'0t3','0t3'},{
{{'0t4','0t4'},function(c,i)gt(i,92);E.fx({mood=4})end,{'0t5','0t5'},cost=20*P,gov=true},
{{'0t6','0t6'},function(c,i)gt(i,80)end,{'0t7','0t7'},cost=25,shown=true,can=xU},{{'0t8','0t8'},function(c,i)gt(i,55);E.fx({mood=-5})end,{'0t9','0t9'}}},rm end)
ba('kin_parcel',function()return{'0tA','0tA'},{'0tB','0tB'},{
{{'0tC','0tC'},{rations=2,mood=14,stress=-8},{'0tD','0tD'}},{{'0tE','0tE'},{rations=2,cash=-8,mood=16,stress=-10},{'0tF','0tF'}}},rm end)
ba('kin_help',function()return{'0tG','0tG'},{'0tH','0tH'},{
{{'0tI','0tI'},{cash=-12,mood=10},{'0tJ','0tJ'}},{{'0tK','0tK'},{energy=-5,stress=3},{'0tL','0tL'}}},rm end)
ba('kin_dead',function()return{'0tM','0tM'},{'0tN','0tN'},{
{{'0tO','0tO'},{cash=-10,stress=6,mood=-14,energy=-10},{'0tP','0tP'}},
{{'0tQ','0tQ'},{mood=-16,stress=4},{'0tR','0tR'}}},{quiet=true}end)ba('kin_house',function()return{'0tS','0tS'},{'0tT','0tT'},{
{{'0tU','0tU'},{},{'0tV','0tV'}},{{'0tW','0tW'},function(c,i)local ab=c.home
if not(ab and ab.own and ab.town==i.c)then return d(-3553)end
local n=T.by.sell_home.run(c,a.st.towns[ab.town])E.fx({mood=-8})return n..' '..d(-3554)
end}},{quiet=true}end)local iO={priv=14*P,board=24*P,tut=8*P}local function cN(i)return i.v end
ba('kn_snob',function()return{'0tZ','0tZ'},{'0ta','0ta'},{
{{'0tb','0tb'},function(c,i)if fY(5,30)then cM(i,10);gz(ga(i),2);return{'0tc','0tc'}end
cM(i,-8);return{'0td','0td'}end},{{'0te','0te'},function(c,i)cM(i,3);gz(ga(i),5);return{'0tf','0tf'}end,cost=cN},
{{'0tg','0tg'},function(c,i)cM(i,-6);return{'0th','0th'}end,{mood=-6}}},f2 end)
ba('kn_night',function()return{'0ti','0ti'},{'0tj','0tj'},{
{{'0tk','0tk'},function(c,i)local f=ga(i);f.sch=nil;cM(i,18);return{'0tl','0tl'}end,{mood=12}},
{{'0tm','0tm'},function(c,i)cM(i,-5);gz(ga(i),2);return{'0tn','0tn'}end,{stress=6}}},f2 end)
ba('kn_gift',function()return{'0to','0to'},{'0tp','0tp'},{
{{'0tq','0tq'},function(c,i)local f=cL(ga(i));local B=1
for j=2,6 do if f.st[j]>f.st[B]then B=j end end
gz(f,B);gz(f,B)return{'0tr','0tr'}
end,cost=cN},{{'0ts','0ts'},function(c,i)local f=cL(ga(i));local B=1
for j=2,6 do if f.st[j]>f.st[B]then B=j end end
gz(f,B);cM(i,6)return{'0tt','0tt'}
end,{energy=-16}},{{'0tu','0tu'},function(c,i)cM(i,3);return{'0tv','0tv'}end}},f2 end)ba('kn_fight',function()return{'0tw','0tw'},{'0tx','0tx'},{
{{'0ty','0ty'},function(c,i)cM(i,12);gz(ga(i),1);return{'0tz','0tz'}end,{mood=10}},
{{'0t+','0t+'},function(c,i)cM(i,-6);gz(ga(i),5);return{'0t-','0t-'}end,{fame=3}}},f2 end)
ba('kn_talk',function()return{'0u0','0u0'},{'0u1','0u1'},{
{{'0u2','0u2'},function(c,i)gz(ga(i),4);cM(i,4);return{'0u3','0u3'}end},
{{'0u4','0u4'},function(c,i)cM(i,8);return{'0u5','0u5'}end,{mood=8}}},f2 end)ba('kn_widow',function()return{'0u6','0u6'},{'0u7','0u7'},{
{{'0u8','0u8'},{'0u9','0u9'},{stress=-10,energy=10}},{{'0uA','0uA'},{'0uB','0uB'},{mood=6}}},{quiet=true}end)
ba('kn_far',function()return{'0uC','0uC'},{'0uD','0uD'},{
{{'0uE','0uE'},{'0uF','0uF'},{mood=14}},{{'0uG','0uG'},{'0uH','0uH'},{mood=6}}},{quiet=true}end)
local function pm(c,x,p)local gL,e5,i6,vG=0,0,0,false
local m8=qR(p)if m8 then gL,i6=7,1 end
for C,f in ipairs(x.kids)do
if not f.away then
local i=e8(f)if f.sch~=3 then
i6=i6+1
if i<7 then gL,e5=gL+3,e5+20 elseif i<16 then gL,e5=gL+5,e5+30 else gL,e5=gL+3,e5+10 end
end
if i<3 then vG=true end
if i<=18 then e5=e5+(f.sch==2 and iO.priv or f.sch==3 and iO.board or 0)+(f.tut and iO.tut or 0)end
end
end
local ab=c.home
if ab and ab.rent and i6>0 then
local b=a.st.towns[ab.town]if w.isOpen(b,ab.plot)then e5=e5+w.rentAt(b,ab.plot)*L(i6,4)//5 end
end
local aA=0
if m8 and not vG and p.work>0 then
local b=a.st.towns[p.town]if w.isOpen(b,p.work)then aA=w.wage(b,af.tier[tonumber(w.at(b,p.work).tiers:sub(1,1))].pay)end
end
local mC=0
for C,f in ipairs(x.kids)do mC=mC+s0(c,f)end
return gL,e5,aA,mC
end
fn.costs=pm
local function C0(c,x,p)local gL,e5,aA=pm(c,x,p)if aA>0 then wv(a.st.towns[p.town],p.work,aA)end
for C,f in ipairs(x.kids)do if f.work then wv(a.st.towns[f.wt],f.work,s0(c,f))end end
if gL==0 and e5==0 then x.bad=nil;return end
local lg=L(gL,N(0,c.stock-2))c.stock=c.stock-lg
local bU=e5+(gL-lg)*10
local dD=L(bU,N(0,c.cash))a.pay('hero',{c.town,'biz'},dD,'family')if dD>=bU then x.bad=nil;return end
local fq=false
for C,f in ipairs(x.kids)do if not f.away then f.bond=N(0,f.bond-3);fq=true end end
if p then p.love=N(0,p.love-3)end
E.fx({mood=-6})x.bad=(x.bad or 0)+1
if fq then a.news({'0uI','0uI'},0)end
if x.bad>=3 then
local de=false
for C,f in ipairs(x.kids)do if f.sch or f.tut then f.sch,f.tut,de=nil,nil,true end end
if de then a.news({'0uJ','0uJ'},0)end
x.bad=nil
end
end
local iN={1,3,5,7,9,11,13,15,18}local fO={'quarrel_money','quarrel_time','partner_ill','partner_offer','partner_day'}
local function gm()local q,c=a.st,W()if not c or c.dead then return end
local x,p=ag(),fE()if x.m and not p then
x.m,x.want=nil,nil
if c.sex~=2 then x.due=nil end
local cj=q.scenes
if cj then for j=#cj,1,-1 do if cj[j].a.p then table.remove(cj,j)end end end
aK('kn_widow',{})
end
for k=1,2 do
local I,g='k'..k,jQ(k)if g then x[I]=g.town
elseif x[I]then
aK('kin_dead',{kin=k,f=k==1,c=x[I]})x[I]=nil
if not x.k1 and not x.k2 and x.hk and c.home and c.home.own then aK('kin_house',{c=c.home.town})end
end
end
x.hk=c.home and c.home.kin and true or nil
if not p and#x.kids==0 and not x.k1 and not x.k2 then return end
C0(c,x,p)if p then
local ja,fP=q.day-(p.seen or 0),p.town~=c.town
if ja>21 or(fP and ja>10)then p.love=N(0,p.love-(fP and 3 or 2))elseif p.mate>=2 and p.love<90 then p.love=p.love+1 end
if p.rel<40 then p.rel=40 end
p.last=q.day
local m8=qR(p)if m8 then p.home=c.home.plot end
local i={p=1,f=p.f}if p.love<=12 and aK('leaving',i)then return end
if p.mate==2 and p.love>=75 and not p.asked and m8 and aK('wedding',i)then p.asked=q.day;return end
if p.asked and q.day-p.asked>120 then p.asked=nil end
if q.day%28==0 and x.want and not x.due and m8 and p.love>=50 and p.f~=(c.sex==2)and#x.kids<6
and(p.f and p.age or E.age())<45 and a.rnd(4)==1 then
x.due,x.want=q.day+250+a.rnd(25),nil
aK('expecting',i)end
end
if x.due and q.day>=x.due and(not p or qR(p))and aK('born',{f=a.rnd(2)==1,i=a.rnd(12)})then x.due=nil;return end
for j,f in ipairs(x.kids)do
local i=e8(f)for C,ac in ipairs(iN)do
if i>=ac and f.done<ac and not f.away then
if i>ac+1 then f.done=ac
elseif aK('k'..ac,{k=j,f=f.f})then f.done=ac;return
else break end
end
end
end
if not c2()then return end
if#x.kids>0 and q.day>=(x.kn or 0)and a.rnd(3)==1 then
local aE={}for j,f in ipairs(x.kids)do
local i=e8(f)if not f.away then
if f.sch==2 then aE[#aE+1]={'kn_snob',j,26*P}elseif f.sch==3 then aE[#aE+1]={'kn_night',j}end
if i>=8 and i<=16 then aE[#aE+1]={'kn_gift',j,20*P};aE[#aE+1]={'kn_fight',j};aE[#aE+1]={'kn_talk',j}end
end
end
local t=aE[1]and aE[a.rnd(#aE)]if t and t[1]~=x.lastKn and aK(t[1],{k=t[2],f=x.kids[t[2]].f,v=t[3]})then x.lastKn,x.kn=t[1],q.day+70+a.rnd(90);return end
end
if q.day<x.gap then return end
local aE={}if qR(p)then for C,n in ipairs(fO)do aE[#aE+1]={n,{p=1,f=p.f}}end end
for j,f in ipairs(x.kids)do
if f.away and e8(f)>=18 then aE[#aE+1]={(f.bond>=60 and c.cash<40*P)and'k_help'or'k_letter',{k=j,f=f.f}}end
end
if not(c.home and c.home.kin)then
for k=1,2 do
local g=jQ(k)if g and not g.sick then
local l=a.hash(q.seed,q.day,k)%4
aE[#aE+1]={g.age>=62 and l<2 and'kin_ill'or l%2==1 and'kin_parcel'or'kin_help',{kin=k,f=k==1,c=g.town}}end
end
end
if#aE>0 and a.rnd(3)==1 then
local t=aE[a.rnd(#aE)]if t[1]~=x.last then
local BC=t[1]=='kin_ill'and a.Household.bills(jQ(t[2].kin))if BC or aK(t[1],t[2])then x.last,x.gap=t[1],q.day+26+a.rnd(24)end
end
end
end
a.on('week',gm)a.on('year',function()local x=a.st.fam
if not x or W().dead then return end
for C,f in ipairs(x.kids)do
cL(f)local i=e8(f)if i>=6 and i<=18 and not f.away then
local function v(k,B)if a.rnd(100)<=k then gz(f,B)end end
if f.sch==2 then v(48,4);v(40,5)elseif f.sch==3 then v(45,4);v(45,2);f.bond=N(0,f.bond-4)elseif(f.edu or 1)>=2 then v(22,4)end
if f.tut then v(60,4)end
if f.bond>=70 then v(18,a.rnd(6))end
end
if f.sch and i>17 then f.sch=nil end
if f.tut and i>18 then f.tut=nil end
end
end)local ux=_.year
_.year=function()local q=a.st
for C,g in ipairs(q.hero.pp)do
if g.sick and g.kin then g.age=250 end
if g.mate and g.mate>=2 and g.work==0 then g.work=ut(q.towns[g.town],g.n+q.day)end
end
return ux()end
function fn.heirs()local x,F=ag(),{}for j,f in ipairs(x.kids)do if e8(f)>=1 then F[#F+1]=j end end
table.sort(F,function(i,e)return x.kids[i].b<x.kids[e].b end)local p=fE()if p and p.mate>=2 and p.age<82 then F[#F+1]='sp'end
if#F==0 then F[1]='far'end
return F
end
local function wl()local q=a.st
local l=a.hash(q.seed,q.hero.dead and q.hero.dead.day or q.day,71)local v={f=l%2==0,n=l//2%12+1,age=18+l//24%12,st={}}for B=1,6 do v.st[B]=2+a.hash(l,B,9)%5 end
return v
end
local function Fy(ai,dY)local n=ai:match('%S+$')or''
if a.ru then
local aH=n:gsub('а$','')if aH:match('ов$')or aH:match('ев$')or aH:match('ёв$')or aH:match('ин$')then n=dY and aH..'а'or aH end
local vx=n:match('^(.*)ский$')or n:match('^(.*)ская$')if vx then n=vx..(dY and'ская'or'ский')end
end
return n
end
function fn.continueAs(j)local q,ay,x=a.st,a.st.hero,ag()if not ay.dead then return false end
local p=fE()local f=type(j)=='number'and x.kids[j]or nil
local bx=j=='far'and wl()or nil
if not(f or bx or j=='sp'and p)then return false end
local j1,fb=a.Household.share(j)
local dj=0
if f then cL(f);dj=N(0,16-e8(f));q.day=q.day+dj*336 end
local av=f or bx or p
local be=f and e8(f)or av.age
local dY=av.f and true or false
local ab=ay.home
if ab and not w.isOpen(q.towns[ab.town],ab.plot)then ab=nil end
if ab and ab.kin then ab={town=ab.town,plot=ab.plot,rent=true,owe=0}end
local aL=ab and ab.town or ay.town
local c={town=aL,age0=be,day0=q.day,cash=ay.cash,bank=ay.bank,health=100,energy=100,food=80,mood=50,clean=70,stock=ay.stock,edu=1,learnt=0,skill=5,did={},tried={},pp={},seen=ay.seen or{},shifts=0,hurt={},
sex=dY and 2 or 1,n=av.n,s=ay.s or ay.fam or 1,fam=ay.fam,traits={},home=ab,born=aL,things=ay.things,fame=ay.fame}c.seen[aL]=true
if ay.name then fJ.f,fJ.n=dY,av.n;c.name=c1(fJ)..' '..Fy(ay.name,dY)end
local ol={}if f then
c.look,c.stats=n1(f),f.st
c.edu=V((f.edu or 1)-1,0,3)c.skill=V((f.lv or 5)+N(0,be-18)*2,5,60)if p and p.mate>=2 and p.age+dj<80 then
p.age,p.kin,p.rel,p.last=p.age+dj,p.f and 1 or 2,80,q.day
p.mate,p.love,p.seen,p.eve,p.gift,p.asked=nil,nil,nil,nil,nil,nil
c.pp[1]=p
end
for B,D in ipairs(x.kids)do
if B~=j then
local g={f=D.f,n=D.n,s=c.s,age=e8(D),town=aL,rel=V(40+D.bond//3,40,80),met=q.day,lent=0,home=ab and ab.plot or 0,work=0,look=n1(D)}g.sibling=true
g.contest=ay.testament and(ay.testament[B]or 0)<(ay.testament[j]or 0)or nil
c.pp[#c.pp+1]=g
if g.age>=16 then ol[#ol+1]=g end
end
end
elseif bx then
c.look,c.stats=a.Face.random(c.sex,bx.n*131+bx.age),bx.st
c.skill=10+(be-18)*2
else
c.look,c.stats,c.s=ta(p),td(p),p.s or c.s
c.name=nil
c.skill=V(10+(be-18),10,50)
for C,g in ipairs(ay.pp)do if g~=p and not g.kin then g.rel=N(10,g.rel*8//10);c.pp[#c.pp+1]=g end end
end
a.Legacy.bequeath(ay,c,dj)a.Archive.inherit(ay,c)q.mil=nil
for C,g in ipairs(c.pp)do g.course,g.grad,g.lessons,g.discuss=nil,nil,nil,nil end
c.accounts,c.booksFrom={},q.day
q.hero=c
a.Bio.init(q)if c.health>E.top()then c.health=E.top()end
local wu=f and 20 or bx and 50 or 10
a.pay('hero',{aL,'gov'},c.cash//100*wu,'estate')a.pay('bank',{aL,'gov'},c.bank//100*wu,'estate')a.Household.split(c,aL,j1,fb)
if f and(f.cash or 0)>0 then a.pay('world','hero',f.cash,'estate')end
q.fam={kids=j=='sp'and x.kids or{},gap=q.day+30,gen=x.gen+(j=='sp'and 0 or 1)}q.scenes={}a.news({'0uK','0uK'},0,be)
if dj>0 then a.news({'0uL','0uL'},0,dj)end
if a.Story then a.Story.start('legacy',aL)end
if j=='sp'then aK('kn_widow',{})elseif bx then aK('kn_far',{})end
if a.Map then a.Map.center,a.Map.sel,a.Map.trace,a.Map.pin=nil,nil,nil,nil end
a.fire('begin')a.Pulse.inherit(ay,c,f,bx,ol)a.save()s.home('hero')return true
end
local l7={{'0uM','0uM'},{'0uN','0uN'},{'0uO','0uO'}}local Aj={{'0uP','0uP'},{'0uQ','0uQ'},{'016','016'},{'017','017'}}
local rh={{'0uR','0uR'},{'015','015'},{'016','016'},{'017','017'}}local function p0(f)if f.sch and e8(f)<=17 and not f.away then return f.sch==2 and d(-3612)or d(-3613)end
return G((f.away or e8(f)>=18)and rh[f.edu or 1]or Aj[f.edu or 1])end
local function mc(u,h,m,r,y)u:rect(h,m,r,12)y=(r-4)*V(y,0,100)//100
if y>0 then s.fill(h+2,m+2,y,8)end
end
local function dj(k)return a.F(d(-3614),k)end
local function q1(o)return a.money(o)..d(-818)end
local function DF(e,c,x,p)local q=a.st
local bn=p.town==c.town
local bx=not bn and _.name(p)..d(-3615)..w.name(q.towns[p.town])..'.'e[#e+1]={'b',d(-3616),function()a.pay('hero',{c.town,'biz'},3*P,'family')
q.min=q.min+120
p.eve,p.seen,p.last=q.day,q.day,q.day
p.love=V(p.love+5,0,100)E.fx({mood=13})a.note(d(-3617))end,a.span(120)..' · '..a.money(3*P),bx or p.eve==q.day and d(-3618)or qJ(120)or dr(3*P)or nil}
local b=E.town()e[#e+1]={'b',bn and d(-3619)or d(-3620),function()a.pay('hero',{c.town,'biz'},8*P,'family')p.gift,p.seen=q.day,q.day
p.love=V(p.love+8,0,100)a.note(d(-3621))
end,a.money(8*P),(p.gift or-9)>q.day-7 and d(-3622)or not(w.has(b,'goods')or w.has(b,'food'))and d(-461)or dr(8*P)or nil}
if p.mate==1 then
e[#e+1]={'b',d(-3623),function()p.mate,p.love,p.home=2,V(p.love+6,0,100),c.home.plot
a.news({'0ue','0ue'},0,_.pairs(p))end,nil,not(bn and iv())and d(-3625)or p.love<60 and d(-3626)or nil}
else
if not bn and iv()then
e[#e+1]={'b',d(-3627),function()a.pay('hero',{c.town,'biz'},15*P,'family')p.town,p.home,p.work=c.town,c.home.plot,ut(b,p.n+q.day)p.love,p.seen=p.love-5,q.day
a.news({'0ui','0ui'},0,w.pair(b))
end,a.money(15*P),p.love<50 and d(-3629)or dr(15*P)or nil}end
if p.f~=(c.sex==2)then
e[#e+1]={'b',x.due and d(-3630)or x.want and d(-3631)or d(-3632),function()
if x.due then a.note(d(-3633)..N(1,(x.due-q.day)//7))else x.want=not x.want or nil end
end}end
end
e[#e+1]={'b',d(-3634),function()s.ask(d(-3635),d(-3636),d(-3634),function()hV({'0ur','0ur'})end)end}
end
ar.family=function()local q,c,x=a.st,W(),ag()local p=fE()local e=ar.tree()table.insert(e,2,{'g',{d(-3638),s.link('legacy')},{d(-3639),s.link('testament')}})e[1]={'h',d(-972)..(x.gen>1 and' · '..d(-3640)..x.gen or'')}
if p then
e[#e+1]={'bar',_.name(p)..d(-3641),p.love}DF(e,c,x,p)else
e[#e+1]={'t',d(-3642)}
e[#e+1]={'b',d(-985),s.link('people')}end
for j=6,#x.kids do
local f=x.kids[j]e[#e+1]={'b',iz(f)..', '..e8(f),function()s.go('kid',j)end,f.away and d(-3643)or d(-3644)}end
local gL,e5,aA,mC=pm(c,x,p)
if gL+e5+aA+mC>0 then
e[#e+1]={'s',a.F(d(-3645),a.money(e5),(gL+1)//2)}if aA+mC>0 then
local a1={}if aA>0 then a1[1]=a.F('{1} — {2}',c1(p),a.money(to(a.st.towns[p.town],aA)))end
for C,f in ipairs(x.kids)do if f.work then a1[#a1+1]=a.F('{1} — {2}',G(xj(f)),a.money(to(a.st.towns[f.wt],s0(c,f))))end end
e[#e+1]={'s',d(-3646)
..table.concat(a1,', ')..'.'}end
if x.kids[1]then e[#e+1]={'s',d(-3647)}end
end
local b=E.town()if w.has(b,'heal2')and#x.kids<5 and iv()and(c.home.own or p and p.mate>=2)then
e[#e+1]={'b',d(-3648),function()x.adopt=q.day
local dY=a.rnd(2)==1
aK('adopt',{nm=sF(dY,a.rnd(12)),f=dY,m=3+a.rnd(6)})end,a.money(25*P),x.adopt and q.day-x.adopt<30 and d(-3649)or nil}
end
return e
end
s.dealsMore[#s.dealsMore+1]={{'0FC','0FC'},'family'}ar.kid=function(j)local q,c,x=a.st,W(),ag()local f=x.kids[j]if not f then return{{'h',d(-972)}}end
cL(f)local i=e8(f)local e={{'h',iz(f)..', '..i},{'s',(f.f and d(-3650)or d(-3651))..string.format('%02d.%02d.%d',f.b%28+1,f.b%336//28+1,q.y0+f.b//336)},
{'img',134,function(u,h,m)s.round(h,m,116,128)a.Face.draw(u,h+4,m+6,1.08,n1(f),i,f.bond>=60 and 1 or f.bond<25 and 2 or nil)s.text(h+128,m+4,d(-3346)..f.bond..'/100',18)mc(u,h+128,m+28,320,f.bond)local n=i<7 and d(-3652)or d(-3653)..p0(f)..'.'
if f.lv then n=n..' '..d(-3654)..f.lv..'/100.'end
local cS=s.wrap(n,17,318)for k=1,L(#cS,4)do s.text(h+128,m+48+(k-1)*21,cS[k],17)end
end},{'s',d(-3655)..G(uI[f.ch])},{'img',84,function(u,h,m)
for B=1,6 do
local dc,di=h+(B-1)%2*232,m+(B-1)//2*26
s.text(dc,di,G(E.STATS[B][1]),16)u:rect(dc+138,di+5,62,10)s.fill(dc+140,di+7,58*f.st[B]//7,6)s.bold(dc+206,di,tostring(f.st[B]),16)end
end}}if not f.away and i<18 then
e[#e+1]={'b',d(-3656),function()s.go('parenting',j)end,a.Household.style(f)}
end
if f.away then
e[#e+1]={'b',d(-531),function()a.pay('hero',{c.town,'gov'},3,'family')q.min=q.min+30
f.mail,f.bond=q.day,V(f.bond+4,0,100)a.note(d(-3657))end,a.span(30)..' · '..a.money(3),(f.mail or-9)>q.day-7 and d(-3658)
or not w.has(E.town(),'mail')and d(-461)or qJ(30)or dr(3)or nil}if i>=18 then
local K=V(c.cash//10,10*P,50000*P)e[#e+1]={'b',d(-3659),function()
a.pay('hero','world',K,'family')f.cash,f.sent,f.bond=(f.cash or 0)+K,q.day,L(100,f.bond+7)a.note(iz(f)..': '..d(-3660)..a.money(K)..d(-3661))
end,a.money(K),(f.sent or-99)>q.day-60 and iz(f)..': '..d(-3662)or dr(K)or nil}e[#e+1]={'r',d(-3663),a.money(f.cash or 0)}end
elseif f.sch~=3 then
local function z2(aF,ds,a4)return function()q.min=q.min+aF;f.day=q.day;E.fx({energy=-ds});a4()end,not(iv()or not c.home)and d(-3664)or f.day==q.day and d(-3665)
or c.energy<ds+5 and d(-1447)or qJ(aF)or nil
end
local a4,aj=z2(60,4,function()f.bond=V(f.bond+4,0,100)E.fx({mood=10})local B=a.rnd(6)local cC=a.rnd(14)==1 and gz(f,B)a.note(d(-3657)..(cC and' '..G(E.STATS[B][1])..' +1.'or''))
end)e[#e+1]={'b',i<10 and d(-3666)or d(-3667),a4,a.span(60),aj}if i>=8 then
a4,aj=z2(120,10,function()f.lv=L(N(5,c.skill*7//10),(f.lv or 0)+1)f.bond=V(f.bond+2,0,100)a.note(d(-975)..': '..f.lv..'/100')
end)e[#e+1]={'b',d(-3668),a4,a.span(120),aj}end
end
if not f.away then e[#e+1]={'b',d(-3669),function()s.go('upbring',j)end}end
e[#e+1]={'s',d(-3670)}
return e
end
ar.upbring=function(j)local c,x=W(),ag()local f=x.kids[j]if not f then return{{'h',d(-972)}}end
local i=e8(f)local C,e5=pm(c,x,fE())local ai=iz(f)local function oj(n)return function()local b=c.home and a.st.towns[c.home.town]or E.town()
local al=n==2 and iO.priv or n==3 and iO.board or 0
local aj=(i<7 and d(-3671))or(i>17 and d(-3672))or(n<3 and not w.has(b,'study1')and d(-3673))
if aj then a.note(ai..': '..aj);return end
if al>0 and c.cash<al*4 then a.note(dr(al*4));return end
f.sch,f.edu=n>1 and n or nil,N(f.edu or 1,2)a.note(ai..': '..(n==3 and d(-3674)
or n==2 and d(-3675)or d(-3676)))end
end
local e={{'h',d(-3677)..ai},{'s',d(-3678)..q1(e5)},
{'gap',6},{'t',d(-3679)},{'b',d(-3680),oj(1),d(-3681)},{'b',d(-3682),oj(2),q1(iO.priv)},{'b',d(-3683),oj(3),q1(iO.board)},{'s',a.F(d(-3684),i<7 and d(-3685)or p0(f))..' '..d(-3686)},
{'gap',6},{'t',d(-3687)},{'b',f.tut and d(-3688)or d(-3689),function()if not f.tut and(i<6 or i>18)then a.note(ai..': '..d(-3690));return end
if not f.tut and c.cash<iO.tut*2 then a.note(dr(iO.tut*2));return end
f.tut=not f.tut or nil
a.note(ai..': '..(f.tut and d(-3691)or d(-3692)))
end,q1(iO.tut)}}return e
end
local function c3(u,h,m,r,c,i,e,a4)if a4 then s.round(h,m,r,c);s.hit(h,m,r,c,a4)else u:rect(h,m,r,c)end
s.bold(h+5,m+3,i,17)if e then s.text(h+5,m+24,e,15)end
end
ar.tree=function()local c,x=W(),ag()local p=fE()local cC={}
for k=1,2 do cC[#cC+1]=jQ(k)end
local fq=x.kids
local k=L(5,#fq)local e={{'h',d(-3693)..(x.gen>1 and' · '..d(-3640)..x.gen or'')},{'img',(cC[1]and 80 or 0)+56+(k>0 and 100 or 0),function(u,C,m)local da=118
if cC[1]then
local r=464//#cC
s.text(14,m,d(-3694),16);m=m+22
for j,g in ipairs(cC)do
local h=8+(j-1)*r
c3(u,h,m,r-18,46,_.name(g),dj(g.age))if j<#cC then u:line(h+r-18,m+23,h+r,m+23)end
end
da=8+(#cC-1)*r+(r-18)//2
u:line(da,m+46,da,m+58);m=m+58
end
u:line(da,m,118,m);u:line(118,m,118,m+4);m=m+4
c3(u,8,m,220,48,E.name(c),dj(E.age())..d(-3695))if p then
c3(u,252,m,220,48,_.name(p),dj(p.age)..' · '..(p.mate<3 and G(l7[p.mate])or p.f and d(-3696)or d(-3697)),function()s.go('person',p)end)
u:line(228,m+21,252,m+21);u:line(228,m+27,252,m+27)else s.text(256,m+14,d(-3698),17)end
m=m+48
if k==0 then return end
local r=464//k
local aZ=p and 240 or 118
u:line(aZ,m,aZ,m+12);u:line(8+r//2-4,m+12,8+(k-1)*r+r//2-4,m+12)m=m+12
for j=1,k do
local f,h=fq[j],8+(j-1)*r
local a9=h+r//2-4
u:line(a9,m,a9,m+8)c3(u,h,m+8,r-8,k<=3 and 66 or 48,iz(f),dj(e8(f)),function()s.go('kid',j)end)if k<=3 then s.text(h+5,m+52,e8(f)<7 and d(-3644)or p0(f),14)end
end
end}}a.Pulse.tree(e,c)
if#fq>5 then e[#e+1]={'s',d(-3699)..(#fq-5)..d(-3700)}end
if k==0 then
e[#e+1]={'t',p and d(-3701)
or d(-3702)}end
return e
end
s.bare.heir=true
ar.heir=function()local q,c,x=a.st,W(),ag()local e={{'h',d(-3703)},
{'t',d(-3704)},{'gap',6}}
if not c.dead then return e end
local p=fE()for C,j in ipairs(fn.heirs())do
local f=type(j)=='number'and x.kids[j]or nil
local bx=j=='far'and wl()or nil
local lI=f and cL(f).st or bx and bx.st or td(p)local be=f and e8(f)or bx and bx.age or p.age
local ai
if f then ai=iz(f)elseif bx then fJ.f,fJ.n=bx.f,bx.n;ai=c1(fJ)else ai=_.name(p)end
local D={1,2,3,4,5,6}table.sort(D,function(h,H)if lI[h]==lI[H]then return h<H end return lI[h]>lI[H]end)if c.testament then
local br,fb=a.Household.share(j)
e[#e+1]={'r',d(-3705),br..'/'..fb}end
local function t1(B)return G(E.STATS[B][1])end
e[#e+1]={'img',116,function(u,h,m)s.round(h,m,448,108)s.hit(h,m,448,108,function()fn.continueAs(j)end)s.bold(h+12,m+7,ai..', '..be,21)
s.text(h+290,m+10,f and(f.f and d(-3706)or d(-3707))or bx and d(-3708)or p.f and d(-3696)or d(-3697),17)s.text(h+12,m+35,f and(be<7 and d(-3644)or p0(f))or bx and d(-3709)or d(-3710),17)
s.text(h+12,m+58,t1(D[1])..' '..lI[D[1]]..' · '..t1(D[2])..' '..lI[D[2]]..' · '..d(-3711)..a.lower(t1(D[6]))..' '..lI[D[6]],16)s.text(h+12,m+81,f and G(uI[f.ch])..((f.cash or 0)>0 and d(-3712)..a.money(f.cash)or'')or bx and d(-3713)or d(-3714),16)
s.chevron(h+432,m+46)end}end
return e
end
local nC=ar.dead
ar.dead=function()local e=nC()if a.st and a.st.hero and a.st.hero.dead then
table.insert(e,#e,{'b',d(-3703),s.link('heir')})end
return e
end
end
do
local a=Sim
local sv={['\\']='\\\\',['"']='\\"',['\n']='\\n'}local function Da(i,e)return tostring(i)<tostring(e)end
local function cq(y,F,iY)if#F>=192 then
iY[#iY+1]=table.concat(F)for j=#F,1,-1 do F[j]=nil end
end
local lM=type(y)
if lM=='number'then F[#F+1]=string.format('%d',y)elseif lM=='boolean'then F[#F+1]=y and'T'or'F'elseif lM=='string'then F[#F+1]='"'..y:gsub('[\\"\n]',sv)..'"'elseif lM=='table'then
F[#F+1]='{'local k=0
while y[k+1]~=nil do k=k+1 end
for j=1,k do cq(y[j],F,iY);F[#F+1]=','end
local eX
for f in pairs(y)do if not(math.type(f)=='integer'and f>=1 and f<=k)then eX=eX or{};eX[#eX+1]=f end end
if eX then
table.sort(eX,Da)for C,f in ipairs(eX)do
if type(f)=='string'then assert(f:match('^[%a_][%w_:]*$'),'invalid save key: '..f)
else assert(math.type(f)=='integer','invalid save index')end
F[#F+1]=type(f)=='number'and'['..f..']='or f..'='cq(y[f],F,iY);F[#F+1]=','end
end
F[#F+1]='}'else error('cannot be saved: '..lM)end
end
function a.dump(y)local F,iY={},{}
cq(y,F,iY)local d7=table.concat(F)if#iY==0 then return d7 end
iY[#iY+1]=d7
return table.concat(iY)end
local function dt(n,j)local o=n:sub(j,j)if o=='{'then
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
y,j=dt(n,j)if I then b[I]=y else k=k+1;b[k]=y end
if n:byte(j)~=44 then error('missing comma')end
j=j+1
end
elseif o=='"'then
local B=j+1
while true do
local p=n:find('["\\]',B)if n:sub(p,p)=='"'then
local eS=n:sub(j+1,p-1)if eS:find('\\',1,true)then eS=eS:gsub('\\(.)',function(t)return t=='n'and'\n'or t end)end
return eS,p+1
end
B=p+2
end
elseif o=='T'then return true,j+1
elseif o=='F'then return false,j+1
else
local i,e=n:find('^-?%d+',j)return assert(math.tointeger(n:sub(i,e))),e+1
end
end
function a.parse(n)local b,j=dt(n,1)assert(j==#n+1,'trailing save data')return b
end
local kb,lZ,nj='sim.txt','simb.txt','simhead.txt'local ok,jF,hm
local function lE(ai)local ad,n=pcall(ctx.storage.read,ctx.storage,ai)if ad and type(n)=='string'then return n end
end
function a.writeFile(ai,ks)if not ks then return false end
local ad,gE,eA=pcall(ctx.storage.write,ctx.storage,ai,ks)return ad and gE~=false and not(gE==nil and eA)and lE(ai)==ks
end
local function v4(n,k)local y,j=k,1
while j+15<=#n do
local i,e,o,v=string.unpack('<i4i4i4i4',n,j)y=((((y*33+i)*33+e)*33+o)*33+v)&0xffffffff
j=j+16
end
for B=j,#n do y=(y*33+n:byte(B))&0xffffffff end
return(y~(y>>16))&0x7fffffff
end
local function n9(n)if type(n)~='string'or n:sub(1,3)~='S1{'then return end
if n:sub(-1)=='}'then return 0 end
local k=tonumber(n:match('\n#(%d+)$'))if k and math.type(k)=='integer'and k<2147483647 then return k end
end
local function r7()local i,e=lE(kb),lE(lZ)local h,m=n9(i)or-1,n9(e)or-1
ok=math.max(ok or 0,h,m)if m>h then return e,lZ,i,kb end
return i,kb,e,lZ
end
local function se(n)local k=n9(n)if not k then return end
local Cr,K=n:match('()\n!(%d+)\n#%d+$')
local eS=n:sub(3,(Cr or n:find('\n#%d+$')or#n+1)-1)if K and v4(eS,k)~=tonumber(K)then return end
local q=a.parse(eS)local c=type(q)=='table'and q.hero
if type(c)~='table'or q.v~=3 or type(q.towns)~='table'or not q.towns[c.town]or type(q.roads)~='table'or type(q.day)~='number'or type(q.y0)~='number'
or type(c.pp)~='table'or type(c.cash)~='number'or type(q.land)~='string'then return end
if not a.W.sizeOf(q.sz or 3)or type(q.seed)~='number'or type(q.rng)~='number'or type(q.min)~='number'or type(q.world)~='number'or type(c.did)~='table'or type(c.age0)~='number'or type(c.day0)~='number'
or type(c.health)~='number'or type(c.bank)~='number'then return end
for z,b in ipairs(q.towns)do
if b.id~=z or type(b.cells)~='table'or type(b.plots)~='table'then return end
end
for C,bv in ipairs(q.roads)do
if not q.towns[bv[1]]or not q.towns[bv[2]]then return end
end
for C,pz in ipairs(q.diary or{})do if type(pz)~='table'then return end end
a.fire('decode',q)return q,eS
end
function a.saved()if not(ctx and ctx.storage)then return end
if jF then return lE(jF)end
local i=r7()if n9(i)then return i end
end
local function uh()
local c=a.st.hero
hm={name=c.name,n=c.n,s=c.s,sex=c.sex,age=a.Hero.age(),year=a.year()}local ks=a.dump(hm)if lE(nj)~=ks and not a.writeFile(nj,ks)then
pcall(ctx.storage.remove,ctx.storage,nj)if a.Log then a.Log.err('save','header write failed')end
end
end
function a.saveTitle()if not(ctx and ctx.storage)then return end
if hm==nil then
local n=lE(nj)local ad,c=pcall(a.parse,n or'')if ad and type(c)=='table'and type(c.age)=='number'and type(c.year)=='number'then hm=c
elseif n and n:sub(1,1)~='{'then hm=n
else hm=a.saved()and''or false end
end
if not hm then return end
if type(hm)=='table'then
local ad,ai=pcall(a.Hero.name,hm)return ad and type(ai)=='string'and ai..', '..hm.age..' · '..hm.year or''end
local dm,ds=hm:match('^([^\n]*)\n?(.*)$')
return not a.ru and ds~=''and ds or dm
end
function a.prepareSave()if jF or not(ctx and ctx.storage)then return end
local i,x,e,u=r7()if n9(i)then
local ad,q=pcall(se,i)if not ad and tostring(q):find('memory',1,true)then error(q,0)end
jF=ad and q and x or u
elseif e then jF=u end
end
local function v8(eS)a.prepareSave()local pr=jF==lZ and kb or lZ
local k=ok+1
local ks='S1'..eS..'\n!'..v4(eS,k)..'\n#'..k
if not a.writeFile(pr,ks)then return false end
ok,jF=k,pr
return true
end
local function EV()a.fire('beforeSave')a.st.build=a.ver
local eS=a.dump(a.st)a.collect()return v8(eS)end
local function wz(eA)a.saveError=true
a.note(a.L('Не удалось сохранить игру. Проверьте свободное место и повторите.','Save failed. Check free space and try again.'))
if a.Log then a.Log.err('save',eA or'write failed')end
return false
end
function a.save()if not(a.st and a.st.hero)or a.st.hero.dead or not(ctx and ctx.storage)then return false end
local ad,gE=pcall(EV)if not ad or not gE then return wz(gE)end
a.saveError=nil
uh()a.fire('saved')if a.Log then a.Log.keep()end
return true
end
function a.readFile(ai)if not(ctx and ctx.storage)then return end
local aq,o5,y7
for C,x in ipairs({ai,ai..'b'})do
local n=lE(x)if n then
local f=tonumber(n:match('\n#(%d+)$'))or 0
local d_,b=pcall(a.parse,(n:gsub('\n#%d+$','')))if d_ and type(b)=='table'and(not o5 or f>o5)then aq,o5,y7=b,f,x end
end
end
return aq,o5,y7
end
function a.keepFile(ai,eS)if not(ctx and ctx.storage)then return false end
local C,k,x=a.readFile(ai)
local ad=a.writeFile(x==ai..'b'and ai or ai..'b',eS..'\n#'..((k or 0)+1))if not ad and a.Log then a.Log.err('save',ai..' write failed')end
return ad
end
local function xb(q)a.fire('load',q)if q.build~=a.ver then q.news={}end
a.W.size(q.sz)a.st,a.W.own,a.W.graph,a.Town.cache=q,nil,nil,{}
a.W.riv,a.W.nets=nil,nil
if a.Map then a.Map.forget();a.Map.center,a.Map.sel,a.Map.trace,a.Map.pin=nil,nil,nil,nil end
if a.TownArt then a.TownArt.forget()end
a.W.reach(-1)a.saveError,a.recovered=nil,nil
return true
end
function a.restore(n)if not(ctx and ctx.storage)then return false end
local ad,q,eS=pcall(se,n)if not ad or not q then return false end
if not v8(eS)then return wz()end
xb(q)uh()return true
end
function a.load()if not(ctx and ctx.storage)then return false end
local i,x,e,u=r7()for j=1,2 do
if i then
local ad,q=pcall(se,i)
if ad and q then
jF=x
xb(q)uh()if j==2 then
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
for C,ai in ipairs({kb,lZ,nj})do pcall(ctx.storage.remove,ctx.storage,ai)end
end
ok,jF,hm=nil,nil,false
a.fire('forgot')end
end
do
local a=Sim
local d,af,J,w,E,T,s,am=a.L,a.K,a.W,a.Town,a.Hero,a.A,a.U,a.Scene
local ar=s.screens
local L,N,V=math.min,math.max,a.clamp
local eI={}a.Things=eI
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
'7 1 100 0 9999 280 2 2 200 kgh7','7 1 100 0 9999 160 8 8 0 ngh8','7 1 100 0 9999 480 11 10 300 kgh9',}local jw=a.data(683,79,79,nil)local A_=a.data(762,11,11,nil)local gn=a.data(773,18,18,nil)local l3=a.data(791,20,20,nil)local uN={{'077','077'},{'0Br','0Br'},{'0EM','0EM'},{'0zZ','0zZ'},{'0za','0za'},{'0zb','0zb'},{'0zc','0zc'},{'0zd','0zd'}}local vm={'0ze','0ze'}
local Ay={[0]=0,8,18,40,65}local ei=#hg
local mm=1
local function cR()local q=a.st
local u=q.gear
if not u then u={w={},off={},loc={},b={},used={},cars={},cs={},bag=0,mech=0,mon=0};q.gear=u end
return u
end
local function iU()local c=a.st.hero;local e=c.things;if not e then e={};c.things=e end;return e end
local function aD(j)return a.T(l3:get(j))end
local function hq(z)local v,o,n,m,H,g,fi,O,k,x=hg[z]:match('(%d+) (%d+) (%d+) (%d+) (%d+) (%d+) (%d+) (%d+) (%d+) (%S+)')return tonumber(v),tonumber(o),tonumber(n),tonumber(m),tonumber(H),tonumber(g),tonumber(fi),tonumber(O),tonumber(k),x
end
local function kv(z,x)return hg[z]:find(x,-9)~=nil end
local function j3(z)return hg[z]and hg[z]:match('o(%w)')end
local function ai(z)return a.T(jw:get(z)[1])end
local function iZ(k)return k%10==0 and tostring(k//10)or k//10 ..'.'..k%10 end
local function aP(z)local k=a.st.hero.things;k=k and k[z];return type(k)=='number'and k or 0 end
local function hc(z)local e,u,n=iU(),cR(),j3(z)if not n or aP(z)<=0 or u.off[z]then return false end
for f in pairs(e)do if f<z and aP(f)>0 and not u.off[f]and j3(f)==n then return false end end
return true
end
local function fS()local fi,O=0,0
for z in pairs(iU())do
local k=aP(z)if hg[z]and k>0 then
local C,C,C,C,C,C,r,y=hq(z)if hc(z)then k=k-1 end
fi,O=fi+r*k,O+y*k
end
end
return fi,O
end
local function mi()local u,c=cR(),a.st.hero;local y=u.cars[u.car or 0];if y and y.t==c.town then return y end end
local function eD()local c,u=a.st.hero,cR()local fi=80+20*(c.stats and c.stats[1]or 4)-(c.body and a.BodyParts.works(c,'legs')>=1 and 40 or 0)local O=40+Ay[u.bag]*10
local y=mi()if y then local o=gn:get(y.m);fi,O=fi+o.kg*10,O+o.l*10 end
return fi,O
end
local function fD(z)
local n=j3(z)if n and aP(z)==0 then
local c2=true
for f in pairs(iU())do if hc(f)and j3(f)==n then c2=false end end
if c2 then return end
end
local C,C,C,C,C,C,r,y=hq(z)local fi,O=fS()local ef,kH=eD()if fi+r>ef then return d(-3945)end
if O+y>kH then return d(-3946)end
end
local function bQ(z,dG)local e,u=iU(),cR()local k=aP(z)e[z]=k+1
if k==0 then
local C,C,C,C,C,C,C,C,fR=hq(z)if fR>0 then u.w[z]=dG or fR end
if z==4 then a.st.hero.dress=100 end
end
end
local function dT(z)local e,u=iU(),cR()local k=aP(z)if k<=0 then return false end
local C,C,C,C,C,C,C,C,fR=hq(z)e[z]=k>1 and k-1 or nil
u.w[z]=k>1 and fR>0 and fR or nil
if k==1 then u.off[z]=nil end
return true
end
local function iv(b)local ab=a.st.hero.home;return ab~=nil and ab.town==b.id end
local function bc(bA,i)a.news(bA,0,i)end
local kZ
local function jP(b)local q=a.st
if kZ and kZ.t==b.id and kZ.day==q.day and kZ.seed==q.seed then return kZ end
local bD=w.pop(b)local C,m=J.xy(b.cells[1])local f0=w.count(b,'factory')+w.count(b,'plant')+w.count(b,'workshop')>0
kZ={t=b.id,day=q.day,seed=q.seed,cls=bD<150 and 1 or bD<1500 and 2 or 3,food=w.has(b,'food'),goods=w.has(b,'goods'),med=w.has(b,'medicine')or w.has(b,'heal1'),z=L(3,m*3//J.h+1),sea=w.count(b,'fishery')+w.count(b,'port')>0,made=f0,mart=w.count(b,'market')>0 or w.has(b,'ads'),pay=w.wage(b,100)}
return kZ
end
local function gc()return a.year()*12+a.month()end
local function xF(b,z,ag)return ag.made and kv(z,'M')and a.hash(b.id,z,7)%3==0 end
local function gI(b,z,ag,dg)local v,eK,bE,aZ,au,C,C,C,C,a7=hq(z)local m=a.year()if m<aZ or m>au then return 0 end
if v==1 then if not ag.food then return 0 end elseif v==5 then if not ag.med then return 0 end elseif not ag.goods then return 0 end
if z<18 then return ag.cls>=eK and 3+(b.id+z)%6 or 0 end
local bn=a7:match('h(%d)')if bn then return b.id%10==tonumber(bn)and 4 or 0 end
if xF(b,z,ag)then return 6+b.id%4 end
if ag.cls<eK or ag.cls==1 and v==4 then return 0 end
local fB=bE-(ag.cls==1 and 22 or ag.cls==2 and 6 or 0)if a7:find('S',1,true)then fB=fB+(ag.z==3 and 45 or ag.z==1 and-22 or 0)end
if a7:find('Z',1,true)and ag.z~=3 then fB=fB-40 end
if a7:find('E',1,true)then fB=fB+(ag.sea and 45 or-35)end
if a7:find('W',1,true)then local A=a.month();fB=fB+(A>=4 and A<=9 and 25 or-35)end
if(a.hash(b.id*97+z*13,5)%100+a.hash(b.id*89+z*7,dg)%100)//2>=fB then return 0 end
return 2+a.hash(b.id+z,dg+9)%4+(ag.cls>=3 and 2 or 0)end
local function bo(b,z)local ag,u=jP(b),cR()
local p=ag.q
if not p then
p={}local dg=gc()for f=1,ei do p[f]=gI(b,f,ag,dg)end
ag.q=p
end
return p[z]-(u.b[b.id*100+z]or 0)end
local function cN(b,z)local ag=jP(b)local C,C,C,C,C,g,C,C,C,a7=hq(z)local A=100
if z>=18 then
local bn=a7:match('h(%d)')if bn then A=b.id%10==tonumber(bn)and 80 or 145
else
local hr=xF(b,z,ag)A=hr and 65 or 85+a.hash(b.id*53+z,8)%31
if ag.cls==1 and not hr then A=A*112//100 end
if a7:find('S',1,true)then A=A*(ag.z==3 and 60 or ag.z==1 and 160 or 100)//100 end
end
end
return N(1,a.px(g*A//100*ag.pay//100)),g
end
local function qm(b,z)
local g=cN(b,z)local C,C,C,C,C,C,C,C,fR,a7=hq(z)if z<18 then return N(1,g*55//100)end
if a7:find('h%d')then return N(1,g*8//10)end
if z==68 then return g*3//4 end
local r=cR().w[z]return N(1,g*(fR>0 and r and V(r*100//fR,20,100)or 100)//200)
end
local function cn()local c=a.st.hero
if c.jail or c.army or c.dead then return d(-3947)end
if a.st.min>=720 then return a.F(d(-465),a.clock(720))end
end
local function cg(z)
if z==1 then return a.st.hero.stock>=2 end
local bF=hg[z]:match('b(%d)')if bF then return cR().bag==tonumber(bF)end
return aP(z)>0
end
local function ny(b,z,fP)local c,u=a.st.hero,cR()local aj=cn()if aj then return aj end
if bo(b,z)<=0 then return d(-3948)end
local g=cN(b,z)if c.cash<g then return d(-3949)end
local bF=hg[z]:match('b(%d)')if bF then
if tonumber(bF)<=u.bag then return d(-3950)end
elseif z==1 then
if c.stock>18 then return d(-471)end
elseif not fP then
if z==7 and aP(7)>0 then return d(-3951)end
aj=fD(z)if aj then return aj end
end
local cq=not fP and j3(z)and aP(z)==0
a.pay('hero',{b.id,'biz'},g,'goods')u.b[b.id*100+z]=(u.b[b.id*100+z]or 0)+1
if bF then u.bag=tonumber(bF)elseif z==1 then c.stock=c.stock+2
elseif fP then u.loc[b.id*100+z]=(u.loc[b.id*100+z]or 0)+1;return d(-3952)else
local c1=aP(z)==0
bQ(z)
local t=jw:get(z)if c1 and t.start then eI.fx(t.start,b)end
if cq and hc(z)then return a.T(t[1])..d(-3953)end
end
end
local function E_(b,z)local c,u=a.st.hero,cR()
local aj=cn()if aj then return aj end
if not cg(z)or hg[z]:find('b%d')then return d(-3954)end
local aA=qm(b,z)if b.biz<aA then return d(-3955)end
if z==1 then c.stock=c.stock-2 else dT(z)end
a.pay({b.id,'biz'},'hero',aA,'goods')u.b[b.id*100+z]=(u.b[b.id*100+z]or 0)-1
end
local function fc(b)local u,F,ag=cR(),{},jP(b)if w.count(b,'market')==0 then return F end
local dg,m=gc(),a.year()for f=1,ag.cls+1 do
local z=18+a.hash(b.id*41+f*17,dg+3)%(ei-17)
for C=18,ei do
local C,C,C,aZ,au,g,C,C,fR,a7=hq(z)if a7:sub(1,1)=='k'and fR>=30 and not a7:find('h%d')and g>=200 and m>=aZ and m<=au+25 then break end
z=z>=ei and 18 or z+1
end
local i_=u.used[b.id*100+z]for C,D in ipairs(F)do i_=i_ or D==z end
if not i_ then F[#F+1]=z end
end
return F
end
local function zO(b,z)local C,C,C,C,C,g=hq(z);return N(1,g*(30+a.hash(z+b.id,gc())%20)//100)end
local function BM(b,z)local c,u=a.st.hero,cR()local aj=cn()if aj then return aj end
local g=zO(b,z)if c.cash<g then return d(-3949)end
if aP(z)>0 then return d(-3956)end
local ab=kv(z,'H')and iv(b)if not ab and fD(z)then return d(-3957)end
local Cn=a.hash(z*3+b.id,gc()+1)%100<22
a.pay('hero',{b.id,'folk'},g,'goods')u.used[b.id*100+z]=true
if Cn then return d(-3958)end
if ab then u.loc[b.id*100+z]=(u.loc[b.id*100+z]or 0)+1;return d(-3952)end
local C,C,C,C,C,C,C,C,fR=hq(z)bQ(z,N(4,fR//2))return d(-3959)end
function eI.fx(an,b)a.Self.apply(an,{why='ill',town=b,unit=1,to='biz',pay='goods'})end
local function hD(z)local c,b=a.st.hero,E.town()
if aP(z)<=0 then return end
local t=jw:get(z)local at=a.T(t[1])..'. 'if z==2 then
local xJ=T.by.medicine
local aj=xJ.test(c)if aj then return aj end
dT(z)return xJ.run(c)end
if not kv(z,'n')then return end
local an=t.fx or{}if an.food and c.food>=96 and not an.mood then return d(-3960)end
dT(z)if t.lottery then
local l=a.rnd(1000)local fZ=(l<=2 and 250 or l<=12 and 40 or l<=50 and 10 or l<=143 and 3 or 0)*40
if fZ==0 then E.fx({mood=-1});return at..aD(12+a.rnd(3))end
a.pay('world','hero',fZ,'lottery')E.fx({mood=fZ>=400 and 12 or 5})return at..a.money(fZ)..d(-3961)
end
eI.fx(an,b)at=at..a.T(t[2])..'.'if t.risk and a.rnd(100)<=t.risk[1]then eI.fx(t.risk[2],b);at=at..' '..a.T(t.risk[3])end
local fq=t.kids and a.st.fam and a.st.fam.kids
if fq and fq[1]then
for C,f in ipairs(fq)do if f.bond then f.bond=V(f.bond+t.kids,0,100)end end
at=at..d(-3962)end
if t.guide then
local bx,i,e=J.reach(c.town)for z,v in pairs(bx)do
if z~=c.town and not c.seen[z]then
if not i or v<bx[i]then i,e=z,i elseif not e or v<bx[e]then e=z end
end
end
for f=1,2 do
local o=a.st.towns[f==1 and i or e or 0]
if o then
local C,gh=w.rooms(o,c.home)local n=a.F(d(-3963),w.name(o),a.money(E.pay(o,1)),gh and a.money(gh)or d(-3964))bc({'0zz','0zz'},n)
at=at..(f==1 and d(-3966)or'; ')..n
end
end
end
return at
end
local function Cl(z)local u,n=cR(),j3(z)if not n or aP(z)<=0 then return end
if hc(z)then
u.off[z]=true
local fi,O=fS()local ef,kH=eD()if fi>ef or O>kH then u.off[z]=nil;return d(-3967)end
else
u.off[z]=nil
for f in pairs(iU())do if f~=z and j3(f)==n then u.off[f]=true end end
if z==4 then a.st.hero.dress=100 end
end
end
function eI.pack(bF)cR().bag=N(cR().bag,bF)end
function eI.has(z)return aP(z)>0 end
eI.worn,eI.give,eI.take,eI.name=hc,bQ,dT,ai
function eI.bonus(M)local k=0
for z in pairs(iU())do
if z>=18 and aP(z)>0 then local y=jw:get(z)[M];k=k+(y==true and 1 or y or 0)end
end
return L(k,30)end
function eI.mech()return cR().mech end
a.on('week',function()local q=a.st
local c=q.hero
if not c or c.dead then return end
local u,e,b=cR(),iU(),E.town()local dg=gc()if u.mon~=dg then u.mon,u.b,u.used=dg,{},{}end
if u.cb~=q.day//14 then u.cb,u.cs=q.day//14,{}end
local ag,ab=jP(b),iv(b)local K={mood=0,stress=0,health=0,energy=0,cash=0,food=0}local gr,A=0,a.month()
local function fL(z,BP)local t=jw:get(z)local bm=not(t.hot and(A<6 or A>8))and not(t.cold and not a.winter())and not(t.hands and not(c.job and c.job.tier==1))and not(t.water and not(ag.sea or J.around(b,'w')>0))and not(kv(z,'H')and not ab)if bm then
for f,y in pairs(t.wk or K)do if t.wk then K[f]=K[f]+y end end
if t.craft and(q.day//7)%t.craft==0 then gr=gr+1 end
if t.bad and a.rnd(100)<=t.bad[1]then eI.fx(t.bad[2],b);bc(t.bad[3])end
end
if not BP then return end
local gY=t.lose
if gY and a.rnd(100)<=gY[1]and not(gY[3]and ag.cls<gY[3])and not c.jail then dT(z);bc(gY[2]);return end
local C,v,C,C,C,C,C,C,fR=hq(z)local r=(u.w[z]or(fR>0 and fR or 50))-1
u.w[z]=r
if r<=0 then
dT(z)bc(v==4 and{'0+0','0+0'}or z==65 and{'0+1','0+1'}or v==5 and{'0+2','0+2'}or{'0+3','0+3'},{t[1][1],t[1][2]})
end
end
local c4={}for z in pairs(e)do if z>=18 and aP(z)>0 and not kv(z,'n')then c4[#c4+1]=z end end
table.sort(c4)for C,z in ipairs(c4)do fL(z,true)end
if ab then
c4={}for I,k in pairs(u.loc)do if I//100==b.id and k>0 and I%100>=18 and kv(I%100,'H')and aP(I%100)==0 then c4[#c4+1]=I%100 end end
table.sort(c4)for C,z in ipairs(c4)do fL(z)end
end
eI.fx({mood=V(K.mood,-5,7),stress=V(K.stress,-7,5),health=K.health>0 and L(2,K.health)or nil,energy=V(K.energy,-8,8),food=V(K.food,0,14),cash=K.cash~=0 and K.cash or nil},b)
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
local cy=c.ill
if cy and cy.days==0 and cy.sev==1 and a.winter()and(hc(17)or aP(29)>0 or aP(76)>0)and a.rnd(100)<=40 then
c.ill=nil
local k=q.news[1]if k and k[3]==E.illNews[1]then k[3],k[4]=vm[1],vm[2]end
end
end)local Fd=T.by.shift.run
T.by.shift.run=function(c,b,j,h)local F=Fd(c,b,j,h)local S=c.job
if S and S.tier==1 and hc(3)then c.energy=L(100,c.energy+4)end
if S and aP(5)>0 and c.shifts%12==0 and c.skill<af.tier[S.tier].top then c.skill=c.skill+1 end
if aP(6)>0 and c.shifts%3==0 then local u=cR();if u.mech<45 then u.mech=u.mech+1 end end
return F
end
local Bu=T.by.apply.run
T.by.apply.run=function(c,b,j,h)local F=Bu(c,b,j,h)
if c.tried[E.vacancyKey(b,h)]and a.rnd(100)<=eI.bonus('job')*3 then
c.tried[E.vacancyKey(b,h)]=nil
F=F..' '..d(-3972)end
return F
end
local function pF(y)return N(160,gn:get(y.m).cost*45//1000//((iv(E.town())and a.House and a.House.has('garage'))and 2 or 1))end
local function kY(y)return N(120,gn:get(y.m).cost*(100+55*y.c)//1000)end
function eI.worth()local k,o=0,0;for C,y in ipairs(cR().cars)do k,o=k+kY(y),o+1 end return k,o end
local function Fa()return cR().mech>=20 end
local function ff(z,ew,bJ)
if a.Games and a.Games[z]then return a.Games[z](ew,bJ)end
bJ(V(10+cR().mech+E.q(3)*8+E.q(4)*4+a.rnd(50),0,100))end
local function fl(bs)return bs<30 and 0 or bs<55 and 1 or bs<80 and 2 or 3 end
local function ly(k)local q=a.st;q.min=L(a.DAY,q.min+k)end
local gC
local function tr(b)local e,u=a.st.day//14,cR()if not(gC and gC.t==b.id and gC.b==e and gC.seed==a.st.seed)then
local ag,m,aE,bE=jP(b),a.year(),{},{}gC={t=b.id,b=e,seed=a.st.seed}for A=1,gn.n do
local o=gn:get(A)if m>=o.from and m<=o.to+22 and(o.k~='boat'or ag.sea or J.around(b,'w')>0)then aE[#aE+1]=A end
end
for f=1,ag.mart and#aE>0 and 3+ag.cls or 0 do
local A=aE[a.hash(b.id*71+f,e+91)%#aE+1]if not bE[A]then
bE[A]=true
local o=gn:get(A)local mI=m<=o.to and a.hash(b.id*73+f,e+92)%3==0 and(o.k~='car'or ag.cls>=2)local a0=mI and 10 or 2+a.hash(b.id*79+f,e+93)%8
local ci=mI and 10 or L(9,a0+a.hash(b.id*83+f,e+94)%3)gC[#gC+1]={m=A,new=mI,cond=a0,said=ci,who=a.hash(b.id+f*7,e+96)%8+1,price=N(160,o.cost*(mI and 1000 or 160+65*ci)//1000*(m>o.to and 80 or 100)//100*(89+a.hash(b.id*89+f,e+95)%27)//100)}
end
end
end
local F={}for C,D in ipairs(gC)do if u.cs[b.id*100+D.m]~=2 then F[#F+1]=D end end
return F
end
local function BL(b,D)local c,u=a.st.hero,cR()if c.cash<D.price then return a.F(d(-3973),a.money(D.price-c.cash))end
if#u.cars>=4 then return d(-3974)end
a.pay('hero',{b.id,D.new and'biz'or'folk'},D.price,'vehicle')u.cs[b.id*100+D.m]=2
u.cars[#u.cars+1]={m=D.m,c=D.cond,t=b.id,w=0}
u.car=#u.cars
bc({'0+7','0+7'},a.T(gn:get(D.m)[1])..', '..a.money(D.price))if D.said>D.cond then return a.F(d(-3976),D.said,D.cond)end
end
local function E2(j)local u,b=cR(),E.town()local y=u.cars[j]if not y or y.t~=b.id then return end
local bY=kY(y)local av=b.biz>=bY and'biz'or b.folk>=bY and'folk'if not av then return d(-3977)end
a.pay({b.id,av},'hero',bY,'vehicle')table.remove(u.cars,j)u.car=u.cars[1]and 1 or nil
return a.F(d(-658),a.money(bY))end
local function g7(y)local c,b=a.st.hero,E.town()local k=pF(y)if y.c>=9 then return d(-1524)end
if c.cash<k then return a.F(d(-3978),a.money(k))end
a.pay('hero',{b.id,'biz'},k,'repair')y.c=L(10,y.c+4)return d(-3979)end
local function EZ(y)
local q,c,u=a.st,a.st.hero,cR()if y.c>=9 then return d(-1524)end
if u.fix==q.day then return d(-3980)end
if c.energy<22 then return d(-3981)end
if q.min+120>a.DAY then return d(-466)end
u.fix=q.day
ly(120)c.energy=c.energy-12
ff(gn:get(y.m).k=='car'and a.rnd(3)>1 and'motor'or'wheel',{id='fix_home',lv=u.mech},function(bs)local k=fl(bs)
y.c=V(y.c+({-1,2,4,6})[k+1],1,10)u.mech=L(100,u.mech+k)a.note(k==0 and d(-3982)or a.F(d(-3983),k,y.c))
end)end
function eI.unable(o)if not o then local y=mi();o=y and gn:get(y.m)end
if not o then return end
local c0,c=a.BodyParts,a.st.hero
if o.k=='car'then return c0.able(c,'drive')end
if o.k=='cart'and o.kg<=10 then return c0.able(c,'cycle')end
return c0.able(c,'see')
end
function eI.ride(bv)local u,y=cR(),mi()if not y then return end
local o=gn:get(y.m)if eI.unable(o)then return end
if o.k=='boat'and bv then
for f=1,2 do local p=a.st.towns[bv[f]];if w.count(p,'fishery')+w.count(p,'port')==0 and J.around(p,'w')==0 then return end end
end
return{id='own',name=o[1],per=o.per,add=10,fare=o.fare,tire=o.tire,own=u.car}end
local vl={cond='c',fuel='fuel',town='t'}function eI.vehicle()local y=mi()if not y then return end
local o=gn:get(y.m)return setmetatable({},{__index=function(C,f)
if f=='cond'then return y.c elseif f=='town'then return y.t elseif f=='kind'then return o.k elseif f=='name'then return o[1]elseif f=='tank'then return o.k=='car'and 20 or nil elseif f=='fuel'then return o.k=='car'and(y.fuel or 20)or nil end
end,__newindex=function(C,f,h)if vl[f]then y[vl[f]]=h end end})
end
local function EJ(e,bv,au,aR,ac)local A=eI.ride(bv)if not A then return end
local aF,c9=J.leg(bv,A)if a.Road and gn:get(mi().m).k~='boat'then
table.insert(e,ac or#e+1,{'b',aR..a.T(A.name),function()a.Road.start('ride',au)end,a.span(aF)})
return
end
local i,h=T.by.go,{to=au,mode=A}table.insert(e,ac or#e+1,{'b',aR..a.T(A.name),function()local ad=T.run(i,nil,h)if a.st.hero.dead then a.forget();s.home('dead')elseif ad then
local o=E.town().cells[1]if a.Map then a.Map.pin,a.Map.center=o,o end
s.home('map')end
end,a.span(aF)..(c9>0 and' · '..a.money(c9)or''),T.can(i,nil,h)})end
function eI.fixCost()local y=mi();return y and pF(y)end
local sM=T.by.go.run
T.by.go.run=function(c,b,j,h)local Cp=c.energy
local F=sM(c,b,j,h)local A=h.mode
if A.id=='foot'and aP(28)>0 then c.energy=c.energy+(Cp-c.energy)*15//100 end
local y=A.own and cR().cars[A.own]if y then
y.t,y.w=c.town,y.w+1
local o=gn:get(y.m)local vZ=o.brk==0 and o.k=='cart'if a.rnd(100)<=(vZ and 12-y.c or o.brk*(13-y.c)//10)then am.push('th_break',{s=a.rnd(vZ and 2 or 4),p=pF(y)})end
end
return F
end
am.def('th_break',{t={'0+G','0+G'},x=function(i)return aD(8+i.s)..(i.tried and' '..d(-3985)or'')end,o={{function(i)return i.s<=2 and d(-3986)or d(-3987)end,
function(i)local u=cR()ff(i.s<=2 and'wheel'or'motor',{id='fix_way',lv=u.mech},function(bs)local k=fl(bs)local at
if k==0 and i.s>2 and dT(9)then k=1;at=d(-3988)end
local aF=({40,35,25,15})[k+1]ly(aF)E.fx({energy=-5})if k>0 then
u.mech=L(100,u.mech+k)at=(at or'')..a.F(d(-3989),k,aF)else
at=d(-3990)
am.push('th_break',{s=i.s,p=i.p,tried=true})end
local t=a.st.scenes and a.st.scenes[1]if t and t.id=='th_break'then t.out=at else a.note(at)end
end)return false
end,can=function(i)if i.tried then return d(-3985)end end},
{function(i)return a.F(d(-3991),a.money(i.p))end,function(i)a.pay('hero',{a.st.hero.town,'biz'},i.p,'repair')ly(50)return d(-3992)
end,can=function(i)if a.st.hero.cash<i.p then return a.F(d(-3993),a.money(i.p))end end},{{'0+Q','0+Q'},function()
ly(150)return d(-3995)
end}}})local function ci(at)if at then a.note(at)end end
local function jn(m,c)s.round(8,m,464,c,10)end
local function tS(m,n,k,hn)local h=464-s.width(n,k);if hn then s.bold(h,m,n,k)else s.text(h,m,n,k)end end
local function kQ(h,m,n,r)s.text(h,m,n,s.width(n,16)>r and 14 or 16)end
local function Fc(b,z,m,gQ)local t=jw:get(z)local aS,aH=cN(b,z)local C,C,C,C,C,C,fi,O,fR,a7=hq(z)local qq,b2=bo(b,z),cg(z)local by,bF=a7:sub(1,1)=='n',a7:find('b%d')jn(m,88)s.bold(16,m+5,a.T(t[1]),20)tS(m+7,iZ(fi)..d(-3996)..iZ(O)..d(-3997)..(z>=18 and(aS*5<=aH*4 and d(-3998)or aS*4>=aH*5 and d(-3999))or''),16)
if t[2]then kQ(16,m+30,a.T(t[2]),446)end
local r=b2 and fR>0 and cR().w[z]s.text(16,m+58,(qq>0 and qq..d(-4000)or'')..(r and d(-4001)..r or b2 and(hc(z)and d(-4002)or d(-4003))or''),16)if b2 and(by or z==2)then s.btn(138,m+44,100,40,d(-4004),function()ci(hD(z))end)
elseif qq>0 and not bF and not by and z>1 and not gQ and iv(b)then s.btn(138,m+44,100,40,d(-4005),function()ci(ny(b,z,true))end)end
if gQ then return end
if b2 and not bF then s.btn(241,m+44,114,40,d(-4006)..a.money(qm(b,z)),function()ci(E_(b,z))end)end
if qq>0 then s.btn(358,m+44,112,40,d(-4007)..a.money(aS),function()ci(ny(b,z))end,true)end
end
local function FY(b,z,m,gQ)local t=jw:get(z)jn(m,88)s.bold(16,m+5,a.T(t[1]),20)tS(m+7,d(-4008)..a.money((cN(b,z))),16)
kQ(16,m+30,a.T(t[2]),446)s.text(16,m+58,d(-4009),16)if not gQ then s.btn(344,m+44,126,40,d(-4007)..a.money(zO(b,z)),function()ci(BM(b,z))end,true)end
end
ar.shop=function()
local b=E.town()local ag,u=jP(b),cR()local Q,k={},{0,0,0,0,0,0,0,0}for z=1,ei do
if bo(b,z)>0 or cg(z)then
local v=hg[z]:byte(1)-48
k[v]=k[v]+1
if v==mm then Q[#Q+1]=z end
end
end
local g6=fc(b)k[8]=#g6
if mm==8 then Q=g6 end
local fi,O=fS()local ef,kH=eD()local gQ=cn()local e={{'h',ag.goods and d(-4010)or d(-4011)},{'s',d(-4012)..iZ(fi)..'/'..iZ(ef)..d(-4013)..iZ(O)..'/'..iZ(kH)..d(-4014)..a.money(b.biz)},
{'img',94,function(C,C,m)for f=1,8 do s.btn(8+(f-1)%4*117,m+(f-1)//4*45,113,41,a.T(uN[f])..' '..k[f],function()mm=f;s.page=1 end,nil,f==mm)end
end}}if gQ then e[#e+1]={'s',gQ}end
if#Q==0 then
e[#e+1]={'t',d(-4015)}
end
for C,z in ipairs(Q)do
e[#e+1]={'img',93,function(C,C,m)if mm==8 then FY(b,z,m,gQ)else Fc(b,z,m,gQ)end end}end
return e
end
ar.bag=function()local b=E.town()local u,t8,ag=cR(),iU(),jP(b)local fi,O=fS()local ef,kH=eD()
local e={{'h',aD(16+u.bag)},{'bar',d(-4016)..iZ(ef)..d(-4017),fi*100//ef,iZ(fi)},{'bar',d(-4018)..iZ(kH)..d(-4019),O*100//kH,iZ(O)},{'gap',6}}a.Archive.rows(e)local c4={}for z in pairs(t8)do if hg[z]and aP(z)>0 then c4[#c4+1]=z end end
table.sort(c4,function(h,m)local g,p=hc(h),hc(m);if g~=p then return g end;return h<m end)if#c4==0 then e[#e+1]={'t',d(-4020)}end
for C,z in ipairs(c4)do
e[#e+1]={'img',72,function(C,C,m)
local t,bm,p=jw:get(z),hc(z),aP(z)local r=u.w[z]local aC=(kv(z,'n')or z==2)and d(-4004)or j3(z)and(bm and d(-4021)or d(-4022))jn(m,66)s.bold(18,m+6,(bm and d(-4023)or'')..a.T(t[1])..(p>1 and' x'..p or''),20)
local n=(r and d(-4024)..r..(t[2]and' · 'or'')or'')..(t[2]and a.T(t[2])or'')for f,aI in ipairs(s.wrap(n,14,aC and 312 or 440))do if f<=2 then s.text(18,m+14+f*16,aI,14)end end
if aC then s.btn(338,m+9,128,48,aC,function()if j3(z)then ci(Cl(z))else ci(hD(z))end end)end
end}end
e[#e+1]={'gap',6}if ag.food or ag.goods then e[#e+1]={'b',ag.goods and d(-4010)or d(-4011),s.link('shop')}end
e[#e+1]={'b',d(-4025),s.link('th_store'),nil,not iv(b)and d(-462)or nil}
e[#e+1]={'b',d(-4026),s.link('garage')}return e
end
ar.th_store=function()local b=E.town()local u,t8=cR(),iU()local e={{'h',d(-4025)}}if not iv(b)then e[#e+1]={'t',d(-462)};return e end
local c4={}for I,k in pairs(u.loc)do if I//100==b.id and k>0 then c4[#c4+1]=I%100 end end
table.sort(c4)for C,z in ipairs(c4)do
local I=b.id*100+z
e[#e+1]={'b',d(-4027)..ai(z)..' x'..u.loc[I],function()if z==7 and aP(7)>0 then return ci(d(-3951))end
if fD(z)then return ci(d(-3957))end
u.loc[I]=u.loc[I]>1 and u.loc[I]-1 or nil
bQ(z)end}end
c4={}for z in pairs(t8)do if hg[z]and aP(z)>(hc(z)and 1 or 0)then c4[#c4+1]=z end end
table.sort(c4)
if#c4>0 then e[#e+1]={'gap',8}end
for C,z in ipairs(c4)do
e[#e+1]={'b',d(-4028)..ai(z),function()local r=u.w[z]if dT(z)then u.loc[b.id*100+z]=(u.loc[b.id*100+z]or 0)+1;if aP(z)==0 then u.w[z]=nil elseif r then u.w[z]=r end end
end}end
if#e==1 then e[#e+1]={'t',d(-4020)}end
return e
end
local function C5(pM,o,h,m)local r,j=o.w,o.i
for f=1,#r,2 do
local a9,l=h+r[f],r[f+1]local p=l*7//10
pM:polyline({a9-l,m,a9-p,m-p,a9,m-l,a9+p,m-p,a9+l,m,a9+p,m+p,a9,m+l,a9-p,m+p,a9-l,m})
s.fill(a9-1,m-1,3,3)end
for C,n in ipairs(A_:get(o.s))do
local g={}for f=1,#n,2 do g[f],g[f+1]=h+n[f],m+n[f+1]end
pM:polyline(g)end
for f=1,#j,4 do s.fill(h+j[f],m+j[f+1],j[f+2],j[f+3])end
end
ar.cars=function()local b,c=E.town(),a.st.hero
local u,Q=cR(),tr(b)
local e={{'h',d(-4029)},{'s',d(-4030)}}if#Q==0 then e[#e+1]={'t',d(-4031)}end
for C,D in ipairs(Q)do
e[#e+1]={'img',138,function(pM,C,m)local o=gn:get(D.m)local I=b.id*100+D.m
local jd=D.new or Fa()or u.cs[I]==1
jn(m,132)C5(pM,o,20,m+56)s.bold(108,m+8,a.T(o[1]),20)tS(m+8,a.money(D.price),20,true)s.text(108,m+34,D.new and d(-4032)or jd and d(-4033)..D.cond..'/10'or d(-4034)..D.said..'/10',17)
kQ(108,m+56,a.T(o[2])..(D.new and''or' · '..aD(D.who)),356)s.text(18,m+80,d(-4035)..o.kg..d(-4017),16)s.text(18,m+102,d(-4036).. 60//o.per..d(-4037),16)if not jd then
s.btn(236,m+80,112,46,d(-4038)..a.money(120),function()
if c.cash<120 then return ci(a.F(d(-3978),a.money(120)))end
a.pay('hero',{b.id,'biz'},120,'repair')u.cs[I]=1
ci(D.cond<D.said and a.F(d(-4039),D.cond)or d(-4040))
end)end
s.btn(352,m+80,112,46,d(-4041),function()s.ask(table.unpack({d(-4042)..a.T(o[1])..'?',a.F(d(-4043),a.money(D.price),jd and D.cond or D.said,jd and''or d(-4044),a.money(c.cash)),
d(-4041),function()local aj=BL(b,D);if u.cs[I]==2 then s.go('garage')end;return aj end}))end,true)end}end
return e
end
ar.garage=function()local b,c=E.town(),a.st.hero
local u,ag=cR(),jP(b)local e={{'h',d(-4026)}}if u.mech>0 then e[#e+1]={'r',d(-4045),u.mech}end
local bn
for j,y in ipairs(u.cars)do
local ac=y.t==b.id
bn=bn or ac
e[#e+1]={'img',ac and 168 or 70,function(C,C,m)local o=gn:get(y.m)jn(m,ac and 162 or 64)s.bold(16,m+7,a.T(o[1])..(j==u.car and d(-4046)or''),20)s.text(16,m+33,d(-4047)..y.c..'/10'..d(-4048)..o.kg..d(-4017)..(ac and''or' · '..w.name(a.st.towns[y.t])),17)
if not ac then return end
local h,bl=14,m+56
local function ca(aR,a4)s.btn(h,bl,148,46,aR,a4);h=h+152;if h>400 then h,bl=14,bl+52 end end
if y.c<9 then
if ag.made then ca(d(-4049)..a.money(pF(y)),function()ci(g7(y))end)end
if o.k~='boat'then ca(d(-4050),function()ci(EZ(y))end)
elseif aP(9)>0 then ca(d(-4051),function()dT(9);y.c=L(10,y.c+3)end)end
end
if j~=u.car then ca(d(-4052),function()u.car=j end)end
ca(d(-4006)..a.money(kY(y)),function()s.ask(table.unpack({d(-4053)..a.T(o[1])..'?',a.F(d(-4054),a.money(kY(y))),d(-823),function()return E2(j)end}))
end)end}end
if not bn then e[#e+1]={'t',d(-4055)}end
if bn then
for C,l in ipairs(J.roadsOf(b.id))do
local au=l[1]==b.id and l[2]or l[1]
EJ(e,l,au,w.name(a.st.towns[au])..': ')end
end
e[#e+1]={'b',d(-4029),s.link('cars'),nil,not ag.mart and d(-461)or nil}return e
end
s.dealsMore[#s.dealsMore+1]={{'0-O','0-O'},'bag'}
s.dealsMore[#s.dealsMore+1]={{'0+g','0+g'},'shop',function()local ag=jP(E.town());return ag.food or ag.goods end}s.spotMore[#s.spotMore+1]=function(e,b,j)local f=w.at(b,j)if not f or not w.isOpen(b,j)or b.id~=a.st.hero.town then return end
local e3=f.tags or''
local v=e3:find('goods',1,true)and 2 or e3:find('food',1,true)and 1 or(e3:find('medicine',1,true)or e3:find('heal1',1,true))and 5
if v then e[#e+1]={'b',a.T(uN[v])..d(-4057),function()mm=v;s.go('shop')end}end
if f.id=='market'or f.id=='paper'then e[#e+1]={'b',d(-4029),s.link('cars')}end
if f.id=='workshop'and cR().cars[1]then e[#e+1]={'b',d(-4026),s.link('garage')}end
end
s.personMore[#s.personMore+1]=function(e,g)local c=a.st.hero
if not g.rel or g.town~=c.town or c.things==nil then return end
local k=0
for z in pairs(c.things)do
if k<4 and hg[z]and aP(z)>(hc(z)and 1 or 0)and kv(z,'g')then
k=k+1
e[#e+1]={'b',d(-4058)..ai(z),function()local t=jw:get(z)local cT=g.tr or a.Talk and a.Talk.temper(g)or 1
local C,C,C,C,C,al=hq(z)local ep=t.like and t.like:find(tostring(cT),1,true)and 2 or(z+cT)%5==0 and 0 or 1
local v=ep==0 and-2 or(ep==2 and 10 or 5)+L(ep*3,al//80)dT(z)g.giftDay=a.st.day
g.rel=V(g.rel+v,0,100)if g.mate and g.love and v>0 then g.love=V(g.love+v//2,0,100)end
ci(a.F(d(-4059),a.T(t[1]),(v>0 and'+'or'')..v))
end,nil,a.st.day-(g.giftDay or-99)<7 and d(-2512)or nil}end
end
end
end

end}
