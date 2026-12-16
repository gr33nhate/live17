local o=L17
do
local a=o.V
local B,ah,I,P,D=o.math.fl,o.math.min,o.math.max,o.math.round,o.math.clamp
local b,dx=a.L,a.roll
local i,x,aL,aW=a.World,a.Hero,a.Scene,a.Week
local aO=aL.dice
local function E(A)return b(A[1],A[2])end
local function K()return a.elapsed or 0 end
local J={{{'ıÑ„'},160,26,1,0,{{'À  '},{'ú=idJñ'},{'ıÑ„CAGÈ'},{'Ğ  '}},9},{{'À'},90,15,1,0,{{'ı*TdDoT'},{'Ğ—'},{'Ğ‘SÁäVÜ'},{'ÀETóC M'}},2},
{{'Ğ“ø'},700,92,2,0,{{'şÁ  '},{'÷rÈCZP'},{'ùZNBRZ'},{'şdZôG×È'}},9},{{'ı'},900,120,2,1908,{{'ı'},{'şJBEj'},{'À '},{'÷TídU'}},23},
{{'÷ '},520,70,2,0,{{'Ğ“îçCVÜ'},{'Ğ Zô&ÅGXOr'},{'Ğ¦@iAuÑŠO'},{'Ğ¤'}},15},{{'À'},600,80,1,0,{{'ĞœQIANÖ'},{'ĞœXãEEJ'},{'Ğ›wäç'},{'ÀñBALç'}},19},
{{'Ğ¤'},350,48,1,0,{{'ıÑ„  '},{'ĞœXãEA'},{'Ğ¯  Á'},{'Ğ¦'}},8},{{'Ğ '},1100,142,3,0,{{'Ğœ õ'},{'÷ìJdÕ'},{'ĞœíAìø'},{'ú=idQV õ'}},20},
{{'À'},140,23,1,0,{{'Ğ§Á '},{'Ğ‘  õ'},{'Ğ¢hWBjT'},{'À  '}},20},{{'ıÑ„'},240,37,2,0,{{'ıèç+ADG'},{'÷ XãZäU'},{'ıÑ„  '},{'Ğ“h+ãX'}},20},
{{'Ğœ'},320,45,1,0,{{'Ğ¥FßFç'},{'ú  '},{'öÁ  '},{'ÀYAAÛÜ'}},9},{{'Ğ‘-ø'},1900,225,3,1925,{{'Ğ×PiA~o'},{'÷JVCuÿtq'},{'Ğ˜@NiANÁOç'},{'ĞœQçCÑ„FEZP'}},11},
}local p={l={}}local R={}a.Serv=R
R.KIND=J
function R.list()return p.l end
local function aH(f,X)return(dx(f.c*13+f.k*7,861+a.year*12+a.current(),4)+X*(f.c%2==0 and 1 or 3))%4 end
local function cm(f)local u=0;for N,g in ipairs(p.l)do if g~=f and g.k==f.k and g.c~=f.c then u=u+1 end end;return u end
function R.cost(f)return P(J[f.k][2]*0.6*f.v)end
function R.week(f,dH)local q,h=J[f.k],i.Cities()[f.c]local an=ah(1.5,0.55+h.class*0.17+((h.d and h.d.care or 5)-5)*0.03)local dr=a.Civic.econState(h).id
if dr=='decline'then an=an*0.7 end
if a.Past and a.Past.ruinLevel(f.c)>20 then an=an*0.45 end
local dm=({0.6,0.9,1.15,1.4})[aH(f,f.o)+1]*(1-ah(5,f.same or 0)*0.07)local dA=f.k==7 and({0.5,0.5,0.6,0.8,1,1.1,1.2,1.5,1.6,1.2,0.8,0.5})[a.current()]or 1
local bu=q[3]*0.85*(0.75+f.v*0.25)*an*dm*dA*(0.4+f.r/100)*(1+ah(4,cm(f))*0.12)*(1+x.craftLevel(a.person,q[7])/400)
if not dH then bu=bu*(80+aO(40))/100 end
local bB=q[3]*0.7*(0.8+f.v*0.2)+(f.m and 6+q[3]*0.1 or 0)if a.Block.has(f.c)then bB=bB*0.85 end
return P(bu),P(bB)end
function R.open(e,b5)local d,s=a.person,b5 or i.S(a.hero);local q=J[e];local h=i.Cities()[s]
if h.class<q[4]then a.err=b('Ğ—wIÌZ MEõHùé@æîÚßë');return false end
for N,f in ipairs(p.l)do if f.c==s and f.k==e then a.err=b('Ğ¢CRf wIéCt.');return false end end
if#p.l>=30 then a.err=b('Ğ¢oøÊj=O+éCN.');return false end
if d.cash<q[2]then a.err=b('ùCPz')..a.dollars(q[2]-d.cash)..'.';return false end
return o.tx(function()d.cash=d.cash-q[2];p.l[#p.l+1]={k=e,c=s,v=1,r=40,o=1,same=0,y=a.year,m=b5 and true or nil}
a.log(b('÷Á '),E(q[1])..', '..i.title(h)..b('[ïA~á.'));if a.Past then a.Past.add(E(q[1])..b(':&×ÁsQEæîC')..i.title(h)..'.')end
p.i=#p.l;return true
end)end
function R.stand(f)
local d=a.person
if i.S(a.hero)~=f.c then a.err=b('Ù=OCæîC')..i.title(i.Cities()[f.c])..'.';return false end
if f.day==K()then a.err=b('÷ÍYRiwIéCÌ.');return false end
if d.energy<20 then a.err=b('ùz^ PÒ.');return false end
if not aW.spend(120)then return false end
return o.tx(function()f.day=K();d.energy=d.energy-12;f.r=ah(100,f.r+3)local w=1;for X=2,4 do if aH(f,X)>aH(f,w)then w=X end end
f.hint={m=a.year*12+a.current(),o=w}a.err=b('ÀàVh^A õHö ÑZ wøCC~KYe[')..a.lower(E(J[f.k][6][w]))..'.'
return true
end)end
local function aA()return p.l[p.who or 1]end
local function dw(u)local f=aA();if f then f.r=D(f.r+u,5,100)end end
aL.ext.hrep=function(N,A)dw(A);return b('şuGCdj=Od')..(A>0 and'+'or'')..A..'.'end
aL.add({sv_rat={t={'Ğ“ÜI ×DZ'},x={'ÀÎ=AMBKIAzÛHÀÌíQzFÆÑÆqB.'},o={
{{'şÊ+dAt'},{hrep=6,mood=8},{'Ğ•Á VKıÛJHùBÁÅoYK~U.'}},{{'ÀÊ~BÇ$3'},{cash=-3,hrep=3},{'ıKQ Z& õHĞ¢NIs×ë'}}}},
sv_debt={t={'ö '},x={'÷ìá+SQIU+wøÅPKûjJüHú jÄqzÁR UJIAAJWCÒ.'},o={{{'ÀhÊÁ'},{hrep=8,cash=-6,honor=1},{'ùEwIÍE+fÅoÁ RËHıf 1890æY.'}},{{'ÀŞåjPS'},{cash=6,hrep=-5},{'ÙP^ yUËFDXZFÖ&Ø.'}}}},
sv_insp={t={'ÀGïT'},x={'Ğ˜hÅGÁÅMørÅELFL~QWBMøFLZWBfHÀMø DHĞ˜h JDG@.'},o={
{{'Ğ£ÜåBÁKj=O'},{hrep=2,dirt=2},{'ö CL^ÎIVEûuJøVü.'}},{{'Ğ–ÊEyø'},{stress=6,hrep=5},{'ùòYÏWïÏõ jİõRRwHĞ˜J^AAUQ.'}}}},
sv_star={t={'Ğ—]OÜ'},x={'ÙBt]døFQB äLŞ^BOàEÉPHĞ£sï+éC* QV.'},o={
{{'ÙáIï'},{hrep=10,mood=6},{'úpJÄMfIpD@H÷@ NIÉõ.'}},{{'ÀDåÅEXÛÃ'},{cash=40,hrep=-10},{'úpBNÖ ÕõäQBu ÑZÅwõ.'}}}},
sv_flood={t={'Ğ¢'},x={'ÀGMEÃHöYBEÿX~ÕFLUSQALòeAAŞXõ.'},o={{{'öÊDNBÇ$12'},{cash=-12,hrep=3},{'ĞœDNÚOäÜMdEjá.'}},{{'Ğ§OIËZ'},{energy=-18,skl=1,hrep=-2},{'Ğ¢I]fHÀ~ZWfIJ.'}}}},
sv_rival={t={'ı'},x={'ùŞ ~áÎIñÓìCCj=OHşCj]wACHĞ¥ó zq Ã.'},o={{{'ÀZÊ ~zADÊ'},{energy=-12,hrep=7},{'Ğ§NÖ wø yÅoÁ RËÚUSQräÜMdVX@.'}},{{'÷åø@'},{cash=-15,hrep=3},{'ú êHĞ“î wø ^ÅèJe.'}}}},
sv_wed={t={'÷'},x={'ÀGÒKoİIqWBDEQVHÙJHùtBéCÔJÛFCÛP.'},o={{{'ö'},{cash=32,energy=-25,hrep=6},{'ÀÛMAFõdLqJHĞ¥M^A.'}},{{'úTÊÚJOr'},{hrep=-1,stress=-2},{'úáÕÚw^ApeCt.'}}}},
})local bN={'sv_rat','sv_debt','sv_insp','sv_star','sv_flood','sv_rival','sv_wed'}local function dU(d,aF)if not d.alive then return end
local ab=0
for e=#p.l,1,-1 do local f=p.l[e]local m,w=R.week(f);f.last=m-w;ab=ab+m-w
f.same=(f.was==f.o)and ah(5,(f.same or 0)+0.5)or 0;f.was=f.o
local de=aH(f,f.o)f.r=D(f.r+({-2,0,1,2})[de+1],5,(i.S(a.hero)==f.c or f.m)and 100 or I(45,f.r-2))if f.m and f.r<80 and aO(3)==1 then local ax=1;for X=2,4 do if aH(f,X)>aH(f,ax)then ax=X end end;if aO(3)>1 then f.o=ax end end
end
if ab>250 then ab=ab-P((ab-250)*0.35)end
p.sum=ab
if ab>=0 then d.cash=d.cash+ab;if aF and ab>0 then aF.earned=(aF.earned or 0)+ab end
else
local ck=-ab
if d.cash>=ck then d.cash=d.cash-ck
else d.cash=0;local ac=1;for e,f in ipairs(p.l)do if(f.last or 0)<(p.l[ac].last or 0)then ac=e end end
local f=table.remove(p.l,ac);local r=E(J[f.k][1])..', '..i.title(i.Cities()[f.c])..b(':WrÅPSFj=OCjáÎ.');a.log(b('÷Á '),r);if aF then aF.stopReason=r end end
end
if a.noEvents or aL.q[1]or K()<(p.next or 0)then return end
for e,f in ipairs(p.l)do if f.c==i.S(a.hero)and aO(4)==1 then p.who=e;p.next=K()+28;aL.push(bN[aO(#bN)],{c=f.c});return end end
end
local function cS()local d,ap=a.person,p.net
a.header(E(J[ap][1])..b(': '),b('Ñ„^MiE+DJ'))
a.btn(8,76,464,50,b('şÃCj=OCU'),function()local u={};for N,g in ipairs(p.l)do u[g.k]=(u[g.k]or 0)+1 end;for j=1,#J do local e=(ap+j-1)%#J+1;if(u[e]or 0)>=2 then p.net=e;a.page=1;return end end end)a.text(16,136,b('Ğ¢Ë&J J~zDH÷× õ+]zy.'),448,17)
local v,dk={},i.C(a.hero)for z,h in ipairs(i.Cities())do if not h.ghost and h.country==dk and h.class>=J[ap][4]then local cc;for N,g in ipairs(p.l)do if g.c==z and g.k==ap then cc=true end end;if not cc then v[#v+1]=z end end end
local m,w=a.pager(628,#v,7)
if#v==0 then a.wrap(b('ö Ñ+DJÉiéCÖHúDMfIjJOø.'),180,444,26)end
for H=m,w do local z=v[H];local h=i.Cities()[z];local c=166+(H-m)*64
a.btn(8,c,464,58,i.title(h)..' Â· '..a.Civic.econState(h).tag..' Â· '..a.dollars(J[ap][2]),function()a.confirm(b('úáIÑ„^M?'),E(J[ap][1])..', '..i.title(h)..'. '..a.dollars(J[ap][2])..'.',function()R.open(ap,z);p.i=nil end,b('ú'))end)end
a.bottom(function()p.far=nil end)end
local function cL()if p.far and p.net then return cS()end
local d,s=a.person,i.S(a.hero);local h=s and i.Cities()[s]if h and h.ghost then s=nil end
a.header(b('Ğ—'),b('tJÈFÈFçeFÑ„Ä'))
a.bold(16,84,b('Ğ˜àW=Q[')..a.dollars(p.sum or 0),448,20)a.text(16,114,b('ı+wøæî ñz×ÍH÷Jqë'),448,18)a.tabs({b('Ğœ'),b('ú')})
local f=p.i and p.l[p.i]if a.filter==1 and f then
local q=J[f.k];local m,w=R.week(f,true)a.bold(16,210,E(q[1])..', '..i.title(i.Cities()[f.c]),448,21)a.bar(240,b('ş '),f.r,100)a.text(16,268,b('Ğ–Á  õ ')..a.dollars(m)..b('FJYi')..a.dollars(w)..(f.last and b('FŞÛd')..a.dollars(f.last)or''),448,17)
a.bold(16,298,b('Ğ§Æ=êåõ:'),448,18)for X=1,4 do local dg=f.hint and f.hint.m==a.year*12+a.current()and f.hint.o==X
a.btn(8,324+(X-1)*52,464,47,(f.o==X and'â— 'or'â—‹ ')..E(q[6][X])..(dg and b(' ÇÑàE~İ')or''),function()o.tx(function()f.o=X;return true end)end)end
a.btn(8,536,464,50,b('ÀuI õAÇ2 '),function()R.stand(f)end)a.btn(8,591,228,46,f.v>=4 and b('Ğ‘ßCÕØ')or b('Ğ fåÇ')..a.dollars(R.cost(f)),function()if f.v>=4 then return end;if d.cash<R.cost(f)then a.err=b('ùCPz@Í.');return end
o.tx(function()d.cash=d.cash-R.cost(f);f.v=f.v+1;return true end)end)a.btn(244,591,228,46,f.m and b('Ğ£XåDÍ')or b('ùôİIDÍ'),function()o.tx(function()f.m=not f.m or nil;return true end)end)local bF=P(J[f.k][2]*(0.35+f.v*0.2)*(0.5+f.r/150))
a.btn(8,641,464,42,b('ÀGÊÇ')..a.dollars(bF),function()a.confirm(b('ÀGÊj=O?'),E(q[1])..'. '..b('şõ ')..a.dollars(bF)..'.',function()o.tx(function()d.cash=d.cash+bF;table.remove(p.l,p.i);p.i=nil;return true end)end,b('À'))end)
a.bottom(function()p.i=nil end);return
end
if a.filter==1 then
if#p.l==0 then a.wrap(b('Ğ—wIjJPqõKp*rRNHı+wøæî ñz×Í[ØC^AŞSCõHú]VCj=OR JÈæ*ØÚàõKÃsÃFALUÒ&U.'),220,444,26)end
local u={};for N,g in ipairs(p.l)do u[g.k]=(u[g.k]or 0)+1;if u[g.k]==2 then p.net=p.net and u[p.net]and u[p.net]>=2 and p.net or g.k end end
local m,w=a.pager(628,#p.l,6)if next(u)and p.net and(u[p.net]or 0)>=2 then a.btn(8,562,464,54,b('÷U[~áIsÃZæî'),function()p.far=true;a.page=1 end)end
for e=m,w do local g=p.l[e];local c=208+(e-m)*58
a.card(8,c,464,53,function()p.i=e end)a.bold(20,c+5,E(J[g.k][1])..', '..i.title(i.Cities()[g.c]),440,18);a.text(20,c+29,b(' ')..g.r..b(' Â·W=Qd')..a.dollars(g.last or 0)..(cm(g)>0 and b(' Â· ')or''),440,16)end
elseif not s then a.wrap(b('úáÊ]EËFCtIõ.'),220,444,26)else
local c,v=208,{}for e,q in ipairs(J)do if a.year>=q[5]then v[#v+1]=e end end
local m,w=a.pager(628,#v,6)for H=m,w do local e=v[H];local q=J[e];do
a.btn(8,c,464,56,E(q[1])..' Â· '..a.dollars(q[2])..(h.class<q[4]and b(' Â·Wé@æîğß')or b(' Â·  ')..a.dollars(q[3])..b('/')),function()if h.class<q[4]then R.open(e);return end
a.confirm(b('ú: ')..E(q[1])..'?',i.title(h)..'. '..b('Ğ¦ ')..a.dollars(q[2])..b('HĞ‘Ö pADÍEuGCdìU.'),function()if R.open(e)then a.filter=1 end end,b('ú'))
end);c=c+62 end end
end
a.bottom(a.back)end
o.reg('serv',{reset=function()p={l={}}end,week_end=dU,extra=function()return p end,setExtra=function(g)p=g or{};p.l=p.l or{}end,deal_cards=function(ak)ak[#ak+1]={#p.l>0 and b('Ù=O[')..#p.l..b(' Â·W=Qd')..a.dollars(p.sum or 0)or b('úáItJFóFTõFçe'),function()p.i,p.far=nil,nil;a.open('serv',#p.l>0 and 1 or 2)end}end,
screens={serv=cL},})
end
do
local a=o.V
local B,Z,ah,I,P,D=o.math.fl,o.math.abs,o.math.min,o.math.max,o.math.round,o.math.clamp
local b=a.L
local i,aw,T,x,y=a.World,a.Civic,a.Know,a.Hero,a.Store
local k={edit='',lat=false,cap=true,walkMsg=nil,scaleCid=nil,scaleIdx=1,arch={}}
a.UI=k
local function U()return i.S(a.hero)end
local function cd()a.screen=U()and'place'or'map'end
function k.topBar(du)a.cut(0,0,480,78)a.statusLine()a.line(0,77,479,77);a.line(60,36,60,77)for n=0,2 do a.ink(15,46+n*9,30,4)end
a.hit(0,35,60,43,a.go('menu'),b('Ğœõ'))
local cw=a.weekday()a.bold(68,39,a.weekdays()[cw],130,18);a.text(68,58,a.stamp(0),130,16)a.hit(62,36,137,41,a.go('season'),b('ı'))if du and a.sel~=a.hero and i.routeSteps(a.sel)then
a.card(204,39,142,35,a.go('trip'))a.bold(206,46,b('ö '),138,19,true)
elseif a.Week then
local bM=a.Jobs and a.Jobs.current
local m,w=b('÷'),b('')if a.Trip and a.Trip.away()then m,w=b('ö '),b('ÛW=Q')elseif a.Runs and a.Runs.away()then m,w=b('ö '),b('*BZ')
elseif not bM then m,w=b('Ğ‘ '),b('ÛW=Q')elseif cw>5 then m,w=b('ö'),b('ÛW=Q')elseif bM.lastShiftDay==a.elapsed then w=b('')end
a.line(200,36,200,77)a.bold(208,39,m,122,18);a.text(208,58,w,122,16);a.bold(333,43,'â€º',16,24)
a.hit(201,36,150,41,a.go(a.Runs and a.Runs.away()and'run'or'week_plan'),b('ÀÛW=Q'))end
k.skips(77)end
function k.live(u)if a.Runs and a.Runs.locked()then return end
if a.screen~='week_report'then k.from={a.screen,a.filter,a.page}end
a.Week.advanceTurn(u)
end
function k.resume()local S=k.from
k.from=nil
if S and o.screens[S[1]]and a.person.alive then a.screen,a.filter,a.page,a.navFilter=S[1],S[2],S[3],true
else a.screen=U()and'place'or'map'end
end
local cE={map={26,24,'A+B+B,G,<,<->-9-9.:.7.7/8/6/60404151313242222333232414150506160607/7/808/8/9.9.:/:.:.<-<-=.=.>->-?.?.@,@W@<@<A-A-B.B.C-C -C-D.D.F/F/G.G/G/H0H0I/I0I0J1J1K0K1K1L2L2M3M1M2M2N4N4O5O3O4O4P6P6Q8Q8R7R:R:S9S>S>T;THTCTCU@UBUBVBSCSASBSBRCRCQBQBPCPCOBO BOBNDNDMBMBLDLDKEKBKBJEJEIBIBHEHEGFGBGBFFFFGEGEKDKDNCNCTETESJSJRIRLRLQMQKQKPKQMQMPOPOOPONOOOONQNQMRMPMQMQLRLRKSKSJTJRJSJ SJSITITHUHSHTHTGUGUFTFUFUDVDVCUCUBVBVAUAUHTHTJSJSKRKRMQMQNPNPOOOOPMPMQLQLRJRJSHSHT>T>S:S:R8R8P8Q6Q6P5P5O4O4N3N3M2M2L1L1J 1J0J0H/H/F.F.A1A1B<B<C5C8C8D<D<E?E>E>F<F<G=G;G;H:H;H;G<G<E>E>DADAC?C@C@BABAAAD?D?E<E<@C@CAEAEBFBDBEBECFCFDHDHEIEGEHEHFIF IFIGJGJHJGIGIEHEHDFDFBEBE@@@@?>?>>?>=>==>====<;<;;<;:;::;::::9999899:9:;;;;<=<=>>>>@B@B>C>C=D=B=B<E<E;D;G;G<J<J=G=N=N>Q> Q>G>G?V?V>U>U=V=V<U<U:T:T9U9T9T8S8S7T7T6R6R5S5R5R4Q4Q3R3P3P2Q2O2O1P1N1N0O0M0M/K/K0K.L.I.I-J-E-I-I.K.K/M/M0N0N1O1O2P2P3Q3 Q3Q4R4R6S6S8T8T:U:U?Q?Q>N>N=J=J<G<G:E:F:F9H9H8I8H8H9G9G;E;E<D<D=C=C>B>B@.@.9/9/707051514242232314140606/8/808.9.9-<-<,@, @,@-B-A-A.@.@/A/A0@0@1A1A2?2?3A3A4?4?5>5A5A6>6>7A7A8>8>9=9A9A:=:'},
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
}function a.pic(av,g,c,a0)local q=cE[av]if not q then return end
g,c=P(g)-q[1],P(c+a.oy)-q[2]if a0 and q.x==g and q.y==c then for e=1,#q.p do a.g:polyline(q.p[e])end;return end
if a0 then q.x,q.y,q.p=g,c,{}end
for ac in q[3]:gmatch('%S+')do
local h={ac:byte(1,-1)}
for e=1,#h do h[e]=h[e]-(h[e]>92 and 41 or 40)+(e%2==1 and g or c)end
if a0 then q.p[#q.p+1]=h end
if#h==4 and not a0 then a.g:line(h[1],h[2],h[3],h[4])else a.g:polyline(h)end
end
end
function k.dock()local bH=a.ru and{'ĞšĞ°Ñ€Ñ‚Ğ°','ĞœĞµÑÑ‚Ğ¾','Ğ“ĞµÑ€Ğ¾Ğ¹','Ğ”ĞµĞ»Ğ°','Ğ”Ğ½ĞµĞ²Ğ½Ğ¸Ğº'}or{'Map','Place','Hero','Affairs','Journal'}
local bI={'map','place','hero','deals','journal'}a.cut(0,704,480,96);a.line(0,705,479,705)for n=1,5 do
local g=(n-1)*96
local bQ=(a.screen==bI[n])or(n==1 and a.screen=='world')a.hit(g,706,96,94,function()a.open(bI[n],1);a.layerKey=nil end,bH[n])
if bQ then a.ink(g+8,706,80,6)end
a.pic(n==3 and a.person and a.person.sex==2 and'lady'or bI[n],g+48,743,a.g.polyline~=nil)if bQ then a.bold(g,774,bH[n],96,16,true)else a.text(g,774,bH[n],96,16,true)end
end
end
function k.skips(f)if not(a.Week and a.person and a.person.alive and a.playing())then return false end
a.cut(351,35,129,f-35)for n,u in ipairs({1,7})do
local g=352+(n-1)*64
a.ink(g,35,2,f-35)a.hit(g,35,64,f-35,function()k.live(u)end,n==1 and b('ş')or b('ù'))local G=B((35+f)/2)-9
for e=1,n do
local H,h=g+33-n*7+(e-1)*13,{}for t=0,10 do local ac=1+ah(t,10-t)*2;local bw,l=H,H+ac;if t%2==1 then bw,l=l,bw end;h[#h+1]=bw;h[#h+1]=G-6+t;h[#h+1]=l;h[#h+1]=G-6+t end
a.g:polyline(h)end
a.bold(g+2,G+8,n==1 and b('ş')or b('ù'),61,15,true)end
return true
end
local function b2()local F=y and y.loadIndex()a.header('LIFE 17   /   '..o.ver)a.icon(240,160,2)a.bold(8,258,b('÷ '),464,29,true)
local a1=F and F.slots[F.lastSlot or 0]local c=308
if a1 then
a.btn(8,c,464,76,b('ÀGXS[')..a1.heroName..' Â· '..a1.dateStr,function()y.loadSlot(a1.sid)end)c=c+86
end
a.btn(8,c,464,70,b('ù '),function()a.Guide.newGame()end)
a.btn(8,c+78,464,62,b('÷ '),function()a.pending,a.nn,a.nd,a.start,a.draft=1,2,5,o.cfg.defaultStartYear or 1932,''a.candidate=nil;x.reroll()local p=a.Story
a.originPick=p and(1+B(a.now()/7)%#p.ORIGINS)or 1
a.screen=p and'origin'or'creator'
end)a.btn(8,c+148,228,62,b('÷'),a.go('slots'))a.btn(244,c+148,228,62,b('Ğœ  '),function()a.open('roster',2)end)if F and F.hasLegacy11 then
a.btn(8,c+218,464,56,b('ÀN@tA 1.1 (#')..tostring(F.legacySeed)..')',a.go('import11'))
end
a.btn(8,722,150,64,a.ru and'English'or'Ğ ÑƒÑÑĞºĞ¸Ğ¹',a.otherLang)a.btn(322,722,150,64,b('ö'),a.quit)a.btn(165,722,150,64,b('ı '),function()a.Guide.topic=nil;a.screen='help'end)end
local function cV()a.header(b('Ğœ   1.1'))
a.wrap(b('ù@EJOC1.1HĞ˜YÈ+Ñ„WCOÒHıÅGXS?'),84)a.btn(8,240,464,72,b('Ğ–å ÑZ è'),function()y.importLegacy11(true,1)end)
a.btn(8,328,464,72,b('úáIT Pf'),function()y.importLegacy11(false,2)end)a.bottom(a.go('start'))end
local function c8()local F=y.loadIndex()a.header(b('÷'))local bi=a.playing()for W=0,5 do
local c=70+W*100
local r=F.slots[W]a.card(8,c,464,94)a.bold(18,c+8,W==0 and b('Ğ')or(b('Ğ¯ ')..W),130,18)if r then
a.bold(150,c+8,r.heroName..' Â· '..a.dollars(r.money),310,18)a.text(18,c+32,r.dateStr..' Â· '..r.placeName,440,17)
else
a.text(150,c+8,b(''),310,18)end
if r then
a.btn(14,c+54,148,36,b('ú'),function()if W~=0 and F.slots[0]then
a.confirm(b('ú  ')..W..'?',b('Ğ¢ÕÿdI ÎJOAzj@@BÑHĞ•òpÏ]F]MBjSCÁR&uYÏõ Õ.'),function()y.loadSlot(W)end,b('ú'))
else y.loadSlot(W)end
end)end
if bi and W>0 then
a.btn(r and 166 or 14,c+54,148,36,b('Ğ—'),function()local function a9()if y.saveSlot(W,true)then a.err=b('ÙÄÓ Õ ')..W..'.'end end
if r then a.confirm(b('ÀNjÄÊÕ ')..W..'?',r.heroName..', '..r.dateStr..b('HĞ­BjÄIÄÖU.'),a9,b('ÀNjÄP'))else a9()end
end)end
if r and(W>0 or not bi)then
a.btn(318,c+54,148,36,b('Ğ£'),function()a.confirm(b('Ğ£MåJO?'),r.heroName..', '..r.dateStr..b('HöNÏIÍEzQ.'),function()y.deleteSlot(W)end,b('Ğ£'))
end)end
end
a.bottom(a.go(bi and'menu'or'start'))end
local function c5()local F=y.loadIndex()a.header(b('ı'))a.tabs({b('Ğ“'),b('Ğœ'),b('Ğ‘Ñ„')})local v={}if a.filter==1 then for aD=1,F.nextHid do v[#v+1]=F.heroes[aD]end
elseif a.filter==2 then for dW=1,F.nextWid do v[#v+1]=F.worlds[dW]end
else for n=#F.bios,1,-1 do v[#v+1]=F.bios[n]end end
local m,w=a.pager(640,#v,5)if#v==0 then
a.wrap(a.filter==1 and b('Ğ—wILİdGF~hR&JOC =hë')
or a.filter==2 and b('Ğ—wILİdáF ~hRiéC^.')or b('Ğ—wIÜÏdŞSCO.'),240,444,28)end
for e=m,w do
local l=v[e]local c=212+(e-m)*84
a.card(8,c,464,76)
if a.filter==1 then
a.bold(18,c+10,l.name..', '..l.age,250,20)a.text(18,c+42,table.concat(l.stats,' Â· '),250,18)a.btn(276,c+12,92,52,b('Ğ˜'),function()a.candidate=y.loadHeroTemplate(l.hid);a.draft='';a.originPick=1;a.screen='new'end)
a.btn(372,c+12,92,52,b('Ğ£'),function()a.confirm(b('Ğ£ ?'),l.name..b(' ÄÖz T~çHùPCAÜÏÒ.'),function()y.deleteHeroTemplate(l.hid)end,b('Ğ£'))
end)elseif a.filter==2 then
a.bold(18,c+10,l.label..'  Â·  '..l.baseYear,300,20)a.text(18,c+42,b('÷: ')..l.nations..' Â· '..b(' ')..l.sizeId,300,18)a.btn(326,c+12,138,52,b('ö'),function()a.draft=tostring(l.seed);a.pending=l.sizeId;a.mode=l.profile
a.nn=l.nations;a.nd=l.density;a.pendingChance=l.chance;a.start=l.baseYear
a.candidate=nil;a.Guide.hid=nil;a.screen='pick'end)else
a.bold(18,c+10,l.name..' ('..l.years..')',440,20)a.text(18,c+42,l.epitaph,440,18)a.hit(8,c,464,76,function()k.bio=l.sid;a.screen='bio'end)
end
end
a.bottom(a.go(a.playing()and'menu'or'start'))end
local function cM()local dO=k.bio and y.readCompletedBio(k.bio)a.header(b('À '))a.wrap(dO or b('ÀYGeDAÉJOÄ.'),80,444,26)
a.bottom(function()a.open('roster',3)end)end
local bP={2,3,5,7,9}local cz={{1925,{'Ğ›FG×FGóHÀÄEÁK=Qõ.'}},{1945,{'ĞZu^FJFNÔCËXÁ.'}},
{1970,{'Ğ¨ÎFXY^OçFQh &Î=.'}},{1995,{'Ğ¢Qh RFZõNR óDSë'}},{9999,{'Ğ˜NUFLZäQÑ„yR Tôë'}},
}local function dC(g,c,ac,f,aq,af,dN)a.box(g,c,ac,f);a.box(g+3,c+3,ac-6,f-6)local cJ,cK=g+ac/2,c+f/2
local co,dz=(ac/2-14)*(0.46+aq*0.135),(f/2-12)*(0.46+aq*0.135)local bd={94,100,88,97,82,92,100,90,96,84,93,100,87,95,90,98,83,92,99,88}
local function a8(m,e)local u=B(m)%20
local t=(bd[u+1]+(bd[(u+1)%20+1]-bd[u+1])*(m-B(m)))/100*e
local h=m*math.pi/10
return cJ+co*t*math.cos(h),cK+dz*t*math.sin(h)end
for l=1,3 do
local V={}for m=0,20 do local Q,A=a8(m,1+(l-1)*4/co);V[#V+1],V[#V+2]=P(Q),P(A+a.oy)end
if l==1 then a.g:polyline(V)else for m=l,19,2 do a.line(V[m*2-1],V[m*2]-a.oy,V[m*2+1],V[m*2+2]-a.oy)end end
end
if af>1 then
for u=0,af-1 do
local m=20*u/af+1
for e=1,9,2 do
local Q,A=a8(m+(e%4-1)*0.22,e/10);local H,t=a8(m+(e%4-1)*0.1,(e+1.1)/10)
a.line(Q,A,H,t)end
end
end
for u=0,af-1 do
local m,dv=20*u/af+1,20/af
for h=1,dN do
local Q,A=a8(m+dv*(0.14+0.72*((h*0.618+u*0.21)%1)),0.3+0.56*((h*0.414+0.1+u*0.17)%1))if h==1 then a.ink(Q-3,A-3,7,7);a.cut(Q-1,A-1,3,3)else a.ink(Q-1,A-1,3,3)end
end
end
end
local function dG(g,c)for e=0,15 do
local m,t=e*math.pi/8,e%2==0 and 21 or 17
a.line(g+12*math.cos(m),c+12*math.sin(m),g+t*math.cos(m),c+t*math.sin(m))end
local V={}for e=0,16 do local m=e*math.pi/8;V[#V+1],V[#V+2]=P(g+9*math.cos(m)),P(c+a.oy+9*math.sin(m))end
a.g:polyline(V)for e=-2,6,2 do local H=math.sqrt(81-e*e);a.line(g+e*0.4,c+e,g+H,c+e)end
end
local function c1()a.draft=a.draft or''a.mode=a.mode or 1
local ao,aZ=o.cfg.minStartYear,o.cfg.maxStartYear
a.start=D(a.start or 1932,ao,aZ)a.header(b('Ğœ')..(a.candidate and' Â· '..a.candidate.name or''))
local aq,af,bm=a.pending or 1,a.nn or 2,a.nd or 5
local b3=bm+B(bm*0.7)+1
local dX=({{30,20},{40,30},{50,40},{60,50}})[aq]dC(8,68,184,124,aq,af,b3)local b4;for N,l in ipairs(cz)do if a.start<l[1]then b4=b(l[2][1],l[2][2]);break end end
a.wrapAt(b4,204,74,264,24,3)a.text(204,150,b('ş ')..af*b3..b('æîVäÁ'),264,17)a.text(204,172,aq>=3 and b('÷ØÁdßCue')or b('÷ØÁdDG'),264,17)
local function Y(c,av,dR)a.text(14,c,av,150,19);a.bold(168,c-1,dR,200,20)end
Y(206,b('Ğ“ '),tostring(a.start))a.scale(92,236,296,a.start-ao+1,aZ-ao+1,ao,aZ,function(e)a.start=ao+e-1 end,20)a.btn(8,226,60,50,'-1',function()a.start=I(ao,a.start-1)end)
a.btn(412,226,60,50,'+1',function()a.start=ah(aZ,a.start+1)end)Y(300,b('Ğ  '),({b(''),b(''),b(''),b('')})[aq])a.scale(26,330,428,aq,4,b(', 30 Ã— 20'),b('àG]F60 Ã— 50'),function(e)a.pending=e end)
Y(390,b('÷'),tostring(af))a.scale(26,420,182,af,6,'1','6',function(e)a.nn=e end)local bn=3;for e,A in ipairs(bP)do if A==bm then bn=e end end
a.text(258,390,b('Ğ“îV'),84,19);a.bold(346,389,({b(''),b(''),b(''),b(''),b('')})[bn],124,20)
a.scale(272,420,182,bn,5,b(''),b(''),function(e)a.nd=bP[e]end)a.text(14,482,b('ı'),150,19)for e,G in ipairs({2,3,4,1})do
local g=8+(e-1)*117
a.card(g,508,113,90,function()a.mode=G end)if G==2 then a.pic('pine',g+56,538)elseif G==3 then a.pic('hut',g+56,538)elseif G==4 then dG(g+56,538)else a.pic('peak',g+56,538)end
a.text(g+4,570,i.profiles()[G],105,17,true)if a.mode==G then a.box(g+3,511,107,84);a.box(g+4,512,105,82)end
end
a.card(8,612,464,62,a.go('code'))a.text(22,621,b('ı '),130,19);a.bold(168,620,a.draft==''and b('')or a.draft,270,20)
a.text(22,646,b('Yó YRÍBØÁKYóäKC'),420,16)a.bold(448,628,'â€º',20,26)a.btn(8,722,148,66,b('ù'),a.go('pick'))a.btn(164,722,308,66,a.Story and b('ş: ')or b('ù '),function()
if not a.candidate then x.reroll()end
if a.Story then a.originPick=a.originPick or 1;a.screen='origin'else k.startLife()end
end)end
local function cO()a.header(b('ı '))a.wrap(b('ıY êÓjÄÊAÊÃ[A CM WÍEzìTdCTìHÀDdDGí]KÈ+.'),78,444,26)
a.card(8,190,464,78)a.bold(18,212,a.draft==''and b('')or a.draft..(#a.draft<7 and'_'or''),444,30,true)for e=1,12 do
local r=({[10]=b('÷'),[11]='0',[12]='â€¹'})[e]or tostring(e)a.btn(8+(e-1)%3*157,292+B((e-1)/3)*88,150,80,r,function()
if e==10 then a.draft=''elseif e==12 then a.draft=a.draft:sub(1,-2)elseif#a.draft<7 then a.draft=a.draft..r end
end)end
a.btn(8,722,464,66,b('Ğ“'),a.go('new'))end
local function cP()local d=a.candidate or x.reroll()local al=x.freePoints(d)
a.header(b('Ğ“'))a.card(8,66,464,114)x.portrait(18,70,d,0.95)a.bold(130,74,d.name,336,22)a.text(130,104,(d.sex==1 and b('Ğœ.')or b('Ğ–.'))..' Â· '..a.years(d.age),210,18)a.btn(130,132,165,44,b('Ğ˜'),function()k.edit=d.name;k.lat=not a.ru;k.cap=true;a.screen='letter'end)
a.btn(300,132,164,44,b('ö'),a.go('face'))a.hit(12,68,112,108,a.go('face'),'face')a.btn(8,186,148,48,b('÷'),x.reroll)a.btn(160,186,148,48,b('À'),function()d.sex=3-d.sex;d.look=a.Face.random(d.sex);if not d.custom then x.rollName(d)end end)
a.btn(312,186,78,48,b('-1 '),function()d.age=D(d.age-1,18,65)end)a.btn(394,186,78,48,b('+1 '),function()d.age=D(d.age+1,18,65)end)local dD=x.statNames()local bL=a.ru and{'ÑĞºĞ¾Ğ»ÑŒĞºĞ¾ Ğ¼Ğ¾Ğ¶Ğ½Ğ¾ ÑƒĞ½ĞµÑÑ‚Ğ¸','Ğ±Ğ¾Ğ´Ñ€Ğ¾ÑÑ‚ÑŒ Ğ² Ğ¿ÑƒÑ‚Ğ¸ Ğ¸ Ğ½Ğ° ÑĞ¼ĞµĞ½Ğµ','Ñ€ĞµĞ¼ĞµÑĞ»Ğ¾ Ğ¸ Ğ²Ğ¾Ğ¶Ğ´ĞµĞ½Ğ¸Ğµ','ÑƒÑ‡Ñ‘Ğ±Ğ° Ğ¸ ĞºĞ¾Ğ½Ñ‚Ğ¾Ñ€Ñ‹','Ğ»ÑĞ´Ğ¸, Ñ‚Ğ¾Ñ€Ğ³Ğ¾Ğ²Ğ»Ñ, Ğ²Ñ‹Ğ±Ğ¾Ñ€Ñ‹','Ğ¿Ğ¾Ğ¸ÑĞº Ğ¸ ÑƒĞ´Ğ°Ñ‡Ğ°'}
or{'how much you can carry','energy on the road, at work','crafts and driving','study and offices','people, trade, elections','searching and luck'}for n=1,6 do
local c=246+(n-1)*66
a.bold(14,c+6,dD[n],172,20)a.bold(186,c+5,tostring(d.stats[n]),34,22)
a.text(14,c+32,bL[n],208,16)a.btn(224,c,60,56,'-',function()d.stats[n]=I(1,d.stats[n]-1)end)for e=1,9 do local g=278+e*13;if e<=d.stats[n]then a.ink(g,c+18,9,20)else a.box(g,c+18,9,20)end end
a.btn(410,c,60,56,'+',function()if al<=0 then a.err=b('÷uYÈ ñVWU[C-O.')
elseif d.stats[n]<9 then d.stats[n]=d.stats[n]+1 end
end)end
a.bold(12,650,b('÷uYÈ ñV[')..al,456,21,true)a.text(12,680,b('K1sE9FÍE33 ñíptI×D'),456,16,true)
a.btn(8,722,148,66,b('ù'),function()a.candidate=nil;a.screen='pick'end)a.btn(164,722,308,66,b('÷JOIG'),function()if al>0 and not d.warned then d.warned=true;a.err=b('úDMÄIuYÈCñçHùSCÿÁ JFwòìä].');return end
local aD=y.saveHeroTemplate(d,a.Face.of(d))if aD then a.Guide.hid=aD;a.candidate=nil;a.screen='pick'end
end)end
function k.createLife()local d=a.candidate or x.reroll()local K=B(a.now())o.resetState()a.seed=tonumber(a.draft)or(1+(K*7+74219)%999983)
if a.seed==0 then a.seed=1 end
a.hr=1+(a.seed*31+K)%99991
a.profile=a.mode or 1;a.chance=a.pendingChance or 6
a.nations=a.nn or 2;a.density=a.nd or 5
a.base=a.start or 1932;a.year=a.base;a.date(7);a.day=1;a.hour,a.minute=8,0;a.elapsed=0
a.atlasMode,a.debug,a.boat,a.car=false,false,false,false
a.logbook,a.logPages,a.pressPages={},0,0
a.gv=2
k.arch,k.walkMsg={},nil
y.newGame()a.inGame=true
i.resize(a.pending or 1)i.gen()x.spawn(d)a.candidate=nil
i.updateRoutes()a.nav,a.savedDay,a.saveTaps={},0,0
a.dirty=true
a.open('place',1)y.saveSlot(0,true)
if a.Story and a.Story.pending then a.screen='story'end
end
local function bU()k.createLife()if a.Past and#a.Past.before>1 then a.open('life',2)end
end
function k.startLife()local F=y.loadIndex()local r=F.slots[0]if r then
a.confirm(b('ùÊVõ ?'),r.heroName..', '..r.dateStr..b('[ÑBIK ÎJOAAzj@@HĞ§uiÜåÁFjSC ÕR û÷JOü.'),bU,b('ùÊVõ'))
else bU()end
end
local function cY()a.header(b('Ğ˜ '))a.card(10,74,460,66)a.bold(18,94,k.edit..'_',444,24,true)local ao=k.lat and'abcdefghijklmnopqrstuvwxyz'or'Ğ°Ğ±Ğ²Ğ³Ğ´ĞµÑ‘Ğ¶Ğ·Ğ¸Ğ¹ĞºĞ»Ğ¼Ğ½Ğ¾Ğ¿Ñ€ÑÑ‚ÑƒÑ„Ñ…Ñ†Ñ‡ÑˆÑ‰ÑŠÑ‹ÑŒÑÑÑ'local dQ=k.lat and'ABCDEFGHIJKLMNOPQRSTUVWXYZ'or'ĞĞ‘Ğ’Ğ“Ğ”Ğ•ĞĞ–Ğ—Ğ˜Ğ™ĞšĞ›ĞœĞĞĞŸĞ Ğ¡Ğ¢Ğ£Ğ¤Ğ¥Ğ¦Ğ§Ğ¨Ğ©ĞªĞ«Ğ¬Ğ­Ğ®Ğ¯'
local bS=k.cap and dQ or ao
local bG=k.lat and 1 or 2
local function bh(az)local N,by=k.edit:gsub('[^\128-\191]','')if by<24 then k.edit=k.edit..az;k.cap=(az==' 'or az=='-')end
end
for j=1,#bS/bG do
local az=bS:sub(1+(j-1)*bG,j*bG)a.btn(6+((j-1)%7)*67,156+B((j-1)/7)*68,66,66,az,function()bh(az)end)
end
a.btn(8,510,102,60,k.lat and'ĞĞ‘Ğ’'or'ABC',function()k.lat=not k.lat end)a.btn(114,510,96,60,k.cap and'abc'or'ABC',function()k.cap=not k.cap end)a.btn(214,510,168,60,b('À'),function()bh(' ')end)a.btn(386,510,86,60,'-',function()bh('-')end)
a.btn(8,576,224,60,b('ú'),function()k.edit='';k.cap=true end)a.btn(238,576,234,60,b('Ğ£'),function()k.edit=k.edit:gsub('[^\128-\191][\128-\191]*$','')end)a.btn(8,646,168,68,b('ú'),a.go('creator'))a.btn(182,646,290,68,b('Ğ“'),function()
local r=k.edit:match('^%s*(.-)%s*$')if r~=''and a.candidate then a.candidate.name=r;a.candidate.custom=true end
a.screen='creator'end)end
local function b1()local aM=(a.screen=='world')i.prepare()i.showmap(aM)k.topBar(true)local bf=a.ink
local dB={
{function(g,c)a.pic('flag',g,c)end,a.go('spots'),b('Ğœ ')},{function(g,c)a.pic('layers',g,c)end,a.go('layers'),b('÷ ')},{function(g,c)bf(g-10,c-1,21,3);bf(g-1,c-10,3,21)end,function()if aM then a.screen='map';return end
local s=i.S(a.sel)if s and not i.Cities()[s].ghost and a.Town then a.Town.show(s);a.Town.back='map'else a.err=b('Ğ‘ÌCÓßEîBANO:&]MB]SCpYó  O.')end
end,b('Ğ‘')},
{function(g,c)bf(g-10,c-1,21,3)end,a.go('world'),b('ş')},{function(g,c)a.pic('aim',g,c)end,function()a.sel=a.hero;a.center=a.hero;a.layerKey=nil;a.screen='map'end,b('ı ')}}for e,w in ipairs(dB)do
local c=327+49*(e-1)a.cut(422,c,52,45);a.card(422,c,51,44);a.hit(422,c,51,44,w[2],w[3])
w[1](448,c+22)end
a.cut(0,576,480,128);a.card(7,580,466,118)if i.drawMiniIcon then i.drawMiniIcon(a.sel,38,636)end
a.line(68,590,68,688)local h=i.city(a.sel)local s=i.S(a.sel)a.bold(78,588,h and i.title(h)or i.name(a.sel),222,22)local L=h and s and T.publicSummary(s)or nil
a.text(78,620,L and(L.popStr..' Â· '..L.econTag)or i.temp(a.sel),222,17)local aS=i.routeSteps(a.sel)local bk=(L and L.badge and L.badge~='')and(' Â· '..(L.badge:match('^[^Â·]+ Â·[^Â·]+')or L.badge):gsub(' $',''))or''a.text(78,652,a.sel==a.hero and(b('ö ')..bk)
or(aS and aS>0)and(b(' ')..math.ceil((i.routeCost(a.sel)or 5)/5)..b(' ')..bk)or(b('  ')..bk),222,16)if a.sel==a.hero then
a.btn(306,586,160,104,U()and b('öæî')or b('À'),function()a.open('place',1)end)
else
a.btn(306,586,160,50,h and b('úæî')or b('ú'),a.go('inspect'))a.btn(306,640,160,50,b('Ğœ'),a.go('trip'))end
k.dock()end
local function cq(s,c,f)local M=T.cityScale(i.Cities()[s])for n,t in ipairs(M)do
a.bold(14,c+5,t[2],170,19)for e=1,10 do
local g=188+(e-1)*20
if e<=t[3]then a.ink(g,c+8,16,14)else a.box(g,c+8,16,14)end
end
a.bold(394,c+4,tostring(t[3]),40,21,true)a.bold(446,c+12,'â€º',22,26)a.text(14,c+31,t[4],424,17)a.line(14,c+f-1,466,c+f-1)a.hit(0,c,480,f,function()k.scaleCid,k.scaleIdx=s,n;a.screen='city_item'end,t[2])
c=c+f
end
return c
end
local function cN()local s=k.scaleCid or U()or 1
local h=i.Cities()[s]local M=T.cityScale(h)local t=M[D(k.scaleIdx or 1,1,I(1,#M))]if not t then cd();return end
a.header(t[2],i.title(h))for e=1,10 do
local g=16+(e-1)*37
if e<=t[3]then a.ink(g,84,31,30)else a.box(g,84,31,30)end
end
a.bold(390,84,t[3]..'/10',80,26,true)local c=a.wrap(t[4],134,444,30)+10
a.bold(16,c,b('À '),448,19)c=a.wrap(t[5],c+28,444,27)+14
a.bold(16,c,b('Ğ§ÆÑÆ]KRf'),448,19)
c=a.wrap(t[6],c+28,444,27)+14
local a2=U()and h.cells[1]and i.city(a.hero)if a2 and U()~=s and a2.d then
local G=T.cityScale(a2)[k.scaleIdx]if G then
a.text(16,c,b('ş&JOF')..i.title(a2)..': '..G[3]..'/10',448,19)
c=c+36
end
end
if U()==s then
for N,m in ipairs(t[7]or{})do
if o.screens[m[2]]then
a.btn(8,c,464,62,m[1],function()a.open(m[2],m[3]or 1)end)c=c+70
end
end
end
a.btn(8,620,228,58,'â€¹ '..(M[(k.scaleIdx-2)%#M+1][2]),function()k.scaleIdx=(k.scaleIdx-2)%#M+1 end)
a.btn(244,620,228,58,M[k.scaleIdx%#M+1][2]..' â€º',function()k.scaleIdx=k.scaleIdx%#M+1 end)a.bottom(function()if U()==s then a.open('place',2)else a.screen='inspect'end end)end
local function cW()local n=a.sel;local h=i.city(n);local s=i.S(n)
a.header(h and i.title(h)or i.name(n),i.title(i.country(n))..' Â· '..i.temp(n))if h and s then
local L=T.publicSummary(s)if h.ghost then
a.wrap(table.concat(L.lines,' '),84,444,27)elseif L.lvl>=1 then
cq(s,68,59)a.text(16,546,(L.lvl>=2 and''or b('ÀEUËäËH'))..L.popStr..' Â· '..((h.now or 0)>0 and i.product(h,1)or b('ÛAAÑ„N')),448,17)
else
a.wrap(b('úæîCLAOÍEÉte[MFAUiEÁWC.'),84,444,28)a.wrap(L.lines[2]..' '..L.lines[4],200,444,27)end
if a.sel~=a.hero then
a.btn(8,590,228,62,b('À'),a.go('trip'))a.btn(244,590,228,62,b('Ğ‘'),function()a.open('transit',1)end)end
else
local aT=i.W(n)local c=a.wrap((aT==0 and b('ú ')or aT and b('ú')or(i.terrain(n)..', '..i.cover(n)))..'. '..i.climate(n)..'.',84,444,28)+14
local aM=a.Great and a.Great.note(n);if aM then c=a.wrap(aM,c,444,27)+10 end
if aT and i.routeSteps(n)then a.wrap(b('ÀIõBt[EFEÜ ^Ap×+YHĞ›ÁsNKßE *FBeÊpÁWQ[SCENÍBfU.'),c,444,27)
elseif aT==0 then a.wrap(b('÷XÁ]RYBEhyìHÀZWCŞAAÛNIÉJSHÀNJdêÓpYFGYZ ÚB^AËXÁZFwòîsÜPñÓQ.'),c,444,27)
elseif aT then a.wrap(b('Àw]RYHÀZWCŞ[uYSCNÍZFÿSCÜ ^AYÕHö&^È+* NEjNjUFAàB*B*ë'),c,444,27)
else a.wrap(b('Ğ—wIOÆÉÁHĞœêÓŞA]×I^AJåÛN.'),c,444,27)end
if a.sel~=a.hero and i.routeSteps(a.sel)then a.btn(8,590,464,62,i.W(n)and b('úJSÒ&õØ')or b('À õ'),a.go('trip'))end
end
a.bottom(a.go('map'))end
local function da()local d=a.person;local s=U();local h=i.city(a.hero)if not s or not h or h.ghost then cd();return end
local al=a.Week.minutesLeft()a.header(b('À'),i.title(h)..b(' Â·&uYÓ')..B(al/60)..b('  ')..al%60 ..b(' '))
a.wrap(k.walkMsg or b('ıBjÏ? öÁ wIDKrO[àByEySÒFÜôUdßEP.'),76,444,26,4)local function _(dp,bl,bs,ad)return function()
if bs>0 and d.energy<bs+5 then a.err=b('ùCPzYGDHöSw.');return end
if d.cash<bl then a.err=b('ù ')..a.dollars(bl)..'.';return end
if not a.Week.spend(dp)then return end
o.tx(function()d.cash=d.cash-bl;d.energy=I(0,d.energy-bs);ad()end)
end
end
local function at(df,ds,dE)d.satiety=D(d.satiety+df,0,100);d.mood=D((d.mood or 60)+ds,0,100);d.stress=D((d.stress or 0)+dE,0,100)end
local M={}local function Y(dL,dF,ad)M[#M+1]={dL,dF,ad}end
Y(b('ú~UdAŞtIÔwç'),b('1  Ç]UCø@WB^ÁäJ~'),_(60,0,4,function()
at(0,3,0)local a7=a.Items and a.Items.weeklyRoomRent(h)or 8
T.record(s,'rent','$'..a7..b('/'),b(''),true)local dS=P((aw.meanWeeklyWage(h)or 20)*(aw.econState(h).mult or 1))local cf=(h.now>0 and(i.product(h,1)..', ')or'')..b(' $')..dS..b('RW=Qõ')
T.record(s,'jobs',cf,b('ÑŠ'),true)k.walkMsg=b('ıZP&ØõKE$')..a7..b('RW=QõHùBÎCuÑŠO[')..cf..b('HÙÄÓsO.')
end))Y(b('Ğ fŞåŞê'),b('30 ó Ç]ZDEAVÜ'),_(30,0,2,function()local a6=a.Social and a.Social.townPeople(s)or{}local O=a6[(B((a.hour or 8)*2+(a.minute or 0)/30)+(a.elapsed or 0))%I(1,#a6)+1]
local av=O and O.name or aw.mayor({originId=s*7+a.day%5})if O then a.Social.bond(O,5)else T.addContact(av,b(''),s,0)end
local aB=a.Events and a.Events.here(s)[1]local b_=h.services and h.services[3]and h.services[3].open>0 and b('ßOøBJ~UFoÁ K$6')or b('ßOøWUFSdÖK&Î=')
T.record(s,'clinic',b_,av,false)local cl=a.Events and a.Events.news
k.walkMsg=av..': Â«'..(aB and(a.Events.title(aB)..b('HĞ•ÿÁW=QI')..aB.left..b('. '))or cl and(b('÷? ')..cl..'. ')or'')..b('ĞœÑ   ')..aw.mayor(h)..b(',  ')..b_..'Â».'
end))Y(b('÷'),b('45 , $2 Â·  +42'),_(45,2,0,function()at(42,5,0);k.walkMsg=b('Ğ“h&äH÷MEë')end))Y(b('À ^A]N]'),b('1  Â·  -10'),_(60,0,0,function()at(-2,6,-10);k.walkMsg=b('Ğ§fğÖ&çHĞ“XVB].')end))
Y(b('Ğ‘'),b('1  30 óF$4 Â·WNi-18Fõ'),_(90,4,0,function()at(12,10,-18)local O=a.Social and a.Social.townPeople(s)[4]if O then a.Social.bond(O,4)end
k.walkMsg=O and(b('Ğ—BD+JVh^Ä[')..O.name..'.')or b('Ğ¨eFFOÆOÕBÉS.')
end))if h.class>=2 then
Y(b('Ğ '),b('1  30 , $9 Â·  +65, '),_(90,9,0,function()at(65,16,-14)if a.Politics and d.dineDay~=a.elapsed then a.Politics.addFame(s,2);d.dineDay=a.elapsed end
k.walkMsg=b('Ğ‘Q&PNFdTHöf jLOÌ.')end))end
if not(a.Jobs and a.Jobs.current)then
Y(b('ÀYÁÿ][ÃSFeSFP'),b('4 FYGDI-24 Ç$3FJRs@'),function()
if d.oddDay==a.elapsed then a.err=b('÷ÍYRiéCLJ~M.');return end
_(240,0,24,function()d.oddDay=a.elapsed;d.cash=d.cash+3;at(-12,-2,3);x.gainCraft(d,4,1)k.walkMsg=b('Ğ§UCfBpeHÙP^AJ[$3.')
end)()end)elseif h.services and h.services[1]and h.services[1].open>0 then
Y(b('Ğ§'),b('2  Â·  -6, Á +1'),_(120,0,4,function()at(-4,3,-6)if d.readDay~=a.elapsed then d.readDay=a.elapsed;x.gainCraft(d,11,1);a.Odds.read(1);a.Odds.grow(4,2)end
k.walkMsg=b('Ğ¢]FËFXDdO.')end))end
if a.Scene then Y(b('ÀYJ~ç'),b('ÎípÍYFçFÖy]dJ~'),a.go('gigs'))end
for e,t in ipairs(M)do
local c=184+(e-1)*63
a.card(8,c,464,58,t[3])a.bold(18,c+6,t[1],440,20)a.text(18,c+32,t[2],440,17)end
a.bottom(a.go('place'))end
local function cI(d)a.bold(16,88,i.name(a.hero),448,24)local aW=a.Week
a.text(16,122,b('öÉîBÇ')..i.temp(a.hero),448,18)
local h=i.city(a.hero)if h and h.ghost then a.text(16,148,b('Ğ“î jG@HùAÛ×FAõ.'),448,17)end
a.btn(8,184,464,68,b('À: 2 ,  +')..(o.cfg.napEnergy or 12),function()
if d.napDay==a.elapsed then a.err=b('ö*+oM B@I^WCoSHÀhBeP.');return end
if not aW.spend(120)then return end
d.napDay=a.elapsed;d.energy=D(d.energy+(o.cfg.napEnergy or 12),0,100)
end)a.btn(8,260,464,68,d.tent and b('ùñÊÅMP')or b('ùñÊL ~áWZ'),function()aW.advanceTurn(1)end)a.btn(8,336,464,68,b('Ğ›VåLÕ'),function()a.open('transit',3)end)
if(d.rations or 0)>0 then
a.btn(8,412,464,68,b('÷ÑŠtIÁFÜMÎI')..d.rations,function()k.eatRation()end)end
local t,cx=x.illnessRisk(d,d.tent and'tent'or'open')a.wrap(b('Ğ Ä jXUIBe[')..B(t/10)..','..t%10 ..'%'..(#cx>0 and(' ('..table.concat(cx,', ')..')')or'')..'.',500,444,25)
end
function k.eatRation()local d=a.person
if(d.rations or 0)<1 then a.err=b('À .');return end
if d.satiety>=95 then a.err=b('ö .');return end
o.tx(function()d.rations=d.rations-1;d.satiety=D(d.satiety+40,0,100)end)
end
function k.takeMeds()local d=a.person
if(d.meds or 0)<1 then a.err=b('Ğ›TDWU.');return end
if(d.illness or 0)==0 then a.err=b('öi*ÔHĞ›TDEoYSdLë');return end
o.tx(function()d.meds=d.meds-1;d.illness=d.illness-1;x.heal(d,8)end)
a.err=d.illness==0 and b('öi*Ô.')or b('÷MEÍë')end
local function c4()k.topBar(false)local d=a.person
local s=U()local h=i.city(a.hero)if not h or h.ghost then cI(d);k.dock();return end
if a.Doom and a.Doom.door()then a.screen='scene';return end
T.onArrive(s)local L=T.publicSummary(s)local aB=a.Events and a.Events.here(s)[1]a.bold(16,84,i.title(h),448,24)a.text(16,118,L.popStr..' Â· '..L.econTag..' Â· '..i.temp(a.hero)..(aB and(' Â· '..a.Events.title(aB))or''),448,18)
a.tabs({b('ı'),b('úæî'),b('Ğ›õ'),b('À')},{[4]=function()a.Town.show(s)end})if a.filter==1 then
local j,aj,aJ=a.Jobs and a.Jobs.current,a.Items,a.Biz
local a7=aj and aj.weeklyRoomRent(h)or 8
local di=d.housing=='hotel'and b('ø')or d.housing=='relatives'and b('iÁC GÈ')or d.housing=='own'and b(' ')
or aj and aj.lease and('$'..aj.lease.weekly..b('RW=Qõ'))or(b('áAU! K$')..I(3,P(a7*0.65)))local dK={{b('À'),b('=F~Fõ'),a.go('go_walk')},a.Trip and a.Trip.cur and{b('ıZôGT'),b(' ')..a.Trip.cur.p..b('  ')..a.Trip.cur.n,'mission'}or{b('Ğ '),j and('$'..j.weeklyPay..b('RW=Qõ'))or b('qTA*Ø'),'jobs'},
{b('Ğ–Á'),di,'housing'},{b('Ğœ'),b('=FYØFOFLØç'),'shop'},{b('Ğ‘ø'),(d.illness or 0)>0 and b('ißÈ[jS')or b('Á  $6'),'clinic'},
{b('Ğ£Á'),a.EduLaw and a.EduLaw.course and b(' Á')or b('ÕiAZ'),'edu_law',1},{b('Ğ‘'),b('=SiAP'),'edu_law',2},{b('Ğ '),a.Politics and a.Politics.mayorCid==s and b('q TóU')or b('ÑäÔh'),'politics'},
{b('ö'),b('^UFLçF'),'transit',1},{b('÷Á '),aJ and#aJ.firms>0 and(b(' ')..a.dollars(aJ.firms[1].cash))or b('K~íEjY'),'business',aJ and#aJ.firms>0 and 1 or 2},
{b('ı'),b('DçFjFo'),'underworld',1},{b('Ğ“'),a.Press.fresh()and b('WZNF$1')or b('ZN Õ@'),function()a.Press.view=nil;a.open('press',1)end},
}local e=0
for N,bb in ipairs(dK)do
local ai=bb[3]if type(ai)=='function'or o.screens[ai]then
local g=8+e%2*234;local c=207+B(e/2)*82
e=e+1
a.card(g,c,230,76,type(ai)=='function'and ai or function()a.open(ai,bb[4]or 1)end)a.bold(g+12,c+12,bb[1],208,21)
a.text(g+12,c+44,bb[2],210,17)end
end
elseif a.filter==2 then
cq(s,207,61)else
local a6=a.Social and a.Social.townPeople(s)or{}for n,O in ipairs(a6)do
local c=208+(n-1)*82
a.card(8,c,464,76,function()a.Social.openTalk(O)end)a.Face.who(13,c+4,0.62,O)
a.bold(84,c+8,O.name,238,20)a.text(84,c+34,O.role..' Â· '..a.lower(O.place),356,17)a.box(330,c+14,90,12);a.ink(332,c+16,B(86*D(O.trust,0,100)/100),8)a.text(84,c+54,a.Social.friendTier(O.trust),290,16)a.bold(446,c+22,'â€º',22,28)end
a.btn(8,624,464,62,b('ĞœÑ: ')..aw.mayor(h),function()T.record(s,'mayor',aw.mayor(h),b('Á'),true)if o.screens.politics then a.screen='politics'end
end)end
k.dock()end
local function cU()k.topBar(false)
local d=a.person
x.portrait(404,80,d,0.62);a.hit(398,79,80,72,a.go('face'),'face')a.bold(16,84,d.name..', '..x.age(d),380,24)a.text(16,118,(d.illness or 0)>0 and x.illName(d.illness)or a.Past and a.Past.standing()or'',380,18)a.tabs({b('÷'),b('Ğ£'),b('÷'),b('÷')})
if a.filter==1 then
local j=a.Jobs and a.Jobs.current
local bz=a.Politics and a.Politics.mayorCid>0
local dt=bz and i.Cities()[a.Politics.mayorCid]local dh=d.housing=='hotel'and b('ÜOøFÛ@')or d.housing=='relatives'and b(' GÈFwPe')
or d.housing=='rent'and a.Items and a.Items.lease and((a.Items.lease.kind=='dorm'and b('ÿ, $')or b(', $'))..a.Items.lease.weekly..b('RW=Qõ'))or d.housing=='own'and b(' ')or d.tent and b('')or b(' ')
a.card(8,208,464,60,bz and a.go('politics')or function()a.open('jobs',1)end)a.text(18,216,b('Ğ '),100,17)a.bold(18,238,bz and(b('ĞœÑ, ')..i.title(dt)..', $'..a.Politics.mayorSalary())or j and((j.posTitle or d.jobTitle or'')..', $'..j.weeklyPay..b('RW=Qõ'))or b(' '),420,19)
a.bold(446,222,'â€º',22,28)a.card(8,276,464,60,function()if U()then a.screen='housing'else a.err=b('Ğ–^Á ÿKæîë')end end)a.text(18,284,b('Ğ–Á'),100,17)a.bold(18,306,dh,420,19)a.bold(446,290,'â€º',22,28)
a.bar(352,b('Ğ—  â€º'),d.health,100)a.hit(8,346,464,36,a.go('body'),b('Ğ—'))a.bar(386,b('Ğ‘'),d.energy,100)a.bar(420,b('÷'),d.satiety,100)a.bar(454,b('ù  â€º'),d.stress or 0,100)
a.hit(8,448,464,36,a.go('nerves'),b('ù'))a.bar(488,b('ù'),d.mood or 60,100)local q=a.Week and a.Week.diagnose(d)if q and q.btn then
a.wrap(q.body,524,444,22,4)a.btn(8,622,464,62,q.btn,q.act)else
a.wrap(b('öÁRÚ:WñÍä=BLáqõK]ÃÕ.'),530,444,25)
a.btn(8,622,464,62,b('ÀÛW=Q[rä='),a.go('week_plan'))end
elseif a.filter==2 then
local au={}for z=1,x.craftCount()do local A=x.craftLevel(d,z);if A>0 then au[#au+1]={z,A}end end
table.sort(au,function(g,c)if g[2]==c[2]then return g[1]<c[1]end;return g[2]>c[2]end)
local db=a.ru and{'Ğ³Ñ€Ğ°Ğ¼Ğ¾Ñ‚Ğ½Ğ¾ÑÑ‚ÑŒ','ÑˆĞºĞ¾Ğ»Ğ°','ÑƒÑ‡Ğ¸Ğ»Ğ¸Ñ‰Ğµ','ÑƒĞ½Ğ¸Ğ²ĞµÑ€ÑĞ¸Ñ‚ĞµÑ‚'}or{'literacy','school','college','university'}a.text(16,210,b('úJVO[')..db[d.edu or 1]..b(' Â·  ')..(d.weeksExp or 0)..b(' .'),448,18)
local c=240
if#au==0 then c=a.wrap(b('Ğ rÁQÚíUHúAJDKpJ~F DG (ĞœtEâ†’ Ğ›õ)äpÕ.'),244,444,26)+6 end
local m,w=a.pager(398,#au,3)for e=m,w do
local z,A=au[e][1],au[e][2]a.bold(16,c,x.craftName(z),250,19)a.text(270,c,x.craftRankTitle(A),110,17)a.bold(384,c,'+'..x.craftWageBonusPct(d,z)..'% $',88,18)a.box(16,c+27,448,12);a.ink(18,c+29,B(444*D(A,0,100)/100),8)c=c+50
end
local aR=x.statNames()
a.line(14,456,466,456)for n=1,6 do
local bc=462+(n-1)*32
a.text(16,bc,aR[n],176,19)for e=1,10 do local g=198+(e-1)*20;if e<=d.stats[n]then a.ink(g,bc+4,16,14)else a.box(g,bc+4,16,14)end end
a.bold(404,bc,tostring(d.stats[n]),60,20,true)end
a.btn(8,656,464,44,b('Ğ S[G@I')..a.Odds.level(),function()a.Odds.said=nil;a.open('train',1)end)
elseif a.filter==3 then
local aR=a.ru and{[0]='ĞšĞ°Ñ€Ğ¼Ğ°Ğ½Ñ‹','Ğ¡ÑƒĞ¼ĞºĞ° Ñ‡ĞµÑ€ĞµĞ· Ğ¿Ğ»ĞµÑ‡Ğ¾','Ğ“Ğ¾Ñ€Ğ¾Ğ´ÑĞºĞ¾Ğ¹ Ñ€Ğ°Ğ½ĞµÑ†','ĞŸĞ¾Ñ…Ğ¾Ğ´Ğ½Ñ‹Ğ¹ Ñ€ÑĞºĞ·Ğ°Ğº','Ğ­ĞºÑĞ¿ĞµĞ´Ğ¸Ñ†Ğ¸Ğ¾Ğ½Ğ½Ñ‹Ğ¹ Ñ€ÑĞºĞ·Ğ°Ğº'}or{[0]='Pockets','Shoulder bag','City pack','Hiking pack','Expedition pack'}a.bold(16,208,aR[d.bagType or 0],448,21)
a.bar(240,b('ö  ')..x.maxWeight(d)..b(' '),x.curWeight(d),I(1,x.maxWeight(d)))a.bar(270,b('úÑŠÁ  ')..x.maxVolume(d)..b(' '),x.curVolume(d),I(1,x.maxVolume(d)))local v={}if(d.rations or 0)>0 then v[#v+1]={b('ÀÁ Ã— ')..d.rations,b(' +40'),b('÷ÑŠ'),k.eatRation}end
if(d.meds or 0)>0 then v[#v+1]={b('Ğ› Ã— ')..d.meds,b('OzYÏ D@IXÖO'),b('À'),k.takeMeds}end
if d.tent then v[#v+1]={b('À'),b('   +48  +24')}end
local a_={}for aa,H in pairs(a.Items and a.Items.bag or{})do if H>0 and a.Items.def(aa)then a_[#a_+1]=aa end end
table.sort(a_)for N,aa in ipairs(a_)do
local q,H=a.Items.def(aa),a.Items.bag[aa]local ae,al=a.Goods and a.Goods.G[aa],a.Goods and a.Goods.w[aa]v[#v+1]={b(q[2],q[3])..(H>1 and(' Ã— '..H)or'')..(ae and ae.k~='now'and al and b(' Â·W=Q[')..al or''),a.Items.note(aa),ae and ae.k=='now'and b('À')or nil,function()a.Goods.use(aa)end}
end
local m,w=a.pager(644,#v,5)if#v==0 then a.text(16,316,b('ÀDHùéeCŞØÁÒR ].'),448,19)end
for e=m,w do
local l=v[e];local c=306+(e-m)*66
a.card(8,c,464,60)a.bold(18,c+7,l[1],l[3]and 310 or 440,19)
a.text(18,c+33,l[2],l[3]and 310 or 440,16)if l[3]then a.btn(338,c+6,128,48,l[3],l[4])end
end
else
local bg=a.Past
local c=a.wrap(x.bioLines(d)[1]..'. '..x.bioLines(d)[3]..'.',208,444,22,2)+4
local cu=bg.vetText(d)if cu then a.bold(16,c,cu,448,18);c=c+26 end
for N,cs in ipairs(a.Story.traitLines(d))do
if c<400 then a.bold(16,c,cs[1],448,18);c=a.wrap(cs[2],c+23,444,20,2)+4 end
end
a.line(14,c,466,c);c=c+8
for n=#bg.life,1,-1 do
local l=bg.life[n]if c>500 then break end
a.bold(16,c,tostring(l[2]),56,18)c=a.wrapAt(l[3],78,c,386,21,2)+6
end
a.btn(8,552,464,54,b('öÒ&BAYiE]M'),function()a.open('life',1)end)a.btn(8,612,228,54,b('Ğ˜DhdAøQ'),a.go('fate'))a.btn(244,612,228,54,b('Ğ¥'),function()a.open('journal',1)end)
end
k.dock()end
local function cQ()k.topBar(false)local d=a.person
a.bold(16,84,b('ş'),220,24)a.bold(240,84,a.dollars(d.cash),224,24)local ak={}o.emit('deal_cards',ak)local m,w=a.pager(644,#ak,7)for e=m,w do
local c=124+(e-m)*73
a.card(8,c,464,67,ak[e][2])local N,by=ak[e][1]:gsub('[^\128-\191]','')if by>40 then a.wrap(ak[e][1],c+10,416,22,2)else a.text(20,c+21,ak[e][1],416,20)end
a.bold(446,c+18,'â€º',22,28)end
k.dock()end
local be={rent={'ı'},jobs={'Ğ '},clinic={'Ğ‘ø'},edu={'Ğ£Á'},mayor={'ĞœÑ'},price={'Ğ¦'}}
local function dc(e)if be[e]then return b(be[e][1],be[e][2])end
local aa=tonumber(tostring(e):match('^item_(%d+)$'))local q=aa and a.Items and a.Items.def(aa)return q and b(q[2],q[3])or tostring(e)end
local function dn(u)local bV,bC=a.logbook or{},y.pageSize
local bA=(a.logPages or 0)*bC
local ae=bA+#bV-u+1
if ae>bA then return bV[ae-bA]end
local a4=B((ae-1)/bC)+1
if k.arch.n~=a4 or k.arch.g~=a.gid then k.arch={n=a4,g=a.gid,e=y.readArchivePage('lg',a4)}end
return k.arch.e[ae-(a4-1)*bC]or'â€”'end
local function cX()
k.topBar(false)a.bold(16,84,b('ş'),448,24)a.tabs({b('Ğ¥'),b('úæî'),b('Ğ—'),b('Ğ“')})if a.filter==1 then
local cr=(a.logPages or 0)*y.pageSize+#(a.logbook or{})
local m,w=a.pager(646,cr,4)if cr==0 then a.text(16,230,b('ÀãBOÍEÉ^Î.'),448,20)end
for e=m,w do
local c=210+(e-m)*108
local l=dn(e)local dV,bL=l:match('^(.-) Â· (.*)$')a.text(16,c,dV or'',440,16)
a.wrap(bL or l,c+22,444,23,3)a.line(14,c+99,466,c+99)end
elseif a.filter==2 then
local s=i.S(a.sel)or U()local bW=s and T.ensureCity(s)or{}a.bold(16,210,s and i.title(i.Cities()[s])or i.shortPlace(a.sel),448,21)local am={}for e in pairs(bW)do am[#am+1]=tostring(e)end
table.sort(am)local m,w=a.pager(646,#am,5)for e=m,w do
local S=bW[am[e]]local c=242+(e-m)*80
local bR=(a.elapsed or 0)-(S.obsDay or 0)a.card(8,c,464,74)a.bold(18,c+8,dc(am[e])..': '..S.val,440,19)a.text(18,c+42,S.src..' Â· '..(bR<=0 and b('')or bR..b('sH]j'))..(T.isStale(S,am[e]=='jobs'and'vacancy'or'price')and b('FàEOÒ')or''),440,17)
end
if#am==0 then a.wrap(b('Ğ¢ñÈ&=OWUHÀGwIAŞSCÔwçFJŞSCõ+^AÕSCU.'),250,444,26)end
elseif a.filter==4 then
local aE=a.Press.issues
if#aE==0 then a.wrap(b('öiÿÁWCLÕMAUH÷WZNRYKJR wø[ûĞœtEâ†’ Ğ“Uü.'),230,444,26)end
for n=#aE,1,-1 do
local c=210+(#aE-n)*72
a.card(8,c,464,66,function()a.Press.view=aE[n].n;a.open('press',1)end)
a.bold(18,c+8,a.Press.monthName(aE[n].n),440,19)a.text(18,c+37,a.Press.headline(aE[n]),440,17)end
else
local v={}for N,z in ipairs(T.contacts)do v[#v+1]=z end
table.sort(v,function(g,c)if g.trust==c.trust then return g.id<c.id end;return g.trust>c.trust end)
local m,w=a.pager(646,#v,5)if#v==0 then a.wrap(b('Ğ—]ZÚíUHÙOC ûĞœtEâ†’ Ğ›õü.'),230,444,26)end
for e=m,w do
local z=v[e];local c=210+(e-m)*86
local h=i.Cities()[z.cid]a.card(8,c,464,80)
a.Face.who(13,c+5,0.62,z)a.bold(84,c+8,z.name,240,20)a.text(84,c+34,z.role..' Â· '..(h and i.title(h)or'?'),376,17)a.text(84,c+56,(a.Social and a.Social.friendTier(z.trust)or'')..' Â· '..z.trust..'/100',440,16)a.box(330,c+14,130,12);a.ink(332,c+16,B(126*D(z.trust,0,100)/100),8)
end
end
k.dock()end
function k.walkTo(ai)local ag,G=a.Way.start('foot',ai);if not ag and G then a.err=G end;return ag end
local function c9()local d=a.person
a.header(i.shortPlace(a.hero)..' â†’ '..i.shortPlace(a.sel))local aS,bY=i.routeSteps(a.sel),i.routeCost(a.sel)
if a.sel==a.hero then a.wrap(b('öiéCw.'),90,444,28);a.bottom(a.go('map'));return end
local c=80
if aS then
local ce=math.ceil(bY/5)local br=x.stepEnergy(d,bY)local b7=I(0,d.energy-o.cfg.energyStop)local a3=I(B(I(0,(a.hour or 8)+ce-22)/14+0.99),br>b7 and 1+B((br-b7)/60)or 0)
a.bold(16,c,b('À ')..ce..b(' ')..(a3>0 and(b(' Â·WñÁ×[')..a3)or''),448,24)a.text(16,c+36,b('Ğ£ÁKYGD[')..br..b('  ')..d.energy..b(' Â· : ')..(d.rations or 0),448,18)
c=c+70
if a3>0 then
c=a.wrap(d.tent and b('ùñÊoÁÒRÅMPë')or b('ùñÊoÁdL ~áWZ[XYeFAÍEjXUHÀMPí^ALí]Áë'),c,444,25)+6
if(d.rations or 0)<a3 then c=a.wrap(b('ÀV @FrWñ.'),c,444,25)+6 end
end
else
c=a.wrap(b('ÀZ&õBÉ[zYHùépYTFÜFLÖ ^AËXÁ.'),c,444,27)+10
end
local aj=a.Items
if aj and aj.lease and i.S(a.sel)~=aj.lease.cid then
c=a.wrap(b('÷ ^R&ÑŠ=U[BŞSCAoÁdJSPÒ.'),c,444,25)+6
end
c=I(c+8,330)if aS then
a.btn(8,c,464,72,b('Ğ˜ '),function()local ai=a.sel
local b9=function()k.walkTo(ai)end
if a.Jobs and a.Jobs.guardLeaveTown then a.Jobs.guardLeaveTown(ai,b9)else b9()end
end)c=c+80
end
if a.Transit and a.Transit.tripOptions and a.Transit.tripOptions(c-8)then c=c+70 end
if o.screens.transit then
if U()and i.S(a.sel)then a.btn(8,c,228,62,b('Ğ‘'),function()a.open('transit',1)end)end
a.btn(U()and i.S(a.sel)and 244 or 8,c,U()and i.S(a.sel)and 228 or 464,62,b('À'),function()a.open('transit',3)end)
end
a.bottom(a.go('map'))end
local function c_()a.header(b('Ğ§ÆLTÊpT'))local aR=a.ru and{'Ğ“Ğ¾Ñ€Ğ¾Ğ´Ğ° Ğ¸ Ğ´ĞµÑ€ĞµĞ²Ğ½Ğ¸','Ğ”Ğ¾Ñ€Ğ¾Ğ³Ğ¸ Ğ¸ Ğ¼Ğ¾ÑÑ‚Ñ‹','Ğ–ĞµĞ»ĞµĞ·Ğ½Ñ‹Ğµ Ğ´Ğ¾Ñ€Ğ¾Ğ³Ğ¸','Ğ ĞµÑÑƒÑ€ÑÑ‹','Ğ ĞµĞ»ÑŒĞµÑ„ Ğ¸ Ğ»ĞµÑ','Ğ¢ĞµĞ¼Ğ¿ĞµÑ€Ğ°Ñ‚ÑƒÑ€Ğ°','ĞĞ¾Ğ¼ĞµÑ€Ğ° Ğ´Ğ¾Ñ€Ğ¾Ğ³'}or{'Settlements','Roads and bridges','Railways','Resources','Hills and forest','Temperature','Road numbers'}
for e=1,7 do
a.btn(8,74+(e-1)*68,464,62,(a.on[e]and'â—  'or'â—‹  ')..aR[e],function()a.on[e]=not a.on[e];a.layerKey=nil end)end
a.btn(8,556,464,62,(a.mapLite and'â—  'or'â—‹  ')..b('ÀGDdTB(DèCoUÒ)'),function()a.mapLite=not a.mapLite;a.layerKey=nil;y.saveIndex()end)
a.bottom(a.go('map'))end
local function c6()a.header(a.debug and b('ıM@ØI(~ÛT)')or b('ÀàYBEwøË'),i.shortPlace(a.sel)..' Â· '..a.stamp(0))local bZ=a.current()local cy=(i.Z(a.sel)==3 and i.O(a.sel)>=55)and 4 or i.Z(a.sel)
for j,dq in ipairs(a.calendar())do
local g=8+(j-1)%3*155;local c=80+B((j-1)/3)*118
local f=a.heat(a.sel)-a.temps[cy][bZ]+a.temps[cy][j]a.btn(g,c,152,110,nil,a.debug and function()a.date(j);i.updateRoutes();a.screen='map'end or nil)a.text(g+4,c+18,dq,144,19,true)
a.bold(g+4,c+52,(f>0 and'+'or'')..f..'Â°',144,25,true)if j==bZ then a.ink(g+16,c+94,120,7)end
end
a.wrap(b('ö *äÃs*B~OzßC^FBeÁípÌøCfë'),570,444,25)
if a.playing()and not a.debug then a.btn(8,630,228,54,b('ÀGåwø'),function()k.live(30)end);a.btn(244,630,228,54,b('ÀÛW=Q'),a.go('week_plan'))end
a.bottom(a.go('map'))end
local function c0()a.header(b('Ğœõ'))
local M={{b('÷'),a.go('slots')},{b('ĞœiAŞSCO'),function()a.open('roster',2)end},{b('Ğ‘ãVCeç'),a.go('keys')},{b('ı '),function()a.Guide.topic=nil;a.screen='help'end},
{b('ù'),a.go('settings')},{b('ù '),function()a.Guide.newGame()end},{b('ö  '),function()if a.playing()then y.saveSlot(0,true)end;a.home()end},{b('ö  '),a.quit},
}for n,t in ipairs(M)do a.btn(8,72+(n-1)*66,464,59,t[1],t[2])end
a.text(16,606,'Life17 '..o.ver..b(' Â·  #')..a.seed,448,18,true)a.bottom(a.go('map'))end
local function c7()a.header(b('ù'))local function a9()y.saveIndex()end
a.btn(8,80,464,70,b('Ğ¯: '),a.otherLang)a.btn(8,160,464,70,b('Ğ‘ãVCeç[ÆQõ'),a.go('keys'))a.btn(8,240,464,70,b('ı: ')..(a.mapLite and b('ŞDFDJ')or b('')),function()a.mapLite=not a.mapLite;a.layerKey=nil;a9()end)
a.btn(8,320,464,70,b('÷udJ[')..(a.noEvents and b('õ')or b('õ')),function()a.noEvents=not a.noEvents end)a.btn(8,420,464,60,b('÷ÜOCŞJ'),a.go('diagnostics'))a.btn(8,490,464,60,b('ú: ')..(a.debug and b('õ')or b('õ')),function()a.debug=not a.debug;a.layerKey=nil end)
a.bottom(a.go('menu'))end
local function cR()a.header(b('÷ÜOCŞJ'))local aQ=a.mem()local M={{'Lua',tostring(_VERSION)},{b('ö'),o.ver},{b('À'),aQ and(B(aQ)..' KB')or'â€”'},
{b('À, '),a.highGC and(B(a.highGC)..' KB')or'â€”'},{b('Ğ§O+AjÄ'),y.ioReads..' / '..y.ioWrites},{b('Ğ N&JO'),y.lastSaveBytes..' B'},{b('Ğœ'),'#'..a.seed..', '..(a.totalHex or 0)},
}for n,t in ipairs(M)do
local c=80+(n-1)*52
a.text(16,c,t[1],260,20);a.bold(280,c,t[2],184,20)a.line(14,c+40,466,c+40)end
a.btn(8,470,464,62,b('úuYåËİ'),function()if ctx and ctx.gc then pcall(function()ctx.gc:collect()end)end
end)a.bottom(a.go(a.playing()and'settings'or'start'))end
o.reg('ui_shell',{drawFallback=b2,dock=k.dock,startLife=k.startLife,createLife=k.createLife,screens={start=b2,import11=cV,slots=c8,roster=c5,bio=cM,
new=c1,code=cO,creator=cP,letter=cY,map=b1,world=b1,place=c4,go_walk=da,city_item=cN,hero=cU,deals=cQ,journal=cX,
trip=c9,inspect=cW,layers=c_,season=c6,menu=c0,settings=c7,diagnostics=cR,}})
end
do
local a=o.V
local B,ah,I,D=o.math.fl,o.math.min,o.math.max,o.math.clamp
local b=a.L
local i,x,y=a.World,a.Hero,a.Store
local function E(A)return b(A[1],A[2])end
local C={topic=nil}a.Guide=C
local bO={{{'ù,  '},{'Ğ‘Ö áAeIØÁK24ğYGDFB@B~Oz40HıZPB^AuÿS[ûĞœtüFûĞ–^Áü.'},function(d)return d.housing~='none'end,'housing'},
{{'ù '},{'ûĞœtüFûĞ ~üHĞ‘NSCõõÚYÿõ[KA]Ô ~GõK=õÿõ.'},function()return a.Jobs.current~=nil or a.Biz and#a.Biz.firms>0 or a.Politics.mayorCid>0 end,'jobs'},
{{'şêåELç'},{'ùSCûù=QüRïHÀPKEL=QOTF=BA^Á&Ò&Ë.'},function(d)return(d.weeksExp or 0)>=1 end,nil},
{{'úêå$50'},{'Ğ­ÆjfWBXÖHöJ DKK$6FŞÿ@]W=Qd*ë'},function(d)return d.cash>=50 end,nil},{{'öSd^AÔJDA rw'},{'öNdX[ûĞœtüFûĞ£ÁüHùÔ JDÁKAËFpT&@ë'},function(d)return(d.edu or 1)>=2 or a.EduLaw.course~=nil end,'edu_law'},
{{'À]ZSÒ& õ'},{'ûĞœtüFûĞ›õüHşÃdLTKJ~FLàK@ËFŞXÎõKBf.'},function()return#a.Know.contacts>=2 end,'place'},
{{'öJFJAÍES'},{'÷×+ZFjYFrFwEÑJF*HĞ¦QAK ûşQü.'},function(d)return d.housing=='own'or a.Biz and#a.Biz.firms>0 or a.Family and a.Family.p~=nil or a.Politics.mayorCid>0 end,'goals'},
}function C.nextStep()for e,r in ipairs(bO)do if not r[3](a.person)then return e,r end end end
local aV={{{'÷ ÍE]P'},{'AAÆéCQe'}},{{'Ğ§ÆpÑJ'},{'DGíïFôQ'},{
{'öNdDGT:RrF@F*C(Ğ—)FYGDI(Ğ‘Y)FÜI(÷)FNi(ùN)HÀNÔCArğßFr HùNÔWu*.'},
{'öOÅİIÛãHûıìü[ÕBHûĞœtü:RÁFÆêÓQÊæîHûĞ“Gü[*FOFTHûşQü:RÁWPHûşOü[ÆéC.'},
{'Ğ ZsCeArO[ûş@üäûù=QüHúAtILApTZ ÑJë'},{'÷Gí V&u&JB~áqUÒH÷QíBïRJÿz]j.'}}},
{{'ı Á '},{'@F=QF@Fy'},{{'ıCQEjOzf[ŞTFJFÁHıàBfiy^ÄF]SCûş@ü[G+~J~z@FLtFLKAŞÁdjBRÎr.'},
{'ûù=QüÅGqzrI&JHĞ•òSd-ÆqeFr&ËEÜôVSdAŞKf.'},{'Ğ¢r J~iA=WB=QõRJõK ûÀÛÉ=Qü:WSCpDGÕ&JBKP.'},
{'Ğœwø øQZ êÓŞåNÖ M@Ø:WSCpP.'}}},{{'÷^FXÖOFN'},{'ÆqzAÆfU'},{
{'Ğ‘YGDI×JÿzßEy[L á+75F uÿSA60FpÌøC24H÷@B~OzK32sE56.'},{'ùNÔ&OõKÔYÈFFÃdA~H÷ğßÈANqAÿCXzNøCAQã.'},
{'Ğ£NUIêe[KDGDFXÖOFJWBJ~FqoFXYBALDHĞ¢ñÈ+oWBYÚTjR ûĞ“GüFûĞ—*ü.'},
{'Ğ RæYÅGYSCÎ~[ÁCXÖA]MBXPHÀÎCNAêÓŞXåIB×ÍEèÁT.'}}},{{'Ğ   Á'},{'T JDÁKMVô'},{
{'Ğ•DIŞDdJ~FCÏiÃçFAtBsZZHÀY TRTWÄeFÍEqWCPUHöæîFCQBFÿCãJÿõ.'},
{'Ğ–MVôCJDÁKWÔZHĞ§NÖÅÃ wøWBÑJÉûĞ ~üÚSdeíûÀVOü.'},{'Ğ RW=QõWBJ~CNKÃeCQEAQõKÍEÃT[JøFeFLGãFUMFŞYTFTF~ÁHĞ¢AÖiØõK@F]ÔäÛHú J~CLZRL]õFAÉÍBuG.'},
{'öYSQFODiAÁAYK èiET:RJC*DF=SCBDMÜõäÌZHöJFDJFèLÁiA=VPQAÔÖõK&ÁÛ.'},
{'Ğ¢ÁÛdJ~BfHĞ˜@JF]@øBA]MOíLÛõK ZôGç[ËÅrdA]ZDq.'},{'ùBéC JCêÓItÈ ^AJHĞ­ÆÔJõK ûşQüFû÷éü.'}}},
{{'şZär'},{'ZPFDçFe'},{{'şZÚÕõK~V ^ADGKp×Á DHöÏAÔ&ËAèUFCÕFBCôFAØÁCÌOCZP.'},
{'ÀÛæ*Ø[ûĞœtüFûÀÛüHùSCpõCØOC^ADãFAOÚSÒRÁFÆ O êÓQP.'},{'Ğ§é+ó ^AjY êÓÔÕåAJ~PFBêÓÕåL&eäLDGå×Á.'},
{'÷GKLç[ÁÔCÏKAŞØõF*CoYKVr.'}}},{{'÷Á '},{'ÛÁFóFjY'},{
{'ùOC ÛíB$200[yWCèzJñHĞ RW=Qõ jq[VFTFø@.'},{'ĞœDN+AÑ„oCÏÓJèOC*ØHöğàPZ ø@CWCõİFğ=ZæîCJiJñ tËHÀZàõKãJpAÑ„^á.'},
{'Ğ—ØOCQSÒWBøB^A~QHıZRJõK]]OCAuhVOFZÅoDJqõKVë'},{'ıàBøVğßCFÏ@ JõÿHú CJ~UFLíÔR ~ÑŠÖH÷ÅoòßC$250RW=QõæîğNÁKUïIAßë'}}},
{{'ş'},{'TìF^UFMPT'},{{'ùBTC]SCpîäûĞœÃüHÀZ KEfËäYGDFeõKÅMPHĞ‘^UiALíDèë'},
{'ÀN=sM+*RSCq-AíATD×.'},{'Ğ£MA]X[ZP&ØKÃFJ~ÚNUHúğNKEÛCûĞ ~ü.'}}},
{{'Ğ SCAá'},{'G@FOF'},{{'ûĞ“GüFûĞ SüHúKØõKJ~FáFQAAHı+G@I~áqzYÓOCRÎr]øP.'},
{'Ğ¥JNDÕÚOõKèOG+JRs@FÓÉßCrWBAK]MeH÷^BAÔeÌ×DIYKæYËAAXÖ.'},
{'Ğ¨ô&SõdRf[äVÜIfõKKLÌøFuOCK~TVä]OFÛBæîCqzAe.'},
{'ûşQü[ÎíLJ~ãFãFhBAAÚMHĞ§r CJUFrğßCjPİ.'}}},{{'÷ø@BADGÌ'},{'wOFÃFÛq'},{
{'ûşQüFûĞœTüH÷ñóFèUÃCAÔDH÷]MBJõKEhCBQñFLÑZÅNõ J~WCGë'},{'ö*+yøNK Z CîCBwøÚAÉØÁKA@ÍFAÛÔHÀİIîV B70s&SõdDGFABOÅr.'}}},
{{'Ù=OdA'},{'TÑ„FUFøFMõì'},{{'ĞøALÕõKğßæ*ØFLCEQÑ„yHÀN=ÚÕ&ÑŠÖSC jY[qUFÆtIßEÔwTH÷×+jY êCêÓÔtAp.'},
{'ıÑ„FoNTFÜOøFçeFUF×äÑ„NHĞ RW=QõRJõFÆ=êSHĞ£MAÕæ*ØFAõA.'},
{'öÕ @UdT+wøHĞ•ELTz@FŞ=ÁÈ+BD.'}}},{{'Ğ¥BAØO'},{'uÑŠOFÑìFU'},{
{'úÑŠOdAÛæîBLTqõKYÓAÆHĞ§ÆÉŞØÁÒFŞØÁK^AÉŞØÁKó:WSCpØOFûı Ïü.'},{'Ğ¥ÏR&ËA]qUCHĞ£È+A]SôÈ+GRKoNÏõ ø@FÜMÈChõÒRõHĞ£VhiADJsQõKQVíVhë'},
{'ÀDdAîTdrdo]KîFE+VhK ÑGHöãMiAJBÉŞØõÒHùBtESàENÖW=QõÅoYKV+QV.'},
{'ùB×Á DCDGCÆYeHĞ›õCqCØOCQSÒWBÑìAAZP[tJROFÑ„ÄRF^ÁÚ á.'},
{'Ğ–MDÅzEf *C^AHĞ§teEÉÕS[EİC]zwIî.'}}},{{'Ğ£ÌøBAjy'},{'JSQFôØFõ'},{
{'ö fZæîCàKàJSHúÊQÁsFr åÁJHĞ‘ÖfeDIîBp&=O EÁ.'},
{'ĞœêÓAËZ[TÈFéCZFMÁFJyHĞ¢AîBLRËAQõKf *Á ÌøHĞ R T+DJÉ×.'},
{'Ğ¢õiDKÉÖHúéÁeEÖKğÌõFAÔYKy Ë ë'}}},{{'Ğ‘=iADGç'},{'ÃÈF*F~È'},{
{'úğ=ÅzUHÀo=UCJFSCÃÈ[ËWéiÃçFBø@iAJ~BÃHĞ“î ~DJqõKwøË.'},
{'öQçCDGA@õKT[QFÎF~]FFìFÑGGFy@FjL=OFuNPhHĞ˜Å=ÛzQV& @rFBDGK@ËAA@Ë.'}}},
{{'Ğ›õ  '},{'ÃFõVFU'},{{'şVNCJDÁKKDèäLÿAAìUFwòEQVCj.'},{'÷ rFÆqğÌãFêÓÑŠPdAOÒHşUWéÈRrdA@FPEYó  OÅGXKq Dhõ.'}}},
{{'Ğ“îäÑ'},{'ÔhFT]Fİç'},{{'Ğ§uiDÊÑGFÏiPtPFteDIALYBDHÀ~Z RfğõUFDGíAYuèO[OC22%&Oõ.'},
{'ĞœÑ êztFN@tAALDGåLAÁHĞ›õAjL]õFÍEÌ^Ä.'},{'ĞœÑä]MOÚÌøANKÉÍØFBWqUCÔ[YZ PKueEyïìFÃZ MEAçHĞ§tÈ+LVÁKUQH÷]MBJ]ë'}}},
{{'Ğ yi*Ø'},{'àPF=ÈFuÛÔ'},{{'Ğ£ JyV&×A@FÜPãäLãHĞ¦@WCÍB[qUFÆoîğàHûÀÛüFû÷ÄZüÚTKCØOdEJ].'},
{'öğàPZ JyCrd*FBóiALLÈCQBŞØõKßë'},{'ÀYLÈ+øäoÁ D×Rğ=Z JyCVKèHĞ ÄR@ÅAÔhCtHşQEêÓNÖ.'},
{'ùMOÚÌøAB@=QÈ+yïKQzuÛièFÑÚYBoáqUHĞ§NÖ UCYBoÁKVWMO.'}}},
{{'ıeAAJO'},{'ãVCeçFç'},{{'Ğ‘ãV eT êÓ]]å×Á[@F=QõFwøFu=FÛÕHûĞœ@õüFûĞ‘ãVCeçü.'},
{'Ğ˜BJUÒ&ËBLCTàEHĞ¨tIWéÈFuiNÊwßE.'},{'Ğ“G&ØõKYó JäJK ûùV+OüHúOæGr êÓŞåJÈCO.'}}},
}local function cT()local h=C.topic and aV[C.topic]if not h then
a.header(b('ı '))local u=#aV
for e,q in ipairs(aV)do
local g,c=8+(e-1)%2*234,72+B((e-1)/2)*68
a.card(g,c,e==u and u%2==1 and 464 or 230,64,function()C.topic=e end)
a.bold(g+12,c+7,E(q[1]),e==u and 440 or 210,19);a.text(g+12,c+35,E(q[2]),e==u and 440 or 210,16)end
a.bottom(a.go(a.playing()and'menu'or'start'))return
end
a.header(E(h[1]))local c=80
if h[3]then for N,r in ipairs(h[3])do c=a.wrap(E(r),c,444,26)+16 end
else
local an=a.playing()and a.person.alive
local K=an and C.nextStep()local bJ=0
for e,r in ipairs(bO)do
local b0=an and r[3](a.person)a.box(14,c+2,20,20);if b0 then a.ink(18,c+6,12,12)end
a.bold(46,c,E(r[1]),420,20)if not b0 and bJ<4 then bJ=bJ+1;c=a.wrapAt(E(r[2]),46,c+27,418,22,3)+8 else c=c+36 end
if e==K and r[4]and o.screens[r[4]]then a.btn(46,c,240,42,b('À'),function()C.topic=nil;if r[4]=='place'then a.open('place',3)else a.open(r[4],1)end end);c=c+50 end
end
end
a.btn(8,a.frameOn and 626 or 650,228,56,b('ö '),function()C.topic=nil end)
a.btn(244,a.frameOn and 626 or 650,228,56,b('ş'),function()C.topic=C.topic%#aV+1 end)a.bottom(a.go(a.playing()and'menu'or'start'))end
function C.newGame()a.draft='';a.candidate=nil;a.originPick=1;C.hid=nil;a.screen='pick'end
local function c3()
local F=y.loadIndex()a.header(b('ırğr S?'))local v={}for aD=1,F.nextHid do v[#v+1]=F.heroes[aD]end
if#v==0 then a.wrap(b('Ğ—wIKqAGH÷ØCN×[FÌøFLueDHú&JOÒFA]óÊ êÓßEYÓ.'),90,444,28)end
local aG
a.Face.coarse=#v>5
for e,f in ipairs(v)do
if e>8 then break end
local g,c=8+(e-1)%2*234,68+B((e-1)/2)*116
if C.hid==f.hid then aG=f end
a.card(g,c,230,110,function()C.hid=f.hid end)if C.hid==f.hid then a.box(g+3,c+3,224,104);a.box(g+4,c+4,222,102)end
a.Face.draw(g+8,c+18,0.76,f.note and f.note:find('%.')and f.note or a.Face.of(f),f.age)local dd,dl=f.name:match('^(%S+)%s*(.*)$')a.bold(g+92,c+14,dd or f.name,132,19);a.text(g+92,c+38,dl or'',132,18)a.text(g+92,c+64,a.years(f.age),132,17)local ax,u=1,0;for H=1,6 do if f.stats[H]>u then ax,u=H,f.stats[H]end end
a.text(g+92,c+85,x.statNames()[ax]..' '..u,134,15)end
a.Face.coarse=nil
local function ch()a.candidate=y.loadHeroTemplate(aG.hid);return a.candidate end
if aG then
a.btn(8,540,464,66,b('Ğ˜: ')..aG.name,function()ch();a.screen='new'end)
a.btn(8,612,228,52,b('Ğ˜'),function()ch();a.screen='creator'end)a.btn(244,612,228,52,b('Ğ£'),function()a.confirm(b('Ğ£ ?'),aG.name..b(' ÄÖz&ÄTHùPCAÜÏÒ.'),function()y.deleteHeroTemplate(aG.hid);C.hid=nil end,b('Ğ£'))
end)elseif#v>0 then a.text(16,560,b('ùSCpG.'),448,20,true)end
a.btn(8,670,228,50,b('÷ÊG'),function()if#v>=y.maxHeroes then a.err=b('ĞœtğßCU[NSCà-O.');return end
x.reroll();a.screen='creator'end)a.btn(244,670,228,50,b('ÀNÔRDèÈ'),function()x.reroll();a.screen='new'end)a.btn(8,728,464,62,b('ù'),a.go(a.playing()and'menu'or'start'))end
local function ba(u)return function()a.UI.live(u)end end
local aI={{'page',{'Ğ›DÊDJOø'}},{'day',{'ÀGå@'},ba(1)},{'week',{'ÀGå=Qõ'},ba(7)},{'month',{'ÀGåwø'},ba(30)},{'rest',{'ş@I~BÖ&@'},function()if a.Week.pendingAny()then return ba(1)()end;local aF;o.tx(function()a.Week.restDay()end);a.err=b('öYe:RRMÄ.')end},
{'eat',{'Àu=ÊÇ$2'},function()local d=a.person
if i.S(a.hero)and d.cash>=2 then if d.satiety>=92 then a.err=b('ö .')elseif a.Week.spend(45)then o.tx(function()d.cash=d.cash-2;d.satiety=ah(100,d.satiety+42)end);a.err=b('Àu=MH÷ÜI')..d.satiety..'.'end
elseif(d.rations or 0)>0 then a.UI.eatRation()else a.err=b('ùzADXVFAT.')end
end},{'back',{'ù'},function()a.back()end},{'save',{'÷JOIÃ'},function()if y.saveSlot(0,true)then a.err=b('÷.')end end},
{'map',{'ı'},function()a.open('map',1)end},{'place',{'Ğœ'},function()a.open('place',1)end},{'hero',{'Ğ“'},function()a.open('hero',1)end},{'deals',{'ş'},function()a.open('deals',1)end},{'body',{'Ğ—*CAo'},function()a.screen='body'end},
{'plan',{'ÀÛæ*Ø'},function()local z=i.S(a.hero);if z then a.Town.show(z)else a.err=b('öWCæîë')end end},{'none',{'ù'},function()end},}a.keys={up=1,down=1,page=true}C.ACT=aI
function C.press(e)
local m=aI[a.keys[e]or 1]if not m or m[1]=='page'or not a.playing()then return false end
if a.keys.page and(a.pageMax or 1)>1 then return false end
m[3]()return true
end
local function cZ()a.header(b('Ğ‘ãVCeç'),b('ÔNSCeÕFLZsD'))
C.key=C.key or'up'for n,e in ipairs({'up','down'})do
local g=8+(n-1)*236
a.btn(g,74,228,70,'',function()C.key=e end)a.bold(g+8,82,e=='up'and b('ö')or b('ù'),212,19,true)a.text(g+8,110,E(aI[a.keys[e]][2]),212,16,true)if C.key==e then a.ink(g+8,134,212,5)end
end
local ca=math.ceil(#aI/2)for n,m in ipairs(aI)do
local g,c=8+(n>ca and 236 or 0),154+(n-1)%ca*52
a.btn(g,c,228,46,'',function()a.keys[C.key]=n;a.sideOff=false;y.saveIndex()end)a.text(g+8,c+14,(a.keys[C.key]==n and'â— 'or'')..E(m[2]),212,16,true)
end
a.btn(8,580,464,50,(a.keys.page and'â— 'or'â—‹ ')..b('÷]MBÌDPFwòtIDJOø'),function()a.keys.page=not a.keys.page;y.saveIndex()end)a.wrap(b('öRŞ Od]KûØüFïdûUü.'),642,444,21,1)
a.bottom(a.go('menu'))end
o.reg('guide',{screens={help=cT,pick=c3,keys=cZ}})
end
local a=o.V
local B,Z,I,P,D=o.math.fl,o.math.abs,o.math.max,o.math.round,o.math.clamp
local b=a.L
function a.stop()local j=a.task
a.task=nil
if j and j.building then
a.report={peak=j.peak,slow=j.slow,auto=j.auto,taps=j.taps,code=a.seed}
end
if j and j.ticking and ctx and ctx.set_tick then pcall(ctx.set_tick,ctx,0)end
end
function a.repaint(aX)if not ctx or not ctx.invalidate then return end
a.paints=(a.paints or 0)+(aX and 3 or 1)if a.paints>=12 or(aX and(a.screen=='map'or a.screen=='start'))then
a.paints=0
if pcall(ctx.invalidate,ctx,'full')then return end
end
ctx:invalidate()end
function a.autosave(aX)if not a.dirty or not a.Store or a.inGame==false then return end
a.saveTaps=(a.saveTaps or 0)+1
if aX or a.elapsed~=a.savedDay or a.saveTaps>=6 then
a.savedDay,a.saveTaps=a.elapsed,0
pcall(a.Store.saveSlot,0,false)end
end
function a.schedule(j)if j.pending or j.ticking then return end
if ctx and ctx.after and not j.tryTick then
j.pending=true
local ag,bE,l=pcall(function()return ctx:after(j.hush and 1 or 25,function()if a.task==j and j.pending then j.pending=false;j.auto=j.auto+1;a.step()end
end)end)if ag and bE~=false and not l then return end
j.pending=false
end
if ctx and ctx.set_tick then
local ag,bE,l=pcall(ctx.set_tick,ctx,50)j.ticking=ag and bE~=false and not l
end
end
function a.tidy()local G=a.mem()if not G or G<(a.gcBase or 0)*1.35 then return end
if pcall(function()ctx.gc:collect()end)then a.gcBase=a.mem()or G else a.gcBase=1e9 end
end
function a.quit()if a.playing()and a.inGame and a.Store then a.Store.saveSlot(0,true)end
a.err=b('öÁ jÄeHĞ•òBÉjáfF]SCÛÚ ÑJZ.')a.leaving=true
end
local function bX()if not a.leaving or a.task then return end
a.leaving=nil
local function ct(h)return h and(pcall(function()h:quit()end)or pcall(function()h.quit()end))end
local N=ct(ctx)or ct(ctx and ctx.system)end
function a.step(cj)local j=a.task
if not j then return end
j.started=a.now();j.left=cj and 220 or 110
local ag,cn=coroutine.resume(j.co)local K=a.now()j.slow=I(j.slow,K-j.started)local aQ=a.mem()if aQ then j.peak=I(aQ,j.peak or 0);a.tidy()end
if not ag or coroutine.status(j.co)=='dead'then
a.stop()if not ag then
a.failure=tostring(cn);a.resetHits()elseif not j.loading then
a.autosave(j.from~=a.screen)end
a.repaint(j.from~=a.screen)bX()return cn
end
a.schedule(j)if cj and not j.hush or(not j.pending and not j.ticking)or(K-j.paint>=(j.hush and 1500 or 350))then
j.paint=K
a.repaint()end
return true
end
function a.run(ad,ci)if not ctx or(not ctx.set_tick and not ctx.after and not ctx.clock)then
local b8=a.screen
local t=ad()if not ci then a.autosave(b8~=a.screen)end
a.repaint(b8~=a.screen)bX()return t
end
a.quiet=nil
a.task={from=a.screen,paint=a.now(),co=coroutine.create(ad),phase=1,loading=ci,auto=0,taps=0,slow=0}return a.step()end
function a.busy(aC)a.g=aC;aC:clear(0)a.oy,a.frameOn,a.err=0,nil,nil
local j=a.task
if a.failure then
a.header(b('úíÔLO'))
a.wrap(tostring(a.failure),110)a.text(16,620,b('ıÎOwIÑJpRYB @õ'),448,20,true)return
end
local cG={'ĞŸĞ¾Ğ´Ğ³Ğ¾Ñ‚Ğ¾Ğ²ĞºĞ°','Ğ›Ğ°Ğ½Ğ´ÑˆĞ°Ñ„Ñ‚','Ğ“Ñ€Ğ°Ğ½Ğ¸Ñ†Ñ‹','ĞŸĞ¾ÑĞµĞ»ĞµĞ½Ğ¸Ñ','Ğ”Ğ¾Ñ€Ğ¾Ğ³Ğ¸','ĞŸÑ€Ğ¾Ğ¸Ğ·Ğ²Ğ¾Ğ´ÑÑ‚Ğ²Ğ¾','Ğ‘ÑĞ´Ğ¶ĞµÑ‚Ñ‹','ĞĞ°ÑĞµĞ»ĞµĞ½Ğ¸Ğµ','ĞœĞ°Ñ€ÑˆÑ€ÑƒÑ‚Ñ‹','ĞšĞ°Ñ€Ñ‚Ğ°'}
local cF={}if not j.building and not j.hush and a.person then
local d=a.person
a.bold(16,150,a.cancel and b('úD]Ìqõâ€¦')or b('Ğ˜Á '),448,30,true)
a.text(16,205,a.stamp(0)..(a.busySub and('  Â·  '..a.busySub)or''),448,21,true)a.line(40,246,440,246)a.text(40,262,b('ş'),150,21);a.bold(198,262,a.dollars(d.cash or 0),240,22)a.bar(304,b('Ğ—'),d.health or 0,100)a.bar(346,b('Ğ‘'),d.energy or 0,100)
a.bar(388,b('÷'),d.satiety or 0,100)a.bar(430,b('À'),100-(d.stress or 0),100)a.btn(40,560,400,76,b('úDôVS'))a.text(16,650,b('^AõdãVdeT'),448,17,true)return
end
a.header('Life17  '..o.ver)
if j.hush then a.text(10,340,b('Ğ õâ€¦'),460,30,true);return end
a.text(10,200,j.building and b('÷ØOCJ')or b('Ğ Á '),460,30,true)a.text(12,285,(a.ru and cG or cF)[j.phase]or'...',456,23,true)
for e=1,10 do
local g=35+41*(e-1)if e<=(j.phase or 1)then a.ink(g,350,36,18)else a.box(g,350,36,18)end
end
a.box(8,706,464,75)a.text(12,729,b('ú'),456,23,true)end
function a.home()a.stop();a.failure=nil;a.layerKey=nil;a.resetHits()a.inGame,a.cancel,a.dlg,a.nav,a.err=false,nil,nil,{},nil
if a.Store then a.Store.index=nil;a.Store.loadIndex()end
a.screen='start'if ctx and ctx.invalidate then ctx:invalidate()end
end
local cD={start=1,import11=1,new=1,code=1,creator=1,pick=1,letter=1,origin=1,bio_end=1,heir=1,map=1,world=1,place=1,hero=1,deals=1,journal=1}
local aU={shift_event=1,week_report=1,friend_req=1,job_leave=1,biz_event=1,confirm=1,bio_end=1,prison=1,escape=1,mug=1,burgle=1,way=1,story=1,world_event=1,scene=1,heir=1}local aK={map=1,world=1,place=1,hero=1,deals=1,journal=1,start=1}local cH={press=1,jobs=1,transit=1,edu_law=1,business=1,underworld=1,roster=1,spots=1,town_sum=1,wards=1,housing=1,life=1,mayor_office=1}
function a.playing()if a.inGame==nil then return a.person~=nil and a.World~=nil and#(a.World.Cities()or{})>0 end
return a.inGame and a.person~=nil
end
o.screens.confirm=function()local q=a.dlg
if not q then a.screen=a.playing()and'place'or'start';return end
a.header(q.title)
local c=a.wrap(q.text,120,444,28)c=I(c+30,320)a.btn(8,c,464,76,q.yes or b('ş'),function()a.dialogAnswer(true)end)a.btn(8,c+92,464,76,b('ú'),function()a.dialogAnswer(false)end)a.text(16,c+186,b('Ğ‘ãVCeç[â–¼sFâ–² ~@'),448,17,true)
end
local cA={prison=1,escape=1,bio_end=1,menu=1,slots=1,roster=1,bio=1,start=1,new=1,code=1,creator=1,pick=1,face=1,keys=1,letter=1,origin=1,import11=1,diagnostics=1,confirm=1,week_report=1,friend_req=1,biz_event=1,story=1,world_event=1,scene=1,heir=1,help=1}
local function b6(r)if a.inGame and a.person and a.person.alive and a.Way and a.Way.film then local S=a.Way.force(r);if S then return S end end
if cA[r]or not a.inGame or not a.person then return nil end
if not a.person.alive then return o.screens.bio_end and'bio_end'end
if a.EduLaw and(a.EduLaw.prisonDays or 0)>0 then return'prison'end
if a.Runs and a.Runs.locked()then return'run'end
if a.Way then return a.Way.force(r)end
end
local function c2()a.resetHits()a.g:clear(0)a.oy,a.toastShown,a.backFn=0,false,nil
a.pageMax,a.tabCount,a.tabActions=1,0,nil
a.screen=b6(a.screen)or a.screen
local r=a.screen
a.frameOn=(not cD[r]and a.playing())or nil
a.frameModal=aU[r]~=nil or r=='run'and a.Runs.locked()a.frameTabs=cH[r]~=nil
local ad=o.screens[r]if ad then
ad()elseif o.mods.ui_shell and o.mods.ui_shell.drawFallback then
o.mods.ui_shell.drawFallback()else
a.header('Life17  '..o.ver)a.info(2,b('Ğ­JWCjÃ@[')..tostring(r))a.bottom(a.go('start'))end
if a.screen~=r then return false end
a.oy=0
if a.frameOn and not a.frameModal and o.mods.ui_shell then o.mods.ui_shell.dock()end
if a.err and not a.toastShown then
local c=aK[r]and r~='start'and 79 or 4
a.cut(6,c,468,46);a.toast(c,46)end
a.frameOn=nil
return true
end
local function bo()for N=1,4 do if c2()then return end end
end
a.redraw=bo
function a.back()local l=a.nav[#a.nav]
if l then a.screen=l[1]elseif a.playing()then a.screen=a.World and a.World.S(a.hero)and'place'or'map'else a.screen='start'end
end
local function dI(ar,ay,aN)local r=a.screen
local cv=a.navFilter
a.navFilter=nil
if r==ar or r=='confirm'then return end
for e=#a.nav,1,-1 do
local l=a.nav[e]if l[1]==r then
for j=#a.nav,e,-1 do a.nav[j]=nil end
if not cv and a.filter==ay then a.filter,a.page=l[2],l[3]end
if aK[r]then a.nav={}end
return
end
end
if aK[r]then a.nav={}elseif not aU[ar]then a.nav[#a.nav+1]={ar,ay,aN}end
if not cv and a.filter==ay then a.filter=1 end
if a.page==aN then a.page=1 end
end
local function _(ad)local ar,ay,aN=a.screen,a.filter,a.page
if ar=='confirm'and a.dlg then ar,ay,aN=a.dlg.from,a.dlg.filter,a.dlg.page end
a.navFilter=nil
local t=ad()dI(ar,ay,aN)
return t
end
a.act=_
local function cb(e)local as=(e=='up'or e=='left')and-1 or(e=='down'or e=='right')and 1 or 0
a.err=nil
if e=='back'then
if a.screen=='confirm'then a.dialogAnswer(false);return true end
if aU[a.screen]then return true end
if a.screen=='world'then a.screen='map';a.layerKey=nil;return true end
if aK[a.screen]then return false end
a.back()return true
end
if as==0 then
if e=='ok'and a.screen=='confirm'then a.dialogAnswer(true);return true end
return false
end
if a.sideOff then return false end
if a.screen=='confirm'then a.dialogAnswer(as==1);return true end
if not aU[a.screen]and not(a.Runs and a.Runs.locked())and a.Guide and a.Guide.press(as==1 and'down'or'up')then return true end
if(a.pageMax or 1)>1 then
a.page=D((a.page or 1)+as,1,a.pageMax)return true
end
if(a.tabCount or 0)>1 then
local u=(a.filter-1+as)%a.tabCount+1
if a.tabActions and a.tabActions[u]then a.tabActions[u]()else a.filter=u;a.page=1 end
return true
end
if(a.screen=='map'or a.screen=='world')and a.World then
local aY=a.World.Cities()local aA=a.World.S(a.sel)or(as==1 and 0 or#aY+1)for N=1,#aY do
aA=(aA-1+as)%#aY+1
local n=aY[aA]and a.World.cityHex and a.World.cityHex(aA)if n then a.sel,a.center,a.layerKey=n,n,nil;return true end
end
return true
end
return false
end
local bp,bq
local function bv(l)local g,c=l.x or 0,l.y or 0
if l.phase=='down'then bp,bq=g,c;return true end
if l.phase~='up'then return true end
a.err=nil
local Q,A=g-(bp or l.down_x or g),c-(bq or l.down_y or c)bp,bq=nil,nil
if Z(Q)+Z(A)>30 and a.screen=='map'and a.World then
local m,w=a.World.xy(a.center)if Z(Q)>=Z(A)and Z(Q)<40 then Q=Q<0 and-80 or 80 end
a.center=1+D(D(m,2,a.cols-3)-P(Q/80),2,a.cols-3)+a.cols*D(D(w,3,a.rows-4)-P(A/69),3,a.rows-4)a.layerKey=nil
return true
end
if Z(Q)+Z(A)>90 and(a.pageMax or 1)>1 then
local q=(Z(Q)>Z(A)and Q or A)<0 and 1 or-1
a.page=D((a.page or 1)+q,1,a.pageMax)return true
end
for n=1,a.hitCount do
local f=a.hits[n]if g>=f[1]and c>=f[2]and g<f[1]+f[3]and c<f[2]+f[4]then
f[5](g,c)return true
end
end
if(a.screen=='map'or a.screen=='world')and a.tileCount>0 then
for e=1,a.tileCount do
local bD=a.tiles[e]local bK,dP,dJ=bD&0x1FF,(bD>>9)&0x3FF,(bD>>19)&0xFFF
local bj,bT=Z(g-bK),Z(c-dP)if(a.screen=='world'and bj<=230/a.cols and bT<=226/a.rows)or(a.screen=='map'and bj<=40 and bT<=46-bj*23/40)then
a.sel=dJ
if a.screen=='world'or bK<36 or bK>444 then a.center=a.sel;a.screen='map'end
a.layerKey=nil
break
end
end
end
return true
end
local cp,cg,bx={},nil,-1000
local function dj(l)local a5=l.phase or l.state
if a5==nil or a5=='down'or a5=='press'then cp[l.key or'']=true
elseif a5~='up'or cp[l.key or'']then return false end
local K=a.now()if K>0 and l.key==cg and K-bx<250 and K>=bx then return false end
cg,bx=l.key,K
return true
end
function on_load(z)ctx=z or ctx;a.canFilm=ctx and ctx.after~=nil;a.home()end
function on_tick(z)ctx=z or ctx;local j=a.task;if j and j.ticking then j.auto=j.auto+1;a.step()end end
function on_resume(z)ctx=z or ctx;if a.task then a.step()end end
function on_draw(z,aC)ctx=z or ctx
if a.task or a.failure then a.busy(aC);return end
a.g=aC
local ag,l=pcall(bo)a.oy,a.frameOn=0,nil
a.mem()if not ag then
a.resetHits();aC:clear(0)a.text(14,12,b('úíÑJ][')..tostring(a.screen),450,22)
a.wrap(tostring(l),80,440,24)a.btn(8,500,464,70,b('ù '),function()a.nav={};a.screen=a.playing()and'map'or'start'end)end
end
local cC=setmetatable({},{__index=function()return function()end end})local cB={town=1,home_up=1,plant=1,run=1,fight=1,hands=1,burgle=1,mug=1,gig=1,escape=1,way=1}
local function dT()local j=a.task
if not j then return end
local S=b6(a.screen);if S then a.screen=S end
if not cB[a.screen]then return end
local r,ae=a.screen,a.g
j.hush,a.dry,a.g=true,true,cC
pcall(bo)a.g,a.dry,j.hush=ae,nil,nil
a.oy,a.frameOn=0,nil
a.screen=r
end
local function bt(t)if a.swapTo then local dM=a.swapTo;a.swapTo=nil;a.task=nil;_G.L17swap(dM);return t end
if t and a.World and a.playing()then
local j=a.task;if j then j.hush=true end
a.World.prepare()if j then j.hush=nil end
if a.inGame then dT()end
end
return t
end
a.ready=bt
function on_input(z,l)ctx=z or ctx
local aP=l.type=='key'if aP and not dj(l)then return true end
if a.failure then
if aP or l.phase=='up'then a.home()end
return true
end
if a.task then
if aP or(l.type=='pointer'and l.phase=='up')then
local j=a.task
local c=l.y or 0
if j.hush then a.step(true);return true end
if aP or(j.building and c>=706)or(not j.building and c>=545 and c<700)then
if j.building then a.home()else a.cancel=true;a.step(true)end
else
j.taps=j.taps+1;a.step(true)end
end
return true
end
if aP then
local dy=aK[a.screen]and a.screen~='world'
if l.key=='back'and dy then a.err=nil;return false end
return a.run(function()return bt(_(function()return cb(l.key)end))end,false)end
if l.type~='pointer'then return false end
if l.phase~='up'then return bv(l)end
return a.run(function()return bt(_(function()return bv(l)end))end,false)
end
function on_leave()if not a.task and not a.failure and a.Store and a.playing()and a.inGame and a.dirty then
a.Store.saveSlot(0,true)end
end
if _G.__TEST then _G.App=o;o.handlePointer=bv;o.handleKey=cb end
