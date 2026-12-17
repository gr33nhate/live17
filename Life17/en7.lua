return function()
local e=L17
do
local a=e.V
local G,I,v,H,x=e.math.fl,e.math.min,e.math.max,e.math.round,e.math.clamp
local d=a.L
local n,J,s,M,ad,aB=a.World,a.EduLaw,a.Scene,a.Politics,a.Know,a.Biz
local o=s.dice
local function z(w)return d(w[1],w[2])end
local function l()return a.elapsed or 0 end
local c={r={}};a.Rival=c
local cy={{false,'keeps a promise'},{false,'a sly mind'},{false,'loves money'},{false,'looks for a fight'}}c.TEMPER=cy
function c.firm(ae)for P,k in ipairs(aB.firms)do if k.id==ae then return k end end end
function c.of(k)return k and c.r[k.id]end
function c.turn(k)return v(120,aB.weekNeed(k)*(k.sellPrice or 8))end
local function ac(h)local b=h>=10000 and 500 or h>=1000 and 50 or h>=100 and 10 or 5;return v(5,H(h/b)*b)end
local function eO(k)return v(0,k.cash)+v(0,a.person.cash)end
local function aO(k,h)if eO(k)<h then a.err=d(false,'Not enough money: ')..a.dollars(h);return true end end
local function er(k)return k and not k.illegal and(k.cond or 0)>0 and not k.conserved end
local function am(q)return a.person.stats[q]or 5 end
local function aw(q,aE)return o(100)<=x(aE+am(q)*6,8,92)end
local function av(i,h)i.sh=x(i.sh+h,5,95);return d(false,' Your share ')..(h>0 and'+'or'')..h..'%.'end
local function cj(i,h)i.s=x(i.s+h,5,95)end
local function c9(i)return i.s>=75 and d(false,'rich and calm')or i.s>=50 and d(false,'stands firm')or i.s>=28 and d(false,'counts every coin')or d(false,'barely holds on')end
c.word=c9
function c.make(k,ap)local f=a.Foe.e
local i
if f and f.p=='trade'and not f.st and not f.riv then
f.riv=k.id;i={n=f.n,f=f.f,t=4,s=60+o(15),foe=true}else local h,bC=a.Foe.somebody(nil,o(2)==1);i={n=h,f=bC and true or false,t=o(4),s=x(26+o(30)+(ap or 0)*8,20,85)}end
i.sh,i.l,i.d,i.old=50,l(),-99,ap or 0
c.r[k.id]=i
return i
end
function c.mult(k)local i=c.r[k.id]if not i then return 1,1 end
if i.m=='gone'then return 1,1.06 end
local t=i.sh
local dP=I(1.1,0.36+0.0106*t)local bo=0.71+0.0033*t
if i.m=='war'then bo=bo*0.88 elseif i.m=='pact'then bo=bo*1.1 end
local j=k.fmt==1 and 0.5 or k.fmt==5 and 0.85 or 1
return 1-(1-dP)*j,1-(1-bo)*j
end
function c.pull(k,i)local p=44+(54-i.s)*0.6+((k.cond or 5)-8)*3+(k.hasManager and({0,5,10})[k.mgrTier or 1]or 4)+(k.priceMode==1 and 14 or k.priceMode==3 and-14 or 0)if i.m=='war'then p=p+(i.mine and 20 or-14)end
if i.bw and i.bw>0 then p=p+(i.b or 0)end
return x(p,5,95)end
local function ba(k)return{n=c.r[k.id].n,f=c.r[k.id].f,c=k.cid,id=k.id,m=k.name}end
local function dJ(p)local k=c.firm(p.id);return k,k and c.r[k.id]end
local function bE(k,i,e9)i.m,i.u='gone',l()+e9*7;i.sh=80;local f=a.Foe.e;if i.foe and f and not f.st then f.h=I(100,f.h+15);f.riv=nil end end
local function S(an,D,t,aY,aW)local ai={}for q,m in ipairs(aY)do ai[q]={m[1],function(g,p)local k,i=dJ(p);if not k or not i then return d(false,'That business is no more.')end;local b=m[2](k,i,g,p);if b==false then return false end;return s.say(b,p)end}end
s.add({[an]={quiet=true,must=aW,t=D,x=t,o=ai}})end
local function U(bp,bk)return{bp,bk}end
local function cZ(w,bd)return{w[1]..bd,w[2]..bd}end
s.later('rv_new:? rv_price:? rv_poach:? rv_pact:? rv_order:? rv_dirt:? rv_buy:? rv_fire:?',205,function()return aB,ad,d,J,c,M,U,a,x,o,v,aO,l,S,cZ,av,am,cj,ac,aw end)
s.later('rv_fall:? rv_back:?',206,function()return aB,c,M,U,a,o,bE,v,aO,l,S,cZ,H,av,ac end)
local function bL(...)return(e.F[8020]or e.cold(8020,function()return o,l end))(...)end
local function aP(k,bp,bk)a.log(d(false,'The rival'),k.name..': '..s.say({bp,bk},ba(k)))end
local function _(g,as)if not g.alive then return end
local bb=c.last and l()-c.last<28
for ae in pairs(c.r)do local k=c.firm(ae);if not k or(k.cond or 0)<=0 then if c.r[ae].foe and a.Foe.e then a.Foe.e.riv=nil end;c.r[ae]=nil end end
for P,k in ipairs(aB.firms)do if er(k)then
local i=c.r[k.id]k.age=(k.age or 0)+1
if not i then
if k.age>=8 then c.make(k);if not bb and not s.q[1]and s.push('rv_new',ba(k))then c.last=l();bb=true end end
elseif i.m=='gone'then
if l()>=i.u then local h=(i.old or 0)+1;i=c.make(k,h);if not bb and not s.q[1]and s.push('rv_new',ba(k))then c.last=l();bb=true end end
else
if i.bw then i.bw=i.bw-1;if i.bw<=0 then i.b,i.bw=nil,nil end end
local cn=c.pull(k,i)i.sh=x(i.sh+x((cn-i.sh)*0.12,-4,4)+o(5)-3,5,95)i.s=x(i.s+(50-i.sh)*0.012+(i.m=='war'and-0.9 or 0)+(i.s<45 and 0.3 or i.s<64 and 0.16 or i.s>78 and-0.12 or 0),5,95)
if i.m=='war'and l()>=i.u then i.m,i.mine=nil,nil;aP(k,'война цен кончилась. Оба выдохнули и посчитали убытки.','the price war is over. Both sides breathed out and counted their losses.')end
if i.m=='pact'then
if o(1000)<=11 then i.m=nil;i.sh=x(i.sh-4,5,95);J.openCase(k.cid,d(false,'Price fixing'),ac(c.turn(k)*0.9),10,3);aP(k,'о сговоре узнали. Кот молчал, заговорил бухгалтер.','the pact came out. The cat kept quiet; the bookkeeper did not.')
elseif i.t==2 and o(100)<=2 then i.m=nil;i.sh=x(i.sh-12,5,95);aP(k,'{n} тайком {сбросил|сбросила} цену. Вот и весь сговор.','{n} quietly cut the price. So much for the pact.')elseif l()>=i.u then i.m=nil;aP(k,'срок уговора вышел, цены снова у каждого свои.','the agreement has run out; each sets his own prices again.')end
end
if not bb and not s.q[1]and l()-(i.l or 0)>(i.s<=12 and 14 or 84)and o(5)==1 then
local j=bL(k,i)if j then local p=ba(k);if j=='rv_buy'then p.sum=ac(c.value(k)*(0.8+i.s/200));p.m=a.dollars(p.sum)end
if s.push(j,p)then i.l,i.last,c.last=l(),j,l();bb=true end end
end
end
end end
end
function c.value(k)local B=aB.FORMATS[k.fmt];return B[4]*(k.cond or 5)/10*(0.6+0.2*(k.level or 1))+(k.stock or 0)*(k.unitCost or 0)end
c.DO={{{false,'Advertise all over town'},function(k)return ac(c.turn(k)*0.2)end,function()return 100 end,
function(k,i)i.b,i.bw=10,10;return U('На каждом столбе ваше имя. Столбы довольны.','Your name is on every post. The posts are pleased.'),av(i,7)end},{{false,'A price war, 8 weeks'},function()return 0 end,function()return 100 end,
function(k,i)i.m,i.u,i.mine='war',l()+56,true;return U('Вы уронили цены. Прибыли почти не будет, но и {n} теряет каждый день.','You dropped your prices. There will be hardly any profit, but {n} bleeds every day too.'),''end,function(i)return i.m~='war'end},
{{false,'Poach the foreman'},function(k)return ac(c.turn(k)*0.3)end,function()return x(20+am(5)*6,8,90)end,function(k,i)cj(i,-13);i.b,i.bw=8,16;return U('Мастер перешёл улицу со своим молотком. {n} {смотрел|смотрела} из окна.','The foreman crossed the street with his hammer. {n} watched from the window.'),av(i,6)end,
function(k,i)return U('Мастер взял задаток и купил на него велосипед. Ездит мимо вас на работу, туда.','The foreman took the advance and bought a bicycle. He rides past you to work, over there.'),''end},{{false,'Start a rumour'},function()return 0 end,function()return x(16+am(4)*6,8,88)end,
function(k,i)cj(i,-8);i.k=(i.k or 0)-1;return U('К вечеру город знал, что у {g} в муке мыши. К утру мыши носили фамилию {g}.','By evening the town knew there were mice in the flour opposite. By morning the mice had {n}\'s surname.'),av(i,8)end,
function(k,i)M.addFame(k.cid,-5);i.k=(i.k or 0)-1;return U('Слух обошёл город и вернулся с вашим именем. Мыши теперь у вас.','The rumour went round the town and came back with your name on it. The mice are yours now.'),av(i,-7)end},{{false,'Offer one price for both'},function()return 0 end,function(k,i)return x(18+am(5)*5+(i.k or 0)*8+(i.t==3 and 18 or i.t==4 and-20 or 0),4,92)end,
function(k,i)i.m,i.u,i.mine='pact',l()+364,nil;return U('{n} {закрыл|закрыла} ставни и {пожал|пожала} вам руку. Год вы берёте дороже. Если узнают, будет суд.','{n} closed the shutters and shook your hand. For a year you charge more. If it comes out, there will be a trial.'),''end,
function(k,i)return U('«Я подумаю», {сказал|сказала} {n} и {подумал|подумала} вслух, при покупателях.','"I will think about it," said {n}, and thought aloud, in front of the customers.'),av(i,-2)end,function(i)return not i.m end},}function c.act(...)return(e.F[8021]or e.cold(8021,function()return e,aB,d,c,s,z,a,o,aO,l,ba end))(...)end
function c.ask(k)local i=c.of(k);return c.turn(k)*(2.5+i.s/10)*({1,1.25,0.95,1.2})[i.t]*v(0.7,1-0.06*(i.k or 0))end
function c.bid(...)return(e.F[8022]or e.cold(8022,function()return e,aB,d,c,M,U,s,a,o,bE,aO,l,ba end))(...)end
local function ah(...)return(e.F[8023]or e.cold(8023,function()return aB,d,c,z,cy,a,x,G,v,l,H,ac,c9 end))(...)end
function c.show()c.say,c.sum=nil,nil;a.screen='rival'end
function c.button(k)local i=c.of(k);if k.illegal then return d(false,'No rivals')end
return i and i.m~='gone'and d(false,'The rival across the street: your share ')..H(i.sh)..'%'or d(false,'No rivals yet')end
e.reg('rival',{reset=function()c.r,c.last,c.say,c.sum={},nil,nil,nil end,week_end=_,
extra=function()local ai={};for ae,i in pairs(c.r)do i.id=ae;ai[#ai+1]=i end;table.sort(ai,function(p,E)return p.id<E.id end);return{r=ai,l=c.last}end,setExtra=function(t)c.r={};for P,i in ipairs(t.r or{})do c.r[i.id]=i end;c.last,c.say,c.sum=t.l,nil,nil end,screens={rival=ah}})
end
do
local a=e.V
local G,I,v,H,x=e.math.fl,e.math.min,e.math.max,e.math.round,e.math.clamp
local d=a.L
local n,J,s,M,ad,a0=a.World,a.EduLaw,a.Scene,a.Politics,a.Know,a.Civic
local o=s.dice
local function z(w)return d(w[1],w[2])end
local function l()return a.elapsed or 0 end
local function aI(W)return n.title(n.Cities()[W])end
local c={s={r={},n=1}};a.Mogul=c
c.BANK,c.PAPER,c.CHARTER=80000,25000,12000
local function ac(h)local b=h>=1e6 and 50000 or h>=1e5 and 5000 or h>=1e4 and 500 or h>=1000 and 50 or 5;return v(5,H(h/b)*b)end
c.sum=ac
local function aQ(h)local g=a.person;if g.cash<h then a.err=d(false,'You need ')..a.dollars(h)..'.';return true end end
local function az(h)a.person.cash=v(0,a.person.cash-h)end
local function am(q)return a.person.stats[q]or 5 end
local function aw(q,aE)return o(100)<=x(aE+am(q)*6,6,93)end
local function bB(W)return a0.econState(n.Cities()[W]).id end
local function aM(Y,b)a.log(Y,b)end
local function cm(h)return h>1000 and H(1000+(h-1000)*0.67)or h end
function c.worth()local b,h=c.s,0;if b.b then h=h+c.bankValue(b.b)end;if b.p then h=h+c.paperValue(b.p)end;for P,i in ipairs(b.r)do h=h+c.railValue(i)end;return h end
local br={{{false,'with care'},0.5,0.135,0.4,2},{{false,'like everybody'},0.74,0.138,1,6},{{false,'greedily'},0.88,0.152,1.25,7}}c.LEND=br
function c.loans(E)return v(0,H((E.cap+E.dep)*br[E.lv][2])-(E.own or 0))end
function c.vault(E)return v(0,E.cap+E.dep-c.loans(E)-(E.own or 0))end
function c.bankValue(E)return v(0,H(E.cap*(0.75+E.tr/250)-(E.own or 0)))end
function c.openBank(...)return(e.F[8024]or e.cold(8024,function()return e,d,c,M,a,n,x,G,aM,az,aQ,aI end))(...)end
function c.depTarget(E)return I(E.cap*(0.6+0.085*E.tr),M.flow(E.c).pay*2)end
function c.ruin(...)return(e.F[8025]or e.cold(8025,function()return d,J,c,M,a,aM,v,I,az,H,ac,aI end))(...)end
local function dG(...)return(e.F[8026]or e.cold(8026,function()return d,br,c,s,a,x,o,bB,aM,v,H,cm end))(...)end
function c.run(E)local h=ac(E.dep*(30+o(30))/100);return s.push('mg_run',{c=E.c,sum=h,m=a.dollars(h)})end
local function eJ(...)return(e.F[8027]or e.cold(8027,function()return d,c,a,x,v,az end))(...)end
function c.move(h)local E,g=c.s.b,a.person;if not E then return false end
if h>0 then if aQ(h)then return false end elseif E.cap+h<v(20000,E.dep*0.08)or c.vault(E)<-h then a.err=d(false,'The law wants 8% of the deposits in your own money, and it must lie in the vault, not in loans.');return false end
return e.tx(function()g.cash=g.cash-h;E.cap=E.cap+h;return true end)end
function c.borrow(...)return(e.F[8028]or e.cold(8028,function()return e,d,c,a,I,aQ end))(...)end
local function bc(W)return M.flow(W).pay/1000 end
function c.railFull(p,E,eB)return 28*math.sqrt(bc(p)+bc(E))*(0.75+I(eB,14)/16)end
local function eQ(p,E,cd)
local h=0
for j=2,#cd do local q=cd[j];h=h+(({1,1.45,2.3})[n.T(q)or 1]or 1)+(n.stream(q,cd[j-1])and 0.8 or 0)end
return ac((h*21000+60000)*(0.55+math.sqrt(bc(p)+bc(E))/150))end
function c.find(ae)for j,i in ipairs(c.s.r)do if i.id==ae then return i,j end end end
function c.routes(...)return(e.F[8029]or e.cold(8029,function()return c,a,n,l,eQ,H end))(...)end
local bU={[-1]={{false,'cheap'},0.82,1.14},[0]={{false,'usual'},1,1},[1]={{false,'dear'},1.22,0.79}}
c.FARE=bU
function c.take(i)local k=bU[i.fare or 0]local j=({boom=1.18,stable=1,stagnant=0.9,decline=0.66})local bD=i.full*((j[bB(i.a)]or 1)+(j[bB(i.b)]or 1))/2
return bD*k[2]*I(1.05,k[3])*(0.7+0.03*i.q),bD*0.34+i.cost*0.034/52
end
function c.railValue(i)return H(i.p<100 and(i.paid or 0)*0.45 or i.cost*(0.45+0.04*i.q))end
function c.railFix(i)return ac(i.cost*0.009*(10-i.q))end
function c.lay(...)return(e.F[8030]or e.cold(8030,function()return e,d,c,a,n,aM,az,H,aQ,ac end))(...)end
function c.line(i)return aI(i.a)..' – '..aI(i.b)end
local function eR(...)return(e.F[8031]or e.cold(8031,function()return a0,d,c,M,s,n,o,aM,v,I,l,az,H,cm end))(...)end
local cz={{{false,'honest'},1},{{false,'loud'},1},{{false,'as told'},1}}c.TONE=cz
function c.readers(W)local h,dM=0,n.Cities()[W].country;for q,D in ipairs(n.Cities())do if not D.ghost and D.d then h=h+(D.d.work or 0)^0.7*(q==W and 2.2 or D.country==dM and 1 or 0.25)end end;return 58*math.sqrt(h)end
function c.paperTarget(m)local h=m.reach or 3000;return h*(m.tone==1 and 0.25+m.cr/110 or m.tone==2 and 0.45+m.cr/130 or 0.4+m.cr/220)*(1+I(0.3,(m.star or 0)/100))end
function c.paperValue(m)return H(6000+m.circ*2.6*(0.5+m.cr/100))end
local function eI(...)return(e.F[8032]or e.cold(8032,function()return c,M,s,x,o,bB,G,v,l,az,H,cm end))(...)end
function c.suit(m,fa)local h=a.Foe.somebody(nil,o(2)==1);local T=ac(1500+m.circ*0.35);return s.push('mg_suit',{n=fa or h,c=m.c,sum=T,m=a.dollars(T)})end
function c.openPaper(...)return(e.F[8033]or e.cold(8033,function()return e,d,c,a,n,aM,az,H,aQ,aI end))(...)end
local function b6()if not a.Rival then return end;for P,k in ipairs(a.Biz.firms)do local i=a.Rival.of(k);if i and i.m~='gone'then return k,i end end end
c.DO={{{false,'An investigation'},function()return x(28+am(4)*6,10,92)end,function(m)m.cr=I(97,m.cr+9);m.circ=H(m.circ*1.08);M.addFame(m.c,6);return d(false,'You found a bridge built twice, both times on paper. The issue was read aloud. Credit +9.')end,function(m)
c.suit(m);return d(false,'The bridge turned out to be there. The contractor came with a ruler and a lawyer.')end},{{false,'A sensation out of nothing'},function()return x(45+am(5)*5,10,94)end,function(m)
m.circ=H(m.circ*1.16);m.cr=v(3,m.cr-8);return d(false,'"Fish foretells weather." Sold out by nine. The fish is asked for an interview. Credit -8.')end,function(m)
m.cr=v(3,m.cr-13);return d(false,'The fish was wrong and the whole town went out without umbrellas. Credit -13.')end},{{false,'The owner\'s portrait on page one'},function(m)return x(20+H(m.cr*0.6)+am(5)*2,10,94)end,function(m)
for F,D in ipairs(n.Cities())do if not D.ghost and(F==m.c or D.country==n.Cities()[m.c].country)then M.addFame(F,F==m.c and 12 or 6)end end;m.cr=v(3,m.cr-4);return d(false,'You are recognised in the street. It is a good portrait: the artist did not draw it from you. Your fame grew all over the country.')end,function(m)
m.cr=v(3,m.cr-7);M.addFame(m.c,-4);return d(false,'By evening every portrait had a moustache drawn on, even those that already had one.')end},{{false,'Sink the rival'},function(m)return x(25+H(m.cr*0.4)+am(4)*3,8,92)end,function(m)
local k,i=b6();i.s=v(5,i.s-18);i.sh=I(95,i.sh+9);m.cr=v(3,m.cr-5);return d(false,'The article was called "Who scrubs the floor at ')..i.n..d(false,'\'s". Nobody. The buyers crossed the street.')end,function(m)
local P,i=b6();m.cr=v(3,m.cr-9);c.suit(m,i.n);return d(false,'The floor was clean. You were invited to check it, and then sued.')end,function()return b6()~=nil end,{false,'no business rivals'}},
{{false,'Calm the bank\'s depositors'},function(m)return x(15+H(m.cr*0.8),8,95)end,function(m)local E=c.s.b;E.tr=I(95,E.tr+12);m.cr=v(3,m.cr-3);return d(false,'"Vault inspected: full, dry, free of mice." People brought their money back. Trust in the bank +12.')end,function(m)
local E=c.s.b;E.tr=v(2,E.tr-8);return d(false,'The town wondered why the paper should write about mice at all. Trust in the bank -8.')end,function()return c.s.b~=nil end,{false,'no bank of your own'}},
}function c.act(q)local m,B=c.s.p,c.DO[q]if not m or not B or l()-(m.d or-99)<14 then return false end
if B[5]and not B[5]()then a.err=d(false,'Not possible: ')..z(B[6])..'.';return false end
if not a.Week.spend(120)then return false end
return e.tx(function()m.d=l();local bP=o(100)<=B[2](m);c.say=(bP and B[3]or B[4])(m);aM(d(false,'The newspaper'),z(B[1])..'. '..c.say);return true end)
end
local function S(an,D,t,aY,aW)local ai={}for q,m in ipairs(aY)do ai[q]={m[1],function(g,p)local b=m[2](g,p);if b==false then return false end;return type(b)=='table'and s.say(b,p)or b end}end
s.add({[an]={quiet=true,must=aW,t=D,x=t,o=ai}})
end
local function dF()return c.s.b end
local function cY()return c.s.p end
local function bW()return d(false,'It is no longer your business. You listened and went to lunch.')end
local function e3(h)local E=c.s.b;E.tr=x(E.tr+h,2,95);return d(false,' Trust in the bank ')..(h>0 and'+'or'')..h..'.'end
local function cI(h)local m=c.s.p;m.cr=x(m.cr+h,3,97);return d(false,' Credit of the paper ')..(h>0 and'+'or'')..h..'.'end
s.later('mg_run:? mg_clerk:? mg_min:? mg_widow:?',207,function()return bW,d,J,c,M,a,dF,o,v,S,eJ,H,ac,e3,aw end)
local function bn(p)return c.find(p.id)end
s.later('mg_open:? mg_hill:? mg_gran:? mg_strike:? mg_snow:? mg_crash:? mg_suit:? mg_dirt:?',208,function()return bW,ad,d,J,c,M,a,x,cI,o,bn,v,I,l,S,cY,az,H,aQ,am,ac,aw end)s.later('mg_cens:? mg_star:?',209,function()return bW,ad,d,a,cI,v,I,S,cY,az,H,aQ,ac,aw end)
local function eT()local b,C=c.s,{}if b.b then for P,j in ipairs({'mg_clerk','mg_min','mg_widow'})do C[#C+1]={j,b.b.c}end end
if b.p then for P,j in ipairs({'mg_dirt','mg_cens','mg_star'})do C[#C+1]={j,b.p.c}end end
for P,i in ipairs(b.r)do
if i.p<100 then for P,j in ipairs({'mg_hill','mg_gran'})do C[#C+1]={j,i.a,i.id}end
else C[#C+1]={'mg_strike',i.a,i.id};if a.season==4 or a.season==1 and a.current and a.current()<=2 then C[#C+1]={'mg_snow',i.a,i.id}end end
end
for q=#C,1,-1 do if C[q][1]==b.last then table.remove(C,q)end end
return C[1]and C[o(#C)]end
local function _(g,as)if not g.alive then return end
local b=c.s
if b.b then dG(b.b,as)end
for P,i in ipairs(b.r)do eR(i,g,as)end
if b.p then eI(b.p,g,as)end
if l()-(b.day or-99)>=70 and not s.q[1]and o(5)==1 then
local j=eT()if j then
local h,k=a.Foe.somebody(nil,o(2)==1);local T=b.b and ac(b.b.cap*0.12)or 0
if s.push(j[1],{n=h,f=k and true or false,c=j[2],id=j[3],sum=T,m=a.dollars(T)})then b.day,b.last=l(),j[1]end
end
end
end
function c.heir()local b=c.s;if b.b then b.b.tr=v(15,b.b.tr-15);b.b.own=0 end;if b.p then b.p.cr=v(10,b.p.cr-10)end end
function c.sell(...)return(e.F[8034]or e.cold(8034,function()return e,d,c,a,aM end))(...)end
local function bu(D,t,aj,cq)return function()a.confirm(D,t,aj,cq)end end
local function b0(u,aF,h,e2,bd)a.text(16,u,aF,200,18);a.box(216,u+4,180,14);a.ink(218,u+6,G(176*x(h/e2,0,1)),10);a.text(404,u,bd or tostring(H(h)),66,18)end
local function d8(...)return(e.F[8035]or e.cold(8035,function()return d,c,a,G,l,aI end))(...)end
local function dR(...)return(e.F[8036]or e.cold(8036,function()return e,d,br,c,z,a,bu,b0,aI end))(...)end
local function ef(...)return(e.F[8037]or e.cold(8037,function()return d,c,a,n,bu,v,ac,aI end))(...)end
local function d7(...)return(e.F[8038]or e.cold(8038,function()return e,bU,d,c,z,a,bu,b0,G,l,az,H,aQ end))(...)end
local function ec(...)return(e.F[8039]or e.cold(8039,function()return e,d,c,z,cz,a,bu,b0,v,l,aI end))(...)end
e.reg('mogul',{reset=function()c.s,c.cache,c.say,c.id={r={},n=1},nil,nil,nil end,week_end=_,extra=function()return{s=c.s}end,setExtra=function(t)c.s,c.cache,c.say=t.s or{},nil,nil;c.s.r,c.s.n=c.s.r or{},c.s.n or 1
if#n.Cities()>0 then for P,i in ipairs(c.s.r)do if i.p>=100 and i.path then n.layRail(i.path)end end;for P,m in ipairs(c.s.old or{})do n.layRail(m)end end end,city_mod=function(D)for P,i in ipairs(c.s.r)do if i.p>=100 and(i.a==D.id or i.b==D.id)then D.econMod=(D.econMod or 0)+6 end end end,
deal_cards=function(ag)local b,g=c.s,a.person
local cQ=b.b or b.p or b.r[1]if cQ or g and g.cash>=12000 then table.insert(ag,I(#ag+1,4),{d(false,'Big stakes: ')..(cQ and a.money(c.worth())or d(false,'a bank, a newspaper, a railway')),function()a.screen='mogul'end})end end,
screens={mogul=d8,mg_bank=dR,mg_rails=ef,mg_line=d7,mg_paper=ec},})
end
do
local a=e.V
local G,I,v,H,x=e.math.fl,e.math.min,e.math.max,e.math.round,e.math.clamp
local d=a.L
local n,J,s,M,L,ad=a.World,a.EduLaw,a.Scene,a.Politics,a.Hero,a.Know
local o=s.dice
local function z(w)return d(w[1],w[2])end
local function l()return a.elapsed or 0 end
local A={next=60};a.Pal=A
local dm={n='?',f=false,by=1900,k='sea',r=1,cl=0,b=0,c=1,hist={},used={}}local function U()return A.e or dm end
local a4={doc={{false,'orderly'},{false,'medical assistant'},{false,'doctor'},{false,'head doctor'}},
law={{false,'copying clerk'},{false,'lawyer\'s assistant'},{false,'lawyer'},{false,'famous lawyer'}},sea={{false,'ship\'s hand'},{false,'sailor'},{false,'navigator'},{false,'captain'}},
stage={{false,'prompter'},{false,'small-part actor'},{false,'actor on the bill'},{false,'film star'}},}local dl={'doc','law','sea','stage'}function A.title(f)f=f or U();return z(a4[f.k][f.r])end
function A.age(f)return a.year-(f or U()).by end
function A.alive()return A.e and not A.e.st end
local function aa()return n.S(a.hero)==U().c end
local function aG(b)local Y=U().hist;Y[#Y+1]={a.year,b};if#Y>6 then table.remove(Y,1)end end
local function aN(h)local f=U();f.cl=x(f.cl+(h>0 and f.cl>60 and v(1,H(h*(105-f.cl)/45))or h),0,100);return h>=8 and d(false,' The friendship is stronger.')or h<=-8 and d(false,' There is a chill between you.')or''end
local function aO(g,h)if g.cash<h then a.err=d(false,'Not enough money: ')..a.dollars(h)..'.';return true end end
local function bI(av,cb,aA)return v(cb,I(H(a.person.cash*av),aA or 20000))end
local function aw(q,aE)return o(100)<=x(aE+((a.person.stats or{})[q]or 5)*6,8,93)end
local function bv(g,bH,eY)g.mood=x((g.mood or 60)+bH,0,100);g.stress=x((g.stress or 0)+(eY or 0),0,100)end
local function ca()local f=U();return({40,120,350,900})[f.r]end
A.lend=ca
function A.make(h,k,b3)local F=n.S(a.hero)or a.person.home
A.e={n=h,f=k and true or false,by=a.year-x(L.age(a.person)-3+o(5),16,70),k=dl[o(4)],r=1,cl=b3,b=l(),c=F,hist={},used={}}A.next=l()+170+o(150);aG(d(false,'You met'))a.Past.add(d(false,'A friend was made: ')..h..'.',true)
end
local function S(an,D,t,aY,aW)local ai={}for q,m in ipairs(aY)do ai[q]={m[1],function(g,p)p.v=p.v or 20;local b=m[2];if type(b)=='function'then b=b(g,p)end
if b==false then return false end
if m[4]then bv(g,m[4],m[5])end
local bd=m[3]and aN(m[3])or''
return(type(b)=='table'and s.say(b,p)or b)..bd end}end
s.add({[an]={must=aW,t=D,x=t,o=ai}})end
local function eF(b3,b)return function(P,p)A.make(p.n,p.f,b3);return s.say(b,p)..' '..d(false,'You have a friend now: Affairs, Friend.')end end
local function eA(b)return function(P,p)A.next=l()+200+o(200);return s.say(b,p)end end
s.later('pl_rain:? pl_dog:? pl_tick:? pl_money:? pl_home:? pl_alibi:? pl_wed:? pl_show:? pl_drink:? pl_love:? pl_blood:? pl_bet:?',210,function()return d,J,A,U,s,a,n,bv,x,o,eA,v,eF,aN,aO,l,S,bI,H,aw end)s.later('pl_god:? pl_fish:? pl_word:? pl_jail:? pl_poor:? pl_ill:? pl_foe:? pl_repay:? pl_late:? pl_mine:? pl_far:? pl_bench:?',211,function()return d,J,A,U,s,a,n,x,o,v,I,aO,l,S,H,aw end)s.later('pl_last:? pl_dead:? pl_son:?',212,function()return ad,d,A,s,a,n,v,S end)
local function au(j,w)local f=U();return s.push(j,{n=f.n,f=f.f,c=f.c,v=w,m=w and a.dollars(w)or nil})end
function A.gone()local f=A.e;if not f or f.st=='dead'then return end
f.st,f.end_='dead',a.year;A.next=l()+1100+o(700);aG(d(false,'Farewell'))
a.Past.add(d(false,'The best friend has died: ')..f.n..'.',true)end
function A.options()local f,g,aq=U(),a.person,{}local ay=L.age(g)local function O(j,h,aA)if j~=f.last and(f.used[j]or 0)<(aA or 2)then for P=1,h do aq[#aq+1]=j end end end
O('pl_fish',2,3);O('pl_home',1,1);O('pl_drink',f.r>=2 and 2 or 1);O('pl_blood',1,1);O('pl_alibi',ay<50 and 2 or 1,1)if not f.owe then O('pl_money',3)end
if f.r<4 then O('pl_show',3)end
if not f.wed and ay>=22 and ay<50 then O('pl_wed',3,1)end
if g.cash>=60 then O('pl_bet',2,1)end
if g.cash>=2000 or ay>=35 then O('pl_word',1,3)end
local aV=a.Family
if aV and aV.p and aV.p.st>=2 and l()-f.b>1400 then O('pl_love',1,1)end
if aV and aV.kids[1]and aV.kidAge(aV.kids[1])<12 then O('pl_god',4,1)end
if a.Foe.alive()and a.Foe.e.h>=30 then O('pl_foe',3,1)end
if ay>=58 then O('pl_bench',4)end
return aq
end
local dv={pl_money={0.12,15},pl_bet={0.15,40},pl_blood={0.06,25}}local function _(g)if not g.alive or a.noEvents or s.q[1]or a.Trip and a.Trip.away()or a.Army and a.Army.f then return end
local f=A.e
if(J.prisonDays or 0)>0 then
if A.alive()and f.cl>=25 and(f.jail or-999)<l()-300 and o(3)==1 then f.jail=l();au('pl_jail');aG(d(false,'A prison visit'))end
return
end
local W=n.S(a.hero);if not W then return end
if A.left then local Y=A.left;A.left=nil;s.push('pl_son',Y);return end
if not f or f.st=='dead'then
if l()>=A.next and L.age(g)>=17 and L.age(g)<(f and 45 or 62)then
local h,k=a.Foe.somebody(nil,o(2)==1)if s.push(({'pl_rain','pl_dog','pl_tick'})[o(3)],{n=h,f=k,c=W})then A.next=l()+200 end
end
return
end
if f.st=='lost'then if l()>=A.next and(f.far or 0)<3 then f.far=(f.far or 0)+1;A.next=l()+1500;au('pl_far',20)end;return end
if f.cl>=35 and l()-(f.aid or-999)>420 then
if g.cash<8 and not f.me then f.aid=l();au('pl_poor',10+10*f.r);aG(d(false,'Help with money'));return end
if g.health<35 and f.c==W then f.aid=l();au('pl_ill');aG(d(false,'Broth in illness'));return end
end
if f.owe and l()>=(f.od or 0)then local h=f.owe;f.owe,f.od=nil,nil;au(o(100)<=45+f.r*8+G(f.cl/5)and'pl_repay'or'pl_late',h);return end
if f.me and l()>=(f.md or 0)then f.md=l()+200;au('pl_mine',f.me);return end
if l()<A.next or f.c~=W then return end
f.told=(f.told or 0)+1;A.next=l()+200+o(240)+I(f.told,18)*24
local aq=A.options();if not aq[1]then return end
local j=aq[o(#aq)]f.used[j]=(f.used[j]or 0)+1;f.last=j;if j=='pl_wed'then f.wed=a.year end
local b=dv[j]if au(j,b and bI(b[1],b[2])or nil)then aG(z(s.defs[j].t))end
end
local function fc()local f,g=A.e,a.person
if not f or f.st=='dead'then return end
local p=A.age(f)if p>57 and o(1000)<=(p-56)*11 then
local bO=f.st
if not bO and g.alive and n.S(a.hero)==f.c and f.cl>=45 and not a.noEvents and(J.prisonDays or 0)==0 and au('pl_last')then return end
A.gone();if not bO and g.alive then au('pl_dead')end
return
end
if f.st then return end
if f.r<4 and o(100)<=16 then f.r=f.r+1;aG(d(false,'Now ')..A.title(f));a.log(d(false,'A friend'),f.n..d(false,': now ')..A.title(f)..'.')elseif f.r>1 and o(100)<=7 then f.r=f.r-1;aG(d(false,'A bad patch'))end
f.cl=v(0,f.cl-(l()-(f.did or f.b)>300 and 9 or 4)-G(f.cl/12))if f.cl>12 and f.cl<28 then a.log(d(false,'A friend'),f.n..d(false,' writes less and less. High time to turn up.'))end
if f.cl<=12 then f.st='lost';A.next=l()+1000+o(1200);aG(d(false,'You drifted apart'));a.log(d(false,'A friend'),f.n..d(false,' does not write any more. Nobody quarrelled, it just happened.'));a.Past.add(d(false,'Drifted apart from a friend: ')..f.n..'.')end
end
function A.heir(aF)local f=A.e
A.left=A.alive()and f.cl>=35 and{n=f.n,f=f.f,m=aF,v=bI(0.05,60,3000)}or nil
A.e=nil;A.next=l()+120+o(200)end
local eE=J.mercy
function J.mercy(ar)local h,ax=eE(ar);local f=A.e
if A.alive()and f.k=='law'and f.r>=2 and f.cl>=35 and(n.Cities()[f.c]or{}).country==ar.country then h=h+4+f.r*3 end
return h,ax
end
local bn=a.Story.epitaphLine
function a.Story.epitaphLine()local b,f=bn(),A.e
if not A.alive()or f.cl<55 or a.person.alive then return b end
return(b and b..' 'or'')..d(false,'The last to leave the grave was a friend: ')..f.n..'.'
end
local bV={doc={{false,'Ask to be treated'},function(g,f)if g.health>=90 then return nil,d(false,'You are well, and were shown out of the surgery.')end;g.health=I(100,g.health+8+f.r*5);if f.r>=3 then a.Body.heal()end;return d(false,'Your heart was listened to, your knee was tapped, and you were scolded for everything at once. Your health is better.')end},
law={{false,'Ask for help with a trial'},function(g,f)local ar=J.legalCase;if not ar or ar.helped then return nil,ar and d(false,'All that can be done in this case has been done.')or d(false,'You have no trial, thank heaven.')end;ar.helped=1;local j=0.9-f.r*0.1;ar.fine=H(ar.fine*j);ar.prisonDays=H(ar.prisonDays*j);return d(false,'Three mistakes were found in the papers, and one love letter of the prosecutor\'s. The term and the fine are smaller.')end},
sea={{false,'Ask for a curiosity to sell'},function(g,f)local h=H(12*f.r*f.r*(0.5+o(100)/70));g.cash=g.cash+h;return d(false,'You got a parrot that swears in three languages. A priest bought it for ')..a.dollars(h)..'.'end},
stage={{false,'Ask to be mentioned from the stage'},function(g,f)local F=n.S(a.hero)or f.c;if M.getFame(F)>=75 then return nil,d(false,'You are known already, and the audience asks for quiet.')end;M.addFame(F,2+f.r*2);return d(false,'Hamlet thanked you before dying. The house turned round. Your fame has grown.')end},
}A.FAVOUR=bV
A.DO={{{false,'Spend an evening together'},true,nil,function(g,f)aN(9);bv(g,10,-12);local b={{false,'You played draughts for flicks on the forehead. Yours is red.'},{false,'You mended a stool. Now it is two stools, each with a leg too few.'},{false,'You argued which is stronger, a whale or a locomotive. You asked a passer-by, and he stayed until midnight.'},{false,'You cooked by the book. The book suffered too.'}};return z(b[o(#b)])end},
{{false,'Write a letter'},false,nil,function(g,f)aN(6);bv(g,4,-6);return d(false,'You wrote about the weather and it came out about life. The answer came in a week, with a jam stain.')end},
{{false,'Give a present'},true,function()return bI(0.02,5,2000)end,function(g,f,h)aN(g.cash+h<100 and 14 or 10);return d(false,'It was the very thing nobody had dared mention for five years. It stands in full view, and no one may touch it.')end},
{{false,'Ask for a loan'},false,nil,function(g,f)if f.me then return nil,d(false,'The last debt is still in the notebook.')elseif f.owe then return nil,d(false,'Your friend already owes you.')elseif f.cl<30 then return nil,d(false,'You are not close enough for such a request.')end
local h=ca();g.cash=g.cash+h;f.me,f.md=h,l()+365;aN(-3);return d(false,'It was given at once, with the face turned away so that you would not say thanks. For a year: ')..a.dollars(h)..'.'end},
{nil,false,nil,function(g,f)if f.cl<40 then return nil,d(false,'One asks this of a close friend.')elseif l()-(f.fav or-999)<180 then return nil,d(false,'You asked not long ago. A friendship is not a shop.')end
local b,ax=bV[f.k][2](g,f);if not b then return nil,ax end;f.fav=l();aN(-2);return b end},{{false,'Pay back the debt'},false,function()return U().me or 0 end,function(g,f)f.me,f.md=nil,nil;aN(8);return d(false,'You paid early. You were looked over in case you were ill.')end},
}function A.name(q)return z(A.DO[q][1]or bV[U().k][1])end
function A.ready()return A.alive()and l()-(U().did or-99)>=14 end
function A.doit(...)return(e.F[8040]or e.cold(8040,function()return e,d,J,A,a,n,aa,aO,l end))(...)end
local function bH(f)return f.st=='dead'and d(false,'in loving memory')or f.st and d(false,'out of touch')or f.cl>=80 and d(false,'like family')or f.cl>=55 and d(false,'a close friend')or f.cl>=30 and d(false,'a good friend')or d(false,'drifting away')end
local function ah(...)return(e.F[8041]or e.cold(8041,function()return d,A,a,n,G,aa,ca,v,bH,l end))(...)end
e.reg('friend',{reset=function()A.e,A.next,A.left,A.say=nil,20+o(70),nil,nil end,week_end=_,year_end=fc,extra=function()return{e=A.e,n=A.next,l=A.left}end,
setExtra=function(t)A.e,A.next,A.left,A.say=t.e,t.n or l()+40,t.l,nil;if A.e then A.e.hist,A.e.used=A.e.hist or{},A.e.used or{}end end,deal_cards=function(ag)local f=A.e;if f then table.insert(ag,I(#ag+1,3),{d(false,'Friend: ')..f.n..' · '..bH(f),function()A.say=nil;a.screen='friend'end})end end,
screens={friend=ah},})
end
do
local a=e.V
local G,I,v,H,x=e.math.fl,e.math.min,e.math.max,e.math.round,e.math.clamp
local d=a.L
local n,J,s,M,L,ad,X=a.World,a.EduLaw,a.Scene,a.Politics,a.Hero,a.Know,a.Odds
local o=s.dice
local function z(w)return d(w[1],w[2])end
local function l()return a.elapsed or 0 end
local r={last=-99};a.Tale=r
function r.page(an,D,t,aY,aW)local ai={}for q,m in ipairs(aY)do ai[q]={m[1],function(g,p)local b=m[2];if type(b)=='function'then b=b(g,p)end
if b==false then return false end
b=type(b)=='table'and s.say(b,p)or b
return b..(m[3]and s.fx(g,m[3],p)or'')end}end
s.add({[an]={must=aW,t=D,x=t,o=ai}})end
local S=r.page
local bY={}function r.menu(aj)bY[#bY+1]=aj end
function r.free(eu)return not a.noEvents and not s.q[1]and a.person.alive and l()-r.last>=(eu or 24)and n.S(a.hero)and(J.prisonDays or 0)==0
and not(a.Trip and a.Trip.away())and not(a.Army and a.Army.f)end
function r.push(j,p)p=p or{};p.c=p.c or n.S(a.hero);if s.push(j,p)then r.last=l();return true end end
function r.part(av,cb,aA)return v(cb,I(H(a.person.cash*av),aA or 20000))end
function r.need(g,h)if g.cash<h then a.err=d(false,'Not enough money: ')..a.dollars(h)..'.';return true end end
function r.try(q,aE)return o(100)<=x(aE+X.s(q)*6,8,93)end
function r.fame(h)local F=n.S(a.hero);if F then M.addFame(F,h)end end
function r.case(w,es,dO)J.openCase(n.S(a.hero)or a.person.home or 1,z(w),es,dO,10)end
function r.gain(h)a.person.cash=a.person.cash+h;return a.dollars(h)end
local al={thrift={{false,'Thrift'},{false,'food lasts longer, but nobody calls you generous: persuading -3'},{talk=-3}},
brave={{false,'Fearlessness'},{false,'fights +8, threats +5, flight -5: you always start running too late'},{fight=8,scare=5,run=-5}},kind={{false,'A kind heart'},{false,'persuading +8, threats -8, you are attacked more often'},{talk=8,scare=-8,prey=15},nil,'hard'},
hard={{false,'A hard heart'},{false,'threats +8, persuading -6, stronger nerves'},{scare=8,talk=-6},{stress=-2},'kind'},jail={{false,'Prison temper'},{false,'fights +6, threats +6, caught less often, persuading -5'},{fight=6,scare=6,caught=-4,talk=-5}},
road={{false,'Dust of the road'},{false,'flight +6, persuading +3, but staying put is dreary'},{run=6,talk=3}},wary={{false,'Distrust'},{false,'attacked and robbed less often, persuading -5'},{prey=-25,caught=-3,talk=-5}},
merry={{false,'A merry temper'},{false,'persuading +6, the mood rises by itself, threats -5: nobody believes you'},{talk=6,scare=-5},{mood=2},'grump'},grump={{false,'Grumpiness'},{false,'threats +5, persuading -4, grumbling heals the nerves'},{scare=5,talk=-4},{stress=-2},'merry'},
hands={{false,'Golden hands'},{false,'the neighbours bring things to mend: a little money every week, and a little less rest'},{},{energy=-2}},work={{false,'Workaholism'},{false,'a bonus for zeal on top of the pay; energy and mood drain away'},{},{energy=-2,mood=-1}},
lone={{false,'Used to being alone'},{false,'stealth +6, stronger nerves, persuading -4'},{sneak=6,talk=-4},{stress=-2}},light={{false,'Light fingers'},{false,'stealth +6, caught less often, but things jump into your pocket by themselves'},{sneak=6,caught=-5}},
ill={{false,'Hypochondria'},{false,'you take care of your health, not of your nerves'},{},{health=1,stress=1}},star={{false,'Used to fame'},{false,'persuading +7, stealth -6: you are recognised everywhere'},{talk=7,sneak=-6,caught=4}},
risk={{false,'A taste for risk'},{false,'fights +3, flight +3, a quiet life is annoying'},{fight=3,run=3,prey=8}},}local a3={'thrift','brave','kind','hard','jail','road','wary','merry','grump','hands','work','lone','light','ill','star','risk'}
local c={s={c={},have={},no={}}};a.Temper=c
c.KIND,c.ORDER,c.TOP=al,a3,5
function c.has(j)return c.s.have[j]end
function c.count()local h=0;for P in pairs(c.s.have)do h=h+1 end;return h end
function c.give(j)local Y=c.s.have;Y[j]=a.year;local a9=al[j][5];if a9 then Y[a9]=nil end
a.log(d(false,'Character'),d(false,'This is you now: ')..a.lower(z(al[j][1]))..'.')a.Past.add(d(false,'Life left its mark: ')..a.lower(z(al[j][1]))..'.')end
c.more={}local dC={false,'who you are'}
local function ce(aR)local h=0
for j in pairs(c.s.have)do h=h+(al[j]and al[j][3][aR]or 0)end
for P,aj in ipairs(c.more)do h=h+(aj(aR)or 0)end
return H(h)end
c.points=ce
for P,aF in ipairs({'talk','scare','caught','fight','run','sneak'})do
local ap=X[aF]
X[aF]=function(...)local h,ax=ap(...);local B=ce(aF)if B==0 then return h,ax end
ax=ax or{};ax[#ax+1]={B,dC,#ax+1}return x(h+B,2,95),ax
end
end
local eM=X.prey
function X.prey()return x(eM()+ce('prey'),15,220)end
local function aL(g,p)c.give(p.q or'merry');return{false,'So be it. There is no arguing with oneself, only haggling.'}end
local function eq(g,p)local j=p.q or'merry'if r.try(4,12)then c.s.no[j]=1;return{false,'For a month you watched yourself like a detective. The habit took offence and left.'}end
c.give(j);return{false,'You fought fairly. The one you have known longest won.'}
end
local dp={{{false,'Yes, that is me'},aL,{mood=3}},{{false,'Fight it'},eq,{stress=5}}}s.later('te_thrift:? te_brave:? te_kind:? te_hard:? te_jail:? te_road:? te_wary:? te_merry:? te_grump:? te_hands:? te_work:? te_lone:? te_light:? te_ill:? te_star:? te_risk:? te_urge:? te_idle:?',213,function()return r,d,dp,o,S end)local a2={thrift={'poor',60},brave={'hurt',4},kind={'good',8},hard={'bad',8},jail={'cell',40},wary={'robbed',3},merry={'glad',110},grump={'sad',60},
work={'toil',130},lone={'alone',170},ill={'sick',14},star={'fame',50},risk={'swing',7},road={'towns',10},hands={'craft',75},light={'jobs',10}}c.NEED=a2
local function O(j,cq,h)if cq then local F=c.s.c;F[j]=(F[j]or 0)+(h or 1)end end
local function aA(g)local E=0;for q,w in pairs(g.crafts or{})do if q~=24 and w>E then E=w end end;return E end
local function dN(g)local b=c.s;local F,R=b.c,b.was
local b1=(J.prisonDays or 0)>0
O('poor',g.cash<15);O('cell',b1);O('glad',(g.mood or 60)>=78 and not b1);O('sad',(g.mood or 60)<35);O('sick',(g.illness or 0)>0)O('toil',a.Jobs.current and g.energy<60)
O('alone',not b1 and not(a.Family and a.Family.p)and not(a.Pal and a.Pal.alive()))O('fame',n.S(a.hero)and M.getFame(n.S(a.hero))>=50)if R then O('hurt',g.health<=R.h-14 and g.health<70);O('robbed',R.c>=25 and g.cash<R.c*0.45 and(b.bought or 0)<l()-7);O('swing',R.c>=100 and(g.cash>R.c*1.6 or g.cash<R.c*0.5))end
F.towns=#ad.visitedCityIds();F.craft=aA(g);F.jobs=a.Street and a.Street.get().jobs or 0
b.was={h=g.health,c=g.cash}end
local b2=s.choose
function s.choose(q)local g,F=a.person,n.S(a.hero);local f=s.q[1]local p,E,b=g.cash,F and M.getFame(F)or 0,g.stress or 0
local i=b2(q)if i and f and g==a.person then
local B,ak=g.cash-p,(F and M.getFame(F)or 0)-E
if ak>=3 and B<=0 then O('good',true)elseif ak<=-3 and B>=0 then O('bad',true)end
if B<0 then c.s.bought=l()end
end
return i
end
function c.ripe()local b=c.s;if c.count()>=c.TOP then return end
local C={}for P,j in ipairs(a3)do local m=a2[j];if not b.have[j]and not b.no[j]and(b.c[m[1]]or 0)>=m[2]then local a9=al[j][5]if not(a9 and b.have[a9]and(b.c[m[1]]or 0)<(b.c[a2[a9][1]]or 0)*1.3)then C[#C+1]=j end end end
return C[1]and C[o(#C)]end
local function _(g)
if not g.alive then return end
dN(g)local b=c.s
for j in pairs(b.have)do local R=al[j]and al[j][4];if R then for k,h in pairs(R)do g[k]=x((g[k]or 50)+h,k=='health'and 1 or 0,k=='health'and L.healthCap(g)or 100)end end end
if b.have.thrift and o(4)==1 then g.rations=I(20,(g.rations or 0)+1)end
if b.have.hands and n.S(a.hero)and(J.prisonDays or 0)==0 then g.cash=g.cash+2+o(5)end
if b.have.work and a.Jobs.current then g.cash=g.cash+v(1,H((a.Jobs.current.weeklyPay or 20)*0.06))end
if b.have.road and b.at==n.S(a.hero)then b.stay=(b.stay or 0)+1;if b.stay>45 then g.mood=v(0,(g.mood or 60)-2)end else b.at,b.stay=n.S(a.hero),0 end
if not r.free(28)or o(3)>1 then return end
local j=l()-(b.d or-999)>=120 and c.ripe()if j then b.d=l();r.push('te_'..j,{q=j})elseif b.have.light and not b.u1 and o(30)==1 then b.u1=1;r.push('te_urge')elseif b.have.risk and o(40)==1 and g.cash>=10 and l()-(b.u2 or-999)>900 then b.u2=l();local h=r.part(0.1,5,2000);r.push('te_idle',{v=h,m=a.dollars(h)})end
end
function c.lines()local aH={};for P,j in ipairs(a3)do if c.s.have[j]then aH[#aH+1]={z(al[j][1]),z(al[j][2]),c.s.have[j]}end end;return aH end
function c.heir()c.s={c={},have={},no={}}end
local function ah(...)return(e.F[8042]or e.cold(8042,function()return d,c,a end))(...)end
r.menu(function()return d(false,'Character: traits ')..c.count()..d(false,' of 5'),a.go('temper')end)
local function ei()a.header(d(false,'About me'),a.person.name)local u=84
for P,aj in ipairs(bY)do local b,ev=aj();if b then a.btn(8,u,464,66,'',ev);a.text(20,u+21,b,440,21);u=u+74 end end
a.bottom(a.go('deals'))end
e.reg('temper',{reset=function()c.s={c={},have={},no={}};r.last=-99 end,week_end=_,
extra=function()return{s=c.s,l=r.last}end,setExtra=function(t)local b=t.s or{};b.c,b.have,b.no=b.c or{},b.have or{},b.no or{};c.s=b;r.last=t.l or-99 end,deal_cards=function(ag)ag[#ag+1]={d(false,'About me: character, secret, life\'s work'),a.go('self')}end,
screens={temper=ah,self=ei},})
end
do
local a=e.V
local G,I,v,H,x=e.math.fl,e.math.min,e.math.max,e.math.round,e.math.clamp
local d=a.L
local n,J,s,M,L,r,V=a.World,a.EduLaw,a.Scene,a.Politics,a.Hero,a.Tale,a.Store
local o,S=s.dice,r.page
local function z(w)return d(w[1],w[2])end
local function l()return a.elapsed or 0 end
local N={s={m={},heads={},hon=0,used={}}};a.Clan=N
local al={mayor={false,'mayor'},opus={false,'maker'},rich={false,'rich person'},crook={false,'terror of the district'},star={false,'darling of the public'},poor={false,'person without a cent'},plain={false,'quiet person'}}
N.KIND=al
function N.hall()if not N.l then N.l=V.kept('hall');local C={};for q=1,40 do if N.l[q]then C[#C+1]=N.l[q]end end;N.l=C end;return N.l end
function N.kind()local T,g=N.s.m,a.person
local a_=a.Street and a.Street.get().rep or 0
return T.mayor and'mayor'or T.opus and'opus'or(T.top or 0)>=50000 and'rich'or((T.cell or 0)>=52 or a_>=50)and'crook'or(T.fame or 0)>=60 and'star'or g.cash<40 and#a.Items.allProps()==0 and'poor'or'plain'
end
function N.bury()local g,C=a.person,N.hall();local bm=N.kind();N.s.k0=bm
for q=#C,1,-1 do if C[q].n==g.name and C[q].d==a.year and C[q].b==(g.birthY or 1900)then table.remove(C,q)end end
C[#C+1]={n=g.name,f=g.sex==2,b=g.birthY or 1900,d=a.year,k=bm,c=n.shortPlace(a.hero),w=N.s.m.opus,g=a.gid or 0}
while#C>14 do table.remove(C,1)end
N.l=C;V.keep('hall',C)end
local bx=J.checkDeathBio
function J.checkDeathBio(...)local bO=J.bioSaved;local i=bx(...)if not bO and J.bioSaved then N.bury()end
return i
end
s.later('wo_street:? wo_bust:? wo_book:? wo_chest:? wo_ghost:? wo_debt:? wo_old:? wo_thief:? wo_work:? wo_seer:? dy_will:? dy_relic:? dy_done:? dy_fail:?',214,function()return N,L,r,d,a,o,I,S end)
s.later('dy_cousin:? dy_tree:? dy_photo:? dy_sausage:? dy_rumble:?',215,function()return N,r,d,a,n,o,v,S end)
local function eZ(dL)local h=dL*3;local b=h>=1e5 and 10000 or h>=1e4 and 1000 or 100;return I(1e6,H(h/b)*b)end
local function dE(h)return h<0 and-h or h end
function N.honour(h)N.s.hon=x((N.s.hon or 0)+h,-100,100)end
local cv={watch={{false,'the watch that runs fast'},{talk=5}},ring={{false,'the heavy ring'},{scare=7}},boots={{false,'the worn-down boots'},{run=5,sneak=4}}}
a.Temper.more[#a.Temper.more+1]=function(aR)local b=N.s;local i=b.relic and cv[b.relic];local h=i and i[2][aR]or 0
if#b.heads>0 then if aR=='talk'then h=h+b.hon/12 elseif aR=='scare'and b.hon<0 then h=h-b.hon/12 end end
return h
end
local dB={mayor=14,opus=16,rich=8,star=8,plain=3,poor=0,crook=-18}
function N.heir(ap)local b=N.s;local bm=b.k0 or'plain'b.heads[#b.heads+1]={n=ap.name,f=ap.sex==2,b=ap.birthY or 1900,d=a.year,k=bm,w=b.m.opus}if#b.heads>8 then table.remove(b.heads,1)end
N.honour(dB[bm]);b.m,b.will,b.k0={},nil,nil
local F=a.person.startCid;if F then M.addFame(F,H(b.hon/4))end
b.due=l()+5;b.r2=l()+60;b.seen=nil
end
local function ep()local C=N.s.heads;return C[#C]end
local function c8(R,g)if R.k=='rich'then return g.cash>=R.n elseif R.k=='fame'then return n.S(a.hero)and M.getFame(n.S(a.hero))>=R.n end
if J.legalCase or(J.prisonDays or 0)>0 or(a.Street and a.Street.get().jobs or 0)>R.n then return nil end
return a.year>=R.by
end
N.willDone=c8
local dd={false,'A light temper and long legs'}function N.pick()local C,aH=N.hall(),{}local g,cp=a.person,N.s.used
for q=1,#C do local f=C[q]if f.n~=g.name and not(cp[f.n]and cp[f.n]>=2)then
local aq={}local function O(j)if not cp[j]then aq[#aq+1]=j end end
if a.year<(f.b or 0)then O('wo_seer')elseif a.year>=(f.d or 0)then
if f.k=='mayor'or f.k=='star'or f.k=='opus'then O('wo_street')end
if f.k=='mayor'or f.k=='rich'then O('wo_bust')end
if f.k=='rich'then O('wo_chest')end
if f.k=='crook'then O('wo_thief')end
if f.k=='opus'and f.w then O('wo_work')end
if f.k=='poor'then O('wo_debt')end
if f.k~='plain'and f.k~='poor'then O('wo_book')end
if a.year-f.d<55 and a.year-f.d>=3 then O('wo_old')end
O('wo_ghost');if f.k=='plain'then O('wo_debt')end
end
for P,j in ipairs(aq)do aH[#aH+1]={j,f}end
end
end
return aH[1]and aH[o(#aH)]end
local function _(g)local b=N.s;local T=b.m
if not g.alive then return end
T.top=v(T.top or 0,G(g.cash));if(J.prisonDays or 0)>0 then T.cell=(T.cell or 0)+1 end
if M.mayorCid>0 then T.mayor=1 end
local F=n.S(a.hero);if F then T.fame=v(T.fame or 0,M.getFame(F))end
local k=ep()if k and b.due and l()>=b.due and r.free(0)then
local h=v(2000,eZ(g.cash));if r.push('dy_will',{n=k.n,f=k.f,v=h,m=a.dollars(h)})then b.due=nil end;return
end
if k and b.r2 and l()>=b.r2 and not b.due and r.free(7)then if r.push('dy_relic',{n=k.n,f=k.f})then b.r2=nil end;return end
local R=b.will
if R and k then
local Z=c8(R,g)if Z and r.free(7)then if r.push('dy_done',{n=k.n,f=k.f})then b.will=nil;a.Past.add(d(false,'The family wish is fulfilled.'),true)end;return
elseif(Z==nil or a.year>R.by)and r.free(7)then if r.push('dy_fail',{n=k.n,f=k.f})then b.will=nil end;return end
end
if not r.free(35)or l()<150 or o(6)>1 then return end
if k and l()-(b.fd or-999)>500 then
local C={};for P,j in ipairs({'dy_cousin','dy_tree','dy_photo','dy_sausage','dy_rumble'})do if not b.used[j]then C[#C+1]=j end end
if C[1]then
local j=C[o(#C)];local h,bC=k.n,k.f;if j=='dy_cousin'or j=='dy_rumble'then h,bC=a.Foe.somebody(nil,o(2)==1)end
local w=r.part(0.03,12,2500);if r.push(j,{n=h,f=bC and true or false,v=w,m=a.dollars(w)})then b.fd,b.used[j]=l(),1 end;return
end
end
if l()-(b.wd or-999)>420 then
local m=N.pick()if m then
local f=m[2];local w=m[1]=='wo_chest'and 90+o(200)or r.part(0.02,6,300)
if r.push(m[1],{n=f.n,f=f.f and true or false,v=w,m=m[1]=='wo_work'and tostring(f.w)or m[1]=='wo_seer'and z(dd)or a.dollars(w)})then b.wd=l();b.used[m[1]]=1;b.used[f.n]=(b.used[f.n]or 0)+1;a.Past.add(d(false,'A trace of a past life: ')..f.n..'.')end
end
end
end
local dD={rich={false,'The wish: save up '},fame={false,'The wish: fame 50 in your town'},pure={false,'The wish: ten years with no trial and no night work'}}
local function d0(...)return(e.F[8043]or e.cold(8043,function()return N,al,d,cv,z,a,dD,dE,G,v,I end))(...)end
r.menu(function()if#N.s.heads>0 then return d(false,'The house of ')..a.Family.surname(a.person.name,false)..d(false,' · honour ')..N.s.hon,a.go('house_tree')end end)
e.reg('clan',{reset=function()N.s={m={},heads={},hon=0,used={}};N.l=nil end,week_end=_,extra=function()return{s=N.s}end,setExtra=function(t)local b=t.s or{};b.m,b.heads,b.used,b.hon=b.m or{},b.heads or{},b.used or{},b.hon or 0;N.s=b end,screens={house_tree=d0},
})
end
do
local a=e.V
local G,I,v,H,x=e.math.fl,e.math.min,e.math.max,e.math.round,e.math.clamp
local d=a.L
local n,J,s,M,L,r=a.World,a.EduLaw,a.Scene,a.Politics,a.Hero,a.Tale
local o,S=s.dice,r.page
local function z(w)return d(w[1],w[2])end
local function l()return a.elapsed or 0 end
local c={s={}};a.Secret=c
local function cT(h)c.s.q=x((c.s.q or 0)+h,0,100);return h>0 and d(false,' It is clearer now.')or''end
local function c5()return(c.s.q or 0)>=55 end
local function cS(bp,bk,D)a.Know.addContact(c.s.p or'?',d(bp,bk),n.S(a.hero)or 1,D or 60)end
local Q={med={{false,'Half a locket'},{false,'Since childhood you have worn half a locket. Mother says she bought it at a fair, and drops a cup every time.'},{false,'Ask the jewellers'}},
doc={{false,'Somebody else\'s name'},{false,'One letter in your birth certificate has been scraped out. The ink is different, the stamp has slipped. The clerk, they say, was in a great hurry that day.'},{false,'Dig in the archive'}},
twin={{false,'Somebody with your face'},{false,'In a nearby town people greeted you, paid you back a debt and called you by another name. You had never been there.'},{false,'Question the travellers'}},
pay={{false,'An unknown benefactor'},{false,'Every autumn a money order comes without a name. The form always says one word: "Live." The hand shakes more each year.'},{false,'Watch the post office'}},
}local a3={'med','doc','twin','pay'}c.LIST,c.ORDER=Q,a3
s.later('sq_med1:? sq_med2:? sq_med3:? sq_med:? sq_doc1:? sq_doc2:? sq_doc3:? sq_doc:? sq_twin1:? sq_twin2:? sq_twin3:? sq_twin:? sq_pay1:? sq_pay2:?',216,function()return r,d,c,o,cS,cT,v,I,S,c5 end)
s.later('sq_pay3:? sq_pay:?',217,function()return r,d,c,a,cS,cT,S,c5 end)
local function au(j)local b=c.s;local w=b.k=='pay'and(j=='sq_pay'and 900+o(12)*100 or 10+o(20))or nil;return r.push(j,{n=b.p,f=b.f and true or false,v=w,m=w and a.dollars(w)or nil})end
local function dH(g)local h,k=a.Foe.somebody(nil,o(2)==1);local j=a3[o(4)]
if j=='pay'then h,k=a.Foe.somebody(nil,false)elseif j=='med'then h,k=a.Foe.somebody(nil,true)elseif j=='doc'then h,k=a.Foe.somebody(nil,false)elseif j=='twin'then h,k=a.Foe.somebody(nil,g.sex==2)end
c.s={k=j,n=0,q=0,p=h,f=k,next=l()+250+o(300)}a.log(d(false,'A secret'),z(Q[j][1])..'. '..z(Q[j][2]))
end
function c.advance()local b=c.s
if not au('sq_'..b.k..(b.n<3 and b.n+1 or''))then return false end
b.n=b.n+1;b.next=l()+420+o(500);return true
end
local function _(g)local b=c.s
if not g.alive or b.none or b.fin then return end
if b.n==4 and not b.fin and not s.q[1]then b.n=3 end
if not b.k then if l()>=(b.wait or 60)and r.free(20)then dH(g)end;return end
if l()>=b.next and r.free(24)and b.n<4 then c.advance()end
end
function c.search(...)return(e.F[8044]or e.cold(8044,function()return e,r,d,J,c,z,a,n,o,I,l end))(...)end
function c.heir()c.s={none=o(2)==1 or nil,wait=l()+500}end
local de={{false,'The secret left without a goodbye.'},{false,'You learned the truth and stayed yourself.'},{false,'The truth was found, and you are glad of it.'}}
local function ah(...)return(e.F[8045]or e.cold(8045,function()return de,d,Q,c,s,z,a,G,I,l end))(...)end
local bn=a.Story.epitaphLine
function a.Story.epitaphLine()local p,b=bn(),c.s;if not b.k then return p end
local E=d(false,'The secret "')..z(Q[b.k][1])..(b.fin and b.fin>=2 and d(false,'" was solved.')or d(false,'" remained a secret.'))return p and p..' '..E or E
end
a.Tale.menu(function()local b=c.s;if b.k then return d(false,'A secret: ')..a.lower(z(Q[b.k][1]))..(b.fin and''or' · '..I(3,b.n)..'/3'),function()c.say=nil;a.screen='secret'end end end)
e.reg('secret',{reset=function()c.s,c.say={wait=40+o(120)},nil end,week_end=_,extra=function()return{s=c.s}end,setExtra=function(t)c.s,c.say=t.s or{wait=l()+60},nil end,screens={secret=ah},})
end
do
local a=e.V
local G,I,v,H,x=e.math.fl,e.math.min,e.math.max,e.math.round,e.math.clamp
local d=a.L
local n,J,s,M,L,r=a.World,a.EduLaw,a.Scene,a.Politics,a.Hero,a.Tale
local o,S=s.dice,r.page
local function z(w)return d(w[1],w[2])end
local function l()return a.elapsed or 0 end
local c={s={did={},due={}}};a.Fork=c
local function en(j,u,p)local B=c.s.due;B[#B+1]={k=j,d=l()+u*365+o(700),n=p.n,f=p.f and true or false}end
local function am(q,h)local g=a.person;g.stats[q]=x((g.stats[q]or 5)+h,1,10)end
local function eD(b)a.Past.add(b,true)end
s.later('fk_fire:? fk_fire1:? fk_fire2:? fk_sign:? fk_sign1:? fk_sign2:? fk_med:? fk_med1:? fk_med2:? fk_card:? fk_card1:? fk_card2:? fk_door:?',218,function()return L,r,d,M,a,n,o,en,eD,v,I,S,am end)
s.later('fk_door1:? fk_door2:?',219,function()return L,d,a,n,S end)
local function fb(j)return function()c.s.w={k=j,y=a.year+20,b=a.year,c=a.person.cash};return{false,'The envelope is sealed and the address is simple: yourself, in twenty years. The postman asked whether it would not be easier to wait.'}end end
s.later('le_write:? le_yes:? le_no:?',220,function()return d,c,a,S,fb end)
local da={rich={false,'"Do not die poor"'},love={false,'"Do not end up alone"'},road={false,'"See the world"'},pure={false,'"Stay decent"'}}function c.kept(...)return(e.F[8046]or e.cold(8046,function()return a end))(...)end
local cs={'fk_fire','fk_sign','fk_med','fk_card','fk_door'}c.FORKS=cs
local function _(g)local b=c.s
if not g.alive then return end
local ay=L.age(g)if not r.free(24)then return end
if not b.w and not b.wrote and ay>=16 and ay<=34 and l()>=60 and o(8)==1 then if r.push('le_write',{})then b.wrote=1 end;return end
if b.w and a.year>=b.w.y then local R=b.w;b.w,b.w0=nil,R;r.push(c.kept(R)and'le_yes'or'le_no',{m=z(da[R.k])});return end
for q,f in ipairs(b.due)do if l()>=f.d then
local w=r.part(0.05,60,4000);if r.push(f.k,{n=f.n,f=f.f,v=w,m=a.dollars(w)})then table.remove(b.due,q)end;return
end end
local h=0;for P in pairs(b.did)do h=h+1 end
if h<3 and ay>=19 and ay<=62 and l()-(b.fd or-2000)>=2200 and l()>=400 and o(20)==1 then
local C={}for P,j in ipairs(cs)do if not b.did[j]and not((j=='fk_fire'or j=='fk_card')and g.cash<60)then C[#C+1]=j end end
local j=C[1]and C[o(#C)];if not j then return end
local w=j=='fk_fire'and v(40,G(g.cash*0.7))or j=='fk_card'and v(30,G(g.cash*0.6))or j=='fk_sign'and r.part(0.6,200,15000)or r.part(0.15,80,3000)local p,k=a.Foe.somebody(nil,o(2)==1)if r.push(j,{n=p,f=k and true or false,v=w,m=a.dollars(w)})then b.did[j],b.fd=a.year,l()end
end
end
function c.heir()c.s={did={},due={}}end
e.reg('fork',{reset=function()c.s={did={},due={}}end,week_end=_,extra=function()return{s=c.s}end,setExtra=function(t)local b=t.s or{};b.did,b.due=b.did or{},b.due or{};c.s=b end,})
end
do
local a=e.V
local G,I,v,H,x=e.math.fl,e.math.min,e.math.max,e.math.round,e.math.clamp
local d=a.L
local n,J,s,M,L,r=a.World,a.EduLaw,a.Scene,a.Politics,a.Hero,a.Tale
local o,S=s.dice,r.page
local function z(w)return d(w[1],w[2])end
local function l()return a.elapsed or 0 end
local c={s={}};a.Opus=c
local Q={{id='book',c={15,13},t={false,'A novel about rain'},x={false,'A book they will read on trains and put under their heads.'},
s={{false,'The first sentence'},{false,'A hero who will not obey'},{false,'The middle, where everybody gets stuck'},{false,'Cross out the best parts'},{false,'The last full stop'}}},
{id='clock',c={7,3},t={false,'A clock with a dancing bear'},x={false,'A tower clock. At noon a bear comes out and dances; at midnight he only bows.'},
s={{false,'A drawing on the tablecloth'},{false,'Seven hundred cogs'},{false,'The bear'},{false,'A chime that startles nobody'},{false,'Up the tower'}}},{id='cure',c={12,13},t={false,'A cure for the fog cough'},x={false,'Half the country coughs with it. Incurable, they say. So say those who have not tried.'},
s={{false,'Forty jars of mould'},{false,'The mouse survived'},{false,'The mouse bit the professor'},{false,'A hundred volunteers'},{false,'The factory and the first batch'}}},
{id='bridge',c={21,4},t={false,'The bridge that sings'},x={false,'Over the river where three bridges have drowned. This one will sing in the wind, if the cables are right.'},
s={{false,'Ask the river'},{false,'The piers'},{false,'The cables'},{false,'March an elephant across'},{false,'The first note'}}},{id='song',c={25,23},t={false,'An opera for one saucepan'},x={false,'All in earnest: love, death, a chorus. The saucepan has the leading part.'},
s={{false,'A tune from the kitchen'},{false,'Find the right saucepan'},{false,'The chorus does not laugh'},{false,'Rehearsal with no light'},{false,'Opening night'}}},{id='tree',c={8,20},t={false,'An apple tree that blooms in winter'},x={false,'A variety that does not exist. You saw it in a dream and remember the taste.'},
s={{false,'Two hundred grafts'},{false,'The first winter'},{false,'Goats'},{false,'One blossom'},{false,'An apple'}}},}c.LIST=Q
local function a6()return Q[c.s.k or 0]end
local function aZ(B)local g=a.person;return v(L.craftLevel(g,B.c[1]),G(L.craftLevel(g,B.c[2])*0.8))end
c.skill=aZ
local a2=35
local function ch(h)c.s.q=x((c.s.q or 40)+h,0,100);return h>0 and d(false,' The work is better for it.')or h<0 and d(false,' The work has suffered.')or''end
s.later('op_doubt:? op_fire:? op_rival:? op_money:?',221,function()return r,d,c,a,n,o,v,S,ch end)
local cw={book={{false,'Eleven people bought it. Nine of them to prop up a wardrobe. Two read it, and come to see you on Thursdays.'},{false,'A critic wrote: "One gets wet." It was praise.'},{false,'On the day it came out it rained, and nobody opened an umbrella. On trains people miss their stops.'}},
clock={{false,'The bear came out at noon and got stuck. Now the pigeons dance, around him.'},{false,'The bear dances, with a slight limp. That is exactly why the town loves him.'},{false,'The whole town stood gaping. The bear danced, bowed and, the children swear, winked.'}},
cure={{false,'The cough stayed, but the hiccups are gone. Grateful hiccuppers write to you.'},{false,'It helps seven out of ten. The other three say it tastes good.'},{false,'For the first time in a hundred years it is quiet in the fog. People go out at night to listen.'}},
bridge={{false,'The bridge stands and keeps silent. In a strong wind it grumbles a little.'},{false,'The bridge sings one note. The piano tuner says it is an A, and comes to listen.'},{false,'The wind rose and the bridge began to sing. A cabman stopped his horse, took off his hat and put it on the horse.'}},
song={{false,'The audience laughed in the third act, where the death is. The saucepan bore up best of all.'},{false,'A standing ovation. There were no seats, to be sure.'},{false,'After the last stroke there was a minute of silence. Then the whole house went home and hugged their saucepans.'}},
tree={{false,'The tree blooms in May, like any other. But you talk to it, and it listens.'},{false,'In January a single blossom opened. They guarded it with lanterns.'},{false,'Snow, the moon, and a white tree that smelled of summer. People walked to it all night.'}},
}s.later('op_last:?',222,function()return c,S end)function c.finish(...)return(e.F[8047]or e.cold(8047,function()return d,c,M,cw,z,a,n,x,a6,o,G,aZ end))(...)end
local function bL()local b=c.s;return b.k and not b.fin and not b.turn and l()-(b.did or-99)>=7 end
function c.start(...)return(e.F[8048]or e.cold(8048,function()return e,d,Q,c,a2,z,a,G,l,aZ end))(...)end
local function aA(B)return 42+G(aZ(B)*0.45)end
local function c3(h,m)local b,B=c.s,a6();b.did=l();b.pr=b.pr+h;if m<0 or b.q<aA(B)then ch(I(m,m<0 and m or aA(B)-b.q))end
L.gainCraft(a.person,B.c[1],1)if b.pr>=100 then b.pr=100;b.turn=l()+1 end
end
function c.work(...)return(e.F[8049]or e.cold(8049,function()return e,r,d,J,c,a,a6,o,G,I,l,ch,bL,aZ,c3 end))(...)end
function c.fee()return r.part(0.02,6,400)end
local dz={'op_doubt','op_fire','op_rival','op_money'}local function _(g,as)local b=c.s;if not g.alive then return end
if(b.left or 0)>0 then b.left=b.left-1;g.cash=g.cash+(b.inc or 0)end
local B=a6();if not B or b.fin then return end
if b.auto and bL()and(J.prisonDays or 0)==0 and n.S(a.hero)and g.energy>=45 then g.energy=g.energy-10;c3(4+G(aZ(B)/40),o(3)==1 and 1 or 0)end
if b.turn and l()>=b.turn and(b.st==5 and not s.q[1]and n.S(a.hero)and(J.prisonDays or 0)==0 or r.free(14))then
local w=b.st==4 and r.part(0.5,250,20000)or r.part(0.05,15,1500);local h,k=a.Foe.somebody(nil,o(2)==1)local j=b.st==5 and'op_last'or dz[b.st]if r.push(j,{n=h,f=k and true or false,m=z(B.t),v=w,s2=a.dollars(w)})then if b.st<5 then b.st=b.st+1;b.pr=0;b.turn=nil;a.log(d(false,'A life\'s work'),z(B.s[b.st])..'.')end end
end
end
function c.heir()local b=c.s;c.s={inc=b.inc,left=b.left}end
local function eK(...)return(e.F[8050]or e.cold(8050,function()return L,d,Q,c,a2,z,a,aZ end))(...)end
local function ah(...)return(e.F[8051]or e.cold(8051,function()return e,d,c,cw,z,a,x,a6,G,v,l,eK end))(...)end
r.menu(function()local b,B=c.s,a6()return B and d(false,'A life\'s work: ')..a.lower(z(B.t))..(b.fin and''or' · '..b.st..'/5')or d(false,'A life\'s work: choose'),function()c.say=nil;a.screen='opus'end end)
e.reg('opus',{reset=function()c.s,c.say={},nil end,week_end=_,extra=function()return{s=c.s}end,setExtra=function(t)c.s,c.say=t.s or{},nil end,screens={opus=ah},})
end
do
local a=e.V
local G,I,v,H,x=e.math.fl,e.math.min,e.math.max,e.math.round,e.math.clamp
local d=a.L
local n,J,s,M,L,r,V=a.World,a.EduLaw,a.Scene,a.Politics,a.Hero,a.Tale,a.Store
local o=s.dice
local function z(w)return d(w[1],w[2])end
local function l()return a.elapsed or 0 end
local Q={{id='zero',t={false,'From nothing'},x={false,'Give away every cent and have $3,000 within five years.'},go=function(g)g.cash=0 end,f=function(g,p)if g.cash>=3000 then return true end;if l()-p.d>1826 then return false end end},
{id='pure',t={false,'Clean hands'},x={false,'Twenty years with no trial, no prison and no night work.'},f=function(P,p)if J.legalCase or(J.prisonDays or 0)>0 or(a.Street and a.Street.get().jobs or 0)>p.j then return false end;if l()-p.d>=7305 then return true end end},
{id='home',t={false,'Stay-at-home'},x={false,'Fifteen years without leaving the town you are in now.'},f=function(P,p)if n.S(a.hero)~=p.c then return false end;if l()-p.d>=5479 then return true end end},
{id='road',t={false,'Tumbleweed'},x={false,'See twelve settlements within ten years.'},f=function(P,p)if#a.Know.visitedCityIds()>=I(12,p.n)then return true end;if l()-p.d>3652 then return false end end},
{id='kids',t={false,'A big table'},x={false,'Raise four children.'},f=function(g)if#a.Family.kids>=4 then return true end;if L.age(g)>60 then return false end end},{id='mayor',t={false,'The young mayor'},x={false,'Become mayor before you are thirty-six.'},f=function(g)if M.mayorCid>0 then return true end;if L.age(g)>=36 then return false end end},
{id='free',t={false,'Free as a bird'},x={false,'Twelve years with no boss and no wages.'},f=function(P,p)if a.Jobs.current then return false end;if l()-p.d>=4383 then return true end end},{id='ace',t={false,'A hundred out of a hundred'},x={false,'Bring one craft to a hundred.'},f=function(g)for j,w in pairs(g.crafts or{})do if j~=24 and w>=100 then return true end end;if L.age(g)>70 then return false end end},
{id='rich',t={false,'A quarter of a million'},x={false,'Have $250,000 in your wallet.'},f=function(g)if g.cash>=250000 then return true end end},{id='old',t={false,'The old oak'},x={false,'Live to eighty-five.'},f=function(g)if L.age(g)>=85 then return true end end},
}local c={s={}};a.Dare=c
c.LIST=Q
function c.stars()if not c.st then c.st=V.kept('dares')end;return c.st end
function c.open()return not c.s.k and l()<=90 and#(a.Clan and a.Clan.s.heads or{})==0 end
function c.take(q)local B=Q[q];if not c.open()then return false end
return e.tx(function()local h=0;for P,D in ipairs(n.Cities())do if not D.ghost then h=h+1 end end
c.s={k=q,d=l(),c=n.S(a.hero),j=a.Street and a.Street.get().jobs or 0,n=v(3,h-1)}if B.go then B.go(a.person)end
a.log(d(false,'A challenge'),z(B.t)..'. '..z(B.x));return true
end)end
local function eH(...)return(e.F[8052]or e.cold(8052,function()return d,Q,c,M,V,z,a,n end))(...)end
local function bx(as)local b,g=c.s,a.person;if not b.k or b.st or not g.alive then return end
local i=Q[b.k].f(g,b);if i==nil then return end
eH(i);if as then as.stopReason=i and d(false,'Challenge met: ')..z(Q[b.k].t)or d(false,'The challenge is lost')end
end
c.check=bx
function c.heir()c.s={}end
local function c2(t,u,i,bD)
local ab={}for q=0,10 do local p=-math.pi/2+q*math.pi/5;local m=q%2==0 and i or i*0.42;ab[#ab+1]=t+m*math.cos(p);ab[#ab+1]=u+m*math.sin(p)end
if bD then for j=1,#ab-2,2 do for y=0,3 do local k=y/4;a.line(t+(ab[j]-t)*(1-k),u+(ab[j+1]-u)*(1-k),t+(ab[j+2]-t)*(1-k),u+(ab[j+3]-u)*(1-k))end end
else for j=1,#ab-2,2 do a.line(ab[j],ab[j+1],ab[j+2],ab[j+3])end end
end
local function dW(...)return(e.F[8053]or e.cold(8053,function()return d,Q,c,z,a,c2 end))(...)end
local dj={mayor={{false,'The town takes off its hat'},{false,'The office is empty, the clock goes on'}},opus={{false,'The thing remains'},{false,'The maker has stepped out for a minute'}},
rich={{false,'The fortune stayed at home'},{false,'There are no pockets there'}},crook={{false,'The whole town sleeps soundly'},{false,'The police sent a wreath'}},star={{false,'Curtain'},{false,'The audience will not leave'}},
poor={{false,'Nothing is left but kind words'},{false,'Gone, with a hole in the pocket'}},plain={{false,'The neighbours noticed the silence'},{false,'The kettle has gone cold'}},
}local ds={mayor={false,'"The potholes were the same, but each was known by name," says the street sweeper.'},opus={false,'"I asked how much was left. A little more, I was told. Twenty years," says a neighbour.'},
rich={false,'"The tips were exact, to the cent. We respected that," says a waiter.'},crook={false,'"My watch came back by post. With a note that it was fast," says the judge.'},
star={false,'"I was at every performance. Even the ones that were just buying bread," says an admirer.'},poor={false,'"I was given the last pie. Only later did I understand it was the last," says a boy.'},
plain={false,'"Every morning we nodded to each other. Today I nodded to the door," says the postman.'},}local X={};a.Obit=X
function X.score(...)return(e.F[8054]or e.cold(8054,function()return L,c,a,x,G,v,I end))(...)end
function X.came()
local h=1;for P,F in ipairs(a.Know.contacts)do if(F.trust or 0)>=30 then h=h+1 end end
local k=n.S(a.hero)and M.getFame(n.S(a.hero))or 0
return h+#a.Family.kids+(a.Family.p and 1 or 0)+(a.Pal and a.Pal.alive()and 1 or 0)+v(0,k)*4+(a.Foe and a.Foe.e and 1 or 0)end
local dA={{85,{false,'A life they write books about'}},{65,{false,'A great life'}},{45,{false,'A good life'}},{25,{false,'An ordinary life, and those are hard to find'}},{0,{false,'A short draft'}}}
function X.verdict(h)for P,w in ipairs(dA)do if h>=w[1]then return z(w[2])end end end
local function e6(...)return(e.F[8055]or e.cold(8055,function()return d,z,a end))(...)end
local function ah(...)return(e.F[8056]or e.cold(8056,function()return dj,L,d,Q,J,c,X,ds,z,a,n,G,v,c2,e6 end))(...)end
r.menu(function()local b=c.s;return b.k and d(false,'Challenge: ')..a.lower(z(Q[b.k].t))..(b.st==2 and d(false,' · met')or b.st==1 and d(false,' · lost')or'')or d(false,'Challenges'),a.go('dares')end)
e.reg('obit',{reset=function()c.s,c.st={},nil end,week_end=function(P,as)bx(as)end,extra=function()return{s=c.s}end,setExtra=function(t)c.s=t.s or{}end,deal_cards=function(ag)if c.open()then table.insert(ag,I(#ag+1,3),{d(false,'Challenges: take one for a life'),a.go('dares')})end end,
screens={obit=ah,dares=dW},})
end
do
local a=e.V
local G,I,v,H,x=e.math.fl,e.math.min,e.math.max,e.math.round,e.math.clamp
local d=a.L
local n,J,s,M,L,r,X=a.World,a.EduLaw,a.Scene,a.Politics,a.Hero,a.Tale,a.Odds
local o,S=s.dice,r.page
local function z(w)return d(w[1],w[2])end
local function l()return a.elapsed or 0 end
local c={s={crew={},plan={}}};a.Heist=c
local bg={{false,'The safe-cracker'},{false,'The talker'},{false,'The muscle'},{false,'The driver'}}local bt={{{false,'whistles when scared'}},{{false,'is afraid of the dark'}},{{false,'never without a sandwich'}},{{false,'believes in dreams'}},
{{false,'gets the hiccups'}},{{false,'writes poems on receipts'}},{{false,'feeds every dog'}},{{false,'never lies on Fridays'}},}local a4={{{false,'quietly'},1,3},{{false,'by cunning'},2,5},{{false,'by force'},3,1}}
local Q={{id='train',t={false,'The mail train'},x={false,'Once a month it carries the wages of the whole district. The guards play dominoes.'},loot=22000,base=46,gear=400,
a={{false,'The station'},{false,'The safe car'},{false,'The bridge'}}},{id='casino',t={false,'The Fortuna casino'},x={false,'The money is counted in the basement, under the stage. The louder the song, the bigger the take.'},loot=38000,base=40,gear=900,
a={{false,'The hall'},{false,'The basement'},{false,'The back door'}}},{id='museum',t={false,'The Commandant\'s Tear'},x={false,'A diamond the size of a pigeon\'s egg under glass, six watchmen and one very attentive cat.'},loot=60000,base=33,gear=1500,
a={{false,'The roof'},{false,'The diamond room'},{false,'The cat'}}},{id='mint',t={false,'The mint'},x={false,'They make money there. Literally. Nobody has ever left with a sack, and everybody remembers why.'},loot=130000,base=22,gear=3500,
a={{false,'The gatehouse'},{false,'The press room'},{false,'The wall'}}},}c.LIST,c.ROLE,c.WAY,c.QUIRK=Q,bg,a4,bt
local function cP(g,h)g.health=v(6,g.health-h)end
local function af()return Q[c.s.k or 0]end
local function bc(D)return I(n.Cities()[D]and n.Cities()[D].class or 1,5)end
function c.able()return L.age(a.person)>=18 and l()-(c.s.last or-9999)>=1800 end
function c.close(bE)local b=c.s;c.s={open=b.open,n=b.n,last=bE and l()or b.last,due=b.due,crew={},plan={}}end
function c.chance(...)return(e.F[8057]or e.cold(8057,function()return c,X,a4,af end))(...)end
local di={{{false,'The lock sighed and opened. The watchman said "thank you" in his sleep.'},{false,'You went through so quietly that later you doubted you had been there.'},{false,'Not a sound. Only somebody\'s stomach, in time with the clock.'}},
{{false,'They took you for inspectors and complained about the boss. You promised to look into it.'},{false,'In five minutes the guard was holding the door for you and showing pictures of his children.'},{false,'"Are you from Simon?" "We are." Nobody knows who Simon is, but he was a great help.'}},
{{false,'The door came out with its frame. The guards looked at it and decided not to interfere.'},{false,'It took nine seconds. Eight of them went on finding the light switch.'},{false,'Three were tied up with their own scarves. One asked for it tighter: warmer that way.'}},
}local db={{{false,'Quiet it was not: a bucket fell. It fell for a long time, down every step.'},{false,'The pick broke. You opened the door by the handle: it was not locked. But they heard.'}},
{{false,'"Simon died last year," said the guard, and reached for the bell.'},{false,'The pass turned out to be a bathhouse ticket. They let you through, but remembered you.'}},
{{false,'The wall was stronger. It rang like a bell for about three minutes.'},{false,'You won, but very loudly. In the house next door they lit the lamps and applauded.'}},
}local function aS(q,R)return function()local b=c.s;if not af()then return{false,'The night is already over.'}end
local Z=o(100)<=c.chance(q,R);local cc=b.crew[a4[R][2]]local aP=z(Z and di[R][o(3)]or db[R][o(2)])if Z then b.won=(b.won or 0)+1 else b.al=(b.al or 0)+(R==3 and 2 or 1);if cc and o(2)==1 then aP=aP..' '..cc.n..': '..z(bt[cc.q][1])..'.'end end
b.act=q+1
if q<3 then c.next('he_'..af().id..(q+1))elseif(b.al or 0)>=1 then c.next('he_run')else c.next('he_split')end
return aP
end end
local function e8(q,p,E,F,b7)return{{p,aS(q,1),b7},{E,aS(q,2),b7},{F,aS(q,3),b7}}end
local dh={stress=4,energy=-5}
s.later('he_train1:? he_train2:? he_train3:? he_casino1:? he_casino2:? he_casino3:? he_museum1:? he_museum2:? he_museum3:? he_mint1:? he_mint2:? he_mint3:?',223,function()return dh,S,e8 end)
local function cH(g)local b=c.s;local B=af()or Q[1]r.case({false,'The heist of the century'},500,({1300,1700,2000,2900})[b.k or 1]);if J.legalCase then J.legalCase.dueDay=l()+4 end
g.stress=I(100,(g.stress or 0)+25);a.Past.add(d(false,'The great heist failed: ')..z(B.t)..'.',true);c.close(true)
end
local function et(aE,aL,cC)return function(g)local b=c.s;if not af()then return{false,'The chase left without you.'}end
local bA=b.crew[4];local h=x(aE+X.s(3)*2+X.s(2)*2+(bA and bA.s*4 or 0)-(b.al or 1)*8-(b.k or 1)*4,8,85)
if o(100)<=h then b.keep=aL;c.next('he_split');return bA and d(false,'The sirens fell behind at the river. At the wheel: ')..bA.n..d(false,'; it was much like flying.')or{false,'You ran so fast that you overtook your own shadow.'}end
if cC then cP(g,cC)end
cH(g);return{false,'Lights on every side. The detective said "Beautiful", and asked for your hands. There will be a trial.'}end end
s.later('he_run:?',224,function()return d,Q,c,X,a,n,cH,o,G,et,l,S end)
function c.take()local b,B=c.s,af();return B and H(B.loot*(0.4+0.2*(b.won or 0))*(b.keep or 1)/100)*100 or 0 end
local function bl(...)return(e.F[8058]or e.cold(8058,function()return d,Q,c,X,z,a,n,o,G,I,l,af end))(...)end
s.later('he_split:? he_loud:? he_cop:? he_back:? he_rage:? he_call:?',225,function()return r,d,c,X,a,o,bl,G,cP,I,l,S end)
function c.next(j)local b=c.s;b.at=j;b.atd=l();return c.show()end
function c.show()local b=c.s;local p={c=n.S(a.hero)or b.cid or 1}if b.at=='he_split'then p.v=c.take();p.m,p.s2=a.dollars(p.v),tostring(b.cut or 40)end
if s.push(b.at,p)then b.at=nil;a.screen='scene';return true end
end
local function aa()local b=c.s;if(J.prisonDays or 0)>0 or n.S(a.hero)~=b.cid then a.err=d(false,'You have to be in the town of ')..n.title(n.Cities()[b.cid or 1])..'.';return false end;return true end
function c.start(...)return(e.F[8059]or e.cold(8059,function()return e,d,Q,J,c,z,a,n,o,l,bc end))(...)end
function c.cut(h)c.s.cut=x((c.s.cut or 40)+h,10,80)end
function c.hire(...)return(e.F[8060]or e.cold(8060,function()return e,d,c,X,bt,z,a,x,o,G,aa,l end))(...)end
function c.fire(i)local b=c.s;if b.crew[i]then e.tx(function()c.say=b.crew[i].n..d(false,' leaves and promises to keep quiet.');b.crew[i]=nil;return true end)end end
function c.scout(...)return(e.F[8061]or e.cold(8061,function()return e,d,c,X,z,a,n,o,G,aa,v,I,l end))(...)end
function c.way(q)local b=c.s;b.plan[q]=(b.plan[q]or 0)%3+1 end
function c.ready()local b=c.s;local h=0;for P in pairs(b.crew)do h=h+1 end;return b.k and h>=3 and b.plan[1]and b.plan[2]and b.plan[3]and true or false,h end
function c.go(...)return(e.F[8062]or e.cold(8062,function()return e,r,d,c,a,aa,af end))(...)end
local function _(g)local b=c.s;if not g.alive then return end
if b.at and not s.q[1]and n.S(a.hero)and(J.prisonDays or 0)==0 then c.show();return end
if b.k and(b.act or 0)>0 and not b.at and not s.q[1]then c.close(true);return end
local f=b.due;if f and l()>=f.d and(r.free(10))then if r.push(f.k,{n=f.n,f=f.f,v=f.v,m=a.dollars(f.v)})then b.due=nil;b.who=f.n end;return end
if b.k and l()-b.since>540 then a.log(d(false,'Big work'),d(false,'You waited too long, and the crew broke up.'));c.close();return end
local a_=a.Street and a.Street.get()if not b.open and not b.asked and L.age(g)>=20 and g.cash>=300 and r.free(40)and o(((a_ and a_.jobs or 0)>=3)and 12 or 160)==1 then b.asked=1;local h,k=a.Foe.somebody(nil,o(2)==1);r.push('he_call',{n=h,f=k and true or false})end
end
function c.heir()c.s={crew={},plan={}}end
local function b2(...)return(e.F[8063]or e.cold(8063,function()return d,Q,c,z,a end))(...)end
local function ah(...)return(e.F[8064]or e.cold(8064,function()return d,c,bt,bg,z,a,n,a4,b2,G,af end))(...)end
e.reg('heist',{reset=function()c.s,c.say={crew={},plan={}},nil end,week_end=_,extra=function()return{s=c.s}end,setExtra=function(t)local b=t.s or{};b.crew,b.plan=b.crew or{},b.plan or{};c.s,c.say=b,nil end,
deal_cards=function(ag)local b=c.s;local a_=a.Street and a.Street.get()if b.k or b.open or a_ and(a_.jobs or 0)>=5 then ag[#ag+1]={b.k and d(false,'Big work: ')..a.lower(z(af().t))or d(false,'Big work'),function()c.say=nil;a.screen='heist'end}end end,
screens={heist=ah},})
end
do
local a=e.V
local G,I,v,H,x=e.math.fl,e.math.min,e.math.max,e.math.round,e.math.clamp
local d=a.L
local n,J,s,M,L,r,X=a.World,a.EduLaw,a.Scene,a.Politics,a.Hero,a.Tale,a.Odds
local o,S=s.dice,r.page
local function z(w)return d(w[1],w[2])end
local function l()return a.elapsed or 0 end
local c={s={done={}}};a.Riddle=c
local aC={{id='bell',t={false,'The bell is gone'},x={false,'In the night a bell weighing half a ton vanished from the tower. Nobody heard a thing, which is what hurts most.'},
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
}local bR={{{false,'left-handed'},{false,'right-handed'},{false,'The knot and the scratches were made by a left hand.'},{false,'The knot was pulled tight by a right hand, like everybody\'s.'},{false,'"The left hand it was, I saw it!"'},{false,'"It was the right hand that waved, for sure."'}},
{{false,'tall'},{false,'short'},{false,'Marks at a height no short person could reach.'},{false,'Everything was touched low, close to the ground.'},{false,'"A huge shadow, up to the lamp!"'},{false,'"A tiny figure, I took it for a child."'}},
{{false,'smokes a pipe'},{false,'does not smoke'},{false,'Ash, warm and smelling of cherry.'},{false,'No ash, no smell of smoke, but a mint wrapper.'},{false,'"There was a smell of smoke, a nice one."'},{false,'"No smoke at all. I have a nose, you know."'}},
{{false,'walks with a limp'},{false,'walks evenly'},{false,'One footprint is deeper than the other.'},{false,'The footprints are even, as if along a ruler.'},{false,'"The steps went: tap, shuffle. Tap, shuffle."'},{false,'"The walk was light and even, with a skip in it."'}},
{{false,'in a yellow scarf'},{false,'in a grey coat'},{false,'A yellow thread on a nail.'},{false,'A grey thread on a nail, from a coat.'},{false,'"The scarf was like a lantern."'},{false,'"A grey figure, lost in the night."'}},
{{false,'cannot stand dogs'},{false,'loves dogs'},{false,'The dog was shut in the shed, with a bone thrown from afar.'},{false,'The dog did not bark; its belly has been scratched.'},{false,'"They went three yards round to avoid my dog."'},{false,'"My dog was wagging its tail. The traitor."'}},
}c.CASES,c.ATTR=aC,bR
local bg={{false,'the chemist\'s'},{false,'the school'},{false,'the bathhouse'},{false,'the undertaker\'s'},{false,'the band'},{false,'the tax office'},{false,'a retired circus act'},{false,'the pawnshop'},{false,'the choir'},{false,'the beehives'}}
local bS={{false,'"Better ask the neighbours. The things they will tell you about me!"'},{false,'"I was asleep that night. The pillow will confirm it."'},{false,'"Me? Never. And how much does one get for it?"'},{false,'"You ask well. Tea?"'},{false,'"If you find out who it was, shake their hand. I mean, arrest them."'}}
s.later('rd_call:?',226,function()return c,l,S end)function c.fits(q,a8)local b=c.s;local m=b.who[q];local bG=0
for j,F in ipairs(b.cl)do if not a8 or F[3]then if m.a[F[1]]~=F[2]then if j<=3 then return false end;bG=bG+1 end end end
return bG<=1 and(a8 or bG==1)end
function c.open(...)return(e.F[8065]or e.cold(8065,function()return aC,bS,d,c,bg,z,a,n,o,l end))(...)end
local function aa()if(J.prisonDays or 0)>0 or n.S(a.hero)~=c.s.c then a.err=d(false,'That is in another town: ')..n.title(n.Cities()[c.s.c or 1])..'.';return false end;return true end
function c.talk(q)local b=c.s;local m=b.k and b.who[q];if not m or not aa()or(m.met or 0)>=2 or not a.Week.spend(30)then return false end
return e.tx(function()m.met=(m.met or 0)+(X.s(5)>=7 and 2 or 1);m.met=I(2,m.met);b.say=m.n..': '..s.say(bS[(m.h+m.met)%#bS+1],m);return true end)
end
function c.look(q)local b=c.s;local F=b.k and b.cl[q];if not F or F[3]or not aa()or not a.Week.spend(45)then return false end
return e.tx(function()F[3]=1;b.say=nil;return true end)end
function c.clue(q)local F=c.s.cl[q];return z(bR[c.s.at[F[1]]][(q<=3 and 3 or 5)+1-F[2]])end
function c.trait(m,y)return z(bR[c.s.at[y]][2-m.a[y]])end
function c.accuse(...)return(e.F[8066]or e.cold(8066,function()return e,aC,d,c,X,M,s,z,a,n,o,aa,I,l end))(...)end
local function _(g)local b=c.s;if not g.alive then return end
if b.k and l()>b.by then b.done[aC[b.k].id]=1;b.last=l();a.log(d(false,'A mystery'),d(false,'Time ran out, the trail is cold: ')..a.lower(z(aC[b.k].t))..'.');b.k,b.fin=nil,nil;return end
if b.k or l()<90 or l()-(b.last or-999)<300 or not r.free(24)or o(14)>1 then return end
local C={};for q,F in ipairs(aC)do if not b.done[F.id]then C[#C+1]=q end end
if C[1]then local j=C[o(#C)];b.last=l();r.push('rd_call',{k=j,m=z(aC[j].t)})end
end
function c.heir()local b=c.s;if not b.k then b.done,b.fin={},nil end end
local function ah(...)return(e.F[8067]or e.cold(8067,function()return aC,d,c,bg,z,a,n,v,l end))(...)end
e.reg('riddle',{reset=function()c.s={done={}}end,week_end=_,
extra=function()return{s=c.s}end,setExtra=function(t)local b=t.s or{};b.done=b.done or{};c.s=b end,deal_cards=function(ag)local b=c.s;if b.k then ag[#ag+1]={d(false,'A mystery: ')..a.lower(z(aC[b.k].t)),function()a.filter=1;a.screen='riddle'end}end end,
screens={riddle=ah},})
end
do
local a=e.V
local G,I,v,H,x=e.math.fl,e.math.min,e.math.max,e.math.round,e.math.clamp
local d=a.L
local n,J,s,M,L,r,X,bq=a.World,a.EduLaw,a.Scene,a.Politics,a.Hero,a.Tale,a.Odds,a.Events
local o,S=s.dice,r.page
local function z(w)return d(w[1],w[2])end
local function l()return a.elapsed or 0 end
local c={s={done={}}};a.Era=c
local Q={{id='steam',y=1900,t={false,'The age of steam'},r={{false,'Food is 10% cheaper'},{false,'The police go on foot: caught less by 4'},{false,'Everybody coughs: nerves are strong'}},food=0.9,pts={caught=-4}},
{id='jazz',y=1920,t={false,'Jazz and the dry law'},r={{false,'Shadow firms bring in half as much again'},{false,'Ordinary trade +8%'},{false,'The police are fiercer: caught more by 4'}},econ=4,biz=1.08,dark=1.5,pts={caught=4,talk=2},wk={mood=1}},
{id='bust',y=1930,t={false,'The great crash'},r={{false,'Trade -12%, towns grow poor'},{false,'Goods are 15% cheaper'},{false,'More robberies in the streets'}},econ=-8,goods=0.85,biz=0.88,pts={prey=15,scare=2}},
{id='ration',y=1939,t={false,'Ration cards and blackout'},r={{false,'Food is 30% dearer, goods 15%'},{false,'It is dark: stealth +6'},{false,'Strangers are trusted less: persuading -3'}},econ=-4,food=1.3,goods=1.15,dark=1.3,pts={sneak=6,talk=-3},wk={stress=1}},
{id='build',y=1946,t={false,'The great rebuilding'},r={{false,'Towns grow, trade +10%'},{false,'People are kinder: persuading +4'},{false,'Fewer attacks'}},econ=7,biz=1.1,pts={talk=4,prey=-10}},
{id='space',y=1958,t={false,'Everybody looks up'},r={{false,'The mood rises by itself'},{false,'Trade +6%'},{false,'The police have radios: caught more by 3'}},econ=5,biz=1.06,pts={caught=3},wk={mood=1}},
{id='queue',y=1973,t={false,'The time of queues'},r={{false,'Goods are 20% dearer'},{false,'Trade -6%, shadow trade +25%'},{false,'It is all about whom you know: persuading +5'}},econ=-4,goods=1.2,biz=0.94,dark=1.25,pts={talk=5},wk={stress=1}},
{id='boom',y=1983,t={false,'Shoulder pads and money'},r={{false,'Trade +15%'},{false,'Goods are 10% dearer'},{false,'Threats +4: people talk like that now'}},econ=6,goods=1.1,biz=1.15,pts={scare=4},wk={stress=1}},
{id='net',y=1996,t={false,'The wired world'},r={{false,'Cameras on poles: caught more by 7, stealth -5'},{false,'Goods are 10% cheaper'},{false,'Fewer attacks, more boredom'}},econ=3,goods=0.9,pts={caught=7,sneak=-5,prey=-15}},
}c.LIST=Q
function c.no(u)local h=1;for q,f in ipairs(Q)do if(u or a.year)>=f.y then h=q end end;return h end
function c.now()return Q[c.no()]end
local eN,dI=bq.priceMult,bq.bizMult
function bq.priceMult(D,ae)local f=c.now();return eN(D,ae)*(ae==1 and(f.food or 1)or ae~=2 and(f.goods or 1)or 1)end
function bq.bizMult(k)local f=c.now();return dI(k)*(k.illegal and(f.dark or 1)or not k.illegal and(f.biz or 1)or 1)end
a.Temper.more[#a.Temper.more+1]=function(aR)local f=c.now().pts;return f and f[aR]or 0 end
local cu={steam={{false,'The world hums and smells of coal. Everything has been invented, say the papers; it only remains to wipe the windows. At the station a lady asks whether the speed will blow off her hat.'}},
jazz={{false,'Wine has been banned, and everybody has started to drink it. Behind a door marked "Coffins" a trumpet is playing. Dresses are shorter, nights are longer.'}},
bust={{false,'On Tuesday everybody was rich. On Wednesday a stockbroker asked you for an apple. He had something to sit on: a sack of shares.'}},
ration={{false,'Windows are crossed with tape, the lamps are out. Bread is rationed, and jokes are served in small portions too. Neighbours who have not spoken for ten years are sharing potatoes.'}},
build={{false,'Scaffolding, mortar and whistling everywhere. A bricklayer gives every brick a name. "This is Zoe. She will hold the window."'}},
space={{false,'A little star beeps on the radio, and the whole street stands on the roofs with binoculars. The sweeper says somebody will have to clean up there, too.'}},
queue={{false,'The queue goes round the corner. In front they do not know what is being sold; behind they do not know it has run out. In the middle two people got married.'}},
boom={{false,'Everybody talks on a telephone the size of an iron. A neighbour has bought a pager and waits for it to beep. It does not. The neighbour is happy.'}},
net={{false,'You can write to somebody at the other end of the world. You wrote: "Hello." The answer came in a second: "Who is this?" It made you think.'}},
}local function ex(p,E,F)return{{{false,'Put on your best and go out'},p,{mood=8,fame=1}},{{false,'Sit it out at home, with tea'},E,{stress=-10}},F}end
s.later('er_steam:? er_jazz:? er_bust:? er_ration:? er_build:? er_space:? er_queue:? er_boom:? er_net:?',227,function()return Q,cu,ex,S end)
local cr={steam={45,2.5},jazz={55,2},bust={35,4},ration={60,1.8},build={70,1.6},space={45,2.5},queue={60,1.8},boom={40,3},net={30,5}}local function eP(ae)return function(g,p)local h=p.v or 50;if c.s.lend then return{false,'You have already put money into one wonder. The second can wait.'}end;if r.need(g,h)then return false end;g.cash=g.cash-h;c.s.lend={v=h,d=l()+200+o(300),e=ae};return{false,'They gave you a receipt with a flourish. The flourish cost more than the paper. Expect news in half a year or a year.'}end end
s.later('ea_steam:? ea_jazz:? ea_bust:? ea_ration:? ea_build:? ea_space:? ea_queue:? ea_boom:? ea_net:? er_pay:? er_lost:?',228,function()return L,r,d,X,a,o,G,S,eP end)
local function _(g)local b=c.s;if not g.alive then return end
local j=c.no();local f=Q[j]if f.wk and(J.prisonDays or 0)==0 and o(2)==1 then for k,h in pairs(f.wk)do g[k]=x((g[k]or 50)+h,0,100)end end
local C=b.lend
if C and l()>=C.d and r.free(0)then
local F=cr[C.e]or cr.jazz;local bP=o(100)<=F[1];local w=bP and H(C.v*F[2])or C.v
if r.push(bP and'er_pay'or'er_lost',{v=w,m=a.dollars(w),s2=z(s.defs['ea_'..C.e].t)})then b.lend=nil end;return
end
if b.e~=j then if not b.e and a.year>f.y+2 and l()<400 and o(6)>1 then return end;if r.free(7)then if r.push('er_'..f.id,{})then b.e,b.ed=j,l();a.Past.add(d(false,'A new age: ')..z(f.t)..'.')end end;return end
if not b.done[f.id]and not b.lend and l()-(b.ed or 0)>240 and r.free(30)and o(30)==1 then
local h=r.part(0.12,15,8000);if r.push('ea_'..f.id,{v=h,m=a.dollars(h)})then b.done[f.id]=1 end
end
end
function c.heir()c.s.lend=nil end
local function ah(...)return(e.F[8068]or e.cold(8068,function()return d,Q,c,cu,z,a end))(...)end
r.menu(function()return d(false,'The times: ')..a.lower(z(c.now().t)),a.go('era')end)e.reg('era',{reset=function()c.s={done={}}end,week_end=_,city_mod=function(D)local f=c.now();if f.econ then D.econMod=(D.econMod or 0)+f.econ end end,
extra=function()return{s=c.s}end,setExtra=function(t)local b=t.s or{};b.done=b.done or{};c.s=b end,screens={era=ah},})
end
do
local a=e.V
local G,ao,I,v,H,x=e.math.fl,e.math.abs,e.math.min,e.math.max,e.math.round,e.math.clamp
local d=a.L
local n,a0,ad,L,V=a.World,a.Civic,a.Know,a.Hero,a.Store
local K={edit='',lat=false,cap=true,walkMsg=nil,scaleCid=nil,scaleIdx=1,arch={}}
a.UI=K
local function aa()return n.S(a.hero)end
local function cR()a.screen=aa()and'place'or'map'end
function K.topBar(eG)a.cut(0,0,480,78)a.statusLine()a.line(0,77,479,77);a.line(60,36,60,77)for q=0,2 do a.ink(15,46+q*9,30,4)end
a.hit(0,35,60,43,a.go('menu'),d(false,'Menu'))
local c7=a.weekday()a.bold(68,39,a.weekdays()[c7],130,18);a.text(68,58,a.stamp(0),130,16)a.hit(62,36,137,41,a.go('season'),d(false,'Calendar'))if eG and a.sel~=a.hero and n.routeSteps(a.sel)then
a.card(204,39,142,35,a.go('trip'))a.bold(206,46,d(false,'Set off'),138,19,true)
elseif a.Week then
local ct=a.Jobs and a.Jobs.current
local p,E=d(false,'Shift'),d(false,'ahead')if a.Trip and a.Trip.away()then p,E=d(false,'Away'),d(false,'week plan')elseif a.Runs and a.Runs.away()then p,E=d(false,'On a run'),d(false,'the way home')
elseif not ct then p,E=d(false,'No job'),d(false,'week plan')elseif c7>5 then p,E=d(false,'Day off'),d(false,'week plan')elseif ct.lastShiftDay==a.elapsed then E=d(false,'is over')end
a.line(200,36,200,77)a.bold(208,39,p,122,18);a.text(208,58,E,122,16);a.bold(333,43,'›',16,24)
a.hit(201,36,150,41,a.go(a.Runs and a.Runs.away()and'run'or'week_plan'),d(false,'Week plan'))end
K.skips(77)end
function K.live(h)if a.Runs and a.Runs.locked()then return end
if a.screen~='week_report'then K.from={a.screen,a.filter,a.page}end
a.Week.advanceTurn(h)
end
function K.resume()local k=K.from
K.from=nil
if k and e.screens[k[1]]and a.person.alive then a.screen,a.filter,a.page,a.navFilter=k[1],k[2],k[3],true
else a.screen=aa()and'place'or'map'end
end
local dr={map={26,24,'A+B+B,G,<,<->-9-9.:.7.7/8/6/60404151313242222333232414150506160607/7/808/8/9.9.:/:.:.<-<-=.=.>->-?.?.@,@W@<@<A-A-B.B.C-C -C-D.D.F/F/G.G/G/H0H0I/I0I0J1J1K0K1K1L2L2M3M1M2M2N4N4O5O3O4O4P6P6Q8Q8R7R:R:S9S>S>T;THTCTCU@UBUBVBSCSASBSBRCRCQBQBPCPCOBO BOBNDNDMBMBLDLDKEKBKBJEJEIBIBHEHEGFGBGBFFFFGEGEKDKDNCNCTETESJSJRIRLRLQMQKQKPKQMQMPOPOOPONOOOONQNQMRMPMQMQLRLRKSKSJTJRJSJ SJSITITHUHSHTHTGUGUFTFUFUDVDVCUCUBVBVAUAUHTHTJSJSKRKRMQMQNPNPOOOOPMPMQLQLRJRJSHSHT>T>S:S:R8R8P8Q6Q6P5P5O4O4N3N3M2M2L1L1J 1J0J0H/H/F.F.A1A1B<B<C5C8C8D<D<E?E>E>F<F<G=G;G;H:H;H;G<G<E>E>DADAC?C@C@BABAAAD?D?E<E<@C@CAEAEBFBDBEBECFCFDHDHEIEGEHEHFIF IFIGJGJHJGIGIEHEHDFDFBEBE@@@@?>?>>?>=>==>====<;<;;<;:;::;::::9999899:9:;;;;<=<=>>>>@B@B>C>C=D=B=B<E<E;D;G;G<J<J=G=N=N>Q> Q>G>G?V?V>U>U=V=V<U<U:T:T9U9T9T8S8S7T7T6R6R5S5R5R4Q4Q3R3P3P2Q2O2O1P1N1N0O0M0M/K/K0K.L.I.I-J-E-I-I.K.K/M/M0N0N1O1O2P2P3Q3 Q3Q4R4R6S6S8T8T:U:U?Q?Q>N>N=J=J<G<G:E:F:F9H9H8I8H8H9G9G;E;E<D<D=C=C>B>B@.@.9/9/707051514242232314140606/8/808.9.9-<-<,@, @,@-B-A-A.@.@/A/A0@0@1A1A2?2?3A3A4?4?5>5A5A6>6>7A7A8>8>9=9A9A:=:'},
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
}function a.pic(aF,t,u,aL)local B=dr[aF]if not B then return end
t,u=H(t)-B[1],H(u+a.oy)-B[2]if aL and B.x==t and B.y==u then for j=1,#B.p do a.g:polyline(B.p[j])end;return end
if aL then B.x,B.y,B.p=t,u,{}end
for R in B[3]:gmatch('%S+')do
local D={R:byte(1,-1)}
for j=1,#D do D[j]=D[j]-(D[j]>92 and 41 or 40)+(j%2==1 and t or u)end
if aL then B.p[#B.p+1]=D end
if#D==4 and not aL then a.g:line(D[1],D[2],D[3],D[4])else a.g:polyline(D)end
end
end
function K.dock()local ck=a.ru and{'Карта','Место','Герой','Дела','Дневник'}or{'Map','Place','Hero','Affairs','Journal'}
local cl={'map','place','hero','deals','journal'}a.cut(0,704,480,96);a.line(0,705,479,705)for q=1,5 do
local t=(q-1)*96
local cA=(a.screen==cl[q])or(q==1 and a.screen=='world')a.hit(t,706,96,94,function()a.open(cl[q],1);a.layerKey=nil end,ck[q])
if cA then a.ink(t+8,706,80,6)end
a.pic(q==3 and a.person and a.person.sex==2 and'lady'or cl[q],t+48,743,a.g.polyline~=nil)if cA then a.bold(t,774,ck[q],96,16,true)else a.text(t,774,ck[q],96,16,true)end
end
end
function K.skips(Y)if not(a.Week and a.person and a.person.alive and a.playing())then return false end
a.cut(351,35,129,Y-35)for q,h in ipairs({1,7})do
local t=352+(q-1)*64
a.ink(t,35,2,Y-35)a.hit(t,35,64,Y-35,function()K.live(h)end,q==1 and d(false,'Day')or d(false,'Week'))local T=G((35+Y)/2)-9
for j=1,q do
local m,D=t+33-q*7+(j-1)*13,{}for i=0,10 do local R=1+I(i,10-i)*2;local C,f=m,m+R;if i%2==1 then C,f=f,C end;D[#D+1]=C;D[#D+1]=T-6+i;D[#D+1]=f;D[#D+1]=T-6+i end
a.g:polyline(D)end
a.bold(t+2,T+8,q==1 and d(false,'Day')or d(false,'Week'),61,15,true)end
return true
end
local function cK()local aK=V and V.loadIndex()a.header('LIFE 17   /   '..e.ver)a.icon(240,160,2)a.bold(8,258,d(false,'Life Simulator'),464,29,true)
local bF=aK and aK.slots[aK.lastSlot or 0]local u=308
if bF then
a.btn(8,u,464,76,d(false,'Continue: ')..bF.heroName..' · '..bF.dateStr,function()V.loadSlot(bF.sid)end)u=u+86
end
a.btn(8,u,464,70,d(false,'New life'),function()a.Guide.newGame()end)
a.btn(8,u+78,464,62,d(false,'Random fate'),function()a.pending,a.nn,a.nd,a.start,a.draft=1,2,5,e.cfg.defaultStartYear or 1932,''a.candidate=nil;L.reroll()local U=a.Story
a.originPick=U and(1+G(a.now()/7)%#U.ORIGINS)or 1
a.screen=U and'origin'or'creator'
end)a.btn(8,u+148,228,62,d(false,'Saves'),a.go('slots'))a.btn(244,u+148,228,62,d(false,'Worlds and lives'),function()a.open('roster',2)end)if aK and aK.hasLegacy11 then
a.btn(8,u+218,464,56,d(false,'Import 1.1 save (#')..tostring(aK.legacySeed)..')',a.go('import11'))
end
a.btn(8,722,150,64,a.ru and'English'or'Русский',a.otherLang)a.btn(322,722,150,64,d(false,'Exit'),a.quit)a.btn(165,722,150,64,d(false,'How to play'),function()a.Guide.topic=nil;a.screen='help'end)end
local function d1()a.header(d(false,'A world from 1.1'))
a.wrap(d(false,'A 1.1 save was found. The original file stays untouched. How to continue?'),84)a.btn(8,240,464,72,d(false,'Live in this world'),function()V.importLegacy11(true,1)end)
a.btn(8,328,464,72,d(false,'Open as an atlas'),function()V.importLegacy11(false,2)end)a.bottom(a.go('start'))end
local function ek(...)return(e.F[8069]or e.cold(8069,function()return d,V,a end))(...)end
local function eg(...)return(e.F[8070]or e.cold(8070,function()return d,V,K,a end))(...)end
local function dS()local e4=K.bio and V.readCompletedBio(K.bio)a.header(d(false,'A finished life'))a.wrap(e4 or d(false,'No details are left.'),80,444,26)
a.bottom(function()a.open('roster',3)end)end
local dy={2,3,5,7,9}local df={{1925,{false,'Horses, steam and kerosene. A letter takes a week.'}},{1945,{false,'Motor cars, radio, the first aeroplanes.'}},
{1970,{false,'Highways, fridges, a television next door.'}},{1995,{false,'A television for all, a computer at the institute.'}},{9999,{false,'The internet, then a phone in every pocket.'}},
}local function eX(...)return(e.F[8071]or e.cold(8071,function()return a,G,H end))(...)end
local function e_(t,u)for j=0,15 do
local p,i=j*math.pi/8,j%2==0 and 21 or 17
a.line(t+12*math.cos(p),u+12*math.sin(p),t+i*math.cos(p),u+i*math.sin(p))end
local ab={}for j=0,16 do local p=j*math.pi/8;ab[#ab+1],ab[#ab+2]=H(t+9*math.cos(p)),H(u+a.oy+9*math.sin(p))end
a.g:polyline(ab)for j=-2,6,2 do local m=math.sqrt(81-j*j);a.line(t+j*0.4,u+j,t+m,u+j)end
end
local function ea(...)return(e.F[8072]or e.cold(8072,function()return e,df,L,d,dy,K,a,n,x,G,v,I,eX,e_ end))(...)end
local function dU(...)return(e.F[8073]or e.cold(8073,function()return d,a,G end))(...)end
local function dV(...)return(e.F[8074]or e.cold(8074,function()return L,d,V,K,a,x,v end))(...)end
function K.createLife()local g=a.candidate or L.reroll()local l=G(a.now())e.resetState()a.seed=tonumber(a.draft)or(1+(l*7+74219)%999983)
if a.seed==0 then a.seed=1 end
a.hr=1+(a.seed*31+l)%99991
a.profile=a.mode or 1;a.chance=a.pendingChance or 6
a.nations=a.nn or 2;a.density=a.nd or 5
a.base=a.start or 1932;a.year=a.base;a.date(7);a.day=1;a.hour,a.minute=8,0;a.elapsed=0
a.atlasMode,a.debug,a.boat,a.car=false,false,false,false
a.logbook,a.logPages,a.pressPages={},0,0
a.gv=2
K.arch,K.walkMsg={},nil
V.newGame()a.inGame=true
n.resize(a.pending or 1)n.gen()L.spawn(g)a.candidate=nil
n.updateRoutes()a.nav,a.savedDay,a.saveTaps={},0,0
a.dirty=true
a.open('place',1)V.saveSlot(0,true)
if a.Story and a.Story.pending then a.screen='story'end
end
local function cD()K.createLife()if a.Past and#a.Past.before>1 then a.open('life',2)end
end
function K.startLife()local aK=V.loadIndex()local b=aK.slots[0]if b then
a.confirm(d(false,'Start a new life?'),b.heroName..', '..b.dateStr..d(false,': this life is in the autosave and will be replaced. To keep it, copy it to a slot in Saves.'),cD,d(false,'Start the new one'))
else cD()end
end
local function d4(...)return(e.F[8075]or e.cold(8075,function()return d,K,a,G end))(...)end
local function cJ()local cE=(a.screen=='world')n.prepare()n.showmap(cE)K.topBar(true)local bX=a.ink
local eW={
{function(t,u)a.pic('flag',t,u)end,a.go('spots'),d(false,'My places')},{function(t,u)a.pic('layers',t,u)end,a.go('layers'),d(false,'Map layers')},{function(t,u)bX(t-10,u-1,21,3);bX(t-1,u-10,3,21)end,function()if cE then a.screen='map';return end
local W=n.S(a.sel)if W and not n.Cities()[W].ghost and a.Town then a.Town.show(W);a.Town.back='map'else a.err=d(false,'Only towns can be seen closer: tap one of them first.')end
end,d(false,'Closer')},
{function(t,u)bX(t-10,u-1,21,3)end,a.go('world'),d(false,'Farther')},{function(t,u)a.pic('aim',t,u)end,function()a.sel=a.hero;a.center=a.hero;a.layerKey=nil;a.screen='map'end,d(false,'To me')}}for j,E in ipairs(eW)do
local u=327+49*(j-1)a.cut(422,u,52,45);a.card(422,u,51,44);a.hit(422,u,51,44,E[2],E[3])
E[1](448,u+22)end
a.cut(0,576,480,128);a.card(7,580,466,118)if n.drawMiniIcon then n.drawMiniIcon(a.sel,38,636)end
a.line(68,590,68,688)local D=n.city(a.sel)local W=n.S(a.sel)a.bold(78,588,D and n.title(D)or n.name(a.sel),222,22)local at=D and W and ad.publicSummary(W)or nil
a.text(78,620,at and(at.popStr..' · '..at.econTag)or n.temp(a.sel),222,17)local c4=n.routeSteps(a.sel)local b_=(at and at.badge and at.badge~='')and(' · '..(at.badge:match('^[^·]+ ·[^·]+')or at.badge):gsub(' $',''))or''a.text(78,652,a.sel==a.hero and(d(false,'You are here')..b_)
or(c4 and c4>0)and(d(false,'on foot ')..math.ceil((n.routeCost(a.sel)or 5)/5)..d(false,' h')..b_)or(d(false,'no way on foot')..b_),222,16)if a.sel==a.hero then
a.btn(306,586,160,104,aa()and d(false,'Enter')or d(false,'Camp'),function()a.open('place',1)end)
else
a.btn(306,586,160,50,D and d(false,'About')or d(false,'Inspect'),a.go('inspect'))a.btn(306,640,160,50,d(false,'Route'),a.go('trip'))end
K.dock()end
local function c1(...)return(e.F[8076]or e.cold(8076,function()return ad,K,a,n end))(...)end
local function dT(...)return(e.F[8077]or e.cold(8077,function()return e,ad,d,K,a,n,x,aa,cR,v end))(...)end
local function d2(...)return(e.F[8078]or e.cold(8078,function()return ad,d,a,n,c1 end))(...)end
local function em(...)return(e.F[8079]or e.cold(8079,function()return e,a0,L,ad,d,K,a,n,x,G,aa,cR,v,H end))(...)end
local function dK(...)return(e.F[8080]or e.cold(8080,function()return e,L,d,K,a,n,x,G end))(...)end
function K.eatRation()local g=a.person
if(g.rations or 0)<1 then a.err=d(false,'No rations left.');return end
if g.satiety>=95 then a.err=d(false,'You are full.');return end
e.tx(function()g.rations=g.rations-1;g.satiety=x(g.satiety+40,0,100)end)
end
function K.takeMeds()local g=a.person
if(g.meds or 0)<1 then a.err=d(false,'No medicine left.');return end
if(g.illness or 0)==0 then a.err=d(false,'You are healthy. Keep it for later.');return end
e.tx(function()g.meds=g.meds-1;g.illness=g.illness-1;L.heal(g,8)end)
a.err=g.illness==0 and d(false,'You are healthy.')or d(false,'You feel better.')end
local function ee()K.topBar(false)local g=a.person
local W=aa()local D=n.city(a.hero)if not D or D.ghost then dK(g);K.dock();return end
if a.Doom and a.Doom.door()then a.screen='scene';return end
ad.onArrive(W)local at=ad.publicSummary(W)local cL=a.Events and a.Events.here(W)[1]a.bold(16,84,n.title(D),448,24)a.text(16,118,at.popStr..' · '..at.econTag..' · '..n.temp(a.hero)..(cL and(' · '..a.Events.title(cL))or''),448,18)
a.tabs({d(false,'Places'),d(false,'The town'),d(false,'People'),d(false,'Plan')},{[4]=function()a.Town.show(W)end})if a.filter==1 then
local y,bf,be=a.Jobs and a.Jobs.current,a.Items,a.Biz
local eS=bf and bf.weeklyRoomRent(D)or 8
local ey=g.housing=='hotel'and d(false,'a hotel')or g.housing=='relatives'and d(false,'you live with relatives')or g.housing=='own'and d(false,'your own house')
or bf and bf.lease and('$'..bf.lease.weekly..d(false,' a week'))or(d(false,'no roof! from $')..v(3,H(eS*0.65)))local a1=a.EduLaw
local ew={{d(false,'Every day'),{d(false,'Going out'),d(false,'food, rest, people'),'go_walk'},
{d(false,'Shops'),d(false,'food, clothes, presents'),'shop'},{d(false,'Housing'),ey,'housing'},{d(false,'Clinic'),(g.illness or 0)>0 and d(false,'you are ill: go')or d(false,'from $6'),'clinic'}},
{d(false,'Work and money'),a.Trip and a.Trip.cur and{d(false,'Business trip'),d(false,'done ')..a.Trip.cur.p..d(false,' of ')..a.Trip.cur.n,'mission'}or{d(false,'Work'),y and('$'..y.weeklyPay..d(false,' a week'))or d(false,'vacancies'),'jobs'},
{d(false,'Odd jobs'),d(false,'for a few hours'),'gigs'},{d(false,'Business'),be and#be.firms>0 and(d(false,'cash ')..a.dollars(be.firms[1].cash))or d(false,'from a stall to a plant'),'business',be and#be.firms>0 and 1 or 2},
{d(false,'Bank'),a1 and#a1.loans>0 and d(false,'you have a loan')or d(false,'borrow or pay back'),'bank'}},{d(false,'The town'),{d(false,'Study'),a1 and a1.course and d(false,'course in progress')or d(false,'courses, diplomas'),'edu_law'},
{d(false,'Court and law'),a1 and a1.legalCase and d(false,'a case against you!')or d(false,'what is allowed here'),'law'},{d(false,'Town Hall'),a.Politics and a.Politics.mayorCid==W and d(false,'your office')or d(false,'mayor, elections'),'politics'},
{d(false,'Station'),d(false,'tickets, lifts, cars'),'transit',1},{d(false,'Newspaper'),a.Press.fresh()and d(false,'new issue, $1')or d(false,'issue bought'),function()a.Press.view=nil;a.open('press',1)end},
{d(false,'Club'),d(false,'bets, loans, risk'),'underworld',1}},}local u=204
for P,ak in ipairs(ew)do
a.bold(12,u,ak[1],300,16);a.line(12+(ak[1]and#ak[1]>0 and 150 or 0),u+11,470,u+11);u=u+22
local j=0
for m=2,#ak do
local bN=ak[m];local af=bN[3]
if type(af)=='function'or e.screens[af]then
local t=8+j%2*234;local w=u+G(j/2)*60
j=j+1
a.card(t,w,230,56,type(af)=='function'and af or function()a.open(af,bN[4]or 1)end)a.bold(t+12,w+5,bN[1],208,20)a.text(t+12,w+31,bN[2],210,16)
end
end
u=u+G((j+1)/2)*60+4
end
elseif a.filter==2 then
c1(W,207,61)else
local eL=a.Social and a.Social.townPeople(W)or{}for q,aX in ipairs(eL)do
local u=208+(q-1)*82
a.card(8,u,464,76,function()a.Social.openTalk(aX)end)a.Face.who(13,u+4,0.62,aX)
a.bold(84,u+8,aX.name,238,20)a.text(84,u+34,aX.role..' · '..a.lower(aX.place),356,17)a.box(330,u+14,90,12);a.ink(332,u+16,G(86*x(aX.trust,0,100)/100),8)a.text(84,u+54,a.Social.friendTier(aX.trust),290,16)a.bold(446,u+22,'›',22,28)end
a.btn(8,624,464,62,d(false,'Mayor: ')..a0.mayor(D),function()ad.record(W,'mayor',a0.mayor(D),d(false,'town hall'),true)if e.screens.politics then a.screen='politics'end
end)end
K.dock()end
local function d_(...)return(e.F[8081]or e.cold(8081,function()return L,d,K,a,n,x,G,aa,v end))(...)end
local function dX(...)return(e.F[8082]or e.cold(8082,function()return e,d,K,a end))(...)end
local bT={rent={false,'Room'},jobs={false,'Work'},clinic={false,'Clinic'},edu={false,'Study'},mayor={false,'Mayor'},price={false,'Prices'}}
local function eo(j)if bT[j]then return d(bT[j][1],bT[j][2])end
local ae=tonumber(tostring(j):match('^item_(%d+)$'))local B=ae and a.Items and a.Items.def(ae)return B and d(B[2],B[3])or tostring(j)end
local function eC(h)local cF,cf=a.logbook or{},V.pageSize
local ap=(a.logPages or 0)*cf
local ak=ap+#cF-h+1
if ak>ap then return cF[ak-ap]end
local bJ=G((ak-1)/cf)+1
if K.arch.n~=bJ or K.arch.g~=a.gid then K.arch={n=bJ,g=a.gid,e=V.readArchivePage('lg',bJ)}end
return K.arch.e[ak-(bJ-1)*cf]or'—'end
local function d3(...)return(e.F[8083]or e.cold(8083,function()return ad,d,V,K,a,n,x,eo,G,aa,eC end))(...)end
function K.walkTo(af)local Z,T=a.Way.start('foot',af);if not Z and T then a.err=T end;return Z end
local function el(...)return(e.F[8084]or e.cold(8084,function()return e,L,d,K,a,n,G,aa,v end))(...)end
local function d6(...)return(e.F[8085]or e.cold(8085,function()return d,V,a end))(...)end
local function eh(...)return(e.F[8086]or e.cold(8086,function()return d,K,a,n,G end))(...)end
local function d9(...)return(e.F[8087]or e.cold(8087,function()return e,d,V,a end))(...)end
local function ej(...)return(e.F[8088]or e.cold(8088,function()return d,V,a end))(...)end
local function dY(...)return(e.F[8089]or e.cold(8089,function()return e,d,V,a,G end))(...)end
e.reg('ui_shell',{drawFallback=cK,dock=K.dock,startLife=K.startLife,createLife=K.createLife,screens={start=cK,import11=d1,slots=ek,roster=eg,bio=dS,
new=ea,code=dU,creator=dV,letter=d4,map=cJ,world=cJ,place=ee,go_walk=em,city_item=dT,hero=d_,deals=dX,journal=d3,
trip=el,inspect=d2,layers=d6,season=eh,menu=d9,settings=ej,diagnostics=dY,}})
end
do
local a=e.V
local G,I,v,x=e.math.fl,e.math.min,e.math.max,e.math.clamp
local d=a.L
local n,L,V=a.World,a.Hero,a.Store
local function z(w)return d(w[1],w[2])end
local aD={topic=nil}a.Guide=aD
local cx={{{false,'Find a place to sleep'},{false,'Without a roof a night gives 24 energy and a shift takes 40. A room or a dormitory: Place, Housing.'},function(g)return g.housing~='none'end,'housing'},
{{false,'Find a job'},{false,'Place, Work. Take any that fits: experience and skill open the next one.'},function()return a.Jobs.current~=nil or a.Biz and#a.Biz.firms>0 or a.Politics.mayorCid>0 end,'jobs'},
{{false,'Live until payday'},{false,'Press Week at the bottom. You are paid on Mondays; food and rent are charged by themselves.'},function(g)return(g.weeksExp or 0)>=1 end,nil},
{{false,'Save $50'},{false,'A reserve for illness. A doctor costs from $6, a lost week costs more.'},function(g)return g.cash>=50 end,nil},{{false,'Study or grow in a trade'},{false,'Evening school: Place, Study. Skill also grows by itself with every shift.'},function(g)return(g.edu or 1)>=2 or a.EduLaw.course~=nil end,'edu_law'},
{{false,'Meet people'},{false,'Place, People. Friends find you work, help with money and vote for you.'},function()return#a.Know.contacts>=2 end,'place'},
{{false,'Choose what to live for'},{false,'A house, a factory, a family, the mayor\'s chair, the road. Goals are in Affairs.'},function(g)return g.housing=='own'or a.Biz and#a.Biz.firms>0 or a.Family and a.Family.p~=nil or a.Politics.mayorCid>0 end,'goals'},
}function aD.nextStep()for j,b in ipairs(cx)do if not b[3](a.person)then return j,b end end end
local dx={{{false,'Where to begin'},{false,'the steps and what is done'}},{{false,'What is on the screen'},{false,'the top line and the bar below'},{
{false,'Top line: time, money, health (HP), energy (En), food (Fd), stress (St). The more the better, except stress.'},
{false,'Five tabs below. Map: where to go. Place: all you can do in town. Hero: health, skills, bag. Affairs: everything begun. Journal: what has happened.'},
{false,'Next to them are two buttons of time: Day and Week. They are on almost every screen.'},{false,'A row with a bracket on the right opens. The arrow at the top left goes back.'}}},
{{false,'How time passes'},{false,'day, week, shift, sleep'},{{false,'Everything takes hours: a walk, a doctor, study. When they run out, press Day: the hero works the shift, eats, sleeps and wakes at eight tomorrow.'},
{false,'Week lives seven days at once. If something important happens, time stops by itself and asks you.'},{false,'The pace of work and the food are set in the Week plan: tap the line to the right of the date.'},
{false,'A whole month can be lived from the calendar: tap the date.'}}},{{false,'Strength, illness, death'},{false,'what kills and what saves'},{
{false,'Only sleep restores energy: 75 under a roof, 60 in a dormitory, 24 outside. A shift takes 32 to 56.'},{false,'Tap any figure in the top line to see what to do about it. The bar, the bath house, the park and rest calm the nerves. At the very edge the game offers by itself.'},
{false,'You can die: of age, illness, an injury at work, a crash, hunger or foolishness. The risk for a year is shown in Hero, Health.'},
{false,'Have a check-up once a year: serious illnesses are silent at first. After death you may go on as your child.'}}},{{false,'Work and study'},{false,'how pay grows'},{
{false,'There is simple work for hands and there are posts for a diploma. Each vacancy says what you lack. A town in decline lays people off more often.'},
{false,'Pay grows with skill. After a couple of months a Promotion button appears on the Jobs screen.'},{false,'Once a week you may take a hard task and do it by hand: an operation, a diagnosis, a powder, a part, wiring, the till, a report. Three stars give money, skill and fame. People remember the work later, not always kindly.'},
{false,'Drivers, engine drivers and pilots make runs over the map: choose the speed, watch tiredness and fuel. Doctors, craftsmen, reporters and detectives drive out to villages.'},
{false,'Heavy work is more dangerous. Engineers, buyers and managers are sent on trips: a bonus and new people.'},{false,'At the Town Hall you may be honest or take money. Choose in Affairs, Service.'}}},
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
{{false,'People and family'},{false,'friends, love, children'},{{false,'Trust grows with meetings and help and fades if a person is forgotten.'},{false,'You may live with somebody close and marry. Children need time and money, but one of them will carry on your story.'}}},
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
}local function dZ(...)return(e.F[8090]or e.cold(8090,function()return e,aD,d,cx,z,dx,a,G,I end))(...)end
function aD.newGame()a.draft='';a.candidate=nil;a.originPick=1;aD.hid=nil;a.screen='pick'end
local function ed(...)return(e.F[8091]or e.cold(8091,function()return aD,L,d,V,a,G end))(...)end
local function bM(h)return function()a.UI.live(h)end end
local bQ={{'page',{false,'Turn pages'}},{'day',{false,'Live a day'},bM(1)},{'week',{false,'Live a week'},bM(7)},{'month',{false,'Live a month'},bM(30)},{'rest',{false,'A day off without a shift'},function()if a.Week.pendingAny()then return bM(1)()end;local as;e.tx(function()a.Week.restDay()end);a.err=d(false,'A day off: you slept well.')end},
{'eat',{false,'Eat lunch · $2'},function()local g=a.person
if n.S(a.hero)and g.cash>=2 then if g.satiety>=92 then a.err=d(false,'You are full.')elseif a.Week.spend(45)then e.tx(function()g.cash=g.cash-2;g.satiety=I(100,g.satiety+42)end);a.err=d(false,'You ate. Food ')..g.satiety..'.'end
elseif(g.rations or 0)>0 then a.UI.eatRation()else a.err=d(false,'No canteen and no ration here.')end
end},{'back',{false,'Back'},function()a.back()end},{'save',{false,'Save the game'},function()if V.saveSlot(0,true)then a.err=d(false,'Saved.')end end},
{'map',{false,'Map'},function()a.open('map',1)end},{'place',{false,'Place'},function()a.open('place',1)end},{'hero',{false,'Hero'},function()a.open('hero',1)end},{'deals',{false,'Affairs'},function()a.open('deals',1)end},{'body',{false,'Health and risk'},function()a.screen='body'end},
{'plan',{false,'The town plan'},function()local F=n.S(a.hero);if F then a.Town.show(F)else a.err=d(false,'You are not in a town.')end end},{'none',{false,'Nothing'},function()end},}a.keys={up=1,down=1,page=true}aD.ACT=bQ
function aD.press(j)
local p=bQ[a.keys[j]or 1]if not p or p[1]=='page'or not a.playing()then return false end
if a.keys.page and(a.pageMax or 1)>1 then return false end
p[3]()return true
end
local function d5(...)return(e.F[8092]or e.cold(8092,function()return bQ,aD,d,V,z,a end))(...)end
e.reg('guide',{screens={help=dZ,pick=ed,keys=d5}})
end
local a=e.V
local G,ao,v,H,x=e.math.fl,e.math.abs,e.math.max,e.math.round,e.math.clamp
local d=a.L
function a.stop()local y=a.task
a.task=nil
if y and y.building then
a.report={peak=y.peak,slow=y.slow,auto=y.auto,taps=y.taps,code=a.seed}
end
if y and y.ticking and ctx and ctx.set_tick then pcall(ctx.set_tick,ctx,0)end
end
function a.repaint(bw)if not ctx or not ctx.invalidate then return end
a.paints=(a.paints or 0)+(bw and 3 or 1)if a.paints>=12 or(bw and(a.screen=='map'or a.screen=='start'))then
a.paints=0
if pcall(ctx.invalidate,ctx,'full')then return end
end
ctx:invalidate()end
function a.autosave(bw)if not a.dirty or not a.Store or a.inGame==false then return end
a.saveTaps=(a.saveTaps or 0)+1
if bw or a.elapsed~=a.savedDay or a.saveTaps>=6 then
a.savedDay,a.saveTaps=a.elapsed,0
a.tidy(true)local Z,dQ=pcall(a.Store.saveSlot,0,false)if not Z or not dQ then a.clean();pcall(a.Store.saveSlot,0,false)end
end
end
function a.schedule(y)if y.pending or y.ticking then return end
if ctx and ctx.after and not y.tryTick then
y.pending=true
local Z,ci,f=pcall(function()
return ctx:after(y.hush and 1 or 25,function()if a.task==y and y.pending then y.pending=false;y.auto=y.auto+1;a.step()end
end)end)if Z and ci~=false and not f then return end
y.pending=false
end
if ctx and ctx.set_tick then
local Z,ci,f=pcall(ctx.set_tick,ctx,50)y.ticking=Z and ci~=false and not f
end
end
function a.tidy(l)local T=a.mem()if not T or T<(a.gcBase or 0)*(l and 1.04 or 1.15)then return end
if pcall(function()ctx.gc:collect()end)then a.gcBase=a.mem()or T else a.gcBase=1e9 end
end
function a.clean()if e.mods.townart then e.mods.townart.reset()end
if a.House then a.House.forget()end
if a.Plant then a.Plant.forget()end
if a.Pen then a.Pen.forget()end
if a.Scene then a.Scene.shut()end
e.coldShut();e.coldDrop()a.bigNow,a.gcBase=nil,0
a.tidy()end
function a.full(f)return tostring(f):find('memory',1,true)~=nil end
function a.quit()if a.playing()and a.inGame and a.Store then a.Store.saveSlot(0,true)end
a.err=d(false,'All saved. If the game is still open, press the pad under the screen.')a.leaving=true
end
local function cG()if not a.leaving or a.task then return end
a.leaving=nil
local function aw(D)return D and(pcall(function()D:quit()end)or pcall(function()D.quit()end))end
local P=aw(ctx)or aw(ctx and ctx.system)end
function a.step(cW)local y=a.task
if not y then return end
y.started=a.now();y.left=cW and 220 or 110
local Z,c_=coroutine.resume(y.co)local l=a.now()y.slow=v(y.slow,l-y.started)local cX=a.mem()if cX then y.peak=v(cX,y.peak or 0);a.tidy()end
if not Z or coroutine.status(y.co)=='dead'then
a.stop();e.coldShut()
if not Z then
a.failure=tostring(c_);a.resetHits()elseif not y.loading then
a.autosave(y.from~=a.screen)end
a.repaint(y.from~=a.screen)cG()return c_
end
a.schedule(y)if cW and not y.hush or(not y.pending and not y.ticking)or(l-y.paint>=(y.hush and 1500 or 350))then
y.paint=l
a.repaint()end
return true
end
function a.run(aj,cV)if not ctx or(not ctx.set_tick and not ctx.after and not ctx.clock)then
local cN=a.screen
local i=aj()if not cV then a.autosave(cN~=a.screen)end
a.repaint(cN~=a.screen)cG()return i
end
a.quiet=nil
a.task={from=a.screen,paint=a.now(),co=coroutine.create(aj),phase=1,loading=cV,auto=0,taps=0,slow=0}return a.step()end
function a.busy(a7)a.g=a7;a7:clear(0)a.oy,a.frameOn,a.err=0,nil,nil
local y=a.task
if a.failure then
a.header(d(false,'Runtime error'))
a.wrap(tostring(a.failure),110)a.text(16,620,d(false,'Tap screen to return to start'),448,20,true)return
end
local du={'Подготовка','Ландшафт','Границы','Поселения','Дороги','Производство','Бюджеты','Население','Маршруты','Карта'}
local dt={'Preparing','Terrain','Borders','Settlements','Roads','Industry','Budgets','Population','Routes','Map'}if not y.building and not y.hush and a.person then
local g=a.person
a.bold(16,150,a.cancel and d(false,'Stopping…')or d(false,'Time passes'),448,30,true)
a.text(16,205,a.stamp(0)..(a.busySub and('  ·  '..a.busySub)or''),448,21,true)a.line(40,246,440,246)a.text(40,262,d(false,'Money'),150,21);a.bold(198,262,a.dollars(g.cash or 0),240,22)a.bar(304,d(false,'Health'),g.health or 0,100)a.bar(346,d(false,'Energy'),g.energy or 0,100)
a.bar(388,d(false,'Food'),g.satiety or 0,100)a.bar(430,d(false,'Peace'),100-(g.stress or 0),100)a.btn(40,560,400,76,d(false,'Stop'))a.text(16,650,d(false,'or any side button'),448,17,true)return
end
a.header('Life17  '..e.ver)
if y.hush then a.text(10,340,d(false,'Drawing…'),460,30,true);return end
a.text(10,200,y.building and d(false,'Building world')or d(false,'Calculating'),460,30,true)a.text(12,285,(a.ru and du or dt)[y.phase]or'...',456,23,true)
for j=1,10 do
local t=35+41*(j-1)if j<=(y.phase or 1)then a.ink(t,350,36,18)else a.box(t,350,36,18)end
end
a.box(8,706,464,75)a.text(12,729,d(false,'Cancel'),456,23,true)end
function a.home()a.stop();a.failure=nil;a.layerKey=nil;a.resetHits();e.coldHold(0)
a.inGame,a.cancel,a.dlg,a.nav,a.err=false,nil,nil,{},nil
if a.Store then a.Store.index=nil;a.Store.loadIndex()end
a.screen='start'if ctx and ctx.invalidate then ctx:invalidate()end
end
local dq={start=1,import11=1,new=1,code=1,creator=1,pick=1,letter=1,origin=1,bio_end=1,obit=1,heir=1,
map=1,world=1,place=1,hero=1,deals=1,journal=1}local bs={shift_event=1,week_report=1,friend_req=1,job_leave=1,biz_event=1,confirm=1,bio_end=1,obit=1,prison=1,escape=1,mug=1,burgle=1,way=1,front=1,story=1,world_event=1,scene=1,heir=1}local bh={map=1,world=1,place=1,hero=1,deals=1,journal=1,start=1}
local dw={press=1,jobs=1,transit=1,care=1,business=1,underworld=1,roster=1,spots=1,town_sum=1,wards=1,housing=1,life=1,mayor_office=1}function a.playing()if a.inGame==nil then return a.person~=nil and a.World~=nil and#(a.World.Cities()or{})>0 end
return a.inGame and a.person~=nil
end
e.screens.confirm=function()local B=a.dlg
if not B then a.screen=a.playing()and'place'or'start';return end
a.header(B.title)local u=a.wrap(B.text,120,444,28)u=v(u+30,320)a.btn(8,u,464,76,B.yes or d(false,'Yes'),function()a.dialogAnswer(true)end)a.btn(8,u+92,464,76,d(false,'Cancel'),function()a.dialogAnswer(false)end)
a.text(16,u+186,d(false,'Side buttons: ▼ yes, ▲ cancel'),448,17,true)end
local dg={obit=1,prison=1,plea=1,escape=1,bio_end=1,menu=1,slots=1,roster=1,bio=1,start=1,new=1,code=1,creator=1,pick=1,face=1,keys=1,letter=1,origin=1,import11=1,
diagnostics=1,confirm=1,week_report=1,friend_req=1,biz_event=1,story=1,world_event=1,scene=1,heir=1,help=1}local function cM(b)if a.inGame and a.person and a.person.alive and a.Way and a.Way.film then local k=a.Way.force(b);if k then return k end end
if dg[b]or not a.inGame or not a.person then return nil end
if not a.person.alive then return e.screens.bio_end and'bio_end'end
if a.EduLaw and(a.EduLaw.prisonDays or 0)>0 then return'prison'end
if a.Army and a.Army.locked()then return b~='hands'and'front'or nil end
if a.Runs and a.Runs.locked()then return not(b=='hands'and a.Runs.cur.broken)and'run'or nil end
if a.Way then return a.Way.force(b)end
end
local function eb()a.resetHits()a.g:clear(0)a.oy,a.toastShown,a.backFn=0,false,nil
a.pageMax,a.tabCount,a.tabActions=1,0,nil
a.screen=cM(a.screen)or a.screen
local b=a.screen
a.frameOn=(not dq[b]and a.playing())or nil
a.frameModal=bs[b]~=nil or b=='run'and a.Runs.locked()a.frameTabs=dw[b]~=nil
local aj=e.screens[b]if aj then
aj()elseif e.mods.ui_shell and e.mods.ui_shell.drawFallback then
e.mods.ui_shell.drawFallback()else
a.header('Life17  '..e.ver)a.info(2,d(false,'Screen not loaded: ')..tostring(b))
a.bottom(a.go('start'))end
if a.screen~=b then return false end
a.oy=0
if a.frameOn and not a.frameModal and e.mods.ui_shell then e.mods.ui_shell.dock()end
if a.err and not a.toastShown then
local u=bh[b]and b~='start'and 79 or 4
a.cut(6,u,468,46);a.toast(u,46)end
a.frameOn=nil
return true
end
local function bj()for P=1,4 do if eb()then return end end
end
a.redraw=bj
function a.back()local f=a.nav[#a.nav]if f then a.screen=f[1]elseif a.playing()then a.screen=a.World and a.World.S(a.hero)and'place'or'map'
else a.screen='start'end
end
local function e0(aT,a5,bi)local b=a.screen
local c6=a.navFilter
a.navFilter=nil
if b==aT or b=='confirm'then return end
for j=#a.nav,1,-1 do
local f=a.nav[j]if f[1]==b then
for y=#a.nav,j,-1 do a.nav[y]=nil end
if not c6 and a.filter==a5 then a.filter,a.page=f[2],f[3]end
if bh[b]then a.nav={}end
return
end
end
if bh[b]then a.nav={}elseif not bs[aT]then a.nav[#a.nav+1]={aT,a5,bi}end
if not c6 and a.filter==a5 then a.filter=1 end
if a.page==bi then a.page=1 end
end
local function aS(aj)local aT,a5,bi=a.screen,a.filter,a.page
if aT=='confirm'and a.dlg then aT,a5,bi=a.dlg.from,a.dlg.filter,a.dlg.page end
a.navFilter=nil
local i=aj()e0(aT,a5,bi)return i
end
a.act=aS
local function cO(j)local aU=(j=='up'or j=='left')and-1 or(j=='down'or j=='right')and 1 or 0
a.err=nil
if j=='back'then
if a.screen=='confirm'then a.dialogAnswer(false);return true end
if bs[a.screen]then return true end
if a.screen=='world'then a.screen='map';a.layerKey=nil;return true end
if bh[a.screen]then return false end
a.back()return true
end
if aU==0 then
if j=='ok'and a.screen=='confirm'then a.dialogAnswer(true);return true end
return false
end
if a.sideOff then return false end
if a.screen=='confirm'then a.dialogAnswer(aU==1);return true end
if not bs[a.screen]and not(a.Runs and a.Runs.locked())and a.Guide and a.Guide.press(aU==1 and'down'or'up')then return true end
if(a.pageMax or 1)>1 then
a.page=x((a.page or 1)+aU,1,a.pageMax)return true
end
if(a.tabCount or 0)>1 then
local h=(a.filter-1+aU)%a.tabCount+1
if a.tabActions and a.tabActions[h]then a.tabActions[h]()else a.filter=h;a.page=1 end
return true
end
if(a.screen=='map'or a.screen=='world')and a.World then
local by=a.World.Cities()local bz=a.World.S(a.sel)or(aU==1 and 0 or#by+1)for P=1,#by do
bz=(bz-1+aU)%#by+1
local q=by[bz]and a.World.cityHex and a.World.cityHex(bz)if q then a.sel,a.center,a.layerKey=q,q,nil;return true end
end
return true
end
return false
end
local b4,b5
local function b8(f)local t,u=f.x or 0,f.y or 0
if f.phase=='down'then b4,b5=t,u;return true end
if f.phase~='up'then return true end
a.err=nil
local aJ,w=t-(b4 or f.down_x or t),u-(b5 or f.down_y or u)b4,b5=nil,nil
if ao(aJ)+ao(w)>30 and a.screen=='map'and a.World then
local p,E=a.World.xy(a.center)if ao(aJ)>=ao(w)and ao(aJ)<40 then aJ=aJ<0 and-80 or 80 end
a.center=1+x(x(p,2,a.cols-3)-H(aJ/80),2,a.cols-3)+a.cols*x(x(E,3,a.rows-4)-H(w/69),3,a.rows-4)a.layerKey=nil
return true
end
if ao(aJ)+ao(w)>90 and(a.pageMax or 1)>1 then
local B=(ao(aJ)>ao(w)and aJ or w)<0 and 1 or-1
a.page=x((a.page or 1)+B,1,a.pageMax)return true
end
for q=1,a.hitCount do
local Y=a.hits[q]if t>=Y[1]and u>=Y[2]and t<Y[1]+Y[3]and u<Y[2]+Y[4]then
Y[5](t,u)return true
end
end
if(a.screen=='map'or a.screen=='world')and a.tileCount>0 then
for j=1,a.tileCount do
local cg=a.tiles[j]local co,e5,e1=cg&0x1FF,(cg>>9)&0x3FF,(cg>>19)&0xFFF
local bZ,cB=ao(t-co),ao(u-e5)if(a.screen=='world'and bZ<=230/a.cols and cB<=226/a.rows)or(a.screen=='map'and bZ<=40 and cB<=46-bZ*23/40)then
a.sel=e1
if a.screen=='world'or co<36 or co>444 then a.center=a.sel;a.screen='map'end
a.layerKey=nil
break
end
end
end
return true
end
local c0,cU,b9={},nil,-1000
local function ez(f)local bK=f.phase or f.state
if bK==nil or bK=='down'or bK=='press'then c0[f.key or'']=true
elseif bK~='up'or c0[f.key or'']then return false end
local l=a.now()if l>0 and f.key==cU and l-b9<250 and l>=b9 then return false end
cU,b9=f.key,l
return true
end
function on_load(F)ctx=F or ctx;a.canFilm=ctx and ctx.after~=nil;a.home()end
function on_tick(F)ctx=F or ctx;local y=a.task;if y and y.ticking then y.auto=y.auto+1;a.step()end end
function on_resume(F)ctx=F or ctx;if a.task then a.step()end end
function on_draw(F,a7)ctx=F or ctx
if a.task or a.failure then a.busy(a7);return end
a.g=a7
local Z,f=pcall(bj)if not Z and a.full(f)then a.clean();Z,f=pcall(bj)end
a.oy,a.frameOn=0,nil
e.coldShut()a.mem()if not Z then
a.resetHits();a7:clear(0)a.text(14,12,d(false,'Screen error: ')..tostring(a.screen),450,22)a.wrap(tostring(f),80,440,24)a.btn(8,500,464,70,d(false,'To the map'),function()a.nav={};a.screen=a.playing()and'map'or'start'end)
end
end
local dn=setmetatable({},{__index=function()return function()end end})local dk={houses=1,front=1,town=1,home_up=1,plant=1,run=1,fight=1,hands=1,burgle=1,mug=1,gig=1,escape=1,way=1}local function e7()local y=a.task
if not y then return end
local k=cM(a.screen);if k then a.screen=k end
local a8=e.seenScreens or{};e.seenScreens=a8
if not dk[a.screen]and(not e.shelf or a8[a.screen])then return end
a8[a.screen]=true
local b,ak=a.screen,a.g
y.hush,a.dry,a.g=true,true,dn
local Z,f=pcall(bj)if not Z and a.full(f)then a.clean();a.screen=b;pcall(bj)end
a.g,a.dry,y.hush=ak,nil,nil
a.oy,a.frameOn=0,nil
a.screen=b
end
local dc={map=1,world=1,town=1,home_up=1,plant=1,burgle=1,hands=1,fight=1,front=1,run=1,way=1,escape=1}
local function eV()local b=a.screen
if not dc[b]or a.bigNow==b then return end
a.bigNow=b
if b~='town'and e.mods.townart then e.mods.townart.reset()end
if b~='home_up'and a.House then a.House.forget()end
if b~='plant'and a.Plant then a.Plant.forget()end
if a.Pen then a.Pen.forget()end
e.coldDrop(40)a.gcBase=0
end
local function bl(i)if a.swapTo then local cn=a.swapTo;a.swapTo=nil;a.task=nil;_G.L17swap(cn);return i end
if i and a.World and a.playing()then
eV()local y=a.task;if y then y.hush=true end
a.rest()a.World.prepare()if y then y.hush=nil end
if a.inGame then e7()end
end
return i
end
a.ready=bl
function on_input(F,f)ctx=F or ctx
local an=f.type=='key'if an and not ez(f)then return true end
if a.failure then
if an or f.phase=='up'then a.home()end
return true
end
if a.task then
if an or(f.type=='pointer'and f.phase=='up')then
local y=a.task
local u=f.y or 0
if y.hush then a.step(true);return true end
if an or(y.building and u>=706)or(not y.building and u>=545 and u<700)then
if y.building then a.home()else a.cancel=true;a.step(true)end
else
y.taps=y.taps+1;a.step(true)end
end
return true
end
if an then
local eU=bh[a.screen]and a.screen~='world'if f.key=='back'and eU then a.err=nil;return false end
return a.run(function()return bl(aS(function()return cO(f.key)end))end,false)end
if f.type~='pointer'then return false end
if f.phase~='up'then return b8(f)end
return a.run(function()return bl(aS(function()return b8(f)end))end,false)end
function on_leave()if not a.task and not a.failure and a.Store and a.playing()and a.inGame and a.dirty then
a.Store.saveSlot(0,true)end
end
if _G.__TEST then _G.App=e;e.handlePointer=b8;e.handleKey=cO end

end