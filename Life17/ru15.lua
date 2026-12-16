local n=L17
do
local a=n.V
local D,ah,G,U,A=n.math.fl,n.math.min,n.math.max,n.math.round,n.math.clamp
local b,dg=a.L,a.roll
local h,y,aK,ak=a.World,a.Hero,a.Scene,a.Week
local aN=aK.dice
local function F(B)return b(B[1],B[2])end
local function I()return a.elapsed or 0 end
local H={{{'ıÑ„'},160,26,1,0,{{'À  '},{'úfKÓÃŞ'},{'ıÑ„LCEÆ'},{'Ğ  '}},9},{{'À+ÛPM'},90,15,1,0,{{'ıEMB+M'},{'ÿ'},{'Ğ‘+FÁLò]N'},{'t MÖL =~'}},2},
{{'Ğ“ø'},700,92,2,0,{{'şÁÒ]LÉH'},{'÷ÆVY='},{'ùIBAÕ'},{'şìÛêE]Æ'}},9},{{'ı'},900,120,2,1908,{{'ı'},{'şIÛBBzZá'},{'À '},{'÷MMKKO'}},23},
{{'÷ '},520,70,2,0,{{'ñEÅò]N'},{'Ğ ÛBİÕèU'},{'Ğ¦eLRÑŠzU'},{'Ğ¤'}},15},{{'À'},600,80,1,0,{{'Ğœ*LCPæ'},{'ĞœXYQjI'},{'Ğ›  '},{'t&LQÅ'}},19},
{{'Ğ¤'},350,48,1,0,{{'ıÑ„  '},{'ĞœXYLB'},{'Ğ¯XÅLÈÁ'},{'Ğ¦'}},8},{{'Ğ '},1100,142,3,0,{{'Ğœ õ'},{'÷&I Øğ'},{'Ğœ  ø'},{'úfKKXó õÍ'}},20},
{{'À'},140,23,1,0,{{'Ğ§Á '},{'Ğ‘ÅLCõÅ'},{'Ğ¢^pM'},{'À  '}},20},{{'ıÑ„'},240,37,2,0,{{'ırÅLdNE'},{'÷ iXYL ïH'},{'ıÑ„  '},{'ñŞ Y~'}},20},
{{'Ğœ'},320,45,1,0,{{'Ğ¥z,B*,BÅ'},{'úÍ[LR'},{'öÁKwÛ'},{'t[ÅLB~ÕN'}},9},{{'Ğ‘-ø'},1900,225,3,1925,{{'Ğ]MLò&+'},{'÷IÔóRÑ‰N@'},{'Ğ˜ePLÉPÁUÅ'},{'ĞœÅVÑ„,Qì=o'}},11},
}local o={l={}}local O={}a.Serv=O
O.KIND=H
function O.list()return o.l end
local function aG(e,T)return(dg(e.c*13+e.k*7,861+a.year*12+a.current(),4)+T*(e.c%2==0 and 1 or 3))%4 end
local function ce(e)local v=0;for Q,g in ipairs(o.l)do if g~=e and g.k==e.k and g.c~=e.c then v=v+1 end end;return v end
function O.cost(e)return U(H[e.k][2]*0.6*e.v)end
function O.week(e,dn)local q,i=H[e.k],h.Cities()[e.c]local am=ah(1.5,0.55+i.class*0.17+((i.d and i.d.care or 5)-5)*0.03)local db=a.Civic.econState(i).id
if db=='decline'then am=am*0.7 end
if a.Past and a.Past.ruinLevel(e.c)>20 then am=am*0.45 end
local c7=({0.6,0.9,1.15,1.4})[aG(e,e.o)+1]*(1-ah(5,e.same or 0)*0.07)local di=e.k==7 and({0.5,0.5,0.6,0.8,1,1.1,1.2,1.5,1.6,1.2,0.8,0.5})[a.current()]or 1
local bn=q[3]*0.85*(0.75+e.v*0.25)*am*c7*di*(0.4+e.r/100)*(1+ah(4,ce(e))*0.12)*(1+y.craftLevel(a.person,q[7])/400)
if not dn then bn=bn*(80+aN(40))/100 end
local bw=q[3]*0.7*(0.8+e.v*0.2)+(e.m and 6+q[3]*0.1 or 0)if a.Block.has(e.c)then bw=bw*0.85 end
return U(bn),U(bw)end
function O.open(f,bZ)local d,r=a.person,bZ or h.S(a.hero);local q=H[f];local i=h.Cities()[r]
if i.class<q[4]then a.err=b('ÿÍuBJYÈX õÍGùeÌEQÃ*Ò.');return false end
for Q,e in ipairs(o.l)do if e.c==r and e.k==f then a.err=b('Ğ¢YVAy ÍujVåF.');return false end end
if#o.l>=30 then a.err=b('Ğ¢+øFpfUjèLP.');return false end
if d.cash<q[2]then a.err=b('ùV@&O ')..a.dollars(q[2]-d.cash)..'.';return false end
return n.tx(function()d.cash=d.cash-q[2];o.l[#o.l+1]={k=f,c=r,v=1,r=40,o=1,same=0,y=a.year,m=bZ and true or nil}
a.log(b('÷Á '),F(q[1])..', '..h.title(i)..b(':KPÜÏ.'));if a.Past then a.Past.add(F(q[1])..b(':B]ÁKXAÌEV')..h.title(i)..'.')end
o.i=#o.l;return true
end)end
function O.stand(e)
local d=a.person
if h.S(a.hero)~=e.c then a.err=b('ÿfUAÌEV')..h.title(h.Cities()[e.c])..'.';return false end
if e.day==I()then a.err=b('÷SğÊ ÍujVJ.');return false end
if d.energy<20 then a.err=b('ùOBjFh.');return false end
if not ak.spend(120)then return false end
return n.tx(function()e.day=I();d.energy=d.energy-12;e.r=ah(100,e.r+3)local u=1;for T=2,4 do if aG(e,T)>aG(e,u)then u=T end end
e.hint={m=a.year*12+a.current(),o=u}a.err=b('tS]+JB õáGößHÈhøAVÔRTSs')..a.lower(F(H[e.k][6][u]))..'.'
return true
end)end
local function X()return o.l[o.who or 1]end
local function df(v)local e=X();if e then e.r=A(e.r+v,5,100)end end
aK.ext.hrep=function(Q,B)df(B);return b('şELpfU ')..(B>0 and'+'or'')..B..'.'end
aK.add({sv_rat={t={'ñFB ]H'},x={'tfp~BËÈL iO ~GÀJMK~OAWHßHALÍ.'},o={
{{'şF LLÈåH'},{hrep=6,mood=8},{'Ğ•Á  ı~IGäÇÁéÔBirF.'}},{{'t@Fì&q $3'},{cash=-3,hrep=3},{'ıB ÕBÈõGĞ¢PLK].'}}}},
sv_debt={t={'ö '},x={'÷&ÏjŞo* OÈhøC~Ë ûZIüGúp@OAÁA OILDÓÇRh.'},o={{{'t@FBÁ'},{hrep=8,cash=-6,honor=1},{'äEAu Sdç~éÁçAGı~ 1890Ì[.'}},{{'tEÎp~Î'},{cash=6,hrep=-5},{'ÿ~Ö iOá,BHYWæB[Ş.'}}}},
sv_insp={t={'À'},x={'Ğ˜HİÁC*øQQ,Qir^Czø,QH^AyGÀzøÉNGĞ˜HÓNEe.'},o={
{{'Ğ£SNÎpBÁpfU'},{hrep=2,dirt=2},{'ö oQXuBX] ûIø]í'}},{{'Ğ–[Fwìø'},{stress=6,hrep=5},{'äJRÙÇPÙõpõAÊåGĞ˜IJéBO.'}}}},
sv_star={t={'ÿ=UHF'},x={'ÿ~LN=Cø,B~AjLQE~DYSÇCMFGĞ£KPjèBEÉX.'},o={
{{'ÿÏFKP'},{hrep=10,mood=6},{'ú=Ó~u^BeG÷e oPDViõ.'}},{{'ÀNÎAQw~Ä'},{cash=40,hrep=-10},{'ú=j~ÉPæ ØõLB~RßHCåõ.'}}}},
sv_flood={t={'Ğ¢'},x={'ÀE@X ÄGö[Q Ñ‰YXØ,QOoJQğJòLİÕõ.'},o={{{'î@FÈNIq $12'},{cash=-12,hrep=3},{'ĞœNPQŞULR×hwpÏÖ.'}},{{'Ğ§UFBi'},{energy=-18,skl=1,hrep=-2},{'Ğ¢^~uGtH^~uAHI.'}}}},
sv_rival={t={'ı'},x={'äEÖÜÏXu HT &YVVZfUGşVZ=åÅ VèGĞ¥ÈOA ÄY.'},o={{{'tÛFAÜOLB&F Ò'},{energy=-12,hrep=7},{'Ğ§PæÈhøRéÁçAQOozLR×hw]e.'}},{{'÷ ø'},{cash=-15,hrep=3},{'ú HèGñEÈhø ëCrIT.'}}}},
sv_wed={t={'÷'},x={'ÀEhéğFB@^BHÉXGÿIGù×jèÊI~WÍC~MF.'},o={{{'ö'},{cash=32,energy=-25,hrep=6},{'À~MJA,AõãQ@IGĞ¥@JJ .'}},{{'úMZFBQIzU'},{hrep=-1,stress=-2},{'úÏØQåJ^ATVåH.'}}}},
})local bI={'sv_rat','sv_debt','sv_insp','sv_star','sv_flood','sv_rival','sv_wed'}local function dy(d,R)if not d.alive then return end
local Z=0
for f=#o.l,1,-1 do local e=o.l[f]local s,u=O.week(e);e.last=s-u;Z=Z+s-u
e.same=(e.was==e.o)and ah(5,(e.same or 0)+0.5)or 0;e.was=e.o
local cZ=aG(e,e.o)e.r=A(e.r+({-2,0,1,2})[cZ+1],5,(h.S(a.hero)==e.c or e.m)and 100 or G(45,e.r-2))if e.m and e.r<80 and aN(3)==1 then local ax=1;for T=2,4 do if aG(e,T)>aG(e,ax)then ax=T end end;if aN(3)>1 then e.o=ax end end
end
if Z>250 then Z=Z-U((Z-250)*0.35)end
o.sum=Z
if Z>=0 then d.cash=d.cash+Z;if R and Z>0 then R.earned=(R.earned or 0)+Z end
else
local cc=-Z
if d.cash>=cc then d.cash=d.cash-cc
else d.cash=0;local av=1;for f,e in ipairs(o.l)do if(e.last or 0)<(o.l[av].last or 0)then av=f end end
local e=table.remove(o.l,av);local p=F(H[e.k][1])..', '..h.title(h.Cities()[e.c])..b(':ÇàC~ÎWZfUVZÏXu.');a.log(b('÷Á '),p);if R then R.stopReason=p end end
end
if a.noEvents or aK.q[1]or I()<(o.next or 0)then return end
for f,e in ipairs(o.l)do if e.c==h.S(a.hero)and aN(4)==1 then o.who=f;o.next=I()+28;aK.push(bI[aN(#bI)],{c=e.c});return end end
end
local function cC()local d,an=a.person,o.net
a.header(F(H[an][1])..b(': '),b('Ñ„JQABIÚ'))
a.btn(8,76,464,50,b('şÄSVZfUBO'),function()local v={};for Q,g in ipairs(o.l)do v[g.k]=(v[g.k]or 0)+1 end;for m=1,#H do local f=(an+m-1)%#H+1;if(v[f]or 0)>=2 then o.net=f;a.page=1;return end end end)a.text(16,136,b('Ğ¢BIÓÃ&OB&G÷] õÍ =OR.'),448,17)
local t,c5={},h.C(a.hero)for w,i in ipairs(h.Cities())do if not i.ghost and i.country==c5 and i.class>=H[an][4]then local b5;for Q,g in ipairs(o.l)do if g.c==w and g.k==an then b5=true end end;if not b5 then t[#t+1]=w end end end
local s,u=a.pager(628,#t,7)
if#t==0 then a.wrap(b('ößHBIÚÊjèAæÍGú×~upIUø.'),180,444,26)end
for P=s,u do local w=t[P];local i=h.Cities()[w];local c=166+(P-s)*64
a.btn(8,c,464,58,h.title(i)..' Â· '..a.Civic.econState(i).tag..' Â· '..a.dollars(H[an][2]),function()a.confirm(b('ú Ñ„?'),F(H[an][1])..', '..h.title(i)..'. '..a.dollars(H[an][2])..'.',function()O.open(an,w);o.i=nil end,b('ú'))end)end
a.bottom(function()o.far=nil end)end
local function cw()if o.far and o.net then return cC()end
local d,r=a.person,h.S(a.hero);local i=r and h.Cities()[r]if i and i.ghost then r=nil end
a.header(b('ÿ'),b('rHIÆWÛïÆWÅT,RÑ„'))
a.bold(16,84,b('Ğ˜HDfJs')..a.dollars(o.sum or 0),448,20)a.text(16,114,b('ıÈhøÌE ÔOB]SG÷I@o.'),448,18)a.tabs({b('Ğœ'),b('ú')})
local e=o.i and o.l[o.i]if a.filter==1 and e then
local q=H[e.k];local s,u=O.week(e,true)a.bold(16,210,F(q[1])..', '..h.title(h.Cities()[e.c]),448,21)a.bar(240,b('ş '),e.r,100)a.text(16,268,b('Ğ–ÁpDfõ ')..a.dollars(s)..b(',  ')..a.dollars(u)..(e.last and b(',İ~ ')..a.dollars(e.last)or''),448,17)
a.bold(16,298,b('Ğ§HCfXÎ õ:'),448,18)for T=1,4 do local c1=e.hint and e.hint.m==a.year*12+a.current()and e.hint.o==T
a.btn(8,324+(T-1)*52,464,47,(e.o==T and'â— 'or'â—‹ ')..F(q[6][T])..(c1 and b('qßHS Ô')or''),function()n.tx(function()e.o=T;return true end)end)end
a.btn(8,536,464,50,b('tFB õáq 2É'),function()O.stand(e)end)a.btn(8,591,228,46,e.v>=4 and b('Ğ‘*ÒÇØ[')or b('Ğ y+Fq ')..a.dollars(O.cost(e)),function()if e.v>=4 then return end;if d.cash<O.cost(e)then a.err=b('ùV@&OKe.');return end
n.tx(function()d.cash=d.cash-O.cost(e);e.v=e.v+1;return true end)end)a.btn(244,591,228,46,e.m and b('Ğ£]JFB&ÒS')or b('äğFB&ÒS'),function()n.tx(function()e.m=not e.m or nil;return true end)end)local bA=U(H[e.k][2]*(0.35+e.v*0.2)*(0.5+e.r/150))
a.btn(8,641,464,42,b('ÀE[Fq ')..a.dollars(bA),function()a.confirm(b('ÀE[FpfU?'),F(q[1])..'. '..b('şõ ')..a.dollars(bA)..'.',function()n.tx(function()d.cash=d.cash+bA;table.remove(o.l,o.i);o.i=nil;return true end)end,b('À'))end)
a.bottom(function()o.i=nil end);return
end
if a.filter==1 then
if#o.l==0 then a.wrap(b('ÿÍupI@õ^ ÔEÒAPGıÈhøÌE ÔOB]S:jï[oLJBEËVõÍGúê=YóVZfUAÓÆÌE[QiïõKÄKÄ,LQOhBF.'),220,444,26)end
local v={};for Q,g in ipairs(o.l)do v[g.k]=(v[g.k]or 0)+1;if v[g.k]==2 then o.net=o.net and v[o.net]and v[o.net]>=2 and o.net or g.k end end
local s,u=a.pager(628,#o.l,6)if next(v)and o.net and(v[o.net]or 0)>=2 then a.btn(8,562,464,54,b('÷F:ÜÏFAKÄSÌEÍ'),function()o.far=true;a.page=1 end)end
for f=s,u do local g=o.l[f];local c=208+(f-s)*58
a.card(8,c,464,53,function()o.i=f end)a.bold(20,c+5,F(H[g.k][1])..', '..h.title(h.Cities()[g.c]),440,18);a.text(20,c+29,b(' ')..g.r..b(' Â·  ')..a.dollars(g.last or 0)..(ce(g)>0 and b(' Â· ')or''),440,16)end
elseif not r then a.wrap(b('úÏ@F^Õ &WVåF õê.'),220,444,26)else
local c,t=208,{}for f,q in ipairs(H)do if a.year>=q[5]then t[#t+1]=f end end
local s,u=a.pager(628,#t,6)for P=s,u do local f=t[P];local q=H[f];do
a.btn(8,c,464,56,F(q[1])..' Â· '..a.dollars(q[2])..(i.class<q[4]and b('qDeÌEd*Ò')or b(' Â·  ')..a.dollars(q[3])..b('/')),function()if i.class<q[4]then O.open(f);return end
a.confirm(b('ú: ')..F(q[1])..'?',h.title(i)..'. '..b('Ğ¦ ')..a.dollars(q[2])..b('GĞ‘æ Ô=LB&ÒSwEL &O.'),function()if O.open(f)then a.filter=1 end end,b('ú'))
end);c=c+62 end end
end
a.bottom(a.back)end
n.reg('serv',{reset=function()o={l={}}end,week_end=dy,extra=function()return o end,setExtra=function(g)o=g or{};o.l=o.l or{}end,deal_cards=function(ae)ae[#ae+1]={#o.l>0 and b('ÿ: ')..#o.l..b(' Â·  ')..a.dollars(o.sum or 0)or b('úÏF rHIWÛï,CMõWÅT'),function()o.i,o.far=nil,nil;a.open('serv',#o.l>0 and 1 or 2)end}end,
screens={serv=cw},})
end
do
local a=n.V
local D,V,ah,G,U,A=n.math.fl,n.math.abs,n.math.min,n.math.max,n.math.round,n.math.clamp
local b=a.L
local h,aw,N,y,z=a.World,a.Civic,a.Know,a.Hero,a.Store
local j={edit='',lat=false,cap=true,walkMsg=nil,scaleCid=nil,scaleIdx=1,arch={}}
a.UI=j
local function L()return h.S(a.hero)end
local function bp()a.screen=L()and'place'or'map'end
function j.topBar(de)a.cut(0,0,480,78)a.statusLine()a.line(0,77,479,77);a.line(60,36,60,77)for l=0,2 do a.ink(15,46+l*9,30,4)end
a.hit(0,35,60,43,a.go('menu'),b('Ğœõ'))
local cm=a.weekday()a.bold(68,39,a.weekdays()[cm],130,18);a.text(68,58,a.stamp(0),130,16)a.hit(62,36,137,41,a.go('season'),b('ı'))if de and a.sel~=a.hero and h.routeSteps(a.sel)then
a.card(204,39,142,35,a.go('trip'))a.bold(206,46,b('ö '),138,19,true)
elseif a.Week then
local bH=a.Jobs and a.Jobs.current
local s,u=b('÷'),b('')if a.Trip and a.Trip.away()then s,u=b('öìÛêE'),b('~DfJ')elseif a.Runs and a.Runs.away()then s,u=b('ö '),b('ÕEïwi')
elseif not bH then s,u=b('Ğ‘æÓÃ'),b('~DfJ')elseif cm>5 then s,u=b('ö'),b('~DfJ')elseif bH.lastShiftDay==a.elapsed then u=b('')end
a.line(200,36,200,77)a.bold(208,39,s,122,18);a.text(208,58,u,122,16);a.bold(333,43,'â€º',16,24)
a.hit(201,36,150,41,a.go(a.Runs and a.Runs.away()and'run'or'week_plan'),b('À~DfJ'))end
j.skips(77)end
function j.live(v)if a.Runs and a.Runs.locked()then return end
if a.screen~='week_report'then j.from={a.screen,a.filter,a.page}end
a.Week.advanceTurn(v)
end
function j.resume()local aa=j.from
j.from=nil
if aa and n.screens[aa[1]]and a.person.alive then a.screen,a.filter,a.page,a.navFilter=aa[1],aa[2],aa[3],true
else a.screen=L()and'place'or'map'end
end
local cr={map={26,24,'A+B+B,G,<,<->-9-9.:.7.7/8/6/60404151313242222333232414150506160607/7/808/8/9.9.:/:.:.<-<-=.=.>->-?.?.@,@W@<@<A-A-B.B.C-C -C-D.D.F/F/G.G/G/H0H0I/I0I0J1J1K0K1K1L2L2M3M1M2M2N4N4O5O3O4O4P6P6Q8Q8R7R:R:S9S>S>T;THTCTCU@UBUBVBSCSASBSBRCRCQBQBPCPCOBO BOBNDNDMBMBLDLDKEKBKBJEJEIBIBHEHEGFGBGBFFFFGEGEKDKDNCNCTETESJSJRIRLRLQMQKQKPKQMQMPOPOOPONOOOONQNQMRMPMQMQLRLRKSKSJTJRJSJ SJSITITHUHSHTHTGUGUFTFUFUDVDVCUCUBVBVAUAUHTHTJSJSKRKRMQMQNPNPOOOOPMPMQLQLRJRJSHSHT>T>S:S:R8R8P8Q6Q6P5P5O4O4N3N3M2M2L1L1J 1J0J0H/H/F.F.A1A1B<B<C5C8C8D<D<E?E>E>F<F<G=G;G;H:H;H;G<G<E>E>DADAC?C@C@BABAAAD?D?E<E<@C@CAEAEBFBDBEBECFCFDHDHEIEGEHEHFIF IFIGJGJHJGIGIEHEHDFDFBEBE@@@@?>?>>?>=>==>====<;<;;<;:;::;::::9999899:9:;;;;<=<=>>>>@B@B>C>C=D=B=B<E<E;D;G;G<J<J=G=N=N>Q> Q>G>G?V?V>U>U=V=V<U<U:T:T9U9T9T8S8S7T7T6R6R5S5R5R4Q4Q3R3P3P2Q2O2O1P1N1N0O0M0M/K/K0K.L.I.I-J-E-I-I.K.K/M/M0N0N1O1O2P2P3Q3 Q3Q4R4R6S6S8T8T:U:U?Q?Q>N>N=J=J<G<G:E:F:F9H9H8I8H8H9G9G;E;E<D<D=C=C>B>B@.@.9/9/707051514242232314140606/8/808.9.9-<-<,@, @,@-B-A-A.@.@/A/A0@0@1A1A2?2?3A3A4?4?5>5A5A6>6>7A7A8>8>9=9A9A:=:'},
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
}function a.pic(aQ,g,c)local q=cr[aQ]if not q then return end
g,c=U(g)-q[1],U(c+a.oy)-q[2]for av in q[3]:gmatch('%S+')do
local i={av:byte(1,-1)}for f=1,#i do i[f]=i[f]-(i[f]>92 and 41 or 40)+(f%2==1 and g or c)end
if#i==4 then a.g:line(i[1],i[2],i[3],i[4])else a.g:polyline(i)end
end
end
function j.dock()local bC=a.ru and{'ĞšĞ°Ñ€Ñ‚Ğ°','ĞœĞµÑÑ‚Ğ¾','Ğ“ĞµÑ€Ğ¾Ğ¹','Ğ”ĞµĞ»Ğ°','Ğ”Ğ½ĞµĞ²Ğ½Ğ¸Ğº'}or{'Map','Place','Hero','Affairs','Journal'}local bD={'map','place','hero','deals','journal'}a.cut(0,704,480,96);a.line(0,705,479,705)for l=1,5 do
local g=(l-1)*96
local bK=(a.screen==bD[l])or(l==1 and a.screen=='world')a.hit(g,706,96,94,function()a.open(bD[l],1);a.layerKey=nil end,bC[l])if bK then a.ink(g+8,706,80,6)end
a.pic(l==3 and a.person and a.person.sex==2 and'lady'or bD[l],g+48,743)
if bK then a.bold(g,774,bC[l],96,16,true)else a.text(g,774,bC[l],96,16,true)end
end
end
function j.skips(e)if not(a.Week and a.person and a.person.alive and a.playing())then return false end
a.cut(351,35,129,e-35)for l,v in ipairs({1,7})do
local g=352+(l-1)*64
a.ink(g,35,2,e-35)a.hit(g,35,64,e-35,function()j.live(v)end,l==1 and b('ş')or b('ù'))local ab=D((35+e)/2)-9
for f=1,l do
local P,i=g+33-l*7+(f-1)*13,{}for x=0,10 do local av=1+ah(x,10-x)*2;local bq,k=P,P+av;if x%2==1 then bq,k=k,bq end;i[#i+1]=bq;i[#i+1]=ab-6+x;i[#i+1]=k;i[#i+1]=ab-6+x end
a.g:polyline(i)end
a.bold(g+2,ab+8,l==1 and b('ş')or b('ù'),61,15,true)end
return true
end
local function bY()local E=z and z.loadIndex()a.header('LIFE 17   /   '..n.ver)a.icon(240,160,2)a.bold(8,258,b('÷ '),464,29,true)
local aZ=E and E.slots[E.lastSlot or 0]local c=308
if aZ then
a.btn(8,c,464,76,b('ÀEÕÎs')..aZ.heroName..' Â· '..aZ.dateStr,function()z.loadSlot(aZ.sid)end)c=c+86
end
a.btn(8,c,464,70,b('ù '),function()a.Guide.newGame()end)
a.btn(8,c+78,464,62,b('÷ '),function()a.pending,a.nn,a.nd,a.start,a.draft=1,2,5,n.cfg.defaultStartYear or 1932,''a.candidate=nil;y.reroll()local o=a.Story
a.originPick=o and(1+D(a.now()/7)%#o.ORIGINS)or 1
a.screen=o and'origin'or'creator'
end)a.btn(8,c+148,228,62,b('÷'),a.go('slots'))a.btn(244,c+148,228,62,b('Ğœ  '),function()a.open('roster',2)end)if E and E.hasLegacy11 then
a.btn(8,c+218,464,56,b('ÀPeNÈ 1.1 (#')..tostring(E.legacySeed)..')',a.go('import11'))
end
a.btn(8,722,228,64,a.ru and'English'or'Ğ ÑƒÑÑĞºĞ¸Ğ¹',a.otherLang)a.btn(244,722,228,64,b('ı '),function()a.Guide.topic=nil;a.screen='help'end)end
local function cF()a.header(b('Ğœ   1.1'))
a.wrap(b('äÍTBIÚUV1.1GĞ˜ÔÆ Ñ„ÇLUhGıİÕÎ?'),84)a.btn(8,240,464,72,b('Ğ–ÎAßHÈr'),function()z.importLegacy11(true,1)end)
a.btn(8,328,464,72,b('úÏF M ~'),function()z.importLegacy11(false,2)end)a.bottom(a.go('start'))end
local function cT()local E=z.loadIndex()a.header(b('÷'))local be=a.playing()for S=0,5 do
local c=70+S*100
local p=E.slots[S]a.card(8,c,464,94)a.bold(18,c+8,S==0 and b('Ğ')or(b('Ğ¯ ')..S),130,18)if p then
a.bold(150,c+8,p.heroName..' Â· '..a.dollars(p.money),310,18)a.text(18,c+32,p.dateStr..' Â· '..p.placeName,440,17)
else
a.text(150,c+8,b(''),310,18)end
if p then
a.btn(14,c+54,148,36,b('ú'),function()if S~=0 and E.slots[0]then
a.confirm(b('úÏF àØ ')..S..'?',b('Ğ¢ØÑ‰ ëA HIÚUdOpe=ßHGĞ•JR=D=,B=ã~pËVÁAB]ÃÙõ àØ.'),function()z.loadSlot(S)end,b('ú'))
else z.loadSlot(S)end
end)end
if be and S>0 then
a.btn(p and 166 or 14,c+54,148,36,b('ÿ'),function()local function a6()if z.saveSlot(S,true)then a.err=b('ÿTA àØ ')..S..'.'end end
if p then a.confirm(b('ÀPZF àØ ')..S..'?',p.heroName..', '..p.dateStr..b('GĞ­&puLàO.'),a6,b('À'))else a6()end
end)end
if p and(S>0 or not be)then
a.btn(318,c+54,148,36,b('Ğ£'),function()a.confirm(b('Ğ£[JFBIÚU?'),p.heroName..', '..p.dateStr..b('GöPÙF SdOÇ*.'),function()z.deleteSlot(S)end,b('Ğ£'))
end)end
end
a.bottom(a.go(be and'menu'or'start'))end
local function cQ()local E=z.loadIndex()a.header(b('ı'))a.tabs({b('Ğ“'),b('Ğœ'),b('Ğ‘Ñ„')})local t={}if a.filter==1 then for aD=1,E.nextHid do t[#t+1]=E.heroes[aD]end
elseif a.filter==2 then for dA=1,E.nextWid do t[#t+1]=E.worlds[dA]end
else for l=#E.bios,1,-1 do t[#t+1]=E.bios[l]end end
local s,u=a.pager(640,#t,5)if#t==0 then
a.wrap(a.filter==1 and b('ÿÍuQh EWYHÏÊBIUoA r[Hr.')
or a.filter==2 and b('ÿÍuQhÈÏ,AìHÏÊjVëJ.')or b('ÿÍuR×ÙhİËVëU.'),240,444,28)end
for f=s,u do
local k=t[f]local c=212+(f-s)*84
a.card(8,c,464,76)
if a.filter==1 then
a.bold(18,c+10,k.name..', '..k.age,250,20)a.text(18,c+42,table.concat(k.stats,' Â· '),250,18)a.btn(276,c+12,92,52,b('Ğ˜'),function()a.candidate=z.loadHeroTemplate(k.hid);a.draft='';a.originPick=1;a.screen='new'end)
a.btn(372,c+12,92,52,b('Ğ£'),function()a.confirm(b('Ğ£ ?'),k.name..b('LàOL MHoÅGäãVëUR×Ùh.'),function()z.deleteHeroTemplate(k.hid)end,b('Ğ£'))
end)elseif a.filter==2 then
a.bold(18,c+10,k.label..'  Â·  '..k.baseYear,300,20)a.text(18,c+42,b('÷: ')..k.nations..' Â· '..b(' ')..k.sizeId,300,18)a.btn(326,c+12,138,52,b('ö'),function()a.draft=tostring(k.seed);a.pending=k.sizeId;a.mode=k.profile
a.nn=k.nations;a.nd=k.density;a.pendingChance=k.chance;a.start=k.baseYear
a.candidate=nil;a.Guide.hid=nil;a.screen='pick'end)else
a.bold(18,c+10,k.name..' ('..k.years..')',440,20)a.text(18,c+42,k.epitaph,440,18)a.hit(8,c,464,76,function()j.bio=k.sid;a.screen='bio'end)
end
end
a.bottom(a.go(a.playing()and'menu'or'start'))end
local function cx()local du=j.bio and z.readCompletedBio(j.bio)a.header(b('ÀEë& ë'))a.wrap(du or b('tETNÇBIUJu.'),80,444,26)
a.bottom(function()a.open('roster',3)end)end
local function cM()a.draft=a.draft or''a.mode=a.mode or 1
a.start=A(a.start or 1932,n.cfg.minStartYear,n.cfg.maxStartYear)a.header(b('Ğœ')..(a.candidate and' Â· '..a.candidate.name or''))
a.text(16,70,b('ñ^ã~'),200,20)for l,bi in ipairs({-10,-1,1,10})do
local g=({8,92,304,388})[l]a.btn(g,96,84,58,(bi>0 and'+'or'')..bi,function()a.start=A(a.start+bi,n.cfg.minStartYear,n.cfg.maxStartYear)end)
end
a.bold(180,110,tostring(a.start),120,27,true)local bT=({{30,20},{40,30},{50,40},{60,50}})[a.pending or 1]a.btn(8,166,464,56,b('ı: ')..({b(''),b(''),b(''),b('')})[a.pending or 1]..' ('..bT[1]..' Ã— '..bT[2]..')',function()
a.pending=(a.pending or 1)%4+1
end)a.btn(8,228,464,56,b('ı: ')..h.profiles()[a.mode],function()a.mode=a.mode%4+1 end)a.btn(8,290,228,56,b('÷: ')..(a.nn or 2),function()a.nn=(a.nn or 2)%6+1 end)a.btn(244,290,228,56,b('ñEÕs')..({[2]=b(''),[3]=b(''),[5]=b(''),[7]=b(''),[9]=b('')})[a.nd or 5],function()local v=a.nd or 5;a.nd=v==2 and 3 or v==9 and 2 or v+2 end)
a.text(16,362,b('ı : ')..(a.draft==''and b('')or a.draft),300,20)a.btn(326,352,146,44,b('÷'),function()a.draft=''end)for f=1,10 do
local B=f%10
a.btn(8+(f-1)%5*93,402+D((f-1)/5)*58,92,56,B,function()
if#a.draft<7 then a.draft=a.draft..B end
end)end
a.wrap(b('úêL H VYA[KÁRêL H VáGĞœTDVEïF.'),528,444,24)a.btn(8,722,148,66,b('ù'),a.go('pick'))
a.btn(164,722,308,66,a.Story and b('ş: ')or b('äãF ë'),function()if not a.candidate then y.reroll()end
if a.Story then a.originPick=a.originPick or 1;a.screen='origin'else j.startLife()end
end)end
local function cz()
local d=a.candidate or y.reroll()local ag=y.freePoints(d)a.header(b('Ğ“'))a.card(8,66,464,114)y.portrait(18,70,d,0.95)a.bold(130,74,d.name,336,22)a.text(130,104,(d.sex==1 and b('Ğœ.')or b('Ğ–.'))..' Â· '..a.years(d.age),210,18)
a.btn(130,132,165,44,b('Ğ˜'),function()j.edit=d.name;j.lat=not a.ru;j.cap=true;a.screen='letter'end)a.btn(300,132,164,44,b('ö'),a.go('face'))a.hit(12,68,112,108,a.go('face'),'face')a.btn(8,186,148,48,b('÷'),y.reroll)
a.btn(160,186,148,48,b('À'),function()d.sex=3-d.sex;d.look=a.Face.random(d.sex);if not d.custom then y.rollName(d)end end)a.btn(312,186,78,48,b('-1 '),function()d.age=A(d.age-1,18,65)end)a.btn(394,186,78,48,b('+1 '),function()d.age=A(d.age+1,18,65)end)
local dk=y.statNames()local bG=a.ru and{'ÑĞºĞ¾Ğ»ÑŒĞºĞ¾ Ğ¼Ğ¾Ğ¶Ğ½Ğ¾ ÑƒĞ½ĞµÑÑ‚Ğ¸','Ğ±Ğ¾Ğ´Ñ€Ğ¾ÑÑ‚ÑŒ Ğ² Ğ¿ÑƒÑ‚Ğ¸ Ğ¸ Ğ½Ğ° ÑĞ¼ĞµĞ½Ğµ','Ñ€ĞµĞ¼ĞµÑĞ»Ğ¾ Ğ¸ Ğ²Ğ¾Ğ¶Ğ´ĞµĞ½Ğ¸Ğµ','ÑƒÑ‡Ñ‘Ğ±Ğ° Ğ¸ ĞºĞ¾Ğ½Ñ‚Ğ¾Ñ€Ñ‹','Ğ»ÑĞ´Ğ¸, Ñ‚Ğ¾Ñ€Ğ³Ğ¾Ğ²Ğ»Ñ, Ğ²Ñ‹Ğ±Ğ¾Ñ€Ñ‹','Ğ¿Ğ¾Ğ¸ÑĞº Ğ¸ ÑƒĞ´Ğ°Ñ‡Ğ°'}or{'how much you can carry','energy on the road and at work','crafts and driving','study and offices','people, trade, elections','searching and luck'}
for l=1,6 do
local c=246+(l-1)*66
a.bold(14,c+6,dk[l],220,20)a.text(14,c+32,bG[l],222,16)a.btn(240,c,64,56,'-',function()d.stats[l]=G(1,d.stats[l]-1)end)a.bold(306,c+15,tostring(d.stats[l]),94,24,true)a.btn(404,c,66,56,'+',function()if ag<=0 then a.err=b('÷]ÃÆRYDO:jVH-U.')
elseif d.stats[l]<9 then d.stats[l]=d.stats[l]+1 end
end)end
a.bold(12,656,b('÷]ÃÆRYs')..ag,456,21,true)a.btn(8,722,148,66,b('ù'),function()a.candidate=nil;a.screen='pick'end)a.btn(164,722,308,66,b('÷IUF E'),function()
if ag>0 and not d.warned then d.warned=true;a.err=b('ú×JuB]ÃÆRÅGäËVÑ‰ÁÓWåJ &L^Õ.');return end
local aD=z.saveHeroTemplate(d,a.Face.of(d))if aD then a.Guide.hid=aD;a.candidate=nil;a.screen='pick'end
end)end
function j.createLife()local d=a.candidate or y.reroll()local I=D(a.now())n.resetState()a.seed=tonumber(a.draft)or(1+(I*7+74219)%999983)if a.seed==0 then a.seed=1 end
a.hr=1+(a.seed*31+I)%99991
a.profile=a.mode or 1;a.chance=a.pendingChance or 6
a.nations=a.nn or 2;a.density=a.nd or 5
a.base=a.start or 1932;a.year=a.base;a.date(7);a.day=1;a.hour,a.minute=8,0;a.elapsed=0
a.atlasMode,a.debug,a.boat,a.car=false,false,false,false
a.logbook,a.logPages,a.pressPages={},0,0
a.gv=2
j.arch,j.walkMsg={},nil
z.newGame()a.inGame=true
h.resize(a.pending or 1)h.gen()y.spawn(d)a.candidate=nil
h.updateRoutes()a.nav,a.savedDay,a.saveTaps={},0,0
a.dirty=true
a.open('place',1)z.saveSlot(0,true)if a.Story and a.Story.pending then a.screen='story'end
end
local function bO()
j.createLife()if a.Past and#a.Past.before>1 then a.open('life',2)end
end
function j.startLife()local E=z.loadIndex()local p=E.slots[0]if p then
a.confirm(b('äãFòõ ë?'),p.heroName..', '..p.dateStr..b('sÑ& ë zËA HIÚULdOpe=GĞ§HR×Î ÁWZoA àØA û÷IÚUí'),bO,b('äãFòõ'))
else bO()end
end
local function cI()a.header(b('Ğ˜ '))a.card(10,74,460,66)a.bold(18,94,j.edit..'_',444,24,true)local c8=j.lat and'abcdefghijklmnopqrstuvwxyz'or'Ğ°Ğ±Ğ²Ğ³Ğ´ĞµÑ‘Ğ¶Ğ·Ğ¸Ğ¹ĞºĞ»Ğ¼Ğ½Ğ¾Ğ¿Ñ€ÑÑ‚ÑƒÑ„Ñ…Ñ†Ñ‡ÑˆÑ‰ÑŠÑ‹ÑŒÑÑÑ'local dw=j.lat and'ABCDEFGHIJKLMNOPQRSTUVWXYZ'or'ĞĞ‘Ğ’Ğ“Ğ”Ğ•ĞĞ–Ğ—Ğ˜Ğ™ĞšĞ›ĞœĞĞĞŸĞ Ğ¡Ğ¢Ğ£Ğ¤Ğ¥Ğ¦Ğ§Ğ¨Ğ©ĞªĞ«Ğ¬Ğ­Ğ®Ğ¯'
local bM=j.cap and dw or c8
local bB=j.lat and 1 or 2
local function bd(az)local Q,bs=j.edit:gsub('[^\128-\191]','')if bs<24 then j.edit=j.edit..az;j.cap=(az==' 'or az=='-')end
end
for m=1,#bM/bB do
local az=bM:sub(1+(m-1)*bB,m*bB)a.btn(6+((m-1)%7)*67,156+D((m-1)/7)*68,66,66,az,function()bd(az)end)
end
a.btn(8,510,102,60,j.lat and'ĞĞ‘Ğ’'or'ABC',function()j.lat=not j.lat end)a.btn(114,510,96,60,j.cap and'abc'or'ABC',function()j.cap=not j.cap end)a.btn(214,510,168,60,b('À'),function()bd(' ')end)a.btn(386,510,86,60,'-',function()bd('-')end)
a.btn(8,576,224,60,b('úŞNÎ'),function()j.edit='';j.cap=true end)a.btn(238,576,234,60,b('Ğ£'),function()j.edit=j.edit:gsub('[^\128-\191][\128-\191]*$','')end)a.btn(8,646,168,68,b('ú'),a.go('creator'))a.btn(182,646,290,68,b('Ğ“'),function()
local p=j.edit:match('^%s*(.-)%s*$')if p~=''and a.candidate then a.candidate.name=p;a.candidate.custom=true end
a.screen='creator'end)end
local function bX()local aL=(a.screen=='world')h.prepare()h.showmap(aL)j.topBar(true)local bb=a.ink
local dj={
{function(g,c)a.pic('flag',g,c)end,a.go('spots'),b('Ğœ ')},{function(g,c)a.pic('layers',g,c)end,a.go('layers'),b('÷ ')},{function(g,c)bb(g-10,c-1,21,3);bb(g-1,c-10,3,21)end,function()if aL then a.screen='map';return end
local r=h.S(a.sel)if r and not h.Cities()[r].ghost and a.Town then a.Town.show(r);a.Town.back='map'else a.err=b('Ğ‘JèAT H*YÌE[LKPU:B=ã~^áo^RêLD.')end
end,b('Ğ‘')},
{function(g,c)bb(g-10,c-1,21,3)end,a.go('world'),b('ş')},{function(g,c)a.pic('aim',g,c)end,function()a.sel=a.hero;a.center=a.hero;a.layerKey=nil;a.screen='map'end,b('ı ')}}for f,u in ipairs(dj)do
local c=327+49*(f-1)a.cut(422,c,52,45);a.card(422,c,51,44);a.hit(422,c,51,44,u[2],u[3])
u[1](448,c+22)end
a.cut(0,576,480,128);a.card(7,580,466,118)if h.drawMiniIcon then h.drawMiniIcon(a.sel,38,636)end
a.line(68,590,68,688)local i=h.city(a.sel)local r=h.S(a.sel)a.bold(78,588,i and h.title(i)or h.name(a.sel),222,22)local J=i and r and N.publicSummary(r)or nil
a.text(78,620,J and(J.popStr..' Â· '..J.econTag)or h.temp(a.sel),222,17)local aS=h.routeSteps(a.sel)local bg=(J and J.badge and J.badge~='')and(' Â· '..(J.badge:match('^[^Â·]+ Â·[^Â·]+')or J.badge):gsub(' $',''))or''a.text(78,652,a.sel==a.hero and(b('ö ')..bg)
or(aS and aS>0)and(b(' ')..math.ceil((h.routeCost(a.sel)or 5)/5)..b(' ')..bg)or(b('YÇwÖ')..bg),222,16)if a.sel==a.hero then
a.btn(306,586,160,104,L()and b('ö ')or b('À'),function()a.open('place',1)end)
else
a.btn(306,586,160,50,i and b('úÌEÍ')or b('ú'),a.go('inspect'))a.btn(306,640,160,50,b('Ğœ'),a.go('trip'))end
j.dock()end
local function ch(r,c,e)local K=N.cityScale(h.Cities()[r])for l,x in ipairs(K)do
a.bold(14,c+5,x[2],170,19)for f=1,10 do
local g=188+(f-1)*20
if f<=x[3]then a.ink(g,c+8,16,14)else a.box(g,c+8,16,14)end
end
a.bold(394,c+4,tostring(x[3]),40,21,true)a.bold(446,c+12,'â€º',22,26)a.text(14,c+31,x[4],424,17)a.line(14,c+e-1,466,c+e-1)a.hit(0,c,480,e,function()j.scaleCid,j.scaleIdx=r,l;a.screen='city_item'end,x[2])
c=c+e
end
return c
end
local function cy()local r=j.scaleCid or L()or 1
local i=h.Cities()[r]local K=N.cityScale(i)local x=K[A(j.scaleIdx or 1,1,G(1,#K))]if not x then bp();return end
a.header(x[2],h.title(i))for f=1,10 do
local g=16+(f-1)*37
if f<=x[3]then a.ink(g,84,31,30)else a.box(g,84,31,30)end
end
a.bold(390,84,x[3]..'/10',80,26,true)local c=a.wrap(x[4],134,444,30)+10
a.bold(16,c,b('À '),448,19)c=a.wrap(x[5],c+28,444,27)+14
a.bold(16,c,b('Ğ§HßH =ËKAy'),448,19)
c=a.wrap(x[6],c+28,444,27)+14
local a_=L()and i.cells[1]and h.city(a.hero)if a_ and L()~=r and a_.d then
local ab=N.cityScale(a_)[j.scaleIdx]if ab then
a.text(16,c,b('şBIÚUW')..h.title(a_)..': '..ab[3]..'/10',448,19)
c=c+36
end
end
if L()==r then
for Q,s in ipairs(x[7]or{})do
if n.screens[s[2]]then
a.btn(8,c,464,62,s[1],function()a.open(s[2],s[3]or 1)end)c=c+70
end
end
end
a.btn(8,620,228,58,'â€¹ '..(K[(j.scaleIdx-2)%#K+1][2]),function()j.scaleIdx=(j.scaleIdx-2)%#K+1 end)
a.btn(244,620,228,58,K[j.scaleIdx%#K+1][2]..' â€º',function()j.scaleIdx=j.scaleIdx%#K+1 end)a.bottom(function()if L()==r then a.open('place',2)else a.screen='inspect'end end)end
local function cG()local l=a.sel;local i=h.city(l);local r=h.S(l)
a.header(i and h.title(i)or h.name(l),h.title(h.country(l))..' Â· '..h.temp(l))if i and r then
local J=N.publicSummary(r)if i.ghost then
a.wrap(table.concat(J.lines,' '),84,444,27)elseif J.lvl>=1 then
ch(r,68,59)a.text(16,546,(J.lvl>=2 and''or b('t ïOLBG'))..J.popStr..' Â· '..((i.now or 0)>0 and h.product(i,1)or b('~ÅL Ñ„P')),448,17)
else
a.wrap(b('úÌEÍQÖDàSÇLNT:KzY,L ïORDÁÇC.'),84,444,28)a.wrap(J.lines[2]..' '..J.lines[4],200,444,27)end
if a.sel~=a.hero then
a.btn(8,590,228,62,b('À'),a.go('trip'))a.btn(244,590,228,62,b('Ğ‘'),function()a.open('transit',1)end)end
else
local aT=h.W(l)local c=a.wrap((aT==0 and b('úÏHVir')or aT and b('ú')or(h.terrain(l)..', '..h.cover(l)))..'. '..h.climate(l)..'.',84,444,28)+14
local aL=a.Great and a.Great.note(l);if aL then c=a.wrap(aL,c,444,27)+10 end
if aT and h.routeSteps(l)then a.wrap(b('ÀFBõ[ åF:Q *,Q iNLJ^B] XGĞ›ÁKPË H*YA iEWòà@F^DÁÇ*:LêowdPïpOX.'),c,444,27)
elseif aT==0 then a.wrap(b('÷Á=A[wÌ+&GÀYÇİÖL ~PDVIÎGÀPIFh iT^ X,CEÔÕLQ&LJBiÁHWåJÌEw×HTAJ.'),c,444,27)
elseif aT then a.wrap(b('Àr=A[GÀYÇİÖ:RÔËVPS,LÑ‰ËViNLJ XØGöB*Æ iEREpPZO,L H[wEïìEà.'),c,444,27)
else a.wrap(b('ÿÍuDHDVëÁGĞœTİÖ^]LJÓÎ ~P.'),c,444,27)end
if a.sel~=a.hero and h.routeSteps(a.sel)then a.btn(8,590,464,62,h.W(l)and b('úIÎhBõ[')or b('tÖBõ['),a.go('trip'))end
end
a.bottom(a.go('map'))end
local function cV()local d=a.person;local r=L();local i=h.city(a.hero)if not r or not i or i.ghost then bp();return end
local ag=a.Week.minutesLeft()a.header(b('À'),h.title(i)..b('qB]ÃT ')..D(ag/60)..b('  ')..ag%60 ..b(' '))
a.wrap(j.walkMsg or b('ı[pÙF? öÁ ÍuBHËArUsY[RTìËh,R×Oh H*YBF.'),76,444,26,4)local function W(a0,bh,bm,_)return function()
if bm>0 and d.energy<bm+5 then a.err=b('ùV@&OdENGîou.');return end
if d.cash<bh then a.err=b('ù ')..a.dollars(bh)..'.';return end
if not a.Week.spend(a0)then return end
n.tx(function()d.cash=d.cash-bh;d.energy=G(0,d.energy-bm);_()end)
end
end
local function as(c_,dc,dl)d.satiety=A(d.satiety+c_,0,100);d.mood=A((d.mood or 60)+dc,0,100);d.stress=A((d.stress or 0)+dl,0,100)end
local K={}local function ai(ds,dm,_)K[#K+1]={ds,dm,_}end
ai(b('úirFhLİàFÊåÅ'),b('1Éqj=OVøe^ ë*ÁLÓÃ'),W(60,0,4,function()
as(0,3,0)local a5=a.Items and a.Items.weeklyRoomRent(i)or 8
N.record(r,'rent','$'..a5..b('/'),b(''),true)local dx=U((aw.meanWeeklyWage(i)or 20)*(aw.econState(i).mult or 1))local b7=(i.now>0 and(h.product(i,1)..', ')or'')..b(' $')..dx..b('  õ')
N.record(r,'jobs',b7,b('ÑŠ'),true)j.walkMsg=b('ı=B[õQ $')..a5..b('ADfõGäwRÑŠzUs')..b7..b('GÿTAKÚU.')
end))ai(b('Ğ yEÎİÔë'),b('30Èq =YN]Lò]N'),W(30,0,2,function()local a4=a.Social and a.Social.townPeople(r)or{}local M=a4[(D((a.hour or 8)*2+(a.minute or 0)/30)+(a.elapsed or 0))%G(1,#a4)+1]
local aQ=M and M.name or aw.mayor({originId=r*7+a.day%5})if M then a.Social.bond(M,5)else N.addContact(aQ,b(''),r,0)end
local aB=a.Events and a.Events.here(r)[1]local bU=i.services and i.services[3]and i.services[3].open>0 and b('Ã*UøÓÃ&O,éÁÜ $6')or b('Ã*UøDOWzÎh æçBf')
N.record(r,'clinic',bU,aQ,false)local cd=a.Events and a.Events.news
j.walkMsg=aQ..': Â«'..(aB and(a.Events.title(aB)..b('GĞ•Ñ‰ÁDf* ')..aB.left..b('. '))or cd and(b('÷? ')..cd..'. ')or'')..b('ĞœÑ   ')..aw.mayor(i)..b(',  ')..bU..'Â».'
end))ai(b('÷'),b('45 , $2 Â·  +42'),W(45,2,0,function()as(42,5,0);j.walkMsg=b('ñŞBL zG÷&X oz.')end))ai(b('ÀLJ^P='),b('1ÉqDPó -10'),W(60,0,0,function()as(-2,6,-10);j.walkMsg=b('Ğ§ydæBÅGñX@ =.')end))
ai(b('Ğ‘'),b('1É 30ÈW$4qDPó -18Wõê'),W(90,4,0,function()as(12,10,-18)local M=a.Social and a.Social.townPeople(r)[4]if M then a.Social.bond(M,4)end
j.walkMsg=M and(b('ÿBHYÓS]+Jus')..M.name..'.')or b('Ğ¨TWoX,DHDØ[ÇBË.')
end))if i.class>=2 then
ai(b('Ğ '),b('1  30 , $9 Â·  +65, '),W(90,9,0,function()as(65,16,-14)if a.Politics and d.dineDay~=a.elapsed then a.Politics.addFame(r,2);d.dineDay=a.elapsed end
j.walkMsg=b('Ğ‘~BMPFWÖÈMGöypUJ.')end))end
if not(a.Jobs and a.Jobs.current)then
ai(b('tÁÑ‰=sÄÎ,òÎWYF'),b('4ÉWÃEF -24q $3WIAKe'),function()
if d.oddDay==a.elapsed then a.err=b('÷SğÊjèQIÃ&J.');return end
W(240,0,24,function()d.oddDay=a.elapsed;d.cash=d.cash+3;as(-12,-2,3);y.gainCraft(d,4,1)j.walkMsg=b('Ğ§OVy^òïGÿ~ÖJBIs$3.')
end)()end)elseif i.services and i.services[1]and i.services[1].open>0 then
ai(b('Ğ§'),b('2  Â·  -6, Á +1'),W(120,0,4,function()as(-4,3,-6)if d.readDay~=a.elapsed then d.readDay=a.elapsed;y.gainCraft(d,11,1);a.Odds.read(1);a.Odds.grow(4,2)end
j.walkMsg=b('Ğ¢=W~WH×çUï.')end))end
if a.Scene then ai(b('tIÃÅ'),b('ÕM^BSğWÛÅ,Bæ=ÓÃ&'),a.go('gigs'))end
for f,x in ipairs(K)do
local c=184+(f-1)*63
a.card(8,c,464,58,x[3])a.bold(18,c+6,x[1],440,20)a.text(18,c+32,x[2],440,17)end
a.bottom(a.go('place'))end
local function cv(d)a.bold(16,88,h.name(a.hero),448,24)local ak=a.Week
a.text(16,122,b('öVSE[q ')..h.temp(a.hero),448,18)
local i=h.city(a.hero)if i and i.ghost then a.text(16,148,b('ñEpEeGù ~],D õÍ.'),448,17)end
a.btn(8,184,464,68,b('À: 2 ,  +')..(n.cfg.napEnergy or 12),function()
if d.napDay==a.elapsed then a.err=b('öHEé@pKeBÇéËGtIòà@F.');return end
if not ak.spend(120)then return end
d.napDay=a.elapsed;d.energy=A(d.energy+(n.cfg.napEnergy or 12),0,100)
end)a.btn(8,260,464,68,d.tent and b('ùà@FAC~')or b('ùà@FQÜÏÇÃ'),function()ak.advanceTurn(1)end)a.btn(8,336,464,68,b('Ğ›ÎQØ'),function()a.open('transit',3)end)
if(d.rations or 0)>0 then
a.btn(8,412,464,68,b('÷ÑŠåFCÁ,R×Xu ')..d.rations,function()j.eatRation()end)end
local x,cn=y.illnessRisk(d,d.tent and'tent'or'open')a.wrap(b('Ğ pÃzFpòs')..D(x/10)..','..x%10 ..'%'..(#cn>0 and(' ('..table.concat(cn,', ')..')')or'')..'.',500,444,25)
end
function j.eatRation()local d=a.person
if(d.rations or 0)<1 then a.err=b('À .');return end
if d.satiety>=95 then a.err=b('ö .');return end
n.tx(function()d.rations=d.rations-1;d.satiety=A(d.satiety+40,0,100)end)
end
function j.takeMeds()local d=a.person
if(d.meds or 0)<1 then a.err=b('Ğ›MNDO.');return end
if(d.illness or 0)==0 then a.err=b('î ÕEóGĞ›MN]éSËhQè.');return end
n.tx(function()d.meds=d.meds-1;d.illness=d.illness-1;y.heal(d,8)end)
a.err=d.illness==0 and b('î ÕEó.')or b('÷&X zà.')end
local function cP()j.topBar(false)local d=a.person
local r=L()local i=h.city(a.hero)if not i or i.ghost then cv(d);j.dock();return end
if a.Doom and a.Doom.door()then a.screen='scene';return end
N.onArrive(r)local J=N.publicSummary(r)local aB=a.Events and a.Events.here(r)[1]a.bold(16,84,h.title(i),448,24)a.text(16,118,J.popStr..' Â· '..J.econTag..' Â· '..h.temp(a.hero)..(aB and(' Â· '..a.Events.title(aB))or''),448,18)
a.tabs({b('ı'),b('úÌEÍ'),b('Ğ›õ'),b('À')},{[4]=function()a.Town.show(r)end})if a.filter==1 then
local m,ad,aI=a.Jobs and a.Jobs.current,a.Items,a.Biz
local a5=ad and ad.weeklyRoomRent(i)or 8
local c3=d.housing=='hotel'and b('ø')or d.housing=='relatives'and b('ó ëÁV EÆ')or d.housing=='own'and b(' ')
or ad and ad.lease and('$'..ad.lease.weekly..b('  õ'))or(b('ÏDO!Ü $')..G(3,U(a5*0.65)))local dr={{b('À'),b('[,ÜWõê'),a.go('go_walk')},a.Trip and a.Trip.cur and{b('ıÛêEM'),b(' ')..a.Trip.cur.p..b('  ')..a.Trip.cur.n,'mission'}or{b('Ğ '),m and('$'..m.weeklyPay..b('  õ'))or b('@MÌE['),'jobs'},
{b('Ğ–Á'),c3,'housing'},{b('Ğœ'),b('[,RÍ[WU,Q[Å'),'shop'},{b('Ğ‘ø'),(d.illness or 0)>0 and b('ód*Æ:pêo')or b('Á  $6'),'clinic'},
{b('Ğ£Á'),a.EduLaw and a.EduLaw.course and b(' Á')or b('ØLKX'),'edu_law',1},{b('Ğ‘'),b('fËLC~oë'),'edu_law',2},{b('Ğ '),a.Politics and a.Politics.mayorCid==r and b(' ')or b('ÑLÊÃÏ'),'politics'},
{b('ö'),b('O,QÅWH'),'transit',1},{b('÷Á '),aI and#aI.firms>0 and(b(' ')..a.dollars(aI.firms[1].cash))or b(' XMwp]['),'business',aI and#aI.firms>0 and 1 or 2},
{b('ı'),b('×ÅWZW+'),'underworld',1},{b('Ğ“'),a.Press.fresh()and b('ëòPW$1')or b('TP Øe'),function()a.Press.view=nil;a.open('press',1)end},
}local f=0
for Q,a8 in ipairs(dr)do
local ac=a8[3]if type(ac)=='function'or n.screens[ac]then
local g=8+f%2*234;local c=207+D(f/2)*82
f=f+1
a.card(g,c,230,76,type(ac)=='function'and ac or function()a.open(ac,a8[4]or 1)end)a.bold(g+12,c+12,a8[1],208,21)
a.text(g+12,c+44,a8[2],210,17)end
end
elseif a.filter==2 then
ch(r,207,61)else
local a4=a.Social and a.Social.townPeople(r)or{}for l,M in ipairs(a4)do
local c=208+(l-1)*82
a.card(8,c,464,76,function()a.Social.openTalk(M)end)a.Face.who(13,c+4,0.62,M)
a.bold(84,c+8,M.name,238,20)a.text(84,c+34,M.role..' Â· '..a.lower(M.place),356,17)a.box(330,c+14,90,12);a.ink(332,c+16,D(86*A(M.trust,0,100)/100),8)a.text(84,c+54,a.Social.friendTier(M.trust),290,16)a.bold(446,c+22,'â€º',22,28)end
a.btn(8,624,464,62,b('ĞœÑ: ')..aw.mayor(i),function()N.record(r,'mayor',aw.mayor(i),b('Á'),true)if n.screens.politics then a.screen='politics'end
end)end
j.dock()end
local function cE()j.topBar(false)
local d=a.person
y.portrait(404,80,d,0.62);a.hit(398,79,80,72,a.go('face'),'face')a.bold(16,84,d.name..', '..y.age(d),380,24)a.text(16,118,(d.illness or 0)>0 and y.illName(d.illness)or a.Past and a.Past.standing()or'',380,18)a.tabs({b('÷'),b('Ğ£'),b('÷'),b('÷')})
if a.filter==1 then
local m=a.Jobs and a.Jobs.current
local bt=a.Politics and a.Politics.mayorCid>0
local dd=bt and h.Cities()[a.Politics.mayorCid]local c2=d.housing=='hotel'and b('SNUø,R~à=')or d.housing=='relatives'and b(' EÆWå~T')
or d.housing=='rent'and a.Items and a.Items.lease and((a.Items.lease.kind=='dorm'and b('Ñ‰, $')or b('Y=&W$'))..a.Items.lease.weekly..b('  õ'))or d.housing=='own'and b(' ')or d.tent and b('')or b(' ')
a.card(8,208,464,60,bt and a.go('politics')or function()a.open('jobs',1)end)a.text(18,216,b('Ğ '),100,17)a.bold(18,238,bt and(b('ĞœÑ, ')..h.title(dd)..', $'..a.Politics.mayorSalary())or m and((m.posTitle or d.jobTitle or'')..', $'..m.weeklyPay..b('  õ'))or b('æÓÃ'),420,19)
a.bold(446,222,'â€º',22,28)a.card(8,276,464,60,function()if L()then a.screen='housing'else a.err=b('Ğ–*ÁLÑ‰AÌEÍ.')end end)a.text(18,284,b('Ğ–Á'),100,17)a.bold(18,306,c2,420,19)a.bold(446,290,'â€º',22,28)
a.bar(352,b('ÿ  â€º'),d.health,100)a.hit(8,346,464,36,a.go('body'),b('ÿ'))a.bar(386,b('Ğ‘'),d.energy,100)a.bar(420,b('÷'),d.satiety,100)a.bar(454,b('ù  â€º'),d.stress or 0,100)
a.hit(8,448,464,36,a.go('nerves'),b('ù'))a.bar(488,b('äNEU'),d.mood or 60,100)local q=a.Week and a.Week.diagnose(d)if q and q.btn then
a.wrap(q.body,524,444,22,4)a.btn(8,622,464,62,q.btn,q.act)else
a.wrap(b('öÁAQ:òzL [QÏ@õ^ÄØ.'),530,444,25)
a.btn(8,622,464,62,b('À~DfJsoL ['),a.go('week_plan'))end
elseif a.filter==2 then
local at={}for w=1,y.craftCount()do local B=y.craftLevel(d,w);if B>0 then at[#at+1]={w,B}end end
table.sort(at,function(g,c)if g[2]==c[2]then return g[1]<c[1]end;return g[2]>c[2]end)
local cW=a.ru and{'Ğ³Ñ€Ğ°Ğ¼Ğ¾Ñ‚Ğ½Ğ¾ÑÑ‚ÑŒ','ÑˆĞºĞ¾Ğ»Ğ°','ÑƒÑ‡Ğ¸Ğ»Ğ¸Ñ‰Ğµ','ÑƒĞ½Ğ¸Ğ²ĞµÑ€ÑĞ¸Ñ‚ĞµÑ‚'}or{'literacy','school','college','university'}a.text(16,210,b('úI@Us')..cW[d.edu or 1]..b(' Â·  ')..(d.weeksExp or 0)..b(' .'),448,18)
local c=240
if#at==0 then c=a.wrap(b('Ğ ÁQMDOGúUÓN^ÓÃoWÈNE (ĞœåH â†’ Ğ›õê)L^ Ø.'),244,444,26)+6 end
local s,u=a.pager(398,#at,3)for f=s,u do
local w,B=at[f][1],at[f][2]a.bold(16,c,y.craftName(w),250,19)a.text(270,c,y.craftRankTitle(B),110,17)a.bold(384,c,'+'..y.craftWageBonusPct(d,w)..'% $',88,18)a.box(16,c+27,448,12);a.ink(18,c+29,D(444*A(B,0,100)/100),8)c=c+50
end
local aR=y.statNames()
a.line(14,456,466,456)for l=1,6 do
local a9=462+(l-1)*32
a.text(16,a9,aR[l],176,19)for f=1,10 do local g=198+(f-1)*20;if f<=d.stats[l]then a.ink(g,a9+4,16,14)else a.box(g,a9+4,16,14)end end
a.bold(404,a9,tostring(d.stats[l]),60,20,true)end
a.btn(8,656,464,44,b('ôË:jEe ')..a.Odds.level(),function()a.Odds.said=nil;a.open('train',1)end)
elseif a.filter==3 then
local aR=a.ru and{[0]='ĞšĞ°Ñ€Ğ¼Ğ°Ğ½Ñ‹','Ğ¡ÑƒĞ¼ĞºĞ° Ñ‡ĞµÑ€ĞµĞ· Ğ¿Ğ»ĞµÑ‡Ğ¾','Ğ“Ğ¾Ñ€Ğ¾Ğ´ÑĞºĞ¾Ğ¹ Ñ€Ğ°Ğ½ĞµÑ†','ĞŸĞ¾Ñ…Ğ¾Ğ´Ğ½Ñ‹Ğ¹ Ñ€ÑĞºĞ·Ğ°Ğº','Ğ­ĞºÑĞ¿ĞµĞ´Ğ¸Ñ†Ğ¸Ğ¾Ğ½Ğ½Ñ‹Ğ¹ Ñ€ÑĞºĞ·Ğ°Ğº'}or{[0]='Pockets','Shoulder bag','City pack','Hiking pack','Expedition pack'}a.bold(16,208,aR[d.bagType or 0],448,21)
a.bar(240,b('ö  ')..y.maxWeight(d)..b(' '),y.curWeight(d),G(1,y.maxWeight(d)))a.bar(270,b('úÑŠÁ  ')..y.maxVolume(d)..b(' '),y.curVolume(d),G(1,y.maxVolume(d)))local t={}if(d.rations or 0)>0 then t[#t+1]={b('ÀÁ Ã— ')..d.rations,b(' +40'),b('÷ÑŠ'),j.eatRation}end
if(d.meds or 0)>0 then t[#t+1]={b('Ğ› Ã— ')..d.meds,b('UÛORÙBoedzU'),b('À'),j.takeMeds}end
if d.tent then t[#t+1]={b('À'),b('   +48  +24')}end
local aY={}for Y,P in pairs(a.Items and a.Items.bag or{})do if P>0 and a.Items.def(Y)then aY[#aY+1]=Y end end
table.sort(aY)for Q,Y in ipairs(aY)do
local q,P=a.Items.def(Y),a.Items.bag[Y]local af,ag=a.Goods and a.Goods.G[Y],a.Goods and a.Goods.w[Y]t[#t+1]={b(q[2],q[3])..(P>1 and(' Ã— '..P)or'')..(af and af.k~='now'and ag and b('qDf*s')..ag or''),a.Items.note(Y),af and af.k=='now'and b('À')or nil,function()a.Goods.use(Y)end}
end
local s,u=a.pager(644,#t,5)if#t==0 then a.text(16,316,b('ÀHGùTİ[ÁhAÈï=.'),448,19)end
for f=s,u do
local k=t[f];local c=306+(f-s)*66
a.card(8,c,464,60)a.bold(18,c+7,k[1],k[3]and 310 or 440,19)
a.text(18,c+33,k[2],k[3]and 310 or 440,16)if k[3]then a.btn(338,c+6,128,48,k[3],k[4])end
end
else
local bc=a.Past
local c=a.wrap(y.bioLines(d)[1]..'. '..y.bioLines(d)[3]..'.',208,444,22,2)+4
local ck=bc.vetText(d)if ck then a.bold(16,c,ck,448,18);c=c+26 end
for Q,cj in ipairs(a.Story.traitLines(d))do
if c<400 then a.bold(16,c,cj[1],448,18);c=a.wrap(cj[2],c+23,444,20,2)+4 end
end
a.line(14,c,466,c);c=c+8
for l=#bc.life,1,-1 do
local k=bc.life[l]if c>500 then break end
a.bold(16,c,tostring(k[2]),56,18)c=a.wrapAt(k[3],78,c,386,21,2)+6
end
a.btn(8,552,464,54,b('öhBLÌw^ã~'),function()a.open('life',1)end)a.btn(8,612,228,54,b('Ğ˜H+L ø*'),a.go('fate'))a.btn(244,612,228,54,b('Ğ¥'),function()a.open('journal',1)end)
end
j.dock()end
local function cA()j.topBar(false)local d=a.person
a.bold(16,84,b('ş'),220,24)a.bold(240,84,a.dollars(d.cash),224,24)local ae={}n.emit('deal_cards',ae)local s,u=a.pager(644,#ae,7)for f=s,u do
local c=124+(f-s)*73
a.card(8,c,464,67,ae[f][2])local Q,bs=ae[f][1]:gsub('[^\128-\191]','')if bs>40 then a.wrap(ae[f][1],c+10,416,22,2)else a.text(20,c+21,ae[f][1],416,20)end
a.bold(446,c+18,'â€º',22,28)end
j.dock()end
local ba={rent={'ı'},jobs={'Ğ '},clinic={'Ğ‘ø'},edu={'Ğ£Á'},mayor={'ĞœÑ'},price={'Ğ¦'}}
local function cX(f)if ba[f]then return b(ba[f][1],ba[f][2])end
local Y=tonumber(tostring(f):match('^item_(%d+)$'))local q=Y and a.Items and a.Items.def(Y)return q and b(q[2],q[3])or tostring(f)end
local function c9(v)local bP,bx=a.logbook or{},z.pageSize
local bv=(a.logPages or 0)*bx
local af=bv+#bP-v+1
if af>bv then return bP[af-bv]end
local a2=D((af-1)/bx)+1
if j.arch.n~=a2 or j.arch.g~=a.gid then j.arch={n=a2,g=a.gid,e=z.readArchivePage('lg',a2)}end
return j.arch.e[af-(a2-1)*bx]or'â€”'end
local function cH()
j.topBar(false)a.bold(16,84,b('ş'),448,24)a.tabs({b('Ğ¥'),b('úÌEÍ'),b('ÿ'),b('Ğ“')})if a.filter==1 then
local ci=(a.logPages or 0)*z.pageSize+#(a.logbook or{})
local s,u=a.pager(646,ci,4)if ci==0 then a.text(16,230,b('tMDàSÇBŞXu.'),448,20)end
for f=s,u do
local c=210+(f-s)*108
local k=c9(f)local dz,bG=k:match('^(.-) Â· (.*)$')a.text(16,c,dz or'',440,16)
a.wrap(bG or k,c+22,444,23,3)a.line(14,c+99,466,c+99)end
elseif a.filter==2 then
local r=h.S(a.sel)or L()local bQ=r and N.ensureCity(r)or{}a.bold(16,210,r and h.title(h.Cities()[r])or h.shortPlace(a.sel),448,21)local al={}for f in pairs(bQ)do al[#al+1]=tostring(f)end
table.sort(al)local s,u=a.pager(646,#al,5)for f=s,u do
local aa=bQ[al[f]]local c=242+(f-s)*80
local bL=(a.elapsed or 0)-(aa.obsDay or 0)a.card(8,c,464,74)a.bold(18,c+8,cX(al[f])..': '..aa.val,440,19)a.text(18,c+42,aa.src..' Â· '..(bL<=0 and b('')or bL..b('K.^Z'))..(N.isStale(aa,al[f]=='jobs'and'vacancy'or'price')and b('WiXLUFh')or''),440,17)
end
if#al==0 then a.wrap(b('Ğ¢ÆBfUDOGÀEouLİÖoÊåÅWIEËVõÍLJ ØËVïO.'),250,444,26)end
elseif a.filter==4 then
local aE=a.Press.issues
if#aE==0 then a.wrap(b('î Ñ‰ÁÇQØJ ïOG÷ëòPÊÔËÓAÈhøsûĞœåH â†’ Ğ“Oí'),230,444,26)end
for l=#aE,1,-1 do
local c=210+(#aE-l)*72
a.card(8,c,464,66,function()a.Press.view=aE[l].n;a.open('press',1)end)
a.bold(18,c+8,a.Press.monthName(aE[l].n),440,19)a.text(18,c+37,a.Press.headline(aE[l]),440,17)end
else
local t={}for Q,w in ipairs(N.contacts)do t[#t+1]=w end
table.sort(t,function(g,c)if g.trust==c.trust then return g.id<c.id end;return g.trust>c.trust end)
local s,u=a.pager(646,#t,5)if#t==0 then a.wrap(b('ÿ=YQMDOGÿUoA ûĞœåH â†’ Ğ›õêí'),230,444,26)end
for f=s,u do
local w=t[f];local c=210+(f-s)*86
local i=h.Cities()[w.cid]a.card(8,c,464,80)
a.Face.who(13,c+5,0.62,w)a.bold(84,c+8,w.name,240,20)a.text(84,c+34,w.role..' Â· '..(i and h.title(i)or'?'),376,17)a.text(84,c+56,(a.Social and a.Social.friendTier(w.trust)or'')..' Â· '..w.trust..'/100',440,16)a.box(330,c+14,130,12);a.ink(332,c+16,D(126*A(w.trust,0,100)/100),8)
end
end
j.dock()end
function j.walkTo(ac)local d,ak=a.person,a.Week
n.tx(function()local a1,X={},ac
while X and X~=a.hero do a1[#a1+1]=X;X=h.routeParent(X)end
local R=ak.newLedger(d)local aA=(a.hour or 8)*60+(a.minute or 0)
local au
for E=#a1,1,-1 do
a.pause(2)local bu=a1[E]local w=a.cost(a.hero,bu,a.boat)or 8
local k=y.stepEnergy(d,w)local a0=G(10,w*12)local ao=0
while d.alive and(d.energy-k<n.cfg.energyStop or aA+a0>22*60)do
if ao>=2 then au=b('÷LÖK*ÒDOGù= [LòÛ*ÆB.');break end
ao=ao+1
if(d.rations or 0)>0 and d.satiety<60 then d.rations=d.rations-1;d.satiety=A(d.satiety+40,0,100)end
ak.passNight(R,not L()and(d.tent and'tent'or'open')or nil)aA=8*60
if(d.illness or 0)>=2 then au=b('îBzJAwE.');break end
if(a.Biz and a.Biz.pendingEvent)or(a.Social and a.Social.pendingReq)or(a.Scene and a.Scene.q[1])or(a.Events and a.Events.pending)or(a.Story and a.Story.pending)then au=R.stopReason or b('À+Jò]N.');break end
end
if au or not d.alive then break end
d.energy=G(0,d.energy-k)aA=aA+a0
a.hour,a.minute=D(aA/60),aA%60
a.hero=bu
if a.Items then a.Items.onHexEnter(bu)end
end
if not d.alive and(d.deathCause==nil or d.deathCause=='exhaustion')then d.deathCause='road'end
a.sel,a.center=a.hero,a.hero
h.updateRoutes()local w=L()if w then N.onArrive(w);z.swapActiveTown(w)end
if a.Story then a.Story.check()end
bp()if R.daysLived>0 or au or not d.alive then
R.stopReason=au or R.stopReason
ak.afterTurn(R,R.daysLived>1 or au~=nil)elseif a.Story and a.Story.pending then a.screen='story'end
end)end
local function cU()local d=a.person
a.header(h.shortPlace(a.hero)..' â†’ '..h.shortPlace(a.sel))local aS,bR=h.routeSteps(a.sel),h.routeCost(a.sel)if a.sel==a.hero then a.wrap(b('îjVÍu.'),90,444,28);a.bottom(a.go('map'));return end
local c=80
if aS then
local b6=math.ceil(bR/5)local bl=y.stepEnergy(d,bR)local b0=G(0,d.energy-n.cfg.energyStop)local ao=G(D(G(0,(a.hour or 8)+b6-22)/14+0.99),bl>b0 and 1+D((bl-b0)/60)or 0)a.bold(16,c,b('À ')..b6..b(' ')..(ao>0 and(b('qòÁ]s')..ao)or''),448,24)
a.text(16,c+36,b('Ğ£ÁdENs')..bl..b('  ')..d.energy..b('qCYs')..(d.rations or 0),448,18)c=c+70
if ao>0 then
c=a.wrap(d.tent and b('ùà@FéÁhAC~.')or b('ùà@FéÁhQÜÏÇÃsÔXT,L zYpÃzFGÀ~MLJQM^ÁÚ.'),c,444,25)+6
if(d.rations or 0)<ao then c=a.wrap(b('ÀYÈeÒWàòà.'),c,444,25)+6 end
end
else
c=a.wrap(b('ÀYBõ[ÇwÖsOA[Gù= XMWiN,QæLJBiÁ.'),c,444,27)+10
end
local ad=a.Items
if ad and ad.lease and h.S(a.sel)~=ad.lease.cid then
c=a.wrap(b('÷ ë*ÊBÑŠfO:pİËKUéÁhÓŞ&Fh.'),c,444,25)+6
end
c=G(c+8,330)if aS then
a.btn(8,c,464,72,b('Ğ˜ '),function()local ac=a.sel
local b2=function()j.walkTo(ac)end
if a.Jobs and a.Jobs.guardLeaveTown then a.Jobs.guardLeaveTown(ac,b2)else b2()end
end)c=c+80
end
if a.Transit and a.Transit.tripOptions and a.Transit.tripOptions(c-8)then c=c+70 end
if n.screens.transit then
if L()and h.S(a.sel)then a.btn(8,c,228,62,b('Ğ‘'),function()a.open('transit',1)end)end
a.btn(L()and h.S(a.sel)and 244 or 8,c,L()and h.S(a.sel)and 228 or 464,62,b('À'),function()a.open('transit',3)end)
end
a.bottom(a.go('map'))end
local function cK()a.header(b('Ğ§HQM@F^ Mo'))local aR=a.ru and{'Ğ“Ğ¾Ñ€Ğ¾Ğ´Ğ° Ğ¸ Ğ´ĞµÑ€ĞµĞ²Ğ½Ğ¸','Ğ”Ğ¾Ñ€Ğ¾Ğ³Ğ¸ Ğ¸ Ğ¼Ğ¾ÑÑ‚Ñ‹','Ğ–ĞµĞ»ĞµĞ·Ğ½Ñ‹Ğµ Ğ´Ğ¾Ñ€Ğ¾Ğ³Ğ¸','Ğ ĞµÑÑƒÑ€ÑÑ‹','Ğ ĞµĞ»ÑŒĞµÑ„ Ğ¸ Ğ»ĞµÑ','Ğ¢ĞµĞ¼Ğ¿ĞµÑ€Ğ°Ñ‚ÑƒÑ€Ğ°','ĞĞ¾Ğ¼ĞµÑ€Ğ° Ğ´Ğ¾Ñ€Ğ¾Ğ³'}or{'Settlements','Roads and bridges','Railways','Resources','Hills and forest','Temperature','Road numbers'}
for f=1,7 do
a.btn(8,74+(f-1)*68,464,62,(a.on[f]and'â—  'or'â—‹  ')..aR[f],function()a.on[f]=not a.on[f];a.layerKey=nil end)end
a.btn(8,556,464,62,(a.mapLite and'â—  'or'â—‹  ')..b('ÀE× M& (NrV+Oh)'),function()a.mapLite=not a.mapLite;a.layerKey=nil;z.saveIndex()end)
a.bottom(a.go('map'))end
local function cR()a.header(a.debug and b('ıe[ (~M)')or b('tS[QÈhø'),h.shortPlace(a.sel)..' Â· '..a.stamp(0))local bS=a.current()local co=(h.Z(a.sel)==3 and h.O(a.sel)>=55)and 4 or h.Z(a.sel)
for m,da in ipairs(a.calendar())do
local g=8+(m-1)%3*155;local c=80+D((m-1)/3)*118
local e=a.heat(a.sel)-a.temps[co][bS]+a.temps[co][m]a.btn(g,c,152,110,nil,a.debug and function()a.date(m);h.updateRoutes();a.screen='map'end or nil)a.text(g+4,c+18,da,144,19,true)
a.bold(g+4,c+52,(e>0 and'+'or'')..e..'Â°',144,25,true)if m==bS then a.ink(g+16,c+94,120,7)end
end
a.wrap(b('ö iEL ÄwEïÜUÛOd*ÒBWòÁM^jJøRyÚ.'),570,444,25)
if a.playing()and not a.debug then a.btn(8,630,228,54,b('ÀEÎÈhø'),function()j.live(30)end);a.btn(244,630,228,54,b('À~DfJ'),a.go('week_plan'))end
a.bottom(a.go('map'))end
local function cL()a.header(b('Ğœõ'))
local K={{b('÷'),a.go('slots')},{b('ĞœÏLİËVëU'),function()a.open('roster',2)end},{b('Ğ‘YóVTÅ'),a.go('keys')},{b('ı '),function()a.Guide.topic=nil;a.screen='help'end},
{b('äNEÅ'),a.go('settings')},{b('ù '),function()a.Guide.newGame()end},{b('îÖA^ãX'),function()if a.playing()then z.saveSlot(0,true)end;a.home()end},}for l,x in ipairs(K)do a.btn(8,76+(l-1)*74,464,66,x[1],x[2])end
a.text(16,606,'Life17 '..n.ver..b(' Â·  #')..a.seed,448,18,true)a.bottom(a.go('map'))end
local function cS()a.header(b('äNEÅ'))local function a6()z.saveIndex()end
a.btn(8,80,464,70,b('Ğ¯: '),a.otherLang)
a.btn(8,160,464,70,b('Ğ‘YóVTÅsHK~õ'),a.go('keys'))a.btn(8,240,464,70,b('ı: ')..(a.mapLite and b('E×WNI')or b('')),function()a.mapLite=not a.mapLite;a.layerKey=nil;a6()end)
a.btn(8,320,464,70,b('÷ÖÈIs')..(a.noEvents and b('õ')or b('õ')),function()a.noEvents=not a.noEvents end)a.btn(8,420,464,60,b('÷HUİI'),a.go('diagnostics'))a.btn(8,490,464,60,b('ú: ')..(a.debug and b('õ')or b('õ')),function()a.debug=not a.debug;a.layerKey=nil end)
a.bottom(a.go('menu'))end
local function cB()a.header(b('÷HUİI'))local aP=a.mem()local K={{'Lua',tostring(_VERSION)},{b('ö'),n.ver},{b('À'),aP and(D(aP)..' KB')or'â€”'},
{b('À, '),a.highGC and(D(a.highGC)..' KB')or'â€”'},{b('Ğ§oULp'),z.ioReads..' / '..z.ioWrites},{b('ôPBIÚU'),z.lastSaveBytes..' B'},{b('Ğœ'),'#'..a.seed..', '..(a.totalHex or 0)},
}for l,x in ipairs(K)do
local c=80+(l-1)*52
a.text(16,c,x[1],260,20);a.bold(280,c,x[2],184,20)a.line(14,c+40,466,c+40)end
a.btn(8,470,464,62,b('ú]ÃÎCF'),function()if ctx and ctx.gc then pcall(function()ctx.gc:collect()end)end
end)a.bottom(a.go(a.playing()and'settings'or'start'))end
n.reg('ui_shell',{drawFallback=bY,dock=j.dock,startLife=j.startLife,createLife=j.createLife,screens={start=bY,import11=cF,slots=cT,roster=cQ,bio=cx,
new=cM,creator=cz,letter=cI,map=bX,world=bX,place=cP,go_walk=cV,city_item=cy,hero=cE,deals=cA,journal=cH,trip=cU,inspect=cG,layers=cK,season=cR,
menu=cL,settings=cS,diagnostics=cB,}})
end
do
local a=n.V
local D,ah,G,A=n.math.fl,n.math.min,n.math.max,n.math.clamp
local b=a.L
local h,y,z=a.World,a.Hero,a.Store
local function F(B)return b(B[1],B[2])end
local C={topic=nil}a.Guide=C
local bJ={{{'äÖWÍBF'},{'Ğ‘æçÏòKÁ 24dENWB=ÜUÛO 40Gı=&LJRÑ‰ËsûĞœåHüWûĞ–*Áí'},function(d)return d.housing~='none'end,'housing'},
{{'äÖÓÃ'},{'ûĞœåHüWûôÃ&üGĞ‘PËVõõQÔÑ‰õ:RL^óÜEõBfõÑ‰õ.'},function()return a.Jobs.current~=nil or a.Biz and#a.Biz.firms>0 or a.Politics.mayorCid>0 end,'jobs'},
{{'şÎwQÅ'},{'äËVûùfüAPGÀ~QQf*UMW[L ë*ÁBhBá.'},function(d)return(d.weeksExp or 0)>=1 end,nil},
{{'ú $50'},{'Ğ­Hpy^dzGöIBHËÜ $6,İÑ‰e=DfwEè.'},function(d)return d.cash>=50 end,nil},{{'îÎhLJÊINA råz'},{'öPğ Y~sûĞœåHüWûĞ£ÁüGäóÓNÁLB,^ MÕBe.'},function(d)return(d.edu or 1)>=2 or a.EduLaw.course~=nil end,'edu_law'},
{{'t=YÎhB õá'},{'ûĞœåHüWûĞ›õêüGşÄQMÓÃ,QiKeïá,İSXõpAy.'},function()return#a.Know.contacts>=2 end,'place'},
{{'îIFWIêÉS Î'},{'÷]wWZ],BWrXÈÑI,wEïGĞ¦J zA ûş~í'},function(d)return d.housing=='own'or a.Biz and#a.Biz.firms>0 or a.Family and a.Family.p~=nil or a.Politics.mayorCid>0 end,'goals'},
}function C.nextStep()for f,p in ipairs(bJ)do if not p[3](a.person)then return f,p end end end
local aV={{{'÷ÉS^ãF'},{'LÉHjèBÍ~T'}},{{'Ğ§H^ßIÚ'},{'NEMBP,CÚ*'},{
{'öPğBEM:Ar,KeWÕEV(ÿ)WÃEF (Ğ‘),BHF (÷),DPó (ùP)GÀPóV+Éd*ÒWo ÒGùPó^ÃE.'},
{'öUCFA~ÕGûı&üsØ[LÖGûĞœåHü:AÁWH iTK~FAÌEÍGûĞ“EüsÕEWU,BMGûş~ü:AÁ^ãHGûşÚUüsHjVX.'},
{'Ğ ÕKVTÅArUsûşeüL ûùfüGúU åFQÖ^ MÕßIÚ.'},{'÷EMBjX]BYYBI@ÜÏ@OhG÷rMBz@APAIÑ‰O^Z.'}}},
{{'ı Á '},{'e,Df,B=,B'},{{'ıÕKXpUÛOÉy:İM,AIWÁGı[ÉyìŞJu,^ËVûşeüsEÜIÃ&OBe,QN,QËLİÁhpIAA.'},
{'ûùfüİë@OBKÚBIGĞ•JBËhÉH-HAT,ArBiR×TËhLBEËAy.'},{'Ğ¢ÓÃL f^DfõÊIõA ûÀ~ÚDfJü:^áo^BEØBI@ÜK.'},
{'Ğœhø øJY iTİÎÉPæ Me[:^áo^K.'}}},{{'÷WÃzU,BPF'},{'Hj@OLÉHByO'},{
{'Ğ‘EFAIÑ‰O H*YB:QçÏÒ 75,ARÑ‰Ë 60,^jJøV24G÷=ÜUÛOÜ 32w 56.'},{'ùPóBUÛõÊÔÆ,C,KÄLÜG÷d*ÆáDP@áÉÑ‰VÃzOBPøL èÕ.'},
{'Ğ£PF iT:ÜB&ENWÃzUWI^ÓÃoW@+WSX[L NGĞ¢Æ +^ÌQMZA ûĞ“EüWûÿÕEí'},
{'ôAÌİÔêoRisÁVÃzUB=ã~ iãGtzBPÖ iTİÕÎ ëpB]S rÁM.'}}},{{'ôÃ&LjÁ'},{'MÓNÁ X@'},{
{'Ğ•Fİ×ÓÃ&WÍDÆ ÄÅ,LÈ×BKXiGt MÕAM^TWàSADV@&OGöÌEÍWÍK~CXWãÑ‰BIÑ‰õ.'},
{'Ğ–X@VINÁB^óYGĞ§PæCÄÈhø^ßIVûôÃ&üQËhçTM ûtóÒUí'},{'ôADfõ^ÓÃVP ÄTKXLK~õ S ÄMá:RIø,KT,QE,KO*,İ]MWM,ÜÁGĞ¢+ æKõKe,^óLB~GúÓÃoQHAá=õ,LÇA[wE.'},
{'öêoJWÛUNL ÁŞÅ ÔA rQ Mo:ÊIoBYEF,BfËVZj×XFõL HJ]GöIŞWÛNIWrÁÏLBf@oJÊæõABÁ~.'},
{'Ğ¢Á~ÓÃ&RyÚGĞ˜eI,B=eøL^ã*UMQ~õAìÛêEÅs&CráL =YN@.'},{'äBAÓViTdFÉNÆLJdIFGĞ­HÊIõA ûş~üWû÷í'}}},
{{'ş  '},{'Y=WãNÅ,BT'},{{'şQØõÌHóLJBE^B]ÁjãNGöÙ+ÊBá rOWVØğW Vğ,LB[ÁVJUVY=.'},
{'À~ÌE[sûĞœåHüWûÀ~üGäáo^ õÃV[ULJjyH,LAUQËhAÁWHBD iTBÍ~F.'},{'Ğ§ÈïLJp] iTÊØÎLÓÃ&FW iT ØÎQBTLQNEÎB]Á.'},
{'÷EQŞÅ:KÁóVÙLİ[õ,wEéÔAr.'}}},{{'÷Á '},{'~ÁWÛïWZ]'},{
{'äUoB ~Mp $200:RDVrOÓÃŞGôADfõp@osH@WMWø=.'},{'ĞœNPYL Ñ„+DTÓrÒUVSE[GödïH øerKDVõ,AdfTÌEVIÓÃŞÈ×GtiïõRI=L Ñ„*Ï.'},
{'ÿ[UKJh^ øLJÜÍGıÕÊIõ^=àULRÃÄÕ@UWÕéNI@õòó.'},{'ı[ øÔd*ÒK,DejIõÑ‰Gú VIÃ&O,QMÊAÜÑŠæÍG÷éJd*V$250ADfõÌEdPÁÉOPFLd*Ò.'}}},
{{'ş'},{'M&WO,C~M'},{{'ä Mo^áo^ÌEL ûĞœÄüGÀYLQÉyLdEN,òõAC~GĞ‘OLQMdNr.'},
{'ÀPfK*ÚwESAáoK@-+CML zMN].'},{'Ğ£J^ÕSsY=B[KÄWIÃQPOGúdPAA~VûôÃ&í'}}},
{{'ôËLLÏ'},{'EeWUWÃ'},{{'ûĞ“EüWûôËüGúKõÓÃ&,LÏ,BÍÅLdGıjEeÜÏ@ORTjULA=øÖ.'},
{'Ğ¥IPNØQUÛõ rUEYÓAKe,òDVÃ*Và^ +Ü^ã*TG÷~LÊTJ]FjÔBÌ[áLdzğá.'},
{'Ğ¨BŞ&õhKAy:jL XYFByõÜQJø,RUÜÜML^ÍU,B~@AÌEV@OLKT.'},
{'ûş~ü:wMQIÃHWÃWÃLdAQ@zGĞ§ ÒBIOWod*VZ~.'}}},{{'÷ø=L ïNEJ'},{'åUWÄ,B~@'},{
{'ûş~üWûĞœMüG÷ŞğoWrOÄoLÊNoG÷=ã~LIõAK]VZÈX,QÑHCPõÓÃDVEo.'},{'öHEìøPA H VSEVZÈhøQÖÇKÁDKe,DB~óGÀFÌEÕp 70KÚBŞ&õh ïNEá,LpDCrá.'}}},
{{'ÿfULd'},{'MÑ„,BOWø,Aõ&'},{{'ĞøQØõAd*ÌE[,QèQ ozÑ„ÙGÀPfQØYBÑŠæËVp]:d@OWH åF H*YÊåMG÷]p] HViTÊN^d.'},
{'ıÑ„,C+ÛPMWSNUøWÅTWïO,L]L Ñ„PÛGôADfõÊIõWHCfXÎGĞ£ï[JAØÌE[,L õêL.'},
{'öØÈeOh MÈhøGĞ•SQMOKe,İfÁÆpBHY.'}}},{{'Ğ¥@L [U'},{'ÑŠzUWÑ&ëWïO'},{
{'úÑŠzULC~ÌE[QM@õRTL H èGĞ§HÇİ[Áh,İ[ÁLJÇİ[Á Ô:^áo^ [UWûı ÔÙí'},{'Ğ¥ÙÊBá^@OBGĞ£ÆL^Ş&Æ EAËéPÙõ øe,R×*ÆVHõhAzõGĞ£S]ÏLBIK~õÉXMBS]Ş.'},
{'À×LÌEM é=zËÌE,RÇÌ]BÈÑEGöZLÓÇİ[õhGäÈåHjHSÉPæDfõéÔËòóÉX.'},
{'äB]ÁjãNBEVHjSTGĞ›õÃAV[UKJh^ß&ëLì=srHIAU,RÑ„ÊÒWë*ÁQçÏÒ.'},
{'Ğ–=JNCORAy ÔEÒLJCXÔGĞ§NTSDVØÎ:RAV=OAuÌE.'}}},{{'Ğ£JøLpY'},{'IoJW[WõÛ'},{
{'öRyTÌEViRIÎGú[FìÒÁKÒzWà zÎ ÁIGĞ‘æyTFÌE[A=ABfURDÁ.'},
{'ĞœTLBisMÛÆWëwÛ,^ÁWIÆGĞ¢+ÌE[QAáK~õAyìEÁjJøGĞ A MÕBIÚB].'},
{'Ğ¢õBHÇAæÍGúÁTSAæAdJõ,LÊÔËR & è.'}}},{{'Ğ‘fLBEÅ'},{'ÄÆ,wE,CXÖÆ'},{
{'úd[CO ïOGÀ+fOBIWËVÄÆs&DÆ ÄÅW øeLÓÃ&KÄGñEÜNI@õÈhøá.'},
{'öJÅBEÅÈeõ Msr*W,CXÖ=WÛWÛ&WÑEEWiÙeWZfU,RP@H+GĞ˜Cf~ïOÉXBLeWBEKeïáLB=á.'}}},
{{'Ğ›õ  '},{'ÄWõÃ,KO'},{{'şPVINÁÜANrLQiÑ‰L &OWåJRÉXVZF.'},{'÷ oWHAdJWiTBÑŠFhL èUFhGşODÆArLKeWZHRêLDİÕËALH+õ.'}}},
{{'ñELÈÑ'},{'óÃÏWM=,AÅ'},{{'Ğ§HB&FÈÑE,DÆ o×,LNTFLQS[B&GtHjAydõO,BEMLRÕrU:DV22%BUÛõ.'},
{'ĞœÑ iOBÚN,CPeNLQNEÎQÖAÁGĞ›õêpá=õWàS JJu.'},{'Ğ•JÈÑÉLdPÁKeWZìPRÜ[NA ÔFCUGĞ§NÆQÁQJøõG÷=ã~Ó=o.'}}},
{{'ıTÅLBIÚU'},{'ÃYóVTÅWàÅ'},{{'Ğ‘YóçTM iT^=ÎB]Á:Ke,DfõWhø,Rf,A~ØGûĞœeõüWûĞ‘YóVTÅí'},
{'Ğ˜IBIğOhBÛQVMÕSKğGĞ¨åF àDÆWHKPFÇY*Y ëÚ.'},{'Ğ“EB[õRêÓL IğA ûù] ëUüGúU E iTİÎÓÆVëU.'}}},
}local function cD()local i=C.topic and aV[C.topic]if not i then
a.header(b('ı '))local v=#aV
for f,q in ipairs(aV)do
local g,c=8+(f-1)%2*234,72+D((f-1)/2)*68
a.card(g,c,f==v and v%2==1 and 464 or 230,64,function()C.topic=f end)
a.bold(g+12,c+7,F(q[1]),f==v and 440 or 210,19);a.text(g+12,c+35,F(q[2]),f==v and 440 or 210,16)end
a.bottom(a.go(a.playing()and'menu'or'start'))return
end
a.header(F(i[1]))local c=80
if i[3]then for Q,p in ipairs(i[3])do c=a.wrap(F(p),c,444,26)+16 end
else
local am=a.playing()and a.person.alive
local I=am and C.nextStep()local bE=0
for f,p in ipairs(bJ)do
local bV=am and p[3](a.person)a.box(14,c+2,20,20);if bV then a.ink(18,c+6,12,12)end
a.bold(46,c,F(p[1]),420,20)if not bV and bE<4 then bE=bE+1;c=a.wrapAt(F(p[2]),46,c+27,418,22,3)+8 else c=c+36 end
if f==I and p[4]and n.screens[p[4]]then a.btn(46,c,240,42,b('À'),function()C.topic=nil;if p[4]=='place'then a.open('place',3)else a.open(p[4],1)end end);c=c+50 end
end
end
a.btn(8,a.frameOn and 626 or 650,228,56,b('ö '),function()C.topic=nil end)
a.btn(244,a.frameOn and 626 or 650,228,56,b('ş'),function()C.topic=C.topic%#aV+1 end)a.bottom(a.go(a.playing()and'menu'or'start'))end
function C.newGame()a.draft='';a.candidate=nil;a.originPick=1;C.hid=nil;a.screen='pick'end
local function cO()
local E=z.loadIndex()a.header(b('ıdÍ Î?'))local t={}for aD=1,E.nextHid do t[#t+1]=E.heroes[aD]end
if#t==0 then a.wrap(b('ÿÍu ëA EG÷[oCP]S:LWJø,BTNGúBIUh,L^Ş=FL iTBY*YjST ëÚ.'),90,444,28)end
local aF
a.Face.coarse=#t>5
for f,e in ipairs(t)do
if f>8 then break end
local g,c=8+(f-1)%2*234,68+D((f-1)/2)*116
if C.hid==e.hid then aF=e end
a.card(g,c,230,110,function()C.hid=e.hid end)if C.hid==e.hid then a.box(g+3,c+3,224,104);a.box(g+4,c+4,222,102)end
a.Face.draw(g+8,c+18,0.76,e.note and e.note:find('%.')and e.note or a.Face.of(e),e.age)local cY,c6=e.name:match('^(%S+)%s*(.*)$')a.bold(g+92,c+14,cY or e.name,132,19);a.text(g+92,c+38,c6 or'',132,18)a.text(g+92,c+64,a.years(e.age),132,17)local ax,v=1,0;for P=1,6 do if e.stats[P]>v then ax,v=P,e.stats[P]end end
a.text(g+92,c+85,y.statNames()[ax]..' '..v,134,15)end
a.Face.coarse=nil
local function b9()a.candidate=z.loadHeroTemplate(aF.hid);return a.candidate end
if aF then
a.btn(8,540,464,66,b('Ğ˜: ')..aF.name,function()b9();a.screen='new'end)
a.btn(8,612,228,52,b('Ğ˜'),function()b9();a.screen='creator'end)a.btn(244,612,228,52,b('Ğ£'),function()a.confirm(b('Ğ£ ?'),aF.name..b('LàOLBMGäãVëUR×Ùh.'),function()z.deleteHeroTemplate(aF.hid);C.hid=nil end,b('Ğ£'))
end)elseif#t>0 then a.text(16,560,b('äáo^ E.'),448,20,true)end
a.btn(8,670,228,50,b('÷ '),function()if#t>=z.maxHeroes then a.err=b('ĞœNd*ÒDO:jPËVYS-U.');return end
y.reroll();a.screen='creator'end)a.btn(244,670,228,50,b('ÀPóANrÆ'),function()y.reroll();a.screen='new'end)a.btn(8,728,464,62,b('ù'),a.go(a.playing()and'menu'or'start'))end
local function a7(v)return function()a.UI.live(v)end end
local aH={{'page',{'Ğ›×FBIUø'}},{'day',{'ÀEÎKe'},a7(1)},{'week',{'ÀEÎDfõ'},a7(7)},{'month',{'ÀEÎÈhø'},a7(30)},{'rest',{'şeÜdæBe'},function()if a.Week.pendingAny()then return a7(1)()end;local R;n.tx(function()a.Week.restDay()end);a.err=b('îÔT:ÊÊJu.')end},
{'eat',{'t[Fq $2'},function()local d=a.person
if h.S(a.hero)and d.cash>=2 then if d.satiety>=92 then a.err=b('ö .')elseif a.Week.spend(45)then n.tx(function()d.cash=d.cash-2;d.satiety=ah(100,d.satiety+42)end);a.err=b('t[JG÷HF ')..d.satiety..'.'end
elseif(d.rations or 0)>0 then a.UI.eatRation()else a.err=b('ùODBHX],DCM.')end
end},{'back',{'ù'},function()a.back()end},{'save',{'÷IUFLÄ'},function()if z.saveSlot(0,true)then a.err=b('÷.')end end},
{'map',{'ı'},function()a.open('map',1)end},{'place',{'Ğœ'},function()a.open('place',1)end},{'hero',{'Ğ“'},function()a.open('hero',1)end},{'deals',{'ş'},function()a.open('deals',1)end},{'body',{'ÿÕEL +'},function()a.screen='body'end},
{'plan',{'À~ÌE['},function()local w=h.S(a.hero);if w then a.Town.show(w)else a.err=b('îÇAÌEÍ.')end end},{'none',{'ù'},function()end},}a.keys={up=1,down=1,page=true}C.ACT=aH
function C.press(f)
local s=aH[a.keys[f]or 1]if not s or s[1]=='page'or not a.playing()then return false end
if a.keys.page and(a.pageMax or 1)>1 then return false end
s[3]()return true
end
local function cJ()a.header(b('Ğ‘YóVTÅ'),b('óPËVTØ,QHKN'))
C.key=C.key or'up'for l,f in ipairs({'up','down'})do
local g=8+(l-1)*236
a.btn(g,74,228,70,'',function()C.key=f end)a.bold(g+8,82,f=='up'and b('ö')or b('ù'),212,19,true)a.text(g+8,110,F(aH[a.keys[f]][2]),212,16,true)if C.key==f then a.ink(g+8,134,212,5)end
end
local b3=math.ceil(#aH/2)for l,s in ipairs(aH)do
local g,c=8+(l>b3 and 236 or 0),154+(l-1)%b3*52
a.btn(g,c,228,46,'',function()a.keys[C.key]=l;a.sideOff=false;z.saveIndex()end)a.text(g+8,c+14,(a.keys[C.key]==l and'â— 'or'')..F(s[2]),212,16,true)
end
a.btn(8,580,464,50,(a.keys.page and'â— 'or'â—‹ ')..b('÷=ã~ J×FWåJ åFBIUø'),function()a.keys.page=not a.keys.page;z.saveIndex()end)a.wrap(b('öAEDğ =Ë û[ü,APğ ûOí'),642,444,21,1)
a.bottom(a.go('menu'))end
n.reg('guide',{screens={help=cD,pick=cO,keys=cJ}})
end
local a=n.V
local D,V,G,U,A=n.math.fl,n.math.abs,n.math.max,n.math.round,n.math.clamp
local b=a.L
function a.stop()local m=a.task
a.task=nil
if m and m.building then
a.report={peak=m.peak,slow=m.slow,auto=m.auto,taps=m.taps,code=a.seed}
end
if m and m.ticking and ctx and ctx.set_tick then pcall(ctx.set_tick,ctx,0)end
end
function a.repaint(aW)if not ctx or not ctx.invalidate then return end
a.paints=(a.paints or 0)+(aW and 3 or 1)if a.paints>=12 or(aW and(a.screen=='map'or a.screen=='start'))then
a.paints=0
if pcall(ctx.invalidate,ctx,'full')then return end
end
ctx:invalidate()end
function a.autosave(aW)if not a.dirty or not a.Store or a.inGame==false then return end
a.saveTaps=(a.saveTaps or 0)+1
if aW or a.elapsed~=a.savedDay or a.saveTaps>=6 then
a.savedDay,a.saveTaps=a.elapsed,0
pcall(a.Store.saveSlot,0,false)end
end
function a.schedule(m)if m.pending or m.ticking then return end
if ctx and ctx.after and not m.tryTick then
m.pending=true
local ap,bz,k=pcall(function()return ctx:after(25,function()if a.task==m and m.pending then m.pending=false;m.auto=m.auto+1;a.step()end
end)end)if ap and bz~=false and not k then return end
m.pending=false
end
if ctx and ctx.set_tick then
local ap,bz,k=pcall(ctx.set_tick,ctx,50)m.ticking=ap and bz~=false and not k
end
end
function a.tidy()local ab=a.mem()if not ab or ab<(a.gcBase or 0)*1.35 then return end
if pcall(function()ctx.gc:collect()end)then a.gcBase=a.mem()or ab else a.gcBase=1e9 end
end
function a.step(cb)local m=a.task
if not m then return end
m.started=a.now();m.left=cb and 220 or 110
local ap,cf=coroutine.resume(m.co)local I=a.now()m.slow=G(m.slow,I-m.started)local aP=a.mem()if aP then m.peak=G(aP,m.peak or 0);a.tidy()end
if not ap or coroutine.status(m.co)=='dead'then
a.stop()if not ap then
a.failure=tostring(cf);a.resetHits()elseif not m.loading then
a.autosave(m.from~=a.screen)end
a.repaint(m.from~=a.screen)return cf
end
a.schedule(m)if cb or(not m.pending and not m.ticking)or(I-m.paint>=350)then
m.paint=I
a.repaint()end
return true
end
function a.run(_,ca)if not ctx or(not ctx.set_tick and not ctx.after and not ctx.clock)then
local b1=a.screen
local x=_()if not ca then a.autosave(b1~=a.screen)end
a.repaint(b1~=a.screen)return x
end
a.task={from=a.screen,paint=a.now(),co=coroutine.create(_),phase=1,loading=ca,auto=0,taps=0,slow=0}
return a.step()end
function a.busy(aC)a.g=aC;aC:clear(0)a.oy,a.frameOn,a.err=0,nil,nil
local m=a.task
if a.failure then
a.header(b('úMÊÚU'))a.wrap(tostring(a.failure),110)a.text(16,620,b('ıUoußI=KÊÔ[AÈeõ'),448,20,true)
return
end
local ct={'ĞŸĞ¾Ğ´Ğ³Ğ¾Ñ‚Ğ¾Ğ²ĞºĞ°','Ğ›Ğ°Ğ½Ğ´ÑˆĞ°Ñ„Ñ‚','Ğ“Ñ€Ğ°Ğ½Ğ¸Ñ†Ñ‹','ĞŸĞ¾ÑĞµĞ»ĞµĞ½Ğ¸Ñ','Ğ”Ğ¾Ñ€Ğ¾Ğ³Ğ¸','ĞŸÑ€Ğ¾Ğ¸Ğ·Ğ²Ğ¾Ğ´ÑÑ‚Ğ²Ğ¾','Ğ‘ÑĞ´Ğ¶ĞµÑ‚Ñ‹','ĞĞ°ÑĞµĞ»ĞµĞ½Ğ¸Ğµ','ĞœĞ°Ñ€ÑˆÑ€ÑƒÑ‚Ñ‹','ĞšĞ°Ñ€Ñ‚Ğ°'}local cs={}
if not m.building and a.person then
local d=a.person
a.bold(16,150,a.cancel and b('ú×=J@õâ€¦')or b('Ğ˜Á '),448,30,true)a.text(16,205,a.stamp(0)..(a.busySub and('  Â·  '..a.busySub)or''),448,21,true)a.line(40,246,440,246)
a.text(40,262,b('ş'),150,21);a.bold(198,262,a.dollars(d.cash or 0),240,22)a.bar(304,b('ÿ'),d.health or 0,100)a.bar(346,b('Ğ‘'),d.energy or 0,100)a.bar(388,b('÷'),d.satiety or 0,100)a.bar(430,b('À'),100-(d.stress or 0),100)
a.btn(40,560,400,76,b('ú×TÎ'))a.text(16,650,b('J õdY@çTM'),448,17,true)return
end
a.header('Life17  '..n.ver)a.text(10,200,m.building and b('÷[UVáI')or b('Ğ Á '),460,30,true)
a.text(12,285,(a.ru and ct or cs)[m.phase]or'...',456,23,true)for f=1,10 do
local g=35+41*(f-1)if f<=(m.phase or 1)then a.ink(g,350,36,18)else a.box(g,350,36,18)end
end
a.box(8,706,464,75)a.text(12,729,b('ú'),456,23,true)end
function a.home()
a.stop();a.failure=nil;a.layerKey=nil;a.resetHits()a.inGame,a.cancel,a.dlg,a.nav,a.err=false,nil,nil,{},nil
if a.Store then a.Store.index=nil;a.Store.loadIndex()end
a.screen='start'if ctx and ctx.invalidate then ctx:invalidate()end
end
local cq={start=1,import11=1,new=1,creator=1,pick=1,letter=1,origin=1,bio_end=1,heir=1,
map=1,world=1,place=1,hero=1,deals=1,journal=1}local aU={shift_event=1,week_report=1,friend_req=1,job_leave=1,biz_event=1,confirm=1,bio_end=1,prison=1,story=1,world_event=1,scene=1,heir=1}local aJ={map=1,world=1,place=1,hero=1,deals=1,journal=1,start=1}
local cu={press=1,jobs=1,transit=1,edu_law=1,business=1,underworld=1,roster=1,spots=1,town_sum=1,housing=1,life=1,mayor_office=1}function a.playing()if a.inGame==nil then return a.person~=nil and a.World~=nil and#(a.World.Cities()or{})>0 end
return a.inGame and a.person~=nil
end
n.screens.confirm=function()local q=a.dlg
if not q then a.screen=a.playing()and'place'or'start';return end
a.header(q.title)local c=a.wrap(q.text,120,444,28)c=G(c+30,320)a.btn(8,c,464,76,q.yes or b('ş'),function()a.dialogAnswer(true)end)a.btn(8,c+92,464,76,b('ú'),function()a.dialogAnswer(false)end)
a.text(16,c+186,b('Ğ‘YóVTÅsâ–¼KWâ–²Ü='),448,17,true)end
local cp={prison=1,bio_end=1,menu=1,slots=1,roster=1,bio=1,start=1,new=1,creator=1,pick=1,face=1,keys=1,letter=1,origin=1,import11=1,diagnostics=1,confirm=1,week_report=1,friend_req=1,biz_event=1,story=1,world_event=1,scene=1,heir=1,help=1}
local function c0(p)if cp[p]or not a.inGame or not a.person then return nil end
if not a.person.alive then return n.screens.bio_end and'bio_end'end
if a.EduLaw and(a.EduLaw.prisonDays or 0)>0 then return'prison'end
if a.Runs and a.Runs.locked()then return'run'end
end
local function cN()a.resetHits()a.g:clear(0)a.oy,a.toastShown,a.backFn=0,false,nil
a.pageMax,a.tabCount,a.tabActions=1,0,nil
a.screen=c0(a.screen)or a.screen
local p=a.screen
a.frameOn=(not cq[p]and a.playing())or nil
a.frameModal=aU[p]~=nil or p=='run'and a.Runs.locked()
a.frameTabs=cu[p]~=nil
local _=n.screens[p]if _ then
_()elseif n.mods.ui_shell and n.mods.ui_shell.drawFallback then
n.mods.ui_shell.drawFallback()else
a.header('Life17  '..n.ver)a.info(2,b('Ğ­IDVZÄes')..tostring(p))
a.bottom(a.go('start'))end
if a.screen~=p then return false end
a.oy=0
if a.frameOn and not a.frameModal and n.mods.ui_shell then n.mods.ui_shell.dock()end
if a.err and not a.toastShown then
local c=aJ[p]and p~='start'and 79 or 4
a.cut(6,c,468,46);a.toast(c,46)end
a.frameOn=nil
return true
end
local function bW()for Q=1,4 do if cN()then return end end
end
a.redraw=bW
function a.back()local k=a.nav[#a.nav]if k then a.screen=k[1]elseif a.playing()then a.screen=a.World and a.World.S(a.hero)and'place'or'map'
else a.screen='start'end
end
local function dp(aq,ay,aM)local p=a.screen
local cl=a.navFilter
a.navFilter=nil
if p==aq or p=='confirm'then return end
for f=#a.nav,1,-1 do
local k=a.nav[f]if k[1]==p then
for m=#a.nav,f,-1 do a.nav[m]=nil end
if not cl and a.filter==ay then a.filter,a.page=k[2],k[3]end
if aJ[p]then a.nav={}end
return
end
end
if aJ[p]then a.nav={}elseif not aU[aq]then a.nav[#a.nav+1]={aq,ay,aM}end
if not cl and a.filter==ay then a.filter=1 end
if a.page==aM then a.page=1 end
end
local function W(_)local aq,ay,aM=a.screen,a.filter,a.page
if aq=='confirm'and a.dlg then aq,ay,aM=a.dlg.from,a.dlg.filter,a.dlg.page end
a.navFilter=nil
local x=_()dp(aq,ay,aM)return x
end
a.act=W
local function b4(f)local ar=(f=='up'or f=='left')and-1 or(f=='down'or f=='right')and 1 or 0
a.err=nil
if f=='back'then
if a.screen=='confirm'then a.dialogAnswer(false);return true end
if aU[a.screen]then return true end
if a.screen=='world'then a.screen='map';a.layerKey=nil;return true end
if aJ[a.screen]then return false end
a.back()return true
end
if ar==0 then
if f=='ok'and a.screen=='confirm'then a.dialogAnswer(true);return true end
return false
end
if a.sideOff then return false end
if a.screen=='confirm'then a.dialogAnswer(ar==1);return true end
if not aU[a.screen]and not(a.Runs and a.Runs.locked())and a.Guide and a.Guide.press(ar==1 and'down'or'up')then return true end
if(a.pageMax or 1)>1 then
a.page=A((a.page or 1)+ar,1,a.pageMax)return true
end
if(a.tabCount or 0)>1 then
local v=(a.filter-1+ar)%a.tabCount+1
if a.tabActions and a.tabActions[v]then a.tabActions[v]()else a.filter=v;a.page=1 end
return true
end
if(a.screen=='map'or a.screen=='world')and a.World then
local aX=a.World.Cities()local X=a.World.S(a.sel)or(ar==1 and 0 or#aX+1)for Q=1,#aX do
X=(X-1+ar)%#aX+1
local l=aX[X]and a.World.cityHex and a.World.cityHex(X)if l then a.sel,a.center,a.layerKey=l,l,nil;return true end
end
return true
end
return false
end
local bj,bk
local function bo(k)local g,c=k.x or 0,k.y or 0
if k.phase=='down'then bj,bk=g,c;return true end
if k.phase~='up'then return true end
a.err=nil
local aj,B=g-(bj or k.down_x or g),c-(bk or k.down_y or c)bj,bk=nil,nil
if V(aj)+V(B)>30 and a.screen=='map'and a.World then
local s,u=a.World.xy(a.center)if V(aj)>=V(B)and V(aj)<40 then aj=aj<0 and-80 or 80 end
a.center=1+A(A(s,2,a.cols-3)-U(aj/80),2,a.cols-3)+a.cols*A(A(u,3,a.rows-4)-U(B/69),3,a.rows-4)a.layerKey=nil
return true
end
if V(aj)+V(B)>90 and(a.pageMax or 1)>1 then
local q=(V(aj)>V(B)and aj or B)<0 and 1 or-1
a.page=A((a.page or 1)+q,1,a.pageMax)return true
end
for l=1,a.hitCount do
local e=a.hits[l]if g>=e[1]and c>=e[2]and g<e[1]+e[3]and c<e[2]+e[4]then
e[5](g,c)return true
end
end
if(a.screen=='map'or a.screen=='world')and a.tileCount>0 then
for f=1,a.tileCount do
local by=a.tiles[f]local bF,dv,dq=by&0x1FF,(by>>9)&0x3FF,(by>>19)&0xFFF
local bf,bN=V(g-bF),V(c-dv)if(a.screen=='world'and bf<=230/a.cols and bN<=226/a.rows)or(a.screen=='map'and bf<=40 and bN<=46-bf*23/40)then
a.sel=dq
if a.screen=='world'or bF<36 or bF>444 then a.center=a.sel;a.screen='map'end
a.layerKey=nil
break
end
end
end
return true
end
local cg,b8,br={},nil,-1000
local function c4(k)local a3=k.phase or k.state
if a3==nil or a3=='down'or a3=='press'then cg[k.key or'']=true
elseif a3~='up'or cg[k.key or'']then return false end
local I=a.now()if I>0 and k.key==b8 and I-br<250 and I>=br then return false end
b8,br=k.key,I
return true
end
function on_load(w)ctx=w or ctx;a.home()end
function on_tick(w)ctx=w or ctx;local m=a.task;if m and m.ticking then m.auto=m.auto+1;a.step()end end
function on_resume(w)ctx=w or ctx;if a.task then a.step()end end
function on_draw(w,aC)ctx=w or ctx
if a.task or a.failure then a.busy(aC);return end
a.g=aC
local ap,k=pcall(bW)a.oy,a.frameOn=0,nil
a.mem()if not ap then
a.resetHits();aC:clear(0)a.text(14,12,b('úMßI=s')..tostring(a.screen),450,22)
a.wrap(tostring(k),80,440,24)a.btn(8,500,464,70,b('ù '),function()a.nav={};a.screen=a.playing()and'map'or'start'end)end
end
local function b_(x)if a.swapTo then local dt=a.swapTo;a.swapTo=nil;a.task=nil;_G.L17swap(dt);return x end
if x and a.World and a.playing()then a.World.prepare()end
return x
end
function on_input(w,k)ctx=w or ctx
local aO=k.type=='key'if aO and not c4(k)then return true end
if a.failure then
if aO or k.phase=='up'then a.home()end
return true
end
if a.task then
if aO or(k.type=='pointer'and k.phase=='up')then
local m=a.task
local c=k.y or 0
if aO or(m.building and c>=706)or(not m.building and c>=545 and c<700)then
if m.building then a.home()else a.cancel=true;a.step(true)end
else
m.taps=m.taps+1;a.step(true)end
end
return true
end
if aO then
local dh=aJ[a.screen]and a.screen~='world'
if k.key=='back'and dh then a.err=nil;return false end
return a.run(function()return b_(W(function()return b4(k.key)end))end,false)end
if k.type~='pointer'then return false end
if k.phase~='up'then return bo(k)end
return a.run(function()return b_(W(function()return bo(k)end))end,false)
end
function on_leave()if not a.task and not a.failure and a.Store and a.playing()and a.inGame and a.dirty then
a.Store.saveSlot(0,true)end
end
if _G.__TEST then _G.App=n;n.handlePointer=bo;n.handleKey=b4 end
