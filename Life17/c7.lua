return{function()
local e=L17
do
local a=e.V
local B,D,s,I,F=e.math.fl,e.math.min,e.math.max,e.math.round,e.math.clamp
local c=a.L
local q,Q,C,W,ad,aq=a.World,a.EduLaw,a.Scene,a.Politics,a.Know,a.Civic
local p=C.dice
local function y(t)return c(t[1],t[2])end
local function k()return a.elapsed or 0 end
local function aS(V)return q.title(q.Cities()[V])end
local d={s={r={},n=1}};a.Mogul=d
d.BANK,d.PAPER,d.CHARTER=80000,25000,12000
local function au(h)local b=h>=1e6 and 50000 or h>=1e5 and 5000 or h>=1e4 and 500 or h>=1000 and 50 or 5;return s(5,I(h/b)*b)end
d.sum=au
local function a8(h)local f=a.person;if f.cash<h then a.err=c(-1073)..a.dollars(h)..'.';return true end end
local function aG(h)a.person.cash=s(0,a.person.cash-h)end
local function aX(o)return a.person.stats[o]or 5 end
local function ba(o,aO)return p(100)<=F(aO+aX(o)*6,6,93)end
local function bQ(V)return aq.econState(q.Cities()[V]).id end
local function aW(S,b)a.log(S,b)end
local function cF(h)return h>1000 and I(1000+(h-1000)*0.67)or h end
function d.worth()local b,h=d.s,0;if b.b then h=h+d.bankValue(b.b)end;if b.p then h=h+d.paperValue(b.p)end;for K,x in ipairs(b.r)do h=h+d.railValue(x)end;return h end
local bE={{{'2T7','2T7'},0.5,0.135,0.4,2},{{'2T8','2T8'},0.74,0.138,1,6},{{'2T9','2T9'},0.88,0.152,1.25,7}}d.LEND=bE
function d.loans(w)return s(0,I((w.cap+w.dep)*bE[w.lv][2])-(w.own or 0))end
function d.vault(w)return s(0,w.cap+w.dep-d.loans(w)-(w.own or 0))end
function d.bankValue(w)return s(0,I(w.cap*(0.75+w.tr/250)-(w.own or 0)))end
function d.openBank(...)return(e.F[19027]or e.cold(19027,function()return e,c,d,W,a,q,F,B,aW,aG,a8,aS end))(...)end
function d.depTarget(w)return D(w.cap*(0.6+0.085*w.tr),W.flow(w.c).pay*2)end
function d.ruin(...)return(e.F[20001]or e.cold(20001,function()return c,Q,d,W,a,aW,s,D,aG,I,au,aS end))(...)end
local function ei(...)return(e.F[20002]or e.cold(20002,function()return c,bE,d,C,a,F,p,bQ,aW,s,I,cF end))(...)end
function d.run(w)local h=au(w.dep*(30+p(30))/100);return C.push('mg_run',{c=w.c,sum=h,m=a.dollars(h)})end
local function fE(w,h)local t=d.vault(w);local by=s(0,h-t)if by>a.person.cash then local fj=d.ruin(c(-10068));return c(-10069)..a.dollars(fj)..'.'end
aG(by);w.cap=w.cap+by;w.dep=s(0,w.dep-h);w.tr=F(w.tr+14,0,95)return c(-10070)..(by>0 and c(-10071)..a.dollars(by)..'.'or'')
end
function d.move(h)local w,f=d.s.b,a.person;if not w then return false end
if h>0 then if a8(h)then return false end elseif w.cap+h<s(20000,w.dep*0.08)or d.vault(w)<-h then a.err=c(-10072);return false end
return e.tx(function()f.cash=f.cash-h;w.cap=w.cap+h;return true end)end
function d.borrow(h)local w,f=d.s.b,a.person;if not w then return false end
if h>0 then
if h>d.vault(w)*0.7 then a.err=c(-10073);return false end
if(w.own or 0)+h>w.cap then a.err=c(-10074);return false end
else h=-D(-h,w.own or 0);if h==0 or a8(-h)then return false end end
return e.tx(function()f.cash=f.cash+h;w.own=(w.own or 0)+h;return true end)end
local function a9(V)return W.flow(V).pay/1000 end
function d.railFull(n,w,fs)return 28*math.sqrt(a9(n)+a9(w))*(0.75+D(fs,14)/16)end
local function fJ(n,w,cu)
local h=0
for g=2,#cu do local o=cu[g];h=h+(({1,1.45,2.3})[q.T(o)or 1]or 1)+(q.stream(o,cu[g-1])and 0.8 or 0)end
return au((h*21000+60000)*(0.55+math.sqrt(a9(n)+a9(w))/150))end
function d.find(aj)for g,x in ipairs(d.s.r)do if x.id==aj then return x,g end end end
function d.routes(...)return(e.F[20003]or e.cold(20003,function()return d,a,q,k,fJ,I end))(...)end
local b6={[-1]={{'2TR','2TR'},0.82,1.14},[0]={{'2TS','2TS'},1,1},[1]={{'2TT','2TT'},1.22,0.79}}
d.FARE=b6
function d.take(x)local E=b6[x.fare or 0]local g=({boom=1.18,stable=1,stagnant=0.9,decline=0.66})local bS=x.full*((g[bQ(x.a)]or 1)+(g[bQ(x.b)]or 1))/2
return bS*E[2]*D(1.05,E[3])*(0.7+0.03*x.q),bS*0.34+x.cost*0.034/52
end
function d.railValue(x)return I(x.p<100 and(x.paid or 0)*0.45 or x.cost*(0.45+0.04*x.q))end
function d.railFix(x)return au(x.cost*0.009*(10-x.q))end
function d.lay(...)return(e.F[20004]or e.cold(20004,function()return e,c,d,a,q,aW,aG,I,a8,au end))(...)end
function d.line(x)return aS(x.a)..' – '..aS(x.b)end
local function fK(...)return(e.F[20005]or e.cold(20005,function()return aq,c,d,W,C,q,p,aW,s,D,k,aG,I,cF end))(...)end
local cV={{{'2Te','2Te'},1},{{'2Tf','2Tf'},1},{{'2Tg','2Tg'},1}}d.TONE=cV
function d.readers(V)local h,eq=0,q.Cities()[V].country;for o,G in ipairs(q.Cities())do if not G.ghost and G.d then h=h+(G.d.work or 0)^0.7*(o==V and 2.2 or G.country==eq and 1 or 0.25)end end;return 58*math.sqrt(h)end
function d.paperTarget(j)local h=j.reach or 3000;return h*(j.tone==1 and 0.25+j.cr/110 or j.tone==2 and 0.45+j.cr/130 or 0.4+j.cr/220)*(1+D(0.3,(j.star or 0)/100))end
function d.paperValue(j)return I(6000+j.circ*2.6*(0.5+j.cr/100))end
local function fD(...)return(e.F[20006]or e.cold(20006,function()return d,W,C,F,p,bQ,B,s,k,aG,I,cF end))(...)end
function d.suit(j,cI)local h=a.Foe.somebody(nil,p(2)==1);local _=au(1500+j.circ*0.35);return C.push('mg_suit',{n=cI or h,c=j.c,sum=_,m=a.dollars(_)})end
function d.openPaper()local V=q.S(a.hero);local G=V and q.Cities()[V]if not G or G.ghost or(G.class or 1)<2 then a.err=c(-10091);return false end
if a8(d.PAPER)then return false end
return e.tx(function()aG(d.PAPER);local dp=I(d.readers(V));d.s.p={c=V,reach=dp,circ=I(dp*0.16),cr=50,tone=1,w=0,d=-99,y=a.year}aW(c(-10092),c(-10093))
if a.Past then a.Past.add(c(-10094)..aS(V)..'.')end;return true
end)end
local function cm()if not a.Rival then return end;for K,E in ipairs(a.Biz.firms)do local x=a.Rival.of(E);if x and x.m~='gone'then return E,x end end end
d.DO={{{'2Tl','2Tl'},function()return F(28+aX(4)*6,10,92)end,function(j)j.cr=D(97,j.cr+9);j.circ=I(j.circ*1.08);W.addFame(j.c,6);return c(-10096)end,function(j)
d.suit(j);return c(-10097)end},{{'2To','2To'},function()return F(45+aX(5)*5,10,94)end,function(j)
j.circ=I(j.circ*1.16);j.cr=s(3,j.cr-8);return c(-10099)end,function(j)
j.cr=s(3,j.cr-13);return c(-10100)end},{{'2Tr','2Tr'},function(j)return F(20+I(j.cr*0.6)+aX(5)*2,10,94)end,function(j)
for z,G in ipairs(q.Cities())do if not G.ghost and(z==j.c or G.country==q.Cities()[j.c].country)then W.addFame(z,z==j.c and 12 or 6)end end;j.cr=s(3,j.cr-4);return c(-10102)end,function(j)
j.cr=s(3,j.cr-7);W.addFame(j.c,-4);return c(-10103)end},{{'2Tu','2Tu'},function(j)return F(25+I(j.cr*0.4)+aX(4)*3,8,92)end,function(j)
local E,x=cm();x.s=s(5,x.s-18);x.sh=D(95,x.sh+9);j.cr=s(3,j.cr-5);return c(-10105)..x.n..c(-10106)end,function(j)
local K,x=cm();j.cr=s(3,j.cr-9);d.suit(j,x.n);return c(-10107)end,function()return cm()~=nil end,{'2Ty','2Ty'}},
{{'2Tz','2Tz'},function(j)return F(15+I(j.cr*0.8),8,95)end,function(j)local w=d.s.b;w.tr=D(95,w.tr+12);j.cr=s(3,j.cr-3);return c(-10110)end,function(j)
local w=d.s.b;w.tr=s(2,w.tr-8);return c(-10111)end,function()return d.s.b~=nil end,{'2U0','2U0'}},
}function d.act(o)local j,v=d.s.p,d.DO[o]if not j or not v or k()-(j.d or-99)<14 then return false end
if v[5]and not v[5]()then a.err=c(-10113)..y(v[6])..'.';return false end
if not a.Week.spend(120)then return false end
return e.tx(function()j.d=k();local bc=p(100)<=v[2](j);d.say=(bc and v[3]or v[4])(j);aW(c(-10092),y(v[1])..'. '..d.say);return true end)
end
local function Z(aw,G,u,bB,bA)local ak={}for o,j in ipairs(bB)do ak[o]={j[1],function(f,n)local b=j[2](f,n);if b==false then return false end;return type(b)=='table'and C.say(b,n)or b end}end
C.add({[aw]={quiet=true,must=bA,t=G,x=u,o=ak}})
end
local function eh()return d.s.b end
local function fC()return d.s.p end
local function cN()return c(-10114)end
local function cG(h)local w=d.s.b;w.tr=F(w.tr+h,2,95);return c(-10115)..(h>0 and'+'or'')..h..'.'end
local function es(h)local j=d.s.p;j.cr=F(j.cr+h,3,97);return c(-10116)..(h>0 and'+'or'')..h..'.'end
C.later('mg_run:? mg_clerk:? mg_min:? mg_widow:?',205,function()return cN,c,Q,d,W,a,eh,p,s,Z,fE,I,au,cG,ba end)
local function bz(n)return d.find(n.id)end
C.later('mg_open:? mg_hill:? mg_gran:? mg_strike:? mg_snow:? mg_crash:? mg_suit:? mg_dirt:? mg_cens:? mg_star:?',206,function()return cN,ad,c,Q,d,W,a,F,es,p,bz,s,D,k,Z,fC,aG,I,a8,aX,au,ba end)
local function fO()local b,A=d.s,{}if b.b then for K,g in ipairs({'mg_clerk','mg_min','mg_widow'})do A[#A+1]={g,b.b.c}end end
if b.p then for K,g in ipairs({'mg_dirt','mg_cens','mg_star'})do A[#A+1]={g,b.p.c}end end
for K,x in ipairs(b.r)do
if x.p<100 then for K,g in ipairs({'mg_hill','mg_gran'})do A[#A+1]={g,x.a,x.id}end
else A[#A+1]={'mg_strike',x.a,x.id};if a.season==4 or a.season==1 and a.current and a.current()<=2 then A[#A+1]={'mg_snow',x.a,x.id}end end
end
for o=#A,1,-1 do if A[o][1]==b.last then table.remove(A,o)end end
return A[1]and A[p(#A)]end
local function ab(f,aA)if not f.alive then return end
local b=d.s
if b.b then ei(b.b,aA)end
for K,x in ipairs(b.r)do fK(x,f,aA)end
if b.p then fD(b.p,f,aA)end
if k()-(b.day or-99)>=70 and not C.q[1]and p(5)==1 then
local g=fO()if g then
local h,E=a.Foe.somebody(nil,p(2)==1);local _=b.b and au(b.b.cap*0.12)or 0
if C.push(g[1],{n=h,f=E and true or false,c=g[2],id=g[3],sum=_,m=a.dollars(_)})then b.day,b.last=k(),g[1]end
end
end
end
function d.heir()local b=d.s;if b.b then b.b.tr=s(15,b.b.tr-15);b.b.own=0 end;if b.p then b.p.cr=s(10,b.p.cr-10)end end
function d.sell(...)return(e.F[20007]or e.cold(20007,function()return e,c,d,a,aW end))(...)end
local function bg(G,u,al,cK)return function()a.confirm(G,u,al,cK)end end
local function ce(r,aP,h,f2,cD)a.text(16,r,aP,200,18);a.box(216,r+4,180,14);a.ink(218,r+6,B(176*F(h/f2,0,1)),10);a.text(404,r,cD or tostring(I(h)),66,18)end
local function eR(...)return(e.F[20008]or e.cold(20008,function()return c,d,a,B,k,aS end))(...)end
local function ew(...)return(e.F[20009]or e.cold(20009,function()return e,c,bE,d,y,a,bg,ce,aS end))(...)end
local function eY(...)return(e.F[20010]or e.cold(20010,function()return c,d,a,q,bg,s,au,aS end))(...)end
local function eP(...)return(e.F[20011]or e.cold(20011,function()return e,b6,c,d,y,a,bg,ce,B,k,aG,I,a8 end))(...)end
local function eV(...)return(e.F[20012]or e.cold(20012,function()return e,c,d,y,cV,a,bg,ce,s,k,aS end))(...)end
e.reg('mogul',{reset=function()d.s,d.cache,d.say,d.id={r={},n=1},nil,nil,nil end,week_end=ab,extra=function()return{s=d.s}end,setExtra=function(u)d.s,d.cache,d.say=u.s or{},nil,nil;d.s.r,d.s.n=d.s.r or{},d.s.n or 1
if#q.Cities()>0 then for K,x in ipairs(d.s.r)do if x.p>=100 and x.path then q.layRail(x.path)end end;for K,j in ipairs(d.s.old or{})do q.layRail(j)end end end,city_mod=function(G)for K,x in ipairs(d.s.r)do if x.p>=100 and(x.a==G.id or x.b==G.id)then G.econMod=(G.econMod or 0)+6 end end end,
deal_cards=function(ag)local b,f=d.s,a.person
local dc=b.b or b.p or b.r[1]if dc or f and f.cash>=12000 then table.insert(ag,D(#ag+1,4),{c(-10330)..(dc and a.money(d.worth())or c(-10331)),function()a.screen='mogul'end})end end,
screens={mogul=eR,mg_bank=ew,mg_rails=eY,mg_line=eP,mg_paper=eV},})
end
do
local a=e.V
local B,D,s,I,F=e.math.fl,e.math.min,e.math.max,e.math.round,e.math.clamp
local c=a.L
local q,Q,C,W,J,ad=a.World,a.EduLaw,a.Scene,a.Politics,a.Hero,a.Know
local p=C.dice
local function y(t)return c(t[1],t[2])end
local function k()return a.elapsed or 0 end
local H={next=60};a.Pal=H
local dV={n='?',f=false,by=1900,k='sea',r=1,cl=0,b=0,c=1,hist={},used={}}local function L()return H.e or dV end
local bf={doc={{'2XS','2XS'},{'2XT','2XT'},{'2XU','2XU'},{'2XV','2XV'}},
law={{'2XW','2XW'},{'2XX','2XX'},{'2XY','2XY'},{'2XZ','2XZ'}},sea={{'2Xa','2Xa'},{'2Xb','2Xb'},{'2Xc','2Xc'},{'2Xd','2Xd'}},
stage={{'2Xe','2Xe'},{'2Xf','2Xf'},{'2Xg','2Xg'},{'2Xh','2Xh'}},}local dU={'doc','law','sea','stage'}function H.title(i)i=i or L();return y(bf[i.k][i.r])end
function H.age(i)return a.year-(i or L()).by end
function H.alive()return H.e and not H.e.st end
local function am()return q.S(a.hero)==L().c end
local function aQ(b)local S=L().hist;S[#S+1]={a.year,b};if#S>6 then table.remove(S,1)end end
local function aK(h)local i=L();i.cl=F(i.cl+(h>0 and i.cl>60 and s(1,I(h*(105-i.cl)/45))or h),0,100);return h>=8 and c(-10348)or h<=-8 and c(-10349)or''end
local function dk(f,h)if f.cash<h then a.err=c(-1453)..a.dollars(h)..'.';return true end end
local function a6(a7,ct,aL)return s(ct,D(I(a.person.cash*a7),aL or 20000))end
local function ba(o,aO)return p(100)<=F(aO+((a.person.stats or{})[o]or 5)*6,8,93)end
local function bJ(f,bm,fW)f.mood=F((f.mood or 60)+bm,0,100);f.stress=F((f.stress or 0)+(fW or 0),0,100)end
local function cr()local i=L();return({40,120,350,900})[i.r]end
H.lend=cr
function H.make(h,E,ch)local z=q.S(a.hero)or a.person.home
H.e={n=h,f=E and true or false,by=a.year-F(J.age(a.person)-3+p(5),16,70),k=dU[p(4)],r=1,cl=ch,b=k(),c=z,hist={},used={}}H.next=k()+170+p(150);aQ(c(-10350))a.Past.add(c(-10351)..h..'.',true)
end
local function Z(aw,G,u,bB,bA)local ak={}for o,j in ipairs(bB)do ak[o]={j[1],function(f,n)n.v=n.v or 20;local b=j[2];if type(b)=='function'then b=b(f,n)end
if b==false then return false end
if j[4]then bJ(f,j[4],j[5])end
local cD=j[3]and aK(j[3])or''
return(type(b)=='table'and C.say(b,n)or b)..cD end}end
C.add({[aw]={must=bA,t=G,x=u,o=ak}})end
local function fw(ch,b)return function(K,n)H.make(n.n,n.f,ch);return C.say(b,n)..' '..c(-10352)end end
local function fq(b)return function(K,n)H.next=k()+200+p(200);return C.say(b,n)end end
C.later('pl_rain:? pl_dog:? pl_tick:? pl_money:? pl_home:? pl_alibi:? pl_wed:? pl_show:? pl_drink:? pl_love:? pl_blood:? pl_bet:? pl_god:? pl_fish:? pl_word:? pl_jail:? pl_poor:? pl_ill:? pl_foe:? pl_repay:? pl_late:? pl_mine:? pl_far:? pl_bench:? pl_last:? pl_dead:? pl_son:?',207,function()return ad,c,Q,H,L,C,a,q,bJ,F,p,fq,s,fw,D,aK,dk,k,Z,a6,I,ba end)
local function ax(g,t)local i=L();return C.push(g,{n=i.n,f=i.f,c=i.c,v=t,m=t and a.dollars(t)or nil})end
function H.gone()local i=H.e;if not i or i.st=='dead'then return end
i.st,i.end_='dead',a.year;H.next=k()+1100+p(700);aQ(c(-10585))
a.Past.add(c(-10586)..i.n..'.',true)end
function H.options()local i,f,as=L(),a.person,{}local aI=J.age(f)local function P(g,h,aL)if g~=i.last and(i.used[g]or 0)<(aL or 2)then for K=1,h do as[#as+1]=g end end end
P('pl_fish',2,3);P('pl_home',1,1);P('pl_drink',i.r>=2 and 2 or 1);P('pl_blood',1,1);P('pl_alibi',aI<50 and 2 or 1,1)if not i.owe then P('pl_money',3)end
if i.r<4 then P('pl_show',3)end
if not i.wed and aI>=22 and aI<50 then P('pl_wed',3,1)end
if f.cash>=60 then P('pl_bet',2,1)end
if f.cash>=2000 or aI>=35 then P('pl_word',1,3)end
local a2=a.Family
if a2 and a2.p and a2.p.st>=2 and k()-i.b>1400 then P('pl_love',1,1)end
if a2 and a2.kids[1]and a2.kidAge(a2.kids[1])<12 then P('pl_god',4,1)end
if a.Foe.alive()and a.Foe.e.h>=30 then P('pl_foe',3,1)end
if aI>=58 then P('pl_bench',4)end
return as
end
local d5={pl_money={0.12,15},pl_bet={0.15,40},pl_blood={0.06,25}}local function ab(f)if not f.alive or a.noEvents or C.q[1]or a.Trip and a.Trip.away()or a.Army and a.Army.f then return end
local i=H.e
if(Q.prisonDays or 0)>0 then
if H.alive()and i.cl>=25 and(i.jail or-999)<k()-300 and p(3)==1 then i.jail=k();ax('pl_jail');aQ(c(-10587))end
return
end
local V=q.S(a.hero);if not V then return end
if H.left then local S=H.left;H.left=nil;C.push('pl_son',S);return end
if not i or i.st=='dead'then
if k()>=H.next and J.age(f)>=17 and J.age(f)<(i and 45 or 62)then
local h,E=a.Foe.somebody(nil,p(2)==1)if C.push(({'pl_rain','pl_dog','pl_tick'})[p(3)],{n=h,f=E,c=V})then H.next=k()+200 end
end
return
end
if i.st=='lost'then if k()>=H.next and(i.far or 0)<3 then i.far=(i.far or 0)+1;H.next=k()+1500;ax('pl_far',20)end;return end
if i.cl>=35 and k()-(i.aid or-999)>420 then
if f.cash<8 and not i.me then i.aid=k();ax('pl_poor',10+10*i.r);aQ(c(-10588));return end
if f.health<35 and i.c==V then i.aid=k();ax('pl_ill');aQ(c(-10589));return end
end
if i.owe and k()>=(i.od or 0)then local h=i.owe;i.owe,i.od=nil,nil;ax(p(100)<=45+i.r*8+B(i.cl/5)and'pl_repay'or'pl_late',h);return end
if i.me and k()>=(i.md or 0)then i.md=k()+200;ax('pl_mine',i.me);return end
if k()<H.next or i.c~=V then return end
i.told=(i.told or 0)+1;H.next=k()+200+p(240)+D(i.told,18)*24
local as=H.options();if not as[1]then return end
local g=as[p(#as)]i.used[g]=(i.used[g]or 0)+1;i.last=g;if g=='pl_wed'then i.wed=a.year end
local b=d5[g]if ax(g,b and a6(b[1],b[2])or nil)then aQ(y(C.defs[g].t))end
end
local function cJ()local i,f=H.e,a.person
if not i or i.st=='dead'then return end
local n=H.age(i)if n>57 and p(1000)<=(n-56)*11 then
local b0=i.st
if not b0 and f.alive and q.S(a.hero)==i.c and i.cl>=45 and not a.noEvents and(Q.prisonDays or 0)==0 and ax('pl_last')then return end
H.gone();if not b0 and f.alive then ax('pl_dead')end
return
end
if i.st then return end
if i.r<4 and p(100)<=16 then i.r=i.r+1;aQ(c(-10590)..H.title(i));a.log(c(-10591),i.n..c(-9312)..H.title(i)..'.')elseif i.r>1 and p(100)<=7 then i.r=i.r-1;aQ(c(-10592))end
i.cl=s(0,i.cl-(k()-(i.did or i.b)>300 and 9 or 4)-B(i.cl/12))if i.cl>12 and i.cl<28 then a.log(c(-10591),i.n..c(-10593))end
if i.cl<=12 then i.st='lost';H.next=k()+1000+p(1200);aQ(c(-10594));a.log(c(-10591),i.n..c(-10595));a.Past.add(c(-10596)..i.n..'.')end
end
function H.heir(aP)local i=H.e
H.left=H.alive()and i.cl>=35 and{n=i.n,f=i.f,m=aP,v=a6(0.05,60,3000)}or nil
H.e=nil;H.next=k()+120+p(200)end
local fv=Q.mercy
function Q.mercy(at)local h,aB=fv(at);local i=H.e
if H.alive()and i.k=='law'and i.r>=2 and i.cl>=35 and(q.Cities()[i.c]or{}).country==at.country then h=h+4+i.r*3 end
return h,aB
end
local bz=a.Story.epitaphLine
function a.Story.epitaphLine()local b,i=bz(),H.e
if not H.alive()or i.cl<55 or a.person.alive then return b end
return(b and b..' 'or'')..c(-10597)..i.n..'.'
end
local b7={doc={{'2bc','2bc'},function(f,i)if f.health>=90 then return nil,c(-10599)end;f.health=D(100,f.health+8+i.r*5);if i.r>=3 then a.Body.heal()end;return c(-10600)end},
law={{'2bf','2bf'},function(f,i)local at=Q.legalCase;if not at or at.helped then return nil,at and c(-10602)or c(-10603)end;at.helped=1;local g=0.9-i.r*0.1;at.fine=I(at.fine*g);at.prisonDays=I(at.prisonDays*g);return c(-10604)end},
sea={{'2bj','2bj'},function(f,i)local h=I(12*i.r*i.r*(0.5+p(100)/70));f.cash=f.cash+h;return c(-10606)..a.dollars(h)..'.'end},
stage={{'2bl','2bl'},function(f,i)local z=q.S(a.hero)or i.c;if W.getFame(z)>=75 then return nil,c(-10608)end;W.addFame(z,2+i.r*2);return c(-10609)end},
}H.FAVOUR=b7
H.DO={{{'2bo','2bo'},true,nil,function(f,i)aK(9);bJ(f,10,-12);local b={{'2bp','2bp'},{'2bq','2bq'},{'2br','2br'},{'2bs','2bs'}};return y(b[p(#b)])end},
{{'0OC','0OC'},false,nil,function(f,i)aK(6);bJ(f,4,-6);return c(-10615)end},
{{'2bu','2bu'},true,function()return a6(0.02,5,2000)end,function(f,i,h)aK(f.cash+h<100 and 14 or 10);return c(-10617)end},
{{'2bw','2bw'},false,nil,function(f,i)if i.me then return nil,c(-10619)elseif i.owe then return nil,c(-10620)elseif i.cl<30 then return nil,c(-10621)end
local h=cr();f.cash=f.cash+h;i.me,i.md=h,k()+365;aK(-3);return c(-10622)..a.dollars(h)..'.'end},
{nil,false,nil,function(f,i)if i.cl<40 then return nil,c(-10623)elseif k()-(i.fav or-999)<180 then return nil,c(-10624)end
local b,aB=b7[i.k][2](f,i);if not b then return nil,aB end;i.fav=k();aK(-2);return b end},{{'2c1','2c1'},false,function()return L().me or 0 end,function(f,i)i.me,i.md=nil,nil;aK(8);return c(-10626)end},
}function H.name(o)return y(H.DO[o][1]or b7[L().k][1])end
function H.ready()return H.alive()and k()-(L().did or-99)>=14 end
function H.doit(...)return(e.F[20013]or e.cold(20013,function()return e,c,Q,H,a,q,am,dk,k end))(...)end
local function bm(i)return i.st=='dead'and c(-10629)or i.st and c(-10630)or i.cl>=80 and c(-10631)or i.cl>=55 and c(-10632)or i.cl>=30 and c(-10633)or c(-10634)end
local function ap(...)return(e.F[20014]or e.cold(20014,function()return c,H,a,q,B,am,cr,s,bm,k end))(...)end
e.reg('friend',{reset=function()H.e,H.next,H.left,H.say=nil,20+p(70),nil,nil end,week_end=ab,year_end=cJ,extra=function()return{e=H.e,n=H.next,l=H.left}end,
setExtra=function(u)H.e,H.next,H.left,H.say=u.e,u.n or k()+40,u.l,nil;if H.e then H.e.hist,H.e.used=H.e.hist or{},H.e.used or{}end end,deal_cards=function(ag)local i=H.e;if i then table.insert(ag,D(#ag+1,3),{c(-10647)..i.n..' · '..bm(i),function()H.say=nil;a.screen='friend'end})end end,
screens={friend=ap},})
end
do
local a=e.V
local B,D,s,I,F=e.math.fl,e.math.min,e.math.max,e.math.round,e.math.clamp
local c=a.L
local q,Q,C,W,J,ad,af=a.World,a.EduLaw,a.Scene,a.Politics,a.Hero,a.Know,a.Odds
local p=C.dice
local function y(t)return c(t[1],t[2])end
local function k()return a.elapsed or 0 end
local m={last=-99};a.Tale=m
function m.page(aw,G,u,bB,bA)local ak={}for o,j in ipairs(bB)do ak[o]={j[1],function(f,n)local b=j[2];if type(b)=='function'then b=b(f,n)end
if b==false then return false end
b=type(b)=='table'and C.say(b,n)or b
return b..(j[3]and C.fx(f,j[3],n)or'')end}end
C.add({[aw]={must=bA,t=G,x=u,o=ak}})end
local Z=m.page
local b9={}function m.menu(al)b9[#b9+1]=al end
function m.free(fg)return not a.noEvents and not C.q[1]and a.person.alive and k()-m.last>=(fg or 24)and q.S(a.hero)and(Q.prisonDays or 0)==0
and not(a.Trip and a.Trip.away())and not(a.Army and a.Army.f)end
function m.push(g,n)n=n or{};n.c=n.c or q.S(a.hero);if C.push(g,n)then m.last=k();return true end end
function m.part(a7,ct,aL)return s(ct,D(I(a.person.cash*a7),aL or 20000))end
function m.need(f,h)if f.cash<h then a.err=c(-1453)..a.dollars(h)..'.';return true end end
function m.try(o,aO)return p(100)<=F(aO+af.s(o)*6,8,93)end
function m.fame(h)local z=q.S(a.hero);if z then W.addFame(z,h)end end
function m.case(t,fd,et)Q.openCase(q.S(a.hero)or a.person.home or 1,y(t),fd,et,10)end
function m.gain(h)a.person.cash=a.person.cash+h;return a.dollars(h)end
local av={thrift={{'2cO','2cO'},{'2cP','2cP'},{talk=-3}},
brave={{'2cQ','2cQ'},{'2cR','2cR'},{fight=8,scare=5,run=-5}},kind={{'2cS','2cS'},{'2cT','2cT'},{talk=8,scare=-8,prey=15},nil,'hard'},
hard={{'2cU','2cU'},{'2cV','2cV'},{scare=8,talk=-6},{stress=-2},'kind'},jail={{'2cW','2cW'},{'2cX','2cX'},{fight=6,scare=6,caught=-4,talk=-5}},
road={{'2cY','2cY'},{'2cZ','2cZ'},{run=6,talk=3}},wary={{'2ca','2ca'},{'2cb','2cb'},{prey=-25,caught=-3,talk=-5}},
merry={{'2cc','2cc'},{'2cd','2cd'},{talk=6,scare=-5},{mood=2},'grump'},grump={{'2ce','2ce'},{'2cf','2cf'},{scare=5,talk=-4},{stress=-2},'merry'},
hands={{'0Q5','0Q5'},{'2cg','2cg'},{},{energy=-2}},work={{'2ch','2ch'},{'2ci','2ci'},{},{energy=-2,mood=-1}},
lone={{'2cj','2cj'},{'2ck','2ck'},{sneak=6,talk=-4},{stress=-2}},light={{'2cl','2cl'},{'2cm','2cm'},{sneak=6,caught=-5}},
ill={{'2cn','2cn'},{'2co','2co'},{},{health=1,stress=1}},star={{'2cp','2cp'},{'2cq','2cq'},{talk=7,sneak=-6,caught=4}},
risk={{'2cr','2cr'},{'2cs','2cs'},{fight=3,run=3,prey=8}},}local be={'thrift','brave','kind','hard','jail','road','wary','merry','grump','hands','work','lone','light','ill','star','risk'}
local d={s={c={},have={},no={}}};a.Temper=d
d.KIND,d.ORDER,d.TOP=av,be,5
function d.has(g)return d.s.have[g]end
function d.count()local h=0;for K in pairs(d.s.have)do h=h+1 end;return h end
function d.give(g)local S=d.s.have;S[g]=a.year;local bn=av[g][5];if bn then S[bn]=nil end
a.log(c(-10679),c(-10680)..a.lower(y(av[g][1]))..'.')a.Past.add(c(-10681)..a.lower(y(av[g][1]))..'.')end
d.more={}local ec={'2cw','2cw'}
local function cw(aY)local h=0
for g in pairs(d.s.have)do h=h+(av[g]and av[g][3][aY]or 0)end
for K,al in ipairs(d.more)do h=h+(al(aY)or 0)end
return I(h)end
d.points=cw
for K,aP in ipairs({'talk','scare','caught','fight','run','sneak'})do
local an=af[aP]
af[aP]=function(...)local h,aB=an(...);local v=cw(aP)if v==0 then return h,aB end
aB=aB or{};aB[#aB+1]={v,ec,#aB+1}return F(h+v,2,95),aB
end
end
local fH=af.prey
function af.prey()return F(fH()+cw('prey'),15,220)end
local function aV(f,n)d.give(n.q or'merry');return{'2cx','2cx'}end
local function fc(f,n)local g=n.q or'merry'if m.try(4,12)then d.s.no[g]=1;return{'2cy','2cy'}end
d.give(g);return{'2cz','2cz'}
end
local dX={{{'2c+','2c+'},aV,{mood=3}},{{'2c-','2c-'},fc,{stress=5}}}C.later('te_thrift:? te_brave:? te_kind:? te_hard:? te_jail:? te_road:? te_wary:? te_merry:? te_grump:? te_hands:? te_work:? te_lone:? te_light:? te_ill:? te_star:? te_risk:? te_urge:? te_idle:?',208,function()return m,c,dX,p,Z end)local aN={thrift={'poor',60},brave={'hurt',4},kind={'good',8},hard={'bad',8},jail={'cell',40},wary={'robbed',3},merry={'glad',110},grump={'sad',60},
work={'toil',130},lone={'alone',170},ill={'sick',14},star={'fame',50},risk={'swing',7},road={'towns',10},hands={'craft',75},light={'jobs',10}}d.NEED=aN
local function P(g,cK,h)if cK then local z=d.s.c;z[g]=(z[g]or 0)+(h or 1)end end
local function aL(f)local w=0;for o,t in pairs(f.crafts or{})do if o~=24 and t>w then w=t end end;return w end
local function er(f)local b=d.s;local z,N=b.c,b.was
local bu=(Q.prisonDays or 0)>0
P('poor',f.cash<15);P('cell',bu);P('glad',(f.mood or 60)>=78 and not bu);P('sad',(f.mood or 60)<35);P('sick',(f.illness or 0)>0)P('toil',a.Jobs.current and f.energy<60)
P('alone',not bu and not(a.Family and a.Family.p)and not(a.Pal and a.Pal.alive()))P('fame',q.S(a.hero)and W.getFame(q.S(a.hero))>=50)if N then P('hurt',f.health<=N.h-14 and f.health<70);P('robbed',N.c>=25 and f.cash<N.c*0.45 and(b.bought or 0)<k()-7);P('swing',N.c>=100 and(f.cash>N.c*1.6 or f.cash<N.c*0.5))end
z.towns=#ad.visitedCityIds();z.craft=aL(f);z.jobs=a.Street and a.Street.get().jobs or 0
b.was={h=f.health,c=f.cash}end
local cg=C.choose
function C.choose(o)local f,z=a.person,q.S(a.hero);local i=C.q[1]local n,w,b=f.cash,z and W.getFame(z)or 0,f.stress or 0
local x=cg(o)if x and i and f==a.person then
local v,T=f.cash-n,(z and W.getFame(z)or 0)-w
if T>=3 and v<=0 then P('good',true)elseif T<=-3 and v>=0 then P('bad',true)end
if v<0 then d.s.bought=k()end
end
return x
end
function d.ripe()local b=d.s;if d.count()>=d.TOP then return end
local A={}for K,g in ipairs(be)do local j=aN[g];if not b.have[g]and not b.no[g]and(b.c[j[1]]or 0)>=j[2]then local bn=av[g][5]if not(bn and b.have[bn]and(b.c[j[1]]or 0)<(b.c[aN[bn][1]]or 0)*1.3)then A[#A+1]=g end end end
return A[1]and A[p(#A)]end
local function ab(f)
if not f.alive then return end
er(f)local b=d.s
for g in pairs(b.have)do local N=av[g]and av[g][4];if N then for E,h in pairs(N)do f[E]=F((f[E]or 50)+h,E=='health'and 1 or 0,E=='health'and J.healthCap(f)or 100)end end end
if b.have.thrift and p(4)==1 then f.rations=D(20,(f.rations or 0)+1)end
if b.have.hands and q.S(a.hero)and(Q.prisonDays or 0)==0 then f.cash=f.cash+2+p(5)end
if b.have.work and a.Jobs.current then f.cash=f.cash+s(1,I((a.Jobs.current.weeklyPay or 20)*0.06))end
if b.have.road and b.at==q.S(a.hero)then b.stay=(b.stay or 0)+1;if b.stay>45 then f.mood=s(0,(f.mood or 60)-2)end else b.at,b.stay=q.S(a.hero),0 end
if not m.free(28)or p(3)>1 then return end
local g=k()-(b.d or-999)>=120 and d.ripe()if g then b.d=k();m.push('te_'..g,{q=g})elseif b.have.light and not b.u1 and p(30)==1 then b.u1=1;m.push('te_urge')elseif b.have.risk and p(40)==1 and f.cash>=10 and k()-(b.u2 or-999)>900 then b.u2=k();local h=m.part(0.1,5,2000);m.push('te_idle',{v=h,m=a.dollars(h)})end
end
function d.lines()local aa={};for K,g in ipairs(be)do if d.s.have[g]then aa[#aa+1]={y(av[g][1]),y(av[g][2]),d.s.have[g]}end end;return aa end
function d.heir()d.s={c={},have={},no={}}end
local function ap()a.header(c(-10679),c(-10734))
local A=d.lines()local r=a.wrap(A[1]and c(-10735)or c(-10736),84,444,24)+12
for K,j in ipairs(A)do
a.card(8,r,464,92);a.bold(20,r+8,j[1],350,21);a.text(400,r+10,tostring(j[3]),60,17);a.wrapAt(j[2],20,r+38,436,21,2);r=r+98
end
a.bottom(a.go('self'))end
m.menu(function()return c(-10737)..d.count()..c(-5889),a.go('temper')end)
local function e1()a.header(c(-10738),a.person.name)local r=84
for K,al in ipairs(b9)do local b,fh=al();if b then a.btn(8,r,464,66,'',fh);a.text(20,r+21,b,440,21);r=r+74 end end
a.bottom(a.go('deals'))end
e.reg('temper',{reset=function()d.s={c={},have={},no={}};m.last=-99 end,week_end=ab,
extra=function()return{s=d.s,l=m.last}end,setExtra=function(u)local b=u.s or{};b.c,b.have,b.no=b.c or{},b.have or{},b.no or{};d.s=b;m.last=u.l or-99 end,deal_cards=function(ag)ag[#ag+1]={c(-10739),a.go('self')}end,
screens={temper=ap,self=e1},})
end
do
local a=e.V
local B,D,s,I,F=e.math.fl,e.math.min,e.math.max,e.math.round,e.math.clamp
local c=a.L
local q,Q,C,W,J,m,ae=a.World,a.EduLaw,a.Scene,a.Politics,a.Hero,a.Tale,a.Store
local p,Z=C.dice,m.page
local function y(t)return c(t[1],t[2])end
local function k()return a.elapsed or 0 end
local U={s={m={},heads={},hon=0,used={}}};a.Clan=U
local av={mayor={'2dq','2dq'},opus={'2dr','2dr'},rich={'2ds','2ds'},crook={'2dt','2dt'},star={'2du','2du'},poor={'2dv','2dv'},plain={'2dw','2dw'}}
U.KIND=av
function U.hall()if not U.l then U.l=ae.kept('hall');local A={};for o=1,40 do if U.l[o]then A[#A+1]=U.l[o]end end;U.l=A end;return U.l end
function U.kind()local _,f=U.s.m,a.person
local ay=a.Street and a.Street.get().rep or 0
return _.mayor and'mayor'or _.opus and'opus'or(_.top or 0)>=50000 and'rich'or((_.cell or 0)>=52 or ay>=50)and'crook'or(_.fame or 0)>=60 and'star'or f.cash<40 and#a.Items.allProps()==0 and'poor'or'plain'
end
function U.bury()local f,A=a.person,U.hall();local bx=U.kind();U.s.k0=bx
for o=#A,1,-1 do if A[o].n==f.name and A[o].d==a.year and A[o].b==(f.birthY or 1900)then table.remove(A,o)end end
A[#A+1]={n=f.name,f=f.sex==2,b=f.birthY or 1900,d=a.year,k=bx,c=q.shortPlace(a.hero),w=U.s.m.opus,g=a.gid or 0}
while#A>14 do table.remove(A,1)end
U.l=A;ae.keep('hall',A)end
local bL=Q.checkDeathBio
function Q.checkDeathBio(...)local b0=Q.bioSaved;local x=bL(...)if not b0 and Q.bioSaved then U.bury()end
return x
end
C.later('wo_street:? wo_bust:? wo_book:? wo_chest:? wo_ghost:? wo_debt:? wo_old:? wo_thief:? wo_work:? wo_seer:? dy_will:? dy_relic:? dy_done:? dy_fail:? dy_cousin:? dy_tree:? dy_photo:? dy_sausage:? dy_rumble:?',209,function()return U,J,m,c,a,q,p,s,D,Z end)
local function fX(en)local h=en*3;local b=h>=1e5 and 10000 or h>=1e4 and 1000 or 100;return D(1e6,I(h/b)*b)end
local function ef(h)return h<0 and-h or h end
function U.honour(h)U.s.hon=F((U.s.hon or 0)+h,-100,100)end
local cS={watch={{'2g1','2g1'},{talk=5}},ring={{'2g2','2g2'},{scare=7}},boots={{'2g3','2g3'},{run=5,sneak=4}}}
a.Temper.more[#a.Temper.more+1]=function(aY)local b=U.s;local x=b.relic and cS[b.relic];local h=x and x[2][aY]or 0
if#b.heads>0 then if aY=='talk'then h=h+b.hon/12 elseif aY=='scare'and b.hon<0 then h=h-b.hon/12 end end
return h
end
local eb={mayor=14,opus=16,rich=8,star=8,plain=3,poor=0,crook=-18}
function U.heir(an)local b=U.s;local bx=b.k0 or'plain'b.heads[#b.heads+1]={n=an.name,f=an.sex==2,b=an.birthY or 1900,d=a.year,k=bx,w=b.m.opus}if#b.heads>8 then table.remove(b.heads,1)end
U.honour(eb[bx]);b.m,b.will,b.k0={},nil,nil
local z=a.person.startCid;if z then W.addFame(z,I(b.hon/4))end
b.due=k()+5;b.r2=k()+60;b.seen=nil
end
local function fb()local A=U.s.heads;return A[#A]end
local function dD(N,f)if N.k=='rich'then return f.cash>=N.n elseif N.k=='fame'then return q.S(a.hero)and W.getFame(q.S(a.hero))>=N.n end
if Q.legalCase or(Q.prisonDays or 0)>0 or(a.Street and a.Street.get().jobs or 0)>N.n then return nil end
return a.year>=N.by
end
U.willDone=dD
local dJ={'2g4','2g4'}function U.pick()local A,aa=U.hall(),{}local f,bb=a.person,U.s.used
for o=1,#A do local i=A[o]if i.n~=f.name and not(bb[i.n]and bb[i.n]>=2)then
local as={}local function P(g)if not bb[g]then as[#as+1]=g end end
if a.year<(i.b or 0)then P('wo_seer')elseif a.year>=(i.d or 0)then
if i.k=='mayor'or i.k=='star'or i.k=='opus'then P('wo_street')end
if i.k=='mayor'or i.k=='rich'then P('wo_bust')end
if i.k=='rich'then P('wo_chest')end
if i.k=='crook'then P('wo_thief')end
if i.k=='opus'and i.w then P('wo_work')end
if i.k=='poor'then P('wo_debt')end
if i.k~='plain'and i.k~='poor'then P('wo_book')end
if a.year-i.d<55 and a.year-i.d>=3 then P('wo_old')end
P('wo_ghost');if i.k=='plain'then P('wo_debt')end
end
for K,g in ipairs(as)do aa[#aa+1]={g,i}end
end
end
return aa[1]and aa[p(#aa)]end
local function ab(f)local b=U.s;local _=b.m
if not f.alive then return end
_.top=s(_.top or 0,B(f.cash));if(Q.prisonDays or 0)>0 then _.cell=(_.cell or 0)+1 end
if W.mayorCid>0 then _.mayor=1 end
local z=q.S(a.hero);if z then _.fame=s(_.fame or 0,W.getFame(z))end
local E=fb()if E and b.due and k()>=b.due and m.free(0)then
local h=s(2000,fX(f.cash));if m.push('dy_will',{n=E.n,f=E.f,v=h,m=a.dollars(h)})then b.due=nil end;return
end
if E and b.r2 and k()>=b.r2 and not b.due and m.free(7)then if m.push('dy_relic',{n=E.n,f=E.f})then b.r2=nil end;return end
local N=b.will
if N and E then
local ah=dD(N,f)if ah and m.free(7)then if m.push('dy_done',{n=E.n,f=E.f})then b.will=nil;a.Past.add(c(-10885),true)end;return
elseif(ah==nil or a.year>N.by)and m.free(7)then if m.push('dy_fail',{n=E.n,f=E.f})then b.will=nil end;return end
end
if not m.free(35)or k()<150 or p(6)>1 then return end
if E and k()-(b.fd or-999)>500 then
local A={};for K,g in ipairs({'dy_cousin','dy_tree','dy_photo','dy_sausage','dy_rumble'})do if not b.used[g]then A[#A+1]=g end end
if A[1]then
local g=A[p(#A)];local h,c6=E.n,E.f;if g=='dy_cousin'or g=='dy_rumble'then h,c6=a.Foe.somebody(nil,p(2)==1)end
local t=m.part(0.03,12,2500);if m.push(g,{n=h,f=c6 and true or false,v=t,m=a.dollars(t)})then b.fd,b.used[g]=k(),1 end;return
end
end
if k()-(b.wd or-999)>420 then
local j=U.pick()if j then
local i=j[2];local t=j[1]=='wo_chest'and 90+p(200)or m.part(0.02,6,300)
if m.push(j[1],{n=i.n,f=i.f and true or false,v=t,m=j[1]=='wo_work'and tostring(i.w)or j[1]=='wo_seer'and y(dJ)or a.dollars(t)})then b.wd=k();b.used[j[1]]=1;b.used[i.n]=(b.used[i.n]or 0)+1;a.Past.add(c(-10886)..i.n..'.')end
end
end
end
local ed={rich={'2g7','2g7'},fame={'2g8','2g8'},pure={'2g9','2g9'}}
local function eH(...)return(e.F[20015]or e.cold(20015,function()return U,av,c,cS,y,a,ed,ef,B,s,D end))(...)end
m.menu(function()if#U.s.heads>0 then return c(-10890)..a.Family.surname(a.person.name,false)..c(-10894)..U.s.hon,a.go('house_tree')end end)
e.reg('clan',{reset=function()U.s={m={},heads={},hon=0,used={}};U.l=nil end,week_end=ab,extra=function()return{s=U.s}end,setExtra=function(u)local b=u.s or{};b.m,b.heads,b.used,b.hon=b.m or{},b.heads or{},b.used or{},b.hon or 0;U.s=b end,screens={house_tree=eH},
})
end
do
local a=e.V
local B,D,s,I,F=e.math.fl,e.math.min,e.math.max,e.math.round,e.math.clamp
local c=a.L
local q,Q,C,W,J,m=a.World,a.EduLaw,a.Scene,a.Politics,a.Hero,a.Tale
local p,Z=C.dice,m.page
local function y(t)return c(t[1],t[2])end
local function k()return a.elapsed or 0 end
local d={s={}};a.Secret=d
local function fp(h)d.s.q=F((d.s.q or 0)+h,0,100);return h>0 and c(-10895)or''end
local function fZ()return(d.s.q or 0)>=55 end
local function fo(fR,e9,G)a.Know.addContact(d.s.p or'?',c(fR,e9),q.S(a.hero)or 1,G or 60)end
local Y={med={{'2gG','2gG'},{'2gH','2gH'},{'2gI','2gI'}},
doc={{'2gJ','2gJ'},{'2gK','2gK'},{'2gL','2gL'}},
twin={{'2gM','2gM'},{'2gN','2gN'},{'2gO','2gO'}},
pay={{'2gP','2gP'},{'2gQ','2gQ'},{'2gR','2gR'}},
}local be={'med','doc','twin','pay'}d.LIST,d.ORDER=Y,be
C.later('sq_med1:? sq_med2:? sq_med3:? sq_med:? sq_doc1:? sq_doc2:? sq_doc3:? sq_doc:? sq_twin1:? sq_twin2:? sq_twin3:? sq_twin:? sq_pay1:? sq_pay2:? sq_pay3:? sq_pay:?',210,function()return m,c,d,a,p,fo,fp,s,D,Z,fZ end)
local function ax(g)local b=d.s;local t=b.k=='pay'and(g=='sq_pay'and 900+p(12)*100 or 10+p(20))or nil;return m.push(g,{n=b.p,f=b.f and true or false,v=t,m=t and a.dollars(t)or nil})end
local function ej(f)local h,E=a.Foe.somebody(nil,p(2)==1);local g=be[p(4)]
if g=='pay'then h,E=a.Foe.somebody(nil,false)elseif g=='med'then h,E=a.Foe.somebody(nil,true)elseif g=='doc'then h,E=a.Foe.somebody(nil,false)elseif g=='twin'then h,E=a.Foe.somebody(nil,f.sex==2)end
d.s={k=g,n=0,q=0,p=h,f=E,next=k()+250+p(300)}a.log(c(-11017),y(Y[g][1])..'. '..y(Y[g][2]))
end
function d.advance()local b=d.s
if not ax('sq_'..b.k..(b.n<3 and b.n+1 or''))then return false end
b.n=b.n+1;b.next=k()+420+p(500);return true
end
local function ab(f)local b=d.s
if not f.alive or b.none or b.fin then return end
if b.n==4 and not b.fin and not C.q[1]then b.n=3 end
if not b.k then if k()>=(b.wait or 60)and m.free(20)then ej(f)end;return end
if k()>=b.next and m.free(24)and b.n<4 then d.advance()end
end
function d.search(...)return(e.F[20016]or e.cold(20016,function()return e,m,c,Q,d,y,a,q,p,D,k end))(...)end
function d.heir()d.s={none=p(2)==1 or nil,wait=k()+500}end
local dM={{'2iF','2iF'},{'2iG','2iG'},{'2iH','2iH'}}
local function ap(...)return(e.F[20017]or e.cold(20017,function()return dM,c,Y,d,C,y,a,B,D,k end))(...)end
local bz=a.Story.epitaphLine
function a.Story.epitaphLine()local n,b=bz(),d.s;if not b.k then return n end
local w=c(-11031)..y(Y[b.k][1])..(b.fin and b.fin>=2 and c(-11032)or c(-11033))return n and n..' '..w or w
end
a.Tale.menu(function()local b=d.s;if b.k then return c(-11034)..a.lower(y(Y[b.k][1]))..(b.fin and''or' · '..D(3,b.n)..'/3'),function()d.say=nil;a.screen='secret'end end end)
e.reg('secret',{reset=function()d.s,d.say={wait=40+p(120)},nil end,week_end=ab,extra=function()return{s=d.s}end,setExtra=function(u)d.s,d.say=u.s or{wait=k()+60},nil end,screens={secret=ap},})
end
do
local a=e.V
local B,D,s,I,F=e.math.fl,e.math.min,e.math.max,e.math.round,e.math.clamp
local c=a.L
local q,Q,C,W,J,m=a.World,a.EduLaw,a.Scene,a.Politics,a.Hero,a.Tale
local p,Z=C.dice,m.page
local function y(t)return c(t[1],t[2])end
local function k()return a.elapsed or 0 end
local d={s={did={},due={}}};a.Fork=d
local function e8(g,r,n)local v=d.s.due;v[#v+1]={k=g,d=k()+r*365+p(700),n=n.n,f=n.f and true or false}end
local function aX(o,h)local f=a.person;f.stats[o]=F((f.stats[o]or 5)+h,1,10)end
local function fu(b)a.Past.add(b,true)end
C.later('fk_fire:? fk_fire1:? fk_fire2:? fk_sign:? fk_sign1:? fk_sign2:? fk_med:? fk_med1:? fk_med2:? fk_card:? fk_card1:? fk_card2:? fk_door:? fk_door1:? fk_door2:?',211,function()return J,m,c,W,a,q,p,e8,fu,s,D,Z,aX end)
local function ga(g)return function()d.s.w={k=g,y=a.year+20,b=a.year,c=a.person.cash};return{'2k4','2k4'}end end
C.later('le_write:? le_yes:? le_no:?',212,function()return c,d,a,Z,ga end)
local dE={rich={'2k6','2k6'},love={'2k7','2k7'},road={'2k8','2k8'},pure={'2k9','2k9'}}function d.kept(...)return(e.F[20018]or e.cold(20018,function()return a end))(...)end
local cM={'fk_fire','fk_sign','fk_med','fk_card','fk_door'}d.FORKS=cM
local function ab(f)local b=d.s
if not f.alive then return end
local aI=J.age(f)if not m.free(24)then return end
if not b.w and not b.wrote and aI>=16 and aI<=34 and k()>=60 and p(8)==1 then if m.push('le_write',{})then b.wrote=1 end;return end
if b.w and a.year>=b.w.y then local N=b.w;b.w,b.w0=nil,N;m.push(d.kept(N)and'le_yes'or'le_no',{m=y(dE[N.k])});return end
for o,i in ipairs(b.due)do if k()>=i.d then
local t=m.part(0.05,60,4000);if m.push(i.k,{n=i.n,f=i.f,v=t,m=a.dollars(t)})then table.remove(b.due,o)end;return
end end
local h=0;for K in pairs(b.did)do h=h+1 end
if h<3 and aI>=19 and aI<=62 and k()-(b.fd or-2000)>=2200 and k()>=400 and p(20)==1 then
local A={}for K,g in ipairs(cM)do if not b.did[g]and not((g=='fk_fire'or g=='fk_card')and f.cash<60)then A[#A+1]=g end end
local g=A[1]and A[p(#A)];if not g then return end
local t=g=='fk_fire'and s(40,B(f.cash*0.7))or g=='fk_card'and s(30,B(f.cash*0.6))or g=='fk_sign'and m.part(0.6,200,15000)or m.part(0.15,80,3000)local n,E=a.Foe.somebody(nil,p(2)==1)if m.push(g,{n=n,f=E and true or false,v=t,m=a.dollars(t)})then b.did[g],b.fd=a.year,k()end
end
end
function d.heir()d.s={did={},due={}}end
e.reg('fork',{reset=function()d.s={did={},due={}}end,week_end=ab,extra=function()return{s=d.s}end,setExtra=function(u)local b=u.s or{};b.did,b.due=b.did or{},b.due or{};d.s=b end,})
end
do
local a=e.V
local B,D,s,I,F=e.math.fl,e.math.min,e.math.max,e.math.round,e.math.clamp
local c=a.L
local q,Q,C,W,J,m=a.World,a.EduLaw,a.Scene,a.Politics,a.Hero,a.Tale
local p,Z=C.dice,m.page
local function y(t)return c(t[1],t[2])end
local function k()return a.elapsed or 0 end
local d={s={}};a.Opus=d
local Y={{id='book',c={15,13},t={'2kM','2kM'},x={'2kN','2kN'},
s={{'2kO','2kO'},{'2kP','2kP'},{'2kQ','2kQ'},{'2kR','2kR'},{'2kS','2kS'}}},
{id='clock',c={7,3},t={'2kT','2kT'},x={'2kU','2kU'},
s={{'2kV','2kV'},{'2kW','2kW'},{'2kX','2kX'},{'2kY','2kY'},{'2kZ','2kZ'}}},{id='cure',c={12,13},t={'2ka','2ka'},x={'2kb','2kb'},
s={{'2kc','2kc'},{'2kd','2kd'},{'2ke','2ke'},{'2kf','2kf'},{'2kg','2kg'}}},
{id='bridge',c={21,4},t={'2kh','2kh'},x={'2ki','2ki'},
s={{'2kj','2kj'},{'2kk','2kk'},{'2kl','2kl'},{'2km','2km'},{'2kn','2kn'}}},{id='song',c={25,23},t={'2ko','2ko'},x={'2kp','2kp'},
s={{'2kq','2kq'},{'2kr','2kr'},{'2ks','2ks'},{'2kt','2kt'},{'2ML','2ML'}}},{id='tree',c={8,20},t={'2ku','2ku'},x={'2kv','2kv'},
s={{'2kw','2kw'},{'2ND','2ND'},{'2Pq','2Pq'},{'2kx','2kx'},{'2ky','2ky'}}},}d.LIST=Y
local function bi()return Y[d.s.k or 0]end
local function aR(v)local f=a.person;return s(J.craftLevel(f,v.c[1]),B(J.craftLevel(f,v.c[2])*0.8))end
d.skill=aR
local aN=35
local function cz(h)d.s.q=F((d.s.q or 40)+h,0,100);return h>0 and c(-11197)or h<0 and c(-11198)or''end
C.later('op_doubt:? op_fire:? op_rival:? op_money:?',213,function()return m,c,d,a,q,p,s,Z,cz end)
local cT={book={{'2lV','2lV'},{'2lW','2lW'},{'2lX','2lX'}},
clock={{'2lY','2lY'},{'2lZ','2lZ'},{'2la','2la'}},
cure={{'2lb','2lb'},{'2lc','2lc'},{'2ld','2ld'}},
bridge={{'2le','2le'},{'2lf','2lf'},{'2lg','2lg'}},
song={{'2lh','2lh'},{'2li','2li'},{'2lj','2lj'}},
tree={{'2lk','2lk'},{'2ll','2ll'},{'2lm','2lm'}},
}C.later('op_last:?',214,function()return d,Z end)function d.finish(...)return(e.F[20019]or e.cold(20019,function()return c,d,W,cT,y,a,q,F,bi,p,B,aR end))(...)end
local function dq()local b=d.s;return b.k and not b.fin and not b.turn and k()-(b.did or-99)>=7 end
function d.start(o)local v=Y[o];if d.s.k and not d.s.fin then return false end
if aR(v)<aN then a.err=c(-11257)..aN..c(-11258)..aR(v)..'.';return false end
return e.tx(function()local an=d.s;d.s={k=o,st=1,pr=0,q=38+B(aR(v)/8),since=k(),inc=an.inc,left=an.left};a.log(c(-11259),y(v.t)..'. '..y(v.s[1])..'.');a.Past.add(c(-11260)..y(v.t)..'.');return true end)
end
local function aL(v)return 42+B(aR(v)*0.45)end
local function dx(h,j)local b,v=d.s,bi();b.did=k();b.pr=b.pr+h;if j<0 or b.q<aL(v)then cz(D(j,j<0 and j or aL(v)-b.q))end
J.gainCraft(a.person,v.c[1],1)if b.pr>=100 then b.pr=100;b.turn=k()+1 end
end
function d.work(...)return(e.F[20020]or e.cold(20020,function()return e,m,c,Q,d,a,bi,p,B,D,k,cz,dq,aR,dx end))(...)end
function d.fee()return m.part(0.02,6,400)end
local d9={'op_doubt','op_fire','op_rival','op_money'}local function ab(f,aA)local b=d.s;if not f.alive then return end
if(b.left or 0)>0 then b.left=b.left-1;f.cash=f.cash+(b.inc or 0)end
local v=bi();if not v or b.fin then return end
if b.auto and dq()and(Q.prisonDays or 0)==0 and q.S(a.hero)and f.energy>=45 then f.energy=f.energy-10;dx(4+B(aR(v)/40),p(3)==1 and 1 or 0)end
if b.turn and k()>=b.turn and(b.st==5 and not C.q[1]and q.S(a.hero)and(Q.prisonDays or 0)==0 or m.free(14))then
local t=b.st==4 and m.part(0.5,250,20000)or m.part(0.05,15,1500);local h,E=a.Foe.somebody(nil,p(2)==1)local g=b.st==5 and'op_last'or d9[b.st]if m.push(g,{n=h,f=E and true or false,m=y(v.t),v=t,s2=a.dollars(t)})then if b.st<5 then b.st=b.st+1;b.pr=0;b.turn=nil;a.log(c(-11259),y(v.s[b.st])..'.')end end
end
end
function d.heir()local b=d.s;d.s={inc=b.inc,left=b.left}end
local function cv(...)return(e.F[20021]or e.cold(20021,function()return J,c,Y,d,aN,y,a,aR end))(...)end
local function ap(...)return(e.F[20022]or e.cold(20022,function()return e,c,d,cT,y,a,F,bi,B,s,k,cv end))(...)end
m.menu(function()local b,v=d.s,bi()return v and c(-11282)..a.lower(y(v.t))..(b.fin and''or' · '..b.st..'/5')or c(-11283),function()d.say=nil;a.screen='opus'end end)
e.reg('opus',{reset=function()d.s,d.say={},nil end,week_end=ab,extra=function()return{s=d.s}end,setExtra=function(u)d.s,d.say=u.s or{},nil end,screens={opus=ap},})
end
do
local a=e.V
local B,D,s,I,F=e.math.fl,e.math.min,e.math.max,e.math.round,e.math.clamp
local c=a.L
local q,Q,C,W,J,m,ae=a.World,a.EduLaw,a.Scene,a.Politics,a.Hero,a.Tale,a.Store
local p=C.dice
local function y(t)return c(t[1],t[2])end
local function k()return a.elapsed or 0 end
local Y={{id='zero',t={'2mK','2mK'},x={'2mL','2mL'},go=function(f)f.cash=0 end,f=function(f,n)if f.cash>=3000 then return true end;if k()-n.d>1826 then return false end end},
{id='pure',t={'2mM','2mM'},x={'2mN','2mN'},f=function(K,n)if Q.legalCase or(Q.prisonDays or 0)>0 or(a.Street and a.Street.get().jobs or 0)>n.j then return false end;if k()-n.d>=7305 then return true end end},
{id='home',t={'2mO','2mO'},x={'2mP','2mP'},f=function(K,n)if q.S(a.hero)~=n.c then return false end;if k()-n.d>=5479 then return true end end},
{id='road',t={'2mQ','2mQ'},x={'2mR','2mR'},f=function(K,n)if#a.Know.visitedCityIds()>=D(12,n.n)then return true end;if k()-n.d>3652 then return false end end},
{id='kids',t={'2mS','2mS'},x={'2mT','2mT'},f=function(f)if#a.Family.kids>=4 then return true end;if J.age(f)>60 then return false end end},{id='mayor',t={'2mU','2mU'},x={'2mV','2mV'},f=function(f)if W.mayorCid>0 then return true end;if J.age(f)>=36 then return false end end},
{id='free',t={'2mW','2mW'},x={'2mX','2mX'},f=function(K,n)if a.Jobs.current then return false end;if k()-n.d>=4383 then return true end end},{id='ace',t={'2mY','2mY'},x={'2mZ','2mZ'},f=function(f)for g,t in pairs(f.crafts or{})do if g~=24 and t>=100 then return true end end;if J.age(f)>70 then return false end end},
{id='rich',t={'2ma','2ma'},x={'2mb','2mb'},f=function(f)if f.cash>=250000 then return true end end},{id='old',t={'2mc','2mc'},x={'2md','2md'},f=function(f)if J.age(f)>=85 then return true end end},
}local d={s={}};a.Dare=d
d.LIST=Y
function d.stars()if not d.st then d.st=ae.kept('dares')end;return d.st end
function d.open()return not d.s.k and k()<=90 and#(a.Clan and a.Clan.s.heads or{})==0 end
function d.take(o)local v=Y[o];if not d.open()then return false end
return e.tx(function()local h=0;for K,G in ipairs(q.Cities())do if not G.ghost then h=h+1 end end
d.s={k=o,d=k(),c=q.S(a.hero),j=a.Street and a.Street.get().jobs or 0,n=s(3,h-1)}if v.go then v.go(a.person)end
a.log(c(-11304),y(v.t)..'. '..y(v.x));return true
end)end
local function fB(bc)local b=d.s;local v=Y[b.k];b.st=bc and 2 or 1
if bc then
local ay=d.stars();local fy=not ay[v.id];ay[v.id]=(ay[v.id]or 0)+1;ae.keep('dares',ay);if fy and a.Odds then a.Odds.xp(60)end
a.Past.add(c(-11305)..y(v.t)..'.',true);a.log(c(-11304),y(v.t)..c(-11306));W.addFame(q.S(a.hero)or 1,8)
else a.log(c(-11304),y(v.t)..c(-11307))end
end
local function bL(aA)local b,f=d.s,a.person;if not b.k or b.st or not f.alive then return end
local x=Y[b.k].f(f,b);if x==nil then return end
fB(x);if aA then aA.stopReason=x and c(-11308)..y(Y[b.k].t)or c(-11309)end
end
d.check=bL
function d.heir()d.s={}end
local function dw(u,r,x,bS)
local ao={}for o=0,10 do local n=-math.pi/2+o*math.pi/5;local j=o%2==0 and x or x*0.42;ao[#ao+1]=u+j*math.cos(n);ao[#ao+1]=r+j*math.sin(n)end
if bS then for g=1,#ao-2,2 do for l=0,3 do local E=l/4;a.line(u+(ao[g]-u)*(1-E),r+(ao[g+1]-r)*(1-E),u+(ao[g+2]-u)*(1-E),r+(ao[g+3]-r)*(1-E))end end
else for g=1,#ao-2,2 do a.line(ao[g],ao[g+1],ao[g+2],ao[g+3])end end
end
local function eB(...)return(e.F[20023]or e.cold(20023,function()return c,Y,d,y,a,dw end))(...)end
local dS={mayor={{'2ms','2ms'},{'2mt','2mt'}},opus={{'2mu','2mu'},{'2mv','2mv'}},
rich={{'2mw','2mw'},{'2mx','2mx'}},crook={{'2my','2my'},{'2mz','2mz'}},star={{'2m+','2m+'},{'2m-','2m-'}},
poor={{'2n0','2n0'},{'2n1','2n1'}},plain={{'2n2','2n2'},{'2n3','2n3'}},
}local d0={mayor={'2n4','2n4'},opus={'2n5','2n5'},
rich={'2n6','2n6'},crook={'2n7','2n7'},
star={'2n8','2n8'},poor={'2n9','2n9'},
plain={'2nA','2nA'},}local af={};a.Obit=af
function af.score(...)return(e.F[20024]or e.cold(20024,function()return J,d,a,F,B,s,D end))(...)end
function af.came()
local h=1;for K,z in ipairs(a.Know.contacts)do if(z.trust or 0)>=30 then h=h+1 end end
local E=q.S(a.hero)and W.getFame(q.S(a.hero))or 0
return h+#a.Family.kids+(a.Family.p and 1 or 0)+(a.Pal and a.Pal.alive()and 1 or 0)+s(0,E)*4+(a.Foe and a.Foe.e and 1 or 0)end
local ea={{85,{'2nB','2nB'}},{65,{'2nC','2nC'}},{45,{'2nD','2nD'}},{25,{'2nE','2nE'}},{0,{'2nF','2nF'}}}
function af.verdict(h)for K,t in ipairs(ea)do if h>=t[1]then return y(t[2])end end end
local function f6(...)return(e.F[20025]or e.cold(20025,function()return c,y,a end))(...)end
local function ap(...)return(e.F[20026]or e.cold(20026,function()return dS,J,c,Y,Q,d,af,d0,y,a,q,B,s,dw,f6 end))(...)end
m.menu(function()local b=d.s;return b.k and c(-11359)..a.lower(y(Y[b.k].t))..(b.st==2 and c(-11360)or b.st==1 and c(-11361)or'')or c(-11310),a.go('dares')end)
e.reg('obit',{reset=function()d.s,d.st={},nil end,week_end=function(K,aA)bL(aA)end,extra=function()return{s=d.s}end,setExtra=function(u)d.s=u.s or{}end,deal_cards=function(ag)if d.open()then table.insert(ag,D(#ag+1,3),{c(-11362),a.go('dares')})end end,
screens={obit=ap,dares=eB},})
end
do
local a=e.V
local B,D,s,I,F=e.math.fl,e.math.min,e.math.max,e.math.round,e.math.clamp
local c=a.L
local q,Q,C,W,J,m,af=a.World,a.EduLaw,a.Scene,a.Politics,a.Hero,a.Tale,a.Odds
local p,Z=C.dice,m.page
local function y(t)return c(t[1],t[2])end
local function k()return a.elapsed or 0 end
local d={s={crew={},plan={}}};a.Heist=d
local br={{'2nZ','2nZ'},{'2na','2na'},{'2nb','2nb'},{'2nc','2nc'}}local bI={{{'2nd','2nd'}},{{'2ne','2ne'}},{{'2nf','2nf'}},{{'2ng','2ng'}},
{{'2nh','2nh'}},{{'2ni','2ni'}},{{'2nj','2nj'}},{{'2nk','2nk'}},}local bf={{{'2nl','2nl'},1,3},{{'2nm','2nm'},2,5},{{'2nn','2nn'},3,1}}
local Y={{id='train',t={'2no','2no'},x={'2np','2np'},loot=7000,base=46,gear=400,
a={{'2nq','2nq'},{'2nr','2nr'},{'1oL','1oL'}}},{id='casino',t={'2ns','2ns'},x={'2nt','2nt'},loot=11000,base=40,gear=900,
a={{'2nu','2nu'},{'2nv','2nv'},{'1TL','1TL'}}},{id='museum',t={'2nw','2nw'},x={'2nx','2nx'},loot=17000,base=33,gear=1500,
a={{'2ny','2ny'},{'2nz','2nz'},{'2n+','2n+'}}},{id='mint',t={'2n-','2n-'},x={'2o0','2o0'},loot=32000,base=22,gear=3500,
a={{'2o1','2o1'},{'2o2','2o2'},{'2o3','2o3'}}},}d.LIST,d.ROLE,d.WAY,d.QUIRK=Y,br,bf,bI
local function db(f,h)f.health=s(6,f.health-h)end
local function ar()return Y[d.s.k or 0]end
local function a9(G)return D(q.Cities()[G]and q.Cities()[G].class or 1,5)end
function d.able()return J.age(a.person)>=18 and k()-(d.s.last or-9999)>=1800 end
function d.close(fi)local b=d.s;d.s={open=b.open,n=b.n,last=fi and k()or b.last,due=b.due,crew={},plan={}}end
function d.chance(aF,N)local b,v=d.s,ar();if not v then return 50 end
local j=bf[N];local a4=b.crew[j[2]];local fQ={{k=j[3],w=2},{a4 and(a4.s-5)*3 or-18,a4 and{'2o4','2o4'}or{'2o5','2o5'}},{(b.sc or 0)/7,{'2o6','2o6'}},{b.plan[aF]==N and 6 or-6,b.plan[aF]==N and{'2o7','2o7'}or{'2o8','2o8'}},
{-(b.al or 0)*9,{'1d6','1d6'}},{(aF*7+N*5+(b.seed or 0))%3*8-8,{'2o9','2o9'}}}return af.calc(v.base,fQ,8,90)end
local dQ={{{'2oA','2oA'},{'2oB','2oB'},{'2oC','2oC'}},
{{'2oD','2oD'},{'2oE','2oE'},{'2oF','2oF'}},
{{'2oG','2oG'},{'2oH','2oH'},{'2oI','2oI'}},
}local dF={{{'2oJ','2oJ'},{'2oK','2oK'}},
{{'2oL','2oL'},{'2oM','2oM'}},
{{'2oN','2oN'},{'2oO','2oO'}},
}local function aF(o,N)return function()local b=d.s;if not ar()then return{'2oP','2oP'}end
local ah=p(100)<=d.chance(o,N);local a4=b.crew[bf[N][2]]local aE=y(ah and dQ[N][p(3)]or dF[N][p(2)])if ah then b.won=(b.won or 0)+1 else b.al=(b.al or 0)+(N==3 and 2 or 1);if a4 and p(2)==1 then aE=aE..' '..a4.n..': '..y(bI[a4.q][1])..'.'end end
b.act=o+1
if o<3 then d.next('he_'..ar().id..(o+1))elseif(b.al or 0)>=1 then d.next('he_run')else d.next('he_split')end
return aE
end end
local function f9(o,n,w,z,cn)return{{n,aF(o,1),cn},{w,aF(o,2),cn},{z,aF(o,3),cn}}end
local dP={stress=4,energy=-5}
C.later('he_train1:? he_train2:? he_train3:? he_casino1:? he_casino2:? he_casino3:? he_museum1:? he_museum2:? he_museum3:? he_mint1:? he_mint2:? he_mint3:?',215,function()return dP,Z,f9 end)
local function c1(f)local b=d.s;local v=ar()or Y[1]m.case({'2pD','2pD'},500,({1300,1700,2000,2900})[b.k or 1]);if Q.legalCase then Q.legalCase.dueDay=k()+4 end
f.stress=D(100,(f.stress or 0)+25);a.Past.add(c(-11470)..y(v.t)..'.',true);d.close(true)
end
local function fe(aO,aV,cY)return function(f)local b=d.s;if not ar()then return{'2pF','2pF'}end
local bP=b.crew[4];local h=F(aO+af.s(3)*2+af.s(2)*2+(bP and bP.s*4 or 0)-(b.al or 1)*8-(b.k or 1)*4,8,85)
if p(100)<=h then b.keep=aV;d.next('he_split');return bP and c(-11472)..bP.n..c(-11473)or{'2pI','2pI'}end
if cY then db(f,cY)end
c1(f);return{'2pJ','2pJ'}end end
C.later('he_run:?',216,function()return c,Y,d,af,a,q,c1,p,B,fe,k,Z end)
function d.take()local b,v=d.s,ar();return v and I(v.loot*(0.4+0.2*(b.won or 0))*(b.keep or 1)/100)*100 or 0 end
local function bw(...)return(e.F[20027]or e.cold(20027,function()return c,Y,d,af,y,a,q,p,B,D,k,ar end))(...)end
C.later('he_split:? he_loud:? he_cop:? he_back:? he_rage:? he_call:?',217,function()return m,c,d,af,a,p,bw,B,db,D,k,Z end)
function d.next(g)local b=d.s;b.at=g;b.atd=k();return d.show()end
function d.show()local b=d.s;local n={c=q.S(a.hero)or b.cid or 1}if b.at=='he_split'then n.v=d.take();n.m,n.s2=a.dollars(n.v),tostring(b.cut or 40)end
if C.push(b.at,n)then b.at=nil;a.screen='scene';return true end
end
local function am()local b=d.s;if(Q.prisonDays or 0)>0 or q.S(a.hero)~=b.cid then a.err=c(-11539)..q.title(q.Cities()[b.cid or 1])..'.';return false end;return true end
function d.start(g)local v,z=Y[g],q.S(a.hero);if not z or(Q.prisonDays or 0)>0 or not d.able()or d.s.k then return false end
if g>=3 and a9(z)<3 or g==2 and a9(z)<2 then a.err=c(-11540);return false end
return e.tx(function()local b=d.s;b.k,b.cid,b.crew,b.plan,b.sc,b.cut,b.al,b.won,b.seed,b.since=g,z,{},{},0,40,0,0,p(97),k();d.cand=nil;a.log(c(-11541),y(v.t));return true end)
end
function d.cut(h)local b=d.s;b.cut=F((b.cut or 40)+h,b.low or 10,80);if h<0 and b.low and b.cut<=b.low then a.err=c(-11542)end end
function d.hire(...)return(e.F[20028]or e.cold(20028,function()return e,c,d,af,bI,y,a,F,p,B,am,s,k end))(...)end
function d.fire(x)local b=d.s;if b.crew[x]then e.tx(function()d.say=b.crew[x].n..c(-11550);b.crew[x]=nil;return true end)end end
function d.scout(...)return(e.F[20029]or e.cold(20029,function()return e,c,d,af,y,a,q,p,B,am,s,D,k end))(...)end
function d.way(o)local b=d.s;b.plan[o]=(b.plan[o]or 0)%3+1 end
function d.ready()local b=d.s;local h=0;for K in pairs(b.crew)do h=h+1 end;return b.k and h>=3 and b.plan[1]and b.plan[2]and b.plan[3]and true or false,h end
function d.go()local b,v,f=d.s,ar(),a.person;if not v or not am()then return false end
if not d.ready()then a.err=c(-11556);return false end
if f.energy<35 then a.err=c(-11557);return false end
if m.need(f,v.gear)or not a.Week.spend(240)then return false end
return e.tx(function()f.cash=f.cash-v.gear;b.act,b.al,b.won,b.keep,b.hero=1,0,0,nil,nil;return d.next('he_'..v.id.. 1)end)end
local function ab(f)local b=d.s;if not f.alive then return end
if b.at and not C.q[1]and q.S(a.hero)and(Q.prisonDays or 0)==0 then d.show();return end
if b.k and(b.act or 0)>0 and not b.at and not C.q[1]then d.close(true);return end
local i=b.due;if i and k()>=i.d and(m.free(10))then if m.push(i.k,{n=i.n,f=i.f,v=i.v,m=a.dollars(i.v)})then b.due=nil;b.who=i.n end;return end
if b.k and k()-b.since>540 then a.log(c(-11541),c(-11558));d.close();return end
local ay=a.Street and a.Street.get()if not b.open and not b.asked and J.age(f)>=20 and f.cash>=300 and m.free(40)and p(((ay and ay.jobs or 0)>=3)and 12 or 160)==1 then b.asked=1;local h,E=a.Foe.somebody(nil,p(2)==1);m.push('he_call',{n=h,f=E and true or false})end
end
function d.heir()d.s={crew={},plan={}}end
local function cg()a.header(c(-11541),c(-11559))local r=a.wrap(d.able()and c(-11560)..c(-11561)or c(-11562),80,444,24)+10
for o,v in ipairs(Y)do
if d.able()then a.btn(8,r,464,118,'',function()if d.start(o)then d.say=nil end end)else a.card(8,r,464,118)end
a.bold(20,r+8,y(v.t),440,22);a.wrapAt(y(v.x),20,r+38,440,22,2);a.text(20,r+90,c(-11563)..a.dollars(v.loot)..c(-11564)..a.dollars(v.gear),440,17);r=r+126
end
a.bottom(a.go('deals'))end
local function ap(...)return(e.F[20030]or e.cold(20030,function()return c,d,bI,br,y,a,q,bf,cg,B,ar end))(...)end
e.reg('heist',{reset=function()d.s,d.say={crew={},plan={}},nil end,week_end=ab,extra=function()return{s=d.s}end,setExtra=function(u)local b=u.s or{};b.crew,b.plan=b.crew or{},b.plan or{};d.s,d.say=b,nil end,
deal_cards=function(ag)local b=d.s;local ay=a.Street and a.Street.get()if b.k or b.open or ay and(ay.jobs or 0)>=5 then ag[#ag+1]={b.k and c(-11586)..a.lower(y(ar().t))or c(-11541),function()d.say=nil;a.screen='heist'end}end end,
screens={heist=ap},})
end
do
local a=e.V
local B,D,s,I,F=e.math.fl,e.math.min,e.math.max,e.math.round,e.math.clamp
local c=a.L
local q,Q,C,W,J,m,af=a.World,a.EduLaw,a.Scene,a.Politics,a.Hero,a.Tale,a.Odds
local p,Z=C.dice,m.page
local function y(t)return c(t[1],t[2])end
local function k()return a.elapsed or 0 end
local d={s={done={}}};a.Riddle=d
local aM={{id='bell',t={'2r3','2r3'},x={'2r4','2r4'},
p={{'2r5','2r5'},{'2r6','2r6'},{'2r7','2r7'},{'2r8','2r8'},{'2r9','2r9'}},e={'2rA','2rA'}},
{id='statue',t={'2rB','2rB'},x={'2rC','2rC'},p={{'2rD','2rD'},{'2rE','2rE'},{'2rF','2rF'},{'2rG','2rG'},{'2rH','2rH'}},
e={'2rI','2rI'}},
{id='pies',t={'2rJ','2rJ'},x={'2rK','2rK'},
p={{'2rL','2rL'},{'2rM','2rM'},{'2rN','2rN'},{'2rO','2rO'},{'2rP','2rP'}},e={'2rQ','2rQ'}},
{id='mill',t={'2rR','2rR'},x={'2rS','2rS'},
p={{'2rT','2rT'},{'2rU','2rU'},{'2rV','2rV'},{'2rW','2rW'},{'2rX','2rX'}},e={'2rY','2rY'}},
{id='post',t={'2rZ','2rZ'},x={'2ra','2ra'},
p={{'2rb','2rb'},{'2rc','2rc'},{'2rd','2rd'},{'2re','2re'},{'2rf','2rf'}},e={'2rg','2rg'}},
{id='goat',t={'2rh','2rh'},x={'2ri','2ri'},
p={{'2rj','2rj'},{'2rk','2rk'},{'2rl','2rl'},{'2rm','2rm'},{'2rn','2rn'}},e={'2ro','2ro'}},
}local b3={{{'2rp','2rp'},{'2rq','2rq'},{'2rr','2rr'},{'2rs','2rs'},{'2rt','2rt'},{'2ru','2ru'}},
{{'2rv','2rv'},{'2rw','2rw'},{'2rx','2rx'},{'2ry','2ry'},{'2rz','2rz'},{'2r+','2r+'}},
{{'2r-','2r-'},{'2s0','2s0'},{'2s1','2s1'},{'2s2','2s2'},{'2s3','2s3'},{'2s4','2s4'}},
{{'2s5','2s5'},{'2s6','2s6'},{'2s7','2s7'},{'2s8','2s8'},{'2s9','2s9'},{'2sA','2sA'}},
{{'2sB','2sB'},{'2sC','2sC'},{'2sD','2sD'},{'2sE','2sE'},{'2sF','2sF'},{'2sG','2sG'}},
{{'2sH','2sH'},{'2sI','2sI'},{'2sJ','2sJ'},{'2sK','2sK'},{'2sL','2sL'},{'2sM','2sM'}},
}d.CASES,d.ATTR=aM,b3
local br={{'2sN','2sN'},{'2sO','2sO'},{'2sP','2sP'},{'2sQ','2sQ'},{'2sR','2sR'},{'2sS','2sS'},{'2sT','2sT'},{'2sU','2sU'},{'2sV','2sV'},{'2sW','2sW'}}
local b4={{'2sX','2sX'},{'2sY','2sY'},{'2sZ','2sZ'},{'2sa','2sa'},{'2sb','2sb'}}
C.later('rd_call:?',218,function()return d,k,Z end)function d.fits(o,bk)local b=d.s;local j=b.who[o];local bW=0
for g,z in ipairs(b.cl)do if not bk or z[3]then if j.a[z[1]]~=z[2]then if g<=3 then return false end;bW=bW+1 end end end
return bW<=1 and(bk or bW==1)end
function d.open(...)return(e.F[20031]or e.cold(20031,function()return aM,b4,c,d,br,y,a,q,p,k end))(...)end
local function am()if(Q.prisonDays or 0)>0 or q.S(a.hero)~=d.s.c then a.err=c(-11691)..q.title(q.Cities()[d.s.c or 1])..'.';return false end;return true end
function d.talk(o)local b=d.s;local j=b.k and b.who[o];if not j or not am()or(j.met or 0)>=2 or not a.Week.spend(30)then return false end
return e.tx(function()j.met=(j.met or 0)+(af.s(5)>=7 and 2 or 1);j.met=D(2,j.met);b.say=j.n..': '..C.say(b4[(j.h+j.met)%#b4+1],j);return true end)
end
function d.look(o)local b=d.s;local z=b.k and b.cl[o];if not z or z[3]or not am()or not a.Week.spend(45)then return false end
return e.tx(function()z[3]=1;b.say=nil;return true end)end
function d.clue(o)local z=d.s.cl[o];return y(b3[d.s.at[z[1]]][(o<=3 and 3 or 5)+1-z[2]])end
function d.trait(j,l)return y(b3[d.s.at[l]][2-j.a[l]])end
function d.accuse(...)return(e.F[21001]or e.cold(21001,function()return e,aM,c,d,af,W,C,y,a,q,p,am,D,k end))(...)end
local function ab(f)local b=d.s;if not f.alive then return end
if b.k and k()>b.by then b.done[aM[b.k].id]=1;b.last=k();a.log(c(-11690),c(-11697)..a.lower(y(aM[b.k].t))..'.');b.k,b.fin=nil,nil;return end
if b.k or k()<90 or k()-(b.last or-999)<300 or not m.free(24)or p(14)>1 then return end
local A={};for o,z in ipairs(aM)do if not b.done[z.id]then A[#A+1]=o end end
if A[1]then local g=A[p(#A)];b.last=k();m.push('rd_call',{k=g,m=y(aM[g].t)})end
end
function d.heir()local b=d.s;if not b.k then b.done,b.fin={},nil end end
local function ap(...)return(e.F[21002]or e.cold(21002,function()return aM,c,d,br,y,a,q,s,k end))(...)end
e.reg('riddle',{reset=function()d.s={done={}}end,week_end=ab,
extra=function()return{s=d.s}end,setExtra=function(u)local b=u.s or{};b.done=b.done or{};d.s=b end,deal_cards=function(ag)local b=d.s;if b.k then ag[#ag+1]={c(-11709)..a.lower(y(aM[b.k].t)),function()a.filter=1;a.screen='riddle'end}end end,
screens={riddle=ap},})
end
do
local a=e.V
local B,D,s,I,F=e.math.fl,e.math.min,e.math.max,e.math.round,e.math.clamp
local c=a.L
local q,Q,C,W,J,m,af,bD=a.World,a.EduLaw,a.Scene,a.Politics,a.Hero,a.Tale,a.Odds,a.Events
local p,Z=C.dice,m.page
local function y(t)return c(t[1],t[2])end
local function k()return a.elapsed or 0 end
local d={s={done={}}};a.Era=d
local Y={{id='steam',y=1900,t={'2s+','2s+'},r={{'2s-','2s-'},{'2t0','2t0'},{'2t1','2t1'}},food=0.9,pts={caught=-4}},
{id='jazz',y=1920,t={'2t2','2t2'},r={{'2t3','2t3'},{'2t4','2t4'},{'2t5','2t5'}},econ=4,biz=1.08,dark=1.5,pts={caught=4,talk=2},wk={mood=1}},
{id='bust',y=1930,t={'2t6','2t6'},r={{'2t7','2t7'},{'2t8','2t8'},{'2t9','2t9'}},econ=-8,goods=0.85,biz=0.88,pts={prey=15,scare=2}},
{id='ration',y=1939,t={'2tA','2tA'},r={{'2tB','2tB'},{'2tC','2tC'},{'2tD','2tD'}},econ=-4,food=1.3,goods=1.15,dark=1.3,pts={sneak=6,talk=-3},wk={stress=1}},
{id='build',y=1946,t={'2tE','2tE'},r={{'2tF','2tF'},{'2tG','2tG'},{'2tH','2tH'}},econ=7,biz=1.1,pts={talk=4,prey=-10}},
{id='space',y=1958,t={'2tI','2tI'},r={{'2tJ','2tJ'},{'2tK','2tK'},{'2tL','2tL'}},econ=5,biz=1.06,pts={caught=3},wk={mood=1}},
{id='queue',y=1973,t={'2tM','2tM'},r={{'2tN','2tN'},{'2tO','2tO'},{'2tP','2tP'}},econ=-4,goods=1.2,biz=0.94,dark=1.25,pts={talk=5},wk={stress=1}},
{id='boom',y=1983,t={'2tQ','2tQ'},r={{'2tR','2tR'},{'2tS','2tS'},{'2tT','2tT'}},econ=6,goods=1.1,biz=1.15,pts={scare=4},wk={stress=1}},
{id='net',y=1996,t={'2tU','2tU'},r={{'2tV','2tV'},{'2tW','2tW'},{'2tX','2tX'}},econ=3,goods=0.9,pts={caught=7,sneak=-5,prey=-15}},
}d.LIST=Y
function d.no(r)local h=1;for o,i in ipairs(Y)do if(r or a.year)>=i.y then h=o end end;return h end
function d.now()return Y[d.no()]end
local bZ,ek=bD.priceMult,bD.bizMult
function bD.priceMult(G,aj)local i=d.now();return bZ(G,aj)*(aj==1 and(i.food or 1)or aj~=2 and(i.goods or 1)or 1)end
function bD.bizMult(E)local i=d.now();return ek(E)*(E.illegal and(i.dark or 1)or not E.illegal and(i.biz or 1)or 1)end
a.Temper.more[#a.Temper.more+1]=function(aY)local i=d.now().pts;return i and i[aY]or 0 end
local cR={steam={{'2tY','2tY'}},
jazz={{'2tZ','2tZ'}},
bust={{'2ta','2ta'}},
ration={{'2tb','2tb'}},
build={{'2tc','2tc'}},
space={{'2td','2td'}},
queue={{'2te','2te'}},
boom={{'2tf','2tf'}},
net={{'2tg','2tg'}},
}local function fl(n,w,z)return{{{'2th','2th'},n,{mood=8,fame=1}},{{'2ti','2ti'},w,{stress=-10}},z}end
C.later('er_steam:? er_jazz:? er_bust:? er_ration:? er_build:? er_space:? er_queue:? er_boom:? er_net:?',219,function()return Y,cR,fl,Z end)
local cL={steam={45,2.5},jazz={55,2},bust={35,4},ration={60,1.8},build={70,1.6},space={45,2.5},queue={60,1.8},boom={40,3},net={30,5}}local function fI(aj)return function(f,n)local h=n.v or 50;if d.s.lend then return{'2t-','2t-'}end;if m.need(f,h)then return false end;f.cash=f.cash-h;d.s.lend={v=h,d=k()+200+p(300),e=aj};return{'2u0','2u0'}end end
C.later('ea_steam:? ea_jazz:? ea_bust:? ea_ration:? ea_build:? ea_space:? ea_queue:? ea_boom:? ea_net:? er_pay:? er_lost:?',220,function()return J,m,c,af,a,p,B,Z,fI end)
local function ab(f)local b=d.s;if not f.alive then return end
local g=d.no();local i=Y[g]if i.wk and(Q.prisonDays or 0)==0 and p(2)==1 then for E,h in pairs(i.wk)do f[E]=F((f[E]or 50)+h,0,100)end end
local A=b.lend
if A and k()>=A.d and m.free(0)then
local z=cL[A.e]or cL.jazz;local bc=p(100)<=z[1];local t=bc and I(A.v*z[2])or A.v
if m.push(bc and'er_pay'or'er_lost',{v=t,m=a.dollars(t),s2=y(C.defs['ea_'..A.e].t)})then b.lend=nil end;return
end
if b.e~=g then if not b.e and a.year>i.y+2 and k()<400 and p(6)>1 then return end;if m.free(7)then if m.push('er_'..i.id,{})then b.e,b.ed=g,k();a.Past.add(c(-11854)..y(i.t)..'.')end end;return end
if not b.done[i.id]and not b.lend and k()-(b.ed or 0)>240 and m.free(30)and p(30)==1 then
local h=m.part(0.12,15,8000);if m.push('ea_'..i.id,{v=h,m=a.dollars(h)})then b.done[i.id]=1 end
end
end
function d.heir()d.s.lend=nil end
local function ap(...)return(e.F[21003]or e.cold(21003,function()return c,Y,d,cR,y,a end))(...)end
m.menu(function()return c(-11860)..a.lower(y(d.now().t)),a.go('era')end)e.reg('era',{reset=function()d.s={done={}}end,week_end=ab,city_mod=function(G)local i=d.now();if i.econ then G.econMod=(G.econMod or 0)+i.econ end end,
extra=function()return{s=d.s}end,setExtra=function(u)local b=u.s or{};b.done=b.done or{};d.s=b end,screens={era=ap},})
end
do
local a=e.V
local B,D,s,I,F=e.math.fl,e.math.min,e.math.max,e.math.round,e.math.clamp
local c=a.L
local q,aq,C,J,ad,cP,m,X=a.World,a.Civic,a.Scene,a.Hero,a.Know,a.Items,a.Tale,a.Family
local p,Z=C.dice,m.page
local function y(t)return c(t[1],t[2])end
local function k()return a.elapsed or 0 end
local O={s={}};a.Kin=O
local function cp(b)local S=7;for o=1,#b do S=(S*31+b:byte(o))%100003 end;return S end
local dH={'brave','kind','merry','lone','risk','work'}local dI={brave={'2vL','2vL'},kind={'2vM','2vM'},merry={'2vN','2vN'},lone={'2vO','2vO'},risk={'2vP','2vP'},work={'2vQ','2vQ'}}
function O.mate(j)local S,aa=cp(j.n),{}for l=1,6 do aa[l]=3+B(S/(l*13+5))%6 end
return aa
end
function O.fit(g)if not g.st then
local n,w=a.person.stats or{},X.p and O.mate(X.p)local S=cp(g.n)+B(g.b or 0)%997
g.st={}for l=1,6 do g.st[l]=F(I(((n[l]or 5)+(w and w[l]or 3+B(S/(l*7+2))%5))/4+2)+B(S/(l*5+3))%4-1,2,8)end
g.ch=dH[S%6+1]end
g.up=g.up or{0,0,0,0,0,0}return g
end
function O.lift(g,l)O.fit(g);if g.st[l]<9 and(g.up[l]or 0)<3 then g.st[l],g.up[l]=g.st[l]+1,(g.up[l]or 0)+1;return true end end
function O.trait(g)O.fit(g);return y(dI[g.ch])end
local d_={{'2vR','2vR'},{'2vS','2vS'},{'2vT','2vT'},{'2vU','2vU'}}
function O.job(g)O.fit(g);return J.craftName(g.craft or({4,2,5,11,9,14})[O.best(g)])..', '..y(d_[g.r or 1])end
function O.best(g)local w=1;for l=2,6 do if g.st[l]>g.st[w]then w=l end end;return w end
local function az(h)return s(1,I(h*aq.here()))end
O.cost1=az
O.PRICE={nan=9,priv=14,board=24,tut=8,uni=180,dear=1900,gift=6000}local function dg()for K,g in ipairs(X.kids)do if not g.away and X.kidAge(g)<12 then return true end end end
function O.cost()local z,H=0,O.PRICE
if O.s.nan then z=z+az(H.nan)end
for K,g in ipairs(X.kids)do z=z+(g.sch==2 and az(H.priv)or g.sch==3 and az(H.board)or 0)+(g.tut and az(H.tut)or 0)end
return z
end
local aO=X.weekCost
function X.weekCost()local z=aO();return(z>0 and s(1,I(z*aq.here()))or 0)+O.cost()end
local function aE(g,b)a.err=g.n..': '..b end
function O.hire()if O.s.nan then e.tx(function()O.s.nan=nil end);a.err=c(-11871);return true end
if not dg()then a.err=c(-11872);return false end
if m.need(a.person,az(O.PRICE.nan)*2)then return false end
local h=a.Foe.somebody(nil,true)e.tx(function()O.s.nan={n=h,d=k()}end)a.err=h..c(-11873);return true
end
function O.school(g,b)local n=X.kidAge(g)if n<7 or n>17 then aE(g,n<7 and c(-11874)or c(-11875));return false end
if g.away then aE(g,c(-11876));return false end
local bZ=b==2 and az(O.PRICE.priv)or b==3 and az(O.PRICE.board)or 0
if bZ>0 and m.need(a.person,bZ*4)then return false end
e.tx(function()g.sch=b>1 and b or nil;g.edu=s(g.edu or 1,2)end)aE(g,b==3 and c(-11877)or b==2 and c(-11878)or c(-11879))
return true
end
function O.tutor(g)local n=X.kidAge(g)if not g.tut and(n<6 or n>18 or g.away)then aE(g,c(-11880));return false end
if not g.tut and m.need(a.person,az(O.PRICE.tut)*2)then return false end
e.tx(function()g.tut=not g.tut and 1 or nil end)aE(g,g.tut and c(-11881)or c(-11882));return true
end
function O.canUni(g)local n=X.kidAge(g);return n>=17 and n<=27 and(g.edu or 1)>=2 and(g.edu or 1)<4 and not g.uni end
function O.study(...)return(e.F[21004]or e.cold(21004,function()return e,m,c,O,a,az,D,aE end))(...)end
function O.give(g)local f=a.person;local h=m.part(0.1,10,50000)if(g.gift or-99)>k()-60 then aE(g,c(-11890));return false end
if m.need(f,h)then return false end
e.tx(function()f.cash=f.cash-h;g.cash=(g.cash or 0)+h;g.gift=k();g.bond=D(100,g.bond+7)end)aE(g,c(-11891)..a.dollars(h)..c(-11892));return true
end
local function bU(n)return X.kids[n.k or 0]or{n=n.n or'?',bond=50,st={5,5,5,5,5,5}}end
local function aK(n,h)local g=bU(n);g.bond=F((g.bond or 50)+h,0,100)end
local function aG(f,h)if m.need(f,h)then return false end;f.cash=f.cash-h;return true end
C.later('kn_nan:? kn_spoon:? kn_snob:? kn_night:? kn_gift:? kn_fight:? kn_talk:? kn_wed:? kn_grand:? kn_loan:? kn_firm:? kn_proud:? kn_share:? kn_widow:? kn_far:?',221,function()return m,ad,c,O,a,q,p,B,bU,s,D,aK,Z,aG end)
local function ax(g,o,ak)local j=X.kids[o];local n={n=j.n,f=j.f and true or false,k=o}for u,t in pairs(ak or{})do n[u]=t end
if n.v then n.m=a.dollars(n.v)end
if m.push(g,n)then O.s.last=g;return true end
end
local d1={70,200,620,2200}local function cJ(...)return(e.F[21005]or e.cold(21005,function()return X,c,O,d1,a,p,s,D,k,I end))(...)end
local function ab(f)if not f.alive then return end
local b=O.s
if b.nan and not dg()then b.nan=nil;a.log(c(-2397),c(-12002))end
for K,g in ipairs(X.kids)do
if g.sch and(X.kidAge(g)>17 or g.away)then g.sch=nil end
if g.tut and(X.kidAge(g)>18 or g.away)then g.tut=nil end
if b.nan and not g.away and g.bond<45 then g.bond=g.bond+1 end
end
if O.cost()>0 and f.cash<1 then b.bad=(b.bad or 0)+1 else b.bad=nil end
if(b.bad or 0)>=3 then b.bad,b.nan=nil,nil;for K,g in ipairs(X.kids)do g.sch,g.tut=nil,nil end;a.log(c(-2397),c(-12003))end
if b.share then local j=b.share;if m.push('kn_share',{n=j.n,f=j.f and true or false,v=s(5,B(f.cash/j.d)),m=a.dollars(s(5,B(f.cash/j.d)))})then b.share=nil end;return end
if b.hello then local j=b.hello;if m.push(j[1],{s2=j[2]})then b.hello=nil end;return end
if#X.kids==0 or not m.free(18)then return end
if b.due then local j=b.due;b.due=nil;if X.kids[j[2]]then local t=j[1]=='kn_wed'and m.part(0.08,25,20000)or m.part(0.04,15,10000);ax(j[1],j[2],{s2=j[3],v=t})end;return end
if k()<(b.next or 0)or p(3)>1 then return end
local as={}local function P(g,o,ak)if g~=b.last then as[#as+1]={g,o,ak}end end
for o,g in ipairs(X.kids)do
O.fit(g);local n=X.kidAge(g)if b.nan and n>=3 and n<12 and not g.away then P('kn_nan',o);if n<9 then P('kn_spoon',o)end end
if g.sch==2 then P('kn_snob',o,{v=az(26)})elseif g.sch==3 then P('kn_night',o)end
if n>=8 and n<=16 and not g.away then P('kn_gift',o,{v=az(20)});P('kn_fight',o);P('kn_talk',o)end
if n>=20 and g.away and not g.uni then
if f.cash>=60 then P('kn_loan',o,{v=m.part(0.12,20,30000)})end
if n>=23 and f.cash>=200 and a.Stake.room()and not g.firm then P('kn_firm',o,{v=m.part(0.3,100,60000)})end
if(g.r or 1)>=3 then P('kn_proud',o)end
end
end
local i=as[1]and as[p(#as)]if i and ax(i[1],i[2],i[3])then b.next=k()+70+p(90);if i[1]=='kn_firm'then X.kids[i[2]].firm=1 end end
end
function X.next()local aa=X.heirs()local j=X.p;if j and j.st>=2 and a.year-j.by<82 then aa[#aa+1]='sp'end
if#aa==0 then aa[1]='far'end
return aa
end
local function ci(an)local S=cp(an.name)+a.year;local E=S%2==0
return{n=X.freeName(E,S%8+1),f=E,age=18+S%12,st=O.mate({n=an.name..S}),craft=S%20+1}end
O.distant=ci
function X.continueAs(...)return(e.F[21006]or e.cold(21006,function()return e,X,cP,ad,c,O,C,a,q,F,p,ci,B,s,D,k end))(...)end
local dL={{'2xn','2xn'},{'2xo','2xo'},{'2xp','2xp'},{'2xq','2xq'}}local dR={{'2xr','2xr'},{'2xs','2xs'},{'2xp','2xp'},{'2xq','2xq'}}
function O.learning(g)if g.uni then return g.uni.k==2 and c(-12023)..g.uni.y or c(-12024)..g.uni.y end
if g.sch then return g.sch==2 and c(-12025)or c(-12026)end
return y((g.away or X.kidAge(g)>=18)and dR[g.edu or 1]or dL[g.edu or 1])end
local function fV(g,r)local fx=J.statNames()for l=1,6 do
local u,b1=16+(l-1)%2*232,r+B((l-1)/2)*26
a.text(u,b1,fx[l],136,16);a.box(u+138,b1+5,62,10);a.ink(u+140,b1+7,B(58*g.st[l]/10),6);a.bold(u+206,b1,tostring(g.st[l]),20,16)
end
return r+84
end
local function bT()local f=a.person;return f.housing~='none'and f.homeCid==q.S(a.hero)end
local function eN(...)return(e.F[21007]or e.cold(21007,function()return e,X,J,m,c,O,a,F,p,B,bT,s,D,k,fV end))(...)end
local function cv(u,r,N,fz,n,w,al)a.btn(u,r,N,66,'',al);a.text(u+6,r+10,n,N-12,18,true);a.text(u+6,r+36,w,N-12,16,true);if fz then a.box(u+4,r+4,N-8,58);a.box(u+5,r+5,N-10,56)end end
local function eZ(...)return(e.F[21008]or e.cold(21008,function()return X,c,O,a,az,cv end))(...)end
local function eE(...)return(e.F[21009]or e.cold(21009,function()return X,J,c,O,a,ci end))(...)end
local function bu(u,r,N,S,n,w,al)if al then a.card(u,r,N,S,al)else a.box(u,r,N,S)end
a.bold(u+5,r+3,n,N-10,17);if w then a.text(u+5,r+24,w,N-10,15)end
end
function O.tree(...)return(e.F[21010]or e.cold(21010,function()return X,J,c,O,a,bu,B,s,D end))(...)end
function O.lawyer()for K,g in ipairs(X.kids)do
if X.kidAge(g)>=22 and(g.craft==14 or(g.uni or(g.edu or 1)>=4)and O.fit(g).st[4]>=7)then return g end
end
end
function O.defend(at,g)if(g.bond or 50)<30 then a.err=g.n..c(-12093);g.bond=D(100,(g.bond or 50)+3);return end
e.tx(function()at.hasLawyer,at.kin=true,g.n;at.star=(g.r or 1)>=3 and 1 or nil;g.bond=D(100,(g.bond or 50)+8)end)end
e.reg('kin',{reset=function()O.s={}end,week_end=ab,year_end=function()for o,g in ipairs(X.kids)do cJ(g,o)end end,extra=function()return{s=O.s}end,setExtra=function(u)O.s=u.s or{}end,
screens={kid=eN,upbring=eZ,heir=eE},})
end
do
local a=e.V
local B,D,s,I,F=e.math.fl,e.math.min,e.math.max,e.math.round,e.math.clamp
local c=a.L
local q,aq,C,ad,m=a.World,a.Civic,a.Scene,a.Know,a.Tale
local p,Z=C.dice,m.page
local function y(t)return c(t[1],t[2])end
local function k()return a.elapsed or 0 end
local ai={s={run=0}};a.Feast=ai
local ca={[1]={{'2y+','2y+'},{'2y-','2y-'}},[2]={{'2z0','2z0'},{'2z1','2z1'}},
[4]={{'2z2','2z2'},{'2z3','2z3'}},[7]={{'2z4','2z4'},{'2z5','2z5'}},
[15]={{'2z6','2z6'},{'2z7','2z7'}},[40]={{'2z8','2z8'},{'2z9','2z9'}},
}local dK={[1]={{'2zA','2zA'},{'2zB','2zB'},{'2zC','2zC'}},
[2]={{'2zD','2zD'},{'2zE','2zE'},{'2zF','2zF'}},
[4]={{'2zG','2zG'},{'2zH','2zH'},{'2zI','2zI'}},
[7]={{'2zJ','2zJ'},{'2zK','2zK'},{'2zL','2zL'}},
[15]={{'2zM','2zM'},{'2zN','2zN'},{'2zO','2zO'}},
[40]={{'2zP','2zP'},{'2zQ','2zQ'},{'2zR','2zR'}},
}function ai.name(f)return y((ca[f]or ca[4])[1])end
function ai.joy(aD)local h=aD>=40 and 8 or aD>=15 and 6 or 4;return ai.s.run>=9 and B(h/2)or h end
C.later('fd_bread:? fd_queue:? fd_egg:? fd_cook:? fd_gout:?',222,function()return ai,m,ad,c,a,q,s,Z end)local function aJ(f,ff,bm,ay)f.satiety=F(f.satiety+ff,0,100);f.mood=F((f.mood or 60)+bm,0,100);f.stress=F((f.stress or 0)-ay,0,100)end
local cb={{'2z-','2z-'},{'2+0','2+0'},{'2+1','2+1'},{'2+2','2+2'},{'2+3','2+3'},{'2+4','2+4'}}local function bl(ep,cG)
if p(100)>ep then return''end
local E=p(2)==1;local h=a.Foe.somebody(nil,E);local x=p(#cb)if x==4 then h=a.Foe.somebody(nil,true)end
ad.addContact(h,y(cb[x]),q.S(a.hero),cG)return' '..c(-12165)..h..', '..y(cb[x])..'.'
end
local bF={{{'2+6','2+6'},{'2+7','2+7'},1,0,9999,9,90,function(f)aJ(f,65,14,14);if f.dineDay~=k()then m.fame(2);f.dineDay=k()end;return c(-12168)end},
{{'2+9','2+9'},{'2+A','2+A'},3,0,9999,60,150,function(f)aJ(f,80,22,24);m.fame(4)return({c(-12171),c(-12172),c(-12173)})[p(3)]..bl(45,38)end},
{{'2+E','2+E'},{'2+F','2+F'},3,1600,9999,45,200,function(f)aJ(f,0,16,20);a.Odds.read(2);m.fame(3)return({c(-12176),c(-12177)})[p(2)]..bl(40,36)end},
{{'2+I','2+I'},{'2+J','2+J'},2,1700,9999,40,240,function(f,h)aJ(f,10,8,8)if p(100)<=13+a.Odds.s(6)then f.cash=f.cash+h*6;return c(-12180)..a.dollars(h*6)..'.'end
return c(-12181)..bl(25,34)end},{{'2+M','2+M'},{'2+N','2+N'},2,1750,9999,110,0,function(f)
for K=1,3 do if f.alive then a.Week.restDay()end end
if not f.alive then return''end
aJ(f,20,20,80);f.health=D(100,f.health+6);f.energy=100
return c(-12184)..bl(35,40)end},
{{'2+P','2+P'},{'2+Q','2+Q'},2,1500,9999,300,180,function(f)if(f.oilY or-9)>a.year-5 then return nil,c(-12187)end
f.oilY=a.year;aJ(f,0,14,4);a.Clan.honour(6);m.fame(5)return c(-12188)end},
{{'2+T','2+T'},{'2+U','2+U'},2,1784,9999,150,180,function(f)aJ(f,0,26,26);m.fame(8)if p(100)<=8 then f.health=s(1,f.health-12);return c(-12191)end
return c(-12192)end},{{'2+X','2+X'},{'2+Y','2+Y'},1,0,9999,500,300,function(f)
if f.housing~='own'then return nil,c(-12195)end
if(f.ballD or-99)>k()-60 then return nil,c(-12196)end
f.ballD=k();aJ(f,40,24,10);m.fame(15);a.Clan.honour(4)for K,z in ipairs(ad.contacts)do if z.cid==q.S(a.hero)then z.trust=D(100,(z.trust or 14)+6)end end
return c(-12197)..bl(90,48)end},
{{'2+c','2+c'},{'2+d','2+d'},2,1600,9999,12000,120,function(f)ai.s.font=ai.s.font or{};local z=tostring(q.S(a.hero))if ai.s.font[z]then return nil,c(-12200)end
ai.s.font[z]=a.year;aJ(f,0,30,10);m.fame(40);a.Clan.honour(25)a.log(c(-4133),c(-12201)..f.name..'.')return c(-12202)end},
{{'2+h','2+h'},{'2+i','2+i'},3,1850,9999,900,0,function(f)for K=1,14 do if f.alive then a.Week.restDay()end end
if not f.alive then return''end
aJ(f,60,40,100);f.health=D(100,f.health+10);f.energy=100
if a.Family.p and p(2)==1 then local j=a.Family.p;j.love=D(100,(j.love or 50)+20)end
return c(-12205)..bl(80,50)end},
}ai.LUX=bF
function ai.open()local G,aa=q.city(a.hero),{};if G then for o,j in ipairs(bF)do if G.class>=j[3]and a.year>=j[4]and a.year<=j[5]then aa[#aa+1]=o end end end;return aa end
function ai.go(...)return(e.F[21011]or e.cold(21011,function()return e,aq,ai,m,bF,C,a,q,p,s,k end))(...)end
C.later('lx_soup:? lx_glove:? lx_twin:? lx_tip:?',223,function()return aq,m,ad,c,a,q,p,D,Z end)
local function ab(f,aA)if not f.alive then return end
local b,aD=ai.s,aA and aA.plan or a.Week.foodPlan
b.run=aD>=7 and(b.run or 0)+1 or 0
b.thin=aD==1 and(b.thin or 0)+1 or 0
if b.thin>4 and b.thin%2==0 then f.health=s(1,f.health-1)end
if aD>=15 and q.S(a.hero)then
if p(3)==1 then m.fame(aD==40 and 2 or 1)end
if a.Family.p and a.Family.p.cid==q.S(a.hero)and p(3)==1 then a.Family.p.love=D(100,(a.Family.p.love or 50)+1)end
end
if not m.free(20)or k()<(b.next or 0)then return end
local g=b.thin>=6 and'fd_bread'or aD==40 and b.run>8 and p(8)==1 and'fd_cook'or aD>=15 and b.run>50 and p(8)==1 and'fd_gout'or aD<=2 and p(30)==1 and'fd_queue'or aD>=2 and aD<=7 and p(50)==1 and'fd_egg'
if g and m.push(g,{v=m.part(0.03,20,3000),m=a.dollars(m.part(0.03,20,3000))})then b.next=k()+150 end
end
local function e4(...)return(e.F[21012]or e.cold(21012,function()return aq,dK,c,ca,y,a,q,I end))(...)end
local function eQ(...)return(e.F[21013]or e.cold(21013,function()return aq,ai,c,bF,y,a,q,B,s end))(...)end
e.reg('feast',{reset=function()ai.s={run=0}end,week_end=ab,extra=function()return{s=ai.s}end,setExtra=function(u)ai.s=u.s or{run=0};ai.s.run=ai.s.run or 0;ai.msg=nil end,screens={table=e4,luxe=eQ},})
end
do
local a=e.V
local B,D,s,I,F=e.math.fl,e.math.min,e.math.max,e.math.round,e.math.clamp
local c=a.L
local q,aq,C,J,ad,aZ,m,bH,Q=a.World,a.Civic,a.Scene,a.Hero,a.Know,a.Jobs,a.Tale,a.Odds,a.EduLaw
local p,Z=C.dice,m.page
local function k()return a.elapsed or 0 end
local ac={s={st=0,shut={}}};a.Axe=ac
local aN={10,32,52,68}local function bj()return aZ.current end
local function aw(l)return l.cid..':'..l.employer end
local function cB()ac.s.stu=k()end
local fM=bH.read
function bH.read(h)cB();return fM(h)end
function ac.fit(...)return(e.F[21014]or e.cold(21014,function()return ac,J,aN,bH,a,F,B,bj,s,D,k end))(...)end
function ac.line()local l=bj();if not l then return''end
local h,an=ac.fit(l)if ac.s.rum then return c(-12241)end
if h<0 then return(an or 0)>8 and c(-12242)or c(-12243)..(ac.s.st or 0)..'.'end
if(an or 0)>=8 then return c(-12244)end
return h>=25 and c(-12245)or c(-12246)
end
local df=aZ.listVacancies
function aZ.listVacancies(V,eo,fL)local aa,A=nil,df(V,eo,fL)for o,t in ipairs(A)do
if(ac.s.shut[V..':'..t.employer]or 0)>k()then if not aa then aa={};for g=1,o-1 do aa[g]=A[g]end end
elseif aa then aa[#aa+1]=t end
end
return aa or A
end
local function dv(l,N)return s(1,I(l.weeklyPay*(N or D(8,1+B((l.weeksWorked or 0)/26)))))end
local function cs(aB)local l=bj();if not l then return end;a.log(c(-666),aB..' '..l.employer..'.');aZ.quit();ac.s.st,ac.s.rum=0,nil end
ac.lose=cs
local function dr(l,_)l.basePay=s(3,I((l.basePay or l.weeklyPay)*_));l.weeklyPay=aZ.effectivePay(a.person,l.basePay,l.craftId or 3)end
local function eu(l)l.tier=s(1,(l.tier or 1)-1);dr(l,0.72)local dn=c(-12247);if not(l.posTitle or''):find(dn,1,true)then l.posTitle=dn..(l.posTitle or'')end
a.person.jobTitle=l.posTitle..' · '..l.employer
end
local function bM()local l=bj();return l and J.craftLevel(a.person,l.craftId or 3)or 20 end
C.later('ax_rum:? ax_saved:? ax_shut:? ax_son:? ax_mach:? ax_weak:? ax_out:? ax_poach:? ax_old:? ax_pens:?',224,function()return ac,aq,J,aZ,m,ad,c,bH,a,q,F,bM,eu,p,B,bj,aw,cs,s,D,k,Z,dr,dv,cB end)
local d2={boom=1,stable=2,stagnant=4,decline=8}local function dm(l)for K,t in ipairs(df(l.cid,3,true))do if t.employer==l.employer then return true end end end
local function bo(l)return a.noEvents or(l.roleId or 1)>=116 or(Q.prisonDays or 0)>0 or a.Army and a.Army.f end
function ac.rumour(l)ac.s.rum={e=l.employer,cid=l.cid,w=k()+21+p(35),save=35};return m.push('ax_rum',{s2=l.employer})end
local function f7(l)local x=ac.s.rum;ac.s.rum=nil
if l.employer~=x.e or l.cid~=x.cid then return end
if p(100)<=x.save then m.push('ax_saved',{s2=l.employer});return end
local h=dv(l)*(x.sev and 2 or 1)ac.s.shut[aw(l)]=k()+365+p(200);ac.s.old=l
a.person.cash=a.person.cash+h
cs(c(-12345))if a.Week.acc then a.Week.acc.stopReason=c(-12346)end
m.push('ax_shut',{s2=l.employer,v=h,m=a.dollars(h)})end
local function ab(f)local b=ac.s;if not f.alive then return end
if not b.stu then b.stu=k()end
if Q.course then cB()end
if(Q.lastSelfStudyDay or-1)>b.stu then b.stu=Q.lastSelfStudyDay end
for g,v in pairs(b.shut)do if v<=k()then b.shut[g]=nil end end
local l=bj()if not l then
b.rum=nil
if f.age>=65 and not f.pension and a.year>=1890 and(f.weeksExp or 0)>=400 and m.free(10)then local h=aq.at(7+B(D(f.weeksExp,2000)/250));m.push('ax_pens',{v=h,m=a.dollars(h)})end
return
end
if bo(l)then return end
if a.Hands and a.Hands.three>(b.h3 or 0)then b.st=s(0,(b.st or 0)-1)end
b.h3=a.Hands and a.Hands.three or 0
if b.rum then if k()>=b.rum.w and not C.q[1]then f7(l)end;return end
if not m.free(14)or(l.weeksWorked or 0)<10 then return end
if f.age>=63 and k()>=(b.old3 or 0)and(f.weeksExp or 0)>=200 then local h=s(2,I(l.weeklyPay*0.45));b.old3=k()+1095;m.push('ax_old',{v=h,m=a.dollars(h)});return end
local bR=ac.fit(l)if bR<0 and k()>=(b.nx or 0)then
if p(100)<=D(45,8-bR)then
b.st=(b.st or 0)+1;b.nx=k()+40
if b.st>=3 then m.push('ax_out')else m.push('ax_weak',{s2=tostring(b.st)})end
end
return
elseif bR>=15 and(b.st or 0)>0 and p(12)==1 then b.st=b.st-1 end
if k()<(b.next or 0)then return end
local G=q.Cities()[l.cid];local e7=G and aq.econState(G).id or'stable'if p(1000)<=(d2[e7]or 2)*(dm(l)and 0.3 or 1)then b.next=k()+300;ac.rumour(l);return end
local x=p(1000)if x<=3 and(l.tier or 1)>=2 and not dm(l)then
if m.push('ax_son',{n=(a.Foe.somebody(nil,false)),f=false})then b.next=k()+400 end
elseif x<=6 and a.year>=1880 and(l.load or 1)>=2 and(l.tier or 1)<=2 then if m.push('ax_mach')then b.next=k()+400 end
elseif x<=14 and bR>=25 and(l.weeksWorked or 0)>=30 then
local i;for K,t in ipairs(aZ.listVacancies(l.cid,nil,true))do if t.employer~=l.employer and t.craftId==l.craftId then i=t.employer end end
if m.push('ax_poach',{s2=i or c(-12347)})then b.next=k()+300 end
end
end
ac.week=ab
function ac.heir()ac.s={st=0,shut=ac.s.shut,stu=k()}end
e.reg('axe',{reset=function()ac.s={st=0,shut={}}end,week_end=ab,extra=function()return{s=ac.s}end,setExtra=function(u)local b=u.s or{};b.st,b.shut=b.st or 0,b.shut or{};ac.s=b end,
})
end
do
local a=e.V
local B,D,s,I,F=e.math.fl,e.math.min,e.math.max,e.math.round,e.math.clamp
local c=a.L
local q,C,ad,m=a.World,a.Scene,a.Know,a.Tale
local p,Z=C.dice,m.page
local function y(t)return c(t[1],t[2])end
local function k()return a.elapsed or 0 end
local L={s={l={}}};a.Stake=L
local a_={{{'30y','30y'},0,9999},{{'30z','30z'},1700,9999},{{'30+','30+'},1800,9999},{{'30-','30-'},1850,1960},
{{'310','310'},0,1930},{{'311','311'},0,1800},{{'312','312'},1900,1990},{{'313','313'},1880,9999},{{'314','314'},1912,1960},{{'315','315'},1922,1985},{{'316','316'},0,9999},{{'317','317'},1870,9999},
{{'318','318'},1955,9999},{{'319','319'},1996,9999},{{'31A','31A'},1780,9999},{{'31B','31B'},1750,9999},}L.WHAT=a_
local function dd()for K=1,40 do local o=p(#a_);if o>1 and a.year>=a_[o][2]and a.year<=a_[o][3]then local bb;for K,j in ipairs(L.s.l)do bb=bb or j.w==o end;if not bb then return o end end end;return 11 end
function L.room()return#L.s.l<4 end
function L.found(h,E,t,fF,j,bU,N)local A=L.s.l;if#A>=4 then return false end
A[#A+1]={n=h,f=E and true or false,w=N or dd(),p=t,v=t,pct=fF or 50,q=F(I(j or 50),5,95),t=k()+182,dv=0,kid=bU,d=k()}a.log(c(-1119),c(-12364)..y(a_[A[#A].w][1])..', '..a.dollars(t)..'.');return A[#A]
end
function L.worth()local h=0;for K,j in ipairs(L.s.l)do h=h+j.v end;return h end
function L.title(j)return y(a_[j.w][1])end
local function eg(n)return L.s.l[n.i or 0]end
local function cj(o)return table.remove(L.s.l,o)end
local function el(f,n,a6,j)if not L.room()then a.err=c(-12231);return false end
local h=s(5,B((n.v or 50)*a6));if m.need(f,h)then return false end
f.cash=f.cash-h;L.found(n.n,n.f,h,a6==1 and 50 or 25,j or 50,nil,n.w);L.s.ask=nil
for K,z in ipairs(ad.contacts)do if z.name==n.n then z.trust=D(100,(z.trust or 20)+10)end end
return true
end
local ee={{'31D','31D'},{'31E','31E'}}
local bg={{'31F','31F'}}C.later('ve_ask:? ve_ask2:? ve_bust:? ve_big:? ve_more:? ve_off:? ve_buy:?',225,function()return m,ad,c,L,a,ee,bg,eg,el,p,cj,B,s,D,k,Z end)function L.step(...)return(e.F[21015]or e.cold(21015,function()return F,p,B,s,I end))(...)end
local cO={{{'326','326'},{'327','327'},{'328','328'}},{'329','329'}}
local function cI()local A={}for K,z in ipairs(ad.contacts)do if(z.trust or 0)>=36 and z.name~=L.s.lastn then A[#A+1]=z end end
local z=A[1]and A[p(#A)];if not z then return end
return z.name,z.fem,z.trust
end
local function ab(f)local b=L.s;if not f.alive then return end
for o=#b.l,1,-1 do
local j=b.l[o]if k()>=j.t then
local g,v=L.step(j)if(v or 0)>0 then f.cash=f.cash+v;a.log(c(-1119),L.title(j)..c(-12426)..a.dollars(v)..'.')end
if g=='bust'then
cj(o);a.log(c(-1119),L.title(j)..c(-12427)..a.dollars(j.p)..'.')
m.push('ve_bust',{n=j.n,f=j.f,v=j.p,s2=L.title(j)})elseif g=='big'then m.push('ve_big',{n=j.n,f=j.f,i=o,s2=L.title(j),v=j.v,m=a.dollars(j.v)})end
break
end
end
if b.ask and k()>=b.ask.d and not C.q[1]then
local n=b.ask;b.ask=nil
m.push('ve_ask2',{n=n.n,f=n.f,v=(n.v or 50),m=a.dollars((n.v or 50)),w=n.w,q=n.q,s2=y(n.seen==1 and cO[1][n.q>=62 and 1 or n.q>=38 and 2 or 3]or cO[2])});return
end
if not m.free(18)or k()<(b.next or 90)or p(3)>1 then return end
if#b.l>0 and p(2)==1 then
local o=p(#b.l);local j=b.l[o];local x=p(10)if k()-j.d<100 then return end
local n={n=j.n,f=j.f,i=o,s2=L.title(j)}local g
if x<=5 and f.cash>=j.v*0.4 then g,n.v='ve_more',s(5,B(j.v*0.3))elseif x<=7 and not j.kid then g='ve_off'else g,n.v='ve_buy',I(j.v*(1.05+p(35)/100))end
if(n.v or 50)then n.m=a.dollars((n.v or 50))end
if m.push(g,n)then b.next=k()+120+p(90)end
return
end
if L.room()and f.cash>=60 then
local h,E,f3=cI();if not h then return end
local t,N=m.part(0.2,30,40000),dd()if m.push('ve_ask',{n=h,f=E and true or false,v=t,m=a.dollars(t),w=N,s2=y(a_[N][1]),q=22+p(52)+B((f3 or 40)/10)})then b.lastn=h;b.next=k()+90+p(90)end
end
end
function L.heir()L.s={l=L.s.l,next=k()+120}end
function L.help(o)local j,f=L.s.l[o],a.person;if not j then return{'31n','31n'}end
if(j.hd or-99)>k()-28 then a.err=c(-12428);return false end
if f.energy<25 then a.err=c(-2699);return false end
if not a.Week.spend(180)then return false end
e.tx(function()f.energy=f.energy-16;j.hd=k();local dA=m.try(4,25)and 3 or 1;j.q=D(80,j.q+dA);a.err=dA==4 and c(-12429)or c(-12430)end)
return true
end
function L.sell(o)local j=L.s.l[o];if not j then return{'31n','31n'}end
return e.tx(function()local h=B(j.v*0.85);cj(o);a.person.cash=a.person.cash+h;a.log(c(-1119),L.title(j)..c(-12431)..a.dollars(h)..'.');a.err=c(-12432)..a.dollars(h)..'.';return true end)
end
local function ap(...)return(e.F[21016]or e.cold(21016,function()return c,L,a,B,s,k end))(...)end
e.reg('stake',{reset=function()L.s={l={}}end,week_end=ab,extra=function()return{s=L.s}end,setExtra=function(u)L.s=u.s or{};L.s.l=L.s.l or{}end,deal_cards=function(ag)if a.person.cash>=60 or#L.s.l>0 then ag[#ag+1]={c(-12433)..(#L.s.l>0 and': '..a.money(L.worth())or''),a.go('stakes')}end end,
screens={stakes=ap},})
end
do
local a=e.V
local B,D,s,I,F=e.math.fl,e.math.min,e.math.max,e.math.round,e.math.clamp
local c=a.L
local q,J,cP=a.World,a.Hero,a.Items
local function y(t)return c(t[1],t[2])end
local function k()return a.elapsed or 0 end
local M={s={l={},d={}}};a.Goal=M
local function au()return s(800,I(3000*a.Civic.here()/100)*100)end
local function c9()local h=0;for K,g in ipairs(a.Family.kids)do if a.Family.kidAge(g)>=18 then h=h+1 end end;return h end
local function bM(f)local w=0;for z=1,J.craftCount()do w=s(w,J.craftLevel(f,z))end;return w end
local function c5()local w=0;for K,E in pairs(a.Politics.fame or{})do w=s(w,E)end;return w end
local function dz()local h=0;for K in pairs(a.Know.visited or{})do h=h+1 end;return h end
local function a7()local w=0;for K,j in ipairs(a.Stake and a.Stake.s.l or{})do w=s(w,(j.dv+j.v)/s(1,j.p))end;return s(w,M.s.sb or 0)end
M.LIST={{id='cap',t={'32R','32R'},x={'32S','32S'},st=6,f=function(f)local h=M.s.cap or au();return f.cash/h,a.money(f.cash)..' / '..a.money(h)end,sum=true},{id='home',t={'32T','32T'},x={'32U','32U'},st=2,f=function(f)return f.housing=='own'and 1 or 0 end},
{id='firm',t={'32V','32V'},x={'32W','32W'},st=5,f=function()return(M.s.fw or 0)/52,(M.s.fw or 0)..c(-12449)end},{id='uni',t={'32Y','32Y'},x={'32Z','32Z'},st=4,f=function(f)return(f.edu or 1)>=4 and 1 or((f.edu or 1)-1)/3 end},
{id='kids',t={'32a','32a'},x={'32b','32b'},st=5,f=function()return c9()/2,c9()..' / 2'end},{id='ace',t={'32c','32c'},x={'32d','32d'},st=3,f=function(f)return bM(f)/60,bM(f)..' / 60'end},
{id='boss',t={'32e','32e'},x={'32f','32f'},st=5,f=function()local l=a.Jobs.current;return(a.Politics.mayorCid or 0)>0 and 1 or l and(l.tier or 1)/4 or 0 end},{id='road',t={'1SV','1SV'},x={'32g','32g'},st=2,f=function()return dz()/10,dz()..' / 10'end},
{id='fame',t={'0cg','0cg'},x={'32h','32h'},st=6,f=function()return c5()/50,c5()..' / 50'end},{id='old',t={'32i','32i'},x={'32j','32j'},st=1,f=function(f)return J.age(f)/70,a.years(J.age(f))end},
{id='bet',t={'32k','32k'},x={'32l','32l'},st=6,f=function()return a7()/2,string.format('×%.1f',a7())end},{id='clean',t={'32m','32m'},x={'32n','32n'},st=4,f=function(f)if M.s.dirty then return 0,c(-12466)end;return J.age(f)/50,a.years(J.age(f))end},
}local bC={};for o,T in ipairs(M.LIST)do bC[T.id]=o end
function M.text(T)return y(T.x)..(T.sum and a.money(M.s.cap or au())..'.'or'')end
function M.chosen()return#M.s.l end
function M.done(aj)return M.s.d[aj]end
function M.take(o)local T=M.LIST[o]if not T or#M.s.l>=3 then return false end
for K,aj in ipairs(M.s.l)do if aj==T.id then return false end end
return e.tx(function()M.s.l[#M.s.l+1]=T.id
if T.sum then M.s.cap=au()end
if(T.f(a.person))>=1 then M.s.l[#M.s.l]=nil;a.err=c(-12467);return false end
a.log(c(-12468),y(T.t)..': '..M.text(T))return true
end)end
local function ab(f)if not f or not f.alive then return end
if a.Biz and#a.Biz.firms>0 then M.s.fw=(M.s.fw or 0)+1 end
if(a.EduLaw and a.EduLaw.prisonDays or 0)>0 then M.s.dirty=true end
M.s.sb=a7()
for K,aj in ipairs(M.s.l)do
local T=M.LIST[bC[aj]]if T and not M.s.d[aj]and T.f(f)>=1 then
M.s.d[aj]=a.year
local dl=J.statNames()[T.st]a.log(c(-12469),y(T.t)..'. '..c(-12470)..dl..' +1.')a.err=c(-12471)..y(T.t)..'. '..c(-12472)..a.lower(dl)..' +1.'
end
end
end
function M.gifts()local ak={}for K,aj in ipairs(M.s.l)do local T=M.LIST[bC[aj]];if T and M.s.d[aj]then ak[#ak+1]=T end end
return ak
end
function M.heir()local f,ak=a.person,{}for K,T in ipairs(M.gifts())do
f.stats[T.st]=D(10,f.stats[T.st]+1)ak[#ak+1]=a.lower(J.statNames()[T.st])..' +1 ('..a.lower(y(T.t))..')'
end
M.s={l={},d={}}if ak[1]then a.log(c(-12473),c(-12474)..table.concat(ak,', ')..'.')end
end
local function ap(...)return(e.F[21017]or e.cold(21017,function()return bC,M,J,c,y,a,F,B,s end))(...)end
e.reg('goal',{reset=function()M.s={l={},d={}}end,week_end=ab,
extra=function()return{s=M.s}end,setExtra=function(u)M.s=u.s or{l={},d={}};M.s.l,M.s.d=M.s.l or{},M.s.d or{}end,deal_cards=function(ag)local h,v=#M.s.l,0;for K in pairs(M.s.d)do v=v+1 end
table.insert(ag,D(#ag+1,1),{h<3 and c(-12482)..(3-h)or c(-12483)..v..c(-1745),a.go('aims')})
end,screens={aims=ap},})
end
do
local a=e.V
local B,aC,D,s,I,F=e.math.fl,e.math.abs,e.math.min,e.math.max,e.math.round,e.math.clamp
local c=a.L
local q,aq,ad,J,ae=a.World,a.Civic,a.Know,a.Hero,a.Store
local R={edit='',lat=false,cap=true,walkMsg=nil,scaleCid=nil,scaleIdx=1,arch={}}
a.UI=R
local function am()return q.S(a.hero)end
local function bT()a.screen=am()and'place'or'map'end
function R.topBar(fA)a.cut(0,0,480,78)a.statusLine()a.line(0,77,479,77);a.line(60,36,60,77)for o=0,2 do a.ink(15,46+o*9,30,4)end
a.hit(0,35,60,43,a.go('menu'),c(-4022))
local dC=a.weekday()a.bold(68,39,a.weekdays()[dC],130,18);a.text(68,58,a.stamp(0),130,16)a.hit(62,36,137,41,a.go('season'),c(-12484))if fA and a.sel~=a.hero and q.routeSteps(a.sel)then
a.card(204,39,142,35,a.go('trip'))a.bold(206,46,c(-12485),138,19,true)
elseif a.Week then
local cQ=a.Jobs and a.Jobs.current
local n,w=c(-12486),c(-12487)if a.Trip and a.Trip.away()then n,w=c(-12488),c(-12489)elseif a.Runs and a.Runs.away()then n,w=c(-12490),c(-12491)
elseif not cQ then n,w=c(-12492),c(-12489)elseif dC>5 then n,w=c(-12493),c(-12489)elseif cQ.lastShiftDay==a.elapsed then w=c(-12494)end
a.line(200,36,200,77)a.bold(208,39,n,122,18);a.text(208,58,w,122,16);a.bold(333,43,'›',16,24)
a.hit(201,36,150,41,a.go(a.Runs and a.Runs.away()and'run'or'week_plan'),c(-508))end
R.skips(77)end
function R.live(h)if a.Runs and a.Runs.locked()then return end
if a.screen~='week_report'then R.from={a.screen,a.filter,a.page}end
a.Week.advanceTurn(h)
end
function R.resume()local E=R.from
R.from=nil
if E and e.screens[E[1]]and a.person.alive then a.screen,a.filter,a.page,a.navFilter=E[1],E[2],E[3],true
else a.screen=am()and'place'or'map'end
end
local dZ={map={26,24,'A+B+B,G,<,<->-9-9.:.7.7/8/6/60404151313242222333232414150506160607/7/808/8/9.9.:/:.:.<-<-=.=.>->-?.?.@,@W@<@<A-A-B.B.C-C -C-D.D.F/F/G.G/G/H0H0I/I0I0J1J1K0K1K1L2L2M3M1M2M2N4N4O5O3O4O4P6P6Q8Q8R7R:R:S9S>S>T;THTCTCU@UBUBVBSCSASBSBRCRCQBQBPCPCOBO BOBNDNDMBMBLDLDKEKBKBJEJEIBIBHEHEGFGBGBFFFFGEGEKDKDNCNCTETESJSJRIRLRLQMQKQKPKQMQMPOPOOPONOOOONQNQMRMPMQMQLRLRKSKSJTJRJSJ SJSITITHUHSHTHTGUGUFTFUFUDVDVCUCUBVBVAUAUHTHTJSJSKRKRMQMQNPNPOOOOPMPMQLQLRJRJSHSHT>T>S:S:R8R8P8Q6Q6P5P5O4O4N3N3M2M2L1L1J 1J0J0H/H/F.F.A1A1B<B<C5C8C8D<D<E?E>E>F<F<G=G;G;H:H;H;G<G<E>E>DADAC?C@C@BABAAAD?D?E<E<@C@CAEAEBFBDBEBECFCFDHDHEIEGEHEHFIF IFIGJGJHJGIGIEHEHDFDFBEBE@@@@?>?>>?>=>==>====<;<;;<;:;::;::::9999899:9:;;;;<=<=>>>>@B@B>C>C=D=B=B<E<E;D;G;G<J<J=G=N=N>Q> Q>G>G?V?V>U>U=V=V<U<U:T:T9U9T9T8S8S7T7T6R6R5S5R5R4Q4Q3R3P3P2Q2O2O1P1N1N0O0M0M/K/K0K.L.I.I-J-E-I-I.K.K/M/M0N0N1O1O2P2P3Q3 Q3Q4R4R6S6S8T8T:U:U?Q?Q>N>N=J=J<G<G:E:F:F9H9H8I8H8H9G9G;E;E<D<D=C=C>B>B@.@.9/9/707051514242232314140606/8/808.9.9-<-<,@, @,@-B-A-A.@.@/A/A0@0@1A1A2?2?3A3A4?4?5>5A5A6>6>7A7A8>8>9=9A9A:=:'},
place={26,24,'A(A+B+B,@,@-B-B.C.?.?/@/@0?0C0A0A1>1>2A2A3=3=4A4A5=5=6<6A6A7<7<8F8F9G9;9<9<:F:F;<;<<><=<==<=<>=>=?<?<@=@=A<A<B>B>C<CFCFD FD<D<EFE+E+F*FFF>F>G+G+H,H,I+I+J,J,K+K+L,L,M+M+N,N,O+O+P,P,Q+Q+R,R,S+S+T(T[T[U(U(T5T5S8S8R5R5Q8Q8P5P5O8O8N5N5M8M8L5L5K8K 8K8T:T:SFSFR:R:QFQFP:P:OFOFN:N:MFM>M>L:L:K>K>J:J:I>I>H:H:M@M@LBLBK@K@JBJBI@I@HBHBG@G@MEMELFLFKEKEJFJFIEIEHFHFGEGETITISJS JSJRIRIQJQJPIPIOJOJNINIMJMJLILIKJKJJIJIIJIJHIHIGJGJFIFIEJEJDIDICJCJBIBIAJAJ@I@I?J?J>I>I=J=J<I<I;J;J:I:W:W;V;V<W<W=T=T>W> W>W?T?V?V@W@WAVAVBWBTBTCWCWDTDTEWEWFVFVGWGWHTHTIWIWJTJVJVKWKWLVLVMWMTMTNWNWOTOTPWPWQVQVRWRWSVSV9W9I9O9O8Q8Q7O7O6Q6Q5O5O4 O4Q4Q3O3O2Q2Q1O1O:J:JT,T,D-D-C9C9D:D9D9C/C/B.B/B/A7A7B8B7B7A6A6@0@1@1?5?4?4>2>3>3=3A/A/C-C-E<E<CDCDBFBFAEAE@F@F?E?E>F>F= F=E=E<F<D<E<EC>C>B=B=8C8C7F7F6C6C5E5E4C4C3E3D3D2C2C1D1D8A8A0B0B/C/ A=A?B? L=M=M>L>L?M? P=Q=Q>P>P?Q? LBMBMCLCLDMDMELE PBQBQCPCPDQDQEPE LHMHMILILJMJ PHQHQIPIPJQJ .J2J2K.K.L2L2M.M LMMMMNLNLOMOMPLP PMQMQNPNPOQOQPPP .P2P +W/W 2W6W =WAW DWHW OWSW VWZW'},
hero={22,24,'=(>(>)C)8)8*:*6*6+7+4+4,5,3,3-4-2-2.1.1/0/00/0/101/1/2.2.4-4-6,6,7-7,7,9+9+:,:,;+;+?*?*@+@+D,D,E+E+F,F,H-H-I,I-I-K.K.L-L -L.L.M/M/N0N0O/O0O0P1P1Q2Q1Q1P0P0N/N/M.M.K-K-H,H,D+D+9,9,6-6-4.4.2/2/0000/1/1.2.2-3-3,4,4+6+6*8*8)A)A*E*E+D+G+G,H,F,G,G- G-I-I.J.J/K/K0L0L1K1L1L2M2M3N3N4M4N4N5O5O6N6N7O7O8P8P9O9O:P:P;O;P;P>Q>Q?P?P@Q@QAPAPDODOEPEPFOFOGPGOGOHNHNIOIOJNJNKMKMLNL NLMLMMLMLNKNKOLOKOKPJP 9,B,<,<-;-;,B,B-D-D.E.E/D/G/G0H0H1I1E1I1I3J3E3J3J4K4K5F5K5K6L6L7F7L7L9M9M;K;M;M=H=M=M?J? 9.9/6/B/B05051C1C25253C38384445453@3@4C4@4@5959646D6464838D8D9J9191:J:D:D;7;7<4<D<C<C=4=4>B>:>:?4?5?5@:@:A5A5B9B9C;C6C6D 6DFDFE7E8E8FEFEGFG8G8HEHDHDI8I8J7J@J@K7K7L6LAL=L=M5M5N4N8N8O4O4P9P9Q4Q4R:R:S5S8S8TBTBSDS<S<RFR@R@Q;Q;P?P>P>O:O:N>N>RDRDQ DQGQGPEPEOFOEOEN@NANAOCOBOBPAPAMBM?M@M@NENERDRDSBSBT:T:R9R9P8P8D=D=CFCFBHB<B<AHAGAG@<@<?G?F?F>D>E>E=ED;D;C9C98B8B7C7C848 48469695@5@.>. 2131212313140405250506/6/727/7/9.9.;0;.;.=2= .?2? .A2A KAMAMCJCMCMEIEMEMF .C3C.C.E4E.E.F /G6G/G/I5I0I0K4K1K1L HGLGLIGIKIKKFKJKJL GMIMIN 8V<V<W?W @VCV'},
lady={22,24,'=(>(>)C)8)8*:*6*6+7+4+4,5,3,3-4-2-2.1.1/0/00/0/101/1/2.2.4-4-6,6,7-7,7,9+9+:,:,;+;+?*?*@+@+D,D,E+E+F,F,H-H-I,I-I-K.K.L-L -L.L.M/M/N0N0O/O0O0P1P1Q2Q1Q1P0P0N/N/M.M.K-K-H,H,D+D+9,9,6-6-4.4.2/2/0000/1/1.2.2-3-3,4,4+6+6*8*8)A)A*E*E+D+G+G,H,F,G,G- G-I-I.J.J/K/K0L0L1K1L1L2M2M3N3N4M4N4N5O5O6N6N7O7O8P8P9O9O:P:P;O;P;P>Q>Q?P?P@Q@QAPAPDODOEPEPFOFOGPGOGOHNHNIOIOJNJNKMKMLNL NLMLMMLMLNKNKOLOKOKPJP 9,B,B-D-7-7.6.6/4/G/4/4030312191212313531314040535151323213130404/G/G0H0H1I1@1I1I3J3D3J3J4K4K5E5K5K6L6L7F7L7L9M9G9M9M;G; G;M;M=H=M=M?J?M?M9L9L6K6K4J4J3I3I1H1H0G0G/E/E.D. 93<393947475856566765657675759 >3@3@4=4=5:5:696<6;6;7878878:89899797:6:9:8:8;5;5<8<7<7=5=6=6>7>6>6@5@5A6A6B5B9B9C6C6D9D9E7EFEEEEF8F8GFGEGEH8H8IDI@I@J7J 7J7K@K@LAL6L6M5MBM6M6N4N4O8O8P9P4P4QGQFQFR4R5R5SDSBSBT8T8QCQCPGPFPFO:O:N9NENEQ9Q9P8P8O6O6L7L7J8J8E;E;DFDFC<C<B;BHBHA8A8@ 8@G@G?9?9>B>B=C=9=:=:<D<D;:;;;;:D:D9;9<9<8D8D7=7?7?6C6C5A5A?D?D>F>E>E= 073738/8/9.9393:.:.;3;3</</=3=3>4>0>2>2? .A2A KAMAMCJCMCMEIEMEMF .C3C.C.E4E.E.F /G6G/G/I5I0I0K4K1K1L HGLGLIGIKIKKFKJKJL GMIMIN 8V<V<W?W @VCV'},
deals={26,24,';,H,H-I-:-:.9.J.;.;/9/90:0:19192:2:39394,4W4W5X5+5,5,626,6,8W8W9,9-9-:V:V;-;-<V<U<U=.=.>U>T>T?/?/@T@=@=A0A2A2B2A5A5B7B7A 7A:A:B=B=C:C:@F@FASAIAIBFBFCICIALALBNBNAQAQBQ818170708484787864648:8:7<7<6:6O6A6A7?7?6D6D7F7F6J6J7O7O6<6<8T8T7U7U6W6Q6T6 T6T8,8,4I4I3J3J2I2I1J1J0I0I/J/H/ *6*:+:+;*;*<+<+=,=*=*>,>,?-?*?*@-@-A.A*A*B/B/C1C*C*D2D2E*E*F2F2G*G*H2H2I*IYIYJ*J*K3K3L*LYLSLSM*M*NYNSNSO*O*P,P,Q*QYQXQXR XR+R,R,SWSWQ:Q:P3P3QIQIPYPYOXOXQ,Q,NXNXMYMYNSNSLJLJK9K9LPLPKSKSLXLXKYKYL3L3I5I5H7H7I:I:H=H=G:G:F=F<F<E:E:IFIFHIHIGFGFFIF IFIEFEFILILHNHNIQIQHYHYGQGQFYFYEQEQDYDYCRCTCTBYBYAUAVAV@Y@Y?V?W?W>Y>Y=W=X=X<Y<Y;X;X:Y:Y6 ?BDB@B@C?C?D@D@E?E?FDFDG?G?FCFCEDEDDCDCCDC 4D8D5D5E4E4F8F8E7E KDODLDLEKEKFOFOENE'},
journal={27,24,'X*X+W+W,X,V,V-U-X-W-W.T.T/S/S0R0R1S1R1R2Q2Q3P3P4Q4O4O5P5P6N6N7O7M7M8N8N9L9L:M:M;K;K<L<L=J=J>K>J>J?I?I@J@I@IBHBHCHBIBI?J? J?J=K=K;L;L9M9M7N7N6O6O4P4P3Q3Q2R2R0S0S/T/T.V.V/ W0W1U1U2T2W2T2T3S3T3T2V2V4U4U5V5R5R6U6U7Q7S7S8T8S8S9P9P:O:S:R:R;O;Q;Q< /3:30304+4+5*5*6+6+7)7)8+8+9)9):+:+;);)<+<+=)=)>+>+?)?)@+@+A)A)B+B+C)C)D+D+E)E)F+F+G)G)H+H+I)I)J+J+K)K)L+L+M)M)N0N.N.O)O )O)P6P6Q>Q)Q)R]R]S)SBSBTCTCUCQDQAQAP?P?O=O=N9N9M:M/M9M9N=N=O?O?PAPAQDQDPFPDPDKEKEJFJDJDIFIDID:DIFIFHHHGHGFHFGFGEGHFHFJEJ EJEKDKDPFPFOHOHNLNLMKMVMVNUN]N]OWOWP]POPOQGQ]Q]MZMZL]L]KZKZJ]J]IZIZH]H]GZGZF]F]EZEZD]D]CZCZB]B]AZAZ@]@]?Z?Z>]>]=Z=Z<]<]; ];Z;Z:]:]9Z9Z8]8]7Z7Z6[6[5Z5Z4X4Z4ZNVNVMLMLNHNHOFOFPDPDR>R>Q6Q6P.P.N+N+4/4/39394=4=5?5?6A6A7D7C7C8B8B7D7D6F6F5H5H4L4L3K3 K3N3 2878 99<9 0<:< N=P=O=O>M>M?L?O?N?N@L@LAMAKAKBLBKBKCJCJD 2?7? 9@<@ 0C:C MCUC 2F7F NFSF 9G<G IGLG 0J:J KJUJ'},
flag={13,13,',)-)-*,*,+5+5,7,,,,-/-/.,.3.3/5/,/,0=0<0<1,1,2<2<3=3,3,4=4=5,5,6.6-6-7,7,8-8-9,9,:-:-;,;,<-<-=,=,>->-?,?,@)@1@-@-55556>6 >6=6=777:7:8:/8/=/=.>.6.6-5->->.=.=0505/3/3././*4*'},layers={14,13,'4*7*7+9+2+2,4,0,0-2-.-..0.,.,/*////0,0?0=0=1.10102;29293234344747/:/1/3/3.8.6.6-5-50<0</A/?/?.;.;-=-9-9,;,7, -3.3.4+4+5-5-6/6/71718383999797:5:598988;8;7:7=7=6<6?6?5@5>5>4=4@4>4>3=3 ,9.9-9-:*:,:,;.;.<0<0=3=3>2>9>7>7?4?4>9>9=;=;<=<=;?;?:>:A:?:?9=9'},
aim={13,13,'5)6)6*4*4+6+6,7,3,3-1-9-9.;././/0/./.0/0.0.1-1-2.2.3,3,4.4*4*5)5.5.6)6,6,7.7.8-8-9.9.:/:/;0;.;/;/<3<3=1=9=7=7>3>5>5?6?6@ 6@5@5A6A5A5B5<;<;;<;:;;;;:<:<9=9=8<8<7>7>6<6A6A5B5<5=5=4>4>3<3<2=2=1<1<0;0;/</:/ 426263733334248485252686767737474868'},
peak={24,22,'8+9+9,:,8,:,:.;.;0<0<1 515343446444453536263637 =2=3:3:494>4>57576>6>78788?8?9@9898:@:@;A;8;8<7<A<A=B=7=7>B>B?C?6?6@C@CADA5A5BFBEBEC5C5DEDEESE6E6FFFFGTG6G6HUHUIVI6I6JVJ VJVKWK6K7K7LWLWM7M7NWNWO7O7P(PWPWQ(Q(M)M)L(L(K*K*J)J)I+I+H*H*G+G+F,F,E+E,E,D-D-C,C-C-B.B.A-A.A.@/@/?.?/?/>/@.@.B-B-D,D,F ,F+F+I*I*K)K)M(M(P7P7GHGHFTFTGFGFEGEGDGEIEIDSDRDRCJCJBRBQBQAKAK@Q@P@P?K?K>J>P>O>O=J=J<I<O<N<N;I;J;J:M:M9J9K9K8L8L7K7KEEE EEEBFBF@ 2?3?2?2@1@'},
pine={22,23,'=*>*>+?+<+<,<+>+>,@,@-=-=.<.A.A/B/;/;0<09091819190;0;1<1<0909/90;0;/?/?0B0B1C1 =2>2>3?3<3<4;4@4;4;5;4=4=5@5@6A6<6<797B79798888979<9;9;:7:79;9;8=8<8<99997?7?8C8C9D9?9@9@:D:D9C9C8B8B7:7:6 H2I2I3J3G3G5K5G5G6E6G6G5J5J6L6K6K4I4 2526361617474828383959 H7I7I8H8H9G9J9G9G:F:G:G9I9I:K:K;L;H;J;J<M<M=K= 2:2;3;1;1<0<4<0<0>1>0>0?.?0?0<2<2=5=5>3>4>4?6? =:>:>;?;<;<<;<@<;<;=:=:?9?9@8@8A7A7B8B6B6C5C:C7C7D5D5C:C:B;B;A<A:A;A;@C@CADA?A@A@BEBECFCACCCCDFDFCECEBDBDACAC@B@B?<?<>A> A>A=== H=I=I>J>G>G?K?K@I@IAHALALBMBJBKBKCNCNDODLD 2?2@3@1@1A0A4A0A0B/B0B0A2A2B4B3B3C =B>B>C?C<C<D;D@D;D;E:E:F9F9G:G9G9H8H8I7I7J8J6J6K7K5K5L4LGLBLBM3M3N3M<M<N?N?LDLDMHMHNINHNHMGMGLFLFK9K:K:JEJDJDI:I;I;HCHCG CG<G<FBFAFAE=E .C.D-D0D/D/E-E HCICIDJDJEKEIEIFHFLFLGMGGGGHFHMHMINIFIGIGJOJLJLKHKIKILIJNJNKPK 2D2E1E1F0F4F0F0G/G/H.H.I-I-J,J,K+K3K+K+L+K1K1L2L2J4J/J0J0I5I5H1H2H2G5G 1P3P3Q1Q =P>P>Q=Q=R>R>SQS*S*TQT HPIPIQHQ'},
sea={24,22,'B)BFSF-F-GSGRGRH.H/H/IRIQIQJ/J0J0KPKOKOL1L2L2MNM @,@.?.?/@/@0>0>1@1@2=2=3@3@5;5;6@6@7:7:89899@9@:8:8;7;@;@<6<6=7=7>5>@>@?4?4@3@@@@A2A2B1B@B@C0C1C1B2B2A3A3@4@4?5?5>@>@=@> @>7>7;8;8:9:99@9@8@9:9:7;7;5<5<4 D0D1E1E2F2D2D3G3G4H4D4D5I5I6J6D6D7E7E8D8D9E9E:D:D;E;E<D<D=E=E>D>D?E?E@D@DAEAEBDBPBPCDCDBNBNAOAO@N@N?O?N?N>M>M=N=M=M<L<L; L;M;K;K:L:J:J9I9L9K9K8H8H7G7J7 )O+O+P.P 5O7O7P:P AOCOCPFP MOOOOPRP -R.R.S3S3R4R 9R:R:S?S?R@R ERFRFSKSKRLR QRRRRSWSWR'},
hut={24,22,'H-L-L.H.H/N/4/4030O0O1212212P2P3131404Q42425/5/6R6R7S7.7.8-80809,9T9T:,:,;-;+;+<*<U<U=V=)=-=->R>.>.?-?-@.@.A-A-B.B.C-C-D -D.D.E-E-F2F.F.G-G-H.H.I-I@I.I.J-J-K.K.L-L-M@M.M.N-N-O(OWOWP(P(OBOBNHNHMBMBLHLHKBKBJHJHIBIBHFHFGHGBGHGHHHFBFBEHEHDBDBCHC HCHBBBBOQOQNRNRMJMQMQLRLRKQKQJRJRIJIQIQHRHRGQGQFRFJFQFQERERDQDQCRCRBQBQARAR@Q@Q?R?RO.O.I2I2H9H3H3G2G2H5H5G6G6F5F5E6E6D5D 5D5C6C6B9B2B2E2B9B9F@F9F9G8G9G9A2A2B5B5I.I.<S<S;U;U<-<-9R9R8S8S90906P6P5R5 *R.R 1R5R >RBR ERIR RRVR'},
lorry={20,12,')+?+?,),)-?-?.).)/?/?0)0)1?1?2)2)3?3?4)4)5?5)5)7-7+7+8)8)9+9*9*:):)5?5?7173738?8?9C939494:C:C8D8A8A7E7E6A6N6N7J7K7K8N8N9 N9L9L:M:M5N5A5A4N4K4K3A3A2B2B1A1A0B0B/A/H/H1I1I2I1H1H/G/G.A. .8080919-9-:.:,:,;-;-<1<1=-=-<1<1;2;2:0: F8I8I9J9E9E:F:F;E;E<J<I<I=F=F<I<I;J;J:I:'},
bus={20,12,'+*I*I+J+*+*,),K,+,+-)-).+.+/)/)0+0+1)1)2N2N3)3)4N4)4)6N6.6.7)7)8-8,8,9)9):,:,63637D7C7C8485859B9B:5:56I6I7N7N8J8K8K9N9N: N:K:K6N6N5N6)6)202011110000/1/1.0.0-1-1262617170606/7/7.6.6-7-72<2<1=1=0<0</=/=.<.<-=-=2B2B1C1C0B0B/C/C.B.B-C-C2H2H1I1I0 I0H0H/I/I.H.H-I-I2M2M1N1M1M/L/L.M.L.L-K- 08181939.9.:/:/;.;.<3<2<2=/=0=0>1>1<2<2;3;3:2: F8G8G9I9D9D:E:E;D;D<I<H<H=E=F=F>G>G<H<H;I;I:H:'},
train={23,13,'1+7+6+6,2,2-6-6.2.2/6/60202101H17172/2/3.37374.4.57576.6.77778.8/8/9797:.:.;-;2;1;1<,<,=+=0=0>*>+>+=,=,<-<-;.;.:6:6;8;7; 7;719192H2H39394R4R59596R6R79798R8:8:99998>8>9B9A9A:@:@;@8G8G9R9K9K:H:I:I;J;J9P9P:R:R;Q;R;R<R3P3P2R2R1P1P0R0R/O/O.R.G.G/ G/I/H/H0G0G-R-R,T,F,F+T+T,R,R4H4H1?1?0;0;/?/?.;.;1B1B0D0D/B/ ;:=:=;>;:;:<;<9<9=:=:>;>9>:>:?>?=?=@;@;?=?=>?>?=>=><?<=< C:F:F;G;B;B<C<C=B=B>C>C?B?G?E?E@D@D?F?F>G>G=F=F<G< L;O;O<P<K<K=L=L>K>L>L?P?N?N@M@M?O?O>P>P=O= 3<5<3<3=2=2>3>3?2?6?5?5@3@3?5?5>6>6=5='},
plane={23,12,'R*T*T+Q+Q,P,T,T-O-O.S.S/N/N0M0S0S1.1212252531314(4Q4)4)5(5(6)6)7(7(8)8)9(9(4,4,5B5B6C6.63637D7D8E8=8?8?9E9E:F:@:B:B;G;G< G<D<D7C7C6B6B4D4D5O5L5L6E6F6F7F4)4)3(3(2)2)1(1(0)0)/(/(4+4+3,3,2-2,2,4747383827274;4;3<3<2;2;4>4>3?3?2>2>4B4B3C3C2B2B4E4 E4E3G3G2F2F4I4I3R3R2S2I2I4545010;0 39494:3:3;4;4<5<2<2=5=4=4>3>'},
call={20,12,'3+A+A,B,2,2-4-3-3.1.1/2/0/0010/0/11112.2H2H3M3+3+4)4M4)4)6N6-6-7)7)8,8,9)9)64647C7B7B85859B9B6J6J7N7N8K8K9N9N6M6M5M6)6)4 )4+4+3.3.2:2:-;-9-:-:2D2D1F1E1E0C0C/D/C/C.B.B-C-A- /8282939.9.:/:/;.;.<3<2<2=/=/<2<2;3;3:2: E8H8H9I9D9D:E:E;D;D<I<H<H=E=E<H<H;I;I:H:'},
}function a.pic(aP,u,r,aV)local v=dZ[aP]if not v then return end
u,r=I(u)-v[1],I(r+a.oy)-v[2]if aV and v.x==u and v.y==r then for g=1,#v.p do a.g:polyline(v.p[g])end;return end
if aV then v.x,v.y,v.p=u,r,{}end
for N in v[3]:gmatch('%S+')do
local G={N:byte(1,-1)}
for g=1,#G do G[g]=G[g]-(G[g]>92 and 41 or 40)+(g%2==1 and u or r)end
if aV then v.p[#v.p+1]=G end
if#G==4 and not aV then a.g:line(G[1],G[2],G[3],G[4])else a.g:polyline(G)end
end
end
function R.dock()local cC=a.ru and{'Карта','Место','Герой','Дела','Дневник'}or{'Map','Place','Hero','Affairs','Journal'}
local cE={'map','place','hero','deals','journal'}a.cut(0,704,480,96);a.line(0,705,479,705)for o=1,5 do
local u=(o-1)*96
local cW=(a.screen==cE[o])or(o==1 and a.screen=='world')a.hit(u,706,96,94,function()a.open(cE[o],1);a.layerKey=nil end,cC[o])
if cW then a.ink(u+8,706,80,6)end
a.pic(o==3 and a.person and a.person.sex==2 and'lady'or cE[o],u+48,743,a.g.polyline~=nil)if cW then a.bold(u,774,cC[o],96,16,true)else a.text(u,774,cC[o],96,16,true)end
end
end
function R.skips(S)if not(a.Week and a.person and a.person.alive and a.playing())then return false end
a.cut(351,35,129,S-35)for o,h in ipairs({1,7})do
local u=352+(o-1)*64
a.ink(u,35,2,S-35)a.hit(u,35,64,S-35,function()R.live(h)end,o==1 and c(-4011)or c(-4012))local _=B((35+S)/2)-9
for g=1,o do
local j,G=u+33-o*7+(g-1)*13,{}for x=0,10 do local N=1+D(x,10-x)*2;local A,i=j,j+N;if x%2==1 then A,i=i,A end;G[#G+1]=A;G[#G+1]=_-6+x;G[#G+1]=i;G[#G+1]=_-6+x end
a.g:polyline(G)end
a.bold(u+2,_+8,o==1 and c(-4011)or c(-4012),61,15,true)end
return true
end
local function c3()local aU=ae and ae.loadIndex()a.header('LIFE 17   /   '..e.ver)a.icon(240,160,2)a.bold(8,258,c(-12495),464,29,true)
local bV=aU and aU.slots[aU.lastSlot or 0]local r=308
if bV then
a.btn(8,r,464,76,c(-12496)..bV.heroName..' · '..bV.dateStr,function()ae.loadSlot(bV.sid)end)r=r+86
end
a.btn(8,r,464,70,c(-12497),function()a.Guide.newGame()end)
a.btn(8,r+78,464,62,c(-12498),function()a.pending,a.nn,a.nd,a.start,a.draft=1,2,5,e.cfg.defaultStartYear or 1932,''a.candidate=nil;J.reroll()local L=a.Story
a.originPick=L and(1+B(a.now()/7)%#L.ORIGINS)or 1
a.screen=L and'origin'or'creator'
end)a.btn(8,r+148,228,62,c(-12499),a.go('slots'))a.btn(244,r+148,228,62,c(-12500),function()a.open('roster',2)end)if aU and aU.hasLegacy11 then
a.btn(8,r+218,464,56,c(-12501)..tostring(aU.legacySeed)..')',a.go('import11'))
end
a.btn(8,722,150,64,a.ru and'English'or'Русский',a.otherLang)a.btn(322,722,150,64,c(-12502),a.quit)a.btn(165,722,150,64,c(-3376),function()a.Guide.topic=nil;a.screen='help'end)end
local function eI()a.header(c(-12503))
a.wrap(c(-12504),84)a.btn(8,240,464,72,c(-12505),function()ae.importLegacy11(true,1)end)
a.btn(8,328,464,72,c(-12506),function()ae.importLegacy11(false,2)end)a.bottom(a.go('start'))end
local function e3(...)return(e.F[21018]or e.cold(21018,function()return c,ae,a end))(...)end
local function e_(...)return(e.F[21019]or e.cold(21019,function()return c,ae,R,a end))(...)end
local function ex()local f4=R.bio and ae.readCompletedBio(R.bio)a.header(c(-12534))a.wrap(f4 or c(-12535),80,444,26)
a.bottom(function()a.open('roster',3)end)end
local d8={2,3,5,7,9}local dN={{1925,{'33u','33u'}},{1945,{'33v','33v'}},
{1970,{'33w','33w'}},{1995,{'33x','33x'}},{9999,{'33y','33y'}},
}local function fU(...)return(e.F[21020]or e.cold(21020,function()return a,B,I end))(...)end
local function fY(u,r)for g=0,15 do
local n,x=g*math.pi/8,g%2==0 and 21 or 17
a.line(u+12*math.cos(n),r+12*math.sin(n),u+x*math.cos(n),r+x*math.sin(n))end
local ao={}for g=0,16 do local n=g*math.pi/8;ao[#ao+1],ao[#ao+2]=I(u+9*math.cos(n)),I(r+a.oy+9*math.sin(n))end
a.g:polyline(ao)for g=-2,6,2 do local j=math.sqrt(81-g*g);a.line(u+g*0.4,r+g,u+j,r+g)end
end
local function eT(...)return(e.F[21021]or e.cold(21021,function()return e,dN,J,c,d8,R,a,q,F,B,s,D,fU,fY end))(...)end
local function ez(...)return(e.F[21022]or e.cold(21022,function()return c,a,B end))(...)end
local function eA(...)return(e.F[22001]or e.cold(22001,function()return J,c,ae,R,a,F,s end))(...)end
function R.createLife()local f=a.candidate or J.reroll()local k=B(a.now())e.resetState()a.seed=tonumber(a.draft)or(1+(k*7+74219)%999983)if a.seed==0 then a.seed=1 end
a.hr=1+(a.seed*31+k)%99991
a.profile=a.mode or 1;a.chance=a.pendingChance or 6
a.nations=a.nn or 2;a.density=a.nd or 5
a.base=a.start or 1932;a.year=a.base;a.date(7);a.day=1;a.hour,a.minute=8,0;a.elapsed=0
a.atlasMode,a.debug,a.boat,a.car=false,false,false,false
a.logbook,a.logPages,a.pressPages={},0,0
a.gv=2
R.arch,R.walkMsg={},nil
ae.newGame()a.inGame=true
q.resize(a.pending or 1)q.gen()J.spawn(f)a.candidate=nil
q.updateRoutes()a.nav,a.savedDay,a.saveTaps={},0,0
a.dirty=true
a.open('place',1)ae.saveSlot(0,true)if a.Story and a.Story.pending then a.screen='story'end
end
local function cZ()R.createLife()if a.Past and#a.Past.before>1 then a.open('life',2)end
end
function R.startLife()local aU=ae.loadIndex()local b=aU.slots[0]if b then
a.confirm(c(-12582),b.heroName..', '..b.dateStr..c(-12583),cZ,c(-12584))
else cZ()end
end
local function eL(...)return(e.F[22002]or e.cold(22002,function()return c,R,a,B end))(...)end
local function c2()local cf=(a.screen=='world')q.prepare()q.showmap(cf)R.topBar(true)local b8=a.ink
local fT={
{function(u,r)a.pic('flag',u,r)end,a.go('spots'),c(-3009)},{function(u,r)a.pic('layers',u,r)end,a.go('layers'),c(-12590)},{function(u,r)b8(u-10,r-1,21,3);b8(u-1,r-10,3,21)end,function()if cf then a.screen='map';return end
local V=q.S(a.sel)if V and not q.Cities()[V].ghost and a.Town then a.Town.show(V);a.Town.back='map'else a.err=c(-12591)end
end,c(-12592)},
{function(u,r)b8(u-10,r-1,21,3)end,a.go('world'),c(-12593)},{function(u,r)a.pic('aim',u,r)end,function()a.sel=a.hero;a.center=a.hero;a.layerKey=nil;a.screen='map'end,c(-12594)}}for g,w in ipairs(fT)do
local r=327+49*(g-1)a.cut(422,r,52,45);a.card(422,r,51,44);a.hit(422,r,51,44,w[2],w[3])
w[1](448,r+22)end
a.cut(0,576,480,128);a.card(7,580,466,118)if q.drawMiniIcon then q.drawMiniIcon(a.sel,38,636)end
a.line(68,590,68,688)local G=q.city(a.sel)local V=q.S(a.sel)a.bold(78,588,G and q.title(G)or q.name(a.sel),222,22)local aH=G and V and ad.publicSummary(V)or nil
a.text(78,620,aH and(aH.popStr..' · '..aH.econTag)or q.temp(a.sel),222,17)local dy=q.routeSteps(a.sel)local cd=(aH and aH.badge and aH.badge~='')and(' · '..(aH.badge:match('^[^·]+ ·[^·]+')or aH.badge):gsub(' $',''))or''a.text(78,652,a.sel==a.hero and(c(-12595)..cd)
or(dy and dy>0)and(c(-12596)..math.ceil((q.routeCost(a.sel)or 5)/5)..c(-827)..cd)or(c(-12597)..cd),222,16)if a.sel==a.hero then
a.btn(306,586,160,104,am()and c(-12598)or c(-12599),function()a.open('place',1)end)
else
a.btn(306,586,160,50,G and c(-12600)or c(-12601),a.go('inspect'))a.btn(306,640,160,50,c(-1023),a.go('trip'))end
R.dock()if not cf then q.askMore()end
end
local function du(...)return(e.F[22003]or e.cold(22003,function()return ad,R,a,q end))(...)end
local function ey(...)return(e.F[22004]or e.cold(22004,function()return e,ad,c,R,a,q,F,am,bT,s end))(...)end
local function eJ(...)return(e.F[22005]or e.cold(22005,function()return ad,c,a,q,du end))(...)end
local function e6(...)return(e.F[22006]or e.cold(22006,function()return e,aq,J,ad,c,R,a,q,F,B,am,bT,s,I end))(...)end
local function em(...)return(e.F[22007]or e.cold(22007,function()return e,J,c,R,a,q,F,B end))(...)end
function R.eatRation()local f=a.person
if(f.rations or 0)<1 then a.err=c(-12670);return end
if f.satiety>=95 then a.err=c(-5667);return end
e.tx(function()f.rations=f.rations-1;f.satiety=F(f.satiety+40,0,100)end)end
function R.takeMeds()local f=a.person
if(f.meds or 0)<1 then a.err=c(-12671);return end
if(f.illness or 0)==0 then a.err=c(-12672);return end
e.tx(function()f.meds=f.meds-1;f.illness=f.illness-1;J.heal(f,8)end)a.err=f.illness==0 and c(-12673)or c(-12674)
end
local function eX()R.topBar(false)local f=a.person
local V=am()local G=q.city(a.hero)if not G or G.ghost then em(f);R.dock();return end
if a.Doom and a.Doom.door()then a.screen='scene';return end
ad.onArrive(V)local aH=ad.publicSummary(V)
local c4=a.Events and a.Events.here(V)[1]a.bold(16,84,q.title(G),448,24)a.text(16,118,aH.popStr..' · '..aH.econTag..' · '..q.temp(a.hero)..(c4 and(' · '..a.Events.title(c4))or''),448,18)a.tabs({c(-12675),c(-12676),c(-194),c(-12677)},{[4]=function()a.Town.show(V)end})
if a.filter==1 then
local l,bq,bp=a.Jobs and a.Jobs.current,a.Items,a.Biz
local fN=bq and bq.weeklyRoomRent(G)or 8
local fm=f.housing=='hotel'and c(-12678)or f.housing=='relatives'and c(-12679)or f.housing=='own'and c(-12680)
or bq and bq.lease and('$'..bq.lease.weekly..c(-151))or(c(-12681)..s(3,I(fN*0.65)))local bd=a.EduLaw
local fk={{c(-12682),{c(-12617),c(-12683),'go_walk'},
{c(-165),c(-12684),'shop'},{c(-124),fm,'housing'},{c(-137),(f.illness or 0)>0 and c(-12685)or c(-12686),'clinic'}},
{c(-12687),a.Trip and a.Trip.cur and{c(-3449),c(-12688)..a.Trip.cur.p..c(-466)..a.Trip.cur.n,'mission'}or{c(-149),l and('$'..l.weeklyPay..c(-151))or c(-12689),'jobs'},
{c(-6284),c(-12690),'gigs'},{c(-8956),bp and#bp.firms>0 and(c(-1300)..a.dollars(bp.firms[1].cash))or c(-12691),'business',bp and#bp.firms>0 and 1 or 2},
{c(-574),bd and#bd.loans>0 and c(-12692)or c(-12693),'bank'}},{c(-4133),{c(-174),bd and bd.course and c(-12694)or c(-12695),'edu_law'},
{c(-1025),bd and bd.legalCase and c(-12696)or c(-12697),'law'},{c(-125),a.Politics and a.Politics.mayorCid==V and c(-12698)or c(-12699),'politics'},
{c(-2756),c(-12700),'transit',1},{c(-175),a.Press.fresh()and c(-12701)or c(-12702),function()a.Press.view=nil;a.open('press',1)end},
{c(-2774),c(-12703),'underworld',1}},}local r=204
for K,T in ipairs(fk)do
a.bold(12,r,T[1],300,16);a.line(12+(T[1]and#T[1]>0 and 150 or 0),r+11,470,r+11);r=r+22
local g=0
for j=2,#T do
local b_=T[j];local ar=b_[3]
if type(ar)=='function'or e.screens[ar]then
local u=8+g%2*234;local t=r+B(g/2)*60
g=g+1
a.card(u,t,230,56,type(ar)=='function'and ar or function()a.open(ar,b_[4]or 1)end)a.bold(u+12,t+5,b_[1],208,20)a.text(u+12,t+31,b_[2],210,16)
end
end
r=r+B((g+1)/2)*60+4
end
elseif a.filter==2 then
du(V,207,61)else
local fG=a.Social and a.Social.townPeople(V)or{}for o,a5 in ipairs(fG)do
local r=208+(o-1)*82
a.card(8,r,464,76,function()a.Social.openTalk(a5)end)a.Face.who(13,r+4,0.62,a5)
a.bold(84,r+8,a5.name,238,20)a.text(84,r+34,a5.role..' · '..a.lower(a5.place),356,17)a.box(330,r+14,90,12);a.ink(332,r+16,B(86*F(a5.trust,0,100)/100),8)a.text(84,r+54,a.Social.friendTier(a5.trust),290,16)a.bold(446,r+22,'›',22,28)end
a.btn(8,624,464,62,c(-912)..aq.mayor(G),function()ad.record(V,'mayor',aq.mayor(G),c(-12704),true)if e.screens.politics then a.screen='politics'end
end)end
R.dock()end
local function eG(...)return(e.F[22008]or e.cold(22008,function()return J,c,R,a,q,F,B,am,s end))(...)end
local function eC(...)return(e.F[22009]or e.cold(22009,function()return e,c,R,a end))(...)end
local b5={rent={'06M','06M'},jobs={'02L','02L'},clinic={'029','029'},edu={'02k','02k'},mayor={'378','378'},price={'02S','02S'}}local function fa(g)if b5[g]then return c(b5[g][1],b5[g][2])end
local aj=tonumber(tostring(g):match('^item_(%d+)$'))local v=aj and a.Items and a.Items.def(aj)return v and c(v[2],v[3])or tostring(g)end
local function ft(h)local c_,cx=a.logbook or{},ae.pageSize
local an=(a.logPages or 0)*cx
local T=an+#c_-h+1
if T>an then return c_[T-an]end
local bX=B((T-1)/cx)+1
if R.arch.n~=bX or R.arch.g~=a.gid then R.arch={n=bX,g=a.gid,e=ae.readArchivePage('lg',bX)}end
return R.arch.e[T-(bX-1)*cx]or'—'end
local function eK(...)return(e.F[22010]or e.cold(22010,function()return ad,c,ae,R,a,q,F,fa,B,am,ft end))(...)end
function R.walkTo(ar)local ah,_=a.Way.start('foot',ar);if not ah and _ then a.err=_ end;return ah end
local function e5(...)return(e.F[22011]or e.cold(22011,function()return e,J,c,R,a,q,B,am,s end))(...)end
local function eO(...)return(e.F[22012]or e.cold(22012,function()return c,ae,a end))(...)end
local function e0(...)return(e.F[22013]or e.cold(22013,function()return c,R,a,q,B end))(...)end
local function eS(...)return(e.F[22014]or e.cold(22014,function()return e,c,ae,a end))(...)end
local function e2(...)return(e.F[22015]or e.cold(22015,function()return c,ae,a end))(...)end
local function eD(...)return(e.F[22016]or e.cold(22016,function()return e,c,ae,a,B end))(...)end
e.reg('ui_shell',{drawFallback=c3,dock=R.dock,startLife=R.startLife,createLife=R.createLife,screens={start=c3,import11=eI,slots=e3,roster=e_,bio=ex,
new=eT,code=ez,creator=eA,letter=eL,map=c2,world=c2,place=eX,go_walk=e6,city_item=ey,hero=eG,deals=eC,journal=eK,
trip=e5,inspect=eJ,layers=eO,season=e0,menu=eS,settings=e2,diagnostics=eD,}})
end
do
local a=e.V
local B,D,s,F=e.math.fl,e.math.min,e.math.max,e.math.clamp
local c=a.L
local q,J,ae=a.World,a.Hero,a.Store
local function y(t)return c(t[1],t[2])end
local M={topic=nil}a.Guide=M
local cU={{{'37z','37z'},{'37+','37+'},function(f)return f.housing~='none'end,'housing'},
{{'37-','37-'},{'380','380'},function()return a.Jobs.current~=nil or a.Biz and#a.Biz.firms>0 or a.Politics.mayorCid>0 end,'jobs'},
{{'381','381'},{'382','382'},function(f)return(f.weeksExp or 0)>=1 end,nil},
{{'383','383'},{'384','384'},function(f)return f.cash>=50 end,nil},{{'385','385'},{'386','386'},function(f)return(f.edu or 1)>=2 or a.EduLaw.course~=nil end,'edu_law'},
{{'387','387'},{'388','388'},function()return#a.Know.contacts>=2 end,'place'},
{{'389','389'},{'38A','38A'},function(f)return a.Goal and a.Goal.chosen()>=3 or f.housing=='own'or a.Biz and#a.Biz.firms>0 or a.Family and a.Family.p~=nil or a.Politics.mayorCid>0 end,'goals'},
}function M.nextStep()for g,b in ipairs(cU)do if not b[3](a.person)then return g,b end end end
local d7={{{'38B','38B'},{'38C','38C'}},{{'38D','38D'},{'38E','38E'},{
{'38F','38F'},
{'38G','38G'},
{'38H','38H'},{'38I','38I'}}},
{{'38J','38J'},{'38K','38K'},{{'38L','38L'},
{'38M','38M'},{'38N','38N'},
{'38O','38O'}}},{{'38P','38P'},{'38Q','38Q'},{
{'38R','38R'},{'38S','38S'},
{'38T','38T'},
{'38U','38U'}}},{{'38V','38V'},{'38W','38W'},{
{'38X','38X'},{'38Y','38Y'},
{'38Z','38Z'},{'38a','38a'},
{'38b','38b'},
{'38c','38c'}}},
{{'38d','38d'},{'38e','38e'},{{'38f','38f'},
{'38g','38g'},{'38h','38h'},
{'38i','38i'}}},{{'38j','38j'},{'38k','38k'},{
{'38l','38l'},{'38m','38m'},
{'38n','38n'},{'38o','38o'}}},
{{'1SV','1SV'},{'38p','38p'},{{'38q','38q'},
{'38r','38r'},{'38s','38s'}}},
{{'38t','38t'},{'38u','38u'},{{'38v','38v'},
{'38w','38w'},
{'38x','38x'},
{'38y','38y'}}},{{'38z','38z'},{'38+','38+'},{
{'38-','38-'},{'390','390'}}},
{{'391','391'},{'392','392'},{{'393','393'},
{'394','394'},
{'395','395'}}},{{'396','396'},{'397','397'},{
{'398','398'},{'399','399'},
{'39A','39A'},
{'39B','39B'},
{'39C','39C'}}},{{'39D','39D'},{'39E','39E'},{
{'39F','39F'},
{'39G','39G'},
{'39H','39H'}}},{{'39I','39I'},{'39J','39J'},{
{'39K','39K'},
{'39L','39L'}}},
{{'39M','39M'},{'39N','39N'},{{'39O','39O'},{'39P','39P'},
{'39Q','39Q'}}},
{{'39R','39R'},{'39S','39S'},{{'39T','39T'},
{'39U','39U'},{'39V','39V'}}},
{{'39W','39W'},{'39X','39X'},{{'39Y','39Y'},
{'39Z','39Z'},
{'39a','39a'},
{'39b','39b'}}},{{'1z5','1z5'},{'39c','39c'},{
{'39d','39d'},
{'39e','39e'},
{'39f','39f'}}},
{{'39g','39g'},{'39h','39h'},{{'39i','39i'},
{'39j','39j'},{'39k','39k'},
{'39l','39l'}}},
{{'39m','39m'},{'39n','39n'},{{'39o','39o'},
{'39p','39p'},{'39q','39q'}}},
}local function eF(...)return(e.F[22017]or e.cold(22017,function()return e,M,c,cU,y,d7,a,B,D end))(...)end
function M.newGame()a.draft='';a.candidate=nil;a.originPick=1;M.hid=nil;a.screen='pick'end
local function eW(...)return(e.F[22018]or e.cold(22018,function()return M,J,c,ae,a,B end))(...)end
local function bo(h)return function()a.UI.live(h)end end
local b2={{'page',{'3A0','3A0'}},{'day',{'3A1','3A1'},bo(1)},{'week',{'3A2','3A2'},bo(7)},{'month',{'08N','08N'},bo(30)},{'rest',{'3A3','3A3'},function()if a.Week.pendingAny()then return bo(1)()end;local aA;e.tx(function()a.Week.restDay()end);a.err=c(-12932)end},
{'eat',{'3A5','3A5'},function()local f=a.person
if q.S(a.hero)and f.cash>=a.Civic.at(2)then if f.satiety>=92 then a.err=c(-5667)elseif a.Week.spend(45)then e.tx(function()f.cash=f.cash-a.Civic.at(2);f.satiety=D(100,f.satiety+42)end);a.err=c(-12934)..f.satiety..'.'end
elseif(f.rations or 0)>0 then a.UI.eatRation()else a.err=c(-12935)end
end},{'back',{'00B','00B'},function()a.back()end},{'save',{'3A8','3A8'},function()if ae.saveSlot(0,true)then a.err=c(-12937)end end},
{'map',{'3AA','3AA'},function()a.open('map',1)end},{'place',{'3AB','3AB'},function()a.open('place',1)end},{'hero',{'34O','34O'},function()a.open('hero',1)end},{'deals',{'10a','10a'},function()a.open('deals',1)end},{'body',{'3AC','3AC'},function()a.screen='body'end},
{'plan',{'3AD','3AD'},function()local z=q.S(a.hero);if z then a.Town.show(z)else a.err=c(-12942)end end},{'none',{'3AF','3AF'},function()end},}a.keys={up=1,down=1,page=true}M.ACT=b2
function M.press(g)
local n=b2[a.keys[g]or 1]if not n or n[1]=='page'or not a.playing()then return false end
if a.keys.page and(a.pageMax or 1)>1 then return false end
n[3]()return true
end
local function eM(...)return(e.F[22019]or e.cold(22019,function()return b2,M,c,ae,y,a end))(...)end
e.reg('guide',{screens={help=eF,pick=eW,keys=eM}})
end
local a=e.V
local B,aC,s,I,F=e.math.fl,e.math.abs,e.math.max,e.math.round,e.math.clamp
local c=a.L
function a.stop()local l=a.task
a.task=nil
if l and l.building then
a.report={peak=l.peak,slow=l.slow,auto=l.auto,taps=l.taps,code=a.seed}
end
if l and l.ticking and ctx and ctx.set_tick then pcall(ctx.set_tick,ctx,0)end
end
function a.repaint(bK)if not ctx or not ctx.invalidate then return end
a.paints=(a.paints or 0)+(bK and 3 or 1)if a.paints>=12 or(bK and(a.screen=='map'or a.screen=='start'))then
a.paints=0
if pcall(ctx.invalidate,ctx,'full')then return end
end
ctx:invalidate()end
function a.autosave(bK)if not a.dirty or not a.Store or a.inGame==false then return end
a.saveTaps=(a.saveTaps or 0)+1
if bK or a.elapsed~=a.savedDay or a.saveTaps>=6 then
a.savedDay,a.saveTaps=a.elapsed,0
a.tidy(true)local ah,ev=pcall(a.Store.saveSlot,0,false)if not ah or not ev then a.clean();pcall(a.Store.saveSlot,0,false)end
end
end
function a.schedule(l)if l.pending or l.ticking then return end
if ctx and ctx.after and not l.tryTick then
l.pending=true
local ah,cA,i=pcall(function()
return ctx:after(l.hush and 1 or 25,function()if a.task==l and l.pending then l.pending=false;l.auto=l.auto+1;a.step()end
end)end)if ah and cA~=false and not i then return end
l.pending=false
end
if ctx and ctx.set_tick then
local ah,cA,i=pcall(ctx.set_tick,ctx,50)l.ticking=ah and cA~=false and not i
end
end
function a.tidy(k)local _=a.mem()if not _ or _<(a.gcBase or 0)*(k and 1.04 or 1.15)then return end
if pcall(function()ctx.gc:collect()end)then a.gcBase=a.mem()or _ else a.gcBase=1e9 end
end
function a.clean()if e.mods.townart then e.mods.townart.reset()end
if a.House then a.House.forget()end
if a.Plant then a.Plant.forget()end
if a.Pen then a.Pen.forget()end
if a.Scene then a.Scene.shut()end
e.coldShut();e.coldDrop()a.bigNow,a.gcBase=nil,0
a.tidy()end
function a.full(i)return tostring(i):find('memory',1,true)~=nil end
function a.quit()if a.playing()and a.inGame and a.Store then a.Store.saveSlot(0,true)end
a.err=c(-12949)a.leaving=true
end
local function c0()if not a.leaving or a.task then return end
a.leaving=nil
local function ba(G)return G and(pcall(function()G:quit()end)or pcall(function()G.quit()end))end
local K=ba(ctx)or ba(ctx and ctx.system)end
function a.step(di)local l=a.task
if not l then return end
l.started=a.now();l.left=di and 220 or 110
local ah,ds=coroutine.resume(l.co)local k=a.now()l.slow=s(l.slow,k-l.started)local dj=a.mem()if dj then l.peak=s(dj,l.peak or 0);a.tidy()end
if not ah or coroutine.status(l.co)=='dead'then
a.stop();e.coldShut()
if not ah then
a.failure=tostring(ds);a.resetHits()elseif not l.loading then
a.autosave(l.from~=a.screen)end
a.repaint(l.from~=a.screen)c0()return ds
end
a.schedule(l)if di and not l.hush or(not l.pending and not l.ticking)or(k-l.paint>=(l.hush and 1500 or 350))then
l.paint=k
a.repaint()end
return true
end
function a.run(al,dh)if not ctx or(not ctx.set_tick and not ctx.after and not ctx.clock)then
local c8=a.screen
local x=al()if not dh then a.autosave(c8~=a.screen)end
a.repaint(c8~=a.screen)c0()return x
end
a.quiet=nil
a.task={from=a.screen,paint=a.now(),co=coroutine.create(al),phase=1,loading=dh,auto=0,taps=0,slow=0}return a.step()end
function a.busy(a3)a.g=a3;a3:clear(0)a.oy,a.frameOn,a.err=0,nil,nil
local l=a.task
if a.failure then
a.header(c(-12950))
a.wrap(tostring(a.failure),110)a.text(16,620,c(-12951),448,20,true)return
end
local d4={'Подготовка','Ландшафт','Границы','Поселения','Дороги','Производство','Бюджеты','Население','Маршруты','Карта'}
local d3={'Preparing','Terrain','Borders','Settlements','Roads','Industry','Budgets','Population','Routes','Map'}if not l.building and not l.hush and a.person then
local f=a.person
a.bold(16,150,a.cancel and c(-12952)or c(-12953),448,30,true)
a.text(16,205,a.stamp(0)..(a.busySub and('  ·  '..a.busySub)or''),448,21,true)a.line(40,246,440,246)a.text(40,262,c(-2962),150,21);a.bold(198,262,a.dollars(f.cash or 0),240,22)a.bar(304,c(-7),f.health or 0,100)a.bar(346,c(-8),f.energy or 0,100)
a.bar(388,c(-9),f.satiety or 0,100)a.bar(430,c(-5302),100-(f.stress or 0),100)a.btn(40,560,400,76,c(-12954))a.text(16,650,c(-12955),448,17,true)return
end
a.header('Life17  '..e.ver)
if l.hush then a.text(10,340,c(-12956),460,30,true);return end
a.text(10,200,l.building and c(-12957)or c(-12958),460,30,true)a.text(12,285,(a.ru and d4 or d3)[l.phase]or'...',456,23,true)
for g=1,10 do
local u=35+41*(g-1)if g<=(l.phase or 1)then a.ink(u,350,36,18)else a.box(u,350,36,18)end
end
a.box(8,706,464,75)a.text(12,729,c(-12589),456,23,true)end
function a.home()a.stop();a.failure=nil;a.layerKey=nil;a.resetHits();e.coldHold(0)
a.inGame,a.cancel,a.dlg,a.nav,a.err=false,nil,nil,{},nil
if a.Store then a.Store.index=nil;a.Store.loadIndex()end
a.screen='start'if ctx and ctx.invalidate then ctx:invalidate()end
end
local dY={start=1,import11=1,new=1,code=1,creator=1,pick=1,letter=1,origin=1,bio_end=1,obit=1,heir=1,
map=1,world=1,place=1,hero=1,deals=1,journal=1}local bG={shift_event=1,week_report=1,friend_req=1,job_leave=1,biz_event=1,confirm=1,bio_end=1,obit=1,prison=1,escape=1,mug=1,burgle=1,way=1,front=1,story=1,world_event=1,scene=1,heir=1}local bs={map=1,world=1,place=1,hero=1,deals=1,journal=1,start=1}
local d6={press=1,jobs=1,transit=1,care=1,business=1,underworld=1,roster=1,spots=1,town_sum=1,wards=1,housing=1,life=1,mayor_office=1}function a.playing()if a.inGame==nil then return a.person~=nil and a.World~=nil and#(a.World.Cities()or{})>0 end
return a.inGame and a.person~=nil
end
e.screens.confirm=function()local v=a.dlg
if not v then a.screen=a.playing()and'place'or'start';return end
a.header(v.title)local r=a.wrap(v.text,120,444,28)r=s(r+30,320)a.btn(8,r,464,76,v.yes or c(-12959),function()a.dialogAnswer(true)end)a.btn(8,r+92,464,76,c(-12589),function()a.dialogAnswer(false)end)
a.text(16,r+186,c(-12960),448,17,true)end
local dO={obit=1,prison=1,plea=1,escape=1,bio_end=1,menu=1,slots=1,roster=1,bio=1,start=1,new=1,code=1,creator=1,pick=1,face=1,keys=1,letter=1,origin=1,import11=1,
diagnostics=1,confirm=1,week_report=1,friend_req=1,biz_event=1,story=1,world_event=1,scene=1,heir=1,help=1}local function c7(b)if a.inGame and a.person and a.person.alive and a.Way and a.Way.film then local E=a.Way.force(b);if E then return E end end
if dO[b]or not a.inGame or not a.person then return nil end
if not a.person.alive then return e.screens.bio_end and'bio_end'end
if a.EduLaw and(a.EduLaw.prisonDays or 0)>0 then return'prison'end
if a.Army and a.Army.locked()then return b~='hands'and'front'or nil end
if a.Runs and a.Runs.locked()then return not(b=='hands'and a.Runs.cur.broken)and'run'or nil end
if a.Way then return a.Way.force(b)end
end
local function eU()a.resetHits()a.g:clear(0)a.oy,a.toastShown,a.backFn=0,false,nil
a.pageMax,a.tabCount,a.tabActions=1,0,nil
a.screen=c7(a.screen)or a.screen
local b=a.screen
a.frameOn=(not dY[b]and a.playing())or nil
a.frameModal=bG[b]~=nil or b=='run'and a.Runs.locked()a.frameTabs=d6[b]~=nil
local al=e.screens[b]if al then
al()elseif e.mods.ui_shell and e.mods.ui_shell.drawFallback then
e.mods.ui_shell.drawFallback()else
a.header('Life17  '..e.ver)a.info(2,c(-12961)..tostring(b))
a.bottom(a.go('start'))end
if a.screen~=b then return false end
a.oy=0
if a.frameOn and not a.frameModal and e.mods.ui_shell then e.mods.ui_shell.dock()end
if a.err and not a.toastShown then
local r=bs[b]and b~='start'and 79 or 4
a.cut(6,r,468,46);a.toast(r,46)end
a.frameOn=nil
return true
end
local function fr(b)if b==a.lastScreen then return end
local an=a.lastScreen;a.lastScreen=b
if not an then return end
if b~='town'and e.mods.townart then e.mods.townart.reset()end
if a.Iso then a.Iso.out={}end
if a.Pen then a.Pen.forget()end
if b~='home_up'and a.House then a.House.forget()end
if b~='plant'and a.Plant then a.Plant.forget()end
a.tidy(true)end
local function bv()fr(a.screen)for K=1,4 do if eU()then return end end
end
a.redraw=bv
function a.back()local i=a.nav[#a.nav]
if i then a.screen=i[1]elseif a.playing()then a.screen=a.World and a.World.S(a.hero)and'place'or'map'else a.screen='start'end
end
local function f_(a0,bh,bt)local b=a.screen
local dB=a.navFilter
a.navFilter=nil
if b==a0 or b=='confirm'then return end
for g=#a.nav,1,-1 do
local i=a.nav[g]if i[1]==b then
for l=#a.nav,g,-1 do a.nav[l]=nil end
if not dB and a.filter==bh then a.filter,a.page=i[2],i[3]end
if bs[b]then a.nav={}end
return
end
end
if bs[b]then a.nav={}elseif not bG[a0]then a.nav[#a.nav+1]={a0,bh,bt}end
if not dB and a.filter==bh then a.filter=1 end
if a.page==bt then a.page=1 end
end
local function aF(al)local a0,bh,bt=a.screen,a.filter,a.page
if a0=='confirm'and a.dlg then a0,bh,bt=a.dlg.from,a.dlg.filter,a.dlg.page end
a.navFilter=nil
local x=al()f_(a0,bh,bt)
return x
end
a.act=aF
local function da(g)local a1=(g=='up'or g=='left')and-1 or(g=='down'or g=='right')and 1 or 0
a.err=nil
if g=='back'then
if a.screen=='confirm'then a.dialogAnswer(false);return true end
if bG[a.screen]then return true end
if a.screen=='world'then a.screen='map';a.layerKey=nil;return true end
if bs[a.screen]then return false end
a.back()return true
end
if a1==0 then
if g=='ok'and a.screen=='confirm'then a.dialogAnswer(true);return true end
return false
end
if a.sideOff then return false end
if a.screen=='confirm'then a.dialogAnswer(a1==1);return true end
if not bG[a.screen]and not(a.Runs and a.Runs.locked())and a.Guide and a.Guide.press(a1==1 and'down'or'up')then return true end
if(a.pageMax or 1)>1 then
a.page=F((a.page or 1)+a1,1,a.pageMax)return true
end
if(a.tabCount or 0)>1 then
local h=(a.filter-1+a1)%a.tabCount+1
if a.tabActions and a.tabActions[h]then a.tabActions[h]()else a.filter=h;a.page=1 end
return true
end
if(a.screen=='map'or a.screen=='world')and a.World then
local bN=a.World.Cities()local bO=a.World.S(a.sel)or(a1==1 and 0 or#bN+1)for K=1,#bN do
bO=(bO-1+a1)%#bN+1
local o=bN[bO]and a.World.cityHex and a.World.cityHex(bO)if o then a.sel,a.center,a.layerKey=o,o,nil;return true end
end
return true
end
return false
end
local ck,cl
local function co(i)local u,r=i.x or 0,i.y or 0
if i.phase=='down'then ck,cl=u,r;return true end
if i.phase~='up'then return true end
a.err=nil
local aT,t=u-(ck or i.down_x or u),r-(cl or i.down_y or r)ck,cl=nil,nil
if aC(aT)+aC(t)>30 and a.screen=='map'and a.World then
local n,w=a.World.xy(a.center)if aC(aT)>=aC(t)and aC(aT)<40 then aT=aT<0 and-80 or 80 end
a.center=1+F(F(n,2,a.cols-3)-I(aT/80),2,a.cols-3)+a.cols*F(F(w,3,a.rows-4)-I(t/69),3,a.rows-4)a.layerKey=nil
return true
end
if aC(aT)+aC(t)>90 and(a.pageMax or 1)>1 then
local v=(aC(aT)>aC(t)and aT or t)<0 and 1 or-1
a.page=F((a.page or 1)+v,1,a.pageMax)return true
end
for o=1,a.hitCount do
local S=a.hits[o]if u>=S[1]and r>=S[2]and u<S[1]+S[3]and r<S[2]+S[4]then
S[5](u,r)return true
end
end
if(a.screen=='map'or a.screen=='world')and a.tileCount>0 then
for g=1,a.tileCount do
local cy=a.tiles[g]local cH,f5,f0=cy&0x1FF,(cy>>9)&0x3FF,(cy>>19)&0xFFF
local cc,cX=aC(u-cH),aC(r-f5)if(a.screen=='world'and cc<=230/a.cols and cX<=226/a.rows)or(a.screen=='map'and cc<=40 and cX<=46-cc*23/40)then
a.sel=f0
if a.screen=='world'or cH<36 or cH>444 then a.center=a.sel;a.screen='map'end
a.layerKey=nil
break
end
end
end
return true
end
local dt,de,cq={},nil,-1000
local function fn(i)local bY=i.phase or i.state
if bY==nil or bY=='down'or bY=='press'then dt[i.key or'']=true
elseif bY~='up'or dt[i.key or'']then return false end
local k=a.now()if k>0 and i.key==de and k-cq<250 and k>=cq then return false end
de,cq=i.key,k
return true
end
function on_load(z)ctx=z or ctx;a.canFilm=ctx and ctx.after~=nil;a.home()end
function on_tick(z)ctx=z or ctx;local l=a.task;if l and l.ticking then l.auto=l.auto+1;a.step()end end
function on_resume(z)ctx=z or ctx;if a.task then a.step()end end
function on_draw(z,a3)ctx=z or ctx
if a.task or a.failure then a.busy(a3);return end
if a.mapGo then a.mapGo=nil;if a.World.drawMore(a3)then return end end
a.g=a3
local ah,i=pcall(bv)if not ah and a.full(i)then a.clean();ah,i=pcall(bv)end
a.oy,a.frameOn=0,nil
e.coldShut()a.mem()if not ah then
a.resetHits();a3:clear(0)a.text(14,12,c(-12962)..tostring(a.screen),450,22)a.wrap(tostring(i),80,440,24)a.btn(8,500,464,70,c(-12963),function()a.nav={};a.screen=a.playing()and'map'or'start'end)
end
end
local dW=setmetatable({},{__index=function()return function()end end})local dT={houses=1,front=1,town=1,home_up=1,plant=1,run=1,fight=1,hands=1,burgle=1,mug=1,gig=1,escape=1,way=1}local function f8()local l=a.task
if not l then return end
local E=c7(a.screen);if E then a.screen=E end
local bk=e.seenScreens or{};e.seenScreens=bk
if not dT[a.screen]and(not e.shelf or bk[a.screen])then return end
bk[a.screen]=true
local b,T=a.screen,a.g
l.hush,a.dry,a.g=true,true,dW
local ah,i=pcall(bv)if not ah and a.full(i)then a.clean();a.screen=b;pcall(bv)end
a.g,a.dry,l.hush=T,nil,nil
a.oy,a.frameOn=0,nil
a.screen=b
end
local dG={map=1,world=1,town=1,home_up=1,plant=1,burgle=1,hands=1,fight=1,front=1,run=1,way=1,escape=1}
local function fS()local b=a.screen
if not dG[b]or a.bigNow==b then return end
a.bigNow=b
if b~='town'and e.mods.townart then e.mods.townart.reset()end
if b~='home_up'and a.House then a.House.forget()end
if b~='plant'and a.Plant then a.Plant.forget()end
if a.Pen then a.Pen.forget()end
e.coldDrop(40)a.gcBase=0
end
local function bw(x)if a.swapTo then local f1=a.swapTo;a.swapTo=nil;a.task=nil;_G.L17swap(f1);return x end
if x and a.World and a.playing()then
fS()local l=a.task;if l then l.hush=true end
a.rest()a.World.prepare()if l then l.hush=nil end
if a.inGame then f8()end
end
return x
end
a.ready=bw
function on_input(z,i)ctx=z or ctx
a.mapGo,a.mapMore=nil,nil
local aw=i.type=='key'if aw and not fn(i)then return true end
if a.failure then
if aw or i.phase=='up'then a.home()end
return true
end
if a.task then
if aw or(i.type=='pointer'and i.phase=='up')then
local l=a.task
local r=i.y or 0
if l.hush then a.step(true);return true end
if aw or(l.building and r>=706)or(not l.building and r>=545 and r<700)then
if l.building then a.home()else a.cancel=true;a.step(true)end
else
l.taps=l.taps+1;a.step(true)
end
end
return true
end
if aw then
local fP=bs[a.screen]and a.screen~='world'if i.key=='back'and fP then a.err=nil;return false end
return a.run(function()return bw(aF(function()return da(i.key)end))end,false)end
if i.type~='pointer'then return false end
if i.phase~='up'then return co(i)end
return a.run(function()return bw(aF(function()return co(i)end))end,false)end
function on_leave()if not a.task and not a.failure and a.Store and a.playing()and a.inGame and a.dirty then
a.Store.saveSlot(0,true)
end
end
if _G.__TEST then _G.App=e;e.handlePointer=co;e.handleKey=da end

end}