return function()
local c=L17
do
local a=c.V
local E,K,w,A,P=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local e=a.L
local j,S,I,ay=a.World,a.Hero,a.Scene,a.EduLaw
local function D(q)return e(q[1],q[2])end
local function z()return a.elapsed or 0 end
local i=I.dice
local at=12345
local function aF(aY)at=at%44488*48271-at//44488*3399;if at<=0 then at=at+2147483647 end;at=at-(a.hr or 1)%100003;if at<=0 then at=at+2147483646 end;return at/2147483647*100<aY end
local n={next=40,seen={},msg=nil}
a.Body=n
n.lot=aF
function n.die(cv,bq)local f=a.person
if not f or not f.alive then return end
f.alive,f.health,f.deathCause,f.deathNote=false,0,cv,bq
ay.checkDeathBio()end
local bi={heart={{'–ë„dCL˘'},{'XSFﬁMÂ«'},1.2,25,nil,{'SÚA'}},
tb={{'–¢¡'},{'SRFuELj'},2,40,nil,{' ¡'}},ulcer={{'–Ø '},{' ˇ'},1.6,45,true,{'˘'}},
tumor={{'˙'},{'VC’uhÕ'},4,80,true,{'˘'}},sugar={{'˝'},{'BA◊‡'},2.6,22,nil,{'YiAV'}},
back={{'–ë„+^+'},{'HWCNƒÃ'},0,15,nil,{'  '}},}n.AIL=bi
local eq={'heart','tb','ulcer','tumor','sugar','back'}local ez={{''},{''},{'¡'}}
function n.yearly(f,d)local t,r=S.age(f),j.city(a.hero)local M=r and r.d or{}local aa,F=f.stress or 0,a.Jobs and a.Jobs.current
if d=='heart'then return(t<40 and 0.1 or t<55 and 0.9 or t<70 and 2.8 or 5)*(1+aa/60)elseif d=='tb'then return(a.year<1950 and 1.1 or 0.25)*((M.clean or 5)<=4 and 1.6 or 1)*(f.housing=='none'and 3 or 1)*(S.trait(f,'lungs')and 2 or 1)*((f.satiety or 60)<35 and 1.6 or 1)
elseif d=='ulcer'then return 0.9*(aa>50 and 2.5 or 1)*((f.satiety or 60)<40 and 2 or 1)elseif d=='tumor'then return(t<40 and 0.1 or t<60 and 0.9 or 2.6)*((M.clean or 5)<=3 and 1.5 or 1)elseif d=='sugar'then return t<40 and 0.12 or 1.1
else return(t>=50 and 3 or 0.4)+(F and F.load==3 and 2.5 or 0)end
end
function n.odds(d,m)local y=a.year
if d=='heart'then return 0,y<1950 and 65 or y<1980 and 80 or 93,0
elseif d=='tb'then if y<1946 then return 34-m*6,45,0 end;return 96-m*4,4,0
elseif d=='ulcer'then return y<1945 and 80 or 93,10,y<1930 and 6 or y<1945 and 3 or 1
elseif d=='tumor'then return P(A(50+(y-1930)*0.5-m*14),8,85),12,(y<1945 and 6 or 2)+m
elseif d=='sugar'then return 0,y<1923 and 35 or 95,0
else return 10,80,0 end
end
function n.find(f,d)for O,x in ipairs(f.ail or{})do if x.k==d then return x,O end end end
local function bo(x)return(x.h or 0)>z()end
function n.catch(f,d)f.ail=f.ail or{};if not n.find(f,d)then f.ail[#f.ail+1]={k=d,s=1};a.dirty=true end end
function n.treat(...)return(c.F[5031]or c.cold(5031,function()return bi,c,n,ay,e,D,a,j,i,bo,w,z end))(...)end
function n.price(d,m)return A(bi[d][4]*(0.7+m*0.3))end
function n.exam(...)return(c.F[5032]or c.cold(5032,function()return c,n,ay,e,a,j,z end))(...)end
local bw={leg={{'˜ZÒ+W'},7,2},arm={{'˜ZÒ+[«S'},6,2},head={{'˜'},2,2},burn={{'˙'},3,1},cut={{'–ìS[N+'},3,1},ribs={{'˜ZÒÕC¡N'},4,1},
}function n.hurt(f,d,aQ)local M=bw[d]if f.inj and f.inj.w>=M[2]then return end
f.inj={k=d,w=M[2]}f.health=w(8,f.health-8*M[3]);f.energy=w(5,f.energy-20)a.log(e('–¢'),D(M[1])..'. '..(aQ or''))return D(M[1])..'. '..(aQ or'')end
function n.heal(...)return(c.F[5033]or c.cold(5033,function()return c,n,ay,e,a,j,w end))(...)end
local function eI(f,ak)local aG
local b6=ak and ak.loadToday
local a7=(f.energy or 50)<30 and 1.6 or 1
local F=a.Jobs and a.Jobs.current
if b6 and b6>=2 and F and aF((b6==3 and 0.1 or 0.035)*a7*(a.Week.tempo=='hard'and 1.4 or 1)*(a.year<1950 and 1.2 or 0.8))then
if i(100)<=4 then return n.die('work',e('˜·dWC‡ÒU~AUsG˜@ &D~AZ.'))end
aG=n.hurt(f,({'arm','cut','burn','leg','ribs'})[i(5)],e('˜~ŸIo@G–¶^wJPj ')..a.dollars(F.weeklyPay)..'.')
f.cash=f.cash+F.weeklyPay
if a.Maim and i(100)<=(b6==3 and 7 or 4)then aG=a.Maim.give(f,f.inj and f.inj.k=='burn'and'eye'or f.inj and f.inj.k=='leg'and'leg'or'arm',e('˜·dÌ‡ÒU~AoÀ‘FsW.'))or aG end
end
local C,r=a.current(),j.city(a.hero)if(C==12 or C<=2)and a.heat(a.hero)<=2 and aF(0.03*a7*(S.age(f)>60 and 2.5 or 1))then
aG=n.hurt(f,i(2)==1 and'leg'or'arm',e('–ìYY¡FÊ˘FAD@Á.'))end
if not a.Street and r and not r.ghost and r.d and r.d.safe<=4 and aF(0.02*(5-r.d.safe)*(a.Goods and a.Goods.has('safe')and 0.5 or 1))then
if i(100)<=3 then return n.die('crime',e('–¢¡Õ*LFœC∆ÕG˜VRAOŒE≈R.'))end
local h=K(f.cash,10+E(f.cash*0.15));if h>120 then h=120 end
f.cash=f.cash-h
aG=n.hurt(f,i(2)==1 and'ribs'or'head',e('ıf ~AAqÛ')..a.dollars(h)..'.')
end
if aF(0.0006)then
local m=({{'–úYO[ﬁ~BzLœG¿XzLZ ÓÚ÷.'},{'˜ ÊAJ^Ÿ√*ÀÌﬁG–ú.'},{'–£ˆFJQF”XG˜Ÿ=AKZuHÍ~Aœ.'},{'¿IqÊÚ“Z NdFuh¡PEÙ'}})[i(4)]
return n.die('luck',D(m))end
return aG
end
function n.road(fl)local f=a.person
if not f or not f.alive or a.noEvents then return end
if aF(fl*0.012*(a.year<1960 and 1.3 or 1))then
if i(100)<=14 then n.die('crash',e('–úN[eFDÕ*«UG–ßfi‡ÒU~rIÂ16:40.'));return end
a.err=n.hurt(f,({'ribs','head','leg','arm'})[i(4)],e('–ê…h[EeÙ'))if a.Maim and i(100)<=7 then a.err=a.Maim.give(f,({'leg','lame','eye','arm'})[i(4)],e('–ê…h[EeÙ'))or a.err end
end
end
function n.ageRisk(f)local t=S.age(f)return t<50 and 0 or K(60,1.5*1.1^(t-55)*(1.7-(f.health or 80)/130))end
function n.risk(...)return(c.F[5034]or c.cold(5034,function()return bi,n,e,D,a,j,bo,K end))(...)end
local function bG(f,ak)if not f.alive then return end
if f.inj then f.energy=w(0,f.energy-5*bw[f.inj.k][3])end
for W,x in ipairs(f.ail or{})do if x.s>=2 and not bo(x)then f.energy=w(0,f.energy-(x.s==3 and 10 or 4))end end
if a.noEvents then return end
local m=eI(f,ak)if m and ak and not ak.stopReason then ak.stopReason=m end
end
local d6={'b_side','b_heart','b_gas','b_river','b_mush','b_dog','b_roof','b_bone'}
local function aD(f,ak)if not f.alive then return end
local function aG(m)a.log(e('–ó'),m);if ak and not ak.stopReason then ak.stopReason=m end end
local V=f.inj
if V then
if not V.c and(V.k=='cut'or V.k=='burn')and aF(a.year<1943 and 14 or 6)and(f.illness or 0)<2 then f.illness=2;aG(e('–†oœJ~fG¯Ï@PN.'))
elseif a.Maim and not V.c and V.k=='cut'and(f.illness or 0)>=2 and aF(a.year<1943 and 16 or 5)then aG(a.Maim.give(f,i(2)==1 and'arm'or'leg',e('–†ƒ qD~G–•«PJ .'))or'')end
V.w=V.w-1
if V.w<=0 then
f.inj=nil
if not V.c and(V.k=='leg'or V.k=='arm')and i(100)<=30 then
local h=V.k=='leg'and 2 or 3;f.stats[h]=w(1,f.stats[h]-1)aG(D(bw[V.k][1])..e(':^HŸIhœG')..S.statNames()[h]..' -1.')else aG(D(bw[V.k][1])..e(': .'))end
end
end
if aF(n.ageRisk(f)/52)then
return n.die(S.age(f)>=65 and'age'or'heart',S.age(f)>=65 and e('ıEF^œ*KDRG¯BDYC‡JÃW=T*.')or e('˜L˘C‡ÒU~ŸIoXFK=AwdE.'))
end
if a.noEvents then return end
for W,d in ipairs(eq)do if not n.find(f,d)and aF(n.yearly(f,d)/52)then n.catch(f,d)end end
for W,x in ipairs(f.ail or{})do
local M=bi[x.k]if bo(x)then
elseif x.s==3 then
f.health=w(5,f.health-1)if M[3]>0 and aF(M[3])then return n.die(x.k,e('–ëY’IÓB„CfFÿ@jd.'))end
elseif aF(x.k=='tumor'and 4 or 1.3)then
x.s=x.s+1;x.v=1
aG(D(M[1])..': '..D(M[2])..'. '..(x.s==3 and e('–≠tÏCfÿ[O.')or e('˜€MKÎQÃPN.')))end
end
if z()>=n.next and j.S(a.hero)then
local s=n.find(f,'heart')local a4={}for W,d in ipairs(d6)do if d=='b_side'and not n.seen[d]and i(4)==1 or d~='b_side'and(not n.seen[d]or z()-n.seen[d]>900)then a4[#a4+1]=d end end
local d=s and s.s>=2 and not bo(s)and i(3)==1 and'b_heart'or a4[1]and a4[i(#a4)]
if d=='b_heart'and not s and(S.age(f)<48 or i(3)>1)then d=nil end
if not d then n.next=z()+60 elseif I.push(d,{c=j.S(a.hero)})then n.seen[d]=z();n.next=z()+80+i(110)end
end
end
local function eS(t)local aa=t.c and ay.localClinicState(t.c);return aa=='open'end
local function e6(cP,cv,bq,cy,bf)return function(f,t)local h=type(cP)=='function'and cP(f,t)or cP
if i(100)<=h then n.die(cv,D(bq));return D(bq)end
return I.fx(f,type(cy)=='function'and cy(f,t)or cy,t)..(bf and' '..D(bf)or'')end
end
local function f6(d)return function(f)return n.hurt(f,d)or''end end
I.ext.hurt=function(f,q)return n.hurt(f,q)end
I.later('b_side b_heart b_gas b_river b_mush b_dog b_roof b_bone',110,function()return n,e,I,a,eS,i,e6,E,w end)local function aq(...)return(c.F[5035]or c.cold(5035,function()return bi,n,S,bw,e,ez,D,a,j,bo,K,z,A end))(...)end
c.reg('body',{reset=function()n.next,n.seen,n.msg=40,{},nil end,day_step=bG,week_end=aD,extra=function()return{n=n.next,l=n.seen,r=at}end,setExtra=function(g)n.next,n.seen,n.msg=g.n or z()+20,type(g.l)=='table'and g.l or{},nil;at=g.r or at end,
screens={body=aq},})
end
do
local a=c.V
local w,K,A,P=c.math.max,c.math.min,c.math.round,c.math.clamp
local e=a.L
local j,S,I=a.World,a.Hero,a.Scene
local i=I.dice
local function z()return a.elapsed or 0 end
local ae={next=12,seen={}}a.Days=ae
local function dY(h,b5,bB,fj,eP)
return function(f,t)local F=a.Jobs and a.Jobs.current
local q=h==0 and 3+S.craftLevel(f,F and F.craftId or 3)/12 or f.stats[h]local aB=i(11)<=q+1
local r=aB and fj or eP
return e(r[1],r[2])..' '..I.fx(f,aB and b5 or bB,t)end
end
I.ext.skl=function(f,q)local F=a.Jobs and a.Jobs.current;if F then S.gainCraft(f,F.craftId or 3,q);return e('¯ +')..q..'.'end end
I.ext.raise=function(f,q)local F=a.Jobs and a.Jobs.current
if F then F.basePay=(F.basePay or F.weeklyPay)+w(1,A(F.weeklyPay*q/100));F.weeklyPay=a.Jobs.effectivePay(f,F.basePay,F.craftId or 3);return e('–ñJUÒCLI')..a.dollars(F.weeklyPay)..e('PW=Rˆ.')end
end
I.ext.fine=function(f,q)local F=a.Jobs and a.Jobs.current;local h=K(f.cash,w(2,A((F and F.weeklyPay or 20)*q/100)));f.cash=f.cash-h;return e('ı ')..a.dollars(h)..'.'end
I.ext.bonus=function(f,q)local F=a.Jobs and a.Jobs.current;local h=w(2,A((F and F.weeklyPay or 20)*q/100));f.cash=f.cash+h;return e('¿ ')..a.dollars(h)..'.'end
I.ext.sack=function()if a.Jobs.current then a.Jobs.quit();return e('ıi’ N&G–óB&N&ÒdCqQ~.')end end
I.later('d_cow d_hail d_change d_queue d_press d_plan d_night d_hen d_dunce d_mother d_case d_rumor d_penny d_rider d_road d_salt d_wall d_wire d_bug d_sweep d_cut d_strike d_invent d_cat d_wallet d_lot d_photo d_noise d_old d_class',111,function()return e,I,a,i,w,dY end)local cs={[8]={'d_cow','d_hail'},[9]={'d_change','d_queue'},[12]={'d_night','d_hen'},[13]={'d_dunce','d_mother'},[14]={'d_case'},[15]={'d_rumor'},[11]={'d_penny'},
[19]={'d_rider','d_road'},[20]={'d_salt'},[21]={'d_wall'},[17]={'d_wire'},[18]={'d_wire'},[22]={'d_bug'},[10]={'d_sweep'},}for b=1,7 do cs[b]={'d_press','d_plan'}end
local eH={'d_cut','d_strike','d_invent'}local dh={'d_cat','d_wallet','d_lot','d_photo','d_noise','d_old','d_class'}
ae.STREET,ae.TRADE,ae.try=dh,cs,dY
local function fp(f,ak)local F=a.Jobs and a.Jobs.current
if not f.alive or a.noEvents or not F or(F.weeksWorked or 0)<8 or a.Trip and a.Trip.away()or(a.EduLaw.prisonDays or 0)>0 then return end
local dx=a.Civic.econState(j.Cities()[F.cid])
local aY=({decline=25,stagnant=12,stable=5,boom=2})[dx.id]or 5
if(F.tier or 1)>=3 then aY=aY*0.6 end
if i(10000)>aY*10 then return end
local h=F.weeklyPay
local m=e('ıf^N~]')..(F.employer or'')..e('ÔÛ=RÕ*N¡F')..a.dollars(h)..'.'
a.Jobs.quit();f.cash=f.cash+h;f.stress=K(100,(f.stress or 0)+10);ae.off={F.cid,z()+(({decline=42,stagnant=28})[dx.id]or 14)}m=m..e(' –•eC∆BÂeCq⁄FKË∆I„E”D[N&.')
a.log(e('–†'),m)if ak and not ak.stopReason then ak.stopReason=m end
end
function ae.shut(v)return ae.off and ae.off[1]==v and z()<ae.off[2]and ae.off[2]-z()or nil end
local function aD(f,ak)fp(f,ak)local v=j.S(a.hero)if not f.alive or z()<ae.next or not v or(a.EduLaw.prisonDays or 0)>0 or I.q[1]or a.Trip and a.Trip.away()then return end
local F=a.Jobs and a.Jobs.current
local bK={}local function aT(fQ,h,ff)for W,d in ipairs(fQ or{})do if(not ae.seen[d]or z()-ae.seen[d]>ff)and(not ae.fits or ae.fits(d))then for W=1,h do bK[#bK+1]=d end end end end
if F then aT(cs[F.craftId or 3],5,400);if(F.weeksWorked or 0)>=8 then aT(eH,1,900)end end
aT(dh,1,900)local d=bK[1]and bK[i(#bK)]if d and I.push(d,{c=v})then ae.seen[d]=z()end
ae.next=z()+9+i(14)end
c.reg('days',{reset=function()ae.next,ae.seen,ae.off=12,{},nil end,week_end=aD,extra=function()return{n=ae.next,s=ae.seen,o=ae.off}end,setExtra=function(g)ae.next,ae.seen,ae.off=g.n or 0,g.s or{},g.o end})
end
do
local a=c.V
local E,K,w,A,P,ai=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp,c.math.abs
local e=a.L
local j,S,I,af,az=a.World,a.Hero,a.Scene,a.Jobs,a.Transit
local i=I.dice
local function D(q)return e(q[1],q[2])end
local function z()return a.elapsed or 0 end
local J={cur=nil,km=0,n=0,best=0}a.Runs=J
local el={[32]='lorry',[33]='bus',[35]='train',[36]='train',[60]='plane'}local bs={[12]={'„dP^RFeAN'},[15]={'jPRA·√FtR—ÑÈWCÍT'},[17]={'REM’^V'},[18]={'REM’PX'},[24]={'”FACKÎ…ˆM«WB«'},[6]={'NpPDJ‘=AK'},[14]={'BNBRMXƒ e'}}
local en={call={'–òD«@M˘R'},lorry={'–ì'},bus={'¿fiU„Õ'},train={'˜‡Â˘R'},plane={'¿fiU„Õ'}}local c0={{''},{''},{''},{''},{''},{''},{''},{''}}
local b0={{''},{''},{''},{''},{'¡'}}local ar={NAME=b0,SLOW={1,1.1,1.15,1.3,1.2},ADD={0,4,6,8,11},FAST={1.4,2.3,2.7,2.9,3.8}}a.Sky=ar
function ar.make(dK)local ad,aE,H={},0,1
for O=1,#dK do
if aE==0 then
local r,T,fZ=a.heat(dK[O]),i(10),H
if T<=4 then H=1 elseif r<=-4 then H=T<=8 and 4 or T==9 and 5 or 3 elseif r<=2 then H=T<=7 and 5 or T<=9 and 4 or 3 else H=T<=8 and 2 or 3 end
if H==fZ and H>1 then H=1 end
aE=(H==1 and 2 or 1)+i(3)end
ad[O]=H;aE=aE-1
end
return ad
end
function ar.ahead(bS,O)local H,h=bS[O]or 1,0
while bS[O+h]==H do h=h+1 end
local dJ=bS[O+h]return D(b0[H])..e(', : ')..w(1,h)..(dJ and e(',  ')..D(b0[dJ])or e('FAEjE√˘'))end
function ar.paint(H,f3,bV)
if H==1 or a.dry then return end
local d=0
for y=f3+14,bV-16,H==3 and 22 or 40 do
d=d+1
for g=14+d*23%46,466,H==3 and 116 or 58 do
if H==2 then a.line(g,y,g-6,y+13)elseif H==3 then a.line(g,y,K(474,g+70),y)elseif H==4 then a.line(g-4,y,g+4,y);a.line(g,y-4,g,y+4)else a.line(g-5,y+3,g,y-4);a.line(g,y-4,g+5,y+3);a.line(g+5,y+3,g-5,y+3)end
end
end
end
function J.mode()local F=af.current;return F and(el[F.roleId]or bs[F.craftId]and(F.tier or 1)>=2 and'call')end
function J.away()return J.cur~=nil and J.cur.at~=nil and j.S(a.hero)==J.cur.to end
function J.grade()return 1+K(3,E(J.n/6))end
local function d1(...)return(c.F[5036]or c.cold(5036,function()return a,j,ai,w,A end))(...)end
J.ways=d1
local function fA(C)local dC=a.year>=1955;return C=='plane'and 0.14 or C=='train'and(dC and 0.3 or 0.42)or dC and 0.42 or 0.65 end
function J.offers(...)return(c.F[5037]or c.cold(5037,function()return c0,af,J,a,E,w,K,z,fA,A,d1 end))(...)end
local function b8(...)return(c.F[5038]or c.cold(5038,function()return a,j,E end))(...)end
local function cU(b)if b.q then b.sky=b.sky or ar.make(b.path);b.wx=b.sky[b.i]or 1;return end
local s=b.path[K(#b.path,E((b.i-0.5)*#b.path/b.n)+1)]local T=i(10)b.wx=T<=5 and 1 or a.heat(s)<=0 and 4 or T<=8 and 2 or 3
if b.m=='plane'then b.wind={i(5)-3,i(5)-3,i(5)-3}end
end
local function cS(b)if not b.q then return end
b.sky=ar.make(b.path)local bc,_=b.hrs*60/b.n,0
for O=1,b.n do _=_+bc*ar.SLOW[b.sky[O]]end
b.plan,b.t0,b.used=A(_*0.94+4),b.clock,0
end
function J.spare(b)local bc,_=b.hrs*60/b.n,0
for O=b.i,b.over and 0 or b.n do _=_+bc*ar.SLOW[b.sky[O]or 1]end
return A(b.plan-b.used-_)end
local function bp(b,r)b.late=b.late+r;b.used=b.used+r;b.clock=b.clock+r/60 end
J.lose=bp
function J.start(...)return(c.F[5039]or c.cold(5039,function()return c,af,e,J,a,j,P,i,K,z,A,cS,cU end))(...)end
local aH={call={{{'–ú‡^yG¯BZ LŒ DM=‹KÎ…VFC≈€ƒ.'},{{'–ï»HFCÈ‘ÎJ'},{t=10,l=-8,m=5},{'¯C€ƒ“G˝=^ À]È ÓWCÍ@.'}},{{'ı —ä'},{t=45,z=5},{'˙—ä’WhUJ &FtEsWC’~.'}}},
{{'–£ Y˘Pf ¡M¡^REAÈG˛VÃFf^ s-t·ˆ.'},{{'˜Î»'},{t=15,f=4,m=12},{'–•JG¯Dˇ*puhJ L’ fFAs ÏC≈J.'}},{{'¿'},{m=3},{'˙p~rFÿHzJ.'}}},
{{'¯BN~CBÎQRFAwBÂXƒ DeƒFÿ NÕA+…O.'},{{'–¢ﬁFCDYÓ'},{t=5},{'˜YÓWC«FWqs.'}},{{'˜”ﬂuD'},{t=15,m=6},{'¿D NÎJzeFKX‹Lˆ ˆU.'}}},
{{'¿˘B pd*”MK’Ô p≈€-tT.'},{{'¿'},{c=1,m=8},{'–≠tÓ G˙ JWB…‹ˇ¡WCJFÂSZ S∆Ù'}},{{'–ú∆BV'},{m=-3},{'˛poK&RB=.'}}},
},lorry={{{'–£ wiYŸ RU^ √G˛B&hMo… «^ LyZ.'},{{'ı '},{c=2,l=-6,m=8},{'‰Q~ YZ‹[Y◊NG˛BK”UJB+◊ƒˆ.'}},{{'¿'},{},{'˛Bˇ¡zYEDBÂLJÙ'}}},
{{'–¢@MV:PL¡Ëƒ◊G˝E[»ƒMy⁄.'},{{'¿L»«'},{t=25,z=4},{'–£RPR ·√Fto◊CŒE’Û~.'}},{{'–£ˆ'},{l=-18},{'¯CRÔLO* LI.'}}},
{{'ıL=AKeM˚–¢¡ˇ ¸G˜·Ê*—Ñ¡WBDCUV AKOFL’ .'},{{'¿ '},{t=-20,l=-8},{'˜’JG–õ JzÍ˘j.'}},{{'–ßL’‘eF‡ed'},{t=15,z=5},{'¿HÚEÒV«FK Xr@iD.'}}},
{{'‰ ·√*C«UG–• MK O‹K¡.'},{{'¿'},{t=35,z=6,f=4,m=8,k=1},{'ıœ¡ qRG¿yˆPiLI+VC€Ù'}},{{'¿ŸJﬂA'},{m=-4},{'˙‘J ˆZG˝wHRQRÿ~AVFd.'}}},
},bus={{{'˛ ‡ÒUCMRU^ pZG˜JÈ^&hMof.'},{{'¿'},{t=8,l=8,m=5},{'˝wJG–¢pMNR~AoyIw.'}},{{'‰ÊIÍ'},{l=-6},{'˙zJWB=ˆˇsG–¢pMÏCV.'}}},
{{'˝œCKM-B+]XZzVF«ZzdG–£CRMJÈWB.'},{{'¿LyﬂXdEL¡'},{l=8,z=2},{'–¢LIÈ w—ä ‡ÒUÁG–ìHCf.'}},{{'˜Î»˚=F≈¸'},{l=-12},{'˙ÿ&ÊÛAqÊÛE√d.'}}},
{{'–ñ@ˇ≈oqs^@C]H»^&FB+JŸIf.'},{{'˛ “*„O˘F≈E«'},{t=35,f=10,l=12,m=14},{'–£RG–úJË+ÛEZL «·FÿKZuL=J.'}},{{'–ò»NB=AfH'},{t=12,l=4,z=6},{'¯¡ÃPVL+G˜ÎJFth˘ €MÙ'}}},
{{'–úJÌ= ’ ~VBA’PHG˚–Ø ÌFo+V¸.'},{{'˝U’AA”=T'},{t=10,f=3,m=8},{'–ëË≈JG–óQE+p~.'}},{{'˜»Z'},{m=-3},{'˝ÕW~ ŒENIzZd.'}}},
},train={{{'¯BR e…G–ìÌ¡WC=~.'},{{'–¢'},{t=12,z=3},{'ıDÛz VNG˛eBTJB·“À‹◊.'}},{{'–ïˇ¡ ‹P DeÕ'},{l=-7,m=3},{'˛eB◊FwrÔPÈ-∆N≈J^.'}}},
{{'˜s—Ñp qÊFBEfjuIwX@G–¢R—ÑÈP CYT.'},{{'–ñ'},{t=25},{'–ßL’z…˘»ƒME”¡PDÕF&eE≈ÓEÂNrO.'}},{{'¿YAoO'},{t=8,r=12,z=8},{'¿HJG˜RO^JFK‘ ˇ¡À —Ñ◊.'}}},
{{'–ëBVÃ]-K VŒE…o‹q O˘.'},{{'˙DÒUT[AJﬂfZ'},{t=22,z=4,k=1},{'–ØO˘BANBÓ◊]uHXOSG¯EAB€Ù'}},{{'˝&ƒIEDÒ˘'},{l=-20,r=5},{'˝&ƒÚo¡ Y¡‹∆Z^UÙ'}}},
{{'¯BL’C QZzS:P —çZ‘’COFÈ qÓ „˘.'},{{'¿'},{t=6,m=12,f=3},{'˛„˘EL=ÛoXFo√LÙ'}},{{'¯ '},{m=-6},{'–ñO^¡WB=ˆˇ*AK¡WquZ.'}}},
},plane={{{'–õ÷*&p ƒ‹qJÃG˜RËfBK¡MO.'},{{'–£ﬂ‹L'},{t=15,z=6},{'–ú&pz¡WB∆Z^UCA“Z wNˇO.'}},{{'–¢ƒISÌ∆'},{r=10,fu=-8},{'˜RËDJBNC&N.'}}},
{{'¿fuHMKÎ»Í ŒEZG˚ıÈ &F Nd*Ê¸G˛Ê^e.'},{{'˜R»«'},{t=8,l=10,fu=-6,m=8},{'–ñ@BJBQLˆG¯CŒFÿh⁄d.'}},{{'˝L»À'},{l=-3},{'˙ JPs Êj‘.'}}},
{{'˜·[WB€*C÷&CFSVÃF s CNrOs.'},{{'–£ '},{fu=-7,z=3},{'ıÌÁƒG–òÚKÎJŸ.'}},{{'¿H√ﬂK O'},{r=8,t=-4},{'¿H“G¯BDC‡JfIXo˘@.'}}},
{{'–†DuL=¡]KM++O[qÊ… ÒFL’ f^M„E˘.'},{{'¿hﬂAV'},{t=-15,fu=-12,z=5},{'–£RABy⁄IƒME˘.'}},{{'–òAEhN'},{z=12,k=2},{'¿hp^K~FiÛ„DZ.'}}},
},}J.EV=aH
J.EV=aH
local eF={call={{'˜RAÂIEŸÔ·ˇ~BIE@A–úOD.'},{'–ìTRI&J~ÃG–¢LIEf +ˆMqNÙ'},{'˛YyED~E ◊ˇG¯fŸ XY~ De.'}},
lorry={{'¿HYG‰fË€C«D+FÿLT.'},{'–ØBÓBFs ÏBwˇJ.'},{'‰yFNÍƒEAKD~EHdG–ì«^ —çWCf@.'}},
bus={{'˛YyED~G¿fÊPÚﬁ»UV.'},{'–†’Á*pG–êœË ˘jA”JByIJÈ.'},{'–†Qp qÁRG–ñRˆˇ NÛÁ⁄.'}},
train={{'˛Y¡BqUJG¿ŸÛyZFK“.'},{'–†…ƒE˘ÀÔePÈ LI+VFtÈPe.'},{'ıVËoG¿~~A*h.'}},
plane={{'ı+[G–ß*KÃFi€Ù'},{'–õ¡WBHG–úoDJBRCAYJÙ'},{'–ëY·SG¿fÊ^«~r.'}},
}local function cz(...)return(c.F[5040]or c.cold(5040,function()return S,af,J,a,P,i,w end))(...)end
function J.crash(b)local f=a.person
b.load=w(0,b.load-35);b.late=b.late+50;b.used=b.used+50
if i(100)<=(b.m=='plane'and 12 or 5)then
a.Body.die('crash',b.m=='plane'and e('¿Ÿ=FtqrJ ND]˚ı sˆG˛N…¸.')or e('˝EeB‡JŸIsdG–ì«zU’Ú«Ù'))
J.cur=nil;return
end
b.msg=(b.msg or'')..' '..(a.Body.hurt(f,({'ribs','arm','head','cut'})[i(4)],e('–ê…hP Ù'))or'')end
function J.risk(...)return(c.F[5041]or c.cold(5041,function()return S,af,ar,a,P,w,A,b8 end))(...)end
function J.here(b)if not b.q then return b8(b).town end
local s=b.path[b.i];local r=s and s>=1 and s<=a.totalHex and j.S(s)return r and r~=b.h and r~=b.to and not j.Cities()[r].ghost and r or nil
end
function J.minutes(b,d)local bc=b.hrs*60/b.n
if b.q then return bc*({1.3,1,0.74})[d]*ar.SLOW[b.wx or 1]*(b.m=='train'and b.st<15 and 1.4 or 1)end
if b.m=='plane'then return A(bc*(1-b.wind[d]*0.1))end
return A(bc*({1.25,1,0.8})[d]*(b.m=='train'and b.st<15 and 1.4 or 1))end
function J.go(...)return(c.F[5042]or c.cold(5042,function()return c,aH,e,J,D,eF,a,j,P,i,bp,w,K,A,b8,cU end))(...)end
function J.halt(...)return(c.F[5043]or c.cold(5043,function()return c,e,J,a,P,i,cz,w,K end))(...)end
function J.fill()local b=J.cur
if not J.here(b)then a.err=e('–ë@ ∆I„EÂeﬁG˝’CE“Œ.');return false end
if b.fuel>92 then a.err=e('–ë‹·‘È.');return false end
if a.person.cash<2 then a.err=e('¯ $2.');return false end
return c.tx(function()a.person.cash=a.person.cash-2;b.fuel=100;cz(b,{t=8});b.msg=e('¿YÕ*G‰NˇuH¡ DEA”~FSÌjF&ÀB÷.');return true end)
end
function J.onward()local b=J.cur
if not b or not b.q or b.ev or b.fin then return false end
local bh=b.wx
for W=1,80 do
if not J.go(b.sp or 2)then break end
if J.cur~=b or b.broken or b.at or b.ev or b.fin or b.over or b.msg or b.wx~=bh or b.z>=60 or b.fuel<20 or b.m=='train'and a.year<1956 and b.st<25 or J.here(b)then break end
a.pause(1)end
return true
end
function J.answer(d)local b=J.cur
local x=b and b.ev and aH[b.m][b.ev]if not x then return false end
return c.tx(function()b.ev=nil;b.msg=D(x[d+1][3]);cz(b,x[d+1][2]);return true end)end
function J.brake(...)return(c.F[5044]or c.cold(5044,function()return c,e,J,a,P,i,bp,w,K,A end))(...)end
function J.land(...)return(c.F[5045]or c.cold(5045,function()return c,e,J,a,i,w,K end))(...)end
function J.arrive(...)return(c.F[5046]or c.cold(5046,function()return S,af,e,en,J,D,az,a,j,P,E,w,K,z,A end))(...)end
function J.home(...)return(c.F[5047]or c.cold(5047,function()return c,e,J,a,i,w,cS,cU end))(...)end
function J.locked()return J.cur~=nil and not J.cur.at end
local function fJ(...)return(c.F[5048]or c.cold(5048,function()return ar,a,j,E,w,K end))(...)end
local function cA(g,y,cH,q)
a.text(g,y,cH,150,15);a.box(g+136,y+2,84,12);if q>0 then a.ink(g+138,y+4,E(80*K(100,q)/100),8)end
end
local function eT(b)local s=E(b.clock)%24;local C=E(b.clock*60)%60;return(s<10 and'0'or'')..s..':'..(C<10 and'0'or'')..C end
local ey={{'–¢'},{'˙'},{'–ë'}}
local eg={{'¯'},{'ı '},{'¯ '}}local cq={{' '},{'P‡S'},{' ˆ'},{' '}}local function aq(...)return(c.F[5049]or c.cold(5049,function()return c,bs,c0,aH,eg,af,e,J,cq,ey,ar,D,a,j,b0,ai,eT,E,cA,bp,w,A,fJ,b8 end))(...)end
a.Rules.add('run',{'–†'},
{'˝U∆AƒzEeB˘R*A^HÀÔP=¡CSˆ VÀ S.'},{'¯BS*VC÷LTCXG¿XBoL¡:P ƒˆ‘ŸWÈFÂYY¡‹Ò^Fj^Ë√V[S+œG˚‰f¸‘Î…VFVCÚ^HÀ wÕ XZG˚˙DÒUS¸^O DJ‡FÂeC∆IqNSFw @ fHG˜ZJr]OCjA~AQTCDL.'},
{'¿QBqrMMHËAM€FÂSZPCU’“G˙KﬁOCoBfB—ä= KA¡.'})c.reg('runs',{reset=function()J.cur,J.km,J.n,J.best,J.last,J.day,J.rest=nil,0,0,0,nil,nil,0 end,
extra=function()return{c=J.cur,km=J.km,n=J.n,b=J.best,r=J.rest}end,setExtra=function(g)J.cur,J.km,J.n,J.best,J.rest=g.c,g.km or 0,g.n or 0,g.b or 0,g.r or 0;local b=J.cur;if b and b.q and not b.plan then b.late=0;b.sky=nil;cS(b);b.i=1 end end,day_step=function()local b=J.cur;if b and b.at and(not af.current or af.current.cid~=b.h or af.current.leaveUntil and z()>af.current.leaveUntil)then J.cur=nil;a.Items.onHexEnter(a.hero)end end,
deal_cards=function(al)if J.cur then al[#al+1]={e('–†:PLƒÃP e ')..j.title(j.Cities()[J.cur.h]),a.go('run')}elseif J.mode()and j.S(a.hero)==af.current.cid then if J.mode()~='call'then al[#al+1]={e('ı  '),a.go('run')}elseif z()>=(J.rest or 0)and#J.offers()>0 then al[#al+1]={e('ıf M^R'),a.go('run')}end end
end,screens={run=aq},})
end
do
local a=c.V
local E,K,w,A,P,ai=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp,c.math.abs
local e=a.L
local j,S,I,af=a.World,a.Hero,a.Scene,a.Jobs
local i=I.dice
local function D(q)return e(q[1],q[2])end
local function z()return a.elapsed or 0 end
local u={cur=nil,next=10,last=-9,n=0,three=0,log={}}a.Hands=u
local c_={'lathe','lathe','lathe','lathe','lathe','lathe','lathe','field','till','field','ledger','dx','ledger','truth','truth','ledger','pipes','pipes','lathe','order','lathe','pipes','order','truth','tune','seek'}
local df={[96]='till',[98]='till',[99]='quiz',[100]='quiz',[106]='order',[112]='quiz',[16]='quiz',[80]='quiz',[81]='quiz',[84]='order',[87]='quiz',[92]='seek',[61]='seek',[62]='seek',[63]='seek',[82]='dx',[86]='tune',[90]='ledger',[77]='quiz',[14]='cut',[15]='cut',[13]='dx',[54]='scale',[55]='scale',[56]='scale',[42]='pipes',[64]='pipes',[50]='order',[34]='pipes',[53]='truth',[65]='order',[57]='ledger'}
u.BY,u.ROLE=c_,df
function u.kind(F)return F and(df[F.roleId]or c_[F.craftId or 3])end
function u.pick(...)return(c.F[5050]or c.cold(5050,function()return u,a,i end))(...)end
local function a5()local F=af.current;local h=S.craftLevel(a.person,F and F.craftId or 3);return h<30 and 1 or h<60 and 2 or 3 end
local k={}u.G=k
local function X(...)return(c.F[5051]or c.cold(5051,function()return k,u,S,af,e,D,a,i,w,K,z,A end))(...)end
local function f7(g,y,T,L)for d=-T,T,2 do local H=E(L(d));if H>0 then a.ink(g-H,y+d,H*2+1,2)end end end
local function aj(fe)return function()c.tx(function()fe(u.cur);return true end)end end
u.finish,u.act=X,aj
local ex={{{''},{''},{'  ˘'}},{{'36,6','98.6'},{'37,5','99.5'},{'39,4','103'}},{{''},{'„ÿN…'},{'„ÿK √'}},
{{' '},{''},{'JERq'}},{{''},{''},{' ¡'}},{{'∆ SP'},{'hÓPL'},{' '}},
}local bv={{{'¿'},1,2,1,1,2,1},{{'ıŸJOC¡Á'},2,3,1,2,1,1},{{'–ê'},1,3,1,2,3,1},{{'–ê˘'},1,2,2,2,1,1},{{'˙'},1,2,3,1,1,2},{{'–ú'},3,1,1,3,1,3},{{'–Ø '},1,1,3,3,1,3},{{'–ë„dCL˘'},3,1,1,1,1,1},{{'¿'},1,1,1,1,1,1},{{'–ë'},2,2,1,2,2,1},
}u.ILL=bv
k.dx={name={'¿h¡ „d'}}function k.dx.new(b,Y)b.ill,b.seen,b.max,b.who=i(#bv),{},Y==1 and 4 or 3,i(900)local ax,bU={b.ill},{[b.ill]=true}while#ax<5 do local d=i(#bv);if not bU[d]then bU[d]=true;ax[#ax+1]=d end end
table.sort(ax);b.o=ax
end
local function eM(b)local y=72
for W,O in ipairs(b.o)do
local m=''for d=1,6 do local h=bv[O][d+1];if h>1 then m=m..(m~=''and', 'or'')..D(ex[d][h])end end
a.bold(16,y,D(bv[O][1]),448,20)y=a.wrap(m==''and e('¡ ‡JdCWp')or m,y+26,444,21,3)+12
end
a.btn(8,622,464,60,e('˛ '),aj(function()b.book=nil end))end
local c2={{''},{''},{''},{''},{''},{'˘'}}k.scale={name={'–õSDEE˘'}}
function k.scale.new(b,Y)b.w=Y==1 and{1,3,9}or{1,3,9,27}b.need,b.drug,b.i,b.l,b.r,b.miss={},{},1,{},{},0
for d=1,3 do b.need[d]=1+i(Y==1 and 12 or 39);b.drug[d]=(i(2)+(d-1)*2-1)%#c2+1 end
for d=1,#b.w do b.l[d],b.r[d]=false,false end
end
u.DRUG=c2
k.pipes={name={'˜'}}local cf,cg={0,1,0,-1},{-1,0,1,0}local function dR(C,h)for W=1,h do C=((C<<1)&15)|(C>>3)end;return C end
function k.pipes.new(...)return(c.F[5052]or c.cold(5052,function()return cf,cg,ai,i,E,dR end))(...)end
function k.pipes.lit(b)local H,s,a6,V,d=b.w,b.h,{},{},1
if b.m[1]&8~=0 then V[1]=1;a6[1]=true end
while d<=#V do
local O=V[d];d=d+1
for M=1,4 do if b.m[O]&(1<<(M-1))~=0 then
local g,y=(O-1)%H+cf[M],E((O-1)/H)+cg[M];local F=1+g+y*H
if g>=0 and g<H and y>=0 and y<s and not a6[F]and b.m[F]&(1<<((M+1)%4))~=0 then a6[F]=true;V[#V+1]=F end
end end
end
return a6,a6[H*s]and b.m[H*s]&2~=0
end
function k.pipes.draw(...)return(c.F[5053]or c.cold(5053,function()return k,e,a,aj,X,E,K,dR end))(...)end
k.lathe={name={'–¢+[VJ'}}local eD={{{'–®'},{'–†'},{'–®'}},{{'–ë„CdO˘'},{'¯˘'},{'–õ'}},{{'˙HÕ*’˘'},{'–ßDU*’˘'},{'–®—Ñ'}},{{'–¢'},{'–†'},{'–®'}}}
local ew={1,2,3,4,3,3,3,[19]=3,[21]=4}function k.lathe.new(b,Y)b.over,b.size,b.n,b.max,b.a=26+i(22),40+i(50),0,9-Y,a5()end
function k.lathe.draw(...)return(c.F[5054]or c.cold(5054,function()return af,e,ew,D,eD,a,aj,i,X,E,w end))(...)end
local cd={1,5,10,25,50,100,200}local cZ={{'˝jB^w√'},{'–úJ^ qr√'},{'–ú'},{'˜·hFT '},{'–£˘'}}
k.till={name={'˙L=I S'}}local function e8(h)local d=0;for O=#cd,1,-1 do d=d+h//cd[O];h=h%cd[O]end;return d end
local function fu(h)return'$'..h//100 ..'.'..(h%100<10 and'0'or'')..h%100 end
function k.till.new(b,Y)b.i,b.q,b.put,b.bad,b.more=1,{},{},0,0;for d=1,3 do local bP=Y==1 and i(38)*5 or i(380);b.q[d]={bP,bP<=100 and(i(2)==1 and 100 or 200)or bP<=200 and 200 or 500,i(#cZ)}end end
u.BUYER=cZ
function u.change(b,_,h)local V=b.q[b.i];local cM=V[2]-V[1]if _~=cM then b.bad=b.bad+1;b.note=e('¿H*KÀQR]SF+EÓE')..fu(cM)..'.'else b.more=b.more+h-e8(cM);b.note=e('¿H*KÀQRIUY@.')end
b.put={};b.i=b.i+1
if b.i>3 then b.i=3;X(b.bad==0 and(b.more<=1 and 3 or 2)or b.bad==1 and 1 or 0,b.bad==0 and e('˙L=IND◊G˜wËﬁCKOf.')or e('˜TÛ∆FH√Fs Z.'))end
end
local ek={{'–ëˇ'},{'˛'},{'–ë'},{'–£'},{'–ì'},{'˛'},{'¿'},{'–ß'},{'˛'}}local ev={{'–¢'},{'¿'},{'¿˘'},{'˝—ç'},{'˜'},{'¿'},{'–ë'},{'˜¡'},{'˛˘'}}
k.order={name={'ı¡uEKÀ'}}function k.order.new(b,Y)b.s,b.put={},{};local bU={};while#b.s<3+Y do local d=i(9);if not bU[d]then bU[d]=true;b.s[#b.s+1]=d end end end
function k.order.draw(...)return(c.F[5055]or c.cold(5055,function()return af,e,ek,ev,D,a,aj,X,E end))(...)end
local eG={{'¿'},{'˜'},{'–®—Ñ¡'},{'–®'}}k.truth={name={'¿'}}local function dX(b,a8)local h=0;for d=1,4 do local m=b.s[d];local q;if m[1]==1 then q=a8==m[2]elseif m[1]==2 then q=a8~=m[2]else q=a8==m[2]or a8==m[3]end;if q then h=h+1 end end;return h end
u.truths=dX
function k.truth.new(...)return(c.F[5056]or c.cold(5056,function()return i,dX end))(...)end
local cm={{''},{' '},{'KHD*V'},{'»N÷'}}
function k.truth.draw(...)return(c.F[5057]or c.cold(5057,function()return e,cm,D,a,eG,aj,X end))(...)end
k.field={name={'˙OuHXZ'}}function k.field.new(...)return(c.F[5058]or c.cold(5058,function()return cf,cg,a,i,E end))(...)end
function u.pass(...)return(c.F[5059]or c.cold(5059,function()return e,a,ai,X,E end))(...)end
k.seek={name={'¿'}}function k.seek.new(b,Y)b.w=5+(Y>1 and 1 or 0);b.x,b.y,b.t,b.left,b.n=i(b.w),i(b.w),{},6-E(Y/3),0 end
function u.dig(b,t,G)local M=ai(t-b.x)+ai(G-b.y);b.t[t*10+G]=M;b.n=b.n+1;b.left=b.left-1
if M==0 then X(b.n<=3 and 3 or b.left>=1 and 2 or 1,e('ıMdG–õJEAYJFSPŒﬁ.'))elseif b.left<=0 then X(0,e('ıLG–ò»+EÓEjFCiw=J.'))end
end
function u.gig(d,o)if u.cur and not u.cur.stars then a.err=e('˜+JBq√TC+QÙ');a.screen='hands';return false end
local b={k=d,gig=o,day=z(),z=3}u.cur=b;k[d].new(b,o.lv or 1);a.screen='hands'return true
end
function u.start(d)
local F=af.current
d=d or u.pick(F)if not d or u.cur and not u.cur.stars then return false end
local b={k=d,z=3}u.cur=b;k[d].new(b,a5());u.last=z();u.next=z()+14+i(14)a.screen='hands'return true
end
function u.ready()local F=af.current;return F and u.kind(F)and j.S(a.hero)==F.cid and z()-u.last>=7 end
function u.take()if u.cur and not u.cur.stars then a.screen='hands';return true end
if not u.ready()then a.err=e('–¢«dCREﬁˆMNPW=RˆG˜=ˆˇCL’z]')..w(1,7-(z()-u.last))..'.';return false end
if a.person.energy<20 then a.err=e('–†A≈ˆÃ:WÏÿ20 XHD.');return false end
return c.tx(function()a.person.energy=a.person.energy-8;return u.start()end)end
local function aq(...)return(c.F[5060]or c.cold(5060,function()return k,u,af,e,I,D,a,j,aj,eM,X end))(...)end
u.drawing=aq
I.later('hand_call',112,function()return u,e,I end)
local bs={tune={'–ßL’ f NFB&i‡~A„E€G–úÊÙ'},quiz={'–®∆LE‡*DMzÍFA SEœ¡ UFCV.'},seek={'–£DÌ„F@IeÁG–ò»+E Z.'},
cut={'¿h’Ú„dG–•« XFA—çt÷.'},dx={'–ë„d^MÂ√hpCe*fFAOt≈KOVFt O.'},scale={'–†˘MÕFSIÂ&F„d*¡.'},
pipes={'–ì-tNÊFKZB’^VBAXG˜sB∆Fÿo*D O.'},lathe={'¯ÏoXoVJFÿ€+G‰&UË€CX+.'},till={'˛f qYRFBL=IV.'},
ledger={'¯BDYCA“DFAÂSZ €-t≈·G˙»+EEL.'},order={'–ßfuFCUpMNFqr»√ﬁ.'},truth={'–ßVÍEUpMNdFAC&M∆ÕA◊j.'},field={'¯EwA¡zEs&iA≈R»“O U.'}}
local dj={tune={'¿XP ZWfD…ˆM RXˆG¿AÍd.'},quiz={'˝œC €*NAKOrÔf UMo…FNQ.'},seek={'ıWXÀ‘D~AK DÔB—Ñj~[j RFs @·ÕWZL.'},
cut={'–ßRU^ HDˆ DMK ZÔiŒEqJG˙uh¡ Ê‹NFKÎQ.'},dx={'–ë*„d*JPfWB“˘CAA qJ EAD.'},scale={'˜·«SF&e*KP‘HFLIM^Ÿ=ÀF&BAQ.'},
pipes={'–ñ~˘iZFCiKOÚVF+Û… @s NG˙WCSV.'},lathe={'ıPˇIh’ÚwNdG¯CZJf]”ÃMpˆ ·Àˆ F^+.'},till={'˝jB^w√WBfFw^ÎQ:^ŸIE˘@·FAoLyTJB….'},
ledger={'–†[rJBÀ A[A≈+◊G–†p wR[AKJPj «À.'},order={'–ì‡AE‘uLyÎ…ˆM€MLG˜ S NZPPW¡PCHDZ.'},truth={'–¢&F√EiNJFhJ &ÊÀG˚–ìˆG˜f¸.'},field={'¯B… N&uhÛ&VI^Ÿ=ŒEN+G˜€ÚYFKZ‘”~Af‘Î»ˇ¡ N.'}}
I.later('hand_thanks hand_claim',113,function()return I end)u.CALL,u.THANKS=bs,dj
local function aD(f)
for d=#u.log,1,-1 do local x=u.log[d]if z()>=x.d and f.alive and not a.noEvents and not I.q[1]and(x.s==3 or af.current)then table.remove(u.log,d);I.push(x.s==3 and'hand_thanks'or'hand_claim',{n=D(dj[x.k])});break end
end
local F=af.current
if not(u.cur and u.cur.gig)and(not F or u.cur and z()-u.last>13)then u.cur=nil end
if not f.alive or a.noEvents or not F or z()<u.next or I.q[1]or not u.ready()or(F.weeksWorked or 0)<1 or(f.illness or 0)>1 or a.Trip and a.Trip.away()or u.cur then return end
local d=u.pick(F)if d and I.push('hand_call',{k=d,n=D(bs[d])})then u.next=z()+A((28+i(21))*K(3,1+u.n/15))end
end
c.reg('hands',{reset=function()u.cur,u.next,u.last,u.n,u.three,u.back,u.log,u.kept=nil,10,-9,0,0,nil,{},nil end,week_end=aD,extra=function()return{c=u.cur,n=u.next,l=u.last,k=u.n,t=u.three,g=u.log,kp=u.kept}end,setExtra=function(g)u.kept=g.kp;u.cur,u.next,u.last,u.n,u.three,u.log=g.c,g.n or z()+5,g.l or-9,g.k or 0,g.t or 0,g.g or{};local b=u.cur;if b and not b.stars and b.z~=3 and k[b.k]then local o=b.gig;u.cur={k=b.k,gig=o,day=b.day or z(),z=3};k[b.k].new(u.cur,o and o.lv or 1)end end,
deal_cards=function(al)if u.cur and not u.cur.stars then al[#al+1]={e('‰√T]')..D(k[u.cur.k].name),a.go('hands')}elseif u.ready()then al[#al+1]={e('ı⁄I«dCREoN&'),u.take}end end,
screens={hands=aq},})
end
do
local a=c.V
local E,K,w,A,P=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local e,am=a.L,a.roll
local j,aM,aN,S,I,aO=a.World,a.Civic,a.Know,a.Hero,a.Scene,a.Social
local Q={askDay={},seen={},known={},gift={},ask=nil,line=nil,said=nil,last={}}
a.Talk=Q
local i=I.dice
local function D(q)return e(q[1],q[2])end
local function bI(h)return tostring(h or''):match('^%S+')or''end
local function z()return a.elapsed or 0 end
local ck={winter=function(g)return g.m==12 or g.m<=2 end,summer=function(g)return g.m>=6 and g.m<=8 end,autumn=function(g)return g.m>=9 and g.m<=11 end,spring=function(g)return g.m>=3 and g.m<=5 end,
cold=function(g)return g.heat<=-8 end,hot=function(g)return g.heat>=30 end,evening=function(g)return(a.hour or 8)>=18 end,morning=function(g)return(a.hour or 8)<11 end,job=function(g)return g.job end,idle=function(g)return not g.job end,boss=function(g)return a.Biz and a.Biz.firms and#a.Biz.firms>0 end,mayor=function(g)return a.Politics and a.Politics.mayorCid==g.npc.cid end,
ill=function(g)return(g.p.illness or 0)>0 end,tired=function(g)return g.p.energy<30 end,rich=function(g)return g.p.cash>=800 end,poor=function(g)return g.p.cash<12 end,family=function()return a.Family and a.Family.p end,kids=function()return a.Family and#a.Family.kids>0 end,alone=function()return not(a.Family and a.Family.p)end,
plant=function(g)return g.t.now>0 end,small=function(g)return g.t.class==1 end,large=function(g)return g.t.class>=3 end,crisis=function(g)return g.eco<0.95 end,boom=function(g)return g.eco>1.05 end,old=function(g)return g.npc.age>=50 end,young=function(g)return g.npc.age<32 end,friend=function(g)return g.npc.trust>=55 end,new=function(g)return g.npc.trust<15 end,warm=function(g)return g.npc.trust>=30 end,
jail=function(g)return S.trait(g.p,'record')end,elder=function(g)return S.age(g.p)>=55 end,modern=function()return a.year>=1990 end,past=function()return a.year<1960 end,colleague=function(g)return g.npc.slot<=2 and g.job end,}local c6={{{'˚{h}? ¯. ı  {c}  ˘ ˆ ,  ˆ ¸.'},'new'},
{{'˚ıiER ~A·? –ïÚ·FtTyFD[Wf „E«ˆÃ¸.'},'new'},{{'˛…VFÿ«À‘ﬁ¡M≈N:^+JB÷NV.'},'new'},
{{'˚¯C∆ÕFE&SPdG¯Aﬁÿi”“¸.'},'new'},{{'˚–ê, {h}! –¢    . ¯ , ¸.'},'warm'},
{{'˚{h}, ! –ß    ¸.'},'friend'},{{'–òÛ «√*AI≈… ”s .'},'friend'},
{{'˚˜, {h}. –ú  . ˜     ¸.'},'friend'},{{'˚˙⁄I! –¢E∆I[{N|Nﬁ}G¿HDE·PJŸ¸.'},'warm'},
{{'˚˝wÊ*@G–ï“F√dFOt≈S wNd¸.'}},{{'˚ıUsPG–úƒ€*NC[{Ó|Ó◊} {q⁄|q⁄}Fƒ€*KC¸.'}},
{{'˚¿h…yG–≠€MD‘A≈SVÃ¸.'}},{{'˚–óNDFNDG˛Ì? –¢„Ee√F @[w=¸.'}},{{'˚‰Ê…CÍFET! ˝HBÕCC+]+ˆMC˘@¸.'},'cold'},
{{'˚–ñ√G–¢@IoˇAq⁄B ∆AN¸.'},'hot'},{{'˚–†ÿ÷G–ìe ˇ¡uTpVÃFtT¸.'},'morning'},{{'˚ıLzwÊG˝@IÓz“ÕFﬁ…CŒE≈”»Rj¸.'},'evening'},
{{'˚ıi=ÕG–õTyFTyFAD‘ZuH«F≈wy¸.'},'ill'},{{'˚¯Bf “˘BVG˛B÷^J? ıLB≈TVÃ¸.'},'tired'},
{{'˚–ìŸK —ç‘JUJG–ú≈D»~A·^¡?¸'},'mayor'},{{'˚˙F+JDœ! ıAˆAUp⁄FtiXTCA¡^TVG¯f‘TJ?¸'},'boss'},
{{'˚¯C÷E N&? ıVG–ìeWC’zÁFÀBRUËDT¸.'},'idle'},{{'˚˜@B√~fFBP¡ ˇ¡ ÔF—çtA∆I«¸.'},'colleague'},
{{'˚˛ÌJ? –úAÂ—çZPNDC—äRAG¯ŒF÷HÚD¸.'},'kids'},{{'˚˜Œ ¡MV*@G˜pEK¡MwNd¸.'},'winter'},
{{'˚ıy+G–ò-K^ŒB÷ÚCQiA-tJ¸.'},'spring'},}local b_={work={{{'˚{r}:  ,   . ¿    {|},  {|}¸.'}},
{{'˚–•e*D«@MDMKUiDLÔpˆ‘Uƒ ˇMˆ ¸.'},nil,2},{{'˚¯JO^ÎJ]"˜R*Sz^"G–Ø {RJ|RJ}G–¢LIÈ  Sz[ˆ¸.'}},
{{'˚ızRC◊dC≈TG˜MWf „Ew=¸.'},nil,2},{{'˚–†&B≈YF—çtÍdÔYÌ&IdB&V¸.'}},
{{'˚˜,   ("{p}")  ˆ. –ò  :    ,     ¸.'},'plant'},{{'˚–†Z@ﬁ˘PyM„CzZUG¿HÍ@][{J|J} WBy¸.'},'idle'},
{{'˚–ë’ N&iRCŒEH:PCFBi”DEXV¸.'},'idle'},{{'˚–¢ihWCOG–£D*RUzR N&zBNq]EAqU¸.'},'boss'},
{{'˚–úDLW ⁄IXME¡jG–ó+TFu⁄O˘C€-t¸.'},'colleague'},{{'˚ı^Ÿ=^@CKK~Ft@CDJG¿w=TRIƒ D¸.'},'colleague'},
{{'˚ı hrzLQ[B∆FSÌBK«@G–¢¡MFﬁˆMDˇCoXdW¸.'},'crisis'},{{'˚˜f qÎU D„√Ft&Î»h⁄dG–ñJF—çt@Y¸.'},'boom'},
{{'˚–£TyFKËQ⁄G¿&Z T[eFBQM¡ NÿZFtV¸.'},'old'},{{'˚–Ø  {¡|}   {w},   . ¯   ˆ ¸.'},'young'},
{{'˚–¢h˘» zRG–†AKM¡FYUBÏC„E◊d]CÁ¸.'},'old'},{{'¿Î… YIANÎ… ¡ N—Ñˆ.'},nil,3},
{{'˚˝RˆG¿YVÃG–ßtMNÎQ¸.'},nil,4},},town={{{'˚–ú—ç {m} wˇ ‡ﬂ“˘G–£“˘iMÏC“œF’W¸.'}},
{{'˚{c} eW„]¡IoÊFoœJCRˆMe¸.'},'small'},{{'˚ı „Z eCCQG–Ø X+i{K¡|K◊} =@dF@[hÚBj⁄O¸.'},'large'},
{{'˚‰X MÂ∆G¿VAwRrIALÚos¸.'},'plant'},{{'˚–£WfP¡ ∆]YFÒ[AKFt…¸.'}},
{{'˚–õËuˇAw… ∆d:P X+U¸.'}},{{'˚–†ÒCMÓEY&G–¢LI“˘B–ëY&+G–†TCJ˘¸.'},'old'},
{{'˚ı NCU[ÍG˜·N^hRFAÓEdFt÷XM=U„Õ¸.'},nil,6},{{'˚–ïÚ&TCK⁄I{c}FKDCHP L=ABZG–¢„E≈K¸.'}},
{{'˚–ì {w}? –ë . ˛ ,  , ˆ ¸.'}},{{'˚ı ◊S S*y˘z«*hœG–•eCNNˆMzy⁄Z rF‡JdCMz‡DZ¸.'}},
{{'˚˜fP¡zeVG˝CyQÕCUViDÛ“¸.'},'crisis'},{{'˚–ìe ND¡ÔLB{q~Ã|q~f}uEeCZ*A{p~Ã|p~f}¸.'},'boom'},
{{'˚¯CÂw ŸKƒ —ç«Fÿ—Ñ+I ŒEZBVM„Eœ¸.'},'mayor'},{{'˚–õVZ MeG–ó*€CeFÿ—çt+EV¸.'},'summer'},
{{'˚¿EŸ@AWfzCe]N·[A·FE&ePC’MÂwX¸.'},'autumn'},{{'˚¯ŒEeG–¢¸G–≠tÓB“+[.'},nil,4},
{{'–†r oJ—ÑVC◊ eﬁFAKUoZUWB¡ "œMM~B[¡S".'},nil,3},},gossip={{{'˚{o}, ,   - . –õ ,  ¸.'}},
{{'˚{o} {|}  . ˜ . –Ø {|}  {|}¸.'},'warm'},{{'˚–£ —çB{m}WU[G¯BSÁC@FN»RU√FK—çZ^N…ˆM¸.'}},
{{'˚–êSIAOWCNUh…ˆG˜ ‘  XdEHipÁFBz«EA¸.'}},{{'˚{o}     {w}. –¢. –õˆ  ,  ¸.'}},
{{'˚˜ePRuhOG˙ÿK”~EqÀTG–¢LIK⁄F¡ —çthO¸.'}},{{'˚–£TRO˘BA”JBHG˜Ÿ=AÁƒrIiANFyÚiJ¸.'}},
{{'˚–Ø^V@WCˆˆG¿—çZ^CX N‹OQRd¸.'},nil,6},{{'˚¿JÈ + ¡FÿYTG–Ø {+ˆ|+ˆ} @FQERˆ¸.'},nil,3},
{{'˚–ìUp⁄FiA@G–Ø {ÎJ|ÎJ}FtNG¯C◊XT¸.'},'rich'},{{'˚¿Ef XMFtRG–Ø &V{~|~}]tRF€M+R[AXT¸.'},'jail'},
{{'˚˜pE⁄I÷pG˛ÒQUPÿED &S‹qd*ˆAzV¸.'}},{{'˚{o} {|} ,   . –¢ —ç   ˆ¸.'},'small'},
{{'˚¯BqXC=‡]B=BNÁG–óQEzpBLIR¡Õ*qp¸.'},'plant'},},complain={{{'˚¿OˆG–ú≈ÓPAq&G¯VFKTFœA[&[i+ˆ¸.'}},
{{'˜VF≈L…G¿X √˘ YBKX j^.'},nil,4},{{'˚–≠tOŒÔM‘q”Z X ÓEÏFBiA€Bw=J¸.'},'old'},
{{'˚˝LTyG–•ÏCK=ROËˇ¡ OŒE≈hJFB ÏC„ELT¸.'}},{{'˚–ó+VFtKV? ıQ[AOZ OŒE≈Î»A¸.'},'tired'},
{{'˚˝@AhG˙AˆMFt’ OWC◊ AKDeO¸.'},'poor'},{{'˚ıMLIi∆ÕG¿h’CWf J⁄FœAJˆÃ¸.'}},
{{'ıiJUJrI…˘»ƒG¿&Zz…˘»ƒMJUJrIjG¯.'},nil,3},{{'˚˜· ŒG¯CNFBzRZF√BqI”ÍT¸.'}},
{{'˚–õTÃWFB≈NÎQG–†fÎ»VF√BKNTy¸.'},'ill'},},praise={{{'˚˝BƒPf¸FBj{|}‘N eO.'}},
{{'˚¿Nﬁ? ¿UpTCA¡WJO¸.'}},{{'˚˜fG–ú≈·√E≈Up~A ‘FSÌ[{÷J|÷J}  ’ hS¸.'}},
{{'˛NVFH ÀFKOVFH U.'}},{{'˚ıi—çts UpTC~A^ŒX[L÷{|}?¸ ¯EdFth⁄d.'}},
{{'˚–†ASÌ«Á¸G¯EKÎ…  ÏC w De.'},nil,2},{{'˚¯√˘-tRU^ ◊j!¸'},nil,5},{{'˚–Ø {qKˆ|qKˆ}G–£ @[·Á^U Ì∆Fo QV¸.'}},
},}local bW={work={{'˚˝…C≈EN&G–Ø M¡ „Et{&Ã|&f}¸.'},{'–ó… ·ÌqNTRdFt…VCw.'}},town={{'˚–ìe SÌeÔiiˇ¡uEKX^”~¸.'},{'˚–ßtMwÏQ? ˙ÿ∆F&T¸.'}},
gossip={{'˚–Ø Eˆ BdWCUpˆG–òPjWCUVˆ:^oHS¸.'},{'˜&hM·Ft÷PK+VCHdCR.'}},
complain={{'˚˙F≈+G–Ø^ˆB{h¡|h◊}PyRTÃFB≈oKAE…sWDHOˆ¸.'},{'˚ıC·Ì¸G–†Up qÊÃFSÌ◊Ëow=.'}},
praise={{'˚–ßtjWÏd?¸ ¿JBRJB„EÏÙ'},{'¿hˇh…VÃ]˚ıPLBtCjCUp~A¸.'}},life={{'˚–†ÿj ·√CQG–ò‘d]≈KN¸.'},{'˚–†X~{Ã|f}FN&ˆG¿XHdDA^œ¸.'}},
}local c8={{'ıiNÎÛEÏSF&p*O fiA‡JÃ^ “OPs@s.'},{'ıiNÎJFSÌIKJB^WBÀLBA÷JBU¡.'},
{'ıiwN~A—çNF&p*&Ê… ‡WO˘jAW.'},{'ıiNÎÛEÊSF &eEÊBHBÓDFsPÛŸ=.'},
{'ıiNÎJFSPNuHrJ „Z‘√FBK√*ÎJ[q⁄.'},{'ıiNÎÛEOSF&p*—ç√Z~WBSP “S.'},
{'ıiNÎJFSzBzUp~rIE˘@CAwB‡JrIU„Õ.'},{'ıiNÎÛEDeF&p*N^◊ ·ÌFtŒE÷yÚ∆CEDZ.'},
{'ıiNÎJFSWUwN˘ &J ∆IjU«G˜jU Ó DCE…Oˆ.'},{'ıiNÎÛEJLF&p^TJ U˘‹Ì«W¡W=‡.'},
{'ıiNÎÛEKdF&p^~ √DˆWB÷HDFA“@M÷HWCﬁ.'},{'ıiNÎJFS‘’ KJWBAAh¡ €ÿENrOˆ.'},
}local c9={{'˜¡[E¡‹”MKpﬂ^Ÿ=.'},{'–• ·FtoÀ≈ﬁ ÊS.'},{'˚‰! –ìCSNﬁ? ¯P&FqÓ{|}G˝…*ˇ¡ N¸.'},{'–•SVG˙M·√ERUË—çtU˘.'},{'˜¡[L’ ƒFQEs RZ.'},
}local dg={{'–¢+G˜dFSÌ^Ÿ=*ÁM.'},{'˚–ê‘Z?¸ ¿&ZWCÓG–≠tAÓ √˘.'},{'˚–ó+ˆG–ú≈—çt= NÎJG˙ €C≈R¸.'},{'ı“EV[KUd*“˘.'},{'˚–£ @[·z[L¸G¯RUE÷.'},
}local da={{{'˚{–†X~Ã|–†X~f} [FBÒG˝JCz*A≈{ÓJ|ÓJ}FAOŒF«p ∆]WBp¸.'},
{'˚–Ø   {w}. {¿|¿}  ˆ,   ¸.'},{'˚¯f  QLAÓEsHG–ú@[ÛV @sFKË≈ﬁˆ¸.'},
{'˚˙˘ &RFwi[{DJ|DJ} SZG–£^Ÿ=*ÓÚ«C◊Õ¸.'}},{{'˚ı YX‡A{LJ|LJ} YG–£VRAFHCXdG–¢&FF€CZŸ=¸.'},{'˚{˜wNˆ|˜wNˆ}uU˘G¯Cy] @[∆IJS¸.'},
{'˚¿Eœy@ WBÀG–†B@[+ A≈œTÃ¸.'},{'˚{¿ˆ|¿ˆ}P pÔ‘=s FE”CLœ¸.'}},
{{'˚˙+i{|◊} »BpG–ë~ ÂSÒFsXÒP «G–ò‘¡zG˝E‘WC+ˆF{«|«} [~A{Õ|+}¸.'},
{'˚–ë  @[«FXY~z@Œ‹”JG˝@ŒWCJ√G–ñJ√FtÈzVFtJ√¸.'},{'˚˙ X iRAXƒ G˜ ‘ [{…ˆ|…ˆ} FÿJ¸.'},
{'˚–Ø {pR|pR}F{€ƒ|€ƒ◊}‹X N {÷DJ|÷DJ}WBwNOG˜wNOCDN¸.'}},{{'˚–ïDI{RU|RU}F&e [E‘uurG¯C&NˆG¿LÌDJ e¸.'},{'˚–ëNM≈NUh… Ed*⁄IVG–ò-B∆O˘G–õ∆O˘BﬁÿO◊¸.'},
{'˚{–ëˆ|–ëˆ} [Xd]t¡ ÏCÓFB[{”J|”J}¸.'},{'˚ıN^ÎJ LÃG–Ø {LŒ|LŒ}]Ws „C≈¸.'}},
{{'˚–•^G¯„FwiAÛAOt≈TJ¸.'},{'˚{˙◊…ˆ|˙◊…ˆ}WBZ PXG¯√@EoÊ˘G¿Ÿ‘ËoÊ˘¸.'},
{'˚–ïÚtEd^TÃF&Bœ¡? ˙FNﬁFÏCNJuE¸.'},{'˚˜S Sz«][{D“|D“…}G–¢„EFBt◊⁄¸.'}},
}local cr={0,18,32,46,60}local a_={{{'˚˜STC∆d]@A~AK√?¸'},{{{'˝@G¿√*[€BÀˆ'},3,{'˚¿√WC”ﬁˆG–óQEﬁˆMK€d¸.'},nil,'56','1'},{{'¿'},4,{'˚–ò [·Ì{J|J}G¿&ZuHBÊ¸.'},{stress=-4},'14'},{{'–ê ?'},4,{'˚–Ø? –ú@[wÿ≈N…ˆ¸G–ò NÎ… EL.'},nil,'3'}}},
{{'˚{o} ¡   ˆ:  . ˜?¸'},{{{'˜◊yFA≈K='},4,{'–ßL’W=RˆzCAMuhÔjuL=ˆM˘.'},{satiety=4,mood=3},'15'},{{'˜+JBKTCp'},5,{'˜TVG–ë=VG–ë◊XT.'},{craft={11,1}},'24'},{{'˜u¡NA≈…y'},1,{'˚–ì«Dÿi¡G¯FVFAd¸.'},nil,'4','15'}}},
{{'˚˙YTCÈ? ıLƒF√B√T[G–òÚ√B√T[È¸.'},{{{'–ë'},7,{'–óÈMÍƒ[L’ AFFs Ó.'},nil,'12'},{{'˝…C”œ'},6,{'¿HÚwFQEUp~.'},{energy=-4,mood=5},'35'},{{'–ú≈jZWÏ@'},-2,{'˚˜N=“œ¸G–£XMKzINEA e.'},nil,'4'}}},
{{'˚˛‘-…sF{m} ∆Õ*—ç?¸'},{{{'–ß∆ÕF+„Eˆ KYV'},5,{'˜¡[A…VÃ.'},nil,'56'},{{'ıpVFSP'},2,{'˚–¢! ˜@iWf €ÁFBAYD¸.'},{stress=2},'3','4'},{{'–Ø EKTC≈Upˆ'},2,{'˚–£dG˜ÀdFÿd¸.'},nil,'24'}}},
{{'˚–£ @[“O*~ ÂQG¿yB«D+Fÿ—Ñ e¸.'},{{{'–ò!'},7,{'¿◊Ûw:PWuyF{È|+}W ˘@j.'},{mood=8,energy=-6,stress=-5},'15'},{{'–Ø ÓP —Ñ ANzZ'},5,{'–¢‹RJG–§J + —ÑV˘.'},{satiety=12,mood=5},'35'},{{'¯ ˆˆ '},0,{'˚–ò ÈPfFF€¸.'}}}},
{{'˚˜  HﬂY‹KAÂ˘G–ßts^ÎQ?¸'},{{{'¿DITÃF˘ OÀB≈@VÃ'},6,{'–ßL’ y˘^  qﬁAFAyIZ + H.'},nil,'14'},{{'¿DIK”VF«A'},4,{'{˙|˙+} q…VÃ]˚ıMA&˘ *·ÌUp~G¿NﬁFÈ JÃ¸.'},nil,'2'},{{'¯ ¡ '},-3,{'˚ıLdG–Ø‹NJ{|}WCER¸.'}}}},
{{'˚–Ø MDA{+rJ|+rJ}G–ßVCDHÁG¿H∆?¸'},{{{'–ß!'},6,{'–†—ÑBÓBX+Fÿr@.'},{mood=4},'1345'},{{'–õCﬁCKTQF[◊j'},4,{'¿L^f D]OŒE≈NwNFÿNœ.'},nil,'4'},{{'–¢„E≈D'},-4,{'–õD^◊…VÃPVÍEArq +Œﬁ.'},nil,'2','15'}}},
{{'˚¿&L{|} √R¡ÔWC+X~? ˛h÷Fz√¸.'},{{{'¿ZIKrQ'},8,{'˛R¡ÌJP O˘G¿sF≈wÏﬁVÃ.'},{energy=-6},'126'},{{'˝»$2WB'},8,{'–ëL¡FN Aqr… YWBD@Ù'},{cash=-2},'1'},{{'¯C+X~'},1,{'˚˜z√FUpˆG–úVFÈ^j ¡¸.'}}}},
{{'˚ıMSTFqsPP¡ —çtRV? ıD¡FTFTV¸.'},{{{'–•Fwi€-t‡JŸ'},6,{'˝YEYTG˚–•e*&VG–Ø {N|N}¸.'},{mood=3},'124'},{{'¿'},4,{'˚ı&! –ò^L˘C·Ì¸.'},nil,'26'},{{'˜  ˆ'},5,{'˝JCVC∆G–õŒC≈DJFÿDJEyRÙ'},{stress=-6},'35'}}},
{{'˚¿ZVCÈ∆AS—Ñ? ˙ J@ÁG¯Be —ç·CDÒ „¸.'},{{{'¯¡'},9,{'–®S—ÑzÈy“G–õ∆O˘BKDNJBpJd.'},{energy=-14,mood=3},'25'},{{'¯¡ «ËB$3'},6,{'–ì«‘ S—Ñ Xd*«√*AK&RWBf w.'},{cash=-3},'6'},{{'˜oYT'},-2,{'˚–£ S—ÑB€¸G¯y¡MX{|}.'}}}},
{{'˚¿NﬁFtiˇVCQˆW∆? –òÚOG–ìe^KT¸.'},{{{'–òˇ ˆ '},5,{'‰Bw —çZ + [“˘G–¢AAÏCwRr.'},{mood=2},'16'},{{'–ú≈A·Ìe'},4,{'˚ıC·ÌUp⁄G–ê‘Z‘ÀˆMpˆ À¸.'},nil,'4'},{{'–≠ti=◊V?'},3,{'˛VF¡ÃFUBSV.'},{mood=5},'35','4'}},'alone'},
{{'˚ıP=I+JOG¿¡WCU∆?¸'},{{{'¯C”ﬁˆ'},6,{'˚‰KO¸G–òuNBqK+V.'},nil,'124'},{{'˜” J@ÁFLz^'},5,{'˜¡ÃFAK-“˘iLIKpV.'},{mood=3},'356'},{{'ıiEqQ? ¿Uh'},7,{'–†UpPRzRÕÔiJFC ˆ*¡.'},{stress=3},'26'}},'boss'},
{{'˚–ïÚÓPiDÛ—çHF ŒEÓWJ?¸'},{{{'˜ —Ñ'},5,{'˚–¢sÿWfF—çt÷PLdG–ìYŸ *∆¸.'},{fame=1},'126'},{{'˜^]K iqQ'},4,{'˚–•&I€-t∆d!¸'},{mood=3},'35'},{{'¯  '},3,{'˚ıM·ÁCAƒÕG–ñJFO√B≈◊ˆÃ¸.'},nil,'4'}}},
{{'˚ıNARMHﬂÀTF@BRMHﬂNG˛EQ?¸'},{{{'ı'},4,{'˚–Ø {Ã|f}Fti·^SV¸G–ìfMH.'},{craft={12,1}},'2'},{{'–ñ@]o“'},5,{'˚–ò H¸F◊V[{È|+}.'},nil,'135'},{{'˙FEL='},4,{'¿E¡Õ eFE¡Õ^sG˜Ds.'},nil,'6'}}},
{{'˚˜NsP Á? ¯BLyG–òLy]KY◊N¸.'},{{{'–òNsPL¡'},3,{'¿[BfG˙CDeiw—ä~A[K=TR.'},{mood=5,energy=-3},'246'},{{'¿'},6,{'¿w=B·ÌeFtjWJ…ˆMˆ.'},{satiety=5},'135'},{{'–ØP qÕC≈Nˆ'},1,{'˚–®Á? –êqÕ?¸ ˙ˆ[ﬁCÁ.'}}}},
{{'˚–ìUp⁄F YX+[ÔiHBqf“?¸'},{{{'‰fF‘RTÃ'},8,{'ıH Pf @CH‹„C«.'},{cash=-2},'12'},{{'–êœI≈j¡ƒ'},2,{'˚–êœI ÏCL¡¸G˝¡MBK@.'},{mood=3},'35'},{{'–£  '},2,{'˚¿hTC&B“È¸.'}}},'autumn'},
{{'˚–Ø {~|~} YTÃG‰NG–òÚ+»ŒQG–ßtDN?¸'},{{{'¯C„yI’ qf'},5,{'˜T qfG‰f^&hMÂ&VG–†@EŒQ.'},nil,'24'},{{'–£„yFIX+'},4,{'–ßL’W=Rˆ {È|+}WBZ C∆Fÿ pPZ.'},nil,'15'},{{'–ëŒ»∆?'},7,{'˝wÛESOG˙Nÿ“.'},{energy=-8,health=1,satiety=6},'35'}}},
{{'˚–£ﬁF„E≈V¸.'},{{{'–£ﬂy⁄'},6,{'˚ıiÏfÕ*˘G‰XTCˇ¸.'},nil,'1356'},{{'˜Î»SÌ∆'},2,{'˚–£J¸G–¢sLQBÂZQCﬁ oN.'},nil,'24'},{{'–ØP —çZWCNNˆ'},3,{'˚–£Õ*&VÔF+TF@Q¸.'}}}},
{{'˚–ßtÓP^fÚ pˇŒEZ?¸'},{{{'–õˆFKZzÀ@'},5,{'˚¿N~dG–Ø i{f|f◊}P@CAˆ I{JR|JR}¸.'},nil,'126'},{{'˙'},5,{'˝ yILG¿HˇV[qœ.'},{mood=2},'45'},{{'˝'},2,{'˚–êPMA∆Õ*RU¸.'},nil,'6','1'}}},
{{'˚ıi≈LBhOrÔi”ﬁÛ≈ŒEC&¸.'},{{{'–ò ¡?'},5,{'˚˝eG–Ø {pUJÃ|pUJf}zEBA≈{÷JÃ|÷Jf}¸.'},{mood=4},'356'},{{'¿'},4,{'˚¯ŒG˛M‡J[UY@¸.'},nil,'14'},{{'˜iz@j'},3,{'˚˛ ?¸'},nil,'2'}}},
{{'˚–Ø^J{|}FjWRŒ√ÔTC«zY◊HF&ﬁTC√ﬁ-O¸.'},{{{'ı⁄IAK◊XT'},2,{'˚–¢„EjCWCUpT¸.'},{cash=3,mood=2}},{{'˙ÎQÃ'},6,{'˚–ìpG–¢B&IK¸G–ò DM·RÀ.'},{satiety=25},'24'},{{'˙ˆ'},7,{'ıiLYYAH…G˝Y◊i∆ÕÙ'},{cash=3,energy=-12},'2'}},'poor'},
{{'˚˝VAN…ˆF&ÀBL[@G–ßt÷^œ UpT?¸'},{{{'–ò '},4,{'˚–Ø €G˙A≈Í⁄]BN&VFB@ŒWV¸.'},nil,'2'},{{'–ò '},5,{'˚{‰|‰}G–¢LOC @[∆F”˘@UWV¸.'},nil,'14'},{{'˙M=A–úeq'},5,{'˚–êWJAM√?¸'},{mood=4},'35'}},'kids'},
}local db={work={2,3,2,2,1,2},town={2,1,3,1,2,3},life={3,2,3,0,2,2},joke={2,1,2,1,3,2},gossip={1,0,3,0,2,3},complain={3,2,2,2,0,1},advice={2,3,2,2,1,3},praise={2,1,2,0,3,1},}Q.LIKE=db
local eE={{'work',{'˙ '}},{'town',{'˙ '}},{'life',{'–†f”ﬂEO'}},{'joke',{'¿'}},
{'gossip',{'–ßtUpMˆ?'}},{'complain',{'¿JUQÃ'}},{'advice',{'˜”ﬂUV'}},{'praise',{'˜Î»h⁄d'}}}local em={{'Âesz'},{'SÌwd'},{'¡'},{'  '}}
local function aV(ac)return ac.cid..':'..ac.name end
function Q.temper(ac)return ac.tr or 1 end
function Q.moodOf(ac)local T=am(ac.cid*31+#ac.name*7+ac.slot,z()+77,10);return T<=3 and 1 or T<=7 and 2 or T<=8 and 3 or 4 end
local function ct(ac)local r=j.Cities()[ac.cid]
local x=aM.econState and aM.econState(r)return{npc=ac,p=a.person,t=r,m=a.current(),heat=a.heat(a.hero),job=a.Jobs and a.Jobs.current,eco=x and x.mult or 1}end
local function bN(r)local dq,M=nil,1e9
local g,y=j.xy(r.cells[1])for O,ax in ipairs(j.Cities())do
if ax~=r and not ax.ghost and ax.cells[1]then local t,G=j.xy(ax.cells[1]);local V=math.abs(t-g)+math.abs(G-y)+am(O,z()+3,4);if V<M then dq,M=ax,V end end
end
return dq
end
function Q.fill(...)return(c.F[5061]or c.cold(5061,function()return aM,S,e,I,aO,D,Q,a,j,i,bI,bN end))(...)end
local function cQ(...)return(c.F[5062]or c.cold(5062,function()return ck,Q,ct,i end))(...)end
Q.pick=cQ
function Q.advice(...)return(c.F[5063]or c.cold(5063,function()return aM,ck,aN,e,Q,a,j,ct,bN,z,am,A end))(...)end
function Q.open(ac)ac.tr=ac.tr or 1
aO.selectedNpc=ac
Q.ask,Q.said,Q.list=nil,nil,nil
Q.line=cQ(c6,ac,ac.tr)a.err=nil;a.screen='talk_npc'end
aO.openTalk=Q.open
c.mods.social.openTalk=Q.open
local function e7(f,fv,fU)f.mood=P((f.mood or 60)+fv,0,100);f.stress=P((f.stress or 0)+fU,0,100)end
local function bp(ac,h)local b=aN.addContact(ac.name,ac.role,ac.cid,0);b.trust=P((b.trust or 14)-h,0,100)end
function Q.say(...)return(c.F[5064]or c.cold(5064,function()return bW,c8,aN,e,c9,da,db,b_,dg,cr,aO,Q,a,i,e7,bI,aV,bp,w,z,cQ,am,A end))(...)end
function Q.question(ac,h)local g,ag=ct(ac),{}for O,V in ipairs(a_)do
if not V[3]or ck[V[3]](g)then local cO;for W,m in ipairs(Q.seen)do cO=cO or m==100000+O end;if not cO then ag[#ag+1]=O end end
end
if h==nil and#ag==0 then return end
local O=h or ag[i(#ag)]Q.seen[#Q.seen+1]=100000+O
if#Q.seen>60 then table.remove(Q.seen,1)end
Q.ask=O;Q.askText=Q.fill(a_[O][1],ac)end
Q.questions=#a_
function Q.answer(...)return(c.F[5065]or c.cold(5065,function()return a_,c,aN,e,I,Q,a,P end))(...)end
local function fq(...)return(c.F[5066]or c.cold(5066,function()return S,e,aO,Q,a,w,z end))(...)end
local function fs(...)return(c.F[5067]or c.cold(5067,function()return aN,e,aO,Q,a,j,P,z end))(...)end
local function fk(ac)local f=a.person
if z()-(aO.helpedDay[ac.name]or-99)<14 then a.err=e('–≠€M«W=ÿj‘G¿XTC«W=R.');return end
c.tx(function()aO.helpedDay[ac.name]=z();f.hasRec=true
if f.cash<15 then f.cash=f.cash+12 end
a.log(e('˝'),ac.name..e(']ﬁoZ@ﬁ˘.'))Q.said=nil;Q.line=e('˚˝[«B≈J√G–ójYˆ^U√¸G–†Z@ﬁ˘[Pf.')
end)end
function Q.give(...)return(c.F[5068]or c.cold(5068,function()return c,aN,e,Q,a,P,E,aV,K,z,A end))(...)end
local function aq(...)return(c.F[5069]or c.cold(5069,function()return a_,e,em,aO,D,eE,Q,a,P,E,fk,aV,fq,fs,w,K end))(...)end
local de={{{'˚{h},   ˆ , —ç  :  ${a}. ˝  ˆ ˆ,     . ı   ¸.'},
{'¿h¡WˆF¡MÀG˚–óÓÔCNG${a}FA^UBRUG˙j L’zC=RF≈j¸.'},{'˚˛eBqYRFBoWf p~˘BANLG¯BVL+Bƒÿ${a}FL’zC=RANTˆ¸.'}},
{{'˚–•PD~ sXÒWB∆O˘G–ßsXÒWCJVÃFBWCG¯Ï@ J ${a}WBC=R¸.'},
{'˚–õZzLMAD«@F’ O [”DERUP —ÑG${a}FA÷ÀˆG¿pÃ?¸'}},{{'˚¯ˆ^—äJBÊÔuZ^]MÂeG˙PXdFVC«AA${a}WBœ¸.'},
{'˚¿INJ~fFVAMÂG˛ ∆F“o∆Fƒi«AA${a}WB«¸.'}},{{'˚–¢¡ˇBL’VÔˇ*AœqFAS*pÌ"‡edF—çtj⁄"G¯Ïi«AA${a}WBRŒ¸.'},
{'˚˛~uOdG˝¡œFKZ tV¡*—ç·G${a}WBsAAXÀ «SFAKI∆?¸'}},{{'˚‰B^o—çj@FB @^@G¿‡IB@? –¢L⁄IC${a}F≈+¸.'},
{'˚–ú@[KÛVRsWB…FBDL UpT]"–ñOyIPŸy@"G¿XOF? –≠t${a} œ¸.'}},{},}function Q.request(cR,du)
local ag=de[cR.tpl or 0]if not ag or#ag==0 then return du end
local d=(#cR.name+(aO.lastReqDay or 0))%(#ag+1)if d==0 then return du end
local m=D(ag[d]):gsub('{h}',bI(a.person.name)):gsub('{a}',tostring(cR.amt))return I.say({m,m},{})end
Q.pools={HELLO=c6,SAY=b_,BAD=bW,JOKE=c8,LAUGH=c9,SILENCE=dg,LIFE=da,ASK=a_,REQ=de}
local function bQ()Q.askDay={};Q.seen,Q.known,Q.gift,Q.last,Q.ask,Q.line,Q.said,Q.list={},{},{},{},nil,nil,nil,nil end
c.reg('talk',{reset=bQ,week_end=function()for d,M in pairs(Q.gift)do if z()-M>30 then Q.gift[d]=nil end end;Q.askDay={}end,
extra=function()return{s=Q.seen,k=Q.known,g=Q.gift}end,setExtra=function(g)bQ();Q.seen,Q.known,Q.gift=g.s or{},g.k or{},g.g or{}end,screens={talk_npc=aq},})
end
do
local a=c.V
local E,K,w,A,P=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local e,am=a.L,a.roll
local j,aM,aN,S,I,ab,bk=a.World,a.Civic,a.Know,a.Hero,a.Scene,a.Items,a.Store
local U={w={},sold={},line=nil}
a.Goods=U
local i=I.dice
local function D(q)return e(q[1],q[2])end
local function z()return a.elapsed or 0 end
local function cK()return a.year*12+a.current()end
local ao=ab.catalog()local bu=#ao+1
local co={{{'¿HA ÊS'},0.4,0.5,1,0,1,1,95,{'˜ +24. –ò  ˆ'},{k='now',fx={satiety=24,mood=3},risk={9,{health=-5,energy=-10},{'¯ËÓBDCfG–ñœM”.'}}}},
{{'˛¡ '},0.7,0.8,2,0,1,1,55,{'˜ +38,  :  -3'},{k='now',sea=true,fx={satiety=38,energy=-3,mood=2}}},{{'–ê'},1.0,1.4,4,1870,1,2,45,{'–ó +2,  +4. ¯  '},{k='now',south=true,g=1,like='136',fx={health=2,mood=4,satiety=8}}},
{{'˛—Ñ  ¡'},0.2,0.3,3,0,1,2,70,{'–ë +16,  +5'},{k='now',g=1,like='2456',fx={energy=16,stress=5}}},{{'–¢ '},0.1,0.2,2,0,1,1,70,{'¯Li-9FOM^È]XHDI-3'},{k='now',g=1,like='14',fx={stress=-9,energy=-3}}},
{{'˛eË√—ÑV'},0.4,0.8,4,1860,1,2,75,{'˝ . –ò :  +7'},{k='now',g=1,like='1356',fx={mood=7,satiety=8},risk={12,{health=-2,stress=4},{'–óWKO EÙ'}}}},
{{'–ú¡  '},0.9,0.7,4,0,1,1,50,{'–ó +3,  +10. –• '},{k='now',g=1,like='1246',fx={health=3,satiety=10}}},{{'–ë '},1.2,1.0,5,0,1,2,65,{'¯ -12,  +8,  -2'},{k='now',g=1,like='1356',fx={stress=-12,mood=8,health=-2,energy=-6}}},
{{'˛SWDS'},0.8,0.7,3,0,1,1,70,{'¯Li-20FeC-4G–£H Dd'},{k='now',g=1,like='25',fx={stress=-20,mood=6,health=-4,energy=-14},risk={18,{cash=-3,fame=0,mood=-8},{'¯E≈+ŸIiA$3.'}}}},
{{'–¢‹«S'},0.2,0.3,3,0,1,1,80,{'¯Li-10FeC-3'},{k='now',g=1,like='26',fx={stress=-10,health=-3}}},{{'˛ '},1.6,3.0,14,0,2,1,70,{'¿Z ŒCo15%G¿LˆW=Rˆ '},{k='keep',on='feet',n=45,start={stress=4,energy=-4},made={11}}},
{{'–¢¡ ¡'},0.5,1.2,6,0,2,1,60,{'–ó*CYVG–õVZ M’zR'},{k='keep',on='under',n=30,made={8,9,28,29}}},{{'–ú '},0.3,4.0,9,0,2,2,55,{'˙ +10%. –ï¡  '},{k='keep',on='head',n=40,g=1,like='56',charm=10,lose={5,{'ıVLuhL~P ‹¡PW.'}},made={9}}},
{{'–®¡ '},0.1,0.2,8,0,2,2,45,{'˙ +6%,  '},{k='keep',on='neck',n=50,g=1,like='1356',charm=6,made={28,9}}},{{'–ó'},0.6,1.5,4,0,2,1,75,{'¯Li-1PW=RˆG–õˆM‡QÃP ‡'},{k='keep',n=50,wk={stress=-1},lose={8,{'–óÈM‡JÃP Ï*hG–ï j Ù'}}}},
{{'–ë '},0.1,0.8,3,0,2,1,55,{'ı   +4  ˆ'},{k='keep',on='head',n=24,hot=true,wk={energy=4},zone=3}},{{'˝A~AXYÈ'},0.2,0.2,7,1860,2,2,60,{'˙ +12%, 10 . –ßˆ  '},{k='keep',n=10,g=1,like='1356',charm=12}},
{{'–ëT@ÕWp'},0.3,0.4,5,0,2,1,65,{'˜ +2. –ò '},{k='keep',n=35,job=2,bad={8,{health=-1,mood=-2},{'¿p’JrFKË~A÷VIÙ'}}}},
{{'–ì'},1.8,8.0,16,0,3,2,45,{'¯ +3  ˆ,  . ˜ '},{k='keep',music=true,n=200,wk={mood=3,stress=-2},bad={10,{stress=5},{'˜Ÿ=AKDÛÂ·G¿&ZWCÂ·.'}},made={24}}},
{{'–ì—Ñ'},7.0,20.0,34,1898,3,2,45,{'˝:  +4,  $0.5'},{k='keep',n=250,home=true,wk={mood=4,stress=-2,cash=-0.5}},1965},{{'–†¡'},5.0,14.0,30,1926,3,1,55,{'˝:  +3. ¯:  +1'},{k='keep',n=250,home=true,wk={mood=3,stress=1},made={7,2}}},
{{'–¢'},14.0,60.0,85,1951,3,2,60,{'˝:  +5,  -3'},{k='keep',n=300,home=true,wk={mood=5,energy=-3}}},{{'–®+[S'},9.0,25.0,38,1870,3,1,50,{'˝Z]$2.5PW=RˆFXHDI-4'},{k='keep',n=260,home=true,wk={cash=2.5,energy=-4},craft={2,12},made={8,28}}},
{{'–®'},0.8,1.5,6,0,3,1,55,{'¯Li-2PW=RˆG¿HÊ»wd'},{k='keep',n=150,g=1,like='246',wk={stress=-2},bad={10,{mood=-3},{'–úM^sIXU M¡ËŸ=.'}},made={24}}},
{{'–§'},1.1,1.6,32,1895,3,2,40,{'˜:  +2, $1  ˆ, ¡'},{k='keep',n=180,wk={mood=2,cash=1},craft={23,5},lose={1,{'–§&NMJÔp‘JP SFÿS Ó PN.'}}}},
{{'¿'},2.0,5.0,8,1893,3,1,65,{'˝Z]=BCo$1PW=RˆG–ë…VFV'},{k='keep',n=120,home=true,wk={cash=1},bad={3,{health=-7,stress=8},{'¿hPƒG–ëHI&ND¡.'}},made={16,15}},1975},
{{'–§  '},3.0,10.0,4,0,3,1,55,{'˝:  +1. ˜  '},{k='keep',n=120,home=true,g=1,like='14',wk={mood=1},lose={2,{'–§À^H~ “DG–ìUp⁄F-BœSG–òÚ-Bf.'}}}},
{{'˛MÂp'},3.2,9.0,2,0,3,1,40,{'¯ -3,  +3. –ï  $0.7  ˆ'},{k='keep',n=500,g=1,like='14',wk={stress=-3,mood=3,cash=-0.7},bad={9,{energy=-5,mood=1},{'˛MÂAfBdAKO E…Z.'}},lose={1,{'˛M¡uERjG˛BÍ¡ÃF≈ÎJ.'}}}},
{{'¯«ÕCf'},0.1,0.1,24,1905,3,2,50,{'˜ +3,  -1. –õˆ '},{k='keep',on='wrist',n=220,g=1,like='256',job=3,wk={stress=-1},lose={2,{'ı YC”~F&p*fG–ßfU ÏC≈Ó.'},city=2},made={14}}},
{{'–£'},1.0,3.0,5,0,3,1,65,{'–£ :  +12  ˆ,  -2'},{k='keep',n=70,water=true,wk={satiety=12,stress=-2},bad={12,{mood=-2},{'¿ÛKG–õ÷G¿H*€CÓ ÷.'}}}},
{{'–†ZÒP ¡ Z'},1.5,2.0,5,0,4,1,70,{'¯ +5  , '},{k='keep',n=3,g=1,like='134',wk={mood=5,stress=-3,energy=-4},made={23}}},{{'˜pOÌÒ&U'},0.3,0.3,3,0,4,1,60,{'–® ˆ ˇ: +20%. –ó 12  ˆ'},{k='keep',n=12,g=1,like='35',joke=20,made={23}}},
{{'˜jTRIVUX'},0.6,0.8,7,0,4,1,55,{'–£¡ +1  ˆ, 12 . –ë -3'},{k='keep',n=12,wk={energy=-3},craft={11,1},made={23}}},{{'˝ZO*O'},0.9,1.0,8,0,4,1,55,{'–õ  +1, 12 . ¯   ¡'},{k='keep',n=12,wk={stress=2},craft={12,1},made={23}}},
{{'˜X q√U'},1.4,1.5,12,0,4,2,45,{'¿ +1  ˆ, 14 . –£'},{k='keep',n=14,wk={mood=-1,stress=-1},craft={14,1},made={23}}},{{'¿U@+[O'},0.7,0.9,5,0,4,1,60,{'˛ +1,  +4  ˆ. –ëˆ '},{k='keep',n=14,g=1,like='135',wk={satiety=4},craft={20,1},bad={10,{health=-2,satiety=-5},{'˜uEUZ ˘uhŸIKeO.'}}}},
{{'–£OÌ—çhS'},0.8,1.0,9,1895,4,2,45,{'–≠ +1  ˆ, 12 . –ë¡ '},{k='keep',n=12,craft={17,1},wk={energy=-2},bad={8,{health=-3},{'ıi”Í~A◊ E+OA“d.'}},made={23}}},
{{'¿'},0.3,0.4,3,1850,4,1,65,{'–†fÎ… E^Ÿ=O eﬁ'},{k='now',fx={mood=2},guide=true}},{{'–úDBpB–§S'},0.3,0.3,4,0,5,1,70,{'–ó +8  -6. ˝   '},{k='now',fx={health=8},risk={45,{health=-14,mood=-4},{'–úDBÎJfIN√G–•eFD√.'}}},1962},
{{'ı'},0.1,0.1,6,1936,5,1,70,{'–ó +1  ˆ, 6 '},{k='keep',n=6,wk={health=1}}},{{'–† '},0.4,0.4,3,1840,5,1,65,{'–ó +1,  -2, 5 '},{k='keep',n=5,wk={health=1,mood=-2},sea=true}},
{{'–£K√TRÕCS“'},0.1,0.1,5,1860,5,1,70,{'¯Li-25FXHDI-12'},{k='now',fx={stress=-25,energy=-12}}},{{'¿eÌXHD'},0.1,0.1,6,1890,5,2,45,{'–ë +35,   -5,  +10'},{k='now',fx={energy=35,health=-5,stress=10}}},
{{'–ëiAX'},0.3,0.6,4,1865,5,1,80,{'–ó +5. –©:  -1'},{k='now',fx={health=5,mood=-1},made={10}}},{{'–†CLQÁ'},0.2,0.3,2,0,6,1,80,{'–§yÁ*«:WLi-2PW=RˆF12W=R'},{k='keep',on='hands',n=12,hands=true,wk={stress=-2,energy=2}}},
{{'˛ÒÕ*—Ñ+'},0.4,0.4,6,1900,6,1,60,{'¯ˆ  '},{k='keep',n=60,safe=true,made={7}}},{{'–¢'},0.8,1.3,7,1907,6,1,60,{'ı   +5  ˆ. –ë¡'},{k='keep',n=80,cold=true,wk={energy=5},lose={4,{'–¢LŸ ƒ ƒhG–≠tÓÚŒEK=OCU.'}},made={22,16}}},
{{'–ë ˘VU'},0.3,2.0,2,0,7,1,70,{'¿XHG–ßL’W=Rˆ qV'},{k='gift',n=1,g=1,like='1356',warm=true}},{{'–ò'},0.5,1.2,4,0,7,1,60,{'˝ :  +6. ı   '},{k='now',g=1,like='15',kids=6,fx={mood=3},made={13,24}}},
{{'–§—Ñe…[S'},0.3,0.6,7,0,7,2,45,{'¿XHz^œG–•«S'},{k='gift',n=150,g=1,like='146',lose={2,{'–ßËN~fIoDG–ß¡Fd.'}},made={17,25,16}}},
{{'˜L+[H'},0.1,0.1,30,0,7,2,40,{'˝ . ˙ +8%. –ó '},{k='keep',on='pin',n=400,g=1,like='1356',charm=8,keepPrice=true,lose={2,{'–ëHINDŒƒfG–òÚ¡ NDŒƒ“.'},city=2},made={5}}},
{{'–õ&LÕ*~V'},0.0,0.0,2,1860,7,1,80,{'ıÊ… S^=G˙ÓÿŸ='},{k='now',lottery=true,fx={}}},{{'¿QÕ*O'},0.5,0.6,3,0,7,1,100,{'–ú∆+[p‡Ôz« eﬁze'},{k='now',g=1,like='135',here=0,fx={satiety=16,mood=6}}},
{{'–ì“+^DS'},0.2,0.3,2,0,7,1,100,{'–ú∆+[p‡G˜Ÿ=A¡WCˆ⁄'},{k='gift',n=200,g=1,like='35',here=1}},{{'˛ '},1.5,1.6,5,0,7,1,100,{'–ú . ˜ +45, '},{k='now',g=1,like='126',here=2,fx={satiety=45,mood=-1,health=1}}},
{{'˛«dPeO'},0.1,0.2,9,0,7,1,100,{'–ú . ˙ +8%'},{k='keep',on='neck',n=60,g=1,like='1456',charm=8,here=3}},{{'–†’+[QS'},0.6,1.0,8,0,7,1,100,{'–ú∆+[p‡G–úDLjWNTÃ'},{k='gift',n=300,g=1,like='246',here=4}},
{{'–ìpÕ*Jj'},0.4,0.4,6,0,7,1,100,{'–ú . –ó +4,  -8, '},{k='now',g=1,like='256',here=5,fx={health=4,stress=-8,energy=-5}}},{{'ıq+[J'},0.5,1.2,10,0,7,1,100,{'–ú . –ó ,  +4%'},{k='keep',on='neck',n=80,g=1,like='14',charm=4,warmth=true,here=6}},
{{'˜ '},0.2,0.2,7,0,7,1,100,{'–ú∆+[p‡G˜wy=OÌ…V'},{k='keep',n=200,g=1,like='25',safe=true,here=7}},{{'ı@C eÁ'},0.8,0.8,4,0,7,1,100,{'–ú . ¯ +8,  +12'},{k='now',g=1,like='13456',here=8,fx={mood=8,satiety=12}}},
{{'–•«DJÕ*'},1.1,1.0,12,0,7,1,100,{'–ú∆+[p‡G–ëˇCÿ'},{k='keep',n=300,g=1,like='36',here=9,wk={mood=1},bad={6,{stress=4},{'ı CKÎJŸI…C“˘G–£DJÙ'}}}},
}local k,a9={},{}for W,h in ipairs(co)do
local N=#ao+1
ao[N]={N,h[1][1],h[1][2],h[2],h[3],h[4],h[5],h[6]==1 and 1 or h[6]==5 and 7 or 3,nil,h[11]}h[10].dep,h[10].class,h[10].seen=h[6],h[7],h[8]k[N]=h[10];a9[N]=h[9];ab.SLOT[N]=h[10].on
end
U.G,U.first=k,bu
local ep={1,5,2,2,3,4,6,6,6,3,6,6,6,6,5,5,2}local ea=#co
co=nil
local eb={{'–ï'},{'˙'},{'˝'},{'˛'},{'–ê'},{'˝'},{'¿'},{'˜ '}}function U.dep(N)return k[N]and k[N].dep or ep[N]end
local bq=ab.note
function ab.note(N)return a9[N]and D(a9[N])or bq(N)end
local function dG(r,o)if o.made and r.now>0 then for W,V in ipairs(r.items)do for W,C in ipairs(o.made)do if V==C then return true end end end end
end
local function cV(r)local dA=r.cells[1]
for M=1,6 do local F=j.near and j.near(dA,M)or nil;if F and j.W(F)~=nil then return true,j.W(F)==0 end;if F and j.stream and j.stream(dA,F)then return true end end
end
U.wet=cV
function U.stock(v,M,aW)local r,o=j.Cities()[v],k[M[1]]if not r or r.ghost or a.year<M[7]or(M[10]and a.year>M[10])then return 0 end
if o.here then return v%10==o.here and 4 or 0 end
if dG(r,o)then return 6+v%4 end
if r.class<o.class then return 0 end
local cX=j.Z(r.cells[1])local aS=o.seen-(r.class==1 and 22 or r.class==2 and 6 or 0)if o.south then aS=aS+(cX==3 and 45 or cX==1 and-22 or 0)end
if o.zone and cX~=o.zone then aS=aS-40 end
if o.sea then local H,m=cV(r);aS=aS+(m and 45 or H and 10 or-35)end
if o.warm then local C=aW%12;aS=aS+((C>=4 and C<=9)and 25 or-35)end
if(am(v*97+M[1]*13,5,100)+am(v*89+M[1]*7,aW,100))/2>aS then return 0 end
return 1+am(v+M[1],aW+9,4)+(r.class>=3 and 2 or 0)
end
local dB,f8=ab.initTownState,ab.unpackTownState
function U.restock(aa)local aW=cK()if aa.stock[0]==aW then return aa end
local a4=dB(aa.cid)for W,M in ipairs(ao)do
local N=M[1]if k[N]then aa.stock[N]=U.stock(aa.cid,M,aW)else aa.stock[N]=w(aa.stock[N]or 0,a4.stock[N]or 0)end
end
aa.cash=w(aa.cash or 0,a4.cash);aa.stock[0]=aW;aa.dirty=true
return aa
end
function ab.initTownState(v)local aa=dB(v);aa.stock[0]=nil;U.restock(aa);aa.dirty=false;return aa end
c.mods.items_housing.initTownState=ab.initTownState
local bP=ab.localPrice
function ab.localPrice(...)return(c.F[5070]or c.cold(5070,function()return k,a,j,dG,w,bP,am,A end))(...)end
function U.payout(r,N)local M,o=ao[N],k[N]local f=ab.localPrice(r,M)
if not o then return w(1,E(f*0.55))end
if o.here then return w(1,E(f*0.8))end
local aE=o.n and U.w[N]and P(U.w[N]/o.n,0.2,1)or 1
return w(1,E(f*(o.keepPrice and 0.75 or 0.5)*(o.keepPrice and 1 or aE)))end
function ab.sell(...)return(c.F[5071]or c.cold(5071,function()return c,ao,U,ab,e,bk,a,j end))(...)end
local eQ=ab.buy
function ab.buy(v,N,bm)local fF=not bm and ab.canWear(N)local aB,fw=eQ(v,N,bm)if aB and fF then ab.tidy();a.err=e(ao[N][2],ao[N][3])..e(']À@EANWVFËwX+.')end
local o=k[N]if aB and o and not bm and o.n and(ab.bag[N]or 0)==1 then
U.w[N]=o.n
if o.start then I.fx(a.person,o.start,{})end
end
return aB,fw
end
function U.take(N)local h=ab.bag[N]or 0
if h<=0 then return false end
ab.bag[N]=h>1 and h-1 or nil
U.w[N]=h>1 and k[N]and k[N].n or nil
return true
end
function U.use(...)return(c.F[5072]or c.cold(5072,function()return c,ao,aM,k,U,ab,aN,e,I,D,a,j,P,i,K,A end))(...)end
local function f2(N,bL)if(ab.bag[N]or 0)>0 then return'bag'end
if k[N].home and bL and(bL[N]or 0)>0 then return'home'end
end
local function fr()local b,f=j.S(a.hero),a.person
if not b or f.housing=='none'or f.homeCid~=b then return nil end
local aa=bk.activeTownId==b and bk.activeTownData or bk.swapActiveTown(b)return aa and aa.locker
end
function U.bonus(aK)local h=0
for N,V in pairs(ab.bag)do if V>0 and k[N]then h=h+(k[N][aK]or 0)end end
return K(h,30)end
function U.has(aK)for N,V in pairs(ab.bag)do if V>0 and k[N]and k[N][aK]then return true end end return false end
function U.liking(N,dW)local o=k[N]return o.like and o.like:find(tostring(dW),1,true)and 2 or(N+dW)%5==0 and 0 or 1,ao[N][6]
end
function U.gifts()local ag={};for N,V in pairs(ab.bag)do if V>0 and k[N]and k[N].g then ag[#ag+1]=N end end;table.sort(ag,function(t,G)return ao[t][6]==ao[G][6]and t<G or ao[t][6]>ao[G][6]end);return ag end
function U.tip(v)local r=j.Cities()[v]
for W,M in ipairs(ao)do
local o=k[M[1]]if o and o.here==v%10 then return e('˚–ë , : '..a.lower(M[2])..'. ı      ¸.')end
end
end
local f5={}function U.week(f,ak)local bL,_,bF=fr(),{mood=0,stress=0,health=0,energy=0,cash=0,satiety=0},{}local r=j.city(a.hero)local aU,C=a.heat(a.hero),a.current()local F=a.Jobs and a.Jobs.current
for N=bu,#ao do
local o=k[N]
local aw=o.k~='now'and f2(N,bL)if aw then
local fz=not(o.hot and aU<24)and not(o.cold and aU>0)and not(o.hands and not(F and(F.load or 1)>=2))and not(o.water and not(r and cV(r)))and not(o.home and not bL)if fz then
for d,q in pairs(o.wk or{})do _[d]=_[d]+q end
if o.craft and(o.craft[2]<=2 or z()%(o.craft[2]*7)<7)then bF[#bF+1]=o.craft[1]end
if o.bad and i(100)<=o.bad[1]then I.fx(f,o.bad[2],{});a.log(e('ıˇ'),D(o.bad[3]))end
end
if aw=='bag'then
local fh=o.lose and i(100)<=o.lose[1]and not(o.lose.city and(not r or r.class<o.lose.city))and not(a.jailed and a.jailed())
if fh then U.take(N);a.log(e('ıˇ'),D(o.lose[2]));if ak then ak.note=D(o.lose[2])end
else
U.w[N]=(U.w[N]or o.n or 50)-1
if U.w[N]<=0 then
U.take(N)a.log(e('ıˇ'),e(ao[N][2],ao[N][3])..(o.dep==4 and e(']”TÿA&ﬁÿŸ=.')or N and o.warm and e(': .')or o.dep==5 and e(']q√~Ÿ.')or e(']&Ï~Eœ¡.')))
end
end
end
end
end
f.mood=P((f.mood or 60)+P(_.mood,-5,7),0,100);f.stress=P((f.stress or 0)+P(_.stress,-7,5),0,100)if _.health>0 then S.heal(f,K(2,_.health))end
f.energy=P(f.energy+P(_.energy,-8,8),0,100);f.satiety=P((f.satiety or 50)+P(_.satiety,0,14),0,100)
local b=_.cash+(U.cents or 0)local d2=b>=0 and E(b)or-E(-b)U.cents=b-d2;f.cash=w(0,f.cash+d2)for d=1,K(2,#bF)do if S.craftLevel(f,bF[d])<45 then S.gainCraft(f,bF[d],1)end end
local aW=cK()for d in pairs(U.sold)do if tonumber(d:match('^%d+:(%d+)'))~=aW then U.sold[d]=nil end end
end
local fT,fH=S.stepEnergy,S.illnessRisk
function S.stepEnergy(f,b)local x=fT(f,b);if(ab.bag[bu+10]or 0)>0 then x=math.ceil(x*0.85)end;return x end
function S.illnessRisk(f,aK)local T,aQ=fH(f,aK)local C=a.current()if(C==12 or C<=2)and((ab.bag[bu+11]or 0)>0 or U.has('warmth'))then T=w(1,T-2)end
return T,aQ
end
function U.used(...)return(c.F[5073]or c.cold(5073,function()return ao,ea,bu,k,U,a,j,w,cK,am,A end))(...)end
function U.buyUsed(...)return(c.F[5074]or c.cold(5074,function()return c,ao,k,U,S,ab,e,bk,a,E,w end))(...)end
local function fN(...)return(c.F[5075]or c.cold(5075,function()return ao,eb,k,U,S,ab,e,bk,D,a,j,E end))(...)end
local function bQ()U.w,U.sold,U.cents,U.d,U.line={},{},0,1,nil end
c.reg('goods',{reset=bQ,week_end=U.week,extra=function()local m={};for d in pairs(U.sold)do m[#m+1]=d end;return{w=U.w,s=m,c=A((U.cents or 0)*100)}end,setExtra=function(g)bQ();U.w=g.w or{};for W,d in ipairs(g.s or{})do U.sold[d]=1 end;U.cents=(g.c or 0)/100 end,
screens={shop=fN},})
end
do
local a=c.V
local E,K,w,A,P=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local e,am=a.L,a.roll
local j,aN,S,I,aI,af,az=a.World,a.Know,a.Hero,a.Scene,a.Week,a.Jobs,a.Transit
local i=I.dice
local function D(q)return e(q[1],q[2])end
local function z()return a.elapsed or 0 end
local a0=25
local n
local function aJ()return{on=false,st=1,m={},songs={},recs={},pop={},last={},tie=20,n=0,tour={},next=20,reh=-1,best=0}end
n=aJ()local l={}a.Band=l
function l.get()return n end
local di={{{'¯HÕCyO'},0,2100},{{'ıJiAHÒ'},0,1950},{{'˝U*p∆'},1850,2100},{{'˝'},1917,2100},{{'–¢'},1905,2100},{{'–†--'},1955,2100},{{'–êpS[y'},1955,2100},{{'–≠H+[S'},1980,2100},
}local c7={{''},{''},{''},{''},{''},{''},{''}}local aR={{''},{''},{''}}local eo={{'–¢AsX+'},{'¿O*N…'},{'˜ÍÕPVL'},{'–ú=Õ*O'},{'˜Ÿ=AO'},{'–õÕCDYÊ'},{'ıeCO'},{'‰fdPX'},{'–† '},{'¿YÕPÈ'}}
local eA={{'¿'},{'–ú'},{'˜'},{'¯'},{'–ë'},{'˜'},{'ıˆ¡'},{'–ß'},{'˜'},{'¿'}}
local eB={{''},{''},{''},{''},{''},{''},{''},{''},{'—Ñ'},{''},{''},{''}}
local a1={{{'¯B“˘F —ÑÈ·+'},40,0,30,1,0},{{'˛—Ñ'},70,3,90,1,0},{{'˛'},220,18,75,2,18},{{'–¢'},700,80,50,3,40},{{'˜'},4000,350,25,3,70},}l.HALL=a1
function l.fame()local t,G=0,0
for d,r in ipairs(j.Cities())do if not r.ghost then t=t+(n.pop[d]or 0)*r.class;G=G+100*r.class end end
return G>0 and A(t/G*100)or 0
end
function l.rank(L)L=L or l.fame()return L>=60 and e('')or L>=35 and e('¡')or L>=15 and e('f +ˆMÂN')or L>=4 and e('∆ÕCˆ˘')or e('f‘Ë≈+ˆ')
end
local function bD(f,h)return P(A(f),0,h or 100)end
local function bA(v,h)if not v or not j.Cities()[v]then return end
n.pop[v]=bD((n.pop[v]or 0)+h)if n.pop[v]==0 then n.pop[v]=nil end
end
l.addPop=bA
local function fP(v,h)local g,y=j.xy(j.cityHex(v))
for d,r in ipairs(j.Cities())do if d~=v and not r.ghost then
local t,G=j.xy(j.cityHex(d))local bH=(t-g)^2+(G-y)^2>(a.year>=1925 and 144 or 64)if not bH or a.Great and a.Great.mast()then bA(d,h*(bH and 0.15 or 0.3))end
end end
end
local function bM(h)for W,C in ipairs(n.m)do C.h=bD(C.h+h)end end
local function be()return S.craftLevel(a.person,a0)end
local function a5()local m=be()*0.5;local h=0
for W,C in ipairs(n.m)do h=h+C.s end
if#n.m>0 then m=m+h/#n.m*0.3+n.tie*0.2 else m=m+be()*0.15 end
if a.Goods and a.Goods.has('music')then m=m+4 end
return P(m/10,0,10)end
l.level=a5
local function cD()local G;for W,m in ipairs(n.songs)do if not G or m.q*10+m.h>G.q*10+G.h then G=m end end;return G end
l.hit=cD
local function a7(h)local f=a.person;if f.energy<h+5 then a.err=e('¯ ~G˜+JB&OÙ');return true end end
function l.start(aA,aa)return c.tx(function()n.on=true;n.name=aA;n.st=aa;n.day=z()if be()<8 then S.gainCraft(a.person,a0,8)end
a.log(e('–ú'),e('ı   ˘   ˚'..aA..'¬ª.'))
if a.Past then a.Past.add(e('¿ : ˚'..aA..'¬ª.'))end
return true
end)end
function l.rehearse(...)return(c.F[5076]or c.cold(5076,function()return c,n,a0,S,e,a,aI,bD,i,bM,z,be,a7 end))(...)end
function l.compose(...)return(c.F[5077]or c.cold(5077,function()return c,n,a0,S,e,D,eA,eB,a,aI,P,i,z,A,be,a7 end))(...)end
function l.people(...)return(c.F[5078]or c.cold(5078,function()return n,c7,D,a,am end))(...)end
function l.hire(C)if#n.m>=4 then a.err=e('ıf ÏC⁄HG–®∆WC’ o—Ñ.');return false end
if C.s>35+l.fame()and C.s>be()+25 then a.err=e('˚˜Pj? ˛ﬁ-OG˛BEf Q¸.');return false end
return c.tx(function()n.m[#n.m+1]=C;n.tie=w(5,n.tie-12);a.err=C.n..e(' LIPj.');a.log(e('–ú'),a.err);return true end)
end
local function cJ(d,aQ)local C=table.remove(n.m,d);n.tie=w(5,n.tie-10);a.log(e('–ú'),C.n..': '..aQ);return C end
function l.fire(d)return c.tx(function()cJ(d,e('NDJr.'));bM(-6);return true end)end
local bt={
{{'ıuHXCÏCG˛€-t^K.'},1},{{'–¢ˆMÂ·FˆDBT ∆C O.'},1},{{'¿ihƒrI“G˜·hP Vs ^ .'},2},
{{'–óJuTFÿIEÊÙ'},2},{{'˛€-t&hMofG–ïEŸ=^&hMoŒEf.'},3},{{'¿“ËN… KYG¿&YuNBeFÿ¡ Ù'},3},
{{'˜ J¡AhQ]˚–ê Ci·W~r?¸ ˜.'},4},{{'¿f^VG–óJ MA¡Ft÷^SVÙ'},4},
{{'–¢ˆM^jˆG¯…OC≈K⁄FÿKˆ.'},5},{{'¿L÷*uh¡^u◊QZG¯B¡ DHËP*yO.'},5},
}local ec={{'–ëD«ˆFAH'},{'–ú=@ƒˆFKYŸ'},{'˜'},{'¿Upﬂ JZ'},{'–ì◊ƒˆuyˆ'}}local ed={{'¿Y XMXZG–ë—ÑV˘B·˘  VTRs.'},{'¯BK=W&COt≈V]⁄Ã^ƒ.'},{'–ßfiqÓG¿&YÌ€Ù'},{'–•&FKZ +FKZ ÈA….'},{'¿ˆMÔi”DELTCH—ÑÈ.'}}
local bW={{'–ëDNPBÓDCJ.'},{'–ú=@dG˜“ZG˛€-tƒP €JdD.'},{'˜YEKN~ŸIZFtŒEJ.'},{'–®ËBE⁄EBAj ‡Jf.'},{'–ì◊ƒˆuyˆ DN~A≈Us.'}}
function l.halls(v)local r=j.Cities()[v];local ad={}for d,s in ipairs(a1)do if r.class>=s[5]then ad[#ad+1]=d end end
return ad
end
function l.crowd(v,d)local s,f=a1[d],n.pop[v]or 0
local aY=d==1 and 0.5 or P(0.3+f/100*0.8-(d-2)*0.07,0.06,1)if n.last[v]and z()-n.last[v]<28 then aY=aY*0.45 end
local r=j.Cities()[v]return w(3,K(s[2],A(s[2]*aY),A((r.live or r.pop)*0.25)))end
function l.play(...)return(c.F[5079]or c.cold(5079,function()return c,n,bt,a1,e,l,a,j,i,E,a5,z,A,a7 end))(...)end
function l.effect(t)local o,f=n.gig,a.person
if not o.hall then o.hall,o.air=P(20+o.p*5,5,70),60 end
local d0=bt[o.q[o.i]][2]==t
local s=({22,14,10+A(a5()),9+A(f.stats[5]*0.7),o.hall>=60 and 34 or 20})[t]local dn=({-28,16,-14,8,-26})[t]if not d0 then s=A(s/3)-2 end
if t==1 and o.prev==2 then s=s+9 end
if t==o.prev then s=A(s/2)-2 end
if o.air+dn<0 then s=-8 end
return s,dn,d0
end
function l.number(...)return(c.F[5080]or c.cold(5080,function()return c,n,bW,a0,ed,a1,S,e,l,D,a,j,aI,bA,bD,P,i,E,w,bM,z,A,fP end))(...)end
function l.record(...)return(c.F[5081]or c.cold(5081,function()return c,n,e,a,j,cD,a5,z,A end))(...)end
local function a8()return n.m[1]and n.m[i(#n.m)]end
I.ext.pop=function(W,q)local b=j.S(a.hero);for d in pairs(n.pop)do bA(d,q)end;if b then bA(b,q)end;return e('–ò∆dDI«i')..(q>0 and'+'or'')..q..'.'end
I.ext.band=function(W,q)bM(q);n.tie=bD(n.tie+E(q/2));return e('¯DH*«i')..(q>0 and'+'or'')..q..'.'end
I.later('bd_fight:group bd_fan bd_crit bd_lost bd_radio:year=1924 bd_twin:big bd_offer:group:big bd_yard',114,function()return n,e,I,i,cJ,a5 end)I.ext.muz=function(f,q)S.gainCraft(f,a0,q);return S.craftName(a0)..' +'..q..'.'end
local function aD(f)if not n.on or not f.alive then return end
for b,q in pairs(n.pop)do local h=q>5 and q*0.985 or q-0.2;n.pop[b]=h>0.5 and h or nil end
local L,_=l.fame(),0
for d=#n.recs,1,-1 do local T=n.recs[d];_=_+T.q/100*(2+L*0.9)*T.w/40;T.w=T.w-1;if T.w<=0 then table.remove(n.recs,d)end end
_=A(_);n.roy=_;if _>0 then f.cash=f.cash+_ end
for W,m in ipairs(n.songs)do m.h=w(0,m.h-1)end
if#n.m>0 and z()-(n.gigDay or 0)>0 then
local cE=999;for W,M in pairs(n.last)do cE=K(cE,z()-M)end
if cE>35 then bM(-4)end
for d=#n.m,1,-1 do if n.m[d].h<=10 then local C=cJ(d,e('’ √˘LU^ÀdG–£¡  «.'));a.err=C.n..e(' „C≈Pj]ﬁÿ≈ÓE√˘LU.')end end
end
if n.n>0 and z()>=n.next and not a.noEvents and not I.q[1]and not(a.jailed and a.jailed())and j.S(a.hero)then
local ag={}for W,d in ipairs(I.names())do local M=d:sub(1,3)=='bd_'and I.mark(d);if M and(not M.group or#n.m>0)and(not M.big or L>=8)and(not M.year or a.year>=M.year)and d~=n.sc then ag[#ag+1]=d end end
table.sort(ag)local d=ag[i(#ag)];local C=a8()if d and I.push(d,I.mark(d).group and{n=C.n,f=C.f,c=C.c}or{})then n.sc=d end
n.next=z()+21+i(21)end
end
a.Rules.add('gig',{'˛˘'},{'–óB⁄IZHÂNVIJ]KŸË˚–óJ¸zYoKAÌNˆ.'},
{'–óJ‘Î…VFŒEVFA—ç€MZL‘@ ¡Õ …NZG–£XTFAÈ  HC~G–ëDÊCyA&OˆM~F=@ÕCANUpPNˇˆG–ëDN^N‘C=@d*¡M~FKp^À@G–ì◊ƒˆuyˆ LŒT]√BJ ÏCB60FosT.'},
{'–ßs CJP √˘Fs „C@Œ‹◊÷G˛È~rI~:WZL^p¡Ã.'})local function fm(...)return(c.F[5082]or c.cold(5082,function()return a end))(...)end
local function dT(...)return(c.F[5083]or c.cold(5083,function()return n,a,P,E,fm,K,A end))(...)end
local function e0(...)return(c.F[6001]or c.cold(6001,function()return c,n,bt,ec,a1,e,l,D,a,j,cD,A,dT end))(...)end
local function fS(...)return(c.F[6002]or c.cold(6002,function()return n,e,l,eo,di,D,a,dT end))(...)end
local function dP(...)return(c.F[6003]or c.cold(6003,function()return n,a1,l,az,j,z,A end))(...)end
l.routes=dP
function l.go(T)local f=a.person
if f.cash<T.cost then a.err=e('¯B~VWÏÿ')..a.dollars(T.cost)..'.';return false end
af.guardLeaveTown(j.cityHex(T.c),function()local aB,C=c.tx(function()f.cash=f.cash-(T.cost-T.tk.fare);return true end)aB,C=az.buyTicket(T.tk)if aB then if a.person.alive and j.S(a.hero)==T.c and a.screen=='place'then a.screen='band';a.filter=1 end else a.err=C or a.err end
end)end
local function aq(...)return(c.F[6004]or c.cold(6004,function()return n,a0,a1,c7,aR,e,l,di,D,a,j,w,z,A,dP,be,fS end))(...)end
c.reg('band',{reset=function()n=aJ()end,week_end=aD,extra=function()return n end,setExtra=function(g)n=aJ();for d,q in pairs(g)do n[d]=q end end,
deal_cards=function(al)al[#al+1]={n.on and'¬´'..n.name..'¬ª: '..l.rank()or e('–úS:^wNI«‹’ﬂ √˘Lj'),function()a.open('band',1)end}end,screens={band=aq,gig=e0},})
end
do
local a=c.V
local E,K,w,A,P=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local e,am=a.L,a.roll
local j,aN,S,I,aI,ay,aM=a.World,a.Know,a.Hero,a.Scene,a.Week,a.EduLaw,a.Civic
local i=I.dice
local function D(q)return e(q[1],q[2])end
local function z()return a.elapsed or 0 end
local p
local function aJ()return{rep=0,heat={},gang={},turf={},dead={},kills=0,jobs=0,last=-9,cop={}}end
p=aJ()local l={}a.Street=l
function l.get()return p end
local function cI(v)local r=j.Cities()[v or 0];return r and r.country or j.C(a.hero)end
local function aU(v)return p.heat[cI(v)]or 0 end
l.heat=aU
local function bg(v,h)local b=cI(v);p.heat[b]=P(aU(v)+(p.cop[v]and h>0 and A(h/2)or h),0,100)end
local function aA(h)p.rep=P(p.rep+h,0,100);if h>0 then a.Odds.xp(K(12,h*2))end end
l.name=aA
local function bd(f)return a.Odds.s(1)*2+a.Odds.s(2)+a.Odds.s(3)+(f.inj and-12 or 0)+E(S.craftLevel(f,24)/4)+E(p.rep/8)end
local function bl()return a.Goods and a.Goods.has('safe')and 8 or 0 end
local function b3()local h=0;for W,C in ipairs(p.gang)do h=h+C.s end;return h end
local function fo()local h=0;for W,q in pairs(p.turf)do if q>=100 then h=h+1 end end;return h end
function l.title()local d=fo()return d>=3 and e('eI“˘')or d>0 and e(' eﬁ')or p.rep>=50 and e('f wXMDed')or p.rep>=20 and e('  ')or p.rep>0 and e('RS[Ê')or e('DC«Á')
end
function l.boss(v)local r=j.Cities()[v]local h=(p.dead[v]or 0)local bI=D(({{'˜'},{'–§'},{'–ê'},{'–ú'},{'–õ'},{'˛'}})[am(v*7,731+h,6)])local fy=D(({{'¿'},{'˛'},{'–ë'},{'–¢'},{'–ú'},{'˜'},{'–ì'}})[am(v*11,733+h,7)])
return bI..' '..fy,12+r.class*14+(10-(r.d and r.d.safe or 5))*3+am(v,735+h,15)end
local function a3(v,eR,fb,eX,eJ)local b=a.Odds.caught(v,14+(eJ or 0))if i(100)>b then return false end
ay.openCase(v,eR,fb,eX,3);a.Politics.addFame(v,-5);return true
end
local function bn(x,ft)local f=a.person
if a.jailed and a.jailed()then return false end
if f.energy<x+8 then a.err=e('¯ ~WB·√CR.');return false end
if p.last==z()then a.err=e('¯BŒX[QTG–ñÕ UML÷.');return false end
return aI.spend(ft)end
local function bT(f,h)f.cash=f.cash+h;p.got=(p.got or 0)+h end
local function dF(aC,h)return w(1,A(h*({0,0.7,1,1.5})[aC+1]))end
function l.pocket()local v,f=j.S(a.hero),a.person
if not bn(8,60)then return false end
return c.tx(function()
p.last=z();p.jobs=p.jobs+1;f.energy=f.energy-8;bg(v,3)return a.Hands.gig('purse',{id='purse',c=v,lv=K(3,j.Cities()[v].class),dark=1,back='street'})end)end
function l.shoplift()local v,f=j.S(a.hero),a.person
if not bn(10,60)then return false end
return c.tx(function()p.last=z();p.jobs=p.jobs+1;f.energy=f.energy-10;bg(v,4)return a.Hands.gig('shelf',{id='shelf',c=v,lv=1,dark=1,back='street'})end)end
local function e4()local ap,av=a.Gigs.ENDS,a.Gigs.NAMES
av.purse,av.shelf,av.burgle,av.big={'¿ '},{'˛NBÂ◊'},{'–ß¡ '},{'–•ˇ'}
ap.purse=function(b,aC,o)if aC>0 then local h=dF(aC,3+i(5)+j.Cities()[o.c].class*4);bT(a.person,h);aA(1);return e('ı  ')..a.dollars(h)..e('‹Ï[N¡S.')end
if b.quit then return e('–óQEU∆I÷TÃ.')end
return a3(o.c,e('˛Ò+[N'),12,7,22)and e('ıf &RAÂDF .')or e('ıPJrIAB…JB≈wNJr.')
end
ap.shelf=function(b,aC,o)if aC>0 then
local h=dF(aC,5+i(5)+j.Cities()[o.c].class*5);bT(a.person,h);aA(1);a.person.rations=(a.person.rations or 0)+1
return e('ıˇAÚB')..a.dollars(h)..e('FAYfB‡JfIÙ')..(aC==1 and a3(o.c,e('˛NBÂ◊'),16,8,-6)and e(' –•PKOPC“˘G–ë .')or'')
end
if b.quit then return e('˜ﬁB‘ÀAÎJfIÍd.')end
return a3(o.c,e('˛NBÂ◊'),16,8,24)and e('–£DÌL’zeG–ë .')or e('ıfPÛVG–úVBUF €*C◊Á.')
end
ap.burgle=function(b,aC,o)if aC>0 then l.enter(o.k,o.c,aC,o.n);o.back='burgle';return e('˝ÍI&ÊfG˝Z^T.')end
if b.quit then return''end
return a3(o.c,e('¿ '),25,9,4)and e('¯BhPR^Ÿ=^ —Ñ+¡G–ë .')or e('˜wËBqe XwTRÿ”YJ.')
end
ap.big=function(b,aC,o)return l.raid(o.k,o.p,aC,b)end
end
function l.mug()local v,f=j.S(a.hero),a.person
if not bn(16,90)then return false end
p.last=z();p.jobs=p.jobs+1;f.energy=f.energy-16
local m=i(5)p.mark={k=m,n=6+i(8)+j.Cities()[v].class*5+(m==2 and 14 or 0)}
I.push('st_mug'..m,{m=p.mark.n});a.screen='scene'return true
end
local bZ={{{'˛L^‘—ÑRsG¿h ŒEÌ«FSÌ¡S.'},20,'bowler'},{{'–ìŸKP esuJ€F+yRG¿¡MAe…VÃ^ —Ñ+.'},10,'top'},
{{'–ì«‘C@G¿A≈KˇˆÃPuL.'},45,'cap'},{{'˜·«B ZG˜&hMEof]˚–¢i*?¸'},15,'scarf'},
{{'˙DdP@ÕF¡MW^j^^w.'},60,'helm'},}for d,C in ipairs(bZ)do
I.add({['st_mug'..d]={must=true,t={'¿'},x=C[1],o={{{'¿ŒNﬂe'},function()l.meet(d);return e('ıPÚ O.')end,{'',''}},
d==4 and{{'˝È∆A*RzEZ'},{mood=14,honor=2,satiety=25},{'˝ZBo+p~Bf‹⁄JB√R¡uAfF≈Dy.'}}or{{'¿'},{stress=-2},{'¿H*·‹≈JFS√^ŒX[ÓPL.'}}}}})
end
a.Rules.add('mug',{'˙'},{'˝U∆ADNuHŒEEN[NFs ŒE‡.'},{'˜&TFtÈzRVFA&Co—ç€G–†AHQ]G˙NVÃ]fOCeG˜J À◊Á:^C€G–õ’ B]LTC«ÀÔLÕ*& ﬁ¡ÃWCŒﬁFÒ qrMM…^~iAO.'},
{'–ó‡IL’ N]È ¡FA√RËVC“TÃPÔÚX]¡MQ«.'})local bt={{{'–£WŒEHM«Á.'},{'˙^&ƒ‹K⁄~Ã.'}},
{{'˙ NVÃ]ˇVF√EKQ.'},{'˙ √TÃWBŸˇ¡ƒˆ “˘.'}},{{'˙^J À◊Á.'},{'˙ ƒPjWD.'}},
{{'˙ =@ÿ’ B.'},{'–ïE«Ë”JBÂSÒÙ'}},}local d7={{'–¢U»√R¡'},{'–ófOIe'},{'˜ﬂ€'},{'˝L»ŒE«À'}}
function l.meet(d)p.mark=p.mark or{k=d,n=15};p.mark.k=d
p.m={k=d,n=p.mark.n,fear=0,rage=bZ[d][2]//4,left=7,cue=i(4),v=i(2)}a.screen='mug'end
local ba={{'–µ–º—É','–µ–π'},{'–£ –Ω–µ–≥–æ','–£ –Ω–µ—ë'},{'–ï–≥–æ —Ä—É–∫–∞','–ï—ë —Ä—É–∫–∞'},{'–î–µ—Ä–∂–∞—Ç—å –µ–≥–æ','–î–µ—Ä–∂–∞—Ç—å –µ—ë'},{'–µ–≥–æ —á–∞—Å—ã','–µ—ë —á–∞—Å—ã'},{'—Å –Ω–∏–º%.','—Å –Ω–µ–π.'},{'–£–ø–∞–ª –∏ –±–æ–ª—å—à–µ –Ω–µ –≤—Å—Ç–∞–ª','–£–ø–∞–ª–∞ –∏ –±–æ–ª—å—à–µ –Ω–µ –≤—Å—Ç–∞–ª–∞'},{'–Ω–µ —Ä–∞–∑–æ–∑–ª–∏–ª—Å—è','–Ω–µ —Ä–∞–∑–æ–∑–ª–∏–ª–∞—Å—å'},{'—Ä–∞–∑–æ–∑–ª–∏–ª—Å—è','—Ä–∞–∑–æ–∑–ª–∏–ª–∞—Å—å'},{'–±—Ä–æ—Å–∏–ª—Å—è','–±—Ä–æ—Å–∏–ª–∞—Å—å'},{'–ø–æ–ø—è—Ç–∏–ª—Å—è','–ø–æ–ø—è—Ç–∏–ª–∞—Å—å'},{'–æ–∫–∞–∑–∞–ª—Å—è —Å–∏–ª—å–Ω–µ–µ','–æ–∫–∞–∑–∞–ª–∞—Å—å —Å–∏–ª—å–Ω–µ–µ'},{' —Å–∞–º%.',' —Å–∞–º–∞.'},{'–ø–æ–±–µ–∂–∞–ª –Ω–∞','–ø–æ–±–µ–∂–∞–ª–∞ –Ω–∞'}}
for H in('—Å–≥–ª–æ—Ç–Ω—É–ª —Å–∂–∞–ª —à–∞–≥–Ω—É–ª –∑–∞–≥–æ–≤–æ—Ä–∏–ª –ø–æ–Ω—è–ª –æ—Ç—Ç–æ–ª–∫–Ω—É–ª –æ—Ç–¥–∞–ª –ø—Ä–∏–Ω—è–ª —Ä–∞–∑–∂–∞–ª –Ω–∞—à—ë–ª'):gmatch('%S+')do ba[#ba+1]={H..'([ %.])',(H=='–Ω–∞—à—ë–ª'and'–Ω–∞—à–ª–∞'or H..'–∞')..'%1'}end
ba[#ba+1]={'–û–Ω ','–û–Ω–∞ '};ba[#ba+1]={' –æ–Ω ',' –æ–Ω–∞ '}local function dz(m)if a.ru and p.m and p.m.k==4 then for W,f in ipairs(ba)do m=m:gsub(f[1],f[2])end elseif p.m and p.m.k==4 then m=m:gsub('%f[%a]He%f[%A]','She'):gsub('%f[%a]he%f[%A]','she'):gsub('%f[%a]His%f[%A]','Her'):gsub('%f[%a]his%f[%A]','her'):gsub('%f[%a]him%f[%A]','her'):gsub('himself','herself')end;return m end
function l.mugOdds()local C=p.m;return P(62+A(bd(a.person)/2)+bl()-bZ[C.k][2],15,92)end
local function fx(C,f1,bf)bf=dz(bf);C.over,C.win,C.say=true,f1,bf;a.log(e('¯'),bf);return true end
function l.answer(...)return(c.F[6005]or c.cold(6005,function()return c,e,l,bZ,p,a,j,bl,a3,P,i,E,w,K,fx,aA,bd,z,A,bT,bg end))(...)end
local function fB(B,g,y,x)B.lines(g-15,y+34,30,22,3);B.box(g-15,y+34,30,22)B.path({g-x*9,y+4,g-x*2,y+14,g-x*3,y+26});B.path({g+x*12,y+6,g+x*2,y+10})B.limb(g+x*12,y+16,6,g+x*26,y-6,5,2)
B.shape(B.soft({g-18,y-4,g+18,y-4,g+15,y+36,g-15,y+36},2),2)for d=0,3 do local t=g-13+d*9;B.limb(t,y+2,4.6,t+(d-1.5)*2.4,y-28-({2,7,8,1})[x>0 and d+1 or 4-d],4,2)end
end
local function fc(...)return(c.F[6006]or c.cold(6006,function()return  end))(...)end
function l.hands(...)return(c.F[6007]or c.cold(6007,function()return fc,fB end))(...)end
local function e2(...)return(c.F[6008]or c.cold(6008,function()return d7,c,bt,e,l,p,D,a,E,dz end))(...)end
l.kit={can=bn,take=bT,warm=bg,caught=a3,name=aA,nerve=bd,armed=bl}local c5={{'–®'},{'–ë'},{'˜'},{'–†'},{'–ú'},{'–õ'},{'˛'},{'¯'},{'–ì—Ñ'},{'¿'}}
function l.recruits(v)local ad,dH={},a.year*12+a.current()for d=1,3 do local O=am(v*19+d,dH,#c5);local h=D(c5[O]);local cC
for W,C in ipairs(p.gang)do if C.n==h then cC=true end end;for W,C in ipairs(ad)do if C.n==h then cC=true end end
if not cC then ad[#ad+1]={n=h,f=O==4 or O==6 or O==9,s=8+am(v+d*5,dH+1,22),l=60,c=v}end end
return ad
end
function l.hire(C)local f=a.person;local cx=C.s*2
if#p.gang>=5 then a.err=e('¿⁄LEÏCd]BXO DYZWCKˇVy.');return false end
if p.rep<5 then a.err=e('˚–ê i€?¸ ˜+JBƒÿG–ïERˆMRj.');return false end
if f.cash<cx then a.err=e('–ó: ')..a.dollars(cx)..'.';return false end
return c.tx(function()f.cash=f.cash-cx;p.gang[#p.gang+1]=C;a.err=C.n..e(' LIPj.');return true end)end
local cc={{{'–õËˆRN'},1,90,25},{{'¿ '},2,220,45},{{'–ë'},3,520,70}}
local cp={{{'¯ˆFL’ Ê'},-10,0.8},{{'˝¡FÂfS‹ÓDH'},12,1.15},{{'ı —ÑpCSQe'},0,1}}function l.big(...)return(c.F[6009]or c.cold(6009,function()return c,cc,e,cp,p,a,j,bn,z end))(...)end
function l.raid(...)return(c.F[6010]or c.cold(6010,function()return c,cc,e,cp,p,D,a,j,a3,P,b3,i,E,aU,w,K,aA,bd,A,bT,bg end))(...)end
function l.fight(...)return(c.F[6011]or c.cold(6011,function()return c,ay,e,l,p,a,j,bl,bn,a3,P,b3,i,E,w,K,aA,bd,z,bg end))(...)end
function l.bribe()a.Power.go({k='chief',back='street'})end
function l.income(v)local r=j.Cities()[v];local q=p.turf[v]or 0;return A(q/100*(6+r.class*11)*(q>=100 and 1.4 or 1))end
local function fd(f,t)if a.Odds.hit((a.Odds.run(62)))then return e('ıiJFKË≈√~[eG¿&ZPLƒr.')end;f.cash=w(0,f.cash-t.m);f.health=w(6,f.health-12);return e('˝Ûoe G˙Û')..a.dollars(t.m)..'.'end
local function eO(f,t)if i(100)<=22+bd(f)+bl()then aA(2);local h=i(9);f.cash=f.cash+h;return e('˝œCQFV*VÃG–£ OWŸI')..a.dollars(h)..'.'end
if i(100)<=4 then a.Body.die('crime',e('¯EÓE&»√R¡ÔW¡ ÓE')..a.dollars(t.m)..'.');return''end
f.cash=w(0,f.cash-t.m);return a.Body.hurt(f,i(2)==1 and'ribs'or'head',e('–ò ÓEHG‰Û')..a.dollars(t.m)..'.')or e('–ò ÓEHÙ')end
I.later('st_hit st_home st_ghost st_vend st_kid',115,function()return ay,e,p,I,a,j,eO,P,b3,i,fd,w,K,aA,z end)local function bG(f)if not f.alive or a.noEvents or I.q[1]or a.jailed and a.jailed()then return end
local v,r=j.S(a.hero),j.city(a.hero)if p.ghost and z()>=p.ghost then p.ghost=nil;I.push('st_ghost',{});return end
if p.vend and z()>=p.vend then p.vend=nil;if v then I.push('st_vend',{})end;return end
if not v or r.ghost or not r.d or z()<(p.hit or 12)then return end
local bB=7-r.d.safe
if bB<=0 then return end
if f.cash>=4 and i(1000)<=A(bB*1.5*((p.turf[v]or 0)>=60 and 0.2 or 1)*(a.Goods and a.Goods.has('safe')and 0.6 or 1)*a.Odds.prey()/100)then
p.hit=z()+25;I.push('st_hit',{m=K(120,w(3,A(f.cash*(15+i(20))/100)))})
elseif(f.housing=='own'or f.housing=='rent')and f.cash>=10 and z()>(p.lock or 0)and i(1000)<=bB then
p.hit=z()+25;I.push('st_home',{m=K(90,w(3,A(f.cash*0.2)))})end
end
local function aD(f,ak)for b,q in pairs(p.heat)do local h=q-(cI(j.S(a.hero))==b and 3 or 8);p.heat[b]=h>0 and h or nil end
if not f.alive then return end
local _=0
local cF=a.jailed and a.jailed()for v,q in pairs(p.turf)do
_=_+l.income(v)if cF or#p.gang==0 or j.S(a.hero)~=v then q=q-(#p.gang>0 and z()%14<7 and 0 or 1)elseif q>=100 then q=101 end
p.turf[v]=q>0 and K(100,q)or nil
end
for v in pairs(p.cop)do local b=a.Power.chiefFee(v);if f.cash>=b then f.cash=f.cash-b else p.cop[v]=nil end end
local br=0;for W,C in ipairs(p.gang)do br=br+3+E(C.s/8)end
if cF then br=0;for W,C in ipairs(p.gang)do C.l=C.l-1 end end
p.inc=_-br
if f.cash+_>=br then f.cash=f.cash+_-br else f.cash=0;for W,C in ipairs(p.gang)do C.l=C.l-20 end end
for d=#p.gang,1,-1 do local C=p.gang[d];C.l=K(100,C.l+(p.inc>0 and 1 or-2))if C.l<=15 then table.remove(p.gang,d);local dN=i(3)==1;if dN then ay.openCase(j.S(a.hero)or C.c,e('˝d ÓŒEKROS'),60,30,5)end
a.log(e('–ë'),C.n..(dN and e(' ¡ ^=UQRˆ‹NÎJP¡.')or e(' ¡ ’uHˇO.')))end end
local v=j.S(a.hero)if v and not cF and not a.noEvents and aU(v)>=55 and i(100)<=aU(v)-45 then
ay.openCase(v,e('–†*A÷QRDœ'),80,25,3);bg(v,-30)local m=e('˙◊…G¿XÚ‘DRFÛA[Eﬁ.');a.log(e('¿˘'),m);if ak then ak.stopReason=m end
elseif p.rep>=10 and v and i(18)==1 and not I.q[1]then I.push('st_kid',{})end
end
local function aq(...)return(c.F[6012]or c.cold(6012,function()return c,cc,e,l,cp,p,D,a,j,bl,b3,E,aU,bd,A end))(...)end
c.reg('street',{wire=e4,reset=function()p=aJ()end,day_step=bG,week_end=aD,
extra=function()return p end,setExtra=function(g)p=aJ();for d,q in pairs(g)do p[d]=q end end,deal_cards=function(al)al[#al+1]={e('–£˘: ')..l.title(),function()if p.h then a.screen='burgle'else a.open('street',1)end end}end,screens={street=aq,mug=e2},
})
end
do
local a=c.V
local E,K,w,A,P,ai=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp,c.math.abs
local e,am=a.L,a.roll
local j,aM,S,I,aI,Z,u=a.World,a.Civic,a.Hero,a.Scene,a.Week,a.Odds,a.Hands
local k,aj,X,i=u.G,u.act,u.finish,I.dice
local function D(q)return e(q[1],q[2])end
local function z()return a.elapsed or 0 end
local l={}a.Gigs=l
local p={day=-1,n=0}function l.get()return p end
local function e5(h)return Z.has('eye')or Z.s(6)>=h end
local ei={{'T V'},{'&hMoN…'},{'KN '},{'&hMof'}}
k.purse={name={'–ßÏ*SÒ'}}function k.purse.new(b,Y)local h=3+(Y>=2 and 1 or 0)+(Y>=3 and i(2)-1 or 0)b.p={};for d=1,h do b.p[d]=i(3)end;b.p[i(h)]=4;if h>=5 then local d=i(h);b.p[d]=4 end
b.need,b.got,b.al,b.i,b.left,b.h,b.who=3+(Y>=2 and 1 or 0),0,0,i(h),12+(Z.has('pick')and 2 or 0),{},i(9999)
b.h[1]=b.p[b.i]end
local function fg(b)b.i=b.i%#b.p+1;b.left=b.left-1;b.h[#b.h+1]=b.p[b.i];if#b.h>8 then table.remove(b.h,1)end
if b.left<=0 and b.got<b.need then b.quit=1;X(0,e('¿h¡ N…*A¡ √R¡P∆C Z.'))end end
function k.purse.draw(...)return(c.F[6013]or c.cold(6013,function()return e,ei,Z,D,a,aj,e5,X,fg,w,A end))(...)end
k.load={name={'¿'}}local cl={
{'fair_till',{'¯BCB~Z'},{'–¢pUË&Bof‹‡~Bj SG–ßfz“Õ.'},'till',150,12,0.8,9,{5,10}},{'fair_load',{'˜·ﬂQÊWB'},{'˜YÓFSQiAÈF&p*K ≈ﬁ.'},'load',180,22,1,21,{5,10}},
{'till',{'¿XOISN'},{'˛f HVFÍFŒE@FÿÈ €C≈V.'},'till',180,12,0.9,9},{'cart',{'¿«ﬂh˘'},{'–•^TF—Ñ¡ w=V.'},'load',150,22,0.9,21},
{'feast',{'–†dﬂo…'},{'˜eÌ‡FA—Ñ˘ÒBAX jﬁF&p^T fusOZ.'},'order',210,16,1,20},{'books',{'¿HÍﬂVB◊œOS'},{'–õœO‘…VFtŒEwÕ… &G˛MK√@.'},'ledger',120,8,1,11},
{'key',{'˙ÊIjPU'},{'˜ÌÏFˆ ¡P∆C O.'},'lock',90,8,0.9,3},{'lost',{'¯ '},{'˙«JdC„˘E-tÂeG–ñO €FÿŒEÏC+“.'},'seek',120,14,0.8,8},
{'mow',{'˜√ﬂ'},{'–õ „FHBeS.'},'field',180,22,0.9,8,{6,9}},{'fence',{'¿ZﬂŸ='},{'–ßVÍEUpMNdCEG–ìIYT.'},'truth',120,8,0.8,14},
{'pipe',{'¿OI«ÓP‘J'},{'ı‘JCEˇY&ÀG–• ÏCUMj Ê.'},'pipes',150,16,1.1,18},{'snow',{'–†’AH…'},{'¿AYXÕFh˘ Á.'},'load',180,22,1,10,{11,3}},
{'cheat',{'˛fB^VZ'},{'˚˜T*ÓDHFﬁz…*=@dFNO˘‘Kj¸G–•‘… wA◊j.'},'till',150,12,2.2,9,nil,{{'˙Ò‘ÀQR'},16,14,7}},
{'cook',{'¿NﬂÏCO'},{'ı OCYÿD»@Fs ÓG¯JU*puh= qN.'},'ledger',120,8,2.6,11,nil,{{'¿XRË'},18,30,10}},
{'safe',{'ıÊI√pÁ^—Ñ'},{'˚˜—Ñ G¿G˛ÈpB€C≈Us¸.'},'lock',120,12,3,3,nil,{{'ı'},22,40,14}},{'night',{'¯+[K«Ë’W◊d'},{'–ØˇA¡CASˆG˚–ßf¸FUhMRUP Ù'},'load',180,24,2.4,19,nil,{{'˛ÈNÒﬁ'},18,30,12}},
}l.JOB=cl
local function cu(N)for W,F in ipairs(cl)do if F[1]==N then return F end end end
function l.pay(v,F)return w(2,A((aM.meanWeeklyWage(j.Cities()[v])or 20)/5*F[7]))end
function l.offers(...)return(c.F[6014]or c.cold(6014,function()return cl,a,z,am end))(...)end
function l.take(...)return(c.F[6015]or c.cold(6015,function()return c,u,S,e,p,a,j,aI,cu,w,z end))(...)end
l.ENDS,l.NAMES={},{}c.mods.street.wire()function l.title(b)local F=cu(b.gig.id);return F and D(F[2])or l.NAMES[b.gig.id]and D(l.NAMES[b.gig.id])or nil end
function l.done(...)return(c.F[6016]or c.cold(6016,function()return S,e,l,Z,p,D,a,cu,K,A end))(...)end
function l.leave(o)if u.kept then u.cur=u.kept;u.kept=nil end;a.screen=o.back or(j.S(a.hero)and'place'or'map');if a.screen=='street'then a.filter=1 end end
local c4={till={''},load={''},order={''},ledger={'  '},lock={''},seek={''},field={'I’‘e'},truth={' ¡'},pipes={''}}
l.GAME=c4
local function aq(...)return(c.F[6017]or c.cold(6017,function()return c4,e,l,Z,p,D,a,j,E,z,A end))(...)end
local function bG()local b=u.cur;if b and b.gig and not b.stars and z()>=(b.day or 0)+1 then b.quit=1;u.finish(0,e('ısPFARENJ~ŸIj.'));u.cur=nil end end
local function aD(f,ak)local v=j.S(a.hero);local r=v and j.Cities()[v]if not f.alive or not r or r.ghost or a.jailed and a.jailed()or a.noEvents then return end
if not a.Jobs.current and f.cash<6 and f.health>15 then
local h=w(5,A((aM.meanWeeklyWage(r)or 20)*(0.3+Z.s(1)*0.02)))
f.cash=f.cash+h;f.energy=w(10,f.energy-12)if z()>=(p.poor or 0)then p.poor=z()+28;a.log(e('¿¡ˇ'),e('˝@ŒWC‡JŸG–†«Û…ÈiB')..a.dollars(h)..e('PW=RˆG¯B QVFoWV.'))end
end
if f.cash<12 and f.health<45 and z()>=(p.bed or 0)then
p.bed=z()+35;f.illness=w(0,(f.illness or 0)-2);S.heal(f,22)a.log(e('–ë„O˘B[=Õ'),e('˜Ÿ=A&RAfP yQƒˆuJQG–õMÁ⁄Z‹DH‡ˆ.'))
end
end
c.reg('gigs',{week_end=aD,reset=function()p={day=-1,n=0}end,day_step=bG,extra=function()return p end,setExtra=function(g)p={day=-1,n=0};for d,q in pairs(g or{})do p[d]=q end end,deal_cards=function(al)local v=j.S(a.hero);if v and not j.Cities()[v].ghost then al[#al+1]={e('¿XN&Á]ŸËoŒX'),a.go('gigs')}end end,
screens={gigs=aq},})
end
do
local a=c.V
local E,K,w,A,P=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local e,am=a.L,a.roll
local j,S,I,aI,Z=a.World,a.Hero,a.Scene,a.Week,a.Odds
local i=I.dice
local function D(q)return e(q[1],q[2])end
local function z()return a.elapsed or 0 end
local l={}a.Ring=l
local p
local function aJ()return{w=0,l=0,r={0,0,0},last=-9,ch={},won=0}end
p=aJ()function l.get()return p end
local aR={{{'–ë'},{'¿LQÁF[AÈG–¶@MÓDÊ.'},{0.9,0.9,1.2},2,0.7,1},
{{'–ë'},{'˛U¡FqQF∆ÕCN~G–¶@M~Õ.'},{1.4,1,0.6},1,0.5,0.8},{{'–ëA‘J'},{'–ë’uN~‹’PNG¿QMHFBÍˆ‘“˘.'},{1.1,1,0.9},1,1.3,3},
}l.KIND=aR
local ch={{{'˜@MÂS'},{'AF”OË≈T'}},{{'¿ ˜'},{'yM¡FtK¡MK «Á'}},{{'¿ –†'},{'BŒEYˆMCwAN+'}},
{{'–ì –¢'},{'YTFKZ tT ﬁÊ'}},{{'–úROÌ–ñLU'},{'WBwBFÈB≈T'}},{{'–ú –Ø'},{'SV[ﬁCo'}},
{{'˛˘ –ì'},{'e…V[·FtJ˘iKZWX⁄'}},{{'–ú –ì'},{'L= s VÃ'}},{{'–ßsÈ –ñR’Õ*–ú'},{'”J X NFfj'}},
}local dc={{{'–ëDÊ*ﬁ'},{'˜~Õ*ﬁ'},{'–óˇ'},{'–£'}},{{'–ó'},{'–ë'},{'–£'},{'ı'}}}local eC={{'KJÃPL¡WBdS'},{'&XMEJE+q'},{'KJ AAƒ YU'},{'KS…V[A&hMo…A«Á'}}
local function dI(L)return L.k==2 and dc[2]or dc[1]end
function l.foe(aK)local h=K(9,p.r[aK]+1);return h,ch[h],2+h*1.05+(aK==3 and 0.5 or 0)end
function l.prize(v,aK)local h=l.foe(aK);local fY=a.Civic.meanWeeklyWage(j.Cities()[v])or 20;return w(3,A(fY/5*(0.8+h*0.45)*aR[aK][6]*(0.8+Z.s(5)*0.04)))end
function l.can(...)return(c.F[6018]or c.cold(6018,function()return aR,e,p,a,j,z end))(...)end
function l.start(...)return(c.F[6019]or c.cold(6019,function()return c,S,e,l,Z,p,D,a,j,aI,z,A end))(...)end
function l.think()local L=p.f
local a7=L.ebr<25
L.m=a7 and({3,3,1,4})[i(4)]or({1,1,2,2,2,3,4,L.ehp<L.meh*0.4 and 3 or 1})[i(8)]
L.tl=i(100)<=P(44+Z.s(6)*5+(Z.has('eye')and 12 or 0)-L.n*2,40,96)and L.m or i(4)end
local ej={{{0.7,0.7},{0.9,0.6},{0.2,0},{0.8,0.1}},{{0.7,0.9},{1.1,1.1},{0.5,0},{0.1,0.7}},{{0,0.2},{0.2,0.4},{0,0},{0,0}},{{0.2,0.7},{1,0.1},{0.1,0},{0,0}},
}local d9={7,13,-9,5}function l.act(...)return(c.F[6020]or c.cold(6020,function()return c,d9,aR,e,l,ej,Z,p,D,a,P,i,w,K,dI,A end))(...)end
function l.yield()if not p.f or p.f.over then return false end;return c.tx(function()return l.over(false,false)end)end
function l.over(...)return(c.F[6021]or c.cold(6021,function()return ch,S,aR,e,Z,p,D,a,i,E,w,K,A end))(...)end
I.later('ring_fix',116,function()return e,Z,p,I,a,j,i,w,z end)
local function aD(f)if not f.alive or a.noEvents or I.q[1]or p.w<3 or z()-p.last>40 or not j.S(a.hero)then return end
if i(9)==1 then local h=15+p.w*4;I.push('ring_fix',{n=a.dollars(h),m=h})end
end
local d8={{10,2,40,6,70,-6,2,12,26,10},{10,0,44,-6,84,-20,0,12,24,8},{12,4,34,16,28,-18,4,10,38,-4},{8,4,26,20,36,0,-6,12,16,14}}
local b4={}local function fa(...)return(c.F[6022]or c.cold(6022,function()return d8,c,a,E,w,K,A end))(...)end
local function eL(g,y,M,dL,dr)
local aV=dL+(dr and 10 or 0)+(M>0 and 100 or 0)local f=b4[aV]if not f then
f={};local h=0
fa(g,y,M,dL,dr,function(t,G,H,s,b)f[h+1],f[h+2],f[h+3],f[h+4],f[h+5]=t,G,H,s,b;h=h+5 end)b4[aV]=f
end
if a.dry then return end
for d=1,#f,5 do if f[d+4]==1 then a.ink(f[d],f[d+1],f[d+2],f[d+3])else a.cut(f[d],f[d+1],f[d+2],f[d+3])end end
end
local function e9(...)return(c.F[6023]or c.cold(6023,function()return c,ch,aR,e,l,p,D,eC,a,eL,E,w,dI,A end))(...)end
local function aq()if p.f then a.screen='fight';return end
if next(b4)then b4={}end
local v=j.S(a.hero);local r=v and j.Cities()[v]if not r or r.ghost then a.screen='map';return end
a.header(e('–ë'),e(' ')..p.w..e(' ¬∑‘NO*')..p.l..(p.won>0 and e(' ¬∑  ')..a.dollars(p.won)or''))a.text(16,68,e('˜ ')..Z.s(1)..e(' ¬∑Pd“œDI')..Z.s(2)..e(' ›U√DI')..Z.s(3)..e(' ¬∑  ')..S.craftLevel(a.person,24),448,17)
local y=94
for d,V in ipairs(aR)do
local h,a8,Y=l.foe(d);local aB,C=l.can(d)a.card(8,y,464,172);a.Face.who(14,y+8,0.72,{name='foe'..h..d,cid=1,fem=false,age=22+h*2,craftId=3})a.bold(104,y+8,D(V[1])..(p.ch[d]and e(' ¬∑PisÈ')or e(' ›D@I')..h..e('  9')),360,19)
a.wrapAt(D(V[2]),104,y+34,356,19,2)a.text(104,y+76,D(a8[1])..e(', ˇ ')..A(Y)..e(' ¬∑  ')..a.dollars(l.prize(v,d)),360,16)if aB then
a.btn(14,y+106,222,58,e('ı'),function()l.start(d,0)end)local aa=w(2,E(K(a.person.cash,l.prize(v,d)*2)))
if a.person.cash>=2 then a.btn(244,y+106,222,58,e('˜ED√*')..a.dollars(aa),function()l.start(d,aa)end)end
else a.wrapAt(C,20,y+112,436,22,2)end
y=y+180
end
a.text(16,y+4,e('¿E+q +M~Õ*ﬁG–£…Ù'),448,15)
a.bottom(a.back)end
c.reg('ring',{reset=function()p=aJ()end,week_end=aD,extra=function()return p end,setExtra=function(g)p=aJ();for d,q in pairs(g or{})do p[d]=q end;for d=1,3 do p.r[d]=p.r[d]or 0 end end,deal_cards=function(al)local v=j.S(a.hero);if v and not j.Cities()[v].ghost then al[#al+1]={e('–ëFpBAA‘J'),a.go('ring')}end end,
screens={ring=aq,fight=e9},})
end
do
local a=c.V
local E,K,w,A,P,ai=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp,c.math.abs
local e=a.L
local j,I,af,Z,u,B,as,ah=a.World,a.Scene,a.Jobs,a.Odds,a.Hands,a.Pen,a.Iso,a.Rules
local k,aj,X,i=u.G,u.act,u.finish,I.dice
local function D(q)return e(q[1],q[2])end
local bR,bE,bO=math.sin,math.cos,math.pi
k.cut={name={'˙˘'},at={438,412}}ah.add('cut',k.cut.name,{'¿H∆A„dEL’u⁄IU]N’QFNƒFNIhƒFqTFqT.'},
{'–ë„[dËR =ˆˇ*G¿ŸCB&Ê…ˆÃ^Ÿ]s „CSRIZFs „CHAXMBXG¯TCoŸFAiKDTCqG¯TCˇ¡ NFAiLVCŒEO√FBq ŸwXTÃG‰UPŒE….'},
{'˜~i√~r]„dWC÷LJG˜È √~Ã]ÈuHV[AL ~PœCÓDG–ßs „C~ ‡JŸFs Ù'})
local c1={{''},{''},{''},{''},{''}}local cr={{'–†’»√'},{'–† ˘'},{'–£: '},{'‰ﬂ˘'},{'‰ﬂ√'}}
local by={{-118,-44},{-44,-72},{44,-74},{118,-46},{-92,54},{0,76},{92,56}}function k.cut.new(b,Y)b.lv,b.case,b.blood,b.st,b.v,b.drip,b.ether,b.sleep,b.lost=Y,i(#c1),100,0,{},2,2,17+Y,0
for d=1,#by do b.v[d]=0 end
b.s={}end
local function cw(b)local h=2;for d=1,#by do if b.v[d]==2 then h=h-1 end end;return h end
k.cut.clamps=cw
local function dD(b)local h=0;for d=1,#by do if b.v[d]==1 then h=h+b.s[d]*2 end end;return h+(b.sleep<=0 and 8 or 0)end
local function cL(b)local h=dD(b);b.blood=b.blood-h;b.lost=b.lost+h
if b.sleep>0 then b.sleep=b.sleep-1;if b.sleep==0 then b.msg=e('–ë„d*&Ê ◊BA”~FYEÚˇ¡.')end end
if b.blood>0 then return end
b.blood=0
if i(10)<=4 then if a.Politics then a.Politics.addFame(j.S(a.hero)or 1,-3)end;X(0,e('˜L˘C‡ÒU~ŸÔiYERAÂ√hpCZ^uJt„d.'))
else X(0,e('¿hŸIqÊINƒ‹»DŒG–ë„dP~Fi€Fÿ≈N.'))end
end
function k.cut.step(...)return(c.F[6024]or c.cold(6024,function()return e,by,a,i,X,cL end))(...)end
function k.cut.tap(b,d)if b.v[d]==1 then
if cw(b)==0 then a.err=e('˙BqBq⁄G¿LTCX^ŸFq ŸwXTÃ.');return end
b.v[d]=2;b.msg=e('‰zLT.')else b.v[d]=3;b.msg=e('¿.')end
cL(b)end
local function fC(...)return(c.F[6025]or c.cold(6025,function()return as,B,ai,bE,bO,bR end))(...)end
function k.cut.draw(...)return(c.F[6026]or c.cold(6026,function()return c1,k,e,B,by,cr,D,a,aj,cw,bE,E,dD,K,cL,fC,bO,A,bR end))(...)end
k.tune={name={'–ú'},at={440,67}}ah.add('tune',k.tune.name,{'¿UpﬂRXˆG˙oND¡:^+JBA&FKZ CCAˇ¡ X+.'},
{'–®hAWZLjADME+ ◊j]1WˆMLœF2PeG‰KOCANG–úÿK&VIˇ¡ N.'},
{'–ßV¡·[ËqS… √˘LG–ë’ ‹KÎP ∆ˇÙ'})local a9={{'˝'},{'–†'},{'–ú'},{'–§'},{'˜'}}
function k.tune.new(b,Y)b.q,b.n,b.last,b.bad,b.peek,b.put,b.look={},3,({5,6,7})[Y],0,0,{},1
local d=i(5);for O=1,b.last do b.q[O]=d;local m=i(4)==1 and 2 or 1;d=d+(i(2)==1 and m or-m);if d<1 then d=1+m elseif d>5 then d=5-m end end
end
local function fD()
for x=-1,1,2 do local g=240+x*222
B.shape({g-3,128,g,118,g+3,128,g,133},1,1);B.solid(g-3,135,6,20);B.shape({g-9,151,g+9,151,g+5,158,g-5,158},3);B.path({g,158,g,168,g-x*6,172})end
for d=0,4 do local g=54+d*93;B.path({g,136,g,356})end
B.box(22,130,436,228);B.box(17,126,446,237)
B.lines(8,120,464,6,2);B.box(8,116,464,11)B.lines(8,364,464,12,2);B.box(8,363,464,14)end
function k.tune.draw(...)return(c.F[6027]or c.cold(6027,function()return e,a9,B,D,a,aj,X,E,w,fD,A end))(...)end
k.quiz={name={'–†'},at={440,67}}
ah.add('quiz',k.quiz.name,{'–†fﬂ∆L ·FwirKOrICRO.'},{'¯TCoXdFKZWB«]ÈAK@ˆ[∆jG–†Z +MÀFL=A~AqFÿ≈+r√G–ß¡+[VË RO]rK@.'},
{'˛Ì„ECU„ÕFRERdG–ßs @CLyFs FBKCV+˘Q*LOC√TÃ.'})local ef={{'¿¡'},{'ı'},{'–õ'},{'¯'},{'–§'},{'–ê'}}
local function dp(t,G)local g,y,au,q=(t-1)%3,E((t-1)/3),(G-1)%3,E((G-1)/3);return ai(g-au)+ai(y-q)==1 end
local function aL(aw,f)for d=1,6 do if aw[d]==f then return d end end end
local function cB(aw,H)local m=aL(aw,H[1])if H[2]==1 then return dp(m,aL(aw,H[3]))elseif H[2]==2 then return not dp(m,aL(aw,H[3]))elseif H[2]==3 then return m<=3 elseif H[2]==4 then return m>3 elseif H[2]==5 then return m%3==1 else return m%3==0 end
end
local function b2(aw,ag)local h=0;for W,H in ipairs(ag)do if cB(aw,H)then h=h+1 end end;return h end
k.quiz.content=b2
local function eY()local ag,ax={1,2,3,4,5,6},{};for d=1,6 do ax[d]=table.remove(ag,i(#ag))end;return ax end
function k.quiz.new(...)return(c.F[6028]or c.cold(6028,function()return b2,eY,i,cB end))(...)end
function k.quiz.swap(b,d)if not b.pick then b.pick=d;return end
if b.pick==d then b.pick=nil;return end
b.at[d],b.at[b.pick]=b.at[b.pick],b.at[d];b.pick=nil;b.n=b.n+1
if b2(b.at,b.w)==#b.w then X(b.n<=5 and 3 or b.n<=9 and 2 or 1,e('ıCMAˆ[«z«G¯B—Ñ&N—ÑAOt≈&ÍƒÃ.'))elseif b.n>=14 then X(0,e('–ì‡ADÛLyQ[AÚD⁄IÂ√hpG–¢j  e.'))end
end
function k.quiz.draw(...)return(c.F[6029]or c.cold(6029,function()return k,ef,e,D,a,aj,b2,X,E,cB,w end))(...)end
k.lock={name={'–ó'},at={440,67}}ah.add('lock',k.lock.name,{'¿X⁄IS*—ÑMHÿELÔDÒ o∆FAÈ ˇ¡ AKLV.'},{'ıLTC—ÑMAYSCŒEo1F2 ~A3G˜UEK —ÑZ UpTF„E‡JŸ]˚¸ 1 ~A2F˚«¸ 3 ~A4F˚Œ√¸ 5‹„G¿L∆NVyFA—ÑM¡MO.'},
{'–•Xi√Q[NFsPDƒMC—Ñ:Pf QG–ëDC&HVFˇCRVÙ'})function k.lock.new(b,Y)local h=2+Y;b.a,b.s,b.on={},{},1
for d=1,h do b.a[d]=3+i(6);b.s[d]=0 end
b.left=h*3+4-Y+(Z.s(3)>=7 and 1 or 0)+(Z.has('pick')and 2 or 0)end
function k.lock.push(...)return(c.F[6030]or c.cold(6030,function()return e,a,X end))(...)end
function k.lock.word(b,d)local M=b.a[d]-b.s[d];return M==0 and e('')or M<=2 and e('')or M<=4 and e('')or e('')end
local function eN(h)
local H=E(400/h)for d=1,h do local g=40+(d-0.5)*H;B.box(g-21,138,42,226)end
for x=-1,1,2 do B.ball(240+x*208,134,6,2);B.ball(240+x*208,366,6,2)end
B.shape({60,388,300,384,312,376,320,384,316,392,60,396},2);B.shape({320,380,440,376,462,384,462,396,440,402,320,398},4,1)
B.slope(20,122,440,252,7);B.box(20,122,440,252);B.box(14,116,452,264)end
function k.lock.draw(...)return(c.F[6031]or c.cold(6031,function()return k,e,Z,B,D,a,aj,eN,X,E,w,A end))(...)end
k.safe={name={'˜—Ñ'},at={440,67}}ah.add('safe',k.safe.name,{'–ëDE+AArBorCAVI÷∆AK„CU.'},{'¯CoRO[AG–†Z^zROs ‡¡[VS]AA+MÍdCrEUs ZFC“√FXoJUQF€Ë+M+G˜„EK€Ì‡JŸFD„EU VC⁄]Ì€CDMX.'},
{'–•XiwˇCor‹oÁG˛È~rIE€FSÌ&Ê“]De qDÒ f ^—Ñ.'})local bx,cb=16,6
function k.safe.new(b,Y)b.left,b.i,b.t,b.bags=16-Y+(Z.has('pick')and 2 or 0),1,{},0;b.a=i(bx)end
local function bm(t,G)local M=ai(t-G);return K(M,bx-M)end
k.safe.away=bm
function k.safe.listen(...)return(c.F[6032]or c.cold(6032,function()return e,bx,bm,i,X,w end))(...)end
function k.safe.take(b)b.bags=b.bags+1;b.left=b.left-1;b.msg=nil
if b.bags>=cb or b.left<=0 then X(b.bags>=4 and 3 or b.bags>=2 and 2 or 1,b.bags>=cb and e('ıyÚ¡FﬁC·“À ˚˛fBqÊ·¸.')or e('˜e ÏC@R ˆjF√BK=O*Ì¡P d.'))end
end
local function fX(...)return(c.F[6033]or c.cold(6033,function()return B,bx,bE,E,bO,bR end))(...)end
function k.safe.draw(...)return(c.F[6034]or c.cold(6034,function()return cb,k,e,B,bx,a,aj,bE,X,bO,A,bR,fX end))(...)end
k.shelf={name={'–õ'},at={440,67}}ah.add('shelf',k.shelf.name,{'ı⁄Iu~U tKeCA÷AzÍÔP ¡ZFzÍ.'},
{'¯CoŸ=ˆˆ VÀG˙P FX  +G‰hUÒiVÁF&pCÈPTFDR◊AqÊ…ˆMwpG¯‘sWrdFtÈ^R =ˆˇ]K¡FKDM~AwL¡ÃG–úÈVB&¡MŒEoAX.'},
{'–ój@Pe*N:PX L’ DG–ßszeCwFs Ù'})local cn={{'......','.##.#.','......','.#.##.','......','..D...'},{'......','.#.##.','......','.##.#.','......','...D..'}}
local dk={{{''},1},{{'ÒË√—Ñ'},2},{{''},3},{{''},5}}local function ca(b,g,y)local T=cn[b.m][y];return not T or g<1 or g>6 or T:sub(g,g)=='#'or y==6 and T:sub(g,g)~='D'end
local function d_(O)O=(O-1)%18+1;if O<=5 then return O,1 elseif O<=9 then return 6,O-5 elseif O<=14 then return 6-(O-10),5 else return 1,5-(O-15)end end
local function b7(b)local g,y=d_(b.o);local au,q=d_(b.o+b.d);local dv,dw=au-g,q-y;local ad={}if b.blind==0 then for d=1,3+b.seen do local t,G=g+dv*d,y+dw*d;if ca(b,t,G)or G>5 then break end;ad[t*10+G]=true end end
return ad,g,y,dv,dw
end
local function dU(b)
if b.blind>0 then b.blind=b.blind-1 elseif b.nx==1 then b.o=(b.o+b.d-1)%18+1 elseif b.nx==3 then b.d=-b.d end
local T=i(100);b.nx=T<=6+b.lv*4 and 3 or T<=16+b.lv*6 and 2 or 1
end
k.shelf.sees,k.shelf.wall,k.shelf.THING=b7,ca,dk
function k.shelf.new(b,Y)b.lv,b.m,b.o,b.d,b.nx,b.blind,b.g,b.bag,b.sum,b.seen,b.coin,b.n=Y,i(2),5+i(3),1,1,0,{},0,0,0,2+(Z.has('soft')and 1 or 0),0
b.x,b.y=cn[b.m][6]:find('D'),6
local bN,bH={13,33,43,63,23,53},{11,61,31,41,21,51}for d=1,2 do b.g[table.remove(bN,i(#bN))]=d end
for d=3,4 do b.g[table.remove(bH,i(#bH))]=d end
end
local function dS(b)local q,g,y=b7(b)if b.y==6 or not(q[b.x*10+b.y]or g==b.x and y==b.y)then return end
if Z.hit(P(6+(Z.s(3)-5)*4+(Z.has('soft')and 12 or 0),0,40))then a.err=e('˙^&RuEof‹J EJ.');return end
b.seen=b.seen+1;a.err=e('˚–ß€-tˇV?¸ ıiNQh…VC.')
if b.seen>=2 then a.err=nil;X(0,e('˚–ê LI÷Ís SÕ¸G–õËqÊfIoL¡F÷Pƒh.'))end
end
function k.shelf.go(...)return(c.F[6035]or c.cold(6035,function()return e,D,dk,a,ai,X,b7,dS,dU,ca end))(...)end
local function fW(...)return(c.F[6036]or c.cold(6036,function()return as,B end))(...)end
local function fL(au,q)for d=1,5 do local r=d/6;as.line({au+r,q+0.08,0,au+r,q+0.92,0})end
end
function B.board(H,s,a2)for d=0,H do as.line({d,0,0,d,s,0})end;for d=0,s do as.line({0,d,0,H,d,0})end
local t,G={as.P(0,0,0)},{as.P(H,0,0)};local x={as.P(0,s,0)}B.path({x[1],x[2],x[1],x[2]-a2,t[1],t[2]-a2,G[1],G[2]-a2,G[1],G[2]});B.path({t[1],t[2],t[1],t[2]-a2})
as.hatch(t[1],t[2]-a2,G[1],G[2]-a2,G[1],G[2]-a2+6,t[1],t[2]-a2+6,5)end
function k.shelf.draw(...)return(c.F[6037]or c.cold(6037,function()return k,as,e,cn,B,a,ai,aj,X,E,b7,fL,dS,dU,fW,ca end))(...)end
ah.add('till',k.till.name,{'˝»ﬁ €dF¡‘ÀQR‘.'},
{'˜Í ˘@BA„EJG¯CoÈViAÁFÈAMo~œG–ßs @CÈVFs Ù'},{'˙Ë^ﬁCKMRFCA⁄.'})
k.till.at={440,67}local c3={{'1','1'},{'5','5'},{'10','10'},{'25','25'},{'50','50'},{'$1','$1'},{'$2','$2'}}local function eU(...)return(c.F[6038]or c.cold(6038,function()return c3,a,bE,bO,A,bR end))(...)end
local function eV()for d=0,3 do for V=0,2 do B.box(384+d*17,168+V*13,11,8)end end
B.box(388,132,60,18);B.box(380,126,76,28);B.shape({374,220,380,158,456,158,464,220},2);B.lines(364,222,104,12,3);B.box(364,220,104,16)B.shape({182,236,190,222,226,218,234,236},3);B.path({196,221,200,208,216,206,220,219})B.lines(8,238,464,10,2);B.box(8,236,464,13)
for d=0,5 do B.box(16+d*76,340,68,14)end;B.box(8,334,464,26)end
function k.till.draw(...)return(c.F[6039]or c.cold(6039,function()return c3,u,e,B,D,a,aj,eU,eV,E end))(...)end
local function fi(...)return(c.F[6040]or c.cold(6040,function()return B,E,A end))(...)end
ah.add('seek',k.seek.name,{'¯A€FBsPf‘JG˙ÿMÂXd* V.'},
{'¯TCoVÀFAKT[·“Ë rZ:^„EUzE+XÁFTPÍFO‹Fÿ≈+r√G–¢“Ë1 +T]ˇTC^Ÿ=*VG˜NOCC·“ÁFAVÌ‡ÒV[J.'},
{'¿Hi√QÃ:W¡M€-t«G–ßs @C”Fs Ù'})k.seek.at={440,67}function k.seek.draw(...)return(c.F[6041]or c.cold(6041,function()return u,af,e,B,a,aj,i,E,fi end))(...)end
ah.add('pipes',k.pipes.name,{'¿H∆A“Oˆ MXBBE÷XBNBO.'},{'¯TCoÀFAÈ‘Í¡ÃG˛A=ˆ[N.'},{'–õO^f]&UG–ßs @CKeUFs Ù'})
ah.add('lathe',k.lathe.name,{'˜⁄I q&UAHÿD„√F„Eƒd.'},{'–ì«Ó*”X^O dFD*JFAwBIˆG˜+JB«F NLB‡ed.'},{'˜⁄I“CR[rNT.'})
ah.add('order',k.order.name,{'¿UpﬂqÎuEj⁄FÂZ CKÙ'},{'¿HTCrF+TC˚‰KO¸FKZPNCS€AEKÀ.'},{'˙ATˆG–ë’ OP ∆ˇÙ'})
ah.add('truth',k.truth.name,{'¯A€Ft¡.'},{'˜UBN÷WCKM«^z«ZG–òˇTC€FAUBˆMs^rFA+TCoŒ.'},{'˝CDhAKG˙OC≈€FA+Dˇ*¡.'})
ah.add('purse',k.purse.name,{'ıƒI√R¡FKË”^&hMz«ˆ Deƒ.'},{'ı XME«FA«‘pVÃG¿+ˆﬁFqKOCK‹OF√BÈWC&hMof.'},{'¿XOCEEN:Pf‘JG–¢N…*h¡ N]√R¡ÌJ.'})
ah.add('escape',{'¿'},{'¿LApFwN[EÍ¡A D@iALR’G¯B—çtƒÿBX.'},{'¯TCoŸ=ˆˆ VÀ:Pi¡FAN^ƒ[AAfUG–ëRCŸˇ@EfG˛∆jAK@iVÁF&pCMo=ˆˇs X]B≈DG–óBˇSAPfWCTFBfUPTG˙^&hMoVÀuL=^w.'},
{'¿JrIÂ ~AfUZ]p‘MEœG˝ENVBh˘»XU.'})local ap={}a.Escape=ap
local av=7
ap.N=av
local function b9(t,G,r)local h=G-t;r=r%(2*h);return r<=h and t+r or G-(r-h),r<h and 1 or-1 end
function ap.light(x,d,r)r=r+x.o[d]if d==1 then r=r%12;if r<3 then return 2+r,2 elseif r<6 then return 5,2+r-3 elseif r<9 then return 5-(r-6),5 else return 2,5-(r-9)end end
return(b9(2,6,r)),x.row
end
function ap.guard(x,r)local g,M=b9(1,av,r+x.o[3]);return g,x.gr,M end
function ap.seen(x,g,y,r)if not x.box[g*10+y]then for d=1,2 do local t,G=ap.light(x,d,r);if ai(t-g)+ai(G-y)<=1 then return d end end end
local t,G,M=ap.guard(x,r)return G==y and(t==g or t+M==g)and 3 or nil
end
function ap.solve(...)return(c.F[6042]or c.cold(6042,function()return ap,av end))(...)end
function ap.new()local x
for d=1,40 do
x={x=1+i(2),y=av,t=0,gx=2+i(4),o={i(12),i(8),i(12)},row=2+i(3),gr=3+i(2),box={},left=0+(Z.s(3)>=7 and 1 or 0)+(a.Hero.craftLevel(a.person,24)>=40 and 1 or 0)}
if x.row==x.gr then x.row=x.row==3 and 5 or 3 end
for W=1,7-d//10 do local t,G=i(av),1+i(av-2);x.box[t*10+G]=1 end
if not ap.seen(x,x.x,x.y,0)then local h=ap.solve(x);if h and h>=9 then break end end
a.pause(1)end
return x
end
function ap.go(...)return(c.F[6043]or c.cold(6043,function()return c,ap,e,av,a,ai end))(...)end
local ci,cj,er,es=32,19,240,198
local function f4(...)return(c.F[6044]or c.cold(6044,function()return ap,as,av,B,ai end))(...)end
local function eZ(...)return(c.F[6045]or c.cold(6045,function()return ap,ci,cj,e,av,er,es,B,ah,a,f4 end))(...)end
c.reg('play',{screens={escape=eZ}})ah.add('fight',{'–ë'},{'˜JﬂLOË~AÓIL=AKC¡ NU.'},{'¿EKCdFtÈ^RV]E+q +M~Õ*ﬁF«A «AqˇTG¯B~Õ*&CÈZFoqˇT LOs ~AÓDÊ ﬁHG–¢¡CﬁÊ^—ä=ˆMOF’WŒEˆM◊.'},
{'˜~i√~r:WSG˜Q[dFÿ’uhq.'})function B.hall(...)return(c.F[6046]or c.cold(6046,function()return B end))(...)end
end
do
local a=c.V
local E,K,w,A,P,ai=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp,c.math.abs
local e,u,B,as,ah=a.L,a.Hands,a.Pen,a.Iso,a.Rules
local k,X,aj,i=u.G,u.finish,u.act,a.Scene.dice
local function D(q)return e(q[1],q[2])end
local ce={{{'–êMEKCÂÒ'},{{'‰pRŸIÂVÍFz⁄IL.'},{'–ëÒ[DB ÁFXiQJ.'},{'–¢~AˆWFENV.'},{'˜pRAKÁFOAAÊ.'},{'¿IÁ+F˘RR.'},{'¯t≈KDNJ]rI+SƒÙ'}},
{3,{'¿&~As CHFÌ∆.'}},{4,{'˜pRAKÁFOAAYX˘^PX.'}},{5,{'¿IL+F€~fIS*@.'}}},
{{'–Æ~FjVË[V'},{{'–†X~ÃP 1890 XP^sCROS.'},{'ı^sI K¡P Y.'},{'ı 1908 J TÃFs ÓEœs+˘Q.'},{'ı 1914 OÃWBTRO˘Ù'},{'ı 1920  O H~fI.'},{'ı 1930 &V~^eJVÙ'}},
{2,{'ı^sI √~ OÍTV.'}},{5,{'ı 1920 zI÷BjÏ.'}},{6,{'ı 1930 &V~ DYVÙ'}}},{{'¯◊+WBÊ'},{{'–†BFKoH.'},{'ı’ÚoF¡WCND.'},{'–ëz@˘QFC˘R.'},{'˜Í ˇÁFO SN.'},{'¿h ◊UˇÌ–§ZF’÷.'},{'‰u~Õ.'}},
{1,{'–†BFKo” VZ.'}},{2,{'ı’ÚoF¡ ÁR.'}},{3,{'–ëz@˘QF˘RPCh+˘Q.'}}},
{{'¿H€Y^wNO[Eqp'},{{'˙ÊÚ‘@FhÚ⁄IRU.'},{'–óBU*qp:^s.'},{'¿H]œFÈAM qN.'},{'ıLÃWV.'},{'˛Nﬂ~AÂR¡Õ.'},{'‰ÊÚÂfzFC÷.'}},
{2,{'–óBU*qp]⁄+˘Q.'}},{4,{'ıLJrIC⁄.'}},{6,{'‰ÊÚÂ€MC@Fzy⁄IN.'}}},{{'¿ '},{{'˛w◊F⁄IV.'},{'–úDIe+F’u⁄@.'},{'¯ VFCKUÕ.'},{'ıuHZ XuhyBL¡S.'},{'–ëT[*AÁ.'},{'ıMY√Fe + j.'}},
{2,{'–úDIe+F[R.'}},{3,{'¯ VFKUÕPC∆.'}},{4,{'˝…˘» +qP~BK.'}}},{{'–†frOCHX'},{{'˙XPPŸsIN.'},{'¿L…[DËzy⁄FKf.'},{'ı€NP‘@Fw=.'},{'–¢VP AfB.'},{'˛È+P ∆IL.'},{'¯ˆuHX^MuhJ.'}},
{2,{'¿L…[DË^sINFKf.'}},{4,{'–¢VP X+˘»N.'}},{6,{'¯ˆuHX DMÂy.'}}},
{{'–†˘Mˇ*[DYU'},{{'¯’»SD‹.'},{'–óJﬂXFKDﬂoÈ.'},{'˛BqÁTFKYT.'},{'ıﬂfWBJZ Ù'},{'˜⁄IA»KD⁄.'},{'¿X»pFEVd.'}},
{2,{'–óJﬂXFI≈€T.'}},{3,{'˛Bj¡VFKYT.'}},{6,{'¿X»BfzE…Á.'}}},{{'˙¡MddEDe'},{{'‰D~Pzy⁄IL.'},{'ı‘dIJ^UFqrJ.'},{'ızBw¡^◊FjA˘R.'},{'ı VC~ FX.'},{'ı ∆INR.'},{'ı^sIBJ^@.'}},
{3,{'ızBw¡^◊F≈D…^ED◊.'}},{4,{'ı VC~ FXFH¡.'}},{5,{'ı AfBdAREY˘Ù'}}},
{{'–óˇ'},{{'–ØF–úQ*–òFÂNZ Ù'},{'˝Z ‡ˆ D*L.'},{'˜ ◊]oŒEJ.'},{'–ßfPƒÀFÈAˇ¡ .'},{'˜wÀ OZ]oMj.'},{'¿XrJuA^VR.'}},
{1,{'–ØFK√Õ*–úQ*–òF^j.'}},{3,{'˜ ◊]¡  @W A≈Ó.'}},{6,{'¿XrJuA^VRFÂXd∆Ù'}}},
{{'‰ËowVO'},{{'ıRŸ=z[œ.'},{'˛Y¡z…F¡R €C….'},{'¿L=O*«TFqO*«T.'},{'–¢p XFÿe.'},{'¿HÍ@WBpC^Ÿ=Z.'},{'˜Ÿ= e‹”Mˇ¡.'}},
{2,{'˛Y¡z…FXÿ O VÙ'}},{4,{'–¢pBVFN& &“d.'}},{5,{'–ïˇ¡WCKDH@F’Me*X.'}}},}u.DOC=ce
local ee={{'–ë'},{'–Øˇ'},{'–ú'},{'–ë'},{'–ß'},{'–®'}}k.ledger={name={'¯ '},at={440,67}}ah.add('ledger',k.ledger.name,{'¯Ft≈·FoSZ  ¡ DYU.'},
{'˝À@]XoDHËKhM ‡JÕA~AEN÷^ZG˜◊:^ŸTCˇAoKSFW◊d*XoDHË¡G–úÁ]⁄IX+U‹XoKRSG¯TCo€Ft≈·.'},
{'˙uHuHD⁄FeWV.'})local function dQ(...)return(c.F[6047]or c.cold(6047,function()return ce,i end))(...)end
function k.ledger.new(b,Y)local t={1,2,3};b.kind={}for d=1,3 do b.kind[d]=table.remove(t,i(#t))end
b.lv,b.i,b.miss,b.z=Y,1,0,b.z;dQ(b)
end
local function eK(b,d)return aj(function()if d==b.bad then
b.i=b.i+1
if b.i>3 then b.i=3;X(b.miss==0 and 3 or 2,e('ıCA+@G˙oÓB·S[DNFt¡ &RA‡T.'))else a.err=e('¯“G˜=ˆˇ*DY.');dQ(b)end
else b.miss=b.miss+1;a.err=e('–óyI¡PLd.');if b.miss>=2 then X(b.i>1 and 1 or 0,e('ıirN~AÍdG–¢LIzÙ'))end end
end)end
local function b5(...)return(c.F[6048]or c.cold(6048,function()return B end))(...)end
local function fR(...)return(c.F[6049]or c.cold(6049,function()return B end))(...)end
function k.ledger.draw(...)return(c.F[6050]or c.cold(6050,function()return ce,ee,e,B,D,a,eK,E,b5,fR end))(...)end
k.scale.at={440,67}ah.add('scale',k.scale.name,{'˙LﬂƒÕPy‘HSFANq.'},{'¿eÌMoœ*ÔOzCeA] œ*[T[‘HÀ‹K sFuNœPD¡M+”G¯TCoˆ ˇ¡ NFAoÍ¡ÃP eÀ.'},
{'ıyijLÚHd:PG–ßszJCM˘·Fs ÏCSDœ.'})local dm,dl={22,27,33,40},{24,31,39,48}local function f_(g,o,d,m)local H,s=dm[d]*m/2,dl[d]*m;local h=H*0.4
B.box(g-H*0.62,o-s*0.5,H*1.24,s*0.36)B.shape({g-H,o,g-H,o-s*0.58,g-h,o-s*0.68,g-h*0.7,o-s*0.8,g+h*0.7,o-s*0.8,g+h,o-s*0.68,g+H,o-s*0.58,g+H,o},1)B.ball(g,o-s*0.9,h,1,s*0.12)end
function k.scale.draw(...)return(c.F[6051]or c.cold(6051,function()return u,e,B,D,a,dl,dm,ai,aj,P,X,E,K,f_ end))(...)end
ah.add('field',k.field.name,{'¿HACwXÕCVÁFAoXƒWCDz….'},
{'–†ZjAKSqdFÀBÿƒÔ‘C÷Á* ¡FBjA‡ˆ[eÔ eCMKUCˇÁG¯QCo=ˇˆ VÀPNˇ oG˝LF«‹ZBwX⁄.'},
{'¿HÚ¡]&UG–ßs @CœNˇJrFs G‰ÚÂ:PLOyI~A‡C·.'})local ci,cj=46,32
function k.field.draw(...)return(c.F[6052]or c.cold(6052,function()return u,ci,cj,as,e,B,a,ai,aj,X,E end))(...)end
k.load.at={440,67}ah.add('load',k.load.name,{'–£’ACˇABSqdCrEU.'},{'¯TCoˇFAÈPDÒ oh˘G¯TCoŒEoh˘FAÈPL¡ÃPEpG–ë„C=RBh˘WCL¡FK—çZ‘NCˇA·FwP SZ CKA≈‡JŸI∆.'},
{'–£~rIÂ]∆ˇG¿+w~[“O*:^¡G–ßt‡JŸIKCŒF’M«Ù'})function k.load.new(b,Y)b.trips,b.trip,b.w,b.on=Y==1 and 2 or 3,1,{},{}
b.cap=70+i(6)*5;local fO=({4,2,1})[Y]or 2
local bb={}for W=1,b.trips do
local h=2+i(2);local aE=b.cap-i(fO)+1
for d=h,2,-1 do local t=w(8,K(aE-8*(d-1),A(aE/d*(60+i(80))/100)));bb[#bb+1]=t;aE=aE-t end
bb[#bb+1]=aE
end
while#bb>0 do b.w[#b.w+1]=table.remove(bb,i(#bb));b.on[#b.w]=0 end
end
local function eW(g,o,m)local C=m/2;local x=w(4,A(m*0.12))B.box(g-m*0.3,o-m*0.66,m*0.6,m*0.32)B.path({g-C+x,o-x,g+C-x,o-m+x});B.path({g-C+x+5,o-x,g+C-x,o-m+x+5})
for d=1,3 do B.path({g-C+x+(m-2*x)*d/4,o-x,g-C+x+(m-2*x)*d/4,o-m+x})end
B.path({g-C+x,o-x,g+C-x,o-x,g+C-x,o-m+x,g-C+x,o-m+x,g-C+x,o-x})B.box(g-C,o-m,m,m)end
local function f0(g,y,T)B.ball(g,y,5);for d=0,5 do local t=d*math.pi/3;B.ball(g+math.cos(t)*11,y+math.sin(t)*11,2)end
B.ball(g,y,T*0.5,2);B.ball(g,y,T*0.6,2);B.ball(g,y,T,1)end
function k.load.draw(...)return(c.F[6053]or c.cold(6053,function()return e,B,a,aj,eW,X,E,w,K,f0 end))(...)end
k.dx.at={440,67}ah.add('dx',k.dx.name,{'ı»„dEA+»Y’.'},{'–ë„d*JVÃF÷^N…VC~AŸQh…VG˛*& ﬁ¡MXuh+FAÈ‘ﬁ ÂqrÔ”U JG˜NœOÌUpTFSÁCh+A S√*Y’OG˛BK¡F+TC˚¿‡ﬂd¸.'},
{'˝d DMX NG–ßs @CK+w~ŸIœ”UFsPCDLDœ.'})local a_={{'˝ '},{'–ò '},{'–ìCYM&?'},{'ı¡ '},{'˜ ˚¸'},{'–ßtiR?'}}
local b_={{{'˝G–†ÒCB—çt@ŒWCJ.'},{'˜TFDT? –≠t≈F—çtƒh.'},{'˙ÿ @^zVDB≈Â·MDT.'}},
{{'–•YXÕ*S√G–Ø ŒFSVÃFR.'},{'–©&dG–ò €Fd?'},{'–ìNOÌÏC”TÃW«.'}},{{'¯G–©&ÿ„√.'},{'–ê! ıMFN…FSÌœ.'},{'¿X √FtY¡ÌT.'}},
{{'–ê wNÿLR¡?'},{'–ú+[SS-€G–≠tzˆ?'},{'–ë=+FÃP @.'}},{{'–ê--G–ú‹HÙ'},{'–ê-..GG–ì&»„d.'},{'–ê..G–¢j tRZurJ.'}},
{{'˛P]ˇFSBA¡Á.'},{'ıLBhÓG˛N÷FÂNÀ.'},{'˙AhG–ë„COŒE≈VÃ.'}},
}local a9={{{' '},{'  '},{'  ˘'}},{{' '},{' '},{' '}},{{' '},{'„ÿN…'},{'„ÿK √'}},
{{'HIWp'},{''},{'JERq'}},{{'pEwd'},{'pENd'},{' ¡'}},{{'∆ SP'},{' '},{'∆ XAh'}},
}local eu={{{'˝pF@[V*@ItuFtuH«.'},{'–ßˆFSˆFŸ=ATˆM.'}},{{'–ñ&FpG–¢j tRIˆ.'},{'¯I≈JFR‹J &.'}},
{{'˜~WVG¯Be*—ç·‘OˆIzBh¡.'},{'¯ŒE≈YTFÿS-t’Ù'}},}local cq={1,1,1,2,2,3,2,3,3,1}function k.dx.draw(...)return(c.F[6054]or c.cold(6054,function()return a_,u,e,a9,eu,B,b_,cq,D,a,aj,i,X,E,b5,w end))(...)end
end
do
local a=c.V
local E,K,w,A,P,ai=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp,c.math.abs
local e=a.L
local j,S,I,az,Z,ah,aI=a.World,a.Hero,a.Scene,a.Transit,a.Odds,a.Rules,a.Week
local i,ar=I.dice,a.Sky
local function D(q)return e(q[1],q[2])end
local R={cur=nil,film=nil}a.Way=R
local aH={foot={{{'–¢RŒBJBfÔO˘BVÃ]˚˜rF¡ NÿY»Àd¸.'},{{'˜'},{t=-20,e=8,m=5},{'˙ YJPˆzeG¯E≈X.'}},{{'¿HrIjZ'},{m=2},{'–¢RŒBÊfIBKeZG–ßL’ fPi¡ wJ.'}}},
{{'–ú‡ÌL’ «*”J~ÃG˙DJfIXoŸËA-t+rI˚LT¸.'},{{'¿ '},{},{'˝LTG–êpWrAJFtrJ.'},{3,62},{h=-4,st=5,t=20},{'˝LJG˝EfÔ^TyIAVCw pÙ'}},{{'–ò»H'},{t=40,e=-5},{'–ëHWBe…ÔiÚB.'}}},
{{'¯DzœG–òM“Zz«ÿA&Mo…^À.'},{{'–òAEA&VIÂ◊q'},{m=6},{'˙AKO“FtPz«ˆ Deƒ.'},{5,50},{rob=30,st=12},{'–ì◊B‘N~rG˛R¡Ì„Ù'}},{{'–ë»L’‘'},{e=-10,t=15},{'˝È⁄IE&CÈA≈DJ:^KAUÙ'},{2,68},{rob=30,h=-5,e=-10},{'˝ÛPe*eÔLƒÚÀ.'}}},
{{'–£zeAÈG¯FyÚ≈T»·“A˚¸.'},{{'¯NIÂSÕ'},{s=12,r=1},{'˛rG–óQEd.'},{3,70},{s=6,h=-3,m=-3},{'–¢“Ë≈JG–£ oAwË∆.'}},{{'¿ '},{m=3},{'–ò-BLBf‘J~.'}}},
{{'–¢BŒBoeFAL…[S[KJB€ÿBeO.'},{{'¿L»KzLZ'},{t=45,e=4},{'¿XzLZ ÏCDÚq˘‹KJÈG¿Xƒr.'}},{{'–òF≈Õ'},{h=-4,st=3},{'¯CÕG¯EN“.'}}},
{{'˜·«Ëy¡MCpiAR Ft*Œ√.'},{{'¿'},{t=25,e=-6,s=25,m=8},{'ı p+ ÓÚÁG¯p~BHZF€CyD.'}},{{'¿eQÃ'},{},{'˚–óePj¸FÎJBo ¡Z.'}}},
{{'˜=WBeCCA √G˛DPL=AT“.'},{{'–ì '},{m=5},{'˛Di“G˜  O ÎJ[e.'},{5,64},{h=-10,st=12,hurt=1},{'¿yWCKN~fG˙~rIJ√.'}},{{'˙ '},{t=35,e=-6},{'ı‘CÓEK√dFA=U j ÓE„Ù'}}},
{{'¯BS≈MRU‹OMG˚–òP«^VFV*XzE…*w◊D¸.'},{{'¿XRT[='},{r=-1,m=12,st=-8},{'˙ &JPj SG¯B*&@PCYX˘iAXoS.'}},{{'¿R»ﬁ'},{m=3},{'˙ qrJ‘ROG–£WŒE ˘R[VN.'}}},
{{'ı S+CM√R¡G˛N÷G¿XTRÿ.'},{{'¿'},{c=4,m=4},{'ıƒAVCY◊BAqrË˚≈NIoL¸.'},{6,60},{c=-3,st=6},{'ıL¡œSFP ÀDG‰Q~AJS B+À.'}},{{'¯ '},{m=2},{'˛DiNH…ÿƒ“.'}}},
{{'–†~SG–£ÎQRIKÍƒ“FAdFt=d.'},{{'–ò  ˘'},{m=4},{'˜Y˘C≈KRG–£ÎQRIiKD~A.'},{4,66},{t=50,e=-8},{'˜Y˘CqEBFBiqÚÂY&.'}},{{'–ñ»”Œ'},{t=35,e=3},{'¿H*KÎJze‹”~FtKÍƒ ÎQR.'}}},
},wheels={{{'–ìœG˙WBˆzeFAiŒE+“.'},{{'˙DÒUT[A@⁄IYy'},{t=5,fix='wheel'},{'–ìœIi‡~AFwWC‡J[«.'}},{{'˝»·'},{k=-2},{'˝JG˛YyELI NH.'}}},
{{'˜·ELXMeG¿D^MoK=*eÙ'},{{'–ñ'},{t=25,m=2},{'¿HE∆yMG˙oÍƒfIK&VIˇ¡ N.'}},{{'¿HrƒÃ'},{t=5},{'¿H“G˛eBw“JBD.'},{3,58},{k=-1,t=15,m=-3},{'–†B‡~A€N—ÑWBÊÙ'}}},
{{'–£ wiYŸ RU^PYÈRˆÔYÈRI÷CŒ.'},{{'¿'},{c=2,m=8,t=8},{'˙ JPˆzeG¯BPX~EÙ'},{6,78},{rob=25,st=10},{'ı —ÑCÓE«¡G–ò @I“…[”.'}},{{'–ú'},{m=-2},{'ıYÈRI”X~BfPZ.'}}},
{{'¿X SKZ DG–†UÕFt€-t”TÃW«.'},{{'˙DÒUT[AK&V'},{t=25,e=-4},{'˙¡Ë”E+G–òJF+ÍdÙ'}},{{'¿VIHCDS'},{m=3},{'¯Be ÀVCD^JÃ.'},{6,50},{k=-2,t=20},{'¯Be ÀVC&J~Ÿ.'}}},
{{'˝e NG–úÏA ˆ ÏCMAﬁC≈Ê…ˆ.'},{{'‰QﬂA”»›$2'},{c=-2,t=10},{'ıƒ“G–õIK~BYˆ.'}},{{'˜ '},{m=6},{'¿HVRG–úÏAXHJFIV.'},{3,48},{k=-2,c=-3,t=40},{'˜RAKL=G–¶@B÷H◊.'}}},
{{'–ò o÷JPDÕG˙ = KL=≈FSVÃFTV.'},{{'˜JﬂALQ[N'},{st=3},{'–†rG˙‘J O.'},{3,74},{k=-2,h=-8,hurt=1},{'˛OBÎJfILyÔP ˆVÙ'}},{{'ıD»ALQ'},{t=10},{'˙ ‡ÒU~[Z‹TJ ◊.'}}},
{{'–úJA”ﬁˆMX  YX˘F&p*yQÕ.'},{{'˛ﬂ›$1'},{c=-1,m=6,st=-4},{'˛PXC~JÃ^UV]BYZ G¯CUJ.'}},{{'¯NIjZ'},{t=5},{'ı=EÓE€CG˝Up~r.'}}},
{{'–£ ‡BDMRUP —ÑNCAL¡MpG–§NËM«*—Ñp.'},{{'‰Qﬂ›$2'},{c=-2},{'˙PrJ TÒ˘ˆG¯BweCÏ[√H+.'}},{{'¿”ﬂÀ@'},{m=8},{'˝À@UWCÓG–ú‡ &ÊÃ^j.'},{5,60},{c=-4,st=5},{'˝À@iÓ“G˜EN—ÑZPEeÙ'}}},
},}R.EV=aH
R.EV=aH
local function b1(...)return(c.F[6055]or c.cold(6055,function()return e,az,a,P,i,E,w,K end))(...)end
local function fV(g,b)local m={}local function H(q,fI,e3)if q and q~=0 then m[#m+1]=e(fI,e3)..' '..(q>0 and'+'or'')..q end end
H(g.t,'–º–∏–Ω—É—Ç','minutes');H(g.e,'–±–æ–¥—Ä–æ—Å—Ç—å','energy');H(g.h,'–∑–¥–æ—Ä–æ–≤—å–µ','health');H(g.s,'—Å—ã—Ç–æ—Å—Ç—å','food');H(g.c,'$','$');H(g.r,'–ø–∞–π–∫–∏','rations');H(g.k,'—Å–æ—Å—Ç–æ—è–Ω–∏–µ –º–∞—à–∏–Ω—ã','vehicle')return m[1]and' ('..table.concat(m,', ')..')'or''end
function R.locked()return R.cur~=nil end
function R.start(...)return(c.F[6056]or c.cold(6056,function()return c,e,ar,az,a,j,R,i,w,A end))(...)end
local function bh(b,O)if not b.sky then b.sky=ar.make(b.path)end;return b.sky[O or b.i+1]or 1 end
local function aZ(b)return b.v and az.getVehicle(b.v)or nil end
function R.plan(...)return(c.F[6057]or c.cold(6057,function()return S,ar,az,a,j,E,w,A,aZ,bh end))(...)end
function R.town(b)local m=j.S(a.hero);local r=m and j.Cities()[m];return r and not r.ghost and m or nil end
local dd={{'ÒË s-t÷'},{'rE s[Q'},{'pF&pWRWÈ⁄'},{'A[-tÁ'},{'hË’ —ÑN'}}
local function X(...)return(c.F[6058]or c.cold(6058,function()return e,dd,D,az,a,j,R,E,A end))(...)end
function R.stop()local b=R.cur;if not b then return false end;return c.tx(function()X(b,b.msg);return true end)end
local function dt(f)if not f.alive and(f.deathCause==nil or f.deathCause=='exhaustion')then f.deathCause='road'end;if not f.alive then R.cur=nil end;return not f.alive end
function R.limit(b)return(b.m=='ride'and aZ(b)and aZ(b).kind=='car'and 24 or 22)*60 end
function R.go(...)return(c.F[6059]or c.cold(6059,function()return c,aH,e,az,a,j,R,b1,i,X,E,w,aZ end))(...)end
function R.answer(...)return(c.F[6060]or c.cold(6060,function()return c,aH,e,Z,D,a,R,b1,P,dt,i,fV,aZ end))(...)end
function R.rest(...)return(c.F[6061]or c.cold(6061,function()return c,e,a,R,b1 end))(...)end
local function fM(b)if R.town(b)then return nil,a.Trip and''or''end
if b.m=='ride'and aZ(b)and aZ(b).kind=='car'then return'ride'end
return a.person.tent and'tent'or'open'end
function R.night(...)return(c.F[6062]or c.cold(6062,function()return c,e,a,aI,R,P,dt,K,fM end))(...)end
function R.fuel(...)return(c.F[6063]or c.cold(6063,function()return e,az,a,R,aZ end))(...)end
function R.onward()local b=R.cur
if not b then return false end
local fK=b.seen
for W=1,90 do
if not R.go(b.sp or 1)then break end
if R.cur~=b or b.broken or b.ev or b.msg or b.seen~=fK or bh(b)~=bh(b,b.i)then break end
a.pause(3)end
return true
end
local function fG(...)return(c.F[6064]or c.cold(6064,function()return j end))(...)end
local function bS(t,G)local cW,bV=j.xy(t);local d4,d5=j.xy(G);local M=w(ai(cW-d4),ai(bV-d5));local f={}
for d=0,M do f[d+1]=1+A(cW+(d4-cW)*d/M)+A(bV+(d5-bV)*d/M)*a.cols end
return f
end
local et={rail='train',air='plane',bus='bus',lift='lorry'}function R.roll(...)return(c.F[6065]or c.cold(6065,function()return a,j,R,fG,bS end))(...)end
function R.tick()local L=R.film
if not L then return false end
L.wait=nil
local dy=E(#L.path/2)if L.ev and L.at+L.step>dy then L.ev=nil;L.at=w(1,dy);a.screen='scene';return true end
L.at=L.at+L.step
if L.at>=#L.path then return R.land()end
return true
end
function R.land()
local L=R.film;if not L then return false end
R.film=nil;a.err=L.err
local m=L.back or(j.S(a.hero)and'place'or'map')a.screen=L.ev and'scene'or m~='way'and m or j.S(a.hero)and'place'or'map'return true
end
function R.force(m)local L=R.film
if L then
if m=='way'then return nil end
if m=='scene'and not L.ev and a.Scene.q[1]then return nil end
if m~='scene'then L.back=m end
return'way'end
if R.cur and m~='way'and not(m=='hands'and R.cur.broken)then return'way'end
end
local function b9(L)if L.wait then return end
L.wait=true
local aB,T=pcall(function()return ctx:after(L.m=='air'and 500 or 420,function()
if R.film~=L or not L.wait or a.task then L.wait=nil;return end
a.run(function()return a.ready(a.act(R.tick))end,false)end)end)L.hand=not aB or T==false
end
local function dZ(...)return(c.F[6066]or c.cold(6066,function()return ar,a,j,w,K end))(...)end
local function cA(g,y,cH,q,C)a.text(g,y,cH,130,15);a.box(g+120,y+2,98,12);local h=E(94*P(q,0,C)/C);if h>0 then a.ink(g+122,y+4,h,8)end
end
ah.add('way',{'˝'},{'˝A~A»E∆G˛*X —çtXoVËS.'},
{'ıLTCX:^K√ÿ~AÓDHG–ëDC+M„C~F€“BAhSG˚¿hJ¸PNˇ ~iBfF˚¯Œ¸uL@ŸMoHG¿XBoL¡:P^Œ‹YY¡ =@CAfÔ eCEAÿqNTÃFKO[~A‡QÃG˚˝Ew¸ ¡Ms CXZFKË≈K+wT[OÙ'},
{'ızeCDˆ[ˆFÍAAKXG–òX qrMM… S∆.'})local function e_(...)return(c.F[6067]or c.cold(6067,function()return e,et,D,a,j,R,E,w,K,b9,dZ end))(...)end
local function aq(...)return(c.F[6068]or c.cold(6068,function()return c,aH,e,dd,ah,ar,D,az,a,j,R,e_,E,cA,A,aZ,dZ,bh end))(...)end
R.wx,R.apply=bh,b1
c.reg('way',{
reset=function()R.cur,R.film=nil,nil end,extra=function()return{c=R.cur}end,setExtra=function(g)R.cur,R.film=g.c,nil end,screens={way=aq},})
end
do
local a=c.V
local E,K,w,A,P=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local e,am=a.L,a.roll
local j,S,bY,eh,B,as,Z=a.World,a.Hero,a.House,a.Home,a.Pen,a.Iso,a.Odds
local l,ay=a.Street,a.EduLaw
local bj,i=l.kit,a.Scene.dice
local function D(q)return e(q[1],q[2])end
local function z()return a.elapsed or 0 end
local bX={{{'˝ZWBN'},{4,3},{{2,1},{3},{2,2},{4},{1,1,1}},{'kitchen','living','work','empty'},{'nursery','empty','living'}},
{{'˛…B+ ◊√'},{6,5},{{3,2},{3,3},{4},{5},{2,2,1}},{'shop','kitchen','empty','living'},{'living','books','nursery','kitchen'}},{{'˝Zz€N'},{4},{{3,3},{4,2},{4,3},{3,2,1}},{'office','kitchen','living','bath','garage'},{'books','office','nursery','living'}},
{{'˙wÌ—ÑhS·'},{7},{{4,4},{4,3,2},{5,4},{3,3,3},{5,3,1}},{'living','kitchen','garage','bath','gym','office'},{'office','books','living','nursery','gym','bed'}},}l.DWELL=bX
local cm={hall={3,{'ÈMARIÂS≈J€'},{'LQÁFAwCoXƒ «À'}},
kitchen={8,{'LÕCÁFXoƒ·'},{'ÒË «KFÂ«CÀˆÊ'}},living={12,{'SÕCf'},{'K ÂN]NËe'}},
bed={24,{'QË „˘j'},{'fWBFZ^ Ï Z'}},books={14,{'DhÕ*Qf^ Y& w’Z'},{'@A DNO˘jFoUC˚∆dD¸'}},
office={30,{'√ÍMK D√^VU'},{'QËAËw“˘'}},nursery={3,{'√~S-KH¡dÔj DJERU√'},{'ˆ÷*q˘FW¡ qTBÈV'}},
work={10,{'+p ’˘UP Q'},{'HVFe*A€Õ'}},shop={18,{'÷«ËÂ∆C-K '},{'eËuLQ'}},
gym={6,{'ÀÌBeC∆'},{'¡ÁCLQA €N—ÑZ'}},bath={4,{'—Ñ◊√zUFKAKÕ'},{'L+[O˘'}},
garage={11,{'D«@iASODN'},{'—ÑBÂeFU'}},empty={9,{'eËDÊursFo≈ÈV'},{'So“˘Z ÌD@'}},
}local function dO(d)return d=='hall'and e('¿')or eh.roomName(d)end
function l.plan(...)return(c.F[6069]or c.cold(6069,function()return bX,a,E,z,am end))(...)end
local function ds(T)local h=0;for W,aX in ipairs(T)do h=h+#aX end;return h end
local function aL(s,O)for L,aX in ipairs(s.b.r)do if O<=#aX then return L,O end;O=O-#aX end end
local function cN(s,L,b)local h=b;for d=1,L-1 do h=h+#s.b.r[d]end;return h end
function l.near(s,O)local L,b=aL(s,O);local ad,aX={},s.b.r[L]if b>1 then ad[#ad+1]=O-1 end;if b<#aX then ad[#ad+1]=O+1 end
for W,g in ipairs(s.b.st[L]or{})do if g==b then ad[#ad+1]=cN(s,L+1,b)end end
for W,g in ipairs(s.b.st[L-1]or{})do if g==b then ad[#ad+1]=cN(s,L-1,b)end end
return ad
end
local function fn(s,t,G)for W,d in ipairs(l.near(s,t))do if d==G then return true end end end
function l.onward(t,G,s)s=s or l.get().h
if t==G then return t end
local aT,V={[t]=t},{t}for W,T in ipairs(V)do for W,d in ipairs(l.near(s,T))do if not aT[d]then aT[d]=T;V[#V+1]=d end end end
if not aT[G]then return t end
while aT[G]~=t do G=aT[G]end
return G
end
local function cG(s,O)local L,b=aL(s,O);return s.b.r[L][b]end
a.Rules.add('burgle',{'–ß '},{'˙AZQF⁄I˘@dCA÷AL’uhˆzENV.'},{'¯TCoŸ=ˆˆ ZQFwiL]ÍA=ˆMZQF∆O˘i—ç·G–¢*wÌqO BXFÓDÊ*XFÿMHG–ójTFA VÃG–õC^J≈ASVFÿ^M^JÙ'},
{'˙MBuHV[A¡Mo^ jKÔDVTy]QF⁄Q[~ANÃG˜uLœE—ç·BÿAAÂdFÿ—çtdG¯BNVC”VÃPyIZ.'})
function l.scout(d)local v=j.S(a.hero)if not v or d>j.Cities()[v].class+1 then a.err=e('–¢ÁzZU yIV.');return false end
l.look=d;a.screen='houses';return true
end
function l.burgle(...)return(c.F[6070]or c.cold(6070,function()return c,bj,e,l,a,j,z end))(...)end
local function e1(...)return(c.F[6071]or c.cold(6071,function()return bX,bY,e,l,D,a,j,ds end))(...)end
function l.enter(...)return(c.F[6072]or c.cold(6072,function()return c,e,l,a,ds,i,cG,A end))(...)end
local function dE(s,aQ)local f=a.person
s.over=true;bj.warm(s.c,aQ and 14 or 7);bj.take(f,s.got)if s.got>0 then bj.name(aQ and 1 or 3)end
s.case=bj.caught(s.c,e('˛NBEZZ'),40+s.got,12+s.k*4,aQ and 35 or-12)a.log(e('¯'),e('–ßÏ*ZG–£y@Eo')..a.dollars(s.got)..'.')
end
local function cT(...)return(c.F[6073]or c.cold(6073,function()return e,l,w,K end))(...)end
local function dM()return A(Z.s(3)*0.8+S.craftLevel(a.person,24)/16+(Z.has('soft')and 4 or 0))end
local function bC(s)return not s or s.over or s.met end
function l.step(...)return(c.F[6074]or c.cold(6074,function()return c,e,l,a,bC,i,fn,cG,w,aL,dM,dO,cT end))(...)end
function l.search(...)return(c.F[6075]or c.cold(6075,function()return c,e,cm,l,D,a,bC,i,cG,w,dM,A,cT end))(...)end
function l.still()local s=l.get().h;if bC(s)then return false end;return c.tx(function()s.note,s.say=e('ıijLÚATVCÏC.'),nil;cT(s,0);return true end)end
function l.out(...)return(c.F[6076]or c.cold(6076,function()return c,e,l,Z,a,bC,dE,w,aL end))(...)end
function l.awake(...)return(c.F[6077]or c.cold(6077,function()return c,ay,bj,e,l,Z,a,P,i,E,dE,w,z,aL end))(...)end
local bJ
local function fE(s)
local a6=s.up==2 and not s.over and s.own
local aV=s.k..':'..s.b.n..':'..s.c..':'..s.at..':'..s.own..':'..s.up..(s.over and 1 or 0)..(s.got>0 and 1 or 0)..(s.dog or 0)if bJ and bJ.k==aV then return bJ.out end
local cY=bY.BASE
local ad=bY.build(s.b,s.c,function(T,an,aP,d3)
local function aw(O)local L,b=aL(s,O);return d3+(b-1)*an,cY-(L-1)*aP end
local dV=K(56,aP-10)if not s.over then
local g,o=aw(s.at)B.man(g+an/2-(s.at==s.own and an*0.24 or 0),o-4,dV,{coat=1,hat='cap',arms={16,48,-15,40},hold=s.got>0 and function(bz,R)B.ball(bz(-18),R(44),7,3)end or nil})
end
local g,o=aw(s.own)if a6 then B.man(g+an/2+(s.at==s.own and an*0.2 or 4),o-4,dV,{coat=2,legs=2,hat='scarf',fem=true,face=-1,arms={24,62,-14,46},hold=function(bz,R)for d=0,7 do local t=d*0.785;B.path({bz(26)+math.cos(t)*8,R(60)+math.sin(t)*8,bz(26)+math.cos(t)*16,R(60)+math.sin(t)*16})end;B.ball(bz(26),R(60),5,2)end})
elseif not s.over then
B.ball(g+17,o-22,4,2)if s.up==1 then for d=0,2 do B.path({g+24+d*8,o-32-d*4,g+28+d*8,o-37-d*4,g+32+d*8,o-32-d*4})end
else for d=0,2 do local t,G=g+26+d*9,o-36-d*8;B.path({t,G,t+6,G,t,G+6,t+6,G+6})end end
end
if s.dog then local au,q=aw(s.dog);B.shape({au+an-34,q-4,au+an-34,q-13,au+an-16,q-14,au+an-14,q-21,au+an-6,q-19,au+an-6,q-13,au+an-11,q-11,au+an-11,q-4},1)end
a.pause(3)for L,aX in ipairs(T)do for b=1,#aX do
local t,G=d3+(b-1)*an,cY-(L-1)*aP
if b<#aX then B.shape({t+an-4,G-42,t+an+4,G-42,t+an+4,G-3,t+an-4,G-3},2)end
for W,V in ipairs(s.b.st[L]or{})do if V==b then
local h=7;local H,r=K(34,an*0.42),aP/h;local m=t+an*0.5
B.shape({m+H-12,G-aP-2,m+H+8,G-aP-2,m+H+8,G-aP+3,m+H-12,G-aP+3},2)local f={m,G-3};for d=1,h do f[#f+1]=m+(d-1)*H/h;f[#f+1]=G-d*r;f[#f+1]=m+d*H/h;f[#f+1]=G-d*r end
for d=h,1,-1 do f[#f+1]=m+d*H/h;f[#f+1]=G-d*r+r*1.7>G-3 and G-3 or G-d*r+r*1.7 end
B.shape(f,4)
end end
end end
end,function(g,y,an,aP,L,b)local O=cN(s,L,b)if not s.over and O~=a6 and O~=s.at then B.slope(g+3,y+3,an-6,aP-6,8)end
end)bJ={k=aV,out=ad}return ad
end
local function aq(...)return(c.F[7001]or c.cold(7001,function()return c,bX,bY,as,e,l,D,a,bC,K,fE,aL,dO,A end))(...)end
c.reg('night',{reset=function()bJ,l.look=nil,nil end,screens={burgle=aq,houses=e1}})
end

end