local t=L17
do
local a=t.V
local T,H,D,z,S=t.math.fl,t.math.min,t.math.max,t.math.round,t.math.clamp
local c,U=a.L,a.roll
local p,Z,a6,V,an=a.World,a.Civic,a.Hero,a.Scene,a.Week
local F=V.dice
local function G(K)return c(K[1],K[2])end
local function A()return a.elapsed or 0 end
local h
local function aw()return{own={},ipo={}}end
h=aw()local f={}a.Stock=f
function f.get()return h end
local cd={{'Ğ—'},{'À'},{'Ğ¢'},{'Ğ‘ Ğ›'},{'÷'},{'Ğ¤'},{'ú'},{'ù'},{'Ğ“'},{'Ğœ'},{'Ğ'},{'Ğ '}}
local bM={{''},{''},{''},{'Ñ„'},{''},{''},{''},{''}}local function bR(l)return'$'..T(l/100)..'.'..string.format('%02d',l%100)end
function f.name(g)
if g.k=='co'then return'Â«'..G(cd[g.b])..'Â»'end
if g.k=='fx'then return G(bM[(g.c-1)%#bM+1])..' Â· '..p.title(p.Countries()[g.c])end
return g.k=='bond'and c('Ğ“ÙÎDeÄ~oÁ')or g.k=='fund'and c('Ğ¤RàEÜT')or c('Ğ¦Ñ„Fh^V')
end
local function bO(g)if g.k=='co'then return p.product(p.Cities()[g.c],g.u)..', '..p.title(p.Cities()[g.c])end
return g.k=='fx'and c('õ')or g.k=='bond'and c('4%éYGø[MAfYS')or g.k=='fund'and c('M=UqKTEoY')or c('NSï[zUãZ')
end
local function bi()if not h.a then
h.a={{k='bond',p=2500,v=2500,h={2500}}}local b9,l={},#p.Cities()for b=1,l do local I=(U(b,901,l)+b*7)%l+1;local r=p.Cities()[I]if#h.a<11 and not b9[I]and not r.ghost and r.items and r.items[1]then
b9[I]=true;local K=800+U(I,902,40)*100
h.a[#h.a+1]={k='co',c=I,u=1,b=#h.a,p=z(K*(70+U(I,903,70))/100),v=K,h={}}end end
if#h.a>4 then h.a[4].x=A()+250+F(300)end
end
local function bm(o)for N,g in ipairs(h.a)do if g.k==o then return true end end end
local function ac(o,I,K)h.a[#h.a+1]={k=o,c=I,p=K,v=K,h={}}end
if a.year>=1971 and not bm('fx')then for I=1,H(6,#p.Countries())do ac('fx',I,40+U(I,905,30)*12)end end
if a.year>=1976 and not bm('fund')then ac('fund',nil,5000)end
if a.year>=2010 and not bm('coin')then ac('coin',nil,900)end
end
function f.fee()local r=p.city(a.hero)
if a.year>=1998 then return 3 elseif r and not r.ghost and r.class>=3 then return 10 elseif a.year>=1905 and r and not r.ghost then return 25 end end
local ci={{'M* oT KÑ„@'},{'X UÕõãe'},{'ÖD* UçGÁ Jç*AEus'},{'JP*ïrWÓ'}}
local cc={{'M [Ì'},{'æp L Afİ* Ê'},{'õRNÕôøQ+'},{'JCİU*ADä'}}
local function cV(k)bi()local bT=F(420)==1
local J,aD=0,0
for N,g in ipairs(h.a)do
local au=g.p
if g.k=='co'then
local r=p.Cities()[g.c];local aN=Z.econState(r).id
g.v=D(60,z(g.v*(10000+({boom=g.v<20000 and 14 or 4,stable=6,stagnant=-3,decline=-25})[aN]+F(131)-66)/10000))
if a.Doom and a.Doom.hits()[g.c]and A()-a.Doom.hits()[g.c].d<7 then g.v=z(g.v*0.5);g.p=z(g.p*0.6)end
if F(60)==1 then local bD=F(2)==1;g.v=z(g.v*(bD and 1.2 or 0.8));g.p=z(g.p*(bD and 1.1 or 0.88));h.news={d=A(),s=f.name(g)..': '..G((bD and ci or cc)[F(4)])}end
if g.x then g.p=z(g.p*1.008)+1
if A()>g.x then g.p,g.v,g.x,g.dead=4,60,nil,true;h.news={d=A(),s=f.name(g)..c('&oYBfÿzZLHĞ‘ô]BAÖÊT.')}end
else g.p=g.p+z((g.v-g.p)*0.05)end
g.p=D(4,z(g.p*(970+F(59))/1000));J=J+g.p;aD=aD+1
elseif g.k=='fx'then g.v=S(z(g.v*(995+F(9))/1000),10,4000);if F(220)==1 then g.v=z(g.v*0.6);h.news={d=A(),s=f.name(g)..c('&çruÉ*AT+GÃÚOøRF.')}end;g.p=D(5,g.p+z((g.v-g.p)*0.3)+F(5)-3)
elseif g.k=='coin'then g.p=S(z(g.p*(860+F(287))/1000),20,900000)end
if bT and g.k~='bond'and g.k~='fx'then g.p=D(4,z(g.p*0.62))end
g.h[#g.h+1]=au;if#g.h>24 then table.remove(g.h,1)end
end
for N,g in ipairs(h.a)do if g.k=='fund'and aD>0 then local B=J/aD;if h.mean then g.p=D(50,z(g.p*S(B/h.mean,0.5,1.5)))end end end
h.mean=aD>0 and z(J/aD)or nil
if bT then h.news={d=A(),s=c('úL [HĞœNdSõGÛEDKTJÎ.')}end
if h.news and h.news.d==A()and next(h.own)then a.log(c('Ğ‘'),h.news.s)end
h.q=(h.q or 0)+1
if h.q>=13 then h.q=0;local Q=0
for i,e in pairs(h.own)do local g=h.a[i];if g and e.n>0 then if g.k=='bond'then Q=Q+e.n*25 elseif g.k=='co'and not g.dead and not g.x then Q=Q+e.n*g.v*0.009 elseif g.k=='fund'then Q=Q+e.n*g.p*0.007 end end end
Q=z(Q/100);if Q>0 then k.cash=k.cash+Q;a.log(c('Ğ‘'),c('şedAËøe&')..a.dollars(Q)..'.')end
end
end
function f.buy(i,cL)local g,k,aq=h.a[i],a.person,f.fee()if not aq then a.err=c('úõBENBfİPá.');return false end
local b6=g.p*(1+aq/1000)local e=h.own[i]or{n=0,b=0}local l=H(T(H(cL,k.cash)*100/b6),T(800000/g.p)-e.n)
if l<1 then a.err=c('ùCPÍÎC[YÕG*ADÛEh fËÎ.');return false end
return t.tx(function()local I=H(k.cash,math.ceil(l*b6/100));k.cash=k.cash-I;e.n=e.n+l;e.b=e.b+I;h.own[i]=e
a.err=c('ı: ')..l..c(' .  ')..a.dollars(I)..'.';a6.gainCraft(k,11,F(4)==1 and 1 or 0);return true
end)end
function f.sell(i,b5)local g,k,e,aq=h.a[i],a.person,h.own[i],f.fee()if not aq or not e or e.n<1 then a.err=c('ÀFÇèrQ.');return false end
return t.tx(function()local l=b5 and D(1,T(e.n*b5))or e.n;local Q=T(l*g.p*(1-aq/1000)/100);local bd=z(e.b*l/e.n)k.cash=k.cash+Q;e.n=e.n-l;e.b=e.b-bd;if e.n<1 then h.own[i]=nil end
a.err=c('ÀFÎÒB')..a.dollars(Q)..(Q>=bd and c('GìI')or c(',  '))..a.dollars(math.abs(Q-bd))..'.';return true
end)end
function f.look(i)local g,k=h.a[i],a.person
if p.S(a.hero)~=g.c then a.err=c('ØYéêC')..p.title(p.Cities()[g.c])..'.';return false end
if not an.spend(120)then return false end
return t.tx(function()g.s=A();g.r=g.x and 0 or z(g.v*100/g.p);k.energy=D(0,k.energy-8);return true end)
end
function f.seen(g)if not g.s or A()-g.s>120 then return c('ĞøAÃVCYUGBoY ÉH÷ÑŠ×SCAM@SCÓ.')end
if g.r==0 then return c('öRÅ&C]ëGÖÊTGBOADIAD]H÷ëAXiZd[op.')end
return g.r>=115 and c('öRÅ&AeGNsIÉZZGÃDWZ~õáHĞøADKCoY.')or g.r<=87 and c('öRÅ&MZ[øZ M o+Gæp rUÖ +u*wHĞøAòø=Ä.')
or c('öRÅ&uÄ~oYGuÄ~HĞ¦[zX.')end
function f.expose(i)local g,k=h.a[i],a.person
if not(g.x and g.s and A()-g.s<=120)then return false end
return t.tx(function()g.p,g.v,g.x,g.dead=4,60,nil,true;k.cash=k.cash+60;a.Politics.addFame(p.S(a.hero)or g.c,10);a.err=c('Ğ“   Ñ„Ñ„ . ö $60   +10.');if a.Past then a.Past.add(c('ödJuÌ*AoYG@]Ef&')..f.name(g)..'.')end;return true end)
end
function f.worth(m)return D(0,a.Biz.liquidationValue(m))+D(0,z((h.avg and h.avg[m.id]or m.lastProfit or 0)*45))end
function f.issue(m,a5)local P=f.worth(m)if m.illegal then a.err=c('ÀYMÄ~ø [qfN.');return false end
if P<800 then a.err=c('Ğ‘BNÁKÅEK$800HöC=K[')..a.dollars(P)..'.';return false end
local b=h.ipo[m.id]or{s=0,m=60}if b.s+a5>80 then a.err=c('Ğ‘ÛC80% ËÇQ.');return false end
return t.tx(function()local Q=z(P*a5/100*0.92);a.person.cash=a.person.cash+Q;b.s=b.s+a5;h.ipo[m.id]=b
a.err=c('ötJÁáHöÓ ')..a.dollars(Q)..'.'a.log(c('Ğ‘'),m.name..c('&ËÎÒø~')..b.s..'%.');if a.Past and b.s==a5 then a.Past.add(m.name..c('RE[.'),true)end;return true
end)end
function f.buyback(m)local b,k=h.ipo[m.id],a.person;local I=z(f.worth(m)*b.s/100*1.1)if k.cash<I then a.err=c('ù ')..a.dollars(I)..'.';return false end
return t.tx(function()k.cash=k.cash-I;h.ipo[m.id]=nil;return true end)end
local cU=a.Biz.closeAndSellFirm
function a.Biz.closeAndSellFirm(b0)local m=a.Biz.firms[b0];local b=m and h.ipo[m.id];local P=b and a.Biz.liquidationValue(m)local aa,Q=cU(b0)if aa and b then a.person.cash=D(0,a.person.cash-z(P*b.s/100));h.ipo[m.id]=nil end
return aa,Q
end
local function cE(k,_)h.avg=h.avg or{}for o=#a.Biz.firms,1,-1 do local m=a.Biz.firms[o]h.avg[m.id]=z((h.avg[m.id]or m.lastProfit or 0)*0.85+(m.lastProfit or 0)*0.15)local b=h.ipo[m.id]if b then
local bV=z(D(0,m.lastProfit or 0)*b.s/100);local g=H(bV,D(0,m.cash));m.cash=m.cash-g;k.cash=D(0,k.cash-(bV-g))
b.m=S(b.m+((m.lastProfit or 0)>0 and 1 or-3),0,100)if b.s>50 and b.m<15 then
local w=m.name..c('&øNdôhrrMDHöÓRP*AhqWõ.');a.Biz.closeAndSellFirm(o);a.log(c('Ğ‘'),w);if _ then _.stopReason=w end
elseif not a.noEvents and not V.q[1]and F(40)==1 and p.S(a.hero)then V.push('sx_meet',{f=m.id,n=m.name})end
end
end
end
local function bu(g,l)local b=h.ipo[g.f];if b then b.m=S(b.m+l,0,100)end end
V.add({sx_meet={t={'÷uJOCø=F'},x={'{n}H÷]tQZGqTEEÚIø~AEÊÚIÏËZHÀNÖ&Mwq[uJOA=KNFZ.'},o={
{{'ÀYÇNFdj$10'},function(k,g)if k.cash<10 then a.err=c('ù $10.');return false end;k.cash=k.cash-10;bu(g,12);return c('úDLÄCÏËdôsUÌU.')end},
{{'ÀTÇzÄ~@Á'},function(k,g)bu(g,F(2)==1 and 10 or-4);k.stress=H(100,k.stress+4);return c('Ğ¦Ñ„dSLAHú[DÉñXBq[øe.')end},
{{'ÀuÿÇW@Cp'},function(k,g)bu(g,16);k.stress=H(100,k.stress+10);return c('ĞYFLADHĞ¢òIh XE-ÈÚIp.')end}}},
sx_tip={t={'Ğ¨ÁMKqT'},x={'ĞœN XVá&û{n}HùCJhC@çÎHĞ¢ÛEoBCXõğ'},o={{{'ıŞ[$30'},function(k,g)bi();local b=h.a[g.i or 2];if k.cash<30 then a.err=c('ù $30.');return false end;if F(100)<=45 then b.p=z(b.p*1.25)else b.p=z(b.p*0.8)end;k.cash=k.cash-30;local e=h.own[g.i or 2]or{n=0,b=0};local l=D(1,T(3000/b.p));e.n,e.b=e.n+l,e.b+30;h.own[g.i or 2]=e;return c('ödç*HĞœN å&R.')end},
{{'ÀuÌYŞA'},{stress=-2},{'ıRNqíL ÑÈîCwqL.'}}}}})local function bS(g,v,q,P,j)local l=#g.h+1;local ay,aG=g.p,g.p
for N,b in ipairs(g.h)do ay,aG=H(ay,b),D(aG,b)end
if aG-ay<g.p*0.06 then ay,aG=ay-g.p*0.05,aG+g.p*0.05 end
local a1,bx
for o=1,l do local b=g.h[o]or g.p;local a9,ba=v+z((o-1)*P/D(1,l-1)),q+j-z((b-ay)*j/D(1,aG-ay));if a1 then a.line(a1,bx,a9,ba);a.line(a1,bx+1,a9,ba+1)end;a1,bx=a9,ba end
end
local function aH(g)local e=g.h[D(1,#g.h-3)]or g.p;local l=z((g.p-e)*100/D(1,e));return(l>0 and'+'or'')..l..'%'end
local function cx(i)local g,k,aq,e=h.a[i],a.person,f.fee(),h.own[i]a.header(f.name(g),bO(g))a.bold(16,82,bR(g.p),200,28);a.text(230,90,c(' ø ')..aH(g),230,18)a.box(14,124,452,130);bS(g,20,132,440,114)a.text(16,264,e and(c('Ğ£  ')..e.n..c(' .  ')..a.dollars(T(e.n*g.p/100))..c('GoÌeE')..a.dollars(e.b))or c('Ğ£Rrëä V'),448,18)
a.text(16,290,aq and c('ı+Æ^NB')..aq/10 ..'%'or c('Ğ‘BÃÛ ]ÎHúõBfpZP.'),448,17)local q=318
if g.k=='co'then q=a.wrap(f.seen(g),q,444,24,3)+6
a.btn(8,406,228,50,c('ÀÙ@VIoY j2 '),function()f.look(i)end)if g.x and g.r==0 and g.s and A()-g.s<=120 then a.btn(244,406,228,50,c('ßTÇV'),function()f.expose(i)end)else a.btn(244,406,228,50,c('Ğ“CÑÈ[T'),function()local I=p.cityHex(g.c);a.center,a.sel,a.layerKey=I,I,nil;a.screen='map'end)end
end
for o,B in ipairs({25,100,500})do a.btn(8+(o-1)*156,470,152,54,c('ù ')..a.dollars(B),function()f.buy(i,B)end)end
a.btn(8,530,464,50,c('ıŞ[Á&')..a.dollars(k.cash),function()a.confirm(c('ö Á?'),c('Ğ•DIAPŞB*Á Í=wGMñfËÎS.'),function()f.buy(i,k.cash)end,c('ı'))end)
if e then a.btn(8,590,228,54,c('ÀFÇMZÕ'),function()f.sell(i,0.5)end);a.btn(244,590,228,54,c('ÀFÇÁ'),function()f.sell(i)end)end
a.bottom(function()h.i=nil end)end
local function ax()bi()if h.i and h.a[h.i]then return cx(h.i)end
a.header(c('Ğ‘'),c('øGoGLõë'))local J=0;for i,e in pairs(h.own)do if h.a[i]then J=J+T(e.n*h.a[i].p/100)end end
a.bold(16,80,c('öAADK')..a.dollars(J),448,20)
a.tabs({c('Ğ¢'),c('Ğœ'),c('÷ ')})if a.filter==3 then
local g,E=a.pager(628,#a.Biz.firms,3);local q=204
if#a.Biz.firms==0 then a.wrap(c('ıBRrÍoY *AGèDIàEÒËÇõHşeAJGPEìõ ìÁïÅSáGBÛCMZd@ÇU&WÚ.'),220,444,26)end
for o=g,E do local m=a.Biz.firms[o];local b=h.ipo[m.id]a.card(8,q,464,130);a.bold(20,q+8,m.name,440,19)a.text(20,q+36,c('şQEDK')..a.dollars(f.worth(m))..(b and c(' Â·  ø ')..b.s..c('% jXDFOC')..b.m or''),440,17)
for s,w in ipairs({10,25,40})do a.btn(16+(s-1)*112,q+70,106,50,w..'%',function()a.confirm(c('ÀFÇø&')..w..'%?',c('ö ')..a.dollars(z(f.worth(m)*w/100*0.92))..c('HĞ­BèDIìôÍYŞõ Tõ =Åõ.'),function()f.issue(m,w)end,c('ö'))end)end
if b then a.btn(352,q+70,112,50,c('ö'),function()a.confirm(c('öçŞø?'),a.dollars(z(f.worth(m)*b.s/100*1.1))..'.',function()f.buyback(m)end,c('ö'))end)end
q=q+138 end
a.bottom(a.back);return
end
local C={}for i,g in ipairs(h.a)do if a.filter==1 or h.own[i]then C[#C+1]=i end end
if#C==0 then a.wrap(c('Ğ‘ MñVH÷ÓCMyÄ&ÙÎDeÄ~oÁ.'),220,444,26)end
local g,E=a.pager(628,#C,6)
for o=g,E do local i=C[o];local b=h.a[i];local q=200+(o-g)*66
a.card(8,q,464,61,function()h.i=i end)a.bold(18,q+7,f.name(b),250,18);a.text(18,q+34,h.own[i]and c('  ')..h.own[i].n..' Â· '..a.dollars(T(h.own[i].n*b.p/100))or bO(b),262,15)
bS(b,286,q+10,76,40);a.bold(374,q+8,bR(b.p),94,17);a.text(374,q+34,aH(b),90,16)end
if h.news and A()-h.news.d<14 then a.text(16,602,h.news.s,448,16)end
a.bottom(a.back)end
t.reg('stock',{reset=function()h=aw()end,week_end=function(k,_)
if not k.alive then return end
cV(k);cE(k,_)if next(h.own)and not a.noEvents and not V.q[1]and F(30)==1 and f.fee()and p.S(a.hero)then local i=1+F(H(9,#h.a-1));if h.a[i].k=='co'and not h.a[i].dead then V.push('sx_tip',{i=i,n=f.name(h.a[i])})end end
end,extra=function()return h end,setExtra=function(v)h=aw();for o,K in pairs(v)do h[o]=K end end,deal_cards=function(ak)ak[#ak+1]={c('Ğ‘&øGoGLõë'),function()h.i=nil;a.open('stock',1)end}end,
screens={stock=ax},})
end
do
local a=t.V
local H,D,S=t.math.min,t.math.max,t.math.clamp
local c,U=a.L,a.roll
local p,Z,u,aC,V=a.World,a.Civic,a.Town,a.Works,a.Scene
local F=V.dice
local function G(K)return c(K[1],K[2])end
local function A()return a.elapsed or 0 end
local al={log={}}local f={}a.Alive=f
local a8={{'ÀÓÚOt@qRL'},{'ÀÓÚOt=zUqpOç'},{'Ğ‘FZROt× y'},{'ÀÓÚOtò+qJhõ'},
{'şñr+'},{'ÀÓÚOtCûĞü'},{'Ğ“JOÄ~'},{'ÀÓÚOtwGÈÁ'}}function f.monument(l)return G(a8[(l-1)%#a8+1])end
local bN={flat={'UhÄ~+'},bc={'-ø'},['13']={'UÖ~oY'},sq={''},['9']={''}}local aU={[13]={''},[19]={''},[20]={''}}
local function aQ(d)local O=u.own[d];if not O then O={};u.own[d]=O end;return O end
local function at(d,aF)local M=u.plan(d);local C={}for i=1,M.n do if aF(M[i],i)then C[#C+1]=i end end
if#C>0 then local i=C[F(#C)];return i,M[i]end
end
local function bB(d,w)table.insert(al.log,1,{c=d,d=A(),s=w});al.log[13]=nil
if d==p.S(a.hero)then a.log(c('Ğ“'),w)end
end
local function be(d,i,R)local bt=R=='9'and F(#a8)or nil
aQ(d)[i]={k='m',s=R,w=({['9']=6,sq=5,flat=14,bc=20})[R]or 16,ci=1,mn=bt}
return bt and f.monument(bt)or G(bN[R])end
local function bX(e)return e.t=='park'or e.t=='own'and e.o.k=='m'and not e.o.w and(e.o.s=='park'or e.o.s=='sq'or e.o.s=='9')or e.t=='obj'and e.k==9 and e.u>1 end
local function bc(e)return e.t=='free'or e.t=='ruin'or e.t=='field'or e.t=='wood'or e.t=='own'and e.o.k=='clear'end
local function cb(d)local I=p.Cities()[d].class
local ad={'flat'}if I>=2 then ad[2]='13'end
if I>=3 and a.year>=1925 then ad[#ad+1]='bc';ad[#ad+1]='bc'end
return ad[F(#ad)]end
function f.replace(d,i,R)local e=u.plan(d)[i]if not e or not bX(e)then return end
local au=a.lower(u.nameOf(d,i))aC.drop(d,e);local w=be(d,i,R)bB(d,c('÷: ')..au..c('HùBÑ+ zCÍ')..w..'.')u.touch();Z.refresh()end
local aj={}function aj.fix(d)
local i,e=at(d,function(e)return e.t=='house'and(e.c or 5)<=6 end);if not i then return end
aQ(d)[i]={k='alt',tt='house',cc=H(10,(e.c or 5)+3)}return c('÷ëÜ~+ @wFLHĞ–*ødÿKÏAX.')
end
function aj.new(d)local i=at(d,bc);if i then return c('ùLADFS&')..be(d,i,cb(d))..'.'end end
function aj.mon(d)local i=at(d,bc);if i then return c('Ğ‘Í@Ü&')..be(d,i,F(2)==1 and'9'or'sq')..'.'end end
function aj.open(d)for o,n in pairs(aC.gone[d]or{})do local l=tonumber(o:match('^(%d+):'))if n~='x'and aU[l]then aC.gone[d][o]=nil;return c('÷UB@Ü&')..G(aU[l])..'.'end end
end
function aj.green(d)local i,e=at(d,bX);if not i then return end
local R=cb(d)if d==p.S(a.hero)and not a.noEvents and not V.q[1]and not(a.jailed and a.jailed())then V.push('al_green',{c=d,i=i,k=R,m=G(bN[R]),n=u.nameOf(d,i)});return end
f.replace(d,i,R)end
function aj.void(d)local i=at(d,function(e)return e.t=='house'and(e.c or 5)<=7 end);if not i then return end
aQ(d)[i]={k='alt',tt='ruin'}return c('Ğ•ÿÁ Yí+ DQHö X ÙäG[ÜøCyT.')end
function aj.worn(d)local i,e=at(d,function(e)return e.t=='house'and(e.c or 5)>=4 end);if not i then return end
aQ(d)[i]={k='alt',tt='house',cc=D(1,(e.c or 5)-2)}end
function aj.shut(d)local i,e=at(d,function(e)return e.t=='obj'and e.open and aU[e.k]and e.u>1 end);if not i then return end
aC.gone[d]=aC.gone[d]or{};aC.gone[d][e.k..':'..e.u]=A()
return c('ØFe&')..G(aU[e.k])..c('H÷] İLáGEìÖ.')end
function aj.lose(d)local i,e=at(d,function(e)return e.t=='own'and e.o.k=='m'and e.o.ci and not e.o.w and(e.o.s=='9'or e.o.s=='sq')end);if not i then return end
local w=a.lower(u.nameOf(d,i));aQ(d)[i]={k='clear'}return c('ßuJô[Te&')..w..'.'end
local bH,bG={'fix','fix','new','new','mon','open','green'},{'void','shut','worn','worn','lose'}function f.change(d,Y)
local r=p.Cities()[d]if not r or r.ghost then return end
local aN=Z.econState(r).id
local l=0;for N,e in pairs(u.own[d]or{})do if e.k=='alt'or e.ci then l=l+1 end end
local ar=aN=='boom'or aN=='stable'and F(3)>1 or aN=='stagnant'and F(4)==1
Y=Y or ar and bH[F(#bH)]or not ar and bG[F(#bG)]
if l>=16 and Y~='green'and Y~='lose'and Y~='open'then return end
if Y=='new'or Y=='mon'then
local bl,M=0,u.plan(d);for i=1,M.n do if bc(M[i])then bl=bl+1 end end
if bl<5 then return end
end
local w=aj[Y](d)if w then bB(d,w)end
u.touch();if Y=='shut'or Y=='open'then Z.refresh()end
return w
end
function f.news()local X=al.log[1];if X and A()-X.d<7 then return p.title(p.Cities()[X.c])..': '..X.s end end
function f.last(d)for N,X in ipairs(al.log)do if X.c==d then return X.s end end end
local function bz(g)f.replace(g.c,g.i,g.k)end
V.add({al_green={t={'ıWA[J'},x={'{n}HÀEJCYKõArÉVyHözEÑåEÊID=K{m}H÷ëÉñ[TCJhVGÎKô~ÙV.'},o={
{{'÷uJIMÆ'},function(k,g)k.energy=D(0,k.energy-16)if F(100)<=35+k.stats[5]*4+H(25,a.Politics.getFame(g.c)/3)then a.Politics.addFame(g.c,5);k.mood=H(100,(k.mood or 60)+10);bB(g.c,c('÷Fq@OÔ&SQA@DôQe.'));return c('ÀYÆLïÎC@GrÉVyHıWAÖNÕÔGTqMJ*.')end
bz(g);return c('ÀYÆAìÔGM*AAMDF*.')end},{{'ùÚï[DFç'},function(k,g)bz(g);k.cash=k.cash+14;k.energy=D(0,k.energy-20);return c('şB^J@G$14H÷ëÉCMD*AD qoJ.')end},
{{'À '},function(N,g)bz(g);return c('Ğ§N× =ÅõRdfôMOGÈKF.')end}}}})t.reg('alive',{reset=function()al={log={}}end,week_end=function(k)
if not k.alive then return end
local d,l=p.S(a.hero),#p.Cities()if d and F(3)==1 then f.change(d)end
for N=1,2 do local I=F(l);if I~=d then f.change(I)end end
end,extra=function()return al end,setExtra=function(v)al=v or{};al.log=al.log or{}end,})
end
do
local a=t.V
local T,H,D,z=t.math.fl,t.math.min,t.math.max,t.math.round
local c=a.L
local p,Z,u,aK=a.World,a.Civic,a.Town,a.Items
local function G(K)return c(K[1],K[2])end
local f={}a.Block=f
local aB={{{'Ğ–Á'},1,0.9,1,0,1},{{'Ğœ'},1.9,1.2,0.6,0.06,1},{{'Ğ '},1.6,1.1,0.85,0.12,2},{{'ıÑ„, '},1.7,1.2,0.6,0.03,1},
{{'úÑ„'},1.5,0.9,1.1,0.07,2},{{'Ğœ'},1.6,1.1,0.4,0.08,1},{{'Ğ“ø'},1.2,0.8,1.1,0.1,2},{{'À'},0,1,1,0,1},}f.USE=aB
local aT=9
local function bE(x)return x==aT and c('ö ')or G(aB[x][1])end
local a7={shop=2,rest=3,cafe=4,office=5,work=6,hotel=7}local function az(x)return{x,x,x}end
local function b7(d)return(aK.weeklyRoomRent(p.Cities()[d])or 6)/5 end
function f.fit(d,x)return(p.Cities()[d].class or 1)>=aB[x][6]end
function f.grid(d,i)
local e=u.own[d]and u.own[d][i]if not e or e.w then return nil end
if not e.g then
if e.k=='rent'then e.g={az(1),az(1),az(1)}elseif e.k=='home'then local j=a.Works.homeAt(d,i);local l=j and a.Home.shape and#a.Home.shape(j)or 1;e.g={};for m=1,D(1,H(5,l))do e.g[m]=az(aT)end
else return nil end
end
return e.g,e
end
function f.made(e)local x=a7[e.k:sub(3)]or 1
e.k='block';e.g={az(x)}e.g[2]=az(x==2 and 1 or x==4 and 1 or x==6 and 5 or x)if x==5 or x==7 then e.g[3]=az(x)end
end
function f.name(e)if e.k~='block'then return c('Ğ—: ')..a.lower(bE(a7[e.k:sub(3)]or 1))end
local l,av={},8
for N,O in ipairs(e.g)do for N,x in ipairs(O)do x=math.abs(x);l[x]=(l[x]or 0)+1;if x~=8 and l[x]>(l[av]or 0)then av=x end end end
return c('öCÎO&')..a.lower(bE(av))end
function f.income(d,e)local l,J,b2,r={},0,false,p.Cities()[d]
for N,O in ipairs(e.g)do for N,x in ipairs(O)do if x>0 then l[x]=(l[x]or 0)+1;if x==6 then b2=true end end end end
for m,O in ipairs(e.g)do for N,x in ipairs(O)do
local n=aB[x]if n and f.fit(d,x)then J=J+n[2]*(m==1 and n[3]or n[4])*(1+H(8,l[x]-1)*n[5])*((b2 and(x==1 or x==7))and 0.75 or 1)end
end end
local bq=0;for N,b in pairs(u.own[d]or{})do if b.g and not b.w then bq=bq+1 end end
return z(J*b7(d)*(Z.econState(r).mult or 1)/(1+D(0,bq-1)*0.12))end
function f.week(k,_)local ag=0
for d,cO in pairs(u.own)do for N,e in pairs(cO)do if e.g and not e.w then
ag=ag+f.income(d,e)for N,O in ipairs(e.g)do for o,x in ipairs(O)do if x<0 then O[o]=-x end end end
end end end
ag=z(ag-D(0,ag-250)*0.4);k.cash=k.cash+ag
if _ and ag>0 then _.earned=(_.earned or 0)+ag end
end
function f.fitCost(d,x)return D(4,z(b7(d)*(x==8 and 3 or 15)*D(1,aB[x][2])))end
function f.set(d,i,m,o,x,ag)local L,e=f.grid(d,i)if not L or not L[m]then return false end
if not f.fit(d,x)then a.err=c('ş^ÑåEêãÔ+ L.');return false end
if x==6 and m>1 then a.err=c('÷ëADKÛE[ò+ Ñë.');return false end
local l,bs=0,0
for b,O in ipairs(L)do for s,v in ipairs(O)do local b_=b==m and(ag or s==o);if b_ and math.abs(v)~=x then l=l+1 end;if v==aT and not b_ then bs=bs+1 end end end
if l==0 then return false end
if e.k=='home'and bs==0 then a.err=c('úq+PqİC:RdKÁ.');return false end
local ab=l*f.fitCost(d,x)if a.person.cash<ab then a.err=c('ù ')..a.dollars(ab)..'.';return false end
return t.tx(function()a.person.cash=a.person.cash-ab
for s=1,3 do if ag or s==o then if math.abs(L[m][s])~=x then L[m][s]=-x end end end
e.c=(e.c or 0)+z(ab/2);u.touch();return true
end)end
function f.floorCost(d,L)return z((aK.homePrice(p.Cities()[d])or 400)*(0.2+#L*0.03))end
function f.maxFloors(d)return H(5,2+(p.Cities()[d].class or 1))end
function f.addFloor(d,i)
local L,e=f.grid(d,i);local k=a.person
if#L>=f.maxFloors(d)then a.err=c('öCÊIDFŞfJæõ.');return false end
local ab=f.floorCost(d,L)if k.cash<ab then a.err=c('ù ')..a.dollars(ab)..'.';return false end
return t.tx(function()k.cash=k.cash-ab;L[#L+1]={-8,-8,-8};e.c=(e.c or 0)+z(ab*0.6);u.touch();return true end)end
function f.takeCost(d)return z((aK.homePrice(p.Cities()[d])or 400)*0.3)end
function f.take(d,i)local e,k=u.own[d][i],a.person
if e.k~='lot'or e.b~='house'and e.b~='bld'then return false end
local ab=f.takeCost(d)if k.cash<ab then a.err=c('ù ')..a.dollars(ab)..'.';return false end
return t.tx(function()k.cash=k.cash-ab
local L={};for m=1,H(f.maxFloors(d),e.b=='bld'and 3 or 2)do L[m]={-8,-8,-8}end
u.own[d][i]={k='block',g=L,c=(e.c or 0)+ab};u.touch();f.open(d,i);return true
end)end
function f.has(d)for N,e in pairs(u.own[d]or{})do if e.g and e.k~='home'and not e.w then return true end end return false end
function f.open(d,i)f.at={d,i};f.f,f.k,f.all=1,1,true;a.screen='block'end
local function cs(v,q,P,j,x,c1)a.box(v,q,P,j)local g=math.abs(x)if x<0 then for b=1,5 do a.line(v+b*22,q+j,v+b*22+18,q)end;a.cut(v+6,q+j/2-13,P-12,26)elseif g==1 or g==7 or g==aT then for b=0,2 do a.box(v+16+b*42,q+6,22,15);a.line(v+27+b*42,q+6,v+27+b*42,q+21)end
elseif g==5 then a.box(v+8,q+5,P-16,16);for b=1,7 do a.line(v+8+b*16,q+5,v+8+b*16,q+21)end
elseif g==6 then for b=0,3 do a.line(v+10+b*32,q+21,v+10+b*32,q+6);a.line(v+10+b*32,q+6,v+42+b*32,q+21)end
elseif g<8 then for b=0,7 do if b%2==0 then a.ink(v+8+b*16,q+5,16,8)else a.box(v+8+b*16,q+5,17,8)end end;a.line(v+8,q+21,v+P-8,q+21)end
a.text(v+3,q+j-25,bE(g),P-6,16,true)end
local function ax()local d,i=f.at and f.at[1],f.at and f.at[2]local L,e=nil,nil
if d then L,e=f.grid(d,i)end
if not L then a.screen='town';return end
f.f=H(f.f or 1,#L)a.header(e.k=='home'and c('÷Ï~+ EÑëÓ')or e.k=='rent'and c('şYÄ~+')or f.name(e),p.title(p.Cities()[d])..c(' jB=Åõ ')..a.dollars(f.income(d,e)))
local j=58;local bC=96+(5-#L)*j/2
a.ink(16,bC-8,448,5)for m=#L,1,-1 do local q=bC+(#L-m)*j
for o=1,3 do local v=20+(o-1)*147
cs(v,q,146,j,L[m][o],m==1)if f.f==m and(f.all or f.k==o)then a.box(v+2,q+2,142,j-4);a.box(v+3,q+3,140,j-6)end
a.hit(v,q,146,j,function()if f.f==m and f.k==o then f.all=not f.all end;f.f,f.k=m,o end,c('Ğ­ ')..m)
end
end
a.ink(6,bC+#L*j,468,4)a.text(16,398,(f.all and c('Ğ­ ')..f.f or c('Ğ­ ')..f.f..c('G+PB')..f.k)..c('HÀZpUCXP:RÊIÑë *A+P.'),448,16)for x=1,8 do local v,q=8+(x-1)%2*236,424+T((x-1)/2)*50
a.btn(v,q,228,45,G(aB[x][1])..' Â· '..a.dollars(f.fitCost(d,x)*(f.all and 3 or 1)),function()f.set(d,i,f.f,f.k,x,f.all)end)end
a.btn(8,628,464,50,#L>=f.maxFloors(d)and c('öCfJæõ')or c('ùDFŞÑë j')..a.dollars(f.floorCost(d,L)),function()f.addFloor(d,i)end)
a.bottom(function()a.screen='town'end)end
local bL={{'home',{'ş  '}},{'rent',{'şYÄ~+'}},{'g:shop',{'ĞœGóq*Á'}},{'g:rest',{'Ğ zJéBÑë'}},{'g:cafe',{'ıÑ„C*AT'}},
{'g:office',{'úÑ„ÆUCÎO'}},{'g:work',{'ĞœDNT^ry]'}},{'g:hotel',{'Ğ“ø'}}}function f.label(R)for N,n in ipairs(bL)do if n[1]==R then return a.lower(G(n[2]))end end return R end
function f.price(d,R)local P=aK.homePrice(p.Cities()[d])or 400;return z(P*(({['g:shop']=0.9,['g:cafe']=0.85,['g:rest']=1,['g:work']=0.8})[R]or 1.35))end
function f.raise(d,i)f.at={d,i};a.screen='raise'end
local function cz()local d,i=f.at and f.at[1],f.at and f.at[2]
local e=d and u.own[d]and u.own[d][i]if not e or e.k~='lot'then a.screen='town';return end
a.header(c('Ğ§ÈMDFS'),c('M+RÁ ÒòzFŞEÑëÓ'))for b,n in ipairs(bL)do local aF=n[1]:sub(1,2)~='g:'or f.fit(d,a7[n[1]:sub(3)])
a.btn(8,76+(b-1)*60,464,54,G(n[2])..(aF and c(' Â·  ')..a.dollars(a.Works.usual(d,a.Works.plan(d,i,'build',n[1],'me')))or c(' jê L')),function()if not aF then a.err=c('ş^ÑåEêãÔ+ L.');return end
local aa,B=u.canBuild(d,i,n[1]);if aa then a.Works.tender(a.Works.plan(d,i,'build',n[1],'me'))else a.err=B end end)end
a.btn(8,562,464,54,c('ØY *AÌT&ÏÁ ÅEÊ'),function()f.want={d,i};a.open('business',2)end)
a.wrap(c('ØY JDÁKøÓA[ÙsO èDT.'),626,444,22,2)a.bottom(function()a.screen='town'end)end
t.reg('block',{reset=function()f.at,f.want=nil,nil end,week_end=function(k,_)if k.alive then f.week(k,_)end end,screens={block=ax,raise=cz}})
end
do
local a=t.V
local T,H,D,z,S=t.math.fl,t.math.min,t.math.max,t.math.round,t.math.clamp
local c,U=a.L,a.roll
local p,Z,u,V,an,am,cf,aS=a.World,a.Civic,a.Town,a.Scene,a.Week,a.Social,a.EduLaw,a.Know
local F=V.dice
local function G(K)return c(K[1],K[2])end
local function A()return a.elapsed or 0 end
local f={}a.Owner=f
local function aw()return{o={},j={},v={},gone={}}end
local h=aw()function f.get()return h end
local co={{'Ä&õKøÑ„Ü'},{'&ÑÈ+ àEs'},{'uÜ&Íõ'},{'Fä&SïwU'}}
local ck={{'Ğ—'},{'÷Á'},{'Ğ˜'},{'Ğœ'},{'Ğ“'},{'Ğ¢'},{'÷'},{'Ğœ'}}local ch={{'ö'},{'Ğ›'},{'Ğ¢'},{'Ğ'},{'À'},{'Ğ '},{'Ğ—'},{'Ğ“Ñ„'}}
local function bw(d,b8,L)local j=U(d*97+b8,951+L,960)local bh=j%5<2
local cX=Z.mayor({originId=j}):match('%S+$')or''local ah=G((bh and ch or ck)[j%8+1])..' '..a.Family.surname(cX,bh)return{cid=d,name=ah,trust=am.findTrust(d,ah),role='',fem=bh,age=30+j%41,slot=6+b8%50,tr=j%6+1,tm=T(j/8)%4+1,craftId=9}
end
local function cF(e,i)return e.t=='obj'and e.k..':'..e.u or'h'..i end
local function cM(e)return e.t=='hall'or e.t=='obj'and(e.k>=5 and e.k<=8 or e.k==14)end
local function c0(d,i,e)if e.t=='own'then return(e.o.k=='m'or e.o.k=='clear')and not e.o.w and'm'or nil end
if e.t=='obj'then return Z.private(e.k)and'p'or'm'end
if e.t=='hall'or e.t=='park'then return'm'end
if e.t=='house'or e.t=='bank'or e.t=='club'or e.t=='church'then return'p'end
if e.t=='free'then return U(d*31+i,955,2)==1 and'm'or'p'end
if u.LAND[e.t]then return U(d*31+i,955,3)==1 and'm'or'p'end
end
function f.vacant(d)return D(0,(h.v[d]or 0)-A())end
function f.gone(ah)return D(0,(h.gone[ah]or 0)-A())end
function f.bury(ah)h.gone[ah]=A()+7 end
local bI={bank={' '},club={' '},church={'XDÚQ'},field={'íêZ'},wood={' ÿ'},ruin={'XsOtJL'},free={'íèDT'},house={' '}}
function f.mayor(d)local r=p.Cities()[d]if not r or r.ghost or a.Politics.mayorCid==d then return nil end
local X=a.Power.epoch(d);local R=d..':mayor';local w=h.o[R]or{}local b=bw(d,4000,X)local ah=Z.mayor(r,true)b.name,b.fem,b.trust,b.craftId,b.slot=ah,false,am.findTrust(d,ah),16,61
b.key,b.s,b.town,b.gone=R,w,true,f.vacant(d)b.role,b.place,b.trait=c('Ñ '),c('Ğ '),a.Power.known(d)==nil and c('NÁKÔG=zU')or a.Power.known(d)and c('Á')or c(' Á')
return b
end
function f.of(d,i)local e=u.plan(d)[i];local P=e and c0(d,i,e)if not P or p.Cities()[d].ghost then return nil end
local b
if P=='m'then
b=f.mayor(d);if not b then return nil end
local R=d..':t'..i;b.deal=h.o[R]or{};b.dealKey=R
else
local R=d..':'..cF(e,i);local w=h.o[R]or{}
b=bw(d,e.t=='obj'and e.k*40+e.u or 2000+i,w.g or 0)b.key,b.s,b.deal,b.dealKey,b.gone=R,w,w,R,D(0,(w.v or 0)-A())b.role=bI[e.t]and G(bI[e.t])or c('ÌÅø&')..a.lower(Z.placeName(e.k))b.place,b.trait=c('Ğ£ '),G(co[b.tm]);if e.t~='obj'then b.craftId=U(d+i,952,8)end
end
b.i,b.o,b.never=i,e,cM(e)return b
end
local function aO(b)h.o[b.key]=b.s;if b.dealKey then h.o[b.dealKey]=b.deal end;return b.s end
local cq=a.Market.homes
function f.notice(d)local af,aJ,M={},{},u.plan(d)for o,j in ipairs(cq(d))do
local w=U(d*7+j.tp,953+T(A()/28),M.n)for s=0,M.n-1 do local i=(w+s*5-1)%M.n+1;if not aJ[i]and M[i].t=='house'and not(u.own[d]or{})[i]then aJ[i]=j;j.at=i;break end end
end
for i=1,M.n do local e=M[i];if e.t=='obj'and Z.private(e.k)and U(d*19+i,954+T(A()/56),5)==1 then aJ[i]=true;af[#af+1]=i end end
return aJ,af
end
function a.Market.homes(d)local af={}for N,j in pairs(f.notice(d))do if j~=true then af[#af+1]=j end end
table.sort(af,function(g,E)return g.price<E.price or g.price==E.price and g.tp<E.tp end)return af
end
function f.ad(b)return b.o and not b.never and(b.o.t=='free'or b.o.t=='own'and b.o.o.k=='clear'or f.notice(b.cid)[b.i]~=nil)or false end
function f.sells(b)return b.o~=nil and b.gone==0 and(b.deal.a~=nil or f.ad(b))end
function f.worth(b)local e,d,i=b.o,b.cid,b.i
local j=f.notice(d)[i]if type(j)=='table'then return j.price end
if e.t=='obj'then return a.Power.buyPrice(d,i)end
local l=u.landPrice(d,i)
if l then return D(10,z(l*(e.t=='house'and 1.6 or 1)))end
local bp=(a.Items.homePrice(p.Cities()[d])or 400)*(i<=36 and 1.25 or 1)return D(10,z(bp*(e.t=='bank'and 3 or e.t=='club'and 1.6 or e.t=='church'and 1.4 or e.t=='own'and(e.o.k=='clear'and 0.045 or 0.7)or 0.3)))
end
function f.price(b)return b.deal.a or f.worth(b)end
function f.least(b)local o=f.ad(b)and 1 or b.town and 1.5 or({1.35,1.8,1.1,1.15})[b.tm]o=o*(1-(a.Odds.s(5)-5)*0.03)*(1-S(a.Odds.fame(b.cid),-60,60)/600)*(1-am.findTrust(b.cid,b.name)/450)*(1-(b.deal.m or 0)/100)*(a.Odds.has('trade')and 0.9 or 1)
return D(3,z(f.worth(b)*o*(({0.55,0.3})[b.deal.f or 0]or 1)))end
local function cp(b,l)aO(b);b.deal.a=l;b.s.no=nil end
local function a2(b,bg)if b.key then aO(b).no=A()+bg end end
local function aR(b)if(b.gone or 0)>0 then a.err=c('Ğ—ÊIMñOyHùZ~QZtìsÍN× =&')..b.gone..'.';return true end
if(b.s.no or 0)>A()then a.err=c('şóIoÜëHÀËCN× =&')..b.s.no-A()..'.';return true end
if b.never then f.line=b.o.t=='hall'and c('ûĞ P? Ğ ^CVI? ùBÏL? öL åCfËÎÁáğ')or c('ûĞ­Èfê AfHĞ­ÈÙÎDÏGBÒOàEfËÎÁGÛENVğ');return true end
end
function f.bid(b,l)if aR(b)then return false end
if a.person.cash<l then a.err=c('Ğ£Rr=Këä =.');return false end
if not an.spend(20)then return false end
return t.tx(function()local a0=f.least(b);local O=l/a0
if O>=1 then
cp(b,l);a.Odds.xp(8);f.line=O>=1.6 and c('Ğ ñËÕÌIJGwRdZp*Hû÷ÌeH÷àYH÷èüHıVáGÒE.')
or b.town and c('û÷ZÍfÍËHĞ¯ AzIZVüHÀFÎÁKB')..a.dollars(l)..'.'or c('şWCWèOGHûĞ›UHÀFÎ B')..a.dollars(l)..c('Â».')
return true
end
b.deal.t=(b.deal.t or 0)+1;aO(b)local a_=(a.Odds.s(5)>=7 and 4 or 3)-b.deal.t
if O<0.4 then a_=a_-1;b.deal.t=b.deal.t+1 end
f.line=O<0.4 and c('Ğ“Fä~HûĞ—BÑÈ^ËÎRÓ ÉqKóHúÕğ')or O<0.75 and c('ûĞœLHödpVÊI*A]hVÊ?ü')or c('Ğ ñMÕÌItòqAİU*HûÀHĞ•ÿÁ =Uğ')
if a_<=0 then b.deal.t=0;a2(b,10);f.line=f.line..c(' ßZp ye [ÊÚI=.')else f.line=f.line..c(' ĞœÒXÇÿÁ J&')..a_..'.'end
return true
end)end
function f.coaxOdds(b)return a.Odds.talk(b.cid,({35,18,55,45})[b.tm]-(b.town and 5 or 0),am.findTrust(b.cid,b.name))end
function f.coax(b)if aR(b)then return false end
if b.deal.day==A()then a.err=c('÷àY^îCZiLHØJ.');return false end
if(b.deal.m or 0)>=45 then a.err=c('Ğ£DÇÛC=çÎHùZSC.');return false end
if not an.spend(60)then return false end
return t.tx(function()b.deal.day=A();aO(b)if a.Odds.hit(f.coaxOdds(b))then b.deal.m=H(45,(b.deal.m or 0)+15);a.Odds.grow(5,2);a.Odds.xp(4);f.line=b.town and c('ûĞ“êqAJBÕe G@p~VÁKpüHĞ¢òI[øeqM@K.')or c('ûĞ—XVGBfYUqKAJBQüHĞ¢òIÌSïA[eCe.')
else f.line=({c('ûıJEZpSHĞ¯ EGTt]Vğ'),c('ûĞ—ÊIs NG@ø F*áGB^usõHùVğ'),c('ûÀFDSHĞ¯ tÑ DX ìÖtÛGw tõğ'),c('ûĞœfXEMZVZPïrÓüHĞœÓBTLBV.')})[b.tm];if F(4)==1 then a2(b,5)end end
return true
end)end
local function bf(b,ah,cC,bg,I)a.Politics.addFame(b.cid,-3)if a.Odds.hit((a.Odds.caught(b.cid,I)))then cf.openCase(b.cid,ah,cC,bg,4);return true end
end
local function bZ(b,l)local w=a.Street.get();local ad=p.Cities()[b.cid].country;w.heat[ad]=S((w.heat[ad]or 0)+l,0,100)end
function f.pressOdds(b,ao)return a.Odds.scare(b.cid,22+(ao==2 and 25 or 0)+({0,-18,5,30})[b.tm]-(b.town and 12 or 0))end
function f.press(b,ao)local ai=a.Street.get()if aR(b)then return false end
if ao==2 and#ai.gang==0 then a.err=c('ÀÙÇ=y&dRrV.');return false end
if(b.deal.f or 0)>=ao then a.err=c('Ğ—ÊIhrîCÚáHùZSC.');return false end
if not an.spend(60)then return false end
return t.tx(function()bZ(b,ao*6+(b.town and 10 or 0));am.bond(b,-40)
if a.Odds.hit((f.pressOdds(b,ao)))then b.deal.a=nil;b.deal.f=ao;aO(b);a.Odds.xp(5);ai.rep=H(100,ai.rep+1);a.Politics.addFame(b.cid,-2)f.line=ao==2 and c('Ğ£F [ÜøCLAøVdAäHûĞ¯RÁ MOõHùZSChqøeğ')or c('Ğ“VqÌLAWGÉAFLHûĞ¥]HùZSChqøeğ')
else a2(b,30);local aX=bf(b,c('Ğ£FdAÖPQDÏ'),60,12+ao*6,26+(b.town and 15 or 0))f.line=a.Odds.fame(b.cid)>=25 and c('ûö? şBhRïÔøBXVGdytOVCrÜHĞ˜SC+ğ')or b.tm==2 and c('÷EDedôÉÁ AMË*AMpŞF.')or c('ûöüHşóIoÜÌGB=~ÿÁÕ QÑ„.')
if aX then f.line=f.line..c(' Ğ‘ .')end end
return true
end)end
function f.kill(b,Y)local ai,k=a.Street.get(),a.person
if(b.gone or 0)>0 then return aR(b)and false end
if k.energy<30 then a.err=c('ùÍ* [ëyCÅ.');return false end
if not an.spend(180)then return false end
return t.tx(function()k.energy=k.energy-26;bZ(b,b.town and 50 or 35)if not a.Odds.hit((a.Odds.sneak(b.town and 68 or 80)))then k.health=D(4,k.health-30);f.line=c('ö +CfLHödôN× UGAfN× @Üå.');a2(b,60);bf(b,c('À'),120,50,45);return true end
ai.kills=ai.kills+1;ai.rep=H(100,ai.rep+8);ai.ghost=A()+8+F(20)k.stress=S(k.stress+35,0,100);k.mood=S((k.mood or 60)-30,0,100)if a.Under then a.Under.deadNpcs[b.name]=true end;f.bury(b.name)for o=#aS.contacts,1,-1 do if aS.contacts[o].name==b.name and aS.contacts[o].cid==b.cid then table.remove(aS.contacts,o)end end
local aX=bf(b,c('Ğ£'),200,100,b.town and 42 or 30)a.Politics.addFame(b.cid,aX and-35 or-8)if Y=='j'then local s=h.j[b.cid]or{};h.j[b.cid]={g=(s.g or 0)+1,r=-30,v=A()+7}elseif b.town then a.Power.unseat(b.cid);h.v[b.cid]=A()+7;for o in pairs(h.o)do if o:find('^'..b.cid..':t')or o==b.key then h.o[o]=nil end end
else h.o[b.key]={g=(b.s.g or 0)+1,v=A()+7}end
if a.Past then a.Past.add(b.name..c('&NGE@]RdXVCÛC.'),true)end
a.log(c('Ğ“'),c('÷NIÃê&')..b.name..'.')
f.line=(Y=='j'and c('Ğ“VBÖBrD~WyHĞ§N× =Åõ ìsÍÉ~LDGAíSL.')or b.town and c('Ğ¤Ì ìD*Gpz J HĞ§N× =ÅõéJCÍUÖ~Ñ.')or c('ùBM]X RÊIhLHĞ§N× =Åõ ìsÍXsOGRrfXVHÀT.'))..(aX and c(' öRÅHĞ‘Í.')or'')
return true
end)end
function f.buy(b,a4)local k,l,d=a.person,f.price(b),b.cid
if k.cash<l then a.err=c('ùCPÍ')..a.dollars(l-k.cash)..'.';return false end
return t.tx(function()local aa
if a4 then aa=a.Biz.acquireExisting(d,b.o.k,b.o.u,l)else k.cash=k.cash-l;aa=a.Power.take(d,b.i,l)end
if not aa then return false end
if b.town then local N,c_=a.Politics.ensureCityGov(d);a.Politics.treasury[d]=(c_ or 0)+l;if b.o.t~='free'and b.o.t~='own'and not u.LAND[b.o.t]then a.Politics.addFame(d,-6)end end
h.o[b.dealKey]=nil;a.Town.touch();u.settle(d)
a.log(c('À'),b.name..c('&ËÎÒh B')..a.dollars(l)..'.');a.screen='town';return true
end)end
function f.go(d,i)f.at,f.line,f.sum={d,i},nil,nil;a.screen='owner'end
local cj={{'ûúÚIMçPQ? ÷SÊH÷SÇwRğ'},{'ûĞ•ôdXÁKËÎGÈEÎOHĞ•ôXÁKèGÈJDğ'},{'ûØYSHúD]UGyTğ'},{'ûödKy? ùAKy? Ğ­ÈÿÁ DJ=ğ'}}
local function bQ(C)for o,E in ipairs(C)do if E then a.btn(8+(o-1)%2*236,420+T((o-1)/2)*62,228,56,E[1],E[2])end end end
local function bn(b,cW,cZ)a.header(b.name,cW)a.card(8,72,116,132);a.Face.who(11,79,1.1,b,b.s and b.s.f and 2 or nil)a.bold(136,80,b.age..c(' '),330,19);a.text(136,108,b.trait,330,17)
a.text(136,134,c('ş ')..(b.r or am.findTrust(b.cid,b.name))..c('  100'),330,17)a.wrap(f.line or cZ,220,444,26,5)end
local function b1(b,Y)return function()a.confirm(c('ÀA[DÏ?'),b.name..c('HÀWø^ÍÆPGBUõ ìKÄ.'),function()f.kill(b,Y)end,c('Ğ˜'))end end
local function aZ(b)local g,E=a.Odds.guess(f.worth(b),b.cid*41+b.i)return g and c('À-hwGzEDK')..a.dollars(g)..c('â€“')..a.dollars(E)..'.'or c('ùDÿ~øeRdfXV&LESL.')
end
local function bU()local b=f.at and f.of(f.at[1],f.at[2])if not b or p.S(a.hero)~=b.cid then a.screen=p.S(a.hero)and'town'or'map';return end
return b
end
local function ax()local b=bU();if not b then return end
local Y=u.nameOf(b.cid,b.i)if b.gone>0 then
a.header(Y,b.role)a.wrap(f.line or(b.town and c('ı=KÑBDG[DWCè~rÁyHùZ~ÑRDKÃWUDIN× =&')or c('÷ëAoÜG[óAUHùsOtìsÍN× =&'))..b.gone..'.',90,444,28)
a.btn(8,560,464,68,c('öNÕïtÌÕ'),function()a.screen='town'end);a.bottom(function()a.screen='town'end);return
end
bn(b,b.role..' Â· '..Y,b.town and c('ûĞ£èD? Ğ£ êBÁ ÒMËSHöÔÏGÆeÒ*Aryó+ğ')or G(cj[b.tm]))
local bP,ap=f.ad(b),b.deal.a
a.bold(16,340,ap and c('şZp*Æ&ËÎÁKh B')..a.dollars(ap)or bP and c('ÀFÎÁïEuÑŠOõ&')..a.dollars(f.price(b))or b.deal.f and c('ùíAÁKhqøe')or(b.deal.m or 0)>0 and c('Ğ“@ZãÇEøe')or c('úÑŠO^fÎLGÒËŞU'),448,19)
a.text(16,394,a.Odds.fameWord(b.cid)..c('&Zpd')..f.coaxOdds(b)..c('  100,  ')..f.pressOdds(b,1),448,16)local a4=b.o.t=='obj'and(b.o.k==13 or b.o.k==19)and b.o.open
local C={}local function ac(g,E,bk)C[#C+1]={c(g,E),bk}end
if ap or bP then
if a4 then ac('ĞšÑƒĞ¿Ğ¸Ñ‚ÑŒ Ğ¸ Ğ²ĞµÑÑ‚Ğ¸ Ğ´ĞµĞ»Ğ¾','Buy and run it',function()f.buy(b,a4)end);ac('ĞšÑƒĞ¿Ğ¸Ñ‚ÑŒ Ñ‚Ğ¾Ğ»ÑŒĞºĞ¾ ÑÑ‚ĞµĞ½Ñ‹','Buy the walls only',function()f.buy(b)end)else ac('ĞšÑƒĞ¿Ğ¸Ñ‚ÑŒ Ğ·Ğ° ÑÑ‚Ñƒ Ñ†ĞµĞ½Ñƒ','Buy at this price',function()f.buy(b)end)end
end
if not ap then ac('ĞĞ°Ğ·Ğ²Ğ°Ñ‚ÑŒ ÑĞ²Ğ¾Ñ Ñ†ĞµĞ½Ñƒ','Name your price',function()f.sum,f.line=f.sum or D(5,T(H(a.person.cash,(a.Odds.guess(f.worth(b),b.cid*41+b.i))or 50)/5)*5),nil;a.screen='bid'end)end
if not ap then ac('Ğ£Ğ³Ğ¾Ğ²Ğ¾Ñ€Ğ¸Ñ‚ÑŒ ÑƒÑÑ‚ÑƒĞ¿Ğ¸Ñ‚ÑŒ Â· 1 Ñ‡','Talk the price down Â· 1 h',function()f.coax(b)end)end
ac('ĞŸÑ€Ğ¾ÑÑ‚Ğ¾ Ğ¿Ğ¾Ğ³Ğ¾Ğ²Ğ¾Ñ€Ğ¸Ñ‚ÑŒ','Just talk',function()am.openTalk(b)end)if b.town and not ap then ac('Ğ”Ğ°Ñ‚ÑŒ Ğ²Ğ·ÑÑ‚ĞºÑƒ Ğ¼ÑÑ€Ñƒ','Bribe the mayor',function()if not aR(b)then a.Power.go({k='plot',i=b.i})end end)end
if not ap and#C<7 then ac('Ğ£Ğ³Ñ€Ğ¾Ğ¶Ğ°Ñ‚ÑŒ, Ñ‡Ñ‚Ğ¾Ğ±Ñ‹ Ğ¿Ñ€Ğ¾Ğ´Ğ°Ğ»','Threaten: sell it to me',function()f.press(b,1)end)end
if not ap and#C<7 then ac('ĞŸÑ€Ğ¸ÑĞ»Ğ°Ñ‚ÑŒ Ğ±Ğ°Ğ½Ğ´Ñƒ','Send the gang',function()f.press(b,2)end)end
a.wrap(aZ(b),362,444,17,1)C[#C+1]={c('Ğ£...'),b1(b)}
bQ(C)a.bottom(function()a.screen='town'end)end
local function cv()local b=bU();if not b then return end
if b.gone>0 or b.deal.a then a.screen='owner';return end
local k=a.person
bn(b,c('À: ')..u.nameOf(b.cid,b.i),c('÷ÛEd@ZdoPŞBÑÈz? ÷Ô+ LeT^BuSGMCÁ @TZ JZp oySá.'))
a.wrap(aZ(b),332,444,22,2)f.sum=S(f.sum or 50,1,D(1,k.cash))a.box(8,384,464,60);a.bold(16,398,a.dollars(f.sum),448,30,true)local o=k.cash>=15000 and 100 or k.cash>=1500 and 10 or 1
for s=0,2 do local l=o*10^s//1
l=T(l)a.btn(8+s*156,452,152,56,'+'..l,function()f.sum=f.sum+l end)
a.btn(8+s*156,512,152,56,'-'..l,function()f.sum=D(1,f.sum-l)end)end
a.text(16,574,c('Ğ£  ')..a.dollars(k.cash),448,17,true)a.btn(8,600,464,68,c('ÀsŞ')..a.dollars(f.sum)..c(' BÑÈz'),function()if f.bid(b,f.sum)~=nil then a.screen='owner'end end)
a.bottom(function()a.screen='owner'end)end
local function cu()local d=p.S(a.hero);local r=d and p.Cities()[d]if not r or r.ghost then a.screen='map';return end
a.header(c('úÑŠ'),p.title(r)..c(' j[ÌfÈCÓ'))
local C,M={},u.plan(d)local aJ,cr=f.notice(d)for i,j in pairs(aJ)do if j~=true then C[#C+1]={i,G(j.h[1]),a.dollars(j.price)}end end
for N,i in ipairs(cr)do local b=f.of(d,i);C[#C+1]={i,u.nameOf(d,i),b and a.dollars(f.price(b))or''}end
for i=1,M.n do if M[i].t=='free'then local b=f.of(d,i);C[#C+1]={i,c('Ğ£èDtM DFç'),a.dollars(b and f.price(b)or u.landPrice(d,i)or 0)}end end
table.sort(C,function(g,E)return g[1]<E[1]end)if#C==0 then a.wrap(c('÷àY^OÈOàEfËÎÁHÀZpSCrhA[Ìf]Î.'),90,444,26)end
local g,E=a.pager(628,#C,9)for o=g,E do local X=C[o];local q=76+(o-g)*60
a.card(8,q,464,55,function()u.show(d,X[1])end);a.bold(20,q+7,X[2],330,18);a.text(20,q+31,c(' ')..a.Ward.name(d,a.Ward.of(X[1])),300,15);a.bold(356,q+16,X[3],106,19)end
a.bottom(a.back)end
function f.reporter(d)local r=p.Cities()[d]if not r or r.ghost or r.class<2 then return nil end
local s=h.j[d]or{g=0,r=0}if(s.v or 0)>A()then return nil end
local b=bw(d,3000,s.g or 0);b.s,b.j,b.craftId,b.slot={},s,15,60
b.r=S(50+T(s.r/2),0,100);b.honest=b.tm==2 or b.tm==3
b.role,b.place,b.trait=c(''),c('Ğ ø'),b.honest and c('VGÈS')or c('VGÈoT')return b
end
local cm={{'û{n}&QZG@pRNÕ ü'},{'ûĞ“ê NSï[ëäGTt{n}ü'},{'û{n} pKW~GTVáGXRü'},{'ûĞ˜Nõ r{n}&EGZzAAMYü'}}
local ce={{'ûúçBeG{n}?ü'},{'û{n} AeI[opü'},{'û÷wIÏËZG[@pC{n} f@VSü'},{'ûöNB{n} fM]LïrÓÚO+ü'}}
local function aM(d,s,ar)local k=a.person
local w=G((ar and cm or ce)[F(4)]):gsub('{n}',k.name)a.Politics.addFame(d,ar and 4 or-4)if not ar then
if a.Politics.mayorCid==d then a.Politics.changeApproval(d,-3)end
if a.Street.get().rep>=20 then local j=a.Street.get().heat;local ad=p.Cities()[d].country;j[ad]=H(100,(j[ad]or 0)+8)end
end
for N,j in ipairs(a.Serv.list())do if j.c==d then j.r=S(j.r+(ar and 4 or-4),5,100)end end
a.log(c('Ğ“'),w..(ar and c('. Ğ˜ +4.')or c('HĞ˜zUDI-4.')))h.last={d=A(),s=w}return w
end
local function cy()
local d,k=p.S(a.hero),a.person;local b=d and f.reporter(d)if not b then a.screen=d and'place'or'map';return end
local s=b.j
local function cS()h.j[d]=s end
bn(b,c('LD êy~V'),s.r>=25 and c('ûĞGF~~Éiä! Ğ§~pGUÏDAåğ')or s.r<=-25 and c('ûö? ÷ÓAìÔ? ÀYSGRqUğ')or c('û÷SÊI[DqVHùVG[Jõõğ'))
a.text(16,364,(s.hush or 0)>A()and c('ĞœWKAEhrfV.')or(s.paid or 0)>A()and c('ıe&Í].')or s.r>=25 and c('ÀÍEhrr+.')or s.r<=-25 and c('ıÍMR.')or c('ÀiPihVá.'),448,18)
a.text(16,390,c('÷P^eÍzUDGY ANrMÔø.'),448,15)local function aV(cJ,bk)return function()if s.day==A()then a.err=c('ùBàY^JZ]ÃPS.');return end;if an.spend(cJ)then t.tx(function()s.day=A();bk();cS();return true end)end end end
local bv=25+p.Cities()[d].class*20
bQ({{c('öŞèõ j1 '),aV(60,function()local l=5+F(5);s.r=H(100,s.r+l);f.line=c('Ğ“Zp*AEoÚHßDLÆIMAÉ.')end)},
{c('À'),function()am.openTalk(b)end},{c('şÇNõ'),function()if A()-(s.int or-99)<30 then a.err=c('Ğ˜Nõ ÎõKJéÊø.');return end;aV(90,function()s.int=A();f.line=c('ØBÖV&')..aM(d,s,s.r>-25)end)()end},
{c('ÀYçŞj')..a.dollars(bv),function()if k.cash<bv then a.err=c('ùCPÍ=.');return end;aV(60,function()if b.honest then s.r=D(-100,s.r-35);f.line=c('ıóKÑ„@JÑ„FLAAóÕÔH')..aM(d,s,false)else k.cash=k.cash-bv;s.paid=A()+120;s.r=D(s.r,20);f.line=c('ıóKÁéÿtrÉyÆHĞ¯ÿtoÜïÓ.')end end)()end},
{c('Ğ—'),aV(60,function()if a.Odds.hit((a.Odds.scare(d,20+(b.tm==4 and 30 or 0))))then s.hush=A()+180;s.r=H(s.r,-20);f.line=c('ıWñMYBÍEMY.')else s.r=D(-100,s.r-40);f.line=c('Ğ£FqXPLH÷ yRR~Ñ„Ó*GXFUH')..aM(d,s,false)end end)},
{c('Ğ£...'),function()h.j[d]=s;b1(b,'j')()end}})a.bottom(a.back)end
local function bF(k)for o,w in pairs(h.o)do if not w.g and not w.a and not w.f and not w.m and(w.no or 0)<A()then h.o[o]=nil end end
for o,n in pairs(h.gone)do if n<A()-1 then h.gone[o]=nil end end
for o,n in pairs(h.v)do if n<=A()then h.v[o]=nil;if o==p.S(a.hero)then a.log(c('ĞœÑ'),c('ö JCUÖ~Ñ&')..Z.mayor(p.Cities()[o])..'.')end end end
local d=p.S(a.hero);local b=d and k.alive and f.reporter(d)
if not b then return end
local s=b.j
if am.findTrust(d,b.name)>=55 and s.r<25 then s.r=25;h.j[d]=s end
if a.Street.get().rep>=25 and F(3)==1 then s.r=D(-100,s.r-3);h.j[d]=s end
if s.r~=0 and(s.hush or 0)<A()and F(6)==1 then
if(s.paid or 0)>A()or s.r>=25 then aM(d,s,true)elseif s.r<=-25 then aM(d,s,false)end end
end
function f.news()if h.last and A()-h.last.d<7 then return c('Ğ“: ')..h.last.s end end
t.reg('owner',{reset=function()h=aw();f.at,f.sum,f.line=nil,nil,nil end,week_end=bF,extra=function()return h end,setExtra=function(v)h=aw();for o,K in pairs(v or{})do h[o]=K end end,
deal_cards=function(ak)local d=p.S(a.hero);local r=d and p.Cities()[d];if not r or r.ghost then return end
ak[#ak+1]={c('úÑŠO&+GÅGw'),a.go('ads')}local b=f.reporter(d);if b then ak[#ak+1]={c('Ğ–: ')..b.name,function()f.line=nil;a.screen='press_man'end}end
end,screens={owner=ax,bid=cv,ads=cu,press_man=cy},})
end
do
local a=t.V
local T,H,D,z,S=t.math.fl,t.math.min,t.math.max,t.math.round,t.math.clamp
local c,U=a.L,a.roll
local p,Z,aK,u,aA=a.World,a.Civic,a.Items,a.Town,a.Biz
local function G(K)return c(K[1],K[2])end
local aL=36
local y={pick=nil}a.Ward=y
local bK={{'ø'},{'ìê'},{' '},{''}}local cn={{'Ğ '},{'Ğ›'},{'Ğ“'},{'÷'},{'Ğ‘õ'},{'ş'}}
local cl={{'÷'},{'Ğ—'},{'ö'},{'ı'},{'À'},{'ú'}}local cg={{'öÁ'},{'À'},{'Ğœø'},{'÷'},{'Ğ®'},{'Ğ¯'}}
function y.count(d)return u.districts(p.Cities()[d])end
local function by(d,n)local l=y.count(d)if l<2 then return 0 end
local O=U(d*37,981,100)<=45 and 1 or 1+U(d*41,982,l-1)local w=U(d*43,983,l-1)local k=(O+w-1)%l+1
return n==O and 1 or n==k and-1 or 0
end
function y.name(d,n)local l=y.count(d)if l<2 then return c('ş')end
if n==1 then return c('Ğ¦')end
local O=by(d,n)local cP=O>0 and cn or O<0 and cl or cg
return G(cP[(U(d*47,984,6)+n)%6+1])end
function y.kind(n)return G(bK[n]or bK[4])end
function y.of(i)return T((i-1)/aL)+1 end
function y.base(d,n)local r=p.Cities()[d]local cQ=r.d and r.d.poor and r.d.poor/D(1,r.d.pop or 1)or 0.3
local K=4.2+(r.class or 1)*0.6-cQ*3+by(d,n)*3+U(d*53+n,985,3)-2
return S(z(K),1,10)end
function y.shift(d,n)return by(d,n)*3 end
local br={}function y.info(d,n)local M=u.plan(d)local B=br[d..':'..n]if B and B.plan==M then return B end
B={plan=M,houses=0,works=0,land=0,police=false,smoke=0,green=0}br[d..':'..n]=B
local J,l,a3=0,0,0
for i=(n-1)*aL+1,H(M.n,n*aL)do
local e=M[i]local b=e.t=='own'and e.o
local o=e.t=='obj'and e.open and e.k or b and b.k=='m'and not b.w and(tonumber(b.s)or b.s)or e.t
if e.t=='house'then B.houses=B.houses+1;J=J+(e.c or 5);l=l+1
elseif e.t=='obj'then B.works=B.works+1;J=J+(e.open and u.grade(d,e.k,e.u)or 2);l=l+1
elseif e.t=='ruin'then a3=a3+1;B.land=B.land+1;J=J+1.5;l=l+0.5
elseif e.t=='free'or e.t=='wood'or e.t=='field'or b and(b.k=='lot'and(not b.b or b.b~='house'and b.b~='bld')or b.k=='clear')then B.land=B.land+1
else B.works=B.works+1 end
if o==4 then B.police=true elseif o==13 or o==15 or o==18 then B.smoke=B.smoke+1 elseif o=='park'or o=='sq'or o==12 or o==9 then B.green=B.green+1 end
if b and b.k=='shop'then B.smoke=B.smoke+1 end
end
B.cond=S(z(J/D(1,l)),1,10)B.wealth=S(y.base(d,n)+H(1,B.green)-(B.smoke>=3 and 1 or 0)-(a3>=12 and 2 or a3>=8 and 1 or 0),1,10)local r=p.Cities()[d]B.safe=S(z((r.d and r.d.safe or 5)+(B.wealth-5)*0.5+(B.police and 1 or 0)),1,10)
return B
end
function y.word(P)return P>=9 and c(' ')or P>=7 and c('')or P>=5 and c('s=EİPT')or P>=3 and c('')or c('ÿ')end
function y.land(d,i)local n=y.of(i);return(0.7+0.06*y.base(d,n))*(n==1 and y.count(d)>1 and 1.1 or 1)end
function y.trade(m)return 0.8+0.04*y.info(m.cid,y.firm(m)).wealth end
local function bj(m)for i,e in pairs(u.own[m.cid]or{})do if e.f==m.id and e.k=='firm'then return i end end
end
function y.firm(m)if not m.id then return m.d or 1 end
local i=bj(m)if not i then u.settle(m.cid);i=bj(m)end
return S(i and y.of(i)or 1,1,y.count(m.cid))end
function y.raid(m,n)local d=m.cid
local r=p.Cities()[d]local B=y.info(d,n or y.firm(m))local ai=a.Street and a.Street.get()or{cop={},turf={}}local ae=a.Power
return a.Odds.calc(8,{{(B.wealth-5)*3,B.wealth>5 and{' '}or{'sÄ~J'}},
{((r.d and r.d.safe or 5)-5)*2,{'Méê'}},{(ae.law(d)-5)*0.8,ae.law(d)>5 and{'DF^DJX'}or{'Ì~oy'}},{B.police and 6 or 0,{'èDt+'}},{a.Street and a.Street.heat(d)/6 or 0,{' ÿ'}},
{ae.paid(d)and-12 or 0,{'XLOtMÔøAçe'}},{ae.roofed(d)and-9 or 0,{'Ñ ìÜhV'}},{-(ai.turf[d]or 0)/12,{'ø '}},{((m.level or 1)-1)*2,{'Û~J'}},
{k=4,w=-0.6},{k=6,w=-0.6},},1,60)end
function y.open(d,aY,n)local aa,m
if aY==6 and a.Under then aa,m=a.Under.openBookie(d,false,60)else aa,m=aA.openNew(d,aY,60)end
if not aa then return false,m end
a.Power.settle(aA.firms[#aA.firms],{d=n})return true
end
function y.moveCost(m)return D(20,z(aA.FORMATS[m.fmt][4]*0.25))end
function y.move(m,n)local k,l=a.person,y.moveCost(m)if k.cash<l then return false,c('ùCPÍ')..a.dollars(l-k.cash)..'.'end
local au=bj(m)return t.tx(function()
if au then u.own[m.cid][au]=nil;u.touch()end
if not a.Power.settle(m,{d=n})then if au then u.own[m.cid][au]={k='firm',f=m.id};u.touch()end;a.err=c('Ğ¢Ó =Kz.');return false end
k.cash=k.cash-l
a.log(c('ş'),m.name..c('&UU~ò×G')..y.name(m.cid,n)..'.')
return true
end)end
local function cD()for l,m in ipairs(aA.firms)do if y.pick and m.id==y.pick.id then return m,l end end end
local function cA()local b=y.pick
local m=b and b.id and cD()local bo=p.S(a.hero)local d=m and m.cid or bo
local r=d and p.Cities()[d]
if not b or b.id and not m or not r or r.ghost then a.screen='business';return end
local aE=aA.FORMATS[m and m.fmt or b.fmt]local bb=m and y.firm(m)a.header(m and c('Ğ ÆtuÌÖ')or c('ö T+ Jf@Ü?'),(m and m.name or c(aE[2],aE[3])..' Â· '..a.dollars(aE[4]+60))..' Â· '..p.title(r))
local l,q=y.count(d),76
for n=1,l do
local B=y.info(d,n)local aH,ca=y.raid(m or{cid=d,level=1},n)a.card(8,q,464,88,function()if not m then
a.confirm(c('úÜI=oyUCÅ?'),c(aE[2],aE[3])..', '..y.name(d,n)..'. '..c('Ğ ÆtuÌÖé=Åõ ')..aH..c('%. Ğ¦ ')..a.dollars(aE[4]+60)..'.',function()
local aa,X=y.open(d,b.fmt,n)if aa then a.open('business',1)else a.err=X end
end,c('ú'))elseif n==bb then a.err=c('şQEîCÊ.')elseif bo~=d then a.err=c('ÀN×ÇXE[zGBÖéÉ+ ê.')
else a.confirm(c('ÀN×AÅ?'),y.name(d,n)..c('GituÌd')..aH..c('%é=ÅõHÀYYGUIAWèO&')..a.dollars(y.moveCost(m))..'.',function()local aa,X=y.move(m,n);if not aa then a.err=a.err or X end end,c('À'))end
end)if n==bb then a.ink(8,q+6,6,76)end
a.bold(22,q+7,y.name(d,n)..(l>1 and n>1 and' Â· '..y.kind(n)or'')..(n==bb and c(' Â· ')or''),330,20)a.bold(360,q+5,aH..'%',102,26,true)a.text(22,q+35,c('şİPt')..B.wealth..c(' Â·  ')..B.cond..c(' Â·  ')..B.safe,440,17)
a.text(22,q+60,#ca>0 and a.Odds.why(ca,3)or'',440,16)q=q+94
end
q=q+6
local ae=a.Power
local cI=a.Politics.mayorCid==d
if bo==d then
a.btn(8,q,464,54,c('ùLOtMÔø&')..(ae.paid(d)and c('[h~D]=')or ae.knownChief(d)==false and c('')or c('MZpS')),function()ae.go({k='chief',back='shady'})end)
if not cI then a.btn(8,q+60,464,54,c('ĞœÑ: ')..(ae.roofed(d)and c('ìÜhÍÿÁ =~')..ae.roofed(d)or ae.known(d)==false and c('')or c('MZpS')),function()ae.go({k='roof',back='shady'})end)end
q=q+124
end
if q<620 then a.wrap(c('ö P+ JfPKÛGÒALõïèÿHö sU OÈOàEfÅ.'),q,444,22,3)end
a.bottom(function()if m then a.open('business',1)else a.open('business',3)end end)
end
function y.choose(aY)y.pick={fmt=aY};a.screen='shady'end
function y.risk(m)y.pick={id=m.id};a.screen='shady'end
local function cN(e)if e.t=='own'then return e.o.k=='m'and 3 or(e.o.k=='lot'or e.o.k=='clear')and 99 or 1 end
if e.t=='obj'then return Z.private(e.k)and 4 or 2 end
if e.t=='house'then return 5 end
if e.t=='free'or e.t=='wood'or e.t=='field'or e.t=='ruin'then return 99 end
return 2
end
function y.list(d,n)local M,C=u.plan(d),{}for i=(n-1)*aL+1,H(M.n,n*aL)do
local w=cN(M[i])if w<99 then C[#C+1]={i=i,s=w,c=M[i].c or 0,k=M[i].k or 0}end
end
table.sort(C,function(g,E)if g.s~=E.s then return g.s<E.s end;if g.k~=E.k then return g.k<E.k end;if g.c~=E.c then return g.c>E.c end;return g.i<E.i end)return C
end
local function cH(d,i,e,aW)local w
if e.t=='obj'then
if not e.open then w=c('')else local L=u.grade(d,e.k,e.u);w=c('İOC')..u.word(L)..', '..L..'/10'end
elseif e.t=='house'then w=c('İOC')..u.word(e.c or 5)..', '..(e.c or 5)..'/10'elseif e.t=='own'then w=e.o.w and c('DFTG=ÅI')..e.o.w or e.o.k=='m'and c('MDF* ê')or c('')
else w=e.t~='hall'and e.t~='park'and e.t~='church'and c('')or c('êy')end
if aW[i]then w=w..c(' jËÎÁá')end
local b=e.t~='own'and a.Owner.of(d,i)if b and not b.town then w=w..' Â· '..b.name end
return w
end
local function cB()local d=u.cid or p.S(a.hero)local r=d and p.Cities()[d]if not r then a.screen='map';return end
u.settle(d)local l=y.count(d)a.header(p.title(r)..c(': '),c('EJXGXSCASC[Ì='))
local b3={}for n=1,l do b3[n]=y.name(d,n)end
a.tabs(b3)local n=a.filter
u.d=n
if r.ghost then a.wrap(c('Ğ—ÊIOÈfÁ.'),212,444,26);a.bottom(a.go('town'));return end
local B=y.info(d,n)a.bold(16,212,c('Ğ  ')..y.word(B.wealth)..(l>1 and', '..y.kind(n)or''),290,19)
a.btn(312,206,160,42,c('÷ â€º'),function()a.open('town_sum',1)end)a.bar(246,c('ş'),B.wealth);a.bar(272,c('ş'),B.cond);a.bar(298,c('À'),B.safe)a.text(16,327,c('Ğ–  ')..B.houses..c(' jÉ ÎO~')..B.works..c(' jD z ')..B.land,448,16)
local C=y.list(d,n)local M,aW=u.plan(d),{}if d==p.S(a.hero)then aW=a.Owner.notice(d)end
local g,E=a.pager(718,#C,6)for o=g,E do
local i=C[o].i
local q=352+(o-g)*60
a.card(8,q,464,55,function()u.show(d,i);u.back=nil end)a.bold(18,q+6,u.nameOf(d,i),420,19)
a.text(18,q+31,cH(d,i,M[i],aW),420,16)a.bold(446,q+12,'â€º',22,26)end
a.bottom(a.go('town'))end
function y.show(d,n)u.cid=d;a.open('wards',n or 1)end
t.reg('ward',{reset=function()y.pick,br=nil,{}end,screens={wards=cB,shady=cA}})
end
do
local a=t.V
local T,H,D,z,S=t.math.fl,t.math.min,t.math.max,t.math.round,t.math.clamp
local c,U=a.L,a.roll
local p,a6,V,an=a.World,a.Hero,a.Scene,a.Week
local F=V.dice
local function G(K)return c(K[1],K[2])end
local function A()return a.elapsed or 0 end
local W={{{'ıÑ„'},160,26,1,0,{{'ÀFAAè'},{'úsd^J'},{'ıÑ„CAFÄ'},{'Ğ  '}},9},{{'À'},90,15,1,0,{{'ı]T^DiT'},{'Ğ—'},{'Ğ‘SÁ AUÏD'},{'ÀETC L'}},2},
{{'Ğ“ø'},700,92,2,0,{{'şÁ  '},{'÷wÄC+P'},{'ù+NBR+'},{'ş^+FÏÄ'}},9},{{'ı'},900,120,2,1908,{{'ı'},{'şJBEo'},{'À '},{'÷Tñ^V'}},23},
{{'÷ '},520,70,2,0,{{'Ğ“êäCUÏD'},{'Ğ +írËWOw'},{'Ğ¦edAuÑŠO'},{'Ğ¤'}},15},{{'À'},600,80,1,0,{{'ĞœQIAò×'},{'ĞœWEEJ'},{'Ğ›  '},{'ÀBAMä'}},19},
{{'Ğ¤'},350,48,1,0,{{'ıåÑ„QIA'},{'Ğœ  '},{'Ğ¯  Á'},{'Ğ¦'}},8},{{'Ğ '},1100,142,3,0,{{'ĞœpyCeõ'},{'÷ëJ^ç'},{'ĞœñAëø'},{'úsd^ÅZ õ'}},20},
{{'À'},140,23,1,0,{{'Ğ§Á '},{'Ğ‘  õ'},{'Ğ¢pd[oT'},{'À  '}},20},{{'ıÑ„'},240,37,2,0,{{'ıæä~ADF'},{'÷ W+ AV'},{'ıÑ„  '},{'Ğ“ '}},20},
{{'Ğœ'},320,45,1,0,{{'Ğ¥GÛGä'},{'ú  '},{'öÁ  '},{'ÀYAAÌİ'}},9},{{'Ğ‘-ø'},1900,225,3,1925,{{'ĞÏPdAUëi'},{'÷JZCuÿzh'},{'Ğ˜eNdANÁOä'},{'ĞœQäCÑ„GE+P'}},11},
}local h={l={}}local f={}a.Serv=f
f.KIND=W
function f.list()return h.l end
local function aI(j,e)return(U(j.c*13+j.k*7,861+a.year*12+a.current(),4)+e*(j.c%2==0 and 1 or 3))%4 end
local function b4(j)local l=0;for N,v in ipairs(h.l)do if v~=j and v.k==j.k and v.c~=j.c then l=l+1 end end;return l end
function f.cost(j)return z(W[j.k][2]*0.6*j.v)end
function f.week(j,cY)local n,r=W[j.k],p.Cities()[j.c]local aP=H(1.5,0.55+r.class*0.17+((r.d and r.d.care or 5)-5)*0.03)local cK=a.Civic.econState(r).id
if cK=='decline'then aP=aP*0.7 end
if a.Past and a.Past.ruinLevel(j.c)>20 then aP=aP*0.45 end
local cG=({0.6,0.9,1.15,1.4})[aI(j,j.o)+1]*(1-H(5,j.same or 0)*0.07)local cT=j.k==7 and({0.5,0.5,0.6,0.8,1,1.1,1.2,1.5,1.6,1.2,0.8,0.5})[a.current()]or 1
local Q=n[3]*0.85*(0.75+j.v*0.25)*aP*cG*cT*(0.4+j.r/100)*(1+H(4,b4(j))*0.12)*(1+a6.craftLevel(a.person,n[7])/400)
if not cY then Q=Q*(80+F(40))/100 end
local af=n[3]*0.7*(0.8+j.v*0.2)+(j.m and 6+n[3]*0.1 or 0)if a.Block.has(j.c)then af=af*0.85 end
return z(Q),z(af)end
function f.open(o,bW)local k,d=a.person,bW or p.S(a.hero);local n=W[o];local r=p.Cities()[d]
if r.class<n[4]then a.err=c('Ğ—ÊIÔ+ LEõHùîe ê MÛ.');return false end
for N,j in ipairs(h.l)do if j.c==d and j.k==o then a.err=c('Ğ¢yCRrÊIîCz.');return false end end
if#h.l>=30 then a.err=c('Ğ¢iøÇosO~îCò.');return false end
if k.cash<n[2]then a.err=c('ùCPÍ')..a.dollars(n[2]-k.cash)..'.';return false end
return t.tx(function()k.cash=k.cash-n[2];h.l[#h.l+1]={k=o,c=d,v=1,r=40,o=1,same=0,y=a.year,m=bW and true or nil}
a.log(c('÷Á '),G(n[1])..', '..p.title(r)..c('&óA@Ü.'));if a.Past then a.Past.add(G(n[1])..c('&ÏÁ ÅEÃêC')..p.title(r)..'.')end
h.i=#h.l;return true
end)end
function f.stand(j)
local k=a.person
if p.S(a.hero)~=j.c then a.err=c('ØsOCÃêC')..p.title(p.Cities()[j.c])..'.';return false end
if j.day==A()then a.err=c('÷àYRdÊIîCÔ.');return false end
if k.energy<20 then a.err=c('ùÍ* Pá.');return false end
if not an.spend(120)then return false end
return t.tx(function()j.day=A();k.energy=k.energy-12;j.r=H(100,j.r+3)local E=1;for e=2,4 do if aI(j,e)>aI(j,E)then E=e end end
j.hint={m=a.year*12+a.current(),o=E}a.err=c('ÀZp*ArõHö Ñ+ ÊøCC@KYU&')..a.lower(G(W[j.k][6][E]))..'.'
return true
end)end
local function ct()return h.l[h.who or 1]end
local function cR(l)local j=ct();if j then j.r=S(j.r+l,5,100)end end
V.ext.hrep=function(N,K)cR(K);return c('şuFC^osO^')..(K>0 and'+'or'')..K..'.'end
V.add({sv_rat={t={'Ğ“İIrÏD+'},x={'ÀÙsALBKIAÍÌHÀÔñÅÍGÈÑÈhB.'},o={
{{'şÇ~^Az'},{hrep=6,mood=8},{'Ğ•Á ZKıÌJHùB=Á ìYK@V.'}},{{'ÀÇ@Bj$3'},{cash=-3,hrep=3},{'ıKQ + rõHĞ¢òI Ï.'}}}},
sv_debt={t={'ö '},x={'÷ëÜ~SQIV~Êø PKûoJüHúíoÆhÍÁéVJIAAJqfá.'},o={{{'ÀpÇÁ'},{hrep=8,cash=-6,honor=1},{'ùEÊIàE~ÌrìÁ RÓHıÌr1890 Y.'}},{{'ÀËŞoPS'},{cash=6,hrep=-5},{'ØP* VÓGDW+G×ãÎ.'}}}},
sv_insp={t={'ÀFóT'},x={'Ğ˜p ËÁ Løw EMGM@Q [LøGM+ [hHÀLø DHĞ˜p JDFe.'},o={
{{'Ğ£İŞBÁKosO'},{hrep=2,dirt=2},{'ö CM*ÙIZEûuJøZğ'}},{{'Ğ–ÇEyø'},{stress=6,hrep=5},{'ùôYq=óÕõ oÚõRRÊHĞ˜J*AAVQ.'}}}},
sv_star={t={'Ğ—XOİ'},x={'ØBzX^øGQBÃqAMË*BOyEfPHĞ£ ó~îC]tQZ.'},o={
{{'ØÜIó'},{hrep=10,mood=6},{'ú[JÆLI[D=H÷eqòIfõ.'}},{{'ÀDŞ EWÌÉ'},{cash=40,hrep=-10},{'ú[BN× çõ AQBu Ñ+ Êõ.'}}}},
sv_flood={t={'Ğ¢'},x={'ÀFLEÉHöYBEÿW@çGMVSQAMôUAAËWõ.'},o={{{'öÇDNBj$12'},{cash=-12,hrep=3},{'ĞœDN MO AİLïEoÜ.'}},{{'Ğ§OIÓ+'},{energy=-18,skl=1,hrep=-2},{'Ğ¢IXÌHÀ@+ XÌIåJ.'}}}},
sv_rival={t={'ı'},x={'ùËÃ@ÜÙIåÒëyCCosOHşCoXÊACHĞ¥íÍh Éy.'},o={{{'À+ÇÃ@ÍADÇ'},{energy=-12,hrep=7},{'Ğ§N× Êø íìÁ RÓ MVSQw AİLïZWe.'}},{{'÷Şøe'},{cash=-15,hrep=3},{'úíåHĞ“ê Êø * æJU.'}}}},
sv_wed={t={'÷'},x={'ÀFáKìÚIhq[DEQZHØJHùzBîCÖJÌGCÌP.'},o={{{'ö'},{cash=32,energy=-25,hrep=6},{'ÀÌLAGõè^MhJHĞ¥L*A.'}},{{'úTÇrMJOw'},{hrep=-1,stress=-2},{'úÜqMÊ*A[UCz.'}}}},
})local bJ={'sv_rat','sv_debt','sv_insp','sv_star','sv_flood','sv_rival','sv_wed'}local function bF(k,_)if not k.alive then return end
local J=0
for o=#h.l,1,-1 do local j=h.l[o]local g,E=f.week(j);j.last=g-E;J=J+g-E
j.same=(j.was==j.o)and H(5,(j.same or 0)+0.5)or 0;j.was=j.o
local aF=aI(j,j.o)j.r=S(j.r+({-2,0,1,2})[aF+1],5,(p.S(a.hero)==j.c or j.m)and 100 or D(45,j.r-2))if j.m and j.r<80 and F(3)==1 then local av=1;for e=2,4 do if aI(j,e)>aI(j,av)then av=e end end;if F(3)>1 then j.o=av end end
end
if J>250 then J=J-z((J-250)*0.35)end
h.sum=J
if J>=0 then k.cash=k.cash+J;if _ and J>0 then _.earned=(_.earned or 0)+J end
else
local a0=-J
if k.cash>=a0 then k.cash=k.cash-a0
else k.cash=0;local P=1;for o,j in ipairs(h.l)do if(j.last or 0)<(h.l[P].last or 0)then P=o end end
local j=table.remove(h.l,P);local w=G(W[j.k][1])..', '..p.title(p.Cities()[j.c])..c('&=w PSGosOCoÜÙ.');a.log(c('÷Á '),w);if _ then _.stopReason=w end end
end
if a.noEvents or V.q[1]or A()<(h.next or 0)then return end
for o,j in ipairs(h.l)do if j.c==p.S(a.hero)and F(4)==1 then h.who=o;h.next=A()+28;V.push(bJ[F(#bJ)],{c=j.c});return end end
end
local function cw()local k,as=a.person,h.net
a.header(G(W[as][1])..c(': '),c('Ñ„*LdE~DJ='))
a.btn(8,76,464,50,c('şÉCosOCV'),function()local l={};for N,v in ipairs(h.l)do l[v.k]=(l[v.k]or 0)+1 end;for s=1,#W do local o=(as+s-1)%#W+1;if(l[o]or 0)>=2 then h.net=o;a.page=1;return end end end)a.text(16,136,c('Ğ¢ÓãJqJ@ÍDH÷Ï õ~XÍ.'),448,17)
local C,bp={},p.C(a.hero)for I,r in ipairs(p.Cities())do if not r.ghost and r.country==bp and r.class>=W[as][4]then local bY;for N,v in ipairs(h.l)do if v.c==I and v.k==as then bY=true end end;if not bY then C[#C+1]=I end end end
local g,E=a.pager(628,#C,7)
if#C==0 then a.wrap(c('ö Ñå~DJfdîC×HúDLIoJOø.'),180,444,26)end
for b=g,E do local I=C[b];local r=p.Cities()[I];local q=166+(b-g)*64
a.btn(8,q,464,58,p.title(r)..' Â· '..a.Civic.econState(r).tag..' Â· '..a.dollars(W[as][2]),function()a.confirm(c('úÜIÑ„*L?'),G(W[as][1])..', '..p.title(r)..'. '..a.dollars(W[as][2])..'.',function()f.open(as,I);h.i=nil end,c('ú'))end)end
a.bottom(function()h.far=nil end)end
local function ax()if h.far and h.net then return cw()end
local k,d=a.person,p.S(a.hero);local r=d and p.Cities()[d]if r and r.ghost then d=nil end
a.header(c('Ğ—'),c('zJÄGÄGäUGÑ„Æ'))
a.bold(16,84,c('Ğ˜å =Å&')..a.dollars(h.sum or 0),448,20)a.text(16,114,c('ı~Êø ê ÍÏàH÷Jh.'),448,18)a.tabs({c('Ğœ'),c('ú')})
local j=h.i and h.l[h.i]if a.filter==1 and j then
local n=W[j.k];local g,E=f.week(j,true)a.bold(16,210,G(n[1])..', '..p.title(p.Cities()[j.c]),448,21)a.bar(240,c('ş '),j.r,100)a.text(16,268,c('Ğ–Á B=Åõ ')..a.dollars(g)..c('GJYd')..a.dollars(E)..(j.last and c('GËÌ^')..a.dollars(j.last)or''),448,17)
a.bold(16,298,c('Ğ§ÈsŞõ:'),448,18)for e=1,4 do local aZ=j.hint and j.hint.m==a.year*12+a.current()and j.hint.o==e
a.btn(8,324+(e-1)*52,464,47,(j.o==e and'â— 'or'â—‹ ')..G(n[6][e])..(aZ and c(' jÑåE@Ú')or''),function()t.tx(function()j.o=e;return true end)end)end
a.btn(8,536,464,50,c('ÀuIrõAj2 '),function()f.stand(j)end)a.btn(8,591,228,46,j.v>=4 and c('Ğ‘ÛC=çÎ')or c('ßŞj')..a.dollars(f.cost(j)),function()if j.v>=4 then return end;if k.cash<f.cost(j)then a.err=c('ùCPÍ=.');return end
t.tx(function()k.cash=k.cash-f.cost(j);j.v=j.v+1;return true end)end)a.btn(244,591,228,46,j.m and c('Ğ£WŞDà')or c('ùÚIDà'),function()t.tx(function()j.m=not j.m or nil;return true end)end)local bA=z(W[j.k][2]*(0.35+j.v*0.2)*(0.5+j.r/150))
a.btn(8,641,464,42,c('ÀFÇj')..a.dollars(bA),function()a.confirm(c('ÀFÇosO?'),G(n[1])..'. '..c('şõ ')..a.dollars(bA)..'.',function()t.tx(function()k.cash=k.cash+bA;table.remove(h.l,h.i);h.i=nil;return true end)end,c('À'))end)
a.bottom(function()h.i=nil end);return
end
if a.filter==1 then
if#h.l==0 then a.wrap(c('Ğ—ÊIoJPhõK[]wRNHı~Êø ê ÍÏà&ÎC*AËSCõHúXZCosOéJÄ ]Î MõKÉ ÉGAMVïV.'),220,444,26)end
local l={};for N,v in ipairs(h.l)do l[v.k]=(l[v.k]or 0)+1;if l[v.k]==2 then h.net=h.net and l[h.net]and l[h.net]>=2 and h.net or v.k end end
local g,E=a.pager(628,#h.l,6)if next(l)and h.net and(l[h.net]or 0)>=2 then a.btn(8,562,464,54,c('÷V&@ÜIÃÉ+ ê'),function()h.far=true;a.page=1 end)end
for o=g,E do local v=h.l[o];local q=208+(o-g)*58
a.card(8,q,464,53,function()h.i=o end)a.bold(20,q+5,G(W[v.k][1])..', '..p.title(p.Cities()[v.c]),440,18);a.text(20,q+29,c(' ')..v.r..c(' j=Å^')..a.dollars(v.last or 0)..(b4(v)>0 and c(' Â· ')or''),440,16)end
elseif not d then a.wrap(c('úÜÇXEÓGCzIõ.'),220,444,26)else
local q,C=208,{}for o,n in ipairs(W)do if a.year>=n[5]then C[#C+1]=o end end
local g,E=a.pager(628,#C,6)for b=g,E do local o=C[b];local n=W[o];do
a.btn(8,q,464,56,G(n[1])..' Â· '..a.dollars(n[2])..(r.class<n[4]and c(' jÕe ê Û')or c(' Â·  ')..a.dollars(n[3])..c('/')),function()if r.class<n[4]then f.open(o);return end
a.confirm(c('ú: ')..G(n[1])..'?',p.title(r)..'. '..c('Ğ¦ ')..a.dollars(n[2])..c('HĞ‘× [ADàEuFC^ëV.'),function()if f.open(o)then a.filter=1 end end,c('ú'))
end);q=q+62 end end
end
a.bottom(a.back)end
t.reg('serv',{reset=function()h={l={}}end,week_end=bF,extra=function()return h end,setExtra=function(v)h=v or{};h.l=h.l or{}end,deal_cards=function(ak)ak[#ak+1]={#h.l>0 and c('ØsO&')..#h.l..c(' j=Å^')..a.dollars(h.sum or 0)or c('úÜIzJGGTõGäU'),function()h.i,h.far=nil,nil;a.open('serv',#h.l>0 and 1 or 2)end}end,
screens={serv=ax},})
end
