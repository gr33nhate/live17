return function()
local e=L17
do
local a=e.V
local C,D,t,I,G=e.math.fl,e.math.min,e.math.max,e.math.round,e.math.clamp
local c=a.L
local q,O,A,T,aa,aj=a.World,a.EduLaw,a.Scene,a.Politics,a.Know,a.Civic
local o=A.dice
local function z(r)return c(r[1],r[2])end
local function k()return a.elapsed or 0 end
local function aS(X)return q.title(q.Cities()[X])end
local d={s={r={},n=1}};a.Mogul=d
d.BANK,d.PAPER,d.CHARTER=80000,25000,12000
local function aE(h)local b=h>=1e6 and 50000 or h>=1e5 and 5000 or h>=1e4 and 500 or h>=1000 and 50 or 5;return t(5,I(h/b)*b)end
d.sum=aE
local function a7(h)local f=a.person;if f.cash<h then a.err=c('ø ')..a.dollars(h)..'.';return true end end
local function aC(h)a.person.cash=t(0,a.person.cash-h)end
local function aX(p)return a.person.stats[p]or 5 end
local function aY(p,aO)return o(100)<=G(aO+aX(p)*6,6,93)end
local function bM(X)return aj.econState(q.Cities()[X]).id end
local function aW(S,b)a.log(S,b)end
local function cC(h)return h>1000 and I(1000+(h-1000)*0.67)or h end
function d.worth()local b,h=d.s,0;if b.b then h=h+d.bankValue(b.b)end;if b.p then h=h+d.paperValue(b.p)end;for M,v in ipairs(b.r)do h=h+d.railValue(v)end;return h end
local bB={{{'áe]'},0.5,0.135,0.4,2},{{' '},0.74,0.138,1,6},{{''},0.88,0.152,1.25,7}}d.LEND=bB
function d.loans(B)return t(0,I((B.cap+B.dep)*bB[B.lv][2])-(B.own or 0))end
function d.vault(B)return t(0,B.cap+B.dep-d.loans(B)-(B.own or 0))end
function d.bankValue(B)return t(0,I(B.cap*(0.75+B.tr/250)-(B.own or 0)))end
function d.openBank(...)return(e.F[8010]or e.cold(8010,function()return e,c,d,T,a,q,G,C,aW,aC,a7,aS end))(...)end
function d.depTarget(B)return D(B.cap*(0.6+0.085*B.tr),T.flow(B.c).pay*2)end
function d.ruin(...)return(e.F[8011]or e.cold(8011,function()return c,O,d,T,a,aW,t,D,aC,I,aE,aS end))(...)end
local function d9(...)return(e.F[8012]or e.cold(8012,function()return c,bB,d,A,a,G,o,bM,aW,t,I,cC end))(...)end
function d.run(B)local h=aE(B.dep*(30+o(30))/100);return A.push('mg_run',{c=B.c,sum=h,m=a.dollars(h)})end
local function fv(B,h)local r=d.vault(B);local bw=t(0,h-r)if bw>a.person.cash then local fb=d.ruin(c('TBDSBôNñF y+.'));return c('ıUÏ QZEEeÒNÏE L+G÷eôNÁhKJ*HËHOGĞ‘×íçCNFÄ Xò')..a.dollars(fb)..'.'end
aC(bw);B.cap=B.cap+bw;B.dep=t(0,B.dep-h);B.tr=G(B.tr+14,0,95)return c('ÛòtFEğGşPLrVoBñïdIÒtACUjAAoVQAÙùj.')..(bw>0 and c(' ÷ØP@YæZA')..a.dollars(bw)..'.'or'')
end
function d.move(h)local B,f=d.s.b,a.person;if not B then return false end
if h>0 then if a7(h)then return false end elseif B.cap+h<t(20000,B.dep*0.08)or d.vault(B)<-h then a.err=c('ìuPSM@LÈØ@UÏRCUC8% XPàVFAuAYÎ ÈWÑ„FBÉİ+M.');return false end
return e.tx(function()f.cash=f.cash-h;B.cap=B.cap+h;return true end)end
function d.borrow(h)local B,f=d.s.b,a.person;if not B then return false end
if h>0 then
if h>d.vault(B)*0.7 then a.err=c('÷çEWÑ„CNfáJ]CH×E@Y.');return false end
if(B.own or 0)+h>B.cap then a.err=c('şdr+SqÇJİöGĞ‘çCØÏETMJBuRCêD.');return false end
else h=-D(-h,B.own or 0);if h==0 or a7(-h)then return false end end
return e.tx(function()f.cash=f.cash+h;B.own=(B.own or 0)+h;return true end)end
local function a8(X)return T.flow(X).pay/1000 end
function d.railFull(n,B,fj)return 28*math.sqrt(a8(n)+a8(B))*(0.75+D(fj,14)/16)end
local function fB(n,B,cq)
local h=0
for g=2,#cq do local p=cq[g];h=h+(({1,1.45,2.3})[q.T(p)or 1]or 1)+(q.stream(p,cq[g-1])and 0.8 or 0)end
return aE((h*21000+60000)*(0.55+math.sqrt(a8(n)+a8(B))/150))end
function d.find(aH)for g,v in ipairs(d.s.r)do if v.id==aH then return v,g end end end
function d.routes(...)return(e.F[8013]or e.cold(8013,function()return d,a,q,k,fB,I end))(...)end
local b1={[-1]={{'Á'},0.82,1.14},[0]={{''},1,1},[1]={{''},1.22,0.79}}
d.FARE=b1
function d.take(v)local F=b1[v.fare or 0]local g=({boom=1.18,stable=1,stagnant=0.9,decline=0.66})local bO=v.full*((g[bM(v.a)]or 1)+(g[bM(v.b)]or 1))/2
return bO*F[2]*D(1.05,F[3])*(0.7+0.03*v.q),bO*0.34+v.cost*0.034/52
end
function d.railValue(v)return I(v.p<100 and(v.paid or 0)*0.45 or v.cost*(0.45+0.04*v.q))end
function d.railFix(v)return aE(v.cost*0.009*(10-v.q))end
function d.lay(...)return(e.F[8014]or e.cold(8014,function()return e,c,d,a,q,aW,aC,I,a7,aE end))(...)end
function d.line(v)return aS(v.a)..' â€“ '..aS(v.b)end
local function fC(...)return(e.F[8015]or e.cold(8015,function()return aj,c,d,T,A,q,o,aW,t,D,k,aC,I,cC end))(...)end
local cR={{{''},1},{{''},1},{{'TPSÇ'},1}}d.TONE=cR
function d.readers(X)local h,eh=0,q.Cities()[X].country;for p,H in ipairs(q.Cities())do if not H.ghost and H.d then h=h+(H.d.work or 0)^0.7*(p==X and 2.2 or H.country==eh and 1 or 0.25)end end;return 58*math.sqrt(h)end
function d.paperTarget(j)local h=j.reach or 3000;return h*(j.tone==1 and 0.25+j.cr/110 or j.tone==2 and 0.45+j.cr/130 or 0.4+j.cr/220)*(1+D(0.3,(j.star or 0)/100))end
function d.paperValue(j)return I(6000+j.circ*2.6*(0.5+j.cr/100))end
local function fu(...)return(e.F[8016]or e.cold(8016,function()return d,T,A,G,o,bM,C,t,k,aC,I,cC end))(...)end
function d.suit(j,cF)local h=a.Foe.somebody(nil,o(2)==1);local Y=aE(1500+j.circ*0.35);return A.push('mg_suit',{n=cF or h,c=j.c,sum=Y,m=a.dollars(Y)})end
function d.openPaper(...)return(e.F[8017]or e.cold(8017,function()return e,c,d,a,q,aW,aC,I,a7,aS end))(...)end
local function ch()if not a.Rival then return end;for M,F in ipairs(a.Biz.firms)do local v=a.Rival.of(F);if v and v.m~='gone'then return F,v end end end
d.DO={{{'Ğ d+V&'},function()return G(28+aX(4)*6,10,92)end,function(j)j.cr=D(97,j.cr+9);j.circ=I(j.circ*1.08);T.addFame(j.c,6);return c('ø ,   ,     . ø  . ı +9.')end,function(j)
d.suit(j);return c('Ğœá îJ[ëÃGÀ~*zÁW ohAØQ^.')end},{{'÷ù  '},function()return G(45+aX(5)*5,10,94)end,function(j)
j.circ=I(j.circ*1.16);j.cr=t(3,j.cr-8);return c('ûĞ B+îJBK~üGĞ dËZA@ÇAÔOGĞ *H[@ÈoLöGıVLC-8.')end,function(j)
j.cr=t(3,j.cr-13);return c('Ğ BdFAÌIePSÍÕ uVGıVLC-13.')end},{{'ÀiN oBÆLØhKÓ'},function(j)return G(20+I(j.cr*0.6)+aX(5)*2,10,94)end,function(j)
for x,H in ipairs(q.Cities())do if not H.ghost and(x==j.c or H.country==q.Cities()[j.c].country)then T.addFame(x,x==j.c and 12 or 6)end end;j.cr=t(3,j.cr-4);return c('õdŞ=öëÙùGÀiNŞêÎfæ& ÏEÉPd pVJGĞ˜Ã]DIÄHBEhDOó')end,function(j)
j.cr=t(3,j.cr-7);T.addFame(j.c,-4);return c('şPLPtrNj*zpVòFêCtFCÍÙ.')end},{{'Ğ£ÖL&T'},function(j)return G(25+I(j.cr*0.4)+aX(4)*3,8,92)end,function(j)
local F,v=ch();v.s=t(5,v.s-18);v.sh=D(95,v.sh+9);j.cr=t(3,j.cr-5);return c('÷QRJdIûşwNrŞ ')..v.n..c('üGøGÀËQSALAÙù.')end,function(j)
local M,v=ch();j.cr=t(3,j.cr-9);d.suit(j,v.n);return c('ÀY îJ[ôDGõd*zdZAäñÖAKòW.')end,function()return ch()~=nil end,{'NWL&VPÍÌ'}},
{{'Ğ£KÖàVÍ×T'},function(j)return G(15+I(j.cr*0.8),8,95)end,function(j)local B=d.s.b;B.tr=D(95,B.tr+12);j.cr=t(3,j.cr-3);return c('û÷Ñ„ : , ,  ü. ı  . ı   +12.')end,function(j)
local B=d.s.b;B.tr=t(2,B.tr-8);return c('Ğ“e sJ[FKtÜNBÅ*N*EGıVLCÍ×Ë -8.')end,function()return d.s.b~=nil end,{'NWØÏE×T'}},
}function d.act(p)local j,w=d.s.p,d.DO[p]if not j or not w or k()-(j.d or-99)<14 then return false end
if w[5]and not w[5]()then a.err=c('øCÄNf')..z(w[6])..'.';return false end
if not a.Week.spend(120)then return false end
return e.tx(function()j.d=k();local ba=o(100)<=w[2](j);d.say=(ba and w[3]or w[4])(j);aW(c('Ğ“'),z(w[1])..'. '..d.say);return true end)
end
local function V(ar,H,u,bz,by)local ay={}for p,j in ipairs(bz)do ay[p]={j[1],function(f,n)local b=j[2](f,n);if b==false then return false end;return type(b)=='table'and A.say(b,n)or b end}end
A.add({[ar]={quiet=true,must=by,t=H,x=u,o=ay}})
end
local function d8()return d.s.b end
local function ft()return d.s.p end
local function cK()return c('ıSECÉÊGÛròAKAy+Q.')end
local function cD(h)local B=d.s.b;B.tr=G(B.tr+h,2,95);return c(' ıVLCÍ×Ë ')..(h>0 and'+'or'')..h..'.'end
local function ek(h)local j=d.s.p;j.cr=G(j.cr+h,3,97);return c(' ıVLCÜNC')..(h>0 and'+'or'')..h..'.'end
A.later('mg_run:? mg_clerk:? mg_min:? mg_widow:?',206,function()return cK,c,O,d,T,a,d8,o,t,V,fv,I,aE,cD,aY end)
local function bx(n)return d.find(n.id)end
A.later('mg_open:? mg_hill:? mg_gran:? mg_strike:? mg_snow:? mg_crash:? mg_suit:? mg_dirt:? mg_cens:? mg_star:?',207,function()return cK,aa,c,O,d,T,a,G,ek,o,bx,t,D,k,V,ft,aC,I,a7,aX,aE,aY end)
local function fG()local b,y=d.s,{}if b.b then for M,g in ipairs({'mg_clerk','mg_min','mg_widow'})do y[#y+1]={g,b.b.c}end end
if b.p then for M,g in ipairs({'mg_dirt','mg_cens','mg_star'})do y[#y+1]={g,b.p.c}end end
for M,v in ipairs(b.r)do
if v.p<100 then for M,g in ipairs({'mg_hill','mg_gran'})do y[#y+1]={g,v.a,v.id}end
else y[#y+1]={'mg_strike',v.a,v.id};if a.season==4 or a.season==1 and a.current and a.current()<=2 then y[#y+1]={'mg_snow',v.a,v.id}end end
end
for p=#y,1,-1 do if y[p][1]==b.last then table.remove(y,p)end end
return y[1]and y[o(#y)]end
local function ac(f,au)if not f.alive then return end
local b=d.s
if b.b then d9(b.b,au)end
for M,v in ipairs(b.r)do fC(v,f,au)end
if b.p then fu(b.p,f,au)end
if k()-(b.day or-99)>=70 and not A.q[1]and o(5)==1 then
local g=fG()if g then
local h,F=a.Foe.somebody(nil,o(2)==1);local Y=b.b and aE(b.b.cap*0.12)or 0
if A.push(g[1],{n=h,f=F and true or false,c=g[2],id=g[3],sum=Y,m=a.dollars(Y)})then b.day,b.last=k(),g[1]end
end
end
end
function d.heir()local b=d.s;if b.b then b.b.tr=t(15,b.b.tr-15);b.b.own=0 end;if b.p then b.p.cr=t(10,b.p.cr-10)end end
function d.sell(...)return(e.F[8018]or e.cold(8018,function()return e,c,d,a,aW end))(...)end
local function be(H,u,ao,cH)return function()a.confirm(H,u,ao,cH)end end
local function b9(s,aP,h,fV,cA)a.text(16,s,aP,200,18);a.box(216,s+4,180,14);a.ink(218,s+6,C(176*G(h/fV,0,1)),10);a.text(404,s,cA or tostring(I(h)),66,18)end
local function eJ(...)return(e.F[8019]or e.cold(8019,function()return c,d,a,C,k,aS end))(...)end
local function eo(...)return(e.F[8020]or e.cold(8020,function()return e,c,bB,d,z,a,be,b9,aS end))(...)end
local function eQ(...)return(e.F[8021]or e.cold(8021,function()return c,d,a,q,be,t,aE,aS end))(...)end
local function eH(...)return(e.F[8022]or e.cold(8022,function()return e,b1,c,d,z,a,be,b9,C,k,aC,I,a7 end))(...)end
local function eN(...)return(e.F[8023]or e.cold(8023,function()return e,c,d,z,cR,a,be,b9,t,k,aS end))(...)end
e.reg('mogul',{reset=function()d.s,d.cache,d.say,d.id={r={},n=1},nil,nil,nil end,week_end=ac,extra=function()return{s=d.s}end,setExtra=function(u)d.s,d.cache,d.say=u.s or{},nil,nil;d.s.r,d.s.n=d.s.r or{},d.s.n or 1
if#q.Cities()>0 then for M,v in ipairs(d.s.r)do if v.p>=100 and v.path then q.layRail(v.path)end end;for M,j in ipairs(d.s.old or{})do q.layRail(j)end end end,city_mod=function(H)for M,v in ipairs(d.s.r)do if v.p>=100 and(v.a==H.id or v.b==H.id)then H.econMod=(H.econMod or 0)+6 end end end,
deal_cards=function(ag)local b,f=d.s,a.person
local c7=b.b or b.p or b.r[1]if c7 or f and f.cash>=12000 then table.insert(ag,D(#ag+1,4),{c('Ğ‘çCDğf')..(c7 and a.money(d.worth())or c('×FNFSÕ=@e')),function()a.screen='mogul'end})end end,
screens={mogul=eJ,mg_bank=eo,mg_rails=eQ,mg_line=eH,mg_paper=eN},})
end
do
local a=e.V
local C,D,t,I,G=e.math.fl,e.math.min,e.math.max,e.math.round,e.math.clamp
local c=a.L
local q,O,A,T,L,aa=a.World,a.EduLaw,a.Scene,a.Politics,a.Hero,a.Know
local o=A.dice
local function z(r)return c(r[1],r[2])end
local function k()return a.elapsed or 0 end
local E={next=60};a.Pal=E
local dM={n='?',f=false,by=1900,k='sea',r=1,cl=0,b=0,c=1,hist={},used={}}local function J()return E.e or dM end
local bd={doc={{''},{'Ñ„'},{''},{'àÎPO'}},
law={{' '},{'Kÿ& ØQ'},{''},{'=UMhØQ'}},sea={{'ö'},{''},{''},{''}},
stage={{'Ñ„Á'},{'ÁPeEà='},{'Á  Ñ„'},{'ÕBÑO='}},}local dL={'doc','law','sea','stage'}function E.title(i)i=i or J();return z(bd[i.k][i.r])end
function E.age(i)return a.year-(i or J()).by end
function E.alive()return E.e and not E.e.st end
local function ah()return q.S(a.hero)==J().c end
local function aQ(b)local S=J().hist;S[#S+1]={a.year,b};if#S>6 then table.remove(S,1)end end
local function aI(h)local i=J();i.cl=G(i.cl+(h>0 and i.cl>60 and t(1,I(h*(105-i.cl)/45))or h),0,100);return h>=8 and c(' ı .')or h<=-8 and c(' ĞœPjAY~é.')or''end
local function cp(f,h)if f.cash<h then a.err=c('øCQN@UÏ:Rß')..a.dollars(h)..'.';return true end end
local function a6(cx,co,aK)return t(co,D(I(a.person.cash*cx),aK or 20000))end
local function aY(p,aO)return o(100)<=G(aO+((a.person.stats or{})[p]or 5)*6,8,93)end
local function bG(f,bl,fO)f.mood=G((f.mood or 60)+bl,0,100);f.stress=G((f.stress or 0)+(fO or 0),0,100)end
local function cm()local i=J();return({40,120,350,900})[i.r]end
E.lend=cm
function E.make(h,F,cc)local x=q.S(a.hero)or a.person.home
E.e={n=h,f=F and true or false,by=a.year-G(L.age(a.person)-3+o(5),16,70),k=dL[o(4)],r=1,cl=cc,b=k(),c=x,hist={},used={}}E.next=k()+170+o(150);aQ(c('À=^Zp'))a.Past.add(c('ÀZ[@Åf')..h..'.',true)
end
local function V(ar,H,u,bz,by)local ay={}for p,j in ipairs(bz)do ay[p]={j[1],function(f,n)n.v=n.v or 20;local b=j[2];if type(b)=='function'then b=b(f,n)end
if b==false then return false end
if j[4]then bG(f,j[4],j[5])end
local cA=j[3]and aI(j[3])or''
return(type(b)=='table'and A.say(b,n)or b)..cA end}end
A.add({[ar]={must=by,t=H,x=u,o=ay}})end
local function fn(cc,b)return function(M,n)E.make(n.n,n.f,cc);return A.say(b,n)..' '..c('Ğ¢LIPd ÃIÅfûıSüFûıÅü.')end end
local function fi(b)return function(M,n)E.next=k()+200+o(200);return A.say(b,n)end end
A.later('pl_rain:? pl_dog:? pl_tick:? pl_money:? pl_home:? pl_alibi:? pl_wed:? pl_show:? pl_drink:? pl_love:? pl_blood:? pl_bet:? pl_god:? pl_fish:? pl_word:? pl_jail:?',208,function()return c,O,E,J,A,a,q,bG,G,o,fi,t,fn,D,aI,cp,k,V,a6,I,aY end)
A.later('pl_poor:? pl_ill:? pl_foe:? pl_repay:? pl_late:? pl_mine:? pl_far:? pl_bench:? pl_last:? pl_dead:? pl_son:?',209,function()return aa,c,E,J,A,a,q,o,t,D,cp,k,V,I,aY end)
local function as(g,r)local i=J();return A.push(g,{n=i.n,f=i.f,c=i.c,v=r,m=r and a.dollars(r)or nil})end
function E.gone()local i=E.e;if not i or i.st=='dead'then return end
i.st,i.end_='dead',a.year;E.next=k()+1100+o(700);aQ(c('Àÿ'))
a.Past.add(c('Ğ£L @Åf')..i.n..'.',true)end
function E.options()local i,f,am=J(),a.person,{}local aF=L.age(f)local function N(g,h,aK)if g~=i.last and(i.used[g]or 0)<(aK or 2)then for M=1,h do am[#am+1]=g end end end
N('pl_fish',2,3);N('pl_home',1,1);N('pl_drink',i.r>=2 and 2 or 1);N('pl_blood',1,1);N('pl_alibi',aF<50 and 2 or 1,1)if not i.owe then N('pl_money',3)end
if i.r<4 then N('pl_show',3)end
if not i.wed and aF>=22 and aF<50 then N('pl_wed',3,1)end
if f.cash>=60 then N('pl_bet',2,1)end
if f.cash>=2000 or aF>=35 then N('pl_word',1,3)end
local a3=a.Family
if a3 and a3.p and a3.p.st>=2 and k()-i.b>1400 then N('pl_love',1,1)end
if a3 and a3.kids[1]and a3.kidAge(a3.kids[1])<12 then N('pl_god',4,1)end
if a.Foe.alive()and a.Foe.e.h>=30 then N('pl_foe',3,1)end
if aF>=58 then N('pl_bench',4)end
return am
end
local dX={pl_money={0.12,15},pl_bet={0.15,40},pl_blood={0.06,25}}local function ac(f)if not f.alive or a.noEvents or A.q[1]or a.Trip and a.Trip.away()or a.Army and a.Army.f then return end
local i=E.e
if(O.prisonDays or 0)>0 then
if E.alive()and i.cl>=25 and(i.jail or-999)<k()-300 and o(3)==1 then i.jail=k();as('pl_jail');aQ(c('÷ê&CÒö'))end
return
end
local X=q.S(a.hero);if not X then return end
if E.left then local S=E.left;E.left=nil;A.push('pl_son',S);return end
if not i or i.st=='dead'then
if k()>=E.next and L.age(f)>=17 and L.age(f)<(i and 45 or 62)then
local h,F=a.Foe.somebody(nil,o(2)==1)if A.push(({'pl_rain','pl_dog','pl_tick'})[o(3)],{n=h,f=F,c=X})then E.next=k()+200 end
end
return
end
if i.st=='lost'then if k()>=E.next and(i.far or 0)<3 then i.far=(i.far or 0)+1;E.next=k()+1500;as('pl_far',20)end;return end
if i.cl>=35 and k()-(i.aid or-999)>420 then
if f.cash<8 and not i.me then i.aid=k();as('pl_poor',10+10*i.r);aQ(c('À^ÿIUj'));return end
if f.health<35 and i.c==X then i.aid=k();as('pl_ill');aQ(c('Ğ‘uPEtÍYÕ&'));return end
end
if i.owe and k()>=(i.od or 0)then local h=i.owe;i.owe,i.od=nil,nil;as(o(100)<=45+i.r*8+C(i.cl/5)and'pl_repay'or'pl_late',h);return end
if i.me and k()>=(i.md or 0)then i.md=k()+200;as('pl_mine',i.me);return end
if k()<E.next or i.c~=X then return end
i.told=(i.told or 0)+1;E.next=k()+200+o(240)+D(i.told,18)*24
local am=E.options();if not am[1]then return end
local g=am[o(#am)]i.used[g]=(i.used[g]or 0)+1;i.last=g;if g=='pl_wed'then i.wed=a.year end
local b=dX[g]if as(g,b and a6(b[1],b[2])or nil)then aQ(z(A.defs[g].t))end
end
local function cG()local i,f=E.e,a.person
if not i or i.st=='dead'then return end
local n=E.age(i)if n>57 and o(1000)<=(n-56)*11 then
local bW=i.st
if not bW and f.alive and q.S(a.hero)==i.c and i.cl>=45 and not a.noEvents and(O.prisonDays or 0)==0 and as('pl_last')then return end
E.gone();if not bW and f.alive then as('pl_dead')end
return
end
if i.st then return end
if i.r<4 and o(100)<=16 then i.r=i.r+1;aQ(c('Ğ¢ ')..E.title(i));a.log(c('ı'),i.n..c(':  ')..E.title(i)..'.')elseif i.r>1 and o(100)<=7 then i.r=i.r-1;aQ(c('Ğ§Á=rÓ'))end
i.cl=t(0,i.cl-(k()-(i.did or i.b)>300 and 9 or 4)-C(i.cl/12))if i.cl>12 and i.cl<28 then a.log(c('ı'),i.n..c('*NPÁ G÷jCt yÑŠM[.'))end
if i.cl<=12 then i.st='lost';E.next=k()+1000+o(1200);aQ(c('Ğ '));a.log(c('ı'),i.n..c('ÍçCÉNGøwÉiZ[FäDEP.'));a.Past.add(c('Ğ pIÔA@Å^f')..i.n..'.')end
end
function E.heir(aP)local i=E.e
E.left=E.alive()and i.cl>=35 and{n=i.n,f=i.f,m=aP,v=a6(0.05,60,3000)}or nil
E.e=nil;E.next=k()+120+o(200)end
local fm=O.mercy
function O.mercy(aB)local h,av=fm(aB);local i=E.e
if E.alive()and i.k=='law'and i.r>=2 and i.cl>=35 and(q.Cities()[i.c]or{}).country==aB.country then h=h+4+i.r*3 end
return h,av
end
local bx=a.Story.epitaphLine
function a.Story.epitaphLine()local b,i=bx(),E.e
if not E.alive()or i.cl<55 or a.person.alive then return b end
return(b and b..' 'or'')..c('ıçCŞèÚZ D@Åf')..i.n..'.'
end
local b2={doc={{'ÀäÖKM'},function(f,i)if f.health>=90 then return nil,c('Û eÄFAdPò ToN.')end;f.health=D(100,f.health+8+i.r*5);if i.r>=3 then a.Body.heal()end;return c('÷òLùFDòEYUFÅòBÁWOGĞ—e*zZÓ.')end},
law={{'ÀäÖKIW^'},function(f,i)local aB=O.legalCase;if not aB or aB.helped then return nil,aB and c('ÀEÑ^@SŞCS×EÁFwæ].')or c('÷BPdRNFAàBÚ.')end;aB.helped=1;local g=0.9-i.r*0.1;aB.fine=I(aB.fine*g);aB.prisonDays=I(aB.prisonDays*g);return c('õ@SC=AAAA~ï öVïö spË*HËHOG÷HqOÑ„ DòUó')end},
sea={{'ÀäÖzÕAVoëäê'},function(f,i)local h=I(12*i.r*i.r*(0.5+o(100)/70));f.cash=f.cash+h;return c('ÀzÕAKFXihÅN[ëÁ TGşZWÿU&FÄÅí')..a.dollars(h)..'.'end},
stage={{'ÀäÖKÔIdWEùU'},function(f,i)local x=q.S(a.hero)or i.c;if T.getFame(x)>=75 then return nil,c('õdq =öFBMSAä[Òo.')end;T.addFame(x,2+i.r*2);return c('Ğ“jNrà~ZPd*L+WLöGĞ—J yLï[GĞ˜Ã]DIÄHà.')end},
}E.FAVOUR=b2
E.DO={{{'ÀHÃALPÃ'},true,nil,function(f,i)aI(9);bG(f,10,-12);local b={{'Ğ˜ò AÆÿSğGĞ£PdİOÎhy.'},{'Ğ§oZANGĞ¢LIÑwBNFyBÁ]ó'},{'÷KZFwZFM ZAHØG÷äZAäæÏFu áJ[@EK].'},{'Ğ“XVZAE&Gş&BæCKDOJ.'}};return z(b[o(#b)])end},
{{'øpÈp'},false,nil,function(f,i)aI(6);bG(f,4,-6);return c('Û*pòEK~FBKZÓIEGúN*zÁôLÕR+SöF*Ç^ XPU.')end},
{{'÷SÈKêH'},true,function()return a6(0.02,5,2000)end,function(f,i,h)aI(f.cash+h<100 and 14 or 10);return c('À~H îJ[ UßtFEÁèYòÇINGĞ•EKDZAÆ]CÃEA&^RCêöÒHQ.')end},
{{'ÀäÖ@Y'},false,nil,function(f,i)if i.me then return nil,c('ÀH@Y ÿÁPÒNO.')elseif i.owe then return nil,c('ıÅWjPj@YU.')elseif i.cl<30 then return nil,c('ıÒ*HPWÙ^@ßÉSp.')end
local h=cm();f.cash=f.cash+h;i.me,i.md=h,k()+365;aI(-3);return c('ıòOqXñïpFyPRCà~ZGøB~F')..a.dollars(h)..'.'end},
{nil,false,nil,function(f,i)if i.cl<40 then return nil,c('úÒ^*H[ÍÙÚEÅ.')elseif k()-(i.fav or-999)<180 then return nil,c('ø+ßCäZGıÅBÉàT.')end
local b,av=b2[i.k][2](f,i);if not b then return nil,av end;i.fav=k();aI(-2);return b end},{{'õLÔIY'},false,function()return J().me or 0 end,function(f,i)i.me,i.md=nil,nil;aI(8);return c('ÛPLïAEHTGõd ÓXS:RCsYSAÙ.')end},
}function E.name(p)return z(E.DO[p][1]or b2[J().k][1])end
function E.ready()return E.alive()and k()-(J().did or-99)>=14 end
function E.doit(...)return(e.F[8024]or e.cold(8024,function()return e,c,O,E,a,q,ah,cp,k end))(...)end
local function bl(i)return i.st=='dead'and c('Nà*jÇ')or i.st and c('')or i.cl>=80 and c(' ')or i.cl>=55 and c('Ùğ@Å')or i.cl>=30 and c('e@Å')or c('XJN[')end
local function an(...)return(e.F[8025]or e.cold(8025,function()return c,E,a,q,C,ah,cm,t,bl,k end))(...)end
e.reg('friend',{reset=function()E.e,E.next,E.left,E.say=nil,20+o(70),nil,nil end,week_end=ac,year_end=cG,extra=function()return{e=E.e,n=E.next,l=E.left}end,
setExtra=function(u)E.e,E.next,E.left,E.say=u.e,u.n or k()+40,u.l,nil;if E.e then E.e.hist,E.e.used=E.e.hist or{},E.e.used or{}end end,deal_cards=function(ag)local i=E.e;if i then table.insert(ag,D(#ag+1,3),{c('ı: ')..i.n..' Â· '..bl(i),function()E.say=nil;a.screen='friend'end})end end,
screens={friend=an},})
end
do
local a=e.V
local C,D,t,I,G=e.math.fl,e.math.min,e.math.max,e.math.round,e.math.clamp
local c=a.L
local q,O,A,T,L,aa,ad=a.World,a.EduLaw,a.Scene,a.Politics,a.Hero,a.Know,a.Odds
local o=A.dice
local function z(r)return c(r[1],r[2])end
local function k()return a.elapsed or 0 end
local m={last=-99};a.Tale=m
function m.page(ar,H,u,bz,by)local ay={}for p,j in ipairs(bz)do ay[p]={j[1],function(f,n)local b=j[2];if type(b)=='function'then b=b(f,n)end
if b==false then return false end
b=type(b)=='table'and A.say(b,n)or b
return b..(j[3]and A.fx(f,j[3],n)or'')end}end
A.add({[ar]={must=by,t=H,x=u,o=ay}})end
local V=m.page
local b4={}function m.menu(ao)b4[#b4+1]=ao end
function m.free(e8)return not a.noEvents and not A.q[1]and a.person.alive and k()-m.last>=(e8 or 24)and q.S(a.hero)and(O.prisonDays or 0)==0
and not(a.Trip and a.Trip.away())and not(a.Army and a.Army.f)end
function m.push(g,n)n=n or{};n.c=n.c or q.S(a.hero);if A.push(g,n)then m.last=k();return true end end
function m.part(cx,co,aK)return t(co,D(I(a.person.cash*cx),aK or 20000))end
function m.need(f,h)if f.cash<h then a.err=c('øCQN@UÏ:Rß')..a.dollars(h)..'.';return true end end
function m.try(p,aO)return o(100)<=G(aO+ad.s(p)*6,8,93)end
function m.fame(h)local x=q.S(a.hero);if x then T.addFame(x,h)end end
function m.case(r,e5,el)O.openCase(q.S(a.hero)or a.person.home or 1,z(r),e5,el,10)end
function m.gain(h)a.person.cash=a.person.cash+h;return a.dollars(h)end
local aq={thrift={{'Ğ‘LÙØD'},{'+ QN@çFßÿ+åPdRC=VÔfVi -3'},{talk=-3}},
brave={{'Ğ‘'},{' +8,  +5,  -5:    '},{fight=8,scare=5,run=-5}},kind={{'ıyHCLù'},{' +8,  -8, ö ÿ'},{talk=8,scare=-8,prey=15},nil,'hard'},
hard={{'Ğ§Á'},{' +8,  -6,  '},{scare=8,talk=-6},{stress=-2},'kind'},jail={{'Ğ¢öt= sJT'},{' +6,  +6,  ,  -5'},{fight=6,scare=6,caught=-4,talk=-5}},
road={{'ıe=*'},{' +6,  +3,     '},{run=6,talk=3}},wary={{'ø'},{'=êöqOÔ FVi -5'},{prey=-25,caught=-3,talk=-5}},
merry={{'õÁ '},{' +6,  Á ,  -5:   '},{talk=6,scare=-5},{mood=2},'grump'},grump={{'õiÙØD'},{' +5,  -4,   '},{scare=5,talk=-4},{stress=-2},'merry'},
hands={{'Ğ—YXCÅğ'},{'Ó+AÌÔôoM:Rt]EUÏ TöR+SöFßAXBU'},{},{energy=-2}},work={{'Ğ¢'},{'yí JV×ö BLF~HDIA=DHUC~Ç'},{},{energy=-2,mood=-1}},
lone={{'ÀzÄí ~]Ã'},{' +6,  ,  -4'},{sneak=6,talk=-4},{stress=-2}},light={{'Ğ›Á '},{' +6,  ,  ÿ  ö  '},{sneak=6,caught=-5}},
ill={{'ĞœMS]D'},{'eCLÁFLÄRN'},{},{health=1,stress=1}},star={{'ÀzÄíWà'},{' +7,  -6:   ö'},{talk=7,sneak=-6,caught=4}},
risk={{'Ğ'},{' +3,  +3,   '},{fight=3,run=3,prey=8}},}local bc={'thrift','brave','kind','hard','jail','road','wary','merry','grump','hands','work','lone','light','ill','star','risk'}
local d={s={c={},have={},no={}}};a.Temper=d
d.KIND,d.ORDER,d.TOP=aq,bc,5
function d.has(g)return d.s.have[g]end
function d.count()local h=0;for M in pairs(d.s.have)do h=h+1 end;return h end
function d.give(g)local S=d.s.have;S[g]=a.year;local bm=aq[g][5];if bm then S[bm]=nil end
a.log(c('Ğ¥'),c('Ğ¢LIÑwEdf')..a.lower(z(aq[g][1]))..'.')a.Past.add(c('Ğ–IáZBLf')..a.lower(z(aq[g][1]))..'.')end
d.more={}local d3={' '}
local function cs(aZ)local h=0
for g in pairs(d.s.have)do h=h+(aq[g]and aq[g][3][aZ]or 0)end
for M,ao in ipairs(d.more)do h=h+(ao(aZ)or 0)end
return I(h)end
d.points=cs
for M,aP in ipairs({'talk','scare','caught','fight','run','sneak'})do
local ak=ad[aP]
ad[aP]=function(...)local h,av=ak(...);local w=cs(aP)if w==0 then return h,av end
av=av or{};av[#av+1]={w,d3,#av+1}return G(h+w,2,95),av
end
end
local fy=ad.prey
function ad.prey()return G(fy()+cs('prey'),15,220)end
local function aV(f,n)d.give(n.q or'merry');return{'Ğ¢Ò^qG÷WyRCKKzFæßçEKiVQ[.'}end
local function e4(f,n)local g=n.q or'merry'if m.try(4,12)then d.s.no[g]=1;return{'Ğœ[ùPW+ZAByFTWÿGÀzÄíySdIAà.'}end
d.give(g);return{'ÛÍepIÃ]GÀy+ZÒXFÚEÄ =NCçó'}
end
local dO={{{'ı, Ñ '},aV,{mood=3}},{{'Ğ‘e[WWy'},e4,{stress=5}}}A.later('te_thrift:? te_brave:? te_kind:? te_hard:? te_jail:? te_road:? te_wary:? te_merry:? te_grump:? te_hands:? te_work:? te_lone:? te_light:? te_ill:? te_star:? te_risk:? te_urge:? te_idle:?',210,function()return m,c,dO,o,V end)local aN={thrift={'poor',60},brave={'hurt',4},kind={'good',8},hard={'bad',8},jail={'cell',40},wary={'robbed',3},merry={'glad',110},grump={'sad',60},
work={'toil',130},lone={'alone',170},ill={'sick',14},star={'fame',50},risk={'swing',7},road={'towns',10},hands={'craft',75},light={'jobs',10}}d.NEED=aN
local function N(g,cH,h)if cH then local x=d.s.c;x[g]=(x[g]or 0)+(h or 1)end end
local function aK(f)local B=0;for p,r in pairs(f.crafts or{})do if p~=24 and r>B then B=r end end;return B end
local function ei(f)local b=d.s;local x,K=b.c,b.was
local ca=(O.prisonDays or 0)>0
N('poor',f.cash<15);N('cell',ca);N('glad',(f.mood or 60)>=78 and not ca);N('sad',(f.mood or 60)<35);N('sick',(f.illness or 0)>0)N('toil',a.Jobs.current and f.energy<60)
N('alone',not ca and not(a.Family and a.Family.p)and not(a.Pal and a.Pal.alive()))N('fame',q.S(a.hero)and T.getFame(q.S(a.hero))>=50)if K then N('hurt',f.health<=K.h-14 and f.health<70);N('robbed',K.c>=25 and f.cash<K.c*0.45 and(b.bought or 0)<k()-7);N('swing',K.c>=100 and(f.cash>K.c*1.6 or f.cash<K.c*0.5))end
x.towns=#aa.visitedCityIds();x.craft=aK(f);x.jobs=a.Street and a.Street.get().jobs or 0
b.was={h=f.health,c=f.cash}end
local cb=A.choose
function A.choose(p)local f,x=a.person,q.S(a.hero);local i=A.q[1]local n,B,b=f.cash,x and T.getFame(x)or 0,f.stress or 0
local v=cb(p)if v and i and f==a.person then
local w,ap=f.cash-n,(x and T.getFame(x)or 0)-B
if ap>=3 and w<=0 then N('good',true)elseif ap<=-3 and w>=0 then N('bad',true)end
if w<0 then d.s.bought=k()end
end
return v
end
function d.ripe()local b=d.s;if d.count()>=d.TOP then return end
local y={}for M,g in ipairs(bc)do local j=aN[g];if not b.have[g]and not b.no[g]and(b.c[j[1]]or 0)>=j[2]then local bm=aq[g][5]if not(bm and b.have[bm]and(b.c[j[1]]or 0)<(b.c[aN[bm][1]]or 0)*1.3)then y[#y+1]=g end end end
return y[1]and y[o(#y)]end
local function ac(f)
if not f.alive then return end
ei(f)local b=d.s
for g in pairs(b.have)do local K=aq[g]and aq[g][4];if K then for F,h in pairs(K)do f[F]=G((f[F]or 50)+h,F=='health'and 1 or 0,F=='health'and L.healthCap(f)or 100)end end end
if b.have.thrift and o(4)==1 then f.rations=D(20,(f.rations or 0)+1)end
if b.have.hands and q.S(a.hero)and(O.prisonDays or 0)==0 then f.cash=f.cash+2+o(5)end
if b.have.work and a.Jobs.current then f.cash=f.cash+t(1,I((a.Jobs.current.weeklyPay or 20)*0.06))end
if b.have.road and b.at==q.S(a.hero)then b.stay=(b.stay or 0)+1;if b.stay>45 then f.mood=t(0,(f.mood or 60)-2)end else b.at,b.stay=q.S(a.hero),0 end
if not m.free(28)or o(3)>1 then return end
local g=k()-(b.d or-999)>=120 and d.ripe()if g then b.d=k();m.push('te_'..g,{q=g})elseif b.have.light and not b.u1 and o(30)==1 then b.u1=1;m.push('te_urge')elseif b.have.risk and o(40)==1 and f.cash>=10 and k()-(b.u2 or-999)>900 then b.u2=k();local h=m.part(0.1,5,2000);m.push('te_idle',{v=h,m=a.dollars(h)})end
end
function d.lines()local Z={};for M,g in ipairs(bc)do if d.s.have[g]then Z[#Z+1]={z(aq[g][1]),z(aq[g][2]),d.s.have[g]}end end;return Z end
function d.heir()d.s={c={},have={},no={}}end
local function an()a.header(c('Ğ¥'),c('wSJBPd '))
local y=d.lines()local s=a.wrap(y[1]and c('Ğ§L*z~ÇWjFÒÚFwÄ*HZGĞ‘çCÇA ~^ôSVCÉKÿN[.')or c('ÀéBÄôDhÙDGĞ“~Í+]DFeFöFyHBACSAáÇW+.'),84,444,24)+12
for M,j in ipairs(y)do
a.card(8,s,464,92);a.bold(20,s+8,j[1],350,21);a.text(400,s+10,tostring(j[3]),60,17);a.wrapAt(j[2],20,s+38,436,21,2);s=s+98
end
a.bottom(a.go('self'))end
m.menu(function()return c('Ğ¥OLfL ')..d.count()..c('  5'),a.go('temper')end)
local function eU()a.header(c('ú '),a.person.name)local s=84
for M,ao in ipairs(b4)do local b,e9=ao();if b then a.btn(8,s,464,66,'',e9);a.text(20,s+21,b,440,21);s=s+74 end end
a.bottom(a.go('deals'))end
e.reg('temper',{reset=function()d.s={c={},have={},no={}};m.last=-99 end,week_end=ac,
extra=function()return{s=d.s,l=m.last}end,setExtra=function(u)local b=u.s or{};b.c,b.have,b.no=b.c or{},b.have or{},b.no or{};d.s=b;m.last=u.l or-99 end,deal_cards=function(ag)ag[#ag+1]={c('úWfOLF=FSE&'),a.go('self')}end,
screens={temper=an,self=eU},})
end
do
local a=e.V
local C,D,t,I,G=e.math.fl,e.math.min,e.math.max,e.math.round,e.math.clamp
local c=a.L
local q,O,A,T,L,m,ab=a.World,a.EduLaw,a.Scene,a.Politics,a.Hero,a.Tale,a.Store
local o,V=A.dice,m.page
local function z(r)return c(r[1],r[2])end
local function k()return a.elapsed or 0 end
local R={s={m={},heads={},hon=0,used={}}};a.Clan=R
local aq={mayor={'Ñ'},opus={''},rich={''},crook={'HBéÅ'},star={'öù '},poor={'SVÍÕÜH'},plain={' '}}
R.KIND=aq
function R.hall()if not R.l then R.l=ab.kept('hall');local y={};for p=1,40 do if R.l[p]then y[#y+1]=R.l[p]end end;R.l=y end;return R.l end
function R.kind()local Y,f=R.s.m,a.person
local at=a.Street and a.Street.get().rep or 0
return Y.mayor and'mayor'or Y.opus and'opus'or(Y.top or 0)>=50000 and'rich'or((Y.cell or 0)>=52 or at>=50)and'crook'or(Y.fame or 0)>=60 and'star'or f.cash<40 and#a.Items.allProps()==0 and'poor'or'plain'
end
function R.bury()local f,y=a.person,R.hall();local bv=R.kind();R.s.k0=bv
for p=#y,1,-1 do if y[p].n==f.name and y[p].d==a.year and y[p].b==(f.birthY or 1900)then table.remove(y,p)end end
y[#y+1]={n=f.name,f=f.sex==2,b=f.birthY or 1900,d=a.year,k=bv,c=q.shortPlace(a.hero),w=R.s.m.opus,g=a.gid or 0}
while#y>14 do table.remove(y,1)end
R.l=y;ab.keep('hall',y)end
local bI=O.checkDeathBio
function O.checkDeathBio(...)local bW=O.bioSaved;local v=bI(...)if not bW and O.bioSaved then R.bury()end
return v
end
A.later('wo_street:? wo_bust:? wo_book:? wo_chest:? wo_ghost:? wo_debt:? wo_old:? wo_thief:? wo_work:? wo_seer:? dy_will:? dy_relic:? dy_done:? dy_fail:? dy_cousin:? dy_tree:? dy_photo:? dy_sausage:? dy_rumble:?',211,function()return R,L,m,c,a,q,o,t,D,V end)
local function fP(ee)local h=ee*3;local b=h>=1e5 and 10000 or h>=1e4 and 1000 or 100;return D(1e6,I(h/b)*b)end
local function d6(h)return h<0 and-h or h end
function R.honour(h)R.s.hon=G((R.s.hon or 0)+h,-100,100)end
local cO={watch={{'dFXiCQ'},{talk=5}},ring={{'Á*LDU'},{scare=7}},boots={{'D×ÎCXoğ'},{run=5,sneak=4}}}
a.Temper.more[#a.Temper.more+1]=function(aZ)local b=R.s;local v=b.relic and cO[b.relic];local h=v and v[2][aZ]or 0
if#b.heads>0 then if aZ=='talk'then h=h+b.hon/12 elseif aZ=='scare'and b.hon<0 then h=h-b.hon/12 end end
return h
end
local d2={mayor=14,opus=16,rich=8,star=8,plain=3,poor=0,crook=-18}
function R.heir(ak)local b=R.s;local bv=b.k0 or'plain'b.heads[#b.heads+1]={n=ak.name,f=ak.sex==2,b=ak.birthY or 1900,d=a.year,k=bv,w=b.m.opus}if#b.heads>8 then table.remove(b.heads,1)end
R.honour(d2[bv]);b.m,b.will,b.k0={},nil,nil
local x=a.person.startCid;if x then T.addFame(x,I(b.hon/4))end
b.due=k()+5;b.r2=k()+60;b.seen=nil
end
local function e3()local y=R.s.heads;return y[#y]end
local function dt(K,f)if K.k=='rich'then return f.cash>=K.n elseif K.k=='fame'then return q.S(a.hero)and T.getFame(q.S(a.hero))>=K.n end
if O.legalCase or(O.prisonDays or 0)>0 or(a.Street and a.Street.get().jobs or 0)>K.n then return nil end
return a.year>=K.by
end
R.willDone=dt
local dz={'øO ÁğF]AoÎ'}function R.pick()local y,Z=R.hall(),{}local f,a9=a.person,R.s.used
for p=1,#y do local i=y[p]if i.n~=f.name and not(a9[i.n]and a9[i.n]>=2)then
local am={}local function N(g)if not a9[g]then am[#am+1]=g end end
if a.year<(i.b or 0)then N('wo_seer')elseif a.year>=(i.d or 0)then
if i.k=='mayor'or i.k=='star'or i.k=='opus'then N('wo_street')end
if i.k=='mayor'or i.k=='rich'then N('wo_bust')end
if i.k=='rich'then N('wo_chest')end
if i.k=='crook'then N('wo_thief')end
if i.k=='opus'and i.w then N('wo_work')end
if i.k=='poor'then N('wo_debt')end
if i.k~='plain'and i.k~='poor'then N('wo_book')end
if a.year-i.d<55 and a.year-i.d>=3 then N('wo_old')end
N('wo_ghost');if i.k=='plain'then N('wo_debt')end
end
for M,g in ipairs(am)do Z[#Z+1]={g,i}end
end
end
return Z[1]and Z[o(#Z)]end
local function ac(f)local b=R.s;local Y=b.m
if not f.alive then return end
Y.top=t(Y.top or 0,C(f.cash));if(O.prisonDays or 0)>0 then Y.cell=(Y.cell or 0)+1 end
if T.mayorCid>0 then Y.mayor=1 end
local x=q.S(a.hero);if x then Y.fame=t(Y.fame or 0,T.getFame(x))end
local F=e3()if F and b.due and k()>=b.due and m.free(0)then
local h=t(2000,fP(f.cash));if m.push('dy_will',{n=F.n,f=F.f,v=h,m=a.dollars(h)})then b.due=nil end;return
end
if F and b.r2 and k()>=b.r2 and not b.due and m.free(7)then if m.push('dy_relic',{n=F.n,f=F.f})then b.r2=nil end;return end
local K=b.will
if K and F then
local ae=dt(K,f)if ae and m.free(7)then if m.push('dy_done',{n=F.n,f=F.f})then b.will=nil;a.Past.add(c('øîWtApKU.'),true)end;return
elseif(ae==nil or a.year>K.by)and m.free(7)then if m.push('dy_fail',{n=F.n,f=F.f})then b.will=nil end;return end
end
if not m.free(35)or k()<150 or o(6)>1 then return end
if F and k()-(b.fd or-999)>500 then
local y={};for M,g in ipairs({'dy_cousin','dy_tree','dy_photo','dy_sausage','dy_rumble'})do if not b.used[g]then y[#y+1]=g end end
if y[1]then
local g=y[o(#y)];local h,c2=F.n,F.f;if g=='dy_cousin'or g=='dy_rumble'then h,c2=a.Foe.somebody(nil,o(2)==1)end
local r=m.part(0.03,12,2500);if m.push(g,{n=h,f=c2 and true or false,v=r,m=a.dollars(r)})then b.fd,b.used[g]=k(),1 end;return
end
end
if k()-(b.wd or-999)>420 then
local j=R.pick()if j then
local i=j[2];local r=j[1]=='wo_chest'and 90+o(200)or m.part(0.02,6,300)
if m.push(j[1],{n=i.n,f=i.f and true or false,v=r,m=j[1]=='wo_work'and tostring(i.w)or j[1]=='wo_seer'and z(dz)or a.dollars(r)})then b.wd=k();b.used[j[1]]=1;b.used[i.n]=(b.used[i.n]or 0)+1;a.Past.add(c('÷+*Hh&f')..i.n..'.')end
end
end
end
local d4={rich={'øî:RÖ'},fame={'øîfÃ]DI50PWØÁÜe'},pure={'øî:@[INÍÕWBA]Î@S'}}
local function ez(...)return(e.F[8026]or e.cold(8026,function()return R,aq,c,cO,z,a,d4,d6,C,t,D end))(...)end
m.menu(function()if#R.s.heads>0 then return c('Ğ : ')..a.Family.surname(a.person.name,false)..c('ãôÃI')..R.s.hon,a.go('house_tree')end end)
e.reg('clan',{reset=function()R.s={m={},heads={},hon=0,used={}};R.l=nil end,week_end=ac,extra=function()return{s=R.s}end,setExtra=function(u)local b=u.s or{};b.m,b.heads,b.used,b.hon=b.m or{},b.heads or{},b.used or{},b.hon or 0;R.s=b end,screens={house_tree=ez},
})
end
do
local a=e.V
local C,D,t,I,G=e.math.fl,e.math.min,e.math.max,e.math.round,e.math.clamp
local c=a.L
local q,O,A,T,L,m=a.World,a.EduLaw,a.Scene,a.Politics,a.Hero,a.Tale
local o,V=A.dice,m.page
local function z(r)return c(r[1],r[2])end
local function k()return a.elapsed or 0 end
local d={s={}};a.Secret=d
local function fh(h)d.s.q=G((d.s.q or 0)+h,0,100);return h>0 and c(' ÷ .')or''end
local function fR()return(d.s.q or 0)>=55 end
local function fg(fJ,e1,H)a.Know.addContact(d.s.p or'?',c(fJ,e1),q.S(a.hero)or 1,H or 60)end
local U={med={{'ÀYVoB+J='},{'øBC@NDBKVoB+J=GĞœÈViMFwËZBÆFAThO HNôË.'},{'÷OÈ öSH'}},
doc={{'Ğ§ '},{'õPhNzCKÿUB~ÆÊGĞ§LZBÅFÈÑŠJGÀpFViÇFÒX@UIUIeZ[.'},{'Ğ   '}},
twin={{'ş-wP Ùù^'},{'õWÓ+tÜeCPjAKeJpFñïAj@Yq=ò UtGÛÒjRÚBÉÙ.'},{'Ğ dOÈzÕ'}},
pay={{'øÃÎhà~NS'},{'şö ÓUIj*z~M*L~ÍÕ UGøB×CÏB~ßVfûĞ–MüGÀL@HMWZC TÜ~^.'},{'÷+ÖBK'}},
}local bc={'med','doc','twin','pay'}d.LIST,d.ORDER=U,bc
A.later('sq_med1:? sq_med2:? sq_med3:? sq_med:? sq_doc1:? sq_doc2:? sq_doc3:? sq_doc:? sq_twin1:? sq_twin2:? sq_twin3:? sq_twin:? sq_pay1:? sq_pay2:? sq_pay3:? sq_pay:?',212,function()return m,c,d,a,o,fg,fh,t,D,V,fR end)
local function as(g)local b=d.s;local r=b.k=='pay'and(g=='sq_pay'and 900+o(12)*100 or 10+o(20))or nil;return m.push(g,{n=b.p,f=b.f and true or false,v=r,m=r and a.dollars(r)or nil})end
local function ea(f)local h,F=a.Foe.somebody(nil,o(2)==1);local g=bc[o(4)]
if g=='pay'then h,F=a.Foe.somebody(nil,false)elseif g=='med'then h,F=a.Foe.somebody(nil,true)elseif g=='doc'then h,F=a.Foe.somebody(nil,false)elseif g=='twin'then h,F=a.Foe.somebody(nil,f.sex==2)end
d.s={k=g,n=0,q=0,p=h,f=F,next=k()+250+o(300)}a.log(c('Ğ¢'),z(U[g][1])..'. '..z(U[g][2]))
end
function d.advance()local b=d.s
if not as('sq_'..b.k..(b.n<3 and b.n+1 or''))then return false end
b.n=b.n+1;b.next=k()+420+o(500);return true
end
local function ac(f)local b=d.s
if not f.alive or b.none or b.fin then return end
if b.n==4 and not b.fin and not A.q[1]then b.n=3 end
if not b.k then if k()>=(b.wait or 60)and m.free(20)then ea(f)end;return end
if k()>=b.next and m.free(24)and b.n<4 then d.advance()end
end
function d.search(...)return(e.F[8027]or e.cold(8027,function()return e,m,c,O,d,z,a,q,o,D,k end))(...)end
function d.heir()d.s={none=o(2)==1 or nil,wait=k()+500}end
local dC={{'Ğ¢ÆàFÉKäÿp.'},{'ÛŞòOqáJpIy.'},{'ÀOB=dFAÄ hO.'}}
local function an(...)return(e.F[8028]or e.cold(8028,function()return dC,c,U,d,A,z,a,C,D,k end))(...)end
local bx=a.Story.epitaphLine
function a.Story.epitaphLine()local n,b=bx(),d.s;if not b.k then return n end
local B=c('Ğ¢ û')..z(U[b.k][1])..(b.fin and b.fin>=2 and c('ü .')or c('ü áJdI].'))return n and n..' '..B or B
end
a.Tale.menu(function()local b=d.s;if b.k then return c('Ğ¢: ')..a.lower(z(U[b.k][1]))..(b.fin and''or' Â· '..D(3,b.n)..'/3'),function()d.say=nil;a.screen='secret'end end end)
e.reg('secret',{reset=function()d.s,d.say={wait=40+o(120)},nil end,week_end=ac,extra=function()return{s=d.s}end,setExtra=function(u)d.s,d.say=u.s or{wait=k()+60},nil end,screens={secret=an},})
end
do
local a=e.V
local C,D,t,I,G=e.math.fl,e.math.min,e.math.max,e.math.round,e.math.clamp
local c=a.L
local q,O,A,T,L,m=a.World,a.EduLaw,a.Scene,a.Politics,a.Hero,a.Tale
local o,V=A.dice,m.page
local function z(r)return c(r[1],r[2])end
local function k()return a.elapsed or 0 end
local d={s={did={},due={}}};a.Fork=d
local function e0(g,s,n)local w=d.s.due;w[#w+1]={k=g,d=k()+s*365+o(700),n=n.n,f=n.f and true or false}end
local function aX(p,h)local f=a.person;f.stats[p]=G((f.stats[p]or 5)+h,1,10)end
local function fl(b)a.Past.add(b,true)end
A.later('fk_fire:? fk_fire1:? fk_fire2:? fk_sign:? fk_sign1:? fk_sign2:? fk_med:? fk_med1:? fk_med2:? fk_card:? fk_card1:? fk_card2:? fk_door:? fk_door1:? fk_door2:?',213,function()return L,m,c,T,a,q,o,e0,fl,t,D,V,aX end)
local function f2(g)return function()d.s.w={k=g,y=a.year+20,b=a.year,c=a.person.cash};return{'şuñ sUFÌ*HD:Pj FLÕ@ÊùÈNGÀJuWäZFÉäÿCAKæQ.'}end end
A.later('le_write:? le_yes:? le_no:?',214,function()return c,d,a,V,f2 end)
local du={rich={'ûøCA+Îü'},love={'ûøCá×[P ~]Ãü'},road={'ûĞ£ ü'},pure={'ûúD×[ôSV^ü'}}function d.kept(...)return(e.F[8029]or e.cold(8029,function()return a end))(...)end
local cJ={'fk_fire','fk_sign','fk_med','fk_card','fk_door'}d.FORKS=cJ
local function ac(f)local b=d.s
if not f.alive then return end
local aF=L.age(f)if not m.free(24)then return end
if not b.w and not b.wrote and aF>=16 and aF<=34 and k()>=60 and o(8)==1 then if m.push('le_write',{})then b.wrote=1 end;return end
if b.w and a.year>=b.w.y then local K=b.w;b.w,b.w0=nil,K;m.push(d.kept(K)and'le_yes'or'le_no',{m=z(du[K.k])});return end
for p,i in ipairs(b.due)do if k()>=i.d then
local r=m.part(0.05,60,4000);if m.push(i.k,{n=i.n,f=i.f,v=r,m=a.dollars(r)})then table.remove(b.due,p)end;return
end end
local h=0;for M in pairs(b.did)do h=h+1 end
if h<3 and aF>=19 and aF<=62 and k()-(b.fd or-2000)>=2200 and k()>=400 and o(20)==1 then
local y={}for M,g in ipairs(cJ)do if not b.did[g]and not((g=='fk_fire'or g=='fk_card')and f.cash<60)then y[#y+1]=g end end
local g=y[1]and y[o(#y)];if not g then return end
local r=g=='fk_fire'and t(40,C(f.cash*0.7))or g=='fk_card'and t(30,C(f.cash*0.6))or g=='fk_sign'and m.part(0.6,200,15000)or m.part(0.15,80,3000)local n,F=a.Foe.somebody(nil,o(2)==1)if m.push(g,{n=n,f=F and true or false,v=r,m=a.dollars(r)})then b.did[g],b.fd=a.year,k()end
end
end
function d.heir()d.s={did={},due={}}end
e.reg('fork',{reset=function()d.s={did={},due={}}end,week_end=ac,extra=function()return{s=d.s}end,setExtra=function(u)local b=u.s or{};b.did,b.due=b.did or{},b.due or{};d.s=b end,})
end
do
local a=e.V
local C,D,t,I,G=e.math.fl,e.math.min,e.math.max,e.math.round,e.math.clamp
local c=a.L
local q,O,A,T,L,m=a.World,a.EduLaw,a.Scene,a.Politics,a.Hero,a.Tale
local o,V=A.dice,m.page
local function z(r)return c(r[1],r[2])end
local function k()return a.elapsed or 0 end
local d={s={}};a.Opus=d
local U={{id='book',c={15,13},t={'Ğ ^× Eæ'},x={'ş&FXiöÍÔôMÈrÕêqàDIKÜYV.'},
s={{'ÀLÊ Ñ„Os'},{'Ğ“HFXiRCN['},{'÷L+=FCCÔ'},{'ÛLÔI'},{'ÀÓ+ÒT'}}},
{id='clock',c={7,3},t={'Ğ§dWÒ×ùöÿè++t'},x={'Ğ‘UÎCdGõrUIÄ~Mè++IA×ùNFr]IçE×N[.'},
s={{'Ğ§LÁëQL'},{'÷tX ÃLÁ]'},{'Ğœ'},{'Ğ‘FXİXeEÉOÊö'},{'À~ÇIÆö'}}},{id='cure',c={12,13},t={'Ğ›TDEX TPÒ×'},x={'úRÏETNrDOÎGĞ“ViÇFGĞ“ViÇÒFwÉäVJ.'},
s={{'÷eÍ]*ÌU'},{'Ğœ '},{'ĞœIËZBäÑ„ÌO'},{'÷wyHçù'},{'ì~qLÊ*'}}},
{id='bridge',c={21,4},t={'ĞœáFXihKÁ'},x={'Ğ§LÕ ËFCAáBCÔuÙGøBNÅ ÑXÍN*NFÌAÉM[PÒH.'},
s={{'÷äÖ ğ'},{'ú'},{'Ğ¢'},{'ÀHÈLÕèáW='},{'ÀLÊRX'}}},{id='song',c={25,23},t={'úLB ~]hTDöÙ'},x={'õÁPLÁföVFLFiGĞ“àïö*öP+Á TDö.'},
s={{'ĞœS~W Ë&'},{'øAWjö TDöö'},{'Ğ¥iRCÁ['},{'Ğ NùÍÕWN'},{'À'}}},{id='tree',c={8,20},t={'Ğ¯uFXO ùNÁ '},x={'÷iFXeEÉÊNGÛPSAÏEEÉAKMCË.'},
s={{'ıÃAzØ'},{'À '},{'ş'},{'ú ù'},{'Ğ¯'}}},}d.LIST=U
local function bg()return U[d.s.k or 0]end
local function aR(w)local f=a.person;return t(L.craftLevel(f,w.c[1]),C(L.craftLevel(f,w.c[2])*0.8))end
d.skill=aR
local aN=35
local function cv(h)d.s.q=G((d.s.q or 40)+h,0,100);return h>0 and c(' Ğ XBDJBó')or h<0 and c(' Ğ XBKDOJ.')or''end
A.later('op_doubt:? op_fire:? op_rival:? op_money:?',215,function()return m,c,d,a,q,o,t,V,cv end)
local cP={book={{'ş& ËZA~o=ùÈSVGıÇIRFyrLNITÑ„GıØCäAAz~ÇİPj*ENñj.'},{'şMRpJfûÀHTüGĞ­wBKJ.'},{'õ@UIÄ~BKÁ@æFA&wÉOå uGõrÕê*HÕöWØAD×ù.'}},
clock={{'Ğœ++IÄSPrUIAsDGĞ¢×ùöÒLIYFØÅRÏ.'},{'Ğœ++I×ùNFXRt]EHNGĞ“eröZ ÏEUßBÑ.'},{'õÌIe DW Xå ^GĞœ++ID×ùJFKuZ[ FÔ[@NFKï.'}},
cure={{'şSIáJ[FQEäJBXGõj*ÔÍà~ÎCTó'},{'À^ÚNWtA@[GúDJÎCHCViÇFwË].'},{'õLÄCBDENPÒÉGĞ›öAÄ~ÇRörQ.'}},
bridge={{'Ğœá DMqYMGõWZÎPNLRt]EiM.'},{'ĞœárÁ ~ïRXGøDHÿÜViMFwÑwûüFA~M ÁWQ.'},{'õNLrFAá sSGĞ˜Ø á×VZ F Ëq=S Áë.'}},
song={{'ÀÙídIÒNt FCLGşDö@LJdIC.'},{'Ğ¥òDGÀOêFNIEÏó'},{'ÀÓCK+ÏEêBYòoÔGÀX^PÌIJrÁ@^hAyWØATDöÙ.'}},
tree={{'Ğ¯u ùNÁFTPFèGøEÄWRhOVzÊNFAuBN.'},{'õ ÊCODZ[ ~o ùNéGĞ•EOA Ñ„=.'},{'÷ÏFÆASCLØFXİXeEN N^GĞ›öAARtPöR.'}},
}A.later('op_last:?',216,function()return d,V end)function d.finish(...)return(e.F[8030]or e.cold(8030,function()return c,d,T,cP,z,a,q,G,bg,o,C,aR end))(...)end
local function dh()local b=d.s;return b.k and not b.fin and not b.turn and k()-(b.did or-99)>=7 end
function d.start(p)local w=U[p];if d.s.k and not d.s.fin then return false end
if aR(w)<aN then a.err=c('÷=JB=MÌItÌGøß')..aN..c('  100,   ')..aR(w)..'.';return false end
return e.tx(function()local ak=d.s;d.s={k=p,st=1,pr=0,q=38+C(aR(w)/8),since=k(),inc=ak.inc,left=ak.left};a.log(c('ı '),z(w.t)..'. '..z(w.s[1])..'.');a.Past.add(c('øQESE&f')..z(w.t)..'.');return true end)
end
local function aK(w)return 42+C(aR(w)*0.45)end
local function dp(h,j)local b,w=d.s,bg();b.did=k();b.pr=b.pr+h;if j<0 or b.q<aK(w)then cv(D(j,j<0 and j or aK(w)-b.q))end
L.gainCraft(a.person,w.c[1],1)if b.pr>=100 then b.pr=100;b.turn=k()+1 end
end
function d.work(...)return(e.F[8031]or e.cold(8031,function()return e,m,c,O,d,a,bg,o,C,D,k,cv,dh,aR,dp end))(...)end
function d.fee()return m.part(0.02,6,400)end
local d0={'op_doubt','op_fire','op_rival','op_money'}local function ac(f,au)local b=d.s;if not f.alive then return end
if(b.left or 0)>0 then b.left=b.left-1;f.cash=f.cash+(b.inc or 0)end
local w=bg();if not w or b.fin then return end
if b.auto and dh()and(O.prisonDays or 0)==0 and q.S(a.hero)and f.energy>=45 then f.energy=f.energy-10;dp(4+C(aR(w)/40),o(3)==1 and 1 or 0)end
if b.turn and k()>=b.turn and(b.st==5 and not A.q[1]and q.S(a.hero)and(O.prisonDays or 0)==0 or m.free(14))then
local r=b.st==4 and m.part(0.5,250,20000)or m.part(0.05,15,1500);local h,F=a.Foe.somebody(nil,o(2)==1)local g=b.st==5 and'op_last'or d0[b.st]if m.push(g,{n=h,f=F and true or false,m=z(w.t),v=r,s2=a.dollars(r)})then if b.st<5 then b.st=b.st+1;b.pr=0;b.turn=nil;a.log(c('ı '),z(w.s[b.st])..'.')end end
end
end
function d.heir()local b=d.s;d.s={inc=b.inc,left=b.left}end
local function cr(...)return(e.F[8032]or e.cold(8032,function()return L,c,U,d,aN,z,a,aR end))(...)end
local function an(...)return(e.F[8033]or e.cold(8033,function()return e,c,d,cP,z,a,G,bg,C,t,k,cr end))(...)end
m.menu(function()local b,w=d.s,bg()return w and c('ıSE&f')..a.lower(z(w.t))..(b.fin and''or' Â· '..b.st..'/5')or c('ıSE&:PO'),function()d.say=nil;a.screen='opus'end end)
e.reg('opus',{reset=function()d.s,d.say={},nil end,week_end=ac,extra=function()return{s=d.s}end,setExtra=function(u)d.s,d.say=u.s or{},nil end,screens={opus=an},})
end
do
local a=e.V
local C,D,t,I,G=e.math.fl,e.math.min,e.math.max,e.math.round,e.math.clamp
local c=a.L
local q,O,A,T,L,m,ab=a.World,a.EduLaw,a.Scene,a.Politics,a.Hero,a.Tale,a.Store
local o=A.dice
local function z(r)return c(r[1],r[2])end
local function k()return a.elapsed or 0 end
local U={{id='zero',t={'÷ '},x={'úÈÁ@EAABÇIN NI$3000.'},go=function(f)f.cash=0 end,f=function(f,n)if f.cash>=3000 then return true end;if k()-n.d>1826 then return false end end},
{id='pure',t={'Ğ§DCÅğ'},x={'ıÊùÈNÍÕWêFöq]Î@S.'},f=function(M,n)if O.legalCase or(O.prisonDays or 0)>0 or(a.Street and a.Street.get().jobs or 0)>n.j then return false end;if k()-n.d>=7305 then return true end end},
{id='home',t={'ı'},x={'ÀÇ=ùÈNRCKğÈeFCÄWd.'},f=function(M,n)if q.S(a.hero)~=n.c then return false end;if k()-n.d>=5479 then return true end end},
{id='road',t={'À-'},x={'Ğ—B[INrÈ@UùQAKSU.'},f=function(M,n)if#a.Know.visitedCityIds()>=D(12,n.n)then return true end;if k()-n.d>3652 then return false end end},
{id='kids',t={'Ğ‘çhDY'},x={'ÛODÖNñ@N.'},f=function(f)if#a.Family.kids>=4 then return true end;if L.age(f)>60 then return false end end},{id='mayor',t={'Ğœ Ñ'},x={'÷ÈÑH@EzùQAÃAN.'},f=function(f)if T.mayorCid>0 then return true end;if L.age(f)>=36 then return false end end},
{id='free',t={'õç=*ù'},x={'ıUùÈNÍÕRJ&íAJV×.'},f=function(M,n)if a.Jobs.current then return false end;if k()-n.d>=4383 then return true end end},{id='ace',t={'ĞœDLëCD'},x={'ıVÃA~ßtÌEED.'},f=function(f)for g,r in pairs(f.crafts or{})do if g~=24 and r>=100 then return true end end;if L.age(f)>70 then return false end end},
{id='rich',t={'Ğ§NñIZÙ='},x={'ıLÈİSC$250 000.'},f=function(f)if f.cash>=250000 then return true end end},{id='old',t={'õ '},x={'ıæÖEÓ[AÇ.'},f=function(f)if L.age(f)>=85 then return true end end},
}local d={s={}};a.Dare=d
d.LIST=U
function d.stars()if not d.st then d.st=ab.kept('dares')end;return d.st end
function d.open()return not d.s.k and k()<=90 and#(a.Clan and a.Clan.s.heads or{})==0 end
function d.take(p)local w=U[p];if not d.open()then return false end
return e.tx(function()local h=0;for M,H in ipairs(q.Cities())do if not H.ghost then h=h+1 end end
d.s={k=p,d=k(),c=q.S(a.hero),j=a.Street and a.Street.get().jobs or 0,n=t(3,h-1)}if w.go then w.go(a.person)end
a.log(c('Ğ˜'),z(w.t)..'. '..z(w.x));return true
end)end
local function fs(ba)local b=d.s;local w=U[b.k];b.st=ba and 2 or 1
if ba then
local at=d.stars();local fp=not at[w.id];at[w.id]=(at[w.id]or 0)+1;ab.keep('dares',at);if fp and a.Odds then a.Odds.xp(60)end
a.Past.add(c('Ğ˜&CäUf')..z(w.t)..'.',true);a.log(c('Ğ˜'),z(w.t)..c('fÕBÊF=Ïê.'));T.addFame(q.S(a.hero)or 1,8)
else a.log(c('Ğ˜'),z(w.t)..c(':RCÄGĞ–IäYN[ÍÕ MS.'))end
end
local function bI(au)local b,f=d.s,a.person;if not b.k or b.st or not f.alive then return end
local v=U[b.k].f(f,b);if v==nil then return end
fs(v);if au then au.stopReason=v and c('Ğ˜&CäUf')..z(U[b.k].t)or c('Ğ˜&CiÊ]')end
end
d.check=bI
function d.heir()d.s={}end
local function dn(u,s,v,bO)
local ai={}for p=0,10 do local n=-math.pi/2+p*math.pi/5;local j=p%2==0 and v or v*0.42;ai[#ai+1]=u+j*math.cos(n);ai[#ai+1]=s+j*math.sin(n)end
if bO then for g=1,#ai-2,2 do for l=0,3 do local F=l/4;a.line(u+(ai[g]-u)*(1-F),s+(ai[g+1]-s)*(1-F),u+(ai[g+2]-u)*(1-F),s+(ai[g+3]-s)*(1-F))end end
else for g=1,#ai-2,2 do a.line(ai[g],ai[g+1],ai[g+2],ai[g+3])end end
end
local function et(...)return(e.F[8034]or e.cold(8034,function()return c,U,d,z,a,dn end))(...)end
local dI={mayor={{'Ğ“  '},{'şoN*DFd Ô'}},opus={{'úDJdIÿ'},{'ĞœDLPSëoÔ'}},
rich={{'Ğ‘ÚQDEáJÓI^'},{'ş×VÒjRN'}},crook={{'õÌIeWMWK]'},{'ÀYù*pJBUé'}},star={{'Ğ—'},{'Ğ—JRCO~M['}},
poor={{'øÏEÉáJÓFHCeWV'},{'Ğ£ÁôSVW@Ä T×^'}},plain={{'÷Ó+AjNZAo'},{'Ğ§ '}},
}local dS={mayor={'ûĞ¯*AÁÍACFßu XÍ J TöüFViM@i&.'},opus={'ûĞ¯WäZFçEáJÓGĞœÉXNZfÿÁôÔ-ÔGıÊùÈNüFViMWÓ+.'},
rich={'ûĞ§ÄCêò]FEùUGĞœ ÑwÊJüFViM Ñ„ù×.'},crook={'ûĞœAdPLïpIEKG÷ spFwuAQüFViMW.'},
star={'ûĞ¯ÍëPDUGıCÆFCäDEKËòüFViMru&.'},poor={'ûĞœÉXòK+&*HéGĞ¯ÒçEK^rFwK+&üFViMèJ.'},
plain={'ûşCÔEİòÅ@ÅG÷Ï~ İï@ñüFViMrJu.'},}local ad={};a.Obit=ad
function ad.score(...)return(e.F[8035]or e.cold(8035,function()return L,d,a,G,C,t,D end))(...)end
function ad.came()
local h=1;for M,x in ipairs(a.Know.contacts)do if(x.trust or 0)>=30 then h=h+1 end end
local F=q.S(a.hero)and T.getFame(q.S(a.hero))or 0
return h+#a.Family.kids+(a.Family.p and 1 or 0)+(a.Pal and a.Pal.alive()and 1 or 0)+t(0,F)*4+(a.Foe and a.Foe.e and 1 or 0)end
local d1={{85,{'Ğ–FEXe*Ôİ&'}},{65,{'Ğ‘ '}},{45,{'Ğ¥ '}},{25,{'ú= FB ÿÁrpQ'}},{0,{'şeğhLV'}}}
function ad.verdict(h)for M,r in ipairs(d1)do if h>=r[1]then return z(r[2])end end end
local function fZ(...)return(e.F[8036]or e.cold(8036,function()return c,z,a end))(...)end
local function an(...)return(e.F[8037]or e.cold(8037,function()return dI,L,c,U,O,d,ad,dS,z,a,q,C,t,dn,fZ end))(...)end
m.menu(function()local b=d.s;return b.k and c('Ğ˜: ')..a.lower(z(U[b.k].t))..(b.st==2 and c('ã*HU')or b.st==1 and c('ãWiÊ]')or'')or c('Ğ˜'),a.go('dares')end)
e.reg('obit',{reset=function()d.s,d.st={},nil end,week_end=function(M,au)bI(au)end,extra=function()return{s=d.s}end,setExtra=function(u)d.s=u.s or{}end,deal_cards=function(ag)if d.open()then table.insert(ag,D(#ag+1,3),{c('Ğ˜&:PÇI~ßÆ'),a.go('dares')})end end,
screens={obit=an,dares=et},})
end
do
local a=e.V
local C,D,t,I,G=e.math.fl,e.math.min,e.math.max,e.math.round,e.math.clamp
local c=a.L
local q,O,A,T,L,m,ad=a.World,a.EduLaw,a.Scene,a.Politics,a.Hero,a.Tale,a.Odds
local o,V=A.dice,m.page
local function z(r)return c(r[1],r[2])end
local function k()return a.elapsed or 0 end
local d={s={crew={},plan={}}};a.Heist=d
local bq={{'õÿ'},{'Ğ‘'},{'÷'},{'õ'}}local bF={{{'=DÊNFÚBDO]'}},{{'M[ÒtX'}},{{'ÏBÍÔLH^'}},{{'ñMW='}},
{{'TN XPYU'}},{{'N DAÆT'}},{{'iMPWy'}},{{'ÉÁ*EÇ&ùj'}},}local bd={{{''},1,3},{{'ö'},2,5},{{''},3,1}}
local U={{id='train',t={'ÀVhKÕ'},x={'Ğ Pè[ù uPÕÁ JV×CùShéÅGúOÆONP@^].'},loot=22000,base=46,gear=400,
a={{'÷ù'},{'õuWWÑ„^'},{'Ğœ'}}},{id='casino',t={'şoEûĞ¤i=ü'},x={'ıUAMöPrJFKWùUFCKöGĞ§tÜHCÌFtÍçCÄÅT.'},loot=38000,base=40,gear=900,
a={{'Ğ—'},{'À'},{'Ğ§Á '}}},{id='museum',t={'Ğ û÷ÕB^U×ü'},x={'şjUIÜY]CùEK D^FÃIDehA~o UI&QSÎhX.'},loot=60000,base=33,gear=1500,
a={{'ş'},{'Ğ— '},{'ş'}}},{id='mint',t={'ĞœuNÎ@i'},x={'Ğ¢j@Sö@UGĞ‘J]GĞ•ÿÁRwÉ~Z XBè^FACKÇrt.'},loot=130000,base=22,gear=3500,
a={{'À'},{'À ù'},{'÷'}}},}d.LIST,d.ROLE,d.WAY,d.QUIRK=U,bq,bd,bF
local function c6(f,h)f.health=t(6,f.health-h)end
local function al()return U[d.s.k or 0]end
local function a8(H)return D(q.Cities()[H]and q.Cities()[H].class or 1,5)end
function d.able()return L.age(a.person)>=18 and k()-(d.s.last or-9999)>=1800 end
function d.close(fa)local b=d.s;d.s={open=b.open,n=b.n,last=fa and k()or b.last,due=b.due,crew={},plan={}}end
function d.chance(aA,K)local b,w=d.s,al();if not w then return 50 end
local j=bd[K];local a4=b.crew[j[2]];local fI={{k=j[3],w=2},{a4 and(a4.s-5)*3 or-18,a4 and{'SVëØÁèÃ'}or{''}},{(b.sc or 0)/7,{''}},{b.plan[aA]==K and 6 or-6,b.plan[aA]==K and{' '}or{' '}},
{-(b.al or 0)*9,{''}},{(aA*7+K*5+(b.seed or 0))%3*8-8,{'jEÃ'}}}return ad.calc(w.base,fI,8,90)end
local dG={{{'Ğ—jéPïqXå[G÷ePEÉîJ ûdü.'},{'Û*HAÒFwK^WjA^ZpFAAj.'},{'øATGĞ¢çEİÚ-wJE XFÒôdj.'}},
{{'õd*oABäñËqKJVJpIÆ=JDØGÛ yÿòOyO[.'},{'Ğ§LÕ*ÇIoÔ O&Wj@LJPj@ñIAKîJ Ñ„XÚOÑ„AN.'},{'ûÛ X ÷tÁ=?ü ûúRÏüGøwÉ=NFwh÷tÁFßu UIKÚ.'}},
{{'ıñIÄBÃCİ[^GúOÆKXSBÆÁqZBÉQ[.'},{'õÁ sEÇIËGõÓtIR pòÄöQS.'},{'Ğ¢HWò CÑ„jGúoräZrfÒó'}},
}local dv={{{'Ğ¢EÉÄfJE+HGúßJEYFEt DUT.'},{'úí^JdGÛ XåAñIÅFuBBÉsLGøEÑwJ.'}},
{{'û÷tÁŞLP*H^Ü~üFîJ O&qKï[İ uË.'},{'Ğ£áVLUCîJÓIutU^PÍ×öGõd*HDZFßsKZ.'}},
{{'÷UBîJdIGĞ“ DFT XİYéYFoÔÒz.'},{'Ûr+ZFßUIHGõWÓ+t@^CsANqs~HJ.'}},
}local function aA(p,K)return function()local b=d.s;if not al()then return{'øICuZd.'}end
local ae=o(100)<=d.chance(p,K);local a4=b.crew[bd[K][2]]local aJ=z(ae and dG[K][o(3)]or dv[K][o(2)])if ae then b.won=(b.won or 0)+1 else b.al=(b.al or 0)+(K==3 and 2 or 1);if a4 and o(2)==1 then aJ=aJ..' '..a4.n..': '..z(bF[a4.q][1])..'.'end end
b.act=p+1
if p<3 then d.next('he_'..al().id..(p+1))elseif(b.al or 0)>=1 then d.next('he_run')else d.next('he_split')end
return aJ
end end
local function f1(p,n,B,x,ci)return{{n,aA(p,1),ci},{B,aA(p,2),ci},{x,aA(p,3),ci}}end
local dF={stress=4,energy=-5}
A.later('he_train1:? he_train2:? he_train3:? he_casino1:? he_casino2:? he_casino3:? he_museum1:? he_museum2:? he_museum3:? he_mint1:? he_mint2:? he_mint3:?',217,function()return dF,V,f1 end)
local function cZ(f)local b=d.s;local w=al()or U[1]m.case({'úOUCT'},500,({1300,1700,2000,2900})[b.k or 1]);if O.legalCase then O.legalCase.dueDay=k()+4 end
f.stress=D(100,(f.stress or 0)+25);a.Past.add(c('Ğ‘çCÚOUCäJZÓf')..z(w.t)..'.',true);d.close(true)
end
local function e6(aO,aV,cU)return function(f)local b=d.s;if not al()then return{'ÀÚuŞJBÕPd.'}end
local bL=b.crew[4];local h=G(aO+ad.s(3)*2+ad.s(2)*2+(bL and bL.s*4 or 0)-(b.al or 1)*8-(b.k or 1)*4,8,85)
if o(100)<=h then b.keep=aV;d.next('he_split');return bL and c('÷U XDò ğGĞ—BÅÁ ')..bL.n..c('FÑwEKæCÆKÁ.')or{'ÛÍòFwyÚòyDUïöÒU.'}end
if cU then c6(f,cU)end
cZ(f);return{'Ğ¤=AE DeG÷+VQSIîJfûşOØüFAKäZ ÅğGĞ‘NW.'}end end
A.later('he_run:?',218,function()return c,U,d,ad,a,q,cZ,o,C,e6,k,V end)
function d.take()local b,w=d.s,al();return w and I(w.loot*(0.4+0.2*(b.won or 0))*(b.keep or 1)/100)*100 or 0 end
local function bu(...)return(e.F[8038]or e.cold(8038,function()return c,U,d,ad,z,a,q,o,C,D,k,al end))(...)end
A.later('he_split:? he_loud:? he_cop:? he_back:? he_rage:? he_call:?',219,function()return m,c,d,ad,a,o,bu,C,c6,D,k,V end)
function d.next(g)local b=d.s;b.at=g;b.atd=k();return d.show()end
function d.show()local b=d.s;local n={c=q.S(a.hero)or b.cid or 1}if b.at=='he_split'then n.v=d.take();n.m,n.s2=a.dollars(n.v),tostring(b.cut or 40)end
if A.push(b.at,n)then b.at=nil;a.screen='scene';return true end
end
local function ah()local b=d.s;if(O.prisonDays or 0)>0 or q.S(a.hero)~=b.cid then a.err=c('ı ÑÚE=EIÜef')..q.title(q.Cities()[b.cid or 1])..'.';return false end;return true end
function d.start(g)local w,x=U[g],q.S(a.hero);if not x or(O.prisonDays or 0)>0 or not d.able()or d.s.k then return false end
if g>=3 and a8(x)<3 or g==2 and a8(x)<2 then a.err=c('õÒ^èJU^ÜeCÑÚENGøUÜerçó');return false end
return e.tx(function()local b=d.s;b.k,b.cid,b.crew,b.plan,b.sc,b.cut,b.al,b.won,b.seed,b.since=g,x,{},{},0,40,0,0,o(97),k();d.cand=nil;a.log(c('Ğ‘ç OX'),z(w.t));return true end)
end
function d.cut(h)d.s.cut=G((d.s.cut or 40)+h,10,80)end
function d.hire(...)return(e.F[8039]or e.cold(8039,function()return e,c,d,ad,bF,z,a,G,o,C,ah,k end))(...)end
function d.fire(v)local b=d.s;if b.crew[v]then e.tx(function()d.say=b.crew[v].n..c('Ş~MqyÿNèYQ.');b.crew[v]=nil;return true end)end end
function d.scout(...)return(e.F[8040]or e.cold(8040,function()return e,c,d,ad,z,a,q,o,C,ah,t,D,k end))(...)end
function d.way(p)local b=d.s;b.plan[p]=(b.plan[p]or 0)%3+1 end
function d.ready()local b=d.s;local h=0;for M in pairs(b.crew)do h=h+1 end;return b.k and h>=3 and b.plan[1]and b.plan[2]and b.plan[3]and true or false,h end
function d.go()local b,w,f=d.s,al(),a.person;if not w or not ah()then return false end
if not d.ready()then a.err=c('øÎ XÍÒHCA×ëTh.');return false end
if f.energy<35 then a.err=c('÷=JBÄMÌ:Rß35Í~HD.');return false end
if m.need(f,w.gear)or not a.Week.spend(240)then return false end
return e.tx(function()f.cash=f.cash-w.gear;b.act,b.al,b.won,b.keep,b.hero=1,0,0,nil,nil;return d.next('he_'..w.id.. 1)end)end
local function ac(f)local b=d.s;if not f.alive then return end
if b.at and not A.q[1]and q.S(a.hero)and(O.prisonDays or 0)==0 then d.show();return end
if b.k and(b.act or 0)>0 and not b.at and not A.q[1]then d.close(true);return end
local i=b.due;if i and k()>=i.d and(m.free(10))then if m.push(i.k,{n=i.n,f=i.f,v=i.v,m=a.dollars(i.v)})then b.due=nil;b.who=i.n end;return end
if b.k and k()-b.since>540 then a.log(c('Ğ‘ç OX'),c('Ğ–òÙ^@YF^×BOd.'));d.close();return end
local at=a.Street and a.Street.get()if not b.open and not b.asked and L.age(f)>=20 and f.cash>=300 and m.free(40)and o(((at and at.jobs or 0)>=3)and 12 or 160)==1 then b.asked=1;local h,F=a.Foe.somebody(nil,o(2)==1);m.push('he_call',{n=h,f=F and true or false})end
end
function d.heir()d.s={crew={},plan={}}end
local function cb(...)return(e.F[8041]or e.cold(8041,function()return c,U,d,z,a end))(...)end
local function an(...)return(e.F[8042]or e.cold(8042,function()return c,d,bF,bq,z,a,q,bd,cb,C,al end))(...)end
e.reg('heist',{reset=function()d.s,d.say={crew={},plan={}},nil end,week_end=ac,extra=function()return{s=d.s}end,setExtra=function(u)local b=u.s or{};b.crew,b.plan=b.crew or{},b.plan or{};d.s,d.say=b,nil end,
deal_cards=function(ag)local b=d.s;local at=a.Street and a.Street.get()if b.k or b.open or at and(at.jobs or 0)>=5 then ag[#ag+1]={b.k and c('Ğ‘ç OXf')..a.lower(z(al().t))or c('Ğ‘ç OX'),function()d.say=nil;a.screen='heist'end}end end,
screens={heist=an},})
end
do
local a=e.V
local C,D,t,I,G=e.math.fl,e.math.min,e.math.max,e.math.round,e.math.clamp
local c=a.L
local q,O,A,T,L,m,ad=a.World,a.EduLaw,a.Scene,a.Politics,a.Hero,a.Tale,a.Odds
local o,V=A.dice,m.page
local function z(r)return c(r[1],r[2])end
local function k()return a.elapsed or 0 end
local d={s={done={}}};a.Riddle=d
local aL={{id='bell',t={'Ğ£òYéY'},x={'øöWÍAäJİYéYPÌ^PruÎGøw&ÏEÉJFAÑwÓyUßy].'},
p={{'şYéç'},{'õÁ'},{'÷+PEi'},{'Ğ—'},{'ø '}},e={'{n}fûúÍZèUWe NGĞ¯ XS{|} ~o OPQ[üGşYéYRAİÉUFuÒæCJ.'}},
{id='statue',t={'ÀHJ*jÇ&'},x={'øBÿADhKDjUqspíûÛSGĞ‘İ y+üGú+ÍPL.'},p={{'ÀájU'},{'Ğ—'},{'Ğ¢Sí ËD'},{'Ğ¦ù'},{'Ğ“'}},
e={'{n}fûĞ¯ ÏEçEKG÷wN DMÜÎFBöACXÇüGÀjÇ&WSPÍ×FDhAHV.'}},
{id='pies',t={'ø]h+é*HV'},x={'şöRIréu&V psö*HGúDÁ[ôDÒSíAuNFÏBÆùUèUCùU.'},
p={{'À~éu&'},{'Ğ§DÒST'},{'şHAEsO'},{'õVBÀHV'},{'ĞœJëL'}},e={'{n}fûı^BUrZAÆTDüGõCsàòAKDZAÆKéu&*HG÷ TD.'}},
{id='mill',t={'ÀzUCÆS&ù'},x={'ÀE]jëDHhS&ùCiMWNq-wKÁÍd^GĞœS&@ÊùÈN TŞLqSÒUe.'},
p={{'Ğ–'},{'÷]hÚH'},{'ĞœíÆK'},{'÷eW*Xo'},{'Ğ '}},e={'{n}fûı^BNIÉêöüGøB+öÿR+SCÌIe*zÁëS&ùWÒNTGĞ‘ZNVRCQZ.'}},
{id='post',t={'ÀpBÕèH'},x={'õÌIerN*pBÕrpfûÛ ehSVüGĞ›öA*&GĞ¢HCCJpI et.'},
p={{'À'},{'ş'},{'À ÿ'},{'À'},{'Ğ'}},e={'{n}fûĞœÉ&wÉpJFX q=J{|}Wj{|}üGøsBKBoÌB{v}èé*ptGĞ‘ÕèH.'}},
{id='goat',t={'şPòWVN'},x={'øBÄOr+ZBBEUAĞœMG÷wUùÈYÓVPpÎ ~]hÅGşBCäM ToN.'},
p={{'Ğ‘ö'},{'Ğ£'},{'Ğ§ù'},{'÷NI^p'},{'÷ Ğœ'}},e={'{n}fûúÆXÍRCyÿNüG÷VNrVÿJ[qáZİCYÓFVÿQSÎGıeAKoZALÕR+Sö.'}},
}local bZ={{{''},{''},{'Ğ£SqùOoWSÎ ØhÅ.'},{'Ğ£S QÔ*OØhÅFTŞP.'},{'ûıLJ ØhÅFPS!ü'},{'ûÀOØhïÙF]ü.'}},
{{'ÄéÚEHD'},{'JUÚEHD'},{'÷+ëÄXFËBÕ HDBÉáQ.'},{'õÁÒHò&FWjhtÙ.'},{'ûÛU=ÒUFEÑ„=!ü'},{'ûĞœJUTÒT Ñ„OF@JFÁ]ü.'}},
{{'ËMÒÅË'},{'ÉËM'},{'ÀSFÁhAÁÄ.'},{'øAàFAsBFQEÑ„× XèÇ]huÑ„N.'},{'ûı^ÒïFËÎü.'},{'ûøTÚEGĞ£èURÓF=NCÙü.'}},
{{''},{'~M H]'},{'úoW+ÜCÅÚ.'},{'÷+ HÎFwEoó'},{'ûĞ¨AğfFGĞ¢Fü.'},{'ûĞ¨AÏFH]FêC*zåü.'}},
{{' Á Ñ„'},{'WH*J'},{'øBØCÁRMT.'},{'øBØCLRMTFX*J.'},{'ûĞ¨Ñ„ÜiSFT Ñ„=ü.'},{'û÷L Ñ„OFÙJdIRöü.'}},
{{'ÉÄ]MWy'},{'ö '},{'÷yË sLAWOCAKæZAháIJT.'},{'÷yíÉààFRÁrÁ× X.'},{'ûú~ZAöWyË BAØOü.'},{'ûĞœWyíZBØD^GÀ+QS&ùü.'}},
}d.CASES,d.ATTR=aL,bZ
local bq={{''},{''},{''},{'Ke=İuO'},{''},{''},{'ùëU'},{''},{''},{''}}
local b_={{'û÷äMCCÓ+GúAÚEEU OTÔ!ü'},{'ûõÒRIWJ{|}GÀ~íKñMü.'},{'ûĞ¯? øÚêGĞWçEBÑwêö?ü'},{'ûÛ eEOÊNGĞ§ö?ü'},{'ûĞ•A=ÁFwÑFKMCt ÅËGĞ¢EÃIÃü.'}}
A.later('rd_call:?',220,function()return d,k,V end)function d.fits(p,bj)local b=d.s;local j=b.who[p];local bS=0
for g,x in ipairs(b.cl)do if not bj or x[3]then if j.a[x[1]]~=x[2]then if g<=3 then return false end;bS=bS+1 end end end
return bS<=1 and(bj or bS==1)end
function d.open(...)return(e.F[8043]or e.cold(8043,function()return aL,b_,c,d,bq,z,a,q,o,k end))(...)end
local function ah()if(O.prisonDays or 0)>0 or q.S(a.hero)~=d.s.c then a.err=c('Ğ­w@Å^Üef')..q.title(q.Cities()[d.s.c or 1])..'.';return false end;return true end
function d.talk(p)local b=d.s;local j=b.k and b.who[p];if not j or not ah()or(j.met or 0)>=2 or not a.Week.spend(30)then return false end
return e.tx(function()j.met=(j.met or 0)+(ad.s(5)>=7 and 2 or 1);j.met=D(2,j.met);b.say=j.n..': '..A.say(b_[(j.h+j.met)%#b_+1],j);return true end)
end
function d.look(p)local b=d.s;local x=b.k and b.cl[p];if not x or x[3]or not ah()or not a.Week.spend(45)then return false end
return e.tx(function()x[3]=1;b.say=nil;return true end)end
function d.clue(p)local x=d.s.cl[p];return z(bZ[d.s.at[x[1]]][(p<=3 and 3 or 5)+1-x[2]])end
function d.trait(j,l)return z(bZ[d.s.at[l]][2-j.a[l]])end
function d.accuse(...)return(e.F[8044]or e.cold(8044,function()return e,aL,c,d,ad,T,A,z,a,q,o,ah,D,k end))(...)end
local function ac(f)local b=d.s;if not f.alive then return end
if b.k and k()>b.by then b.done[aL[b.k].id]=1;b.last=k();a.log(c('Ğ—'),c('õtPF+ áf')..a.lower(z(aL[b.k].t))..'.');b.k,b.fin=nil,nil;return end
if b.k or k()<90 or k()-(b.last or-999)<300 or not m.free(24)or o(14)>1 then return end
local y={};for p,x in ipairs(aL)do if not b.done[x.id]then y[#y+1]=p end end
if y[1]then local g=y[o(#y)];b.last=k();m.push('rd_call',{k=g,m=z(aL[g].t)})end
end
function d.heir()local b=d.s;if not b.k then b.done,b.fin={},nil end end
local function an(...)return(e.F[8045]or e.cold(8045,function()return aL,c,d,bq,z,a,q,t,k end))(...)end
e.reg('riddle',{reset=function()d.s={done={}}end,week_end=ac,
extra=function()return{s=d.s}end,setExtra=function(u)local b=u.s or{};b.done=b.done or{};d.s=b end,deal_cards=function(ag)local b=d.s;if b.k then ag[#ag+1]={c('Ğ—: ')..a.lower(z(aL[b.k].t)),function()a.filter=1;a.screen='riddle'end}end end,
screens={riddle=an},})
end
do
local a=e.V
local C,D,t,I,G=e.math.fl,e.math.min,e.math.max,e.math.round,e.math.clamp
local c=a.L
local q,O,A,T,L,m,ad,bA=a.World,a.EduLaw,a.Scene,a.Politics,a.Hero,a.Tale,a.Odds,a.Events
local o,V=A.dice,m.page
local function z(r)return c(r[1],r[2])end
local function k()return a.elapsed or 0 end
local d={s={done={}}};a.Era=d
local U={{id='steam',y=1900,t={'õ '},r={{'Ğ•BCÆ10%'},{'ÀYù ~M*^fVÇ CÆ4'},{'şöP:RLÄİFeCCÉD×N'}},food=0.9,pts={caught=-4}},
{id='jazz',y=1920,t={'ıqhsu'},r={{'Ğ¢ÎCSBz][PriBOBç'},{'ú  +8%'},{'ÀYù fVÇôÿCÆ4'}},econ=4,biz=1.08,dark=1.5,pts={caught=4,talk=2},wk={mood=1}},
{id='bust',y=1930,t={'õSğhyJ'},r={{'Ğ¢iV -12%FeB+ö'},{'õÿACÆ15%'},{'øBÙùÜOÇôÿ'}},econ=-8,goods=0.85,biz=0.88,pts={prey=15,scare=2}},
{id='ration',y=1939,t={'şAAQtU'},r={{'Ğ•BeCÆ30%FÿAÆ15%'},{'Ğ¢:  +6'},{'Ğ§@VLöèUfVi -3'}},econ=-4,food=1.3,goods=1.15,dark=1.3,pts={sneak=6,talk=-3},wk={stress=1}},
{id='build',y=1946,t={'Ğ‘ç DHT'},r={{'Ğ“ ,  +10%'},{'Ğ›ö :  +4'},{'øö '}},econ=7,biz=1.1,pts={talk=4,prey=-10}},
{id='space',y=1958,t={'õCXÇPñ'},r={{'øDHUCODÁWj'},{'Ğ¢ +6%'},{'Ğ£rÙùAOùfVÇôÿCÆ3'}},econ=5,biz=1.06,pts={caught=3},wk={mood=1}},
{id='queue',y=1973,t={'õ '},r={{'õÿAeCÆ20%'},{'Ğ¢ -6%,  +25%'},{'õÁ  :  +5'}},econ=-4,goods=1.2,biz=0.94,dark=1.25,pts={talk=5},wk={stress=1}},
{id='boom',y=1983,t={'À~&AAU'},r={{'Ğ¢ +15%'},{'õÿAeCÆ10%'},{'Ğ£ +4:   ö'}},econ=6,goods=1.1,biz=1.15,pts={scare=4},wk={stress=1}},
{id='net',y=1996,t={'ĞœP*H~'},r={{'şjLëDYfVÇôÿCÆ7Få]DI-5'},{'õÿACÆ10%'},{'øêö FËöôÿ'}},econ=3,goods=0.9,pts={caught=7,sneak=-5,prey=-15}},
}d.LIST=U
function d.no(s)local h=1;for p,i in ipairs(U)do if(s or a.year)>=i.y then h=p end end;return h end
function d.now()return U[d.no()]end
local fz,eb=bA.priceMult,bA.bizMult
function bA.priceMult(H,aH)local i=d.now();return fz(H,aH)*(aH==1 and(i.food or 1)or aH~=2 and(i.goods or 1)or 1)end
function bA.bizMult(F)local i=d.now();return eb(F)*(F.illegal and(i.dark or 1)or not F.illegal and(i.biz or 1)or 1)end
a.Temper.more[#a.Temper.more+1]=function(aZ)local i=d.now().pts;return i and i[aZ]or 0 end
local cN={steam={{'ĞœÜMqNŞÁGõÁ yNUFViÇÜNFáJÓIäLNIDÁàGøBØJCjBOÊNFÉNM AXWeDA.'}},
jazz={{'õoEsNZFACDòÏEMGĞ—BñöWRpö ûĞ“Hü ONÒÅGÀQİeF]Aoó'}},
bust={{'õEi&PCAÚQGõW+ÍØhLräZŞPd éGĞ£RÏEEÆÁWNfé ù.'}},
ration={{'úÆsUİÃjFÑ„=AÉiÇGĞ¥*ETTFÔAæCKt]G÷Ó+FÉViC[INFSÇ TË.'}},
build={{'õö ÌFODiqDGşjUÿİàÁİqT^@Á GûĞ­wĞ—GúÆN@LÈé]ü.'}},
space={{'ÀEOEÿMèJUT ÕêFA[ŞÙùBDMëåWÍ]Gıi&ÜViMFwOILIzÁ[qj.'}},
queue={{'úL+IN[ BYG÷L+AÉ=öFwêöFsAÉ=öFwCuZÓGõWL+oCKUZpIØó'}},
boom={{'õCViÇ*ESÑ„u OHW ÔöG÷Ó+ ËZ*LqÁFÚBu*pNGúRCÿMG÷Ó+WDÙ.'}},
net={{'Ğœæß=pÈSVËëÅ^İuùCNGÛRpJfûÀzNüGúN*zÁôLÕWËfûşwÑ?ü Û sJp.'}},
}local function fd(n,B,x)return{{{'øNICAÄAÆÙù'},n,{mood=8,fame=1}},{{'ÀLÈ^Fôt'},B,{stress=-10}},x}end
A.later('er_steam:? er_jazz:? er_bust:? er_ration:? er_build:? er_space:? er_queue:? er_boom:? er_net:?',221,function()return U,cN,fd,V end)
local cI={steam={45,2.5},jazz={55,2},bust={35,4},ration={60,1.8},build={70,1.6},space={45,2.5},queue={60,1.8},boom={40,3},net={30,5}}local function fA(aH)return function(f,n)local h=n.v or 50;if d.s.lend then return{'ÛŞCæZpI ~ßGõeCKæÁ.'}end;if m.need(f,h)then return false end;f.cash=f.cash-h;d.s.lend={v=h,d=k()+200+o(300),e=aH};return{'õjPòOpËWPoNGõoNíDZBeCGĞ–MCÃhLÕr~BZA~.'}end end
A.later('ea_steam:? ea_jazz:? ea_bust:? ea_ration:? ea_build:? ea_space:? ea_queue:? ea_boom:? ea_net:? er_pay:? er_lost:?',222,function()return L,m,c,ad,a,o,C,V,fA end)
local function ac(f)local b=d.s;if not f.alive then return end
local g=d.no();local i=U[g]if i.wk and(O.prisonDays or 0)==0 and o(2)==1 then for F,h in pairs(i.wk)do f[F]=G((f[F]or 50)+h,0,100)end end
local y=b.lend
if y and k()>=y.d and m.free(0)then
local x=cI[y.e]or cI.jazz;local ba=o(100)<=x[1];local r=ba and I(y.v*x[2])or y.v
if m.push(ba and'er_pay'or'er_lost',{v=r,m=a.dollars(r),s2=z(A.defs['ea_'..y.e].t)})then b.lend=nil end;return
end
if b.e~=g then if not b.e and a.year>i.y+2 and k()<400 and o(6)>1 then return end;if m.free(7)then if m.push('er_'..i.id,{})then b.e,b.ed=g,k();a.Past.add(c('øVCtf')..z(i.t)..'.')end end;return end
if not b.done[i.id]and not b.lend and k()-(b.ed or 0)>240 and m.free(30)and o(30)==1 then
local h=m.part(0.12,15,8000);if m.push('ea_'..i.id,{v=h,m=a.dollars(h)})then b.done[i.id]=1 end
end
end
function d.heir()d.s.lend=nil end
local function an(...)return(e.F[8046]or e.cold(8046,function()return c,U,d,cN,z,a end))(...)end
m.menu(function()return c('õ: ')..a.lower(z(d.now().t)),a.go('era')end)e.reg('era',{reset=function()d.s={done={}}end,week_end=ac,city_mod=function(H)local i=d.now();if i.econ then H.econMod=(H.econMod or 0)+i.econ end end,
extra=function()return{s=d.s}end,setExtra=function(u)local b=u.s or{};b.done=b.done or{};d.s=b end,screens={era=an},})
end
do
local a=e.V
local C,D,t,I,G=e.math.fl,e.math.min,e.math.max,e.math.round,e.math.clamp
local c=a.L
local q,aj,A,L,aa,dK,m,W=a.World,a.Civic,a.Scene,a.Hero,a.Know,a.Items,a.Tale,a.Family
local o,V=A.dice,m.page
local function z(r)return c(r[1],r[2])end
local function k()return a.elapsed or 0 end
local P={s={}};a.Kin=P
local function ck(b)local S=7;for p=1,#b do S=(S*31+b:byte(p))%100003 end;return S end
local dx={'brave','kind','merry','lone','risk','work'}local dy={brave={'&ÏEÉM['},kind={'JNPFêC'},merry={'M@CMS'},lone={'C ONPÒo'},risk={'KMëÁFö y+'},work={'ÉD×NFKíÉ~SN'}}
function P.mate(j)local S,Z=ck(j.n),{}for l=1,6 do Z[l]=3+C(S/(l*13+5))%6 end
return Z
end
function P.fit(g)if not g.st then
local n,B=a.person.stats or{},W.p and P.mate(W.p)local S=ck(g.n)+C(g.b or 0)%997
g.st={}for l=1,6 do g.st[l]=G(I(((n[l]or 5)+(B and B[l]or 3+C(S/(l*7+2))%5))/4+2)+C(S/(l*5+3))%4-1,2,8)end
g.ch=dx[S%6+1]end
g.up=g.up or{0,0,0,0,0,0}return g
end
function P.lift(g,l)P.fit(g);if g.st[l]<9 and(g.up[l]or 0)<3 then g.st[l],g.up[l]=g.st[l]+1,(g.up[l]or 0)+1;return true end end
function P.trait(g)P.fit(g);return z(dy[g.ch])end
local dR={{''},{''},{''},{'çhSV'}}
function P.job(g)P.fit(g);return L.craftName(g.craft or({4,2,5,11,9,14})[P.best(g)])..', '..z(dR[g.r or 1])end
function P.best(g)local B=1;for l=2,6 do if g.st[l]>g.st[B]then B=l end end;return B end
local function ax(h)return t(1,I(h*aj.here()))end
P.cost1=ax
P.PRICE={nan=9,priv=14,board=24,tut=8,uni=180,dear=1900,gift=6000}local function db()for M,g in ipairs(W.kids)do if not g.away and W.kidAge(g)<12 then return true end end end
function P.cost()local x,E=0,P.PRICE
if P.s.nan then x=x+ax(E.nan)end
for M,g in ipairs(W.kids)do x=x+(g.sch==2 and ax(E.priv)or g.sch==3 and ax(E.board)or 0)+(g.tut and ax(E.tut)or 0)end
return x
end
local aO=W.weekCost
function W.weekCost()local x=aO();return(x>0 and t(1,I(x*aj.here()))or 0)+P.cost()end
local function aJ(g,b)a.err=g.n..': '..b end
function P.hire()if P.s.nan then e.tx(function()P.s.nan=nil end);a.err=c('øŞàFsO uGıNAMÙFßUY.');return true end
if not db()then a.err=c('øö VÔİ@N@EUùQAN.');return false end
if m.need(a.person,ax(P.PRICE.nan)*2)then return false end
local h=a.Foe.somebody(nil,true)e.tx(function()P.s.nan={n=h,d=k()}end)a.err=h..c('*zB u^qOPrDHZGıCd.');return true
end
function P.school(...)return(e.F[8047]or e.cold(8047,function()return e,W,m,c,P,a,ax,t,aJ end))(...)end
function P.tutor(g)local n=W.kidAge(g)if not g.tut and(n<6 or n>18 or g.away)then aJ(g,c('NMiRUW ÃAEÓt=ùQ.'));return false end
if not g.tut and m.need(a.person,ax(P.PRICE.tut)*2)then return false end
e.tx(function()g.tut=not g.tut and 1 or nil end)aJ(g,g.tut and c('NMi DHqÃ*Uó')or c('NMiŞYUFUCùS.'));return true
end
function P.canUni(g)local n=W.kidAge(g);return n>=17 and n<=27 and(g.edu or 1)>=2 and(g.edu or 1)<4 and not g.uni end
function P.study(...)return(e.F[8048]or e.cold(8048,function()return e,m,c,P,a,ax,D,aJ end))(...)end
function P.give(g)local f=a.person;local h=m.part(0.1,10,50000)if(g.gift or-99)>k()-60 then aJ(g,c('UACA+]GĞ˜JNó'));return false end
if m.need(f,h)then return false end
e.tx(function()f.cash=f.cash-h;g.cash=(g.cash or 0)+h;g.gift=k();g.bond=D(100,g.bond+7)end)aJ(g,c('L~rUF')..a.dollars(h)..c('GĞ­AUAá×Ô[PWtó'));return true
end
local function bQ(n)return W.kids[n.k or 0]or{n=n.n or'?',bond=50,st={5,5,5,5,5,5}}end
local function aI(n,h)local g=bQ(n);g.bond=G((g.bond or 50)+h,0,100)end
local function aC(f,h)if m.need(f,h)then return false end;f.cash=f.cash-h;return true end
A.later('kn_nan:? kn_spoon:? kn_snob:? kn_night:? kn_gift:? kn_fight:? kn_talk:? kn_wed:? kn_grand:? kn_loan:? kn_firm:? kn_proud:? kn_share:? kn_widow:? kn_far:?',223,function()return m,aa,c,P,a,q,o,C,bQ,t,D,aI,V,aC end)
local function as(g,p,ay)local j=W.kids[p];local n={n=j.n,f=j.f and true or false,k=p}for u,r in pairs(ay or{})do n[u]=r end
if n.v then n.m=a.dollars(n.v)end
if m.push(g,n)then P.s.last=g;return true end
end
local dT={70,200,620,2200}local function cG(...)return(e.F[8049]or e.cold(8049,function()return W,c,P,dT,a,o,t,D,k,I end))(...)end
local function ac(f)if not f.alive then return end
local b=P.s
if b.nan and not db()then b.nan=nil;a.log(c('÷'),c('ørXSBÆNFîJBûXVüqà.'))end
for M,g in ipairs(W.kids)do
if g.sch and(W.kidAge(g)>17 or g.away)then g.sch=nil end
if g.tut and(W.kidAge(g)>18 or g.away)then g.tut=nil end
if b.nan and not g.away and g.bond<45 then g.bond=g.bond+1 end
end
if P.cost()>0 and f.cash<1 then b.bad=(b.bad or 0)+1 else b.bad=nil end
if(b.bad or 0)>=3 then b.bad,b.nan=nil,nil;for M,g in ipairs(W.kids)do g.sch,g.tut=nil,nil end;a.log(c('÷'),c('ıUÏëöqYRNGıNPLïA^PÃCENj.'))end
if b.share then local j=b.share;if m.push('kn_share',{n=j.n,f=j.f and true or false,v=t(5,C(f.cash/j.d)),m=a.dollars(t(5,C(f.cash/j.d)))})then b.share=nil end;return end
if b.hello then local j=b.hello;if m.push(j[1],{s2=j[2]})then b.hello=nil end;return end
if#W.kids==0 or not m.free(18)then return end
if b.due then local j=b.due;b.due=nil;if W.kids[j[2]]then local r=j[1]=='kn_wed'and m.part(0.08,25,20000)or m.part(0.04,15,10000);as(j[1],j[2],{s2=j[3],v=r})end;return end
if k()<(b.next or 0)or o(3)>1 then return end
local am={}local function N(g,p,ay)if g~=b.last then am[#am+1]={g,p,ay}end end
for p,g in ipairs(W.kids)do
P.fit(g);local n=W.kidAge(g)if b.nan and n>=3 and n<12 and not g.away then N('kn_nan',p);if n<9 then N('kn_spoon',p)end end
if g.sch==2 then N('kn_snob',p,{v=ax(26)})elseif g.sch==3 then N('kn_night',p)end
if n>=8 and n<=16 and not g.away then N('kn_gift',p,{v=ax(20)});N('kn_fight',p);N('kn_talk',p)end
if n>=20 and g.away and not g.uni then
if f.cash>=60 then N('kn_loan',p,{v=m.part(0.12,20,30000)})end
if n>=23 and f.cash>=200 and a.Stake.room()and not g.firm then N('kn_firm',p,{v=m.part(0.3,100,60000)})end
if(g.r or 1)>=3 then N('kn_proud',p)end
end
end
local i=am[1]and am[o(#am)]if i and as(i[1],i[2],i[3])then b.next=k()+70+o(90);if i[1]=='kn_firm'then W.kids[i[2]].firm=1 end end
end
function W.next()local Z=W.heirs()local j=W.p;if j and j.st>=2 and a.year-j.by<82 then Z[#Z+1]='sp'end
if#Z==0 then Z[1]='far'end
return Z
end
local function cd(ak)local S=ck(ak.name)+a.year;local F=S%2==0
return{n=W.freeName(F,S%8+1),f=F,age=18+S%12,st=P.mate({n=ak.name..S}),craft=S%20+1}end
P.distant=cd
function W.continueAs(...)return(e.F[8050]or e.cold(8050,function()return e,W,dK,aa,c,P,A,a,q,G,o,cd,C,t,D,k end))(...)end
local dB={{'M[@^'},{'~MP Y'},{'ÿ'},{'&ñMN'}}local dH={{' '},{''},{'ÿ'},{'&ñMN'}}
function P.learning(g)if g.uni then return g.uni.k==2 and c('eh&ñMNFE')..g.uni.y or c('&ñMNFE')..g.uni.y end
if g.sch then return g.sch==2 and c(' ')or c('')end
return z((g.away or W.kidAge(g)>=18)and dH[g.edu or 1]or dB[g.edu or 1])end
local function fN(g,s)local fo=L.statNames()for l=1,6 do
local u,bX=16+(l-1)%2*232,s+C((l-1)/2)*26
a.text(u,bX,fo[l],136,16);a.box(u+138,bX+5,62,10);a.ink(u+140,bX+7,C(58*g.st[l]/10),6);a.bold(u+206,bX,tostring(g.st[l]),20,16)
end
return s+84
end
local function bP()local f=a.person;return f.housing~='none'and f.homeCid==q.S(a.hero)end
local function eF(...)return(e.F[8051]or e.cold(8051,function()return e,W,L,m,c,P,a,G,o,C,bP,t,D,k,fN end))(...)end
local function cr(u,s,K,fq,n,B,ao)a.btn(u,s,K,66,'',ao);a.text(u+6,s+10,n,K-12,18,true);a.text(u+6,s+36,B,K-12,16,true);if fq then a.box(u+4,s+4,K-8,58);a.box(u+5,s+5,K-10,56)end end
local function eR(...)return(e.F[8052]or e.cold(8052,function()return W,c,P,a,ax,cr end))(...)end
local function ew(...)return(e.F[8053]or e.cold(8053,function()return W,L,c,P,a,cd end))(...)end
e.reg('kin',{reset=function()P.s={}end,week_end=ac,year_end=function()for p,g in ipairs(W.kids)do cG(g,p)end end,extra=function()return{s=P.s}end,setExtra=function(u)P.s=u.s or{}end,
screens={kid=eF,upbring=eR,heir=ew},})
end
do
local a=e.V
local C,D,t,I,G=e.math.fl,e.math.min,e.math.max,e.math.round,e.math.clamp
local c=a.L
local q,aj,A,aa,m=a.World,a.Civic,a.Scene,a.Know,a.Tale
local o,V=A.dice,m.page
local function z(r)return c(r[1],r[2])end
local function k()return a.elapsed or 0 end
local af={s={run=0}};a.Feast=af
local b5={[1]={{'Ğ¥  '},{'ıÁØGĞ§LÕè[ùRÁCLÇIeó'}},[2]={{'÷'},{'şFTDFTGĞ¥QNFÌAÉdÈğ.'}},
[4]={{'÷'},{'÷FWèd^FEÓÌU*H.'}},[7]={{'ú'},{'ĞœET@UIAyTGøDHUCó'}},
[15]={{'Ğ˜'},{'÷QLIAAZğGøLÄWKFEdÜViÇ.'}},[40]={{'÷ØhKÊ'},{'ÀVİzMr-Ñ„OùğGĞ“áFàÊFAİuùCuùVrêO.'}},
}local dA={[1]={{'Ğ§hİqiTGĞ“iËrêZ.'},{'Ğ§ÁDÊÍíAFXihKMPL&.'},{'Ğ§h ^QBAëhoP éó'}},
[2]={{'şíEØhğGĞ“íÓ+T.'},{'şFÆe ÑCNİXNj.'},{'÷@GşÚEFÉÔö.'}},
[4]={{'Ğ¯ùFYéFHW TDGşe VÔ Ğ›ö[.'},{'Ğ‘iÿFXNF^KGõÁÜió'},{'Ğ“ihy+ ÒÁÍöqJÑ„NT.'}},
[7]={{'Ğ“FN=FÁGıL =NFwPdÜ.'},{'Ğ–FåBENñjFÊUCÕWÁ.'},{'ĞœFqÑ„ÅRCEÕu.'}},
[15]={{'Ğ› åB ğGĞ ÒLIeÊN[*LÄ.'},{'ÀNFIA]FİXeEÃIÑ„jZ.'},{'Ğ£DzùGÛ@SNCFw=NFT  +Ç.'}},
[40]={{'ÀV*àN:P@LÉNÒöÑ„SGÀoÁ pğFCDÙÄ.'},{'ı[IöGúo=ùQCKÊ yS[qÁ.'},{'úFÁ -BiFiÃëËó'}},
}function af.name(f)return z((b5[f]or b5[4])[1])end
function af.joy(az)local h=az>=40 and 8 or az>=15 and 6 or 4;return af.s.run>=9 and C(h/2)or h end
A.later('fd_bread:? fd_queue:? fd_egg:? fd_cook:? fd_gout:?',224,function()return af,m,aa,c,a,q,t,V end)local function aG(f,e7,bl,at)f.satiety=G(f.satiety+e7,0,100);f.mood=G((f.mood or 60)+bl,0,100);f.stress=G((f.stress or 0)-at,0,100)end
local b6={{''},{'àSù s~'},{'ù'},{'VBQS'},{'&DP XD'},{'oÒQO'}}local function bk(eg,cD)
if o(100)>eg then return''end
local F=o(2)==1;local h=a.Foe.somebody(nil,F);local v=o(#b6)if v==4 then h=a.Foe.somebody(nil,true)end
aa.addContact(h,z(b6[v]),q.S(a.hero),cD)return' '..c('øVC=^DØf')..h..', '..z(b6[v])..'.'
end
local bC={{{'Ğ¢OWÍSWQLö'},{' +65,  '},1,0,9999,9,90,function(f)aG(f,65,14,14);if f.dineDay~=k()then m.fame(2);f.dineDay=k()end;return c('÷QLISFHCÇÆ Ñ„iCĞ˜JGõd sKZ.')end},
{{'ıehÃO'},{'+FLÄFïÎC=^DÊ'},3,0,9999,60,150,function(f)aG(f,80,22,24);m.fame(4)return({c('ĞœNXSI=JPd*EUGÛ tRC+Dp.'),c('÷Á*oÌAÍQ]*Fy*ÈEó'),c('ÀiùrÿJdIÆ]GøÚXI UIËÎ.')})[o(3)]..bk(45,38)end},
{{'Ğ›  '},{'FLÄFÄéCyÿÃØ'},3,1600,9999,45,200,function(f)aG(f,0,16,20);a.Odds.read(2);m.fame(3)return({c('Ğ“HhJWeèoÔGõÒNt ŞSAtÔIAäÔ[.'),c('Ğ¢UiPRXqÉXêJGÀÙíJFy XDZ.')})[o(2)]..bk(40,36)end},
{{'ıUIÆTT'},{'DTfæßÄOIÃH'},2,1700,9999,40,240,function(f,h)aG(f,10,8,8)if o(100)<=13+a.Odds.s(6)then f.cash=f.cash+h*6;return c('õBIpJdIqzJBLØGÛå ')..a.dollars(h*6)..'.'end
return c('õBIJBOEAJBEØÁGÀzàFßK^.')..bk(25,34)end},{{'õ:  '},{'  ,  +6'},2,1750,9999,110,0,function(f)
for M=1,3 do if f.alive then a.Week.restDay()end end
if not f.alive then return''end
aG(f,20,20,80);f.health=D(100,f.health+6);f.energy=100
return c('õ~BBù^FÓ+AULJ^GĞ¢ARw&ÏEXPdRCXS.')..bk(35,40)end},
{{'ÀiNèd^'},{'OP*ÇINFÃIHê'},2,1500,9999,300,180,function(f)if(f.oilY or-9)>a.year-5 then return nil,c('şOíÆä^ ÿÁRCÄà.')end
f.oilY=a.year;aG(f,0,14,4);a.Clan.honour(6);m.fame(5)return c('Ğ¥æ&ŞJPehKeéqyZİuGşuŞPdRNFßØäVRwÉsêÁ.')end},
{{'ÀYÁëØ^ '},{'ëÁFw=MFAp'},2,1784,9999,150,180,function(f)aG(f,0,26,26);m.fame(8)if o(100)<=8 then f.health=t(1,f.health-12);return c('÷SA*ÅèÑOGĞœÑWSÒj FŞGĞ—eC-12FQEK=^Zp.')end
return c('÷ñÜeèJUğFBYAAVCÉ].')end},{{'Ğ‘JŞW@^'},{'   Â·  +15'},1,0,9999,500,300,function(f)
if f.housing~='own'then return nil,c('Ğ‘J@öPWyDU^@^FBÉWÑŠÁ]h^Qó')end
if(f.ballD or-99)>k()-60 then return nil,c('ÀN ÿÁRCäDZ*HhJ.')end
f.ballD=k();aG(f,40,24,10);m.fame(15);a.Clan.honour(4)for M,x in ipairs(aa.contacts)do if x.cid==q.S(a.hero)then x.trust=D(100,(x.trust or 14)+6)end end
return c('Ğ¢×ùòEÔOGÀHòCæAA~oÜOÑ„FOÑ„RÁ[GõC=^CÜeCDòÙó')..bk(90,48)end},
{{'Ğ¤u×WP Ut'},{'   Â·   +25'},2,1600,9999,12000,120,function(f)af.s.font=af.s.font or{};local x=tostring(q.S(a.hero))if af.s.font[x]then return nil,c('õ Ñ„u× ÌICÃGĞ“YAVçÎ.')end
af.s.font[x]=a.year;aG(f,0,30,10);m.fame(40);a.Clan.honour(25)a.log(c('Ğ“'),c('úå Ñ„u× UA')..f.name..'.')return c('úÃFUTFGõ~BKBÆNhOqEèÑO.')end},
{{'şÅëC+S'},{'Å= HFÅ= TFÅÎhX'},3,1850,9999,900,0,function(f)for M=1,14 do if f.alive then a.Week.restDay()end end
if not f.alive then return''end
aG(f,60,40,100);f.health=D(100,f.health+10);f.energy=100
if a.Family.p and o(2)==1 then local j=a.Family.p;j.love=D(100,(j.love or 50)+20)end
return c('ĞLPSFßJTGşM× OZrLÈJqKJS.')..bk(80,50)end},
}af.LUX=bC
function af.open()local H,Z=q.city(a.hero),{};if H then for p,j in ipairs(bC)do if H.class>=j[3]and a.year>=j[4]and a.year<=j[5]then Z[#Z+1]=p end end end;return Z end
function af.go(...)return(e.F[8054]or e.cold(8054,function()return e,aj,af,m,bC,A,a,q,o,t,k end))(...)end
A.later('lx_soup:? lx_glove:? lx_twin:? lx_tip:?',225,function()return aj,m,aa,c,a,q,o,D,V end)
local function ac(f,au)if not f.alive then return end
local b,az=af.s,au and au.plan or a.Week.foodPlan
b.run=az>=7 and(b.run or 0)+1 or 0
b.thin=az==1 and(b.thin or 0)+1 or 0
if b.thin>4 and b.thin%2==0 then f.health=t(1,f.health-1)end
if az>=15 and q.S(a.hero)then
if o(3)==1 then m.fame(az==40 and 2 or 1)end
if a.Family.p and a.Family.p.cid==q.S(a.hero)and o(3)==1 then a.Family.p.love=D(100,(a.Family.p.love or 50)+1)end
end
if not m.free(20)or k()<(b.next or 0)then return end
local g=b.thin>=6 and'fd_bread'or az==40 and b.run>8 and o(8)==1 and'fd_cook'or az>=15 and b.run>50 and o(8)==1 and'fd_gout'or az<=2 and o(30)==1 and'fd_queue'or az>=2 and az<=7 and o(50)==1 and'fd_egg'
if g and m.push(g,{v=m.part(0.03,20,3000),m=a.dollars(m.part(0.03,20,3000))})then b.next=k()+150 end
end
local function eX(...)return(e.F[8055]or e.cold(8055,function()return aj,dA,c,b5,z,a,q,I end))(...)end
local function eI(...)return(e.F[8056]or e.cold(8056,function()return aj,af,c,bC,z,a,q,C,t end))(...)end
e.reg('feast',{reset=function()af.s={run=0}end,week_end=ac,extra=function()return{s=af.s}end,setExtra=function(u)af.s=u.s or{run=0};af.s.run=af.s.run or 0;af.msg=nil end,screens={table=eX,luxe=eI},})
end
do
local a=e.V
local C,D,t,I,G=e.math.fl,e.math.min,e.math.max,e.math.round,e.math.clamp
local c=a.L
local q,aj,A,L,aa,a_,m,bE,O=a.World,a.Civic,a.Scene,a.Hero,a.Know,a.Jobs,a.Tale,a.Odds,a.EduLaw
local o,V=A.dice,m.page
local function k()return a.elapsed or 0 end
local _={s={st=0,shut={}}};a.Axe=_
local aN={10,32,52,68}local function bi()return a_.current end
local function ar(l)return l.cid..':'..l.employer end
local function cy()_.s.stu=k()end
local fE=bE.read
function bE.read(h)cy();return fE(h)end
function _.fit(...)return(e.F[8057]or e.cold(8057,function()return _,L,aN,bE,a,G,C,bi,t,D,k end))(...)end
function _.line()local l=bi();if not l then return''end
local h,ak=_.fit(l)if _.s.rum then return c('õ ËZCÔFw= sHö.')end
if h<0 then return(ak or 0)>8 and c('õjA+VçÎf=&ŞDSFKBM[.')or c('õjA+VçÎ:RCQNŞUGĞ—j&f')..(_.s.st or 0)..'.'end
if(ak or 0)>=8 then return c('÷ONÌFßY~CC=öÍçó')end
return h>=25 and c('øBd@LM[P[WU.')or c('øJDEVç]F=çEN.')
end
local da=a_.listVacancies
function a_.listVacancies(X,ef,fD)local Z,y=nil,da(X,ef,fD)for p,r in ipairs(y)do
if(_.s.shut[X..':'..r.employer]or 0)>k()then if not Z then Z={};for g=1,p-1 do Z[g]=y[g]end end
elseif Z then Z[#Z+1]=r end
end
return Z or y
end
local function dm(l,K)return t(1,I(l.weeklyPay*(K or D(8,1+C((l.weeksWorked or 0)/26)))))end
local function cn(av)local l=bi();if not l then return end;a.log(c('Ğ '),av..' '..l.employer..'.');a_.quit();_.s.st,_.s.rum=0,nil end
_.lose=cn
local function di(l,Y)l.basePay=t(3,I((l.basePay or l.weeklyPay)*Y));l.weeklyPay=a_.effectivePay(a.person,l.basePay,l.craftId or 3)end
local function em(l)l.tier=t(1,(l.tier or 1)-1);di(l,0.72)local dg=c('ÿ: ');if not(l.posTitle or''):find(dg,1,true)then l.posTitle=dg..(l.posTitle or'')end
a.person.jobTitle=l.posTitle..' Â· '..l.employer
end
local function ej()local l=bi();return l and L.craftLevel(a.person,l.craftId or 3)or 20 end
A.later('ax_rum:? ax_saved:? ax_shut:? ax_son:? ax_mach:? ax_weak:? ax_out:? ax_poach:? ax_old:? ax_pens:?',226,function()return _,aj,L,a_,m,aa,c,bE,a,q,G,ej,em,o,C,bi,ar,cn,t,D,k,V,di,dm,cy end)
local dU={boom=1,stable=2,stagnant=4,decline=8}local function df(l)for M,r in ipairs(da(l.cid,3,true))do if r.employer==l.employer then return true end end end
local function bn(l)return a.noEvents or(l.roleId or 1)>=116 or(O.prisonDays or 0)>0 or a.Army and a.Army.f end
function _.rumour(l)_.s.rum={e=l.employer,cid=l.cid,w=k()+21+o(35),save=35};return m.push('ax_rum',{s2=l.employer})end
local function f_(l)local v=_.s.rum;_.s.rum=nil
if l.employer~=v.e or l.cid~=v.cid then return end
if o(100)<=v.save then m.push('ax_saved',{s2=l.employer});return end
local h=dm(l)*(v.sev and 2 or 1)_.s.shut[ar(l)]=k()+365+o(200);_.s.old=l
a.person.cash=a.person.cash+h
cn(c('À+zÇCså:'))if a.Week.acc then a.Week.acc.stopReason=c('õCÃEOX såÓ.')end
m.push('ax_shut',{s2=l.employer,v=h,m=a.dollars(h)})end
local function ac(f)local b=_.s;if not f.alive then return end
if not b.stu then b.stu=k()end
if O.course then cy()end
if(O.lastSelfStudyDay or-1)>b.stu then b.stu=O.lastSelfStudyDay end
for g,w in pairs(b.shut)do if w<=k()then b.shut[g]=nil end end
local l=bi()if not l then
b.rum=nil
if f.age>=65 and not f.pension and a.year>=1890 and(f.weeksExp or 0)>=400 and m.free(10)then local h=aj.at(7+C(D(f.weeksExp,2000)/250));m.push('ax_pens',{v=h,m=a.dollars(h)})end
return
end
if bn(l)then return end
if a.Hands and a.Hands.three>(b.h3 or 0)then b.st=t(0,(b.st or 0)-1)end
b.h3=a.Hands and a.Hands.three or 0
if b.rum then if k()>=b.rum.w and not A.q[1]then f_(l)end;return end
if not m.free(14)or(l.weeksWorked or 0)<10 then return end
if f.age>=63 and k()>=(b.old3 or 0)and(f.weeksExp or 0)>=200 then local h=t(2,I(l.weeklyPay*0.45));b.old3=k()+1095;m.push('ax_old',{v=h,m=a.dollars(h)});return end
local bN=_.fit(l)if bN<0 and k()>=(b.nx or 0)then
if o(100)<=D(45,8-bN)then
b.st=(b.st or 0)+1;b.nx=k()+40
if b.st>=3 then m.push('ax_out')else m.push('ax_weak',{s2=tostring(b.st)})end
end
return
elseif bN>=15 and(b.st or 0)>0 and o(12)==1 then b.st=b.st-1 end
if k()<(b.next or 0)then return end
local H=q.Cities()[l.cid];local e_=H and aj.econState(H).id or'stable'if o(1000)<=(dU[e_]or 2)*(df(l)and 0.3 or 1)then b.next=k()+300;_.rumour(l);return end
local v=o(1000)if v<=3 and(l.tier or 1)>=2 and not df(l)then
if m.push('ax_son',{n=(a.Foe.somebody(nil,false)),f=false})then b.next=k()+400 end
elseif v<=6 and a.year>=1880 and(l.load or 1)>=2 and(l.tier or 1)<=2 then if m.push('ax_mach')then b.next=k()+400 end
elseif v<=14 and bN>=25 and(l.weeksWorked or 0)>=30 then
local i;for M,r in ipairs(a_.listVacancies(l.cid,nil,true))do if r.employer~=l.employer and r.craftId==l.craftId then i=r.employer end end
if m.push('ax_poach',{s2=i or c('ıÅ*HÌ')})then b.next=k()+300 end
end
end
_.week=ac
function _.heir()_.s={st=0,shut=_.s.shut,stu=k()}end
e.reg('axe',{reset=function()_.s={st=0,shut={}}end,week_end=ac,extra=function()return{s=_.s}end,setExtra=function(u)local b=u.s or{};b.st,b.shut=b.st or 0,b.shut or{};_.s=b end,
})
end
do
local a=e.V
local C,D,t,I,G=e.math.fl,e.math.min,e.math.max,e.math.round,e.math.clamp
local c=a.L
local q,A,aa,m=a.World,a.Scene,a.Know,a.Tale
local o,V=A.dice,m.page
local function z(r)return c(r[1],r[2])end
local function k()return a.elapsed or 0 end
local J={s={l={}}};a.Stake=J
local a0={{{'À+zÇCO'},0,9999},{{'şÑ„  '},1700,9999},{{'Ğ¤zíVù'},1800,9999},{{'Ğ +UCDOV'},1850,1960},
{{'ĞœS&ùBÆÅ'},0,1930},{{'şOÊW*Lùt'},0,1800},{{'şoXQPİuö'},1900,1990},{{'ĞœDLTPSÓ+V'},1880,9999},{{'Ğ›öÿ '},1912,1960},{{'ì~ OzÁ&V'},1922,1985},{{'õUC ~ÊV'},0,9999},{{'Ğ›Ñ„@@^V'},1870,9999},
{{'Ğ­HÎCo'},1955,9999},{{'ĞœoPWN'},1996,9999},{{'Ğ“á&ùBÆ'},1780,9999},{{'ĞœE s^@æ'},1750,9999},}J.WHAT=a0
local function c8()for M=1,40 do local p=o(#a0);if p>1 and a.year>=a0[p][2]and a.year<=a0[p][3]then local a9;for M,j in ipairs(J.s.l)do a9=a9 or j.w==p end;if not a9 then return p end end end;return 11 end
function J.room()return#J.s.l<4 end
function J.found(h,F,r,fw,j,bQ,K)local y=J.s.l;if#y>=4 then return false end
y[#y+1]={n=h,f=F and true or false,w=K or c8(),p=r,v=r,pct=fw or 50,q=G(I(j or 50),5,95),t=k()+182,dv=0,kid=bQ,d=k()}a.log(c('ı'),c('ı: ')..z(a0[y[#y].w][1])..', '..a.dollars(r)..'.');return y[#y]
end
function J.worth()local h=0;for M,j in ipairs(J.s.l)do h=h+j.v end;return h end
function J.title(j)return z(a0[j.w][1])end
local function d7(n)return J.s.l[n.i or 0]end
local function ce(p)return table.remove(J.s.l,p)end
local function ec(f,n,a6,j)if not J.room()then a.err=c('ıYhCNfçCÉ+M.');return false end
local h=t(5,C((n.v or 50)*a6));if m.need(f,h)then return false end
f.cash=f.cash-h;J.found(n.n,n.f,h,a6==1 and 50 or 25,j or 50,nil,n.w);J.s.ask=nil
for M,x in ipairs(aa.contacts)do if x.name==n.n then x.trust=D(100,(x.trust or 20)+10)end end
return true
end
local d5={{'ÀæòÅğFK^ ÿÁ OFK^ ypGıÚViRpòÆJÑ„NFJÑ„NË sDOVJ.'},{'ÀYVo@UÏ {n} {HZ|HZ} XPYU*EÆDYG÷yòÃGıYP ûıSü.'}}
local be={{'{n} {Á|}  . Ğ­     . û{s}! ø {m}. À  ü.'}}A.later('ve_ask:? ve_ask2:? ve_bust:? ve_big:? ve_more:? ve_off:? ve_buy:?',227,function()return m,aa,c,J,a,d5,be,d7,ec,o,ce,C,t,D,k,V end)function J.step(...)return(e.F[8058]or e.cold(8058,function()return G,o,C,t,I end))(...)end
local cL={{{'ÛPÁ*HñZfùÑ„åW~Ç[FAÑwNGıSEÄM XÙ].'},{'ıSET@SfKVoBFKVoBzÑ„Nğ.'},{'õWNCÊrM× DeqAORJÚGÀNÍ+.'}},{'ÛŞïAÆNhDO&ùGĞ¦NéİOÄ.'}}
local function cF()local y={}for M,x in ipairs(aa.contacts)do if(x.trust or 0)>=36 and x.name~=J.s.lastn then y[#y+1]=x end end
local x=y[1]and y[o(#y)];if not x then return end
return x.name,x.fem,x.trust
end
local function ac(f)local b=J.s;if not f.alive then return end
for p=#b.l,1,-1 do
local j=b.l[p]if k()>=j.t then
local g,w=J.step(j)if(w or 0)>0 then f.cash=f.cash+w;a.log(c('ı'),J.title(j)..c(':PBY*zA')..a.dollars(w)..'.')end
if g=='bust'then
ce(p);a.log(c('ı'),J.title(j)..c('fsåFæUE')..a.dollars(j.p)..'.')
m.push('ve_bust',{n=j.n,f=j.f,v=j.p,s2=J.title(j)})elseif g=='big'then m.push('ve_big',{n=j.n,f=j.f,i=p,s2=J.title(j),v=j.v,m=a.dollars(j.v)})end
break
end
end
if b.ask and k()>=b.ask.d and not A.q[1]then
local n=b.ask;b.ask=nil
m.push('ve_ask2',{n=n.n,f=n.f,v=(n.v or 50),m=a.dollars((n.v or 50)),w=n.w,q=n.q,s2=z(n.seen==1 and cL[1][n.q>=62 and 1 or n.q>=38 and 2 or 3]or cL[2])});return
end
if not m.free(18)or k()<(b.next or 90)or o(3)>1 then return end
if#b.l>0 and o(2)==1 then
local p=o(#b.l);local j=b.l[p];local v=o(10)if k()-j.d<100 then return end
local n={n=j.n,f=j.f,i=p,s2=J.title(j)}local g
if v<=5 and f.cash>=j.v*0.4 then g,n.v='ve_more',t(5,C(j.v*0.3))elseif v<=7 and not j.kid then g='ve_off'else g,n.v='ve_buy',I(j.v*(1.05+o(35)/100))end
if(n.v or 50)then n.m=a.dollars((n.v or 50))end
if m.push(g,n)then b.next=k()+120+o(90)end
return
end
if J.room()and f.cash>=60 then
local h,F,fW=cF();if not h then return end
local r,K=m.part(0.2,30,40000),c8()if m.push('ve_ask',{n=h,f=F and true or false,v=r,m=a.dollars(r),w=K,s2=z(a0[K][1]),q=22+o(52)+C((fW or 40)/10)})then b.lastn=h;b.next=k()+90+o(90)end
end
end
function J.heir()J.s={l=J.s.l,next=k()+120}end
function J.help(...)return(e.F[8059]or e.cold(8059,function()return e,m,c,J,a,D,k end))(...)end
function J.sell(p)local j=J.s.l[p];if not j then return{'Ğ­@YAPdŞCN.'}end
return e.tx(function()local h=C(j.v*0.85);ce(p);a.person.cash=a.person.cash+h;a.log(c('ı'),J.title(j)..c(':@Y*HêÆB')..a.dollars(h)..'.');a.err=c('ıY*Hê=f')..a.dollars(h)..'.';return true end)
end
local function an(...)return(e.F[8060]or e.cold(8060,function()return c,J,a,C,t,k end))(...)end
e.reg('stake',{reset=function()J.s={l={}}end,week_end=ac,extra=function()return{s=J.s}end,setExtra=function(u)J.s=u.s or{};J.s.l=J.s.l or{}end,deal_cards=function(ag)if a.person.cash>=60 or#J.s.l>0 then ag[#ag+1]={c('ıYAô@S')..(#J.s.l>0 and': '..a.money(J.worth())or''),a.go('stakes')}end end,
screens={stakes=an},})
end
do
local a=e.V
local C,aw,D,t,I,G=e.math.fl,e.math.abs,e.math.min,e.math.max,e.math.round,e.math.clamp
local c=a.L
local q,aj,aa,L,ab=a.World,a.Civic,a.Know,a.Hero,a.Store
local Q={edit='',lat=false,cap=true,walkMsg=nil,scaleCid=nil,scaleIdx=1,arch={}}
a.UI=Q
local function ah()return q.S(a.hero)end
local function bP()a.screen=ah()and'place'or'map'end
function Q.topBar(fr)a.cut(0,0,480,78)a.statusLine()a.line(0,77,479,77);a.line(60,36,60,77)for p=0,2 do a.ink(15,46+p*9,30,4)end
a.hit(0,35,60,43,a.go('menu'),c('Ğœö'))
local ds=a.weekday()a.bold(68,39,a.weekdays()[ds],130,18);a.text(68,58,a.stamp(0),130,16)a.hit(62,36,137,41,a.go('season'),c('ş'))if fr and a.sel~=a.hero and q.routeSteps(a.sel)then
a.card(204,39,142,35,a.go('trip'))a.bold(206,46,c('õ '),138,19,true)
elseif a.Week then
local cM=a.Jobs and a.Jobs.current
local n,B=c('÷'),c('')if a.Trip and a.Trip.away()then n,B=c('õİ^×H'),c('×R+S')elseif a.Runs and a.Runs.away()then n,B=c('õ '),c('eB^')
elseif not cM then n,B=c('Ğ‘ '),c('×R+S')elseif ds>5 then n,B=c('õ'),c('×R+S')elseif cM.lastShiftDay==a.elapsed then B=c('')end
a.line(200,36,200,77)a.bold(208,39,n,122,18);a.text(208,58,B,122,16);a.bold(333,43,'â€º',16,24)
a.hit(201,36,150,41,a.go(a.Runs and a.Runs.away()and'run'or'week_plan'),c('À×R+S'))end
Q.skips(77)end
function Q.live(h)if a.Runs and a.Runs.locked()then return end
if a.screen~='week_report'then Q.from={a.screen,a.filter,a.page}end
a.Week.advanceTurn(h)
end
function Q.resume()local F=Q.from
Q.from=nil
if F and e.screens[F[1]]and a.person.alive then a.screen,a.filter,a.page,a.navFilter=F[1],F[2],F[3],true
else a.screen=ah()and'place'or'map'end
end
local dQ={map={26,24,'A+B+B,G,<,<->-9-9.:.7.7/8/6/60404151313242222333232414150506160607/7/808/8/9.9.:/:.:.<-<-=.=.>->-?.?.@,@W@<@<A-A-B.B.C-C -C-D.D.F/F/G.G/G/H0H0I/I0I0J1J1K0K1K1L2L2M3M1M2M2N4N4O5O3O4O4P6P6Q8Q8R7R:R:S9S>S>T;THTCTCU@UBUBVBSCSASBSBRCRCQBQBPCPCOBO BOBNDNDMBMBLDLDKEKBKBJEJEIBIBHEHEGFGBGBFFFFGEGEKDKDNCNCTETESJSJRIRLRLQMQKQKPKQMQMPOPOOPONOOOONQNQMRMPMQMQLRLRKSKSJTJRJSJ SJSITITHUHSHTHTGUGUFTFUFUDVDVCUCUBVBVAUAUHTHTJSJSKRKRMQMQNPNPOOOOPMPMQLQLRJRJSHSHT>T>S:S:R8R8P8Q6Q6P5P5O4O4N3N3M2M2L1L1J 1J0J0H/H/F.F.A1A1B<B<C5C8C8D<D<E?E>E>F<F<G=G;G;H:H;H;G<G<E>E>DADAC?C@C@BABAAAD?D?E<E<@C@CAEAEBFBDBEBECFCFDHDHEIEGEHEHFIF IFIGJGJHJGIGIEHEHDFDFBEBE@@@@?>?>>?>=>==>====<;<;;<;:;::;::::9999899:9:;;;;<=<=>>>>@B@B>C>C=D=B=B<E<E;D;G;G<J<J=G=N=N>Q> Q>G>G?V?V>U>U=V=V<U<U:T:T9U9T9T8S8S7T7T6R6R5S5R5R4Q4Q3R3P3P2Q2O2O1P1N1N0O0M0M/K/K0K.L.I.I-J-E-I-I.K.K/M/M0N0N1O1O2P2P3Q3 Q3Q4R4R6S6S8T8T:U:U?Q?Q>N>N=J=J<G<G:E:F:F9H9H8I8H8H9G9G;E;E<D<D=C=C>B>B@.@.9/9/707051514242232314140606/8/808.9.9-<-<,@, @,@-B-A-A.@.@/A/A0@0@1A1A2?2?3A3A4?4?5>5A5A6>6>7A7A8>8>9=9A9A:=:'},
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
}function a.pic(aP,u,s,aV)local w=dQ[aP]if not w then return end
u,s=I(u)-w[1],I(s+a.oy)-w[2]if aV and w.x==u and w.y==s then for g=1,#w.p do a.g:polyline(w.p[g])end;return end
if aV then w.x,w.y,w.p=u,s,{}end
for K in w[3]:gmatch('%S+')do
local H={K:byte(1,-1)}
for g=1,#H do H[g]=H[g]-(H[g]>92 and 41 or 40)+(g%2==1 and u or s)end
if aV then w.p[#w.p+1]=H end
if#H==4 and not aV then a.g:line(H[1],H[2],H[3],H[4])else a.g:polyline(H)end
end
end
function Q.dock()local cz=a.ru and{'ĞšĞ°Ñ€Ñ‚Ğ°','ĞœĞµÑÑ‚Ğ¾','Ğ“ĞµÑ€Ğ¾Ğ¹','Ğ”ĞµĞ»Ğ°','Ğ”Ğ½ĞµĞ²Ğ½Ğ¸Ğº'}or{'Map','Place','Hero','Affairs','Journal'}
local cB={'map','place','hero','deals','journal'}a.cut(0,704,480,96);a.line(0,705,479,705)for p=1,5 do
local u=(p-1)*96
local cS=(a.screen==cB[p])or(p==1 and a.screen=='world')a.hit(u,706,96,94,function()a.open(cB[p],1);a.layerKey=nil end,cz[p])
if cS then a.ink(u+8,706,80,6)end
a.pic(p==3 and a.person and a.person.sex==2 and'lady'or cB[p],u+48,743,a.g.polyline~=nil)if cS then a.bold(u,774,cz[p],96,16,true)else a.text(u,774,cz[p],96,16,true)end
end
end
function Q.skips(S)if not(a.Week and a.person and a.person.alive and a.playing())then return false end
a.cut(351,35,129,S-35)for p,h in ipairs({1,7})do
local u=352+(p-1)*64
a.ink(u,35,2,S-35)a.hit(u,35,64,S-35,function()Q.live(h)end,p==1 and c('ı')or c('ø'))local Y=C((35+S)/2)-9
for g=1,p do
local j,H=u+33-p*7+(g-1)*13,{}for v=0,10 do local K=1+D(v,10-v)*2;local y,i=j,j+K;if v%2==1 then y,i=i,y end;H[#H+1]=y;H[#H+1]=Y-6+v;H[#H+1]=i;H[#H+1]=Y-6+v end
a.g:polyline(H)end
a.bold(u+2,Y+8,p==1 and c('ı')or c('ø'),61,15,true)end
return true
end
local function c0()local aU=ab and ab.loadIndex()a.header('LIFE 17   /   '..e.ver)a.icon(240,160,2)a.bold(8,258,c('÷ '),464,29,true)
local bR=aU and aU.slots[aU.lastSlot or 0]local s=308
if bR then
a.btn(8,s,464,76,c('ÀHYMf')..bR.heroName..' Â· '..bR.dateStr,function()ab.loadSlot(bR.sid)end)s=s+86
end
a.btn(8,s,464,70,c('ø '),function()a.Guide.newGame()end)
a.btn(8,s+78,464,62,c('÷ '),function()a.pending,a.nn,a.nd,a.start,a.draft=1,2,5,e.cfg.defaultStartYear or 1932,''a.candidate=nil;L.reroll()local J=a.Story
a.originPick=J and(1+C(a.now()/7)%#J.ORIGINS)or 1
a.screen=J and'origin'or'creator'
end)a.btn(8,s+148,228,62,c('÷'),a.go('slots'))a.btn(244,s+148,228,62,c('Ğœ  '),function()a.open('roster',2)end)if aU and aU.hasLegacy11 then
a.btn(8,s+218,464,56,c('ÀLUÃA 1.1 (#')..tostring(aU.legacySeed)..')',a.go('import11'))
end
a.btn(8,722,150,64,a.ru and'English'or'Ğ ÑƒÑÑĞºĞ¸Ğ¹',a.otherLang)a.btn(322,722,150,64,c('õ'),a.quit)a.btn(165,722,150,64,c('ş '),function()a.Guide.topic=nil;a.screen='help'end)end
local function eA()a.header(c('Ğœ   1.1'))
a.wrap(c('øUEOUC1.1GĞ˜~ÎhÑ„RCUM[Gş*HYM?'),84)a.btn(8,240,464,72,c('Ğ–Ö Ñ^è'),function()ab.importLegacy11(true,1)end)
a.btn(8,328,464,72,c('úåIT Qd'),function()ab.importLegacy11(false,2)end)a.bottom(a.go('start'))end
local function eW(...)return(e.F[8061]or e.cold(8061,function()return c,ab,a end))(...)end
local function eS(...)return(e.F[8062]or e.cold(8062,function()return c,ab,Q,a end))(...)end
local function ep()local fX=Q.bio and ab.readCompletedBio(Q.bio)a.header(c('À '))a.wrap(fX or c('À~H]DAÉOZp.'),80,444,26)
a.bottom(function()a.open('roster',3)end)end
local d_={2,3,5,7,9}local dD={{1925,{'Ğ›FHØFHoGÀpEÁR+Sö.'}},{1945,{'Ğ^yZFOFLÄCjYÁ.'}},
{1970,{'Ğ¨ÓFY~Z&ğFSiŞWÓ+.'}},{1995,{'Ğ¢SiŞPF^öLP oDMÔó'}},{9999,{'Ğ˜LNFK^qSÑ„uP T×ó'}},
}local function fM(...)return(e.F[8063]or e.cold(8063,function()return a,C,I end))(...)end
local function fQ(u,s)for g=0,15 do
local n,v=g*math.pi/8,g%2==0 and 21 or 17
a.line(u+12*math.cos(n),s+12*math.sin(n),u+v*math.cos(n),s+v*math.sin(n))end
local ai={}for g=0,16 do local n=g*math.pi/8;ai[#ai+1],ai[#ai+2]=I(u+9*math.cos(n)),I(s+a.oy+9*math.sin(n))end
a.g:polyline(ai)for g=-2,6,2 do local j=math.sqrt(81-g*g);a.line(u+g*0.4,s+g,u+j,s+g)end
end
local function eL(...)return(e.F[8064]or e.cold(8064,function()return e,dD,L,c,d_,Q,a,q,G,C,t,D,fM,fQ end))(...)end
local function er(...)return(e.F[8065]or e.cold(8065,function()return c,a,C end))(...)end
local function es(...)return(e.F[8066]or e.cold(8066,function()return L,c,ab,Q,a,G,t end))(...)end
function Q.createLife()local f=a.candidate or L.reroll()local k=C(a.now())e.resetState()a.seed=tonumber(a.draft)or(1+(k*7+74219)%999983)
if a.seed==0 then a.seed=1 end
a.hr=1+(a.seed*31+k)%99991
a.profile=a.mode or 1;a.chance=a.pendingChance or 6
a.nations=a.nn or 2;a.density=a.nd or 5
a.base=a.start or 1932;a.year=a.base;a.date(7);a.day=1;a.hour,a.minute=8,0;a.elapsed=0
a.atlasMode,a.debug,a.boat,a.car=false,false,false,false
a.logbook,a.logPages,a.pressPages={},0,0
a.gv=2
Q.arch,Q.walkMsg={},nil
ab.newGame()a.inGame=true
q.resize(a.pending or 1)q.gen()L.spawn(f)a.candidate=nil
q.updateRoutes()a.nav,a.savedDay,a.saveTaps={},0,0
a.dirty=true
a.open('place',1)ab.saveSlot(0,true)
if a.Story and a.Story.pending then a.screen='story'end
end
local function cV()Q.createLife()if a.Past and#a.Past.before>1 then a.open('life',2)end
end
function Q.startLife()local aU=ab.loadIndex()local b=aU.slots[0]if b then
a.confirm(c('øÈVö ?'),b.heroName..', '..b.dateStr..c('fÑBIMP ÓOUAAN jUUGĞ§y áÖÁFsMC ËP û÷OUü.'),cV,c('øÈVö'))
else cV()end
end
local function eD(...)return(e.F[8067]or e.cold(8067,function()return c,Q,a,C end))(...)end
local function c_()local cW=(a.screen=='world')q.prepare()q.showmap(cW)Q.topBar(true)local b3=a.ink
local fL={
{function(u,s)a.pic('flag',u,s)end,a.go('spots'),c('Ğœ ')},{function(u,s)a.pic('layers',u,s)end,a.go('layers'),c('÷ ')},{function(u,s)b3(u-10,s-1,21,3);b3(u-1,s-10,3,21)end,function()if cW then a.screen='map';return end
local X=q.S(a.sel)if X and not q.Cities()[X].ghost and a.Town then a.Town.show(X);a.Town.back='map'else a.err=c('Ğ‘ÙCßçEeBAL&:W=JB=MCÆ~o R.')end
end,c('Ğ‘')},
{function(u,s)b3(u-10,s-1,21,3)end,a.go('world'),c('ı')},{function(u,s)a.pic('aim',u,s)end,function()a.sel=a.hero;a.center=a.hero;a.layerKey=nil;a.screen='map'end,c('ş ')}}for g,B in ipairs(fL)do
local s=327+49*(g-1)a.cut(422,s,52,45);a.card(422,s,51,44);a.hit(422,s,51,44,B[2],B[3])
B[1](448,s+22)end
a.cut(0,576,480,128);a.card(7,580,466,118)if q.drawMiniIcon then q.drawMiniIcon(a.sel,38,636)end
a.line(68,590,68,688)local H=q.city(a.sel)local X=q.S(a.sel)a.bold(78,588,H and q.title(H)or q.name(a.sel),222,22)local aD=H and X and aa.publicSummary(X)or nil
a.text(78,620,aD and(aD.popStr..' Â· '..aD.econTag)or q.temp(a.sel),222,17)local dq=q.routeSteps(a.sel)local b8=(aD and aD.badge and aD.badge~='')and(' Â· '..(aD.badge:match('^[^Â·]+ Â·[^Â·]+')or aD.badge):gsub(' $',''))or''a.text(78,652,a.sel==a.hero and(c('õ ')..b8)
or(dq and dq>0)and(c(' ')..math.ceil((q.routeCost(a.sel)or 5)/5)..c(' ')..b8)or(c('  ')..b8),222,16)if a.sel==a.hero then
a.btn(306,586,160,104,ah()and c('õ ')or c('À'),function()a.open('place',1)end)
else
a.btn(306,586,160,50,H and c('ú ')or c('ú'),a.go('inspect'))a.btn(306,640,160,50,c('Ğœ'),a.go('trip'))end
Q.dock()end
local function dl(...)return(e.F[8068]or e.cold(8068,function()return aa,Q,a,q end))(...)end
local function eq(...)return(e.F[8069]or e.cold(8069,function()return e,aa,c,Q,a,q,G,ah,bP,t end))(...)end
local function eB(...)return(e.F[8070]or e.cold(8070,function()return aa,c,a,q,dl end))(...)end
local function eZ(...)return(e.F[8071]or e.cold(8071,function()return e,aj,L,aa,c,Q,a,q,G,C,ah,bP,t,I end))(...)end
local function ed(...)return(e.F[8072]or e.cold(8072,function()return e,L,c,Q,a,q,G,C end))(...)end
function Q.eatRation()local f=a.person
if(f.rations or 0)<1 then a.err=c('À .');return end
if f.satiety>=95 then a.err=c('õ .');return end
e.tx(function()f.rations=f.rations-1;f.satiety=G(f.satiety+40,0,100)end)end
function Q.takeMeds()local f=a.person
if(f.meds or 0)<1 then a.err=c('Ğ›TDRN.');return end
if(f.illness or 0)==0 then a.err=c('Û eÄGĞ›TDEz~M[ró');return end
e.tx(function()f.meds=f.meds-1;f.illness=f.illness-1;L.heal(f,8)end)a.err=f.illness==0 and c('Û eÄ.')or c('÷JEÏó')
end
local function eP()Q.topBar(false)local f=a.person
local X=ah()local H=q.city(a.hero)if not H or H.ghost then ed(f);Q.dock();return end
if a.Doom and a.Doom.door()then a.screen='scene';return end
aa.onArrive(X)local aD=aa.publicSummary(X)
local c1=a.Events and a.Events.here(X)[1]a.bold(16,84,q.title(H),448,24)a.text(16,118,aD.popStr..' Â· '..aD.econTag..' Â· '..q.temp(a.hero)..(c1 and(' Â· '..a.Events.title(c1))or''),448,18)a.tabs({c('ş'),c('ú '),c('Ğ›ö'),c('À')},{[4]=function()a.Town.show(X)end})
if a.filter==1 then
local l,bp,bo=a.Jobs and a.Jobs.current,a.Items,a.Biz
local fF=bp and bp.weeklyRoomRent(H)or 8
local fe=f.housing=='hotel'and c('ù')or f.housing=='relatives'and c('Ä ÁC HÎ')or f.housing=='own'and c(' ')
or bp and bp.lease and('$'..bp.lease.weekly..c('PR+Sö'))or(c('åAN! X $')..t(3,I(fF*0.65)))local bb=a.EduLaw
local fc={{c('ş '),{c('À'),c('+FXFö'),'go_walk'},
{c('Ğœ'),c('+F~êFKêğ'),'shop'},{c('Ğ–Á'),fe,'housing'},{c('Ğ‘ù'),(f.illness or 0)>0 and c('ÄÍçÎfsM')or c('Á  $6'),'clinic'}},
{c('ıSEAU'),a.Trip and a.Trip.cur and{c('ş^×HT'),c(' ')..a.Trip.cur.p..c('  ')..a.Trip.cur.n,'mission'}or{c('Ğ '),l and('$'..l.weeklyPay..c('PR+Sö'))or c('ÊTAeê'),'jobs'},
{c('À~OXğ'),c('ÆÌçEdV'),'gigs'},{c('÷Á '),bo and#bo.firms>0 and(c(' ')..a.dollars(bo.firms[1].cash))or c('X XíEs~'),'business',bo and#bo.firms>0 and 1 or 2},
{c('Ğ‘'),bb and#bb.loans>0 and c('Pdİ+M')or c('ÇIZAñÔIY'),'bank'}},{c('Ğ“'),{c('Ğ£Á'),bb and bb.course and c(' Á')or c('Ëq^'),'edu_law'},
{c('÷qsu'),bb and bb.legalCase and c('Æd@S!')or c('wÌIæ]'),'law'},{c('Ğ '),a.Politics and a.Politics.mayorCid==X and c('Ê ToN')or c('ÑqÄi'),'politics'},
{c('õ'),c('ZNFKÔğF'),'transit',1},{c('Ğ“'),a.Press.fresh()and c('R^LF$1')or c('^L ËU'),function()a.Press.view=nil;a.open('press',1)end},
{c('ş'),c('DğFsFp'),'underworld',1}},}local s=204
for M,ap in ipairs(fc)do
a.bold(12,s,ap[1],300,16);a.line(12+(ap[1]and#ap[1]>0 and 150 or 0),s+11,470,s+11);s=s+22
local g=0
for j=2,#ap do
local bV=ap[j];local al=bV[3]
if type(al)=='function'or e.screens[al]then
local u=8+g%2*234;local r=s+C(g/2)*60
g=g+1
a.card(u,r,230,56,type(al)=='function'and al or function()a.open(al,bV[4]or 1)end)a.bold(u+12,r+5,bV[1],208,20)a.text(u+12,r+31,bV[2],210,16)
end
end
s=s+C((g+1)/2)*60+4
end
elseif a.filter==2 then
dl(X,207,61)else
local fx=a.Social and a.Social.townPeople(X)or{}for p,a5 in ipairs(fx)do
local s=208+(p-1)*82
a.card(8,s,464,76,function()a.Social.openTalk(a5)end)a.Face.who(13,s+4,0.62,a5)
a.bold(84,s+8,a5.name,238,20)a.text(84,s+34,a5.role..' Â· '..a.lower(a5.place),356,17)a.box(330,s+14,90,12);a.ink(332,s+16,C(86*G(a5.trust,0,100)/100),8)a.text(84,s+54,a.Social.friendTier(a5.trust),290,16)a.bold(446,s+22,'â€º',22,28)end
a.btn(8,624,464,62,c('ĞœÑ: ')..aj.mayor(H),function()aa.record(X,'mayor',aj.mayor(H),c('Á'),true)if e.screens.politics then a.screen='politics'end
end)end
Q.dock()end
local function ey(...)return(e.F[8073]or e.cold(8073,function()return L,c,Q,a,q,G,C,ah,t end))(...)end
local function eu(...)return(e.F[8074]or e.cold(8074,function()return e,c,Q,a end))(...)end
local b0={rent={'ş'},jobs={'Ğ '},clinic={'Ğ‘ù'},edu={'Ğ£Á'},mayor={'ĞœÑ'},price={'Ğ¦'}}
local function e2(g)if b0[g]then return c(b0[g][1],b0[g][2])end
local aH=tonumber(tostring(g):match('^item_(%d+)$'))local w=aH and a.Items and a.Items.def(aH)return w and c(w[2],w[3])or tostring(g)end
local function fk(h)local cX,ct=a.logbook or{},ab.pageSize
local ak=(a.logPages or 0)*ct
local ap=ak+#cX-h+1
if ap>ak then return cX[ap-ak]end
local bT=C((ap-1)/ct)+1
if Q.arch.n~=bT or Q.arch.g~=a.gid then Q.arch={n=bT,g=a.gid,e=ab.readArchivePage('lg',bT)}end
return Q.arch.e[ap-(bT-1)*ct]or'â€”'end
local function eC(...)return(e.F[8075]or e.cold(8075,function()return aa,c,ab,Q,a,q,G,e2,C,ah,fk end))(...)end
function Q.walkTo(al)local ae,Y=a.Way.start('foot',al);if not ae and Y then a.err=Y end;return ae end
local function eY(...)return(e.F[8076]or e.cold(8076,function()return e,L,c,Q,a,q,C,ah,t end))(...)end
local function eG(...)return(e.F[8077]or e.cold(8077,function()return c,ab,a end))(...)end
local function eT(...)return(e.F[8078]or e.cold(8078,function()return c,Q,a,q,C end))(...)end
local function eK(...)return(e.F[8079]or e.cold(8079,function()return e,c,ab,a end))(...)end
local function eV(...)return(e.F[8080]or e.cold(8080,function()return c,ab,a end))(...)end
local function ev(...)return(e.F[8081]or e.cold(8081,function()return e,c,ab,a,C end))(...)end
e.reg('ui_shell',{drawFallback=c0,dock=Q.dock,startLife=Q.startLife,createLife=Q.createLife,screens={start=c0,import11=eA,slots=eW,roster=eS,bio=ep,
new=eL,code=er,creator=es,letter=eD,map=c_,world=c_,place=eP,go_walk=eZ,city_item=eq,hero=ey,deals=eu,journal=eC,
trip=eY,inspect=eB,layers=eG,season=eT,menu=eK,settings=eV,diagnostics=ev,}})
end
do
local a=e.V
local C,D,t,G=e.math.fl,e.math.min,e.math.max,e.math.clamp
local c=a.L
local q,L,ab=a.World,a.Hero,a.Store
local function z(r)return c(r[1],r[2])end
local aM={topic=nil}a.Guide=aM
local cQ={{{'ø,  '},{'Ğ‘ÕİåA]IêÁ 24Í~HDFBUBX&N 40Gş^QBZAyÿMfûĞœÃüFûĞ–ZÁü.'},function(f)return f.housing~='none'end,'housing'},
{{'ø '},{'ûĞœÃüFûĞ XüGĞ‘LMCöör~ÿöfq=Ä XHöW+öÿö.'},function()return a.Jobs.current~=nil or a.Biz and#a.Biz.firms>0 or a.Politics.mayorCid>0 end,'jobs'},
{{'ıæÖEKğ'},{'øMCûø+SüPñGÀQÇ*EK+S&TF+BAZÁWÔ[Wj.'},function(f)return(f.weeksExp or 0)>=1 end,nil},
{{'úæÖ$50'},{'Ğ­wsdëYÕGõO DM X $6FäÿU=R+S@eó'},function(f)return f.cash>=50 end,nil},{{'ÛM[ ZAÄODA tÌ'},{'õL YfûĞœÃüFûĞ£ÁüGøÄ ODÁqjFÆTWUó'},function(f)return(f.edu or 1)>=2 or a.EduLaw.course~=nil end,'edu_law'},
{{'À=^M[W ö'},{'ûĞœÃüFûĞ›öüGıÅrTÔ OXFKÚÔ@UjFäYÓö Bd.'},function()return#a.Know.contacts>=2 end,'place'},
{{'ÛOFOAÏEM'},{'÷Ø@^Fs~FtFÌEÑOFeGĞ¦SAQP ûıSü.'},function(f)return f.housing=='own'or a.Biz and#a.Biz.firms>0 or a.Family and a.Family.p~=nil or a.Politics.mayorCid>0 end,'goals'},
}function aM.nextStep()for g,b in ipairs(cQ)do if not b[3](a.person)then return g,b end end end
local dZ={{{'÷ôÏE=Q'},{'AAwCS]'}},{{'Ğ§wÆÑO'},{'DHíñF×S'},{
{'õL DHT:PtFUFeC(Ğ—)F~HDI(Ğ‘~)FáI(÷)FLÄ (øL)GÀLÄCAtÍçFt GøLÄRye.'},
{'õ&*ÇIàéGûşüfËBGûĞœÃü:PÁFwæßSÈÜeGûĞ“HüfeFUFTGûıSü:PÁRQGûı&üfwC.'},
{'Ğ ^@C]AtUfûıUüqûø+SüGúAÃIKAÆT^ ÑOó'},{'÷HíŞVWyWOBXåÊN[G÷SíBñPOÿNRs.'}}},
{{'ş Á '},{'UF+SFUFu'},{{'şCSEs&Nôd:*HTFOFÁGşÚBdİuZpF=MCûıUüfHhXOXNWUFKÃFKMqäÁ[ sBPÓt.'},
{'ûø+Sü*HÊNWtIWOGĞ•AM[ô-wÊ]FtWjEá×VM[qäMPd.'},{'Ğ¢t OXq+ë+SöPOöP ûÀàÉ+Sü:RMCÆDHËWOBX@Q.'},
{'Ğœ[ù ùS^èæßäÖLÕİJUê:RMCÆQ.'}}},{{'÷ZFYÕ&FL'},{'wÊNqwdN'},{
{'Ğ‘~HDIØOÿNÒçEufKİåh75F yÿMA60FÆÙùC24G÷UBX&N X 32@E56.'},{'øMCÆöhKîQSIPLhDHfXHN[FwR@SQGøLÄW&öÍF×FFXGĞ£WjÚEO B+æMWj.'},
{'Ğ£LNIæ]fX DHDFYÕ&FOëOXFÊzFY~BAKDGĞ¢Îhpë~rTsP ûĞ“HüFûĞ—eü.'},
{'Ğ PÜ~*H~MCÓXfÁCYÕA=JBYQGÀÓCLAæßäYÖIBØÏEÁT.'}}},{{'Ğ   Á'},{'T ODÁ JV×'},{
{'Ğ•DIäD OXFCïÎ ÅğFAÃB@^^GÀ~ TPTRp]FÏEjRCQN.'},{'õ@LÉQÇèUCAÖF DYùC=yeGì~ såÊö[FBwÉM[FXDÁfDHíK@Y]DöWTNFTPëN.'},
{'Ğ–JV×CODÁWRÄ^FLÕ*Åè[ùrM[ ûÀVUüGĞ“CSBFÿCéOÿö.'},{'Ğ PR+SöëOXCLÔÒÅ]CSEASö ÏEÅTfLùF]FKHéFNJFä~TFTFXÁGĞ¢AÕ@ö@UF=ÄqàGú OXCK^PK=öFAÉÏByH.'},
{'õ~MSF&DqÁA~ÇP *ET:POCeDF+MCBDJáöqÙ^GõOFDLFKÁåq+VQSAÄÕöPWÁà.'},
{'Ğ¢Áà OXBdGøJ&V öPİ^×HğGõ OCæßIÃÎ ZAOfûıSüFû÷ü.'}}},
{{'ı^qt'},{'^QFDğF]'},{{'ı^rËöÜXV ZADHÇëØÁŞDGõÔAÄWjANFCËFBC×FAêÁCÙ&C^Q.'},
{'À×ÜeêfûĞœÃüFûÀ×üGøMCÆöCê&CZADéFA&rM[PÁFwRèæßSQ.'},{'Ğ§ho ZAs~èæßÄËÖAOXQFBæßËÖKW]qKDHÖØÁ.'},
{'÷HÇrğ:@ÁÄCÔqäêöFeCz~ÇPVt.'}}},{{'÷Á '},{'àÁFoFs~'},{
{'øMC àíB$350fuRCN OGĞ PR+Sö sÊfVFTFùU.'},{'ĞœDLhAÑ„zCïßOUCeêGõÍÚQ^ ùUCRCöÇFÍ+^ÜeCO OèÃjGÀ^Úö éOoBAÑ„Zå.'},
{'Ğ—ê&CSM[ëùBZAXSGş^POöR=UCAyiV&F^*zDOÊöRVó'},{'şÚBùVÍçCFïUŞOöÿGú COXNFKíÄP XÑŠÕGøCQN@UÏëçCS? ıCÇWØFáJ]CêDÍ×FßBäHAu@SEäêD.'}}},
{{'ı'},{'TFZNFJQT'},{{'øBTC=MCÆeqûĞœÅüGÀ^ Ô*Edjq~HDF]öP*JQGĞ‘ZNqKÔíDó'},
{'ÀL+@J@ePMCÊ-AíATDØ.'},{'Ğ£ò=Yf^QWêÔ@ÅFOXrLNGúÍLÔPEàCûĞ Xü.'}}},
{{'Ğ MCAå'},{'HUFUF'},{{'ûĞ“HüFûĞ MüGú@ö OXFåFSAAGşhHUIXåÊN ~ßUCPÓt=ùQ.'},
{'Ğ¥OLDËr&öÒUHhOP@UFßÉçCtëAXRJ]G÷ZBAÄ]ÙØDI~ÇWÜ~jAAYÕ.'},
{'Ğ¨×WMö[@PdfqVáIdö XrÙùFy&CX XîVq=UFàBÜeCÊNq].'},
{'ûıSü:@ÓíKOXéFéFiBAArJGĞ§t CONFtÍçCsQÇ.'}}},{{'÷ùUBADHÙ'},{'Ì&FÅFàÊ'},{
{'ûıSüFûĞœTüG÷oFNÅCAÄDG÷=JBOöPEiCBSFKÑ^*Lö OXRCHó'},{'õehuùLPÒ^ CeCB[ùrAÉêÁRAUÏFAàÄGÀÇIeV B70@WMö[ÜDHFAB&*t.'}}},
{{'ì+Uq'},{'TÑ„FNFùFJö'},{{'ĞùAKËöPÍçÜeêFKCESÑ„uGÀL+rËWÑŠÕMC s~fÊNFwÃIçEÄÌTG÷Øhs~ÒæCæßÄÃAÆ.'},
{'şÑ„FzLTFá&ùFğ]FNFØqÑ„LGĞ PR+SöPOöFw+æMGĞ£òËÜeêFAöAÔ.'},
{'õËèUN[ Th[ùGĞ•EKTN@UFä+ÁÎhBD.'}}},{{'Ğ¥BAê&'},{'yÑŠUFÑFN'},{
{'úÑŠUq×ÜeBKîÊö ~ßAwGĞ§wÉäêÁ[FäêÁ ZAÉäêÁ o:RMCÆê&Fûş oü.'},{'Ğ¥oPWjA=ÊNCGĞ£ÎhA=M×ÎhHPM*zLïö ùUFáJÎCiö[PöGĞ£ViqDO@SöôSVíVió'},
{'ÀDqeT t*z=MÜeFEhViÇWèÑHGõéJqOBÉäêö[GøBÃEMÚELÕR+Sö*z~MRVhSV.'},
{'øBØÁŞDCDHCw~]GĞ›öCÊCê&CSM[ëÑAA^QfÃOP&FÑ„pPFZÁrİå.'},
{'Ğ–JD*N Ed eCZAGĞ§Ã]EÉËMfEÇC=NPÌIe.'}}},{{'Ğ£ÙùBAsu'},{'OMSF×êFö'},{
{'õ d^ÜeCÚÔ ÚOMGúÈSÁ@Ft ÖÁOGĞ‘Õd]DIeBÆW+U EÁ.'},
{'ĞœæßAj^fTÎFC^FJÁFOuGĞ¢AeBKPjASöPdİeÁŞÙùGĞ P ThDOÉØ.'},
{'Ğ¢ö DÇRCÕGúÁ]EÕÔPÍÙöFAÄ~M uÒj ó'}}},{{'Ğ‘+qDHğ'},{'ÅoFeFXo'},{
{'úÍ+*NÜNGÀz+NCOFMCÅofjRÎ ÅğFBùUqOXBÅGĞ“e XDOÊöè[ùj.'},
{'õSğCDHAUö TfSFÓFX=FFFÑHHFuUFsK+&FyLQiGĞ˜*+àNôSVW UtFBDHÇ@UjAAUj.'}}},
{{'Ğ›ö  '},{'ÅFöVFN'},{{'ıVLCODÁ XPDqKÿAANFÌAESVCs.'},{'÷ÍÙğèæßÑŠQ[qUM[GĞ£@NWØAL:RFD= YF×uFNMiq&ñMN r&ö.'},
{'ÀÓCLAäYN öhÁ]FÅ ZAJ HGıÅW@VLt X 36 VÔPæM[PWØAQ.'}}},
{{'Ğ“eqÑ'},{'ÄiFî=FÇğ'},{{'Ğ§y DÈÑHFïÎ QÃQFÃ]DIAK~BDGÀX^ŞPdÍöNFDHíA~yU:RC22%W&ö.'},
{'ĞœÑèæNWÃFLUÃAAKDHÖKAÁGĞ›öAsK=öFÏEÙZp.'},{'ĞœÑq=J&rÙùALÔRCÏêFBRÊNCÄf~^ QM y]EuñFÅ^èJEAğGĞ§ÃÎhKVÁWNSG÷=JBO=ó'}}},
{{'÷  '},{'HğFKZV&Fî'},{{'Ğ£ ThDOÎWØh~fûıSüFû÷qsuüFûş~ DOÎüG÷H spM X*ÃUFXWqXÒÚFİXihOPrJp.'},
{'÷HİeFÌA=ÇIØQFj^rXVÖFzÈo ZAñÔIUGÀÓCz=&RCOêö.'},
{'Ğ—BDEÚÔ@ÈKU]FBCÃIL= îFwAÁGıEîA[ùBzfJyFäUCZAKÏ.'},
{'õÒöCæßäÖOè[ù ZA~GıÓHßÄTörCKVoWHTFKCYÚEKó'}}},{{'ıUAeê'},{'öNFKÏFùUQ'},{
{'Ğ“e ÁëYöW sQFPÅA+zÇhA tÙGõ ûĞ‘öNüRMCÆDHËfMFçEj öhAwçEKN.'},
{'Ğ˜ îÎèæßÇIööWGĞ§tÍçCYFtWiCG÷@UjAæßÈBO&ù:@^hÚBSFAdÍÔ pQ.'},
{'ÀæLVÈeèæN TF OGĞ“erMPÁFwÄ@J:W=JBÙTFK^rÁÎhOê&FK^ŞÙù.'}}},
{{'Ğ uÜeê'},{'ÚQF+ÎFyàÄ'},{{'Ğ£ OuVWØAUFáQéqKéGĞ¦URCÏBfÊNFwzeÍÚGûÀ×üFû÷p^ürTÔPCê&*EO=.'},
{'õÍÚQ^ OuCt@eFBoqKKÎCSBäêöÍçó'},{'À~KÎhùqzÁ DØPÍ+^ OuCVÇ GĞ pPU*AÄiCÃGıSEæßLÕ.'},
{'øJ&rÙùABU+SÎhuñ@SN yàÄ FÑr~BzåÊNGĞ§LÕôNC~BzÁRVRJ&.'}}},
{{'ş]AAOU'},{'éVC]ğFğ'},{{'Ğ‘éVİ]Tèæß==ÖØÁ:@UF+SöF[ùFy+FàËGûĞœUöüFûĞ‘éVC]ğü.'},
{'Ğ˜BON[WjBKCTÚEGĞ¨ÃIRÎFy@LÈÌçE.'},{'Ğ“HWêö ~o OqOÇP ûøVh&üGú&ÜHtèæßäÖOÎC&.'}}},
}local function ex(...)return(e.F[8082]or e.cold(8082,function()return e,aM,c,cQ,z,dZ,a,C,D end))(...)end
function aM.newGame()a.draft='';a.candidate=nil;a.originPick=1;aM.hid=nil;a.screen='pick'end
local function eO(...)return(e.F[8083]or e.cold(8083,function()return aM,L,c,ab,a,C end))(...)end
local function bn(h)return function()a.UI.live(h)end end
local bY={{'page',{'Ğ›DÈDO&ù'}},{'day',{'ÀHÖU'},bn(1)},{'week',{'ÀHÖ+Sö'},bn(7)},{'month',{'ÀHÖ[ù'},bn(30)},{'rest',{'ıUIXBÕWU'},function()if a.Week.pendingAny()then return bn(1)()end;local au;e.tx(function()a.Week.restDay()end);a.err=c('Û~]:PPJp.')end},
{'eat',{'À'},function()local f=a.person
if q.S(a.hero)and f.cash>=a.Civic.at(2)then if f.satiety>=92 then a.err=c('õ .')elseif a.Week.spend(45)then e.tx(function()f.cash=f.cash-a.Civic.at(2);f.satiety=D(100,f.satiety+42)end);a.err=c('Ày+JG÷áI')..f.satiety..'.'end
elseif(f.rations or 0)>0 then a.UI.eatRation()else a.err=c('øNRADYVFAT.')end
end},{'back',{'ø'},function()a.back()end},{'save',{'÷OÖÅ'},function()if ab.saveSlot(0,true)then a.err=c('÷.')end end},
{'map',{'ş'},function()a.open('map',1)end},{'place',{'Ğœ'},function()a.open('place',1)end},{'hero',{'Ğ“'},function()a.open('hero',1)end},{'deals',{'ı'},function()a.open('deals',1)end},{'body',{'Ğ—eCAp'},function()a.screen='body'end},
{'plan',{'À×Üeê'},function()local x=q.S(a.hero);if x then a.Town.show(x)else a.err=c('ÛRCÜeó')end end},{'none',{'ø'},function()end},}a.keys={up=1,down=1,page=true}aM.ACT=bY
function aM.press(g)
local n=bY[a.keys[g]or 1]if not n or n[1]=='page'or not a.playing()then return false end
if a.keys.page and(a.pageMax or 1)>1 then return false end
n[3]()return true
end
local function eE(...)return(e.F[8084]or e.cold(8084,function()return bY,aM,c,ab,z,a end))(...)end
e.reg('guide',{screens={help=ex,pick=eO,keys=eE}})
end
local a=e.V
local C,aw,t,I,G=e.math.fl,e.math.abs,e.math.max,e.math.round,e.math.clamp
local c=a.L
function a.stop()local l=a.task
a.task=nil
if l and l.building then
a.report={peak=l.peak,slow=l.slow,auto=l.auto,taps=l.taps,code=a.seed}
end
if l and l.ticking and ctx and ctx.set_tick then pcall(ctx.set_tick,ctx,0)end
end
function a.repaint(bH)if not ctx or not ctx.invalidate then return end
a.paints=(a.paints or 0)+(bH and 3 or 1)if a.paints>=12 or(bH and(a.screen=='map'or a.screen=='start'))then
a.paints=0
if pcall(ctx.invalidate,ctx,'full')then return end
end
ctx:invalidate()end
function a.autosave(bH)if not a.dirty or not a.Store or a.inGame==false then return end
a.saveTaps=(a.saveTaps or 0)+1
if bH or a.elapsed~=a.savedDay or a.saveTaps>=6 then
a.savedDay,a.saveTaps=a.elapsed,0
a.tidy(true)local ae,en=pcall(a.Store.saveSlot,0,false)if not ae or not en then a.clean();pcall(a.Store.saveSlot,0,false)end
end
end
function a.schedule(l)if l.pending or l.ticking then return end
if ctx and ctx.after and not l.tryTick then
l.pending=true
local ae,cw,i=pcall(function()
return ctx:after(l.hush and 1 or 25,function()if a.task==l and l.pending then l.pending=false;l.auto=l.auto+1;a.step()end
end)end)if ae and cw~=false and not i then return end
l.pending=false
end
if ctx and ctx.set_tick then
local ae,cw,i=pcall(ctx.set_tick,ctx,50)l.ticking=ae and cw~=false and not i
end
end
function a.tidy(k)local Y=a.mem()if not Y or Y<(a.gcBase or 0)*(k and 1.04 or 1.15)then return end
if pcall(function()ctx.gc:collect()end)then a.gcBase=a.mem()or Y else a.gcBase=1e9 end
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
a.err=c('õÁ sp]GĞ•ABÉsådF=MCàr ÑO^.')a.leaving=true
end
local function cY()if not a.leaving or a.task then return end
a.leaving=nil
local function aY(H)return H and(pcall(function()H:quit()end)or pcall(function()H.quit()end))end
local M=aY(ctx)or aY(ctx and ctx.system)end
function a.step(dd)local l=a.task
if not l then return end
l.started=a.now();l.left=dd and 220 or 110
local ae,dj=coroutine.resume(l.co)local k=a.now()l.slow=t(l.slow,k-l.started)local de=a.mem()if de then l.peak=t(de,l.peak or 0);a.tidy()end
if not ae or coroutine.status(l.co)=='dead'then
a.stop();e.coldShut()
if not ae then
a.failure=tostring(dj);a.resetHits()elseif not l.loading then
a.autosave(l.from~=a.screen)end
a.repaint(l.from~=a.screen)cY()return dj
end
a.schedule(l)if dd and not l.hush or(not l.pending and not l.ticking)or(k-l.paint>=(l.hush and 1500 or 350))then
l.paint=k
a.repaint()end
return true
end
function a.run(ao,dc)if not ctx or(not ctx.set_tick and not ctx.after and not ctx.clock)then
local c4=a.screen
local v=ao()if not dc then a.autosave(c4~=a.screen)end
a.repaint(c4~=a.screen)cY()return v
end
a.quiet=nil
a.task={from=a.screen,paint=a.now(),co=coroutine.create(ao),phase=1,loading=dc,auto=0,taps=0,slow=0}return a.step()end
function a.busy(bh)a.g=bh;bh:clear(0)a.oy,a.frameOn,a.err=0,nil,nil
local l=a.task
if a.failure then
a.header(c('úíÄKU'))
a.wrap(tostring(a.failure),110)a.text(16,620,c('şÓMÌIÑOÆP~BèUö'),448,20,true)return
end
local dW={'ĞŸĞ¾Ğ´Ğ³Ğ¾Ñ‚Ğ¾Ğ²ĞºĞ°','Ğ›Ğ°Ğ½Ğ´ÑˆĞ°Ñ„Ñ‚','Ğ“Ñ€Ğ°Ğ½Ğ¸Ñ†Ñ‹','ĞŸĞ¾ÑĞµĞ»ĞµĞ½Ğ¸Ñ','Ğ”Ğ¾Ñ€Ğ¾Ğ³Ğ¸','ĞŸÑ€Ğ¾Ğ¸Ğ·Ğ²Ğ¾Ğ´ÑÑ‚Ğ²Ğ¾','Ğ‘ÑĞ´Ğ¶ĞµÑ‚Ñ‹','ĞĞ°ÑĞµĞ»ĞµĞ½Ğ¸Ğµ','ĞœĞ°Ñ€ÑˆÑ€ÑƒÑ‚Ñ‹','ĞšĞ°Ñ€Ñ‚Ğ°'}
local dV={}if not l.building and not l.hush and a.person then
local f=a.person
a.bold(16,150,a.cancel and c('úD=ÙÊöâ€¦')or c('Ğ˜Á '),448,30,true)
a.text(16,205,a.stamp(0)..(a.busySub and('  Â·  '..a.busySub)or''),448,21,true)a.line(40,246,440,246)a.text(40,262,c('ı'),150,21);a.bold(198,262,a.dollars(f.cash or 0),240,22)a.bar(304,c('Ğ—'),f.health or 0,100)a.bar(346,c('Ğ‘'),f.energy or 0,100)
a.bar(388,c('÷'),f.satiety or 0,100)a.bar(430,c('À'),100-(f.stress or 0),100)a.btn(40,560,400,76,c('úD×VM'))a.text(16,650,c('ZAöÍéVİ]T'),448,17,true)return
end
a.header('Life17  '..e.ver)
if l.hush then a.text(10,340,c('Ğ öâ€¦'),460,30,true);return end
a.text(10,200,l.building and c('÷ê&CO')or c('Ğ Á '),460,30,true)a.text(12,285,(a.ru and dW or dV)[l.phase]or'...',456,23,true)
for g=1,10 do
local u=35+41*(g-1)if g<=(l.phase or 1)then a.ink(u,350,36,18)else a.box(u,350,36,18)end
end
a.box(8,706,464,75)a.text(12,729,c('ú'),456,23,true)end
function a.home()a.stop();a.failure=nil;a.layerKey=nil;a.resetHits();e.coldHold(0)
a.inGame,a.cancel,a.dlg,a.nav,a.err=false,nil,nil,{},nil
if a.Store then a.Store.index=nil;a.Store.loadIndex()end
a.screen='start'if ctx and ctx.invalidate then ctx:invalidate()end
end
local dP={start=1,import11=1,new=1,code=1,creator=1,pick=1,letter=1,origin=1,bio_end=1,obit=1,heir=1,
map=1,world=1,place=1,hero=1,deals=1,journal=1}local bD={shift_event=1,week_report=1,friend_req=1,job_leave=1,biz_event=1,confirm=1,bio_end=1,obit=1,prison=1,escape=1,mug=1,burgle=1,way=1,front=1,story=1,world_event=1,scene=1,heir=1}local br={map=1,world=1,place=1,hero=1,deals=1,journal=1,start=1}
local dY={press=1,jobs=1,transit=1,care=1,business=1,underworld=1,roster=1,spots=1,town_sum=1,wards=1,housing=1,life=1,mayor_office=1}function a.playing()if a.inGame==nil then return a.person~=nil and a.World~=nil and#(a.World.Cities()or{})>0 end
return a.inGame and a.person~=nil
end
e.screens.confirm=function()local w=a.dlg
if not w then a.screen=a.playing()and'place'or'start';return end
a.header(w.title)local s=a.wrap(w.text,120,444,28)s=t(s+30,320)a.btn(8,s,464,76,w.yes or c('ı'),function()a.dialogAnswer(true)end)a.btn(8,s+92,464,76,c('ú'),function()a.dialogAnswer(false)end)
a.text(16,s+186,c('Ğ‘éVC]ğfâ–¼@Fâ–² XU'),448,17,true)end
local dE={obit=1,prison=1,plea=1,escape=1,bio_end=1,menu=1,slots=1,roster=1,bio=1,start=1,new=1,code=1,creator=1,pick=1,face=1,keys=1,letter=1,origin=1,import11=1,
diagnostics=1,confirm=1,week_report=1,friend_req=1,biz_event=1,story=1,world_event=1,scene=1,heir=1,help=1}local function c3(b)if a.inGame and a.person and a.person.alive and a.Way and a.Way.film then local F=a.Way.force(b);if F then return F end end
if dE[b]or not a.inGame or not a.person then return nil end
if not a.person.alive then return e.screens.bio_end and'bio_end'end
if a.EduLaw and(a.EduLaw.prisonDays or 0)>0 then return'prison'end
if a.Army and a.Army.locked()then return b~='hands'and'front'or nil end
if a.Runs and a.Runs.locked()then return not(b=='hands'and a.Runs.cur.broken)and'run'or nil end
if a.Way then return a.Way.force(b)end
end
local function eM()a.resetHits()a.g:clear(0)a.oy,a.toastShown,a.backFn=0,false,nil
a.pageMax,a.tabCount,a.tabActions=1,0,nil
a.screen=c3(a.screen)or a.screen
local b=a.screen
a.frameOn=(not dP[b]and a.playing())or nil
a.frameModal=bD[b]~=nil or b=='run'and a.Runs.locked()a.frameTabs=dY[b]~=nil
local ao=e.screens[b]if ao then
ao()elseif e.mods.ui_shell and e.mods.ui_shell.drawFallback then
e.mods.ui_shell.drawFallback()else
a.header('Life17  '..e.ver)a.info(2,c('Ğ­ORCsÅUf')..tostring(b))
a.bottom(a.go('start'))end
if a.screen~=b then return false end
a.oy=0
if a.frameOn and not a.frameModal and e.mods.ui_shell then e.mods.ui_shell.dock()end
if a.err and not a.toastShown then
local s=br[b]and b~='start'and 79 or 4
a.cut(6,s,468,46);a.toast(s,46)end
a.frameOn=nil
return true
end
local function bt()for M=1,4 do if eM()then return end end
end
a.redraw=bt
function a.back()local i=a.nav[#a.nav]if i then a.screen=i[1]elseif a.playing()then a.screen=a.World and a.World.S(a.hero)and'place'or'map'
else a.screen='start'end
end
local function fS(a1,bf,bs)local b=a.screen
local dr=a.navFilter
a.navFilter=nil
if b==a1 or b=='confirm'then return end
for g=#a.nav,1,-1 do
local i=a.nav[g]if i[1]==b then
for l=#a.nav,g,-1 do a.nav[l]=nil end
if not dr and a.filter==bf then a.filter,a.page=i[2],i[3]end
if br[b]then a.nav={}end
return
end
end
if br[b]then a.nav={}elseif not bD[a1]then a.nav[#a.nav+1]={a1,bf,bs}end
if not dr and a.filter==bf then a.filter=1 end
if a.page==bs then a.page=1 end
end
local function aA(ao)local a1,bf,bs=a.screen,a.filter,a.page
if a1=='confirm'and a.dlg then a1,bf,bs=a.dlg.from,a.dlg.filter,a.dlg.page end
a.navFilter=nil
local v=ao()fS(a1,bf,bs)return v
end
a.act=aA
local function c5(g)local a2=(g=='up'or g=='left')and-1 or(g=='down'or g=='right')and 1 or 0
a.err=nil
if g=='back'then
if a.screen=='confirm'then a.dialogAnswer(false);return true end
if bD[a.screen]then return true end
if a.screen=='world'then a.screen='map';a.layerKey=nil;return true end
if br[a.screen]then return false end
a.back()return true
end
if a2==0 then
if g=='ok'and a.screen=='confirm'then a.dialogAnswer(true);return true end
return false
end
if a.sideOff then return false end
if a.screen=='confirm'then a.dialogAnswer(a2==1);return true end
if not bD[a.screen]and not(a.Runs and a.Runs.locked())and a.Guide and a.Guide.press(a2==1 and'down'or'up')then return true end
if(a.pageMax or 1)>1 then
a.page=G((a.page or 1)+a2,1,a.pageMax)return true
end
if(a.tabCount or 0)>1 then
local h=(a.filter-1+a2)%a.tabCount+1
if a.tabActions and a.tabActions[h]then a.tabActions[h]()else a.filter=h;a.page=1 end
return true
end
if(a.screen=='map'or a.screen=='world')and a.World then
local bJ=a.World.Cities()local bK=a.World.S(a.sel)or(a2==1 and 0 or#bJ+1)for M=1,#bJ do
bK=(bK-1+a2)%#bJ+1
local p=bJ[bK]and a.World.cityHex and a.World.cityHex(bK)if p then a.sel,a.center,a.layerKey=p,p,nil;return true end
end
return true
end
return false
end
local cf,cg
local function cj(i)local u,s=i.x or 0,i.y or 0
if i.phase=='down'then cf,cg=u,s;return true end
if i.phase~='up'then return true end
a.err=nil
local aT,r=u-(cf or i.down_x or u),s-(cg or i.down_y or s)cf,cg=nil,nil
if aw(aT)+aw(r)>30 and a.screen=='map'and a.World then
local n,B=a.World.xy(a.center)if aw(aT)>=aw(r)and aw(aT)<40 then aT=aT<0 and-80 or 80 end
a.center=1+G(G(n,2,a.cols-3)-I(aT/80),2,a.cols-3)+a.cols*G(G(B,3,a.rows-4)-I(r/69),3,a.rows-4)a.layerKey=nil
return true
end
if aw(aT)+aw(r)>90 and(a.pageMax or 1)>1 then
local w=(aw(aT)>aw(r)and aT or r)<0 and 1 or-1
a.page=G((a.page or 1)+w,1,a.pageMax)return true
end
for p=1,a.hitCount do
local S=a.hits[p]if u>=S[1]and s>=S[2]and u<S[1]+S[3]and s<S[2]+S[4]then
S[5](u,s)return true
end
end
if(a.screen=='map'or a.screen=='world')and a.tileCount>0 then
for g=1,a.tileCount do
local cu=a.tiles[g]local cE,fY,fT=cu&0x1FF,(cu>>9)&0x3FF,(cu>>19)&0xFFF
local b7,cT=aw(u-cE),aw(s-fY)if(a.screen=='world'and b7<=230/a.cols and cT<=226/a.rows)or(a.screen=='map'and b7<=40 and cT<=46-b7*23/40)then
a.sel=fT
if a.screen=='world'or cE<36 or cE>444 then a.center=a.sel;a.screen='map'end
a.layerKey=nil
break
end
end
end
return true
end
local dk,c9,cl={},nil,-1000
local function ff(i)local bU=i.phase or i.state
if bU==nil or bU=='down'or bU=='press'then dk[i.key or'']=true
elseif bU~='up'or dk[i.key or'']then return false end
local k=a.now()if k>0 and i.key==c9 and k-cl<250 and k>=cl then return false end
c9,cl=i.key,k
return true
end
function on_load(x)ctx=x or ctx;a.canFilm=ctx and ctx.after~=nil;a.home()end
function on_tick(x)ctx=x or ctx;local l=a.task;if l and l.ticking then l.auto=l.auto+1;a.step()end end
function on_resume(x)ctx=x or ctx;if a.task then a.step()end end
function on_draw(x,bh)ctx=x or ctx
if a.task or a.failure then a.busy(bh);return end
a.g=bh
local ae,i=pcall(bt)if not ae and a.full(i)then a.clean();ae,i=pcall(bt)end
a.oy,a.frameOn=0,nil
e.coldShut()a.mem()if not ae then
a.resetHits();bh:clear(0)a.text(14,12,c('úíÑO=f')..tostring(a.screen),450,22)a.wrap(tostring(i),80,440,24)a.btn(8,500,464,70,c('ø '),function()a.nav={};a.screen=a.playing()and'map'or'start'end)
end
end
local dN=setmetatable({},{__index=function()return function()end end})local dJ={houses=1,front=1,town=1,home_up=1,plant=1,run=1,fight=1,hands=1,burgle=1,mug=1,gig=1,escape=1,way=1}local function f0()local l=a.task
if not l then return end
local F=c3(a.screen);if F then a.screen=F end
local bj=e.seenScreens or{};e.seenScreens=bj
if not dJ[a.screen]and(not e.shelf or bj[a.screen])then return end
bj[a.screen]=true
local b,ap=a.screen,a.g
l.hush,a.dry,a.g=true,true,dN
local ae,i=pcall(bt)if not ae and a.full(i)then a.clean();a.screen=b;pcall(bt)end
a.g,a.dry,l.hush=ap,nil,nil
a.oy,a.frameOn=0,nil
a.screen=b
end
local dw={map=1,world=1,town=1,home_up=1,plant=1,burgle=1,hands=1,fight=1,front=1,run=1,way=1,escape=1}
local function fK()local b=a.screen
if not dw[b]or a.bigNow==b then return end
a.bigNow=b
if b~='town'and e.mods.townart then e.mods.townart.reset()end
if b~='home_up'and a.House then a.House.forget()end
if b~='plant'and a.Plant then a.Plant.forget()end
if a.Pen then a.Pen.forget()end
e.coldDrop(40)a.gcBase=0
end
local function bu(v)if a.swapTo then local fU=a.swapTo;a.swapTo=nil;a.task=nil;_G.L17swap(fU);return v end
if v and a.World and a.playing()then
fK()local l=a.task;if l then l.hush=true end
a.rest()a.World.prepare()if l then l.hush=nil end
if a.inGame then f0()end
end
return v
end
a.ready=bu
function on_input(x,i)ctx=x or ctx
local ar=i.type=='key'if ar and not ff(i)then return true end
if a.failure then
if ar or i.phase=='up'then a.home()end
return true
end
if a.task then
if ar or(i.type=='pointer'and i.phase=='up')then
local l=a.task
local s=i.y or 0
if l.hush then a.step(true);return true end
if ar or(l.building and s>=706)or(not l.building and s>=545 and s<700)then
if l.building then a.home()else a.cancel=true;a.step(true)end
else
l.taps=l.taps+1;a.step(true)end
end
return true
end
if ar then
local fH=br[a.screen]and a.screen~='world'if i.key=='back'and fH then a.err=nil;return false end
return a.run(function()return bu(aA(function()return c5(i.key)end))end,false)end
if i.type~='pointer'then return false end
if i.phase~='up'then return cj(i)end
return a.run(function()return bu(aA(function()return cj(i)end))end,false)end
function on_leave()if not a.task and not a.failure and a.Store and a.playing()and a.inGame and a.dirty then
a.Store.saveSlot(0,true)end
end
if _G.__TEST then _G.App=e;e.handlePointer=cj;e.handleKey=c5 end

end