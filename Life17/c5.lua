return{function()
local c=L17
do
local b=c.V
local H,M,x,C,Q=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local e=b.L
local m,S,L,aI=b.World,b.Hero,b.Scene,b.EduLaw
local function G(k)return e(k[1],k[2])end
local function A()return b.elapsed or 0 end
local i=L.dice
local aC=12345
local function aL(a5)aC=aC%44488*48271-aC//44488*3399;if aC<=0 then aC=aC+2147483647 end;aC=aC-(b.hr or 1)%100003;if aC<=0 then aC=aC+2147483646 end;return aC/2147483647*100<a5 end
local o={next=40,seen={},msg=nil}
b.Body=o
o.lot=aL
function o.die(cF,bC)local f=b.person
if not f or not f.alive then return end
f.alive,f.health,f.deathCause,f.deathNote=false,0,cF,bC
aI.checkDeathBio()end
local br={heart={{'13d','13d'},{'13e','13e'},1.2,25,nil,{'13f','13f'}},
tb={{'13g','13g'},{'13h','13h'},2,40,nil,{'13i','13i'}},ulcer={{'13j','13j'},{'13k','13k'},1.6,45,true,{'13l','13l'}},
tumor={{'13m','13m'},{'13n','13n'},4,80,true,{'13l','13l'}},sugar={{'13o','13o'},{'13p','13p'},2.6,22,nil,{'13q','13q'}},
back={{'13r','13r'},{'13s','13s'},0,15,nil,{'13t','13t'}},}o.AIL=br
local eJ={'heart','tb','ulcer','tumor','sugar','back'}local eT={{'13u','13u'},{'13v','13v'},{'13w','13w'}}
function o.yearly(f,d)local t,u=S.age(f),m.city(b.hero)local O=u and u.d or{}local aa,F=f.stress or 0,b.Jobs and b.Jobs.current
if d=='heart'then return(t<40 and 0.1 or t<55 and 0.9 or t<70 and 2.8 or 5)*(1+aa/60)elseif d=='tb'then return(b.year<1950 and 1.1 or 0.25)*((O.clean or 5)<=4 and 1.6 or 1)*(f.housing=='none'and 3 or 1)*(S.trait(f,'lungs')and 2 or 1)*((f.satiety or 60)<35 and 1.6 or 1)
elseif d=='ulcer'then return 0.9*(aa>50 and 2.5 or 1)*((f.satiety or 60)<40 and 2 or 1)elseif d=='tumor'then return(t<40 and 0.1 or t<60 and 0.9 or 2.6)*((O.clean or 5)<=3 and 1.5 or 1)elseif d=='sugar'then return t<40 and 0.12 or 1.1
else return(t>=50 and 3 or 0.4)+(F and F.load==3 and 2.5 or 0)end
end
function o.odds(d,r)local v=b.year
if d=='heart'then return 0,v<1950 and 65 or v<1980 and 80 or 93,0
elseif d=='tb'then if v<1946 then return 34-r*6,45,0 end;return 96-r*4,4,0
elseif d=='ulcer'then return v<1945 and 80 or 93,10,v<1930 and 6 or v<1945 and 3 or 1
elseif d=='tumor'then return Q(C(50+(v-1930)*0.5-r*14),8,85),12,(v<1945 and 6 or 2)+r
elseif d=='sugar'then return 0,v<1923 and 35 or 95,0
else return 10,80,0 end
end
function o.find(f,d)for N,z in ipairs(f.ail or{})do if z.k==d then return z,N end end end
local function bA(z)return(z.h or 0)>A()end
function o.catch(f,d)f.ail=f.ail or{};if not o.find(f,d)then f.ail[#f.ail+1]={k=d,s=1};b.dirty=true end end
function o.treat(...)return(c.F[10019]or c.cold(10019,function()return br,c,o,aI,e,G,b,m,i,bA,x,A end))(...)end
function o.price(d,r)return C(br[d][4]*(0.7+r*0.3))end
function o.exam()
local f,w=b.person,m.S(b.hero)if not w then return false,e(-4352)end
local aa,bY=aI.localClinicState(w)if aa~='open'then return false,bY end
if f.cash<8 then return false,e(-4353)end
if not b.Week.spend(120)then return false,b.err end
return c.tx(function()f.cash=f.cash-8;f.exam=A()local h=0
for W,z in ipairs(f.ail or{})do if not z.v then h=h+1;z.v=1 end end
o.msg=h>0 and e(-4354)or e(-4355)
return true
end)end
local bK={leg={{'144','144'},7,2},arm={{'145','145'},6,2},head={{'146','146'},2,2},burn={{'147','147'},3,1},cut={{'148','148'},3,1},ribs={{'149','149'},4,1},
}function o.hurt(f,d,aO)local O=bK[d]if f.inj and f.inj.w>=O[2]then return end
f.inj={k=d,w=O[2]}f.health=x(8,f.health-8*O[3]);f.energy=x(5,f.energy-20)b.log(e(-4362),G(O[1])..'. '..(aO or''))return G(O[1])..'. '..(aO or'')end
function o.heal()
local f,w=b.person,m.S(b.hero)local R=f.inj
if not R or R.c then return false,e(-4363)end
if not w then return false,e(-4352)end
local aa,bY=aI.localClinicState(w)
if aa~='open'then return false,bY end
if f.cash<12 then return false,e(-1034)end
if not b.Week.spend(120)then return false,b.err end
return c.tx(function()f.cash=f.cash-12;R.c=1;R.w=x(1,math.ceil(R.w*0.6));o.msg=e(-4364);return true end)
end
local function e3(f,am)local aM
local ch=am and am.loadToday
local aN=(f.energy or 50)<30 and 1.6 or 1
local F=b.Jobs and b.Jobs.current
if ch and ch>=2 and F and aL((ch==3 and 0.1 or 0.035)*aN*(b.Week.tempo=='hard'and 1.4 or 1)*(b.year<1950 and 1.2 or 0.8))then
if i(100)<=1 then return o.die('work',e(-4365))end
aM=o.hurt(f,({'arm','cut','burn','leg','ribs'})[i(5)],e(-4366)..b.dollars(F.weeklyPay)..'.')
f.cash=f.cash+F.weeklyPay
if b.Maim and i(100)<=(ch==3 and 7 or 4)then aM=b.Maim.give(f,f.inj and f.inj.k=='burn'and'eye'or f.inj and f.inj.k=='leg'and'leg'or'arm',e(-4367))or aM end
end
local D,u=b.current(),m.city(b.hero)if(D==12 or D<=2)and b.heat(b.hero)<=2 and aL(0.03*aN*(S.age(f)>60 and 2.5 or 1))then
aM=o.hurt(f,i(2)==1 and'leg'or'arm',e(-4368))end
if not b.Street and u and not u.ghost and u.d and u.d.safe<=4 and aL(0.02*(5-u.d.safe)*(b.Goods and b.Goods.has('safe')and 0.5 or 1))then
if i(100)<=3 then return o.die('crime',e(-4369))end
local h=M(f.cash,10+H(f.cash*0.15));if h>120 then h=120 end
f.cash=f.cash-h
aM=o.hurt(f,i(2)==1 and'ribs'or'head',e(-4370)..b.dollars(h)..'.')
end
if aL(0.0006)then
local r=({{'14J','14J'},{'14K','14K'},{'14L','14L'},{'14M','14M'}})[i(4)]
return o.die('luck',G(r))end
return aM
end
function o.road(fK)local f=b.person
if not f or not f.alive or b.noEvents then return end
if aL(fK*0.012*(b.year<1960 and 1.3 or 1))then
if i(100)<=14 then o.die('crash',e(-4375));return end
b.err=o.hurt(f,({'ribs','head','leg','arm'})[i(4)],e(-4376))if b.Maim and i(100)<=7 then b.err=b.Maim.give(f,({'leg','lame','eye','arm'})[i(4)],e(-4376))or b.err end
end
end
function o.ageRisk(f)local t=S.age(f)return t<50 and 0 or M(60,1.5*1.1^(t-55)*(1.7-(f.health or 80)/130))end
function o.risk(...)return(c.F[10020]or c.cold(10020,function()return br,o,e,G,b,m,bA,M end))(...)end
local function bP(f,am)if not f.alive then return end
if f.inj then f.energy=x(0,f.energy-5*bK[f.inj.k][3])end
for W,z in ipairs(f.ail or{})do if z.s>=2 and not bA(z)then f.energy=x(0,f.energy-(z.s==3 and 10 or 4))end end
if b.noEvents then return end
local r=e3(f,am)if r and am and not am.stopReason then am.stopReason=r end
end
local ep={'b_side','b_heart','b_gas','b_river','b_mush','b_dog','b_roof','b_bone'}
local function aJ(f,am)if not f.alive then return end
local function aM(r)b.log(e(-7),r);if am and not am.stopReason then am.stopReason=r end end
local R=f.inj
if R then
if not R.c and(R.k=='cut'or R.k=='burn')and aL(b.year<1943 and 14 or 6)and(f.illness or 0)<2 then f.illness=2;aM(e(-4377))
elseif b.Maim and not R.c and R.k=='cut'and(f.illness or 0)>=2 and aL(b.year<1943 and 16 or 5)then aM(b.Maim.give(f,i(2)==1 and'arm'or'leg',e(-4378))or'')end
R.w=R.w-1
if R.w<=0 then
f.inj=nil
if not R.c and(R.k=='leg'or R.k=='arm')and i(100)<=30 then
local h=R.k=='leg'and 2 or 3;f.stats[h]=x(1,f.stats[h]-1)aM(G(bK[R.k][1])..e(-4379)..S.statNames()[h]..' -1.')else aM(G(bK[R.k][1])..e(-4380))end
end
end
if aL(o.ageRisk(f)/52)then
return o.die(S.age(f)>=65 and'age'or'heart',S.age(f)>=65 and e(-4381)or e(-4382))
end
if b.noEvents then return end
for W,d in ipairs(eJ)do if not o.find(f,d)and aL(o.yearly(f,d)/52)then o.catch(f,d)end end
for W,z in ipairs(f.ail or{})do
local O=br[z.k]if bA(z)then
elseif z.s==3 then
f.health=x(5,f.health-1)if O[3]>0 and aL(O[3])then return o.die(z.k,e(-4383))end
elseif aL(z.k=='tumor'and 4 or 1.3)then
z.s=z.s+1;z.v=1
aM(G(O[1])..': '..G(O[2])..'. '..(z.s==3 and e(-4384)or e(-4385)))end
end
if A()>=o.next and m.S(b.hero)then
local q=o.find(f,'heart')local bc={}for W,d in ipairs(ep)do if d=='b_side'and not o.seen[d]and i(4)==1 or d~='b_side'and(not o.seen[d]or A()-o.seen[d]>3650)then bc[#bc+1]=d end end
local d=q and q.s>=2 and not bA(q)and i(3)==1 and'b_heart'or bc[1]and bc[i(#bc)]
if d=='b_heart'and not q and(S.age(f)<48 or i(3)>1)then d=nil end
if not d then o.next=A()+60 elseif L.push(d,{c=m.S(b.hero)})then o.seen[d]=A();o.next=A()+80+i(110)end
end
end
local function fd(t)local aa=t.c and aI.localClinicState(t.c);return aa=='open'end
local function fu(cZ,cF,bC,cI,bo)return function(f,t)local h=type(cZ)=='function'and cZ(f,t)or cZ
if i(100)<=h then o.die(cF,G(bC));return G(bC)end
return L.fx(f,type(cI)=='function'and cI(f,t)or cI,t)..(bo and' '..G(bo)or'')end
end
local function gy(d)return function(f)return o.hurt(f,d)or''end end
L.ext.hurt=function(f,k)return o.hurt(f,k)end
L.later('b_side b_heart b_gas b_river b_mush b_dog b_roof b_bone',110,function()return o,e,L,b,fd,i,fu,H,x end)local function au(...)return(c.F[10021]or c.cold(10021,function()return br,o,S,bK,e,eT,G,b,m,bA,M,A,C end))(...)end
c.reg('body',{reset=function()o.next,o.seen,o.msg=40,{},nil end,day_step=bP,week_end=aJ,extra=function()return{n=o.next,l=o.seen,r=aC}end,setExtra=function(g)o.next,o.seen,o.msg=g.n or A()+20,type(g.l)=='table'and g.l or{},nil;aC=g.r or aC end,
screens={body=au},})
end
do
local b=c.V
local x,M,C,Q=c.math.max,c.math.min,c.math.round,c.math.clamp
local e=b.L
local m,S,L=b.World,b.Hero,b.Scene
local i=L.dice
local function A()return b.elapsed or 0 end
local al={next=12,seen={}}b.Days=al
local function eg(h,cf,ba,fI,fa)
return function(f,t)local F=b.Jobs and b.Jobs.current
local k=h==0 and 3+S.craftLevel(f,F and F.craftId or 3)/12 or f.stats[h]local aw=i(11)<=k+1
local u=aw and fI or fa
return e(u[1],u[2])..' '..L.fx(f,aw and cf or ba,t)end
end
L.ext.skl=function(f,k)local F=b.Jobs and b.Jobs.current;if F then S.gainCraft(f,F.craftId or 3,k);return e(-4464)..k..'.'end end
L.ext.raise=function(f,k)local F=b.Jobs and b.Jobs.current
if F then F.basePay=(F.basePay or F.weeklyPay)+x(1,C(F.weeklyPay*k/100));F.weeklyPay=b.Jobs.effectivePay(f,F.basePay,F.craftId or 3);return e(-4465)..b.dollars(F.weeklyPay)..e(-3264)end
end
L.ext.fine=function(f,k)local F=b.Jobs and b.Jobs.current;local h=M(f.cash,x(2,C((F and F.weeklyPay or 20)*k/100)));f.cash=f.cash-h;return e(-4466)..b.dollars(h)..'.'end
L.ext.bonus=function(f,k)local F=b.Jobs and b.Jobs.current;local h=x(2,C((F and F.weeklyPay or 20)*k/100));f.cash=f.cash+h;return e(-4467)..b.dollars(h)..'.'end
L.ext.sack=function()if b.Jobs.current then b.Jobs.quit();return e(-4468)end end
L.later('d_cow d_hail d_change d_queue d_press d_plan d_night d_hen d_dunce d_mother d_case d_rumor d_penny d_rider d_road d_salt d_wall d_wire d_bug d_sweep d_cut d_strike d_invent d_cat d_wallet d_lot d_photo d_noise d_old d_class',111,function()return e,L,b,i,x,eg end)local cB={[8]={'d_cow','d_hail'},[9]={'d_change','d_queue'},[12]={'d_night','d_hen'},[13]={'d_dunce','d_mother'},[14]={'d_case'},[15]={'d_rumor'},[11]={'d_penny'},
[19]={'d_rider','d_road'},[20]={'d_salt'},[21]={'d_wall'},[17]={'d_wire'},[18]={'d_wire'},[22]={'d_bug'},[10]={'d_sweep'},}for a=1,7 do cB[a]={'d_press','d_plan'}end
local e1={'d_cut','d_strike','d_invent'}local dy={'d_cat','d_wallet','d_lot','d_photo','d_noise','d_old','d_class'}
al.STREET,al.TRADE,al.try=dy,cB,eg
local function fN(f,am)local F=b.Jobs and b.Jobs.current
if not f.alive or b.noEvents or not F or(F.weeksWorked or 0)<8 or b.Trip and b.Trip.away()or(b.EduLaw.prisonDays or 0)>0 then return end
local dO=b.Civic.econState(m.Cities()[F.cid])
local a5=({decline=25,stagnant=12,stable=5,boom=2})[dO.id]or 5
if(F.tier or 1)>=3 then a5=a5*0.6 end
if i(10000)>a5*10 then return end
local h=F.weeklyPay
local r=e(-4683)..(F.employer or'')..e(-4684)..b.dollars(h)..'.'
b.Jobs.quit();f.cash=f.cash+h;f.stress=M(100,(f.stress or 0)+10);al.off={F.cid,A()+(({decline=42,stagnant=28})[dO.id]or 14)}r=r..e(-4685)
b.log(e(-666),r)if am and not am.stopReason then am.stopReason=r end
end
function al.shut(w)return al.off and al.off[1]==w and A()<al.off[2]and al.off[2]-A()or nil end
local function aJ(f,am)fN(f,am)local w=m.S(b.hero)if not f.alive or A()<al.next or not w or(b.EduLaw.prisonDays or 0)>0 or L.q[1]or b.Trip and b.Trip.away()then return end
local F=b.Jobs and b.Jobs.current
local bV={}local function a1(gf,h,fE)for W,d in ipairs(gf or{})do if(not al.seen[d]or A()-al.seen[d]>fE)and(not al.fits or al.fits(d))then for W=1,h do bV[#bV+1]=d end end end end
if F then a1(cB[F.craftId or 3],5,400);if(F.weeksWorked or 0)>=8 then a1(e1,1,900)end end
a1(dy,1,900)local d=bV[1]and bV[i(#bV)]if d and L.push(d,{c=w})then al.seen[d]=A()end
al.next=A()+9+i(14)end
c.reg('days',{reset=function()al.next,al.seen,al.off=12,{},nil end,week_end=aJ,extra=function()return{n=al.next,s=al.seen,o=al.off}end,setExtra=function(g)al.next,al.seen,al.off=g.n or 0,g.s or{},g.o end})
end
do
local b=c.V
local H,M,x,C,Q,ac=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp,c.math.abs
local e=b.L
local m,S,L,aj,at=b.World,b.Hero,b.Scene,b.Jobs,b.Transit
local i=L.dice
local function G(k)return e(k[1],k[2])end
local function A()return b.elapsed or 0 end
local K={cur=nil,km=0,n=0,best=0}b.Runs=K
local eE={[32]='lorry',[33]='bus',[35]='train',[36]='train',[60]='plane'}local bE={[12]={'19E','19E'},[15]={'19F','19F'},[17]={'19G','19G'},[18]={'19H','19H'},[24]={'19I','19I'},[6]={'19J','19J'},[14]={'19K','19K'}}
local eG={call={'19L','19L'},lorry={'19M','19M'},bus={'19N','19N'},train={'19O','19O'},plane={'19N','19N'}}local dd={{'19P','19P'},{'19Q','19Q'},{'19R','19R'},{'19S','19S'},{'19T','19T'},{'19U','19U'},{'19V','19V'},{'19W','19W'}}
local ca={{'19X','19X'},{'19Y','19Y'},{'19Z','19Z'},{'19a','19a'},{'19b','19b'}}local ax={NAME=ca,SLOW={1,1.1,1.15,1.3,1.2},ADD={0,4,6,8,11},FAST={1.4,2.3,2.7,2.9,3.8}}b.Sky=ax
function ax.make(d1)local ak,aK,J={},0,1
for N=1,#d1 do
if aK==0 then
local u,E,gp=b.heat(d1[N]),i(10),J
if E<=4 then J=1 elseif u<=-4 then J=E<=8 and 4 or E==9 and 5 or 3 elseif u<=2 then J=E<=7 and 5 or E<=9 and 4 or 3 else J=E<=8 and 2 or 3 end
if J==gp and J>1 then J=1 end
aK=(J==1 and 2 or 1)+i(3)end
ak[N]=J;aK=aK-1
end
return ak
end
function ax.ahead(b1,N)local J,h=b1[N]or 1,0
while b1[N+h]==J do h=h+1 end
local d_=b1[N+h]return G(ca[J])..e(-4710)..x(1,h)..(d_ and e(-4711)..G(ca[d_])or e(-4712))end
function ax.paint(J,gv,b4)
if J==1 or b.dry then return end
local d=0
for v=gv+14,b4-16,J==3 and 22 or 40 do
d=d+1
for g=14+d*23%46,466,J==3 and 116 or 58 do
if J==2 then b.line(g,v,g-6,v+13)elseif J==3 then b.line(g,v,M(474,g+70),v)elseif J==4 then b.line(g-4,v,g+4,v);b.line(g,v-4,g,v+4)else b.line(g-5,v+3,g,v-4);b.line(g,v-4,g+5,v+3);b.line(g+5,v+3,g-5,v+3)end
end
end
end
function K.mode()local F=aj.current;return F and(eE[F.roleId]or bE[F.craftId]and(F.tier or 1)>=2 and'call')end
function K.away()return K.cur~=nil and K.cur.at~=nil and m.S(b.hero)==K.cur.to end
function K.grade()return 1+M(3,H(K.n/6))end
local function ek(...)return(c.F[10022]or c.cold(10022,function()return b,m,ac,x,C end))(...)end
K.ways=ek
local function f_(D)local bT=b.year>=1955;return D=='plane'and 0.14 or D=='train'and(bT and 0.3 or 0.42)or bT and 0.42 or 0.65 end
function K.offers(...)return(c.F[11001]or c.cold(11001,function()return dd,aj,K,b,H,x,M,A,f_,C,ek end))(...)end
local function cj(...)return(c.F[11002]or c.cold(11002,function()return b,m,H end))(...)end
local function c6(a)if a.q then a.sky=a.sky or ax.make(a.path);a.wx=a.sky[a.i]or 1;return end
local q=a.path[M(#a.path,H((a.i-0.5)*#a.path/a.n)+1)]local E=i(10)a.wx=E<=5 and 1 or b.heat(q)<=0 and 4 or E<=8 and 2 or 3
if a.m=='plane'then a.wind={i(5)-3,i(5)-3,i(5)-3}end
end
local function c3(a)if not a.q then return end
a.sky=ax.make(a.path)local bl,ab=a.hrs*60/a.n,0
for N=1,a.n do ab=ab+bl*ax.SLOW[a.sky[N]]end
a.plan,a.t0,a.used=C(ab*0.94+4),a.clock,0
end
function K.spare(a)local bl,ab=a.hrs*60/a.n,0
for N=a.i,a.over and 0 or a.n do ab=ab+bl*ax.SLOW[a.sky[N]or 1]end
return C(a.plan-a.used-ab)end
local function bB(a,u)a.late=a.late+u;a.used=a.used+u;a.clock=a.clock+u/60 end
K.lose=bB
function K.start(...)return(c.F[11003]or c.cold(11003,function()return c,aj,e,K,b,m,Q,i,M,A,C,c3,c6 end))(...)end
local aP={call={{{'19k','19k'},{{'19l','19l'},{t=10,l=-8,m=5},{'19m','19m'}},{{'19n','19n'},{t=45,z=5},{'19o','19o'}}},
{{'19p','19p'},{{'19q','19q'},{t=15,f=4,m=12},{'19r','19r'}},{{'19s','19s'},{m=3},{'19t','19t'}}},
{{'19u','19u'},{{'19v','19v'},{t=5},{'19w','19w'}},{{'19x','19x'},{t=15,m=6},{'19y','19y'}}},
{{'19z','19z'},{{'19+','19+'},{c=1,m=8},{'19-','19-'}},{{'1A0','1A0'},{m=-3},{'1A1','1A1'}}},
},lorry={{{'1A2','1A2'},{{'1A3','1A3'},{c=2,l=-6,m=8},{'1A4','1A4'}},{{'1A5','1A5'},{},{'1A6','1A6'}}},
{{'1A7','1A7'},{{'1A8','1A8'},{t=25,z=4},{'1A9','1A9'}},{{'1AA','1AA'},{l=-18},{'1AB','1AB'}}},
{{'1AC','1AC'},{{'1AD','1AD'},{t=-20,l=-8},{'1AE','1AE'}},{{'1AF','1AF'},{t=15,z=5},{'1AG','1AG'}}},
{{'1AH','1AH'},{{'1AI','1AI'},{t=35,z=6,f=4,m=8,k=1},{'1AJ','1AJ'}},{{'1AK','1AK'},{m=-4},{'1AL','1AL'}}},
},bus={{{'1AM','1AM'},{{'1AN','1AN'},{t=8,l=8,m=5},{'1AO','1AO'}},{{'1AP','1AP'},{l=-6},{'1AQ','1AQ'}}},
{{'1AR','1AR'},{{'1AS','1AS'},{l=8,z=2},{'1AT','1AT'}},{{'1AU','1AU'},{l=-12},{'1AV','1AV'}}},
{{'1AW','1AW'},{{'1AX','1AX'},{t=35,f=10,l=12,m=14},{'1AY','1AY'}},{{'1AZ','1AZ'},{t=12,l=4,z=6},{'1Aa','1Aa'}}},
{{'1Ab','1Ab'},{{'1Ac','1Ac'},{t=10,f=3,m=8},{'1Ad','1Ad'}},{{'1Ae','1Ae'},{m=-3},{'1Af','1Af'}}},
},train={{{'1Ag','1Ag'},{{'1Ah','1Ah'},{t=12,z=3},{'1Ai','1Ai'}},{{'1Aj','1Aj'},{l=-7,m=3},{'1Ak','1Ak'}}},
{{'1Al','1Al'},{{'1Am','1Am'},{t=25},{'1An','1An'}},{{'1Ao','1Ao'},{t=8,r=12,z=8},{'1Ap','1Ap'}}},
{{'1Aq','1Aq'},{{'1Ar','1Ar'},{t=22,z=4,k=1},{'1As','1As'}},{{'1At','1At'},{l=-20,r=5},{'1Au','1Au'}}},
{{'1Av','1Av'},{{'1Aw','1Aw'},{t=6,m=12,f=3},{'1Ax','1Ax'}},{{'1Ay','1Ay'},{m=-6},{'1Az','1Az'}}},
},plane={{{'1A+','1A+'},{{'1A-','1A-'},{t=15,z=6},{'1B0','1B0'}},{{'1B1','1B1'},{r=10,fu=-8},{'1B2','1B2'}}},
{{'1B3','1B3'},{{'1B4','1B4'},{t=8,l=10,fu=-6,m=8},{'1B5','1B5'}},{{'1B6','1B6'},{l=-3},{'1B7','1B7'}}},
{{'1B8','1B8'},{{'1B9','1B9'},{fu=-7,z=3},{'1BA','1BA'}},{{'1BB','1BB'},{r=8,t=-4},{'1BC','1BC'}}},
{{'1BD','1BD'},{{'1BE','1BE'},{t=-15,fu=-12,z=5},{'1BF','1BF'}},{{'1BG','1BG'},{z=12,k=2},{'1BH','1BH'}}},
},}K.EV=aP
K.EV=aP
local e_={call={{'1BI','1BI'},{'1BJ','1BJ'},{'1BK','1BK'}},
lorry={{'1BL','1BL'},{'1BM','1BM'},{'1BN','1BN'}},
bus={{'1BO','1BO'},{'1BP','1BP'},{'1BQ','1BQ'}},
train={{'1BR','1BR'},{'1BS','1BS'},{'1BT','1BT'}},
plane={{'1BU','1BU'},{'1BV','1BV'},{'1BW','1BW'}},
}local function cJ(...)return(c.F[11004]or c.cold(11004,function()return S,aj,K,b,Q,i,x end))(...)end
function K.crash(a)local f=b.person
a.load=x(0,a.load-35);a.late=a.late+50;a.used=a.used+50
if i(100)<=(a.m=='plane'and 12 or 5)then
b.Body.die('crash',a.m=='plane'and e(-4833)or e(-4834))
K.cur=nil;return
end
a.msg=(a.msg or'')..' '..(b.Body.hurt(f,({'ribs','arm','head','cut'})[i(4)],e(-4835))or'')end
function K.risk(...)return(c.F[11005]or c.cold(11005,function()return S,aj,ax,b,Q,x,C,cj end))(...)end
function K.here(a)if not a.q then return cj(a).town end
local q=a.path[a.i];local u=q and q>=1 and q<=b.totalHex and m.S(q)return u and u~=a.h and u~=a.to and not m.Cities()[u].ghost and u or nil
end
function K.minutes(a,d)local bl=a.hrs*60/a.n
if a.q then return bl*({1.3,1,0.74})[d]*ax.SLOW[a.wx or 1]*(a.m=='train'and a.st<15 and 1.4 or 1)end
if a.m=='plane'then return C(bl*(1-a.wind[d]*0.1))end
return C(bl*({1.25,1,0.8})[d]*(a.m=='train'and a.st<15 and 1.4 or 1))end
function K.go(...)return(c.F[11006]or c.cold(11006,function()return c,aP,e,K,G,e_,b,m,Q,i,bB,x,M,C,cj,c6 end))(...)end
function K.halt(...)return(c.F[11007]or c.cold(11007,function()return c,e,K,b,Q,i,cJ,x,M end))(...)end
function K.fill()local a=K.cur
if not K.here(a)then b.err=e(-4847);return false end
if a.fuel>92 then b.err=e(-4848);return false end
if b.person.cash<2 then b.err=e(-4849);return false end
return c.tx(function()b.person.cash=b.person.cash-2;a.fuel=100;cJ(a,{t=8});a.msg=e(-4850);return true end)
end
function K.onward()local a=K.cur
if not a or not a.q or a.ev or a.fin then return false end
local bq=a.wx
for W=1,80 do
if not K.go(a.sp or 2)then break end
if K.cur~=a or a.broken or a.at or a.ev or a.fin or a.over or a.msg or a.wx~=bq or a.z>=60 or a.fuel<20 or a.m=='train'and b.year<1956 and a.st<25 or K.here(a)then break end
b.pause(1)end
return true
end
function K.answer(d)local a=K.cur
local z=a and a.ev and aP[a.m][a.ev]if not z then return false end
return c.tx(function()a.ev=nil;a.msg=G(z[d+1][3]);cJ(a,z[d+1][2]);return true end)end
function K.brake(d)local a=K.cur;local I=a.fin
local bm=Q(4-C((I.w+I.s+(I.wx>1 and 2 or 0))/2.4),1,3)return c.tx(function()a.fin=nil
if d==bm then a.load=M(100,a.load+6);a.msg=e(-4851)elseif d<bm then bB(a,8);a.msg=e(-4852)
else a.load=x(0,a.load-22);a.msg=e(-4853);if d-bm>1 and i(12)==1 then K.crash(a)end end
if b.person.alive then K.arrive()end
return true
end)end
function K.land(...)return(c.F[11008]or c.cold(11008,function()return c,e,K,b,i,x,M end))(...)end
function K.arrive(...)return(c.F[11009]or c.cold(11009,function()return S,aj,e,eG,K,G,at,b,m,Q,H,x,M,A,C end))(...)end
function K.home(...)return(c.F[11010]or c.cold(11010,function()return c,e,K,b,i,x,c3,c6 end))(...)end
function K.locked()return K.cur~=nil and not K.cur.at end
local function c1(...)return(c.F[11011]or c.cold(11011,function()return ax,b,m,H,x,M end))(...)end
local function cK(g,v,cR,k)
b.text(g,v,cR,150,15);b.box(g+136,v+2,84,12);if k>0 then b.ink(g+138,v+4,H(80*M(100,k)/100),8)end
end
local function fe(a)local q=H(a.clock)%24;local D=H(a.clock*60)%60;return(q<10 and'0'or'')..q..':'..(D<10 and'0'or'')..D end
local eS={{'1C6','1C6'},{'1C7','1C7'},{'1C8','1C8'}}
local ez={{'1C9','1C9'},{'1CA','1CA'},{'1CB','1CB'}}local cz={{'1CC','1CC'},{'1CD','1CD'},{'1CE','1CE'},{'1CF','1CF'}}local function au(...)return(c.F[11012]or c.cold(11012,function()return c,bE,dd,aP,ez,aj,e,K,cz,eS,ax,G,b,m,ca,ac,fe,H,cK,bB,x,C,c1,cj end))(...)end
b.Rules.add('run',{'1DX','1DX'},
{'1DY','1DY'},
{'1DZ','1DZ'},
{'1Da','1Da'})c.reg('runs',{reset=function()K.cur,K.km,K.n,K.best,K.last,K.day,K.rest=nil,0,0,0,nil,nil,0 end,
extra=function()return{c=K.cur,km=K.km,n=K.n,b=K.best,r=K.rest}end,setExtra=function(g)K.cur,K.km,K.n,K.best,K.rest=g.c,g.km or 0,g.n or 0,g.b or 0,g.r or 0;local a=K.cur;if a and a.q and not a.plan then a.late=0;a.sky=nil;c3(a);a.i=1 end end,day_step=function()local a=K.cur;if a and a.at and(not aj.current or aj.current.cid~=a.h or aj.current.leaveUntil and A()>aj.current.leaveUntil)then K.cur=nil;b.Items.onHexEnter(b.hero)end end,
deal_cards=function(an)if K.cur then an[#an+1]={e(-4965)..m.title(m.Cities()[K.cur.h]),b.go('run')}elseif K.mode()and m.S(b.hero)==aj.current.cid then if K.mode()~='call'then an[#an+1]={e(-4966),b.go('run')}elseif A()>=(K.rest or 0)and#K.offers()>0 then an[#an+1]={e(-4967),b.go('run')}end end
end,screens={run=au},})
end
do
local b=c.V
local H,M,x,C,Q,ac=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp,c.math.abs
local e=b.L
local m,S,L,aj=b.World,b.Hero,b.Scene,b.Jobs
local i=L.dice
local function G(k)return e(k[1],k[2])end
local function A()return b.elapsed or 0 end
local l={cur=nil,next=10,last=-9,n=0,three=0,log={}}b.Hands=l
local dc={'lathe','lathe','lathe','lathe','lathe','lathe','lathe','field','till','field','ledger','dx','ledger','truth','truth','ledger','pipes','pipes','lathe','order','lathe','pipes','order','truth','tune','seek'}
local dv={[96]='till',[98]='till',[99]='quiz',[100]='quiz',[106]='order',[112]='quiz',[16]='quiz',[80]='quiz',[81]='quiz',[84]='order',[87]='quiz',[92]='seek',[61]='seek',[62]='seek',[63]='seek',[82]='dx',[86]='tune',[90]='ledger',[77]='quiz',[14]='cut',[15]='cut',[13]='dx',[54]='scale',[55]='scale',[56]='scale',[42]='pipes',[64]='pipes',[50]='order',[34]='pipes',[53]='truth',[65]='order',[57]='ledger'}
l.BY,l.ROLE=dc,dv
function l.kind(F)return F and(dv[F.roleId]or dc[F.craftId or 3])end
function l.pick(F)local d=l.kind(F)if d=='cut'then return({'cut','dx','cut','scale'})[i(4)]elseif d=='dx'then return i(2)==1 and'dx'or'scale'elseif d=='scale'and F.roleId==55 then return i(2)==1 and'dx'or'scale'end
if d=='motor'or d=='wheel'then if b.year<1912 then return'load'end;return i(3)==1 and(d=='motor'and'wheel'or'motor')or d end
if d=='wire'and b.year<1890 then return'pipes'end
if l.more and l.more[d]then return l.more[d](F)end
return d
end
local function bd()local F=aj.current;local h=S.craftLevel(b.person,F and F.craftId or 3);return h<30 and 1 or h<60 and 2 or 3 end
local j={}l.G=j
local function X(...)return(c.F[11013]or c.cold(11013,function()return j,l,S,aj,e,G,b,i,x,M,A,C end))(...)end
local function gz(g,v,E,I)for d=-E,E,2 do local J=H(I(d));if J>0 then b.ink(g-J,v+d,J*2+1,2)end end end
local function ad(fD)return function()c.tx(function()fD(l.cur);return true end)end end
l.finish,l.act=X,ad
local eR={{{'1Dl','1Dl'},{'1Dm','1Dm'},{'1Dn','1Dn'}},{{'36,6','98.6'},{'37,5','99.5'},{'39,4','103'}},{{'1Do','1Do'},{'1Dp','1Dp'},{'1Dq','1Dq'}},
{{'1Dr','1Dr'},{'1Ds','1Ds'},{'1Dt','1Dt'}},{{'1Du','1Du'},{'1Dv','1Dv'},{'1Dw','1Dw'}},{{'1Dx','1Dx'},{'1Dy','1Dy'},{'1Dz','1Dz'}},
}local bJ={{{'1D+','1D+'},1,2,1,1,2,1},{{'1D-','1D-'},2,3,1,2,1,1},{{'1E0','1E0'},1,3,1,2,3,1},{{'1E1','1E1'},1,2,2,2,1,1},{{'1E2','1E2'},1,2,3,1,1,2},{{'1E3','1E3'},3,1,1,3,1,3},{{'13j','13j'},1,1,3,3,1,3},{{'13d','13d'},3,1,1,1,1,1},{{'1E4','1E4'},1,1,1,1,1,1},{{'1E5','1E5'},2,2,1,2,2,1},
}l.ILL=bJ
j.dx={name={'1E6','1E6'}}function j.dx.new(a,Y)a.ill,a.seen,a.max,a.who=i(#bJ),{},Y==1 and 4 or 3,i(900)local aG,b3={a.ill},{[a.ill]=true}while#aG<5 do local d=i(#bJ);if not b3[d]then b3[d]=true;aG[#aG+1]=d end end
table.sort(aG);a.o=aG
end
local function e7(a)local v=72
for W,N in ipairs(a.o)do
local r=''for d=1,6 do local h=bJ[N][d+1];if h>1 then r=r..(r~=''and', 'or'')..G(eR[d][h])end end
b.bold(16,v,G(bJ[N][1]),448,20)v=b.wrap(r==''and e(-4999)or r,v+26,444,21,3)+12
end
b.btn(8,622,464,60,e(-5000),ad(function()a.book=nil end))end
local dg={{'1E9','1E9'},{'1EA','1EA'},{'1EB','1EB'},{'1EC','1EC'},{'1ED','1ED'},{'1EE','1EE'}}j.scale={name={'1EF','1EF'}}
function j.scale.new(a,Y)a.w=Y==1 and{1,3,9}or{1,3,9,27}a.need,a.drug,a.i,a.l,a.r,a.miss={},{},1,{},{},0
for d=1,3 do a.need[d]=1+i(Y==1 and 12 or 39);a.drug[d]=(i(2)+(d-1)*2-1)%#dg+1 end
for d=1,#a.w do a.l[d],a.r[d]=false,false end
end
l.DRUG=dg
j.pipes={name={'1EG','1EG'}}local bG,bH={0,1,0,-1},{-1,0,1,0}local function d9(D,h)for W=1,h do D=((D<<1)&15)|(D>>3)end;return D end
function j.pipes.new(...)return(c.F[11014]or c.cold(11014,function()return bG,bH,ac,i,H,d9 end))(...)end
function j.pipes.lit(a)local J,q,be,R,d=a.w,a.h,{},{},1
if a.m[1]&8~=0 then R[1]=1;be[1]=true end
while d<=#R do
local N=R[d];d=d+1
for O=1,4 do if a.m[N]&(1<<(O-1))~=0 then
local g,v=(N-1)%J+bG[O],H((N-1)/J)+bH[O];local F=1+g+v*J
if g>=0 and g<J and v>=0 and v<q and not be[F]and a.m[F]&(1<<((O+1)%4))~=0 then be[F]=true;R[#R+1]=F end
end end
end
return be,be[J*q]and a.m[J*q]&2~=0
end
function j.pipes.draw(...)return(c.F[11015]or c.cold(11015,function()return j,e,b,ad,X,H,M,d9 end))(...)end
j.lathe={name={'1EK','1EK'}}local eX={{{'1EL','1EL'},{'1EM','1EM'},{'1EN','1EN'}},{{'1EO','1EO'},{'1EP','1EP'},{'1EQ','1EQ'}},{{'1ER','1ER'},{'1ES','1ES'},{'1ET','1ET'}},{{'1EU','1EU'},{'1EV','1EV'},{'1EN','1EN'}}}
local eQ={1,2,3,4,3,3,3,[19]=3,[21]=4}function j.lathe.new(a,Y)a.over,a.size,a.n,a.max,a.a=26+i(22),40+i(50),0,9-Y,a.gig and Y or bd()end
function j.lathe.draw(...)return(c.F[11016]or c.cold(11016,function()return aj,e,eQ,G,eX,b,ad,i,X,H,x end))(...)end
local co={1,5,10,25,50,100,200}local db={{'1Ei','1Ei'},{'1Ej','1Ej'},{'1Ek','1Ek'},{'1El','1El'},{'1Em','1Em'}}
j.till={name={'1En','1En'}}local function fw(h)local d=0;for N=#co,1,-1 do d=d+h//co[N];h=h%co[N]end;return d end
local function fR(h)return'$'..h//100 ..'.'..(h%100<10 and'0'or'')..h%100 end
function j.till.new(a,Y)a.i,a.q,a.put,a.bad,a.more=1,{},{},0,0;for d=1,3 do local b_=Y==1 and i(38)*5 or i(380);a.q[d]={b_,b_<=100 and(i(2)==1 and 100 or 200)or b_<=200 and 200 or 500,i(#db)}end end
l.BUYER=db
function l.change(a,ab,h)local R=a.q[a.i];local bm=R[2]-R[1]if ab~=bm then a.bad=a.bad+1;a.note=e(-5042)..fR(bm)..'.'else a.more=a.more+h-fw(bm);a.note=e(-5043)end
a.put={};a.i=a.i+1
if a.i>3 then a.i=3;X(a.bad==0 and(a.more<=1 and 3 or 2)or a.bad==1 and 1 or 0,a.bad==0 and e(-5044)or e(-5045))end
end
local eD={{'1Es','1Es'},{'1Et','1Et'},{'1Eu','1Eu'},{'1Ev','1Ev'},{'1Ew','1Ew'},{'1Ex','1Ex'},{'1Ey','1Ey'},{'1Ez','1Ez'},{'1E+','1E+'}}local eP={{'1E-','1E-'},{'1F0','1F0'},{'1F1','1F1'},{'1F2','1F2'},{'0bl','0bl'},{'1F3','1F3'},{'1F4','1F4'},{'1F5','1F5'},{'1F6','1F6'}}
j.order={name={'1F7','1F7'}}function j.order.new(a,Y)a.s,a.put={},{};local b3={};while#a.s<3+Y do local d=i(9);if not b3[d]then b3[d]=true;a.s[#a.s+1]=d end end end
function j.order.draw(...)return(c.F[11017]or c.cold(11017,function()return aj,e,eD,eP,G,b,ad,X,H end))(...)end
local e0={{'1FF','1FF'},{'1FG','1FG'},{'1FH','1FH'},{'1FI','1FI'}}j.truth={name={'1FJ','1FJ'}}local function ef(a,bf)local h=0;for d=1,4 do local r=a.s[d];local k;if r[1]==1 then k=bf==r[2]elseif r[1]==2 then k=bf~=r[2]else k=bf==r[2]or bf==r[3]end;if k then h=h+1 end end;return h end
l.truths=ef
function j.truth.new(...)return(c.F[11018]or c.cold(11018,function()return i,ef end))(...)end
local cv={{'1FK','1FK'},{'1FL','1FL'},{'1FM','1FM'},{'1FN','1FN'}}
function j.truth.draw(...)return(c.F[11019]or c.cold(11019,function()return e,cv,G,b,e0,ad,X end))(...)end
j.field={name={'1Fb','1Fb'}}function j.field.new(...)return(c.F[11020]or c.cold(11020,function()return bG,bH,b,i,H end))(...)end
function l.pass(...)return(c.F[11021]or c.cold(11021,function()return e,b,ac,X,H end))(...)end
j.seek={name={'1Fg','1Fg'}}function j.seek.new(a,Y)a.w=5+(Y>1 and 1 or 0);a.x,a.y,a.t,a.left,a.n=i(a.w),i(a.w),{},6-H(Y/3),0 end
function l.dig(a,t,B)local O=ac(t-a.x)+ac(B-a.y);a.t[t*10+B]=O;a.n=a.n+1;a.left=a.left-1
if O==0 then X(a.n<=4 and 3 or a.left>=1 and 2 or 1,e(-5099))elseif a.left<=0 then X(0,e(-5100))end
end
function l.gig(d,n)if l.cur and not l.cur.stars then b.err=e(-5101);b.screen='hands';return false end
local a={k=d,gig=n,day=A(),z=3}l.cur=a;j[d].new(a,n.lv or 1);b.screen='hands'return true
end
function l.start(d)
local F=aj.current
d=d or l.pick(F)if not d or l.cur and not l.cur.stars then return false end
local a={k=d,z=3}l.cur=a;j[d].new(a,bd());l.last=A();l.next=A()+14+i(14)b.screen='hands'return true
end
function l.ready()local F=aj.current;return F and l.kind(F)and m.S(b.hero)==F.cid and A()-l.last>=7 end
function l.take()if l.cur and not l.cur.stars then b.screen='hands';return true end
if not l.ready()then b.err=e(-5102)..x(1,7-(A()-l.last))..'.';return false end
if b.person.energy<20 then b.err=e(-5103);return false end
return c.tx(function()b.person.energy=b.person.energy-8;return l.start()end)end
local function au()local a=l.cur
if not a then b.screen=m.S(b.hero)and'place'or'map';return end
local n=j[a.k]b.header(G(n.name),a.gig and b.Gigs.title(a)or aj.current and aj.current.posTitle or nil)if a.stars then
b.Pen.seal(a.stars,a.quit and e(-5104)or nil)local v=b.wrap(a.text,330,444,28,5)+12
b.wrap(a.gain,v,444,24,4)b.btn(8,560,464,70,e(-1454),function()local dP=a.gig;l.cur=nil;if dP then b.Gigs.leave(dP)elseif b.Runs and b.Runs.cur and b.Runs.cur.at then b.screen='run'elseif l.back=='week'then l.back=nil;L.close()else b.screen='jobs'end end)
return
end
if not a.seenHow then
b.Rules.page(a.k,78,540)b.btn(8,548,464,70,a.was and e(-5105)or e(-5106),ad(function()a.seenHow,a.was=1,1 end))if a.gig and not a.gig.dark and not a.gig.hard and not a.was then b.btn(8,624,464,54,e(-5107),ad(function()X(1,e(-5108))end))end
return
end
if a.book then return e7(a)end
n.draw(a,72)if l.cur==a and not a.stars then b.Rules.mark(a.k,(n.at or{438,64})[1],(n.at or{438,64})[2],ad(function()a.seenHow=nil end))end
end
l.drawing=au
L.later('hand_call',112,function()return l,e,L end)
local bE={tune={'1Fu','1Fu'},quiz={'1Fv','1Fv'},seek={'1Fw','1Fw'},
cut={'1Fx','1Fx'},dx={'1Fy','1Fy'},scale={'1Fz','1Fz'},
pipes={'1F+','1F+'},lathe={'1F-','1F-'},till={'1G0','1G0'},
ledger={'1G1','1G1'},order={'1G2','1G2'},truth={'1G3','1G3'},field={'1G4','1G4'}}
local dA={tune={'1G5','1G5'},quiz={'1G6','1G6'},seek={'1G7','1G7'},
cut={'1G8','1G8'},dx={'1G9','1G9'},scale={'1GA','1GA'},
pipes={'1GB','1GB'},lathe={'1GC','1GC'},till={'1GD','1GD'},
ledger={'1GE','1GE'},order={'1GF','1GF'},truth={'1GG','1GG'},field={'1GH','1GH'}}
L.later('hand_thanks hand_claim',113,function()return L end)l.CALL,l.THANKS=bE,dA
local function aJ(f)
for d=#l.log,1,-1 do local z=l.log[d]if A()>=z.d and f.alive and not b.noEvents and not L.q[1]and(z.s==3 or aj.current)then table.remove(l.log,d);L.push(z.s==3 and'hand_thanks'or'hand_claim',{n=G(dA[z.k])});break end
end
local F=aj.current
if not(l.cur and l.cur.gig)and(not F or l.cur and A()-l.last>13)then l.cur=nil end
if not f.alive or b.noEvents or not F or A()<l.next or L.q[1]or not l.ready()or(F.weeksWorked or 0)<1 or(f.illness or 0)>1 or b.Trip and b.Trip.away()or l.cur then return end
local d=l.pick(F)if d and L.push('hand_call',{k=d,n=G(bE[d])})then l.next=A()+C((28+i(21))*M(3,1+l.n/15))end
end
c.reg('hands',{reset=function()l.cur,l.next,l.last,l.n,l.three,l.back,l.log,l.kept=nil,10,-9,0,0,nil,{},nil end,week_end=aJ,extra=function()return{c=l.cur,n=l.next,l=l.last,k=l.n,t=l.three,g=l.log,kp=l.kept}end,setExtra=function(g)l.kept=g.kp;l.cur,l.next,l.last,l.n,l.three,l.log=g.c,g.n or A()+5,g.l or-9,g.k or 0,g.t or 0,g.g or{};local a=l.cur;if a and not a.stars and a.z~=3 and j[a.k]then local n=a.gig;l.cur={k=a.k,gig=n,day=a.day or A(),z=3};j[a.k].new(l.cur,n and n.lv or 1)end end,
deal_cards=function(an)if l.cur and not l.cur.stars then an[#an+1]={e(-5149)..G(j[l.cur.k].name),b.go('hands')}elseif l.ready()then an[#an+1]={e(-5150),l.take}end end,
screens={hands=au},})
end
do
local b=c.V
local H,M,x,C,Q=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local e,ao=b.L,b.roll
local m,aH,aV,S,L,aW=b.World,b.Civic,b.Know,b.Hero,b.Scene,b.Social
local U={askDay={},seen={},known={},gift={},ask=nil,line=nil,said=nil,last={}}
b.Talk=U
local i=L.dice
local function G(k)return e(k[1],k[2])end
local function bR(h)return tostring(h or''):match('^%S+')or''end
local function A()return b.elapsed or 0 end
local ct={winter=function(g)return g.m==12 or g.m<=2 end,summer=function(g)return g.m>=6 and g.m<=8 end,autumn=function(g)return g.m>=9 and g.m<=11 end,spring=function(g)return g.m>=3 and g.m<=5 end,
cold=function(g)return g.heat<=-8 end,hot=function(g)return g.heat>=30 end,evening=function(g)return(b.hour or 8)>=18 end,morning=function(g)return(b.hour or 8)<11 end,job=function(g)return g.job end,idle=function(g)return not g.job end,boss=function(g)return b.Biz and b.Biz.firms and#b.Biz.firms>0 end,mayor=function(g)return b.Politics and b.Politics.mayorCid==g.npc.cid end,
ill=function(g)return(g.p.illness or 0)>0 end,tired=function(g)return g.p.energy<30 end,rich=function(g)return g.p.cash>=800 end,poor=function(g)return g.p.cash<12 end,family=function()return b.Family and b.Family.p end,kids=function()return b.Family and#b.Family.kids>0 end,alone=function()return not(b.Family and b.Family.p)end,
plant=function(g)return g.t.now>0 end,small=function(g)return g.t.class==1 end,large=function(g)return g.t.class>=3 end,crisis=function(g)return g.eco<0.95 end,boom=function(g)return g.eco>1.05 end,old=function(g)return g.npc.age>=50 end,young=function(g)return g.npc.age<32 end,friend=function(g)return g.npc.trust>=55 end,new=function(g)return g.npc.trust<15 end,warm=function(g)return g.npc.trust>=30 end,
jail=function(g)return S.trait(g.p,'record')end,elder=function(g)return S.age(g.p)>=55 end,modern=function()return b.year>=1990 end,past=function()return b.year<1960 end,colleague=function(g)return g.npc.slot<=2 and g.job end,}local dk={{{'1GV','1GV'},'new'},
{{'1GW','1GW'},'new'},{{'1GX','1GX'},'new'},
{{'1GY','1GY'},'new'},{{'1GZ','1GZ'},'warm'},
{{'1Ga','1Ga'},'friend'},{{'1Gb','1Gb'},'friend'},
{{'1Gc','1Gc'},'friend'},{{'1Gd','1Gd'},'warm'},
{{'1Ge','1Ge'}},{{'1Gf','1Gf'}},
{{'1Gg','1Gg'}},{{'1Gh','1Gh'}},{{'1Gi','1Gi'},'cold'},
{{'1Gj','1Gj'},'hot'},{{'1Gk','1Gk'},'morning'},{{'1Gl','1Gl'},'evening'},
{{'1Gm','1Gm'},'ill'},{{'1Gn','1Gn'},'tired'},
{{'1Go','1Go'},'mayor'},{{'1Gp','1Gp'},'boss'},
{{'1Gq','1Gq'},'idle'},{{'1Gr','1Gr'},'colleague'},
{{'1Gs','1Gs'},'kids'},{{'1Gt','1Gt'},'winter'},
{{'1Gu','1Gu'},'spring'},}local bt={work={{{'1Gv','1Gv'}},
{{'1Gw','1Gw'},nil,2},{{'1Gx','1Gx'}},
{{'1Gy','1Gy'},nil,2},{{'1Gz','1Gz'}},
{{'1G+','1G+'},'plant'},{{'1G-','1G-'},'idle'},
{{'1H0','1H0'},'idle'},{{'1H1','1H1'},'boss'},
{{'1H2','1H2'},'colleague'},{{'1H3','1H3'},'colleague'},
{{'1H4','1H4'},'crisis'},{{'1H5','1H5'},'boom'},
{{'1H6','1H6'},'old'},{{'1H7','1H7'},'young'},
{{'1H8','1H8'},'old'},{{'1H9','1H9'},nil,3},
{{'1HA','1HA'},nil,4},},town={{{'1HB','1HB'}},
{{'1HC','1HC'},'small'},{{'1HD','1HD'},'large'},
{{'1HE','1HE'},'plant'},{{'1HF','1HF'}},
{{'1HG','1HG'}},{{'1HH','1HH'},'old'},
{{'1HI','1HI'},nil,6},{{'1HJ','1HJ'}},
{{'1HK','1HK'}},{{'1HL','1HL'}},
{{'1HM','1HM'},'crisis'},{{'1HN','1HN'},'boom'},
{{'1HO','1HO'},'mayor'},{{'1HP','1HP'},'summer'},
{{'1HQ','1HQ'},'autumn'},{{'1HR','1HR'},nil,4},
{{'1HS','1HS'},nil,3},},gossip={{{'1HT','1HT'}},
{{'1HU','1HU'},'warm'},{{'1HV','1HV'}},
{{'1HW','1HW'}},{{'1HX','1HX'}},
{{'1HY','1HY'}},{{'1HZ','1HZ'}},
{{'1Ha','1Ha'},nil,6},{{'1Hb','1Hb'},nil,3},
{{'1Hc','1Hc'},'rich'},{{'1Hd','1Hd'},'jail'},
{{'1He','1He'}},{{'1Hf','1Hf'},'small'},
{{'1Hg','1Hg'},'plant'},},complain={{{'1Hh','1Hh'}},
{{'1Hi','1Hi'},nil,4},{{'1Hj','1Hj'},'old'},
{{'1Hk','1Hk'}},{{'1Hl','1Hl'},'tired'},
{{'1Hm','1Hm'},'poor'},{{'1Hn','1Hn'}},
{{'1Ho','1Ho'},nil,3},{{'1Hp','1Hp'}},
{{'1Hq','1Hq'},'ill'},},praise={{{'1Hr','1Hr'}},
{{'1Hs','1Hs'}},{{'1Ht','1Ht'}},
{{'1Hu','1Hu'}},{{'1Hv','1Hv'}},
{{'1Hw','1Hw'},nil,2},{{'1Hx','1Hx'},nil,5},{{'1Hy','1Hy'}},
},}local b5={work={{'1Hz','1Hz'},{'1H+','1H+'}},town={{'1H-','1H-'},{'1I0','1I0'}},
gossip={{'1I1','1I1'},{'1I2','1I2'}},
complain={{'1I3','1I3'},{'1I4','1I4'}},
praise={{'1I5','1I5'},{'1I6','1I6'}},life={{'1I7','1I7'},{'1I8','1I8'}},
}local dm={{'1I9','1I9'},{'1IA','1IA'},
{'1IB','1IB'},{'1IC','1IC'},
{'1ID','1ID'},{'1IE','1IE'},
{'1IF','1IF'},{'1IG','1IG'},
{'1IH','1IH'},{'1II','1II'},
{'1IJ','1IJ'},{'1IK','1IK'},
}local dn={{'1IL','1IL'},{'1IM','1IM'},{'1IN','1IN'},{'1IO','1IO'},{'1IP','1IP'},
}local dx={{'1IQ','1IQ'},{'1IR','1IR'},{'1IS','1IS'},{'1IT','1IT'},{'1IU','1IU'},
}local dp={{{'1IV','1IV'},
{'1IW','1IW'},{'1IX','1IX'},
{'1IY','1IY'}},{{'1IZ','1IZ'},{'1Ia','1Ia'},
{'1Ib','1Ib'},{'1Ic','1Ic'}},
{{'1Id','1Id'},
{'1Ie','1Ie'},{'1If','1If'},
{'1Ig','1Ig'}},{{'1Ih','1Ih'},{'1Ii','1Ii'},
{'1Ij','1Ij'},{'1Ik','1Ik'}},
{{'1Il','1Il'},{'1Im','1Im'},
{'1In','1In'},{'1Io','1Io'}},
}local bi={0,18,32,46,60}local a7={{{'1Ip','1Ip'},{{{'1Iq','1Iq'},3,{'1Ir','1Ir'},nil,'56','1'},{{'1Is','1Is'},4,{'1It','1It'},{stress=-4},'14'},{{'1Iu','1Iu'},4,{'1Iv','1Iv'},nil,'3'}}},
{{'1Iw','1Iw'},{{{'1Ix','1Ix'},4,{'1Iy','1Iy'},{satiety=4,mood=3},'15'},{{'1Iz','1Iz'},5,{'1I+','1I+'},{craft={11,1}},'24'},{{'1I-','1I-'},1,{'1J0','1J0'},nil,'4','15'}}},
{{'1J1','1J1'},{{{'1J2','1J2'},7,{'1J3','1J3'},nil,'12'},{{'1J4','1J4'},6,{'1J5','1J5'},{energy=-4,mood=5},'35'},{{'1J6','1J6'},-2,{'1J7','1J7'},nil,'4'}}},
{{'1J8','1J8'},{{{'1J9','1J9'},5,{'1JA','1JA'},nil,'56'},{{'1JB','1JB'},2,{'1JC','1JC'},{stress=2},'3','4'},{{'1JD','1JD'},2,{'1JE','1JE'},nil,'24'}}},
{{'1JF','1JF'},{{{'1JG','1JG'},7,{'1JH','1JH'},{mood=8,energy=-6,stress=-5},'15'},{{'1JI','1JI'},5,{'1JJ','1JJ'},{satiety=12,mood=5},'35'},{{'1JK','1JK'},0,{'1JL','1JL'}}}},
{{'1JM','1JM'},{{{'1JN','1JN'},6,{'1JO','1JO'},nil,'14'},{{'1JP','1JP'},4,{'1JQ','1JQ'},nil,'2'},{{'1JR','1JR'},-3,{'1JS','1JS'}}}},
{{'1JT','1JT'},{{{'1JU','1JU'},6,{'1JV','1JV'},{mood=4},'1345'},{{'1JW','1JW'},4,{'1JX','1JX'},nil,'4'},{{'1JY','1JY'},-4,{'1JZ','1JZ'},nil,'2','15'}}},
{{'1Ja','1Ja'},{{{'1Jb','1Jb'},8,{'1Jc','1Jc'},{energy=-6},'126'},{{'1Jd','1Jd'},8,{'1Je','1Je'},{cash=-2},'1'},{{'1Jf','1Jf'},1,{'1Jg','1Jg'}}}},
{{'1Jh','1Jh'},{{{'1Ji','1Ji'},6,{'1Jj','1Jj'},{mood=3},'124'},{{'1Jk','1Jk'},4,{'1Jl','1Jl'},nil,'26'},{{'1Jm','1Jm'},5,{'1Jn','1Jn'},{stress=-6},'35'}}},
{{'1Jo','1Jo'},{{{'1Jp','1Jp'},9,{'1Jq','1Jq'},{energy=-14,mood=3},'25'},{{'1Jr','1Jr'},6,{'1Js','1Js'},{cash=-3},'6'},{{'1Jt','1Jt'},-2,{'1Ju','1Ju'}}}},
{{'1Jv','1Jv'},{{{'1Jw','1Jw'},5,{'1Jx','1Jx'},{mood=2},'16'},{{'1Jy','1Jy'},4,{'1Jz','1Jz'},nil,'4'},{{'1J+','1J+'},3,{'1J-','1J-'},{mood=5},'35','4'}},'alone'},
{{'1K0','1K0'},{{{'1K1','1K1'},6,{'1K2','1K2'},nil,'124'},{{'1K3','1K3'},5,{'1K4','1K4'},{mood=3},'356'},{{'1K5','1K5'},7,{'1K6','1K6'},{stress=3},'26'}},'boss'},
{{'1K7','1K7'},{{{'1K8','1K8'},5,{'1K9','1K9'},{fame=1},'126'},{{'1KA','1KA'},4,{'1KB','1KB'},{mood=3},'35'},{{'1KC','1KC'},3,{'1KD','1KD'},nil,'4'}}},
{{'1KE','1KE'},{{{'1KF','1KF'},4,{'1KG','1KG'},{craft={12,1}},'2'},{{'1KH','1KH'},5,{'1KI','1KI'},nil,'135'},{{'1KJ','1KJ'},4,{'1KK','1KK'},nil,'6'}}},
{{'1KL','1KL'},{{{'1KM','1KM'},3,{'1KN','1KN'},{mood=5,energy=-3},'246'},{{'1KO','1KO'},6,{'1KP','1KP'},{satiety=5},'135'},{{'1KQ','1KQ'},1,{'1KR','1KR'}}}},
{{'1KS','1KS'},{{{'1KT','1KT'},8,{'1KU','1KU'},{cash=-2},'12'},{{'1KV','1KV'},2,{'1KW','1KW'},{mood=3},'35'},{{'1KX','1KX'},2,{'1KY','1KY'}}},'autumn'},
{{'1KZ','1KZ'},{{{'1Ka','1Ka'},5,{'1Kb','1Kb'},nil,'24'},{{'1Kc','1Kc'},4,{'1Kd','1Kd'},nil,'15'},{{'1Ke','1Ke'},7,{'1Kf','1Kf'},{energy=-8,health=1,satiety=6},'35'}}},
{{'1Kg','1Kg'},{{{'1Kh','1Kh'},6,{'1Ki','1Ki'},nil,'1356'},{{'1Kj','1Kj'},2,{'1Kk','1Kk'},nil,'24'},{{'1Kl','1Kl'},3,{'1Km','1Km'}}}},
{{'1Kn','1Kn'},{{{'1Ko','1Ko'},5,{'1Kp','1Kp'},nil,'126'},{{'1Kq','1Kq'},5,{'1Kr','1Kr'},{mood=2},'45'},{{'0kI','0kI'},2,{'1Ks','1Ks'},nil,'6','1'}}},
{{'1Kt','1Kt'},{{{'1Ku','1Ku'},5,{'1Kv','1Kv'},{mood=4},'356'},{{'1Kw','1Kw'},4,{'1Kx','1Kx'},nil,'14'},{{'1Ky','1Ky'},3,{'1Kz','1Kz'},nil,'2'}}},
{{'1K+','1K+'},{{{'1K-','1K-'},2,{'1L0','1L0'},{cash=3,mood=2}},{{'0Lc','0Lc'},6,{'1L1','1L1'},{satiety=25},'24'},{{'1L2','1L2'},7,{'1L3','1L3'},{cash=3,energy=-12},'2'}},'poor'},
{{'1L4','1L4'},{{{'1L5','1L5'},4,{'1L6','1L6'},nil,'2'},{{'1L7','1L7'},5,{'1L8','1L8'},nil,'14'},{{'1L9','1L9'},5,{'1LA','1LA'},{mood=4},'35'}},'kids'},
}local dq={work={2,3,2,2,1,2},town={2,1,3,1,2,3},life={3,2,3,0,2,2},joke={2,1,2,1,3,2},gossip={1,0,3,0,2,3},complain={3,2,2,2,0,1},advice={2,3,2,2,1,3},praise={2,1,2,0,3,1},}U.LIKE=dq
local eY={{'work',{'1LB','1LB'}},{'town',{'1LC','1LC'}},{'life',{'1LD','1LD'}},{'joke',{'1LE','1LE'}},
{'gossip',{'1LF','1LF'}},{'complain',{'1LG','1LG'}},{'advice',{'1LH','1LH'}},{'praise',{'1LI','1LI'}}}local eF={{'1LJ','1LJ'},{'1LK','1LK'},{'1LL','1LL'},{'1LM','1LM'}}
local function av(ai)return ai.cid..':'..ai.name end
function U.temper(ai)return ai.tr or 1 end
function U.moodOf(ai)local E=ao(ai.cid*31+#ai.name*7+ai.slot,A()+77,10);return E<=3 and 1 or E<=7 and 2 or E<=8 and 3 or 4 end
local function cC(ai)local u=m.Cities()[ai.cid]
local z=aH.econState and aH.econState(u)return{npc=ai,p=b.person,t=u,m=b.current(),heat=b.heat(b.hero),job=b.Jobs and b.Jobs.current,eco=z and z.mult or 1}end
local function bZ(u)local dF,O=nil,1e9
local g,v=m.xy(u.cells[1])for N,aG in ipairs(m.Cities())do
if aG~=u and not aG.ghost and aG.cells[1]then local t,B=m.xy(aG.cells[1]);local R=math.abs(t-g)+math.abs(B-v)+ao(N,A()+3,4);if R<O then dF,O=aG,R end end
end
return dF
end
function U.fill(...)return(c.F[11022]or c.cold(11022,function()return aH,S,e,L,aW,G,U,b,m,i,bR,bZ end))(...)end
local function c_(...)return(c.F[11023]or c.cold(11023,function()return ct,U,cC,i end))(...)end
U.pick=c_
function U.advice(...)return(c.F[11024]or c.cold(11024,function()return aH,ct,aV,e,U,b,m,cC,bZ,A,ao,C end))(...)end
function U.open(ai)ai.tr=ai.tr or 1
aW.selectedNpc=ai
U.ask,U.said,U.list=nil,nil,nil
U.line=c_(dk,ai,ai.tr)b.err=nil;b.screen='talk_npc'end
aW.openTalk=U.open
c.mods.social.openTalk=U.open
local function fv(f,fS,gj)f.mood=Q((f.mood or 60)+fS,0,100);f.stress=Q((f.stress or 0)+gj,0,100)end
local function bB(ai,h)local a=aV.addContact(ai.name,ai.role,ai.cid,0);a.trust=Q((a.trust or 14)-h,0,100)end
function U.say(...)return(c.F[12001]or c.cold(12001,function()return b5,dm,aV,e,dn,dp,dq,bt,dx,bi,aW,U,b,i,fv,bR,av,bB,x,A,c_,ao,C end))(...)end
function U.question(ai,h)local g,_=cC(ai),{}for N,R in ipairs(a7)do
if not R[3]or ct[R[3]](g)then local cY;for W,r in ipairs(U.seen)do cY=cY or r==100000+N end;if not cY then _[#_+1]=N end end
end
if h==nil and#_==0 then return end
local N=h or _[i(#_)]U.seen[#U.seen+1]=100000+N
if#U.seen>60 then table.remove(U.seen,1)end
U.ask=N;U.askText=U.fill(a7[N][1],ai)end
U.questions=#a7
function U.answer(...)return(c.F[12002]or c.cold(12002,function()return a7,c,aV,e,L,U,b,Q end))(...)end
local function bU(...)return(c.F[12003]or c.cold(12003,function()return S,e,aW,U,b,x,A end))(...)end
local function fP(...)return(c.F[12004]or c.cold(12004,function()return aV,e,aW,U,b,m,Q,A end))(...)end
local function fJ(ai)local f=b.person
if A()-(aW.helpedDay[ai.name]or-99)<14 then b.err=e(-5485);return end
c.tx(function()aW.helpedDay[ai.name]=A();f.hasRec=true
if f.cash<15 then f.cash=f.cash+12 end
b.log(e(-200),ai.name..e(-5486))U.said=nil;U.line=e(-5487)
end)end
function U.give(...)return(c.F[12005]or c.cold(12005,function()return c,aV,e,U,b,Q,H,av,M,A,C end))(...)end
local function au(...)return(c.F[12006]or c.cold(12006,function()return a7,e,eF,aW,G,eY,U,b,Q,H,fJ,av,bU,fP,x,M end))(...)end
local du={{{'1L-','1L-'},
{'1M0','1M0'},{'1M1','1M1'}},
{{'1M2','1M2'},
{'1M3','1M3'}},{{'1M4','1M4'},
{'1M5','1M5'}},{{'1M6','1M6'},
{'1M7','1M7'}},{{'1M8','1M8'},
{'1M9','1M9'}},{},}function U.request(c0,dL)
local _=du[c0.tpl or 0]if not _ or#_==0 then return dL end
local d=(#c0.name+(aW.lastReqDay or 0))%(#_+1)if d==0 then return dL end
local r=G(_[d]):gsub('{h}',bR(b.person.name)):gsub('{a}',tostring(c0.amt))return L.say({r,r},{})end
U.pools={HELLO=dk,SAY=bt,BAD=b5,JOKE=dm,LAUGH=dn,SILENCE=dx,LIFE=dp,ASK=a7,REQ=du}
local function b0()U.askDay={};U.seen,U.known,U.gift,U.last,U.ask,U.line,U.said,U.list={},{},{},{},nil,nil,nil,nil end
c.reg('talk',{reset=b0,week_end=function()for d,O in pairs(U.gift)do if A()-O>30 then U.gift[d]=nil end end;U.askDay={}end,
extra=function()return{s=U.seen,k=U.known,g=U.gift}end,setExtra=function(g)b0();U.seen,U.known,U.gift=g.s or{},g.k or{},g.g or{}end,screens={talk_npc=au},})
end
do
local b=c.V
local H,M,x,C,Q=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local e,ao=b.L,b.roll
local m,aH,aV,S,L,af,bv=b.World,b.Civic,b.Know,b.Hero,b.Scene,b.Items,b.Store
local V={w={},sold={},line=nil}
b.Goods=V
local i=L.dice
local function G(k)return e(k[1],k[2])end
local function A()return b.elapsed or 0 end
local function cV()return b.year*12+b.current()end
local aq=af.catalog()local bI=#aq+1
local cx={{{'1MA','1MA'},0.4,0.5,1,0,1,1,95,{'1MB','1MB'},{k='now',fx={satiety=24,mood=3},risk={9,{health=-5,energy=-10},{'1MC','1MC'}}}},
{{'1MD','1MD'},0.7,0.8,2,0,1,1,55,{'1ME','1ME'},{k='now',sea=true,fx={satiety=38,energy=-3,mood=2}}},{{'1MF','1MF'},1.0,1.4,4,1870,1,2,45,{'1MG','1MG'},{k='now',south=true,g=1,like='136',fx={health=2,mood=4,satiety=8}}},
{{'1MH','1MH'},0.2,0.3,3,0,1,2,70,{'1MI','1MI'},{k='now',g=1,like='2456',fx={energy=16,stress=5}}},{{'1MJ','1MJ'},0.1,0.2,2,0,1,1,70,{'1MK','1MK'},{k='now',g=1,like='14',fx={stress=-9,energy=-3}}},
{{'1ML','1ML'},0.4,0.8,4,1860,1,2,75,{'1MM','1MM'},{k='now',g=1,like='1356',fx={mood=7,satiety=8},risk={12,{health=-2,stress=4},{'1MN','1MN'}}}},
{{'1MO','1MO'},0.9,0.7,4,0,1,1,50,{'1MP','1MP'},{k='now',g=1,like='1246',fx={health=3,satiety=10}}},{{'1MQ','1MQ'},1.2,1.0,5,0,1,2,65,{'1MR','1MR'},{k='now',g=1,like='1356',fx={stress=-12,mood=8,health=-2,energy=-6}}},
{{'1MS','1MS'},0.8,0.7,3,0,1,1,70,{'1MT','1MT'},{k='now',g=1,like='25',fx={stress=-20,mood=6,health=-4,energy=-14},risk={18,{cash=-3,fame=0,mood=-8},{'1MU','1MU'}}}},
{{'1MV','1MV'},0.2,0.3,3,0,1,1,80,{'1MW','1MW'},{k='now',g=1,like='26',fx={stress=-10,health=-3}}},{{'1MX','1MX'},1.6,3.0,14,0,2,1,70,{'1MY','1MY'},{k='keep',on='feet',n=45,start={stress=4,energy=-4},made={11}}},
{{'1MZ','1MZ'},0.5,1.2,6,0,2,1,60,{'1Ma','1Ma'},{k='keep',on='under',n=30,made={8,9,28,29}}},{{'1Mb','1Mb'},0.3,4.0,9,0,2,2,55,{'1Mc','1Mc'},{k='keep',on='head',n=40,g=1,like='56',charm=10,lose={5,{'1Md','1Md'}},made={9}}},
{{'1Me','1Me'},0.1,0.2,8,0,2,2,45,{'1Mf','1Mf'},{k='keep',on='neck',n=50,g=1,like='1356',charm=6,made={28,9}}},{{'1Mg','1Mg'},0.6,1.5,4,0,2,1,75,{'1Mh','1Mh'},{k='keep',n=50,wk={stress=-1},lose={8,{'1Mi','1Mi'}}}},
{{'1Mj','1Mj'},0.1,0.8,3,0,2,1,55,{'1Mk','1Mk'},{k='keep',on='head',n=24,hot=true,wk={energy=4},zone=3}},{{'1Ml','1Ml'},0.2,0.2,7,1860,2,2,60,{'1Mm','1Mm'},{k='keep',n=10,g=1,like='1356',charm=12}},
{{'1Mn','1Mn'},0.3,0.4,5,0,2,1,65,{'1Mo','1Mo'},{k='keep',n=35,job=2,bad={8,{health=-1,mood=-2},{'1Mp','1Mp'}}}},
{{'1Mq','1Mq'},1.8,8.0,16,0,3,2,45,{'1Mr','1Mr'},{k='keep',music=true,n=200,wk={mood=3,stress=-2},bad={10,{stress=5},{'1Ms','1Ms'}},made={24}}},
{{'1Mt','1Mt'},7.0,20.0,34,1898,3,2,45,{'1Mu','1Mu'},{k='keep',n=250,home=true,wk={mood=4,stress=-2,cash=-0.5}},1965},{{'1Mv','1Mv'},5.0,14.0,30,1926,3,1,55,{'1Mw','1Mw'},{k='keep',n=250,home=true,wk={mood=3,stress=1},made={7,2}}},
{{'1Mx','1Mx'},14.0,60.0,85,1951,3,2,60,{'1My','1My'},{k='keep',n=300,home=true,wk={mood=5,energy=-3}}},{{'1Mz','1Mz'},9.0,25.0,38,1870,3,1,50,{'1M+','1M+'},{k='keep',n=260,home=true,wk={cash=2.5,energy=-4},craft={2,12},made={8,28}}},
{{'1M-','1M-'},0.8,1.5,6,0,3,1,55,{'1N0','1N0'},{k='keep',n=150,g=1,like='246',wk={stress=-2},bad={10,{mood=-3},{'1N1','1N1'}},made={24}}},
{{'1N2','1N2'},1.1,1.6,32,1895,3,2,40,{'1N3','1N3'},{k='keep',n=180,wk={mood=2,cash=1},craft={23,5},lose={1,{'1N4','1N4'}}}},
{{'1N5','1N5'},2.0,5.0,8,1893,3,1,65,{'1N6','1N6'},{k='keep',n=120,home=true,wk={cash=1},bad={3,{health=-7,stress=8},{'1N7','1N7'}},made={16,15}},1975},
{{'1N8','1N8'},3.0,10.0,4,0,3,1,55,{'1N9','1N9'},{k='keep',n=120,home=true,g=1,like='14',wk={mood=1},lose={2,{'1NA','1NA'}}}},
{{'1NB','1NB'},3.2,9.0,2,0,3,1,40,{'1NC','1NC'},{k='keep',n=500,g=1,like='14',wk={stress=-3,mood=3,cash=-0.7},bad={9,{energy=-5,mood=1},{'1ND','1ND'}},lose={1,{'1NE','1NE'}}}},
{{'1NF','1NF'},0.1,0.1,24,1905,3,2,50,{'1NG','1NG'},{k='keep',on='wrist',n=220,g=1,like='256',job=3,wk={stress=-1},lose={2,{'1NH','1NH'},city=2},made={14}}},
{{'1NI','1NI'},1.0,3.0,5,0,3,1,65,{'1NJ','1NJ'},{k='keep',n=70,water=true,wk={satiety=12,stress=-2},bad={12,{mood=-2},{'1NK','1NK'}}}},
{{'1NL','1NL'},1.5,2.0,5,0,4,1,70,{'1NM','1NM'},{k='keep',n=3,g=1,like='134',wk={mood=5,stress=-3,energy=-4},made={23}}},{{'1NN','1NN'},0.3,0.3,3,0,4,1,60,{'1NO','1NO'},{k='keep',n=12,g=1,like='35',joke=20,made={23}}},
{{'1NP','1NP'},0.6,0.8,7,0,4,1,55,{'1NQ','1NQ'},{k='keep',n=12,wk={energy=-3},craft={11,1},made={23}}},{{'1NR','1NR'},0.9,1.0,8,0,4,1,55,{'1NS','1NS'},{k='keep',n=12,wk={stress=2},craft={12,1},made={23}}},
{{'1NT','1NT'},1.4,1.5,12,0,4,2,45,{'1NU','1NU'},{k='keep',n=14,wk={mood=-1,stress=-1},craft={14,1},made={23}}},{{'1NV','1NV'},0.7,0.9,5,0,4,1,60,{'1NW','1NW'},{k='keep',n=14,g=1,like='135',wk={satiety=4},craft={20,1},bad={10,{health=-2,satiety=-5},{'1NX','1NX'}}}},
{{'1NY','1NY'},0.8,1.0,9,1895,4,2,45,{'1NZ','1NZ'},{k='keep',n=12,craft={17,1},wk={energy=-2},bad={8,{health=-3},{'1Na','1Na'}},made={23}}},
{{'1Nb','1Nb'},0.3,0.4,3,1850,4,1,65,{'1Nc','1Nc'},{k='now',fx={mood=2},guide=true}},{{'1Nd','1Nd'},0.3,0.3,4,0,5,1,70,{'1Ne','1Ne'},{k='now',fx={health=8},risk={45,{health=-14,mood=-4},{'1Nf','1Nf'}}},1962},
{{'1Ng','1Ng'},0.1,0.1,6,1936,5,1,70,{'1Nh','1Nh'},{k='keep',n=6,wk={health=1}}},{{'1Ni','1Ni'},0.4,0.4,3,1840,5,1,65,{'1Nj','1Nj'},{k='keep',n=5,wk={health=1,mood=-2},sea=true}},
{{'1Nk','1Nk'},0.1,0.1,5,1860,5,1,70,{'1Nl','1Nl'},{k='now',fx={stress=-25,energy=-12}}},{{'1Nm','1Nm'},0.1,0.1,6,1890,5,2,45,{'1Nn','1Nn'},{k='now',fx={energy=35,health=-5,stress=10}}},
{{'1No','1No'},0.3,0.6,4,1865,5,1,80,{'1Np','1Np'},{k='now',fx={health=5,mood=-1},made={10}}},{{'1Nq','1Nq'},0.2,0.3,2,0,6,1,80,{'1Nr','1Nr'},{k='keep',on='hands',n=12,hands=true,wk={stress=-2,energy=2}}},
{{'1Ns','1Ns'},0.4,0.4,6,1900,6,1,60,{'1Nt','1Nt'},{k='keep',n=60,safe=true,made={7}}},{{'1Nu','1Nu'},0.8,1.3,7,1907,6,1,60,{'1Nv','1Nv'},{k='keep',n=80,cold=true,wk={energy=5},lose={4,{'1Nw','1Nw'}},made={22,16}}},
{{'1Nx','1Nx'},0.3,2.0,2,0,7,1,70,{'1Ny','1Ny'},{k='gift',n=1,g=1,like='1356',warm=true}},{{'1Nz','1Nz'},0.5,1.2,4,0,7,1,60,{'1N+','1N+'},{k='now',g=1,like='15',kids=6,fx={mood=3},made={13,24}}},
{{'1N-','1N-'},0.3,0.6,7,0,7,2,45,{'1O0','1O0'},{k='gift',n=150,g=1,like='146',lose={2,{'1O1','1O1'}},made={17,25,16}}},
{{'1O2','1O2'},0.1,0.1,30,0,7,2,40,{'1O3','1O3'},{k='keep',on='pin',n=400,g=1,like='1356',charm=8,keepPrice=true,lose={2,{'1O4','1O4'},city=2},made={5}}},
{{'1O5','1O5'},0.0,0.0,2,1860,7,1,80,{'1O6','1O6'},{k='now',lottery=true,fx={}}},{{'1O7','1O7'},0.5,0.6,3,0,7,1,100,{'1O8','1O8'},{k='now',g=1,like='135',here=0,fx={satiety=16,mood=6}}},
{{'1O9','1O9'},0.2,0.3,2,0,7,1,100,{'1OA','1OA'},{k='gift',n=200,g=1,like='35',here=1}},{{'1OB','1OB'},1.5,1.6,5,0,7,1,100,{'1OC','1OC'},{k='now',g=1,like='126',here=2,fx={satiety=45,mood=-1,health=1}}},
{{'1OD','1OD'},0.1,0.2,9,0,7,1,100,{'1OE','1OE'},{k='keep',on='neck',n=60,g=1,like='1456',charm=8,here=3}},{{'1OF','1OF'},0.6,1.0,8,0,7,1,100,{'1OG','1OG'},{k='gift',n=300,g=1,like='246',here=4}},
{{'1OH','1OH'},0.4,0.4,6,0,7,1,100,{'1OI','1OI'},{k='now',g=1,like='256',here=5,fx={health=4,stress=-8,energy=-5}}},{{'1OJ','1OJ'},0.5,1.2,10,0,7,1,100,{'1OK','1OK'},{k='keep',on='neck',n=80,g=1,like='14',charm=4,warmth=true,here=6}},
{{'1OL','1OL'},0.2,0.2,7,0,7,1,100,{'1OM','1OM'},{k='keep',n=200,g=1,like='25',safe=true,here=7}},{{'1ON','1ON'},0.8,0.8,4,0,7,1,100,{'1OO','1OO'},{k='now',g=1,like='13456',here=8,fx={mood=8,satiety=12}}},
{{'1OP','1OP'},1.1,1.0,12,0,7,1,100,{'1OQ','1OQ'},{k='keep',n=300,g=1,like='36',here=9,wk={mood=1},bad={6,{stress=4},{'1OR','1OR'}}}},
}local j,bg={},{}for W,h in ipairs(cx)do
local P=#aq+1
aq[P]={P,h[1][1],h[1][2],h[2],h[3],h[4],h[5],h[6]==1 and 1 or h[6]==5 and 7 or 3,nil,h[11]}h[10].dep,h[10].class,h[10].seen=h[6],h[7],h[8]j[P]=h[10];bg[P]=h[9];af.SLOT[P]=h[10].on
end
V.G,V.first=j,bI
local eI={1,5,2,2,3,4,6,6,6,3,6,6,6,6,5,5,2}local et=#cx
cx=nil
local eu={{'1OS','1OS'},{'05E','05E'},{'05s','05s'},{'1OT','1OT'},{'1OU','1OU'},{'1OV','1OV'},{'1OW','1OW'},{'1OX','1OX'}}function V.dep(P)return j[P]and j[P].dep or eI[P]end
local bC=af.note
function af.note(P)return bg[P]and G(bg[P])or bC(P)end
local function dX(u,n)if n.made and u.now>0 then for W,R in ipairs(u.items)do for W,D in ipairs(n.made)do if R==D then return true end end end end
end
local function c7(u)local dT=u.cells[1]
for O=1,6 do local F=m.near and m.near(dT,O)or nil;if F and m.W(F)~=nil then return true,m.W(F)==0 end;if F and m.stream and m.stream(dT,F)then return true end end
end
V.wet=c7
function V.stock(w,O,a3)local u,n=m.Cities()[w],j[O[1]]if not u or u.ghost or b.year<O[7]or(O[10]and b.year>O[10])then return 0 end
if n.here then return w%10==n.here and 4 or 0 end
if dX(u,n)then return 6+w%4 end
if u.class<n.class then return 0 end
if u.class==1 then
if n.dep==4 or n.dep==5 and not aH.has(u,3)then return 0 end
if not aH.has(u,19)and n.dep~=1 then return 0 end
end
local c9=m.Z(u.cells[1])
local a0=n.seen-(u.class==1 and 22 or u.class==2 and 6 or 0)if n.south then a0=a0+(c9==3 and 45 or c9==1 and-22 or 0)end
if n.zone and c9~=n.zone then a0=a0-40 end
if n.sea then local J,r=c7(u);a0=a0+(r and 45 or J and 10 or-35)end
if n.warm then local D=a3%12;a0=a0+((D>=4 and D<=9)and 25 or-35)end
if(ao(w*97+O[1]*13,5,100)+ao(w*89+O[1]*7,a3,100))/2>a0 then return 0 end
return 1+ao(w+O[1],a3+9,4)+(u.class>=3 and 2 or 0)end
local dU,gA=af.initTownState,af.unpackTownState
function V.restock(aa)local a3=cV()if aa.stock[0]==a3 then return aa end
local bc=dU(aa.cid)for W,O in ipairs(aq)do
local P=O[1]if j[P]then aa.stock[P]=V.stock(aa.cid,O,a3)else aa.stock[P]=x(aa.stock[P]or 0,bc.stock[P]or 0)end
end
aa.cash=x(aa.cash or 0,bc.cash);aa.stock[0]=a3;aa.dirty=true
return aa
end
function af.initTownState(w)local aa=dU(w);aa.stock[0]=nil;V.restock(aa);aa.dirty=false;return aa end
c.mods.items_housing.initTownState=af.initTownState
local b_=af.localPrice
function af.localPrice(...)return(c.F[12007]or c.cold(12007,function()return j,b,m,dX,x,b_,ao,C end))(...)end
function V.payout(u,P)local O,n=aq[P],j[P]local f=af.localPrice(u,O)if not n then return x(1,H(f*0.55))end
if n.here then return x(1,H(f*0.8))end
local aK=n.n and V.w[P]and Q(V.w[P]/n.n,0.2,1)or 1
return x(1,H(f*(n.keepPrice and 0.75 or 0.5)*(n.keepPrice and 1 or aK)))end
function af.sell(...)return(c.F[12008]or c.cold(12008,function()return c,aq,V,af,e,bv,b,m end))(...)end
local fb=af.buy
function af.buy(w,P,bx)local f5=not bx and af.canWear(P)local aw,bY=fb(w,P,bx)if aw and f5 then af.tidy();b.err=e(aq[P][2],aq[P][3])..e(-5666)end
local n=j[P]if aw and n and not bx and n.n and(af.bag[P]or 0)==1 then
V.w[P]=n.n
if n.start then L.fx(b.person,n.start,{})end
end
return aw,bY
end
function V.take(P)local h=af.bag[P]or 0
if h<=0 then return false end
af.bag[P]=h>1 and h-1 or nil
V.w[P]=h>1 and j[P]and j[P].n or nil
return true
end
function V.use(...)return(c.F[12009]or c.cold(12009,function()return c,aq,aH,j,V,af,aV,e,L,G,b,m,Q,i,M,C end))(...)end
local function gu(P,bW)if(af.bag[P]or 0)>0 then return'bag'end
if j[P].home and bW and(bW[P]or 0)>0 then return'home'end
end
local function fO()local a,f=m.S(b.hero),b.person
if not a or f.housing=='none'or f.homeCid~=a then return nil end
local aa=bv.activeTownId==a and bv.activeTownData or bv.swapActiveTown(a)return aa and aa.locker
end
function V.bonus(aA)local h=0
for P,R in pairs(af.bag)do if R>0 and j[P]then h=h+(j[P][aA]or 0)end end
return M(h,30)end
function V.has(aA)for P,R in pairs(af.bag)do if R>0 and j[P]and j[P][aA]then return true end end return false end
function V.liking(P,ee)local n=j[P]return n.like and n.like:find(tostring(ee),1,true)and 2 or(P+ee)%5==0 and 0 or 1,aq[P][6]
end
function V.gifts()local _={};for P,R in pairs(af.bag)do if R>0 and j[P]and j[P].g then _[#_+1]=P end end;table.sort(_,function(t,B)return aq[t][6]==aq[B][6]and t<B or aq[t][6]>aq[B][6]end);return _ end
function V.tip(w)local u=m.Cities()[w]
for W,O in ipairs(aq)do
local n=j[O[1]]if n and n.here==w%10 then return e('1Oh'..b.lower(O[2])..'1Oi','1Oj'..b.lower(O[3])..'1Ok')end
end
end
local gx={}function V.week(f,am)local bW,ab,bO=fO(),{mood=0,stress=0,health=0,energy=0,cash=0,satiety=0},{}local u=m.city(b.hero)local a2,D=b.heat(b.hero),b.current()local F=b.Jobs and b.Jobs.current
for P=bI,#aq do
local n=j[P]
local aF=n.k~='now'and gu(P,bW)if aF then
local fX=not(n.hot and a2<24)and not(n.cold and a2>0)and not(n.hands and not(F and(F.load or 1)>=2))and not(n.water and not(u and c7(u)))and not(n.home and not bW)if fX then
for d,k in pairs(n.wk or{})do ab[d]=ab[d]+k end
if n.craft and(n.craft[2]<=2 or A()%(n.craft[2]*7)<7)then bO[#bO+1]=n.craft[1]end
if n.bad and i(100)<=n.bad[1]then L.fx(f,n.bad[2],{});b.log(e(-5679),G(n.bad[3]))end
end
if aF=='bag'then
local fF=n.lose and i(100)<=n.lose[1]and not(n.lose.city and(not u or u.class<n.lose.city))and not(b.jailed and b.jailed())
if fF then V.take(P);b.log(e(-5679),G(n.lose[2]));if am then am.note=G(n.lose[2])end
else
V.w[P]=(V.w[P]or n.n or 50)-1
if V.w[P]<=0 then
V.take(P)b.log(e(-5679),e(aq[P][2],aq[P][3])..(n.dep==4 and e(-5680)or P and n.warm and e(-5681)or n.dep==5 and e(-5682)or e(-5683)))
end
end
end
end
end
f.mood=Q((f.mood or 60)+Q(ab.mood,-5,7),0,100);f.stress=Q((f.stress or 0)+Q(ab.stress,-7,5),0,100)if ab.health>0 then S.heal(f,M(2,ab.health))end
f.energy=Q(f.energy+Q(ab.energy,-8,8),0,100);f.satiety=Q((f.satiety or 50)+Q(ab.satiety,0,14),0,100)
local a=ab.cash+(V.cents or 0)local el=a>=0 and H(a)or-H(-a)V.cents=a-el;f.cash=x(0,f.cash+el)for d=1,M(2,#bO)do if S.craftLevel(f,bO[d])<45 then S.gainCraft(f,bO[d],1)end end
local a3=cV()for d in pairs(V.sold)do if tonumber(d:match('^%d+:(%d+)'))~=a3 then V.sold[d]=nil end end
end
local gi,f8=S.stepEnergy,S.illnessRisk
function S.stepEnergy(f,a)local z=gi(f,a);if(af.bag[bI+10]or 0)>0 then z=math.ceil(z*0.85)end;return z end
function S.illnessRisk(f,aA)local E,aO=f8(f,aA)local D=b.current()if(D==12 or D<=2)and((af.bag[bI+11]or 0)>0 or V.has('warmth'))then E=x(1,E-2)end
return E,aO
end
function V.used(...)return(c.F[12010]or c.cold(12010,function()return aq,et,bI,j,V,b,m,x,cV,ao,C end))(...)end
function V.buyUsed(...)return(c.F[12011]or c.cold(12011,function()return c,aq,j,V,S,af,e,bv,b,H,x end))(...)end
local function gc(...)return(c.F[12012]or c.cold(12012,function()return aq,aH,eu,j,V,S,af,e,bv,G,b,m,H end))(...)end
local function b0()V.w,V.sold,V.cents,V.d,V.line={},{},0,1,nil end
c.reg('goods',{reset=b0,week_end=V.week,extra=function()local r={};for d in pairs(V.sold)do r[#r+1]=d end;return{w=V.w,s=r,c=C((V.cents or 0)*100)}end,setExtra=function(g)b0();V.w=g.w or{};for W,d in ipairs(g.s or{})do V.sold[d]=1 end;V.cents=(g.c or 0)/100 end,
screens={shop=gc},})
end
do
local b=c.V
local H,M,x,C,Q=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local e,ao=b.L,b.roll
local m,aV,S,L,aQ,aj,at=b.World,b.Know,b.Hero,b.Scene,b.Week,b.Jobs,b.Transit
local i=L.dice
local function G(k)return e(k[1],k[2])end
local function A()return b.elapsed or 0 end
local a8=25
local o
local function aR()return{on=false,st=1,m={},songs={},recs={},pop={},last={},tie=20,n=0,tour={},next=20,reh=-1,best=0}end
o=aR()local s={}b.Band=s
function s.get()return o end
local dz={{{'1P2','1P2'},0,2100},{{'1P3','1P3'},0,1950},{{'1P4','1P4'},1850,2100},{{'1P5','1P5'},1917,2100},{{'1P6','1P6'},1905,2100},{{'1P7','1P7'},1955,2100},{{'1P8','1P8'},1955,2100},{{'1P9','1P9'},1980,2100},
}local dl={{'1PA','1PA'},{'1PB','1PB'},{'1PC','1PC'},{'1PD','1PD'},{'1PE','1PE'},{'1PF','1PF'},{'1PG','1PG'}}local a_={{'1PH','1PH'},{'1PI','1PI'},{'1PJ','1PJ'}}local eH={{'1PK','1PK'},{'1PL','1PL'},{'1PM','1PM'},{'1PN','1PN'},{'1PO','1PO'},{'1PP','1PP'},{'1PQ','1PQ'},{'1PR','1PR'},{'1PS','1PS'},{'1PT','1PT'}}
local eU={{'1PU','1PU'},{'1PV','1PV'},{'1PW','1PW'},{'1PX','1PX'},{'1PY','1PY'},{'1PZ','1PZ'},{'1Pa','1Pa'},{'1Pb','1Pb'},{'1Pc','1Pc'},{'1Pd','1Pd'}}
local eV={{'1Pe','1Pe'},{'1Pf','1Pf'},{'1Pg','1Pg'},{'19a','19a'},{'1Ph','1Ph'},{'1Pi','1Pi'},{'1Pj','1Pj'},{'1Pk','1Pk'},{'1Pl','1Pl'},{'19Y','19Y'},{'1Pm','1Pm'},{'1Pn','1Pn'}}
local a9={{{'1Po','1Po'},40,0,30,1,0},{{'1Pp','1Pp'},70,3,90,1,0},{{'1Pq','1Pq'},220,18,75,2,18},{{'1Pr','1Pr'},700,80,50,3,40},{{'1Ps','1Ps'},4000,350,25,3,70},}s.HALL=a9
function s.fame()local t,B=0,0
for d,u in ipairs(m.Cities())do if not u.ghost then t=t+(o.pop[d]or 0)*u.class;B=B+100*u.class end end
return B>0 and C(t/B*100)or 0
end
function s.rank(I)I=I or s.fame()return I>=60 and e(-5751)or I>=35 and e(-5752)or I>=15 and e(-5753)or I>=4 and e(-5754)or e(-5755)
end
local function bz(f,h)return Q(C(f),0,h or 100)end
local function bM(w,h)if not w or not m.Cities()[w]then return end
o.pop[w]=bz((o.pop[w]or 0)+h)if o.pop[w]==0 then o.pop[w]=nil end
end
s.addPop=bM
local function ge(w,h)local g,v=m.xy(m.cityHex(w))
for d,u in ipairs(m.Cities())do if d~=w and not u.ghost then
local t,B=m.xy(m.cityHex(d))local bQ=(t-g)^2+(B-v)^2>(b.year>=1925 and 144 or 64)if not bQ or b.Great and b.Great.mast()then bM(d,h*(bQ and 0.15 or 0.3))end
end end
end
local function bX(h)for W,D in ipairs(o.m)do D.h=bz(D.h+h)end end
local function aZ()return S.craftLevel(b.person,a8)end
local function bd()local r=aZ()*0.5;local h=0
for W,D in ipairs(o.m)do h=h+D.s end
if#o.m>0 then r=r+h/#o.m*0.3+o.tie*0.2 else r=r+aZ()*0.15 end
if b.Goods and b.Goods.has('music')then r=r+4 end
return Q(r/10,0,10)end
s.level=bd
local function cN()local B;for W,r in ipairs(o.songs)do if not B or r.q*10+r.h>B.q*10+B.h then B=r end end;return B end
s.hit=cN
local function aN(h)local f=b.person;if f.energy<h+5 then b.err=e(-5756);return true end end
function s.start(aB,aa)return c.tx(function()o.on=true;o.name=aB;o.st=aa;o.day=A()if aZ()<8 then S.gainCraft(b.person,a8,8)end
b.log(e(-5757),e('1P+'..aB..'».','1P-'..aB..'.'))
if b.Past then b.Past.add(e('1Q0'..aB..'».','1Q1'..aB..'.'))end
return true
end)end
function s.rehearse()if o.reh==A()then b.err=e(-5762);return false end
if aN(14)then return false end
if not aQ.spend(120)then return false end
return c.tx(function()local f=b.person
o.reh=A();f.energy=f.energy-14
S.gainCraft(f,a8,aZ()<50 and 2 or 1)o.tie=bz(o.tie+5+i(4));bX(1)for W,D in ipairs(o.m)do if i(3)==1 then D.s=bz(D.s+1)end end
b.err=#o.m==0 and e(-5763)or e(-5764)..o.tie..'.'return true
end)end
function s.compose(...)return(c.F[12013]or c.cold(12013,function()return c,o,a8,S,e,G,eU,eV,b,aQ,Q,i,A,C,aZ,aN end))(...)end
function s.people(...)return(c.F[12014]or c.cold(12014,function()return o,dl,G,b,ao end))(...)end
function s.hire(D)if#o.m>=4 then b.err=e(-5783);return false end
if D.s>35+s.fame()and D.s>aZ()+25 then b.err=e(-5784);return false end
return c.tx(function()o.m[#o.m+1]=D;o.tie=x(5,o.tie-12);b.err=D.n..e(-5785);b.log(e(-5757),b.err);return true end)
end
local function cT(d,aO)local D=table.remove(o.m,d);o.tie=x(5,o.tie-10);b.log(e(-5757),D.n..': '..aO);return D end
function s.fire(d)return c.tx(function()cT(d,e(-2632));bX(-6);return true end)end
local bF={
{{'1QQ','1QQ'},1},{{'1QR','1QR'},1},{{'1QS','1QS'},2},
{{'1QT','1QT'},2},{{'1QU','1QU'},3},{{'1QV','1QV'},3},
{{'1QW','1QW'},4},{{'1QX','1QX'},4},
{{'1QY','1QY'},5},{{'1QZ','1QZ'},5},
}local ev={{'1Qa','1Qa'},{'1Qb','1Qb'},{'1Qc','1Qc'},{'1Qd','1Qd'},{'1Qe','1Qe'}}local ew={{'1Qf','1Qf'},{'1Qg','1Qg'},{'1Qh','1Qh'},{'1Qi','1Qi'},{'1Qj','1Qj'}}
local b5={{'1Qk','1Qk'},{'1Ql','1Ql'},{'1Qm','1Qm'},{'1Qn','1Qn'},{'1Qo','1Qo'}}
function s.halls(w)local u=m.Cities()[w];local ak={}for d,q in ipairs(a9)do if u.class>=q[5]then ak[#ak+1]=d end end
return ak
end
function s.crowd(w,d)local q,f=a9[d],o.pop[w]or 0
local a5=d==1 and 0.5 or Q(0.3+f/100*0.8-(d-2)*0.07,0.06,1)if o.last[w]and A()-o.last[w]<28 then a5=a5*0.45 end
local u=m.Cities()[w]return x(3,M(q[2],C(q[2]*a5),C((u.live or u.pop)*0.25)))end
function s.play(...)return(c.F[12015]or c.cold(12015,function()return c,o,bF,a9,e,s,b,m,i,H,bd,A,C,aN end))(...)end
function s.effect(t)local n,f=o.gig,b.person
if not n.hall then n.hall,n.air=Q(20+n.p*5,5,70),60 end
local ej=bF[n.q[n.i]][2]==t
local q=({22,14,10+C(bd()),9+C(f.stats[5]*0.7),n.hall>=60 and 34 or 20})[t]local dD=({-28,16,-14,8,-26})[t]if not ej then q=C(q/3)-2 end
if t==1 and n.prev==2 then q=q+9 end
if t==n.prev then q=C(q/2)-2 end
if n.air+dD<0 then q=-8 end
return q,dD,ej
end
function s.number(...)return(c.F[12016]or c.cold(12016,function()return c,o,b5,a8,ew,a9,S,e,s,G,b,m,aQ,bM,bz,Q,i,H,x,bX,A,C,ge end))(...)end
function s.record(...)return(c.F[12017]or c.cold(12017,function()return c,o,e,b,m,cN,bd,A,C end))(...)end
local function bf()return o.m[1]and o.m[i(#o.m)]end
L.ext.pop=function(W,k)local a=m.S(b.hero);for d in pairs(o.pop)do bM(d,k)end;if a then bM(a,k)end;return e(-5829)..(k>0 and'+'or'')..k..'.'end
L.ext.band=function(W,k)bX(k);o.tie=bz(o.tie+H(k/2));return e(-5830)..(k>0 and'+'or'')..k..'.'end
L.later('bd_fight:group bd_fan bd_crit bd_lost bd_radio:year=1924 bd_twin:big bd_offer:group:big bd_yard',114,function()return o,e,L,i,cT,bd end)L.ext.muz=function(f,k)S.gainCraft(f,a8,k);return S.craftName(a8)..' +'..k..'.'end
local function aJ(f)if not o.on or not f.alive then return end
for a,k in pairs(o.pop)do local h=k>5 and k*0.985 or k-0.2;o.pop[a]=h>0.5 and h or nil end
local I,ab=s.fame(),0
for d=#o.recs,1,-1 do local E=o.recs[d];ab=ab+E.q/100*(2+I*0.9)*E.w/40;E.w=E.w-1;if E.w<=0 then table.remove(o.recs,d)end end
ab=C(ab);o.roy=ab;if ab>0 then f.cash=f.cash+ab end
for W,r in ipairs(o.songs)do r.h=x(0,r.h-1)end
if#o.m>0 and A()-(o.gigDay or 0)>0 then
local cO=999;for W,O in pairs(o.last)do cO=M(cO,A()-O)end
if cO>35 then bX(-4)end
for d=#o.m,1,-1 do if o.m[d].h<=10 then local D=cT(d,e(-5881));b.err=D.n..e(-5882)end end
end
if o.n>0 and A()>=o.next and not b.noEvents and not L.q[1]and not(b.jailed and b.jailed())and m.S(b.hero)then
local _={}for W,d in ipairs(L.names())do local O=d:sub(1,3)=='bd_'and L.mark(d);if O and(not O.group or#o.m>0)and(not O.big or I>=8)and(not O.year or b.year>=O.year)and d~=o.sc then _[#_+1]=d end end
table.sort(_)local d=_[i(#_)];local D=bf()if d and L.push(d,L.mark(d).group and{n=D.n,f=D.f,c=D.c}or{})then o.sc=d end
o.next=A()+21+i(21)end
end
b.Rules.add('gig',{'1Rx','1Rx'},{'1Ry','1Ry'},
{'1Rz','1Rz'},
{'1R+','1R+'})local function fL(...)return(c.F[12018]or c.cold(12018,function()return b end))(...)end
local function eb(...)return(c.F[12019]or c.cold(12019,function()return o,b,Q,H,fL,M,C end))(...)end
local function fo(...)return(c.F[12020]or c.cold(12020,function()return c,o,bF,ev,a9,e,s,G,b,m,cN,C,eb end))(...)end
local function gh(...)return(c.F[12021]or c.cold(12021,function()return o,e,s,eH,dz,G,b,eb end))(...)end
local function d7(...)return(c.F[12022]or c.cold(12022,function()return o,a9,s,at,m,A,C end))(...)end
s.routes=d7
function s.go(E)local f=b.person
if f.cash<E.cost then b.err=e(-5912)..b.dollars(E.cost)..'.';return false end
aj.guardLeaveTown(m.cityHex(E.c),function()local aw,D=c.tx(function()f.cash=f.cash-(E.cost-E.tk.fare);return true end)aw,D=at.buyTicket(E.tk)if aw then if b.person.alive and m.S(b.hero)==E.c and b.screen=='place'then b.screen='band';b.filter=1 end else b.err=D or b.err end
end)end
local function au(...)return(c.F[12023]or c.cold(12023,function()return o,a8,a9,dl,a_,e,s,dz,G,b,m,x,A,C,d7,aZ,gh end))(...)end
c.reg('band',{reset=function()o=aR()end,week_end=aJ,extra=function()return o end,setExtra=function(g)o=aR();for d,k in pairs(g)do o[d]=k end end,
deal_cards=function(an)an[#an+1]={o.on and'«'..o.name..'»: '..s.rank()or e(-5949),function()b.open('band',1)end}end,screens={band=au,gig=fo},})
end
do
local b=c.V
local H,M,x,C,Q=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local e,ao=b.L,b.roll
local m,aV,S,L,aQ,aI,aH=b.World,b.Know,b.Hero,b.Scene,b.Week,b.EduLaw,b.Civic
local i=L.dice
local function G(k)return e(k[1],k[2])end
local function A()return b.elapsed or 0 end
local p
local function aR()return{rep=0,heat={},gang={},turf={},dead={},kills=0,jobs=0,last=-9,cop={}}end
p=aR()local s={}b.Street=s
function s.get()return p end
local function cS(w)local u=m.Cities()[w or 0];return u and u.country or m.C(b.hero)end
local function a2(w)return p.heat[cS(w)]or 0 end
s.heat=a2
local function bp(w,h)local a=cS(w);p.heat[a]=Q(a2(w)+(p.cop[w]and h>0 and C(h/2)or h),0,100)end
local function aB(h)p.rep=Q(p.rep+h,0,100);if h>0 then b.Odds.xp(M(12,h*2))end end
s.name=aB
local function bn(f)return b.Odds.s(1)*2+b.Odds.s(2)+b.Odds.s(3)+(f.inj and-12 or 0)+H(S.craftLevel(f,24)/4)+H(p.rep/8)end
local function bw()return b.Goods and b.Goods.has('safe')and 8 or 0 end
local function cd()local h=0;for W,D in ipairs(p.gang)do h=h+D.s end;return h end
local function fM()local h=0;for W,k in pairs(p.turf)do if k>=100 then h=h+1 end end;return h end
function s.title()local d=fM()return d>=3 and e(-5950)or d>0 and e(-5951)or p.rep>=50 and e(-5952)or p.rep>=20 and e(-5953)or p.rep>0 and e(-5954)or e(-5955)
end
function s.boss(w)local u=m.Cities()[w]local h=(p.dead[w]or 0)local bR=G(({{'1T4','1T4'},{'1T5','1T5'},{'1T6','1T6'},{'1T7','1T7'},{'1T8','1T8'},{'1T9','1T9'}})[ao(w*7,731+h,6)])local fV=G(({{'1TA','1TA'},{'1TB','1TB'},{'1TC','1TC'},{'1TD','1TD'},{'1TE','1TE'},{'1TF','1TF'},{'1TG','1TG'}})[ao(w*11,733+h,7)])
return bR..' '..fV,12+u.class*14+(10-(u.d and u.d.safe or 5))*3+ao(w,735+h,15)end
local function bb(w,fc,fz,fj,e4)local a=b.Odds.caught(w,14+(e4 or 0))if i(100)>a then return false end
aI.openCase(w,fc,fz,fj,3);b.Politics.addFame(w,-5);return true
end
local function by(z,fQ)local f=b.person
if b.jailed and b.jailed()then return false end
if f.energy<z+8 then b.err=e(-5969);return false end
if p.last==A()then b.err=e(-5970);return false end
return aQ.spend(fQ)end
local function b2(f,h)f.cash=f.cash+h;p.got=(p.got or 0)+h end
local function dW(ae,h)return x(1,C(h*({0,0.7,1,1.5})[ae+1]))end
function s.pocket()local w,f=m.S(b.hero),b.person
if not by(8,60)then return false end
return c.tx(function()
p.last=A();p.jobs=p.jobs+1;f.energy=f.energy-8;bp(w,3)return b.Hands.gig('purse',{id='purse',c=w,lv=M(3,m.Cities()[w].class),dark=1,back='street'})end)end
function s.shoplift()local w,f=m.S(b.hero),b.person
if not by(10,60)then return false end
return c.tx(function()p.last=A();p.jobs=p.jobs+1;f.energy=f.energy-10;bp(w,4)return b.Hands.gig('shelf',{id='shelf',c=w,lv=1,dark=1,back='street'})end)end
local function fs()local ar,aE=b.Gigs.ENDS,b.Gigs.NAMES
aE.purse,aE.shelf,aE.burgle,aE.big={'1TJ','1TJ'},{'1TK','1TK'},{'1TL','1TL'},{'1TM','1TM'}
ar.purse=function(a,ae,n)if ae>0 then local h=dW(ae,3+i(5)+m.Cities()[n.c].class*4);b2(b.person,h);aB(1);return e(-5975)..b.dollars(h)..e(-5976)end
if a.quit then return e(-5977)end
return bb(n.c,e(-5978),12,7,22)and e(-5979)or e(-5980)
end
ar.shelf=function(a,ae,n)if ae>0 then
local h=dW(ae,5+i(5)+m.Cities()[n.c].class*5);b2(b.person,h);aB(1);b.person.rations=(b.person.rations or 0)+1
return e(-5981)..b.dollars(h)..e(-5982)..(ae==1 and bb(n.c,e(-5972),16,8,-6)and e(-5983)or'')
end
if a.quit then return e(-5984)end
return bb(n.c,e(-5972),16,8,24)and e(-5985)or e(-5986)
end
ar.burgle=function(a,ae,n)if ae>0 then s.enter(n.k,n.c,ae,n.n);n.back='burgle';return e(-5987)end
if a.quit then return''end
return bb(n.c,e(-5988),25,9,4)and e(-5989)or e(-5990)
end
ar.big=function(a,ae,n)return s.raid(n.k,n.p,ae,a)end
end
function s.mug()local w,f=m.S(b.hero),b.person
if not by(16,90)then return false end
p.last=A();p.jobs=p.jobs+1;f.energy=f.energy-16
local r=i(5)p.mark={k=r,n=6+i(8)+m.Cities()[w].class*5+(r==2 and 14 or 0)}
L.push('st_mug'..r,{m=p.mark.n});b.screen='scene'return true
end
local b8={{{'1Td','1Td'},20,'bowler'},{{'1Te','1Te'},10,'top'},
{{'1Tf','1Tf'},45,'cap'},{{'1Tg','1Tg'},15,'scarf'},
{{'1Th','1Th'},60,'helm'},}for d,D in ipairs(b8)do
L.add({['st_mug'..d]={must=true,t={'1Ti','1Ti'},x=D[1],o={{{'1Tj','1Tj'},function()s.meet(d);return e(-5998)end,{'',''}},
d==4 and{{'1Tl','1Tl'},{mood=14,honor=2,satiety=25},{'1Tm','1Tm'}}or{{'1Tn','1Tn'},{stress=-2},{'1To','1To'}}}}})
end
b.Rules.add('mug',{'1Tp','1Tp'},{'1Tq','1Tq'},{'1Tr','1Tr'},
{'1Ts','1Ts'})local bF={{{'1Tt','1Tt'},{'1Tu','1Tu'}},
{{'1Tv','1Tv'},{'1Tw','1Tw'}},{{'1Tx','1Tx'},{'1Ty','1Ty'}},
{{'1Tz','1Tz'},{'1T+','1T+'}},}local eq={{'1T-','1T-'},{'1U0','1U0'},{'1U1','1U1'},{'1U2','1U2'}}
function s.meet(d)p.mark=p.mark or{k=d,n=15};p.mark.k=d
p.m={k=d,n=p.mark.n,fear=0,rage=b8[d][2]//4,left=7,cue=i(4),v=i(2)}b.screen='mug'end
local bh={{'ему','ей'},{'У него','У неё'},{'Его рука','Её рука'},{'Держать его','Держать её'},{'его часы','её часы'},{'с ним%.','с ней.'},{'Упал и больше не встал','Упала и больше не встала'},{'не разозлился','не разозлилась'},{'разозлился','разозлилась'},{'бросился','бросилась'},{'попятился','попятилась'},{'оказался сильнее','оказалась сильнее'},{' сам%.',' сама.'},{'побежал на','побежала на'}}
for J in('сглотнул сжал шагнул заговорил понял оттолкнул отдал принял разжал нашёл'):gmatch('%S+')do bh[#bh+1]={J..'([ %.])',(J=='нашёл'and'нашла'or J..'а')..'%1'}end
bh[#bh+1]={'Он ','Она '};bh[#bh+1]={' он ',' она '}local function dS(r)if b.ru and p.m and p.m.k==4 then for W,f in ipairs(bh)do r=r:gsub(f[1],f[2])end elseif p.m and p.m.k==4 then r=r:gsub('%f[%a]He%f[%A]','She'):gsub('%f[%a]he%f[%A]','she'):gsub('%f[%a]His%f[%A]','Her'):gsub('%f[%a]his%f[%A]','her'):gsub('%f[%a]him%f[%A]','her'):gsub('himself','herself')end;return r end
function s.mugOdds()local D=p.m;return Q(62+C(bn(b.person)/2)+bw()-b8[D.k][2],15,92)end
local function fU(D,gs,bo)bo=dS(bo);D.over,D.win,D.say=true,gs,bo;b.log(e(-6019),bo);return true end
function s.answer(...)return(c.F[13001]or c.cold(13001,function()return c,e,s,b8,p,b,m,bw,bb,Q,i,H,x,M,fU,aB,bn,A,C,b2,bp end))(...)end
local function f0(y,g,v,z)y.lines(g-15,v+34,30,22,3);y.box(g-15,v+34,30,22)y.path({g-z*9,v+4,g-z*2,v+14,g-z*3,v+26});y.path({g+z*12,v+6,g+z*2,v+10})y.limb(g+z*12,v+16,6,g+z*26,v-6,5,2)
y.shape(y.soft({g-18,v-4,g+18,v-4,g+15,v+36,g-15,v+36},2),2)for d=0,3 do local t=g-13+d*9;y.limb(t,v+2,4.6,t+(d-1.5)*2.4,v-28-({2,7,8,1})[z>0 and d+1 or 4-d],4,2)end
end
local function fA(...)return(c.F[13002]or c.cold(13002,function()return  end))(...)end
function s.hands(...)return(c.F[13003]or c.cold(13003,function()return fA,f0 end))(...)end
local function fq(...)return(c.F[13004]or c.cold(13004,function()return eq,c,bF,e,s,p,G,b,H,dS end))(...)end
s.kit={can=by,take=b2,warm=bp,caught=bb,name=aB,nerve=bn,armed=bw}local dj={{'1Ui','1Ui'},{'1Uj','1Uj'},{'1Uk','1Uk'},{'1Ul','1Ul'},{'1Um','1Um'},{'1Un','1Un'},{'1Uo','1Uo'},{'1Up','1Up'},{'1Uq','1Uq'},{'0LP','0LP'}}
function s.recruits(w)local ak,dY={},b.year*12+b.current()for d=1,3 do local N=ao(w*19+d,dY,#dj);local h=G(dj[N]);local cM
for W,D in ipairs(p.gang)do if D.n==h then cM=true end end;for W,D in ipairs(ak)do if D.n==h then cM=true end end
if not cM then ak[#ak+1]={n=h,f=N==4 or N==6 or N==9,s=8+ao(w+d*5,dY+1,22),l=60,c=w}end end
return ak
end
function s.hire(D)local f=b.person;local cH=D.s*2
if#p.gang>=5 then b.err=e(-6069);return false end
if p.rep<5 then b.err=e(-6070);return false end
if f.cash<cH then b.err=e(-6071)..b.dollars(cH)..'.';return false end
return c.tx(function()f.cash=f.cash-cH;p.gang[#p.gang+1]=D;b.err=D.n..e(-5785);return true end)end
local cn={{{'1Uu','1Uu'},1,90,25},{{'1Uv','1Uv'},2,220,45},{{'1Uw','1Uw'},3,520,70}}
local cy={{{'1Ux','1Ux'},-10,0.8},{{'1Uy','1Uy'},12,1.15},{{'1Uz','1Uz'},0,1}}function s.big(...)return(c.F[13005]or c.cold(13005,function()return c,cn,e,cy,p,b,m,by,A end))(...)end
function s.raid(...)return(c.F[13006]or c.cold(13006,function()return c,cn,e,cy,p,G,b,m,bb,Q,cd,i,H,a2,x,M,aB,bn,C,b2,bp end))(...)end
function s.fight(...)return(c.F[13007]or c.cold(13007,function()return c,aI,e,s,p,b,m,bw,by,bb,Q,cd,i,H,x,M,aB,bn,A,bp end))(...)end
function s.bribe()b.Power.go({k='chief',back='street'})end
function s.income(w)local u=m.Cities()[w];local k=p.turf[w]or 0;return C(k/100*(6+u.class*11)*(k>=100 and 1.4 or 1))end
local function fC(f,t)if b.Odds.hit((b.Odds.run(62)))then return e(-6105)end;f.cash=x(0,f.cash-t.m);f.health=x(6,f.health-12);return e(-6106)..b.dollars(t.m)..'.'end
local function e9(f,t)if i(100)<=22+bn(f)+bw()then aB(2);local h=i(9);f.cash=f.cash+h;return e(-6107)..b.dollars(h)..'.'end
if i(100)<=4 then b.Body.die('crime',e(-6108)..b.dollars(t.m)..'.');return''end
f.cash=x(0,f.cash-t.m);return b.Body.hurt(f,i(2)==1 and'ribs'or'head',e(-6109)..b.dollars(t.m)..'.')or e(-6110)end
L.later('st_hit st_home st_ghost st_vend st_kid',115,function()return aI,e,p,L,b,m,e9,Q,cd,i,fC,x,M,aB,A end)local function bP(f)if not f.alive or b.noEvents or L.q[1]or b.jailed and b.jailed()then return end
local w,u=m.S(b.hero),m.city(b.hero)if p.ghost and A()>=p.ghost then p.ghost=nil;L.push('st_ghost',{});return end
if p.vend and A()>=p.vend then p.vend=nil;if w then L.push('st_vend',{})end;return end
if not w or u.ghost or not u.d or A()<(p.hit or 12)then return end
local ba=7-u.d.safe
if ba<=0 then return end
if f.cash>=4 and i(1000)<=C(ba*1.5*((p.turf[w]or 0)>=60 and 0.2 or 1)*(b.Goods and b.Goods.has('safe')and 0.6 or 1)*b.Odds.prey()/100)then
p.hit=A()+25;L.push('st_hit',{m=M(120,x(3,C(f.cash*(15+i(20))/100)))})
elseif(f.housing=='own'or f.housing=='rent')and f.cash>=10 and A()>(p.lock or 0)and i(1000)<=ba then
p.hit=A()+25;L.push('st_home',{m=M(90,x(3,C(f.cash*0.2)))})end
end
local function aJ(f,am)for a,k in pairs(p.heat)do local h=k-(cS(m.S(b.hero))==a and 3 or 8);p.heat[a]=h>0 and h or nil end
if not f.alive then return end
local ab=0
local cP=b.jailed and b.jailed()for w,k in pairs(p.turf)do
ab=ab+s.income(w)if cP or#p.gang==0 or m.S(b.hero)~=w then k=k-(#p.gang>0 and A()%14<7 and 0 or 1)elseif k>=100 then k=101 end
p.turf[w]=k>0 and M(100,k)or nil
end
for w in pairs(p.cop)do local a=b.Power.chiefFee(w);if f.cash>=a then f.cash=f.cash-a else p.cop[w]=nil end end
local bD=0;for W,D in ipairs(p.gang)do bD=bD+3+H(D.s/8)end
if cP then bD=0;for W,D in ipairs(p.gang)do D.l=D.l-1 end end
p.inc=ab-bD
if f.cash+ab>=bD then f.cash=f.cash+ab-bD else f.cash=0;for W,D in ipairs(p.gang)do D.l=D.l-20 end end
for d=#p.gang,1,-1 do local D=p.gang[d];D.l=M(100,D.l+(p.inc>0 and 1 or-2))if D.l<=15 then table.remove(p.gang,d);local d4=i(3)==1;if d4 then aI.openCase(m.S(b.hero)or D.c,e(-6160),60,30,5)end
b.log(e(-6161),D.n..(d4 and e(-6162)or e(-6163)))end end
local w=m.S(b.hero)if w and not cP and not b.noEvents and a2(w)>=55 and i(100)<=a2(w)-45 then
aI.openCase(w,e(-6164),80,25,3);bp(w,-30)local r=e(-6165);b.log(e(-2754),r);if am then am.stopReason=r end
elseif p.rep>=10 and w and i(18)==1 and not L.q[1]then L.push('st_kid',{})end
end
local function au(...)return(c.F[13008]or c.cold(13008,function()return c,cn,e,s,cy,p,G,b,m,bw,cd,H,a2,bn,C end))(...)end
c.reg('street',{wire=fs,reset=function()p=aR()end,day_step=bP,week_end=aJ,
extra=function()return p end,setExtra=function(g)p=aR();for d,k in pairs(g)do p[d]=k end end,deal_cards=function(an)an[#an+1]={e(-6208)..s.title(),function()if p.h then b.screen='burgle'else b.open('street',1)end end}end,screens={street=au,mug=fq},
})
end
do
local b=c.V
local H,M,x,C,Q,ac=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp,c.math.abs
local e,ao=b.L,b.roll
local m,aH,S,L,aQ,Z,l=b.World,b.Civic,b.Hero,b.Scene,b.Week,b.Odds,b.Hands
local j,ad,X,i=l.G,l.act,l.finish,L.dice
local function G(k)return e(k[1],k[2])end
local function A()return b.elapsed or 0 end
local s={}b.Gigs=s
local p={day=-1,n=0}function s.get()return p end
local function ft(h)return Z.has('eye')or Z.s(6)>=h end
local eZ={{'1X1','1X1'},{'1X2','1X2'},{'1X3','1X3'},{'1X4','1X4'}}
local df={0,14,40,22}local bi={{'1X5','1X5'},{'1X6','1X6'},{'1X7','1X7'},{'1X8','1X8'}}local eB={36,24,58,26}j.purse={name={'1X9','1X9'}}
function j.purse.new(a,Y)a.lv,a.st,a.al,a.pos,a.ds,a.dz,a.who,a.tr=Y,0,0,1,2,0,i(9999),{}a.stop=13-Y
for d=1,a.stop+1 do local E=i(100);a.tr[d]=E<=44 and 1 or E<=74+Y*2 and 2 or E<=92-Y*3 and 3 or 4 end
a.tr[a.stop]=4
local dJ=false;for d=2,a.stop-1 do if a.tr[d]==3 then dJ=true end end
if not dJ then a.tr[4+i(a.stop-6)]=3 end
end
local function c2(a)return 9-a.lv*2+(ft(7)and 2 or 0)end
function j.purse.noise(a)local h=C(eB[a.st+1]*(0.9+a.lv*0.15))-df[a.tr[a.pos]]-Z.s(3)-(Z.has('soft')and 4 or 0)if a.dz>0 then h=C(h/2)end
return x(2,h)
end
local function d5(a,fW)a.al=Q(a.al+fW-4,0,100);a.dz=x(0,a.dz-1)if a.al>=100 then X(0,e(-6218));return end
if a.al>=50 and a.st>=1 and i(100)<=a.al-25 then
if a.st==3 then X(0,e(-6219));return end
a.st,a.al=0,a.al+8;a.msg=e(-6220)end
a.pos=a.pos+1
if a.pos>=a.stop then a.quit=1;X(0,e(-6221))end
end
function j.purse.work(a)a.msg=nil;local h=j.purse.noise(a);a.st=a.st+1
if a.st>=4 then a.al=a.al+h;X(a.al<30 and 3 or a.al<65 and 2 or 1,e(-6222));return end
d5(a,h)end
function j.purse.wait(a)a.msg=nil;d5(a,-3)end
function j.purse.talk(a)if a.ds<=0 then return end
a.ds,a.dz,a.al=a.ds-1,2,a.al+4;a.msg=e(-6223)
end
local function f6(g,v,u)b.ink(g,v+22,56,2);b.ink(g,v+40,56,2)if u==2 then b.cut(g+26,v+18,4,28);b.ink(g+24,v+18,2,28);b.ink(g+30,v+18,2,28)elseif u==3 then b.cut(g,v+20,56,24);for O=0,1 do for E=0,1 do local B=v+22+E*18+O;b.line(g,B,g+20,B-2);b.line(g+20,B-2,g+38,B-8);b.line(g+38,B-8,g+56,B-18)end end
elseif u==4 then b.ink(g+27,v-4,3,24);b.box(g+18,v-12,21,14);b.bold(g+18,v-13,e(-6224),21,13,true)end
end
function j.purse.draw(...)return(c.F[13009]or c.cold(13009,function()return df,j,e,bi,G,eZ,b,ad,M,f6,c2 end))(...)end
j.load={name={'1XO','1XO'}}local cu={{'fair_till',{'1XP','1XP'},{'1XQ','1XQ'},'till',150,12,0.8,9,{5,10}},
{'fair_load',{'1XR','1XR'},{'1XS','1XS'},'load',180,22,1,21,{5,10}},{'till',{'1XT','1XT'},{'1XU','1XU'},'till',180,12,0.9,9},
{'cart',{'1XV','1XV'},{'1XW','1XW'},'load',150,22,0.9,21},{'feast',{'1XX','1XX'},{'1XY','1XY'},'order',210,16,1,20},
{'books',{'1XZ','1XZ'},{'1Xa','1Xa'},'ledger',120,8,1,11},{'key',{'1Xb','1Xb'},{'1Xc','1Xc'},'lock',90,8,0.9,3},
{'lost',{'1Xd','1Xd'},{'1Xe','1Xe'},'seek',120,14,0.8,8},{'mow',{'1Xf','1Xf'},{'1Xg','1Xg'},'field',180,22,0.9,8,{6,9}},
{'fence',{'1Xh','1Xh'},{'1Xi','1Xi'},'truth',120,8,0.8,14},{'pipe',{'1Xj','1Xj'},{'1Xk','1Xk'},'pipes',150,16,1.1,18},
{'snow',{'1Xl','1Xl'},{'1Xm','1Xm'},'load',180,22,1,10,{11,3}},{'cheat',{'1Xn','1Xn'},{'1Xo','1Xo'},'till',150,12,2.2,9,nil,{{'1Xp','1Xp'},16,14,7}},
{'cook',{'1Xq','1Xq'},{'1Xr','1Xr'},'ledger',120,8,2.6,11,nil,{{'1Xs','1Xs'},18,30,10}},
{'safe',{'1Xt','1Xt'},{'1Xu','1Xu'},'lock',120,12,3,3,nil,{{'1Xv','1Xv'},22,40,14}},{'night',{'1Xw','1Xw'},{'1Xx','1Xx'},'load',180,24,2.4,19,nil,{{'1Xy','1Xy'},18,30,12}},
}s.JOB=cu
local function cE(P)for W,F in ipairs(cu)do if F[1]==P then return F end end end
function s.pay(w,F)return x(2,C((aH.meanWeeklyWage(m.Cities()[w])or 20)/5*F[7]))end
function s.offers(...)return(c.F[13010]or c.cold(13010,function()return cu,b,A,ao end))(...)end
function s.take(...)return(c.F[13011]or c.cold(13011,function()return c,l,S,e,p,b,m,aQ,cE,x,A end))(...)end
s.ENDS,s.NAMES={},{}c.mods.street.wire()function s.title(a)local F=cE(a.gig.id);return F and G(F[2])or s.NAMES[a.gig.id]and G(s.NAMES[a.gig.id])or nil end
function s.done(...)return(c.F[13012]or c.cold(13012,function()return S,e,s,Z,p,G,b,cE,M,C end))(...)end
function s.leave(n)if l.kept then l.cur=l.kept;l.kept=nil end;b.screen=n.back or(m.S(b.hero)and'place'or'map');if b.screen=='street'then b.filter=1 end end
local di={till={'1Y3','1Y3'},load={'1Y4','1Y4'},order={'1Y5','1Y5'},ledger={'1Y6','1Y6'},lock={'1Y7','1Y7'},seek={'1Y8','1Y8'},field={'1Y9','1Y9'},truth={'1YA','1YA'},pipes={'1YB','1YB'}}
s.GAME=di
local function au(...)return(c.F[13013]or c.cold(13013,function()return di,e,s,Z,p,G,b,m,H,A,C end))(...)end
local function bP()local a=l.cur;if a and a.gig and not a.stars and A()>=(a.day or 0)+1 then a.quit=1;l.finish(0,e(-6290));l.cur=nil end end
local function aJ(f,am)local w=m.S(b.hero);local u=w and m.Cities()[w]if not f.alive or not u or u.ghost or b.jailed and b.jailed()or b.noEvents then return end
if not b.Jobs.current and f.cash<6 and f.health>15 then
local h=x(5,C((aH.meanWeeklyWage(u)or 20)*(0.3+Z.s(1)*0.02)))
f.cash=f.cash+h;f.energy=x(10,f.energy-12)if A()>=(p.poor or 0)then p.poor=A()+28;b.log(e(-6291),e(-6292)..b.dollars(h)..e(-6293))end
end
if f.cash<12 and f.health<45 and A()>=(p.bed or 0)then
p.bed=A()+35;f.illness=x(0,(f.illness or 0)-2);S.heal(f,22)b.log(e(-6294),e(-6295))
end
end
c.reg('gigs',{week_end=aJ,reset=function()p={day=-1,n=0}end,day_step=bP,extra=function()return p end,setExtra=function(g)p={day=-1,n=0};for d,k in pairs(g or{})do p[d]=k end end,deal_cards=function(an)local w=m.S(b.hero);if w and not m.Cities()[w].ghost then an[#an+1]={e(-6296),b.go('gigs')}end end,
screens={gigs=au},})
end
do
local b=c.V
local H,M,x,C,Q=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local e,ao=b.L,b.roll
local m,S,L,aQ,Z=b.World,b.Hero,b.Scene,b.Week,b.Odds
local i=L.dice
local function G(k)return e(k[1],k[2])end
local function A()return b.elapsed or 0 end
local s={}b.Ring=s
local p
local function aR()return{w=0,l=0,r={0,0,0},last=-9,ch={},won=0}end
p=aR()function s.get()return p end
local a_={{{'1YP','1YP'},{'1YQ','1YQ'},{0.9,0.9,1.2},2,0.7,1},
{{'1YR','1YR'},{'1YS','1YS'},{1.4,1,0.6},1,0.5,0.8},{{'1YT','1YT'},{'1YU','1YU'},{1.1,1,0.9},1,1.3,3},
}s.KIND=a_
local cq={{{'1YV','1YV'},{'1YW','1YW'}},{{'1YX','1YX'},{'1YY','1YY'}},{{'1YZ','1YZ'},{'1Ya','1Ya'}},
{{'1Yb','1Yb'},{'1Yc','1Yc'}},{{'1Yd','1Yd'},{'1Ye','1Ye'}},{{'1Yf','1Yf'},{'1Yg','1Yg'}},
{{'1Yh','1Yh'},{'1Yi','1Yi'}},{{'1Yj','1Yj'},{'1Yk','1Yk'}},{{'1Yl','1Yl'},{'1Ym','1Ym'}},
}local dr={{{'1Yn','1Yn'},{'1Yo','1Yo'},{'1Yp','1Yp'},{'1Yq','1Yq'}},{{'1Yr','1Yr'},{'1Ys','1Ys'},{'1Yt','1Yt'},{'1Yu','1Yu'}}}local eW={{'1Yv','1Yv'},{'1Yw','1Yw'},{'1Yx','1Yx'},{'1Yy','1Yy'}}
local function dZ(I)return I.k==2 and dr[2]or dr[1]end
function s.foe(aA)local h=M(9,p.r[aA]+1);return h,cq[h],2+h*1.05+(aA==3 and 0.5 or 0)end
function s.prize(w,aA)local h=s.foe(aA);local go=b.Civic.meanWeeklyWage(m.Cities()[w])or 20;return x(3,C(go/5*(0.8+h*0.45)*a_[aA][6]*(0.8+Z.s(5)*0.04)))end
function s.can(...)return(c.F[13014]or c.cold(13014,function()return a_,e,p,b,m,A end))(...)end
function s.start(...)return(c.F[13015]or c.cold(13015,function()return c,S,e,s,Z,p,G,b,m,aQ,A,C end))(...)end
function s.think()local I=p.f
local aN=I.ebr<25
I.m=aN and({3,3,1,4})[i(4)]or({1,1,2,2,2,3,4,I.ehp<I.meh*0.4 and 3 or 1})[i(8)]
I.tl=i(100)<=Q(44+Z.s(6)*5+(Z.has('eye')and 12 or 0)-I.n*2,60,96)and I.m or i(4)end
local eC={{{0.7,0.7},{0.5,0.9},{0.1,0},{0.8,0.1}},{{0.9,0.5},{1.1,1.1},{0.7,0},{0.1,0.8}},{{0,0.1},{0,0.7},{0,0},{0,0}},{{0.1,0.8},{1,0.1},{0.1,0},{0,0}},
}local es={7,13,-9,5}function s.act(...)return(c.F[13016]or c.cold(13016,function()return c,es,a_,e,s,eC,Z,p,G,b,Q,i,x,M,dZ,C end))(...)end
function s.yield()if not p.f or p.f.over then return false end;return c.tx(function()p.f.quit=p.f.rd==1;return s.over(false,false)end)end
function s.over(...)return(c.F[13017]or c.cold(13017,function()return cq,S,a_,e,Z,p,G,b,i,H,x,M,C end))(...)end
L.later('ring_fix',116,function()return e,Z,p,L,b,m,i,x,A end)
local function aJ(f)if not f.alive or b.noEvents or L.q[1]or p.w<3 or A()-p.last>40 or not m.S(b.hero)then return end
if i(9)==1 then local h=15+p.w*4;L.push('ring_fix',{n=b.dollars(h),m=h})end
end
local er={{10,2,40,6,70,-6,2,12,26,10},{10,0,44,-6,84,-20,0,12,24,8},{12,4,34,16,28,-18,4,10,38,-4},{8,4,26,20,36,0,-6,12,16,14}}
local ce={}local function fy(...)return(c.F[13018]or c.cold(13018,function()return er,c,b,H,x,M,C end))(...)end
local function e6(g,v,O,d2,dG)
local av=d2+(dG and 10 or 0)+(O>0 and 100 or 0)local f=ce[av]if not f then
f={};local h=0
fy(g,v,O,d2,dG,function(t,B,J,q,a)f[h+1],f[h+2],f[h+3],f[h+4],f[h+5]=t,B,J,q,a;h=h+5 end)ce[av]=f
end
if b.dry then return end
for d=1,#f,5 do if f[d+4]==1 then b.ink(f[d],f[d+1],f[d+2],f[d+3])else b.cut(f[d],f[d+1],f[d+2],f[d+3])end end
end
local function fx(...)return(c.F[13019]or c.cold(13019,function()return c,cq,a_,e,s,p,G,eW,b,e6,H,x,dZ,C end))(...)end
local function au()if p.f then b.screen='fight';return end
if next(ce)then ce={}end
local w=m.S(b.hero);local u=w and m.Cities()[w]if not u or u.ghost then b.screen='map';return end
b.header(e(-6382),e(-6383)..p.w..e(-6384)..p.l..(p.won>0 and e(-6385)..b.dollars(p.won)or''))b.text(16,68,e(-6386)..Z.s(1)..e(-6387)..Z.s(2)..e(-6388)..Z.s(3)..e(-6389)..S.craftLevel(b.person,24),448,17)
local v=94
for d,R in ipairs(a_)do
local h,bf,Y=s.foe(d);local aw,D=s.can(d)b.card(8,v,464,172);b.Face.who(14,v+8,0.72,{name='foe'..h..d,cid=1,fem=false,age=22+h*2,craftId=3})b.bold(104,v+8,G(R[1])..(p.ch[d]and e(-6390)or e(-6391)..h..e(-6392)),360,19)
b.wrapAt(G(R[2]),104,v+34,356,19,2)b.text(104,v+76,G(bf[1])..e(-6393)..C(Y)..e(-6394)..b.dollars(s.prize(w,d)),360,16)if aw then
b.btn(14,v+106,222,58,e(-6395),function()s.start(d,0)end)local aa=x(2,H(M(b.person.cash,s.prize(w,d)*2)))
if b.person.cash>=2 then b.btn(244,v+106,222,58,e(-6396)..b.dollars(aa),function()s.start(d,aa)end)end
else b.wrapAt(D,20,v+112,436,22,2)end
v=v+180
end
b.text(16,v+4,e(-6397),448,15)
b.bottom(b.back)end
c.reg('ring',{reset=function()p=aR()end,week_end=aJ,extra=function()return p end,setExtra=function(g)p=aR();for d,k in pairs(g or{})do p[d]=k end;for d=1,3 do p.r[d]=p.r[d]or 0 end end,deal_cards=function(an)local w=m.S(b.hero);if w and not m.Cities()[w].ghost then an[#an+1]={e(-6398),b.go('ring')}end end,
screens={ring=au,fight=fx},})
end
do
local b=c.V
local H,M,x,C,Q,ac=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp,c.math.abs
local e=b.L
local m,L,aj,Z,l,y,az,ag=b.World,b.Scene,b.Jobs,b.Odds,b.Hands,b.Pen,b.Iso,b.Rules
local j,ad,X,i=l.G,l.act,l.finish,L.dice
local function G(k)return e(k[1],k[2])end
local aU,aS,aX=math.sin,math.cos,math.pi
j.cut={name={'1Z-','1Z-'},at={438,412}}ag.add('cut',j.cut.name,{'1a0','1a0'},
{'1a1','1a1'},
{'1a2','1a2'})
local de={{'1a3','1a3'},{'1a4','1a4'},{'1a5','1a5'},{'1a6','1a6'},{'1a7','1a7'}}local bi={{'1a8','1a8'},{'1a9','1a9'},{'1aA','1aA'},{'1aB','1aB'},{'1aC','1aC'}}
local bu={{-118,-44},{-44,-72},{44,-74},{118,-46},{-92,54},{0,76},{92,56}}function j.cut.new(a,Y)a.lv,a.case,a.blood,a.st,a.v,a.drip,a.ether,a.sleep,a.lost,a.ct=Y,i(#de),100,0,{},2,2,15-Y,0,{}for d=1,#bu do a.v[d]=0;a.ct[d]=0 end
a.s={}
end
local function cG(a)local h=2;for d=1,#bu do if a.v[d]==2 then h=h-1 end end;return h end
j.cut.clamps=cG
local function dV(a)local h=0;for d=1,#bu do if a.v[d]==1 then h=h+a.s[d]*2 end end;return h+(a.sleep<=0 and 8 or 0)end
local function cW(a)a.ct=a.ct or{}
local h=dV(a);a.blood=a.blood-h;a.lost=a.lost+h
for d=1,#bu do if a.v[d]==2 then a.ct[d]=(a.ct[d]or 0)+1;if a.ct[d]>=3 then a.v[d]=1;a.msg=e(-6413)end end end
if a.sleep>0 then a.sleep=a.sleep-1;if a.sleep==0 then a.msg=e(-6414)end end
if a.blood>0 then return end
a.blood=0
if i(10)<=4 then if b.Politics then b.Politics.addFame(m.S(b.hero)or 1,-3)end;X(0,e(-6415))
else X(0,e(-6416))end
end
function j.cut.step(...)return(c.F[13020]or c.cold(13020,function()return e,bu,b,i,X,cW end))(...)end
function j.cut.tap(a,d)a.ct=a.ct or{}
if a.v[d]==1 then
if cG(a)==0 then b.err=e(-6420);return end
a.v[d],a.ct[d]=2,0;a.msg=e(-6421);return
else a.v[d]=3;a.msg=e(-6422)end
cW(a)end
local function f2(...)return(c.F[13021]or c.cold(13021,function()return az,y,ac,aS,aX,aU end))(...)end
function j.cut.draw(...)return(c.F[14001]or c.cold(14001,function()return de,j,e,y,bu,bi,G,b,ad,cG,aS,H,dV,M,cW,f2,aX,C,aU end))(...)end
j.tune={name={'1aZ','1aZ'},at={440,67}}ag.add('tune',j.tune.name,{'1aa','1aa'},
{'1ab','1ab'},
{'1ac','1ac'})local bg={{'1ad','1ad'},{'1ae','1ae'},{'1af','1af'},{'1ag','1ag'},{'1ah','1ah'}}
function j.tune.new(a,Y)a.q,a.n,a.last,a.bad,a.peek,a.put,a.look={},3,({5,6,7})[Y],0,0,{},1
local d=i(5);for N=1,a.last do a.q[N]=d;local r=i(4)==1 and 2 or 1;d=d+(i(2)==1 and r or-r);if d<1 then d=1+r elseif d>5 then d=5-r end end
end
local function f3()
for z=-1,1,2 do local g=240+z*222
y.shape({g-3,128,g,118,g+3,128,g,133},1,1);y.solid(g-3,135,6,20);y.shape({g-9,151,g+9,151,g+5,158,g-5,158},3);y.path({g,158,g,168,g-z*6,172})end
for d=0,4 do local g=54+d*93;y.path({g,136,g,356})end
y.box(22,130,436,228);y.box(17,126,446,237)
y.lines(8,120,464,6,2);y.box(8,116,464,11)y.lines(8,364,464,12,2);y.box(8,363,464,14)end
function j.tune.draw(...)return(c.F[14002]or c.cold(14002,function()return e,bg,y,G,b,ad,X,H,x,f3,C end))(...)end
j.quiz={name={'1aw','1aw'},at={440,67}}
ag.add('quiz',j.quiz.name,{'1ax','1ax'},{'1ay','1ay'},
{'1az','1az'})local ey={{'0bA','0bA'},{'0bH','0bH'},{'1a+','1a+'},{'0bI','0bI'},{'1a-','1a-'},{'1b0','1b0'}}
local function dE(t,B)local g,v,aD,k=(t-1)%3,H((t-1)/3),(B-1)%3,H((B-1)/3);return ac(g-aD)+ac(v-k)==1 end
local function aT(aF,f)for d=1,6 do if aF[d]==f then return d end end end
local function cL(aF,J)local r=aT(aF,J[1])if J[2]==1 then return dE(r,aT(aF,J[3]))elseif J[2]==2 then return not dE(r,aT(aF,J[3]))elseif J[2]==3 then return r<=3 elseif J[2]==4 then return r>3 elseif J[2]==5 then return r%3==1 else return r%3==0 end
end
local function cc(aF,_)local h=0;for W,J in ipairs(_)do if cL(aF,J)then h=h+1 end end;return h end
j.quiz.content=cc
local function fk()local _,aG={1,2,3,4,5,6},{};for d=1,6 do aG[d]=table.remove(_,i(#_))end;return aG end
function j.quiz.new(...)return(c.F[14003]or c.cold(14003,function()return cc,fk,i,cL end))(...)end
function j.quiz.swap(a,d)if not a.pick then a.pick=d;return end
if a.pick==d then a.pick=nil;return end
a.at[d],a.at[a.pick]=a.at[a.pick],a.at[d];a.pick=nil;a.n=a.n+1
if cc(a.at,a.w)==#a.w then X(a.n<=5 and 3 or a.n<=9 and 2 or 1,e(-6465))elseif a.n>=11 then X(0,e(-6466))end
end
function j.quiz.draw(...)return(c.F[14004]or c.cold(14004,function()return j,ey,e,G,b,ad,cc,X,H,cL,x end))(...)end
j.lock={name={'1bG','1bG'},at={440,67}}ag.add('lock',j.lock.name,{'1bH','1bH'},{'1bI','1bI'},
{'1bJ','1bJ'})function j.lock.new(a,Y)local h=2+Y;a.a,a.s,a.on={},{},1
for d=1,h do a.a[d]=3+i(6);a.s[d]=0 end
a.left=h*3+4-Y+(Z.s(3)>=7 and 1 or 0)+(Z.has('pick')and 2 or 0)end
function j.lock.push(...)return(c.F[14005]or c.cold(14005,function()return e,b,X end))(...)end
function j.lock.word(a,d)local O=a.a[d]-a.s[d];return O==0 and e(-6489)or O<=2 and e(-6490)or O<=4 and e(-6491)or e(-6492)end
local function e8(h)
local J=H(400/h)for d=1,h do local g=40+(d-0.5)*J;y.box(g-21,138,42,226)end
for z=-1,1,2 do y.ball(240+z*208,134,6,2);y.ball(240+z*208,366,6,2)end
y.shape({60,388,300,384,312,376,320,384,316,392,60,396},2);y.shape({320,380,440,376,462,384,462,396,440,402,320,398},4,1)
y.slope(20,122,440,252,7);y.box(20,122,440,252);y.box(14,116,452,264)end
function j.lock.draw(...)return(c.F[14006]or c.cold(14006,function()return j,e,Z,y,G,b,ad,e8,X,H,x,C end))(...)end
j.safe={name={'1bb','1bb'},at={440,67}}ag.add('safe',j.safe.name,{'1bc','1bc'},{'1bd','1bd'},
{'1be','1be'})local bL,cm=16,6
function j.safe.new(a,Y)a.left,a.i,a.t,a.bags=16-Y+(Z.has('pick')and 2 or 0),1,{},0;a.a=i(bL)end
local function bx(t,B)local O=ac(t-B);return M(O,bL-O)end
j.safe.away=bx
function j.safe.listen(...)return(c.F[14007]or c.cold(14007,function()return e,bL,bx,i,X,x end))(...)end
function j.safe.take(a)a.bags=a.bags+1;a.left=a.left-1;a.msg=nil
if a.bags>=cm or a.left<=0 then X(a.bags>=4 and 3 or a.bags>=2 and 2 or 1,a.bags>=cm and e(-6513)or e(-6514))end
end
local function gn(...)return(c.F[14008]or c.cold(14008,function()return y,bL,aS,H,aX,aU end))(...)end
function j.safe.draw(...)return(c.F[14009]or c.cold(14009,function()return cm,j,e,y,bL,b,ad,aS,X,aX,C,aU,gn end))(...)end
j.shelf={name={'1b+','1b+'},at={440,67}}ag.add('shelf',j.shelf.name,{'1b-','1b-'},
{'1c0','1c0'},
{'1c1','1c1'})
local cw={{'......','.##.#.','......','.#.##.','......','..D...'},{'......','.#.##.','......','.##.#.','......','...D..'}}local cA={{{'1c2','1c2'},1},{{'1c3','1c3'},2},{{'1c4','1c4'},3},{{'1c5','1c5'},5}}
local function cl(a,g,v)local E=cw[a.m][v];return not E or g<1 or g>6 or E:sub(g,g)=='#'or v==6 and E:sub(g,g)~='D'end
local function ei(N)N=(N-1)%18+1;if N<=5 then return N,1 elseif N<=9 then return 6,N-5 elseif N<=14 then return 6-(N-10),5 else return 1,5-(N-15)end end
local function ci(a)local g,v=ei(a.o);local aD,k=ei(a.o+a.d);local dM,dN=aD-g,k-v;local ak={}if a.blind==0 then for d=1,3+a.seen do local t,B=g+dM*d,v+dN*d;if cl(a,t,B)or B>5 then break end;ak[t*10+B]=true end end
return ak,g,v,dM,dN
end
local function ec(a)
if a.blind>0 then a.blind=a.blind-1 elseif a.nx==1 then a.o=(a.o+a.d-1)%18+1 elseif a.nx==3 then a.d=-a.d end
local E=i(100);a.nx=E<=6+a.lv*4 and 3 or E<=16+a.lv*6 and 2 or 1
end
j.shelf.sees,j.shelf.wall,j.shelf.THING=ci,cl,cA
function j.shelf.new(a,Y)a.lv,a.m,a.o,a.d,a.nx,a.blind,a.g,a.bag,a.sum,a.seen,a.coin,a.n=Y,i(2),5+i(3),1,1,0,{},0,0,0,2+(Z.has('soft')and 1 or 0),0
a.x,a.y=cw[a.m][6]:find('D'),6
local bZ,bQ={13,33,43,63,23,53},{11,61,31,41,21,51}for d=1,2 do a.g[table.remove(bZ,i(#bZ))]=d end
for d=3,4 do a.g[table.remove(bQ,i(#bQ))]=d end
end
local dw=32
local function ea(a)if a.n>=dw and not a.stars then b.err=nil;X(0,e(-6534));return end
local k,g,v=ci(a)if a.y==6 or not(k[a.x*10+a.y]or g==a.x and v==a.y)then return end
if Z.hit(Q(6+(Z.s(3)-5)*4+(Z.has('soft')and 12 or 0),0,40))then b.err=e(-6535);return end
a.seen=a.seen+1;b.err=e(-6536)if a.seen>=2 then b.err=nil;X(0,e(-6537))end
end
function j.shelf.go(a,t,B)if ac(t-a.x)+ac(B-a.y)~=1 or cl(a,t,B)then return end
local W,fY,fZ=ci(a)if fY==t and fZ==B then b.err=e(-6538);return end
a.x,a.y,a.n=t,B,a.n+1
local av=t*10+B;local d=a.g[av]if d then a.g[av]=nil;a.bag=a.bag+1;a.sum=a.sum+cA[d][2];b.err=e(-6539)..G(cA[d][1])..'.'end
if B==6 and a.bag>0 then b.err=nil;X(a.sum>=9 and a.seen==0 and 3 or a.sum>=5 and 2 or 1,e(-6540));return end
ec(a);ea(a)end
local function gl(...)return(c.F[14010]or c.cold(14010,function()return az,y end))(...)end
local function ga(aD,k)for d=1,5 do local u=d/6;az.line({aD+u,k+0.08,0,aD+u,k+0.92,0})end
end
function y.board(J,q,ah)for d=0,J do az.line({d,0,0,d,q,0})end;for d=0,q do az.line({0,d,0,J,d,0})end
local t,B={az.P(0,0,0)},{az.P(J,0,0)};local z={az.P(0,q,0)}
y.path({z[1],z[2],z[1],z[2]-ah,t[1],t[2]-ah,B[1],B[2]-ah,B[1],B[2]});y.path({t[1],t[2],t[1],t[2]-ah})az.hatch(t[1],t[2]-ah,B[1],B[2]-ah,B[1],B[2]-ah+6,t[1],t[2]-ah+6,5)end
function j.shelf.draw(...)return(c.F[14011]or c.cold(14011,function()return j,az,e,cw,y,dw,b,ac,ad,X,H,x,ci,ga,ea,ec,gl,cl end))(...)end
ag.add('till',j.till.name,{'1cR','1cR'},
{'1cS','1cS'},{'1cT','1cT'})
j.till.at={440,67}local dh={{'1','1'},{'5','5'},{'10','10'},{'25','25'},{'50','50'},{'$1','$1'},{'$2','$2'}}local function fg(...)return(c.F[14012]or c.cold(14012,function()return dh,b,aS,aX,C,aU end))(...)end
local function fh()for d=0,3 do for R=0,2 do y.box(384+d*17,168+R*13,11,8)end end
y.box(388,132,60,18);y.box(380,126,76,28);y.shape({374,220,380,158,456,158,464,220},2);y.lines(364,222,104,12,3);y.box(364,220,104,16)y.shape({182,236,190,222,226,218,234,236},3);y.path({196,221,200,208,216,206,220,219})y.lines(8,238,464,10,2);y.box(8,236,464,13)
for d=0,5 do y.box(16+d*76,340,68,14)end;y.box(8,334,464,26)end
function j.till.draw(...)return(c.F[14013]or c.cold(14013,function()return dh,l,e,y,G,b,ad,fg,fh,H end))(...)end
local function fH(...)return(c.F[14014]or c.cold(14014,function()return y,H,C end))(...)end
ag.add('seek',j.seek.name,{'1ca','1ca'},
{'1cb','1cb'},
{'1cc','1cc'})j.seek.at={440,67}function j.seek.draw(...)return(c.F[14015]or c.cold(14015,function()return l,aj,e,y,b,ad,i,H,fH end))(...)end
ag.add('pipes',j.pipes.name,{'1cg','1cg'},{'1ch','1ch'},{'1ci','1ci'})
ag.add('lathe',j.lathe.name,{'1cj','1cj'},{'1ck','1ck'},{'1cl','1cl'})
ag.add('order',j.order.name,{'1cm','1cm'},{'1cn','1cn'},{'1co','1co'})
ag.add('truth',j.truth.name,{'1cp','1cp'},{'1cq','1cq'},{'1cr','1cr'})
ag.add('purse',j.purse.name,{'1cs','1cs'},{'1ct','1ct'},{'1cu','1cu'})
ag.add('escape',{'1cv','1cv'},{'1cw','1cw'},{'1cx','1cx'},
{'1cy','1cy'})local ar={}b.Escape=ar
local aE=7
ar.N=aE
local function ck(t,B,u)local h=B-t;u=u%(2*h);return u<=h and t+u or B-(u-h),u<h and 1 or-1 end
function ar.light(z,d,u)u=u+z.o[d]if d==1 then u=u%12;if u<3 then return 2+u,2 elseif u<6 then return 5,2+u-3 elseif u<9 then return 5-(u-6),5 else return 2,5-(u-9)end end
return(ck(2,6,u)),z.row
end
function ar.guard(z,u)local g,O=ck(1,aE,u+z.o[3]);return g,z.gr,O end
function ar.seen(z,g,v,u)if not z.box[g*10+v]then for d=1,2 do local t,B=ar.light(z,d,u);if ac(t-g)+ac(B-v)<=1 then return d end end end
local t,B,O=ar.guard(z,u)return B==v and(t==g or t+O==g)and 3 or nil
end
function ar.solve(...)return(c.F[14016]or c.cold(14016,function()return ar,aE end))(...)end
function ar.new()local z
for d=1,40 do
z={x=1+i(2),y=aE,t=0,gx=2+i(4),o={i(12),i(8),i(12)},row=2+i(3),gr=3+i(2),box={},left=0+(Z.s(3)>=7 and 1 or 0)+(b.Hero.craftLevel(b.person,24)>=40 and 1 or 0)}
if z.row==z.gr then z.row=z.row==3 and 5 or 3 end
for W=1,7-d//10 do local t,B=i(aE),1+i(aE-2);z.box[t*10+B]=1 end
if not ar.seen(z,z.x,z.y,0)then local h=ar.solve(z);if h and h>=9 then break end end
b.pause(1)end
return z
end
function ar.go(...)return(c.F[14017]or c.cold(14017,function()return c,ar,e,aE,b,ac end))(...)end
local cr,cs,eK,eL=32,19,240,198
local function gw(...)return(c.F[14018]or c.cold(14018,function()return ar,az,aE,y,ac end))(...)end
local function fm(...)return(c.F[14019]or c.cold(14019,function()return ar,cr,cs,e,aE,eK,eL,y,ag,b,gw end))(...)end
c.reg('play',{screens={escape=fm}})ag.add('fight',{'1dF','1dF'},{'1dG','1dG'},{'1dH','1dH'},
{'1dI','1dI'})function y.hall(...)return(c.F[14020]or c.cold(14020,function()return y end))(...)end
end
do
local b=c.V
local H,M,x,C,Q,ac=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp,c.math.abs
local e,l,y,az,ag=b.L,b.Hands,b.Pen,b.Iso,b.Rules
local j,X,ad,i=l.G,l.finish,l.act,b.Scene.dice
local function G(k)return e(k[1],k[2])end
local cp={{{'1dJ','1dJ'},{{'1dK','1dK'},{'1dL','1dL'},{'1dM','1dM'},{'1dN','1dN'},{'1dO','1dO'},{'1dP','1dP'}},
{3,{'1dQ','1dQ'}},{4,{'1dR','1dR'}},{5,{'1dS','1dS'}}},
{{'1dT','1dT'},{{'1dU','1dU'},{'1dV','1dV'},{'1dW','1dW'},{'1dX','1dX'},{'1dY','1dY'},{'1dZ','1dZ'}},
{2,{'1da','1da'}},{5,{'1db','1db'}},{6,{'1dc','1dc'}}},{{'1dd','1dd'},{{'1de','1de'},{'1df','1df'},{'1dg','1dg'},{'1dh','1dh'},{'1di','1di'},{'1dj','1dj'}},
{1,{'1dk','1dk'}},{2,{'1dl','1dl'}},{3,{'1dm','1dm'}}},
{{'1dn','1dn'},{{'1do','1do'},{'1dp','1dp'},{'1dq','1dq'},{'1dr','1dr'},{'1ds','1ds'},{'1dt','1dt'}},
{2,{'1du','1du'}},{4,{'1dv','1dv'}},{6,{'1dw','1dw'}}},{{'1dx','1dx'},{{'1dy','1dy'},{'1dz','1dz'},{'1d+','1d+'},{'1d-','1d-'},{'1e0','1e0'},{'1e1','1e1'}},
{2,{'1e2','1e2'}},{3,{'1e3','1e3'}},{4,{'1e4','1e4'}}},{{'1e5','1e5'},{{'1e6','1e6'},{'1e7','1e7'},{'1e8','1e8'},{'1e9','1e9'},{'1eA','1eA'},{'1eB','1eB'}},
{2,{'1eC','1eC'}},{4,{'1eD','1eD'}},{6,{'1eE','1eE'}}},
{{'1eF','1eF'},{{'1eG','1eG'},{'1eH','1eH'},{'1eI','1eI'},{'1eJ','1eJ'},{'1eK','1eK'},{'1eL','1eL'}},
{2,{'1eM','1eM'}},{3,{'1eN','1eN'}},{6,{'1eO','1eO'}}},{{'1eP','1eP'},{{'1eQ','1eQ'},{'1eR','1eR'},{'1eS','1eS'},{'1eT','1eT'},{'1eU','1eU'},{'1eV','1eV'}},
{3,{'1eW','1eW'}},{4,{'1eX','1eX'}},{5,{'1eY','1eY'}}},
{{'1eZ','1eZ'},{{'1ea','1ea'},{'1eb','1eb'},{'1ec','1ec'},{'1ed','1ed'},{'1ee','1ee'},{'1ef','1ef'}},
{1,{'1eg','1eg'}},{3,{'1eh','1eh'}},{6,{'1ei','1ei'}}},
{{'1ej','1ej'},{{'1ek','1ek'},{'1el','1el'},{'1em','1em'},{'1en','1en'},{'1eo','1eo'},{'1ep','1ep'}},
{2,{'1eq','1eq'}},{4,{'1er','1er'}},{5,{'1es','1es'}}},}l.DOC=cp
local ex={{'1et','1et'},{'1eu','1eu'},{'1ev','1ev'},{'1ew','1ew'},{'1ex','1ex'},{'1ey','1ey'}}j.ledger={name={'1ez','1ez'},at={440,67}}ag.add('ledger',j.ledger.name,{'1e+','1e+'},
{'1e-','1e-'},
{'1f0','1f0'})local function d8(...)return(c.F[14021]or c.cold(14021,function()return cp,i end))(...)end
function j.ledger.new(a,Y)local t={1,2,3};a.kind={}
for d=1,3 do a.kind[d]=table.remove(t,i(#t))end
a.lv,a.i,a.miss,a.z=Y,1,0,a.z;d8(a)end
local function e5(a,d)return ad(function()if d==a.bad then
a.i=a.i+1
if a.i>3 then a.i=3;X(a.miss==0 and 3 or 2,e(-6721))else b.err=e(-6722);d8(a)end
else a.miss=a.miss+1;b.err=e(-6723);if a.miss>=2 then X(a.i>1 and 1 or 0,e(-6724))end end
end)end
local function cf(...)return(c.F[14022]or c.cold(14022,function()return y end))(...)end
local function gg(...)return(c.F[14023]or c.cold(14023,function()return y end))(...)end
function j.ledger.draw(...)return(c.F[14024]or c.cold(14024,function()return cp,ex,e,y,G,b,e5,H,cf,gg end))(...)end
j.scale.at={440,67}ag.add('scale',j.scale.name,{'1f9','1f9'},{'1fA','1fA'},
{'1fB','1fB'})local dC,dB={22,27,33,40},{24,31,39,48}local function gq(g,n,d,r)local J,q=dC[d]*r/2,dB[d]*r;local h=J*0.4
y.box(g-J*0.62,n-q*0.5,J*1.24,q*0.36)y.shape({g-J,n,g-J,n-q*0.58,g-h,n-q*0.68,g-h*0.7,n-q*0.8,g+h*0.7,n-q*0.8,g+h,n-q*0.68,g+J,n-q*0.58,g+J,n},1)y.ball(g,n-q*0.9,h,1,q*0.12)end
function j.scale.draw(...)return(c.F[15001]or c.cold(15001,function()return l,e,y,G,b,dB,dC,ac,ad,Q,X,H,M,gq end))(...)end
ag.add('field',j.field.name,{'1fQ','1fQ'},
{'1fR','1fR'},
{'1fS','1fS'})
local cr,cs=46,32
function j.field.draw(...)return(c.F[15002]or c.cold(15002,function()return l,cr,cs,az,e,y,b,ac,ad,X,H end))(...)end
j.load.at={440,67}ag.add('load',j.load.name,{'1fY','1fY'},{'1fZ','1fZ'},
{'1fa','1fa'})
function j.load.new(a,Y)a.trips,a.trip,a.w,a.on,a.lv=Y==1 and 2 or 3,1,{},{},Y
a.cap=70+i(6)*5;local gd=({4,2,1})[Y]or 2
local bk={}for W=1,a.trips do
local h=2+i(2);local aK=a.cap-i(gd)+1
for d=h,2,-1 do local t=x(8,M(aK-8*(d-1),C(aK/d*(60+i(80))/100)));bk[#bk+1]=t;aK=aK-t end
bk[#bk+1]=aK
end
while#bk>0 do a.w[#a.w+1]=table.remove(bk,i(#bk));a.on[#a.w]=0 end
end
local function fi(g,n,r)local D=r/2;local z=x(4,C(r*0.12))y.box(g-r*0.3,n-r*0.66,r*0.6,r*0.32)y.path({g-D+z,n-z,g+D-z,n-r+z});y.path({g-D+z+5,n-z,g+D-z,n-r+z+5})
for d=1,3 do y.path({g-D+z+(r-2*z)*d/4,n-z,g-D+z+(r-2*z)*d/4,n-r+z})end
y.path({g-D+z,n-z,g+D-z,n-z,g+D-z,n-r+z,g-D+z,n-r+z,g-D+z,n-z})y.box(g-D,n-r,r,r)end
local function gr(g,v,E)y.ball(g,v,5);for d=0,5 do local t=d*math.pi/3;y.ball(g+math.cos(t)*11,v+math.sin(t)*11,2)end
y.ball(g,v,E*0.5,2);y.ball(g,v,E*0.6,2);y.ball(g,v,E,1)end
function j.load.draw(...)return(c.F[15003]or c.cold(15003,function()return e,y,b,ad,fi,X,H,x,M,gr end))(...)end
j.dx.at={440,67}ag.add('dx',j.dx.name,{'1fp','1fp'},{'1fq','1fq'},
{'1fr','1fr'})local a7={{'1fs','1fs'},{'1ft','1ft'},{'1fu','1fu'},{'1fv','1fv'},{'1fw','1fw'},{'1fx','1fx'}}
local bt={{{'1fy','1fy'},{'1fz','1fz'},{'1f+','1f+'}},
{{'1f-','1f-'},{'1g0','1g0'},{'1g1','1g1'}},{{'1g2','1g2'},{'1g3','1g3'},{'1g4','1g4'}},
{{'1g5','1g5'},{'1g6','1g6'},{'1g7','1g7'}},{{'1g8','1g8'},{'1g9','1g9'},{'1gA','1gA'}},
{{'1gB','1gB'},{'1gC','1gC'},{'1gD','1gD'}},
}local bg={{{'1gE','1gE'},{'1gF','1gF'},{'1gG','1gG'}},{{'1gH','1gH'},{'1gI','1gI'},{'1gJ','1gJ'}},{{'1gK','1gK'},{'1Dp','1Dp'},{'1Dq','1Dq'}},
{{'1gL','1gL'},{'1Ds','1Ds'},{'1Dt','1Dt'}},{{'1gM','1gM'},{'1gN','1gN'},{'1Dw','1Dw'}},{{'1gO','1gO'},{'1gP','1gP'},{'1gQ','1gQ'}},
}local eO={{{'1gR','1gR'},{'1gS','1gS'}},{{'1gT','1gT'},{'1gU','1gU'}},
{{'1gV','1gV'},{'1gW','1gW'}},}local cz={1,1,1,2,2,3,2,3,3,1}function j.dx.draw(...)return(c.F[15004]or c.cold(15004,function()return a7,l,e,bg,eO,y,bt,cz,G,b,ad,i,X,H,cf,x end))(...)end
end
do
local b=c.V
local H,M,x,C,Q,ac=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp,c.math.abs
local e=b.L
local m,S,L,at,Z,ag,aQ=b.World,b.Hero,b.Scene,b.Transit,b.Odds,b.Rules,b.Week
local i,ax=L.dice,b.Sky
local function G(k)return e(k[1],k[2])end
local T={cur=nil,film=nil}b.Way=T
local aP={foot={{{'1gk','1gk'},{{'1gl','1gl'},{t=-20,e=8,m=5},{'1gm','1gm'}},{{'1gn','1gn'},{m=2},{'1go','1go'}}},
{{'1gp','1gp'},{{'1gq','1gq'},{},{'1gr','1gr'},{3,62},{h=-4,st=5,t=20},{'1gs','1gs'}},{{'1gt','1gt'},{t=40,e=-5},{'1gu','1gu'}}},
{{'1gv','1gv'},{{'1gw','1gw'},{m=6},{'1gx','1gx'},{5,50},{rob=30,st=12},{'1gy','1gy'}},{{'1gz','1gz'},{e=-10,t=15},{'1g+','1g+'},{2,68},{rob=30,h=-5,e=-10},{'1g-','1g-'}}},
{{'1h0','1h0'},{{'1h1','1h1'},{s=12,r=1},{'1h2','1h2'},{3,70},{s=6,h=-3,m=-3},{'1h3','1h3'}},{{'1h4','1h4'},{m=3},{'1h5','1h5'}}},
{{'1h6','1h6'},{{'1h7','1h7'},{t=45,e=4},{'1h8','1h8'}},{{'1h9','1h9'},{h=-4,st=3},{'1hA','1hA'}}},
{{'1hB','1hB'},{{'1hC','1hC'},{t=25,e=-6,s=25,m=8},{'1hD','1hD'}},{{'1hE','1hE'},{},{'1hF','1hF'}}},
{{'1hG','1hG'},{{'1hH','1hH'},{m=5},{'1hI','1hI'},{5,64},{h=-10,st=12,hurt=1},{'1hJ','1hJ'}},{{'1hK','1hK'},{t=35,e=-6},{'1hL','1hL'}}},
{{'1hM','1hM'},{{'1hN','1hN'},{r=-1,m=12,st=-8},{'1hO','1hO'}},{{'1hP','1hP'},{m=3},{'1hQ','1hQ'}}},
{{'1hR','1hR'},{{'1hS','1hS'},{c=4,m=4},{'1hT','1hT'},{6,60},{c=-3,st=6},{'1hU','1hU'}},{{'1hV','1hV'},{m=2},{'1hW','1hW'}}},
{{'1hX','1hX'},{{'1hY','1hY'},{m=4},{'1hZ','1hZ'},{4,66},{t=50,e=-8},{'1ha','1ha'}},{{'1hb','1hb'},{t=35,e=3},{'1hc','1hc'}}},
},wheels={{{'1hd','1hd'},{{'1he','1he'},{t=5,fix='wheel'},{'1hf','1hf'}},{{'1hg','1hg'},{k=-2},{'1hh','1hh'}}},
{{'1hi','1hi'},{{'1Am','1Am'},{t=25,m=2},{'1hj','1hj'}},{{'1hk','1hk'},{t=5},{'1hl','1hl'},{3,58},{k=-1,t=15,m=-3},{'1hm','1hm'}}},
{{'1hn','1hn'},{{'1ho','1ho'},{c=2,m=8,t=8},{'1hp','1hp'},{6,78},{rob=25,st=10},{'1hq','1hq'}},{{'1hr','1hr'},{m=-2},{'1hs','1hs'}}},
{{'1ht','1ht'},{{'1hu','1hu'},{t=25,e=-4},{'1hv','1hv'}},{{'1hw','1hw'},{m=3},{'1hx','1hx'},{6,50},{k=-2,t=20},{'1hy','1hy'}}},
{{'1hz','1hz'},{{'1h+','1h+'},{c=-2,t=10},{'1h-','1h-'}},{{'1i0','1i0'},{m=6},{'1i1','1i1'},{3,48},{k=-2,c=-3,t=40},{'1i2','1i2'}}},
{{'1i3','1i3'},{{'1i4','1i4'},{st=3},{'1i5','1i5'},{3,74},{k=-2,h=-8,hurt=1},{'1i6','1i6'}},{{'1i7','1i7'},{t=10},{'1i8','1i8'}}},
{{'1i9','1i9'},{{'1iA','1iA'},{c=-1,m=6,st=-4},{'1iB','1iB'}},{{'1iC','1iC'},{t=5},{'1iD','1iD'}}},
{{'1iE','1iE'},{{'1iF','1iF'},{c=-2},{'1iG','1iG'}},{{'1iH','1iH'},{m=8},{'1iI','1iI'},{5,60},{c=-4,st=5},{'1iJ','1iJ'}}},
},}T.EV=aP
T.EV=aP
local function cb(...)return(c.F[15005]or c.cold(15005,function()return e,at,b,Q,i,H,x,M end))(...)end
local function gk(g,a)local r={}local function J(k,f9,fr)if k and k~=0 then r[#r+1]=e(f9,fr)..' '..(k>0 and'+'or'')..k end end
J(g.t,'минут','minutes');J(g.e,'бодрость','energy');J(g.h,'здоровье','health');J(g.s,'сытость','food');J(g.c,'$','$');J(g.r,'пайки','rations');J(g.k,'состояние машины','vehicle')return r[1]and' ('..table.concat(r,', ')..')'or''end
function T.locked()return T.cur~=nil end
function T.start(...)return(c.F[15006]or c.cold(15006,function()return c,e,ax,at,b,m,T,i,x,C end))(...)end
local function bq(a,N)if not a.sky then a.sky=ax.make(a.path)end;return a.sky[N or a.i+1]or 1 end
local function a6(a)return a.v and at.getVehicle(a.v)or nil end
function T.plan(...)return(c.F[15007]or c.cold(15007,function()return S,ax,at,b,m,H,x,C,a6,bq end))(...)end
function T.town(a)local r=m.S(b.hero);local u=r and m.Cities()[r];return u and not u.ghost and r or nil end
local ds={{'1iO','1iO'},{'1iP','1iP'},{'1iQ','1iQ'},{'1iR','1iR'},{'1iS','1iS'}}
local function X(...)return(c.F[15008]or c.cold(15008,function()return e,ds,G,at,b,m,T,H,C end))(...)end
function T.stop()local a=T.cur;if not a then return false end;return c.tx(function()X(a,a.msg);return true end)end
local function dK(f)if not f.alive and(f.deathCause==nil or f.deathCause=='exhaustion')then f.deathCause='road'end;if not f.alive then T.cur=nil end;return not f.alive end
function T.limit(a)return(a.m=='ride'and a6(a)and a6(a).kind=='car'and 24 or 22)*60 end
function T.go(...)return(c.F[15009]or c.cold(15009,function()return c,aP,e,at,b,m,T,cb,i,X,H,x,a6 end))(...)end
function T.answer(...)return(c.F[15010]or c.cold(15010,function()return c,aP,e,Z,G,b,T,cb,Q,dK,i,gk,a6 end))(...)end
function T.rest()local a,f=T.cur,b.person
if not a or a.ev then return false end
if(b.hour or 8)>=21 then b.err=e(-6956);return false end
if f.energy>=96 and f.satiety>60 then b.err=e(-6957);return false end
return c.tx(function()local cD=f.satiety<70 and(f.rations or 0)>0
if cD then f.rations=f.rations-1 end
cb(a,{t=60,e=9,s=cD and 40 or 0,st=-3})a.msg=cD and e(-6958)or e(-6959);return true
end)end
local function gb(a)if T.town(a)then return nil,b.Trip and''or''end
if a.m=='ride'and a6(a)and a6(a).kind=='car'then return'ride'end
return b.person.tent and'tent'or'open'end
function T.night(...)return(c.F[15011]or c.cold(15011,function()return c,e,b,aQ,T,Q,dK,M,gb end))(...)end
function T.fuel()local a=T.cur;local k=a and a6(a)if not k then return false end
if k.kind=='car'and k.fuel<at.tank(k)then
if not T.town(a)then b.err=e(-6965);return false end
elseif k.cond>=9 then b.err=e(-6966);return false
elseif not T.town(a)and not b.Items.hasItem(9)then b.err=e(-6967);return false end
local aw,D=at.refuelOrRepair(k);if not aw then b.err=D else a.msg=e(-6968)end
return aw
end
function T.onward()local a=T.cur
if not a then return false end
local c2=a.seen
for W=1,90 do
if not T.go(a.sp or 1)then break end
if T.cur~=a or a.broken or a.ev or a.msg or a.seen~=c2 or bq(a)~=bq(a,a.i)then break end
b.pause(3)end
return true
end
local function f7(...)return(c.F[15012]or c.cold(15012,function()return m end))(...)end
local function b1(t,B)local c8,b4=m.xy(t);local en,eo=m.xy(B);local O=x(ac(c8-en),ac(b4-eo));local f={}
for d=0,O do f[d+1]=1+C(c8+(en-c8)*d/O)+C(b4+(eo-b4)*d/O)*b.cols end
return f
end
local eN={rail='train',air='plane',bus='bus',lift='lorry'}function T.roll(...)return(c.F[15013]or c.cold(15013,function()return b,m,T,f7,b1 end))(...)end
function T.tick()local I=T.film
if not I then return false end
I.wait=nil
local dR=H(#I.path/2)if I.ev and I.at+I.step>dR then I.ev=nil;I.at=x(1,dR);b.screen='scene';return true end
I.at=I.at+I.step
if I.at>=#I.path then return T.land()end
return true
end
function T.land()
local I=T.film;if not I then return false end
T.film=nil;b.err=I.err
local r=I.back or(m.S(b.hero)and'place'or'map')b.screen=I.ev and'scene'or r~='way'and r or m.S(b.hero)and'place'or'map'return true
end
function T.force(r)local I=T.film
if I then
if r=='way'then return nil end
if r=='scene'and not I.ev and b.Scene.q[1]then return nil end
if r~='scene'then I.back=r end
return'way'end
if T.cur and r~='way'and not(r=='hands'and T.cur.broken)then return'way'end
end
local function ck(I)if I.wait then return end
I.wait=true
local aw,E=pcall(function()return ctx:after(I.m=='air'and 500 or 420,function()
if T.film~=I or not I.wait or b.task then I.wait=nil;return end
b.run(function()return b.ready(b.act(T.tick))end,false)end)end)I.hand=not aw or E==false
end
local function eh(...)return(c.F[15014]or c.cold(15014,function()return ax,b,m,x,M end))(...)end
local function cK(g,v,cR,k,D)b.text(g,v,cR,130,15);b.box(g+120,v+2,98,12);local h=H(94*Q(k,0,D)/D);if h>0 then b.ink(g+122,v+4,h,8)end
end
ag.add('way',{'1SV','1SV'},{'1iv','1iv'},
{'1iw','1iw'},
{'1ix','1ix'})local function fn(...)return(c.F[15015]or c.cold(15015,function()return e,eN,G,b,m,T,H,x,M,ck,eh end))(...)end
local function au(...)return(c.F[15016]or c.cold(15016,function()return c,aP,e,ds,ag,ax,G,at,b,m,T,fn,H,cK,C,a6,eh,bq end))(...)end
T.wx,T.apply=bq,cb
c.reg('way',{
reset=function()T.cur,T.film=nil,nil end,extra=function()return{c=T.cur}end,setExtra=function(g)T.cur,T.film=g.c,nil end,screens={way=au},})
end
do
local b=c.V
local H,M,x,C,Q=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local e,ao=b.L,b.roll
local m,S,b7,eA,y,az,Z=b.World,b.Hero,b.House,b.Home,b.Pen,b.Iso,b.Odds
local s,aI=b.Street,b.EduLaw
local bs,i=s.kit,b.Scene.dice
local function G(k)return e(k[1],k[2])end
local function A()return b.elapsed or 0 end
local b6={{{'1jW','1jW'},{4,3},{{2,1},{3},{2,2},{4},{1,1,1}},{'kitchen','living','work','empty'},{'nursery','empty','living'}},
{{'1jX','1jX'},{6,5},{{3,2},{3,3},{4},{5},{2,2,1}},{'shop','kitchen','empty','living'},{'living','books','nursery','kitchen'}},{{'1jY','1jY'},{4},{{3,3},{4,2},{4,3},{3,2,1}},{'office','kitchen','living','bath','garage'},{'books','office','nursery','living'}},
{{'1jZ','1jZ'},{7},{{4,4},{4,3,2},{5,4},{3,3,3},{5,3,1}},{'living','kitchen','garage','bath','gym','office'},{'office','books','living','nursery','gym','bed'}},}s.DWELL=b6
local cv={hall={3,{'1ja','1ja'},{'1jb','1jb'}},
kitchen={8,{'1jc','1jc'},{'1jd','1jd'}},living={12,{'1je','1je'},{'1jf','1jf'}},
bed={24,{'1jg','1jg'},{'1jh','1jh'}},books={14,{'1ji','1ji'},{'1jj','1jj'}},
office={30,{'1jk','1jk'},{'1jl','1jl'}},nursery={3,{'1jm','1jm'},{'1jn','1jn'}},
work={10,{'1jo','1jo'},{'1jp','1jp'}},shop={18,{'1jq','1jq'},{'1jr','1jr'}},
gym={6,{'1js','1js'},{'1jt','1jt'}},bath={4,{'1ju','1ju'},{'1jv','1jv'}},
garage={11,{'1jw','1jw'},{'1jx','1jx'}},empty={9,{'1jy','1jy'},{'1jz','1jz'}},
}local function d6(d)return d=='hall'and e(-7038)or eA.roomName(d)end
function s.plan(...)return(c.F[15017]or c.cold(15017,function()return b6,b,H,A,ao end))(...)end
local function dI(E)local h=0;for W,a4 in ipairs(E)do h=h+#a4 end;return h end
local function aT(q,N)for I,a4 in ipairs(q.b.r)do if N<=#a4 then return I,N end;N=N-#a4 end end
local function cX(q,I,a)local h=a;for d=1,I-1 do h=h+#q.b.r[d]end;return h end
function s.near(q,N)local I,a=aT(q,N);local ak,a4={},q.b.r[I]if a>1 then ak[#ak+1]=N-1 end;if a<#a4 then ak[#ak+1]=N+1 end
for W,g in ipairs(q.b.st[I]or{})do if g==a then ak[#ak+1]=cX(q,I+1,a)end end
for W,g in ipairs(q.b.st[I-1]or{})do if g==a then ak[#ak+1]=cX(q,I-1,a)end end
return ak
end
local function cg(q,t,B)for W,d in ipairs(s.near(q,t))do if d==B then return true end end end
function s.onward(t,B,q)q=q or s.get().h
if t==B then return t end
local a1,R={[t]=t},{t}for W,E in ipairs(R)do for W,d in ipairs(s.near(q,E))do if not a1[d]then a1[d]=E;R[#R+1]=d end end end
if not a1[B]then return t end
while a1[B]~=t do B=a1[B]end
return B
end
local function cQ(q,N)local I,a=aT(q,N);return q.b.r[I][a]end
b.Rules.add('burgle',{'1j-','1j-'},{'1k0','1k0'},{'1k1','1k1'},
{'1k2','1k2'})
function s.scout(d)local w=m.S(b.hero)if not w or d>m.Cities()[w].class+1 then b.err=e(-7043);return false end
s.look=d;b.screen='houses';return true
end
function s.burgle(d,h)local w,f,p=m.S(b.hero),b.person,s.get()
if not w or d>m.Cities()[w].class+1 then b.err=e(-7043);return false end
if p.h and not p.h.over then b.screen='burgle';return false end
if not bs.can(20,150)then return false end
return c.tx(function()p=s.get();p.last=A();p.jobs=p.jobs+1;f.energy=f.energy-20
return b.Hands.gig('lock',{id='burgle',c=w,k=d,n=h or 1,lv=d>=3 and 2 or 1,dark=1,back='street'})end)end
local function fp(...)return(c.F[15018]or c.cold(15018,function()return b6,b7,e,s,G,b,m,dI end))(...)end
function s.enter(...)return(c.F[15019]or c.cold(15019,function()return c,e,s,b,dI,i,cQ,C end))(...)end
local function cU(q,aO)local f=b.person
q.over=true;bs.warm(q.c,aO and 14 or 7);bs.take(f,q.got)if q.got>0 then bs.name(aO and 1 or 3)end
q.case=bs.caught(q.c,e(-7058),40+q.got,12+q.k*4,aO and 35 or-12)b.log(e(-6019),e(-7059)..b.dollars(q.got)..'.')
end
local function c4(...)return(c.F[16001]or c.cold(16001,function()return e,s,x,M end))(...)end
local function d3()return C(Z.s(3)*0.8+S.craftLevel(b.person,24)/16+(Z.has('soft')and 4 or 0))end
local function bN(q)return not q or q.over or q.met end
function s.step(...)return(c.F[16002]or c.cold(16002,function()return c,e,s,b,bN,i,cg,cQ,x,aT,d3,d6,c4 end))(...)end
function s.search(...)return(c.F[16003]or c.cold(16003,function()return c,e,cv,s,G,b,bN,i,cQ,x,d3,C,c4 end))(...)end
function s.still()local q=s.get().h;if bN(q)then return false end;return c.tx(function()q.note,q.say=e(-7071),nil;c4(q,0);return true end)end
function s.out()local q=s.get().h;if bN(q)then return false end
local I=aT(q,q.at)if q.at~=q.b.door and I>1 then b.err=e(-7072);return false end
return c.tx(function()
q.say=nil
if q.at==q.b.door then cU(q);q.note=e(-7073);return true end
local aw=Z.hit((Z.run(58)))if aw then q.note=e(-7074)
else b.person.health=x(5,b.person.health-6);q.note=e(-7075)end
cU(q,not aw);return true
end)end
function s.awake(...)return(c.F[16004]or c.cold(16004,function()return c,aI,bs,e,s,Z,b,Q,i,H,cU,x,A,aT end))(...)end
local bS
local function f4(q)
local be=q.up==2 and not q.over and q.own
local av=q.k..':'..q.b.n..':'..q.c..':'..q.at..':'..q.own..':'..q.up..(q.over and 1 or 0)..(q.got>0 and 1 or 0)..(q.dog or 0)if bS and bS.k==av then return bS.out end
local da=b7.BASE
local ak=b7.build(q.b,q.c,function(E,ap,aY,em)
local function aF(N)local I,a=aT(q,N);return em+(a-1)*ap,da-(I-1)*aY end
local ed=M(56,aY-10)if not q.over then
local g,n=aF(q.at)y.man(g+ap/2-(q.at==q.own and ap*0.24 or 0),n-4,ed,{coat=1,hat='cap',arms={16,48,-15,40},hold=q.got>0 and function(bj,T)y.ball(bj(-18),T(44),7,3)end or nil})
end
local g,n=aF(q.own)if be then y.man(g+ap/2+(q.at==q.own and ap*0.2 or 4),n-4,ed,{coat=2,legs=2,hat='scarf',fem=true,face=-1,arms={24,62,-14,46},hold=function(bj,T)for d=0,7 do local t=d*0.785;y.path({bj(26)+math.cos(t)*8,T(60)+math.sin(t)*8,bj(26)+math.cos(t)*16,T(60)+math.sin(t)*16})end;y.ball(bj(26),T(60),5,2)end})
elseif not q.over then
y.ball(g+17,n-22,4,2)if q.up==1 then for d=0,2 do y.path({g+24+d*8,n-32-d*4,g+28+d*8,n-37-d*4,g+32+d*8,n-32-d*4})end
else for d=0,2 do local t,B=g+26+d*9,n-36-d*8;y.path({t,B,t+6,B,t,B+6,t+6,B+6})end end
end
if q.dog then local aD,k=aF(q.dog);y.shape({aD+ap-34,k-4,aD+ap-34,k-13,aD+ap-16,k-14,aD+ap-14,k-21,aD+ap-6,k-19,aD+ap-6,k-13,aD+ap-11,k-11,aD+ap-11,k-4},1)end
b.pause(3)for I,a4 in ipairs(E)do for a=1,#a4 do
local t,B=em+(a-1)*ap,da-(I-1)*aY
if a<#a4 then y.shape({t+ap-4,B-42,t+ap+4,B-42,t+ap+4,B-3,t+ap-4,B-3},2)end
for W,R in ipairs(q.b.st[I]or{})do if R==a then
local h=7;local J,u=M(34,ap*0.42),aY/h;local r=t+ap*0.5
y.shape({r+J-12,B-aY-2,r+J+8,B-aY-2,r+J+8,B-aY+3,r+J-12,B-aY+3},2)local f={r,B-3};for d=1,h do f[#f+1]=r+(d-1)*J/h;f[#f+1]=B-d*u;f[#f+1]=r+d*J/h;f[#f+1]=B-d*u end
for d=h,1,-1 do f[#f+1]=r+d*J/h;f[#f+1]=B-d*u+u*1.7>B-3 and B-3 or B-d*u+u*1.7 end
y.shape(f,4)
end end
end end
end,function(g,v,ap,aY,I,a)local N=cX(q,I,a)if not q.over and N~=be and N~=q.at then y.slope(g+3,v+3,ap-6,aY-6,8)end
end)bS={k=av,out=ak}return ak
end
local function au(...)return(c.F[16005]or c.cold(16005,function()return c,b6,b7,az,e,s,G,b,bN,M,f4,aT,d6,C end))(...)end
c.reg('night',{reset=function()bS,s.look=nil,nil end,screens={burgle=au,houses=fp}})
end
do
local b=c.V
local H,M,x,C,Q,ac=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp,c.math.abs
local e,l,y,ag,Z=b.L,b.Hands,b.Pen,b.Rules,b.Odds
local j,X,ad,i=l.G,l.finish,l.act,b.Scene.dice
local m,S,at,ay=b.World,b.Hero,b.Transit,b.Gigs
local aU,aS,aX=math.sin,math.cos,math.pi
local function G(k)return e(k[1],k[2])end
local function A()return b.elapsed or 0 end
j.wire={name={'1kx','1kx'},at={438,64}}ag.add('wire',j.wire.name,{'1ky','1ky'},
{'1kz','1kz'},
{'1k+','1k+'})local bG,bH={0,1,0,-1},{-1,0,1,0}function j.wire.new(...)return(c.F[16006]or c.cold(16006,function()return bG,bH,b,ac,i,H end))(...)end
local function d0(a,N)for d,f in ipairs(a.p)do if f[1]==N or f[2]==N then return d,true end;for W,F in ipairs(a.l[d])do if F==N then return d,false end end end
for W,F in ipairs(a.b)do if F==N then return 0,true end end
end
function j.wire.left(a)local h=a.m-a.cut;for W,_ in ipairs(a.l)do h=h-x(0,#_-1)end;return h end
local function cg(a,d)local _,f=a.l[d],a.p[d];return#_>1 and(_[#_]==f[1]or _[#_]==f[2])end
j.wire.joined=cg
function j.wire.tap(...)return(c.F[16007]or c.cold(16007,function()return j,e,b,ac,X,H,cg,x,d0 end))(...)end
local function fl(...)return(c.F[16008]or c.cold(16008,function()return y,aS,aU end))(...)end
local function fG(a)local r=H(M(438/a.w,400/a.h));return r,H(240-r*a.w/2),130 end
local function gt(...)return(c.F[16009]or c.cold(16009,function()return b,ac,x,M end))(...)end
function j.wire.draw(...)return(c.F[16010]or c.cold(16010,function()return j,e,y,b,ad,fl,X,H,fG,d0,gt end))(...)end
j.wheel={name={'1lD','1lD'},at={438,64}}
ag.add('wheel',j.wheel.name,{'1lE','1lE'},{'1lF','1lF'},
{'1lG','1lG'})local bi={{'1lH','1lH'},{'1lI','1lI'},{'1lJ','1lJ'},{'1lK','1lK'}}
local dt={{{'1lL','1lL'},{'1lM','1lM'}},
{{'1lN','1lN'},{'1lO','1lO'}},
{{'1lP','1lP'},{'1lQ','1lQ'}}}
function j.wheel.new(a,Y)a.st,a.where,a.n,a.err,a.oil,a.last=1,i(3),{0,0,0,0,0},0,1,nil
local d=i(5)local function dQ(O)d=(d-1+O)%5+1;a.n[d]=a.n[d]+1 end
for W=1,5 do dQ(2)end
for W=1,1+Y*2 do dQ(i(2)==1 and 2 or 3)end
end
local function ba(a,aO)a.err=a.err+1;a.msg=aO
if a.err>=4 then X(0,e(-7131));return true end
end
function j.wheel.prop(a,d)a.put=d~=3 and a.where==d and d or nil
if a.where==d then a.msg=d==3 and e(-7132)or d==1 and e(-7133)or e(-7134)
else if ba(a,G(dt[a.where][2]))then return end;a.put=a.where~=3 and a.where or nil end
a.st=2
end
function j.wheel.across(a,d)return not a.last or(d-a.last)%5==2 or(d-a.last)%5==3 end
function j.wheel.nut(...)return(c.F[16011]or c.cold(16011,function()return j,e,b,ba,X end))(...)end
function j.wheel.lift(a)a.st,a.last,a.msg=4,nil,nil;for R=1,5 do a.n[R]=1 end end
local function gm(g,v,E,fB)if fB then y.ball(g,v,5,1);y.ball(g,v,E*0.5,2);y.ball(g,v+3,E+5,1,E-5);return end
y.ball(g,v,5,1);for d=0,4 do local t=d*2*aX/5;y.ball(g+aS(t)*E*0.36,v+aU(t)*E*0.36,2.5,1)end
y.ball(g,v,E*0.58,2);y.ball(g,v,E,1)end
local function c1(...)return(c.F[16012]or c.cold(16012,function()return y,b,aS,aX,aU,gm end))(...)end
local bj,e2,K=240,280,140
local function ff(...)return(c.F[16013]or c.cold(16013,function()return j,y,K,b,bj,e2,ad,aS,aX,C,aU end))(...)end
function j.wheel.draw(...)return(c.F[16014]or c.cold(16014,function()return j,e,dt,y,bi,G,b,ad,ff,c1 end))(...)end
j.motor={name={'1lq','1lq'},at={438,64}}ag.add('motor',j.motor.name,{'1lr','1lr'},{'1ls','1ls'},
{'1lt','1lt'})local eM={{{'1lu','1lu'},{'1lv','1lv'},{'1lw','1lw'},{'1lx','1lx'},{'1ly','1ly'}},{{'1lz','1lz'},{'1l+','1l+'},{'1l-','1l-'},{'1m0','1m0'},{'1m1','1m1'}}}
function j.motor.new(a,Y)local h=Y==1 and 1 or Y==2 and i(2)or 2
a.f,a.s={},{};while#a.f<h do local t,B=i(2),i(5);if not a.f[1]or a.f[1][1]~=t or a.f[1][2]~=B then a.f[#a.f+1]={t,B}end end
a.all,a.t,a.wrong,a.looks=h,14+h*16,0,0
end
local function dH(a,E,d)for N,I in ipairs(a.f)do if I[1]==E and I[2]==d then return N end end end
function j.motor.flows(a,E,d)for R=1,d do if dH(a,E,R)then return false end end;return true end
local function av(E,d)return E*10+d end
local function aN(a,h)a.t=a.t-h;if a.t<=0 and not a.stars then X(0,e(-7170));return true end end
function j.motor.look(a,E,d)if a.s[av(E,d)]then return end;a.looks=a.looks+1;a.s[av(E,d)]=j.motor.flows(a,E,d)and 1 or 2;a.msg=a.s[av(E,d)]==1 and e(-7171)or e(-7172);aN(a,3)end
function j.motor.swap(a)local E,d=a.pr,a.pk;if not E then return end
local N=dH(a,E,d);a.pr,a.pk=nil,nil
if N then
table.remove(a.f,N);for R=1,5 do if a.s[av(E,R)]==2 then a.s[av(E,R)]=nil end end
a.msg=e(-7173)
else a.wrong=a.wrong+1;a.msg=e(-7174)end
aN(a,8)end
function j.motor.start(a)if#a.f==0 then X(a.wrong==0 and a.looks<=a.all*3 and 3 or a.wrong<=1 and 2 or 1,e(-7175));return end
a.msg=j.motor.sign(a);aN(a,2)end
function j.motor.sign(a)local t,B=not j.motor.flows(a,1,5),not j.motor.flows(a,2,5)return t and B and e(-7176)or t and e(-7177)or e(-7178)
end
local function f1(...)return(c.F[16015]or c.cold(16015,function()return y,ac end))(...)end
function j.motor.draw(...)return(c.F[16016]or c.cold(16016,function()return j,e,eM,y,G,b,ad,aS,av,f1,aX,aU end))(...)end
local as={}b.Fix=as
local bt={wheel={{'1mH','1mH'},{'1mI','1mI'}},motor={{'1mJ','1mJ'},{'1mK','1mK'}}}
function as.breakdown(a,aA)a.broken=aA or(i(2)==1 and'wheel'or'motor');a.tried=nil
a.msg=(a.msg and a.msg..' 'or'')..G(bt[a.broken][i(2)])end
local function aZ()local f=b.person;local h=x(S.craftLevel(f,6),S.craftLevel(f,19));return h>=35 and 1 or h>=12 and 2 or 3 end
as.level=aZ
function as.begin(aA,P,ah,fT)if l.cur and not l.cur.stars then l.kept=l.cur end
l.cur=nil
local n={id=P,lv=aZ(),back=ah,hard=1};for d,k in pairs(fT or{})do n[d]=k end
return l.gig(aA,n)end
function as.price(a,ah)local F=b.Jobs.current;local k=ah=='way'and at.getVehicle(a.v);return k and at.fixCost(k)or x(2,C((F and F.weeklyPay or 30)*0.12))end
local function bT(a,ah,u)if ah=='run'then b.Runs.lose(a,u)else b.Way.apply(a,{t=u})end end
function as.self(a,ah)if a.tried then return false end;return c.tx(function()a.msg=nil;return as.begin(a.broken,'fix_'..ah,ah)end)end
function as.hire(a,ah)
local h=as.price(a,ah)if b.person.cash<h then b.err=e(-7189)..b.dollars(h)..e(-7190);return false end
return c.tx(function()b.person.cash=b.person.cash-h;bT(a,ah,50);a.broken,a.tried=nil,nil;a.msg=e(-7191);return true end)
end
function as.wait(a,ah)return c.tx(function()if ah=='way'and(b.hour or 8)>=19 then b.Way.night();a=b.Way.cur;if not a then return true end else bT(a,ah,150)end
a.broken,a.tried=nil,nil;a.msg=e(-7192);return true
end)end
function as.panel(a,v,ah)if a.tried then v=b.wrap(e(-7193),v,444,22,2)+4 end
local c5=560
if not a.tried then b.btn(8,c5,464,56,a.broken=='wheel'and e(-7194)or e(-7195),function()as.self(a,ah)end)end
b.btn(8,c5+62,464,56,e(-7196)..b.dollars(as.price(a,ah)),function()as.hire(a,ah)end)b.btn(8,c5+124,464,56,e(-7197),function()as.wait(a,ah)end)
end
function as.service(k)local f,h=b.person,at.fixCost(k)if k.cond>=9 then b.err=e(-7198);return false end
if f.cash<h then b.err=e(-1073)..b.dollars(h)..'.';return false end
return c.tx(function()f.cash=f.cash-h;k.cond=M(10,k.cond+4);at.syncHere();b.err=e(-7199);return true end)
end
function as.garage(k)local f=b.person
if k.cond>=9 then b.err=e(-7198);return false end
if as.day==A()then b.err=e(-7200);return false end
if f.energy<22 then b.err=e(-7201);return false end
if not b.Week.spend(120)then return false end
return c.tx(function()as.day=A();f.energy=f.energy-12;return as.begin(k.kind=='car'and i(3)>1 and'motor'or'wheel','fix_home','transit',{v=k.id})end)end
ay.NAMES.fix_run,ay.NAMES.fix_way,ay.NAMES.fix_home={'1mY','1mY'},{'1mY','1mY'},{'1mZ','1mZ'}
local function bU(ae)if ae>0 then S.gainCraft(b.person,6,ae);return S.craftName(6)..' +'..ae..'. 'end;return''end
local b9={40,35,25,15}function ay.ENDS.fix_run(a,ae)local E=b.Runs.cur;if not E then return''end
b.Runs.lose(E,b9[ae+1]);E.msg=nil
if ae>0 then E.broken,E.tried=nil,nil;return bU(ae)..e(-7204)..b9[ae+1]..'.'end
E.tried=1;return e(-7205)end
function ay.ENDS.fix_way(a,ae)
local E=b.Way.cur;if not E then return''end
b.Way.apply(E,{t=b9[ae+1],e=-5});E.msg=nil
if ae>0 then E.broken,E.tried=nil,nil;return bU(ae)..e(-7204)..b9[ae+1]..'.'end
E.tried=1;return e(-7205)
end
function ay.ENDS.fix_home(a,ae,n)local k=at.getVehicle(n.v);if not k then return''end
local h=({-1,2,4,6})[ae+1];k.cond=Q(k.cond+h,1,10);at.syncHere()return ae==0 and e(-7206)or bU(ae)..e(-7207)..k.cond..'/10.'
end
l.ROLE[34],l.ROLE[31],l.ROLE[110],l.ROLE[32],l.ROLE[33],l.ROLE[85]='motor','load','load','wheel','wheel','wheel'l.BY[17]='wire'l.CALL.wire={'1me','1me'}
l.CALL.wheel={'1mf','1mf'}l.CALL.motor={'1mg','1mg'}
l.THANKS.wire={'1mh','1mh'}l.THANKS.wheel={'1mi','1mi'}
l.THANKS.motor={'1mj','1mj'}ay.GAME.wire,ay.GAME.wheel,ay.GAME.motor={'1mk','1mk'},{'1ml','1ml'},{'1mm','1mm'}
ay.JOB[#ay.JOB+1]={'shed',{'1mn','1mn'},{'1mo','1mo'},'wire',150,12,1.1,17,nil,nil,nil,1895}ay.JOB[#ay.JOB+1]={'flat',{'1mp','1mp'},{'1mq','1mq'},'wheel',90,14,0.9,6,nil,nil,nil,1912}
ay.JOB[#ay.JOB+1]={'tractor',{'1mr','1mr'},{'1ms','1ms'},'motor',150,14,1.2,6,nil,nil,nil,1920}
c.reg('repair',{reset=function()as.day=nil end})
end

end}