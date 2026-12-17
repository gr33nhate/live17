return function()
local d=L17
do
local a=d.V
local z,C,s,I,D=d.math.fl,d.math.min,d.math.max,d.math.round,d.math.clamp
local c=a.L
local q,L,v,U,Z,aj=a.World,a.EduLaw,a.Scene,a.Politics,a.Know,a.Civic
local o=v.dice
local function A(r)return c(r[1],r[2])end
local function k()return a.elapsed or 0 end
local function aP(X)return q.title(q.Cities()[X])end
local e={s={r={},n=1}};a.Mogul=e
e.BANK,e.PAPER,e.CHARTER=80000,25000,12000
local function aA(i)local b=i>=1e6 and 50000 or i>=1e5 and 5000 or i>=1e4 and 500 or i>=1000 and 50 or 5;return s(5,I(i/b)*b)end
e.sum=aA
local function aW(i)local f=a.person;if f.cash<i then a.err=c(false,'You need ')..a.dollars(i)..'.';return true end end
local function ay(i)a.person.cash=s(0,a.person.cash-i)end
local function aX(p)return a.person.stats[p]or 5 end
local function aQ(p,aL)return o(100)<=D(aL+aX(p)*6,6,93)end
local function bJ(X)return aj.econState(q.Cities()[X]).id end
local function aV(T,b)a.log(T,b)end
local function cC(i)return i>1000 and I(1000+(i-1000)*0.67)or i end
function e.worth()local b,i=e.s,0;if b.b then i=i+e.bankValue(b.b)end;if b.p then i=i+e.paperValue(b.p)end;for N,w in ipairs(b.r)do i=i+e.railValue(w)end;return i end
local by={{{false,'with care'},0.5,0.135,0.4,2},{{false,'like everybody'},0.74,0.138,1,6},{{false,'greedily'},0.88,0.152,1.25,7}}e.LEND=by
function e.loans(H)return s(0,I((H.cap+H.dep)*by[H.lv][2])-(H.own or 0))end
function e.vault(H)return s(0,H.cap+H.dep-e.loans(H)-(H.own or 0))end
function e.bankValue(H)return s(0,I(H.cap*(0.75+H.tr/250)-(H.own or 0)))end
function e.openBank(...)return(d.F[8007]or d.cold(8007,function()return d,c,e,U,a,q,D,z,aV,ay,aW,aP end))(...)end
function e.depTarget(H)return C(H.cap*(0.6+0.085*H.tr),U.flow(H.c).pay*2)end
function e.ruin(...)return(d.F[8008]or d.cold(8008,function()return c,L,e,U,a,aV,s,C,ay,I,aA,aP end))(...)end
local function ed(...)return(d.F[8009]or d.cold(8009,function()return c,by,e,v,a,D,o,bJ,aV,s,I,cC end))(...)end
function e.run(H)local i=aA(H.dep*(30+o(30))/100);return v.push('mg_run',{c=H.c,sum=i,m=a.dollars(i)})end
local function ft(...)return(d.F[8010]or d.cold(8010,function()return c,e,a,D,s,ay end))(...)end
function e.move(i)local H,f=e.s.b,a.person;if not H then return false end
if i>0 then if aW(i)then return false end elseif H.cap+i<s(20000,H.dep*0.08)or e.vault(H)<-i then a.err=c(false,'The law wants 8% of the deposits in your own money, and it must lie in the vault, not in loans.');return false end
return d.tx(function()f.cash=f.cash-i;H.cap=H.cap+i;return true end)end
function e.borrow(...)return(d.F[8011]or d.cold(8011,function()return d,c,e,a,C,aW end))(...)end
local function bk(X)return U.flow(X).pay/1000 end
function e.railFull(n,H,fj)return 28*math.sqrt(bk(n)+bk(H))*(0.75+C(fj,14)/16)end
local function fz(n,H,cq)
local i=0
for g=2,#cq do local p=cq[g];i=i+(({1,1.45,2.3})[q.T(p)or 1]or 1)+(q.stream(p,cq[g-1])and 0.8 or 0)end
return aA((i*21000+60000)*(0.55+math.sqrt(bk(n)+bk(H))/150))end
function e.find(aF)for g,w in ipairs(e.s.r)do if w.id==aF then return w,g end end end
function e.routes(...)return(d.F[8012]or d.cold(8012,function()return e,a,q,k,fz,I end))(...)end
local b_={[-1]={{false,'cheap'},0.82,1.14},[0]={{false,'usual'},1,1},[1]={{false,'dear'},1.22,0.79}}
e.FARE=b_
function e.take(w)local E=b_[w.fare or 0]local g=({boom=1.18,stable=1,stagnant=0.9,decline=0.66})local bL=w.full*((g[bJ(w.a)]or 1)+(g[bJ(w.b)]or 1))/2
return bL*E[2]*C(1.05,E[3])*(0.7+0.03*w.q),bL*0.34+w.cost*0.034/52
end
function e.railValue(w)return I(w.p<100 and(w.paid or 0)*0.45 or w.cost*(0.45+0.04*w.q))end
function e.railFix(w)return aA(w.cost*0.009*(10-w.q))end
function e.lay(...)return(d.F[8013]or d.cold(8013,function()return d,c,e,a,q,aV,ay,I,aW,aA end))(...)end
function e.line(w)return aP(w.a)..' – '..aP(w.b)end
local function fA(...)return(d.F[8014]or d.cold(8014,function()return aj,c,e,U,v,q,o,aV,s,C,k,ay,I,cC end))(...)end
local cQ={{{false,'honest'},1},{{false,'loud'},1},{{false,'as told'},1}}e.TONE=cQ
function e.readers(X)local i,el=0,q.Cities()[X].country;for p,G in ipairs(q.Cities())do if not G.ghost and G.d then i=i+(G.d.work or 0)^0.7*(p==X and 2.2 or G.country==el and 1 or 0.25)end end;return 58*math.sqrt(i)end
function e.paperTarget(j)local i=j.reach or 3000;return i*(j.tone==1 and 0.25+j.cr/110 or j.tone==2 and 0.45+j.cr/130 or 0.4+j.cr/220)*(1+C(0.3,(j.star or 0)/100))end
function e.paperValue(j)return I(6000+j.circ*2.6*(0.5+j.cr/100))end
local function fs(...)return(d.F[8015]or d.cold(8015,function()return e,U,v,D,o,bJ,z,s,k,ay,I,cC end))(...)end
function e.suit(j,cF)local i=a.Foe.somebody(nil,o(2)==1);local Y=aA(1500+j.circ*0.35);return v.push('mg_suit',{n=cF or i,c=j.c,sum=Y,m=a.dollars(Y)})end
function e.openPaper(...)return(d.F[8016]or d.cold(8016,function()return d,c,e,a,q,aV,ay,I,aW,aP end))(...)end
local function cg()if not a.Rival then return end;for N,E in ipairs(a.Biz.firms)do local w=a.Rival.of(E);if w and w.m~='gone'then return E,w end end end
e.DO={{{false,'An investigation'},function()return D(28+aX(4)*6,10,92)end,function(j)j.cr=C(97,j.cr+9);j.circ=I(j.circ*1.08);U.addFame(j.c,6);return c(false,'You found a bridge built twice, both times on paper. The issue was read aloud. Credit +9.')end,function(j)
e.suit(j);return c(false,'The bridge turned out to be there. The contractor came with a ruler and a lawyer.')end},{{false,'A sensation out of nothing'},function()return D(45+aX(5)*5,10,94)end,function(j)
j.circ=I(j.circ*1.16);j.cr=s(3,j.cr-8);return c(false,'"Fish foretells weather." Sold out by nine. The fish is asked for an interview. Credit -8.')end,function(j)
j.cr=s(3,j.cr-13);return c(false,'The fish was wrong and the whole town went out without umbrellas. Credit -13.')end},{{false,'The owner\'s portrait on page one'},function(j)return D(20+I(j.cr*0.6)+aX(5)*2,10,94)end,function(j)
for x,G in ipairs(q.Cities())do if not G.ghost and(x==j.c or G.country==q.Cities()[j.c].country)then U.addFame(x,x==j.c and 12 or 6)end end;j.cr=s(3,j.cr-4);return c(false,'You are recognised in the street. It is a good portrait: the artist did not draw it from you. Your fame grew all over the country.')end,function(j)
j.cr=s(3,j.cr-7);U.addFame(j.c,-4);return c(false,'By evening every portrait had a moustache drawn on, even those that already had one.')end},{{false,'Sink the rival'},function(j)return D(25+I(j.cr*0.4)+aX(4)*3,8,92)end,function(j)
local E,w=cg();w.s=s(5,w.s-18);w.sh=C(95,w.sh+9);j.cr=s(3,j.cr-5);return c(false,'The article was called "Who scrubs the floor at ')..w.n..c(false,'\'s". Nobody. The buyers crossed the street.')end,function(j)
local N,w=cg();j.cr=s(3,j.cr-9);e.suit(j,w.n);return c(false,'The floor was clean. You were invited to check it, and then sued.')end,function()return cg()~=nil end,{false,'no business rivals'}},
{{false,'Calm the bank\'s depositors'},function(j)return D(15+I(j.cr*0.8),8,95)end,function(j)local H=e.s.b;H.tr=C(95,H.tr+12);j.cr=s(3,j.cr-3);return c(false,'"Vault inspected: full, dry, free of mice." People brought their money back. Trust in the bank +12.')end,function(j)
local H=e.s.b;H.tr=s(2,H.tr-8);return c(false,'The town wondered why the paper should write about mice at all. Trust in the bank -8.')end,function()return e.s.b~=nil end,{false,'no bank of your own'}},
}function e.act(p)local j,F=e.s.p,e.DO[p]if not j or not F or k()-(j.d or-99)<14 then return false end
if F[5]and not F[5]()then a.err=c(false,'Not possible: ')..A(F[6])..'.';return false end
if not a.Week.spend(120)then return false end
return d.tx(function()j.d=k();local bU=o(100)<=F[2](j);e.say=(bU and F[3]or F[4])(j);aV(c(false,'The newspaper'),A(F[1])..'. '..e.say);return true end)
end
local function R(aq,G,t,bw,bv)local aw={}for p,j in ipairs(bw)do aw[p]={j[1],function(f,n)local b=j[2](f,n);if b==false then return false end;return type(b)=='table'and v.say(b,n)or b end}end
v.add({[aq]={quiet=true,must=bv,t=G,x=t,o=aw}})
end
local function ec()return e.s.b end
local function di()return e.s.p end
local function b1()return c(false,'It is no longer your business. You listened and went to lunch.')end
local function cD(i)local H=e.s.b;H.tr=D(H.tr+i,2,95);return c(false,' Trust in the bank ')..(i>0 and'+'or'')..i..'.'end
local function cZ(i)local j=e.s.p;j.cr=D(j.cr+i,3,97);return c(false,' Credit of the paper ')..(i>0 and'+'or'')..i..'.'end
v.later('mg_run:? mg_clerk:? mg_min:? mg_widow:?',206,function()return b1,c,L,e,U,a,ec,o,s,R,ft,I,aA,cD,aQ end)
local function bu(n)return e.find(n.id)end
v.later('mg_open:? mg_hill:? mg_gran:? mg_strike:? mg_snow:? mg_crash:? mg_suit:? mg_dirt:?',207,function()return b1,Z,c,L,e,U,a,D,cZ,o,bu,s,C,k,R,di,ay,I,aW,aX,aA,aQ end)v.later('mg_cens:? mg_star:?',208,function()return b1,Z,c,a,cZ,s,C,R,di,ay,I,aW,aA,aQ end)
local function fE()local b,y=e.s,{}if b.b then for N,g in ipairs({'mg_clerk','mg_min','mg_widow'})do y[#y+1]={g,b.b.c}end end
if b.p then for N,g in ipairs({'mg_dirt','mg_cens','mg_star'})do y[#y+1]={g,b.p.c}end end
for N,w in ipairs(b.r)do
if w.p<100 then for N,g in ipairs({'mg_hill','mg_gran'})do y[#y+1]={g,w.a,w.id}end
else y[#y+1]={'mg_strike',w.a,w.id};if a.season==4 or a.season==1 and a.current and a.current()<=2 then y[#y+1]={'mg_snow',w.a,w.id}end end
end
for p=#y,1,-1 do if y[p][1]==b.last then table.remove(y,p)end end
return y[1]and y[o(#y)]end
local function ab(f,as)if not f.alive then return end
local b=e.s
if b.b then ed(b.b,as)end
for N,w in ipairs(b.r)do fA(w,f,as)end
if b.p then fs(b.p,f,as)end
if k()-(b.day or-99)>=70 and not v.q[1]and o(5)==1 then
local g=fE()if g then
local i,E=a.Foe.somebody(nil,o(2)==1);local Y=b.b and aA(b.b.cap*0.12)or 0
if v.push(g[1],{n=i,f=E and true or false,c=g[2],id=g[3],sum=Y,m=a.dollars(Y)})then b.day,b.last=k(),g[1]end
end
end
end
function e.heir()local b=e.s;if b.b then b.b.tr=s(15,b.b.tr-15);b.b.own=0 end;if b.p then b.p.cr=s(10,b.p.cr-10)end end
function e.sell(...)return(d.F[8017]or d.cold(8017,function()return d,c,e,a,aV end))(...)end
local function bb(G,t,an,cH)return function()a.confirm(G,t,an,cH)end end
local function b8(u,aM,i,fR,cA)a.text(16,u,aM,200,18);a.box(216,u+4,180,14);a.ink(218,u+6,z(176*D(i/fR,0,1)),10);a.text(404,u,cA or tostring(I(i)),66,18)end
local function eM(...)return(d.F[8018]or d.cold(8018,function()return c,e,a,z,k,aP end))(...)end
local function er(...)return(d.F[8019]or d.cold(8019,function()return d,c,by,e,A,a,bb,b8,aP end))(...)end
local function eT(...)return(d.F[8020]or d.cold(8020,function()return c,e,a,q,bb,s,aA,aP end))(...)end
local function eK(...)return(d.F[8021]or d.cold(8021,function()return d,b_,c,e,A,a,bb,b8,z,k,ay,I,aW end))(...)end
local function eQ(...)return(d.F[8022]or d.cold(8022,function()return d,c,e,A,cQ,a,bb,b8,s,k,aP end))(...)end
d.reg('mogul',{reset=function()e.s,e.cache,e.say,e.id={r={},n=1},nil,nil,nil end,week_end=ab,extra=function()return{s=e.s}end,setExtra=function(t)e.s,e.cache,e.say=t.s or{},nil,nil;e.s.r,e.s.n=e.s.r or{},e.s.n or 1
if#q.Cities()>0 then for N,w in ipairs(e.s.r)do if w.p>=100 and w.path then q.layRail(w.path)end end;for N,j in ipairs(e.s.old or{})do q.layRail(j)end end end,city_mod=function(G)for N,w in ipairs(e.s.r)do if w.p>=100 and(w.a==G.id or w.b==G.id)then G.econMod=(G.econMod or 0)+6 end end end,
deal_cards=function(ag)local b,f=e.s,a.person
local c7=b.b or b.p or b.r[1]if c7 or f and f.cash>=12000 then table.insert(ag,C(#ag+1,4),{c(false,'Big stakes: ')..(c7 and a.money(e.worth())or c(false,'a bank, a newspaper, a railway')),function()a.screen='mogul'end})end end,
screens={mogul=eM,mg_bank=er,mg_rails=eT,mg_line=eK,mg_paper=eQ},})
end
do
local a=d.V
local z,C,s,I,D=d.math.fl,d.math.min,d.math.max,d.math.round,d.math.clamp
local c=a.L
local q,L,v,U,K,Z=a.World,a.EduLaw,a.Scene,a.Politics,a.Hero,a.Know
local o=v.dice
local function A(r)return c(r[1],r[2])end
local function k()return a.elapsed or 0 end
local B={next=60};a.Pal=B
local dQ={n='?',f=false,by=1900,k='sea',r=1,cl=0,b=0,c=1,hist={},used={}}local function J()return B.e or dQ end
local ba={doc={{false,'orderly'},{false,'medical assistant'},{false,'doctor'},{false,'head doctor'}},
law={{false,'copying clerk'},{false,'lawyer\'s assistant'},{false,'lawyer'},{false,'famous lawyer'}},sea={{false,'ship\'s hand'},{false,'sailor'},{false,'navigator'},{false,'captain'}},
stage={{false,'prompter'},{false,'small-part actor'},{false,'actor on the bill'},{false,'film star'}},}local dP={'doc','law','sea','stage'}function B.title(h)h=h or J();return A(ba[h.k][h.r])end
function B.age(h)return a.year-(h or J()).by end
function B.alive()return B.e and not B.e.st end
local function ah()return q.S(a.hero)==J().c end
local function aN(b)local T=J().hist;T[#T+1]={a.year,b};if#T>6 then table.remove(T,1)end end
local function aG(i)local h=J();h.cl=D(h.cl+(i>0 and h.cl>60 and s(1,I(i*(105-h.cl)/45))or i),0,100);return i>=8 and c(false,' The friendship is stronger.')or i<=-8 and c(false,' There is a chill between you.')or''end
local function cp(f,i)if f.cash<i then a.err=c(false,'Not enough money: ')..a.dollars(i)..'.';return true end end
local function a5(cx,cn,aI)return s(cn,C(I(a.person.cash*cx),aI or 20000))end
local function aQ(p,aL)return o(100)<=D(aL+((a.person.stats or{})[p]or 5)*6,8,93)end
local function bD(f,bi,fL)f.mood=D((f.mood or 60)+bi,0,100);f.stress=D((f.stress or 0)+(fL or 0),0,100)end
local function cl()local h=J();return({40,120,350,900})[h.r]end
B.lend=cl
function B.make(i,E,cb)local x=q.S(a.hero)or a.person.home
B.e={n=i,f=E and true or false,by=a.year-D(K.age(a.person)-3+o(5),16,70),k=dP[o(4)],r=1,cl=cb,b=k(),c=x,hist={},used={}}B.next=k()+170+o(150);aN(c(false,'You met'))a.Past.add(c(false,'A friend was made: ')..i..'.',true)
end
local function R(aq,G,t,bw,bv)local aw={}for p,j in ipairs(bw)do aw[p]={j[1],function(f,n)n.v=n.v or 20;local b=j[2];if type(b)=='function'then b=b(f,n)end
if b==false then return false end
if j[4]then bD(f,j[4],j[5])end
local cA=j[3]and aG(j[3])or''
return(type(b)=='table'and v.say(b,n)or b)..cA end}end
v.add({[aq]={must=bv,t=G,x=t,o=aw}})end
local function fn(cb,b)return function(N,n)B.make(n.n,n.f,cb);return v.say(b,n)..' '..c(false,'You have a friend now: Affairs, Friend.')end end
local function fi(b)return function(N,n)B.next=k()+200+o(200);return v.say(b,n)end end
v.later('pl_rain:? pl_dog:? pl_tick:? pl_money:? pl_home:? pl_alibi:? pl_wed:? pl_show:? pl_drink:? pl_love:? pl_blood:? pl_bet:?',209,function()return c,L,B,J,v,a,q,bD,D,o,fi,s,fn,aG,cp,k,R,a5,I,aQ end)v.later('pl_god:? pl_fish:? pl_word:? pl_jail:? pl_poor:? pl_ill:? pl_foe:? pl_repay:? pl_late:? pl_mine:? pl_far:? pl_bench:?',210,function()return c,L,B,J,v,a,q,D,o,s,C,cp,k,R,I,aQ end)v.later('pl_last:? pl_dead:? pl_son:?',211,function()return Z,c,B,v,a,q,s,R end)
local function ar(g,r)local h=J();return v.push(g,{n=h.n,f=h.f,c=h.c,v=r,m=r and a.dollars(r)or nil})end
function B.gone()local h=B.e;if not h or h.st=='dead'then return end
h.st,h.end_='dead',a.year;B.next=k()+1100+o(700);aN(c(false,'Farewell'))
a.Past.add(c(false,'The best friend has died: ')..h.n..'.',true)end
function B.options()local h,f,al=J(),a.person,{}local aD=K.age(f)local function M(g,i,aI)if g~=h.last and(h.used[g]or 0)<(aI or 2)then for N=1,i do al[#al+1]=g end end end
M('pl_fish',2,3);M('pl_home',1,1);M('pl_drink',h.r>=2 and 2 or 1);M('pl_blood',1,1);M('pl_alibi',aD<50 and 2 or 1,1)if not h.owe then M('pl_money',3)end
if h.r<4 then M('pl_show',3)end
if not h.wed and aD>=22 and aD<50 then M('pl_wed',3,1)end
if f.cash>=60 then M('pl_bet',2,1)end
if f.cash>=2000 or aD>=35 then M('pl_word',1,3)end
local a3=a.Family
if a3 and a3.p and a3.p.st>=2 and k()-h.b>1400 then M('pl_love',1,1)end
if a3 and a3.kids[1]and a3.kidAge(a3.kids[1])<12 then M('pl_god',4,1)end
if a.Foe.alive()and a.Foe.e.h>=30 then M('pl_foe',3,1)end
if aD>=58 then M('pl_bench',4)end
return al
end
local d0={pl_money={0.12,15},pl_bet={0.15,40},pl_blood={0.06,25}}local function ab(f)if not f.alive or a.noEvents or v.q[1]or a.Trip and a.Trip.away()or a.Army and a.Army.f then return end
local h=B.e
if(L.prisonDays or 0)>0 then
if B.alive()and h.cl>=25 and(h.jail or-999)<k()-300 and o(3)==1 then h.jail=k();ar('pl_jail');aN(c(false,'A prison visit'))end
return
end
local X=q.S(a.hero);if not X then return end
if B.left then local T=B.left;B.left=nil;v.push('pl_son',T);return end
if not h or h.st=='dead'then
if k()>=B.next and K.age(f)>=17 and K.age(f)<(h and 45 or 62)then
local i,E=a.Foe.somebody(nil,o(2)==1)if v.push(({'pl_rain','pl_dog','pl_tick'})[o(3)],{n=i,f=E,c=X})then B.next=k()+200 end
end
return
end
if h.st=='lost'then if k()>=B.next and(h.far or 0)<3 then h.far=(h.far or 0)+1;B.next=k()+1500;ar('pl_far',20)end;return end
if h.cl>=35 and k()-(h.aid or-999)>420 then
if f.cash<8 and not h.me then h.aid=k();ar('pl_poor',10+10*h.r);aN(c(false,'Help with money'));return end
if f.health<35 and h.c==X then h.aid=k();ar('pl_ill');aN(c(false,'Broth in illness'));return end
end
if h.owe and k()>=(h.od or 0)then local i=h.owe;h.owe,h.od=nil,nil;ar(o(100)<=45+h.r*8+z(h.cl/5)and'pl_repay'or'pl_late',i);return end
if h.me and k()>=(h.md or 0)then h.md=k()+200;ar('pl_mine',h.me);return end
if k()<B.next or h.c~=X then return end
h.told=(h.told or 0)+1;B.next=k()+200+o(240)+C(h.told,18)*24
local al=B.options();if not al[1]then return end
local g=al[o(#al)]h.used[g]=(h.used[g]or 0)+1;h.last=g;if g=='pl_wed'then h.wed=a.year end
local b=d0[g]if ar(g,b and a5(b[1],b[2])or nil)then aN(A(v.defs[g].t))end
end
local function cG()local h,f=B.e,a.person
if not h or h.st=='dead'then return end
local n=B.age(h)if n>57 and o(1000)<=(n-56)*11 then
local bT=h.st
if not bT and f.alive and q.S(a.hero)==h.c and h.cl>=45 and not a.noEvents and(L.prisonDays or 0)==0 and ar('pl_last')then return end
B.gone();if not bT and f.alive then ar('pl_dead')end
return
end
if h.st then return end
if h.r<4 and o(100)<=16 then h.r=h.r+1;aN(c(false,'Now ')..B.title(h));a.log(c(false,'A friend'),h.n..c(false,': now ')..B.title(h)..'.')elseif h.r>1 and o(100)<=7 then h.r=h.r-1;aN(c(false,'A bad patch'))end
h.cl=s(0,h.cl-(k()-(h.did or h.b)>300 and 9 or 4)-z(h.cl/12))if h.cl>12 and h.cl<28 then a.log(c(false,'A friend'),h.n..c(false,' writes less and less. High time to turn up.'))end
if h.cl<=12 then h.st='lost';B.next=k()+1000+o(1200);aN(c(false,'You drifted apart'));a.log(c(false,'A friend'),h.n..c(false,' does not write any more. Nobody quarrelled, it just happened.'));a.Past.add(c(false,'Drifted apart from a friend: ')..h.n..'.')end
end
function B.heir(aM)local h=B.e
B.left=B.alive()and h.cl>=35 and{n=h.n,f=h.f,m=aM,v=a5(0.05,60,3000)}or nil
B.e=nil;B.next=k()+120+o(200)end
local fm=L.mercy
function L.mercy(aB)local i,at=fm(aB);local h=B.e
if B.alive()and h.k=='law'and h.r>=2 and h.cl>=35 and(q.Cities()[h.c]or{}).country==aB.country then i=i+4+h.r*3 end
return i,at
end
local bu=a.Story.epitaphLine
function a.Story.epitaphLine()local b,h=bu(),B.e
if not B.alive()or h.cl<55 or a.person.alive then return b end
return(b and b..' 'or'')..c(false,'The last to leave the grave was a friend: ')..h.n..'.'
end
local b0={doc={{false,'Ask to be treated'},function(f,h)if f.health>=90 then return nil,c(false,'You are well, and were shown out of the surgery.')end;f.health=C(100,f.health+8+h.r*5);if h.r>=3 then a.Body.heal()end;return c(false,'Your heart was listened to, your knee was tapped, and you were scolded for everything at once. Your health is better.')end},
law={{false,'Ask for help with a trial'},function(f,h)local aB=L.legalCase;if not aB or aB.helped then return nil,aB and c(false,'All that can be done in this case has been done.')or c(false,'You have no trial, thank heaven.')end;aB.helped=1;local g=0.9-h.r*0.1;aB.fine=I(aB.fine*g);aB.prisonDays=I(aB.prisonDays*g);return c(false,'Three mistakes were found in the papers, and one love letter of the prosecutor\'s. The term and the fine are smaller.')end},
sea={{false,'Ask for a curiosity to sell'},function(f,h)local i=I(12*h.r*h.r*(0.5+o(100)/70));f.cash=f.cash+i;return c(false,'You got a parrot that swears in three languages. A priest bought it for ')..a.dollars(i)..'.'end},
stage={{false,'Ask to be mentioned from the stage'},function(f,h)local x=q.S(a.hero)or h.c;if U.getFame(x)>=75 then return nil,c(false,'You are known already, and the audience asks for quiet.')end;U.addFame(x,2+h.r*2);return c(false,'Hamlet thanked you before dying. The house turned round. Your fame has grown.')end},
}B.FAVOUR=b0
B.DO={{{false,'Spend an evening together'},true,nil,function(f,h)aG(9);bD(f,10,-12);local b={{false,'You played draughts for flicks on the forehead. Yours is red.'},{false,'You mended a stool. Now it is two stools, each with a leg too few.'},{false,'You argued which is stronger, a whale or a locomotive. You asked a passer-by, and he stayed until midnight.'},{false,'You cooked by the book. The book suffered too.'}};return A(b[o(#b)])end},
{{false,'Write a letter'},false,nil,function(f,h)aG(6);bD(f,4,-6);return c(false,'You wrote about the weather and it came out about life. The answer came in a week, with a jam stain.')end},
{{false,'Give a present'},true,function()return a5(0.02,5,2000)end,function(f,h,i)aG(f.cash+i<100 and 14 or 10);return c(false,'It was the very thing nobody had dared mention for five years. It stands in full view, and no one may touch it.')end},
{{false,'Ask for a loan'},false,nil,function(f,h)if h.me then return nil,c(false,'The last debt is still in the notebook.')elseif h.owe then return nil,c(false,'Your friend already owes you.')elseif h.cl<30 then return nil,c(false,'You are not close enough for such a request.')end
local i=cl();f.cash=f.cash+i;h.me,h.md=i,k()+365;aG(-3);return c(false,'It was given at once, with the face turned away so that you would not say thanks. For a year: ')..a.dollars(i)..'.'end},
{nil,false,nil,function(f,h)if h.cl<40 then return nil,c(false,'One asks this of a close friend.')elseif k()-(h.fav or-999)<180 then return nil,c(false,'You asked not long ago. A friendship is not a shop.')end
local b,at=b0[h.k][2](f,h);if not b then return nil,at end;h.fav=k();aG(-2);return b end},{{false,'Pay back the debt'},false,function()return J().me or 0 end,function(f,h)h.me,h.md=nil,nil;aG(8);return c(false,'You paid early. You were looked over in case you were ill.')end},
}function B.name(p)return A(B.DO[p][1]or b0[J().k][1])end
function B.ready()return B.alive()and k()-(J().did or-99)>=14 end
function B.doit(...)return(d.F[8023]or d.cold(8023,function()return d,c,L,B,a,q,ah,cp,k end))(...)end
local function bi(h)return h.st=='dead'and c(false,'in loving memory')or h.st and c(false,'out of touch')or h.cl>=80 and c(false,'like family')or h.cl>=55 and c(false,'a close friend')or h.cl>=30 and c(false,'a good friend')or c(false,'drifting away')end
local function am(...)return(d.F[8024]or d.cold(8024,function()return c,B,a,q,z,ah,cl,s,bi,k end))(...)end
d.reg('friend',{reset=function()B.e,B.next,B.left,B.say=nil,20+o(70),nil,nil end,week_end=ab,year_end=cG,extra=function()return{e=B.e,n=B.next,l=B.left}end,
setExtra=function(t)B.e,B.next,B.left,B.say=t.e,t.n or k()+40,t.l,nil;if B.e then B.e.hist,B.e.used=B.e.hist or{},B.e.used or{}end end,deal_cards=function(ag)local h=B.e;if h then table.insert(ag,C(#ag+1,3),{c(false,'Friend: ')..h.n..' · '..bi(h),function()B.say=nil;a.screen='friend'end})end end,
screens={friend=am},})
end
do
local a=d.V
local z,C,s,I,D=d.math.fl,d.math.min,d.math.max,d.math.round,d.math.clamp
local c=a.L
local q,L,v,U,K,Z,ac=a.World,a.EduLaw,a.Scene,a.Politics,a.Hero,a.Know,a.Odds
local o=v.dice
local function A(r)return c(r[1],r[2])end
local function k()return a.elapsed or 0 end
local l={last=-99};a.Tale=l
function l.page(aq,G,t,bw,bv)local aw={}for p,j in ipairs(bw)do aw[p]={j[1],function(f,n)local b=j[2];if type(b)=='function'then b=b(f,n)end
if b==false then return false end
b=type(b)=='table'and v.say(b,n)or b
return b..(j[3]and v.fx(f,j[3],n)or'')end}end
v.add({[aq]={must=bv,t=G,x=t,o=aw}})end
local R=l.page
local b3={}function l.menu(an)b3[#b3+1]=an end
function l.free(fb)return not a.noEvents and not v.q[1]and a.person.alive and k()-l.last>=(fb or 24)and q.S(a.hero)and(L.prisonDays or 0)==0
and not(a.Trip and a.Trip.away())and not(a.Army and a.Army.f)end
function l.push(g,n)n=n or{};n.c=n.c or q.S(a.hero);if v.push(g,n)then l.last=k();return true end end
function l.part(cx,cn,aI)return s(cn,C(I(a.person.cash*cx),aI or 20000))end
function l.need(f,i)if f.cash<i then a.err=c(false,'Not enough money: ')..a.dollars(i)..'.';return true end end
function l.try(p,aL)return o(100)<=D(aL+ac.s(p)*6,8,93)end
function l.fame(i)local x=q.S(a.hero);if x then U.addFame(x,i)end end
function l.case(r,e8,eo)L.openCase(q.S(a.hero)or a.person.home or 1,A(r),e8,eo,10)end
function l.gain(i)a.person.cash=a.person.cash+i;return a.dollars(i)end
local ap={thrift={{false,'Thrift'},{false,'food lasts longer, but nobody calls you generous: persuading -3'},{talk=-3}},
brave={{false,'Fearlessness'},{false,'fights +8, threats +5, flight -5: you always start running too late'},{fight=8,scare=5,run=-5}},kind={{false,'A kind heart'},{false,'persuading +8, threats -8, you are attacked more often'},{talk=8,scare=-8,prey=15},nil,'hard'},
hard={{false,'A hard heart'},{false,'threats +8, persuading -6, stronger nerves'},{scare=8,talk=-6},{stress=-2},'kind'},jail={{false,'Prison temper'},{false,'fights +6, threats +6, caught less often, persuading -5'},{fight=6,scare=6,caught=-4,talk=-5}},
road={{false,'Dust of the road'},{false,'flight +6, persuading +3, but staying put is dreary'},{run=6,talk=3}},wary={{false,'Distrust'},{false,'attacked and robbed less often, persuading -5'},{prey=-25,caught=-3,talk=-5}},
merry={{false,'A merry temper'},{false,'persuading +6, the mood rises by itself, threats -5: nobody believes you'},{talk=6,scare=-5},{mood=2},'grump'},grump={{false,'Grumpiness'},{false,'threats +5, persuading -4, grumbling heals the nerves'},{scare=5,talk=-4},{stress=-2},'merry'},
hands={{false,'Golden hands'},{false,'the neighbours bring things to mend: a little money every week, and a little less rest'},{},{energy=-2}},work={{false,'Workaholism'},{false,'a bonus for zeal on top of the pay; energy and mood drain away'},{},{energy=-2,mood=-1}},
lone={{false,'Used to being alone'},{false,'stealth +6, stronger nerves, persuading -4'},{sneak=6,talk=-4},{stress=-2}},light={{false,'Light fingers'},{false,'stealth +6, caught less often, but things jump into your pocket by themselves'},{sneak=6,caught=-5}},
ill={{false,'Hypochondria'},{false,'you take care of your health, not of your nerves'},{},{health=1,stress=1}},star={{false,'Used to fame'},{false,'persuading +7, stealth -6: you are recognised everywhere'},{talk=7,sneak=-6,caught=4}},
risk={{false,'A taste for risk'},{false,'fights +3, flight +3, a quiet life is annoying'},{fight=3,run=3,prey=8}},}local a9={'thrift','brave','kind','hard','jail','road','wary','merry','grump','hands','work','lone','light','ill','star','risk'}
local e={s={c={},have={},no={}}};a.Temper=e
e.KIND,e.ORDER,e.TOP=ap,a9,5
function e.has(g)return e.s.have[g]end
function e.count()local i=0;for N in pairs(e.s.have)do i=i+1 end;return i end
function e.give(g)local T=e.s.have;T[g]=a.year;local bj=ap[g][5];if bj then T[bj]=nil end
a.log(c(false,'Character'),c(false,'This is you now: ')..a.lower(A(ap[g][1]))..'.')a.Past.add(c(false,'Life left its mark: ')..a.lower(A(ap[g][1]))..'.')end
e.more={}local d7={false,'who you are'}
local function cs(aY)local i=0
for g in pairs(e.s.have)do i=i+(ap[g]and ap[g][3][aY]or 0)end
for N,an in ipairs(e.more)do i=i+(an(aY)or 0)end
return I(i)end
e.points=cs
for N,aM in ipairs({'talk','scare','caught','fight','run','sneak'})do
local ax=ac[aM]
ac[aM]=function(...)local i,at=ax(...);local F=cs(aM)if F==0 then return i,at end
at=at or{};at[#at+1]={F,d7,#at+1}return D(i+F,2,95),at
end
end
local fw=ac.prey
function ac.prey()return D(fw()+cs('prey'),15,220)end
local function aU(f,n)e.give(n.q or'merry');return{false,'So be it. There is no arguing with oneself, only haggling.'}end
local function e7(f,n)local g=n.q or'merry'if l.try(4,12)then e.s.no[g]=1;return{false,'For a month you watched yourself like a detective. The habit took offence and left.'}end
e.give(g);return{false,'You fought fairly. The one you have known longest won.'}
end
local dS={{{false,'Yes, that is me'},aU,{mood=3}},{{false,'Fight it'},e7,{stress=5}}}v.later('te_thrift:? te_brave:? te_kind:? te_hard:? te_jail:? te_road:? te_wary:? te_merry:? te_grump:? te_hands:? te_work:? te_lone:? te_light:? te_ill:? te_star:? te_risk:? te_urge:? te_idle:?',212,function()return l,c,dS,o,R end)local aS={thrift={'poor',60},brave={'hurt',4},kind={'good',8},hard={'bad',8},jail={'cell',40},wary={'robbed',3},merry={'glad',110},grump={'sad',60},
work={'toil',130},lone={'alone',170},ill={'sick',14},star={'fame',50},risk={'swing',7},road={'towns',10},hands={'craft',75},light={'jobs',10}}e.NEED=aS
local function M(g,cH,i)if cH then local x=e.s.c;x[g]=(x[g]or 0)+(i or 1)end end
local function aI(f)local H=0;for p,r in pairs(f.crafts or{})do if p~=24 and r>H then H=r end end;return H end
local function em(f)local b=e.s;local x,O=b.c,b.was
local b9=(L.prisonDays or 0)>0
M('poor',f.cash<15);M('cell',b9);M('glad',(f.mood or 60)>=78 and not b9);M('sad',(f.mood or 60)<35);M('sick',(f.illness or 0)>0)M('toil',a.Jobs.current and f.energy<60)
M('alone',not b9 and not(a.Family and a.Family.p)and not(a.Pal and a.Pal.alive()))M('fame',q.S(a.hero)and U.getFame(q.S(a.hero))>=50)if O then M('hurt',f.health<=O.h-14 and f.health<70);M('robbed',O.c>=25 and f.cash<O.c*0.45 and(b.bought or 0)<k()-7);M('swing',O.c>=100 and(f.cash>O.c*1.6 or f.cash<O.c*0.5))end
x.towns=#Z.visitedCityIds();x.craft=aI(f);x.jobs=a.Street and a.Street.get().jobs or 0
b.was={h=f.health,c=f.cash}end
local ca=v.choose
function v.choose(p)local f,x=a.person,q.S(a.hero);local h=v.q[1]local n,H,b=f.cash,x and U.getFame(x)or 0,f.stress or 0
local w=ca(p)if w and h and f==a.person then
local F,ao=f.cash-n,(x and U.getFame(x)or 0)-H
if ao>=3 and F<=0 then M('good',true)elseif ao<=-3 and F>=0 then M('bad',true)end
if F<0 then e.s.bought=k()end
end
return w
end
function e.ripe()local b=e.s;if e.count()>=e.TOP then return end
local y={}for N,g in ipairs(a9)do local j=aS[g];if not b.have[g]and not b.no[g]and(b.c[j[1]]or 0)>=j[2]then local bj=ap[g][5]if not(bj and b.have[bj]and(b.c[j[1]]or 0)<(b.c[aS[bj][1]]or 0)*1.3)then y[#y+1]=g end end end
return y[1]and y[o(#y)]end
local function ab(f)
if not f.alive then return end
em(f)local b=e.s
for g in pairs(b.have)do local O=ap[g]and ap[g][4];if O then for E,i in pairs(O)do f[E]=D((f[E]or 50)+i,E=='health'and 1 or 0,E=='health'and K.healthCap(f)or 100)end end end
if b.have.thrift and o(4)==1 then f.rations=C(20,(f.rations or 0)+1)end
if b.have.hands and q.S(a.hero)and(L.prisonDays or 0)==0 then f.cash=f.cash+2+o(5)end
if b.have.work and a.Jobs.current then f.cash=f.cash+s(1,I((a.Jobs.current.weeklyPay or 20)*0.06))end
if b.have.road and b.at==q.S(a.hero)then b.stay=(b.stay or 0)+1;if b.stay>45 then f.mood=s(0,(f.mood or 60)-2)end else b.at,b.stay=q.S(a.hero),0 end
if not l.free(28)or o(3)>1 then return end
local g=k()-(b.d or-999)>=120 and e.ripe()if g then b.d=k();l.push('te_'..g,{q=g})elseif b.have.light and not b.u1 and o(30)==1 then b.u1=1;l.push('te_urge')elseif b.have.risk and o(40)==1 and f.cash>=10 and k()-(b.u2 or-999)>900 then b.u2=k();local i=l.part(0.1,5,2000);l.push('te_idle',{v=i,m=a.dollars(i)})end
end
function e.lines()local _={};for N,g in ipairs(a9)do if e.s.have[g]then _[#_+1]={A(ap[g][1]),A(ap[g][2]),e.s.have[g]}end end;return _ end
function e.heir()e.s={c={},have={},no={}}end
local function am(...)return(d.F[8025]or d.cold(8025,function()return c,e,a end))(...)end
l.menu(function()return c(false,'Character: traits ')..e.count()..c(false,' of 5'),a.go('temper')end)
local function eX()a.header(c(false,'About me'),a.person.name)local u=84
for N,an in ipairs(b3)do local b,fc=an();if b then a.btn(8,u,464,66,'',fc);a.text(20,u+21,b,440,21);u=u+74 end end
a.bottom(a.go('deals'))end
d.reg('temper',{reset=function()e.s={c={},have={},no={}};l.last=-99 end,week_end=ab,
extra=function()return{s=e.s,l=l.last}end,setExtra=function(t)local b=t.s or{};b.c,b.have,b.no=b.c or{},b.have or{},b.no or{};e.s=b;l.last=t.l or-99 end,deal_cards=function(ag)ag[#ag+1]={c(false,'About me: character, secret, life\'s work'),a.go('self')}end,
screens={temper=am,self=eX},})
end
do
local a=d.V
local z,C,s,I,D=d.math.fl,d.math.min,d.math.max,d.math.round,d.math.clamp
local c=a.L
local q,L,v,U,K,l,aa=a.World,a.EduLaw,a.Scene,a.Politics,a.Hero,a.Tale,a.Store
local o,R=v.dice,l.page
local function A(r)return c(r[1],r[2])end
local function k()return a.elapsed or 0 end
local S={s={m={},heads={},hon=0,used={}}};a.Clan=S
local ap={mayor={false,'mayor'},opus={false,'maker'},rich={false,'rich person'},crook={false,'terror of the district'},star={false,'darling of the public'},poor={false,'person without a cent'},plain={false,'quiet person'}}
S.KIND=ap
function S.hall()if not S.l then S.l=aa.kept('hall');local y={};for p=1,40 do if S.l[p]then y[#y+1]=S.l[p]end end;S.l=y end;return S.l end
function S.kind()local Y,f=S.s.m,a.person
local aO=a.Street and a.Street.get().rep or 0
return Y.mayor and'mayor'or Y.opus and'opus'or(Y.top or 0)>=50000 and'rich'or((Y.cell or 0)>=52 or aO>=50)and'crook'or(Y.fame or 0)>=60 and'star'or f.cash<40 and#a.Items.allProps()==0 and'poor'or'plain'
end
function S.bury()local f,y=a.person,S.hall();local bt=S.kind();S.s.k0=bt
for p=#y,1,-1 do if y[p].n==f.name and y[p].d==a.year and y[p].b==(f.birthY or 1900)then table.remove(y,p)end end
y[#y+1]={n=f.name,f=f.sex==2,b=f.birthY or 1900,d=a.year,k=bt,c=q.shortPlace(a.hero),w=S.s.m.opus,g=a.gid or 0}
while#y>14 do table.remove(y,1)end
S.l=y;aa.keep('hall',y)end
local bF=L.checkDeathBio
function L.checkDeathBio(...)local bT=L.bioSaved;local w=bF(...)if not bT and L.bioSaved then S.bury()end
return w
end
v.later('wo_street:? wo_bust:? wo_book:? wo_chest:? wo_ghost:? wo_debt:? wo_old:? wo_thief:? wo_work:? wo_seer:? dy_will:? dy_relic:? dy_done:? dy_fail:?',213,function()return S,K,l,c,a,o,C,R end)
v.later('dy_cousin:? dy_tree:? dy_photo:? dy_sausage:? dy_rumble:?',214,function()return S,l,c,a,q,o,s,R end)
local function fM(ei)local i=ei*3;local b=i>=1e5 and 10000 or i>=1e4 and 1000 or 100;return C(1e6,I(i/b)*b)end
local function ea(i)return i<0 and-i or i end
function S.honour(i)S.s.hon=D((S.s.hon or 0)+i,-100,100)end
local cN={watch={{false,'the watch that runs fast'},{talk=5}},ring={{false,'the heavy ring'},{scare=7}},boots={{false,'the worn-down boots'},{run=5,sneak=4}}}
a.Temper.more[#a.Temper.more+1]=function(aY)local b=S.s;local w=b.relic and cN[b.relic];local i=w and w[2][aY]or 0
if#b.heads>0 then if aY=='talk'then i=i+b.hon/12 elseif aY=='scare'and b.hon<0 then i=i-b.hon/12 end end
return i
end
local d6={mayor=14,opus=16,rich=8,star=8,plain=3,poor=0,crook=-18}
function S.heir(ax)local b=S.s;local bt=b.k0 or'plain'b.heads[#b.heads+1]={n=ax.name,f=ax.sex==2,b=ax.birthY or 1900,d=a.year,k=bt,w=b.m.opus}if#b.heads>8 then table.remove(b.heads,1)end
S.honour(d6[bt]);b.m,b.will,b.k0={},nil,nil
local x=a.person.startCid;if x then U.addFame(x,I(b.hon/4))end
b.due=k()+5;b.r2=k()+60;b.seen=nil
end
local function e6()local y=S.s.heads;return y[#y]end
local function dx(O,f)if O.k=='rich'then return f.cash>=O.n elseif O.k=='fame'then return q.S(a.hero)and U.getFame(q.S(a.hero))>=O.n end
if L.legalCase or(L.prisonDays or 0)>0 or(a.Street and a.Street.get().jobs or 0)>O.n then return nil end
return a.year>=O.by
end
S.willDone=dx
local dD={false,'A light temper and long legs'}function S.pick()local y,_=S.hall(),{}local f,a7=a.person,S.s.used
for p=1,#y do local h=y[p]if h.n~=f.name and not(a7[h.n]and a7[h.n]>=2)then
local al={}local function M(g)if not a7[g]then al[#al+1]=g end end
if a.year<(h.b or 0)then M('wo_seer')elseif a.year>=(h.d or 0)then
if h.k=='mayor'or h.k=='star'or h.k=='opus'then M('wo_street')end
if h.k=='mayor'or h.k=='rich'then M('wo_bust')end
if h.k=='rich'then M('wo_chest')end
if h.k=='crook'then M('wo_thief')end
if h.k=='opus'and h.w then M('wo_work')end
if h.k=='poor'then M('wo_debt')end
if h.k~='plain'and h.k~='poor'then M('wo_book')end
if a.year-h.d<55 and a.year-h.d>=3 then M('wo_old')end
M('wo_ghost');if h.k=='plain'then M('wo_debt')end
end
for N,g in ipairs(al)do _[#_+1]={g,h}end
end
end
return _[1]and _[o(#_)]end
local function ab(f)local b=S.s;local Y=b.m
if not f.alive then return end
Y.top=s(Y.top or 0,z(f.cash));if(L.prisonDays or 0)>0 then Y.cell=(Y.cell or 0)+1 end
if U.mayorCid>0 then Y.mayor=1 end
local x=q.S(a.hero);if x then Y.fame=s(Y.fame or 0,U.getFame(x))end
local E=e6()if E and b.due and k()>=b.due and l.free(0)then
local i=s(2000,fM(f.cash));if l.push('dy_will',{n=E.n,f=E.f,v=i,m=a.dollars(i)})then b.due=nil end;return
end
if E and b.r2 and k()>=b.r2 and not b.due and l.free(7)then if l.push('dy_relic',{n=E.n,f=E.f})then b.r2=nil end;return end
local O=b.will
if O and E then
local ae=dx(O,f)if ae and l.free(7)then if l.push('dy_done',{n=E.n,f=E.f})then b.will=nil;a.Past.add(c(false,'The family wish is fulfilled.'),true)end;return
elseif(ae==nil or a.year>O.by)and l.free(7)then if l.push('dy_fail',{n=E.n,f=E.f})then b.will=nil end;return end
end
if not l.free(35)or k()<150 or o(6)>1 then return end
if E and k()-(b.fd or-999)>500 then
local y={};for N,g in ipairs({'dy_cousin','dy_tree','dy_photo','dy_sausage','dy_rumble'})do if not b.used[g]then y[#y+1]=g end end
if y[1]then
local g=y[o(#y)];local i,c2=E.n,E.f;if g=='dy_cousin'or g=='dy_rumble'then i,c2=a.Foe.somebody(nil,o(2)==1)end
local r=l.part(0.03,12,2500);if l.push(g,{n=i,f=c2 and true or false,v=r,m=a.dollars(r)})then b.fd,b.used[g]=k(),1 end;return
end
end
if k()-(b.wd or-999)>420 then
local j=S.pick()if j then
local h=j[2];local r=j[1]=='wo_chest'and 90+o(200)or l.part(0.02,6,300)
if l.push(j[1],{n=h.n,f=h.f and true or false,v=r,m=j[1]=='wo_work'and tostring(h.w)or j[1]=='wo_seer'and A(dD)or a.dollars(r)})then b.wd=k();b.used[j[1]]=1;b.used[h.n]=(b.used[h.n]or 0)+1;a.Past.add(c(false,'A trace of a past life: ')..h.n..'.')end
end
end
end
local d8={rich={false,'The wish: save up '},fame={false,'The wish: fame 50 in your town'},pure={false,'The wish: ten years with no trial and no night work'}}
local function eC(...)return(d.F[8026]or d.cold(8026,function()return S,ap,c,cN,A,a,d8,ea,z,s,C end))(...)end
l.menu(function()if#S.s.heads>0 then return c(false,'The house of ')..a.Family.surname(a.person.name,false)..c(false,' · honour ')..S.s.hon,a.go('house_tree')end end)
d.reg('clan',{reset=function()S.s={m={},heads={},hon=0,used={}};S.l=nil end,week_end=ab,extra=function()return{s=S.s}end,setExtra=function(t)local b=t.s or{};b.m,b.heads,b.used,b.hon=b.m or{},b.heads or{},b.used or{},b.hon or 0;S.s=b end,screens={house_tree=eC},
})
end
do
local a=d.V
local z,C,s,I,D=d.math.fl,d.math.min,d.math.max,d.math.round,d.math.clamp
local c=a.L
local q,L,v,U,K,l=a.World,a.EduLaw,a.Scene,a.Politics,a.Hero,a.Tale
local o,R=v.dice,l.page
local function A(r)return c(r[1],r[2])end
local function k()return a.elapsed or 0 end
local e={s={}};a.Secret=e
local function da(i)e.s.q=D((e.s.q or 0)+i,0,100);return i>0 and c(false,' It is clearer now.')or''end
local function du()return(e.s.q or 0)>=55 end
local function c9(fG,e4,G)a.Know.addContact(e.s.p or'?',c(fG,e4),q.S(a.hero)or 1,G or 60)end
local V={med={{false,'Half a locket'},{false,'Since childhood you have worn half a locket. Mother says she bought it at a fair, and drops a cup every time.'},{false,'Ask the jewellers'}},
doc={{false,'Somebody else\'s name'},{false,'One letter in your birth certificate has been scraped out. The ink is different, the stamp has slipped. The clerk, they say, was in a great hurry that day.'},{false,'Dig in the archive'}},
twin={{false,'Somebody with your face'},{false,'In a nearby town people greeted you, paid you back a debt and called you by another name. You had never been there.'},{false,'Question the travellers'}},
pay={{false,'An unknown benefactor'},{false,'Every autumn a money order comes without a name. The form always says one word: "Live." The hand shakes more each year.'},{false,'Watch the post office'}},
}local a9={'med','doc','twin','pay'}e.LIST,e.ORDER=V,a9
v.later('sq_med1:? sq_med2:? sq_med3:? sq_med:? sq_doc1:? sq_doc2:? sq_doc3:? sq_doc:? sq_twin1:? sq_twin2:? sq_twin3:? sq_twin:? sq_pay1:? sq_pay2:?',215,function()return l,c,e,o,c9,da,s,C,R,du end)
v.later('sq_pay3:? sq_pay:?',216,function()return l,c,e,a,c9,da,R,du end)
local function ar(g)local b=e.s;local r=b.k=='pay'and(g=='sq_pay'and 900+o(12)*100 or 10+o(20))or nil;return l.push(g,{n=b.p,f=b.f and true or false,v=r,m=r and a.dollars(r)or nil})end
local function ee(f)local i,E=a.Foe.somebody(nil,o(2)==1);local g=a9[o(4)]
if g=='pay'then i,E=a.Foe.somebody(nil,false)elseif g=='med'then i,E=a.Foe.somebody(nil,true)elseif g=='doc'then i,E=a.Foe.somebody(nil,false)elseif g=='twin'then i,E=a.Foe.somebody(nil,f.sex==2)end
e.s={k=g,n=0,q=0,p=i,f=E,next=k()+250+o(300)}a.log(c(false,'A secret'),A(V[g][1])..'. '..A(V[g][2]))
end
function e.advance()local b=e.s
if not ar('sq_'..b.k..(b.n<3 and b.n+1 or''))then return false end
b.n=b.n+1;b.next=k()+420+o(500);return true
end
local function ab(f)local b=e.s
if not f.alive or b.none or b.fin then return end
if b.n==4 and not b.fin and not v.q[1]then b.n=3 end
if not b.k then if k()>=(b.wait or 60)and l.free(20)then ee(f)end;return end
if k()>=b.next and l.free(24)and b.n<4 then e.advance()end
end
function e.search(...)return(d.F[8027]or d.cold(8027,function()return d,l,c,L,e,A,a,q,o,C,k end))(...)end
function e.heir()e.s={none=o(2)==1 or nil,wait=k()+500}end
local dG={{false,'The secret left without a goodbye.'},{false,'You learned the truth and stayed yourself.'},{false,'The truth was found, and you are glad of it.'}}
local function am(...)return(d.F[8028]or d.cold(8028,function()return dG,c,V,e,v,A,a,z,C,k end))(...)end
local bu=a.Story.epitaphLine
function a.Story.epitaphLine()local n,b=bu(),e.s;if not b.k then return n end
local H=c(false,'The secret "')..A(V[b.k][1])..(b.fin and b.fin>=2 and c(false,'" was solved.')or c(false,'" remained a secret.'))return n and n..' '..H or H
end
a.Tale.menu(function()local b=e.s;if b.k then return c(false,'A secret: ')..a.lower(A(V[b.k][1]))..(b.fin and''or' · '..C(3,b.n)..'/3'),function()e.say=nil;a.screen='secret'end end end)
d.reg('secret',{reset=function()e.s,e.say={wait=40+o(120)},nil end,week_end=ab,extra=function()return{s=e.s}end,setExtra=function(t)e.s,e.say=t.s or{wait=k()+60},nil end,screens={secret=am},})
end
do
local a=d.V
local z,C,s,I,D=d.math.fl,d.math.min,d.math.max,d.math.round,d.math.clamp
local c=a.L
local q,L,v,U,K,l=a.World,a.EduLaw,a.Scene,a.Politics,a.Hero,a.Tale
local o,R=v.dice,l.page
local function A(r)return c(r[1],r[2])end
local function k()return a.elapsed or 0 end
local e={s={did={},due={}}};a.Fork=e
local function e3(g,u,n)local F=e.s.due;F[#F+1]={k=g,d=k()+u*365+o(700),n=n.n,f=n.f and true or false}end
local function aX(p,i)local f=a.person;f.stats[p]=D((f.stats[p]or 5)+i,1,10)end
local function fl(b)a.Past.add(b,true)end
v.later('fk_fire:? fk_fire1:? fk_fire2:? fk_sign:? fk_sign1:? fk_sign2:? fk_med:? fk_med1:? fk_med2:? fk_card:? fk_card1:? fk_card2:? fk_door:?',217,function()return K,l,c,U,a,q,o,e3,fl,s,C,R,aX end)
v.later('fk_door1:? fk_door2:?',218,function()return K,c,a,q,R end)
local function fZ(g)return function()e.s.w={k=g,y=a.year+20,b=a.year,c=a.person.cash};return{false,'The envelope is sealed and the address is simple: yourself, in twenty years. The postman asked whether it would not be easier to wait.'}end end
v.later('le_write:? le_yes:? le_no:?',219,function()return c,e,a,R,fZ end)
local dy={rich={false,'"Do not die poor"'},love={false,'"Do not end up alone"'},road={false,'"See the world"'},pure={false,'"Stay decent"'}}function e.kept(...)return(d.F[8029]or d.cold(8029,function()return a end))(...)end
local cJ={'fk_fire','fk_sign','fk_med','fk_card','fk_door'}e.FORKS=cJ
local function ab(f)local b=e.s
if not f.alive then return end
local aD=K.age(f)if not l.free(24)then return end
if not b.w and not b.wrote and aD>=16 and aD<=34 and k()>=60 and o(8)==1 then if l.push('le_write',{})then b.wrote=1 end;return end
if b.w and a.year>=b.w.y then local O=b.w;b.w,b.w0=nil,O;l.push(e.kept(O)and'le_yes'or'le_no',{m=A(dy[O.k])});return end
for p,h in ipairs(b.due)do if k()>=h.d then
local r=l.part(0.05,60,4000);if l.push(h.k,{n=h.n,f=h.f,v=r,m=a.dollars(r)})then table.remove(b.due,p)end;return
end end
local i=0;for N in pairs(b.did)do i=i+1 end
if i<3 and aD>=19 and aD<=62 and k()-(b.fd or-2000)>=2200 and k()>=400 and o(20)==1 then
local y={}for N,g in ipairs(cJ)do if not b.did[g]and not((g=='fk_fire'or g=='fk_card')and f.cash<60)then y[#y+1]=g end end
local g=y[1]and y[o(#y)];if not g then return end
local r=g=='fk_fire'and s(40,z(f.cash*0.7))or g=='fk_card'and s(30,z(f.cash*0.6))or g=='fk_sign'and l.part(0.6,200,15000)or l.part(0.15,80,3000)local n,E=a.Foe.somebody(nil,o(2)==1)if l.push(g,{n=n,f=E and true or false,v=r,m=a.dollars(r)})then b.did[g],b.fd=a.year,k()end
end
end
function e.heir()e.s={did={},due={}}end
d.reg('fork',{reset=function()e.s={did={},due={}}end,week_end=ab,extra=function()return{s=e.s}end,setExtra=function(t)local b=t.s or{};b.did,b.due=b.did or{},b.due or{};e.s=b end,})
end
do
local a=d.V
local z,C,s,I,D=d.math.fl,d.math.min,d.math.max,d.math.round,d.math.clamp
local c=a.L
local q,L,v,U,K,l=a.World,a.EduLaw,a.Scene,a.Politics,a.Hero,a.Tale
local o,R=v.dice,l.page
local function A(r)return c(r[1],r[2])end
local function k()return a.elapsed or 0 end
local e={s={}};a.Opus=e
local V={{id='book',c={15,13},t={false,'A novel about rain'},x={false,'A book they will read on trains and put under their heads.'},
s={{false,'The first sentence'},{false,'A hero who will not obey'},{false,'The middle, where everybody gets stuck'},{false,'Cross out the best parts'},{false,'The last full stop'}}},
{id='clock',c={7,3},t={false,'A clock with a dancing bear'},x={false,'A tower clock. At noon a bear comes out and dances; at midnight he only bows.'},
s={{false,'A drawing on the tablecloth'},{false,'Seven hundred cogs'},{false,'The bear'},{false,'A chime that startles nobody'},{false,'Up the tower'}}},{id='cure',c={12,13},t={false,'A cure for the fog cough'},x={false,'Half the country coughs with it. Incurable, they say. So say those who have not tried.'},
s={{false,'Forty jars of mould'},{false,'The mouse survived'},{false,'The mouse bit the professor'},{false,'A hundred volunteers'},{false,'The factory and the first batch'}}},
{id='bridge',c={21,4},t={false,'The bridge that sings'},x={false,'Over the river where three bridges have drowned. This one will sing in the wind, if the cables are right.'},
s={{false,'Ask the river'},{false,'The piers'},{false,'The cables'},{false,'March an elephant across'},{false,'The first note'}}},{id='song',c={25,23},t={false,'An opera for one saucepan'},x={false,'All in earnest: love, death, a chorus. The saucepan has the leading part.'},
s={{false,'A tune from the kitchen'},{false,'Find the right saucepan'},{false,'The chorus does not laugh'},{false,'Rehearsal with no light'},{false,'Opening night'}}},{id='tree',c={8,20},t={false,'An apple tree that blooms in winter'},x={false,'A variety that does not exist. You saw it in a dream and remember the taste.'},
s={{false,'Two hundred grafts'},{false,'The first winter'},{false,'Goats'},{false,'One blossom'},{false,'An apple'}}},}e.LIST=V
local function bd()return V[e.s.k or 0]end
local function a6(F)local f=a.person;return s(K.craftLevel(f,F.c[1]),z(K.craftLevel(f,F.c[2])*0.8))end
e.skill=a6
local aS=35
local function cv(i)e.s.q=D((e.s.q or 40)+i,0,100);return i>0 and c(false,' The work is better for it.')or i<0 and c(false,' The work has suffered.')or''end
v.later('op_doubt:? op_fire:? op_rival:? op_money:?',220,function()return l,c,e,a,q,o,s,R,cv end)
local cO={book={{false,'Eleven people bought it. Nine of them to prop up a wardrobe. Two read it, and come to see you on Thursdays.'},{false,'A critic wrote: "One gets wet." It was praise.'},{false,'On the day it came out it rained, and nobody opened an umbrella. On trains people miss their stops.'}},
clock={{false,'The bear came out at noon and got stuck. Now the pigeons dance, around him.'},{false,'The bear dances, with a slight limp. That is exactly why the town loves him.'},{false,'The whole town stood gaping. The bear danced, bowed and, the children swear, winked.'}},
cure={{false,'The cough stayed, but the hiccups are gone. Grateful hiccuppers write to you.'},{false,'It helps seven out of ten. The other three say it tastes good.'},{false,'For the first time in a hundred years it is quiet in the fog. People go out at night to listen.'}},
bridge={{false,'The bridge stands and keeps silent. In a strong wind it grumbles a little.'},{false,'The bridge sings one note. The piano tuner says it is an A, and comes to listen.'},{false,'The wind rose and the bridge began to sing. A cabman stopped his horse, took off his hat and put it on the horse.'}},
song={{false,'The audience laughed in the third act, where the death is. The saucepan bore up best of all.'},{false,'A standing ovation. There were no seats, to be sure.'},{false,'After the last stroke there was a minute of silence. Then the whole house went home and hugged their saucepans.'}},
tree={{false,'The tree blooms in May, like any other. But you talk to it, and it listens.'},{false,'In January a single blossom opened. They guarded it with lanterns.'},{false,'Snow, the moon, and a white tree that smelled of summer. People walked to it all night.'}},
}v.later('op_last:?',221,function()return e,R end)function e.finish(...)return(d.F[8030]or d.cold(8030,function()return c,e,U,cO,A,a,q,D,bd,o,z,a6 end))(...)end
local function dk()local b=e.s;return b.k and not b.fin and not b.turn and k()-(b.did or-99)>=7 end
function e.start(...)return(d.F[8031]or d.cold(8031,function()return d,c,V,e,aS,A,a,z,k,a6 end))(...)end
local function aI(F)return 42+z(a6(F)*0.45)end
local function ds(i,j)local b,F=e.s,bd();b.did=k();b.pr=b.pr+i;if j<0 or b.q<aI(F)then cv(C(j,j<0 and j or aI(F)-b.q))end
K.gainCraft(a.person,F.c[1],1)if b.pr>=100 then b.pr=100;b.turn=k()+1 end
end
function e.work(...)return(d.F[8032]or d.cold(8032,function()return d,l,c,L,e,a,bd,o,z,C,k,cv,dk,a6,ds end))(...)end
function e.fee()return l.part(0.02,6,400)end
local d4={'op_doubt','op_fire','op_rival','op_money'}local function ab(f,as)local b=e.s;if not f.alive then return end
if(b.left or 0)>0 then b.left=b.left-1;f.cash=f.cash+(b.inc or 0)end
local F=bd();if not F or b.fin then return end
if b.auto and dk()and(L.prisonDays or 0)==0 and q.S(a.hero)and f.energy>=45 then f.energy=f.energy-10;ds(4+z(a6(F)/40),o(3)==1 and 1 or 0)end
if b.turn and k()>=b.turn and(b.st==5 and not v.q[1]and q.S(a.hero)and(L.prisonDays or 0)==0 or l.free(14))then
local r=b.st==4 and l.part(0.5,250,20000)or l.part(0.05,15,1500);local i,E=a.Foe.somebody(nil,o(2)==1)local g=b.st==5 and'op_last'or d4[b.st]if l.push(g,{n=i,f=E and true or false,m=A(F.t),v=r,s2=a.dollars(r)})then if b.st<5 then b.st=b.st+1;b.pr=0;b.turn=nil;a.log(c(false,'A life\'s work'),A(F.s[b.st])..'.')end end
end
end
function e.heir()local b=e.s;e.s={inc=b.inc,left=b.left}end
local function cr(...)return(d.F[8033]or d.cold(8033,function()return K,c,V,e,aS,A,a,a6 end))(...)end
local function am(...)return(d.F[8034]or d.cold(8034,function()return d,c,e,cO,A,a,D,bd,z,s,k,cr end))(...)end
l.menu(function()local b,F=e.s,bd()return F and c(false,'A life\'s work: ')..a.lower(A(F.t))..(b.fin and''or' · '..b.st..'/5')or c(false,'A life\'s work: choose'),function()e.say=nil;a.screen='opus'end end)
d.reg('opus',{reset=function()e.s,e.say={},nil end,week_end=ab,extra=function()return{s=e.s}end,setExtra=function(t)e.s,e.say=t.s or{},nil end,screens={opus=am},})
end
do
local a=d.V
local z,C,s,I,D=d.math.fl,d.math.min,d.math.max,d.math.round,d.math.clamp
local c=a.L
local q,L,v,U,K,l,aa=a.World,a.EduLaw,a.Scene,a.Politics,a.Hero,a.Tale,a.Store
local o=v.dice
local function A(r)return c(r[1],r[2])end
local function k()return a.elapsed or 0 end
local V={{id='zero',t={false,'From nothing'},x={false,'Give away every cent and have $3,000 within five years.'},go=function(f)f.cash=0 end,f=function(f,n)if f.cash>=3000 then return true end;if k()-n.d>1826 then return false end end},
{id='pure',t={false,'Clean hands'},x={false,'Twenty years with no trial, no prison and no night work.'},f=function(N,n)if L.legalCase or(L.prisonDays or 0)>0 or(a.Street and a.Street.get().jobs or 0)>n.j then return false end;if k()-n.d>=7305 then return true end end},
{id='home',t={false,'Stay-at-home'},x={false,'Fifteen years without leaving the town you are in now.'},f=function(N,n)if q.S(a.hero)~=n.c then return false end;if k()-n.d>=5479 then return true end end},
{id='road',t={false,'Tumbleweed'},x={false,'See twelve settlements within ten years.'},f=function(N,n)if#a.Know.visitedCityIds()>=C(12,n.n)then return true end;if k()-n.d>3652 then return false end end},
{id='kids',t={false,'A big table'},x={false,'Raise four children.'},f=function(f)if#a.Family.kids>=4 then return true end;if K.age(f)>60 then return false end end},{id='mayor',t={false,'The young mayor'},x={false,'Become mayor before you are thirty-six.'},f=function(f)if U.mayorCid>0 then return true end;if K.age(f)>=36 then return false end end},
{id='free',t={false,'Free as a bird'},x={false,'Twelve years with no boss and no wages.'},f=function(N,n)if a.Jobs.current then return false end;if k()-n.d>=4383 then return true end end},{id='ace',t={false,'A hundred out of a hundred'},x={false,'Bring one craft to a hundred.'},f=function(f)for g,r in pairs(f.crafts or{})do if g~=24 and r>=100 then return true end end;if K.age(f)>70 then return false end end},
{id='rich',t={false,'A quarter of a million'},x={false,'Have $250,000 in your wallet.'},f=function(f)if f.cash>=250000 then return true end end},{id='old',t={false,'The old oak'},x={false,'Live to eighty-five.'},f=function(f)if K.age(f)>=85 then return true end end},
}local e={s={}};a.Dare=e
e.LIST=V
function e.stars()if not e.st then e.st=aa.kept('dares')end;return e.st end
function e.open()return not e.s.k and k()<=90 and#(a.Clan and a.Clan.s.heads or{})==0 end
function e.take(p)local F=V[p];if not e.open()then return false end
return d.tx(function()local i=0;for N,G in ipairs(q.Cities())do if not G.ghost then i=i+1 end end
e.s={k=p,d=k(),c=q.S(a.hero),j=a.Street and a.Street.get().jobs or 0,n=s(3,i-1)}if F.go then F.go(a.person)end
a.log(c(false,'A challenge'),A(F.t)..'. '..A(F.x));return true
end)end
local function fr(...)return(d.F[8035]or d.cold(8035,function()return c,V,e,U,aa,A,a,q end))(...)end
local function bF(as)local b,f=e.s,a.person;if not b.k or b.st or not f.alive then return end
local w=V[b.k].f(f,b);if w==nil then return end
fr(w);if as then as.stopReason=w and c(false,'Challenge met: ')..A(V[b.k].t)or c(false,'The challenge is lost')end
end
e.check=bF
function e.heir()e.s={}end
local function dr(t,u,w,bL)
local ai={}for p=0,10 do local n=-math.pi/2+p*math.pi/5;local j=p%2==0 and w or w*0.42;ai[#ai+1]=t+j*math.cos(n);ai[#ai+1]=u+j*math.sin(n)end
if bL then for g=1,#ai-2,2 do for m=0,3 do local E=m/4;a.line(t+(ai[g]-t)*(1-E),u+(ai[g+1]-u)*(1-E),t+(ai[g+2]-t)*(1-E),u+(ai[g+3]-u)*(1-E))end end
else for g=1,#ai-2,2 do a.line(ai[g],ai[g+1],ai[g+2],ai[g+3])end end
end
local function ew(...)return(d.F[8036]or d.cold(8036,function()return c,V,e,A,a,dr end))(...)end
local dM={mayor={{false,'The town takes off its hat'},{false,'The office is empty, the clock goes on'}},opus={{false,'The thing remains'},{false,'The maker has stepped out for a minute'}},
rich={{false,'The fortune stayed at home'},{false,'There are no pockets there'}},crook={{false,'The whole town sleeps soundly'},{false,'The police sent a wreath'}},star={{false,'Curtain'},{false,'The audience will not leave'}},
poor={{false,'Nothing is left but kind words'},{false,'Gone, with a hole in the pocket'}},plain={{false,'The neighbours noticed the silence'},{false,'The kettle has gone cold'}},
}local dW={mayor={false,'"The potholes were the same, but each was known by name," says the street sweeper.'},opus={false,'"I asked how much was left. A little more, I was told. Twenty years," says a neighbour.'},
rich={false,'"The tips were exact, to the cent. We respected that," says a waiter.'},crook={false,'"My watch came back by post. With a note that it was fast," says the judge.'},
star={false,'"I was at every performance. Even the ones that were just buying bread," says an admirer.'},poor={false,'"I was given the last pie. Only later did I understand it was the last," says a boy.'},
plain={false,'"Every morning we nodded to each other. Today I nodded to the door," says the postman.'},}local ac={};a.Obit=ac
function ac.score(...)return(d.F[8037]or d.cold(8037,function()return K,e,a,D,z,s,C end))(...)end
function ac.came()
local i=1;for N,x in ipairs(a.Know.contacts)do if(x.trust or 0)>=30 then i=i+1 end end
local E=q.S(a.hero)and U.getFame(q.S(a.hero))or 0
return i+#a.Family.kids+(a.Family.p and 1 or 0)+(a.Pal and a.Pal.alive()and 1 or 0)+s(0,E)*4+(a.Foe and a.Foe.e and 1 or 0)end
local d5={{85,{false,'A life they write books about'}},{65,{false,'A great life'}},{45,{false,'A good life'}},{25,{false,'An ordinary life, and those are hard to find'}},{0,{false,'A short draft'}}}
function ac.verdict(i)for N,r in ipairs(d5)do if i>=r[1]then return A(r[2])end end end
local function fV(...)return(d.F[8038]or d.cold(8038,function()return c,A,a end))(...)end
local function am(...)return(d.F[8039]or d.cold(8039,function()return dM,K,c,V,L,e,ac,dW,A,a,q,z,s,dr,fV end))(...)end
l.menu(function()local b=e.s;return b.k and c(false,'Challenge: ')..a.lower(A(V[b.k].t))..(b.st==2 and c(false,' · met')or b.st==1 and c(false,' · lost')or'')or c(false,'Challenges'),a.go('dares')end)
d.reg('obit',{reset=function()e.s,e.st={},nil end,week_end=function(N,as)bF(as)end,extra=function()return{s=e.s}end,setExtra=function(t)e.s=t.s or{}end,deal_cards=function(ag)if e.open()then table.insert(ag,C(#ag+1,3),{c(false,'Challenges: take one for a life'),a.go('dares')})end end,
screens={obit=am,dares=ew},})
end
do
local a=d.V
local z,C,s,I,D=d.math.fl,d.math.min,d.math.max,d.math.round,d.math.clamp
local c=a.L
local q,L,v,U,K,l,ac=a.World,a.EduLaw,a.Scene,a.Politics,a.Hero,a.Tale,a.Odds
local o,R=v.dice,l.page
local function A(r)return c(r[1],r[2])end
local function k()return a.elapsed or 0 end
local e={s={crew={},plan={}}};a.Heist=e
local bo={{false,'The safe-cracker'},{false,'The talker'},{false,'The muscle'},{false,'The driver'}}local bC={{{false,'whistles when scared'}},{{false,'is afraid of the dark'}},{{false,'never without a sandwich'}},{{false,'believes in dreams'}},
{{false,'gets the hiccups'}},{{false,'writes poems on receipts'}},{{false,'feeds every dog'}},{{false,'never lies on Fridays'}},}local ba={{{false,'quietly'},1,3},{{false,'by cunning'},2,5},{{false,'by force'},3,1}}
local V={{id='train',t={false,'The mail train'},x={false,'Once a month it carries the wages of the whole district. The guards play dominoes.'},loot=22000,base=46,gear=400,
a={{false,'The station'},{false,'The safe car'},{false,'The bridge'}}},{id='casino',t={false,'The Fortuna casino'},x={false,'The money is counted in the basement, under the stage. The louder the song, the bigger the take.'},loot=38000,base=40,gear=900,
a={{false,'The hall'},{false,'The basement'},{false,'The back door'}}},{id='museum',t={false,'The Commandant\'s Tear'},x={false,'A diamond the size of a pigeon\'s egg under glass, six watchmen and one very attentive cat.'},loot=60000,base=33,gear=1500,
a={{false,'The roof'},{false,'The diamond room'},{false,'The cat'}}},{id='mint',t={false,'The mint'},x={false,'They make money there. Literally. Nobody has ever left with a sack, and everybody remembers why.'},loot=130000,base=22,gear=3500,
a={{false,'The gatehouse'},{false,'The press room'},{false,'The wall'}}},}e.LIST,e.ROLE,e.WAY,e.QUIRK=V,bo,ba,bC
local function c6(f,i)f.health=s(6,f.health-i)end
local function ak()return V[e.s.k or 0]end
local function bk(G)return C(q.Cities()[G]and q.Cities()[G].class or 1,5)end
function e.able()return K.age(a.person)>=18 and k()-(e.s.last or-9999)>=1800 end
function e.close(fd)local b=e.s;e.s={open=b.open,n=b.n,last=fd and k()or b.last,due=b.due,crew={},plan={}}end
function e.chance(...)return(d.F[8040]or d.cold(8040,function()return e,ac,ba,ak end))(...)end
local dK={{{false,'The lock sighed and opened. The watchman said "thank you" in his sleep.'},{false,'You went through so quietly that later you doubted you had been there.'},{false,'Not a sound. Only somebody\'s stomach, in time with the clock.'}},
{{false,'They took you for inspectors and complained about the boss. You promised to look into it.'},{false,'In five minutes the guard was holding the door for you and showing pictures of his children.'},{false,'"Are you from Simon?" "We are." Nobody knows who Simon is, but he was a great help.'}},
{{false,'The door came out with its frame. The guards looked at it and decided not to interfere.'},{false,'It took nine seconds. Eight of them went on finding the light switch.'},{false,'Three were tied up with their own scarves. One asked for it tighter: warmer that way.'}},
}local dz={{{false,'Quiet it was not: a bucket fell. It fell for a long time, down every step.'},{false,'The pick broke. You opened the door by the handle: it was not locked. But they heard.'}},
{{false,'"Simon died last year," said the guard, and reached for the bell.'},{false,'The pass turned out to be a bathhouse ticket. They let you through, but remembered you.'}},
{{false,'The wall was stronger. It rang like a bell for about three minutes.'},{false,'You won, but very loudly. In the house next door they lit the lamps and applauded.'}},
}local function a0(p,O)return function()local b=e.s;if not ak()then return{false,'The night is already over.'}end
local ae=o(100)<=e.chance(p,O);local co=b.crew[ba[O][2]]local aH=A(ae and dK[O][o(3)]or dz[O][o(2)])if ae then b.won=(b.won or 0)+1 else b.al=(b.al or 0)+(O==3 and 2 or 1);if co and o(2)==1 then aH=aH..' '..co.n..': '..A(bC[co.q][1])..'.'end end
b.act=p+1
if p<3 then e.next('he_'..ak().id..(p+1))elseif(b.al or 0)>=1 then e.next('he_run')else e.next('he_split')end
return aH
end end
local function fY(p,n,H,x,ch)return{{n,a0(p,1),ch},{H,a0(p,2),ch},{x,a0(p,3),ch}}end
local dJ={stress=4,energy=-5}
v.later('he_train1:? he_train2:? he_train3:? he_casino1:? he_casino2:? he_casino3:? he_museum1:? he_museum2:? he_museum3:? he_mint1:? he_mint2:? he_mint3:?',222,function()return dJ,R,fY end)
local function cY(f)local b=e.s;local F=ak()or V[1]l.case({false,'The heist of the century'},500,({1300,1700,2000,2900})[b.k or 1]);if L.legalCase then L.legalCase.dueDay=k()+4 end
f.stress=C(100,(f.stress or 0)+25);a.Past.add(c(false,'The great heist failed: ')..A(F.t)..'.',true);e.close(true)
end
local function e9(aL,aU,cT)return function(f)local b=e.s;if not ak()then return{false,'The chase left without you.'}end
local bI=b.crew[4];local i=D(aL+ac.s(3)*2+ac.s(2)*2+(bI and bI.s*4 or 0)-(b.al or 1)*8-(b.k or 1)*4,8,85)
if o(100)<=i then b.keep=aU;e.next('he_split');return bI and c(false,'The sirens fell behind at the river. At the wheel: ')..bI.n..c(false,'; it was much like flying.')or{false,'You ran so fast that you overtook your own shadow.'}end
if cT then c6(f,cT)end
cY(f);return{false,'Lights on every side. The detective said "Beautiful", and asked for your hands. There will be a trial.'}end end
v.later('he_run:?',223,function()return c,V,e,ac,a,q,cY,o,z,e9,k,R end)
function e.take()local b,F=e.s,ak();return F and I(F.loot*(0.4+0.2*(b.won or 0))*(b.keep or 1)/100)*100 or 0 end
local function bs(...)return(d.F[8041]or d.cold(8041,function()return c,V,e,ac,A,a,q,o,z,C,k,ak end))(...)end
v.later('he_split:? he_loud:? he_cop:? he_back:? he_rage:? he_call:?',224,function()return l,c,e,ac,a,o,bs,z,c6,C,k,R end)
function e.next(g)local b=e.s;b.at=g;b.atd=k();return e.show()end
function e.show()local b=e.s;local n={c=q.S(a.hero)or b.cid or 1}if b.at=='he_split'then n.v=e.take();n.m,n.s2=a.dollars(n.v),tostring(b.cut or 40)end
if v.push(b.at,n)then b.at=nil;a.screen='scene';return true end
end
local function ah()local b=e.s;if(L.prisonDays or 0)>0 or q.S(a.hero)~=b.cid then a.err=c(false,'You have to be in the town of ')..q.title(q.Cities()[b.cid or 1])..'.';return false end;return true end
function e.start(...)return(d.F[8042]or d.cold(8042,function()return d,c,V,L,e,A,a,q,o,k,bk end))(...)end
function e.cut(i)e.s.cut=D((e.s.cut or 40)+i,10,80)end
function e.hire(...)return(d.F[8043]or d.cold(8043,function()return d,c,e,ac,bC,A,a,D,o,z,ah,k end))(...)end
function e.fire(w)local b=e.s;if b.crew[w]then d.tx(function()e.say=b.crew[w].n..c(false,' leaves and promises to keep quiet.');b.crew[w]=nil;return true end)end end
function e.scout(...)return(d.F[8044]or d.cold(8044,function()return d,c,e,ac,A,a,q,o,z,ah,s,C,k end))(...)end
function e.way(p)local b=e.s;b.plan[p]=(b.plan[p]or 0)%3+1 end
function e.ready()local b=e.s;local i=0;for N in pairs(b.crew)do i=i+1 end;return b.k and i>=3 and b.plan[1]and b.plan[2]and b.plan[3]and true or false,i end
function e.go(...)return(d.F[8045]or d.cold(8045,function()return d,l,c,e,a,ah,ak end))(...)end
local function ab(f)local b=e.s;if not f.alive then return end
if b.at and not v.q[1]and q.S(a.hero)and(L.prisonDays or 0)==0 then e.show();return end
if b.k and(b.act or 0)>0 and not b.at and not v.q[1]then e.close(true);return end
local h=b.due;if h and k()>=h.d and(l.free(10))then if l.push(h.k,{n=h.n,f=h.f,v=h.v,m=a.dollars(h.v)})then b.due=nil;b.who=h.n end;return end
if b.k and k()-b.since>540 then a.log(c(false,'Big work'),c(false,'You waited too long, and the crew broke up.'));e.close();return end
local aO=a.Street and a.Street.get()if not b.open and not b.asked and K.age(f)>=20 and f.cash>=300 and l.free(40)and o(((aO and aO.jobs or 0)>=3)and 12 or 160)==1 then b.asked=1;local i,E=a.Foe.somebody(nil,o(2)==1);l.push('he_call',{n=i,f=E and true or false})end
end
function e.heir()e.s={crew={},plan={}}end
local function ca(...)return(d.F[8046]or d.cold(8046,function()return c,V,e,A,a end))(...)end
local function am(...)return(d.F[8047]or d.cold(8047,function()return c,e,bC,bo,A,a,q,ba,ca,z,ak end))(...)end
d.reg('heist',{reset=function()e.s,e.say={crew={},plan={}},nil end,week_end=ab,extra=function()return{s=e.s}end,setExtra=function(t)local b=t.s or{};b.crew,b.plan=b.crew or{},b.plan or{};e.s,e.say=b,nil end,
deal_cards=function(ag)local b=e.s;local aO=a.Street and a.Street.get()if b.k or b.open or aO and(aO.jobs or 0)>=5 then ag[#ag+1]={b.k and c(false,'Big work: ')..a.lower(A(ak().t))or c(false,'Big work'),function()e.say=nil;a.screen='heist'end}end end,
screens={heist=am},})
end
do
local a=d.V
local z,C,s,I,D=d.math.fl,d.math.min,d.math.max,d.math.round,d.math.clamp
local c=a.L
local q,L,v,U,K,l,ac=a.World,a.EduLaw,a.Scene,a.Politics,a.Hero,a.Tale,a.Odds
local o,R=v.dice,l.page
local function A(r)return c(r[1],r[2])end
local function k()return a.elapsed or 0 end
local e={s={done={}}};a.Riddle=e
local aJ={{id='bell',t={false,'The bell is gone'},x={false,'In the night a bell weighing half a ton vanished from the tower. Nobody heard a thing, which is what hurts most.'},
p={{false,'The belfry'},{false,'The rope'},{false,'Tracks in the yard'},{false,'The bell-ringer'},{false,'The night baker'}},e={false,'{n}: "It woke me for forty years. I wanted to sleep in, once." The bell was found in a haystack, also asleep.'}},
{id='statue',t={false,'The statue has left'},x={false,'On the square there is an empty pedestal and a note: "Out. Back by lunch." Lunch was yesterday.'},p={{false,'The pedestal'},{false,'The note'},{false,'A cart in the bushes'},{false,'The flower seller'},{false,'The pigeon keeper'}},
e={false,'{n}: "I only meant to wash him. A hundred years in the dirt, and people looking." The statue was sitting in the bathhouse, clean and pink.'}},
{id='pies',t={false,'The night pie-eater'},x={false,'Every night pies vanish from the window sills. A clean plate is left, and a coin, always a cent short.'},
p={{false,'The sill'},{false,'The clean plate'},{false,'Crumbs to the fence'},{false,'The pie widow'},{false,'The boy in the tree'}},e={false,'{n}: "At home they put me on cabbage." Everybody wept, and a pie was put on the sill. A cabbage one.'}},
{id='mill',t={false,'The ghost of the mill'},x={false,'At night there is a light in the old mill and somebody sings bass. The miller has been dead for twenty years, and he was a tenor.'},
p={{false,'The millstones'},{false,'A candle end'},{false,'Flour on the floor'},{false,'The dam keeper'},{false,'The angler'}},e={false,'{n}: "They will not let me sing at home." Next week the whole town came to the mill with stools. There were not enough tickets.'}},
{id='post',t={false,'Letters with no stamps'},x={false,'The whole town is getting unsigned letters: "You are a good person." People are in a panic. Three have already confessed to being good.'},
p={{false,'The handwriting'},{false,'The envelope'},{false,'The letter box'},{false,'The postman'},{false,'The chemist'}},e={false,'{n}: "Nobody ever wrote to me, so I began myself." Next day the post brought {n} a sack of letters. With no stamps.'}},
{id='goat',t={false,'A goat on the council'},x={false,'The election was won by a goat called Margaret. A hundred and twelve votes are in one hand. The goat is already asking for an office.'},
p={{false,'The ballots'},{false,'The ballot box'},{false,'The inkwell'},{false,'The election clerk'},{false,'Margaret herself'}},e={false,'{n}: "At least she makes no promises." The council conferred and left the goat a voice, an advisory one. The roads were mended within a week.'}},
}local bX={{{false,'left-handed'},{false,'right-handed'},{false,'The knot and the scratches were made by a left hand.'},{false,'The knot was pulled tight by a right hand, like everybody\'s.'},{false,'"The left hand it was, I saw it!"'},{false,'"It was the right hand that waved, for sure."'}},
{{false,'tall'},{false,'short'},{false,'Marks at a height no short person could reach.'},{false,'Everything was touched low, close to the ground.'},{false,'"A huge shadow, up to the lamp!"'},{false,'"A tiny figure, I took it for a child."'}},
{{false,'smokes a pipe'},{false,'does not smoke'},{false,'Ash, warm and smelling of cherry.'},{false,'No ash, no smell of smoke, but a mint wrapper.'},{false,'"There was a smell of smoke, a nice one."'},{false,'"No smoke at all. I have a nose, you know."'}},
{{false,'walks with a limp'},{false,'walks evenly'},{false,'One footprint is deeper than the other.'},{false,'The footprints are even, as if along a ruler.'},{false,'"The steps went: tap, shuffle. Tap, shuffle."'},{false,'"The walk was light and even, with a skip in it."'}},
{{false,'in a yellow scarf'},{false,'in a grey coat'},{false,'A yellow thread on a nail.'},{false,'A grey thread on a nail, from a coat.'},{false,'"The scarf was like a lantern."'},{false,'"A grey figure, lost in the night."'}},
{{false,'cannot stand dogs'},{false,'loves dogs'},{false,'The dog was shut in the shed, with a bone thrown from afar.'},{false,'The dog did not bark; its belly has been scratched.'},{false,'"They went three yards round to avoid my dog."'},{false,'"My dog was wagging its tail. The traitor."'}},
}e.CASES,e.ATTR=aJ,bX
local bo={{false,'the chemist\'s'},{false,'the school'},{false,'the bathhouse'},{false,'the undertaker\'s'},{false,'the band'},{false,'the tax office'},{false,'a retired circus act'},{false,'the pawnshop'},{false,'the choir'},{false,'the beehives'}}
local bY={{false,'"Better ask the neighbours. The things they will tell you about me!"'},{false,'"I was asleep that night. The pillow will confirm it."'},{false,'"Me? Never. And how much does one get for it?"'},{false,'"You ask well. Tea?"'},{false,'"If you find out who it was, shake their hand. I mean, arrest them."'}}
v.later('rd_call:?',225,function()return e,k,R end)function e.fits(p,bg)local b=e.s;local j=b.who[p];local bP=0
for g,x in ipairs(b.cl)do if not bg or x[3]then if j.a[x[1]]~=x[2]then if g<=3 then return false end;bP=bP+1 end end end
return bP<=1 and(bg or bP==1)end
function e.open(...)return(d.F[8048]or d.cold(8048,function()return aJ,bY,c,e,bo,A,a,q,o,k end))(...)end
local function ah()if(L.prisonDays or 0)>0 or q.S(a.hero)~=e.s.c then a.err=c(false,'That is in another town: ')..q.title(q.Cities()[e.s.c or 1])..'.';return false end;return true end
function e.talk(p)local b=e.s;local j=b.k and b.who[p];if not j or not ah()or(j.met or 0)>=2 or not a.Week.spend(30)then return false end
return d.tx(function()j.met=(j.met or 0)+(ac.s(5)>=7 and 2 or 1);j.met=C(2,j.met);b.say=j.n..': '..v.say(bY[(j.h+j.met)%#bY+1],j);return true end)
end
function e.look(p)local b=e.s;local x=b.k and b.cl[p];if not x or x[3]or not ah()or not a.Week.spend(45)then return false end
return d.tx(function()x[3]=1;b.say=nil;return true end)end
function e.clue(p)local x=e.s.cl[p];return A(bX[e.s.at[x[1]]][(p<=3 and 3 or 5)+1-x[2]])end
function e.trait(j,m)return A(bX[e.s.at[m]][2-j.a[m]])end
function e.accuse(...)return(d.F[8049]or d.cold(8049,function()return d,aJ,c,e,ac,U,v,A,a,q,o,ah,C,k end))(...)end
local function ab(f)local b=e.s;if not f.alive then return end
if b.k and k()>b.by then b.done[aJ[b.k].id]=1;b.last=k();a.log(c(false,'A mystery'),c(false,'Time ran out, the trail is cold: ')..a.lower(A(aJ[b.k].t))..'.');b.k,b.fin=nil,nil;return end
if b.k or k()<90 or k()-(b.last or-999)<300 or not l.free(24)or o(14)>1 then return end
local y={};for p,x in ipairs(aJ)do if not b.done[x.id]then y[#y+1]=p end end
if y[1]then local g=y[o(#y)];b.last=k();l.push('rd_call',{k=g,m=A(aJ[g].t)})end
end
function e.heir()local b=e.s;if not b.k then b.done,b.fin={},nil end end
local function am(...)return(d.F[8050]or d.cold(8050,function()return aJ,c,e,bo,A,a,q,s,k end))(...)end
d.reg('riddle',{reset=function()e.s={done={}}end,week_end=ab,
extra=function()return{s=e.s}end,setExtra=function(t)local b=t.s or{};b.done=b.done or{};e.s=b end,deal_cards=function(ag)local b=e.s;if b.k then ag[#ag+1]={c(false,'A mystery: ')..a.lower(A(aJ[b.k].t)),function()a.filter=1;a.screen='riddle'end}end end,
screens={riddle=am},})
end
do
local a=d.V
local z,C,s,I,D=d.math.fl,d.math.min,d.math.max,d.math.round,d.math.clamp
local c=a.L
local q,L,v,U,K,l,ac,bx=a.World,a.EduLaw,a.Scene,a.Politics,a.Hero,a.Tale,a.Odds,a.Events
local o,R=v.dice,l.page
local function A(r)return c(r[1],r[2])end
local function k()return a.elapsed or 0 end
local e={s={done={}}};a.Era=e
local V={{id='steam',y=1900,t={false,'The age of steam'},r={{false,'Food is 10% cheaper'},{false,'The police go on foot: caught less by 4'},{false,'Everybody coughs: nerves are strong'}},food=0.9,pts={caught=-4}},
{id='jazz',y=1920,t={false,'Jazz and the dry law'},r={{false,'Shadow firms bring in half as much again'},{false,'Ordinary trade +8%'},{false,'The police are fiercer: caught more by 4'}},econ=4,biz=1.08,dark=1.5,pts={caught=4,talk=2},wk={mood=1}},
{id='bust',y=1930,t={false,'The great crash'},r={{false,'Trade -12%, towns grow poor'},{false,'Goods are 15% cheaper'},{false,'More robberies in the streets'}},econ=-8,goods=0.85,biz=0.88,pts={prey=15,scare=2}},
{id='ration',y=1939,t={false,'Ration cards and blackout'},r={{false,'Food is 30% dearer, goods 15%'},{false,'It is dark: stealth +6'},{false,'Strangers are trusted less: persuading -3'}},econ=-4,food=1.3,goods=1.15,dark=1.3,pts={sneak=6,talk=-3},wk={stress=1}},
{id='build',y=1946,t={false,'The great rebuilding'},r={{false,'Towns grow, trade +10%'},{false,'People are kinder: persuading +4'},{false,'Fewer attacks'}},econ=7,biz=1.1,pts={talk=4,prey=-10}},
{id='space',y=1958,t={false,'Everybody looks up'},r={{false,'The mood rises by itself'},{false,'Trade +6%'},{false,'The police have radios: caught more by 3'}},econ=5,biz=1.06,pts={caught=3},wk={mood=1}},
{id='queue',y=1973,t={false,'The time of queues'},r={{false,'Goods are 20% dearer'},{false,'Trade -6%, shadow trade +25%'},{false,'It is all about whom you know: persuading +5'}},econ=-4,goods=1.2,biz=0.94,dark=1.25,pts={talk=5},wk={stress=1}},
{id='boom',y=1983,t={false,'Shoulder pads and money'},r={{false,'Trade +15%'},{false,'Goods are 10% dearer'},{false,'Threats +4: people talk like that now'}},econ=6,goods=1.1,biz=1.15,pts={scare=4},wk={stress=1}},
{id='net',y=1996,t={false,'The wired world'},r={{false,'Cameras on poles: caught more by 7, stealth -5'},{false,'Goods are 10% cheaper'},{false,'Fewer attacks, more boredom'}},econ=3,goods=0.9,pts={caught=7,sneak=-5,prey=-15}},
}e.LIST=V
function e.no(u)local i=1;for p,h in ipairs(V)do if(u or a.year)>=h.y then i=p end end;return i end
function e.now()return V[e.no()]end
local fx,ef=bx.priceMult,bx.bizMult
function bx.priceMult(G,aF)local h=e.now();return fx(G,aF)*(aF==1 and(h.food or 1)or aF~=2 and(h.goods or 1)or 1)end
function bx.bizMult(E)local h=e.now();return ef(E)*(E.illegal and(h.dark or 1)or not E.illegal and(h.biz or 1)or 1)end
a.Temper.more[#a.Temper.more+1]=function(aY)local h=e.now().pts;return h and h[aY]or 0 end
local cM={steam={{false,'The world hums and smells of coal. Everything has been invented, say the papers; it only remains to wipe the windows. At the station a lady asks whether the speed will blow off her hat.'}},
jazz={{false,'Wine has been banned, and everybody has started to drink it. Behind a door marked "Coffins" a trumpet is playing. Dresses are shorter, nights are longer.'}},
bust={{false,'On Tuesday everybody was rich. On Wednesday a stockbroker asked you for an apple. He had something to sit on: a sack of shares.'}},
ration={{false,'Windows are crossed with tape, the lamps are out. Bread is rationed, and jokes are served in small portions too. Neighbours who have not spoken for ten years are sharing potatoes.'}},
build={{false,'Scaffolding, mortar and whistling everywhere. A bricklayer gives every brick a name. "This is Zoe. She will hold the window."'}},
space={{false,'A little star beeps on the radio, and the whole street stands on the roofs with binoculars. The sweeper says somebody will have to clean up there, too.'}},
queue={{false,'The queue goes round the corner. In front they do not know what is being sold; behind they do not know it has run out. In the middle two people got married.'}},
boom={{false,'Everybody talks on a telephone the size of an iron. A neighbour has bought a pager and waits for it to beep. It does not. The neighbour is happy.'}},
net={{false,'You can write to somebody at the other end of the world. You wrote: "Hello." The answer came in a second: "Who is this?" It made you think.'}},
}local function ff(n,H,x)return{{{false,'Put on your best and go out'},n,{mood=8,fame=1}},{{false,'Sit it out at home, with tea'},H,{stress=-10}},x}end
v.later('er_steam:? er_jazz:? er_bust:? er_ration:? er_build:? er_space:? er_queue:? er_boom:? er_net:?',226,function()return V,cM,ff,R end)
local cI={steam={45,2.5},jazz={55,2},bust={35,4},ration={60,1.8},build={70,1.6},space={45,2.5},queue={60,1.8},boom={40,3},net={30,5}}local function fy(aF)return function(f,n)local i=n.v or 50;if e.s.lend then return{false,'You have already put money into one wonder. The second can wait.'}end;if l.need(f,i)then return false end;f.cash=f.cash-i;e.s.lend={v=i,d=k()+200+o(300),e=aF};return{false,'They gave you a receipt with a flourish. The flourish cost more than the paper. Expect news in half a year or a year.'}end end
v.later('ea_steam:? ea_jazz:? ea_bust:? ea_ration:? ea_build:? ea_space:? ea_queue:? ea_boom:? ea_net:? er_pay:? er_lost:?',227,function()return K,l,c,ac,a,o,z,R,fy end)
local function ab(f)local b=e.s;if not f.alive then return end
local g=e.no();local h=V[g]if h.wk and(L.prisonDays or 0)==0 and o(2)==1 then for E,i in pairs(h.wk)do f[E]=D((f[E]or 50)+i,0,100)end end
local y=b.lend
if y and k()>=y.d and l.free(0)then
local x=cI[y.e]or cI.jazz;local bU=o(100)<=x[1];local r=bU and I(y.v*x[2])or y.v
if l.push(bU and'er_pay'or'er_lost',{v=r,m=a.dollars(r),s2=A(v.defs['ea_'..y.e].t)})then b.lend=nil end;return
end
if b.e~=g then if not b.e and a.year>h.y+2 and k()<400 and o(6)>1 then return end;if l.free(7)then if l.push('er_'..h.id,{})then b.e,b.ed=g,k();a.Past.add(c(false,'A new age: ')..A(h.t)..'.')end end;return end
if not b.done[h.id]and not b.lend and k()-(b.ed or 0)>240 and l.free(30)and o(30)==1 then
local i=l.part(0.12,15,8000);if l.push('ea_'..h.id,{v=i,m=a.dollars(i)})then b.done[h.id]=1 end
end
end
function e.heir()e.s.lend=nil end
local function am(...)return(d.F[8051]or d.cold(8051,function()return c,V,e,cM,A,a end))(...)end
l.menu(function()return c(false,'The times: ')..a.lower(A(e.now().t)),a.go('era')end)d.reg('era',{reset=function()e.s={done={}}end,week_end=ab,city_mod=function(G)local h=e.now();if h.econ then G.econMod=(G.econMod or 0)+h.econ end end,
extra=function()return{s=e.s}end,setExtra=function(t)local b=t.s or{};b.done=b.done or{};e.s=b end,screens={era=am},})
end
do
local a=d.V
local z,C,s,I,D=d.math.fl,d.math.min,d.math.max,d.math.round,d.math.clamp
local c=a.L
local q,aj,v,K,Z,dO,l,W=a.World,a.Civic,a.Scene,a.Hero,a.Know,a.Items,a.Tale,a.Family
local o,R=v.dice,l.page
local function A(r)return c(r[1],r[2])end
local function k()return a.elapsed or 0 end
local Q={s={}};a.Kin=Q
local function cj(b)local T=7;for p=1,#b do T=(T*31+b:byte(p))%100003 end;return T end
local dB={'brave','kind','merry','lone','risk','work'}local dC={brave={false,'fears nothing'},kind={false,'pities everyone, geese included'},merry={false,'makes even the teacher laugh'},lone={false,'plays best in silence'},risk={false,'bets on everything, lunch included'},work={false,'will not get up until it is done'}}
function Q.mate(j)local T,_=cj(j.n),{}for m=1,6 do _[m]=3+z(T/(m*13+5))%6 end
return _
end
function Q.fit(g)if not g.st then
local n,H=a.person.stats or{},W.p and Q.mate(W.p)local T=cj(g.n)+z(g.b or 0)%997
g.st={}for m=1,6 do g.st[m]=D(I(((n[m]or 5)+(H and H[m]or 3+z(T/(m*7+2))%5))/4+2)+z(T/(m*5+3))%4-1,2,8)end
g.ch=dB[T%6+1]end
g.up=g.up or{0,0,0,0,0,0}return g
end
function Q.lift(g,m)Q.fit(g);if g.st[m]<9 and(g.up[m]or 0)<3 then g.st[m],g.up[m]=g.st[m]+1,(g.up[m]or 0)+1;return true end end
function Q.trait(g)Q.fit(g);return A(dC[g.ch])end
local dV={{false,'helper'},{false,'skilled hand'},{false,'chief'},{false,'person of weight'}}
function Q.job(g)Q.fit(g);return K.craftName(g.craft or({4,2,5,11,9,14})[Q.best(g)])..', '..A(dV[g.r or 1])end
function Q.best(g)local H=1;for m=2,6 do if g.st[m]>g.st[H]then H=m end end;return H end
local function av(i)return s(1,I(i*aj.here()))end
Q.cost1=av
Q.PRICE={nan=9,priv=14,board=24,tut=8,uni=180,dear=1900,gift=6000}local function dd()for N,g in ipairs(W.kids)do if not g.away and W.kidAge(g)<12 then return true end end end
function Q.cost()local x,B=0,Q.PRICE
if Q.s.nan then x=x+av(B.nan)end
for N,g in ipairs(W.kids)do x=x+(g.sch==2 and av(B.priv)or g.sch==3 and av(B.board)or 0)+(g.tut and av(B.tut)or 0)end
return x
end
local aL=W.weekCost
function W.weekCost()local x=aL();return(x>0 and s(1,I(x*aj.here()))or 0)+Q.cost()end
local function aH(g,b)a.err=g.n..': '..b end
function Q.hire(...)return(d.F[8052]or d.cold(8052,function()return d,l,c,Q,a,av,dd,k end))(...)end
function Q.school(...)return(d.F[8053]or d.cold(8053,function()return d,W,l,c,Q,a,av,s,aH end))(...)end
function Q.tutor(g)local n=W.kidAge(g)if not g.tut and(n<6 or n>18 or g.away)then aH(g,c(false,'a tutor is for ages six to eighteen.'));return false end
if not g.tut and l.need(a.person,av(Q.PRICE.tut)*2)then return false end
d.tx(function()g.tut=not g.tut and 1 or nil end)aH(g,g.tut and c(false,'the tutor is strict and eats the biscuits.')or c(false,'the tutor is gone, the biscuits are safe.'));return true
end
function Q.canUni(g)local n=W.kidAge(g);return n>=17 and n<=27 and(g.edu or 1)>=2 and(g.edu or 1)<4 and not g.uni end
function Q.study(...)return(d.F[8054]or d.cold(8054,function()return d,l,c,Q,a,av,C,aH end))(...)end
function Q.give(g)local f=a.person;local i=l.part(0.1,10,50000)if(g.gift or-99)>k()-60 then aH(g,c(false,'there was money not long ago. You will spoil them.'));return false end
if l.need(f,i)then return false end
d.tx(function()f.cash=f.cash-i;g.cash=(g.cash or 0)+i;g.gift=k();g.bond=C(100,g.bond+7)end)aH(g,c(false,'the money has arrived, ')..a.dollars(i)..c(false,'. It stays in the family.'));return true
end
local function bN(n)return W.kids[n.k or 0]or{n=n.n or'?',bond=50,st={5,5,5,5,5,5}}end
local function aG(n,i)local g=bN(n);g.bond=D((g.bond or 50)+i,0,100)end
local function ay(f,i)if l.need(f,i)then return false end;f.cash=f.cash-i;return true end
v.later('kn_nan:? kn_spoon:? kn_snob:? kn_night:? kn_gift:? kn_fight:? kn_talk:? kn_wed:? kn_grand:? kn_loan:? kn_firm:? kn_proud:? kn_share:?',228,function()return l,Z,c,Q,a,q,o,z,bN,s,C,aG,R,ay end)
v.later('kn_widow:? kn_far:?',229,function()return a,R end)
local function ar(g,p,aw)local j=W.kids[p];local n={n=j.n,f=j.f and true or false,k=p}for t,r in pairs(aw or{})do n[t]=r end
if n.v then n.m=a.dollars(n.v)end
if l.push(g,n)then Q.s.last=g;return true end
end
local dX={70,200,620,2200}local function cG(...)return(d.F[8055]or d.cold(8055,function()return W,c,Q,dX,a,o,s,C,k,I end))(...)end
local function ab(f)if not f.alive then return end
local b=Q.s
if b.nan and not dd()then b.nan=nil;a.log(c(false,'Family'),c(false,'The nanny looked at the children, said "done" and left.'))end
for N,g in ipairs(W.kids)do
if g.sch and(W.kidAge(g)>17 or g.away)then g.sch=nil end
if g.tut and(W.kidAge(g)>18 or g.away)then g.tut=nil end
if b.nan and not g.away and g.bond<45 then g.bond=g.bond+1 end
end
if Q.cost()>0 and f.cash<1 then b.bad=(b.bad or 0)+1 else b.bad=nil end
if(b.bad or 0)>=3 then b.bad,b.nan=nil,nil;for N,g in ipairs(W.kids)do g.sch,g.tut=nil,nil end;a.log(c(false,'Family'),c(false,'There is no money for the nanny and the school. The children came home together with the bills.'))end
if b.share then local j=b.share;if l.push('kn_share',{n=j.n,f=j.f and true or false,v=s(5,z(f.cash/j.d)),m=a.dollars(s(5,z(f.cash/j.d)))})then b.share=nil end;return end
if b.hello then local j=b.hello;if l.push(j[1],{s2=j[2]})then b.hello=nil end;return end
if#W.kids==0 or not l.free(18)then return end
if b.due then local j=b.due;b.due=nil;if W.kids[j[2]]then local r=j[1]=='kn_wed'and l.part(0.08,25,20000)or l.part(0.04,15,10000);ar(j[1],j[2],{s2=j[3],v=r})end;return end
if k()<(b.next or 0)or o(3)>1 then return end
local al={}local function M(g,p,aw)if g~=b.last then al[#al+1]={g,p,aw}end end
for p,g in ipairs(W.kids)do
Q.fit(g);local n=W.kidAge(g)if b.nan and n>=3 and n<12 and not g.away then M('kn_nan',p);if n<9 then M('kn_spoon',p)end end
if g.sch==2 then M('kn_snob',p,{v=av(26)})elseif g.sch==3 then M('kn_night',p)end
if n>=8 and n<=16 and not g.away then M('kn_gift',p,{v=av(20)});M('kn_fight',p);M('kn_talk',p)end
if n>=20 and g.away and not g.uni then
if f.cash>=60 then M('kn_loan',p,{v=l.part(0.12,20,30000)})end
if n>=23 and f.cash>=200 and a.Stake.room()and not g.firm then M('kn_firm',p,{v=l.part(0.3,100,60000)})end
if(g.r or 1)>=3 then M('kn_proud',p)end
end
end
local h=al[1]and al[o(#al)]if h and ar(h[1],h[2],h[3])then b.next=k()+70+o(90);if h[1]=='kn_firm'then W.kids[h[2]].firm=1 end end
end
function W.next()local _=W.heirs()local j=W.p;if j and j.st>=2 and a.year-j.by<82 then _[#_+1]='sp'end
if#_==0 then _[1]='far'end
return _
end
local function cc(ax)local T=cj(ax.name)+a.year;local E=T%2==0
return{n=W.freeName(E,T%8+1),f=E,age=18+T%12,st=Q.mate({n=ax.name..T}),craft=T%20+1}end
Q.distant=cc
function W.continueAs(...)return(d.F[8056]or d.cold(8056,function()return d,W,dO,Z,c,Q,v,a,q,D,o,cc,z,s,C,k end))(...)end
local dF={{false,'taught at home'},{false,'goes to school'},{false,'college'},{false,'university'}}local dL={{false,'no school'},{false,'school'},{false,'college'},{false,'university'}}
function Q.learning(g)if g.uni then return g.uni.k==2 and c(false,'a dear university, until ')..g.uni.y or c(false,'university, until ')..g.uni.y end
if g.sch then return g.sch==2 and c(false,'a private school')or c(false,'a boarding school')end
return A((g.away or W.kidAge(g)>=18)and dL[g.edu or 1]or dF[g.edu or 1])end
local function fK(g,u)local fo=K.statNames()for m=1,6 do
local t,bV=16+(m-1)%2*232,u+z((m-1)/2)*26
a.text(t,bV,fo[m],136,16);a.box(t+138,bV+5,62,10);a.ink(t+140,bV+7,z(58*g.st[m]/10),6);a.bold(t+206,bV,tostring(g.st[m]),20,16)
end
return u+84
end
local function bM()local f=a.person;return f.housing~='none'and f.homeCid==q.S(a.hero)end
local function eI(...)return(d.F[8057]or d.cold(8057,function()return d,W,K,l,c,Q,a,D,o,z,bM,s,C,k,fK end))(...)end
local function cr(t,u,O,fp,n,H,an)a.btn(t,u,O,66,'',an);a.text(t+6,u+10,n,O-12,18,true);a.text(t+6,u+36,H,O-12,16,true);if fp then a.box(t+4,u+4,O-8,58);a.box(t+5,u+5,O-10,56)end end
local function eU(...)return(d.F[8058]or d.cold(8058,function()return W,c,Q,a,av,cr end))(...)end
local function ez(...)return(d.F[8059]or d.cold(8059,function()return W,K,c,Q,a,cc end))(...)end
d.reg('kin',{reset=function()Q.s={}end,week_end=ab,year_end=function()for p,g in ipairs(W.kids)do cG(g,p)end end,extra=function()return{s=Q.s}end,setExtra=function(t)Q.s=t.s or{}end,
screens={kid=eI,upbring=eU,heir=ez},})
end
do
local a=d.V
local z,C,s,I,D=d.math.fl,d.math.min,d.math.max,d.math.round,d.math.clamp
local c=a.L
local q,aj,v,Z,l=a.World,a.Civic,a.Scene,a.Know,a.Tale
local o,R=v.dice,l.page
local function A(r)return c(r[1],r[2])end
local function k()return a.elapsed or 0 end
local af={s={run=0}};a.Feast=af
local b4={[1]={{false,'Bread and tea'},{false,'Cheap. After a month your health begins to go.'}},[2]={{false,'Frugal'},{false,'Porridge, cabbage, porridge. Enough if you carry no sacks.'}},
[4]={{false,'Hearty'},{false,'Soup, bread and butter, a pie on Sundays.'}},[7]={{false,'Plentiful'},{false,'Meat every day and a second helping. A better mood.'}},
[15]={{false,'Refined'},{false,'A tablecloth and three forks. Calmer nerves, and people talk.'}},[40]={{false,'Your own cook'},{false,'The cook shouts in French. Guests, fame and, in the end, gout.'}},
}local dE={[1]={{false,'Willow-herb tea and a crust. The crust was a present.'},{false,'A stale roll and tea that remembers yesterday.'},{false,'Tea from a machine and a view of somebody else\'s dinner.'}},
[2]={{false,'Potatoes from your own patch. The patch is the neighbour\'s.'},{false,'Porridge; upstairs it smells of cutlets.'},{false,'Soup of the day. They do not say which day.'}},
[4]={{false,'Eggs, milk, a cabbage pie. The cow is called Lucy.'},{false,'Beetroot soup, a cutlet, stewed fruit. All of it hot.'},{false,'A hot dinner of three courses and a napkin.'}},
[7]={{false,'A goose, sour cream, honey. The village knows about the goose.'},{false,'A roast, fish on Thursdays, jam without counting.'},{false,'Meat, cheese and fruit out of season.'}},
[15]={{false,'The best fish in the river. The fisherman now greets you first.'},{false,'Pate, game and a wine that has a surname.'},{false,'Oysters. You pretend to know how one eats them.'}},
[40]={{false,'The cook weeps: the village has no truffles. He found chanterelles and all are happy.'},{false,'Ten courses. The cook took offence and carried the eleventh away.'},{false,'A lobster, ice from overseas, an orchestra in the kitchen.'}},
}function af.name(f)return A((b4[f]or b4[4])[1])end
function af.joy(az)local i=az>=40 and 8 or az>=15 and 6 or 4;return af.s.run>=9 and z(i/2)or i end
v.later('fd_bread:? fd_queue:? fd_egg:? fd_cook:? fd_gout:?',230,function()return af,l,Z,c,a,q,s,R end)local function aE(f,fa,bi,aO)f.satiety=D(f.satiety+fa,0,100);f.mood=D((f.mood or 60)+bi,0,100);f.stress=D((f.stress or 0)-aO,0,100)end
local b5={{false,'a banker'},{false,'a factory owner'},{false,'a shipowner'},{false,'a publisher\'s widow'},{false,'a retired minister'},{false,'a theatre owner'}}local function bh(ek,cD)
if o(100)>ek then return''end
local E=o(2)==1;local i=a.Foe.somebody(nil,E);local w=o(#b5)if w==4 then i=a.Foe.somebody(nil,true)end
Z.addContact(i,A(b5[w]),q.S(a.hero),cD)return' '..c(false,'A new acquaintance: ')..i..', '..A(b5[w])..'.'
end
local bz={{{false,'An inn with a tablecloth'},{false,'food +65, a little fame'},1,0,9999,9,90,function(f)aE(f,65,14,14);if f.dineDay~=k()then l.fame(2);f.dineDay=k()end;return c(false,'The cloth is white but for a stain shaped like Italy. They remembered you.')end},
{{false,'An expensive restaurant'},{false,'food, nerves, useful acquaintances'},3,0,9999,60,150,function(f)aE(f,80,22,24);l.fame(4)return({c(false,'The head waiter called you by name. You had not introduced yourself.'),c(false,'The bill came in a velvet folder, so that you would fall softly.'),c(false,'The portion would fit on a fingernail. A very tasty fingernail.')})[o(3)]..bh(45,38)end},
{{false,'A box at the opera'},{false,'intellect, nerves, high society'},3,1600,9999,45,200,function(f)aE(f,0,16,20);a.Odds.read(2);l.fame(3)return({c(false,'The hero took forty minutes to die. The third row managed to nap and wake up.'),c(false,'The tenor took a note and would not give it back. They clapped to make him let go.')})[o(2)]..bh(40,36)end},
{{false,'A day at the races'},{false,'a bet: you may win six times over'},2,1700,9999,40,240,function(f,i)aE(f,10,8,8)if o(100)<=13+a.Odds.s(6)then f.cash=f.cash+i*6;return c(false,'Your horse was frightened by a hat and came first. You won ')..a.dollars(i*6)..'.'end
return c(false,'Your horse ran beautifully, thinking of other things. It arrived, but later.')..bh(25,34)end},{{false,'Three days at a spa'},{false,'nerves to nothing, health +6'},2,1750,9999,110,0,function(f)
for N=1,3 do if f.alive then a.Week.restDay()end end
if not f.alive then return''end
aE(f,20,20,80);f.health=C(100,f.health+6);f.energy=100
return c(false,'The water smelt of eggs and the neighbours of generals. For three days nobody wanted anything from you.')..bh(35,40)end},
{{false,'A portrait in oils'},{false,'once in five years, the family honour'},2,1500,9999,300,180,function(f)if(f.oilY or-9)>a.year-5 then return nil,c(false,'The paint on the last one is still wet.')end
f.oilY=a.year;aE(f,0,14,4);a.Clan.honour(6);l.fame(5)return c(false,'The painter removed the double chin and added a horse. You have no horse, but nobody asks.')end},
{{false,'A balloon flight'},{false,'a view of all you own, and a risk'},2,1784,9999,150,180,function(f)aE(f,0,26,26);l.fame(8)if o(100)<=8 then f.health=s(1,f.health-12);return c(false,'You landed in the mayor\'s pond. The mayor was there with a rod. Health -12, but you got acquainted.')end
return c(false,'From above the town is small, and debts cannot be seen at all.')end},{{false,'A ball at your house'},{false,'needs a house of your own · fame +15'},1,0,9999,500,300,function(f)
if f.housing~='own'then return nil,c(false,'A ball is given in a house of one\'s own, not in a rented room.')end
if(f.ballD or-99)>k()-60 then return nil,c(false,'The parquet has not forgiven the last ball yet.')end
f.ballD=k();aE(f,40,24,10);l.fame(15);a.Clan.honour(4)for N,x in ipairs(Z.contacts)do if x.cid==q.S(a.hero)then x.trust=C(100,(x.trust or 14)+6)end end
return c(false,'They danced until morning. Two spoons and a count went missing; the count was found. Everyone you know in town is closer now.')..bh(90,48)end},
{{false,'A fountain with your name'},{false,'one for a town · family honour +25'},2,1600,9999,12000,120,function(f)af.s.font=af.s.font or{};local x=tostring(q.S(a.hero))if af.s.font[x]then return nil,c(false,'Your fountain is already here. The pigeons are pleased.')end
af.s.font[x]=a.year;aE(f,0,30,10);l.fame(40);a.Clan.honour(25)a.log(c(false,'The town'),c(false,'A fountain was opened, named after ')..f.name..'.')return c(false,'A band, a ribbon, a speech. The water came at the third attempt, straight at the mayor.')end},
{{false,'A two-week cruise'},{false,'big company, big cards, a big rest'},3,1850,9999,900,0,function(f)for N=1,14 do if f.alive then a.Week.restDay()end end
if not f.alive then return''end
aE(f,60,40,100);f.health=C(100,f.health+10);f.energy=100
if a.Family.p and o(2)==1 then local j=a.Family.p;j.love=C(100,(j.love or 50)+20)end
return c(false,'An iceberg was seen, but from afar. The captain let you hold the wheel, and regretted it.')..bh(80,50)end},
}af.LUX=bz
function af.open()local G,_=q.city(a.hero),{};if G then for p,j in ipairs(bz)do if G.class>=j[3]and a.year>=j[4]and a.year<=j[5]then _[#_+1]=p end end end;return _ end
function af.go(...)return(d.F[8060]or d.cold(8060,function()return d,aj,af,l,bz,v,a,q,o,s,k end))(...)end
v.later('lx_soup:? lx_glove:? lx_twin:? lx_tip:?',231,function()return aj,l,Z,c,a,q,o,C,R end)
local function ab(f,as)if not f.alive then return end
local b,az=af.s,as and as.plan or a.Week.foodPlan
b.run=az>=7 and(b.run or 0)+1 or 0
b.thin=az==1 and(b.thin or 0)+1 or 0
if b.thin>4 and b.thin%2==0 then f.health=s(1,f.health-1)end
if az>=15 and q.S(a.hero)then
if o(3)==1 then l.fame(az==40 and 2 or 1)end
if a.Family.p and a.Family.p.cid==q.S(a.hero)and o(3)==1 then a.Family.p.love=C(100,(a.Family.p.love or 50)+1)end
end
if not l.free(20)or k()<(b.next or 0)then return end
local g=b.thin>=6 and'fd_bread'or az==40 and b.run>8 and o(8)==1 and'fd_cook'or az>=15 and b.run>50 and o(8)==1 and'fd_gout'or az<=2 and o(30)==1 and'fd_queue'or az>=2 and az<=7 and o(50)==1 and'fd_egg'
if g and l.push(g,{v=l.part(0.03,20,3000),m=a.dollars(l.part(0.03,20,3000))})then b.next=k()+150 end
end
local function e_(...)return(d.F[8061]or d.cold(8061,function()return aj,dE,c,b4,A,a,q,I end))(...)end
local function eL(...)return(d.F[8062]or d.cold(8062,function()return aj,af,c,bz,A,a,q,z,s end))(...)end
d.reg('feast',{reset=function()af.s={run=0}end,week_end=ab,extra=function()return{s=af.s}end,setExtra=function(t)af.s=t.s or{run=0};af.s.run=af.s.run or 0;af.msg=nil end,screens={table=e_,luxe=eL},})
end
do
local a=d.V
local z,C,s,I,D=d.math.fl,d.math.min,d.math.max,d.math.round,d.math.clamp
local c=a.L
local q,aj,v,K,Z,aZ,l,bB,L=a.World,a.Civic,a.Scene,a.Hero,a.Know,a.Jobs,a.Tale,a.Odds,a.EduLaw
local o,R=v.dice,l.page
local function k()return a.elapsed or 0 end
local ad={s={st=0,shut={}}};a.Axe=ad
local aS={10,32,52,68}local function bf()return aZ.current end
local function aq(m)return m.cid..':'..m.employer end
local function cy()ad.s.stu=k()end
local fC=bB.read
function bB.read(i)cy();return fC(i)end
function ad.fit(...)return(d.F[8063]or d.cold(8063,function()return ad,K,aS,bB,a,D,z,bf,s,C,k end))(...)end
function ad.line(...)return(d.F[8064]or d.cold(8064,function()return ad,c,bf end))(...)end
local dc=aZ.listVacancies
function aZ.listVacancies(X,ej,fB)local _,y=nil,dc(X,ej,fB)for p,r in ipairs(y)do
if(ad.s.shut[X..':'..r.employer]or 0)>k()then if not _ then _={};for g=1,p-1 do _[g]=y[g]end end
elseif _ then _[#_+1]=r end
end
return _ or y
end
local function dq(m,O)return s(1,I(m.weeklyPay*(O or C(8,1+z((m.weeksWorked or 0)/26)))))end
local function cm(at)local m=bf();if not m then return end;a.log(c(false,'Job'),at..' '..m.employer..'.');aZ.quit();ad.s.st,ad.s.rum=0,nil end
ad.lose=cm
local function dl(m,Y)m.basePay=s(3,I((m.basePay or m.weeklyPay)*Y));m.weeklyPay=aZ.effectivePay(a.person,m.basePay,m.craftId or 3)end
local function ep(m)m.tier=s(1,(m.tier or 1)-1);dl(m,0.72)local dj=c(false,'assistant: ');if not(m.posTitle or''):find(dj,1,true)then m.posTitle=dj..(m.posTitle or'')end
a.person.jobTitle=m.posTitle..' · '..m.employer
end
local function en()local m=bf();return m and K.craftLevel(a.person,m.craftId or 3)or 20 end
v.later('ax_rum:? ax_saved:? ax_shut:? ax_son:? ax_mach:? ax_weak:? ax_out:? ax_poach:? ax_old:?',232,function()return ad,aj,K,aZ,l,Z,c,bB,a,q,D,en,ep,o,z,bf,aq,cm,s,C,k,R,dl,dq,cy end)
v.later('ax_pens:?',233,function()return R end)
local dY={boom=1,stable=2,stagnant=4,decline=8}local function dh(m)for N,r in ipairs(dc(m.cid,3,true))do if r.employer==m.employer then return true end end end
local function bl(m)return a.noEvents or(m.roleId or 1)>=116 or(L.prisonDays or 0)>0 or a.Army and a.Army.f end
function ad.rumour(m)ad.s.rum={e=m.employer,cid=m.cid,w=k()+21+o(35),save=35};return l.push('ax_rum',{s2=m.employer})end
local function fW(...)return(d.F[8065]or d.cold(8065,function()return ad,l,c,a,o,aq,cm,k,dq end))(...)end
local function ab(f)local b=ad.s;if not f.alive then return end
if not b.stu then b.stu=k()end
if L.course then cy()end
if(L.lastSelfStudyDay or-1)>b.stu then b.stu=L.lastSelfStudyDay end
for g,F in pairs(b.shut)do if F<=k()then b.shut[g]=nil end end
local m=bf()if not m then
b.rum=nil
if f.age>=65 and not f.pension and a.year>=1890 and(f.weeksExp or 0)>=400 and l.free(10)then local i=aj.at(7+z(C(f.weeksExp,2000)/250));l.push('ax_pens',{v=i,m=a.dollars(i)})end
return
end
if bl(m)then return end
if a.Hands and a.Hands.three>(b.h3 or 0)then b.st=s(0,(b.st or 0)-1)end
b.h3=a.Hands and a.Hands.three or 0
if b.rum then if k()>=b.rum.w and not v.q[1]then fW(m)end;return end
if not l.free(14)or(m.weeksWorked or 0)<10 then return end
if f.age>=63 and k()>=(b.old3 or 0)and(f.weeksExp or 0)>=200 then local i=s(2,I(m.weeklyPay*0.45));b.old3=k()+1095;l.push('ax_old',{v=i,m=a.dollars(i)});return end
local bK=ad.fit(m)if bK<0 and k()>=(b.nx or 0)then
if o(100)<=C(45,8-bK)then
b.st=(b.st or 0)+1;b.nx=k()+40
if b.st>=3 then l.push('ax_out')else l.push('ax_weak',{s2=tostring(b.st)})end
end
return
elseif bK>=15 and(b.st or 0)>0 and o(12)==1 then b.st=b.st-1 end
if k()<(b.next or 0)then return end
local G=q.Cities()[m.cid];local e2=G and aj.econState(G).id or'stable'if o(1000)<=(dY[e2]or 2)*(dh(m)and 0.3 or 1)then b.next=k()+300;ad.rumour(m);return end
local w=o(1000)if w<=3 and(m.tier or 1)>=2 and not dh(m)then
if l.push('ax_son',{n=(a.Foe.somebody(nil,false)),f=false})then b.next=k()+400 end
elseif w<=6 and a.year>=1880 and(m.load or 1)>=2 and(m.tier or 1)<=2 then if l.push('ax_mach')then b.next=k()+400 end
elseif w<=14 and bK>=25 and(m.weeksWorked or 0)>=30 then
local h;for N,r in ipairs(aZ.listVacancies(m.cid,nil,true))do if r.employer~=m.employer and r.craftId==m.craftId then h=r.employer end end
if l.push('ax_poach',{s2=h or c(false,'Friends of Progress')})then b.next=k()+300 end
end
end
ad.week=ab
function ad.heir()ad.s={st=0,shut=ad.s.shut,stu=k()}end
d.reg('axe',{reset=function()ad.s={st=0,shut={}}end,week_end=ab,extra=function()return{s=ad.s}end,setExtra=function(t)local b=t.s or{};b.st,b.shut=b.st or 0,b.shut or{};ad.s=b end,
})
end
do
local a=d.V
local z,C,s,I,D=d.math.fl,d.math.min,d.math.max,d.math.round,d.math.clamp
local c=a.L
local q,v,Z,l=a.World,a.Scene,a.Know,a.Tale
local o,R=v.dice,l.page
local function A(r)return c(r[1],r[2])end
local function k()return a.elapsed or 0 end
local J={s={l={}}};a.Stake=J
local a_={{{false,'A workers\' company'},0,9999},{{false,'A cafe with a piano'},1700,9999},{{false,'A button factory'},1800,9999},{{false,'An ostrich farm'},1850,1960},
{{false,'A mill on a stream'},0,1930},{{false,'A pepper caravan'},0,1800},{{false,'A cinema in a stable'},1900,1990},{{false,'A bicycle workshop'},1880,9999},{{false,'The flying post'},1912,1960},{{false,'A radio works'},1922,1985},{{false,'Dandelion jam'},0,9999},{{false,'Lifts for houses'},1870,9999},
{{false,'Computing machines'},1955,9999},{{false,'A shop on the net'},1996,9999},{{false,'A hotel in a lighthouse'},1780,9999},{{false,'Rain-scented soap'},1750,9999},}J.WHAT=a_
local function c8()for N=1,40 do local p=o(#a_);if p>1 and a.year>=a_[p][2]and a.year<=a_[p][3]then local a7;for N,j in ipairs(J.s.l)do a7=a7 or j.w==p end;if not a7 then return p end end end;return 11 end
function J.room()return#J.s.l<4 end
function J.found(i,E,r,fu,j,bN,O)local y=J.s.l;if#y>=4 then return false end
y[#y+1]={n=i,f=E and true or false,w=O or c8(),p=r,v=r,pct=fu or 50,q=D(I(j or 50),5,95),t=k()+182,dv=0,kid=bN,d=k()}a.log(c(false,'Business'),c(false,'A share: ')..A(a_[y[#y].w][1])..', '..a.dollars(r)..'.');return y[#y]
end
function J.worth()local i=0;for N,j in ipairs(J.s.l)do i=i+j.v end;return i end
function J.title(j)return A(a_[j.w][1])end
local function eb(n)return J.s.l[n.i or 0]end
local function cd(p)return table.remove(J.s.l,p)end
local function eg(f,n,a5,j)if not J.room()then a.err=c(false,'You have four shares already: you could not keep an eye on more.');return false end
local i=s(5,z((n.v or 50)*a5));if l.need(f,i)then return false end
f.cash=f.cash-i;J.found(n.n,n.f,i,a5==1 and 50 or 25,j or 50,nil,n.w);J.s.ask=nil
for N,x in ipairs(Z.contacts)do if x.name==n.n then x.trust=C(100,(x.trust or 20)+10)end end
return true
end
local d9={{false,'You shook hands, then again, then embraced. The contract was written on a napkin and the napkin was insured.'},{false,'{n} dropped half of the money on the table from excitement. You picked it up together. The share is under Affairs.'}}
local bb={{false,'{n} has come in a tie. It is a bad sign or a very good one. "{s}! I need {m}. Half of it will be yours."'}}v.later('ve_ask:? ve_ask2:? ve_bust:? ve_big:? ve_more:? ve_off:? ve_buy:?',234,function()return l,Z,c,J,a,d9,bb,eb,eg,o,cd,z,s,C,k,R end)function J.step(...)return(d.F[8066]or d.cold(8066,function()return D,o,z,s,I end))(...)end
local cK={{{false,'You checked it all: the figures add up, which is frightening. It looks excellent.'},{false,'A business like any other: half dream, half arithmetic.'},{false,'The estimate counts the watchman twice and the taxes never. It smells of trouble.'}},{false,'You fell asleep on page three. The flower is pretty.'}}
local function cF()local y={}for N,x in ipairs(Z.contacts)do if(x.trust or 0)>=36 and x.name~=J.s.lastn then y[#y+1]=x end end
local x=y[1]and y[o(#y)];if not x then return end
return x.name,x.fem,x.trust
end
local function ab(f)local b=J.s;if not f.alive then return end
for p=#b.l,1,-1 do
local j=b.l[p]if k()>=j.t then
local g,F=J.step(j)if(F or 0)>0 then f.cash=f.cash+F;a.log(c(false,'Business'),J.title(j)..c(false,': your part of the profit ')..a.dollars(F)..'.')end
if g=='bust'then
cd(p);a.log(c(false,'Business'),J.title(j)..c(false,': closed, invested ')..a.dollars(j.p)..'.')
l.push('ve_bust',{n=j.n,f=j.f,v=j.p,s2=J.title(j)})elseif g=='big'then l.push('ve_big',{n=j.n,f=j.f,i=p,s2=J.title(j),v=j.v,m=a.dollars(j.v)})end
break
end
end
if b.ask and k()>=b.ask.d and not v.q[1]then
local n=b.ask;b.ask=nil
l.push('ve_ask2',{n=n.n,f=n.f,v=(n.v or 50),m=a.dollars((n.v or 50)),w=n.w,q=n.q,s2=A(n.seen==1 and cK[1][n.q>=62 and 1 or n.q>=38 and 2 or 3]or cK[2])});return
end
if not l.free(18)or k()<(b.next or 90)or o(3)>1 then return end
if#b.l>0 and o(2)==1 then
local p=o(#b.l);local j=b.l[p];local w=o(10)if k()-j.d<100 then return end
local n={n=j.n,f=j.f,i=p,s2=J.title(j)}local g
if w<=5 and f.cash>=j.v*0.4 then g,n.v='ve_more',s(5,z(j.v*0.3))elseif w<=7 and not j.kid then g='ve_off'else g,n.v='ve_buy',I(j.v*(1.05+o(35)/100))end
if(n.v or 50)then n.m=a.dollars((n.v or 50))end
if l.push(g,n)then b.next=k()+120+o(90)end
return
end
if J.room()and f.cash>=60 then
local i,E,fS=cF();if not i then return end
local r,O=l.part(0.2,30,40000),c8()if l.push('ve_ask',{n=i,f=E and true or false,v=r,m=a.dollars(r),w=O,s2=A(a_[O][1]),q=22+o(52)+z((fS or 40)/10)})then b.lastn=i;b.next=k()+90+o(90)end
end
end
function J.heir()J.s={l=J.s.l,next=k()+120}end
function J.help(...)return(d.F[8067]or d.cold(8067,function()return d,l,c,J,a,C,k end))(...)end
function J.sell(p)local j=J.s.l[p];if not j then return{false,'You no longer hold that share.'}end
return d.tx(function()local i=z(j.v*0.85);cd(p);a.person.cash=a.person.cash+i;a.log(c(false,'Business'),J.title(j)..c(false,': the share was sold for ')..a.dollars(i)..'.');a.err=c(false,'The share is sold: ')..a.dollars(i)..'.';return true end)
end
local function am(...)return(d.F[8068]or d.cold(8068,function()return c,J,a,z,s,k end))(...)end
d.reg('stake',{reset=function()J.s={l={}}end,week_end=ab,extra=function()return{s=J.s}end,setExtra=function(t)J.s=t.s or{};J.s.l=J.s.l or{}end,deal_cards=function(ag)if a.person.cash>=60 or#J.s.l>0 then ag[#ag+1]={c(false,'Shares in other firms')..(#J.s.l>0 and': '..a.money(J.worth())or''),a.go('stakes')}end end,
screens={stakes=am},})
end
do
local a=d.V
local z,au,C,s,I,D=d.math.fl,d.math.abs,d.math.min,d.math.max,d.math.round,d.math.clamp
local c=a.L
local q,aj,Z,K,aa=a.World,a.Civic,a.Know,a.Hero,a.Store
local P={edit='',lat=false,cap=true,walkMsg=nil,scaleCid=nil,scaleIdx=1,arch={}}
a.UI=P
local function ah()return q.S(a.hero)end
local function bM()a.screen=ah()and'place'or'map'end
function P.topBar(fq)a.cut(0,0,480,78)a.statusLine()a.line(0,77,479,77);a.line(60,36,60,77)for p=0,2 do a.ink(15,46+p*9,30,4)end
a.hit(0,35,60,43,a.go('menu'),c(false,'Menu'))
local dw=a.weekday()a.bold(68,39,a.weekdays()[dw],130,18);a.text(68,58,a.stamp(0),130,16)a.hit(62,36,137,41,a.go('season'),c(false,'Calendar'))if fq and a.sel~=a.hero and q.routeSteps(a.sel)then
a.card(204,39,142,35,a.go('trip'))a.bold(206,46,c(false,'Set off'),138,19,true)
elseif a.Week then
local cL=a.Jobs and a.Jobs.current
local n,H=c(false,'Shift'),c(false,'ahead')if a.Trip and a.Trip.away()then n,H=c(false,'Away'),c(false,'week plan')elseif a.Runs and a.Runs.away()then n,H=c(false,'On a run'),c(false,'the way home')
elseif not cL then n,H=c(false,'No job'),c(false,'week plan')elseif dw>5 then n,H=c(false,'Day off'),c(false,'week plan')elseif cL.lastShiftDay==a.elapsed then H=c(false,'is over')end
a.line(200,36,200,77)a.bold(208,39,n,122,18);a.text(208,58,H,122,16);a.bold(333,43,'›',16,24)
a.hit(201,36,150,41,a.go(a.Runs and a.Runs.away()and'run'or'week_plan'),c(false,'Week plan'))end
P.skips(77)end
function P.live(i)if a.Runs and a.Runs.locked()then return end
if a.screen~='week_report'then P.from={a.screen,a.filter,a.page}end
a.Week.advanceTurn(i)
end
function P.resume()local E=P.from
P.from=nil
if E and d.screens[E[1]]and a.person.alive then a.screen,a.filter,a.page,a.navFilter=E[1],E[2],E[3],true
else a.screen=ah()and'place'or'map'end
end
local dU={map={26,24,'A+B+B,G,<,<->-9-9.:.7.7/8/6/60404151313242222333232414150506160607/7/808/8/9.9.:/:.:.<-<-=.=.>->-?.?.@,@W@<@<A-A-B.B.C-C -C-D.D.F/F/G.G/G/H0H0I/I0I0J1J1K0K1K1L2L2M3M1M2M2N4N4O5O3O4O4P6P6Q8Q8R7R:R:S9S>S>T;THTCTCU@UBUBVBSCSASBSBRCRCQBQBPCPCOBO BOBNDNDMBMBLDLDKEKBKBJEJEIBIBHEHEGFGBGBFFFFGEGEKDKDNCNCTETESJSJRIRLRLQMQKQKPKQMQMPOPOOPONOOOONQNQMRMPMQMQLRLRKSKSJTJRJSJ SJSITITHUHSHTHTGUGUFTFUFUDVDVCUCUBVBVAUAUHTHTJSJSKRKRMQMQNPNPOOOOPMPMQLQLRJRJSHSHT>T>S:S:R8R8P8Q6Q6P5P5O4O4N3N3M2M2L1L1J 1J0J0H/H/F.F.A1A1B<B<C5C8C8D<D<E?E>E>F<F<G=G;G;H:H;H;G<G<E>E>DADAC?C@C@BABAAAD?D?E<E<@C@CAEAEBFBDBEBECFCFDHDHEIEGEHEHFIF IFIGJGJHJGIGIEHEHDFDFBEBE@@@@?>?>>?>=>==>====<;<;;<;:;::;::::9999899:9:;;;;<=<=>>>>@B@B>C>C=D=B=B<E<E;D;G;G<J<J=G=N=N>Q> Q>G>G?V?V>U>U=V=V<U<U:T:T9U9T9T8S8S7T7T6R6R5S5R5R4Q4Q3R3P3P2Q2O2O1P1N1N0O0M0M/K/K0K.L.I.I-J-E-I-I.K.K/M/M0N0N1O1O2P2P3Q3 Q3Q4R4R6S6S8T8T:U:U?Q?Q>N>N=J=J<G<G:E:F:F9H9H8I8H8H9G9G;E;E<D<D=C=C>B>B@.@.9/9/707051514242232314140606/8/808.9.9-<-<,@, @,@-B-A-A.@.@/A/A0@0@1A1A2?2?3A3A4?4?5>5A5A6>6>7A7A8>8>9=9A9A:=:'},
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
}function a.pic(aM,t,u,aU)local F=dU[aM]if not F then return end
t,u=I(t)-F[1],I(u+a.oy)-F[2]if aU and F.x==t and F.y==u then for g=1,#F.p do a.g:polyline(F.p[g])end;return end
if aU then F.x,F.y,F.p=t,u,{}end
for O in F[3]:gmatch('%S+')do
local G={O:byte(1,-1)}
for g=1,#G do G[g]=G[g]-(G[g]>92 and 41 or 40)+(g%2==1 and t or u)end
if aU then F.p[#F.p+1]=G end
if#G==4 and not aU then a.g:line(G[1],G[2],G[3],G[4])else a.g:polyline(G)end
end
end
function P.dock()local cz=a.ru and{'Карта','Место','Герой','Дела','Дневник'}or{'Map','Place','Hero','Affairs','Journal'}
local cB={'map','place','hero','deals','journal'}a.cut(0,704,480,96);a.line(0,705,479,705)for p=1,5 do
local t=(p-1)*96
local cR=(a.screen==cB[p])or(p==1 and a.screen=='world')a.hit(t,706,96,94,function()a.open(cB[p],1);a.layerKey=nil end,cz[p])
if cR then a.ink(t+8,706,80,6)end
a.pic(p==3 and a.person and a.person.sex==2 and'lady'or cB[p],t+48,743,a.g.polyline~=nil)if cR then a.bold(t,774,cz[p],96,16,true)else a.text(t,774,cz[p],96,16,true)end
end
end
function P.skips(T)if not(a.Week and a.person and a.person.alive and a.playing())then return false end
a.cut(351,35,129,T-35)for p,i in ipairs({1,7})do
local t=352+(p-1)*64
a.ink(t,35,2,T-35)a.hit(t,35,64,T-35,function()P.live(i)end,p==1 and c(false,'Day')or c(false,'Week'))local Y=z((35+T)/2)-9
for g=1,p do
local j,G=t+33-p*7+(g-1)*13,{}for w=0,10 do local O=1+C(w,10-w)*2;local y,h=j,j+O;if w%2==1 then y,h=h,y end;G[#G+1]=y;G[#G+1]=Y-6+w;G[#G+1]=h;G[#G+1]=Y-6+w end
a.g:polyline(G)end
a.bold(t+2,Y+8,p==1 and c(false,'Day')or c(false,'Week'),61,15,true)end
return true
end
local function c0()local aT=aa and aa.loadIndex()a.header('LIFE 17   /   '..d.ver)a.icon(240,160,2)a.bold(8,258,c(false,'Life Simulator'),464,29,true)
local bO=aT and aT.slots[aT.lastSlot or 0]local u=308
if bO then
a.btn(8,u,464,76,c(false,'Continue: ')..bO.heroName..' · '..bO.dateStr,function()aa.loadSlot(bO.sid)end)u=u+86
end
a.btn(8,u,464,70,c(false,'New life'),function()a.Guide.newGame()end)
a.btn(8,u+78,464,62,c(false,'Random fate'),function()a.pending,a.nn,a.nd,a.start,a.draft=1,2,5,d.cfg.defaultStartYear or 1932,''a.candidate=nil;K.reroll()local J=a.Story
a.originPick=J and(1+z(a.now()/7)%#J.ORIGINS)or 1
a.screen=J and'origin'or'creator'
end)a.btn(8,u+148,228,62,c(false,'Saves'),a.go('slots'))a.btn(244,u+148,228,62,c(false,'Worlds and lives'),function()a.open('roster',2)end)if aT and aT.hasLegacy11 then
a.btn(8,u+218,464,56,c(false,'Import 1.1 save (#')..tostring(aT.legacySeed)..')',a.go('import11'))
end
a.btn(8,722,150,64,a.ru and'English'or'Русский',a.otherLang)a.btn(322,722,150,64,c(false,'Exit'),a.quit)a.btn(165,722,150,64,c(false,'How to play'),function()a.Guide.topic=nil;a.screen='help'end)end
local function eD()a.header(c(false,'A world from 1.1'))
a.wrap(c(false,'A 1.1 save was found. The original file stays untouched. How to continue?'),84)a.btn(8,240,464,72,c(false,'Live in this world'),function()aa.importLegacy11(true,1)end)
a.btn(8,328,464,72,c(false,'Open as an atlas'),function()aa.importLegacy11(false,2)end)a.bottom(a.go('start'))end
local function eZ(...)return(d.F[8069]or d.cold(8069,function()return c,aa,a end))(...)end
local function eV(...)return(d.F[8070]or d.cold(8070,function()return c,aa,P,a end))(...)end
local function es()local fT=P.bio and aa.readCompletedBio(P.bio)a.header(c(false,'A finished life'))a.wrap(fT or c(false,'No details are left.'),80,444,26)
a.bottom(function()a.open('roster',3)end)end
local d3={2,3,5,7,9}local dH={{1925,{false,'Horses, steam and kerosene. A letter takes a week.'}},{1945,{false,'Motor cars, radio, the first aeroplanes.'}},
{1970,{false,'Highways, fridges, a television next door.'}},{1995,{false,'A television for all, a computer at the institute.'}},{9999,{false,'The internet, then a phone in every pocket.'}},
}local function fJ(...)return(d.F[8071]or d.cold(8071,function()return a,z,I end))(...)end
local function fN(t,u)for g=0,15 do
local n,w=g*math.pi/8,g%2==0 and 21 or 17
a.line(t+12*math.cos(n),u+12*math.sin(n),t+w*math.cos(n),u+w*math.sin(n))end
local ai={}for g=0,16 do local n=g*math.pi/8;ai[#ai+1],ai[#ai+2]=I(t+9*math.cos(n)),I(u+a.oy+9*math.sin(n))end
a.g:polyline(ai)for g=-2,6,2 do local j=math.sqrt(81-g*g);a.line(t+g*0.4,u+g,t+j,u+g)end
end
local function eO(...)return(d.F[8072]or d.cold(8072,function()return d,dH,K,c,d3,P,a,q,D,z,s,C,fJ,fN end))(...)end
local function eu(...)return(d.F[8073]or d.cold(8073,function()return c,a,z end))(...)end
local function ev(...)return(d.F[8074]or d.cold(8074,function()return K,c,aa,P,a,D,s end))(...)end
function P.createLife()local f=a.candidate or K.reroll()local k=z(a.now())d.resetState()a.seed=tonumber(a.draft)or(1+(k*7+74219)%999983)
if a.seed==0 then a.seed=1 end
a.hr=1+(a.seed*31+k)%99991
a.profile=a.mode or 1;a.chance=a.pendingChance or 6
a.nations=a.nn or 2;a.density=a.nd or 5
a.base=a.start or 1932;a.year=a.base;a.date(7);a.day=1;a.hour,a.minute=8,0;a.elapsed=0
a.atlasMode,a.debug,a.boat,a.car=false,false,false,false
a.logbook,a.logPages,a.pressPages={},0,0
a.gv=2
P.arch,P.walkMsg={},nil
aa.newGame()a.inGame=true
q.resize(a.pending or 1)q.gen()K.spawn(f)a.candidate=nil
q.updateRoutes()a.nav,a.savedDay,a.saveTaps={},0,0
a.dirty=true
a.open('place',1)aa.saveSlot(0,true)
if a.Story and a.Story.pending then a.screen='story'end
end
local function cU()P.createLife()if a.Past and#a.Past.before>1 then a.open('life',2)end
end
function P.startLife()local aT=aa.loadIndex()local b=aT.slots[0]if b then
a.confirm(c(false,'Start a new life?'),b.heroName..', '..b.dateStr..c(false,': this life is in the autosave and will be replaced. To keep it, copy it to a slot in Saves.'),cU,c(false,'Start the new one'))
else cU()end
end
local function eG(...)return(d.F[8075]or d.cold(8075,function()return c,P,a,z end))(...)end
local function c_()local cV=(a.screen=='world')q.prepare()q.showmap(cV)P.topBar(true)local b2=a.ink
local fI={
{function(t,u)a.pic('flag',t,u)end,a.go('spots'),c(false,'My places')},{function(t,u)a.pic('layers',t,u)end,a.go('layers'),c(false,'Map layers')},{function(t,u)b2(t-10,u-1,21,3);b2(t-1,u-10,3,21)end,function()if cV then a.screen='map';return end
local X=q.S(a.sel)if X and not q.Cities()[X].ghost and a.Town then a.Town.show(X);a.Town.back='map'else a.err=c(false,'Only towns can be seen closer: tap one of them first.')end
end,c(false,'Closer')},
{function(t,u)b2(t-10,u-1,21,3)end,a.go('world'),c(false,'Farther')},{function(t,u)a.pic('aim',t,u)end,function()a.sel=a.hero;a.center=a.hero;a.layerKey=nil;a.screen='map'end,c(false,'To me')}}for g,H in ipairs(fI)do
local u=327+49*(g-1)a.cut(422,u,52,45);a.card(422,u,51,44);a.hit(422,u,51,44,H[2],H[3])
H[1](448,u+22)end
a.cut(0,576,480,128);a.card(7,580,466,118)if q.drawMiniIcon then q.drawMiniIcon(a.sel,38,636)end
a.line(68,590,68,688)local G=q.city(a.sel)local X=q.S(a.sel)a.bold(78,588,G and q.title(G)or q.name(a.sel),222,22)local aC=G and X and Z.publicSummary(X)or nil
a.text(78,620,aC and(aC.popStr..' · '..aC.econTag)or q.temp(a.sel),222,17)local dt=q.routeSteps(a.sel)local b7=(aC and aC.badge and aC.badge~='')and(' · '..(aC.badge:match('^[^·]+ ·[^·]+')or aC.badge):gsub(' $',''))or''a.text(78,652,a.sel==a.hero and(c(false,'You are here')..b7)
or(dt and dt>0)and(c(false,'on foot ')..math.ceil((q.routeCost(a.sel)or 5)/5)..c(false,' h')..b7)or(c(false,'no way on foot')..b7),222,16)if a.sel==a.hero then
a.btn(306,586,160,104,ah()and c(false,'Enter')or c(false,'Camp'),function()a.open('place',1)end)
else
a.btn(306,586,160,50,G and c(false,'About')or c(false,'Inspect'),a.go('inspect'))a.btn(306,640,160,50,c(false,'Route'),a.go('trip'))end
P.dock()end
local function dp(...)return(d.F[8076]or d.cold(8076,function()return Z,P,a,q end))(...)end
local function et(...)return(d.F[8077]or d.cold(8077,function()return d,Z,c,P,a,q,D,ah,bM,s end))(...)end
local function eE(...)return(d.F[8078]or d.cold(8078,function()return Z,c,a,q,dp end))(...)end
local function e1(...)return(d.F[8079]or d.cold(8079,function()return d,aj,K,Z,c,P,a,q,D,z,ah,bM,s,I end))(...)end
local function eh(...)return(d.F[8080]or d.cold(8080,function()return d,K,c,P,a,q,D,z end))(...)end
function P.eatRation()local f=a.person
if(f.rations or 0)<1 then a.err=c(false,'No rations left.');return end
if f.satiety>=95 then a.err=c(false,'You are full.');return end
d.tx(function()f.rations=f.rations-1;f.satiety=D(f.satiety+40,0,100)end)end
function P.takeMeds()local f=a.person
if(f.meds or 0)<1 then a.err=c(false,'No medicine left.');return end
if(f.illness or 0)==0 then a.err=c(false,'You are healthy. Keep it for later.');return end
d.tx(function()f.meds=f.meds-1;f.illness=f.illness-1;K.heal(f,8)end)a.err=f.illness==0 and c(false,'You are healthy.')or c(false,'You feel better.')
end
local function eS()P.topBar(false)local f=a.person
local X=ah()local G=q.city(a.hero)if not G or G.ghost then eh(f);P.dock();return end
if a.Doom and a.Doom.door()then a.screen='scene';return end
Z.onArrive(X)local aC=Z.publicSummary(X)
local c1=a.Events and a.Events.here(X)[1]a.bold(16,84,q.title(G),448,24)a.text(16,118,aC.popStr..' · '..aC.econTag..' · '..q.temp(a.hero)..(c1 and(' · '..a.Events.title(c1))or''),448,18)a.tabs({c(false,'Places'),c(false,'The town'),c(false,'People'),c(false,'Plan')},{[4]=function()a.Town.show(X)end})
if a.filter==1 then
local m,bn,bm=a.Jobs and a.Jobs.current,a.Items,a.Biz
local fD=bn and bn.weeklyRoomRent(G)or 8
local fg=f.housing=='hotel'and c(false,'a hotel')or f.housing=='relatives'and c(false,'you live with relatives')or f.housing=='own'and c(false,'your own house')
or bn and bn.lease and('$'..bn.lease.weekly..c(false,' a week'))or(c(false,'no roof! from $')..s(3,I(fD*0.65)))local a8=a.EduLaw
local fe={{c(false,'Every day'),{c(false,'Going out'),c(false,'food, rest, people'),'go_walk'},
{c(false,'Shops'),c(false,'food, clothes, presents'),'shop'},{c(false,'Housing'),fg,'housing'},{c(false,'Clinic'),(f.illness or 0)>0 and c(false,'you are ill: go')or c(false,'from $6'),'clinic'}},
{c(false,'Work and money'),a.Trip and a.Trip.cur and{c(false,'Business trip'),c(false,'done ')..a.Trip.cur.p..c(false,' of ')..a.Trip.cur.n,'mission'}or{c(false,'Work'),m and('$'..m.weeklyPay..c(false,' a week'))or c(false,'vacancies'),'jobs'},
{c(false,'Odd jobs'),c(false,'for a few hours'),'gigs'},{c(false,'Business'),bm and#bm.firms>0 and(c(false,'cash ')..a.dollars(bm.firms[1].cash))or c(false,'from a stall to a plant'),'business',bm and#bm.firms>0 and 1 or 2},
{c(false,'Bank'),a8 and#a8.loans>0 and c(false,'you have a loan')or c(false,'borrow or pay back'),'bank'}},{c(false,'The town'),{c(false,'Study'),a8 and a8.course and c(false,'course in progress')or c(false,'courses, diplomas'),'edu_law'},
{c(false,'Court and law'),a8 and a8.legalCase and c(false,'a case against you!')or c(false,'what is allowed here'),'law'},{c(false,'Town Hall'),a.Politics and a.Politics.mayorCid==X and c(false,'your office')or c(false,'mayor, elections'),'politics'},
{c(false,'Station'),c(false,'tickets, lifts, cars'),'transit',1},{c(false,'Newspaper'),a.Press.fresh()and c(false,'new issue, $1')or c(false,'issue bought'),function()a.Press.view=nil;a.open('press',1)end},
{c(false,'Club'),c(false,'bets, loans, risk'),'underworld',1}},}local u=204
for N,ao in ipairs(fe)do
a.bold(12,u,ao[1],300,16);a.line(12+(ao[1]and#ao[1]>0 and 150 or 0),u+11,470,u+11);u=u+22
local g=0
for j=2,#ao do
local bS=ao[j];local ak=bS[3]
if type(ak)=='function'or d.screens[ak]then
local t=8+g%2*234;local r=u+z(g/2)*60
g=g+1
a.card(t,r,230,56,type(ak)=='function'and ak or function()a.open(ak,bS[4]or 1)end)a.bold(t+12,r+5,bS[1],208,20)a.text(t+12,r+31,bS[2],210,16)
end
end
u=u+z((g+1)/2)*60+4
end
elseif a.filter==2 then
dp(X,207,61)else
local fv=a.Social and a.Social.townPeople(X)or{}for p,a4 in ipairs(fv)do
local u=208+(p-1)*82
a.card(8,u,464,76,function()a.Social.openTalk(a4)end)a.Face.who(13,u+4,0.62,a4)
a.bold(84,u+8,a4.name,238,20)a.text(84,u+34,a4.role..' · '..a.lower(a4.place),356,17)a.box(330,u+14,90,12);a.ink(332,u+16,z(86*D(a4.trust,0,100)/100),8)a.text(84,u+54,a.Social.friendTier(a4.trust),290,16)a.bold(446,u+22,'›',22,28)end
a.btn(8,624,464,62,c(false,'Mayor: ')..aj.mayor(G),function()Z.record(X,'mayor',aj.mayor(G),c(false,'town hall'),true)if d.screens.politics then a.screen='politics'end
end)end
P.dock()end
local function eB(...)return(d.F[8081]or d.cold(8081,function()return K,c,P,a,q,D,z,ah,s end))(...)end
local function ex(...)return(d.F[8082]or d.cold(8082,function()return d,c,P,a end))(...)end
local bZ={rent={false,'Room'},jobs={false,'Work'},clinic={false,'Clinic'},edu={false,'Study'},mayor={false,'Mayor'},price={false,'Prices'}}
local function e5(g)if bZ[g]then return c(bZ[g][1],bZ[g][2])end
local aF=tonumber(tostring(g):match('^item_(%d+)$'))local F=aF and a.Items and a.Items.def(aF)return F and c(F[2],F[3])or tostring(g)end
local function fk(i)local cW,ct=a.logbook or{},aa.pageSize
local ax=(a.logPages or 0)*ct
local ao=ax+#cW-i+1
if ao>ax then return cW[ao-ax]end
local bQ=z((ao-1)/ct)+1
if P.arch.n~=bQ or P.arch.g~=a.gid then P.arch={n=bQ,g=a.gid,e=aa.readArchivePage('lg',bQ)}end
return P.arch.e[ao-(bQ-1)*ct]or'—'end
local function eF(...)return(d.F[8083]or d.cold(8083,function()return Z,c,aa,P,a,q,D,e5,z,ah,fk end))(...)end
function P.walkTo(ak)local ae,Y=a.Way.start('foot',ak);if not ae and Y then a.err=Y end;return ae end
local function e0(...)return(d.F[8084]or d.cold(8084,function()return d,K,c,P,a,q,z,ah,s end))(...)end
local function eJ(...)return(d.F[8085]or d.cold(8085,function()return c,aa,a end))(...)end
local function eW(...)return(d.F[8086]or d.cold(8086,function()return c,P,a,q,z end))(...)end
local function eN(...)return(d.F[8087]or d.cold(8087,function()return d,c,aa,a end))(...)end
local function eY(...)return(d.F[8088]or d.cold(8088,function()return c,aa,a end))(...)end
local function ey(...)return(d.F[8089]or d.cold(8089,function()return d,c,aa,a,z end))(...)end
d.reg('ui_shell',{drawFallback=c0,dock=P.dock,startLife=P.startLife,createLife=P.createLife,screens={start=c0,import11=eD,slots=eZ,roster=eV,bio=es,
new=eO,code=eu,creator=ev,letter=eG,map=c_,world=c_,place=eS,go_walk=e1,city_item=et,hero=eB,deals=ex,journal=eF,
trip=e0,inspect=eE,layers=eJ,season=eW,menu=eN,settings=eY,diagnostics=ey,}})
end
do
local a=d.V
local z,C,s,D=d.math.fl,d.math.min,d.math.max,d.math.clamp
local c=a.L
local q,K,aa=a.World,a.Hero,a.Store
local function A(r)return c(r[1],r[2])end
local aK={topic=nil}a.Guide=aK
local cP={{{false,'Find a place to sleep'},{false,'Without a roof a night gives 24 energy and a shift takes 40. A room or a dormitory: Place, Housing.'},function(f)return f.housing~='none'end,'housing'},
{{false,'Find a job'},{false,'Place, Work. Take any that fits: experience and skill open the next one.'},function()return a.Jobs.current~=nil or a.Biz and#a.Biz.firms>0 or a.Politics.mayorCid>0 end,'jobs'},
{{false,'Live until payday'},{false,'Press Week at the bottom. You are paid on Mondays; food and rent are charged by themselves.'},function(f)return(f.weeksExp or 0)>=1 end,nil},
{{false,'Save $50'},{false,'A reserve for illness. A doctor costs from $6, a lost week costs more.'},function(f)return f.cash>=50 end,nil},{{false,'Study or grow in a trade'},{false,'Evening school: Place, Study. Skill also grows by itself with every shift.'},function(f)return(f.edu or 1)>=2 or a.EduLaw.course~=nil end,'edu_law'},
{{false,'Meet people'},{false,'Place, People. Friends find you work, help with money and vote for you.'},function()return#a.Know.contacts>=2 end,'place'},
{{false,'Choose what to live for'},{false,'A house, a factory, a family, the mayor\'s chair, the road. Goals are in Affairs.'},function(f)return f.housing=='own'or a.Biz and#a.Biz.firms>0 or a.Family and a.Family.p~=nil or a.Politics.mayorCid>0 end,'goals'},
}function aK.nextStep()for g,b in ipairs(cP)do if not b[3](a.person)then return g,b end end end
local d2={{{false,'Where to begin'},{false,'the steps and what is done'}},{{false,'What is on the screen'},{false,'the top line and the bar below'},{
{false,'Top line: time, money, health (HP), energy (En), food (Fd), stress (St). The more the better, except stress.'},
{false,'Five tabs below. Map: where to go. Place: all you can do in town. Hero: health, skills, bag. Affairs: everything begun. Journal: what has happened.'},
{false,'Next to them are two buttons of time: Day and Week. They are on almost every screen.'},{false,'A row with a bracket on the right opens. The arrow at the top left goes back.'}}},
{{false,'How time passes'},{false,'day, week, shift, sleep'},{{false,'Everything takes hours: a walk, a doctor, study. When they run out, press Day: the hero works the shift, eats, sleeps and wakes at eight tomorrow.'},
{false,'Week lives seven days at once. If something important happens, time stops by itself and asks you.'},{false,'The pace of work and the food are set in the Week plan: tap the line to the right of the date.'},
{false,'A whole month can be lived from the calendar: tap the date.'}}},{{false,'Strength, illness, death'},{false,'what kills and what saves'},{
{false,'Only sleep restores energy: 75 under a roof, 60 in a dormitory, 24 outside. A shift takes 32 to 56.'},{false,'Tap any figure in the top line to see what to do about it. The bar, the bath house, the park and rest calm the nerves. At the very edge the game offers by itself.'},
{false,'You can die: of age, illness, an injury at work, a crash, hunger or foolishness. The risk for a year is shown in Hero, Health.'},
{false,'Have a check-up once a year: serious illnesses are silent at first. After death you may go on as your child.'}}},{{false,'Work and study'},{false,'how pay grows'},{
{false,'There is simple work for hands and there are posts for a diploma. Each vacancy says what you lack.'},{false,'A village pays less and costs less, a capital the other way round. Plants close, and those who stop learning fall behind: the line under your post tells how you stand.'},
{false,'Pay grows with skill; after a couple of months comes Promotion. A town in decline lays people off more often.'},{false,'Once a week you may take a hard task and do it by hand: an operation, a diagnosis, a powder, a part, wiring, the till, a report. Three stars give money, skill and fame. People remember the work later, not always kindly.'},
{false,'Drivers, engine drivers and pilots make runs over the map: choose the speed, watch tiredness and fuel. Doctors, craftsmen, reporters and detectives drive out to villages.'},
{false,'Heavy work is more dangerous. Managers are sent on trips. At the Town Hall you may be honest or take money: Affairs, Service.'}}},
{{false,'House and land'},{false,'rooms, plots, demolition'},{{false,'Buy a ready house or build on your own plot. Inside you decide where the kitchen and the bath are, and let spare rooms.'},
{false,'The town plan: Place, Plan. Tap any building or plot and everything you can do with it appears below.'},{false,'Another man\'s shop or plant can be bought and run, or bought to be pulled down for something of your own.'},
{false,'Contractors build: cheap ones are late and vanish, dear ones are on time.'}}},{{false,'Your own business'},{false,'a stall, a shop, a factory'},{
{false,'Begin with a stall for $350: it needs no workers. Look in once a week: stock, cash, price.'},{false,'A workshop and a factory need a town permit. A rich centre hates smoke, a poor town is glad of jobs. The outskirts and filters help.'},
{false,'The building consists of workshops or departments. Choose the purpose and equipment of each and add new ones.'},{false,'With more than two workshops you need a manager. He also works while you are away. Short of money for a big one? Two fifths of your own, the rest from the bank, but for missed payments it sells the business.'}}},
{{false,'The road'},{false,'the map, tickets, trips'},{{false,'Tap a town on the map, then Route. Walking takes hours and energy, nights are spent in a tent. Tickets and lifts are faster.'},
{false,'Before a long way take two or three rations and medicine.'},{false,'Away for long: the room goes to others and the job is lost. Leave is taken in Work.'}}},
{{false,'Growth and games'},{false,'level, skills, fights, odd jobs'},{{false,'Hero, Growth. Work, games, deals and fights give experience. Each level opens one skill of eighteen.'},
{false,'A trait is raised by training once a day, by three at most. Strength and endurance go with age and illness.'},
{false,'Chances are counted for you: wits and agility save you from the police, charm from refusals and attacks; fame in a town may be bad too.'},
{false,'Affairs: the board of odd jobs, boxing, wrestling and cellar fights. The better you play, the better the pay.'}}},{{false,'Stage and tours'},{false,'songs, a band, fame'},{
{false,'Affairs, Music. Write, rehearse and play. At first you play in a yard for coins, so keep your job.'},{false,'A second concert in the same town within a month gives little. Five towns in 70 days make a tour with a bonus.'}}},
{{false,'Trade and shares'},{false,'cafés, chains, shares, currency'},{{false,'Shares are bought in big towns, later by telephone. Go and see the plant first: sometimes there is only a sign. Your own plant can be listed too.'},
{false,'A café, a barber, a hotel, a cinema, a paper, haulage and a farm. Choose each week what to offer. Guess the taste of the town and people come.'},
{false,'The taste changes every month. A day behind the counter will tell you.'}}},{{false,'Owners and buildings'},{false,'notices, floors, the paper'},{
{false,'The notices and the plan show the same. The rest is up to the owner: tap a building, See the owner.'},{false,'You name the sum to the owner yourself. A clever, well-read hero sees a rough price, others bargain blindly. Words and fear make a person softer.'},
{false,'Empty and public land belongs to the town: talk to the mayor. Stations and the Town Hall are not for sale. A week after a killing a new person comes.'},
{false,'Build anything on your plot. Any building of yours has floors and rooms: a restaurant below, offices above, flats under the roof.'},
{false,'The journalist writes well or ill of you. An honest one cannot be bought: the whole town will read of the bribe.'}}},{{false,'The street and the law'},{false,'robbers, a gang, prison'},{
{false,'In a dangerous town you may be robbed. Giving up the wallet is cheaper than mending ribs. Town info shows how safe it is.'},
{false,'You may do it yourself: pockets, houses, raids, districts. Three towns make you king of the streets. Each country searches for itself.'},
{false,'Prisons are few. You are taken to the nearest one and released there.'}}},{{false,'Disasters and great works'},{false,'ruins, roads, dams'},{
{false,'The paper writes of disasters. Come at once and you will see ruins: hands are needed, prices and jobs differ. Rebuilding takes months.'},
{false,'Great works change the map: rails, a highway, a dam, a lighthouse, a mast, an airfield, a monument, a reserve, an observatory. A known person proposes them; money and shifts build them.'}}},
{{false,'People and family'},{false,'friends, love, children'},{{false,'Trust grows with meetings and help and fades if a person is forgotten.'},{false,'You may live with somebody close and marry. Children have figures of their own: a nanny, schools, a tutor and a university raise them.'},
{false,'After death any child, the spouse or a distant relation goes on. Friends with trust from 36 ask you to invest in their ventures.'}}},
{{false,'The town and the mayor'},{false,'elections, treasury, bribes'},{{false,'To become mayor you need a certificate, fame and half a year of work. Then you have the budget, building and approval: below 22% you are out.'},
{false,'A mayor can pull down, move and build almost anything. People remember what they lost.'},{false,'The mayor and the police chief do not always take, and you name the sum: an envelope is enough for one, a pack is too little for another. An honest one calls witnesses. Ask around first.'}}},
{{false,'The court and the code'},{false,'terms, pardon, death'},{{false,'Every country has its own code: Affairs, Court and law, The code. The term depends on the crime, the sum and how often you were caught.'},
{false,'A lawyer, your own speech, a confession or giving the money back make it shorter. After a confession nobody is acquitted.'},
{false,'Murder may bring prison for life or, where it exists, the death penalty. There are about three months before it: an appeal, a petition or an escape.'},
{false,'In prison you can live a month or a year at once. Parole comes after half the term, later for a long one.'}}},{{false,'The town\'s money'},{false,'budget, flight, patrons'},{
{false,'The town lives on a share of wages, of what firms sell and of land. In Budget tap a line to see how many people it pays and how much each gets.'},
{false,'Any sum may be taken from the treasury. The bigger the part, the sooner the audit. You may flee abroad with the money: then there is no way home, and you will be looked for.'},
{false,'Anybody may give to the town, at the Town Hall. The town remembers all you gave: first a plaque, then honorary citizen, then a street.'}}},
{{false,'Districts'},{false,'rich, poor, raids'},{{false,'Districts have names, wealth and order of their own. The centre is not always the best: a suburb may be richer. Plan, A list shows all buildings by district.'},
{false,'In a rich district land costs more, and shops and illegal firms sell more.'},{false,'An illegal workshop or betting office is caught less often in a poor district. The risk is shown when you choose the place. A business can be moved.'},
{false,'For a weekly envelope the police chief makes raids rarer, the mayor covers you for half a year. After four years a new chief comes.'}}},
{{false,'Buttons and saves'},{false,'side buttons, slots'},{{false,'Side buttons can do what you like: day, week, month, a meal, a tab. Menu, Side buttons.'},
{false,'The game saves itself after every day. Six slots keep several lives.'},{false,'Heroes are made once and kept in New life. One hero can live many different lives.'}}},
}local function eA(...)return(d.F[8090]or d.cold(8090,function()return d,aK,c,cP,A,d2,a,z,C end))(...)end
function aK.newGame()a.draft='';a.candidate=nil;a.originPick=1;aK.hid=nil;a.screen='pick'end
local function eR(...)return(d.F[8091]or d.cold(8091,function()return aK,K,c,aa,a,z end))(...)end
local function bl(i)return function()a.UI.live(i)end end
local bW={{'page',{false,'Turn pages'}},{'day',{false,'Live a day'},bl(1)},{'week',{false,'Live a week'},bl(7)},{'month',{false,'Live a month'},bl(30)},{'rest',{false,'A day off without a shift'},function()if a.Week.pendingAny()then return bl(1)()end;local as;d.tx(function()a.Week.restDay()end);a.err=c(false,'A day off: you slept well.')end},
{'eat',{false,'Eat lunch'},function()local f=a.person
if q.S(a.hero)and f.cash>=a.Civic.at(2)then if f.satiety>=92 then a.err=c(false,'You are full.')elseif a.Week.spend(45)then d.tx(function()f.cash=f.cash-a.Civic.at(2);f.satiety=C(100,f.satiety+42)end);a.err=c(false,'You ate. Food ')..f.satiety..'.'end
elseif(f.rations or 0)>0 then a.UI.eatRation()else a.err=c(false,'No canteen and no ration here.')end
end},{'back',{false,'Back'},function()a.back()end},{'save',{false,'Save the game'},function()if aa.saveSlot(0,true)then a.err=c(false,'Saved.')end end},
{'map',{false,'Map'},function()a.open('map',1)end},{'place',{false,'Place'},function()a.open('place',1)end},{'hero',{false,'Hero'},function()a.open('hero',1)end},{'deals',{false,'Affairs'},function()a.open('deals',1)end},{'body',{false,'Health and risk'},function()a.screen='body'end},
{'plan',{false,'The town plan'},function()local x=q.S(a.hero);if x then a.Town.show(x)else a.err=c(false,'You are not in a town.')end end},{'none',{false,'Nothing'},function()end},}a.keys={up=1,down=1,page=true}aK.ACT=bW
function aK.press(g)
local n=bW[a.keys[g]or 1]if not n or n[1]=='page'or not a.playing()then return false end
if a.keys.page and(a.pageMax or 1)>1 then return false end
n[3]()return true
end
local function eH(...)return(d.F[8092]or d.cold(8092,function()return bW,aK,c,aa,A,a end))(...)end
d.reg('guide',{screens={help=eA,pick=eR,keys=eH}})
end
local a=d.V
local z,au,s,I,D=d.math.fl,d.math.abs,d.math.max,d.math.round,d.math.clamp
local c=a.L
function a.stop()local m=a.task
a.task=nil
if m and m.building then
a.report={peak=m.peak,slow=m.slow,auto=m.auto,taps=m.taps,code=a.seed}
end
if m and m.ticking and ctx and ctx.set_tick then pcall(ctx.set_tick,ctx,0)end
end
function a.repaint(bE)if not ctx or not ctx.invalidate then return end
a.paints=(a.paints or 0)+(bE and 3 or 1)if a.paints>=12 or(bE and(a.screen=='map'or a.screen=='start'))then
a.paints=0
if pcall(ctx.invalidate,ctx,'full')then return end
end
ctx:invalidate()end
function a.autosave(bE)if not a.dirty or not a.Store or a.inGame==false then return end
a.saveTaps=(a.saveTaps or 0)+1
if bE or a.elapsed~=a.savedDay or a.saveTaps>=6 then
a.savedDay,a.saveTaps=a.elapsed,0
a.tidy(true)local ae,eq=pcall(a.Store.saveSlot,0,false)if not ae or not eq then a.clean();pcall(a.Store.saveSlot,0,false)end
end
end
function a.schedule(m)if m.pending or m.ticking then return end
if ctx and ctx.after and not m.tryTick then
m.pending=true
local ae,cw,h=pcall(function()
return ctx:after(m.hush and 1 or 25,function()if a.task==m and m.pending then m.pending=false;m.auto=m.auto+1;a.step()end
end)end)if ae and cw~=false and not h then return end
m.pending=false
end
if ctx and ctx.set_tick then
local ae,cw,h=pcall(ctx.set_tick,ctx,50)m.ticking=ae and cw~=false and not h
end
end
function a.tidy(k)local Y=a.mem()if not Y or Y<(a.gcBase or 0)*(k and 1.04 or 1.15)then return end
if pcall(function()ctx.gc:collect()end)then a.gcBase=a.mem()or Y else a.gcBase=1e9 end
end
function a.clean()if d.mods.townart then d.mods.townart.reset()end
if a.House then a.House.forget()end
if a.Plant then a.Plant.forget()end
if a.Pen then a.Pen.forget()end
if a.Scene then a.Scene.shut()end
d.coldShut();d.coldDrop()a.bigNow,a.gcBase=nil,0
a.tidy()end
function a.full(h)return tostring(h):find('memory',1,true)~=nil end
function a.quit()if a.playing()and a.inGame and a.Store then a.Store.saveSlot(0,true)end
a.err=c(false,'All saved. If the game is still open, press the pad under the screen.')a.leaving=true
end
local function cX()if not a.leaving or a.task then return end
a.leaving=nil
local function aQ(G)return G and(pcall(function()G:quit()end)or pcall(function()G.quit()end))end
local N=aQ(ctx)or aQ(ctx and ctx.system)end
function a.step(df)local m=a.task
if not m then return end
m.started=a.now();m.left=df and 220 or 110
local ae,dm=coroutine.resume(m.co)local k=a.now()m.slow=s(m.slow,k-m.started)local dg=a.mem()if dg then m.peak=s(dg,m.peak or 0);a.tidy()end
if not ae or coroutine.status(m.co)=='dead'then
a.stop();d.coldShut()
if not ae then
a.failure=tostring(dm);a.resetHits()elseif not m.loading then
a.autosave(m.from~=a.screen)end
a.repaint(m.from~=a.screen)cX()return dm
end
a.schedule(m)if df and not m.hush or(not m.pending and not m.ticking)or(k-m.paint>=(m.hush and 1500 or 350))then
m.paint=k
a.repaint()end
return true
end
function a.run(an,de)if not ctx or(not ctx.set_tick and not ctx.after and not ctx.clock)then
local c4=a.screen
local w=an()if not de then a.autosave(c4~=a.screen)end
a.repaint(c4~=a.screen)cX()return w
end
a.quiet=nil
a.task={from=a.screen,paint=a.now(),co=coroutine.create(an),phase=1,loading=de,auto=0,taps=0,slow=0}return a.step()end
function a.busy(be)a.g=be;be:clear(0)a.oy,a.frameOn,a.err=0,nil,nil
local m=a.task
if a.failure then
a.header(c(false,'Runtime error'))
a.wrap(tostring(a.failure),110)a.text(16,620,c(false,'Tap screen to return to start'),448,20,true)return
end
local d_={'Подготовка','Ландшафт','Границы','Поселения','Дороги','Производство','Бюджеты','Население','Маршруты','Карта'}
local dZ={'Preparing','Terrain','Borders','Settlements','Roads','Industry','Budgets','Population','Routes','Map'}if not m.building and not m.hush and a.person then
local f=a.person
a.bold(16,150,a.cancel and c(false,'Stopping…')or c(false,'Time passes'),448,30,true)
a.text(16,205,a.stamp(0)..(a.busySub and('  ·  '..a.busySub)or''),448,21,true)a.line(40,246,440,246)a.text(40,262,c(false,'Money'),150,21);a.bold(198,262,a.dollars(f.cash or 0),240,22)a.bar(304,c(false,'Health'),f.health or 0,100)a.bar(346,c(false,'Energy'),f.energy or 0,100)
a.bar(388,c(false,'Food'),f.satiety or 0,100)a.bar(430,c(false,'Peace'),100-(f.stress or 0),100)a.btn(40,560,400,76,c(false,'Stop'))a.text(16,650,c(false,'or any side button'),448,17,true)return
end
a.header('Life17  '..d.ver)
if m.hush then a.text(10,340,c(false,'Drawing…'),460,30,true);return end
a.text(10,200,m.building and c(false,'Building world')or c(false,'Calculating'),460,30,true)a.text(12,285,(a.ru and d_ or dZ)[m.phase]or'...',456,23,true)
for g=1,10 do
local t=35+41*(g-1)if g<=(m.phase or 1)then a.ink(t,350,36,18)else a.box(t,350,36,18)end
end
a.box(8,706,464,75)a.text(12,729,c(false,'Cancel'),456,23,true)end
function a.home()a.stop();a.failure=nil;a.layerKey=nil;a.resetHits();d.coldHold(0)
a.inGame,a.cancel,a.dlg,a.nav,a.err=false,nil,nil,{},nil
if a.Store then a.Store.index=nil;a.Store.loadIndex()end
a.screen='start'if ctx and ctx.invalidate then ctx:invalidate()end
end
local dT={start=1,import11=1,new=1,code=1,creator=1,pick=1,letter=1,origin=1,bio_end=1,obit=1,heir=1,
map=1,world=1,place=1,hero=1,deals=1,journal=1}local bA={shift_event=1,week_report=1,friend_req=1,job_leave=1,biz_event=1,confirm=1,bio_end=1,obit=1,prison=1,escape=1,mug=1,burgle=1,way=1,front=1,story=1,world_event=1,scene=1,heir=1}local bp={map=1,world=1,place=1,hero=1,deals=1,journal=1,start=1}
local d1={press=1,jobs=1,transit=1,care=1,business=1,underworld=1,roster=1,spots=1,town_sum=1,wards=1,housing=1,life=1,mayor_office=1}function a.playing()if a.inGame==nil then return a.person~=nil and a.World~=nil and#(a.World.Cities()or{})>0 end
return a.inGame and a.person~=nil
end
d.screens.confirm=function()local F=a.dlg
if not F then a.screen=a.playing()and'place'or'start';return end
a.header(F.title)local u=a.wrap(F.text,120,444,28)u=s(u+30,320)a.btn(8,u,464,76,F.yes or c(false,'Yes'),function()a.dialogAnswer(true)end)a.btn(8,u+92,464,76,c(false,'Cancel'),function()a.dialogAnswer(false)end)
a.text(16,u+186,c(false,'Side buttons: ▼ yes, ▲ cancel'),448,17,true)end
local dI={obit=1,prison=1,plea=1,escape=1,bio_end=1,menu=1,slots=1,roster=1,bio=1,start=1,new=1,code=1,creator=1,pick=1,face=1,keys=1,letter=1,origin=1,import11=1,
diagnostics=1,confirm=1,week_report=1,friend_req=1,biz_event=1,story=1,world_event=1,scene=1,heir=1,help=1}local function c3(b)if a.inGame and a.person and a.person.alive and a.Way and a.Way.film then local E=a.Way.force(b);if E then return E end end
if dI[b]or not a.inGame or not a.person then return nil end
if not a.person.alive then return d.screens.bio_end and'bio_end'end
if a.EduLaw and(a.EduLaw.prisonDays or 0)>0 then return'prison'end
if a.Army and a.Army.locked()then return b~='hands'and'front'or nil end
if a.Runs and a.Runs.locked()then return not(b=='hands'and a.Runs.cur.broken)and'run'or nil end
if a.Way then return a.Way.force(b)end
end
local function eP()a.resetHits()a.g:clear(0)a.oy,a.toastShown,a.backFn=0,false,nil
a.pageMax,a.tabCount,a.tabActions=1,0,nil
a.screen=c3(a.screen)or a.screen
local b=a.screen
a.frameOn=(not dT[b]and a.playing())or nil
a.frameModal=bA[b]~=nil or b=='run'and a.Runs.locked()a.frameTabs=d1[b]~=nil
local an=d.screens[b]if an then
an()elseif d.mods.ui_shell and d.mods.ui_shell.drawFallback then
d.mods.ui_shell.drawFallback()else
a.header('Life17  '..d.ver)a.info(2,c(false,'Screen not loaded: ')..tostring(b))
a.bottom(a.go('start'))end
if a.screen~=b then return false end
a.oy=0
if a.frameOn and not a.frameModal and d.mods.ui_shell then d.mods.ui_shell.dock()end
if a.err and not a.toastShown then
local u=bp[b]and b~='start'and 79 or 4
a.cut(6,u,468,46);a.toast(u,46)end
a.frameOn=nil
return true
end
local function br()for N=1,4 do if eP()then return end end
end
a.redraw=br
function a.back()local h=a.nav[#a.nav]if h then a.screen=h[1]elseif a.playing()then a.screen=a.World and a.World.S(a.hero)and'place'or'map'
else a.screen='start'end
end
local function fO(a1,bc,bq)local b=a.screen
local dv=a.navFilter
a.navFilter=nil
if b==a1 or b=='confirm'then return end
for g=#a.nav,1,-1 do
local h=a.nav[g]if h[1]==b then
for m=#a.nav,g,-1 do a.nav[m]=nil end
if not dv and a.filter==bc then a.filter,a.page=h[2],h[3]end
if bp[b]then a.nav={}end
return
end
end
if bp[b]then a.nav={}elseif not bA[a1]then a.nav[#a.nav+1]={a1,bc,bq}end
if not dv and a.filter==bc then a.filter=1 end
if a.page==bq then a.page=1 end
end
local function a0(an)local a1,bc,bq=a.screen,a.filter,a.page
if a1=='confirm'and a.dlg then a1,bc,bq=a.dlg.from,a.dlg.filter,a.dlg.page end
a.navFilter=nil
local w=an()fO(a1,bc,bq)return w
end
a.act=a0
local function c5(g)local a2=(g=='up'or g=='left')and-1 or(g=='down'or g=='right')and 1 or 0
a.err=nil
if g=='back'then
if a.screen=='confirm'then a.dialogAnswer(false);return true end
if bA[a.screen]then return true end
if a.screen=='world'then a.screen='map';a.layerKey=nil;return true end
if bp[a.screen]then return false end
a.back()return true
end
if a2==0 then
if g=='ok'and a.screen=='confirm'then a.dialogAnswer(true);return true end
return false
end
if a.sideOff then return false end
if a.screen=='confirm'then a.dialogAnswer(a2==1);return true end
if not bA[a.screen]and not(a.Runs and a.Runs.locked())and a.Guide and a.Guide.press(a2==1 and'down'or'up')then return true end
if(a.pageMax or 1)>1 then
a.page=D((a.page or 1)+a2,1,a.pageMax)return true
end
if(a.tabCount or 0)>1 then
local i=(a.filter-1+a2)%a.tabCount+1
if a.tabActions and a.tabActions[i]then a.tabActions[i]()else a.filter=i;a.page=1 end
return true
end
if(a.screen=='map'or a.screen=='world')and a.World then
local bG=a.World.Cities()local bH=a.World.S(a.sel)or(a2==1 and 0 or#bG+1)for N=1,#bG do
bH=(bH-1+a2)%#bG+1
local p=bG[bH]and a.World.cityHex and a.World.cityHex(bH)if p then a.sel,a.center,a.layerKey=p,p,nil;return true end
end
return true
end
return false
end
local ce,cf
local function ci(h)local t,u=h.x or 0,h.y or 0
if h.phase=='down'then ce,cf=t,u;return true end
if h.phase~='up'then return true end
a.err=nil
local aR,r=t-(ce or h.down_x or t),u-(cf or h.down_y or u)ce,cf=nil,nil
if au(aR)+au(r)>30 and a.screen=='map'and a.World then
local n,H=a.World.xy(a.center)if au(aR)>=au(r)and au(aR)<40 then aR=aR<0 and-80 or 80 end
a.center=1+D(D(n,2,a.cols-3)-I(aR/80),2,a.cols-3)+a.cols*D(D(H,3,a.rows-4)-I(r/69),3,a.rows-4)a.layerKey=nil
return true
end
if au(aR)+au(r)>90 and(a.pageMax or 1)>1 then
local F=(au(aR)>au(r)and aR or r)<0 and 1 or-1
a.page=D((a.page or 1)+F,1,a.pageMax)return true
end
for p=1,a.hitCount do
local T=a.hits[p]if t>=T[1]and u>=T[2]and t<T[1]+T[3]and u<T[2]+T[4]then
T[5](t,u)return true
end
end
if(a.screen=='map'or a.screen=='world')and a.tileCount>0 then
for g=1,a.tileCount do
local cu=a.tiles[g]local cE,fU,fP=cu&0x1FF,(cu>>9)&0x3FF,(cu>>19)&0xFFF
local b6,cS=au(t-cE),au(u-fU)if(a.screen=='world'and b6<=230/a.cols and cS<=226/a.rows)or(a.screen=='map'and b6<=40 and cS<=46-b6*23/40)then
a.sel=fP
if a.screen=='world'or cE<36 or cE>444 then a.center=a.sel;a.screen='map'end
a.layerKey=nil
break
end
end
end
return true
end
local dn,db,ck={},nil,-1000
local function fh(h)local bR=h.phase or h.state
if bR==nil or bR=='down'or bR=='press'then dn[h.key or'']=true
elseif bR~='up'or dn[h.key or'']then return false end
local k=a.now()if k>0 and h.key==db and k-ck<250 and k>=ck then return false end
db,ck=h.key,k
return true
end
function on_load(x)ctx=x or ctx;a.canFilm=ctx and ctx.after~=nil;a.home()end
function on_tick(x)ctx=x or ctx;local m=a.task;if m and m.ticking then m.auto=m.auto+1;a.step()end end
function on_resume(x)ctx=x or ctx;if a.task then a.step()end end
function on_draw(x,be)ctx=x or ctx
if a.task or a.failure then a.busy(be);return end
a.g=be
local ae,h=pcall(br)if not ae and a.full(h)then a.clean();ae,h=pcall(br)end
a.oy,a.frameOn=0,nil
d.coldShut()a.mem()if not ae then
a.resetHits();be:clear(0)a.text(14,12,c(false,'Screen error: ')..tostring(a.screen),450,22)a.wrap(tostring(h),80,440,24)a.btn(8,500,464,70,c(false,'To the map'),function()a.nav={};a.screen=a.playing()and'map'or'start'end)
end
end
local dR=setmetatable({},{__index=function()return function()end end})local dN={houses=1,front=1,town=1,home_up=1,plant=1,run=1,fight=1,hands=1,burgle=1,mug=1,gig=1,escape=1,way=1}local function fX()local m=a.task
if not m then return end
local E=c3(a.screen);if E then a.screen=E end
local bg=d.seenScreens or{};d.seenScreens=bg
if not dN[a.screen]and(not d.shelf or bg[a.screen])then return end
bg[a.screen]=true
local b,ao=a.screen,a.g
m.hush,a.dry,a.g=true,true,dR
local ae,h=pcall(br)if not ae and a.full(h)then a.clean();a.screen=b;pcall(br)end
a.g,a.dry,m.hush=ao,nil,nil
a.oy,a.frameOn=0,nil
a.screen=b
end
local dA={map=1,world=1,town=1,home_up=1,plant=1,burgle=1,hands=1,fight=1,front=1,run=1,way=1,escape=1}
local function fH()local b=a.screen
if not dA[b]or a.bigNow==b then return end
a.bigNow=b
if b~='town'and d.mods.townart then d.mods.townart.reset()end
if b~='home_up'and a.House then a.House.forget()end
if b~='plant'and a.Plant then a.Plant.forget()end
if a.Pen then a.Pen.forget()end
d.coldDrop(40)a.gcBase=0
end
local function bs(w)if a.swapTo then local fQ=a.swapTo;a.swapTo=nil;a.task=nil;_G.L17swap(fQ);return w end
if w and a.World and a.playing()then
fH()local m=a.task;if m then m.hush=true end
a.rest()a.World.prepare()if m then m.hush=nil end
if a.inGame then fX()end
end
return w
end
a.ready=bs
function on_input(x,h)ctx=x or ctx
local aq=h.type=='key'if aq and not fh(h)then return true end
if a.failure then
if aq or h.phase=='up'then a.home()end
return true
end
if a.task then
if aq or(h.type=='pointer'and h.phase=='up')then
local m=a.task
local u=h.y or 0
if m.hush then a.step(true);return true end
if aq or(m.building and u>=706)or(not m.building and u>=545 and u<700)then
if m.building then a.home()else a.cancel=true;a.step(true)end
else
m.taps=m.taps+1;a.step(true)end
end
return true
end
if aq then
local fF=bp[a.screen]and a.screen~='world'if h.key=='back'and fF then a.err=nil;return false end
return a.run(function()return bs(a0(function()return c5(h.key)end))end,false)end
if h.type~='pointer'then return false end
if h.phase~='up'then return ci(h)end
return a.run(function()return bs(a0(function()return ci(h)end))end,false)end
function on_leave()if not a.task and not a.failure and a.Store and a.playing()and a.inGame and a.dirty then
a.Store.saveSlot(0,true)end
end
if _G.__TEST then _G.App=d;d.handlePointer=ci;d.handleKey=c5 end

end