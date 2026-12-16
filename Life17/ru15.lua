local r=L17
do
local a=r.V
local G,ac,K,M,H=r.math.fl,r.math.min,r.math.max,r.math.round,r.math.clamp
local b,aE=a.L,a.roll
local k,ar,er,L,am=a.World,a.Civic,a.Items,a.Town,a.Biz
local function J(C)return b(C[1],C[2])end
local aT=36
local x={pick=nil}a.Ward=x
local b6={{'˘'},{'Îj'},{' '},{''}}local c1={{'–†'},{'–õ'},{'–ì'},{'˜'},{'–ëı'},{'˛'}}
local c0={{'˜'},{'–ó'},{'ˆ'},{'¸'},{'¿'},{'˙'}}local cV={{'ˆ¡'},{'¿'},{'–ú˘'},{'˜'},{'–Æ'},{'–Ø'}}
function x.count(h)return L.districts(k.Cities()[h])end
local function bW(h,j)local s=x.count(h)if s<2 then return 0 end
local A=aE(h*37,981,100)<=45 and 1 or 1+aE(h*41,982,s-1)local q=aE(h*43,983,s-1)local d=(A+q-1)%s+1
return j==A and 1 or j==d and-1 or 0
end
function x.name(h,j)local s=x.count(h)if s<2 then return b('˛')end
if j==1 then return b('–¶')end
local A=bW(h,j)local d_=A>0 and c1 or A<0 and c0 or cV
return J(d_[(aE(h*47,984,6)+j)%6+1])end
function x.kind(j)return J(b6[j]or b6[4])end
function x.of(l)return G((l-1)/aT)+1 end
function x.base(h,j)local i=k.Cities()[h]local d0=i.d and i.d.poor and i.d.poor/K(1,i.d.pop or 1)or 0.3
local C=4.2+(i.class or 1)*0.6-d0*3+bW(h,j)*3+aE(h*53+j,985,3)-2
return H(M(C),1,10)end
function x.shift(h,j)return bW(h,j)*3 end
local bQ={}function x.info(h,j)local al=L.plan(h)local u=bQ[h..':'..j]if u and u.plan==al then return u end
u={plan=al,houses=0,works=0,land=0,police=false,smoke=0,green=0}bQ[h..':'..j]=u
local P,s,bn=0,0,0
for l=(j-1)*aT+1,ac(al.n,j*aT)do
local w=al[l]local B=w.t=='own'and w.o
local e=w.t=='obj'and w.open and w.k or B and B.k=='m'and not B.w and(tonumber(B.s)or B.s)or w.t
if w.t=='house'then u.houses=u.houses+1;P=P+(w.c or 5);s=s+1
elseif w.t=='obj'then u.works=u.works+1;P=P+(w.open and L.grade(h,w.k,w.u)or 2);s=s+1
elseif w.t=='ruin'then bn=bn+1;u.land=u.land+1;P=P+1.5;s=s+0.5
elseif w.t=='free'or w.t=='wood'or w.t=='field'or B and(B.k=='lot'and(not B.b or B.b~='house'and B.b~='bld')or B.k=='clear')then u.land=u.land+1
else u.works=u.works+1 end
if e==4 then u.police=true elseif e==13 or e==15 or e==18 then u.smoke=u.smoke+1 elseif e=='park'or e=='sq'or e==12 or e==9 then u.green=u.green+1 end
if B and B.k=='shop'then u.smoke=u.smoke+1 end
end
u.cond=H(M(P/K(1,s)),1,10)u.wealth=H(x.base(h,j)+ac(1,u.green)-(u.smoke>=3 and 1 or 0)-(bn>=12 and 2 or bn>=8 and 1 or 0),1,10)local i=k.Cities()[h]u.safe=H(M((i.d and i.d.safe or 5)+(u.wealth-5)*0.5+(u.police and 1 or 0)),1,10)
return u
end
function x.word(Z)return Z>=9 and b(' ')or Z>=7 and b('')or Z>=5 and b('s+E’DQT')or Z>=3 and b('')or b('ˇ')end
function x.land(h,l)local j=x.of(l);return(0.7+0.06*x.base(h,j))*(j==1 and x.count(h)>1 and 1.1 or 1)end
local function bb(t)for l,w in pairs(L.own[t.cid]or{})do if w.f==t.id and w.k=='firm'then return l end end
end
function x.firm(t)if not t.id then return t.d or 1 end
local l=bb(t)if not l then L.settle(t.cid);l=bb(t)end
return H(l and x.of(l)or 1,1,x.count(t.cid))
end
function x.trade(t)local j=x.firm(t);local l=t.id and bb(t)return(0.8+0.04*x.info(t.cid,j).wealth)*(l and 1+(L.address(t.cid,l)-1)/3 or 1)end
function x.raid(t,j)local h=t.cid
local i=k.Cities()[h]local u=x.info(h,j or x.firm(t))local d8=a.Street and a.Street.get()or{cop={},turf={}}
local ag=a.Power
return a.Odds.calc(8,{{(u.wealth-5)*3,u.wealth>5 and{' '}or{'s«^J'}},{((i.d and i.d.safe or 5)-5)*2,{'L’Èj'}},{(ag.law(h)-5)*0.8,ag.law(h)>5 and{'DG~DJY'}or{'À^pW'}},
{u.police and 6 or 0,{'‰Du’'}},{a.Street and a.Street.heat(h)/6 or 0,{' ˇ'}},{ag.paid(h)and-12 or 0,{'YMOuLœ˘BÂe'}},{ag.roofed(h)and-9 or 0,{'—ç Î‹oV'}},
{-(d8.turf[h]or 0)/12,{'˘ '}},{((t.level or 1)-1)*2,{'[^J·'}},{k=4,w=-0.6},{k=6,w=-0.6},},1,60)end
function x.open(h,aZ,j)local R,t
if aZ==6 and a.Under then R,t=a.Under.openBookie(h,false,am.start(6))else R,t=am.openNew(h,aZ,am.start(aZ))end
if not R then return false,t end
a.Power.settle(am.firms[#am.firms],{d=j})return true
end
function x.moveCost(t)return K(20,M(am.FORMATS[t.fmt][4]*0.25))end
function x.move(t,j)local d,s=a.person,x.moveCost(t)if d.cash<s then return false,b('¯CQ÷')..a.dollars(s-d.cash)..'.'end
local br=bb(t)return r.tx(function()if br then L.own[t.cid][br]=nil;L.touch()end
if not a.Power.settle(t,{d=j})then if br then L.own[t.cid][br]={k='firm',f=t.id};L.touch()end;a.err=b('–¢]+K….');return false end
d.cash=d.cash-s
a.log(b('˛'),t.name..b('&UU^€F')..x.name(t.cid,j)..'.')return true
end)end
local function dE()for s,t in ipairs(am.firms)do if x.pick and t.id==x.pick.id then return t,s end end end
local function dx()
local B=x.pick
local t=B and B.id and dE()local Q=k.S(a.hero)local h=t and t.cid or Q
local i=h and k.Cities()[h]if not B or B.id and not t or not i or i.ghost then a.screen='business';return end
local as=am.FORMATS[t and t.fmt or B.fmt]local bz=t and x.firm(t)a.header(t and b('–†√u»À◊')or b('ˆ TW]Jhf‹?'),(t and t.name or b(as[2],as[3])..' ¬∑ '..a.dollars(as[4]+am.start(as[1])))..' ¬∑ '..k.title(i))
local s,c=x.count(h),76
for j=1,s do
local u=x.info(h,j)local bT,a4=x.raid(t or{cid=h,level=1},j)a.card(8,c,464,88,function()if not t then
a.confirm(b('˙‹I+pWUCÕ?'),b(as[2],as[3])..', '..x.name(h,j)..'. '..b('–†√u»À◊È+Õı ')..bT..b('%. –¶ ')..a.dollars(as[4]+am.start(as[1]))..'.',function()
local R,n=x.open(h,B.fmt,j)if R then a.open('business',1)else a.err=n end
end,b('˙'))elseif j==bz then a.err=b('˛PEÔCŒ.')elseif Q~=h then a.err=b('¿N€ YE*…FA◊Èz]jÒ')
else a.confirm(b('¿N€BÕ?'),x.name(h,j)..b('Fiu»Àd')..bT..b('%È+ÕıH¿XXFUIB[‰O&')..a.dollars(x.moveCost(t))..'.',function()local R,n=x.move(t,j);if not R then a.err=a.err or n end end,b('¿'))end
end)if j==bz then a.ink(8,c+6,6,76)end
a.bold(22,c+7,x.name(h,j)..(s>1 and j>1 and' ¬∑ '..x.kind(j)or'')..(j==bz and b(' ¬∑ ')or''),330,20)a.bold(360,c+5,bT..'%',102,26,true)a.text(22,c+35,b('˛ ')..u.wealth..b(' ¬∑  ')..u.cond..b(' tL’u')..u.safe,440,17)
a.text(22,c+60,#a4>0 and a.Odds.why(a4,3)or'',440,16)c=c+94
end
c=c+6
local ag=a.Power
local a0=a.Politics.mayorCid==h
if Q==h then
a.btn(8,c,464,54,b('¯MOuLœ˘&')..(ag.paid(h)and b('*o^Dj+')or ag.knownChief(h)==false and b('')or b('L=„S')),function()ag.go({k='chief',back='shady'})end)
if not a0 then a.btn(8,c+60,464,54,b('–ú—ç: ')..(ag.roofed(h)and b('Î‹o÷ˇ¡ +^')..ag.roofed(h)or ag.known(h)==false and b('')or b('L=„S')),function()ag.go({k='roof',back='shady'})end)end
c=c+124
end
if c<620 then a.wrap(b('ˆ Q]JhQK[F‘BMıÌ‰ˇHˆ sU]OƒO‡EhÕ.'),c,444,22,3)end
a.bottom(function()if t then a.open('business',1)else a.open('business',3)end end)
end
function x.choose(aZ)x.pick={fmt=aZ};a.screen='shady'end
function x.risk(t)x.pick={id=t.id};a.screen='shady'end
local function dY(w)if w.t=='own'then return w.o.k=='m'and 3 or(w.o.k=='lot'or w.o.k=='clear')and 99 or 1 end
if w.t=='obj'then return ar.private(w.k)and 4 or 2 end
if w.t=='house'then return 5 end
if w.t=='free'or w.t=='wood'or w.t=='field'or w.t=='ruin'then return 99 end
return 2
end
function x.list(h,j)local al,z=L.plan(h),{}for l=(j-1)*aT+1,ac(al.n,j*aT)do
local q=dY(al[l])if q<99 then z[#z+1]={i=l,s=q,c=al[l].c or 0,k=al[l].k or 0}end
end
table.sort(z,function(o,y)if o.s~=y.s then return o.s<y.s end;if o.k~=y.k then return o.k<y.k end;if o.c~=y.c then return o.c>y.c end;return o.i<y.i end)return z
end
local function dQ(h,l,w,a8)local q
if w.t=='obj'then
if not w.open then q=b('')else local O=L.grade(h,w.k,w.u);q=b(' ')..L.word(O)..', '..O..'/10'end
elseif w.t=='house'then q=b(' ')..L.word(w.c or 5)..', '..(w.c or 5)..'/10'elseif w.t=='own'then q=w.o.w and b('DGTF+ÕI')..w.o.w or w.o.k=='m'and b('LDG@ j')or b('')
else q=w.t~='hall'and w.t~='park'and w.t~='church'and b('')or b('')end
if a8[l]then q=q..b(' t∆”¡ﬂ')end
local B=w.t~='own'and a.Owner.of(h,l)if B and not B.town then q=q..' ¬∑ '..B.name end
return q
end
local function dB()local h=L.cid or k.S(a.hero)local i=h and k.Cities()[h]if not i then a.screen='map';return end
L.settle(h)local s=x.count(h)a.header(k.title(i)..b(': '),b('EJYFYSCBSC*À+'))
local aw={}for j=1,s do aw[j]=x.name(h,j)end
a.tabs(aw)local j=a.filter
L.d=j
if i.ghost then a.wrap(b('–óŒIOƒh¡.'),212,444,26);a.bottom(a.go('town'));return end
local u=x.info(h,j)a.bold(16,212,b('–† ')..x.word(u.wealth)..(s>1 and', '..x.kind(j)or''),290,19)
a.btn(312,206,160,42,b('˜ ‚Ä∫'),function()a.open('town_sum',1)end)a.bar(246,b('˛'),u.wealth);a.bar(272,b('˛'),u.cond);a.bar(298,b('¿'),u.safe)a.text(16,327,b('–ñ  ')..u.houses..b(' tz ”O^')..u.works..b(' tD … ')..u.land,448,16)
local z=x.list(h,j)local al,a8=L.plan(h),{}if h==k.S(a.hero)then a8=a.Owner.notice(h)end
local o,y=a.pager(718,#z,6)for e=o,y do
local l=z[e].i
local c=352+(e-o)*60
a.card(8,c,464,55,function()L.show(h,l);L.back=nil end)a.bold(18,c+6,L.nameOf(h,l),420,19)
a.text(18,c+31,dQ(h,l,al[l],a8),420,16)a.bold(446,c+12,'‚Ä∫',22,26)end
a.bottom(a.go('town'))end
function x.show(h,j)L.cid=h;a.open('wards',j or 1)end
r.reg('ward',{reset=function()x.pick,bQ=nil,{}end,screens={wards=dB,shady=dx}})
end
do
local a=r.V
local G,ac,K,M,H=r.math.fl,r.math.min,r.math.max,r.math.round,r.math.clamp
local b,aE=a.L,a.roll
local k,D,aV,a7=a.World,a.Hero,a.Scene,a.Week
local aY=aV.dice
local function J(C)return b(C[1],C[2])end
local function T()return a.elapsed or 0 end
local S={{{'¸—Ñ'},160,26,1,0,{{'¿GBB‰'},{'˙sd~J'},{'¸—ÑCBG«'},{'–† '}},9},{{'¿i·NT'},90,15,1,0,{{'¸jT~DiT'},{'–ó'},{'–ëS¡ BUwD'},{'¿ETC M'}},2},
{{'–ì˘'},700,92,2,0,{{'˛¡  '},{'˜Ù«CWQ'},{'¯NAR’'},{'˛~W·Gw«'}},9},{{'¸'},900,120,2,1908,{{'¸'},{'˛JAEÓp'},{'¿ '},{'˜TÍ~V'}},23},
{{'˜ '},520,70,2,0,{{'–ìjÊCUwD'},{'–†·⁄q∆[OÙ'},{'–¶edB»—äO'},{'–§'}},15},{{'¿'},600,80,1,0,{{'–úPIB€'},{'–ú[EEJ'},{'–õ  '},{'ÛABLÊ'}},19},
{{'–§'},350,48,1,0,{{'¸Z—ÑPIB'},{'–ú  '},{'–Ø  ¡'},{'–¶'}},8},{{'–†'},1100,142,3,0,{{'–ú„WCeı'},{'˜ŸJ~Â'},{'–úÍBŸ˘'},{'˙sd~Õ= ı'}},20},
{{'¿'},140,23,1,0,{{'–ß¡ '},{'–ë  ı'},{'–¢„d*pT'},{'¿  '}},20},{{'¸—Ñ'},240,37,2,0,{{'¸≈Ê^BDG'},{'˜ [W]BV'},{'¸—Ñ  '},{'–ì„^WÀ'}},20},
{{'–ú'},320,45,1,0,{{'–•F[FÊ'},{'˙  '},{'ˆ¡  '},{'¿XBBÀ’D'}},9},{{'–ë-˘'},1900,225,3,1925,{{'–êwQdBUŸi'},{'˜J=C»ˇ…o'},{'–òeNdBN¡OÊ'},{'–úPÊC—ÑFEWQ'}},11},
}local v={l={}}local _={}a.Serv=_
_.KIND=S
function _.list()return v.l end
local function aQ(f,w)return(aE(f.c*13+f.k*7,861+a.year*12+a.current(),4)+w*(f.c%2==0 and 1 or 3))%4 end
local function cG(f)local s=0;for W,g in ipairs(v.l)do if g~=f and g.k==f.k and g.c~=f.c then s=s+1 end end;return s end
function _.cost(f)return M(S[f.k][2]*0.6*f.v)end
function _.week(f,ec)local j,i=S[f.k],k.Cities()[f.c]local au=ac(1.5,0.55+i.class*0.17+((i.d and i.d.care or 5)-5)*0.03)local dU=a.Civic.econState(i).id
if dU=='decline'then au=au*0.7 end
if a.Past and a.Past.ruinLevel(f.c)>20 then au=au*0.45 end
local dP=({0.6,0.9,1.15,1.4})[aQ(f,f.o)+1]*(1-ac(5,f.same or 0)*0.07)local d4=f.k==7 and({0.5,0.5,0.6,0.8,1,1.1,1.2,1.5,1.6,1.2,0.8,0.5})[a.current()]or 1
local bL=j[3]*0.85*(0.75+f.v*0.25)*au*dP*d4*(0.4+f.r/100)*(1+ac(4,cG(f))*0.12)*(1+D.craftLevel(a.person,j[7])/400)
if not ec then bL=bL*(80+aY(40))/100 end
local bS=j[3]*0.7*(0.8+f.v*0.2)+(f.m and 6+j[3]*0.1 or 0)if a.Block.has(f.c)then bS=bS*0.85 end
return M(bL),M(bS)end
function _.open(e,cp)local d,h=a.person,cp or k.S(a.hero);local j=S[e];local i=k.Cities()[h]
if i.class<j[4]then a.err=b('–óŒIœW]MEıH¯Ôe j L[Ò');return false end
for W,f in ipairs(v.l)do if f.c==h and f.k==e then a.err=b('–¢WCRqŒIÔC….');return false end end
if#v.l>=30 then a.err=b('–¢i˘ psO^ÔC.');return false end
if d.cash<j[2]then a.err=b('¯CQ÷')..a.dollars(j[2]-d.cash)..'.';return false end
return r.tx(function()d.cash=d.cash-j[2];v.l[#v.l+1]={k=e,c=h,v=1,r=40,o=1,same=0,y=a.year,m=cp and true or nil}
a.log(b('˜¡ '),J(j[1])..', '..k.title(i)..b('&ÚBf‹.'));if a.Past then a.Past.add(J(j[1])..b('&w¡ ÕEyjC')..k.title(i)..'.')end
v.i=#v.l;return true
end)end
function _.stand(f)
local d=a.person
if k.S(a.hero)~=f.c then a.err=b('ÿsOCyjC')..k.title(k.Cities()[f.c])..'.';return false end
if f.day==T()then a.err=b('˜‡XRdŒIÔCœ.');return false end
if d.energy<20 then a.err=b('¯÷@ Qﬂ.');return false end
if not a7.spend(120)then return false end
return r.tx(function()f.day=T();d.energy=d.energy-12;f.r=ac(100,f.r+3)local y=1;for w=2,4 do if aQ(f,w)>aQ(f,y)then y=w end end
f.hint={m=a.year*12+a.current(),o=y}a.err=b('Û=„@BqıHˆ —çZ]Œ˘CCfKXU&')..a.lower(J(S[f.k][6][y]))..'.'
return true
end)end
local function aJ()return v.l[v.who or 1]end
local function d1(s)local f=aJ();if f then f.r=H(f.r+s,5,100)end end
aV.ext.hrep=function(W,C)d1(C);return b('˛»GC~psO~')..(C>0 and'+'or'')..C..'.'end
aV.add({sv_rat={t={'–ìDIqwD'},x={'¿›sBMAKIB“÷ÀH¿œÍÕ÷Fƒ—çƒoA.'},o={
{{'˛ ^~B…'},{hrep=6,mood=8},{'–ï¡ =K¸ÀJH¯A+¡ ÎXKfV.'}},{{'Û WAt$3'},{cash=-3,hrep=3},{'¸KP ’]qıH–¢I wÒ'}}}},
sv_debt={t={'ˆ '},x={'˜Ÿ‹^SPIV^Œ˘ QK˚pJ˝H˙⁄p√o÷¡ÈVJIBBJrhﬂ.'},o={{{'¿„ ¡'},{hrep=8,cash=-6,honor=1},{'¯EŒI‡E^ÀqÎ¡ RH¸Àq1890 X.'}},{{'Û∆ÏpQS'},{cash=6,hrep=-5},{'ÿQ@ “VFD[WF€ ”.'}}}},
sv_insp={t={'¿GÚT'},x={'–òZ ∆¡ M˘]ELFLfP *M˘FLZ]*oH¿M˘ DH–òZ JDGe.'},o={
{{'–£DÏA¡KpsO'},{hrep=2,dirt=2},{'ˆ CL@›IÓ=E˚»J˘=˝.'}},{{'–ñ EW˘'},{stress=6,hrep=5},{'¯BXr+ÚÃı pﬁıRRŒH–òJ@BBVP.'}}}},
sv_star={t={'–óYOZD'},x={'ÿA…Y~˘FPAyrBL∆@AOWEhQH–£ Ú^ÔCjuP=.'},o={
{{'ÿ‹IÚ'},{hrep=10,mood=6},{'˙*J√MI*D+H˜erIh“ı.'}},{{'¿DÏ E[Àz'},{cash=40,hrep=-10},{'˙*AN€ Âı BPA» —çZ]Œı.'}}}},
sv_flood={t={'–¢'},x={'¿GMEzHˆXAEˇWfÂFLVSPBLBUBB∆[ı.'},o={{{'ˆ ·DNAt$12'},{cash=-12,hrep=3},{'–úDN LO BDMÌEp‹.'}},{{'–ß '},{energy=-18,skl=1,hrep=-2},{'–¢IYÀHÛZ]YÀIZJ.'}}}},
sv_rival={t={'¸'},x={'¯∆yf‹›IZ‘ŸWCCpsOH˛CpYŒBCH–•⁄·÷o]zW.'},o={{{'Û· yf÷BD '},{energy=-12,hrep=7},{'–ßN€ Œ˘ ⁄Î¡ R]LVSP]BDMÌ=[e.'}},{{'˜Ï˘e'},{cash=-15,hrep=3},{'˙⁄ZH–ìj Œ˘ @ ≈JU.'}}}},
sv_wed={t={'˜'},x={'¿GﬂKÎﬁIor*DEP=HÿJH¯…AÔC◊JÀFCÀQ.'},o={{{'ˆ'},{cash=32,energy=-25,hrep=6},{'¿ÀMBFı‰~LoJH–•M@B.'}},{{'˙T qLJOÙ'},{hrep=-1,stress=-2},{'˙‹rLŒ@B*UC….'}}}},
})local b5={'sv_rat','sv_debt','sv_insp','sv_star','sv_flood','sv_rival','sv_wed'}local function eo(d,aO)if not d.alive then return end
local P=0
for e=#v.l,1,-1 do local f=v.l[e]local o,y=_.week(f);f.last=o-y;P=P+o-y
f.same=(f.was==f.o)and ac(5,(f.same or 0)+0.5)or 0;f.was=f.o
local dG=aQ(f,f.o)f.r=H(f.r+({-2,0,1,2})[dG+1],5,(k.S(a.hero)==f.c or f.m)and 100 or K(45,f.r-2))if f.m and f.r<80 and aY(3)==1 then local aG=1;for w=2,4 do if aQ(f,w)>aQ(f,aG)then aG=w end end;if aY(3)>1 then f.o=aG end end
end
if P>250 then P=P-M((P-250)*0.35)end
v.sum=P
if P>=0 then d.cash=d.cash+P;if aO and P>0 then aO.earned=(aO.earned or 0)+P end
else
local cE=-P
if d.cash>=cE then d.cash=d.cash-cE
else d.cash=0;local Z=1;for e,f in ipairs(v.l)do if(f.last or 0)<(v.l[Z].last or 0)then Z=e end end
local f=table.remove(v.l,Z);local q=J(S[f.k][1])..', '..k.title(k.Cities()[f.c])..b('&+]QSFpsOCp‹›.');a.log(b('˜¡ '),q);if aO then aO.stopReason=q end end
end
if a.noEvents or aV.q[1]or T()<(v.next or 0)then return end
for e,f in ipairs(v.l)do if f.c==k.S(a.hero)and aY(4)==1 then v.who=e;v.next=T()+28;aV.push(b5[aY(#b5)],{c=f.c});return end end
end
local function df()local d,ax=a.person,v.net
a.header(J(S[ax][1])..b(': '),b('—Ñ@MdE^DJ+'))
a.btn(8,76,464,50,b('˛zCpsOCV'),function()local s={};for W,g in ipairs(v.l)do s[g.k]=(s[g.k]or 0)+1 end;for m=1,#S do local e=(ax+m-1)%#S+1;if(s[e]or 0)>=2 then v.net=e;a.page=1;return end end end)a.text(16,136,b('–¢]JrJf÷ÁH˜w ı^Y÷.'),448,17)
local z,dN={},k.C(a.hero)for F,i in ipairs(k.Cities())do if not i.ghost and i.country==dN and i.class>=S[ax][4]then local cw;for W,g in ipairs(v.l)do if g.c==F and g.k==ax then cw=true end end;if not cw then z[#z+1]=F end end end
local o,y=a.pager(628,#z,7)
if#z==0 then a.wrap(b('ˆ —çZ^DJhdÔC€H˙DMIpJO˘.'),180,444,26)end
for B=o,y do local F=z[B];local i=k.Cities()[F];local c=166+(B-o)*64
a.btn(8,c,464,58,k.title(i)..' ¬∑ '..a.Civic.econState(i).tag..' ¬∑ '..a.dollars(S[ax][2]),function()a.confirm(b('˙‹I—Ñ@M?'),J(S[ax][1])..', '..k.title(i)..'. '..a.dollars(S[ax][2])..'.',function()_.open(ax,F);v.i=nil end,b('˙'))end)end
a.bottom(function()v.far=nil end)end
local function c8()if v.far and v.net then return df()end
local d,h=a.person,k.S(a.hero);local i=h and k.Cities()[h]if i and i.ghost then h=nil end
a.header(b('–ó'),b('≈DJ«F·«FÊUF—Ñ√'))
a.bold(16,84,b('–òZ +Õ&')..a.dollars(v.sum or 0),448,20)a.text(16,114,b('¸^Œ˘ j ÷w‡H˜JoÒ'),448,18)a.tabs({b('–ú'),b('˙')})
local f=v.i and v.l[v.i]if a.filter==1 and f then
local j=S[f.k];local o,y=_.week(f,true)a.bold(16,210,J(j[1])..', '..k.title(k.Cities()[f.c]),448,21)a.bar(240,b('˛ '),f.r,100)a.text(16,268,b('–ñ¡]A+Õı ')..a.dollars(o)..b('FJXd')..a.dollars(y)..(f.last and b('F∆À~')..a.dollars(f.last)or''),448,17)
a.bold(16,298,b('–ßƒsÏı:'),448,18)for w=1,4 do local dJ=f.hint and f.hint.m==a.year*12+a.current()and f.hint.o==w
a.btn(8,324+(w-1)*52,464,47,(f.o==w and'‚óè 'or'‚óã ')..J(j[6][w])..(dJ and b(' t—çZEfﬁ')or''),function()r.tx(function()f.o=w;return true end)end)end
a.btn(8,536,464,50,b('¿»IqıBt2 '),function()_.stand(f)end)a.btn(8,591,228,46,f.v>=4 and b('–ë[C+Â”')or b('ËÏt')..a.dollars(_.cost(f)),function()if f.v>=4 then return end;if d.cash<_.cost(f)then a.err=b('¯CQ÷+.');return end
r.tx(function()d.cash=d.cash-_.cost(f);f.v=f.v+1;return true end)end)a.btn(244,591,228,46,f.m and b('–£[ÏÁ‡')or b('¯ﬁIÁ‡'),function()r.tx(function()f.m=not f.m or nil;return true end)end)local bY=M(S[f.k][2]*(0.35+f.v*0.2)*(0.5+f.r/150))
a.btn(8,641,464,42,b('¿G t')..a.dollars(bY),function()a.confirm(b('¿G psO?'),J(j[1])..'. '..b('˛ı ')..a.dollars(bY)..'.',function()r.tx(function()d.cash=d.cash+bY;table.remove(v.l,v.i);v.i=nil;return true end)end,b('¿'))end)
a.bottom(function()v.i=nil end);return
end
if a.filter==1 then
if#v.l==0 then a.wrap(b('–óŒIpJQoıK*jÙRNH¸^Œ˘ j ÷w‡&”C@B∆SCıH˙YW◊CpsOÈJ« j” L“ıKz zFBLVÌV.'),220,444,26)end
local s={};for W,g in ipairs(v.l)do s[g.k]=(s[g.k]or 0)+1;if s[g.k]==2 then v.net=v.net and s[v.net]and s[v.net]>=2 and v.net or g.k end end
local o,y=a.pager(628,#v.l,6)if next(s)and v.net and(s[v.net]or 0)>=2 then a.btn(8,562,464,54,b('˜V&f‹Iyz]j'),function()v.far=true;a.page=1 end)end
for e=o,y do local g=v.l[e];local c=208+(e-o)*58
a.card(8,c,464,53,function()v.i=e end)a.bold(20,c+5,J(S[g.k][1])..', '..k.title(k.Cities()[g.c]),440,18);a.text(20,c+29,b(' ')..g.r..b(' t+Õ~')..a.dollars(g.last or 0)..(cG(g)>0 and b(' ¬∑ ')or''),440,16)end
elseif not h then a.wrap(b('˙‹ YEŸFC…Iı.'),220,444,26)else
local c,z=208,{}for e,j in ipairs(S)do if a.year>=j[5]then z[#z+1]=e end end
local o,y=a.pager(628,#z,6)for B=o,y do local e=z[B];local j=S[e];do
a.btn(8,c,464,56,J(j[1])..' ¬∑ '..a.dollars(j[2])..(i.class<j[4]and b(' tÃe j [')or b(' ¬∑  ')..a.dollars(j[3])..b('/')),function()if i.class<j[4]then _.open(e);return end
a.confirm(b('˙: ')..J(j[1])..'?',k.title(i)..'. '..b('–¶ ')..a.dollars(j[2])..b('H–ë€ *BÁ‡E»GC~ŸV.'),function()if _.open(e)then a.filter=1 end end,b('˙'))
end);c=c+62 end end
end
a.bottom(a.back)end
r.reg('serv',{reset=function()v={l={}}end,week_end=eo,extra=function()return v end,setExtra=function(g)v=g or{};v.l=v.l or{}end,deal_cards=function(ap)ap[#ap+1]={#v.l>0 and b('ÿsO&')..#v.l..b(' t+Õ~')..a.dollars(v.sum or 0)or b('˙‹I≈DJF·FTıFÊU'),function()v.i,v.far=nil,nil;a.open('serv',#v.l>0 and 1 or 2)end}end,
screens={serv=c8},})
end
do
local a=r.V
local G,ah,ac,K,M,H=r.math.fl,r.math.abs,r.math.min,r.math.max,r.math.round,r.math.clamp
local b=a.L
local k,ar,ab,D,E=a.World,a.Civic,a.Know,a.Hero,a.Store
local p={edit='',lat=false,cap=true,walkMsg=nil,scaleCid=nil,scaleIdx=1,arch={}}
a.UI=p
local function Q()return k.S(a.hero)end
local function cx()a.screen=Q()and'place'or'map'end
function p.topBar(dX)a.cut(0,0,480,78)a.statusLine()a.line(0,77,479,77);a.line(60,36,60,77)for l=0,2 do a.ink(15,46+l*9,30,4)end
a.hit(0,35,60,43,a.go('menu'),b('–úı'))
local cR=a.weekday()a.bold(68,39,a.weekdays()[cR],130,18);a.text(68,58,a.stamp(0),130,16)a.hit(62,36,137,41,a.go('season'),b('¸'))if dX and a.sel~=a.hero and k.routeSteps(a.sel)then
a.card(204,39,142,35,a.go('trip'))a.bold(206,46,b('ˆ '),138,19,true)
elseif a.Week then
local b4=a.Jobs and a.Jobs.current
local o,y=b('˜'),b('')if a.Trip and a.Trip.away()then o,y=b('ˆ '),b('À⁄+Õ')elseif a.Runs and a.Runs.away()then o,y=b('ˆ '),b('jA’“')
elseif not b4 then o,y=b('–ë '),b('À⁄+Õ')elseif cR>5 then o,y=b('ˆ'),b('À⁄+Õ')elseif b4.lastShiftDay==a.elapsed then y=b('')end
a.line(200,36,200,77)a.bold(208,39,o,122,18);a.text(208,58,y,122,16);a.bold(333,43,'‚Ä∫',16,24)
a.hit(201,36,150,41,a.go(a.Runs and a.Runs.away()and'run'or'week_plan'),b('¿À⁄+Õ'))end
p.skips(77)end
function p.live(s)if a.Runs and a.Runs.locked()then return end
if a.screen~='week_report'then p.from={a.screen,a.filter,a.page}end
a.Week.advanceTurn(s)
end
function p.resume()local t=p.from
p.from=nil
if t and r.screens[t[1]]and a.person.alive then a.screen,a.filter,a.page,a.navFilter=t[1],t[2],t[3],true
else a.screen=Q()and'place'or'map'end
end
local c_={map={26,24,'A+B+B,G,<,<->-9-9.:.7.7/8/6/60404151313242222333232414150506160607/7/808/8/9.9.:/:.:.<-<-=.=.>->-?.?.@,@W@<@<A-A-B.B.C-C -C-D.D.F/F/G.G/G/H0H0I/I0I0J1J1K0K1K1L2L2M3M1M2M2N4N4O5O3O4O4P6P6Q8Q8R7R:R:S9S>S>T;THTCTCU@UBUBVBSCSASBSBRCRCQBQBPCPCOBO BOBNDNDMBMBLDLDKEKBKBJEJEIBIBHEHEGFGBGBFFFFGEGEKDKDNCNCTETESJSJRIRLRLQMQKQKPKQMQMPOPOOPONOOOONQNQMRMPMQMQLRLRKSKSJTJRJSJ SJSITITHUHSHTHTGUGUFTFUFUDVDVCUCUBVBVAUAUHTHTJSJSKRKRMQMQNPNPOOOOPMPMQLQLRJRJSHSHT>T>S:S:R8R8P8Q6Q6P5P5O4O4N3N3M2M2L1L1J 1J0J0H/H/F.F.A1A1B<B<C5C8C8D<D<E?E>E>F<F<G=G;G;H:H;H;G<G<E>E>DADAC?C@C@BABAAAD?D?E<E<@C@CAEAEBFBDBEBECFCFDHDHEIEGEHEHFIF IFIGJGJHJGIGIEHEHDFDFBEBE@@@@?>?>>?>=>==>====<;<;;<;:;::;::::9999899:9:;;;;<=<=>>>>@B@B>C>C=D=B=B<E<E;D;G;G<J<J=G=N=N>Q> Q>G>G?V?V>U>U=V=V<U<U:T:T9U9T9T8S8S7T7T6R6R5S5R5R4Q4Q3R3P3P2Q2O2O1P1N1N0O0M0M/K/K0K.L.I.I-J-E-I-I.K.K/M/M0N0N1O1O2P2P3Q3 Q3Q4R4R6S6S8T8T:U:U?Q?Q>N>N=J=J<G<G:E:F:F9H9H8I8H8H9G9G;E;E<D<D=C=C>B>B@.@.9/9/707051514242232314140606/8/808.9.9-<-<,@, @,@-B-A-A.@.@/A/A0@0@1A1A2?2?3A3A4?4?5>5A5A6>6>7A7A8>8>9=9A9A:=:'},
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
}function a.pic(aD,g,c,be)local j=c_[aD]if not j then return end
g,c=M(g)-j[1],M(c+a.oy)-j[2]if be and j.x==g and j.y==c then for e=1,#j.p do a.g:polyline(j.p[e])end;return end
if be then j.x,j.y,j.p=g,c,{}end
for Z in j[3]:gmatch('%S+')do
local i={Z:byte(1,-1)}
for e=1,#i do i[e]=i[e]-(i[e]>92 and 41 or 40)+(e%2==1 and g or c)end
if be then j.p[#j.p+1]=i end
if#i==4 and not be then a.g:line(i[1],i[2],i[3],i[4])else a.g:polyline(i)end
end
end
function p.dock()local b_=a.ru and{'–ö–∞—Ä—Ç–∞','–ú–µ—Å—Ç–æ','–ì–µ—Ä–æ–π','–î–µ–ª–∞','–î–Ω–µ–≤–Ω–∏–∫'}or{'Map','Place','Hero','Affairs','Journal'}
local b0={'map','place','hero','deals','journal'}a.cut(0,704,480,96);a.line(0,705,479,705)for l=1,5 do
local g=(l-1)*96
local b9=(a.screen==b0[l])or(l==1 and a.screen=='world')a.hit(g,706,96,94,function()a.open(b0[l],1);a.layerKey=nil end,b_[l])
if b9 then a.ink(g+8,706,80,6)end
a.pic(l==3 and a.person and a.person.sex==2 and'lady'or b0[l],g+48,743,a.g.polyline~=nil)if b9 then a.bold(g,774,b_[l],96,16,true)else a.text(g,774,b_[l],96,16,true)end
end
end
function p.skips(f)if not(a.Week and a.person and a.person.alive and a.playing())then return false end
a.cut(351,35,129,f-35)for l,s in ipairs({1,7})do
local g=352+(l-1)*64
a.ink(g,35,2,f-35)a.hit(g,35,64,f-35,function()p.live(s)end,l==1 and b('˛')or b('¯'))local u=G((35+f)/2)-9
for e=1,l do
local B,i=g+33-l*7+(e-1)*13,{}for A=0,10 do local Z=1+ac(A,10-A)*2;local bN,n=B,B+Z;if A%2==1 then bN,n=n,bN end;i[#i+1]=bN;i[#i+1]=u-6+A;i[#i+1]=n;i[#i+1]=u-6+A end
a.g:polyline(i)end
a.bold(g+2,u+8,l==1 and b('˛')or b('¯'),61,15,true)end
return true
end
local function cm()local N=E and E.loadIndex()a.header('LIFE 17   /   '..r.ver)a.icon(240,160,2)a.bold(8,258,b('˜ '),464,29,true)
local bf=N and N.slots[N.lastSlot or 0]local c=308
if bf then
a.btn(8,c,464,76,b('¿G[S&')..bf.heroName..' ¬∑ '..bf.dateStr,function()E.loadSlot(bf.sid)end)c=c+86
end
a.btn(8,c,464,70,b('¯ '),function()a.Guide.newGame()end)
a.btn(8,c+78,464,62,b('˜ '),function()a.pending,a.nn,a.nd,a.start,a.draft=1,2,5,r.cfg.defaultStartYear or 1932,''a.candidate=nil;D.reroll()local v=a.Story
a.originPick=v and(1+G(a.now()/7)%#v.ORIGINS)or 1
a.screen=v and'origin'or'creator'
end)a.btn(8,c+148,228,62,b('˜'),a.go('slots'))a.btn(244,c+148,228,62,b('–ú  '),function()a.open('roster',2)end)if N and N.hasLegacy11 then
a.btn(8,c+218,464,56,b('¿N+DB 1.1 (#')..tostring(N.legacySeed)..')',a.go('import11'))
end
a.btn(8,722,150,64,a.ru and'English'or'–†—É—Å—Å–∫–∏–π',a.otherLang)a.btn(322,722,150,64,b('ˆ'),a.quit)a.btn(165,722,150,64,b('¸ '),function()a.Guide.topic=nil;a.screen='help'end)end
local function di()a.header(b('–ú   1.1'))
a.wrap(b('¯eEJ+OC1.1H–òX«^—Ñ hOﬂH¸u∆[S?'),84)a.btn(8,240,464,72,b('–ñÏy—çZ]≈'),function()E.importLegacy11(true,1)end)
a.btn(8,328,464,72,b('˙‹ITuQÀ'),function()E.importLegacy11(false,2)end)a.bottom(a.go('start'))end
local function dy()local N=E.loadIndex()a.header(b('˜'))local by=a.playing()for ae=0,5 do
local c=70+ae*100
local q=N.slots[ae]a.card(8,c,464,94)a.bold(18,c+8,ae==0 and b('–ê')or(b('–Ø ')..ae),130,18)if q then
a.bold(150,c+8,q.heroName..' ¬∑ '..a.dollars(q.money),310,18)a.text(18,c+32,q.dateStr..' ¬∑ '..q.placeName,440,17)
else
a.text(150,c+8,b(''),310,18)end
if q then
a.btn(14,c+54,148,36,b('˙'),function()if ae~=0 and N.slots[0]then
a.confirm(b('˙  ')..ae..'?',b('–¢Âˇ~IyZJ+OB÷p+*—çZH–ïÓB*ÃYFYMApSC¡ÈwXÃı Â.'),function()E.loadSlot(ae)end,b('˙'))
else E.loadSlot(ae)end
end)end
if by and ae>0 then
a.btn(q and 166 or 14,c+54,148,36,b('–ó'),function()local function bo()if E.saveSlot(ae,true)then a.err=b('ÿ√‘yr')..ae..'.'end end
if q then a.confirm(b('¿Np√ r')..ae..'?',q.heroName..', '..q.dateStr..b('H–≠Ap√I√€V.'),bo,b('¿Np√Q'))else bo()end
end)end
if q and(ae>0 or not by)then
a.btn(318,c+54,148,36,b('–£'),function()a.confirm(b('–£MÏJ+O?'),q.heroName..', '..q.dateStr..b('HˆNÃI‡E÷P.'),function()E.deleteSlot(ae)end,b('–£'))
end)end
end
a.bottom(a.go(by and'menu'or'start'))end
local function du()local N=E.loadIndex()a.header(b('¸'))a.tabs({b('–ì'),b('–ú'),b('–ë—Ñ')})local z={}if a.filter==1 then for aM=1,N.nextHid do z[#z+1]=N.heroes[aM]end
elseif a.filter==2 then for eq=1,N.nextWid do z[#z+1]=N.worlds[eq]end
else for l=#N.bios,1,-1 do z[#z+1]=N.bios[l]end end
local o,y=a.pager(640,#z,5)if#z==0 then
a.wrap(a.filter==1 and b('–óŒILﬁÌGFWZ‹RdJOCysZ≈.')
or a.filter==2 and b('–óŒILﬁÌ‹FyWZ‹RdÔC@.')or b('–óŒIÁÃÌ∆SCO.'),240,444,28)end
for e=o,y do
local n=z[e]local c=212+(e-o)*84
a.card(8,c,464,76)
if a.filter==1 then
a.bold(18,c+10,n.name..', '..n.age,250,20)a.text(18,c+42,table.concat(n.stats,' ¬∑ '),250,18)a.btn(276,c+12,92,52,b('–ò'),function()a.candidate=E.loadHeroTemplate(n.hid);a.draft='';a.originPick=1;a.screen='new'end)
a.btn(372,c+12,92,52,b('–£'),function()a.confirm(b('–£ ?'),n.name..b(' √€+K TZÊH¯QCBÁÃﬂ.'),function()E.deleteHeroTemplate(n.hid)end,b('–£'))
end)elseif a.filter==2 then
a.bold(18,c+10,n.label..'  ¬∑  '..n.baseYear,300,20)a.text(18,c+42,b('˜: ')..n.nations..' ¬∑ '..b(' ')..n.sizeId,300,18)a.btn(326,c+12,138,52,b('ˆ'),function()a.draft=tostring(n.seed);a.pending=n.sizeId;a.mode=n.profile
a.nn=n.nations;a.nd=n.density;a.pendingChance=n.chance;a.start=n.baseYear
a.candidate=nil;a.Guide.hid=nil;a.screen='pick'end)else
a.bold(18,c+10,n.name..' ('..n.years..')',440,20)a.text(18,c+42,n.epitaph,440,18)a.hit(8,c,464,76,function()p.bio=n.sid;a.screen='bio'end)
end
end
a.bottom(a.go(a.playing()and'menu'or'start'))end
local function c9()local ei=p.bio and E.readCompletedBio(p.bio)a.header(b('¿ '))a.wrap(ei or b('¿XGUDBhJO√.'),80,444,26)
a.bottom(function()a.open('roster',3)end)end
local b8={2,3,5,7,9}local cU={{1925,{'–õFGwFGH¿√E¡K+Õı.'}},{1945,{'–êZ»@FJF◊C[¡.'}},
{1970,{'–®›F[X@OÊFP„ r›s.'}},{1995,{'–¢P„ RFWıNÈDSÒ'}},{9999,{'–òNVFLZ]BP—ÑÈT·+.'}},
}local function d6(g,c,Z,f,ay,ak,eh)a.box(g,c,Z,f);a.box(g+3,c+3,Z-6,f-6)local c6,c7=g+Z/2,c+f/2
local cI,d3=(Z/2-14)*(0.46+ay*0.135),(f/2-12)*(0.46+ay*0.135)local bt={94,100,88,97,82,92,100,90,96,84,93,100,87,95,90,98,83,92,99,88}
local function bm(o,e)local s=G(o)%20
local A=(bt[s+1]+(bt[(s+1)%20+1]-bt[s+1])*(o-G(o)))/100*e
local i=o*math.pi/10
return c6+cI*A*math.cos(i),c7+d3*A*math.sin(i)end
for n=1,3 do
local ad={}for o=0,20 do local Y,C=bm(o,1+(n-1)*4/cI);ad[#ad+1],ad[#ad+2]=M(Y),M(C+a.oy)end
if n==1 then a.g:polyline(ad)else for o=n,19,2 do a.line(ad[o*2-1],ad[o*2]-a.oy,ad[o*2+1],ad[o*2+2]-a.oy)end end
end
if ak>1 then
for s=0,ak-1 do
local o=20*s/ak+1
for e=1,9,2 do
local Y,C=bm(o+(e%4-1)*0.22,e/10);local B,A=bm(o+(e%4-1)*0.1,(e+1.1)/10)
a.line(Y,C,B,A)end
end
end
for s=0,ak-1 do
local o,dZ=20*s/ak+1,20/ak
for i=1,eh do
local Y,C=bm(o+dZ*(0.14+0.72*((i*0.618+s*0.21)%1)),0.3+0.56*((i*0.414+0.1+s*0.17)%1))if i==1 then a.ink(Y-3,C-3,7,7);a.cut(Y-1,C-1,3,3)else a.ink(Y-1,C-1,3,3)end
end
end
end
local function eb(g,c)for e=0,15 do
local o,A=e*math.pi/8,e%2==0 and 21 or 17
a.line(g+12*math.cos(o),c+12*math.sin(o),g+A*math.cos(o),c+A*math.sin(o))end
local ad={}for e=0,16 do local o=e*math.pi/8;ad[#ad+1],ad[#ad+2]=M(g+9*math.cos(o)),M(c+a.oy+9*math.sin(o))end
a.g:polyline(ad)for e=-2,6,2 do local B=math.sqrt(81-e*e);a.line(g+e*0.4,c+e,g+B,c+e)end
end
local function dq()a.draft=a.draft or''a.mode=a.mode or 1
local av,bc=r.cfg.minStartYear,r.cfg.maxStartYear
a.start=H(a.start or 1932,av,bc)a.header(b('–ú')..(a.candidate and' ¬∑ '..a.candidate.name or''))
local ay,ak,bD=a.pending or 1,a.nn or 2,a.nd or 5
local cn=bD+G(bD*0.7)+1
local es=({{30,20},{40,30},{50,40},{60,50}})[ay]d6(8,68,184,124,ay,ak,cn)local co;for W,n in ipairs(cU)do if a.start<n[1]then co=b(n[2][1],n[2][2]);break end end
a.wrapAt(co,204,74,264,24,3)a.text(204,150,b('˛ ')..ak*cn..b(' j= B¡'),264,17)a.text(204,172,ay>=3 and b('˜”¡Ì[C»U')or b('˜”¡ÌDG'),264,17)
local function af(c,aD,el)a.text(14,c,aD,150,19);a.bold(168,c-1,el,200,20)end
af(206,b('–ì '),tostring(a.start))a.scale(92,236,296,a.start-av+1,bc-av+1,av,bc,function(e)a.start=av+e-1 end,20)a.btn(8,226,60,50,'-1',function()a.start=K(av,a.start-1)end)
a.btn(412,226,60,50,'+1',function()a.start=ac(bc,a.start+1)end)af(300,b('–† '),({b(''),b(''),b(''),b('')})[ay])a.scale(26,330,428,ay,4,b(', 30 √ó 20'),b(', 60 √ó 50'),function(e)a.pending=e end)
af(390,b('˜'),tostring(ak))a.scale(26,420,182,ak,6,'1','6',function(e)a.nn=e end)local bE=3;for e,C in ipairs(b8)do if C==bD then bE=e end end
a.text(258,390,b('–ì'),84,19);a.bold(346,389,({b(''),b(''),b(''),b(''),b('')})[bE],124,20)
a.scale(272,420,182,bE,5,b(''),b(''),function(e)a.nd=b8[e]end)a.text(14,482,b('¸'),150,19)for e,u in ipairs({2,3,4,1})do
local g=8+(e-1)*117
a.card(g,508,113,90,function()a.mode=u end)if u==2 then a.pic('pine',g+56,538)elseif u==3 then a.pic('hut',g+56,538)elseif u==4 then eb(g+56,538)else a.pic('peak',g+56,538)end
a.text(g+4,570,k.profiles()[u],105,17,true)if a.mode==u then a.box(g+3,511,107,84);a.box(g+4,512,105,82)end
end
a.card(8,612,464,62,a.go('code'))a.text(22,621,b('¸ '),130,19);a.bold(168,620,a.draft==''and b('')or a.draft,270,20)
a.text(22,646,b('X⁄WR‡A”¡KX⁄BZKC'),420,16)a.bold(448,628,'‚Ä∫',20,26)a.btn(8,722,148,66,b('¯'),a.go('pick'))a.btn(164,722,308,66,a.Story and b('˛: ')or b('¯ '),function()
if not a.candidate then D.reroll()end
if a.Story then a.originPick=a.originPick or 1;a.screen='origin'else p.startLife()end
end)end
local function db()a.header(b('¸ '))a.wrap(b('¸X “‘p√ B z&B CM r+E÷ŸT~CTŸH¿Á~DGÍYKÓ‰«^.'),78,444,26)
a.card(8,190,464,78)a.bold(18,212,a.draft==''and b('')or a.draft..(#a.draft<7 and'_'or''),444,30,true)for e=1,12 do
local q=({[10]=b('˜'),[11]='0',[12]='‚Äπ'})[e]or tostring(e)a.btn(8+(e-1)%3*157,292+G((e-1)/3)*88,150,80,q,function()
if e==10 then a.draft=''elseif e==12 then a.draft=a.draft:sub(1,-2)elseif#a.draft<7 then a.draft=a.draft..q end
end)end
a.btn(8,722,464,66,b('–ì'),a.go('new'))end
local function dc()local d=a.candidate or D.reroll()local aq=D.freePoints(d)
a.header(b('–ì'))a.card(8,66,464,114)D.portrait(18,70,d,0.95)a.bold(130,74,d.name,336,22)a.text(130,104,(d.sex==1 and b('–ú.')or b('–ñ.'))..' ¬∑ '..a.years(d.age),210,18)a.btn(130,132,165,44,b('–ò'),function()p.edit=d.name;p.lat=not a.ru;p.cap=true;a.screen='letter'end)
a.btn(300,132,164,44,b('ˆ'),a.go('face'))a.hit(12,68,112,108,a.go('face'),'face')a.btn(8,186,148,48,b('˜'),D.reroll)a.btn(160,186,148,48,b('¿'),function()d.sex=3-d.sex;d.look=a.Face.random(d.sex);if not d.custom then D.rollName(d)end end)
a.btn(312,186,78,48,b('-1 '),function()d.age=H(d.age-1,18,65)end)a.btn(394,186,78,48,b('+1 '),function()d.age=H(d.age+1,18,65)end)local d7=D.statNames()local b3=a.ru and{'—Å–∫–æ–ª—å–∫–æ –º–æ–∂–Ω–æ —É–Ω–µ—Å—Ç–∏','–±–æ–¥—Ä–æ—Å—Ç—å –≤ –ø—É—Ç–∏ –∏ –Ω–∞ —Å–º–µ–Ω–µ','—Ä–µ–º–µ—Å–ª–æ –∏ –≤–æ–∂–¥–µ–Ω–∏–µ','—É—á—ë–±–∞ –∏ –∫–æ–Ω—Ç–æ—Ä—ã','–ª—é–¥–∏, —Ç–æ—Ä–≥–æ–≤–ª—è, –≤—ã–±–æ—Ä—ã','–ø–æ–∏—Å–∫ –∏ —É–¥–∞—á–∞'}
or{'how much you can carry','energy on the road, at work','crafts and driving','study and offices','people, trade, elections','searching and luck'}for l=1,6 do
local c=246+(l-1)*66
a.bold(14,c+6,d7[l],172,20)a.bold(186,c+5,tostring(d.stats[l]),34,22)
a.text(14,c+32,b3[l],208,16)a.btn(224,c,60,56,'-',function()d.stats[l]=K(1,d.stats[l]-1)end)for e=1,9 do local g=278+e*13;if e<=d.stats[l]then a.ink(g,c+18,9,20)else a.box(g,c+18,9,20)end end
a.btn(410,c,60,56,'+',function()if aq<=0 then a.err=b('˜wX« WyV&CZ-O.')
elseif d.stats[l]<9 then d.stats[l]=d.stats[l]+1 end
end)end
a.bold(12,650,b('˜wX« W&')..aq,456,21,true)a.text(12,680,b('K1 E9F‡E33 Í*…IwD'),456,16,true)
a.btn(8,722,148,66,b('¯'),function()a.candidate=nil;a.screen='pick'end)a.btn(164,722,308,66,b('˜JOIG'),function()if aq>0 and not d.warned then d.warned=true;a.err=b('˙DM√IwX«CÊH¯SCˇ¡ JFŒBŸuBY’.');return end
local aM=E.saveHeroTemplate(d,a.Face.of(d))if aM then a.Guide.hid=aM;a.candidate=nil;a.screen='pick'end
end)end
function p.createLife()local d=a.candidate or D.reroll()local T=G(a.now())r.resetState()a.seed=tonumber(a.draft)or(1+(T*7+74219)%999983)
if a.seed==0 then a.seed=1 end
a.hr=1+(a.seed*31+T)%99991
a.profile=a.mode or 1;a.chance=a.pendingChance or 6
a.nations=a.nn or 2;a.density=a.nd or 5
a.base=a.start or 1932;a.year=a.base;a.date(7);a.day=1;a.hour,a.minute=8,0;a.elapsed=0
a.atlasMode,a.debug,a.boat,a.car=false,false,false,false
a.logbook,a.logPages,a.pressPages={},0,0
a.gv=2
p.arch,p.walkMsg={},nil
E.newGame()a.inGame=true
k.resize(a.pending or 1)k.gen()D.spawn(d)a.candidate=nil
k.updateRoutes()a.nav,a.savedDay,a.saveTaps={},0,0
a.dirty=true
a.open('place',1)E.saveSlot(0,true)
if a.Story and a.Story.pending then a.screen='story'end
end
local function cd()p.createLife()if a.Past and#a.Past.before>1 then a.open('life',2)end
end
function p.startLife()local N=E.loadIndex()local q=N.slots[0]if q then
a.confirm(b('¯ Uı ?'),q.heroName..', '..q.dateStr..b('&—çAIKyZJ+OBB÷p+YH–ßZdÁÏ¡FpSCyÂÈ˚˜J+O˝.'),cd,b('¯ Uı'))
else cd()end
end
local function dl()a.header(b('–ò~Y'))a.card(10,74,460,66)a.bold(18,94,p.edit..'_',444,24,true)local av=p.lat and'abcdefghijklmnopqrstuvwxyz'or'–∞–±–≤–≥–¥–µ—ë–∂–∑–∏–π–∫–ª–º–Ω–æ–ø—Ä—Å—Ç—É—Ñ—Ö—Ü—á—à—â—ä—ã—å—ç—é—è'local ek=p.lat and'ABCDEFGHIJKLMNOPQRSTUVWXYZ'or'–ê–ë–í–ì–î–ï–Å–ñ–ó–ò–ô–ö–õ–ú–ù–û–ü–†–°–¢–£–§–•–¶–ß–®–©–™–´–¨–≠–Æ–Ø'
local cb=p.cap and ek or av
local bZ=p.lat and 1 or 2
local function bx(aI)local W,bP=p.edit:gsub('[^\128-\191]','')if bP<24 then p.edit=p.edit..aI;p.cap=(aI==' 'or aI=='-')end
end
for m=1,#cb/bZ do
local aI=cb:sub(1+(m-1)*bZ,m*bZ)a.btn(6+((m-1)%7)*67,156+G((m-1)/7)*68,66,66,aI,function()bx(aI)end)
end
a.btn(8,510,102,60,p.lat and'–ê–ë–í'or'ABC',function()p.lat=not p.lat end)a.btn(114,510,96,60,p.cap and'abc'or'ABC',function()p.cap=not p.cap end)a.btn(214,510,168,60,b('¿'),function()bx(' ')end)a.btn(386,510,86,60,'-',function()bx('-')end)
a.btn(8,576,224,60,b('˙'),function()p.edit='';p.cap=true end)a.btn(238,576,234,60,b('–£'),function()p.edit=p.edit:gsub('[^\128-\191][\128-\191]*$','')end)a.btn(8,646,168,68,b('˙'),a.go('creator'))a.btn(182,646,290,68,b('–ì'),function()
local q=p.edit:match('^%s*(.-)%s*$')if q~=''and a.candidate then a.candidate.name=q;a.candidate.custom=true end
a.screen='creator'end)end
local function cl()local aW=(a.screen=='world')k.prepare()k.showmap(aW)p.topBar(true)local bv=a.ink
local d5={
{function(g,c)a.pic('flag',g,c)end,a.go('spots'),b('–ú ')},{function(g,c)a.pic('layers',g,c)end,a.go('layers'),b('˜ ')},{function(g,c)bv(g-10,c-1,21,3);bv(g-1,c-10,3,21)end,function()if aW then a.screen='map';return end
local h=k.S(a.sel)if h and not k.Cities()[h].ghost and a.Town then a.Town.show(h);a.Town.back='map'else a.err=b('–ëœC‘ZEjABNO&YMAYSC*X⁄ O.')end
end,b('–ë')},
{function(g,c)bv(g-10,c-1,21,3)end,a.go('world'),b('˛')},{function(g,c)a.pic('aim',g,c)end,function()a.sel=a.hero;a.center=a.hero;a.layerKey=nil;a.screen='map'end,b('¸ ')}}for e,y in ipairs(d5)do
local c=327+49*(e-1)a.cut(422,c,52,45);a.card(422,c,51,44);a.hit(422,c,51,44,y[2],y[3])
y[1](448,c+22)end
a.cut(0,576,480,128);a.card(7,580,466,118)if k.drawMiniIcon then k.drawMiniIcon(a.sel,38,636)end
a.line(68,590,68,688)local i=k.city(a.sel)local h=k.S(a.sel)a.bold(78,588,i and k.title(i)or k.name(a.sel),222,22)local U=i and h and ab.publicSummary(h)or nil
a.text(78,620,U and(U.popStr..' ¬∑ '..U.econTag)or k.temp(a.sel),222,17)local a2=k.routeSteps(a.sel)local bB=(U and U.badge and U.badge~='')and(' ¬∑ '..(U.badge:match('^[^¬∑]+ ¬∑[^¬∑]+')or U.badge):gsub(' $',''))or''a.text(78,652,a.sel==a.hero and(b('ˆ ')..bB)
or(a2 and a2>0)and(b(' ')..math.ceil((k.routeCost(a.sel)or 5)/5)..b(' ')..bB)or(b('W]h’')..bB),222,16)if a.sel==a.hero then
a.btn(306,586,160,104,Q()and b('ˆ ')or b('¿'),function()a.open('place',1)end)
else
a.btn(306,586,160,50,i and b('˙ ')or b('˙'),a.go('inspect'))a.btn(306,640,160,50,b('–ú'),a.go('trip'))end
p.dock()end
local function cK(h,c,f)local V=ab.cityScale(k.Cities()[h])for l,A in ipairs(V)do
a.bold(14,c+5,A[2],170,19)for e=1,10 do
local g=188+(e-1)*20
if e<=A[3]then a.ink(g,c+8,16,14)else a.box(g,c+8,16,14)end
end
a.bold(394,c+4,tostring(A[3]),40,21,true)a.bold(446,c+12,'‚Ä∫',22,26)a.text(14,c+31,A[4],424,17)a.line(14,c+f-1,466,c+f-1)a.hit(0,c,480,f,function()p.scaleCid,p.scaleIdx=h,l;a.screen='city_item'end,A[2])
c=c+f
end
return c
end
local function da()local h=p.scaleCid or Q()or 1
local i=k.Cities()[h]local V=ab.cityScale(i)local A=V[H(p.scaleIdx or 1,1,K(1,#V))]if not A then cx();return end
a.header(A[2],k.title(i))for e=1,10 do
local g=16+(e-1)*37
if e<=A[3]then a.ink(g,84,31,30)else a.box(g,84,31,30)end
end
a.bold(390,84,A[3]..'/10',80,26,true)local c=a.wrap(A[4],134,444,30)+10
a.bold(16,c,b('ÛÙrŸ'),448,19)c=a.wrap(A[5],c+28,444,27)+14
a.bold(16,c,b('–ßƒ—çƒYKR'),448,19)
c=a.wrap(A[6],c+28,444,27)+14
local bg=Q()and i.cells[1]and k.city(a.hero)if bg and Q()~=h and bg.d then
local u=ab.cityScale(bg)[p.scaleIdx]if u then
a.text(16,c,b('˛~J+OF')..k.title(bg)..': '..u[3]..'/10',448,19)
c=c+36
end
end
if Q()==h then
for W,o in ipairs(A[7]or{})do
if r.screens[o[2]]then
a.btn(8,c,464,62,o[1],function()a.open(o[2],o[3]or 1)end)c=c+70
end
end
end
a.btn(8,620,228,58,'‚Äπ '..(V[(p.scaleIdx-2)%#V+1][2]),function()p.scaleIdx=(p.scaleIdx-2)%#V+1 end)
a.btn(244,620,228,58,V[p.scaleIdx%#V+1][2]..' ‚Ä∫',function()p.scaleIdx=p.scaleIdx%#V+1 end)a.bottom(function()if Q()==h then a.open('place',2)else a.screen='inspect'end end)end
local function dj()local l=a.sel;local i=k.city(l);local h=k.S(l)
a.header(i and k.title(i)or k.name(l),k.title(k.country(l))..' ¬∑ '..k.temp(l))if i and h then
local U=ab.publicSummary(h)if i.ghost then
a.wrap(table.concat(U.lines,' '),84,444,27)elseif U.lvl>=1 then
cK(h,68,59)a.text(16,546,(U.lvl>=2 and''or b('¿EV]BÓH'))..U.popStr..' ¬∑ '..((i.now or 0)>0 and k.product(i,1)or b('ÀBB—ÑN')),448,17)
else
a.wrap(b('˙ jCLBO‡Eh…U&MWFBVdE¡]h.'),84,444,28)a.wrap(U.lines[2]..' '..U.lines[4],200,444,27)end
if a.sel~=a.hero then
a.btn(8,590,228,62,b('¿'),a.go('trip'))a.btn(244,590,228,62,b('–ë'),function()a.open('transit',1)end)end
else
local a3=k.W(l)local c=a.wrap((a3==0 and b('˙‹ZC“≈')or a3 and b('˙')or(k.terrain(l)..', '..k.cover(l)))..'. '..k.climate(l)..'.',84,444,28)+14
local aW=a.Great and a.Great.note(l);if aW then c=a.wrap(aW,c,444,27)+10 end
if a3 and k.routeSteps(l)then a.wrap(b('¿IıA…&EFE“Dr@B*w^XH–õ¡ NKZEyjFAU *¡]P&SCEN‡ApV.'),c,444,27)
elseif a3==0 then a.wrap(b('˜[¡YRXAEiŸH¿W]h∆BBÀNIhJSH¿NJÌ“‘*XFGX] LA@B[¡ZFŒBj ’DQ‘P.'),c,444,27)
elseif a3 then a.wrap(b('¿≈YRXH¿W]h∆&»XSCN‡FˇSC“D @BXÂHˆ @«^j NEpNpVFBZAjAWGÒ'),c,444,27)
else a.wrap(b('–óŒIOƒh¡H–ú‘∆BYwI@BJÏÀN.'),c,444,27)end
if a.sel~=a.hero and k.routeSteps(a.sel)then a.btn(8,590,464,62,k.W(l)and b('˙JSÌı”')or b('¿ ı'),a.go('trip'))end
end
a.bottom(a.go('map'))end
local function dA()local d=a.person;local h=Q();local i=k.city(a.hero)if not h or not i or i.ghost then cx();return end
local aq=a.Week.minutesLeft()a.header(b('¿'),k.title(i)..b(' twX‘')..G(aq/60)..b('  ')..aq%60 ..b(' '))
a.wrap(p.walkMsg or b('¸ApÃ? ˆ¡ ŒIDK≈O&WA‘WSﬂFÁVÌZEQ.'),76,444,26,4)local function ai(dS,bC,bJ,aj)return function()
if bJ>0 and d.energy<bJ+5 then a.err=b('¯CQ÷XGDHˆSŒ.');return end
if d.cash<bC then a.err=b('¯ ')..a.dollars(bC)..'.';return end
if not a.Week.spend(dS)then return end
r.tx(function()d.cash=d.cash-bC;d.energy=K(0,d.energy-bJ);aj()end)
end
end
local function aB(dH,dV,d9)d.satiety=H(d.satiety+dH,0,100);d.mood=H((d.mood or 60)+dV,0,100);d.stress=H((d.stress or 0)+d9,0,100)end
local V={}local function af(ef,ea,aj)V[#V+1]={ef,ea,aj}end
af(b('˙fVÌB∆…I◊ŒÊ'),b('1  tYVC˘ed*@¡ BJf'),ai(60,0,4,function()
aB(0,3,0)local bl=a.Items and a.Items.weeklyRoomRent(i)or 8
ab.record(h,'rent','$'..bl..b('/'),b(''),true)local em=M((ar.meanWeeklyWage(i)or 20)*(ar.econState(i).mult or 1))local cz=(i.now>0 and(k.product(i,1)..', ')or'')..b(' $')..em..b('È+Õı')
ab.record(h,'jobs',cz,b('—ä'),true)p.walkMsg=b('¸Qd”ıKE$')..bl..b('È+ÕıH¯A’C»—äO&')..cz..b('Hÿ√‘y+O.')
end))af(b('Ë∆Ï∆'),b('30 ⁄tYWDEBUwD'),ai(30,0,2,function()local bk=a.Social and a.Social.townPeople(h)or{}local X=bk[(G((a.hour or 8)*2+(a.minute or 0)/30)+(a.elapsed or 0))%K(1,#bk)+1]
local aD=X and X.name or ar.mayor({originId=h*7+a.day%5})if X then a.Social.bond(X,5)else ab.addContact(aD,b(''),h,0)end
local aK=a.Events and a.Events.here(h)[1]local cj=i.services and i.services[3]and i.services[3].open>0 and b('[O˘AJfVFÎ¡]K$6')or b('[O˘dVFSÌ€Ku›s')
ab.record(h,'clinic',cj,aD,false)local cF=a.Events and a.Events.news
p.walkMsg=aD..': ¬´'..(aK and(a.Events.title(aK)..b('H–ïˇ¡ +ÕI')..aK.left..b('. '))or cF and(b('˜? ')..cF..'. ')or'')..b('–ú—ç   ')..ar.mayor(i)..b(',  ')..cj..'¬ª.'
end))af(b('˜'),b('45 , $2 ¬∑  +42'),ai(45,2,0,function()aB(42,5,0);p.walkMsg=b('–ì„^ BH˜MEÒ')end))af(b('¿u@BYNY'),b('1  ¬∑  -10'),ai(60,0,0,function()aB(-2,6,-10);p.walkMsg=b('–ßq€ ÊH–ì[=AY.')end))
af(b('–ë'),b('1  30 F$4 tNd-18Fı'),ai(90,4,0,function()aB(12,10,-18)local X=a.Social and a.Social.townPeople(h)[4]if X then a.Social.bond(X,4)end
p.walkMsg=X and(b('–óADW^J=„@√&')..X.name..'.')or b('–®UFFOƒOÂAhS.')
end))if i.class>=2 then
af(b('–†'),b('1  30 , $9 ¬∑  +65, '),ai(90,9,0,function()aB(65,16,-14)if a.Politics and d.dineDay~=a.elapsed then a.Politics.addFame(h,2);d.dineDay=a.elapsed end
p.walkMsg=b('–ëP~QNF~THˆqpLOœ.')end))end
if not(a.Jobs and a.Jobs.current)then
af(b('¿X¡ˇY&zSFUSFWQ'),b('4 FXGDI-24 t$3FJÈe'),function()
if d.oddDay==a.elapsed then a.err=b('˜‡XRdÔCLJfM.');return end
ai(240,0,24,function()d.oddDay=a.elapsed;d.cash=d.cash+3;aB(-12,-2,3);D.gainCraft(d,4,1)p.walkMsg=b('–ßVC‰A*UHÿQ@BJ&$3.')
end)()end)elseif i.services and i.services[1]and i.services[1].open>0 then
af(b('–ß'),b('2  ¬∑  -6, ¡ +1'),ai(120,0,4,function()aB(-4,3,-6)if d.readDay~=a.elapsed then d.readDay=a.elapsed;D.gainCraft(d,11,1);a.Odds.read(1);a.Odds.grow(4,2)end
p.walkMsg=b('–¢YFÀFZÁ~O.')end))end
if a.Scene then af(b('¿XJfÊ'),b('’Í*‡XF·ÊF€Y~Jf'),a.go('gigs'))end
for e,A in ipairs(V)do
local c=184+(e-1)*63
a.card(8,c,464,58,A[3])a.bold(18,c+6,A[1],440,20)a.text(18,c+32,A[2],440,17)end
a.bottom(a.go('place'))end
local function c5(d)a.bold(16,88,k.name(a.hero),448,24)local a7=a.Week
a.text(16,122,b('ˆhjAt')..k.temp(a.hero),448,18)
local i=k.city(a.hero)if i and i.ghost then a.text(16,148,b('–ìj pGeH¯BÀwFBı.'),448,17)end
a.btn(8,184,464,68,b('¿: 2 ,  +')..(r.cfg.napEnergy or 12),function()
if d.napDay==a.elapsed then a.err=b('ˆZG^ÎM AeI@ hÎSH¿„AUQ.');return end
if not a7.spend(120)then return end
d.napDay=a.elapsed;d.energy=H(d.energy+(r.cfg.napEnergy or 12),0,100)
end)a.btn(8,260,464,68,d.tent and b('¯ yMQ')or b('¯ L f‹]+'),function()a7.advanceTurn(1)end)a.btn(8,336,464,68,b('–õ=ÏLÂ'),function()a.open('transit',3)end)
if(d.rations or 0)>0 then
a.btn(8,412,464,68,b('˜—ä…I¡FDM›I')..d.rations,function()p.eatRation()end)end
local A,a4=D.illnessRisk(d,d.tent and'tent'or'open')a.wrap(b('–†√up[VIAU&')..G(A/10)..','..A%10 ..'%'..(#a4>0 and(' ('..table.concat(a4,', ')..')')or'')..'.',500,444,25)
end
function p.eatRation()local d=a.person
if(d.rations or 0)<1 then a.err=b('¿ .');return end
if d.satiety>=95 then a.err=b('ˆ .');return end
r.tx(function()d.rations=d.rations-1;d.satiety=H(d.satiety+40,0,100)end)
end
function p.takeMeds()local d=a.person
if(d.meds or 0)<1 then a.err=b('–õTDyV.');return end
if(d.illness or 0)==0 then a.err=b('ˆdj◊H–õTDEÎXSÌLÒ');return end
r.tx(function()d.meds=d.meds-1;d.illness=d.illness-1;D.heal(d,8)end)
a.err=d.illness==0 and b('ˆdj◊.')or b('˜ME‡Ò')end
local function dt()p.topBar(false)local d=a.person
local h=Q()local i=k.city(a.hero)if not i or i.ghost then c5(d);p.dock();return end
if a.Doom and a.Doom.door()then a.screen='scene';return end
ab.onArrive(h)local U=ab.publicSummary(h)local aK=a.Events and a.Events.here(h)[1]a.bold(16,84,k.title(i),448,24)a.text(16,118,U.popStr..' ¬∑ '..U.econTag..' ¬∑ '..k.temp(a.hero)..(aK and(' ¬∑ '..a.Events.title(aK))or''),448,18)
a.tabs({b('¸'),b('˙ '),b('–õı'),b('¿')},{[4]=function()a.Town.show(h)end})if a.filter==1 then
local m,ao,aS=a.Jobs and a.Jobs.current,a.Items,a.Biz
local bl=ao and ao.weeklyRoomRent(i)or 8
local dL=d.housing=='hotel'and b('˘')or d.housing=='relatives'and b('d¡CrG«')or d.housing=='own'and b(' ')
or ao and ao.lease and('$'..ao.lease.weekly..b('È+Õı'))or(b('‹BV! K$')..K(3,M(bl*0.65)))local aF=a.EduLaw
local dI={{b('¸ '),{b('¿'),b('sFfFı'),'go_walk'},
{b('–ú'),b('sFX”FL”Ê'),'shop'},{b('–ñ¡'),dL,'housing'},{b('–ë˘'),(d.illness or 0)>0 and b('d[«&pS')or b('Î¡]K$6'),'clinic'}},
{b('˛PEBe'),a.Trip and a.Trip.cur and{b('¸'),b('Õ‘')..a.Trip.cur.p..b('  ')..a.Trip.cur.n,'mission'}or{b('–†'),m and('$'..m.weeklyPay..b('È+Õı'))or b('oTBj”'),'jobs'},
{b('¿XJfÊ'),b('*+WE‰='),'gigs'},{b('˜¡ '),aS and#aS.firms>0 and(b(' ')..a.dollars(aS.firms[1].cash))or b('KfÍEpX'),'business',aS and#aS.firms>0 and 1 or 2},
{b('–ë'),aF and#aF.loans>0 and b('RqsS')or b('ﬁI@BÚÃI['),'bank'}},{b('–ì'),{b('–£¡'),aF and aF.course and b(' ¡')or b('  '),'edu_law'},
{b('˜  '),aF and aF.legalCase and b('*oqÕ!')or b('ƒŒI“U'),'law'},{b('–†'),a.Politics and a.Politics.mayorCid==h and b(' ')or b('—ç  '),'politics'},
{b('ˆ'),b('@VFLÊFZ'),'transit',1},{b('–ì'),a.Press.fresh()and b('^UNF$1')or b('UN Âe'),function()a.Press.view=nil;a.open('press',1)end},
{b('¸'),b('ÁÊFpFi'),'underworld',1}},}local c=204
for W,O in ipairs(dI)do
a.bold(12,c,O[1],300,16);a.line(12+(O[1]and#O[1]>0 and 150 or 0),c+11,470,c+11);c=c+22
local e=0
for B=2,#O do
local bq=O[B];local an=bq[3]
if type(an)=='function'or r.screens[an]then
local g=8+e%2*234;local C=c+G(e/2)*60
e=e+1
a.card(g,C,230,56,type(an)=='function'and an or function()a.open(an,bq[4]or 1)end)a.bold(g+12,C+5,bq[1],208,20)a.text(g+12,C+31,bq[2],210,16)
end
end
c=c+G((e+1)/2)*60+4
end
elseif a.filter==2 then
cK(h,207,61)else
local bk=a.Social and a.Social.townPeople(h)or{}for l,X in ipairs(bk)do
local c=208+(l-1)*82
a.card(8,c,464,76,function()a.Social.openTalk(X)end)a.Face.who(13,c+4,0.62,X)
a.bold(84,c+8,X.name,238,20)a.text(84,c+34,X.role..' ¬∑ '..a.lower(X.place),356,17)a.box(330,c+14,90,12);a.ink(332,c+16,G(86*H(X.trust,0,100)/100),8)a.text(84,c+54,a.Social.friendTier(X.trust),290,16)a.bold(446,c+22,'‚Ä∫',22,28)end
a.btn(8,624,464,62,b('–ú—ç: ')..ar.mayor(i),function()ab.record(h,'mayor',ar.mayor(i),b('¡'),true)if r.screens.politics then a.screen='politics'end
end)end
p.dock()end
local function dh()p.topBar(false)
local d=a.person
D.portrait(404,80,d,0.62);a.hit(398,79,80,72,a.go('face'),'face')a.bold(16,84,d.name..', '..D.age(d),380,24)a.text(16,118,(d.illness or 0)>0 and D.illName(d.illness)or a.Past and a.Past.standing()or'',380,18)a.tabs({b('˜'),b('–£'),b('˜'),b('˜')})
if a.filter==1 then
local m=a.Jobs and a.Jobs.current
local a0=a.Politics and a.Politics.mayorCid>0
local dW=a0 and k.Cities()[a.Politics.mayorCid]local dK=d.housing=='hotel'and b('DO˘FÀY')or d.housing=='relatives'and b('rG«FŒQU')
or d.housing=='rent'and a.Items and a.Items.lease and((a.Items.lease.kind=='dorm'and b('ˇ, $')or b(', $'))..a.Items.lease.weekly..b('È+Õı'))or d.housing=='own'and b(' ')or d.tent and b('')or b(' ')
a.card(8,208,464,60,a0 and a.go('politics')or function()a.open('jobs',1)end)a.text(18,216,b('–†'),100,17)a.bold(18,238,a0 and(b('–ú—ç, ')..k.title(dW)..', $'..a.Politics.mayorSalary())or m and((m.posTitle or d.jobTitle or'')..', $'..m.weeklyPay..b('È+Õı'))or b(' '),420,19)
a.bold(446,222,'‚Ä∫',22,28)a.card(8,276,464,60,function()if Q()then a.screen='housing'else a.err=b('–ñ@¡ ˇKyjÒ')end end)a.text(18,284,b('–ñ¡'),100,17)a.bold(18,306,dK,420,19)a.bold(446,290,'‚Ä∫',22,28)
a.bar(352,b('–ó  ‚Ä∫'),d.health,100)for e=1,4 do a.hit(8,346+(e-1)*34,464,34,function()a.open('care',e)end,'care '..e)end
a.bar(386,b('–ëXGDI ‚Ä∫'),d.energy,100)a.bar(420,b('˜  ‚Ä∫'),d.satiety,100)a.bar(454,b('¯  ‚Ä∫'),d.stress or 0,100)
a.bar(488,b('¯'),d.mood or 60,100)local j=a.Week and a.Week.diagnose(d)if j and j.btn then
a.wrap(j.body,524,444,22,4)a.btn(8,622,464,62,j.btn,j.act)else
a.wrap(b('ˆ¡ÈL&U‡ BsAL‹oıKYzÂ.'),530,444,25)
a.btn(8,622,464,62,b('¿À⁄+Õ&Ù Bs'),a.go('week_plan'))end
elseif a.filter==2 then
local aC={}for F=1,D.craftCount()do local C=D.craftLevel(d,F);if C>0 then aC[#aC+1]={F,C}end end
table.sort(aC,function(g,c)if g[2]==c[2]then return g[1]<c[1]end;return g[2]>c[2]end)
local dC=a.ru and{'–≥—Ä–∞–º–æ—Ç–Ω–æ—Å—Ç—å','—à–∫–æ–ª–∞','—É—á–∏–ª–∏—â–µ','—É–Ω–∏–≤–µ—Ä—Å–∏—Ç–µ—Ç'}or{'literacy','school','college','university'}a.text(16,210,b('˙J=O&')..dC[d.edu or 1]..b(' ¬∑  ')..(d.weeksExp or 0)..b(' .'),448,18)
local c=240
if#aC==0 then c=a.wrap(b('–†Ù¡P LÍVH˙BJDK*JfFr·DGy(–ú…E‚Üí –õı) B*Â.'),244,444,26)+6 end
local o,y=a.pager(398,#aC,3)for e=o,y do
local F,C=aC[e][1],aC[e][2]a.bold(16,c,D.craftName(F),250,19)a.text(270,c,D.craftRankTitle(C),110,17)a.bold(384,c,'+'..D.craftWageBonusPct(d,F)..'% $',88,18)a.box(16,c+27,448,12);a.ink(18,c+29,G(444*H(C,0,100)/100),8)c=c+50
end
local aw=D.statNames()
a.line(14,456,466,456)for l=1,6 do
local bs=462+(l-1)*32
a.text(16,bs,aw[l],176,19)for e=1,10 do local g=198+(e-1)*20;if e<=d.stats[l]then a.ink(g,bs+4,16,14)else a.box(g,bs+4,16,14)end end
a.bold(404,bs,tostring(d.stats[l]),60,20,true)end
a.btn(8,656,464,44,b('ËS&GeI')..a.Odds.level(),function()a.Odds.said=nil;a.open('train',1)end)
elseif a.filter==3 then
local aw=a.ru and{[0]='–ö–∞—Ä–º–∞–Ω—ã','–°—É–º–∫–∞ —á–µ—Ä–µ–∑ –ø–ª–µ—á–æ','–ì–æ—Ä–æ–¥—Å–∫–æ–π —Ä–∞–Ω–µ—Ü','–ü–æ—Ö–æ–¥–Ω—ã–π —Ä—é–∫–∑–∞–∫','–≠–∫—Å–ø–µ–¥–∏—Ü–∏–æ–Ω–Ω—ã–π —Ä—é–∫–∑–∞–∫'}or{[0]='Pockets','Shoulder bag','City pack','Hiking pack','Expedition pack'}a.bold(16,208,aw[d.bagType or 0],448,21)
a.bar(240,b('ˆ  ')..D.maxWeight(d)..b(' '),D.curWeight(d),K(1,D.maxWeight(d)))a.bar(270,b('˙—ä¡  ')..D.maxVolume(d)..b(' '),D.curVolume(d),K(1,D.maxVolume(d)))local z={}if(d.rations or 0)>0 then z[#z+1]={b('¿¡ √ó ')..d.rations,b(' +40'),b('˜—ä'),p.eatRation}end
if(d.meds or 0)>0 then z[#z+1]={b('–õ √ó ')..d.meds,b('O·÷XrDeI[€O'),b('¿'),p.takeMeds}end
if d.tent then z[#z+1]={b('¿'),b('   +48  +24')}end
local bd={}for aa,B in pairs(a.Items and a.Items.bag or{})do if B>0 and a.Items.def(aa)then bd[#bd+1]=aa end end
a.Items.tidy()table.sort(bd,function(o,y)local g,c=a.Items.worn(o),a.Items.worn(y);if g~=c then return g end;return o<y end)for W,aa in ipairs(bd)do
local cS=a.Items.worn(aa)
local j,B=a.Items.def(aa),a.Items.bag[aa]local O,aq=a.Goods and a.Goods.G[aa],a.Goods and a.Goods.w[aa]z[#z+1]={(cS and b('¯ : ')or'')..b(j[2],j[3])..(B>1 and(' √ó '..B)or'')..(O and O.k~='now'and aq and b(' t+Õ&')..aq or''),a.Items.note(aa),O and O.k=='now'and b('¿')or a.Items.SLOT[aa]and(cS and b('˜')or b('¯'))or nil,function()if a.Items.SLOT[aa]then a.Items.dress(aa)else a.Goods.use(aa)end end}
end
local o,y=a.pager(644,#z,5)if#z==0 then a.text(16,316,b('¿DH¯ÔUC∆”¡ﬂÈ·Y.'),448,19)end
for e=o,y do
local n=z[e];local c=306+(e-o)*66
a.card(8,c,464,60)a.bold(18,c+7,n[1],n[3]and 310 or 440,19)
a.text(18,c+33,n[2],n[3]and 310 or 440,16)if n[3]then a.btn(338,c+6,128,48,n[3],n[4])end
end
else
local bw=a.Past
local c=a.wrap(D.bioLines(d)[1]..'. '..D.bioLines(d)[3]..'.',208,444,22,2)+4
local cP=bw.vetText(d)if cP then a.bold(16,c,cP,448,18);c=c+26 end
for W,cN in ipairs(a.Story.traitLines(d))do
if c<400 then a.bold(16,c,cN[1],448,18);c=a.wrap(cN[2],c+23,444,20,2)+4 end
end
a.line(14,c,466,c);c=c+8
for l=#bw.life,1,-1 do
local n=bw.life[l]if c>500 then break end
a.bold(16,c,tostring(n[2]),56,18)c=a.wrapAt(n[3],78,c,386,21,2)+6
end
a.btn(8,552,464,54,b('ˆÌABXdEYM'),function()a.open('life',1)end)a.btn(8,612,228,54,b('–òDi~B˘P'),a.go('fate'))a.btn(244,612,228,54,b('–•'),function()a.open('journal',1)end)
end
p.dock()end
local function dd()p.topBar(false)local d=a.person
a.bold(16,84,b('˛'),220,24)a.bold(240,84,a.dollars(d.cash),224,24)local ap={}r.emit('deal_cards',ap)local o,y=a.pager(644,#ap,7)for e=o,y do
local c=124+(e-o)*73
a.card(8,c,464,67,ap[e][2])local W,bP=ap[e][1]:gsub('[^\128-\191]','')if bP>40 then a.wrap(ap[e][1],c+10,416,22,2)else a.text(20,c+21,ap[e][1],416,20)end
a.bold(446,c+18,'‚Ä∫',22,28)end
p.dock()end
local bu={rent={'¸'},jobs={'–†'},clinic={'–ë˘'},edu={'–£¡'},mayor={'–ú—ç'},price={'–¶'}}
local function dD(e)if bu[e]then return b(bu[e][1],bu[e][2])end
local aa=tonumber(tostring(e):match('^item_(%d+)$'))local j=aa and a.Items and a.Items.def(aa)return j and b(j[2],j[3])or tostring(e)end
local function dR(s)local ce,bU=a.logbook or{},E.pageSize
local bR=(a.logPages or 0)*bU
local O=bR+#ce-s+1
if O>bR then return ce[O-bR]end
local bi=G((O-1)/bU)+1
if p.arch.n~=bi or p.arch.g~=a.gid then p.arch={n=bi,g=a.gid,e=E.readArchivePage('lg',bi)}end
return p.arch.e[O-(bi-1)*bU]or'‚Äî'end
local function dk()
p.topBar(false)a.bold(16,84,b('˛'),448,24)a.tabs({b('–•'),b('˙ '),b('–ó'),b('–ì')})if a.filter==1 then
local cM=(a.logPages or 0)*E.pageSize+#(a.logbook or{})
local o,y=a.pager(646,cM,4)if cM==0 then a.text(16,230,b('ÛÍO‡EhÓ@›.'),448,20)end
for e=o,y do
local c=210+(e-o)*108
local n=dR(e)local ep,b3=n:match('^(.-) ¬∑ (.*)$')a.text(16,c,ep or'',440,16)
a.wrap(b3 or n,c+22,444,23,3)a.line(14,c+99,466,c+99)end
elseif a.filter==2 then
local h=k.S(a.sel)or Q()local cf=h and ab.ensureCity(h)or{}a.bold(16,210,h and k.title(k.Cities()[h])or k.shortPlace(a.sel),448,21)local at={}for e in pairs(cf)do at[#at+1]=tostring(e)end
table.sort(at)local o,y=a.pager(646,#at,5)for e=o,y do
local t=cf[at[e]]local c=242+(e-o)*80
local ca=(a.elapsed or 0)-(t.obsDay or 0)a.card(8,c,464,74)a.bold(18,c+8,dD(at[e])..': '..t.val,440,19)a.text(18,c+42,t.src..' ¬∑ '..(ca<=0 and b('')or ca..b(' . '))..(ab.isStale(t,at[e]=='jobs'and'vacancy'or'price')and b('F“EOﬂ')or''),440,17)
end
if#at==0 then a.wrap(b('–¢« sO^VH¿GŒIB∆SC◊ŒÊFJ∆SCı^@BÂSCV.'),250,444,26)end
elseif a.filter==4 then
local aN=a.Press.issues
if#aN==0 then a.wrap(b('ˆdˇ¡ hLÂMBVH˜^UNRXKJÈŒ˘&˚–ú…E‚Üí –ìV˝.'),230,444,26)end
for l=#aN,1,-1 do
local c=210+(#aN-l)*72
a.card(8,c,464,66,function()a.Press.view=aN[l].n;a.open('press',1)end)
a.bold(18,c+8,a.Press.monthName(aN[l].n),440,19)a.text(18,c+37,a.Press.headline(aN[l]),440,17)end
else
local z={}for W,F in ipairs(ab.contacts)do z[#z+1]=F end
table.sort(z,function(g,c)if g.trust==c.trust then return g.id<c.id end;return g.trust>c.trust end)
local o,y=a.pager(646,#z,5)if#z==0 then a.wrap(b('–óYW LÍVHÿOCy˚–ú…E‚Üí –õı˝.'),230,444,26)end
for e=o,y do
local F=z[e];local c=210+(e-o)*86
local i=k.Cities()[F.cid]a.card(8,c,464,80)
a.Face.who(13,c+5,0.62,F)a.bold(84,c+8,F.name,240,20)a.text(84,c+34,F.role..' ¬∑ '..(i and k.title(i)or'?'),376,17)a.text(84,c+56,(a.Social and a.Social.friendTier(F.trust)or'')..' ¬∑ '..F.trust..'/100',440,16)a.box(330,c+14,130,12);a.ink(332,c+16,G(126*H(F.trust,0,100)/100),8)
end
end
p.dock()end
function p.walkTo(an)local R,u=a.Way.start('foot',an);if not R and u then a.err=u end;return R end
local function dz()local d=a.person
a.header(k.shortPlace(a.hero)..' ‚Üí '..k.shortPlace(a.sel))local a2,ch=k.routeSteps(a.sel),k.routeCost(a.sel)
if a.sel==a.hero then a.wrap(b('ˆdÔCŒ.'),90,444,28);a.bottom(a.go('map'));return end
local c=80
if a2 then
local cy=math.ceil(ch/5)local bI=D.stepEnergy(d,ch)local cr=K(0,d.energy-r.cfg.energyStop)local bh=K(G(K(0,(a.hour or 8)+cy-22)/14+0.99),bI>cr and 1+G((bI-cr)/60)or 0)
a.bold(16,c,b('¿ ')..cy..b(' ')..(bh>0 and(b(' tU¡w&')..bh)or''),448,24)a.text(16,c+36,b('–£¡KXGD&')..bI..b('  ')..d.energy..b(' ¬∑ : ')..(d.rations or 0),448,18)
c=c+70
if bh>0 then
c=a.wrap(d.tent and b('¯ Î¡ﬂÈMQÒ')or b('¯ Î¡ÌL f‹]+&[XUFB‡Ep[VH¿MQÍ@BLÍY¡+Ò'),c,444,25)+6
if(d.rations or 0)<bh then c=a.wrap(b('¿WyeF]U.'),c,444,25)+6 end
end
else
c=a.wrap(b('¿W]ıAh’&÷XH¯Ô*XTF“DFL€ @B[¡.'),c,444,27)+10
end
local ao=a.Items
if ao and ao.lease and k.S(a.sel)~=ao.lease.cid then
c=a.wrap(b('˜ @Rd—äsV&A∆SCBÎ¡ÌJSQﬂ.'),c,444,25)+6
end
c=K(c+8,330)if a2 then
a.btn(8,c,464,72,b('–ò '),function()local an=a.sel
local ct=function()p.walkTo(an)end
if a.Jobs and a.Jobs.guardLeaveTown then a.Jobs.guardLeaveTown(an,ct)else ct()end
end)c=c+80
end
if a.Transit and a.Transit.tripOptions and a.Transit.tripOptions(c-8)then c=c+70 end
if r.screens.transit then
if Q()and k.S(a.sel)then a.btn(8,c,228,62,b('–ë'),function()a.open('transit',1)end)end
a.btn(Q()and k.S(a.sel)and 244 or 8,c,Q()and k.S(a.sel)and 228 or 464,62,b('¿'),function()a.open('transit',3)end)
end
a.bottom(a.go('map'))end
local function dn()a.header(b('–ßƒLT *T'))local aw=a.ru and{'–ì–æ—Ä–æ–¥–∞ –∏ –¥–µ—Ä–µ–≤–Ω–∏','–î–æ—Ä–æ–≥–∏ –∏ –º–æ—Å—Ç—ã','–ñ–µ–ª–µ–∑–Ω—ã–µ –¥–æ—Ä–æ–≥–∏','–†–µ—Å—É—Ä—Å—ã','–†–µ–ª—å–µ—Ñ –∏ –ª–µ—Å','–¢–µ–º–ø–µ—Ä–∞—Ç—É—Ä–∞','–ù–æ–º–µ—Ä–∞ –¥–æ—Ä–æ–≥'}or{'Settlements','Roads and bridges','Railways','Resources','Hills and forest','Temperature','Road numbers'}
for e=1,7 do
a.btn(8,74+(e-1)*68,464,62,(a.on[e]and'‚óè  'or'‚óã  ')..aw[e],function()a.on[e]=not a.on[e];a.layerKey=nil end)end
a.btn(8,556,464,62,(a.mapLite and'‚óè  'or'‚óã  ')..b('¿GÁ~TA(D≈CiVﬂ)'),function()a.mapLite=not a.mapLite;a.layerKey=nil;E.saveIndex()end)
a.bottom(a.go('map'))end
local function dv()a.header(a.debug and b('¸Me”I(fÀT)')or b('ÛXAEŒ˘'),k.shortPlace(a.sel)..' ¬∑ '..a.stamp(0))local ci=a.current()local cT=(k.Z(a.sel)==3 and k.O(a.sel)>=55)and 4 or k.Z(a.sel)
for m,dT in ipairs(a.calendar())do
local g=8+(m-1)%3*155;local c=80+G((m-1)/3)*118
local f=a.heat(a.sel)-a.temps[cT][ci]+a.temps[cT][m]a.btn(g,c,152,110,nil,a.debug and function()a.date(m);k.updateRoutes();a.screen='map'end or nil)a.text(g+4,c+18,dT,144,19,true)
a.bold(g+4,c+52,(f>0 and'+'or'')..f..'¬∞',144,25,true)if m==ci then a.ink(g+16,c+94,120,7)end
end
a.wrap(b('ˆ j BrjAfO·÷[C@FAU¡Í*œ˘C+Ò'),570,444,25)
if a.playing()and not a.debug then a.btn(8,630,228,54,b('¿GÏŒ˘'),function()p.live(30)end);a.btn(244,630,228,54,b('¿À⁄+Õ'),a.go('week_plan'))end
a.bottom(a.go('map'))end
local function dp()a.header(b('–úı'))
local V={{b('˜'),a.go('slots')},{b('–údB∆SCO'),function()a.open('roster',2)end},{b('–ëW◊CUÊ'),a.go('keys')},{b('¸ '),function()a.Guide.topic=nil;a.screen='help'end},
{b('¯'),a.go('settings')},{b('¯ '),function()a.Guide.newGame()end},{b('ˆByYM'),function()if a.playing()then E.saveSlot(0,true)end;a.home()end},{b('ˆ  '),a.quit},
}for l,A in ipairs(V)do a.btn(8,72+(l-1)*66,464,59,A[1],A[2])end
a.text(16,606,'Life17 '..r.ver..b(' ¬∑  #')..a.seed,448,18,true)a.bottom(a.go('map'))end
local function dw()a.header(b('¯'))local function bo()E.saveIndex()end
a.btn(8,80,464,70,b('–Ø: '),a.otherLang)a.btn(8,160,464,70,b('–ëW◊CUÊ&ƒÕı'),a.go('keys'))a.btn(8,240,464,70,b('¸: ')..(a.mapLite and b('∆ÁFDJ')or b('')),function()a.mapLite=not a.mapLite;a.layerKey=nil;bo()end)
a.btn(8,320,464,70,b('˜»~J&')..(a.noEvents and b('ı')or b('ı')),function()a.noEvents=not a.noEvents end)a.btn(8,420,464,60,b('˜DOC∆J'),a.go('diagnostics'))a.btn(8,490,464,60,b('˙: ')..(a.debug and b('ı')or b('ı')),function()a.debug=not a.debug;a.layerKey=nil end)
a.bottom(a.go('menu'))end
local function de()a.header(b('˜DOC∆J'))local a1=a.mem()local V={{'Lua',tostring(_VERSION)},{b('ˆ'),r.ver},{b('¿'),a1 and(G(a1)..' KB')or'‚Äî'},
{b('¿, '),a.highGC and(G(a.highGC)..' KB')or'‚Äî'},{b('–ßO^Bp√'),E.ioReads..' / '..E.ioWrites},{b('ËN J+O'),E.lastSaveBytes..' B'},{b('–ú'),'#'..a.seed..', '..(a.totalHex or 0)},
}for l,A in ipairs(V)do
local c=80+(l-1)*52
a.text(16,c,A[1],260,20);a.bold(280,c,A[2],184,20)a.line(14,c+40,466,c+40)end
a.btn(8,470,464,62,b('˙wXÏﬁ'),function()if ctx and ctx.gc then pcall(function()ctx.gc:collect()end)end
end)a.bottom(a.go(a.playing()and'settings'or'start'))end
r.reg('ui_shell',{drawFallback=cm,dock=p.dock,startLife=p.startLife,createLife=p.createLife,screens={start=cm,import11=di,slots=dy,roster=du,bio=c9,
new=dq,code=db,creator=dc,letter=dl,map=cl,world=cl,place=dt,go_walk=dA,city_item=da,hero=dh,deals=dd,journal=dk,
trip=dz,inspect=dj,layers=dn,season=dv,menu=dp,settings=dw,diagnostics=de,}})
end
do
local a=r.V
local G,ac,K,H=r.math.fl,r.math.min,r.math.max,r.math.clamp
local b=a.L
local k,D,E=a.World,a.Hero,a.Store
local function J(C)return b(C[1],C[2])end
local I={topic=nil}a.Guide=I
local b7={{{'¯,  '},{'–ë€ ‹BUI”¡K24 XGDFA*fO·÷40H¸QA@B»ˇS&˚–ú…˝F˚–ñ@¡˝.'},function(d)return d.housing~='none'end,'housing'},
{{'¯ '},{'˚–ú…˝F˚Ëf˝H–ëNSCıı LXˇı&KBY◊ufGıKÓsıˇı.'},function()return a.Jobs.current~=nil or a.Biz and#a.Biz.firms>0 or a.Politics.mayorCid>0 end,'jobs'},
{{'˛ÏELÊ'},{'¯SC˚¯sP˝RÚH¿QKEL+ÕOTFsAB@¡ Ì.'},function(d)return(d.weeksExp or 0)>=1 end,nil},
{{'˙ $50'},{'–≠ƒpq*[€HˆJ DKK$6F∆ˇeY~+Õ~jÒ'},function(d)return d.cash>=50 end,nil},{{'ˆSÌ@B◊JDBy≈Œ'},{'ˆN~WÀ&˚–ú…˝F˚–£¡˝H¯◊uJD¡KBF*T’^+.'},function(d)return(d.edu or 1)>=2 or a.EduLaw.course~=nil end,'edu_law'},
{{'ÛYWSÌqı'},{'˚–ú…˝F˚–õı˝H˛z~LTKJfFL“KeF∆[›ıKAo.'},function()return#a.Know.contacts>=2 end,'place'},
{{'ˆJFJB‡ES'},{'˜w^’FpXFÙF≈ÓE—çJFjH–¶PBKy˚˛P˝.'},function(d)return d.housing=='own'or a.Biz and#a.Biz.firms>0 or a.Family and a.Family.p~=nil or a.Politics.mayorCid>0 end,'goals'},
}function I.nextStep()for e,q in ipairs(b7)do if not q[3](a.person)then return e,q end end end
local a6={{{'˜ ‡EYQ'},{'BBƒÔCÕU'}},{{'–ßƒ*—çJ+'},{'DGÍÚFP'},{
{'ˆN~DGT:R≈FeFjC(–ó)FXGDI(–ëX)FZDI(˜)FNd(¯N)H¿N◊CB][F]H¯NdY»j.'},
{'ˆOrﬁIÀ’H˚¸Ÿ˝&ÂAH˚–ú…˝:R¡Fƒ“‘Õ yjH˚–ìG˝&jFOFTH˚˛P˝:R¡ YQH˚˛+O˝&ƒÔC.'},
{'–†’]CUB≈O&˚˛e˝ B˚¯sP˝H˙B…ILB*T’]—çJ+.'},{'˜GÍq=^WW^JAf‹oVﬂH˜PÍÓAÚRJˇ÷Yp.'}}},
{{'¸ ¡ '},{'eF+ÕFYF'},{{'¸’CÕEpO·÷‰&∆TFJF¡H¸A‰dW@√FYSC˚˛e˝&G^fJf÷eFL…FLKB∆¡ÌpAR›Ù.'},
{'˚¯sP˝ ∆o÷ÙI+^JH–ïÓBÓSÌZ-ƒoUF≈~EÁUSÌB∆Ko.'},{'–¢Ù JfdBsr*+ÕıRJıKy˚¿Àh+Õ˝&YSC*DGrJAKQ.'},
{'–úŒ˘ ˘PW]“‘∆ÏN€ Me”&YSC*Q.'}}},{{'˜@F[€OFN'},{'ƒo÷BƒV'},{
{'–ëXGDIwJˇ÷ZE&L ‹^75Fy»ˇSB60F*œ˘C24H˜*fO·÷K32 E56.'},{'¯SC*ı^LTQPIRN+^DG&fGVﬂFƒqO]ÕQH¯NdO·ıKFFFfH–£ “EJ~AsK·.'},
{'–£NVI“U&KÁGDF[€OFJd*JfFoiF[XABLDH–¢«^iu*X LTpÈ˚–ìG˝F˚–ój˝.'},
{'ËÈX ∆XSC›f&¡C[€BYMA[QH¿›CNB“‘∆[ÏIAw‡E≈¡T.'}}},{{'ËfAB¡'},{'TuJD¡KM='},{
{'–ïDI∆Á~JfFCÃdzÊFB…Aq“H¿X T’RT^Y√UF‡Eo]hQVHˆ jFCÕAF‰ˇCJˇı.'},
{'–ñM=CJD¡KqY◊WH–ßN€ rŒ˘y*—çJh˚Ëf˝ LSÌUÍ˚¿=O˝.'},{'ËÈ+Õı *JfCNKzUCÕEBÕıK‡EzT&J˘FUFLGFVMF∆XTFTFf¡H–¢B€d”ıKeFY◊uBÀH˙ JfCLZRLYıFBh‡A»G.'},
{'ˆXSPF·ODdB¡BXKy≈dET:RJCWGDFÓsSCADMDı BZœwHˆJF·DJF≈L¡dBÓs=QPB◊€ıKy¡À.'},
{'–¢¡À~JfA+H–ò+JFYe˘ABYMOÍLÀıKyW·GÊ&Ÿ]≈~BYWDo.'},{'¯AÓÔCyJC“‘I…«]@BJH–≠ƒ◊JıKy˚˛P˝F˚˜Ô˝.'}}},
{{'˛  '},{'WQF‰DÊFU'},{{'˛]LÂıKZ◊]@BDGK*w¡]‰DHˆÃBdB≈VFCÂFACFB”¡CœOCWQ.'},
{'¿À⁄j”&˚–ú…˝F˚¿À˝H¯SC*ıC”OC@B‰DFBOrLSﬂR¡FƒqO]“‘ÕQ.'},{'–ßÔ^·⁄@BpX “‘◊ÂÏBJfQFA“‘ÂÏL UqBLDGÏw¡.'},
{'˜GKLÊ&¡◊CÃKB∆”ıFjCÎXK=≈.'}}},{{'˜¡ '},{'À¡F·FpX'},{
{'¯OCqÀÍA$350&⁄h≈÷JHËÈ+Õı po&ZoFTF˘Y.'},{'–úDNW^B—ÑiCÃ‘J≈OCj”Hˆ Q]˘eC]hıﬁFysU]jCJdJ]…HÛ“ıKJ*B—Ñ@‹.'},
{'–ó”OCÕSÌ*˘A@BfÕH¸’RJıKYYOCB»z=OF’]ÎDJoıKU◊Ò'},{'¸A˘= [CFÃe JıˇH˙⁄CJfVFLÍ◊Èf—ä€H¯CQ÷+ *[CÕ? ˛Cﬁ wFDMUC”D F‘A∆GB⁄ÕE∆”D.'}}},
{{'˛'},{'TŸF@VFMQT'},{{'¯ATCYSC*j B˚–úz˝H¿W]KE‰]BXGDFUıKyMQH–ë@VdBLÍD≈Ò'},
{'¿Ns M+^jRSCo-BÍBTDw.'},{'–£MBY[&WQr”KzFJfrLNVH˙uNKEÀC˚Ëf˝.'}}},
{{'ËSCB‹'},{'GeFOF'},{{'˚–ìG˝F˚ËS˝H˙K”ıKJfF‹FÕBBH¸^GeIf‹o÷X‘OCR›ÙY˘Q.'},
{'–•JNDrLO·ıK≈OGW^JÈeF‘h[C]*BKYMUH˜@AB◊UœwDIXKqXBB[€.'},
{'–®dSıÌR&]B=WDIıKKLœ˘F»OCKfT= BYOFÀAyjCo÷BU.'},
{'˚˛P˝&’ÍLJZFF„ABByLMH–ß]CJVF][CpQﬁ.'}}},{{'˜˘*BDGœ'},{'ŒOFzFÀo'},{
{'˚˛P˝F˚–úT˝H˜F≈VzCB◊DH˜YMAJıKEwCAPFL—çZrı JfrhGÒ'},{'ˆZG^W˘NKyZ]CjCAŒ˘ LBh”¡KB+FBÀ◊H¿ﬁIj= A70 +^SıÌDGFBAO ≈.'}}},
{{'ÿsO~B'},{'T—ÑFVF˘FMıŸ'},{{'–ê˘BLÂıKy[ j”FLCEP—ÑÃH¿Ns LÂW^—ä€SCupX&oVFƒ…IZE◊ŒTH˜w^pX ZC“‘◊…B*.'},
{'¸—ÑFi·NTFDO˘FÊUFVFw B—ÑN·HËÈ+ÕıRJıFƒsSH–£MBÂqj”FBıB.'},
{'ˆÂqeVÌT^Œ˘H–ïELT÷eF∆s¡«^ADW.'}}},{{'–•AB”O'},{'»—äOF—çŸFV'},{
{'˙—äO~BÀ⁄jALToıKX‘BƒH–ßƒh∆”¡ﬂF∆”¡K@Bh∆”¡K&YSC*”OF˚¸ Ã˝.'},{'–•ÃRdBYoVCH–£«^BYS«^GRKÎNÃı ˘eFDM«CZıﬂRÓıH–£=„dBDJ ÕıKP=Í=„Ò'},
{'¿Á~BjT~Ù~ÎYKjFE+^=„Kq—çGHˆMdBJAh∆”ıﬂH¯A…ESEN€ +Õı ÎXKU◊^P=.'},
{'¯Aw¡]‰DCDGCƒXUH–õıCoC”OCÕSÌ*—çŸBBWQ&≈DJROF—Ñ√RF@¡ L ‹.'},
{'–ñMD ÷EoqjC@BH–ß…UEhÂS&EﬁCY÷ŒIj.'}}},{{'–£œ˘ABpW'},{'JSPF”Fı·'},{
{'ˆ U]jC“KJSH˙ WP¡uF]Ï¡JH–ë€UDIjA*ysO E¡.'},
{'–ú‘B“&T·«FÔC’·FM¡FJ«H–¢BjALRBÕıKoqWG¡]œ˘H–†ÈT’^DJhw.'},
{'–¢ıdDKh€H˙Ô¡UE€KyœıFB◊XK⁄Ÿ]Ò'}}},{{'–ësdBDGÊ'},{'z«FjFf«'},{
{'˙ s ÷VH¿isVCJFSCz«&Ÿ]ÃdzÊFA˘edBJfAzH–ìj fDJoıKŒ˘.'},
{'ˆPÊCDGBeıKT&PF›FfYF·F·ŸF—çGGF“ÃeFpLsOF»NQiH–ò sÀ÷P=uq+FADGKeBBY.'}}},
{{'–õı  '},{'zFı=FV'},{{'˛=NCJD¡KKD≈ BL“ˇBBŸVFŒBEP=Cp.'},{'˜ ÙFƒo]œF“‘—äQÌBOﬂH˛V]Ã«R≈~BeFQEX⁄ O ∆[KorDiı.'}}},
{{'–ì  —ç'},{'◊‹FTYFﬁÊ'},{{'–ßZdD —çGFÃdQ…QF…UDIBLXAÁHÛZ]RqıVFDGÍBX»≈O&OC22% O·ı.'},
{'–ú—ç “÷+DF+DBBLDGÏLB¡H–õıBpLYıF‡Eœ@√.'},{'–ú—ç BYMOuLœ˘BNKh‡”FArYoVC◊&XUrQK»UEWÚŸFzrMEBÊH–ß…«^L=¡KVPH˜YMAJYÒ'}}},
{{'˜  '},{'GÊFL@=OFT'},{{'–£ T’^DJdw^W&˚˛P˝F˚˜ BpW˝F˚¸XqDJ«˝H˜Gup√KK≈DOFKdBKZFyWZ‹^JRdLM√.'},
{'˜GuWGFŒBYﬁIwQF“rLZÏ≈FÎ r@BÚÃIeH¿›CÎYO~hJ”ı.'},
{'–óADE“K L+UFAC…INY~TFƒB¡H˛ETBŒ˘Ai&M»F∆OC@BL‡.'},
{'ˆ ıC“‘∆ÏJrŒ˘ @BXH˛›G‘◊TıKLÓCL=dGTFLÓC[ELÒ'}}},{{'˛eBj”'},{'ıVFL‡F˘eQ'},{
{'–ìj ¡K*[ı qpQFRzBsÎﬁ^BqÙœHˆ ˚–ëıV˝ YSC*DGÂ&SFWEŸ]ı^BƒWEL‰V.'},
{'–ò Td“‘ﬁIıı H–ß][C[F]W≈C≈H˜ eB“‘ AJO˘&’“^ZAPFBoqK√Q.'},
{'ÛN= jr“÷TFyJH–ìj LOK¡FƒdM&YMAŸœTFLZ]L¡«^J”OFLZ]œ˘.'}}},
{{'Ëdj”'},{'QFs«F»À◊'},{{'–£ JUywBYF’DQuBL’H–¶e h‡A&oVFƒÎj H˚¿À˝F˚˜√W˝ LTKC”O~EJY.'},
{'ˆ Q]JhÙ~jFA·dBLL«CÕA∆”ıK[Ò'},{'¿XL«^˘ BÎ¡]ÁwÈsU]Jh=K≈H–†√Re B◊„C…H˛PE“‘€.'},
{'¯MOuLœ˘BA+Õ«^WÚKÕ÷»Àd≈F—ç LXAÎ‹oVH–ßN€ VCXAÎ¡KU◊^YMO.'}}},
{{'¸UBBJ+O'},{'W◊CUÊFÊ'},{{'–ëW◊]UT]“‘YYÏw¡&eF+ÕıFŒ˘F»sFÀÂH˚–úeı˝F˚–ëW◊CUÊ˝.'},
{'–òAJVÌALÓCT’EH–®…IuÃ«FZdN +WE+.'},{'–ìGy”ıKX⁄J BJKy˚¯=^O˝H˙O]G]“‘∆ÏJ«CO.'}}},
}local function dg()local i=I.topic and a6[I.topic]if not i then
a.header(b('¸ '))local s=#a6
local f=ac(68,G(618/G((s+1)/2)))for e,j in ipairs(a6)do
local g,c=8+(e-1)%2*234,72+G((e-1)/2)*f
a.card(g,c,e==s and s%2==1 and 464 or 230,f-4,function()I.topic=e end)
a.bold(g+12,c+7,J(j[1]),e==s and 440 or 210,19);a.text(g+12,c+f-33,J(j[2]),e==s and 440 or 210,16)end
a.bottom(a.go(a.playing()and'menu'or'start'))return
end
a.header(J(i[1]))local c=80
if i[3]then for W,q in ipairs(i[3])do local cL=#i[3]>=5;c=a.wrap(J(q),c,444,cL and 22 or 26)+(cL and 12 or 16)end
else
local au=a.playing()and a.person.alive
local T=au and I.nextStep()local b1=0
for e,q in ipairs(b7)do
local ck=au and q[3](a.person)a.box(14,c+2,20,20);if ck then a.ink(18,c+6,12,12)end
a.bold(46,c,J(q[1]),420,20)if not ck and b1<4 then b1=b1+1;c=a.wrapAt(J(q[2]),46,c+27,418,22,3)+8 else c=c+36 end
if e==T and q[4]and r.screens[q[4]]then a.btn(46,c,240,42,b('¿'),function()I.topic=nil;if q[4]=='place'then a.open('place',3)else a.open(q[4],1)end end);c=c+50 end
end
end
a.btn(8,a.frameOn and 626 or 650,228,56,b('ˆ '),function()I.topic=nil end)
a.btn(244,a.frameOn and 626 or 650,228,56,b('˛'),function()I.topic=I.topic%#a6+1 end)a.bottom(a.go(a.playing()and'menu'or'start'))end
function I.newGame()a.draft='';a.candidate=nil;a.originPick=1;I.hid=nil;a.screen='pick'end
local function ds()
local N=E.loadIndex()a.header(b('¸  ?'))local z={}for aM=1,N.nextHid do z[#z+1]=N.heroes[aM]end
if#z==0 then a.wrap(b('–óŒIKoBGH˜”Cw&Fœ˘FL»UDH˙⁄JOﬂFBY ]“‘WEX‘+.'),90,444,28)end
local aP
a.Face.coarse=#z>5
for e,f in ipairs(z)do
if e>8 then break end
local g,c=8+(e-1)%2*234,68+G((e-1)/2)*116
if I.hid==f.hid then aP=f end
a.card(g,c,230,110,function()I.hid=f.hid end)if I.hid==f.hid then a.box(g+3,c+3,224,104);a.box(g+4,c+4,222,102)end
a.Face.draw(g+8,c+18,0.76,f.note and f.note:find('%.')and f.note or a.Face.of(f),f.age)local dF,dO=f.name:match('^(%S+)%s*(.*)$')a.bold(g+92,c+14,dF or f.name,132,19);a.text(g+92,c+38,dO or'',132,18)a.text(g+92,c+64,a.years(f.age),132,17)local aG,s=1,0;for B=1,6 do if f.stats[B]>s then aG,s=B,f.stats[B]end end
a.text(g+92,c+85,D.statNames()[aG]..' '..s,134,15)end
a.Face.coarse=nil
local function cB()a.candidate=E.loadHeroTemplate(aP.hid);return a.candidate end
if aP then
a.btn(8,540,464,66,b('–ò: ')..aP.name,function()cB();a.screen='new'end)
a.btn(8,612,228,52,b('–ò'),function()cB();a.screen='creator'end)a.btn(244,612,228,52,b('–£'),function()a.confirm(b('–£ ?'),aP.name..b(' √€+K √TH¯QCBÁÃﬂ.'),function()E.deleteHeroTemplate(aP.hid);I.hid=nil end,b('–£'))
end)elseif#z>0 then a.text(16,560,b('¯SC*G.'),448,20,true)end
a.btn(8,670,228,50,b('˜ G'),function()if#z>=E.maxHeroes then a.err=b('–ú… [CV&NSCW-O.');return end
D.reroll();a.screen='creator'end)a.btn(244,670,228,50,b('¿N◊RD≈«'),function()D.reroll();a.screen='new'end)a.btn(8,728,464,62,b('¯'),a.go(a.playing()and'menu'or'start'))end
local function bp(s)return function()a.UI.live(s)end end
local aR={{'page',{'–õD DJO˘'}},{'day',{'¿GÏe'},bp(1)},{'week',{'¿GÏ+Õı'},bp(7)},{'month',{'¿GÏŒ˘'},bp(30)},{'rest',{'˛eIfA€ e'},function()if a.Week.pendingAny()then return bp(1)()end;local aO;r.tx(function()a.Week.restDay()end);a.err=b('ˆXU:RRM√.')end},
{'eat',{'Û»s t$2'},function()local d=a.person
if k.S(a.hero)and d.cash>=2 then if d.satiety>=92 then a.err=b('ˆ .')elseif a.Week.spend(45)then r.tx(function()d.cash=d.cash-2;d.satiety=ac(100,d.satiety+42)end);a.err=b('Û»sMH˜ZDI')..d.satiety..'.'end
elseif(d.rations or 0)>0 then a.UI.eatRation()else a.err=b('¯÷BD[=FBT.')end
end},{'back',{'¯'},function()a.back()end},{'save',{'˜JOIz'},function()if E.saveSlot(0,true)then a.err=b('˜.')end end},
{'map',{'¸'},function()a.open('map',1)end},{'place',{'–ú'},function()a.open('place',1)end},{'hero',{'–ì'},function()a.open('hero',1)end},{'deals',{'˛'},function()a.open('deals',1)end},{'body',{'–ójCBi'},function()a.screen='body'end},
{'plan',{'¿À⁄j”'},function()local F=k.S(a.hero);if F then a.Town.show(F)else a.err=b('ˆdhyjÒ')end end},{'none',{'¯'},function()end},}a.keys={up=1,down=1,page=true}I.ACT=aR
function I.press(e)
local o=aR[a.keys[e]or 1]if not o or o[1]=='page'or not a.playing()then return false end
if a.keys.page and(a.pageMax or 1)>1 then return false end
o[3]()return true
end
local function dm()a.header(b('–ëW◊CUÊ'),b('◊NSCUÂFLZ]D'))
I.key=I.key or'up'for l,e in ipairs({'up','down'})do
local g=8+(l-1)*236
a.btn(g,74,228,70,'',function()I.key=e end)a.bold(g+8,82,e=='up'and b('ˆ')or b('¯'),212,19,true)a.text(g+8,110,J(aR[a.keys[e]][2]),212,16,true)if I.key==e then a.ink(g+8,134,212,5)end
end
local cu=math.ceil(#aR/2)for l,o in ipairs(aR)do
local g,c=8+(l>cu and 236 or 0),154+(l-1)%cu*52
a.btn(g,c,228,46,'',function()a.keys[I.key]=l;a.sideOff=false;E.saveIndex()end)a.text(g+8,c+14,(a.keys[I.key]==l and'‚óè 'or'')..J(o[2]),212,16,true)
end
a.btn(8,580,464,50,(a.keys.page and'‚óè 'or'‚óã ')..b('˜YMAœDQFŒB…IDJO˘'),function()a.keys.page=not a.keys.page;E.saveIndex()end)a.wrap(b('ˆR∆ O~YK˚”˝FÚ~˚V˝.'),642,444,21,1)
a.bottom(a.go('menu'))end
r.reg('guide',{screens={help=dg,pick=ds,keys=dm}})
end
local a=r.V
local G,ah,K,M,H=r.math.fl,r.math.abs,r.math.max,r.math.round,r.math.clamp
local b=a.L
function a.stop()local m=a.task
a.task=nil
if m and m.building then
a.report={peak=m.peak,slow=m.slow,auto=m.auto,taps=m.taps,code=a.seed}
end
if m and m.ticking and ctx and ctx.set_tick then pcall(ctx.set_tick,ctx,0)end
end
function a.repaint(a9)if not ctx or not ctx.invalidate then return end
a.paints=(a.paints or 0)+(a9 and 3 or 1)if a.paints>=12 or(a9 and(a.screen=='map'or a.screen=='start'))then
a.paints=0
if pcall(ctx.invalidate,ctx,'full')then return end
end
ctx:invalidate()end
function a.autosave(a9)if not a.dirty or not a.Store or a.inGame==false then return end
a.saveTaps=(a.saveTaps or 0)+1
if a9 or a.elapsed~=a.savedDay or a.saveTaps>=6 then
a.savedDay,a.saveTaps=a.elapsed,0
pcall(a.Store.saveSlot,0,false)end
end
function a.schedule(m)if m.pending or m.ticking then return end
if ctx and ctx.after and not m.tryTick then
m.pending=true
local R,bX,n=pcall(function()return ctx:after(m.hush and 1 or 25,function()if a.task==m and m.pending then m.pending=false;m.auto=m.auto+1;a.step()end
end)end)if R and bX~=false and not n then return end
m.pending=false
end
if ctx and ctx.set_tick then
local R,bX,n=pcall(ctx.set_tick,ctx,50)m.ticking=R and bX~=false and not n
end
end
function a.tidy()local u=a.mem()if not u or u<(a.gcBase or 0)*1.35 then return end
if pcall(function()ctx.gc:collect()end)then a.gcBase=a.mem()or u else a.gcBase=1e9 end
end
function a.quit()if a.playing()and a.inGame and a.Store then a.Store.saveSlot(0,true)end
a.err=b('ˆ¡ p√UH–ïÓBAhp‹ÀFYSCÀrL —çJU.')a.leaving=true
end
local function cg()if not a.leaving or a.task then return end
a.leaving=nil
local function cO(i)return i and(pcall(function()i:quit()end)or pcall(function()i.quit()end))end
local W=cO(ctx)or cO(ctx and ctx.system)end
function a.step(cD)local m=a.task
if not m then return end
m.started=a.now();m.left=cD and 220 or 110
local R,cH=coroutine.resume(m.co)local T=a.now()m.slow=K(m.slow,T-m.started)local a1=a.mem()if a1 then m.peak=K(a1,m.peak or 0);a.tidy()end
if not R or coroutine.status(m.co)=='dead'then
a.stop()if not R then
a.failure=tostring(cH);a.resetHits()elseif not m.loading then
a.autosave(m.from~=a.screen)end
a.repaint(m.from~=a.screen)cg()return cH
end
a.schedule(m)if cD and not m.hush or(not m.pending and not m.ticking)or(T-m.paint>=(m.hush and 1500 or 350))then
m.paint=T
a.repaint()end
return true
end
function a.run(aj,cC)if not ctx or(not ctx.set_tick and not ctx.after and not ctx.clock)then
local cs=a.screen
local A=aj()if not cC then a.autosave(cs~=a.screen)end
a.repaint(cs~=a.screen)cg()return A
end
a.quiet=nil
a.task={from=a.screen,paint=a.now(),co=coroutine.create(aj),phase=1,loading=cC,auto=0,taps=0,slow=0}return a.step()end
function a.busy(aL)a.g=aL;aL:clear(0)a.oy,a.frameOn,a.err=0,nil,nil
local m=a.task
if a.failure then
a.header(b('˙Í◊L+O'))
a.wrap(tostring(a.failure),110)a.text(16,620,b('¸›OŒI—çJ*RXAyeı'),448,20,true)return
end
local c3={'–ü–æ–¥–≥–æ—Ç–æ–≤–∫–∞','–õ–∞–Ω–¥—à–∞—Ñ—Ç','–ì—Ä–∞–Ω–∏—Ü—ã','–ü–æ—Å–µ–ª–µ–Ω–∏—è','–î–æ—Ä–æ–≥–∏','–ü—Ä–æ–∏–∑–≤–æ–¥—Å—Ç–≤–æ','–ë—é–¥–∂–µ—Ç—ã','–ù–∞—Å–µ–ª–µ–Ω–∏–µ','–ú–∞—Ä—à—Ä—É—Ç—ã','–ö–∞—Ä—Ç–∞'}
local c2={}if not m.building and not m.hush and a.person then
local d=a.person
a.bold(16,150,a.cancel and b('˙ÁYœoı‚Ä¶')or b('–ò¡ '),448,30,true)
a.text(16,205,a.stamp(0)..(a.busySub and('  ¬∑  '..a.busySub)or''),448,21,true)a.line(40,246,440,246)a.text(40,262,b('˛'),150,21);a.bold(198,262,a.dollars(d.cash or 0),240,22)a.bar(304,b('–ó'),d.health or 0,100)a.bar(346,b('–ë'),d.energy or 0,100)
a.bar(388,b('˜'),d.satiety or 0,100)a.bar(430,b('¿'),100-(d.stress or 0),100)a.btn(40,560,400,76,b('˙ÁUS'))a.text(16,650,b('@Bı~Wo~UT'),448,17,true)return
end
a.header('Life17  '..r.ver)
if m.hush then a.text(10,340,b('–†ı‚Ä¶'),460,30,true);return end
a.text(10,200,m.building and b('˜”OCJ')or b('–†¡ '),460,30,true)a.text(12,285,(a.ru and c3 or c2)[m.phase]or'...',456,23,true)
for e=1,10 do
local g=35+41*(e-1)if e<=(m.phase or 1)then a.ink(g,350,36,18)else a.box(g,350,36,18)end
end
a.box(8,706,464,75)a.text(12,729,b('˙'),456,23,true)end
function a.home()a.stop();a.failure=nil;a.layerKey=nil;a.resetHits()a.inGame,a.cancel,a.dlg,a.nav,a.err=false,nil,nil,{},nil
if a.Store then a.Store.index=nil;a.Store.loadIndex()end
a.screen='start'if ctx and ctx.invalidate then ctx:invalidate()end
end
local cZ={start=1,import11=1,new=1,code=1,creator=1,pick=1,letter=1,origin=1,bio_end=1,heir=1,map=1,world=1,place=1,hero=1,deals=1,journal=1}
local a5={shift_event=1,week_report=1,friend_req=1,job_leave=1,biz_event=1,confirm=1,bio_end=1,prison=1,escape=1,mug=1,burgle=1,way=1,front=1,story=1,world_event=1,scene=1,heir=1}local aU={map=1,world=1,place=1,hero=1,deals=1,journal=1,start=1}
local c4={press=1,jobs=1,transit=1,care=1,business=1,underworld=1,roster=1,spots=1,town_sum=1,wards=1,housing=1,life=1,mayor_office=1}function a.playing()if a.inGame==nil then return a.person~=nil and a.World~=nil and#(a.World.Cities()or{})>0 end
return a.inGame and a.person~=nil
end
r.screens.confirm=function()local j=a.dlg
if not j then a.screen=a.playing()and'place'or'start';return end
a.header(j.title)local c=a.wrap(j.text,120,444,28)c=K(c+30,320)a.btn(8,c,464,76,j.yes or b('˛'),function()a.dialogAnswer(true)end)a.btn(8,c+92,464,76,b('˙'),function()a.dialogAnswer(false)end)
a.text(16,c+186,b('–ëW◊CUÊ&‚ñº ”F‚ñ≤ fY'),448,17,true)end
local cW={prison=1,plea=1,escape=1,bio_end=1,menu=1,slots=1,roster=1,bio=1,start=1,new=1,code=1,creator=1,pick=1,face=1,keys=1,letter=1,origin=1,import11=1,
diagnostics=1,confirm=1,week_report=1,friend_req=1,biz_event=1,story=1,world_event=1,scene=1,heir=1,help=1}local function cq(q)if a.inGame and a.person and a.person.alive and a.Way and a.Way.film then local t=a.Way.force(q);if t then return t end end
if cW[q]or not a.inGame or not a.person then return nil end
if not a.person.alive then return r.screens.bio_end and'bio_end'end
if a.EduLaw and(a.EduLaw.prisonDays or 0)>0 then return'prison'end
if a.Army and a.Army.locked()then return q~='hands'and'front'or nil end
if a.Runs and a.Runs.locked()then return not(q=='hands'and a.Runs.cur.broken)and'run'or nil end
if a.Way then return a.Way.force(q)end
end
local function dr()a.resetHits()a.g:clear(0)a.oy,a.toastShown,a.backFn=0,false,nil
a.pageMax,a.tabCount,a.tabActions=1,0,nil
a.screen=cq(a.screen)or a.screen
local q=a.screen
a.frameOn=(not cZ[q]and a.playing())or nil
a.frameModal=a5[q]~=nil or q=='run'and a.Runs.locked()a.frameTabs=c4[q]~=nil
local aj=r.screens[q]if aj then
aj()elseif r.mods.ui_shell and r.mods.ui_shell.drawFallback then
r.mods.ui_shell.drawFallback()else
a.header('Life17  '..r.ver)a.info(2,b('–≠J⁄hpze&')..tostring(q))
a.bottom(a.go('start'))end
if a.screen~=q then return false end
a.oy=0
if a.frameOn and not a.frameModal and r.mods.ui_shell then r.mods.ui_shell.dock()end
if a.err and not a.toastShown then
local c=aU[q]and q~='start'and 79 or 4
a.cut(6,c,468,46);a.toast(c,46)end
a.frameOn=nil
return true
end
local function bF()for W=1,4 do if dr()then return end end
end
a.redraw=bF
function a.back()local n=a.nav[#a.nav]if n then a.screen=n[1]elseif a.playing()then a.screen=a.World and a.World.S(a.hero)and'place'or'map'
else a.screen='start'end
end
local function ed(az,aH,aX)local q=a.screen
local cQ=a.navFilter
a.navFilter=nil
if q==az or q=='confirm'then return end
for e=#a.nav,1,-1 do
local n=a.nav[e]if n[1]==q then
for m=#a.nav,e,-1 do a.nav[m]=nil end
if not cQ and a.filter==aH then a.filter,a.page=n[2],n[3]end
if aU[q]then a.nav={}end
return
end
end
if aU[q]then a.nav={}elseif not a5[az]then a.nav[#a.nav+1]={az,aH,aX}end
if not cQ and a.filter==aH then a.filter=1 end
if a.page==aX then a.page=1 end
end
local function ai(aj)local az,aH,aX=a.screen,a.filter,a.page
if az=='confirm'and a.dlg then az,aH,aX=a.dlg.from,a.dlg.filter,a.dlg.page end
a.navFilter=nil
local A=aj()ed(az,aH,aX)return A
end
a.act=ai
local function cv(e)local aA=(e=='up'or e=='left')and-1 or(e=='down'or e=='right')and 1 or 0
a.err=nil
if e=='back'then
if a.screen=='confirm'then a.dialogAnswer(false);return true end
if a5[a.screen]then return true end
if a.screen=='world'then a.screen='map';a.layerKey=nil;return true end
if aU[a.screen]then return false end
a.back()return true
end
if aA==0 then
if e=='ok'and a.screen=='confirm'then a.dialogAnswer(true);return true end
return false
end
if a.sideOff then return false end
if a.screen=='confirm'then a.dialogAnswer(aA==1);return true end
if not a5[a.screen]and not(a.Runs and a.Runs.locked())and a.Guide and a.Guide.press(aA==1 and'down'or'up')then return true end
if(a.pageMax or 1)>1 then
a.page=H((a.page or 1)+aA,1,a.pageMax)return true
end
if(a.tabCount or 0)>1 then
local s=(a.filter-1+aA)%a.tabCount+1
if a.tabActions and a.tabActions[s]then a.tabActions[s]()else a.filter=s;a.page=1 end
return true
end
if(a.screen=='map'or a.screen=='world')and a.World then
local ba=a.World.Cities()local aJ=a.World.S(a.sel)or(aA==1 and 0 or#ba+1)for W=1,#ba do
aJ=(aJ-1+aA)%#ba+1
local l=ba[aJ]and a.World.cityHex and a.World.cityHex(aJ)if l then a.sel,a.center,a.layerKey=l,l,nil;return true end
end
return true
end
return false
end
local bG,bH
local function bM(n)local g,c=n.x or 0,n.y or 0
if n.phase=='down'then bG,bH=g,c;return true end
if n.phase~='up'then return true end
a.err=nil
local Y,C=g-(bG or n.down_x or g),c-(bH or n.down_y or c)bG,bH=nil,nil
if ah(Y)+ah(C)>30 and a.screen=='map'and a.World then
local o,y=a.World.xy(a.center)if ah(Y)>=ah(C)and ah(Y)<40 then Y=Y<0 and-80 or 80 end
a.center=1+H(H(o,2,a.cols-3)-M(Y/80),2,a.cols-3)+a.cols*H(H(y,3,a.rows-4)-M(C/69),3,a.rows-4)a.layerKey=nil
return true
end
if ah(Y)+ah(C)>90 and(a.pageMax or 1)>1 then
local j=(ah(Y)>ah(C)and Y or C)<0 and 1 or-1
a.page=H((a.page or 1)+j,1,a.pageMax)return true
end
for l=1,a.hitCount do
local f=a.hits[l]if g>=f[1]and c>=f[2]and g<f[1]+f[3]and c<f[2]+f[4]then
f[5](g,c)return true
end
end
if(a.screen=='map'or a.screen=='world')and a.tileCount>0 then
for e=1,a.tileCount do
local bV=a.tiles[e]local b2,ej,ee=bV&0x1FF,(bV>>9)&0x3FF,(bV>>19)&0xFFF
local bA,cc=ah(g-b2),ah(c-ej)if(a.screen=='world'and bA<=230/a.cols and cc<=226/a.rows)or(a.screen=='map'and bA<=40 and cc<=46-bA*23/40)then
a.sel=ee
if a.screen=='world'or b2<36 or b2>444 then a.center=a.sel;a.screen='map'end
a.layerKey=nil
break
end
end
end
return true
end
local cJ,cA,bO={},nil,-1000
local function dM(n)local bj=n.phase or n.state
if bj==nil or bj=='down'or bj=='press'then cJ[n.key or'']=true
elseif bj~='up'or cJ[n.key or'']then return false end
local T=a.now()if T>0 and n.key==cA and T-bO<250 and T>=bO then return false end
cA,bO=n.key,T
return true
end
function on_load(F)ctx=F or ctx;a.canFilm=ctx and ctx.after~=nil;a.home()end
function on_tick(F)ctx=F or ctx;local m=a.task;if m and m.ticking then m.auto=m.auto+1;a.step()end end
function on_resume(F)ctx=F or ctx;if a.task then a.step()end end
function on_draw(F,aL)ctx=F or ctx
if a.task or a.failure then a.busy(aL);return end
a.g=aL
local R,n=pcall(bF)a.oy,a.frameOn=0,nil
a.mem()if not R then
a.resetHits();aL:clear(0)a.text(14,12,b('˙Í—çJY&')..tostring(a.screen),450,22)
a.wrap(tostring(n),80,440,24)a.btn(8,500,464,70,b('¯ '),function()a.nav={};a.screen=a.playing()and'map'or'start'end)end
end
local cY=setmetatable({},{__index=function()return function()end end})local cX={houses=1,front=1,town=1,home_up=1,plant=1,run=1,fight=1,hands=1,burgle=1,mug=1,gig=1,escape=1,way=1}
local function en()local m=a.task
if not m then return end
local t=cq(a.screen);if t then a.screen=t end
if not cX[a.screen]then return end
local q,O=a.screen,a.g
m.hush,a.dry,a.g=true,true,cY
pcall(bF)a.g,a.dry,m.hush=O,nil,nil
a.oy,a.frameOn=0,nil
a.screen=q
end
local function bK(A)if a.swapTo then local eg=a.swapTo;a.swapTo=nil;a.task=nil;_G.L17swap(eg);return A end
if A and a.World and a.playing()then
local m=a.task;if m then m.hush=true end
a.World.prepare()if m then m.hush=nil end
if a.inGame then en()end
end
return A
end
a.ready=bK
function on_input(F,n)ctx=F or ctx
local a_=n.type=='key'if a_ and not dM(n)then return true end
if a.failure then
if a_ or n.phase=='up'then a.home()end
return true
end
if a.task then
if a_ or(n.type=='pointer'and n.phase=='up')then
local m=a.task
local c=n.y or 0
if m.hush then a.step(true);return true end
if a_ or(m.building and c>=706)or(not m.building and c>=545 and c<700)then
if m.building then a.home()else a.cancel=true;a.step(true)end
else
m.taps=m.taps+1;a.step(true)end
end
return true
end
if a_ then
local d2=aU[a.screen]and a.screen~='world'
if n.key=='back'and d2 then a.err=nil;return false end
return a.run(function()return bK(ai(function()return cv(n.key)end))end,false)end
if n.type~='pointer'then return false end
if n.phase~='up'then return bM(n)end
return a.run(function()return bK(ai(function()return bM(n)end))end,false)
end
function on_leave()if not a.task and not a.failure and a.Store and a.playing()and a.inGame and a.dirty then
a.Store.saveSlot(0,true)end
end
if _G.__TEST then _G.App=r;r.handlePointer=bM;r.handleKey=cv end
